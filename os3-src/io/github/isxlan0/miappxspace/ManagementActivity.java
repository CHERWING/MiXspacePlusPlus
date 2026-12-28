package io.github.cherwing.mixspacepp;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ListView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;

/**
 * Module-app clone management page, styled like MainActivity.
 * ProfileRpc management operations only trust SecurityCore/root callers,
 * so this page drives the module's own bin/miapp CLI through su
 * (KernelSU grant for this app required). 999 creation goes through the
 * CLI stock path; 999 deletion is left to the system dual-app settings
 * (stock service requires a signature permission). Only user apps are
 * listed as clones; system packages present in a space are hidden.
 */
public final class ManagementActivity extends Activity {
    private static final String CLI = "/data/adb/modules/mi_xspace_pp/bin/miapp";
    private LinearLayout content;
    private TextView statusView;
    private int background, surface, ink, muted, accent, border;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Map<Integer, Set<String>> slotApps = new HashMap<>();
    private final Set<Integer> spaces = new HashSet<>();
    private final Map<Integer, Long> slotSizes = new HashMap<>();
    private final Map<Integer, String> spaceNames = new HashMap<>();
    private String cloneQuery = "";
    private boolean busy;
    private Activity host;
    private Activity ctx() { return host != null ? host : this; }

    @Override public void onCreate(Bundle state) {
        super.onCreate(state);
        setContentView(buildContent());
    }

    /** Embed management UI inside MainActivity tab (no separate page). */
    public android.view.View embed(Activity host) {
        this.host = host;
        attachBaseContext(host);
        return buildContent();
    }

