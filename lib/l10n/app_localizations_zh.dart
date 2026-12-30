// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get aiLocalPrivacyPolicy =>
      '本地 AI 模型：您可以主动从 Hugging Face 下载 Qwen3.5 0.8B/2B 或 Gemma 4 E2B（4bit），也可以在确认警告后从 Hugging Face 仓库选择一个 GGUF 模型。列出仓库、读取文件开头和下载时，Hugging Face 会获知您的 IP 地址，但不会收到应用记录。文件按固定到仓库提交的 SHA-256 校验，仅保留在本设备，不进入同步、备份或 ZIP 导出。推理在本设备的处理器上运行，只有您开启时才使用 GPU，不会把提示发送到服务器。删除文件不影响已生成的内容。模型从不自动下载。';

  @override
  String get webdavPrivacyTitle => 'WebDAV 隐私提醒';

  @override
  String get webdavPrivacyIntro => '启用同步前，请了解将发送的数据。';

  @override
  String get webdavPrivacyData => '同步的数据';

  @override
  String get webdavPrivacyOptional => '引用的图片';

  @override
  String get webdavPrivacyDestination => '您配置的服务器';

  @override
  String get webdavPrivacyEncryption => '服务器上的存储';

  @override
  String get webdavPrivacyTransport => '连接安全';

  @override
  String get webdavPrivacyHttps => 'HTTPS 加密传输中的数据，但服务器管理员仍可读取存储的数据。';

  @override
  String get webdavPrivacyHttp => 'HTTP 不加密连接，数据和凭据可能泄露；仅使用私有网络不代表已加密。';

  @override
  String get webdavPrivacyNoThirdParties => '同步仅向您配置的 WebDAV 服务器发送数据。';

  @override
  String get webdavPrivacyConfirm => '我已了解，继续';

  @override
  String get webdavPrivacyInventory => '设备、网络、数据集、服务和个人资料';

  @override
  String get webdavPrivacyImages => '引用的照片与个人头像';

  @override
  String get webdavPrivacyPlaintext => 'JSON 记录和图片没有应用层加密。服务器访问权限决定谁能读取它们。';

  @override
  String get webdavPrivacyPaused => '同步已暂停，请在本设备上查看并确认隐私提醒。';

  @override
  String get webdavPrivacyReview => '查看提醒';

  @override
  String get aiSourceTitle => 'AI 来源与模型';

  @override
  String get aiSourceAuto => '自动（系统 AI）';

  @override
  String get aiSourceSystem => '系统 AI';

  @override
  String get aiSourceNeedsPreparation => '使用前请准备模型';

  @override
  String get aiLocalModels => '本地模型';

  @override
  String get aiModelInstalled => '已安装';

  @override
  String get aiModelDownloading => '正在下载';

  @override
  String get aiModelVerifying => '正在校验';

  @override
  String get aiModelFailed => '模型操作失败。请检查存储空间和连接后重试。';

  @override
  String get aiModelNotInstalled => '未安装';

  @override
  String get aiModelVerify => '校验';

  @override
  String get aiModelRemove => '移除模型文件';

  @override
  String get aiModelRemoveBody => '仅移除已下载的模型文件，模型记录和生成历史会保留。';

  @override
  String get aiSourceClearBody => 'AI 来源已更改。是否清除之前来源生成的内容？选择保留会保留现有内容。';

  @override
  String get aiSourceKeep => '保留现有内容';

  @override
  String get aiActionCancel => '取消';

  @override
  String get networkImportReassign => '此节点将从原设备移至所选设备；原设备仍保留在设备清单中。';

  @override
  String get networkImportTarget => '对应设备';

  @override
  String get networkImportDeviceName => '设备名称';

  @override
  String get networkImportCategory => '设备分类';

  @override
  String get networkImportChanges => '选择要应用的修改';

  @override
  String get networkImportKeepHint => '未勾选字段保留已有值。Device ID 标识节点。保存前请核对自动匹配。';

  @override
  String get networkImportEmpty => '空值';

  @override
  String get networkImportSkipAll => '全部跳过';

  @override
  String get networkImportAutoMatch => '恢复自动匹配';

  @override
  String get networkImportMatchId => '按节点 ID 匹配';

  @override
  String get networkImportMatchName => '按名称精确匹配';

  @override
  String get networkImportMatchNormalized => '忽略分隔符按名称匹配';

  @override
  String get networkImportNoMatch => '未匹配，请选择已有设备或新建';

  @override
  String get networkImportAmbiguous => '多个候选，请选择对应设备';

  @override
  String get networkImportDuplicate => '多行关联此设备，请调整选择';

  @override
  String get hardwareIntegrated => '集成显卡';

  @override
  String get hardwareDiscrete => '独立显卡';

  @override
  String get hardwareExternal => '外接';

  @override
  String get hardwareBuiltIn => '内置';

  @override
  String get hardwareInner => '内屏';

  @override
  String get hardwareOuter => '外屏';

  @override
  String get hardwareUnspecified => '未指定';

  @override
  String get hardwareDisplays => '显示器';

  @override
  String get hardwareMoveUp => '上移';

  @override
  String get hardwareKind => 'GPU 类型';

  @override
  String get hardwareRole => '屏幕角色';

  @override
  String get hardwareDisplayName => '屏幕名称';

  @override
  String get hardwareRefreshRate => '刷新率（Hz）';

  @override
  String get hardwareAdd => '添加';

  @override
  String get hardwareNotes => '备注';

  @override
  String get networkImportCsv => '导入 Tailscale CSV';

  @override
  String get networkImportPreview =>
      '逐行选择关联已有设备、新建设备或跳过。保留已有设备规格。若保存部分失败，请在此重试以复用相同设备 ID。';

  @override
  String get networkImportFailed => '操作失败';

  @override
  String get networkImportSkip => '跳过';

  @override
  String get networkImportNew => '新建设备';

  @override
  String get networkImportUpdate => '更新';

  @override
  String get networkImportDetails => '导入详情';

  @override
  String get networkConfigRead => '读取文件';

  @override
  String get networkConfigExport => '导出文件';

  @override
  String get networkConfigCopy => '复制';

  @override
  String get networkConfigText => '配置原文';

  @override
  String get networkConfigRecorded => '已记录配置';

  @override
  String get appTitle => 'MyDevice!!!!!';

  @override
  String get navDevices => '设备';

  @override
  String get navSettings => '设置';

  @override
  String get deviceCategoryDesktop => '台式机';

  @override
  String get deviceCategoryLaptop => '笔记本';

  @override
  String get deviceCategoryPhone => '手机';

  @override
  String get deviceCategoryTablet => '平板';

  @override
  String get deviceCategoryHeadphone => '耳机';

  @override
  String get deviceCategoryWatch => '手表';

  @override
  String get deviceCategoryRouter => '路由器';

  @override
  String get deviceCategoryGameConsole => '游戏机';

  @override
  String get deviceCategoryVps => '云服务器';

  @override
  String get deviceCategoryDevBoard => '开发板';

  @override
  String get deviceCategoryOther => '其他';

  @override
  String get deviceName => '名称';

  @override
  String get deviceBrand => '品牌';

  @override
  String get deviceModel => '型号';

  @override
  String get deviceCategory => '类别';

  @override
  String get devicePurchaseDate => '购入日期';

  @override
  String get deviceReleaseDate => '发布时间';

  @override
  String get deviceNotes => '备注';

  @override
  String get deviceLocation => '位置';

  @override
  String get mapPickLocation => '选择位置';

  @override
  String get mapSearchHint => '搜索位置…';

  @override
  String get cpuInfo => 'CPU';

  @override
  String get cpuModel => '型号';

  @override
  String get cpuArchitecture => '架构';

  @override
  String get cpuFrequency => '主频';

  @override
  String get cpuPCores => '大核';

  @override
  String get cpuECores => '小核';

  @override
  String get cpuThreads => '线程';

  @override
  String get cpuCache => '缓存';

  @override
  String get gpuInfo => 'GPU';

  @override
  String get gpuModel => '型号';

  @override
  String get gpuArchitecture => '架构';

  @override
  String get ram => '内存';

  @override
  String get storage => '存储';

  @override
  String get screenSize => '屏幕尺寸';

  @override
  String get screenResolution => '分辨率';

  @override
  String get ppi => 'PPI';

  @override
  String get battery => '电池';

  @override
  String get os => '操作系统';

  @override
  String get addDevice => '添加设备';

  @override
  String get editDevice => '编辑设备';

  @override
  String get deleteDevice => '删除设备';

  @override
  String deleteDeviceConfirm(String name) {
    return '确定要删除「$name」吗？';
  }

  @override
  String get save => '保存';

  @override
  String get cancel => '取消';

  @override
  String get delete => '删除';

  @override
  String get noDevices => '还没有设备，点击 + 添加一个吧！';

  @override
  String get deviceDetail => '设备详情';

  @override
  String get swipeEditHint => '编辑';

  @override
  String get swipeDeleteHint => '删除';

  @override
  String get fromTemplate => '从模板创建';

  @override
  String get settingsTheme => '主题';

  @override
  String get settingsThemeSystem => '跟随系统';

  @override
  String get settingsThemeLight => '浅色';

  @override
  String get settingsThemeDark => '深色';

  @override
  String get settingsLanguage => '语言';

  @override
  String get settingsLanguageSystem => '跟随系统';

  @override
  String get settingsGeneral => '通用';

  @override
  String get settingsData => '数据';

  @override
  String get settingsAbout => '关于';

  @override
  String get settingsVersion => '版本';

  @override
  String get settingsPrivacyPolicy => '隐私政策';

  @override
  String get settingsLicense => '许可证 (GPLv3)';

  @override
  String get settingsLicenses => '开源许可证';

  @override
  String get backupTitle => '备份';

  @override
  String get backupSubtitle => '本机备份与恢复点';

  @override
  String get backupIncremental => '增量备份';

  @override
  String get backupIncrementalHelp =>
      '保存变更和引用的图片。请完整保留 timeline-v3 文件夹，旧版应用无法读取这些恢复点。';

  @override
  String get backupCreate => '创建备份';

  @override
  String get backupCreated => '备份已创建';

  @override
  String get backupAutoBackup => '自动备份';

  @override
  String get backupRetention => '保留期限';

  @override
  String get backupKeepForever => '永久保留';

  @override
  String backupKeepDays(int days) {
    return '$days 天';
  }

  @override
  String backupHistory(int count) {
    return '历史记录 ($count)';
  }

  @override
  String get backupNoBackups => '暂无备份';

  @override
  String get backupRestore => '还原';

  @override
  String get backupRestoreConfirm => '这将使用备份覆盖所选数据，是否继续？';

  @override
  String get backupRestored => '备份已还原';

  @override
  String get backupRestoreFailed => '还原失败';

  @override
  String backupRestoreMissingImages(int count) {
    return '已还原，但备份图片存储中缺少 $count 张图片';
  }

  @override
  String get backupDeleteConfirm => '删除此备份？此操作无法撤销。';

  @override
  String get backupFailed => '备份失败';

  @override
  String get backupAutoBackupDesc => '每天自动创建一次备份';

  @override
  String get backupLocalOnlyNote => '恢复点仅保存在本机。WebDAV 只同步当前数据。';

  @override
  String get backupLatest => '最近备份';

  @override
  String get backupFull => '全量备份';

  @override
  String get backupProtection => '恢复前保护点';

  @override
  String backupChangeCount(int count) {
    return '$count 项变更';
  }

  @override
  String get backupUnchanged => '与上次备份相比没有变化';

  @override
  String get backupRestoreWarning => '恢复会暂停自动同步，请核对数据后再开启。';

  @override
  String get replicaTitle => 'WebDAV v2 · 增量同步';

  @override
  String get replicaIntro => '仅同步变更的记录和图片。切换前先检查服务器。';

  @override
  String get replicaConfigure => '请先保存 WebDAV 连接，保留原来的目录路径。';

  @override
  String get replicaStart => '设置新版同步';

  @override
  String get replicaCheck => '检查服务器';

  @override
  String get replicaDisclosure =>
      '将用临时测试文件检查下方目录。确认切换后，本机使用 SQLite，原文件保留。旧版应用看不到新版的修改。服务器能读取同步内容，请使用 HTTPS。';

  @override
  String get replicaLocalSource => '使用本机数据，跳过旧版云端';

  @override
  String get replicaLegacySource => '预览旧版云端数据';

  @override
  String get replicaChoose => '此目录还没有新版资料库。请选择初始数据。若导入旧版云端数据，请先暂停其他旧设备上的编辑。';

  @override
  String get replicaJoin => '加入已有的新版资料库';

  @override
  String get replicaInitialize => '在此创建新版资料库';

  @override
  String get replicaReview => '审阅差异';

  @override
  String get replicaReviewHint =>
      '展开条目可比较内容。加入或导入时默认使用云端版本，请勾选要保留的本机修改。原始文件仍在本机。切换后自动同步默认关闭。';

  @override
  String get replicaActivate => '确认切换至新版同步';

  @override
  String get replicaReady => '本机已使用新版同步。请保持当前服务器、账号和目录。';

  @override
  String get replicaPending => '待同步变更';

  @override
  String get replicaRevision => '云端版本';

  @override
  String get replicaConflicts => '待处理冲突';

  @override
  String get replicaLocal => '本机';

  @override
  String get replicaCloud => '云端';

  @override
  String get replicaAbsent => '无此条目';

  @override
  String get replicaApply => '应用选择';

  @override
  String get replicaPaused =>
      '恢复后已暂停发布。请检查恢复的数据。确认后，下次同步可将修改和删除上传至云端。自动同步将保持关闭。';

  @override
  String get replicaApprove => '允许恢复后同步';

  @override
  String get replicaFailure => '操作未完成。请检查网络和可用空间后重试。';

  @override
  String get replicaAddress =>
      '请检查 WebDAV 地址和目录。使用 Nextcloud 时，请从“文件”设置复制 WebDAV 地址。';

  @override
  String get replicaLocked => '服务器暂时锁定了文件。请等其他上传结束后，在原目录重试。';

  @override
  String get replicaLimited => '服务器正在限制请求频率，请稍等几分钟再试。';

  @override
  String get replicaQuota => '云端空间不足，请检查账号的存储配额后重试。';

  @override
  String get replicaServer => 'WebDAV 请求失败，请检查服务器和代理设置后重试。';

  @override
  String get replicaNetwork => '无法连接服务器，请检查网络、WebDAV 地址和 HTTPS 证书。';

  @override
  String get replicaUnsupported =>
      '服务器未通过并发写入测试。请使用支持排他创建和强 ETag 的 WebDAV 服务器。';

  @override
  String get replicaChanged => '数据已变化或有操作尚未完成。请先完成原有同步或处理冲突，再重新打开设置。';

  @override
  String get replicaDenied => '请检查账号、密码和目录权限。';

  @override
  String get replicaInvalid => '请核对应用目录、数据格式及引用图片。数据校验失败，无法启用。';

  @override
  String get replicaReconnect => '请重新连接原服务器、账号和目录。本机新版数据仍保留。';

  @override
  String get replicaWorking => '正在处理数据…';

  @override
  String get replicaVerify => '正在核对本机数据';

  @override
  String get replicaPublish => '正在上传并核验资料库';

  @override
  String get replicaInstall => '正在切换本机存储';

  @override
  String get replicaRefresh => '刷新预览';

  @override
  String get replicaRecheck => '查看已登记的资料库';

  @override
  String get replicaBusy => '有其他操作正在进行。此页已保留预览和选择，等操作完成后再确认。';

  @override
  String get replicaLegacyConflict => '旧版同步还有未处理的冲突。请关闭向导，点「立即同步」，逐项检查冲突。';

  @override
  String get replicaLegacyUncertain =>
      '旧版有一次上传结果尚未确认。请关闭向导，用原账号和目录执行「立即同步」来核对。';

  @override
  String get replicaLocalChanged => '预览后本机数据有变化。请刷新预览，重新核对后再确认。';

  @override
  String get replicaRemoteChanged => '云端资料库已变化。请重新检查原目录，核对最新版本。';

  @override
  String get replicaLegacyBusy => '旧版云端目录仍有同步锁。请等旧设备同步完成后重新预览。';

  @override
  String get replicaLegacyEmpty => '这里没有旧版云端数据。请核对目录，或在确认本机数据完整后选择使用本机数据。';

  @override
  String get replicaReconcile => '服务器可能已登记资料库。请保留原目录，重新检查后加入已有资料库。';

  @override
  String get replicaLocalReview =>
      '确认后会将这些记录和图片上传到上方目录，本机切换到 SQLite。原文件会保留，自动同步默认关闭。';

  @override
  String get replicaSource => '选择初始数据';

  @override
  String get backupIncrementalFailed => '增量备份失败。可先关闭「增量备份」并创建全量备份，再核对记录和引用图片。';

  @override
  String get replicaImages => '图片';

  @override
  String get syncPending => '本机修改待同步';

  @override
  String get syncUncertain => '上传结果尚未确认，下次同步会先核对云端。';

  @override
  String get syncRetry => '下次重试';

  @override
  String get backupActionFailed => '操作未完成，请检查存储空间后重试。';

  @override
  String get backupCorrupt => '已损坏';

  @override
  String get backupRestoredSyncDisabled => '备份已还原。为保护还原的数据，已停用自动同步。';

  @override
  String get backupForceUploadPrompt =>
      '现在将还原的数据上传到 WebDAV 吗？远程数据将被还原后的本地数据覆盖。';

  @override
  String get backupForceUploadSkip => '暂不';

  @override
  String get backupForceUploadDone => '强制上传完成';

  @override
  String get backupForceUploadFailed => '强制上传失败';

  @override
  String get exportData => '导出数据';

  @override
  String get exportAsZip => '导出为 ZIP';

  @override
  String get exportAsZipDesc => '完整数据压缩包（设备数据 + 图片），用于备份或迁移';

  @override
  String get exportAsMarkdown => '导出为 Markdown';

  @override
  String get exportAsMarkdownDesc => '设备清单及网络、资料集信息，用于 LLM 个性化学习';

  @override
  String get importData => '导入数据';

  @override
  String get exportSuccess => '数据导出成功';

  @override
  String get importSuccess => '数据导入成功';

  @override
  String get importFailed => '导入失败';

  @override
  String get importConfirm => '这将覆盖当前数据，确定继续吗？';

  @override
  String get dataMigration => '打开数据文件夹';

  @override
  String get dataMigrationDesc => '打开应用程序数据目录';

  @override
  String get settingsStorageLocation => '存储位置';

  @override
  String get settingsStoragePathHint => '输入数据存储目录路径。留空使用默认路径。';

  @override
  String get settingsDirectoryPath => '目录路径';

  @override
  String get settingsResetDefault => '恢复默认';

  @override
  String get settingsResetDefaultLocation => '已恢复默认存储位置';

  @override
  String get settingsStoragePathUpdated => '存储位置已更新';

  @override
  String get settingsStoragePathFailed => '无法更改存储位置。';

  @override
  String get settingsStoragePathUnmovedTitle => '部分项目未能移动';

  @override
  String settingsStoragePathUnmovedBody(String folder) {
    return '以下项目仍在 $folder 中。在你手动将它们移到新位置之前，应用无法读取它们：';
  }

  @override
  String totalDevices(int count) {
    return '$count 台设备';
  }

  @override
  String get storageType => '类型';

  @override
  String get storageInterface => '接口';

  @override
  String get storageTypeSsd => 'SSD';

  @override
  String get storageTypeSdCard => 'SD 卡';

  @override
  String get storageTypeHdd => '机械硬盘';

  @override
  String get storageInterfaceM2Nvme => 'M.2 NVMe';

  @override
  String get storageInterfaceSata25 => '2.5\" SATA';

  @override
  String get storageInterfaceM2Sata => 'M.2 SATA';

  @override
  String get storageInterfaceUsb => 'USB';

  @override
  String get ramType => '内存类型';

  @override
  String get sortTitle => '排序';

  @override
  String get sortCustom => '自定义顺序';

  @override
  String get sortAlphabetical => '字典序';

  @override
  String get sortPurchaseDate => '购买时间';

  @override
  String get sortReleaseDate => '发布时间';

  @override
  String get sortAscending => '正序';

  @override
  String get sortSubnet => '子网';

  @override
  String get sortGroupByCategory => '按类别分组';

  @override
  String get sortReorder => '调整顺序…';

  @override
  String get sortByIp => 'IP地址';

  @override
  String get sortExitNodeFirst => '出口节点置顶';

  @override
  String get navNetworks => '网络';

  @override
  String get noNetworks => '还没有网络，点击 + 添加一个吧！';

  @override
  String get addNetwork => '添加网络';

  @override
  String get editNetwork => '编辑网络';

  @override
  String get deleteNetwork => '删除网络';

  @override
  String get deleteNetworkConfirm => '这将删除该网络及其所有设备分配，确定继续吗？';

  @override
  String get networkName => '名称';

  @override
  String get networkType => '类型';

  @override
  String get networkSubnet => '子网';

  @override
  String get networkGateway => '网关';

  @override
  String get networkDns => 'DNS 服务器';

  @override
  String get networkNotes => '备注';

  @override
  String get networkNotesHint => '配置信息、密钥、备注…';

  @override
  String get networkTypeLan => '局域网';

  @override
  String get networkTypeTailscale => 'Tailscale';

  @override
  String get networkTypeZerotier => 'ZeroTier';

  @override
  String get networkTypeEasytier => 'EasyTier';

  @override
  String get networkTypeWireguard => 'WireGuard';

  @override
  String get networkTypeOther => '其他';

  @override
  String get networkDevices => '设备';

  @override
  String get noNetworkDevices => '该网络下还没有设备。';

  @override
  String get networkDeviceConfig => '设备配置';

  @override
  String get networkAddressMode => '地址模式';

  @override
  String get addressModeDhcp => 'DHCP';

  @override
  String get addressModeStatic => '静态 IP';

  @override
  String get networkIpAddress => 'IP 地址';

  @override
  String get networkHostname => '主机名';

  @override
  String get networkExitNode => '出口节点';

  @override
  String get networkPickDevice => '选择设备';

  @override
  String get removeDevice => '移除设备';

  @override
  String get removeDeviceConfirm => '确定从该网络中移除此设备吗？';

  @override
  String get settingsConfirm => '确认';

  @override
  String get settingsWebDAVSync => 'WebDAV 同步';

  @override
  String get settingsWebDAVServerURL => '服务器地址';

  @override
  String get settingsWebDAVUsername => '用户名';

  @override
  String get settingsWebDAVPassword => '密码';

  @override
  String get settingsWebDAVRemotePath => '远程路径';

  @override
  String get settingsWebDAVNextcloud => 'Nextcloud 预设';

  @override
  String get settingsWebDAVForceUpload => '强制上传';

  @override
  String get settingsWebDAVForceDownload => '强制下载';

  @override
  String get settingsWebDAVForceUploadConfirmTitle => '确认强制上传？';

  @override
  String get settingsWebDAVForceUploadConfirmBody =>
      '将用本地数据和图片覆盖远程内容。上次同步后远程的更改将丢失。';

  @override
  String get settingsWebDAVForceDownloadConfirmTitle => '确认强制下载？';

  @override
  String get settingsWebDAVForceDownloadConfirmBody =>
      '将用远程数据和图片替换本地内容。上次同步后本地的更改将丢失。';

  @override
  String get syncPhaseConnecting => '正在连接…';

  @override
  String syncPhaseDownloadingData(String file, int current, int total) {
    return '正在下载 $file（$current/$total）';
  }

  @override
  String syncPhaseMerging(String file) {
    return '正在合并 $file…';
  }

  @override
  String syncPhaseUploadingData(String file) {
    return '正在上传 $file…';
  }

  @override
  String syncPhaseUploadingImages(int current, int total) {
    return '正在上传图片（$current/$total）';
  }

  @override
  String syncPhaseDownloadingImages(int current, int total) {
    return '正在下载图片（$current/$total）';
  }

  @override
  String get commonOk => '确定';

  @override
  String get settingsWebDAVTestConnection => '测试连接';

  @override
  String get settingsWebDAVConnectionSuccess => '连接成功';

  @override
  String get settingsWebDAVConnectionFailed => '连接失败';

  @override
  String get settingsWebDAVConfigSaved => '配置已保存';

  @override
  String get settingsWebDAVSyncNow => '立即同步';

  @override
  String get settingsWebDAVSyncing => '同步中…';

  @override
  String get settingsWebDAVSyncSuccess => '同步完成';

  @override
  String get settingsWebDAVSyncFailed => '同步失败';

  @override
  String settingsWebDAVSyncImageWarnings(int count) {
    return '同步完成，但$count张图片传输失败';
  }

  @override
  String get settingsWebDAVAutoSync => '自动同步';

  @override
  String get settingsWebDAVAutoSyncDesc => '编辑后和应用恢复时自动同步';

  @override
  String get settingsWebDAVDisconnect => '断开连接';

  @override
  String get settingsWebDAVConfigRemoved => '配置已移除';

  @override
  String get settingsWebDAVAutoSyncFailed => '自动同步失败';

  @override
  String get settingsWebDAVAutoSyncConflict => '自动同步发现冲突';

  @override
  String get settingsWebDAVLastSuccess => '上次成功同步';

  @override
  String get backupRestoreModules => '选择要还原的模块';

  @override
  String get backupSelectAll => '全选';

  @override
  String get backupModuleDevices => '设备';

  @override
  String get backupModuleNetworks => '网络';

  @override
  String get backupModuleDatasets => '资料集';

  @override
  String get navDataSets => '资料集';

  @override
  String get noDataSets => '还没有资料集，点击 + 添加一个吧！';

  @override
  String get addDataSet => '添加资料集';

  @override
  String get editDataSet => '编辑资料集';

  @override
  String get deleteDataSet => '删除资料集';

  @override
  String deleteDataSetConfirm(String name) {
    return '确定要删除「$name」吗？';
  }

  @override
  String get dataSetName => '名称';

  @override
  String get dataSetEmoji => '图标';

  @override
  String get dataSetStorages => '存放副本的存储';

  @override
  String get dataSetNoDeviceStorages => '没有找到包含存储的设备';

  @override
  String get mapViewDevices => '设备地图';

  @override
  String get mapViewNetworkDevices => '网络设备地图';

  @override
  String get mapNoLocations => '没有设备设置了位置信息。';

  @override
  String get deviceEmoji => '图标';

  @override
  String get deviceImage => '图片';

  @override
  String get devicePickImage => '选择图片';

  @override
  String get deviceChangeImage => '更换';

  @override
  String get deviceChooseThumbnail => '缩略图';

  @override
  String get deviceThumbnailAutomatic => '自动';

  @override
  String get deviceThumbnailSearch => '搜索缩略图';

  @override
  String get deviceEditImage => '编辑图片';

  @override
  String get imageEditorTitle => '编辑图片';

  @override
  String get imageEditorUse => '使用';

  @override
  String get imageEditorUseOriginal => '使用原图';

  @override
  String get imageEditorCropHint => '拖动和缩放以选择要保留的部分';

  @override
  String get imageEditorRemoveBackground => '去背景';

  @override
  String get imageEditorRemoveBackgroundDesc => '清除与边缘相连的纯色背景';

  @override
  String get imageEditorTolerance => '容差';

  @override
  String get imageEditorRoundedCorners => '圆角';

  @override
  String get imageEditorRoundedCornersDesc => '适用于在杂乱背景上紧贴裁切的手机或平板';

  @override
  String get imageEditorSizeInCircle => '圆内占比';

  @override
  String get imageEditorReset => '重置';

  @override
  String get imageEditorDecodeFailed => '无法编辑这张图片，将按原样使用';

  @override
  String get deviceRemoveIcon => '移除图标';

  @override
  String get deviceSerialNumber => '序列号';

  @override
  String get storageBrand => '品牌';

  @override
  String get storageSerialNumber => '序列号';

  @override
  String get storageStatus => '状态';

  @override
  String get storageStatusOk => '正常';

  @override
  String get storageStatusFailed => '故障';

  @override
  String get storageStatusOffline => '离线';

  @override
  String get storageStatusNote => '状态备注';

  @override
  String get storageStatusNoteHint => '例：2026-09-30 从阵列掉线';

  @override
  String get storageArrays => 'RAID 阵列';

  @override
  String get storageArrayAdd => '添加 RAID 阵列';

  @override
  String get storageArrayRemove => '移除 RAID 阵列';

  @override
  String get storageArrayName => '阵列名称';

  @override
  String get storageArrayNameHint => '例：存储池 1';

  @override
  String get storageArrayLevel => 'RAID 级别';

  @override
  String get storageArrayMembers => '成员硬盘';

  @override
  String get storageArrayHint => '阵列上的数据无论跨多少块硬盘都只算一份副本。一块硬盘最多属于一个阵列。';

  @override
  String get storageArrayNoMembers => '请先在上方添加存储。';

  @override
  String get storageArrayDegraded => '降级';

  @override
  String get storageArrayUnavailable => '已失效';

  @override
  String storageArraySummary(String level, int count) {
    return '$level · $count 块硬盘';
  }

  @override
  String storageInArray(String array) {
    return '属于 $array';
  }

  @override
  String dataSetCopiesUnavailable(int count) {
    return '$count 份不可用';
  }

  @override
  String get dataSetNoAvailableCopy => '没有可用副本';

  @override
  String get dataSetTopologyLegendUnavailable => '故障硬盘上的副本';

  @override
  String get fetchFromInternet => '联网查询';

  @override
  String get searchDeviceInfo => '获取设备信息';

  @override
  String get searchHint => '搜索设备名称…';

  @override
  String get searchButton => '搜索';

  @override
  String get searchNoResults => '未找到结果';

  @override
  String searchSourceBlocked(String source) {
    return '$source 拦截了自动访问';
  }

  @override
  String searchSourceUnreachable(String source) {
    return '无法连接到 $source';
  }

  @override
  String searchSourceMarkupChanged(String source) {
    return '$source 的页面结构已变化，应用需要更新';
  }

  @override
  String get searchAllSourcesFailed => '所有数据源都无法访问';

  @override
  String get searchPartialFailure => '部分数据源未响应';

  @override
  String get searchApply => '应用';

  @override
  String get searchCurrent => '当前';

  @override
  String get searchFetched => '获取';

  @override
  String get searchDeviceImage => '设备图片';

  @override
  String get searchFetchImage => '下载';

  @override
  String get searchFetchingDetail => '正在获取详情…';

  @override
  String get searchCpuInfo => '搜索 CPU';

  @override
  String get searchGpuInfo => '搜索 GPU';

  @override
  String get searchCpuHint => '输入 CPU 型号…';

  @override
  String get searchGpuHint => '输入 GPU 型号…';

  @override
  String get searchTemplatePlaceholder => '搜索…';

  @override
  String get cpuPresetSearch => '搜索 CPU…';

  @override
  String get gpuPresetSearch => '搜索 GPU…';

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
  String get storageBrandHint => '例：三星、WD';

  @override
  String get screenSizeHint => '例：6.7\"';

  @override
  String get batteryHint => '例：5000 mAh';

  @override
  String get osHint => '例：Windows 11、Android 15';

  @override
  String get locationHint => '例：家、办公室、东京机房';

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
  String get backupModuleImages => '图片';

  @override
  String syncConflictTitle(String name) {
    return '同步冲突：$name';
  }

  @override
  String get syncConflictBody => '此记录在上次同步后在两端均有修改。';

  @override
  String get syncConflictLocalVersion => '本地版本：';

  @override
  String get syncConflictRemoteVersion => '远端版本：';

  @override
  String syncConflictModifiedAt(String time) {
    return '修改时间: $time';
  }

  @override
  String syncConflictRecordId(String id) {
    return 'ID: $id';
  }

  @override
  String get syncConflictKeepLocal => '保留本地';

  @override
  String get syncConflictKeepRemote => '保留远端';

  @override
  String get trayShow => '显示';

  @override
  String get trayQuit => '退出';

  @override
  String get settingsMinimizeToTray => '最小化到托盘';

  @override
  String get settingsCloseToTray => '关闭时最小化到托盘';

  @override
  String get settingsAutoStart => '开机自启';

  @override
  String get settingsApiServer => 'API 服务器设置';

  @override
  String get settingsApiEnabled => '本地 API 服务器';

  @override
  String get settingsApiListenAddress => '监听地址';

  @override
  String get settingsApiPort => '端口';

  @override
  String get settingsApiUsername => '用户名';

  @override
  String get settingsApiPassword => '密码';

  @override
  String settingsApiRunning(int port) {
    return '正在端口 $port 上运行';
  }

  @override
  String get settingsApiStopped => '已停止';

  @override
  String get settingsApiNeedCredentials => '监听非 localhost 时需设置用户名和密码';

  @override
  String settingsApiRestarted(int port) {
    return 'API 服务器已在端口 $port 上重启';
  }

  @override
  String get settingsDesktop => '桌面端';

  @override
  String get lifecycleAndFinance => '生命周期与财务';

  @override
  String get deviceStatus => '状态';

  @override
  String get statusInService => '服役中';

  @override
  String get statusRetired => '已退役';

  @override
  String get statusSold => '已卖出';

  @override
  String get filterAll => '全部';

  @override
  String get deviceRetired => '是否退役';

  @override
  String get deviceRetiredDate => '退役时间';

  @override
  String get deviceSold => '是否卖出';

  @override
  String get acquisitionType => '获取方式';

  @override
  String get acquisitionPurchased => '一次性买断';

  @override
  String get acquisitionLeased => '租赁';

  @override
  String get acquisitionPurchasedWithSubscription => '买断 + 订阅';

  @override
  String get acquisitionOther => '其他';

  @override
  String get optionalNone => '不设置';

  @override
  String get purchasePrice => '购买价格';

  @override
  String get soldPrice => '卖出价格';

  @override
  String get priceAmount => '金额';

  @override
  String get exchangeRateAuto => '使用自动汇率';

  @override
  String get exchangeRateAutoDisabled => '设置中已关闭自动更新，将使用已保存汇率或内置备用汇率。';

  @override
  String get exchangeRateManual => '手动汇率';

  @override
  String exchangeRateManualHint(String from, String to) {
    return '1 $from = ? $to';
  }

  @override
  String get exchangeRateManualRequired => '请输入手动汇率。';

  @override
  String get exchangeRateUnavailable => '无法获取汇率。请刷新汇率或输入手动汇率。';

  @override
  String get recurringCosts => '周期费用';

  @override
  String get recurringCostType => '类型';

  @override
  String get recurringCostName => '名称';

  @override
  String get recurringCostNameHint => '例如 AppleCare+、租赁月费';

  @override
  String get recurringCostPrice => '周期价格';

  @override
  String get recurringCostLease => '租赁';

  @override
  String get recurringCostInsurance => '保险';

  @override
  String get recurringCostSubscription => '订阅';

  @override
  String get recurringCostOther => '其他';

  @override
  String get billingCycle => '计费周期';

  @override
  String get billingMonthly => '每月';

  @override
  String get billingYearly => '每年';

  @override
  String get financialOverview => '财务总览';

  @override
  String get financialTotalCost => '总成本';

  @override
  String get financialDailyCost => '日均成本';

  @override
  String get financialAssetDistribution => '资产分布';

  @override
  String get financialDailyCostLogTrend => '日均成本趋势（对数）';

  @override
  String get financialDevicesWithFinance => '已记录';

  @override
  String get financialHistory => '历史';

  @override
  String get financialFutureTrend => '未来趋势';

  @override
  String get financialRange1Year => '1年';

  @override
  String get financialRange3Years => '3年';

  @override
  String get financialRangeAll => '全部';

  @override
  String get financialNoData => '暂无财务数据';

  @override
  String get settingsDefaultCurrency => '默认币种';

  @override
  String get settingsAutoUpdateExchangeRates => '自动更新汇率';

  @override
  String get settingsRefreshExchangeRates => '刷新汇率';

  @override
  String get exchangeRateUpdated => '汇率已更新';

  @override
  String get exchangeRateUpdateFailed => '汇率更新失败';

  @override
  String get navServices => '服务';

  @override
  String get servicesOverview => '概览';

  @override
  String get servicesByDevice => '设备';

  @override
  String get serviceRoutes => '链路';

  @override
  String get servicePorts => '端口';

  @override
  String get noServices => '还没有服务。添加设备上的服务来记录端口和访问链路。';

  @override
  String get noServiceRoutes => '还没有服务链路。';

  @override
  String get addService => '添加服务';

  @override
  String get editService => '编辑服务';

  @override
  String get deleteService => '删除服务';

  @override
  String deleteServiceConfirm(String name) {
    return '删除服务「$name」吗？从该服务出发的链路也会被移除。';
  }

  @override
  String get serviceName => '服务名称';

  @override
  String get serviceNameRequired => '请输入服务名称。';

  @override
  String get serviceDevice => '设备';

  @override
  String get serviceTemplate => '模板';

  @override
  String get serviceCustom => '自定义服务';

  @override
  String get servicePickTemplate => '选择服务模板';

  @override
  String get serviceCustomTemplateDesc => '从空白服务记录开始';

  @override
  String get serviceFeaturedTemplate => '常用';

  @override
  String get serviceIcon => '图标名称';

  @override
  String get serviceKind => '类型';

  @override
  String get serviceRuntime => '运行方式';

  @override
  String get serviceState => '状态';

  @override
  String get serviceEndpoints => '端点';

  @override
  String get serviceEndpoint => '端点';

  @override
  String get addServiceEndpoint => '添加端点';

  @override
  String get editServiceEndpoint => '编辑端点';

  @override
  String get serviceEndpointLabel => '标签';

  @override
  String get serviceProtocol => '协议';

  @override
  String get serviceTransport => '传输层';

  @override
  String get servicePort => '端口';

  @override
  String get servicePortEnd => '结束端口';

  @override
  String get serviceBindAddress => '绑定地址';

  @override
  String get servicePath => '路径';

  @override
  String get serviceScope => '范围';

  @override
  String get servicePrimaryEndpoint => '主要端点';

  @override
  String get serviceDockerCompose => 'Docker Compose';

  @override
  String get copyServiceCompose => '复制 Compose';

  @override
  String get serviceComposeCopied => 'Docker Compose 已复制';

  @override
  String get addServiceRoute => '添加链路';

  @override
  String get editServiceRoute => '编辑链路';

  @override
  String get deleteServiceRoute => '删除链路';

  @override
  String deleteServiceRouteConfirm(String name) {
    return '删除链路「$name」吗？';
  }

  @override
  String get serviceRouteName => '链路名称';

  @override
  String get routeSourceService => '源服务';

  @override
  String get serviceAccessLevel => '访问级别';

  @override
  String get serviceFinalUrl => '最终 URL / 地址';

  @override
  String get serviceAddAccess => '添加访问方式';

  @override
  String get serviceAdvancedRoute => '高级链路';

  @override
  String get serviceTopology => '服务拓扑';

  @override
  String get serviceTopologyHint =>
      '打开拓扑图可选择节点查看其链路，按设备、车道或文字筛选，以及缩放、旋转或导出 PNG。';

  @override
  String get serviceOpenTopology => '打开拓扑图';

  @override
  String get serviceRotateTopology => '旋转拓扑图';

  @override
  String get serviceExportTopologyImage => '导出 PNG';

  @override
  String get shareCopy => '复制';

  @override
  String get shareCopied => '图片已复制到剪贴板';

  @override
  String get shareSaveAs => '另存为';

  @override
  String get shareSaved => '图片已保存';

  @override
  String get shareFailed => '分享失败';

  @override
  String get serviceAccessMethod => '访问方式';

  @override
  String get serviceRelayService => '中继 / 代理服务';

  @override
  String get serviceRemoteDevice => '远端设备 / VPS';

  @override
  String get serviceRemoteHost => '远端主机 / IP';

  @override
  String get serviceRemotePort => '远端端口';

  @override
  String get serviceRemotePortRequired => '请输入有效的远端端口。';

  @override
  String get serviceDomains => '域名 / 公网目标';

  @override
  String get serviceDomainsHint => '端口映射可选。每行一个域名，或用逗号分隔。';

  @override
  String get serviceAccessTargetsHint => '每行输入一个 URL 或地址。多个条目会保留在同一条访问链路中。';

  @override
  String get serviceAccessTargetRequired => '请输入至少一个 URL 或地址。';

  @override
  String get routeHops => '链路节点';

  @override
  String get addRouteHop => '添加节点';

  @override
  String get editRouteHop => '编辑节点';

  @override
  String get routeHopType => '节点类型';

  @override
  String get routeMethod => '方式';

  @override
  String get routeHopService => '节点服务';

  @override
  String get routeManualHop => '手动节点';

  @override
  String get routeHopLabel => '节点标签';

  @override
  String get routeScheme => '协议头';

  @override
  String get routeHost => '主机名';

  @override
  String get activeServices => '活跃服务';

  @override
  String get serviceDevices => '设备';

  @override
  String get publicRoutes => '公网链路';

  @override
  String get serviceWarnings => '警告';

  @override
  String get servicePortConflicts => '端口冲突';

  @override
  String get servicePortUsage => '端口占用';

  @override
  String get servicePotentialConflict => '可能冲突';

  @override
  String get serviceAnyAddress => '任意地址';

  @override
  String servicePortConflict(String device, int port) {
    return '$device: 端口 $port 可能被多个服务占用';
  }

  @override
  String get serviceRoutePreview => '链路预览';

  @override
  String get serviceMoveUp => '上移';

  @override
  String get serviceMoveDown => '下移';

  @override
  String serviceWarningMissingDevice(String name) {
    return '$name: 设备缺失';
  }

  @override
  String serviceWarningInactiveDevice(String name) {
    return '$name: 设备不在服役中';
  }

  @override
  String serviceWarningMissingNetwork(String name) {
    return '$name: 端点网络缺失';
  }

  @override
  String serviceWarningMissingSource(String name) {
    return '$name: 源服务缺失';
  }

  @override
  String serviceWarningMissingSourceEndpoint(String name) {
    return '$name: 源端点缺失';
  }

  @override
  String serviceWarningMissingHopService(String name) {
    return '$name: 链路节点服务缺失';
  }

  @override
  String serviceWarningMissingHopEndpoint(String name) {
    return '$name: 链路节点端点缺失';
  }

  @override
  String serviceWarningMissingHopDevice(String name) {
    return '$name: 链路节点设备缺失';
  }

  @override
  String serviceWarningEmptyRoute(String name) {
    return '$name: 链路没有节点';
  }

  @override
  String serviceWarningPublicRouteMissingUrl(String name) {
    return '$name: 公网链路没有最终 URL';
  }

  @override
  String serviceWarningDuplicateFinalUrl(String name) {
    return '$name: 最终 URL 重复';
  }

  @override
  String serviceCount(int count) {
    return '$count 个服务';
  }

  @override
  String serviceRouteCount(int count) {
    return '$count 条链路';
  }

  @override
  String get serviceHopTypeOrigin => '源站';

  @override
  String get serviceHopTypeReverseProxy => '反向代理';

  @override
  String get serviceHopTypeTunnel => '隧道';

  @override
  String get serviceHopTypePortForward => '端口转发';

  @override
  String get serviceHopTypePublicEndpoint => '公网端点';

  @override
  String get serviceHopTypeInternalEndpoint => '内网端点';

  @override
  String get serviceHopTypeDns => 'DNS';

  @override
  String get serviceHopTypeManual => '手动';

  @override
  String get serviceMethodDirect => '直连';

  @override
  String get serviceMethodCustom => '自定义';

  @override
  String get serviceMethodRouterPortForward => '路由器端口转发';

  @override
  String get serviceAccessLevelLan => '局域网';

  @override
  String get serviceAccessLevelVpn => 'VPN';

  @override
  String get serviceAccessLevelPublic => '公网';

  @override
  String get serviceAccessLevelAuthenticated => '公网（需登录）';

  @override
  String get serviceAccessLevelCustom => '自定义';

  @override
  String get serviceLaneLocal => '局域网 / WiFi';

  @override
  String get serviceLaneVpn => 'VPN / Tailscale';

  @override
  String get serviceLanePublic => '公网 / VPS';

  @override
  String get serviceRoleLocalDevice => '本地设备';

  @override
  String get serviceRoleRemoteDevice => '远端 / VPS 设备';

  @override
  String get serviceRoleLocalService => '本地服务';

  @override
  String get serviceRoleRemoteService => '远端服务';

  @override
  String get serviceRoleLocalEndpoint => '本地端点';

  @override
  String get serviceRoleLanAccess => '局域网 / WiFi 访问';

  @override
  String get serviceRoleVpnAccess => 'VPN / Tailscale 访问';

  @override
  String get serviceRolePublicRelay => '公网中继';

  @override
  String get serviceRoleRemotePublicEntry => '远端公网入口';

  @override
  String get serviceRoleDomain => '域名 / URL';

  @override
  String get servicePatternDirect => '直连（局域网 / VPN）';

  @override
  String get servicePatternDirectDesc => '在家中或通过 VPN 直接打开服务自身的地址。';

  @override
  String get servicePatternReverseProxyDesc =>
      '由 Caddy、Nginx 或 Traefik 以域名对外提供。';

  @override
  String get servicePatternCloudflareTunnelDesc =>
      '通过 Cloudflare Tunnel 发布，无需开放端口。';

  @override
  String get servicePatternPangolinDesc => '通过 Pangolin 服务端暴露，通常部署在 VPS 上。';

  @override
  String get servicePatternFrpDesc => 'VPS 上的 FRP 服务端把公网端口转发过来。';

  @override
  String get servicePatternRouterPortForwardDesc => '家里的路由器把公网端口转发过来。';

  @override
  String get servicePatternTailscaleFunnelDesc => '通过 Tailscale Funnel 分享到公网。';

  @override
  String get serviceAccessPathAdd => '添加访问路径';

  @override
  String get serviceAccessPathEdit => '编辑访问路径';

  @override
  String get serviceAccessStepSource => '服务与端口';

  @override
  String get serviceAccessStepPattern => '通过什么方式访问？';

  @override
  String get serviceAccessStepDetails => '详细设置';

  @override
  String get serviceAccessPickService => '选择服务';

  @override
  String get serviceAccessSearchServices => '搜索服务、设备或端口';

  @override
  String get serviceAccessSuggested => '推荐';

  @override
  String get serviceAccessOtherServices => '其他服务';

  @override
  String get serviceAccessNoEndpointsHint => '还没有记录端口——添加一个';

  @override
  String get serviceAccessCustomPattern => '自定义 / 多跳';

  @override
  String get serviceAccessCustomPatternDesc => '在高级编辑器中逐跳搭建任意链路。';

  @override
  String get serviceAccessReachability => '可达范围';

  @override
  String get serviceAccessViaProxy => '先经过反向代理';

  @override
  String get serviceAccessViaProxyHint => '例如先到同一台机器上的 Caddy，再进入隧道。';

  @override
  String get serviceAccessProxyService => '代理服务';

  @override
  String get serviceAccessCreateProxy => '新建代理服务…';

  @override
  String get serviceAccessFrpServer => 'FRP 服务端';

  @override
  String get serviceAccessRelayOptional => '中继服务（可选）';

  @override
  String get serviceAccessCreateRelay => '新建中继服务…';

  @override
  String get serviceAccessIngress => '入口端口';

  @override
  String get serviceAccessIngressHint => 'FRP 客户端连接的端口。';

  @override
  String get serviceAccessRouter => '路由器设备（可选）';

  @override
  String get serviceAccessPublicHost => '公网主机 / DDNS（可选）';

  @override
  String get serviceAccessPublicPort => '公网端口';

  @override
  String serviceAccessUseSuggestion(String target) {
    return '使用 $target';
  }

  @override
  String get serviceAccessMissingSource => '请选择要访问的服务。';

  @override
  String get serviceAccessMissingProxy => '请选择反向代理服务。';

  @override
  String get serviceAccessMissingRelay => '请选择中继服务。';

  @override
  String get serviceAccessInvalidPort => '请输入 1–65535 之间的公网端口。';

  @override
  String get serviceAccessSaveFirst => '请先填写标出的字段。';

  @override
  String get serviceAccessWarningNoIngress => '该 FRP 服务端没有可作为入口的端点。';

  @override
  String get serviceAccessWarningSameDevice => 'FRP 服务端与该服务在同一台设备上。';

  @override
  String get serviceAccessAdvancedEditor => '高级编辑器';

  @override
  String get serviceAccessGuidedEditor => '引导式编辑器';

  @override
  String get serviceAccessLaneField => '拓扑车道';

  @override
  String get serviceAccessLaneAuto => '自动（按方式推断）';

  @override
  String get serviceTopologyFilters => '筛选';

  @override
  String get serviceTopologyFilterDevices => '设备';

  @override
  String get serviceTopologyFilterAllDevices => '全部设备';

  @override
  String get serviceTopologyFilterLanes => '车道';

  @override
  String get serviceTopologyFilterSearch => '搜索服务、节点或域名';

  @override
  String get serviceTopologyFilterClear => '清除筛选';

  @override
  String get serviceTopologyNoMatch => '没有符合筛选条件的内容。';

  @override
  String get serviceTopologyLegend => '图例';

  @override
  String serviceTopologySelected(String name) {
    return '已选择：$name';
  }

  @override
  String get serviceTopologyClearSelection => '取消选择';

  @override
  String get serviceTopologyFit => '适应窗口';

  @override
  String get serviceTopologyReset => '重置';

  @override
  String get serviceTopologyGroupByDevice => '按设备分组';

  @override
  String get serviceTopologyAddAccessFromHere => '从这里添加访问路径';

  @override
  String get serviceTopologyExposeThroughRelay => '通过此中继公开服务';

  @override
  String get serviceTopologyAddServiceToTarget => '为此目标添加其他服务';

  @override
  String get serviceTopologyAddAccessOnDevice => '为此设备上的服务添加访问路径';

  @override
  String serviceTopologyRelayServiceSubtitle(String method) {
    return '$method 服务';
  }

  @override
  String get serviceTopologyRouteFocusHint => '点按一条链路只高亮它，再点一次恢复全部。';

  @override
  String get serviceTopologySelectNodeHint => '选择一个节点以查看其详情和链路。';

  @override
  String get backupModuleServices => '服务';

  @override
  String get listColumns => '列数';

  @override
  String get listColumnsAuto => '自动';

  @override
  String listColumnsCount(int count) {
    return '$count 列';
  }

  @override
  String get settingsSelectItem => '从左侧列表中选择一项';

  @override
  String get aiSectionTitle => '端侧 AI';

  @override
  String get aiUseOnDevice => '使用端侧 AI';

  @override
  String get aiUseOnDeviceDesc =>
      '默认关闭。借助本设备内置的模型，在财务总览、服务和资料集页面写出简短的总结与建议。任何内容都不会离开本设备，结果也只保存在本设备上。';

  @override
  String get aiNotSupportedHere => '此平台不支持端侧 AI。';

  @override
  String get aiStatusAvailable => '可以使用';

  @override
  String get aiStatusUnavailable => '本设备不支持';

  @override
  String get aiStatusUnreachable => '无法访问端侧模型';

  @override
  String get aiStatusUnknown => '设备返回了本版本无法识别的状态';

  @override
  String get aiStatusDownloadable => '需要下载一次';

  @override
  String get aiStatusDownloading => '正在准备模型…';

  @override
  String get aiStatusNotEnabled => 'Apple Intelligence 已关闭';

  @override
  String get aiStatusUnsupportedApple =>
      '需要支持 Apple Intelligence 的 iOS 26 或 macOS 26';

  @override
  String get aiTurnOnAppleIntelligence =>
      '请在系统设置中开启 Apple Intelligence，然后重新检查。';

  @override
  String get aiCheckAgain => '重新检查';

  @override
  String get aiDownload => '下载';

  @override
  String aiDownloadedBytes(String megabytes) {
    return '已下载 $megabytes MB';
  }

  @override
  String get aiDownloadNote => '模型由 Android 下载，不是本应用，并且只在你点「下载」时才开始。';

  @override
  String get aiPreferFast => '使用更快的模型';

  @override
  String get aiPreferFastBody => '回答来得更快，通常也更简短。';

  @override
  String get aiModelStorageNote => '模型属于 Android，与使用它的其他应用共用，因此无法在这里删除。';

  @override
  String get aiModelAppleNote => '模型属于 Apple Intelligence，由系统管理。';

  @override
  String get aiTechnicalDetails => '技术详情';

  @override
  String aiCoreVersion(String version) {
    return 'AICore $version';
  }

  @override
  String get aiCoreMissing => '本设备未安装 AICore。';

  @override
  String get aiGeneratedLabel => '在本设备上生成——可能有误';

  @override
  String get aiClearInsights => '清除已生成的洞察';

  @override
  String get aiClearInsightsBody => '它们只保存在本设备上，下次打开页面时会重新生成。';

  @override
  String get aiClearInsightsDone => '已清除生成的洞察';

  @override
  String get aiInsightTitle => 'AI 洞察';

  @override
  String get aiRegenerate => '重新生成';

  @override
  String get aiGenerating => '正在思考…';

  @override
  String aiGeneratedAt(String time) {
    return '生成于 $time';
  }

  @override
  String get aiInsightFailed => '模型这次没能给出回答。';

  @override
  String get aiInsightSkipped => '模型拒绝对这些数据发表意见。';

  @override
  String get aiQuotaHint => '本设备今天的模型使用次数已达上限，请明天再试。';

  @override
  String get aiForegroundHint => '模型工作时请保持应用在前台。';

  @override
  String get aiLanguageUnsupported => '端侧模型无法使用这种语言写作。';

  @override
  String get aiOpenSettings => '设置';

  @override
  String get aiFinanceCosts => '成本';

  @override
  String get aiFinanceRecurring => '周期费用';

  @override
  String get settingsUiStyle => '界面风格';

  @override
  String get settingsUiStyleDesc =>
      'Expressive 使用更圆润的形状、更粗的标题和悬浮导航栏。Material 3 为标准外观，使用通栏导航栏。';

  @override
  String get settingsUiStyleMaterial3 => 'Material 3';

  @override
  String get settingsUiStyleExpressive => 'Expressive';

  @override
  String get settingsNavPlacement => '导航栏位置';

  @override
  String get settingsNavPlacementDesc =>
      '全部放在底部；宽屏（折叠屏展开、平板、桌面）时放在侧边；或全部放在侧边（手机上不推荐）。';

  @override
  String get settingsNavPlacementBottom => '全部底部';

  @override
  String get settingsNavPlacementSideOnWide => '宽屏侧边';

  @override
  String get settingsNavPlacementSide => '全部侧边';

  @override
  String get settingsRailSide => '侧边导航栏位置';

  @override
  String get settingsRailSideDesc => '侧边导航栏显示在窗口的哪一侧。';

  @override
  String get settingsRailSideLeft => '左侧';

  @override
  String get settingsRailSideRight => '右侧';

  @override
  String get backupModuleProfile => '个人资料';

  @override
  String get profileTitle => '个人资料';

  @override
  String get profileName => '名称';

  @override
  String get profileNamePlaceholder => '设置你的名称';

  @override
  String get profileEditHint => '名称和头像会在你的设备间同步';

  @override
  String get profileChangeAvatar => '选择头像';

  @override
  String get profileRemoveAvatar => '移除';

  @override
  String get profileAvatarError => '无法使用此图片';

  @override
  String get profileOpenSettings => '个人资料与设置';

  @override
  String get profileAdjustAvatar => '调整头像';

  @override
  String get profileAvatarRotate => '旋转';

  @override
  String get profileAvatarReset => '重置';

  @override
  String get profileAvatarEditorHint => '拖动以移动，双指缩放或滚动鼠标滚轮以缩放。';

  @override
  String get topologyZoomIn => '放大';

  @override
  String get topologyZoomOut => '缩小';

  @override
  String get topologyGestureHint =>
      '点按以选择。拖动以移动；双指缩放或 Ctrl + 滚轮缩放；滚轮移动视图（按住 Shift 横向移动）。';

  @override
  String get dataSetGroupBy => '分组';

  @override
  String get dataSetGroupNone => '不分组';

  @override
  String get dataSetGroupByDevice => '按设备';

  @override
  String get dataSetGroupByStorage => '按存储';

  @override
  String get dataSetUnlinked => '未存放在任何存储上';

  @override
  String dataSetCopies(int count) {
    return '$count 份副本';
  }

  @override
  String get dataSetSingleCopy => '仅一份副本';

  @override
  String dataSetAlsoOn(String places) {
    return '其他位置：$places';
  }

  @override
  String dataSetStorageFallback(int number) {
    return '存储 $number';
  }

  @override
  String get dataSetStoragesHint => '勾选的每块存储都保存一份完整的副本。';

  @override
  String get dataSetTopology => '资料集拓扑';

  @override
  String get dataSetTopologyEmpty => '还没有资料集存放在任何存储上。';

  @override
  String get dataSetTopologySelectHint => '选择设备、存储或资料集，查看副本所在的位置。';

  @override
  String get dataSetTopologyShowLinks => '显示同步连线';

  @override
  String get dataSetTopologyShowEmpty => '显示没有资料集的设备';

  @override
  String get dataSetTopologyNoDataSets => '没有资料集';

  @override
  String get dataSetTopologyLegendDevice => '设备';

  @override
  String get dataSetTopologyLegendStorage => '存储';

  @override
  String get dataSetTopologyLegendDataSet => '资料集副本';

  @override
  String get dataSetTopologyLegendSync => '同一资料集的副本';

  @override
  String get dataSetTopologyCopiesTitle => '副本';

  @override
  String get aiGpuTitle => '本地模型使用 GPU';

  @override
  String get aiGpuDescription => '在支持的设备上更快。如果 GPU 无法加载或运行模型，会自动改用 CPU，并记住这一点。';

  @override
  String get aiGpuUnavailable => '此设备没有经过验证的 GPU 支持，本地模型在 CPU 上运行。';

  @override
  String get aiDiagnosticsCopy => '复制';

  @override
  String get aiDiagnosticsCopied => '已复制技术详情';

  @override
  String get aiDiagnosticsNotIncluded => '此版本未包含';

  @override
  String get aiCustomModelAdd => '添加自定义模型';

  @override
  String get aiCustomModelRepository => 'Hugging Face 仓库';

  @override
  String get aiCustomModelRepositoryHint => 'owner/name 或 huggingface.co 链接';

  @override
  String get aiCustomModelList => '列出文件';

  @override
  String get aiCustomModelNoFiles => '这个仓库没有 GGUF 文件。';

  @override
  String get aiCustomModelSplit => '分成多个文件——不支持';

  @override
  String aiCustomModelListFailed(String reason) {
    return '无法列出这个仓库（$reason）';
  }

  @override
  String get aiCustomModelWarningTitle => '未经验证的模型';

  @override
  String get aiCustomModelWarningBody =>
      '这个模型没有在本应用中测试过。它可能无法加载、运行缓慢或内存不足，回答也可能质量差或出错。';

  @override
  String aiCustomModelArchSupported(String architecture) {
    return '架构：$architecture——内置 llama.cpp 支持';
  }

  @override
  String aiCustomModelArchUnsupported(String architecture) {
    return '架构：$architecture——内置 llama.cpp 不支持，很可能无法加载';
  }

  @override
  String get aiCustomModelArchUnknown => '架构：未知——无法读取文件头';

  @override
  String aiCustomModelStorage(String size) {
    return '需要约 $size 存储空间，运行时也需要差不多同样多的可用内存';
  }

  @override
  String aiCustomModelLicense(String license) {
    return '许可证：$license。遵守许可证由你自行负责。';
  }

  @override
  String get aiCustomModelLicenseUnknown => '许可证：未注明。请自行确认。';

  @override
  String get aiCustomModelAccept => '我了解这个模型不受支持';

  @override
  String get aiCustomModelBadge => '未验证';

  @override
  String get aiCustomModelRemove => '从列表中移除';

  @override
  String get aiModelRename => '重命名';

  @override
  String get aiModelAliasHint => '留空则使用自动生成的名称';

  @override
  String get aiModelSave => '保存';
}

