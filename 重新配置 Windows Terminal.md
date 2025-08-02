# 重新配置 Windows Terminal

## 重置配置

在“运行”对话框输入 `wt` 打开 Windows Terminal，按 <kbd>Ctrl+,</kbd> 打开设置，点击左下角“打开 JSON 文件”按钮，删除 JSON 文件中全部内容并保存关闭。再关闭全部 Windows Terminal，然后重新打开一个 Windows Terminal。

重新配置后，全部的 Profile 会被自动识别。

## 更改配置

按上面方法打开 JSON 文件，按下面内容修改。

### 鼠标自动选择文本；默认打开 git-bash

```json
"copyOnSelect": true,
"defaultProfile": "{2ece5bfe-50ed-5f3a-ab87-5cd4baafed2b}",
```

### 默认配置：黑色主题，字体字号，自动父目录

修改 profiles/defaults 内容

```json
{
    "colorScheme": "Dark+",
    "font":
    {
        "face": "Hack Nerd Font Mono",
        "size": 11
    },
    "startingDirectory": null
}
```

### 增加 CSharpREPL 终端；CMD管理员；PowerShell管理员

在 profiles/list 列表中增加

```json
{
    "commandline": "csharprepl",
    "guid": "{bff3df73-b835-4e8d-b17f-462da77eda1d}",
    "hidden": false,
    "icon": "ms-appx:///ProfileIcons/pwsh.png",
    "name": "C# REPL"
},
{
    "commandline": "%SystemRoot%\\System32\\cmd.exe",
    "elevate": true,
    "guid": "{f6c0d349-494e-4e1b-bf4b-f6e18cb105c5}",
    "hidden": false,
    "icon": "ms-appx:///ProfileIcons/{0caa0dad-35be-5f56-a8ff-afceeeaa6101}.png",
    "name": "\u547d\u4ee4\u63d0\u793a\u7b26 (Admin)"
},
{
    "commandline": "\"C:\\Program Files\\PowerShell\\7\\pwsh.exe\"",
    "elevate": true,
    "guid": "{a1034ca4-665b-4e6b-a3fe-943ea64f5723}",
    "hidden": false,
    "icon": "ms-appx:///ProfileIcons/pwsh.png",
    "name": "PowerShell (Admin)"
},
```

可以重新调整列表中的顺序，或隐藏一些终端项 `"hidden": true`。

最后保存关闭 JSON 文件。
