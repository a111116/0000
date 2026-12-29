# Hotspot Root Check

A separate, read-only Android test app for the car head unit.

It runs only `/system/xbin/su 0 id` after the user taps the test button. It does not query or change Wi-Fi/hotspot state and does not invoke any hotspot Binder transaction.

Package: `com.example.hotspotrootcheck`
Minimum/target SDK: 27
