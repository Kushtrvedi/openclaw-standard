@echo off
echo Killing any orphaned Node.js OpenClaw and Ollama processes that might be holding ports...
taskkill /F /IM node.exe /T 2>nul
taskkill /F /IM ollama.exe /T 2>nul
echo Done! Zombies cleared.
timeout /t 3
