@echo off
title AQ3D Bot EXE Builder

echo =====================================
echo   AQ3D Bot - EXE Builder
echo =====================================
echo.

REM Ensure python exists
python --version >nul 2>&1
IF ERRORLEVEL 1 (
    echo Python is NOT installed or not in PATH.
    echo Please install Python from https://python.org
    pause
    exit /b
)

echo Python found.
echo.

echo Installing / verifying dependencies...
python -m pip install --upgrade pyinstaller customtkinter pyautogui psutil Pillow pytesseract keyboard pywin32
echo.

echo Building EXE (no console)...
python -m PyInstaller --onefile --noconsole --name AQ3D_Bot bot_no_console.py

echo.
echo =====================================
echo Build complete.
echo Your EXE is in the "dist" folder.
echo =====================================
pause
