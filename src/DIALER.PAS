{ Dialling and connection status. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit Dialer;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure TimeDialer(Arg: integer);
procedure DialerReadDateFile(Arg: integer);
procedure RunDialer(Arg: integer);
procedure ShowDialerCall(Arg: integer);
procedure DialerFindFileNumber;
implementation
uses RegInfo, TermMain, TermHelp, Dialogs, TermUtil, PhoneBk, LoginMac, ApCom, PhoneIO, WinPick, KeyInput, TaskEnv,
  Windows, MenuFmt, StrUtil, OpCrt;
type
  NlB=function(Arg2: longint): byte;
  TBlock13=record case byte of 0: (f: byte); 1: (x: array[1..13] of byte) end;
  TBlock190=record case byte of 0: (f: byte); 1: (x: array[1..190] of byte) end;
  TBlock1902=record case byte of 0: (f: integer); 1: (x: array[1..190] of byte) end;
  TBlock21=record case byte of 0: (f: byte); 1: (x: array[1..21] of byte) end;
  TBlock26=record case byte of 0: (f: byte); 1: (x: array[1..26] of byte) end;
  TBlock29=record case byte of 0: (f: byte); 1: (x: array[1..29] of byte) end;
  TBlock31=record case byte of 0: (f: byte); 1: (x: array[1..31] of byte) end;
  TBlock46=record case byte of 0: (f: byte); 1: (x: array[1..46] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Filler: array[1..2] of byte; Temp: string);
    1: (Filler2: array[1..2] of byte; Val: byte);
    2: (Filler3: array[1..2] of byte; Temp2: TStr30);
    3: (Filler4: array[1..33] of byte; Temp3: string);
    4: (Filler5: array[1..33] of byte; Val2: byte);
    5: (Filler6: array[1..33] of byte; Temp4: TStr24);
    6: (Filler7: array[1..58] of byte; Val3: byte);
    7: (Filler8: array[1..59] of byte; Total: longint);
    8: (Filler9: array[1..66] of byte; Val4: byte);
    9: (Filler10: array[1..66] of byte; Temp5: string);
    10: (Filler11: array[1..75] of byte; Val5: byte);
    11: (Filler12: array[1..76] of byte; Val6: byte);
    12: (Filler13: array[1..77] of byte; Val7: byte);
    13: (Filler14: array[1..78] of byte; Temp6: string);
    14: (Filler15: array[1..78] of byte; Val8: byte);
    15: (Filler16: array[1..103] of byte; Idx: integer);
    16: (Filler17: array[1..105] of byte; Idx2: integer);
    17: (Filler18: array[1..107] of byte; Val9: byte);
    18: (Filler19: array[1..108] of byte; Temp7: string);
    19: (Filler20: array[1..149] of byte; Temp8: string);
    20: (Filler21: array[1..190] of byte; Val10: byte);
    21: (Filler22: array[1..191] of byte; Val11: byte);
    22: (Filler23: array[1..192] of byte; Temp9: string);
    23: (Filler24: array[1..201] of byte; Temp10: string);
    24: (Filler25: array[1..201] of byte; Val12: byte);
    25: (Filler26: array[1..219] of byte; Val13: byte);
    26: (Filler27: array[1..221] of byte; Val14: byte);
    27: (Filler28: array[1..223] of byte; Idx3: integer);
    28: (Filler29: array[1..225] of byte; Num7: word);
    29: (Filler30: array[1..227] of byte; Num8: word);
    30: (Filler31: array[1..227] of byte; Idx4: integer);
    31: (Filler32: array[1..229] of byte; Total2: longint);
    32: (Filler33: array[1..233] of byte; Total3: longint);
    33: (Filler34: array[1..237] of byte; Total4: longint);
    34: (Filler35: array[1..241] of byte; Total5: longint) end;
  PInteger=^integer;
  PString=^string;
  PDataView=^TDataView;
var
  UILong2View: NlB absolute UILong2;
  PortBuf4Buffer: array[0..5039] of TBlock13 absolute PortBuf4;
  UserBuf24Buffer: array[0..343] of TBlock190 absolute UserBuf24;
  UserBuf26Buffer: array[0..343] of TBlock190 absolute UserBuf26;
  ImpoNumBuffer3: array[0..343] of TBlock1902 absolute ImpoNum;
  StarFlag6Buffer: array[0..65519] of byte absolute StarFlag6;
  FileFlag16Buffer: array[0..65519] of byte absolute FileFlag16;
  ModeBuf21Buffer2: array[0..3119] of TBlock21 absolute ModeBuf21;
  ConfBuf7Buffer: array[0..2519] of TBlock26 absolute ConfBuf7;
  UserBuf38Buffer: array[0..2519] of TBlock26 absolute UserBuf38;
  UserBuf39Buffer: array[0..2519] of TBlock26 absolute UserBuf39;
  InfoBuf131Buffer2: array[0..2258] of TBlock29 absolute InfoBuf131;
  ModeBuf15Buffer: array[0..2112] of TBlock31 absolute ModeBuf15;
  UserBuf37Buffer2: array[0..1423] of TBlock46 absolute UserBuf37;
  UserBuf37Buffer: array[0..1423] of TStr45 absolute UserBuf37;
  ConfFlag7Buffer: array[0..16379] of longint absolute ConfFlag7;
  PhonBuf9Buffer: array[0..16379] of pointer absolute PhonBuf9;
  UtilFlag4Value: byte absolute UtilFlag4;
  HelpFlagValue: byte absolute HelpFlag;
  Val15: byte absolute FileMode;
  UtilBuf6Value: byte absolute UtilBuf6;
  DialFlag11Value: byte absolute DialFlag11;
  KeysFlag8Value: byte absolute KeysFlag8;
  UIFlag18Value: byte absolute UIFlag18;
  ConfFlag20Value: byte absolute ConfFlag20;
  ConfFlag21Value: byte absolute ConfFlag21;
  ScreenColsValue: byte absolute ScreenCols;
  CentreColValue: byte absolute CentreCol;
  ScreenRowsValue: byte absolute ScreenRows;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  ConfFlag39Value: byte absolute ConfFlag39;
  InfoBuf13Value: byte absolute InfoBuf13;
  InfoFlag35Value: byte absolute InfoFlag35;
  InfoFlag48Value: byte absolute InfoFlag48;
  InfoFlag51Value: byte absolute InfoFlag51;
  InfoFlag52Value: byte absolute InfoFlag52;
  InfoFlag57Value: byte absolute InfoFlag57;
  InfoFlag61Value: byte absolute InfoFlag61;
  SetuFlag27Value: byte absolute SetuFlag27;
  ModeFlag4Value: byte absolute ModeFlag4;
  UIFlag36Value: byte absolute UIFlag36;
  KeysFlag12Value: byte absolute KeysFlag12;
  InfoFlag103Value: byte absolute InfoFlag103;
  InfoFlag104Value: byte absolute InfoFlag104;
  InfoFlag105Value: byte absolute InfoFlag105;
  UserFlag16Value: byte absolute UserFlag16;
  ConfFlag46Value: byte absolute ConfFlag46;
  InfoFlag107Value: byte absolute InfoFlag107;
  HelpBuf8Value: byte absolute HelpBuf8;
  MainNum2Value: byte absolute MainNum2;
  ConfNum7Value: byte absolute ConfNum7;
  UIBuf12Value: byte absolute UIBuf12;
  ConfFlag48Value: byte absolute ConfFlag48;
  StarFlag16Value: byte absolute StarFlag16;
  StarFlag17Value: byte absolute StarFlag17;
  RegFFlag2Value: byte absolute RegFFlag2;
  InfoFlag169Value: byte absolute InfoFlag169;
  NodeNum2Value: byte absolute NodeNum2;
  FileFlag15Value: byte absolute FileFlag15;
  UIFlag43Value: byte absolute UIFlag43;
  FileFlag16Value: byte absolute FileFlag16;
  NodeFlag9Value: byte absolute NodeFlag9;
  FidoBuf12Value: byte absolute FidoBuf12;
  KeysFlag18Value: byte absolute KeysFlag18;
  DialFlag37Value: byte absolute DialFlag37;
  KeysFlag21Value: byte absolute KeysFlag21;
  DialFlag39Value: byte absolute DialFlag39;
  DialFlag40Value: byte absolute DialFlag40;
  DialFlag41Value: byte absolute DialFlag41;
  DialFlag42Value: byte absolute DialFlag42;
  DialFlag44Value: byte absolute DialFlag44;
  ConfFlag52Value: byte absolute ConfFlag52;
  DialFlag45Value: byte absolute DialFlag45;
  DialNum15Value: byte absolute DialNum15;
  UtilFlag29Value: byte absolute UtilFlag29;
  MainFlag16Value: byte absolute MainFlag16;
  UtilFlag30Value: byte absolute UtilFlag30;
  MainFlag18Value: byte absolute MainFlag18;
  ConfFlag3Ch: char absolute ConfFlag3;
  ConfFlag4Ch: char absolute ConfFlag4;
  ConfFlag5Ch: char absolute ConfFlag5;
  ConfFlag6Ch: char absolute ConfFlag6;
  RegFFlag2Ch: char absolute RegFFlag2;
  LastKeyIndex: integer absolute LastKey;
  SwapBytesIndex: integer absolute SwapBytes;
  DialNum3Index: integer absolute DialNum3;
  DialNum5Index: integer absolute DialNum5;
  PhonNum6Index: integer absolute PhonNum6;
  PhonNum7Index: integer absolute PhonNum7;
  ModeNumIndex: integer absolute ModeNum;
  UserNum3Index: integer absolute UserNum3;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UILong4Index: integer absolute UILong4;
  UINum17Index: integer absolute UINum17;
  EmsiFlagIndex: integer absolute EmsiFlag;
  KeysNum4Index: integer absolute KeysNum4;
  FidoNum7Index: integer absolute FidoNum7;
  StarNum7Index: integer absolute StarNum7;
  FidoNum8Index: integer absolute FidoNum8;
  FidoNum9Index: integer absolute FidoNum9;
  FidoNum10Index: integer absolute FidoNum10;
  FidoNum11Index: integer absolute FidoNum11;
  DosStatus: integer absolute DosError;                           { DOS result code }
  SwapBytesCount: longint absolute SwapBytes;
  CallLong2Count: longint absolute CallLong2;
  UserLong2Count: longint absolute UserLong2;
  UserLong3Count: longint absolute UserLong3;
  StarLong6Count: longint absolute StarLong6;
  HostNum2Count: longint absolute HostNum2;
  StarLong7Count: longint absolute StarLong7;
  StarLong8Count: longint absolute StarLong8;
  StarLong9Count: longint absolute StarLong9;
  ConfLong2Count: longint absolute ConfLong2;
  ConfLong3Count: longint absolute ConfLong3;
  KeysFlag8Flag: boolean absolute KeysFlag8;
  NodeNum2Flag: boolean absolute NodeNum2;
  HelpBuf4Ptr: pointer absolute HelpBuf4;
  PhonBuf9Ptr: pointer absolute PhonBuf9;
  UIBuf13View: TStr12 absolute UIBuf13;
  StarFlag6Text: string absolute StarFlag6;
  UtilBuf7Text: string absolute UtilBuf7;
  UtilBuf8Text: string absolute UtilBuf8;
  NodeBufText: string absolute NodeBuf;
  UtilBuf9Text: string absolute UtilBuf9;
  ModeBuf15Text: string absolute ModeBuf15;
  ModeBuf23Text: string absolute ModeBuf23;
  ModeBuf25Text: string absolute ModeBuf25;
  ModeBuf27Text: string absolute ModeBuf27;
  ModeBuf28Text: string absolute ModeBuf28;
  SetuBuf20Text: string absolute SetuBuf20;
  StarBuf6View: TStr79 absolute StarBuf6;
  NodeFlag9View: TStr79 absolute NodeFlag9;
  FidoBuf12View: TStr79 absolute FidoBuf12;
  SetuBuf28Text: string absolute SetuBuf28;
  UIBuf12View: TStr8 absolute UIBuf12;
  UtilBuf18View: TStr8 absolute UtilBuf18;
  UserBuf32Text: string absolute UserBuf32;
  UIBuf12Text: string absolute UIBuf12;
  StarBuf6Text: string absolute StarBuf6;
  FileFlag15Text: string absolute FileFlag15;
  FileFlag16Text: string absolute FileFlag16;
  NodeFlag9Text: string absolute NodeFlag9;
  FidoBuf12Text: string absolute FidoBuf12;
  DialBuf39File: text absolute DialBuf39;
  LastKeyWord: word absolute LastKey;
  DialNum5Word: word absolute DialNum5;
  PhonNum6Word: word absolute PhonNum6;
  ModeNum2Word: word absolute ModeNum2;
  ModeNum3Word: word absolute ModeNum3;
  UserNum3Word: word absolute UserNum3;
  ConfNum7Word: word absolute ConfNum7;
  ConfNum8Word: word absolute ConfNum8;
  UILong4Word: word absolute UILong4;
  EmsiFlagWord: word absolute EmsiFlag;
  KeysNum4Word: word absolute KeysNum4;
  ConfBuf11View: TByteArray43 absolute ConfBuf11;
  FidoNum8View: TByteArray8 absolute FidoNum8;
{$F+}
procedure UpperDialer(Arg: integer); forward;
procedure ConfirmDialerSystem(Arg: integer); forward;
{ Read the system date. }
procedure DialerReadDateFile(Arg: integer);
var Num9: word;
  Num10: word;
  Num11: word;
  Num12: word;
  Temp11: string;
  Buf2: array[0..32759] of byte absolute Temp11;
begin
  StarLong9Count := 0;
  StarLong8Count := 0;
  if ((InfoFlag103Value<>0) and (PortBuf4Buffer[UtilFlag29Value].f<>0)) then
  begin
    if TermUtilAssignFile(PString(@PortBuf4Buffer[UtilFlag29Value].f)^) then
    begin
      FileFlag16Text := TrimChars(PString(@ModeBuf15Buffer[PDataView(PhonBuf9Buffer[Arg])^.Val7].f)^, [32, 45]);
      ConfNum7Index := FileFlag16Value;
      while ((ConfNum7Word>0) and ((FileFlag16Buffer[ConfNum7Index]<>32) and (FileFlag16Buffer[ConfNum7Index] in
  [48..57]))) do
        dec(ConfNum7Index);
      delete(FileFlag16Text, 1, ConfNum7Index);
      FileFlag16Text := FileFlag16Text+TrimChars(PDataView(PhonBuf9Buffer[Arg])^.Temp3, [32, 45]);
      InfoFlag169Value := 0;
      ConfFlag48Value := MenuFmtReadDate2;
      if (ConfFlag48Value=0) then
        ConfFlag48Value := 7;
      while ((not eof(DialBuf39File)) and (InfoFlag169Value=0)) do
      begin
        readln(DialBuf39File, FileFlag15Text);
        FileFlag15Text := UpperString(FileFlag15Text);
        if ((FileFlag15Value<>0) and ((UIFlag43Value<>37) and ((WordAt(FileFlag15Text, 4)<>'') and ((pos(TrimChars(WordAt(
  ReplaceChars(FileFlag15Text,
  [95], 32), 1), [32, 45]), FileFlag16Text)=1) or (WordAt(FileFlag15Text, 1)='ALL'))))) then
        begin
          Temp11 := WordAt(FileFlag15Text, 2);
          getdate(Num9, Num10, Num11, Num12);                           { Read the system date. }
          if ((Buf2[ConfFlag48Value] in [88, 120]) or ((copy(Temp11, 1, 3)='DT:') and ((Num11=StrUtilParseNumber(copy(
  Temp11, 4, 2))) and (Num10=
  StrUtilParseNumber(copy(Temp11, 6, 2)))))) then
          begin
            Temp11 := WordAt(FileFlag15Text, 3);
            EmsiFlagIndex := ((StrUtilParseNumber(copy(Temp11, 1, 2)) * 60) + StrUtilParseNumber(copy(Temp11, 4, 2)));
            KeysNum4Index := ((StrUtilParseNumber(copy(Temp11, 7, 2)) * 60) + StrUtilParseNumber(copy(Temp11, 10, 2)));
            if (EmsiFlagWord>KeysNum4Word) then
              KeysNum4Index := (KeysNum4Index + 1440);
            if (MenuFmtReadTime4<EmsiFlagWord) then
              UILong4Word := (MenuFmtReadTime4 + 1440)
            else
              UILong4Word := MenuFmtReadTime4;
            if ((UILong4Word>=EmsiFlagWord) and (UILong4Word<=KeysNum4Word)) then
            begin
              StarLong9Count := StrUtilParseNumber(WordAt(FileFlag15Text, 4));
              StarLong8Count := StrUtilParseNumber(WordAt(FileFlag15Text, 5));
              FileFlag15Text := 'Costs ';
              if (StarLong8Count<>0) then
                FileFlag15Text := FileFlag15Text+', start '+UserBuf32Text+' '+StrUtilDeleteText4(StarLong8Count)+' ';
              if (UserNum3Index=0) then
                FileFlag15Text := FileFlag15Text+UserBuf32Text+' '+StrUtilDeleteText4(StarLong9Count)+' / minute'
              else
                FileFlag15Text := FileFlag15Text+' Period '+LongStr(StarLong9Count)+' seconds / '+StrUtilDeleteText4(
  UserNum3Word);
              FileFlag16Text := FileFlag15Text;
              if (InfoFlag104Value<>0) then
                ShowErrorMessage(FileFlag15Text, 1);
              InfoFlag169Value := 1;
            end;
          end;
        end;
      end;
      close(DialBuf39File);
      UINum17Index := ioresult;
      if (InfoFlag169Value=0) then
        ShowErrorMessage('Unknown cost', 1);
    end
    else
      ShowErrorMessage('Cost file not found', 1);
    ScanWinPick;
  end;
  if GetApCom3(DialNum3Index, SwapBytesIndex) then
    SetLoginMac;
end;
{ Fold the text to upper case. }
procedure UpperDialer(Arg: integer);
begin
  if ((UtilFlag30Value=0) and ((ConfLong2Count<>ConfLong3Count) and ((ConfLong3Count=1200) or ((ConfLong3Count=2400) or ((
  ConfLong3Count=4800) or ((ConfLong3Count=9600) or (ConfLong3Count=
  19200))))))) then
  begin
    UpperTermUtilDial(ModeBuf27Text, 0);
    ConfLong2Count := ConfLong3Count;
    ReportTermUtilAddress;
    UpperTermUtilDial(ModeBuf28Text, 0);
  end;
  DialFlag39Value := PDataView(PhonBuf9Buffer[Arg])^.Val11;
  PDataView(PhonBuf9Buffer[Arg])^.Idx3 := StarNum7Index;
  PDataView(PhonBuf9Buffer[Arg])^.Num7 := MenuFmtReadTime4;
  DialNum15Value := PDataView(PhonBuf9Buffer[Arg])^.Val10;
  DialFlag45Value := 0;
  PInteger(PhonBuf9Buffer[Arg])^ := 0;
  if ((InfoFlag61Value<>0) and (PDataView(PhonBuf9Buffer[Arg])^.Val>5)) then
  begin
    for ConfNum7Word := 1 to PhonNum6Word do
    begin
      if (pos(UpperString(copy(PDataView(PhonBuf9Buffer[Arg])^.Temp, 1, 6)), UpperString(PDataView(
  PhonBuf9Buffer[ConfNum7Index])^.Temp))<>0) then
        PInteger(PhonBuf9Buffer[ConfNum7Index])^ := 0;
    end;
  end;
  DialFlag41Value := 0;
  DialFlag42Value := 0;
  DialFlag44Value := 0;
  DialFlag37Value := KeysFlag12Value;
  FidoNum7Index := Arg;
  if (DialFlag40Value<>PDataView(PhonBuf9Buffer[Arg])^.Val5) then
  begin
    DialFlag40Value := PDataView(PhonBuf9Buffer[Arg])^.Val5;
    ReportTermUtil(PDataView(PhonBuf9Buffer[Arg])^.Val5);
    if (PDataView(PhonBuf9Buffer[Arg])^.Val4=0) then
      TermUtilAssignFile4(PString(@InfoBuf131Buffer2[DialFlag40Value].f)^);
  end;
  if (PDataView(PhonBuf9Buffer[Arg])^.Val4<>0) then
    TermUtilAssignFile4(PDataView(PhonBuf9Buffer[Arg])^.Temp5);
  UIFlag36Value := PDataView(PhonBuf9Buffer[Arg])^.Val9;
  UtilFlag4Value := PDataView(PhonBuf9Buffer[Arg])^.Val14;
  KeysFlag21Value := PDataView(PhonBuf9Buffer[Arg])^.Val13;
  UIBuf13View := PDataView(PhonBuf9Buffer[Arg])^.Temp9;
  TermUtilReadBlock;
  DialerReadDateFile(Arg);
  if (MainNum2Value<>0) then
    TermUtilAssignFileCapture(0);
  if (PDataView(PhonBuf9Buffer[Arg])^.Val12<>0) then
  begin
    UtilBuf18View := PDataView(PhonBuf9Buffer[Arg])^.Temp10;
    if (KeysFlag18Value<>0) then
      TermUtilAssignFileCapture(0);
  end
  else
    UtilBuf18View := SetuBuf28Text;
end;
{ Mark the start of the interval. }
procedure ConfirmDialerSystem(Arg: integer);
var Val16: byte;
  Temp12: TStr79;
  Temp13: string absolute Temp12;
  Val17: byte;
begin
  UIFlag18Value := 0;
  if (PDataView(PhonBuf9Buffer[Arg])^.Val3<>255) then
  begin
    if (PDataView(PhonBuf9Buffer[Arg])^.Val3=0) then
      Val16 := InfoBuf13Value
    else
      Val16 := PDataView(PhonBuf9Buffer[Arg])^.Val3;
    if (MainFlag16Value<>Val16) then
    begin
      RunTermUtil6;
      SetTermUtil9(Val16);
      ReportTermUtilAddress;
      ReportDialogsCarrier3(0, ModeFlag4Value);
      WaitTicks(150);
      TermUtilClearBuffer;
    end
    else
    begin
      SetTermUtil9(Val16);
      ReportTermUtilAddress;
    end;
    ConfLong3Count := ConfLong2Count;
  end;
  UtilBuf6Value := 0;
  RunTermUtil5(StarFlag16Value, StarFlag17Value);
  Val17 := 1;
  if ((UserLong3Count>0) and (StarLong6Count>UserLong3Count)) then
  begin
    TimeTermUtil('Maximum costs was exceeded, you have used '+StrUtilDeleteText4(StarLong6Count), 40, 1);
    if (ConfirmChoice('Reset costs used today ?', 0, 0)<>0) then
      StarLong6Count := 0;
    Val17 := ConfirmChoice('Would you like spend more money anyway ?', 0, 0);
  end;
  ConfNum7Index := PDataView(PhonBuf9Buffer[Arg])^.Idx;
  ConfNum8Index := PDataView(PhonBuf9Buffer[Arg])^.Idx2;
  if (ConfNum7Word>ConfNum8Word) then
    ConfNum8Index := (ConfNum8Index + 1440);
  UILong4Word := MenuFmtReadTime4;
  if (UILong4Word<ConfNum7Word) then
    UILong4Index := (UILong4Index + 1440);
  if ((UILong4Word>ConfNum8Word) or (UILong4Word<ConfNum7Word)) then
  begin
    Val17 := ConfirmChoice('System is closed or person not available, call anyway', 0, 0);
    if (Val17=0) then
    begin
      if (DialNum5Index<=0) then
        LastKeyIndex := 27
      else
      begin
        PInteger(PhonBuf9Buffer[Arg])^ := 0;
        dec(DialNum5Index);
        if (DialNum5Index=0) then
          LastKeyIndex := 27
        else
          LastKeyIndex := 32;
      end;
    end;
  end;
  if (Val17<>0) then
  begin
    Temp12 := PString(@ModeBuf15Buffer[PDataView(PhonBuf9Buffer[Arg])^.Val7].f)^+PDataView(PhonBuf9Buffer[Arg])^.Temp3+
  PString(@ConfBuf7Buffer[PDataView(PhonBuf9Buffer[Arg])^.Val6].f)^;
    WaitTicks(12);
    TermUtilClearBuffer;
    WaitTicks(12);
    UpperTermUtilDial(Temp13, 0);
  end;
  StartClock(1);                                                        { Mark the start of the interval. }
end;
{ Mark the start of the interval. }
procedure TimeDialer(Arg: integer);
begin
  InfoFlag169Value := 0;
  while (InfoFlag169Value=0) do
  begin
    StartClock(6);
    MainFlag18Value := ConfFlag36Value;
    while (TermUtilCopyData(RegFFlag2Value) and (ElapsedSecs(6)<4)) do
    begin
      {$I+}write(RegFFlag2Ch); {$I-}
    end;
    ConfNum8Index := pos(ModeBuf15Text, UpperString(StarFlag6Text));
    if (ConfNum8Index<>0) then
    begin
      UILong4Index := ConfNum8Index;
      while ((UILong4Word<256) and (StarFlag6Buffer[UILong4Index]<>13)) do
        inc(UILong4Index);
      if ((UILong4Word<256) and (StarFlag6Buffer[UILong4Index]=13)) then
      begin
        StarBuf6View := copy(StarFlag6Text, ConfNum8Index, (UILong4Index - ConfNum8Index));
        UILong4Index := 19;
        while ((UILong4Word>=1) and (InfoFlag169Value=0)) do
        begin
          if (pos(LongStr(ConfFlag7Buffer[UILong4Index]), StarBuf6Text)<>0) then
          begin
            ConfLong3Count := ConfFlag7Buffer[UILong4Index];
            if (InfoFlag48Value<>0) then
              PDataView(PhonBuf9Buffer[Arg])^.Total := ConfLong3Count;
            InfoFlag169Value := 1;
          end;
          dec(UILong4Index);
        end;
        InfoFlag169Value := 1;
        if (ConfLong3Count=0) then
        begin
          ConfLong3Count := ConfLong2Count;
          InfoFlag169Value := 1;
        end;
      end;
    end;
    if (ElapsedSecs(7)>=3) then
      InfoFlag169Value := 1;
  end;
end;
{ Call the dialling state. }
procedure RunDialer(Arg: integer);
var Idx5: integer;
  Idx6: integer;
  Val18: byte absolute Idx6;
  Num10: word absolute Idx6;
  Idx7: integer;
  Val19: byte absolute Idx7;
  Num12: word;
  Idx8: integer absolute Num12;
  Idx9: integer;
  Num13: word absolute Idx9;
  Val20: byte;
  Val21: byte;
  Idx10: integer;
  Num14: word absolute Idx10;
  Val22: byte;
  { Window for AutoDialer. }
  procedure ShowDialerCarrier;
  var Idx11: integer;
    Num15: word absolute Idx11;
  begin
    MainFlag18Value := ConfFlag36Value;
    if (DialNum5Index<=0) then
      Idx11 := 1
    else
      Idx11 := DialNum5Index;
    WriteAt(57, 1, NumberField(Num15, 3));
    WriteAt(47, 2, LongStr(Num12));
    WriteAt(17, 2, MenuFmtReadDate+' '+MenuFmtReadTime3);
    WriteAt(17, 4, PadRight(PDataView(PhonBuf9Buffer[Idx5])^.Temp, 30));
    WriteAt(17, 5, PadRight(PString(@UserBuf24Buffer[PDataView(PhonBuf9Buffer[Idx5])^.Val9].f)^, 30));
    WriteAt(17, 6, PadRight(PDataView(PhonBuf9Buffer[Idx5])^.Temp3, 25));
    WriteAt(17, 7, PadRight(PDataView(PhonBuf9Buffer[Idx5])^.Temp7, 40));
    WriteAt(17, 8, PadRight(PDataView(PhonBuf9Buffer[Idx5])^.Temp8, 40));
    if (PDataView(PhonBuf9Buffer[Idx5])^.Val8<>0) then
      FileFlag15Text := GetTermUtil4(PDataView(PhonBuf9Buffer[Idx5])^.Temp6)
    else
      FileFlag15Text := 'Default user password ('+GetTermUtil4(PString(@UserBuf26Buffer[PDataView(
  PhonBuf9Buffer[Idx5])^.Val9].f)^)+')';
    WriteAt(17, 9, PadRight(FileFlag15Text, 50));
    WriteAt(34, 10, NumberField(PDataView(PhonBuf9Buffer[Idx5])^.Num8, 5));
    WriteAt(62, 10, NumberField(PDataView(PhonBuf9Buffer[Idx5])^.Total, 6));
    WriteAt(31, 11, NumberField(PDataView(PhonBuf9Buffer[Idx5])^.Total4, 8));
    WriteAt(60, 11, NumberField(PDataView(PhonBuf9Buffer[Idx5])^.Total3, 8));
    WriteAt(30, 12, PadTermUtil(PDataView(PhonBuf9Buffer[Idx5])^.Total2));
    WriteAt(60, 12, StrUtilDeleteText4(PDataView(PhonBuf9Buffer[Idx5])^.Total5));
    ProcessWindows2(2, 18, 78, (ScreenRowsValue - 3), ConfFlag36Value, 32);
    MoveCursor(1, 1);
  end;
begin
  if (SetuFlag27Value<>0) then
    PhoneIOWriteBlockPhonebook(1);
  SetTermUtil(0);
  InfoFlag169Value := 1;
  if GetApCom3(DialNum3Index, SwapBytesIndex) then
  begin
    InfoFlag169Value := ConfirmChoice('Carrier Detect is high, hangup ?', 0, 0);
    if (InfoFlag169Value<>0) then
    begin
      ReportDialogsCarrier2(0);
      FlushInBuffer(DialNum3Index, SwapBytesIndex);
      WaitTicks(25);
    end
    else
      ShowErrorMessage('Can''t call while carrier detected, aborting', 1);
  end;
  if (InfoFlag169Value<>0) then
  begin
    SetHelpTopic('PHONEBOO.HLP', '^bD^n');                              { Select help for this screen. }
    DialFlag11Value := 0;
    KeysFlag8Flag := GetApCom3(DialNum3Index, SwapBytesIndex);
    Val21 := KeysFlag21Value;
    KeysFlag21Value := 0;
    OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), (ScreenRowsValue - 1), ConfFlag33Value, ConfFlag35Value,
  3, 0, ConfFlag34Value, ' AutoDialer ');
    RunWindows4;
    MainFlag18Value := ConfFlag33Value;
    WriteAt(0, 3, 'У'+RepeatChar(196, 78)+'Д');
    WriteAt(0, 15, 'У'+RepeatChar(196, 78)+'Д');
    WriteAt(0, 17, 'У'+RepeatChar(196, 78)+'Д');
    WriteAt(15, 0, ConfFlag3Ch);
    for Idx6 := 1 to 14 do
      WriteAt(15, Val18, 'Г');
    WriteAt(15, 3, 'Х');
    WriteAt(15, 15, 'С');
    WriteAt(70, (ScreenRowsValue - 2), ConfFlag6Ch+' Modem '+ConfFlag5Ch);
    ColourRect(71, (ScreenRowsValue - 2), 77, (ScreenRowsValue - 2), ConfFlag34Value);
    WriteAt(1, (ScreenRowsValue - 2), ConfFlag6Ch+' Alt-J DOS '+ConfFlag5Ch);
    ColourRect(2, (ScreenRowsValue - 2), 12, (ScreenRowsValue - 2), ConfFlag34Value);
    MainFlag18Value := ConfFlag35Value;
    WriteAt(2, 1, 'Dial start');
    WriteAt(42, 1, 'Entries tagged');
    WriteAt(2, 2, 'Attempt');
    WriteAt(42, 2, 'Try #');
    WriteAt(70, 2, 'seconds');
    WriteAt(2, 4, 'System');
    WriteAt(2, 5, 'Username');
    WriteAt(2, 6, 'Phone');
    WriteAt(2, 7, 'Comment 1');
    WriteAt(2, 8, 'Comment 2');
    WriteAt(2, 9, 'Password');
    WriteAt(17, 10, 'Connects                  Baud');
    WriteAt(17, 11, 'Download kb               Upload kb');
    WriteAt(17, 12, 'Time used                 Costs      '+UserBuf32Text);
    WriteAt(2, 13, 'Last attempt');
    WriteAt(2, 14, 'Next system');
    WriteAt(2, 16, 'Add 15 sec.  Untag  Edit  Retry  Space=cycle');
    PutCellAttr(2, 16, ConfFlag37Value);
    PutCellAttr(15, 16, ConfFlag37Value);
    PutCellAttr(22, 16, ConfFlag37Value);
    PutCellAttr(28, 16, ConfFlag37Value);
    ColourRect(35, 16, 39, 16, ConfFlag37Value);
    if (InfoFlag57Value<>0) then
    begin
      WriteAt(48, 16, 'ESC=abort  Return=hangup/abort');
      ColourRect(48, 16, 50, 16, ConfFlag37Value);
      ColourRect(59, 16, 64, 16, ConfFlag37Value);
    end
    else
    begin
      WriteAt(48, 16, 'Return=abort  ESC=hangup/abort');
      ColourRect(48, 16, 53, 16, ConfFlag37Value);
      ColourRect(62, 16, 64, 16, ConfFlag37Value);
    end;
    MainFlag18Value := ConfFlag36Value;
    WriteAt(17, 1, MenuFmtReadDate+' '+MenuFmtReadTime3);
    Idx8 := 0;
    StartClock(5);                                                      { Mark the start of the interval. }
    if (Arg=0) then
    begin
      Idx9 := 0;
      DialNum5Word := 65535;
    end
    else
    begin
      DialNum5Index := 0;
      for Num10 := 1 to PhonNum6Word do
      begin
        if ((PInteger(PhonBuf9Buffer[Idx6])^<>0) and (PDataView(PhonBuf9Buffer[Idx6])^.Val2<>0)) then
          inc(DialNum5Index);
      end;
      if (DialNum5Index=0) then
      begin
        Idx9 := PhonNum7Index;
        DialNum5Word := 65535;
      end
      else
      begin
        Idx9 := 1;
        while ((PInteger(PhonBuf9Buffer[Idx9])^=0) or (PDataView(PhonBuf9Buffer[Idx9])^.Val2=0)) do
          inc(Idx9);
      end;
    end;
    TermUtilClearBuffer;
    UpperTermUtilDial(ModeBuf25Text, 0);
    TermUtilClearBuffer;
    repeat
      LastKeyIndex := 0;
      Idx10 := ModeNumIndex;
      Val22 := 0;
      Idx5 := Idx9;
      StartClock(8);                                                    { Mark the start of the interval. }
      inc(Idx8);
      ShowDialerCarrier;
      ConfirmDialerSystem(Idx5);
      if (DialNum5Index>0) then
      begin
        inc(Idx9);
        while (((PInteger(PhonBuf9Buffer[Idx9])^=0) or (PDataView(PhonBuf9Buffer[Idx9])^.Val2=0)) and (longint(Num13)<=
  PhonNum6Index)) do
          inc(Idx9);
        if (longint(Num13)>PhonNum6Index) then
        begin
          Idx9 := 1;
          while ((PInteger(PhonBuf9Buffer[Idx9])^=0) or (PDataView(PhonBuf9Buffer[Idx9])^.Val2=0)) do
            inc(Idx9);
          if (ModeNum3Word>0) then
            Val22 := 1;
        end;
        if (longint(Num13)<=PhonNum6Index) then
          WriteAt(17, 14, PadRight(PDataView(PhonBuf9Buffer[Idx9])^.Temp, 30));
      end
      else
        Val22 := 1;
      WriteColourAt(54, 2, ConfFlag35Value, 'Aborting in');
      Val20 := 0;
      while ((Num14>ElapsedSecs(8)) and ((KeysFlag8Value=0) and ((Val20=0) and (LastKeyIndex=0)))) do
      begin
        if (KeyReady<>0) then
        begin
          LastKeyIndex := ReadKeyCode;
          case LastKeyIndex of
            315:
              ShowContextHelp;
            292:
              ShellInDirectory(SetuBuf20Text);
            65, 97:
            begin
              if (Num14<300) then
                inc(Idx10, 15);
              LastKeyIndex := 0;
            end;
            69, 101:
            begin
              RunPhoneBk(Idx5);
              ShowDialerCarrier;
            end;
            85, 117:
            begin
              if (DialNum5Index>=1) then
              begin
                PInteger(PhonBuf9Buffer[Idx5])^ := 0;
                LastKeyIndex := 32;
                dec(DialNum5Index);
                if (DialNum5Index=0) then
                  Idx9 := PhonNum7Index;
              end
              else
                LastKeyIndex := 0;
            end;
            82, 114:
            begin
              Idx9 := Idx5;
              LastKeyIndex := 32;
            end;
            32, 13, 27:
            begin
            end;
          else
            LastKeyIndex := 0;
          end;
        end;
        WriteColourAt(66, 2, ConfFlag37Value, NumberField((Num14 - ElapsedSecs(8)), 3));
        if ((KeysFlag8Value=0) and (UILong2View(SwapBytesCount)<>0)) then
        begin
          MainFlag18Value := ConfFlag36Value;
          Idx6 := CursorCol;
          Idx7 := CursorRow;
          SetWindow((CentreColValue - 37), 19, (CentreColValue + 38), (ScreenRowsValue - 2));
          MoveCursor(Val18, Val19);
          StartClock(7);                                                { Mark the start of the interval. }
          while ((UILong2View(SwapBytesCount)<>0) and ((ElapsedSecs(7)<2) and (KeyReady=0))) do
          begin
            while TermUtilCopyData(RegFFlag2Value) do
            begin
              {$I+}write(RegFFlag2Ch); {$I-}
            end;
            WaitTicks(1);
          end;
          if ((pos(ModeBuf15Text, UpperString(StarFlag6Text))<>0) and GetApCom3(DialNum3Index, SwapBytesIndex)) then
          begin
            KeysFlag8Value := 1;
            WaitTicks(25);
          end;
          if (KeysFlag8Value=0) then
          begin
            for Idx6 := 1 to 4 do
            begin
              if ((ModeBuf21Buffer2[Idx6].f<>0) and (pos(PString(@ModeBuf21Buffer2[Idx6].f)^, UpperString(
  StarFlag6Text))<>0)) then
              begin
                Val20 := Val18;
                if ((InfoFlag52Value<>0) and (word(DialNum5Index)=65535)) then
                begin
                  ShowErrorMessage(PString(@ModeBuf21Buffer2[Val20].f)^, 1);
                  LastKeyIndex := 4095;
                end;
              end;
            end;
            if (pos(TermUtilFindText(ModeBuf23Text), UpperString(StarFlag6Text))<>0) then
              LastKeyIndex := 13;
          end;
        end;
        RunTermUtil5(StarFlag16Value, StarFlag17Value);
        RunTaskEnv2;
      end;
      if (KeysFlag8Value<>0) then
      begin
        if (UserFlag16Value=0) then
          StartClock(1);                                                { Mark the start of the interval. }
        MainFlag18Value := ConfFlag37Value;
        WriteAt(17, 13, PadRight('Got carrier, determining connect speed', 61));
        StartClock(7);
        TimeDialer(Idx5);
        if (InfoFlag51Value<>0) then
        begin
          OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 16, ConfFlag33Value, ConfFlag35Value, 0, 0,
  ConfFlag34Value, '');
          MainFlag18Value := ConfFlag35Value;
          WriteAt(4, 3, '                       м                      мммм                       ');
          WriteAt(4, 4, '  мллллллм   мллллллм лллм   ллл ллм    лллоллллллл  мллллллмплллллллллм ');
          WriteAt(4, 5, ' лллп  пллл лллп  плллоллллм лллнллллм  лллоллп     лллп  пллнппплллпппп ');
          WriteAt(4, 6, ' ллл       оллн   оллнлллпллмоллнллллллмоллоллмммл оллн          лллн    ');
          WriteAt(4, 7, ' оллн    ммоллн   оллнллн плллллнллл плллллолллпп  оллн    мм   оллл     ');
          WriteAt(4, 8, '  лллмммлллнлллмммллл ллн   плллнллн   плллолллм мл лллмммллл   оллл     ');
          WriteAt(4, 9, '   плллллп  пллллллп  ллл    олл лл     олл ллллллл  плллллп     ллн     ');
          if (InfoFlag35Value<>0) then
            ShowTermUtilTransfer(1);
          ScanMenuFmt(100);
          CloseWindow;
        end
        else
        begin
          if (InfoFlag35Value<>0) then
            ShowTermUtilTransfer(1);
        end;
        LastKeyIndex := 4094;
      end;
      if ((KeysFlag8Value=0) and (LastKeyIndex=0)) then
      begin
        MainFlag18Value := ConfFlag37Value;
        if (Val20=0) then
          WriteAt(17, 13, PadRight('Time elapsed without connection', 61))
        else
          WriteAt(17, 13, PadRight(PString(@ModeBuf21Buffer2[Val20].f)^, 61));
        UpperTermUtilDial(ModeBuf25Text, 0);
      end;
      if (LastKeyIndex=32) then
      begin
        UpperTermUtilDial(ModeBuf25Text, 0);
        WriteColourAt(17, 13, ConfFlag37Value, PadRight('Skipped', 61));
      end;
      if (((InfoFlag57Value<>0) and (LastKeyIndex=13)) or ((InfoFlag57Value=0) and (LastKeyIndex=27))) then
      begin
        UpperTermUtilDial(ModeBuf25Text, 0);
        WriteColourAt(17, 13, ConfFlag37Value, PadRight('Hanging up', 61));
        ReportDialogsCarrier2(0);
        if (InfoFlag52Value<>0) then
          LastKeyIndex := 4095
        else
          LastKeyIndex := 4093;
      end;
      if ((Val22=0) and ((KeysFlag8Value=0) and ((LastKeyIndex=0) or (LastKeyIndex=32)))) then
      begin
        WriteColourAt(54, 2, ConfFlag35Value, 'Delaying in');
        StartClock(8);                                                  { Mark the start of the interval. }
        while ((ModeNum2Word>ElapsedSecs(8)) and (KeyReady=0)) do
        begin
          MainFlag18Value := ConfFlag37Value;
          WriteAt(65, 2, NumberField((ModeNum2Word - ElapsedSecs(8)), 4));
          RunTaskEnv2;
        end;
        if (KeyReady<>0) then
        begin
          LastKeyIndex := ReadKeyCode;
          if (LastKeyIndex=292) then
            ShellInDirectory(SetuBuf20Text)
          else
          begin
            if ((LastKeyIndex=27) or (LastKeyIndex=13)) then
              LastKeyIndex := 4093;
          end;
        end;
      end;
      if ((Val22<>0) and ((LastKeyWord<4093) and ((LastKeyIndex<>27) and (LastKeyIndex<>13)))) then
      begin
        WriteColourAt(54, 2, ConfFlag35Value, ' Pausing in');
        StartClock(8);
        while ((ModeNum3Word>ElapsedSecs(8)) and (KeyReady=0)) do
        begin
          WriteColourAt(66, 2, ConfFlag37Value, NumberField((ModeNum3Word - ElapsedSecs(8)), 3));
          RunTermUtil5(StarFlag16Value, StarFlag17Value);
          RunTaskEnv2;
        end;
        if (KeyReady<>0) then
          LastKeyIndex := ReadKeyCode;
        if (LastKeyIndex=27) then
          LastKeyIndex := 4094;
      end;
    until ((KeysFlag8Value<>0) or ((LastKeyIndex=27) or ((LastKeyIndex=13) or ((LastKeyIndex=301) or ((LastKeyWord>=4093)
  or (LastKeyIndex=4094))))));
    if ((KeysFlag8Value<>0) or ((LastKeyIndex=27) or (LastKeyIndex=13))) then
      UpperDialer(Idx5);
    CloseWindow;
    KeysFlag21Value := Val21;
  end;
  SetTermUtil(1);
