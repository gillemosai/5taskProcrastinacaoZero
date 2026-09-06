# Add project specific ProGuard rules here.
# You can control the set of applied configuration files using the
# proguardFiles setting in build.gradle.
#
# For more details, see
#   http://developer.android.com/guide/developing/tools/proguard.html

# Preservar informacao de linha para stack traces legiveis no Play Console
-keepattributes SourceFile,LineNumberTable
-keepattributes *Annotation*,Signature,Exceptions,InnerClasses,EnclosingMethod

# --- Capacitor bridge / plugins (reflexao via @CapacitorPlugin) ---
-keep class com.getcapacitor.** { *; }
-keep class com.getcapacitor.plugin.** { *; }
-keep @com.getcapacitor.annotation.CapacitorPlugin class * { *; }
-keep class * extends com.getcapacitor.Plugin { *; }
-keepclassmembers class * {
    @com.getcapacitor.annotation.PluginMethod <methods>;
    @com.getcapacitor.PluginMethod <methods>;
}

# --- WebView <-> JS interface ---
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}

# --- Plugins instalados ---
-keep class com.capacitorjs.plugins.** { *; }
-keep class com.getcapacitor.community.** { *; }
-keep class io.ionic.** { *; }

# --- Cordova (plugins legados usados pelo Capacitor) ---
-keep class org.apache.cordova.** { *; }
-dontwarn org.apache.cordova.**

# --- Firebase ---
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**

# --- SQLite community plugin ---
-keep class io.liteglue.** { *; }
-keep class org.sqlite.** { *; }
-dontwarn org.sqlite.**

# Suprimir avisos comuns de bibliotecas opcionais
-dontwarn javax.annotation.**
-dontwarn javax.annotation.concurrent.**
-dontwarn kotlin.**

# Anotacoes de compilacao ausentes em runtime (ErrorProne / Guava / Checker)
-dontwarn com.google.errorprone.annotations.**
-dontwarn com.google.errorprone.annotations.CanIgnoreReturnValue
-dontwarn com.google.errorprone.annotations.CheckReturnValue
-dontwarn com.google.errorprone.annotations.Immutable
-dontwarn com.google.errorprone.annotations.RestrictedApi
-dontwarn com.google.j2objc.annotations.**
-dontwarn org.checkerframework.**
-dontwarn javax.lang.model.element.Modifier
-dontwarn com.google.auto.value.**
