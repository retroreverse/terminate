@echo off
if exist FAILED goto end
stage ..\SRC\%1.PAS %1.PAS
if errorlevel 1 goto failed
copy ..\SRC\%1.EXT IMPORTS.PAS > nul
if errorlevel 1 goto failed
tpc /B %1.PAS
if not errorlevel 1 goto end
:failed
echo %1>FAILED
:end
