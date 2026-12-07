# OneThingAI 多媒体生成 · WorkBuddy 版

在 WorkBuddy 里用 OneThingAI 生成和修改图片、生成视频。模型列表、设置项和使用方法见主仓库 [onethingai-plugins](https://github.com/eric-tylan/onethingai-plugins)。

本仓库由主仓库自动生成，请不要直接修改。当前版本见 [VERSION](VERSION)。

## 安装（WorkBuddy 桌面版）

不需要另外装 Node.js，没有的话会用 WorkBuddy 自带的。

**1. 下载到电脑**

```
git clone https://github.com/eric-tylan/onethingai-workbuddy $env:USERPROFILE\onethingai-workbuddy
```

或者在仓库页面点 **Code → Download ZIP**，解压到 `C:\Users\<你的用户名>\onethingai-workbuddy`。

**2. 添加连接器**

**专家 · 技能 · 连接器 → 连接器 → 自定义连接器 → 添加 MCP**，填入下面的配置，把 `<你的用户名>` 换成自己的，然后保存：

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

如果已经有其他连接器，只把 `"onethingai": {...}` 这一段加进去。

**3. 上传技能**

**专家 · 技能 · 连接器 → 技能 → 添加技能 → 上传技能**，选择 `skills\onethingai-media-generation.zip`。技能用来让 WorkBuddy 自动判断什么时候用 OneThingAI。不装也能用，但请求里要说"用 OneThingAI"。

**4. 设置 API Key**

新建任务，说**设置 OneThingAI**，然后把 API Key 粘贴到打开的配置文件里，保存。在其他应用里设置过的话，这一步会自动跳过。

## CodeBuddy 命令行

```
/plugin marketplace add eric-tylan/onethingai-workbuddy
/plugin install onethingai-media@onethingai-workbuddy
```

## 更新

- **桌面版**：在文件夹里运行 `git pull`（或重新下载 ZIP），然后重新上传技能包。连接器配置不用改。
- **命令行**：运行 `/plugin marketplace update onethingai-workbuddy`。

## 连接失败怎么办

在 PowerShell 里运行：

```
& "$env:USERPROFILE\onethingai-workbuddy\onethingai-media\start.cmd"
```

- **没有输出、光标停住**：说明启动正常，按 Ctrl+C 退出，再检查连接器配置里的路径（`\` 要写成 `\\`）。
- **显示 `node.exe not found`**：在连接器配置里加一行 `"env": { "ONETHINGAI_NODE": "<node.exe 的完整路径>" }`，指定要用的 Node.js。路径可以用 `where.exe node` 查到。
