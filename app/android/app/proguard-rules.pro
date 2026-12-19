# Room creates its generated database classes by reflection (WorkManager, used by the ads library). Without this
# R8 drops their constructors and the release app crashes at start-up.
-keep class * extends androidx.room.RoomDatabase { <init>(); }

# Razorpay checkout (razorpay_flutter). The Flutter Gradle plugin applies this file to R8 release builds.
-keepattributes *Annotation*
-dontwarn com.razorpay.**
-keep class com.razorpay.** {*;}
-optimizations !method/inlining/
-keepclasseswithmembers class * {
  public void onPayment*(...);
}
