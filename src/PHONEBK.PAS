{ Phonebook records and selection. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit PhoneBk;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure UpperPhoneBk(Arg: string);
procedure ReportPhoneBkMemory(Arg: integer);
procedure RunPhoneBk(Arg: integer);
implementation
uses CallStat, TermMain, Config, TermHelp, Dialogs, TermUI, TermUtil, HelpList, PhoneSrt, Dialer, LoginMac, PhoneIO,
  PhoneImp, WinPick, KeyInput, TaskEnv, Windows, MouseDrv, MenuFmt, StrUtil, Calendar, OpCrt;
type
  TBlock190=record case byte of 0: (f: byte); 1: (x: array[1..190] of byte) end;
  TBlock1902=record case byte of 0: (f: TStr30); 1: (x: array[1..190] of byte) end;
  TBlock26=record case byte of 0: (f: byte); 1: (x: array[1..26] of byte) end;
  TBlock29=record case byte of 0: (f: byte); 1: (x: array[1..29] of byte) end;
  TBlock31=record case byte of 0: (f: byte); 1: (x: array[1..31] of byte) end;
  TBlock41=record case byte of 0: (f: byte); 1: (x: array[1..41] of byte) end;
  TBlock47=record case byte of 0: (f: byte); 1: (x: array[1..47] of byte) end;
  TBlock4=record case byte of 0: (f: byte); 1: (x: array[1..4] of byte) end;
  TBlock56=record case byte of 0: (f: byte); 1: (x: array[1..56] of byte) end;
  TBlock562=record case byte of 0: (f: TStr8); 1: (x: array[1..56] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Val: byte);
    1: (Filler: array[1..2] of byte; Temp: TByteArray247);
    2: (Filler2: array[1..2] of byte; Val2: byte);
    3: (Filler3: array[1..2] of byte; Temp2: string);
    4: (Filler4: array[1..2] of byte; Temp3: TStr30);
    5: (Filler5: array[1..33] of byte; Temp4: TStr24);
    6: (Filler6: array[1..33] of byte; Temp5: string);
    7: (Filler7: array[1..33] of byte; Val3: byte);
    8: (Filler8: array[1..33] of byte; Buf2: array[0..64966] of byte);
    9: (Filler9: array[1..58] of byte; Val4: byte);
    10: (Filler10: array[1..59] of byte; Total: longint);
    11: (Filler11: array[1..59] of byte; Val5: byte);
    12: (Filler12: array[1..63] of byte; Temp6: char);
    13: (Filler13: array[1..63] of byte; Val6: byte);
    14: (Filler14: array[1..64] of byte; Val7: byte);
    15: (Filler15: array[1..65] of byte; Val8: byte);
    16: (Filler16: array[1..66] of byte; Temp7: string);
    17: (Filler17: array[1..66] of byte; Val9: byte);
    18: (Filler18: array[1..75] of byte; Val10: byte);
    19: (Filler19: array[1..76] of byte; Val11: byte);
    20: (Filler20: array[1..77] of byte; Val12: byte);
    21: (Filler21: array[1..78] of byte; Temp8: string);
    22: (Filler22: array[1..78] of byte; Val13: byte);
    23: (Filler23: array[1..78] of byte; Temp9: TStr24);
    24: (Filler24: array[1..103] of byte; Num7: word);
    25: (Filler25: array[1..103] of byte; Val14: byte);
    26: (Filler26: array[1..105] of byte; Num8: word);
    27: (Filler27: array[1..105] of byte; Val15: byte);
    28: (Filler28: array[1..107] of byte; Val16: byte);
    29: (Filler29: array[1..108] of byte; Temp10: string);
    30: (Filler30: array[1..108] of byte; Temp11: TStr40);
    31: (Filler31: array[1..149] of byte; Temp12: string);
    32: (Filler32: array[1..149] of byte; Temp13: TStr40);
    33: (Filler33: array[1..190] of byte; Val17: byte);
    34: (Filler34: array[1..191] of byte; Val18: byte);
    35: (Filler35: array[1..192] of byte; Temp14: string);
    36: (Filler36: array[1..192] of byte; Val19: byte);
    37: (Filler37: array[1..201] of byte; Temp15: string);
    38: (Filler38: array[1..201] of byte; Val20: byte);
    39: (Filler39: array[1..201] of byte; Temp16: TStr8);
    40: (Filler40: array[1..210] of byte; Temp17: string);
    41: (Filler41: array[1..210] of byte; Val21: byte);
    42: (Filler42: array[1..210] of byte; Temp18: TStr8);
    43: (Filler43: array[1..219] of byte; Val22: byte);
    44: (Filler44: array[1..220] of byte; Val23: byte);
    45: (Filler45: array[1..221] of byte; Val24: byte);
    46: (Filler46: array[1..222] of byte; Val25: byte);
    47: (Filler47: array[1..223] of byte; Idx: integer);
    48: (Filler48: array[1..223] of byte; Num9: word);
    49: (Filler49: array[1..225] of byte; Idx2: integer);
    50: (Filler50: array[1..227] of byte; Idx3: integer);
    51: (Filler51: array[1..227] of byte; Num10: word);
    52: (Filler52: array[1..227] of byte; Val26: byte);
    53: (Filler53: array[1..229] of byte; Total2: longint);
    54: (Filler54: array[1..229] of byte; Val27: byte);
    55: (Filler55: array[1..233] of byte; Total3: longint);
    56: (Filler56: array[1..233] of byte; Val28: byte);
    57: (Filler57: array[1..237] of byte; Total4: longint);
    58: (Filler58: array[1..237] of byte; Val29: byte);
    59: (Filler59: array[1..241] of byte; Total5: longint);
    60: (Filler60: array[1..241] of byte; Val30: byte);
    61: (Filler61: array[1..245] of byte; Total6: longint);
    62: (Filler62: array[1..245] of byte; Val31: byte) end;
  PInteger=^integer;
  PString=^string;
  PDataView=^TDataView;
  YW=^word;
  Temp19=^TByteArray249;
var
  UserBuf24Buffer: array[0..343] of TBlock190 absolute UserBuf24;
  UserBuf24Buffer3: array[0..343] of TBlock1902 absolute UserBuf24;
  PhoneKeysBuffer: array[0..65519] of byte absolute PhoneKeys;
  ConfFlag8Buffer: array[0..65519] of byte absolute ConfFlag8;
  ConfFlag19Buffer: array[0..65519] of byte absolute ConfFlag19;
  ConfBuf7Buffer: array[0..2519] of TBlock26 absolute ConfBuf7;
  ConfFlag44Buffer: array[0..2258] of TBlock29 absolute ConfFlag44;
  ConfNumBuffer: array[0..32759] of integer absolute ConfNum;
  ModeBuf15Buffer: array[0..2112] of TBlock31 absolute ModeBuf15;
  UserBuf23Buffer: array[0..1597] of TBlock41 absolute UserBuf23;
  EmsiBuf2Buffer: array[0..1597] of TBlock41 absolute EmsiBuf2;
  EmsiBuf2Buffer2: array[0..1597] of TStr40 absolute EmsiBuf2;
  ConfBuf8Buffer: array[0..1393] of TBlock47 absolute ConfBuf8;
  MonthAbbrevBuffer: array[0..16379] of TBlock4 absolute MonthAbbrev;
  ConfFlag7Buffer: array[0..16379] of longint absolute ConfFlag7;
  PhonBuf9Buffer: array[0..16379] of pointer absolute PhonBuf9;
  StarFlag15Buffer: array[0..1169] of TBlock56 absolute StarFlag15;
  PhonBuf11Buffer: array[0..1169] of TBlock56 absolute PhonBuf11;
  PhonBuf11Buffer2: array[0..1169] of TBlock562 absolute PhonBuf11;
  StarNumValue: byte absolute StarNum;
  PhonNumValue: byte absolute PhonNum;
  PhonFlagValue: byte absolute PhonFlag;
  InfoFlagValue: byte absolute InfoFlag;
  PhonFlag2Value: byte absolute PhonFlag2;
  LastKeyValue: byte absolute LastKey;
  PhonFlag3Value: byte absolute PhonFlag3;
  WinPFlag6Value: byte absolute WinPFlag6;
  HelpFlagValue: byte absolute HelpFlag;
  DialFlag6Value: byte absolute DialFlag6;
  ConfFlagValue: byte absolute ConfFlag;
  PhonFlag4Value: byte absolute PhonFlag4;
  PhonFlag5Value: byte absolute PhonFlag5;
  ConfFlag2Value: byte absolute ConfFlag2;
  FidoFlag6Value: byte absolute FidoFlag6;
  UtilBuf6Value: byte absolute UtilBuf6;
  PhonFlag7Value: byte absolute PhonFlag7;
  PhonFlag8Value: byte absolute PhonFlag8;
  PhonFlag9Value: byte absolute PhonFlag9;
  PhonFlag10Value: byte absolute PhonFlag10;
  PhonBuf2Value: byte absolute PhonBuf2;
  PhonFlag11Value: byte absolute PhonFlag11;
  PhonNum3Value: byte absolute PhonNum3;
  PhonBuf3Value: byte absolute PhonBuf3;
  DialFlag13Value: byte absolute DialFlag13;
  ScreenColsValue: byte absolute ScreenCols;
  CentreColValue: byte absolute CentreCol;
  ScreenRowsValue: byte absolute ScreenRows;
  FileFlag8Value: byte absolute FileFlag8;
  PhonBuf6Value: byte absolute PhonBuf6;
  PhonNum6Value: byte absolute PhonNum6;
  PhonNum7Value: byte absolute PhonNum7;
  PhonFlag13Value: byte absolute PhonFlag13;
  PhonFlag14Value: byte absolute PhonFlag14;
  PhonNum8Value: byte absolute PhonNum8;
  PhonBuf8Value: byte absolute PhonBuf8;
  InfoFlag6Value: byte absolute InfoFlag6;
  ConfFlag32Value: byte absolute ConfFlag32;
  HelpFlag2Value: byte absolute HelpFlag2;
  HelpFlag3Value: byte absolute HelpFlag3;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  ConfFlag38Value: byte absolute ConfFlag38;
  ConfFlag39Value: byte absolute ConfFlag39;
  InfoFlag11Value: byte absolute InfoFlag11;
  InfoFlag12Value: byte absolute InfoFlag12;
  InfoFlag13Value: byte absolute InfoFlag13;
  InfoFlag36Value: byte absolute InfoFlag36;
  InfoFlag42Value: byte absolute InfoFlag42;
  InfoFlag67Value: byte absolute InfoFlag67;
  UIFlag36Value: byte absolute UIFlag36;
  InfoFlag162Value: byte absolute InfoFlag162;
  InfoFlag163Value: byte absolute InfoFlag163;
  ConfNum7Value: byte absolute ConfNum7;
  ConfFlag48Value: byte absolute ConfFlag48;
  HostNum2Value: byte absolute HostNum2;
  PhonLong17Value: byte absolute PhonLong17;
  StarFlag16Value: byte absolute StarFlag16;
  StarFlag17Value: byte absolute StarFlag17;
  InfoFlag169Value: byte absolute InfoFlag169;
  IrqPFlag2Value: byte absolute IrqPFlag2;
  FileFlag15Value: byte absolute FileFlag15;
  FileFlag16Value: byte absolute FileFlag16;
  PhonBuf15Value: byte absolute PhonBuf15;
  DialFlag39Value: byte absolute DialFlag39;
  DialFlag40Value: byte absolute DialFlag40;
  StarFlag21Value: byte absolute StarFlag21;
  InfoNum27Value: byte absolute InfoNum27;
  MainFlag16Value: byte absolute MainFlag16;
  MainFlag18Value: byte absolute MainFlag18;
  LastKeyCh: char absolute LastKey;
  ConfFlag3Ch: char absolute ConfFlag3;
  ConfFlag4Ch: char absolute ConfFlag4;
  ConfFlag5Ch: char absolute ConfFlag5;
  ConfFlag6Ch: char absolute ConfFlag6;
  XferFlag6Ch: char absolute XferFlag6;
  XferFlag7Ch: char absolute XferFlag7;
  PhonFlag6Ch: char absolute PhonFlag6;
  PhonNum2Ch: char absolute PhonNum2;
  SetuFlag17Ch: char absolute SetuFlag17;
  ConfigCharsView: TSB absolute ConfigChars;
  AllCharsView: TSB absolute AllChars;
  UtilityCharsView: TSB absolute UtilityChars;
  PhonFlag10View: shortint absolute PhonFlag10;
  PhonFlag13View: shortint absolute PhonFlag13;
  LastKeyIndex: integer absolute LastKey;
  ConfNum2Index: integer absolute ConfNum2;
  ConfNum3Index: integer absolute ConfNum3;
  UINum12Index: integer absolute UINum12;
  UINum13Index: integer absolute UINum13;
  FidoNum3Index: integer absolute FidoNum3;
  FidoNum4Index: integer absolute FidoNum4;
  PhonNum4Index: integer absolute PhonNum4;
  PhonNum5Index: integer absolute PhonNum5;
  PhonBuf4Index: integer absolute PhonBuf4;
  PhonNum6Index: integer absolute PhonNum6;
  PhonNum7Index: integer absolute PhonNum7;
  PhonNum8Index: integer absolute PhonNum8;
  PhonBuf8Index: integer absolute PhonBuf8;
  SwapFlagsIndex: integer absolute SwapFlags;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UINum17Index: integer absolute UINum17;
  EmsiFlagIndex: integer absolute EmsiFlag;
  PhonLong17Index: integer absolute PhonLong17;
  PhonBuf12Index: integer absolute PhonBuf12;
  FidoNum7Index: integer absolute FidoNum7;
  StarNum7Index: integer absolute StarNum7;
  InfoNum28Index: integer absolute InfoNum28;
  HostNum2Count: longint absolute HostNum2;
  PhonLong17Count: longint absolute PhonLong17;
  ConfLong2Count: longint absolute ConfLong2;
  PhonNum3Flag: boolean absolute PhonNum3;
  HelpBuf4Ptr: pointer absolute HelpBuf4;
  PhonBuf2View: TStr20 absolute PhonBuf2;
  PhonBuf2Text: string absolute PhonBuf2;
  PhonBuf6Text: string absolute PhonBuf6;
  InfoFlag29Text: string absolute InfoFlag29;
  InfoBuf64Text: string absolute InfoBuf64;
  SetuBuf19Text: string absolute SetuBuf19;
  SetuBuf20Text: string absolute SetuBuf20;
  PhonBuf15View: TStr8 absolute PhonBuf15;
  UserBuf32Text: string absolute UserBuf32;
  FileFlag15Text: string absolute FileFlag15;
  FileFlag16Text: string absolute FileFlag16;
  PhonBuf15Text: string absolute PhonBuf15;
  LastKeyWord: word absolute LastKey;
  PhonNum6Word: word absolute PhonNum6;
  PhonNum8Word: word absolute PhonNum8;
  PhonBuf8Word: word absolute PhonBuf8;
  SetuNum5Word: word absolute SetuNum5;
  SwapFlagsWord: word absolute SwapFlags;
  ConfNum7Word: word absolute ConfNum7;
  ConfNum8Word: word absolute ConfNum8;
  EmsiFlagWord: word absolute EmsiFlag;
  FidoNum7Word: word absolute FidoNum7;
  StarNum7Word: word absolute StarNum7;
  InfoNum27Word: word absolute InfoNum27;
  InfoBuf214Word: word absolute InfoBuf214;
  PhonBuf3View: TByteArray247 absolute PhonBuf3;
{$F+}
function ShowPhoneBkUser(var Arg): integer; forward;
procedure PhoneBkAllocBuffer(Arg2: integer; Arg: TByteArray247); forward;
procedure PhoneBkFreeBuffer(Arg: integer); forward;
procedure PhoneBkAllocBufferMenu; forward;
procedure ShowPhoneBk(var Arg); forward;
procedure ShowPhoneBk2(Arg2: byte; var Arg); forward;
procedure ShowPhoneBkPassword; forward;
procedure RunPhoneBk5; forward;
{ Window for Select user profile to use at login. }
function ShowPhoneBkUser(var Arg): integer;
begin
  OpenWindow((CentreColValue - 12), 3, (CentreColValue + 32), 14, ConfFlag33Value, ConfFlag35Value, 1, 2, ConfFlag34Value,
  ' Select user profile to use at login ');
  WriteColourAt(35, 11, ConfFlag34Value, ' E Edit ');
  MainFlag18Value := ConfFlag35Value;
  for ConfNum7Index := 1 to 10 do
    WriteAt(2, ConfNum7Value, 'User '+NumberField(ConfNum7Word, 2));
  MainFlag18Value := ConfFlag36Value;
  for ConfNum7Index := 1 to 10 do
    WriteAt(13, ConfNum7Value, PString(@UserBuf24Buffer[ConfNum7Index].f)^);
  ConfFlag48Value := byte(Arg);
  repeat
    ConfFlag2Value := 1;
    ConfNum2Index := 69;
    ConfNum3Index := 32;
    SetHelpTopic('USERSSET.HLP', '');
    HelpBuf4Ptr := @ShowContextHelp;
    LastKeyIndex := PickItem(1, 10, ConfFlag48Value, ConfFlag39Value, 1, 9, 0);
    if (LastKeyIndex=13) then
      byte(Arg) := ConfFlag48Value
    else
    begin
      if ((LastKeyIndex=69) or (LastKeyIndex=32)) then
      begin
        LastKeyIndex := RunWinPick4(13, ConfFlag48Value, ConfFlag36Value, ConfFlag38Value, 30,
  UserBuf24Buffer3[ConfFlag48Value].f, AllCharsView);
        UserBuf24Buffer3[ConfFlag48Value].f := TrimRight(PString(@UserBuf24Buffer[ConfFlag48Value].f)^);
        LastKeyIndex := 0;
      end;
    end;
  until ((LastKeyIndex=27) or (LastKeyIndex=13));
  CloseWindow;
  ShowPhoneBkUser := LastKeyIndex;
  LastKeyIndex := 0;
end;
{ Allocate the work area. }
procedure PhoneBkAllocBuffer(Arg2: integer; Arg: TByteArray247);
var Num11: word;
  Idx4: integer absolute Num11;
  ParamView: word absolute Arg2;
begin
  if (PhonNum6Index<500) then
  begin
    if ((FidoNum7Index>0) and (longint(ParamView)<=FidoNum7Index)) then
      inc(FidoNum7Index);
    if (longint(ParamView)>(PhonNum6Index + 1)) then
      Arg2 := (PhonNum6Index + 1);
    if (Arg2=0) then
      Arg2 := 1;
    inc(PhonNum6Index);
    getmem(PhonBuf9Buffer[PhonNum6Index], 249);
    PInteger(PhonBuf9Buffer[PhonNum6Index])^ := 0;
    for Num11 := (PhonNum6Word - 1) downto ParamView do
      Temp19(PhonBuf9Buffer[(Idx4 + 1)])^ := Temp19(PhonBuf9Buffer[Idx4])^;
    PDataView(PhonBuf9Buffer[Arg2])^.Temp := Arg;
    inc(PhonBuf8Index);
  end;
end;
{ Return the work area to the heap. }
procedure PhoneBkFreeBuffer(Arg: integer);
var Num12: word;
  Idx5: integer absolute Num12;
  Num13: word absolute Arg;
begin
  for Num12 := Num13 to (PhonNum6Word - 1) do
    Temp19(PhonBuf9Buffer[Idx5])^ := Temp19(PhonBuf9Buffer[(Idx5 + 1)])^;
  freemem(PhonBuf9Buffer[PhonNum6Index], 249);
  dec(PhonNum6Index);
end;
{ Window for Copy/Move menu. }
procedure PhoneBkAllocBufferMenu;
var Temp20: file;
  Temp21: TDataFile absolute Temp20;
begin
  OpenWindow((CentreColValue + 5), 2, (CentreColValue + 38), 10, ConfFlag33Value, ConfFlag35Value, 3, 2, ConfFlag34Value,
  ' Copy/Move menu ');
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 1, 'Set Range (    -    )');
  WriteAt(2, 2, 'Copy range  -=>');
  WriteAt(2, 3, 'Move range  -=>');
  WriteAt(2, 4, 'Copy tagged -=>');
  WriteAt(2, 5, 'Move tagged -=>');
  WriteAt(2, 6, 'Copy range  -=> Other book');
  WriteAt(2, 7, 'Copy tagged -=> Other book');
  MainFlag18Value := ConfFlag36Value;
  WriteAt(13, 1, NumberField(PhonNum8Index, 4));
  WriteAt(18, 1, LongStr(PhonBuf8Index));
  assign(Temp20, 'TERMINAT.TMP');
  repeat
    SetHelpTopic('PHONEBOO.HLP', '^bC^n');
    HelpBuf4Ptr := @ShowContextHelp;
    LastKeyIndex := PickItem(1, 7, InfoFlag163Value, ConfFlag39Value, 1, 0, 0);
    if (LastKeyIndex<>27) then
    begin
      case InfoFlag163Value of
        1:
        begin
          MainFlag18Value := ConfFlag36Value;
          ConfNum8Index := DrawWinPick5(13, 1, ConfFlag36Value, ConfFlag38Value, 4, 500, PhonNum8Value);
          if (ConfNum8Index<>27) then
            ConfNum8Index := DrawWinPick5(18, 1, ConfFlag36Value, ConfFlag38Value, 4, 500, PhonBuf8Value);
          if (PhonBuf8Index>PhonNum6Index) then
            PhonBuf8Index := PhonNum6Index;
          if (PhonNum8Index>PhonBuf8Index) then
            PhonNum8Index := PhonBuf8Index;
          MainFlag18Value := ConfFlag36Value;
          WriteAt(13, 1, NumberField(PhonNum8Index, 4));
          WriteAt(18, 1, PadRight(LongStr(PhonBuf8Index), 4));
        end;
        2..5:
        begin
          ConfNum7Index := 0;
          ConfNum8Index := DrawWinPick4(18, InfoFlag163Value, ConfFlag36Value, ConfFlag38Value, 3, (PhonNum6Index + 1),
  ConfNum7Value);
          if ((ConfNum8Index<>27) and (ConfNum7Word>0)) then
          begin
            rewrite(Temp20, 247);
            UINum17Index := ioresult;
            if (UINum17Index=0) then
            begin
              if ((InfoFlag163Value in [2, 4]) and (((PhonBuf8Index - PhonNum8Index) + PhonNum6Index)>500)) then
                ShowErrorMessage('Not room in phonebook', 1)
              else
              begin
                case InfoFlag163Value of
                  2..3:
                  begin
                    for ConfNum8Word := PhonBuf8Word downto PhonNum8Word do
                    begin
                      {$I+}write(Temp21, PDataView(PhonBuf9Buffer[ConfNum8Index])^.Val2); {$I-}
                    end;
                    if (InfoFlag163Value=3) then
                    begin
                      for ConfNum8Word := PhonBuf8Word downto PhonNum8Word do
                        PhoneBkFreeBuffer(ConfNum8Index);
                    end;
                  end;
                else
                  for ConfNum8Word := PhonNum6Word downto 1 do
                  begin
                    if (PInteger(PhonBuf9Buffer[ConfNum8Index])^<>0) then
                    begin
                      {$I+}write(Temp21, PDataView(PhonBuf9Buffer[ConfNum8Index])^.Val2); {$I-}
                    end;
                  end;
                  if (InfoFlag163Value=5) then
                  begin
                    for ConfNum8Word := PhonNum6Word downto 1 do
                    begin
                      if (PInteger(PhonBuf9Buffer[ConfNum8Index])^<>0) then
                        PhoneBkFreeBuffer(ConfNum8Index);
                    end;
                  end;
                end;
                reset(Temp20, 247);
{$I+}                while (not eof(Temp20)) do{$I-}
                begin
                  {$I+}read(Temp21, PhonBuf3Value); {$I-}
                  PhoneBkAllocBuffer(ConfNum7Index, PhonBuf3View);
                end;
                {$I+}close(Temp20); {$I-}
                {$I+}erase(Temp20); {$I-}
              end;
            end;
          end;
        end;
        6..7:
        begin
          if (InfoFlag163Value=7) then
          begin
            EmsiFlagIndex := 0;
            for ConfNum7Word := 1 to PhonNum6Word do
            begin
              if (PInteger(PhonBuf9Buffer[ConfNum7Index])^<>0) then
                inc(EmsiFlagIndex);
            end;
          end
          else
            EmsiFlagIndex := 1;
          if (EmsiFlagWord>0) then
          begin
            rewrite(Temp20, 247);
            UINum17Index := ioresult;
            if (UINum17Index=0) then
            begin
              if (InfoFlag163Value=6) then
              begin
                for ConfNum7Word := PhonNum8Word to PhonBuf8Word do
                begin
                  {$I+}write(Temp21, PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val2); {$I-}
                end;
              end
              else
              begin
                for ConfNum7Word := 1 to PhonNum6Word do
                begin
                  if (PInteger(PhonBuf9Buffer[ConfNum7Index])^<>0) then
                  begin
                    {$I+}write(Temp21, PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val2); {$I-}
                  end;
                end;
              end;
              {$I+}close(Temp20); {$I-}
              if (StarFlag21Value<>0) then
                PhoneIOWriteBlockPhonebook(0);
              FileFlag15Text := PhonBuf15Text;
              RunConfig2(PhonBuf15Value);
              if (FileFlag15Text<>PhonBuf15Text) then
              begin
                PhoneIOReadBlockPhonebook;
                reset(Temp20, 247);
                if (ioresult=0) then
                begin
{$I+}                  while ((not eof(Temp20)) and (PhonNum6Index<500)) do{$I-}
                  begin
                    inc(PhonNum6Index);
                    getmem(PhonBuf9Buffer[PhonNum6Index], 249);         { Allocate the work area. }
                    YW(PhonBuf9Buffer[PhonNum6Index])^ := 65535;
                    {$I+}read(Temp21, PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val2); {$I-}
                  end;
                  {$I+}close(Temp20); {$I-}
                  {$I+}erase(Temp20); {$I-}
                  if (PhonNum6Index>=500) then
                    ShowErrorMessage('Phone book is full, not all copied', 1);
                end;
              end;
            end
            else
              ShowErrorMessage('Dos error : '+FormatDialogsError(UINum17Index), 1);
          end
          else
            ShowErrorMessage('No entries has been tagged', 1);
        end;
      end;
      if (InfoFlag163Value>1) then
        LastKeyIndex := 27;
    end;
  until (LastKeyIndex=27);
  LastKeyIndex := 0;
  CloseWindow;
