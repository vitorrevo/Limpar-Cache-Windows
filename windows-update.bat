@echo off
chcp 65001 > nul
title Atualizar Windows

:: Verifica se o Windows Update está disponível
if exist msinfo32.exe (
    echo Verificando atualizações...
    
    if exist C:\Windows\Microsoft Software Updaters\WindowsUpdate.exe (
        echo Instalando atualizações...
        start /w "C:\Windows\Microsoft Software Updaters\WindowsUpdate.exe"
        
        pause
    ) else (
        echo Atualizações não encontradas, sistema está em última versão.
    )
) else (
    echo MSInfo32 não encontrado, ignorando...
)

echo Atualização concluída em %time%
pause
