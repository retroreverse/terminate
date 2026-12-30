{ Terminate communications system. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O-,P-,Q-,R-,S-,T-,V-,X+,Y-}
{$M 49152,50000,655360}

program Terminat;
uses Overlay, Dos, OpCrt, XmsDrv, OverlayM, Calendar, SmalHel4, ApmiApmo, SmalHel3, CostComp, DateCalc, ApMisc, BuffStre,
  ApPort, ApTimer, Country, ReleaseU, VideHelp, StrUtil, MenuFmt, MouseDrv, Windows, TaskEnv, ScreSave, WinPick, ObjBase,
  VtVt, PortObj, IsdnObj, SoundTmr, SoundQ, IsdnInfo, IsdnUtil, CapiIsdn, ApDigi14, ApCom, DeviDial, ApAbsPcl, ApXmodem,
  ApYmodem, ApZmodem, ApKermit, ProtHelp, CompB, NumFmt, BitCrc, ScriStac, ScriQueu, ScriVari, ScriFunc, ListBase,
  StriList, ScriLabe, ScriInte, FormScri, TFax, ApFax, FaxData, FaxTabl, ApUart, FaxClass, FaxQueue, FaxDial, PktView,
  FileMgr, FileTags, FileView, FileMana, FileLock, FaxConv, FaxCover, IrqProbe, MoreHelp, HelpList, PortCfg, FaxSetup,
  FaxView, PickCall, SmalHel2, Iemsi, NodeList, EmsiLink, InteKeyb, FaxPrint, FaxRecv, FormCoun, HyperDsk, CpuProbe,
  TermEmul, HostMess, HostNews, HostMail, HostMode, HostUser, FaxPick, ScriComp, SmartPad, LogiDete, TextEdit, LoginMac,
  TermSess, ScriptUI, FaxComm, ErrTrap, CdPlayer, ExtProto, XferWin, ApInt14, ApFossil, UartPort, TermEng, CommObj,
  PhoneSrt, CallStat, UserProf, Dialer, FidoMail, InfoText, ProtoMsg, TermKeys, PbFiles, PhoneUI, Startup, KeyTables,
  CostEdit, HostCfg, UserCfg, TermCfg, ModemCfg, ProtoCfg, SetupGen, ImportPB, EmsProbe, PbServ, Zones, TermScr, Dialogs,
  SetupIntl, ModemEd, ExecSwap, TermMain;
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
{$O NumFmt}
{$O ScriStac}
{$O ScriQueu}
{$O ScriVari}
{$O ScriFunc}
{$O ListBase}
{$O StriList}
{$O ScriLabe}
{$O ScriInte}
{$O FormScri}
{$O TFax}
{$O ApFax}
{$O FaxTabl}
{$O FaxClass}
{$O FaxQueue}
{$O FaxDial}
{$O PktView}
{$O FileMgr}
{$O FileTags}
{$O FileView}
{$O FileMana}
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
{$O SmalHel2}
{$O Iemsi}
{$O NodeList}
{$O EmsiLink}
{$O FaxPrint}
{$O FaxRecv}
{$O FormCoun}
{$O HyperDsk}
{$O CpuProbe}
{$O TermEmul}
{$O HostMess}
{$O HostNews}
{$O HostMail}
{$O HostMode}
{$O HostUser}
{$O ScriComp}
{$O SmartPad}
{$O TextEdit}
{$O LoginMac}
{$O ScriptUI}
{$O FaxComm}
{$O ErrTrap}
{$O CdPlayer}
{$O ExtProto}
{$O XferWin}
{$O ApInt14}
{$O ApFossil}
{$O UartPort}
{$O CommObj}
{$O PhoneSrt}
{$O CallStat}
{$O UserProf}
{$O Dialer}
{$O FidoMail}
{$O InfoText}
{$O ProtoMsg}
{$O TermKeys}
{$O PbFiles}
{$O PhoneUI}
{$O Startup}
{$O KeyTables}
{$O CostEdit}
{$O HostCfg}
{$O UserCfg}
{$O TermCfg}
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
