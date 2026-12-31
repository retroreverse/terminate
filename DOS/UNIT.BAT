@echo off
if exist FAILED goto end
if "%2"=="HEADER" goto header
copy ..\SRC\%1.PAS %1.PAS > nul
if errorlevel 1 goto failed
goto compile
:header
passone %1
if errorlevel 1 goto failed
:compile
tpc /GD /L %1.PAS
if not errorlevel 1 goto end
:failed
echo %1>FAILED
:end
