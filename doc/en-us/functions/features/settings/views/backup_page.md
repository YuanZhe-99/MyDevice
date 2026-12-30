# lib/features/settings/views/backup_page.dart

`MyAppsBackupTimeline` groups all available backups by date. `_createBackup` reports a saved, unchanged or failed capture. `MyAppsBackupSettings` offers daily scheduling and retention. Deleting a point or expiring it merges its required data into the next retained point. Replacements are verified before the original files are retired.

## Declarations

| Declaration | Kind | Tier | Purpose |
|---|---|---|---|
| `BackupPage` (constructor) | constructor | B | Create the page widget (no parameters). |
| `createState` | method (`BackupPage`) | B | Create the page's mutable state object. |
| `initState` | method (widget lifecycle) | B | Kick off the initial backup-list/settings load. |
| [`_load`](#_load) | method (`_BackupPageState`) | A | Load backup settings and the current backup list from `BackupService`. |
| [`_createBackup`](#_createbackup) | method (`_BackupPageState`) | A | Create a new backup and report success/failure. |
| [`_restoreBackup`](#_restorebackup) | method (`_BackupPageState`) | A | Pick modules, confirm, and restore a backup, disabling auto-sync first for safety. |
| [`_deleteBackup`](#_deletebackup) | method (`_BackupPageState`) | A | Confirm and delete a backup bundle, then reload the list. |
| [`_toggleAutoBackup`](#_toggleautobackup) | method (`_BackupPageState`) | A | Persist the auto-backup enabled flag. |
| [`_setRetention`](#_setretention) | method (`_BackupPageState`) | A | Persist the backup retention-days setting. |
| `build` | method (widget) | B | Render the info card, settings section, create-backup tile, and backup history list, in a column capped at `formMaxWidth` and centred. |
| `_RestoreModuleDialog` (constructor) | constructor | B | Store the list of modules available to restore from a bundle. |
| `createState` (`_RestoreModuleDialog`) | method (`_RestoreModuleDialog`) | B | Create the dialog's mutable state object. |
| `initState` (`_RestoreModuleDialogState`) | method (widget lifecycle) | B | Seed the selected-modules set to "all modules" by default. |
| `build` (`_RestoreModuleDialogState`) | method (widget) | B | Render the select-all checkbox plus one checkbox per restorable module. |

## Documentation

### `Future<void> _load()` <a id="_load"></a>
- **Kind:** method of `_BackupPageState`
- **Source:** `lib/features/settings/views/backup_page.dart` (line 51)
- **Purpose:** Load backup settings (auto-backup flag, retention days) and the current backup
  history from `BackupService`, and refresh the page.
- **Inputs:** None.
- **Returns:** `Future<void>`.
- **Side effects:** Calls `BackupService.loadSettings()` and `BackupService.listBackups()`
  (file-system reads under `backups/`); `setState` on success.
- **Algorithm:**
  1. Awaits `BackupService.loadSettings()` to populate the service's static
     `autoBackupEnabled`/`retentionDays`.
  2. Awaits `BackupService.listBackups()` to get the current `List<BackupInfo>` (each entry
     already flagged `corrupt: true` if its JSON failed to parse — see
     [Backup, Restore, and Export](../../../../backup-restore.md#atomic-writes-and-corrupt-bundle-handling)).
  3. If still mounted, copies all four values into local state (`_backups`, `_autoBackup`,
     `_retentionDays`, `_loading = false`) in a single `setState`.
- **Usage:** Called from `initState()` on first load, and again after every create/restore/delete
  to refresh the visible list (e.g. at the end of [`_createBackup`](#_createbackup)).
- **Notes:** None.

### `Future<void> _createBackup()` <a id="_createbackup"></a>

Capture a point and reload history after success. Unchanged input reuses the latest point.

### `Future<void> _restoreBackup(BackupInfo backup)` <a id="_restorebackup"></a>

Select modules and confirm the time. Disable automatic sync before the first write. Re-enable it only after a failure with no writes. On success reload the views, warn about missing images and refresh the history. Approval on the WebDAV page is required to publish a restored library.

### `Future<void> _deleteBackup(BackupInfo backup)` <a id="_deletebackup"></a>

Deleting a point or expiring it merges its required data into the next retained point. Replacements are verified before the original files are retired.

### `Future<void> _toggleAutoBackup(bool value)` <a id="_toggleautobackup"></a>
- **Kind:** method of `_BackupPageState`
- **Source:** `lib/features/settings/views/backup_page.dart` (line 279)
- **Purpose:** Enable or disable automatic backups and persist the setting.
- **Inputs:** `value` — the new switch state.
- **Returns:** `Future<void>`.
- **Side effects:** `setState` updates `_autoBackup`; sets `BackupService.autoBackupEnabled`; calls
  `BackupService.saveSettings()` (writes `storage_config.json`).
- **Algorithm:** Updates local state immediately via `setState`, mirrors the value onto the
  service's static `autoBackupEnabled`, then awaits `saveSettings()` to persist it.
- **Usage:** `onChanged: _toggleAutoBackup` on the "Auto Backup" `SwitchListTile` in `build`
  (`lib/features/settings/views/backup_page.dart`, line 346).
- **Notes:** None.

### `Future<void> _setRetention(int days)` <a id="_setretention"></a>
- **Kind:** method of `_BackupPageState`
- **Source:** `lib/features/settings/views/backup_page.dart` (line 290)
- **Purpose:** Change the backup retention period and persist it.
- **Inputs:** `days` — one of the fixed `_retentionOptions` (`0, 3, 7, 14, 30, 60, 90`; `0` means
  keep forever).
- **Returns:** `Future<void>`.
- **Side effects:** `setState` updates `_retentionDays`; sets `BackupService.retentionDays`; calls
  `BackupService.saveSettings()`.
- **Algorithm:** Same shape as [`_toggleAutoBackup`](#_toggleautobackup): local `setState`, mirror
  onto the service's static field, await the persist call.
- **Usage:** `onChanged: (v) { if (v != null) _setRetention(v); }` on the retention
  `DropdownButton<int>` in `build` (`lib/features/settings/views/backup_page.dart`, line 360).
- **Notes:** The actual day-based deletion logic (`_cleanOldBackups()`) lives in
  `BackupService`, not here — this method only persists the chosen threshold; see
  [Backup, Restore, and Export](../../../../backup-restore.md#retention).

## Profile module label (since 1.7.0)

The restore-module dialog's label map gains `profileModuleId: (l10n.backupModuleProfile,
Icons.person_outline)`, so a backup that contains `profile.json` offers a *Profile* module (restore
label *Profile*).
