# HSAE Hotspot Diagnostic

Target: Android 8.1 / API 27 / ARMv7 compatible.

This diagnostic app tests the original HSAE Binder path only:
1. ServiceManager.getService("com.hsae.auto.IBINDER_SETTINGS_MANAGER")
2. ISystemSettingServices.queryBinder(1), transaction code 1
3. IHaseWifiManager.getWifiApState(), transaction code 3
4. openWifiAP(), transaction code 11
5. closeWifiAP(), transaction code 9

It intentionally does not fall back to Android WifiManager hotspot APIs. It requests no privileged permissions because declaring signature/privileged permissions in a normal APK does not grant them.

Build artifact is a debug APK. It is an experimental diagnostic, not a finished product. Verify read-only status first before testing hotspot toggle.
