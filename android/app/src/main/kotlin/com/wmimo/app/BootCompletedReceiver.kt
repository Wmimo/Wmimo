package com.wmimo.app

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent

class BootCompletedReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent?) {
        val action = intent?.action ?: return
        if (action == Intent.ACTION_BOOT_COMPLETED ||
            action == Intent.ACTION_LOCKED_BOOT_COMPLETED
        ) {
            try {
                val appContext = context.applicationContext
                if (WmimoWidgetUpdater.loadAutoConnectAtBoot(appContext) &&
                    WmimoVpnService.canStartSilently(appContext)
                ) {
                    WmimoVpnService.startSilent(appContext)
                }
            } catch (_: Throwable) {}
        }
    }
}
