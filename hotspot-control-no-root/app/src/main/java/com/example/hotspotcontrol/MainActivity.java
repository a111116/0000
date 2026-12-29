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
        status.setText("当前为无 Root 模式。此版本通过系统热点设置页面进行操作，不会调用 su，也不会修改系统权限。");
        root.addView(status);
        Button open = new Button(this);
        open.setText("打开热点设置");
        root.addView(open, new LinearLayout.LayoutParams(-1, -2));
        open.setOnClickListener(v -> openTetherSettings());
        TextView note = new TextView(this);
        note.setTextSize(14);
        note.setPadding(0, 24, 0, 0);
        note.setText("说明：热点的开启和关闭由车机系统设置页面完成。本版本不宣称能够在应用内直接切换热点。");
        root.addView(note);
        setContentView(root);
    }

    private void openTetherSettings() {
        Intent intent = new Intent("android.settings.TETHER_SETTINGS");
        try {
            startActivity(intent);
            status.setText("已请求打开系统热点设置。请在系统页面中手动开启或关闭热点。");
        } catch (ActivityNotFoundException first) {
            try {
                startActivity(new Intent(Settings.ACTION_WIRELESS_SETTINGS));
                status.setText("车机未提供独立热点设置入口，已尝试打开无线网络设置。请在系统页面中查找热点/网络共享。");
            } catch (ActivityNotFoundException second) {
                status.setText("未找到系统网络设置页面。此车机可能使用厂商自定义设置入口。");
            }
        }
    }
}
