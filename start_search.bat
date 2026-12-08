@echo off
setlocal
cd /d "%~dp0"
where py >nul 2>&1
if %errorlevel% equ 0 (
  py -3 -m biorag.scope_app --port 8765
) else (
  python -m biorag.scope_app --port 8765
)
pause
