{ Registration form, help texts, modem hints. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit InfoText;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure ScanInfoText;
procedure DrawInfoText;
procedure DrawInfoTextTerminal;
procedure DispatchInfoText(Arg: byte);
procedure FormatInfoTextModem;
procedure SetInfoText;
procedure InfoTextFindFileName(Arg: byte);
implementation
uses ImportPB, Config, Dialogs, TermLogo, EmsProbe, TermUtil, RegInfo, LoginMac, WinPick, KeyInput, Windows, MouseDrv,
  MenuFmt, StrUtil, Country, Calendar, XmsDrv, OpCrt;
type
  TVariantFieldRec=record case word of 0: (Filler: array[1..112] of byte; ItemValue: byte);
    1: (Filler2: array[1..113] of byte; ItemValue2: byte);
    2: (Filler3: array[1..115] of byte; ItemValue3: byte);
    3: (Filler4: array[1..116] of byte; ItemValue4: byte);
    4: (Filler5: array[1..117] of byte; ItemValue5: byte);
    5: (Filler6: array[1..118] of byte; ItemValue6: byte);
    6: (Filler7: array[1..120] of byte; ItemValue7: byte);
    7: (Filler8: array[1..121] of byte; ItemValue8: byte);
    8: (Filler9: array[1..153] of byte; ItemIndex: integer);
    9: (Filler10: array[1..163] of byte; ItemValue9: byte) end;
  TBlock190=record case byte of 0: (f: TVariantFieldRec); 1: (x: array[1..190] of byte) end;
  TBlock263=record case byte of 0: (f: byte); 1: (x: array[1..263] of byte) end;
  TBlock28=record case byte of 0: (f: byte); 1: (x: array[1..28] of byte) end;
  TVariantFieldRec2=record case word of 0: (ItemValue10: byte);
    1: (Filler11: array[1..21] of byte; ItemValue11: byte);
    2: (Filler12: array[1..25] of byte; ItemValue12: byte);
    3: (Filler13: array[1..26] of byte; ItemValue13: byte);
    4: (Filler14: array[1..27] of byte; ItemValue14: byte);
    5: (Filler15: array[1..28] of byte; ItemValue15: byte) end;
  TBlock29=record case byte of 0: (f: TVariantFieldRec2); 1: (x: array[1..29] of byte) end;
  TBlock292=record case byte of 0: (f: TStr10); 1: (x: array[1..29] of byte) end;
  TBlock293=record case byte of 0: (f: TStr8); 1: (x: array[1..29] of byte) end;
  TBlock2=record case byte of 0: (f: byte); 1: (x: array[1..2] of byte) end;
  TBlock41=record case byte of 0: (f: byte); 1: (x: array[1..41] of byte) end;
  TBlock4=record case byte of 0: (f: byte); 1: (x: array[1..4] of byte) end;
  TBlock42=record case byte of 0: (f: integer); 1: (x: array[1..4] of byte) end;
  TVariantFieldRec3=record case word of 0: (ItemValue16: byte);
    1: (Filler16: array[1..1] of byte; ItemValue17: byte);
    2: (Filler17: array[1..23] of byte; ItemCount: longint);
    3: (Filler18: array[1..27] of byte; ItemValue18: byte);
    4: (Filler19: array[1..28] of byte; ItemValue19: byte);
    5: (Filler20: array[1..29] of byte; ItemValue20: byte);
    6: (Filler21: array[1..30] of byte; ItemValue21: byte);
    7: (Filler22: array[1..31] of byte; ItemCount2: longint);
    8: (Filler23: array[1..36] of byte; ItemValue22: byte);
    9: (Filler24: array[1..38] of byte; ItemValue23: byte);
    10: (Filler25: array[1..41] of byte; ItemValue24: byte);
    11: (Filler26: array[1..42] of byte; ItemValue25: byte);
    12: (Filler27: array[1..43] of byte; ItemValue26: byte);
    13: (Filler28: array[1..44] of byte; ItemValue27: byte);
    14: (Filler29: array[1..46] of byte; ItemField: TStr8);
    15: (Filler30: array[1..55] of byte; ItemValue28: byte) end;
  TBlock56=record case byte of 0: (f: TVariantFieldRec3); 1: (x: array[1..56] of byte) end;
  TVariantFieldRec4=record case word of 0: (Filler31: array[1..44] of byte; ItemValue29: byte);
    1: (Filler32: array[1..54] of byte; ItemValue30: byte);
    2: (Filler33: array[1..55] of byte; ItemValue31: byte) end;
  TBlock562=record case byte of 0: (f: TVariantFieldRec4); 1: (x: array[1..56] of byte) end;
  TVariantFieldRec5=record case word of 0: (Filler34: array[1..1] of byte; ItemValue32: byte);
    1: (Filler35: array[1..2] of byte; ItemField2: TStr20) end;
  TBlock563=record case byte of 0: (f: TVariantFieldRec5); 1: (x: array[1..56] of byte) end;
  TBlock564=record case byte of 0: (f: byte); 1: (x: array[1..56] of byte) end;
  TBlock565=record case byte of 0: (f: longint); 1: (x: array[1..56] of byte) end;
  TBlock566=record case byte of 0: (f: TStr20); 1: (x: array[1..56] of byte) end;
  TBlock60=record case byte of 0: (f: TStr46); 1: (x: array[1..60] of byte) end;
  TBlock80=record case byte of 0: (f: byte); 1: (x: array[1..80] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue33: byte) end;
  PString=^string;
  PDataView=^TDataView;
var
  UserBuf24Buffer2: array[0..343] of TBlock190 absolute UserBuf24;
  PortIrqsBuffer: array[0..65519] of byte absolute PortIrqs;
  PortControlsBuffer: array[0..65519] of byte absolute PortControls;
  InfoFlag170Buffer: array[0..65519] of byte absolute InfoFlag170;
  StatusDotsBuffer: array[0..65519] of char absolute StatusDots;
  ProtFlag6Buffer: array[0..248] of TBlock263 absolute ProtFlag6;
  InfoFlag68Buffer: array[0..248] of TBlock263 absolute InfoFlag68;
  InfoFlag69Buffer: array[0..248] of TBlock263 absolute InfoFlag69;
  DialFlag29Buffer: array[0..248] of TBlock263 absolute DialFlag29;
  ConfBuf7Buffer2: array[0..2519] of TStr25 absolute ConfBuf7;
  InfoFlag112Buffer: array[0..2339] of TBlock28 absolute InfoFlag112;
  InfoFlag113Buffer: array[0..2339] of TBlock28 absolute InfoFlag113;
  ConfFlag44Buffer2: array[0..2258] of TBlock29 absolute ConfFlag44;
  ConfBuf9Buffer2: array[0..2258] of TBlock292 absolute ConfBuf9;
  InfoBuf131Buffer: array[0..2258] of TBlock293 absolute InfoBuf131;
  ProtFlag20Buffer: array[0..32759] of TBlock2 absolute ProtFlag20;
  PortAddressesBuffer: array[0..32759] of integer absolute PortAddresses;
  ModeBuf15Buffer2: array[0..2112] of TStr30 absolute ModeBuf15;
  InfoBuf4Buffer: array[0..1597] of TBlock41 absolute InfoBuf4;
  InfoBuf4Buffer2: array[0..1597] of TStr40 absolute InfoBuf4;
  ConfBuf8Buffer2: array[0..1393] of TStr46 absolute ConfBuf8;
  InfoFlag15Buffer: array[0..16379] of TBlock4 absolute InfoFlag15;
  InfoBuf13Buffer2: array[0..16379] of TBlock4 absolute InfoBuf13;
  InfoFlag14Buffer: array[0..16379] of TBlock42 absolute InfoFlag14;
  PortFlag4Buffer: array[0..1169] of TBlock56 absolute PortFlag4;
  UserBuf33Buffer: array[0..1169] of TBlock562 absolute UserBuf33;
  PortFlag4Buffer2: array[0..1169] of TBlock563 absolute PortFlag4;
  ConfFlag32Buffer: array[0..1169] of TBlock564 absolute ConfFlag32;
  InfoBuf13Buffer3: array[0..1169] of TBlock564 absolute InfoBuf13;
  InfoBuf13Buffer: array[0..1169] of TBlock565 absolute InfoBuf13;
  StarFlag15Buffer2: array[0..1169] of TBlock566 absolute StarFlag15;
  SetuBuf16Buffer: array[0..1091] of TBlock60 absolute SetuBuf16;
  InfoBuf212Buffer: array[0..818] of TBlock80 absolute InfoBuf212;
  InfoBuf212Buffer2: array[0..818] of TStr79 absolute InfoBuf212;
  UartNumValue: byte absolute UartNum;
  InfoLong3Value: byte absolute InfoLong3;
  InfoFlagValue: byte absolute InfoFlag;
  DialFlag6Value: byte absolute DialFlag6;
  ConfFlag3Value: byte absolute ConfFlag3;
  CpuPFlag8Value: byte absolute CpuPFlag8;
  CpuPFlag9Value: byte absolute CpuPFlag9;
  CpuPFlag10Value: byte absolute CpuPFlag10;
  CpuPFlag11Value: byte absolute CpuPFlag11;
  InfoFlag5Value: byte absolute InfoFlag5;
  InfoNum4Value: byte absolute InfoNum4;
  DialFlag12Value: byte absolute DialFlag12;
  ScreenColsValue: byte absolute ScreenCols;
  CentreColValue: byte absolute CentreCol;
  ScreenRowsValue: byte absolute ScreenRows;
  UIFlag28Value: byte absolute UIFlag28;
  DialBuf5Value: byte absolute DialBuf5;
  DialFlag15Value: byte absolute DialFlag15;
  InfoFlag6Value: byte absolute InfoFlag6;
  StarLong5Value: byte absolute StarLong5;
  InfoFlag7Value: byte absolute InfoFlag7;
  UIFlag29Value: byte absolute UIFlag29;
  DialFlag16Value: byte absolute DialFlag16;
  HelpFlag2Value: byte absolute HelpFlag2;
  HelpFlag3Value: byte absolute HelpFlag3;
  MainFlag8Value: byte absolute MainFlag8;
  MainFlag9Value: byte absolute MainFlag9;
  InfoFlag9Value: byte absolute InfoFlag9;
  ConfFlag33Value: byte absolute ConfFlag33;
  InfoFlag10Value: byte absolute InfoFlag10;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  ConfFlag38Value: byte absolute ConfFlag38;
  ConfFlag39Value: byte absolute ConfFlag39;
  InfoFlag11Value: byte absolute InfoFlag11;
  InfoFlag12Value: byte absolute InfoFlag12;
  InfoFlag13Value: byte absolute InfoFlag13;
  DialFlag19Value: byte absolute DialFlag19;
  InfoFlag14Value: byte absolute InfoFlag14;
  UIFlag30Value: byte absolute UIFlag30;
  InfoFlag15Value: byte absolute InfoFlag15;
  InfoBuf13Value: byte absolute InfoBuf13;
  InfoFlag16Value: byte absolute InfoFlag16;
  InfoFlag17Value: byte absolute InfoFlag17;
  InfoFlag19Value: byte absolute InfoFlag19;
  InfoFlag20Value: byte absolute InfoFlag20;
  InfoFlag21Value: byte absolute InfoFlag21;
  InfoFlag22Value: byte absolute InfoFlag22;
  InfoBuf20Value: byte absolute InfoBuf20;
  InfoFlag23Value: byte absolute InfoFlag23;
  InfoFlag24Value: byte absolute InfoFlag24;
  InfoBuf24Value: byte absolute InfoBuf24;
  MainFlag11Value: byte absolute MainFlag11;
  SwapModeValue: byte absolute SwapMode;
  InfoFlag25Value: byte absolute InfoFlag25;
  InfoFlag26Value: byte absolute InfoFlag26;
  SetuFlag16Value: byte absolute SetuFlag16;
  SetuFlag17Value: byte absolute SetuFlag17;
  SetuFlag18Value: byte absolute SetuFlag18;
  InfoFlag27Value: byte absolute InfoFlag27;
  InfoFlag28Value: byte absolute InfoFlag28;
  DialFlag21Value: byte absolute DialFlag21;
  SetuFlag23Value: byte absolute SetuFlag23;
  SetuFlag24Value: byte absolute SetuFlag24;
  DialFlag23Value: byte absolute DialFlag23;
  InfoFlag31Value: byte absolute InfoFlag31;
  DialFlag24Value: byte absolute DialFlag24;
  InfoFlag32Value: byte absolute InfoFlag32;
  KeysFlag9Value: byte absolute KeysFlag9;
  InfoFlag33Value: byte absolute InfoFlag33;
  InfoFlag34Value: byte absolute InfoFlag34;
  InfoFlag35Value: byte absolute InfoFlag35;
  DialFlag25Value: byte absolute DialFlag25;
  InfoFlag36Value: byte absolute InfoFlag36;
  InfoFlag37Value: byte absolute InfoFlag37;
  InfoFlag38Value: byte absolute InfoFlag38;
  InfoFlag39Value: byte absolute InfoFlag39;
  InfoFlag40Value: byte absolute InfoFlag40;
  InfoFlag41Value: byte absolute InfoFlag41;
  InfoFlag42Value: byte absolute InfoFlag42;
  InfoFlag43Value: byte absolute InfoFlag43;
  InfoFlag45Value: byte absolute InfoFlag45;
  InfoFlag46Value: byte absolute InfoFlag46;
  InfoFlag47Value: byte absolute InfoFlag47;
  InfoFlag48Value: byte absolute InfoFlag48;
  MainFlag13Value: byte absolute MainFlag13;
  DialFlag26Value: byte absolute DialFlag26;
  MainFlag14Value: byte absolute MainFlag14;
  InfoFlag49Value: byte absolute InfoFlag49;
  InfoFlag50Value: byte absolute InfoFlag50;
  InfoFlag51Value: byte absolute InfoFlag51;
  InfoFlag52Value: byte absolute InfoFlag52;
  InfoFlag53Value: byte absolute InfoFlag53;
  UIFlag32Value: byte absolute UIFlag32;
  UIFlag33Value: byte absolute UIFlag33;
  UIFlag34Value: byte absolute UIFlag34;
  InfoFlag54Value: byte absolute InfoFlag54;
  InfoFlag55Value: byte absolute InfoFlag55;
  InfoFlag56Value: byte absolute InfoFlag56;
  InfoFlag57Value: byte absolute InfoFlag57;
  InfoFlag58Value: byte absolute InfoFlag58;
  InfoFlag59Value: byte absolute InfoFlag59;
  InfoFlag60Value: byte absolute InfoFlag60;
  DialFlag27Value: byte absolute DialFlag27;
  DialFlag28Value: byte absolute DialFlag28;
  InfoFlag61Value: byte absolute InfoFlag61;
  MainFlag15Value: byte absolute MainFlag15;
  InfoFlag62Value: byte absolute InfoFlag62;
  InfoFlag63Value: byte absolute InfoFlag63;
  InfoFlag64Value: byte absolute InfoFlag64;
  InfoFlag65Value: byte absolute InfoFlag65;
  InfoFlag66Value: byte absolute InfoFlag66;
  InfoFlag67Value: byte absolute InfoFlag67;
  DialFlag30Value: byte absolute DialFlag30;
  InfoFlag70Value: byte absolute InfoFlag70;
  ConfFlag43Value: byte absolute ConfFlag43;
  InfoBuf65Value: byte absolute InfoBuf65;
  ProtFlag10Value: byte absolute ProtFlag10;
  InfoFlag72Value: byte absolute InfoFlag72;
  InfoFlag73Value: byte absolute InfoFlag73;
  InfoFlag74Value: byte absolute InfoFlag74;
  InfoFlag75Value: byte absolute InfoFlag75;
  InfoFlag76Value: byte absolute InfoFlag76;
  InfoFlag77Value: byte absolute InfoFlag77;
  InfoFlag78Value: byte absolute InfoFlag78;
  ProtFlag20Value: byte absolute ProtFlag20;
  InfoFlag79Value: byte absolute InfoFlag79;
  InfoNum10Value: byte absolute InfoNum10;
  InfoNum11Value: byte absolute InfoNum11;
  InfoNum12Value: byte absolute InfoNum12;
  InfoNum13Value: byte absolute InfoNum13;
  InfoNum14Value: byte absolute InfoNum14;
  InfoNum15Value: byte absolute InfoNum15;
  InfoNum16Value: byte absolute InfoNum16;
  InfoFlag80Value: byte absolute InfoFlag80;
  InfoFlag81Value: byte absolute InfoFlag81;
  InfoFlag82Value: byte absolute InfoFlag82;
  InfoFlag83Value: byte absolute InfoFlag83;
  InfoFlag84Value: byte absolute InfoFlag84;
  InfoFlag85Value: byte absolute InfoFlag85;
  InfoFlag86Value: byte absolute InfoFlag86;
  InfoFlag87Value: byte absolute InfoFlag87;
  InfoBuf97Value: byte absolute InfoBuf97;
  InfoFlag88Value: byte absolute InfoFlag88;
  InfoFlag89Value: byte absolute InfoFlag89;
  InfoFlag90Value: byte absolute InfoFlag90;
  InfoFlag91Value: byte absolute InfoFlag91;
  InfoFlag92Value: byte absolute InfoFlag92;
  InfoBuf120Value: byte absolute InfoBuf120;
  InfoFlag93Value: byte absolute InfoFlag93;
  InfoFlag94Value: byte absolute InfoFlag94;
  InfoBuf130Value: byte absolute InfoBuf130;
  InfoFlag95Value: byte absolute InfoFlag95;
  ConfFlag45Value: byte absolute ConfFlag45;
  InfoBuf132Value: byte absolute InfoBuf132;
  InfoBuf134Value: byte absolute InfoBuf134;
  InfoBuf136Value: byte absolute InfoBuf136;
  InfoFlag96Value: byte absolute InfoFlag96;
  InfoBuf140Value: byte absolute InfoBuf140;
  InfoFlag97Value: byte absolute InfoFlag97;
  InfoFlag98Value: byte absolute InfoFlag98;
  InfoFlag99Value: byte absolute InfoFlag99;
  InfoFlag100Value: byte absolute InfoFlag100;
  InfoFlag101Value: byte absolute InfoFlag101;
  UserBuf28Value: byte absolute UserBuf28;
  UIFlag36Value: byte absolute UIFlag36;
  KeysFlag12Value: byte absolute KeysFlag12;
  InfoFlag102Value: byte absolute InfoFlag102;
  InfoBuf185Value: byte absolute InfoBuf185;
  InfoBuf186Value: byte absolute InfoBuf186;
  InfoBuf187Value: byte absolute InfoBuf187;
  InfoBuf190Value: byte absolute InfoBuf190;
  InfoBuf193Value: byte absolute InfoBuf193;
  InfoFlag103Value: byte absolute InfoFlag103;
  InfoFlag104Value: byte absolute InfoFlag104;
  InfoFlag105Value: byte absolute InfoFlag105;
  InfoFlag106Value: byte absolute InfoFlag106;
  ConfFlag46Value: byte absolute ConfFlag46;
  InfoFlag107Value: byte absolute InfoFlag107;
  InfoFlag108Value: byte absolute InfoFlag108;
  InfoFlag109Value: byte absolute InfoFlag109;
  InfoBuf200Value: byte absolute InfoBuf200;
  InfoBuf209Value: byte absolute InfoBuf209;
  InfoFlag110Value: byte absolute InfoFlag110;
  InfoFlag111Value: byte absolute InfoFlag111;
  InfoFlag114Value: byte absolute InfoFlag114;
  InfoFlag115Value: byte absolute InfoFlag115;
  InfoFlag116Value: byte absolute InfoFlag116;
  InfoFlag117Value: byte absolute InfoFlag117;
  InfoFlag118Value: byte absolute InfoFlag118;
  InfoFlag119Value: byte absolute InfoFlag119;
  InfoFlag120Value: byte absolute InfoFlag120;
  InfoFlag121Value: byte absolute InfoFlag121;
  InfoFlag122Value: byte absolute InfoFlag122;
  InfoFlag123Value: byte absolute InfoFlag123;
  InfoFlag124Value: byte absolute InfoFlag124;
  InfoFlag125Value: byte absolute InfoFlag125;
  InfoFlag126Value: byte absolute InfoFlag126;
  InfoFlag127Value: byte absolute InfoFlag127;
  FileFlag10Value: byte absolute FileFlag10;
  FileFlag11Value: byte absolute FileFlag11;
  InfoFlag128Value: byte absolute InfoFlag128;
  InfoFlag129Value: byte absolute InfoFlag129;
  InfoFlag130Value: byte absolute InfoFlag130;
  InfoFlag131Value: byte absolute InfoFlag131;
  InfoFlag132Value: byte absolute InfoFlag132;
  InfoFlag133Value: byte absolute InfoFlag133;
  InfoFlag134Value: byte absolute InfoFlag134;
  InfoFlag135Value: byte absolute InfoFlag135;
  InfoFlag136Value: byte absolute InfoFlag136;
  InfoFlag137Value: byte absolute InfoFlag137;
  InfoFlag138Value: byte absolute InfoFlag138;
  InfoFlag139Value: byte absolute InfoFlag139;
  InfoFlag140Value: byte absolute InfoFlag140;
  InfoFlag141Value: byte absolute InfoFlag141;
  InfoFlag142Value: byte absolute InfoFlag142;
  InfoFlag143Value: byte absolute InfoFlag143;
  InfoFlag144Value: byte absolute InfoFlag144;
  InfoFlag145Value: byte absolute InfoFlag145;
  InfoFlag146Value: byte absolute InfoFlag146;
  InfoFlag147Value: byte absolute InfoFlag147;
  InfoFlag148Value: byte absolute InfoFlag148;
  InfoFlag149Value: byte absolute InfoFlag149;
  InfoFlag150Value: byte absolute InfoFlag150;
  InfoFlag151Value: byte absolute InfoFlag151;
  InfoFlag152Value: byte absolute InfoFlag152;
  InfoFlag153Value: byte absolute InfoFlag153;
  InfoFlag154Value: byte absolute InfoFlag154;
  InfoFlag155Value: byte absolute InfoFlag155;
  InfoFlag156Value: byte absolute InfoFlag156;
  InfoFlag157Value: byte absolute InfoFlag157;
  ConfFlag47Value: byte absolute ConfFlag47;
  InfoFlag158Value: byte absolute InfoFlag158;
  InfoFlag159Value: byte absolute InfoFlag159;
  InfoFlag160Value: byte absolute InfoFlag160;
  InfoFlag161Value: byte absolute InfoFlag161;
  InfoFlag162Value: byte absolute InfoFlag162;
  InfoFlag163Value: byte absolute InfoFlag163;
  InfoFlag164Value: byte absolute InfoFlag164;
  InfoFlag165Value: byte absolute InfoFlag165;
  InfoFlag166Value: byte absolute InfoFlag166;
  InfoFlag167Value: byte absolute InfoFlag167;
  InfoFlag168Value: byte absolute InfoFlag168;
  UIFlag37Value: byte absolute UIFlag37;
  UIFlag38Value: byte absolute UIFlag38;
  UIFlag39Value: byte absolute UIFlag39;
  InfoBuf210Value: byte absolute InfoBuf210;
  ConfNum7Value: byte absolute ConfNum7;
  UILong4Value: byte absolute UILong4;
  ConfFlag48Value: byte absolute ConfFlag48;
  InfoFlag169Value: byte absolute InfoFlag169;
  FileFlag15Value: byte absolute FileFlag15;
  InfoBuf213Value: byte absolute InfoBuf213;
  InfoFlag170Value: byte absolute InfoFlag170;
  StarFlag22Value: byte absolute StarFlag22;
  InfoFlag171Value: byte absolute InfoFlag171;
  MainFlag18Value: byte absolute MainFlag18;
  ConfFlag5Ch: char absolute ConfFlag5;
  ConfFlag6Ch: char absolute ConfFlag6;
  InfoFlag2Ch: char absolute InfoFlag2;
  InfoFlag3Ch: char absolute InfoFlag3;
  InfoFlag4Ch: char absolute InfoFlag4;
  InfoBuf3Ch: char absolute InfoBuf3;
  AllCharsView: TSB absolute AllChars;
  InfoBuf7View: file absolute InfoBuf7;
  StarBuf5View: file absolute StarBuf5;
  DialBuf39View: file absolute DialBuf39;
  InfoBuf211View: file absolute InfoBuf211;
  InfoBuf7View2: TDataFile absolute InfoBuf7;
  UINum14View: shortint absolute UINum14;
  InfoNumIndex: integer absolute InfoNum;
  InfoNum2Index: integer absolute InfoNum2;
  LastKeyIndex: integer absolute LastKey;
  CpuPNumIndex: integer absolute CpuPNum;
  InfoNum3Index: integer absolute InfoNum3;
  InfoNum5Index: integer absolute InfoNum5;
  StarNum6Index: integer absolute StarNum6;
  SetuNum5Index: integer absolute SetuNum5;
  DialNum6Index: integer absolute DialNum6;
  InfoBuf9Index: integer absolute InfoBuf9;
  DialNum9Index: integer absolute DialNum9;
  InfoNum6Index: integer absolute InfoNum6;
  InfoFlag18Index: integer absolute InfoFlag18;
  InfoNum7Index: integer absolute InfoNum7;
  InfoBuf16Index: integer absolute InfoBuf16;
  InfoNum8Index: integer absolute InfoNum8;
  InfoBuf19Index: integer absolute InfoBuf19;
  InfoNum9Index: integer absolute InfoNum9;
  InfoBuf23Index: integer absolute InfoBuf23;
  SwapFlagsIndex: integer absolute SwapFlags;
  ConfNum5Index: integer absolute ConfNum5;
  SetuNum6Index: integer absolute SetuNum6;
  SetuNum7Index: integer absolute SetuNum7;
  SetuNum10Index: integer absolute SetuNum10;
  ModeNumIndex: integer absolute ModeNum;
  ModeNum2Index: integer absolute ModeNum2;
  ModeNum3Index: integer absolute ModeNum3;
  InfoNum17Index: integer absolute InfoNum17;
  InfoNum18Index: integer absolute InfoNum18;
  InfoNum19Index: integer absolute InfoNum19;
  InfoNum20Index: integer absolute InfoNum20;
  DialFlag32Index: integer absolute DialFlag32;
  InfoNum21Index: integer absolute InfoNum21;
  InfoNum22Index: integer absolute InfoNum22;
  InfoNum23Index: integer absolute InfoNum23;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UILong4Index: integer absolute UILong4;
  UINum17Index: integer absolute UINum17;
  StarNum7Index: integer absolute StarNum7;
  InfoNum24Index: integer absolute InfoNum24;
  InfoNum25Index: integer absolute InfoNum25;
  PhonNum9Index: integer absolute PhonNum9;
  InfoNum27Index: integer absolute InfoNum27;
  InfoNum28Index: integer absolute InfoNum28;
  InfoBuf214Index: integer absolute InfoBuf214;
  FidoNum11Index: integer absolute FidoNum11;
  DosStatus: integer absolute DosError;                           { DOS result code }
  Branch: longint absolute RandSeed;
  InfoBuf15Count: longint absolute InfoBuf15;
  InfoBuf18Count: longint absolute InfoBuf18;
  InfoBuf22Count: longint absolute InfoBuf22;
  UILong3Count: longint absolute UILong3;
  InfoLong5Count: longint absolute InfoLong5;
  HostNum2Count: longint absolute HostNum2;
  InfoFlag8Flag: boolean absolute InfoFlag8;
  InfoFlag44Flag: boolean absolute InfoFlag44;
  InfoFlag169Flag: boolean absolute InfoFlag169;
  ProtBuf8View: TStr10 absolute ProtBuf8;
  InfoBuf138View: TStr10 absolute InfoBuf138;
  InfoBuf52View: TStr12 absolute InfoBuf52;
  InfoBuf53View: TStr12 absolute InfoBuf53;
  InfoBuf54View: TStr12 absolute InfoBuf54;
  InfoBuf55View: TStr12 absolute InfoBuf55;
  InfoBuf56View: TStr12 absolute InfoBuf56;
  InfoBuf57View: TStr12 absolute InfoBuf57;
  InfoBuf58View: TStr12 absolute InfoBuf58;
  InfoBuf59View: TStr12 absolute InfoBuf59;
  InfoBuf60View: TStr12 absolute InfoBuf60;
  InfoBuf61View: TStr12 absolute InfoBuf61;
  InfoBuf63View: TStr12 absolute InfoBuf63;
  SetuBuf25View: TStr12 absolute SetuBuf25;
  InfoBuf194View: TStr12 absolute InfoBuf194;
  UserBuf30View: TStr12 absolute UserBuf30;
  UserBuf31View: TStr12 absolute UserBuf31;
  UserBuf39View: TStr12 absolute UserBuf39;
  InfoBuf198View: TStr12 absolute InfoBuf198;
  InfoBuf199View: TStr12 absolute InfoBuf199;
  DialBuf36View: TStr12 absolute DialBuf36;
  DialBuf37View: TStr12 absolute DialBuf37;
  ModeBuf27View: TStr15 absolute ModeBuf27;
  ModeBuf28View: TStr15 absolute ModeBuf28;
  InfoBuf195View: TStr16 absolute InfoBuf195;
  DialFlag22View: TStr1 absolute DialFlag22;
  InfoFlag29View: TStr1 absolute InfoFlag29;
  UIFlag31View: TStr1 absolute UIFlag31;
  InfoFlag30View: TStr1 absolute InfoFlag30;
  BlankFieldText: string absolute BlankField;
  InfoBuf10View: TStr20 absolute InfoBuf10;
  InfoBuf11View: TStr20 absolute InfoBuf11;
  InfoBuf12View: TStr20 absolute InfoBuf12;
  InfoBuf14View: TStr20 absolute InfoBuf14;
  InfoBuf17View: TStr20 absolute InfoBuf17;
  InfoBuf21View: TStr20 absolute InfoBuf21;
  InfoBuf48View: TStr20 absolute InfoBuf48;
  InfoBuf49View: TStr20 absolute InfoBuf49;
  InfoBuf50View: TStr20 absolute InfoBuf50;
  InfoBuf51View: TStr20 absolute InfoBuf51;
  ModeBuf23View: TStr20 absolute ModeBuf23;
  ModeBuf24View: TStr20 absolute ModeBuf24;
  ModeBuf26View: TStr20 absolute ModeBuf26;
  InfoBuf65View: TStr20 absolute InfoBuf65;
  InfoBuf66View: TStr20 absolute InfoBuf66;
  InfoBuf71View: TStr20 absolute InfoBuf71;
  InfoBuf72View: TStr20 absolute InfoBuf72;
  InfoBuf77View: TStr20 absolute InfoBuf77;
  InfoBuf78View: TStr20 absolute InfoBuf78;
  InfoBuf83View: TStr20 absolute InfoBuf83;
  InfoBuf84View: TStr20 absolute InfoBuf84;
  InfoBuf89View: TStr20 absolute InfoBuf89;
  InfoBuf94View: TStr20 absolute InfoBuf94;
  InfoBuf99View: TStr20 absolute InfoBuf99;
  InfoBuf100View: TStr20 absolute InfoBuf100;
  InfoBuf105View: TStr20 absolute InfoBuf105;
  InfoBuf110View: TStr20 absolute InfoBuf110;
  InfoBuf111View: TStr20 absolute InfoBuf111;
  InfoBuf116View: TStr20 absolute InfoBuf116;
  InfoBuf117View: TStr20 absolute InfoBuf117;
  InfoBuf122View: TStr20 absolute InfoBuf122;
  InfoBuf123View: TStr20 absolute InfoBuf123;
  InfoBuf128View: TStr20 absolute InfoBuf128;
  InfoBuf129View: TStr20 absolute InfoBuf129;
  InfoBuf201View: TStr20 absolute InfoBuf201;
  InfoBuf203View: TStr20 absolute InfoBuf203;
  InfoBuf205View: TStr20 absolute InfoBuf205;
  InfoBuf207View: TStr20 absolute InfoBuf207;
  UserBuf14View: TStr24 absolute UserBuf14;
  InfoBuf186View: TStr24 absolute InfoBuf186;
  InfoBuf189View: TStr24 absolute InfoBuf189;
  InfoBuf192View: TStr24 absolute InfoBuf192;
  FidoBuf6View: TStr25 absolute FidoBuf6;
  ModeBuf15View: TStr30 absolute ModeBuf15;
  InfoBuf47View: TStr30 absolute InfoBuf47;
  ModeBuf16View: TStr30 absolute ModeBuf16;
  ModeBuf22View: TStr30 absolute ModeBuf22;
  ModeBuf25View: TStr30 absolute ModeBuf25;
  UserBuf16View: TStr30 absolute UserBuf16;
  FidoNum6View: TStr30 absolute FidoNum6;
  InfoBuf185View: TStr30 absolute InfoBuf185;
  InfoBuf188View: TStr30 absolute InfoBuf188;
  InfoBuf191View: TStr30 absolute InfoBuf191;
  DialBuf38View: TStr30 absolute DialBuf38;
  InfoLong4View: TStr3 absolute InfoLong4;
  InfoBuf5View: TStr40 absolute InfoBuf5;
  InfoBuf6View: TStr40 absolute InfoBuf6;
  InfoBuf67View: TStr40 absolute InfoBuf67;
  InfoBuf73View: TStr40 absolute InfoBuf73;
  InfoBuf79View: TStr40 absolute InfoBuf79;
  InfoBuf85View: TStr40 absolute InfoBuf85;
  InfoBuf90View: TStr40 absolute InfoBuf90;
  InfoBuf95View: TStr40 absolute InfoBuf95;
  InfoBuf101View: TStr40 absolute InfoBuf101;
  InfoBuf106View: TStr40 absolute InfoBuf106;
  InfoBuf112View: TStr40 absolute InfoBuf112;
  InfoBuf118View: TStr40 absolute InfoBuf118;
  InfoBuf124View: TStr40 absolute InfoBuf124;
  InfoBuf147View: TStr40 absolute InfoBuf147;
  InfoBuf148View: TStr40 absolute InfoBuf148;
  InfoBuf149View: TStr40 absolute InfoBuf149;
  InfoBuf150View: TStr40 absolute InfoBuf150;
  InfoBuf151View: TStr40 absolute InfoBuf151;
  InfoBuf152View: TStr40 absolute InfoBuf152;
  InfoBuf153View: TStr40 absolute InfoBuf153;
  InfoBuf154View: TStr40 absolute InfoBuf154;
  InfoBuf155View: TStr40 absolute InfoBuf155;
  InfoBuf156View: TStr40 absolute InfoBuf156;
  InfoBuf157View: TStr40 absolute InfoBuf157;
  InfoBuf158View: TStr40 absolute InfoBuf158;
  InfoBuf159View: TStr40 absolute InfoBuf159;
  InfoBuf160View: TStr40 absolute InfoBuf160;
  InfoBuf161View: TStr40 absolute InfoBuf161;
  InfoBuf162View: TStr40 absolute InfoBuf162;
  InfoBuf163View: TStr40 absolute InfoBuf163;
  InfoBuf164View: TStr40 absolute InfoBuf164;
  InfoBuf165View: TStr40 absolute InfoBuf165;
  InfoBuf166View: TStr40 absolute InfoBuf166;
  InfoBuf167View: TStr40 absolute InfoBuf167;
  InfoBuf168View: TStr40 absolute InfoBuf168;
  InfoBuf169View: TStr40 absolute InfoBuf169;
  InfoBuf170View: TStr40 absolute InfoBuf170;
  InfoBuf171View: TStr40 absolute InfoBuf171;
  InfoBuf172View: TStr40 absolute InfoBuf172;
  InfoBuf173View: TStr40 absolute InfoBuf173;
  InfoBuf174View: TStr40 absolute InfoBuf174;
  InfoBuf175View: TStr40 absolute InfoBuf175;
  InfoBuf176View: TStr40 absolute InfoBuf176;
  InfoBuf177View: TStr40 absolute InfoBuf177;
  InfoBuf178View: TStr40 absolute InfoBuf178;
  InfoBuf179View: TStr40 absolute InfoBuf179;
  InfoBuf180View: TStr40 absolute InfoBuf180;
  InfoBuf181View: TStr40 absolute InfoBuf181;
  InfoBuf182View: TStr40 absolute InfoBuf182;
  InfoBuf183View: TStr40 absolute InfoBuf183;
  InfoBuf184View: TStr40 absolute InfoBuf184;
  FidoBuf8View: TStr40 absolute FidoBuf8;
  CpuPBuf2Text: string absolute CpuPBuf2;
  InfoBuf142View: TStr44 absolute InfoBuf142;
  InfoBuf144View: TStr44 absolute InfoBuf144;
  InfoBuf146View: TStr44 absolute InfoBuf146;
  UserBuf36View: TStr45 absolute UserBuf36;
  UserBuf37View: TStr45 absolute UserBuf37;
  InfoBuf196View: TStr45 absolute InfoBuf196;
  InfoBuf197View: TStr45 absolute InfoBuf197;
  SetuBuf14View: TStr46 absolute SetuBuf14;
  InfoBuf62View: TStr46 absolute InfoBuf62;
  SetuFlag29View: TStr46 absolute SetuFlag29;
  SetuBuf17View: TStr46 absolute SetuBuf17;
  InfoBuf64View: TStr46 absolute InfoBuf64;
  DialBuf34View: TStr46 absolute DialBuf34;
  DialBuf35View: TStr46 absolute DialBuf35;
  SetuBuf18View: TStr46 absolute SetuBuf18;
  SetuBuf19View: TStr46 absolute SetuBuf19;
  SetuBuf21View: TStr46 absolute SetuBuf21;
  InfoFlag71View: TStr46 absolute InfoFlag71;
  SetuBuf22View: TStr46 absolute SetuBuf22;
  HelpFlag4View: TStr46 absolute HelpFlag4;
  UserBuf12View: TStr46 absolute UserBuf12;
  UserBuf13View: TStr46 absolute UserBuf13;
  UserBuf17View: TStr46 absolute UserBuf17;
  UserBuf42View: TStr46 absolute UserBuf42;
  UserBuf43View: TStr46 absolute UserBuf43;
  UserBuf44View: TStr46 absolute UserBuf44;
  InfoBuf25View: TStr4 absolute InfoBuf25;
  InfoBuf27View: TStr4 absolute InfoBuf27;
  InfoBuf29View: TStr4 absolute InfoBuf29;
  InfoBuf31View: TStr4 absolute InfoBuf31;
  InfoBuf33View: TStr4 absolute InfoBuf33;
  InfoBuf35View: TStr4 absolute InfoBuf35;
  InfoBuf37View: TStr4 absolute InfoBuf37;
  InfoBuf39View: TStr4 absolute InfoBuf39;
  InfoBuf41View: TStr4 absolute InfoBuf41;
  InfoBuf43View: TStr4 absolute InfoBuf43;
  InfoBuf200View: TStr4 absolute InfoBuf200;
  InfoBuf202View: TStr4 absolute InfoBuf202;
  InfoBuf204View: TStr4 absolute InfoBuf204;
  InfoBuf206View: TStr4 absolute InfoBuf206;
  InfoBuf208View: TStr4 absolute InfoBuf208;
  ImpoFlagView: TStr50 absolute ImpoFlag;
  InfoBuf45View: TStr50 absolute InfoBuf45;
  InfoBuf46View: TStr50 absolute InfoBuf46;
  InfoBuf68View: TStr50 absolute InfoBuf68;
  InfoBuf74View: TStr50 absolute InfoBuf74;
  InfoBuf80View: TStr50 absolute InfoBuf80;
  InfoBuf86View: TStr50 absolute InfoBuf86;
  InfoBuf91View: TStr50 absolute InfoBuf91;
  InfoBuf96View: TStr50 absolute InfoBuf96;
  InfoBuf102View: TStr50 absolute InfoBuf102;
  InfoBuf107View: TStr50 absolute InfoBuf107;
  InfoBuf113View: TStr50 absolute InfoBuf113;
  InfoBuf119View: TStr50 absolute InfoBuf119;
  InfoBuf125View: TStr50 absolute InfoBuf125;
  UserBuf19View: TStr50 absolute UserBuf19;
  InfoBuf8View: TStr5 absolute InfoBuf8;
  UserBuf11View: TStr57 absolute UserBuf11;
  UserBuf32View: TStr5 absolute UserBuf32;
  InfoBuf26View: TStr60 absolute InfoBuf26;
  InfoBuf28View: TStr60 absolute InfoBuf28;
  InfoBuf30View: TStr60 absolute InfoBuf30;
  InfoBuf32View: TStr60 absolute InfoBuf32;
  InfoBuf34View: TStr60 absolute InfoBuf34;
  InfoBuf36View: TStr60 absolute InfoBuf36;
  InfoBuf38View: TStr60 absolute InfoBuf38;
  InfoBuf40View: TStr60 absolute InfoBuf40;
  InfoBuf42View: TStr60 absolute InfoBuf42;
  InfoBuf44View: TStr60 absolute InfoBuf44;
  InfoBuf69View: TStr60 absolute InfoBuf69;
  InfoBuf70View: TStr60 absolute InfoBuf70;
  InfoBuf75View: TStr60 absolute InfoBuf75;
  InfoBuf76View: TStr60 absolute InfoBuf76;
  InfoBuf81View: TStr60 absolute InfoBuf81;
  InfoBuf82View: TStr60 absolute InfoBuf82;
  InfoBuf87View: TStr60 absolute InfoBuf87;
  InfoBuf88View: TStr60 absolute InfoBuf88;
  InfoBuf92View: TStr60 absolute InfoBuf92;
  InfoBuf93View: TStr60 absolute InfoBuf93;
  InfoBuf98View: TStr60 absolute InfoBuf98;
  InfoBuf103View: TStr60 absolute InfoBuf103;
  InfoBuf104View: TStr60 absolute InfoBuf104;
  InfoBuf108View: TStr60 absolute InfoBuf108;
  InfoBuf109View: TStr60 absolute InfoBuf109;
  InfoBuf114View: TStr60 absolute InfoBuf114;
  InfoBuf115View: TStr60 absolute InfoBuf115;
  InfoBuf121View: TStr60 absolute InfoBuf121;
  InfoBuf126View: TStr60 absolute InfoBuf126;
  InfoBuf127View: TStr60 absolute InfoBuf127;
  ExtPBufView: TStr60 absolute ExtPBuf;
  FileBuf11View: TStr60 absolute FileBuf11;
  UIBuf9View: TStr60 absolute UIBuf9;
  FileFlag12View: TStr60 absolute FileFlag12;
  FileFlag14View: TStr60 absolute FileFlag14;
  InfoBuf64Text: string absolute InfoBuf64;
  DialBuf34Text: string absolute DialBuf34;
  InfoFlag71Text: string absolute InfoFlag71;
  InfoBuf213View: TStr79 absolute InfoBuf213;
  InfoFlag170View: TStr79 absolute InfoFlag170;
  HostBuf5View: TStr79 absolute HostBuf5;
  HostBuf6View: TStr79 absolute HostBuf6;
  FidoBuf9View: TStr79 absolute FidoBuf9;
  SetuBuf28View: TStr8 absolute SetuBuf28;
  InfoBuf133View: TStr8 absolute InfoBuf133;
  InfoBuf135View: TStr8 absolute InfoBuf135;
  InfoBuf137View: TStr8 absolute InfoBuf137;
  InfoBuf139View: TStr8 absolute InfoBuf139;
  InfoBuf141View: TStr8 absolute InfoBuf141;
  InfoBuf143View: TStr8 absolute InfoBuf143;
  InfoBuf145View: TStr8 absolute InfoBuf145;
  InfoBuf184Text: string absolute InfoBuf184;
  InfoBuf185Text: string absolute InfoBuf185;
  InfoBuf194Text: string absolute InfoBuf194;
  FileFlag15Text: string absolute FileFlag15;
  InfoBuf213Text: string absolute InfoBuf213;
  InfoFlag170Text: string absolute InfoFlag170;
  HostBuf5Text: string absolute HostBuf5;
  ProgBuf2Text: string absolute ProgBuf2;
  OverBufText: string absolute OverBuf;
  DialBuf39File: text absolute DialBuf39;
  InfoBuf211File: text absolute InfoBuf211;
  InfoNum3Word: word absolute InfoNum3;
  InfoNum5Word: word absolute InfoNum5;
  SetuNum10Word: word absolute SetuNum10;
  ConfNum7Word: word absolute ConfNum7;
  ConfNum8Word: word absolute ConfNum8;
  InfoNum24Word: word absolute InfoNum24;
  InfoNum25Word: word absolute InfoNum25;
  PhonNum9Word: word absolute PhonNum9;
  InfoNum26Word: word absolute InfoNum26;
  ConfBuf11View: TByteArray43 absolute ConfBuf11;
  InfoNum27View: TByteArray6 absolute InfoNum27;
  InfoNum17View: TByteArray8 absolute InfoNum17;
  FidoNum8View: TByteArray8 absolute FidoNum8;
{$F+}
{ Allow for the current screen height. }
procedure ScanInfoText;
begin
  ConfNum7Index := 2;
  ConfNum8Index := 2;
  if (InfoFlag171Value<>0) then
  begin
    while (ConfNum7Word<41) do
    begin
      ProcessWindows2((CentreColValue - ConfNum7Index), ((word((ScreenRowsValue - 1)) div 2) - word(ConfNum8Index)), (
  CentreColValue + ConfNum7Index), (((word((ScreenRowsValue - 1)) div 2) +
   word(ConfNum8Index)) + 1), random(16), 219);
      inc(ConfNum7Index, 2);
      inc(ConfNum8Index);
      if ((word((ScreenRowsValue - 1)) div 2)<ConfNum8Word) then
        ConfNum8Word := (word((ScreenRowsValue - 1)) div 2);
      WaitMillis(1);
    end;
  end;
end;
{ Allow for the width of the current screen. }
procedure DrawInfoText;
begin
  RunWindows4;
  ScanInfoText;
  MainFlag18Value := 14;
  PositionWindows2;
  Branch := 100;
  for ConfNum7Word := 1 to ((ScreenRowsValue - 1) * 8) do
  begin
    ConfNum8Index := RunStrUtil(3);
    if (ConfNum8Word<2) then
      MainFlag18Value := 7
    else
      MainFlag18Value := 15;
    WriteAt((RunStrUtil(ScreenColsValue) + 1), (RunStrUtil(ScreenRowsValue) + 1), StatusDotsBuffer[RunStrUtil(3)]);
  end;
  DrawLogo((ScreenRowsValue - 7));
  if (DialFlag12Value=0) then
    ColourRect(1, 1, ScreenColsValue, ScreenRowsValue, 7);
  DrawWindows((CentreColValue - 20), 4, (CentreColValue + 19), 10, HelpFlag2Value, 3, 1);
  MainFlag18Value := HelpFlag3Value;
  WriteAt((CentreColValue - 10), 6, GetStrUtil14('›=.1É˚'#28'æ¿ªc'#27';'#6'ª˚˙jãˆ', 4017, (-1161948830)));
  WriteAt((CentreColValue - 15), 8, GetStrUtil14('€ˆƒÓe'#11'!H∞q>ﬁ±õ^Ñ='#0'@ Gyˆ'#6'G $ùÿµ', 42705, (-1161922881)));
  WaitTicks(100);
  MainFlag18Value := 7;
  PositionWindows2;
end;
{ Allow for the width of the current screen. }
procedure DrawInfoTextTerminal;
begin
  if (InfoFlag10Value=1) then
    ConfFlag48Value := 113
  else
    ConfFlag48Value := 112;
  MainFlag18Value := 7;
  PositionWindows2;
  ProcessWindows2(1, 5, ScreenColsValue, (ScreenRowsValue - 2), 7, SetuFlag24Value);
  if (DialFlag15Value=7) then
  begin
    ConfNum7Index := (ScreenColsValue - 48);
    DrawWindows(ConfNum7Value, 6, (ScreenColsValue - 1), 11, ConfFlag33Value, 3, 1);
    WriteColourAt((ConfNum7Index + 30), 6, ConfFlag34Value, ConfFlag6Ch+' Registered to '+ConfFlag5Ch);
    PutCellAttr((ConfNum7Index + 30), 6, ConfFlag33Value);
    PutCellAttr((ConfNum7Index + 46), 6, ConfFlag33Value);
    if (InfoFlag66Value<>0) then
      MainFlag18Value := ConfFlag35Value
    else
      MainFlag18Value := 8;
    WriteAt((ConfNum7Index + 1), 7, ' '+PadRight(CentreText(TrimRight(copy(RegistrationLine(1, 0), 1, 44)), 22), 45));
    WriteAt((ConfNum7Index + 1), 8, ' '+PadRight(CentreText(TrimRight(copy(RegistrationLine(2, 0), 1, 44)), 22), 45));
    WriteAt((ConfNum7Index + 1), 9, ' '+PadRight(CentreText(TrimRight(copy(RegistrationLine(3, 0), 1, 44)), 22), 45));
    WriteAt((ConfNum7Index + 1), 10, ' '+PadRight(CentreText(TrimRight(copy(RegistrationLine(4, 0), 1, 44)), 22), 45));
  end;
  MainFlag18Value := 7;
  if (InfoFlag6Value=0) then
  begin
    InfoBuf213View := '€€€∞   €€∞ €€∞';
    InfoFlag170View := ' €€∞   €€∞ €€∞';
    HostBuf5View := ' €€∞   €€€€€€∞';
    HostBuf6View := ' €€∞       €€∞';
    FidoBuf9View := ' €€∞ €∞    €€∞';
    HostNum2Count := 0;
    for ConfNum7Word := 1 to InfoFlag170Value do
      HostNum2Count := (InfoFlag170Buffer[ConfNum7Index] + HostNum2Count);
    if (HostNum2Count<>2002) then
      LoginMacReadDate;
    if (DialFlag15Value=7) then
      UILong4Index := (ScreenColsValue - 26)
    else
      UILong4Index := (ScreenColsValue - 16);
    for ConfNum7Index := 1 to 5 do
      WriteAt(UILong4Value, ((ScreenRowsValue - 8) + ConfNum7Index), ReplaceChars(PString(
  @InfoBuf212Buffer[ConfNum7Index].f)^, [32], SetuFlag24Value));
    if (DialFlag15Value=7) then
    begin
      InfoBuf213View := '€€€€€€∞';
      InfoFlag170View := '€€∞ €€∞';
      HostBuf5View := '€€€€€€∞';
      HostBuf6View := '€€∞';
      FidoBuf9View := '€€∞';
      for ConfNum7Index := 1 to 5 do
        WriteAt((ScreenColsValue - 8), ((ScreenRowsValue - 8) + ConfNum7Index), ReplaceChars(PString(
  @InfoBuf212Buffer[ConfNum7Index].f)^, [32], SetuFlag24Value));
    end;
  end;
  MainFlag18Value := InfoFlag10Value;
  ProcessWindows3(1, (ScreenRowsValue - 1), 196, ScreenColsValue);
  if (InfoFlag10Value<6) then
  begin
    WindowsCopyText(1, (ScreenRowsValue - 1), '^'+LongStr((InfoFlag10Value + 10))+'ƒ^'+LongStr((InfoFlag10Value + 2))+
  'ƒ^'+LongStr((InfoFlag10Value + 8))+
  'ƒ');
    WindowsCopyText((ScreenColsValue - 2), (ScreenRowsValue - 1), '^'+LongStr((InfoFlag10Value + 8))+'ƒ^'+LongStr((
  InfoFlag10Value + 2))+'ƒ^'+LongStr((InfoFlag10Value +
   10))+'ƒ');
  end;
  DrawWindows(1, 1, ScreenColsValue, 4, ConfFlag48Value, 6, 1);
  MainFlag18Value := ConfFlag48Value;
  if (DialFlag15Value=7) then
    FileFlag15Text := GetStrUtil14('s4∞¨∂>Ê[ƒ'#9'V'#16, 43985, (-1161939719))+' '
  else
  begin
    if (InfoFlag6Value<>0) then
      FileFlag15Text := GetStrUtil14('í'#11'>'#11, 95323, (-1161945068))+' '
    else
      FileFlag15Value := 0;
  end;
  FileFlag15Text := 'TERMINATE '+FileFlag15Text+'˙ The final terminal program ˙ version '+BlankFieldText;
  WriteAt(((CentreColValue - (word(FileFlag15Value) div 2)) + 1), 2, FileFlag15Text);
  WriteAt((CentreColValue - 29), 3, 'Copyright (C) 1992-1994 by Bo Bendtsen.  All rights reserved');
end;
{ Dispatch info text. }
procedure DispatchInfoText(Arg: byte);
begin
  MainFlag8Value := 3;
  case Arg of
    1:
    begin
      HelpFlag2Value := 25;
      HelpFlag3Value := 30;
      MainFlag9Value := 23;
      InfoFlag9Value := 31;
      ConfFlag33Value := 11;
      InfoFlag10Value := 1;
      ConfFlag34Value := 30;
      ConfFlag35Value := 7;
      ConfFlag36Value := 3;
      ConfFlag37Value := 14;
      ConfFlag38Value := 11;
      ConfFlag39Value := 113;
      InfoFlag11Value := 23;
      InfoFlag12Value := 7;
      InfoFlag13Value := 79;
      DialFlag19Value := 48;
      InfoFlag14Value := 59;
      UIFlag30Value := 113;
      InfoFlag15Value := 112;
    end;
    2:
    begin
      HelpFlag2Value := 48;
      HelpFlag3Value := 59;
      MainFlag9Value := 48;
      InfoFlag9Value := 62;
      ConfFlag33Value := 10;
      InfoFlag10Value := 4;
      ConfFlag34Value := 30;
      ConfFlag35Value := 7;
      ConfFlag36Value := 3;
      ConfFlag37Value := 14;
      ConfFlag38Value := 11;
      ConfFlag39Value := 112;
      InfoFlag11Value := 3;
      InfoFlag12Value := 48;
      InfoFlag13Value := 32;
      DialFlag19Value := 48;
      InfoFlag14Value := 59;
      UIFlag30Value := 112;
      InfoFlag15Value := 48;
    end;
    3:
    begin
      MainFlag8Value := 48;
      HelpFlag2Value := 59;
      HelpFlag3Value := 62;
      MainFlag9Value := 112;
      InfoFlag9Value := 127;
      ConfFlag33Value := 48;
      InfoFlag10Value := 59;
      ConfFlag34Value := 62;
      ConfFlag35Value := 63;
      ConfFlag36Value := 59;
      ConfFlag37Value := 62;
      ConfFlag38Value := 14;
      ConfFlag39Value := 112;
      InfoFlag11Value := 27;
      InfoFlag12Value := 7;
      InfoFlag13Value := 112;
      DialFlag19Value := 27;
      InfoFlag14Value := 30;
      UIFlag30Value := 14;
      InfoFlag15Value := 2;
    end;
    4:
    begin
      HelpFlag2Value := 25;
      HelpFlag3Value := 30;
      MainFlag9Value := 23;
      InfoFlag9Value := 31;
      ConfFlag33Value := 30;
      InfoFlag10Value := 27;
      ConfFlag34Value := 30;
      ConfFlag35Value := 31;
      ConfFlag36Value := 31;
      ConfFlag37Value := 30;
      ConfFlag38Value := 31;
      ConfFlag39Value := 113;
      InfoFlag11Value := 7;
      InfoFlag12Value := 112;
      InfoFlag13Value := 48;
      DialFlag19Value := 48;
      InfoFlag14Value := 62;
      UIFlag30Value := 79;
      InfoFlag15Value := 23;
    end;
    5:
    begin
      HelpFlag2Value := 25;
      HelpFlag3Value := 30;
      MainFlag9Value := 78;
      InfoFlag9Value := 79;
      ConfFlag33Value := 31;
      InfoFlag10Value := 27;
      ConfFlag34Value := 31;
      ConfFlag35Value := 30;
      ConfFlag36Value := 31;
      ConfFlag37Value := 31;
      ConfFlag38Value := 31;
      ConfFlag39Value := 79;
      InfoFlag11Value := 31;
      InfoFlag12Value := 30;
      InfoFlag13Value := 79;
      DialFlag19Value := 30;
      InfoFlag14Value := 31;
      UIFlag30Value := 79;
      InfoFlag15Value := 23;
    end;
    6:
    begin
      MainFlag8Value := 23;
      HelpFlag2Value := 112;
      HelpFlag3Value := 127;
      MainFlag9Value := 48;
      InfoFlag9Value := 79;
      ConfFlag33Value := 112;
      InfoFlag10Value := 123;
      ConfFlag34Value := 15;
      ConfFlag35Value := 112;
      ConfFlag36Value := 127;
      ConfFlag37Value := 116;
      ConfFlag38Value := 15;
      ConfFlag39Value := 15;
      InfoFlag11Value := 23;
      InfoFlag12Value := 30;
      InfoFlag13Value := 15;
      DialFlag19Value := 112;
      InfoFlag14Value := 113;
      UIFlag30Value := 79;
      InfoFlag15Value := 23;
    end;
    7:
    begin
      MainFlag8Value := 7;
      HelpFlag2Value := 7;
      HelpFlag3Value := 15;
      MainFlag9Value := 112;
      InfoFlag9Value := 15;
      ConfFlag33Value := 15;
      InfoFlag10Value := 7;
      ConfFlag34Value := 112;
      ConfFlag35Value := 7;
      ConfFlag36Value := 15;
      ConfFlag37Value := 112;
      ConfFlag38Value := 112;
      ConfFlag39Value := 112;
      InfoFlag11Value := 7;
      InfoFlag12Value := 15;
      InfoFlag13Value := 112;
      DialFlag19Value := 112;
      InfoFlag14Value := 15;
      UIFlag30Value := 15;
      InfoFlag15Value := 112;
    end;
    8:
    begin
      MainFlag8Value := 7;
      HelpFlag2Value := 112;
      HelpFlag3Value := 127;
      MainFlag9Value := 112;
      InfoFlag9Value := 127;
      ConfFlag33Value := 112;
      InfoFlag10Value := 112;
      ConfFlag34Value := 15;
      ConfFlag35Value := 112;
      ConfFlag36Value := 127;
      ConfFlag37Value := 127;
      ConfFlag38Value := 112;
      ConfFlag39Value := 15;
      InfoFlag11Value := 7;
      InfoFlag12Value := 15;
      InfoFlag13Value := 112;
      DialFlag19Value := 112;
      InfoFlag14Value := 127;
      UIFlag30Value := 15;
      InfoFlag15Value := 112;
    end;
    9:
    begin
      HelpFlag2Value := 93;
      HelpFlag3Value := 94;
      MainFlag9Value := 76;
      InfoFlag9Value := 78;
      ConfFlag33Value := 42;
      InfoFlag10Value := 8;
      ConfFlag34Value := 47;
      ConfFlag35Value := 32;
      ConfFlag36Value := 42;
      ConfFlag37Value := 46;
      ConfFlag38Value := 11;
      ConfFlag39Value := 79;
      InfoFlag11Value := 112;
      InfoFlag12Value := 7;
      InfoFlag13Value := 48;
      DialFlag19Value := 19;
      InfoFlag14Value := 27;
      UIFlag30Value := 46;
      InfoFlag15Value := 71;
    end;
  end;
end;
{ Set info text. }
procedure SetInfoText;
begin
  KeysFlag9Value := 1;
  InfoFlag33Value := 1;
  InfoFlag34Value := 1;
  InfoFlag35Value := 1;
  DialFlag25Value := 0;
  InfoFlag36Value := 1;
  InfoFlag37Value := 1;
  InfoFlag38Value := 0;
  InfoFlag39Value := 0;
  InfoFlag40Value := 0;
  InfoFlag41Value := 1;
  InfoFlag42Value := 0;
  InfoFlag43Value := 0;
  InfoFlag44Flag := (CpuPNumIndex>=6);
  InfoFlag45Value := 1;
  InfoFlag46Value := 0;
  InfoFlag47Value := 1;
  InfoFlag48Value := 1;
  MainFlag13Value := 1;
  DialFlag26Value := 0;
  MainFlag14Value := 1;
  InfoFlag49Value := 1;
  InfoFlag50Value := 1;
  InfoFlag51Value := 0;
  InfoFlag52Value := 0;
  InfoFlag53Value := 1;
  UIFlag32Value := 1;
  UIFlag33Value := 1;
  UIFlag34Value := 1;
  InfoFlag54Value := 0;
  InfoFlag55Value := 1;
  InfoFlag56Value := 0;
  InfoFlag57Value := 0;
  InfoFlag58Value := 1;
  InfoFlag59Value := 0;
  InfoFlag60Value := 0;
  DialFlag27Value := 0;
  DialFlag28Value := 1;
  InfoFlag61Value := 1;
  MainFlag15Value := 1;
  InfoFlag62Value := 1;
  InfoFlag63Value := 1;
  InfoFlag64Value := 1;
  InfoFlag65Value := 0;
  InfoFlag66Value := 1;
  InfoFlag67Value := 1;
  InfoBuf210Value := 1;
end;
{ Format info text modem. }
procedure FormatInfoTextModem;
begin
  InfoBuf13Value := 1;
  for ConfNum7Index := 1 to 10 do
  begin
    with PortFlag4Buffer[ConfNum7Index].f do
    begin
      ItemValue16 := 1;
      ItemValue17 := 1;
      ItemCount := 19200;
      ItemValue18 := 1;
      ItemValue19 := 8;
      ItemValue21 := 1;
      ItemValue20 := 78;
      ItemCount2 := 268437504;
      ItemValue22 := 1;
      ItemValue23 := 14;
      ItemValue24 := 2;
      ItemValue25 := 128;
      ItemValue26 := 1;
      ItemField := 'TERMINAT';
      ItemValue28 := 1;
      ItemValue27 := 1;
    end;
  end;
  for ConfNum7Index := 1 to 4 do
  begin
    StarFlag15Buffer2[ConfNum7Index].f := 'Async Modem COM'+LongStr(ConfNum7Word);
    ConfFlag32Buffer[ConfNum7Index].f := ConfNum7Value;
  end;
  InfoFlag19Value := 2;
  InfoFlag20Value := 1;
  InfoBuf14View := 'Interrupt 14h';
  InfoNum7Index := 2048;
  InfoBuf16Index := 2048;
  InfoBuf15Count := 9600;
  InfoFlag21Value := 3;
  InfoFlag22Value := 1;
  InfoBuf17View := 'ISDN';
  InfoBuf18Count := 64000;
  InfoNum8Index := 4096;
  InfoBuf19Index := 2048;
  InfoBuf20Value := 0;
  InfoFlag23Value := 3;
  InfoFlag24Value := 1;
  InfoBuf21View := 'Fossil';
  InfoBuf22Count := 38400;
  InfoNum9Index := 4096;
  InfoBuf23Index := 2048;
  InfoBuf24Value := 0;
end;
{ Window for Configuration not found. }
procedure InfoTextFindFileName(Arg: byte);
var Val: byte;
  Temp: shortint absolute Val;
begin
  fillchar(StarLong5Value, 15702, 0);
  InfoLong4View := 'BBC';
  InfoBuf8View := BlankFieldText;
  getdate(InfoNum24Word, PhonNum9Word, InfoNum25Word, InfoNum26Word);
  InfoNum27Index := InfoNum24Index;
  InfoNum28Index := PhonNum9Index;
  InfoBuf214Index := InfoNum25Index;
  InfoNum5Word := DateToDays(InfoNum27View);
  StarNum7Index := InfoNum5Index;
  StarNum6Index := StarNum7Index;
  DispatchInfoText(7);
  SetuNum10Index := InfoNum3Index;
  InfoFlag7Value := 0;
  InfoFlag8Flag := (DialFlag12Value=1);
  SetuNum5Index := 0;
  if (UINum14View<=0) then
    UIFlag29Value := 1;
  DialFlag16Value := 1;
  DialNum6Index := 42;
  InfoBuf9Index := 20;
  DialNum9Index := 3;
  InfoBuf10View := 'Tseng 4000    100x40';
  InfoBuf11View := 'XGA           132x25';
  InfoBuf12View := 'Reset          80x25';
  SetuFlag24Value := 177;
  if (Arg=0) then
  begin
    if (DialFlag12Value=0) then
      ConfFlag48Value := 2
    else
      ConfFlag48Value := 1;
    repeat
      ConfFlag48Value := ShowDialogs2('Select video display adaptor', 'Color / VGA-Mono', 'LCD/composite/black & white',
  'Monochrome', 0,
  ConfFlag48Value);
    until (ConfFlag48Value<>0);
    case ConfFlag48Value of
      1:
        DispatchInfoText(1);
      2:
        DispatchInfoText(7);
      3:
        DispatchInfoText(8);
    end;
    RunMouseDrv2;
    InfoFlagValue := 0;
    MainFlag18Value := 7;
    ClearWindow;
    RunWindows4;
    InfoFlag28Value := 25;
    TimeTermUtil('Try ''TERMINAT ?'' for all commandline switches', 50, 1);
    ConfNum7Index := GetCountry4(InfoNum3Index);
    if (ConfNum7Index<>0) then
    begin
      InfoFlag169Value := 0;
      ShowDialogs3(0);
      if (InfoNum3Index=1) then
      begin
        InfoFlag169Value := ConfirmChoice('Are you living in USA or Canada ?', 0, 0);
        if (InfoFlag169Value<>0) then
          ShowErrorMessage('Installing with defaults for USA and Canada', 1);
      end
      else
      begin
        if (InfoNum3Index=49) then
        begin
          ConfNum8Index := ShowDialogs2('Which country are you living in', 'Germany', 'Austria', 'Other country', 0, 1);
          if ((ConfNum8Index=1) or (ConfNum8Index=2)) then
          begin
            if (ConfNum8Index=2) then
            begin
              SetuNum10Index := 43;
              InfoNum3Index := 43;
            end;
            ConfNum7Index := GetCountry4(InfoNum3Index);
            InfoFlag169Value := 1;
            ShowErrorMessage('Installing with defaults for: '+GetCountry2(ConfNum7Index), 1);
          end;
        end
        else
        begin
          if (SetuNum10Index=61) then
          begin
            ConfFlag48Value := ShowDialogs2('Which country', 'Australia', 'New Zealand', 'Other country', 1, 1);
            if (ConfFlag48Value=2) then
              SetuNum10Index := 64;
            InfoFlag169Flag := (ConfFlag48Value<>3);
          end
          else
          begin
            InfoFlag169Value := ConfirmChoice('You are living in '''+GetCountry2(ConfNum7Index)+''' right ?', 0, 1);
            if (InfoFlag169Value<>0) then
              ShowErrorMessage('Installing with defaults for: '+GetCountry2(ConfNum7Index), 1);
          end;
        end;
      end;
      CloseWindow;
      if (InfoFlag169Value=0) then
      begin
        MainFlag18Value := UIFlag28Value;
        PositionWindows2;
        writeln('The first time you run Terminate you must install COUNTRY in CONFIG.SYS.');
        writeln('A lot of the setup information is taken from COUNTRY.SYS, just install');
        writeln('in your CONFIG.SYS, boot, run Terminate once, remove CONNTRY again, boot.');
        writeln('Remember COUNTRY does not take up any memory in your computer, but just');
        writeln('replaces the currency, decimalpoints, time-seperators etc.');
        writeln('Terminate will determine which international dialprefixes depending on the');
        writeln('country code, that is another reason, why this is so important.');
        writeln(#10'Example for Denmark in CONFIG.SYS:');
        writeln(#10'COUNTRY = 45,,C:\DOS\COUNTRY.SYS');
        writeln(#10'45 is the Country code the same as your country dial code');
        writeln('If you do not know your country code, look at the next page');
        writeln('or in a phonebook directory, press any key.');
        ReadKeyCode;
        ShowDialogs3(1);
        RunWindows3;
        halt(0);
      end;
    end;
    DrawInfoTextTerminal;
    OpenWindow(2, 6, 56, 20, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value, ' Configuration not found ');
    MainFlag18Value := ConfFlag35Value;
    WriteAt(2, 2, 'Welcome to Terminate, the final terminal program');
    WriteAt(2, 3, 'Developed 1992-94 by Bo Bendtsen');
    WriteAt(2, 5, 'Defaults generated');
    WriteAt(2, 10, 'Please do not get confused over all the commands,');
    WriteAt(2, 11, 'options, features, terms. Generally if you do not');
    WriteAt(2, 12, 'understand an option, do NOT change it.');
  end;
  for Val := 0 to 7 do
  begin
    InfoFlag14Buffer[(Temp + 1)].f := PortAddressesBuffer[Temp];
    InfoFlag15Buffer[(Temp + 1)].f := PortIrqsBuffer[Temp];
    InfoBuf13Buffer2[(Temp + 1)].f := PortControlsBuffer[Temp];
  end;
  if (StarFlag22Value<>0) then
  begin
    OpenWindow(1, 1, ScreenColsValue, ScreenRowsValue, 7, 7, 0, 0, 0, '');
    RunWindows4;
    MainFlag18Value := 7;
    WriteAt(1, 1, 'Some PS/2 machines will hang if you try to access a comport that does not exist');
    WriteAt(1, 2, 'If your PS/2 machine hangs, remove TERMINAT.CFG or use the commandline switches');
    WriteAt(1, 3, '/CONFIG. Type ''TERMINAT ?'' to see all commandline options.');
    WriteAt(1, 4, 'If you have any problems try reading the ERRORS.DOC, the most common problem');
    WriteAt(1, 5, 'for PS/2 owners is that they have forgot to exclude when using a memory manager');
    WriteAt(1, 6, 'Try DEVICE = C:\QEMM\QEMM386.SYS RAM X=B000-FFFF then you will know if it''s QEMM');
    WriteAt(1, 7, 'If you can afford to buy a PS/2, please consider registering Terminate');
    MainFlag18Value := 9;
    WriteAt((CentreColValue - 24), (ScreenRowsValue - 9), '‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹‹‹‹‹‹‹‹‹   ‹‹‹‹‹‹‹       ‹‹‹‹‹‹‹');
    WriteAt((CentreColValue - 24), (ScreenRowsValue - 8), '‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹‹‹‹     ‹‹‹‹‹‹‹‹');
    WriteAt((CentreColValue - 24), (ScreenRowsValue - 7), '  ‹‹‹‹‹      ‹‹‹‹‹   ‹‹‹‹‹  ‹‹‹‹‹‹‹‹   ‹‹‹‹‹‹‹‹');
    WriteAt((CentreColValue - 24), (ScreenRowsValue - 6), '  ‹‹‹‹‹      ‹‹‹‹‹   ‹‹‹‹   ‹‹‹‹‹‹‹‹‹ ‹‹‹‹‹‹‹‹‹');
    WriteAt((CentreColValue - 24), (ScreenRowsValue - 5), '  ‹‹‹‹‹      ‹‹‹‹‹‹‹‹‹‹‹    ‹‹‹‹ ‹‹‹‹‹‹‹‹‹ ‹‹‹‹');
    WriteAt((CentreColValue - 24), (ScreenRowsValue - 4), '  ‹‹‹‹‹      ‹‹‹‹‹   ‹‹‹‹   ‹‹‹‹  ‹‹‹‹‹‹‹  ‹‹‹‹');
    WriteAt((CentreColValue - 24), (ScreenRowsValue - 3), '  ‹‹‹‹‹      ‹‹‹‹‹   ‹‹‹‹‹  ‹‹‹‹   ‹‹‹‹‹   ‹‹‹‹');
    WriteAt((CentreColValue - 24), (ScreenRowsValue - 2), '‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹    ‹‹‹    ‹‹‹‹‹');
    WriteAt((CentreColValue - 24), (ScreenRowsValue - 1), '‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹‹‹‹‹‹‹‹‹   ‹‹‹‹‹     ‹     ‹‹‹‹‹');
    ConfNum7Index := ShowDialogs('IBM PS/2 detected, choose default setup for COM3 & COM4',
  'COM3: $03E8,4,$0C  COM4: $02E8,3,$0B ',
  'COM3: $3220,3,$0B  COM4: $3228,3,$0B ', 1, 1);
    if (ConfNum7Index=2) then
    begin
      InfoNum6Index := InfoNumIndex;
      InfoFlag18Index := InfoNum2Index;
      InfoFlag16Value := UartNumValue;
      InfoFlag17Value := InfoLong3Value;
    end;
    CloseWindow;
  end;
  FormatInfoTextModem;
  MainFlag11Value := 0;
  SwapFlagsIndex := 30;
  ConfNum5Index := 16000;
  if ((not GetXmsDrv) and (not DetectEms)) then
    SwapModeValue := 0
  else
    SwapModeValue := 1;
  InfoFlag25Value := InfoFlag5Value;
  InfoFlag26Value := 30;
  SetuFlag16Value := 13;
  SetuFlag17Value := 254;
  SetuFlag18Value := 176;
  InfoFlag27Value := 15;
  InfoFlag28Value := 15;
  SetuNum6Index := 64;
  SetuNum7Index := 1800;
  DialFlag21Value := 8;
  UIFlag31View := '.';
  if (CpuPFlag9Value<>0) then
    UIFlag31View := InfoFlag3Ch;
  InfoFlag30View := ',';
  if (CpuPFlag8Value<>0) then
    InfoFlag30View := InfoFlag2Ch;
  DialFlag22View := '-';
  if (CpuPFlag10Value<>0) then
    DialFlag22View := InfoFlag4Ch;
  InfoFlag29View := ':';
  if (CpuPFlag11Value<>0) then
    InfoFlag29View := InfoBuf3Ch;
  SetuFlag23Value := 196;
  UILong3Count := (-1);
  InfoLong5Count := (-1);
  DialFlag23Value := 1;
  InfoFlag31Value := 3;
  DialFlag24Value := 1;
  InfoFlag32Value := 3;
  InfoBuf25View := 'Help';
  InfoBuf26View := '@HELP';
  InfoBuf27View := 'Robo';
  InfoBuf28View := 'C:\ROBOMAIL\ROBOMAIL.EXE !M !CD !E';
  InfoBuf29View := 'Qwk';
  InfoBuf30View := 'C:\XPRESS\XPREAD !M';
  InfoBuf31View := 'Vira';
  InfoBuf32View := 'SCAN C: !M';
  InfoBuf33View := 'Edit';
  InfoBuf34View := 'Q !M';
  InfoBuf35View := 'Echo';
  InfoBuf36View := 'ECHO %COMSPEC% %DIRCMD% %PATH% !W';
  InfoBuf37View := 'VPic';
  InfoBuf38View := 'VPIC !F !M';
  InfoBuf39View := 'Pack';
  InfoBuf40View := 'SHEZ !F !M';
  InfoBuf41View := 'Salv';
  InfoBuf42View := 'SALVAGE';
  InfoBuf43View := 'NCD';
  InfoBuf44View := 'NCD !M';
  SetInfoText;
  ImpoFlagView := 'ATZ^M';
  InfoBuf45View := 'ATZ^M~~~AT S7=60 S0=0 V1 X4^M';
  InfoBuf46View := 'AT&C1&D2S0=0S7=60V1X4Z^M';
  for ConfNum7Index := 1 to 4 do
    ModeBuf15Buffer2[ConfNum7Index] := 'ATDT';
  InfoBuf47View := 'ATDP';
  ModeBuf16View := 'ATDT '+GetCountry6(SetuNum10Index);
  for ConfNum7Index := 1 to 3 do
    ConfBuf7Buffer2[ConfNum7Index] := '^M';
  ModeBuf15View := 'CONNECT';
  InfoBuf48View := 'NO CARRIER';
  InfoBuf49View := 'BUSY';
  InfoBuf50View := 'VOICE';
  InfoBuf51View := 'NO DIAL TONE';
  DialFlag30Value := 100;
  ModeBuf22View := '^M~~~+++~~~ATH0^M';
  ModeBuf23View := 'RING^M';
  ModeBuf24View := 'OK^M';
  ModeBuf25View := '^M~^M~';
  ModeNumIndex := 45;
  ModeNum2Index := 2;
  ModeNum3Index := 60;
  ModeBuf26View := '~ATA^M';
  ModeBuf27View := '~~~+++~~~';
  ModeBuf28View := 'ATO^M';
  InfoFlag70Value := 0;
  findfirst('DOWNLOAD\*.*', 63, SearchRec(ConfBuf11View));              { Start the directory search. }
  if (DosStatus<>3) then
  begin
    for ConfNum7Index := 1 to 3 do
      ConfBuf8Buffer2[ConfNum7Index] := 'DOWNLOAD\';
    SetuBuf14View := 'DOWNLOAD\PICTURES\';
  end;
  ConfFlag43Value := 1;
  for ConfNum7Index := 1 to 5 do
    SetuBuf16Buffer[ConfNum7Index].f := 'DOWNLOAD\PICTURES\';
  InfoBuf52View := '*.GIF';
  InfoBuf53View := '*.PCX';
  InfoBuf54View := '*.JPG';
  InfoBuf55View := '*.GFB';
  InfoBuf56View := '*.BMP';
  for ConfNum7Index := 6 to 16 do
    SetuBuf16Buffer[ConfNum7Index].f := 'DOWNLOAD\';
  InfoBuf57View := '*.QW?';
  InfoBuf58View := '*.OP?';
  InfoBuf59View := 'NODEDIFF.*';
  InfoBuf60View := 'Z?-DIFF.*';
  InfoBuf61View := '*MAIL';
  InfoBuf62View := 'IN\';
  InfoBuf63View := '*ARCHIVE';
  SetuFlag29View := 'UPLOAD\';
  SetuBuf17View := 'SCRIPT\';
  SetuBuf18View := 'PROTOCOL\';
  findfirst('CAPTURE\*.*', 63, SearchRec(ConfBuf11View));               { Start the directory search. }
  if (DosStatus<>3) then
    SetuBuf19View := 'CAPTURE\';
  SetuBuf28View := 'TERMINAT.';
  SetuBuf22View := 'TERMINAT.LOG';
  findfirst('PHONE\*.*', 63, SearchRec(ConfBuf11View));
  if (DosStatus<>3) then
    InfoBuf64View := 'PHONE\';
  DialBuf34View := 'Q.EXE !M';
  InfoBuf65View := '-N@LINE';
  if (Arg=0) then
  begin
    ConfNum7Index := 0;
    FileFlag15Text := fsearch('Q.EXE', getenv('PATH'));
    if (FileFlag15Value<>0) then
    begin
      inc(ConfNum7Index);
      InfoBuf212Buffer2[ConfNum7Index] := FileFlag15Text;
    end;
    FileFlag15Text := fsearch('EDIT.COM', getenv('PATH'));
    if (FileFlag15Value<>0) then
    begin
      inc(ConfNum7Index);
      InfoBuf212Buffer2[ConfNum7Index] := FileFlag15Text;
    end;
    FileFlag15Text := fsearch('NCEDIT.EXE', getenv('PATH'));
    if (FileFlag15Value<>0) then
    begin
      inc(ConfNum7Index);
      InfoBuf212Buffer2[ConfNum7Index] := FileFlag15Text;
    end;
    FileFlag15Text := '           Select ASCII editor for editing DOS text files           ';
    ConfNum8Index := ConfNum7Index;
    if (ConfNum7Index=1) then
      DialBuf34View := InfoBuf213Text
    else
    begin
      if (ConfNum7Index=2) then
      begin
        ConfNum7Index := ShowDialogs(FileFlag15Text, InfoBuf213Text, InfoFlag170Text, 1, 1);
        DialBuf34View := PString(@InfoBuf212Buffer[ConfNum7Index].f)^;
      end
      else
      begin
        if (ConfNum7Index=3) then
        begin
          ConfNum7Index := ShowDialogs2(FileFlag15Text, InfoBuf213Text, InfoFlag170Text, HostBuf5Text, 1, 1);
          DialBuf34View := PString(@InfoBuf212Buffer[ConfNum7Index].f)^;
        end;
      end;
    end;
    if (pos('Q.EXE', DialBuf34Text)=0) then
      InfoBuf65Value := 0;
    DialBuf34View := DialBuf34Text+' !E';
  end;
  InfoBuf213View := fsearch('LIST.COM', getenv('PATH'));
  InfoFlag170View := fsearch('WPVIEW.EXE', getenv('PATH'));
  if (InfoBuf213Value<>0) then
    DialBuf35View := InfoBuf213Text+' !M !E'
  else
  begin
    if (InfoFlag170Value<>0) then
      DialBuf35View := InfoFlag170Text+' !M !E'
    else
      DialBuf35View := ProgBuf2Text+'UTILS\SHO.COM !E';
  end;
  SetuBuf21View := 'TERMINAT.SWP';
  findfirst('UTILS\*.*', 63, SearchRec(ConfBuf11View));                 { Start the directory search. }
  if (DosStatus<>3) then
    InfoFlag71View := 'UTILS\';
  findfirst('MANUAL\*.*', 63, SearchRec(ConfBuf11View));
  if (DosStatus<>3) then
    HelpFlag4View := 'MANUAL\';
  SetuBuf25View := 'DANBBS.REP';
  findfirst(InfoBuf64Text+'AVATAR.KBD', 32, SearchRec(ConfBuf11View));
  if (DosStatus=2) then
  begin
    SetDialogs;
    assign(InfoBuf7View, InfoBuf64Text+'AVATAR.KBD');
    rewrite(InfoBuf7View, 2000);
    if (ioresult=0) then
    begin
      write(InfoBuf7View2, DialBuf5Value);
      close(InfoBuf7View);
      UINum17Index := ioresult;
    end;
  end;
  InfoFlag72Value := 1;
  ProtFlag10Value := 24;
  InfoFlag73Value := 1;
  InfoFlag74Value := 1;
  InfoFlag75Value := 1;
  InfoFlag76Value := 1;
  ProtBuf8View := 'rz'#13'**'#24;
  InfoFlag77Value := 1;
  InfoFlag78Value := 5;
  ProtFlag20Value := 10;
  for ConfNum7Index := 1 to 9 do
    ProtFlag20Buffer[ConfNum7Index].f := 1;
  InfoFlag79Value := 90;
  InfoNum10Value := 80;
  InfoNum11Value := 65;
  InfoNum12Value := 88;
  InfoNum13Value := 49;
  InfoNum14Value := 69;
  InfoNum15Value := 89;
  InfoNum16Value := 71;
  InfoFlag80Value := 75;
  for ConfNum7Index := 10 to 21 do
  begin
    ProtFlag6Buffer[ConfNum7Index].f := 1;
    DialFlag29Buffer[ConfNum7Index].f := 1;
    InfoFlag69Buffer[ConfNum7Index].f := 1;
    InfoFlag68Buffer[ConfNum7Index].f := 1;
  end;
  InfoBuf66View := 'Puma/Mpt';
  InfoBuf67View := 'Very fast and nice protocol';
  InfoBuf68View := 'MPT.EXE';
  InfoBuf70View := 'P!P S!B R !0';
  InfoBuf69View := 'P!P S!B S';
  InfoFlag81Value := 77;
  InfoFlag82Value := 1;
  InfoBuf71View := #22#8#22#8#22#13#22#8#22;
  InfoBuf72View := 'BiModem';
  InfoBuf73View := 'Upload/Download/chat at the same time';
  InfoBuf74View := 'BIMODEM.COM';
  InfoBuf76View := '/B!B /L!P!M';
  InfoBuf75View := '/B!B /L!P!M';
  InfoFlag83Value := 66;
  InfoBuf77View := ' '#8' '#8' '#8' '#8' '#8' '#8' '#8' '#8;
  InfoBuf78View := 'HSlink';
  InfoBuf79View := 'Upload/Download at the same time';
  InfoBuf80View := 'HSLINK.EXE';
  InfoBuf82View := '-P!P -B!B!M';
  InfoBuf81View := '-P!P -B!B!M';
  InfoFlag84Value := 72;
  InfoFlag85Value := 1;
  InfoBuf83View := 'HS*'#2'R';
  InfoBuf84View := 'Super Zmodem';
  InfoBuf85View := 'Improved zmodem protocol';
  InfoBuf86View := 'SZMODEM.EXE';
  InfoBuf88View := 'PORT !P SPEED !B RZ /CFGPATH SZMODEM.CFG!M';
  InfoBuf87View := 'PORT !P SPEED !B SZ /CFGPATH SZMODEM.CFG!M';
  InfoFlag86Value := 83;
  InfoBuf89View := 'Lynx';
  InfoBuf90View := 'Another fast protocol';
  InfoBuf91View := 'LYNX.EXE';
  InfoBuf93View := 'R /!B /!P /R /S /H';
  InfoBuf92View := 'S /!B /!P /R /S /H';
  InfoFlag87Value := 76;
  InfoBuf94View := 'CMP - Chatmanager';
  InfoBuf95View := 'Chat with other users and DL';
  InfoBuf96View := 'CMP.EXE';
  InfoBuf98View := '/P!P /D!0 /S';
  InfoBuf97Value := 67;
  InfoBuf99View := '-#CMP#-'#8#8#8;
  InfoBuf100View := 'Jmodem';
  InfoBuf101View := 'Fast protocol up to 8k blocks';
  InfoBuf102View := 'JMODEM.EXE';
  InfoBuf104View := 'R!P *.*';
  InfoBuf103View := 'S!P ';
  InfoFlag88Value := 74;
  InfoBuf105View := 'Zmodem external';
  InfoBuf106View := 'The immortal protocol';
  InfoBuf107View := 'GSZ.EXE';
  InfoBuf109View := 'handshake on port !P speed !B pB4096 rz -Z -m -rr';
  InfoBuf108View := 'handshake on port !P speed !B sz';
  InfoFlag89Value := 90;
  InfoFlag90Value := 1;
  InfoBuf110View := 'rz'#13'**'#24;
  InfoBuf111View := 'Zmodem GIFLINK';
  InfoBuf112View := 'View GIF pictures while transfering';
  InfoBuf113View := 'GIFLINK.EXE';
  InfoBuf115View := '-p!P -b!B rz -rg!M';
  InfoBuf114View := '-p!P -b!B sz!M';
  InfoFlag91Value := 73;
  InfoFlag92Value := 0;
  InfoBuf116View := 'rz'#13'**'#24;
  InfoBuf117View := 'Fax receive';
  InfoBuf118View := 'When Terminate gets a CONNECT/FAX';
  InfoBuf119View := 'GETFAX.EXE';
  InfoBuf121View := '/D!0 /P!P /S!B';
  InfoBuf120Value := 70;
  InfoBuf122View := 'CONNECT/FAX'#13#10;
  InfoBuf123View := 'HydraCom';
  InfoBuf124View := 'Hydracom Bi-directional protocol';
  InfoBuf125View := 'HYDRACOM.EXE';
  InfoBuf127View := 'Port !P Speed !B Get !M';
  InfoBuf126View := 'Port !P Speed !B Send !M';
  InfoFlag93Value := 79;
  InfoFlag94Value := 1;
  InfoBuf128View := #24'cA\f5\a3'#24'a';
  InfoBuf130Value := 0;
  InfoBuf129View := 'Free slot';
  InfoFlag95Value := 1;
  ConfFlag45Value := 1;
  InfoBuf132Value := 1;
  for ConfNum7Index := 1 to 16 do
  begin
    with ConfFlag44Buffer2[ConfNum7Index].f do
    begin
      ItemValue10 := ConfNum7Value;
      if (ConfNum7Word>12) then
        ItemValue10 := 1;
      ItemValue12 := 1;
      ItemValue11 := 1;
      ItemValue14 := 1;
      ItemValue13 := 1;
      ItemValue15 := 1;
    end;
  end;
  InfoBuf134Value := 0;
  for ConfNum7Index := 1 to 6 do
    InfoBuf131Buffer[ConfNum7Index].f := 'AVATAR';
  for ConfNum7Index := 7 to 8 do
    InfoBuf131Buffer[ConfNum7Index].f := 'ANSI';
  InfoBuf133View := 'VT52';
  InfoBuf135View := 'VT102';
  InfoBuf136Value := 0;
  InfoBuf137View := 'TTY';
  for ConfNum7Index := 13 to 15 do
    ConfBuf9Buffer2[ConfNum7Index].f := 'User '+LongStr((ConfNum7Word - 12));
  InfoBuf139View := 'PROCOM23';
  InfoBuf138View := 'Procomm';
  InfoFlag96Value := 10;
  InfoBuf140Value := 0;
  InfoFlag97Value := 0;
  UserBuf11View := 'ATS0=0^M';
  UserBuf14View := GetDialogs;
  UserBuf13View := 'DOWNLOAD\';
  UserBuf12View := 'UPLOAD\';
  InfoFlag98Value := 1;
  UserBuf16View := 'FAX';
  InfoFlag99Value := 1;
  UserBuf17View := 'FAX\';
  UserBuf19View := 'RCVFAX 2 /p:1 /r:0 /w:c:\terminat\fax';
  InfoBuf141View := 'Doorway';
  InfoBuf142View := 'DOOR.BAT !P !B';
  InfoBuf143View := 'Boot';
  InfoBuf144View := 'BOOT.COM';
  InfoBuf145View := 'BiModem';
  InfoBuf146View := 'BIMODEM.COM';
  InfoFlag100Value := 50;
  InfoFlag101Value := 60;
  InfoBuf147View := 'PLEASE ENTER YOUR FULL NAME';
  InfoBuf148View := 'WHAT IS YOUR NAME';
  InfoBuf149View := 'WHAT IS YOUR FIRST AND LAST NAME';
  InfoBuf150View := 'WHAT IS YOUR FIRST NAME';
  InfoBuf151View := 'ENTER YOUR FIRST AND LAST NAME';
  InfoBuf152View := 'YOUR NAME';
  InfoBuf153View := 'ENTER YOUR FULL NAME';
  InfoBuf154View := 'USERNAME';
  InfoBuf155View := 'NAME    :';
  InfoBuf158View := 'PASSWORD';
  if (InfoNum3Index=45) then
  begin
    InfoBuf156View := 'HVAD HEDDER DU';
    InfoBuf157View := 'INDTAST DIT NAVN';
    InfoBuf159View := 'KODEORD';
  end;
  InfoBuf160View := 'Escapes, Name, Password';
  InfoBuf172View := '!E!W!N!P';
  InfoBuf161View := 'Escapes, Name, Y, Password';
  InfoBuf173View := '!E!W!NY!13!P';
  InfoBuf162View := 'Escapes, Name, J, Password';
  InfoBuf174View := '!E!W!NJ!13!P';
  InfoBuf163View := 'Escapes, First, Last name, Password';
  InfoBuf175View := '!E!W!F!L!P';
  InfoBuf164View := 'Escapes, IEMSI';
  InfoBuf176View := '!E';
  InfoBuf165View := 'Name, Password';
  InfoBuf177View := '!W!N!P';
  InfoBuf166View := 'Name, Y, Password';
  InfoBuf178View := '!W!NY!13!P';
  InfoBuf167View := 'Name, J, Password';
  InfoBuf179View := '!W!NJ!13!P';
  InfoBuf168View := 'First name, Last name, Password';
  InfoBuf180View := '!W!F!L!P';
  InfoBuf169View := 'Disable autologin and IEMSI';
  InfoBuf181View := '!I';
  InfoBuf170View := '1 Escape, Name, Password';
  InfoBuf182View := '!27!W!N!P';
  InfoBuf171View := 'PCBoard (eg: ALMAC)';
  InfoBuf183View := '!13!D1!13!W!N!13!P';
  UIFlag36Value := 1;
  KeysFlag12Value := 1;
  InfoFlag102Value := 10;
  InfoBuf184View := GetCountry5(SetuNum10Index);
  UserBuf28Value := 0;
  randomize;
  InfoBuf187Value := 1;
  InfoNum17Index := 2;
  InfoNum18Index := 231;
  InfoNum19Index := 111;
  InfoNum20Index := 9999;
  InfoBuf188View := 'Guest';
  InfoBuf189View := 'Guest';
  InfoBuf191View := 'Terminat';
  InfoBuf192View := 'Terminat';
  case InfoNum3Word of
    1..3:
      ConfNum8Index := 1;
    30..49:
      ConfNum8Index := 2;
    61:
      ConfNum8Index := 3;
  else
    ConfNum8Index := 0;
  end;
  for ConfNum7Index := 1 to 10 do
  begin
    with UserBuf24Buffer2[ConfNum7Index].f do
    begin
      ItemIndex := ConfNum8Index;
      ItemValue9 := 1;
      ItemValue := 1;
      ItemValue2 := 1;
      ItemValue3 := 1;
      ItemValue4 := 1;
      ItemValue5 := 1;
      ItemValue6 := 1;
      ItemValue7 := 1;
      ItemValue8 := 1;
    end;
  end;
  InfoBuf190Value := 0;
  InfoBuf193Value := 0;
  InfoFlag103Value := 1;
  InfoBuf194View := 'TERMINAT.CST';
  UserBuf30View := 'ALTERNA1.CST';
  UserBuf31View := 'ALTERNA2.CST';
  findfirst(InfoBuf194Text, 32, SearchRec(ConfBuf11View));              { Start the directory search. }
  if (DosStatus<>0) then
  begin
    findfirst(InfoFlag71Text+InfoBuf194Text, 32, SearchRec(ConfBuf11View));
    if (DosStatus<>0) then
      InfoFlag103Value := 0;
  end;
  InfoFlag104Value := 1;
  InfoFlag105Value := 1;
  if (InfoNum3Index=972) then
    UserBuf32View := 'á"ô'
  else
    UserBuf32View := CpuPBuf2Text;
  InfoFlag106Value := InfoNum4Value;
  ExtPBufView := 'TERMINAT.ASC';
  DialBuf36View := 'SEARCHER.TXT';
  DialBuf37View := 'CARRIERS.TXT';
  DialBuf38View := 'ATDT';
  DialFlag32Index := 15;
  FileBuf11View := InfoFlag71Text+'DANBBS.*';
  UIBuf9View := InfoFlag71Text+'TERMINAT.HIS';
  for ConfNum7Index := 1 to 8 do
  begin
    with UserBuf33Buffer[ConfNum7Index].f do
    begin
      ItemValue29 := 1;
      ItemValue30 := 1;
      ItemValue31 := 1;
    end;
  end;
  InfoBuf195View := 'DAN BBS';
  FidoBuf6View := '43623990';
  ConfFlag46Value := 1;
  InfoFlag107Value := 1;
  InfoFlag114Value := 1;
  InfoFlag109Value := 1;
  InfoFlag115Value := 1;
  InfoFlag108Value := 1;
  UserBuf36View := 'IN\';
  UserBuf37View := 'OUT\ZONE\';
  InfoBuf196View := InfoFlag71Text+'NODELIST.*';
  if (SetuNum10Index=45) then
    InfoBuf197View := 'DK-POINT.LST';
  UserBuf39View := 'PASSWORD.TXT';
  InfoBuf198View := LongStr(SetuNum10Word)+'-';
  if (SetuNum10Index=39) then
    InfoBuf199View := '0';
  for ConfNum7Index := 1 to 10 do
  begin
    InfoFlag112Buffer[ConfNum7Index].f := 1;
    InfoFlag113Buffer[ConfNum7Index].f := 100;
  end;
  InfoFlag110Value := 1;
  InfoFlag111Value := 3;
  UserBuf42View := 'TMAIL\TMAIL.EXE !M !E';
  UserBuf43View := 'TMAIL\TMAIL.EXE /CLEAN !M !E';
  UserBuf44View := 'TMAIL\TMAIL.EXE /SCAN !M !E';
  FidoBuf8View := '2:231/111';
  InfoFlag116Value := 1;
  InfoFlag117Value := 24;
  InfoFlag118Value := 26;
  InfoFlag119Value := 33;
  InfoFlag120Value := 35;
  InfoFlag121Value := 39;
  InfoFlag122Value := 49;
  InfoFlag123Value := 79;
  InfoFlag124Value := 81;
  InfoFlag125Value := 108;
  InfoFlag128Value := 1;
  InfoFlag129Value := 1;
  InfoFlag130Value := 1;
  InfoFlag131Value := 1;
  InfoFlag133Value := 1;
  InfoFlag134Value := 1;
  InfoFlag135Value := 1;
  InfoFlag136Value := 1;
  InfoFlag137Value := 1;
  InfoFlag138Value := 1;
  InfoFlag139Value := 1;
  InfoFlag140Value := 1;
  InfoFlag141Value := 1;
  InfoFlag143Value := 1;
  InfoFlag144Value := 1;
  InfoFlag145Value := 1;
  InfoFlag146Value := 1;
  InfoFlag147Value := 1;
  InfoFlag148Value := 1;
  InfoFlag149Value := 1;
  InfoFlag150Value := 1;
  InfoFlag151Value := 1;
  InfoFlag152Value := 1;
  InfoFlag153Value := 1;
  InfoFlag154Value := 1;
  InfoFlag155Value := 1;
  InfoFlag156Value := 1;
  InfoFlag157Value := 1;
  ConfFlag47Value := 1;
  InfoFlag158Value := 2;
  InfoFlag159Value := 1;
  InfoFlag160Value := 1;
  InfoFlag161Value := 1;
  InfoFlag162Value := 1;
  InfoFlag163Value := 1;
  InfoFlag164Value := 1;
  InfoFlag165Value := 1;
  InfoFlag166Value := 1;
  InfoFlag167Value := 1;
  InfoFlag168Value := 1;
  UIFlag37Value := 1;
  UIFlag38Value := 1;
  UIFlag39Value := 1;
  InfoFlag142Value := 1;
  InfoFlag132Value := 1;
  InfoFlag126Value := 1;
  InfoFlag127Value := 1;
  FileFlag10Value := 0;
  FileFlag11Value := 1;
  FileFlag12View := '\';
  FileFlag14View := '\';
  InfoNum21Index := 16960;
  InfoNum22Index := 15;
  if (Arg=0) then
  begin
    findfirst('LANGUAGE\TERMINAT.HLP', 32, SearchRec(ConfBuf11View));   { Start the directory search. }
    if ((DosStatus=0) and (ShowDialogs('Language for online manuals', 'Local language', 'English', 2, 1)=1)) then
      HelpFlag4View := 'LANGUAGE\';
    InfoBuf13Value := 255;
    if (pos('/NORIP ', OverBufText)=0) then
      ImportPBReadBlockPassword;
    if ((InfoBuf13Value=255) or ((InfoBuf13Value<1) or (InfoBuf13Value>10))) then
    begin
      InfoBuf13Value := 1;
      ShowConfigDevice((ScreenColsValue - 31), InfoBuf13Value);
      if (word(LastKeyIndex)<>65535) then
        ShowConfigBaud(60, InfoBuf13Buffer3[InfoBuf13Value].f, 1);
      with PortFlag4Buffer2[InfoBuf13Value].f do
        ItemField2 := 'Async Modem COM'+LongStr(ItemValue32);
    end;
    InfoNum23Index := (InfoBuf13Buffer[InfoBuf13Value].f div 10);
    assign(InfoBuf7View, InfoBuf64Text+'AVATAR.KBD');
    reset(InfoBuf7View, 2000);
    if (ioresult<>0) then
      SetDialogs
    else
    begin
      read(InfoBuf7View2, DialBuf5Value);
      UINum17Index := ioresult;
      close(InfoBuf7View);
      UINum17Index := ioresult;
    end;
    if (DialFlag15Value=7) then
    begin
      for ConfNum7Index := 1 to 4 do
        InfoBuf4Buffer2[ConfNum7Index] := RegistrationLine(ConfNum7Value, 0)+'^M';
    end
    else
    begin
      if (InfoBuf185Value<>0) then
        InfoBuf5View := InfoBuf185Text+'^M';
      InfoBuf6View := InfoBuf184Text+'^M';
    end;
    OpenWindow(2, 6, 79, 22, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value,
  ' Default Ctrl strings (AVATAR.KBD)');
    MainFlag18Value := ConfFlag33Value;
    ProcessWindows(11, 1, 11, 12, 179);
    PutCellChar(11, 0, ConfFlag3Value);
    WriteAt(0, 13, '√'+RepeatChar(196, 76)+'¥');
    PutCellChar(11, 13, 193);
    MainFlag18Value := ConfFlag35Value;
    for ConfNum7Index := 1 to 12 do
      WriteAt(2, ConfNum7Value, 'Ctrl-F'+LongStr(ConfNum7Word));
    WriteAt(2, 14, 'These strings could be send whenever you log into a new system.');
    WriteAt(2, 15, 'Alt-A for ascii selector, ^M = Return, Press ESC when finished');
    MainFlag18Value := ConfFlag36Value;
    for ConfNum7Index := 1 to 12 do
      WriteAt(13, ConfNum7Value, PString(@InfoBuf4Buffer[ConfNum7Index].f)^);
    ConfFlag48Value := 1;
    repeat
      LastKeyIndex := PickItem(1, 12, ConfFlag48Value, ConfFlag39Value, 1, 10, 0);
      if (LastKeyIndex<>27) then
      begin
        GetTermUtil(13, ConfFlag48Value, 40, InfoBuf4Buffer2[ConfFlag48Value]);
        LastKeyIndex := 0;
      end;
    until (LastKeyIndex=27);
    if (ConfirmChoice('Save changes in AVATAR.KBD', 0, 1)<>0) then
    begin
      rewrite(InfoBuf7View, 2000);
      if (ioresult=0) then
      begin
        write(InfoBuf7View2, DialBuf5Value);
        UINum17Index := ioresult;
        close(InfoBuf7View);
        UINum17Index := ioresult;
      end;
    end;
    CloseWindow;
    if (InfoBuf200Value=0) then
    begin
      InfoBuf200View := 'V32';
      InfoBuf201View := 'ATB0^M';
      InfoBuf202View := 'HST';
      InfoBuf203View := 'ATB1^M';
      InfoBuf204View := 'V32B';
      InfoBuf205View := 'ATB0^M';
      InfoBuf206View := 'H16';
      InfoBuf207View := 'ATB1^M';
      InfoBuf208View := 'ZYX';
      InfoBuf209Value := 0;
    end;
    while (InfoBuf185Value=0) do
    begin
      ShowTermUtil2(InfoBuf185Value, 'Name to use at logins', 35, AllCharsView);
      InfoBuf185View := TrimRight(InfoBuf185Text);
    end;
    InfoBuf185View := GetStrUtil4(InfoBuf185Text);
    ShowImportPB;
    assign(DialBuf39File, 'TMAIL\TMAIL.CFG');
    assign(InfoBuf211File, 'TMAIL\TMAIL.NEW');
    reset(DialBuf39File);
    if (ioresult=0) then
    begin
      rewrite(InfoBuf211File);
      if (ioresult=0) then
      begin
{$I+}        while (not eof(DialBuf39File)) do{$I-}
        begin
          {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
          if ((UpperString(WordAt(FileFlag15Text, 1))='USER') and (WordAt(FileFlag15Text, 2)='1')) then
          begin
            {$I+}writeln(InfoBuf211File, FileFlag15Text); {$I-}
            {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
            {$I+}writeln(InfoBuf211File, 'Name        '+InfoBuf185Text); {$I-}
            {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
            FidoNum8View := InfoNum17View;
            {$I+}writeln(InfoBuf211File, 'Address     '+FormatTermUtil3(FidoNum8View)); {$I-}
            {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
            FidoNum11Index := 0;
            {$I+}writeln(InfoBuf211File, 'Route-To    '+FormatTermUtil3(FidoNum8View)); {$I-}
          end
          else
          begin
            {$I+}writeln(InfoBuf211File, FileFlag15Text); {$I-}
          end;
        end;
        close(InfoBuf211File);
        UINum17Index := ioresult;
      end;
      close(DialBuf39File);
      UINum17Index := ioresult;
      if (UINum17Index=0) then
      begin
        erase(DialBuf39View);
        rename(InfoBuf211View, 'TMAIL\TMAIL.CFG');
        UINum17Index := ioresult;
      end;
    end;
    DialFlag6Value := 0;
    InfoBuf186View := 'Secret';
    repeat
      ShowTermUtil2(InfoBuf186Value, 'Default password', 24, AllCharsView);
    until (DialogsAllocBufferPassword(InfoBuf186Value, 24) and (InfoBuf186Value<>0));
    DialFlag6Value := 1;
    FidoNum6View := GetStrUtil13(InfoBuf185Text, 666);
    CloseWindow;
    RunWindows3;
  end
  else
  begin
    InfoBuf13Value := 1;
    assign(StarBuf5View, 'UPGRADE.CFG');
  end;
  TermUtilAssignFile3(0);
end;
end.
