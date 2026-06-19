@echo off
title Deploy Portfolio to GitHub Pages
cd /d "%~dp0"

where gh >nul 2>&1
if %errorlevel% neq 0 (
  echo GitHub CLI not found. Install from: https://cli.github.com/
  pause
  exit /b 1
)

echo Checking GitHub login...
gh auth status >nul 2>&1
if %errorlevel% neq 0 (
  echo.
  echo You need to log in to GitHub first.
  echo A browser window will open — follow the prompts.
  echo.
  gh auth login -h github.com -p https -w
)

echo.
echo Creating repo and pushing code...
gh repo create suhanda-portfolio --public --source=. --remote=origin --push 2>nul
if %errorlevel% neq 0 (
  echo Repo may already exist. Pushing to origin...
  git push -u origin main
)

echo.
echo Enabling GitHub Pages...
gh api repos/neeraj-2212/suhanda-portfolio/pages -X POST -f "build_type=legacy" -f "source[branch]=main" -f "source[path]=/" 2>nul
if %errorlevel% neq 0 (
  echo Pages may already be enabled. Checking status...
  gh api repos/neeraj-2212/suhanda-portfolio/pages 2>nul
)

echo.
echo ========================================
echo  DONE! Your portfolio will be live at:
echo  https://neeraj-2212.github.io/suhanda-portfolio/
echo ========================================
echo  ^(Allow 1-2 minutes for GitHub to deploy^)
echo.
pause
