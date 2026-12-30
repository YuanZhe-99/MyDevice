# Backup, Restore, and Export

P3 shared profile ownership and adapters: [shared-ui.md](shared-ui.md). Existing formats and module order are retained.

## Hardware and network additions (1.9.0)

If an incremental backup fails, turn off **Incremental backup** and choose **Create backup** to save a full copy. Check your data and referenced images before enabling incremental backups again.

Lists and membership configuration/CSV metadata travel in existing JSON modules
through backup/restore and ZIP. Markdown includes every GPU/display, type/role,
refresh rate and notes. Raw EasyTier configuration remains in JSON only.

This page covers `lib/shared/services/backup_service.dart` (local backup/restore) and
`lib/shared/services/import_export_service.dart` (ZIP and Markdown export/import). See
[Data Formats](data-formats.md) for the model `fromJson` parsers used to validate
restored data, and [WebDAV Sync](sync.md) for why restoring interacts with auto-sync.

## Incremental recovery points

After [WebDAV v2 activation](sync.md), full backups and ZIP exports use a consistent SQLite snapshot. Incremental backups read revision history. Restore first protects the current state and commits selected records and images together. Review the data before allowing publication in WebDAV settings. Auto-sync remains a separate choice. File scanning and force-upload instructions below apply to legacy sync only.

The page shows the most recent available backup above a timeline grouped by local date. When both formats exist, filter by full or incremental backups. Use the menu beside an entry to restore or delete it. The confirmation displays the selected time and explains that automatic sync pauses. A shield identifies a new point saved before restoration.

Enable **Incremental backup** on the backup page to use format 3 for new manual and daily backups. The first point captures registered modules and referenced images. Subsequent points store changed records and reuse existing images. Unchanged data reuses the latest point. The size shown covers the new segment and manifest. Keep the entire `backups/timeline-v3/` folder together. It stays out of WebDAV and ZIP transfers.

Both formats remain selectable after changing the switch. Restoration validates the chain and protects the current modules before replacement. Image restoration remains separately selectable. The live file store still requires reading each module during capture.

## Backup format v2

Each `backups/backup_*.json` bundle (`_backupFormat: 2`) stores:

