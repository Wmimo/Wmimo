package com.wmimo.app

import java.util.concurrent.Executors

/**
 * Lightweight JNI bridge to `hev.htproxy.TProxyService` bundled inside
 * `android/app/libs/hev-socks5-tunnel.aar`.
 *
 * - Uses `Class.forName(..., initialize = false, ...)` in `isAvailable()` so
 *   checking availability never triggers native library loading on the Android
 *   Main Thread.
 * - All start/stop calls run on a single dedicated background thread so the
 *   Android Main Thread is never blocked (zero ANR).
 */
object Tun2SocksBridge {
    private const val TPROXY_CLASS = "hev.htproxy.TProxyService"

    private val executor = Executors.newSingleThreadExecutor { r ->
        Thread(r, "wmimo-tun2socks").apply { isDaemon = true }
    }

    @Volatile
    private var runningFlag: Boolean = false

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
     * Stops any previous tunnel instance and starts `hev-socks5-tunnel` on a
     * background thread for the given [configPath] and Android VPN TUN [tunFd].
     */
    fun startAsync(configPath: String, tunFd: Int) {
        if (!availableFlag || tunFd < 0) return
        executor.execute {
            val cls = loadTProxyClass() ?: return@execute
            try {
                if (runningFlag) {
                    try {
                        cls.getMethod("TProxyStopService").invoke(null)
                    } catch (_: Throwable) {}
                    runningFlag = false
                }
                cls.getMethod("TProxyStartService", String::class.java, Int::class.javaPrimitiveType)
                    .invoke(null, configPath, tunFd)
                runningFlag = true
            } catch (_: Throwable) {
                runningFlag = false
            }
        }
    }

    /** Stops the running `hev-socks5-tunnel` instance asynchronously (Main-Thread safe). */
    fun stopAsync() {
        if (!availableFlag || !runningFlag) {
            runningFlag = false
            return
        }
        runningFlag = false
        executor.execute {
            val cls = loadTProxyClass() ?: return@execute
            try {
                cls.getMethod("TProxyStopService").invoke(null)
            } catch (_: Throwable) {}
        }
    }
}