end;
{ Window for Select autologin method. }
procedure ShowPhoneBk(var Arg);
begin
  ConfNum7Index := 16;
  while ((ConfNum7Word>0) and (UserBuf23Buffer[ConfNum7Index].f=0)) do
    dec(ConfNum7Index);
  OpenWindow((CentreColValue - 39), 3, (CentreColValue + 40), (ConfNum7Index + 5), ConfFlag33Value, ConfFlag35Value, 1, 0,
  ConfFlag34Value, ' Select autologin method ');
  WriteColourAt(68, (ConfNum7Index + 2), ConfFlag34Value, ' E Edit ');
  MainFlag18Value := ConfFlag36Value;
  WriteAt(2, 1, 'Autologin disabled');
  for ConfNum8Word := 1 to ConfNum7Word do
  begin
    WriteAt(2, (ConfNum8Index + 1), PString(@UserBuf23Buffer[ConfNum8Index].f)^);
    WriteAt(40, (ConfNum8Index + 1), PString(@EmsiBuf2Buffer[ConfNum8Index].f)^);
  end;
  ConfFlag48Value := (byte(Arg) + 1);
  if (ConfFlag48Value>(ConfNum7Word + 1)) then
    ConfFlag48Value := (ConfNum7Index + 1);
  ConfFlagValue := 0;
  for ConfNum8Index := 1 to 16 do
  begin
    if (UserBuf23Buffer[ConfNum8Index].f=0) then
      ConfFlag8Buffer[(ConfNum8Index + 1)] := 0;
  end;
  SetHelpTopic('LOGINSCR.HLP', '');
  HelpBuf4Ptr := @ShowContextHelp;
  repeat
    ConfFlag2Value := 1;
    ConfNum2Index := 69;
    SetHelpTopic('USERSSET.HLP', '');                                   { Select help for this screen. }
    HelpBuf4Ptr := @ShowContextHelp;
    LastKeyIndex := PickItem(1, (ConfNum7Index + 1), ConfFlag48Value, ConfFlag39Value, 1, 0, 0);
    if (LastKeyIndex=13) then
      byte(Arg) := (ConfFlag48Value - 1)
    else
    begin
      if ((LastKeyIndex=69) and (ConfFlag48Value>1)) then
      begin
        LastKeyIndex := RunWinPick4(40, ConfFlag48Value, ConfFlag36Value, ConfFlag38Value, 38, EmsiBuf2Buffer2[(
  ConfFlag48Value - 1)], AllCharsView);
        LastKeyIndex := 0;
      end;
    end;
  until ((LastKeyIndex=27) or (LastKeyIndex=13));
  CloseWindow;
