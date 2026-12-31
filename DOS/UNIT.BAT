@echo off
if exist FAILED goto end
stage ..\SRC\%1.PAS %1.PAS
if errorlevel 1 goto failed
stage ..\SRC\%1.DRV M.PAS
if errorlevel 1 goto failed
del %1.TPU
if "%2"=="" goto compile
del TERMCNST.TPU
del DOSUTI32.TPU
copy ..\SRC\TERMCNST.PAS > nul
copy ..\SRC\DOSUTI32.PAS > nul
:compile
tpc /GP /$A+ /$G+ /$S- /$R- /$I- /$V- /$X+ /$F+ /$O+ /$B- /$N- /$E- /M %2 M.PAS
if errorlevel 1 goto failed
if not exist %1.TPU goto failed
copy %1.TPU UNITS > nul
if errorlevel 1 goto failed
del %1.PAS
copy INTF\%1.TPU > nul
if "%2"=="" goto end
del TERMCNST.PAS
del DOSUTI32.PAS
copy INTF\TERMCNST.TPU > nul
copy INTF\DOSUTI32.TPU > nul
goto end
:failed
echo %1>FAILED
:end