/// The translations for Chinese, as used in Taiwan (`zh_TW`).
class AppLocalizationsZhTw extends AppLocalizationsZh {
  AppLocalizationsZhTw() : super('zh_TW');

  @override
  String get aiLocalPrivacyPolicy =>
      '本機 AI 模型：您可以主動從 Hugging Face 下載 Qwen3.5 0.8B/2B 或 Gemma 4 E2B（4 位元），也可以在確認警告後從 Hugging Face 儲存庫選擇一個 GGUF 模型。列出儲存庫、讀取檔案開頭和下載時，Hugging Face 會得知您的 IP 位址，但不會收到應用程式記錄。檔案依固定到儲存庫提交的 SHA-256 驗證，僅保留在本裝置，不進入同步、備份或 ZIP 匯出。推論在本裝置的處理器上執行，只有您開啟時才使用 GPU，不會把提示傳送到伺服器。刪除檔案不影響已產生的內容。模型從不自動下載。';

  @override
  String get webdavPrivacyTitle => 'WebDAV 隱私提醒';

  @override
  String get webdavPrivacyIntro => '啟用同步前，請了解將傳送的資料。';

  @override
  String get webdavPrivacyData => '同步的資料';

  @override
  String get webdavPrivacyOptional => '引用的圖片';

  @override
  String get webdavPrivacyDestination => '您設定的伺服器';

