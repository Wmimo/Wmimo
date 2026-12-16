package com.wmimo.app

import java.lang.reflect.Proxy

/**
 * Runtime bridge to the gomobile-generated `libclash.Libclash` AAR.
 * Uses reflection so Android builds cleanly even when `android/app/libs/libclash.aar`
 * is absent (falling back to the legacy child-process core), while automatically
 * activating native in-process Mihomo + direct TUN FD when the AAR is bundled.
 */
object LibclashBridge {
    private const val LIBCLASH_CLASS = "libclash.Libclash"
    private const val PROTECT_INTERFACE = "libclash.ProtectCallback"

    private val libclashClass: Class<*>? by lazy {
        try {
            Class.forName(LIBCLASH_CLASS)
        } catch (_: Throwable) {
            null
        }
    }

    private val protectInterface: Class<*>? by lazy {
        try {
            Class.forName(PROTECT_INTERFACE)
        } catch (_: Throwable) {
            null
        }
    }

    fun isAvailable(): Boolean = libclashClass != null && protectInterface != null

    fun start(homeDir: String, configPath: String, protectFn: (Int) -> Boolean): String {
        val cls = libclashClass ?: return "libclash AAR is not bundled"
        val cbIface = protectInterface ?: return "libclash.ProtectCallback is missing"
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
            (startMethod.invoke(null, homeDir, configPath, proxy) as? String) ?: ""
        } catch (t: Throwable) {
            t.cause?.message ?: t.message ?: t.toString()
        }
    }

    fun stop() {
        val cls = libclashClass ?: return
        try {
            cls.getMethod("stop").invoke(null)
        } catch (_: Throwable) {}
    }

    fun isRunning(): Boolean {
        val cls = libclashClass ?: return false
        return try {
            (cls.getMethod("isRunning").invoke(null) as? Boolean) ?: false
        } catch (_: Throwable) {
            false
        }
    }
}
