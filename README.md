# OneThingAI 多媒体生成 · WorkBuddy 版

用 OneThingAI 在 WorkBuddy 里生成和编辑图片、生成视频（OIM、Gemini、Seedream、Seedance、MiniMax、通义万相）。

当前版本见 [VERSION](VERSION)。本仓库的文件由主仓库 [onethingai-plugins](https://github.com/eric-tylan/onethingai-plugins) 生成，请不要直接修改。

## 仓库里有什么

| 内容 | 用途 |
| --- | --- |
| `onethingai-media/dist/server.cjs` | 连接器（MCP 服务），真正生成图片和视频的部分 |
| `onethingai-media/start.cmd` | Windows 上启动连接器用，会自己找到 node.exe |
| `skills/onethingai-media-generation.zip` | 技能包，可直接在 WorkBuddy 里上传，让它知道什么时候、怎么用连接器 |
| `onethingai-media/` | 完整插件（连接器 + 技能），供 CodeBuddy 命令行或本地插件市场安装 |

## 在 WorkBuddy 桌面版安装（推荐）

不需要另外安装 Node.js：连接器通过 `start.cmd` 启动，它会先找电脑上装的 Node.js（PATH、官方安装包、nvm、Volta、scoop、Chocolatey），找不到时就用 WorkBuddy 自带的那份（`%USERPROFILE%\.workbuddy\binaries\node\versions\...\node.exe`）。

### 第 1 步：把仓库放到电脑上

任选一种：

- 登录 GitHub 后在本仓库页面点 **Code → Download ZIP**，解压到 `C:\Users\<你的用户名>\`，把文件夹改名为 `onethingai-workbuddy`。
- 或者用 git（以后更新方便）：
  ```
  git clone https://github.com/eric-tylan/onethingai-workbuddy $env:USERPROFILE\onethingai-workbuddy
  ```

### 第 2 步：添加连接器

左侧 **专家 · 技能 · 连接器 → 连接器 → 自定义连接器 → 添加 MCP**，在打开的配置里填（把 `<你的用户名>` 换成自己的，例如 `admin`）：

```json
{
  "mcpServers": {
    "onethingai": {
      "command": "cmd",
      "args": ["/c", "C:\\Users\\<你的用户名>\\onethingai-workbuddy\\onethingai-media\\start.cmd"],
      "timeout": 300000
    }
  }
}
```

如果里面已经有别的连接器，只把 `"onethingai": {...}` 这一段加到 `mcpServers` 里。`timeout` 是 5 分钟，视频生成需要等这么久。保存后确认 `onethingai` 已启用。

如果 `start.cmd` 找不到 Node.js，或者你想指定用哪一个，加一个 `env` 写上 `node.exe` 的完整路径（路径见下面“找到 node.exe”）：

```json
      "env": { "ONETHINGAI_NODE": "C:\\Program Files\\nodejs\\node.exe" },
```

### 第 3 步：上传技能

左侧 **专家 · 技能 · 连接器 → 技能 → 添加技能 → 上传技能**，选择 `skills\onethingai-media-generation.zip`。

不装技能也能用，但请求里要说“用 OneThingAI”。

### 第 4 步：设置 API Key

新建任务，说“设置 OneThingAI”。它会创建配置文件并打开，把 API Key 粘贴到 `apiKey` 的引号里保存即可。如果这台电脑以前在 Codex 等应用里设置过，会直接使用已有配置。

然后试试：“生成一张小猫在窗台上晒太阳的图片”。

## 在 CodeBuddy 命令行安装

```
/plugin marketplace add eric-tylan/onethingai-workbuddy
/plugin install onethingai-media@onethingai-workbuddy
/reload-plugins
```

## 更新

- 用 git 的：在 `onethingai-workbuddy` 文件夹里运行 `git pull`，然后重新上传 `skills` 里的技能包（技能有更新时）。连接器路径不变，不用改。
- 用 ZIP 的：重新下载解压，覆盖原文件夹。
- CodeBuddy 命令行：`/plugin marketplace update onethingai-workbuddy`。

## 常见问题

- **连接器显示连接失败**：先检查 `args` 里的路径是否存在，`\` 是否写成了 `\\`。然后在 PowerShell 里手动运行一次：
  ```
  & "$env:USERPROFILE\onethingai-workbuddy\onethingai-media\start.cmd"
  ```
  没有任何输出、光标停住，说明能正常启动（按 Ctrl+C 退出）；如果显示 `node.exe not found`，就是没找到 Node.js，见下一条。
- **找到 node.exe**：在 PowerShell 里运行 `where.exe node` 或 `(Get-Command node).Source`（注意 PowerShell 里的 `where` 是别的命令，要写 `where.exe`）。能显示路径的话，把它填到上面的 `ONETHINGAI_NODE`。如果什么都没有，`start.cmd` 会用 WorkBuddy 自带的 Node.js；仍然报 `node.exe not found` 的话，安装 Node.js 后**重启 WorkBuddy**（它只在启动时读取 PATH），或者用 `Get-ChildItem C:\ -Recurse -Filter node.exe -ErrorAction SilentlyContinue | Select-Object -First 5 FullName` 搜一下。
- **使用说明、设置项和模型列表**：见主仓库的 README。
