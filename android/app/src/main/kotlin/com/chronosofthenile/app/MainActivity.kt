package com.chronosofthenile.app

import android.Manifest
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.provider.Settings
import androidx.activity.result.contract.ActivityResultContracts
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import androidx.health.connect.client.HealthConnectClient
import androidx.health.connect.client.PermissionController
import androidx.health.connect.client.request.AggregateRequest
import androidx.health.connect.client.permission.HealthPermission
import androidx.health.connect.client.records.StepsRecord
import androidx.health.connect.client.time.TimeRangeFilter
import androidx.lifecycle.lifecycleScope
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.time.Instant
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

class MainActivity : FlutterFragmentActivity() {
    private val methods = "chronos_of_the_nile/tracking"
    private val healthMethods = "chronos_of_the_nile/health_connect"
    private val locations = "chronos_of_the_nile/tracking/location"
    private val capabilities = "chronos_of_the_nile/tracking/capability"
    private val permissionRequestCode = 9174
    private val backgroundPermissionRequestCode = 9175
    private var pendingPermissionResult: MethodChannel.Result? = null
    private var pendingBackgroundPermissionResult: MethodChannel.Result? = null
    private var pendingHealthPermissionResult: MethodChannel.Result? = null
    private val healthReadStepsPermission = HealthPermission.getReadPermission(StepsRecord::class)
    private val healthPermissionRequest = registerForActivityResult(
        PermissionController.createRequestPermissionResultContract(),
    ) { granted ->
        pendingHealthPermissionResult?.success(
            if (granted.contains(healthReadStepsPermission)) "granted" else "needed",
        )
        pendingHealthPermissionResult = null
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, methods)
            .setMethodCallHandler(::onMethodCall)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, healthMethods)
            .setMethodCallHandler(::onHealthMethodCall)
        EventChannel(flutterEngine.dartExecutor.binaryMessenger, locations)
            .setStreamHandler(TrackingEventStream { TrackingEventBus.locationSink = it })
        EventChannel(flutterEngine.dartExecutor.binaryMessenger, capabilities)
            .setStreamHandler(TrackingEventStream { TrackingEventBus.capabilitySink = it })
    }

    override fun onResume() {
        super.onResume()
        TrackingEventBus.capability(capabilityMap())
    }

    private fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "evaluateCapability" -> result.success(capabilityMap())
            "requestRequiredSessionPermissions" -> requestForegroundPermissions(result)
            "requestBackgroundTrackingPermission" -> requestBackgroundTrackingPermission(result)
            "startActiveSessionTracking" -> {
                if (!hasRequiredPermissions()) {
                    result.error("permission_missing", "Location permission is required.", null)
                    return
                }
                ContextCompat.startForegroundService(this, Intent(this, TrackingForegroundService::class.java))
                result.success(null)
            }
            "stopActiveSessionTracking" -> {
                stopService(Intent(this, TrackingForegroundService::class.java))
                result.success(null)
            }
            else -> result.notImplemented()
        }
    }

    private fun onHealthMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "availability" -> result.success(if (healthConnectAvailable()) "available" else "unavailable")
            "readStepsPermissionStatus" -> readHealthPermissionStatus(result)
            "requestReadStepsPermission" -> requestHealthPermission(result)
            "readAggregatedSteps" -> readAggregatedSteps(call, result)
            else -> result.notImplemented()
        }
    }

    // Health Connect reports its detailed availability through calls below.
    // API 26 is required by the compatible client library used by this app.
    private fun healthConnectAvailable(): Boolean =
        Build.VERSION.SDK_INT >= Build.VERSION_CODES.O

    private fun healthConnectClient(): HealthConnectClient = HealthConnectClient.getOrCreate(this)

    private fun readHealthPermissionStatus(result: MethodChannel.Result) {
        if (!healthConnectAvailable()) {
            result.success("needed")
            return
        }
        lifecycleScope.launch {
            try {
                val granted = withContext(Dispatchers.IO) { healthConnectClient().permissionController.getGrantedPermissions() }
                result.success(if (granted.contains(healthReadStepsPermission)) "granted" else "needed")
            } catch (error: Exception) {
                result.error("health_connect_error", "Health Connect permission status is unavailable.", null)
            }
        }
    }

    private fun requestHealthPermission(result: MethodChannel.Result) {
        if (!healthConnectAvailable()) {
            result.success("needed")
            return
        }
        if (pendingHealthPermissionResult != null) {
            result.error("request_in_progress", "A Health Connect permission request is already active.", null)
            return
        }
        pendingHealthPermissionResult = result
        healthPermissionRequest.launch(setOf(healthReadStepsPermission))
    }

    private fun readAggregatedSteps(call: MethodCall, result: MethodChannel.Result) {
        if (!healthConnectAvailable()) {
            result.error("health_connect_unavailable", "Health Connect is unavailable.", null)
            return
        }
        val startMillis = call.argument<Number>("startMillis")?.toLong()
        val endMillis = call.argument<Number>("endMillis")?.toLong()
        if (startMillis == null || endMillis == null || endMillis <= startMillis) {
            result.error("invalid_range", "A valid session time range is required.", null)
            return
        }
        lifecycleScope.launch {
            try {
                val response = withContext(Dispatchers.IO) {
                    healthConnectClient().aggregate(
                        AggregateRequest(
                            metrics = setOf(StepsRecord.COUNT_TOTAL),
                            timeRangeFilter = TimeRangeFilter.between(
                                Instant.ofEpochMilli(startMillis),
                                Instant.ofEpochMilli(endMillis),
                            ),
                        ),
                    )
                }
                val count = response[StepsRecord.COUNT_TOTAL] ?: 0L
                result.success(count.coerceAtMost(Int.MAX_VALUE.toLong()).toInt())
            } catch (error: Exception) {
                result.error("health_connect_error", "Health Connect steps are unavailable.", null)
            }
        }
    }

    private fun requestForegroundPermissions(result: MethodChannel.Result) {
        if (hasRequiredPermissions()) {
            result.success(capabilityMap())
            return
        }
        if (pendingPermissionResult != null) {
            result.error("request_in_progress", "A permission request is already active.", null)
            return
        }
        pendingPermissionResult = result
        val permissions = buildList {
            add(Manifest.permission.ACCESS_FINE_LOCATION)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) add(Manifest.permission.POST_NOTIFICATIONS)
        }.filter { ContextCompat.checkSelfPermission(this@MainActivity, it) != PackageManager.PERMISSION_GRANTED }
        ActivityCompat.requestPermissions(this, permissions.toTypedArray(), permissionRequestCode)
    }

    private fun requestBackgroundTrackingPermission(result: MethodChannel.Result) {
        if (!hasRequiredPermissions()) { result.success(capabilityMap()); return }
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q || hasBackgroundLocationPermission()) { result.success(capabilityMap()); return }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            startActivity(Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS).apply { data = Uri.fromParts("package", packageName, null) })
            result.success(capabilityMap() + mapOf("openedApplicationSettings" to true))
            return
        }
        if (pendingBackgroundPermissionResult != null) { result.error("request_in_progress", "A permission request is already active.", null); return }
        pendingBackgroundPermissionResult = result
        ActivityCompat.requestPermissions(this, arrayOf(Manifest.permission.ACCESS_BACKGROUND_LOCATION), backgroundPermissionRequestCode)
    }

    override fun onRequestPermissionsResult(requestCode: Int, permissions: Array<out String>, grantResults: IntArray) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        when (requestCode) {
            permissionRequestCode -> { pendingPermissionResult?.success(capabilityMap()); pendingPermissionResult = null }
            backgroundPermissionRequestCode -> { pendingBackgroundPermissionResult?.success(capabilityMap()); pendingBackgroundPermissionResult = null }
        }
    }

    private fun hasRequiredPermissions(): Boolean = ContextCompat.checkSelfPermission(this, Manifest.permission.ACCESS_FINE_LOCATION) == PackageManager.PERMISSION_GRANTED
    private fun hasBackgroundLocationPermission(): Boolean = Build.VERSION.SDK_INT < Build.VERSION_CODES.Q || ContextCompat.checkSelfPermission(this, Manifest.permission.ACCESS_BACKGROUND_LOCATION) == PackageManager.PERMISSION_GRANTED
    private fun capabilityMap(): Map<String, Boolean> = mapOf(
        "locationPermissionGranted" to hasRequiredPermissions(),
        "backgroundTrackingAvailable" to hasBackgroundLocationPermission(),
        "locationSourceAvailable" to true,
    )
}

private class TrackingEventStream(private val setSink: (EventChannel.EventSink?) -> Unit) : EventChannel.StreamHandler {
    override fun onListen(arguments: Any?, events: EventChannel.EventSink?) = setSink(events)
    override fun onCancel(arguments: Any?) = setSink(null)
}
