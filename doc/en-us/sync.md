# WebDAV Sync

## Enable WebDAV v2

1. Back up the device with the most complete data. Pause edits and auto-sync on older clients. Choose a local filesystem and set any custom desktop storage folder before switching.
2. In **Settings → WebDAV Sync**, save the server, account and original folder. Choose **Set up v2 → Check server** and accept the privacy notice. The app uses temporary files in `/MyDevice/v2/` to check competing writes. A custom path gains `v2/` automatically. Do not append it yourself.
3. If no library is registered, choose **Use this device and skip the old cloud data** or **Preview data from the old cloud folder**. The first option never reads old modules, images or locks. The second imports read-only and stops if an old client is syncing or the source changes during reading. Check the modules and differences, then **Confirm and switch to v2**.
4. On other devices, check the same account and folder. An existing library can only be joined. Cloud values are selected by default. Select local changes to carry over individually. The original local files remain available. Repeat the check if another device registers first or the server changes during review.
5. Check the cloud revision and pending count. Use **Sync now** or enable **Auto-sync**. Auto-sync starts off after the switch. Older clients cannot see v2 edits. Finish switching all devices before resuming edits.

After a preview error, retry on the source page or choose this device. If local data changes, refresh the preview and confirm again. Wait on the review page if another operation is running. For unresolved file sync conflicts or unconfirmed uploads, use **Sync now** on the original account and folder. If publication or the local switch is interrupted, keep the folder intact and check for an existing library before continuing.

For Nextcloud, copy the WebDAV address from Files settings and keep the same account and folder. The check handles temporary file locks and creates missing parents in the configured path. Before replacing a file, the app allows a second for Nextcloud to change its ETag. Idle checks still use one request. If HTTP 423 persists, let other uploads finish and retry **Check server**. For HTTP 401 or 403 check the app password and folder permissions. Keep `v2/` intact. Share only the failed step, method and status when reporting errors.

## Synchronization and recovery

`deviceWorkspace` stores registered modules in `.replica-v2/active/replica.sqlite`. Each commit updates records, history and pending state together. Scheduled and manual sync check `CURRENT.json` and transfer missing packs and images. After a lost response the next session checks the publication receipt. **Review differences** lets you choose each conflicting value. Unresolved conflicts block publication. Packs are limited to 64 MiB both compressed and expanded. Budget space for local history and remote objects.

Keep the same account and folder. Password rotation is supported. Disconnect leaves the local database in place and reconnecting requires the same destination. The file mover cannot relocate a live database. After restoring a backup, verify the records, choose **Allow sync after restore** on the WebDAV page, then sync when ready. Legacy force upload and download are disabled on v2. If verification fails, retain the current data and `ROOT.json`. Keep the active database off network shares and cloud-synced folders.

## Legacy file protocol

P3 shared profile ownership and adapters: [shared-ui.md](shared-ui.md). Existing formats and module order are retained.

## Additive hardware and membership fields (1.9.0)

GPU/display unknown fields merge by stable ID. Membership additions use the
existing composite-key content merge, including its both-changed local choice.
Remote layout, locks and conflict policy remain unchanged.

WebDAV sync in MyDevice is **per-record three-way merge, not whole-file replacement**.
The engine lives in `lib/shared/services/webdav_service.dart` (`WebDAVService`) and
`lib/shared/services/sync_merge.dart` (the merge algorithms — see
[Three-Way Merge](algorithms/three-way-merge.md)). This page describes the flow,
retry/heartbeat policy, image sync, and the one place this app's flow differs from the
sibling MyAnime app. For a worked example, see
[Sync Walkthrough](examples/sync-walkthrough.md).

## The 9-step flow

1. **Acquire the remote `.lock`** before any data downloads, using a stable local client
   id, one upload token, a UTC timestamp, and a 60-second TTL
   (`_lockTtlSeconds = 60` in `webdav_service.dart`). An active lock held by another
   client blocks uploads; an expired lock is treated as a failed upload and may be
   replaced. The local `.sync_base/upload_lock.json` file lets the *next* app launch
   detect an interrupted upload and re-download/re-merge before uploading again.
