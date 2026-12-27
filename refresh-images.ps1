# 按修改时间重写 images.json：最新文件在前
$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$imgDir = Join-Path $root "images"
$items = Get-ChildItem -LiteralPath $imgDir -Filter *.jpg |
  Sort-Object LastWriteTime -Descending |
  ForEach-Object {
    [ordered]@{
      name  = $_.Name
      mtime = [int64]([DateTimeOffset]$_.LastWriteTimeUtc).ToUnixTimeSeconds()
    }
  }
$json = ($items | ConvertTo-Json -Compress -Depth 3)
if (-not $json.StartsWith("[")) { $json = "[$json]" }
[System.IO.File]::WriteAllText((Join-Path $root "images.json"), $json, [System.Text.UTF8Encoding]::new($false))
Write-Host "updated images.json count=$($items.Count) (newest first)"
