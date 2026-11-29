@echo off
chcp 65001 >nul
REM VisionDx demosunu tek tikla baslatir (Windows). Proje klasorunde cift tiklayin.
REM Gerekenler: .venv (pip install -r requirements.txt) ve final checkpoint (README "Model agirliklari ve demo").
REM Internet gerekmez; tarayicida http://localhost:8501 acilir. Kapatmak icin bu pencereyi kapatin.

cd /d "%~dp0"

set "CHECKPOINT=outputs\final\20261103-1104_efficientnet_b3_ben_graham\best.pt"

if not exist ".venv\Scripts\python.exe" (
    echo [HATA] .venv bulunamadi. Once kurulum yapin:
    echo   py -3.12 -m venv .venv
    echo   .venv\Scripts\activate
    echo   pip install -r requirements.txt
    pause
    exit /b 1
)

if not exist "%CHECKPOINT%" (
    echo [HATA] Model dosyasi bulunamadi: %CHECKPOINT%
    echo Ekip Drive'indaki VisionDx-final klasorunu bu yola koyun ^(README "Model agirliklari ve demo"^).
    pause
    exit /b 1
)

set "VISIONDX_CHECKPOINT=%CHECKPOINT%"
echo VisionDx demosu aciliyor... Tarayici acilmazsa http://localhost:8501 adresine gidin.
".venv\Scripts\python.exe" -m streamlit run app\streamlit_app.py
if errorlevel 1 (
    echo [HATA] Demo baslatilamadi. Yukaridaki hata mesajini kontrol edin.
    pause
)
