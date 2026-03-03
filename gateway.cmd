@echo off
rem OpenClaw Gateway (v2026.2.26)
set "HOME=C:\Users\kush_"
set "TMPDIR=C:\Users\kush_\AppData\Local\Temp"
set "PATH=C:\Users\kush_\.local\bin;C:\Users\kush_\AppData\Local\cloud-code\installer\google-cloud-sdk\bin;C:\Program Files\glzr.io\GlazeWM\\cli;C:\Program Files\Microsoft\jdk-17.0.17.10-hotspot\bin;C:\Program Files\Python311\Scripts\;C:\Program Files\Python311\;C:\Python314\Scripts\;C:\Python314\;C:\WINDOWS\system32;C:\WINDOWS;C:\WINDOWS\System32\Wbem;C:\WINDOWS\System32\WindowsPowerShell\v1.0\;C:\WINDOWS\System32\OpenSSH\;C:\ProgramData\chocolatey\bin;C:\Program Files\Go\bin;C:\Program Files (x86)\cloudflared\;D:\Git\cmd;C:\Program Files\dotnet\;%%NVM_HOME%%;C:\Program Files\nodejs;C:\Program Files\GitHub CLI\;C:\Program Files\nodejs\;C:\Users\kush_\AppData\Local\nvm;C:\Users\kush_\.cargo\bin;C:\Users\kush_\AppData\Local\Programs\Python\Python312\Scripts\;C:\Users\kush_\AppData\Local\Programs\Python\Python312\;C:\Users\kush_\AppData\Local\Microsoft\WindowsApps;C:\Users\kush_\AppData\Local\Programs\Microsoft VS Code\bin;C:\Users\kush_\AppData\Local\Python\b;D:\Ollama;C:\Users\kush_\AppData\Roaming\npm;c:\Users\kush_\.antigravity\extensions\vscjava.vscode-java-debug-0.58.5-universal\bundled\scripts\noConfigScripts"
set "OPENCLAW_GATEWAY_PORT=18790"
set "OPENCLAW_GATEWAY_TOKEN=new-test-token-123"
set "OPENCLAW_SYSTEMD_UNIT=openclaw-gateway.service"
set "OPENCLAW_SERVICE_MARKER=openclaw"
set "OPENCLAW_SERVICE_KIND=gateway"
set "OPENCLAW_SERVICE_VERSION=2026.2.26"
"C:\Program Files\nodejs\node.exe" C:\Users\kush_\AppData\Roaming\npm\node_modules\openclaw\dist\index.js gateway --port 18790
