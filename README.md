# Furina Codex Skin v1

一套为 Codex macOS 桌面端设计的芙宁娜「白露剧场」页面外观。

它不是单张壁纸，也不是悬浮宠物，而是一套覆盖首页、任务页、插件页、顶栏、侧栏与输入区的完整主题：以皇家蓝为视觉主色，雾蓝和白色承担阅读层；角色、舞台和界面分别成层，既保留芙宁娜的存在感，也不牺牲 Codex 原有的信息密度与交互。

> 展示截图已脱敏：侧栏、账户、项目、任务和动态标题均为虚构演示内容，不包含作者本机项目或账户信息。

## 为什么做这套主题

很多 Codex 换肤方案很有视觉冲击力，但真正长时间使用时，常见的问题也很明显：背景抢字、人物太小、页面过白、侧栏与内容区割裂，或者为了装饰改变了原生按钮的位置。

「白露剧场」围绕三个目标反复调整：

- **人物是主角，但不遮挡功能。** 首页使用独立透明人物层，允许头部越出舞台边框；任务页则主动降低人物透明度，让阅读优先。
- **蓝色建立整体，白色负责承载内容。** 顶栏、侧栏和折叠后的底层统一为深蓝；正文、卡片和输入框使用有层次的浅色表面，避免整页苍白。
- **所有原生入口都留在原位。** 四个首页入口、项目选择、模型选择、语音、发送、插件安装等功能仍由 Codex 自己渲染和响应。

## 页面覆盖

| 页面或区域 | 当前效果 |
| --- | --- |
| 首页 | 分层舞台、越框人物、四张放大入口卡片、完整输入框 |
| 任务详情 | 低干扰人物背景、浅色阅读层、深蓝代码块和固定输入区 |
| 插件页面 | 保留搜索、分类、插件列表和安装操作，背景弱化以保证辨识度 |
| 顶栏与侧栏 | 深蓝连续底色、清晰选中态，展开与折叠状态均覆盖 |
| 弹窗与菜单 | 保持原生层级和可读性，不让人物或背景压住浮层 |

## 整体效果

![脱敏后的 Codex 首页全景](docs/preview.png)

首页人物采用独立透明前景层：帽饰与头部越出封面上沿，人物下端与封面底边对齐；四张入口卡片仍是 Codex 原生按钮，可以正常点击。

## 首页主视觉与四个入口

![首页主视觉与入口卡片近景](docs/home-hero.png)

| 区域 | 设计处理 |
| --- | --- |
| 顶栏 | 固定深蓝渐变，保持前进、后退和窗口按钮清晰可见 |
| 主视觉 | 左侧深色信息区，右侧芙宁娜人物，背景使用枫丹舞台建筑 |
| 人物层 | 透明 PNG 独立注入，不与背景人物重叠，支持越框显示 |
| 入口卡片 | 四张蓝白原生卡片，分别对应探索、构建、审查和修复 |
| 输入框 | 保留原始宽度、项目选择、模型选择、语音和发送操作 |

## 侧栏细节

<p align="center">
  <img src="docs/sidebar.png" alt="使用虚构演示数据的蓝色侧栏" width="320">
</p>

- 蓝色由上至下逐渐加深，与顶栏和页面底层连续衔接。
- 原生导航、项目层级、任务列表和账户区域的位置保持不变。
- 侧栏折叠后，底层仍为深蓝色，不会露出突兀白底。

## 任务详情页

![使用虚构对话内容的任务详情页](docs/task-page.png)

这张图展示任务页的真实主题层级；任务标题、用户问题、回答、代码和输入框文字均为虚构演示内容：

- 左侧人物和右侧建筑作为低权重页面背景存在，不单独占用内容空间。
- 正文卡片使用高不透明浅色阅读表面，避免背景影响长文阅读。
- 代码块使用深蓝不透明底色，与白蓝页面形成明确层级。
- 输入框固定在底部，宽度与正文列对齐。

## 插件页面

![侧栏使用演示数据的插件页面](docs/plugins-page.png)

