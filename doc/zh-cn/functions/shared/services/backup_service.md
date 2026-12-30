# lib/shared/services/backup_service.dart

启用 WebDAV v2 后，备份引擎读取一致的 SQLite 快照或增量修订历史，并在恢复前保护现状。

**共享引擎的门面。** 捆绑创建、内容寻址 blob 存储、引用计数 GC、保留和 v1/v2 恢复移到 `myapps_data` 包（`lib/src/backup/backup_engine.dart`）。本文件保留每个公共名称和签名，因此 `test/backup_service_test.dart` 不加修改运行。

默认保留 v2 备份包和按内容寻址的图片，兼容 v1 内联图片。启用增量备份后，新恢复点使用 `backups/timeline-v3/`，未变化的数据复用上一恢复点。详情见[备份与恢复](../../../backup-restore.md)。

**MyDevice 特有：** 引擎以 `syntheticImagesModule: true` 构建。这正是让 `images` 作为可选伪模块出现在恢复 UI、并把图像恢复门控于用户选中它的东西。

## 声明

| 声明 | 种类 | Tier | 用途 |
|---|---|---|---|
| [`appDirProvider`](#appdirprovider) | 静态字段 | A | 重定向所有备份 IO 的测试缝。 |
| [`modules`](#modules) | 静态字段 | A | 文件名到备份模块键，从注册表派生。 |
| [`autoBackupEnabled`](#settings) | 静态 getter/setter | A | 每日自动备份是否运行。 |
| `incremental` | 静态 getter/setter | A | 选择是否为新手动及每日备份创建增量恢复点。 |
| [`retentionDays`](#settings) | 静态 getter/setter | A | 备份保留天数；0 永久保留。 |
| [`loadSettings()`](#settings) | 静态方法 | A | 从 `storage_config.json` 读取备份设置。 |
| [`saveSettings()`](#settings) | 静态方法 | A | 保存备份设置。 |
| [`createBackup()`](#createbackup) | 静态方法 | A | 按设置创建全量备份或增量恢复点。 |
| [`runAutoBackupIfNeeded()`](#runautobackupifneeded) | 静态方法 | A | 到期时执行每日一次备份。 |
| [`listBackups()`](#listbackups) | 静态方法 | A | 按时间倒序列出两种格式并标记损坏项。 |
| [`getBackupModules(file)`](#getbackupmodules) | 静态方法 | A | 捆绑包含的模块 id。 |
| [`restoreBackup(file, {moduleKeys})`](#restorebackup) | 静态方法 | A | 先验证再恢复捆绑。 |
| [`deleteBackup(file)`](#deletebackup) | 静态方法 | A | 按格式删除备份，保留其他恢复点仍需的数据。 |

重新导出 `BackupInfo{file, date, sizeBytes, corrupt, changedRecords, beforeRestore}` 和 `RestoreResult{ok, wroteAnything, missingImages}`。

## 文档

### `appDirProvider` <a id="appdirprovider"></a>
- **种类：** 静态字段，`@visibleForTesting`
- **备注：** 作为撕下引用传给存储适配器并在**每次**调用时读取，因此在用例间换掉提供者的测试对已构建引擎仍生效。

### `modules` <a id="modules"></a>
- **用途：** 为全部注册模块把数据文件名映射到备份模块键。
- **备注：** 从模块注册表派生而非第二个硬编码映射。

### 设置：`autoBackupEnabled`、`retentionDays`、`loadSettings()`、`saveSettings()` <a id="settings"></a>
`storage_config.json` 保存 `autoBackupEnabled`、`backupRetentionDays` 和可选的 `incrementalBackupEnabled`，其他键保持不变。

### `createBackup()` <a id="createbackup"></a>
返回完整备份包或增量清单的 `Future<File?>`。创建失败时返回 `null`，图片按内容去重。

### `runAutoBackupIfNeeded()` <a id="runautobackupifneeded"></a>
由 `AutoSyncService` 触发，启用后检查当天可用的全量和增量条目。并发调用会跳过，失败后可在下次触发时重试。

### `listBackups()` <a id="listbackups"></a>
- **备注：** 4 MiB 或以下的捆绑被解析以计算有效性和引用 blob 大小；更大的只按文件大小列出。不可解析捆绑被标记 `corrupt`，绝不隐藏。

### `getBackupModules(file)` <a id="getbackupmodules"></a>
- **返回：** 按注册表顺序的模块 id，捆绑带任一图像格式时**加合成 `images` 模块**。不可解析捆绑为空。

### `restoreBackup(file, {moduleKeys})` <a id="restorebackup"></a>
- **备注：** 每个所选负载在首次写入前都经注册表解析器验证。只在选中 `images` 模块时恢复图像。WebDAV 自动同步在首次写入前被禁用，只在恢复未写任何东西地失败时重新启用。

### `deleteBackup(file)` <a id="deletebackup"></a>
- **备注：** 10 分钟宽限窗口内更年轻的 blob 绝不收集。不可解析捆绑中止整个 GC 遍而非冒险删除它可能引用的 blob。

## 引擎文档在哪里

`packages/myapps_data/doc/en-us/functions/src/backup/backup_engine.md`。
