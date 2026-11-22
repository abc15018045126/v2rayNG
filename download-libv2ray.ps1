param(
    [string]$Version = "v0.0.1"
)

$ErrorActionPreference = "Stop"
$url = "https://github.com/abc15018045126/AndroidLibXrayLite-rs/releases/download/$Version/libv2ray.aar"
$destDir = Join-Path $PSScriptRoot "v2rayNG-2.3.15\V2rayNG\app\libs"
$destFile = Join-Path $destDir "libv2ray.aar"

New-Item -ItemType Directory -Force -Path $destDir | Out-Null
Write-Host "Downloading $url -> $destFile ..."
Invoke-WebRequest -Uri $url -OutFile $destFile
$sizeMB = [math]::Round((Get-Item $destFile).Length / 1MB, 2)
Write-Host "Done: $destFile ($sizeMB MB)"