    private android.view.View buildContent() {
        boolean dark = (getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        background = Color.parseColor(dark ? "#161616" : "#F7F7F7");
        surface = Color.parseColor(dark ? "#262626" : "#FFFFFF");
        ink = Color.parseColor(dark ? "#F5F5F5" : "#1A1A1A");
        muted = Color.parseColor(dark ? "#9A9A9A" : "#8A8A8A");
        accent = Color.parseColor(dark ? "#5B9BFF" : "#3482FF");
        border = Color.parseColor(dark ? "#333333" : "#EFEFEF");
        LinearLayout root = column();
        root.setBackgroundColor(background);
        root.setOnApplyWindowInsetsListener((view, insets) -> {
            view.setPadding(insets.getSystemWindowInsetLeft(), insets.getSystemWindowInsetTop(),
                    insets.getSystemWindowInsetRight(), insets.getSystemWindowInsetBottom());
            return insets.consumeSystemWindowInsets();
        });
        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        content = column();
        content.setPadding(dp(16), dp(56), dp(16), dp(110));
        scroll.addView(content, new ScrollView.LayoutParams(-1, -2));
        root.addView(scroll, new LinearLayout.LayoutParams(-1, -1));
        root.requestApplyInsets();
        if (getWindow() != null) {
            getWindow().getDecorView().setSystemUiVisibility(dark ? 0
                    : View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR | View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR);
        }
        text(content, "分身管理", 30, ink, true);
        text(content, "九个分身槽位 · 点槽位选应用创建", 14, muted, false);
        LinearLayout status = card("运行状态");
        statusView = text(status, "正在读取分身状态…（需要给本应用授予 KernelSU 超级用户权限）",
                14, muted, false);
        statusView.setTextIsSelectable(true);
        refresh();
        return root;
    }

    private int dp(int n) { return Math.round(n * getResources().getDisplayMetrics().density); }

    private LinearLayout column() {
        LinearLayout layout = new LinearLayout(this);
        layout.setOrientation(LinearLayout.VERTICAL);
        return layout;
    }

    private GradientDrawable panel(int color) {
        GradientDrawable shape = new GradientDrawable();
        shape.setColor(color);
        shape.setCornerRadius(dp(16));
        shape.setStroke(dp(1), border);
        return shape;
    }

    private TextView text(LinearLayout parent, String copy, int size, int color, boolean bold) {
        TextView view = new TextView(this);
        view.setText(copy);
        view.setTextSize(size);
        view.setTextColor(color);
        view.setTypeface(Typeface.DEFAULT, bold ? Typeface.BOLD : Typeface.NORMAL);
        view.setLineSpacing(dp(4), 1f);
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(-1, -2);
        params.bottomMargin = dp(8);
        parent.addView(view, params);
        return view;
    }

    private LinearLayout card(String heading) {
        LinearLayout card = column();
        card.setPadding(dp(20), dp(20), dp(20), dp(16));
        card.setBackground(panel(surface));
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(-1, -2);
        params.bottomMargin = dp(16);
        content.addView(card, params);
        if (heading != null) text(card, heading, 18, ink, true);
        return card;
    }

    private Button actionButton(LinearLayout parent, String title) {
        Button button = new Button(this);
        button.setText(title);
        button.setTextSize(14);
        button.setAllCaps(false);
        button.setTextColor(accent);
        button.setBackgroundTintList(ColorStateList.valueOf(surface));
        button.setMinHeight(dp(48));
        button.setPadding(dp(12), dp(8), dp(12), dp(8));
        parent.addView(button, new LinearLayout.LayoutParams(-1, -2));
        return button;
    }

    private interface Done { void run(String out, int code); }

    private void su(String command, Done done) {
        new Thread(() -> {
            String out; int code;
            try {
                Process p = new ProcessBuilder("su", "-c", command)
                        .redirectErrorStream(true).start();
                ByteArrayOutputStream buf = new ByteArrayOutputStream();
                InputStream in = p.getInputStream();
                byte[] b = new byte[8192]; int n;
                while ((n = in.read(b)) != -1) buf.write(b, 0, n);
                code = p.waitFor();
                out = new String(buf.toByteArray(), StandardCharsets.UTF_8).trim();
            } catch (Exception e) {
                out = String.valueOf(e); code = -1;
            }
            String result = out; int exit = code;
            main.post(() -> done.run(result, exit));
        }, "MiApp-manage").start();
    }

    private boolean isUserApp(String pkg) {
        try {
            ApplicationInfo info = getPackageManager().getApplicationInfo(pkg, 0);
            return (info.flags & ApplicationInfo.FLAG_SYSTEM) == 0
                    && (info.flags & ApplicationInfo.FLAG_UPDATED_SYSTEM_APP) == 0;
        } catch (Exception e) {
            return false;
        }
    }

    /** Parsed refresh output; pure logic so it can be host-tested. */
    static final class RefreshData {
        final Map<Integer, Set<String>> slotApps = new HashMap<>();
        final Set<Integer> spaces = new HashSet<>();
        String status = "";
    }

    static RefreshData parseRefresh(String out, java.util.function.Predicate<String> isUserApp) {
        RefreshData data = new RefreshData();
        String section = "list";
        StringBuilder status = new StringBuilder();
        int statusLines = 0;
        for (String raw : out.split("\n")) {
            String line = raw.trim();
            if (line.equals("---999---")) { section = "999"; continue; }
            if (line.equals("---STATUS---")) { section = "status"; continue; }
            if (section.equals("list")) {
                int eq = line.indexOf('=');
                if (eq < 0) continue;
                String key = line.substring(0, eq);
                if (key.startsWith("space.")) {
                    try { data.spaces.add(Integer.parseInt(key.substring(6))); }
                    catch (NumberFormatException ignored) { }
                } else if (key.startsWith("app.")) {
                    String rest = key.substring(4);
                    int dot = rest.indexOf('.');
                    if (dot > 0) try {
                        int id = Integer.parseInt(rest.substring(0, dot));
                        String pkg = rest.substring(dot + 1);
                        if (isUserApp.test(pkg))
                            data.slotApps.computeIfAbsent(id, k -> new HashSet<>()).add(pkg);
                    } catch (NumberFormatException ignored) { }
                }
            } else if (section.equals("999")) {
                if (line.startsWith("package:")) {
                    String pkg = line.substring(8).trim();
                    if (isUserApp.test(pkg))
                        data.slotApps.computeIfAbsent(999, k -> new HashSet<>()).add(pkg);
                }
            } else {
                // Full status carries the user list ("1: id=999, ..."),
                // which is the ground truth for which spaces exist --
                // 999 is a stock space and never appears in the registry.
                int at = line.indexOf("id=");
                if (at >= 0) {
                    int end = at + 3;
                    while (end < line.length() && Character.isDigit(line.charAt(end))) end++;
                    if (end > at + 3) try {
                        data.spaces.add(Integer.parseInt(line.substring(at + 3, end)));
                    } catch (NumberFormatException ignored) { }
                }
                if (statusLines < 3 && !line.isEmpty()) {
                    if (status.length() > 0) status.append('\n');
                    status.append(line);
                    statusLines++;
                }
            }
        }
        data.status = status.toString();
        return data;
    }

    public void refreshFromTab() { if (content != null) refresh(); }

    private void refresh() {
        if (busy) return;
        busy = true;
        String cmd = CLI + " list; echo ---999---; cmd package list packages --user 999 2>/dev/null;"
                + " echo ---STATUS---; " + CLI + " status 2>&1;"
                + " echo ---USERS---; cmd user list 2>/dev/null;"
                + " echo ---SIZES---; for i in 999 998 997 996 995 994 993 992 991; do"
                + " d=$(du -sk /data/user/$i /data/user_de/$i /storage/emulated/$i/Android/data 2>/dev/null | awk '{t+=$1} END {print t+0}');"
                + " echo size.$i=$d; done";
        su(cmd, (out, code) -> {
            busy = false;
            RefreshData data = parseRefresh(out, this::isUserApp);
            slotApps.clear(); slotApps.putAll(data.slotApps);
            spaces.clear(); spaces.addAll(data.spaces);
            spaceNames.clear();
            for (String line : out.split("\n")) {
                line = line.trim();
                // UserInfo{998:MiApp XSpace 998:1020} running
                if (line.startsWith("UserInfo{")) {
                    try {
                        int colon = line.indexOf(':');
                        int id = Integer.parseInt(line.substring(9, colon));
                        int end = line.lastIndexOf(':');
                        if (end > colon) spaceNames.put(id, line.substring(colon + 1, end));
                    } catch (Exception ignored) { }
                }
            }
            slotSizes.clear();
            for (String line : out.split("\n")) {
                line = line.trim();
                if (line.startsWith("size.")) {
                    int eq = line.indexOf('=');
                    try { slotSizes.put(Integer.parseInt(line.substring(5, eq)),
                            Long.parseLong(line.substring(eq + 1).trim())); }
                    catch (Exception ignored) { }
                }
            }
            if (code != 0 && slotApps.isEmpty() && spaces.isEmpty()) {
                statusView.setText("读取失败（exit=" + code + "）：\n" + out
                        + "\n请在 KernelSU 管理器中给 MiXspace++ 授予超级用户权限后重进本页。");
            } else {
                statusView.setText(data.status.isEmpty() ? "状态未知" : data.status);
            }
            render();
        });
    }

    private static String formatSize(long bytes) {
        if (bytes < 1024) return bytes + " B";
        if (bytes < 1024 * 1024) return String.format("%.0f KB", bytes / 1024.0);
        if (bytes < 1024L * 1024 * 1024) return String.format("%.1f MB", bytes / 1048576.0);
        return String.format("%.2f GB", bytes / 1073741824.0);
    }

    private String label(String pkg) {
        try {
            PackageManager pm = getPackageManager();
            return pm.getApplicationLabel(pm.getApplicationInfo(pkg, 0)).toString();
        } catch (Exception e) { return pkg; }
    }

    private void render() {
        while (content.getChildCount() > 3) content.removeViewAt(3);
        LinearLayout slots = card("分身槽位");
        for (int id = 999; id >= 991; id--) {
            final int slot = id;
            Set<String> apps = slotApps.getOrDefault(id, Collections.emptySet());
            boolean exists = spaces.contains(id) || !apps.isEmpty();
            LinearLayout row = new LinearLayout(this);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(dp(4), dp(10), dp(4), dp(10));
            LinearLayout texts = column();
            TextView name = new TextView(this);
            name.setText(CloneSlots.description(id));
            name.setTextSize(16);
            name.setTextColor(ink);
            name.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
            texts.addView(name);
            TextView desc = new TextView(this);
            long kb = slotSizes.getOrDefault(id, 0L);
            desc.setText("用户ID " + id + " · " + (exists ? "已创建空间" : "未创建空间")
                    + " · " + apps.size() + " 个应用分身"
                    + (exists && kb > 0 ? " · " + formatSize(kb * 1024) : "")
                    + (spaceNames.containsKey(id) ? "\n空间名：" + spaceNames.get(id) : ""));
            desc.setTextSize(13);
            desc.setTextColor(muted);
            texts.addView(desc);
            row.addView(texts, new LinearLayout.LayoutParams(0, -2, 1f));
            TextView chevron = new TextView(this);
            chevron.setText("›");
            chevron.setTextSize(22);
            chevron.setTextColor(muted);
            row.addView(chevron);
            row.setOnClickListener(v -> pickApp(slot));
            if (exists)
                row.setOnLongClickListener(v -> { slotActions(slot); return true; });
            slots.addView(row, new LinearLayout.LayoutParams(-1, -2));
            if (id > 991) {
                View divider = new View(this);
                divider.setBackgroundColor(border);
                slots.addView(divider, new LinearLayout.LayoutParams(-1, dp(1)));
            }
        }
        LinearLayout clonesCard = card("已有分身");
        EditText cloneSearch = new EditText(ctx());
        cloneSearch.setHint("搜索分身");
        cloneSearch.setSingleLine(true);
        cloneSearch.setText(cloneQuery);
        cloneSearch.setTextSize(15);
        cloneSearch.setTextColor(ink);
        cloneSearch.setHintTextColor(muted);
        GradientDrawable csBg = new GradientDrawable();
        csBg.setColor(background);
        csBg.setCornerRadius(dp(12));
        csBg.setStroke(dp(1), border);
        cloneSearch.setBackground(csBg);
        cloneSearch.setPadding(dp(14), dp(10), dp(14), dp(10));
        LinearLayout.LayoutParams csParams = new LinearLayout.LayoutParams(-1, -2);
        csParams.bottomMargin = dp(6);
        clonesCard.addView(cloneSearch, csParams);
        cloneSearch.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence c, int a, int b, int d) { }
            @Override public void onTextChanged(CharSequence c, int a, int b, int d) { }
            @Override public void afterTextChanged(Editable c) {
                String q = c.toString();
                if (!q.equals(cloneQuery)) { cloneQuery = q; render(); }
            }
        });
        Map<String, Integer> clones = new TreeMap<>();
        for (Map.Entry<Integer, Set<String>> e : slotApps.entrySet())
            for (String pkg : e.getValue()) clones.put(label(pkg) + "@" + e.getKey(), e.getKey());
        if (clones.isEmpty()) text(clonesCard, "暂无分身应用", 14, muted, false);
        for (Map.Entry<String, Integer> e : clones.entrySet()) {
            int slot = e.getValue();
            String pkg = null;
            for (String candidate : slotApps.getOrDefault(slot, Collections.emptySet()))
                if ((label(candidate) + "@" + slot).equals(e.getKey())) { pkg = candidate; break; }
            if (pkg == null) continue;
            if (!cloneQuery.isEmpty()
                    && !label(pkg).toLowerCase().contains(cloneQuery.toLowerCase())
                    && !pkg.toLowerCase().contains(cloneQuery.toLowerCase())) continue;
            final String target = pkg;
            LinearLayout row = new LinearLayout(this);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(dp(4), dp(8), dp(4), dp(8));
            ImageView icon = new ImageView(this);
            try { icon.setImageDrawable(getPackageManager().getApplicationIcon(pkg)); }
            catch (Exception ignored) { }
            row.addView(icon, new LinearLayout.LayoutParams(dp(40), dp(40)));
            LinearLayout texts = column();
            texts.setPadding(dp(12), 0, dp(8), 0);
            TextView name = new TextView(this);
            name.setText(label(pkg) + " · " + CloneSlots.description(slot));
            name.setTextSize(16);
            name.setTextColor(ink);
            texts.addView(name);
            TextView desc = new TextView(this);
            desc.setText(pkg + " · 用户ID " + slot);
            desc.setTextSize(12);
            desc.setTextColor(muted);
            texts.addView(desc);
            row.addView(texts, new LinearLayout.LayoutParams(0, -2, 1f));
            if (slot == 999) {
                TextView note = new TextView(this);
                note.setText("系统分身\n双开设置删除");
                note.setTextSize(12);
                note.setTextColor(muted);
                note.setGravity(Gravity.END);
                row.addView(note);
            } else {
                Button del = new Button(this);
                del.setText("删除");
                del.setTextSize(14);
                del.setAllCaps(false);
                del.setTextColor(Color.rgb(190, 65, 55));
                del.setBackgroundTintList(ColorStateList.valueOf(surface));
                del.setOnClickListener(v -> confirmDelete(target, slot));
                row.addView(del);
            }
            row.setOnClickListener(v -> cloneActions(target, slot));
            clonesCard.addView(row, new LinearLayout.LayoutParams(-1, -2));
        }
        actionButton(clonesCard, "批量创建分身").setOnClickListener(v -> batchPickApp());
        actionButton(clonesCard, "备份管理").setOnClickListener(v -> backupManager());
        actionButton(clonesCard, "预创建全部槽位").setOnClickListener(v -> precreatePool());
        actionButton(clonesCard, "备份保存路径：" + backupDir())
                .setOnClickListener(v -> backupDirDialog());
        actionButton(clonesCard, "刷新").setOnClickListener(v -> refresh());
        badgeCard();
        text(content, "MiXspace++ · 开源项目", 12, muted, false).setGravity(Gravity.CENTER);
    }

    /**
     * Badge settings card. The launcher's native badge is drawn by
     * MiuiHome's Dart layer and only recognises the stock 999 space, so
     * the module cannot restyle it; these settings drive the icon the
     * module synthesizes for "添加到桌面" shortcuts instead.
     */
    private void badgeCard() {
        android.content.SharedPreferences prefs =
                getSharedPreferences(ShortcutActivity.PREFS, 0);
        LinearLayout badge = card("角标设置");
        text(badge, "桌面原生角标由桌面（Dart 层）绘制，模块改不了它的样式；"
                + "这里自定义的是「添加到桌面」合成的快捷方式图标角标，改完重新添加快捷方式生效。",
                13, muted, false);
        // Live preview
        LinearLayout previewRow = new LinearLayout(this);
        previewRow.setOrientation(LinearLayout.HORIZONTAL);
        previewRow.setGravity(Gravity.CENTER_VERTICAL);
        previewRow.setPadding(dp(4), dp(10), dp(4), dp(10));
        ImageView preview = new ImageView(this);
        try {
            preview.setImageBitmap(ShortcutActivity.composeIcon(ctx(),
                    getPackageManager().getApplicationIcon(getPackageName()), 998));
        } catch (Exception ignored) { }
        previewRow.addView(preview, new LinearLayout.LayoutParams(dp(64), dp(64)));
        TextView previewText = new TextView(this);
        previewText.setText("实时预览（分身 3 示例）");
        previewText.setTextSize(13);
        previewText.setTextColor(muted);
        LinearLayout.LayoutParams ptParams = new LinearLayout.LayoutParams(0, -2, 1f);
        ptParams.leftMargin = dp(14);
        previewRow.addView(previewText, ptParams);
        badge.addView(previewRow);
        // Enable switch
        LinearLayout switchRow = new LinearLayout(this);
        switchRow.setOrientation(LinearLayout.HORIZONTAL);
        switchRow.setGravity(Gravity.CENTER_VERTICAL);
        switchRow.setPadding(dp(4), dp(6), dp(4), dp(6));
        TextView switchTitle = new TextView(this);
        switchTitle.setText("显示角标");
        switchTitle.setTextSize(16);
        switchTitle.setTextColor(ink);
        switchRow.addView(switchTitle, new LinearLayout.LayoutParams(0, -2, 1f));
        Switch toggle = new Switch(this);
        toggle.setChecked(ShortcutActivity.badgeEnabled(this));
        toggle.setOnCheckedChangeListener((button, checked) -> {
            prefs.edit().putBoolean(ShortcutActivity.KEY_BADGE_ENABLED, checked).apply();
            render();
        });
        switchRow.addView(toggle);
        badge.addView(switchRow);
        badgeOptionRow(badge, "颜色", ShortcutActivity.COLORS,
                ShortcutActivity.badgeColor(this), ShortcutActivity.KEY_BADGE_COLOR, true);
        badgeOptionRow(badge, "形状", ShortcutActivity.SHAPES,
                ShortcutActivity.badgeShape(this), ShortcutActivity.KEY_BADGE_SHAPE, false);
        badgeOptionRow(badge, "内容", ShortcutActivity.CONTENTS,
                ShortcutActivity.badgeContent(this), ShortcutActivity.KEY_BADGE_CONTENT, false);
        String badgeContent = ShortcutActivity.badgeContent(this);
        if ("custom".equals(badgeContent) || "template".equals(badgeContent)) {
            boolean template = "template".equals(badgeContent);
            LinearLayout textRow = new LinearLayout(this);
            textRow.setOrientation(LinearLayout.HORIZONTAL);
            textRow.setGravity(Gravity.CENTER_VERTICAL);
            textRow.setPadding(dp(4), dp(6), dp(4), dp(6));
            // EditText must use the real host activity: in embedded mode
            // `this` was never created, its window token is invalid and
            // tapping the field (IME/selection popup) crashes the app.
            EditText input = new EditText(ctx());
            input.setHint(template ? "模板，如 m{n}（{n}=序号）" : "自定义文字（1-2 字）");
            String saved = ShortcutActivity.badgeText(this);
            input.setText(template && saved.isEmpty() ? "m{n}" : saved);
            input.setSingleLine(true);
            input.setTextColor(ink);
            input.setHintTextColor(muted);
            textRow.addView(input, new LinearLayout.LayoutParams(0, -2, 1f));
            Button save = new Button(ctx());
            save.setText("保存");
            save.setOnClickListener(v -> {
                String v2 = input.getText().toString().trim();
                int max = template ? 6 : 2;
                if (v2.length() > max) v2 = v2.substring(0, max);
                prefs.edit().putString(ShortcutActivity.KEY_BADGE_TEXT, v2).apply();
                input.setText(v2);
                input.setSelection(v2.length());
                // Refresh preview in place; a full render() here tears
                // down the focused EditText/IME and crashes on next tap.
                try {
                    preview.setImageBitmap(ShortcutActivity.composeIcon(ctx(),
                            getPackageManager().getApplicationIcon(getPackageName()), 998));
                } catch (Exception ignored) { }
                Toast.makeText(ctx(), "角标文字已保存，重新添加快捷方式生效",
                        Toast.LENGTH_SHORT).show();
            });
            textRow.addView(save);
            badge.addView(textRow);
            if (template) text(badge, "{n} 会替换成该分身序号，如 m{n} 显示 m3 / m4",
                    12, muted, false);
        }
        badgeOptionRow(badge, "位置", ShortcutActivity.POSITIONS,
                ShortcutActivity.badgePos(this), ShortcutActivity.KEY_BADGE_POS, false);
        // Hide original clone icons on the desktop; clones stay launchable
        // through the badge shortcuts. State is mirrored to
        // /data/system/miapp_xspace/ui.properties for system_server.
        LinearLayout hideRow = new LinearLayout(this);
        hideRow.setOrientation(LinearLayout.HORIZONTAL);
        hideRow.setGravity(Gravity.CENTER_VERTICAL);
        hideRow.setPadding(dp(4), dp(6), dp(4), dp(6));
        LinearLayout hideTexts = new LinearLayout(this);
        hideTexts.setOrientation(LinearLayout.VERTICAL);
        TextView hideTitle = new TextView(this);
        hideTitle.setText("隐藏桌面原分身图标");
        hideTitle.setTextSize(16);
        hideTitle.setTextColor(ink);
        hideTexts.addView(hideTitle);
        TextView hideSub = new TextView(this);
        hideSub.setText("原图标从桌面消失（分身保留），只留带角标快捷方式；关掉恢复");
        hideSub.setTextSize(12);
        hideSub.setTextColor(muted);
        hideTexts.addView(hideSub);
        hideRow.addView(hideTexts, new LinearLayout.LayoutParams(0, -2, 1f));
        Switch hideToggle = new Switch(this);
        hideToggle.setChecked(prefs.getBoolean(KEY_HIDE_ORIGINAL, false));
        hideToggle.setOnCheckedChangeListener((button, checked) -> {
            setHideOriginal(checked);
            Toast.makeText(ctx(), checked
                    ? "已隐藏桌面原分身图标，桌面刷新中"
                    : "已恢复桌面原分身图标，桌面刷新中", Toast.LENGTH_SHORT).show();
        });
        hideRow.addView(hideToggle);
        badge.addView(hideRow);
        text(badge, "把全部已有分身按当前角标设置批量生成带角标图标，"
                + "生成后自动隐藏桌面原分身图标完成替换（不用删，删原图标会卸载分身）。",
                13, muted, false);
        actionButton(badge, "批量替换现有图标").setOnClickListener(v -> batchReplaceIcons());
    }

    private static final String KEY_HIDE_ORIGINAL = "hide_original_icons";

    /** Persist hide state (global + per-clone list) where system_server reads it. */
    private void writeUiProps() {
        android.content.SharedPreferences prefs =
                getSharedPreferences(ShortcutActivity.PREFS, 0);
        boolean hide = prefs.getBoolean(KEY_HIDE_ORIGINAL, false);
        String ones = prefs.getString("hide_icons", "");
        su("mkdir -p /data/system/miapp_xspace"
                + " && printf 'hide_original_icons=" + (hide ? "1" : "0")
                + "\\nhide_icons=" + ones + "\\n'"
                + " > /data/system/miapp_xspace/ui.properties"
                + " && chmod 644 /data/system/miapp_xspace/ui.properties"
                + " && am force-stop com.miui.home", (out, code) -> { });
    }

    private void setHideOriginal(boolean hide) {
        getSharedPreferences(ShortcutActivity.PREFS, 0).edit()
                .putBoolean(KEY_HIDE_ORIGINAL, hide).apply();
        writeUiProps();
    }

    private boolean isHiddenOne(String pkg, int slot) {
        String ones = getSharedPreferences(ShortcutActivity.PREFS, 0)
                .getString("hide_icons", "");
        for (String item : ones.split(","))
            if ((pkg + "@" + slot).equals(item.trim())) return true;
        return false;
    }

    private void setHideOne(String pkg, int slot, boolean hide) {
        android.content.SharedPreferences prefs =
                getSharedPreferences(ShortcutActivity.PREFS, 0);
        java.util.LinkedHashSet<String> ones = new java.util.LinkedHashSet<>();
        for (String item : prefs.getString("hide_icons", "").split(","))
            if (!item.trim().isEmpty()) ones.add(item.trim());
        if (hide) ones.add(pkg + "@" + slot); else ones.remove(pkg + "@" + slot);
        prefs.edit().putString("hide_icons", String.join(",", ones)).apply();
        writeUiProps();
    }

    /** Replace this clone's desktop icon: badged shortcut + hide original. */
    private void replaceOneIcon(String pkg, int slot) {
        if (!shortcutPermAllowed()) {
            Toast.makeText(ctx(), "需要先允许「桌面快捷方式」权限，授权后自动继续",
                    Toast.LENGTH_LONG).show();
            openShortcutPermSettings();
            new Thread(() -> {
                for (int i = 0; i < 45; i++) {
                    try { Thread.sleep(2000); } catch (InterruptedException e) { return; }
                    if (shortcutPermAllowed()) {
                        main.post(() -> replaceOneInternal(pkg, slot));
                        return;
                    }
                }
            }).start();
            return;
        }
        replaceOneInternal(pkg, slot);
    }

    private void replaceOneInternal(String pkg, int slot) {
        if (pinShortcut(pkg, slot)) {
            setHideOne(pkg, slot, true);
            Toast.makeText(ctx(), "已替换：带角标图标已生成，原图标已隐藏",
                    Toast.LENGTH_LONG).show();
        } else {
            Toast.makeText(ctx(), "替换失败：桌面不支持或图标生成失败",
                    Toast.LENGTH_LONG).show();
        }
    }

    /** All existing clones as [pkg, slot] pairs, slot 999 down to 991. */
    private java.util.List<Object[]> allClones() {
        java.util.List<Object[]> clones = new ArrayList<>();
        for (int slot = 999; slot >= 991; slot--) {
            java.util.List<String> pkgs = new ArrayList<>(
                    slotApps.getOrDefault(slot, Collections.emptySet()));
            Collections.sort(pkgs, (a, b) -> label(a).compareTo(label(b)));
            for (String pkg : pkgs) clones.add(new Object[]{pkg, slot});
        }
        return clones;
    }

    private void batchReplaceIcons() {
        java.util.List<Object[]> clones = allClones();
        if (clones.isEmpty()) {
            Toast.makeText(ctx(), "暂无已有分身，先刷新或创建分身", Toast.LENGTH_LONG).show();
            return;
        }
        new AlertDialog.Builder(ctx())
                .setTitle("批量替换现有图标")
                .setMessage("将为全部 " + clones.size() + " 个已有分身按当前角标设置"
                        + "生成带角标图标（同名快捷方式会更新，不重复创建）。\n\n"
                        + "生成完成后会自动打开「隐藏桌面原分身图标」，"
                        + "原图标从桌面消失（分身保留，不要手动删原图标，会卸载分身）。")
                .setPositiveButton("开始", (d, w) -> batchReplaceWithPerm(clones))
                .setNegativeButton("取消", null)
                .show();
    }

    private void batchReplaceWithPerm(java.util.List<Object[]> clones) {
        if (!shortcutPermAllowed()) {
            Toast.makeText(ctx(), "需要先允许「桌面快捷方式」权限，授权后自动继续",
                    Toast.LENGTH_LONG).show();
            openShortcutPermSettings();
            new Thread(() -> {
                for (int i = 0; i < 45; i++) {
                    try { Thread.sleep(2000); } catch (InterruptedException e) { return; }
                    if (shortcutPermAllowed()) {
                        main.post(() -> batchReplaceInternal(clones));
                        return;
                    }
                }
            }).start();
            return;
        }
        batchReplaceInternal(clones);
    }

    private void batchReplaceInternal(java.util.List<Object[]> clones) {
        LinearLayout box = column();
        box.setPadding(dp(24), dp(20), dp(24), dp(20));
        box.setBackground(panel(surface));
        android.widget.ProgressBar bar = new android.widget.ProgressBar(ctx());
        box.addView(bar, new LinearLayout.LayoutParams(-2, -2));
        TextView tip = text(box, "正在生成带角标图标…", 15, ink, false);
        tip.setPadding(0, dp(12), 0, 0);
        AlertDialog progress = new AlertDialog.Builder(ctx()).setView(box).create();
        progress.setCancelable(false);
        progress.setCanceledOnTouchOutside(false);
        if (progress.getWindow() != null)
            progress.getWindow().setBackgroundDrawable(
                    new android.graphics.drawable.ColorDrawable(android.graphics.Color.TRANSPARENT));
        progress.show();
        new Thread(() -> {
            int ok = 0, fail = 0;
            for (int i = 0; i < clones.size(); i++) {
                String pkg = (String) clones.get(i)[0];
                int slot = (Integer) clones.get(i)[1];
                final int index = i + 1;
                main.post(() -> tip.setText("正在生成带角标图标：第 " + index + " / "
                        + clones.size() + " 个\n" + label(pkg) + " · "
                        + CloneSlots.description(slot)));
                // ShortcutManager calls must run on the main thread.
                final boolean[] result = new boolean[1];
                final java.util.concurrent.CountDownLatch latch =
                        new java.util.concurrent.CountDownLatch(1);
                main.post(() -> {
                    result[0] = pinShortcut(pkg, slot);
                    latch.countDown();
                });
                try { latch.await(); } catch (InterruptedException e) { break; }
                if (result[0]) ok++; else fail++;
                try { Thread.sleep(700); } catch (InterruptedException e) { break; }
            }
            final int doneOk = ok, doneFail = fail;
            main.post(() -> {
                progress.dismiss();
                setHideOriginal(true);
                render();
                new AlertDialog.Builder(ctx())
                        .setTitle("批量替换完成")
                        .setMessage("已生成 " + doneOk + " 个带角标图标"
                                + (doneFail > 0 ? "，" + doneFail + " 个失败" : "")
                                + "。\n\n已自动隐藏桌面原分身图标，桌面刷新后"
                                + "只保留带角标图标；想恢复在角标设置里关掉开关。")
                        .setPositiveButton("知道了", null)
                        .show();
            });
        }).start();
    }

    /** Create or update the pinned shortcut for one clone; same id updates in place. */
    private boolean pinShortcut(String pkg, int slot) {
        try {
            android.content.pm.ShortcutManager sm =
                    ctx().getSystemService(android.content.pm.ShortcutManager.class);
            if (sm == null || !sm.isRequestPinShortcutSupported()) return false;
            android.content.Intent intent = new android.content.Intent(ctx(), ShortcutActivity.class)
                    .setAction(android.content.Intent.ACTION_VIEW)
                    .putExtra("pkg", pkg).putExtra("slot", slot);
            android.graphics.drawable.Drawable icon =
                    getPackageManager().getApplicationIcon(pkg);
            android.graphics.Bitmap bmp = ShortcutActivity.composeIcon(ctx(), icon, slot);
            String id = pkg + "-" + slot;
            android.content.pm.ShortcutInfo info =
                    new android.content.pm.ShortcutInfo.Builder(ctx(), id)
                            .setShortLabel(label(pkg) + CloneSlots.description(slot).replace("分身 ", ""))
                            .setIcon(android.graphics.drawable.Icon.createWithBitmap(bmp))
                            .setIntent(intent).build();
            boolean pinned = false;
            for (android.content.pm.ShortcutInfo existing : sm.getPinnedShortcuts())
                if (id.equals(existing.getId())) { pinned = true; break; }
            if (pinned) return sm.updateShortcuts(Collections.singletonList(info));
            return sm.requestPinShortcut(info, null);
        } catch (Exception e) {
            return false;
        }
    }

    private void badgeOptionRow(LinearLayout parent, String title, String[][] options,
                                String current, String key, boolean colorChips) {
        TextView label = new TextView(this);
        label.setText(title);
        label.setTextSize(13);
        label.setTextColor(muted);
        label.setPadding(dp(4), dp(10), dp(4), dp(4));
        parent.addView(label);
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setPadding(dp(4), dp(2), dp(4), dp(6));
        for (String[] option : options) {
            final String value = option[0];
            TextView chip = new TextView(this);
            chip.setText(option[1]);
            chip.setTextSize(14);
            chip.setGravity(Gravity.CENTER);
            chip.setPadding(dp(14), dp(7), dp(14), dp(7));
            boolean selected = value.equals(current);
            GradientDrawable bg = new GradientDrawable();
            bg.setCornerRadius(dp(16));
            if (colorChips) {
                bg.setColor(Color.parseColor(option[2]));
                chip.setTextColor(Color.WHITE);
                if (selected) { bg.setStroke(dp(3), ink); chip.setTypeface(Typeface.DEFAULT, Typeface.BOLD); }
            } else {
                bg.setColor(selected ? accent : surface);
                if (!selected) bg.setStroke(dp(1), border);
                chip.setTextColor(selected ? Color.WHITE : ink);
            }
            chip.setBackground(bg);
            chip.setOnClickListener(v -> {
                getSharedPreferences(ShortcutActivity.PREFS, 0).edit()
                        .putString(key, value).apply();
                render();
            });
            LinearLayout.LayoutParams params =
                    new LinearLayout.LayoutParams(-2, -2);
            params.rightMargin = dp(8);
            row.addView(chip, params);
        }
        parent.addView(row);
    }

    // ---- MIUIX card-dialog menu rows (shared by clone/slot menus) ----

    private void dialogDivider(LinearLayout box) {
        View divider = new View(this);
        divider.setBackgroundColor(border);
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(-1, dp(1));
        params.leftMargin = dp(4);
        params.rightMargin = dp(4);
        box.addView(divider, params);
    }

    private void dialogMenuRow(LinearLayout box, String title, String subtitle,
                               int titleColor, View.OnClickListener click) {
        LinearLayout row = column();
        row.setPadding(dp(4), dp(11), dp(4), dp(11));
        TextView name = new TextView(this);
        name.setText(title);
        name.setTextSize(16);
        name.setTextColor(titleColor);
        row.addView(name);
        if (subtitle != null && !subtitle.isEmpty()) {
            TextView sub = new TextView(this);
            sub.setText(subtitle);
            sub.setTextSize(12);
            sub.setTextColor(muted);
            sub.setPadding(0, dp(2), 0, 0);
            row.addView(sub);
        }
        row.setOnClickListener(click);
        box.addView(row, new LinearLayout.LayoutParams(-1, -2));
    }

    private void dialogCancelRow(LinearLayout box, AlertDialog dialog) {
        dialogDivider(box);
        TextView cancel = new TextView(this);
        cancel.setText("取消");
        cancel.setTextSize(15);
        cancel.setTextColor(muted);
        cancel.setGravity(Gravity.CENTER);
        cancel.setPadding(dp(4), dp(13), dp(4), dp(10));
        cancel.setOnClickListener(v -> dialog.dismiss());
        box.addView(cancel, new LinearLayout.LayoutParams(-1, -2));
    }


    private void pickApp(int slot) {
        PackageManager pm = getPackageManager();
        List<ApplicationInfo> apps = new ArrayList<>();
        Set<String> inSlot = slotApps.getOrDefault(slot, Collections.emptySet());
        for (ApplicationInfo app : pm.getInstalledApplications(0)) {
            if ((app.flags & ApplicationInfo.FLAG_SYSTEM) != 0) continue;
            if ((app.flags & ApplicationInfo.FLAG_UPDATED_SYSTEM_APP) != 0) continue;
            if (inSlot.contains(app.packageName)) continue;
            if (pm.getLaunchIntentForPackage(app.packageName) == null) continue;
            apps.add(app);
        }
        Collections.sort(apps, (a, b) -> label(a.packageName).compareTo(label(b.packageName)));
        List<ApplicationInfo> shown = new ArrayList<>(apps);

        LinearLayout box = column();
        box.setPadding(dp(20), dp(16), dp(20), dp(8));
        box.setBackground(panel(surface));
        TextView title = text(box, "在" + CloneSlots.description(slot) + "（" + slot + "）创建分身",
                18, ink, true);
        title.setPadding(0, 0, 0, dp(4));
        EditText search = new EditText(this);
        search.setHint("搜索应用");
        search.setSingleLine(true);
        search.setTextSize(15);
        search.setTextColor(ink);
        search.setHintTextColor(muted);
        GradientDrawable searchBg = new GradientDrawable();
        searchBg.setColor(background);
        searchBg.setCornerRadius(dp(12));
        searchBg.setStroke(dp(1), border);
        search.setBackground(searchBg);
        search.setPadding(dp(14), dp(10), dp(14), dp(10));
        LinearLayout.LayoutParams searchParams = new LinearLayout.LayoutParams(-1, -2);
        searchParams.bottomMargin = dp(8);
        box.addView(search, searchParams);
        ListView list = new ListView(this);
        list.setDividerHeight(0);
        list.setSelector(android.R.color.transparent);
        BaseAdapter adapter = new BaseAdapter() {
            @Override public int getCount() { return shown.size(); }
            @Override public Object getItem(int i) { return shown.get(i); }
            @Override public long getItemId(int i) { return i; }
            @Override public View getView(int i, View convert, ViewGroup parent) {
                ApplicationInfo app = shown.get(i);
                LinearLayout row = new LinearLayout(ManagementActivity.this);
                row.setOrientation(LinearLayout.HORIZONTAL);
                row.setGravity(Gravity.CENTER_VERTICAL);
                row.setPadding(dp(4), dp(8), dp(4), dp(8));
                ImageView icon = new ImageView(ManagementActivity.this);
                try { icon.setImageDrawable(app.loadIcon(pm)); } catch (Throwable ignored) { }
                row.addView(icon, new LinearLayout.LayoutParams(dp(40), dp(40)));
                LinearLayout texts = column();
                texts.setPadding(dp(12), 0, 0, 0);
                TextView name = new TextView(ManagementActivity.this);
                name.setText(label(app.packageName));
                name.setTextSize(16);
                name.setTextColor(ink);
                name.setSingleLine(true);
                name.setEllipsize(android.text.TextUtils.TruncateAt.END);
                texts.addView(name);
                TextView pkg = new TextView(ManagementActivity.this);
                pkg.setText(app.packageName);
                pkg.setTextSize(12);
                pkg.setTextColor(muted);
                pkg.setSingleLine(true);
                pkg.setEllipsize(android.text.TextUtils.TruncateAt.END);
                texts.addView(pkg);
                row.addView(texts, new LinearLayout.LayoutParams(0, -2, 1f));
                return row;
            }
        };
        list.setAdapter(adapter);
        box.addView(list, new LinearLayout.LayoutParams(-1, dp(420)));
        // Same stacked-layer fix as the file-explorer picker: no dialog
        // button panel, cancel row inside the card, transparent window.
        AlertDialog dialog = new AlertDialog.Builder(ctx())
                .setView(box)
                .create();
        if (dialog.getWindow() != null)
            dialog.getWindow().setBackgroundDrawable(
                    new android.graphics.drawable.ColorDrawable(android.graphics.Color.TRANSPARENT));
        TextView cancel = text(box, "取消", 15, muted, false);
        cancel.setGravity(Gravity.CENTER);
        cancel.setPadding(dp(4), dp(12), dp(4), dp(8));
        cancel.setOnClickListener(v -> dialog.dismiss());
        search.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence c, int a, int b, int d) { }
            @Override public void onTextChanged(CharSequence c, int a, int b, int d) {
                String q = c.toString().trim().toLowerCase(java.util.Locale.ROOT);
                shown.clear();
                for (ApplicationInfo app : apps)
                    if (q.isEmpty() || label(app.packageName).toLowerCase(java.util.Locale.ROOT).contains(q)
                            || app.packageName.toLowerCase(java.util.Locale.ROOT).contains(q))
                        shown.add(app);
                adapter.notifyDataSetChanged();
            }
            @Override public void afterTextChanged(Editable e) { }
        });
        list.setOnItemClickListener((parent, view, position, id) -> {
            String pkg = shown.get(position).packageName;
            dialog.dismiss();
            StringBuilder chain = new StringBuilder();
            for (int sid = 999; sid > slot; sid--)
                if (!slotApps.getOrDefault(sid, Collections.emptySet()).contains(pkg))
                    chain.append(CLI).append(" create ").append(pkg).append(' ').append(sid).append(" && ");
            boolean needStock = chain.length() > 0;
            new AlertDialog.Builder(ctx())
                    .setTitle("确认创建")
                    .setMessage("为「" + label(pkg) + "」创建" + CloneSlots.description(slot)
                            + "（用户ID " + slot + "）？"
                            + (needStock ? "\n\n分身需按顺序创建，将自动补建中间槽位，再创建目标槽位。" : "")
                            + (spaces.contains(slot) ? ""
                                    : "\n\n这是新槽位首次创建，约需十几秒，期间手势操作可能暂时无响应，请耐心等待，不要反复滑动或重启。"))
                    .setPositiveButton("创建", (d2, w2) -> operate(
                            chain + CLI + " create " + pkg + " " + slot, "正在创建分身…"))
                    .setNegativeButton("取消", null)
                    .show();
        });
        dialog.show();
    }

    private void cloneActions(String pkg, int slot) {
        boolean hidden = isHiddenOne(pkg, slot);
        String[] hideItem = hidden
                ? new String[]{"取消隐藏原图标", "恢复桌面原分身图标"}
                : new String[]{"隐藏原图标", "原图标从桌面消失，分身保留"};
        String[][] items = slot == 999
                ? new String[][]{{"启动", "打开这个分身"}, {"改名", "桌面显示名称"},
                        {"备份数据", "打包分身数据，可加密"}, {"恢复数据", "从备份覆盖当前数据"},
                        {"清除数据", "保留分身，账号需重新登录"}, {"冻结", "禁用并强停这个分身"},
                        {"解冻", "恢复可用"}, {"添加到桌面", "合成带角标的快捷方式图标"},
                        hideItem, {"替换图标", "生成带角标图标并隐藏原图标"}}
                : new String[][]{{"启动", "打开这个分身"}, {"改名", "桌面显示名称"},
                        {"备份数据", "打包分身数据，可加密"}, {"恢复数据", "从备份覆盖当前数据"},
                        {"清除数据", "保留分身，账号需重新登录"}, {"冻结", "禁用并强停这个分身"},
                        {"解冻", "恢复可用"}, {"添加到桌面", "合成带角标的快捷方式图标"},
                        hideItem, {"替换图标", "生成带角标图标并隐藏原图标"},
                        {"删除分身", "清除该分身全部数据"}};
        LinearLayout box = dialogBox(label(pkg) + " · " + CloneSlots.description(slot),
                pkg + " · 用户ID " + slot);
        AlertDialog dialog = cardDialog(box);
        for (int i = 0; i < items.length; i++) {
            final int which = i;
            if (i > 0) dialogDivider(box);
            boolean danger = which == items.length - 1 && slot != 999;
            dialogMenuRow(box, items[i][0], items[i][1],
                    danger ? Color.rgb(190, 65, 55) : ink, v -> {
                dialog.dismiss();
                if (which == 0) operate(CLI + " start " + pkg + " " + slot, "正在启动…");
                else if (which == 1) renameDialog(pkg, slot);
                else if (which == 2) backupData(pkg, slot);
                else if (which == 3) restorePicker(pkg, slot);
                else if (which == 4) confirmClear(pkg, slot);
                else if (which == 5) operate("pm disable --user " + slot + " " + pkg
                        + "; am force-stop --user " + slot + " " + pkg + "; echo frozen", "正在冻结…");
                else if (which == 6) operate("pm enable --user " + slot + " " + pkg + "; echo unfrozen", "正在解冻…");
                else if (which == 7) addShortcut(pkg, slot);
                else if (which == 8) {
                    setHideOne(pkg, slot, !hidden);
                    Toast.makeText(ctx(), hidden ? "已恢复原图标，桌面刷新中"
                            : "已隐藏原图标，桌面刷新中", Toast.LENGTH_SHORT).show();
                }
                else if (which == 9) replaceOneIcon(pkg, slot);
                else confirmDelete(pkg, slot);
            });
        }
        dialogCancelRow(box, dialog);
        dialog.show();
    }

    private void renameDialog(String pkg, int slot) {
        EditText input = new EditText(ctx());
        input.setHint("留空恢复默认名称");
        input.setSingleLine(true);
        new AlertDialog.Builder(ctx())
                .setTitle("改名 · " + label(pkg) + CloneSlots.description(slot).replace("分身 ", ""))
                .setView(input)
                .setPositiveButton("保存", (d, w) -> {
                    String name = input.getText().toString().trim().replace("'", "");
                    operate(CLI + " rename " + pkg + " " + slot
                            + (name.isEmpty() ? "" : " '" + name + "'"), "正在改名…");
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private static final String BACKUP_DIR = "/sdcard/MiXspacePlusPlus/backups";

    private String backupDir() {
        return getSharedPreferences("mixspacepp", 0).getString("backup_dir", BACKUP_DIR);
    }

    private void backupDirDialog() {
        EditText input = new EditText(ctx());
        input.setText(backupDir());
        input.setSingleLine(true);
        new AlertDialog.Builder(ctx())
                .setTitle("备份保存路径")
                .setMessage("备份文件保存到此目录，恢复时也从这里读取。")
                .setView(input)
                .setPositiveButton("保存", (d, w) -> {
                    String dir = input.getText().toString().trim();
                    if (!dir.startsWith("/")) dir = "/sdcard/" + dir;
                    getSharedPreferences("mixspacepp", 0).edit()
                            .putString("backup_dir", dir).apply();
                    Toast.makeText(ctx(), "已保存：" + dir, Toast.LENGTH_LONG).show();
                    render();
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private void backupData(String pkg, int slot) {
        EditText pw = new EditText(ctx());
        pw.setHint("留空不加密");
        pw.setInputType(android.text.InputType.TYPE_CLASS_TEXT
                | android.text.InputType.TYPE_TEXT_VARIATION_PASSWORD);
        new AlertDialog.Builder(ctx())
                .setTitle("备份数据")
                .setMessage("可设置密码加密备份（AES），恢复时需输入同一密码。")
                .setView(pw)
                .setPositiveButton("备份", (d, w) ->
                        doBackup(pkg, slot, pw.getText().toString()))
                .setNegativeButton("取消", null)
                .show();
    }

    private void doBackup(String pkg, int slot, String password) {
        String cmd = "DIR='" + backupDir() + "'" + "; mkdir -p $DIR; "
                + "F=$DIR/" + pkg + "-" + slot + "-$(date +%Y%m%d-%H%M%S).tar.gz; "
                + "am force-stop --user " + slot + " " + pkg + " >/dev/null 2>&1; "
                + "P=''; for d in data/user/" + slot + "/" + pkg
                + " data/user_de/" + slot + "/" + pkg
                + " storage/emulated/" + slot + "/Android/data/" + pkg
                + "; do [ -e /$d ] && P=\"$P $d\"; done; "
                + "tar -czf $F -C / $P 2>/data/local/tmp/miapp-backup.err; "
                + (password.isEmpty() ? ""
                        : "openssl enc -aes-256-cbc -salt -pbkdf2 -in $F -out $F.enc -pass pass:'"
                                + password.replace("'", "") + "' && rm -f $F && F=$F.enc; ")
                + "if [ -s $F ]; then ls -lh $F; else echo BACKUP_FAILED; cat /data/local/tmp/miapp-backup.err; exit 1; fi";
        operate(cmd, "正在备份数据…");
    }

    private void restorePicker(String pkg, int slot) {
        su("ls -1t '" + backupDir() + "'" + "/" + pkg + "-" + slot + "-*.tar.gz* 2>/dev/null",
                (out, code) -> {
                    String[] files = out.isEmpty() ? new String[0] : out.split("\n");
                    if (files.length == 0) {
                        Toast.makeText(ctx(), "没有这个分身的备份", Toast.LENGTH_LONG).show();
                        return;
                    }
                    String[] names = new String[files.length];
                    for (int i = 0; i < files.length; i++)
                        names[i] = files[i].substring(files[i].lastIndexOf('/') + 1);
                    new AlertDialog.Builder(ctx())
                            .setTitle("选择备份恢复")
                            .setItems(names, (d, which) -> confirmRestore(pkg, slot, files[which].trim()))
                            .show();
                });
    }

    private void confirmRestore(String pkg, int slot, String file) {
        if (file.endsWith(".enc")) {
            EditText pw = new EditText(ctx());
            pw.setHint("备份密码");
            pw.setInputType(android.text.InputType.TYPE_CLASS_TEXT
                    | android.text.InputType.TYPE_TEXT_VARIATION_PASSWORD);
            new AlertDialog.Builder(ctx())
                    .setTitle("加密备份")
                    .setView(pw)
                    .setPositiveButton("恢复", (d, w) ->
                            doRestore(pkg, slot, file, pw.getText().toString()))
                    .setNegativeButton("取消", null)
                    .show();
            return;
        }
        doRestore(pkg, slot, file, "");
    }

    private void doRestore(String pkg, int slot, String file, String password) {
        new AlertDialog.Builder(ctx())
                .setTitle("恢复数据")
                .setMessage("用备份覆盖「" + label(pkg) + "」" + CloneSlots.description(slot)
                        + "的当前数据？当前数据会被清除。")
                .setPositiveButton("恢复", (d, w) -> {
                    int appId;
                    try { appId = getPackageManager().getApplicationInfo(pkg, 0).uid % 100000; }
                    catch (Exception e) { appId = 0; }
                    int uid = slot * 100000 + appId;
                    String src = password.isEmpty() ? file : "/data/local/tmp/miapp-restore.tar.gz";
                    String cmd = "am force-stop --user " + slot + " " + pkg + " >/dev/null 2>&1; "
                            + "pm clear --user " + slot + " " + pkg + " >/dev/null 2>&1; "
                            + (password.isEmpty() ? ""
                                    : "openssl enc -d -aes-256-cbc -pbkdf2 -in '" + file
                                            + "' -out " + src + " -pass pass:'"
                                            + password.replace("'", "") + "' && ")
                            + "tar -xzf '" + src + "' -C / && "
                            + "chown -R " + uid + ":" + uid
                            + " /data/user/" + slot + "/" + pkg
                            + " /data/user_de/" + slot + "/" + pkg + " 2>/dev/null; "
                            + "restorecon -R /data/user/" + slot + "/" + pkg
                            + " /data/user_de/" + slot + "/" + pkg + " 2>/dev/null; "
                            + "echo restored " + file;
                    operate(cmd, "正在恢复数据…");
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private void confirmClear(String pkg, int slot) {
        new AlertDialog.Builder(ctx())
                .setTitle("清除数据")
                .setMessage("清除「" + label(pkg) + "」" + CloneSlots.description(slot)
                        + "的全部应用数据？分身本身保留，账号需重新登录。")
                .setPositiveButton("清除", (d, w) -> operate(
                        "pm clear --user " + slot + " " + pkg, "正在清除数据…"))
                .setNegativeButton("取消", null)
                .show();
    }

    private AlertDialog cardDialog(LinearLayout box) {
        AlertDialog dialog = new AlertDialog.Builder(ctx()).setView(box).create();
        if (dialog.getWindow() != null)
            dialog.getWindow().setBackgroundDrawable(
                    new android.graphics.drawable.ColorDrawable(android.graphics.Color.TRANSPARENT));
        return dialog;
    }

    private LinearLayout dialogBox(String title, String subtitle) {
        LinearLayout box = column();
        box.setPadding(dp(22), dp(20), dp(22), dp(14));
        box.setBackground(panel(surface));
        TextView t = text(box, title, 18, ink, true);
        if (subtitle != null && !subtitle.isEmpty()) {
            TextView sub = text(box, subtitle, 13, muted, false);
            sub.setPadding(0, dp(6), 0, dp(6));
        }
        return box;
    }

    private void slotActions(int slot) {
        String current = spaceNames.getOrDefault(slot, "（未知）");
        LinearLayout box = dialogBox(CloneSlots.description(slot) + "（用户ID " + slot + "）",
                "当前空间名：" + current);
        AlertDialog dialog = cardDialog(box);
        dialogMenuRow(box, "修改空间名称", "LSPosed 标签、系统多用户等处同步显示", ink, v -> {
            dialog.dismiss();
            renameSpaceDialog(slot);
        });
        if (slot != 999) {
            dialogDivider(box);
            dialogMenuRow(box, "删除整个槽位", "该槽位全部应用分身和数据都会被清除",
                    Color.rgb(190, 65, 55), v -> {
                dialog.dismiss();
                confirmRemoveSpace(slot);
            });
        }
        dialogCancelRow(box, dialog);
        dialog.show();
    }

    private void renameSpaceDialog(int slot) {
        String current = spaceNames.getOrDefault(slot, "");
        LinearLayout box = dialogBox("修改空间名称",
                "当前：" + (current.isEmpty() ? "（未知）" : current)
                        + "\nLSPosed 顶部标签、系统多用户等处都会显示新名。");
        EditText input = new EditText(ctx());
        input.setText(current);
        input.setHint("例如：分身" + (1001 - slot));
        input.setSingleLine(true);
        input.setTextSize(15);
        input.setTextColor(ink);
        input.setHintTextColor(muted);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(background);
        bg.setCornerRadius(dp(12));
        bg.setStroke(dp(1), border);
        input.setBackground(bg);
        input.setPadding(dp(14), dp(10), dp(14), dp(10));
        LinearLayout.LayoutParams ip = new LinearLayout.LayoutParams(-1, -2);
        ip.topMargin = dp(8);
        ip.bottomMargin = dp(6);
        box.addView(input, ip);
        AlertDialog dialog = cardDialog(box);
        dialogMenuRow(box, "保存", null, accent, v -> {
            String name = input.getText().toString().trim().replace("'", "");
            if (name.isEmpty()) return;
            dialog.dismiss();
            operate(CLI + " rename-space " + slot + " '" + name + "'"
                    + "; cmd user list | grep 'UserInfo{" + slot + ":'",
                    "正在修改空间名称…");
        });
        dialogCancelRow(box, dialog);
        dialog.show();
    }

    private void confirmRemoveSpace(int slot) {
        new AlertDialog.Builder(ctx())
                .setTitle("删除整个槽位")
                .setMessage("删除" + CloneSlots.description(slot) + "（用户ID " + slot
                        + "）整个空间？该槽位全部应用分身和数据都会被清除。")
                .setPositiveButton("删除", (d, w) -> operate(
                        CLI + " remove-space " + slot, "正在删除槽位…"))
                .setNegativeButton("取消", null)
                .show();
    }

    private void confirmDelete(String pkg, int slot) {
        new AlertDialog.Builder(ctx())
                .setTitle("确认删除分身")
                .setMessage("删除「" + label(pkg) + "」的" + CloneSlots.description(slot)
                        + "（" + slot + "）？该分身的全部应用数据会被清除。")
                .setPositiveButton("删除", (d, w) -> operate(
                        CLI + " remove " + pkg + " " + slot, "正在删除分身…"))
                .setNegativeButton("取消", null)
                .show();
    }


    /** MIUI "桌面快捷方式" AppOp (10017); unknown/non-MIUI counts as allowed. */
    private boolean shortcutPermAllowed() {
        try {
            Object ops = ctx().getSystemService(android.content.Context.APP_OPS_SERVICE);
            java.lang.reflect.Method m = ops.getClass().getMethod(
                    "checkOpNoThrow", int.class, int.class, String.class);
            int mode = (Integer) m.invoke(ops, 10017,
                    android.os.Process.myUid(), ctx().getPackageName());
            return mode == android.app.AppOpsManager.MODE_ALLOWED;
        } catch (Throwable e) {
            return true;
        }
    }

    private void openShortcutPermSettings() {
        String pkg = ctx().getPackageName();
        android.content.Intent[] attempts = {
                new android.content.Intent("miui.intent.action.APP_PERM_EDITOR")
                        .setClassName("com.miui.securitycenter",
                                "com.miui.permcenter.permissions.PermissionsEditorActivity")
                        .putExtra("extra_pkgname", pkg),
                new android.content.Intent("miui.intent.action.APP_PERM_EDITOR")
                        .putExtra("extra_pkgname", pkg),
                new android.content.Intent(
                        android.provider.Settings.ACTION_APPLICATION_DETAILS_SETTINGS)
                        .setData(android.net.Uri.parse("package:" + pkg)),
        };
        for (android.content.Intent intent : attempts) {
            try { ctx().startActivity(intent); return; }
            catch (Throwable ignored) { }
        }
    }

    private void addShortcut(String pkg, int slot) {
        if (!shortcutPermAllowed()) {
            Toast.makeText(ctx(), "需要先允许「桌面快捷方式」权限，授权后自动继续创建",
                    Toast.LENGTH_LONG).show();
            openShortcutPermSettings();
            new Thread(() -> {
                for (int i = 0; i < 45; i++) {
                    try { Thread.sleep(2000); } catch (InterruptedException e) { return; }
                    if (shortcutPermAllowed()) {
                        main.post(() -> addShortcutInternal(pkg, slot));
                        return;
                    }
                }
            }).start();
            return;
        }
        addShortcutInternal(pkg, slot);
    }

    private void addShortcutInternal(String pkg, int slot) {
        if (pinShortcut(pkg, slot))
            Toast.makeText(ctx(), "已请求添加，确认桌面弹窗", Toast.LENGTH_LONG).show();
        else
            Toast.makeText(ctx(), "添加失败：桌面不支持或图标生成失败", Toast.LENGTH_LONG).show();
    }

    private void batchPickApp() {
        PackageManager pm = getPackageManager();
        List<String> pkgs = new ArrayList<>();
        List<String> names = new ArrayList<>();
        for (ApplicationInfo app : pm.getInstalledApplications(0)) {
            if ((app.flags & ApplicationInfo.FLAG_SYSTEM) != 0) continue;
            if ((app.flags & ApplicationInfo.FLAG_UPDATED_SYSTEM_APP) != 0) continue;
            if (pm.getLaunchIntentForPackage(app.packageName) == null) continue;
            pkgs.add(app.packageName);
            names.add(label(app.packageName));
        }
        List<Integer> order = new ArrayList<>();
        for (int i = 0; i < pkgs.size(); i++) order.add(i);
        Collections.sort(order, (a, b) -> names.get(a).compareTo(names.get(b)));
        String[] shown = new String[order.size()];
        for (int i = 0; i < order.size(); i++) shown[i] = names.get(order.get(i));
        new AlertDialog.Builder(ctx())
                .setTitle("批量创建：选择应用")
                .setItems(shown, (d, which) -> batchPickCount(pkgs.get(order.get(which))))
                .show();
    }

    private void batchPickCount(String pkg) {
        String[] counts = {"2 个分身（到应用3）", "3 个分身（到应用4）", "4 个分身（到应用5）",
                "5 个分身（到应用6）", "6 个分身（到应用7）", "7 个分身（到应用8）",
                "8 个分身（到应用9）", "9 个分身（到应用10）"};
        new AlertDialog.Builder(ctx())
                .setTitle("批量创建「" + label(pkg) + "」")
                .setItems(counts, (d, which) -> {
                    int target = 999 - (which + 1);
                    StringBuilder cmd = new StringBuilder();
                    for (int id = 999; id >= target; id--)
                        if (!slotApps.getOrDefault(id, Collections.emptySet()).contains(pkg))
                            cmd.append(CLI).append(" create ").append(pkg).append(' ').append(id).append("; ");
                    if (cmd.length() == 0) {
                        Toast.makeText(ctx(), "这些分身已全部存在", Toast.LENGTH_LONG).show();
                        return;
                    }
                    operate(cmd + "echo batch-done", "正在批量创建分身…");
                })
                .show();
    }

    private void backupManager() {
        su("ls -lt '" + backupDir() + "'/*.tar.gz '" + backupDir() + "'/*.tar.gz.enc 2>/dev/null"
                + " | awk '{print $5\" \"$9}'", (out, code) -> {
            if (out.trim().isEmpty()) {
                Toast.makeText(ctx(), "暂无备份", Toast.LENGTH_LONG).show();
                return;
            }
            String[] lines = out.trim().split("\n");
            String[] shown = new String[lines.length];
            String[] files = new String[lines.length];
            for (int i = 0; i < lines.length; i++) {
                String[] parts = lines[i].trim().split(" ", 2);
                files[i] = parts.length > 1 ? parts[1] : parts[0];
                shown[i] = files[i].substring(files[i].lastIndexOf('/') + 1)
                        + (parts.length > 1 ? "  (" + parts[0] + ")" : "");
            }
            new AlertDialog.Builder(ctx())
                    .setTitle("备份管理（点按删除）")
                    .setItems(shown, (d, which) -> new AlertDialog.Builder(ctx())
                            .setTitle("删除备份")
                            .setMessage(shown[which])
                            .setPositiveButton("删除", (d2, w2) -> operate(
                                    "rm -f '" + files[which] + "'; echo deleted", "正在删除备份…"))
                            .setNegativeButton("取消", null).show())
                    .show();
        });
    }

    private void precreatePool() {
        new AlertDialog.Builder(ctx())
                .setTitle("预创建全部槽位")
                .setMessage("提前创建 998~991 全部空槽位，之后加应用不再卡十几秒。"
                        + "创建过程约需一两分钟，期间手势可能暂时无响应。")
                .setPositiveButton("开始", (d, w) -> {
                    StringBuilder cmd = new StringBuilder();
                    for (int id = 998; id >= 991; id--)
                        if (!spaces.contains(id))
                            cmd.append(CLI).append(" create-space ").append(id).append("; ");
                    if (cmd.length() == 0) {
                        Toast.makeText(ctx(), "全部槽位已创建", Toast.LENGTH_LONG).show();
                        return;
                    }
                    operate(cmd + "echo pool-done", "正在预创建槽位…");
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private static String friendlyError(String out) {
        for (String line : out.split("\n")) {
            String t = line.trim();
            int at = t.indexOf("Exception: ");
            if (at >= 0) return "操作失败：" + t.substring(at + 11);
            if (t.startsWith("操作失败") || t.contains("失败")) return t;
        }
        return out.length() > 300 ? out.substring(0, 300) : out;
    }

    private void operate(String command, String doing) {
        if (busy) return;
        busy = true;
        statusView.setText(doing);
        LinearLayout box = column();
        box.setPadding(dp(24), dp(20), dp(24), dp(20));
        box.setBackground(panel(surface));
        android.widget.ProgressBar bar = new android.widget.ProgressBar(ctx());
        box.addView(bar, new LinearLayout.LayoutParams(-2, -2));
        TextView tip = text(box, doing + "\n系统正在处理，期间手势可能暂时无响应，请勿反复滑动或重启，完成后会自动恢复。",
                15, ink, false);
        tip.setPadding(0, dp(12), 0, 0);
        AlertDialog progress = new AlertDialog.Builder(ctx()).setView(box).create();
        progress.setCancelable(false);
        progress.setCanceledOnTouchOutside(false);
        if (progress.getWindow() != null)
            progress.getWindow().setBackgroundDrawable(
                    new android.graphics.drawable.ColorDrawable(android.graphics.Color.TRANSPARENT));
        progress.show();
        su(command, (out, code) -> {
            busy = false;
            progress.dismiss();
            Toast.makeText(ctx(), code == 0 ? "操作完成" : "操作失败（exit=" + code + "）",
                    Toast.LENGTH_LONG).show();
            statusView.setText(code == 0 ? out : friendlyError(out));
            refresh();
        });
    }
}
