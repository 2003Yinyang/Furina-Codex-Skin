# Furina Codex Skin v1

芙宁娜「白露剧场」Codex macOS 页面外观。以皇家蓝、雾蓝和白色为主色，保留 Codex 原生交互，同时加入分层舞台背景、头部越框人物和完整侧栏视觉。

> 展示截图已脱敏：侧栏、账户、项目、任务和动态标题均为虚构演示内容，不包含作者本机项目或账户信息。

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

## 安装要求

- macOS。
- 已安装并至少启动过一次 Codex 桌面端。
- 官方应用位于 `/Applications/ChatGPT.app`，且代码签名完整。

## 从 Git 安装

仓库为私有项目，需要先登录有权限的 GitHub 账号：

```bash
git clone https://github.com/2003Yinyang/Furina-Codex-Skin.git
cd Furina-Codex-Skin
./install.sh
```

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

## 恢复官方外观

双击 `Restore Codex Appearance.command`，或执行：

```bash
./uninstall.sh
```

恢复流程会删除页面注入、停止监听、恢复保存的外观设置，并清理由本项目创建的桌面入口。

## 声明

本项目不是 OpenAI 官方产品。芙宁娜及相关美术形象的权利归原权利人所有；公开分发或商用前请自行确认授权范围。