end;
{ Window for BaudRate. }
procedure ShowPhoneBk2(Arg2: byte; var Arg);
var Val32: byte;
begin
  OpenWindow(Arg2, 2, (Arg2 + 13), 22, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value, ' BaudRate ');
  MainFlag18Value := ConfFlag35Value;
  for Arg2 := 1 to 19 do
    WriteAt(4, Arg2, NumberField(ConfFlag7Buffer[Arg2], 6));
  Val32 := 1;
  for Arg2 := 1 to 19 do
  begin
    if (ConfFlag7Buffer[Arg2]=longint(Arg)) then
      Val32 := Arg2;
  end;
  if (PickItem(1, 19, Val32, ConfFlag39Value, 1, 0, 0)=13) then
    longint(Arg) := ConfFlag7Buffer[Val32]
  else
    LastKeyWord := 65535;
  CloseWindow;
end;
{ Window for Global edit. }
procedure ShowPhoneBkPassword;
begin
  PhonFlagValue := 0;
  OpenWindow((CentreColValue + 4), 1, (CentreColValue + 39), 25, ConfFlag33Value, ConfFlag35Value, 3, 0, ConfFlag34Value,
  ' Global edit ');
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 1, 'Set Range (    -    )');
  WriteAt(2, 2, 'Only tagged');
  WriteAt(2, 3, 'Find/Replace baud');
  WriteAt(2, 4, 'Change baud rates');
  WriteAt(2, 5, 'Change device');
  WriteAt(2, 6, 'Auto login');
  WriteAt(2, 7, 'Download path');
  WriteAt(2, 8, 'Username');
  WriteAt(2, 9, 'Colors');
  WriteAt(2, 10, 'Terminal');
  WriteAt(2, 11, 'Dial prefix');
  WriteAt(2, 12, 'Dial suffix');
  WriteAt(2, 13, 'Tag entries in range');
  WriteAt(2, 14, 'Strip/Insert ''-'' in number');
  WriteAt(2, 15, 'Find/Tag');
  WriteAt(2, 16, 'Tag bad phonenumbers');
  WriteAt(2, 17, 'Tag all with password');
  WriteAt(2, 18, 'Copy password to range');
  WriteAt(2, 19, 'Clear last call');
  WriteAt(2, 20, 'Clear costs');
  WriteAt(2, 21, 'Clear time used');
  WriteAt(2, 22, 'Echo=Off, Strip=Off, BS=On');
  WriteAt(2, 23, 'Clear connects');
  MainFlag18Value := ConfFlag36Value;
  WriteAt(13, 1, NumberField(PhonNum8Index, 4));
  WriteAt(18, 1, LongStr(PhonBuf8Index));
  WriteAt(30, 2, YesNo(PhonFlagValue));
  WriteAt(30, 14, LongStr(PhonFlag11Value));
  repeat
    SetHelpTopic('PHONEBOO.HLP', '^bG^n');                              { Select help for this screen. }
    HelpBuf4Ptr := @ShowContextHelp;
    LastKeyIndex := PickItem(1, 23, InfoFlag162Value, ConfFlag39Value, 1, 0, 0);
    if (LastKeyIndex<>27) then
    begin
      case InfoFlag162Value of
        1:
        begin
          MainFlag18Value := ConfFlag36Value;
          ConfNum8Index := DrawWinPick5(13, 1, ConfFlag36Value, ConfFlag38Value, 4, 500, PhonNum8Value);
          if (ConfNum8Index<>27) then
            ConfNum8Index := DrawWinPick5(18, 1, ConfFlag36Value, ConfFlag38Value, 4, 500, PhonBuf8Value);
          if (PhonBuf8Index>PhonNum6Index) then
            PhonBuf8Index := PhonNum6Index;
          if (PhonNum8Index>PhonBuf8Index) then
            PhonNum8Index := PhonBuf8Index;
          MainFlag18Value := ConfFlag36Value;
          WriteAt(13, 1, NumberField(PhonNum8Index, 4));
          WriteAt(18, 1, PadRight(LongStr(PhonBuf8Index), 4));
        end;
        2:
          ToggleYesNo(30, 2, PhonFlagValue);
        3:
        begin
          HostNum2Count := ConfLong2Count;
          PhonLong17Count := ConfLong2Count;
          ShowPhoneBk2(60, HostNum2Value);
          if (word(LastKeyIndex)<>65535) then
          begin
            ShowPhoneBk2(60, PhonLong17Value);
            if ((word(LastKeyIndex)<>65535) and (ConfirmChoice('Replace '+LongStr(HostNum2Count)+' with '+LongStr(
  PhonLong17Count)+' ?', 0,
  0)<>0)) then
            begin
              for ConfNum7Word := PhonNum8Word to PhonBuf8Word do
              begin
                if (((PhonFlagValue=0) or ((PhonFlagValue<>0) and (PInteger(PhonBuf9Buffer[ConfNum7Index])^<>0))) and (
  PDataView(PhonBuf9Buffer[ConfNum7Index])^.Total=HostNum2Count))
  then
                  PDataView(PhonBuf9Buffer[ConfNum7Index])^.Total := PhonLong17Count;
              end;
            end;
          end;
        end;
        4:
        begin
          HostNum2Count := ConfLong2Count;
          ShowPhoneBk2(60, HostNum2Value);
          if ((word(LastKeyIndex)<>65535) and (ConfirmChoice('Are you sure ?', 0, 0)<>0)) then
          begin
            for ConfNum7Word := PhonNum8Word to PhonBuf8Word do
            begin
              if ((PhonFlagValue=0) or ((PhonFlagValue<>0) and (PInteger(PhonBuf9Buffer[ConfNum7Index])^<>0))) then
                PDataView(PhonBuf9Buffer[ConfNum7Index])^.Total := HostNum2Count;
            end;
          end;
        end;
        5:
        begin
          ConfFlag48Value := MainFlag16Value;
          ShowDialogsDevice(50, ConfFlag48Value);
          if ((word(LastKeyIndex)<>65535) and (ConfirmChoice('Are you sure ?', 0, 0)<>0)) then
          begin
            for ConfNum7Word := PhonNum8Word to PhonBuf8Word do
            begin
              if ((PhonFlagValue=0) or ((PhonFlagValue<>0) and (PInteger(PhonBuf9Buffer[ConfNum7Index])^<>0))) then
                PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val4 := ConfFlag48Value;
            end;
          end;
        end;
        6:
        begin
          ConfFlag48Value := 1;
          ShowPhoneBk(ConfFlag48Value);
          if ((LastKeyIndex<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0)) then
          begin
            for ConfNum7Word := PhonNum8Word to PhonBuf8Word do
            begin
              if ((PhonFlagValue=0) or ((PhonFlagValue<>0) and (PInteger(PhonBuf9Buffer[ConfNum7Index])^<>0))) then
                PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val17 := ConfFlag48Value;
            end;
          end;
        end;
        7:
        begin
          ConfFlag48Value := 1;
          ShowConfigDownload(ConfFlag48Value);
          if ((LastKeyIndex<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0)) then
          begin
            for ConfNum7Word := PhonNum8Word to PhonBuf8Word do
            begin
              if ((PhonFlagValue=0) or ((PhonFlagValue<>0) and (PInteger(PhonBuf9Buffer[ConfNum7Index])^<>0))) then
                PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val18 := ConfFlag48Value;
            end;
          end;
        end;
        8:
        begin
          ConfFlag48Value := UIFlag36Value;
          if ((ShowPhoneBkUser(ConfFlag48Value)<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0)) then
          begin
            for ConfNum7Word := PhonNum8Word to PhonBuf8Word do
            begin
              if ((PhonFlagValue=0) or ((PhonFlagValue<>0) and (PInteger(PhonBuf9Buffer[ConfNum7Index])^<>0))) then
                PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val16 := ConfFlag48Value;
            end;
          end;
        end;
        9:
        begin
          ConfFlag48Value := InfoFlag12Value;
          ConfNum8Index := RunWindows6(55, 6, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value, ConfFlag48Value);
          if ((ConfNum8Index<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0)) then
          begin
            for ConfNum7Word := PhonNum8Word to PhonBuf8Word do
            begin
              if ((PhonFlagValue=0) or ((PhonFlagValue<>0) and (PInteger(PhonBuf9Buffer[ConfNum7Index])^<>0))) then
                PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val25 := ConfFlag48Value;
            end;
          end;
        end;
        10:
        begin
          ConfFlag48Value := DialFlag40Value;
          ShowConfigTerminal(ConfFlag48Value, 0, 1);
          if ((LastKeyIndex<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0)) then
          begin
            for ConfNum7Word := PhonNum8Word to PhonBuf8Word do
            begin
              if ((PhonFlagValue=0) or ((PhonFlagValue<>0) and (PInteger(PhonBuf9Buffer[ConfNum7Index])^<>0))) then
                PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val10 := ConfFlag48Value;
            end;
          end;
        end;
        11:
        begin
          ConfFlag48Value := 1;
          ShowConfigDial(ConfFlag48Value);
          if ((LastKeyIndex<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0)) then
          begin
            for ConfNum7Word := PhonNum8Word to PhonBuf8Word do
            begin
              if ((PhonFlagValue=0) or ((PhonFlagValue<>0) and (PInteger(PhonBuf9Buffer[ConfNum7Index])^<>0))) then
                PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val12 := ConfFlag48Value;
            end;
          end;
        end;
        12:
        begin
          ConfFlag48Value := 1;
          ShowConfigDial2(ConfFlag48Value);
          if ((LastKeyIndex<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0)) then
          begin
            for ConfNum7Word := PhonNum8Word to PhonBuf8Word do
            begin
              if ((PhonFlagValue=0) or ((PhonFlagValue<>0) and (PInteger(PhonBuf9Buffer[ConfNum7Index])^<>0))) then
                PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val11 := ConfFlag48Value;
            end;
          end;
        end;
        13:
        begin
          for ConfNum7Word := PhonNum8Word to PhonBuf8Word do
            YW(PhonBuf9Buffer[ConfNum7Index])^ := 65535;
        end;
        14:
        begin
          ConfNum8Index := DrawWinPick3(30, 14, ConfFlag36Value, ConfFlag38Value, 2, 20, PhonFlag11Value);
          if ((ConfNum8Index<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0)) then
          begin
            for ConfNum7Word := PhonNum8Word to PhonBuf8Word do
            begin
              if (((PhonFlagValue=0) or ((PhonFlagValue<>0) and (PInteger(PhonBuf9Buffer[ConfNum7Index])^<>0))) and (
  PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val3<>0)) then
              begin
                PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp4 := TrimChars(PDataView(
  PhonBuf9Buffer[ConfNum7Index])^.Temp5, [45]);
                if (PhonFlag11Value>0) then
                  insert('-', PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp4, PhonFlag11Value);
              end;
            end;
          end;
        end;
        15:
        begin
          FileFlag15Value := 0;
          if ShowTermUtil3(FileFlag15Value, 'Search', 1) then
          begin
            FileFlag15Text := UpperString(FileFlag15Text);
            for ConfNum7Word := PhonNum8Word to PhonBuf8Word do
            begin
              if ((pos(FileFlag15Text, UpperString(PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp2))<>0) or ((pos(
  FileFlag15Text, UpperString(PDataView(
  PhonBuf9Buffer[ConfNum7Index])^.Temp5))<>0) or ((pos(FileFlag15Text, UpperString(PDataView(
  PhonBuf9Buffer[ConfNum7Index])^.Temp8))<>0) or ((pos(FileFlag15Text, UpperString(PDataView(
  PhonBuf9Buffer[ConfNum7Index])^.Temp10))<>0) or (pos(FileFlag15Text, UpperString(PDataView(
  PhonBuf9Buffer[ConfNum7Index])^.Temp12))<>0))))) then
                YW(PhonBuf9Buffer[ConfNum7Index])^ := 65535;
            end;
          end;
        end;
        16:
        begin
          for ConfNum7Word := PhonNum8Word to PhonBuf8Word do
          begin
            YW(PhonBuf9Buffer[ConfNum7Index])^ := 65535;
            for ConfNum8Word := 1 to PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val3 do
            begin
              case PDataView(PhonBuf9Buffer[ConfNum7Index])^.Buf2[ConfNum8Index] of
                48..57:
                  PInteger(PhonBuf9Buffer[ConfNum7Index])^ := 0;
              end;
            end;
          end;
        end;
        17:
        begin
          for ConfNum7Word := PhonNum8Word to PhonBuf8Word do
          begin
            if ((PhonFlagValue=0) or ((PhonFlagValue<>0) and (PInteger(PhonBuf9Buffer[ConfNum7Index])^<>0))) then
            begin
              if (PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val13<>0) then
                YW(PhonBuf9Buffer[ConfNum7Index])^ := 65535
              else
                PInteger(PhonBuf9Buffer[ConfNum7Index])^ := 0;
            end;
          end;
        end;
        18:
        begin
          FileFlag15Value := 0;
          SetDialogsPassword(FileFlag15Value);
          DialFlag6Value := 0;
          repeat
            ConfNum8Index := ShowTermUtil2(FileFlag15Value, 'Password', 24, AllCharsView);
          until ((ConfNum8Index=27) or DialogsAllocBufferPassword(FileFlag15Value, 255));
          DialFlag6Value := 1;
          if ((ConfNum8Index<>27) and ((word(ConfNum8Index)<>65535) and (ConfirmChoice('Are you sure ?', 0, 0)<>0))) then
          begin
            InfoFlag169Value := 1;
            for ConfNum7Word := PhonNum8Word to PhonBuf8Word do
            begin
              if (((PhonFlagValue=0) or ((PhonFlagValue<>0) and (PInteger(PhonBuf9Buffer[ConfNum7Index])^<>0))) and (
  PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val13<>0)) then
                InfoFlag169Value := 0;
            end;
            if (InfoFlag169Value=0) then
              InfoFlag169Value := ConfirmChoice('WARNING. Some of the password are used. Are you still sure ?', 0, 0);
            if (InfoFlag169Value<>0) then
            begin
              for ConfNum7Word := PhonNum8Word to PhonBuf8Word do
              begin
                if ((PhonFlagValue=0) or ((PhonFlagValue<>0) and (PInteger(PhonBuf9Buffer[ConfNum7Index])^<>0))) then
                  PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp9 := FileFlag15Text;
              end;
            end;
          end;
        end;
        19:
        begin
          if (ConfirmChoice('Are you sure ?', 0, 0)<>0) then
          begin
            for ConfNum7Word := PhonNum8Word to PhonBuf8Word do
            begin
              PDataView(PhonBuf9Buffer[ConfNum7Index])^.Idx := 0;
              PDataView(PhonBuf9Buffer[ConfNum7Index])^.Idx2 := 0;
            end;
          end;
        end;
        20:
        begin
          if (ConfirmChoice('Are you sure ?', 0, 0)<>0) then
          begin
            for ConfNum7Word := PhonNum8Word to PhonBuf8Word do
            begin
              if ((PhonFlagValue=0) or ((PhonFlagValue<>0) and (PInteger(PhonBuf9Buffer[ConfNum7Index])^<>0))) then
              begin
                PDataView(PhonBuf9Buffer[ConfNum7Index])^.Total5 := 0;
                PDataView(PhonBuf9Buffer[ConfNum7Index])^.Total6 := 0;
              end;
            end;
          end;
        end;
        21:
        begin
          if (ConfirmChoice('Are you sure ?', 0, 0)<>0) then
          begin
            for ConfNum7Word := PhonNum8Word to PhonBuf8Word do
            begin
              if ((PhonFlagValue=0) or ((PhonFlagValue<>0) and (PInteger(PhonBuf9Buffer[ConfNum7Index])^<>0))) then
                PDataView(PhonBuf9Buffer[ConfNum7Index])^.Total2 := 0;
            end;
          end;
        end;
        22:
        begin
          if (ConfirmChoice('Are you sure ?', 0, 0)<>0) then
          begin
            for ConfNum7Word := PhonNum8Word to PhonBuf8Word do
            begin
              if ((PhonFlagValue=0) or ((PhonFlagValue<>0) and (PInteger(PhonBuf9Buffer[ConfNum7Index])^<>0))) then
              begin
                PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val22 := 0;
                PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val23 := 0;
                PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val24 := 1;
              end;
            end;
          end;
        end;
        23:
        begin
          if (ConfirmChoice('Are you sure ?', 0, 0)<>0) then
          begin
            for ConfNum7Word := PhonNum8Word to PhonBuf8Word do
            begin
              if ((PhonFlagValue=0) or ((PhonFlagValue<>0) and (PInteger(PhonBuf9Buffer[ConfNum7Index])^<>0))) then
                PDataView(PhonBuf9Buffer[ConfNum7Index])^.Idx3 := 0;
            end;
          end;
        end;
      end;
      if (InfoFlag162Value>2) then
        LastKeyIndex := 27
      else
        LastKeyIndex := 0;
    end;
  until (LastKeyIndex=27);
  LastKeyIndex := 0;
  CloseWindow;
