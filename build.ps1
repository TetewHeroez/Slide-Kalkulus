# ============================================
# Slide-Kalkulus Build Script
# ============================================
# Render slide Manim dan convert ke HTML.
#
# Usage:
#   .\build.ps1                    # Build semua
#   .\build.ps1 -Bab "Bab 1"      # Build Bab tertentu
# ============================================

param(
    [string]$Bab = ""
)

# Pastikan venv aktif
if (-not $env:VIRTUAL_ENV) {
    Write-Host "Mengaktifkan virtual environment..." -ForegroundColor Yellow
    & ".\.venv\Scripts\Activate.ps1"
}

function Build-Bab {
    param(
        [string]$Kalkulus,
        [string]$BabName,
        [string]$ClassName
    )

    $babDir = "$Kalkulus\$BabName"
    $mainFile = "$babDir\main.py"

    if (-not (Test-Path $mainFile)) {
        Write-Host "  SKIP: $mainFile tidak ditemukan." -ForegroundColor Gray
        return
    }

    Write-Host "  Rendering $Kalkulus/$BabName ($ClassName)..." -ForegroundColor Cyan

    # Render dengan manim-slides
    manim-slides render $mainFile $ClassName
    if ($LASTEXITCODE -ne 0) {
        Write-Host "  ERROR: Gagal render $BabName." -ForegroundColor Red
        return
    }

    # Convert ke HTML
    $outputHtml = "$babDir\index.html"
    manim-slides convert $ClassName $outputHtml --open
    if ($LASTEXITCODE -ne 0) {
        Write-Host "  ERROR: Gagal convert $BabName ke HTML." -ForegroundColor Red
        return
    }

    Write-Host "  OK: $outputHtml" -ForegroundColor Green
}

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Slide-Kalkulus - Build" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

# ---- Kalkulus 1 ----
$builds = @(
    @{ Kalkulus = "Kalkulus 1"; BabName = "Bab 1"; ClassName = "Bab1" }
    # Tambahkan bab baru di sini:
    # @{ Kalkulus = "Kalkulus 1"; BabName = "Bab 2"; ClassName = "Bab2" }
    # @{ Kalkulus = "Kalkulus 1"; BabName = "Bab 3"; ClassName = "Bab3" }
)

foreach ($b in $builds) {
    if ($Bab -eq "" -or $Bab -eq $b.BabName) {
        Build-Bab -Kalkulus $b.Kalkulus -BabName $b.BabName -ClassName $b.ClassName
    }
}

Write-Host ""
Write-Host "Build selesai." -ForegroundColor Green
