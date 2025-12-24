package com.example.ar_flutter_v1;


import android.content.Intent;
import androidx.annotation.NonNull;
import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugin.common.MethodChannel;

public class MainActivity extends FlutterActivity {

    private static final String CHANNEL = "nishchoy/ar";

    @Override
    public void configureFlutterEngine(@NonNull FlutterEngine flutterEngine) {
        super.configureFlutterEngine(flutterEngine);

        new MethodChannel(
                flutterEngine.getDartExecutor().getBinaryMessenger(),
                CHANNEL
        ).setMethodCallHandler((call, result) -> {

            switch (call.method) {
                case "checkArSupport":
                    result.success(true); // later replace with real ARCore check
                    break;

                case "openArView":
                    startActivity(new Intent(this, ArActivity.class));
                    result.success(null);
                    break;

                default:
                    result.notImplemented();
                    break;
            }
        });
    }
}

