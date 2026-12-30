# WebDAV 同步

## 启用 WebDAV v2

1. 先在数据最完整的设备上创建一份本地备份。旧设备暂停编辑和自动同步。使用本地文件系统，桌面端如需自定义存储位置，请在切换前设置。
2. 在**设置 → WebDAV 同步**中保存服务器、账号及原有目录。选择**设置新版同步 → 检查服务器**并确认隐私提醒。应用会在 `/MyDevice/v2/` 中用临时文件检查并发创建和条件替换。自定义路径会直接附加 `v2/`，请勿手工再加一层。
3. 尚无新版资料库时，选择**使用本机数据，跳过旧版云端**，或者选择**预览旧版云端数据**。前者不读取旧模块、图片或锁。后者只读导入，旧版正在同步或文件在读取中变化时会中止。核对模块和差异，选择**确认切换至新版同步**。
4. 其他设备使用同一账号和目录重复检查。发现已有资料库时，只能加入。云端版本默认入选，可逐项选择需要带入的本机修改。原本机文件保留。若有另一设备先登记或预览期间云端发生变化，请重新检查。
5. 确认云端版本和待同步数量后，按需点击**立即同步**或开启**自动同步**。切换后自动同步默认关闭。旧版客户端不会收到新版修改。请在所有设备完成切换后再继续编辑。

预览失败时，可在来源页重试或改选本机数据。若预览后本机数据改变，请刷新预览并重新确认。若其他操作仍在运行，留在审阅页等待即可。旧版冲突或上传结果未确认时，回到原账号和目录执行「立即同步」。如果上传或切换本机存储时中断，保留目录并重新检查登记状态，已有资料库须通过加入流程核对。

使用 Nextcloud 时，请从“文件”设置复制 WebDAV 地址，保留原账号和目录。检查会处理临时文件锁，并补建配置路径中缺少的父目录。替换文件前，应用会为 Nextcloud 更新 ETag 留出一秒，空闲检查仍只发一次请求。若持续提示 HTTP 423，请等其他上传结束后重试**检查服务器**。出现 HTTP 401 或 403 时请核对应用密码和目录权限。请保留 `v2/` 目录，反馈时只需提供失败步骤、请求方法和状态码。

## 同步与恢复

`deviceWorkspace` 将注册模块保存到 `.replica-v2/active/replica.sqlite`。一次提交同时更新业务记录、修订历史和待发状态。后台与手动同步都检查 `CURRENT.json`，只传输缺少的包和图片。服务器回执丢失时，重启后先核对批次。尚未解决的冲突在**审阅差异**中逐项选择，处理完成前不发布本机变更。记录包在压缩前后各限 64 MiB。请为本地历史与云端对象预留空间。

启用后保留原有目录和账号绑定。支持更新同一账号的密码。断开连接保留本机数据库，重新连接需使用原目标。不能用旧版文件搬移工具移动运行中的数据库。恢复备份后复核数据，在 WebDAV 页面选择**允许恢复后同步**，再按需同步。旧版强制上传和下载在 v2 下停用。校验失败时保留当前数据，不要删除 `ROOT.json`，也不要将活动数据库放入云盘共享目录。

## 旧版文件协议

P3 公共资料实现与适配见 [shared-ui.md](shared-ui.md)，格式和模块顺序保持不变。

## 硬件与网络分配新增字段（1.9.0）

GPU/屏幕未知字段按稳定 ID 合并。网络分配新增字段使用现有复合键内容合并，包括
双方修改时保留本地的规则。远端布局、锁及冲突策略保持不变。

MyDevice 的 WebDAV 同步是**逐记录三方合并，非整文件替换**。引擎住在 `lib/shared/services/webdav_service.dart`（`WebDAVService`）和 `lib/shared/services/sync_merge.dart`（合并算法——见 [三方合并](algorithms/three-way-merge.md)）。本页描述流程、重试/心跳策略、图像同步，以及本应用流程与姊妹 MyAnime 应用不同的一个地方。完整示例见 [同步演练](examples/sync-walkthrough.md)。

## 9 步流程 <a id="the-9-step-flow"></a>

