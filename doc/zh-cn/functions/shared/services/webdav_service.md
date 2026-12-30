# lib/shared/services/webdav_service.dart

只有已绑定且未暂停的资料库可以自动同步。设置完成前，保存的账号可用于连接检查和手动设置。若有未完成的上传或冲突，可在原目标手动处理。

`SyncResult` 继承 `AutoSyncResult`。手动与自动同步均向调度器传递重试延迟、错误类别、结果不明的
写入标记和警告，并保留带类型的冲突信息。

**共享引擎的门面。** WebDAV 传输、上传锁生命周期、合并管线、`.sync_base` 快照和引用图像同步移到 `myapps_data` 包（`lib/src/webdav/sync_engine.dart` 等）。本文件保留每个公共名称和签名，因此调用点、冲突对话框和既有测试不变。

四个数据文件在 [`app/data_modules.md`](../../app/data_modules.md) 描述一次；硬编码 `_dataFileNames` 列表已消失。

## 声明

| 声明 | 种类 | Tier | 用途 |
|---|---|---|---|
| [`SyncResult`](#syncresult) | 类 | A | 成功标志、错误文本、挂起冲突、非致命警告。 |
| [`PendingSync`](#pendingsync) | 类 | A | 逐模块未解决冲突加要终定的引擎状态。 |
| [`WebDAVService.progress`](#progress) | 静态 getter | A | 进度条的活 `ValueNotifier<SyncProgress>`。 |
| [`consumeLocalDataChanged()`](#consumelocaldatachanged) | 静态方法 | A | 读取并清除"同步写了本地数据"信号。 |
| [`loadConfig()`](#loadconfig) | 静态方法 | A | 读取 `webdav_config.json`。 |
| [`saveConfig(config)`](#saveconfig) | 静态方法 | A | 原子写 `webdav_config.json`。 |
| [`deleteConfig()`](#deleteconfig) | 静态方法 | A | 移除 `webdav_config.json`。 |
| [`testConnection(config)`](#testconnection) | 静态方法 | A | 一次 PROPFIND；207 或 404 意为可达。 |
| [`sync(config, {autoResolve})`](#sync) | 静态方法 | A | 远程 `.lock` 下完整双向同步。 |
| [`finalizePendingSync(...)`](#finalizependingsync) | 静态方法 | A | 上传用户的冲突解决。 |
| [`forceUpload(config)`](#forceupload) | 静态方法 | A | 兼容方法直接返回失败，不访问网络或文件。 |
| [`forceDownload(config)`](#forcedownload) | 静态方法 | A | 兼容方法直接返回失败，不访问网络或文件。 |

从包以原名重新导出：`WebDAVConfig`、`WebDAVUploadLock`、`RemoteFile`、`RemoteFileStatus`。

## 文档

### `class SyncResult` <a id="syncresult"></a>
- **字段：** `success`、`error`、`pending`、`warnings`（非致命图像传输失败）。
- **getter：** `hasConflicts`。

### `class PendingSync` <a id="pendingsync"></a>
- **字段：** `deviceMerge`、`networkMerge`、`dataSetMerge`、`serviceMerge`（应用类型化合并结果），加 `enginePending`（`finalizePendingSync` 使用的不透明引擎状态）。
- **getter：** `allConflicts` — 展平设备、网络、数据集和两个服务容器。
- **备注：** 引擎把每个类型化合并结果作为不透明 `state` 携带，这正是冲突对话框仍收到真实模型对象的原因。

### `progress` <a id="progress"></a>
- **种类：** 静态 getter → `ValueNotifier<SyncProgress>`。

### `consumeLocalDataChanged()` <a id="consumelocaldatachanged"></a>
- **返回：** `bool` — 自上次调用以来同步是否写了本地数据或下载了图像。
- **副作用：** 重置标志。

### `loadConfig()` <a id="loadconfig"></a>
- **返回：** `Future<WebDAVConfig?>`；缺席、格式错误或不可读时 null。
- **备注：** 缺失或 null `remotePath` 仍默认 `/MyDevice`。

### `saveConfig(config)` <a id="saveconfig"></a>
- **副作用：** `webdav_config.json` 原子写，紧凑 JSON。凭据保持明文。

### `deleteConfig()` <a id="deleteconfig"></a>
- **副作用：** 存在时删除配置；基础快照和客户端 ID 保持原样。

### `testConnection(config)` <a id="testconnection"></a>
- **返回：** `Future<bool>` — HTTP 207 或 404 为 true。

### `sync(config, {autoResolve = false})` <a id="sync"></a>

`ReplicaWorkspace.synchronize` 核对目标，保留待发变更和冲突。只有存在未完成的操作时，才允许手动恢复文件同步。

### `finalizePendingSync(config, pending, resolutions)` <a id="finalizependingsync"></a>
- **输入：** 跨每个模块、记录 ID 到所选记录的单个扁平 `Map<String, dynamic>`。
- **返回：** `Future<bool>` — 任何模块失败时 false。
- **备注：** 每个模块的 `buildResolved` 按运行时类型挑出它识别的记录，这正是单个扁平映射服务不同记录类型模块的方式。上传前重新下载远程文件，像这里一直做的那样。

### `forceUpload(config)` <a id="forceupload"></a>

兼容方法直接返回失败，不访问网络或文件。

### `forceDownload(config)` <a id="forcedownload"></a>

兼容方法直接返回失败，不访问网络或文件。

## 引擎文档在哪里

`packages/myapps_data/doc/en-us/functions/src/webdav/` — `sync_engine.md`、`webdav_client.md`、`webdav_config.md`、`upload_lock.md`。


当前接入 MyApps-AI v0.6.2，显式注入平台后端，使用共享来源路由器与统一设置骨架。WebDAV 入口在任何网络请求前要求设备本地提醒确认；具体见同步概念文档。
