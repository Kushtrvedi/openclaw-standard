Set WshShell = CreateObject("WScript.Shell")
WshShell.Run "cmd /c set PATH=%PATH%;" & WshShell.ExpandEnvironmentStrings("%APPDATA%") & "\npm && openclaw gateway --port 18790", 0, False