  @override
  String get webdavPrivacyEncryption => '伺服器上的儲存';

  @override
  String get webdavPrivacyTransport => '連線安全';

  @override
  String get webdavPrivacyHttps => 'HTTPS 加密傳輸中的資料，但伺服器管理員仍可讀取儲存的資料。';

  @override
  String get webdavPrivacyHttp => 'HTTP 不加密連線，資料和憑證可能洩漏；僅使用私人網路不代表已加密。';

  @override
  String get webdavPrivacyNoThirdParties => '同步僅向您設定的 WebDAV 伺服器傳送資料。';

  @override
  String get webdavPrivacyConfirm => '我已了解，繼續';

  @override
  String get webdavPrivacyInventory => '裝置、網路、資料集、服務和個人資料';

  @override
  String get webdavPrivacyImages => '引用的照片與個人頭像';

  @override
  String get webdavPrivacyPlaintext => 'JSON 記錄和圖片沒有應用層加密。伺服器存取權限決定誰能讀取它們。';

  @override
  String get webdavPrivacyPaused => '同步已暫停，請在本裝置上檢視並確認隱私提醒。';

  @override
  String get webdavPrivacyReview => '檢視提醒';

  @override
  String get aiSourceTitle => 'AI 來源與模型';

  @override
  String get aiSourceAuto => '自動（系統 AI）';

