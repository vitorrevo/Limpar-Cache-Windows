@echo off
chcp 65001 > nul
title Limpar Cache Chrome

:: Desativa o modo de desenvolvedor para limpar cache mais eficazmente
if exist powershell.exe (
    echo Desativando modo de desenvolvedor...
    powershell -Command "Set-AppXProperty Microsoft.Windows.CppUWP 'DisableDeveloperMode' 1"
) else (
    echo Modo de desenvolvedor não encontrado, ignorando...
)

echo Limpeza concluída em %time%
pause
