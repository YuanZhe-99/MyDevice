import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/services/auto_sync_service.dart';
import '../../../shared/utils/detail_layout.dart';
import '../../devices/models/device.dart';
import '../../devices/services/device_storage.dart';
import '../../devices/widgets/storage_health_label.dart';
import '../models/dataset.dart';
import '../services/dataset_placement.dart';
import '../services/dataset_storage.dart';

/// Common emoji options for quick pick.
const _emojiOptions = [
  '📁',
  '💾',
  '🎵',
  '🎬',
  '📷',
  '📚',
  '🎮',
  '💻',
  '📦',
  '🗂️',
  '🔒',
  '☁️',
  '📝',
  '🎨',
  '🏠',
  '🔧',
];

class DataSetEditPage extends StatefulWidget {
  final DataSet? dataSet;

  /// Purpose: Create a data set edit page instance.
  /// Inputs: None.
  /// Returns: A new `DataSetEditPage` instance.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  const DataSetEditPage({super.key, this.dataSet});

  /// Purpose: Create the mutable state object for this widget.
  /// Inputs: None.
  /// Returns: A new `State` instance.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  @override
  State<DataSetEditPage> createState() => _DataSetEditPageState();
}

class _DataSetEditPageState extends State<DataSetEditPage> {
  /// Purpose: Build one tickable place of a device.
  /// Inputs: `context`, `l10n`, `device`, `place`, `selected` — the device's
  /// ticked place keys.
  /// Returns: A `CheckboxListTile` keyed `dataset-place-<deviceId>-<key>`.
  /// Side effects: Toggling updates `_selectedStorages`.
  /// Notes: Internal helper of [_buildStorageChildren].
  Widget _buildPlaceTile(
    BuildContext context,
    AppLocalizations l10n,
    Device device,
    StoragePlace place,
    Set<String> selected,
  ) {
    final cs = Theme.of(context).colorScheme;
    final health = place.health;
    final String? state = switch (health) {
      PlaceHealth.ok => null,
      PlaceHealth.degraded => l10n.storageArrayDegraded,
      PlaceHealth.unavailable =>
        place.isArray
            ? l10n.storageArrayUnavailable
            : storageHealthLabel(
                l10n,
                device.storage[place.storageIndex!].status,
              ),
    };
    final subtitle = [
      if (place.isArray)
        l10n.storageArraySummary(
          place.array!.level.displayName,
          place.memberIndices.length,
        ),
      ?state,
    ];
    return CheckboxListTile(
      key: ValueKey('dataset-place-${device.id}-${place.key}'),
      value: selected.contains(place.key),
      secondary: Icon(
        health != PlaceHealth.ok
            ? Icons.error_outline
            : place.isArray
            ? Icons.layers
            : Icons.storage,
        color: health != PlaceHealth.ok ? cs.error : null,
      ),
      title: Text(placeLabel(place, l10n.dataSetStorageFallback)),
      subtitle: subtitle.isEmpty
          ? null
          : Text(
              subtitle.join(' · '),
              style: state == null ? null : TextStyle(color: cs.error),
            ),
      dense: true,
      onChanged: (val) {
        setState(() {
          final set = _selectedStorages.putIfAbsent(device.id, () => {});
          if (val == true) {
            set.add(place.key);
          } else {
            set.remove(place.key);
          }
        });
      },
    );
  }

  final _nameController = TextEditingController();
  String _emoji = '📁';

  /// deviceId → set of selected place keys ([StoragePlace.key]: a slot
  /// index as text, or `a:<arrayId>`).
  final Map<String, Set<String>> _selectedStorages = {};

  List<Device> _devices = [];
  bool _loading = true;

  /// Purpose: Provide the internal is editing helper for this file.
  /// Inputs: None.
  /// Returns: `bool`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  bool get _isEditing => widget.dataSet != null;

  /// Purpose: Initialize listeners, controllers, and first-load work for this state object.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: Registers listeners and may kick off asynchronous loading.
  /// Notes: Guard any post-await UI updates with `mounted` when needed.
  @override
  void initState() {
    super.initState();
    if (_isEditing) {
      _nameController.text = widget.dataSet!.name;
      _emoji = widget.dataSet!.emoji;
      for (final link in widget.dataSet!.storageLinks) {
        _selectedStorages[link.deviceId] = {
          for (final i in link.storageIndices) '$i',
          for (final id in link.arrayIds) 'a:$id',
        };
      }
    }
    _loadDevices();
  }

  /// Purpose: Load devices into the current workflow or state.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: Updates widget state and triggers a rebuild.
  /// Notes: Internal helper used within this file only.
  Future<void> _loadDevices() async {
    final data = await DeviceStorage.load();
    if (!mounted) return;
    setState(() {
      _devices = data.devices
          .where((d) => d.isInService && d.storage.isNotEmpty)
          .toList();
      _loading = false;
    });
  }

  /// Purpose: Save the relevant data to the relevant storage or service layer.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Future<void> _save() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;

    final links = <DataSetStorageLink>[];
    final existingLinks = {
      for (final link
          in widget.dataSet?.storageLinks ?? const <DataSetStorageLink>[])
        link.deviceId: link,
    };
    for (final entry in _selectedStorages.entries) {
      final link = DataSetStorageLink(
        deviceId: entry.key,
        storageIndices: [
          for (final k in entry.value)
            if (int.tryParse(k) != null) int.parse(k),
        ]..sort(),
        arrayIds: [
          for (final k in entry.value)
            if (k.startsWith('a:')) k.substring(2),
        ]..sort(),
        extraJson: existingLinks[entry.key]?.extraJson ?? const {},
      );
      if (!link.isEmpty) links.add(link);
    }