插件页保留了原生搜索、已安装插件、公开插件列表和创建入口。背景透明度进一步降低，确保插件名称、说明和安装按钮能够清楚辨认。

## 分层视觉素材

### 空舞台背景

人物与舞台被拆成两个资源，避免背景里再出现第二个人物。

![枫丹空舞台背景](assets/portal-stage-v1.png)

### 透明人物前景

透明人物层负责尺寸、位置、阴影和越框效果。PNG 周围没有场景底色。

<p align="center">
  <img src="assets/portal-character-v1.png" alt="透明背景的芙宁娜人物前景" width="760">
</p>

### 任务页面背景

任务页使用独立的低干扰背景，正文区域叠加浅色阅读层，降低图片透明度并保证文字、代码和差异内容清晰。

![任务页面使用的低干扰背景](assets/task-background.png)

### 四个入口图标

<table>
  <tr>
    <td align="center"><img src="assets/card-explore.png" width="150"><br>探索代码</td>
    <td align="center"><img src="assets/card-build.png" width="150"><br>构建功能</td>
    <td align="center"><img src="assets/card-review.png" width="150"><br>审查代码</td>
    <td align="center"><img src="assets/card-fix.png" width="150"><br>修复问题</td>
  </tr>
</table>

## 功能与安全边界

- 保留 Codex 原生侧栏、顶栏、输入框、菜单、弹窗和交互。
- 支持首页、任务页、侧栏展开与折叠状态。
- CDP 仅监听 `127.0.0.1:9341`，拒绝局域网和公网地址。
- 不修改 `/Applications/ChatGPT.app`、`app.asar`、API Key 或代码签名。
- 注入监听会在页面刷新后重新应用主题。
- 可以随时停止监听并恢复 Codex 原始外观。
- 支持 Apple Silicon 与 Intel Mac；安装时自动检查 Codex 自带 Node.js 的架构和签名。

## 它是怎样工作的

启动器只在本机回环地址为 Codex 打开开发者工具入口，监听器随后把 CSS、JavaScript 和主题图片注入正在运行的页面。页面重新加载或切换后会自动重新应用外观。

整个过程不替换应用包、不修改代码签名，也不读取 API Key。停止监听并重新启动 Codex，即可回到官方界面。

## 安装要求

- macOS。
- 已安装并至少启动过一次 Codex 桌面端。
- 官方应用位于 `/Applications/ChatGPT.app`，且代码签名完整。

## 推荐：直接交给 Codex 安装

不熟悉 Git 或终端时，直接把下面这段话复制给 Codex：

```text
请帮我安装这个 Codex 皮肤：
https://github.com/2003Yinyang/Furina-Codex-Skin

请检查仓库说明与安装脚本，完成以下操作：
1. 确认当前是 macOS，且 /Applications/ChatGPT.app 存在。
2. 克隆或更新仓库。
3. 在仓库目录执行 ./install.sh --no-launch，安装时不要重启或强制结束当前 Codex。
4. 安装完成后运行 ~/.codex/codex-dream-skin-studio/scripts/doctor-macos.sh 做静态检查。
5. 告诉我正常退出当前 Codex，然后双击桌面的 Furina Codex.command 启动主题。
6. 不要修改 ChatGPT.app、app.asar、代码签名或 API Key。
```

Codex 会完成下载、安装和静态检查。由于它不能在保留当前任务连接的同时重启自身，最后仍需你正常退出一次 Codex，再双击桌面的主题启动器。完整的 AI 安装说明见 [`INSTALL_WITH_CODEX.md`](INSTALL_WITH_CODEX.md)。

## 从 Git 安装

仓库为公开项目，可以直接克隆：

```bash
git clone https://github.com/2003Yinyang/Furina-Codex-Skin.git
cd Furina-Codex-Skin
./install.sh
```

如果安装命令正由当前 Codex 任务执行，请使用：

```bash
./install.sh --no-launch
```

它会完成安装并创建桌面入口，但不会在任务过程中重启 Codex。

