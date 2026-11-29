@echo off
chcp 65001 >nul
REM VisionDx demosunu tek tikla baslatir (Windows). Proje klasorunde cift tiklayin.
REM Ilk calistirmada .venv'i kendisi kurar (internet gerekir, birkac dakika surer); sonraki acilislar hizlidir.
REM Tek elle gereken sey final checkpoint (README "Model agirliklari ve demo").
REM Tarayicida http://localhost:8501 acilir. Kapatmak icin bu pencereyi kapatin.

cd /d "%~dp0"

set "CHECKPOINT=outputs\final\20261103-1104_efficientnet_b3_ben_graham\best.pt"

if not exist ".venv\Scripts\python.exe" (
    echo Ilk kurulum yapiliyor, lutfen bekleyin...
    py -3.12 -m venv .venv
    if errorlevel 1 (
        echo [HATA] Python 3.12 bulunamadi. python.org'dan 3.12 kurun, sonra tekrar calistirin.
        pause
        exit /b 1
    )
    ".venv\Scripts\python.exe" -m pip install -r requirements.txt
    if errorlevel 1 (
        echo [HATA] Paket kurulumu basarisiz. Internet baglantisini kontrol edip tekrar calistirin.
        pause
        exit /b 1
    )
)

if not exist "%CHECKPOINT%" (
    echo [HATA] Model dosyasi bulunamadi: %CHECKPOINT%
    echo Ekip Drive'indaki VisionDx-final klasorunu bu yola koyun ^(README "Model agirliklari ve demo"^).
    pause
    exit /b 1
)

set "VISIONDX_CHECKPOINT=%CHECKPOINT%"
echo VisionDx demosu aciliyor, tarayici birkac saniye icinde kendiliginden acilacak.
echo Acilmazsa http://localhost:8501 adresine gidin. Kapatmak icin bu pencereyi kapatin.
echo ^(Asagidaki satirlar Streamlit'in kendi ingilizce ciktisidir.^)
REM Headless: Streamlit'in e-posta sorusunu atlar; tarayiciyi asagida biz aciyoruz.
start "" /min cmd /c "timeout /t 5 >nul & start http://localhost:8501"
".venv\Scripts\python.exe" -m streamlit run app\streamlit_app.py --server.headless true
if errorlevel 1 (
    echo [HATA] Demo baslatilamadi. Yukaridaki hata mesajini kontrol edin.
    pause
)
