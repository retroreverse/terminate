{ Terminate communications system. }
program Terminat;

{$M 20480,50000,655360}
{$F+,O+,G+,S-}
uses
  Overlay, Run, Dos, OpCrt, XmsCall, DiskErro, DosUti31, HeapErro, StriHelp, AsynPr11, FileText,
  AsynPr10, AsynPro9, AsynPro8, CounCode, DosUti30, DosUti29, StriMess, DosUti28, MousAsse, ColoSele, TimeSlic,
  DosUti27, DosUti26, ObjeTyp7, CharTran, AnceOf, ObjeTyp6, DosUti25, SoundQ, AsynPro7, DosUti24, ConnStri, AsynPro6,
  AsynPro5, AsynPro4, AsynPro3, AsynPro2, DosUti23, ClosUser, AsynProf, ClosRe10, FileTran, DosUti22, ClosRes9, ClosList,
  ReadRese, SizeFile, DownUplo, HyperDsk, CpuProbe, TermEmul, ApInt14, ApFossil, UartPort, WritRese, CommObj, SortMenu,
  NumbRemo, LineTime, WritTime, EntrUser, ClosRes8, ConnStar, ClosRes7, DosUti21, SessTime, TimeErro, DosUti20, ApFax,
  FaxData, FaxClass, ClosRes6, ErroStat, ClosFile, FileWrit, ClosRes5, InitOpen, PathPrin, PhonEntr, PartAsse, Clos,
  FileSend, ReceAnsw, DosUti19, ClosRes4, TwoObje, FileClos, ClosRes3, DosUti18, ErrTrap, ObjeTyp5, ArchHan2, ObjeTyp4,
  ObjeTyp3, ErroAddr, StarTime, LzhRese2, LzhRese, ArchHand, ObjeTyp2, DosUti17, ObjeType, ClosRes2, SeleDire, KeybWrit,
  SendCarr, DownAsci, FidoMail, InfoText, TermKeys, LogCfg, PbFiles, PhoneUI, Startup, KeyTables, CostEdit, HostCfg,
  UserCfg, TermCfg, ModemCfg, ProtoCfg, SetupGen, ImportPB, EmsProbe, PbServ, Zones, TermScr, Dialogs, SetupIntl,
  ModemEd, ExecSwap, TermMain;
{$O ModemEd}
{$O SetupIntl}
{$O Dialogs}
{$O TermScr}
{$O Zones}
{$O PbServ}
{$O ImportPB}
{$O SetupGen}
{$O ProtoCfg}
{$O ModemCfg}
{$O TermCfg}
{$O DosUti29}
{$O DosUti30}
{$O CounCode}
{$O AsynPro8}
{$O AsynPro9}
{$O AsynPr10}
{$O FileText}
{$O DosUti31}
{$O UserCfg}
{$O HostCfg}
{$O CostEdit}
{$O KeyTables}
{$O Startup}
{$O PhoneUI}
{$O PbFiles}
{$O LogCfg}
{$O TermKeys}
{$O InfoText}
{$O FidoMail}
{$O SendCarr}
{$O KeybWrit}
{$O SeleDire}
{$O ClosRes2}
{$O ObjeType}
{$O DosUti17}
{$O ObjeTyp2}
{$O ArchHand}
{$O LzhRese}
{$O LzhRese2}
{$O StarTime}
{$O ErroAddr}
{$O ObjeTyp3}
{$O ObjeTyp4}
{$O ArchHan2}
{$O ObjeTyp5}
{$O DosUti18}
{$O ClosRes3}
{$O FileClos}
{$O TwoObje}
{$O ClosRes4}
{$O DosUti19}
{$O ReceAnsw}
{$O FileSend}
{$O Clos}
{$O PhonEntr}
{$O PathPrin}
{$O InitOpen}
{$O ClosRes5}
{$O FileWrit}
{$O ClosFile}
{$O ErroStat}
{$O ClosRes6}
{$O FaxClass}
{$O ApFax}
{$O DosUti20}
{$O TimeErro}
{$O SessTime}
{$O DosUti21}
{$O ClosRes7}
{$O ConnStar}
{$O ClosRes8}
{$O EntrUser}
{$O WritTime}
{$O LineTime}
{$O NumbRemo}
{$O SortMenu}
{$O CommObj}
{$O UartPort}
{$O ApFossil}
{$O ApInt14}
{$O TermEmul}
{$O CpuProbe}
{$O HyperDsk}
{$O DownUplo}
{$O SizeFile}
{$O ReadRese}
{$O ClosList}
{$O ClosRes9}
{$O DosUti22}
{$O FileTran}
{$O ClosRe10}
{$O ClosUser}
{$O DosUti23}
{$O AsynPro2}
{$O AsynPro3}
{$O AsynPro4}
{$O AsynPro5}
{$O AsynPro6}
{$O ConnStri}
{$O DosUti24}
{$O AsynPro7}
{$O ObjeTyp6}
{$O AnceOf}
{$O ObjeTyp7}
{$O DosUti26}
{$O ColoSele}
{$O DosUti28}
begin
  RunTerminate;
end.