  @override
  String get aiSourceSystem => '系統 AI';

  @override
  String get aiSourceNeedsPreparation => '使用前請準備模型';

  @override
  String get aiLocalModels => '本機模型';

  @override
  String get aiModelInstalled => '已安裝';

  @override
  String get aiModelDownloading => '正在下載';

  @override
  String get aiModelVerifying => '正在驗證';

  @override
  String get aiModelFailed => '模型操作失敗。請檢查儲存空間和連線後重試。';

  @override
  String get aiModelNotInstalled => '未安裝';

  @override
  String get aiModelVerify => '驗證';

  @override
  String get aiModelRemove => '移除模型檔案';

  @override
  String get aiModelRemoveBody => '僅移除已下載的模型檔案，模型記錄和生成歷史會保留。';

  @override
  String get aiSourceClearBody => 'AI 來源已變更。是否清除之前來源生成的內容？選擇保留會保留現有內容。';

  @override
  String get aiSourceKeep => '保留現有內容';

  @override
  String get aiActionCancel => '取消';

  @override
  String get networkImportReassign => '此節點將從原裝置移至所選裝置；原裝置仍保留在裝置清單中。';

  @override
  String get networkImportTarget => '對應裝置';

  @override
  String get networkImportDeviceName => '裝置名稱';

