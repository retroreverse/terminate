{ Phonebook entry service types. }
{$G+,A+}
unit PbServ;
interface
uses TTypes, TermVars, Dos, TermCnst, ModemEd, Dialogs, ImportPB, ModemCfg, DosUti29, CounCode, DosUti31, UserCfg,
  Startup, PhoneUI, TermKeys, InfoText, FaxClass, DosUti20, ClosRe10, DosUti24, DosUti26, ColoSele, DosUti28, EmsProbe,
  WritRese, DosUti27, MousAsse, StriMess, StriHelp, XmsCall, OpCrt;
type
  TItems = array[0..64999] of Byte;
  TItem = record v: Byte; x: array[1..101] of Byte end;
  TItems2 = array[1..637] of TItem;
  TItems3 = array[1..637] of TStr101;
  TItem2 = record v: TStr79; x: array[1..22] of Byte end;
  TItems4 = array[1..637] of TItem2;
  TItem3 = record v: TStr20; x: array[1..81] of Byte end;
  TItem4 = record v: Word; x: array[1..41] of Byte end;
  TItem5 = record v: TStr40; x: array[1..2] of Byte end;
  TItems5 = array[1..1511] of TItem5;
  TItems6 = array[1..1511] of TStr42;
  TView = record case Byte of 0: (FieldValue: Byte);
    1: (Filler: array[1..1] of Byte; FieldValue2: Byte);
    2: (Filler2: array[1..23] of Byte; FieldCount: Longint);
    3: (Filler3: array[1..27] of Byte; FieldValue3: Byte);
    4: (Filler4: array[1..28] of Byte; FieldValue4: Byte);
    5: (Filler5: array[1..29] of Byte; FieldValue5: Byte);
    6: (Filler6: array[1..30] of Byte; FieldValue6: Byte);
    7: (Filler7: array[1..31] of Byte; FieldCount2: Longint);
    8: (Filler8: array[1..36] of Byte; FieldValue7: Byte);
    9: (Filler9: array[1..38] of Byte; FieldValue8: Byte);
    10: (Filler10: array[1..41] of Byte; FieldValue9: Byte);
    11: (Filler11: array[1..42] of Byte; FieldValue10: Byte);
    12: (Filler12: array[1..43] of Byte; FieldValue11: Byte);
    13: (Filler13: array[1..44] of Byte; FieldValue12: Byte);
    14: (Filler14: array[1..46] of Byte; FieldData: TStr8);
    15: (Filler15: array[1..55] of Byte; FieldValue13: Byte) end;
  TItem6 = record v: Byte; x: array[1..55] of Byte end;
  TItems7 = array[0..1159] of TItem6;
  TItems8 = array[0..1159] of TView;
  TItem7 = record v: TStr20; x: array[1..35] of Byte end;
  TItems9 = array[0..1159] of TItem7;
  TItem8 = record v: Longint; x: array[1..52] of Byte end;
  TItems10 = array[0..1159] of TItem8;
  TView2 = record case Byte of 0: (Filler16: array[1..1] of Byte; FieldValue2: Byte);
    1: (Filler: array[1..13] of Byte; FieldData2: TStr8);
    2: (Filler2: array[1..22] of Byte; FieldValue14: Byte);
    3: (Filler3: array[1..23] of Byte; FieldValue15: Byte);
    4: (Filler4: array[1..24] of Byte; FieldValue16: Byte);
    5: (Filler5: array[1..25] of Byte; FieldValue17: Byte);
    6: (Filler6: array[1..26] of Byte; FieldValue18: Byte);
    7: (Filler7: array[1..30] of Byte; FieldValue6: Byte);
    8: (Filler8: array[1..31] of Byte; FieldValue19: Byte) end;
  TItem9 = record v: Byte; x: array[1..38] of Byte end;
  TItems11 = array[0..1665] of TItem9;
  TItem10 = record v: TView2; x: array[1..7] of Byte end;
  TItems12 = array[0..1665] of TItem10;
  TItem11 = record v: TStr8; x: array[1..30] of Byte end;
  TItems13 = array[0..1665] of TItem11;
  TItems14 = array[0..1584] of TStr40;
  TItems15 = array[0..801] of TStr80;
  TItem12 = record v: Byte; x: array[1..3] of Byte end;
  TItems16 = array[0..16249] of TItem12;
  TItem13 = record v: Word; x: array[1..2] of Byte end;
  TItems17 = array[0..16249] of TItem13;
  TItems18 = array[0..32499] of Word;
  TItem14 = record v: TStr12; x: array[1..51] of Byte end;
  TItems19 = array[0..1014] of TItem14;
  TItem15 = record v: TStr35; x: array[1..16] of Byte end;
  TItems20 = array[0..1249] of TItem15;
  TItems21 = array[0..1381] of TStr46;
  TItem16 = record v: TStr46; x: array[1..13] of Byte end;
  TItems22 = array[0..1082] of TItem16;
  TItem17 = record v: Byte; x: array[1..1] of Byte end;
  TItems23 = array[0..32499] of TItem17;
  TItem18 = record v: Byte; x: array[1..262] of Byte end;
  TItems24 = array[0..246] of TItem18;
  TItem19 = record v: TStr8; x: array[1..45] of Byte end;
  TItems25 = array[0..1202] of TItem19;
  TView3 = record case Byte of 0: (Filler16: array[1..152] of Byte; FieldWord: Word);
    1: (Filler: array[1..211] of Byte; FieldValue20: Byte);
    2: (Filler2: array[1..212] of Byte; FieldValue21: Byte);
    3: (Filler3: array[1..214] of Byte; FieldValue22: Byte);
    4: (Filler4: array[1..215] of Byte; FieldValue23: Byte);
    5: (Filler5: array[1..216] of Byte; FieldValue24: Byte);
    6: (Filler6: array[1..217] of Byte; FieldValue25: Byte);
    7: (Filler7: array[1..219] of Byte; FieldValue26: Byte);
    8: (Filler8: array[1..220] of Byte; FieldValue27: Byte) end;
  TItems26 = array[0..293] of TView3;
  TView4 = record case Byte of 0: (Filler16: array[1..44] of Byte; FieldValue12: Byte);
    1: (Filler: array[1..55] of Byte; FieldValue13: Byte) end;
  TItem20 = record v: TView4; x: array[1..4] of Byte end;
  TItems27 = array[0..1082] of TItem20;
  TItem21 = record v: Byte; x: array[1..46] of Byte end;
  TItems28 = array[0..1381] of TItem21;
  TItem22 = record v: Byte; x: array[1..8] of Byte end;
  TItems29 = array[0..7221] of TItem22;
  TItem23 = record v: Byte; x: array[1..27] of Byte end;
  TItems30 = array[0..2320] of TItem23;
  TItems31 = array[0..811] of TStr79;
  TFields = record x: array[1..1] of Byte; v: TItems3 end;
  TItems32 = array[1..636] of TStr101;
  TFields2 = record x: array[1..81] of Byte; v: TItems32 end;
  TFields3 = record x: array[1..1] of Byte; v: TItems2 end;
  TFields4 = record x: array[1..1] of Byte; v: TItems4 end;
  TItems33 = array[1..636] of TItem3;
  TFields5 = record x: array[1..81] of Byte; v: TItems33 end;
  TItems34 = array[1..1510] of TItem4;
  TFields6 = record x: array[1..41] of Byte; v: TItems34 end;
