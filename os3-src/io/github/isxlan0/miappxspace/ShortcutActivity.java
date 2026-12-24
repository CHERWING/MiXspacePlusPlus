package io.github.cherwing.mixspacepp;

import android.app.Activity;
import android.os.Bundle;
import android.widget.Toast;

/** Desktop shortcut entry: launches a clone through the module CLI via su. */
public final class ShortcutActivity extends Activity {
    @Override public void onCreate(Bundle state) {
        super.onCreate(state);
        String pkg = getIntent().getStringExtra("pkg");
        int slot = getIntent().getIntExtra("slot", 999);
        if (pkg != null) {
            new Thread(() -> {
                try {
                    Process p = Runtime.getRuntime().exec(new String[]{"su", "-c",
                            "/data/adb/modules/mi_xspace_pp/bin/miapp start " + pkg + " " + slot});
                    p.waitFor();
                } catch (Exception e) {
                    runOnUiThread(() -> Toast.makeText(this,
                            "启动失败：" + e.getMessage(), Toast.LENGTH_LONG).show());
                }
            }).start();
        }
        finish();
    }
}
