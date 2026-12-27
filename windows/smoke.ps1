# Start the app on the build machine, record the windows that appear and take a screenshot.
param([string]$App, [string]$Out)
Add-Type -AssemblyName System.Windows.Forms, System.Drawing
New-Item -ItemType Directory -Force $Out | Out-Null
$sample = (Resolve-Path "$PSScriptRoot\sample.pdf").Path
foreach ($name in "KRYOFFICE", "KRY Writer", "KRY Sheets", "KRY Slides", "KRY PDF") {
  $opt = @{ FilePath = "$App\$name.exe"; WorkingDirectory = $env:TEMP }
  if ($name -eq "KRY PDF") { $opt.ArgumentList = "`"$sample`"" }
  Start-Process @opt
  Start-Sleep -Seconds 45
  "== $name" | Add-Content "$Out\smoke.txt"
  Get-Process editors*, "KRY*" -ErrorAction SilentlyContinue |
    ForEach-Object { "{0} pid={1} title='{2}'" -f $_.ProcessName, $_.Id, $_.MainWindowTitle } | Add-Content "$Out\smoke.txt"
  $b = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
  $bmp = New-Object System.Drawing.Bitmap $b.Width, $b.Height
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.CopyFromScreen($b.Location, [System.Drawing.Point]::Empty, $b.Size)
  $bmp.Save("$Out\$name.png")
  Get-Process editors* -ErrorAction SilentlyContinue | Stop-Process -Force
  Start-Sleep -Seconds 5
}
