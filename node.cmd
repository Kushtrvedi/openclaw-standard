@echo off
rem OpenClaw Node Host (v2026.2.26)
set "HOME=C:\Users\kush_"
set "TMPDIR=C:\Users\kush_\AppData\Local\Temp"
set "PATH=C:\Users\kush_\.local\bin;C:\Users\kush_\AppData\Local\cloud-code\installer\google-cloud-sdk\bin;C:\Program Files\glzr.io\GlazeWM\\cli;C:\Program Files\Microsoft\jdk-17.0.17.10-hotspot\bin;C:\Program Files\Python311\Scripts\;C:\Program Files\Python311\;C:\Python314\Scripts\;C:\Python314\;C:\WINDOWS\system32;C:\WINDOWS;C:\WINDOWS\System32\Wbem;C:\WINDOWS\System32\WindowsPowerShell\v1.0\;C:\WINDOWS\System32\OpenSSH\;C:\ProgramData\chocolatey\bin;C:\Program Files\Go\bin;C:\Program Files (x86)\cloudflared\;D:\Git\cmd;C:\Program Files\dotnet\;%%NVM_HOME%%;C:\Program Files\nodejs;C:\Program Files\GitHub CLI\;C:\Program Files\nodejs\;C:\Users\kush_\AppData\Local\nvm;C:\Users\kush_\.cargo\bin;C:\Users\kush_\AppData\Local\Programs\Python\Python312\Scripts\;C:\Users\kush_\AppData\Local\Programs\Python\Python312\;C:\Users\kush_\AppData\Local\Microsoft\WindowsApps;C:\Users\kush_\AppData\Local\Programs\Microsoft VS Code\bin;C:\Users\kush_\AppData\Local\Python\b;D:\Ollama;C:\Users\kush_\AppData\Roaming\npm;C:\Users\kush_\AppData\Local\Google\Cloud SDK\google-cloud-sdk\bin;C:\Program Files (x86)\Google\Cloud SDK\google-cloud-sdk\bin;C:\Program Files\Google\Cloud SDK\google-cloud-sdk\bin"
set "OPENCLAW_LAUNCHD_LABEL=ai.openclaw.node"
set "OPENCLAW_SYSTEMD_UNIT=openclaw-node"
set "OPENCLAW_WINDOWS_TASK_NAME=OpenClaw Node"
set "OPENCLAW_TASK_SCRIPT_NAME=node.cmd"
set "OPENCLAW_LOG_PREFIX=node"
set "OPENCLAW_SERVICE_MARKER=openclaw"
set "OPENCLAW_SERVICE_KIND=node"
set "OPENCLAW_SERVICE_VERSION=2026.2.26"
"C:\Program Files\nodejs\node.exe" C:\Users\kush_\AppData\Roaming\npm\node_modules\openclaw\dist\index.js node run --host 127.0.0.1 --port 18789
