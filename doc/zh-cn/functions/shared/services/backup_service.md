# lib/shared/services/backup_service.dart

`BackupService` 通过 `BackupEngine` 创建手动和每日备份。注册文件和 SQLite 修订共用一份[备份历史](../../../backup-restore.md)，已有备份包仍可还原。

**MyDevice 特有：** 引擎以 `syntheticImagesModule: true` 构建。这正是让 `images` 作为可选伪模块出现在恢复 UI、并把图像恢复门控于用户选中它的东西。

## 声明

| 声明 | 种类 | Tier | 用途 |
|---|---|---|---|
| [`appDirProvider`](#appdirprovider) | 静态字段 | A | 重定向所有备份 IO 的测试缝。 |
| [`modules`](#modules) | 静态字段 | A | 文件名到备份模块键，从注册表派生。 |
| [`autoBackupEnabled`](#settings) | 静态 getter/setter | A | 每日自动备份是否运行。 |
| [`retentionDays`](#settings) | 静态 getter/setter | A | 备份保留天数；0 永久保留。 |
| [`loadSettings()`](#settings) | 静态方法 | A | 从 `storage_config.json` 读取备份设置。 |
| [`saveSettings()`](#settings) | 静态方法 | A | 保存备份设置。 |
| [`createBackup()`](#createbackup) | 静态方法 | A | 创建或复用恢复点。 |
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

只保存 `autoBackupEnabled` 和 `backupRetentionDays`，忽略废弃的格式键，保存时移除。

### `createBackup()` <a id="createbackup"></a>

返回 `Future<File?>`，成功时为清单文件，失败时为 `null`。

### `runAutoBackupIfNeeded()` <a id="runautobackupifneeded"></a>

当天已有可用的时间线恢复点时跳过备份，保存失败可在下次触发时重试。

### `listBackups()` <a id="listbackups"></a>
- **备注：** 4 MiB 或以下的捆绑被解析以计算有效性和引用 blob 大小；更大的只按文件大小列出。不可解析捆绑被标记 `corrupt`，绝不隐藏。

### `getBackupModules(file)` <a id="getbackupmodules"></a>
- **返回：** 按注册表顺序的模块 id，捆绑带任一图像格式时**加合成 `images` 模块**。不可解析捆绑为空。

### `restoreBackup(file, {moduleKeys})` <a id="restorebackup"></a>
- **备注：** 每个所选负载在首次写入前都经注册表解析器验证。只在选中 `images` 模块时恢复图像。WebDAV 自动同步在首次写入前被禁用，只在恢复未写任何东西地失败时重新启用。

### `deleteBackup(file)` <a id="deletebackup"></a>

手动删除和到期清理都会将后继仍需的数据合并到下一保留点，验证替代清单后才移除原文件。

## 引擎文档在哪里

`packages/myapps_data/doc/en-us/functions/src/backup/backup_engine.md`。
