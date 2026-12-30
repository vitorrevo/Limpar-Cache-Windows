@echo off
chcp 65001 > nul
title Limpar Cache DNS

:: Verifica se existe o arquivo de registro do Windows
if exist regedit.exe (
    echo Removendo registros antigos do DNS...
    net stop dns
    net use \NUL: CON: /delete /t 2>nul 2>&1
    net use \NUL: CON: /delete /t 2>nul 2>&1
    net use \NUL: LPT1: /delete /t 2>nul 2>&1
) else (
    echo Cache DNS não encontrado, ignorando...
)

echo Limpeza concluída em %time%
pause
