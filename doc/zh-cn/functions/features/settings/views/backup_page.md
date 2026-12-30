# lib/features/settings/views/backup_page.dart

`MyAppsBackupTimeline` 按日期列出所有备份。`_createBackup` 提示创建成功、数据未变或备份失败。`MyAppsBackupSettings` 只提供自动备份和保留期限。手动删除和到期清理都会将后继仍需的数据合并到下一保留点，验证替代清单后才移除原文件。

## 声明

| 声明 | 种类 | Tier | 用途 |
|---|---|---|---|
| `BackupPage`（构造函数） | 构造函数 | B | 创建页面组件（无参数）。 |
| `createState` | 方法（`BackupPage`） | B | 创建页面可变状态对象。 |
| `initState` | 方法（组件生命周期） | B | 启动初始备份列表/设置加载。 |
| [`_load`](#_load) | 方法（`_BackupPageState`） | A | 从 `BackupService` 加载备份设置和当前备份列表。 |
| [`_createBackup`](#_createbackup) | 方法（`_BackupPageState`） | A | 创建新备份并报告成功/失败。 |
| [`_restoreBackup`](#_restorebackup) | 方法（`_BackupPageState`） | A | 挑模块、确认并恢复备份，为安全先禁用自动同步。 |
| [`_deleteBackup`](#_deletebackup) | 方法（`_BackupPageState`） | A | 确认并删除备份捆绑，然后重载列表。 |
| [`_toggleAutoBackup`](#_toggleautobackup) | 方法（`_BackupPageState`） | A | 持久化自动备份启用标志。 |
| [`_setRetention`](#_setretention) | 方法（`_BackupPageState`） | A | 持久化备份保留天数设置。 |
| `build` | 方法（组件） | B | 渲染信息卡片、设置小节、创建备份块和备份历史列表，放在封顶 `formMaxWidth` 并居中的一列里。 |
| `_RestoreModuleDialog`（构造函数） | 构造函数 | B | 存储可从捆绑恢复的模块列表。 |
| `createState`（`_RestoreModuleDialog`） | 方法（`_RestoreModuleDialog`） | B | 创建对话框可变状态对象。 |
| `initState`（`_RestoreModuleDialogState`） | 方法（组件生命周期） | B | 默认把所选模块集合播种为"全部模块"。 |
| `build`（`_RestoreModuleDialogState`） | 方法（组件） | B | 渲染全选复选框加每个可恢复模块一个复选框。 |

## 文档

### `Future<void> _load()` <a id="_load"></a>
- **种类：** `_BackupPageState` 的方法
- **来源：** `lib/features/settings/views/backup_page.dart`（第 51 行）
- **用途：** 从 `BackupService` 加载备份设置（自动备份标志、保留天数）和当前备份历史，并刷新页面。
- **输入：** 无。
- **返回：** `Future<void>`。
- **副作用：** 调用 `BackupService.loadSettings()` 和 `BackupService.listBackups()`（`backups/` 下文件系统读取）；成功时 `setState`。
- **算法：**
  1. Await `BackupService.loadSettings()` 填充服务静态 `autoBackupEnabled`/`retentionDays`。
  2. Await `BackupService.listBackups()` 获取当前 `List<BackupInfo>`（每个条目其 JSON 解析失败时已标记 `corrupt: true`——见 [备份、恢复与导出 — 原子写与损坏捆绑处理](../../../../backup-restore.md#atomic-writes-and-corrupt-bundle-handling)）。
  3. 仍挂载时在单个 `setState` 复制全部四个值进本地状态（`_backups`、`_autoBackup`、`_retentionDays`、`_loading = false`）。
- **用法：** 首次加载从 `initState()` 调用，每次创建/恢复/删除后再次刷新可见列表（如 [`_createBackup`](#_createbackup) 末尾）。
- **备注：** 无。

### `Future<void> _createBackup()` <a id="_createbackup"></a>

创建成功后刷新历史，数据未变时复用最近的恢复点。

### `Future<void> _restoreBackup(BackupInfo backup)` <a id="_restorebackup"></a>

选择模块并确认还原时间。首次写入前关闭自动同步，仅在失败且未写入时恢复原设置。成功后重新加载页面，提示缺失图片并刷新历史。还原后的资料库需在 WebDAV 页面确认后才能同步。

### `Future<void> _deleteBackup(BackupInfo backup)` <a id="_deletebackup"></a>

手动删除和到期清理都会将后继仍需的数据合并到下一保留点，验证替代清单后才移除原文件。

### `Future<void> _toggleAutoBackup(bool value)` <a id="_toggleautobackup"></a>
- **种类：** `_BackupPageState` 的方法
- **来源：** `lib/features/settings/views/backup_page.dart`（第 279 行）
- **用途：** 启用或禁用自动备份并持久化设置。
- **输入：** `value` — 新开关状态。
- **返回：** `Future<void>`。
- **副作用：** `setState` 更新 `_autoBackup`；设置 `BackupService.autoBackupEnabled`；调用 `BackupService.saveSettings()`（写 `storage_config.json`）。
- **算法：** 经 `setState` 立即更新本地状态、把值镜像到服务静态 `autoBackupEnabled`，然后 await `saveSettings()` 持久化。
- **用法：** `build` 中"Auto Backup"`SwitchListTile` 的 `onChanged: _toggleAutoBackup`（`lib/features/settings/views/backup_page.dart`，第 346 行）。
- **备注：** 无。

### `Future<void> _setRetention(int days)` <a id="_setretention"></a>
- **种类：** `_BackupPageState` 的方法
- **来源：** `lib/features/settings/views/backup_page.dart`（第 290 行）
- **用途：** 更改备份保留期并持久化。
- **输入：** `days` — 固定 `_retentionOptions` 之一（`0, 3, 7, 14, 30, 60, 90`；`0` 意为永久保留）。
- **返回：** `Future<void>`。
- **副作用：** `setState` 更新 `_retentionDays`；设置 `BackupService.retentionDays`；调用 `BackupService.saveSettings()`。
- **算法：** 与 [`_toggleAutoBackup`](#_toggleautobackup) 相同形态：本地 `setState`、镜像到服务静态字段、await 持久化调用。
- **用法：** `build` 中保留 `DropdownButton<int>` 的 `onChanged: (v) { if (v != null) _setRetention(v); }`（`lib/features/settings/views/backup_page.dart`，第 360 行）。
- **备注：** 实际基于天的删除逻辑（`_cleanOldBackups()`）住在 `BackupService`，不在这里——此方法只持久化所选阈值；见 [备份、恢复与导出 — 保留](../../../../backup-restore.md#retention)。

## 个人资料模块标签（自 1.7.0 起）

恢复模块对话框的标签映射新增 `profileModuleId: (l10n.backupModuleProfile, Icons.person_outline)`，因此包含 `profile.json` 的备份会提供“个人资料”模块（恢复标签为*个人资料*）。
