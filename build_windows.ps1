$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

if (-not (Test-Path ".venv\Scripts\python.exe")) {
    py -3.11 -m venv .venv
}
$python = Join-Path $PSScriptRoot ".venv\Scripts\python.exe"
& $python -m pip install --upgrade pip
& $python -m pip install -r requirements-build.txt

# Download model files before packaging so the installed app can perform offline OCR.
& (Join-Path $PSScriptRoot ".venv\Scripts\rapidocr.exe") download_models
if ($LASTEXITCODE -ne 0) { throw "RapidOCR model download failed." }
& (Join-Path $PSScriptRoot ".venv\Scripts\rapidocr.exe") check
if ($LASTEXITCODE -ne 0) { throw "RapidOCR model check failed." }

& $python -m PyInstaller `
    --noconfirm --clean --windowed `
    --name "LingxiOCR" `
    --collect-all rapidocr `
    --collect-all onnxruntime `
    --collect-all PySide6 `
    --collect-all cv2 `
    --hidden-import=onnxruntime.capi.onnxruntime_pybind11_state `
    app.py
if ($LASTEXITCODE -ne 0) { throw "PyInstaller build failed." }

$iscc = "C:\Program Files (x86)\Inno Setup 6\ISCC.exe"
if (-not (Test-Path $iscc)) {
    throw "Inno Setup 6 is required. Install it from https://jrsoftware.org/isinfo.php, then run this script again."
}
& $iscc (Join-Path $PSScriptRoot "installer.iss")
if ($LASTEXITCODE -ne 0) { throw "Inno Setup compilation failed." }

Write-Host "Build complete: $PSScriptRoot\installer\LingxiOCR-Setup-Windows-x64.exe"
