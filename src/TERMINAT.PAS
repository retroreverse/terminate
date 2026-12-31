{ Terminate communications system. }
{$O-,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
{$M 16384,50000,655360}

program Terminat;
uses BootInit, OpCrt, XmsDrv, OverlayM, Calendar, UtilInit, StrCase, HeapUtil, DateCalc, ApMisc, ApPort, ProgPath,
  Country, ReleaseU, HexTools, StrUtil, MenuFmt, MouseDrv, Windows, TaskEnv, KeyInput, WinPick, ApTimer, ApCom, ApAbsPcl,
  ApXmodem, ApYmodem, ApZmodem, ApKermit, ApAscii, ProtoMsg, ApUart, FileUtil, XferWin, NumFmt, FileAttr, FileMgr,
  FileTags, FileView, FileMana, ExtProto, HyperDsk, CpuProbe, SoundTmr, SoundQ, TermEmul, ApInt14, ApFossil, ApDigi14,
  TermEng, PhoneSrt, MoreHelp, HelpList, CallStat, PhoneBk, SmartPad, Dialer, NodeList, FileTime, Iemsi, EmsiLink,
  TermLogo, ApFax, FaxData, FaxClass, FaxQueue, FaxDial, FileLock, FaxConv, FaxCover, FaxInit, FaxSetup, PickCall,
  VideoHW, FaxPrint, FaxRecv, FaxPick, EmsiReq, ErrTrap, Version, CdPlayer, ScriptUI, TermKeys, ModeList, TransEd,
  AnsiAttr, HostMode, FidoMail, TermUtil, PhoneImp, PhoneIO, Startup, RegInfo, CostEdit, EntryEd, UserCfg, HostCfg,
  IrqProbe, PortCfg, ModemCfg, ProtoCfg, SetupGen, ImportPB, EmsProbe, InfoText, Zones, TermUI, Dialogs, TermHelp, Config,
  ExecSwap, TermMain;
{$O Calendar}
{$O DateCalc}
{$O ApMisc}
{$O ApPort}
{$O ProgPath}
{$O Country}
{$O ReleaseU}
{$O HexTools}
{$O MenuFmt}
{$O Windows}
{$O WinPick}
{$O ApTimer}
{$O ApCom}
{$O ApAbsPcl}
{$O ApXmodem}
{$O ApYmodem}
{$O ApZmodem}
{$O ApKermit}
{$O ApAscii}
{$O ProtoMsg}
{$O FileUtil}
{$O XferWin}
{$O NumFmt}
{$O FileAttr}
{$O FileMgr}
{$O FileTags}
{$O FileView}
{$O FileMana}
{$O ExtProto}
{$O HyperDsk}
{$O CpuProbe}
{$O TermEmul}
{$O ApInt14}
{$O ApFossil}
{$O ApDigi14}
{$O PhoneSrt}
{$O MoreHelp}
{$O HelpList}
{$O CallStat}
{$O PhoneBk}
{$O SmartPad}
{$O Dialer}
{$O NodeList}
{$O FileTime}
{$O Iemsi}
{$O EmsiLink}
{$O TermLogo}
{$O ApFax}
{$O FaxClass}
{$O FaxQueue}
{$O FaxDial}
{$O FileLock}
{$O FaxConv}
{$O FaxCover}
{$O FaxInit}
{$O FaxSetup}
{$O PickCall}
{$O FaxPrint}
{$O FaxRecv}
{$O FaxPick}
{$O EmsiReq}
{$O Version}
{$O CdPlayer}
{$O ScriptUI}
{$O ModeList}
{$O TransEd}
{$O AnsiAttr}
{$O HostMode}
{$O FidoMail}
{$O TermUtil}
{$O PhoneImp}
{$O PhoneIO}
{$O Startup}
{$O RegInfo}
{$O CostEdit}
{$O EntryEd}
{$O UserCfg}
{$O HostCfg}
{$O IrqProbe}
{$O PortCfg}
{$O ModemCfg}
{$O ProtoCfg}
{$O SetupGen}
{$O ImportPB}
{$O InfoText}
{$O Zones}
{$O TermUI}
{$O Dialogs}
{$O TermHelp}
{$O Config}
begin
  RunTerminate;
end.
