package com.example.hsaehotspotdiag;

import android.app.Activity;
import android.os.Bundle;
import android.os.IBinder;
import android.os.Parcel;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.lang.reflect.Method;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

public class MainActivity extends Activity {
    private static final String TAG = "HSAE-Hotspot-Diag";
    private static final String SETTINGS_SERVICE = "com.hsae.auto.IBINDER_SETTINGS_MANAGER";
    private static final String SETTINGS_DESC = "com.hsae.autosdk.settings.ISystemSettingServices";
    private static final String WIFI_DESC = "com.hsae.autosdk.settings.wifi.IHaseWifiManager";
    private static final int TRANSACTION_QUERY_BINDER = 1;
    private static final int TRANSACTION_GET_AP_STATE = 3;
    private static final int TRANSACTION_CLOSE_AP = 9;
    private static final int TRANSACTION_OPEN_AP = 11;

    private final Handler main = new Handler(Looper.getMainLooper());
    private TextView output;
    private TextView stateView;
    private final StringBuilder log = new StringBuilder();

    @Override public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(24, 24, 24, 24);
        TextView title = new TextView(this);
        title.setText("HSAE 原厂热点诊断（Android 8.1）");
        title.setTextSize(22);
        root.addView(title);
        stateView = new TextView(this);
        stateView.setText("状态：尚未检测");
        stateView.setTextSize(18);
        stateView.setPadding(0, 18, 0, 18);
        root.addView(stateView);
        addButton(root, "连接并查询状态", () -> runTask("查询", () -> {
            int state = getApState();
            return "getWifiApState() = " + state + "（13 按原厂逻辑视为已开启）";
        }));
        addButton(root, "开启热点", () -> runTask("开启", () -> {
            callWifiVoid(TRANSACTION_OPEN_AP);
            return "openWifiAP() Binder 调用已返回；请再次查询确认实际状态";
        }));
        addButton(root, "关闭热点", () -> runTask("关闭", () -> {
            callWifiVoid(TRANSACTION_CLOSE_AP);
            return "closeWifiAP() Binder 调用已返回；请再次查询确认实际状态";
        }));
        addButton(root, "清空日志", () -> { log.setLength(0); output.setText(""); });
        ScrollView scroll = new ScrollView(this);
        output = new TextView(this);
        output.setTextSize(13);
        output.setTextIsSelectable(true);
        scroll.addView(output);
        root.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1));
        setContentView(root);
        append("诊断程序已启动。不会调用 Android 普通热点 API。");
        append("将直接尝试原厂 ServiceManager + HSAE Binder 协议。");
    }

    private interface Task { String run() throws Exception; }
    private void addButton(LinearLayout root, String label, Runnable action) {
        Button b = new Button(this);
        b.setText(label);
        root.addView(b, new LinearLayout.LayoutParams(-1, -2));
        b.setOnClickListener(v -> action.run());
    }
    private void runTask(String name, Task task) {
        append("开始：" + name);
        new Thread(() -> {
            try {
                String result = task.run();
                main.post(() -> {
                    append("成功返回：" + result);
                    if (result.contains("getWifiApState()")) stateView.setText("状态值：" + result.substring(result.indexOf('=') + 1).trim());
                });
            } catch (Throwable e) {
                String detail = e.getClass().getName() + ": " + String.valueOf(e.getMessage());
                android.util.Log.e(TAG, name + " failed", e);
                main.post(() -> append("失败：" + detail + "\n" + android.util.Log.getStackTraceString(e)));
            }
        }, "hsae-diagnostic").start();
    }
    private void append(String s) {
        String line = new SimpleDateFormat("HH:mm:ss", Locale.US).format(new Date()) + "  " + s + "\n";
        log.append(line);
        if (output != null) output.setText(log.toString());
        android.util.Log.i(TAG, s);
    }
    private IBinder getService(String name) throws Exception {
        Class<?> sm = Class.forName("android.os.ServiceManager");
        Method method = sm.getDeclaredMethod("getService", String.class);
        method.setAccessible(true);
        Object result = method.invoke(null, name);
        if (result == null) throw new IllegalStateException("ServiceManager.getService 返回 null：" + name);
        if (!(result instanceof IBinder)) throw new IllegalStateException("返回对象不是 IBinder：" + result.getClass());
        return (IBinder) result;
    }
    private IBinder getWifiBinder() throws Exception {
        append("查找系统服务：" + SETTINGS_SERVICE);
        IBinder settings = getService(SETTINGS_SERVICE);
        append("系统服务 Binder 已取得，alive=" + settings.isBinderAlive());
        Parcel data = Parcel.obtain();
        Parcel reply = Parcel.obtain();
        try {
            data.writeInterfaceToken(SETTINGS_DESC);
            data.writeInt(1);
            boolean ok = settings.transact(TRANSACTION_QUERY_BINDER, data, reply, 0);
            if (!ok) throw new IllegalStateException("queryBinder transact(1) 返回 false");
            reply.readException();
            IBinder wifi = reply.readStrongBinder();
            if (wifi == null) throw new IllegalStateException("queryBinder(1) 返回 null Binder");
            append("queryBinder(1) 成功，Wi-Fi Binder alive=" + wifi.isBinderAlive());
            return wifi;
        } finally {
            data.recycle();
            reply.recycle();
        }
    }
    private int getApState() throws Exception {
        IBinder wifi = getWifiBinder();
        Parcel data = Parcel.obtain();
        Parcel reply = Parcel.obtain();
        try {
            data.writeInterfaceToken(WIFI_DESC);
            boolean ok = wifi.transact(TRANSACTION_GET_AP_STATE, data, reply, 0);
            if (!ok) throw new IllegalStateException("getWifiApState transact(3) 返回 false");
            reply.readException();
            int state = reply.readInt();
            append("原厂 getWifiApState() 返回：" + state);
            return state;
        } finally {
            data.recycle();
            reply.recycle();
        }
    }
    private void callWifiVoid(int transaction) throws Exception {
        IBinder wifi = getWifiBinder();
        Parcel data = Parcel.obtain();
        Parcel reply = Parcel.obtain();
        try {
            data.writeInterfaceToken(WIFI_DESC);
            boolean ok = wifi.transact(transaction, data, reply, 0);
            if (!ok) throw new IllegalStateException("热点操作 transact(" + transaction + ") 返回 false");
            reply.readException();
            append("原厂热点操作事务 " + transaction + " 已执行");
        } finally {
            data.recycle();
            reply.recycle();
        }
    }
}
