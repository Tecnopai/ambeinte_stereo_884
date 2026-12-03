@echo off
rem Empieza la transmision en vivo: los titulos dicen el TEXTO de abajo en vez
rem de lo que suena en SARA. Para otro evento, cambiar TEXTO (sin tildes aqui;
rem con tildes, editar despues EN_VIVO.txt con el Bloc de notas).
set "ARCHIVO=\\MASTERN-PC\Compartido\EN_VIVO.txt"
set "TEXTO=En Vivo Desde El Auditorio Central PAI"

powershell -NoProfile -Command "[IO.File]::WriteAllText($env:ARCHIVO, $env:TEXTO, (New-Object Text.UTF8Encoding($false)))"
if errorlevel 1 (
    echo.
    echo  ERROR: no se pudo crear %ARCHIVO%
    echo  Revise que la carpeta compartida este disponible.
    pause
    exit /b 1
)
echo.
echo  EN VIVO: en unos segundos el titulo sera
echo    "%TEXTO%"
echo.
echo  Al terminar la transmision, abrir "terminar_en_vivo".
echo  (Si se olvida, vuelve solo a SARA en 3 horas.)
timeout /t 8
