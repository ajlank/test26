# Add project specific ProGuard rules here.

# Suppress Firebase verbose logging warnings
-dontwarn io.grpc.**
-dontwarn com.google.firebase.**
-dontwarn java.util.concurrent.Flow*

# Keep Firebase functionality
-keep class com.google.firebase.** { *; }
-keep class io.grpc.** { *; }

# Keep gRPC classes required for Firestore
-keep class io.grpc.internal.** { *; }
-keepclassmembers class io.grpc.** { *; }
-keepnames class io.grpc.** { *; }

# Keep OkHttp (used by Firestore)
-dontwarn okhttp3.**
-dontwarn okio.**
-keep class okhttp3.** { *; }
-keep class okio.** { *; }

# Keep native methods for SQLite/Drift
-keep class **.sqlite3.** { *; }
-keepclassmembers class * {
    native <methods>;
}

# Keep Drift database classes
-keep class drift.** { *; }
-keep class **$$TypeConverter { *; }

# Firebase Crashlytics
-keepattributes SourceFile,LineNumberTable
-keep public class * extends java.lang.Exception

# Widget classes - keep widget providers and related classes
-keep class com.ihadis.one_ummah.widget.** { *; }
-keep class * extends android.appwidget.AppWidgetProvider { *; }
-keep class * extends androidx.work.Worker { *; }
-keep class * extends androidx.work.ListenableWorker { *; }
