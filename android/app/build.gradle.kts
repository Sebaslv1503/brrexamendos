plugins {
    id("com.android.application")
    id("kotlin-android")
    id("com.google.gms.google-services") // 🔥 Firebase
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.brrexamendos"

    // 🔥 OBLIGATORIO para geolocator, path_provider y notificaciones
    compileSdk = 36

    ndkVersion = flutter.ndkVersion

    defaultConfig {
        applicationId = "com.example.brrexamendos"

        // 🔥 Firebase + plugins modernos
        minSdk = flutter.minSdkVersion
        targetSdk = 36

        versionCode = 1
        versionName = "1.0"

        multiDexEnabled = true
    }

    compileOptions {
        // 🔥 NECESARIO para flutter_local_notifications
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = "11"
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
            isMinifyEnabled = false
            isShrinkResources = false
        }
    }
}

flutter {
    source = "../.."
}

dependencies {

    // 🔥 DESUGARING OBLIGATORIO (ERROR QUE TENÍAS)
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.4")

    // 🔥 Firebase BOM (maneja versiones automáticamente)
    implementation(platform("com.google.firebase:firebase-bom:32.7.2"))

    // 🔔 Firebase Core
    implementation("com.google.firebase:firebase-analytics")

    // 🔐 Firebase Auth
    implementation("com.google.firebase:firebase-auth")

    // 🧾 Firestore
    implementation("com.google.firebase:firebase-firestore")

    // 🔔 Firebase Cloud Messaging
    implementation("com.google.firebase:firebase-messaging")

    // 📍 Geolocalización
    implementation("com.google.android.gms:play-services-location:21.0.1")
}
