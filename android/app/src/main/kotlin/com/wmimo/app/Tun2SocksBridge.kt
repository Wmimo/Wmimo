package com.wmimo.app

import android.os.ParcelFileDescriptor
import java.util.concurrent.Executors

/**
 * Lightweight JNI bridge to `hev.htproxy.TProxyService` bundled inside
 * `android/app/libs/hev-socks5-tunnel.aar`.
 *
 * - Uses `Class.forName(..., initialize = false, ...)` in `isAvailable()` so
 *   checking availability never triggers native library loading on the Android
 *   Main Thread.
 * - All start/stop calls run on a single dedicated background thread so the
 *   Android Main Thread is never blocked (zero ANR). Because that thread runs
 *   them in submission order, a stop issued right after a start always takes
 *   effect, even if the start has not run yet.
 * - The tunnel gets its own duplicate of the TUN descriptor and closes it only
 *   after `TProxyStopService` returns. hev never closes a caller's fd, and the
 *   service may close its `vpnInterface` at any time; without the duplicate
 *   the tunnel could keep reading a closed (or reused) descriptor number.
 */
object Tun2SocksBridge {
    private const val TPROXY_CLASS = "hev.htproxy.TProxyService"

    private val executor = Executors.newSingleThreadExecutor { r ->
        Thread(r, "wmimo-tun2socks").apply { isDaemon = true }
    }

    @Volatile
    private var runningFlag: Boolean = false

    /** Descriptor owned by the running tunnel. Only touched on [executor]. */
    private var tunnelFd: ParcelFileDescriptor? = null

    private val availableFlag: Boolean by lazy {
        try {
            Class.forName(TPROXY_CLASS, false, Tun2SocksBridge::class.java.classLoader)
            true
        } catch (_: Throwable) {
            false
        }
    }

    private fun loadTProxyClass(): Class<*>? {
        if (!availableFlag) return null
        return try {
            Class.forName(TPROXY_CLASS)
        } catch (_: Throwable) {
            null
        }
    }

    fun isAvailable(): Boolean = availableFlag

    fun isRunning(): Boolean = runningFlag

    /**
     * Stops any previous tunnel and starts `hev-socks5-tunnel` for [configPath]
     * on a duplicate of [tun], on a background thread. [onFailure] runs on that
     * thread when the tunnel cannot be started or exits right away, so the
     * caller can tear the VPN down instead of black-holing traffic.
     */
    fun startAsync(configPath: String, tun: ParcelFileDescriptor, onFailure: () -> Unit) {
        val fd = try {
            tun.dup()
        } catch (_: Throwable) {
            onFailure()
            return
        }
        executor.execute {
            stopOnExecutor()
            val cls = loadTProxyClass()
            if (cls == null) {
                closeQuietly(fd)
                onFailure()
                return@execute
            }
            val started = try {
                // Older AARs declare a void return; newer ones return false
                // when the service thread could not be created.
                cls.getMethod("TProxyStartService", String::class.java, Int::class.javaPrimitiveType)
                    .invoke(null, configPath, fd.fd) != false
            } catch (_: Throwable) {
                false
            }
            if (started) {
                tunnelFd = fd
                runningFlag = true
                // A bad config makes the tunnel thread exit almost immediately.
                Thread.sleep(300L)
                if (isRunningNative(cls) == false) {
                    stopOnExecutor()
                    onFailure()
                }
            } else {
                closeQuietly(fd)
                onFailure()
            }
        }
    }

    /** Stops the running `hev-socks5-tunnel` instance asynchronously (Main-Thread safe). */
    fun stopAsync() {
        if (!availableFlag) return
        executor.execute { stopOnExecutor() }
    }

    private fun stopOnExecutor() {
        val fd = tunnelFd ?: return
        tunnelFd = null
        runningFlag = false
        try {
            loadTProxyClass()?.getMethod("TProxyStopService")?.invoke(null)
        } catch (_: Throwable) {}
        closeQuietly(fd)
    }

    /** `TProxyIsRunning` result, or null when the AAR does not provide it. */
    private fun isRunningNative(cls: Class<*>): Boolean? {
        return try {
            cls.getMethod("TProxyIsRunning").invoke(null) as? Boolean
        } catch (_: Throwable) {
            null
        }
    }

    private fun closeQuietly(fd: ParcelFileDescriptor) {
        try {
            fd.close()
        } catch (_: Throwable) {}
    }
}