var
  WritArea38Index: Integer absolute WritArea38;
  WritArea38Value: Byte absolute WritArea38;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  PbSeArea128View: TStr20 absolute PbSeArea128;
  ModeArea76View: TByteArray43 absolute ModeArea76;
  DosStatus: Word absolute DosError;                              { DOS result code }
  ClosArea143Text: String absolute ClosArea143;
  LogCArea2Text: String absolute LogCArea2;
  SetuArea9Value: Byte absolute SetuArea9;
  SetuArea87View: TStr46 absolute SetuArea87;
  PbSeArea377View: TStr12 absolute PbSeArea377;
  PbSeArea53Value: Byte absolute PbSeArea53;
  PbSeArea378View: TStr12 absolute PbSeArea378;
  AllCharsView: TSet32 absolute AllChars;
  CostArea73View: TStr25 absolute CostArea73;
  SetuArea72Flag: Boolean absolute SetuArea72;
  PbSeArea21Value: Byte absolute PbSeArea21;
  PbSeArea30Count: Longint absolute PbSeArea30;
  PbSeArea29Count: Longint absolute PbSeArea29;
  PbSeArea36Count: Longint absolute PbSeArea36;
  PbSeArea37Value: Byte absolute PbSeArea37;
  PbSeArea35Value: Byte absolute PbSeArea35;
  PbSeArea41Count: Longint absolute PbSeArea41;
  PbSeArea42Count: Longint absolute PbSeArea42;
  PbSeArea43Value: Byte absolute PbSeArea43;
  PbSeArea46Count: Longint absolute PbSeArea46;
  PbSeArea48Value: Byte absolute PbSeArea48;
  PbSeArea51Count: Longint absolute PbSeArea51;
  PbSeArea401Value: Byte absolute PbSeArea401;
  PbSeArea222Value: Byte absolute PbSeArea222;
  PbSeArea223Value: Byte absolute PbSeArea223;
  PbSeArea224Value: Byte absolute PbSeArea224;
  PbSeArea225Value: Byte absolute PbSeArea225;
  PbSeArea226Value: Byte absolute PbSeArea226;
  PbSeArea228Value: Byte absolute PbSeArea228;
  PbSeArea231Value: Byte absolute PbSeArea231;
  PbSeArea234Value: Byte absolute PbSeArea234;
  PbSeArea233Value: Byte absolute PbSeArea233;
  PbSeArea240Value: Byte absolute PbSeArea240;
  PbSeArea242Value: Byte absolute PbSeArea242;
  PbSeArea243Value: Byte absolute PbSeArea243;
  PbSeArea249Value: Byte absolute PbSeArea249;
  PbSeArea251Value: Byte absolute PbSeArea251;
  PbSeArea253Value: Byte absolute PbSeArea253;
  PbSeArea259Value: Byte absolute PbSeArea259;
  PbSeArea261Value: Byte absolute PbSeArea261;
  PbSeArea263Value: Byte absolute PbSeArea263;
  PbSeArea262Value: Byte absolute PbSeArea262;
  PbSeArea269Value: Byte absolute PbSeArea269;
  PbSeArea271Value: Byte absolute PbSeArea271;
  PbSeArea274Value: Byte absolute PbSeArea274;
  PbSeArea272Value: Byte absolute PbSeArea272;
  PbSeArea275Value: Byte absolute PbSeArea275;
  PbSeArea278Value: Byte absolute PbSeArea278;
  PbSeArea280Value: Byte absolute PbSeArea280;
  PbSeArea282Value: Byte absolute PbSeArea282;
  PbSeArea287Value: Byte absolute PbSeArea287;
  PbSeArea289Value: Byte absolute PbSeArea289;
  PbSeArea290Value: Byte absolute PbSeArea290;
  PbSeArea295Value: Byte absolute PbSeArea295;
  PbSeArea297Value: Byte absolute PbSeArea297;
  PbSeArea299Value: Byte absolute PbSeArea299;
  PbSeArea411View: TFile absolute PbSeArea411;
  PbSeArea411View2: TFileB absolute PbSeArea411;
  DialArea29Value: Byte absolute DialArea29;
  PbSeArea404View: TStr40 absolute PbSeArea404;
  PbSeArea351Value: Byte absolute PbSeArea351;
  PbSeArea410View: TStr40 absolute PbSeArea410;
  PbSeAreaValue: Byte absolute PbSeArea;
  PbSeAreaCount: Longint absolute PbSeArea;
  PbSeAreaPtr: Pointer absolute PbSeArea;
  WritArea15Ptr: Pointer absolute WritArea15;
  KeysArea26Value: Byte absolute KeysArea26;
  WritArea128View: TByteArray6 absolute WritArea128;
  HostArea21Flag: Boolean absolute HostArea21;
  ScrArea18View: Shortint absolute ScrArea18;
  ScrArea31View: TStr25 absolute ScrArea31;
  PbSeArea20Word: Word absolute PbSeArea20;
  PbSeArea19View: TStr20 absolute PbSeArea19;
  ClosArea72Flag: Boolean absolute ClosArea72;
  PbSeArea25Word: Word absolute PbSeArea25;
  AsynArea6Value: Byte absolute AsynArea6;
  PbSeArea3Value: Byte absolute PbSeArea3;
  EntrArea16Count: Longint absolute EntrArea16;
  SetuArea21View: TStr20 absolute SetuArea21;
  ScrArea33View: TStr1 absolute ScrArea33;
  PbSeArea54View: TStr1 absolute PbSeArea54;
  DialArea25View: TStr1 absolute DialArea25;
  WritArea103View: TStr1 absolute WritArea103;
  PbSeArea11Value: Byte absolute PbSeArea11;
  PbSeArea75View: TStr60 absolute PbSeArea75;
  PbSeArea76View: TStr60 absolute PbSeArea76;
  PbSeArea77View: TStr60 absolute PbSeArea77;
  ImpoArea7View: TStr50 absolute ImpoArea7;
  PbSeArea81View: TStr50 absolute PbSeArea81;
  PbSeArea82View: TStr50 absolute PbSeArea82;
  PbSeArea83View: TStr50 absolute PbSeArea83;
  PbSeArea86View: TStr50 absolute PbSeArea86;
  PbSeArea92View: TStr15 absolute PbSeArea92;
  PbSeArea93View: TStr15 absolute PbSeArea93;
  PbSeArea94View: TStr15 absolute PbSeArea94;
  PbSeArea95View: TStr15 absolute PbSeArea95;
  PbSeArea96View: TStr15 absolute PbSeArea96;
  PbSeArea100View: TStr35 absolute PbSeArea100;
  PbSeArea104Value: Byte absolute PbSeArea104;
  PbSeArea106View: TStr20 absolute PbSeArea106;
  PbSeArea107View: TStr20 absolute PbSeArea107;
  PbSeArea109View: TStr20 absolute PbSeArea109;
  ModeArea59View: TStr30 absolute ModeArea59;
  ConnArea25View: TStr30 absolute ConnArea25;
  ConnArea26Count: Longint absolute ConnArea26;
  ModeArea63View: TStr20 absolute ModeArea63;
  ModeArea64View: TStr15 absolute ModeArea64;
  PbSeArea114View: TStr46 absolute PbSeArea114;
  PbSeArea118View: TStr46 absolute PbSeArea118;
  PbSeArea119View: TStr12 absolute PbSeArea119;
  PbSeArea120View: TStr12 absolute PbSeArea120;
  PbSeArea121View: TStr12 absolute PbSeArea121;
  PbSeArea122View: TStr12 absolute PbSeArea122;
  PbSeArea123View: TStr12 absolute PbSeArea123;
  PbSeArea124View: TStr12 absolute PbSeArea124;
  PbSeArea125View: TStr12 absolute PbSeArea125;
  PbSeArea126View: TStr12 absolute PbSeArea126;
  SetuArea83View: TStr46 absolute SetuArea83;
  KeysArea30View: TStr46 absolute KeysArea30;
  KeysArea30Text: String absolute KeysArea30;
  PbSeArea130Value: Byte absolute PbSeArea130;
  PbSeArea131Value: Byte absolute PbSeArea131;
  PbSeArea132Value: Byte absolute PbSeArea132;
  PbSeArea133Value: Byte absolute PbSeArea133;
  PbSeArea134Value: Byte absolute PbSeArea134;
  PbSeArea135Value: Byte absolute PbSeArea135;
  PbSeArea136Value: Byte absolute PbSeArea136;
  PbSeArea137Value: Byte absolute PbSeArea137;
  PbSeArea141View: TStr50 absolute PbSeArea141;
  PbSeArea144View: TStr60 absolute PbSeArea144;
  PbSeArea148View: TStr50 absolute PbSeArea148;
  PbSeArea151View: TStr60 absolute PbSeArea151;
  PbSeArea155View: TStr50 absolute PbSeArea155;
  PbSeArea158View: TStr60 absolute PbSeArea158;
  PbSeArea162View: TStr50 absolute PbSeArea162;
  PbSeArea165View: TStr60 absolute PbSeArea165;
  PbSeArea169View: TStr50 absolute PbSeArea169;
  PbSeArea172View: TStr60 absolute PbSeArea172;
  PbSeArea175View: TStr50 absolute PbSeArea175;
  PbSeArea178View: TStr60 absolute PbSeArea178;
  PbSeArea182View: TStr50 absolute PbSeArea182;
  PbSeArea185View: TStr60 absolute PbSeArea185;
  PbSeArea189View: TStr50 absolute PbSeArea189;
  PbSeArea192View: TStr60 absolute PbSeArea192;
  PbSeArea195View: TStr50 absolute PbSeArea195;
  PbSeArea198View: TStr60 absolute PbSeArea198;
  PbSeArea202View: TStr50 absolute PbSeArea202;
  PbSeArea205View: TStr60 absolute PbSeArea205;
  PbSeArea208View: TStr50 absolute PbSeArea208;
  PbSeArea211View: TStr60 absolute PbSeArea211;
  PbSeArea214View: TStr50 absolute PbSeArea214;
  PbSeArea216Value: Byte absolute PbSeArea216;
  PbSeArea219View: TStr60 absolute PbSeArea219;
  PbSeArea220View: TStr20 absolute PbSeArea220;
  CostArea27View: TStr46 absolute CostArea27;
  CostArea36View: TStr50 absolute CostArea36;
  PbSeArea305View: TStr44 absolute PbSeArea305;
  PbSeArea317View: TStr40 absolute PbSeArea317;
  PbSeArea319View: TStr40 absolute PbSeArea319;
  PbSeArea333View: TStr40 absolute PbSeArea333;
  PbSeArea347View: TStr40 absolute PbSeArea347;
  CostArea69View: TStr30 absolute CostArea69;
  PbSeArea348View: TStr40 absolute PbSeArea348;
  CostArea50Value: Byte absolute CostArea50;
  PbSeArea353Count: Longint absolute PbSeArea353;
  PbSeArea354Word: Word absolute PbSeArea354;
  PbSeArea355View: TStr50 absolute PbSeArea355;
  PbSeArea356View: TStr24 absolute PbSeArea356;
  PbSeArea358View: TStr50 absolute PbSeArea358;
  PbSeArea359View: TStr24 absolute PbSeArea359;
  PbSeArea361View: TStr50 absolute PbSeArea361;
  PbSeArea362View: TStr24 absolute PbSeArea362;
  PbSeArea357Value: Byte absolute PbSeArea357;
  PbSeArea360Value: Byte absolute PbSeArea360;
  HostArea31View: TStr12 absolute HostArea31;
  PbSeArea13Value: Byte absolute PbSeArea13;
  HostArea35Ptr: Pointer absolute HostArea35;
  HostArea37Count: Longint absolute HostArea37;
  HostArea38Count: Longint absolute HostArea38;
  ClosArea111View: TStr25 absolute ClosArea111;
  ClosArea114View: TStr45 absolute ClosArea114;
  PbSeArea374View: TStr45 absolute PbSeArea374;
  PbSeArea376View: TStr45 absolute PbSeArea376;
  PbSeArea381View: TStr6 absolute PbSeArea381;
  PbSeArea382View: TStr6 absolute PbSeArea382;
  PbSeArea383View: TStr6 absolute PbSeArea383;
  PbSeArea384View: TStr6 absolute PbSeArea384;
  PbSeArea385View: TStr6 absolute PbSeArea385;
  PbSeArea386View: TStr6 absolute PbSeArea386;
  PbSeArea387View: TStr6 absolute PbSeArea387;
  PbSeArea388View: TStr6 absolute PbSeArea388;
  PbSeArea389View: TStr6 absolute PbSeArea389;
  PbSeArea390View: TStr6 absolute PbSeArea390;
  PbSeArea391View: TStr6 absolute PbSeArea391;
  PbSeArea392View: TStr6 absolute PbSeArea392;
  PbSeArea393View: TStr6 absolute PbSeArea393;
  PbSeArea394View: TStr6 absolute PbSeArea394;
  LogCArea4View: TStr46 absolute LogCArea4;
  DownArea6Value: Byte absolute DownArea6;
  FileArea85Value: Byte absolute FileArea85;
  PbSeArea400View: TStr40 absolute PbSeArea400;
  ShellDirectory: TStr60 absolute ClosArea127;                    { Working directory for DOS }
  ClosArea130View: TStr60 absolute ClosArea130;
  CostArea53Word: Word absolute CostArea53;
  FileArea42Value: Byte absolute FileArea42;
  PbSeArea127Value: Byte absolute PbSeArea127;
  PbSeArea128Value: Byte absolute PbSeArea128;
  PbSeArea351View: TStr50 absolute PbSeArea351;
  PbSeArea348Value: Byte absolute PbSeArea348;
  DownArea51Value: Byte absolute DownArea51;
  PbSeArea363View: TStr50 absolute PbSeArea363;
  PbSeArea365View: TStr24 absolute PbSeArea365;
  ClosArea146Text: String absolute ClosArea146;
  PbSeArea413Value: Byte absolute PbSeArea413;
  PbSeArea412Value: Byte absolute PbSeArea412;
  PbSeArea349Count: Longint absolute PbSeArea349;
  PbSeArea350Count: Longint absolute PbSeArea350;
  PbSeArea366View: TStr50 absolute PbSeArea366;
  PbSeArea367View: TStr24 absolute PbSeArea367;
  ClosArea107View: TByteArray8 absolute ClosArea107;
  PbSeArea414Value: Byte absolute PbSeArea414;
  ClosArea107Value: Byte absolute ClosArea107;
  PbSeArea403File: Text absolute PbSeArea403;
  ClosArea152View: TByteArray8 absolute ClosArea152;
  PbSeArea364Value: Byte absolute PbSeArea364;
  PbSeArea363Text: String absolute PbSeArea363;
  LogCArea20View: TFile absolute LogCArea20;
  PbSeArea403View: TFile absolute PbSeArea403;
  PbSeArea352View: TStr24 absolute PbSeArea352;
  PbSeArea352Value: Byte absolute PbSeArea352;
  ModeArea16View: TItems absolute ModeArea16;
  CfgArea5View2: TItems7 absolute CfgArea5;
  CfgArea5View: TItems8 absolute CfgArea5;
  ModeArea46View3: TItems9 absolute ModeArea46;
  ModeArea45View: TItems7 absolute ModeArea45;
  PbSeArea21View: TItems10 absolute PbSeArea21;
  CostArea24View2: TItems12 absolute CostArea24;
  DownArea47View2: TItems13 absolute DownArea47;
  PbSeArea221View: TItems11 absolute PbSeArea221;
  WritArea126View: TItems14 absolute WritArea126;
  ModeArea15View: TItems15 absolute ModeArea15;
  LogCArea2View: TItems absolute LogCArea2;
  HostArea28View: TItems16 absolute HostArea28;
  PbSeArea21View2: TItems16 absolute PbSeArea21;
  HostArea26View: TItems17 absolute HostArea26;
  PortAddressesView: TItems18 absolute PortAddresses;
  PortIrqsView: TItems absolute PortIrqs;
  PortControlsView: TItems absolute PortControls;
  ModeArea50View2: TItems19 absolute ModeArea50;
  ModeArea52View2: TItems20 absolute ModeArea52;
  ModeArea55View2: TItems20 absolute ModeArea55;
  DownArea40View: TItems21 absolute DownArea40;
  SetuArea81View: TItems22 absolute SetuArea81;
  ProtArea34View: TItems23 absolute ProtArea34;
  ProtArea11View: TItems24 absolute ProtArea11;
  DialArea26View: TItems24 absolute DialArea26;
  PbSeArea112View: TItems24 absolute PbSeArea112;
  PbSeArea111View: TItems24 absolute PbSeArea111;
  CostArea37View: TItems25 absolute CostArea37;
  CostArea46View3: TItems26 absolute CostArea46;
  CostArea60View: TItems27 absolute CostArea60;
  ModeArea72View: TItems28 absolute ModeArea72;
  PbSeArea379View: TItems29 absolute PbSeArea379;
  PbSeArea380View: TItems29 absolute PbSeArea380;
  PbSeArea395View: TItems30 absolute PbSeArea395;
  PbSeArea396View: TItems30 absolute PbSeArea396;
  PbSeArea21View3: TItems7 absolute PbSeArea21;
  InfoArea19View2: TItems31 absolute InfoArea19;
procedure UpdatePbServ;
procedure ClearSelect;
procedure PbServUpdatePbServ;
procedure PbServUpdatePbServ2;
procedure PbServUpdatePbServ3;
procedure PbServUpdateModem;
procedure ClearPbServ;
procedure PbServCloseClose(Arg: TStr12; Arg2: TStr40; Arg3: TStr40; Arg4: TStr40; Arg5: TStr40; Arg6: TStr40);
procedure PbServCloseClose2(Arg6: TStr12);
function PbServGetPbServ: Byte;
procedure PbServWriteName(Arg6: Byte);
implementation

{$F+}
procedure UpdatePbServ;
var
  Temp: Byte;
  Value: Byte;
  Temp2: TByteArray2346;
  Value2: Byte absolute Temp2;
  Temp3: TItems2 absolute Temp2;
  Temp4: TFields absolute Temp2;
  Temp5: TFields2 absolute Temp2;
  Temp6: TFields3 absolute Temp2;
  Temp7: TFields4 absolute Temp2;
  Temp8: TFields5 absolute Temp2;
  {$F+}
  procedure ClearLine(InnerArg: TStr79; InnerArg2: TStr79; InnerArg3: Byte);
  var
    Temp9: TStr79;
    Value3: Byte absolute Temp9;
  begin
    Inc(Value);
    if InnerArg3 <> 0 then
    begin
      Temp9 := FSearch(InnerArg+'.EXE', GetEnv('PATH'));
      if Value3 = 0 then
      begin
        Temp9 := FSearch(InnerArg+'.COM', GetEnv('PATH'));
      end;
    end
    else
    begin
      Temp9 := FSearch(InnerArg, GetEnv('PATH'));
    end;
    Temp8.v[Value].v := InnerArg2;
    if Value3 <> 0 then
    begin
      Inc(Temp);
      Temp3[Value].v := 1;
      if Value3 + 5 > 47 then
      begin
        Temp9 := ClosRe10GetClosRe10(Temp9);
      end;
      Temp7.v[Value].v := Temp9+' !E!M';
    end
    else
    begin
      Temp7.v[Value].v := InnerArg;
    end;
  end;

