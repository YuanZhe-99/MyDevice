import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:myapps_data/myapps_data.dart' show sha256BytesHex;
import 'package:my_device/shared/services/backup_service.dart';
import 'package:path/path.dart' as p;

/// Purpose: Verify timeline capture, compaction and recovery from historical bundles.
/// Inputs: None.
/// Returns: None.
/// Side effects: Creates and deletes files in a temporary directory.
/// Notes: Uses `BackupService.appDirProvider` to isolate all I/O.
void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('backup_test_');
    BackupService.appDirProvider = () async => tempDir;
    BackupService.autoBackupEnabled = false;
    BackupService.retentionDays = 0;
  });

  tearDown(() async {
    BackupService.appDirProvider = null;
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  Future<void> writeData(String name, String json) async {
    await File(p.join(tempDir.path, name)).writeAsString(json);
  }

  Future<void> writeImage(String name, List<int> bytes) async {
    final dir = Directory(p.join(tempDir.path, 'images'));
    if (!await dir.exists()) await dir.create(recursive: true);
    await File(p.join(dir.path, name)).writeAsBytes(bytes);
  }

  Directory blobDir() => Directory(p.join(tempDir.path, 'backups', 'blobs'));

  Future<List<File>> listBlobs() async {
    if (!await blobDir().exists()) return [];
    return blobDir().list().where((e) => e is File).cast<File>().toList();
  }

  Future<void> ageBlobs() async {
    final old = DateTime.now().subtract(const Duration(hours: 1));
    for (final blob in await listBlobs()) {
      await blob.setLastModified(old);
    }
  }

  test(
    'default capture reuses data, merges the oldest point and restores images',
    () async {
      final profile = File(p.join(tempDir.path, 'profile.json'));
      await writeImage('avatar.png', [1, 2, 3]);
      await writeImage('unrelated.png', [7]);
      Future<File> capture(String name) async {
        await profile.writeAsString(
          jsonEncode({'displayName': name, 'avatar': 'images/avatar.png'}),
        );
        return (await BackupService.createBackup())!;
      }

      final a = await capture('A');
      expect(jsonDecode(await a.readAsString())['format'], 3);
      expect((await BackupService.createBackup())!.path, a.path);
      final b = await capture('B');
      expect(jsonDecode(await b.readAsString())['chain'], hasLength(2));
      final timeline = b.parent.parent;
      expect(
        Directory(p.join(timeline.path, 'blobs')).listSync(),
        hasLength(1),
      );
      expect(blobDir().existsSync(), isFalse);
      await BackupService.deleteBackup(a);
      final survivor = (await BackupService.listBackups()).single;
      expect(
        jsonDecode(await survivor.file.readAsString())['chain'],
        hasLength(1),
      );
      expect(
        Directory(p.join(timeline.path, 'packs')).listSync(),
        hasLength(1),
      );
      await profile.delete();
      final avatar = File(p.join(tempDir.path, 'images', 'avatar.png'));
      await avatar.delete();
      expect((await BackupService.restoreBackup(survivor.file)).ok, isTrue);
      expect(jsonDecode(await profile.readAsString())['displayName'], 'B');
      expect(await avatar.readAsBytes(), [1, 2, 3]);
      await BackupService.deleteBackup(survivor.file);
      expect(await BackupService.listBackups(), isEmpty);
    },
  );

  // Supply historical input directly. Production capture never writes this format.
  var serial = 0;
  Future<File> historicalBundle() async {
    final data = await File(
      p.join(tempDir.path, 'device_data.json'),
    ).readAsString();
    final image = File(p.join(tempDir.path, 'images', 'photo1.png'));
    final blob =
        '${sha256BytesHex(await image.readAsBytes())}${p.extension(image.path)}';
    await blobDir().create(recursive: true);
    await image.copy(p.join(blobDir().path, blob));
    final bundle = File(
      p.join(
        blobDir().parent.path,
        'backup_20240101_1200${(++serial).toString().padLeft(2, '0')}.json',
      ),
    );
    return bundle.writeAsString(
      jsonEncode({
        '_backupFormat': 2,
        'device_data.json': data,
        '_imageRefs': {'images/photo1.png': blob},
      }),
    );
  }

  group('historical blob bundles', () {
    test('blob is deleted only when no backup references it', () async {
      await writeData('device_data.json', '{"devices": []}');
      await writeImage('photo1.png', [1, 2, 3, 4]);
      final b1 = await historicalBundle();
      final b2 = await historicalBundle();
      await ageBlobs();

      await BackupService.deleteBackup(b1);
      expect((await listBlobs()).length, 1);

      await BackupService.deleteBackup(b2);
      expect((await listBlobs()).length, 0);
    });

    test('images restore only when the images module is selected', () async {
      await writeData('device_data.json', '{"devices": []}');
      await writeImage('photo1.png', [1, 2, 3, 4]);
      final b1 = await historicalBundle();

      await File(p.join(tempDir.path, 'images', 'photo1.png')).delete();

      var result = await BackupService.restoreBackup(
        b1,
        moduleKeys: {'devices'},
      );
      expect(result.ok, isTrue);
      expect(
        await File(p.join(tempDir.path, 'images', 'photo1.png')).exists(),
        isFalse,
      );

      result = await BackupService.restoreBackup(
        b1,
        moduleKeys: {'devices', 'images'},
      );
      expect(result.ok, isTrue);
      expect(result.wroteAnything, isTrue);
      expect(result.missingImages, 0);
      expect(
        await File(p.join(tempDir.path, 'images', 'photo1.png')).readAsBytes(),
        [1, 2, 3, 4],
      );
    });

    test(
      'restore reports missing blobs instead of dropping them silently',
      () async {
        await writeData('device_data.json', '{"devices": []}');
        await writeImage('photo1.png', [1, 2, 3, 4]);
        final b1 = await historicalBundle();

        // Simulate an incomplete blob store, e.g. a bundle copied to another
        // machine without backups/blobs/.
        for (final blob in await listBlobs()) {
          await blob.delete();
        }
        await File(p.join(tempDir.path, 'images', 'photo1.png')).delete();

        final result = await BackupService.restoreBackup(
          b1,
          moduleKeys: {'devices', 'images'},
        );
        expect(result.ok, isTrue);
        expect(result.missingImages, 1);
        expect(
          await File(p.join(tempDir.path, 'images', 'photo1.png')).exists(),
          isFalse,
        );
      },
    );
  });

  group('legacy v1 bundles', () {
    test(
      'bare-basename inline images restore and traversal is rejected',
      () async {
        final legacy = {
          'device_data.json': '{"devices": []}',
          '_images': {
            'legacy.png': base64Encode([7, 7, 7]),
            '..\\escape.txt': base64Encode([1]),
            'nested/inner.png': base64Encode([2]),
          },
        };
        final backupDirPath = Directory(p.join(tempDir.path, 'backups'));
        await backupDirPath.create(recursive: true);
        final file = File(
          p.join(backupDirPath.path, 'backup_20240101_120000.json'),
        );
        await file.writeAsString(jsonEncode(legacy));

        final result = await BackupService.restoreBackup(file);
        expect(result.ok, isTrue);
        expect(
          await File(p.join(tempDir.path, 'images', 'legacy.png')).exists(),
          isTrue,
        );
        expect(
          await File(p.join(tempDir.path, 'escape.txt')).exists(),
          isFalse,
        );
        expect(
          await File(p.join(tempDir.path, 'images', 'inner.png')).exists(),
          isFalse,
        );
      },
    );

    test('invalid module JSON aborts restore without writing', () async {
      await writeData('device_data.json', '{"devices": []}');
      final backupDirPath = Directory(p.join(tempDir.path, 'backups'));
      await backupDirPath.create(recursive: true);
      final file = File(
        p.join(backupDirPath.path, 'backup_20240101_120001.json'),
      );
      await file.writeAsString(
        jsonEncode({'device_data.json': 'not valid json'}),
      );

      final result = await BackupService.restoreBackup(file);
      expect(result.ok, isFalse);
      expect(result.wroteAnything, isFalse);
      expect(
        await File(p.join(tempDir.path, 'device_data.json')).readAsString(),
        '{"devices": []}',
      );
    });
  });

  group('listBackups', () {
    test('marks unparseable bundles as corrupt', () async {
      await writeData('device_data.json', '{"devices": []}');
      await BackupService.createBackup();
      final corrupt = File(
        p.join(tempDir.path, 'backups', 'backup_20200101_000000.json'),
      );
      await corrupt.writeAsString('{truncated');

      final backups = await BackupService.listBackups();
      expect(backups.length, 2);
      expect(
        backups.singleWhere((b) => b.file.path == corrupt.path).corrupt,
        isTrue,
      );
    });
  });

  group('getBackupModules', () {
    test('reports the synthetic images module for both formats', () async {
      await writeData('device_data.json', '{"devices": []}');
      await writeImage('photo1.png', [1, 2, 3]);
      final v2 = await historicalBundle();
      expect(
        await BackupService.getBackupModules(v2),
        containsAll(['devices', 'images']),
      );

      final legacyFile = File(
        p.join(tempDir.path, 'backups', 'backup_20240101_120000.json'),
      );
      await legacyFile.writeAsString(
        jsonEncode({
          'device_data.json': '{"devices": []}',
          '_images': {
            'a.png': base64Encode([1]),
          },
        }),
      );
      expect(
        await BackupService.getBackupModules(legacyFile),
        containsAll(['devices', 'images']),
      );
    });
  });
}
