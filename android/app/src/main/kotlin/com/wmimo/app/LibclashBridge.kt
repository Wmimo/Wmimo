package com.wmimo.app

import java.lang.reflect.Proxy
import java.util.concurrent.Executors

/**
 * Runtime bridge to the gomobile-generated `libclash.Libclash` AAR.
 *
 * IMPORTANT:
 * - `isAvailable()` uses `Class.forName(..., initialize = false, ...)` so it
 *   NEVER triggers `static { System.loadLibrary("gojni"); }` on the Android
 *   Main Thread (which would cause an ANR).
 * - All JNI calls (`start`, `stop`) run strictly on background threads.
 */
object LibclashBridge {
    private const val LIBCLASH_CLASS = "libclash.Libclash"
    private const val PROTECT_INTERFACE = "libclash.ProtectCallback"

    private val stopExecutor = Executors.newSingleThreadExecutor { r ->
        Thread(r, "wmimo-libclash-stop").apply { isDaemon = true }
    }

    @Volatile
    private var runningFlag: Boolean = false

    private val availableFlag: Boolean by lazy {
        try {
            val loader = LibclashBridge::class.java.classLoader
            Class.forName(LIBCLASH_CLASS, false, loader)
            Class.forName(PROTECT_INTERFACE, false, loader)
            true
        } catch (_: Throwable) {
            false
        }
    }

    // Lazily initializes Go runtime only when called from a background thread.
    private fun loadLibclashClass(): Class<*>? {
        if (!availableFlag) return null
        return try {
            Class.forName(LIBCLASH_CLASS)
        } catch (_: Throwable) {
            null
        }
    }

    private fun loadProtectInterface(): Class<*>? {
        if (!availableFlag) return null
        return try {
            Class.forName(PROTECT_INTERFACE)
        } catch (_: Throwable) {
            null
        }
    }

    fun isAvailable(): Boolean = availableFlag

    fun isRunning(): Boolean = runningFlag

    /** Must be called on a background thread. */
    fun start(homeDir: String, configPath: String, protectFn: (Int) -> Boolean): String {
        val cls = loadLibclashClass() ?: return "libclash AAR is not bundled"
        val cbIface = loadProtectInterface() ?: return "libclash.ProtectCallback is missing"
        return try {
            val proxy = Proxy.newProxyInstance(
                cbIface.classLoader,
                arrayOf(cbIface)
            ) { _, method, args ->
                if (method.name == "protect" && args != null && args.isNotEmpty()) {
                    val fd = (args[0] as? Number)?.toInt() ?: -1
                    if (fd >= 0) protectFn(fd) else false
                } else {
                    false
                }
            }
            val startMethod = cls.getMethod("start", String::class.java, String::class.java, cbIface)
            val err = (startMethod.invoke(null, homeDir, configPath, proxy) as? String) ?: ""
            runningFlag = err.isEmpty()
            err
        } catch (t: Throwable) {
            runningFlag = false
            t.cause?.message ?: t.message ?: t.toString()
        }
    }

    /** Must be called on a background thread. */
    fun stopSync() {
        runningFlag = false
        if (!availableFlag) return
        val cls = loadLibclashClass() ?: return
        try {
            cls.getMethod("stop").invoke(null)
        } catch (_: Throwable) {}
    }

    /** Safe to call from the Android Main Thread without causing ANR. */
    fun stopAsync() {
        val wasRunning = runningFlag
        runningFlag = false
        if (!availableFlag || !wasRunning) return
        stopExecutor.execute {
            val cls = loadLibclashClass() ?: return@execute
            try {
                cls.getMethod("stop").invoke(null)
            } catch (_: Throwable) {}
        }
    }
}
