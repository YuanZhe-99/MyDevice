# 备份、恢复与导出

P3 公共资料实现与适配见 [shared-ui.md](shared-ui.md)，格式和模块顺序保持不变。

## 硬件与网络扩展（1.9.0）

列表和网络分配配置/CSV 元数据通过已有 JSON 模块参与备份恢复及 ZIP 导入导出。
Markdown 包含全部 GPU/屏幕、类型/角色、刷新率和备注；EasyTier 原文仅保存在 JSON。

本页覆盖 `lib/shared/services/backup_service.dart`（本地备份/恢复）和 `lib/shared/services/import_export_service.dart`（ZIP 和 Markdown 导出/导入）。用于验证恢复数据的模型 `fromJson` 解析器见 [数据格式](data-formats.md)，恢复为何与自动同步交互见 [WebDAV 同步](sync.md)。

## 备份历史

点**创建备份**即可保存一个恢复点，每日自动备份遵循相同规则。首次保存全部注册记录和引用的图片，以后只记录变更并复用相同的图片。数据未变时复用最近的恢复点。无需先设置 WebDAV，备份仅保存在本机。迁移备份时，请保留整个 `backups/` 目录。

历史记录按日期分组。点时间旁的菜单可还原或删除备份。在 A → B → C 中删除 A，B 仍需的数据会并入 B。若删除 B，则保留 A，C 保存相对 A 的变化。其他时间点的时间、记录和图片都保持不变。到期清理遵循相同规则。若校验失败，请核对可用空间、记录和引用的图片后重试。

使用文件存储时，备份会比较各注册模块。[设置 WebDAV](sync.md) 后，备份直接读取 SQLite 的已提交修订。还原时先校验依赖并保护现有数据，再写入所选内容。请核对结果后到 WebDAV 设置中允许同步，自动同步仍需单独开启。

还原时可单独选择图片模块。

## 从已有备份包还原

已有的 JSON 备份包和图片仍可在同一列表中还原。新备份只写入时间线。

每个 `backups/backup_*.json` 捆绑（`_backupFormat: 2`）存储：

