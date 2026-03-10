$currentDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $currentDir

$pythonPath = ".\venv\Scripts\python.exe"
$pipPath = ".\venv\Scripts\pip.exe"

if (-not (Test-Path "venv")) {
    Write-Host "Creating virtual environment..."
    python -m venv venv
}

Write-Host "Checking dependencies..."
& $pipPath install -r requirements.txt

Write-Host "Starting TerminalPet..."
$env:PYTHONIOENCODING = "utf-8"
& $pythonPath main.py
