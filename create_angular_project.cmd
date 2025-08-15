::執行時，隱藏每個命令的輸出
::讓畫面乾淨，不顯示像 C:\Users\...> 等指令提示文字
@echo off

set PROJECT_NAME=ERP_front
set PROJECT_PATH=C:\Users\2500596\eclipse-workspace\%PROJECT_NAME%

:: 檢查專案是否已存在
if exist "%PROJECT_PATH%" (
  echo Project "%PROJECT_NAME%" already exists at %PROJECT_PATH%.
  echo Abortung project creation.
  pause
  exit /b
)

:: 切換到專案儲存的目錄
cd C:\Users\2500596\eclipse-workspace

::自動回覆「N」來跳過 zoneless 問題
::用 Angular CLI 建立一個新專案 %PROJECT_NAME%
::不加入 Angular Router 模組
::使用 SCSS 樣式
::不啟用 Server-Side Rendering（SSR）
echo N | ng new %PROJECT_NAME% --routing=false --style=scss --ssr=false

::切換工作目錄到剛建立的 %PROJECT_NAME% 專案資料夾
cd %PROJECT_NAME%

::啟動 Angular 開發伺服器（開啟 Live Reload）
::預設跑在 http://localhost:4200
echo Y | ng serve

::暫停畫面，等待使用者按鍵，避免視窗自動關閉
pause
