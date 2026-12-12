@echo off
chcp 65001 >nul
title YouTube 最高画质免安装下载器 (4K原画版 v5)

set "BASE_DIR=%~dp0"
set "DL_DIR=%~dp0Downloads"

:: 检查核心组件是否齐全
if not exist "%BASE_DIR%yt-dlp.exe" (
    echo [错误] 未找到 yt-dlp.exe，请将其放在本脚本同一文件夹下！
    pause
    exit /b 1
)
if not exist "%BASE_DIR%ffmpeg.exe" (
    echo [错误] 未找到 ffmpeg.exe，请将其放在本脚本同一文件夹下！
    pause
    exit /b 1
)

:: 自动创建下载输出目录
if not exist "%DL_DIR%" mkdir "%DL_DIR%"

:: 自动检测同目录 deno.exe（用于解锁完整 4K/8K 原画流）
if exist "%BASE_DIR%deno.exe" (
    set "JS_STATUS=已就绪 (deno.exe，支持完整 4K/8K 原画)"
    set JS_ARGS=--js-runtimes "deno:%BASE_DIR%deno.exe"
) else (
    set "JS_STATUS=未检测到 deno.exe (建议放入同目录，否则易降级 360p)"
    set "JS_ARGS="
)

:: 启动时自动检测认证模式：有 cookies.txt 优先使用，否则默认标准免登录
if exist "%BASE_DIR%cookies.txt" goto INIT_COOKIES
goto INIT_DEFAULT

:INIT_COOKIES
set "AUTH_NAME=自动识别 cookies.txt (备用登录态)"
set AUTH_ARGS=--cookies "%BASE_DIR%cookies.txt"
goto MENU

:INIT_DEFAULT
set "AUTH_NAME=标准免登录模式 (配合 deno.exe 拉取 4K/8K 原画)"
set "AUTH_ARGS="
goto MENU

:MENU
cls
echo ============================================================
echo             YouTube 最高画质下载器 (4K/8K MKV v5)
echo ============================================================
echo  JS 解析引擎 : %JS_STATUS%
echo  当前认证模式: %AUTH_NAME%
echo ------------------------------------------------------------
echo  [1] 下载单个视频 / 整个播放列表（粘贴链接）
echo  [2] 批量下载（读取同目录下的 urls.txt）
echo  [3] 更新 yt-dlp 到最新版本
echo  [4] 打开下载文件夹 (Downloads)
echo  [5] 切换认证模式（标准免登 / cookies.txt / Firefox / TV备用）
echo ============================================================
set "choice="
set /p choice=请输入数字 [1-5] 并回车: 

if "%choice%"=="1" goto SINGLE
if "%choice%"=="2" goto BATCH
if "%choice%"=="3" goto UPDATE
if "%choice%"=="4" goto OPEN_DIR
if "%choice%"=="5" goto SWITCH_AUTH
goto MENU

:SINGLE
echo.
set "url="
set /p url=请粘贴 YouTube 链接并回车（无需手动加引号）: 
if not defined url goto MENU
set "url=%url:"=%"
echo.
echo [模式] %AUTH_NAME%
echo 正在开启 8 线程拉取最高画质并无损封装为 MKV...
"%BASE_DIR%yt-dlp.exe" %JS_ARGS% %AUTH_ARGS% --ffmpeg-location "%BASE_DIR%ffmpeg.exe" -i -N 8 -P "%DL_DIR%" -f "bestvideo+bestaudio/best" --merge-output-format mkv "%url%"
echo.
echo 任务结束！文件已保存在 Downloads 文件夹中。
pause
goto MENU

:BATCH
if not exist "%BASE_DIR%urls.txt" (
    type nul > "%BASE_DIR%urls.txt"
    echo.
    echo [提示] 已自动为你创建 urls.txt！
    echo 请将要下载的链接逐行粘贴到 urls.txt 中保存，然后重新选择 [2]。
    start notepad "%BASE_DIR%urls.txt"
    pause
    goto MENU
)
echo.
echo [模式] %AUTH_NAME%
echo 正在读取 urls.txt 执行 8 线程批量下载（自动跳过已下载视频）...
"%BASE_DIR%yt-dlp.exe" %JS_ARGS% %AUTH_ARGS% --ffmpeg-location "%BASE_DIR%ffmpeg.exe" -i -N 8 -a "%BASE_DIR%urls.txt" -P "%DL_DIR%" --download-archive "%DL_DIR%\downloaded.txt" -o "%%(title)s.%%(ext)s" -f "bestvideo+bestaudio/best" --merge-output-format mkv
echo.
echo 批量下载完成！文件已保存在 Downloads 文件夹中。
pause
goto MENU

:UPDATE
echo.
"%BASE_DIR%yt-dlp.exe" -U
pause
goto MENU

:OPEN_DIR
explorer "%DL_DIR%"
goto MENU

:SWITCH_AUTH
cls
echo ============================================================
echo                     切换 YouTube 认证模式
echo ============================================================
echo  当前模式: %AUTH_NAME%
echo ------------------------------------------------------------
echo  [1] 标准免登录模式（推荐默认，配合 deno.exe 拉取 4K 原画）
echo  [2] 读取同目录 cookies.txt 文件（备用登录态，绕过风控/受限）
echo  [3] 本机 Firefox 浏览器登录态（可选，不受加密限制）
echo  [4] 备用免登录模式（TV/安卓接口，部分视频可能降级 360p）
echo  [0] 返回主菜单
echo ============================================================
set "ac="
set /p ac=请选择模式 [0-4] 并回车: 

if "%ac%"=="1" goto SET_DEFAULT
if "%ac%"=="2" goto SET_COOKIES
if "%ac%"=="3" goto SET_FIREFOX
if "%ac%"=="4" goto SET_TV
if "%ac%"=="0" goto MENU
goto SWITCH_AUTH

:SET_DEFAULT
set "AUTH_NAME=标准免登录模式 (配合 deno.exe 拉取 4K/8K 原画)"
set "AUTH_ARGS="
goto MENU

:SET_COOKIES
if not exist "%BASE_DIR%cookies.txt" (
    echo.
    echo [提示] 同目录下未找到 cookies.txt，请按 SOP 导出并放入后再选择此项。
    pause
    goto SWITCH_AUTH
)
set "AUTH_NAME=自动识别 cookies.txt (备用登录态)"
set AUTH_ARGS=--cookies "%BASE_DIR%cookies.txt"
goto MENU

:SET_FIREFOX
set "AUTH_NAME=本机 Firefox 浏览器登录态"
set AUTH_ARGS=--cookies-from-browser firefox
goto MENU

:SET_TV
set "AUTH_NAME=备用免登录模式 (TV/安卓接口)"
set AUTH_ARGS=--extractor-args "youtube:player_client=tv,android"
goto MENU
