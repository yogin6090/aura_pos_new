package com.example.aura_pos

import android.os.Bundle
import com.google.android.gms.maps.MapsInitializer
import com.google.android.gms.maps.OnMapsSdkInitializedCallback
import io.flutter.embedding.android.FlutterActivity

class MainActivity: FlutterActivity(), OnMapsSdkInitializedCallback {
    override fun onCreate(savedInstanceState: Bundle?) {
        // Initialize Maps renderer BEFORE super.onCreate() so legacy renderer is used.
        // Use 'this' as Context here — applicationContext is not ready yet before super.
        try {
            MapsInitializer.initialize(this, MapsInitializer.Renderer.LEGACY, this)
        } catch (e: Exception) {
            e.printStackTrace()
        }
        super.onCreate(savedInstanceState)
    }

    override fun onMapsSdkInitialized(renderer: MapsInitializer.Renderer) {
        when (renderer) {
            MapsInitializer.Renderer.LATEST -> println("Maps: using LATEST renderer.")
            MapsInitializer.Renderer.LEGACY -> println("Maps: using LEGACY renderer.")
        }
    }
}
