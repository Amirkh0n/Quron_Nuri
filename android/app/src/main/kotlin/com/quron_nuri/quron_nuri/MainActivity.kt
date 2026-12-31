package com.quron_nuri.quron_nuri

import android.Manifest
import android.content.pm.PackageManager
import android.net.ConnectivityManager
import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var pending: MethodChannel.Result? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "quron_nuri/network")
            .setMethodCallHandler { call, result ->
                if (call.method == "isMetered") {
                    result.success(getSystemService(ConnectivityManager::class.java).isActiveNetworkMetered)
                } else {
                    result.notImplemented()
                }
            }
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "quron_nuri/reminder")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "set" -> {
                        Reminder.save(this, call.argument<Int>("hour")!!, call.argument<Int>("minute")!!)
                        if (Build.VERSION.SDK_INT >= 33 &&
                            checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) !=
                            PackageManager.PERMISSION_GRANTED
                        ) {
                            pending = result
                            requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), 1)
                        } else {
                            result.success(true)
                        }
                    }
                    "cancel" -> {
                        Reminder.cancel(this)
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray,
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == 1) {
            val granted = grantResults.firstOrNull() == PackageManager.PERMISSION_GRANTED
            if (!granted) Reminder.cancel(this)
            pending?.success(granted)
            pending = null
        }
    }
}