end;
{ Call the phonebook entry. }
procedure RunPhoneBk(Arg: integer);
  { Window for View/Edit phone entry. }
  procedure ShowPhoneBkEntry(Temp22: byte);
  begin
    case Temp22 of
      1:
        ToggleOnOff(75, 2, PDataView(PhonBuf9Buffer[Arg])^.Val22);
      2:
        ToggleOnOff(75, 3, PDataView(PhonBuf9Buffer[Arg])^.Val23);
      3:
        ToggleOnOff(75, 4, PDataView(PhonBuf9Buffer[Arg])^.Val24);
      4:
      begin
        ConfNum8Index := RunWindows6(53, 3, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value, PDataView(
  PhonBuf9Buffer[Arg])^.Val25);
        PutCellAttr(75, 5, PDataView(PhonBuf9Buffer[Arg])^.Val25);
      end;
    end;
    LastKeyIndex := 0;
  end;
begin
  if ReportLoginMacPassword(2) then
  begin
    WinPFlag6Value := 1;
    OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), ScreenRowsValue, ConfFlag33Value, ConfFlag35Value, 3, 0,
  ConfFlag34Value, ' View/Edit phone entry ');
    MainFlag18Value := ConfFlag33Value;
    WriteAt(0, (ScreenRowsValue - 2), PhonFlag6Ch+RepeatChar(FidoFlag6Value, 78)+PhonNum2Ch);
    if (ScreenRowsValue>25) then
      WriteAt(0, 23, ConfFlag5Ch+RepeatChar(FidoFlag6Value, 78)+ConfFlag6Ch);
    WriteAt(21, 0, ConfFlag3Ch);
    WriteAt(21, 23, ConfFlag4Ch);
    for ConfNum7Index := 1 to 22 do
      WriteAt(21, ConfNum7Value, '³');
    for ConfNum7Index := 1 to 6 do
      WriteAt(54, ConfNum7Value, '³');
    WriteAt(54, 7, 'À'+RepeatChar(196, 24)+'´');
    WriteAt(0, (ScreenRowsValue - 1), RepeatChar(32, 80));
    MainFlag18Value := ConfFlag35Value;
    WriteAt(56, 2, '1 Local Echo');
    WriteAt(56, 3, '2 StripHigh');
    WriteAt(56, 4, '3 Erase backspace');
    WriteAt(56, 5, '4 Color');
    ColourRect(56, 2, 56, 5, ConfFlag37Value);
    WriteAt(2, 1, 'System name');
    WriteAt(2, 2, 'Phone number');
    WriteAt(2, 3, 'Device');
    WriteAt(2, 4, 'User profile');
    WriteAt(2, 5, 'Password');
    WriteAt(2, 6, 'Opening hours');
    WriteAt(2, 7, 'Terminal');
    WriteAt(2, 8, 'Dial prefix');
    WriteAt(2, 9, 'Dial suffix');
    WriteAt(2, 10, 'Comm. information');
    WriteAt(2, 11, 'Autologin');
    WriteAt(2, 12, 'Comment 1');
    WriteAt(2, 13, 'Comment 2');
    WriteAt(2, 14, 'Download path');
    WriteAt(2, 15, 'Keyboard mapping');
    WriteAt(2, 16, 'Translation table');
    WriteAt(2, 17, 'Capture file');
    WriteAt(2, 18, 'Note file');
    WriteAt(2, 19, 'Clear last call');
    WriteAt(2, 20, 'Time used/Connects');
    WriteAt(2, 21, 'Transfer guess');
    WriteAt(2, 22, 'Costs used');
    ColourRect(2, 1, 2, 4, ConfFlag37Value);
    PutCellAttr(6, 5, ConfFlag37Value);
    PutCellAttr(2, 6, ConfFlag37Value);
    PutCellAttr(2, 7, ConfFlag37Value);
    PutCellAttr(12, 8, ConfFlag37Value);
    PutCellAttr(9, 9, ConfFlag37Value);
    PutCellAttr(2, 11, ConfFlag37Value);
    PutCellAttr(6, 14, ConfFlag37Value);
    WriteAt(23, 20, 'Time used:                Connects   :');
    WriteAt(23, 21, 'Upload kb:                Download kb:');
    WriteAt(23, 22, 'Total    :                This month :');
    WriteAt(31, 15, '.KBD');
    WriteAt(31, 16, '.XLT');
    WriteAt(31, 17, '.CAP');
    WriteAt(31, 18, '.NOT');
    PutCellAttr(2, 18, ConfFlag37Value);
    MainFlag18Value := ConfFlag36Value;
    WriteAt(23, 1, PDataView(PhonBuf9Buffer[Arg])^.Temp2);
    WriteAt(23, 2, PDataView(PhonBuf9Buffer[Arg])^.Temp5);
    WriteAt(23, 3, PadDialogsDevice(PDataView(PhonBuf9Buffer[Arg])^.Val4));
    WriteAt(23, 4, PString(@UserBuf24Buffer[PDataView(PhonBuf9Buffer[Arg])^.Val16].f)^);
    WriteAt(23, 5, GetTermUtil4(PDataView(PhonBuf9Buffer[Arg])^.Temp8));
    WriteAt(23, 6, ZeroPad((PDataView(PhonBuf9Buffer[Arg])^.Num7 div 60), 2)+':'+ZeroPad((PDataView(
  PhonBuf9Buffer[Arg])^.Num7 mod 60), 2)+
  ' - '+ZeroPad((PDataView(PhonBuf9Buffer[Arg])^.Num8 div 60), 2)+':'+ZeroPad((PDataView(PhonBuf9Buffer[Arg])^.Num8 mod
  60), 2));
    WriteAt(23, 7, copy(GetDialogsTerminal(ConfFlag44Buffer[PDataView(PhonBuf9Buffer[Arg])^.Val10].f), 1, 12));
    WriteAt(23, 8, PString(@ModeBuf15Buffer[PDataView(PhonBuf9Buffer[Arg])^.Val12].f)^);
    WriteAt(23, 9, PString(@ConfBuf7Buffer[PDataView(PhonBuf9Buffer[Arg])^.Val11].f)^);
    WriteAt(23, 10, LongStr(PDataView(PhonBuf9Buffer[Arg])^.Total)+' '+LongStr(PDataView(PhonBuf9Buffer[Arg])^.Val7)+
  PDataView(PhonBuf9Buffer[Arg])^.Temp6+
  LongStr(PDataView(PhonBuf9Buffer[Arg])^.Val8));
    if (PDataView(PhonBuf9Buffer[Arg])^.Val17=0) then
      WriteAt(23, 11, 'Autologin disabled')
    else
      WriteAt(23, 11, PString(@UserBuf23Buffer[PDataView(PhonBuf9Buffer[Arg])^.Val17].f)^);
    WriteAt(23, 12, PDataView(PhonBuf9Buffer[Arg])^.Temp10);
    WriteAt(23, 13, PDataView(PhonBuf9Buffer[Arg])^.Temp12);
    WriteAt(23, 14, PString(@ConfBuf8Buffer[PDataView(PhonBuf9Buffer[Arg])^.Val18].f)^);
    WriteAt(23, 15, PDataView(PhonBuf9Buffer[Arg])^.Temp7);
    WriteAt(23, 16, PDataView(PhonBuf9Buffer[Arg])^.Temp14);
    WriteAt(23, 17, PDataView(PhonBuf9Buffer[Arg])^.Temp15);
    WriteAt(23, 18, PDataView(PhonBuf9Buffer[Arg])^.Temp17);
    if (PDataView(PhonBuf9Buffer[Arg])^.Idx<>0) then
    begin
      DaysToDate(PDataView(PhonBuf9Buffer[Arg])^.Idx, InfoNum27Value);
      WriteAt(23, 19, NumberField(InfoBuf214Word, 2)+'-'+PString(@MonthAbbrevBuffer[InfoNum28Index].f)^+'-'+LongStr(
  InfoNum27Word)+'  '+PadCallStat(PDataView(
  PhonBuf9Buffer[Arg])^.Idx2)+' ('+LongStr((StarNum7Word - PDataView(PhonBuf9Buffer[Arg])^.Num9))+' days ago)');
    end;
    WriteAt(36, 20, PadTermUtil(PDataView(PhonBuf9Buffer[Arg])^.Total2));
    WriteAt(64, 20, LongStr(PDataView(PhonBuf9Buffer[Arg])^.Num10));
    WriteAt(36, 21, LongStr(PDataView(PhonBuf9Buffer[Arg])^.Total3));
    WriteAt(64, 21, LongStr(PDataView(PhonBuf9Buffer[Arg])^.Total4));
    WriteAt(36, 22, StrUtilDeleteText4(PDataView(PhonBuf9Buffer[Arg])^.Total5));
    WriteAt(64, 22, StrUtilDeleteText4(PDataView(PhonBuf9Buffer[Arg])^.Total6));
    WriteAt(75, 2, OnOff(PDataView(PhonBuf9Buffer[Arg])^.Val22));
    WriteAt(75, 3, OnOff(PDataView(PhonBuf9Buffer[Arg])^.Val23));
    WriteAt(75, 4, OnOff(PDataView(PhonBuf9Buffer[Arg])^.Val24));
    WriteAt(75, 5, 'þ');
    PutCellAttr(75, 5, PDataView(PhonBuf9Buffer[Arg])^.Val25);
    WriteColourAt(0, (ScreenRowsValue - 1), 7, '  ');
    repeat
      SetHelpTopic('PHONEBOO.HLP', '^t View/Edit phone entry ^m');      { Select help for this screen. }
      HelpBuf4Ptr := @ShowContextHelp;
      PhonFlag5Value := (CentreColValue - 37);
      PhonFlag4Value := 78;
      if (PhonFlag7Value=1) then
      begin
        FormatHelpListFiles(30);
        for ConfNum7Index := 1 to 22 do
          ConfFlag19Buffer[ConfNum7Index] := PhoneKeysBuffer[ConfNum7Index];
        ConfFlag2Value := 1;
        for ConfNum7Index := 1 to 4 do
          ConfNumBuffer[ConfNum7Index] := (ConfNum7Index + 48);
        UINum12Index := 339;
        UINum13Index := 331;
        FidoNum3Index := 333;
        FidoNum4Index := 305;
        PhonNum4Index := 9;
        PhonNum5Index := 294;
        PhonBuf4Index := 271;
        LastKeyIndex := PickItem(1, 22, PhonFlag8Value, ConfFlag39Value, 1, 20, 1);
        if ((LastKeyWord>=49) and (LastKeyWord<=52)) then
          ShowPhoneBkEntry((LastKeyIndex - 48))
        else
        begin
          if ((LastKeyIndex=331) or ((LastKeyIndex=333) or ((LastKeyIndex=9) or (LastKeyIndex=271)))) then
            PhonFlag7Value := 2
          else
          begin
            if (LastKeyIndex=305) then
            begin
              if (InfoFlag6Value<>0) then
                ShowDialogsConfiguration
              else
              begin
                if (PDataView(PhonBuf9Buffer[Arg])^.Val21=0) then
                  ShowErrorMessage('No notefile defined', 1)
                else
                begin
                  if ReportDialogsEditor(InfoBuf64Text+PDataView(PhonBuf9Buffer[Arg])^.Temp17+'.NOT') then;
                end;
              end;
            end
            else
            begin
              if (LastKeyIndex=294) then
              begin
                if (PDataView(PhonBuf9Buffer[Arg])^.Val20=0) then
                  ShowErrorMessage('No capturefile defined for this entry', 1)
                else
                begin
                  if ReportDialogsEditor(SetuBuf19Text+PDataView(PhonBuf9Buffer[Arg])^.Temp15+'.CAP') then;
                end;
              end
              else
              begin
                if (((LastKeyIndex<>27) and (LastKeyIndex<>339)) or (((PhonFlag8Value=15) or (PhonFlag8Value=16)) and (
  LastKeyIndex=339))) then
                begin
                  case PhonFlag8Value of
                    1:
                      ConfNum8Index := GetTermUtil(23, 1, 30, PDataView(PhonBuf9Buffer[Arg])^.Temp3);
                    2:
                      ConfNum8Index := GetTermUtil(23, 2, 24, PDataView(PhonBuf9Buffer[Arg])^.Temp4);
                    3:
                    begin
                      ShowDialogsDevice(50, PDataView(PhonBuf9Buffer[Arg])^.Val4);
                      WriteColourAt(23, 3, ConfFlag36Value, PadDialogsDevice(PDataView(PhonBuf9Buffer[Arg])^.Val4));
                    end;
                    4:
                    begin
                      ConfNum8Index := ShowPhoneBkUser(PDataView(PhonBuf9Buffer[Arg])^.Val16);
                      WriteColourAt(23, 4, ConfFlag36Value, PadRight(PString(@UserBuf24Buffer[PDataView(
  PhonBuf9Buffer[Arg])^.Val16].f)^, 30));
                    end;
                    5:
                    begin
                      SetDialogsPassword(PDataView(PhonBuf9Buffer[Arg])^.Val13);
                      DialFlag6Value := 0;
                      repeat
                        ConfNum8Index := RunWinPick4(23, 5, ConfFlag36Value, ConfFlag38Value, 24, PDataView(
  PhonBuf9Buffer[Arg])^.Temp9, AllCharsView);
                      until ((ConfNum8Index=27) or DialogsAllocBufferPassword(PDataView(PhonBuf9Buffer[Arg])^.Val13, 24));
                      DialFlag6Value := 1;
                      if (PDataView(PhonBuf9Buffer[Arg])^.Val13=0) then
                        fillchar(PDataView(PhonBuf9Buffer[Arg])^.Val13, 25, 0);
                      WriteAt(23, 5, PadRight(GetTermUtil4(PDataView(PhonBuf9Buffer[Arg])^.Temp8), 24));
                    end;
                    6:
                    begin
                      FileFlag15Text := ZeroPad((PDataView(PhonBuf9Buffer[Arg])^.Num7 div 60), 2)+':'+ZeroPad((PDataView(
  PhonBuf9Buffer[Arg])^.Num7 mod
  60), 2);
                      ConfNum8Index := RunWinPick4(23, 6, ConfFlag36Value, ConfFlag38Value, 5, FileFlag15Text, (
  ConfigCharsView+[58]));
                      TermUtilCopyText(FileFlag15Text, PDataView(PhonBuf9Buffer[Arg])^.Val14);
                      WriteColourAt(23, 6, ConfFlag36Value, ZeroPad((PDataView(PhonBuf9Buffer[Arg])^.Num7 div 60), 2)+':'+
  ZeroPad((PDataView(
  PhonBuf9Buffer[Arg])^.Num7 mod 60), 2));
                      if (ConfNum8Index<>27) then
                      begin
                        FileFlag15Text := ZeroPad((PDataView(PhonBuf9Buffer[Arg])^.Num8 div 60), 2)+':'+ZeroPad((
  PDataView(PhonBuf9Buffer[Arg])^.Num8 mod
  60), 2);
                        ConfNum8Index := RunWinPick4(31, 6, ConfFlag36Value, ConfFlag38Value, 5, FileFlag15Text, (
  ConfigCharsView+[58]));
                        TermUtilCopyText(FileFlag15Text, PDataView(PhonBuf9Buffer[Arg])^.Val15);
                        WriteColourAt(31, 6, ConfFlag36Value, ZeroPad((PDataView(PhonBuf9Buffer[Arg])^.Num8 div 60), 2)+
  ':'+ZeroPad((PDataView(
  PhonBuf9Buffer[Arg])^.Num8 mod 60), 2));
                      end;
                    end;
                    7:
                    begin
                      ShowConfigTerminal(PDataView(PhonBuf9Buffer[Arg])^.Val10, 0, 1);
                      WriteColourAt(23, 7, ConfFlag36Value, PadRight(copy(GetDialogsTerminal(ConfFlag44Buffer[PDataView(
  PhonBuf9Buffer[Arg])^.Val10].f), 1, 12), 12));
                    end;
                    8:
                    begin
                      ShowConfigDial(PDataView(PhonBuf9Buffer[Arg])^.Val12);
                      WriteColourAt(23, 8, ConfFlag36Value, PadRight(PString(@ModeBuf15Buffer[PDataView(
  PhonBuf9Buffer[Arg])^.Val12].f)^, 30));
                    end;
                    9:
                    begin
                      ShowConfigDial2(PDataView(PhonBuf9Buffer[Arg])^.Val11);
                      WriteColourAt(23, 9, ConfFlag36Value, PadRight(PString(@ConfBuf7Buffer[PDataView(
  PhonBuf9Buffer[Arg])^.Val11].f)^, 25));
                    end;
                    10:
                    begin
                      ShowPhoneBk2(24, PDataView(PhonBuf9Buffer[Arg])^.Val5);
                      if (word(LastKeyIndex)<>65535) then
                        ShowConfig2(24, PDataView(PhonBuf9Buffer[Arg])^.Val7);
                      if (word(LastKeyIndex)<>65535) then
                        ShowConfig4(24, PDataView(PhonBuf9Buffer[Arg])^.Val6, 1);
                      if (word(LastKeyIndex)<>65535) then
                        ShowConfig3(24, PDataView(PhonBuf9Buffer[Arg])^.Val8);
                      WriteColourAt(23, 10, ConfFlag36Value, PadRight(LongStr(PDataView(PhonBuf9Buffer[Arg])^.Total)+' '+
  LongStr(PDataView(
  PhonBuf9Buffer[Arg])^.Val7)+PDataView(PhonBuf9Buffer[Arg])^.Temp6+LongStr(PDataView(PhonBuf9Buffer[Arg])^.Val8), 18));
                    end;
                    11:
                    begin
                      ShowPhoneBk(PDataView(PhonBuf9Buffer[Arg])^.Val17);
                      MainFlag18Value := ConfFlag36Value;
                      if (PDataView(PhonBuf9Buffer[Arg])^.Val17=0) then
                        WriteAt(23, 11, PadRight('Autologin disabled', 40))
                      else
                        WriteAt(23, 11, PadRight(PString(@UserBuf23Buffer[PDataView(PhonBuf9Buffer[Arg])^.Val17].f)^,
  40));
                      LastKeyIndex := 0;
                    end;
                    12:
                      ConfNum8Index := GetTermUtil(23, 12, 40, PDataView(PhonBuf9Buffer[Arg])^.Temp11);
                    13:
                      ConfNum8Index := GetTermUtil(23, 13, 40, PDataView(PhonBuf9Buffer[Arg])^.Temp13);
                    14:
                    begin
                      ShowConfigDownload(PDataView(PhonBuf9Buffer[Arg])^.Val18);
                      DialFlag39Value := PDataView(PhonBuf9Buffer[Arg])^.Val18;
                      WriteColourAt(23, 14, ConfFlag36Value, PadRight(PString(@ConfBuf8Buffer[PDataView(
  PhonBuf9Buffer[Arg])^.Val18].f)^, 47));
                    end;
                    15:
                    begin
                      if (LastKeyIndex=339) then
                        PDataView(PhonBuf9Buffer[Arg])^.Val9 := 0
                      else
                        RunConfig('Keyboards', InfoBuf64Text, 'KBD', PDataView(PhonBuf9Buffer[Arg])^.Val9);
                      WriteColourAt(23, 15, ConfFlag36Value, PadRight(PDataView(PhonBuf9Buffer[Arg])^.Temp7, 8));
                    end;
                    16:
                    begin
                      if (LastKeyIndex=339) then
                        PDataView(PhonBuf9Buffer[Arg])^.Val19 := 0
                      else
                        TermUIWriteBlock(PDataView(PhonBuf9Buffer[Arg])^.Val19);
                      WriteColourAt(23, 16, ConfFlag36Value, PadRight(PDataView(PhonBuf9Buffer[Arg])^.Temp14, 8));
                    end;
                    17:
                    begin
                      if (PDataView(PhonBuf9Buffer[Arg])^.Val20=0) then
                        PDataView(PhonBuf9Buffer[Arg])^.Temp16 := UpperString(copy(TrimChars(PDataView(
  PhonBuf9Buffer[Arg])^.Temp2, (AllCharsView-[48..57, 65..90,
  97..122])), 1, 8));
                      HelpFlagValue := 1;
                      ConfNum8Index := RunWinPick4(23, 17, ConfFlag36Value, ConfFlag38Value, 8, PDataView(
  PhonBuf9Buffer[Arg])^.Temp16, (AllCharsView-UtilityCharsView));
                      HelpFlagValue := 0;
                    end;
                    18:
                    begin
                      if (InfoFlag6Value<>0) then
                        ShowDialogsConfiguration
                      else
                      begin
                        if (PDataView(PhonBuf9Buffer[Arg])^.Val21=0) then
                          PDataView(PhonBuf9Buffer[Arg])^.Temp18 := UpperString(copy(TrimChars(PDataView(
  PhonBuf9Buffer[Arg])^.Temp2, (AllCharsView-[48..57,
  65..90, 97..122])), 1, 8));
                        HelpFlagValue := 1;
                        ConfNum8Index := RunWinPick4(23, 18, ConfFlag36Value, ConfFlag38Value, 8, PDataView(
  PhonBuf9Buffer[Arg])^.Temp18, (AllCharsView-UtilityCharsView));
                        HelpFlagValue := 0;
                      end;
                    end;
                    19:
                    begin
                      PDataView(PhonBuf9Buffer[Arg])^.Idx := 0;
                      PDataView(PhonBuf9Buffer[Arg])^.Idx2 := 0;
                      MainFlag18Value := ConfFlag36Value;
                      ProcessWindows3(23, 19, 32, 40);
                    end;
                    20:
                    begin
                      WriteAt(36, 20, RepeatChar(32, 9));
                      ConfNum8Index := DrawWinPick6(36, 20, ConfFlag36Value, ConfFlag38Value, 8, 99999999, PDataView(
  PhonBuf9Buffer[Arg])^.Val27);
                      WriteAt(36, 20, PadTermUtil(PDataView(PhonBuf9Buffer[Arg])^.Total2));
                      if (ConfNum8Index<>27) then
                        ConfNum8Index := DrawWinPick4(64, 20, ConfFlag36Value, ConfFlag38Value, 5, (-1), PDataView(
  PhonBuf9Buffer[Arg])^.Val26);
                    end;
                    21:
                    begin
                      ConfNum8Index := DrawWinPick6(36, 21, ConfFlag36Value, ConfFlag38Value, 8, 99999999, PDataView(
  PhonBuf9Buffer[Arg])^.Val28);
                      if (ConfNum8Index<>27) then
                        ConfNum8Index := DrawWinPick6(64, 21, ConfFlag36Value, ConfFlag38Value, 8, 99999999, PDataView(
  PhonBuf9Buffer[Arg])^.Val29);
                    end;
                    22:
                    begin
                      ConfNum8Index := DrawWinPick7(36, 22, ConfFlag36Value, ConfFlag38Value, 8, 99999999, PDataView(
  PhonBuf9Buffer[Arg])^.Val30);
                      if (ConfNum8Index<>27) then
                        ConfNum8Index := DrawWinPick7(64, 22, ConfFlag36Value, ConfFlag38Value, 8, 99999999, PDataView(
  PhonBuf9Buffer[Arg])^.Val31);
                    end;
                  end;
                  LastKeyIndex := 0;
                end;
              end;
            end;
          end;
        end;
      end
      else
      begin
        if (PhonFlag7Value=2) then
        begin
          for ConfNum7Index := 1 to 4 do
            ConfFlag19Buffer[ConfNum7Index] := (ConfNum7Index + 48);
          ConfFlag2Value := 1;
          ConfNum2Index := 331;
          ConfNum3Index := 333;
          PhonNum4Index := 9;
          PhonNum5Index := 271;
          FormatHelpListFiles(31);
          LastKeyIndex := PickItem(2, 4, PhonFlag9Value, ConfFlag39Value, 58, 72, 1);
          if ((LastKeyIndex=331) or ((LastKeyIndex=333) or ((LastKeyIndex=9) or (LastKeyIndex=271)))) then
            PhonFlag7Value := 1
          else
          begin
            if (LastKeyIndex<>27) then
              ShowPhoneBkEntry(PhonFlag9Value);
          end;
        end;
      end;
    until (LastKeyIndex=27);
    LastKeyIndex := 0;
    CloseWindow;
  end;