2. **Download remote JSON with a discriminated result.** Only an HTTP 404 counts as
   "missing on remote." **Any other failure (auth/server/network) records a per-file
   error and skips that file** — local data for that file is never uploaded over an
   unreadable remote file. This is the one point where MyDevice's flow intentionally
   differs from MyAnime's: MyAnime aborts the *entire* sync on a non-404 download
   failure, while MyDevice records the failure for that one file and continues syncing
   the other data files (device/network/dataset/service) independently.
3. **Load local JSON and `.sync_base/` base snapshots** (the last successfully synced
   version of each file).
4. **Merge per record using `modifiedAt`** where available (see
   [Three-Way Merge](algorithms/three-way-merge.md)). Records whose *serialized content*
   is identical on both sides merge without a conflict even if both sides' `modifiedAt`
   moved (e.g. after a stale base from an earlier failed upload).
5. **Auto-resolve when only one side changed** relative to the base.
6. **Detect a true conflict** when the same record changed on both sides since the last
   sync.
7. **If there are no record conflicts,** force-upload the complete merged JSON while the
   `.lock` is still valid. Data JSON `PUT`s do **not** use data-file `If-Match` /
   `If-None-Match` preconditions — `.lock` is the sole concurrency guard for data writes.
8. **If there are record conflicts,** return them to the user instead of resolving
   automatically. After the user resolves them, `finalizePendingSync` reacquires
   `.lock` and force-uploads each complete resolved JSON.
9. **Save the new base snapshot only after the upload succeeds,** then clear the
   matching remote/local upload lock.

## Manual vs. auto-sync

- **Manual sync** (from the WebDAV settings page) uses `autoResolve: false` and shows
  conflict dialogs.
- **Auto-sync** also leaves `autoResolve` disabled — it never silently applies
  last-writer-wins. Instead it records failures and true two-sided conflicts as visible
  status in Settings/WebDAV; the user must open the WebDAV page and resolve conflicts
  manually.
- **Dismissing any conflict dialog** (e.g. system back gesture) aborts the whole
  resolution: nothing is uploaded, the conflict stays pending in the visible sync status,
  and no record is silently resolved to the local version.
- `finalizePendingSync` reacquires `.lock` and force-uploads resolved complete JSON
  without data-file preconditions; it returns `false` when any file's remote read or
  upload fails, and failed files keep their base snapshots untouched (so they're retried
  next sync).

## Wake lock

Foreground sync operations on the WebDAV page — manual sync, conflict finalize upload,
force upload, force download — hold a screen wake lock through
`lib/shared/services/sync_wake_lock.dart` (`wakelock_plus`):

- Reference-counted; only enabled if no other feature already holds one.
- Acquired only *after* force-action confirmation (not held during pre-confirmation UI).
- Released in `finally` on completion, failure, cancel, or exception.
- Never used by background auto-sync (only foreground, user-initiated operations hold
  it).

## Retry policy

Transient network failures — socket/timeout/client errors and HTTP 5xx — are retried up
to **2 extra attempts with 1s then 2s backoff**, implemented by the internal
`_withRetry<T>` helper in `webdav_service.dart` (confirmed in source: `retries = 2`
default, `Duration(seconds: attemptIndex)` backoff, i.e. 1s before the first retry, 2s
before the second). This applies to data GET/PUT, byte (image) GET/PUT, and PROPFIND
listings. Two things are never retried:

- **`.lock` writes** — never retried, so a retried create-only PUT cannot misreport lock
  contention.
- **HTTP 4xx responses** — never retried (only `statusCode >= 500` triggers a retry via
  the `shouldRetry` predicate passed to `_withRetry`).

## Heartbeat

While a data or image `PUT` is in flight, the held `.lock` is heartbeat-refreshed every
**20 seconds** (`_lockHeartbeatInterval = Duration(seconds: 20)`, via `_withLockHeartbeat`
in `webdav_service.dart`) — confirmed well below the 60-second lock TTL, so a transfer
slower than the TTL can never let another client treat the lock as expired and upload
concurrently. Heartbeat failures are swallowed and never abort the in-flight transfer.

## Sync progress

`WebDAVService.progress` is a `ValueNotifier<SyncProgress>`
(`lib/shared/services/sync_progress.dart`) publishing connecting/downloading/
merging/uploading phases with per-file and per-image counts. The service emits raw
phases and file names only; the WebDAV page maps phases to localized text and renders a
`LinearProgressIndicator`.

