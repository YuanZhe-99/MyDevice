# lib/features/datasets/services/dataset_storage.dart

启用 WebDAV v2 后，注册模块通过 SQLite 读写，关联修改共用修订号，只有实际变化的记录进入待发集合。原文件路径用于标识模块。

`DataSetStorage` 持久化 `dataset_data.json` 文件并拥有数据集需要的唯一横切逻辑：设备的 `storage` 列表被重排或移除条目、或其 RAID 阵列变化时，保持每个数据集位置 `storageIndices`（及其 `arrayIds`）有效。`remapDeviceStorageLinks` 的概念级走查（已对照此精确源码确认）见 [数据集 — remapDeviceStorageLinks()](../../../../features/datasets.md#remapdevicestoragelinks)，持久化 JSON 形态见 [数据格式 — DataSet / DataSetStorageLink](../../../../data-formats.md#dataset--datasetstoragelink-libfeaturesdatasetsmodelsdatasetdart)。像 `NetworkStorage` 一样，它经 `DeviceStorage.getAppDir()`（`../../../devices/services/device_storage.md`）解析文件位置，并在每次写入后通知 [`AutoSyncService`](../../../shared/services/auto_sync_service.md)。

## 声明

| 声明 | 种类 | Tier | 用途 |
|---|---|---|---|
| [`_getFile`](#getfile) | 静态方法（私有） | A | 解析应用目录内 `dataset_data.json` 文件。 |
| [`_serialised`](#serialised) | 静态方法（私有） | A | 在 `dataset_data.json` 更早的写入之后运行读-改-写（按路径的写队列）。 |
| [`_write`](#write) | 静态方法（私有） | A | 原子地写 `dataset_data.json` 并通知自动同步（不入队的原语）。 |
| [`load`](#load) | 静态方法 | A | 加载持久化 `DataSetData`（数据集列表）。 |
| [`save`](#save) | 静态方法 | A | 持久化 `DataSetData` 并通知自动同步服务。 |
| [`addOrUpdate`](#addorupdate) | 静态方法 | A | 按 id 插入或替换数据集。 |
| [`delete`](#delete) | 静态方法 | A | 按 id 删除数据集。 |
| [`remapDeviceStorageLinks`](#remapdevicestoragelinks) | 静态方法 | A | 设备存储或阵列变化后重映射（或丢弃）数据集槽索引和阵列 id。 |
| [`_sameIds`](#sameids) | 静态方法（私有） | A | 逐元素比较两个阵列 id 列表是否相等。 |
| [`_sameIndices`](#sameindices) | 静态方法（私有） | A | 逐元素比较两个存储索引列表是否相等。 |

行数（10）与 `grep -c 'Purpose:' dataset_storage.dart`（10）精确匹配。

自 1.6.2 起每次写入都是**原子且串行的**：`save` 和每个读-改-写变更方法都在按文件路径的写队列（`DeviceStorage.serializeWrite`，每个路径一个 `AtomicWriteQueue`）中运行，重新读取文件，并以私有的 `_write` 结束，后者经临时文件加重命名替换文件（`DeviceStorage.atomicWrite`）——因此两个重叠的编辑不会丢失彼此的更改，崩溃也不会留下被截断的文件。已在队列中运行的代码必须调用 `_write`，绝不能调用公开的 `save`，否则会等待自己而死锁。容器的每次重建还会带过文件的未知顶层字段（`extraJson`），使旧版本不会丢弃新版本的数据。

## 文档

### `static Future<File> _getFile()` <a id="getfile"></a>
- **种类：** 私有静态方法。
- **来源：** `lib/features/datasets/services/dataset_storage.dart`（第 27 行）。
- **用途：** 解析当前应用目录内 `dataset_data.json` 文件。
- **输入：** 无。
- **返回：** `Future<File>`。
- **副作用：** 除 `DeviceStorage.getAppDir()` 的目录创建副作用外无。
- **算法：** 在 `DeviceStorage.getAppDir()` 上 `File('${appDir.path}/$_dataFileName')`，`_dataFileName` 是 [`data_modules.dart`](../../../app/data_modules.md#constants) 中 `dataSetDataFileName`（`'dataset_data.json'`）的别名。
- **用法：** 被 [`load`](#load) 和 [`save`](#save) 调用。
- **备注：** 与 `NetworkStorage._getFile`（`../../network/services/network_storage.md`）相同模式——委托 `DeviceStorage.getAppDir()` 使 `dataset_data.json` 即使设置自定义存储路径后也与应用其他数据文件同处。

### `static Future<void> _serialised(Future<void> Function() operation)` <a id="serialised"></a>
- **种类：** 私有静态方法。**起始版本：** 1.6.2。
- **用途：** 在 `dataset_data.json` 之前所有写入完成后运行 `operation`。
- **输入：** `operation`。**返回：** `Future<void>`。
- **副作用：** 解析文件路径，然后追加到该路径的写队列。
- **算法：** `DeviceStorage.serializeWrite(file.path, operation)`。
- **用法：** `save` 和本类的每个变更方法。
- **备注：** 队列按文件路径而非全局设键，因此互不相干的文件从不互相等待，遗留在写入中途的队列也不会卡住另一个存储文件夹。

### `static Future<void> _write(DataSetData data)` <a id="write"></a>
- **种类：** 私有静态方法。**起始版本：** 1.6.2。
- **用途：** 原子地写 `dataset_data.json` 并通知自动同步。
- **输入：** `data`。**返回：** `Future<void>`。
- **副作用：** 临时文件加重命名写入；`AutoSyncService.instance.notifySaved()`。
- **算法：** 用两空格缩进美化打印 `data.toJson()`，经 `DeviceStorage.atomicWrite` 写入，然后通知。
- **用法：** 本类的入队操作，以及经队列的 `save`。
- **备注：** 绝不要从这里或它调用的东西入队；见上面的死锁规则。

### `static Future<DataSetData> load()` <a id="load"></a>
- **种类：** 静态方法。
- **来源：** `lib/features/datasets/services/dataset_storage.dart`（第 37 行）。
- **用途：** 从 `dataset_data.json` 加载持久化数据集列表。
- **输入：** 无。
- **返回：** `Future<DataSetData>` — 文件缺席或为空时 `const DataSetData()`（空）。
- **副作用：** 读取 `dataset_data.json`。
- **算法：** 存在性/空内容检查，然后 `DataSetData.fromJson(jsonDecode(...))`（见 [`dataset.md`](../models/dataset.md#datasetdata-fromjson)）。
- **用法：**
  ```dart
  final dsData = await DataSetStorage.load();
  ```
  （来自 [`dataset_list_page.md`](../views/dataset_list_page.md) 的 `_load`）
- **备注：** 无。

### `static Future<void> save(DataSetData data)` <a id="save"></a>
- **种类：** 静态方法。
- **来源：** `lib/features/datasets/services/dataset_storage.dart`（第 53 行）。
- **用途：** 把完整数据集列表持久化到 `dataset_data.json` 并通知自动同步服务本地数据已变。
- **输入：** `data`。
- **返回：** `Future<void>`。
- **副作用：** 原子地替换 `dataset_data.json`（美化打印、临时文件加重命名、排在更早的写入之后）；调用 `AutoSyncService.instance.notifySaved()`（见 [`auto_sync_service.md`](../../../shared/services/auto_sync_service.md)）。
- **算法：** 把 [`_write`](#write)（JSON 编码 `data.toJson()`、原子写入、然后通知自动同步）入队到按路径的写队列。
- **用法：**
  ```dart
  await save(DataSetData(datasets: updated, extraJson: data.extraJson));
  ```
  （来自下面 [`remapDeviceStorageLinks`](#remapdevicestoragelinks)，重写受影响链接后）
- **备注：** 数据集数据的每次写入都应经此方法（直接或经 [`addOrUpdate`](#addorupdate)/[`delete`](#delete)/[`remapDeviceStorageLinks`](#remapdevicestoragelinks)），使 `AutoSyncService` 总是被通知。

### `static Future<void> addOrUpdate(DataSet dataset)` <a id="addorupdate"></a>
- **种类：** 静态方法。
- **来源：** `lib/features/datasets/services/dataset_storage.dart`（第 72 行）。
- **用途：** 插入新数据集或按 `id` 替换既有数据集。
- **输入：** `dataset`。
- **返回：** `Future<void>`。
- **副作用：** 经写队列（[`_serialised`](#serialised) → [`_write`](#write)）重写 `dataset_data.json`。
- **算法：** 加载当前列表；找相同 `id` 的既有数据集索引，找到则替换否则追加；保存。
- **用法：**
  ```dart
  await DataSetStorage.addOrUpdate(ds);
  ```
  （来自 [`dataset_edit_page.md`](../views/dataset_edit_page.md) 的 `_save`）
- **备注：** 无。

### `static Future<void> delete(String id)` <a id="delete"></a>
- **种类：** 静态方法。
- **来源：** `lib/features/datasets/services/dataset_storage.dart`（第 89 行）。
- **用途：** 按 id 删除数据集。
- **输入：** `id`。
- **返回：** `Future<void>`。
- **副作用：** 经写队列（[`_serialised`](#serialised) → [`_write`](#write)）重写 `dataset_data.json`。
- **算法：** 把数据集从加载列表过滤；保存。
- **用法：**
  ```dart
  await DataSetStorage.delete(ds.id);
  ```
  （来自 [`dataset_list_page.md`](../views/dataset_list_page.md) 的 `_deleteDataSet`）
- **备注：** 与 `DeviceStorage.deleteDevice` 不同，这不清理任何反向引用——数据集无依赖者，删除它无需级联（对比 [设备 — 退役/出售/删除的级联规则](../../../../features/devices.md#cascade-rules-on-retiresell-delete)，那里删除*设备*确实清理其数据集存储链接，反方向）。

### `static Future<void> remapDeviceStorageLinks({required String deviceId, required int oldSlotCount, required Map<int, int> indexMap, Set<String>? keptArrayIds, Map<int, String> arrayOfSlot = const {}})` <a id="remapdevicestoragelinks"></a>
- **种类：** 静态方法。
- **来源：** `lib/features/datasets/services/dataset_storage.dart`（第 110 行）。
- **用途：** 设备存储列表或 RAID 阵列变化后，为一台设备重映射每个数据集的 `storageIndices`（以及自 1.8.2 起的 `arrayIds`），使链接继续指向正确的物理槽或阵列而非静默漂移。
- **输入：** `deviceId` — 哪台设备存储变了；`oldSlotCount` — 编辑前有多少槽；`indexMap` — 把每个**旧**槽索引（`0..oldSlotCount-1`）映射到其**新**索引；映射缺席的旧索引意为该槽被移除无替代；`keptArrayIds` — 非 null 时为编辑后该设备的阵列 id（指向其他阵列的链接被丢弃）；`arrayOfSlot` — **新**槽索引 → 该槽现在所属阵列的 id。
- **返回：** `Future<void>`。
- **副作用：** 经写队列（[`_serialised`](#serialised) → [`_write`](#write)）重写 `dataset_data.json`——但只在至少一个数据集实际变化时；给触碰的每个数据集 bump `modifiedAt`（经 [`copyWith`](../models/dataset.md#copywith)）。
- **算法：** 1. 若 `indexMap` 对每个索引 `0..oldSlotCount-1` 都是恒等映射、`keptArrayIds` 为 null 且 `arrayOfSlot` 为空，则不做任何加载或保存地立即返回（空操作快速路径）。2. 否则加载所有数据集。3. 对每个数据集、每个 `DataSetStorageLink`：其 `deviceId` 不匹配则保持不变。否则从链接的 `arrayIds`（给出 `keptArrayIds` 时按其过滤）开始构建 `newArrays`，然后在 `indexMap` 中查找链接的每个 `storageIndices`——无映射的索引丢弃；新槽位于 `arrayOfSlot` 中的已映射索引移到该阵列（只加入 `newArrays` 一次）；其他已映射索引以新位置保留在 `newIndices` 中。4. `newIndices` 与原始 `storageIndices` 不同（按长度或内容，经 [`_sameIndices`](#sameindices)）或 `newArrays` 与 `arrayIds` 不同（经 [`_sameIds`](#sameids)）时标记此数据集已变。5. 既无槽也无阵列的链接被完全从数据集 `storageLinks` 丢弃。6. 至少一个链接变化的任何数据集经 `copyWith(storageLinks: links)` 替换（这也 bump `modifiedAt`）；未受影响数据集原样通过。7. 无数据集变化时保存前返回；否则保存更新数据集列表。
- **用法：** 设备编辑器保存处理器每次保存时调用，带用户在编辑/重排/移除存储行时跟踪的旧→新槽索引映射、保留的阵列 id 以及所编辑阵列的槽 → 阵列成员关系——此函数调用方必须维持的调用点契约见 [数据集 — 设备编辑器集成](../../../../features/datasets.md#device-editor-integration)。
- **备注：** 这是 `AGENTS.md` 点名的"重排/移除设备存储槽必须保持数据集链接同步"规则的唯一实现（见 [数据集 — 存储槽索引链接](../../../../features/datasets.md#storage-slot-index-linking)）——任何让用户重排或移除存储槽的*新*代码路径也必须带结果索引映射调用此函数，否则数据集链接会静默指向错误（或不复存在）槽。阵列链接按 id 记录，因此在槽变化后依然有效；指向成为阵列成员的槽的链接会移到该阵列，因为阵列的数据算一份副本。编辑器总是传入 `keptArrayIds`，因此从那里调用时步骤 1 的快速路径不再短路；加载后比较在没有链接变化时仍不保存任何东西。

### `static bool _sameIds(List<String> a, List<String> b)` <a id="sameids"></a>
- **种类：** 私有静态方法。**起始版本：** 1.8.2。
- **来源：** `lib/features/datasets/services/dataset_storage.dart`（第 185 行）。
- **用途：** 逐元素比较两个阵列 id 列表是否相等。
- **输入：** `a`、`b`。
- **返回：** `bool`——长度不匹配时为 `false`；否则只有每个位置都匹配时为 `true`。
- **副作用：** 无。
- **算法：** 长度检查，然后用 `for` 循环比较 `a[i]` 与 `b[i]`。
- **用法：** 只被 [`remapDeviceStorageLinks`](#remapdevicestoragelinks) 调用，用于判断链接的 `arrayIds` 是否变化。
- **备注：** 与 [`_sameIndices`](#sameindices) 一样对顺序敏感。

### `static bool _sameIndices(List<int> a, List<int> b)` <a id="sameindices"></a>
- **种类：** 私有静态方法。
- **来源：** `lib/features/datasets/services/dataset_storage.dart`（第 198 行）。
- **用途：** 逐元素比较两个存储索引列表是否相等。
- **输入：** `a`、`b`。
- **返回：** `bool` — 长度不匹配立即 `false`；否则只在每个位置都匹配时 `true`。
- **副作用：** 无。
- **算法：** 长度检查，然后比较 `a[i]` 与 `b[i]` 的 `for` 循环，第一个不匹配返回 `false`。
- **用法：** 只被 [`remapDeviceStorageLinks`](#remapdevicestoragelinks) 调用，决定链接 `storageIndices` 是否实际变化（而非只长度变化，调用方单独检查）。
- **备注：** 顺序敏感——`[0, 1]` 和 `[1, 0]` 被认为不同，这重要，因为 `remapDeviceStorageLinks` 保留幸存索引的原始顺序而非重新排序。
