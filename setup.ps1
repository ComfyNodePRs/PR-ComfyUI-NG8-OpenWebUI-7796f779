# Run once under the Windows account that runs ComfyUI.
$ErrorActionPreference = 'Stop'
$folder = Join-Path $env:LOCALAPPDATA 'NG8-OpenWebUI'
New-Item -ItemType Directory -Force -Path $folder | Out-Null
$url = (Read-Host 'Open WebUI HTTPS base URL including port, without /api').Trim().TrimEnd('/')
$parsed = [Uri]$url
if ($parsed.Scheme -ne 'https' -or !$parsed.Host -or $parsed.UserInfo -or $parsed.Query -or $parsed.Fragment) { throw 'Enter a valid HTTPS base URL.' }
$key = Read-Host 'Open WebUI API key' -AsSecureString
if (!$key.Length) { throw 'Empty key.' }
@{url=$url;key=($key | ConvertFrom-SecureString)} | ConvertTo-Json | Set-Content -Encoding UTF8 (Join-Path $folder 'settings.json')
Write-Host 'Saved local Open WebUI settings.'