## Image sync

Images sync **additively and referenced-only**: the sync engine computes the union of
`imagePath` basenames referenced by local and remote `Device` records and only
transfers those files. Orphan images (no longer referenced by any device) are not
repeatedly uploaded or downloaded — this includes the original of a photo edited in the image
editor (1.6.1), which is saved as a new file rather than overwritten. Remote image directory listings return `null` on any
PROPFIND failure; `_syncImages` then skips the image phase with a visible warning
instead of treating the unknown remote state as empty — this previously caused every
referenced image to be re-uploaded after a transient PROPFIND failure. Downloaded images
set the local-data-changed flag so UI pages reload even when the data JSON itself didn't
change. Since 1.7.0 the union also includes the profile avatar's basename, which the profile
module reports through its `referencedImages` hook (see [The profile file](#the-profile-file)).

## Per-file data merge rules

| File | Merge strategy |
| --- | --- |
| `device_data.json` | `Device` records merged by `id` and `modifiedAt` |
| `network_data.json` | `Network` records by `id`/`modifiedAt`; `NetworkDevice` assignments by composite key and content comparison |
| `dataset_data.json` | `DataSet` records by `id` and `modifiedAt` |
| `service_data.json` | `ServiceNode` and `ServiceRoute` records by `id` and `modifiedAt`; endpoints and route hops follow their parent record |
| `profile.json` | Per-field last writer wins (display name by `displayNameUpdatedAt`, avatar by `avatarUpdatedAt`); never a conflict (since 1.7.0) |

Each data file's merge has **per-file error handling** — one malformed file does not
block the others from syncing. Local files are re-read after network I/O to detect
concurrent user edits made *during* the sync. `_atomicWrite()` uses tmp-then-rename to
avoid corrupting local files. `_syncing` prevents concurrent sync runs.

`ai_insights.json` (the on-device AI insight cache, v1.6.0) is deliberately not a registered module,
so it is never uploaded, downloaded or merged. See [On-device AI](on-device-ai.md).

## NetworkDevice composite-key merge

`NetworkDevice` has no `id` and no `modifiedAt` (see
[Data Formats](data-formats.md#network--networkdevice-libfeaturesnetworkmodelsnetworkdart)),
so its merge (`mergeAssignments` in `sync_merge.dart`) uses the composite key
`(networkId, deviceId)` and compares *serialized JSON content* against the base snapshot
to detect which side(s) changed, since there is no timestamp to compare. See
[Three-Way Merge](algorithms/three-way-merge.md#mergeassignments-composite-key-content-comparison-merge)
for the exact algorithm, and
[Sync Walkthrough](examples/sync-walkthrough.md#networkdevice-assignment-example) for a
worked example.

Because `NetworkDevice` has no timestamp to show in a conflict, **the conflict dialog
falls back to showing the record ID** for `NetworkDevice` assignments instead of a bare
`modifiedAt` on both sides (which is what it shows for every other record type).

## The profile file

Since 1.7.0 the registry holds a fifth module, `profile.json` — the user's display name and avatar
(schema in [`data-formats.md`](data-formats.md#profilejson), feature in
[`features/profile.md`](features/profile.md)). It goes through the same engine steps, after the other
four, under the same `.lock`, with its own `.sync_base/profile.json`.

- **The merge never produces a conflict, and needs no base.** Each field merges independently by last
  writer wins on its own timestamp: the name by `displayNameUpdatedAt`, the avatar by
  `avatarUpdatedAt`. A strictly later remote timestamp wins, a tie keeps local, and a side that never
  set the field always loses to one that did. A name changed on one device and an avatar changed on
  another therefore both survive. Unknown keys are unioned with local winning, and the higher
  `version` is kept.
- **Removal is explicit.** Clearing the avatar writes `"avatar": null` with a new timestamp (and
  clearing the name writes `"displayName": null`), so the removal wins the merge like any other edit
  instead of being mistaken for a field that was never set.
- **Avatar names are unique.** The avatar is an ordinary file in `images/` and travels through the
  additive image phase (the module's `referencedImages` returns its basename). Image sync never
  overwrites a file that already exists on the other side and never deletes, so every new avatar gets
  a fresh `images/avatar_<uuid>.jpg` name; re-using one name would leave other devices showing the old
  picture. The replaced avatar is deleted on the device that changed it only: **old avatars remain on
  the WebDAV server and on other devices** (a known limitation).
- **Older builds ignore it.** The engine only requests the file names it has registered and never
  lists the remote root, so a build older than 1.7.0 never fetches `profile.json`; the avatar file
  sits harmlessly in `images/`.
- **Cost.** One extra `GET profile.json` per sync (a 404 for a library that never set a profile); the
  recorded WebDAV request-sequence goldens were re-recorded and gained only that request.
- Every profile save calls `AutoSyncService.notifySaved`, so the debounced sync runs shortly after an
  edit; after a sync or restore rewrites local data the profile provider reloads.

## Force upload / force download

- `WebDAVService.forceUpload()` overwrites remote data files and uploads referenced
  images without any merge or conflict check, under the remote `.lock`, then saves base
  snapshots.
- `WebDAVService.forceDownload()` replaces local data files (JSON-validated first,
  atomic writes) and downloads referenced images without merging, saves base snapshots,
  and sets the local-data-changed flag. It is download-only and takes no remote lock.

Both share the `_syncing` guard and require a destructive-action confirmation dialog in
the WebDAV page.

## Auto-sync triggers

Auto-sync fires on:

- App launch.
- App resume.
- A 30-second debounce after storage saves.
- A 15-minute periodic timer while the app process is alive.
- Saving/enabling a fully configured auto-sync WebDAV setup (immediate sync via
  `requestSyncNow()`).

The scheduler restores pending changes, sync health and retry deadlines from `.sync_base/sync_state.json` and reads unresolved conflicts. The WebDAV status panel omits raw errors and credentials. Overlapping triggers coalesce, and edits saved during a transfer schedule a follow-up. Conflicts require manual review. Mobile suspension can delay timers until the app resumes.

After manual sync or force operations, the WebDAV page calls
`AutoSyncService.notifyLocalDataChangedIfNeeded()` so open pages reload without waiting
for the next background sync.

## Known limitation

Sync merge does not currently run full cross-reference validation after merging (e.g. it
will not proactively clean up a `NetworkDevice` assignment whose device was deleted on
the other side as part of the merge pass itself). See
[Data Formats](data-formats.md#cross-reference-rules).

## AI sources and WebDAV privacy

MyApps-AI v0.6.0 adds `myapps_ai_sources`: `createAiSourceRouter` returns the shared `AiSourceRouter`, which replaces the app's own `AiSourceBackend`. The shared source section offers the source picker, the local models entry and a GPU switch for local models (shown where the GPU is verified); MyDevice has no online sources. Global source selection stays device-local (`aiSourceSelection`), defaults to system AI, and never chooses online as fallback. The router also writes the device-local keys `aiComputePreference`, `aiGpuFailures`, `aiCustomModels` and `aiModelAliases`, which are never synced and never in backups. Local models (Qwen3.5 0.8B/2B Q4_K_M, Gemma 4 E2B Q4_0) show friendly names from the router such as `Qwen: Qwen3.5 0.8B (Q4_K_M)` and can be renamed; a custom GGUF model can be added from a Hugging Face repository after a mandatory warning. They run on the CPU unless the GPU switch is turned on. Downloads require explicit actions, use pinned URLs and SHA-256, and live under `ai_models/` outside data modules, sync, backup and ZIP. Model leases prevent removal during use. Source switches cancel old work and release model resources. Technical details in the AI settings use `MyAppsAiDiagnosticsView` over `router.diagnostics()`: every included backend (app and platform, selection, system AI, llama.cpp library and devices, each local model), copyable. System proofreading remains independent in MyNihongo.

WebDAV notice version 1 must be acknowledged on each device before connection testing, manual/force sync or background sync. The record is in device-local storage_config.json. Existing configurations stay intact while sync is paused; the WebDAV page displays a review banner. Declining saves no configuration and makes no request. JSON/images have no application-level encryption; HTTPS protects transit, HTTP does not. Wire format, locks and conflict policy remain unchanged.
