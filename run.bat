@echo off
chcp 65001 >nul
set PYTHONIOENCODING=utf-8
cd /d "%~dp0"

echo ==========================================
echo   Key Tracker V2 - Server ^& Web Launcher
echo ==========================================

:: Определяем команду Python (python или py -3)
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
    echo Обязательно отметьте галочку "Add Python to PATH" при установке.
    pause
    exit /b 1
)

:: Активируем виртуальное окружение, если оно есть
if exist "venv\Scripts\activate.bat" (
    call "venv\Scripts\activate.bat"
    set "PY_CMD=python"
)

:: Создаём .env из .env.example, если его ещё нет
if not exist ".env" (
    if exist ".env.example" (
        copy ".env.example" ".env" >nul
        echo [INFO] Создан файл .env из .env.example
    )
)

:: Проверяем и при необходимости доустанавливаем зависимости
%PY_CMD% -c "import fastapi, uvicorn, bcrypt, jwt, dotenv" >nul 2>nul
if %errorlevel% neq 0 (
    echo [INFO] Устанавливаем зависимости из requirements.txt...
    %PY_CMD% -m pip install -r requirements.txt
)

echo [INFO] Запуск сервера на http://localhost:8080 ...
start /b cmd /c "timeout /t 2 /nobreak >nul & start "" http://localhost:8080"
%PY_CMD% server.py
pause
