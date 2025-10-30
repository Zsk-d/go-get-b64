@echo off
:: 让 CMD 使用 UTF-8 显示中文
chcp 65001 >nul
setlocal

:: 获取当前目录（exe和bat所在路径）
set "CURDIR=%~dp0"
set "EXE=%CURDIR%base64tool.exe"

:: 删除尾部反斜杠（避免注册表路径出错）
if "%EXE:~-1%"=="\" set "EXE=%EXE:~0,-1%"

:: 检查是否有参数
if "%~1"=="" (
    echo 用法：
    echo    menu_setup.bat add     ^> 添加右键菜单
    echo    menu_setup.bat remove  ^> 删除右键菜单
    pause
    exit /b
)

if /i "%~1"=="add" (
    echo 正在添加右键菜单...
    reg add "HKEY_CLASSES_ROOT\*\shell\生成Base64" /ve /d "生成Base64" /f >nul
    reg add "HKEY_CLASSES_ROOT\*\shell\生成Base64\command" /ve /d "\"%EXE%\" \"%%1\"" /f >nul
    echo ✅ 已成功添加右键菜单。
    pause
    exit /b
)

if /i "%~1"=="remove" (
    echo 正在删除右键菜单...
    reg delete "HKEY_CLASSES_ROOT\*\shell\生成Base64" /f >nul
    echo 🗑️ 已删除右键菜单。
    pause
    exit /b
)

echo 未知命令参数：%1
pause


:: 获取当前目录（exe和bat所在路径）
set "CURDIR=%~dp0"
set "EXE=%CURDIR%base64tool.exe"

:: 删除尾部反斜杠（避免注册表路径出错）
if "%EXE:~-1%"=="\" set "EXE=%EXE:~0,-1%"

:: 检查是否有参数
if "%~1"=="" (
    echo 用法：
    echo    menu_setup.bat add     ^> 添加右键菜单
    echo    menu_setup.bat remove  ^> 删除右键菜单
    pause
    exit /b
)

if /i "%~1"=="add" (
    echo 正在添加右键菜单...
    reg add "HKEY_CLASSES_ROOT\*\shell\生成Base64" /ve /d "生成Base64" /f >nul
    reg add "HKEY_CLASSES_ROOT\*\shell\生成Base64\command" /ve /d "\"%EXE%\" \"%%1\"" /f >nul
    echo ✅ 已成功添加右键菜单。
    pause
    exit /b
)

if /i "%~1"=="remove" (
    echo 正在删除右键菜单...
    reg delete "HKEY_CLASSES_ROOT\*\shell\生成Base64" /f >nul
    echo 🗑️ 已删除右键菜单。
    pause
    exit /b
)

echo 未知命令参数：%1
pause
