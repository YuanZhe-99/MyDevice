# English → Simplified Chinese Translation Guide

This guide governs how `doc/zh-cn/` is produced and kept in sync with `doc/en-us/` across
MyAnime, MyDay, MyDevice, and MyApps-DATA. Sections 1-4 and 6 are copied byte-identically into
every repo's `doc/en-us/translation-guide.md`; Section 5's glossary is split into a shared core
that is identical everywhere plus a per-repo section for terms only that repo uses (and, once the
Chinese tree exists, `doc/zh-cn/translation-guide.md` holds the Chinese rendering of this same
guide). Read this before writing or updating any Chinese documentation page.

## 1. Scope and workflow

- `doc/en-us/` is authoritative. `doc/zh-cn/` is a translation of it, never an independent source.
- English content is authored first, directly from the actual source code and `AGENTS.md`.
  Chinese content is then produced from the finished English page using this guide and the
  glossary in Section 5.
- Any future change to a function, data format, sync rule, or feature must update the English
  page and the Chinese page in the same commit. Do not let the two trees drift.
- New terminology encountered while translating goes into Section 5. Put it in **Section 5.1** and
  copy it to all four repos only if the term is genuinely cross-cutting (sync, backup, storage,
  documentation, Flutter and Dart vocabulary). If it names something only one app has, put it in
  that repo's **Section 5.2** and leave the other repos alone — a term nobody in MyDevice can
  encounter does not belong in MyDevice's glossary.

## 2. Structural parity rules

`doc/zh-cn/<path>` must mirror `doc/en-us/<path>` exactly:

- The same set of files exists in both trees — no file present in one language and missing in
  the other.
- The same heading hierarchy and count (`#`, `##`, `###`, ...).
- The same number of tables and table rows, in the same order.
- The same number of fenced code blocks, with **identical code inside** (code is data, not prose).
- The same internal links and anchors, pointing at the translated equivalents.

A verification pass compares heading counts, table-row counts, and code-fence counts between the
two trees file-by-file; both must match exactly.

## 3. What is never translated

- Identifiers: class/function/variable/field names, file paths, directory names.
- CLI commands and their flags/output.
- Configuration keys (e.g. `storage_config.json` keys, `webdav_config.json` keys).
- URLs and the masked placeholder `<local_gitea_address>`.
- Product, framework, and protocol names: WebDAV, Riverpod, go_router, Flutter, Dart, Gitea,
  GitHub, MSIX, Inno Setup, AGP, Gradle, Jikan, AniList.
- The Tier A / Tier B labels used in the function index.
- Anything inside a fenced code block, including comments written as part of example code,
  unless the comment is prose explaining the example outside the executable line — in which case
  translate the explanatory comment text but never the code tokens themselves.

## 4. Style rules

- Use a neutral, declarative technical tone. Do not use the formal pronoun 您; use 你 only if a
  second-person address is unavoidable, otherwise prefer impersonal phrasing.
