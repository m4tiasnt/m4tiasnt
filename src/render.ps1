$ErrorActionPreference = "Stop"
$chrome = "C:\Program Files\Google\Chrome\Application\chrome.exe"
$root = Split-Path -Parent $PSScriptRoot
$profile = Join-Path $env:TEMP "m4tiasnt-readme-chrome"

$targets = @(
  @{ html = "banner.html";         out = "banner.png";         size = "1200,320" },
  @{ html = "linkedin-dark.html";  out = "linkedin-dark.png";  size = "242,38"   },
  @{ html = "linkedin-light.html"; out = "linkedin-light.png"; size = "242,38"   }
)

foreach ($t in $targets) {
  $srcUri = "file:///" + ((Join-Path $PSScriptRoot $t.html) -replace '\\','/')
  $outPath = Join-Path $root "assets\$($t.out)"
  Start-Process -FilePath $chrome -ArgumentList @(
    '--headless=new','--disable-gpu','--no-first-run',
    '--default-background-color=00000000',
    "--user-data-dir=`"$profile`"",
    "--window-size=$($t.size)",
    '--force-device-scale-factor=2',
    '--hide-scrollbars',
    "--screenshot=`"$outPath`"",
    $srcUri
  ) -Wait
  Write-Host "Rendered $outPath"
}