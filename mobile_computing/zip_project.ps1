# Create zip script
$projectName = "navigasi_3_halaman_deni"
$tempDir = Join-Path $PSScriptRoot $projectName
$zipPath = Join-Path $PSScriptRoot "$projectName.zip"

Write-Host "Starting project packaging process..." -ForegroundColor Cyan

# Remove existing files if present
if (Test-Path $tempDir) { 
    Write-Host "Cleaning old temp folder..."
    Remove-Item -Recurse -Force $tempDir 
}
if (Test-Path $zipPath) { 
    Write-Host "Removing existing zip file..."
    Remove-Item -Force $zipPath 
}

# Create temp dir
New-Item -ItemType Directory -Path $tempDir | Out-Null

Write-Host "Copying source folders..." -ForegroundColor Gray
$itemsToCopy = @("lib", "android", "ios", "web", "windows", "macos", "linux")
foreach ($item in $itemsToCopy) {
    if (Test-Path $item) {
        Write-Host "  Copying $item..."
        Copy-Item -Path $item -Destination (Join-Path $tempDir $item) -Recurse -Force -ErrorAction SilentlyContinue
    }
}

# Exclude and delete any unused files from the package directory
Write-Host "Excluding unused files from packaging..." -ForegroundColor Yellow
Get-ChildItem -Path $tempDir -Filter "*student*" -Recurse | Remove-Item -Force -ErrorAction SilentlyContinue
Get-ChildItem -Path $tempDir -Filter "*profile*" -Recurse | Remove-Item -Force -ErrorAction SilentlyContinue
Get-ChildItem -Path $tempDir -Filter "*bus*" -Recurse | Remove-Item -Force -ErrorAction SilentlyContinue

Write-Host "Copying configurations..." -ForegroundColor Gray
$filesToCopy = @("pubspec.yaml", "pubspec.lock", "analysis_options.yaml", "README.md", ".metadata")
foreach ($file in $filesToCopy) {
    if (Test-Path $file) {
        Copy-Item -Path $file -Destination (Join-Path $tempDir $file) -Force -ErrorAction SilentlyContinue
    }
}

Write-Host "Compressing directory into $projectName.zip..." -ForegroundColor Yellow
Compress-Archive -Path $tempDir -DestinationPath $zipPath -Force

Write-Host "Cleaning up temporary files..." -ForegroundColor Gray
Remove-Item -Recurse -Force $tempDir

Write-Host "Successfully packaged $projectName.zip!" -ForegroundColor Green
