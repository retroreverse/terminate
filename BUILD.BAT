@echo off
rem Terminate 5.00 - Turbo Pascal 7.00 and Turbo Assembler 3.0
if exist DOSOUT\NUL goto exists
if exist DOSOUT\*.* goto exists
md DOSOUT
if errorlevel 1 goto end
cd DOSOUT
rem Assemble the resident routines.
tasm /mu /m2 ..\SRC\BITA.ASM,BITA.OBJ
if errorlevel 1 goto failed
tasm /mu /m2 ..\SRC\CHARSETS.ASM,CHARSETS.OBJ
if errorlevel 1 goto failed
tasm /mu /m2 ..\SRC\CPUTYPE.ASM,CPUTYPE.OBJ
if errorlevel 1 goto failed
tasm /mu /m2 ..\SRC\CRTA.ASM,CRTA.OBJ
if errorlevel 1 goto failed
tasm /mu /m2 ..\SRC\DISKA.ASM,DISKA.OBJ
if errorlevel 1 goto failed
tasm /mu /m2 ..\SRC\EXECSWAP.ASM,EXECSWAP.OBJ
if errorlevel 1 goto failed
tasm /mu /m2 ..\SRC\KEYINT.ASM,KEYINT.OBJ
if errorlevel 1 goto failed
tasm /mu /m2 ..\SRC\MISCA.ASM,MISCA.OBJ
if errorlevel 1 goto failed
tasm /mu /m2 ..\SRC\STRCASE.ASM,STRCASE.OBJ
if errorlevel 1 goto failed
tasm /mu /m2 ..\SRC\SYSLONG.ASM,SYSLONG.OBJ
if errorlevel 1 goto failed
tasm /mu /m2 ..\SRC\UARTISR.ASM,UARTISR.OBJ
if errorlevel 1 goto failed
tpc ..\DOS\STAGE.PAS /E.
if errorlevel 1 goto failed
copy ..\SRC\SYSLONG.PAS > nul
if errorlevel 1 goto failed
tpc /B SYSLONG.PAS
if errorlevel 1 goto failed
rem Rebuild IMPORTS from the unit interface before every compile.
call ..\DOS\UNIT.BAT APABSPCL
call ..\DOS\UNIT.BAT APCOM
call ..\DOS\UNIT.BAT APDIGI14
call ..\DOS\UNIT.BAT APFAX
call ..\DOS\UNIT.BAT APFAX2
call ..\DOS\UNIT.BAT APFOSSIL
call ..\DOS\UNIT.BAT APINT14
call ..\DOS\UNIT.BAT APKERMIT
call ..\DOS\UNIT.BAT APMISC
call ..\DOS\UNIT.BAT APPORT
call ..\DOS\UNIT.BAT APTIMER
call ..\DOS\UNIT.BAT APUART
call ..\DOS\UNIT.BAT APXMODEM
call ..\DOS\UNIT.BAT APYMODEM
call ..\DOS\UNIT.BAT APZMODEM
call ..\DOS\UNIT.BAT APMIAPMO
call ..\DOS\UNIT.BAT BITCRC
call ..\DOS\UNIT.BAT BUFFSTRE
call ..\DOS\UNIT.BAT CALENDAR
call ..\DOS\UNIT.BAT CALLSTAT
call ..\DOS\UNIT.BAT CAPIISDN
call ..\DOS\UNIT.BAT CDPLAYER
call ..\DOS\UNIT.BAT COMMOBJ
call ..\DOS\UNIT.BAT COMPB
call ..\DOS\UNIT.BAT COSTCOMP
call ..\DOS\UNIT.BAT COSTEDIT
call ..\DOS\UNIT.BAT COUNTRY
call ..\DOS\UNIT.BAT CPUPROB2
call ..\DOS\UNIT.BAT CPUPROB3
call ..\DOS\UNIT.BAT CPUPROBE
call ..\DOS\UNIT.BAT DATECALC
call ..\DOS\UNIT.BAT DEVIDIAL
call ..\DOS\UNIT.BAT DIALER
call ..\DOS\UNIT.BAT DIALOGS
call ..\DOS\UNIT.BAT DOSUTI38
call ..\DOS\UNIT.BAT DOSUTI39
call ..\DOS\UNIT.BAT DOSUTI40
call ..\DOS\UNIT.BAT DOSUTI41
call ..\DOS\UNIT.BAT DOSUTI42
call ..\DOS\UNIT.BAT DOSUTI43
call ..\DOS\UNIT.BAT DOSUTI44
call ..\DOS\UNIT.BAT DOSUTI45
call ..\DOS\UNIT.BAT DOSUTI46
call ..\DOS\UNIT.BAT DOSUTI47
call ..\DOS\UNIT.BAT EMSPROBE
call ..\DOS\UNIT.BAT EMSILINK
call ..\DOS\UNIT.BAT ERRTRAP
call ..\DOS\UNIT.BAT EXECSWAP
call ..\DOS\UNIT.BAT EXTPROTO
call ..\DOS\UNIT.BAT FAXCLASS
call ..\DOS\UNIT.BAT FAXCOMM
call ..\DOS\UNIT.BAT FAXCOMM2
call ..\DOS\UNIT.BAT FAXCONV
call ..\DOS\UNIT.BAT FAXCOVER
call ..\DOS\UNIT.BAT FAXDATA
call ..\DOS\UNIT.BAT FAXDIAL
call ..\DOS\UNIT.BAT FAXPICK
call ..\DOS\UNIT.BAT FAXPRINT
call ..\DOS\UNIT.BAT FAXQUEUE
call ..\DOS\UNIT.BAT FAXRECV
call ..\DOS\UNIT.BAT FAXSETUP
call ..\DOS\UNIT.BAT FAXTABL
call ..\DOS\UNIT.BAT FAXVIEW
call ..\DOS\UNIT.BAT FIDOMAIL
call ..\DOS\UNIT.BAT FILELOCK
call ..\DOS\UNIT.BAT FILEMANA
call ..\DOS\UNIT.BAT FILEMGR
call ..\DOS\UNIT.BAT FILETAGS
call ..\DOS\UNIT.BAT FILEVIEW
call ..\DOS\UNIT.BAT FORMCOUN
call ..\DOS\UNIT.BAT FORMSCRI
call ..\DOS\UNIT.BAT HELPLIST
call ..\DOS\UNIT.BAT HOSTCFG
call ..\DOS\UNIT.BAT HOSTMAIL
call ..\DOS\UNIT.BAT HOSTMESS
call ..\DOS\UNIT.BAT HOSTMODE
call ..\DOS\UNIT.BAT HOSTNEWS
call ..\DOS\UNIT.BAT HOSTUSE2
call ..\DOS\UNIT.BAT HOSTUSE3
call ..\DOS\UNIT.BAT HOSTUSER
call ..\DOS\UNIT.BAT HYPERDS2
call ..\DOS\UNIT.BAT HYPERDS3
call ..\DOS\UNIT.BAT HYPERDSK
call ..\DOS\UNIT.BAT IEMSI
call ..\DOS\UNIT.BAT IMPORTPB
call ..\DOS\UNIT.BAT INFOTEXT
call ..\DOS\UNIT.BAT INTEKEYB
call ..\DOS\UNIT.BAT IRQPROBE
call ..\DOS\UNIT.BAT ISDNINFO
call ..\DOS\UNIT.BAT ISDNOBJ
call ..\DOS\UNIT.BAT ISDNUTIL
call ..\DOS\UNIT.BAT KEYTABLE
call ..\DOS\UNIT.BAT LISTBASE
call ..\DOS\UNIT.BAT LOGIDETE
call ..\DOS\UNIT.BAT LOGINMAC
call ..\DOS\UNIT.BAT MENUFMT
call ..\DOS\UNIT.BAT MODEMCFG
call ..\DOS\UNIT.BAT MODEMED
call ..\DOS\UNIT.BAT MOREHELP
call ..\DOS\UNIT.BAT MOUSEDRV
call ..\DOS\UNIT.BAT NODELIST
call ..\DOS\UNIT.BAT NUMFMT
call ..\DOS\UNIT.BAT OBJBASE
call ..\DOS\UNIT.BAT OPCRT
call ..\DOS\UNIT.BAT OVERLAYM
call ..\DOS\UNIT.BAT PBFILES
call ..\DOS\UNIT.BAT PBSERV
call ..\DOS\UNIT.BAT PHONESRT
call ..\DOS\UNIT.BAT PHONEUI
call ..\DOS\UNIT.BAT PICKCALL
call ..\DOS\UNIT.BAT PKTVIEW
call ..\DOS\UNIT.BAT PORTCFG
call ..\DOS\UNIT.BAT PORTOBJ
call ..\DOS\UNIT.BAT PROTHELP
call ..\DOS\UNIT.BAT PROTOCFG
call ..\DOS\UNIT.BAT PROTOMSG
call ..\DOS\UNIT.BAT RELEASEU
call ..\DOS\UNIT.BAT SCRESAVE
call ..\DOS\UNIT.BAT SCRICOMP
call ..\DOS\UNIT.BAT SCRIFUNC
call ..\DOS\UNIT.BAT SCRIINTE
call ..\DOS\UNIT.BAT SCRILABE
call ..\DOS\UNIT.BAT SCRIQUEU
call ..\DOS\UNIT.BAT SCRISTAC
call ..\DOS\UNIT.BAT SCRIVARI
call ..\DOS\UNIT.BAT SCRIPTUI
call ..\DOS\UNIT.BAT SETUPGEN
call ..\DOS\UNIT.BAT SETUPINT
call ..\DOS\UNIT.BAT SMALHEL2
call ..\DOS\UNIT.BAT SMALHEL3
call ..\DOS\UNIT.BAT SMALHEL4
call ..\DOS\UNIT.BAT SMARTPAD
call ..\DOS\UNIT.BAT SOUNDQ
call ..\DOS\UNIT.BAT SOUNDTMR
call ..\DOS\UNIT.BAT STARTUP
call ..\DOS\UNIT.BAT STRUTIL
call ..\DOS\UNIT.BAT STRILIST
call ..\DOS\UNIT.BAT TFAX
call ..\DOS\UNIT.BAT TASKENV
call ..\DOS\UNIT.BAT TERMCFG
call ..\DOS\UNIT.BAT TERMCNST
call ..\DOS\UNIT.BAT TERMEMUL
call ..\DOS\UNIT.BAT TERMENG
call ..\DOS\UNIT.BAT TERMKEYS
call ..\DOS\UNIT.BAT TERMMAIN
call ..\DOS\UNIT.BAT TERMSCR
call ..\DOS\UNIT.BAT TERMSESS
call ..\DOS\UNIT.BAT TEXTEDIT
call ..\DOS\UNIT.BAT UARTPORT
call ..\DOS\UNIT.BAT USERCFG
call ..\DOS\UNIT.BAT USERPROF
call ..\DOS\UNIT.BAT VIDEHELP
call ..\DOS\UNIT.BAT WINPICK
call ..\DOS\UNIT.BAT WINDOWS
call ..\DOS\UNIT.BAT XFERWIN
call ..\DOS\UNIT.BAT XMSDRV
call ..\DOS\UNIT.BAT ZONES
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
