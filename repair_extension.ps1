# OpenClaw Extension Repair Script
# Enforces host permissions and port synchronization

$extDir = "C:\Users\kush_\.openclaw\browser\chrome-extension"
$manifestPath = Join-Path $extDir "manifest.json"
$backgroundPath = Join-Path $extDir "background.js"

Write-Host "Checking OpenClaw Extension at $extDir..." -ForegroundColor Cyan

# 1. Patch manifest.json (Host Permissions)
if (Test-Path $manifestPath) {
    Write-Host "Patching manifest.json..."
    $content = Get-Content $manifestPath -Raw | ConvertFrom-Json
    $content.host_permissions = @("<all_urls>")
    $content | ConvertTo-Json -Depth 10 | Set-Content $manifestPath
    Write-Host "manifest.json: <all_urls> enforced." -ForegroundColor Green
}

# 2. Patch background.js (Port & Token Sync)
if (Test-Path $backgroundPath) {
    Write-Host "Patching background.js..."
    $bgContent = Get-Content $backgroundPath
    
    # Replace getRelayPort
    $bgContent = $bgContent -replace 'async function getRelayPort\(\) \{[\s\S]*?\}', "async function getRelayPort() {`n  return 18792;`n}"
    
    # Replace getGatewayToken
    $bgContent = $bgContent -replace 'async function getGatewayToken\(\) \{[\s\S]*?\}', "async function getGatewayToken() {`n  return 'reyou-gateway-2026';`n}"
    
    $bgContent | Set-Content $backgroundPath
    Write-Host "background.js: Port 18792 / Token Sync enforced." -ForegroundColor Green
}

Write-Host "Extension Repair Complete." -ForegroundColor Cyan