1. **任何数据下载前获取远程 `.lock`**，用稳定本地客户端 id、一个上传令牌、UTC 时间戳和 60 秒 TTL（`webdav_service.dart` 的 `_lockTtlSeconds = 60`）。其他客户端持有的活动锁阻塞上传；过期锁当作失败上传且可替换。本地 `.sync_base/upload_lock.json` 文件让*下次*应用启动检测中断上传并在再次上传前重新下载/重新合并。
2. **用判别结果下载远程 JSON。** 只有 HTTP 404 算"远程缺失"。**任何其他失败（认证/服务器/网络）记录逐文件错误并跳过该文件**——该文件本地数据绝不在不可读远程文件上上传。这是 MyDevice 流程刻意不同于 MyAnime 的唯一一点：MyAnime 非 404 下载失败时中止*整个*同步，而 MyDevice 为该单文件记录失败并独立继续同步其他数据文件（设备/网络/数据集/服务）。
3. **加载本地 JSON 和 `.sync_base/` 基础快照**（每个文件上次成功同步版本）。
4. **可用处按 `modifiedAt` 逐记录合并**（见 [三方合并](algorithms/three-way-merge.md)）。两侧*序列化内容*相同的记录即使两侧 `modifiedAt` 都动也无冲突合并（如更早失败上传留下过期基础后）。
5. **只有一侧相对基础变化时自动解决。**
6. **相同记录自上次同步起两侧都变时检测真实冲突。**
7. **无记录冲突时**在 `.lock` 仍有效时强制上传完整合并 JSON。数据 JSON `PUT` **不**用数据文件 `If-Match` / `If-None-Match` 前置条件——`.lock` 是数据写入唯一并发守卫。
8. **有记录冲突时**返回给用户而非自动解决。用户解决后 `finalizePendingSync` 重新获取 `.lock` 并强制上传每个完整解决 JSON。
9. **上传成功后保存新基础快照**，然后清除匹配远程/本地上传锁。

## 手动 vs 自动同步 <a id="manual-vs-auto-sync"></a>

- **手动同步**（从 WebDAV 设置页）用 `autoResolve: false` 并显示冲突对话框。
- **自动同步**也保持 `autoResolve` 禁用——绝不静默应用最后写入者胜出。而是把失败和真实双向冲突记录为设置/WebDAV 中可见状态；用户必须打开 WebDAV 页手动解决冲突。
- **关闭任何冲突对话框**（如系统返回手势）中止整个解决：不上传任何东西、冲突在可见同步状态保持挂起、无记录被静默解决为本地版本。
- `finalizePendingSync` 重新获取 `.lock` 并无数据文件前置条件地强制上传解决完整 JSON；任何文件远程读取或上传失败时返回 `false`，失败文件基础快照保持不动（因此下次同步重试）。

## 唤醒锁 <a id="wake-lock"></a>

WebDAV 页前台同步操作——手动同步、冲突终定上传、强制上传、强制下载——经 `lib/shared/services/sync_wake_lock.dart`（`wakelock_plus`）持有屏幕唤醒锁：

- 引用计数；只在无其他功能已持有时启用。
- 只在强制操作确认*后*获取（不在确认前 UI 期间持有）。
- 完成、失败、取消或异常时在 `finally` 释放。
- 绝不被后台自动同步使用（只有前台、用户发起操作持有）。

## 重试策略

瞬时网络失败——套接字/超时/客户端错误和 HTTP 5xx——最多**重试 2 次额外尝试，带 1s 然后 2s 退避**，由 `webdav_service.dart` 内部 `_withRetry<T>` 辅助实现（源码确认：`retries = 2` 默认、`Duration(seconds: attemptIndex)` 退避，即第一次重试前 1s、第二次前 2s）。这应用于数据 GET/PUT、字节（图像）GET/PUT 和 PROPFIND 列表。两件事绝不重试：

- **`.lock` 写**——绝不重试，使重试的仅创建 PUT 不误报锁争用。
- **HTTP 4xx 响应**——绝不重试（只有 `statusCode >= 500` 经传给 `_withRetry` 的 `shouldRetry` 谓词触发重试）。

## 心跳

数据或图像 `PUT` 在途时，持有 `.lock` 每 **20 秒**心跳刷新（`_lockHeartbeatInterval = Duration(seconds: 20)`，经 `webdav_service.dart` 的 `_withLockHeartbeat`）——确认远低于 60 秒锁 TTL，使比 TTL 慢的传输绝不让其他客户端把锁当作过期并并发上传。心跳失败被吞掉且绝不中止在途传输。

## 同步进度

`WebDAVService.progress` 是 `ValueNotifier<SyncProgress>`（`lib/shared/services/sync_progress.dart`），发布带逐文件和逐图像计数的连接/下载/合并/上传阶段。服务只发原始阶段和文件名；WebDAV 页把阶段映射为本地化文本并渲染 `LinearProgressIndicator`。

## 图像同步 <a id="image-sync"></a>

