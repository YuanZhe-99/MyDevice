import 'package:material_ui/material_ui.dart';
import '../../app/data_modules.dart';
import 'package:myapps_data/myapps_data.dart'
    show
        MyAppsReplicaPanel,
        MyAppsWebDavSettings,
        MyAppsWebDavStatus,
        MyAppsWebDavAutoSync,
        MyAppsWebDavConnectionActions,
        MyAppsWebDavSyncActions,
        MyAppsWebDavDisconnect;

import '../../l10n/app_localizations.dart';
import '../../shared/services/auto_sync_service.dart';
import '../../shared/utils/adaptive_layout.dart';
import '../../shared/services/sync_merge.dart';
import '../../shared/services/sync_progress.dart';
import '../../shared/services/sync_wake_lock.dart';
import '../../shared/services/webdav_service.dart';
import '../services/webdav_privacy.dart';
import 'package:myapps_data/myapps_data.dart'
    show MyAppsWebDavSyncPausedBanner, WebDavPrivacyStatus;

class WebDAVConfigPage extends StatefulWidget {
  /// Purpose: Create a web davconfig page instance.
  /// Inputs: None.
  /// Returns: A new `WebDAVConfigPage` instance.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  const WebDAVConfigPage({super.key});

  /// Purpose: Create the mutable state object for this widget.
  /// Inputs: None.
  /// Returns: A new `State` instance.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  @override
  State<WebDAVConfigPage> createState() => _WebDAVConfigPageState();
}

class _WebDAVConfigPageState extends State<WebDAVConfigPage> {
  final _urlController = TextEditingController();
  final _userController = TextEditingController();
  final _passController = TextEditingController();
  final _pathController = TextEditingController(text: '/MyDevice');
  bool _loading = true;
  bool _testing = false;
  bool _syncing = false;
  bool _isConfigured = false;
  bool _autoSync = false;
  WebDavPrivacyStatus _privacyStatus = WebDavPrivacyStatus.firstEnable;

  /// Purpose: Initialize listeners, controllers, and first-load work for this state object.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: Registers listeners and may kick off asynchronous loading.
  /// Notes: Guard any post-await UI updates with `mounted` when needed.
  @override
  void initState() {
    super.initState();
    AutoSyncService.instance.addOnStatusChanged(_refreshSyncStatus);
    deviceWorkspace.state.addListener(_refreshSyncStatus);
    _loadConfig();
  }

  /// Purpose: Refresh this page when background sync status changes.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: Triggers a rebuild.
  /// Notes: Internal helper used within this file only.
  void _refreshSyncStatus() {
    if (mounted) setState(() {});
  }

  /// Purpose: Load config into the current workflow or state.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: Updates widget state and triggers a rebuild.
  /// Notes: Internal helper used within this file only.
  Future<void> _loadConfig() async {
    final config = await WebDAVService.loadConfig();
    _privacyStatus = await WebDavPrivacy.status(config?.isConfigured ?? false);
    if (!mounted) return;
    if (config != null) {
      _urlController.text = config.serverUrl;
      _userController.text = config.username;
      _passController.text = config.password;
      _pathController.text = config.remotePath;
      _isConfigured = config.isConfigured;
      _autoSync = config.autoSync;
    }
    if (mounted) setState(() => _loading = false);
  }

  /// Purpose: Release listeners, controllers, and other owned resources.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: Releases owned resources and unregisters listeners.
  /// Notes: Call the superclass implementation in the expected lifecycle order.
  @override
  void dispose() {
    deviceWorkspace.state.removeListener(_refreshSyncStatus);
    AutoSyncService.instance.removeOnStatusChanged(_refreshSyncStatus);
    _urlController.dispose();
    _userController.dispose();
    _passController.dispose();
    _pathController.dispose();
    super.dispose();
  }