begin
  Value := 0;
  FillChar(Value2, 2346, 0);                                          { Initialise the work area. }
  Temp := 0;
  ClearLine('Q.EXE', '-N@LINE', 0);
  ClearLine('EDIT', '', 1);
  ClearLine('AEDIT.EXE', '', 0);
  ClearLine('AURORA.EXE', '/L@LINE', 0);
  ClearLine('B.EXE', '-g@LINE', 0);
  ClearLine('BR.EXE', '', 0);
  ClearLine('BREEZE.EXE', '', 0);
  ClearLine('CEDIT.EXE', '', 0);
  ClearLine('E.EXE', '-N@LINE', 0);
  ClearLine('ED.EXE', '/SL-@LINE', 0);
  ClearLine('EW.EXE', '', 0);
  ClearLine('EZQUOTE.COM', '', 0);
  ClearLine('ME.EXE', '/L@LINE', 0);
  ClearLine('MEIBM.EXE', '', 0);
  ClearLine('MVE.EXE', '-@LINE', 0);
  ClearLine('NCEDIT.EXE', '', 0);
  ClearLine('SE.EXE', '', 0);
  ClearLine('SEDIT.EXE', '', 0);
  ClearLine('TED.EXE', '', 0);
  ClearLine('VDE.EXE', '', 0);
  ClearLine('VED.EXE', '', 0);
  ClearLine('SIMON.COM', '', 0);
  ClearLine('TOOLBOX.EXE', '', 0);
  WriteMemory(CentreCol - 39, 1, CentreCol + 40, Value + 2, CostArea20, CostArea21, 3, 0, HostArea15, ' Select editor ');
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele14(7, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele11(7, 1, 7, 23, CostArea5);
  ColoSeleUpdateColoSele14(7, 24, Chr(CostArea4));
  for WritArea38Index := 1 to 23 do
  begin
    ColoSeleUpdateColoSele16(2, WritArea38Value, CostArea21, StriMessGetStriMess28(Temp3[WritArea38].v));
    ColoSeleUpdateColoSele16(9, WritArea38Value, CostArea22, Temp4.v[WritArea38]);
    ColoSeleUpdateColoSele16(55, WritArea38Value, CostArea22, Temp5.v[WritArea38]);
  end;
  if Temp = 0 then
  begin
    TermKeysUpdateTermKeys9('No predefined editors found', 30, 1);
  end
  else
  begin
    ClosArea71 := 1;
    repeat
      ModeArea3 := 0;
      for WritArea38 := 1 to Value do
      begin
        ModeArea16View[WritArea38] := Temp3[WritArea38].v;
      end;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(1, Value, ClosArea71, CostArea23, 1, 6, 0);
      if LastKey <> 27 then
      begin
        if Temp6.v[ClosArea71].v + 5 > 47 then
        begin
          Temp7.v[ClosArea71].v := ClosRe10GetClosRe10(Temp4.v[ClosArea71]);
        end;
        PbSeArea127 := Temp4.v[ClosArea71];
        PbSeArea128View := Temp5.v[ClosArea71];
      end;
    until (LastKey = 27) or (LastKey = 13);                           { Check the keyboard input. }
  end;
  ColoSeleUpdateColoSele28;
  LastKey := 0;
end;

{$F+}
procedure ClearSelect;
var
  Temp: Byte;
  Temp10: TByteArray517;
  Value4: Byte absolute Temp10;
  Temp11: TFields6 absolute Temp10;
  Temp12: TItems5 absolute Temp10;
  Temp13: TItems6 absolute Temp10;
begin
  FillChar(Value4, 516, 0);                                           { Initialise the work area. }
  Temp := 0;
  FindFirst('TLAN_???', 48, SearchRec(ModeArea76View));
  while (DosStatus = 0) and (Temp < 12) do
  begin
    if SizeArea3 and 16 = 16 then
    begin
      Inc(Temp);
      Temp11.v[Temp].v := Word(StriMessGetStriMess5(Copy(ClosArea143Text, 6, 3)));
      Assign(LogCArea20, ClosArea143Text+'\LANGUAGE.TXT');
      Reset(LogCArea20);                                              { Open an existing file. }
      if IOResult = 0 then
      begin
        {$I+}ReadLn(LogCArea20, LogCArea2Text);
        Close(LogCArea20);
        Temp12[Temp].v := Copy(LogCArea2Text, 1, 40);
      end
      else
      begin
        Temp12[Temp].v := Copy(CounCodeGetCounCode4(Temp11.v[Temp].v), 1, 40);
      end;
    end;
    FindNext(SearchRec(ModeArea76View));                              { Continue the directory search. }
  end;
  if Temp = 0 then
  begin
    TermKeysUpdateTermKeys8('No manual paths found (TLAN_???\)', 1);
  end
  else
  begin
    ColoSeleUpdateColoSele30;
    WriteMemory(CentreCol - 30, 2, CentreCol + 30, Temp + 3, CostArea20, CostArea21, 3, 1, HostArea15,
  ' Select manual path ');
    for SetuArea9 := 1 to Temp do
    begin
      ColoSeleUpdateColoSele14(2, SetuArea9Value, StriMessClearStriMess(Temp13[SetuArea9], 41)+'TLAN_'+
  StriMessGetStriMess3(
Temp11.v[SetuArea9].v, 3)+'\');
    end;
    ClosArea71 := 1;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, Temp, ClosArea71, CostArea23, 1, 0, 0);
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele31;
    if LastKey = 13 then
    begin
      SetuArea87View := 'TLAN_'+StriMessGetStriMess3(Temp11.v[ClosArea71].v, 3)+'\';
    end;
  end;
end;

{$F+}
procedure PbServUpdatePbServ;
begin
  PbSeArea377View := StriMessGetStriMess2(PbSeArea53)+'-';
  if PbSeArea53Value in [31..32, 39, 44, 46, 49, 61, 64] then
  begin
    PbSeArea378View := '0';
  end
  else if PbSeArea53 = 351 then
  begin
    PbSeArea378View := '0';
  end
  else if PbSeArea53 = 358 then
  begin
    PbSeArea378View := '9';
  end;
end;

{$F+}
procedure PbServUpdatePbServ2;
var
  Temp: TByteArray1;
begin
  if PbSeArea53 = 44 then
  begin
    ClosArea72 := DialogsGetDialogs11('Are you using Mercury/ACC for international and long distance calls', 0, 0);
    if ClosArea72 <> 0 then
    begin
      SetuArea9 := DialogsGetDialogs14('Which service do you use          ', 'Mercury  131 Pincode service',
'Mercury  132 Residential service', 'ACC 1601 service', 'None of these', 0, 1);
      if SetuArea9Value in [1..2] then
      begin
        PbSeArea88 := 'Mercury';
        PbSeArea89 := PbSeArea89+' 132 ';
        PbSeArea90 := 'Mercury';
        LogCArea2Text := '0000000000';
        { Check the keyboard input. }
        LastKey := TermKeysGetTermKeys17(LogCArea2, 'Pincode', 16, AllCharsView);
        PbSeArea91 := PbSeArea91+' 131 '+LogCArea2Text+' ';
        CostArea73View := ' 131 '+LogCArea2Text+' ';
      end
      else if SetuArea9 = 3 then
      begin
        PbSeArea88 := 'ACC';
        PbSeArea89 := PbSeArea89+' 1601 ';
        CostArea73View := ' 1601 ';
      end;
    end;
  end;
  LastKey := 0;                                                       { Check the keyboard input. }
end;

{$F+}
procedure PbServUpdatePbServ3;
begin
  SetuArea35 := 0;
  SetuArea36 := 0;
  FileArea73 := 1;
  WritArea105 := 1;
  SetuArea37 := 1;
  SetuArea38 := 0;
  SetuArea39 := 0;
  SetuArea40 := 1;
  SetuArea41 := 1;
  PhonArea36 := 1;
  SetuArea42 := 0;
  SetuArea43 := 0;
  SetuArea44 := 0;
  SetuArea45 := 1;
  SetuArea46 := 0;
  ConnArea22 := 0;
  SetuArea47 := 1;
  SetuArea48 := 0;
  ConnArea23 := 0;
  SetuArea49 := 0;
  DownArea39 := 0;
  SetuArea50 := 0;
  SetuArea51 := 1;
  PhonArea37 := 1;
  SetuArea52 := 1;
  SetuArea53 := 1;
  SetuArea54 := 1;
  SetuArea55 := 0;
  MainArea10 := 1;
  SetuArea56 := 1;
  SetuArea57 := 1;
  SetuArea58 := 1;
  SetuArea59 := 0;
  SetuArea60 := 0;
  WritArea106 := 0;
  SetuArea61 := 0;
  SetuArea62 := 0;
  PbSeArea78 := 1;
  SetuArea63 := 1;
  SetuArea64 := 0;
  SetuArea65 := 0;
  SetuArea66 := 0;
  SetuArea67 := 1;
  SetuArea68 := 1;
  SetuArea69 := 1;
  SetuArea70 := 1;
  SetuArea71 := 0;
  SetuArea72Flag := CpuPArea >= 6;
  SetuArea73 := 1;
  SetuArea74 := 1;
  ClosArea100 := 1;
  SetuArea75 := 1;
  SetuArea76 := 0;
  MainArea11 := 1;
  ClosArea101 := 1;
  PbSeArea79 := 1;
  SetuArea77 := 1;
  WritArea107 := 1;
  SetuArea78 := 0;
  SetuArea79 := 1;
end;

{$F+}
procedure PbServUpdateModem;
begin
  PbSeArea21Value := 1;
  for WritArea38Index := 1 to 10 do
  begin
    with CfgArea5View[WritArea38] do
    begin
      FieldValue := 1;
      FieldValue2 := 1;
      FieldCount := 19200;
      FieldValue3 := 1;
      FieldValue4 := 8;
      FieldValue6 := 1;
      FieldValue5 := 78;
      FieldCount2 := 268437504;
      FieldValue7 := 1;
      FieldValue8 := 8;
      FieldValue9 := 2;
      FieldValue10 := 128;
      FieldValue11 := 1;
      FieldData := 'SITES';
      FieldValue13 := 1;
      FieldValue12 := 1;
    end;
  end;
  for WritArea38Index := 1 to 4 do
  begin
    ModeArea46View3[WritArea38].v := 'Async Modem COM'+StriMessGetStriMess2(WritArea38)+' 8N1';
    ModeArea45View[WritArea38].v := WritArea38Value;
  end;
  PbSeArea26 := 2;
  PbSeArea27 := 1;
  PbSeArea28 := 'Interrupt 14h';
  PbSeArea30Count := 134219776;
  PbSeArea29Count := 9600;
  PbSeArea31 := 3;
  PbSeArea32 := 1;
  PbSeArea33 := 'ISDN-device';
  PbSeArea34 := 64000;
  PbSeArea36Count := 134221824;
  PbSeArea37Value := 0;
  PbSeArea35Value := 0;
  PbSeArea38 := 3;
  PbSeArea39 := 1;
  PbSeArea40 := 'Fossil';
  PbSeArea41Count := 38400;
  PbSeArea42Count := 134221824;
  PbSeArea43Value := 0;
  PbSeArea45 := 'Async Modem COM2 7E1';
  PbSeArea44 := ModeArea45View[PbSeArea21Value].v;
  PbSeArea46Count := PbSeArea21View[PbSeArea21Value].v;
  PbSeArea47 := 7;
  PbSeArea48Value := 69;
  PbSeArea50 := 'Fax device';
  PbSeArea49 := ModeArea45View[PbSeArea21Value].v;
  PbSeArea51Count := 19200;
  PbSeArea401Value := 1;
end;

{$F+}
procedure ClearPbServ;
begin
  FillChar(PbSeArea222Value, 39, 0);                                  { Initialise the work area. }
  ModeArea70 := 1;
  PbSeArea222Value := 1;
  for WritArea38Index := 1 to 8 do
  begin
    with CostArea24View2[WritArea38].v do
    begin
      FieldValue2 := WritArea38Value;
      FieldData2 := 'ANSI';
      FieldValue15 := 7;
      FieldValue17 := 1;
      FieldValue18 := 1;
      FieldValue14 := 1;
      FieldValue6 := 1;
      FieldValue19 := 1;
      FieldValue16 := 1;
    end;
  end;
  PbSeArea223Value := 1;
  PbSeArea224Value := 7;
  PbSeArea225Value := 0;
  PbSeArea226Value := 1;
  for WritArea38Index := 3 to 8 do
  begin
    DownArea47View2[WritArea38].v := 'AVATAR';
    PbSeArea221View[WritArea38].v := 3;
  end;
  PbSeArea227 := 1;
  PbSeArea228Value := 9;
  PbSeArea229 := 'VT52';
  PbSeArea231Value := 23;
  PbSeArea234Value := 0;
  PbSeArea232 := 1;
  PbSeArea233Value := 1;
  PbSeArea230 := 1;
  PbSeArea235 := 1;
  PbSeArea236 := 10;
  PbSeArea237 := 'Strict';
  PbSeArea238 := 'VT100';
  PbSeArea239 := 1;
  PbSeArea240Value := 23;
  PbSeArea241 := 1;
  PbSeArea242Value := 1;
  PbSeArea243Value := 1;
  PbSeArea244 := 1;
  PbSeArea245 := 10;
  PbSeArea246 := 'Relaxed';
  PbSeArea247 := 'VT100';
  PbSeArea248 := 1;
  PbSeArea249Value := 23;
  PbSeArea252 := 1;
  PbSeArea250 := 1;
  PbSeArea251Value := 1;
  PbSeArea253Value := 1;
  PbSeArea254 := 1;
  PbSeArea255 := 11;
  PbSeArea256 := 'Strict';
  PbSeArea257 := 'VT220';
  PbSeArea258 := 1;
  PbSeArea259Value := 23;
  PbSeArea260 := 1;
  PbSeArea261Value := 1;
  PbSeArea263Value := 1;
  PbSeArea262Value := 3;
  PbSeArea264 := 1;
  PbSeArea265 := 11;
  PbSeArea266 := 'Relaxed';
  PbSeArea267 := 'VT220';
  PbSeArea268 := 1;
  PbSeArea269Value := 23;
  PbSeArea273 := 1;
  PbSeArea270 := 1;
  PbSeArea271Value := 1;
  PbSeArea274Value := 1;
  PbSeArea272Value := 3;
  PbSeArea275Value := 12;
  PbSeArea276 := 'TTY';
  PbSeArea277 := 1;
  PbSeArea278Value := 112;
  PbSeArea280Value := 0;
  PbSeArea279 := 1;
  PbSeArea280Value := 1;
  PbSeArea281 := 1;
  PbSeArea282Value := 1;
  PbSeArea283 := 10;
  PbSeArea285 := 'PROCOM23';
  PbSeArea284 := 'Procomm';
  PbSeArea287Value := 23;
  PbSeArea286 := 1;
  PbSeArea288 := 1;
  PbSeArea289Value := 1;
  PbSeArea290Value := 1;
  PbSeArea291 := 1;
  PbSeArea293 := 'IBMPC';
  PbSeArea292 := 'User';
  PbSeArea295Value := 7;
  PbSeArea297Value := 0;
  PbSeArea294 := 1;
  PbSeArea296 := 1;
  PbSeArea297Value := 1;
  PbSeArea294 := 1;
  PbSeArea298 := 1;
  PbSeArea299Value := 1;
  CommArea := 'PRN';
  WritArea110 := 1;
  CostArea25 := 1;
  CostArea26 := 'PRN';
end;

{$F+}
procedure PbServCloseClose(Arg: TStr12; Arg2: TStr40; Arg3: TStr40; Arg4: TStr40; Arg5: TStr40; Arg6: TStr40);
var
  Value5: Byte absolute Arg6;
begin
  Assign(PbSeArea411View, PbFiArea19+Arg);                            { Associate the file with its DOS name. }
  {$I-}Reset(PbSeArea411View, 2000);
  if IOResult <> 0 then
  begin
    DialogsUpdateDialogs11;
  end
  else
  begin
    Read(PbSeArea411View2, DialArea29Value);
    KeysArea22 := IOResult;
    Close(PbSeArea411View);                                           { Release the file handle. }
    KeysArea22 := IOResult;
  end;
  if SetuArea7 = 187 then
  begin
    for WritArea38Index := 1 to 4 do
    begin
      WritArea126View[WritArea38] := StriMessGetStriMess17(Copy(StartupGetStartup2(WritArea38Value, 0)+'^M', 1, 40));
    end;
    WritArea38 := Pos('/', PbSeArea404);
    if WritArea38 <> 0 then
    begin
      Delete(PbSeArea404, WritArea38, 255);                           { Remove characters from the string. }
    end;
    PbSeArea404View := StriMessGetStriMess17(PbSeArea404);
  end
  else
  begin
    if PbSeArea351Value <> 0 then
    begin
      PbSeArea404View := Copy(PbSeArea351, 1, 38)+'^M';
    end;
    PbSeArea405 := PbSeArea348+'^M';
  end;
  if Arg2<>'@' then
  begin
    PbSeArea406 := Arg2+'^M';
    PbSeArea407 := Arg3+'^M';
  end;
  if Arg4<>'0,0' then
  begin
    PbSeArea408 := Arg4+'^M';
    PbSeArea409 := Arg5+'^M';
  end;
  if Value5 <> 0 then
  begin
    PbSeArea410View := Arg6+'^M';
  end;
  Rewrite(PbSeArea411View, 2000);                                     { Start a new file. }
  if IOResult = 0 then
  begin
    Write(PbSeArea411View2, DialArea29Value);
    KeysArea22 := IOResult;
    Close(PbSeArea411View);
    KeysArea22 := IOResult;
  end;
end;

{$F+}
procedure PbServCloseClose2(Arg6: TStr12);
begin
  Assign(PbSeArea411View, PbFiArea19+Arg6);                           { Associate the file with its DOS name. }
  Reset(PbSeArea411View, 2000);
  if IOResult <> 0 then
  begin
    DialogsUpdateDialogs11;
  end
  else
  begin
    Read(PbSeArea411View2, DialArea29Value);
    KeysArea22 := IOResult;
    Close(PbSeArea411View);                                           { Release the file handle. }
    KeysArea22 := IOResult;
  end;
  if SetuArea7 = 187 then
  begin
    for WritArea38Index := 1 to 4 do
    begin
      WritArea126View[WritArea38] := StartupGetStartup2(WritArea38Value, 0)+'^M';
    end;
    WritArea38 := Pos('/', PbSeArea404);
    if WritArea38 <> 0 then
    begin
      Delete(PbSeArea404, WritArea38, 255);                           { Remove characters from the string. }
    end;
    PbSeArea404View := StriMessGetStriMess17(PbSeArea404);
  end
  else
  begin
    if PbSeArea351Value <> 0 then
    begin
      PbSeArea404View := Copy(PbSeArea351, 1, 38)+'^M';
    end;
    PbSeArea405 := PbSeArea348+'^M';
  end;
  WriteMemory(2, 6, 79, 22, CostArea20, CostArea21, 3, 1, HostArea15, ' Default Ctrl strings ('+Arg6+')');
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele11(11, 1, 11, 12, CostArea5);
  ColoSeleUpdateColoSele8(11, 0, CostArea3);
  ColoSeleUpdateColoSele14(0, 13, #195+ClearStriMess(InfoArea, 76)+#180);
  ColoSeleUpdateColoSele8(11, 13, 193);
  CostArea99 := CostArea21;
  for WritArea38Index := 1 to 12 do
  begin
    ColoSeleUpdateColoSele14(2, WritArea38Value, 'Ctrl-F'+StriMessGetStriMess2(WritArea38));
  end;
  ColoSeleUpdateColoSele14(2, 14, 'These strings could be sent whenever you log into a new system.');
  ColoSeleUpdateColoSele14(2, 15, 'Alt-A for ASCII selector, ^M = Return, Press ESC when finished');
  CostArea99 := CostArea22;
  for WritArea38Index := 1 to 12 do
  begin
    ColoSeleUpdateColoSele14(13, WritArea38Value, WritArea126View[WritArea38]);
  end;
  ProtArea3 := 1;
  for WritArea38Index := 1 to 12 do
  begin
    ModeArea15View[WritArea38] := 'Send to device when pressing Ctrl-F'+StriMessGetStriMess2(WritArea38);
  end;
  repeat
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, 12, ProtArea3, CostArea23, 1, 10, 1);
    if LastKey = 13 then
    begin
      LastKey := WritReseGetWritRese2(13, ProtArea3, 40, WritArea126View[ProtArea3]);
      LastKey := 0;
    end;
  until LastKey = 27;
  ColoSeleUpdateColoSele16(1, ScreenRows, 7, ClearStriMess(32, ScreenCols));
  if DialogsGetDialogs11('Save changes in '+Arg6, 0, 1) <> 0 then
  begin
    Rewrite(PbSeArea411View, 2000);                                   { Start a new file. }
    if IOResult = 0 then
    begin
      Write(PbSeArea411View2, DialArea29Value);
      KeysArea22 := IOResult;
      Close(PbSeArea411View);
      KeysArea22 := IOResult;
    end;
  end;
  ColoSeleUpdateColoSele28;
end;

{$F+}
function PbServGetPbServ: Byte;
var
  Value: Byte;
  Dispatch15: TStr61;
  Temp14: TStr61;
  Temp15: TStr61;
  Total: Longint;
  Temp16: TByteArray2;
  Value6: Byte;
  Value7: Byte;
  Value8: Byte;
  Value9: Byte;
  Temp17: TStr60 absolute Dispatch15;
  Temp18: TStr60 absolute Temp14;
  Temp19: TStr60 absolute Temp15;
  {$F+}
  function PbServWriteWrite: Byte;
  var
    Temp20: TByteArray257;
    Value10: Byte;
    Value11: Byte absolute Temp20;
    TextBuf: String absolute Temp20;
  begin
    PbServWriteWrite := 0;
    Value11 := 0;
    DosUti28ReadTimeDosUti28(1);
    Value10 := 0;
    MoveCursor(15, 1);                                                { Position the cursor in the window. }
    CostArea99 := CostArea21;
    LastKey := 0;
    while (DosUti28GetDosUti28(1)<4) and (Pos('OK', TextBuf) = 0) and (LastKey <> 27) do
    begin
      if KeyReady <> 0 then
      begin
        LastKey := GetDosUti27;
      end;
      if Value10<DosUti28GetDosUti28(1) then
      begin
        Value10 := Word(DosUti28GetDosUti28(1));
        {$I+}Write('.');
      end;
      while ClosArea157(WritArea15) <> 0 do
      begin
        ClosArea156(WritArea15, FidoArea4);
        TextBuf := TextBuf+Chr(FidoArea4);
      end;
    end;
    if Pos('OK', TextBuf) <> 0 then                                   { Locate the text in the string. }
    begin
      PbServWriteWrite := 1;
    end;
  end;

  {$F+}
  function GetPbServ(InnerArg3: Byte): Longint;
  begin
    case InnerArg3 of
      1:
        begin
          GetPbServ := 300;
        end;
      2:
        begin
          GetPbServ := 1200;
        end;
      3:
        begin
          GetPbServ := 2400;
        end;
      4:
        begin
          GetPbServ := 4800;
        end;
      5:
        begin
          GetPbServ := 9600;
        end;
      6:
        begin
          GetPbServ := 19200;
        end;
      7:
        begin
          GetPbServ := 38400;
        end;
      8:
        begin
          GetPbServ := 57600;
        end;
      9:
        begin
          GetPbServ := 76800;
        end;
      10:
        begin
          GetPbServ := 115200;
        end;
    end;
  end;

  {$F+}
  function PbServGetModem(InnerArg3: Byte): Byte;
  begin
    PbServGetModem := 0;
    WritReseUpdateWritRese20(InnerArg3);
    ModeArea8 := 1200;
    WritReseUpdateOpen(0);
    ColoSeleUpdateColoSele16(2, 1, CostArea21, 'Scanning COM'+StriMessGetStriMess2(InnerArg3)+'        ');
    if PortResult = 0 then
    begin
      WritReseUpdateDial('ATS0=0'#13, 0);
      if PbServWriteWrite <> 0 then
      begin
        ColoSeleUpdateColoSele16(36, InnerArg3 + 2, CostArea22, 'Modem found');
        FaxClassSetStatus7(PbSeAreaValue, FileArea79, WritArea15);
        if (PbSeAreaCount<>0) and (FaxClassCopyText2(PbSeAreaPtr, Value, Temp17, Temp18, Temp19, 1) <> 0) then
        begin
          ColoSeleUpdateColoSele16(14, 11, CostArea22, StriMessClearStriMess(Temp14, 60));
          ColoSeleUpdateColoSele14(14, 12, StriMessClearStriMess(Dispatch15, 60));
          ColoSeleUpdateColoSele14(14, 13, StriMessClearStriMess(Temp15, 60));
          if FaxClassGetFaxClass22(PbSeAreaPtr, Value6, Value7, Value8, 0) <> 0 then
          begin
            LogCArea2 := 0;
            if Value6 <> 0 then
            begin
              LogCArea2Text := '1 ';
            end;
            if Value7 <> 0 then
            begin
              LogCArea2Text := LogCArea2Text+'2 ';
            end;
            if Value8 <> 0 then
            begin
              LogCArea2Text := LogCArea2Text+'2.0';
            end;
            ColoSeleUpdateColoSele14(14, 14, LogCArea2Text);
          end;
        end;
        FaxClassUpdateFaxClass51(PbSeAreaValue);
        Total := 1200;
        for WritArea38Index := 1 to 10 do
        begin
          ModeArea8 := GetPbServ(WritArea38Value);
          UpdateDosUti24(WritArea15Ptr, ModeArea8);
          DosUti24UpdateDosUti2412(WritArea15);
          WritReseUpdateDial('ATS0=0'#13, 0);
          if PbServWriteWrite <> 0 then
          begin
            ColoSeleUpdateColoSele16(14, 15, CostArea22, StriMessGetStriMess2(ModeArea8)+'   ');
            Total := ModeArea8;
          end
          else
          begin
            WritArea38 := 10;
          end;
          UpdateDosUti28(25);
        end;
        PbSeArea6 := 1;
        if DialogsGetDialogs11('Use this modem as default device', 0, 1) <> 0 then
        begin
          PbServGetPbServ := 1;
          PbSeArea21Value := InnerArg3;
          PbSeArea21View[InnerArg3].v := Total;
          PbSeArea6 := 0;
          if DialogsGetDialogs11('Select modem from list', 0, 1) <> 0 then
          begin
            ModemCfgAllocBufferKey;
          end;
          PbServGetModem := 1;
        end;
        PbSeArea6 := 0;
      end
      else
      begin
        ColoSeleUpdateColoSele16(36, InnerArg3 + 2, CostArea22, 'No response');
      end;
      WritReseUpdateWritRese21;
    end
    else if PortResult = 8906 then
    begin
      ColoSeleUpdateColoSele16(36, InnerArg3 + 2, CostArea22, 'UART chip not found');
    end;
    if LastKey = 27 then                                              { Check the keyboard input. }
    begin
      TermKeysUpdateTermKeys8('Aborted', 1);
      PbServGetModem := 1;
    end;
  end;

begin
  PbServGetPbServ := 0;
  if DialogsGetDialogs12('Hardware configuration                     ', 'Use standard IRQ    (Select for normal use)',
'Detect IRQ on ports (Reboot if machine hangs)', 1, 1) = 2 then
  begin
    LogCArea2Text := #0#0#0#0#0#0#0#0;
    UserCfgUpdateUserCfg14(LogCArea2, 255);
    for WritArea38Index := 1 to 4 do
    begin
      if LogCArea2View[WritArea38] <> 0 then
      begin
        HostArea28View[WritArea38].v := LogCArea2View[WritArea38];
        PbSeArea21View2[WritArea38].v := LogCArea2View[WritArea38] + 8;
      end;
    end;
  end;
  ColoSeleUpdateColoSele30;
  WriteMemory(2, 6, 78, 22, CostArea20, CostArea21, 3, 1, HostArea15, ' Modem auto installation ');
  ColoSeleUpdateColoSele16(0, 2, CostArea20, #195+ClearStriMess(InfoArea, 75)+#180);
  ColoSeleUpdateColoSele14(0, 7, #195+ClearStriMess(InfoArea, 75)+#180);
  ColoSeleUpdateColoSele14(0, 10, #195+ClearStriMess(InfoArea, 75)+#180);
  ColoSeleUpdateColoSele11(12, 3, 12, 15, CostArea5);
  ColoSeleUpdateColoSele14(12, 2, #194);
  ColoSeleUpdateColoSele14(12, 7, #193);
  ColoSeleUpdateColoSele14(12, 10, #194);
  ColoSeleUpdateColoSele14(12, 16, Chr(CostArea4));
  ColoSeleUpdateColoSele16(2, 11, CostArea21, 'Chip');
  ColoSeleUpdateColoSele14(2, 12, 'Model');
  ColoSeleUpdateColoSele14(2, 13, 'Revision');
  ColoSeleUpdateColoSele14(2, 14, 'Fax class');
  ColoSeleUpdateColoSele14(2, 15, 'Max baud');
  ColoSeleUpdateColoSele14(2, 8, ('Make sure your cable is shielded and'+' in proper condition, especially when'));
  ColoSeleUpdateColoSele14(2, 9, 'using baudrates above 19200');
  for WritArea38Index := 1 to 4 do
  begin
    ColoSeleUpdateColoSele16(2, WritArea38 + 2, CostArea21, 'COM'+StriMessGetStriMess2(WritArea38));
    ColoSeleUpdateColoSele16(14, WritArea38 + 2, CostArea22, 'Address $'+DosUti29GetDosUti292(
  HostArea26View[WritArea38].v)+' IRQ '+StriMessGetStriMess2(
HostArea28View[WritArea38].v));
  end;
  Value9 := PbServGetModem(4);
  if Value9 = 0 then
  begin
    Value9 := PbServGetModem(2);
  end;
  if Value9 = 0 then
  begin
    Value9 := PbServGetModem(3);
  end;
  if Value9 = 0 then
  begin
    Value9 := PbServGetModem(1);
  end;
  ColoArea12 := 0;
  ColoSeleUpdateColoSele16(1, ScreenRows, ModeArea44, StriMessClearStriMess('Press any key', ScreenCols));
  GetDosUti27;
  LastKey := 0;                                                       { Check the keyboard input. }
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
end;

{$F+}
procedure PbServWriteName(Arg6: Byte);
var
  Temp: Shortint;
  Value: Byte;
  Value12: Byte absolute Temp;
begin
  Value := 0;
  if Arg6 = 0 then
  begin
    ExitError;
  end;
  FillChar(KeysArea26Value, 21482, 0);                                { Initialise the work area. }
  PbSeArea14 := 'BBC';
  PbSeArea15 := KeysArea4;
  GetDate(WritArea31, WritArea32, PhonArea27, PbFiArea);
  WritArea128 := WritArea31;
  LogCArea21 := WritArea32;
  LogCArea22 := PhonArea27;
  KeysArea28 := DosUti31GetDosUti314(WritArea128View);
  KeysArea20 := KeysArea28;
  PhonArea35 := KeysArea20;
  DispatchInfoText2(7);
  PbSeArea53 := PbSeArea7;
  HostArea20 := 0;
  HostArea21Flag := ColoArea = 1;
  WritArea98 := 0;
  if ScrArea18View <= 0 then
  begin
    HostArea22 := 1;
  end;
  ScrArea31View := 'UTILS\BLANKER.EXE';
  DialArea11 := 42;
  PbSeArea20Word := 20;
  DialArea15 := 3;
  PbSeArea16 := 'Tseng 4000    100x40';
  PbSeArea17 := 'XGA           132x25';
  PbSeArea18 := 'Reset          80x25';
  PbSeArea19View := '132 columns   132x25';
  InfoArea18 := 177;
  PbServUpdatePbServ3;
  DialArea24 := 8;
  ClosArea126 := 1;
  if Arg6 = 0 then
  begin
    if ColoArea = 0 then
    begin
      ClosArea71 := 2;
    end
    else
    begin
      ClosArea71 := 1;
    end;
    repeat
      ClosArea71 := DialogsGetDialogs14('Select video display adaptor', 'Color / VGA-Mono', 'LCD/composite/black & white',
  'Monochrome',
'Blind support', 0, ClosArea71);
    until ClosArea71 <> 0;
    case ClosArea71 of
      1:
        begin
          DispatchInfoText2(1);
        end;
      2:
        begin
          DispatchInfoText2(7);
          for WritArea38Index := 1 to 16 do
          begin
            PbSeArea221View[WritArea38].v := 7;
          end;
        end;
      3:
        begin
          DispatchInfoText2(8);
          for WritArea38Index := 1 to 16 do
          begin
            PbSeArea221View[WritArea38].v := 7;
          end;
        end;
      4:
        begin
          Value := 1;
          FileArea45 := 1;
          for WritArea38Index := 1 to 16 do
          begin
            PbSeArea221View[WritArea38].v := 7;
          end;
        end;
    end;
    MousAsseUpdateMousAsse;
    ConnArea := 0;
    CostArea99 := 7;
    ClearWindow;
    ColoSeleUpdateColoSele22;
    PbSeArea52 := 25;
    TermKeysUpdateTermKeys9('Try ''TERMINAT ?'' for all commandline switches', 50, 1);
    WritArea38 := CounCodeGetCounCode3(PbSeArea7);
    if WritArea38 <> 0 then
    begin
      ClosArea72 := 0;
      if PbSeArea7 = 1 then
      begin
        ClosArea72 := DialogsGetDialogs11('Are you living in USA or Canada ?', 0, 0);
        if ClosArea72 <> 0 then
        begin
          TermKeysUpdateTermKeys8('Installing with defaults for USA and Canada', 1);
        end;
      end
      else if PbSeArea7 = 49 then
      begin
        SetuArea9 := DialogsGetDialogs13('Which country are you living in', 'Germany', 'Austria', 'Other country', 0, 1);
        if (SetuArea9 = 1) or (SetuArea9 = 2) then
        begin
          if SetuArea9 = 2 then
          begin
            PbSeArea53 := 43;
            PbSeArea7 := 43;
          end;
          WritArea38 := CounCodeGetCounCode3(PbSeArea7);
          ClosArea72 := 1;
          TermKeysUpdateTermKeys8('Installing with defaults for: '+GetCountry(WritArea38), 1);
        end;
      end
      else if PbSeArea7 = 44 then
      begin
        SetuArea9 := DialogsGetDialogs13('Which country are you living in', 'Great Britain / UK', 'Ireland / Eire',
  'Other country', 0,
1);
        if (SetuArea9 = 1) or (SetuArea9 = 2) then
        begin
          if SetuArea9 = 2 then
          begin
            PbSeArea53 := 353;
            PbSeArea7 := 353;
          end;
          WritArea38 := CounCodeGetCounCode3(PbSeArea7);
          ClosArea72 := 1;
          TermKeysUpdateTermKeys8('Installing with defaults for: '+GetCountry(WritArea38), 1);
        end;
      end
      else if PbSeArea53 = 61 then
      begin
        ClosArea71 := DialogsGetDialogs13('Which country', 'Australia', 'New Zealand', 'Other country', 1, 1);
        if ClosArea71 = 2 then
        begin
          PbSeArea53 := 64;
        end;
        ClosArea72Flag := ClosArea71 <> 3;
      end
      else
      begin
        ClosArea72 := DialogsGetDialogs11('You are living in '''+GetCountry(WritArea38)+''' right ?', 0, 1);
        if ClosArea72 <> 0 then
        begin
          TermKeysUpdateTermKeys8('Installing with defaults for: '+GetCountry(WritArea38), 1);
        end;
      end;
      if ClosArea72 = 0 then
      begin
        CostArea99 := PhonArea11;
        ColoSeleUpdateColoSele2;
        { Finish the output line. }
        WriteLn(('The first time you run Terminate you'+' must install COUNTRY in CONFIG.SYS.'));
        WriteLn(('A lot of the setup information is t'+'aken from COUNTRY.SYS, just install'));
        WriteLn(('in your CONFIG.SYS, boot, run Termin'+'ate once, remove CONNTRY again, boot.'));
        WriteLn(('Remember COUNTRY does not take up a'+'ny memory in your computer, but just'));
        WriteLn('replaces the currency, decimalpoints, time-seperators etc.');
        WriteLn(('Terminate will determine which intern'+'ational dialprefixes depending on the'));
        WriteLn('country code, that is another reason, why this is so important.');
        WriteLn(#10'Example for Denmark in CONFIG.SYS:');
        WriteLn(#10'COUNTRY = 45,,C:\DOS\COUNTRY.SYS');
        WriteLn(#10'45 is the Country code the same as your country dial code');
        { Finish the output line. }
        WriteLn('If you do not know your country code, look at the next page');
        WriteLn('or in a phonebook directory, press any key.');
        WriteLn('NOTE: New Zealand should use 61 in CONFIG.SYS');
        GetDosUti27;
        DialogsUpdateDialogs14;
        ColoSeleUpdateColoSele21;
        Halt;
      end;
    end;
    InfoTextUpdateInfoText8(1);
    WriteMemory(2, 6, 56, 20, CostArea20, CostArea21, 3, 1, HostArea15, ' New configuration ');
    CostArea99 := CostArea21;
    ColoSeleUpdateColoSele14(2, 2, 'Welcome to Terminate, the final terminal program');
    ColoSeleUpdateColoSele14(2, 5, 'Defaults have been generated');
    ColoSeleUpdateColoSele14(2, 10, 'Please do not get confused over all the commands,');
    ColoSeleUpdateColoSele14(2, 11, 'options, features, terms. Generally if you do not');
    ColoSeleUpdateColoSele14(2, 12, 'understand an option, do NOT change it.');
  end;
  for Value12 := 0 to 7 do
  begin
    HostArea26View[Temp + 1].v := PortAddressesView[Temp];
    HostArea28View[Temp + 1].v := PortIrqsView[Temp];
    PbSeArea21View2[Temp + 1].v := PortControlsView[Temp];
  end;
  if PhonArea25 <> 0 then
  begin
    WriteMemory(1, 1, ScreenCols, ScreenRows, 7, 7, 0, 0, 0, '');
    ColoSeleUpdateColoSele22;
    CostArea99 := 7;
    ColoSeleUpdateColoSele14(1, 1, ('Some PS/2 machines will hang if you try'+
  ' to access a comport that does not exist'));
    ColoSeleUpdateColoSele14(1, 2, ('If your PS/2 machine hangs, remove TER'+'MINAT.CFG or use the commandline switch'));
    ColoSeleUpdateColoSele14(1, 3, '/CONFIG.    Type ''TERMINAT ?'' to see all commandline options.');
    ColoSeleUpdateColoSele14(1, 4, ('Read ERRORS.DOC if you have problems'+'. A common problem for PS/2 owners is'));
    ColoSeleUpdateColoSele14(1, 5, 'forgetting to exclude memory regions when using a memory manager.');
    ColoSeleUpdateColoSele14(1, 6, ('Try DEVICE = C:\QEMM\QEMM386.SYS RAM X=B'+
  '000-FFFF and you will know if it''s QEMM!'));
    CostArea99 := 9;
    ColoSeleUpdateColoSele14(CentreCol - 24, ScreenRows - 10, (#220#220#220#220#220#220#220#220#220'  '#220+
#220#220#220#220#220#220#220#220#220#220#220#220+
'   '#220#220#220#220#220#220#220'       '#220#220#220#220#220#220#220));
    ColoSeleUpdateColoSele14(CentreCol - 24, ScreenRows - 9, (#220#220#220#220#220#220#220#220#220'  '#220+
#220#220#220#220#220#220#220#220#220#220#220#220+#220'  '#220#220#220#220#220#220#220#220' '+
'    '#220#220#220#220#220#220#220#220));
    ColoSeleUpdateColoSele14(CentreCol - 24, ScreenRows - 8, (
  '  '#220#220#220#220#220'      '#220#220#220#220#220'   '#220#220+
#220#220#220'  '#220#220#220#220#220#220#220+#220'   '#220#220#220#220#220#220#220#220));
    ColoSeleUpdateColoSele14(CentreCol - 24, ScreenRows - 7, (
  '  '#220#220#220#220#220'      '#220#220#220#220#220'   '#220#220+
#220#220'   '#220#220#220#220#220#220#220+#220#220' '#220#220#220#220#220#220#220#220#220));
    ColoSeleUpdateColoSele14(CentreCol - 24, ScreenRows - 6, ('  '#220#220#220#220#220'    '+
  '  '#220#220#220#220#220#220#220#220#220#220+
#220'    '#220#220#220#220' '#220#220+#220#220#220#220#220#220#220' '#220#220#220#220));
    ColoSeleUpdateColoSele14(CentreCol - 24, ScreenRows - 5, (
  '  '#220#220#220#220#220'      '#220#220#220#220#220'   '#220#220+
#220#220'   '#220#220#220#220'  '#220+#220#220#220#220#220#220'  '#220#220#220#220));
    ColoSeleUpdateColoSele14(CentreCol - 24, ScreenRows - 4, (
  '  '#220#220#220#220#220'      '#220#220#220#220#220'   '#220#220+
#220#220#220'  '#220#220#220#220'   '+#220#220#220#220#220'   '#220#220#220#220));
    ColoSeleUpdateColoSele14(CentreCol - 24, ScreenRows - 3, (#220#220#220#220#220#220#220#220#220'  '#220+
#220#220#220#220#220#220#220#220#220#220#220#220+#220'  '#220#220#220#220#220'    '+
#220#220#220'    '#220#220#220#220#220));
    ColoSeleUpdateColoSele14(CentreCol - 24, ScreenRows - 2, (#220#220#220#220#220#220#220#220#220'  '#220+
#220#220#220#220#220#220#220#220#220#220#220#220+'   '#220#220#220#220#220'     '#220'     '#220#220#220#220#220));
    ColoSeleUpdateColoSele14(CentreCol - 38, ScreenRows - 1, ('IBM is a registered trademark of Inter'+
'national Business Machines Corporation'));
    WritArea38 := DialogsGetDialogs12('IBM PS/2 detected, choose default setup for COM3 & COM4',
'COM3: $03E8,4,$0C  COM4: $02E8,3,$0B ', 'COM3: $3220,3,$0B  COM4: $3228,3,$0B ', 1, 1);
    if WritArea38 = 2 then
    begin
      PbSeArea22 := PbSeArea2;
      PbSeArea25Word := AsynArea5;
      PbSeArea23 := AsynArea6Value;
      PbSeArea24 := PbSeArea3Value;
    end;
    ColoSeleUpdateColoSele28;
  end;
  PbServUpdateModem;
  SetuArea18 := 0;
  EntrArea16Count := 1048576030;
  if (GetXmsCall = 0) and (DetectEms = 0) then
  begin
    SwapMode := 0;
  end
  else
  begin
    SwapMode := 1;
  end;
  SetuArea19 := PbSeArea12;
  SetuArea20 := 30;
  SetuArea21View := #13;
  WritArea100 := 250000;
  ClosArea99 := 254;
  SetuArea22 := 176;
  WritArea101 := 15;
  PbSeArea52 := 15;
  SetuArea23 := 64;
  ScrArea33View := '.';
  if CpuPArea13 <> 0 then
  begin
    ScrArea33View := Chr(PbSeArea9);
  end;
  PbSeArea54View := ',';
  if CpuPArea12 <> 0 then
  begin
    PbSeArea54View := Chr(PbSeArea8);
  end;
  DialArea25View := '-';
  if CpuPArea14 <> 0 then
  begin
    DialArea25View := Chr(PbSeArea10);
  end;
  WritArea103View := ':';
  if CpuPArea15 <> 0 then
  begin
    WritArea103View := Chr(PbSeArea11Value);
  end;
  WritArea104 := 196;
  ScrArea34 := -1;
  PbSeArea55 := -1;
  SetuArea30 := 1;
  SetuArea31 := 3;
  SetuArea32 := 1;
  SetuArea33 := 3;
  PbSeArea56 := 'Help';
  PbSeArea57 := '@HELP';
  PbSeArea58 := 'Scan';
  PbSeArea59 := 'SCAN C:';
  PbSeArea60 := 'FmtA';
  PbSeArea61 := 'Format A:';
  PbSeArea62 := 'zAdd';
  PbSeArea63 := 'Pkzip -a !Q @!@listfile.txt !M';
  PbSeArea64 := 'zMov';
  PbSeArea65 := 'Pkzip -m !Q @!@listfile.txt !M';
  PbSeArea66 := 'zUnp';
  PbSeArea67 := 'PkUnzip !F !D2\ !M';
  PbSeArea68 := 'VPic';
  PbSeArea69 := 'VPIC !F !M';
  PbSeArea70 := 'Pack';
  PbSeArea71 := 'SHEZ !F !M';
  PbSeArea72 := 'Blnk';
  PbSeArea73 := 'UTILS\BLANKER';
  PbSeArea74 := 'NCD';
  PbSeArea75View := 'NCD !M';
  PbSeArea76View := 'DEFRAG !M';
  PbSeArea77View := 'SCANDISK !M';
  PbSeArea80 := 'Default';
  for WritArea38Index := 2 to 5 do
  begin
    ModeArea50View2[WritArea38].v := 'Definable';
  end;
  ImpoArea7View := 'ATZ^M';
  PbSeArea81View := 'ATZ^M~~~AT S7=60 S0=0 V1 X4^M';
  PbSeArea82View := 'AT&C1&D2S0=0S7=60V1X4Z^M';
  PbSeArea83View := 'ATS0=0Q0E1X4^M';
  PbSeArea84 := 'ATE1X1Q0V1S7=60^M';
  PbSeArea85 := 'cFos';
  PbSeArea86View := 'AT&F X6 &D2^M';
  for WritArea38Index := 1 to 10 do
  begin
    ModeArea52View2[WritArea38].v := 'ATDT';
  end;
  PbSeArea87 := 'Default';
  PbSeArea88 := 'Definable';
  PbSeArea89 := 'ATDT0W';
  PbSeArea90 := 'Force  9600';
  PbSeArea92View := 'Force 14400';
  PbSeArea93View := 'Disable VFC';
  PbSeArea94View := 'Disable V34';
  PbSeArea95View := 'Disable V42b';
  PbSeArea96View := 'Disable MNP5';
  PbSeArea98 := 'ATDP';
  PbSeArea97 := 'Pulse';
  PbSeArea100View := 'AT&B2D';
  PbSeArea99 := 'ISDN bundling';
  ModeArea55 := CounCodeGetCounCode5(PbSeArea53);
  for WritArea38Index := 1 to 3 do
  begin
    ModeArea55View2[WritArea38].v := '^M';
  end;
  PbSeArea101 := 'Default';
  PbSeArea102 := 'Voice';
  PbSeArea103 := ';,,,,,H^M';
  PbSeArea104Value := 0;
  ConnArea24 := 'CONNECT';
  PbSeArea105 := 'NO CARRIER';
  PbSeArea106View := 'BUSY';
  PbSeArea107View := 'VOICE';
  PbSeArea108 := 'NO DIAL';
  PbSeArea109View := 'NO ANSWER';
  PbSeArea110 := 'BLACKLIST';
  ModeArea58 := 100;
  ModeArea59View := '^M~~~+++~~~ATH0^M';
  ModeArea61 := 'RING^M';
  ModeArea62 := 'OK^M';
  ConnArea25View := '^M~^M~';
  ConnArea26Count := 131117;
  ConnArea27 := 60;
  ModeArea63View := '~ATA^M';
  ModeArea64View := '~~~+++~~~';
  ModeArea65 := 'ATO^M';
  ModeArea66 := 0;
  FindFirst('DOWNLOAD\*.*', 63, SearchRec(ModeArea76View));           { Start the directory search. }
  if DosStatus <> 3 then
  begin
    for WritArea38Index := 1 to 8 do
    begin
      DownArea40View[WritArea38] := 'DOWNLOAD\';
    end;
    PbSeArea113 := 'DOWNLOAD\PICTURES\';
    PbSeArea114View := 'DOWNLOAD\SOUND\';
  end;
  PbSeArea116 := 'DOWNLOAD\PICTURES\';
  PbSeArea118View := 'DOWNLOAD\SOUND\';
  for WritArea38Index := 3 to 10 do
  begin
    SetuArea81View[WritArea38].v := 'DOWNLOAD\';
  end;
  for WritArea38Index := 11 to 16 do
  begin
    SetuArea81View[WritArea38].v := 'IN\';
  end;
  for WritArea38Index := 17 to 19 do
  begin
    SetuArea81View[WritArea38].v := 'DOWNLOAD\';
  end;
  PbSeArea115 := '*PICTURES';
  PbSeArea117 := '*SOUND';
  PbSeArea119View := '*MAIL';
  PbSeArea120View := '*.TIC';
  PbSeArea121View := '*.QW?';
  PbSeArea122View := '*.OP?';
  PbSeArea123View := 'NODE*.*';
  PbSeArea124View := 'Z?-DIFF.*';
  PbSeArea125View := '*ARCHIVE';
  PbSeArea126View := '*.*';
  SetuArea83View := 'UPLOAD\';
  SeleArea2 := 'SCRIPT\';
  DownArea42 := 'PROTOCOL\';
  FindFirst('CAPTURE\*.*', 63, SearchRec(ModeArea76View));            { Start the directory search. }
  if DosStatus <> 3 then
  begin
    SetuArea84 := 'CAPTURE\';
  end;
  SetuArea98 := 'TERMINAT.';
  WritArea108 := 'TERMINAT.LOG';
  FindFirst('PHONE\*.*', 63, SearchRec(ModeArea76View));
  if DosStatus <> 3 then
  begin
    PbFiArea19 := 'PHONE\';
  end;
  SetuArea86 := 'TERMINAT.SWP';
  FindFirst('UTILS\*.*', 63, SearchRec(ModeArea76View));              { Start the directory search. }
  if DosStatus <> 3 then
  begin
    KeysArea30View := 'UTILS\';
  end;
  Assign(LogCArea20, KeysArea30Text+'UPLOAD.TXT');
  {$I-}Reset(LogCArea20);
  if IOResult <> 0 then
  begin
    Rewrite(LogCArea20);
    if IOResult = 0 then                                              { Check the file operation. }
    begin
      WritArea38 := 0;
      FindFirst('GIVEAWAY\*.*', 32, SearchRec(ModeArea76View));
      while (DosStatus = 0) and (WritArea38 < 20) do
      begin
        Inc(WritArea38);
        WriteLn(LogCArea20, 'GIVEAWAY\'+ClosArea143Text);
        FindNext(SearchRec(ModeArea76View));
      end;
    end;
  end;
  Close(LogCArea20);                                                  { Release the file handle. }
  KeysArea22 := IOResult;
  FindFirst('MANUAL\*.*', 63, SearchRec(ModeArea76View));
  if DosStatus <> 3 then
  begin
    SetuArea87View := 'MANUAL\';
  end;
  SetuArea94 := 'DANBBS.REP';
  FindFirst(PbFiArea19+'AVATAR.KBD', 32, SearchRec(ModeArea76View));
  if DosStatus = 2 then
  begin
    DialogsUpdateDialogs11;
    Assign(PbSeArea411View, PbFiArea19+'AVATAR.KBD');                 { Associate the file with its DOS name. }
    Rewrite(PbSeArea411View, 2000);
    if IOResult = 0 then
    begin
      Write(PbSeArea411View2, DialArea29Value);
      Close(PbSeArea411View);
      KeysArea22 := IOResult;
    end;
  end;
  ProtArea18 := 1;
  ProtArea17 := 24;
  ProtArea19 := 1;
  ProtArea26 := 1;
  ProtArea27 := 1;
  ProtArea29 := 1;
  DownArea44 := 'rz'#13'**'#24;
  ProtArea32 := 1;
  ProtArea33 := 0;
  ProtArea34 := 10;
  for WritArea38Index := 1 to 10 do
  begin
    ProtArea34View[WritArea38].v := 1;
  end;
  PbSeArea129 := 90;
  PbSeArea130Value := 80;
  PbSeArea131Value := 65;
  PbSeArea132Value := 88;
  PbSeArea133Value := 49;
  PbSeArea134Value := 69;
  PbSeArea135Value := 89;
  PbSeArea136Value := 71;
  PbSeArea137Value := 75;
  PbSeArea138 := 67;
  for WritArea38Index := 11 to 22 do
  begin
    ProtArea11View[WritArea38].v := 1;
    DialArea26View[WritArea38].v := 1;
    PbSeArea112View[WritArea38].v := 1;
    PbSeArea111View[WritArea38].v := 1;
  end;
  PbSeArea139 := 'HydraCom';
  PbSeArea140 := 'Hydracom Bi-directional protocol';
  PbSeArea141View := 'HYDRACOM.EXE';
  PbSeArea144View := 'Port !P Speed !B Get !M';
  PbSeArea143 := 'Port !P Speed !B Send @!@UPLOAD.LST !M';
  PbSeArea142 := 79;
  PbSeArea145 := #24'cA\f5\a3'#24'a';
  PbSeArea146 := 'HSlink';
  PbSeArea147 := 'Upload/Download at the same time';
  PbSeArea148View := 'HSLINK.EXE';
  PbSeArea151View := '-P!P -B!B -U!0 -O -R !M';
  PbSeArea150 := '-P!P -B!B -U!0 -O -R @!@UPLOAD.LST !M';
  PbSeArea149 := 72;
  PbSeArea152 := 'HS*'#2'R';
  PbSeArea153 := 'BiModem';
  PbSeArea154 := 'Upload/Download/chat at the same time';
  PbSeArea155View := 'BIMODEM.COM';
  PbSeArea158View := '/B!B /L!P!M';
  PbSeArea157 := '/B!B /L!P!M';
  PbSeArea156 := 66;
  PbSeArea159 := ' '#8' '#8' '#8' '#8' '#8' '#8' '#8' '#8;
  PbSeArea160 := 'Zmodem external';
  PbSeArea161 := 'Omen Technology';
  PbSeArea162View := 'GSZ.EXE';
  PbSeArea165View := 'handshake on port !P speed !B pB4096 rz -Z -m -rr';
  PbSeArea164 := 'handshake on port !P speed !B sz';
  PbSeArea163 := 90;
  PbSeArea166 := 'rz'#13'**'#24;
  PbSeArea167 := 'PD Zmodem';
  PbSeArea168 := 'A Mandrella protocol';
  PbSeArea169View := 'LYNX.EXE';
  PbSeArea172View := 'R /!B /!P /R /S /H';
  PbSeArea171 := 'S /!B /!P /R /S /H';
  PbSeArea170 := 76;
  PbSeArea173 := 'Zmodem GIFLINK';
  PbSeArea174 := 'View GIF pictures while transfering';
  PbSeArea175View := 'GIFLINK.EXE';
  PbSeArea178View := '-p!P -b!B rz -rg!M';
  PbSeArea177 := '-p!P -b!B sz!M';
  PbSeArea176 := 73;
  PbSeArea179 := 'rz'#13'**'#24;
  PbSeArea180 := 'IceZmodem';
  PbSeArea181 := 'The cool Zmodem protocol';
  PbSeArea182View := 'IZM.EXE';
  PbSeArea185View := '!0 Port !P Speed !B rz !M';
  PbSeArea184 := 'Port !P Speed !B sz !M';
  PbSeArea183 := 67;
  PbSeArea186 := '*'#24'B00';
  PbSeArea187 := 'Super Zmodem';
  PbSeArea188 := 'Improved zmodem protocol';
  PbSeArea189View := 'SZMODEM.EXE';
  PbSeArea192View := 'PORT !P SPEED !B RZ /CFGPATH SZMODEM.CFG!M';
  PbSeArea191 := 'PORT !P SPEED !B SZ /CFGPATH SZMODEM.CFG @!@UPLOAD.LST!M';
  PbSeArea190 := 83;
  PbSeArea193 := 'Puma/Mpt';
  PbSeArea194 := 'Very fast and nice protocol';
  PbSeArea195View := 'MPT.EXE';
  PbSeArea198View := 'P!P S!B R !0';
  PbSeArea197 := 'P!P S!B S @!@UPLOAD.LST';
  PbSeArea196 := 77;
  PbSeArea199 := #22#8#22#8#22#13#22#8#22;
  PbSeArea200 := 'vFAST';
  PbSeArea201 := 'Very Fast protocol';
  PbSeArea202View := 'VFAST.EXE';
  PbSeArea205View := '!M -B!B -P!P -S';
  PbSeArea204 := '!M -B!B -P!P -R';
  PbSeArea203 := 86;
  PbSeArea206 := 'Jmodem';
  PbSeArea207 := 'Fast protocol up to 8k blocks';
  PbSeArea208View := 'JMODEM.EXE';
  PbSeArea211View := 'R!P *.*';
  PbSeArea210 := 'S!P ';
  PbSeArea209 := 74;
  PbSeArea212 := 'Smodem';
  PbSeArea213 := 'Bi-directional with chat';
  PbSeArea214View := 'SMODEM.EXE';
  PbSeArea216Value := 0;
  PbSeArea215 := 0;
  PbSeArea219View := '!M !E /r /p:!P /s:!B /d:!0';
  PbSeArea218 := '!M !E /r /p:!P /s:!B /d:!0 /u';
  PbSeArea217 := 33;
  PbSeArea220View := 'SMODEM'#24;
  ProtArea36 := 1;
  ProtArea37 := 1;
  ClearPbServ;
  CostArea28 := 'ATS0=0^M';
  CostArea31 := DialogsGetDialogs10;
  FileArea75 := 1;
  CostArea27View := 'HOST\';
  CostArea30 := 'DOWNLOAD\';
  CostArea29 := 'UPLOAD\';
  FileArea76 := 1;
  CostArea32 := 1;
  FileArea77 := 5;
  CostArea35 := 1;
  CostArea36View := 'RCVFAX 2 /p:1 /r:0 /w:c:\terminat\fax';
  CostArea38 := 2;
  CostArea39 := 78;
  CostArea40 := 60;
  for WritArea38Index := 1 to 3 do
  begin
    CostArea37View[WritArea38].v := 'Free';
  end;
  PbSeArea300 := 'Boot';
  PbSeArea301 := 'UTILS\BOOTW.COM';
  PbSeArea302 := 'Doorway';
  PbSeArea303 := 'HOST\DOOR.BAT !P !B !H !I !M';
  PbSeArea304 := 'Cleanup';
  PbSeArea305View := 'HOST\CLEANUP.BAT !M';
  CostArea44 := 50;
  CostArea45 := 90;
  PbSeArea306 := 'PLEASE ENTER YOUR FULL NAME';
  PbSeArea307 := 'WHAT IS YOUR NAME';
  PbSeArea308 := 'WHAT IS YOUR FIRST AND LAST NAME';
  PbSeArea309 := 'WHAT IS YOUR FIRST NAME';
  PbSeArea310 := 'ENTER YOUR FIRST AND LAST NAME';
  PbSeArea311 := 'YOUR NAME';
  PbSeArea312 := 'ENTER YOUR FULL NAME';
  PbSeArea313 := 'USERNAME';
  PbSeArea314 := 'NAME    :';
  PbSeArea315 := 'USER ID:';
  PbSeArea318 := 'PASSWORD';
  if PbSeArea7 = 45 then
  begin
    PbSeArea316 := 'HVAD HEDDER DU';
    PbSeArea317View := 'INDTAST DIT NAVN';
    PbSeArea319View := 'KODEORD';
  end;
  PbSeArea320 := 'Escapes, Name, Password';
  PbSeArea334 := '!E!W!N!P';
  PbSeArea321 := 'Escapes, Name, Y, Password';
  PbSeArea335 := '!E!W!NY!13!P';
  PbSeArea322 := 'Escapes, Name, J, Password';
  PbSeArea336 := '!E!W!NJ!13!P';
  PbSeArea323 := 'Escapes, First, Last name, Password';
  PbSeArea337 := '!E!W!F!L!P';
  PbSeArea324 := 'Escapes, IEMSI';
  PbSeArea338 := '!E';
  PbSeArea325 := 'Name, Password';
  PbSeArea339 := '!W!N!P';
  PbSeArea326 := 'Name, Y, Password';
  PbSeArea340 := '!W!NY!13!P';
  PbSeArea327 := 'Name, J, Password';
  PbSeArea341 := '!W!NJ!13!P';
  PbSeArea328 := 'First name, Last name, Password';
  PbSeArea342 := '!W!F!L!P';
  PbSeArea329 := 'Disable autologin and IEMSI';
  PbSeArea343 := '!I';
  PbSeArea330 := '1 Escape, Name, Password';
  PbSeArea344 := '!27!W!N!P';
  PbSeArea331 := 'PCBoard (e.g. The Owl''s Nest)';
  PbSeArea345 := '!13!D1!13!W!N!13!P';
  PbSeArea332 := 'InfoNet World-Connect CompuServe';
  PbSeArea346 := '!D3!13!13!13!D3C!13!D3CPS!13!W!N!P';
  PbSeArea333View := 'InfoNet Euro-Connect CompuServe';
  PbSeArea347View := '!D3!13!13!13!D3C!13!D3CSF!13!W!N!P';
  DosUArea45 := 1;
  DownArea49 := 1;
  CostArea52 := 10;
  CostArea69View := 'TERMINATE Mail System';
  PbSeArea348View := CounCodeGetCounCode4(PbSeArea53);
  CostArea50Value := 0;
  Randomize;
  PbSeArea353Count := 7274732;
  PbSeArea354Word := 9999;
  PbSeArea355View := 'Guest';
  PbSeArea356View := 'Guest';
  PbSeArea358View := 'Terminat';
  PbSeArea359View := 'Terminat';
  if PbSeArea7 = 49 then
  begin
    PbSeArea361View := 'Gast';
    PbSeArea362View := 'Gast';
  end;
  SetuArea9 := GetCounCode(PbSeArea7);
  for WritArea38Index := 1 to 12 do
  begin
    with CostArea46View3[WritArea38] do
    begin
      FieldWord := SetuArea9;
      FieldValue20 := 1;
      FieldValue21 := 1;
      FieldValue22 := 1;
      FieldValue23 := 1;
      FieldValue24 := 1;
      FieldValue25 := 1;
      FieldValue26 := 1;
      FieldValue27 := 1;
    end;
  end;
  PbSeArea357Value := 0;
  PbSeArea360Value := 0;
  PbSeArea368 := 0;
  if (PbSeArea53 = 49) or (PbSeArea53 = 44) or (PbSeArea53 = 45) then
  begin
    PbSeArea369 := 'COST-'+StriMessGetStriMess3(PbSeArea53, 3)+'.CST';
  end
  else
  begin
    PbSeArea369 := 'COST-001.CST';
  end;
  HostArea30 := 'COST-045.CST';
  HostArea31View := 'COST-049.CST';
  FindFirst(PbSeArea369, 32, SearchRec(ModeArea76View));              { Start the directory search. }
  if DosStatus <> 0 then
  begin
    FindFirst(KeysArea30Text+PbSeArea369, 32, SearchRec(ModeArea76View));
    if DosStatus <> 0 then
    begin
      PbSeArea368 := 0;
    end;
  end;
  ClosArea109 := 1;
  ClosArea110 := 1;
  HostArea32 := 1;
  HostArea33 := 1;
  if PbSeArea7 = 972 then
  begin
    WritArea112 := #135'"'#153;
  end
  else
  begin
    WritArea112 := CpuPArea11;
  end;
  PbSeArea370 := PbSeArea13Value;
  HostArea34 := '$';
  HostArea35Ptr := nil;
  HostArea39 := 12;
  if PbSeArea53 = 31 then
  begin
    PbSeArea370 := 2;
    HostArea37Count := 15;
    PbSeArea371 := 15;
  end
  else if PbSeArea53 = 44 then
  begin
    PbSeArea370 := 4;
  end
  else if PbSeArea53 = 45 then
  begin
    PbSeArea370 := 3;
    HostArea36 := 125;
  end
  else if PbSeArea53 = 49 then
  begin
    PbSeArea370 := 2;
    PbSeArea371 := 23;
    HostArea38Count := 23;
  end;
  DownArea43 := 'TERMINAT.ASC';
  SetuArea100 := 'PKZIP -m -3 !M';
  SetuArea101 := 'PKUNZIP !M';
  ScrArea36 := 'TERMINAT.HIS';
  for WritArea38Index := 1 to 8 do
  begin
    with CostArea60View[WritArea38].v do
    begin
      FieldValue12 := 1;
      FieldValue13 := 1;
    end;
  end;
  PbSeArea372 := 'DAN BBS';
  ClosArea111View := '43623990';
  if PbSeArea7 <> 45 then
  begin
    PbSeArea373 := 0;
    ClosArea111View := ModeArea55+'45 43623990';
  end;
  ClosArea113 := 1;
  CostArea80 := 1;
  CostArea66 := 1;
  CostArea81 := 1;
  CostArea68 := 'IN\';
  ClosArea114View := 'OUT\ZONE\';
  PbSeArea374View := 'TERMAIL\NODELIST.*';
  ImpoArea15 := 'TERMAIL\TER-NODE.*';
  if PbSeArea53 = 45 then
  begin
    PbSeArea376View := 'DK-POINT.LST';
    PbSeArea375 := 1;
  end;
  for WritArea38Index := 1 to 2 do
  begin
    ModeArea72View[WritArea38].v := 1;
  end;
  CostArea72 := 'PASSWORD.TXT';
  PbServUpdatePbServ;
  PbSeArea381View := 'ISDNA';
  PbSeArea382View := 'ISDNB';
  PbSeArea383View := 'ISDNC';
  PbSeArea384View := 'V34';
  PbSeArea385View := 'VFC';
  PbSeArea386View := 'V32T';
  PbSeArea387View := 'PEP';
  PbSeArea388View := 'H16';
  PbSeArea389View := 'H14';
  PbSeArea390View := 'HST';
  PbSeArea391View := 'ZYX';
  PbSeArea392View := 'V32B';
  PbSeArea393View := 'V32';
  PbSeArea394View := '*';
  for WritArea38Index := 1 to 3 do
  begin
    PbSeArea379View[WritArea38].v := 6;
  end;
  for WritArea38Index := 1 to 16 do
  begin
    PbSeArea380View[WritArea38].v := 1;
  end;
  for WritArea38Index := 1 to 10 do
  begin
    PbSeArea395View[WritArea38].v := 1;
    PbSeArea396View[WritArea38].v := 100;
  end;
  CostArea75 := 1;
  ClosArea116 := 3;
  CostArea76 := 'TERMAIL\TM.EXE !M !E';
  CostArea77 := 'TERMAIL\TM.EXE /TOSS !M !E';
  CostArea78 := 'TERMAIL\TM.EXE /SCAN !M !E';
  ClosArea119 := '2:236/111';
  ClosArea121 := 'DANHOME.EXE';
  LogCArea4View := 'LODB.TXT';
  LogCArea7 := 1;
  LogCArea8 := 30;
  LogCArea9 := 34;
  LogCArea10 := 49;
  LogCArea11 := 90;
  LogCArea12 := 94;
  LogCArea13 := 96;
  LogCArea14 := 132;
  LogCArea15 := 134;
  LogCArea16 := 173;
  PathArea3 := 9;
  PathArea5 := 1;
  PathArea6 := 9600;
  PathArea9 := 48;
  FileArea79 := 'TERMINATE';
  PathArea18 := 1;
  FileArea81 := 3;
  PathArea16 := 60;
  ErroArea10 := 60;
  PathArea17 := 60;
  PathArea10 := 1728;
  PathArea13 := 0;
  PathArea14 := 60;
  PathArea12 := 60;
  case DownArea6Value of
    1:
      begin
        LogCArea2Text := ' LITE';
      end;
    2:
      begin
        LogCArea2Text := ' PLUS';
      end;
  else
    LogCArea2 := 0;
  end;
  PathArea11 := 'Page $P of $N, Via Terminate'+LogCArea2Text+' $V:  $D  $T,  Sender:  $I';
  FileArea91 := 'FAX\FAXPRINT.BAT !M';
  FindFirst('FAX\*.*', 63, SearchRec(ModeArea76View));                { Start the directory search. }
  if DosStatus <> 3 then
  begin
    FileArea83 := 'FAX\';
  end;
  FindFirst('FAX\IN\*.*', 63, SearchRec(ModeArea76View));
  if DosStatus <> 3 then
  begin
    FileArea84 := 'FAX\IN\';
  end;
  FindFirst('FAX\OUT\*.*', 63, SearchRec(ModeArea76View));            { Start the directory search. }
  if DosStatus <> 3 then
  begin
    PathArea20 := 'FAX\OUT\';
  end;
  if (PbSeArea4 = 850) or (PbSeArea4 = 857) or (PbSeArea4 = 860) or (PbSeArea4 = 863) or (PbSeArea4 = 865) then
  begin
    PbSeArea397 := 'T-'+StriMessGetStriMess2(PbSeArea4)+'.FNT';
  end
  else
  begin
    PbSeArea397 := 'T-437.FNT';
  end;
  if PbSeArea53 = 90 then
  begin
    PbSeArea397 := 'T-857.FNT';
  end;
  if PbSeArea53 = 972 then
  begin
    PbSeArea397 := 'HEBREW.FNT';
  end;
  FileArea85Value := 0;
  PathArea21 := 'LOGO.PCX';
  FileArea86 := 'COVER.TXT';
  FileArea88 := 'TERMINAT';
  ClosArea133 := 'MULTI.LST';
  ClosArea134 := 'MULTIFAX.TXT';
  ClosArea135 := 'COVER.TXT';
  ClosArea136 := 60;
  FileArea89 := 1;
  FileArea90 := 'PRN';
  FileArea92 := 1;
  FileArea93 := 0;
  FileArea94 := 0;
  FileArea95 := 1;
  PbSeArea398 := 68;
  PbSeArea399 := 'DEMO';
  PbSeArea400View := 'PreScription demo';
  FillChar(PbSeArea402, Ofs(ScrArea42) - Ofs(PbSeArea402), 1);        { Initialise the work area. }
  ClosArea123 := 1;
  ClosArea124 := 1;
  ClosArea125 := 0;
  ShellDirectory := '\';
  ClosArea130View := '\';
  SizeArea2 := 1000000;
  ClosArea132 := 1;
  ZoneArea := 65535;
  ZoneArea3 := 65535;
  CostArea53Word := 21914;
  ClosArea105 := 'FILELIST\';
  MkDir('FILELIST');
  KeysArea22 := IOResult;                                             { Check the file operation. }
  if Value <> 0 then
  begin
    PbSeArea78 := 0;
    SetuArea35 := 1;
    FileArea45 := 1;
    PbSeArea5 := 1;
    PbSeArea79 := 0;
    FileArea42Value := 0;
    PhonArea28 := 0;
    ColoArea36 := 1;
    HostArea20 := 1;
    WritArea11 := 1;
    HostArea18 := 1;
    if DialogsGetDialogs11('Do you want keyclicks', 0, 0) <> 0 then
    begin
      DosUArea23 := 1;
      SetuArea39 := 1;
    end;
    DialArea24 := 0;
    ClosArea126 := 0;
    ClosArea99 := 42;
    ColoSeleUpdateColoSele21;
    ColoSeleUpdateColoSele30;
    DosUti20UpdateDosUti20(CentreCol - 25, ScreenRows shr 1 - 2);
    DosUti20UpdateDosUti20(CentreCol + 5, ScreenRows shr 1 - 2);
    CostArea99 := 7;
    ColoSeleUpdateColoSele14(1, 1, ('We hope that Terminate will be your'+' eyes to the world. Read next lines'));
    ColoSeleUpdateColoSele14(1, 2, ('To make things a little easier for '+'you to setup, everything is allready'));
    ColoSeleUpdateColoSele14(1, 3, ('changed to best performance. Termin'+'ate has been developed together with'));
    ColoSeleUpdateColoSele14(1, 4, ('several blind people, who all have '+'got the changes that they requested.'));
    ColoSeleUpdateColoSele14(1, 5, ('Please if you have any suggestions t'+'hat particular can help blind people'));
    ColoSeleUpdateColoSele14(1, 6, ('send a letter to us at once, so it '+'can be included at soon as possible.'));
    ColoSeleUpdateColoSele14(1, 7, ('SerWiz Comm, the worldwide distributor '+'of Terminate. Press any key to continue'));
    MoveCursor(1, 1);                                                 { Position the cursor in the window. }
    GetDosUti27;
    DosUti26UpdateDosUti2610;
    ColoSeleUpdateColoSele31;
    if DialogsGetDialogs12(StriMessClearStriMess('Color palette', 70), 'Blind palette or press cursor down',
'Monochrome palette or press cursor up', 1, 1) = 1 then
    begin
      DispatchInfoText2(14);
    end
    else
    begin
      DispatchInfoText2(8);
    end;
    TermKeysUpdateTermKeys9('REMEMBER TO READ DOCS\BLIND.DOC before you start', 30, 1);
  end;
  PbSeArea127 := 'Q.EXE !M!E';
  PbSeArea128View := '-N@LINE';
  DialArea27 := '@LIST';
  if Arg6 = 0 then
  begin
    ClearSelect;
    PbSeArea21Value := 255;
    if Pos('/NOIMPORT ', PhonArea39) = 0 then                         { Locate the text in the string. }
    begin
      ImportPBReadBlockPassword;
    end;
    if Arg6 = 0 then
    begin
      PbSeArea127Value := 0;
      UpdatePbServ;
      if PbSeArea127Value = 0 then
      begin
        LogCArea2Text := FSearch('Q.EXE', GetEnv('PATH'));
        if LogCArea2 = 0 then
        begin
          LogCArea2Text := FSearch('EDIT.COM', GetEnv('PATH'));
        end;
        if LogCArea2 = 0 then
        begin
          LogCArea2Text := FSearch('NCEDIT.EXE', GetEnv('PATH'));
        end;
        if LogCArea2 = 0 then
        begin
          LogCArea2Text := 'EDIT';
        end;
        if LogCArea2 + 5 > 47 then
        begin
          LogCArea2Text := ClosRe10GetClosRe10(LogCArea2Text);
        end;
        LogCArea2Text := LogCArea2Text+' !E!M';
        if Pos('Q.EXE', LogCArea2Text) = 0 then                       { Locate the text in the string. }
        begin
          PbSeArea128Value := 0;
        end;
        PbSeArea127 := LogCArea2Text;
      end;
    end;
    if (PbSeArea21Value = 255) or (PbSeArea21Value < 1) or (PbSeArea21Value > 10) then
    begin
      PbSeArea21Value := 1;
      ClosArea72 := 0;
      if DialogsGetDialogs12('Default device installation            ', 'Autodetect modem on port COM1-COM4',
'Port, ISDN, Fossil, Int 14h, Digiboard', 1, 0) = 1 then
      begin
        ClosArea72 := PbServGetPbServ;
      end;
      if ClosArea72 = 0 then
      begin
        ModemEdUpdateSetup(ScreenCols - 31, PbSeArea21Value);
      end;
      if CfgArea2 = 0 then
      begin
        WritReseUpdateWritRese20(PbSeArea21Value);
        WritReseUpdateOpen(0);
        if (DownArea19 <> 0) and (DialogsGetDialogs11('cFos detected, do you want to read DOCS\ISDN.DOC ?', 0, 1) <> 0)
  then
        begin
          ReportDialogsList('DOCS\ISDN.DOC', 0);
        end;
        if WritArea46 = 3 then
        begin
          WritArea38 := DialogsGetDialogs12('Disable extended information while transfering files       ',
'Yes, with channel bundling it might slow down the transfer',
'No, I can always press I to toggle INFO while transfering', 1, 1);
          if WritArea38 = 1 then
          begin
            PbSeArea79 := 0;
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
      if LastKey <> 65535 then
      begin
        ModemEdUpdateSelect2(60, PbSeArea21View3[PbSeArea21Value].v, CfgArea5View2[PbSeArea21Value].v);
      end;
      if CfgArea2 = 0 then
      begin
        WritReseUpdateWritRese21;
      end;
    end;
    PbSeArea44 := ModeArea45View[PbSeArea21Value].v;
    PbSeArea46Count := PbSeArea21View[PbSeArea21Value].v;
    PbSeArea49 := ModeArea45View[PbSeArea21Value].v;
    PbServUpdatePbServ2;
    ClosArea131 := Word(PbSeArea21View[PbSeArea21Value].v div 10);
    if SetuArea7 = 187 then
    begin
      PbSeArea351View := StriMessGetStriMess17(StartupGetStartup2(1, 0));
    end;
    WritArea38 := Pos('/', PbSeArea351);                              { Locate the text in the string. }
    if WritArea38 <> 0 then
    begin
      Delete(PbSeArea351, WritArea38, 255);
    end;
    PbSeArea351View := StriMessGetStriMess17(PbSeArea351);
    repeat
      TermKeysGetTermKeys17(PbSeArea351Value, 'Name to use at logins', 50, AllCharsView);
      PbSeArea351View := StriMessGetStriMess17(PbSeArea351);
      if PbSeArea351Value <> 0 then
      begin
        TermKeysUpdateSelect(PbSeArea351Value);
      end;
    until PbSeArea351Value <> 0;
    LogCArea2Text := PbSeArea348;
    repeat
      TermKeysGetTermKeys17(PbSeArea348Value, 'City, State or City, Country', 40, AllCharsView);
      if LogCArea2Text=PbSeArea348 then
      begin
        TermKeysUpdateTermKeys9('PLEASE enter CITY,STATE or CITY,COUNTRY', 25, 1);
      end;
    until LogCArea2Text<>PbSeArea348;
    repeat
      TermKeysGetTermKeys17(CostArea50Value, 'Your phone numbers (voice, data, fax)', 40, [32, 33, 35, 40..43, 45, 46,
  48..57, 65..90, 97..122]);
    until CostArea50Value <> 0;
    DownArea51 := '@';
    ClosArea146 := 0;
    { Check the keyboard input. }
    LastKey := TermKeysGetTermKeys17(DownArea51Value,
  'Internet address, RETURN=None/Accept (example: bo@serwiz.thegap.com)', 70, AllCharsView);
    if DownArea51<>'@' then
    begin
      PbSeArea363View := Copy(DownArea51, 1, 50);
      LastKey := TermKeysGetTermKeys17(ClosArea146, 'Internet password', 70, AllCharsView);
      PbSeArea365View := Copy(ClosArea146Text, 1, 24);
    end;
    PbSeArea412 := '0,0';
    PbSeArea413Value := 0;
    LastKey := TermKeysGetTermKeys17(PbSeArea412Value, 'CompuServe address, RETURN=None/Accept (example: 100332,3335)',
  70, AllCharsView);
    if PbSeArea412<>'0,0' then
    begin
      PbSeArea349Count := StriMessGetStriMess5(StriMessGetStriMess31(PbSeArea412, 1));
      PbSeArea350Count := StriMessGetStriMess5(StriMessGetStriMess31(PbSeArea412, 2));
      PbSeArea366View := Copy(PbSeArea412, 1, 50);                    { Extract the required part of the string. }
      LastKey := TermKeysGetTermKeys17(PbSeArea413Value, 'CompuServe password', 70, AllCharsView);
      PbSeArea367View := Copy(PbSeArea413, 1, 24);
    end;
    PbSeArea414 := TermKeysGetTermKeys9(ClosArea107View);
    LastKey := TermKeysGetTermKeys17(PbSeArea414Value,
  'Fidonet-style address, RETURN=None/Accept (example: 2:236/111.9999)', 70, AllCharsView);
    ClearTermKeys(PbSeArea414, ClosArea107Value);
    for WritArea38Index := 1 to 5 do
    begin
      InfoArea19View2[WritArea38] := Copy(InfoArea19View2[WritArea38], 1, 40);
    end;
    PbServCloseClose('ANSI.KBD', DownArea51, ClosArea146Text, PbSeArea412, PbSeArea413, PbSeArea414);
    PbServCloseClose('AVATAR.KBD', DownArea51, ClosArea146Text, PbSeArea412, PbSeArea413, PbSeArea414);
    PbServCloseClose('VT100.KBD', DownArea51, ClosArea146Text, PbSeArea412, PbSeArea413, PbSeArea414);
    if Value = 0 then
    begin
      PbServCloseClose2('ANSI.KBD');
    end;
    UpdateDigits(CostArea53, ' Birthday (when were you born) ');
    ImportPBUpdateFind;
    Assign(LogCArea20, 'TERMAIL\TM.CFG');                             { Associate the file with its DOS name. }
    Assign(PbSeArea403File, 'TERMAIL\TM.NEW');
    Reset(LogCArea20);
    if IOResult = 0 then
    begin
      Rewrite(PbSeArea403File);
      if IOResult = 0 then
      begin
        if FileArea45 <> 0 then
        begin
          {$I+}WriteLn(PbSeArea403File, (#13#10'% Inserted by Terminate in'+
  'stallation'#13#10'BlindSupport'#13#10#13#10));
        end;
        while Byte(Eof(LogCArea20)) = 0 do                            { Check for the end of the file. }
        begin
          ReadLn(LogCArea20, LogCArea2Text);
          if (StriHelpGetStriHelp12(StriMessGetStriMess29(LogCArea2Text, 1))='USER') and (StriMessGetStriMess29(
  LogCArea2Text, 2)='1') then
          begin
            WriteLn(PbSeArea403File, LogCArea2Text);
            ReadLn(LogCArea20, LogCArea2Text);
            WriteLn(PbSeArea403File, 'Name        '+PbSeArea351);
            ReadLn(LogCArea20, LogCArea2Text);
            ClosArea152View := ClosArea107View;
            { Finish the output line. }
            WriteLn(PbSeArea403File, 'Address     '+TermKeysGetTermKeys9(ClosArea152View));
            ReadLn(LogCArea20, LogCArea2Text);
            WritArea38 := ClosArea155;
            ClosArea155 := 0;
            WriteLn(PbSeArea403File, 'Route-To    '+TermKeysGetTermKeys9(ClosArea152View));
            ClosArea155 := WritArea38;
            for WritArea38Index := 1 to 6 do
            begin
              ReadLn(LogCArea20, LogCArea2Text);
              WriteLn(PbSeArea403File, LogCArea2Text);
            end;
            ReadLn(LogCArea20, LogCArea2Text);                        { Read through the end of the line. }
            if (PbSeArea363 = 0) or (PbSeArea364Value = 64) then
            begin
              LogCArea2Text := StriMessGetStriMess13(PbSeArea351, [32], 95)+'@p'+StriMessGetStriMess2(ClosArea155)+'.f'+
  StriMessGetStriMess2(ClosArea154)+'.n'+StriMessGetStriMess2(
ClosArea153)+'.z'+StriMessGetStriMess2(ClosArea152)+'.fidonet.org';
            end
            else
            begin
              LogCArea2Text := PbSeArea363Text;
            end;
            { Finish the output line. }
            WriteLn(PbSeArea403File, 'ReplyAddr   '+LogCArea2Text);
          end
          else if StriHelpGetStriHelp12(StriMessGetStriMess29(LogCArea2Text, 1))='EDITOR' then
          begin
            WriteLn(PbSeArea403File, 'Editor      '+StriMessGetStriMess29(PbSeArea127, 1)+' @FILE');
            ReadLn(LogCArea20, LogCArea2Text);
            LogCArea2Text := 'LineCommand';
            if PbSeArea128Value = 0 then
            begin
              LogCArea2Text := '% '+LogCArea2Text;
            end
            else
            begin
              LogCArea2Text := LogCArea2Text+' '+PbSeArea128;
            end;
            WriteLn(PbSeArea403File, LogCArea2Text);                  { Finish the output line. }
          end
          else if StriHelpGetStriHelp12(StriMessGetStriMess29(LogCArea2Text, 1))='REALTIME24' then
          begin
            if DosUArea24 <> 0 then
            begin
              WriteLn(PbSeArea403File, LogCArea2Text);
            end
            else
            begin
              WriteLn(PbSeArea403File, '% RealTime24');               { Finish the output line. }
            end;
          end
          else
          begin
            WriteLn(PbSeArea403File, LogCArea2Text);
          end;
        end;
        {$I-}Close(PbSeArea403File);
        KeysArea22 := IOResult;
      end;
      Close(LogCArea20);                                              { Release the file handle. }
      KeysArea22 := IOResult;
      if KeysArea22 = 0 then
      begin
        Erase(LogCArea20View);
        Rename(PbSeArea403View, 'TERMAIL\TM.CFG');
        KeysArea22 := IOResult;
      end;
    end;
    DialArea27 := '@LIST';
    CostArea2 := 0;
    PbSeArea352View := 'Secret';
    repeat
      repeat
        TermKeysGetTermKeys17(PbSeArea352Value, 'Default password', 24, AllCharsView);
      until DialogsAllocBufferPassword(PbSeArea352Value, 24, 1) <> 0;
    until PbSeArea352Value <> 0;
    CostArea2 := 1;
    KeysArea36 := StriMessGetStriMess35(PbSeArea351, 666);
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele21;
  end
  else
  begin
    PbSeArea21Value := 1;
    Assign(PhonArea38, 'UPGRADE.CFG');                                { Associate the file with its DOS name. }
  end;
  TermKeysSetWrite(0);
end;

end.