end;
{ Window for Voice call. }
procedure ShowDialerCall(Arg: integer);
var Val16: byte;
  Idx6: integer;
  Idx7: integer;
  Num11: word absolute Idx7;
  Val23: byte;
begin
  if (KeysFlag21Value<>0) then
  begin
    Val16 := 1;
    KeysFlag21Value := 0;
  end
  else
    Val16 := 0;
  OpenWindow((CentreColValue - 25), 4, (CentreColValue + 25), 15, ConfFlag33Value, ConfFlag35Value, 3, 2, ConfFlag34Value,
  ' Voice call ');
  RunWindows4;
  if (Arg=0) then
    Idx6 := 0
  else
    Idx6 := PhonNum7Index;
  WriteColourAt(0, 6, ConfFlag33Value, 'У'+RepeatChar(196, 49)+'Д');
  WriteAt(12, 0, ConfFlag3Ch);
  for ConfNum7Index := 1 to 5 do
    WriteAt(12, ConfNum7Value, 'Г');
  WriteAt(12, 6, 'С');
  WriteColourAt(2, 1, ConfFlag35Value, 'Human');
  WriteAt(2, 2, 'Number');
  WriteAt(2, 3, 'Time');
  WriteAt(2, 4, 'Time used');
  WriteAt(2, 5, UserBuf32Text);
  DialFlag45Value := 0;
  WriteAt(2, 8, 'Pick up phone then press space. Esc to abort');
  WriteColourAt(14, 1, ConfFlag36Value, PDataView(PhonBuf9Buffer[Idx6])^.Temp);
  WriteAt(14, 2, PDataView(PhonBuf9Buffer[Idx6])^.Temp3);
  Idx7 := ModeNumIndex;
  repeat
    WriteColourAt(2, 9, ConfFlag35Value, '(A)dd time, Timeout in');
    ConfirmDialerSystem(Idx6);
    FlushInBuffer(DialNum3Index, SwapBytesIndex);
    TermUtilClearBuffer;
    StartClock(8);                                                      { Mark the start of the interval. }
    Idx7 := ModeNumIndex;
    LastKeyIndex := 0;
    Val23 := 0;
    while ((Num11>ElapsedSecs(8)) and ((Val23=0) and (LastKeyIndex=0))) do
    begin
      if (KeyReady<>0) then
      begin
        LastKeyIndex := ReadKeyCode;
        case LastKeyIndex of
          292:
            ShellInDirectory(SetuBuf20Text);
          65, 97:
          begin
            if (Num11<300) then
              inc(Idx7, 15);
            LastKeyIndex := 0;
          end;
        end;
      end;
      WriteColourAt(25, 9, ConfFlag37Value, NumberField((Num11 - ElapsedSecs(8)), 3));
      StartClock(7);
      while ((UILong2View(SwapBytesCount)<>0) and ((ElapsedSecs(7)<2) and (KeyReady=0))) do
      begin
        while (TermUtilCopyData(RegFFlag2Value) and (ElapsedSecs(7)<3)) do
          RunTaskEnv2;
        WaitTicks(1);
      end;
      if (pos(ModeBuf15Text, UpperString(StarFlag6Text))<>0) then
      begin
        ShowErrorMessage(ModeBuf15Text, 1);
        Val23 := 255;
      end
      else
      begin
        for ConfNum7Index := 1 to 4 do
        begin
          if ((ModeBuf21Buffer2[ConfNum7Index].f<>0) and (pos(PString(@ModeBuf21Buffer2[ConfNum7Index].f)^, UpperString(
  StarFlag6Text))<>0)) then
          begin
            Val23 := ConfNum7Value;
            ShowErrorMessage(PString(@ModeBuf21Buffer2[ConfNum7Index].f)^, 1);
          end;
        end;
      end;
      RunTermUtil5(StarFlag16Value, StarFlag17Value);
    end;
    if (Val23<>255) then
      UpperTermUtilDial(ModeBuf25Text, 0);
    if ((LastKeyIndex<>32) and (LastKeyIndex<>27)) then
    begin
      WriteColourAt(2, 9, ConfFlag35Value, PadRight('Delaying in', 30));
      StartClock(8);                                                    { Mark the start of the interval. }
      while ((ModeNum3Word>ElapsedSecs(8)) and (KeyReady=0)) do
        WriteColourAt(14, 9, ConfFlag37Value, NumberField((ModeNum3Word - ElapsedSecs(8)), 4));
      LastKeyIndex := 0;
      if (KeyReady<>0) then
        LastKeyIndex := ReadKeyCode;
      if (LastKeyIndex<>27) then
        LastKeyIndex := 0;
    end;
  until ((LastKeyIndex=27) or (LastKeyIndex=32));
  WriteColourAt(2, 9, ConfFlag35Value, RepeatChar(32, 30));
  if (LastKeyIndex<>27) then
  begin
    RunTermUtil2('Voice call  : '+PDataView(PhonBuf9Buffer[Idx6])^.Temp+', '+PDataView(PhonBuf9Buffer[Idx6])^.Temp3);
    WriteAt(2, 8, PadRight('Esc         Stop voice call', 48));
    WriteAt(2, 9, 'Return      Continue in Terminate');
    ColourRect(2, 8, 9, 9, ConfFlag37Value);
    UpperDialer(Idx6);
    inc(PDataView(PhonBuf9Buffer[Idx6])^.Idx4);
    DialNum15Value := 0;
    UIBuf12Value := 0;
    DialFlag41Value := 0;
    DialFlag42Value := 0;
    DialFlag11Value := 1;
    ConfNum8Index := 0;
    while ((ConfNum8Index<>27) and ((ConfNum8Index<>13) and (DialFlag11Value<>0))) do
    begin
      if (UIBuf12Text<>MenuFmtReadTime3) then
      begin
        KeysFlag8Value := 1;
        RunTermUtil5(StarFlag16Value, StarFlag17Value);
        KeysFlag8Value := 0;
        MainFlag18Value := ConfFlag36Value;
        WriteAt(14, 3, MenuFmtReadTime3);
        WriteAt(14, 4, GetMenuFmt(1));
        StarLong7Count := (GetTermUtil3(ElapsedSecs(1)) + StarLong8Count);
        if ((UserLong2Count>0) and (StarLong7Count>=UserLong2Count)) then
          MainFlag18Value := (ConfFlag36Value or 128)
        else
          MainFlag18Value := ConfFlag36Value;
        WriteAt(14, 5, StrUtilDeleteText4(StarLong7Count));
        UIBuf12View := MenuFmtReadTime3;
      end;
      RunTaskEnv2;
      if (KeyReady<>0) then
      begin
        ConfNum8Index := ReadKeyCode;
        case ConfNum8Index of
          27:
          begin
            if (InfoFlag105Value<>0) then
              TimeTermUtil('You used '+UserBuf32Text+' '+StrUtilDeleteText4(StarLong7Count), 30, 1);
            if (Idx6=0) then
              inc(CallLong2Count, StarLong7Count)
            else
              inc(PDataView(PhonBuf9Buffer[Idx6])^.Total5, StarLong7Count);
            if (InfoFlag52Value<>0) then
              LastKeyIndex := 4095;
          end;
          13:
            TimeTermUtil('Press Alt-H to stop voice call and update costs', 61, 1);
        end;
      end;
    end;
    if (ConfNum8Index<>13) then
      DialFlag11Value := 0;
  end;
  CloseWindow;
  if (Val16<>0) then
    KeysFlag21Value := 1;
  DialFlag45Value := 0;
