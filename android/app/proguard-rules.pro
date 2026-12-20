# Flutter wrapper & engine
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }

# Keep Drift / SQLite native bindings
-keep class org.sqlite.** { *; }
-dontwarn org.sqlite.**

# Keep flutter_local_notifications & Gson
-keep class com.dexterous.** { *; }
-keepattributes Signature, InnerClasses, EnclosingMethod

# Keep local_auth / AndroidX Biometric
-keep class androidx.biometric.** { *; }
-dontwarn androidx.biometric.**

# Ignore optional Play Core deferred components referenced by Flutter engine
-dontwarn com.google.android.play.core.**
