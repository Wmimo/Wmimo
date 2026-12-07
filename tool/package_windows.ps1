param (
    [string]$Tag = "",
    [ValidateSet("", "x64", "arm64")]
    [string]$Arch = ""
)

$ErrorActionPreference = "Stop"

if (-not $Tag -or $Tag -eq "" -or $Tag -eq "main") {
    if (Test-Path "pubspec.yaml") {
        $pubVer = (Get-Content "pubspec.yaml" | Select-String -Pattern '^version:\s*(\S+)').Matches.Groups[1].Value.Split('+')[0]
        $pubBuild = (Get-Content "pubspec.yaml" | Select-String -Pattern '^version:\s*(\S+)').Matches.Groups[1].Value.Split('+')[1]
        if ($pubBuild) {
            $Tag = "v$pubVer.$pubBuild"
        } else {
            $Tag = "v$pubVer"
        }
    } else {
        throw "pubspec.yaml not found and no Tag provided."
    }
}

if (-not $Arch -or $Arch -eq "") {
    $hasX64 = Test-Path "build/windows/x64/runner/Release/wmimo.exe"
    $hasArm64 = Test-Path "build/windows/arm64/runner/Release/wmimo.exe"
    if ($hasArm64 -and (($env:PROCESSOR_ARCHITECTURE -eq "ARM64") -or (-not $hasX64))) {
        $Arch = "arm64"
    } else {
        $Arch = "x64"
    }
}

$releaseRelPath = "build/windows/$Arch/runner/Release"
if (-not (Test-Path $releaseRelPath)) {
    throw "Windows $Arch release directory not found at $releaseRelPath"
}
$releasePath = (Resolve-Path $releaseRelPath).Path
$distDir = New-Item -ItemType Directory -Force -Path "dist"
$distPath = $distDir.FullName

# Copy core and wintun.dll
$coreDir = if ($Arch -eq "arm64") { "bind/windows/core_arm64" } else { "bind/windows/core" }
$corePath = "$coreDir/wmimoService.exe"
if (Test-Path $corePath) {
    Copy-Item -Path $corePath -Destination "$releasePath/wmimoService.exe" -Force
}
$wintunPath = "$coreDir/wintun.dll"
if (Test-Path $wintunPath) {
    Copy-Item -Path $wintunPath -Destination "$releasePath/wintun.dll" -Force
}

# Inno Setup compiler
$iscc = $null
if (Get-Command iscc -ErrorAction SilentlyContinue) {
    $iscc = (Get-Command iscc).Source
} elseif (Test-Path "$env:LOCALAPPDATA\Programs\Inno Setup 6\ISCC.exe") {
    $iscc = "$env:LOCALAPPDATA\Programs\Inno Setup 6\ISCC.exe"
} elseif (Test-Path "C:\Program Files (x86)\Inno Setup 6\ISCC.exe") {
    $iscc = "C:\Program Files (x86)\Inno Setup 6\ISCC.exe"
} elseif (Test-Path "C:\Program Files\Inno Setup 6\ISCC.exe") {
    $iscc = "C:\Program Files\Inno Setup 6\ISCC.exe"
}

if (-not $Tag.StartsWith("v")) {
    $Tag = "v$Tag"
}
$rawVer = $Tag.TrimStart('v')

# 1. Create clean Portable (免安装绿色版) directory
$portableDir = "$distPath/Wmimo-Windows-$Arch-$Tag"
Write-Host "Preparing Portable Standalone folder at $portableDir..." -ForegroundColor Cyan
if (Test-Path $portableDir) {
    Remove-Item -Path $portableDir -Recurse -Force
}
New-Item -ItemType Directory -Force -Path $portableDir | Out-Null
Get-ChildItem -Path $releasePath -Exclude "*.pdb" | Copy-Item -Destination $portableDir -Recurse -Force

# 2. Create Portable Zip archives
Write-Host "Creating Portable Zip archive..." -ForegroundColor Cyan
$zipName = "Wmimo-Windows-$Arch-$Tag.zip"
$zipPath = "$distPath/$zipName"
if (Test-Path $zipPath) {
    Remove-Item -Path $zipPath -Force
}
Compress-Archive -Path "$portableDir/*" -DestinationPath $zipPath -Force

$zipPortableName = "Wmimo-Windows-$Arch-Portable-$Tag.zip"
$zipPortablePath = "$distPath/$zipPortableName"
Copy-Item -Path $zipPath -Destination $zipPortablePath -Force

# 3. Compile Inno Setup Installer if compiler exists
if ($iscc -and (Test-Path $iscc)) {
    Write-Host "Compiling Inno Setup Installer for Windows $Arch ($Tag, rawVersion: $rawVer)..." -ForegroundColor Cyan
    & $iscc "/DMyAppVersion=$rawVer" "/DMyAppArch=$Arch" "/DSourceDir=$releasePath" "/DOutputDir=$distPath" packaging/windows/setup.iss
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}

Write-Host "==========================================" -ForegroundColor Green
Write-Host "Successfully generated Windows $Arch artifacts in dist/:" -ForegroundColor Green
Get-ChildItem -Path $distPath | Select-Object Name, Length, LastWriteTime
Write-Host "==========================================" -ForegroundColor Green
