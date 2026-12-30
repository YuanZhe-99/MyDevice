import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/utils/adaptive_layout.dart';

class LicensePage extends StatelessWidget {
  /// Purpose: Create a license page instance.
  /// Inputs: None.
  /// Returns: A new `LicensePage` instance.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  const LicensePage({super.key});

  /// Purpose: Build the current widget subtree for the active UI state.
  /// Inputs: `context`.
  /// Returns: The widget tree for the current state.
  /// Side effects: Creates UI widgets from the current state.
  /// Notes: Keep this method cheap because Flutter may call it often.
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsLicense)),
      // Prose is capped at `readingMaxWidth` and centred: width only, so a
      // phone is unchanged and a desktop window keeps a readable measure.
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: readingMaxWidth),
          child: SingleChildScrollView(
            padding: navBarAwarePadding(context, const EdgeInsets.all(16)),
            child: SelectableText(
              _licenseText,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ),
      ),
    );
  }

  static const _licenseText = '''MyDevice - Copyright (C) 2026 yuanzhe

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
GNU General Public License for more details.

MyApps-AI (myapps_ai, myapps_ai_platform, myapps_ai_ui)
GNU GPL version 3. Source: https://github.com/YuanZhe-99/MyApps-AI

Local model runtime: llama.cpp (MIT), https://github.com/ggml-org/llama.cpp
Model artifacts (downloaded only on request): Qwen3.5 0.8B/2B (Alibaba Cloud,
Apache-2.0; GGUF by bartowski), Gemma 4 E2B (Google, Apache-2.0).
Apache-2.0: https://www.apache.org/licenses/LICENSE-2.0
Catalog provenance, revisions and checksums: MyApps-AI llama model catalog.

License: https://www.gnu.org/licenses/gpl-3.0.html

MyApps-UI (myapps_ui, myapps_adaptive, myapps_profile)
Copyright (C) 2026 yuanzhe and contributors. GNU GPL version 3.
Source: https://github.com/YuanZhe-99/MyApps-UI
License: https://www.gnu.org/licenses/gpl-3.0.html

You should have received a copy of the GNU General Public License
along with this program. If not, see <https://www.gnu.org/licenses/>.

---

GNU GENERAL PUBLIC LICENSE
Version 3, 29 June 2007

Copyright (C) 2007 Free Software Foundation, Inc. <https://fsf.org/>
Everyone is permitted to copy and distribute verbatim copies of this
license document, but changing it is not allowed.

The full license text is available at:
https://www.gnu.org/licenses/gpl-3.0.html

Key points:
- You may use, copy, modify, and distribute this software.
- Any distributed or modified version must also be released under
  GPLv3 with source code available.
- You may NOT incorporate this software into proprietary programs.
- There is NO WARRANTY for this software.

---

Simplified/Traditional Chinese conversion tables (used by the optional
on-device AI insight cards) are derived from OpenCC
(https://github.com/BYVoid/OpenCC), Copyright (c) Carbo Kuo and contributors,
licensed under the Apache License, Version 2.0. You may obtain a copy of the
License at http://www.apache.org/licenses/LICENSE-2.0.

---

Bundled images (device thumbnails, brand logos, service icons) are not
part of the GPL-3.0 source. Each file's source, author and license is
listed in assets/device_images/SOURCES.md, assets/logos/SOURCES.md and
assets/service_icons/SOURCES.md in the source repository
(https://github.com/YuanZhe-99/MyDevice). Freely licensed photos keep their
Creative Commons or public-domain terms; the authors are credited there.
Some device thumbnails are manufacturers' product images (Apple, Microsoft,
ASUS, Intel, Razer, Samsung) that are not freely licensed; they are
included only to identify the device and will be removed if the copyright
holder asks.

All product names, logos and brands are trademarks of their respective
owners. They are used only to identify devices, chips and services; their
use implies no affiliation with or endorsement by the owners.''';
}
