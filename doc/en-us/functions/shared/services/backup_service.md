# lib/shared/services/backup_service.dart

`BackupService` delegates manual and daily capture to `BackupEngine`. Registered files and SQLite revisions use the same [backup history](../../../backup-restore.md). Existing bundles remain readable.

**MyDevice-specific:** the engine is constructed with `syntheticImagesModule: true`. That is what
makes `images` appear as a selectable pseudo-module in the restore UI, and what gates image restore
on the user having selected it.

## Declarations

| Declaration | Kind | Tier | Purpose |
|---|---|---|---|
| [`appDirProvider`](#appdirprovider) | static field | A | Test seam redirecting all backup I/O. |
| [`modules`](#modules) | static field | A | File name to backup module key, derived from the registry. |
| [`autoBackupEnabled`](#settings) | static getter/setter | A | Whether the daily auto-backup runs. |
| [`retentionDays`](#settings) | static getter/setter | A | Days to keep backups; 0 keeps forever. |
| [`loadSettings()`](#settings) | static method | A | Read backup settings from `storage_config.json`. |
| [`saveSettings()`](#settings) | static method | A | Persist backup settings. |
| [`createBackup()`](#createbackup) | static method | A | Capture or reuse a point. |
| [`runAutoBackupIfNeeded()`](#runautobackupifneeded) | static method | A | Take the once-per-day backup when due. |
| [`listBackups()`](#listbackups) | static method | A | List both formats newest first and flag corrupt entries. |
| [`getBackupModules(file)`](#getbackupmodules) | static method | A | Module ids a bundle contains. |
| [`restoreBackup(file, {moduleKeys})`](#restorebackup) | static method | A | Validate-then-restore a bundle. |
| [`deleteBackup(file)`](#deletebackup) | static method | A | Remove the selected backup and preserve shared dependencies. |

Re-exported types include `BackupInfo{file, date, sizeBytes, corrupt, changedRecords, beforeRestore}` and
`RestoreResult{ok, wroteAnything, missingImages}`.

## Documentation

### `appDirProvider` <a id="appdirprovider"></a>
- **Kind:** static field, `@visibleForTesting`
- **Notes:** Passed to the storage adapter as a tear-off and read on **every** call, so a test that
  swaps the provider between cases still takes effect on the already-built engine.

### `modules` <a id="modules"></a>
- **Purpose:** Maps data-file name to backup module key for all registered modules.
- **Notes:** Derived from the module registry rather than a second hardcoded map.

### Settings: `autoBackupEnabled`, `retentionDays`, `loadSettings()`, `saveSettings()` <a id="settings"></a>

Save `autoBackupEnabled` and `backupRetentionDays`. The retired format key is ignored and removed on save.

### `createBackup()` <a id="createbackup"></a>

Returns a `Future<File?>` with a verified manifest or `null` on failure.

### `runAutoBackupIfNeeded()` <a id="runautobackupifneeded"></a>

A readable timeline point counts for today. The next trigger can retry a failed capture.

### `listBackups()` <a id="listbackups"></a>
- **Notes:** Bundles at or below 4 MiB are parsed to compute validity and referenced-blob sizes;
  larger ones are listed by file size alone. Unparseable bundles are flagged `corrupt`, never hidden.

### `getBackupModules(file)` <a id="getbackupmodules"></a>
- **Returns:** Module ids in registry order, **plus the synthetic `images` module** when the bundle
  carries either image format. Empty for an unparseable bundle.

### `restoreBackup(file, {moduleKeys})` <a id="restorebackup"></a>
- **Notes:** Every selected payload is validated through the registry's parser before the first
  write. Images restore only when the `images` module is selected. WebDAV auto-sync is disabled
  before the first write and re-enabled only when the restore failed without writing anything.

### `deleteBackup(file)` <a id="deletebackup"></a>

Deleting a point or expiring it merges its required data into the next retained point. Replacements are verified before the original files are retired.

## Where the engine documentation lives

`packages/myapps_data/doc/en-us/functions/src/backup/backup_engine.md`.