图像**增量和仅引用**同步：同步引擎计算本地和远程 `Device` 记录引用的 `imagePath` 基名并集，只传输那些文件。孤儿图像（无设备再引用）不重复上传或下载——这包括在图片编辑器（1.6.1）中编辑过的照片的原图，因为编辑结果保存为新文件而非覆盖原文件。远程图像目录列表任何 PROPFIND 失败时返回 `null`；`_syncImages` 然后带可见警告跳过图像阶段，而非把未知远程状态当作空——这先前导致瞬时 PROPFIND 失败后每个引用图像被重新上传。下载图像设本地数据变更标志，使即使数据 JSON 本身未变 UI 页也重载。自 1.7.0 起，并集还包含个人资料头像的基名，由个人资料模块通过其 `referencedImages` 钩子报告（见[个人资料文件](#the-profile-file)）。

## 逐文件数据合并规则

| 文件 | 合并策略 |
| --- | --- |
| `device_data.json` | `Device` 记录按 `id` 和 `modifiedAt` 合并 |
| `network_data.json` | `Network` 记录按 `id`/`modifiedAt`；`NetworkDevice` 赋值按复合键和内容比较 |
| `dataset_data.json` | `DataSet` 记录按 `id` 和 `modifiedAt` |
| `service_data.json` | `ServiceNode` 和 `ServiceRoute` 记录按 `id` 和 `modifiedAt`；端点和路由跳跟随其父记录 |
| `profile.json` | 按字段后写者胜（名称看 `displayNameUpdatedAt`，头像看 `avatarUpdatedAt`）；从不冲突（自 1.7.0 起） |

每个数据文件合并有**逐文件错误处理**——一个格式错误文件不阻塞其他文件同步。网络 IO 后重新读取本地文件检测*同步期间*发生的并发用户编辑。`_atomicWrite()` 用 tmp-然后-重命名避免损坏本地文件。`_syncing` 防止并发同步运行。

`ai_insights.json`（端侧 AI 洞察缓存，v1.6.0）刻意不是已登记的模块，因此从不上传、下载或合并。见[端侧 AI](on-device-ai.md)。

## NetworkDevice 复合键合并 <a id="networkdevice-composite-key-merge"></a>

`NetworkDevice` 无 `id` 无 `modifiedAt`（见 [数据格式](data-formats.md#network--networkdevice-libfeaturesnetworkmodelsnetworkdart)），因此其合并（`sync_merge.dart` 的 `mergeAssignments`）用复合键 `(networkId, deviceId)` 并对照基础快照比较*序列化 JSON 内容*检测哪侧（些）变了，因为无可比较时间戳。精确算法见 [三方合并 — mergeAssignments 复合键内容比较合并](algorithms/three-way-merge.md#mergeassignments-composite-key-content-comparison-merge)，完整示例见 [同步演练 — NetworkDevice 赋值示例](examples/sync-walkthrough.md#networkdevice-assignment-example)。

因为 `NetworkDevice` 无可显示冲突时间戳，**冲突对话框为 `NetworkDevice` 赋值回退显示记录 ID** 而非两侧裸 `modifiedAt`（每个其他记录类型显示的）。

## 个人资料文件

自 1.7.0 起，注册表包含第五个模块 `profile.json`——用户的名称和头像（schema 见 [`data-formats.md`](data-formats.md#profilejson)，功能见 [`features/profile.md`](features/profile.md)）。
它在另外四个模块之后走同一套引擎步骤，处在同一个 `.lock` 之下，并有自己的 `.sync_base/profile.json`。

- **合并从不产生冲突，也不需要基线。**每个字段按各自的时间戳独立地后写者胜：名称看 `displayNameUpdatedAt`，头像看 `avatarUpdatedAt`。远程时间戳严格更晚才胜出，相同时保留本地，从未设置该字段的一侧总是输给设置过的一侧。因此一台设备改了名称、另一台设备改了头像，两者都会保留。未知键取并集，本地优先，并保留较高的 `version`。
- **移除是显式的。**清除头像会写入带新时间戳的 `"avatar": null`（清除名称则写入 `"displayName": null`），因此移除与其他编辑一样赢得合并，而不会被误认为从未设置的字段。
- **头像文件名唯一。**头像是 `images/` 中的普通文件，经由添加式图像阶段传输（该模块的 `referencedImages` 返回它的基名）。图像同步从不覆盖另一侧已存在的文件，也从不删除，因此每个新头像都使用全新的 `images/avatar_<uuid>.jpg` 名称；复用同一个名称会让其他设备一直显示旧图。被替换的头像只在做出更改的那台设备上删除：**旧头像会留在 WebDAV 服务器和其他设备上**（已知限制）。
- **旧版本忽略它。**引擎只请求它已注册的文件名，也从不列出远程根目录，因此 1.7.0 之前的构建从不获取 `profile.json`；头像文件无害地躺在 `images/` 中。
- **开销。**每次同步多一次 `GET profile.json`（从未设置个人资料的数据会得到 404）；已录制的 WebDAV 请求序列黄金文件已重新录制，只多了这一个请求。
- 每次保存个人资料都会调用 `AutoSyncService.notifySaved`，因此防抖同步会在编辑后不久运行；同步或恢复重写本地数据后，个人资料 provider 会重新加载。

## 强制上传 / 强制下载 <a id="force-upload--force-download"></a>

- `WebDAVService.forceUpload()` 无任何合并或冲突检查地覆盖远程数据文件并上传引用图像，在远程 `.lock` 下，然后保存基础快照。
- `WebDAVService.forceDownload()` 替换本地数据文件（先 JSON 验证、原子写）并无合并地下载引用图像、保存基础快照并设本地数据变更标志。它仅下载且不取远程锁。

两者共享 `_syncing` 守卫并要求 WebDAV 页破坏性操作确认对话框。

## 自动同步触发器 <a id="auto-sync-triggers"></a>

自动同步在以下触发：

- 应用启动。
- 应用恢复。
- 存储保存后 30 秒防抖。
- 应用进程存活时 15 分钟周期计时器。
- 保存/启用完整配置的自动同步 WebDAV 设置（经 `requestSyncNow()` 立即同步）。

调度器从 `.sync_base/sync_state.json` 恢复待同步修改、最近同步状态和重试时间，同时读取待处理冲突。WebDAV 页面仅展示状态摘要，不显示原始错误或凭据。并发触发会合并，同步期间保存的修改会安排后续同步。冲突仍需用户确认。移动系统挂起时，定时操作可能延后至应用恢复。

手动同步或强制操作后，WebDAV 页调用 `AutoSyncService.notifyLocalDataChangedIfNeeded()`，使打开页面无需等待下次后台同步即重载。

## 已知限制 <a id="known-limitation"></a>

同步合并当前合并后不运行完整交叉引用验证（如它不会在合并遍本身中主动清理设备在另一侧被删的 `NetworkDevice` 赋值）。见 [数据格式 — 交叉引用规则](data-formats.md#cross-reference-rules)。

## AI 来源与 WebDAV 隐私

MyApps-AI v0.6.0 新增 `myapps_ai_sources`：`createAiSourceRouter` 返回共享的 `AiSourceRouter`，取代应用自有的 `AiSourceBackend`。共享来源分区提供来源选择、本地模型入口和本地模型的 GPU 开关（仅在 GPU 已验证时显示）；MyDevice 没有在线来源。全局来源选择仍保存在设备本地（`aiSourceSelection`），默认系统 AI，不会自动回退到在线来源。路由器还会写入设备本地键 `aiComputePreference`、`aiGpuFailures`、`aiCustomModels` 和 `aiModelAliases`，它们从不同步，也不进入备份。本地模型（Qwen3.5 0.8B/2B Q4_K_M、Gemma 4 E2B Q4_0）显示路由器提供的友好名称，例如 `Qwen: Qwen3.5 0.8B (Q4_K_M)`，并可重命名；可在强制警告后从 Hugging Face 仓库添加自定义 GGUF 模型。除非打开 GPU 开关，否则只用 CPU 运行。下载仅由明确操作触发，使用固定地址与 SHA-256，保存在 `ai_models/`，不进入数据模块、同步、备份或 ZIP。模型租约避免使用中移除文件。切换来源取消旧任务并释放模型资源。AI 设置中的技术详情使用 `MyAppsAiDiagnosticsView` 与 `router.diagnostics()`：列出每个包含的后端（应用与平台、选择、系统 AI、llama.cpp 库与设备、每个本地模型），可复制。MyNihongo 的系统校对保持独立。

WebDAV 第 1 版提醒必须在每个设备上确认后，才能测试连接、手动/强制同步或后台同步。记录保存在设备本地 storage_config.json。已有配置保持不变，同步暂停时 WebDAV 页面显示查看提醒横幅。拒绝不保存配置、不发出请求。JSON/图片没有应用层加密；HTTPS 加密传输，HTTP 不加密。线格式、锁和冲突策略保持不变。