end;
{ Fold the text to upper case. }
procedure UpperPhoneBk(Arg: string);
var Num14: word;
  Idx6: integer absolute Num14;
  Val33: byte absolute Num14;
  Temp23: TDataView absolute Arg;
begin
  for Num14 := 1 to PhonNum6Word do
    PInteger(PhonBuf9Buffer[Idx6])^ := 0;
  if ((Temp23.Val<>0) and GetStrUtil8((AllCharsView-[32, 44, 48..57, 59]), Arg)) then
  begin
    Arg := UpperString(Arg);
    for Num14 := 1 to PhonNum6Word do
    begin
      if (pos(Arg, UpperString(PDataView(PhonBuf9Buffer[Idx6])^.Temp2))<>0) then
        YW(PhonBuf9Buffer[Idx6])^ := 65535;
    end;
  end
  else
  begin
    Arg := ReplaceChars(Arg, [44, 59], 32);
    Idx6 := 1;
    repeat
      FileFlag16Text := WordAt(Arg, Val33);
      if ((StrUtilParseNumber(FileFlag16Text)>0) and (PhonNum6Index>=StrUtilParseNumber(FileFlag16Text))) then
        YW(PhonBuf9Buffer[word(StrUtilParseNumber(FileFlag16Text))])^ := 65535;
      inc(Idx6);
    until (FileFlag16Value=0);
  end;
