{ FTS file requests / mailer sessions. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit FidoMail;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure RunFidoMail6(Arg: byte; Arg2: string; Arg3: integer);
implementation
uses FileTags, TermMain, Config, TermHelp, Dialogs, HostMode, EmsiLink, NodeList, FileTime, TermUtil, FileMgr, XferWin,
  ApAscii, ApZmodem, ApAbsPcl, Dialer, RegInfo, LoginMac, ApCom, FileUtil, PhoneIO, StrCase, WinPick, KeyInput, TaskEnv,
  Windows, MenuFmt, StrUtil, HexTools, Country, OpCrt;
type
  NlB=function(Arg4: longint): byte;
  TBlock14=record case byte of 0: (f: byte); 1: (x: array[1..14] of byte) end;
  TBlock16=record case byte of 0: (f: byte); 1: (x: array[1..16] of byte) end;
  TBlock190=record case byte of 0: (f: byte); 1: (x: array[1..190] of byte) end;
  TBlock1902=record case byte of 0: (f: integer); 1: (x: array[1..190] of byte) end;
  TBlock1903=record case byte of 0: (f: word); 1: (x: array[1..190] of byte) end;
  TBlock1904=record case byte of 0: (f: TByteArray8); 1: (x: array[1..190] of byte) end;
  TBlock21=record case byte of 0: (f: byte); 1: (x: array[1..21] of byte) end;
  TBlock212=record case byte of 0: (f: integer); 1: (x: array[1..21] of byte) end;
  TBlock213=record case byte of 0: (f: longint); 1: (x: array[1..21] of byte) end;
  TBlock214=record case byte of 0: (f: word); 1: (x: array[1..21] of byte) end;
  TBlock215=record case byte of 0: (f: TByteArray8); 1: (x: array[1..21] of byte) end;
  TBlock28=record case byte of 0: (f: byte); 1: (x: array[1..28] of byte) end;
  TBlock282=record case byte of 0: (f: TStr25); 1: (x: array[1..28] of byte) end;
  TBlock31=record case byte of 0: (f: byte); 1: (x: array[1..31] of byte) end;
  TBlock4=record case byte of 0: (f: byte); 1: (x: array[1..4] of byte) end;
  TBlock56=record case byte of 0: (f: byte); 1: (x: array[1..56] of byte) end;
  TBlock562=record case byte of 0: (f: boolean); 1: (x: array[1..56] of byte) end;
  TBlock66=record case byte of 0: (f: byte); 1: (x: array[1..66] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Buf2: array[1..3095] of TBlock215);
    1: (Buf3: array[1..3095] of TBlock212);
    2: (Val: byte);
    3: (Filler: array[1..2] of byte; Buf4: array[1..3095] of TBlock214);
    4: (Filler2: array[1..2] of byte; Buf5: array[1..3095] of TBlock212);
    5: (Filler3: array[1..4] of byte; Buf6: array[1..3095] of TBlock214);
    6: (Filler4: array[1..4] of byte; Buf7: array[1..3095] of TBlock212);
    7: (Filler5: array[1..6] of byte; Buf8: array[1..3094] of TBlock212);
    8: (Filler6: array[1..8] of byte; Buf9: array[1..3094] of TBlock21);
    9: (Filler7: array[1..9] of byte; Buf10: array[1..3094] of TBlock21);
    10: (Filler8: array[1..10] of byte; Buf11: array[1..3094] of TBlock21);
    11: (Filler9: array[1..14] of byte; Buf12: array[1..3094] of TBlock213);
    12: (Filler10: array[1..19] of byte; Buf13: array[1..3094] of TBlock21);
    13: (Filler11: array[1..20] of byte; Buf14: array[1..3094] of TBlock21);
    14: (Filler12: array[1..33] of byte; Temp: string);
    15: (Filler13: array[1..33] of byte; Temp2: TStr24);
    16: (Filler14: array[1..77] of byte; Val2: byte);
    17: (Filler15: array[1..249] of byte; Val3: byte);
    18: (Filler16: array[1..254] of byte; Idx: integer) end;
  TVariantFieldRec=record case word of 0: (Temp3: TByteArray43);
    1: (Buf15: array[1..44] of byte);
    2: (Filler17: array[1..26] of byte; Total: longint) end;
  TVariantFieldRec2=record case word of 0: (Temp4: TByteArray58);
    1: (Idx2: integer);
    2: (Buf16: array[1..58] of byte);
    3: (Filler18: array[1..2] of byte; Idx3: integer);
    4: (Filler19: array[1..4] of byte; Num7: word);
    5: (Filler20: array[1..6] of byte; Num8: word);
    6: (Filler21: array[1..6] of byte; Idx4: integer);
    7: (Filler22: array[1..8] of byte; Num9: word);
    8: (Filler23: array[1..10] of byte; Num10: word);
    9: (Filler24: array[1..12] of byte; Num11: word);
    10: (Filler25: array[1..14] of byte; Num12: word);
    11: (Filler26: array[1..16] of byte; Idx5: integer);
    12: (Filler27: array[1..18] of byte; Idx6: integer);
    13: (Filler28: array[1..20] of byte; Idx7: integer);
    14: (Filler29: array[1..22] of byte; Idx8: integer);
    15: (Filler30: array[1..24] of byte; Val4: byte);
    16: (Filler31: array[1..25] of byte; Val5: byte);
    17: (Filler32: array[1..26] of byte; Val6: byte);
    18: (Filler33: array[1..34] of byte; Idx9: integer);
    19: (Filler34: array[1..36] of byte; Idx10: integer);
    20: (Filler35: array[1..40] of byte; Idx11: integer);
    21: (Filler36: array[1..43] of byte; Val7: byte);
    22: (Filler37: array[1..44] of byte; Idx12: integer);
    23: (Filler38: array[1..46] of byte; Idx13: integer);
    24: (Filler39: array[1..48] of byte; Idx14: integer);
    25: (Filler40: array[1..50] of byte; Idx15: integer);
    26: (Filler41: array[1..52] of byte; Idx16: integer) end;
  TVariantFieldRec3=record case word of 0: (Idx17: integer);
    1: (Temp5: TByteArray34);
    2: (Buf17: array[1..34] of byte);
    3: (Filler42: array[1..2] of byte; Idx18: integer);
    4: (Filler43: array[1..4] of byte; Idx19: integer);
    5: (Filler44: array[1..6] of byte; Idx20: integer);
    6: (Filler45: array[1..8] of byte; Idx21: integer);
    7: (Filler46: array[1..10] of byte; Idx22: integer);
    8: (Filler47: array[1..14] of byte; Val8: byte) end;
  TVariantFieldRec4=record case word of 0: (Temp6: TByteArray256);
    1: (Temp7: string);
    2: (Val9: byte);
    3: (Buf18: array[1..256] of byte);
    4: (Filler48: array[1..1] of byte; Val10: byte) end;
  TVariantFieldRec5=record case word of 0: (Temp8: TStr5);
    1: (Temp9: TStr5);
    2: (Buf19: array[1..6] of byte);
    3: (Filler49: array[1..4] of byte; Val11: byte) end;
  TVariantFieldRec6=record case word of 0: (Temp10: TByteArray8);
    1: (Buf20: array[1..8] of byte);
    2: (Filler50: array[1..6] of byte; Idx23: integer) end;
  TVariantFieldRec7=record case word of 0: (Val12: byte);
    1: (Buf21: array[1..10] of byte);
    2: (Filler51: array[1..1] of byte; Val13: byte);
    3: (Filler52: array[1..1] of byte; Buf22: array[0..8] of byte) end;
  POctet=^byte;
  YP=^pointer;
  PString=^string;
  PDataView=^TDataView;
var
  UILong2View: NlB absolute UILong2;
  FileBufBuffer: array[0..4679] of TBlock14 absolute FileBuf;
  FileBuf2Buffer: array[0..4679] of TBlock14 absolute FileBuf2;
  ZmodemRequestBuffer: array[0..4094] of TBlock16 absolute ZmodemRequest;
  UserBuf24Buffer: array[0..343] of TBlock190 absolute UserBuf24;
  ImpoNumBuffer3: array[0..343] of TBlock1902 absolute ImpoNum;
  ImpoFlag3Buffer: array[0..343] of TBlock1902 absolute ImpoFlag3;
  KeysFlag12Buffer: array[0..343] of TBlock1902 absolute KeysFlag12;
  FidoNum6Buffer: array[0..343] of TBlock1902 absolute FidoNum6;
  FidoNum6Buffer2: array[0..343] of TBlock1903 absolute FidoNum6;
  ImpoNumBuffer: array[0..343] of TBlock1904 absolute ImpoNum;
  ConfFlag8Buffer: array[0..65519] of byte absolute ConfFlag8;
  FidoBuf12Buffer: array[0..65519] of byte absolute FidoBuf12;
  ModeBuf21Buffer2: array[0..3119] of TBlock21 absolute ModeBuf21;
  InfoFlag112Buffer: array[0..2339] of TBlock28 absolute InfoFlag112;
  InfoFlag113Buffer: array[0..2339] of TBlock28 absolute InfoFlag113;
  FidoFlag12Buffer: array[0..2339] of TBlock28 absolute FidoFlag12;
  FidoBuf7Buffer: array[0..2339] of TBlock28 absolute FidoBuf7;
  FidoFlag12Buffer2: array[0..2339] of TBlock282 absolute FidoFlag12;
  ConfNumBuffer: array[0..32759] of integer absolute ConfNum;
  ModeBuf15Buffer: array[0..2112] of TBlock31 absolute ModeBuf15;
  MonthAbbrevBuffer: array[0..16379] of TBlock4 absolute MonthAbbrev;
  PhonBuf9Buffer: array[0..16379] of pointer absolute PhonBuf9;
  UserBuf33Buffer2: array[0..1169] of TBlock56 absolute UserBuf33;
  UserBuf34Buffer: array[0..1169] of TBlock56 absolute UserBuf34;
  UserFlag17Buffer: array[0..1169] of TBlock56 absolute UserFlag17;
  UserFlag18Buffer: array[0..1169] of TBlock56 absolute UserFlag18;
  UserBuf35Buffer: array[0..1169] of TBlock56 absolute UserBuf35;
  FidoFlag10Buffer: array[0..1169] of TBlock56 absolute FidoFlag10;
  FidoFlag10Buffer2: array[0..1169] of TBlock562 absolute FidoFlag10;
  SetuBuf13Buffer: array[0..991] of TBlock66 absolute SetuBuf13;
  FidoNumValue: byte absolute FidoNum;
  FidoNum2Value: byte absolute FidoNum2;
  FidoFlagValue: byte absolute FidoFlag;
  FidoFlag2Value: byte absolute FidoFlag2;
  XferNumValue: byte absolute XferNum;
  FidoFlag3Value: byte absolute FidoFlag3;
  FidoFlag4Value: byte absolute FidoFlag4;
  FidoFlag5Value: byte absolute FidoFlag5;
  XferFlag5Value: byte absolute XferFlag5;
  HelpFlagValue: byte absolute HelpFlag;
  ConfFlagValue: byte absolute ConfFlag;
  ConfFlag2Value: byte absolute ConfFlag2;
  FidoFlag6Value: byte absolute FidoFlag6;
  FileBuf2Value: byte absolute FileBuf2;
  FidoFlag7Value: byte absolute FidoFlag7;
  FidoFlag8Value: byte absolute FidoFlag8;
  FidoFlag9Value: byte absolute FidoFlag9;
  FidoBuf3Value: byte absolute FidoBuf3;
  FidoLong3Value: byte absolute FidoLong3;
  FidoBuf4Value: byte absolute FidoBuf4;
  ConfFlag9Value: byte absolute ConfFlag9;
  ConfFlag10Value: byte absolute ConfFlag10;
  ConfFlag20Value: byte absolute ConfFlag20;
  ConfFlag21Value: byte absolute ConfFlag21;
  ConfFlag22Value: byte absolute ConfFlag22;
  ConfFlag23Value: byte absolute ConfFlag23;
  ConfFlag24Value: byte absolute ConfFlag24;
  ConfFlag25Value: byte absolute ConfFlag25;
  ConfFlag26Value: byte absolute ConfFlag26;
  UIFlag22Value: byte absolute UIFlag22;
  ConfFlag27Value: byte absolute ConfFlag27;
  UIFlag23Value: byte absolute UIFlag23;
  UIFlag24Value: byte absolute UIFlag24;
  UIFlag25Value: byte absolute UIFlag25;
  ConfFlag28Value: byte absolute ConfFlag28;
  ConfFlag29Value: byte absolute ConfFlag29;
  ConfFlag30Value: byte absolute ConfFlag30;
  DialFlag12Value: byte absolute DialFlag12;
  ScreenColsValue: byte absolute ScreenCols;
  ScreenRowsValue: byte absolute ScreenRows;
  DialFlag15Value: byte absolute DialFlag15;
  MainFlag9Value: byte absolute MainFlag9;
  InfoFlag9Value: byte absolute InfoFlag9;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  ConfFlag38Value: byte absolute ConfFlag38;
  ConfFlag39Value: byte absolute ConfFlag39;
  InfoBuf13Value: byte absolute InfoBuf13;
  InfoFlag33Value: byte absolute InfoFlag33;
  InfoFlag62Value: byte absolute InfoFlag62;
  ModeFlag4Value: byte absolute ModeFlag4;
  ConfFlag43Value: byte absolute ConfFlag43;
  InfoFlag103Value: byte absolute InfoFlag103;
  InfoFlag104Value: byte absolute InfoFlag104;
  InfoFlag105Value: byte absolute InfoFlag105;
  UserFlag16Value: byte absolute UserFlag16;
  FidoBuf6Value: byte absolute FidoBuf6;
  FidoFlag11Value: byte absolute FidoFlag11;
  ConfFlag46Value: byte absolute ConfFlag46;
  UserFlag20Value: byte absolute UserFlag20;
  UserFlag21Value: byte absolute UserFlag21;
  InfoFlag110Value: byte absolute InfoFlag110;
  InfoFlag111Value: byte absolute InfoFlag111;
  UserBuf45Value: byte absolute UserBuf45;
  InfoFlag114Value: byte absolute InfoFlag114;
  InfoFlag115Value: byte absolute InfoFlag115;
  FidoBuf8Value: byte absolute FidoBuf8;
  InfoFlag167Value: byte absolute InfoFlag167;
  InfoFlag168Value: byte absolute InfoFlag168;
  HelpBuf8Value: byte absolute HelpBuf8;
  ConfNum7Value: byte absolute ConfNum7;
  ConfNum8Value: byte absolute ConfNum8;
  StarFlag16Value: byte absolute StarFlag16;
  StarFlag17Value: byte absolute StarFlag17;
  DialFlag34Value: byte absolute DialFlag34;
  RegFFlag2Value: byte absolute RegFFlag2;
  InfoFlag169Value: byte absolute InfoFlag169;
  IrqPFlag2Value: byte absolute IrqPFlag2;
  FileFlag15Value: byte absolute FileFlag15;
  UIFlag43Value: byte absolute UIFlag43;
  FileFlag16Value: byte absolute FileFlag16;
  FidoFlag13Value: byte absolute FidoFlag13;
  InfoBuf213Value: byte absolute InfoBuf213;
  InfoFlag170Value: byte absolute InfoFlag170;
  HostBuf5Value: byte absolute HostBuf5;
  HostBuf6Value: byte absolute HostBuf6;
  FidoBuf9Value: byte absolute FidoBuf9;
  FileBuf15Value: byte absolute FileBuf15;
  FidoBuf11Value: byte absolute FidoBuf11;
  NodeFlag9Value: byte absolute NodeFlag9;
  FidoBuf12Value: byte absolute FidoBuf12;
  KeysFlag15Value: byte absolute KeysFlag15;
  KeysFlag16Value: byte absolute KeysFlag16;
  KeysFlag17Value: byte absolute KeysFlag17;
  KeysFlag21Value: byte absolute KeysFlag21;
  StarFlag21Value: byte absolute StarFlag21;
  FidoFlag14Value: byte absolute FidoFlag14;
  ConfFlag52Value: byte absolute ConfFlag52;
  KeysBuf3Value: byte absolute KeysBuf3;
  FidoNum8Value: byte absolute FidoNum8;
  MainFlag16Value: byte absolute MainFlag16;
  ConfFlag53Value: byte absolute ConfFlag53;
  MainFlag18Value: byte absolute MainFlag18;
  ConfFlag3Ch: char absolute ConfFlag3;
  ConfFlag4Ch: char absolute ConfFlag4;
  ConfFlag5Ch: char absolute ConfFlag5;
  ConfFlag6Ch: char absolute ConfFlag6;
  SetuFlag17Ch: char absolute SetuFlag17;
  DialFlag34Ch: char absolute DialFlag34;
  RegFFlag2Ch: char absolute RegFFlag2;
  AllCharsView: TSB absolute AllChars;
  DialBuf39View: file absolute DialBuf39;
  InfoBuf211View: file absolute InfoBuf211;
  ConfBuf10View: file absolute ConfBuf10;
  FileNum3Index: integer absolute FileNum3;
  LastKeyIndex: integer absolute LastKey;
  SwapBytesIndex: integer absolute SwapBytes;
  DialNum3Index: integer absolute DialNum3;
  DigiNum3Index: integer absolute DigiNum3;
  ConfNum2Index: integer absolute ConfNum2;
  ConfNum3Index: integer absolute ConfNum3;
  UINum10Index: integer absolute UINum10;
  UINum11Index: integer absolute UINum11;
  UINum12Index: integer absolute UINum12;
  UINum13Index: integer absolute UINum13;
  FidoNum3Index: integer absolute FidoNum3;
  FidoNum4Index: integer absolute FidoNum4;
  FidoNum5Index: integer absolute FidoNum5;
  FidoBuf5Index: integer absolute FidoBuf5;
  PhonNum6Index: integer absolute PhonNum6;
  SetuNum10Index: integer absolute SetuNum10;
  ModeNumIndex: integer absolute ModeNum;
  ModeNum2Index: integer absolute ModeNum2;
  ModeNum3Index: integer absolute ModeNum3;
  InfoNum17Index: integer absolute InfoNum17;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UILong4Index: integer absolute UILong4;
  UINum17Index: integer absolute UINum17;
  FidoNum7Index: integer absolute FidoNum7;
  FidoNum8Index: integer absolute FidoNum8;
  FidoNum9Index: integer absolute FidoNum9;
  FidoNum10Index: integer absolute FidoNum10;
  FidoNum11Index: integer absolute FidoNum11;
  ConfLong2Index: integer absolute ConfLong2;
  FidoNum12Index: integer absolute FidoNum12;
  DosStatus: integer absolute DosError;                           { DOS result code }
  SwapBytesCount: longint absolute SwapBytes;
  HostLongCount: longint absolute HostLong;
  FidoLong3Count: longint absolute FidoLong3;
  HostNum2Count: longint absolute HostNum2;
  DialLong2Count: longint absolute DialLong2;
  HelpLong2Count: longint absolute HelpLong2;
  ConfLong2Count: longint absolute ConfLong2;
  ConfLong3Count: longint absolute ConfLong3;
  InfoFlag169Flag: boolean absolute InfoFlag169;
  FidoLongPtr: pointer absolute FidoLong;
  FidoLong2Ptr: pointer absolute FidoLong2;
  SwapBytesPtr: pointer absolute SwapBytes;
  FidoLong3Ptr: pointer absolute FidoLong3;
  HelpLongPtr: pointer absolute HelpLong;
  HelpBuf4Ptr: pointer absolute HelpBuf4;
  PhonBuf9Ptr: pointer absolute PhonBuf9;
  ZmodemInitText: string absolute ZmodemInit;
  BlankFieldText: string absolute BlankField;
  FidoFlag9Text: string absolute FidoFlag9;
  StarFlag6Text: string absolute StarFlag6;
  FidoBuf11View: TStr4 absolute FidoBuf11;
  FidoBuf10View: TStr67 absolute FidoBuf10;
  ModeBuf15Text: string absolute ModeBuf15;
  ModeBuf17Text: string absolute ModeBuf17;
  ModeBuf25Text: string absolute ModeBuf25;
  ModeBuf26Text: string absolute ModeBuf26;
  SetuBuf20Text: string absolute SetuBuf20;
  InfoFlag71Text: string absolute InfoFlag71;
  SetuBuf22Text: string absolute SetuBuf22;
  InfoBuf213View: TStr79 absolute InfoBuf213;
  FidoBuf9View: TStr79 absolute FidoBuf9;
  FileBuf15View: TStr8 absolute FileBuf15;
  InfoBuf184Text: string absolute InfoBuf184;
  UserBuf28Text: string absolute UserBuf28;
  FidoNum6Text: string absolute FidoNum6;
  FidoBuf6Text: string absolute FidoBuf6;
  UserBuf36Text: string absolute UserBuf36;
  UserBuf37Text: string absolute UserBuf37;
  UserBuf39Text: string absolute UserBuf39;
  UserBuf42Text: string absolute UserBuf42;
  UserBuf43Text: string absolute UserBuf43;
  UserBuf44Text: string absolute UserBuf44;
  UserBuf45Text: string absolute UserBuf45;
  FidoBuf8Text: string absolute FidoBuf8;
  FileFlag15Text: string absolute FileFlag15;
  FileFlag16Text: string absolute FileFlag16;
  InfoBuf213Text: string absolute InfoBuf213;
  InfoFlag170Text: string absolute InfoFlag170;
  HostBuf5Text: string absolute HostBuf5;
  HostBuf6Text: string absolute HostBuf6;
  FidoBuf9Text: string absolute FidoBuf9;
  FidoBuf10Text: string absolute FidoBuf10;
  FidoBuf11Text: string absolute FidoBuf11;
  NodeFlag9Text: string absolute NodeFlag9;
  FidoBuf12Text: string absolute FidoBuf12;
  FidoFlag14Text: string absolute FidoFlag14;
  ProgBuf2Text: string absolute ProgBuf2;
  DialBuf39File: text absolute DialBuf39;
  InfoBuf211File: text absolute InfoBuf211;
  LastKeyWord: word absolute LastKey;
  SetuNum10Word: word absolute SetuNum10;
  ModeNum2Word: word absolute ModeNum2;
  ModeNum3Word: word absolute ModeNum3;
  ConfNum7Word: word absolute ConfNum7;
  ConfNum8Word: word absolute ConfNum8;
  UILong4Word: word absolute UILong4;
  FidoNum7Word: word absolute FidoNum7;
  FidoNum11Word: word absolute FidoNum11;
  ConfBuf11View: TByteArray43 absolute ConfBuf11;
  FidoNum8View: TByteArray8 absolute FidoNum8;
{$F+}
{ Run fido mail. }
procedure RunFidoMail6(Arg: byte; Arg2: string; Arg3: integer);
var Val14: byte;
  Temp11: string;
  Val15: byte;
  Val16: byte;
  Val17: byte;
  Val18: byte;
  Val19: byte absolute Arg3;
  Temp12: TDataView absolute Arg2;
  { Run fido mail. }
  procedure RunFidoMail;
  var Val20: byte;
    Temp13: boolean absolute Val20;
    { Start the directory search. }
    function FidoMailFindFile(Temp14: TStr79): boolean;
    var Temp15: TVariantFieldRec;
    begin
      FidoMailFindFile := false;
      findfirst(Temp14, 32, SearchRec(Temp15.Temp3));
      if ((DosStatus<>0) or (Temp15.Total=0)) then exit;
      SetNextFileFunc(FidoLong3Ptr, @ApAbsPclFindFile);
      SetFileMask(FidoLong3Ptr, Temp14);
      ApZmodemCheckStatus4(FidoLong3Ptr);
      if (DigiNum3Index=0) then
        FidoMailFindFile := true;
    end;
  begin
    StartClock(8);
    FileFlag15Text := '      ';
    LastKeyIndex := 0;
    while ((FidoNum2Value>=ElapsedSecs(8)) and (GetApCom3(DialNum3Index, SwapBytesIndex) and ((
  ZmodemInitText<>FileFlag15Text) and (LastKeyIndex<>27)))) do
    begin
      if TermUtilCopyData(DialFlag34Value) then
        FileFlag15Text := copy(FileFlag15Text, 2, 5)+DialFlag34Ch;
      if (KeyReady<>0) then
        LastKeyIndex := ReadKeyCode;
    end;
    if (ZmodemInitText=FileFlag15Text) then
    begin
      InfoFlag169Value := 0;
      for ConfNum7Word := 1 to FidoFlag7Value do
      begin
        if (Val15<>0) then
        begin
          FidoNum8Index := InfoNum17Index;
          if (PDataView(FidoLongPtr)^.Buf14[ConfNum7Index].f<>0) then
            InfoFlag169Value := 1;
        end;
        if (InfoFlag169Value=0) then
        begin
          FidoNum8View := PDataView(FidoLongPtr)^.Buf2[ConfNum7Index].f;
          ConfNum8Index := 1;
          while ((WordAt(Temp11, ConfNum8Value)<>'') and (InfoFlag169Value=0)) do
          begin
            if GetTermUtil7(WordAt(Temp11, ConfNum8Value), FidoNum8View) then
            begin
              InfoFlag169Value := 1;
              ConfNum7Index := FidoFlag7Value;
            end;
            inc(ConfNum8Index);
          end;
        end;
      end;
      Val20 := 0;
      if (DialFlag15Value=7) then
        Temp13 := MissingUserInfo;
      if ((InfoFlag169Value<>0) or (Val20<>0)) then
      begin
        FidoFlag5Value := 0;
        RunXferWin3(DialNum3Index, SwapBytesIndex, 0, FidoNumValue, 1, '');
        XferFlag5Value := InfoFlag33Value;
        FidoFlag3Value := 0;
        RunXferWin(FidoLong3Ptr, 1, 0);
        FidoFlag3Value := 1;
        randomize;
        if ((Val20<>0) and (random(3)=1)) then
        begin
          FileFlag16Text := GetStrUtil14(#25#0'-¬', 81361, (-1161944678))+ZeroPad(word(RunStrUtil(10000)), 4)+
  GetStrUtil14('D='#10'Ô',
  3620, (-1161943387));
          assign(DialBuf39File, FileFlag16Text);
          rewrite(DialBuf39File);
          writeln(DialBuf39File, GetStrUtil14(
  '6∂Ö∂πd¨'#24'N[$'#0#28'A“"hØO'#28'©PsO'#23#18'Bï'#9' q,¶”¯éŸº'#3#1'ÈÙ'#25'`›úi¢˝m!J«rE˛'#5+'÷$ú'#5'ÖL', 77966, (
  -1161915883)));
          writeln(DialBuf39File, GetStrUtil14(
  'óhy≈Ñ£˝m'#20'∑ÏÀ…'#9'ú±Ê'#12'èE92);Q¯B'#13'ı¢ØÜü GÉZ^•I'#22'Ï‹®kåö†Å?’∞vÕqƒ◊}êbu]',
  26808, (-1161912756))+#13#10);
          writeln(DialBuf39File, FormatLoginMac2(0));
          writeln(DialBuf39File, GetStrUtil13(FidoNum6Text, 666));
          for ConfNum7Index := 1 to 10 do
          begin
            if (UserBuf24Buffer[ConfNum7Index].f<>0) then
              writeln(DialBuf39File, PadRight(PString(@UserBuf24Buffer[ConfNum7Index].f)^, 31)+FormatTermUtil3(
  ImpoNumBuffer[ConfNum7Index].f));
          end;
          writeln(DialBuf39File, UserBuf28Text);
          writeln(DialBuf39File, InfoBuf184Text);
          writeln(DialBuf39File, LongStr(SetuNum10Word)+', '+GetCountry5(SetuNum10Index));
          close(DialBuf39File);
          FidoMailFindFile(FileFlag16Text);
          rewrite(DialBuf39File);
          writeln(DialBuf39File, GetStrUtil14('jj™∂m', 3371, (-1161943664)));
          close(DialBuf39File);
          erase(DialBuf39View);
          UINum17Index := ioresult;
        end;
        for UILong4Word := 1 to FidoFlag7Value do
        begin
          InfoFlag169Value := 0;
          if (Val15<>0) then
          begin
            if (PDataView(FidoLongPtr)^.Buf14[UILong4Index].f<>0) then
              InfoFlag169Value := 1;
            FidoNum8Index := InfoNum17Index;
          end;
          if (InfoFlag169Value=0) then
          begin
            FidoNum8View := PDataView(FidoLongPtr)^.Buf2[UILong4Index].f;
            ConfNum8Index := 1;
            while ((WordAt(Temp11, ConfNum8Value)<>'') and (InfoFlag169Value=0)) do
            begin
              if GetTermUtil7(WordAt(Temp11, ConfNum8Value), FidoNum8View) then
                InfoFlag169Value := 1;
              inc(ConfNum8Index);
            end;
          end;
          if (InfoFlag169Value<>0) then
          begin
            case PDataView(FidoLongPtr)^.Buf13[UILong4Index].f of
              0:
              begin
                DigiNum3Index := 5000;
                DrawXferWinFile(15, 13, 45);
                findfirst(NodeListExpandPath2(PDataView(FidoLongPtr)^.Buf2[UILong4Index].f)+PString(@PDataView(
  FidoLongPtr)^.Buf9[UILong4Index].f)^, 32, SearchRec(
  ConfBuf11View));
                FileFlag15Text := EncodeFileTime(DialLong2Count)+'.PKT';
                assign(ConfBuf10View, NodeListExpandPath2(PDataView(FidoLongPtr)^.Buf2[UILong4Index].f)+PString(
  @PDataView(FidoLongPtr)^.Buf9[UILong4Index].f)^);
                rename(ConfBuf10View, NodeListExpandPath(PDataView(FidoLongPtr)^.Buf3[UILong4Index].f)+FileFlag15Text);
                UINum17Index := ioresult;
                if (UINum17Index=0) then
                begin
                  if FidoMailFindFile(NodeListExpandPath(PDataView(FidoLongPtr)^.Buf3[UILong4Index].f)+FileFlag15Text)
  then
                  begin
                    assign(ConfBuf10View, NodeListExpandPath(PDataView(FidoLongPtr)^.Buf3[UILong4Index].f)+
  FileFlag15Text);
                    erase(ConfBuf10View);
                    UINum17Index := ioresult;
                  end
                  else
                  begin
                    rename(ConfBuf10View, NodeListExpandPath2(PDataView(FidoLongPtr)^.Buf2[UILong4Index].f)+PString(
  @PDataView(FidoLongPtr)^.Buf9[UILong4Index].f)^);
                    UINum17Index := ioresult;
                  end;
                end;
              end;
              2:
              begin
                if (FidoFlag2Value=0) then
                begin
                  DigiNum3Index := 5002;
                  DrawXferWinFile(15, 13, 45);
                  if (Val15<>0) then
                  begin
                    TermUtilClearBuffer2(WordAt(Temp11, 1), FidoNum8Value);
                    FileFlag15Text := HexWord(FidoNum9Index)+HexWord(FidoNum10Index)+'.REQ';
                    assign(ConfBuf10View, NodeListExpandPath(InfoNum17Index)+'MANUMAIL.REQ');
                    rename(ConfBuf10View, NodeListExpandPath(InfoNum17Index)+FileFlag15Text);
                    UINum17Index := ioresult;
                    if FidoMailFindFile(NodeListExpandPath(InfoNum17Index)+FileFlag15Text) then
                    begin
                      assign(ConfBuf10View, NodeListExpandPath(InfoNum17Index)+FileFlag15Text);
                      erase(ConfBuf10View);
                      UINum17Index := ioresult;
                    end
                    else
                      rename(ConfBuf10View, NodeListExpandPath(InfoNum17Index)+'MANUMAIL.REQ');
                    UINum17Index := ioresult;
                  end
                  else
                  begin
                    if FidoMailFindFile(NodeListExpandPath2(PDataView(FidoLongPtr)^.Buf2[UILong4Index].f)+PString(
  @PDataView(FidoLongPtr)^.Buf9[UILong4Index].f)^) then
                    begin
                      assign(ConfBuf10View, NodeListExpandPath2(PDataView(FidoLongPtr)^.Buf2[UILong4Index].f)+PString(
  @PDataView(FidoLongPtr)^.Buf9[UILong4Index].f)^);
                      erase(ConfBuf10View);
                      UINum17Index := ioresult;
                    end;
                  end;
                end;
              end;
              1:
              begin
                if (FidoFlagValue=0) then
                begin
                  DigiNum3Index := 5003;
                  DrawXferWinFile(15, 13, 45);
                  assign(DialBuf39File, NodeListExpandPath2(PDataView(FidoLongPtr)^.Buf2[UILong4Index].f)+PString(
  @PDataView(FidoLongPtr)^.Buf9[UILong4Index].f)^);
                  FileFlag16Text := NodeListExpandPath2(PDataView(FidoLongPtr)^.Buf2[UILong4Index].f)+'TMP';
                  assign(InfoBuf211File, FileFlag16Text);
                  reset(DialBuf39File);
                  UINum17Index := ioresult;
                  rewrite(InfoBuf211File);
                  if ((ioresult=0) and (UINum17Index=0)) then
                  begin
                    InfoFlag169Value := 0;
  {$I+}                  while ((not eof(DialBuf39File)) and (InfoFlag169Value=0)) do{$I-}
                    begin
                      {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
                      if ((FileFlag15Value<>0) and (not (UIFlag43Value in [37, 59]))) then
                      begin
                        ConfNum8Index := 0;
                        if (UIFlag43Value=35) then
                          ConfNum8Index := 1
                        else
                        begin
                          if (UIFlag43Value=94) then
                            ConfNum8Index := 2;
                        end;
                        if (ConfNum8Word>0) then
                          delete(FileFlag15Text, 1, 1);
                        fsplit(FileFlag15Text, FidoBuf10View, FileBuf15View, FidoBuf11View);
                        findfirst(FileFlag15Text, 32, SearchRec(ConfBuf11View));
                        if (DosStatus<>0) then
                        begin
                          DigiNum3Index := 5004;
                          DrawXferWinFile(15, 13, 45);
                        end;
                        while (DosStatus=0) do
                        begin
                          if (HelpLong2Count=0) then
                          begin
                            DigiNum3Index := 5005;
                            DrawXferWinFile(15, 13, 45);
                          end
                          else
                          begin
                            if (FidoFlag14Value<>0) then
                            begin
                              if FidoMailFindFile(FidoBuf10Text+FidoFlag14Text) then
                              begin
                                if (ConfNum8Index=1) then
                                begin
                                  DigiNum3Index := 5006;
                                  DrawXferWinFile(15, 13, 45);
                                  assign(ConfBuf10View, FileFlag15Text);
                                  rewrite(ConfBuf10View, 1);
                                  close(ConfBuf10View);
                                  UINum17Index := ioresult;
                                end
                                else
                                begin
                                  if (ConfNum8Index=2) then
                                  begin
                                    DigiNum3Index := 5007;
                                    DrawXferWinFile(15, 13, 45);
                                    assign(ConfBuf10View, FileFlag15Text);
                                    erase(ConfBuf10View);
                                    UINum17Index := ioresult;
                                  end;
                                end;
                              end
                              else
                              begin
                                {$I+}writeln(InfoBuf211File, FidoBuf10Text+FidoFlag14Text); {$I-}
                              end;
                            end;
                          end;
                          findnext(SearchRec(ConfBuf11View));
                        end;
                      end;
                    end;
                    close(DialBuf39File);
                    close(InfoBuf211File);
                    erase(DialBuf39View);
                    rename(InfoBuf211View, NodeListExpandPath2(PDataView(FidoLongPtr)^.Buf2[UILong4Index].f)+PString(
  @PDataView(FidoLongPtr)^.Buf9[UILong4Index].f)^);
                    UINum17Index := ioresult;
                    findfirst(NodeListExpandPath2(PDataView(FidoLongPtr)^.Buf2[UILong4Index].f)+PString(@PDataView(
  FidoLongPtr)^.Buf9[UILong4Index].f)^, 32, SearchRec(
  ConfBuf11View));
                    if ((DosStatus=0) and (HelpLong2Count=0)) then
                    begin
                      erase(InfoBuf211View);
                      UINum17Index := ioresult;
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
        FidoFlag5Value := 1;
        RunXferWin(FidoLong3Ptr, 0, 1);
        FreeApZmodem(FidoLong3Value);
      end;
      InitZmodem(FidoLong3Value, DialNum3Index, SwapBytesIndex);
      if (DigiNum3Index=0) then
      begin
        SetNextFileFunc(FidoLong3Ptr, @ApAbsPclFindFile);
        SetFileMask(FidoLong3Ptr, 'asdx1asd');
        ApZmodemCheckStatus4(FidoLong3Ptr);
        FreeApZmodem(FidoLong3Value);
      end;
      if ((FidoBuf4Value=9) and (ConfFlag53Value=1)) then
        ChangeBufferSizes(SwapBytesPtr, 0, (FidoNum12Index + 100));
    end
    else
    begin
      if (LastKeyIndex<>27) then
        EmsiLinkWriteLine('Other end could not recieve');
    end;
  end;
  { Mark the start of the interval. }
  procedure TimeFidoMail;
  var Temp16: TStr21;
    Temp17: string absolute Temp16;
    Temp18: char;
    Val21: byte absolute Temp18;
    Idx24: integer;
    Buf23: array[1..6] of byte;
    Val22: byte absolute Buf23;
  begin
    Val22 := 0;
    StartClock(6);
    StartClock(8);
    Temp16 := '     ';
    while ((ElapsedSecs(8)<45) and ((ElapsedSecs(6)<5) and (GetApCom3(DialNum3Index, SwapBytesIndex) and ((
  Temp17<>'**'#24'B0') and ((
  Temp17<>'   '#13#10) and (Idx24<>27)))))) do
    begin
      if TermUtilCopyData(Val21) then
      begin
        StartClock(6);
        Temp16 := copy(Temp17, 2, 4)+Temp18;
      end;
    end;
    WaitTicks(50);
    if GetApCom3(DialNum3Index, SwapBytesIndex) then
      RunXferWin3(DialNum3Index, SwapBytesIndex, 1, FidoNumValue, 1, '');
  end;
  { Allocate the work area. }
  function FidoMailAllocBufferDevice(Temp19: TStr80; Temp20: TStr80; QE: TStr30; QC: byte; QA: byte; Val23: byte):
  boolean;
  var Idx25: integer;
    Num13: word absolute Idx25;
    Val24: byte;
    Val25: byte;
    Val26: byte;
    Val27: byte;
    uQE: TDataView absolute QE;
    Temp21: TDataView absolute Temp19;
  begin
    Val15 := QC;
    FidoMailAllocBufferDevice := false;
    if GetTermUtil6(ImpoNumBuffer[ConfFlag46Value].f) then
      TimeTermUtil('You must define address Zone:Net/Node.Point', 50, 1)
    else
    begin
      Val25 := KeysFlag21Value;
      KeysFlag21Value := 0;
      getmem(FidoLong2Ptr, 2048);
      if (not GetApCom3(DialNum3Index, SwapBytesIndex)) then
      begin
        Val26 := 0;
        Val27 := MainFlag16Value;
        if ((UserFlag21Value<>0) and (Val23=0)) then
          ShowConfigDevice((ScreenColsValue - 31), Val27);
        repeat
          inc(Val26);
          LastKeyIndex := 0;
          if ((Val26>1) and (ModeNum3Index<>0)) then
          begin
            FlushInBuffer(DialNum3Index, SwapBytesIndex);
            UpperTermUtilDial(ModeBuf25Text, 0);
            TermUtilClearBuffer;
            WriteColourAt((ScreenColsValue - 30), (ScreenRowsValue - 2), MainFlag9Value, '             Pausing in     ');
            StartClock(8);                                              { Mark the start of the interval. }
            while ((ModeNum3Word>ElapsedSecs(8)) and (KeyReady=0)) do
            begin
              WriteColourAt((ScreenColsValue - 6), (ScreenRowsValue - 2), InfoFlag9Value, NumberField((ModeNum3Word -
  ElapsedSecs(8)), 3));
              RunTermUtil5(StarFlag16Value, StarFlag17Value);
            end;
            WriteColourAt((ScreenColsValue - 30), (ScreenRowsValue - 2), MainFlag9Value, ' (A)dd time, Timeout in     ');
            PutCellAttr((ScreenColsValue - 28), (ScreenRowsValue - 2), InfoFlag9Value);
            MainFlag18Value := ConfFlag37Value;
            if (KeyReady<>0) then
              LastKeyIndex := ReadKeyCode;
          end;
          if (LastKeyIndex<>27) then
          begin
            if (Val23<>0) then
            begin
              if (UserFlag17Buffer[Arg3].f<>255) then
              begin
                if (UserFlag17Buffer[Arg3].f=0) then
                  Val27 := InfoBuf13Value
                else
                  Val27 := UserFlag17Buffer[Arg3].f;
                if (MainFlag16Value<>Val27) then
                begin
                  ShowTermUtil('Changing device');
                  RunTermUtil6;
                  SetTermUtil9(Val27);
                  ReportTermUtilAddress;
                  ReportDialogsCarrier3(0, ModeFlag4Value);
                  WaitTicks(150);
                  TermUtilClearBuffer;
                  CloseWindow;
                end
                else
                begin
                  SetTermUtil9(Val27);
                  ReportTermUtilAddress;
                end;
                ConfLong3Count := ConfLong2Count;
              end;
            end
            else
            begin
              if (MainFlag16Value<>Val27) then
              begin
                ShowTermUtil('Changing device');
                RunTermUtil6;
                SetTermUtil9(Val27);
                ReportTermUtilAddress;
                ReportDialogsCarrier3(0, ModeFlag4Value);
                WaitTicks(150);
                TermUtilClearBuffer;
                CloseWindow;
              end
              else
                ReportTermUtilAddress;
            end;
            WaitTicks(50);
            if (Temp21.Val<>0) then
            begin
              EmsiLinkWriteLine('Sending '+Temp19);
              UpperTermUtilDial(Temp19, 0);
              WaitTicks(50);
            end;
            FlushInBuffer(DialNum3Index, SwapBytesIndex);
            EmsiLinkWriteLine('Dialing '+Temp20);
            UpperTermUtilDial(Temp20+ModeBuf17Text, 0);
            if ((pos('42643827', Temp20)<>0) or ((pos('43623990', Temp20)<>0) or (DialFlag15Value<>7))) then
              UserFlag20Value := 0;
            if (UserFlag20Value<>0) then
              EmsiLinkWriteLine('Portal of Power simulation');
            if (uQE.Val<>0) then
              EmsiLinkWriteLine('Password protected session ('+GetTermUtil4(QE)+')');
            StartClock(8);                                              { Mark the start of the interval. }
            while ((KeyReady=0) and (ElapsedSecs(8)<2)) do
              RunTaskEnv2;
            FlushInBuffer(DialNum3Index, SwapBytesIndex);
            TermUtilClearBuffer;
            if ((InfoFlag103Value<>0) and (StarFlag21Value<>0)) then
            begin
              Val14 := InfoFlag104Value;
              InfoFlag104Value := 0;
              DialerReadDateFile(0);
              InfoFlag104Value := Val14;
              EmsiLinkWriteLine(FileFlag16Text);
            end
            else
            begin
              {$I+}writeln; {$I-}
            end;
            StartClock(1);
            StartClock(8);
            Idx25 := ModeNumIndex;
            Val24 := 0;
            while ((Num13>ElapsedSecs(8)) and ((not GetApCom3(DialNum3Index, SwapBytesIndex)) and ((Val24=0) and (
  LastKeyIndex=0)))) do
            begin
              if (KeyReady<>0) then
              begin
                LastKeyIndex := ReadKeyCode;
                case LastKeyIndex of
                  65, 97:
                  begin
                    if (Num13<300) then
                      inc(Idx25, 15);
                    LastKeyIndex := 0;
                  end;
                  32:
                  begin
                  end;
                else
                  if (LastKeyIndex<>27) then
                    LastKeyIndex := 0;
                end;
              end;
              WriteColourAt((ScreenColsValue - 6), (ScreenRowsValue - 2), InfoFlag9Value, NumberField((Num13 -
  ElapsedSecs(8)), 3));
              MainFlag18Value := ConfFlag37Value;
              StartClock(7);                                            { Mark the start of the interval. }
              while ((UILong2View(SwapBytesCount)<>0) and ((ElapsedSecs(7)<2) and (KeyReady=0))) do
              begin
                while TermUtilCopyData(RegFFlag2Value) do
                begin
                  {$I+}write(RegFFlag2Ch); {$I-}
                end;
                WaitTicks(1);
              end;
              if ((pos(ModeBuf15Text, UpperString(StarFlag6Text))<>0) and GetApCom3(DialNum3Index, SwapBytesIndex)) then
                WaitTicks(25);
              if (not GetApCom3(DialNum3Index, SwapBytesIndex)) then
              begin
                for ConfNum7Index := 1 to 4 do
                begin
                  if ((ModeBuf21Buffer2[ConfNum7Index].f<>0) and (pos(PString(@ModeBuf21Buffer2[ConfNum7Index].f)^,
  UpperString(StarFlag6Text))<>0)) then
                  begin
                    Val24 := ConfNum7Value;
                    ShowErrorMessage(PString(@ModeBuf21Buffer2[ConfNum7Index].f)^, 1);
                    RunTermUtil2(PString(@ModeBuf21Buffer2[ConfNum7Index].f)^);
                  end;
                end;
              end;
              RunTermUtil5(StarFlag16Value, StarFlag17Value);
            end;
            {$I+}writeln; {$I-}
          end;
        until (GetApCom3(DialNum3Index, SwapBytesIndex) or ((LastKeyIndex=27) or ((Val26>=InfoFlag111Value) and (
  InfoFlag111Value<>0))));
      end
      else
        EmsiLinkWriteLine('Carrier high, handshake at once');
      if (UserFlag16Value=0) then
        StartClock(1);                                                  { Mark the start of the interval. }
      if (not GetApCom3(DialNum3Index, SwapBytesIndex)) then
        SetTermUtilTime(0)
      else
      begin
        if ((LastKeyIndex<>27) and GetApCom3(DialNum3Index, SwapBytesIndex)) then
        begin
          TimeDialer(0);
          EmsiLinkWriteLine('Carrier detect');
          StartClock(8);
          while ((UILong2View(SwapBytesCount)<>0) and (GetApCom3(DialNum3Index, SwapBytesIndex) and (ElapsedSecs(8)<2)))
  do
          begin
            if TermUtilCopyData(DialFlag34Value) then
            begin
              {$I+}write(DialFlag34Ch); {$I-}
            end;
          end;
          StartClock(8);
          if RunEmsiLink(Temp11, FidoFlagValue, FidoFlag2Value, Val23, FidoNumValue, Val19, uQE.Val, 1) then
          begin
            XferNumValue := 0;
            RunFidoMail;
            TimeFidoMail;
            XferFlag5Value := 0;
            TermUtilClearBuffer;
            FidoMailAllocBufferDevice := true;
            ReportDialogsCarrier2(1);
            if (QA<>0) then
              RunNodeList2(QA);
          end
          else
          begin
            if (LastKeyIndex<>27) then
              EmsiLinkWriteLine('Timeout, terminating');
          end;
        end;
      end;
      Val14 := InfoFlag105Value;
      InfoFlag105Value := 0;
      if (StarFlag21Value<>0) then
      begin
        FidoNum7Index := 0;
        ReportDialogsCarrier2(0);
        MainFlag18Value := ConfFlag35Value;
        if (FileFlag15Value<>0) then
        begin
          {$I+}writeln(#13+MenuFmtReadDate+' '+MenuFmtReadTime2+' '+FileFlag15Text); {$I-}
        end;
      end
      else
      begin
        FidoNum7Word := 65535;
        ReportDialogsCarrier2(0);
      end;
      InfoFlag105Value := Val14;
      freemem(FidoLong2Ptr, 2048);                                      { Return the work area to the heap. }
      KeysFlag21Value := Val25;
      if ((FidoFlag4Value<>0) and ((UserBuf45Value<>0) and (not RunExternalProgram('', UserBuf45Text, 0, 0, 1)))) then
        ShowErrorMessage('Error running incoming mail program', 1);
    end;
  end;
  { Run fido mail. }
  procedure RunFidoMail2;
  begin
    if RunNodeList3(FidoBuf11Value, FileFlag15Value, InfoBuf213Value, HostBuf5Value, FidoBuf9Value, 1, '',
  ImpoNumBuffer3[ConfFlag46Value].f) then
      FidoMailAllocBufferDevice(FidoBuf11Text, FileFlag15Text, InfoBuf213Text, FidoFlag8Value, 1, 0);
  end;
  { Confirm Delete files after sending. }
  procedure FidoMailFindFileFiles;
  var Buf24: array[1..62] of byte;
    Val28: byte absolute Buf24;
    Temp22: string absolute Buf24;
    Buf25: array[1..26] of byte;
    Val29: byte absolute Buf25;
    Temp23: string absolute Buf25;
    Buf26: array[1..26] of byte;
    Val30: byte absolute Buf26;
    Temp24: string absolute Buf26;
    Temp25: text;
    Buf27: array[1..512] of byte;
    Val31: byte absolute Buf27;
    Temp26: TStr30;
    Temp27: string absolute Temp26;
    Val32: byte;
    Val33: byte;
    Val34: byte;
    Temp28: TStr1;
    Val35: byte absolute Temp28;
    Temp29: string absolute Temp28;
  begin
    Val30 := 0;
    Val28 := 0;
    InfoFlag169Flag := RunNodeList3(FidoBuf11Value, Val28, Val29, Val30, FidoBuf9Value, 0, '',
  ImpoNumBuffer3[ConfFlag46Value].f);
    TermUtilClearBuffer2(Temp24, FidoNum8Value);
    if ((InfoFlag169Value=0) and (Val30<>0)) then
      InfoFlag169Value := ConfirmChoice('Address not found, send to '+FormatTermUtil3(FidoNum8View)+' anyway ?', 0, 0);
    if (InfoFlag169Value<>0) then
    begin
      Val32 := InfoFlag62Value;
      InfoFlag62Value := 0;
      FileMgrShowHelp(1);
      InfoFlag62Value := Val32;
      if ((HostLongCount<>0) and (LastKeyIndex<>27)) then
      begin
        TermUtilClearBuffer2(Temp24, FidoNum8Value);
        if (ConfirmChoice('Delete files after sending', 0, 0)<>0) then
          Temp28 := '^'
        else
          Val35 := 0;
        if (FidoFlag8Value<>0) then
        begin
          Temp26 := 'MANUMAIL';
          FidoNum8Index := InfoNum17Index;
          findfirst(NodeListExpandPath(FidoNum8Index)+'*.*', 32, SearchRec(ConfBuf11View));
          if (DosStatus=3) then
            MakeDirectories(NodeListExpandPath(FidoNum8Index));
        end
        else
        begin
          Temp26 := HexWord(FidoNum9Index)+HexWord(FidoNum10Index);
          if (FidoNum11Index<>0) then
            Temp26 := Temp27+'.PNT\0000'+HexWord(FidoNum11Index);
          findfirst(NodeListExpandPath2(FidoNum8View)+'*.*', 32, SearchRec(ConfBuf11View));
          if (DosStatus=3) then
            MakeDirectories(NodeListExpandPath3(FidoNum8View));
        end;
        if TermUtilAssignFile2(NodeListExpandPath(FidoNum8Index)+Temp27+'.CLO', 1) then
        begin
          {$I+}settextbuf(DialBuf39File, Val31, 512); {$I-}
          InfoFlag169Value := InfoFlag110Value;
          if (InfoFlag169Value<>0) then
          begin
            assign(InfoBuf211File, NodeListExpandPath(FidoNum8Index)+Temp27+'.BBS');
            append(InfoBuf211File);
            if (ioresult<>0) then
            begin
              rewrite(InfoBuf211File);
              if (ioresult<>0) then
                InfoFlag169Value := 0;
            end;
          end;
          InitAscii(FidoLong3Value, DialNum3Index, SwapBytesIndex);
          SetFileList(FidoLong3Ptr, HostLongCount);
          SetNextFileFunc(FidoLong3Ptr, @ApAbsPclSetStatus4);
          PDataView(YP(FidoLong3Ptr)^)^.Val3 := 1;
          PDataView(YP(FidoLong3Ptr)^)^.Idx := 0;
          Val34 := 0;
          while ApAbsPclSetStatus4(FidoLong3Ptr, FileFlag15Value) do
          begin
            {$I+}writeln(DialBuf39File, Temp29+FileFlag15Text); {$I-}
            if (InfoFlag169Value<>0) then
            begin
              Val33 := 0;
              assign(Temp25, AddBackslash(StrCaseCopyText5(FileFlag15Text))+'FILES.BBS');
              {$I+}settextbuf(Temp25, HelpBuf8Value, 4096); {$I-}
              reset(Temp25);
              UINum17Index := ioresult;
              if (UINum17Index=0) then
                Val33 := 2
              else
              begin
                assign(Temp25, AddBackslash(StrCaseCopyText5(FileFlag15Text))+'DESCRIPT.ION');
                {$I+}settextbuf(Temp25, HelpBuf8Value, 4096); {$I-}
                reset(Temp25);
                UINum17Index := ioresult;
                if (UINum17Index=0) then
                  Val33 := 1;
              end;
              if (Val33<>0) then
              begin
                InfoBuf213View := StrCaseCopyText3(FileFlag15Text);
                if (Val34=0) then
                begin
                  Val34 := 1;
                  {$I+}writeln(InfoBuf211File); {$I-}
                  {$I+}writeln(InfoBuf211File, '- Files from '+PString(@UserBuf24Buffer[ConfFlag46Value].f)^+' '+
  FormatTermUtil3(ImpoNumBuffer[ConfFlag46Value].f));
  {$I-}
                  {$I+}writeln(InfoBuf211File, '- Via '+GetStrUtil14('cx'#9'°p¶∫‰G', 23455, (-1161939681))+' '+
  BlankFieldText+' '+MenuFmtReadDate+
  ' '+MenuFmtReadTime2); {$I-}
                  {$I+}writeln(InfoBuf211File); {$I-}
                end;
                IrqPFlag2Value := 0;
  {$I+}              while ((not eof(Temp25)) and (IrqPFlag2Value=0)) do{$I-}
                begin
                  {$I+}readln(Temp25, FileFlag16Text); {$I-}
                  if (UpperString(WordAt(FileFlag16Text, 1))=InfoBuf213Text) then
                  begin
                    IrqPFlag2Value := 1;
                    if (Val33=1) then
                    begin
                      ConfNum7Index := pos(' ', FileFlag16Text);
                      if (ConfNum7Index<>0) then
                      begin
                        {$I+}writeln(InfoBuf211File, PadRight(copy(FileFlag16Text, 1, ConfNum7Index), 13)+copy(
  FileFlag16Text, (ConfNum7Index + 1), 255)); {$I-}
                      end;
                    end
                    else
                    begin
                      if (Val33=2) then
                      begin
                        {$I+}writeln(InfoBuf211File, FileFlag16Text); {$I-}
                        FileFlag16Text := ' ';
  {$I+}                      while ((FileFlag16Value<>0) and ((FidoFlag13Value=32) and (not eof(Temp25)))) do{$I-}
                        begin
                          {$I+}readln(Temp25, FileFlag16Text); {$I-}
                          if ((FileFlag16Value<>0) and (FidoFlag13Value=32)) then
                          begin
                            {$I+}writeln(InfoBuf211File, FileFlag16Text); {$I-}
                          end;
                        end;
                      end;
                    end;
                  end;
                end;
                if (IrqPFlag2Value=0) then
                begin
                  {$I+}writeln(InfoBuf211File, PadRight(InfoBuf213Text, 13)+'No description'); {$I-}
                end;
                close(Temp25);
                UINum17Index := ioresult;
              end;
            end;
          end;
          close(DialBuf39File);
          UINum17Index := ioresult;
          if (InfoFlag169Value<>0) then
          begin
            close(InfoBuf211File);
            UINum17Index := ioresult;
          end;
          FreeApAscii(FidoLong3Value);
          FreeApAbsPcl2(FidoLong3Count, HostLongCount, FileNum3Index);
          if ((InfoFlag169Value<>0) and (Val33<>0)) then
          begin
            reset(DialBuf39File);
            assign(InfoBuf211File, NodeListExpandPath(FidoNum8Index)+Temp27+'.TMP');
            rewrite(InfoBuf211File);
            while (not eof(DialBuf39File)) do
            begin
              readln(DialBuf39File, FileFlag16Text);
              if (FileFlag16Text<>'^'+NodeListExpandPath(FidoNum8Index)+Temp27+'.BBS') then
                writeln(InfoBuf211File, FileFlag16Text);
            end;
            writeln(InfoBuf211File, '^'+NodeListExpandPath(FidoNum8Index)+Temp27+'.BBS');
            close(DialBuf39File);
            close(InfoBuf211File);
            erase(DialBuf39View);
            rename(InfoBuf211View, NodeListExpandPath(FidoNum8Index)+Temp27+'.CLO');
            UINum17Index := ioresult;
          end
          else
          begin
            if (InfoFlag169Value<>0) then
              erase(InfoBuf211View);
          end;
          RunNodeList2(1);
          if ((Val28<>0) and ((FidoFlag8Value=0) and (ConfirmChoice('Call system now ?', 0, 1)<>0))) then
            FidoMailAllocBufferDevice(FidoBuf11Text, Temp22, Temp23, FidoFlag8Value, 1, 0);
        end;
      end;
    end;
  end;
  { Start the directory search. }
  procedure FidoMailFindFileAddress;
  var Buf24: array[1..62] of byte;
    Val28: byte absolute Buf24;
    Temp22: string absolute Buf24;
    Buf25: array[1..26] of byte;
    Val29: byte absolute Buf25;
    Temp23: string absolute Buf25;
    Buf26: array[1..26] of byte;
    Val30: byte absolute Buf26;
    Temp24: string absolute Buf26;
  begin
    Val30 := 0;
    Val28 := 0;
    InfoFlag169Flag := RunNodeList3(FidoBuf11Value, Val28, Val29, Val30, FidoBuf9Value, 0, '',
  ImpoNumBuffer3[ConfFlag46Value].f);
    TermUtilClearBuffer2(Temp24, FidoNum8Value);
    if ((InfoFlag169Value=0) and (Val30<>0)) then
      InfoFlag169Value := ConfirmChoice('Address not found, send to '+FormatTermUtil3(FidoNum8View)+' anyway ?', 0, 0);
    if (InfoFlag169Value<>0) then
    begin
      RunFileTags5(1);
      ConfNum8Index := 0;
      for ConfNum7Word := 1 to FileBuf2Value do
      begin
        if (FileBuf2Buffer[ConfNum7Index].f<>0) then
          inc(ConfNum8Index);
      end;
      if ((ConfNum8Index<>0) and (LastKeyIndex<>27)) then
      begin
        if (FidoFlag8Value<>0) then
        begin
          FileFlag15Text := 'MANUMAIL';
          FidoNum8Index := InfoNum17Index;
          findfirst(NodeListExpandPath(FidoNum8Index)+'*.*', 32, SearchRec(ConfBuf11View));
          if (DosStatus=3) then
            MakeDirectories(NodeListExpandPath(FidoNum8Index));
        end
        else
        begin
          FileFlag15Text := HexWord(FidoNum9Index)+HexWord(FidoNum10Index);
          if (FidoNum11Index<>0) then
            FileFlag15Text := FileFlag15Text+'.PNT\0000'+HexWord(FidoNum11Index);
          findfirst(NodeListExpandPath2(FidoNum8View)+'*.*', 32, SearchRec(ConfBuf11View));
          if (DosStatus=3) then
            MakeDirectories(NodeListExpandPath3(FidoNum8View));
        end;
        if TermUtilAssignFile2(NodeListExpandPath(FidoNum8Index)+FileFlag15Text+'.REQ', 1) then
        begin
          for ConfNum7Word := 1 to FileBuf2Value do
          begin
            if (FileBuf2Buffer[ConfNum7Index].f<>0) then
            begin
              writeln(DialBuf39File, PString(@FileBufBuffer[ConfNum7Index].f)^);
              if (ioresult<>0) then
                ConfNum7Index := FileBuf2Value;
            end;
          end;
          close(DialBuf39File);
          UINum17Index := ioresult;
          RunNodeList2(1);
          if ((Val28<>0) and ((FidoFlag8Value=0) and (ConfirmChoice('Call system now ?', 0, 1)<>0))) then
            FidoMailAllocBufferDevice(FidoBuf11Text, Temp22, Temp23, FidoFlag8Value, 1, 0);
        end;
      end;
    end;
  end;
  { Confirm Are you sure you want to kill entry. }
  procedure FidoMailAssignFileEntry;
  var Val20: byte;
    Temp30: boolean;
    Val36: byte absolute Temp30;
  begin
    if (FidoFlag7Value>0) then
    begin
      Val20 := 1;
      ConfFlag2Value := 1;
      ConfNum2Index := 339;
      Val20 := ShowNodeList;
      if ((Val20<>0) and (ConfirmChoice('Are you sure you want to kill entry '+FormatTermUtil3(PDataView(
  FidoLongPtr)^.Buf2[Val20].f), 0,
  1)<>0)) then
      begin
        if (PDataView(FidoLongPtr)^.Buf13[Val20].f=2) then
        begin
          assign(ConfBuf10View, NodeListExpandPath2(PDataView(FidoLongPtr)^.Buf2[Val20].f)+PString(@PDataView(
  FidoLongPtr)^.Buf9[Val20].f)^);
          erase(ConfBuf10View);
          UINum17Index := ioresult;
        end
        else
        begin
          assign(DialBuf39File, NodeListExpandPath2(PDataView(FidoLongPtr)^.Buf2[Val20].f)+PString(@PDataView(
  FidoLongPtr)^.Buf9[Val20].f)^);
          reset(DialBuf39File);
          if (ioresult=0) then
          begin
            while (not eof(DialBuf39File)) do
            begin
              readln(DialBuf39File, FileFlag15Text);
              if ((FileFlag15Value<>0) and (UIFlag43Value in [35, 94])) then
              begin
                Temp30 := (UIFlag43Value=94);
                delete(FileFlag15Text, 1, 1);
                if ((pos('\', FileFlag15Text)<>0) or (pos(':', FileFlag15Text)<>0)) then
                  assign(ConfBuf10View, FileFlag15Text)
                else
                  assign(ConfBuf10View, NodeListExpandPath(PDataView(FidoLongPtr)^.Buf3[Val20].f)+FileFlag15Text);
                if (Val36=0) then
                begin
                  if (ConfirmChoice('Truncate '+FileFlag15Text, 0, 1)<>0) then
                  begin
                    rewrite(ConfBuf10View, 1);
                    close(ConfBuf10View);
                    UINum17Index := ioresult;
                  end;
                end
                else
                begin
                  if (ConfirmChoice('Delete '+FileFlag15Text, 0, 1)<>0) then
                  begin
                    erase(ConfBuf10View);
                    UINum17Index := ioresult;
                  end;
                end;
              end;
            end;
            close(DialBuf39File);
            assign(ConfBuf10View, NodeListExpandPath2(PDataView(FidoLongPtr)^.Buf2[Val20].f)+PString(@PDataView(
  FidoLongPtr)^.Buf9[Val20].f)^);
            erase(ConfBuf10View);
            UINum17Index := ioresult;
          end
          else
            ShowErrorMessage('Could not open file', 1);
        end;
      end;
    end
    else
      ShowErrorMessage('Nothing in outbound', 1);
  end;
  { Run fido mail. }
  procedure RunFidoMail3;
  var Idx26: integer;
    Num14: word absolute Idx26;
    Val37: byte;
    Val38: byte;
    Val39: byte;
    Val40: byte;
    { Start the directory search. }
    procedure FidoMailFindFileDirectory(Temp14: byte);
    begin
      Val40 := ConfFlag43Value;
      ConfFlag43Value := 0;
      repeat
        WriteColourAt(27, (Temp14 + 1), ConfFlag37Value, #26);
        Val38 := 0;
        assign(DialBuf39File, UserBuf37Text+'MANUMAIL.REQ');
        rewrite(DialBuf39File);
        UINum17Index := ioresult;
        if (UINum17Index<>0) then
        begin
          if (UINum17Index=3) then
            ShowErrorMessage('Outbound directory not found', 1)
          else
            ShowErrorMessage(FormatDialogsError(UINum17Index), 1);
          exit;
        end;
        Val38 := 0;
        ConfNum8Index := 0;
        InfoFlag169Value := 1;
        for ConfNum7Word := 1 to FileBuf2Value do
        begin
          if (FileBuf2Buffer[ConfNum7Index].f<>0) then
          begin
            findfirst(UserBuf36Text+PString(@FileBufBuffer[ConfNum7Index].f)^, 32, SearchRec(ConfBuf11View));
            if (DosStatus<>0) then
            begin
              if (InfoFlag169Value<>0) then
              begin
                {$I+}writeln(DialBuf39File, PString(@FileBufBuffer[ConfNum7Index].f)^); {$I-}
                inc(ConfNum8Index);
                if (InfoFlag113Buffer[Temp14].f<=ConfNum8Word) then
                  InfoFlag169Value := 0;
              end;
              inc(Val38);
            end;
          end
          else
            dec(Val38);
        end;
        close(DialBuf39File);
        UINum17Index := ioresult;
        RunNodeList2(0);
        inc(Idx26);
        MainFlag18Value := ConfFlag36Value;
        WriteAt(14, 5, NumberField(Num14, 4));
        WriteAt(14, 6, NumberField(Val38, 4));
        FidoBuf11Value := 0;
        FileFlag15Text := PString(@ModeBuf15Buffer[InfoFlag112Buffer[Temp14].f].f)^+PString(@FidoFlag12Buffer[Temp14].f)^;
        InfoBuf213Value := 0;
        HostBuf5Value := 0;
        FidoBuf9Value := 0;
        FidoFlag8Value := 1;
        FidoMailAllocBufferDevice(FidoBuf11Text, FileFlag15Text, InfoBuf213Text, FidoFlag8Value, 0, 0);
        ScanWinPick;
        StartClock(8);                                                  { Mark the start of the interval. }
        while (((ModeNum2Word + 2)>ElapsedSecs(8)) and ((LastKeyIndex<>27) and (LastKeyIndex<>32))) do
        begin
          if (KeyReady<>0) then
            LastKeyIndex := ReadKeyCode;
          WriteColourAt((ScreenColsValue - 6), (ScreenRowsValue - 2), InfoFlag9Value, NumberField(((ModeNum2Word + 2) -
  ElapsedSecs(8)), 3));
          RunTaskEnv2;
        end;
        WriteColourAt(27, (Temp14 + 1), ConfFlag35Value, ' ');
        inc(Temp14);
        while ((Temp14<11) and (FidoFlag12Buffer[Temp14].f=0)) do
          inc(Temp14);
        if (Temp14>10) then
          Temp14 := 1;
      until ((Val38=0) or (LastKeyIndex=27));
      if (Val38=0) then
        ShowErrorMessage('No more files to request', 1);
      assign(DialBuf39File, UserBuf37Text+'MANUMAIL.REQ');
      erase(DialBuf39View);
      UINum17Index := ioresult;
      ConfFlag43Value := Val40;
    end;
    { Auto request settings and help. }
    procedure ShowFidoMailFiles;
    begin
      HelpBuf4Ptr := @ShowContextHelp;
      LastKeyIndex := PickItem(2, 10, Val39, ConfFlag39Value, 28, 30, 0);
      if (LastKeyIndex<>27) then
      begin
        ShowConfigDial(InfoFlag112Buffer[Val39].f);
        if (word(LastKeyIndex)<>65535) then
        begin
          WriteColourAt(36, (Val39 + 1), ConfFlag36Value, LongStr(InfoFlag112Buffer[Val39].f));
          if (DrawWinPick3(41, (Val39 + 1), ConfFlag36Value, ConfFlag38Value, 3, 100, InfoFlag113Buffer[Val39].f)<>27)
  then
          begin
            WriteColourAt(41, (Val39 + 1), ConfFlag36Value, NumberField(InfoFlag113Buffer[Val39].f, 3));
            if (GetTermUtil(45, (Val39 + 1), 25, FidoFlag12Buffer2[Val39].f)<>27) then
            begin
              if ((FidoFlag12Buffer[Val39].f<>0) and ((FidoFlag12Buffer[Val39].f<5) and (FidoBuf7Buffer[Val39].f in [80,
  112]))) then
              begin
                ConfNum7Index := StrUtilParseNumber(copy(PString(@FidoFlag12Buffer[Val39].f)^, 2, 255));
                FidoFlag12Buffer[Val39].f := 0;
                if (ConfNum7Index<>0) then
                begin
                  if (StarFlag21Value=0) then
                    PhoneIOReadBlockPhonebook;
                  if (longint(ConfNum7Word)<=PhonNum6Index) then
                    FidoFlag12Buffer2[Val39].f := PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp;
                end;
                WriteAt(45, (Val39 + 1), PadRight(PString(@FidoFlag12Buffer[Val39].f)^, 25));
              end
              else
              begin
                if ((FidoFlag12Buffer[Val39].f<6) or (TrimChars(PString(@FidoFlag12Buffer[Val39].f)^, [48..57])<>'')) then
                begin
                  FidoBuf11Value := 0;
                  if RunNodeList3(FidoBuf11Value, InfoFlag170Value, HostBuf5Value, HostBuf6Value, FidoBuf9Value, 0, #255+
  UpperString(PString(@FidoFlag12Buffer[Val39].f)^),
  ImpoNumBuffer3[ConfFlag46Value].f) then
                  begin
                    FidoFlag12Buffer2[Val39].f := copy(InfoFlag170Text, 1, 25);
                    WriteAt(45, (Val39 + 1), PadRight(PString(@FidoFlag12Buffer[Val39].f)^, 25));
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  begin
    OpenWindow(1, 1, ScreenColsValue, 17, ConfFlag33Value, ConfFlag35Value, 3, 0, ConfFlag34Value, ' Auto request ');
    SetWindow(3, 18, (ScreenColsValue - 2), (ScreenRowsValue - 2));
    MoveCursor(1, 1);
    MainFlag18Value := ConfFlag33Value;
    WriteAt(0, 16, '√'+RepeatChar(196, (ScreenColsValue - 2))+'¥');
    DrawWindows(21, 1, 25, 11, ConfFlag33Value, 1, 0);
    PutCellChar(23, 1, 26);
    PutCellChar(23, 11, 27);
    PutCellChar(21, 3, 24);
    PutCellChar(21, 8, 24);
    PutCellChar(25, 4, 25);
    PutCellChar(25, 9, 25);
    ProcessWindows(19, 1, 19, 15, 179);
    WriteAt(19, 0, ConfFlag3Ch);
    WriteAt(19, 16, '¡');
    WriteAt(0, 4, '√'+RepeatChar(196, 18)+'¥');
    MainFlag18Value := ConfFlag35Value;
    WriteAt(2, 1, 'Make autorequest');
    WriteAt(2, 2, 'Select files');
    WriteAt(2, 3, 'Edit numbers');
    WriteAt(2, 5, 'Calls      :');
    WriteAt(2, 6, 'Files left :');
    WriteAt(28, 1, ' # Prefix MaxReq Phone/node/searchstring/Pxxx (P12)');
    WriteAt(2, 9, 'Space = Next');
    WriteAt(2, 10, 'Esc   = Abort');
    MainFlag18Value := ConfFlag36Value;
    for ConfNum7Index := 1 to 10 do
      WriteAt(28, (ConfNum7Index + 1), NumberField(ConfNum7Word, 2)+'      '+LongStr(InfoFlag112Buffer[ConfNum7Index].f)+
  '    '+NumberField(
  InfoFlag113Buffer[ConfNum7Index].f, 3)+' '+PString(@FidoFlag12Buffer[ConfNum7Index].f)^);
    Idx26 := 0;
    Val38 := 0;
    ConfFlag52Value := 1;
    Val39 := 1;
    repeat
      SetHelpTopic('POINTSYS.HLP', '^hAuto request^n');                 { Select help for this screen. }
      HelpBuf4Ptr := @ShowContextHelp;
      LastKeyIndex := PickItem(1, 3, ConfFlag52Value, ConfFlag39Value, 1, 18, 0);
      if (LastKeyIndex<>27) then
      begin
        case ConfFlag52Value of
          1:
          begin
            if (FileBuf2Value<>0) then
            begin
              if (DialFlag15Value=7) then
              begin
                Val37 := 1;
                LastKeyIndex := PickItem(2, 10, Val37, ConfFlag39Value, 28, 30, 0);
                if (LastKeyIndex<>27) then
                  FidoMailFindFileDirectory(Val37);
              end
              else
                ShowDialogsConfiguration;
            end
            else
              ShowErrorMessage('Select files to request first', 1);
            ScanWinPick;
          end;
          2:
            RunFileTags5(1);
          3:
            ShowFidoMailFiles;
        end;
        LastKeyIndex := 0;
      end;
    until (LastKeyIndex=27);
    CloseWindow;
  end;
  { Run fido mail. }
  procedure RunFidoMail4;
  var Val20: byte;
    Val36: byte;
    Temp31: string;
    { Window for Point system. }
    procedure FidoMailFindFilePassword;
    begin
      if (Val36>(ScreenRowsValue - 11)) then
      begin
        Val36 := 0;
        MainFlag18Value := ConfFlag37Value;
        {$I+}write('   More (Y/n) '); {$I-}
        LastKeyWord := GetWinPick10(ReadKeyCode);
        MainFlag18Value := ConfFlag36Value;
        {$I+}write(#13'              '#13); {$I-}
        if ((LastKeyIndex=78) or (LastKeyIndex=27)) then
          LastKeyIndex := 27
        else
          LastKeyIndex := 0;
      end;
    end;
  begin
    if (FidoFlag7Value>0) then
    begin
      Val20 := ShowNodeList;
      if (Val20<>0) then
      begin
        OpenWindow(1, 1, ScreenColsValue, (ScreenRowsValue - 1), ConfFlag33Value, ConfFlag35Value, 3, 0, ConfFlag34Value,
  ' Point system ');
        MainFlag18Value := ConfFlag36Value;
        if (PDataView(FidoLongPtr)^.Buf14[Val20].f<>0) then
        begin
          {$I+}writeln(' Manual'); {$I-}
        end
        else
        begin
          {$I+}write(' '+FormatTermUtil3(PDataView(FidoLongPtr)^.Buf2[Val20].f)); {$I-}
          FidoBuf11Value := 0;
          if RunNodeList3(FidoBuf11Value, InfoFlag170Value, HostBuf5Value, HostBuf6Value, FidoBuf9Value, 0, LongStr(
  PDataView(FidoLongPtr)^.Buf4[Val20].f)+'/'+LongStr(PDataView(
  FidoLongPtr)^.Buf6[Val20].f), PDataView(FidoLongPtr)^.Buf3[Val20].f) then
          begin
            {$I+}writeln(', '+NodeFlag9Text+', '+FidoBuf9Text); {$I-}
            {$I+}writeln(' Number: '''+FidoBuf12Text+''', Password: '''+HostBuf5Text+''''); {$I-}
            {$I+}write(' Dial: '''+FidoBuf11Text+''' + '''+InfoFlag170Text+''' + '''+ModeBuf17Text+''''); {$I-}
          end;
          {$I+}writeln; {$I-}
          {$I+}write(' Country guess: '); {$I-}
          ConfNum7Index := 1;
          while ((FidoBuf12Value>ConfNum7Word) and (FidoBuf12Buffer[ConfNum7Index]<>45)) do
            inc(ConfNum7Index);
          if ((PDataView(PhonBuf9Ptr)^.Val2=6) and (ConfNum7Word<5)) then
          begin
            {$I+}writeln(GetCountry5(integer(StrUtilParseNumber(copy(FidoBuf12Text, 1, (ConfNum7Index - 1)))))); {$I-}
          end
          else
          begin
            {$I+}writeln(GetCountry5(SetuNum10Index)); {$I-}
          end;
        end;
        WriteColourAt(9, 6, ConfFlag37Value, 'Size  Filename');
        SetWindow(2, 8, (ScreenColsValue - 1), (ScreenRowsValue - 2));
        MoveCursor(1, 1);
        if (copy(PString(@PDataView(FidoLongPtr)^.Buf9[Val20].f)^, 2, 2)='UT') then
        begin
          MainFlag18Value := ConfFlag35Value;
          findfirst(NodeListExpandPath2(PDataView(FidoLongPtr)^.Buf2[Val20].f)+PString(@PDataView(
  FidoLongPtr)^.Buf9[Val20].f)^, 32, SearchRec(ConfBuf11View));
          {$I+}writeln(StrUtilCopyText3(HelpLong2Count, 12)+'  '+NodeListExpandPath2(PDataView(
  FidoLongPtr)^.Buf2[Val20].f)+PString(@PDataView(
  FidoLongPtr)^.Buf9[Val20].f)^); {$I-}
          ConfNum7Index := ShowDialogs2('Inspect file', 'PKTVIEW', 'External viewer', 'Countries', 0, 1);
          if (ConfNum7Index=1) then
          begin
            if TermUtilFindFile('PKTVIEW.EXE') then
              FileFlag15Text := InfoFlag71Text
            else
              FileFlag15Text := ProgBuf2Text;
            if ((DialFlag12Value=0) or ((ConfFlag33Value=15) and (ConfFlag34Value=112))) then
              FileFlag16Text := ' M'
            else
              FileFlag16Value := 0;
            RunExternalProgram(FileFlag15Text+'PKTVIEW.EXE', NodeListExpandPath2(PDataView(FidoLongPtr)^.Buf2[Val20].f)+
  PString(@PDataView(FidoLongPtr)^.Buf9[Val20].f)^+
  FileFlag16Text, 1, 0, 0);
          end
          else
          begin
            if (ConfNum7Index=2) then
            begin
              if ReportDialogsList(NodeListExpandPath2(PDataView(FidoLongPtr)^.Buf2[Val20].f)+PString(@PDataView(
  FidoLongPtr)^.Buf9[Val20].f)^) then;
            end
            else
            begin
              if (ConfNum7Index=3) then
                ShowDialogs3(1);
            end;
          end;
        end
        else
        begin
          MainFlag18Value := ConfFlag35Value;
          if (PDataView(FidoLongPtr)^.Buf14[Val20].f<>0) then
            FileFlag16Text := NodeListExpandPath(InfoNum17Index)+'MANUMAIL.'+PString(@PDataView(
  FidoLongPtr)^.Buf9[Val20].f)^
          else
            FileFlag16Text := NodeListExpandPath2(PDataView(FidoLongPtr)^.Buf2[Val20].f)+PString(@PDataView(
  FidoLongPtr)^.Buf9[Val20].f)^;
          findfirst(FileFlag16Text, 32, SearchRec(ConfBuf11View));      { Start the directory search. }
          {$I+}writeln(StrUtilCopyText3(HelpLong2Count, 12)+'  '+FileFlag16Text); {$I-}
          MainFlag18Value := ConfFlag36Value;
          assign(DialBuf39File, FileFlag16Text);
          reset(DialBuf39File);
          if (ioresult=0) then
          begin
            LastKeyIndex := 0;
            Val36 := 0;
            while ((not eof(DialBuf39File)) and (LastKeyIndex=0)) do
            begin
              readln(DialBuf39File, FileFlag15Text);
              if (PDataView(FidoLongPtr)^.Buf13[Val20].f=2) then
              begin
                writeln('              '+FileFlag15Text);
                inc(Val36);
                FidoMailFindFilePassword;
              end
              else
              begin
                ConfNum8Index := 0;
                if (UIFlag43Value=35) then
                  ConfNum8Index := 1
                else
                begin
                  if (UIFlag43Value=94) then
                    ConfNum8Index := 2;
                end;
                if (ConfNum8Word>0) then
                  delete(FileFlag15Text, 1, 1);
                findfirst(FileFlag15Text, 32, SearchRec(ConfBuf11View));
                while (DosStatus=0) do
                begin
                  write(StrUtilCopyText3(HelpLong2Count, 12)+'  '+AddBackslash(StrCaseCopyText5(FileFlag15Text))+
  FidoFlag14Text+' ');
                  if (ConfNum8Index=1) then
                    writeln('(Truncate)')
                  else
                  begin
                    if (ConfNum8Index=2) then
                      writeln('(Delete)')
                    else
                      writeln;
                  end;
                  findnext(SearchRec(ConfBuf11View));
                  inc(Val36);
                  FidoMailFindFilePassword;
                end;
              end;
            end;
            close(DialBuf39File);
            UINum17Index := ioresult;
            if (PDataView(FidoLongPtr)^.Buf13[Val20].f<>2) then
            begin
              MainFlag18Value := ConfFlag37Value;
              {$I+}writeln(StrUtilCopyText3(PDataView(FidoLongPtr)^.Buf12[Val20].f, 12)+'  Total'); {$I-}
            end;
            LastKeyIndex := ReadKeyCode;
            ConfNum7Index := ShowDialogs2('Inspect file', 'Edit file', 'Countries', 'Exit', 0, 1);
            if (ConfNum7Index=2) then
              ShowDialogs3(1)
            else
            begin
              if (ConfNum7Index=1) then
              begin
                assign(DialBuf39File, FileFlag16Text);
                assign(InfoBuf211File, copy(FileFlag16Text, 1, (FileFlag16Value - 1))+'$');
                reset(DialBuf39File);
                rewrite(InfoBuf211File);
                writeln(InfoBuf211File, '% Terminate notes');
                if (PDataView(FidoLongPtr)^.Buf13[Val20].f=2) then
                  writeln(InfoBuf211File, '% If the file requires a password: SECRET.ARJ !password')
                else
                  writeln(InfoBuf211File,
  '% A ''^''/''#'' before the filename means delete/zero file after it has been sent');
                writeln(InfoBuf211File, '% All blank lines and lines starting with a ''%'' is removed');
                writeln(InfoBuf211File, chr(37));
                while (not eof(DialBuf39File)) do
                begin
                  readln(DialBuf39File, Temp31);
                  writeln(InfoBuf211File, Temp31);
                end;
                close(DialBuf39File);
                close(InfoBuf211File);
                erase(DialBuf39View);
                rename(InfoBuf211View, FileFlag16Text);
                UINum17Index := ioresult;
                if ReportDialogsEditor(FileFlag16Text) then;
                DialogsAssignFile(FileFlag16Text, 37);
              end;
            end;
          end
          else
          begin
            MainFlag18Value := (ConfFlag37Value or 128);
            {$I+}writeln(' Could not open file'); {$I-}
            LastKeyIndex := ReadKeyCode;
          end;
        end;
        ScanWinPick;
        CloseWindow;
        RunNodeList2(1);
      end;
    end
    else
      ShowErrorMessage('Nothing in outbound', 1);
  end;
  { Allocate the work area. }
  procedure FidoMailReadBlockMessage;
  var Temp32: file;
    Addr: pointer;
    Num15: word;
    Num16: word;
    Idx27: integer;
    Num17: word absolute Idx27;
    Num18: word;
    Temp33: TVariantFieldRec2;
    Temp34: TVariantFieldRec3;
    Temp35: TVariantFieldRec4;
    Temp36: TVariantFieldRec5;
    Temp37: TVariantFieldRec6;
    Buf28: array[1..62] of byte;
    Val41: byte absolute Buf28;
  begin
    if (memavail<32000) then
      ShowErrorMessage('Need more memory', 1)
    else
    begin
      Val41 := 0;
      HelpFlagValue := 1;
      ConfNum8Index := ShowTermUtil2(FidoBuf8Value, 'Node or searchstring', 25, AllCharsView);
      FileFlag15Text := FidoBuf8Text;
      HelpFlagValue := 0;
      FidoBuf9Value := 0;
      if ((ConfNum8Index<>27) and ((FileFlag15Value<>0) and (RunNodeList3(FidoBuf11Value, InfoFlag170Value, HostBuf5Value,
  HostBuf6Value, FidoBuf9Value, 0, FileFlag15Text, ImpoNumBuffer3[ConfFlag46Value].f) or (
  ConfirmChoice('System not found, continue anyway', 0, 0)<>0)))) then
      begin
        TermUtilClearBuffer2(HostBuf6Text, FidoNum8Value);
        if (FidoBuf9Value=0) then
          FidoBuf9View := 'Sysop';
        ConfNum8Index := ShowTermUtil2(FidoBuf9Value, 'To: ('+NodeFlag9Text+', '+FormatTermUtil3(FidoNum8View)+')', 70,
  AllCharsView);
        FidoBuf9View := copy(FidoBuf9Text, 1, 35);
        if ((ConfNum8Index=27) or (FidoBuf9Value=0)) then exit;
        FileFlag15Value := 0;
        if (FidoFlag9Value=0) then
          FileFlag16Text := 'Subject: (No pkt password)'
        else
          FileFlag16Text := 'Subject: (Pkt password: '+FidoFlag9Text+')';
        ConfNum8Index := ShowTermUtil2(FileFlag15Value, FileFlag16Text, 70, AllCharsView);
        if ((ConfNum8Index=27) or (FileFlag15Value=0)) then exit;
        assign(DialBuf39File, 'TERMINAT.MSG');
        rewrite(DialBuf39File);
        {$I+}writeln(DialBuf39File, 'Hi '+WordAt(FidoBuf9Text, 1)); {$I-}
        {$I+}writeln(DialBuf39File, #13#10#13#10#13#10+PString(@UserBuf24Buffer[ConfFlag46Value].f)^); {$I-}
        close(DialBuf39File);
        assign(Temp32, 'TERMINAT.MSG');
        reset(Temp32, 1);
        HostNum2Count := filesize(Temp32);
        close(Temp32);
        UINum17Index := ioresult;
        if (not ReportDialogsEditor('TERMINAT.MSG')) then exit;
        reset(Temp32, 1);
        Idx27 := filesize(Temp32);
        UINum17Index := ioresult;
        if (Num17=HostNum2Count) then
        begin
          close(Temp32);
          UINum17Index := ioresult;
        end
        else
        begin
          if (Num17>16384) then
          begin
            Idx27 := 16384;
            ShowErrorMessage('Message was bigger than 16k, cutting of the rest', 1);
          end;
          getmem(Addr, Idx27);                                          { Allocate the work area. }
          {$I+}blockread(Temp32, POctet(Addr)^, Idx27, Num18); {$I-}
          close(Temp32);
          UINum17Index := ioresult;
          fillchar(Temp35.Temp6, 256, 0);
          fillchar(Temp33.Temp4, 58, 0);
          gettime(Temp33.Num10, Temp33.Num11, Temp33.Num12, Num16);
          getdate(Temp33.Num7, Temp33.Num8, Temp33.Num9, Num15);
          assign(Temp32, NodeListExpandPath2(FidoNum8View)+'CUT');
          Temp37.Temp10 := FidoNum8View;
          if (FidoNum11Index<>0) then
          begin
            Temp37.Idx23 := 0;
            if (ShowDialogs('Where do you want the message routed to        ', 'His/hers Boss : '+FormatTermUtil3(
  Temp37.Temp10), 'Directly to   : '+FormatTermUtil3(FidoNum8View), 1, 1)=1) then
              assign(Temp32, NodeListExpandPath2(Temp37.Temp10)+'CUT')
            else
              Temp37.Temp10 := FidoNum8View;
          end;
          findfirst(NodeListExpandPath3(FidoNum8View)+'*.*', 32, SearchRec(ConfBuf11View));
          if (DosStatus=3) then
            MakeDirectories(NodeListExpandPath3(FidoNum8View));
          reset(Temp32, 1);
          if (ioresult<>0) then
          begin
            rewrite(Temp32, 1);
            if (ioresult<>0) then
            begin
              ShowErrorMessage('Could not write message in outbound', 1);
              freemem(Addr, Idx27);                                     { Return the work area to the heap. }
              exit;
            end;
            Temp33.Idx2 := KeysFlag12Buffer[ConfFlag46Value].f;
            Temp33.Idx3 := FidoNum10Index;
            if (ConfLong2Count<65535) then
              Temp33.Idx5 := ConfLong2Index;
            Temp33.Idx6 := 2;
            Temp33.Idx7 := ImpoFlag3Buffer[ConfFlag46Value].f;
            Temp33.Idx8 := FidoNum9Index;
            Temp33.Val4 := 255;
            Temp33.Val5 := StrUtilParseNumber(copy(BlankFieldText, 1, 1));
            Temp33.Idx9 := ImpoNumBuffer3[ConfFlag46Value].f;
            Temp33.Idx10 := FidoNum8Index;
            Temp33.Val7 := StrUtilParseNumber(copy(BlankFieldText, 3, 2));
            Temp33.Idx11 := 256;
            Temp33.Idx12 := 1;
            Temp33.Idx13 := Temp33.Idx9;
            Temp33.Idx14 := Temp33.Idx10;
            Temp33.Idx15 := FidoNum6Buffer[ConfFlag46Value].f;
            Temp33.Idx16 := FidoNum11Index;
            if (FidoFlag9Value<>0) then
              move(FidoBuf3Value, Temp33.Val6, FidoFlag9Value);
            {$I+}blockwrite(Temp32, Temp33.Temp4, 58, Num18); {$I-}
          end
          else
          begin
            if (FileLength(NodeListExpandPath2(Temp37.Temp10)+'CUT')>58) then
            begin
              {$I+}seek(Temp32, (filesize(Temp32) - 2)); {$I-}
            end
            else
            begin
              {$I+}seek(Temp32, filesize(Temp32)); {$I-}
            end;
          end;
          Temp34.Idx17 := 2;
          Temp34.Idx18 := KeysFlag12Buffer[ConfFlag46Value].f;
          Temp34.Idx19 := FidoNum10Index;
          Temp34.Idx20 := ImpoFlag3Buffer[ConfFlag46Value].f;
          Temp34.Idx21 := FidoNum9Index;
          Temp35.Temp7 := ZeroPad(Temp33.Num9, 2)+' '+PString(@MonthAbbrevBuffer[Temp33.Idx4].f)^+' '+LongStr((Temp33.Num7 mod
  100))+'  '+ZeroPad(Temp33.Num10, 2)+':'+ZeroPad(Temp33.Num11, 2)+':'+ZeroPad(Temp33.Num12, 2)+#0;
          move(Temp35.Val10, Temp34.Val8, 20);
          Temp34.Idx22 := 4;
          {$I+}blockwrite(Temp32, Temp34.Temp5, 34, Num18); {$I-}
          Temp35.Temp7 := FidoBuf9Text+#0;
          {$I+}blockwrite(Temp32, Temp35.Val10, Temp35.Val9, Num18); {$I-}
          Temp35.Temp7 := PString(@UserBuf24Buffer[ConfFlag46Value].f)^+#0;
          {$I+}blockwrite(Temp32, Temp35.Val10, Temp35.Val9, Num18); {$I-}
          Temp35.Temp7 := FileFlag15Text+#0;
          {$I+}blockwrite(Temp32, Temp35.Val10, Temp35.Val9, Num18); {$I-}
          ConfNum7Index := FidoNum11Index;
          FidoNum11Index := 0;
          FileFlag15Text := FormatTermUtil3(FidoNum8View);
          FidoNum8View := ImpoNumBuffer[ConfFlag46Value].f;
          FidoNum11Index := 0;
          FileFlag15Text := FileFlag15Text+' '+FormatTermUtil3(FidoNum8View);
          Temp35.Temp7 := #1'INTL '+FileFlag15Text+#13#10;
          FidoNum11Index := ConfNum7Index;
          {$I+}blockwrite(Temp32, Temp35.Val10, Temp35.Val9, Num18); {$I-}
          if (FidoNum6Buffer[ConfFlag46Value].f<>0) then
          begin
            Temp35.Temp7 := #1'FMPT '+LongStr(FidoNum6Buffer2[ConfFlag46Value].f)+#13#10;
            {$I+}blockwrite(Temp32, Temp35.Val10, Temp35.Val9, Num18); {$I-}
          end;
          if (FidoNum11Index<>0) then
          begin
            Temp35.Temp7 := #1'TOPT '+LongStr(FidoNum11Word)+#13#10;
            {$I+}blockwrite(Temp32, Temp35.Val10, Temp35.Val9, Num18); {$I-}
          end;
          Temp36.Temp8 := copy(BlankFieldText, 1, 4);
          if (copy(Temp36.Temp9, 3, 2)='00') then
            delete(Temp36.Temp9, 2, 3)
          else
          begin
            if (Temp36.Val11=48) then
              delete(Temp36.Temp9, 4, 1);
          end;
          Temp35.Temp7 := #1'PID TER '+Temp36.Temp9;
          if (DialFlag15Value=7) then
            Temp35.Temp7 := Temp35.Temp7+' +'+TrimRight(RegistrationLine(1, 1))+#13#10
          else
            Temp35.Temp7 := Temp35.Temp7+' -'+GetStrUtil13(FidoNum6Text, 666)+#13#10;
          {$I+}blockwrite(Temp32, Temp35.Val10, Temp35.Val9, Num18); {$I-}
          {$I+}blockwrite(Temp32, POctet(Addr)^, Idx27, Num18); {$I-}
          Temp35.Temp7 := #13#10+GetStrUtil14('Ωoöî'#22#6'('#255'‘%NâÄ', 25690, (-1161950294))+' '+BlankFieldText+#0;
          {$I+}blockwrite(Temp32, Temp35.Val10, Temp35.Val9, Num18); {$I-}
          Temp35.Temp7 := #0#0;
          {$I+}blockwrite(Temp32, Temp35.Val10, Temp35.Val9, Num18); {$I-}
          {$I+}close(Temp32); {$I-}
          freemem(Addr, Idx27);                                         { Return the work area to the heap. }
          RunNodeList2(1);
          if ((Val41<>0) and ((FidoFlag8Value=0) and (ConfirmChoice('Call system now ?', 0, 1)<>0))) then
            FidoMailAllocBufferDevice(FidoBuf11Text, InfoFlag170Text, HostBuf5Text, 0, 1, 0);
        end;
      end;
    end;
  end;
  { Run fido mail. }
  procedure RunFidoMail5;
  var Val20: byte;
    Val36: byte;
    Temp31: string;
    padL: array[1..10] of byte;
    { Confirm Change destination for. }
    function FidoMailReadBlockStatus(RC: TStr79; Temp14: TStr79): boolean;
    var Temp38: file;
      Temp39: file;
      Buf29: array[1..4] of byte;
      Num19: word absolute Buf29;
      Idx28: integer absolute Buf29;
      Temp40: TDataView absolute Temp14;
    begin
      FidoMailReadBlockStatus := false;
      findfirst(Temp14, 32, SearchRec(ConfBuf11View));
      if (DosStatus=0) then
      begin
        FidoMailReadBlockStatus := true;
        if (copy(Temp14, (Temp40.Val - 1), 2)='UT') then
        begin
          if (ConfirmChoice('Merge bundles ?', 0, 1)<>0) then
          begin
            assign(Temp38, Temp14);
            assign(Temp39, RC);
            reset(Temp38, 1);
            reset(Temp39, 1);
            seek(Temp38, (filesize(Temp38) - 2));
            seek(Temp39, 58);
            repeat
              blockread(Temp39, HelpBuf8Value, 4096, Num19);
              blockwrite(Temp38, HelpBuf8Value, Idx28);                 { Write the buffered data. }
            until (Idx28<>4096);
            close(Temp38);
            close(Temp39);
            erase(Temp39);
            UINum17Index := ioresult;
          end;
        end
        else
        begin
          if (ConfirmChoice('Mail allready exist for this node, append to end of that ?', 0, 1)<>0) then
          begin
            assign(DialBuf39File, Temp14);
            append(DialBuf39File);
            UINum17Index := ioresult;
            if (UINum17Index=0) then
            begin
              assign(InfoBuf211File, RC);
              reset(InfoBuf211File);
              if (ioresult=0) then
              begin
                while (not eof(InfoBuf211File)) do
                begin
                  readln(InfoBuf211File, Temp31);
                  writeln(DialBuf39File, Temp31);
                end;
                close(InfoBuf211File);
                erase(InfoBuf211View);
              end;
              close(DialBuf39File);
              UINum17Index := ioresult;
            end
            else
              ShowErrorMessage('Could not append : '+FormatDialogsError(UINum17Index), 1);
          end;
        end;
      end;
    end;
  begin
    if (FidoFlag7Value<>0) then
    begin
      Val20 := ShowNodeList;
      if (Val20<>0) then
      begin
        Val36 := 0;
        if (PDataView(FidoLongPtr)^.Buf13[Val20].f=2) then
          Val36 := 2
        else
          Val36 := ShowDialogs('Change outbound mail for '+FormatTermUtil3(PDataView(FidoLongPtr)^.Buf2[Val20].f),
  'Change status',
  'Change destination', 0, 1);
        if (Val36<>0) then
        begin
          case Val36 of
            1:
            begin
              if (PDataView(FidoLongPtr)^.Buf11[Val20].f=85) then
                FileFlag16Text := 'UT'
              else
                FileFlag16Text := 'LO';
              if (PDataView(FidoLongPtr)^.Buf10[Val20].f=67) then
                ConfNum7Index := 2
              else
                ConfNum7Index := 1;
              ConfNum7Index := ShowDialogs('Change status to what ?            ', 'Crash (.C'+FileFlag16Text+
  ' = Send mail/files)',
  'Hold  (.H'+FileFlag16Text+' = Do not send mail/files)', 0, ConfNum7Value);
              if (ConfNum7Index<>0) then
              begin
                FileFlag15Text := NodeListExpandPath2(PDataView(FidoLongPtr)^.Buf2[Val20].f);
                if (ConfNum7Index=1) then
                  FileFlag15Text := FileFlag15Text+'C'+FileFlag16Text
                else
                  FileFlag15Text := FileFlag15Text+'H'+FileFlag16Text;
                if (not FidoMailReadBlockStatus(NodeListExpandPath2(PDataView(FidoLongPtr)^.Buf2[Val20].f)+PString(
  @PDataView(FidoLongPtr)^.Buf9[Val20].f)^, FileFlag15Text)) then
                begin
                  assign(DialBuf39File, NodeListExpandPath2(PDataView(FidoLongPtr)^.Buf2[Val20].f)+PString(@PDataView(
  FidoLongPtr)^.Buf9[Val20].f)^);
                  rename(DialBuf39View, FileFlag15Text);
                  UINum17Index := ioresult;
                  if (UINum17Index<>0) then
                    ShowErrorMessage(FormatDialogsError(UINum17Index), 1);
                end;
              end;
            end;
            2:
            begin
              if (not ((PDataView(FidoLongPtr)^.Buf13[Val20].f<>2) or (ConfirmChoice('Change destination for '+
  FormatTermUtil3(PDataView(
  FidoLongPtr)^.Buf2[Val20].f), 0, 1)<>0))) then exit;
              FidoBuf11Value := 0;
              InfoFlag169Flag := RunNodeList3(FidoBuf11Value, InfoFlag170Value, HostBuf5Value, HostBuf6Value,
  FidoBuf9Value, 0, '', ImpoNumBuffer3[ConfFlag46Value].f);
              TermUtilClearBuffer2(WordAt(HostBuf6Text, 1), FidoNum8Value);
              if ((PDataView(FidoLongPtr)^.Buf3[Val20].f<>FidoNum8Index) or ((PDataView(
  FidoLongPtr)^.Buf5[Val20].f<>FidoNum9Index) or ((PDataView(
  FidoLongPtr)^.Buf7[Val20].f<>FidoNum10Index) or ((PDataView(FidoLongPtr)^.Buf8[Val20].f<>FidoNum11Index) or (
  FidoFlag8Value<>0))))) then
              begin
                if ((InfoFlag169Value=0) and (not GetTermUtil6(FidoNum8View))) then
                  InfoFlag169Value := ConfirmChoice('Change anyway to '+FormatTermUtil3(FidoNum8View)+' ?', 0, 0);
                if (InfoFlag169Value<>0) then
                begin
                  if (FidoFlag8Value<>0) then
                  begin
                    FileFlag15Text := 'MANUMAIL.'+PString(@PDataView(FidoLongPtr)^.Buf9[Val20].f)^;
                    FidoNum8Index := InfoNum17Index;
                  end
                  else
                    FileFlag15Text := HexWord(FidoNum9Index)+HexWord(FidoNum10Index)+'.'+PString(@PDataView(
  FidoLongPtr)^.Buf9[Val20].f)^;
                  if (not FidoMailReadBlockStatus(NodeListExpandPath2(PDataView(FidoLongPtr)^.Buf2[Val20].f)+PString(
  @PDataView(FidoLongPtr)^.Buf9[Val20].f)^, NodeListExpandPath3(
  FidoNum8View)+FileFlag15Text)) then
                  begin
                    findfirst(NodeListExpandPath(FidoNum8Index)+'*.*', 32, SearchRec(ConfBuf11View));
                    if (DosStatus=3) then
                      MakeDirectories(NodeListExpandPath(FidoNum8Index));
                    assign(ConfBuf10View, NodeListExpandPath2(PDataView(FidoLongPtr)^.Buf2[Val20].f)+PString(@PDataView(
  FidoLongPtr)^.Buf9[Val20].f)^);
                    rename(ConfBuf10View, NodeListExpandPath(FidoNum8Index)+FileFlag15Text);
                    UINum17Index := ioresult;
                    if (UINum17Index<>0) then
                      ShowErrorMessage(FormatDialogsError(UINum17Index), 1);
                  end;
                end;
              end;
            end;
          end;
          RunNodeList2(1);
        end;
      end;
    end;
  end;
  { Write the text in the active window. }
  procedure DrawFidoMail;
  begin
    MainFlag18Value := ConfFlag33Value;
    WriteAt(23, 0, RepeatChar(FidoFlag6Value, 40));
    FileFlag15Text := FormatTermUtil3(ImpoNumBuffer[ConfFlag46Value].f);
    WriteAt(23, 0, ConfFlag6Ch+' Outbound '+FileFlag15Text+' '+ConfFlag5Ch);
    ColourRect(24, 0, (FileFlag15Value + 34), 0, ConfFlag37Value);
  end;
  { Mark the start of the interval. }
  procedure DrawFidoMailDial(Val23: byte);
  var Temp41: TVariantFieldRec7;
    Val42: byte;
    Val43: byte;
    Val44: byte;
    Idx29: integer;
    Num20: word absolute Idx29;
    Val45: byte;
  begin
    Val44 := 0;
    for ConfNum7Index := 1 to 8 do
    begin
      if (UserBuf34Buffer[ConfNum7Index].f<>0) then
        Temp41.Buf22[ConfNum7Index] := FidoFlag10Buffer[ConfNum7Index].f
      else
        Temp41.Buf22[ConfNum7Index] := 0;
    end;
    Val45 := 8;
    while ((Temp41.Buf22[Val45]=0) and (Val45>1)) do
      dec(Val45);
    Temp41.Val13 := 0;
    Temp41.Val12 := InfoFlag111Value;
    InfoFlag111Value := 1;
    Val42 := 0;
    repeat
      if ((Temp41.Val13>0) and ((Val43<>0) and (((Val42 + 1)<Temp41.Val12) or (Temp41.Val12=0)))) then
      begin
        if (Temp41.Val13=Val45) then
          Idx29 := ModeNum3Index
        else
          Idx29 := ModeNum2Index;
        ShowTermUtil('Dial next system in    ');
        StartClock(8);                                                  { Mark the start of the interval. }
        while ((Num20>ElapsedSecs(8)) and (KeyReady=0)) do
          WriteAt(23, 2, NumberField((Num20 - ElapsedSecs(8)), 3));
        if (KeyReady<>0) then
          LastKeyIndex := ReadKeyCode;
        CloseWindow;
      end;
      inc(Temp41.Val13);
      while ((Temp41.Val13<9) and ((FidoFlag10Buffer[Temp41.Val13].f=0) or (UserBuf34Buffer[Temp41.Val13].f=0))) do
        inc(Temp41.Val13);
      if (Temp41.Val13=9) then
      begin
        Temp41.Val13 := 1;
        while ((Temp41.Val13<9) and ((FidoFlag10Buffer[Temp41.Val13].f=0) or (UserBuf34Buffer[Temp41.Val13].f=0))) do
          inc(Temp41.Val13);
        inc(Val42);
      end;
      if ((Temp41.Val13<9) and (((Val42<Temp41.Val12) or (Temp41.Val12=0)) and ((LastKeyIndex<>27) and (
  Temp41.Buf22[Temp41.Val13]<>0))))
  then
      begin
        FidoBuf11Value := 0;
        Arg3 := Temp41.Val13;
        if (StarFlag21Value<>0) then
        begin
          PDataView(PhonBuf9Ptr)^.Temp2 := PString(@UserBuf34Buffer[Temp41.Val13].f)^;
          PDataView(PhonBuf9Ptr)^.Val2 := UserFlag18Buffer[Temp41.Val13].f;
        end;
        if FidoMailAllocBufferDevice(FidoBuf11Text, PString(@ModeBuf15Buffer[UserFlag18Buffer[Temp41.Val13].f].f)^+
  PString(@UserBuf34Buffer[Temp41.Val13].f)^, PString(
  @UserBuf35Buffer[Temp41.Val13].f)^, 0, 1, 1) then
        begin
          Temp41.Buf22[Temp41.Val13] := 0;
          Val44 := 1;
        end;
        ScanWinPick;
      end;
      Val43 := 0;
      for ConfNum7Index := 1 to 8 do
      begin
        if (Temp41.Buf22[ConfNum7Index]<>0) then
          Val43 := 1;
      end;
    until ((Val43=0) or ((LastKeyIndex=27) or (((Val42>=Temp41.Val12) and (Temp41.Val12<>0)) or ((Val23=1) and (
  Val44<>0)))));
    InfoFlag111Value := Temp41.Val12;
  end;
  { Call Boss settings and help. }
  procedure ShowFidoMailDial;
  begin
    InfoFlag169Value := 0;
    for ConfNum7Index := 2 to 8 do
    begin
      if (UserBuf34Buffer[ConfNum7Index].f<>0) then
        InfoFlag169Value := 1;
    end;
    if (InfoFlag169Value=0) then
    begin
      if (FidoBuf6Value=0) then
      begin
        ShowErrorMessage('No primary Boss defined', 1);
        exit;
      end;
      Arg3 := 1;
      if (StarFlag21Value<>0) then
      begin
        PDataView(PhonBuf9Ptr)^.Temp2 := FidoBuf6Text;
        PDataView(PhonBuf9Ptr)^.Val2 := FidoFlag11Value;
      end;
      FidoBuf11Value := 0;
      FidoMailAllocBufferDevice(FidoBuf11Text, PString(@ModeBuf15Buffer[UserFlag18Buffer[Arg3].f].f)^+PString(
  @UserBuf34Buffer[Arg3].f)^, PString(@UserBuf35Buffer[Arg3].f)^, 0, 1, 1);
    end
    else
    begin
      OpenWindow(10, 2, 63, 13, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value, ' Call Boss ');
      MainFlag18Value := ConfFlag35Value;
      WriteAt(2, 1, 'Auto Dial Connect    One Boss with several numbers ');
      WriteAt(2, 2, 'Auto Dial All        Connect to different Boss''s');
      for ConfNum7Index := 1 to 8 do
      begin
        if (UserBuf34Buffer[ConfNum7Index].f<>0) then
        begin
          WriteColourAt(2, (ConfNum7Index + 2), ConfFlag36Value, PadRight(PString(@UserBuf33Buffer2[ConfNum7Index].f)^,
  21)+PString(@UserBuf34Buffer[ConfNum7Index].f)^);
          if (FidoFlag10Buffer[ConfNum7Index].f<>0) then
            WriteColourAt(1, (ConfNum7Index + 2), ConfFlag37Value, SetuFlag17Ch);
        end;
      end;
      MainFlag18Value := ConfFlag33Value;
      ProcessWindows(21, 1, 21, 10, 179);
      WriteAt(21, 0, ConfFlag3Ch);
      WriteAt(21, 11, ConfFlag4Ch);
      WriteColourAt(2, 11, ConfFlag34Value, ' '+SetuFlag17Ch+' = Auto Dial ');
      WriteColourAt(25, 11, ConfFlag34Value, ' SPACE to toggle autodial ');
      repeat
        SetHelpTopic('POINTSYS.HLP', '^hCall Boss^n');                  { Select help for this screen. }
        HelpBuf4Ptr := @ShowContextHelp;
        ConfFlagValue := 0;
        ConfNum8Index := 0;
        for ConfNum7Index := 1 to 8 do
        begin
          if ((FidoFlag10Buffer[ConfNum7Index].f<>0) and (UserBuf34Buffer[ConfNum7Index].f<>0)) then
            inc(ConfNum8Index);
        end;
        if (ConfNum8Index=0) then
        begin
          ConfFlag9Value := 0;
          ConfFlag10Value := 0;
        end;
        for ConfNum7Index := 1 to 8 do
        begin
          if (UserBuf34Buffer[ConfNum7Index].f=0) then
            ConfFlag8Buffer[(ConfNum7Index + 2)] := 0;
        end;
        ConfFlag2Value := 1;
        ConfNum2Index := 32;
        LastKeyIndex := PickItem(1, 10, InfoFlag168Value, ConfFlag39Value, 1, 20, 0);
        if ((LastKeyIndex=32) and (InfoFlag168Value>2)) then
        begin
          FidoFlag10Buffer2[(InfoFlag168Value - 2)].f := (FidoFlag10Buffer[(InfoFlag168Value - 2)].f=0);
          if (FidoFlag10Buffer[(InfoFlag168Value - 2)].f<>0) then
            WriteColourAt(1, InfoFlag168Value, ConfFlag37Value, SetuFlag17Ch)
          else
            WriteColourAt(1, InfoFlag168Value, ConfFlag35Value, ' ');
        end;
      until ((LastKeyIndex=27) or (LastKeyIndex=13));
      CloseWindow;
      if (LastKeyIndex<>27) then
      begin
        Arg3 := (InfoFlag168Value - 2);
        if (Arg3<=0) then
          DrawFidoMailDial(InfoFlag168Value)
        else
        begin
          if (StarFlag21Value<>0) then
          begin
            PDataView(PhonBuf9Ptr)^.Temp2 := PString(@UserBuf34Buffer[Arg3].f)^;
            PDataView(PhonBuf9Ptr)^.Val2 := UserFlag18Buffer[Arg3].f;
          end;
          FidoBuf11Value := 0;
          FidoMailAllocBufferDevice(FidoBuf11Text, PString(@ModeBuf15Buffer[UserFlag18Buffer[Arg3].f].f)^+PString(
  @UserBuf34Buffer[Arg3].f)^, PString(@UserBuf35Buffer[Arg3].f)^, 0, 1, 1);
        end;
      end;
    end;
  end;
  { Window for Point system. }
  procedure FidoMailAllocBufferSystem;
  var Val20: byte;
    Buf23: array[1..31] of byte;
    Val22: byte absolute Buf23;
  begin
    Val15 := 0;
    if (FileFlag15Value<>0) then
      EmsiLinkWriteLine('CallerID: '+FileFlag15Text);
    WaitTicks(50);
    UpperTermUtilDial(ModeBuf26Text, 0);
    StartClock(6);
    LastKeyIndex := 0;
    repeat
      if (KeyReady<>0) then
        LastKeyIndex := ReadKeyCode;
    until (GetApCom3(DialNum3Index, SwapBytesIndex) or ((ElapsedSecs(6)>60) or (LastKeyIndex=27)));
    if ((ElapsedSecs(6)<=60) and (LastKeyIndex<>27)) then
    begin
      Val22 := 0;
      Val20 := 0;
      if ((not UpperHostModeFax) and (GetApCom3(DialNum3Index, SwapBytesIndex) and RunEmsiLink(Temp11, FidoFlagValue,
  FidoFlag2Value, Val20, FidoNumValue, Val19, Val22, 0))) then
      begin
        XferNumValue := 0;
        TimeFidoMail;
        RunFidoMail;
        XferFlag5Value := 0;
        TermUtilClearBuffer;
        ReportDialogsCarrier2(1);
        if ((FidoFlag4Value<>0) and ((UserBuf45Value<>0) and (not RunExternalProgram('', UserBuf45Text, 0, 0, 1)))) then
          ShowErrorMessage('Error running incoming mail program', 1);
      end;
    end;
  end;
begin
  if ReportLoginMacPassword(3) then
  begin
    if (StarFlag21Value=0) then
      PhoneIOReadBlockPhonebook;
    if ((InfoFlag103Value<>0) and (StarFlag21Value=0)) then
      ShowErrorMessage('The cost-manager requires a phonebook that can be loaded', 1)
    else
    begin
      if (maxavail<30250) then
        ShowErrorMessage('Need more memory for point system', 1)
      else
      begin
        getmem(FidoLongPtr, 5250);                                      { Allocate the work area. }
        Val16 := KeysFlag17Value;
        Val17 := KeysFlag16Value;
        Val18 := KeysFlag15Value;
        OpenWindow(1, 1, ScreenColsValue, (ScreenRowsValue - 1), ConfFlag33Value, ConfFlag35Value, 3, 0, ConfFlag34Value,
  ' Point system ');
        MainFlag18Value := ConfFlag33Value;
        WriteAt(0, 16, '√'+RepeatChar(196, (ScreenColsValue - 2))+'¥');
        for ConfNum7Index := 1 to 15 do
          WriteAt(16, ConfNum7Value, '≥');
        WriteAt(16, 0, ConfFlag3Ch);
        WriteAt(16, 16, '¡');
        for ConfNum7Index := 1 to 15 do
          WriteAt(22, ConfNum7Value, '≥');
        WriteAt(22, 0, ConfFlag3Ch);
        WriteAt(22, 16, '¡');
        DrawFidoMail;
        WriteAt(1, (ScreenRowsValue - 2), PadRight(ConfFlag6Ch+' V Log Passw F1-F12  Alt-F', (ScreenColsValue - 2)));
        WriteAt((ScreenColsValue - 50), (ScreenRowsValue - 2), ' Space abort/redial  (A)dd time, Timeout in     '+
  ConfFlag5Ch);
        ColourRect(2, (ScreenRowsValue - 2), (ScreenColsValue - 3), (ScreenRowsValue - 2), MainFlag9Value);
        PutCellAttr(3, (ScreenRowsValue - 2), InfoFlag9Value);
        PutCellAttr(13, (ScreenRowsValue - 2), InfoFlag9Value);
        ColourRect(15, (ScreenRowsValue - 2), 21, (ScreenRowsValue - 2), InfoFlag9Value);
        ColourRect(23, (ScreenRowsValue - 2), 27, (ScreenRowsValue - 2), InfoFlag9Value);
        ColourRect((ScreenColsValue - 49), (ScreenRowsValue - 2), (ScreenColsValue - 45), (ScreenRowsValue - 2),
  InfoFlag9Value);
        PutCellAttr((ScreenColsValue - 28), (ScreenRowsValue - 2), InfoFlag9Value);
        MainFlag18Value := ConfFlag35Value;
        WriteAt(24, 1, 'Node                     Files        Size     Flags');
        for ConfNum7Index := 1 to 15 do
          WriteAt(2, ConfNum7Value, PString(@ZmodemRequestBuffer[ConfNum7Index].f)^);
        PutCellAttr(2, 1, ConfFlag37Value);
        PutCellAttr(12, 2, ConfFlag37Value);
        PutCellAttr(2, 3, ConfFlag37Value);
        PutCellAttr(7, 4, ConfFlag37Value);
        PutCellAttr(2, 5, ConfFlag37Value);
        PutCellAttr(4, 6, ConfFlag37Value);
        PutCellAttr(2, 7, ConfFlag37Value);
        PutCellAttr(7, 8, ConfFlag37Value);
        PutCellAttr(2, 9, ConfFlag37Value);
        PutCellAttr(11, 10, ConfFlag37Value);
        PutCellAttr(4, 11, ConfFlag37Value);
        PutCellAttr(3, 12, ConfFlag37Value);
        PutCellAttr(5, 13, ConfFlag37Value);
        PutCellAttr(2, 14, ConfFlag37Value);
        PutCellAttr(3, 15, ConfFlag37Value);
        MainFlag18Value := ConfFlag36Value;
        WriteAt(18, 7, YesNo(InfoFlag114Value));
        WriteAt(18, 8, YesNo(InfoFlag115Value));
        SetWindow(3, 18, (ScreenColsValue - 2), (ScreenRowsValue - 2));
        ClearWindow;
        RunNodeList2(1);
        if (Arg<>0) then
        begin
          WaitTicks(100);
          FlushInBuffer(DialNum3Index, SwapBytesIndex);
          TermUtilClearBuffer;
          FidoBuf11Value := 0;
          if (Temp12.Val=0) then
          begin
            if (Arg3=0) then
            begin
              if (InfoFlag168Value=2) then
                DrawFidoMailDial(2)
              else
                DrawFidoMailDial(1);
            end
            else
              FidoMailAllocBufferDevice(FidoBuf11Text, PString(@ModeBuf15Buffer[UserFlag18Buffer[Arg3].f].f)^+PString(
  @UserBuf34Buffer[Arg3].f)^, PString(@UserBuf35Buffer[Arg3].f)^, 0, 1, 1);
          end
          else
          begin
            if RunNodeList3(FidoBuf11Value, InfoFlag170Value, HostBuf5Value, HostBuf6Value, FidoBuf9Value, 0, Arg2,
  ImpoNumBuffer3[ConfFlag46Value].f) then
              FidoMailAllocBufferDevice(FidoBuf11Text, InfoFlag170Text, HostBuf5Text, 0, 0, 0);
          end;
        end
        else
        begin
          repeat
            KeysFlag17Value := 1;
            KeysFlag16Value := 0;
            KeysFlag15Value := 0;
            ConfFlag20Value := 67;
            ConfFlag21Value := 77;
            ConfFlag22Value := 83;
            ConfFlag23Value := 82;
            ConfFlag24Value := 75;
            ConfFlag25Value := 84;
            ConfFlag26Value := 80;
            UIFlag22Value := 65;
            ConfFlag27Value := 90;
            UIFlag23Value := 69;
            UIFlag24Value := 78;
            UIFlag25Value := 72;
            ConfFlag28Value := 76;
            ConfFlag29Value := 73;
            ConfFlag30Value := 88;
            SetHelpTopic('POINTSYS.HLP', '^bAlt-F7^n');                 { Select help for this screen. }
            HelpBuf4Ptr := @ShowContextHelp;
            HelpLongPtr := @TimeTermUtil3;
            RunTermUtil5(StarFlag16Value, StarFlag17Value);
            ConfFlag2Value := 1;
            ConfNum2Index := 339;
            ConfNum3Index := 301;
            UINum10Index := 86;
            UINum11Index := 292;
            UINum12Index := 389;
            UINum13Index := 390;
            FidoNum3Index := 289;
            FidoNum4Index := 87;
            for ConfNum7Index := 0 to 9 do
              ConfNumBuffer[(ConfNum7Index + 10)] := (ConfNum7Index + 315);
            for ConfNum7Index := 0 to 9 do
              ConfNumBuffer[(ConfNum7Index + 20)] := (ConfNum7Index + 350);
            FidoNum5Index := 393;
            FidoBuf5Index := 394;
            LastKeyIndex := PickItem(1, 15, InfoFlag167Value, ConfFlag39Value, 1, 15, 0);
            HelpLongPtr := @GetWinPick;
            MainFlag18Value := ConfFlag36Value;
            if (word(LastKeyIndex)=65535) then
              FidoMailAllocBufferSystem
            else
            begin
              if (LastKeyIndex<>27) then
              begin
                if (LastKeyIndex=301) then
                  ConfirmTermUtil
                else
                begin
                  if (LastKeyIndex<>13) then
                  begin
                    case GetWinPick10(LastKeyIndex) of
                      87:
                      begin
                        if TermUtilFindFile(UserBuf39Text) then
                          FileFlag15Text := InfoFlag71Text+UserBuf39Text
                        else
                          FileFlag15Text := ProgBuf2Text+UserBuf39Text;
                        ReportDialogsEditor(FileFlag15Text);
                      end;
                      289:
                        FileMgrShowHelp(0);
                      339:
                        FidoMailAssignFileEntry;
                      86:
                      begin
                        ReportDialogsList(SetuBuf22Text);
                        LastKeyIndex := 0;
                      end;
                      292:
                        ShellInDirectory(SetuBuf20Text);
                      350..359, 393..394, 315..324, 389..390:
                      begin
                        if (LastKeyWord<=324) then
                          inc(LastKeyIndex, 35)
                        else
                        begin
                          if (LastKeyWord>=393) then
                            dec(LastKeyIndex, 33)
                          else
                          begin
                            if (LastKeyWord>=389) then
                              dec(LastKeyIndex, 29);
                          end;
                        end;
                        if (SetuBuf13Buffer[(LastKeyIndex - 349)].f<>0) then
                        begin
                          if (UpperString(PString(@SetuBuf13Buffer[(LastKeyIndex - 349)].f)^)='@HELP') then
                            ShowContextHelp
                          else
                          begin
                            FileBuf15Value := 0;
                            FidoBuf11Value := 0;
                            NodeFlag9Value := 0;
                            FidoBuf12Value := 0;
                            KeysBuf3Value := 0;
                            if RunExternalProgram('', PString(@SetuBuf13Buffer[(LastKeyIndex - 349)].f)^, 0, 0, 1) then;
                          end;
                        end;
                      end;
                    end;
                    RunNodeList2(1);
                    LastKeyIndex := 0;
                  end
                  else
                  begin
                    case InfoFlag167Value of
                      1:
                        ShowFidoMailDial;
                      2:
                        RunFidoMail2;
                      3:
                        FidoMailFindFileFiles;
                      4:
                        FidoMailFindFileAddress;
                      5:
                      begin
                        FidoMailAssignFileEntry;
                        RunNodeList2(1);
                      end;
                      6:
                        RunFidoMail3;
                      7:
                        ToggleYesNo(18, 7, InfoFlag114Value);
                      8:
                        ToggleYesNo(18, 8, InfoFlag115Value);
                      9:
                        RunFidoMail4;
                      10:
                      begin
                        ShowConfigUser(ConfFlag46Value);
                        DrawFidoMail;
                        RunNodeList2(1);
                      end;
                      11:
                        FidoMailReadBlockMessage;
                      12:
                        RunFidoMail5;
                      13:
                      begin
                        RunExternalProgram('', UserBuf42Text, 0, 0, 1);
                        RunNodeList2(1);
                      end;
                      14:
                      begin
                        RunExternalProgram('', UserBuf43Text, 0, 0, 1);
                        RunNodeList2(1);
                      end;
                      15:
                      begin
                        RunExternalProgram('', UserBuf44Text, 0, 0, 1);
                        RunNodeList2(1);
                      end;
                    end;
                    LastKeyIndex := 0;
                  end;
                end;
              end;
            end;
          until ((LastKeyIndex=27) or ((word(LastKeyIndex)=65535) or (LastKeyIndex=301)));
        end;
        UserFlag20Value := 0;
        CloseWindow;
        TermUtilClearBuffer;
        FlushInBuffer(DialNum3Index, SwapBytesIndex);
        freemem(FidoLongPtr, 5250);                                     { Return the work area to the heap. }
        KeysFlag17Value := Val16;
        KeysFlag16Value := Val17;
        KeysFlag15Value := Val18;
      end;
    end;
  end;
end;
end.
