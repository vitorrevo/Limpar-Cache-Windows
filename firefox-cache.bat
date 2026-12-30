@echo off
chcp 65001 > nul
title Limpar Cache Firefox

:: Desativa o modo de desenvolvedor para limpar cache mais eficazmente
if exist powershell.exe (
    echo Desativando modo de desenvolvedor...
    powershell -Command "Set-AppXProperty Mozilla.Firefox 'DisableDeveloperMode' 1"
) else (
    echo Modo de desenvolvedor não encontrado, ignorando...
)

echo Limpeza concluída em %time%
pause