end;
{ Call the phonebook entry. }
procedure RunPhoneBk5;
label Branch;
  { Write the text in the active window. }
  procedure DrawPhoneBk(QA: integer; Temp22: integer);
  var Num15: word absolute Temp22;
  begin
    if (Num15>0) then
    begin
      if (PInteger(PhonBuf9Buffer[Temp22])^<>0) then
        FileFlag15Text := SetuFlag17Ch
      else
        FileFlag15Text := ' ';
      FileFlag15Text := FileFlag15Text+NumberField(Num15, 3)+'  '+PadRight(PDataView(PhonBuf9Buffer[Temp22])^.Temp2, 30)+
  ' ';
      case PhonFlag14Value of
        1:
        begin
          FileFlag15Text := FileFlag15Text+PadRight(PDataView(PhonBuf9Buffer[Temp22])^.Temp5, 25);
          if (PDataView(PhonBuf9Buffer[Temp22])^.Val3<>0) then
          begin
            FileFlag15Text := FileFlag15Text+NumberField(PDataView(PhonBuf9Buffer[Temp22])^.Total, 7)+' '+LongStr(
  PDataView(PhonBuf9Buffer[Temp22])^.Val7)+'-'+PDataView(
  PhonBuf9Buffer[Temp22])^.Temp6+'-'+LongStr(PDataView(PhonBuf9Buffer[Temp22])^.Val8)+' ';
            if (PDataView(PhonBuf9Buffer[Temp22])^.Val22<>0) then
              FileFlag15Text := FileFlag15Text+'E'
            else
              FileFlag15Text := FileFlag15Text+' ';
            if (PDataView(PhonBuf9Buffer[Temp22])^.Val23<>0) then
              FileFlag15Text := FileFlag15Text+'S'
            else
              FileFlag15Text := FileFlag15Text+' ';
            if (PDataView(PhonBuf9Buffer[Temp22])^.Val24<>0) then
              FileFlag15Text := FileFlag15Text+' '
            else
              FileFlag15Text := FileFlag15Text+'R';
          end;
        end;
        2:
          FileFlag15Text := FileFlag15Text+PDataView(PhonBuf9Buffer[Temp22])^.Temp10;
        3:
          FileFlag15Text := FileFlag15Text+PDataView(PhonBuf9Buffer[Temp22])^.Temp12;
        4:
          FileFlag15Text := FileFlag15Text+PadRight(GetTermUtil4(PDataView(PhonBuf9Buffer[Temp22])^.Temp8), 28)+PadRight(
  ZeroPad((PDataView(PhonBuf9Buffer[Temp22])^.Num7
  div 60), 2)+InfoFlag29Text+ZeroPad((PDataView(PhonBuf9Buffer[Temp22])^.Num7 mod 60), 2), 5)+' - '+PadRight(ZeroPad((
  PDataView(PhonBuf9Buffer[Temp22])^.Num8
  div 60), 2)+InfoFlag29Text+ZeroPad((PDataView(PhonBuf9Buffer[Temp22])^.Num8 mod 60), 2), 5);
        5:
        begin
          FileFlag15Text := FileFlag15Text+PadRight(PString(@UserBuf24Buffer[PDataView(
  PhonBuf9Buffer[Temp22])^.Val16].f)^, 32);
          if (PDataView(PhonBuf9Buffer[Temp22])^.Val20<>0) then
            FileFlag15Text := FileFlag15Text+SetuFlag17Ch
          else
            FileFlag15Text := FileFlag15Text+' ';
          FileFlag15Text := FileFlag15Text+'   ';
          if (PDataView(PhonBuf9Buffer[Temp22])^.Val21<>0) then
            FileFlag15Text := FileFlag15Text+SetuFlag17Ch;
        end;
        6:
          FileFlag15Text := FileFlag15Text+PadRight(copy(PString(@ModeBuf15Buffer[PDataView(
  PhonBuf9Buffer[Temp22])^.Val12].f)^, 1, 30), 31)+copy(PString(@ConfBuf7Buffer[PDataView(
  PhonBuf9Buffer[Temp22])^.Val11].f)^, 1, 11);
        7:
        begin
          if (PDataView(PhonBuf9Buffer[Temp22])^.Idx=0) then
            FileFlag15Text := FileFlag15Text+RepeatChar(32, 30)
          else
          begin
            DaysToDate(PDataView(PhonBuf9Buffer[Temp22])^.Idx, InfoNum27Value);
            FileFlag15Text := FileFlag15Text+NumberField(InfoBuf214Word, 2)+'-'+PString(
  @MonthAbbrevBuffer[InfoNum28Index].f)^+'-'+NumberField(InfoNum27Word, 2)+'  '+PadCallStat(PDataView(
  PhonBuf9Buffer[Temp22])^.Idx2)+'  ';
            case (StarNum7Index - PDataView(PhonBuf9Buffer[Temp22])^.Idx) of
              0:
                FileFlag15Text := FileFlag15Text+'      Today';
              1:
                FileFlag15Text := FileFlag15Text+'  Yesterday';
            else
              FileFlag15Text := FileFlag15Text+'       '+NumberField((StarNum7Word - PDataView(
  PhonBuf9Buffer[Temp22])^.Num9), 4);
            end;
          end;
          if (PDataView(PhonBuf9Buffer[Temp22])^.Num10>0) then
            FileFlag15Text := FileFlag15Text+'   '+NumberField(PDataView(PhonBuf9Buffer[Temp22])^.Num10, 8);
        end;
        8:
        begin
          if (PDataView(PhonBuf9Buffer[Temp22])^.Total2<>0) then
            FileFlag15Text := FileFlag15Text+PadRight(PadTermUtil(PDataView(PhonBuf9Buffer[Temp22])^.Total2), 9)
          else
            FileFlag15Text := FileFlag15Text+'         ';
          FileFlag15Text := FileFlag15Text+'  ';
          if (PDataView(PhonBuf9Buffer[Temp22])^.Total5<>0) then
            FileFlag15Text := FileFlag15Text+StrUtilDeleteText4(PDataView(PhonBuf9Buffer[Temp22])^.Total5)
          else
            FileFlag15Text := FileFlag15Text+'        ';
          FileFlag15Text := FileFlag15Text+'   ';
          if (PDataView(PhonBuf9Buffer[Temp22])^.Total4<>0) then
            FileFlag15Text := FileFlag15Text+NumberField(PDataView(PhonBuf9Buffer[Temp22])^.Total4, 8)
          else
            FileFlag15Text := FileFlag15Text+'        ';
          FileFlag15Text := FileFlag15Text+'   ';
          if (PDataView(PhonBuf9Buffer[Temp22])^.Total3<>0) then
            FileFlag15Text := FileFlag15Text+NumberField(PDataView(PhonBuf9Buffer[Temp22])^.Total3, 8)
          else
            FileFlag15Text := FileFlag15Text+'        ';
        end;
        9:
          FileFlag15Text := FileFlag15Text+copy(GetDialogsTerminal(ConfFlag44Buffer[PDataView(
  PhonBuf9Buffer[Temp22])^.Val10].f), 1, 12)+'   '+PadDialogsDevice(PDataView(
  PhonBuf9Buffer[Temp22])^.Val4);
      end;
      MainFlag18Value := PDataView(PhonBuf9Buffer[Temp22])^.Val25;
      if ((PhonNum3Value<>0) and ((SwapFlagsIndex<>0) and (((PDataView(PhonBuf9Buffer[Temp22])^.Num9 +
  SwapFlagsWord)<StarNum7Word) and (PDataView(PhonBuf9Buffer[Temp22])^.Idx<>0))))
  then
        MainFlag18Value := (MainFlag18Value or 128);
      WriteAt(1, (QA + 3), PadRight(FileFlag15Text, 80));
    end;
  end;
  { Write the text in the active window. }
  procedure DrawPhoneBkName;
  begin
    MainFlag18Value := InfoFlag11Value;
    WriteAt(1, 1, XferFlag6Ch+RepeatChar(32, 78)+XferFlag7Ch);
    FileFlag15Text := ' '+PhonBuf15Text+' ';
    if (PhonBuf6Value<>0) then
      FileFlag15Text := FileFlag15Text+'( '+PhonBuf6Text+' ) ';
    WriteAt((word((80 - FileFlag15Value)) div 2), 1, FileFlag15Text);
    FileFlag15Value := 0;
    WriteAt(1, 2, XferFlag6Ch+'  #  Name ');
    case PhonFlag14Value of
      1:
        FileFlag15Text := FileFlag15Text+'Phone Number                Baud Comm.';
      2:
        FileFlag15Text := FileFlag15Text+'Comment 1';
      3:
        FileFlag15Text := FileFlag15Text+'Comment 2';
      4:
        FileFlag15Text := FileFlag15Text+'Password                    Opening hours';
      5:
        FileFlag15Text := FileFlag15Text+'Username to use at login        Cap Note';
      6:
        FileFlag15Text := FileFlag15Text+'Prefix                         Suffix';
      7:
        FileFlag15Text := FileFlag15Text+'   Last called        Days ago   Connects';
      8:
        FileFlag15Text := FileFlag15Text+'Time used     '+StrUtilCopyData(UserBuf32Text, 5)+'  Downloads    Uploads';
      9:
        FileFlag15Text := FileFlag15Text+'Terminal       Device';
    end;
    WriteAt(38, 2, PadRight(FileFlag15Text, 42)+XferFlag7Ch);
    WriteAt(28, 2, '°°°°°°°°° ');
    MainFlag18Value := InfoFlag12Value;
    WriteAt((PhonFlag14Value + 27), 2, #29);
  end;
  { Write the text in the active window. }
  procedure DrawPhoneBk2;
  begin
    MainFlag18Value := InfoFlag11Value;
    WriteAt(12, 2, '°°°°°°°°°°°°°°° ');
    PhonBuf12Index := 1;
    if (PhonNum6Index>0) then
    begin
      HostNum2Count := PhonNum7Index;
      PhonLong17Count := PhonNum6Index;
      HostNum2Count := ((HostNum2Count * 100) div PhonLong17Count);
      PhonLong17Count := ((HostNum2Count * 15) div 100);
      PhonBuf12Index := PhonLong17Index;
      if (PhonBuf12Index<1) then
        PhonBuf12Index := 1;
      if (PhonBuf12Index>15) then
        PhonBuf12Index := 15;
    end;
    if (PhonNum6Index=1) then
      PhonBuf12Index := 1;
    if (PhonNum7Index=1) then
      PhonBuf12Index := 1;
    MainFlag18Value := InfoFlag12Value;
    WriteAt((PhonBuf12Index + 11), 2, #18);
  end;
  { Paint phone bk. }
  procedure PaintPhoneBk;
  begin
    ColourRect(1, (PhonFlag13View + 3), 80, (PhonFlag13View + 3), InfoFlag13Value);
  end;
  { Call the phonebook entry. }
  procedure RunPhoneBk2;
  begin
    DrawPhoneBk(PhonFlag13View, PhonNum7Index);
  end;
  { Allow for the current screen height. }
  procedure RunPhoneBk3;
  begin
    if (PhonFlag13View>1) then
    begin
      RunPhoneBk2;
      dec(PhonFlag13Value);
      dec(PhonNum7Index);
      PaintPhoneBk;
    end
    else
    begin
      if (PhonNum7Index>1) then
      begin
        RunPhoneBk2;
        DispatchWindows(2, 1, 4, 80, (ScreenRowsValue - 3), 1, InfoFlag12Value);
        dec(PhonNum7Index);
        DrawPhoneBk(PhonFlag13View, PhonNum7Index);
        PaintPhoneBk;
      end;
    end;
  end;
  { Allow for the current screen height. }
  procedure RunPhoneBk4;
  begin
    if (PhonNum7Index<PhonNum6Index) then
    begin
      if (PhonFlag13View<PhonFlag10View) then
      begin
        RunPhoneBk2;
        inc(PhonFlag13Value);
        inc(PhonNum7Index);
        PaintPhoneBk;
      end
      else
      begin
        RunPhoneBk2;
        DispatchWindows(1, 1, 4, 80, (ScreenRowsValue - 3), 1, InfoFlag12Value);
        inc(PhonNum7Index);
        DrawPhoneBk(PhonFlag13View, PhonNum7Index);
        PaintPhoneBk;
      end;
    end;
  end;
  { Process the phonebook entry. }
  procedure ProcessPhoneBk;
  var Idx7: integer;
  begin
    if (PhonNum7Index>PhonNum6Index) then
      PhonNum7Index := PhonNum6Index;
    if (PhonNum7Index<1) then
      PhonNum7Index := 1;
    if (PhonFlag13View>PhonNum7Index) then
      PhonFlag13Value := PhonNum7Value
    else
    begin
      if (PhonFlag13View>PhonFlag10View) then
        PhonFlag13Value := PhonFlag10Value;
    end;
    if (PhonFlag13View<1) then
      PhonFlag13Value := 1;
    if (PhonNum6Index=0) then
      ProcessWindows2(1, 4, 80, (PhonFlag10View + 3), InfoFlag12Value, 32)
    else
    begin
      for Idx7 := 1 to PhonFlag10View do
      begin
        if (((PhonNum7Index - PhonFlag13View) + Idx7)<=PhonNum6Index) then
          DrawPhoneBk(Idx7, ((PhonNum7Index - PhonFlag13View) + Idx7))
        else
          ProcessWindows2(1, (Idx7 + 3), 80, (Idx7 + 3), InfoFlag12Value, 32);
      end;
    end;
    PaintPhoneBk;
    DrawPhoneBk2;
  end;
  { Allow for the current screen height. }
  function ClosePhoneBkDial(QC: byte; Temp22: string): boolean;
  var Temp24: TDataView absolute Temp22;
  begin
    ClosePhoneBkDial := false;
    PhonFlag2Value := 0;
    LastKeyIndex := ShowTermUtil2(Temp24.Val, 'Quick dialing, enter numbers/keyword to dial', 60, AllCharsView);
    if (LastKeyIndex=27) then
      Temp24.Val := 0;
    LastKeyIndex := 0;
    if (Temp24.Val<>0) then
    begin
      if ((ConfFlag32Value<>0) and ((ScreenRowsValue=43) or (ScreenRowsValue=50))) then
      begin
        RunWindows;
        SetDialogs2;
        RunTermUtil5(StarFlag16Value, StarFlag17Value);
      end;
      UpperPhoneBk(Temp22);
      if (QC<>0) then
        CloseWindow;
      RunDialer(1);
      ClosePhoneBkDial := true;
    end;
  end;
  { Window for Speed search. }
  procedure PhoneBkAllocBufferEntry;
  begin
    if ((PhonNum6Index>0) and (PhonNum7Index<=PhonNum6Index)) then
    begin
      InfoFlag169Value := 1;
      if ((PDataView(PhonBuf9Buffer[PhonNum7Index])^.Val2<>0) or (PDataView(PhonBuf9Buffer[PhonNum7Index])^.Val3<>0)) then
        InfoFlag169Value := ConfirmChoice('Delete entry ?', 0, 1);
      if (InfoFlag169Value<>0) then
      begin
        PhoneBkFreeBuffer(PhonNum7Index);
        if (PhonNum7Index=FidoNum7Index) then
          FidoNum7Word := 65535
        else
        begin
          if ((FidoNum7Index>0) and (PhonNum7Index<FidoNum7Index)) then
            dec(FidoNum7Index);
        end;
      end;
    end;
  end;
begin
  inc(PhonNumValue);
  if (not ((InfoFlag42Value=0) or (not ClosePhoneBkDial(0, '')))) then exit;
  OpenWindow(1, 1, ScreenColsValue, ScreenRowsValue, ConfFlag33Value, ConfFlag35Value, 0, 0, ConfFlag34Value, '');
  if ((ConfFlag32Value<>0) and (ScreenRowsValue=25)) then
    RunWindows2;
  OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), ScreenRowsValue, InfoFlag12Value, InfoFlag12Value, 0, 0, 0,
  '');
  RunWindows4;
  WinPFlag6Value := 1;
  DrawPhoneBkName;
  DrawPhoneBk2;
  MainFlag18Value := InfoFlag11Value;
  WriteAt(1, 3, 'Û'+RepeatChar(220, 78)+'Û');
  WriteAt(1, (ScreenRowsValue - 2), 'Û'+RepeatChar(223, 78)+'Û');
  ConfFlag48Value := (ReadCellAttr(1, 1) xor 8);
  FileFlag15Text := '^'+LongStr(ConfFlag48Value);
  FileFlag16Text := '^'+LongStr(InfoFlag11Value);
  WriteAt(1, (ScreenRowsValue - 1), XferFlag6Ch+RepeatChar(32, 78)+XferFlag7Ch);
  WindowsCopyText(3, (ScreenRowsValue - 1), FileFlag15Text+#24#25#27#26+FileFlag16Text+'  '+FileFlag15Text+'Ins'+
  FileFlag16Text+'/'+FileFlag15Text+'Del'+FileFlag16Text+'  '+FileFlag15Text+'A'+FileFlag16Text+
  'dd  '+FileFlag15Text+'E'+FileFlag16Text+'dit/View  '+FileFlag15Text+'D'+FileFlag16Text+'ial  '+FileFlag15Text+'M'+
  FileFlag16Text+'anual  '+FileFlag15Text+'F'+FileFlag16Text+
  'ind    Tagging: '+FileFlag15Text+'Space'+FileFlag16Text+', '+FileFlag15Text+'+-*'+FileFlag16Text+' All');
  WriteAt(1, ScreenRowsValue, XferFlag6Ch+RepeatChar(32, 78)+XferFlag7Ch);
  WindowsCopyText(3, ScreenRowsValue, FileFlag15Text+'S'+FileFlag16Text+'ort '+FileFlag15Text+'I'+FileFlag16Text+'mport '+
  FileFlag15Text+'P'+FileFlag16Text+'honebook '+FileFlag15Text+'O'+FileFlag16Text+'ther'+
  ' '+FileFlag15Text+'G'+FileFlag16Text+'lobal Sa'+FileFlag15Text+'v'+FileFlag16Text+'e Voiceca'+FileFlag15Text+'l'+
  FileFlag16Text+'l '+FileFlag15Text+'C'+FileFlag16Text+'opy'+' Cap'+FileFlag15Text+
  't'+FileFlag16Text+'ure '+FileFlag15Text+'N'+FileFlag16Text+'ote'+' '+FileFlag15Text+'W'+FileFlag16Text+'arndays');
  PhonFlag10Value := (ScreenRowsValue - 6);
  if (PhonFlag13View>PhonFlag10View) then
    PhonFlag13Value := PhonFlag10Value;
  ProcessPhoneBk;
  repeat
    SetHelpTopic('PHONEBOO.HLP', '');                                   { Select help for this screen. }
    DrawPhoneBk2;
    MoveCursor(7, (PhonFlag13View + 3));
    StartClock(6);
    if (InfoFlagValue<>0) then
      RunMouseDrv;
    while (not GetMouseDrv3) do
    begin
      if ((SetuNum5Word>0) and (SetuNum5Word<ElapsedSecs(6))) then
        RunTermUI7;
      RunTaskEnv2;
    end;
    if (KeyReady<>0) then
      LastKeyIndex := ReadKeyCode
    else
      LastKeyIndex := GetMouseDrv2;
    if (word(LastKeyIndex)=60928) then
      LastKeyIndex := 27;
    RunMouseDrv2;
    case LastKeyWord of
      315:
        ShowContextHelp;
      61184:
      begin
        if (FileFlag8Value>3) then
        begin
          dec(FileFlag8Value, 3);
          if ((FileFlag8Value<=PhonNum6Index) and (FileFlag8Value<=PhonFlag10View)) then
          begin
            if (FileFlag8Value<PhonFlag13View) then
            begin
              dec(PhonNum7Index, (PhonFlag13View - FileFlag8Value));
              dec(PhonFlag13Value, (PhonFlag13View - FileFlag8Value));
            end
            else
            begin
              if (FileFlag8Value>PhonFlag13View) then
              begin
                inc(PhonNum7Index, (FileFlag8Value - PhonFlag13View));
                inc(PhonFlag13Value, (FileFlag8Value - PhonFlag13View));
              end;
            end;
            LastKeyIndex := 13;
          end;
        end;
      end;
      328:
        RunPhoneBk3;
      336:
        RunPhoneBk4;
      329:
      begin
        if (PhonNum7Index>1) then
        begin
          if (PhonFlag10View<PhonNum7Index) then
            dec(PhonNum7Index, PhonFlag10View)
          else
            PhonNum7Index := 1;
          PhonFlag13Value := 1;
          ProcessPhoneBk;
        end;
      end;
      337:
      begin
        if (PhonNum7Index<PhonNum6Index) then
        begin
          inc(PhonNum7Index, PhonFlag10View);
          if (PhonNum7Index>PhonNum6Index) then
            PhonNum7Index := PhonNum6Index;
          if (PhonFlag10View<PhonNum6Index) then
            PhonFlag13Value := PhonFlag10Value
          else
            PhonFlag13Value := PhonNum6Value;
          ProcessPhoneBk;
        end;
      end;
      331:
      begin
        dec(PhonFlag14Value);
        if (PhonFlag14Value<1) then
          PhonFlag14Value := 9;
        DrawPhoneBkName;
        ProcessPhoneBk;
      end;
      333:
      begin
        inc(PhonFlag14Value);
        if (PhonFlag14Value>9) then
          PhonFlag14Value := 1;
        DrawPhoneBkName;
        ProcessPhoneBk;
      end;
      327:
      begin
        if (PhonNum7Index>1) then
        begin
          PhonNum7Index := 1;
          PhonFlag13Value := 1;
          ProcessPhoneBk;
        end
        else
        begin
          PhonFlag14Value := 1;
          DrawPhoneBkName;
          ProcessPhoneBk;
        end;
      end;
      335:
      begin
        if (PhonNum7Index<PhonNum6Index) then
        begin
          if (PhonFlag10View<PhonNum6Index) then
            PhonFlag13Value := PhonFlag10Value
          else
            PhonFlag13Value := PhonNum6Value;
          PhonNum7Index := PhonNum6Index;
          ProcessPhoneBk;
        end
        else
        begin
          PhonFlag14Value := 9;
          DrawPhoneBkName;
          ProcessPhoneBk;
        end;
      end;
      32:
      begin
        if (PhonNum6Index>0) then
        begin
          PInteger(PhonBuf9Buffer[PhonNum7Index])^ := (not PInteger(PhonBuf9Buffer[PhonNum7Index])^);
          DrawPhoneBk(PhonFlag13View, PhonNum7Index);
          PaintPhoneBk;
          if (InfoFlag36Value<>0) then
            RunPhoneBk4;
        end;
      end;
      42:
      begin
        for ConfNum7Word := 1 to PhonNum6Word do
        begin
          if (PInteger(PhonBuf9Buffer[ConfNum7Index])^=0) then
            YW(PhonBuf9Buffer[ConfNum7Index])^ := 65535
          else
            PInteger(PhonBuf9Buffer[ConfNum7Index])^ := 0;
        end;
        ProcessPhoneBk;
      end;
      43:
      begin
        for ConfNum7Word := 1 to PhonNum6Word do
        begin
          if (PInteger(PhonBuf9Buffer[ConfNum7Index])^=0) then
            YW(PhonBuf9Buffer[ConfNum7Index])^ := 65535;
        end;
        ProcessPhoneBk;
      end;
      45:
      begin
        for ConfNum7Word := 1 to PhonNum6Word do
          PInteger(PhonBuf9Buffer[ConfNum7Index])^ := 0;
        ProcessPhoneBk;
      end;
      48..57:
      begin
        if (not ((PhonNum6Index<=0) or (not ClosePhoneBkDial(1, LastKeyCh)))) then exit;
      end;
      65, 97:
      begin
        if (ReportLoginMacPassword(2) and (PhonNum6Index<500)) then
        begin
          inc(PhonNum6Index);
          getmem(PhonBuf9Buffer[PhonNum6Index], 249);                   { Allocate the work area. }
          PhoneImpClearBuffer(PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val2);
          PInteger(PhonBuf9Buffer[PhonNum6Index])^ := 0;
          if (PhonNum6Index>1) then
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val25 := PDataView(PhonBuf9Buffer[(PhonNum6Index - 1)])^.Val25;
          PhonBuf8Index := PhonNum6Index;
          ProcessPhoneBk;
        end;
      end;
      338:
      begin
        if (ReportLoginMacPassword(2) and (PhonNum6Index<500)) then
        begin
          PhoneImpClearBuffer(PhonBuf3Value);
          PhoneBkAllocBuffer(PhonNum7Index, PhonBuf3View);
          if (PhonNum7Index>1) then
            PDataView(PhonBuf9Buffer[PhonNum7Index])^.Val25 := PDataView(PhonBuf9Buffer[(PhonNum7Index - 1)])^.Val25;
          PInteger(PhonBuf9Buffer[PhonNum7Index])^ := 0;
          ProcessPhoneBk;
        end;
      end;
      339:
      begin
        if (ReportLoginMacPassword(2) and (PhonNum6Index>0)) then
        begin
          EmsiFlagIndex := 0;
          for ConfNum7Word := 1 to PhonNum6Word do
          begin
            if (PInteger(PhonBuf9Buffer[ConfNum7Index])^<>0) then
              inc(EmsiFlagIndex);
          end;
          if (EmsiFlagWord>0) then
          begin
            ConfNum7Index := ShowDialogs2('WARNING '+LongStr(EmsiFlagWord)+' entries has been tagged',
  'Delete all tagged entries',
  'Delete this entry only', 'Skip', 3, 3);
            if (ConfNum7Index=1) then
            begin
              if (ConfirmChoice('Are you sure to delete ALL '+LongStr(EmsiFlagWord)+' entries', 0, 0)<>0) then
              begin
                for ConfNum7Word := PhonNum6Word downto 1 do
                begin
                  if (PInteger(PhonBuf9Buffer[ConfNum7Index])^<>0) then
                    PhoneBkFreeBuffer(ConfNum7Index);
                end;
                FidoNum7Word := 65535;
              end;
            end
            else
            begin
              if (ConfNum7Index=2) then
                PhoneBkAllocBufferEntry;
            end;
          end
          else
            PhoneBkAllocBufferEntry;
          PhonBuf8Index := PhonNum6Index;
          PhonNum8Index := 1;
          ProcessPhoneBk;
        end;
      end;
      83, 115:
      begin
        if (ReportLoginMacPassword(2) and (PhonNum6Index>0)) then
        begin
          ShowPhoneSrtMenu;
          ProcessPhoneBk;
        end;
      end;
      86, 118:
      begin
        if PhoneIOWriteBlockPhonebook(1) then
          ShowErrorMessage('Phonebook saved', 1);
      end;
      79, 111:
      begin
        RunCallStat2;
        DrawPhoneBkName;
      end;
      71, 103:
      begin
        if (ReportLoginMacPassword(2) and (PhonNum6Index>0)) then
        begin
          ShowPhoneBkPassword;
          ProcessPhoneBk;
        end;
      end;
      73, 105:
      begin
        if ReportLoginMacPassword(2) then
        begin
          RunPhoneImp;
          ProcessPhoneBk;
          DrawPhoneBkName;
        end;
      end;
      69, 101:
      begin
        if (PhonNum6Index>0) then
        begin
          RunPhoneBk(PhonNum7Index);
          ProcessPhoneBk;
        end;
      end;
      67, 99:
      begin
        if (ReportLoginMacPassword(2) and (PhonNum6Index>0)) then
        begin
          PhoneBkAllocBufferMenu;
          ProcessPhoneBk;
          DrawPhoneBkName;
        end;
      end;
      70, 102:
      begin
        if (PhonNum6Index>0) then
        begin
          ConfNum7Index := 1;
          IrqPFlag2Value := DialFlag13Value;
          DialFlag13Value := 0;
          PhonBuf2Value := 0;
          LastKeyIndex := 0;
          repeat
            OpenWindow((CentreColValue - 12), 10, (CentreColValue + 12), 12, HelpFlag2Value, HelpFlag2Value, 3, 1,
  HelpFlag3Value, ' Speed search ');
            WriteColourAt(3, 2, HelpFlag2Value, ' Ctrl-Enter = Next ');
            RunWindows3;
            MainFlag18Value := HelpFlag3Value;
            ProcessWindows3(2, 1, 32, 20);
            MoveCursor(2, 1);
            {$I+}write(PhonBuf2Text); {$I-}
            LastKeyIndex := ReadKeyCode;
            if (LastKeyIndex=10) then
              inc(ConfNum7Index)
            else
            begin
              if (LastKeyWord>255) then goto Branch;
              if ((LastKeyIndex=8) and (PhonBuf2Value<>0)) then
              begin
                delete(PhonBuf2Text, PhonBuf2Value, 1);
                ConfNum7Index := 1;
              end
              else
              begin
                if ((PhonBuf2Value<21) and (LastKeyWord>31)) then
                begin
                  PhonBuf2View := PhonBuf2Text+LastKeyCh;
                  ConfNum7Index := 1;
                end;
              end;
            end;
