$ErrorActionPreference = 'Stop'

Set-Location -LiteralPath (Split-Path -Parent $MyInvocation.MyCommand.Path)

function Read-Raw([string]$p) {
  Get-Content -LiteralPath $p -Raw
}

function Escape-InlineScript([string]$s) {
  # 防止内联脚本里出现 </script> 导致提前闭合
  return ($s -replace '</script', '<\/script')
}

$out = Join-Path (Get-Location) 'aliued.html'
if (Test-Path -LiteralPath $out) {
  Remove-Item -LiteralPath $out -Force
}

# ---- Head (static) ----
$headLines = @(
  '<!doctype html>',
  '<html lang="zh-CN">',
  '<head>',
  '  <meta charset="utf-8" />',
  '  <meta http-equiv="X-UA-Compatible" content="IE=edge" />',
  '  <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />',
  '  <title>Alibaba.com Design - AliUED</title>',
  '  <meta name="description" content="Alibaba.com Design (AliUED)" />',
  '  <meta name="keywords" content="Alibaba.com Design ACD" />',
  '  <meta property="og:title" content="Alibaba.com Design - AliUED" />',
  '  <meta property="og:type" content="website" />',
  '  <meta property="og:description" content="Alibaba.com Design (AliUED)" />',
  '  <meta property="og:url" content="https://www.aliued.com/" />',
  '  <meta property="og:image" content="//img.alicdn.com/imgextra/i3/O1CN018F0ThB1o1cbsOAC7C_!!6000000005165-2-tps-307-308.png" />',
  '  <link rel="shortcut icon" href="https://s.alicdn.com/@img/imgextra/i3/O1CN01pRX0aE1Gpow3RS9Zv_!!6000000000672-2-tps-296-296.png" type="image/x-icon" />',
  '',
  '  <style>',
  '  /* ===== web_css.css (extracted) ===== */'
)

Set-Content -LiteralPath $out -Value $headLines -Encoding utf8

# ---- CSS blocks ----
Add-Content -LiteralPath $out -Value (Read-Raw '.\web_css.css') -Encoding utf8

Add-Content -LiteralPath $out -Value @(
  '  </style>',
  '',
  '  <style>',
  '  /* ===== @alife/crated-seller index.css ===== */'
) -Encoding utf8
Add-Content -LiteralPath $out -Value (Read-Raw '.\g.alicdn.com_code_npm__alife_crated-seller_1.3.0_index.css') -Encoding utf8

Add-Content -LiteralPath $out -Value @(
  '  </style>',
  '',
  '  <style>',
  '  /* ===== onetouch home.css ===== */'
) -Encoding utf8
Add-Content -LiteralPath $out -Value (Read-Raw '.\onetouch.alibaba.com_lowcode-apps_acdaliued_home.css') -Encoding utf8

Add-Content -LiteralPath $out -Value @(
  '  </style>',
  '',
  '  <style>',
  '    html, body { height: 100%; }',
  '    body { margin: 0; background: var(--color-fill1-1, #f8f8f8); }',
  '  </style>',
  '</head>',
  '<body data-spm="">',
  '  <div id="root"></div>',
  ''
) -Encoding utf8

# ---- JS blocks (inline) ----
$jsFiles = @(
  '.\s.alicdn.com__p_polyfill.min.js',
  '.\s.alicdn.com__g_code_lib_moment.js_2.29.3_moment.min.js',
  '.\s.alicdn.com__g_code_lib_react_16.13.1_umd_react.production.min.js',
  '.\s.alicdn.com__g_code_lib_react-dom_16.13.1_umd_react-dom.production.min.js',
  '.\g.alicdn.com_code_lib_alifd__next_1.25.12_next.min.js',
  '.\onetouch.alibaba.com_lowcode-apps_acdaliued_home.js'
)

foreach ($f in $jsFiles) {
  Add-Content -LiteralPath $out -Value '  <script>' -Encoding utf8
  Add-Content -LiteralPath $out -Value (Escape-InlineScript (Read-Raw $f)) -Encoding utf8
  Add-Content -LiteralPath $out -Value '  </script>' -Encoding utf8
}

Add-Content -LiteralPath $out -Value @(
  '</body>',
  '</html>',
  ''
) -Encoding utf8

Get-Item -LiteralPath $out | Select-Object Name, Length


