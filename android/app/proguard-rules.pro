# Add project specific ProGuard rules here.
# By default, the flags in this file are appended to flags specified
# in /usr/local/Cellar/android-sdk/24.3.3/tools/proguard/proguard-android.txt
# You can edit the include path and order by changing the proguardFiles
# directive in build.gradle.
#
# For more details, see
#   http://developer.android.com/guide/developing/tools/proguard.html

# react-native-reanimated
-keep class com.swmansion.reanimated.** { *; }
-keep class com.facebook.react.turbomodule.** { *; }

# Add any project specific keep options here:


# ============================================
# 移除偵錯日誌以提升安全性（自動由 Expo Config Plugin 添加）
# ============================================

# 移除 android.util.Log 的所有調用
# 這會移除所有第三方庫中的 Log.d, Log.v, Log.i, Log.w, Log.e, Log.wtf, Log.println, Log.getStackTraceString, Log.isLoggable
-assumenosideeffects class android.util.Log {
    public static *** d(...);
    public static *** v(...);
    public static *** i(...);
    public static *** w(...);
    public static *** e(...);
    public static *** wtf(...);
    public static *** println(...);
    public static *** getStackTraceString(...);
    public static *** isLoggable(...);
}

# 移除 Throwable.printStackTrace() 的所有調用（包括所有重載版本）
-assumenosideeffects class java.lang.Throwable {
    public *** printStackTrace();
    public *** printStackTrace(java.io.PrintStream);
    public *** printStackTrace(java.io.PrintWriter);
}

# 移除 Exception.printStackTrace() 調用
-assumenosideeffects class java.lang.Exception {
    public *** printStackTrace();
    public *** printStackTrace(java.io.PrintStream);
    public *** printStackTrace(java.io.PrintWriter);
}

# 移除 IOException.printStackTrace() 調用
-assumenosideeffects class java.io.IOException {
    public *** printStackTrace();
    public *** printStackTrace(java.io.PrintStream);
    public *** printStackTrace(java.io.PrintWriter);
}

# 注意：R8（現代 Android 編譯工具）已經包含了高度優化
# 使用 proguard-android-optimize.txt 而不是 proguard-android.txt
# 可以啟用更多優化功能，有助於移除條件分支中的日誌調用


# ============================================
# 代碼混淆保護 - 防止 Java 程式碼反編譯（自動由 Expo Config Plugin 添加）
# ============================================

# 啟用更強的混淆和優化
-optimizationpasses 5
-dontpreverify

# 混淆選項
-optimizations !code/simplification/arithmetic,!code/simplification/cast,!field/*,!class/merging/*
-allowaccessmodification

# 移除源文件名稱（防止反編譯時顯示原始文件名）
-renamesourcefileattribute SourceFile

# 移除行號信息（防止反編譯時顯示原始行號）
-keepattributes SourceFile,LineNumberTable
-assumenosideeffects class android.util.Log {
    public static *** v(...);
    public static *** d(...);
    public static *** i(...);
    public static *** w(...);
    public static *** e(...);
}

# 移除 Kotlin 內省檢查（優化）
-assumenosideeffects class kotlin.jvm.internal.Intrinsics {
    static void checkNotNull(java.lang.Object);
    static void checkNotNull(java.lang.Object, java.lang.String);
}

# 移除所有調試信息
-keepattributes *Annotation*
-dontwarn kotlin.**
-dontwarn kotlinx.**
-dontwarn javax.annotation.**

# ============================================
# Expo 模組保護（必要！Expo 模組透過反射載入，R8 無法追蹤）
# expo-sharing / expo-file-system 等模組的 AAR 不含 consumer ProGuard rules，
# 若不 keep，R8 會將 SharingModule、FileSystemModule 等類視為死碼移除，
# 導致 JS 端呼叫 native 功能時靜默失敗。
# ============================================
-keep class expo.modules.** { *; }
-keep class expo.** { *; }

# 所有 ContentProvider 子類的類名不可混淆（在 AndroidManifest.xml 中以全名引用）
-keep class * extends android.content.ContentProvider { *; }

# ============================================
# React Native / Hermes 保護
# ============================================
-keep class com.facebook.react.** { *; }
-keep class com.facebook.hermes.** { *; }
-keep class com.facebook.jni.** { *; }

# MainActivity & MainApplication
-keep class com.upower.evccid.development.MainActivity { *; }
-keep class com.upower.evccid.development.MainApplication { *; }
