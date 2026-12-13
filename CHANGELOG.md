# NetVplayer Release History

This file records user-visible release and fix history. For installation requirements and current usage, see the [README](README.md).

- 2.0.0 提供来源解析方式：“自动选择 / Mac 适配优先 / Android 原版优先”，重启生效并显示实际后端；不同路径的历史标识隔离保存。Android 首次使用自动准备环境，已知兼容限制见版本说明。

## 中文

### [2.0.10](https://github.com/spudhero/NetVplayer/releases/tag/2.0.10)（2026-12-13）

构建 **61**。见[发布说明](docs/releases/2.0.10.md)。

- 修复夸克、阿里云盘等媒体库将不同作品的同名分集合并的问题。扫描结合目录剧名与文件名中的季集，识别 `33.mp4`、`2026.S01E01.mp4` 等文件及转存副本，并优先显示同组已有的海报。可在同集的“文件与版本”中查看清晰度，或展开查看实际画面尺寸。 [#19](https://github.com/spudhero/NetVplayer/issues/19)

### [2.0.9](https://github.com/spudhero/NetVplayer/releases/tag/2.0.9)（2026-11-27）

构建 **60**。增加 ByteVC2 MP4 原生解码，改善点播意外中断恢复，以及 Android 原版的媒体服务启动和字幕分集匹配。见[发布说明](docs/releases/2.0.9.md)。

### [2.0.8](https://github.com/spudhero/NetVplayer/releases/tag/2.0.8)（2026-11-22）

构建 **59**。统一点播控制面板的半透明样式，恢复章节预览和竖向音量控制。改进部分 HLS 跳转、磁力 Tracker 保留和 Android 原版起播恢复。配套 Mac 原生 Java 扩展 **1.1.6**。见[发布说明](docs/releases/2.0.8.md)。

### [2.0.7](https://github.com/spudhero/NetVplayer/releases/tag/2.0.7)（2026-11-20）

正式构建 **58**。修复网盘切线后的加载提示、Android helper 媒体端口归属、HDR Vivid 暗部反相和来源目录浏览。配套原生 Python 1.1.19／Java 1.1.4，恢复部分原生适配并新增三种实现；上游不可用与个别转码偏色限制继续保留。见[发布说明](docs/releases/2.0.7.md)。

### [2.0.6](https://github.com/spudhero/NetVplayer/releases/tag/2.0.6)（2026-11-18）

正式构建 **57**。恢复临时 HDR 切换后的音频输出驱动，响应设备变化；详情选集显示目录提供的文件大小。见[发布说明](docs/releases/2.0.6.md)。

### [2.0.5](https://github.com/spudhero/NetVplayer/releases/tag/2.0.5)（2026-11-17）

正式构建 **56**。修复重复 HDR 显示器探测引起的周期性画面停顿，以及百度分享账号和会话处理。见[发布说明](docs/releases/2.0.5.md)。

### [2.0.4](https://github.com/spudhero/NetVplayer/releases/tag/2.0.4)（2026-11-17）

正式构建 **55**。修复原版 Android 的异步来源检查与 WebKit 页面取消之间的竞争，保留来源拒绝、用户取消及超时。继续严格隔离两种实现，复用完整环境 1.2.4。见[发布说明](docs/releases/2.0.4.md)。

### [2.0.3](https://github.com/spudhero/NetVplayer/releases/tag/2.0.3)（2026-11-17）

正式构建号 **54**。修复已确认媒体响应被网页插件处理而播放失败；Android 完整组件 1.2.4 匹配宿主／JavaScript 引擎并补齐旧脚本通用 HTML 接口。不兼容旧组件在首次 Android 会话前更新，两个实现继续独立。见[发布说明](docs/releases/2.0.3.md)。

### [2.0.2](https://github.com/spudhero/NetVplayer/releases/tag/2.0.2)（2026-11-17）

正式构建号 **53**。Mac 实现与 Android 原版严格二选一，取消自动跨实现替换；修复 Mac 模式误触发 Android 准备及失败占位遮蔽来源。Android 采用完整签名环境 1.2.2，通用桥接／构建和固定上游对应源码作为组件附件公开。应用六附件通过原字节复验，既有真实服务和长期播放限制继续保留，见[发布说明](docs/releases/2.0.2.md)。

### [2.0.1](https://github.com/spudhero/NetVplayer/releases/tag/2.0.1)（2026-11-16）

正式构建号 **52**。修复安装包初始化时资源定位崩溃，以及正常退出时异步清理卡住。
直接替换应用，无需删除配置、账号、历史或收藏。发布前通过完整回归及最终 ZIP 的隔离
初始化、出画和正常退出检查；真实服务与长期播放限制保留，见 [发布说明](docs/releases/2.0.1.md)。

### [2.0.0](https://github.com/spudhero/NetVplayer/releases/tag/2.0.0)（2026-11-16）

正式构建号 **51**。新增 Android 执行环境自动下载、完整签名校验、失败重试和离线复用；Python 目录扩展更新至 1.1.13，Android 支持包为 1.1.0。以下保留开发期修订记录，构建 19／20 等编号属于历史构建，具体范围见[发布说明](docs/releases/2.0.0.md)。

- 修复默认自动选择模式下混合视频源配置被整体判为组件格式无效的问题；正常来源继续注册，失败来源显示具体组件原因。修复包构建号为 **2.0.0（20）**。
- 主干应用版本提升为 **2.0.0（构建号 19）**，完整整合原版运行时、OV91 十项改进与最新 UI 优化。详见[2.0.0 说明](docs/releases/2.0.0.md)，既有真实服务与硬件验收缺口保留。
- 设置搜索、在线资料匹配、直播缓存、搜索续页与节目单任务状态完成布局优化；补齐审计偏好隔离和测试夹具有界清理。

- 修复 Android Provider 兼容模式下易听歌词加载失败的问题；接入歌词本地代理，并自动启用缺少语言标签的明确歌词字幕。开发安装版已抽测同步显示及连续切歌。
- 修复百度网盘文件名包含 `+` 时获取播放地址失败的问题，正确保留查询路径中的加号；同一已保存文件的取链与画面解码通过。
- 修复垂直滚动组件在布局期间同步更新状态的问题，覆盖播放器内弹幕设置、选集与音轨面板；已通过布局重入回归，现场偶发无响应的完整触发组合仍待长播复验。

- 增加夸克、UC、阿里、百度、115 个人目录接入，选择多个文件夹后加入媒体库，复用海报、详情及原片 Range 播放；补齐分页、账号绑定和合法凭据刷新。真实网盘验收待完成。

- 增加极影视 Emby 兼容服务与飞牛影视 v1 客户端，支持媒体库海报、详情、剧集、原始文件 Range、外挂字幕及进度同步；飞牛每次读取刷新签名。独立模拟服务与原生播放验证通过，真实 NAS 及完整播放窗口截图仍待验。

- 统一近期新增设置的界面层级与主题：音频／色彩常用参数优先，TrueHD 和系统杜比视界归入实验功能并就近说明条件；Plex 令牌标为必填并修正失效提示；SFTP 按测试、核对指纹、填写后连接引导，本地拖放反馈适配深浅主题。
- 增加主窗口与点播播放页的本地媒体拖放入口，松开后播放首个有效文件，其余文件保留在待打开列表；启动恢复期间只暂存文件。相关导入与队列回归通过，鼠标跨窗口拖放仍待人工复核。
- 改善海报与演员头像的缓存复用：页面重建优先显示已缓存图片，减少细微尺寸变化引起的重复解码，并预取附近海报与演员图片，减少滚动时短暂转圈。
- 修复 Dolby 格式标识在安装后仍查找开发目录资源的问题，优先使用应用内资源，避免详情页资源读取阻塞。
- 增加 Plex 原始文件客户端，支持访问令牌、媒体库海报、详情、文件版本、外挂字幕和观看进度同步；当前不含 Plex PIN 登录或服务器转码。
- 增加 FTP／SFTP 文件服务、文件浏览与媒体库扫描，复用范围读取播放、字幕和进度保存；SFTP 使用密码和 SSH 主机指纹校验，运行库随应用打包。
- 修复 WebDAV 子目录补斜杠重定向丢失认证导致扫描失败的问题；同源请求保留认证，跨源仍拒绝。WebDAV、Alist、OpenList、Plex、FTP、SFTP 的本地实服海报／详情／播放与跳转证据已归档；设置表单、FTPS 与外网长播未计通过。
- 修复播放 TrueHD 影片时切换音频输出设备后持续显示“确认中”且无声的问题；在当前会话重新同步解码器并恢复可用 PCM 输出，保留播放进度、暂停、音轨及音量偏好。
- 修复部分远端分块播放在缓存不足时误停当前影片预读的问题；保留预读并发／内存限额和拥塞退避，章节预览等辅助读取继续让行。
- 修复普通播放器窗口在暂停或播放结束后反复发布相同小窗状态、导致界面持续刷新和高 CPU 的问题；合并重复 HDR 显示器查询，并避免窗口位置不变时重复写入偏好。
- 补齐夸克、UC、阿里和 115 的旧转存记录验证迁移，修复同类播放拦截；在当前账号核对原个人文件后绑定，验证不充分时保留旧记录且不重复转存。
- 增加 HDR Vivid 单窗口 PQ／HLG 逐帧动态映射，支持 SDR／浮点 HDR、截图与章节预览；按实际映射结果显示状态，异常元数据回退基础画面。尚未提供电视原生 HDR Vivid／Dolby Vision 信号输出。
- 修复百度网盘旧转存记录因缺少账号绑定而无法播放的问题；只在当前账号核对原个人文件 ID、路径、大小与指纹后迁移，不按同名猜测或自动重新转存。
- 恢复播放器音量弹层的竖向滑条，保留静音与音箱／播放器调音功能。
- 修复公开源码导出误删通用 Emby／Jellyfin 适配器导致应用无法编译的问题。
- 播放器小窗入口恢复熟悉的画中画图标，名称简化为“小窗”，恢复普通窗口使用配对图标。
- 修复网盘账号重新进入设置后一直显示“尚未验证”的误导提示，保留与当前凭据绑定的成功验证记录；悬浮小窗缩至约 480 点宽，自动贴合画幅并保守识别文件内黑边，画幅扩展或恢复大窗时撤销临时裁剪。
- 对齐播放器底栏的图标、名称和状态行，补齐片头／片尾名称；点播和直播统一为“悬浮小窗”，直接缩小并置顶当前窗口，可取消置顶或恢复原尺寸，去掉重复的画中画入口。
- 增加经严格 HDMI 格式读回校验的 DD+／TrueHD Atmos 和完整 DTS-HD MA 直通；自动／开启／关闭策略统一到音频输出入口，区分完整 HD、DTS 核心与 PCM，HD 扩展丢失时重放原包并恢复 PCM。指定 Mac／Sony eARC 链路已实测，DTS:X 对象识别仍待验。
- 修复部分七声道 DTS 音轨无声及无法保持选中的问题，保留 FFmpeg 未指定布局并避免伪造扬声器位置。
- HDR 默认跟随系统，避免每次进出影片主动切换整个桌面；可明确选择临时 HDR 并在结束后恢复。杜比视界使用当前可用 HDR／SDR 映射，临时模式仍可能因 HDMI 重新同步短暂黑屏。
- PCM 采样率可跟随设备或片源，切换后读回实际频率并在停止时恢复；片源频率、码流逻辑频率和设备传输频率分别显示。
- 原码输出时显示“音箱调音”，避免无效百分比和静音反馈；可明确切换 PCM 使用播放器音量。简化实际格式胶囊、统一音视频策略与详情，将设备及映射参数收进高级设置。
- NAS／本地媒体库在启动和重启后直接读取已保存的索引，不再因超过 24 小时而自动遍历全部目录；手动刷新、新建／编辑库及主动恢复 NAS 配置备份仍可更新索引。
- 修复 Emby／Jellyfin 原始文件因分段重建连接而频繁缓冲的问题，复用连接并使用有界的较大分段。
- 默认主字幕统一优先中文、无中文时选英语，内嵌和外挂共同参与；保留手选、关闭、历史恢复与副字幕独立状态。
- 修复关闭旧式鉴权的 Jellyfin 服务登录后媒体库、图片及原始文件无法访问的问题；使用标准 Authorization 令牌并保留旧服务兼容。
- 点播播放器主界面新增金色 Dolby Vision／HDR 实际状态、PCM／系统处理／原码状态与约四秒提示；点击标识可查看实际输出、片源和设备，未确认的 Atmos 接收端效果不会显示为已启用。
- 修复部分 TrueHD 压缩输出被系统拒绝后持续加载的问题：确认无音频后端时在当前会话自动恢复 PCM，保留暂停、位置、音轨及输出偏好。
- 扩大播放技术详情、设置说明、检查报告、资源分组和文件信息的折叠点击区域，标题、留白及卡片内边距均可操作；展开内容的按钮和文字选择保持独立。
- Emby／Jellyfin 多文件详情支持选择版本和直接播放该版本，主播放与历史恢复保留选择；字节读取、字幕、章节及进度上报对应所选文件，版本失效时提示重新选择。
- 明确区分媒体服务器已保存、已登录、失效与离线状态，保留并显示用户名，按需重新登录；Emby／Jellyfin 详情与 NAS 统一，展示服务器评分、演职员、时长、文件／轨道信息和分季选集。
- 统一播放信息、色彩、音频、对白、字幕翻译／识别、媒体服务器账号和显示测试图八个界面：分层呈现实际状态，任务按三步组织，统一主题、提示和恢复入口；补齐浅色、窄窗及前后对照图册。
- 增加 Apple 本机文本字幕翻译、部分／完整覆盖缓存及原文／译文／双语导出；支持本地 SUP 图片字幕识别、macOS 26+ WAV 语音识别和继续翻译，完整覆盖后开放结果导出。
- 增加 Emby／Jellyfin 原始文件客户端，支持独立账号、库／分页／搜索／剧集、轨道／字幕／章节及观看进度同步；CloudDrive2 路径映射尚未接入。
- 增加 libbluray VFS 蓝光正片选择与播放；HDMV 菜单和 BD-J 仍处于研究／规划范围。
- 分层显示 DSD 片源速率、解码 PCM、引擎输出和系统设备格式；DoP／Native DSD 仍未启用。

- 修复 Emby／Jellyfin 文件夹误入影片详情并长时间加载的问题，增加逐层分页浏览、路径返回和鉴权海报；保留剧集选集行为。

- 修复 Emby 账号连接后会话检查报错、无法加载媒体库的问题，按 Emby 用户 ID 校验会话；Jellyfin 保持既有接口。

- 改善章节预览、下一集预热与播放读取的协调：重叠范围复用、seek／停止取消过期读取，避免取消预览误关仍在播放的资源。诊断增加起播／seek 首帧与再缓冲数值；点播再缓冲实验默认关闭。

- 修复部分单 gamma 显示 ICC 下视频近黑区域与 macOS 原生色彩转换不一致的问题；播放使用原生响应生成的内存配置，保留系统 ICC、现有色调映射和窗口色彩标签。

- 增加“显示测试图与指引”：窗口菜单及点播／直播色彩设置可打开灰阶、近黑、高光和色块图，并说明系统 ICC 与应用映射的作用范围。此工具用于目视检查，尚未提供专业校准、iPhone 测量或 ICC／LUT 导入。

- 播放信息增加显示模式刷新率，并明确应用未切换系统刷新率、QMS 完整链路未验证。新增仅供开发验收的七档固定刷新率时序探针；系统模式、宿主提交与真实面板／HDMI 协商分别记录。

- 播放信息分别显示音频编码／profile、输出请求、实际 PCM／原生压缩格式与接收端状态。E-AC-3／JOC 接入 Apple 原生渲染，变速或 PCM 处理时协调回退；HDMI／DP 仅在格式、独占和读回均符合时尝试，JOC／Atmos 片源标记不代表物理接收端或对象效果已验证。

- 增加默认关闭的“对白清晰度”与三档强度、一键恢复：多声道优先保留中央，立体声使用均衡和动态压缩。点播／直播共享偏好；不支持的布局、已有来源滤镜或压缩直通会保留原处理并说明原因。切换淡出淡入，不改变音量设置；此功能不分离人声与音乐。

- 增加自动／立体声／最多 5.1／7.1 的 PCM 输出偏好与实体设备选择，分别显示片源、实际输出声道和设备采样率；未知布局安全降混，设备不可用时回退或暂停提示。虚拟／聚合设备暂受限，实体多声道与热插拔完整验收仍待完成。

- 内嵌 Dolby Vision P5／P8 动态重建与 P7 FEL 增强层合成，同一会话支持 SDR／FP16 EDR 和正确的章节预览；缺少必需元数据／增强层时仍阻止错误颜色。分别显示元数据、实际重建与输出，电视 DV 信号未据此宣称支持。保留换片后外挂字幕正确加载的修复。

- 增加开发专用的 4K60／AV1 持续验收记录器，区分实际软硬解、供数停顿、解码／渲染掉帧及资源趋势；短片与完整持续验收分别记录，HDR 性能仍受实屏前置条件限制。
- 增加自动／SDR 映射／HDR（设备支持时）输出偏好；自动模式在片源和屏幕允许时启用 FP16 Metal EDR，受限时说明原因并回退 SDR。显示变化、窗口移除和睡眠清除旧状态；本机 HDR 长测不替代所有显示器或系统版本验收。
- 按当前显示器色彩配置显示 SDR 视频，明确 HDR10／HLG 到 SDR 的默认映射；点播和直播支持选择映射算法、参考峰值及恢复默认，并显示实际运行时色彩状态。
- 新增点播和直播的播放信息，分别显示片源参数、实际硬件／软件解码、SDR／HDR 输出和实际音频路径，并支持脱敏诊断复制与导出。
- 修复选择“直连”后首次普通请求、流式读取和文件下载仍可能继承系统代理的问题；已创建的客户端也会在后续请求中应用该模式。

### [1.1.4](https://github.com/spudhero/NetVplayer/releases/tag/1.1.4)（2026-10-15）

- 网盘选集按实际分享与文件夹分组，支持展开、折叠和组内正倒序；上一集、下一集、预加载与自动续播遵循当前组，到组末停止。
- NAS 媒体库支持滚动自动分页，同一连接可批量添加多个媒体文件夹，避免重复或重叠扫描。
- 新增 NAS 专属影视详情、演职员和文件版本展示、按季选集及精确文件续看；修复宽屏布局、横向滚动和右侧留白。
- 电视剧优先按已确认的影视身份归并，并提供手动合并；增加系列、主演和导演整库筛选，支持交集与详情跳转。
- 兼容旧媒体索引、观看历史和手动修正，保留 1.1.3 及此前播放修复。构建号 18，详见[发布说明](docs/releases/1.1.4.md)。

### [1.1.3](https://github.com/spudhero/NetVplayer/releases/tag/1.1.3)（2026-10-13）

- 媒体类型优先使用真实源文件名、保存文件名或媒体 URL，修复显示集名隐藏 `.mp4` 后将带 AAC 等标记的视频当作音频的问题。
- UC 原片恢复视频传输配置，避免音频限速引起的起播超时与过早自动转码；真实 AAC、FLAC 等音频继续使用音频配置。
- 保留 1.1.2 的课堂选集、UC 智能线路 403、失败重试和网盘续播恢复修复。
- 构建号为 17，目录扩展版本保持现有兼容版本，详见[发布说明](docs/releases/1.1.3.md)。

### [1.1.2](https://github.com/spudhero/NetVplayer/releases/tag/1.1.2)（2026-10-12）

- 修复课堂等 Bilibili 条目被错误当作网盘分享过滤的问题，保留扩展返回的分集，恢复详情选集和播放入口。
- 修复 UC 智能线路个人盘 MP4 缺失账号请求头引起的 403，保留已工作的 HLS 播放路径。
- 网盘恢复不再重新选中刚被拒绝的转存文件；失败重试有界，切集和换片拒绝旧任务的迟到结果。
- 原画起播超时转备用线路时保留历史续播目标，避免回到零秒。
- 修复内容来源快速定位在 macOS 15.6 上报告的布局断言，以及“缓存与系统”中的 TMDB 图标依赖开发机器路径的问题；该系统版本的实机复测仍待完成。
- 构建号为 16；目录扩展版本沿用 1.1.1 发布时的版本，详见[发布说明](docs/releases/1.1.2.md)。

### [1.1.1](https://github.com/spudhero/NetVplayer/releases/tag/1.1.1)（2026-10-09）

- 历史、收藏、搜索进入详情和播放后按原页面返回；分享详情保留搜索，播放失败关闭复用正常退出流程。
- 修复部分网络环境下的海报连接；补齐请求总期限、取消与动态 DNS，减少重复首页请求并并行加载独立资料。
- 修复有声内容请求头兼容、原画启播/缓冲备用线路恢复及手动切线提示，保留人工线路选择。
- 目录扩展补齐课堂分类、筛选、分页等迁移遗漏；最终签名归档行为验收进入构建和发布门禁。
- 同步 Java 1.1.3、JavaScript 1.1.2、Python 1.1.6、QuickJS 1.1.2；可配置 Python 保持 1.1.0。应用构建号为 15，详见[发布说明](docs/releases/1.1.1.md)。

### 1.1.0（2026-10-07）

本次正式版本汇总以下主干变更，构建号为 14。版本概览见[发布说明](docs/releases/1.1.0.md)。

#### 2026-10-07

- 正式发布 Apple Silicon / macOS 14+ 主程序安装包 1.1.0（构建 14），同步签名 Sparkle 更新清单、SBOM 和 SHA-256 校验和；官网和应用内更新入口指向新版。
- 最新主程序壳源码进入公开 main，包含光影与 AI 短漫剧兼容、章节预览、内容来源、文件服务与媒体库等更新；公开主干完整回归与发行门禁通过。
- Java、JavaScript、Python、QuickJS 目录和可配置 Python 五种签名 Provider 1.1.0 已在 [Distribution](https://github.com/spudhero/NetVplayer-Provider-Distribution/releases) 正式发布，官方 stable 索引已上线。
- Python 目录 1.1.0 要求主程序至少 1.1.0，其余四包最低为 1.0.0；历史兼容版本保留。当前正式应用下载为 1.1.0。

#### 2026-10-06

- 修复章节与时间轴预览在切换位置时暂时显示其他时间点画面的问题：只显示当前时间点的图片，未取到时显示加载状态，迟到请求不会覆盖新位置。
- 修复光影首页附加海报请求失败时整页报错，以及部分海报服务在 macOS 上的连接兼容问题；复用有效请求路线，减少重复等待，并补齐新播放线路的 HLS 中转。
- 播放扩展补齐 AI 短漫剧的分类、分页、搜索、详情和选集解析；播放器支持由扩展提供有效密钥的 CENC/AES-CTR 视频，换片清理旧参数。

#### 2026-10-04

- 起播稳定后后台预取章节和时间轴预览，重复打开共用取帧任务与有界缓存，已缓存画面立即显示；低缓冲、跳转和换片时优先保护播放。补齐 macOS 本地网络用途说明及中英文打包资源。
- 统一网盘和 NAS 的传输策略与后台带宽判断，保留各来源及 MP3、WAV、FLAC 等格式的读取窗口；修复取消预热影响当前播放、缓存范围误报和切换线路沿用旧参数的问题，NAS 下一条预热复用已缓存文件头。
- 直播增加缓冲余量，结合实际停滞和连接错误对当前频道执行有界恢复；迅雷可选预加载改为后台升级，增加文件大小、磁盘和令牌有效期保护，私有测试包可要求附带 SDK。
- 修正直播短连接恢复的 HLS/HTTP 参数位置；夸克按实际文件头区分改名视频与音频后缀，避免缩小视频传输窗口；百度旧历史优先复用同一文件的个人盘转存记录，原分享失效后仍可播放已保存文件，记录失效再恢复分享并转存。
- 阿里原画视频增加有界并行读取与独立连接池，维持已有缓存预算；歌曲和转码继续使用各自的传输策略。真实原画流畅度仍在验收，未发布。

- 修复推荐海报跳转搜索后输入为空、仍显示历史与热搜的问题：自动填入片名并显示搜索进度和结果；连续点击不同海报、修改输入和清空输入保持正常。
- 修复搜索结果打开其他来源的影片详情后变为 0：保留搜索关键字、结果顺序和分页状态；从搜索进入播放并返回详情后，关闭详情仍回到原搜索结果。
- 章节入口与字幕、音轨等播放器控件统一样式；章节面板显示画面预览、名称、时间范围和当前章节，支持前后章节跳转与滚动浏览。
- 时间轴章节标记改为可悬停预览、点击精确跳转的圆点；拖动保持自由定位，紧凑窗口使用较矮预览卡片。画面预览独立取帧，失败不影响章节跳转。

#### 2026-10-03

- 播放结束提示统一播放器玻璃面板与按钮样式，并适配紧凑窗口；选集顶部显示当前条目或影片的真实海报。
- 修复部分 FLAC／音乐封面被图片站防盗链拒绝而黑屏：封面复用详情页图片请求和解码规则，独立于音频取流；图片不可用时显示音乐背景。换歌取消旧图片，防止封面串到下一首。
- 默认账号存储改为本机加密库，免费 ad-hoc 更新不再反复申请钥匙串授权；公开 1.0.12 的明文登录自动迁移并校验后清理，凭据与密钥不进入应用导出备份。装过后续开发构建的旧钥匙串账号仅静默兼容，无法读取时提示重新登录一次。
- 应用内确认、历史来源选择、账号授权和编辑弹窗统一跟随当前主题，保留取消与原有操作说明。
- 密码、Cookie 和 Token 输入增加显隐按钮，离开页面或应用失去活跃状态后恢复隐藏；账号与文件位置表单标明必填、选填和按需填写，并解释访客连接、公开目录及默认值。
- 播放器字幕面板直接展示和选择主／副字幕轨道；倍速与画面比例改为列表点选并标记当前值。播放设置按播放、字幕、弹幕和更多分类，字幕样式、位置与同步分组排列。
- 音乐合集支持按来源列表顺序切换上一首、下一首和自动连播，混合 MP3、WAV、FLAC 等格式仍保持同一歌曲队列。
- 修复播放音频封面时调节音量或静音可能导致播放器死锁的问题，运行中的音频偏好改为异步提交。
- 网盘原文件取流保持指定的直接连接路线；按压缩音频和无损音频设置传输窗口，下一首预加载缓存连续文件头并复用已有数据，减少起播等待和供数不足导致的卡顿。
- 修复跳到末尾前短片尾后误弹结束面板的问题；确认真实播放到结尾时正常续播，结束后保留有效进度与时长。
- 视频和音频统一按当前选集列表的可见顺序执行上一条、下一条、自动连播和预加载，直到列表末尾；正序/倒序一致。取消按文件名、季集号、版本或目录隐藏筛选，修复列表有条目却提示没有下一集的问题。

#### 2026-10-02

- 修复媒体库中英文片名、原文片名和官方别名匹配；无年份时仅自动选择类型一致的唯一精确候选。自动来源在 TMDB 无结果、歧义或失败后继续豆瓣，正常豆瓣影片页自动恢复，真正验证码保留人工操作。
- 海报右上角新增“待确认／查找”，核对候选后点击“保存修正”完成关联；海报墙、候选窗口、滚动条和进度统一跟随主题。
- 修复媒体库误显示隐藏目录权限错误、SMB 会话失效和 NAS 资源二次代理导致的播放失败；有界分块预读减少高码率播放的协议往返，退出或跳转时取消预读。
- 凭据错误按账号隔离；可选个人 TMDB 覆盖读取失败时仍可使用有效项目凭据，NAS 自身凭据错误继续正常报告。
- 启动时先恢复同一地址上次成功保存的有效点播配置，再后台检查更新；临时网络或 TLS 握手失败按 2、5、10 秒最多重试三次，失败保留配置并提示原因。后台更新合并外部列表后保存，下次加载生效；切换或删除来源会取消旧恢复任务。
- 详情页与播放器共用正序/倒序；上一集、下一集、自动连播和下一集预加载遵循当前排序，首尾按钮同步更新，切换排序不会改变当前播放进度。
- 点击切集后立即显示目标集与“正在切换”，准备期间不再沿用上一集的时间轴和缓冲数据；取消或关闭会拒绝晚到的预加载结果。夸克音频直接获取个人盘原文件，省去先请求视频接口再回退的等待。
- 修复网盘音频合集被误判为无资源的问题；MP3、FLAC、WAV 等音频可进入分享展开和原文件播放链路，图片、歌词文件与压缩包仍不作为播放条目。
- 纯音频缺少播放接口封面时，确认没有视频轨道后显示剧集或详情封面；封面加载失败不影响音频播放，换片清理旧图。
- 修复自动下一集等待预加载时闪出结束面板的问题，取消或关闭后不再接收晚到切集；宽泛电影分类中的明确季集支持连播，已知上传副本保留手选。
- 将“数据源设置”整理为“内容来源”：同页分为在线内容、网盘账号、NAS / 本地、搜索与检查，支持快速定位并保留表单输入。补充 Xtream、直播列表和资料来源的用途说明；统一主题卡片、输入框及自适应文件位置/媒体库弹窗。网盘明确区分凭据填写、保存与验证，中英文文案同步更新。
- 播放器支持主/副双字幕，分别选择轨道、调整位置和按影片保存延迟；文字字幕可调整字体、颜色、描边与背景，图片字幕按可用能力显示位置与缩放。
- 新增默认关闭的在线字幕搜索；用户启用并填写自己的 ASSRT 令牌后，可手动搜索、下载并选择 ZIP 中的字幕，加载到主或副字幕。令牌在本机加密保存，不进入应用导出备份。
- 普通与紧凑播放器增加章节菜单、前后章节跳转和时间轴标记；没有章节的媒体自动隐藏入口，换片后旧菜单不能操作新视频。
- 对部分未声明 HLS 的起播格式错误增加一次有界识别与恢复；播放器参数按来源、用户、会话和传输规则合并，换片恢复默认值，并可查看脱敏的参数来源。
- 统一普通、流式、下载、扩展和文件服务请求的重定向规则，跨源不转发鉴权，保留正确的方法与请求体语义；切换内容源或直播源后拒绝旧加载结果。
- 修复点播列表点击线路旁刷新按钮后无法继续翻页的问题；刷新返回相同海报时仍能继续加载下一页，连续刷新不会重复请求或越过最后一页。
- 修复切换视频源或离开列表后旧海报请求继续占用下载位置的问题；仍被其他卡片使用的同图请求保持共享。本机完整构建恢复此前课堂分类和手机推送实现，玩偶请求增加有效镜像回退及地址复用。
- 新增 WebDAV、AList、OpenList、SMB 和本地目录的文件服务配置、连接测试、目录浏览与播放；账号密码在本机加密保存，本地目录使用系统授权。首页刷新按钮移到线路选择器旁，按当前视图刷新目录或媒体库并支持取消。
- 文件服务可添加多个电影、剧集或混合媒体库，优先读取本地 NFO/图片，支持增量扫描、季集聚合、多版本电影、自动/TMDB/豆瓣/仅本地来源和手动修正。修正保留续播身份，失败扫描保留索引；备份兼容旧格式。TMDB 应用凭据由发布方配置，个人覆盖可选；豆瓣验证时暂停并提供正常网页验证入口。
- 直播配置支持从 JSON 内选择具体直播源，设置页和直播窗口共用选源菜单并记住选择；修复外层配置地址覆盖源地址、切源请求竞争，以及频道列表请求遗漏请求头的问题。单个源失败后仍可切换或重试。
- 修复 SMB 动态库导致的应用打包失败；独立携带 SMB 许可证、固定版本源码和依赖清单，并核对打包完整性。
- 首次安装播放扩展时自动进入“设置 → 扩展支持”并展开高级诊断，在联网前提示需要访问 GitHub；按组件展示真实下载量、百分比和安装阶段，全部启用成功 1.5 秒后自动收起。失败保留原因和重试入口，切页不重复跳回，手动展开或收起优先。
- 历史与收藏按来源配置隔离，旧记录只在来源唯一时自动迁移；删除历史后，同一播放会话的延迟保存不会重新创建记录。
- 多站搜索支持按来源继续加载、失败重试与去重；重复搜索复用进行中的任务，成功页使用有界短时缓存，刷新与账号切换正确失效。
- 点播与直播共享音量、静音偏好；弹幕按播放时钟显示，支持候选选择、文件导入、逐集绑定与偏移保存。
- 直播增加有界 XMLTV 导入、Xtream 当前/下一节目和按需加载的节目指南；导入失败保留上次可用数据。
- 修复连续跳转、长 GOP 视频定位及授权回调的会话归属；过期或重复的授权结果不会恢复到已经离开的影片。
- 文件列表按保守规则建立统一剧集导航；播放结束后可从头重播、手动下一集和重试未完成列表，自动连播等待完整列表。
- 普通与紧凑播放器增加进度时间预览，失焦、尺寸和全屏变化会清理交互状态；全屏过渡失败后可恢复操作。

### [1.0.12](https://github.com/spudhero/NetVplayer/releases/tag/1.0.12) - 2026-09-23

- 分类与推荐列表在 5 分钟内直接复用结果，5 至 30 分钟先显示缓存再后台刷新，并恢复同一筛选组合已经加载的连续分页；刷新按钮可主动获取最新内容。
- 海报改用独立的 64 MiB 内存和 256 MiB / 7 天磁盘缓存，合并重复下载、限制并发，并在后台校验、预解码和按显示尺寸降采样。
- 详情结果缓存 10 分钟并支持悬停预取。签名扩展与本机玩偶详情先显示海报、标题和简介，网盘目录在后台并发展开，各线路完成后立即补齐剧集，不再由最慢分享阻塞整个页面。
- 多站搜索最多同时执行 6 个真实 Provider 操作，并使用不依赖 Provider 配合取消的硬截止；当前、稳定和响应更快的来源优先返回。
- 设置页现在准确显示海报、网络、分类和详情缓存。“清理性能缓存”保留登录状态、配置、历史、收藏、反馈和 Provider；“清除网页会话”单独删除 Cookie 与网站数据。
- 播放准备记录源站、网盘、解析、代理、mpv 提交和首个有效播放进度的阶段耗时，并在新播放规格准备完成前保留当前视频。

### [1.0.11](https://github.com/spudhero/NetVplayer/releases/tag/1.0.11) - 2026-09-22

- 修复 macOS 27 切换或断开音频设备时可能触发的 CoreAudio 崩溃；内嵌 libmpv 现在使用稳定的交错浮点音频格式初始化。
- 播放准备和内容目录加载遇到超时、断网、HTTP 429 或服务器临时错误时会自动重试一次，再决定是否向用户报告失败。
- 自动诊断现在把远端流、播放器和直播列表的可恢复故障保留为诊断步骤，只在所有播放恢复线路耗尽后创建问题，避免同一次故障拆成多个告警。
- 诊断事件增加错误阶段、重试次数、HTTP 状态、网络错误、网盘类型和播放线路等固定数字维度，便于定位问题，同时继续排除账号、地址、媒体名称和完整错误正文。

### [1.0.10](https://github.com/spudhero/NetVplayer/releases/tag/1.0.10) - 2026-09-21

- 修复普通本地构建遗漏扩展签名配置而误报“扩展暂时不可用”的问题；首次安装完成记录会结合已验签的本地包判断可用性，待升级版本单独保存，联网检查失败不再阻塞已有扩展的数据源恢复。
- 已保存点播源的首页从首帧显示准备或加载状态；首次扩展安装失败会阻止数据源加载并提供重试，不再闪现“请先配置视频源”。
- 修复直播停止或退出后再次进入只创建空播放器却不恢复频道的问题：每次打开直播窗口都会重新激活会话，并从已缓存列表恢复上次频道和线路；无频道时“打开频道指南”不再被透明视频手势层拦截。
- 修复短视频的片头跳过时间超过片长时无法起播的问题：正常视频仍直接从目标位置加载，越界时自动从头恢复一次。
- 扩展同步遇到网络错误时会明确显示需要重试；网盘业务失败不再被误报成“错误码 200”。
- 配置 Sentry 的构建新增默认开启、可在设置关闭的自动诊断：发送脱敏崩溃堆栈、固定错误码和有限诊断步骤，起播耗时按 5% 采样；不发送凭据、媒体名称、播放地址或完整日志。
- 配置、视频源、播放、直播、网盘授权、备份、扩展、更新、反馈和内嵌页面现在使用统一的错误提示：先说明发生了什么，再给出重试、切源、换线或重新授权等下一步，不再把 Android、`csp_`、Dex、FongMi、Provider、mpv、WebView、抓包或 relay 等内部术语直接显示给普通用户。
- 视频源与外部资源兼容状态改为“已兼容 / 部分可用 / 正在适配 / 源站暂不可用 / 配置不完整 / 暂不支持”等产品文案；设置页同时展示原因和建议。重复的 Android 运行时诊断字段、统计捷径和两套状态标题映射已删除，内部兼容枚举与诊断事件继续保留。
- 启动时先注册本机已安装的签名播放扩展，再恢复保存的数据源，避免偶发把已有 macOS 扩展支持的站点误判为 Android 专用源；联网更新仍在后台执行。
- 已安装扩展可用时，设置页明确显示“后台检查更新”，不再把联网检查呈现为播放能力仍在准备。
- 点播进入新剧集时会直接从片头或可验证的历史位置开始加载，并在目标画面到达前持续显示加载状态，避免先加载开头再二次跳转造成长时间黑屏；网盘转码/HLS 的后续跳转会使用关键帧定位，降低 `loading failed` 风险。
- 播放中途缓冲只显示独立的缓冲状态层，不再自动拉起或阻止隐藏标题栏和控制栏；播放器栏仅响应鼠标、点击、键盘、暂停及面板操作。
- 播放器控制栏自动收起时，仅在鼠标仍位于视频区域内隐藏指针，移到窗口其他区域后保持可见。
- 手动跳转后，在目标画面恢复且缓存暂停结束前保留圆形加载状态，避免旧画面静止时没有任何缓冲提示。
- 手动跳转期间清除上一个播放位置的缓存百分比和秒数；本地网盘流在圆形状态层显示本次跳转实际收到的数据量及平均接收速度。
- 圆形状态层区分“正在跳转”和“播放中缓冲”，避免将目标位置读取与线路吞吐不足导致的中途卡顿混淆。
- 修复并行 Range 拉流将部分缓存误判为完整命中时的空数据错误；夸克原文件在实测并发无吞吐增益后恢复原有拉流策略。

### [1.0.9](https://github.com/spudhero/NetVplayer/releases/tag/1.0.9) - 2026-09-20

- 侧栏和设置页的版本号会提示新版本；确认更新后在后台下载、校验，并在应用正常退出后安装。
- 播放期间阻止显示器空闲变暗和休眠；暂停、结束或退出后恢复系统节能策略。

### [1.0.8](https://github.com/spudhero/NetVplayer/releases/tag/1.0.8) - 2026-09-18

#### 网盘起播与返回体验

- UC 个人盘原文件的安全探测改为最小 Range，并复用已经解析的个人盘记录，不再在起播前重复下载相同探测数据。
- MP4 读取文件尾部元数据后会复用已经完成的头部分段；慢速 UC CDN 下无需再次下载同一批起播数据。
- 玩偶详情页会并发展开多个网盘分享，同时保持原页面中的线路和剧集顺序。
- 从同站搜索结果进入播放时会保留原首页目录；退出播放器后恢复影片详情，不再回到空白“推荐”页。

### 1.0.7 开发里程碑 - 2026-09-18

1.0.7 的兼容性修复随后并入 1.0.8，没有单独发布 GitHub Release。

#### macOS 14 与扩展兼容性

- 内嵌 libmpv 及其依赖由 macOS 14 ARM 构建任务独立产出，macOS 14/15 不再因发布机版本过高而无法加载播放器。
- Provider 安全启动器显式以 macOS 14 为部署目标构建；Java 数据源兼容包可以在受支持系统上自动下载、验证并启用。
- 发布流程检查最终 App、动态库和 Provider 启动器的真实最低系统版本；高于公开兼容范围的产物会直接阻断发布。
- 启动时先恢复本机保存的数据源，Provider 网络更新继续在后台进行；若首次恢复确实缺少组件，同步完成后会自动重试。
- UC 扫码确认后直接用官方 `service_ticket` 建立并验证个人盘 Cookie，不再依赖易受网页结构变化影响的单次 iframe 注入。

更早版本及安装资产见 [GitHub Releases](https://github.com/spudhero/NetVplayer/releases)。

## English

### [2.0.10](https://github.com/spudhero/NetVplayer/releases/tag/2.0.10) (2026-12-13)

Build **61**. See [release notes](docs/releases/2.0.10.md).

- Keep episodes of different shows separate when their filenames match. Use folder titles with episode filenames such as `33.mp4` and `2026.S01E01.mp4`, including transferred copies. Library cards prefer records with posters, and Files & Versions shows quality labels or measured dimensions. [#19](https://github.com/spudhero/NetVplayer/issues/19)

### [2.0.9](https://github.com/spudhero/NetVplayer/releases/tag/2.0.9) (2026-11-27)

Build **60** adds native ByteVC2 MP4 decoding and improves interrupted on-demand playback recovery, Android media service startup, and episode matching for Android subtitles. See the [release notes](docs/releases/2.0.9.md).

### [2.0.8](https://github.com/spudhero/NetVplayer/releases/tag/2.0.8) (2026-11-22)

Build **59** updates the translucent playback popovers and restores chapter previews and vertical volume controls. It improves some HLS redirects, preserves magnet trackers, and improves playback recovery for original Android sources. The companion native Java extension is **1.1.6**. See the [release notes](docs/releases/2.0.8.md).

### [2.0.7](https://github.com/spudhero/NetVplayer/releases/tag/2.0.7) (2026-11-20)

Build **58** fixes cloud-fallback loading, Android helper media ownership, HDR Vivid shadow decoding and source folder navigation. Native Python 1.1.19 / Java 1.1.4 restore adapters and add three native implementations. Upstream availability and a separate transcode color issue remain scoped limitations. See the [release notes](docs/releases/2.0.7.md).

### [2.0.6](https://github.com/spudhero/NetVplayer/releases/tag/2.0.6) (2026-11-18)

Build **57** restores audio output after temporary HDR switching, refreshes changed devices and displays file sizes supplied by episode directories. See the [release notes](docs/releases/2.0.6.md).

### [2.0.5](https://github.com/spudhero/NetVplayer/releases/tag/2.0.5) (2026-11-17)

Build **56** fixes periodic stalls from repeated HDR display probing and isolates authorized Baidu share sessions. See the [release notes](docs/releases/2.0.5.md).

### [2.0.4](https://github.com/spudhero/NetVplayer/releases/tag/2.0.4) (2026-11-17)

Build **55** fixes the race between the original Android asynchronous source check and WebKit policy cancellation during media handoff. Source rejection, cancellation, timeouts and exclusive implementation selection remain effective. See [release notes](docs/releases/2.0.4.md).

### [2.0.3](https://github.com/spudhero/NetVplayer/releases/tag/2.0.3) (2026-11-17)

Build **54** fixes confirmed media responses failing in the web plug-in. Complete Android runtime 1.2.4 matches its host and JavaScript engine, adds the optional generic HTML API, and upgrades incompatible installations before their first Android session. Implementation selection remains exclusive. See [release notes](docs/releases/2.0.3.md).

### [2.0.2](https://github.com/spudhero/NetVplayer/releases/tag/2.0.2) (2026-11-17)

Build **53** isolates Mac and original Android implementations, removes automatic cross-implementation fallback, and fixes unintended Android preparation and masking of Mac sources. Android installs complete signed runtime 1.2.2; generic bridge/build and fixed upstream sources are supplied as runtime release attachments. All six original application assets passed byte-for-byte prepared verification. Existing live-service and sustained-playback limits remain; see the [release notes](docs/releases/2.0.2.md).

### [2.0.1](https://github.com/spudhero/NetVplayer/releases/tag/2.0.1) (2026-11-16)

Build **52** fixes an installed-app resource initialization crash and blocked asynchronous cleanup during normal quit.
Replace the app without deleting settings, accounts, history or favorites. Full regression and isolated initialization,
capture and normal exit from the final ZIP passed before publication. Existing real-service and sustained-playback
limitations remain; see the [release notes](docs/releases/2.0.1.md).

### [2.0.0](https://github.com/spudhero/NetVplayer/releases/tag/2.0.0) (2026-11-16)

Release build **51** adds automatic Android environment download, complete signature verification, retry, and offline reuse. Python catalog support is 1.1.13; Android support is 1.1.0. The following development history retains earlier build numbers; see the [release notes](docs/releases/2.0.0.md) for scope and limitations.

- Fix mixed source configurations failing registration in automatic mode. Healthy sources continue registering, and affected sources show the component failure. The fix uses **2.0.0 (build 20)**.
- Advance the main development application to **2.0.0 (build 19)**, integrating the original runtime, ten OV91 improvements, and the latest UI refinements. See the [2.0.0 notes](docs/releases/2.0.0.md); existing real-service and hardware acceptance gaps remain open.
- Improve settings search, online metadata matching, cached live previews, source pagination, and programme-guide task layouts; isolate audit preferences and bound test-fixture cleanup.

- Fix lyrics loading in the Android Provider compatibility mode by routing subtitle proxy URLs locally and automatically selecting explicitly named lyrics without language tags. Sampled lyric rendering and song changes verified in the installed development app.
- Fixed Baidu playback URL resolution for filenames containing `+` by preserving literal plus signs in query paths; verified the same saved file through URL resolution and frame decoding.
- Deferred and coalesced vertical scroll measurements to avoid publishing state during layout, including player settings, episode and audio-track panels. Layout reentrancy regressions pass; the complete trigger for the reported intermittent UI hang still needs playback validation.

- Add personal folders from Quark, UC, Aliyun, Baidu, and 115 to media libraries, with multiple-folder selection, posters, details, and original-file Range playback. Includes pagination and account-bound credential refresh; real-drive acceptance remains pending.

- Add Zspace Media's Emby-compatible service and an FnOS Media v1 client for libraries, artwork, details, episodes, original-file Range playback, external subtitles, and progress. Refresh FnOS signatures for each byte read. Synthetic-service and native playback checks pass; real NAS acceptance and complete playback-window screenshots remain pending.

- Unify recent settings with the existing themes: place common audio and color controls first, group experimental TrueHD and system Dolby Vision options with relevant requirements, clarify required Plex tokens and expiry messages, guide SFTP fingerprint verification, and adapt local-drop feedback to light and dark themes.
- Add local media drops to the main window and on-demand player. Play the first valid file and retain the rest in pending files; recovery only queues files. Import and queue regressions pass; a physical cross-window drag still needs manual verification.
- Improve poster and cast-image cache reuse: rebuilt views display cached images immediately, nearby thumbnail sizes share decoded images, and bounded prefetch reduces loading flashes while scrolling.
- Load Dolby format artwork from the installed app resources to avoid development-directory lookups that can block the detail view.
- Add a Plex original-file client with access tokens, library artwork, details, file versions, external subtitles, and playback progress reporting. Plex PIN sign-in and server transcoding are not included.
- Add FTP and SFTP file browsing and indexed libraries, with range-based playback, subtitles, and saved progress. SFTP uses password authentication and pinned SSH host keys; its runtime is bundled with the app.
- Fix WebDAV subdirectory redirects losing authentication when a server adds a trailing slash. Same-origin credentials are retained and cross-origin redirects remain blocked. Archive local-server poster, detail, playback, and seek evidence for WebDAV, Alist, OpenList, Plex, FTP, and SFTP; settings-form entry, FTPS, and long playback over external networks remain unverified.
- Fix silent TrueHD playback stuck on “Confirming” after changing audio output devices. Resynchronize the decoder within the current session and recover available PCM output while preserving position, pause, tracks, and volume preferences.
- Fix current-media read-ahead being suspended when the playback buffer is low on some remote range paths. Preserve read-ahead concurrency, memory limits, and congestion cooldown while auxiliary reads keep yielding.
- Fix high CPU after pausing or ending playback by avoiding repeated publication of unchanged floating-window state; reuse HDR display reads and skip unchanged window preference writes.
- Migrate verified legacy Quark, UC, Ali, and 115 saved-file mappings to the current account. Reuse the exact personal file after verification; preserve inconclusive records without transferring again.
- Add per-frame HDR Vivid display adaptation for single-window PQ/HLG sources, including SDR/floating HDR output, screenshots, and chapter previews. Status reflects successful mapping; invalid metadata falls back to the base image. Native HDR Vivid/Dolby Vision TV signalling is not implemented.
- Fix playback of legacy Baidu saved-file records without account bindings. Migration verifies the original personal file ID, path, size, and fingerprint in the current account, without matching by name or automatically transferring again.
- Restore the vertical player volume slider while retaining mute and receiver/player volume controls.
- Keep the generic Emby/Jellyfin adapter in public source exports so the application builds successfully.
- Restore the familiar Picture in Picture symbol for the Mini Player entry, shorten its Chinese label, and pair it with the matching restore symbol.
- Preserve cloud account verification for the current credentials instead of showing an unverified warning whenever settings reopen. Use a roughly 480-point floating player that fits the video, conservatively removes encoded black bars, and restores the full picture when it expands or returns to the regular window.
- Align player icons, labels, and status rows, and label intro/outro controls. Unify VOD and live playback under Floating Window: shrink and pin the current window, with unpin and restore controls, replacing the duplicate Picture in Picture entry.
- Add strictly qualified HDMI passthrough for DD+/TrueHD Atmos and full DTS-HD MA, with shared Auto/On/Off controls and distinct HD, DTS-core, and PCM states. Replay original packets through PCM if HD extensions are lost. The documented Mac/Sony eARC chain was tested; DTS:X object recognition remains unverified.
- Fix silent seven-channel DTS tracks and failed track selection by preserving unspecified FFmpeg layouts instead of inventing speaker positions.
- Follow system HDR by default, avoiding automatic desktop mode changes when entering or leaving a movie. Offer explicit temporary HDR with restoration on exit. Dolby Vision maps to available HDR/SDR presentation; explicit HDMI mode changes can still briefly blank the display.
- Let PCM follow the device or source sample rate, verify actual rates, and restore the device on stop. Show source, bitstream logical, and device transport rates separately.
- Show receiver volume control during bitstream output instead of ineffective percentage/mute feedback, with an explicit switch to PCM for player volume. Simplify actual-format badges and shared audio/video controls, with device and mapping parameters under Advanced settings.
- Restore saved NAS/local library indexes on startup without automatically traversing every directory after 24 hours. Explicit refresh, library creation/editing, and NAS catalog backup restore still update the index.
- Fix repeated buffering when Emby/Jellyfin original-file ranges rebuild network connections; reuse connections and use larger bounded ranges.
- Prefer Chinese primary subtitles, then English, across embedded and external tracks while preserving manual choices, disabled subtitles, history and the independent secondary slot.
- Fix library, image, and original-file access after signing into Jellyfin servers with legacy authentication disabled, using standard Authorization tokens while retaining compatibility with older servers.
- Add gold indicators for confirmed Dolby Vision/HDR output to the VOD player, alongside PCM/system/bitstream states and a four-second notice. Click for actual output, source, and device details; unconfirmed Atmos receiver rendering is never marked enabled.
- Recover to PCM within the current session when rejected TrueHD compressed output remains without an audio backend, preserving pause, position, tracks, and output preferences.
- Expand disclosure targets across playback details, settings help, reports, resource groups, and file information to include titles, whitespace, and card padding; keep expanded controls and selectable text independent.
- Select or directly play an Emby/Jellyfin file version, preserving the choice in primary playback and history. Bind reads, subtitles, chapters, and progress reports to that source; request a new selection if it becomes unavailable.
- Distinguish saved, validated, expired, and unavailable media-server sign-ins, retain display usernames, and request credentials only when needed. Emby/Jellyfin details now share the NAS layout with server ratings, cast, runtime, file/track information, and season selection.
- Unify eight interfaces covering playback information, color, audio, dialogue, subtitle translation/recognition, media-server accounts, and display patterns. Organize actual status and three-step tasks with consistent themes, feedback and recovery; include light/narrow layouts and a before/after gallery.
- Add Apple on-device subtitle translation, partial/complete coverage caches, and original/translated/bilingual exports. Add local SUP image recognition, macOS 26+ WAV speech recognition, and translation handoff; enable result exports only after complete coverage.
- Add original-file Emby/Jellyfin clients with separate accounts, libraries, pagination, search, episodes, tracks, subtitles, chapters, and watch-progress synchronization. CloudDrive2 path mapping remains unavailable.
- Add Blu-ray title selection and playback through libbluray VFS; HDMV menus and BD-J remain research/planning work.
- Separate DSD source rates, decoded PCM, engine output, and system device formats. DoP and Native DSD remain disabled.

- Fix Emby/Jellyfin folders opening playback details and loading whole libraries; add paged folder navigation, breadcrumbs, and authenticated posters while preserving series episode lists.

- Fix Emby session validation failing after sign-in and blocking library loading by checking the authenticated user ID; retain Jellyfin's existing endpoint.

- Coordinate playback reads with chapter previews and next-item preloads: share overlapping ranges, cancel stale work on seek/stop, and retain resources still used by another reader. Diagnostics now include first-frame and rebuffer measurements; the VOD rebuffer experiment remains disabled by default.

- Fix near-black video differences from macOS native color conversion with some single-gamma display ICC profiles. Playback uses a private profile derived from the native response while preserving the system ICC, tone mapping, and window color tag.

- Add Display Test Patterns & Guide with grayscale, near-black, highlight, and color patches from the Window menu and VOD/live color settings. The guide explains system ICC and app tone-mapping scope; professional calibration, iPhone measurement, and ICC/LUT import remain unavailable.

- Show the display mode refresh rate and distinguish unchanged system refresh rate from an unverified QMS chain. Add a development-only cadence probe for seven source rates, keeping host submissions separate from physical panel timing and HDMI negotiation.

- Playback information separates audio codec/profile, requested output, actual PCM/native compressed output, and receiver status. E-AC-3/JOC uses Apple's native renderer with coordinated PCM fallback for rate changes or processing. HDMI/DP attempts require matching formats, exclusivity and actual readback; source labels do not confirm physical receiver or object effects.

- Add optional Dialogue clarity with three strengths and one-click restoration, off by default. Multichannel PCM preserves the center while stereo uses EQ and compression. VOD and live playback share the preference; unsupported layouts, source filters and passthrough retain their original processing with an explanation. Changes fade out and in without changing saved volume. This does not separate speech from music.

- Add automatic, stereo, up-to-5.1 and up-to-7.1 PCM preferences and physical output-device selection, with separate source, output-layout and device-rate diagnostics. Unknown layouts safely downmix; unavailable output falls back or pauses with an explanation. Virtual/aggregate routes remain gated pending validation, and full physical surround/hot-plug acceptance is still outstanding.

- Embed Dolby Vision P5/P8 dynamic reconstruction and P7 FEL enhancement-layer composition in the existing session, with SDR/FP16 EDR and correct chapter previews. Missing required metadata/layers still block incorrect output. Metadata, reconstruction and presentation remain distinct; this does not claim TV Dolby Vision signaling. Retain correct external subtitle attachment after media loads.

- Add a development-only sustained 4K60/AV1 acceptance recorder, separating actual decoding, supply stalls, decoder/render drops and resource trends. Short compatibility checks remain distinct from sustained acceptance; HDR performance still requires physical-display validation.
- Add Auto / SDR tone mapping / HDR (when available) preferences. Auto uses FP16 Metal EDR when source and display permit, with explained SDR fallback. Display changes, detached windows and sleep clear stale status; this machine's sustained HDR check does not cover every display or OS version.
- Apply the current display color profile to SDR video and define HDR10/HLG-to-SDR mapping. On-demand and live playback offer tone-mapping, reference-peak and reset controls with actual runtime color diagnostics.
- Add playback information for on-demand and live video, separating source parameters, actual hardware/software decoding, SDR/HDR presentation and actual audio paths, with redacted diagnostic copy and export.
- Fix direct mode still inheriting a session's proxy for initial requests, streaming reads, and file downloads. Existing clients apply the selected mode to subsequent requests.

### [1.1.4](https://github.com/spudhero/NetVplayer/releases/tag/1.1.4) (2026-10-15)

- Group cloud-drive episodes by their actual share and folder, with collapsible groups and ordering within each group. Previous, next, preloading, and automatic playback stop at the current group's end.
- Add automatic scroll pagination and batch media-folder setup under one NAS connection, preventing duplicate and overlapping scans.
- Add dedicated NAS movie and TV details, cast, file versions, season selection, and precise file resume. Fix wide-window layout, horizontal scrolling, and the right-edge gap.
- Merge TV entries by confirmed metadata identity, offer manual merging, and add library-wide collection, cast, and director filters with intersections and links from details.
- Preserve existing indexes, watch history, manual corrections, and playback fixes from 1.1.3 and earlier. Application build 18; see the [release notes](docs/releases/1.1.4.md).

### [1.1.3](https://github.com/spudhero/NetVplayer/releases/tag/1.1.3) (2026-10-13)

- Prioritize actual source filenames, saved filenames, and media URLs when classifying media. Fix videos with AAC or similar labels being treated as audio when the displayed episode title hides `.mp4`.
- Restore the video transfer profile for UC original playback, avoiding startup timeouts and early transcoding caused by the audio profile. Preserve genuine AAC, FLAC, and other audio playback.
- Retain the 1.1.2 fixes for classroom episodes, UC smart-play HTTP 403, bounded retries, and drive resume recovery.
- Application build 17; existing compatible catalog extension versions remain available. See the [release notes](docs/releases/1.1.3.md).

### [1.1.2](https://github.com/spudhero/NetVplayer/releases/tag/1.1.2) (2026-10-12)

- Preserve Bilibili classroom episodes returned by extensions instead of filtering them as cloud-drive shares, restoring episode selection and playback.
- Fix HTTP 403 for UC personal-drive MP4 smart playback by retaining its own account headers; preserve the working HLS path.
- Exclude rejected saved files from rediscovery, bound failed retries, and discard stale results after switching episodes or titles.
- Preserve the history resume target when original-quality startup times out and switches to a fallback route.
- Fix the Content Sources layout assertion reported on macOS 15.6 and load the TMDB attribution logo from bundled resources. Runtime verification on that OS version remains pending.
- Application build 16; catalog extension versions remain those shipped with application 1.1.1. See the [release notes](docs/releases/1.1.2.md).

### [1.1.1](https://github.com/spudhero/NetVplayer/releases/tag/1.1.1) (2026-10-09)

- Return history, favorites, and search through details and playback to the original page; preserve share searches and use the normal exit path when closing playback errors.
- Recover artwork connections on affected networks with bounded requests, cancellation, and dynamic DNS. Remove duplicate home requests and load independent catalog data concurrently.
- Fix audio request-header compatibility, bounded fallback recovery during original-quality startup/buffering, and manual route messages while retaining the user's selection.
- Deliver classroom categories, filtering, pagination, and other catalog migration fixes; build and publication gates execute behavior checks inside the final signed archives.
- Update Java to 1.1.3, JavaScript to 1.1.2, Python to 1.1.6, and QuickJS to 1.1.2. Configurable Python remains 1.1.0. Application build 15; see the [release notes](docs/releases/1.1.1.md).

### 1.1.0 (2026-10-07)

This release includes the main-branch changes below and uses build 14. See the [release notes](docs/releases/1.1.0.md) for an overview.

#### 2026-10-07

- Release application 1.1.0 (build 14) for Apple Silicon / macOS 14+, together with the signed Sparkle update feed, SBOMs, and SHA-256 checksums. Website downloads and in-app updates point to the new release.
- Publish the latest application shell source to public main, including compatibility, chapter previews, Content Sources, file services, and media libraries. Full public-source regression and distribution gates passed.
- Publish all five signed Provider 1.1.0 bundles—Java, JavaScript, Python, QuickJS catalogs, and configurable Python—to [Distribution](https://github.com/spudhero/NetVplayer-Provider-Distribution/releases) and the official stable index.
- Python catalog 1.1.0 requires application 1.1.0; the other four packages require 1.0.0 or later. Historical compatible versions remain available. The stable application download is 1.1.0.

#### 2026-10-06

- Fix chapter and timeline previews briefly showing a frame from another time after moving the pointer. Display only the requested frame, show loading while it is unavailable, and reject late results for previous positions.
- Keep a valid Guangying home page when optional artwork enrichment fails, restore poster connection compatibility on macOS, reuse working catalog connections, and relay the newly observed HLS route.
- Add AI drama browsing, pagination, search, details, and episode resolution through the playback extension. Support CENC/AES-CTR media with a valid extension-provided key and clear its options when changing media.

#### 2026-10-04

- Prefetch chapter and timeline previews after playback stabilizes, share pending requests and a bounded cache, and display cached frames immediately. Protect playback during low buffering, seeks, and media changes; include localized macOS local-network usage descriptions.

- Centralize drive and NAS transfer policies and background bandwidth decisions while retaining source and MP3/WAV/FLAC read windows. Fix preload cancellation affecting playback, overstated cached ranges, and stale route settings; reuse cached NAS file headers for the next item.
- Increase live buffering and use observed stalls and connection errors for bounded channel recovery. Upgrade optional Xunlei preloads in the background with file-size, disk-space and token-expiry guards; private test builds can require the SDK.
- Correct the HLS/HTTP option layers used for live connection recovery. Use probed containers to keep renamed Quark videos out of small audio transfer windows. Reuse exact Baidu personal-file mappings so saved files remain playable after the original share expires; reopen and transfer the share only when that mapping is unavailable.
- Add bounded parallel ranges and a separate connection pool for Ali original videos within the existing cache budget. Audio and transcoded streams retain their own policies. Real original-stream smoothness remains under validation; this change is unreleased.

- Fix recommendation posters opening search with an empty field and the history/trending page. Fill the title and show search progress and results; switching posters, editing the query and clearing it continue to work.
- Fix search results disappearing after opening a title from another source. Preserve the query, result order and pagination; starting playback from search and closing its restored detail returns to the original results.
- Match the chapter control to the player’s subtitle and audio controls. Show frame previews, names, time ranges and the current chapter in a scrollable panel with previous/next navigation.
- Replace timeline ticks with chapter dots that show previews on hover and seek to exact chapter starts on click. Keep dragging continuous and use a shorter preview card in compact windows. Decode previews separately; failed previews do not block chapter navigation.

#### 2026-10-03

- Match playback completion panels and buttons to the player HUD, including compact windows. Show the actual episode or title poster in the episode drawer.
- Fix black screens for music whose covers are rejected by image-server hotlink protection. Load and decode covers with the detail-page image policy independently of audio transfers, show a music backdrop when unavailable, and cancel old cover requests when changing tracks.
- Store accounts in a local encrypted vault so free ad-hoc updates do not repeatedly request Keychain access. Automatically migrate plaintext sign-ins from public 1.0.12 and remove old copies only after verification; exclude credentials and keys from app exports. Silently import Keychain accounts from later development builds when possible, otherwise ask the affected account to sign in again.
- Apply the current theme to in-app confirmations, history source selection, account authorization, and editor dialogs while preserving cancellation and action descriptions.
- Add visibility buttons to password, Cookie, and Token fields and hide values again when leaving the view or the app becomes inactive. Mark required, optional, and conditional fields, with guidance for guest connections, public folders, and defaults.
- Show and select primary/secondary subtitle tracks directly. Select playback speed and aspect ratio from lists with the current choice marked. Organize playback settings into Playback, Subtitles, Danmaku, and More, with subtitle appearance, position, and timing grouped separately.
- Support previous/next navigation and automatic advancement in music collections using source list order, including mixed MP3, WAV and FLAC files.
- Prevent playback deadlocks when changing volume or mute while rendering audio artwork by submitting runtime audio preferences asynchronously.
- Keep cloud original-file transfers on their selected direct route. Use separate transfer windows for compressed and lossless audio, preload contiguous file headers and reuse cached data to reduce startup waits and buffering caused by insufficient delivery.
- Advance normally after confirmed playback through a short tail following a seek, and retain the last valid position and duration after playback ends.
- Use the visible episode list order for previous/next, automatic advancement and preloading in both video and audio collections, through the final entry. Ascending/descending order stays consistent; filenames, episode numbers, versions and folders no longer create hidden navigation subsets.

#### 2026-10-02

- Fix media library matching across translated titles, original titles, and official aliases. Without a year, only a unique exact title and media type match is selected. Automatic metadata continues to Douban after TMDB misses, ambiguity, or failures; normal Douban pages resume automatically while actual verification remains manual.
- Add direct confirmation and search buttons on posters. Select a candidate and save the correction to associate it; the poster wall, candidate sheet, scrollbars, and progress follow the shared theme.
- Fix hidden directory errors leaking into the library, stale SMB sessions, and NAS playback failures caused by wrapping registered resources in another proxy. Bounded reads and one-chunk prefetch reduce round trips and cancel on exit or seeking.
- Scope credential errors to each account. A failed optional personal TMDB override can fall back to a valid application credential, while NAS account failures remain visible.
- Restore the last valid saved VOD configuration for the same URL before checking for updates in the background. Retry temporary network or TLS handshake failures up to three times after 2, 5 and 10 seconds, retaining saved sites and reporting failures. Persist complete updates with merged external lists for the next load, and cancel stale recovery tasks when switching or removing a source.
- Share ascending/descending order between details and the player. Previous/next navigation, automatic advancement and next-episode preloading follow the selected order, including boundary button states, without changing the current playback position.
- Show the target episode and switching state immediately, without reusing the previous episode's timeline or buffering metrics during preparation. Reject late preloaded results after cancellation or closing. Quark audio requests the personal original file directly, avoiding an unnecessary video-endpoint fallback.
- Fix cloud-drive audio collections incorrectly appearing empty. MP3, FLAC, WAV and other audio files enter share expansion and original-file playback, while images, lyrics sidecars and archives remain excluded.
- Show episode or detail artwork for audio without player-provided artwork, after confirming the media has no video track. Artwork failures do not interrupt audio, and switching media clears the previous image.
- Prevent the ended panel from appearing while automatic next-episode playback waits for preloading. Cancellation and closing reject late transitions; explicit episode labels support series on broad movie shelves, with known upload copies remaining manually selectable.
- Reorganize Data Sources as Content Sources, with same-page groups for Online Content, Cloud Drive Accounts, NAS / Local, and Search & Checks. Quick navigation preserves form input. Explain Xtream, channel lists, and metadata sources; unify themed cards, fields, and adaptive file-location/library dialogs. Distinguish entered, saved, and verified cloud credentials, with matching Chinese and English copy.
- Add primary and secondary subtitles with independent track selection, positions and per-media delays. Text subtitles support font, color, border and background controls; bitmap subtitles expose supported position and scale controls.
- Add opt-in online subtitle search using the user's ASSRT token, with manual downloads and file selection from ZIP archives for either subtitle slot. Encrypt the token locally and exclude it from app exports.
- Add chapter menus, previous/next navigation and timeline markers to regular and compact players. Hide controls when chapters are unavailable and reject stale menus after media changes.
- Recover once from selected startup format errors when a bounded probe identifies undeclared HLS. Resolve player options by source, user, session and transport priority, restore defaults between media, and show redacted option origins.
- Unify redirect behavior for ordinary, streaming, download, extension and file-service requests, isolate cross-origin credentials and preserve method/body semantics. Reject retired content and live-source loading results.
- Add configuration, connection tests, browsing, and playback for WebDAV, AList, OpenList, SMB, and local folders. Encrypt credentials locally and retain local access in system bookmarks. Place refresh beside the source picker, with directory/library refresh and cancellation.
- Add multiple movie, TV, and mixed libraries per file service, local NFO/artwork priority, incremental scans, seasons and movie versions, Automatic/TMDB/Douban/Local Only metadata, and manual corrections. Preserve resume identities, retain indexes after failed scans, and support older backups. Publisher builds provide the TMDB application credential with optional personal overrides; Douban verification pauses matching and opens a normal verification browser.
- Add a persistent live-source picker to Settings and the live player for JSON configurations. Keep configuration and playlist URLs distinct, preserve request headers, and discard stale responses after source switches. Failed sources remain switchable and retryable.
- Fix packaging with the SMB dynamic library, including separate license texts, pinned source archives, dependency records and integrity checks.
- First-time playback extension setup opens Settings → Extension Support and expands advanced diagnostics, with GitHub connectivity guidance before network requests. Each component shows actual download bytes, percentages and installation stages; diagnostics collapse 1.5 seconds after every component is enabled. Failures retain reasons and retry actions, navigation is not repeated, and manual disclosure choices take precedence.
- Scope history and favorites to their source configuration, migrate legacy records only when the source is unambiguous, and prevent delayed saves from recreating history deleted during the same playback session.
- Add per-source search pagination, retries and deduplication. Reuse in-flight searches and bounded, short-lived successful-page caches, with explicit refresh and credential invalidation.
- Share volume and mute preferences between video and live playback. Drive danmaku with the playback clock and support candidate selection, file import, episode bindings and saved offsets.
- Add bounded XMLTV imports, Xtream current/next programme information and an on-demand programme guide. Failed imports retain the previous usable data.
- Correct request ownership for consecutive seeks, long-GOP playback and authorization callbacks. Stale or duplicate authorization results cannot resume a film the user has left.
- Build conservative file episode queues shared by navigation and preloading. Finished playback supports replay from the beginning, manual next episode and incomplete-list retries; automatic advancement waits for a complete list.
- Add timeline time previews to regular and compact players, reset interaction state on focus, size and fullscreen changes, and recover from failed fullscreen transitions.

### [1.0.12](https://github.com/spudhero/NetVplayer/releases/tag/1.0.12) - 2026-09-23

- Category and recommendation results are reused for five minutes, shown immediately with background refresh for up to thirty minutes, and restore consecutive pages for each filter combination. A refresh button retrieves current content on demand.
- Posters now use a dedicated 64 MiB memory cache and 256 MiB seven-day disk cache with request coalescing, bounded downloads, validation, background decoding, and display-sized downsampling.
- Details are cached for ten minutes and prefetched on hover. Signed extensions and local WoGG pages show artwork, metadata, and descriptions first; each cloud-drive route becomes available as its episode expansion completes.
- Federated search runs at most six real Provider operations at once and enforces a hard deadline even when a Provider ignores cancellation. The active, healthier, and faster sources are searched first.
- Settings now reports poster, network, catalog, and detail caches separately. Clear Performance Cache preserves sign-ins, configurations, history, favorites, reports, and Providers; Clear Web Sessions separately removes cookies and website data.
- Playback startup records source, cloud-drive, parsing, proxy, mpv submission, and first valid playback-progress timing while keeping the current video until the next playback specification is ready.

### [1.0.11](https://github.com/spudhero/NetVplayer/releases/tag/1.0.11) - 2026-09-22

- Fixed a CoreAudio crash that could occur on macOS 27 when an audio device was switched or disconnected. The embedded libmpv core now initializes with the stable interleaved-float audio format.
- Playback preparation and catalog loading retry once for timeouts, offline transitions, HTTP 429 responses, and temporary server failures before presenting an error.
- Automatic diagnostics now keep recoverable remote-stream, player, and live-catalog failures as diagnostic steps and create an issue only after all playback recovery routes are exhausted, preventing one incident from becoming several alerts.
- Diagnostic events now include fixed numeric dimensions for failure stage, retry count, HTTP status, network error, cloud provider, and playback route while continuing to exclude accounts, URLs, media titles, and raw error text.

### [1.0.10](https://github.com/spudhero/NetVplayer/releases/tag/1.0.10) - 2026-09-21

- Fixed local builds omitting extension trust configuration and reporting extensions as unavailable. First-install completion is checked against verified local packages, pending upgrades are stored separately, and online update failures no longer block restoration of a saved source with valid extensions.
- A saved VOD source now shows preparation or loading from the first home-screen frame. An incomplete first extension installation blocks source loading and offers retry instead of briefly showing the configure-source prompt.
- Fixed live playback reopening into an empty player after stopping or exiting. Every live-window request now reactivates the session and restores the saved channel and route from the cached guide; the empty-state Open Channel Guide button is no longer blocked by the transparent video gesture layer.
- Videos whose intro-skip position exceeds their actual length now recover from the beginning once; valid starts still load directly at the requested position.
- Extension synchronization errors now reliably show retry guidance, and cloud-drive business failures are no longer mislabeled as error code 200.
- Builds configured with Sentry now enable automatic diagnostics by default, with an off switch in Settings: redacted crash stacks, fixed error codes, bounded diagnostic steps, and 5% sampling of playback startup timing. Credentials, media titles, playback URLs, and full logs are excluded.
- Configuration, source, playback, live, cloud authorization, backup, extension, update, feedback, and embedded-page failures now share one user-facing error map. Messages explain what happened and offer a next step without exposing internal Android, `csp_`, Dex, FongMi, Provider, mpv, WebView, capture, or relay terminology.
- Source and external-resource compatibility now uses product labels such as Compatible, Partially Available, Being Adapted, Source Temporarily Unavailable, Incomplete Configuration, and Unsupported, with a reason and suggested action in Settings. Duplicate Android-runtime report fields, count shortcuts, and parallel status-title mappings were removed while internal compatibility enums and diagnostic events remain intact.
- Installed signed playback extensions now register before the saved source is restored, preventing intermittent classification of supported macOS providers as Android-only while network updates continue in the background.
- Settings now identifies catalog refreshes as background update checks when installed extensions are already usable.
- VOD episodes now load directly at the intro-skip or validated history position and keep the loading state visible until the target frame arrives, avoiding the prolonged black screen caused by loading the beginning and then seeking again. Later seeks on cloud-drive transcode/HLS routes use keyframes to reduce `loading failed` errors.
- Mid-play buffering now displays only its independent activity overlay and no longer opens or pins the title and control bars; player chrome responds only to pointer, click, keyboard, pause, and panel interactions.
- Auto-hiding playback controls only hides the cursor while it remains over the video; the pointer stays visible in other window areas.
- Manual seeks now keep the circular loading state until playback restarts near the target and cache pausing ends, so a frozen previous frame no longer appears idle.
- During a manual seek, stale cache percentages and buffered-time values are cleared. Local cloud-drive streams show bytes actually delivered for this seek and their average transfer speed.
- The circular activity state now distinguishes seeking from mid-play buffering, so reading a target position is not confused with later stalls caused by insufficient stream throughput.
- Fixed an empty-data error when parallel Range streaming mistook a partial cache entry for a complete hit. Quark original-file playback keeps its prior streaming policy after parallel requests showed no throughput gain in the live test.

### [1.0.9](https://github.com/spudhero/NetVplayer/releases/tag/1.0.9) - 2026-09-20

- The version in the sidebar and Settings now marks available app updates. Confirming an update downloads and verifies it in the background, then installs it after the app normally quits.
- Playback prevents the display from idle dimming or sleeping; pausing, ending playback, or quitting restores the system's energy-saving policy.

### [1.0.8](https://github.com/spudhero/NetVplayer/releases/tag/1.0.8) - 2026-09-18

#### Cloud-drive startup and navigation

- UC personal-drive originals now use a minimal safety probe and reuse the resolved saved-file record instead of downloading the same probe data twice before playback.
- MP4 playback reuses completed head ranges after reading tail metadata, avoiding a second download of the startup window on slow UC CDN paths.
- WoGG detail pages expand multiple cloud-drive shares concurrently while preserving the source order of routes and episodes.
- Opening a same-site search result keeps the loaded home catalog, and leaving playback restores the movie detail instead of an empty Recommended page.

### 1.0.7 development milestone - 2026-09-18

The 1.0.7 compatibility work was folded into 1.0.8 and was not published as a separate GitHub Release.

#### macOS 14 and extension compatibility

- The embedded libmpv runtime and its dependencies are produced separately on macOS 14 ARM, preventing macOS 14/15 from receiving libraries built for a newer deployment target.
- Provider sandbox launchers explicitly target macOS 14, allowing the Java compatibility package to download, verify, and activate on supported systems.
- Release checks inspect the actual deployment target of every packaged app binary, dynamic library, and Provider launcher and reject incompatible artifacts.
- Saved data sources restore before background Provider updates finish, with one automatic retry after synchronization when a required component was initially unavailable.
- UC QR confirmation exchanges the official `service_ticket` directly for a validated personal-drive Cookie instead of relying on a one-shot iframe bridge.

See [GitHub Releases](https://github.com/spudhero/NetVplayer/releases) for earlier versions and downloadable artifacts.