也可以下载 [v1.0.0 Release](https://github.com/2003Yinyang/Furina-Codex-Skin/releases/tag/v1.0.0)，解压后双击：

```text
Install Furina Codex Skin.command
```

安装器会把运行引擎复制到：

```text
~/.codex/codex-dream-skin-studio
```

并在桌面生成三个受管理入口：

```text
Furina Codex.command
Furina Codex - Verify.command
Furina Codex - Restore.command
```

如果 Codex 已经以普通方式运行，安装器会提示正常退出后再启用本机调试端口，不会直接强制结束进程。

安装完成后，日常请从桌面的 `Furina Codex.command` 启动。直接点击系统里的 Codex 图标不会带上本机调试入口，因此主题不会出现；这不代表安装丢失。

## 常用命令

```bash
./install.sh      # 安装或升级，并启动主题版 Codex
./verify.sh       # 检查主题、侧栏、顶栏、输入框和页面溢出
./uninstall.sh    # 停止监听、恢复原始外观并清理桌面入口
```

手动检查运行状态：

```bash
~/.codex/codex-dream-skin-studio/scripts/status-dream-skin-macos.sh
~/.codex/codex-dream-skin-studio/scripts/doctor-macos.sh --require-live
```

## 项目结构

```text
Furina-Codex-Skin/
├── assets/                 # CSS、注入脚本与全部主题图片
├── docs/                   # 已脱敏的展示截图
├── scripts/                # 安装、启动、验证、恢复和打包逻辑
├── tests/                  # 语法、载荷、配置、签名与恢复测试
├── install.sh              # Git 安装入口
├── verify.sh               # 快速验收入口
└── uninstall.sh            # 完整恢复入口
```

## 测试与打包

```bash
./tests/run-tests.sh
./scripts/build-release.sh --skip-tests
```

发布包位于 `release/Furina-Codex-Skin-v1.0.0.zip`，同时生成 SHA-256 校验文件。正式发布前应先执行完整测试；`--skip-tests` 仅用于已经完成同一次源码验证后的重复打包。

## 常见问题

### 第二天打开后没有主题

请使用桌面的 `Furina Codex.command`，不要直接从 Dock 或“应用程序”目录启动普通 Codex。若仍未出现，先运行 `Furina Codex - Verify.command` 查看本机监听器和页面注入状态。

### 顶栏、侧栏或某个页面突然恢复原样

Codex 更新后，页面结构可能发生变化。先重新执行 `./install.sh` 更新本机副本，再执行 `./verify.sh`。如果仍有局部失效，请附上已脱敏截图和 Codex 版本号反馈。

### 侧栏折叠后出现白色断层

当前 v1 已把应用底层、顶栏和折叠后的侧栏区域统一为深蓝。若仍看到白底，通常是旧的监听进程仍在运行；完整退出 Codex，再从主题启动器重新打开即可。

### 会不会影响 Codex 升级

主题不修改应用包，因此不会阻止官方升级。升级可能改变 DOM 结构，使个别选择器暂时失效，但执行恢复脚本始终可以回到官方外观。

## 展示图与隐私

- `docs/` 中的界面截图全部使用虚构的账户名、项目名、任务标题和对话内容。
- 截图不包含本机目录、私人仓库名称、真实聊天、令牌或账号标识。
- 发布新截图前，应再次检查侧栏、标题栏、输入框、账户区和系统菜单栏。
- `assets/` 是主题运行素材；`docs/` 是展示素材，两者用途分离。

## 恢复官方外观

双击 `Restore Codex Appearance.command`，或执行：

```bash
./uninstall.sh
```

恢复流程会删除页面注入、停止监听、恢复保存的外观设置，并清理由本项目创建的桌面入口。

## 声明

本项目不是 OpenAI 官方产品，也未获得 OpenAI、HoYoverse 或相关权利人的背书。Codex、芙宁娜及相关名称与美术形象的权利归各自权利人所有；公开分发或商用前请自行确认授权范围。