  @override
  String get networkImportCategory => '裝置分類';

  @override
  String get networkImportChanges => '選擇要套用的修改';

  @override
  String get networkImportKeepHint => '未勾選欄位保留既有值。Device ID 識別節點。儲存前請核對自動配對。';

  @override
  String get networkImportEmpty => '空值';

  @override
  String get networkImportSkipAll => '全部略過';

  @override
  String get networkImportAutoMatch => '恢復自動配對';

  @override
  String get networkImportMatchId => '依節點 ID 配對';

  @override
  String get networkImportMatchName => '依名稱精確配對';

  @override
  String get networkImportMatchNormalized => '忽略分隔符依名稱配對';

  @override
  String get networkImportNoMatch => '未配對，請選擇既有裝置或新增';

  @override
  String get networkImportAmbiguous => '多個候選，請選擇對應裝置';

  @override
  String get networkImportDuplicate => '多列關聯此裝置，請調整選擇';

  @override
  String get hardwareIntegrated => '整合式顯示卡';

  @override
  String get hardwareDiscrete => '獨立顯示卡';

  @override
  String get hardwareExternal => '外接';

  @override
  String get hardwareBuiltIn => '內建';

  @override
  String get hardwareInner => '內螢幕';

  @override
  String get hardwareOuter => '外螢幕';

  @override
  String get hardwareUnspecified => '未指定';

  @override
  String get hardwareDisplays => '顯示器';

  @override
  String get hardwareMoveUp => '上移';

  @override
  String get hardwareKind => 'GPU 類型';

  @override
  String get hardwareRole => '螢幕角色';

  @override
  String get hardwareDisplayName => '螢幕名稱';

  @override
  String get hardwareRefreshRate => '更新率（Hz）';

  @override
  String get hardwareAdd => '新增';

  @override
  String get hardwareNotes => '備註';

  @override
  String get networkImportCsv => '匯入 Tailscale CSV';

  @override
  String get networkImportPreview =>
      '逐列選擇關聯既有裝置、新增裝置或略過。保留既有裝置規格。若儲存部分失敗，請在此重試以沿用相同裝置 ID。';

  @override
  String get networkImportFailed => '操作失敗';

  @override
  String get networkImportSkip => '略過';

  @override
  String get networkImportNew => '新增裝置';

  @override
  String get networkImportUpdate => '更新';

  @override
  String get networkImportDetails => '匯入詳細資訊';

  @override
  String get networkConfigRead => '讀取檔案';

  @override
  String get networkConfigExport => '匯出檔案';

  @override
  String get networkConfigCopy => '複製';

  @override
  String get networkConfigText => '設定原文';

  @override
  String get networkConfigRecorded => '已記錄設定';

  @override
  String get appTitle => 'MyDevice!!!!!';

  @override
  String get navDevices => '裝置';

  @override
  String get navSettings => '設定';

  @override
  String get deviceCategoryDesktop => '桌上型電腦';

  @override
  String get deviceCategoryLaptop => '筆記型電腦';

  @override
  String get deviceCategoryPhone => '手機';

  @override
  String get deviceCategoryTablet => '平板';

  @override
  String get deviceCategoryHeadphone => '耳機';

  @override
  String get deviceCategoryWatch => '手錶';

  @override
  String get deviceCategoryRouter => '路由器';

  @override
  String get deviceCategoryGameConsole => '遊戲機';

  @override
  String get deviceCategoryVps => '雲端伺服器';

  @override
  String get deviceCategoryDevBoard => '開發板';

  @override
  String get deviceCategoryOther => '其他';

  @override
  String get deviceName => '名稱';

  @override
  String get deviceBrand => '品牌';

  @override
  String get deviceModel => '型號';

  @override
  String get deviceCategory => '類別';

  @override
  String get devicePurchaseDate => '購入日期';

  @override
  String get deviceReleaseDate => '發佈時間';

  @override
  String get deviceNotes => '備註';

  @override
  String get deviceLocation => '位置';

  @override
  String get mapPickLocation => '選擇位置';

  @override
  String get mapSearchHint => '搜尋位置…';

  @override
  String get cpuInfo => 'CPU';

  @override
  String get cpuModel => '型號';

  @override
  String get cpuArchitecture => '架構';

  @override
  String get cpuFrequency => '主頻';

  @override
  String get cpuPCores => '大核';

  @override
  String get cpuECores => '小核';

  @override
  String get cpuThreads => '執行緒';

  @override
  String get cpuCache => '快取';

  @override
  String get gpuInfo => 'GPU';

  @override
  String get gpuModel => '型號';

  @override
  String get gpuArchitecture => '架構';

  @override
  String get ram => '記憶體';

  @override
  String get storage => '儲存';

  @override
  String get screenSize => '螢幕尺寸';

  @override
  String get screenResolution => '解析度';

  @override
  String get ppi => 'PPI';

  @override
  String get battery => '電池';

  @override
  String get os => '作業系統';

  @override
  String get addDevice => '新增裝置';

  @override
  String get editDevice => '編輯裝置';

  @override
  String get deleteDevice => '刪除裝置';

  @override
  String deleteDeviceConfirm(String name) {
    return '確定要刪除「$name」嗎？';
  }

  @override
  String get save => '儲存';

  @override
  String get cancel => '取消';

  @override
  String get delete => '刪除';

  @override
  String get noDevices => '還沒有裝置，點選 + 新增一個吧！';

  @override
  String get deviceDetail => '裝置詳情';

  @override
  String get swipeEditHint => '編輯';

  @override
  String get swipeDeleteHint => '刪除';

  @override
  String get fromTemplate => '從範本建立';

  @override
  String get settingsTheme => '主題';

  @override
  String get settingsThemeSystem => '跟隨系統';

  @override
  String get settingsThemeLight => '淺色';

  @override
  String get settingsThemeDark => '深色';

  @override
  String get settingsLanguage => '語言';

  @override
  String get settingsLanguageSystem => '跟隨系統';

  @override
  String get settingsGeneral => '一般';

  @override
  String get settingsData => '資料';

  @override
  String get settingsAbout => '關於';

  @override
  String get settingsVersion => '版本';

  @override
  String get settingsPrivacyPolicy => '隱私政策';

  @override
  String get settingsLicense => '授權條款 (GPLv3)';

  @override
  String get settingsLicenses => '開源授權';

  @override
  String get backupTitle => '備份';

  @override
  String get backupSubtitle => '本機備份與還原點';

  @override
  String get backupIncremental => '增量備份';

  @override
  String get backupIncrementalHelp =>
      '儲存變更與引用的圖片。請完整保留 timeline-v3 資料夾，舊版應用程式無法讀取這些還原點。';

  @override
  String get backupCreate => '建立備份';

  @override
  String get backupCreated => '備份已建立';

  @override
  String get backupAutoBackup => '自動備份';

  @override
  String get backupRetention => '保留期限';

  @override
  String get backupKeepForever => '永久保留';

  @override
  String backupKeepDays(int days) {
    return '$days 天';
  }

  @override
  String backupHistory(int count) {
    return '歷史記錄 ($count)';
  }

  @override
  String get backupNoBackups => '暫無備份';

  @override
  String get backupRestore => '還原';

  @override
  String get backupRestoreConfirm => '這將使用備份覆蓋所選資料，是否繼續？';

  @override
  String get backupRestored => '備份已還原';

  @override
  String get backupRestoreFailed => '還原失敗';

  @override
  String backupRestoreMissingImages(int count) {
    return '已還原，但備份圖片儲存中缺少 $count 張圖片';
  }

  @override
  String get backupDeleteConfirm => '刪除此備份？此操作無法復原。';

  @override
  String get backupFailed => '備份失敗';

  @override
  String get backupAutoBackupDesc => '每天自動建立一次備份';

  @override
  String get backupLocalOnlyNote => '還原點只保存在本機。WebDAV 只同步目前的資料。';

  @override
  String get backupLatest => '最近備份';

  @override
  String get backupFull => '完整備份';

  @override
  String get backupProtection => '還原前保護點';

  @override
  String backupChangeCount(int count) {
    return '$count 項變更';
  }

  @override
  String get backupUnchanged => '與上次備份相比沒有變更';

  @override
  String get backupRestoreWarning => '還原會暫停自動同步，請確認資料後再開啟。';

  @override
  String get replicaTitle => 'WebDAV v2 · 增量同步';

  @override
  String get replicaIntro => '僅同步變更的記錄和圖片。切換前先檢查伺服器。';

  @override
  String get replicaConfigure => '請先儲存 WebDAV 連線，保留原來的目錄路徑。';

  @override
  String get replicaStart => '設定新版同步';

  @override
  String get replicaCheck => '檢查伺服器';

  @override
  String get replicaDisclosure =>
      '將以暫存測試檔案檢查下方目錄。確認切換後，本機使用 SQLite，保留原始檔案。舊版應用程式看不到新版的修改。伺服器能讀取同步內容，請使用 HTTPS。';

  @override
  String get replicaLocalSource => '使用本機資料，略過舊版雲端';

  @override
  String get replicaLegacySource => '預覽舊版雲端資料';

  @override
  String get replicaChoose => '此目錄還沒有新版資料庫。請選擇初始資料。若要匯入舊版雲端資料，請先暫停其他舊裝置上的編輯。';

  @override
  String get replicaJoin => '加入現有的新版資料庫';

  @override
  String get replicaInitialize => '在此建立新版資料庫';

  @override
  String get replicaReview => '檢視差異';

  @override
  String get replicaReviewHint =>
      '展開項目可比較內容。加入或匯入時預設使用雲端版本，請選取要保留的本機修改。原始檔案仍在本機。切換後自動同步預設關閉。';

  @override
  String get replicaActivate => '確認切換至新版同步';

  @override
  String get replicaReady => '本機已使用新版同步。請保持目前的伺服器、帳號和目錄。';

  @override
  String get replicaPending => '待同步變更';

  @override
  String get replicaRevision => '雲端版本';

  @override
  String get replicaConflicts => '待處理衝突';

  @override
  String get replicaLocal => '本機';

  @override
  String get replicaCloud => '雲端';

  @override
  String get replicaAbsent => '無此項目';

  @override
  String get replicaApply => '套用選擇';

  @override
  String get replicaPaused =>
      '還原後已暫停發佈。請檢查還原的資料。確認後，下次同步可將修改和刪除上傳至雲端。自動同步會保持關閉。';

  @override
  String get replicaApprove => '允許還原後同步';

  @override
  String get replicaFailure => '操作未完成。請檢查網路及可用空間後重試。';

  @override
  String get replicaAddress =>
      '請檢查 WebDAV 位址和資料夾。使用 Nextcloud 時，請從「檔案」設定複製 WebDAV 位址。';

  @override
  String get replicaLocked => '伺服器暫時鎖定了檔案。請等其他上傳完成後，在原資料夾重試。';

  @override
  String get replicaLimited => '伺服器正在限制請求頻率，請稍等幾分鐘再試。';

  @override
  String get replicaQuota => '雲端空間不足，請檢查帳號的儲存配額後重試。';

  @override
  String get replicaServer => 'WebDAV 請求失敗，請檢查伺服器和代理伺服器設定後重試。';

  @override
  String get replicaNetwork => '無法連線至伺服器，請檢查網路、WebDAV 位址和 HTTPS 憑證。';

  @override
  String get replicaUnsupported =>
      '伺服器未通過並行寫入測試。請使用支援排他建立和強 ETag 的 WebDAV 伺服器。';

  @override
  String get replicaChanged => '資料已變更或有操作尚未完成。請先完成原有同步或處理衝突，再重新開啟設定。';

  @override
  String get replicaDenied => '請檢查帳號、密碼與目錄權限。';

  @override
  String get replicaInvalid => '請核對應用程式目錄、資料格式及引用圖片。資料驗證失敗，無法啟用。';

  @override
  String get replicaReconnect => '請重新連線至原伺服器、帳號和目錄。本機新版資料仍保留。';

  @override
  String get replicaWorking => '正在處理資料…';

  @override
  String get replicaVerify => '正在核對本機資料';

  @override
  String get replicaPublish => '正在上傳並驗證資料庫';

  @override
  String get replicaInstall => '正在切換本機儲存空間';

  @override
  String get replicaRefresh => '重新整理預覽';

  @override
  String get replicaRecheck => '檢查已登記的資料庫';

  @override
  String get replicaBusy => '有其他操作正在進行。此頁已保留預覽和選擇，請等操作完成後再確認。';

  @override
  String get replicaLegacyConflict => '舊版同步仍有未處理的衝突。請關閉設定精靈，點選「立即同步」並逐項檢查衝突。';

