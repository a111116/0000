# HSAE Hotspot Diagnostic

Target device: F9210A, Android 8.1 / API 27 / ARMv7.

This diagnostic app tests the original HSAE Binder path only:
1. ServiceManager.getService("com.hsae.auto.IBINDER_SETTINGS_MANAGER")
2. ISystemSettingServices.queryBinder(1), transaction code 1
3. IHaseWifiManager.getWifiApState(), transaction code 3
4. openWifiAP(), transaction code 11
5. closeWifiAP(), transaction code 9

It intentionally does not fall back to Android WifiManager hotspot APIs. It requests no privileged permissions because declaring signature/privileged permissions in a normal APK does not grant them.

The GitHub Actions workflow builds a debug APK using Android SDK platform 35; the app itself retains minSdk/targetSdk 27 settings for the Android 8.1 target. The APK is experimental, not a finished product. On the car head unit, first use only the read-only “connect and query status” action; do not toggle the hotspot until Binder access and state decoding are verified.
