# 把链接发给 Codex，一句话安装芙宁娜皮肤

这套主题支持由 Codex 自动下载和安装。用户只需要把项目地址和下面的提示词发进一个 Codex 任务。

## 可直接复制的提示词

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

## 为什么使用 `--no-launch`

Codex 正在执行安装任务时，如果安装器立刻重启 Codex，当前任务连接会中断。`./install.sh --no-launch` 会完成以下工作：

- 检查 macOS、Codex 应用、代码签名和内置 Node.js 架构。
- 把主题引擎安装到 `~/.codex/codex-dream-skin-studio`。
- 创建启动、验证和恢复三个桌面入口。
- 保留当前 Codex 进程，不在安装过程中重启应用。

安装完成后，用户只需要正常退出当前 Codex，再双击：

```text
Furina Codex.command
```

第一次主题启动后，可以双击 `Furina Codex - Verify.command` 检查实际页面效果。

## 恢复官方外观

把下面这句话发给 Codex 即可：

```text
请按照 Furina-Codex-Skin 仓库说明恢复 Codex 官方外观，不要修改应用包，并在操作后说明清理了哪些主题入口。
```

也可以直接双击桌面的 `Furina Codex - Restore.command`。
