package io.github.cherwing.mixspacepp;

import android.app.Activity;
import android.content.Intent;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

/** MIUIX-style main page with floating bottom tabs: 主页 / 分身 / 关于. */
public final class MainActivity extends Activity {
    private int bg, card, ink, muted, accent, divider, green, red;
    private TextView statusTitle, statusDetail, statusDot;
    private View[] pages;
    private TextView[] tabLabels;
    private ManagementActivity management;

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        boolean dark = (getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK)
                == Configuration.UI_MODE_NIGHT_YES;
        bg = Color.parseColor(dark ? "#161616" : "#F7F7F7");
        card = Color.parseColor(dark ? "#262626" : "#FFFFFF");
        ink = Color.parseColor(dark ? "#F2F2F2" : "#1A1A1A");
        muted = Color.parseColor(dark ? "#9A9A9A" : "#8A8A8A");
        accent = Color.parseColor(dark ? "#5B9BFF" : "#3482FF");
        divider = Color.parseColor(dark ? "#333333" : "#EFEFEF");
        green = Color.parseColor("#34C759");
        red = Color.parseColor("#FF3B30");
        getWindow().getDecorView().setSystemUiVisibility(dark ? 0
                : View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR | View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR);

        FrameLayout frame = new FrameLayout(this);
        frame.setBackgroundColor(bg);
        pages = new View[]{homePage(), clonesPage(), aboutPage()};
        for (View page : pages) {
            frame.addView(page, new FrameLayout.LayoutParams(-1, -1));
        }
        frame.addView(tabBar(), tabBarParams());
        setContentView(frame);
        selectTab(0);
        checkStatus();
    }

    @Override protected void onResume() {
        super.onResume();
        checkStatus();
    }

    // ---------- pages ----------

    private View homePage() {
        LinearLayout root = pageRoot();
        root.addView(text("MiXspace++", 34, ink, true));
        TextView subtitle = text("多分身模块 · 1.2.39 · HyperOS 3 / 4", 14, muted, false);
        subtitle.setPadding(dp(2), dp(6), 0, dp(24));
        root.addView(subtitle);

        LinearLayout statusCard = cardBox();
        LinearLayout row = new LinearLayout(this);
        row.setGravity(Gravity.CENTER_VERTICAL);
        statusDot = new TextView(this);
        statusDot.setBackground(circle(green));
        LinearLayout.LayoutParams dotP = new LinearLayout.LayoutParams(dp(10), dp(10));
        dotP.rightMargin = dp(10);
        row.addView(statusDot, dotP);
        statusTitle = text("检测中…", 17, ink, true);
        row.addView(statusTitle);
        statusCard.addView(row);
        statusDetail = text("", 13, muted, false);
        statusDetail.setPadding(dp(20), dp(8), 0, 0);
        statusCard.addView(statusDetail);
        root.addView(statusCard);

        root.addView(sectionLabel("功能"));
        LinearLayout func = cardBox();
        func.setPadding(dp(20), dp(4), dp(20), dp(4));
        func.addView(menuRow("分身管理", "九个槽位 · 创建 / 删除分身", () -> selectTab(1)));
        func.addView(dividerView());
        func.addView(menuRow("双开设置", "系统设置 → 应用双开，九槽位注入",
                () -> openSettings()));
        root.addView(func);

        root.addView(sectionLabel("关于模块"));
        LinearLayout about = cardBox();
        about.addView(body("模块额外增加系统分身数量，使系统最多支持 9 个分身（系统自带一个，模块提供八个位置：998 / 997 / 996 / 995 / 994 / 993 / 992 / 991）。支持 HyperOS 3 / HyperOS 4 双兼容。"));
        about.addView(dividerView());
        about.addView(infoRow("版本", "1.2.39（10059）"));
        about.addView(infoRow("作者", "CHERWIN"));
        about.addView(infoRow("模块 ID", "mi_xspace_pp"));
        about.addView(infoRow("包名", "io.github.cherwing.mixspacepp"));
        root.addView(about);
        return scrollWrap(root);
    }

    private View clonesPage() {
        management = new ManagementActivity();
        return management.embed(this);
    }

    private View aboutPage() {
        LinearLayout root = pageRoot();
        root.addView(text("关于", 34, ink, true));
        TextView subtitle = text("链接 · 致谢 · 说明", 14, muted, false);
        subtitle.setPadding(dp(2), dp(6), 0, dp(24));
        root.addView(subtitle);

        root.addView(sectionLabel("链接"));
        LinearLayout links = cardBox();
        links.setPadding(dp(20), dp(4), dp(20), dp(4));
        links.addView(menuRow("在 GitHub 查看源码", "CHERWING/MiXspacePlusPlus",
                () -> open("https://github.com/CHERWING/MiXspacePlusPlus")));
        links.addView(dividerView());
        links.addView(menuRow("反馈问题", "GitHub Issues",
                () -> open("https://github.com/CHERWING/MiXspacePlusPlus/issues")));
        links.addView(dividerView());
        links.addView(menuRow("原项目（上游）", "isxlan0/MiAppRepeatedlyPass",
                () -> open("https://github.com/isxlan0/MiAppRepeatedlyPass")));
        root.addView(links);

        root.addView(sectionLabel("致谢"));
        LinearLayout thanks = cardBox();
        thanks.addView(body("感谢 libxposed、LSPosed、KernelSU、Magisk 与 Android Open Source Project 提供的接口、运行框架与实现参考。原始转发库来自适配设备的 HyperOS ROM；小米 / HyperOS 系统组件并非本项目原创，其权利归相应权利人。"));
        root.addView(thanks);

        root.addView(sectionLabel("卸载说明"));
        LinearLayout uninstall = cardBox();
        uninstall.addView(body("卸载之前请先在「应用设置 → 应用双开 → 设置」中选择「删除双开账户」，然后卸载 LSP 模块 APK，最后卸载 Magisk / KernelSU 模块，否则可能导致系统异常。删除双开账户会清除分身数据，请先备份。模块卸载脚本不会自动清理分身或卸载 APK。"));
        root.addView(uninstall);

        root.addView(sectionLabel("免责声明"));
        LinearLayout disclaimer = cardBox();
        disclaimer.addView(body("1. 仅供学习交流：本项目用于 Android 系统分身机制与 Xposed 技术的学习、交流和研究。\n\n2. 风险自担：使用本模块可能造成分身数据丢失、应用异常、系统无法启动或其他损失。使用者应自行评估并承担风险；在适用法律允许的范围内，开发者不对使用本模块导致的数据丢失、系统异常或其他直接、间接损失承担责任。\n\n3. 自行备份：安装、升级、使用和卸载前，请备份重要数据并确认恢复方法。删除双开账户会删除分身数据，卸载模块不能恢复已删除的数据。\n\n4. 不作保证：项目按现状提供，不保证适配所有设备、系统版本或应用。本项目与小米及上述参考项目不存在官方合作或背书关系。\n\n请在下载、安装或使用本模块前，阅读并理解上述说明；无法接受相关风险时，请勿使用。\n\n本项目原创代码使用 MIT License；依赖项目与系统组件遵循各自许可证。"));
        root.addView(disclaimer);

        TextView footer = text("MiXspace++ · 开源项目", 12, muted, false);
        footer.setGravity(Gravity.CENTER);
        footer.setPadding(0, dp(20), 0, 0);
        root.addView(footer);
        return scrollWrap(root);
    }

    // ---------- floating tab bar ----------

    private FrameLayout.LayoutParams tabBarParams() {
        FrameLayout.LayoutParams params = new FrameLayout.LayoutParams(-2, -2);
        params.gravity = Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL;
        params.bottomMargin = dp(28);
        return params;
    }

    private View tabBar() {
        LinearLayout bar = new LinearLayout(this);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setPadding(dp(6), dp(6), dp(6), dp(6));
        GradientDrawable shape = new GradientDrawable();
        shape.setColor(card);
        shape.setCornerRadius(dp(32));
        shape.setStroke(Math.max(1, dp(1) / 2), divider);
        bar.setBackground(shape);
        bar.setElevation(dp(8));
        String[] names = {"主页", "分身", "关于"};
        tabLabels = new TextView[names.length];
        for (int i = 0; i < names.length; i++) {
            final int index = i;
            TextView tab = text(names[i], 15, muted, true);
            tab.setGravity(Gravity.CENTER);
            tab.setPadding(dp(28), dp(10), dp(28), dp(10));
            tab.setOnClickListener(v -> selectTab(index));
            tabLabels[i] = tab;
            bar.addView(tab);
        }
        return bar;
    }

    private void selectTab(int index) {
        for (int i = 0; i < pages.length; i++) {
            pages[i].setVisibility(i == index ? View.VISIBLE : View.GONE);
            boolean selected = i == index;
            tabLabels[i].setTextColor(selected ? Color.WHITE : muted);
            GradientDrawable pill = new GradientDrawable();
            pill.setColor(selected ? accent : Color.TRANSPARENT);
            pill.setCornerRadius(dp(26));
            tabLabels[i].setBackground(pill);
        }
        if (index == 1 && management != null) management.refreshFromTab();
    }

    // ---------- status / actions ----------

    private void checkStatus() {
        // XposedService binds asynchronously after process start; a single
        // immediate read races it and falsely reports 未连接. Poll briefly
        // and only show the disconnected state after the grace period.
        new Thread(() -> {
            Handler main = new Handler(Looper.getMainLooper());
            for (int i = 0; i < 20; i++) {
                try {
                    ActivationStatus status = ActivationStatus.read();
                    if (status != null && !status.problem) {
                        main.post(() -> showStatus(status));
                        return;
                    }
                    if (i == 19) main.post(() -> showStatus(status));
                } catch (Throwable ignored) {
                }
                try { Thread.sleep(300); } catch (InterruptedException e) { return; }
            }
        }, "MiApp-status").start();
    }

    private void showStatus(ActivationStatus status) {
        if (status == null || statusTitle == null) return;
        statusTitle.setText(status.title == null ? "" : status.title);
        StringBuilder detail = new StringBuilder();
        if (status.framework != null && !status.framework.isEmpty()) detail.append(status.framework);
        if (status.detail != null && !status.detail.isEmpty()) {
            if (detail.length() > 0) detail.append("\n");
            detail.append(status.detail);
        }
        statusDetail.setText(detail.toString());
        statusDetail.setVisibility(detail.length() > 0 ? View.VISIBLE : View.GONE);
        statusDot.setBackground(circle(status.problem ? red : green));
    }

    private void open(String url) {
        try {
            startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(url)));
        } catch (Throwable e) {
            Toast.makeText(this, "未找到可打开链接的应用", Toast.LENGTH_SHORT).show();
        }
    }

    private void openSettings() {
        try {
            Intent intent = new Intent();
            intent.setClassName("com.miui.securitycore",
                    "com.miui.xspace.ui.activity.XSpaceSettingActivity");
            startActivity(intent);
        } catch (Throwable e) {
            Toast.makeText(this, "请从系统设置 → 应用双开进入", Toast.LENGTH_SHORT).show();
        }
    }

    // ---------- ui helpers ----------

    private int dp(int n) {
        return Math.round(n * getResources().getDisplayMetrics().density);
    }

    private LinearLayout pageRoot() {
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(dp(16), dp(56), dp(16), dp(120));
        return root;
    }

    private View scrollWrap(LinearLayout root) {
        ScrollView scroll = new ScrollView(this);
        scroll.setBackgroundColor(bg);
        scroll.setFillViewport(true);
        scroll.addView(root);
        return scroll;
    }

    private TextView text(String value, int sp, int color, boolean bold) {
        TextView view = new TextView(this);
        view.setText(value);
        view.setTextSize(sp);
        view.setTextColor(color);
        if (bold) view.setTypeface(Typeface.DEFAULT_BOLD);
        return view;
    }

    private TextView body(String value) {
        TextView view = text(value, 14, ink, false);
        view.setLineSpacing(dp(5), 1f);
        return view;
    }

    private TextView sectionLabel(String value) {
        TextView view = text(value, 13, muted, false);
        view.setPadding(dp(6), dp(22), 0, dp(8));
        return view;
    }

    private LinearLayout cardBox() {
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(dp(20), dp(18), dp(20), dp(18));
        GradientDrawable shape = new GradientDrawable();
        shape.setColor(card);
        shape.setCornerRadius(dp(20));
        box.setBackground(shape);
        return box;
    }

    private View dividerView() {
        View view = new View(this);
        view.setBackgroundColor(divider);
        LinearLayout.LayoutParams params =
                new LinearLayout.LayoutParams(-1, Math.max(1, dp(1) / 2));
        params.topMargin = dp(14);
        params.bottomMargin = dp(14);
        view.setLayoutParams(params);
        return view;
    }

    private View infoRow(String label, String value) {
        LinearLayout row = new LinearLayout(this);
        row.setPadding(0, dp(7), 0, dp(7));
        row.addView(text(label, 14, muted, false), new LinearLayout.LayoutParams(dp(84), -2));
        row.addView(text(value, 14, ink, false), new LinearLayout.LayoutParams(0, -2, 1f));
        return row;
    }

    private View menuRow(String label, String summary, Runnable action) {
        LinearLayout row = new LinearLayout(this);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(0, dp(14), 0, dp(14));
        LinearLayout texts = new LinearLayout(this);
        texts.setOrientation(LinearLayout.VERTICAL);
        texts.addView(text(label, 16, ink, false));
        TextView sub = text(summary, 12, muted, false);
        sub.setPadding(0, dp(3), 0, 0);
        texts.addView(sub);
        row.addView(texts, new LinearLayout.LayoutParams(0, -2, 1f));
        row.addView(text("›", 22, muted, false));
        row.setOnClickListener(v -> action.run());
        return row;
    }

    private GradientDrawable circle(int color) {
        GradientDrawable shape = new GradientDrawable();
        shape.setShape(GradientDrawable.OVAL);
        shape.setColor(color);
        return shape;
    }
}
