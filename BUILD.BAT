@echo off
rem Terminate 3.00 - Turbo Pascal 7.01 and Turbo Assembler 3.0
if exist DOSOUT\NUL goto exists
if exist DOSOUT\*.* goto exists
md DOSOUT
if errorlevel 1 goto end
cd DOSOUT
rem Assemble the resident routines.
tasm /ml /m3 ..\SRC\ASYNPROF.ASM,ASYNPROF.OBJ
if errorlevel 1 goto failed
tasm /ml /m3 ..\SRC\CHARTRAN.ASM,CHARTRAN.OBJ
if errorlevel 1 goto failed
tasm /ml /m3 ..\SRC\CPUPROBE.ASM,CPUPROBE.OBJ
if errorlevel 1 goto failed
tasm /ml /m3 ..\SRC\ERRTRAP.ASM,ERRTRAP.OBJ
if errorlevel 1 goto failed
tasm /ml /m3 ..\SRC\EXECSWAP.ASM,EXECSWAP.OBJ
if errorlevel 1 goto failed
tasm /ml /m3 ..\SRC\FILETEXT.ASM,FILETEXT.OBJ
if errorlevel 1 goto failed
tasm /ml /m3 ..\SRC\MOUSASSE.ASM,MOUSASSE.OBJ
if errorlevel 1 goto failed
tasm /ml /m3 ..\SRC\OPCRT.ASM,OPCRT.OBJ
if errorlevel 1 goto failed
tasm /ml /m3 ..\SRC\PARTASSE.ASM,PARTASSE.OBJ
if errorlevel 1 goto failed
tasm /ml /m3 ..\SRC\STRIHELP.ASM,STRIHELP.OBJ
if errorlevel 1 goto failed
tasm /ml /m3 ..\SRC\SYSLONG.ASM,SYSLONG.OBJ
if errorlevel 1 goto failed
tpc ..\DOS\STAGE.PAS /E.
if errorlevel 1 goto failed
rem Build the interface library, then put it aside for each driver.
stage ..\SRC\ANCEOF.INT ANCEOF.PAS
if errorlevel 1 goto failed
stage ..\SRC\APFAX.INT APFAX.PAS
if errorlevel 1 goto failed
stage ..\SRC\APFOSSIL.INT APFOSSIL.PAS
if errorlevel 1 goto failed
stage ..\SRC\APINT14.INT APINT14.PAS
if errorlevel 1 goto failed
stage ..\SRC\ARCHHAN2.INT ARCHHAN2.PAS
if errorlevel 1 goto failed
stage ..\SRC\ARCHHAND.INT ARCHHAND.PAS
if errorlevel 1 goto failed
stage ..\SRC\ASYNPR10.INT ASYNPR10.PAS
if errorlevel 1 goto failed
stage ..\SRC\ASYNPR11.INT ASYNPR11.PAS
if errorlevel 1 goto failed
stage ..\SRC\ASYNPRO2.INT ASYNPRO2.PAS
if errorlevel 1 goto failed
stage ..\SRC\ASYNPRO3.INT ASYNPRO3.PAS
if errorlevel 1 goto failed
stage ..\SRC\ASYNPRO4.INT ASYNPRO4.PAS
if errorlevel 1 goto failed
stage ..\SRC\ASYNPRO5.INT ASYNPRO5.PAS
if errorlevel 1 goto failed
stage ..\SRC\ASYNPRO6.INT ASYNPRO6.PAS
if errorlevel 1 goto failed
stage ..\SRC\ASYNPRO7.INT ASYNPRO7.PAS
if errorlevel 1 goto failed
stage ..\SRC\ASYNPRO8.INT ASYNPRO8.PAS
if errorlevel 1 goto failed
stage ..\SRC\ASYNPRO9.INT ASYNPRO9.PAS
if errorlevel 1 goto failed
stage ..\SRC\ASYNPROF.INT ASYNPROF.PAS
if errorlevel 1 goto failed
stage ..\SRC\BORLDOS.INT BORLDOS.PAS
if errorlevel 1 goto failed
stage ..\SRC\BORLOVER.INT BORLOVER.PAS
if errorlevel 1 goto failed
stage ..\SRC\CHARTRAN.INT CHARTRAN.PAS
if errorlevel 1 goto failed
stage ..\SRC\CLOS.INT CLOS.PAS
if errorlevel 1 goto failed
stage ..\SRC\CLOSFILE.INT CLOSFILE.PAS
if errorlevel 1 goto failed
stage ..\SRC\CLOSLIST.INT CLOSLIST.PAS
if errorlevel 1 goto failed
stage ..\SRC\CLOSRE10.INT CLOSRE10.PAS
if errorlevel 1 goto failed
stage ..\SRC\CLOSRES2.INT CLOSRES2.PAS
if errorlevel 1 goto failed
stage ..\SRC\CLOSRES3.INT CLOSRES3.PAS
if errorlevel 1 goto failed
stage ..\SRC\CLOSRES4.INT CLOSRES4.PAS
if errorlevel 1 goto failed
stage ..\SRC\CLOSRES5.INT CLOSRES5.PAS
if errorlevel 1 goto failed
stage ..\SRC\CLOSRES6.INT CLOSRES6.PAS
if errorlevel 1 goto failed
stage ..\SRC\CLOSRES7.INT CLOSRES7.PAS
if errorlevel 1 goto failed
stage ..\SRC\CLOSRES8.INT CLOSRES8.PAS
if errorlevel 1 goto failed
stage ..\SRC\CLOSRES9.INT CLOSRES9.PAS
if errorlevel 1 goto failed
stage ..\SRC\CLOSUSER.INT CLOSUSER.PAS
if errorlevel 1 goto failed
stage ..\SRC\COLOSELE.INT COLOSELE.PAS
if errorlevel 1 goto failed
stage ..\SRC\COMMOBJ.INT COMMOBJ.PAS
if errorlevel 1 goto failed
stage ..\SRC\CONNSTAR.INT CONNSTAR.PAS
if errorlevel 1 goto failed
stage ..\SRC\CONNSTRI.INT CONNSTRI.PAS
if errorlevel 1 goto failed
stage ..\SRC\COSTEDIT.INT COSTEDIT.PAS
if errorlevel 1 goto failed
stage ..\SRC\COUNCODE.INT COUNCODE.PAS
if errorlevel 1 goto failed
stage ..\SRC\CPUPROBE.INT CPUPROBE.PAS
if errorlevel 1 goto failed
stage ..\SRC\DIALOGS.INT DIALOGS.PAS
if errorlevel 1 goto failed
stage ..\SRC\DISKERRO.INT DISKERRO.PAS
if errorlevel 1 goto failed
stage ..\SRC\DOSUTI17.INT DOSUTI17.PAS
if errorlevel 1 goto failed
stage ..\SRC\DOSUTI18.INT DOSUTI18.PAS
if errorlevel 1 goto failed
stage ..\SRC\DOSUTI19.INT DOSUTI19.PAS
if errorlevel 1 goto failed
stage ..\SRC\DOSUTI20.INT DOSUTI20.PAS
if errorlevel 1 goto failed
stage ..\SRC\DOSUTI21.INT DOSUTI21.PAS
if errorlevel 1 goto failed
stage ..\SRC\DOSUTI22.INT DOSUTI22.PAS
if errorlevel 1 goto failed
stage ..\SRC\DOSUTI23.INT DOSUTI23.PAS
if errorlevel 1 goto failed
stage ..\SRC\DOSUTI24.INT DOSUTI24.PAS
if errorlevel 1 goto failed
stage ..\SRC\DOSUTI25.INT DOSUTI25.PAS
if errorlevel 1 goto failed
stage ..\SRC\DOSUTI26.INT DOSUTI26.PAS
if errorlevel 1 goto failed
stage ..\SRC\DOSUTI27.INT DOSUTI27.PAS
if errorlevel 1 goto failed
stage ..\SRC\DOSUTI28.INT DOSUTI28.PAS
if errorlevel 1 goto failed
stage ..\SRC\DOSUTI29.INT DOSUTI29.PAS
if errorlevel 1 goto failed
stage ..\SRC\DOSUTI30.INT DOSUTI30.PAS
if errorlevel 1 goto failed
stage ..\SRC\DOSUTI31.INT DOSUTI31.PAS
if errorlevel 1 goto failed
stage ..\SRC\DOWNASCI.INT DOWNASCI.PAS
if errorlevel 1 goto failed
stage ..\SRC\DOWNUPLO.INT DOWNUPLO.PAS
if errorlevel 1 goto failed
stage ..\SRC\EMSPROBE.INT EMSPROBE.PAS
if errorlevel 1 goto failed
stage ..\SRC\ENTRUSER.INT ENTRUSER.PAS
if errorlevel 1 goto failed
stage ..\SRC\ERROADDR.INT ERROADDR.PAS
if errorlevel 1 goto failed
stage ..\SRC\ERROSTAT.INT ERROSTAT.PAS
if errorlevel 1 goto failed
stage ..\SRC\ERRTRAP.INT ERRTRAP.PAS
if errorlevel 1 goto failed
stage ..\SRC\EXECSWAP.INT EXECSWAP.PAS
if errorlevel 1 goto failed
stage ..\SRC\FAXCLASS.INT FAXCLASS.PAS
if errorlevel 1 goto failed
stage ..\SRC\FAXDATA.INT FAXDATA.PAS
if errorlevel 1 goto failed
stage ..\SRC\FIDOMAIL.INT FIDOMAIL.PAS
if errorlevel 1 goto failed
stage ..\SRC\FILECLOS.INT FILECLOS.PAS
if errorlevel 1 goto failed
stage ..\SRC\FILESEND.INT FILESEND.PAS
if errorlevel 1 goto failed
stage ..\SRC\FILETEXT.INT FILETEXT.PAS
if errorlevel 1 goto failed
stage ..\SRC\FILETRAN.INT FILETRAN.PAS
if errorlevel 1 goto failed
stage ..\SRC\FILEWRIT.INT FILEWRIT.PAS
if errorlevel 1 goto failed
stage ..\SRC\HEAPERRO.INT HEAPERRO.PAS
if errorlevel 1 goto failed
stage ..\SRC\HOSTCFG.INT HOSTCFG.PAS
if errorlevel 1 goto failed
stage ..\SRC\HYPERDSK.INT HYPERDSK.PAS
if errorlevel 1 goto failed
stage ..\SRC\IMPORTPB.INT IMPORTPB.PAS
if errorlevel 1 goto failed
stage ..\SRC\INFOTEXT.INT INFOTEXT.PAS
if errorlevel 1 goto failed
stage ..\SRC\INITOPEN.INT INITOPEN.PAS
if errorlevel 1 goto failed
stage ..\SRC\KEYBWRIT.INT KEYBWRIT.PAS
if errorlevel 1 goto failed
stage ..\SRC\KEYTABLE.INT KEYTABLE.PAS
if errorlevel 1 goto failed
stage ..\SRC\LINETIME.INT LINETIME.PAS
if errorlevel 1 goto failed
stage ..\SRC\LOGCFG.INT LOGCFG.PAS
if errorlevel 1 goto failed
stage ..\SRC\LZHRESE.INT LZHRESE.PAS
if errorlevel 1 goto failed
stage ..\SRC\LZHRESE2.INT LZHRESE2.PAS
if errorlevel 1 goto failed
stage ..\SRC\MODEMCFG.INT MODEMCFG.PAS
if errorlevel 1 goto failed
stage ..\SRC\MODEMED.INT MODEMED.PAS
if errorlevel 1 goto failed
stage ..\SRC\MOUSASSE.INT MOUSASSE.PAS
if errorlevel 1 goto failed
stage ..\SRC\NUMBREMO.INT NUMBREMO.PAS
if errorlevel 1 goto failed
stage ..\SRC\OBJETYP2.INT OBJETYP2.PAS
if errorlevel 1 goto failed
stage ..\SRC\OBJETYP3.INT OBJETYP3.PAS
if errorlevel 1 goto failed
stage ..\SRC\OBJETYP4.INT OBJETYP4.PAS
if errorlevel 1 goto failed
stage ..\SRC\OBJETYP5.INT OBJETYP5.PAS
if errorlevel 1 goto failed
stage ..\SRC\OBJETYP6.INT OBJETYP6.PAS
if errorlevel 1 goto failed
stage ..\SRC\OBJETYP7.INT OBJETYP7.PAS
if errorlevel 1 goto failed
stage ..\SRC\OBJETYPE.INT OBJETYPE.PAS
if errorlevel 1 goto failed
stage ..\SRC\OPCRT.INT OPCRT.PAS
if errorlevel 1 goto failed
stage ..\SRC\PARTASSE.INT PARTASSE.PAS
if errorlevel 1 goto failed
stage ..\SRC\PATHPRIN.INT PATHPRIN.PAS
if errorlevel 1 goto failed
stage ..\SRC\PBFILES.INT PBFILES.PAS
if errorlevel 1 goto failed
stage ..\SRC\PBSERV.INT PBSERV.PAS
if errorlevel 1 goto failed
stage ..\SRC\PHONENTR.INT PHONENTR.PAS
if errorlevel 1 goto failed
stage ..\SRC\PHONEUI.INT PHONEUI.PAS
if errorlevel 1 goto failed
stage ..\SRC\PROTOCFG.INT PROTOCFG.PAS
if errorlevel 1 goto failed
stage ..\SRC\READRESE.INT READRESE.PAS
if errorlevel 1 goto failed
stage ..\SRC\RECEANSW.INT RECEANSW.PAS
if errorlevel 1 goto failed
stage ..\SRC\RUN.INT RUN.PAS
if errorlevel 1 goto failed
stage ..\SRC\SELEDIRE.INT SELEDIRE.PAS
if errorlevel 1 goto failed
stage ..\SRC\SENDCARR.INT SENDCARR.PAS
if errorlevel 1 goto failed
stage ..\SRC\SESSTIME.INT SESSTIME.PAS
if errorlevel 1 goto failed
stage ..\SRC\SETUPGEN.INT SETUPGEN.PAS
if errorlevel 1 goto failed
stage ..\SRC\SETUPINT.INT SETUPINT.PAS
if errorlevel 1 goto failed
stage ..\SRC\SIZEFILE.INT SIZEFILE.PAS
if errorlevel 1 goto failed
stage ..\SRC\SORTMENU.INT SORTMENU.PAS
if errorlevel 1 goto failed
stage ..\SRC\SOUNDQ.INT SOUNDQ.PAS
if errorlevel 1 goto failed
stage ..\SRC\STARTIME.INT STARTIME.PAS
if errorlevel 1 goto failed
stage ..\SRC\STARTUP.INT STARTUP.PAS
if errorlevel 1 goto failed
stage ..\SRC\STRIHELP.INT STRIHELP.PAS
if errorlevel 1 goto failed
stage ..\SRC\STRIMESS.INT STRIMESS.PAS
if errorlevel 1 goto failed
stage ..\SRC\TERMCFG.INT TERMCFG.PAS
if errorlevel 1 goto failed
stage ..\SRC\TERMEMUL.INT TERMEMUL.PAS
if errorlevel 1 goto failed
stage ..\SRC\TERMINAT.INT TERMINAT.PAS
if errorlevel 1 goto failed
stage ..\SRC\TERMKEYS.INT TERMKEYS.PAS
if errorlevel 1 goto failed
stage ..\SRC\TERMMAIN.INT TERMMAIN.PAS
if errorlevel 1 goto failed
stage ..\SRC\TERMSCR.INT TERMSCR.PAS
if errorlevel 1 goto failed
stage ..\SRC\TIMEERRO.INT TIMEERRO.PAS
if errorlevel 1 goto failed
stage ..\SRC\TIMESLIC.INT TIMESLIC.PAS
if errorlevel 1 goto failed
stage ..\SRC\TWOOBJE.INT TWOOBJE.PAS
if errorlevel 1 goto failed
stage ..\SRC\UARTPORT.INT UARTPORT.PAS
if errorlevel 1 goto failed
stage ..\SRC\USERCFG.INT USERCFG.PAS
if errorlevel 1 goto failed
stage ..\SRC\WRITRESE.INT WRITRESE.PAS
if errorlevel 1 goto failed
stage ..\SRC\WRITTIME.INT WRITTIME.PAS
if errorlevel 1 goto failed
stage ..\SRC\XMSCALL.INT XMSCALL.PAS
if errorlevel 1 goto failed
stage ..\SRC\ZONES.INT ZONES.PAS
if errorlevel 1 goto failed
stage ..\SRC\TTYPES.PAS TTYPES.PAS
if errorlevel 1 goto failed
stage ..\SRC\TERMCNST.PAS TERMCNST.PAS
if errorlevel 1 goto failed
stage ..\SRC\TERMVARS.PAS TERMVARS.PAS
if errorlevel 1 goto failed
stage ..\SRC\DOSUTI32.PAS DOSUTI32.PAS
if errorlevel 1 goto failed
stage ..\SRC\DOSUTI33.PAS DOSUTI33.PAS
if errorlevel 1 goto failed
tpc /GP /$A+ /$G+ /$S- /$R- /$I- /$V- /$X+ /$F+ /$O+ /$B- /$N- /$E- /M DOSUTI33.PAS
if errorlevel 1 goto failed
md INTF
if errorlevel 1 goto failed
copy *.TPU INTF > nul
if errorlevel 1 goto failed
del *.PAS
rem Link the DOS library and long integer drivers.
copy ..\SRC\DOSUTI35.PAS > nul
if errorlevel 1 goto failed
tpc /GP /$G+ /$X+ DOSUTI35.PAS
if errorlevel 1 goto failed
copy ..\SRC\DOSUTI36.PAS > nul
if errorlevel 1 goto failed
tpc /GD /$G+ DOSUTI36.PAS
if errorlevel 1 goto failed
copy ..\SRC\DOSUTI37.PAS > nul
if errorlevel 1 goto failed
tpc /GP /$A+ /$G+ /$S- /$R- /$I- /$V- /$X+ /$F+ /$O+ /$B- /$N- /$E- /M DOSUTI37.PAS
if errorlevel 1 goto failed
md UNITS
if errorlevel 1 goto failed
rem Compile each unit with its own driver and data layout.
call ..\DOS\UNIT.BAT TERMMAIN
call ..\DOS\UNIT.BAT EXECSWAP
call ..\DOS\UNIT.BAT EMSPROBE
call ..\DOS\UNIT.BAT DOWNASCI
call ..\DOS\UNIT.BAT ERRTRAP
call ..\DOS\UNIT.BAT PARTASSE
call ..\DOS\UNIT.BAT FAXDATA
call ..\DOS\UNIT.BAT WRITRESE
call ..\DOS\UNIT.BAT ASYNPROF
call ..\DOS\UNIT.BAT SOUNDQ
call ..\DOS\UNIT.BAT DOSUTI25
call ..\DOS\UNIT.BAT CHARTRAN
call ..\DOS\UNIT.BAT DOSUTI27
call ..\DOS\UNIT.BAT TIMESLIC
call ..\DOS\UNIT.BAT MOUSASSE
call ..\DOS\UNIT.BAT STRIMESS
call ..\DOS\UNIT.BAT ASYNPR11
call ..\DOS\UNIT.BAT STRIHELP
call ..\DOS\UNIT.BAT HEAPERRO
call ..\DOS\UNIT.BAT DISKERRO
call ..\DOS\UNIT.BAT XMSCALL
call ..\DOS\UNIT.BAT OPCRT
call ..\DOS\UNIT.BAT RUN
call ..\DOS\UNIT.BAT MODEMED
call ..\DOS\UNIT.BAT SETUPINT
call ..\DOS\UNIT.BAT DIALOGS
call ..\DOS\UNIT.BAT TERMSCR
call ..\DOS\UNIT.BAT ZONES
call ..\DOS\UNIT.BAT PBSERV
call ..\DOS\UNIT.BAT IMPORTPB
call ..\DOS\UNIT.BAT SETUPGEN
call ..\DOS\UNIT.BAT PROTOCFG
call ..\DOS\UNIT.BAT MODEMCFG
call ..\DOS\UNIT.BAT TERMCFG
call ..\DOS\UNIT.BAT USERCFG
call ..\DOS\UNIT.BAT HOSTCFG
call ..\DOS\UNIT.BAT COSTEDIT
call ..\DOS\UNIT.BAT KEYTABLE
call ..\DOS\UNIT.BAT STARTUP
call ..\DOS\UNIT.BAT PHONEUI /DShortHead
call ..\DOS\UNIT.BAT PBFILES
call ..\DOS\UNIT.BAT LOGCFG
call ..\DOS\UNIT.BAT TERMKEYS /DShortHead
call ..\DOS\UNIT.BAT INFOTEXT
call ..\DOS\UNIT.BAT FIDOMAIL
call ..\DOS\UNIT.BAT SENDCARR
call ..\DOS\UNIT.BAT KEYBWRIT
call ..\DOS\UNIT.BAT SELEDIRE
call ..\DOS\UNIT.BAT CLOSRES2 /DMidHead
call ..\DOS\UNIT.BAT OBJETYPE /DTailHead
call ..\DOS\UNIT.BAT DOSUTI17
call ..\DOS\UNIT.BAT OBJETYP2 /DMidHead
call ..\DOS\UNIT.BAT ARCHHAND /DShortHead
call ..\DOS\UNIT.BAT LZHRESE /DShortHead
call ..\DOS\UNIT.BAT LZHRESE2 /DShortHead
call ..\DOS\UNIT.BAT STARTIME
call ..\DOS\UNIT.BAT ERROADDR
call ..\DOS\UNIT.BAT OBJETYP3 /DTailHead
call ..\DOS\UNIT.BAT OBJETYP4 /DShortHead
call ..\DOS\UNIT.BAT ARCHHAN2 /DShortHead
call ..\DOS\UNIT.BAT OBJETYP5 /DShortHead
call ..\DOS\UNIT.BAT DOSUTI18
call ..\DOS\UNIT.BAT CLOSRES3
call ..\DOS\UNIT.BAT FILECLOS /DShortHead
call ..\DOS\UNIT.BAT TWOOBJE /DSmallHead
call ..\DOS\UNIT.BAT CLOSRES4
call ..\DOS\UNIT.BAT DOSUTI19
call ..\DOS\UNIT.BAT RECEANSW
call ..\DOS\UNIT.BAT FILESEND
call ..\DOS\UNIT.BAT CLOS
call ..\DOS\UNIT.BAT PHONENTR
call ..\DOS\UNIT.BAT PATHPRIN
call ..\DOS\UNIT.BAT INITOPEN
call ..\DOS\UNIT.BAT CLOSRES5
call ..\DOS\UNIT.BAT FILEWRIT
call ..\DOS\UNIT.BAT CLOSFILE
call ..\DOS\UNIT.BAT ERROSTAT
call ..\DOS\UNIT.BAT CLOSRES6
call ..\DOS\UNIT.BAT FAXCLASS
call ..\DOS\UNIT.BAT APFAX
call ..\DOS\UNIT.BAT DOSUTI20
call ..\DOS\UNIT.BAT TIMEERRO
call ..\DOS\UNIT.BAT SESSTIME
call ..\DOS\UNIT.BAT DOSUTI21
call ..\DOS\UNIT.BAT CLOSRES7
call ..\DOS\UNIT.BAT CONNSTAR
call ..\DOS\UNIT.BAT CLOSRES8
call ..\DOS\UNIT.BAT ENTRUSER
call ..\DOS\UNIT.BAT WRITTIME
call ..\DOS\UNIT.BAT LINETIME
call ..\DOS\UNIT.BAT NUMBREMO
call ..\DOS\UNIT.BAT SORTMENU
call ..\DOS\UNIT.BAT COMMOBJ /DMidHead
call ..\DOS\UNIT.BAT UARTPORT
call ..\DOS\UNIT.BAT APFOSSIL
call ..\DOS\UNIT.BAT APINT14
call ..\DOS\UNIT.BAT TERMEMUL
call ..\DOS\UNIT.BAT CPUPROBE
call ..\DOS\UNIT.BAT HYPERDSK
call ..\DOS\UNIT.BAT DOWNUPLO
call ..\DOS\UNIT.BAT SIZEFILE
call ..\DOS\UNIT.BAT READRESE
call ..\DOS\UNIT.BAT CLOSLIST
call ..\DOS\UNIT.BAT CLOSRES9
call ..\DOS\UNIT.BAT DOSUTI22
call ..\DOS\UNIT.BAT FILETRAN
call ..\DOS\UNIT.BAT CLOSRE10
call ..\DOS\UNIT.BAT CLOSUSER
call ..\DOS\UNIT.BAT DOSUTI23
call ..\DOS\UNIT.BAT ASYNPRO2
call ..\DOS\UNIT.BAT ASYNPRO3
call ..\DOS\UNIT.BAT ASYNPRO4
call ..\DOS\UNIT.BAT ASYNPRO5
call ..\DOS\UNIT.BAT ASYNPRO6
call ..\DOS\UNIT.BAT CONNSTRI
call ..\DOS\UNIT.BAT DOSUTI24
call ..\DOS\UNIT.BAT ASYNPRO7
call ..\DOS\UNIT.BAT OBJETYP6 /DShortHead
call ..\DOS\UNIT.BAT ANCEOF /DSmallHead
call ..\DOS\UNIT.BAT OBJETYP7 /DShortHead
call ..\DOS\UNIT.BAT DOSUTI26
call ..\DOS\UNIT.BAT COLOSELE
call ..\DOS\UNIT.BAT DOSUTI28
call ..\DOS\UNIT.BAT DOSUTI29
call ..\DOS\UNIT.BAT DOSUTI30
call ..\DOS\UNIT.BAT COUNCODE
call ..\DOS\UNIT.BAT ASYNPRO8
call ..\DOS\UNIT.BAT ASYNPRO9
call ..\DOS\UNIT.BAT ASYNPR10
call ..\DOS\UNIT.BAT FILETEXT
call ..\DOS\UNIT.BAT DOSUTI31
if exist FAILED goto failed
echo Units compiled. Run python3 build.py on the host for the
echo byte-exact TPU and overlay link and installer comparison.
goto done
:failed
echo Build stopped. Check the compiler messages.
:done
cd ..
goto end
:exists
echo Rename or remove DOSOUT before starting a new build.
:end