Branch:
            PhonBuf2View := UpperString(PhonBuf2Text);
            CloseWindow;
            RunWindows4;
            if (PhonBuf2Value<>0) then
            begin
              InfoFlag169Value := 0;
              while ((longint(ConfNum7Word)<=PhonNum6Index) and (InfoFlag169Value=0)) do
              begin
                if ((pos(PhonBuf2Text, UpperString(PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp2))<>0) or ((pos(
  PhonBuf2Text, UpperString(PDataView(
  PhonBuf9Buffer[ConfNum7Index])^.Temp5))<>0) or ((pos(PhonBuf2Text, UpperString(PDataView(
  PhonBuf9Buffer[ConfNum7Index])^.Temp8))<>0) or ((pos(PhonBuf2Text, UpperString(PDataView(
  PhonBuf9Buffer[ConfNum7Index])^.Temp10))<>0) or (pos(PhonBuf2Text, UpperString(PDataView(
  PhonBuf9Buffer[ConfNum7Index])^.Temp12))<>0))))) then
                  InfoFlag169Value := 1
                else
                  inc(ConfNum7Index);
              end;
              if (InfoFlag169Value<>0) then
              begin
                PhonNum7Index := ConfNum7Index;
                if (PhonFlag10View>=PhonNum6Index) then
                  PhonFlag13Value := PhonNum7Value
                else
                begin
                  if ((PhonNum6Index - PhonNum7Index)>=PhonFlag10View) then
                    PhonFlag13Value := 1
                  else
                    PhonFlag13Value := (PhonFlag10View - (PhonNum6Index - PhonNum7Index));
                end;
                ProcessPhoneBk;
                DrawPhoneBk2;
              end;
            end;
          until ((LastKeyIndex=13) or ((LastKeyIndex=27) or ((LastKeyIndex=328) or ((LastKeyIndex=336) or (PhonBuf2Value=
  0)))));
          if (LastKeyIndex<>13) then
            LastKeyIndex := 0;
          DialFlag13Value := IrqPFlag2Value;
        end;
      end;
      77, 109:
      begin
        if ReportLoginMacPassword(2) then
          LastKeyIndex := 4096;
      end;
      80, 112:
      begin
        if ReportLoginMacPassword(2) then
        begin
          InfoFlag169Value := 0;
          if (word(FidoNum7Index)<>65535) then
          begin
            InfoFlag169Value := ConfirmChoice('You are still online a system in this phonebook, assume hangup ?', 0, 0);
            if (InfoFlag169Value<>0) then
            begin
              ReportDialogsCarrier;
              InfoFlag169Value := 1;
            end;
          end
          else
            InfoFlag169Value := 1;
          if (InfoFlag169Value<>0) then
          begin
            SetHelpTopic('PHONEBOO.HLP', '^bP^n');                      { Select help for this screen. }
            HelpBuf4Ptr := @ShowContextHelp;
            FileFlag15Text := PhonBuf15Text;
            RunConfig2(FileFlag15Value);
            if (FileFlag15Text<>PhonBuf15Text) then
            begin
              if (PString(@PhonBuf11Buffer[MainFlag16Value].f)^<>FileFlag15Text) then
              begin
                InfoFlag169Value := 1;
                if (InfoFlag67Value<>0) then
                  InfoFlag169Value := ConfirmChoice('Use as default book for '+PString(
  @StarFlag15Buffer[MainFlag16Value].f)^, 0, 0);
                if (InfoFlag169Value<>0) then
                  PhonBuf11Buffer2[MainFlag16Value].f := FileFlag15Text;
              end;
              if (StarFlag21Value<>0) then
                PhoneIOWriteBlockPhonebook(0);
              PhonBuf15View := FileFlag15Text;
              PhoneIOReadBlockPhonebook;
              if (StarFlag21Value<>0) then
              begin
                DrawPhoneBkName;
                ProcessPhoneBk;
              end
              else
                LastKeyWord := 65520;
            end;
          end;
        end;
      end;
      84, 116, 294:
      begin
        if (PhonNum6Index>0) then
        begin
          if (PDataView(PhonBuf9Buffer[PhonNum7Index])^.Val20=0) then
            ShowErrorMessage('No capturefile defined for this entry', 1)
          else
          begin
            if ReportDialogsEditor(SetuBuf19Text+PDataView(PhonBuf9Buffer[PhonNum7Index])^.Temp15+'.CAP') then;
          end;
        end;
      end;
      78, 110, 305:
      begin
        if (InfoFlag6Value<>0) then
          ShowDialogsConfiguration
        else
        begin
          if (PhonNum6Index>0) then
          begin
            if (PDataView(PhonBuf9Buffer[PhonNum7Index])^.Val21=0) then
              ShowErrorMessage('No notefile defined for this entry', 1)
            else
            begin
              if ReportDialogsEditor(InfoBuf64Text+PDataView(PhonBuf9Buffer[PhonNum7Index])^.Temp17+'.NOT') then;
            end;
          end;
        end;
      end;
      292:
        ShellInDirectory(SetuBuf20Text);
      119, 87:
      begin
        PhonNum3Flag := (PhonNum3Value=0);
        ProcessPhoneBk;
        if ((PhonNum3Value<>0) and (SwapFlagsWord>0)) then
          TimeTermUtil('Flashing entries has not been called in '+LongStr(SwapFlagsWord)+' days', 30, 1);
      end;
      301:
        ConfirmTermUtil;
    end;
  until (((((LastKeyValue in [13, 27, 68, 76, 100, 108]) and (PhonFlag3Value=0)) or ((word(LastKeyIndex)=65520) or (
  LastKeyIndex=4096))) and (PhonNum6Index>0)) or
  (((LastKeyIndex=27) and (PhonNum6Index=0)) or (word(LastKeyIndex)=65535)));
  CloseWindow;
  if ((ConfFlag32Value<>0) and ((ScreenRowsValue=43) or (ScreenRowsValue=50))) then
  begin
    RunWindows;
    SetDialogs2;
    RunTermUtil5(StarFlag16Value, StarFlag17Value);
  end;
  CloseWindow;
  if (LastKeyIndex=4096) then
    DialerFindFileNumber
  else
  begin
    if ((LastKeyValue in [13, 68, 100]) and ((PhonFlag3Value=0) and (PhonNum6Index>0))) then
      RunDialer(1)
    else
    begin
      case LastKeyValue of
        76, 108:
        begin
          if ((PhonFlag3Value=0) and (PhonNum6Index>0)) then
            ShowDialerCall(1);
        end;
      end;
    end;
  end;
