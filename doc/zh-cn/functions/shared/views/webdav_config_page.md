# lib/shared/views/webdav_config_page.dart

`MyAppsReplicaPanel` 负责检查服务器、选择来源、确认、审阅冲突及还原后审批。`ReplicaSetupLabels` 和 `ReplicaErrorLabels` 提供步骤及脱敏错误消息。只有已绑定且未暂停的资料库可以自动同步。设置完成前，保存的账号可用于连接检查和手动设置。若有未完成的上传或冲突，可在原目标手动处理。

## 声明

| 声明 | 种类 | Tier | 用途 |
|---|---|---|---|
| `WebDAVConfigPage`（构造函数） | 构造函数 | B | 创建页面组件（无参数）。 |
| `createState` | 方法（`WebDAVConfigPage`） | B | 创建页面可变状态对象。 |
| [`initState`](#initstate) | 方法（组件生命周期） | A | 注册同步状态监听器并加载保存配置。 |
| `_refreshSyncStatus` | 方法（`_WebDAVConfigPageState`） | B | 响应 `AutoSyncService` 状态变化重建。 |
| [`_loadConfig`](#_loadconfig) | 方法（`_WebDAVConfigPageState`） | A | 把保存 `WebDAVConfig` 加载进文本控制器。 |
| `dispose` | 方法（组件生命周期） | B | 注销监听器并释放四个文本控制器。 |
| `_currentConfig` | getter（`_WebDAVConfigPageState`） | B | 从当前控制器文本和 `_autoSync` 构建 `WebDAVConfig`。 |
| [`_saveConfig`](#_saveconfig) | 方法（`_WebDAVConfigPageState`） | A | 把当前表单持久化为 WebDAV 配置，完整配置时触发立即同步。 |
| [`_testConnection`](#_testconnection) | 方法（`_WebDAVConfigPageState`） | A | 测试到配置 WebDAV 服务器的连通性。 |
| [`_syncNow`](#_syncnow) | 方法（`_WebDAVConfigPageState`） | A | 运行手动前台同步并把结果路由到冲突解决或普通结果对话框。 |
| [`_showSyncResult`](#_showsyncresult) | 方法（`_WebDAVConfigPageState`） | A | 呈现非冲突同步结果：失败对话框、警告对话框或成功 snackbar。 |
| `_progressText` | 方法（`_WebDAVConfigPageState`） | B | 把 `SyncProgress` 阶段映射到本地化状态行。 |
| [`_resolveConflicts`](#_resolveconflicts) | 方法（`_WebDAVConfigPageState`） | A | 每个挂起冲突显示一个对话框，然后上传解决数据。 |
| [`_disconnect`](#_disconnect) | 方法（`_WebDAVConfigPageState`） | A | 删除保存 WebDAV 配置并清除表单。 |
| `_fillNextcloud` | 方法（`_WebDAVConfigPageState`） | B | 用 Nextcloud WebDAV URL/路径预设填充表单。 |
| `build` | 方法（组件） | B | 渲染配置表单、同步状态卡片、进度条和同步/断开操作，放在封顶 `formMaxWidth` 并居中的一列里。 |
| `_ConflictDialog`（构造函数） | 构造函数 | B | 存储要显示的冲突。 |
| [`_modifiedAtOf`](#_modifiedatof) | 方法（`_ConflictDialog`，静态） | A | 从动态冲突记录提取显示就绪 `modifiedAt` 时间戳（如有）。 |
| `build`（`_ConflictDialog`） | 方法（组件） | B | 渲染冲突对话框：记录名、两侧时间戳/ID、保留本地/保留远程操作。 |

## 文档

### `void initState()` <a id="initstate"></a>
- **种类：** `_WebDAVConfigPageState` 的方法（组件生命周期覆盖）
- **来源：** `lib/shared/views/webdav_config_page.dart`（第 44 行）
- **用途：** 把本页接入后台同步状态通知并加载先前保存 WebDAV 配置。
- **输入：** 无。
- **返回：** `None`。
- **副作用：** 把 `_refreshSyncStatus` 注册到 `AutoSyncService.instance.addOnStatusChanged`；启动（不 await）`_loadConfig()` 加载。
- **算法：** 调用 `super.initState()`、注册状态变更监听器，然后不 await 地调用 `_loadConfig()`。
- **用法：** `_WebDAVConfigPageState` 首次插入树时由 Flutter 框架自动调用。
- **备注：** 对应 `dispose()`（第 83 行）移除相同监听器并释放四个 `TextEditingController`（`_urlController`、`_userController`、`_passController`、`_pathController`）。

### `Future<void> _loadConfig()` <a id="_loadconfig"></a>
- **种类：** `_WebDAVConfigPageState` 的方法
- **来源：** `lib/shared/views/webdav_config_page.dart`（第 64 行）
- **用途：** 把持久化 `WebDAVConfig`（如有）加载进表单文本控制器和自动同步开关。
- **输入：** 无。
- **返回：** `Future<void>`。
- **副作用：** 调用 `WebDAVService.loadConfig()`（读取 `webdav_config.json`）；直接修改四个控制器 `.text`（非经 `setState`，因为那在末尾一次发生）；`setState` 清除 `_loading`。
- **算法：** Await `WebDAVService.loadConfig()`；非 null 时把 `serverUrl`/`username`/`password`/`remotePath` 复制进匹配控制器、`isConfigured`/`autoSync` 复制进 `_isConfigured`/`_autoSync`；然后无论配置是否曾存在，仍挂载时设 `_loading = false`。
- **用法：** 从 [`initState`](#initstate) 调用一次。
- **备注：** 尚无配置时控制器保持初始值（`_pathController` 默认 `/MyDevice`）且 `_isConfigured` 保持 `false`。

### `Future<void> _saveConfig()` <a id="_saveconfig"></a>
- **种类：** `_WebDAVConfigPageState` 的方法
- **来源：** `lib/shared/views/webdav_config_page.dart`（第 110 行）
- **用途：** 把表单当前值持久化为 WebDAV 配置，结果完整配置且自动同步开启时请求立即同步。
- **输入：** 无。
- **返回：** `Future<void>`。
- **副作用：** 调用 `WebDAVService.saveConfig`（写 `webdav_config.json`）；可能调用 `AutoSyncService.instance.requestSyncNow()`；`setState`；显示 snackbar。
- **算法：**
  1. 从 `_currentConfig`（当前控制器文本 + `_autoSync`）构建 `config`。
  2. Await `WebDAVService.saveConfig(config)`。
  3. 经 `setState` 设 `_isConfigured = config.isConfigured`。
  4. `config.isConfigured && config.autoSync` 时调用 `AutoSyncService.instance.requestSyncNow()`——见 [WebDAV 同步 — 自动同步触发器](../../../sync.md#auto-sync-triggers)（"保存/启用完整配置的自动同步 WebDAV 设置"触发器）。
  5. 仍挂载时显示 `settingsWebDAVConfigSaved`。
- **用法：** `build` 中"保存"按钮的 `onPressed: _saveConfig`（`lib/shared/views/webdav_config_page.dart`，第 568 行）。
- **备注：** 无。

### `Future<void> _testConnection()` <a id="_testconnection"></a>
- **种类：** `_WebDAVConfigPageState` 的方法
- **来源：** `lib/shared/views/webdav_config_page.dart`（第 133 行）
- **用途：** 验证当前输入凭据/URL 能否到达 WebDAV 服务器，不保存它们。
- **输入：** 无。
- **返回：** `Future<void>`。
- **副作用：** 设 `_testing`（驱动按钮转圈）；调用 `WebDAVService.testConnection(_currentConfig)`（网络请求）；显示结果 snackbar。
- **算法：** 设 `_testing = true`；await `WebDAVService.testConnection(_currentConfig)`；仍挂载时清除 `_testing` 并按布尔结果显示 `settingsWebDAVConnectionSuccess` 或 `settingsWebDAVConnectionFailed`。
- **用法：** `build` 中"测试连接"按钮的 `onPressed: _testing ? null : _testConnection`（`lib/shared/views/webdav_config_page.dart`，第 575 行）——测试已运行时禁用。
- **备注：** 用内存 `_currentConfig` 而非保存配置，使用户能在保存前测试变更。

### `Future<void> _syncNow()` <a id="_syncnow"></a>

确认隐私提醒后，在唤醒锁保护下同步已绑定的资料库。文件引擎遗留的未决操作通过单独的手动恢复入口处理。完成后刷新状态，冲突由用户逐项审核。

### `Future<void> _showSyncResult(SyncResult result)` <a id="_showsyncresult"></a>

显示操作结果和图片警告，冲突另行审阅。

### `Future<void> _resolveConflicts(SyncResult result)` <a id="_resolveconflicts"></a>
- **种类：** `_WebDAVConfigPageState` 的方法
- **来源：** `lib/shared/views/webdav_config_page.dart`（第 386 行）
- **用途：** 走每个挂起记录冲突，让用户为每个保留本地或远程版本，完全解决后上传合并结果。
- **输入：** `result` — `result.pending` 已设（`result.hasConflicts == true`）的 `SyncResult`。
- **返回：** `Future<void>`。
- **副作用：** 每个冲突显示一个不可关闭 `_ConflictDialog`；获取/释放 `SyncWakeLock`；调用 `WebDAVService.finalizePendingSync`；经 `AutoSyncService` 记录结果；显示 snackbar。
- **算法：**
  1. 按顺序迭代 `result.pending!.allConflicts`。
  2. 对每个冲突，未挂载立即返回；否则显示 `_ConflictDialog(conflict: conflict)` 并 await 所选记录。
  3. 用户未选择地关闭对话框（`chosen == null`）——如系统返回手势——方法调用 `AutoSyncService.instance.recordSyncResult(result)`（记录为仍挂起/失败）、显示 `settingsWebDAVSyncFailed` 并立即返回：**不上传任何东西、不显示剩余冲突**，匹配 [WebDAV 同步 — 手动 vs 自动同步](../../../sync.md#manual-vs-auto-sync) 的"关闭任何冲突对话框中止整个解决"规则。
  4. 否则在 `resolutions[conflict.id]` 下记录所选记录并继续下一冲突。
  5. 每个冲突都有解决后，获取 `SyncWakeLock`、在总是释放唤醒锁的 `try`/`finally` 内 await `WebDAVService.finalizePendingSync(_currentConfig, pending, resolutions)`，并调用 `AutoSyncService.instance.recordFinalizeResult(ok)`。
  6. 按 `ok` 显示 `settingsWebDAVSyncSuccess` 或 `settingsWebDAVSyncFailed`。
- **用法：** `result.hasConflicts` 为 true 时从 [`_syncNow`](#_syncnow) 调用。
- **备注：** `NetworkDevice` 冲突无可显示 `modifiedAt`，因此 `_ConflictDialog` 为它们回退记录 ID（见下面 [`_modifiedAtOf`](#_modifiedatof) 和 [WebDAV 同步 — NetworkDevice 复合键合并](../../../sync.md#networkdevice-composite-key-merge)）。

### `Future<void> _disconnect()` <a id="_disconnect"></a>
- **种类：** `_WebDAVConfigPageState` 的方法
- **来源：** `lib/shared/views/webdav_config_page.dart`（第 445 行）
- **用途：** 移除保存 WebDAV 配置并把表单重置为空白/默认状态。
- **输入：** 无。
- **返回：** `Future<void>`。
- **副作用：** 调用 `WebDAVService.deleteConfig()`（删除 `webdav_config.json`）；清除全部四个控制器（`_pathController` 重置为 `/MyDevice` 而非清空）；`setState` 清除 `_isConfigured`/`_autoSync`；显示 snackbar。
- **算法：** Await `WebDAVService.deleteConfig()`、清除 URL/用户名/密码控制器、把路径控制器重置为 `/MyDevice`、设 `_isConfigured = false` 和 `_autoSync = false`，然后仍挂载时显示 `settingsWebDAVConfigRemoved`。
- **用法：** `build` 中"断开"按钮的 `onPressed: _disconnect`（`lib/shared/views/webdav_config_page.dart`，第 683 行）。
- **备注：** 这不碰本地数据文件或 `.sync_base/` 快照——只移除 WebDAV 连接配置，因此稍后重新添加相同服务器以新鲜（不存在）基础快照恢复，而非从中途同步状态恢复。

### 同步状态 <a id="_syncstatustext"></a>

`MyAppsWebDavStatus` 读取 `AutoSyncService.instance.status`，优先展示冲突、尚未确认的上传和待同步修改，保留上次成功时间。自动同步开启且未暂停时还会显示下次重试的本机时间。

### `static String? _modifiedAtOf(dynamic record)` <a id="_modifiedatof"></a>
- **种类：** `_ConflictDialog` 的静态方法
- **来源：** `lib/shared/views/webdav_config_page.dart`（第 714 行）
- **用途：** 从具体类型（`Device`、`Network`、`DataSet`、`ServiceNode`……或 `NetworkDevice`）在此调用点未知的冲突记录尽力提取 `modifiedAt` 时间戳。
- **输入：** `record` — `conflict.localRecord` 或 `conflict.remoteRecord`，类型 `dynamic`。
- **返回：** `String?` — 记录 `modifiedAt` 转换为本地时间并字符串化，记录无该字段（或不是 `DateTime`）时 `null`。
- **副作用：** 无。
- **算法：** 把动态 `record.modifiedAt` 访问包进 `try`/`catch`；访问成功且值是 `DateTime` 时返回 `value.toLocal().toString()`；访问抛（无 `modifiedAt` getter 类型如 `NetworkDevice` 的 `NoSuchMethodError`）或值不是 `DateTime` 时落入返回 `null`。
- **用法：** `_ConflictDialog.build` 调用两次（`lib/shared/views/webdav_config_page.dart`，第 732-733 行），`conflict.localRecord` 一次、`conflict.remoteRecord` 一次。
- **备注：** 这是 [WebDAV 同步 — NetworkDevice 复合键合并](../../../sync.md#networkdevice-composite-key-merge) 文档化回退背后的机制：因为 `NetworkDevice` 无 `modifiedAt`，这为它返回 `null`，对话框回退 `l10n.syncConflictRecordId(conflict.id)`（复合键，如 `net-home:dev-1`）而非时间戳——每个其他记录类型显示真实 `modifiedAt`。

## 悬浮栏后面的底部内边距（自 1.7.1 起）

Expressive 底栏悬浮在页面之上（`ShellScaffold` 使用 `extendBody`），所以显式传了 `padding` 的滚动视图要经 `navBarAwarePadding(context, ...)`（见 [`adaptive_layout.md`](../utils/adaptive_layout.md)）传入，才能把最后的内容滚到栏的上方。此处涉及：表单 `ListView`（内边距 16），它也是设置详情窗格中的页面。在推入的路由上，额外的内缩只是系统的，因此那里没有变化。


当前接入 MyApps-AI v0.6.2，显式注入平台后端，使用共享来源路由器与统一设置骨架。WebDAV 入口在任何网络请求前要求设备本地提醒确认；具体见同步概念文档。
