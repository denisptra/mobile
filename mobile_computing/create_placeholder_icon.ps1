# Create placeholder icon script using System.Drawing
Add-Type -AssemblyName System.Drawing

$width = 512
$height = 512
$bmp = New-Object System.Drawing.Bitmap($width, $height)
$g = [System.Drawing.Graphics]::FromImage($bmp)

# Enable anti-aliasing for smooth circles and text
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAlias

# Fill background with Deep Purple
$purpleBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(103, 80, 164))
$g.FillRectangle($purpleBrush, 0, 0, $width, $height)

# Draw a stylized white border circle
$whitePen = New-Object System.Drawing.Pen([System.Drawing.Color]::White, 16)
$g.DrawEllipse($whitePen, 64, 64, 384, 384)

# Draw letter "M" in the center
$font = New-Object System.Drawing.Font("Arial", 160, [System.Drawing.FontStyle]::Bold)
$textBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
$g.DrawString("M", $font, $textBrush, 140, 130)

# Clean up drawing resources
$g.Dispose()

# Ensure destination directory exists
$dir = Join-Path $PSScriptRoot "assets\icon"
if (!(Test-Path $dir)) {
    New-Item -ItemType Directory -Path $dir | Out-Null
    Write-Host "Created directory: assets/icon" -ForegroundColor Gray
}

# Save as PNG
$outputPath = Join-Path $dir "app_icon.png"
$bmp.Save($outputPath, [System.Drawing.Imaging.ImageFormat]::Png)
$bmp.Dispose()

Write-Host "Placeholder launcher icon successfully created at: assets/icon/app_icon.png" -ForegroundColor Green
