# Start the app on the build machine, record the windows that appear and take a screenshot.
param([string]$App, [string]$Out)
Add-Type -AssemblyName System.Windows.Forms, System.Drawing
New-Item -ItemType Directory -Force $Out | Out-Null
foreach ($name in "KRYOFFICE", "KRY Writer") {
  Start-Process -FilePath "$App\$name.exe" -WorkingDirectory $App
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
