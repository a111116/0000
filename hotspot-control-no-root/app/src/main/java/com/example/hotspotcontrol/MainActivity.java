package com.example.hotspotcontrol;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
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
        status.setTextSize(16);
        status.setPadding(0, 28, 0, 24);
        status.setText("无 Root 模式。优先尝试直接打开 WLAN 热点设置；若车机不支持，再打开系统热点设置。热点开关由你在系统页面手动操作。");
        root.addView(status);
        Button open = new Button(this);
        open.setText("打开 WLAN 热点开关");
        root.addView(open, new LinearLayout.LayoutParams(-1, -2));
        open.setOnClickListener(v -> openHotspotSettings());
        TextView note = new TextView(this);
        note.setTextSize(14);
        note.setPadding(0, 24, 0, 0);
        note.setText("本应用只跳转系统设置，不会调用 Root、自动点击或在后台强制切换热点。");
        root.addView(note);
        setContentView(root);
    }

    private void openHotspotSettings() {
        // AOSP Settings exposes this OEM-style action for the Wi-Fi hotspot detail page.
        Intent wifiTether = new Intent("com.android.settings.WIFI_TETHER_SETTINGS");
        try {
            startActivity(wifiTether);
            status.setText("已请求直接打开 WLAN 热点设置。请在系统页面确认并操作右上角开关。");
            return;
        } catch (ActivityNotFoundException ignored) {
            // Fall back to the broader tethering settings page.
        }

        try {
            startActivity(new Intent("android.settings.TETHER_SETTINGS"));
            status.setText("车机未提供 WLAN 热点直达入口，已打开热点和网络共享设置。请继续进入 WLAN 热点。");
        } catch (ActivityNotFoundException first) {
            try {
                startActivity(new Intent(Settings.ACTION_WIRELESS_SETTINGS));
                status.setText("未找到独立热点入口，已尝试打开无线网络设置。请在系统页面查找热点/网络共享。");
            } catch (ActivityNotFoundException second) {
                status.setText("未找到系统网络设置页面。");
            }
        }
    }
}
