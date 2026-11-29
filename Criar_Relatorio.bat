@echo off
chcp 65001 > nul
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Novo_Relatorio.ps1"
if %errorlevel% neq 0 (
    echo.
    echo Ocorreu um erro ao executar o script. Verifique a mensagem acima.
    pause
)
