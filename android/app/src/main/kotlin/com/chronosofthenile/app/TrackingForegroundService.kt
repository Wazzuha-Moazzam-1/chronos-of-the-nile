package com.chronosofthenile.app

import android.Manifest
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.location.Location
import android.location.LocationListener
import android.location.LocationManager
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import androidx.core.app.NotificationCompat
import androidx.core.content.ContextCompat
import io.flutter.plugin.common.EventChannel

/**
 * Session-scoped foreground service. It starts only after the Flutter consent
 * flow has requested permissions and stops when that same session ends.
 */
class TrackingForegroundService : Service() {
    private val locationManager by lazy { getSystemService(Context.LOCATION_SERVICE) as LocationManager }
    private val capabilityHandler = Handler(Looper.getMainLooper())
    private val capabilityPoll = object : Runnable {
        override fun run() {
            publishCapability()
            capabilityHandler.postDelayed(this, capabilityPollIntervalMillis)
        }
    }

    private val locationListener = LocationListener { location ->
        publishLocation(location)
    }

    override fun onCreate() {
        super.onCreate()
        createChannel()
        startForeground(notificationId, notification())
        publishCapability()
        capabilityHandler.postDelayed(capabilityPoll, capabilityPollIntervalMillis)
        registerLocationUpdates()
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int = START_NOT_STICKY

    override fun onDestroy() {
        capabilityHandler.removeCallbacks(capabilityPoll)
        locationManager.removeUpdates(locationListener)
        publishCapability()
        super.onDestroy()
    }

    override fun onBind(intent: Intent?): IBinder? = null

    private fun registerLocationUpdates() {
        if (ContextCompat.checkSelfPermission(this, Manifest.permission.ACCESS_FINE_LOCATION) != PackageManager.PERMISSION_GRANTED) {
            return
        }
        locationManager.requestLocationUpdates(
            LocationManager.GPS_PROVIDER,
            10_000L,
            5f,
            locationListener,
            Looper.getMainLooper(),
        )
    }

    private fun publishLocation(location: Location) {
        val speedKph = location.speed.coerceAtLeast(0f) * 3.6f
        TrackingEventBus.location(mapOf(
            "timestampMillis" to location.time,
            "latitude" to location.latitude,
            "longitude" to location.longitude,
            "accuracyMeters" to location.accuracy,
            "speedKph" to speedKph,
        ))
    }

    private fun publishCapability() {
        TrackingEventBus.capability(mapOf(
            "locationPermissionGranted" to (ContextCompat.checkSelfPermission(this, Manifest.permission.ACCESS_FINE_LOCATION) == PackageManager.PERMISSION_GRANTED),
            "backgroundTrackingAvailable" to (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q || ContextCompat.checkSelfPermission(this, Manifest.permission.ACCESS_BACKGROUND_LOCATION) == PackageManager.PERMISSION_GRANTED),
            "locationSourceAvailable" to true,
        ))
    }

    private fun createChannel() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val channel = NotificationChannel(channelId, "Exploration tracking", NotificationManager.IMPORTANCE_LOW)
        channel.description = "Records permitted location updates during an active exploration session."
        getSystemService(NotificationManager::class.java).createNotificationChannel(channel)
    }

    private fun notification() = NotificationCompat.Builder(this, channelId)
        .setSmallIcon(android.R.drawable.ic_menu_mylocation)
        .setContentTitle("Chronos exploration is active")
        .setContentText("Recording permitted location updates for your active session.")
        .setOngoing(true)
        .build()

    companion object {
        private const val channelId = "chronos_exploration_tracking"
        private const val notificationId = 2101
        private const val capabilityPollIntervalMillis = 30000L
    }
}

/** Event sinks live with the Flutter activity while the service owns location updates. */
object TrackingEventBus {
    var locationSink: EventChannel.EventSink? = null
    var capabilitySink: EventChannel.EventSink? = null

    fun location(value: Map<String, Any>) = locationSink?.success(value)
    fun capability(value: Map<String, Boolean>) = capabilitySink?.success(value)
}