    final ds =
        (_isEditing ? widget.dataSet! : DataSet(name: name, emoji: _emoji))
            .copyWith(name: name, emoji: _emoji, storageLinks: links);

    await DataSetStorage.addOrUpdate(ds);
    AutoSyncService.instance.notifySaved();
    if (mounted) Navigator.pop(context, true);
  }

  /// Purpose: Pick emoji from user-provided input.
  /// Inputs: None.
  /// Returns: `void`.
  /// Side effects: Updates widget state and triggers a rebuild.
  /// Notes: Internal helper used within this file only.
  void _pickEmoji() async {
    final picked = await showDialog<String>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(AppLocalizations.of(context)!.dataSetEmoji),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _emojiOptions.map((e) {
                return InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => Navigator.pop(ctx, e),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(e, style: const TextStyle(fontSize: 28)),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
    if (picked != null) setState(() => _emoji = picked);
  }

  /// Purpose: Release listeners, controllers, and other owned resources.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: Releases owned resources and unregisters listeners.
  /// Notes: Call the superclass implementation in the expected lifecycle order.
  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  /// Purpose: Build the current widget subtree for the active UI state.
  /// Inputs: `context`.
  /// Returns: The widget tree for the current state.
  /// Side effects: Creates UI widgets from the current state.
  /// Notes: Keep this method cheap because Flutter may call it often.
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? l10n.editDataSet : l10n.addDataSet),
        actions: [TextButton(onPressed: _save, child: Text(l10n.save))],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _buildBody(context, l10n),
    );
  }

  /// Purpose: Build the page body in whichever layout the window calls for.
  /// Inputs: `context`, `l10n`.
  /// Returns: `Widget`.
  /// Side effects: None beyond building widgets.
  /// Notes: Internal helper used within this file only. A fixed left pane
  /// like the device edit page's, but with no arithmetic to do: the emoji
  /// tile and name field row is 88 dp with its padding, far under the 424 a
  /// pane has at the 480 dp split floor. It still sits in a scroll view with
  /// the pane's height as its minimum, as the soft-keyboard fallback. The
  /// storage checklist scrolls on the right. Pushed above the shell: the
  /// body width is the raw window.
  Widget _buildBody(BuildContext context, AppLocalizations l10n) {
    final screen = MediaQuery.sizeOf(context);
    final header = _buildHeaderRow(context, l10n);
    final storage = _buildStorageChildren(context, l10n);
    if (!useDetailTwoPane(screen.width, screen.height)) {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [header, const SizedBox(height: 24), ...storage],
      );
    }
    return LayoutBuilder(
      builder: (context, constraints) => Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: editFormLeftPaneWidth(constraints.maxWidth),
            child: LayoutBuilder(
              builder: (context, pane) => SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: pane.maxHeight),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: header,
                  ),
                ),
              ),
            ),
          ),
          const VerticalDivider(width: 1),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: storage,
            ),
          ),
        ],
      ),
    );
  }

  /// Purpose: Build the emoji tile and name field row.
  /// Inputs: `context`, `l10n`.
  /// Returns: `Widget`.
  /// Side effects: None beyond building widgets.
  /// Notes: Internal helper used within this file only. Extracted from
  /// `build` unchanged so both layouts share it.
  Widget _buildHeaderRow(BuildContext context, AppLocalizations l10n) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: _pickEmoji,
          child: Container(
            width: 56,
            height: 56,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(_emoji, style: const TextStyle(fontSize: 28)),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: TextField(
            controller: _nameController,
            decoration: InputDecoration(
              labelText: l10n.dataSetName,
              border: const OutlineInputBorder(),
            ),
          ),
        ),
      ],
    );
  }

  /// Purpose: Build the storage selection: its heading, the note that every
  /// ticked storage holds a full copy, the empty-state text, and one card of
  /// checkboxes per device.
  /// Inputs: `context`, `l10n`.
  /// Returns: `List<Widget>` ready to spread into a `ListView`.
  /// Side effects: None beyond building widgets.
  /// Notes: Internal helper used within this file only. Extracted from
  /// `build` so both layouts share it. A device lists its places as
  /// [devicePlaces] orders them — RAID arrays (layers icon, summary
  /// subtitle), then slots in no array — plus any array member this data
  /// set still links directly. A failed or offline drive, or a degraded or
  /// lost array, shows its state in the error colour but stays tickable.
  List<Widget> _buildStorageChildren(
    BuildContext context,
    AppLocalizations l10n,
  ) {
    return [
      // ── Storage selection ──
      Text(
        l10n.dataSetStorages,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
      const SizedBox(height: 4),
      Text(
        l10n.dataSetStoragesHint,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
      const SizedBox(height: 8),
      if (_devices.isEmpty)
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            l10n.dataSetNoDeviceStorages,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ..._devices.map((device) {
        final selected = _selectedStorages[device.id] ?? {};
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Text(
                  device.name,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              for (final place in [
                ...devicePlaces(device),
                for (var i = 0; i < device.storage.length; i++)
                  if (selected.contains('$i') &&
                      !devicePlaces(device).any((p) => p.key == '$i'))
                    StoragePlace.slot(device, i),
              ])
                _buildPlaceTile(context, l10n, device, place, selected),
            ],
          ),
        );
      }),
    ];
  }
}
