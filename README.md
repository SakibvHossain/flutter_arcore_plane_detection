# flutter_arcore_plane_detection

A Flutter + Android ARCore integration project that demonstrates **native AR session setup and plane detection** using **MethodChannel**.

This project focuses on **low-level ARCore integration**, not 3D model placement or SceneView abstractions.

---

## 🎯 Project Goal

The goal of this project is to:

- Open a native **ARCore camera session** from a Flutter app
- Detect **real-world surfaces (planes)**
- Display **ARCore feature points / plane dots**
- Understand the **native ARCore lifecycle** deeply instead of relying on heavy third-party abstractions

---

## ✅ What Is Implemented

- Flutter app with a button to open AR
- MethodChannel communication between Flutter and Android
- Native `ArActivity` launched from Flutter
- Camera permission handling
- ARCore session initialization
- **Plane detection working** (dots appear on detected surfaces)
- Stable AR camera feed

---

## ❌ What Is NOT Implemented (By Design)

- No 3D model placement
- No Sceneform / SceneView abstractions
- No `.glb` rendering
- No AR interactions (tap to place object)

This project intentionally stops at **plane detection** to keep scope minimal and stable.

---

## 🧱 Architecture Overview

```

Flutter UI
|
|  MethodChannel ("nishchoy/ar")
↓
MainActivity (FlutterActivity)
|
|  Intent
↓
ArActivity (Native Android)
|
|  ARCore Session
↓
Plane Detection (Feature Points)

````

---

## 🧩 Key Technologies Used

- Flutter
- MethodChannel
- Android ARCore
- Java / Kotlin (Native Android)
- AndroidX Activity
- ARCore SDK (`com.google.ar:core`)

---

## 🛠 Step-by-Step Implementation

### Step 1: Flutter UI
- Created a simple Flutter screen
- Added a button to open AR
- Used `MethodChannel` to call native Android code

---

### Step 2: MethodChannel Setup
- Channel name: `nishchoy/ar`
- Exposed methods:
  - `checkArSupport`
  - `openArView`

---

### Step 3: Native ArActivity
- Created a dedicated `ArActivity`
- Used `ComponentActivity`
- Loaded a simple `activity_ar.xml` with `ARSceneView`

---

### Step 4: Permissions
- Added camera permission in `AndroidManifest.xml`
- Requested runtime camera permission before opening AR

---

### Step 5: ARCore Configuration
- Added required ARCore metadata:
```xml
<meta-data
    android:name="com.google.ar.core"
    android:value="required" />
````

* Enabled AR camera and session
* Verified ARCore availability on device

---

### Step 6: Plane Detection

* AR session successfully detects:

  * Horizontal surfaces
  * Feature points
* Visual dots appear on real-world surfaces

✅ **This confirms plane detection is working correctly**

---

## ⚠️ Problems Faced (Real World)

This project intentionally documents the challenges faced:

### 1. Sceneform / SceneView Confusion

* Multiple versions
* Breaking API changes
* Java vs Kotlin mismatch
* Missing classes (`ModelNode`, `AnchorNode`, etc.)

➡️ **Decision:** Stop using SceneView for now

---

### 2. Lifecycle Conflicts

* `resume()`, `pause()`, `onResume()` confusion
* SceneView 2.x manages lifecycle internally

➡️ **Solution:** Let SceneView manage lifecycle automatically

---

### 3. Manifest Merge Errors

* Conflicting ARCore metadata
* `tools:replace` required

---

### 4. Kotlin vs Java Syntax Errors

* Accidentally using Kotlin lambdas in Java files
* Incorrect file conversions

➡️ **Lesson:** Keep language boundaries clean

---

## ✅ Final Stable Solution

* Minimal native ARCore setup
* No third-party abstractions
* Camera + plane detection works reliably
* Clean separation between Flutter and native AR

---

## 📱 Tested On

* Device: Infinix X6850
* Android version: Android 13
* ARCore supported device

---

## 🚀 Future Work (Optional)

* Add 3D model viewer in **pure Flutter** (`model_viewer_plus`)
* Separate AR model placement into a different project
* Use Unity + AR Foundation if full AR interactions are required

---
