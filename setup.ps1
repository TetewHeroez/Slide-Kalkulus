# ============================================
# Slide-Kalkulus Setup Script
# ============================================
# Jalankan script ini untuk setup environment:
#   .\setup.ps1
# ============================================

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Slide-Kalkulus - Setup Environment"     -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 1. Cek apakah Python tersedia
Write-Host "[1/3] Mengecek Python..." -ForegroundColor Yellow
$pythonVersion = python --version 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Python tidak ditemukan. Install Python 3.8+ terlebih dahulu." -ForegroundColor Red
    exit 1
}
Write-Host "  OK: $pythonVersion" -ForegroundColor Green

# 2. Buat virtual environment
Write-Host "[2/3] Membuat virtual environment (.venv)..." -ForegroundColor Yellow
if (Test-Path ".venv") {
    Write-Host "  .venv sudah ada, skip." -ForegroundColor Gray
} else {
    python -m venv .venv
    if ($LASTEXITCODE -ne 0) {
        Write-Host "ERROR: Gagal membuat virtual environment." -ForegroundColor Red
        exit 1
    }
    Write-Host "  OK: .venv berhasil dibuat." -ForegroundColor Green
}

# 3. Activate & install dependencies
Write-Host "[3/3] Menginstall dependencies..." -ForegroundColor Yellow
& ".\.venv\Scripts\Activate.ps1"
pip install -r requirements.txt
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Gagal install dependencies." -ForegroundColor Red
    exit 1
}
Write-Host "  OK: Dependencies terinstall." -ForegroundColor Green

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Setup selesai!" -ForegroundColor Green
Write-Host "  Aktifkan venv dengan:" -ForegroundColor White
Write-Host "    .\.venv\Scripts\Activate.ps1" -ForegroundColor Gray
Write-Host "========================================" -ForegroundColor Cyan