  @override
  String get replicaLegacyUncertain =>
      '舊版有一次上傳結果尚未確認。請關閉設定精靈，使用原帳號和資料夾執行「立即同步」來核對。';

  @override
  String get replicaLocalChanged => '預覽後本機資料有變更。請重新整理預覽，再次核對後再確認。';

  @override
  String get replicaRemoteChanged => '雲端資料庫已變更。請重新檢查原資料夾，核對最新版本。';

  @override
  String get replicaLegacyBusy => '舊版雲端資料夾仍有同步鎖。請等舊裝置同步完成後再預覽。';

  @override
  String get replicaLegacyEmpty => '這裡沒有舊版雲端資料。請核對資料夾，或在確認本機資料完整後選擇使用本機資料。';

  @override
  String get replicaReconcile => '伺服器可能已登記資料庫。請保留原資料夾，重新檢查後加入現有資料庫。';

  @override
  String get replicaLocalReview =>
      '確認後會將這些記錄和圖片上傳至上方資料夾，本機切換為 SQLite。保留原始檔案，自動同步預設關閉。';

  @override
  String get replicaSource => '選擇初始資料';

  @override
  String get backupIncrementalFailed => '增量備份失敗。可先關閉「增量備份」並建立完整備份，再核對記錄與引用圖片。';

  @override
  String get replicaImages => '圖片';

  @override
  String get syncPending => '本機變更待同步';

  @override
  String get syncUncertain => '上傳結果尚未確認，下次同步會先核對雲端。';

  @override
  String get syncRetry => '下次重試';

  @override
  String get backupActionFailed => '操作未完成，請檢查儲存空間後重試。';

  @override
  String get backupCorrupt => '已損壞';

  @override
  String get backupRestoredSyncDisabled => '備份已還原。為保護還原的資料，已停用自動同步。';

  @override
  String get backupForceUploadPrompt =>
      '現在將還原的資料上傳到 WebDAV 嗎？遠端資料將被還原後的本地資料覆蓋。';

  @override
  String get backupForceUploadSkip => '暫不';

  @override
  String get backupForceUploadDone => '強制上傳完成';

  @override
  String get backupForceUploadFailed => '強制上傳失敗';

  @override
  String get exportData => '匯出資料';

  @override
  String get exportAsZip => '匯出為 ZIP';

  @override
  String get exportAsZipDesc => '完整資料壓縮檔（裝置資料 + 圖片），用於備份或遷移';

  @override
  String get exportAsMarkdown => '匯出為 Markdown';

  @override
  String get exportAsMarkdownDesc => '裝置清單及網路、資料集資訊，用於 LLM 個人化學習';

  @override
  String get importData => '匯入資料';

  @override
  String get exportSuccess => '資料匯出成功';

  @override
  String get importSuccess => '資料匯入成功';

  @override
  String get importFailed => '匯入失敗';

  @override
  String get importConfirm => '這將覆蓋目前的資料，確定要繼續嗎？';

  @override
  String get dataMigration => '開啟資料資料夾';

  @override
  String get dataMigrationDesc => '開啟應用程式資料目錄';

  @override
  String get settingsStorageLocation => '儲存位置';

  @override
  String get settingsStoragePathHint => '輸入資料儲存目錄路徑。留空使用預設路徑。';

  @override
  String get settingsDirectoryPath => '目錄路徑';

  @override
  String get settingsResetDefault => '恢復預設';

  @override
  String get settingsResetDefaultLocation => '已恢復預設儲存位置';

  @override
  String get settingsStoragePathUpdated => '儲存位置已更新';

  @override
  String get settingsStoragePathFailed => '無法變更儲存位置。';

  @override
  String get settingsStoragePathUnmovedTitle => '部分項目未能移動';

  @override
  String settingsStoragePathUnmovedBody(String folder) {
    return '以下項目仍在 $folder 中。在你手動將它們移到新位置之前，應用程式無法讀取它們：';
  }

  @override
  String totalDevices(int count) {
    return '$count 台裝置';
  }

  @override
  String get storageType => '類型';

  @override
  String get storageInterface => '介面';

  @override
  String get storageTypeSsd => 'SSD';

  @override
  String get storageTypeSdCard => 'SD 卡';

  @override
  String get storageTypeHdd => '機械硬碟';

  @override
  String get storageInterfaceM2Nvme => 'M.2 NVMe';

  @override
  String get storageInterfaceSata25 => '2.5\" SATA';

  @override
  String get storageInterfaceM2Sata => 'M.2 SATA';

  @override
  String get storageInterfaceUsb => 'USB';

  @override
  String get ramType => '記憶體類型';

  @override
  String get sortTitle => '排序';

  @override
  String get sortCustom => '自訂順序';

  @override
  String get sortAlphabetical => '字母順序';

  @override
  String get sortPurchaseDate => '購買時間';

  @override
  String get sortReleaseDate => '發佈時間';

  @override
  String get sortAscending => '正序';

  @override
  String get sortSubnet => '子網路';

  @override
  String get sortGroupByCategory => '按類別分組';

  @override
  String get sortReorder => '調整順序…';

  @override
  String get sortByIp => 'IP位址';

  @override
  String get sortExitNodeFirst => '出口節點置頂';

  @override
  String get navNetworks => '網路';

  @override
  String get noNetworks => '還沒有網路，點選 + 新增一個吧！';

  @override
  String get addNetwork => '新增網路';

  @override
  String get editNetwork => '編輯網路';

  @override
  String get deleteNetwork => '刪除網路';

  @override
  String get deleteNetworkConfirm => '這將刪除該網路及其所有裝置分配，確定要繼續嗎？';

  @override
  String get networkName => '名稱';

  @override
  String get networkType => '類型';

  @override
  String get networkSubnet => '子網路';

  @override
  String get networkGateway => '閘道';

  @override
  String get networkDns => 'DNS 伺服器';

  @override
  String get networkNotes => '備註';

  @override
  String get networkNotesHint => '配置資訊、金鑰、備註…';

  @override
  String get networkTypeLan => '區域網路';

  @override
  String get networkTypeTailscale => 'Tailscale';

  @override
  String get networkTypeZerotier => 'ZeroTier';

  @override
  String get networkTypeEasytier => 'EasyTier';

  @override
  String get networkTypeWireguard => 'WireGuard';

  @override
  String get networkTypeOther => '其他';

  @override
  String get networkDevices => '裝置';

  @override
  String get noNetworkDevices => '該網路下還沒有裝置。';

  @override
  String get networkDeviceConfig => '裝置設定';

  @override
  String get networkAddressMode => '位址模式';

  @override
  String get addressModeDhcp => 'DHCP';

  @override
  String get addressModeStatic => '靜態 IP';

  @override
  String get networkIpAddress => 'IP 位址';

  @override
  String get networkHostname => '主機名稱';

  @override
  String get networkExitNode => '出口節點';

  @override
  String get networkPickDevice => '選擇裝置';

  @override
  String get removeDevice => '移除裝置';

  @override
  String get removeDeviceConfirm => '確定從該網路中移除此裝置嗎？';

  @override
  String get settingsConfirm => '確認';

  @override
  String get settingsWebDAVSync => 'WebDAV 同步';

  @override
  String get settingsWebDAVServerURL => '伺服器位址';

  @override
  String get settingsWebDAVUsername => '使用者名稱';

  @override
  String get settingsWebDAVPassword => '密碼';

  @override
  String get settingsWebDAVRemotePath => '遠端路徑';

  @override
  String get settingsWebDAVNextcloud => 'Nextcloud 預設';

  @override
  String get settingsWebDAVForceUpload => '強制上傳';

  @override
  String get settingsWebDAVForceDownload => '強制下載';

  @override
  String get settingsWebDAVForceUploadConfirmTitle => '確認強制上傳？';

  @override
  String get settingsWebDAVForceUploadConfirmBody =>
      '將用本地資料與圖片覆蓋遠端內容。上次同步後遠端的變更將遺失。';

  @override
  String get settingsWebDAVForceDownloadConfirmTitle => '確認強制下載？';

  @override
  String get settingsWebDAVForceDownloadConfirmBody =>
      '將用遠端資料與圖片取代本地內容。上次同步後本地的變更將遺失。';

  @override
  String get syncPhaseConnecting => '正在連線…';

  @override
  String syncPhaseDownloadingData(String file, int current, int total) {
    return '正在下載 $file（$current/$total）';
  }

  @override
  String syncPhaseMerging(String file) {
    return '正在合併 $file…';
  }

  @override
  String syncPhaseUploadingData(String file) {
    return '正在上傳 $file…';
  }

  @override
  String syncPhaseUploadingImages(int current, int total) {
    return '正在上傳圖片（$current/$total）';
  }

  @override
  String syncPhaseDownloadingImages(int current, int total) {
    return '正在下載圖片（$current/$total）';
  }

  @override
  String get commonOk => '確定';

  @override
  String get settingsWebDAVTestConnection => '測試連線';

  @override
  String get settingsWebDAVConnectionSuccess => '連線成功';

  @override
  String get settingsWebDAVConnectionFailed => '連線失敗';

  @override
  String get settingsWebDAVConfigSaved => '設定已儲存';

  @override
  String get settingsWebDAVSyncNow => '立即同步';

  @override
  String get settingsWebDAVSyncing => '同步中…';

  @override
  String get settingsWebDAVSyncSuccess => '同步完成';

  @override
  String get settingsWebDAVSyncFailed => '同步失敗';

  @override
  String settingsWebDAVSyncImageWarnings(int count) {
    return '同步完成，但$count張圖片傳輸失敗';
  }

  @override
  String get settingsWebDAVAutoSync => '自動同步';

  @override
  String get settingsWebDAVAutoSyncDesc => '編輯後與應用程式恢復時自動同步';

  @override
  String get settingsWebDAVDisconnect => '中斷連線';

  @override
  String get settingsWebDAVConfigRemoved => '設定已移除';

  @override
  String get settingsWebDAVAutoSyncFailed => '自動同步失敗';

  @override
  String get settingsWebDAVAutoSyncConflict => '自動同步發現衝突';

  @override
  String get settingsWebDAVLastSuccess => '上次成功同步';

  @override
  String get backupRestoreModules => '選擇要還原的模組';

  @override
  String get backupSelectAll => '全選';

  @override
  String get backupModuleDevices => '裝置';

  @override
  String get backupModuleNetworks => '網路';

  @override
  String get backupModuleDatasets => '資料集';

  @override
  String get navDataSets => '資料集';

  @override
  String get noDataSets => '還沒有資料集，點選 + 新增一個吧！';

  @override
  String get addDataSet => '新增資料集';

  @override
  String get editDataSet => '編輯資料集';

  @override
  String get deleteDataSet => '刪除資料集';

  @override
  String deleteDataSetConfirm(String name) {
    return '確定要刪除「$name」嗎？';
  }

  @override
  String get dataSetName => '名稱';

  @override
  String get dataSetEmoji => '圖示';

  @override
  String get dataSetStorages => '存放副本的儲存';

  @override
  String get dataSetNoDeviceStorages => '沒有找到包含儲存的裝置';

  @override
  String get mapViewDevices => '裝置地圖';

  @override
  String get mapViewNetworkDevices => '網路裝置地圖';

  @override
  String get mapNoLocations => '沒有裝置設定了位置資訊。';

  @override
  String get deviceEmoji => '圖示';

  @override
  String get deviceImage => '圖片';

  @override
  String get devicePickImage => '選擇圖片';

  @override
  String get deviceChangeImage => '更換';

  @override
  String get deviceChooseThumbnail => '縮圖';

  @override
  String get deviceThumbnailAutomatic => '自動';

  @override
  String get deviceThumbnailSearch => '搜尋縮圖';

  @override
  String get deviceEditImage => '編輯圖片';

  @override
  String get imageEditorTitle => '編輯圖片';

  @override
  String get imageEditorUse => '使用';

  @override
  String get imageEditorUseOriginal => '使用原圖';

  @override
  String get imageEditorCropHint => '拖曳和縮放以選擇要保留的部分';

  @override
  String get imageEditorRemoveBackground => '去背景';

  @override
  String get imageEditorRemoveBackgroundDesc => '清除與邊緣相連的純色背景';

  @override
  String get imageEditorTolerance => '容差';

  @override
  String get imageEditorRoundedCorners => '圓角';

  @override
  String get imageEditorRoundedCornersDesc => '適用於在雜亂背景上緊貼裁切的手機或平板';

  @override
  String get imageEditorSizeInCircle => '圓內佔比';

  @override
  String get imageEditorReset => '重設';

  @override
  String get imageEditorDecodeFailed => '無法編輯這張圖片，將按原樣使用';

  @override
  String get deviceRemoveIcon => '移除圖示';

  @override
  String get deviceSerialNumber => '序號';

  @override
  String get storageBrand => '品牌';

  @override
  String get storageSerialNumber => '序號';

  @override
  String get storageStatus => '狀態';

  @override
  String get storageStatusOk => '正常';

  @override
  String get storageStatusFailed => '故障';

  @override
  String get storageStatusOffline => '離線';

  @override
  String get storageStatusNote => '狀態備註';

  @override
  String get storageStatusNoteHint => '例：2026-09-30 從陣列掉線';

  @override
  String get storageArrays => 'RAID 陣列';

  @override
  String get storageArrayAdd => '新增 RAID 陣列';

  @override
  String get storageArrayRemove => '移除 RAID 陣列';

  @override
  String get storageArrayName => '陣列名稱';

  @override
  String get storageArrayNameHint => '例：儲存池 1';

  @override
  String get storageArrayLevel => 'RAID 等級';

  @override
  String get storageArrayMembers => '成員硬碟';

  @override
  String get storageArrayHint => '陣列上的資料無論跨多少顆硬碟都只算一份副本。一顆硬碟最多屬於一個陣列。';

  @override
  String get storageArrayNoMembers => '請先在上方新增儲存。';

  @override
  String get storageArrayDegraded => '降級';

  @override
  String get storageArrayUnavailable => '已失效';

  @override
  String storageArraySummary(String level, int count) {
    return '$level · $count 顆硬碟';
  }

  @override
  String storageInArray(String array) {
    return '屬於 $array';
  }

  @override
  String dataSetCopiesUnavailable(int count) {
    return '$count 份不可用';
  }

  @override
  String get dataSetNoAvailableCopy => '沒有可用副本';

  @override
  String get dataSetTopologyLegendUnavailable => '故障硬碟上的副本';

  @override
  String get fetchFromInternet => '線上查詢';

  @override
  String get searchDeviceInfo => '取得裝置資訊';

  @override
  String get searchHint => '搜尋裝置名稱…';

  @override
  String get searchButton => '搜尋';

  @override
  String get searchNoResults => '找不到結果';

  @override
  String searchSourceBlocked(String source) {
    return '$source 攔截了自動存取';
  }

  @override
  String searchSourceUnreachable(String source) {
    return '無法連線到 $source';
  }

  @override
  String searchSourceMarkupChanged(String source) {
    return '$source 的頁面結構已變更，應用程式需要更新';
  }

  @override
  String get searchAllSourcesFailed => '所有資料來源都無法存取';

  @override
  String get searchPartialFailure => '部分資料來源未回應';

  @override
  String get searchApply => '套用';

  @override
  String get searchCurrent => '目前';

  @override
  String get searchFetched => '取得';

  @override
  String get searchDeviceImage => '裝置圖片';

