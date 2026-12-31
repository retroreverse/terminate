{ Terminate communications system. }
{$A+,B-,D+,E-,F+,G-,I-,L+,N-,O-,R-,S-,V-,X+}
{$M 16384,50000,655360}
program Terminat;
uses Overlay, BootInit, Dos, TTypes, TermVars, TermCnst, TermMain, ExecSwap, Config, TermHelp, Dialogs, TermUI, InfoText,
  ImportPB, SetupGen, ProtoCfg, ModemCfg, PortCfg, IrqProbe, UserCfg, EntryEd, Startup, TermLogo, RegForm, TermKeys,
  DialLog, MailInit, FidoMail, FileTags, HostMode, EmsProbe, AnsiAttr, EmsiLink, NodeList, CdPlayer, EmsiReq, Iemsi,
  FileTime, FaxRecv, PcxImage, CostEdit, TermUtil, ApDigi14, ApFossil, ApInt14, ExtProto, FileMgr, FileAttr, NumFmt,
  XferWin, ApUart, ApAscii, ApKermit, ApZmodem, ApYmodem, ApXmodem, ApAbsPcl, PhoneBk, CallStat, HelpList, MoreHelp,
  PhoneSrt, Dialer, RegInfo, LoginMac, ApCom, ApTimer, FileUtil, TermEmul, SoundQ, SoundTmr, ReleaseU, PhoneIO, PhoneImp,
  CpuProbe, HyperDsk, ApPort, ApMisc, DateCalc, HeapUtil, StrCase, UtilInit, WinPick, KeyInput, TaskEnv, Windows,
  MouseDrv, MenuFmt, StrUtil, HexTools, Country, ProgPath, Calendar, OverlayM, XmsDrv, OpCrt;
{$O Calendar}
{$O ProgPath}
{$O Country}
{$O HexTools}
{$O MenuFmt}
{$O Windows}
{$O WinPick}
{$O DateCalc}
{$O ApMisc}
{$O ApPort}
{$O HyperDsk}
{$O CpuProbe}
{$O PhoneImp}
{$O PhoneIO}
{$O ReleaseU}
{$O TermEmul}
{$O FileUtil}
{$O ApTimer}
{$O ApCom}
{$O LoginMac}
{$O Dialer}
{$O PhoneSrt}
{$O MoreHelp}
{$O HelpList}
{$O CallStat}
{$O PhoneBk}
{$O ApAbsPcl}
{$O ApXmodem}
{$O ApYmodem}
{$O ApZmodem}
{$O ApKermit}
{$O ApAscii}
{$O XferWin}
{$O NumFmt}
{$O FileAttr}
{$O FileMgr}
{$O ExtProto}
{$O ApInt14}
{$O ApFossil}
{$O ApDigi14}
{$O TermUtil}
{$O CostEdit}
{$O PcxImage}
{$O FaxRecv}
{$O FileTime}
{$O Iemsi}
{$O EmsiReq}
{$O CdPlayer}
{$O NodeList}
{$O EmsiLink}
{$O AnsiAttr}
{$O HostMode}
{$O FileTags}
{$O FidoMail}
{$O MailInit}
{$O DialLog}
{$O RegForm}
{$O TermLogo}
{$O Startup}
{$O EntryEd}
{$O UserCfg}
{$O IrqProbe}
{$O PortCfg}
{$O ModemCfg}
{$O ProtoCfg}
{$O SetupGen}
{$O ImportPB}
{$O InfoText}
{$O TermUI}
{$O Dialogs}
{$O TermHelp}
{$O Config}
begin
  RunTerminate;
end.
