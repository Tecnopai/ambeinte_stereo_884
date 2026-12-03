@echo off
rem Termina la transmision en vivo: vuelven los titulos de SARA.
set "ARCHIVO=\\MASTERN-PC\Compartido\EN_VIVO.txt"

if exist "%ARCHIVO%" del "%ARCHIVO%"
if exist "%ARCHIVO%" (
    echo.
    echo  ERROR: no se pudo borrar %ARCHIVO%
    pause
    exit /b 1
)
echo.
echo  Fin del en vivo: en unos segundos vuelven los titulos de SARA.
timeout /t 6
