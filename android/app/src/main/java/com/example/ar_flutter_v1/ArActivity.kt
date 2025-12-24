package com.example.ar_flutter_v1

import android.os.Bundle
import androidx.activity.ComponentActivity
import io.github.sceneview.ar.ARSceneView
import io.github.sceneview.node.ModelNode
import io.github.sceneview.math.Position

class ArActivity : ComponentActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_ar)

        val arSceneView = findViewById<ARSceneView>(R.id.arSceneView)

        // Load model AFTER view is attached
        arSceneView.post {

            val modelInstance = arSceneView.engine.loadModel(
                context = this,
                glbFileLocation = "models/gun.glb"
            )

            val modelNode = ModelNode(
                modelInstance = modelInstance,
                scaleToUnits = 0.2f
            )

            modelNode.position = Position(0f, 0f, -1f)

            arSceneView.scene.children += modelNode
        }
    }
}