- The raw JSON string content of each present data module file (`device_data.json`,
  `network_data.json`, `dataset_data.json`, `service_data.json`, and since 1.7.0 `profile.json` —
  the files from the [Persisted Data Inventory](data-formats.md#persisted-data-inventory)). A bundle
  from 1.6.2 or earlier has no `profile.json` and never touches it on restore; the restore dialog
  labels the module "Profile" (`backupModuleProfile`).
- An `_imageRefs` map from `images/<filename>` to a content-addressed blob name
  `<sha256><ext>` stored under `backups/blobs/`.

```dart
static const modules = <String, String>{
  'device_data.json': 'devices',
  'network_data.json': 'networks',
  'dataset_data.json': 'datasets',
  'service_data.json': 'services',
};
```

### Deduplication

`createBackup()` hashes every file under `images/` with SHA-256 and writes it to
`backups/blobs/<hash><ext>` only if that blob doesn't already exist. **Identical images
are stored once and shared by every backup that references them** — repeated backups of
an unchanged image library stay small because only the `_imageRefs` map (not the image
bytes) grows per backup.

### Garbage collection

`_collectUnreferencedBlobs()` runs after every create/delete/retention pass:

- It walks every remaining `backup_*.json`, and if **any** bundle fails to parse, the
  whole GC pass **aborts** — the reference set is unknown, so nothing is deleted under
  uncertainty.
- A blob is physically deleted **only when no remaining backup references it**.
- Blobs are never deleted if younger than the **10-minute grace window**
  (confirmed in source: `_blobGcGrace = Duration(minutes: 10)`), protecting a backup that
  is being written concurrently with a GC pass.

### Legacy v1 restore

Bundles with inline base64 `_images` (bare basenames, no `images/` prefix) remain
restorable: `restoreBackup()` checks `_imageRefs` first, and falls back to decoding
`_images` entries with `base64Decode()` when present instead.

## Retention

`BackupService.retentionDays` (0 = keep forever) is loaded/saved through
`storage_config.json` (`autoBackupEnabled`, `backupRetentionDays`). `_cleanOldBackups()`
deletes any backup older than `DateTime.now().subtract(Duration(days: retentionDays))`
when `retentionDays > 0`.

## Atomic writes and corrupt-bundle handling

Both the bundle JSON and every blob/image file are written via tmp-then-rename
(`_atomicWriteString` / `_atomicWriteBytes`), so a crash mid-write cannot leave a
truncated file at the final path.

`listBackups()` parses any bundle at or below a 4 MiB probe size
(`_probeMaxBytes = 4 * 1024 * 1024`) to detect corruption; larger legacy inline-image
bundles are listed by file size alone without a corruption check. A bundle that fails to
parse is flagged `corrupt: true` — the backup history shows it with restore disabled,
and (importantly) it does **not** count as "already backed up today," so an interrupted
auto-backup from earlier the same day is retried by the next `runAutoBackupIfNeeded()`
call. `runAutoBackupIfNeeded()` is re-entrancy guarded (`_autoBackupRunning`); its
triggers are app launch, app resume, and the 15-minute auto-sync periodic timer (this
last one specifically covers desktop instances that stay running across midnight).

## Restore validation

`restoreBackup()` validates **every selected module's JSON payload against its model
parser before writing anything**:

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

If any selected module fails to parse, the whole restore throws before any file write
happens. Only after every selected payload validates does the function iterate and
write each file atomically.

Image names are sanitized by `_safeImageBasename()`: it accepts both bare basenames
(legacy) and `images/<name>` keys (v2), and rejects anything containing `/` after
stripping the `images/` prefix, `..`, or an absolute path — so a crafted bundle cannot
write outside the `images/` directory.

## Image module gating

`getBackupModules()` reports a **synthetic `images` module** whenever the bundle
contains either `_images` (legacy) or `_imageRefs` (v2). This lets the restore UI offer
"Images" as its own selectable checkbox alongside devices/networks/datasets/services.
Images are restored only when the `images` module is included in `moduleKeys` (or when
`moduleKeys` is `null`, meaning "restore everything").

## Restore result and the auto-sync-disable safety rule

`restoreBackup()` returns a `RestoreResult`:

```dart
class RestoreResult {
  final bool ok;
  final bool wroteAnything;
  final int missingImages;
}
```

- `wroteAnything` is `false` only when the restore failed *before* writing any data or
  image file — callers use this to know local data is guaranteed untouched.
- `missingImages` counts v2 `_imageRefs` entries whose blob file was absent from the
  blob store (e.g. a bundle copied without its `backups/blobs/` directory) — the caller
  surfaces this as a localized `backupRestoreMissingImages` warning instead of silently
  dropping those images.

**Safety rule:** when WebDAV auto-sync is enabled, restoring a backup **disables
auto-sync in `webdav_config.json` before the first file is written** (no `mounted` gate
on the UI side), so a crash or page disposal mid-restore can never leave restored-old
data with auto-sync still switched on. Auto-sync is re-enabled only when the restore
failed with `wroteAnything == false` — i.e. only when local data is guaranteed
untouched. Without disabling auto-sync first, the next sync would treat restored-old
data as if it were fresh local edits/deletions and propagate them to the remote and to
every other synced device.

After a successful restore:

1. The backup page reloads open pages via
   `AutoSyncService.notifyLocalDataChangedNow()`.
2. It warns (`backupRestoreMissingImages`) if any v2 image blobs were missing.
3. Only when WebDAV sync is configured, it asks whether to force-upload the restored
   data (holding the sync wake lock; the result is recorded in sync status). See
   [WebDAV Sync](sync.md#force-upload--force-download).

## ZIP export/import

`import_export_service.dart` exports the data JSON files (including `profile.json` since 1.7.0) plus every file under
`images/` into a ZIP archive, and imports the reverse. On import, each archive entry name
is normalized and must be either one of the known data file names or match
`images/<flat-name>` (confirmed in source: `normalizedName.startsWith('images/') &&
normalizedName.split('/').length == 2`, i.e. exactly one path segment after `images/`) —
anything else, or any name containing `..`, is rejected. The resolved output path is also
double-checked with `path.isWithin(appDir, outFile)` before writing.

**Documented v1.2.2 fix:** the earlier version of this check only tested
`normalizedName.startsWith('images/')` — which is `true` for *any* nested path under
`images/` (e.g. `images/../../evil.txt` after certain normalizations, or simply
`images/sub/dir/file`), so it always passed and admitted nested entries the allowlist was
supposed to reject. The current check additionally requires exactly one path segment
after the `images/` prefix (`split('/').length == 2`), closing that gap. This is the
path-traversal protection referenced in `AGENTS.md`'s "ZIP import must keep path
traversal protection" rule.

**Not in a bundle or a ZIP export:** `ai_insights.json` (the on-device AI insight cache, v1.6.0).
Bundles and exports iterate the module registry only, and it is not registered, so a restore never
brings back generated insights; the cards regenerate from the restored data. See
[On-device AI](on-device-ai.md).

## Markdown export

`import_export_service.dart` also produces an LLM-friendly Markdown export covering
devices, networks, datasets, and services — including service endpoints, routes, hops,
Docker Compose notes, and grouped public targets (`extraJson.publicTargets`, see
[Services and Topology](features/services-topology.md)). Device export includes
lifecycle and finance information when relevant (added alongside device
lifecycle/finance in `v0.4.1`; service data added in `v0.5.6`).

## `image_service.dart`

Handles file picking, URL download, UUID filenames under `images/`, relative path
resolution, and deletion — the primitives that `Device.imagePath` and the sync/backup
image logic build on. Since 1.6.1 it also stores the image editor's output
(`saveImageBytes`, always a new `images/<uuid>.png`) and decodes a photo for editing
(`loadEditableImage`). An edited photo is therefore an ordinary new image file; the file it
replaced is no longer referenced, so backups and exports stop carrying it.
