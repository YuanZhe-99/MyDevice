# 英语 → 简体中文翻译指南

本指南管理 `doc/zh-cn/` 如何产生并与 MyAnime、MyDay、MyDevice 和 MyApps-DATA 的 `doc/en-us/` 保持同步。第 1-4 节和第 6 节逐字节复制进每个仓库 `doc/en-us/translation-guide.md`；第 5 节术语表拆分为处处相同的共享核心加只列那个仓库使用术语的逐仓库小节（且一旦中文树存在，`doc/zh-cn/translation-guide.md` 持有同一指南的中文渲染）。写或更新任何中文文档页前先读此。

## 1. 范围与工作流

- `doc/en-us/` 是权威。`doc/zh-cn/` 是它的翻译，绝无独立来源。
- 英语内容先写，直接来自实际源码和 `AGENTS.md`。中文内容然后用本指南和第 5 节术语表从完成英语页产生。
- 未来任何函数、数据格式、同步规则或功能变更必须在同一提交更新英语页和中文页。绝不让两树漂移。
- 翻译中遇到的新术语进第 5 节。术语真正横切（同步、备份、存储、文档、Flutter 和 Dart 词汇）时放 **5.1 节**并复制到全部四个仓库。它命名只有某个应用有的东西时放那个仓库 **5.2 节**，别的仓库不管——MyDevice 无人能遇到的术语不属于 MyDevice 术语表。

## 2. 结构对等规则

`doc/zh-cn/<path>` 必须精确镜像 `doc/en-us/<path>`：

- 两树存在相同文件集合——不能一个语言有文件另一个缺。
- 相同标题层级和数量（`#`、`##`、`###`、……）。
- 相同数量和顺序的表格和表格行。
- 相同数量的围栏代码块，**内部代码相同**（代码是数据，非散文）。
- 相同内部链接和锚点，指向翻译等价物。

验证遍逐文件比较两树标题数、表格行数和代码围栏数；两者必须精确匹配。

## 3. 绝不翻译的内容

- 标识符：类/函数/变量/字段名、文件路径、目录名。
- CLI 命令及其标志/输出。
- 配置键（如 `storage_config.json` 键、`webdav_config.json` 键）。
- URL 和掩码占位符 `<local_gitea_address>`。
- 产品、框架和协议名：WebDAV、Riverpod、go_router、Flutter、Dart、Gitea、GitHub、MSIX、Inno Setup、AGP、Gradle、Jikan、AniList。
- 函数索引使用的 Tier A / Tier B 标签。
- 围栏代码块内任何东西，含作为示例代码一部分写的注释，除非注释是可执行行外解释示例的散文——那种情况翻译解释性注释文本但绝不译代码令牌本身。

## 4. 风格规则