- 每个存在数据模块文件的原始 JSON 字符串内容（`device_data.json`、`network_data.json`、`dataset_data.json`、`service_data.json`，自 1.7.0 起还有 `profile.json`——见[持久化数据清单](data-formats.md#persisted-data-inventory)）。1.6.2 及更早的捆绑没有 `profile.json`，恢复时从不触及它；恢复对话框把该模块标为“个人资料”（`backupModuleProfile`）。
- 从 `images/<filename>` 到存储在 `backups/blobs/` 下的内容寻址 blob 名 `<sha256><ext>` 的 `_imageRefs` 映射。

```dart
static const modules = <String, String>{
  'device_data.json': 'devices',
  'network_data.json': 'networks',
  'dataset_data.json': 'datasets',
  'service_data.json': 'services',
};
```

### 去重

已有备份包按摘要共享图片。时间线单独保存被引用的图片。

### 垃圾收集 <a id="garbage-collection"></a>

`_collectUnreferencedBlobs()` 在每次创建/删除/保留遍后运行：

- 它遍历每个剩余 `backup_*.json`，**任何**捆绑解析失败时整个 GC 遍**中止**——引用集合未知，因此不确定下不删除任何东西。
- blob 只在**没有剩余备份引用它**时被物理删除。
- blob 比 **10 分钟宽限窗口**更年轻则绝不删除（源码确认：`_blobGcGrace = Duration(minutes: 10)`），保护与 GC 遍并发写入的备份。

### 遗留 v1 恢复

带内联 base64 `_images`（裸基名，无 `images/` 前缀）的捆绑仍可恢复：`restoreBackup()` 先检查 `_imageRefs`，存在时改回退用 `base64Decode()` 解码 `_images` 条目。

## 保留 <a id="retention"></a>

`BackupService.retentionDays`（0 = 永久保留）经 `storage_config.json`（`autoBackupEnabled`、`backupRetentionDays`）加载/保存。`_cleanOldBackups()` 在 `retentionDays > 0` 时删除任何早于 `DateTime.now().subtract(Duration(days: retentionDays))` 的备份。

## 原子写与损坏捆绑处理 <a id="atomic-writes-and-corrupt-bundle-handling"></a>

捆绑 JSON 和每个 blob/图像文件都经 tmp-然后-重命名（`_atomicWriteString` / `_atomicWriteBytes`）写入，因此写中崩溃不能留下最终路径的截断文件。

`listBackups()` 解析 4 MiB 探测大小（`_probeMaxBytes = 4 * 1024 * 1024`）或以下的任何捆绑检测损坏；更大遗留内联图像捆绑只按文件大小列出，无损坏检查。解析失败的捆绑被标记 `corrupt: true`——备份历史以禁用恢复显示它，（重要的是）它**不算**"今天已备份"，因此同一天更早被中断的自动备份被下次 `runAutoBackupIfNeeded()` 调用重试。`runAutoBackupIfNeeded()` 有重入守卫（`_autoBackupRunning`）；其触发器是应用启动、应用恢复和 15 分钟自动同步周期计时器（最后一个专门覆盖跨午夜持续运行的桌面实例）。

## 恢复验证

`restoreBackup()` 在**写任何东西前**用其模型解析器验证**每个所选模块的 JSON 负载**：

```dart
static void _validateModuleJson(String fileName, String content) {
  final json = jsonDecode(content) as Map<String, dynamic>;
  switch (fileName) {
    case 'device_data.json': DeviceData.fromJson(json);
    case 'network_data.json': NetworkData.fromJson(json);
    case 'dataset_data.json': DataSetData.fromJson(json);
    case 'service_data.json': ServiceData.fromJson(json);
    default: throw FormatException('unsupported data file: $fileName');
  }
}
```

任何所选模块解析失败时，整个恢复在任何文件写入前抛。只有每个所选负载都验证后函数才迭代并原子写每个文件。

图像名由 `_safeImageBasename()` 净化：它接受裸基名（遗留）和 `images/<name>` 键（v2），并拒绝剥离 `images/` 前缀后含 `/`、`..` 或绝对路径的任何东西——因此精心构造的捆绑不能写到 `images/` 目录外。

## 图像模块门控

捆绑含 `_images`（遗留）或 `_imageRefs`（v2）时 `getBackupModules()` 报告**合成 `images` 模块**。这让恢复 UI 在设备/网络/数据集/服务旁提供"图像"作为自己的可选复选框。只在 `moduleKeys` 含 `images` 模块（或 `moduleKeys` 为 `null`，意为"恢复一切"）时恢复图像。

## 恢复结果与自动同步禁用安全规则 <a id="restore-result-and-the-auto-sync-disable-safety-rule"></a>

`restoreBackup()` 返回 `RestoreResult`：

```dart
class RestoreResult {
  final bool ok;
  final bool wroteAnything;
  final int missingImages;
}
```

- `wroteAnything` 只在恢复*在写任何数据或图像文件前*失败时为 `false`——调用方用此知道本地数据保证未碰。
- `missingImages` 统计 v2 `_imageRefs` 条目中 blob 文件缺席于 blob 存储的（如未带其 `backups/blobs/` 目录复制的捆绑）——调用方把它浮出为本地化 `backupRestoreMissingImages` 警告而非静默丢弃那些图像。

**安全规则：** WebDAV 自动同步启用时，恢复备份**在首个文件写入前于 `webdav_config.json` 中禁用自动同步**（UI 侧无 `mounted` 门），使恢复中途崩溃或页面释放绝不能让恢复的旧数据保持自动同步开启。只在恢复以 `wroteAnything == false` 失败时重新启用自动同步——即只在本地数据保证未碰时。不先禁用自动同步，下次同步会把恢复的旧数据当作新鲜本地编辑/删除并传播给远程和每个其他同步设备。

成功恢复后：

1. 备份页经 `AutoSyncService.notifyLocalDataChangedNow()` 重载打开页面。
2. 任何 v2 图像 blob 缺失时警告（`backupRestoreMissingImages`）。
3. 核对数据后，在 WebDAV 设置中允许同步。

## ZIP 导出/导入 <a id="zip-exportimport"></a>

`import_export_service.dart` 把数据 JSON 文件（自 1.7.0 起包括 `profile.json`）加 `images/` 下每个文件导出进 ZIP 存档，导入则反之。导入时每个存档条目名被规范化且必须是已知数据文件名之一或匹配 `images/<扁平名>`（源码确认：`normalizedName.startsWith('images/') && normalizedName.split('/').length == 2`，即 `images/` 后恰好一个路径段）——任何其他、或含 `..` 的任何名字被拒绝。解析输出路径写入前也用 `path.isWithin(appDir, outFile)` 双重检查。

**文档化 v1.2.2 修复：** 此检查的早期版本只测试 `normalizedName.startsWith('images/')`——它对 `images/` 下*任何*嵌套路径（如某些规范化后的 `images/../../evil.txt`，或简单 `images/sub/dir/file`）都为 `true`，因此总是通过并放行允许列表本应拒绝的嵌套条目。当前检查额外要求 `images/` 前缀后恰好一个路径段（`split('/').length == 2`），封住那个缺口。这是 `AGENTS.md` "ZIP import must keep path traversal protection" 规则引用的路径遍历保护。

**不在捆绑或 ZIP 导出中：** `ai_insights.json`（端侧 AI 洞察缓存，v1.6.0）。捆绑和导出只遍历模块注册表，而它没有登记，因此恢复从不带回已生成的洞察；卡片会根据恢复后的数据重新生成。见[端侧 AI](on-device-ai.md)。

## Markdown 导出 <a id="markdown-export"></a>

`import_export_service.dart` 也产生覆盖设备、网络、数据集和服务的 LLM 友好 Markdown 导出——含服务端点、路由、跳、Docker Compose 备注和分组公共目标（`extraJson.publicTargets`，见 [服务与拓扑](features/services-topology.md)）。设备导出相关时含生命周期和财务信息（`v0.4.1` 随设备生命周期/财务添加；服务数据 `v0.5.6` 添加）。

## `image_service.dart`

处理文件挑选、URL 下载、`images/` 下 UUID 文件名、相对路径解析和删除——`Device.imagePath` 和同步/备份图像逻辑构建于其上的原语。自 1.6.1 起它还存储图片编辑器的输出（`saveImageBytes`，总是新的 `images/<uuid>.png`），并解码照片以供编辑（`loadEditableImage`）。因此编辑过的照片是一个普通的新图像文件；被它替换的文件不再被引用，备份和导出也就不再携带它。
