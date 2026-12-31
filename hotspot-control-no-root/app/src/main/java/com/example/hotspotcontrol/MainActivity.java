package com.example.hotspotcontrol;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.IntentFilter;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.net.wifi.WifiManager;
import android.net.ConnectivityManager;
import android.os.Handler;
import android.os.Looper;
import java.lang.reflect.Method;
import com.android.dx.stock.ProxyBuilder;
import android.net.Uri;
import android.os.Bundle;
import android.provider.Settings;
import android.view.Gravity;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

public class MainActivity extends Activity {
    private TextView status;
    private TextView hotspotStateView;
    private boolean hotspotReceiverRegistered;

    private final BroadcastReceiver hotspotStateReceiver = new BroadcastReceiver() {
        @Override public void onReceive(Context context, Intent intent) {
            if (intent != null && "android.net.wifi.WIFI_AP_STATE_CHANGED".equals(intent.getAction())) {
                refreshHotspotStatus("收到系统热点状态广播");
            }
        }
    };

    @Override protected void onResume() {
        super.onResume();
        if (!hotspotReceiverRegistered) {
            IntentFilter filter = new IntentFilter("android.net.wifi.WIFI_AP_STATE_CHANGED");
            registerReceiver(hotspotStateReceiver, filter);
            hotspotReceiverRegistered = true;
        }
        refreshHotspotStatus("页面恢复");
    }

    @Override protected void onPause() {
        if (hotspotReceiverRegistered) {
            unregisterReceiver(hotspotStateReceiver);
            hotspotReceiverRegistered = false;
        }
        super.onPause();
    }

    private String hotspotStateLabel(int state) {
        switch (state) {
            case 10: return "正在关闭";
            case 11: return "已关闭";
            case 12: return "正在启动";
            case 13: return "已开启";
            case 14: return "启动失败";
            default: return "未知状态（" + state + "）";
        }
    }

    private void refreshHotspotStatus(String source) {
        if (hotspotStateView == null) return;
        try {
            WifiManager wifi = (WifiManager) getApplicationContext().getSystemService(WIFI_SERVICE);
            Method method = WifiManager.class.getMethod("getWifiApState");
            int state = ((Number) method.invoke(wifi)).intValue();
            hotspotStateView.setText("当前热点状态：" + hotspotStateLabel(state));
        } catch (Throwable e) {
            Throwable cause = e.getCause() == null ? e : e.getCause();
            hotspotStateView.setText("当前热点状态：读取失败（" + cause.getClass().getSimpleName() + "）");
        }
    }

    @Override public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setGravity(Gravity.CENTER_HORIZONTAL);
        root.setPadding(28, 32, 28, 28);

        TextView title = new TextView(this);
        title.setText("车机热点控制");
        title.setTextSize(25);
        root.addView(title);

        status = new TextView(this);
        status.setTextSize(15);
        status.setPadding(0, 24, 0, 20);
        status.setText("无 Root 诊断版。先检查系统资源与修改系统设置权限；原有热点设置入口保持不变。");

        hotspotStateView = new TextView(this);
        hotspotStateView.setTextSize(18);
        hotspotStateView.setPadding(0, 4, 0, 20);
        hotspotStateView.setText("当前热点状态：正在读取……");
        root.addView(hotspotStateView);

        Button enableTest = new Button(this);
        enableTest.setText("一键开关热点");
        enableTest.setTextSize(23);
        enableTest.setAllCaps(false);
        enableTest.setMinHeight(dp(82));
        enableTest.setPadding(dp(18), dp(14), dp(18), dp(14));
        LinearLayout.LayoutParams toggleParams = new LinearLayout.LayoutParams(-1, dp(88));
        toggleParams.bottomMargin = dp(10);
        root.addView(enableTest, toggleParams);
        enableTest.setOnClickListener(v -> toggleHotspotByTethering());

        Button home = new Button(this);
        home.setText("返回车机主页桌面");
        home.setTextSize(18);
        home.setAllCaps(false);
        LinearLayout.LayoutParams homeParams = new LinearLayout.LayoutParams(-1, dp(64));
        homeParams.bottomMargin = dp(14);
        root.addView(home, homeParams);
        home.setOnClickListener(v -> returnToHomeScreen());