- 用中性、陈述技术语气。不用正式代词您；只有不可避免第二人称时用你，否则偏好非人称措辞。
- 散文用全角中文标点（，。：；「」），但所有 Markdown 语法字符（`#`、`` ` ``、`|`、`-`、`*`、`[]()`）保持普通 ASCII 形态，使 Markdown 仍解析。
- 中文字符与相邻拉丁字母或数字间插入单个空格（如"支持 WebDAV 同步"、"保留 60 秒"）。
- 保持句子短；偏好把长英语句拆成两个中文句而非产生一个密集流水句。
- 数字、版本号、文件名和代码标识符保持与英语完全一致。

## 5. 术语表

第 5.1 节是共享核心，必须在四个仓库保持相同。第 5.2 节列出本仓库自己领域特有术语，逐仓库刻意不同。添加术语前决定它属于哪节——见第 1 节规则。

### 5.1 共享核心（四个仓库相同）

| English | 中文 | Notes |
|---|---|---|
| inner screen / outer screen | 内屏 / 外屏 | 折叠设备独立记录的屏幕角色 |
| integrated GPU / discrete GPU | 集成显卡 / 独立显卡 | 独立 GPU 条目，external GPU 使用「外接显卡」 |
| sync / synchronization | 同步 | |
| three-way merge | 三方合并 | base/local/remote 三方 |
| base snapshot | 基线快照 | the `.sync_base` copy used for merge comparison |
| conflict / conflict resolution | 冲突 / 冲突解决 | |
| auto-resolve | 自动解决 | |
| backup / restore | 备份 / 恢复 | |
| replica | 副本 | |
| incremental backup | 增量备份 | |
| recovery point | 恢复点 | |
| checkpoint | 检查点 | |
| snapshot | 快照 | |
| blob | blob | 不译；指内容寻址的二进制附件对象 |
| retention (policy) | 保留策略 | |
| WebDAV | WebDAV | 不译 |
| lock / lock file | 锁 / 锁文件 | |
| heartbeat | 心跳 | periodic lock-refresh signal |
| stale lock | 过期锁 | |
| interrupted upload | 中断的上传 | |
| provider | provider | Riverpod 术语，不译 |
| route / router | 路由 / 路由器 | |
| deep link | 深层链接 | |
| flavor (build flavor) | 构建风味 | Flutter build flavor 概念，不译作"口味"以外的怪异译法时保留英文首次标注 |
| barrel file | 桶文件（barrel file） | 首次出现附英文原词 |
| unknown-key preservation | 未知键保留 | 向前兼容的数据保留机制 |
| duplicate detection | 重复检测 | |
| declaration | 声明 | function/method/constructor/getter/setter 统称 |
| getter / setter | getter / setter | 不译 |
| widget | 组件（widget） | 首次出现附英文原词 |
| side effects | 副作用 | |
| remote (git) | 远程仓库 | |
| submodule | 子模块 | git submodule |
| facade | 门面（facade） | 设计模式术语，首次出现附英文原词 |
| atomic write | 原子写入 | tmp-then-rename pattern |
| storage hub | 存储中枢 | per-app central storage class |
| function index | 函数索引 | |
| algorithm documentation | 算法文档 | |
| usage / example documentation | 用法 / 示例文档 | |
| Tier A / Tier B | Tier A / Tier B | 文档覆盖分级标签，不译 |
| build method | build 方法 | Flutter widget 的 build() |
| l10n / localization | 本地化（l10n） | |
| ARB file | ARB 文件 | Application Resource Bundle |
| ZIP export / import | ZIP 导出 / 导入 | |
| path traversal | 路径穿越 | 安全术语，指目录遍历攻击 |
| allowlist | 允许列表 | |
| garbage collection (GC) | 垃圾回收（GC） | 指备份 blob 的引用计数回收 |
| debounce | 防抖 | |
| wake lock | 唤醒锁 | screen wake lock, `wakelock_plus` |
| adaptive layout | 自适应布局 | |
| window size class | 窗口尺寸类别 | Material 的 compact/medium/expanded 分级 |
| breakpoint | 断点 | 布局阈值 |
| viewport | 视口 | |
| logical pixel (dp) | 逻辑像素（dp） | 与密度无关的布局单位 |
| aspect ratio | 宽高比 | width / height |
| foldable | 折叠屏设备 | |
| cover screen | 外屏 | 折叠状态下的外部屏幕 |
| split layout | 分栏布局 | |
| pane | 窗格（pane） | 首次出现附英文原词 |
| two-pane | 双栏 | 左右两个窗格的布局 |
| navigation rail | 导航栏（NavigationRail） | Material 侧边导航；不译作「轨道」 |
| bottom navigation bar | 底部导航栏 | |
| content width | 内容宽度 | 扣除导航栏后页面内容实际获得的宽度 |
| column capacity | 列容量 | 给定最小列宽时一行能容纳的列数 |
| interface style | 界面风格 | 设置 › 通用里的选项，取值 Material 3 与 Expressive（默认）；Expressive 含悬浮导航栏。zh-TW 用「介面風格」，ja 用「インターフェーススタイル」 |
| Expressive | Expressive | 界面风格之一（默认）：在主题层面近似 Material 3 Expressive（更圆的形状、更粗的标题、悬浮导航栏）；所有语言都不翻译，与「Material 3」并列 |
| floating navigation bar | 悬浮导航栏 | 窄窗口底栏的悬浮样式：紧凑的胶囊、宽度随内容，选中项显示图标和文字、其余项只显示图标，页面内容可显示在其后方；属于 Expressive 界面风格，Material 3 使用经典通栏。zh-TW 用「懸浮導覽列」，ja 用「フローティングナビゲーションバー」 |
| profile | 个人资料 | 名称加头像，保存在 `profile.json` 并同步；设置页顶部条目与编辑对话框都叫「个人资料」。zh-TW 用「個人資料」，ja 用「プロフィール」 |
| avatar | 头像 | 个人资料里的图片，裁剪为 512 px 的正方形 JPEG，显示在圆形内。zh-TW 用「頭像」，ja 用「アバター」 |
| display name | 名称 | 个人资料里的名字，界面标签写作「名称」，勿写成「昵称」或「用户名」。zh-TW 用「名稱」，ja 用「名前」 |
| dynamic color | 动态取色 | 仅 Android 12 及以上：界面颜色取自壁纸（Material You）；其他平台使用种子色 |
| seed color | 种子色 | `AppTheme.seedColor`，生成整套 Material 3 配色的品牌色；每个 App 各不相同 |

| privacy notice | 隐私提醒 | Notice before enabling data transfer / 启用数据传输前的提醒 |
| acknowledgement | 确认记录 | Device-local consent / 设备本地确认 |
| secure endpoint | 安全端点 | HTTPS or permitted private destination / HTTPS 或允许的私有目标 |
| trusted host | 受信任主机 | Explicit user override / 用户明确放行 |
| sync paused | 同步已暂停 | Waiting for acknowledgement / 等待确认 |
| tombstone | 墓碑 | Explicit deletion record / 明确删除记录 |
| secret namespace | 密钥命名空间 | Owned id prefix / 所属 ID 前缀 |

### 5.2 MyDevice 特有术语

不复制到其他仓库——其他应用无这些。

| 英语 | 中文 | 备注 |
|---|---|---|
| tray (system tray) | 系统托盘 | |
| local API server | 本地 API 服务器 | |
| trend chart | 趋势图 | |
| metric | 指标 | a selectable series on a trend chart |
| access path | 访问路径 | 一个 `ServiceRoute`：从源端点经有序跳到达其目标 |
| access pattern | 访问模式 | 引导流程中的具名方案：直连、反向代理、Cloudflare Tunnel、Pangolin、FRP、路由器端口转发、Tailscale Funnel |
| reachability | 可达范围 | 局域网 / VPN / 公网 / 公网（需登录）；保存为访问级别加车道 |
| access lane | 访问车道 | 拓扑对路由的局域网 / VPN / 公网分类 |
| lane override | 车道覆盖 | 路由的 `extraJson['accessLane']` |
| ingress endpoint | 入口端点 | 源所连接的 FRP 服务端端点；原文写 ingress port 时译作「入口端口」 |
| public entry | 公网入口 | 端口映射的公网主机和端口 |
| relay / proxy service | 中继 / 代理服务 | 跳所经过的服务 |
| guided editor / advanced editor | 引导式编辑器 / 高级编辑器 | 两种路由编辑器 |
| device container | 设备分组框 | 拓扑中把一台设备的服务和端口框在一起的分组框 |
| route highlight | 路由高亮 | 拓扑对所选节点相关路由的强调显示 |
| container header | 分组框标题 | 设备分组框左上角的设备标签 |
| crossing sweep | 交叉消减扫描 | 调整各层顺序以减少连线交叉的布局步骤 |
| domain sink | 终点域名 | 没有出边的域名节点，对齐到最后一层 |
| alignment (topology) | 对齐 | 让相连节点跨层对齐的布局步骤；端口芯片与其服务齐平 |
| gap (between columns) | 列间通道 | 两个等级列之间、边在其中拐弯的空间；加宽它 = 加宽通道 |
| track | 轨道 | 通道中一条边的竖段所占的一个 x 位置 |
| nudging | 错开 | 把共用一条通道的竖段分到各自的平行轨道上 |
| rounded bend | 圆角拐弯 | 画成四分之一圆的边拐角 |
| network assignment | 网络分配 | 一个 `NetworkDevice`：设备在某个网络中的成员关系；旧页面曾用「网络赋值」 |
| proxy-like service | 类代理服务 | 引导流程作为反向代理候选提供的服务 |
| overlay network | 叠加网络 | 叠加在其他网络之上的 VPN 网络（Tailscale、ZeroTier、EasyTier、WireGuard） |
| hand over | 移交 | 引导式编辑器把它无法表示的路由交给高级编辑器 |
| stray config | 游离配置 | 旧构建留在自定义存储文件夹中的 `storage_config.json`；"adopt" 它 = 收编 |
| unmoved entry | 未移动条目 | 更改存储位置时留在旧文件夹中的文件 |
| device thumbnail | 设备缩略图 | 模板自带的设备本身照片（`image`），显示在头像中 |
| circle-safe | 圆内安全 | 所有可见像素都位于头像的内切圆内 |
| on-device AI | 端侧 AI | 由设备自身模型运行的可选洞察卡片；不要译作本地 AI 或设备端 AI（繁体界面用 裝置端 AI） |
| insight card | 洞察卡片 | 财务总览、服务总览和资料集列表上的 AI 卡片 |
| fingerprint | 指纹 | 决定缓存的洞察是否仍然最新的 SHA-256 |
| slot | 槽位 | 卡片向模型索要的一个带编号的回答 |
| quoted term | 引用词 | 在文字系统检查前移除、因此可以保持拉丁字母的词语 |
| fallback facts | 回退事实 | 模型拒绝第一组事实时发送的更朴素的第二次尝试 |
| regenerate | 重新生成 | 卡片的刷新操作 |
| copy (of a data set) | 副本 | 数据集在一个存储槽上的一份完整、对等的副本；此义下绝不译作 备份 |
| copy count | 副本数 | 保存某数据集的存储槽数量 |
| data set topology | 资料集拓扑 | 全屏的设备 → 存储 → 数据集视图（中文 UI 中 data set 译作 资料集） |
| sync line | 同步连线 | 拓扑中连接同一数据集两份副本的连线 |
| RAID array | RAID 阵列 | 一个 `StorageArray`：同一设备的若干硬盘按某个 RAID 级别组合；其上的数据算一份副本 |
| member drive | 成员硬盘 | 属于某个 RAID 阵列的存储槽 |
| place (of a copy) | 位置 | 副本可以存放的存储槽或 RAID 阵列（`StoragePlace`） |
| drive status | 硬盘状态 | 正常 / 故障 / 离线（working / failed / offline） |
| degraded | 降级 | 有故障成员但仍在容错范围内的阵列 |
| data lost (array) | 已失效 | 失去的硬盘数超过其级别容错能力的阵列 |
| usable copy | 可用副本 | 所在位置未故障、未离线、未失效的副本；"unavailable" = 不可用 |
| fault tolerance | 容错能力 | 某个 RAID 级别允许失去的成员硬盘数量 |
| weak linking | 弱链接 | 链接 FoundationModels 的方式，使应用在没有该框架的系统上仍能启动 |
| hand-picked thumbnail | 手选缩略图 | 用户为设备选定的内置缩略图（`templateImage`） |
| thumbnail candidate | 候选缩略图 | 排序后的选择网格中的一项 |
| image editor | 图片编辑器 | 对用户自己的照片进行裁切、去背景和适配的界面 |
| remove background | 去背景 | 清除与图片边缘相连的纯色背景 |
| size in circle | 圆内占比 | 修剪后的设备占头像圆的比例 |
| crop | 裁切 | 保留源图中的一个区域 |
| source registry | 来源注册表 | 设备搜索来源的有序列表，每项都有开关 |
| fallback source | 后备来源 | 仅当其他来源都找不到时才查询的来源（维基百科） |
| tech specs page | 技术规格页 | Apple 支持网站上每个产品的规格页面 |
| user agent | 用户代理 | 搜索请求发送的 `User-Agent` 请求头 |
| infobox | 信息框 | 维基百科条目顶部的摘要表格 |

## 6. 复核清单（提交中文页前运行）

- [ ] 文件存在于 `doc/zh-cn/` 下与其英语对应物相同相对路径。
- [ ] 标题数匹配（`grep -c '^#'`）。
- [ ] 代码围栏数匹配（`grep -c '^```'`），代码内容与英语逐字节相同。
- [ ] 表格行数匹配。
- [ ] 每个使用术语与第 5 节精确匹配；任何新横切术语已添加到全部四个仓库 5.1 节，任何应用特有术语只添加到本仓库 5.2 节。
- [ ] 无真实 Gitea 主机出现；主机处用 `<local_gitea_address>`。
- [ ] 内部链接解析到中文树等价物，不回到 `doc/en-us/`。
