package com.wmimo.app

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.net.ProxyInfo
import android.net.VpnService
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.ParcelFileDescriptor
import android.os.PowerManager
import androidx.core.app.NotificationCompat
import org.json.JSONObject
import java.io.BufferedReader
import java.io.File
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.InetSocketAddress
import java.net.Socket
import java.net.URL
import java.net.URLEncoder
import java.util.Locale
import java.util.concurrent.Executors
import java.util.concurrent.ScheduledExecutorService
import java.util.concurrent.ScheduledFuture
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicLong

class WmimoVpnService : VpnService() {
    private var vpnInterface: ParcelFileDescriptor? = null
    @Volatile
    private var isRunning = false
    @Volatile
    private var mixedPort = 7890
    @Volatile
    private var vpnMtu = 1500
    @Volatile
    private var keepVpnOnTaskRemoved = true
    @Volatile
    private var wakeLockEnabled = false
    @Volatile
    private var perAppEnable = false
    @Volatile
    private var perAppWhitelist = false
    private var perAppPackages: ArrayList<String> = ArrayList()
    private val mainHandler = Handler(Looper.getMainLooper())
    @Volatile
    private var consecutiveDeadChecks = 0
    private var watchdogExecutor: ScheduledExecutorService? =
        Executors.newSingleThreadScheduledExecutor()
    private var watchdogFuture: ScheduledFuture<*>? = null
    private var cpuWakeLock: PowerManager.WakeLock? = null
    @Volatile
    private var trafficThread: Thread? = null
    @Volatile
    private var trafficConnection: HttpURLConnection? = null
    @Volatile
    private var lastNotifiedUpSpeed = -1L
    @Volatile
    private var lastNotifiedDownSpeed = -1L
    @Volatile
    private var lastNotificationTimeMs = 0L

    private fun scheduleWatchdog(delayMs: Long) {
        watchdogFuture?.cancel(false)
        val exec = watchdogExecutor
        if (!isRunning || exec == null || exec.isShutdown) return
        watchdogFuture = exec.schedule({
            if (!isRunning) return@schedule
            val alive = isCorePortListening(mixedPort)
            mainHandler.post {
                if (!isRunning) return@post
                if (alive) {
                    consecutiveDeadChecks = 0
                    scheduleWatchdog(2500L)
                } else {
                    consecutiveDeadChecks++
                    if (consecutiveDeadChecks >= 2) {
                        // The core died; this is not a user stop. Recording a
                        // native override here would make the Dart watchdog
                        // treat it as "user disconnected" and skip recovery.
                        stopVpn(recordOverride = false, forceNotify = true)
                    } else {
                        scheduleWatchdog(1500L)
                    }
                }
            }
        }, delayMs, TimeUnit.MILLISECONDS)
    }

