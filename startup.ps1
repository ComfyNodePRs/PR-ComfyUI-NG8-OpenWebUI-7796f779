& {
    $ErrorActionPreference = 'Stop'
    $file = Join-Path $env:LOCALAPPDATA 'NG8-OpenWebUI\settings.json'
    $cfg = Get-Content -Raw $file | ConvertFrom-Json
    $secret = ConvertTo-SecureString $cfg.key
    $env:OPENWEBUI_URL = $cfg.url
    $env:OPENWEBUI_API_KEY = [System.Net.NetworkCredential]::new('', $secret).Password
}