- Use full-width Chinese punctuation in prose (，。：；「」) but keep all Markdown syntax
  characters (`#`, `` ` ``, `|`, `-`, `*`, `[]()`) in their normal ASCII form so Markdown still
  parses.
- Insert a single space between CJK characters and adjacent Latin letters or digits
  (e.g. "支持 WebDAV 同步", "保留 60 秒").
- Keep sentences short; prefer splitting a long English sentence into two Chinese sentences over
  producing one dense run-on sentence.
- Numbers, version numbers, file names, and code identifiers stay exactly as written in English.

## 5. Terminology glossary

Section 5.1 is the shared core and must stay identical in all four repos. Section 5.2 lists terms
specific to this repo's own domain and deliberately differs per repo. Before adding a term, decide
which one it belongs in — see the rule in Section 1.

### 5.1 Shared core (identical in all four repos)

| English | 中文 | Notes |
|---|---|---|
| inner screen / outer screen | 内屏 / 外屏 | roles of a foldable's independently recorded displays |
| integrated GPU / discrete GPU | 集成显卡 / 独立显卡 | independent GPU entries; external GPU uses 外接显卡 |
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

### 5.2 MyDevice-specific terms

Not copied to the other repos — no other app has these.

| English | 中文 | Notes |
|---|---|---|
| tray (system tray) | 系统托盘 | |
| local API server | 本地 API 服务器 | |
| trend chart | 趋势图 | |
| metric | 指标 | a selectable series on a trend chart |
| access path | 访问路径 | one `ServiceRoute`: a source endpoint through ordered hops to its targets |
| access pattern | 访问模式 | a named setup in the guided flow: direct, reverse proxy, Cloudflare Tunnel, Pangolin, FRP, router port forward, Tailscale Funnel |
| reachability | 可达范围 | LAN / VPN / public / public with login; saved as the access level plus the lane |
| access lane | 访问车道 | the topology's LAN / VPN / public classification of a route |
| lane override | 车道覆盖 | the route's `extraJson['accessLane']` |
| ingress endpoint | 入口端点 | the FRP server endpoint the source connects to; "入口端口" where the text says ingress port |
| public entry | 公网入口 | the public host and port of a port mapping |
| relay / proxy service | 中继 / 代理服务 | a service a hop passes through |
| guided editor / advanced editor | 引导式编辑器 / 高级编辑器 | the two route editors |
| device container | 设备分组框 | the topology frame grouping a device's services and ports |
| route highlight | 路由高亮 | the topology's emphasis of a selected node's routes |
| container header | 分组框标题 | the device's tab on the top-left of its device container |
| crossing sweep | 交叉消减扫描 | the layout pass that reorders ranks to remove edge crossings |
| domain sink | 终点域名 | a domain node with no outgoing edges, aligned to the last rank |
| alignment (topology) | 对齐 | the layout pass that lines connected nodes up across ranks; a port chip level with its service |
| gap (between columns) | 列间通道 | the space between two rank columns where edges turn; widening it = 加宽通道 |
| track | 轨道 | one x position in a gap that one edge's vertical run takes |
| nudging | 错开 | spreading vertical runs that share a gap onto their own parallel tracks |
| rounded bend | 圆角拐弯 | an edge's corner drawn as a quarter circle |
| network assignment | 网络分配 | one `NetworkDevice`: a device's membership in a network; older pages used 网络赋值 |
| proxy-like service | 类代理服务 | a service the guided flow offers as a reverse-proxy candidate |
| overlay network | 叠加网络 | a VPN network layered over other networks (Tailscale, ZeroTier, EasyTier, WireGuard) |
| hand over | 移交 | the guided editor passing a route it cannot represent to the advanced editor |
| stray config | 游离配置 | a `storage_config.json` an older build left in the custom storage folder; "adopt" it = 收编 |
| unmoved entry | 未移动条目 | a file a storage-location change left in the old folder |
| device thumbnail | 设备缩略图 | a template's bundled `image` photo of the device itself, shown in avatars |
| circle-safe | 圆内安全 | every visible pixel lies inside the avatar's inscribed circle |
| on-device AI | 端侧 AI | the optional insight cards run by the device's own model; never 本地 AI or 设备端 AI (zh-TW UI uses 裝置端 AI) |
| insight card | 洞察卡片 | the AI card on the Financial Overview, Services Overview and Data Sets list |
| fingerprint | 指纹 | the SHA-256 that decides whether a cached insight is still current |
| slot | 槽位 | one numbered answer a card asks the model for |
| quoted term | 引用词 | a word removed before the script check so it may stay in Latin letters |
| fallback facts | 回退事实 | the plainer second try sent when the model declines the first facts |
| regenerate | 重新生成 | the card's refresh action |
| copy (of a data set) | 副本 | one full, equal copy of a data set on one storage slot; never 备份 in this sense |
| copy count | 副本数 | how many storage slots hold a data set |
| data set topology | 资料集拓扑 | the full-screen device → storage → data set view (zh UI uses 资料集 for data set) |
| sync line | 同步连线 | the topology line joining two copies of the same data set |
| RAID array | RAID 阵列 | a `StorageArray`: drives of one device pooled at a RAID level; data on it is one copy |
| member drive | 成员硬盘 | a storage slot that belongs to a RAID array |
| place (of a copy) | 位置 | a storage slot or a RAID array a copy can live on (`StoragePlace`) |
| drive status | 硬盘状态 | working / failed / offline: 正常 / 故障 / 离线 |
| degraded | 降级 | an array with failed members it still tolerates |
| data lost (array) | 已失效 | an array that lost more drives than its level tolerates |
| usable copy | 可用副本 | a copy whose place is not failed, offline or lost; "unavailable" = 不可用 |
| fault tolerance | 容错能力 | how many member drives a RAID level may lose |
| weak linking | 弱链接 | linking FoundationModels so the app still launches where it does not exist |
| hand-picked thumbnail | 手选缩略图 | a bundled thumbnail the user chose for a device (`templateImage`) |
| thumbnail candidate | 候选缩略图 | an entry of the ranked chooser grid |
| image editor | 图片编辑器 | the crop / remove-background / fit screen for a user's own photo |
| remove background | 去背景 | clearing a plain background connected to the image edges |
| size in circle | 圆内占比 | how much of the avatar circle the trimmed device fills |
| crop | 裁切 | keeping one region of the source image |
| source registry | 来源注册表 | the ordered list of device-search sources, each with an on/off switch |
| fallback source | 后备来源 | a source queried only when every other source found nothing (Wikipedia) |
| tech specs page | 技术规格页 | Apple Support's per-product specification page |
| user agent | 用户代理 | the `User-Agent` header a search request sends |
| infobox | 信息框 | the summary table at the top of a Wikipedia article |

## 6. Review checklist (run before committing a Chinese page)

- [ ] File exists at the same relative path under `doc/zh-cn/` as its English counterpart.
- [ ] Heading count matches (`grep -c '^#'`).
- [ ] Code-fence count matches (`grep -c '^```'`), and code contents are byte-identical to English.
- [ ] Table row counts match.
- [ ] Every glossary term used matches Section 5 exactly; any new cross-cutting term was added to
      Section 5.1 in all four repos, and any app-specific term was added only to this repo's
      Section 5.2.
- [ ] No real Gitea host appears; `<local_gitea_address>` is used wherever the host would be.
- [ ] Internal links resolve to the Chinese-tree equivalents, not back to `doc/en-us/`.
