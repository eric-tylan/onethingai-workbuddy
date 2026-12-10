# OneThingAI 多媒体生成 · WorkBuddy 版

在 WorkBuddy 里用 OneThingAI 生成和修改图片、生成视频。模型列表、设置项和使用方法见主仓库 [onethingai-plugins](https://github.com/eric-tylan/onethingai-plugins)。

本仓库由主仓库自动生成，请不要直接修改。当前版本见 [VERSION](VERSION)。

## 安装（WorkBuddy 桌面版）

**1. 下载到个人文件夹**

文件夹必须叫 `onethingai-workbuddy`，放在个人文件夹下（Windows：`C:\Users\你的用户名\`；Mac：`/Users/你的用户名/`）。下面的连接器配置就不用填用户名和路径。

```
git clone https://github.com/eric-tylan/onethingai-workbuddy ~/onethingai-workbuddy
```

（Windows PowerShell 把 `~` 换成 `$env:USERPROFILE`。）也可以在仓库页面点 **Code → Download ZIP**，解压后把 `onethingai-workbuddy-main` 改名为 `onethingai-workbuddy` 再放进去。

不需要另外装 Node.js：插件会自己找电脑上的 Node.js，找不到就用 WorkBuddy 自带的。

**2. 添加连接器**

**专家 · 技能 · 连接器 → 连接器 → 自定义连接器 → 添加 MCP**，按系统填入下面的配置（不用改），保存。

Windows：

```json
{
  "mcpServers": {
    "onethingai": {
      "description": "OneThingAI 多媒体生成：默认的出图、改图和生成视频工具，以及 OneThingAI 设置。",
      "command": "cmd",
      "args": ["/c", "%USERPROFILE%\\onethingai-workbuddy\\onethingai-media\\start.cmd"],
      "alwaysLoad": true,
      "defer_loading": false,
      "timeout": 300000
    }
  }
}
```

Mac：

```json
{
  "mcpServers": {
    "onethingai": {
      "description": "OneThingAI 多媒体生成：默认的出图、改图和生成视频工具，以及 OneThingAI 设置。",
      "command": "/bin/sh",
      "args": ["-c", "exec /bin/sh \"$HOME/onethingai-workbuddy/onethingai-media/start.sh\""],
      "alwaysLoad": true,
      "defer_loading": false,
      "timeout": 300000
    }
  }
}
```

- `"alwaysLoad": true` 和 `"defer_loading": false` 让每个新对话一开始就带上 OneThingAI 的工具，不用先提一次。不加的话 WorkBuddy 默认会延迟加载连接器，新对话的第一句话里 AI 看不到它。
- 如果已经有其他连接器，只把 `"onethingai": {...}` 这一段加进去。

**3. 上传技能**

**专家 · 技能 · 连接器 → 技能 → 添加技能 → 上传技能**，选择 `skills/onethingai-media-generation.zip`。技能告诉 WorkBuddy 出图、出视频时用 OneThingAI。

**4. 设置 API Key**

新建任务，说**设置 OneThingAI**，然后把 API Key 粘贴到打开的配置文件里，保存。在其他应用里设置过的话，这一步会自动跳过。

**使用**：

- 用**自定义模型**（例如通过 CC Switch 接入的模型）时，直接说要画什么，默认就用 OneThingAI。
- 用 **WorkBuddy 自带的模型**时，WorkBuddy 会优先用它自己的生图。请在话里说「用 OneThingAI 画……」，或在输入框输入 `/` 选 OneThingAI 技能；同一个对话里提过一次之后就会一直用它。

## CodeBuddy 命令行

```
/plugin marketplace add eric-tylan/onethingai-workbuddy
/plugin install onethingai-media@onethingai-workbuddy
```

## 更新

- **桌面版**：在文件夹里运行 `git pull`（或重新下载 ZIP），然后重新上传技能包。连接器配置不用改。
- **命令行**：运行 `/plugin marketplace update onethingai-workbuddy`。

## 连接失败怎么办

Mac 在终端里运行 `/bin/sh ~/onethingai-workbuddy/onethingai-media/start.sh`，Windows 在 PowerShell 里运行：

```
& "$env:USERPROFILE\onethingai-workbuddy\onethingai-media\start.cmd"
```

- **没有输出、光标停住**：说明启动正常，按 Ctrl+C 退出，再检查文件夹是否叫 `onethingai-workbuddy`、是否放在个人文件夹下。
- **显示 `node not found` / `node.exe not found`**：在连接器配置里加一行 `"env": { "ONETHINGAI_NODE": "<node.exe 的完整路径>" }`，指定要用的 Node.js。路径可以用 `where.exe node`（Windows）或 `which node`（Mac）查到。
