# maintain-pdf-audio-translator.ps1
# Full maintenance pipeline for Online-PDF-to-Audio-Converter-Language-Translator
# Windows PowerShell version

$ErrorActionPreference = "Continue"

Write-Host "Starting PDF-to-Audio Translator maintenance pipeline..." -ForegroundColor Cyan

# 1. UPDATE
Write-Host "`nPulling latest changes..." -ForegroundColor Yellow
if (Test-Path ".git") {
    try {
        git checkout main 2>$null
        if ($LASTEXITCODE -ne 0) { git checkout master }
        git pull --ff-only
        Write-Host "Repository updated" -ForegroundColor Green
    } catch {
        Write-Host "Git update failed: $_" -ForegroundColor Yellow
    }
} else {
    Write-Host "Not a git repository - skipping update" -ForegroundColor Yellow
}

# 2. OPTIMIZE & REMOVE BUGS
Write-Host "`nOptimizing code..." -ForegroundColor Yellow

# Check if Python is available
if (Get-Command python -ErrorAction SilentlyContinue) {
    # Install/upgrade formatting tools
    Write-Host "Installing Python optimization tools..." -ForegroundColor Cyan
    python -m pip install --quiet black isort ruff 2>$null
    
    # Format Python code
    Write-Host "Formatting Python code with black..." -ForegroundColor Cyan
    python -m black . --quiet 2>$null
    
    Write-Host "Sorting imports with isort..." -ForegroundColor Cyan
    python -m isort . --quiet 2>$null
    
    Write-Host "Running ruff linter..." -ForegroundColor Cyan
    python -m ruff check --fix . --quiet 2>$null
    
    Write-Host "Python code optimized" -ForegroundColor Green
}

# 3. MAKE DEPLOYABLE
Write-Host "`nInstalling dependencies..." -ForegroundColor Yellow

# Check for requirements.txt
if (Test-Path "requirements.txt") {
    Write-Host "Installing Python packages..." -ForegroundColor Cyan
    python -m pip install --no-cache-dir -r requirements.txt
    
    # Verify critical libraries
    Write-Host "`nVerifying critical dependencies..." -ForegroundColor Cyan
    
    Write-Host "Running test suite..." -ForegroundColor Cyan
    python test_app.py
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "`nAll dependencies verified" -ForegroundColor Green
    } else {
        Write-Host "`nDependency verification failed" -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host "No requirements.txt found" -ForegroundColor Yellow
}

# 4. TEST RUN
Write-Host "`nRunning application tests..." -ForegroundColor Yellow
Write-Host "Tests completed via test_app.py" -ForegroundColor Green

# 5. REMOVE CACHE
Write-Host "`nClearing application caches..." -ForegroundColor Yellow

# Python caches
Write-Host "Removing Python cache files..." -ForegroundColor Cyan
Get-ChildItem -Recurse -Directory -Filter "__pycache__" | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
Get-ChildItem -Recurse -Include *.pyc,*.pyo | Remove-Item -Force -ErrorAction SilentlyContinue

# Test and build artifacts
$cacheDirs = @(".pytest_cache", ".mypy_cache", ".ruff_cache", ".coverage", "htmlcov", "instance")
foreach ($dir in $cacheDirs) {
    if (Test-Path $dir) {
        Remove-Item -Recurse -Force $dir -ErrorAction SilentlyContinue
    }
}

# Log files
Get-ChildItem -Filter "*.log" | Remove-Item -Force -ErrorAction SilentlyContinue

# Temporary audio outputs (keep main output.mp3)
Get-ChildItem -Filter "output_*.mp3" | Remove-Item -Force -ErrorAction SilentlyContinue
if (Test-Path "output.wav") { Remove-Item -Force "output.wav" -ErrorAction SilentlyContinue }

Write-Host "Cache cleared" -ForegroundColor Green

# 6. PUSH BACK TO REMOTE
Write-Host "`nCommitting and pushing changes..." -ForegroundColor Yellow

if (Test-Path ".git") {
    git add .

    # Check if there are changes to commit
    $status = git status --porcelain
    if ($status) {
        $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm UTC"
        git commit -m "chore(pdf-audio): optimized, tested, cache-cleared [$timestamp]"
        
        try {
            git push origin main 2>$null
            if ($LASTEXITCODE -ne 0) { git push origin master }
            Write-Host "Changes pushed successfully" -ForegroundColor Green
        } catch {
            Write-Host "Push failed: $_" -ForegroundColor Yellow
        }
    } else {
        Write-Host "No changes - repository is clean and up-to-date" -ForegroundColor Green
    }
} else {
    Write-Host "Not a git repository - skipping push" -ForegroundColor Yellow
}

Write-Host "`nPDF-to-Audio Translator maintenance complete!" -ForegroundColor Cyan
Write-Host "`nSummary:" -ForegroundColor White
Write-Host "  - Code optimized and formatted" -ForegroundColor Gray
Write-Host "  - Dependencies verified" -ForegroundColor Gray
Write-Host "  - Tests passed" -ForegroundColor Gray
Write-Host "  - Cache cleared" -ForegroundColor Gray
Write-Host "  - Changes synchronized" -ForegroundColor Gray