end;
{ Mark the start of the interval. }
procedure ReportPhoneBkMemory(Arg: integer);
begin
  if (StarFlag21Value=0) then
    PhoneIOReadBlockPhonebook;
  if (StarFlag21Value<>0) then
  begin
    if (maxavail<16384) then
      ShowErrorMessage('Not enough memory', 1)
    else
    begin
      if (word(Arg)=65535) then
      begin
        PhonNum3Value := 0;
        repeat
          RunPhoneBk5;
        until (LastKeyIndex<>4095);
        if ((PhonNumValue>189) and ((StarNumValue<>0) and (ElapsedSecs(1)>30))) then
          TermUtilAllocBuffer;
      end
      else
      begin
        if (PhonNum6Index>0) then
        begin
          if (Arg<=PhonNum6Index) then
            PhonNum7Index := Arg;
          RunDialer(1);
        end;
      end;
      UtilBuf6Value := 0;
      RunTermUtil5(StarFlag16Value, StarFlag17Value);
      StartClock(6);                                                    { Mark the start of the interval. }
    end;
  end;
end;
begin
  PhonFlag7Value := 1;
  PhonFlag8Value := 1;
  PhonFlag9Value := 1;
  PhoneIOReadDate;
  StarFlag21Value := 0;
  PhonFlag11Value := 3;
end.