  @override
  String get searchFetchImage => '下載';

  @override
  String get searchFetchingDetail => '正在取得詳細資訊…';

  @override
  String get searchCpuInfo => '搜尋 CPU';

  @override
  String get searchGpuInfo => '搜尋 GPU';

  @override
  String get searchCpuHint => '輸入 CPU 型號…';

  @override
  String get searchGpuHint => '輸入 GPU 型號…';

  @override
  String get searchTemplatePlaceholder => '搜尋…';

  @override
  String get cpuPresetSearch => '搜尋 CPU…';

  @override
  String get gpuPresetSearch => '搜尋 GPU…';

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
  String get locationHint => '例：家、辦公室、東京機房';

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
  String get backupModuleImages => '圖片';

  @override
  String syncConflictTitle(String name) {
    return '同步衝突：$name';
  }

  @override
  String get syncConflictBody => '此記錄在上次同步後在兩端均有修改。';

  @override
  String get syncConflictLocalVersion => '本機版本：';

  @override
  String get syncConflictRemoteVersion => '遠端版本：';

  @override
  String syncConflictModifiedAt(String time) {
    return '修改時間: $time';
  }

  @override
  String syncConflictRecordId(String id) {
    return 'ID: $id';
  }

  @override
  String get syncConflictKeepLocal => '保留本機';

  @override
  String get syncConflictKeepRemote => '保留遠端';

  @override
  String get trayShow => '顯示';

  @override
  String get trayQuit => '結束';

  @override
  String get settingsMinimizeToTray => '最小化至系統匣';

  @override
  String get settingsCloseToTray => '關閉時最小化至系統匣';

  @override
  String get settingsAutoStart => '開機自動啟動';

  @override
  String get settingsApiServer => 'API 伺服器設定';

  @override
  String get settingsApiEnabled => '本機 API 伺服器';

  @override
  String get settingsApiListenAddress => '監聽位址';

  @override
  String get settingsApiPort => '連接埠';

  @override
  String get settingsApiUsername => '使用者名稱';

  @override
  String get settingsApiPassword => '密碼';

  @override
  String settingsApiRunning(int port) {
    return '正在連接埠 $port 上執行';
  }

  @override
  String get settingsApiStopped => '已停止';

  @override
  String get settingsApiNeedCredentials => '監聽非 localhost 時需設定使用者名稱和密碼';

  @override
  String settingsApiRestarted(int port) {
    return 'API 伺服器已在連接埠 $port 上重啟';
  }

  @override
  String get settingsDesktop => '桌面端';

  @override
  String get lifecycleAndFinance => '生命週期與財務';

  @override
  String get deviceStatus => '狀態';

  @override
  String get statusInService => '服役中';

  @override
  String get statusRetired => '已退役';

  @override
  String get statusSold => '已售出';

  @override
  String get filterAll => '全部';

  @override
  String get deviceRetired => '是否退役';

  @override
  String get deviceRetiredDate => '退役時間';

  @override
  String get deviceSold => '是否售出';

  @override
  String get acquisitionType => '取得方式';

  @override
  String get acquisitionPurchased => '一次性買斷';

  @override
  String get acquisitionLeased => '租賃';

  @override
  String get acquisitionPurchasedWithSubscription => '買斷 + 訂閱';

  @override
  String get acquisitionOther => '其他';

  @override
  String get optionalNone => '不設定';

  @override
  String get purchasePrice => '購買價格';

  @override
  String get soldPrice => '售出價格';

  @override
  String get priceAmount => '金額';

  @override
  String get exchangeRateAuto => '使用自動匯率';

  @override
  String get exchangeRateAutoDisabled => '設定中已關閉自動更新，將使用已儲存匯率或內建備用匯率。';

  @override
  String get exchangeRateManual => '手動匯率';

  @override
  String exchangeRateManualHint(String from, String to) {
    return '1 $from = ? $to';
  }

  @override
  String get exchangeRateManualRequired => '請輸入手動匯率。';

  @override
  String get exchangeRateUnavailable => '無法取得匯率。請刷新匯率或輸入手動匯率。';

  @override
  String get recurringCosts => '週期費用';

  @override
  String get recurringCostType => '類型';

  @override
  String get recurringCostName => '名稱';

  @override
  String get recurringCostNameHint => '例如 AppleCare+、租賃月費';

  @override
  String get recurringCostPrice => '週期價格';

  @override
  String get recurringCostLease => '租賃';

  @override
  String get recurringCostInsurance => '保險';

  @override
  String get recurringCostSubscription => '訂閱';

  @override
  String get recurringCostOther => '其他';

  @override
  String get billingCycle => '計費週期';

  @override
  String get billingMonthly => '每月';

  @override
  String get billingYearly => '每年';

  @override
  String get financialOverview => '財務總覽';

  @override
  String get financialTotalCost => '總成本';

  @override
  String get financialDailyCost => '日均成本';

  @override
  String get financialAssetDistribution => '資產分布';

  @override
  String get financialDailyCostLogTrend => '日均成本趨勢（對數）';

  @override
  String get financialDevicesWithFinance => '已記錄';

  @override
  String get financialHistory => '歷史';

  @override
  String get financialFutureTrend => '未來趨勢';

  @override
  String get financialRange1Year => '1年';

  @override
  String get financialRange3Years => '3年';

  @override
  String get financialRangeAll => '全部';

  @override
  String get financialNoData => '暫無財務資料';

  @override
  String get settingsDefaultCurrency => '預設幣種';

  @override
  String get settingsAutoUpdateExchangeRates => '自動更新匯率';

  @override
  String get settingsRefreshExchangeRates => '刷新匯率';

  @override
  String get exchangeRateUpdated => '匯率已更新';

  @override
  String get exchangeRateUpdateFailed => '匯率更新失敗';

  @override
  String get navServices => '服務';

  @override
  String get servicesOverview => '概覽';

  @override
  String get servicesByDevice => '裝置';

  @override
  String get serviceRoutes => '鏈路';

  @override
  String get servicePorts => '連接埠';

  @override
  String get noServices => '還沒有服務。新增裝置上的服務來記錄連接埠和存取鏈路。';

  @override
  String get noServiceRoutes => '還沒有服務鏈路。';

  @override
  String get addService => '新增服務';

  @override
  String get editService => '編輯服務';

  @override
  String get deleteService => '刪除服務';

  @override
  String deleteServiceConfirm(String name) {
    return '刪除服務「$name」嗎？從該服務出發的鏈路也會被移除。';
  }

  @override
  String get serviceName => '服務名稱';

  @override
  String get serviceNameRequired => '請輸入服務名稱。';

  @override
  String get serviceDevice => '裝置';

  @override
  String get serviceTemplate => '範本';

  @override
  String get serviceCustom => '自訂服務';

  @override
  String get servicePickTemplate => '選擇服務範本';

  @override
  String get serviceCustomTemplateDesc => '從空白服務記錄開始';

  @override
  String get serviceFeaturedTemplate => '常用';

  @override
  String get serviceIcon => '圖示名稱';

  @override
  String get serviceKind => '類型';

  @override
  String get serviceRuntime => '執行方式';

  @override
  String get serviceState => '狀態';

  @override
  String get serviceEndpoints => '端點';

  @override
  String get serviceEndpoint => '端點';

  @override
  String get addServiceEndpoint => '新增端點';

  @override
  String get editServiceEndpoint => '編輯端點';

  @override
  String get serviceEndpointLabel => '標籤';

  @override
  String get serviceProtocol => '協定';

  @override
  String get serviceTransport => '傳輸層';

  @override
  String get servicePort => '連接埠';

  @override
  String get servicePortEnd => '結束連接埠';

  @override
  String get serviceBindAddress => '綁定地址';

  @override
  String get servicePath => '路徑';

  @override
  String get serviceScope => '範圍';

  @override
  String get servicePrimaryEndpoint => '主要端點';

  @override
  String get serviceDockerCompose => 'Docker Compose';

  @override
  String get copyServiceCompose => '複製 Compose';

  @override
  String get serviceComposeCopied => 'Docker Compose 已複製';

  @override
  String get addServiceRoute => '新增鏈路';

  @override
  String get editServiceRoute => '編輯鏈路';

  @override
  String get deleteServiceRoute => '刪除鏈路';

  @override
  String deleteServiceRouteConfirm(String name) {
    return '刪除鏈路「$name」嗎？';
  }

  @override
  String get serviceRouteName => '鏈路名稱';

  @override
  String get routeSourceService => '來源服務';

  @override
  String get serviceAccessLevel => '存取級別';

  @override
  String get serviceFinalUrl => '最終 URL / 地址';

  @override
  String get serviceAddAccess => '新增存取方式';

  @override
  String get serviceAdvancedRoute => '進階鏈路';

  @override
  String get serviceTopology => '服務拓撲';

  @override
  String get serviceTopologyHint =>
      '開啟拓撲圖可選取節點查看其鏈路，依裝置、車道或文字篩選，以及縮放、旋轉或匯出 PNG。';

  @override
  String get serviceOpenTopology => '開啟拓撲圖';

  @override
  String get serviceRotateTopology => '旋轉拓撲圖';

  @override
  String get serviceExportTopologyImage => '匯出 PNG';

  @override
  String get shareCopy => '複製';

  @override
  String get shareCopied => '圖片已複製到剪貼簿';

  @override
  String get shareSaveAs => '另存為';

  @override
  String get shareSaved => '圖片已儲存';

  @override
  String get shareFailed => '分享失敗';

  @override
  String get serviceAccessMethod => '存取方式';

  @override
  String get serviceRelayService => '中繼 / 代理服務';

  @override
  String get serviceRemoteDevice => '遠端裝置 / VPS';

  @override
  String get serviceRemoteHost => '遠端主機 / IP';

  @override
  String get serviceRemotePort => '遠端連接埠';

  @override
  String get serviceRemotePortRequired => '請輸入有效的遠端連接埠。';

  @override
  String get serviceDomains => '網域 / 公網目標';

  @override
  String get serviceDomainsHint => '連接埠映射可選。每行一個網域，或用逗號分隔。';

  @override
  String get serviceAccessTargetsHint => '每行輸入一個 URL 或地址。多個項目會保留在同一條存取鏈路中。';

  @override
  String get serviceAccessTargetRequired => '請輸入至少一個 URL 或地址。';

  @override
  String get routeHops => '鏈路節點';

  @override
  String get addRouteHop => '新增節點';

  @override
  String get editRouteHop => '編輯節點';

  @override
  String get routeHopType => '節點類型';

  @override
  String get routeMethod => '方式';

  @override
  String get routeHopService => '節點服務';

  @override
  String get routeManualHop => '手動節點';

  @override
  String get routeHopLabel => '節點標籤';

  @override
  String get routeScheme => '協定頭';

  @override
  String get routeHost => '主機名稱';

  @override
  String get activeServices => '活躍服務';

  @override
  String get serviceDevices => '裝置';

  @override
  String get publicRoutes => '公網鏈路';

  @override
  String get serviceWarnings => '警告';

  @override
  String get servicePortConflicts => '連接埠衝突';

  @override
  String get servicePortUsage => '連接埠占用';

  @override
  String get servicePotentialConflict => '可能衝突';

  @override
  String get serviceAnyAddress => '任意地址';

  @override
  String servicePortConflict(String device, int port) {
    return '$device: 連接埠 $port 可能被多個服務佔用';
  }

  @override
  String get serviceRoutePreview => '鏈路預覽';

  @override
  String get serviceMoveUp => '上移';

  @override
  String get serviceMoveDown => '下移';

  @override
  String serviceWarningMissingDevice(String name) {
    return '$name: 裝置缺失';
  }

  @override
  String serviceWarningInactiveDevice(String name) {
    return '$name: 裝置不在服役中';
  }

  @override
  String serviceWarningMissingNetwork(String name) {
    return '$name: 端點網路缺失';
  }

  @override
  String serviceWarningMissingSource(String name) {
    return '$name: 來源服務缺失';
  }

  @override
  String serviceWarningMissingSourceEndpoint(String name) {
    return '$name: 來源端點缺失';
  }

  @override
  String serviceWarningMissingHopService(String name) {
    return '$name: 鏈路節點服務缺失';
  }

  @override
  String serviceWarningMissingHopEndpoint(String name) {
    return '$name: 鏈路節點端點缺失';
  }

  @override
  String serviceWarningMissingHopDevice(String name) {
    return '$name: 鏈路節點裝置缺失';
  }

  @override
  String serviceWarningEmptyRoute(String name) {
    return '$name: 鏈路沒有節點';
  }

  @override
  String serviceWarningPublicRouteMissingUrl(String name) {
    return '$name: 公網鏈路沒有最終 URL';
  }

  @override
  String serviceWarningDuplicateFinalUrl(String name) {
    return '$name: 最終 URL 重複';
  }

  @override
  String serviceCount(int count) {
    return '$count 個服務';
  }

  @override
  String serviceRouteCount(int count) {
    return '$count 條鏈路';
  }

  @override
  String get serviceHopTypeOrigin => '來源站';

  @override
  String get serviceHopTypeReverseProxy => '反向代理';

  @override
  String get serviceHopTypeTunnel => '隧道';

  @override
  String get serviceHopTypePortForward => '連接埠轉送';

  @override
  String get serviceHopTypePublicEndpoint => '公網端點';

  @override
  String get serviceHopTypeInternalEndpoint => '內網端點';

  @override
  String get serviceHopTypeDns => 'DNS';

  @override
  String get serviceHopTypeManual => '手動';

  @override
  String get serviceMethodDirect => '直連';

  @override
  String get serviceMethodCustom => '自訂';

  @override
  String get serviceMethodRouterPortForward => '路由器連接埠轉送';

  @override
  String get serviceAccessLevelLan => '區域網路';

  @override
  String get serviceAccessLevelVpn => 'VPN';

  @override
  String get serviceAccessLevelPublic => '公網';

  @override
  String get serviceAccessLevelAuthenticated => '公網（需登入）';

  @override
  String get serviceAccessLevelCustom => '自訂';

  @override
  String get serviceLaneLocal => '區域網路 / Wi-Fi';

  @override
  String get serviceLaneVpn => 'VPN / Tailscale';

  @override
  String get serviceLanePublic => '公網 / VPS';

  @override
  String get serviceRoleLocalDevice => '本機裝置';

  @override
  String get serviceRoleRemoteDevice => '遠端 / VPS 裝置';

  @override
  String get serviceRoleLocalService => '本機服務';

  @override
  String get serviceRoleRemoteService => '遠端服務';

  @override
  String get serviceRoleLocalEndpoint => '本機端點';

  @override
  String get serviceRoleLanAccess => '區域網路 / Wi-Fi 存取';

  @override
  String get serviceRoleVpnAccess => 'VPN / Tailscale 存取';

  @override
  String get serviceRolePublicRelay => '公網中繼';

  @override
  String get serviceRoleRemotePublicEntry => '遠端公網入口';

  @override
  String get serviceRoleDomain => '網域 / URL';

  @override
  String get servicePatternDirect => '直連（區域網路 / VPN）';

  @override
  String get servicePatternDirectDesc => '在家中或透過 VPN 直接開啟服務本身的位址。';

  @override
  String get servicePatternReverseProxyDesc =>
      '由 Caddy、Nginx 或 Traefik 以網域對外提供。';

  @override
  String get servicePatternCloudflareTunnelDesc =>
      '透過 Cloudflare Tunnel 發布，無需開放連接埠。';

