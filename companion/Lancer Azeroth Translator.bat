@echo off
chcp 65001 >nul
cd /d "%~dp0"
where py >nul 2>nul
if %errorlevel%==0 (
  py -3 azeroth_translator.py
) else (
  python azeroth_translator.py
)
pause
