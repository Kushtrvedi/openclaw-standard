@echo off
title OpenClaw Master Control
echo [1/3] Terminating old sessions...
taskkill /F /IM node.exe /T 2>NUL
taskkill /F /IM ollama.exe /T 2>NUL

echo [2/3] Starting Ollama (serve mode)...
set "OLLAMA_MODELS=D:\ollama_models"
start /b "" "D:\Ollama\ollama.exe" serve
timeout /t 10 /nobreak

echo [3/3] Starting OpenClaw Gateway...
cd /d "C:\Users\kush_\.openclaw"
start /b "" "C:\nvm4w\nodejs\node.exe" "C:\Users\kush_\AppData\Roaming\npm\node_modules\openclaw\openclaw.mjs" gateway run

echo OpenClaw is now booting in the background.
echo Check your Telegram bot or http://localhost:18790
timeout /t 5
