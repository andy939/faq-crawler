@echo off
chcp 65001 >nul
cd /d "%~dp0"
title 常見問答 本機版（語意・準）

rem 本機版的用途：用「語意・準」（e5-large，比網頁上的「語意・快」準）。
rem 資料不用自己爬 —— GitHub 每天早上會自動更新，這支每次啟動先把它拉下來，
rem 再只重算有變動的向量，最後才開工作台。所以偶爾才開也一定是最新的。

where python >nul 2>nul
if errorlevel 1 (
  echo 這台電腦沒有 Python。
  echo 到 https://www.python.org/downloads/ 下載安裝，
  echo 安裝時記得勾選「Add python.exe to PATH」，然後再跑一次。
  pause & exit /b 1
)
where git >nul 2>nul
if errorlevel 1 (
  echo 這台電腦沒有 Git，沒辦法同步 GitHub 的最新資料。
  echo 到 https://git-scm.com/download/win 下載安裝後再跑一次。
  pause & exit /b 1
)

echo ===== 1/3 同步 GitHub 最新資料 =====
rem docs 底下是資料檔，一律以 GitHub 為準。以前在本機爬過、改到這些檔的話先還原，不然拉不下來。
git checkout -- docs
git pull --ff-only --autostash
if errorlevel 1 (
  echo.
  echo 同步失敗。常見原因：沒有網路，或工作台的視窗還開著（請先關掉再重新雙擊）。
  pause & exit /b 1
)

echo.
echo ===== 2/3 更新「語意・準」的向量（只重算有變動的，通常幾分鐘內） =====
python 建立向量.py --model intfloat/multilingual-e5-large --tag e5-large
if errorlevel 1 (
  echo.
  echo 向量更新失敗，語意・準會暫時不能用。請把上面的錯誤訊息拿給我看。
  pause & exit /b 1
)

echo.
echo ===== 3/3 開啟工作台 =====
if "%SKIP_START%"=="1" exit /b 0
python 工作台.py
pause
