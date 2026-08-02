@echo off
setlocal enabledelayedexpansion
title Address Locator - Auto Setup and Deploy
color 0A

echo ================================================================
echo   Address Locator - Automatic Setup + GitHub Deploy Tool
echo ================================================================
echo.
echo Ye batch file khud check karega ki kya missing hai, sirf
echo missing cheezein install karega (jo pehle se hai use skip karega),
echo phir tumhari site online kar dega.
echo.
pause

REM ---------------------------------------------------------------
REM Step 0: winget hona zaroori hai (Windows 10/11 me usually built-in)
REM ---------------------------------------------------------------
where winget >nul 2>nul
if errorlevel 1 (
    echo.
    echo [ERROR] "winget" nahi mila is Windows par.
    echo Microsoft Store kholke "App Installer" update/install karo, phir
    echo is batch file ko dubara chalao.
    echo.
    pause
    exit /b 1
)

REM ---------------------------------------------------------------
REM Step 1: Git check/install
REM ---------------------------------------------------------------
where git >nul 2>nul
if errorlevel 1 (
    echo [1/6] Git nahi mila - automatic install ho raha hai...
    winget install --id Git.Git -e --source winget --accept-package-agreements --accept-source-agreements
    echo [1/6] Git install ho gaya.
) else (
    echo [1/6] Git pehle se installed hai - skip kar rahe hain.
)

REM ---------------------------------------------------------------
REM Step 2: GitHub CLI check/install
REM ---------------------------------------------------------------
where gh >nul 2>nul
if errorlevel 1 (
    echo [2/6] GitHub CLI nahi mila - automatic install ho raha hai...
    winget install --id GitHub.cli -e --source winget --accept-package-agreements --accept-source-agreements
    echo [2/6] GitHub CLI install ho gaya.
    echo.
    echo -----------------------------------------------------------
    echo  Pehli baar install hua hai, isliye is window ko BAND karo
    echo  aur is batch file ko ek baar DUBARA double-click karo
    echo  taaki naya installed software PATH me detect ho jaaye.
    echo -----------------------------------------------------------
    pause
    exit /b 0
) else (
    echo [2/6] GitHub CLI pehle se installed hai - skip kar rahe hain.
)

REM ---------------------------------------------------------------
REM Step 3: GitHub login check (one-time, opens browser to confirm)
REM ---------------------------------------------------------------
gh auth status >nul 2>nul
if errorlevel 1 (
    echo [3/6] GitHub se login nahi hai - browser khul raha hai, allow kar dena...
    gh auth login --web -h github.com
) else (
    echo [3/6] GitHub se pehle se login hai - skip kar rahe hain.
)

REM ---------------------------------------------------------------
REM Step 4: index.html file check
REM ---------------------------------------------------------------
if not exist "index.html" (
    echo.
    echo [ERROR] "index.html" is folder me nahi mili.
    echo Apni "Address_Photo_to_Map.html" file ko isi folder me
    echo "index.html" naam se copy/rename karke rakho, phir dubara chalao.
    echo.
    pause
    exit /b 1
)
echo [4/6] index.html mil gayi.

REM ---------------------------------------------------------------
REM Step 5: git init/commit, then GitHub repo create + push
REM ---------------------------------------------------------------
set /p REPO_NAME="Repository ka naam do (jaise address-map-tool): "
if "%REPO_NAME%"=="" set REPO_NAME=address-map-tool

for /f "delims=" %%u in ('gh api user -q .login') do set GH_USER=%%u

git config --global user.name >nul 2>nul
if errorlevel 1 git config --global user.name "%GH_USER%"
git config --global user.email >nul 2>nul
if errorlevel 1 git config --global user.email "%GH_USER%@users.noreply.github.com"

if not exist ".git" (
    echo Git repository initialize kar rahe hain...
    git init
)
git add .
git commit -m "Add Address Locator tool" >nul 2>nul
git branch -M main >nul 2>nul

echo [5/6] GitHub par "%REPO_NAME%" bana rahe hain aur file upload kar rahe hain...
gh repo create %REPO_NAME% --public --source=. --remote=origin --push
if errorlevel 1 (
    echo.
    echo [NOTE] Agar error aaya ki repo already exist karta hai, to alag naam
    echo        try karo, ya us purane repo ko GitHub par pehle delete kar do.
    echo.
    pause
    exit /b 1
)

REM ---------------------------------------------------------------
REM Step 6: GitHub Pages ON karo (API se, bina website khole)
REM ---------------------------------------------------------------
echo [6/6] GitHub Pages ON kar rahe hain...
gh api repos/%GH_USER%/%REPO_NAME%/pages -X POST -f "source[branch]=main" -f "source[path]=/" >nul 2>nul

echo.
echo ================================================================
echo   DONE! Tumhari site 1-2 minute me live ho jaayegi:
echo   https://%GH_USER%.github.io/%REPO_NAME%/
echo ================================================================
echo.
echo Ab wahi link aur webintoapp.com dono browser me khol rahe hain.
echo webintoapp.com par: upar wala link paste karo, app ka naam do,
echo aur "Build APK" dabao - yahi ek step manually karna hai, baaki
echo sab is batch file ne kar diya.
echo.
timeout /t 3 >nul
start https://%GH_USER%.github.io/%REPO_NAME%/
start https://www.webintoapp.com

pause