  @override
  String get servicePatternPangolinDesc => '透過 Pangolin 伺服器公開，通常部署在 VPS 上。';

  @override
  String get servicePatternFrpDesc => 'VPS 上的 FRP 伺服器把公網連接埠轉送過來。';

  @override
  String get servicePatternRouterPortForwardDesc => '家中的路由器把公網連接埠轉送過來。';

  @override
  String get servicePatternTailscaleFunnelDesc => '透過 Tailscale Funnel 分享到公網。';

  @override
  String get serviceAccessPathAdd => '新增存取路徑';

  @override
  String get serviceAccessPathEdit => '編輯存取路徑';

  @override
  String get serviceAccessStepSource => '服務與連接埠';

  @override
  String get serviceAccessStepPattern => '透過什麼方式存取？';

  @override
  String get serviceAccessStepDetails => '詳細設定';

  @override
  String get serviceAccessPickService => '選擇服務';

  @override
  String get serviceAccessSearchServices => '搜尋服務、裝置或連接埠';

  @override
  String get serviceAccessSuggested => '推薦';

  @override
  String get serviceAccessOtherServices => '其他服務';

  @override
  String get serviceAccessNoEndpointsHint => '尚未記錄連接埠——新增一個';

  @override
  String get serviceAccessCustomPattern => '自訂 / 多跳';

  @override
  String get serviceAccessCustomPatternDesc => '在進階編輯器中逐跳建立任意鏈路。';

  @override
  String get serviceAccessReachability => '可達範圍';

  @override
  String get serviceAccessViaProxy => '先經過反向代理';

  @override
  String get serviceAccessViaProxyHint => '例如先到同一台機器上的 Caddy，再進入隧道。';

  @override
  String get serviceAccessProxyService => '代理服務';

  @override
  String get serviceAccessCreateProxy => '新增代理服務…';

  @override
  String get serviceAccessFrpServer => 'FRP 伺服器';

  @override
  String get serviceAccessRelayOptional => '中繼服務（選填）';

  @override
  String get serviceAccessCreateRelay => '新增中繼服務…';

  @override
  String get serviceAccessIngress => '入口連接埠';

  @override
  String get serviceAccessIngressHint => 'FRP 用戶端連線的連接埠。';

  @override
  String get serviceAccessRouter => '路由器裝置（選填）';

  @override
  String get serviceAccessPublicHost => '公網主機 / DDNS（選填）';

  @override
  String get serviceAccessPublicPort => '公網連接埠';

  @override
  String serviceAccessUseSuggestion(String target) {
    return '使用 $target';
  }

  @override
  String get serviceAccessMissingSource => '請選擇要存取的服務。';

  @override
  String get serviceAccessMissingProxy => '請選擇反向代理服務。';

  @override
  String get serviceAccessMissingRelay => '請選擇中繼服務。';

  @override
  String get serviceAccessInvalidPort => '請輸入 1–65535 之間的公網連接埠。';

  @override
  String get serviceAccessSaveFirst => '請先填寫標示的欄位。';

  @override
  String get serviceAccessWarningNoIngress => '此 FRP 伺服器沒有可作為入口的端點。';

  @override
  String get serviceAccessWarningSameDevice => 'FRP 伺服器與該服務在同一台裝置上。';

  @override
  String get serviceAccessAdvancedEditor => '進階編輯器';

  @override
  String get serviceAccessGuidedEditor => '引導式編輯器';

  @override
  String get serviceAccessLaneField => '拓撲車道';

  @override
  String get serviceAccessLaneAuto => '自動（依方式推斷）';

  @override
  String get serviceTopologyFilters => '篩選';

  @override
  String get serviceTopologyFilterDevices => '裝置';

  @override
  String get serviceTopologyFilterAllDevices => '全部裝置';

  @override
  String get serviceTopologyFilterLanes => '車道';

  @override
  String get serviceTopologyFilterSearch => '搜尋服務、節點或網域';

  @override
  String get serviceTopologyFilterClear => '清除篩選';

  @override
  String get serviceTopologyNoMatch => '沒有符合篩選條件的內容。';

  @override
  String get serviceTopologyLegend => '圖例';

  @override
  String serviceTopologySelected(String name) {
    return '已選取：$name';
  }

  @override
  String get serviceTopologyClearSelection => '取消選取';

  @override
  String get serviceTopologyFit => '符合視窗';

  @override
  String get serviceTopologyReset => '重設';

  @override
  String get serviceTopologyGroupByDevice => '依裝置分組';

  @override
  String get serviceTopologyAddAccessFromHere => '從這裡新增存取路徑';

  @override
  String get serviceTopologyExposeThroughRelay => '透過此中繼公開服務';

  @override
  String get serviceTopologyAddServiceToTarget => '為此目標新增其他服務';

  @override
  String get serviceTopologyAddAccessOnDevice => '為此裝置上的服務新增存取路徑';

  @override
  String serviceTopologyRelayServiceSubtitle(String method) {
    return '$method 服務';
  }

  @override
  String get serviceTopologyRouteFocusHint => '點按一條鏈路只醒目提示它，再點一次恢復全部。';

  @override
  String get serviceTopologySelectNodeHint => '選取一個節點以查看其詳情和鏈路。';

  @override
  String get backupModuleServices => '服務';

  @override
  String get listColumns => '欄數';

  @override
  String get listColumnsAuto => '自動';

  @override
  String listColumnsCount(int count) {
    return '$count 欄';
  }

  @override
  String get settingsSelectItem => '從左側清單中選擇一項';

  @override
  String get aiSectionTitle => '裝置端 AI';

  @override
  String get aiUseOnDevice => '使用裝置端 AI';

  @override
  String get aiUseOnDeviceDesc =>
      '預設關閉。借助本裝置內建的模型，在財務總覽、服務和資料集頁面寫出簡短的總結與建議。任何內容都不會離開本裝置，結果也只儲存在本裝置上。';

  @override
  String get aiNotSupportedHere => '此平台不支援裝置端 AI。';

  @override
  String get aiStatusAvailable => '可以使用';

  @override
  String get aiStatusUnavailable => '本裝置不支援';

  @override
  String get aiStatusUnreachable => '無法存取裝置端模型';

  @override
  String get aiStatusUnknown => '裝置回報了本版本無法辨識的狀態';

  @override
  String get aiStatusDownloadable => '需要下載一次';

  @override
  String get aiStatusDownloading => '正在準備模型…';

  @override
  String get aiStatusNotEnabled => 'Apple Intelligence 已關閉';

  @override
  String get aiStatusUnsupportedApple =>
      '需要支援 Apple Intelligence 的 iOS 26 或 macOS 26';

  @override
  String get aiTurnOnAppleIntelligence =>
      '請在系統設定中開啟 Apple Intelligence，然後重新檢查。';

  @override
  String get aiCheckAgain => '重新檢查';

  @override
  String get aiDownload => '下載';

  @override
  String aiDownloadedBytes(String megabytes) {
    return '已下載 $megabytes MB';
  }

  @override
  String get aiDownloadNote => '模型由 Android 下載，不是本應用程式，而且只在你點「下載」時才開始。';

  @override
  String get aiPreferFast => '使用較快的模型';

  @override
  String get aiPreferFastBody => '回答來得更快，通常也更簡短。';

  @override
  String get aiModelStorageNote => '模型屬於 Android，與使用它的其他應用程式共用，因此無法在這裡刪除。';

  @override
  String get aiModelAppleNote => '模型屬於 Apple Intelligence，由系統管理。';

  @override
  String get aiTechnicalDetails => '技術詳情';

  @override
  String aiCoreVersion(String version) {
    return 'AICore $version';
  }

  @override
  String get aiCoreMissing => '本裝置未安裝 AICore。';

  @override
  String get aiGeneratedLabel => '在本裝置上生成——可能有誤';

  @override
  String get aiClearInsights => '清除已生成的洞察';

  @override
  String get aiClearInsightsBody => '它們只儲存在本裝置上，下次開啟頁面時會重新生成。';

  @override
  String get aiClearInsightsDone => '已清除生成的洞察';

  @override
  String get aiInsightTitle => 'AI 洞察';

  @override
  String get aiRegenerate => '重新生成';

  @override
  String get aiGenerating => '正在思考…';

  @override
  String aiGeneratedAt(String time) {
    return '生成於 $time';
  }

  @override
  String get aiInsightFailed => '模型這次沒能給出回答。';

  @override
  String get aiInsightSkipped => '模型拒絕對這些資料發表意見。';

  @override
  String get aiQuotaHint => '本裝置今天的模型使用次數已達上限，請明天再試。';

  @override
  String get aiForegroundHint => '模型運作時請讓應用程式保持在前景。';

  @override
  String get aiLanguageUnsupported => '裝置端模型無法使用這種語言寫作。';

  @override
  String get aiOpenSettings => '設定';

  @override
  String get aiFinanceCosts => '成本';

  @override
  String get aiFinanceRecurring => '週期費用';

  @override
  String get settingsUiStyle => '介面風格';

  @override
  String get settingsUiStyleDesc =>
      'Expressive 使用更圓潤的形狀、更粗的標題和懸浮導覽列。Material 3 為標準外觀，使用通欄導覽列。';

  @override
  String get settingsUiStyleMaterial3 => 'Material 3';

  @override
  String get settingsUiStyleExpressive => 'Expressive';

  @override
  String get settingsNavPlacement => '導覽列位置';

  @override
  String get settingsNavPlacementDesc =>
      '全部放在底部；寬螢幕（摺疊螢幕展開、平板、桌面）時放在側邊；或全部放在側邊（手機上不建議）。';

  @override
  String get settingsNavPlacementBottom => '全部底部';

  @override
  String get settingsNavPlacementSideOnWide => '寬螢幕側邊';

  @override
  String get settingsNavPlacementSide => '全部側邊';

  @override
  String get settingsRailSide => '側邊導覽列位置';

  @override
  String get settingsRailSideDesc => '側邊導覽列顯示在視窗的哪一側。';

  @override
  String get settingsRailSideLeft => '左側';

  @override
  String get settingsRailSideRight => '右側';

  @override
  String get backupModuleProfile => '個人資料';

  @override
  String get profileTitle => '個人資料';

  @override
  String get profileName => '名稱';

  @override
  String get profileNamePlaceholder => '設定你的名稱';

  @override
  String get profileEditHint => '名稱和頭像會在你的裝置間同步';

  @override
  String get profileChangeAvatar => '選擇頭像';

  @override
  String get profileRemoveAvatar => '移除';

  @override
  String get profileAvatarError => '無法使用此圖片';

  @override
  String get profileOpenSettings => '個人資料與設定';

  @override
  String get profileAdjustAvatar => '調整頭像';

  @override
  String get profileAvatarRotate => '旋轉';

  @override
  String get profileAvatarReset => '重設';

  @override
  String get profileAvatarEditorHint => '拖曳以移動，雙指縮放或捲動滑鼠滾輪以縮放。';

  @override
  String get topologyZoomIn => '放大';

  @override
  String get topologyZoomOut => '縮小';

  @override
  String get topologyGestureHint =>
      '點按以選取。拖曳以移動；雙指縮放或 Ctrl + 滾輪縮放；滾輪移動檢視（按住 Shift 橫向移動）。';

  @override
  String get dataSetGroupBy => '分組';

  @override
  String get dataSetGroupNone => '不分組';

  @override
  String get dataSetGroupByDevice => '依裝置';

  @override
  String get dataSetGroupByStorage => '依儲存';

  @override
  String get dataSetUnlinked => '未存放在任何儲存上';

  @override
  String dataSetCopies(int count) {
    return '$count 份副本';
  }

  @override
  String get dataSetSingleCopy => '僅一份副本';

  @override
  String dataSetAlsoOn(String places) {
    return '其他位置：$places';
  }

  @override
  String dataSetStorageFallback(int number) {
    return '儲存 $number';
  }

  @override
  String get dataSetStoragesHint => '勾選的每個儲存都保存一份完整的副本。';

  @override
  String get dataSetTopology => '資料集拓撲';

  @override
  String get dataSetTopologyEmpty => '還沒有資料集存放在任何儲存上。';

  @override
  String get dataSetTopologySelectHint => '選取裝置、儲存或資料集，查看副本所在的位置。';

  @override
  String get dataSetTopologyShowLinks => '顯示同步連線';

  @override
  String get dataSetTopologyShowEmpty => '顯示沒有資料集的裝置';

  @override
  String get dataSetTopologyNoDataSets => '沒有資料集';

  @override
  String get dataSetTopologyLegendDevice => '裝置';

  @override
  String get dataSetTopologyLegendStorage => '儲存';

  @override
  String get dataSetTopologyLegendDataSet => '資料集副本';

  @override
  String get dataSetTopologyLegendSync => '同一資料集的副本';

  @override
  String get dataSetTopologyCopiesTitle => '副本';

  @override
  String get aiGpuTitle => '本機模型使用 GPU';

  @override
  String get aiGpuDescription => '在支援的裝置上更快。如果 GPU 無法載入或執行模型，會自動改用 CPU，並記住這一點。';

  @override
  String get aiGpuUnavailable => '此裝置沒有經過驗證的 GPU 支援，本機模型在 CPU 上執行。';

  @override
  String get aiDiagnosticsCopy => '複製';

  @override
  String get aiDiagnosticsCopied => '已複製技術詳情';

  @override
  String get aiDiagnosticsNotIncluded => '此版本未包含';

  @override
  String get aiCustomModelAdd => '新增自訂模型';

  @override
  String get aiCustomModelRepository => 'Hugging Face 儲存庫';

  @override
  String get aiCustomModelRepositoryHint => 'owner/name 或 huggingface.co 連結';

  @override
  String get aiCustomModelList => '列出檔案';

  @override
  String get aiCustomModelNoFiles => '這個儲存庫沒有 GGUF 檔案。';

  @override
  String get aiCustomModelSplit => '分成多個檔案——不支援';

  @override
  String aiCustomModelListFailed(String reason) {
    return '無法列出這個儲存庫（$reason）';
  }

  @override
  String get aiCustomModelWarningTitle => '未經驗證的模型';

  @override
  String get aiCustomModelWarningBody =>
      '這個模型沒有在本應用程式中測試過。它可能無法載入、執行緩慢或記憶體不足，回答也可能品質差或出錯。';

  @override
  String aiCustomModelArchSupported(String architecture) {
    return '架構：$architecture——內建 llama.cpp 支援';
  }

  @override
  String aiCustomModelArchUnsupported(String architecture) {
    return '架構：$architecture——內建 llama.cpp 不支援，很可能無法載入';
  }

  @override
  String get aiCustomModelArchUnknown => '架構：未知——無法讀取檔案標頭';

  @override
  String aiCustomModelStorage(String size) {
    return '需要約 $size 儲存空間，執行時也需要差不多同樣多的可用記憶體';
  }

  @override
  String aiCustomModelLicense(String license) {
    return '授權：$license。遵守授權由你自行負責。';
  }

  @override
  String get aiCustomModelLicenseUnknown => '授權：未註明。請自行確認。';

  @override
  String get aiCustomModelAccept => '我了解這個模型不受支援';

  @override
  String get aiCustomModelBadge => '未驗證';

  @override
  String get aiCustomModelRemove => '從清單中移除';

  @override
  String get aiModelRename => '重新命名';

  @override
  String get aiModelAliasHint => '留空則使用自動產生的名稱';

  @override
  String get aiModelSave => '儲存';
}
