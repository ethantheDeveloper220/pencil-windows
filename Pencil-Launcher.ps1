$ErrorActionPreference = "Stop"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Pencil Windows Runner" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Find DMG
$dmgPath = $null
$dmgFiles = Get-ChildItem -Path "." -Filter "*.dmg" -File -ErrorAction SilentlyContinue
if ($dmgFiles) {
    $pencilDmg = $dmgFiles | Where-Object { $_.Name -eq "newPencil.dmg" } | Select-Object -First 1
    if ($pencilDmg) {
        $dmgPath = $pencilDmg.FullName
    } else {
        $dmgPath = $dmgFiles[0].FullName
    }
}

if (-not $dmgPath) {
    Write-Host "ERROR: No newPencil.dmg found!" -ForegroundColor Red
    Write-Host "Please place newPencil.dmg in current directory." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Press any key to exit..."
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    exit 1
}

Write-Host "DMG: $dmgPath" -ForegroundColor Green
Write-Host ""

# Setup directories
$appDir = "work\app"
$electronDir = "work\electron"
$userDataDir = "work\userdata"
$cacheDir = "work\cache"

# Check if Electron is installed
$electronPath = Join-Path $electronDir "node_modules\electron\dist\electron.exe"

if (-not (Test-Path $electronPath)) {
    Write-Host "Step 1: Installing Electron..." -ForegroundColor Cyan
    Write-Host "  This may take a few minutes..." -ForegroundColor Yellow
    Write-Host ""
    
    New-Item -ItemType Directory -Force -Path $electronDir -ErrorAction SilentlyContinue | Out-Null
    Push-Location $electronDir
    & bun init -y | Out-Null
    & bun add electron
    Pop-Location
    
    if (-not (Test-Path $electronPath)) {
        Write-Host "ERROR: Failed to install Electron" -ForegroundColor Red
        exit 1
    }
    Write-Host "  Electron installed!" -ForegroundColor Green
} else {
    Write-Host "Step 1: Electron check..." -ForegroundColor Cyan
    Write-Host "  Electron already installed" -ForegroundColor Green
}

# Mount DMG and find app
Write-Host ""
Write-Host "Step 2: Mounting DMG..." -ForegroundColor Cyan

$mountDir = "work\mounted"
New-Item -ItemType Directory -Force -Path $mountDir -ErrorAction SilentlyContinue | Out-Null

# Extract DMG to find the app
$extractDir = "work\extracted"
if (-not (Test-Path "$extractDir\Pencil.app")) {
    Write-Host "  Extracting DMG..." -ForegroundColor Yellow
    New-Item -ItemType Directory -Force -Path $extractDir -ErrorAction SilentlyContinue | Out-Null
    & 7z x -y $dmgPath -o"$extractDir" | Out-Null
}

$appPath = "$extractDir\Pencil.app"
if (-not (Test-Path $appPath)) {
    Write-Host "ERROR: Pencil.app not found in DMG" -ForegroundColor Red
    exit 1
}

Write-Host "  Found: $appPath" -ForegroundColor Green

# Create user directories
Write-Host ""
Write-Host "Step 3: Setting up directories..." -ForegroundColor Cyan
New-Item -ItemType Directory -Force -Path $userDataDir -ErrorAction SilentlyContinue | Out-Null
New-Item -ItemType Directory -Force -Path $cacheDir -ErrorAction SilentlyContinue | Out-Null

# Launch Pencil directly from the .app bundle
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Step 4: Launching Pencil" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Starting Electron..." -ForegroundColor Green
Write-Host ""

# Set environment
$env:NODE_ENV = "production"

# Point to the Resources directory inside the .app
$resourcesDir = Join-Path $appPath "Contents\Resources"
$asarPath = Join-Path $resourcesDir "app.asar"

if (-not (Test-Path $asarPath)) {
    Write-Host "ERROR: app.asar not found at $asarPath" -ForegroundColor Red
    exit 1
}

# Launch Electron with the asar file
$userDataPath = (Resolve-Path $userDataDir).Path
$cachePath = (Resolve-Path $cacheDir).Path

Write-Host "  App: $asarPath" -ForegroundColor White
Write-Host "  User data: $userDataPath" -ForegroundColor White
Write-Host "  Cache: $cachePath" -ForegroundColor White
Write-Host ""

Start-Process -FilePath $electronPath -ArgumentList "$asarPath","--enable-logging","--user-data-dir=`"$userDataPath`"","--disk-cache-dir=`"$cachePath`"" -NoNewWindow -Wait

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Pencil closed" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
