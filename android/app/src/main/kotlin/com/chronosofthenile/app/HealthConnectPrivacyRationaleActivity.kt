package com.chronosofthenile.app

import android.app.Activity
import android.os.Bundle
import android.widget.LinearLayout
import android.widget.TextView

/** Health Connect's required in-app explanation for READ_STEPS permission. */
class HealthConnectPrivacyRationaleActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val padding = (24 * resources.displayMetrics.density).toInt()
        val content = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(padding, padding, padding, padding)
        }
        content.addView(TextView(this).apply {
            textSize = 22f
            text = "Health Connect step access"
        })
        content.addView(TextView(this).apply {
            textSize = 16f
            text = "Chronos reads your step total only when you choose Sync Health Connect steps during an active exploration session. The total is used locally for player-started exploration progress, retained locally until you delete it, and never sent to Firebase or Vertex."
        })
        setContentView(content)
    }
}
