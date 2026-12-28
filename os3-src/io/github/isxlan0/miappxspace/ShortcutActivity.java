package io.github.cherwing.mixspacepp;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.widget.Toast;

/**
 * Desktop shortcut entry: launches a clone through the module CLI via su.
 * Also owns the custom badge config used when ManagementActivity
 * synthesizes the pinned-shortcut icon. The launcher's own native badge
 * is drawn by MiuiHome's Dart layer, so the module cannot restyle that;
 * this config only affects shortcut icons the module itself composes
 * for "添加到桌面".
 */
public final class ShortcutActivity extends Activity {
    static final String PREFS = "mixspacepp";
    static final String KEY_BADGE_ENABLED = "badge_enabled";
    static final String KEY_BADGE_STYLE = "badge_style";
    static final String KEY_BADGE_COLOR = "badge_color";
    static final String KEY_BADGE_SHAPE = "badge_shape";
    static final String KEY_BADGE_CONTENT = "badge_content";
    static final String KEY_BADGE_TEXT = "badge_text";
    static final String KEY_BADGE_POS = "badge_pos";
    static final String STYLE_SYSTEM = "system";
    static final String STYLE_ORANGE = "orange";
    static final String STYLE_BLUE = "blue";

    static final String[][] COLORS = {
            {"orange", "橙", "#FF7A00"}, {"blue", "蓝", "#3482FF"},
            {"green", "绿", "#22B573"}, {"red", "红", "#E64545"},
            {"purple", "紫", "#8A5CF6"}};
    static final String[][] SHAPES = {{"circle", "圆"}, {"square", "圆角方"}};
    static final String[][] CONTENTS = {
            {"number", "序号"}, {"dual", "双开标"}, {"custom", "自定义文字"},
            {"template", "序号+文字"}};
    static final String[][] POSITIONS = {
            {"br", "右下"}, {"bl", "左下"}, {"tr", "右上"}};

    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences(PREFS, 0);
    }

    static boolean badgeEnabled(Context c) {
        return prefs(c).getBoolean(KEY_BADGE_ENABLED, true);
    }

    static String badgeStyle(Context c) {
        String s = prefs(c).getString(KEY_BADGE_STYLE, STYLE_ORANGE);
        return STYLE_SYSTEM.equals(s) || STYLE_BLUE.equals(s) ? s : STYLE_ORANGE;
    }

    static String badgeColor(Context c) {
        String v = prefs(c).getString(KEY_BADGE_COLOR, null);
        if (v == null) v = STYLE_BLUE.equals(badgeStyle(c)) ? "blue" : "orange";
        for (String[] row : COLORS) if (row[0].equals(v)) return v;
        return "orange";
    }

    static int badgeColorValue(Context c) {
        String v = badgeColor(c);
        for (String[] row : COLORS)
            if (row[0].equals(v)) return android.graphics.Color.parseColor(row[2]);
        return 0xFFFF7A00;
    }

    private static String pick(Context c, String key, String[][] options, String def) {
        String v = prefs(c).getString(key, def);
        for (String[] row : options) if (row[0].equals(v)) return v;
        return def;
    }

    static String badgeShape(Context c) { return pick(c, KEY_BADGE_SHAPE, SHAPES, "circle"); }
    static String badgeContent(Context c) {
        String def = STYLE_SYSTEM.equals(badgeStyle(c)) ? "dual" : "number";
        return pick(c, KEY_BADGE_CONTENT, CONTENTS, def);
    }
    static String badgePos(Context c) { return pick(c, KEY_BADGE_POS, POSITIONS, "br"); }
    static String badgeText(Context c) {
        String t = prefs(c).getString(KEY_BADGE_TEXT, "");
        return t == null ? "" : t.trim();
    }

    static String badgeLabel(Context c, int slot) {
        String content = badgeContent(c);
        if ("dual".equals(content)) return "双";
        int n = 1001 - slot;
        if ("custom".equals(content)) {
            String t = badgeText(c);
            if (!t.isEmpty()) return t.length() > 2 ? t.substring(0, 2) : t;
        }
        if ("template".equals(content)) {
            String t = badgeText(c);
            if (t.isEmpty()) t = "m{n}";
            String label = t.replace("{n}", String.valueOf(n));
            return label.length() > 4 ? label.substring(0, 4) : label;
        }
        return String.valueOf(n);
    }

    /** Compose a 192px shortcut icon with the configured custom badge. */
    static Bitmap composeIcon(Context context, Drawable icon, int slot) {
        Bitmap bmp = Bitmap.createBitmap(192, 192, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bmp);
        icon.setBounds(0, 0, 192, 192);
        icon.draw(canvas);
        if (!badgeEnabled(context)) return bmp;
        String pos = badgePos(context);
        float cx = "bl".equals(pos) ? 44f : 148f;
        float cy = "tr".equals(pos) ? 44f : 148f;
        boolean square = "square".equals(badgeShape(context));
        Paint badge = new Paint(Paint.ANTI_ALIAS_FLAG);
        badge.setColor(badgeColorValue(context));
        if (square) canvas.drawRoundRect(new RectF(cx - 40, cy - 40, cx + 40, cy + 40), 16, 16, badge);
        else canvas.drawCircle(cx, cy, 42, badge);
        badge.setColor(0xFFFFFFFF);
        badge.setStyle(Paint.Style.STROKE);
        badge.setStrokeWidth(6);
        if (square) canvas.drawRoundRect(new RectF(cx - 40, cy - 40, cx + 40, cy + 40), 16, 16, badge);
        else canvas.drawCircle(cx, cy, 42, badge);
        badge.setStyle(Paint.Style.FILL);
        badge.setTextAlign(Paint.Align.CENTER);
        badge.setFakeBoldText(true);
        String label = badgeLabel(context, slot);
        badge.setTextSize(label.length() > 2 ? 30 : label.length() > 1 ? 36 : 48);
        Paint.FontMetrics fm = badge.getFontMetrics();
        canvas.drawText(label, cx, cy - (fm.ascent + fm.descent) / 2f, badge);
        return bmp;
    }

    @Override public void onCreate(Bundle state) {
        super.onCreate(state);
        String pkg = getIntent().getStringExtra("pkg");
        int slot = getIntent().getIntExtra("slot", 999);
        if (pkg != null) {
            // Direct launch: resolve the clone's launcher component and start
            // it as that user via su, no module UI in between. Falls back to
            // the module CLI when the component cannot be resolved.
            String component = null;
            try {
                android.content.Intent launch =
                        getPackageManager().getLaunchIntentForPackage(pkg);
                if (launch != null && launch.getComponent() != null)
                    component = launch.getComponent().flattenToShortString();
            } catch (Exception ignored) {}
            final String cmd = component != null
                    ? "cmd activity start --user " + slot + " -n " + component
                    : "/data/adb/modules/mi_xspace_pp/bin/miapp start " + pkg + " " + slot;
            new Thread(() -> {
                try {
                    Process p = Runtime.getRuntime().exec(new String[]{"su", "-c", cmd});
                    if (p.waitFor() != 0 && cmd.startsWith("cmd ")) {
                        Runtime.getRuntime().exec(new String[]{"su", "-c",
                                "/data/adb/modules/mi_xspace_pp/bin/miapp start "
                                        + pkg + " " + slot}).waitFor();
                    }
                } catch (Exception ignored) {}
            }).start();
        }
        finish();
        overridePendingTransition(0, 0);
    }
}
