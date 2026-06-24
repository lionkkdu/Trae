@echo off
chcp 65001 >nul
echo ========================================
echo    WorkBuddy 记录上传到 GitHub
echo ========================================
echo.

set GIT="C:\Program Files\Git\cmd\git.exe"
set DIR="C:\Users\LENOVO\WorkBuddy\2026-06-24-11-21-45"

echo [1] 检查当前变更...
%GIT% -C %DIR% status --short
echo.

echo [2] 暂存所有记录文件...
%GIT% -C %DIR% add -f .workbuddy/memory/ README.md .gitignore
echo.

echo [3] 提交...
for /f "tokens=2 delims==" %%I in ('wmic os get localdatetime /value') do set dt=%%I
set DATETIME=%dt:~0,4%-%dt:~4,2%-%dt:~6,2% %dt:~8,2%:%dt:~10,2%
%GIT% -C %DIR% commit -m "记录更新 %DATETIME%"
echo.

echo [4] 推送到 GitHub...
%GIT% -C %DIR% push origin main 2>&1
if %errorlevel% equ 0 (
    echo.
    echo [OK] 上传成功！
) else (
    echo.
    echo [!] 尝试推送到 master 分支...
    %GIT% -C %DIR% push origin master 2>&1
    if %errorlevel% equ 0 (
        echo [OK] 上传成功！
    ) else (
        echo [!] 首次上传，尝试推送并设置上游分支...
        %GIT% -C %DIR% push -u origin main 2>&1
        if errorlevel 1 %GIT% -C %DIR% push -u origin master 2>&1
    )
)
echo.
pause