end;
{ Window for Manual dialing. }
procedure DialerFindFileNumber;
var Val16: byte;
  Val24: byte;
begin
  OpenWindow((CentreColValue - 35), 5, (CentreColValue + 35), 13, ConfFlag33Value, ConfFlag35Value, 3, 2, ConfFlag34Value,
  ' Manual dialing ');
  MainFlag18Value := ConfFlag33Value;
  for ConfNum7Index := 1 to 7 do
    WriteAt(21, ConfNum7Value, 'Г');
  WriteAt(21, 0, ConfFlag3Ch);
  WriteAt(21, 8, ConfFlag4Ch);
  WriteColourAt(2, 1, ConfFlag35Value, 'Dial modem number');
  WriteAt(2, 2, 'Dial voice number');
  WriteAt(2, 3, 'Search nodelist');
  WriteAt(2, 4, 'Nodelist 1');
  WriteAt(2, 5, 'Nodelist 2');
  WriteAt(2, 6, 'Nodelist 3');
  WriteAt(2, 7, 'Edit manual record');
  WriteColourAt(23, 1, ConfFlag36Value, PDataView(PhonBuf9Ptr)^.Temp3);
  WriteAt(23, 2, PDataView(PhonBuf9Ptr)^.Temp3);
  for ConfNum7Index := 1 to 3 do
    WriteAt(23, (ConfNum7Index + 3), PString(@UserBuf37Buffer2[ConfNum7Index].f)^);
  PDataView(PhonBuf9Ptr)^.Val := 0;
  PDataView(PhonBuf9Ptr)^.Total5 := CallLong2Count;
  ConfFlag52Value := 1;
  NodeFlag9Value := 0;
  FidoBuf12Value := 0;
  PDataView(PhonBuf9Ptr)^.Val7 := 1;
  repeat
    SetHelpTopic('PHONEBOO.HLP', '^bM^n');                              { Select help for this screen. }
    HelpBuf4Ptr := @ShowContextHelp;
    LastKeyIndex := PickItem(1, 7, ConfFlag52Value, ConfFlag39Value, 1, 20, 0);
    if (LastKeyIndex=13) then
    begin
      case ConfFlag52Value of
        1..2:
        begin
          ConfNum8Index := GetTermUtil(23, ConfFlag52Value, 25, PDataView(PhonBuf9Ptr)^.Temp4);
          LastKeyIndex := 0;
          if ((ConfNum8Index<>27) and (PDataView(PhonBuf9Ptr)^.Val2<>0)) then
          begin
            if (ConfFlag52Value=1) then
              LastKeyWord := 57344
            else
              LastKeyWord := 57345;
          end;
        end;
        3:
        begin
          HelpFlagValue := 1;
          ConfNum8Index := GetTermUtil(31, 3, 38, NodeFlag9View);
          HelpFlagValue := 0;
          if ((ConfNum8Index<>27) and (NodeFlag9Value<>0)) then
          begin
            NodeNum2Flag := FormatTermUtil2(NodeFlag9View, ImpoNumBuffer3[ConfFlag46Value].f);
            WriteColourAt(31, 3, ConfFlag36Value, PadRight(NodeFlag9Text, 38));
            ConfFlag48Value := Val15;
            Val15 := 192;
            Val24 := 1;
            WriteAt(23, 3, LongStr(Val24));
            repeat
              InfoFlag169Value := 0;
              if (TermUtilFindFile2(Val24)<>'') then
              begin
                assign(DialBuf39File, TermUtilFindFile2(Val24));
                {$I+}settextbuf(DialBuf39File, HelpBuf8Value, 4096); {$I-}
                reset(DialBuf39File);
                UINum17Index := ioresult;
                if (UINum17Index=0) then
                begin
                  WriteAt(23, 3, LongStr(Val24));
                  FileFlag16Value := 0;
                  HostNum2Count := 0;
                  LastKeyIndex := 0;
                  InfoFlag169Value := 0;
{$I+}                  while ((not eof(DialBuf39File)) and ((LastKeyIndex<>27) and (InfoFlag169Value=0))) do{$I-}
                  begin
                    if ((HostNum2Count mod 100)=0) then
                    begin
                      WriteAt(25, 3, NumberField(HostNum2Count, 5));
                      if (KeyReady<>0) then
                        LastKeyIndex := ReadKeyCode;
                    end;
                    FormatTermUtilHost(0);
                    if (FileFlag15Value<>0) then
                    begin
                      if (NodeNum2Value<>0) then
                      begin
                        if (GetTermUtil5 and (FileFlag15Value<>0)) then
                          InfoFlag169Value := 1;
                      end
                      else
                      begin
                        if (pos(NodeFlag9Text, UpperString(FileFlag15Text))<>0) then
                          InfoFlag169Value := 1;
                      end;
                    end;
                    if (InfoFlag169Value<>0) then
                    begin
                      FidoNum8Index := StrUtilParseNumber(UtilBuf7Text);
                      FidoNum9Index := StrUtilParseNumber(UtilBuf8Text);
                      FidoNum10Index := StrUtilParseNumber(NodeBufText);
                      FidoNum11Index := StrUtilParseNumber(UtilBuf9Text);
                      ConfFlag20Value := 89;
                      ConfFlag21Value := 78;
                      ConfNum7Index := ShowDialogs2(copy(FormatTermUtil3(FidoNum8View)+', '+copy(ReplaceChars(
  StrUtilCopyText4(FileFlag15Text, 5), [95], 32), 1, 35)+
  ', '+copy(ReplaceChars(StrUtilCopyText4(FileFlag15Text, 3), [95], 32), 1, 30), 1, (ScreenColsValue - 10)), 'Yes', 'No',
  'Exit', 3, 1);
                      case ConfNum7Index of
                        1:
                          LastKeyIndex := 13;
                        2:
                          InfoFlag169Value := 0;
                        3:
                        begin
                          LastKeyIndex := 27;
                          InfoFlag169Value := 0;
                        end;
                      end;
                    end;
                  end;
                  close(DialBuf39File);
                  UINum17Index := ioresult;
                  WriteAt(25, 3, NumberField(HostNum2Count, 5));
                  MainFlag18Value := ConfFlag36Value;
                  if (InfoFlag169Value<>0) then
                  begin
                    NodeFlag9View := copy(ReplaceChars(StrUtilCopyText4(FileFlag15Text, 3), [95], 32), 1, 30);
                    FidoBuf12View := copy(ReplaceChars(StrUtilCopyText4(FileFlag15Text, 6), [95], 32), 1, 25);
                    if TermUtilFindText3(FidoBuf12Text, Val16) then
                    begin
                      PDataView(PhonBuf9Ptr)^.Val7 := InfoFlag107Value;
                      delete(FidoBuf12Text, 1, UserBuf38Buffer[Val16].f);
                      FidoBuf12View := PString(@UserBuf39Buffer[Val16].f)^+FidoBuf12Text;
                    end
                    else
                      PDataView(PhonBuf9Ptr)^.Val7 := 6;
                    for ConfNum7Index := 1 to 2 do
                      WriteAt(23, ConfNum7Value, PadRight(copy(FidoBuf12Text, 1, 30), 30));
                    NodeFlag9View := copy(ReplaceChars(StrUtilCopyText4(FileFlag15Text, 3)+', '+StrUtilCopyText4(
  FileFlag15Text, 5), [95], 32), 1, 39);
                    WriteAt(31, 3, PadRight(NodeFlag9Text, 38));
                    PDataView(PhonBuf9Ptr)^.Temp2 := NodeFlag9Text;
                    PDataView(PhonBuf9Ptr)^.Temp4 := FidoBuf12Text;
                  end
                  else
                    WriteAt(31, 3, PadRight('No luck', 38));
                end
                else
                  ShowErrorMessage(FormatDialogsError(UINum17Index), 1);
              end;
              inc(Val24);
            until ((InfoFlag169Value<>0) or ((Val24>3) or (LastKeyIndex=27)));
            LastKeyIndex := 0;
            Val15 := ConfFlag48Value;
          end;
          LastKeyIndex := 0;
        end;
        4..6:
        begin
          HelpFlagValue := 1;
          ConfNum8Index := GetTermUtil(23, ConfFlag52Value, 45, UserBuf37Buffer[(ConfFlag52Value - 3)]);
          HelpFlagValue := 0;
          findfirst(PString(@UserBuf37Buffer2[(ConfFlag52Value - 3)].f)^, 32, SearchRec(ConfBuf11View));
          if (DosStatus<>0) then
            ShowErrorMessage(FormatDialogsError(DosStatus), 1);
          LastKeyIndex := 0;
        end;
        7:
        begin
          PDataView(PhonBuf9Ptr)^.Total5 := CallLong2Count;
          RunPhoneBk(0);
          CallLong2Count := PDataView(PhonBuf9Ptr)^.Total5;
          LastKeyIndex := 0;
        end;
      end;
    end;
  until ((LastKeyIndex=27) or (LastKeyWord>=57344));
  CloseWindow;
  if (word(LastKeyIndex)=57344) then
    RunDialer(0)
  else
  begin
    if (word(LastKeyIndex)=57345) then
      ShowDialerCall(0);
  end;
end;
end.
