@echo off
chcp 65001 >nul
echo 本機不需要自己爬蟲了。
echo.
echo GitHub 每天早上 7 點會自動把官網資料爬下來、算好向量、記錄異動。
echo 本機版只要雙擊「啟動.bat」，它會先把 GitHub 的最新資料拉下來再開工作台。
echo.
echo （在本機自己爬，會跟 GitHub 自動更新的資料互相衝突，所以這支改成只顯示說明。）
pause
