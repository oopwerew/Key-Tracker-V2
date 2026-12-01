@echo off
chcp 65001 >nul
set PYTHONIOENCODING=utf-8
cd /d "%~dp0"

echo ==========================================
echo   Key Tracker V2 - Mobile App (Flet)
echo ==========================================

set "PY_CMD="
where python >nul 2>nul
if %errorlevel% equ 0 (
    python --version >nul 2>nul
    if %errorlevel% equ 0 set "PY_CMD=python"
)
if not defined PY_CMD (
    where py >nul 2>nul
    if %errorlevel% equ 0 set "PY_CMD=py -3"
)

if not defined PY_CMD (
    echo [ERROR] Python не найден! Установите Python 3.10+ с https://www.python.org/
    pause
    exit /b 1
)

if exist "..\venv\Scripts\activate.bat" (
    call "..\venv\Scripts\activate.bat"
    set "PY_CMD=python"
)

%PY_CMD% -c "import flet, httpx" >nul 2>nul
if %errorlevel% neq 0 (
    echo [INFO] Устанавливаем зависимости для мобильной версии...
    %PY_CMD% -m pip install -r requirements.txt
)

echo [INFO] Запуск мобильной версии (Flet)...
%PY_CMD% main.py
pause
