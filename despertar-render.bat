@echo off
setlocal
title ESFOCAR - Despertar microservicios en Render
echo ==========================================================
echo   ESFOCAR Estudio - Despertando los microservicios en Render
echo ==========================================================
echo.
echo En el plan gratuito, Render duerme cada servicio tras 15 minutos sin uso.
echo Despertarlos tarda alrededor de 1 a 2 minutos. Conviene hacerlo antes de una demostracion.
echo.

for %%S in (contenidos apuntes resultados) do (
    echo Despertando ms-%%S ...
    curl -s --max-time 240 -o nul -w "   ms-%%S respondio con codigo %%{http_code} en %%{time_total} s\n" https://esfocar-ms-%%S.onrender.com/actuator/health
)

echo.
echo Si los tres respondieron con codigo 200, la app ya puede sincronizar.
echo   Contenido: https://esfocar-ms-contenidos.onrender.com/api/contenidos/version
echo.
pause
