# MiXspace++

Nine-clone module for HyperOS 3 / HyperOS 4 (Xiaomi). Adds 8 extra clone slots (998-991) on top of the stock dual-app user (999), for up to 9 isolated clones of any app.

- Author: CHERWIN
- Upstream: https://github.com/isxlan0/MiAppRepeatedlyPass

## Compatibility

- HyperOS 3 (Android 16 / SDK 36), verified on Xiaomi 14 Pro, HyperOS 3.0.306
- HyperOS 4 (SDK 37) path included, not yet device-verified
- Root: Magisk / KernelSU (arm64)
- LSPosed with libxposed API 102

Device-specific: Xiaomi HyperOS only.

## Features

- Nine clone slots injected into the stock dual-app settings page (create / launch / rename / delete)
- Module app with MIUIX-style UI and floating bottom tabs (Home / Clones / About)
- Launcher badges + numbered titles (e.g. WeChat2 ... WeChat10), custom rename
- Resolver picker listing all clones
- File manager space picker (HyperOS 3)
- Source code included: `os3-src/` (Java) and `bridge-smali/` (apktool base), see BUILDING.md

## Install

Flash the zip in Magisk/KernelSU, enable in LSPosed with scopes: system, com.miui.home, com.miui.securitycore, com.miui.securitycenter, com.android.systemui, com.android.settings, com.android.fileexplorer. Reboot.

## License

MIT for original code; upstream and system components under their own licenses.
