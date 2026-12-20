# MiXspace++ 构建说明

- `os3-src/`：新写 Java 源码（Os3SecurityUi / ManagementActivity / FileExplorerHooks）
- `bridge-smali/`：9 分身 bridge 的 apktool 反汇编基础（含 OS3/OS4 双 patterns assets），os3-src 编译后 d8 转 smali 并入此处
- `module/`：模块脚本与 module.prop（源码包内路径）

重编 bridge：JDK17 + apktool 3.0.3 `apktool b bridge-smali` → zipalign → apksigner 自行签名（源码包不含签名密钥）。
模块包结构：module.prop / customize.sh / prepare-native.sh 等脚本 + bridge.apk + bin/ + system/system_ext/lib64/ 原生模板（OS3/OS4 private 双模板，安装时按 SDK 选择）。
