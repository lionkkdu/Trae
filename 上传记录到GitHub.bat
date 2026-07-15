@echo off
chcp 65001 >nul
echo ========================================
echo    WorkBuddy 记录上传到 GitHub
echo ========================================
echo.

set GIT="C:\Users\LENOVO\.workbuddy\vendor\PortableGit\mingw64\bin\git.exe"
set DIR=C:/Users/LENOVO/WorkBuddy/2026-06-24-11-21-45
set GIT_EXEC_PATH=C:\Users\LENOVO\.workbuddy\vendor\PortableGit\mingw64\libexec\git-core
set GIT_SSL_NO_VERIFY=true

echo [1] 检查当前变更...
%GIT% -C %DIR% status --short
echo.

set /p CONFIRM=确认上传以上内容到 GitHub？(y/n): 
if /i not "%CONFIRM%"=="y" (
    echo 已取消。
    pause
    exit /b 0
)

echo.
echo [2] 暂存所有记录文件...
%GIT% -C %DIR% add -f .workbuddy/memory/ README.md .gitignore
echo.

echo [3] 生成提交时间...
for /f "tokens=2 delims==" %%I in ('wmic os get localdatetime /value') do set dt=%%I
set DATETIME=%dt:~0,4%-%dt:~4,2%-%dt:~6,2% %dt:~8,2%:%dt:~10,2%

%GIT% -C %DIR% commit -m "记录更新 %DATETIME%"
echo.

echo [4] 推送到 GitHub...
%GIT% -C %DIR% push origin master
if %errorlevel% equ 0 (
    echo.
    echo [OK] 上传成功！已同步到 https://github.com/lionkkdu/Trae
) else (
    echo.
    echo [!] 上传失败，请检查网络连接。
)
echo.
pause
