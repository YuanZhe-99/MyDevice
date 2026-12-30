import 'dart:io';

import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:launch_at_startup/launch_at_startup.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'app/app.dart';
import 'features/ai/services/on_device_ai_service.dart';
import 'features/devices/services/exchange_rate_service.dart';
import 'shared/services/auto_sync_service.dart';
import 'shared/services/backup_service.dart';
import 'shared/services/local_api_server.dart';
import 'shared/services/tray_service.dart';

/// Purpose: Initialize startup services and launch the app entry point.
/// Inputs: None.
/// Returns: None.
/// Side effects: Starts the Flutter widget tree. Touches platform integration state.
/// Notes: None.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Setup launch-at-startup on desktop platforms
  if (!kIsWeb && (Platform.isWindows || Platform.isMacOS || Platform.isLinux)) {
    final packageInfo = await PackageInfo.fromPlatform();
    launchAtStartup.setup(
      appName: packageInfo.appName,
      appPath: Platform.resolvedExecutable,
    );
  }

  // Start local HTTP API server if enabled (desktop only)
  if (!kIsWeb && (Platform.isWindows || Platform.isMacOS || Platform.isLinux)) {
    await LocalApiServer.start();
  }

  // Initialise system tray on desktop platforms
  if (!kIsWeb && (Platform.isWindows || Platform.isMacOS || Platform.isLinux)) {
    await TrayService.instance.init();
  }

  // Run auto-backup if enabled (once per day, fire-and-forget)
  BackupService.runAutoBackupIfNeeded();

  // Refresh exchange rates daily when the user enabled automatic updates.
  DeviceExchangeRateService.refreshIfNeeded();

  // Start auto-sync lifecycle observer
  AutoSyncService.instance.start();
  OnDeviceAiService.instance.start();

  runApp(
    DevicePreview(
      enabled: kDebugMode,
      builder: (_) => const ProviderScope(child: MyDeviceApp()),
    ),
  );
}
