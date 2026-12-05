@echo off
chcp 65001 >nul
cd /d "%~dp0"

:: 先启动服务器（后台运行）
start "" /b python -m http.server 8090

:: 延迟 3 秒（可根据需要调整秒数，/nobreak 表示按键不能跳过）
timeout /t 3 /nobreak >nul

:: 再打开浏览器
start "" "http://127.0.0.1:8090"
