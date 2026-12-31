{ Terminate communications system. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O-,P-,Q-,R-,S-,T-,V-,X+,Y-}
{$M 32768,50000,655360}

program TERMINAT;
uses Overlay, Dos, OpCrt, XmsDrv, OverlayM, Calendar, SmalHel4, ApmiApmo, SmalHel3, CostComp, DateCalc, ApMisc, BuffStre,
  ApPort, ApTimer, Country, ReleaseU, VideHelp, StrUtil, MenuFmt, MouseDrv, Windows, TaskEnv, ScreSave, WinPick, ObjBase,
  VtVt, PortObj, IsdnObj, SoundTmr, SoundQ, IsdnInfo, IsdnUtil, CapiIsdn, ApDigi14, ApCom, DeviDial, ApAbsPcl, ApXmodem,
  ApYmodem, ApZmodem, ApKermit, ProtHelp, CompB, ApUart, FaxTabl, ExtProto, NumFmt, PktView, FileMgr, FileTags, FileView,
  FileMana, XferWin, HyperDsk, CpuProbe, TermEmul, SmalHel2, Iemsi, ScriStac, ScriQueu, ScriVari, TFax, ApFax, FaxData,
  FaxClass, FaxQueue, FaxDial, FileLock, FaxConv, FaxCover, IrqProbe, MoreHelp, HelpList, PortCfg, FaxSetup, FaxView,
  PickCall, InteKeyb, FaxPrint, FaxRecv, FormCoun, HostNews, HostUser, HostMail, FaxPick, BitCrc, ErrTrap, CdPlayer,
  TextEdit, SmartPad, TermSess, FaxComm, ScriFunc, ListBase, StriList, ScriLabe, ScriInte, FormScri, ScriComp, ScriptUI,
  LogiDete, LoginMac, ApInt14, ApFossil, UartPort, TermEng, CommObj, PhoneSrt, CallStat, UserProf, Dialer, NodeList,
  EmsiLink, FidoMail, InfoText, ProtoMsg, TermKeys, PbFiles, PhoneUI, Startup, KeyTables, CostEdit, UserCfg, HostCfg,
  ModemCfg, ProtoCfg, SetupGen, ImportPB, EmsProbe, PbServ, Zones, TermScr, Dialogs, SetupIntl, ModemEd, ExecSwap,
  TermMain;
{$O Calendar}
{$O CostComp}
{$O DateCalc}
{$O ApMisc}
{$O BuffStre}
{$O ApPort}
{$O ApTimer}
{$O Country}
{$O ReleaseU}
{$O VideHelp}
{$O MenuFmt}
{$O Windows}
{$O WinPick}
{$O ObjBase}
{$O PortObj}
{$O IsdnObj}
{$O IsdnInfo}
{$O IsdnUtil}
{$O CapiIsdn}
{$O ApDigi14}
{$O ApCom}
{$O DeviDial}
{$O ApAbsPcl}
{$O ApXmodem}
{$O ApYmodem}
{$O ApZmodem}
{$O ApKermit}
{$O ProtHelp}
{$O CompB}
{$O FaxTabl}
{$O ExtProto}
{$O NumFmt}
{$O PktView}
{$O FileMgr}
{$O FileTags}
{$O FileView}
{$O FileMana}
{$O XferWin}
{$O HyperDsk}
{$O CpuProbe}
{$O TermEmul}
{$O SmalHel2}
{$O Iemsi}
{$O ScriStac}
{$O ScriQueu}
{$O ScriVari}
{$O TFax}
{$O ApFax}
{$O FaxClass}
{$O FaxQueue}
{$O FaxDial}
{$O FileLock}
{$O FaxConv}
{$O FaxCover}
{$O IrqProbe}
{$O MoreHelp}
{$O HelpList}
{$O PortCfg}
{$O FaxSetup}
{$O FaxView}
{$O PickCall}
{$O FaxPrint}
{$O FaxRecv}
{$O FormCoun}
{$O HostNews}
{$O HostUser}
{$O HostMail}
{$O FaxPick}
{$O ErrTrap}
{$O CdPlayer}
{$O TextEdit}
{$O SmartPad}
{$O FaxComm}
{$O ScriFunc}
{$O ListBase}
{$O StriList}
{$O ScriLabe}
{$O ScriInte}
{$O FormScri}
{$O ScriComp}
{$O ScriptUI}
{$O LoginMac}
{$O ApInt14}
{$O ApFossil}
{$O UartPort}
{$O CommObj}
{$O PhoneSrt}
{$O CallStat}
{$O UserProf}
{$O Dialer}
{$O NodeList}
{$O EmsiLink}
{$O FidoMail}
{$O InfoText}
{$O ProtoMsg}
{$O TermKeys}
{$O PbFiles}
{$O PhoneUI}
{$O Startup}
{$O KeyTables}
{$O CostEdit}
{$O UserCfg}
{$O HostCfg}
{$O ModemCfg}
{$O ProtoCfg}
{$O SetupGen}
{$O ImportPB}
{$O PbServ}
{$O Zones}
{$O TermScr}
{$O Dialogs}
{$O SetupIntl}
{$O ModemEd}
begin
  RunTerminate;
end.