        root.addView(status);

        Button check = new Button(this);
        check.setText("检查热点权限条件");
        root.addView(check, new LinearLayout.LayoutParams(-1, -2));
        check.setOnClickListener(v -> checkEnvironment());

        Button readState = new Button(this);
        readState.setText("读取当前热点状态（只读）");
        root.addView(readState, new LinearLayout.LayoutParams(-1, -2));
        readState.setOnClickListener(v -> readHotspotState());

        Button grant = new Button(this);
        grant.setText("打开本应用修改系统设置授权");
        root.addView(grant, new LinearLayout.LayoutParams(-1, -2));
        grant.setOnClickListener(v -> openWriteSettingsAccess());

        Button open = new Button(this);
        open.setText("打开 WLAN 热点设置");
        root.addView(open, new LinearLayout.LayoutParams(-1, -2));
        open.setOnClickListener(v -> openHotspotSettings());

        TextView note = new TextView(this);
        note.setTextSize(13);
        note.setPadding(0, 20, 0, 0);
        note.setText("点击上方按钮会按当前热点状态执行开启或关闭；不会读取或修改已保存的热点配置。");
        root.addView(note);
        setContentView(root);
    }

    private void checkEnvironment() {
        StringBuilder out = new StringBuilder();
        out.append("资源读取：");
        try {
            String[] values = Resources.getSystem().getStringArray(0x0107002c);
            out.append("成功，数组长度=").append(values.length).append("\n");
            for (int i = 0; i < values.length; i++) {
                out.append("[").append(i).append("] ").append(values[i]).append("\n");
            }
        } catch (Throwable e) {
            out.append("失败：").append(e.getClass().getSimpleName())
               .append(": ").append(e.getMessage()).append("\n");
        }

        boolean declared = getPackageManager().checkPermission(
            "android.permission.WRITE_SETTINGS", getPackageName()) == PackageManager.PERMISSION_GRANTED;
        out.append("WRITE_SETTINGS 声明/权限检查：").append(declared).append("\n");
        out.append("Settings.System.canWrite：");
        try {
            out.append(Settings.System.canWrite(this)).append("\n");
        } catch (Throwable e) {
            out.append("异常：").append(e.getClass().getSimpleName()).append("\n");
        }
        out.append("包名：").append(getPackageName());
        status.setText(out.toString());
    }


    private void readHotspotState() {
        StringBuilder out = new StringBuilder("热点状态读取（只读）\n");
        try {
            WifiManager wifi = (WifiManager) getApplicationContext()
                .getSystemService(WIFI_SERVICE);
            if (wifi == null) {
                status.setText(out.append("失败：WifiManager 服务不可用").toString());
                return;
            }

            Object value;
            String methodName;
            try {
                Method method = WifiManager.class.getMethod("getWifiApState");
                value = method.invoke(wifi);
                methodName = "getWifiApState";
            } catch (NoSuchMethodException missing) {
                Method method = WifiManager.class.getMethod("getWifiApEnabledState");
                value = method.invoke(wifi);
                methodName = "getWifiApEnabledState";
            }

            int state = ((Number) value).intValue();
            out.append("调用方法：").append(methodName).append("\n");
            out.append("原始状态值：").append(state).append("\n");
            switch (state) {
                case 10: out.append("状态：正在关闭（DISABLING）"); break;
                case 11: out.append("状态：已关闭（DISABLED）"); break;
                case 12: out.append("状态：正在启动（ENABLING）"); break;
                case 13: out.append("状态：已开启（ENABLED）"); break;
                case 14: out.append("状态：启动失败（FAILED）"); break;
                default: out.append("状态：未知状态值");
            }
        } catch (Throwable e) {
            Throwable cause = e;
            if (e.getCause() != null) cause = e.getCause();
            out.append("读取失败：").append(cause.getClass().getSimpleName());
            if (cause.getMessage() != null) {
                out.append("\n").append(cause.getMessage());
            }
        }
        out.append("\n未执行任何热点开关操作。");
        status.setText(out.toString());
    }


    // Reproduce the OEM TetherWifiSettings path: ConnectivityManager.startTethering(0, true, callback, handler).
    // This head unit explicitly rejects a null OnStartTetheringCallback.
    // DexMaker creates a runtime subclass because the callback type is hidden from the normal SDK.
    // Reflection keeps the OEM API call compatible with the ordinary SDK.
    private void toggleHotspotByTethering() {
        try {
            WifiManager wifi = (WifiManager) getApplicationContext().getSystemService(WIFI_SERVICE);
            ConnectivityManager cm = (ConnectivityManager) getSystemService(CONNECTIVITY_SERVICE);
            if (wifi == null || cm == null) throw new IllegalStateException("系统 Wi-Fi/Connectivity 服务不可用");

            Method getState = WifiManager.class.getMethod("getWifiApState");
            int state = ((Number) getState.invoke(wifi)).intValue();

            if (state == 13) {
                Method stop = ConnectivityManager.class.getMethod("stopTethering", int.class);
                stop.invoke(cm, 0);
                status.setText("已向系统发送关闭 Wi-Fi 热点请求（stopTethering(0)）。正在复查状态……");
                refreshHotspotStatus("关闭请求已发送");
                verifyTetheringState(wifi, "关闭");
                return;
            }
            if (state == 12) {
                status.setText("热点正在启动，请稍候；本次不重复发送开启请求。");
                verifyTetheringState(wifi, "启动");
                return;
            }
            if (state == 10) {
                status.setText("热点正在关闭，请稍候；本次不重复发送开启请求。");
                verifyTetheringState(wifi, "关闭");
                return;
            }

            Class<?> callbackClass = Class.forName(
                "android.net.ConnectivityManager$OnStartTetheringCallback");
            Method start = ConnectivityManager.class.getMethod(
                "startTethering", int.class, boolean.class, callbackClass, Handler.class);
            Object callback = ProxyBuilder.forClass(callbackClass)
                .dexCache(getCodeCacheDir())
                .handler((proxy, method, args) -> {
                    String name = method.getName();
                    if ("toString".equals(name)) return "HotspotControlTetherCallback";
                    if ("hashCode".equals(name)) return System.identityHashCode(proxy);
                    if ("equals".equals(name)) return proxy == (args == null ? null : args[0]);
                    // OEM callback methods onTetheringStarted/onTetheringFailed return void.
                    return null;
                })
                .build();
            start.invoke(cm, 0, true, callback, new Handler(Looper.getMainLooper()));
            status.setText("已向系统发送开启 Wi-Fi 热点请求（startTethering(0, true, ...)）。正在复查状态……");
            refreshHotspotStatus("开启请求已发送");
            verifyTetheringState(wifi, "开启");
        } catch (Throwable e) {
            Throwable cause = e.getCause() == null ? e : e.getCause();
            status.setText("原厂共享接口调用失败：" + cause.getClass().getSimpleName()
                + (cause.getMessage() == null ? "" : "\n" + cause.getMessage())
                + "\n没有改动热点配置，也没有使用 Root。");
        }
    }

    private void verifyTetheringState(WifiManager wifi, String action) {
        new Handler(Looper.getMainLooper()).postDelayed(() -> {
            try {
                Method getState = WifiManager.class.getMethod("getWifiApState");
                int state = ((Number) getState.invoke(wifi)).intValue();
                String label;
                switch (state) {
                    case 10: label = "正在关闭"; break;
                    case 11: label = "已关闭"; break;
                    case 12: label = "正在启动"; break;
                    case 13: label = "已开启"; break;
                    case 14: label = "启动失败"; break;
                    default: label = "未知状态";
                }
                status.setText("已发送" + action + "请求。\n热点状态：" + state + "（" + label + "）");
            } catch (Throwable e) {
                Throwable cause = e.getCause() == null ? e : e.getCause();
                status.setText("已发送" + action + "请求，但复查状态失败："
                    + cause.getClass().getSimpleName()
                    + (cause.getMessage() == null ? "" : "\n" + cause.getMessage()));
            }
        }, 3000);
    }

    private void testEnableHotspot() {
        status.setText("正在尝试通过系统 WifiManager 请求开启热点（不读取已保存配置）……");
        try {
            WifiManager wifi = (WifiManager) getApplicationContext()
                .getSystemService(WIFI_SERVICE);
            if (wifi == null) throw new IllegalStateException("WifiManager 服务不可用");

            // Pass null so the privileged system service can use its own stored
            // hotspot configuration. The app never reads or changes that config.
            Method setAp = WifiManager.class.getMethod(
                "setWifiApEnabled",
                Class.forName("android.net.wifi.WifiConfiguration"),
                boolean.class
            );
            Object result = setAp.invoke(wifi, new Object[] { null, true });
            status.setText("已调用 setWifiApEnabled(null, true)。返回值："
                + result + "\n等待系统更新热点状态……");

            new Handler(Looper.getMainLooper()).postDelayed(() -> {
                try {
                    Method getState = WifiManager.class.getMethod("getWifiApState");
                    int state = ((Number) getState.invoke(wifi)).intValue();
                    String label;
                    switch (state) {
                        case 10: label = "正在关闭"; break;
                        case 11: label = "已关闭"; break;
                        case 12: label = "正在启动"; break;
                        case 13: label = "已开启"; break;
                        case 14: label = "启动失败"; break;
                        default: label = "未知状态";
                    }
                    status.setText("开启请求返回：" + result
                        + "\n复查热点状态：" + state + "（" + label + "）");
                } catch (Throwable e) {
                    Throwable cause = e.getCause() == null ? e : e.getCause();
                    status.setText("开启请求返回：" + result
                        + "\n复查状态失败：" + cause.getClass().getSimpleName()
                        + (cause.getMessage() == null ? "" : "\n" + cause.getMessage()));
                }
            }, 2500);
        } catch (Throwable e) {
            Throwable cause = e.getCause() == null ? e : e.getCause();
            status.setText("开启调用失败：" + cause.getClass().getSimpleName()
                + (cause.getMessage() == null ? "" : "\n" + cause.getMessage())
                + "\n本次未读取或修改已保存热点配置；未绕过系统权限。");
        }
    }

    private int dp(float value) {
        return (int) (value * getResources().getDisplayMetrics().density + 0.5f);
    }

    private void returnToHomeScreen() {
        try {
            Intent home = new Intent(Intent.ACTION_MAIN);
            home.addCategory(Intent.CATEGORY_HOME);
            home.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            startActivity(home);
        } catch (Throwable e) {
            status.setText("返回车机主页失败：" + e.getClass().getSimpleName()
                + (e.getMessage() == null ? "" : "\\n" + e.getMessage()));
        }
    }

    private void openWriteSettingsAccess() {
        try {
            Intent intent = new Intent(Settings.ACTION_MANAGE_WRITE_SETTINGS,
                Uri.parse("package:" + getPackageName()));
            startActivity(intent);
            status.setText("已打开本应用的修改系统设置授权页。请查看开关状态，授权后返回并重新检查。");
        } catch (ActivityNotFoundException e) {
            status.setText("系统未提供修改系统设置授权页面。");
        }
    }

    private void openHotspotSettings() {
        // Confirmed on this head unit: resolves to Settings$TetherWifiSettingsActivity.
        Intent mediatekWifiTether = new Intent("mediatek.intent.action.WIFI_TETHER");
        try {
            startActivity(mediatekWifiTether);
            status.setText("已打开联发科 WLAN 热点设置。请在系统页面操作右上角开关。");
            return;
        } catch (ActivityNotFoundException ignored) {
            // Keep the known OEM entry as the preferred route; use fallbacks only if unavailable.
        }

        try {
            startActivity(new Intent("android.settings.TETHER_SETTINGS"));
            status.setText("已尝试打开系统热点和网络共享设置。");
        } catch (ActivityNotFoundException first) {
            try {
                startActivity(new Intent(Settings.ACTION_WIRELESS_SETTINGS));
                status.setText("已尝试打开无线网络设置。");
            } catch (ActivityNotFoundException second) {
                status.setText("未找到系统网络设置页面。");
            }
        }
    }
}
