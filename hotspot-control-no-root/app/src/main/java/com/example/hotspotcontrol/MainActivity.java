package com.example.hotspotcontrol;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.net.Uri;
import android.os.Bundle;
import android.provider.Settings;
import android.view.Gravity;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

public class MainActivity extends Activity {
    private TextView status;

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
        root.addView(status);

        Button check = new Button(this);
        check.setText("检查热点权限条件");
        root.addView(check, new LinearLayout.LayoutParams(-1, -2));
        check.setOnClickListener(v -> checkEnvironment());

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
        note.setText("诊断只读取资源和权限状态，不会自动切换热点。");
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
