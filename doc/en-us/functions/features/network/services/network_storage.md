# lib/features/network/services/network_storage.dart

With WebDAV v2 enabled, registered module reads and saves use SQLite. Related changes share a revision, and only changed records enter the pending set. The original file path identifies the module.

`NetworkStorage` persists the `network_data.json` file (both `Network` definitions and
`NetworkDevice` assignments) alongside the app's other feature storages. It resolves its file
location through `DeviceStorage.getAppDir()` (`../../../devices/services/device_storage.md`), the
app's single source of truth for the data directory, and notifies
[`AutoSyncService`](../../../shared/services/auto_sync_service.md) after every write so a
background sync picks up the change. See [Networks](../../../../features/networks.md) for the
model shapes this file reads/writes, and
[Data Formats](../../../../data-formats.md#network--networkdevice-libfeaturesnetworkmodelsnetworkdart)
for the exact persisted JSON shape.

## Declarations

### Batch assignments (1.9.0)

`setConfiguration(NetworkDevice)` updates only configuration on the latest
membership inside the queue, retaining concurrent address/CSV changes and rejecting
memberships removed while editing.

`setAssignments(List<NetworkDevice>)` reads fresh data inside the per-file queue,
rejects deleted target networks, upserts composite keys, preserves unrelated and
unknown fields, and writes once only if serialized assignments changed.

Optional `expectedAssignments` validates preview snapshots inside the queue.
Explicit node reassignment removes the old membership in the same atomic write;
inventory devices stay intact. Concurrent association changes reject the batch.

| Declaration | Kind | Tier | Purpose |
|---|---|---|---|
| `setAssignments` | static method | A | Apply changed memberships in one queued batch. |
| `setConfiguration` | static method | A | Update only raw config on a fresh membership. |
| [`_getFile`](#getfile) | static method (private) | A | Resolve the `network_data.json` file inside the app directory. |
| [`_serialised`](#serialised) | static method (private) | A | Run a read-modify-write behind earlier writes of `network_data.json` (per-path write queue). |
| [`_write`](#write) | static method (private) | A | Write `network_data.json` atomically and notify auto-sync (the unqueued primitive). |
| [`load`](#load) | static method | A | Load the persisted `NetworkData` (networks + assignments). |
| [`save`](#save) | static method | A | Persist `NetworkData` and notify the auto-sync service. |
| [`addOrUpdateNetwork`](#addorupdatenetwork) | static method | A | Insert or replace a network by id. |
| [`deleteNetwork`](#deletenetwork) | static method | A | Delete a network and every assignment referencing it. |
| [`setAssignment`](#setassignment) | static method | A | Insert or replace a device's assignment to a network. |
| [`removeAssignment`](#removeassignment) | static method | A | Remove one device's assignment from a network. |

Row count (9) matches `grep -c 'Purpose:' network_storage.dart` (9) exactly.

Since 1.6.2 every write is **atomic and serialised**: `save` and every read-modify-write mutator
run inside a per-file-path write queue (`DeviceStorage.serializeWrite`, one `AtomicWriteQueue` per
path), read the file fresh, and end in the private `_write`, which replaces the file through a
temporary file plus rename (`DeviceStorage.atomicWrite`) — so two overlapping edits cannot lose
each other's changes and a crash cannot leave a truncated file. Code that already runs inside the
queue must call `_write`, never the public `save`, which would wait for itself and deadlock.
Every rebuild of the container also carries the file's unknown top-level fields (`extraJson`)
through, so a newer build's data is not dropped by an older one.

## Documentation

### `static Future<File> _getFile()` <a id="getfile"></a>
- **Kind:** private static method.
- **Source:** `lib/features/network/services/network_storage.dart` (line 17).
- **Purpose:** Resolve the `network_data.json` file inside the current app directory.
- **Inputs:** None.
- **Returns:** `Future<File>`.
- **Side effects:** None beyond `DeviceStorage.getAppDir()`'s directory-creation side effect.
- **Algorithm:** `File('${appDir.path}/$_dataFileName')` on `DeviceStorage.getAppDir()`, where
  `_dataFileName` aliases `networkDataFileName` (`'network_data.json'`) from
  [`data_modules.dart`](../../../app/data_modules.md#constants).
- **Usage:** Called by [`load`](#load) and [`save`](#save).
- **Notes:** Delegating to `DeviceStorage.getAppDir()` (rather than resolving its own directory)
  is what keeps `network_data.json` living alongside `device_data.json` even after the user changes
  the storage location in Settings.

### `static Future<void> _serialised(Future<void> Function() operation)` <a id="serialised"></a>
- **Kind:** private static method. **Since:** 1.6.2.
- **Purpose:** Run `operation` after every earlier write of `network_data.json` has finished.
- **Inputs:** `operation`. **Returns:** `Future<void>`.
- **Side effects:** Resolves the file path, then appends to that path's write queue.
- **Algorithm:** `DeviceStorage.serializeWrite(file.path, operation)`.
- **Usage:** `save` and every mutator of this class.
- **Notes:** The queue is keyed by file path, not global, so unrelated files never wait for each
  other and a queue left mid-write cannot stall a different storage folder.

### `static Future<void> _write(NetworkData data)` <a id="write"></a>
- **Kind:** private static method. **Since:** 1.6.2.
- **Purpose:** Write `network_data.json` atomically and notify auto-sync.
- **Inputs:** `data`. **Returns:** `Future<void>`.
- **Side effects:** Temporary file plus rename write; `AutoSyncService.instance.notifySaved()`.
- **Algorithm:** Pretty-print `data.toJson()` with a two-space indent, `DeviceStorage.atomicWrite`
  it, then notify.
- **Usage:** The queued operations of this class, and `save` through the queue.
- **Notes:** Never enqueue from here or from anything it calls; see the deadlock rule above.

### `static Future<NetworkData> load()` <a id="load"></a>
- **Kind:** static method.
- **Source:** `lib/features/network/services/network_storage.dart` (line 27).
- **Purpose:** Load the persisted network dataset from `network_data.json`.
- **Inputs:** None.
- **Returns:** `Future<NetworkData>` — `const NetworkData()` (empty) if the file is absent or empty.
- **Side effects:** Reads `network_data.json`.
- **Algorithm:** Existence/empty-content checks, then `NetworkData.fromJson(jsonDecode(...))` (see
  [`../models/network.md#networkdata-fromjson`](../models/network.md#networkdata-fromjson)).
- **Usage:**
  ```dart
  final data = await NetworkStorage.load();
  ```
  (from [`network_list_page.md`](../views/network_list_page.md) and
  [`network_detail_page.md`](../views/network_detail_page.md), every time the page (re)loads)
- **Notes:** None.

### `static Future<void> save(NetworkData data)` <a id="save"></a>
- **Kind:** static method.
- **Source:** `lib/features/network/services/network_storage.dart` (line 41).
- **Purpose:** Persist the full network dataset to `network_data.json` and notify the auto-sync
  service that local data changed.
- **Inputs:** `data`.
- **Returns:** `Future<void>`.
- **Side effects:** Atomically replaces `network_data.json` (pretty-printed, tmp file + rename, queued behind earlier writes); calls
  `AutoSyncService.instance.notifySaved()` (see
  [`../../../shared/services/auto_sync_service.md`](../../../shared/services/auto_sync_service.md)).
- **Algorithm:** Enqueue [`_write`](#write) (JSON-encode `data.toJson()`, atomic write, then notify auto-sync) on the per-path write queue.
- **Usage:**
  ```dart
  await NetworkStorage.save(
    NetworkData(networks: _networks, assignments: data.assignments),
  );
  ```
  (from [`network_list_page.md`](../views/network_list_page.md)'s `_onReorder`)
- **Notes:** Every write to network data should go through this method (directly, or via
  [`addOrUpdateNetwork`](#addorupdatenetwork)/[`deleteNetwork`](#deletenetwork)/
  [`setAssignment`](#setassignment)/[`removeAssignment`](#removeassignment)) so `AutoSyncService` is
  always notified. Unlike `DeviceStorage.addOrUpdate`, none of this file's mutators call
  `AutoSyncService.notifySaved()` themselves — the callers in the view layer (e.g.
  `network_edit_page.dart`'s `_save`) call it explicitly after awaiting the storage call, in
  addition to `save`'s own internal notification.

### `static Future<void> addOrUpdateNetwork(Network network)` <a id="addorupdatenetwork"></a>
- **Kind:** static method.
- **Source:** `lib/features/network/services/network_storage.dart` (line 53).
- **Purpose:** Insert a new network or replace an existing one, matched by `id`.
- **Inputs:** `network`.
- **Returns:** `Future<void>`.
- **Side effects:** Rewrites `network_data.json` through the write queue ([`_serialised`](#serialised) → [`_write`](#write)); assignments are carried over
  unchanged.
- **Algorithm:** Load the current list; find the index of an existing network with the same `id`,
  replacing it if found, else append; save with the (possibly unchanged) `assignments` list.
- **Usage:**
  ```dart
  await NetworkStorage.addOrUpdateNetwork(network);
  ```
  (from [`network_edit_page.md`](../views/network_edit_page.md)'s `_save`)
- **Notes:** None.

### `static Future<void> deleteNetwork(String id)` <a id="deletenetwork"></a>
- **Kind:** static method.
- **Source:** `lib/features/network/services/network_storage.dart` (line 70).
- **Purpose:** Delete a network by id and remove every assignment that referenced it.
- **Inputs:** `id`.
- **Returns:** `Future<void>`.
- **Side effects:** Rewrites `network_data.json` through the write queue ([`_serialised`](#serialised) → [`_write`](#write)).
- **Algorithm:** Filter the network out of the loaded list; filter out every assignment whose
  `networkId == id`; save both lists together in one write.
- **Usage:**
  ```dart
  await NetworkStorage.deleteNetwork(widget.networkId);
  ```
  (from [`network_detail_page.md`](../views/network_detail_page.md)'s `_deleteNetwork`)
- **Notes:** This is the cascade rule for networks: deleting a network always deletes its device
  assignments in the same write, so a dangling `NetworkDevice` pointing at a nonexistent
  `networkId` never persists.

### `static Future<void> setAssignment(NetworkDevice assignment)` <a id="setassignment"></a>
- **Kind:** static method.
- **Source:** `lib/features/network/services/network_storage.dart` (line 84).
- **Purpose:** Insert a new device assignment or replace an existing one, matched by the
  `(networkId, deviceId)` composite key.
- **Inputs:** `assignment`.
- **Returns:** `Future<void>`.
- **Side effects:** Rewrites `network_data.json` through the write queue ([`_serialised`](#serialised) → [`_write`](#write)); `networks` unchanged.
- **Algorithm:** Load the current list; find the index of an existing assignment with the same
  `networkId` *and* `deviceId`, replacing it if found, else append; save.
- **Usage:**
  ```dart
  await NetworkStorage.setAssignment(result);
  ```
  (from [`network_detail_page.md`](../views/network_detail_page.md)'s `_addDevice` and
  `_editAssignment`)
- **Notes:** Because `NetworkDevice` has no `id`, this method's index lookup is the practical
  expression of the composite-key identity described in
  [Networks](../../../../features/networks.md#composite-key-identity--and-why) — the pair
  `(networkId, deviceId)` is what "replace the existing one" means here, not any synthetic
  identifier.

### `static Future<void> removeAssignment(String networkId, String deviceId)` <a id="removeassignment"></a>
- **Kind:** static method.
- **Source:** `lib/features/network/services/network_storage.dart` (line 105).
- **Purpose:** Remove a single device's assignment from a network.
- **Inputs:** `networkId`, `deviceId`.
- **Returns:** `Future<void>`.
- **Side effects:** Rewrites `network_data.json` through the write queue ([`_serialised`](#serialised) → [`_write`](#write)); `networks` unchanged.
- **Algorithm:** Filter out the assignment matching both `networkId` and `deviceId`; save.
- **Usage:**
  ```dart
  await NetworkStorage.removeAssignment(
    assignment.networkId,
    assignment.deviceId,
  );
  ```
  (from [`network_detail_page.md`](../views/network_detail_page.md)'s `_removeAssignment`)
- **Notes:** None.
