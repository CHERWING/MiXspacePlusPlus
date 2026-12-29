<div align="center">

# MiXspace++

**HyperOS 3 / HyperOS 4 双兼容 · 九分身模块**

在系统自带应用双开（999）之外，再提供 8 个额外分身槽位，
最多同时拥有 **9 个分身**，每个分身数据完全隔离。

[![HyperOS](https://img.shields.io/badge/HyperOS-3%20%7C%204-3482FF?style=flat-square)](https://github.com/CHERWING/MiXspacePlusPlus)
[![Android](https://img.shields.io/badge/Android-16%20%2F%20SDK%2036--37-34C759?style=flat-square)](https://github.com/CHERWING/MiXspacePlusPlus)
[![LSPosed](https://img.shields.io/badge/LSPosed-API%20102-FF9500?style=flat-square)](https://github.com/LSPosed/LSPosed)
[![License](https://img.shields.io/badge/License-MIT-8A8A8A?style=flat-square)](LICENSE)

作者 **CHERWIN** · 原项目（上游）[isxlan0/MiAppRepeatedlyPass](https://github.com/isxlan0/MiAppRepeatedlyPass)

</div>

---

## 🌟 本版特色

原项目只支持 HyperOS 4。本版由 CHERWIN 完整适配 **HyperOS 3** 并做成 **OS3 / OS4 双兼容**，一个包通吃两代系统，运行时按 SDK 自动走对应路径。1.2.72 起 HyperOS 4.0.2.0 已真机验证：桌面序号、999/额外分身角标、文件管理空间选择、自定义角标、批量替换图标、隐藏原图标。

### HyperOS 3 深度适配（真机验证）

- **Framework 全量核对**：framework / services / miui-framework / miui-services 的 Hook 规则逐项对着 HyperOS 3.0.306 ROM 审计适配，不是简单改版本号硬套。
- **原生库适配**：bundle / security 系统库的识别与转发适配 OS3 的 Rust 角标符号与指令；安装时自动识别并提取当前 ROM 的原始库，OTA 后开机自动复查、失效自愈。
- **双开设置页原生注入**：OS3 的安全核心是另一代 UI 实现，本版按 OS3 结构重新注入——应用详情页直接出现「应用分身」分类与 999~991 九槽位，创建 / 启动 / 重命名 / 删除、默认打开应用、微信支付 / 登录 / 唤醒等个性设置下拉，与系统原生双开体验一致。
- **桌面角标修复**：OS3 桌面没有 OS4 的 Dart 角标层，本版保留系统双开角标，配合名称后缀（微信2、微信3 … 微信10）一眼区分每个分身。
- **文件管理空间选择**：原版文件管理只认 999，本版拦截「应用双开」入口，弹窗选择任意分身空间（999 / 998 …）直达对应文件夹——这是原项目没有的功能。

### 双兼容设计

| | HyperOS 3（SDK 36） | HyperOS 4（SDK 37） |
| --- | --- | --- |
| Hook 规则 | OS3 patterns（ROM 审计） | 原版 patterns |
| 双开设置 UI | OS3 注入实现 | 原版注入实现 |
| 桌面角标 | 系统角标 + 名称后缀 | Dart 数字角标 |
| 原生模板 | OS3 符号模板 | OS4 符号模板 |

安装脚本自动识别 SDK 并选择对应原生模板，无需手动区分版本。

### 体验打磨

- **MIUIX 风格模块 App**：大标题、圆角卡片、浅灰底，运行状态一目了然，深色模式同步适配。
- **分身管理页**：九槽位状态一览，选应用弹窗带图标与实时搜索，已有分身只列用户应用不刷屏。
- **Resolver 多选**：应用内跳转弹窗列出全部已建分身并标注名称，支持记住选择，不再只能选系统分身。
- **防误删**：删除系统双开账户前强制先删其余分身并全量警告；弹窗防叠层、取消不误导航等细节均经真机打磨。

## ✨ 功能一览

| 功能 | 说明 |
| --- | --- |
| 🧩 **九分身槽位** | 系统分身 999 + 额外 998 / 997 / 996 / 995 / 994 / 993 / 992 / 991 |
| ⚙️ **双开设置页注入** | 设置 → 应用双开 → 应用详情，九槽位直接创建 / 启动 / 重命名 / 删除 |
| 📱 **模块 App 管理页** | MIUIX 风格界面，槽位状态一览，选应用带搜索与图标 |
| 🏷️ **角标与改名** | 分身带系统双开角标，名称自动后缀区分（微信2、微信3 … 微信10），支持自定义改名 |
| 🔀 **Resolver 多选** | 应用内跳转时弹窗列出全部已建分身，支持记住选择 |
| 📁 **文件管理空间选择** | 系统文件管理「应用双开」弹窗选空间，直达对应分身文件夹（HyperOS 3/4） |
| 🎨 **自定义角标** | 快捷方式图标角标颜色/形状/内容/位置可调，批量替换、隐藏原图标 |
| 🛡️ **手机管家显示** | 应用管理列表显示各分身应用（带分身后缀名） |
| 💾 **备份 / 恢复** | 分身数据 tar 备份与恢复，可选 AES 密码加密，备份路径可自定义 |
| 🛠️ **分身管理增强** | 点分身启动/改名/清数据/删除/冻结/桌面快捷方式，长按槽位改空间名/删空间，批量创建、预创建槽位、占用空间显示 |
| 🔒 **重置保护** | 删除系统双开账户前要求先删其余分身，防误删数据 |

## 📋 兼容性

| 项目 | 要求 |
| --- | --- |
| 系统 | **HyperOS 3**（Android 16 / SDK 36）/ **HyperOS 4**（SDK 37），运行时按 SDK 自动分支 |
| 已验证设备 | 小米 14 Pro（shennong）· HyperOS 3.0.306.0.WNBCNXM |
| Root | KernelSU / Magisk（arm64） |
| Xposed 框架 | LSPosed，支持 libxposed API 102 |

> [!NOTE]
> SDK 36 走 HyperOS 3 适配路径（已真机验证）；SDK 37 走原版 HyperOS 4 路径（patterns / 安全核心 UI / Dart 角标 / 原生模板按原项目规则离线核对，**未经 HyperOS 4 真机验证**，首刷请先备份）。

## 🚀 安装

1. **备份**重要数据，并确认有可用的恢复手段（如能进 Recovery 禁用模块）。
2. 在 KernelSU / Magisk 管理器中刷入模块 zip，留意安装日志中 prepare 阶段是否 `PASS`。
3. 在 LSPosed 中启用本模块，作用域勾选：

   | 作用域 | 包名 |
   | --- | --- |
   | 系统框架 | `system` |
   | 系统桌面 | `com.miui.home` |
   | 安全核心组件 | `com.miui.securitycore` |
   | 手机管家 | `com.miui.securitycenter` |
   | 系统界面 | `com.android.systemui` |
   | 设置 | `com.android.settings` |
   | 文件管理 | `com.android.fileexplorer` |

4. **重启**。
5. 使用模块 App 分身管理页时，在 KernelSU 管理器中给 MiXspace++ 授予超级用户权限。

> [!WARNING]
> 若手机里装过旧版 bridge APK 且签名不同，安装会因签名冲突中止；先卸载旧 bridge 再刷入。

## 📖 使用

- **双开设置页**：设置 → 应用双开 → 选择应用 →「应用分身」分类里点未创建的槽位创建，点已创建的分身启动 / 重命名 / 删除。
- **模块 App**：打开 MiXspace++ →「分身管理」，点槽位选应用创建，或在「已有分身」列表删除。
- **文件管理**：系统文件管理 → 浏览 → 文件类型「更多」→「应用双开」，弹窗选择要进入的双开空间。
- **命令行**（root shell）：

  ```sh
  /data/adb/modules/mi_xspace_pp/bin/miapp status
  /data/adb/modules/mi_xspace_pp/bin/miapp create com.tencent.mm 998
  /data/adb/modules/mi_xspace_pp/bin/miapp remove com.tencent.mm 998
  ```

  槽位顺序为 999（应用2，系统分身）、998（应用3）、997（应用4）……删除会清除对应分身数据。

## 🗑️ 卸载与回滚

1. 先在「应用设置 → 应用双开 → 设置」中删除双开账户（会清除分身数据，请先备份）；
2. 再卸载 LSPosed 模块 APK；
3. 最后在 KernelSU / Magisk 管理器中卸载本模块。

出现桌面或 system_server 异常时，可在管理器中禁用 / 删除模块后重启；无法开机时进 Recovery 删除 `/data/adb/modules/mi_xspace_pp` 目录。

## ⚠️ 已知限制

- HyperOS 3 桌面没有 Flutter/Dart 角标层，分身区分靠**系统双开角标 + 名称后缀**，与原版数字角标样式不同。
- 文件管理的分类聚合（图片 / 视频等）尚未索引额外分身（998~991）的内容；进入分身文件夹浏览不受影响。
- 系统分身（999）的删除只能在双开设置中完成，模块管理页对 999 只显示状态。
- 仅在上述已验证 ROM 上完整测试；其他机型 / 版本未经验证，系统更新后 Hook 规则可能需要重新适配。

## 🙏 致谢

- 原项目：[isxlan0/MiAppRepeatedlyPass](https://github.com/isxlan0/MiAppRepeatedlyPass)（Xiao Lan / isxlan0），本版的九分身与自定义改名能力源于该项目。
- 参考仓库：[JACKTPAN/MiAppRepeatedlyPass](https://github.com/JACKTPAN/MiAppRepeatedlyPass)。
- [libxposed](https://github.com/libxposed/api)、[LSPosed](https://github.com/LSPosed/LSPosed) 提供接口与运行框架。
- 小米 / HyperOS 系统组件并非本项目原创，其权利归相应权利人。

## 📄 免责声明与许可证

本项目仅供学习交流。刷机与系统修改有风险，可能导致分身数据丢失、应用异常或系统无法启动；使用前请自行备份并评估风险，使用者自行承担后果。项目按现状提供，不保证适配所有设备与系统版本。本项目与小米及上述参考项目不存在官方合作或背书关系。

本项目原创代码使用 [MIT License](LICENSE)；依赖项目与系统组件遵循各自许可证。

<div align="center">

**MiXspace++** · Made by CHERWIN

</div>
