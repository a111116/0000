package com.example.hotspotrootcheck;

import android.app.Activity;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.util.concurrent.TimeUnit;

public class MainActivity extends Activity {
    private TextView result;
    private Button test;

    @Override public void onCreate(Bundle state) {
        super.onCreate(state);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(24, 24, 24, 24);
        TextView title = new TextView(this);
        title.setText("热点 Root 权限检测");
        title.setTextSize(23);
        root.addView(title);
        TextView note = new TextView(this);
        note.setText("本程序只运行 /system/xbin/su 0 id，不读取或修改热点状态，也不会执行热点开关命令。\n请点击下方按钮测试。\n");
        note.setTextSize(16);
        root.addView(note);
        test = new Button(this);
        test.setText("检测 Root 身份");
        root.addView(test);
        result = new TextView(this);
        result.setTextIsSelectable(true);
        result.setTextSize(15);
        ScrollView scroll = new ScrollView(this);
        scroll.addView(result);
        root.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1));
        setContentView(root);
        test.setOnClickListener(v -> runCheck());
    }

    private void runCheck() {
        test.setEnabled(false);
        result.setText("正在执行只读身份检测…");
        new Thread(() -> {
            StringBuilder out = new StringBuilder();
            int exit = -999;
            try {
                Process p = new ProcessBuilder("/system/xbin/su", "0", "id").redirectErrorStream(true).start();
                boolean ended = p.waitFor(8, TimeUnit.SECONDS);
                if (!ended) {
                    p.destroyForcibly();
                    out.append("检测超时（8 秒）。");
                } else {
                    exit = p.exitValue();
                    BufferedReader reader = new BufferedReader(new InputStreamReader(p.getInputStream()));
                    String line;
                    while ((line = reader.readLine()) != null) out.append(line).append('\n');
                    out.append("退出码：").append(exit).append('\n');
                    if (exit == 0 && out.toString().contains("uid=0")) out.append("结论：APK 进程成功取得 UID 0。\n");
                    else out.append("结论：未确认取得 Root。\n");
                }
            } catch (Throwable e) {
                out.append(e.getClass().getName()).append(": ").append(String.valueOf(e.getMessage())).append('\n');
                out.append("结论：APK 无法启动 su 或检测过程异常。\n");
            }
            final String text = out.toString();
            runOnUiThread(() -> { result.setText(text); test.setEnabled(true); });
        }, "root-check").start();
    }
}
