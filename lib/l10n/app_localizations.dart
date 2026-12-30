import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ja'),
    Locale('zh'),
    Locale('zh', 'TW'),
  ];

  /// No description provided for @aiLocalPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Local AI models: You can explicitly download Qwen3.5 0.8B/2B or Gemma 4 E2B (4-bit) from Hugging Face, or, after a warning, a GGUF model you choose from a Hugging Face repository. Listing a repository, reading the start of a file and downloading reveal your IP address to Hugging Face, but send no app records. Files are checked against a SHA-256 pinned to a repository commit and remain on this device, excluded from sync, backups and ZIP exports. Inference runs on your device\'s processor, on its GPU only if you turn that on, and sends no prompts to a server. Removing files keeps existing generated content. Models are never downloaded automatically.'**
  String get aiLocalPrivacyPolicy;

  /// No description provided for @webdavPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'WebDAV privacy notice'**
  String get webdavPrivacyTitle;

  /// No description provided for @webdavPrivacyIntro.
  ///
  /// In en, this message translates to:
  /// **'Review what will be sent before enabling synchronization.'**
  String get webdavPrivacyIntro;

  /// No description provided for @webdavPrivacyData.
  ///
  /// In en, this message translates to:
  /// **'Synchronized data'**
  String get webdavPrivacyData;

  /// No description provided for @webdavPrivacyOptional.
  ///
  /// In en, this message translates to:
  /// **'Referenced images'**
  String get webdavPrivacyOptional;

  /// No description provided for @webdavPrivacyDestination.
  ///
  /// In en, this message translates to:
  /// **'Your configured server'**
  String get webdavPrivacyDestination;

  /// No description provided for @webdavPrivacyEncryption.
  ///
  /// In en, this message translates to:
  /// **'Storage on the server'**
  String get webdavPrivacyEncryption;

  /// No description provided for @webdavPrivacyTransport.
  ///
  /// In en, this message translates to:
  /// **'Connection security'**
  String get webdavPrivacyTransport;

  /// No description provided for @webdavPrivacyHttps.
  ///
  /// In en, this message translates to:
  /// **'HTTPS encrypts data in transit. Server administrators can still read stored data.'**
  String get webdavPrivacyHttps;

  /// No description provided for @webdavPrivacyHttp.
  ///
  /// In en, this message translates to:
  /// **'HTTP does not encrypt the connection. Data and credentials may be exposed; a private network alone does not provide encryption.'**
  String get webdavPrivacyHttp;

  /// No description provided for @webdavPrivacyNoThirdParties.
  ///
  /// In en, this message translates to:
  /// **'Sync sends data only to your configured WebDAV server.'**
  String get webdavPrivacyNoThirdParties;

  /// No description provided for @webdavPrivacyConfirm.
  ///
  /// In en, this message translates to:
  /// **'I understand; continue'**
  String get webdavPrivacyConfirm;

  /// No description provided for @webdavPrivacyInventory.
  ///
  /// In en, this message translates to:
  /// **'Devices, networks, datasets, services and profile'**
  String get webdavPrivacyInventory;

  /// No description provided for @webdavPrivacyImages.
  ///
  /// In en, this message translates to:
  /// **'Referenced photos and profile avatar'**
  String get webdavPrivacyImages;

  /// No description provided for @webdavPrivacyPlaintext.
  ///
  /// In en, this message translates to:
  /// **'JSON records and images are stored without application-level encryption. Server access determines who can read them.'**
  String get webdavPrivacyPlaintext;

  /// No description provided for @webdavPrivacyPaused.
  ///
  /// In en, this message translates to:
  /// **'Sync is paused until you review the privacy notice on this device.'**
  String get webdavPrivacyPaused;

  /// No description provided for @webdavPrivacyReview.
  ///
  /// In en, this message translates to:
  /// **'Review notice'**
  String get webdavPrivacyReview;

  /// No description provided for @aiSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'AI source and model'**
  String get aiSourceTitle;

  /// No description provided for @aiSourceAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic (system AI)'**
  String get aiSourceAuto;

  /// No description provided for @aiSourceSystem.
  ///
  /// In en, this message translates to:
  /// **'System AI'**
  String get aiSourceSystem;

  /// No description provided for @aiSourceNeedsPreparation.
  ///
  /// In en, this message translates to:
  /// **'Prepare the model before use'**
  String get aiSourceNeedsPreparation;

  /// No description provided for @aiLocalModels.
  ///
  /// In en, this message translates to:
  /// **'Local models'**
  String get aiLocalModels;

  /// No description provided for @aiModelInstalled.
  ///
  /// In en, this message translates to:
  /// **'Installed'**
  String get aiModelInstalled;

  /// No description provided for @aiModelDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading'**
  String get aiModelDownloading;

  /// No description provided for @aiModelVerifying.
  ///
  /// In en, this message translates to:
  /// **'Verifying'**
  String get aiModelVerifying;

  /// No description provided for @aiModelFailed.
  ///
  /// In en, this message translates to:
  /// **'Model operation failed. Check storage and connection, then retry.'**
  String get aiModelFailed;

  /// No description provided for @aiModelNotInstalled.
  ///
  /// In en, this message translates to:
  /// **'Not installed'**
  String get aiModelNotInstalled;

  /// No description provided for @aiModelVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get aiModelVerify;

  /// No description provided for @aiModelRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove model files'**
  String get aiModelRemove;

  /// No description provided for @aiModelRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'Only downloaded model files are removed. Model records and generated history are kept.'**
  String get aiModelRemoveBody;

  /// No description provided for @aiSourceClearBody.
  ///
  /// In en, this message translates to:
  /// **'The AI source has changed. Clear content generated by the previous source? Keeping it preserves existing content.'**
  String get aiSourceClearBody;

  /// No description provided for @aiSourceKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep existing content'**
  String get aiSourceKeep;

  /// No description provided for @aiActionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get aiActionCancel;

  /// No description provided for @networkImportReassign.
  ///
  /// In en, this message translates to:
  /// **'This node will move from its previous device to the selected device. The previous device stays in inventory.'**
  String get networkImportReassign;

  /// No description provided for @networkImportTarget.
  ///
  /// In en, this message translates to:
  /// **'Corresponding device'**
  String get networkImportTarget;

  /// No description provided for @networkImportDeviceName.
  ///
  /// In en, this message translates to:
  /// **'Device name'**
  String get networkImportDeviceName;

  /// No description provided for @networkImportCategory.
  ///
  /// In en, this message translates to:
  /// **'Device category'**
  String get networkImportCategory;

  /// No description provided for @networkImportChanges.
  ///
  /// In en, this message translates to:
  /// **'Choose changes to apply'**
  String get networkImportChanges;

  /// No description provided for @networkImportKeepHint.
  ///
  /// In en, this message translates to:
  /// **'Unchecked fields keep existing values. Device ID identifies the node. Review automatic matches before saving.'**
  String get networkImportKeepHint;

  /// No description provided for @networkImportEmpty.
  ///
  /// In en, this message translates to:
  /// **'Empty'**
  String get networkImportEmpty;

  /// No description provided for @networkImportSkipAll.
  ///
  /// In en, this message translates to:
  /// **'Skip all'**
  String get networkImportSkipAll;

  /// No description provided for @networkImportAutoMatch.
  ///
  /// In en, this message translates to:
  /// **'Restore automatic matches'**
  String get networkImportAutoMatch;

  /// No description provided for @networkImportMatchId.
  ///
  /// In en, this message translates to:
  /// **'Matched by node ID'**
  String get networkImportMatchId;

  /// No description provided for @networkImportMatchName.
  ///
  /// In en, this message translates to:
  /// **'Matched by exact name'**
  String get networkImportMatchName;

  /// No description provided for @networkImportMatchNormalized.
  ///
  /// In en, this message translates to:
  /// **'Matched by name ignoring separators'**
  String get networkImportMatchNormalized;

  /// No description provided for @networkImportNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No match — choose a device or create one'**
  String get networkImportNoMatch;

  /// No description provided for @networkImportAmbiguous.
  ///
  /// In en, this message translates to:
  /// **'Multiple candidates — choose a device'**
  String get networkImportAmbiguous;

  /// No description provided for @networkImportDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Multiple rows target this device; adjust the selection'**
  String get networkImportDuplicate;

  /// No description provided for @hardwareIntegrated.
  ///
  /// In en, this message translates to:
  /// **'Integrated'**
  String get hardwareIntegrated;

  /// No description provided for @hardwareDiscrete.
  ///
  /// In en, this message translates to:
  /// **'Discrete'**
  String get hardwareDiscrete;

  /// No description provided for @hardwareExternal.
  ///
  /// In en, this message translates to:
  /// **'External'**
  String get hardwareExternal;

  /// No description provided for @hardwareBuiltIn.
  ///
  /// In en, this message translates to:
  /// **'Built-in'**
  String get hardwareBuiltIn;

  /// No description provided for @hardwareInner.
  ///
  /// In en, this message translates to:
  /// **'Inner screen'**
  String get hardwareInner;

  /// No description provided for @hardwareOuter.
  ///
  /// In en, this message translates to:
  /// **'Outer screen'**
  String get hardwareOuter;

  /// No description provided for @hardwareUnspecified.
  ///
  /// In en, this message translates to:
  /// **'Unspecified'**
  String get hardwareUnspecified;

  /// No description provided for @hardwareDisplays.
  ///
  /// In en, this message translates to:
  /// **'Displays'**
  String get hardwareDisplays;

  /// No description provided for @hardwareMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get hardwareMoveUp;

  /// No description provided for @hardwareKind.
  ///
  /// In en, this message translates to:
  /// **'GPU type'**
  String get hardwareKind;

  /// No description provided for @hardwareRole.
  ///
  /// In en, this message translates to:
  /// **'Display role'**
  String get hardwareRole;

  /// No description provided for @hardwareDisplayName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get hardwareDisplayName;

  /// No description provided for @hardwareRefreshRate.
  ///
  /// In en, this message translates to:
  /// **'Refresh rate (Hz)'**
  String get hardwareRefreshRate;

  /// No description provided for @hardwareAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get hardwareAdd;

  /// No description provided for @hardwareNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get hardwareNotes;

  /// No description provided for @networkImportCsv.
  ///
  /// In en, this message translates to:
  /// **'Import Tailscale CSV'**
  String get networkImportCsv;

  /// No description provided for @networkImportPreview.
  ///
  /// In en, this message translates to:
  /// **'Review each row and choose an existing device, create a device, or skip. Existing device specifications are preserved. If saving partially fails, retry here to reuse the same device IDs.'**
  String get networkImportPreview;

  /// No description provided for @networkImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Operation failed'**
  String get networkImportFailed;

  /// No description provided for @networkImportSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get networkImportSkip;

  /// No description provided for @networkImportNew.
  ///
  /// In en, this message translates to:
  /// **'Create device'**
  String get networkImportNew;

  /// No description provided for @networkImportUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get networkImportUpdate;

  /// No description provided for @networkImportDetails.
  ///
  /// In en, this message translates to:
  /// **'Imported details'**
  String get networkImportDetails;

  /// No description provided for @networkConfigRead.
  ///
  /// In en, this message translates to:
  /// **'Read file'**
  String get networkConfigRead;

  /// No description provided for @networkConfigExport.
  ///
  /// In en, this message translates to:
  /// **'Export file'**
  String get networkConfigExport;

  /// No description provided for @networkConfigCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get networkConfigCopy;

  /// No description provided for @networkConfigText.
  ///
  /// In en, this message translates to:
  /// **'Configuration text'**
  String get networkConfigText;

  /// No description provided for @networkConfigRecorded.
  ///
  /// In en, this message translates to:
  /// **'Configuration recorded'**
  String get networkConfigRecorded;

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'MyDevice!!!!!'**
  String get appTitle;

  /// No description provided for @navDevices.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get navDevices;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @deviceCategoryDesktop.
  ///
  /// In en, this message translates to:
  /// **'Desktop'**
  String get deviceCategoryDesktop;

  /// No description provided for @deviceCategoryLaptop.
  ///
  /// In en, this message translates to:
  /// **'Laptop'**
  String get deviceCategoryLaptop;

  /// No description provided for @deviceCategoryPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get deviceCategoryPhone;

  /// No description provided for @deviceCategoryTablet.
  ///
  /// In en, this message translates to:
  /// **'Tablet'**
  String get deviceCategoryTablet;

  /// No description provided for @deviceCategoryHeadphone.
  ///
  /// In en, this message translates to:
  /// **'Headphone'**
  String get deviceCategoryHeadphone;

  /// No description provided for @deviceCategoryWatch.
  ///
  /// In en, this message translates to:
  /// **'Watch'**
  String get deviceCategoryWatch;

  /// No description provided for @deviceCategoryRouter.
  ///
  /// In en, this message translates to:
  /// **'Router'**
  String get deviceCategoryRouter;

  /// No description provided for @deviceCategoryGameConsole.
  ///
  /// In en, this message translates to:
  /// **'Game Console'**
  String get deviceCategoryGameConsole;

  /// No description provided for @deviceCategoryVps.
  ///
  /// In en, this message translates to:
  /// **'VPS'**
  String get deviceCategoryVps;

  /// No description provided for @deviceCategoryDevBoard.
  ///
  /// In en, this message translates to:
  /// **'Dev Board'**
  String get deviceCategoryDevBoard;

  /// No description provided for @deviceCategoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get deviceCategoryOther;

  /// No description provided for @deviceName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get deviceName;

  /// No description provided for @deviceBrand.
  ///
  /// In en, this message translates to:
  /// **'Brand'**
  String get deviceBrand;

  /// No description provided for @deviceModel.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get deviceModel;

  /// No description provided for @deviceCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get deviceCategory;

  /// No description provided for @devicePurchaseDate.
  ///
  /// In en, this message translates to:
  /// **'Purchase Date'**
  String get devicePurchaseDate;

  /// No description provided for @deviceReleaseDate.
  ///
  /// In en, this message translates to:
  /// **'Release Date'**
  String get deviceReleaseDate;

  /// No description provided for @deviceNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get deviceNotes;

  /// No description provided for @deviceLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get deviceLocation;

  /// No description provided for @mapPickLocation.
  ///
  /// In en, this message translates to:
  /// **'Pick Location'**
  String get mapPickLocation;

  /// No description provided for @mapSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search location…'**
  String get mapSearchHint;

  /// No description provided for @cpuInfo.
  ///
  /// In en, this message translates to:
  /// **'CPU'**
  String get cpuInfo;

  /// No description provided for @cpuModel.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get cpuModel;

  /// No description provided for @cpuArchitecture.
  ///
  /// In en, this message translates to:
  /// **'Architecture'**
  String get cpuArchitecture;

  /// No description provided for @cpuFrequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get cpuFrequency;

  /// No description provided for @cpuPCores.
  ///
  /// In en, this message translates to:
  /// **'P-Cores'**
  String get cpuPCores;

  /// No description provided for @cpuECores.
  ///
  /// In en, this message translates to:
  /// **'E-Cores'**
  String get cpuECores;

  /// No description provided for @cpuThreads.
  ///
  /// In en, this message translates to:
  /// **'Threads'**
  String get cpuThreads;

  /// No description provided for @cpuCache.
  ///
  /// In en, this message translates to:
  /// **'Cache'**
  String get cpuCache;

  /// No description provided for @gpuInfo.
  ///
  /// In en, this message translates to:
  /// **'GPU'**
  String get gpuInfo;

  /// No description provided for @gpuModel.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get gpuModel;

  /// No description provided for @gpuArchitecture.
  ///
  /// In en, this message translates to:
  /// **'Architecture'**
  String get gpuArchitecture;

  /// No description provided for @ram.
  ///
  /// In en, this message translates to:
  /// **'RAM'**
  String get ram;

  /// No description provided for @storage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get storage;

  /// No description provided for @screenSize.
  ///
  /// In en, this message translates to:
  /// **'Screen Size'**
  String get screenSize;

  /// No description provided for @screenResolution.
  ///
  /// In en, this message translates to:
  /// **'Resolution'**
  String get screenResolution;

  /// No description provided for @ppi.
  ///
  /// In en, this message translates to:
  /// **'PPI'**
  String get ppi;

  /// No description provided for @battery.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get battery;

  /// No description provided for @os.
  ///
  /// In en, this message translates to:
  /// **'OS'**
  String get os;

  /// No description provided for @addDevice.
  ///
  /// In en, this message translates to:
  /// **'Add Device'**
  String get addDevice;

  /// No description provided for @editDevice.
  ///
  /// In en, this message translates to:
  /// **'Edit Device'**
  String get editDevice;

  /// No description provided for @deleteDevice.
  ///
  /// In en, this message translates to:
  /// **'Delete Device'**
  String get deleteDevice;

  /// No description provided for @deleteDeviceConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{name}\"?'**
  String deleteDeviceConfirm(String name);

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @noDevices.
  ///
  /// In en, this message translates to:
  /// **'No devices yet. Tap + to add one!'**
  String get noDevices;

  /// No description provided for @deviceDetail.
  ///
  /// In en, this message translates to:
  /// **'Device Detail'**
  String get deviceDetail;

  /// No description provided for @swipeEditHint.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get swipeEditHint;

  /// No description provided for @swipeDeleteHint.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get swipeDeleteHint;

  /// No description provided for @fromTemplate.
  ///
  /// In en, this message translates to:
  /// **'From Template'**
  String get fromTemplate;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsLanguageSystem;

  /// No description provided for @settingsGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get settingsGeneral;

  /// No description provided for @settingsData.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get settingsData;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// No description provided for @settingsVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get settingsVersion;

  /// No description provided for @settingsPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get settingsPrivacyPolicy;

  /// No description provided for @settingsLicense.
  ///
  /// In en, this message translates to:
  /// **'License (GPLv3)'**
  String get settingsLicense;

  /// No description provided for @settingsLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open Source Licenses'**
  String get settingsLicenses;

  /// No description provided for @backupTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get backupTitle;

  /// No description provided for @backupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Local backups and recovery points'**
  String get backupSubtitle;

  /// No description provided for @backupIncremental.
  ///
  /// In en, this message translates to:
  /// **'Incremental backup'**
  String get backupIncremental;

  /// No description provided for @backupIncrementalHelp.
  ///
  /// In en, this message translates to:
  /// **'Save changes and referenced images. Keep the entire timeline-v3 folder together. Older versions cannot open these recovery points.'**
  String get backupIncrementalHelp;

  /// No description provided for @backupCreate.
  ///
  /// In en, this message translates to:
  /// **'Create Backup'**
  String get backupCreate;

  /// No description provided for @backupCreated.
  ///
  /// In en, this message translates to:
  /// **'Backup created'**
  String get backupCreated;

  /// No description provided for @backupAutoBackup.
  ///
  /// In en, this message translates to:
  /// **'Auto Backup'**
  String get backupAutoBackup;

  /// No description provided for @backupRetention.
  ///
  /// In en, this message translates to:
  /// **'Retention Period'**
  String get backupRetention;

  /// No description provided for @backupKeepForever.
  ///
  /// In en, this message translates to:
  /// **'Keep forever'**
  String get backupKeepForever;

  /// No description provided for @backupKeepDays.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String backupKeepDays(int days);

  /// No description provided for @backupHistory.
  ///
  /// In en, this message translates to:
  /// **'History ({count})'**
  String backupHistory(int count);

  /// No description provided for @backupNoBackups.
  ///
  /// In en, this message translates to:
  /// **'No backups yet'**
  String get backupNoBackups;

  /// No description provided for @backupRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get backupRestore;

  /// No description provided for @backupRestoreConfirm.
  ///
  /// In en, this message translates to:
  /// **'This will overwrite the selected data with the backup. Continue?'**
  String get backupRestoreConfirm;

  /// No description provided for @backupRestored.
  ///
  /// In en, this message translates to:
  /// **'Backup restored'**
  String get backupRestored;

  /// No description provided for @backupRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Restore failed'**
  String get backupRestoreFailed;

  /// No description provided for @backupRestoreMissingImages.
  ///
  /// In en, this message translates to:
  /// **'Restored, but {count} image(s) were missing from the backup image store'**
  String backupRestoreMissingImages(int count);

  /// No description provided for @backupDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this backup? This cannot be undone.'**
  String get backupDeleteConfirm;

  /// No description provided for @backupFailed.
  ///
  /// In en, this message translates to:
  /// **'Backup failed'**
  String get backupFailed;

  /// No description provided for @backupAutoBackupDesc.
  ///
  /// In en, this message translates to:
  /// **'Automatically creates one backup per day'**
  String get backupAutoBackupDesc;

  /// No description provided for @backupLocalOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'Recovery points stay on this device. WebDAV sync only transfers current data.'**
  String get backupLocalOnlyNote;

  /// No description provided for @backupLatest.
  ///
  /// In en, this message translates to:
  /// **'Latest backup'**
  String get backupLatest;

  /// No description provided for @backupFull.
  ///
  /// In en, this message translates to:
  /// **'Full backup'**
  String get backupFull;

  /// No description provided for @backupProtection.
  ///
  /// In en, this message translates to:
  /// **'Before restore'**
  String get backupProtection;

  /// No description provided for @backupChangeCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 change} other{{count} changes}}'**
  String backupChangeCount(int count);

  /// No description provided for @backupUnchanged.
  ///
  /// In en, this message translates to:
  /// **'No changes since your last backup'**
  String get backupUnchanged;

  /// No description provided for @backupRestoreWarning.
  ///
  /// In en, this message translates to:
  /// **'Restoring pauses automatic sync. Check the result before turning it back on.'**
  String get backupRestoreWarning;

  /// No description provided for @replicaTitle.
  ///
  /// In en, this message translates to:
  /// **'WebDAV v2 · Incremental sync'**
  String get replicaTitle;

  /// No description provided for @replicaIntro.
  ///
  /// In en, this message translates to:
  /// **'Sync only changed records and images. Check the server before switching this device.'**
  String get replicaIntro;

  /// No description provided for @replicaConfigure.
  ///
  /// In en, this message translates to:
  /// **'Save your WebDAV connection first. Keep the original folder path.'**
  String get replicaConfigure;

  /// No description provided for @replicaStart.
  ///
  /// In en, this message translates to:
  /// **'Set up v2'**
  String get replicaStart;

  /// No description provided for @replicaCheck.
  ///
  /// In en, this message translates to:
  /// **'Check server'**
  String get replicaCheck;

  /// No description provided for @replicaDisclosure.
  ///
  /// In en, this message translates to:
  /// **'Check this location with temporary test files. After you confirm, this device will use SQLite. Its old local files stay in place. Older apps cannot see new edits. The server can read synced data. Use HTTPS.'**
  String get replicaDisclosure;

  /// No description provided for @replicaLocalSource.
  ///
  /// In en, this message translates to:
  /// **'Use this device and skip the old cloud data'**
  String get replicaLocalSource;

  /// No description provided for @replicaLegacySource.
  ///
  /// In en, this message translates to:
  /// **'Preview data from the old cloud folder'**
  String get replicaLegacySource;

  /// No description provided for @replicaChoose.
  ///
  /// In en, this message translates to:
  /// **'This folder has no v2 library. Choose the initial data once. Pause editing on older devices before importing old cloud data.'**
  String get replicaChoose;

  /// No description provided for @replicaJoin.
  ///
  /// In en, this message translates to:
  /// **'Join the existing v2 library'**
  String get replicaJoin;

  /// No description provided for @replicaInitialize.
  ///
  /// In en, this message translates to:
  /// **'Create the first v2 library here'**
  String get replicaInitialize;

  /// No description provided for @replicaReview.
  ///
  /// In en, this message translates to:
  /// **'Review differences'**
  String get replicaReview;

  /// No description provided for @replicaReviewHint.
  ///
  /// In en, this message translates to:
  /// **'Expand a row to compare. When joining or importing, cloud values are selected by default. Choose any local changes to keep. Original files stay on this device. Automatic sync starts off.'**
  String get replicaReviewHint;

  /// No description provided for @replicaActivate.
  ///
  /// In en, this message translates to:
  /// **'Confirm and switch to v2'**
  String get replicaActivate;

  /// No description provided for @replicaReady.
  ///
  /// In en, this message translates to:
  /// **'This device uses v2. Keep the current server, account and folder.'**
  String get replicaReady;

  /// No description provided for @replicaPending.
  ///
  /// In en, this message translates to:
  /// **'Pending changes'**
  String get replicaPending;

  /// No description provided for @replicaRevision.
  ///
  /// In en, this message translates to:
  /// **'Cloud revision'**
  String get replicaRevision;

  /// No description provided for @replicaConflicts.
  ///
  /// In en, this message translates to:
  /// **'Conflicts to review'**
  String get replicaConflicts;

  /// No description provided for @replicaLocal.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get replicaLocal;

  /// No description provided for @replicaCloud.
  ///
  /// In en, this message translates to:
  /// **'Cloud'**
  String get replicaCloud;

  /// No description provided for @replicaAbsent.
  ///
  /// In en, this message translates to:
  /// **'Absent'**
  String get replicaAbsent;

  /// No description provided for @replicaApply.
  ///
  /// In en, this message translates to:
  /// **'Apply choices'**
  String get replicaApply;

  /// No description provided for @replicaPaused.
  ///
  /// In en, this message translates to:
  /// **'Publishing is paused after a restore. Check the restored data first. Approving allows the next sync to publish changes, including deletions. Automatic sync stays off.'**
  String get replicaPaused;

  /// No description provided for @replicaApprove.
  ///
  /// In en, this message translates to:
  /// **'Allow sync after restore'**
  String get replicaApprove;

  /// No description provided for @replicaFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not finish. Check connectivity and available storage, then try again.'**
  String get replicaFailure;

  /// No description provided for @replicaAddress.
  ///
  /// In en, this message translates to:
  /// **'Check the WebDAV address and folder. For Nextcloud, copy the WebDAV address from Files settings.'**
  String get replicaAddress;

  /// No description provided for @replicaLocked.
  ///
  /// In en, this message translates to:
  /// **'The server has locked the file. Let other uploads finish, then try again in the same folder.'**
  String get replicaLocked;

  /// No description provided for @replicaLimited.
  ///
  /// In en, this message translates to:
  /// **'The server is limiting requests. Wait a few minutes and try again.'**
  String get replicaLimited;

  /// No description provided for @replicaQuota.
  ///
  /// In en, this message translates to:
  /// **'The server is out of space. Check your account quota before trying again.'**
  String get replicaQuota;

  /// No description provided for @replicaServer.
  ///
  /// In en, this message translates to:
  /// **'The WebDAV request failed. Check the server and proxy settings, then try again.'**
  String get replicaServer;

  /// No description provided for @replicaNetwork.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the server. Check your network, the WebDAV address and the HTTPS certificate.'**
  String get replicaNetwork;

  /// No description provided for @replicaUnsupported.
  ///
  /// In en, this message translates to:
  /// **'The server failed the concurrent write test. Use a WebDAV server that supports exclusive creation and strong ETags.'**
  String get replicaUnsupported;

  /// No description provided for @replicaChanged.
  ///
  /// In en, this message translates to:
  /// **'Data changed or another operation is running. Finish any earlier sync or conflict review, then reopen setup.'**
  String get replicaChanged;

  /// No description provided for @replicaDenied.
  ///
  /// In en, this message translates to:
  /// **'Check account credentials and folder permissions.'**
  String get replicaDenied;

  /// No description provided for @replicaInvalid.
  ///
  /// In en, this message translates to:
  /// **'Check the app folder, data format and referenced images. Invalid data cannot be activated.'**
  String get replicaInvalid;

  /// No description provided for @replicaReconnect.
  ///
  /// In en, this message translates to:
  /// **'Reconnect to the original server, account and folder. Local v2 data stays on this device.'**
  String get replicaReconnect;

  /// No description provided for @replicaWorking.
  ///
  /// In en, this message translates to:
  /// **'Processing data…'**
  String get replicaWorking;

  /// No description provided for @replicaVerify.
  ///
  /// In en, this message translates to:
  /// **'Checking local data'**
  String get replicaVerify;

  /// No description provided for @replicaPublish.
  ///
  /// In en, this message translates to:
  /// **'Uploading and verifying the library'**
  String get replicaPublish;

  /// No description provided for @replicaInstall.
  ///
  /// In en, this message translates to:
  /// **'Switching local storage'**
  String get replicaInstall;

  /// No description provided for @replicaRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh preview'**
  String get replicaRefresh;

  /// No description provided for @replicaRecheck.
  ///
  /// In en, this message translates to:
  /// **'Check for an existing library'**
  String get replicaRecheck;

  /// No description provided for @replicaBusy.
  ///
  /// In en, this message translates to:
  /// **'Another operation is running. Your preview and choices are saved here. Try again when it finishes.'**
  String get replicaBusy;

  /// No description provided for @replicaLegacyConflict.
  ///
  /// In en, this message translates to:
  /// **'There are unresolved changes from file sync. Close setup, choose Sync now and review each conflict.'**
  String get replicaLegacyConflict;

  /// No description provided for @replicaLegacyUncertain.
  ///
  /// In en, this message translates to:
  /// **'A previous upload is unconfirmed. Close setup and use Sync now on the original account and folder to check it.'**
  String get replicaLegacyUncertain;

  /// No description provided for @replicaLocalChanged.
  ///
  /// In en, this message translates to:
  /// **'Local data changed after the preview. Refresh the preview and review the updated data before confirming.'**
  String get replicaLocalChanged;

  /// No description provided for @replicaRemoteChanged.
  ///
  /// In en, this message translates to:
  /// **'The cloud library changed. Check the same folder again and review the latest version.'**
  String get replicaRemoteChanged;

  /// No description provided for @replicaLegacyBusy.
  ///
  /// In en, this message translates to:
  /// **'The old cloud folder is locked. Let the old client finish syncing, then preview it again.'**
  String get replicaLegacyBusy;

  /// No description provided for @replicaLegacyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No old data was found here. Check the folder, or use this device if it has everything you need.'**
  String get replicaLegacyEmpty;

  /// No description provided for @replicaReconcile.
  ///
  /// In en, this message translates to:
  /// **'The server may already have registered the library. Keep the folder intact. Check again to join it if present.'**
  String get replicaReconcile;

  /// No description provided for @replicaLocalReview.
  ///
  /// In en, this message translates to:
  /// **'Confirm to upload these records and images to the folder shown above and switch this device to SQLite. The original files stay on this device. Auto-sync starts off.'**
  String get replicaLocalReview;

  /// No description provided for @replicaSource.
  ///
  /// In en, this message translates to:
  /// **'Choose initial data'**
  String get replicaSource;

  /// No description provided for @backupIncrementalFailed.
  ///
  /// In en, this message translates to:
  /// **'Incremental backup failed. Turn off Incremental backup and create a full backup first. Then check the data and linked images.'**
  String get backupIncrementalFailed;

  /// No description provided for @replicaImages.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get replicaImages;

  /// No description provided for @syncPending.
  ///
  /// In en, this message translates to:
  /// **'Local changes waiting to sync'**
  String get syncPending;

  /// No description provided for @syncUncertain.
  ///
  /// In en, this message translates to:
  /// **'Upload unconfirmed. The next sync will check the server.'**
  String get syncUncertain;

  /// No description provided for @syncRetry.
  ///
  /// In en, this message translates to:
  /// **'Next retry'**
  String get syncRetry;

  /// No description provided for @backupActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not finish the backup operation. Check available storage and try again.'**
  String get backupActionFailed;

  /// No description provided for @backupCorrupt.
  ///
  /// In en, this message translates to:
  /// **'Corrupted'**
  String get backupCorrupt;

  /// No description provided for @backupRestoredSyncDisabled.
  ///
  /// In en, this message translates to:
  /// **'Backup restored. Auto-sync has been disabled to protect the restored data.'**
  String get backupRestoredSyncDisabled;

  /// No description provided for @backupForceUploadPrompt.
  ///
  /// In en, this message translates to:
  /// **'Upload the restored data to WebDAV now? The remote data will be overwritten with the restored local data.'**
  String get backupForceUploadPrompt;

  /// No description provided for @backupForceUploadSkip.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get backupForceUploadSkip;

  /// No description provided for @backupForceUploadDone.
  ///
  /// In en, this message translates to:
  /// **'Force upload completed'**
  String get backupForceUploadDone;

  /// No description provided for @backupForceUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Force upload failed'**
  String get backupForceUploadFailed;

  /// No description provided for @exportData.
  ///
  /// In en, this message translates to:
  /// **'Export Data'**
  String get exportData;

  /// No description provided for @exportAsZip.
  ///
  /// In en, this message translates to:
  /// **'Export as ZIP'**
  String get exportAsZip;

  /// No description provided for @exportAsZipDesc.
  ///
  /// In en, this message translates to:
  /// **'Full data archive (device data + images) for backup or migration'**
  String get exportAsZipDesc;

  /// No description provided for @exportAsMarkdown.
  ///
  /// In en, this message translates to:
  /// **'Export as Markdown'**
  String get exportAsMarkdown;

  /// No description provided for @exportAsMarkdownDesc.
  ///
  /// In en, this message translates to:
  /// **'Device inventory with network & dataset info, for LLM personalization'**
  String get exportAsMarkdownDesc;

  /// No description provided for @importData.
  ///
  /// In en, this message translates to:
  /// **'Import Data'**
  String get importData;

  /// No description provided for @exportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Data exported successfully'**
  String get exportSuccess;

  /// No description provided for @importSuccess.
  ///
  /// In en, this message translates to:
  /// **'Data imported successfully'**
  String get importSuccess;

  /// No description provided for @importFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed'**
  String get importFailed;

  /// No description provided for @importConfirm.
  ///
  /// In en, this message translates to:
  /// **'This will overwrite your current data. Continue?'**
  String get importConfirm;

  /// No description provided for @dataMigration.
  ///
  /// In en, this message translates to:
  /// **'Open Data Folder'**
  String get dataMigration;

  /// No description provided for @dataMigrationDesc.
  ///
  /// In en, this message translates to:
  /// **'Open the application data directory'**
  String get dataMigrationDesc;

  /// No description provided for @settingsStorageLocation.
  ///
  /// In en, this message translates to:
  /// **'Storage Location'**
  String get settingsStorageLocation;

  /// No description provided for @settingsStoragePathHint.
  ///
  /// In en, this message translates to:
  /// **'Enter the directory path for storing data. Leave empty to use default.'**
  String get settingsStoragePathHint;

  /// No description provided for @settingsDirectoryPath.
  ///
  /// In en, this message translates to:
  /// **'Directory Path'**
  String get settingsDirectoryPath;

  /// No description provided for @settingsResetDefault.
  ///
  /// In en, this message translates to:
  /// **'Reset to Default'**
  String get settingsResetDefault;

  /// No description provided for @settingsResetDefaultLocation.
  ///
  /// In en, this message translates to:
  /// **'Storage location reset to default'**
  String get settingsResetDefaultLocation;

  /// No description provided for @settingsStoragePathUpdated.
  ///
  /// In en, this message translates to:
  /// **'Storage location updated'**
  String get settingsStoragePathUpdated;

  /// No description provided for @settingsStoragePathFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not change the storage location.'**
  String get settingsStoragePathFailed;

  /// No description provided for @settingsStoragePathUnmovedTitle.
  ///
  /// In en, this message translates to:
  /// **'Some items were not moved'**
  String get settingsStoragePathUnmovedTitle;

  /// No description provided for @settingsStoragePathUnmovedBody.
  ///
  /// In en, this message translates to:
  /// **'These items are still in {folder}. Until you move them to the new location yourself, the app cannot see them:'**
  String settingsStoragePathUnmovedBody(String folder);

  /// No description provided for @totalDevices.
  ///
  /// In en, this message translates to:
  /// **'{count} device(s)'**
  String totalDevices(int count);

  /// No description provided for @storageType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get storageType;

  /// No description provided for @storageInterface.
  ///
  /// In en, this message translates to:
  /// **'Interface'**
  String get storageInterface;

  /// No description provided for @storageTypeSsd.
  ///
  /// In en, this message translates to:
  /// **'SSD'**
  String get storageTypeSsd;

  /// No description provided for @storageTypeSdCard.
  ///
  /// In en, this message translates to:
  /// **'SD Card'**
  String get storageTypeSdCard;

  /// No description provided for @storageTypeHdd.
  ///
  /// In en, this message translates to:
  /// **'HDD'**
  String get storageTypeHdd;

  /// No description provided for @storageInterfaceM2Nvme.
  ///
  /// In en, this message translates to:
  /// **'M.2 NVMe'**
  String get storageInterfaceM2Nvme;

  /// No description provided for @storageInterfaceSata25.
  ///
  /// In en, this message translates to:
  /// **'2.5\" SATA'**
  String get storageInterfaceSata25;

  /// No description provided for @storageInterfaceM2Sata.
  ///
  /// In en, this message translates to:
  /// **'M.2 SATA'**
  String get storageInterfaceM2Sata;

  /// No description provided for @storageInterfaceUsb.
  ///
  /// In en, this message translates to:
  /// **'USB'**
  String get storageInterfaceUsb;

  /// No description provided for @ramType.
  ///
  /// In en, this message translates to:
  /// **'RAM Type'**
  String get ramType;

  /// No description provided for @sortTitle.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get sortTitle;

  /// No description provided for @sortCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom Order'**
  String get sortCustom;

  /// No description provided for @sortAlphabetical.
  ///
  /// In en, this message translates to:
  /// **'Alphabetical'**
  String get sortAlphabetical;

  /// No description provided for @sortPurchaseDate.
  ///
  /// In en, this message translates to:
  /// **'Purchase Date'**
  String get sortPurchaseDate;

  /// No description provided for @sortReleaseDate.
  ///
  /// In en, this message translates to:
  /// **'Release Date'**
  String get sortReleaseDate;

  /// No description provided for @sortAscending.
  ///
  /// In en, this message translates to:
  /// **'Ascending'**
  String get sortAscending;

  /// No description provided for @sortSubnet.
  ///
  /// In en, this message translates to:
  /// **'Subnet'**
  String get sortSubnet;

  /// No description provided for @sortGroupByCategory.
  ///
  /// In en, this message translates to:
  /// **'Group by Category'**
  String get sortGroupByCategory;

  /// No description provided for @sortReorder.
  ///
  /// In en, this message translates to:
  /// **'Reorder…'**
  String get sortReorder;

  /// No description provided for @sortByIp.
  ///
  /// In en, this message translates to:
  /// **'IP Address'**
  String get sortByIp;

  /// No description provided for @sortExitNodeFirst.
  ///
  /// In en, this message translates to:
  /// **'Exit Nodes First'**
  String get sortExitNodeFirst;

  /// No description provided for @navNetworks.
  ///
  /// In en, this message translates to:
  /// **'Networks'**
  String get navNetworks;

  /// No description provided for @noNetworks.
  ///
  /// In en, this message translates to:
  /// **'No networks yet. Tap + to add one!'**
  String get noNetworks;

  /// No description provided for @addNetwork.
  ///
  /// In en, this message translates to:
  /// **'Add Network'**
  String get addNetwork;

  /// No description provided for @editNetwork.
  ///
  /// In en, this message translates to:
  /// **'Edit Network'**
  String get editNetwork;

  /// No description provided for @deleteNetwork.
  ///
  /// In en, this message translates to:
  /// **'Delete Network'**
  String get deleteNetwork;

  /// No description provided for @deleteNetworkConfirm.
  ///
  /// In en, this message translates to:
  /// **'This will delete the network and all device assignments. Continue?'**
  String get deleteNetworkConfirm;

  /// No description provided for @networkName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get networkName;

  /// No description provided for @networkType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get networkType;

  /// No description provided for @networkSubnet.
  ///
  /// In en, this message translates to:
  /// **'Subnet'**
  String get networkSubnet;

  /// No description provided for @networkGateway.
  ///
  /// In en, this message translates to:
  /// **'Gateway'**
  String get networkGateway;

  /// No description provided for @networkDns.
  ///
  /// In en, this message translates to:
  /// **'DNS Servers'**
  String get networkDns;

  /// No description provided for @networkNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get networkNotes;

  /// No description provided for @networkNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Config info, keys, remarks…'**
  String get networkNotesHint;

  /// No description provided for @networkTypeLan.
  ///
  /// In en, this message translates to:
  /// **'LAN'**
  String get networkTypeLan;

  /// No description provided for @networkTypeTailscale.
  ///
  /// In en, this message translates to:
  /// **'Tailscale'**
  String get networkTypeTailscale;

  /// No description provided for @networkTypeZerotier.
  ///
  /// In en, this message translates to:
  /// **'ZeroTier'**
  String get networkTypeZerotier;

  /// No description provided for @networkTypeEasytier.
  ///
  /// In en, this message translates to:
  /// **'EasyTier'**
  String get networkTypeEasytier;

  /// No description provided for @networkTypeWireguard.
  ///
  /// In en, this message translates to:
  /// **'WireGuard'**
  String get networkTypeWireguard;

  /// No description provided for @networkTypeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get networkTypeOther;

  /// No description provided for @networkDevices.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get networkDevices;

  /// No description provided for @noNetworkDevices.
  ///
  /// In en, this message translates to:
  /// **'No devices in this network yet.'**
  String get noNetworkDevices;

  /// No description provided for @networkDeviceConfig.
  ///
  /// In en, this message translates to:
  /// **'Device Config'**
  String get networkDeviceConfig;

  /// No description provided for @networkAddressMode.
  ///
  /// In en, this message translates to:
  /// **'Address Mode'**
  String get networkAddressMode;

  /// No description provided for @addressModeDhcp.
  ///
  /// In en, this message translates to:
  /// **'DHCP'**
  String get addressModeDhcp;

  /// No description provided for @addressModeStatic.
  ///
  /// In en, this message translates to:
  /// **'Static IP'**
  String get addressModeStatic;

  /// No description provided for @networkIpAddress.
  ///
  /// In en, this message translates to:
  /// **'IP Address'**
  String get networkIpAddress;

  /// No description provided for @networkHostname.
  ///
  /// In en, this message translates to:
  /// **'Hostname'**
  String get networkHostname;

  /// No description provided for @networkExitNode.
  ///
  /// In en, this message translates to:
  /// **'Exit Node'**
  String get networkExitNode;

  /// No description provided for @networkPickDevice.
  ///
  /// In en, this message translates to:
  /// **'Select Device'**
  String get networkPickDevice;

  /// No description provided for @removeDevice.
  ///
  /// In en, this message translates to:
  /// **'Remove Device'**
  String get removeDevice;

  /// No description provided for @removeDeviceConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove this device from the network?'**
  String get removeDeviceConfirm;

  /// No description provided for @settingsConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get settingsConfirm;

  /// No description provided for @settingsWebDAVSync.
  ///
  /// In en, this message translates to:
  /// **'WebDAV Sync'**
  String get settingsWebDAVSync;

  /// No description provided for @settingsWebDAVServerURL.
  ///
  /// In en, this message translates to:
  /// **'Server URL'**
  String get settingsWebDAVServerURL;

  /// No description provided for @settingsWebDAVUsername.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get settingsWebDAVUsername;

  /// No description provided for @settingsWebDAVPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get settingsWebDAVPassword;

  /// No description provided for @settingsWebDAVRemotePath.
  ///
  /// In en, this message translates to:
  /// **'Remote Path'**
  String get settingsWebDAVRemotePath;

  /// No description provided for @settingsWebDAVNextcloud.
  ///
  /// In en, this message translates to:
  /// **'Nextcloud Preset'**
  String get settingsWebDAVNextcloud;

  /// No description provided for @settingsWebDAVForceUpload.
  ///
  /// In en, this message translates to:
  /// **'Force Upload'**
  String get settingsWebDAVForceUpload;

  /// No description provided for @settingsWebDAVForceDownload.
  ///
  /// In en, this message translates to:
  /// **'Force Download'**
  String get settingsWebDAVForceDownload;

  /// No description provided for @settingsWebDAVForceUploadConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Force upload?'**
  String get settingsWebDAVForceUploadConfirmTitle;

  /// No description provided for @settingsWebDAVForceUploadConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This will overwrite all remote data and images with your local copies. Remote changes since the last sync will be lost.'**
  String get settingsWebDAVForceUploadConfirmBody;

  /// No description provided for @settingsWebDAVForceDownloadConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Force download?'**
  String get settingsWebDAVForceDownloadConfirmTitle;

  /// No description provided for @settingsWebDAVForceDownloadConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This will replace all local data and images with the remote copies. Local changes since the last sync will be lost.'**
  String get settingsWebDAVForceDownloadConfirmBody;

  /// No description provided for @syncPhaseConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting…'**
  String get syncPhaseConnecting;

  /// No description provided for @syncPhaseDownloadingData.
  ///
  /// In en, this message translates to:
  /// **'Downloading {file} ({current}/{total})'**
  String syncPhaseDownloadingData(String file, int current, int total);

  /// No description provided for @syncPhaseMerging.
  ///
  /// In en, this message translates to:
  /// **'Merging {file}…'**
  String syncPhaseMerging(String file);

  /// No description provided for @syncPhaseUploadingData.
  ///
  /// In en, this message translates to:
  /// **'Uploading {file}…'**
  String syncPhaseUploadingData(String file);

  /// No description provided for @syncPhaseUploadingImages.
  ///
  /// In en, this message translates to:
  /// **'Uploading images ({current}/{total})'**
  String syncPhaseUploadingImages(int current, int total);

  /// No description provided for @syncPhaseDownloadingImages.
  ///
  /// In en, this message translates to:
  /// **'Downloading images ({current}/{total})'**
  String syncPhaseDownloadingImages(int current, int total);

  /// No description provided for @commonOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get commonOk;

  /// No description provided for @settingsWebDAVTestConnection.
  ///
  /// In en, this message translates to:
  /// **'Test Connection'**
  String get settingsWebDAVTestConnection;

  /// No description provided for @settingsWebDAVConnectionSuccess.
  ///
  /// In en, this message translates to:
  /// **'Connection successful'**
  String get settingsWebDAVConnectionSuccess;

  /// No description provided for @settingsWebDAVConnectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Connection failed'**
  String get settingsWebDAVConnectionFailed;

  /// No description provided for @settingsWebDAVConfigSaved.
  ///
  /// In en, this message translates to:
  /// **'Configuration saved'**
  String get settingsWebDAVConfigSaved;

  /// No description provided for @settingsWebDAVSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync Now'**
  String get settingsWebDAVSyncNow;

  /// No description provided for @settingsWebDAVSyncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing…'**
  String get settingsWebDAVSyncing;

  /// No description provided for @settingsWebDAVSyncSuccess.
  ///
  /// In en, this message translates to:
  /// **'Sync completed'**
  String get settingsWebDAVSyncSuccess;

  /// No description provided for @settingsWebDAVSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Sync failed'**
  String get settingsWebDAVSyncFailed;

  /// No description provided for @settingsWebDAVSyncImageWarnings.
  ///
  /// In en, this message translates to:
  /// **'Sync completed, but {count} image(s) failed to transfer'**
  String settingsWebDAVSyncImageWarnings(int count);

  /// No description provided for @settingsWebDAVAutoSync.
  ///
  /// In en, this message translates to:
  /// **'Auto-sync'**
  String get settingsWebDAVAutoSync;

  /// No description provided for @settingsWebDAVAutoSyncDesc.
  ///
  /// In en, this message translates to:
  /// **'Automatically sync after editing and when the app resumes'**
  String get settingsWebDAVAutoSyncDesc;

  /// No description provided for @settingsWebDAVDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get settingsWebDAVDisconnect;

  /// No description provided for @settingsWebDAVConfigRemoved.
  ///
  /// In en, this message translates to:
  /// **'Configuration removed'**
  String get settingsWebDAVConfigRemoved;

  /// No description provided for @settingsWebDAVAutoSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Auto-sync failed'**
  String get settingsWebDAVAutoSyncFailed;

  /// No description provided for @settingsWebDAVAutoSyncConflict.
  ///
  /// In en, this message translates to:
  /// **'Auto-sync found conflicts'**
  String get settingsWebDAVAutoSyncConflict;

  /// No description provided for @settingsWebDAVLastSuccess.
  ///
  /// In en, this message translates to:
  /// **'Last successful sync'**
  String get settingsWebDAVLastSuccess;

  /// No description provided for @backupRestoreModules.
  ///
  /// In en, this message translates to:
  /// **'Select Modules to Restore'**
  String get backupRestoreModules;

  /// No description provided for @backupSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get backupSelectAll;

  /// No description provided for @backupModuleDevices.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get backupModuleDevices;

  /// No description provided for @backupModuleNetworks.
  ///
  /// In en, this message translates to:
  /// **'Networks'**
  String get backupModuleNetworks;

  /// No description provided for @backupModuleDatasets.
  ///
  /// In en, this message translates to:
  /// **'Data Sets'**
  String get backupModuleDatasets;

  /// No description provided for @navDataSets.
  ///
  /// In en, this message translates to:
  /// **'Data Sets'**
  String get navDataSets;

  /// No description provided for @noDataSets.
  ///
  /// In en, this message translates to:
  /// **'No data sets yet. Tap + to add one!'**
  String get noDataSets;

  /// No description provided for @addDataSet.
  ///
  /// In en, this message translates to:
  /// **'Add Data Set'**
  String get addDataSet;

  /// No description provided for @editDataSet.
  ///
  /// In en, this message translates to:
  /// **'Edit Data Set'**
  String get editDataSet;

  /// No description provided for @deleteDataSet.
  ///
  /// In en, this message translates to:
  /// **'Delete Data Set'**
  String get deleteDataSet;

  /// No description provided for @deleteDataSetConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{name}\"?'**
  String deleteDataSetConfirm(String name);

  /// No description provided for @dataSetName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get dataSetName;

  /// No description provided for @dataSetEmoji.
  ///
  /// In en, this message translates to:
  /// **'Emoji'**
  String get dataSetEmoji;

  /// No description provided for @dataSetStorages.
  ///
  /// In en, this message translates to:
  /// **'Storages holding a copy'**
  String get dataSetStorages;

  /// No description provided for @dataSetNoDeviceStorages.
  ///
  /// In en, this message translates to:
  /// **'No devices with storage found'**
  String get dataSetNoDeviceStorages;

  /// No description provided for @mapViewDevices.
  ///
  /// In en, this message translates to:
  /// **'Device Map'**
  String get mapViewDevices;

  /// No description provided for @mapViewNetworkDevices.
  ///
  /// In en, this message translates to:
  /// **'Network Device Map'**
  String get mapViewNetworkDevices;

  /// No description provided for @mapNoLocations.
  ///
  /// In en, this message translates to:
  /// **'No devices have location data set.'**
  String get mapNoLocations;

  /// No description provided for @deviceEmoji.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get deviceEmoji;

  /// No description provided for @deviceImage.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get deviceImage;

  /// No description provided for @devicePickImage.
  ///
  /// In en, this message translates to:
  /// **'Pick Image'**
  String get devicePickImage;

  /// No description provided for @deviceChangeImage.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get deviceChangeImage;

  /// No description provided for @deviceChooseThumbnail.
  ///
  /// In en, this message translates to:
  /// **'Thumbnail'**
  String get deviceChooseThumbnail;

  /// No description provided for @deviceThumbnailAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get deviceThumbnailAutomatic;

  /// No description provided for @deviceThumbnailSearch.
  ///
  /// In en, this message translates to:
  /// **'Search thumbnails'**
  String get deviceThumbnailSearch;

  /// No description provided for @deviceEditImage.
  ///
  /// In en, this message translates to:
  /// **'Edit Image'**
  String get deviceEditImage;

  /// No description provided for @imageEditorTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Image'**
  String get imageEditorTitle;

  /// No description provided for @imageEditorUse.
  ///
  /// In en, this message translates to:
  /// **'Use'**
  String get imageEditorUse;

  /// No description provided for @imageEditorUseOriginal.
  ///
  /// In en, this message translates to:
  /// **'Use Original'**
  String get imageEditorUseOriginal;

  /// No description provided for @imageEditorCropHint.
  ///
  /// In en, this message translates to:
  /// **'Drag and zoom to choose the part to keep'**
  String get imageEditorCropHint;

  /// No description provided for @imageEditorRemoveBackground.
  ///
  /// In en, this message translates to:
  /// **'Remove background'**
  String get imageEditorRemoveBackground;

  /// No description provided for @imageEditorRemoveBackgroundDesc.
  ///
  /// In en, this message translates to:
  /// **'Clears a plain background connected to the edges'**
  String get imageEditorRemoveBackgroundDesc;

  /// No description provided for @imageEditorTolerance.
  ///
  /// In en, this message translates to:
  /// **'Tolerance'**
  String get imageEditorTolerance;

  /// No description provided for @imageEditorRoundedCorners.
  ///
  /// In en, this message translates to:
  /// **'Rounded corners'**
  String get imageEditorRoundedCorners;

  /// No description provided for @imageEditorRoundedCornersDesc.
  ///
  /// In en, this message translates to:
  /// **'For a phone or tablet cropped tightly against a busy background'**
  String get imageEditorRoundedCornersDesc;

  /// No description provided for @imageEditorSizeInCircle.
  ///
  /// In en, this message translates to:
  /// **'Size in circle'**
  String get imageEditorSizeInCircle;

  /// No description provided for @imageEditorReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get imageEditorReset;

  /// No description provided for @imageEditorDecodeFailed.
  ///
  /// In en, this message translates to:
  /// **'This image cannot be edited; it is used unchanged'**
  String get imageEditorDecodeFailed;

  /// No description provided for @deviceRemoveIcon.
  ///
  /// In en, this message translates to:
  /// **'Remove Icon'**
  String get deviceRemoveIcon;

  /// No description provided for @deviceSerialNumber.
  ///
  /// In en, this message translates to:
  /// **'Serial Number'**
  String get deviceSerialNumber;

  /// No description provided for @storageBrand.
  ///
  /// In en, this message translates to:
  /// **'Brand'**
  String get storageBrand;

  /// No description provided for @storageSerialNumber.
  ///
  /// In en, this message translates to:
  /// **'Serial Number'**
  String get storageSerialNumber;

  /// No description provided for @storageStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get storageStatus;

  /// No description provided for @storageStatusOk.
  ///
  /// In en, this message translates to:
  /// **'Working'**
  String get storageStatusOk;

  /// No description provided for @storageStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get storageStatusFailed;

  /// No description provided for @storageStatusOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get storageStatusOffline;

  /// No description provided for @storageStatusNote.
  ///
  /// In en, this message translates to:
  /// **'Status note'**
  String get storageStatusNote;

  /// No description provided for @storageStatusNoteHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. dropped out of the array on 2026-09-30'**
  String get storageStatusNoteHint;

  /// No description provided for @storageArrays.
  ///
  /// In en, this message translates to:
  /// **'RAID Arrays'**
  String get storageArrays;

  /// No description provided for @storageArrayAdd.
  ///
  /// In en, this message translates to:
  /// **'Add RAID array'**
  String get storageArrayAdd;

  /// No description provided for @storageArrayRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove RAID array'**
  String get storageArrayRemove;

  /// No description provided for @storageArrayName.
  ///
  /// In en, this message translates to:
  /// **'Array name'**
  String get storageArrayName;

  /// No description provided for @storageArrayNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Pool 1'**
  String get storageArrayNameHint;

  /// No description provided for @storageArrayLevel.
  ///
  /// In en, this message translates to:
  /// **'RAID level'**
  String get storageArrayLevel;

  /// No description provided for @storageArrayMembers.
  ///
  /// In en, this message translates to:
  /// **'Member drives'**
  String get storageArrayMembers;

  /// No description provided for @storageArrayHint.
  ///
  /// In en, this message translates to:
  /// **'Data on an array counts as one copy, however many drives it spans. A drive belongs to at most one array.'**
  String get storageArrayHint;

  /// No description provided for @storageArrayNoMembers.
  ///
  /// In en, this message translates to:
  /// **'Add storage entries above first.'**
  String get storageArrayNoMembers;

  /// No description provided for @storageArrayDegraded.
  ///
  /// In en, this message translates to:
  /// **'Degraded'**
  String get storageArrayDegraded;

  /// No description provided for @storageArrayUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Data lost'**
  String get storageArrayUnavailable;

  /// No description provided for @storageArraySummary.
  ///
  /// In en, this message translates to:
  /// **'{level} · {count} drives'**
  String storageArraySummary(String level, int count);

  /// No description provided for @storageInArray.
  ///
  /// In en, this message translates to:
  /// **'In {array}'**
  String storageInArray(String array);

  /// No description provided for @dataSetCopiesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'{count} unavailable'**
  String dataSetCopiesUnavailable(int count);

  /// No description provided for @dataSetNoAvailableCopy.
  ///
  /// In en, this message translates to:
  /// **'No usable copy'**
  String get dataSetNoAvailableCopy;

  /// No description provided for @dataSetTopologyLegendUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Copy on a failed drive'**
  String get dataSetTopologyLegendUnavailable;

  /// No description provided for @fetchFromInternet.
  ///
  /// In en, this message translates to:
  /// **'Fetch Online'**
  String get fetchFromInternet;

  /// No description provided for @searchDeviceInfo.
  ///
  /// In en, this message translates to:
  /// **'Fetch Device Info'**
  String get searchDeviceInfo;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search device name…'**
  String get searchHint;

  /// No description provided for @searchButton.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchButton;

  /// No description provided for @searchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get searchNoResults;

  /// No description provided for @searchSourceBlocked.
  ///
  /// In en, this message translates to:
  /// **'{source} blocked automated access'**
  String searchSourceBlocked(String source);

  /// No description provided for @searchSourceUnreachable.
  ///
  /// In en, this message translates to:
  /// **'{source} could not be reached'**
  String searchSourceUnreachable(String source);

  /// No description provided for @searchSourceMarkupChanged.
  ///
  /// In en, this message translates to:
  /// **'{source} changed its page layout; the app needs an update'**
  String searchSourceMarkupChanged(String source);

  /// No description provided for @searchAllSourcesFailed.
  ///
  /// In en, this message translates to:
  /// **'No source could be reached'**
  String get searchAllSourcesFailed;

  /// No description provided for @searchPartialFailure.
  ///
  /// In en, this message translates to:
  /// **'Some sources did not respond'**
  String get searchPartialFailure;

  /// No description provided for @searchApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get searchApply;

  /// No description provided for @searchCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get searchCurrent;

  /// No description provided for @searchFetched.
  ///
  /// In en, this message translates to:
  /// **'Fetched'**
  String get searchFetched;

  /// No description provided for @searchDeviceImage.
  ///
  /// In en, this message translates to:
  /// **'Device Image'**
  String get searchDeviceImage;

  /// No description provided for @searchFetchImage.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get searchFetchImage;

  /// No description provided for @searchFetchingDetail.
  ///
  /// In en, this message translates to:
  /// **'Fetching details…'**
  String get searchFetchingDetail;

  /// No description provided for @searchCpuInfo.
  ///
  /// In en, this message translates to:
  /// **'Search CPU'**
  String get searchCpuInfo;

  /// No description provided for @searchGpuInfo.
  ///
  /// In en, this message translates to:
  /// **'Search GPU'**
  String get searchGpuInfo;

  /// No description provided for @searchCpuHint.
  ///
  /// In en, this message translates to:
  /// **'Enter CPU model…'**
  String get searchCpuHint;

  /// No description provided for @searchGpuHint.
  ///
  /// In en, this message translates to:
  /// **'Enter GPU model…'**
  String get searchGpuHint;

  /// No description provided for @searchTemplatePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Search…'**
  String get searchTemplatePlaceholder;

  /// No description provided for @cpuPresetSearch.
  ///
  /// In en, this message translates to:
  /// **'Search CPU…'**
  String get cpuPresetSearch;

  /// No description provided for @gpuPresetSearch.
  ///
  /// In en, this message translates to:
  /// **'Search GPU…'**
  String get gpuPresetSearch;

  /// No description provided for @cpuArchHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. ARM Cortex-A78, x86-64'**
  String get cpuArchHint;

  /// No description provided for @cpuFreqHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 3.5 GHz'**
  String get cpuFreqHint;

  /// No description provided for @cpuCacheHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. L2 4MB / L3 32MB'**
  String get cpuCacheHint;

  /// No description provided for @gpuArchHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Ada Lovelace, RDNA 3'**
  String get gpuArchHint;

  /// No description provided for @ramHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 16'**
  String get ramHint;

  /// No description provided for @storageCapacityHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 512'**
  String get storageCapacityHint;

  /// No description provided for @storageBrandHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Samsung, WD'**
  String get storageBrandHint;

  /// No description provided for @screenSizeHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 6.7\"'**
  String get screenSizeHint;

  /// No description provided for @batteryHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 5000 mAh'**
  String get batteryHint;

  /// No description provided for @osHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Windows 11, Android 15'**
  String get osHint;

  /// No description provided for @locationHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Home, Office, Tokyo DC'**
  String get locationHint;

  /// No description provided for @networkSubnetHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 192.168.1.0/24, 100.64.0.0/10'**
  String get networkSubnetHint;

  /// No description provided for @networkGatewayHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 192.168.1.1'**
  String get networkGatewayHint;

  /// No description provided for @networkDnsHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 8.8.8.8, 1.1.1.1'**
  String get networkDnsHint;

  /// No description provided for @networkIpHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 192.168.1.100'**
  String get networkIpHint;

  /// No description provided for @networkHostnameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. my-server'**
  String get networkHostnameHint;

  /// No description provided for @backupModuleImages.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get backupModuleImages;

  /// No description provided for @syncConflictTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync Conflict: {name}'**
  String syncConflictTitle(String name);

  /// No description provided for @syncConflictBody.
  ///
  /// In en, this message translates to:
  /// **'This record was modified on both devices since last sync.'**
  String get syncConflictBody;

  /// No description provided for @syncConflictLocalVersion.
  ///
  /// In en, this message translates to:
  /// **'Local version:'**
  String get syncConflictLocalVersion;

  /// No description provided for @syncConflictRemoteVersion.
  ///
  /// In en, this message translates to:
  /// **'Remote version:'**
  String get syncConflictRemoteVersion;

  /// No description provided for @syncConflictModifiedAt.
  ///
  /// In en, this message translates to:
  /// **'Modified: {time}'**
  String syncConflictModifiedAt(String time);

  /// No description provided for @syncConflictRecordId.
  ///
  /// In en, this message translates to:
  /// **'ID: {id}'**
  String syncConflictRecordId(String id);

  /// No description provided for @syncConflictKeepLocal.
  ///
  /// In en, this message translates to:
  /// **'Keep Local'**
  String get syncConflictKeepLocal;

  /// No description provided for @syncConflictKeepRemote.
  ///
  /// In en, this message translates to:
  /// **'Keep Remote'**
  String get syncConflictKeepRemote;

  /// No description provided for @trayShow.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get trayShow;

  /// No description provided for @trayQuit.
  ///
  /// In en, this message translates to:
  /// **'Quit'**
  String get trayQuit;

  /// No description provided for @settingsMinimizeToTray.
  ///
  /// In en, this message translates to:
  /// **'Minimize to Tray'**
  String get settingsMinimizeToTray;

  /// No description provided for @settingsCloseToTray.
  ///
  /// In en, this message translates to:
  /// **'Close to Tray'**
  String get settingsCloseToTray;

  /// No description provided for @settingsAutoStart.
  ///
  /// In en, this message translates to:
  /// **'Launch at Startup'**
  String get settingsAutoStart;

  /// No description provided for @settingsApiServer.
  ///
  /// In en, this message translates to:
  /// **'API Server Settings'**
  String get settingsApiServer;

  /// No description provided for @settingsApiEnabled.
  ///
  /// In en, this message translates to:
  /// **'Local API Server'**
  String get settingsApiEnabled;

  /// No description provided for @settingsApiListenAddress.
  ///
  /// In en, this message translates to:
  /// **'Listen Address'**
  String get settingsApiListenAddress;

  /// No description provided for @settingsApiPort.
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get settingsApiPort;

  /// No description provided for @settingsApiUsername.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get settingsApiUsername;

  /// No description provided for @settingsApiPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get settingsApiPassword;

  /// No description provided for @settingsApiRunning.
  ///
  /// In en, this message translates to:
  /// **'Running on port {port}'**
  String settingsApiRunning(int port);

  /// No description provided for @settingsApiStopped.
  ///
  /// In en, this message translates to:
  /// **'Stopped'**
  String get settingsApiStopped;

  /// No description provided for @settingsApiNeedCredentials.
  ///
  /// In en, this message translates to:
  /// **'Set username and password before listening on non-localhost'**
  String get settingsApiNeedCredentials;

  /// No description provided for @settingsApiRestarted.
  ///
  /// In en, this message translates to:
  /// **'API server restarted on port {port}'**
  String settingsApiRestarted(int port);

  /// No description provided for @settingsDesktop.
  ///
  /// In en, this message translates to:
  /// **'Desktop'**
  String get settingsDesktop;

  /// No description provided for @lifecycleAndFinance.
  ///
  /// In en, this message translates to:
  /// **'Lifecycle & Finance'**
  String get lifecycleAndFinance;

  /// No description provided for @deviceStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get deviceStatus;

  /// No description provided for @statusInService.
  ///
  /// In en, this message translates to:
  /// **'In Service'**
  String get statusInService;

  /// No description provided for @statusRetired.
  ///
  /// In en, this message translates to:
  /// **'Retired'**
  String get statusRetired;

  /// No description provided for @statusSold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get statusSold;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @deviceRetired.
  ///
  /// In en, this message translates to:
  /// **'Retired'**
  String get deviceRetired;

  /// No description provided for @deviceRetiredDate.
  ///
  /// In en, this message translates to:
  /// **'Retirement Date'**
  String get deviceRetiredDate;

  /// No description provided for @deviceSold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get deviceSold;

  /// No description provided for @acquisitionType.
  ///
  /// In en, this message translates to:
  /// **'Acquisition Type'**
  String get acquisitionType;

  /// No description provided for @acquisitionPurchased.
  ///
  /// In en, this message translates to:
  /// **'One-time Purchase'**
  String get acquisitionPurchased;

  /// No description provided for @acquisitionLeased.
  ///
  /// In en, this message translates to:
  /// **'Lease'**
  String get acquisitionLeased;

  /// No description provided for @acquisitionPurchasedWithSubscription.
  ///
  /// In en, this message translates to:
  /// **'Purchase + Subscription'**
  String get acquisitionPurchasedWithSubscription;

  /// No description provided for @acquisitionOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get acquisitionOther;

  /// No description provided for @optionalNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get optionalNone;

  /// No description provided for @purchasePrice.
  ///
  /// In en, this message translates to:
  /// **'Purchase Price'**
  String get purchasePrice;

  /// No description provided for @soldPrice.
  ///
  /// In en, this message translates to:
  /// **'Sold Price'**
  String get soldPrice;

  /// No description provided for @priceAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get priceAmount;

  /// No description provided for @exchangeRateAuto.
  ///
  /// In en, this message translates to:
  /// **'Use automatic exchange rate'**
  String get exchangeRateAuto;

  /// No description provided for @exchangeRateAutoDisabled.
  ///
  /// In en, this message translates to:
  /// **'Automatic updates are disabled in Settings; saved rates or fallback rates will be used.'**
  String get exchangeRateAutoDisabled;

  /// No description provided for @exchangeRateManual.
  ///
  /// In en, this message translates to:
  /// **'Manual Exchange Rate'**
  String get exchangeRateManual;

  /// No description provided for @exchangeRateManualHint.
  ///
  /// In en, this message translates to:
  /// **'1 {from} = ? {to}'**
  String exchangeRateManualHint(String from, String to);

  /// No description provided for @exchangeRateManualRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a manual exchange rate.'**
  String get exchangeRateManualRequired;

  /// No description provided for @exchangeRateUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Exchange rate unavailable. Try refreshing rates or enter a manual rate.'**
  String get exchangeRateUnavailable;

  /// No description provided for @recurringCosts.
  ///
  /// In en, this message translates to:
  /// **'Recurring Costs'**
  String get recurringCosts;

  /// No description provided for @recurringCostType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get recurringCostType;

  /// No description provided for @recurringCostName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get recurringCostName;

  /// No description provided for @recurringCostNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. AppleCare+, lease payment'**
  String get recurringCostNameHint;

  /// No description provided for @recurringCostPrice.
  ///
  /// In en, this message translates to:
  /// **'Recurring Price'**
  String get recurringCostPrice;

  /// No description provided for @recurringCostLease.
  ///
  /// In en, this message translates to:
  /// **'Lease'**
  String get recurringCostLease;

  /// No description provided for @recurringCostInsurance.
  ///
  /// In en, this message translates to:
  /// **'Insurance'**
  String get recurringCostInsurance;

  /// No description provided for @recurringCostSubscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get recurringCostSubscription;

  /// No description provided for @recurringCostOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get recurringCostOther;

  /// No description provided for @billingCycle.
  ///
  /// In en, this message translates to:
  /// **'Billing Cycle'**
  String get billingCycle;

  /// No description provided for @billingMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get billingMonthly;

  /// No description provided for @billingYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get billingYearly;

  /// No description provided for @financialOverview.
  ///
  /// In en, this message translates to:
  /// **'Financial Overview'**
  String get financialOverview;

  /// No description provided for @financialTotalCost.
  ///
  /// In en, this message translates to:
  /// **'Total Cost'**
  String get financialTotalCost;

  /// No description provided for @financialDailyCost.
  ///
  /// In en, this message translates to:
  /// **'Daily Cost'**
  String get financialDailyCost;

  /// No description provided for @financialAssetDistribution.
  ///
  /// In en, this message translates to:
  /// **'Asset Distribution'**
  String get financialAssetDistribution;

  /// No description provided for @financialDailyCostLogTrend.
  ///
  /// In en, this message translates to:
  /// **'Daily Cost Trend (Log)'**
  String get financialDailyCostLogTrend;

  /// No description provided for @financialDevicesWithFinance.
  ///
  /// In en, this message translates to:
  /// **'Tracked'**
  String get financialDevicesWithFinance;

  /// No description provided for @financialHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get financialHistory;

  /// No description provided for @financialFutureTrend.
  ///
  /// In en, this message translates to:
  /// **'Future Trend'**
  String get financialFutureTrend;

  /// No description provided for @financialRange1Year.
  ///
  /// In en, this message translates to:
  /// **'1Y'**
  String get financialRange1Year;

  /// No description provided for @financialRange3Years.
  ///
  /// In en, this message translates to:
  /// **'3Y'**
  String get financialRange3Years;

  /// No description provided for @financialRangeAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get financialRangeAll;

  /// No description provided for @financialNoData.
  ///
  /// In en, this message translates to:
  /// **'No financial data'**
  String get financialNoData;

  /// No description provided for @settingsDefaultCurrency.
  ///
  /// In en, this message translates to:
  /// **'Default Currency'**
  String get settingsDefaultCurrency;

  /// No description provided for @settingsAutoUpdateExchangeRates.
  ///
  /// In en, this message translates to:
  /// **'Auto-update Exchange Rates'**
  String get settingsAutoUpdateExchangeRates;

  /// No description provided for @settingsRefreshExchangeRates.
  ///
  /// In en, this message translates to:
  /// **'Refresh Exchange Rates'**
  String get settingsRefreshExchangeRates;

  /// No description provided for @exchangeRateUpdated.
  ///
  /// In en, this message translates to:
  /// **'Exchange rates updated'**
  String get exchangeRateUpdated;

  /// No description provided for @exchangeRateUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update exchange rates'**
  String get exchangeRateUpdateFailed;

  /// No description provided for @navServices.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get navServices;

  /// No description provided for @servicesOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get servicesOverview;

  /// No description provided for @servicesByDevice.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get servicesByDevice;

  /// No description provided for @serviceRoutes.
  ///
  /// In en, this message translates to:
  /// **'Routes'**
  String get serviceRoutes;

  /// No description provided for @servicePorts.
  ///
  /// In en, this message translates to:
  /// **'Ports'**
  String get servicePorts;

  /// No description provided for @noServices.
  ///
  /// In en, this message translates to:
  /// **'No services yet. Add a device service to track ports and routes.'**
  String get noServices;

  /// No description provided for @noServiceRoutes.
  ///
  /// In en, this message translates to:
  /// **'No service routes yet.'**
  String get noServiceRoutes;

  /// No description provided for @addService.
  ///
  /// In en, this message translates to:
  /// **'Add Service'**
  String get addService;

  /// No description provided for @editService.
  ///
  /// In en, this message translates to:
  /// **'Edit Service'**
  String get editService;

  /// No description provided for @deleteService.
  ///
  /// In en, this message translates to:
  /// **'Delete Service'**
  String get deleteService;

  /// No description provided for @deleteServiceConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete service \"{name}\"? Routes from this service will also be removed.'**
  String deleteServiceConfirm(String name);

  /// No description provided for @serviceName.
  ///
  /// In en, this message translates to:
  /// **'Service Name'**
  String get serviceName;

  /// No description provided for @serviceNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a service name.'**
  String get serviceNameRequired;

  /// No description provided for @serviceDevice.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get serviceDevice;

  /// No description provided for @serviceTemplate.
  ///
  /// In en, this message translates to:
  /// **'Template'**
  String get serviceTemplate;

  /// No description provided for @serviceCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom Service'**
  String get serviceCustom;

  /// No description provided for @servicePickTemplate.
  ///
  /// In en, this message translates to:
  /// **'Pick Service Template'**
  String get servicePickTemplate;

  /// No description provided for @serviceCustomTemplateDesc.
  ///
  /// In en, this message translates to:
  /// **'Start from a blank service record'**
  String get serviceCustomTemplateDesc;

  /// No description provided for @serviceFeaturedTemplate.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get serviceFeaturedTemplate;

  /// No description provided for @serviceIcon.
  ///
  /// In en, this message translates to:
  /// **'Icon Name'**
  String get serviceIcon;

  /// No description provided for @serviceKind.
  ///
  /// In en, this message translates to:
  /// **'Kind'**
  String get serviceKind;

  /// No description provided for @serviceRuntime.
  ///
  /// In en, this message translates to:
  /// **'Runtime'**
  String get serviceRuntime;

  /// No description provided for @serviceState.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get serviceState;

  /// No description provided for @serviceEndpoints.
  ///
  /// In en, this message translates to:
  /// **'Endpoints'**
  String get serviceEndpoints;

  /// No description provided for @serviceEndpoint.
  ///
  /// In en, this message translates to:
  /// **'Endpoint'**
  String get serviceEndpoint;

  /// No description provided for @addServiceEndpoint.
  ///
  /// In en, this message translates to:
  /// **'Add Endpoint'**
  String get addServiceEndpoint;

  /// No description provided for @editServiceEndpoint.
  ///
  /// In en, this message translates to:
  /// **'Edit Endpoint'**
  String get editServiceEndpoint;

  /// No description provided for @serviceEndpointLabel.
  ///
  /// In en, this message translates to:
  /// **'Label'**
  String get serviceEndpointLabel;

  /// No description provided for @serviceProtocol.
  ///
  /// In en, this message translates to:
  /// **'Protocol'**
  String get serviceProtocol;

  /// No description provided for @serviceTransport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get serviceTransport;

  /// No description provided for @servicePort.
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get servicePort;

  /// No description provided for @servicePortEnd.
  ///
  /// In en, this message translates to:
  /// **'Port End'**
  String get servicePortEnd;

  /// No description provided for @serviceBindAddress.
  ///
  /// In en, this message translates to:
  /// **'Bind Address'**
  String get serviceBindAddress;

  /// No description provided for @servicePath.
  ///
  /// In en, this message translates to:
  /// **'Path'**
  String get servicePath;

  /// No description provided for @serviceScope.
  ///
  /// In en, this message translates to:
  /// **'Scope'**
  String get serviceScope;

  /// No description provided for @servicePrimaryEndpoint.
  ///
  /// In en, this message translates to:
  /// **'Primary endpoint'**
  String get servicePrimaryEndpoint;

  /// No description provided for @serviceDockerCompose.
  ///
  /// In en, this message translates to:
  /// **'Docker Compose'**
  String get serviceDockerCompose;

  /// No description provided for @copyServiceCompose.
  ///
  /// In en, this message translates to:
  /// **'Copy Compose'**
  String get copyServiceCompose;

  /// No description provided for @serviceComposeCopied.
  ///
  /// In en, this message translates to:
  /// **'Docker Compose copied'**
  String get serviceComposeCopied;

  /// No description provided for @addServiceRoute.
  ///
  /// In en, this message translates to:
  /// **'Add Route'**
  String get addServiceRoute;

  /// No description provided for @editServiceRoute.
  ///
  /// In en, this message translates to:
  /// **'Edit Route'**
  String get editServiceRoute;

  /// No description provided for @deleteServiceRoute.
  ///
  /// In en, this message translates to:
  /// **'Delete Route'**
  String get deleteServiceRoute;

  /// No description provided for @deleteServiceRouteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete route \"{name}\"?'**
  String deleteServiceRouteConfirm(String name);

  /// No description provided for @serviceRouteName.
  ///
  /// In en, this message translates to:
  /// **'Route Name'**
  String get serviceRouteName;

  /// No description provided for @routeSourceService.
  ///
  /// In en, this message translates to:
  /// **'Source Service'**
  String get routeSourceService;

  /// No description provided for @serviceAccessLevel.
  ///
  /// In en, this message translates to:
  /// **'Access Level'**
  String get serviceAccessLevel;

  /// No description provided for @serviceFinalUrl.
  ///
  /// In en, this message translates to:
  /// **'Final URL / Address'**
  String get serviceFinalUrl;

  /// No description provided for @serviceAddAccess.
  ///
  /// In en, this message translates to:
  /// **'Add Access'**
  String get serviceAddAccess;

  /// No description provided for @serviceAdvancedRoute.
  ///
  /// In en, this message translates to:
  /// **'Advanced Route'**
  String get serviceAdvancedRoute;

  /// No description provided for @serviceTopology.
  ///
  /// In en, this message translates to:
  /// **'Service Topology'**
  String get serviceTopology;

  /// No description provided for @serviceTopologyHint.
  ///
  /// In en, this message translates to:
  /// **'Open the topology to select a node and see its routes, filter by device, lane or text, zoom, rotate, or export a PNG.'**
  String get serviceTopologyHint;

  /// No description provided for @serviceOpenTopology.
  ///
  /// In en, this message translates to:
  /// **'Open Topology'**
  String get serviceOpenTopology;

  /// No description provided for @serviceRotateTopology.
  ///
  /// In en, this message translates to:
  /// **'Rotate topology'**
  String get serviceRotateTopology;

  /// No description provided for @serviceExportTopologyImage.
  ///
  /// In en, this message translates to:
  /// **'Export PNG'**
  String get serviceExportTopologyImage;

  /// No description provided for @shareCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get shareCopy;

  /// No description provided for @shareCopied.
  ///
  /// In en, this message translates to:
  /// **'Image copied to clipboard'**
  String get shareCopied;

  /// No description provided for @shareSaveAs.
  ///
  /// In en, this message translates to:
  /// **'Save As'**
  String get shareSaveAs;

  /// No description provided for @shareSaved.
  ///
  /// In en, this message translates to:
  /// **'Image saved'**
  String get shareSaved;

  /// No description provided for @shareFailed.
  ///
  /// In en, this message translates to:
  /// **'Share failed'**
  String get shareFailed;

  /// No description provided for @serviceAccessMethod.
  ///
  /// In en, this message translates to:
  /// **'Access Method'**
  String get serviceAccessMethod;

  /// No description provided for @serviceRelayService.
  ///
  /// In en, this message translates to:
  /// **'Relay / Proxy Service'**
  String get serviceRelayService;

  /// No description provided for @serviceRemoteDevice.
  ///
  /// In en, this message translates to:
  /// **'Remote Device / VPS'**
  String get serviceRemoteDevice;

  /// No description provided for @serviceRemoteHost.
  ///
  /// In en, this message translates to:
  /// **'Remote Host / IP'**
  String get serviceRemoteHost;

  /// No description provided for @serviceRemotePort.
  ///
  /// In en, this message translates to:
  /// **'Remote Port'**
  String get serviceRemotePort;

  /// No description provided for @serviceRemotePortRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid remote port.'**
  String get serviceRemotePortRequired;

  /// No description provided for @serviceDomains.
  ///
  /// In en, this message translates to:
  /// **'Domains / Public Targets'**
  String get serviceDomains;

  /// No description provided for @serviceDomainsHint.
  ///
  /// In en, this message translates to:
  /// **'Optional for port mappings. Enter one domain per line or separate with commas.'**
  String get serviceDomainsHint;

  /// No description provided for @serviceAccessTargetsHint.
  ///
  /// In en, this message translates to:
  /// **'Enter one URL or address per line. Multiple entries stay together on the same access route.'**
  String get serviceAccessTargetsHint;

  /// No description provided for @serviceAccessTargetRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter at least one URL or address.'**
  String get serviceAccessTargetRequired;

  /// No description provided for @routeHops.
  ///
  /// In en, this message translates to:
  /// **'Route Hops'**
  String get routeHops;

  /// No description provided for @addRouteHop.
  ///
  /// In en, this message translates to:
  /// **'Add Hop'**
  String get addRouteHop;

  /// No description provided for @editRouteHop.
  ///
  /// In en, this message translates to:
  /// **'Edit Hop'**
  String get editRouteHop;

  /// No description provided for @routeHopType.
  ///
  /// In en, this message translates to:
  /// **'Hop Type'**
  String get routeHopType;

  /// No description provided for @routeMethod.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get routeMethod;

  /// No description provided for @routeHopService.
  ///
  /// In en, this message translates to:
  /// **'Hop Service'**
  String get routeHopService;

  /// No description provided for @routeManualHop.
  ///
  /// In en, this message translates to:
  /// **'Manual Hop'**
  String get routeManualHop;

  /// No description provided for @routeHopLabel.
  ///
  /// In en, this message translates to:
  /// **'Hop Label'**
  String get routeHopLabel;

  /// No description provided for @routeScheme.
  ///
  /// In en, this message translates to:
  /// **'Scheme'**
  String get routeScheme;

  /// No description provided for @routeHost.
  ///
  /// In en, this message translates to:
  /// **'Host'**
  String get routeHost;

  /// No description provided for @activeServices.
  ///
  /// In en, this message translates to:
  /// **'Active Services'**
  String get activeServices;

  /// No description provided for @serviceDevices.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get serviceDevices;

  /// No description provided for @publicRoutes.
  ///
  /// In en, this message translates to:
  /// **'Public Routes'**
  String get publicRoutes;

  /// No description provided for @serviceWarnings.
  ///
  /// In en, this message translates to:
  /// **'Warnings'**
  String get serviceWarnings;

  /// No description provided for @servicePortConflicts.
  ///
  /// In en, this message translates to:
  /// **'Port Conflicts'**
  String get servicePortConflicts;

  /// No description provided for @servicePortUsage.
  ///
  /// In en, this message translates to:
  /// **'Port Usage'**
  String get servicePortUsage;

  /// No description provided for @servicePotentialConflict.
  ///
  /// In en, this message translates to:
  /// **'potential'**
  String get servicePotentialConflict;

  /// No description provided for @serviceAnyAddress.
  ///
  /// In en, this message translates to:
  /// **'Any Address'**
  String get serviceAnyAddress;

  /// No description provided for @servicePortConflict.
  ///
  /// In en, this message translates to:
  /// **'{device}: port {port} may be used by multiple services'**
  String servicePortConflict(String device, int port);

  /// No description provided for @serviceRoutePreview.
  ///
  /// In en, this message translates to:
  /// **'Route Preview'**
  String get serviceRoutePreview;

  /// No description provided for @serviceMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move Up'**
  String get serviceMoveUp;

  /// No description provided for @serviceMoveDown.
  ///
  /// In en, this message translates to:
  /// **'Move Down'**
  String get serviceMoveDown;

  /// No description provided for @serviceWarningMissingDevice.
  ///
  /// In en, this message translates to:
  /// **'{name}: missing device'**
  String serviceWarningMissingDevice(String name);

  /// No description provided for @serviceWarningInactiveDevice.
  ///
  /// In en, this message translates to:
  /// **'{name}: device is not in service'**
  String serviceWarningInactiveDevice(String name);

  /// No description provided for @serviceWarningMissingNetwork.
  ///
  /// In en, this message translates to:
  /// **'{name}: missing endpoint network'**
  String serviceWarningMissingNetwork(String name);

  /// No description provided for @serviceWarningMissingSource.
  ///
  /// In en, this message translates to:
  /// **'{name}: missing source service'**
  String serviceWarningMissingSource(String name);

  /// No description provided for @serviceWarningMissingSourceEndpoint.
  ///
  /// In en, this message translates to:
  /// **'{name}: missing source endpoint'**
  String serviceWarningMissingSourceEndpoint(String name);

  /// No description provided for @serviceWarningMissingHopService.
  ///
  /// In en, this message translates to:
  /// **'{name}: missing hop service'**
  String serviceWarningMissingHopService(String name);

  /// No description provided for @serviceWarningMissingHopEndpoint.
  ///
  /// In en, this message translates to:
  /// **'{name}: missing hop endpoint'**
  String serviceWarningMissingHopEndpoint(String name);

  /// No description provided for @serviceWarningMissingHopDevice.
  ///
  /// In en, this message translates to:
  /// **'{name}: missing hop device'**
  String serviceWarningMissingHopDevice(String name);

  /// No description provided for @serviceWarningEmptyRoute.
  ///
  /// In en, this message translates to:
  /// **'{name}: route has no hops'**
  String serviceWarningEmptyRoute(String name);

  /// No description provided for @serviceWarningPublicRouteMissingUrl.
  ///
  /// In en, this message translates to:
  /// **'{name}: public route has no final URL'**
  String serviceWarningPublicRouteMissingUrl(String name);

  /// No description provided for @serviceWarningDuplicateFinalUrl.
  ///
  /// In en, this message translates to:
  /// **'{name}: duplicate final URL'**
  String serviceWarningDuplicateFinalUrl(String name);

  /// No description provided for @serviceCount.
  ///
  /// In en, this message translates to:
  /// **'{count} service(s)'**
  String serviceCount(int count);

  /// No description provided for @serviceRouteCount.
  ///
  /// In en, this message translates to:
  /// **'{count} route(s)'**
  String serviceRouteCount(int count);

  /// No description provided for @serviceHopTypeOrigin.
  ///
  /// In en, this message translates to:
  /// **'Origin'**
  String get serviceHopTypeOrigin;

  /// No description provided for @serviceHopTypeReverseProxy.
  ///
  /// In en, this message translates to:
  /// **'Reverse proxy'**
  String get serviceHopTypeReverseProxy;

  /// No description provided for @serviceHopTypeTunnel.
  ///
  /// In en, this message translates to:
  /// **'Tunnel'**
  String get serviceHopTypeTunnel;

  /// No description provided for @serviceHopTypePortForward.
  ///
  /// In en, this message translates to:
  /// **'Port forward'**
  String get serviceHopTypePortForward;

  /// No description provided for @serviceHopTypePublicEndpoint.
  ///
  /// In en, this message translates to:
  /// **'Public endpoint'**
  String get serviceHopTypePublicEndpoint;

  /// No description provided for @serviceHopTypeInternalEndpoint.
  ///
  /// In en, this message translates to:
  /// **'Internal endpoint'**
  String get serviceHopTypeInternalEndpoint;

  /// No description provided for @serviceHopTypeDns.
  ///
  /// In en, this message translates to:
  /// **'DNS'**
  String get serviceHopTypeDns;

  /// No description provided for @serviceHopTypeManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get serviceHopTypeManual;

  /// No description provided for @serviceMethodDirect.
  ///
  /// In en, this message translates to:
  /// **'Direct'**
  String get serviceMethodDirect;

  /// No description provided for @serviceMethodCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get serviceMethodCustom;

  /// No description provided for @serviceMethodRouterPortForward.
  ///
  /// In en, this message translates to:
  /// **'Router port forward'**
  String get serviceMethodRouterPortForward;

  /// No description provided for @serviceAccessLevelLan.
  ///
  /// In en, this message translates to:
  /// **'LAN'**
  String get serviceAccessLevelLan;

  /// No description provided for @serviceAccessLevelVpn.
  ///
  /// In en, this message translates to:
  /// **'VPN'**
  String get serviceAccessLevelVpn;

  /// No description provided for @serviceAccessLevelPublic.
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get serviceAccessLevelPublic;

  /// No description provided for @serviceAccessLevelAuthenticated.
  ///
  /// In en, this message translates to:
  /// **'Public, login required'**
  String get serviceAccessLevelAuthenticated;

  /// No description provided for @serviceAccessLevelCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get serviceAccessLevelCustom;

  /// No description provided for @serviceLaneLocal.
  ///
  /// In en, this message translates to:
  /// **'LAN / WiFi'**
  String get serviceLaneLocal;

  /// No description provided for @serviceLaneVpn.
  ///
  /// In en, this message translates to:
  /// **'VPN / Tailscale'**
  String get serviceLaneVpn;

  /// No description provided for @serviceLanePublic.
  ///
  /// In en, this message translates to:
  /// **'Public / VPS'**
  String get serviceLanePublic;

  /// No description provided for @serviceRoleLocalDevice.
  ///
  /// In en, this message translates to:
  /// **'Local device'**
  String get serviceRoleLocalDevice;

  /// No description provided for @serviceRoleRemoteDevice.
  ///
  /// In en, this message translates to:
  /// **'Remote / VPS device'**
  String get serviceRoleRemoteDevice;

  /// No description provided for @serviceRoleLocalService.
  ///
  /// In en, this message translates to:
  /// **'Local service'**
  String get serviceRoleLocalService;

  /// No description provided for @serviceRoleRemoteService.
  ///
  /// In en, this message translates to:
  /// **'Remote service'**
  String get serviceRoleRemoteService;

  /// No description provided for @serviceRoleLocalEndpoint.
  ///
  /// In en, this message translates to:
  /// **'Local endpoint'**
  String get serviceRoleLocalEndpoint;

  /// No description provided for @serviceRoleLanAccess.
  ///
  /// In en, this message translates to:
  /// **'LAN / WiFi access'**
  String get serviceRoleLanAccess;

  /// No description provided for @serviceRoleVpnAccess.
  ///
  /// In en, this message translates to:
  /// **'VPN / Tailscale access'**
  String get serviceRoleVpnAccess;

  /// No description provided for @serviceRolePublicRelay.
  ///
  /// In en, this message translates to:
  /// **'Public relay'**
  String get serviceRolePublicRelay;

  /// No description provided for @serviceRoleRemotePublicEntry.
  ///
  /// In en, this message translates to:
  /// **'Remote public entry'**
  String get serviceRoleRemotePublicEntry;

  /// No description provided for @serviceRoleDomain.
  ///
  /// In en, this message translates to:
  /// **'Domain / URL'**
  String get serviceRoleDomain;

  /// No description provided for @servicePatternDirect.
  ///
  /// In en, this message translates to:
  /// **'Direct (LAN / VPN)'**
  String get servicePatternDirect;

  /// No description provided for @servicePatternDirectDesc.
  ///
  /// In en, this message translates to:
  /// **'Open the service at its own address, at home or over a VPN.'**
  String get servicePatternDirectDesc;

  /// No description provided for @servicePatternReverseProxyDesc.
  ///
  /// In en, this message translates to:
  /// **'Caddy, Nginx or Traefik serves it under a hostname.'**
  String get servicePatternReverseProxyDesc;

  /// No description provided for @servicePatternCloudflareTunnelDesc.
  ///
  /// In en, this message translates to:
  /// **'Published through a Cloudflare Tunnel, no open ports.'**
  String get servicePatternCloudflareTunnelDesc;

  /// No description provided for @servicePatternPangolinDesc.
  ///
  /// In en, this message translates to:
  /// **'Exposed through a Pangolin server, usually on a VPS.'**
  String get servicePatternPangolinDesc;

  /// No description provided for @servicePatternFrpDesc.
  ///
  /// In en, this message translates to:
  /// **'An FRP server on a VPS forwards a public port to it.'**
  String get servicePatternFrpDesc;

  /// No description provided for @servicePatternRouterPortForwardDesc.
  ///
  /// In en, this message translates to:
  /// **'The home router forwards a public port to it.'**
  String get servicePatternRouterPortForwardDesc;

  /// No description provided for @servicePatternTailscaleFunnelDesc.
  ///
  /// In en, this message translates to:
  /// **'Shared to the internet with Tailscale Funnel.'**
  String get servicePatternTailscaleFunnelDesc;

  /// No description provided for @serviceAccessPathAdd.
  ///
  /// In en, this message translates to:
  /// **'Add access path'**
  String get serviceAccessPathAdd;

  /// No description provided for @serviceAccessPathEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit access path'**
  String get serviceAccessPathEdit;

  /// No description provided for @serviceAccessStepSource.
  ///
  /// In en, this message translates to:
  /// **'Service and port'**
  String get serviceAccessStepSource;

  /// No description provided for @serviceAccessStepPattern.
  ///
  /// In en, this message translates to:
  /// **'How is it reached?'**
  String get serviceAccessStepPattern;

  /// No description provided for @serviceAccessStepDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get serviceAccessStepDetails;

  /// No description provided for @serviceAccessPickService.
  ///
  /// In en, this message translates to:
  /// **'Choose a service'**
  String get serviceAccessPickService;

  /// No description provided for @serviceAccessSearchServices.
  ///
  /// In en, this message translates to:
  /// **'Search services, devices or ports'**
  String get serviceAccessSearchServices;

  /// No description provided for @serviceAccessSuggested.
  ///
  /// In en, this message translates to:
  /// **'Suggested'**
  String get serviceAccessSuggested;

  /// No description provided for @serviceAccessOtherServices.
  ///
  /// In en, this message translates to:
  /// **'Other services'**
  String get serviceAccessOtherServices;

  /// No description provided for @serviceAccessNoEndpointsHint.
  ///
  /// In en, this message translates to:
  /// **'No ports recorded yet — add one'**
  String get serviceAccessNoEndpointsHint;

  /// No description provided for @serviceAccessCustomPattern.
  ///
  /// In en, this message translates to:
  /// **'Custom / multi-hop'**
  String get serviceAccessCustomPattern;

  /// No description provided for @serviceAccessCustomPatternDesc.
  ///
  /// In en, this message translates to:
  /// **'Build any chain hop by hop in the advanced editor.'**
  String get serviceAccessCustomPatternDesc;

  /// No description provided for @serviceAccessReachability.
  ///
  /// In en, this message translates to:
  /// **'Who can reach it'**
  String get serviceAccessReachability;

  /// No description provided for @serviceAccessViaProxy.
  ///
  /// In en, this message translates to:
  /// **'Through a reverse proxy first'**
  String get serviceAccessViaProxy;

  /// No description provided for @serviceAccessViaProxyHint.
  ///
  /// In en, this message translates to:
  /// **'For example Caddy on the same machine, then the tunnel.'**
  String get serviceAccessViaProxyHint;

  /// No description provided for @serviceAccessProxyService.
  ///
  /// In en, this message translates to:
  /// **'Proxy service'**
  String get serviceAccessProxyService;

  /// No description provided for @serviceAccessCreateProxy.
  ///
  /// In en, this message translates to:
  /// **'Create proxy service…'**
  String get serviceAccessCreateProxy;

  /// No description provided for @serviceAccessFrpServer.
  ///
  /// In en, this message translates to:
  /// **'FRP server'**
  String get serviceAccessFrpServer;

  /// No description provided for @serviceAccessRelayOptional.
  ///
  /// In en, this message translates to:
  /// **'Relay service (optional)'**
  String get serviceAccessRelayOptional;

  /// No description provided for @serviceAccessCreateRelay.
  ///
  /// In en, this message translates to:
  /// **'Create relay service…'**
  String get serviceAccessCreateRelay;

  /// No description provided for @serviceAccessIngress.
  ///
  /// In en, this message translates to:
  /// **'Ingress port'**
  String get serviceAccessIngress;

  /// No description provided for @serviceAccessIngressHint.
  ///
  /// In en, this message translates to:
  /// **'The port your FRP client connects to.'**
  String get serviceAccessIngressHint;

  /// No description provided for @serviceAccessRouter.
  ///
  /// In en, this message translates to:
  /// **'Router device (optional)'**
  String get serviceAccessRouter;

  /// No description provided for @serviceAccessPublicHost.
  ///
  /// In en, this message translates to:
  /// **'Public host / DDNS (optional)'**
  String get serviceAccessPublicHost;

  /// No description provided for @serviceAccessPublicPort.
  ///
  /// In en, this message translates to:
  /// **'Public port'**
  String get serviceAccessPublicPort;

  /// No description provided for @serviceAccessUseSuggestion.
  ///
  /// In en, this message translates to:
  /// **'Use {target}'**
  String serviceAccessUseSuggestion(String target);

  /// No description provided for @serviceAccessMissingSource.
  ///
  /// In en, this message translates to:
  /// **'Choose the service to reach.'**
  String get serviceAccessMissingSource;

  /// No description provided for @serviceAccessMissingProxy.
  ///
  /// In en, this message translates to:
  /// **'Choose the reverse proxy service.'**
  String get serviceAccessMissingProxy;

  /// No description provided for @serviceAccessMissingRelay.
  ///
  /// In en, this message translates to:
  /// **'Choose the relay service.'**
  String get serviceAccessMissingRelay;

  /// No description provided for @serviceAccessInvalidPort.
  ///
  /// In en, this message translates to:
  /// **'Enter a public port between 1 and 65535.'**
  String get serviceAccessInvalidPort;

  /// No description provided for @serviceAccessSaveFirst.
  ///
  /// In en, this message translates to:
  /// **'Fill in the highlighted fields first.'**
  String get serviceAccessSaveFirst;

  /// No description provided for @serviceAccessWarningNoIngress.
  ///
  /// In en, this message translates to:
  /// **'This FRP server has no endpoint to use as its ingress.'**
  String get serviceAccessWarningNoIngress;

  /// No description provided for @serviceAccessWarningSameDevice.
  ///
  /// In en, this message translates to:
  /// **'The FRP server runs on the same device as the service.'**
  String get serviceAccessWarningSameDevice;

  /// No description provided for @serviceAccessAdvancedEditor.
  ///
  /// In en, this message translates to:
  /// **'Advanced editor'**
  String get serviceAccessAdvancedEditor;

  /// No description provided for @serviceAccessGuidedEditor.
  ///
  /// In en, this message translates to:
  /// **'Guided editor'**
  String get serviceAccessGuidedEditor;

  /// No description provided for @serviceAccessLaneField.
  ///
  /// In en, this message translates to:
  /// **'Topology lane'**
  String get serviceAccessLaneField;

  /// No description provided for @serviceAccessLaneAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto (from the method)'**
  String get serviceAccessLaneAuto;

  /// No description provided for @serviceTopologyFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get serviceTopologyFilters;

  /// No description provided for @serviceTopologyFilterDevices.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get serviceTopologyFilterDevices;

  /// No description provided for @serviceTopologyFilterAllDevices.
  ///
  /// In en, this message translates to:
  /// **'All devices'**
  String get serviceTopologyFilterAllDevices;

  /// No description provided for @serviceTopologyFilterLanes.
  ///
  /// In en, this message translates to:
  /// **'Lanes'**
  String get serviceTopologyFilterLanes;

  /// No description provided for @serviceTopologyFilterSearch.
  ///
  /// In en, this message translates to:
  /// **'Search services, nodes or domains'**
  String get serviceTopologyFilterSearch;

  /// No description provided for @serviceTopologyFilterClear.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get serviceTopologyFilterClear;

  /// No description provided for @serviceTopologyNoMatch.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches these filters.'**
  String get serviceTopologyNoMatch;

  /// No description provided for @serviceTopologyLegend.
  ///
  /// In en, this message translates to:
  /// **'Legend'**
  String get serviceTopologyLegend;

  /// No description provided for @serviceTopologySelected.
  ///
  /// In en, this message translates to:
  /// **'Selected: {name}'**
  String serviceTopologySelected(String name);

  /// No description provided for @serviceTopologyClearSelection.
  ///
  /// In en, this message translates to:
  /// **'Clear selection'**
  String get serviceTopologyClearSelection;

  /// No description provided for @serviceTopologyFit.
  ///
  /// In en, this message translates to:
  /// **'Fit'**
  String get serviceTopologyFit;

  /// No description provided for @serviceTopologyReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get serviceTopologyReset;

  /// No description provided for @serviceTopologyGroupByDevice.
  ///
  /// In en, this message translates to:
  /// **'Group by device'**
  String get serviceTopologyGroupByDevice;

  /// No description provided for @serviceTopologyAddAccessFromHere.
  ///
  /// In en, this message translates to:
  /// **'Add access path from here'**
  String get serviceTopologyAddAccessFromHere;

  /// No description provided for @serviceTopologyExposeThroughRelay.
  ///
  /// In en, this message translates to:
  /// **'Expose a service through this relay'**
  String get serviceTopologyExposeThroughRelay;

  /// No description provided for @serviceTopologyAddServiceToTarget.
  ///
  /// In en, this message translates to:
  /// **'Add another service to this target'**
  String get serviceTopologyAddServiceToTarget;

  /// No description provided for @serviceTopologyAddAccessOnDevice.
  ///
  /// In en, this message translates to:
  /// **'Add access path for a service on this device'**
  String get serviceTopologyAddAccessOnDevice;

  /// No description provided for @serviceTopologyRelayServiceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{method} service'**
  String serviceTopologyRelayServiceSubtitle(String method);

  /// No description provided for @serviceTopologyRouteFocusHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a route to highlight only it; tap it again for all.'**
  String get serviceTopologyRouteFocusHint;

  /// No description provided for @serviceTopologySelectNodeHint.
  ///
  /// In en, this message translates to:
  /// **'Select a node to see its details and routes.'**
  String get serviceTopologySelectNodeHint;

  /// No description provided for @backupModuleServices.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get backupModuleServices;

  /// No description provided for @listColumns.
  ///
  /// In en, this message translates to:
  /// **'Columns'**
  String get listColumns;

  /// No description provided for @listColumnsAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get listColumnsAuto;

  /// No description provided for @listColumnsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} columns'**
  String listColumnsCount(int count);

  /// No description provided for @settingsSelectItem.
  ///
  /// In en, this message translates to:
  /// **'Select an item from the list'**
  String get settingsSelectItem;

  /// No description provided for @aiSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'On-device AI'**
  String get aiSectionTitle;

  /// No description provided for @aiUseOnDevice.
  ///
  /// In en, this message translates to:
  /// **'Use on-device AI'**
  String get aiUseOnDevice;

  /// No description provided for @aiUseOnDeviceDesc.
  ///
  /// In en, this message translates to:
  /// **'Off by default. Writes short summaries and suggestions on the Financial Overview, Services and Data Sets pages with the model built into this device. Nothing leaves the device, and the results are kept only on this device.'**
  String get aiUseOnDeviceDesc;

  /// No description provided for @aiNotSupportedHere.
  ///
  /// In en, this message translates to:
  /// **'On-device AI is not available on this platform.'**
  String get aiNotSupportedHere;

  /// No description provided for @aiStatusAvailable.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get aiStatusAvailable;

  /// No description provided for @aiStatusUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Not available on this device'**
  String get aiStatusUnavailable;

  /// No description provided for @aiStatusUnreachable.
  ///
  /// In en, this message translates to:
  /// **'The on-device model could not be reached'**
  String get aiStatusUnreachable;

  /// No description provided for @aiStatusUnknown.
  ///
  /// In en, this message translates to:
  /// **'The device reported a status this version does not recognise'**
  String get aiStatusUnknown;

  /// No description provided for @aiStatusDownloadable.
  ///
  /// In en, this message translates to:
  /// **'Needs a one-time download'**
  String get aiStatusDownloadable;

  /// No description provided for @aiStatusDownloading.
  ///
  /// In en, this message translates to:
  /// **'Preparing the model…'**
  String get aiStatusDownloading;

  /// No description provided for @aiStatusNotEnabled.
  ///
  /// In en, this message translates to:
  /// **'Apple Intelligence is turned off'**
  String get aiStatusNotEnabled;

  /// No description provided for @aiStatusUnsupportedApple.
  ///
  /// In en, this message translates to:
  /// **'Needs iOS 26 or macOS 26 with Apple Intelligence'**
  String get aiStatusUnsupportedApple;

  /// No description provided for @aiTurnOnAppleIntelligence.
  ///
  /// In en, this message translates to:
  /// **'Turn on Apple Intelligence in the Settings app, then check again.'**
  String get aiTurnOnAppleIntelligence;

  /// No description provided for @aiCheckAgain.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get aiCheckAgain;

  /// No description provided for @aiDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get aiDownload;

  /// No description provided for @aiDownloadedBytes.
  ///
  /// In en, this message translates to:
  /// **'{megabytes} MB so far'**
  String aiDownloadedBytes(String megabytes);

  /// No description provided for @aiDownloadNote.
  ///
  /// In en, this message translates to:
  /// **'Android downloads the model, not this app, and only when you tap Download.'**
  String get aiDownloadNote;

  /// No description provided for @aiPreferFast.
  ///
  /// In en, this message translates to:
  /// **'Use the faster model'**
  String get aiPreferFast;

  /// No description provided for @aiPreferFastBody.
  ///
  /// In en, this message translates to:
  /// **'Answers come sooner, and are usually shorter.'**
  String get aiPreferFastBody;

  /// No description provided for @aiModelStorageNote.
  ///
  /// In en, this message translates to:
  /// **'The model belongs to Android and is shared with other apps that use it, so it cannot be removed from here.'**
  String get aiModelStorageNote;

  /// No description provided for @aiModelAppleNote.
  ///
  /// In en, this message translates to:
  /// **'The model is part of Apple Intelligence and is managed by the system.'**
  String get aiModelAppleNote;

  /// No description provided for @aiTechnicalDetails.
  ///
  /// In en, this message translates to:
  /// **'Technical details'**
  String get aiTechnicalDetails;

  /// No description provided for @aiCoreVersion.
  ///
  /// In en, this message translates to:
  /// **'AICore {version}'**
  String aiCoreVersion(String version);

  /// No description provided for @aiCoreMissing.
  ///
  /// In en, this message translates to:
  /// **'AICore is not installed on this device.'**
  String get aiCoreMissing;

  /// No description provided for @aiGeneratedLabel.
  ///
  /// In en, this message translates to:
  /// **'Generated on this device — may be wrong'**
  String get aiGeneratedLabel;

  /// No description provided for @aiClearInsights.
  ///
  /// In en, this message translates to:
  /// **'Clear generated insights'**
  String get aiClearInsights;

  /// No description provided for @aiClearInsightsBody.
  ///
  /// In en, this message translates to:
  /// **'They are kept only on this device and are written again the next time a page opens.'**
  String get aiClearInsightsBody;

  /// No description provided for @aiClearInsightsDone.
  ///
  /// In en, this message translates to:
  /// **'Generated insights cleared'**
  String get aiClearInsightsDone;

  /// No description provided for @aiInsightTitle.
  ///
  /// In en, this message translates to:
  /// **'AI insight'**
  String get aiInsightTitle;

  /// No description provided for @aiRegenerate.
  ///
  /// In en, this message translates to:
  /// **'Regenerate'**
  String get aiRegenerate;

  /// No description provided for @aiGenerating.
  ///
  /// In en, this message translates to:
  /// **'Thinking…'**
  String get aiGenerating;

  /// No description provided for @aiGeneratedAt.
  ///
  /// In en, this message translates to:
  /// **'Generated at {time}'**
  String aiGeneratedAt(String time);

  /// No description provided for @aiInsightFailed.
  ///
  /// In en, this message translates to:
  /// **'The model could not answer this time.'**
  String get aiInsightFailed;

  /// No description provided for @aiInsightSkipped.
  ///
  /// In en, this message translates to:
  /// **'The model declined to comment on this data.'**
  String get aiInsightSkipped;

  /// No description provided for @aiQuotaHint.
  ///
  /// In en, this message translates to:
  /// **'This device\'s daily limit for the model has been reached. Try again tomorrow.'**
  String get aiQuotaHint;

  /// No description provided for @aiForegroundHint.
  ///
  /// In en, this message translates to:
  /// **'Keep the app open while the model is working.'**
  String get aiForegroundHint;

  /// No description provided for @aiLanguageUnsupported.
  ///
  /// In en, this message translates to:
  /// **'The on-device model cannot write in this language.'**
  String get aiLanguageUnsupported;

  /// No description provided for @aiOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get aiOpenSettings;

  /// No description provided for @aiFinanceCosts.
  ///
  /// In en, this message translates to:
  /// **'Costs'**
  String get aiFinanceCosts;

  /// No description provided for @aiFinanceRecurring.
  ///
  /// In en, this message translates to:
  /// **'Recurring Costs'**
  String get aiFinanceRecurring;

  /// No description provided for @settingsUiStyle.
  ///
  /// In en, this message translates to:
  /// **'Interface style'**
  String get settingsUiStyle;

  /// No description provided for @settingsUiStyleDesc.
  ///
  /// In en, this message translates to:
  /// **'Expressive uses rounder shapes, bolder titles and a floating navigation bar. Material 3 is the standard look with a full-width bar.'**
  String get settingsUiStyleDesc;

  /// No description provided for @settingsUiStyleMaterial3.
  ///
  /// In en, this message translates to:
  /// **'Material 3'**
  String get settingsUiStyleMaterial3;

  /// No description provided for @settingsUiStyleExpressive.
  ///
  /// In en, this message translates to:
  /// **'Expressive'**
  String get settingsUiStyleExpressive;

  /// No description provided for @settingsNavPlacement.
  ///
  /// In en, this message translates to:
  /// **'Navigation position'**
  String get settingsNavPlacement;

  /// No description provided for @settingsNavPlacementDesc.
  ///
  /// In en, this message translates to:
  /// **'Bottom everywhere, at the side on wide screens such as unfolded foldables, tablets and desktop, or at the side everywhere (not recommended on phones).'**
  String get settingsNavPlacementDesc;

  /// No description provided for @settingsNavPlacementBottom.
  ///
  /// In en, this message translates to:
  /// **'Bottom'**
  String get settingsNavPlacementBottom;

  /// No description provided for @settingsNavPlacementSideOnWide.
  ///
  /// In en, this message translates to:
  /// **'Side on wide'**
  String get settingsNavPlacementSideOnWide;

  /// No description provided for @settingsNavPlacementSide.
  ///
  /// In en, this message translates to:
  /// **'Side'**
  String get settingsNavPlacementSide;

  /// No description provided for @settingsRailSide.
  ///
  /// In en, this message translates to:
  /// **'Side navigation position'**
  String get settingsRailSide;

  /// No description provided for @settingsRailSideDesc.
  ///
  /// In en, this message translates to:
  /// **'Which side of the window the navigation rail sits on.'**
  String get settingsRailSideDesc;

  /// No description provided for @settingsRailSideLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get settingsRailSideLeft;

  /// No description provided for @settingsRailSideRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get settingsRailSideRight;

  /// No description provided for @backupModuleProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get backupModuleProfile;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get profileName;

  /// No description provided for @profileNamePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Set your name'**
  String get profileNamePlaceholder;

  /// No description provided for @profileEditHint.
  ///
  /// In en, this message translates to:
  /// **'Name and avatar sync across your devices'**
  String get profileEditHint;

  /// No description provided for @profileChangeAvatar.
  ///
  /// In en, this message translates to:
  /// **'Choose avatar'**
  String get profileChangeAvatar;

  /// No description provided for @profileRemoveAvatar.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get profileRemoveAvatar;

  /// No description provided for @profileAvatarError.
  ///
  /// In en, this message translates to:
  /// **'This image could not be used'**
  String get profileAvatarError;

  /// No description provided for @profileOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Profile and settings'**
  String get profileOpenSettings;

  /// No description provided for @profileAdjustAvatar.
  ///
  /// In en, this message translates to:
  /// **'Adjust avatar'**
  String get profileAdjustAvatar;

  /// No description provided for @profileAvatarRotate.
  ///
  /// In en, this message translates to:
  /// **'Rotate'**
  String get profileAvatarRotate;

  /// No description provided for @profileAvatarReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get profileAvatarReset;

  /// No description provided for @profileAvatarEditorHint.
  ///
  /// In en, this message translates to:
  /// **'Drag to move. Pinch or scroll to zoom.'**
  String get profileAvatarEditorHint;

  /// No description provided for @topologyZoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get topologyZoomIn;

  /// No description provided for @topologyZoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get topologyZoomOut;

  /// No description provided for @topologyGestureHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to select. Drag to move; pinch or Ctrl + scroll to zoom; the scroll wheel moves the view (Shift for sideways).'**
  String get topologyGestureHint;

  /// No description provided for @dataSetGroupBy.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get dataSetGroupBy;

  /// No description provided for @dataSetGroupNone.
  ///
  /// In en, this message translates to:
  /// **'No grouping'**
  String get dataSetGroupNone;

  /// No description provided for @dataSetGroupByDevice.
  ///
  /// In en, this message translates to:
  /// **'By device'**
  String get dataSetGroupByDevice;

  /// No description provided for @dataSetGroupByStorage.
  ///
  /// In en, this message translates to:
  /// **'By storage'**
  String get dataSetGroupByStorage;

  /// No description provided for @dataSetUnlinked.
  ///
  /// In en, this message translates to:
  /// **'Not on any storage'**
  String get dataSetUnlinked;

  /// No description provided for @dataSetCopies.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 copy} other{{count} copies}}'**
  String dataSetCopies(int count);

  /// No description provided for @dataSetSingleCopy.
  ///
  /// In en, this message translates to:
  /// **'Only one copy'**
  String get dataSetSingleCopy;

  /// No description provided for @dataSetAlsoOn.
  ///
  /// In en, this message translates to:
  /// **'Also on: {places}'**
  String dataSetAlsoOn(String places);

  /// No description provided for @dataSetStorageFallback.
  ///
  /// In en, this message translates to:
  /// **'Storage {number}'**
  String dataSetStorageFallback(int number);

  /// No description provided for @dataSetStoragesHint.
  ///
  /// In en, this message translates to:
  /// **'Every storage you tick holds a full copy of this data set.'**
  String get dataSetStoragesHint;

  /// No description provided for @dataSetTopology.
  ///
  /// In en, this message translates to:
  /// **'Data Set Topology'**
  String get dataSetTopology;

  /// No description provided for @dataSetTopologyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No data set is on any storage yet.'**
  String get dataSetTopologyEmpty;

  /// No description provided for @dataSetTopologySelectHint.
  ///
  /// In en, this message translates to:
  /// **'Select a device, a storage or a data set to see where its copies are.'**
  String get dataSetTopologySelectHint;

  /// No description provided for @dataSetTopologyShowLinks.
  ///
  /// In en, this message translates to:
  /// **'Show sync lines'**
  String get dataSetTopologyShowLinks;

  /// No description provided for @dataSetTopologyShowEmpty.
  ///
  /// In en, this message translates to:
  /// **'Show devices without data sets'**
  String get dataSetTopologyShowEmpty;

  /// No description provided for @dataSetTopologyNoDataSets.
  ///
  /// In en, this message translates to:
  /// **'No data sets'**
  String get dataSetTopologyNoDataSets;

  /// No description provided for @dataSetTopologyLegendDevice.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get dataSetTopologyLegendDevice;

  /// No description provided for @dataSetTopologyLegendStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get dataSetTopologyLegendStorage;

  /// No description provided for @dataSetTopologyLegendDataSet.
  ///
  /// In en, this message translates to:
  /// **'Data set copy'**
  String get dataSetTopologyLegendDataSet;

  /// No description provided for @dataSetTopologyLegendSync.
  ///
  /// In en, this message translates to:
  /// **'Copies of the same data set'**
  String get dataSetTopologyLegendSync;

  /// No description provided for @dataSetTopologyCopiesTitle.
  ///
  /// In en, this message translates to:
  /// **'Copies'**
  String get dataSetTopologyCopiesTitle;

  /// No description provided for @aiGpuTitle.
  ///
  /// In en, this message translates to:
  /// **'Use the GPU for local models'**
  String get aiGpuTitle;

  /// No description provided for @aiGpuDescription.
  ///
  /// In en, this message translates to:
  /// **'Faster where supported. If the GPU fails to load or run a model, the CPU takes over and the app remembers it.'**
  String get aiGpuDescription;

  /// No description provided for @aiGpuUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No verified GPU support on this device. Local models run on the CPU.'**
  String get aiGpuUnavailable;

  /// No description provided for @aiDiagnosticsCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get aiDiagnosticsCopy;

  /// No description provided for @aiDiagnosticsCopied.
  ///
  /// In en, this message translates to:
  /// **'Technical details copied'**
  String get aiDiagnosticsCopied;

  /// No description provided for @aiDiagnosticsNotIncluded.
  ///
  /// In en, this message translates to:
  /// **'Not included in this version'**
  String get aiDiagnosticsNotIncluded;

  /// No description provided for @aiCustomModelAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a custom model'**
  String get aiCustomModelAdd;

  /// No description provided for @aiCustomModelRepository.
  ///
  /// In en, this message translates to:
  /// **'Hugging Face repository'**
  String get aiCustomModelRepository;

  /// No description provided for @aiCustomModelRepositoryHint.
  ///
  /// In en, this message translates to:
  /// **'owner/name or a huggingface.co link'**
  String get aiCustomModelRepositoryHint;

  /// No description provided for @aiCustomModelList.
  ///
  /// In en, this message translates to:
  /// **'List files'**
  String get aiCustomModelList;

  /// No description provided for @aiCustomModelNoFiles.
  ///
  /// In en, this message translates to:
  /// **'This repository has no GGUF files.'**
  String get aiCustomModelNoFiles;

  /// No description provided for @aiCustomModelSplit.
  ///
  /// In en, this message translates to:
  /// **'Split into several files — not supported'**
  String get aiCustomModelSplit;

  /// No description provided for @aiCustomModelListFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not list the repository ({reason})'**
  String aiCustomModelListFailed(String reason);

  /// No description provided for @aiCustomModelWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Unverified model'**
  String get aiCustomModelWarningTitle;

  /// No description provided for @aiCustomModelWarningBody.
  ///
  /// In en, this message translates to:
  /// **'This model has not been tested with this app. It may not load, may be slow or run out of memory, and may give poor or wrong answers.'**
  String get aiCustomModelWarningBody;

  /// No description provided for @aiCustomModelArchSupported.
  ///
  /// In en, this message translates to:
  /// **'Architecture: {architecture} — supported by the built-in llama.cpp'**
  String aiCustomModelArchSupported(String architecture);

  /// No description provided for @aiCustomModelArchUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Architecture: {architecture} — not supported by the built-in llama.cpp; it will probably not load'**
  String aiCustomModelArchUnsupported(String architecture);

  /// No description provided for @aiCustomModelArchUnknown.
  ///
  /// In en, this message translates to:
  /// **'Architecture: unknown — the file header could not be read'**
  String get aiCustomModelArchUnknown;

  /// No description provided for @aiCustomModelStorage.
  ///
  /// In en, this message translates to:
  /// **'Needs about {size} of storage, and about as much free memory to run'**
  String aiCustomModelStorage(String size);

  /// No description provided for @aiCustomModelLicense.
  ///
  /// In en, this message translates to:
  /// **'License: {license}. Following it is your responsibility.'**
  String aiCustomModelLicense(String license);

  /// No description provided for @aiCustomModelLicenseUnknown.
  ///
  /// In en, this message translates to:
  /// **'License: not stated. Checking it is your responsibility.'**
  String get aiCustomModelLicenseUnknown;

  /// No description provided for @aiCustomModelAccept.
  ///
  /// In en, this message translates to:
  /// **'I understand this model is not supported'**
  String get aiCustomModelAccept;

  /// No description provided for @aiCustomModelBadge.
  ///
  /// In en, this message translates to:
  /// **'Unverified'**
  String get aiCustomModelBadge;

  /// No description provided for @aiCustomModelRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from list'**
  String get aiCustomModelRemove;

  /// No description provided for @aiModelRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get aiModelRename;

  /// No description provided for @aiModelAliasHint.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to use the generated name'**
  String get aiModelAliasHint;

  /// No description provided for @aiModelSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get aiModelSave;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ja', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'TW':
            return AppLocalizationsZhTw();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