  /// Purpose: Provide the internal current config helper for this file.
  /// Inputs: None.
  /// Returns: `WebDAVConfig`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  WebDAVConfig get _currentConfig => WebDAVConfig(
    serverUrl: _urlController.text.trim(),
    username: _userController.text.trim(),
    password: _passController.text.trim(),
    remotePath: _pathController.text.trim(),
    autoSync: _autoSync,
  );

  /// Purpose: Save config to the relevant storage or service layer.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: Updates widget state and triggers a rebuild.
  /// Notes: Internal helper used within this file only.
  Future<void> _saveConfig() async {
    final config = _currentConfig;
    if (!await WebDavPrivacy.ensure(context, config)) return;
    if (!await deviceWorkspace.accepts(config)) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.replicaReconnect)),
      );
      await _loadConfig();
      return;
    }
    await WebDAVService.saveConfig(config);
    _privacyStatus = await WebDavPrivacy.status(config.isConfigured);
    if (mounted) setState(() => _isConfigured = config.isConfigured);
    if (config.isConfigured && config.autoSync) {
      AutoSyncService.instance.requestSyncNow();
    }
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.settingsWebDAVConfigSaved,
          ),
        ),
      );
    }
  }

  /// Purpose: Test connection and report the outcome.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: Updates widget state and triggers a rebuild.
  /// Notes: Internal helper used within this file only.
  Future<void> _testConnection() async {
    if (!await WebDavPrivacy.ensure(context, _currentConfig)) return;
    if (!mounted) return;
    setState(() => _testing = true);
    final ok = await WebDAVService.testConnection(_currentConfig);
    if (mounted) {
      setState(() => _testing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            ok
                ? AppLocalizations.of(context)!.settingsWebDAVConnectionSuccess
                : AppLocalizations.of(context)!.settingsWebDAVConnectionFailed,
          ),
        ),
      );
    }
  }

  /// Purpose: Sync now with the relevant peer or storage.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: Updates widget state and triggers a rebuild. Opens or
  /// updates routes, dialogs, or other UI flows. Holds the sync wake lock
  /// while the sync request runs.
  /// Notes: Internal helper used within this file only. The wake lock and
  /// the `_syncing` busy flag are both reset in `finally` so failures and
  /// exceptions cannot leak them.
  Future<void> _syncNow() async {
    if (!await WebDavPrivacy.ensure(context, _currentConfig)) return;
    if (!mounted) return;
    setState(() => _syncing = true);
    await SyncWakeLock.acquire();
    SyncResult result;
    try {
      result = await WebDAVService.sync(_currentConfig);
    } finally {
      await SyncWakeLock.release();
      if (mounted) setState(() => _syncing = false);
    }
    if (!mounted) return;
    AutoSyncService.instance.recordSyncResult(result);
    AutoSyncService.instance.notifyLocalDataChangedIfNeeded();

    // Record conflicts are reviewed in the persistent v2 panel, including after restart.
    if (result.hasConflicts && result.pending == null) return;
    if (result.hasConflicts) {
      await _resolveConflicts(result);
      return;
    }

    await _showSyncResult(result);
  }

  /// Purpose: Present a non-conflict sync/force result to the user.
  /// Inputs: `result`.
  /// Returns: `Future<void>`.
  /// Side effects: Shows a dialog for failures/warnings or a snackbar on success.
  /// Notes: Internal helper used within this file only.
  Future<void> _showSyncResult(SyncResult result) async {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;

    if (!result.success) {
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l10n.settingsWebDAVSyncFailed),
          content: SingleChildScrollView(
            child: SelectableText(result.error ?? '-'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(l10n.commonOk),
            ),
          ],
        ),
      );
      return;
    }

    if (result.warnings.isNotEmpty) {
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l10n.settingsWebDAVSyncSuccess),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.settingsWebDAVSyncImageWarnings(result.warnings.length),
                ),
                const SizedBox(height: 8),
                ...result.warnings.map(
                  (w) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(w, style: Theme.of(ctx).textTheme.bodySmall),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(l10n.commonOk),
            ),
          ],
        ),
      );
      return;
    }

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.settingsWebDAVSyncSuccess)));
  }

  /// Purpose: Confirm and run a force upload (local overwrites remote).
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: Overwrites remote data after user confirmation. Holds the
  /// sync wake lock while the upload runs.
  /// Notes: Internal helper used within this file only. The wake lock is
  /// acquired only after the user confirms; it and the `_syncing` busy flag
  /// are both reset in `finally`.
  Future<void> _forceUpload() async {
    if (!await WebDavPrivacy.ensure(context, _currentConfig)) return;
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await _confirmForceAction(
      title: l10n.settingsWebDAVForceUploadConfirmTitle,
      body: l10n.settingsWebDAVForceUploadConfirmBody,
      confirmLabel: l10n.settingsWebDAVForceUpload,
    );
    if (confirmed != true || !mounted) return;
    setState(() => _syncing = true);
    await SyncWakeLock.acquire();
    SyncResult result;
    try {
      result = await WebDAVService.forceUpload(_currentConfig);
    } finally {
      await SyncWakeLock.release();
      if (mounted) setState(() => _syncing = false);
    }
    if (!mounted) return;
    AutoSyncService.instance.recordSyncResult(result);
    AutoSyncService.instance.notifyLocalDataChangedIfNeeded();
    await _showSyncResult(result);
  }

  /// Purpose: Confirm and run a force download (remote overwrites local).
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: Overwrites local data after user confirmation. Holds the
  /// sync wake lock while the download runs.
  /// Notes: Internal helper used within this file only. The wake lock is
  /// acquired only after the user confirms; it and the `_syncing` busy flag
  /// are both reset in `finally`.
  Future<void> _forceDownload() async {
    if (!await WebDavPrivacy.ensure(context, _currentConfig)) return;
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await _confirmForceAction(
      title: l10n.settingsWebDAVForceDownloadConfirmTitle,
      body: l10n.settingsWebDAVForceDownloadConfirmBody,
      confirmLabel: l10n.settingsWebDAVForceDownload,
    );
    if (confirmed != true || !mounted) return;
    setState(() => _syncing = true);
    await SyncWakeLock.acquire();
    SyncResult result;
    try {
      result = await WebDAVService.forceDownload(_currentConfig);
    } finally {
      await SyncWakeLock.release();
      if (mounted) setState(() => _syncing = false);
    }
    if (!mounted) return;
    AutoSyncService.instance.recordSyncResult(result);
    AutoSyncService.instance.notifyLocalDataChangedIfNeeded();
    await _showSyncResult(result);
  }

  /// Purpose: Ask the user to confirm a destructive force upload/download.
  /// Inputs: `title`, `body`, `confirmLabel`.
  /// Returns: `Future<bool?>` — true when confirmed.
  /// Side effects: Opens a modal dialog.
  /// Notes: Internal helper used within this file only.
  Future<bool?> _confirmForceAction({
    required String title,
    required String body,
    required String confirmLabel,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(AppLocalizations.of(ctx)!.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
              foregroundColor: Theme.of(ctx).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(confirmLabel),
          ),
        ],
      ),
    );
  }

  /// Purpose: Map a sync progress snapshot to a localized status line.
  /// Inputs: `l10n`, `progress`.
  /// Returns: `String`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  String _progressText(AppLocalizations l10n, SyncProgress progress) {
    switch (progress.phase) {
      case SyncPhase.connecting:
        return l10n.syncPhaseConnecting;
      case SyncPhase.downloadingData:
        return l10n.syncPhaseDownloadingData(
          progress.detail ?? '',
          progress.current,
          progress.total,
        );
      case SyncPhase.merging:
        return l10n.syncPhaseMerging(progress.detail ?? '');
      case SyncPhase.uploadingData:
        return l10n.syncPhaseUploadingData(progress.detail ?? '');
      case SyncPhase.uploadingImages:
        return l10n.syncPhaseUploadingImages(progress.current, progress.total);
      case SyncPhase.downloadingImages:
        return l10n.syncPhaseDownloadingImages(
          progress.current,
          progress.total,
        );
      case SyncPhase.idle:
      case SyncPhase.done:
      case SyncPhase.error:
        return '';
    }
  }

  /// Purpose: Ask the user to resolve each pending sync conflict, then upload
  /// the resolved data.
  /// Inputs: `result` — the conflicting sync result carrying the pending merge.
  /// Returns: `Future<void>`.
  /// Side effects: Shows one dialog per conflict; on full resolution uploads
  /// the resolved data under the sync wake lock and records the outcome.
  /// Notes: Internal helper used within this file only. Dismissing any
  /// conflict dialog (system back) aborts the whole resolution: nothing is
  /// uploaded, the conflict stays pending in the visible sync status, and no
  /// record is silently resolved to the local version.
  Future<void> _resolveConflicts(SyncResult result) async {
    final pending = result.pending!;
    final resolutions = <String, dynamic>{};

    for (final conflict in pending.allConflicts) {
      if (!mounted) return;
      final chosen = await showDialog<dynamic>(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => _ConflictDialog(conflict: conflict),
      );
      if (chosen == null) {
        // User backed out — abort without uploading; conflict stays pending.
        AutoSyncService.instance.recordSyncResult(result);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                AppLocalizations.of(context)!.settingsWebDAVSyncFailed,
              ),
            ),
          );
        }
        return;
      }
      resolutions[conflict.id] = chosen;
    }

    await SyncWakeLock.acquire();
    bool ok;
    try {
      ok = await WebDAVService.finalizePendingSync(
        _currentConfig,
        pending,
        resolutions,
      );
    } finally {
      await SyncWakeLock.release();
    }
    AutoSyncService.instance.recordFinalizeResult(ok);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            ok
                ? AppLocalizations.of(context)!.settingsWebDAVSyncSuccess
                : AppLocalizations.of(context)!.settingsWebDAVSyncFailed,
          ),
        ),
      );
    }
  }

  /// Purpose: Provide the internal disconnect helper for this file.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: Updates widget state and triggers a rebuild.
  /// Notes: Internal helper used within this file only.
  Future<void> _disconnect() async {
    await WebDAVService.deleteConfig();
    _urlController.clear();
    _userController.clear();
    _passController.clear();
    _pathController.text = '/MyDevice';
    if (mounted) {
      setState(() {
        _isConfigured = false;
        _autoSync = false;
      });
    }
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.settingsWebDAVConfigRemoved,
          ),
        ),
      );
    }
  }

  /// Purpose: Fill nextcloud with predefined values.
  /// Inputs: None.
  /// Returns: `void`.
  /// Side effects: Updates widget state and triggers a rebuild.
  /// Notes: Internal helper used within this file only.
  void _fillNextcloud() {
    _urlController.text =
        'https://your-nextcloud-host/remote.php/dav/files/USERNAME';
    _pathController.text = '/MyDevice';
    setState(() {});
  }

  /// Purpose: Build the current widget subtree for the active UI state.
  /// Inputs: `context`.
  /// Returns: The widget tree for the current state.
  /// Side effects: Creates UI widgets from the current state.
  /// Notes: Keep this method cheap because Flutter may call it often.
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsWebDAVSync), centerTitle: true),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          // Capped at `formMaxWidth` and centred: width only, so a phone is
          // unchanged; binds on a desktop window and never inside the
          // settings detail pane, which is narrower than the cap.
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: formMaxWidth),
                child: ListView(
                  padding: navBarAwarePadding(
                    context,
                    const EdgeInsets.all(16),
                  ),
                  children: [
                    // Presets
                    Wrap(
                      children: [
                        OutlinedButton.icon(
                          onPressed: _fillNextcloud,
                          icon: const Icon(Icons.cloud, size: 18),
                          label: Text(l10n.settingsWebDAVNextcloud),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Server URL
                    if (_privacyStatus == WebDavPrivacyStatus.syncPaused)
                      MyAppsWebDavSyncPausedBanner(
                        message: AppLocalizations.of(
                          context,
                        )!.webdavPrivacyPaused,
                        reviewLabel: AppLocalizations.of(
                          context,
                        )!.webdavPrivacyReview,
                        onReview: _saveConfig,
                      ),
                    MyAppsReplicaPanel(
                      workspace: deviceWorkspace,
                      configured: _isConfigured,
                      busy: _testing || _syncing,
                      config: () => _currentConfig,
                      ensure: WebDavPrivacy.ensure,
                      authorized: WebDavPrivacy.allowed,
                      onChanged: () async {
                        final service = AutoSyncService.instance;
                        service.notifyLocalDataChangedNow();
                        if (mounted) await _loadConfig();
                      },
                      setupLabels: (
                        verify: l10n.replicaVerify,
                        publish: l10n.replicaPublish,
                        install: l10n.replicaInstall,
                        refresh: l10n.replicaRefresh,
                        recheck: l10n.replicaRecheck,
                        busy: l10n.replicaBusy,
                        legacyConflict: l10n.replicaLegacyConflict,
                        legacyUncertain: l10n.replicaLegacyUncertain,
                        localChanged: l10n.replicaLocalChanged,
                        remoteChanged: l10n.replicaRemoteChanged,
                        legacyBusy: l10n.replicaLegacyBusy,
                        legacyEmpty: l10n.replicaLegacyEmpty,
                        reconcile: l10n.replicaReconcile,
                        localReview: l10n.replicaLocalReview,
                        source: l10n.replicaSource,
                      ),
                      errorLabels: (
                        address: l10n.replicaAddress,
                        locked: l10n.replicaLocked,
                        limited: l10n.replicaLimited,
                        quota: l10n.replicaQuota,
                        server: l10n.replicaServer,
                        network: l10n.replicaNetwork,
                      ),
                      labels: (
                        title: l10n.replicaTitle,
                        intro: l10n.replicaIntro,
                        configure: l10n.replicaConfigure,
                        start: l10n.replicaStart,
                        check: l10n.replicaCheck,
                        disclosure: l10n.replicaDisclosure,
                        localSource: l10n.replicaLocalSource,
                        legacySource: l10n.replicaLegacySource,
                        choose: l10n.replicaChoose,
                        join: l10n.replicaJoin,
                        initialize: l10n.replicaInitialize,
                        review: l10n.replicaReview,
                        reviewHint: l10n.replicaReviewHint,
                        activate: l10n.replicaActivate,
                        ready: l10n.replicaReady,
                        pending: l10n.replicaPending,
                        revision: l10n.replicaRevision,
                        conflicts: l10n.replicaConflicts,
                        local: l10n.replicaLocal,
                        cloud: l10n.replicaCloud,
                        absent: l10n.replicaAbsent,
                        apply: l10n.replicaApply,
                        paused: l10n.replicaPaused,
                        approve: l10n.replicaApprove,
                        failure: l10n.replicaFailure,
                        unsupported: l10n.replicaUnsupported,
                        changed: l10n.replicaChanged,
                        denied: l10n.replicaDenied,
                        invalid: l10n.replicaInvalid,
                        reconnect: l10n.replicaReconnect,
                        working: l10n.replicaWorking,
                        cancel: l10n.cancel,
                        module: (name) => switch (name) {
                          'devices' => l10n.backupModuleDevices,
                          'networks' => l10n.backupModuleNetworks,
                          'services' => l10n.backupModuleServices,
                          'datasets' => l10n.backupModuleDatasets,
                          'profile' => l10n.backupModuleProfile,
                          '@images' => l10n.replicaImages,
                          _ => name,
                        },
                      ),
                    ),
                    MyAppsWebDavSettings(
                      urlController: _urlController,
                      usernameController: _userController,
                      passwordController: _passController,
                      pathController: _pathController,
                      urlLabel: l10n.settingsWebDAVServerURL,
                      usernameLabel: l10n.settingsWebDAVUsername,
                      passwordLabel: l10n.settingsWebDAVPassword,
                      pathLabel: l10n.settingsWebDAVRemotePath,
                      pathHint: '/MyDevice',
                    ),
                    const SizedBox(height: 24),

                    // Actions
                    MyAppsWebDavConnectionActions(
                      saveLabel: l10n.save,
                      testLabel: l10n.settingsWebDAVTestConnection,
                      onSave: _saveConfig,
                      onTest: _testConnection,
                      testing: _testing,
                    ),
                    const SizedBox(height: 12),

                    if (_isConfigured) ...[
                      MyAppsWebDavStatus(
                        status: AutoSyncService.instance.status,
                        automatic:
                            _autoSync &&
                            _privacyStatus != WebDavPrivacyStatus.syncPaused,
                        pending: l10n.syncPending,
                        uncertain: l10n.syncUncertain,
                        retry: l10n.syncRetry,
                        conflict: l10n.settingsWebDAVAutoSyncConflict,
                        failed: l10n.settingsWebDAVSyncFailed,
                        lastSuccess: l10n.settingsWebDAVLastSuccess,
                        warnings: l10n.settingsWebDAVSyncImageWarnings,
                      ),
                      ValueListenableBuilder<SyncProgress>(
                        valueListenable: WebDAVService.progress,
                        builder: (context, progress, _) {
                          if (!progress.isRunning) {
                            return const SizedBox.shrink();
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              LinearProgressIndicator(value: progress.fraction),
                              const SizedBox(height: 8),
                              Text(
                                _progressText(l10n, progress),
                                style: theme.textTheme.bodySmall,
                              ),
                              const SizedBox(height: 12),
                            ],
                          );
                        },
                      ),
                      if (deviceWorkspace.state.value?.paused != true)
                        MyAppsWebDavSyncActions(
                          allowForce: deviceWorkspace.state.value == null,
                          syncing: _syncing,
                          syncLabel: l10n.settingsWebDAVSyncNow,
                          syncingLabel: l10n.settingsWebDAVSyncing,
                          uploadLabel: l10n.settingsWebDAVForceUpload,
                          downloadLabel: l10n.settingsWebDAVForceDownload,
                          onSync: _syncNow,
                          onUpload: _forceUpload,
                          onDownload: _forceDownload,
                        ),
                      const SizedBox(height: 12),
                      if (deviceWorkspace.state.value?.paused != true)
                        MyAppsWebDavAutoSync(
                          title: l10n.settingsWebDAVAutoSync,
                          description: l10n.settingsWebDAVAutoSyncDesc,
                          value: _autoSync,
                          onChanged: (v) async {
                            setState(() => _autoSync = v);
                            await _saveConfig();
                            if (mounted) await _loadConfig();
                          },
                        ),
                      const SizedBox(height: 12),
                      MyAppsWebDavDisconnect(
                        onPressed: _disconnect,
                        label: l10n.settingsWebDAVDisconnect,
                      ),
                    ],
                  ],
                ),
              ),
            ),
    );
  }
}

