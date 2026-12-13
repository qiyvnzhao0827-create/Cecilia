@echo off
setlocal
cd /d "%~dp0"

set "GITBIN=C:\Users\xiaos\.workbuddy\vendor\PortableGit\mingw64\bin"
set "GIT=%GITBIN%\git.exe"
set "PATH=%GITBIN%;%PATH%"

echo ============================================
echo  Deploy portfolio to GitHub Pages
echo ============================================
echo.

if not exist "%GIT%" (
  echo [ERROR] Git not found at:
  echo   %GIT%
  echo Please install Git for Windows, then run this again.
  pause
  exit /b 1
)

echo [0/6] Config git identity ^& credential manager...
"%GIT%" config --local user.name "Cecilia Portfolio Deploy"
"%GIT%" config --local user.email "xiaoshiemomo@outlook.com"
"%GIT%" config --local credential.helper manager

"%GIT%" rev-parse --is-inside-work-tree >nul 2>&1
if errorlevel 1 (
  echo [1/6] Init git repo...
  "%GIT%" init
) else (
  echo [1/6] Git repo already exists, skip init.
)

echo [2/6] Staging all files (this may take a while for 1500 files)...
"%GIT%" add -A

echo [3/6] Committing...
"%GIT%" commit -m "Deploy portfolio with assets"

"%GIT%" branch -M main

"%GIT%" remote get-url origin >nul 2>&1
if errorlevel 1 (
  "%GIT%" remote add origin https://github.com/qiyvnzhao0827-create/Cecilia.git
) else (
  "%GIT%" remote set-url origin https://github.com/qiyvnzhao0827-create/Cecilia.git
)

echo [4/6] Pushing to GitHub...
echo.
echo   >>> A browser window may pop up for GitHub login. Please sign in. <<<
echo.
"%GIT%" push -u -f origin main

if errorlevel 1 (
  echo.
  echo [PUSH FAILED] See the error above.
  echo   - If it is a login issue: make sure you can sign in to github.com in your browser.
  echo   - Otherwise, copy the error message and send it to me.
) else (
  echo.
  echo [5/6] PUSH SUCCESS.
  echo [6/6] Go to repo Settings - Pages, set Source = main / root.
  echo       Live in 1-2 minutes at:
  echo       https://qiyvnzhao0827-create.github.io/Cecilia/
)
echo.
pause