    private fun acquireWakeLockIfNeeded() {
        if (!wakeLockEnabled) {
            releaseWakeLock()
            return
        }
        try {
            val wl = cpuWakeLock ?: run {
                val pm = getSystemService(Context.POWER_SERVICE) as? PowerManager
                pm?.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "wmimo:vpn_wakelock")?.apply {
                    setReferenceCounted(false)
                }?.also { cpuWakeLock = it }
            }
            if (wl != null && !wl.isHeld) {
                wl.acquire()
            }
        } catch (_: Throwable) {}
    }

    private fun releaseWakeLock() {
        try {
            val wl = cpuWakeLock
            if (wl != null && wl.isHeld) {
                wl.release()
            }
        } catch (_: Throwable) {}
    }

    private fun isCorePortListening(port: Int): Boolean {
        if (port <= 0) return false
        return try {
            Socket().use { socket ->
                socket.connect(InetSocketAddress("127.0.0.1", port), 400)
                true
            }
        } catch (_: Throwable) {
            false
        }
    }

    private val startGeneration = AtomicLong(0L)

    companion object {
        const val ACTION_START = "com.wmimo.app.vpn.START"
        const val ACTION_START_SILENT = "com.wmimo.app.vpn.START_SILENT"
        const val ACTION_STARTING = "com.wmimo.app.vpn.STARTING"
        const val ACTION_RECONNECT = "com.wmimo.app.vpn.RECONNECT"
        const val ACTION_STOP = "com.wmimo.app.vpn.STOP"
        const val ACTION_UPDATE = "com.wmimo.app.vpn.UPDATE"
        const val NOTIFICATION_CHANNEL_ID = "wmimo_vpn_channel"
        const val NOTIFICATION_ID = 10001
        @Volatile
        var isServiceRunning = false
            private set
        @Volatile
        var isStarting = false
            private set
        @Volatile
        private var activeNativeCoreProcess: Process? = null
        @Volatile
        var currentNotificationContent: String? = null
        @Volatile
        var currentNotificationDisconnect: String? = null
        @Volatile
        var currentProfileName: String? = null
        @Volatile
        var currentNodeName: String? = null
        @Volatile
        var currentUpSpeed: Long = 0L
        @Volatile
        var currentDownSpeed: Long = 0L

        fun resolveCoreExecutable(context: Context): File? {
            return try {
                val nativeDir = context.applicationInfo.nativeLibraryDir ?: return null
                val candidates = listOf(
                    "libwmimoService.so",
                    "libmihomo.so",
                    "libclash.so"
                )
                for (name in candidates) {
                    val f = File(nativeDir, name)
                    if (f.exists() && f.isFile) return f
                }
                val dir = File(nativeDir)
                dir.listFiles { _, name ->
                    name.endsWith(".so") && (
                        name.contains("wmimo", ignoreCase = true) ||
                            name.contains("clash", ignoreCase = true) ||
                            name.contains("mihomo", ignoreCase = true)
                        )
                }?.firstOrNull()
            } catch (_: Throwable) {
                null
            }
        }

        fun canStartSilently(context: Context): Boolean {
            return try {
                if (VpnService.prepare(context) != null) return false
                val cfg = WmimoWidgetUpdater.loadNativeStartConfig(context) ?: return false
                val core = resolveCoreExecutable(context) ?: return false
                File(cfg.configPath).exists() && core.exists()
            } catch (_: Throwable) {
                false
            }
        }

        fun startSilent(context: Context) {
            val intent = Intent(context, WmimoVpnService::class.java).apply {
                action = ACTION_START_SILENT
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                context.startForegroundService(intent)
            } else {
                context.startService(intent)
            }
        }

        fun terminateActiveNativeCore(): Boolean {
            val proc = activeNativeCoreProcess ?: return false
            activeNativeCoreProcess = null
            var terminated = false
            try {
                if (proc.isAlive) {
                    terminated = true
                    proc.destroy()
                    if (proc.isAlive) {
                        proc.destroyForcibly()
                    }
                }
            } catch (_: Throwable) {}
            return terminated
        }
    }

    override fun onCreate() {
        super.onCreate()
        keepVpnOnTaskRemoved = WmimoWidgetUpdater.loadVpnKeepAlive(this)
        createNotificationChannel()
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        val action = intent?.action ?: ACTION_START
        when (action) {
            ACTION_START -> {
                startGeneration.incrementAndGet()
                isStarting = false
                if (intent?.hasExtra("mixedPort") == true) {
                    mixedPort = intent.getIntExtra("mixedPort", 7890)
                }
                if (intent?.hasExtra("mtu") == true) {
                    vpnMtu = intent.getIntExtra("mtu", 1500).coerceIn(1280, 9000)
                }
                if (intent?.hasExtra("keepVpnOnTaskRemoved") == true) {
                    keepVpnOnTaskRemoved = intent.getBooleanExtra("keepVpnOnTaskRemoved", true)
                    WmimoWidgetUpdater.saveVpnKeepAlive(this, keepVpnOnTaskRemoved)
                } else {
                    keepVpnOnTaskRemoved = WmimoWidgetUpdater.loadVpnKeepAlive(this)
                }
                if (intent?.hasExtra("wakeLock") == true) {
                    wakeLockEnabled = intent.getBooleanExtra("wakeLock", false)
                    WmimoWidgetUpdater.saveWakeLock(this, wakeLockEnabled)
                } else {
                    wakeLockEnabled = WmimoWidgetUpdater.loadWakeLock(this)
                }
                if (intent?.hasExtra("perAppEnable") == true) {
                    perAppEnable = intent.getBooleanExtra("perAppEnable", false)
                }
                if (intent?.hasExtra("perAppWhitelist") == true) {
                    perAppWhitelist = intent.getBooleanExtra("perAppWhitelist", false)
                }
                intent?.getStringArrayListExtra("perAppPackages")?.let {
                    perAppPackages = it
                }
                intent?.getStringExtra("notificationContent")?.let {
                    if (it.isNotEmpty()) currentNotificationContent = it
                }
                intent?.getStringExtra("notificationDisconnect")?.let {
                    if (it.isNotEmpty()) currentNotificationDisconnect = it
                }
                intent?.getStringExtra("profileName")?.let {
                    if (it.isNotBlank()) currentProfileName = it.trim()
                }
                intent?.getStringExtra("nodeName")?.let {
                    if (it.isNotBlank()) currentNodeName = it.trim()
                }
                WmimoWidgetUpdater.clearVpnStoppedOverride(this)
                startVpn()
            }
            ACTION_START_SILENT -> {
                startForegroundCompat(createNotification(connecting = true))
                startSilentVpn()
            }
            ACTION_RECONNECT -> {
                resetVpnState(recordOverride = false, forceNotify = false)
                startForegroundCompat(createNotification(connecting = true))
                startSilentVpn()
            }
            ACTION_STOP -> {
                val fromFlutter = intent?.getBooleanExtra("fromFlutter", false) ?: false
                // Flutter already killed the recorded core when it sent this
                // request, and may have registered a new core since; killing
                // the recorded PID now could hit the core that just started.
                stopVpn(recordOverride = !fromFlutter, killRecordedCore = !fromFlutter)
            }
            ACTION_UPDATE -> {
                intent?.getStringExtra("notificationContent")?.let {
                    if (it.isNotEmpty()) currentNotificationContent = it
                }
                intent?.getStringExtra("notificationDisconnect")?.let {
                    if (it.isNotEmpty()) currentNotificationDisconnect = it
                }
                intent?.getStringExtra("profileName")?.let {
                    if (it.isNotBlank()) currentProfileName = it.trim()
                }
                intent?.getStringExtra("nodeName")?.let {
                    if (it.isNotBlank()) currentNodeName = it.trim()
                }
                if (intent?.hasExtra("keepVpnOnTaskRemoved") == true) {
                    keepVpnOnTaskRemoved = intent.getBooleanExtra("keepVpnOnTaskRemoved", true)
                    WmimoWidgetUpdater.saveVpnKeepAlive(this, keepVpnOnTaskRemoved)
                }
                if (intent?.hasExtra("wakeLock") == true) {
                    wakeLockEnabled = intent.getBooleanExtra("wakeLock", false)
                    WmimoWidgetUpdater.saveWakeLock(this, wakeLockEnabled)
                    acquireWakeLockIfNeeded()
                }
                updateNotification(force = true)
            }
        }
        return START_NOT_STICKY
    }

    private fun startForegroundCompat(notification: Notification) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            startForeground(
                NOTIFICATION_ID,
                notification,
                ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE
            )
        } else {
            startForeground(NOTIFICATION_ID, notification)
        }
    }

    private fun updateNotification(force: Boolean = false) {
        if (!isRunning) return
        val now = System.currentTimeMillis()
        if (!force && (now - lastNotificationTimeMs) < 950L) {
            return
        }
        lastNotificationTimeMs = now
        val manager = getSystemService(NotificationManager::class.java)
        manager?.notify(NOTIFICATION_ID, createNotification(connecting = false))
    }

    private fun formatSpeed(bytesPerSec: Long): String {
        val safe = if (bytesPerSec < 0L) 0L else bytesPerSec
        return "${WmimoWidgetUpdater.formatBytes(safe)}/s"
    }

    private fun resolveProfileAndNode(): Pair<String, String> {
        var profile = currentProfileName?.trim().orEmpty()
        var node = currentNodeName?.trim().orEmpty()
        if (profile.isEmpty() || node.isEmpty()) {
            try {
                val snap = WmimoWidgetUpdater.loadSnapshot(this)
                if (profile.isEmpty()) {
                    profile = snap.optString("profileName", "").trim()
                }
                if (node.isEmpty()) {
                    node = snap.optString("currentNodeDisplay", "").trim()
                        .ifEmpty { snap.optString("currentNode", "").trim() }
                }
            } catch (_: Throwable) {}
        }
        return Pair(profile, node)
    }

    private fun resolveControlEndpoint(): Pair<Int, String> {
        try {
            val snap = WmimoWidgetUpdater.loadSnapshot(this)
            val snapPort = snap.optInt("controlPort", 0)
            val snapSecret = snap.optString("controlSecret", "")
            val nativeCfg = WmimoWidgetUpdater.loadNativeStartConfig(this)
            val port = when {
                snapPort > 0 -> snapPort
                nativeCfg != null && nativeCfg.controlPort > 0 -> nativeCfg.controlPort
                else -> 9090
            }
            val secret = snapSecret.ifEmpty { nativeCfg?.controlSecret ?: "" }
            return Pair(port, secret)
        } catch (_: Throwable) {
            return Pair(9090, "")
        }
    }

    private fun startTrafficMonitor() {
        stopTrafficMonitor()
        val gen = startGeneration.get()
        lastNotifiedUpSpeed = -1L
        lastNotifiedDownSpeed = -1L
        val thread = Thread({
            while (isRunning && startGeneration.get() == gen && !Thread.currentThread().isInterrupted) {
                var conn: HttpURLConnection? = null
                try {
                    val (port, secret) = resolveControlEndpoint()
                    val url = URL("http://127.0.0.1:$port/traffic")
                    conn = (url.openConnection() as HttpURLConnection).apply {
                        requestMethod = "GET"
                        connectTimeout = 3000
                        readTimeout = 10000
                        if (secret.isNotEmpty()) {
                            setRequestProperty("Authorization", "Bearer $secret")
                        }
                    }
                    trafficConnection = conn
                    if (conn.responseCode == 200) {
                        BufferedReader(InputStreamReader(conn.inputStream)).use { reader ->
                            while (isRunning && startGeneration.get() == gen && !Thread.currentThread().isInterrupted) {
                                val line = reader.readLine() ?: break
                                if (line.isBlank()) continue
                                try {
                                    val json = JSONObject(line)
                                    val up = json.optLong("up", 0L).coerceAtLeast(0L)
                                    val down = json.optLong("down", 0L).coerceAtLeast(0L)
                                    currentUpSpeed = up
                                    currentDownSpeed = down
                                    // Skip redundant notifications while completely idle at 0/0
                                    if (up == 0L && down == 0L &&
                                        lastNotifiedUpSpeed == 0L && lastNotifiedDownSpeed == 0L
                                    ) {
                                        continue
                                    }
                                    lastNotifiedUpSpeed = up
                                    lastNotifiedDownSpeed = down
                                    updateNotification(force = false)
                                } catch (_: Throwable) {}
                            }
                        }
                    }
                } catch (_: Throwable) {
                    // Loopback stream interrupted or Mihomo restarting; retry briefly
                } finally {
                    try {
                        conn?.disconnect()
                    } catch (_: Throwable) {}
                    if (trafficConnection === conn) {
                        trafficConnection = null
                    }
                }
                if (isRunning && startGeneration.get() == gen) {
                    try {
                        Thread.sleep(2000L)
                    } catch (_: InterruptedException) {
                        break
                    }
                }
            }
        }, "wmimo-notif-traffic").apply {
            isDaemon = true
        }
        trafficThread = thread
        thread.start()
    }

    private fun stopTrafficMonitor() {
        val conn = trafficConnection
        trafficConnection = null
        try {
            conn?.disconnect()
        } catch (_: Throwable) {}
        val thread = trafficThread
        trafficThread = null
        try {
            thread?.interrupt()
        } catch (_: Throwable) {}
        currentUpSpeed = 0L
        currentDownSpeed = 0L
        lastNotifiedUpSpeed = -1L
        lastNotifiedDownSpeed = -1L
    }

    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                NOTIFICATION_CHANNEL_ID,
                "Wmimo VPN Service",
                NotificationManager.IMPORTANCE_LOW
            ).apply {
                description = "Wmimo VPN foreground service notification"
                setShowBadge(false)
            }
            val manager = getSystemService(NotificationManager::class.java)
            manager?.createNotificationChannel(channel)
        }
    }

    private fun createNotification(connecting: Boolean = false): Notification {
        val launchIntent = packageManager.getLaunchIntentForPackage(packageName)
            ?: Intent(this, MainActivity::class.java)
        val pendingIntent = PendingIntent.getActivity(
            this,
            0,
            launchIntent,
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )

        val stopIntent = Intent(this, WmimoVpnService::class.java).apply {
            this.action = ACTION_STOP
        }
        val stopPendingIntent = PendingIntent.getService(
            this,
            1,
            stopIntent,
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )

        val (profile, node) = resolveProfileAndNode()
        val speedLine = "↑ ${formatSpeed(currentUpSpeed)}   ↓ ${formatSpeed(currentDownSpeed)}"
        val title: String
        val content: String
        var bigTitle: String? = null
        var bigBody: String? = null

        if (connecting) {
            title = profile.ifEmpty { getString(R.string.app_name) }
            content = getString(R.string.tile_connecting)
        } else {
            title = when {
                profile.isNotEmpty() && node.isNotEmpty() -> "$profile · $node"
                profile.isNotEmpty() -> profile
                node.isNotEmpty() -> node
                !currentNotificationContent.isNullOrBlank() -> currentNotificationContent!!
                else -> getString(R.string.app_name)
            }
            content = speedLine
            if (profile.isNotEmpty() && node.isNotEmpty()) {
                bigTitle = profile
                bigBody = "$node\n$speedLine"
            }
        }
        val disconnect = currentNotificationDisconnect ?: getString(R.string.notif_action_disconnect)

        val builder = NotificationCompat.Builder(this, NOTIFICATION_CHANNEL_ID)
            .setContentTitle(title)
            .setContentText(content)
            .setSmallIcon(R.drawable.ic_statusbar)
            .setContentIntent(pendingIntent)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setSilent(true)
            .addAction(0, disconnect, stopPendingIntent)
            .setPriority(NotificationCompat.PRIORITY_LOW)

        if (bigBody != null) {
            builder.setStyle(
                NotificationCompat.BigTextStyle()
                    .setBigContentTitle(bigTitle)
                    .bigText(bigBody)
            )
        }

        return builder.build()
    }

    private fun startSilentVpn() {
        if (isRunning) {
            updateNotification()
            notifyTileStateChanged(true)
            return
        }
        if (isStarting) return
        isStarting = true
        val gen = startGeneration.incrementAndGet()

        WmimoWidgetUpdater.onVpnServiceTransitioning(this, true)
        try {
            val startingIntent = Intent(ACTION_STARTING).apply {
                setPackage(packageName)
            }
            sendBroadcast(startingIntent)
            TileService.requestTileUpdate(this)
        } catch (_: Throwable) {}

        Thread {
            try {
                val cfg = WmimoWidgetUpdater.loadNativeStartConfig(this)
                val coreExe = resolveCoreExecutable(this)
                if (VpnService.prepare(this@WmimoVpnService) != null || cfg == null || coreExe == null) {
                    mainHandler.post { failSilentStart("missing config or permission", gen) }
                    return@Thread
                }

                mixedPort = cfg.mixedPort
                vpnMtu = cfg.mtu.coerceIn(1280, 9000)
                keepVpnOnTaskRemoved = cfg.keepVpnOnTaskRemoved
                WmimoWidgetUpdater.saveVpnKeepAlive(this, keepVpnOnTaskRemoved)
                wakeLockEnabled = cfg.wakeLock
                WmimoWidgetUpdater.saveWakeLock(this, wakeLockEnabled)
                perAppEnable = cfg.perAppEnable
                perAppWhitelist = cfg.perAppWhitelist
                perAppPackages = ArrayList(cfg.perAppPackages)
                if (cfg.notificationContent.isNotEmpty()) {
                    currentNotificationContent = cfg.notificationContent
                }
                if (cfg.notificationDisconnect.isNotEmpty()) {
                    currentNotificationDisconnect = cfg.notificationDisconnect
                }

                val killedActive = terminateActiveNativeCore()
                val killedOrphan = WmimoWidgetUpdater.terminateOrphanedCoreIfNeeded(this)
                if (killedActive || killedOrphan) {
                    Thread.sleep(150L)
                }

                if (startGeneration.get() != gen || !isStarting) {
                    return@Thread
                }

                val effectiveWorkDir = if (cfg.workDir.isNotEmpty() && File(cfg.workDir).exists()) {
                    cfg.workDir
                } else {
                    File(cfg.configPath).parent ?: filesDir.absolutePath
                }

                val pb = ProcessBuilder(
                    coreExe.absolutePath,
                    "-d",
                    effectiveWorkDir,
                    "-f",
                    cfg.configPath
                )
                val workDirFile = File(effectiveWorkDir)
                if (workDirFile.exists()) {
                    pb.directory(workDirFile)
                }
                pb.redirectErrorStream(true)

                var redirected = false
                if (cfg.logPath.isNotEmpty()) {
                    try {
                        val logFile = File(cfg.logPath)
                        logFile.parentFile?.mkdirs()
                        pb.redirectOutput(ProcessBuilder.Redirect.to(logFile))
                        redirected = true
                    } catch (_: Throwable) {}
                }
                if (!redirected) {
                    try {
                        pb.redirectOutput(ProcessBuilder.Redirect.to(File("/dev/null")))
                        redirected = true
                    } catch (_: Throwable) {}
                }

                val proc = pb.start()
                activeNativeCoreProcess = proc

                if (!redirected) {
                    Thread {
                        try {
                            val buf = ByteArray(4096)
                            val input = proc.inputStream
                            while (input.read(buf) != -1) {}
                        } catch (_: Throwable) {}
                    }.apply {
                        isDaemon = true
                        start()
                    }
                }

                val pid = extractProcessPid(proc)
                if (pid > 0) {
                    WmimoWidgetUpdater.saveCorePid(this, pid)
                }

                val versionUrl = "http://127.0.0.1:${cfg.controlPort}/version"
                var ready = false
                val deadlineMs = System.currentTimeMillis() + 15000L
                while (System.currentTimeMillis() < deadlineMs) {
                    if (startGeneration.get() != gen || !isStarting) {
                        destroyProcessQuietly(proc)
                        if (activeNativeCoreProcess === proc) {
                            activeNativeCoreProcess = null
                        }
                        return@Thread
                    }
                    if (!proc.isAlive) {
                        break
                    }
                    val resp = WmimoWidgetUpdater.httpRequest(
                        url = versionUrl,
                        method = "GET",
                        secret = cfg.controlSecret,
                        connectTimeoutMs = 300,
                        readTimeoutMs = 400
                    )
                    if (resp != null) {
                        ready = true
                        break
                    }
                    Thread.sleep(150L)
                }

                if (!ready) {
                    destroyProcessQuietly(proc)
                    if (activeNativeCoreProcess === proc) {
                        activeNativeCoreProcess = null
                    }
                    WmimoWidgetUpdater.saveCorePid(this, 0)
                    mainHandler.post { failSilentStart("core start timeout", gen) }
                    return@Thread
                }

                applyPendingWidgetOverridesToCore(cfg)

                mainHandler.post {
                    if (startGeneration.get() != gen || !isStarting) {
                        destroyProcessQuietly(proc)
                        if (activeNativeCoreProcess === proc) {
                            activeNativeCoreProcess = null
                        }
                        return@post
                    }
                    isStarting = false
                    WmimoWidgetUpdater.clearVpnStoppedOverride(this)
                    startVpn()
                }
            } catch (e: Throwable) {
                mainHandler.post { failSilentStart(e.message ?: "silent start error", gen) }
            }
        }.start()
    }

    private fun extractProcessPid(process: Process): Int {
        var cls: Class<*>? = process.javaClass
        while (cls != null) {
            try {
                val field = cls.getDeclaredField("pid")
                field.isAccessible = true
                val value = field.get(process)
                if (value is Number) {
                    return value.toInt()
                }
            } catch (_: Throwable) {}
            cls = cls.superclass
        }
        return try {
            val match = Regex("pid=(\\d+)").find(process.toString())
            match?.groupValues?.getOrNull(1)?.toIntOrNull() ?: 0
        } catch (_: Throwable) {
            0
        }
    }

    private fun destroyProcessQuietly(proc: Process) {
        try {
            if (proc.isAlive) {
                proc.destroy()
                if (proc.isAlive) {
                    proc.destroyForcibly()
                }
            }
        } catch (_: Throwable) {}
    }

    private fun applyPendingWidgetOverridesToCore(cfg: WmimoWidgetUpdater.NativeStartConfig) {
        try {
            val snap = WmimoWidgetUpdater.loadSnapshot(this)
            val mode = snap.optString("mode", "").lowercase(Locale.US)
            if (mode == "rule" || mode == "global" || mode == "direct") {
                WmimoWidgetUpdater.httpRequest(
                    url = "http://127.0.0.1:${cfg.controlPort}/configs",
                    method = "PATCH",
                    secret = cfg.controlSecret,
                    body = JSONObject().put("mode", mode).toString(),
                    connectTimeoutMs = 500,
                    readTimeoutMs = 800
                )
            }
            val nodeName = snap.optString("currentNode", "").trim()
            if (nodeName.isNotEmpty()) {
                val groupName = snap.optString("groupName", "节点选择").ifEmpty { "节点选择" }
                val encodedGroup = URLEncoder.encode(groupName, "UTF-8").replace("+", "%20")
                val body = JSONObject().put("name", nodeName).toString()
                WmimoWidgetUpdater.httpRequest(
                    url = "http://127.0.0.1:${cfg.controlPort}/proxies/$encodedGroup",
                    method = "PUT",
                    secret = cfg.controlSecret,
                    body = body,
                    connectTimeoutMs = 500,
                    readTimeoutMs = 800
                )
                if (groupName != "GLOBAL") {
                    WmimoWidgetUpdater.httpRequest(
                        url = "http://127.0.0.1:${cfg.controlPort}/proxies/GLOBAL",
                        method = "PUT",
                        secret = cfg.controlSecret,
                        body = body,
                        connectTimeoutMs = 500,
                        readTimeoutMs = 800
                    )
                }
            }
        } catch (_: Throwable) {}
    }

    private fun failSilentStart(reason: String, gen: Long) {
        if (startGeneration.get() != gen) return
        isStarting = false
        try {
            val broadcast = Intent(TileService.ACTION_START_RESULT).apply {
                setPackage(packageName)
                putExtra("err", reason)
            }
            sendBroadcast(broadcast)
        } catch (_: Throwable) {}
        stopVpn(recordOverride = false, forceNotify = true)
    }

    private fun writeTun2SocksConfig(): String {
        val mtuVal = vpnMtu.coerceIn(1280, 9000)
        val yaml = buildString {
            append("tunnel:\n")
            append("  mtu: ").append(mtuVal).append('\n')
            append("  ipv4: 172.19.0.1\n")
            append("  ipv6: 'fdfe:dcba:9876::1'\n")
            append("socks5:\n")
            append("  port: ").append(mixedPort).append('\n')
            append("  address: 127.0.0.1\n")
            append("  udp: 'udp'\n")
            append("misc:\n")
            append("  task-stack-size: 81920\n")
            append("  connect-timeout: 5000\n")
            append("  read-write-timeout: 60000\n")
            append("  log-level: warn\n")
        }
        val file = File(filesDir, "tproxy.yml")
        file.writeText(yaml, Charsets.UTF_8)
        return file.absolutePath
    }

    private fun startVpn() {
        try {
            val useTun2Socks = Tun2SocksBridge.isAvailable()
            val builder = Builder()
                .setSession("Wmimo")
                .setMtu(vpnMtu.coerceIn(1280, 9000))
                .addAddress("172.19.0.1", 30)

            var applyHttpProxy = true
            var routeAllTraffic = useTun2Socks

            // Apply Per-App routing configuration
            if (perAppEnable) {
                if (perAppWhitelist) {
                    // Whitelist mode: ONLY route valid selected applications through the VPN
                    var allowedCount = 0
                    for (pkg in perAppPackages) {
                        if (pkg.isNotEmpty() && pkg != packageName) {
                            try {
                                builder.addAllowedApplication(pkg)
                                allowedCount++
                            } catch (_: Exception) {}
                        }
                    }
                    if (allowedCount == 0) {
                        // Empty whitelist must NOT fall back to proxying all apps
                        applyHttpProxy = false
                        routeAllTraffic = false
                        try {
                            builder.addDisallowedApplication(packageName)
                        } catch (_: Exception) {}
                    }
                } else {
                    // Blacklist mode: Bypass selected applications, and always bypass Wmimo itself
                    try {
                        builder.addDisallowedApplication(packageName)
                    } catch (_: Exception) {}
                    for (pkg in perAppPackages) {
                        if (pkg.isNotEmpty() && pkg != packageName) {
                            try {
                                builder.addDisallowedApplication(pkg)
                            } catch (_: Exception) {}
                        }
                    }
                }
            } else {
                // Default mode: Route all applications through the VPN, disallowing Wmimo itself
                try {
                    builder.addDisallowedApplication(packageName)
                } catch (_: Exception) {}
            }

            if (routeAllTraffic) {
                builder.addRoute("0.0.0.0", 0)
                // Capture IPv6 traffic into the TUN as well so WebRTC STUN / UDP
                // cannot bypass the IPv4-only tunnel and leak the device's real IPv6.
                try {
                    builder.addAddress("fdfe:dcba:9876::1", 126)
                    builder.addRoute("::", 0)
                } catch (_: Exception) {}
                builder.addDnsServer("8.8.8.8")
                builder.addDnsServer("1.1.1.1")
            } else {
                builder.addDnsServer("223.5.5.5")
                builder.addDnsServer("1.1.1.1")
            }

            // On Android 10+ (API 29+), also set direct system HTTP proxy to Mihomo mixed-port
            if (applyHttpProxy && Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                try {
                    builder.setHttpProxy(ProxyInfo.buildDirectProxy("127.0.0.1", mixedPort))
                } catch (_: Exception) {}
            }

            startForegroundCompat(createNotification(connecting = false))

            val oldInterface = vpnInterface
            val newInterface = builder.establish()
            if (newInterface != null) {
                if (routeAllTraffic) {
                    val cfgPath = writeTun2SocksConfig()
                    Tun2SocksBridge.startAsync(cfgPath, newInterface) {
                        // Every app routes into this interface; without the
                        // tunnel, non-HTTP traffic would vanish while the UI
                        // shows connected.
                        mainHandler.post {
                            if (vpnInterface === newInterface && isRunning) {
                                stopVpn(recordOverride = false, forceNotify = true)
                            }
                        }
                    }
                } else {
                    Tun2SocksBridge.stopAsync()
                }
                vpnInterface = newInterface
                try {
                    oldInterface?.close()
                } catch (_: Exception) {}
                isRunning = true
                isServiceRunning = true
                consecutiveDeadChecks = 0
                acquireWakeLockIfNeeded()
                scheduleWatchdog(3000L)
                startTrafficMonitor()
                updateNotification(force = true)
                WmimoWidgetUpdater.onVpnServiceStateChanged(this, true)
                notifyTileStateChanged(true)
            } else if (!isRunning) {
                stopVpn(recordOverride = false, forceNotify = true)
            }
        } catch (e: Exception) {
            if (!isRunning) {
                stopVpn(recordOverride = false, forceNotify = true)
            }
        }
    }

    private fun resetVpnState(
        recordOverride: Boolean,
        forceNotify: Boolean,
        killRecordedCore: Boolean = true,
    ) {
        startGeneration.incrementAndGet()
        watchdogFuture?.cancel(false)
        watchdogFuture = null
        consecutiveDeadChecks = 0
        stopTrafficMonitor()
        releaseWakeLock()
        Tun2SocksBridge.stopAsync()
        val wasActive = isRunning || isServiceRunning || isStarting
        isStarting = false
        isRunning = false
        isServiceRunning = false
        currentNotificationContent = null
        currentNotificationDisconnect = null
        currentProfileName = null
        currentNodeName = null
        terminateActiveNativeCore()
        if (killRecordedCore) {
            WmimoWidgetUpdater.terminateOrphanedCoreIfNeeded(this)
        }
        if (wasActive || vpnInterface != null || forceNotify) {
            if (recordOverride) {
                WmimoWidgetUpdater.recordNativeOverride(this, vpnStopped = true)
            }
            WmimoWidgetUpdater.onVpnServiceStateChanged(this, false)
            notifyTileStateChanged(false)
        }
        try {
            vpnInterface?.close()
            vpnInterface = null
        } catch (_: Exception) {}
    }

    private fun stopVpn(
        recordOverride: Boolean = true,
        forceNotify: Boolean = false,
        killRecordedCore: Boolean = true,
    ) {
        resetVpnState(
            recordOverride = recordOverride,
            forceNotify = forceNotify,
            killRecordedCore = killRecordedCore,
        )

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
            stopForeground(STOP_FOREGROUND_REMOVE)
        } else {
            @Suppress("DEPRECATION")
            stopForeground(true)
        }
        stopSelf()
    }

    private fun notifyTileStateChanged(connected: Boolean) {
        try {
            val action = if (connected) TileService.ACTION_START_RESULT else TileService.ACTION_STOPED
            val broadcast = Intent(action).apply {
                setPackage(packageName)
                if (connected) putExtra("err", "")
            }
            sendBroadcast(broadcast)
            TileService.requestTileUpdate(this)
        } catch (_: Throwable) {}
    }

    override fun onTaskRemoved(rootIntent: Intent?) {
        val shouldKeep = keepVpnOnTaskRemoved && WmimoWidgetUpdater.loadVpnKeepAlive(this)
        if (!shouldKeep) {
            stopVpn()
        }
        super.onTaskRemoved(rootIntent)
    }

    override fun onDestroy() {
        // onDestroy runs late (after stopSelf), when a new core may already be
        // registered; explicit stop paths have handled the recorded core.
        stopVpn(recordOverride = false, killRecordedCore = false)
        watchdogExecutor?.shutdownNow()
        watchdogExecutor = null
        super.onDestroy()
    }

    override fun onRevoke() {
        stopVpn()
        super.onRevoke()
    }
}