class _ConflictDialog extends StatelessWidget {
  final RecordConflict conflict;

  /// Purpose: Create a conflict dialog instance.
  /// Inputs: None.
  /// Returns: A new `_ConflictDialog` instance.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  const _ConflictDialog({required this.conflict});

  /// Purpose: Extract the modified timestamp from a merge record when present.
  /// Inputs: `record` — a dynamic conflict record (Device/Network/DataSet/...).
  /// Returns: `String?` — the local-time timestamp, or null when unavailable.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only. `NetworkDevice`
  /// assignments intentionally have no `modifiedAt`, so this falls back to
  /// null and the dialog shows the record ID instead.
  static String? _modifiedAtOf(dynamic record) {
    try {
      final value = record.modifiedAt;
      if (value is DateTime) return value.toLocal().toString();
    } catch (_) {
      // Record type has no modifiedAt field.
    }
    return null;
  }

  /// Purpose: Build the current widget subtree for the active UI state.
  /// Inputs: `context`.
  /// Returns: The widget tree for the current state.
  /// Side effects: Creates UI widgets from the current state. Opens or updates routes, dialogs, or other UI flows.
  /// Notes: Keep this method cheap because Flutter may call it often.
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final localModified = _modifiedAtOf(conflict.localRecord);
    final remoteModified = _modifiedAtOf(conflict.remoteRecord);
    return AlertDialog(
      title: Text(l10n.syncConflictTitle(conflict.displayName)),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.syncConflictBody),
            const SizedBox(height: 16),
            Text(
              l10n.syncConflictLocalVersion,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              localModified != null
                  ? l10n.syncConflictModifiedAt(localModified)
                  : l10n.syncConflictRecordId(conflict.id),
            ),
            const SizedBox(height: 12),
            Text(
              l10n.syncConflictRemoteVersion,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              remoteModified != null
                  ? l10n.syncConflictModifiedAt(remoteModified)
                  : l10n.syncConflictRecordId(conflict.id),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(conflict.localRecord),
          child: Text(l10n.syncConflictKeepLocal),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(conflict.remoteRecord),
          child: Text(l10n.syncConflictKeepRemote),
        ),
      ],
    );
  }
}
