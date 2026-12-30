// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get aiLocalPrivacyPolicy =>
      'ローカル AI モデル：Qwen3.5 0.8B/2B または Gemma 4 E2B（4bit）を Hugging Face から明示的にダウンロードできます。警告を確認したうえで、Hugging Face のリポジトリから GGUF モデルを選ぶこともできます。リポジトリの一覧表示、ファイル冒頭の読み取り、ダウンロードの際に IP アドレスが Hugging Face に伝わりますが、アプリの記録は送信されません。ファイルはリポジトリのコミットに固定された SHA-256 で検証され、この端末にのみ保存され、同期・バックアップ・ZIP エクスポートの対象外です。推論は端末のプロセッサで行われ、GPU はオンにした場合だけ使います。プロンプトはサーバーに送信されません。ファイルを削除しても生成済みの内容は残ります。モデルが自動でダウンロードされることはありません。';

  @override
  String get webdavPrivacyTitle => 'WebDAV のプライバシー通知';

  @override
  String get webdavPrivacyIntro => '同期を有効にする前に、送信されるデータを確認してください。';

  @override
  String get webdavPrivacyData => '同期されるデータ';

  @override
  String get webdavPrivacyOptional => '参照される画像';

  @override
  String get webdavPrivacyDestination => '設定したサーバー';

  @override
  String get webdavPrivacyEncryption => 'サーバー上の保存';

  @override
  String get webdavPrivacyTransport => '接続の安全性';

  @override
  String get webdavPrivacyHttps =>
      'HTTPS は転送中のデータを暗号化します。サーバー管理者は保存されたデータを読めます。';

  @override
  String get webdavPrivacyHttp =>
      'HTTP は接続を暗号化しません。データと認証情報が漏れる可能性があります。プライベートネットワークだけでは暗号化されません。';

  @override
  String get webdavPrivacyNoThirdParties => '同期データは設定した WebDAV サーバーにのみ送信されます。';

  @override
  String get webdavPrivacyConfirm => '理解して続行';

  @override
  String get webdavPrivacyInventory => '端末、ネットワーク、データセット、サービスとプロフィール';

  @override
  String get webdavPrivacyImages => '参照される写真とプロフィール画像';

  @override
  String get webdavPrivacyPlaintext =>
      'JSON 記録と画像はアプリによって暗号化されません。サーバーのアクセス権が閲覧できる人を決めます。';

  @override
  String get webdavPrivacyPaused => 'この端末でプライバシー通知を確認するまで同期は一時停止します。';

  @override
  String get webdavPrivacyReview => '通知を確認';

  @override
  String get aiSourceTitle => 'AI のソースとモデル';

  @override
  String get aiSourceAuto => '自動（システム AI）';

  @override
  String get aiSourceSystem => 'システム AI';

  @override
  String get aiSourceNeedsPreparation => '使用前にモデルを準備してください';

  @override
  String get aiLocalModels => 'ローカルモデル';

  @override
  String get aiModelInstalled => 'インストール済み';

  @override
  String get aiModelDownloading => 'ダウンロード中';

  @override
  String get aiModelVerifying => '検証中';

  @override
  String get aiModelFailed => 'モデル操作に失敗しました。空き容量と接続を確認して再試行してください。';

  @override
  String get aiModelNotInstalled => '未インストール';

  @override
  String get aiModelVerify => '検証';

  @override
  String get aiModelRemove => 'モデルファイルを削除';

  @override
  String get aiModelRemoveBody => 'ダウンロードしたモデルファイルのみ削除します。モデルの記録と生成履歴は残ります。';

  @override
  String get aiSourceClearBody =>
      'AI ソースが変更されました。以前のソースで生成した内容を削除しますか？保持すると既存の内容が残ります。';

  @override
  String get aiSourceKeep => '既存の内容を保持';

  @override
  String get aiActionCancel => 'キャンセル';

  @override
  String get networkImportReassign => 'このノードは選択したデバイスに移動します。以前のデバイスは一覧に保持されます。';

  @override
  String get networkImportTarget => '対応するデバイス';

  @override
  String get networkImportDeviceName => 'デバイス名';

  @override
  String get networkImportCategory => 'デバイスのカテゴリ';

  @override
  String get networkImportChanges => '適用する変更を選択';

  @override
  String get networkImportKeepHint =>
      '未選択の項目は既存の値を保持します。Device ID はノードを識別します。保存前に自動一致を確認してください。';

  @override
  String get networkImportEmpty => '空の値';

  @override
  String get networkImportSkipAll => 'すべてスキップ';

  @override
  String get networkImportAutoMatch => '自動一致を復元';

  @override
  String get networkImportMatchId => 'ノード ID で一致';

  @override
  String get networkImportMatchName => '名前の完全一致';

  @override
  String get networkImportMatchNormalized => '区切り文字を除いて名前が一致';

  @override
  String get networkImportNoMatch => '一致なし — デバイスを選択または作成';

  @override
  String get networkImportAmbiguous => '候補が複数あります — デバイスを選択';

  @override
  String get networkImportDuplicate => '複数行が同じデバイスを選択しています';

  @override
  String get hardwareIntegrated => '内蔵 GPU';

  @override
  String get hardwareDiscrete => '専用 GPU';

  @override
  String get hardwareExternal => '外付け';

  @override
  String get hardwareBuiltIn => '内蔵';

  @override
  String get hardwareInner => '内側画面';

  @override
  String get hardwareOuter => '外側画面';

  @override
  String get hardwareUnspecified => '未指定';

  @override
  String get hardwareDisplays => 'ディスプレイ';

  @override
  String get hardwareMoveUp => '上へ移動';

  @override
  String get hardwareKind => 'GPU の種類';

  @override
  String get hardwareRole => '画面の役割';

  @override
  String get hardwareDisplayName => '画面名';

  @override
  String get hardwareRefreshRate => 'リフレッシュレート（Hz）';

  @override
  String get hardwareAdd => '追加';

  @override
  String get hardwareNotes => 'メモ';

  @override
  String get networkImportCsv => 'Tailscale CSV をインポート';

  @override
  String get networkImportPreview =>
      '各行で既存デバイスへの関連付け、新規作成、またはスキップを選択します。既存の仕様は保持されます。保存が一部失敗した場合は、この画面で再試行すると同じデバイス ID を再利用できます。';

  @override
  String get networkImportFailed => '操作に失敗しました';

  @override
  String get networkImportSkip => 'スキップ';

  @override
  String get networkImportNew => 'デバイスを作成';

  @override
  String get networkImportUpdate => '更新';

  @override
  String get networkImportDetails => 'インポート情報';

  @override
  String get networkConfigRead => 'ファイルを読み込む';

  @override
  String get networkConfigExport => 'ファイルを書き出す';

  @override
  String get networkConfigCopy => 'コピー';

  @override
  String get networkConfigText => '設定テキスト';

  @override
  String get networkConfigRecorded => '設定を記録済み';

  @override
  String get appTitle => 'MyDevice!!!!!';

  @override
  String get navDevices => 'デバイス';

  @override
  String get navSettings => '設定';

  @override
  String get deviceCategoryDesktop => 'デスクトップ';

  @override
  String get deviceCategoryLaptop => 'ノートPC';

  @override
  String get deviceCategoryPhone => 'スマートフォン';

  @override
  String get deviceCategoryTablet => 'タブレット';

  @override
  String get deviceCategoryHeadphone => 'ヘッドホン';

  @override
  String get deviceCategoryWatch => 'スマートウォッチ';

  @override
  String get deviceCategoryRouter => 'ルーター';

  @override
  String get deviceCategoryGameConsole => 'ゲーム機';

  @override
  String get deviceCategoryVps => 'VPS';

  @override
  String get deviceCategoryDevBoard => '開発ボード';

  @override
  String get deviceCategoryOther => 'その他';

  @override
  String get deviceName => '名前';

  @override
  String get deviceBrand => 'ブランド';

  @override
  String get deviceModel => 'モデル';

  @override
  String get deviceCategory => 'カテゴリ';

  @override
  String get devicePurchaseDate => '購入日';

  @override
  String get deviceReleaseDate => '発売日';

  @override
  String get deviceNotes => 'メモ';

  @override
  String get deviceLocation => '場所';

  @override
  String get mapPickLocation => '場所を選択';

  @override
  String get mapSearchHint => '場所を検索…';

  @override
  String get cpuInfo => 'CPU';

  @override
  String get cpuModel => 'モデル';

  @override
  String get cpuArchitecture => 'アーキテクチャ';

  @override
  String get cpuFrequency => 'クロック周波数';

  @override
  String get cpuPCores => 'Pコア';

  @override
  String get cpuECores => 'Eコア';

  @override
  String get cpuThreads => 'スレッド';

  @override
  String get cpuCache => 'キャッシュ';

  @override
  String get gpuInfo => 'GPU';

  @override
  String get gpuModel => 'モデル';

  @override
  String get gpuArchitecture => 'アーキテクチャ';

  @override
  String get ram => 'RAM';

  @override
  String get storage => 'ストレージ';

  @override
  String get screenSize => '画面サイズ';

  @override
  String get screenResolution => '解像度';

  @override
  String get ppi => 'PPI';

  @override
  String get battery => 'バッテリー';

  @override
  String get os => 'OS';

  @override
  String get addDevice => 'デバイスを追加';

  @override
  String get editDevice => 'デバイスを編集';

  @override
  String get deleteDevice => 'デバイスを削除';

  @override
  String deleteDeviceConfirm(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get save => '保存';

  @override
  String get cancel => 'キャンセル';

  @override
  String get delete => '削除';

  @override
  String get noDevices => 'デバイスがありません。＋をタップして追加しましょう！';

  @override
  String get deviceDetail => 'デバイス詳細';

  @override
  String get swipeEditHint => '編集';

  @override
  String get swipeDeleteHint => '削除';

  @override
  String get fromTemplate => 'テンプレートから作成';

  @override
  String get settingsTheme => 'テーマ';

  @override
  String get settingsThemeSystem => 'システム';

  @override
  String get settingsThemeLight => 'ライト';

  @override
  String get settingsThemeDark => 'ダーク';

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsLanguageSystem => 'システム';

  @override
  String get settingsGeneral => '一般';

  @override
  String get settingsData => 'データ';

  @override
  String get settingsAbout => 'このアプリについて';

  @override
  String get settingsVersion => 'バージョン';

  @override
  String get settingsPrivacyPolicy => 'プライバシーポリシー';

  @override
  String get settingsLicense => 'ライセンス (GPLv3)';

  @override
  String get settingsLicenses => 'オープンソースライセンス';

  @override
  String get backupTitle => 'バックアップ';

  @override
  String get backupSubtitle => 'ローカルバックアップと復元ポイント';

  @override
  String get backupIncremental => '増分バックアップ';

  @override
  String get backupIncrementalHelp =>
      '変更内容と使用中の画像を保存します。timeline-v3 フォルダーは丸ごと保管してください。旧バージョンではこれらの復元ポイントを開けません。';

  @override
  String get backupCreate => 'バックアップを作成';

  @override
  String get backupCreated => 'バックアップを作成しました';

  @override
  String get backupAutoBackup => '自動バックアップ';

  @override
  String get backupRetention => '保持期間';

  @override
  String get backupKeepForever => '永久保持';

  @override
  String backupKeepDays(int days) {
    return '$days 日間';
  }

  @override
  String backupHistory(int count) {
    return '履歴 ($count)';
  }

  @override
  String get backupNoBackups => 'バックアップはまだありません';

  @override
  String get backupRestore => '復元';

  @override
  String get backupRestoreConfirm => '選択したデータがバックアップで上書きされます。続行しますか？';

  @override
  String get backupRestored => 'バックアップを復元しました';

  @override
  String get backupRestoreFailed => '復元に失敗しました';

  @override
  String backupRestoreMissingImages(int count) {
    return '復元しましたが、バックアップ画像ストアに$count件の画像が見つかりませんでした';
  }

  @override
  String get backupDeleteConfirm => 'このバックアップを削除しますか？この操作は取り消せません。';

  @override
  String get backupFailed => 'バックアップに失敗しました';

  @override
  String get backupAutoBackupDesc => '1日1回自動でバックアップを作成します';

  @override
  String get backupLocalOnlyNote =>
      '復元ポイントはこの端末のみに保存されます。WebDAV は現在のデータだけを同期します。';

  @override
  String get backupLatest => '最新のバックアップ';

  @override
  String get backupFull => 'フルバックアップ';

  @override
  String get backupProtection => '復元前の保護用バックアップ';

  @override
  String backupChangeCount(int count) {
    return '変更 $count 件';
  }

  @override
  String get backupUnchanged => '前回のバックアップから変更はありません';

  @override
  String get backupRestoreWarning => '復元すると自動同期が一時停止します。内容を確認してから再開してください。';

  @override
  String get replicaTitle => 'WebDAV v2 · 差分同期';

  @override
  String get replicaIntro => '変更したレコードと画像のみを同期します。切り替える前にサーバーを確認します。';

  @override
  String get replicaConfigure => '元のフォルダーを変更せずに WebDAV 接続を保存してください。';

  @override
  String get replicaStart => 'v2 を設定';

  @override
  String get replicaCheck => 'サーバーを確認';

  @override
  String get replicaDisclosure =>
      '下の場所で一時ファイルを使って検査します。確定後、この端末は SQLite を使用し、元のファイルも残ります。旧版では新しい変更を確認できません。サーバーは同期内容を読み取れます。HTTPS をご利用ください。';

  @override
  String get replicaLocalSource => 'この端末のデータを使用し、旧クラウドをスキップ';

  @override
  String get replicaLegacySource => '旧クラウドのデータをプレビュー';

  @override
  String get replicaChoose =>
      'この場所には v2 ライブラリがありません。初期データを選んでください。旧クラウドから読み込む場合は、先に旧端末での編集を停止してください。';

  @override
  String get replicaJoin => '既存の v2 ライブラリに参加';

  @override
  String get replicaInitialize => 'ここに v2 ライブラリを作成';

  @override
  String get replicaReview => '差分を確認';

  @override
  String get replicaReviewHint =>
      '項目を開いて比較できます。参加またはインポート時はクラウド側が初期選択されます。残す端末側の変更を選んでください。元のファイルは残り、自動同期はオフになります。';

  @override
  String get replicaActivate => '確定して v2 に切り替え';

  @override
  String get replicaReady => 'この端末は v2 を使用中です。サーバー、アカウント、フォルダーは変更しないでください。';

  @override
  String get replicaPending => '未同期の変更';

  @override
  String get replicaRevision => 'クラウドの版';

  @override
  String get replicaConflicts => '未解決の競合';

  @override
  String get replicaLocal => 'この端末';

  @override
  String get replicaCloud => 'クラウド';

  @override
  String get replicaAbsent => '該当なし';

  @override
  String get replicaApply => '選択を適用';

  @override
  String get replicaPaused =>
      '復元後の送信は一時停止中です。復元内容を確認してください。承認すると次回の同期で削除を含む変更が送信されます。自動同期はオフのままです。';

  @override
  String get replicaApprove => '復元後の同期を許可';

  @override
  String get replicaFailure => '完了できませんでした。接続と空き容量を確認して再試行してください。';

  @override
  String get replicaAddress =>
      'WebDAV のアドレスとフォルダーを確認してください。Nextcloud では「ファイル」の設定から WebDAV アドレスをコピーしてください。';

  @override
  String get replicaLocked =>
      'サーバーがファイルをロックしています。他のアップロードが終わってから同じフォルダーで再試行してください。';

  @override
  String get replicaLimited => 'サーバーがリクエスト数を制限しています。数分待ってから再試行してください。';

  @override
  String get replicaQuota => 'サーバーの空き容量が不足しています。アカウントの容量制限を確認してください。';

  @override
  String get replicaServer => 'WebDAV リクエストに失敗しました。サーバーとプロキシの設定を確認してください。';

  @override
  String get replicaNetwork =>
      'サーバーに接続できません。ネットワーク、WebDAV アドレス、HTTPS 証明書を確認してください。';

  @override
  String get replicaUnsupported =>
      '同時書き込みテストに失敗しました。排他作成と強い ETag に対応した WebDAV サーバーをご利用ください。';

  @override
  String get replicaChanged =>
      'データが変更されたか、処理中です。以前の同期や競合の確認を終えてから設定を開き直してください。';

  @override
  String get replicaDenied => 'アカウント、パスワード、フォルダー権限を確認してください。';

  @override
  String get replicaInvalid =>
      'アプリのフォルダー、データ形式、参照画像を確認してください。検証に失敗したため有効にできません。';

  @override
  String get replicaReconnect =>
      '元のサーバー、アカウント、フォルダーに再接続してください。端末の v2 データは保持されます。';

  @override
  String get replicaWorking => 'データを処理中…';

  @override
  String get replicaVerify => '端末のデータを確認中';

  @override
  String get replicaPublish => 'ライブラリをアップロードして検証中';

  @override
  String get replicaInstall => '端末の保存先を切り替え中';

  @override
  String get replicaRefresh => 'プレビューを更新';

  @override
  String get replicaRecheck => '登録済みのライブラリを確認';

  @override
  String get replicaBusy => '別の処理が実行中です。プレビューと選択内容はこの画面に残ります。完了後にもう一度確定してください。';

  @override
  String get replicaLegacyConflict =>
      '旧版の同期で未解決の競合があります。設定を閉じて「今すぐ同期」を選び、各競合を確認してください。';

  @override
  String get replicaLegacyUncertain =>
      '以前のアップロード結果を確認できていません。設定を閉じて元のアカウントとフォルダーで「今すぐ同期」を実行してください。';

  @override
  String get replicaLocalChanged =>
      'プレビュー後に端末のデータが変更されました。プレビューを更新し、内容を確認してから確定してください。';

  @override
  String get replicaRemoteChanged =>
      'クラウドのライブラリが変更されました。元のフォルダーを再確認し、最新版を確認してください。';

  @override
  String get replicaLegacyBusy =>
      '旧版のクラウドフォルダーがロックされています。旧端末の同期が終わったら再度プレビューしてください。';

  @override
  String get replicaLegacyEmpty =>
      '旧版のデータが見つかりません。フォルダーを確認するか、必要なデータがすべてある場合はこの端末を選んでください。';

  @override
  String get replicaReconcile =>
      'すでにサーバーに登録された可能性があります。フォルダーを残して再確認し、登録済みの場合はそのライブラリに参加してください。';

  @override
  String get replicaLocalReview =>
      '確定すると表示されたフォルダーにこれらの記録と画像をアップロードし、この端末を SQLite に切り替えます。元のファイルは残り、自動同期はオフになります。';

  @override
  String get replicaSource => '初期データを選択';

  @override
  String get backupIncrementalFailed =>
      '増分バックアップに失敗しました。「増分バックアップ」をオフにしてフルバックアップを作成し、記録と参照画像を確認してください。';

  @override
  String get replicaImages => '画像';

  @override
  String get syncPending => 'この端末に未同期の変更があります';

  @override
  String get syncUncertain => 'アップロード結果を次回の同期時にサーバーと照合します。';

  @override
  String get syncRetry => '次の再試行';

  @override
  String get backupActionFailed => '操作を完了できませんでした。空き容量を確認して再試行してください。';

  @override
  String get backupCorrupt => '破損';

  @override
  String get backupRestoredSyncDisabled =>
      'バックアップを復元しました。復元したデータを保護するため、自動同期を無効にしました。';

  @override
  String get backupForceUploadPrompt =>
      '復元したデータを今すぐWebDAVにアップロードしますか？リモートのデータは復元したローカルデータで上書きされます。';

  @override
  String get backupForceUploadSkip => '後で';

  @override
  String get backupForceUploadDone => '強制アップロードが完了しました';

  @override
  String get backupForceUploadFailed => '強制アップロードに失敗しました';

  @override
  String get exportData => 'データをエクスポート';

  @override
  String get exportAsZip => 'ZIPでエクスポート';

  @override
  String get exportAsZipDesc => '完全データアーカイブ（デバイスデータ＋画像）、バックアップや移行用';

  @override
  String get exportAsMarkdown => 'Markdownでエクスポート';

  @override
  String get exportAsMarkdownDesc => 'ネットワーク・データセット情報付きデバイス一覧、LLMパーソナライズ用';

  @override
  String get importData => 'データをインポート';

  @override
  String get exportSuccess => 'データをエクスポートしました';

  @override
  String get importSuccess => 'データをインポートしました';

  @override
  String get importFailed => 'インポートに失敗しました';

  @override
  String get importConfirm => '現在のデータが上書きされます。続行しますか？';

  @override
  String get dataMigration => 'データフォルダを開く';

  @override
  String get dataMigrationDesc => 'アプリケーションデータのディレクトリを開く';

  @override
  String get settingsStorageLocation => '保存場所';

  @override
  String get settingsStoragePathHint => 'データ保存先のディレクトリパスを入力。空欄でデフォルトを使用。';

  @override
  String get settingsDirectoryPath => 'ディレクトリパス';

  @override
  String get settingsResetDefault => 'デフォルトに戻す';

  @override
  String get settingsResetDefaultLocation => 'デフォルトの保存場所に戻しました';

  @override
  String get settingsStoragePathUpdated => '保存場所を更新しました';

  @override
  String get settingsStoragePathFailed => '保存場所を変更できませんでした。';

  @override
  String get settingsStoragePathUnmovedTitle => '一部の項目を移動できませんでした';

  @override
  String settingsStoragePathUnmovedBody(String folder) {
    return '次の項目はまだ $folder にあります。新しい場所へ手動で移動するまで、アプリからは読み込めません：';
  }

  @override
  String totalDevices(int count) {
    return '$count 台のデバイス';
  }

  @override
  String get storageType => '種類';

  @override
  String get storageInterface => 'インターフェース';

  @override
  String get storageTypeSsd => 'SSD';

  @override
  String get storageTypeSdCard => 'SDカード';

  @override
  String get storageTypeHdd => 'HDD';

  @override
  String get storageInterfaceM2Nvme => 'M.2 NVMe';

  @override
  String get storageInterfaceSata25 => '2.5\" SATA';

  @override
  String get storageInterfaceM2Sata => 'M.2 SATA';

  @override
  String get storageInterfaceUsb => 'USB';

  @override
  String get ramType => 'RAMタイプ';

  @override
  String get sortTitle => '並べ替え';

  @override
  String get sortCustom => 'カスタム順';

  @override
  String get sortAlphabetical => '五十音順';

  @override
  String get sortPurchaseDate => '購入日';

  @override
  String get sortReleaseDate => '発売日';

  @override
  String get sortAscending => '昇順';

  @override
  String get sortSubnet => 'サブネット';

  @override
  String get sortGroupByCategory => 'カテゴリでグループ';

  @override
  String get sortReorder => '並べ替え…';

  @override
  String get sortByIp => 'IPアドレス';

  @override
  String get sortExitNodeFirst => '出口ノード優先';

  @override
  String get navNetworks => 'ネットワーク';

  @override
  String get noNetworks => 'ネットワークがありません。＋をタップして追加しましょう！';

  @override
  String get addNetwork => 'ネットワークを追加';

  @override
  String get editNetwork => 'ネットワークを編集';

  @override
  String get deleteNetwork => 'ネットワークを削除';

  @override
  String get deleteNetworkConfirm => 'このネットワークとすべてのデバイス割り当てを削除します。続行しますか？';

  @override
  String get networkName => '名前';

  @override
  String get networkType => '種類';

  @override
  String get networkSubnet => 'サブネット';

  @override
  String get networkGateway => 'ゲートウェイ';

  @override
  String get networkDns => 'DNSサーバー';

  @override
  String get networkNotes => 'メモ';

  @override
  String get networkNotesHint => '設定情報、キー、メモ…';

  @override
  String get networkTypeLan => 'LAN';

  @override
  String get networkTypeTailscale => 'Tailscale';

  @override
  String get networkTypeZerotier => 'ZeroTier';

  @override
  String get networkTypeEasytier => 'EasyTier';

  @override
  String get networkTypeWireguard => 'WireGuard';

  @override
  String get networkTypeOther => 'その他';

  @override
  String get networkDevices => 'デバイス';

  @override
  String get noNetworkDevices => 'このネットワークにはまだデバイスがありません。';

  @override
  String get networkDeviceConfig => 'デバイス設定';

  @override
  String get networkAddressMode => 'アドレスモード';

  @override
  String get addressModeDhcp => 'DHCP';

  @override
  String get addressModeStatic => '静的IP';

  @override
  String get networkIpAddress => 'IPアドレス';

  @override
  String get networkHostname => 'ホスト名';

  @override
  String get networkExitNode => '出口ノード';

  @override
  String get networkPickDevice => 'デバイスを選択';

  @override
  String get removeDevice => 'デバイスを削除';

  @override
  String get removeDeviceConfirm => 'このデバイスをネットワークから削除しますか？';

  @override
  String get settingsConfirm => '確認';

  @override
  String get settingsWebDAVSync => 'WebDAV同期';

  @override
  String get settingsWebDAVServerURL => 'サーバーURL';

  @override
  String get settingsWebDAVUsername => 'ユーザー名';

  @override
  String get settingsWebDAVPassword => 'パスワード';

  @override
  String get settingsWebDAVRemotePath => 'リモートパス';

  @override
  String get settingsWebDAVNextcloud => 'Nextcloud プリセット';

  @override
  String get settingsWebDAVForceUpload => '強制アップロード';

  @override
  String get settingsWebDAVForceDownload => '強制ダウンロード';

  @override
  String get settingsWebDAVForceUploadConfirmTitle => '強制アップロードしますか？';

  @override
  String get settingsWebDAVForceUploadConfirmBody =>
      'リモートのデータと画像をローカルの内容で上書きします。前回の同期以降のリモートの変更は失われます。';

  @override
  String get settingsWebDAVForceDownloadConfirmTitle => '強制ダウンロードしますか？';

  @override
  String get settingsWebDAVForceDownloadConfirmBody =>
      'ローカルのデータと画像をリモートの内容で置き換えます。前回の同期以降のローカルの変更は失われます。';

  @override
  String get syncPhaseConnecting => '接続中…';

  @override
  String syncPhaseDownloadingData(String file, int current, int total) {
    return '$file をダウンロード中（$current/$total）';
  }

  @override
  String syncPhaseMerging(String file) {
    return '$file をマージ中…';
  }

  @override
  String syncPhaseUploadingData(String file) {
    return '$file をアップロード中…';
  }

  @override
  String syncPhaseUploadingImages(int current, int total) {
    return '画像をアップロード中（$current/$total）';
  }

  @override
  String syncPhaseDownloadingImages(int current, int total) {
    return '画像をダウンロード中（$current/$total）';
  }

  @override
  String get commonOk => 'OK';

  @override
  String get settingsWebDAVTestConnection => '接続テスト';

  @override
  String get settingsWebDAVConnectionSuccess => '接続に成功しました';

  @override
  String get settingsWebDAVConnectionFailed => '接続に失敗しました';

  @override
  String get settingsWebDAVConfigSaved => '設定を保存しました';

  @override
  String get settingsWebDAVSyncNow => '今すぐ同期';

  @override
  String get settingsWebDAVSyncing => '同期中…';

  @override
  String get settingsWebDAVSyncSuccess => '同期が完了しました';

  @override
  String get settingsWebDAVSyncFailed => '同期に失敗しました';

  @override
  String settingsWebDAVSyncImageWarnings(int count) {
    return '同期完了（画像$count件の転送に失敗）';
  }

  @override
  String get settingsWebDAVAutoSync => '自動同期';

  @override
  String get settingsWebDAVAutoSyncDesc => '編集後やアプリ再開時に自動的に同期します';

  @override
  String get settingsWebDAVDisconnect => '切断';

  @override
  String get settingsWebDAVConfigRemoved => '設定を削除しました';

  @override
  String get settingsWebDAVAutoSyncFailed => '自動同期失敗';

  @override
  String get settingsWebDAVAutoSyncConflict => '自動同期で競合を検出';

  @override
  String get settingsWebDAVLastSuccess => '前回の同期成功';

  @override
  String get backupRestoreModules => '復元するモジュールを選択';

  @override
  String get backupSelectAll => 'すべて選択';

  @override
  String get backupModuleDevices => 'デバイス';

  @override
  String get backupModuleNetworks => 'ネットワーク';

  @override
  String get backupModuleDatasets => 'データセット';

  @override
  String get navDataSets => 'データセット';

  @override
  String get noDataSets => 'データセットがありません。＋をタップして追加しましょう！';

  @override
  String get addDataSet => 'データセットを追加';

  @override
  String get editDataSet => 'データセットを編集';

  @override
  String get deleteDataSet => 'データセットを削除';

  @override
  String deleteDataSetConfirm(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get dataSetName => '名前';

  @override
  String get dataSetEmoji => '絵文字';

  @override
  String get dataSetStorages => 'コピーを置くストレージ';

  @override
  String get dataSetNoDeviceStorages => 'ストレージを持つデバイスが見つかりません';

  @override
  String get mapViewDevices => 'デバイスマップ';

  @override
  String get mapViewNetworkDevices => 'ネットワークデバイスマップ';

  @override
  String get mapNoLocations => '位置情報が設定されているデバイスがありません。';

  @override
  String get deviceEmoji => '絵文字';

  @override
  String get deviceImage => '画像';

  @override
  String get devicePickImage => '画像を選択';

  @override
  String get deviceChangeImage => '変更';

  @override
  String get deviceChooseThumbnail => 'サムネイル';

  @override
  String get deviceThumbnailAutomatic => '自動';

  @override
  String get deviceThumbnailSearch => 'サムネイルを検索';

  @override
  String get deviceEditImage => '画像を編集';

  @override
  String get imageEditorTitle => '画像を編集';

  @override
  String get imageEditorUse => '使用';

  @override
  String get imageEditorUseOriginal => '元の画像を使用';

  @override
  String get imageEditorCropHint => 'ドラッグとズームで残す部分を選択';

  @override
  String get imageEditorRemoveBackground => '背景を除去';

  @override
  String get imageEditorRemoveBackgroundDesc => '端につながる単色の背景を消去します';

  @override
  String get imageEditorTolerance => '許容値';

  @override
  String get imageEditorRoundedCorners => '角丸';

  @override
  String get imageEditorRoundedCornersDesc => '雑多な背景の上でぴったり切り抜いたスマホやタブレット向け';

  @override
  String get imageEditorSizeInCircle => '円内のサイズ';

  @override
  String get imageEditorReset => 'リセット';

  @override
  String get imageEditorDecodeFailed => 'この画像は編集できないため、そのまま使用します';

  @override
  String get deviceRemoveIcon => 'アイコンを削除';

  @override
  String get deviceSerialNumber => 'シリアル番号';

  @override
  String get storageBrand => 'ブランド';

  @override
  String get storageSerialNumber => 'シリアル番号';

  @override
  String get storageStatus => '状態';

  @override
  String get storageStatusOk => '正常';

  @override
  String get storageStatusFailed => '故障';

  @override
  String get storageStatusOffline => 'オフライン';

  @override
  String get storageStatusNote => '状態メモ';

  @override
  String get storageStatusNoteHint => '例：2026-09-30 にアレイから脱落';

  @override
  String get storageArrays => 'RAID アレイ';

  @override
  String get storageArrayAdd => 'RAID アレイを追加';

  @override
  String get storageArrayRemove => 'RAID アレイを削除';

  @override
  String get storageArrayName => 'アレイ名';

  @override
  String get storageArrayNameHint => '例：プール 1';

  @override
  String get storageArrayLevel => 'RAID レベル';

  @override
  String get storageArrayMembers => 'メンバードライブ';

  @override
  String get storageArrayHint =>
      'アレイ上のデータは、何台のドライブにまたがっても 1 つのコピーとして数えます。1 台のドライブは最大 1 つのアレイに属します。';

  @override
  String get storageArrayNoMembers => '先に上でストレージを追加してください。';

  @override
  String get storageArrayDegraded => 'デグレード';

  @override
  String get storageArrayUnavailable => 'データ消失';

  @override
  String storageArraySummary(String level, int count) {
    return '$level · ドライブ $count 台';
  }

  @override
  String storageInArray(String array) {
    return '$array に所属';
  }

  @override
  String dataSetCopiesUnavailable(int count) {
    return '$count 件が利用不可';
  }

  @override
  String get dataSetNoAvailableCopy => '利用可能なコピーなし';

  @override
  String get dataSetTopologyLegendUnavailable => '故障ドライブ上のコピー';

  @override
  String get fetchFromInternet => 'オンライン検索';

  @override
  String get searchDeviceInfo => 'デバイス情報を取得';

  @override
  String get searchHint => 'デバイス名を検索…';

  @override
  String get searchButton => '検索';

  @override
  String get searchNoResults => '結果が見つかりません';

  @override
  String searchSourceBlocked(String source) {
    return '$source が自動アクセスをブロックしました';
  }

  @override
  String searchSourceUnreachable(String source) {
    return '$source に接続できませんでした';
  }

  @override
  String searchSourceMarkupChanged(String source) {
    return '$source のページ構成が変更されました。アプリの更新が必要です';
  }

  @override
  String get searchAllSourcesFailed => 'どのソースにも接続できませんでした';

  @override
  String get searchPartialFailure => '一部のソースが応答しませんでした';

  @override
  String get searchApply => '適用';

  @override
  String get searchCurrent => '現在';

  @override
  String get searchFetched => '取得';

  @override
  String get searchDeviceImage => 'デバイス画像';

  @override
  String get searchFetchImage => 'ダウンロード';

  @override
  String get searchFetchingDetail => '詳細を取得中…';

  @override
  String get searchCpuInfo => 'CPU を検索';

  @override
  String get searchGpuInfo => 'GPU を検索';

  @override
  String get searchCpuHint => 'CPUモデルを入力…';

  @override
  String get searchGpuHint => 'GPUモデルを入力…';

  @override
  String get searchTemplatePlaceholder => '検索…';

  @override
  String get cpuPresetSearch => 'CPUを検索…';

  @override
  String get gpuPresetSearch => 'GPUを検索…';

  @override
  String get cpuArchHint => '例：ARM Cortex-A78、x86-64';

  @override
  String get cpuFreqHint => '例：3.5 GHz';

  @override
  String get cpuCacheHint => '例：L2 4MB / L3 32MB';

  @override
  String get gpuArchHint => '例：Ada Lovelace、RDNA 3';

  @override
  String get ramHint => '例：16';

  @override
  String get storageCapacityHint => '例：512';

  @override
  String get storageBrandHint => '例：Samsung、WD';

  @override
  String get screenSizeHint => '例：6.7\"';

  @override
  String get batteryHint => '例：5000 mAh';

  @override
  String get osHint => '例：Windows 11、Android 15';

  @override
  String get locationHint => '例：自宅、オフィス、東京DC';

  @override
  String get networkSubnetHint => '例：192.168.1.0/24、100.64.0.0/10';

  @override
  String get networkGatewayHint => '例：192.168.1.1';

  @override
  String get networkDnsHint => '例：8.8.8.8、1.1.1.1';

  @override
  String get networkIpHint => '例：192.168.1.100';

  @override
  String get networkHostnameHint => '例：my-server';

  @override
  String get backupModuleImages => '画像';

  @override
  String syncConflictTitle(String name) {
    return '同期の競合：$name';
  }

  @override
  String get syncConflictBody => 'このレコードは最後の同期以降、両端で変更されています。';

  @override
  String get syncConflictLocalVersion => 'ローカル版：';

  @override
  String get syncConflictRemoteVersion => 'リモート版：';

  @override
  String syncConflictModifiedAt(String time) {
    return '更新日時: $time';
  }

  @override
  String syncConflictRecordId(String id) {
    return 'ID: $id';
  }

  @override
  String get syncConflictKeepLocal => 'ローカルを保持';

  @override
  String get syncConflictKeepRemote => 'リモートを保持';

  @override
  String get trayShow => '表示';

  @override
  String get trayQuit => '終了';

  @override
  String get settingsMinimizeToTray => 'トレイに最小化';

  @override
  String get settingsCloseToTray => '閉じるときトレイに格納';

  @override
  String get settingsAutoStart => '起動時に自動実行';

  @override
  String get settingsApiServer => 'APIサーバー設定';

  @override
  String get settingsApiEnabled => 'ローカルAPIサーバー';

  @override
  String get settingsApiListenAddress => 'リッスンアドレス';

  @override
  String get settingsApiPort => 'ポート';

  @override
  String get settingsApiUsername => 'ユーザー名';

  @override
  String get settingsApiPassword => 'パスワード';

  @override
  String settingsApiRunning(int port) {
    return 'ポート$portで実行中';
  }

  @override
  String get settingsApiStopped => '停止中';

  @override
  String get settingsApiNeedCredentials =>
      'localhost以外でリッスンする場合、ユーザー名とパスワードを設定してください';

  @override
  String settingsApiRestarted(int port) {
    return 'APIサーバーをポート$portで再起動しました';
  }

  @override
  String get settingsDesktop => 'デスクトップ';

  @override
  String get lifecycleAndFinance => 'ライフサイクルと費用';

  @override
  String get deviceStatus => 'ステータス';

  @override
  String get statusInService => '稼働中';

  @override
  String get statusRetired => '退役済み';

  @override
  String get statusSold => '売却済み';

  @override
  String get filterAll => 'すべて';

  @override
  String get deviceRetired => '退役済み';

  @override
  String get deviceRetiredDate => '退役日';

  @override
  String get deviceSold => '売却済み';

  @override
  String get acquisitionType => '取得方法';

  @override
  String get acquisitionPurchased => '一括購入';

  @override
  String get acquisitionLeased => 'リース';

  @override
  String get acquisitionPurchasedWithSubscription => '購入 + サブスク';

  @override
  String get acquisitionOther => 'その他';

  @override
  String get optionalNone => '未設定';

  @override
  String get purchasePrice => '購入価格';

  @override
  String get soldPrice => '売却価格';

  @override
  String get priceAmount => '金額';

  @override
  String get exchangeRateAuto => '自動為替レートを使う';

  @override
  String get exchangeRateAutoDisabled =>
      '設定で自動更新が無効です。保存済みレートまたは内蔵の予備レートを使用します。';

  @override
  String get exchangeRateManual => '手動為替レート';

  @override
  String exchangeRateManualHint(String from, String to) {
    return '1 $from = ? $to';
  }

  @override
  String get exchangeRateManualRequired => '手動為替レートを入力してください。';

  @override
  String get exchangeRateUnavailable => '為替レートを取得できません。レートを更新するか手動で入力してください。';

  @override
  String get recurringCosts => '継続費用';

  @override
  String get recurringCostType => '種類';

  @override
  String get recurringCostName => '名前';

  @override
  String get recurringCostNameHint => '例: AppleCare+、リース料金';

  @override
  String get recurringCostPrice => '継続価格';

  @override
  String get recurringCostLease => 'リース';

  @override
  String get recurringCostInsurance => '保険';

  @override
  String get recurringCostSubscription => 'サブスク';

  @override
  String get recurringCostOther => 'その他';

  @override
  String get billingCycle => '請求周期';

  @override
  String get billingMonthly => '毎月';

  @override
  String get billingYearly => '毎年';

  @override
  String get financialOverview => '財務概要';

  @override
  String get financialTotalCost => '総コスト';

  @override
  String get financialDailyCost => '日次コスト';

  @override
  String get financialAssetDistribution => '資産分布';

  @override
  String get financialDailyCostLogTrend => '日次コスト推移（対数）';

  @override
  String get financialDevicesWithFinance => '記録済み';

  @override
  String get financialHistory => '履歴';

  @override
  String get financialFutureTrend => '将来推移';

  @override
  String get financialRange1Year => '1年';

  @override
  String get financialRange3Years => '3年';

  @override
  String get financialRangeAll => 'すべて';

  @override
  String get financialNoData => '財務データがありません';

  @override
  String get settingsDefaultCurrency => '既定通貨';

  @override
  String get settingsAutoUpdateExchangeRates => '為替レートを自動更新';

  @override
  String get settingsRefreshExchangeRates => '為替レートを更新';

  @override
  String get exchangeRateUpdated => '為替レートを更新しました';

  @override
  String get exchangeRateUpdateFailed => '為替レートの更新に失敗しました';

  @override
  String get navServices => 'サービス';

  @override
  String get servicesOverview => '概要';

  @override
  String get servicesByDevice => 'デバイス';

  @override
  String get serviceRoutes => 'ルート';

  @override
  String get servicePorts => 'ポート';

  @override
  String get noServices => 'サービスがありません。デバイス上のサービスを追加して、ポートとルートを記録できます。';

  @override
  String get noServiceRoutes => 'サービスルートがありません。';

  @override
  String get addService => 'サービスを追加';

  @override
  String get editService => 'サービスを編集';

  @override
  String get deleteService => 'サービスを削除';

  @override
  String deleteServiceConfirm(String name) {
    return 'サービス「$name」を削除しますか？このサービスからのルートも削除されます。';
  }

  @override
  String get serviceName => 'サービス名';

  @override
  String get serviceNameRequired => 'サービス名を入力してください。';

  @override
  String get serviceDevice => 'デバイス';

  @override
  String get serviceTemplate => 'テンプレート';

  @override
  String get serviceCustom => 'カスタムサービス';

  @override
  String get servicePickTemplate => 'サービステンプレートを選択';

  @override
  String get serviceCustomTemplateDesc => '空のサービス記録から開始します';

  @override
  String get serviceFeaturedTemplate => 'おすすめ';

  @override
  String get serviceIcon => 'アイコン名';

  @override
  String get serviceKind => '種類';

  @override
  String get serviceRuntime => '実行方式';

  @override
  String get serviceState => '状態';

  @override
  String get serviceEndpoints => 'エンドポイント';

  @override
  String get serviceEndpoint => 'エンドポイント';

  @override
  String get addServiceEndpoint => 'エンドポイントを追加';

  @override
  String get editServiceEndpoint => 'エンドポイントを編集';

  @override
  String get serviceEndpointLabel => 'ラベル';

  @override
  String get serviceProtocol => 'プロトコル';

  @override
  String get serviceTransport => 'トランスポート';

  @override
  String get servicePort => 'ポート';

  @override
  String get servicePortEnd => '終了ポート';

  @override
  String get serviceBindAddress => 'バインドアドレス';

  @override
  String get servicePath => 'パス';

  @override
  String get serviceScope => 'スコープ';

  @override
  String get servicePrimaryEndpoint => '主要エンドポイント';

  @override
  String get serviceDockerCompose => 'Docker Compose';

  @override
  String get copyServiceCompose => 'Composeをコピー';

  @override
  String get serviceComposeCopied => 'Docker Composeをコピーしました';

  @override
  String get addServiceRoute => 'ルートを追加';

  @override
  String get editServiceRoute => 'ルートを編集';

  @override
  String get deleteServiceRoute => 'ルートを削除';

  @override
  String deleteServiceRouteConfirm(String name) {
    return 'ルート「$name」を削除しますか？';
  }

  @override
  String get serviceRouteName => 'ルート名';

  @override
  String get routeSourceService => '元サービス';

  @override
  String get serviceAccessLevel => 'アクセスレベル';

  @override
  String get serviceFinalUrl => '最終URL / アドレス';

  @override
  String get serviceAddAccess => 'アクセス方式を追加';

  @override
  String get serviceAdvancedRoute => '詳細ルート';

  @override
  String get serviceTopology => 'サービストポロジー';

  @override
  String get serviceTopologyHint =>
      'トポロジーを開くと、ノードを選んでそのルートを確認したり、デバイス・レーン・テキストで絞り込んだり、ズーム、回転、PNGエクスポートができます。';

  @override
  String get serviceOpenTopology => 'トポロジーを開く';

  @override
  String get serviceRotateTopology => 'トポロジーを回転';

  @override
  String get serviceExportTopologyImage => 'PNGを書き出し';

  @override
  String get shareCopy => 'コピー';

  @override
  String get shareCopied => '画像をクリップボードにコピーしました';

  @override
  String get shareSaveAs => '名前を付けて保存';

  @override
  String get shareSaved => '画像を保存しました';

  @override
  String get shareFailed => '共有に失敗しました';

  @override
  String get serviceAccessMethod => 'アクセス方式';

  @override
  String get serviceRelayService => '中継 / プロキシサービス';

  @override
  String get serviceRemoteDevice => 'リモートデバイス / VPS';

  @override
  String get serviceRemoteHost => 'リモートホスト / IP';

  @override
  String get serviceRemotePort => 'リモートポート';

  @override
  String get serviceRemotePortRequired => '有効なリモートポートを入力してください。';

  @override
  String get serviceDomains => 'ドメイン / 公開先';

  @override
  String get serviceDomainsHint => 'ポートマッピングでは任意です。1行に1つ、またはカンマ区切りで入力します。';

  @override
  String get serviceAccessTargetsHint =>
      '1行に1つのURLまたはアドレスを入力します。複数入力しても同じアクセスルートにまとめます。';

  @override
  String get serviceAccessTargetRequired => '少なくとも1つのURLまたはアドレスを入力してください。';

  @override
  String get routeHops => 'ルートホップ';

  @override
  String get addRouteHop => 'ホップを追加';

  @override
  String get editRouteHop => 'ホップを編集';

  @override
  String get routeHopType => 'ホップ種別';

  @override
  String get routeMethod => '方式';

  @override
  String get routeHopService => 'ホップサービス';

  @override
  String get routeManualHop => '手動ホップ';

  @override
  String get routeHopLabel => 'ホップラベル';

  @override
  String get routeScheme => 'スキーム';

  @override
  String get routeHost => 'ホスト';

  @override
  String get activeServices => '稼働サービス';

  @override
  String get serviceDevices => 'デバイス';

  @override
  String get publicRoutes => '公開ルート';

  @override
  String get serviceWarnings => '警告';

  @override
  String get servicePortConflicts => 'ポート競合';

  @override
  String get servicePortUsage => 'ポート使用状況';

  @override
  String get servicePotentialConflict => '可能性';

  @override
  String get serviceAnyAddress => '任意アドレス';

  @override
  String servicePortConflict(String device, int port) {
    return '$device: ポート $port は複数のサービスで使われている可能性があります';
  }

  @override
  String get serviceRoutePreview => 'ルートプレビュー';

  @override
  String get serviceMoveUp => '上へ';

  @override
  String get serviceMoveDown => '下へ';

  @override
  String serviceWarningMissingDevice(String name) {
    return '$name: デバイスが見つかりません';
  }

  @override
  String serviceWarningInactiveDevice(String name) {
    return '$name: デバイスは稼働中ではありません';
  }

  @override
  String serviceWarningMissingNetwork(String name) {
    return '$name: エンドポイントのネットワークが見つかりません';
  }

  @override
  String serviceWarningMissingSource(String name) {
    return '$name: 元サービスが見つかりません';
  }

  @override
  String serviceWarningMissingSourceEndpoint(String name) {
    return '$name: 元エンドポイントが見つかりません';
  }

  @override
  String serviceWarningMissingHopService(String name) {
    return '$name: ホップサービスが見つかりません';
  }

  @override
  String serviceWarningMissingHopEndpoint(String name) {
    return '$name: ホップエンドポイントが見つかりません';
  }

  @override
  String serviceWarningMissingHopDevice(String name) {
    return '$name: ホップデバイスが見つかりません';
  }

  @override
  String serviceWarningEmptyRoute(String name) {
    return '$name: ルートにホップがありません';
  }

  @override
  String serviceWarningPublicRouteMissingUrl(String name) {
    return '$name: 公開ルートに最終URLがありません';
  }

  @override
  String serviceWarningDuplicateFinalUrl(String name) {
    return '$name: 最終URLが重複しています';
  }

  @override
  String serviceCount(int count) {
    return '$count 件のサービス';
  }

  @override
  String serviceRouteCount(int count) {
    return '$count 件のルート';
  }

  @override
  String get serviceHopTypeOrigin => 'オリジン';

  @override
  String get serviceHopTypeReverseProxy => 'リバースプロキシ';

  @override
  String get serviceHopTypeTunnel => 'トンネル';

  @override
  String get serviceHopTypePortForward => 'ポート転送';

  @override
  String get serviceHopTypePublicEndpoint => '公開エンドポイント';

  @override
  String get serviceHopTypeInternalEndpoint => '内部エンドポイント';

  @override
  String get serviceHopTypeDns => 'DNS';

  @override
  String get serviceHopTypeManual => '手動';

  @override
  String get serviceMethodDirect => '直接接続';

  @override
  String get serviceMethodCustom => 'カスタム';

  @override
  String get serviceMethodRouterPortForward => 'ルーターのポート転送';

  @override
  String get serviceAccessLevelLan => 'LAN';

  @override
  String get serviceAccessLevelVpn => 'VPN';

  @override
  String get serviceAccessLevelPublic => '公開';

  @override
  String get serviceAccessLevelAuthenticated => '公開（ログイン必須）';

  @override
  String get serviceAccessLevelCustom => 'カスタム';

  @override
  String get serviceLaneLocal => 'LAN / Wi-Fi';

  @override
  String get serviceLaneVpn => 'VPN / Tailscale';

  @override
  String get serviceLanePublic => '公開 / VPS';

  @override
  String get serviceRoleLocalDevice => 'ローカルデバイス';

  @override
  String get serviceRoleRemoteDevice => 'リモート / VPS デバイス';

  @override
  String get serviceRoleLocalService => 'ローカルサービス';

  @override
  String get serviceRoleRemoteService => 'リモートサービス';

  @override
  String get serviceRoleLocalEndpoint => 'ローカルエンドポイント';

  @override
  String get serviceRoleLanAccess => 'LAN / Wi-Fi アクセス';

  @override
  String get serviceRoleVpnAccess => 'VPN / Tailscale アクセス';

  @override
  String get serviceRolePublicRelay => '公開リレー';

  @override
  String get serviceRoleRemotePublicEntry => 'リモート公開エントリ';

  @override
  String get serviceRoleDomain => 'ドメイン / URL';

  @override
  String get servicePatternDirect => '直接接続（LAN / VPN）';

  @override
  String get servicePatternDirectDesc => '自宅や VPN 経由で、サービス自身のアドレスに直接アクセスします。';

  @override
  String get servicePatternReverseProxyDesc =>
      'Caddy・Nginx・Traefik がホスト名で公開します。';

  @override
  String get servicePatternCloudflareTunnelDesc =>
      'Cloudflare Tunnel で公開し、ポート開放は不要です。';

  @override
  String get servicePatternPangolinDesc => '通常は VPS 上の Pangolin サーバー経由で公開します。';

  @override
  String get servicePatternFrpDesc => 'VPS 上の FRP サーバーが公開ポートを転送します。';

  @override
  String get servicePatternRouterPortForwardDesc => '自宅のルーターが公開ポートを転送します。';

  @override
  String get servicePatternTailscaleFunnelDesc =>
      'Tailscale Funnel でインターネットに共有します。';

  @override
  String get serviceAccessPathAdd => 'アクセス経路を追加';

  @override
  String get serviceAccessPathEdit => 'アクセス経路を編集';

  @override
  String get serviceAccessStepSource => 'サービスとポート';

  @override
  String get serviceAccessStepPattern => 'どのようにアクセスしますか？';

  @override
  String get serviceAccessStepDetails => '詳細';

  @override
  String get serviceAccessPickService => 'サービスを選択';

  @override
  String get serviceAccessSearchServices => 'サービス・デバイス・ポートを検索';

  @override
  String get serviceAccessSuggested => 'おすすめ';

  @override
  String get serviceAccessOtherServices => 'その他のサービス';

  @override
  String get serviceAccessNoEndpointsHint => 'ポートが未登録です。追加してください';

  @override
  String get serviceAccessCustomPattern => 'カスタム / 複数ホップ';

  @override
  String get serviceAccessCustomPatternDesc => '詳細エディターで任意のチェーンを1ホップずつ組み立てます。';

  @override
  String get serviceAccessReachability => 'アクセスできる範囲';

  @override
  String get serviceAccessViaProxy => '先にリバースプロキシを経由';

  @override
  String get serviceAccessViaProxyHint => '例：同じマシンの Caddy を経由してからトンネルへ。';

  @override
  String get serviceAccessProxyService => 'プロキシサービス';

  @override
  String get serviceAccessCreateProxy => 'プロキシサービスを作成…';

  @override
  String get serviceAccessFrpServer => 'FRP サーバー';

  @override
  String get serviceAccessRelayOptional => '中継サービス（任意）';

  @override
  String get serviceAccessCreateRelay => '中継サービスを作成…';

  @override
  String get serviceAccessIngress => '受信ポート';

  @override
  String get serviceAccessIngressHint => 'FRP クライアントが接続するポートです。';

  @override
  String get serviceAccessRouter => 'ルーター機器（任意）';

  @override
  String get serviceAccessPublicHost => '公開ホスト / DDNS（任意）';

  @override
  String get serviceAccessPublicPort => '公開ポート';

  @override
  String serviceAccessUseSuggestion(String target) {
    return '$target を使う';
  }

  @override
  String get serviceAccessMissingSource => 'アクセスするサービスを選んでください。';

  @override
  String get serviceAccessMissingProxy => 'リバースプロキシのサービスを選んでください。';

  @override
  String get serviceAccessMissingRelay => '中継サービスを選んでください。';

  @override
  String get serviceAccessInvalidPort => '1〜65535 の公開ポートを入力してください。';

  @override
  String get serviceAccessSaveFirst => '強調表示された項目を先に入力してください。';

  @override
  String get serviceAccessWarningNoIngress => 'この FRP サーバーには受信用のエンドポイントがありません。';

  @override
  String get serviceAccessWarningSameDevice => 'FRP サーバーがサービスと同じデバイスで動いています。';

  @override
  String get serviceAccessAdvancedEditor => '詳細エディター';

  @override
  String get serviceAccessGuidedEditor => 'ガイド付きエディター';

  @override
  String get serviceAccessLaneField => 'トポロジーのレーン';

  @override
  String get serviceAccessLaneAuto => '自動（方式から判断）';

  @override
  String get serviceTopologyFilters => 'フィルター';

  @override
  String get serviceTopologyFilterDevices => 'デバイス';

  @override
  String get serviceTopologyFilterAllDevices => 'すべてのデバイス';

  @override
  String get serviceTopologyFilterLanes => 'レーン';

  @override
  String get serviceTopologyFilterSearch => 'サービス・ノード・ドメインを検索';

  @override
  String get serviceTopologyFilterClear => 'フィルターをクリア';

  @override
  String get serviceTopologyNoMatch => '条件に一致する項目がありません。';

  @override
  String get serviceTopologyLegend => '凡例';

  @override
  String serviceTopologySelected(String name) {
    return '選択中：$name';
  }

  @override
  String get serviceTopologyClearSelection => '選択を解除';

  @override
  String get serviceTopologyFit => '全体表示';

  @override
  String get serviceTopologyReset => 'リセット';

  @override
  String get serviceTopologyGroupByDevice => 'デバイスごとにまとめる';

  @override
  String get serviceTopologyAddAccessFromHere => 'ここからアクセス経路を追加';

  @override
  String get serviceTopologyExposeThroughRelay => 'この中継でサービスを公開';

  @override
  String get serviceTopologyAddServiceToTarget => 'この宛先に別のサービスを追加';

  @override
  String get serviceTopologyAddAccessOnDevice => 'このデバイスのサービスにアクセス経路を追加';

  @override
  String serviceTopologyRelayServiceSubtitle(String method) {
    return '$method サービス';
  }

  @override
  String get serviceTopologyRouteFocusHint =>
      'ルートをタップするとそれだけを強調し、もう一度タップすると全体に戻ります。';

  @override
  String get serviceTopologySelectNodeHint => 'ノードを選ぶと詳細とルートが表示されます。';

  @override
  String get backupModuleServices => 'サービス';

  @override
  String get listColumns => '列数';

  @override
  String get listColumnsAuto => '自動';

  @override
  String listColumnsCount(int count) {
    return '$count 列';
  }

  @override
  String get settingsSelectItem => '左のリストから項目を選択してください';

  @override
  String get aiSectionTitle => 'オンデバイスAI';

  @override
  String get aiUseOnDevice => 'オンデバイスAIを使う';

  @override
  String get aiUseOnDeviceDesc =>
      '初期状態ではオフです。この端末に内蔵されたモデルで、財務概要、サービス、データセットの各ページに短い要約と提案を書きます。何も端末の外に送信されず、結果もこの端末にだけ保存されます。';

  @override
  String get aiNotSupportedHere => 'このプラットフォームではオンデバイスAIを利用できません。';

  @override
  String get aiStatusAvailable => '利用可能';

  @override
  String get aiStatusUnavailable => 'この端末では利用できません';

  @override
  String get aiStatusUnreachable => 'オンデバイスモデルに接続できませんでした';

  @override
  String get aiStatusUnknown => 'このバージョンでは認識できない状態が端末から返されました';

  @override
  String get aiStatusDownloadable => '初回のみダウンロードが必要';

  @override
  String get aiStatusDownloading => 'モデルを準備中…';

  @override
  String get aiStatusNotEnabled => 'Apple Intelligence がオフになっています';

  @override
  String get aiStatusUnsupportedApple =>
      'Apple Intelligence に対応した iOS 26 または macOS 26 が必要です';

  @override
  String get aiTurnOnAppleIntelligence =>
      '設定アプリで Apple Intelligence をオンにしてから、再確認してください。';

  @override
  String get aiCheckAgain => '再確認';

  @override
  String get aiDownload => 'ダウンロード';

  @override
  String aiDownloadedBytes(String megabytes) {
    return '$megabytes MB ダウンロード済み';
  }

  @override
  String get aiDownloadNote =>
      'モデルをダウンロードするのはこのアプリではなくAndroidで、「ダウンロード」をタップしたときだけです。';

  @override
  String get aiPreferFast => '高速なモデルを使う';

  @override
  String get aiPreferFastBody => '答えが早く返り、たいていは短めになります。';

  @override
  String get aiModelStorageNote =>
      'モデルはAndroidが管理し、ほかのアプリとも共有されるため、ここから削除することはできません。';

  @override
  String get aiModelAppleNote => 'モデルは Apple Intelligence の一部で、システムが管理します。';

  @override
  String get aiTechnicalDetails => '技術情報';

  @override
  String aiCoreVersion(String version) {
    return 'AICore $version';
  }

  @override
  String get aiCoreMissing => 'この端末にはAICoreがインストールされていません。';

  @override
  String get aiGeneratedLabel => 'この端末で生成 — 誤りを含む可能性があります';

  @override
  String get aiClearInsights => '生成したインサイトを消去';

  @override
  String get aiClearInsightsBody => 'この端末にだけ保存されており、次にページを開いたときに再生成されます。';

  @override
  String get aiClearInsightsDone => '生成したインサイトを消去しました';

  @override
  String get aiInsightTitle => 'AIインサイト';

  @override
  String get aiRegenerate => '再生成';

  @override
  String get aiGenerating => '考え中…';

  @override
  String aiGeneratedAt(String time) {
    return '$time に生成';
  }

  @override
  String get aiInsightFailed => '今回はモデルが回答できませんでした。';

  @override
  String get aiInsightSkipped => 'モデルはこのデータへのコメントを控えました。';

  @override
  String get aiQuotaHint => 'この端末の本日のモデル利用上限に達しました。明日もう一度お試しください。';

  @override
  String get aiForegroundHint => 'モデルの処理中はアプリを開いたままにしてください。';

  @override
  String get aiLanguageUnsupported => 'オンデバイスモデルはこの言語で書けません。';

  @override
  String get aiOpenSettings => '設定';

  @override
  String get aiFinanceCosts => 'コスト';

  @override
  String get aiFinanceRecurring => '継続費用';

  @override
  String get settingsUiStyle => 'インターフェーススタイル';

  @override
  String get settingsUiStyleDesc =>
      'Expressive は丸みのある形、太めの見出し、フローティングナビゲーションバーを使います。Material 3 は全幅バーの標準デザインです。';

  @override
  String get settingsUiStyleMaterial3 => 'Material 3';

  @override
  String get settingsUiStyleExpressive => 'Expressive';

  @override
  String get settingsNavPlacement => 'ナビゲーションの位置';

  @override
  String get settingsNavPlacementDesc =>
      '常に下部、ワイド画面（折りたたみ端末を開いたとき、タブレット、デスクトップ）のみサイド、または常にサイド（スマートフォンでは非推奨）。';

  @override
  String get settingsNavPlacementBottom => '下部';

  @override
  String get settingsNavPlacementSideOnWide => 'ワイドはサイド';

  @override
  String get settingsNavPlacementSide => 'サイド';

  @override
  String get settingsRailSide => 'サイドナビゲーションの位置';

  @override
  String get settingsRailSideDesc => 'ナビゲーションレールをウィンドウのどちら側に表示するかです。';

  @override
  String get settingsRailSideLeft => '左';

  @override
  String get settingsRailSideRight => '右';

  @override
  String get backupModuleProfile => 'プロフィール';

  @override
  String get profileTitle => 'プロフィール';

  @override
  String get profileName => '名前';

  @override
  String get profileNamePlaceholder => '名前を設定';

  @override
  String get profileEditHint => '名前とアバターはデバイス間で同期されます';

  @override
  String get profileChangeAvatar => 'アバターを選択';

  @override
  String get profileRemoveAvatar => '削除';

  @override
  String get profileAvatarError => 'この画像は使用できません';

  @override
  String get profileOpenSettings => 'プロフィールと設定';

  @override
  String get profileAdjustAvatar => 'アバターを調整';

  @override
  String get profileAvatarRotate => '回転';

  @override
  String get profileAvatarReset => 'リセット';

  @override
  String get profileAvatarEditorHint => 'ドラッグで移動、ピンチまたはスクロールで拡大縮小します。';

  @override
  String get topologyZoomIn => '拡大';

  @override
  String get topologyZoomOut => '縮小';

  @override
  String get topologyGestureHint =>
      'タップで選択。ドラッグで移動、ピンチまたは Ctrl + スクロールでズーム、スクロールホイールで表示を移動（Shift で横方向）。';

  @override
  String get dataSetGroupBy => 'グループ';

  @override
  String get dataSetGroupNone => 'グループなし';

  @override
  String get dataSetGroupByDevice => 'デバイス別';

  @override
  String get dataSetGroupByStorage => 'ストレージ別';

  @override
  String get dataSetUnlinked => 'どのストレージにもない';

  @override
  String dataSetCopies(int count) {
    return 'コピー $count 件';
  }

  @override
  String get dataSetSingleCopy => 'コピーが 1 件のみ';

  @override
  String dataSetAlsoOn(String places) {
    return 'ほかの場所：$places';
  }

  @override
  String dataSetStorageFallback(int number) {
    return 'ストレージ $number';
  }

  @override
  String get dataSetStoragesHint => 'チェックした各ストレージにこのデータセットの完全なコピーがあります。';

  @override
  String get dataSetTopology => 'データセットトポロジー';

  @override
  String get dataSetTopologyEmpty => 'ストレージにあるデータセットはまだありません。';

  @override
  String get dataSetTopologySelectHint =>
      'デバイス、ストレージ、データセットを選択すると、コピーの場所が表示されます。';

  @override
  String get dataSetTopologyShowLinks => '同期ラインを表示';

  @override
  String get dataSetTopologyShowEmpty => 'データセットのないデバイスも表示';

  @override
  String get dataSetTopologyNoDataSets => 'データセットなし';

  @override
  String get dataSetTopologyLegendDevice => 'デバイス';

  @override
  String get dataSetTopologyLegendStorage => 'ストレージ';

  @override
  String get dataSetTopologyLegendDataSet => 'データセットのコピー';

  @override
  String get dataSetTopologyLegendSync => '同じデータセットのコピー';

  @override
  String get dataSetTopologyCopiesTitle => 'コピー';

  @override
  String get aiGpuTitle => 'ローカルモデルで GPU を使う';

  @override
  String get aiGpuDescription =>
      '対応する端末では高速になります。GPU でモデルを読み込めない・実行できない場合は CPU に切り替え、そのことを記憶します。';

  @override
  String get aiGpuUnavailable =>
      'この端末では検証済みの GPU サポートがありません。ローカルモデルは CPU で動作します。';

  @override
  String get aiDiagnosticsCopy => 'コピー';

  @override
  String get aiDiagnosticsCopied => '技術的な詳細をコピーしました';

  @override
  String get aiDiagnosticsNotIncluded => 'このバージョンには含まれていません';

  @override
  String get aiCustomModelAdd => 'カスタムモデルを追加';

  @override
  String get aiCustomModelRepository => 'Hugging Face リポジトリ';

  @override
  String get aiCustomModelRepositoryHint =>
      'owner/name または huggingface.co のリンク';

  @override
  String get aiCustomModelList => 'ファイルを表示';

  @override
  String get aiCustomModelNoFiles => 'このリポジトリには GGUF ファイルがありません。';

  @override
  String get aiCustomModelSplit => '複数ファイルに分割 — 非対応';

  @override
  String aiCustomModelListFailed(String reason) {
    return 'リポジトリを表示できませんでした（$reason）';
  }

  @override
  String get aiCustomModelWarningTitle => '未検証のモデル';

  @override
  String get aiCustomModelWarningBody =>
      'このモデルはこのアプリで検証されていません。読み込めない、遅い、メモリ不足になる、回答の質が低い・誤っている可能性があります。';

  @override
  String aiCustomModelArchSupported(String architecture) {
    return 'アーキテクチャ：$architecture — 内蔵の llama.cpp が対応';
  }

  @override
  String aiCustomModelArchUnsupported(String architecture) {
    return 'アーキテクチャ：$architecture — 内蔵の llama.cpp は非対応のため、おそらく読み込めません';
  }

  @override
  String get aiCustomModelArchUnknown => 'アーキテクチャ：不明 — ファイルのヘッダーを読み取れませんでした';

  @override
  String aiCustomModelStorage(String size) {
    return '約 $size の空き容量と、実行時にほぼ同じ量の空きメモリが必要です';
  }

  @override
  String aiCustomModelLicense(String license) {
    return 'ライセンス：$license。ライセンスの遵守はご自身の責任です。';
  }

  @override
  String get aiCustomModelLicenseUnknown => 'ライセンス：記載なし。ご自身で確認してください。';

  @override
  String get aiCustomModelAccept => 'このモデルがサポート対象外であることを理解しました';

  @override
  String get aiCustomModelBadge => '未検証';

  @override
  String get aiCustomModelRemove => '一覧から削除';

  @override
  String get aiModelRename => '名前を変更';

  @override
  String get aiModelAliasHint => '空欄にすると自動生成の名前を使います';

  @override
  String get aiModelSave => '保存';
}
