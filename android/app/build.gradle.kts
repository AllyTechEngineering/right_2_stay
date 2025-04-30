plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.allytechllc.right_2_stay"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions { jvmTarget = JavaVersion.VERSION_17.toString() }

    defaultConfig {
        applicationId = "com.allytechllc.right_2_stay"
        minSdk = 21
        targetSdk = 34
        // Versicode is the build number
        versionCode = 1
        versionName = "1.0.0"
        manifestPlaceholders["applicationName"] = "io.flutter.app.FlutterApplication"
    }

    signingConfigs {
        create("release") {
            storeFile = file("keystore/release.keystore")
            storePassword =
                    System.getenv("KEYSTORE_PASSWORD")
                            ?: project.property("KEYSTORE_PASSWORD") as String
            keyAlias = System.getenv("KEY_ALIAS") ?: project.property("KEY_ALIAS") as String
            keyPassword =
                    System.getenv("KEY_PASSWORD") ?: project.property("KEY_PASSWORD") as String
        }
    }

    buildTypes {
        release {
            // Enable code shrinking
            isMinifyEnabled = true
            // Enable resource shrinking
            isShrinkResources = true

            signingConfig = signingConfigs.getByName("release")

            proguardFiles(
                    getDefaultProguardFile("proguard-android-optimize.txt"),
                    "proguard-rules.pro"
            )
            ndk {
                debugSymbolLevel = DebugSymbolLevel.SYMBOL_TABLE
            }
        }
    }
}

flutter { source = "../.." }
