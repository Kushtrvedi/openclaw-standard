# OpenClaw - Standardized Setup (v2026.3.2)

This repository contains a standardized, self-healing configuration and startup environment for **OpenClaw**. It is optimized for 24/7 stability within an Antigravity/Gemini reasoning context.

## 🚀 Features

- **Port Normalization**: Standardized on Port `18789` (Gateway) and `18792` (Browser Relay).
- **Self-Healing Extension**: Automated repair script ensures the Chrome extension always has correct permissions and port synchronization.
- **Safe Launch**: A master startup script (`launch_safe.bat`) that handles process cleanup, repair, and initialization in one click.
- **Relaxed Security**: Tuned rate-limiters (100 attempts/min) to prevent loopback lockouts during setup.

## 📂 Repository Structure

- `browser/chrome-extension/`: The patched Chrome extension source code.
- `launch_safe.bat`: The master Windows startup script.
- `repair_extension.ps1`: The PowerShell backend for the self-healing extension.
- `openclaw.example.json`: A sanitized template of the `openclaw.json` configuration.

## ⚙️ Setup Instructions

1. **Clone this repo**:
   ```bash
   git clone <repo-url> C:\Users\kush_\.openclaw
   ```

2. **Configure your tokens**:
   - Copy `openclaw.example.json` to `openclaw.json`.
   - Fill in your `botToken` and `gatewayToken`.

3. **Install OpenClaw**:
   ```bash
   npm install -g openclaw@2026.3.2
   ```

4. **Run Safe Launch**:
   - Execute `launch_safe.bat`.
   - Link the browser extension in Chrome (`Load unpacked` -> `C:\Users\kush_\.openclaw\browser\chrome-extension`).

## 🛠️ Maintenance

To keep the system running, simply use `launch_safe.bat`. It will automatically re-apply the necessary patches on every boot.

---
*Optimized for Reyou OS and Antigravity Agentic Framework.*
