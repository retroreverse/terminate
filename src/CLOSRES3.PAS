{ File and resource handling. }
{$G+,A+}
unit ClosRes3;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti32, ModemEd, SetupIntl, Dialogs, DosUti29, CounCode, CostEdit, Startup,
  PbFiles, TermKeys, TimeErro, DosUti21, ClosRes7, ConnStar, ClosList, ClosRes9, FileTran, ClosRe10, DosUti23, AsynPro3,
  AsynPro6, ConnStri, DosUti24, DosUti26, ColoSele, DosUti28, TermMain, WritRese, DosUti27, TimeSlic, StriMess, StriHelp,
  OpCrt;
type
  TFields = record x: array[1..26] of Byte; v: Longint end;
  TFields2 = record x: array[1..2] of Byte; v: Word end;
  TFields3 = record x: array[1..4] of Byte; v: Word end;
  TFields4 = record x: array[1..6] of Byte; v: Word end;
  TFields5 = record x: array[1..8] of Byte; v: Word end;
  TFields6 = record x: array[1..10] of Byte; v: Word end;
  TItem = record v: Byte; x: array[1..20] of Byte end;
  TItems = array[1..3094] of TItem;
  TFields7 = record x: array[1..20] of Byte; v: TItems end;
  PFields = ^TFields7;
  TItem2 = record v: TByteArray8; x: array[1..13] of Byte end;
  TItems2 = array[1..3095] of TItem2;
  PFields2 = ^TItems2;
  TItem3 = record v: Byte; x: array[1..25] of Byte end;
  TItems3 = array[1..2499] of TItem3;
  TFields8 = record x: array[1..1] of Byte; v: TItems3 end;
  PFields3 = ^TFields8;
  TItems4 = array[1..2499] of TStr25;
  TFields9 = record x: array[1..1] of Byte; v: TItems4 end;
  PFields4 = ^TFields9;
  TItem4 = record v: Byte; x: array[1..220] of Byte end;
  TItems5 = array[0..293] of TItem4;
  TItems6 = array[0..293] of TStr220;
  TItem5 = record v: TByteArray8; x: array[1..213] of Byte end;
  TItems7 = array[0..293] of TItem5;
  TFields10 = record x: array[1..19] of Byte; v: TItems end;
  PFields5 = ^TFields10;
  TItems8 = array[1..3094] of TStr20;
  TFields11 = record x: array[1..8] of Byte; v: TItems8 end;
  PFields6 = ^TFields11;
  TItem6 = record v: Word; x: array[1..19] of Byte end;
  TItems9 = array[1..3095] of TItem6;
  PFields7 = ^TItems9;
  TFields12 = record x: array[1..1] of Byte; v: String end;
  PFields8 = ^TFields12;
  TItem7 = record v: Word; x: array[1..219] of Byte end;
  TItems10 = array[0..293] of TItem7;
  TItem8 = record v: Byte; x: array[1..59] of Byte end;
  TItems11 = array[0..1082] of TItem8;
  TItems12 = array[0..1249] of TStr51;
  TItems13 = array[0..3094] of TItem;
  TItems14 = array[0..3094] of TStr20;
  TFields13 = record x: array[1..227] of Byte; v: Word end;
  PFields9 = ^TFields13;
  PByte = ^Byte;
  TFields14 = record x: array[1..249] of Byte; v: Byte end;
  PPointer = ^Pointer;
  PFields10 = ^TFields14;
  TFields15 = record x: array[1..254] of Byte; v: Word end;
  PFields11 = ^TFields15;
  TItem9 = record v: Byte; x: array[1..15] of Byte end;
  TItems15 = array[0..4061] of TItem9;
  TItems16 = array[0..4061] of TStr15;
  TItem10 = record v: Byte; x: array[1..27] of Byte end;
  TItems17 = array[0..2320] of TItem10;
  TItems18 = array[0..2320] of TStr27;
  TItem11 = record v: TStr25; x: array[1..2] of Byte end;
  TItems19 = array[0..2320] of TItem11;
  TFields16 = record x: array[1..33] of Byte; v: String end;
  TItems20 = array[0..16249] of Pointer;
  PFields12 = ^TFields16;
  TItems21 = array[0..16249] of TStr3;
  TItems22 = array[0..64999] of Byte;
  TFields17 = record x: array[1..1] of Byte; v: Byte end;
  TFields18 = record x: array[1..4] of Byte; v: Byte end;
  TFields19 = record x: array[1..33] of Byte; v: TStr24 end;
  PFields13 = ^TFields19;
  TItems23 = array[0..1082] of TStr59;
  TFields20 = record x: array[1..77] of Byte; v: Byte end;
  PFields14 = ^TFields20;
  TItem12 = record v: Longint; x: array[1..56] of Byte end;
  TItems24 = array[0..1082] of TItem12;
  TItem13 = record v: Boolean; x: array[1..59] of Byte end;
  TItems25 = array[0..1082] of TItem13;
  TItems26 = array[0..32499] of Word;
  TItem14 = record v: Byte; x: array[1..65] of Byte end;
  TItems27 = array[0..983] of TItem14;
  TItems28 = array[0..983] of TStr65;
  TItems29 = array[1..812] of TStr79;
var
  DosStatus: Word absolute DosError;                              { DOS result code }
  ClosArea51Ptr: Pointer absolute ClosArea51;
  LogCArea2Text: String absolute LogCArea2;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  ZmodemInitText: String absolute ZmodemInit;
  ZmodemRequestValue: Byte absolute ZmodemRequest;
  ClosArea152View: TByteArray8 absolute ClosArea152;
  ClosArea30Ptr: Pointer absolute ClosArea30;
  ClosAreaValue: Byte absolute ClosArea;
  WritArea15Ptr: Pointer absolute WritArea15;
  FileArea42Value: Byte absolute FileArea42;
  DownArea23Text: String absolute DownArea23;
  WritArea38Index: Integer absolute WritArea38;
  LogCArea20View: TFile absolute LogCArea20;
  DownArea21Word: Word absolute DownArea21;
  ModeArea76View: TByteArray43 absolute ModeArea76;
  ClosArea152Value: Byte absolute ClosArea152;
  PbSeArea403File: Text absolute PbSeArea403;
  ClosArea143Text: String absolute ClosArea143;
  PbSeArea403View: TFile absolute PbSeArea403;
  ClosArea51Value: Byte absolute ClosArea51;
  ClosArea60Word: Word absolute ClosArea60;
  OpCrArea14Word: Word absolute OpCrArea14;
  OpCrArea16Word: Word absolute OpCrArea16;
  PbSeArea21Value: Byte absolute PbSeArea21;
  DownArea7Text: String absolute DownArea7;
  WritArea38Value: Byte absolute WritArea38;
  ConnArea8Value: Byte absolute ConnArea8;
  WritArea33Value: Byte absolute WritArea33;
  PbFiArea8Ptr: Pointer absolute PbFiArea8;
  ClosArea70Value: Byte absolute ClosArea70;
  CostArea79Value: Byte absolute CostArea79;
  DownArea51Value: Byte absolute DownArea51;
  PbSeArea412Value: Byte absolute PbSeArea412;
  PbSeArea414Value: Byte absolute PbSeArea414;
  ClosArea149Text: String absolute ClosArea149;
  ClosArea51Count: Longint absolute ClosArea51;
  DownAreaValue: Byte absolute DownArea;
  SetuArea110Value: Byte absolute SetuArea110;
  ClosArea74Value: Byte absolute ClosArea74;
  KeysArea40Value: Byte absolute KeysArea40;
  ClosArea146Text: String absolute ClosArea146;
  SetuArea13Ptr: Pointer absolute SetuArea13;
  LogCArea3Index: Integer absolute LogCArea3;
  PbSeArea413Value: Byte absolute PbSeArea413;
  ClosArea119Value: Byte absolute ClosArea119;
  AllCharsView: TSet32 absolute AllChars;
  ClosArea86Text: String absolute ClosArea86;
  ModeArea8Word: Word absolute ModeArea8;
  ClosArea87Value: Byte absolute ClosArea87;
  ClosArea111Value: Byte absolute ClosArea111;
  ModeArea40Count: Longint absolute ModeArea40;
  ClosArea98Word: Word absolute ClosArea98;
  KeysArea30Text: String absolute KeysArea30;
  PhonArea18Text: String absolute PhonArea18;
  ClosArea61Value: Byte absolute ClosArea61;
  ClosArea61View: TStr40 absolute ClosArea61;
  ClosArea148Value: Byte absolute ClosArea148;
  ClosArea151Value: Byte absolute ClosArea151;
  DownArea8Value: Byte absolute DownArea8;
  DownArea6Value: Byte absolute DownArea6;
  CostArea46View2: TItems5 absolute CostArea46;
  CostArea46View: TItems6 absolute CostArea46;
  ModeArea71View: TItems7 absolute ModeArea71;
  ImpoArea12View: TItems10 absolute ImpoArea12;
  ImpoArea11View: TItems10 absolute ImpoArea11;
  ModeArea71View3: TItems10 absolute ModeArea71;
  ImpoArea13View: TItems10 absolute ImpoArea13;
  CostArea61View: TItems11 absolute CostArea61;
  ModeArea52View: TItems12 absolute ModeArea52;
  FidoArea5View2: TItems13 absolute FidoArea5;
  FidoArea5View: TItems14 absolute FidoArea5;
  ClosArea91View: TItems15 absolute ClosArea91;
  ClosArea88View: TItems16 absolute ClosArea88;
  PbSeArea396View: TItems17 absolute PbSeArea396;
  PbSeArea395View: TItems17 absolute PbSeArea395;
  ClosArea117View: TItems18 absolute ClosArea117;
  ClosArea117View2: TItems17 absolute ClosArea117;
  ClosArea117View3: TItems19 absolute ClosArea117;
  ClosArea118View: TItems17 absolute ClosArea118;
  PbFiArea8View: TItems20 absolute PbFiArea8;
  MonthAbbrevView: TItems21 absolute MonthAbbrev;
  LogCArea2View: TItems22 absolute LogCArea2;
  PbSeArea370View3: TItems11 absolute PbSeArea370;
  HostArea41View: TItems11 absolute HostArea41;
  PbSeArea370View: TItems23 absolute PbSeArea370;
  HostArea38View: TItems11 absolute HostArea38;
  CostArea62View: TItems23 absolute CostArea62;
  CostArea60View2: TItems23 absolute CostArea60;
  PbSeArea371View: TItems24 absolute PbSeArea371;
  ModeArea16View: TItems22 absolute ModeArea16;
  HostArea41View2: TItems25 absolute HostArea41;
  ModeArea39View: TItems26 absolute ModeArea39;
  DownArea38View2: TItems27 absolute DownArea38;
  DownArea38View: TItems28 absolute DownArea38;
procedure UpdateClosRes3;
procedure ClosRes3UpdateClosRes37(Arg: Byte; Arg2: String; Arg3: Word);
implementation

{$F+}
procedure UpdateClosRes3;
begin
  RunExternalProgram('', CostArea76, 0, 0, 1);
  DosUti26UpdateDosUti2610;
end;

{$F+}
procedure ClosRes3UpdateClosRes37(Arg: Byte; Arg2: String; Arg3: Word);
var
  Value: Byte;
  Value2: Byte;
  Total: Longint;
  Total2: Longint;
  Value3: Byte;
  Value4: Byte;
  Value5: Byte;
  Value6: Byte;
  Temp: TByteArray400;
  Value7: Byte;
  Value8: Byte;
  Temp2: TStr25;
  Value9: Byte absolute Temp2;
  Value10: Byte absolute Total2;
  Temp3: TItems29 absolute Temp;
  Value11: Byte absolute Temp;
  Value12: Byte absolute Arg3;
  Idx: Integer absolute Arg3;
  Value13: Byte absolute Arg2;
  {$F+}
  procedure ClosRes3UpdateClosRes3;
  var
    Value14: Byte;
    Num: Byte;
    Value15: TByteArray8;
    Value16: Word;
    Num2: Word;
    Temp4: Word;
    Value17: Byte;
    Temp5: TByteArray3;
    Temp6: TByteArray4;
    Temp7: Word;
    Temp8: TByteArray8;
    Value18: Byte;
    Value19: Byte;
    Temp9: TByteArray4;
    Num3: Word;
    Temp10: TByteArray18;
    Temp11: TStr13;
    Temp12: TStr12 absolute Temp11;
    Value20: Byte absolute Temp10;
    Num4: Word absolute Temp10;
    Num5: Word absolute Temp9;
    Num6: Word absolute Temp5;
    Num7: Word absolute Temp6;
    uAw: Word absolute Value15;
    {$F+}
    function FindClosRes3(Value21: TStr79): Byte;
    var
      Temp13: TByteArray44;
      Temp14: TByteArray43 absolute Temp13;
      Temp15: TFields absolute Temp13;
    begin
      FindClosRes3 := 0;
      FindFirst(Value21, 32, SearchRec(Temp14));                      { Start the directory search. }
      if (DosStatus <> 0) or (Temp15.v=0) then
      begin
        Exit;
      end;
      AsynPro6UpdateAsynPro63(ClosArea51Ptr, @FindAsynPro6);
      AsynPro6UpdateAsynPro64(ClosArea51Ptr, Value21);
      AsynPro3UpdateAsynPro326(ClosArea51Ptr);
      if PortResult = 0 then
      begin
        FindClosRes3 := 1;
        Num := 1;
      end;
    end;

    {$F+}
    function ClosRes3SetClose: Longint;
    var
      Temp16: TByteArray12;
      Num8: Word;
      Total3: Longint;
      Num9: Word absolute Temp16;
      Temp17: TFields2 absolute Temp16;
      Temp18: TFields3 absolute Temp16;
      Temp19: TFields4 absolute Temp16;
      Temp20: TFields5 absolute Temp16;
      Temp21: TFields6 absolute Temp16;
    begin
      GetDate(Num9, Temp17.v, Temp18.v, Temp19.v);                    { Read the system date. }
      GetTime(Temp19.v, Temp20.v, Temp21.v, Num8);
      PackTime(DateTime(Temp16), Total3);
      ClosRes3SetClose := Total3;
    end;

  begin
    Num := 0;
    DosUti28ReadTimeDosUti28(8);
    LogCArea2Text := '      ';
    LastKey := 0;                                                     { Check the keyboard input. }
    if TimeArea <> 0 then
    begin
      LogCArea2Text := ZmodemInitText;
    end
    else
    begin
      while (ZmodemRequestValue>=DosUti28GetDosUti28(8)) and (DosUti24GetDosUti249(WritArea15) <> 0) and (
  ZmodemInitText<>LogCArea2Text) and (LastKey <> 27) do
      begin
        if GetWritRese(FidoArea4) <> 0 then
        begin
          { Extract the required part of the string. }
          LogCArea2Text := Copy(LogCArea2Text, 2, 5)+Chr(FidoArea4);
        end;
        if KeyReady <> 0 then
        begin
          LastKey := GetDosUti27;
        end;
      end;
    end;
    Total := ClosRes3SetClose;
    if ZmodemInitText=LogCArea2Text then
    begin
      ClosArea72 := 0;
      for WritArea38 := 1 to ClosArea84 do
      begin
        if Value <> 0 then
        begin
          ClosArea152 := ClosArea107;
          if PFields(ClosArea83)^.v[WritArea38].v <> 0 then
          begin
            ClosArea72 := 1;
          end;
        end;
        if ClosArea72 = 0 then
        begin
          ClosArea152View := PFields2(ClosArea83)^[WritArea38].v;
          SetuArea9 := 1;
          while (SetuArea9 <= 20) and (PFields3(ClosArea30Ptr)^.v[SetuArea9].v <> 0) and (ClosArea72 = 0) do
          begin
            if TermKeysGetTermKeys12(PFields4(ClosArea30Ptr)^.v[SetuArea9], ClosArea152View) <> 0 then
            begin
              ClosArea72 := 1;
              WritArea38 := ClosArea84;
            end;
            Inc(SetuArea9);
          end;
        end;
      end;
      Value14 := 0;
      if SetuArea7 = 187 then
      begin
        Value14 := StartupGetStartup3;
      end;
      if (ClosArea72 <> 0) or (Value14 <> 0) or (ClosArea31 <> 0) then
      begin
        FileArea41 := 0;
        if (ClosAreaValue = 10) and (WritArea46 = 1) then
        begin
          DosUti24UpdateDosUti247(WritArea15Ptr, 0, 16484);
          if PortResult = 10008 then
          begin
            TermKeysUpdateTermKeys8('Low on memory, abrting', 1);
          end;
        end;
        FileTranUpdateFileTran8(WritArea15, 0, ClosAreaValue, 1, '');
        FileArea42Value := PbSeArea79;
        FileArea15 := 0;
        FileTranUpdateFileTran5(ClosArea51Ptr, 1, 0);
        FileArea15 := 1;
        Randomize;
        if (Value14 <> 0) and (Random(3) = 1) then
        begin
          DownArea23Text := StriMessGetStriMess37(#25#0'-'#194, 81361, -1161944678)+StriMessGetStriMess3(
  StriMessGetStriMess41(10000), 4)+StriMessGetStriMess37('D='#10#239,
3620, -1161943387);
          Assign(LogCArea20, DownArea23Text);                         { Associate the file with its DOS name. }
          Rewrite(LogCArea20);
          WriteLn(LogCArea20, StriMessGetStriMess37(('_'#207#207#128#227#3#193#209#182#157'JGQ'#13#194#184#241','+
#13'R'#190#222#196'h'#7#230#252#180#242#156'c%'#26'8'#188#214+
#7#129#164'T'#203'D'#217#215#157'?'#165']'#155'U'#233#192#225#21+
#161#203#229#133#13#129'>'#203#185#24'h'#239#130#151#129#28#232'?W'), 72783, -1161889957));
          WriteLn(LogCArea20, StriMessGetStriMess37((#236#144'N'#144#139#12#231'G'#164'L'#191#211'r'#184#191#24+
#2#146#218#211#189#204#164':'#185#150#9#4'0'#255'2'#166#153+
']'#161#168#138#161#233'{'#244'~'#169#216#197#193#29'O'#128+#216'H'#127'ON'#9'?'#227'='#241#200#225#180'I,N'#157),
22779, -1161894014));
          { Finish the output line. }
          WriteLn(LogCArea20, StriMessGetStriMess37(('#y,'#231'h'#143#138'*'#18'Y'#17'{'#209#221+
#236#148#146#226#234#184#199#249#252#214'Q'#2'/f'), 61216, -1161921533));
          WriteLn(LogCArea20, TermKeysGetTermKeys5(0));
          WriteLn(LogCArea20, StriMessGetStriMess35(KeysArea36, 666));
          for WritArea38Index := 1 to 12 do
          begin
            if CostArea46View2[WritArea38].v <> 0 then
            begin
              WriteLn(LogCArea20, StriMessClearStriMess(CostArea46View[WritArea38], 31)+TermKeysGetTermKeys9(
ModeArea71View[WritArea38].v));
            end;
          end;
          WriteLn(LogCArea20, CostArea50);                            { Finish the output line. }
          WriteLn(LogCArea20, PbSeArea348);
          WriteLn(LogCArea20, StriMessGetStriMess2(PbSeArea53)+', '+CounCodeGetCounCode4(PbSeArea53));
          Close(LogCArea20);
          FindClosRes3(DownArea23Text);
          Rewrite(LogCArea20);
          WriteLn(LogCArea20, StriMessGetStriMess37('jj'#170#182'm', 3371, -1161943664));
          Close(LogCArea20);
          Erase(LogCArea20View);
          KeysArea22 := IOResult;
        end;
        for DownArea21Word := 1 to ClosArea84 do
        begin
          ClosArea72 := 0;
          if Value <> 0 then
          begin
            if PFields(ClosArea83)^.v[DownArea21Word].v <> 0 then
            begin
              ClosArea72 := 1;
            end;
            ClosArea152 := ClosArea107;
          end;
          if ClosArea72 = 0 then
          begin
            ClosArea152View := PFields2(ClosArea83)^[DownArea21Word].v;
            SetuArea9 := 1;
            while (SetuArea9 <= 20) and (PFields3(ClosArea30Ptr)^.v[SetuArea9].v <> 0) and (ClosArea72 = 0) do
            begin
              if TermKeysGetTermKeys12(PFields4(ClosArea30Ptr)^.v[SetuArea9], ClosArea152View) <> 0 then
              begin
                ClosArea72 := 1;
              end;
              Inc(SetuArea9);
            end;
          end;
          if ClosArea72 <> 0 then
          begin
            case PFields5(ClosArea83)^.v[DownArea21Word].v of
              0:
                begin
                  PortResult := 5000;
                  FileTranUpdateFile(14, 13, 45);
                  { Start the directory search. }
                  FindFirst(ClosRes7GetClosRes7(PFields2(ClosArea83)^[DownArea21Word].v)+PFields6(
ClosArea83)^.v[DownArea21Word], 32, SearchRec(ModeArea76View));
                  Inc(Total);
                  LogCArea2Text := GetDosUti21(Total)+'.PKT';
                  Assign(ImpoArea17, ClosRes7GetClosRes7(PFields2(ClosArea83)^[DownArea21Word].v)+PFields6(
ClosArea83)^.v[DownArea21Word]);
                  Rename(ImpoArea17, GetClosRes7(PFields7(ClosArea83)^[DownArea21Word].v)+LogCArea2Text);
                  KeysArea22 := IOResult;
                  if KeysArea22 = 0 then
                  begin
                    if FindClosRes3(GetClosRes7(PFields7(ClosArea83)^[DownArea21Word].v)+LogCArea2Text) <> 0 then
                    begin
                      { Associate the file with its DOS name. }
                      Assign(ImpoArea17, GetClosRes7(PFields7(ClosArea83)^[DownArea21Word].v)+LogCArea2Text);
                      Erase(ImpoArea17);
                      KeysArea22 := IOResult;
                    end
                    else
                    begin
                      Rename(ImpoArea17, ClosRes7GetClosRes7(PFields2(ClosArea83)^[DownArea21Word].v)+PFields6(
ClosArea83)^.v[DownArea21Word]);
                      KeysArea22 := IOResult;
                    end;
                  end;
                end;
              2:
                begin
                  if ClosArea33 = 0 then
                  begin
                    PortResult := 5002;
                    FileTranUpdateFile(14, 13, 45);
                    if Value <> 0 then
                    begin
                      ClearTermKeys(PFields8(ClosArea30Ptr)^.v, ClosArea152Value);
                      LogCArea2Text := DosUti29GetDosUti292(ClosArea153)+DosUti29GetDosUti292(ClosArea154)+'.REQ';
                      { Associate the file with its DOS name. }
                      Assign(ImpoArea17, GetClosRes7(ClosArea107)+'MANUMAIL.REQ');
                      Rename(ImpoArea17, GetClosRes7(ClosArea107)+LogCArea2Text);
                      KeysArea22 := IOResult;
                      if FindClosRes3(GetClosRes7(ClosArea107)+LogCArea2Text) <> 0 then
                      begin
                        Assign(ImpoArea17, GetClosRes7(ClosArea107)+LogCArea2Text);
                        Erase(ImpoArea17);
                        KeysArea22 := IOResult;
                      end
                      else
                      begin
                        { Change the DOS filename. }
                        Rename(ImpoArea17, GetClosRes7(ClosArea107)+'MANUMAIL.REQ');
                      end;
                      KeysArea22 := IOResult;
                    end
                    else if FindClosRes3(ClosRes7GetClosRes7(PFields2(ClosArea83)^[DownArea21Word].v)+PFields6(
ClosArea83)^.v[DownArea21Word]) <> 0 then
                    begin
                      if Value6 < 5 then
                      begin
                        Inc(Value6);
                        Temp3[Value6] := ClosRes7GetClosRes7(PFields2(ClosArea83)^[DownArea21Word].v)+
PFields6(ClosArea83)^.v[DownArea21Word];
                      end
                      else
                      begin
                        { Associate the file with its DOS name. }
                        Assign(ImpoArea17, ClosRes7GetClosRes7(PFields2(ClosArea83)^[DownArea21Word].v)+PFields6(
ClosArea83)^.v[DownArea21Word]);
                        Erase(ImpoArea17);
                        KeysArea22 := IOResult;
                      end;
                    end;
                  end;
                end;
              1:
                begin
                  if ClosArea32 = 0 then
                  begin
                    PortResult := 5003;
                    FileTranUpdateFile(14, 13, 45);
                    { Associate the file with its DOS name. }
                    Assign(LogCArea20, ClosRes7GetClosRes7(PFields2(ClosArea83)^[DownArea21Word].v)+PFields6(
ClosArea83)^.v[DownArea21Word]);
                    DownArea23Text := ClosRes7GetClosRes7(PFields2(ClosArea83)^[DownArea21Word].v)+'TMP';
                    Assign(PbSeArea403File, DownArea23Text);
                    Reset(LogCArea20);
                    KeysArea22 := IOResult;
                    Rewrite(PbSeArea403File);
                    if (IOResult = 0) and (KeysArea22 = 0) then
                    begin
                      ClosArea72 := 0;
                      {$I+}while (Byte(Eof(LogCArea20)) = 0) and (ClosArea72 = 0) do
                      begin
                        ReadLn(LogCArea20, LogCArea2Text);            { Read through the end of the line. }
                        if (LogCArea2 <> 0) and not (CostArea8 in [37, 59]) then
                        begin
                          SetuArea9 := 0;
                          if CostArea8 = 35 then
                          begin
                            SetuArea9 := 1;
                          end
                          else if CostArea8 = 94 then
                          begin
                            SetuArea9 := 2;
                          end;
                          if SetuArea9 > 0 then
                          begin
                            Delete(LogCArea2Text, 1, 1);              { Remove characters from the string. }
                          end;
                          FSplit(LogCArea2Text, ClosArea147, ClosArea148, KeysArea40);
                          FindFirst(LogCArea2Text, 32, SearchRec(ModeArea76View));
                          if DosStatus <> 0 then
                          begin
                            PortResult := 5004;
                            FileTranUpdateFile(14, 13, 45);
                          end;
                          while DosStatus = 0 do
                          begin
                            if FileArea101=0 then
                            begin
                              PortResult := 5005;
                              FileTranUpdateFile(14, 13, 45);
                            end
                            else if ClosArea143 <> 0 then
                            begin
                              if FindClosRes3(ClosArea147+ClosArea143Text) <> 0 then
                              begin
                                if SetuArea9 = 1 then
                                begin
                                  PortResult := 5006;
                                  FileTranUpdateFile(14, 13, 45);
                                  { Associate the file with its DOS name. }
                                  Assign(ImpoArea17, LogCArea2Text);
                                  {$I-}Rewrite(ImpoArea17, 1);
                                  Close(ImpoArea17);
                                  KeysArea22 := IOResult;
                                end
                                else if SetuArea9 = 2 then
                                begin
                                  PortResult := 5007;
                                  FileTranUpdateFile(14, 13, 45);
                                  Assign(ImpoArea17, LogCArea2Text);
                                  Erase(ImpoArea17);                  { Remove the file from disk. }
                                  KeysArea22 := IOResult;
                                end;
                              end
                              else
                              begin
                                {$I+}WriteLn(PbSeArea403File, ClosArea147+ClosArea143Text);
                              end;
                            end;
                            FindNext(SearchRec(ModeArea76View));
                          end;
                        end;
                      end;
                      {$I-}Close(LogCArea20);
                      Close(PbSeArea403File);                         { Release the file handle. }
                      Erase(LogCArea20View);
                      Rename(PbSeArea403View, ClosRes7GetClosRes7(PFields2(ClosArea83)^[DownArea21Word].v)+
PFields6(ClosArea83)^.v[DownArea21Word]);
                      KeysArea22 := IOResult;
                      FindFirst(ClosRes7GetClosRes7(PFields2(ClosArea83)^[DownArea21Word].v)+PFields6(
ClosArea83)^.v[DownArea21Word], 32, SearchRec(ModeArea76View));
                      if (DosStatus = 0) and (FileArea101=0) then
                      begin
                        Erase(PbSeArea403View);
                        KeysArea22 := IOResult;                       { Check the file operation. }
                      end;
                    end;
                  end;
                end;
            end;
          end;
        end;
        if (Num = 0) and (ClosArea31 <> 0) then
        begin
          Temp12 := GetDosUti21(DosUti28ReadDateDosUti282)+'.PKT';
          Assign(ImpoArea17, Temp11);                                 { Associate the file with its DOS name. }
          Rewrite(ImpoArea17, 1);
          FillChar(Value20, 58, 0);
          Num4 := ImpoArea12View[ClosArea113].v;
          Num3 := 2;
          Num5 := ImpoArea11View[ClosArea113].v;
          Value19 := 255;
          Value18 := Word(StriMessGetStriMess5(Copy(KeysArea4, 1, 1)));
          Temp7 := ModeArea71View3[ClosArea113].v;
          Value17 := Word(StriMessGetStriMess5(Copy(KeysArea4, 3, 2)));
          Num6 := 256;
          Temp4 := 1;
          Num2 := Temp7;
          Value16 := Num7;
          uAw := ImpoArea13View[ClosArea113].v;
          BlockWrite(ImpoArea17, Value20, 58);                        { Write the buffered data. }
          Close(ImpoArea17);
          KeysArea22 := IOResult;
          if FindClosRes3(Temp11) = 0 then
          begin
          end;
          Erase(ImpoArea17);
          KeysArea22 := IOResult;
        end;
        FileArea41 := 1;
        FileTranUpdateFileTran5(ClosArea51Ptr, 0, 1);
        AsynPro3UpdateAsynPro3(ClosArea51Value);
        if (ClosAreaValue = 10) and (WritArea46 = 1) then
        begin
          DosUti24UpdateDosUti247(WritArea15Ptr, 0, WritArea49 + 100);
        end;
      end;
      if ClosAreaValue = 10 then
      begin
        ClosArea60Word := ClosArea60Word and 32767;
      end;
      UpdateAsynPro3(ClosArea51Value, WritArea15);
      if PortResult = 0 then
      begin
        AsynPro6UpdateAsynPro63(ClosArea51Ptr, @FindAsynPro6);
        AsynPro6UpdateAsynPro64(ClosArea51Ptr, 'asdx1asd');
        AsynPro3UpdateAsynPro326(ClosArea51Ptr);
        AsynPro3UpdateAsynPro3(ClosArea51Value);
      end;
    end
    else if LastKey <> 27 then
    begin
      WriteTimeErro('Other end could not recieve');
    end;
  end;

  {$F+}
  procedure ClosRes3UpdateClosRes32;
  var
    Temp22: TStr21;
    Value22: Byte;
    Temp7: TByteArray3;
    Temp23: TByteArray6;
    Value23: Byte absolute Temp23;
    Num10: Word absolute Temp7;
  begin
    Value23 := 0;
    DosUti28ReadTimeDosUti28(6);
    DosUti28ReadTimeDosUti28(8);
    Temp22 := '     ';
    while (DosUti28GetDosUti28(8)<75) and (DosUti28GetDosUti28(6)<5) and (DosUti24GetDosUti249(WritArea15) <> 0) and (
  Temp22<>'**'#24'B0') and (
Temp22<>'   '#13#10) and (Num10 <> 27) do
    begin
      if GetWritRese(Value22) <> 0 then
      begin
        DosUti28ReadTimeDosUti28(6);
        Temp22 := Copy(Temp22, 2, 4)+Chr(Value22);                    { Extract the required part of the string. }
      end;
    end;
    UpdateDosUti28(50);
    if DosUti24GetDosUti249(WritArea15) <> 0 then
    begin
      if (ClosAreaValue = 10) and (WritArea46 = 1) then
      begin
        DosUti24UpdateDosUti247(WritArea15Ptr, 0, 16484);
      end;
      FileTranUpdateFileTran8(WritArea15, 1, ClosAreaValue, 1, '');
      if (ClosAreaValue = 10) and (WritArea46 = 1) then
      begin
        DosUti24UpdateDosUti247(WritArea15Ptr, 0, WritArea49 + 100);
      end;
    end;
  end;

  {$F+}
  procedure ClosRes3UpdateClosRes33;
  begin
    CostArea99 := CostArea21;
    SetWindow(3, 19, ScreenCols - 2, ScreenRows - 2);
    ClearWindow;
  end;

  {$F+}
  function WriteConnect(InnerArg: TStr80; InnerArg2: TStr80; InnerArg3: TStr30; InnerArg4: Byte; InnerArg5: Byte;
  InnerArg6: Word; InnerArg7: Longint; InnerArg8: TStr80; InnerArg9: Byte): Byte;
  var
    Num11: Word;
    Value24: Byte;
    Value25: Byte;
    Value26: Byte;
    Value27: Byte;
    Total4: Longint;
    Num12: Word;
    Num13: Word;
    Addr: Pointer absolute Total4;
    Value28: Byte absolute Total4;
    Value29: Byte absolute InnerArg8;
    Value30: Byte absolute InnerArg6;
    Value31: Byte absolute InnerArg;
    Value32: Byte absolute InnerArg3;
  begin
    UpdateConnStri(1);
    Num12 := OpCrArea14Word;
    Num13 := OpCrArea16Word;
    ClosRes3UpdateClosRes33;
    if Value29 <> 0 then
    begin
      WriteTimeErro(InnerArg8);
    end;
    DosUti28ReadTimeDosUti28(1);
    ClosArea52 := 0;
    Addr := nil;
    Value := InnerArg4;
    WriteConnect := 0;
    if TermKeysGetTermKeys11(ModeArea71View[ClosArea113].v) <> 0 then
    begin
      TermKeysUpdateTermKeys9('You must define address Zone:Net/Node.Point', 50, 1);
    end
    else
    begin
      Value25 := WritArea59;
      WritArea59 := 0;
      GetMem(SessArea2, 2048);                                        { Allocate the work area. }
      if DosUti24GetDosUti249(WritArea15) = 0 then
      begin
        Value26 := 0;
        Value27 := InnerArg9;
        if (CostArea67 <> 0) and (Value30 = 0) then
        begin
          ModemEdUpdateSetup(ScreenCols - 31, Value27);
        end;
        repeat
          Inc(Value26);
          LastKey := 0;                                               { Check the keyboard input. }
          if Value26 > 1 then
          begin
            DosUti24UpdateDosUti2412(WritArea15);
            WritReseUpdateDial(ConnArea25, 0);
            DialogsUpdateCarrier2(1);
            WritReseClearWritRese;
            UpdateDosUti28(50);
            if ConnArea27 <> 0 then
            begin
              ColoSeleUpdateColoSele16(ScreenCols - 30, ScreenRows - 3, WritArea97, '            Pausing for     ');
              DosUti28ReadTimeDosUti28(8);
              while (ConnArea27>DosUti28GetDosUti28(8)) and (KeyReady = 0) do
              begin
                ColoSeleUpdateColoSele16(ScreenCols - 6, ScreenRows - 3, InfoArea9, StriMessGetStriMess(ConnArea27 -
  DosUti28GetDosUti28(8), 3));
                WritReseGetWritRese4(ConnArea14, ConnArea15);
              end;
              ColoSeleUpdateColoSele16(ScreenCols - 30, ScreenRows - 3, WritArea97, ' (A)dd time, Timeout in     ');
              ColoSeleUpdateColoSele9(ScreenCols - 28, ScreenRows - 3, InfoArea9);
              CostArea99 := ModeArea44;
              if KeyReady <> 0 then
              begin
                LastKey := GetDosUti27;                               { Check the keyboard input. }
              end;
            end;
          end;
          if LastKey <> 27 then
          begin
            if Value30 <> 0 then
            begin
              if CostArea61View[Arg3].v <> 255 then
              begin
                if CostArea61View[Arg3].v = 0 then
                begin
                  Value27 := PbSeArea21Value;
                end
                else
                begin
                  Value27 := CostArea61View[Arg3].v;
                end;
                if FileArea52 <> Value27 then
                begin
                  TermKeysUpdateTermKeys7('Changing device');
                  WritReseUpdateWritRese21;
                  WritReseUpdateWritRese20(Value27);
                  WritReseUpdateOpen(1);
                  if PortResult <> 0 then
                  begin
                    ColoSeleUpdateColoSele28;
                    FileArea52 := PbSeArea21Value;
                    WritReseUpdateWritRese21;
                    WritReseUpdateWritRese20(FileArea52);
                    WritReseUpdateOpen(0);
                    LastKey := 27;                                    { Check the keyboard input. }
                  end
                  else
                  begin
                    DialogsUpdateCarrier3(0, ModeArea67, 1);
                    UpdateDosUti28(150);
                    WritReseClearWritRese;
                    ColoSeleUpdateColoSele28;
                  end;
                end
                else
                begin
                  WritReseUpdateWritRese20(Value27);
                  WritReseUpdateOpen(1);
                end;
                ConnArea17 := ModeArea8;
              end;
            end
            else
            begin
              if InnerArg9 = 0 then
              begin
                Value27 := PbSeArea21Value;
              end
              else
              begin
                Value27 := InnerArg9;
              end;
              if FileArea52 <> Value27 then
              begin
                TermKeysUpdateTermKeys7('Changing device');
                WritReseUpdateWritRese21;
                WritReseUpdateWritRese20(Value27);
                WritReseUpdateOpen(1);
                if PortResult <> 0 then
                begin
                  ColoSeleUpdateColoSele28;
                  FileArea52 := PbSeArea21Value;
                  WritReseUpdateWritRese21;
                  WritReseUpdateWritRese20(FileArea52);
                  WritReseUpdateOpen(0);
                  LastKey := 27;                                      { Check the keyboard input. }
                end
                else
                begin
                  DialogsUpdateCarrier3(0, ModeArea67, 1);
                  UpdateDosUti28(150);
                  WritReseClearWritRese;
                  ColoSeleUpdateColoSele28;
                end;
              end
              else
              begin
                WritReseUpdateOpen(1);
              end;
            end;
            if LastKey <> 27 then                                     { Check the keyboard input. }
            begin
              UpdateDosUti28(50);
              DosUti24UpdateDosUti2412(WritArea15);
              if Value31 = 0 then
              begin
                InnerArg := ModeArea52View[ClosArea115];
              end;
              if SetuArea50 <> 0 then
              begin
                WriteTimeErro('Private dialing enabled');
              end
              else
              begin
                WriteTimeErro('Dialing '+InnerArg+InnerArg2);
              end;
              WritReseUpdateDial(InnerArg+InnerArg2+ModeArea56, 0);
              if Value32 <> 0 then
              begin
                WriteTimeErro('Password protected session ('+TermKeysGetTermKeys14(InnerArg3)+')');
              end;
              DosUti28ReadTimeDosUti28(8);
              while (KeyReady = 0) and (DosUti28GetDosUti28(8)<2) do
              begin
                TimeSlicUpdateTimeSlic;
              end;
              DosUti24UpdateDosUti2412(WritArea15);
              WritReseClearWritRese;
              if (PbSeArea368 <> 0) and (ClosArea65 <> 0) then
              begin
                SetStart(InnerArg2, HostArea32);
                WriteTimeErro(DownArea23Text);
              end
              else
              begin
                {$I+}WriteLn;
              end;
              DosUti28ReadTimeDosUti28(1);
              DosUti28ReadTimeDosUti28(8);
              Num11 := ConnArea26;
              Value24 := 0;
            end;
            { Check the keyboard input. }
            while (Num11>DosUti28GetDosUti28(8)) and (DosUti24GetDosUti249(WritArea15) = 0) and (Value24 = 0) and (
  LastKey = 0) do
            begin
              if KeyReady <> 0 then
              begin
                LastKey := GetDosUti27;
                case LastKey of
                  65, 97:
                    begin
                      if Num11 < 300 then
                      begin
                        Inc(Num11, 15);
                      end;
                      LastKey := 0;                                   { Check the keyboard input. }
                    end;
                  32:
                    begin
                    end;
                else
                  if LastKey <> 27 then
                  begin
                    LastKey := 0;
                  end;
                end;
              end;
              ColoSeleUpdateColoSele16(ScreenCols - 6, ScreenRows - 3, InfoArea9, StriMessGetStriMess(Num11 -
  DosUti28GetDosUti28(8), 3));
              CostArea99 := ModeArea44;
              DosUti28ReadTimeDosUti28(7);
              while (ClosArea157(WritArea15) <> 0) and (DosUti28GetDosUti28(7)<2) and (KeyReady = 0) do
              begin
                while GetWritRese(FileArea50) <> 0 do
                begin
                  if SetuArea50 = 0 then
                  begin
                    Write(Chr(FileArea50));                           { Send the next part of the output. }
                  end;
                end;
                UpdateDosUti28(1);
              end;
              if (Pos(ConnArea24, StriHelpGetStriHelp12(DownArea7Text)) <> 0) and (DosUti24GetDosUti249(WritArea15) <> 0)
  then
              begin
                UpdateDosUti28(25);
              end;
              if DosUti24GetDosUti249(WritArea15) = 0 then
              begin
                for WritArea38Index := 1 to 6 do
                begin
                  { Locate the text in the string. }
                  if (FidoArea5View2[WritArea38].v <> 0) and (Pos(FidoArea5View[WritArea38], StriHelpGetStriHelp12(
DownArea7Text)) <> 0) then
                  begin
                    Value24 := WritArea38Value;
                    TermKeysUpdateTermKeys8(FidoArea5View[WritArea38], 1);
                    WritReseUpdateWritRese(FidoArea5View[WritArea38]);
                  end;
                end;
              end;
              WritReseGetWritRese4(ConnArea14, ConnArea15);
            end;
            if LastKey <> 27 then                                     { Check the keyboard input. }
            begin
              WriteLn;
            end;
            if DosUti24GetDosUti249(WritArea15) <> 0 then
            begin
              if ConnArea8Value = 0 then
              begin
                DosUti28ReadTimeDosUti28(1);
              end;
              ConnStarWriteWrite(0);
              WriteTimeErro('Carrier detect');
              WriteTimeErro('Connect speed : '+StriMessGetStriMess2(ConnArea17));
              WriteTimeErro('Connect string: '+ConnArea2);
              DosUti28ReadTimeDosUti28(8);
              while (ClosArea157(WritArea15) <> 0) and (DosUti24GetDosUti249(WritArea15) <> 0) and (DosUti28GetDosUti28(
  8)<2) do
              begin
                if GetWritRese(FidoArea4) <> 0 then
                begin
                  Write(Chr(FidoArea4));                              { Send the next part of the output. }
                end;
              end;
              if (InnerArg7>0) and (ConnArea17<InnerArg7) then
              begin
                TermKeysUpdateTermKeys7('Connect baud only '+StriMessGetStriMess2(ConnArea17)+', minimum is '+
  StriMessGetStriMess2(InnerArg7)+
'. Press ESC to hangup now!');
                DosUti28ReadTimeDosUti28(6);
                while (KeyReady = 0) and (DosUti28GetDosUti28(6)<10) do
                begin
                  ColoSeleUpdateColoSele14(3, 3, StriMessGetStriMess(10 - DosUti28GetDosUti28(6), 2));
                end;
                ColoSeleUpdateColoSele28;
                if KeyReady <> 0 then
                begin
                  LastKey := GetDosUti27;                             { Check the keyboard input. }
                  if LastKey = 27 then
                  begin
                    DialogsUpdateCarrier2(1);
                    LastKey := 32;
                  end;
                end;
              end;
            end;
          end;
        { Check the keyboard input. }
        until (DosUti24GetDosUti249(WritArea15) <> 0) or (LastKey = 27) or (Value26 >= ClosArea116) and (ClosArea116 <>
  0);
      end
      else
      begin
        WriteTimeErro('Carrier high, handshake at once');
      end;
      if DosUti24GetDosUti249(WritArea15) = 0 then
      begin
        SendArea := 0;
        if ConnArea8Value = 0 then
        begin
          DialogsUpdateCarrier2(1);
          UpdateConnStar;
        end
        else
        begin
          Value2 := ClosArea110;
          ClosArea110 := 0;
          DialogsUpdateCarrier2(1);
          TermKeysUpdateTime(1, 0);
          ClosArea110 := Value2;
          CostArea99 := CostArea21;
          if LogCArea2 <> 0 then
          begin
            { Finish the output line. }
            WriteLn(#13+ReadDateDosUti28+' '+DosUti28ReadTimeDosUti282+' '+LogCArea2Text);
          end;
        end;
      end
      else if (LastKey <> 27) and (DosUti24GetDosUti249(WritArea15) <> 0) then
      begin
        WritArea33Value := 1;
        DownArea30 := SetuArea31;
        DownArea31 := SetuArea33;
        Inc(PFields9(PbFiArea8Ptr)^.v);
        DosUti28ReadTimeDosUti28(8);
        GetMem(ClosArea30Ptr, 521);                                   { Allocate the work area. }
        FillChar(PByte(ClosArea30Ptr)^, 521, 0);
        if TimeErroGetTimeErro(ClosArea32, ClosArea33, Value30, ClosAreaValue, Value12, Value32, 1, Value28) <> 0 then
        begin
          FileArea12 := 0;
          ColoSeleUpdateColoSele30;
          DownArea16 := 1;
          Value6 := 0;
          FillChar(Value11, 400, 0);
          ClosRes3UpdateClosRes3;
          ClosRes3UpdateClosRes32;
          if PortResult = 0 then
          begin
            for WritArea38 := 1 to Value6 do
            begin
              Assign(ImpoArea17, Temp3[WritArea38]);                  { Associate the file with its DOS name. }
              {$I-}Erase(ImpoArea17);
              KeysArea22 := IOResult;
            end;
          end;
          DownArea16 := 0;
          ColoSeleUpdateColoSele31;
          FileArea42Value := 0;
          ColoArea36 := ClosArea70Value;
          WritReseClearWritRese;
          WriteConnect := 1;
          DialogsUpdateCarrier2(1);
        end
        else if LastKey <> 27 then
        begin
          WriteTimeErro('Timeout, terminating');
        end;
        FreeMem(ClosArea30Ptr, 521);                                  { Return the work area to the heap. }
        Value2 := ClosArea110;
        ClosArea110 := 0;
        if ClosArea65 <> 0 then
        begin
          SendArea := 0;
          ReportDialogsCarrier(DosUti28GetDosUti28(1) + Total4);
          CostArea99 := CostArea21;
          if LogCArea2 <> 0 then
          begin
            {$I+}WriteLn(#13+ReadDateDosUti28+' '+DosUti28ReadTimeDosUti282+' '+LogCArea2Text);
          end;
        end
        else
        begin
          SendArea := 65535;
          ReportDialogsCarrier(DosUti28GetDosUti28(1) + Total4);
        end;
        ClosArea110 := Value2;
      end;
      FreeMem(SessArea2, 2048);                                       { Return the work area to the heap. }
      WritArea59 := Value25;
      OpCrArea14Word := Num12;
      OpCrArea16Word := Num13;
      DownArea30 := SetuArea30;
      DownArea31 := SetuArea32;
      UpdateConnStri(0);
      if (ClosArea52 <> 0) and (CostArea79Value <> 0) and (RunExternalProgram('', CostArea79, 0, 0, 1) = 0) then
      begin
        TermKeysUpdateTermKeys8('Error running incoming mail program', 1);
      end;
      if InnerArg5 <> 0 then
      begin
        ClosRes7UpdateClosRes73(InnerArg5);
      end;
    end;
  end;

  {$F+}
  procedure ClosRes3UpdateClosRes34;
  var
    Value33: Longint;
    Value34: Byte;
    Num14: Byte;
    Temp23: TStr25;
    Value35: Byte absolute Value33;
    Value23: Byte absolute Temp23;
  begin
    ClosArea149 := 0;
    if ClosRes7GetClosRes78(LogCArea2, DownArea51Value, PbSeArea412Value, PbSeArea414Value, 1, '',
  ModeArea71View3[ClosArea113].v, Value35, Value34, Num14, Value23) <> 0 then
    begin
      WriteConnect(ModeArea52View[Value34]+Temp23, LogCArea2Text, DownArea51, ClosArea85, 1, 0, Value33, 'Calling '+
  ClosArea149Text, Num14);
    end;
  end;

  {$F+}
  procedure ClosRes3WriteClose;
  var
    Temp24: TStr61;
    Temp25: TStr25;
    Temp26: TStr25;
    Temp27: Text;
    Temp28: TByteArray512;
    Temp29: TStr31;
    Value36: Byte;
    Value37: Byte;
    Value38: Byte;
    Temp30: TStr2;
    Temp31: TByteArray4;
    Value39: Byte;
    Value40: Byte;
    Temp32: TStr25;
    Value41: Byte absolute Temp26;
    Value42: Byte absolute Temp24;
    Value43: Byte absolute Temp25;
    Value44: Byte absolute Temp31;
    Value45: Byte absolute Temp32;
    Temp33: TStr1 absolute Temp30;
    Value46: Byte absolute Temp30;
    Temp34: TStr30 absolute Temp29;
    Value47: Byte absolute Temp28;
  begin
    Value41 := 0;
    Value42 := 0;
    Value43 := 0;
    ClosArea72 := ClosRes7GetClosRes78(Value42, Value43, Value41, PbSeArea414Value, 0, '', ModeArea71View3[ClosArea113].v,
  Value44, Value39, Value40, Value45);
    ClearTermKeys(Temp26, ClosArea152Value);
    if (ClosArea72 = 0) and (Value41 <> 0) then
    begin
      ClosArea72 := DialogsGetDialogs11('Address not found, send to '+TermKeysGetTermKeys9(ClosArea152View)+' anyway ?',
  0, 0);
    end;
    if ClosArea72 <> 0 then
    begin
      Value36 := ClosArea100;
      ClosArea100 := 0;
      ChangeClosRes9(0);
      ClosArea100 := Value36;
      if (DownArea<>0) and (LastKey = 27) then                        { Check the keyboard input. }
      begin
        AsynPro6UpdateAsynPro66(ClosArea51Count, DownAreaValue, FileArea11);
      end
      else if (DownArea<>0) and (LastKey <> 27) then
      begin
        ClearTermKeys(Temp26, ClosArea152Value);
        if DialogsGetDialogs11('Delete files after sending', 0, 0) <> 0 then
        begin
          Temp33 := '^';
        end
        else
        begin
          Value46 := 0;
        end;
        if ClosArea85 <> 0 then
        begin
          Temp34 := 'MANUMAIL';
          ClosArea152 := ClosArea107;
          { Start the directory search. }
          FindFirst(GetClosRes7(ClosArea152)+'*.*', 32, SearchRec(ModeArea76View));
          if DosStatus = 3 then
          begin
            ClosRe10GetClosRe105(GetClosRes7(ClosArea152));
          end;
        end
        else
        begin
          Temp34 := DosUti29GetDosUti292(ClosArea153)+DosUti29GetDosUti292(ClosArea154);
          if ClosArea155 <> 0 then
          begin
            Temp34 := Temp29+'.PNT\0000'+DosUti29GetDosUti292(ClosArea155);
          end;
          { Start the directory search. }
          FindFirst(ClosRes7GetClosRes7(ClosArea152View)+'*.*', 32, SearchRec(ModeArea76View));
          if DosStatus = 3 then
          begin
            ClosRe10GetClosRe105(ClosRes7GetClosRes72(ClosArea152View));
          end;
        end;
        if SetTermKeys(GetClosRes7(ClosArea152)+Temp29+'.CLO', 1) <> 0 then
        begin
          SetTextBuf(LogCArea20, Value47, 512);
          ClosArea72 := CostArea75;
          if ClosArea72 <> 0 then
          begin
            { Associate the file with its DOS name. }
            Assign(PbSeArea403File, GetClosRes7(ClosArea152)+Temp29+'.BBS');
            {$I-}Append(PbSeArea403File);
            if IOResult <> 0 then
            begin
              Rewrite(PbSeArea403File);
              if IOResult <> 0 then
              begin
                ClosArea72 := 0;
              end;
            end;
          end;
          UpdateDosUti23(ClosArea51Value, WritArea15);
          AsynPro6UpdateAsynPro65(ClosArea51Ptr, DownArea);
          AsynPro6UpdateAsynPro63(ClosArea51Ptr, @AsynPro6GetAsynPro615);
          PFields10(PPointer(ClosArea51Ptr)^)^.v := 1;
          PFields11(PPointer(ClosArea51Ptr)^)^.v := 0;
          Value38 := 0;
          while AsynPro6GetAsynPro615(ClosArea51Ptr, LogCArea2) <> 0 do
          begin
            {$I+}WriteLn(LogCArea20, Temp30+LogCArea2Text);
            if ClosArea72 <> 0 then
            begin
              Value37 := 0;
              { Associate the file with its DOS name. }
              Assign(Temp27, StriMessGetStriMess23(StriHelpGetStriHelp7(LogCArea2Text))+'FILES.BBS');
              SetTextBuf(Temp27, SetuArea110Value, 4096);
              {$I-}Reset(Temp27);
              KeysArea22 := IOResult;
              if KeysArea22 = 0 then
              begin
                Value37 := 2;
              end
              else
              begin
                { Associate the file with its DOS name. }
                Assign(Temp27, StriMessGetStriMess23(StriHelpGetStriHelp7(LogCArea2Text))+'DESCRIPT.ION');
                {$I+}SetTextBuf(Temp27, SetuArea110Value, 4096);
                {$I-}Reset(Temp27);
                KeysArea22 := IOResult;
                if KeysArea22 = 0 then
                begin
                  Value37 := 1;
                end;
              end;
              if Value37 <> 0 then
              begin
                DownArea51 := StriHelpGetStriHelp5(LogCArea2Text);
                if Value38 = 0 then
                begin
                  Value38 := 1;
                  {$I+}WriteLn(PbSeArea403File);
                  { Finish the output line. }
                  WriteLn(PbSeArea403File, '- Files from '+CostArea46View[ClosArea113]+' '+TermKeysGetTermKeys9(
ModeArea71View[ClosArea113].v));
                  WriteLn(PbSeArea403File, '- Via '+StriMessGetStriMess37('cx'#9#161'p'#166#186#228'G', 23455,
  -1161939681)+' '+KeysArea4+
' '+ReadDateDosUti28+' '+DosUti28ReadTimeDosUti282);
                  WriteLn(PbSeArea403File);
                end;
                ImpoArea := 0;
                while (Byte(Eof(Temp27)) = 0) and (ImpoArea = 0) do
                begin
                  ReadLn(Temp27, DownArea23Text);
                  if StriHelpGetStriHelp12(StriMessGetStriMess29(DownArea23Text, 1))=DownArea51 then
                  begin
                    ImpoArea := 1;
                    if Value37 = 1 then
                    begin
                      WritArea38 := Pos(' ', DownArea23Text);         { Locate the text in the string. }
                      if WritArea38 <> 0 then
                      begin
                        WriteLn(PbSeArea403File, StriMessClearStriMess(Copy(DownArea23Text, 1, WritArea38), 13)+Copy(
  DownArea23Text, WritArea38 + 1, 255));
                      end;
                    end
                    else if Value37 = 2 then
                    begin
                      WriteLn(PbSeArea403File, DownArea23Text);
                      DownArea23Text := ' ';
                      { Check for the end of the file. }
                      while (DownArea23 <> 0) and (ClosArea74Value = 32) and (Byte(Eof(Temp27)) = 0) do
                      begin
                        ReadLn(Temp27, DownArea23Text);
                        if (DownArea23 <> 0) and (ClosArea74Value = 32) then
                        begin
                          WriteLn(PbSeArea403File, DownArea23Text);
                        end;
                      end;
                    end;
                  end;
                end;
                if ImpoArea = 0 then
                begin
                  { Finish the output line. }
                  WriteLn(PbSeArea403File, StriMessClearStriMess(DownArea51, 13)+'No description');
                end;
                {$I-}Close(Temp27);
                KeysArea22 := IOResult;
              end;
            end;
          end;
          Close(LogCArea20);
          KeysArea22 := IOResult;
          if ClosArea72 <> 0 then
          begin
            Close(PbSeArea403File);                                   { Release the file handle. }
            KeysArea22 := IOResult;
          end;
          AsynPro6UpdateAsynPro66(ClosArea51Count, DownAreaValue, FileArea11);
          DosUti23UpdateDosUti232(ClosArea51Value);
          if (ClosArea72 <> 0) and (Value37 <> 0) then
          begin
            Reset(LogCArea20);
            Assign(PbSeArea403File, GetClosRes7(ClosArea152)+Temp29+'.TMP');
            Rewrite(PbSeArea403File);
            while Byte(Eof(LogCArea20)) = 0 do                        { Check for the end of the file. }
            begin
              ReadLn(LogCArea20, DownArea23Text);
              if DownArea23Text<>'^'+GetClosRes7(ClosArea152)+Temp29+'.BBS' then
              begin
                WriteLn(PbSeArea403File, DownArea23Text);
              end;
            end;
            WriteLn(PbSeArea403File, '^'+GetClosRes7(ClosArea152)+Temp29+'.BBS');
            Close(LogCArea20);
            Close(PbSeArea403File);                                   { Release the file handle. }
            Erase(LogCArea20View);
            Rename(PbSeArea403View, GetClosRes7(ClosArea152)+Temp29+'.CLO');
            KeysArea22 := IOResult;
          end
          else if ClosArea72 <> 0 then
          begin
            Erase(PbSeArea403View);
          end;
          ClosRes7UpdateClosRes73(1);
          if (Value42 <> 0) and (ClosArea85 = 0) and (DialogsGetDialogs11('Call system now ?', 0, 1) <> 0) then
          begin
            WriteConnect(ModeArea52View[Value39]+Temp32, Temp24, Temp25, ClosArea85, 1, 0, 0, 'Calling '+ClosArea149Text,
  Value40);
          end;
        end;
      end;
    end;
  end;

  {$F+}
  procedure FindAddress;
  var
    Temp24: TStr61;
    Temp25: TStr25;
    Temp26: TStr25;
    Temp35: TByteArray4;
    Value48: Byte;
    Value49: Byte;
    Temp36: TStr25;
    Value41: Byte absolute Temp26;
    Value42: Byte absolute Temp24;
    Value43: Byte absolute Temp25;
    Value50: Byte absolute Temp35;
    Value51: Byte absolute Temp36;
  begin
    Value41 := 0;
    Value42 := 0;
    Value43 := 0;
    ClosArea72 := ClosRes7GetClosRes78(Value42, Value43, Value41, PbSeArea414Value, 0, '', ModeArea71View3[ClosArea113].v,
  Value50, Value48, Value49, Value51);
    ClearTermKeys(Temp26, ClosArea152Value);
    if (ClosArea72 = 0) and (Value41 <> 0) then
    begin
      ClosArea72 := DialogsGetDialogs11('Address not found, send to '+TermKeysGetTermKeys9(ClosArea152View)+' anyway ?',
  0, 0);
    end;
    if ClosArea72 <> 0 then
    begin
      ClosListUpdateClosList9(1);
      SetuArea9 := 0;
      for WritArea38 := 1 to ClosArea89 do
      begin
        if ClosArea91View[WritArea38].v <> 0 then
        begin
          Inc(SetuArea9);
        end;
      end;
      if (SetuArea9 <> 0) and (LastKey <> 27) then                    { Check the keyboard input. }
      begin
        if ClosArea85 <> 0 then
        begin
          LogCArea2Text := 'MANUMAIL';
          ClosArea152 := ClosArea107;
          FindFirst(GetClosRes7(ClosArea152)+'*.*', 32, SearchRec(ModeArea76View));
          if DosStatus = 3 then
          begin
            ClosRe10GetClosRe105(GetClosRes7(ClosArea152));
          end;
        end
        else
        begin
          LogCArea2Text := DosUti29GetDosUti292(ClosArea153)+DosUti29GetDosUti292(ClosArea154);
          if ClosArea155 <> 0 then
          begin
            LogCArea2Text := LogCArea2Text+'.PNT\0000'+DosUti29GetDosUti292(ClosArea155);
          end;
          { Start the directory search. }
          FindFirst(ClosRes7GetClosRes7(ClosArea152View)+'*.*', 32, SearchRec(ModeArea76View));
          if DosStatus = 3 then
          begin
            ClosRe10GetClosRe105(ClosRes7GetClosRes72(ClosArea152View));
          end;
        end;
        if SetTermKeys(GetClosRes7(ClosArea152)+LogCArea2Text+'.REQ', 1) <> 0 then
        begin
          for WritArea38 := 1 to ClosArea89 do
          begin
            if ClosArea91View[WritArea38].v <> 0 then
            begin
              WriteLn(LogCArea20, ClosArea88View[WritArea38]);        { Finish the output line. }
              if IOResult <> 0 then
              begin
                WritArea38 := ClosArea89;
              end;
            end;
          end;
          Close(LogCArea20);
          KeysArea22 := IOResult;
          ClosRes7UpdateClosRes73(1);
          if (Value42 <> 0) and (ClosArea85 = 0) and (DialogsGetDialogs11('Call system now ?', 0, 1) <> 0) then
          begin
            WriteConnect(ModeArea52View[Value48]+Temp36, Temp24, Temp25, ClosArea85, 1, 0, 0, 'Calling '+ClosArea149Text,
  Value49);
          end;
        end;
      end;
    end;
  end;

  {$F+}
  procedure ClosRes3UpdateClosRes35;
  var
    Num: Word;
    Value52: Byte;
    Value33: Byte;
    Num14: Word;
    Value53: Byte;
    Temp37: Byte;
    Temp8: TByteArray26;
    Idx2: Integer absolute Num14;
    Value54: Byte absolute Temp8;
    {$F+}
    procedure SetDirectory(Value21: Byte);
    var
      Num15: Word;
      Temp38: Word;
    begin
      Value53 := FileArea51;
      FileArea51 := 1;
      Num15 := OpCrArea14Word;
      Temp38 := OpCrArea16Word;
      ClosRes3UpdateClosRes33;
      ClearWindow;
      MoveCursor(1, 1);                                               { Position the cursor in the window. }
      ColoSeleUpdateColoSele21;
      repeat
        ColoSeleUpdateColoSele16(27, Value21 + 1, ModeArea44, #26);
        Num14 := 0;
        Assign(LogCArea20, ClosArea114+'MANUMAIL.REQ');
        Rewrite(LogCArea20);
        KeysArea22 := IOResult;
        if KeysArea22 <> 0 then
        begin
          if KeysArea22 = 3 then
          begin
            TermKeysUpdateTermKeys8('Outbound directory not found', 1);
          end
          else
          begin
            TermKeysUpdateTermKeys8(FormatDialogsError(KeysArea22), 1);
          end;
          Exit;
        end;
        Num14 := 0;
        SetuArea9 := 0;
        ClosArea72 := 1;
        for WritArea38 := 1 to ClosArea89 do
        begin
          if ClosArea91View[WritArea38].v <> 0 then
          begin
            { Start the directory search. }
            FindFirst(CostArea68+ClosArea88View[WritArea38], 32, SearchRec(ModeArea76View));
            if DosStatus <> 0 then
            begin
              if ClosArea72 <> 0 then
              begin
                {$I+}WriteLn(LogCArea20, ClosArea88View[WritArea38]);
                Inc(SetuArea9);
                if PbSeArea396View[Value21].v <= SetuArea9 then
                begin
                  ClosArea72 := 0;
                end;
              end;
              Inc(Num14);
            end;
          end
          else
          begin
            Dec(Num14);
          end;
        end;
        if Idx2 <= 0 then
        begin
          Num14 := 0;
        end;
        {$I-}Close(LogCArea20);
        KeysArea22 := IOResult;                                       { Check the file operation. }
        ClosRes7UpdateClosRes73(0);
        Inc(Num);
        CostArea99 := CostArea22;
        ColoSeleUpdateColoSele14(14, 5, StriMessGetStriMess(Num, 4));
        ColoSeleUpdateColoSele14(14, 6, StriMessGetStriMess(Idx2, 4));
        KeysArea40Value := 0;
        DownArea51Value := 0;
        PbSeArea412Value := 0;
        PbSeArea414Value := 0;
        ClosArea85 := 1;
        WriteConnect(ModeArea52View[PbSeArea395View[Value21].v], ClosArea117View[Value21], DownArea51,
ClosArea85, 0, 0, 0, 'Autorequest at: '+ClosArea146Text, 255);
        DosUti26UpdateDosUti2610;
        DosUti28ReadTimeDosUti28(8);
        { Check the keyboard input. }
        while (ClosArea102 + 2>DosUti28GetDosUti28(8)) and (LastKey <> 27) and (LastKey <> 32) do
        begin
          if KeyReady <> 0 then
          begin
            LastKey := GetDosUti27;
          end;
          ColoSeleUpdateColoSele16(ScreenCols - 6, ScreenRows - 3, InfoArea9, StriMessGetStriMess(ClosArea102 + 2 -
  DosUti28GetDosUti28(8), 3));
          TimeSlicUpdateTimeSlic;
        end;
        ColoSeleUpdateColoSele16(27, Value21 + 1, CostArea21, ' ');
        Inc(Value21);
        while (Value21 < 11) and (ClosArea117View2[Value21].v = 0) do
        begin
          Inc(Value21);
        end;
        if Value21 > 10 then
        begin
          Value21 := 1;
        end;
      until (Num14 = 0) or (LastKey = 27);                            { Check the keyboard input. }
      ColoSeleUpdateColoSele22;
      OpCrArea14Word := Num15;
      OpCrArea16Word := Temp38;
      if Idx2 <= 0 then
      begin
        TermKeysUpdateTermKeys8('No more files to request', 1);
      end;
      Assign(LogCArea20, ClosArea114+'MANUMAIL.REQ');
      Erase(LogCArea20View);
      KeysArea22 := IOResult;                                         { Check the file operation. }
      FileArea51 := Value53;
    end;

    {$F+}
    procedure ClosRes3UpdateSelect;
    var
      Temp38: TByteArray4;
      Value55: Byte absolute Temp38;
    begin
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(2, 10, Value33, CostArea23, 28, 30, 0);
      if LastKey <> 27 then
      begin
        ModemEdUpdateDial(PbSeArea395View[Value33].v);
        if LastKey <> 65535 then
        begin
          ColoSeleUpdateColoSele16(36, Value33 + 1, CostArea22, StriMessGetStriMess2(PbSeArea395View[Value33].v));
          if DosUti26GetDosUti2612(41, Value33 + 1, CostArea22, SetuArea17, 3, 100, PbSeArea396View[Value33].v) <> 27 then
          begin
            ColoSeleUpdateColoSele16(41, Value33 + 1, CostArea22, StriMessGetStriMess(PbSeArea396View[Value33].v, 3));
            if WritReseGetWritRese2(45, Value33 + 1, 25, ClosArea117View3[Value33].v) <> 27 then
            begin
              if (ClosArea117View2[Value33].v <> 0) and (ClosArea117View2[Value33].v < 5) and (
ClosArea118View[Value33].v in [80, 112]) then
              begin
                { Extract the required part of the string. }
                WritArea38 := Word(StriMessGetStriMess5(Copy(ClosArea117View[Value33], 2, 255)));
                ClosArea117View2[Value33].v := 0;
                if WritArea38 <> 0 then
                begin
                  if ClosArea65 = 0 then
                  begin
                    SetSize;
                  end;
                  if Longint(WritArea38)<=LogCArea3Index then
                  begin
                    ClosArea117View3[Value33].v := PFields12(PbFiArea8View[WritArea38])^.v;
                  end;
                end;
                ColoSeleUpdateColoSele14(45, Value33 + 1, StriMessClearStriMess(ClosArea117View[Value33], 25));
              end
              else if (ClosArea117View2[Value33].v in [1..5]) or (Length(StriMessGetStriMess12(
ClosArea117View[Value33], [45, 48..57])) <> 0) then
              begin
                KeysArea40Value := 0;
                if ClosRes7GetClosRes78(ClosArea146, PbSeArea412Value, PbSeArea413Value, PbSeArea414Value, 0, #255+
  StriHelpGetStriHelp12(ClosArea117View[Value33])+' ',
ModeArea71View3[ClosArea113].v, Value55, Value52, Temp37, Value54) <> 0 then
                begin
                  { Extract the required part of the string. }
                  ClosArea117View3[Value33].v := Copy(ClosArea146Text, 1, 25);
                  ColoSeleUpdateColoSele14(45, Value33 + 1, StriMessClearStriMess(ClosArea117View[Value33], 25));
                end;
              end;
            end;
          end;
        end;
      end;
    end;

  begin
    WriteMemory(1, 2, ScreenCols, 18, CostArea20, CostArea21, 3, 0, HostArea15, ' Auto request ');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele14(0, 16, Chr(CostArea6)+ClearStriMess(InfoArea, ScreenCols - 2)+Chr(CostArea7));
    ColoSeleUpdateColoSele26(21, 1, 25, 11, CostArea20, 1, 0);
    ColoSeleUpdateColoSele8(23, 1, 26);
    ColoSeleUpdateColoSele8(23, 11, 27);
    ColoSeleUpdateColoSele8(21, 3, 24);
    ColoSeleUpdateColoSele8(21, 8, 24);
    ColoSeleUpdateColoSele8(25, 4, 25);
    ColoSeleUpdateColoSele8(25, 9, 25);
    ColoSeleUpdateColoSele11(19, 1, 19, 15, CostArea5);
    ColoSeleUpdateColoSele14(19, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(19, 16, #193);
    ColoSeleUpdateColoSele14(0, 4, Chr(CostArea6)+ClearStriMess(InfoArea, 18)+Chr(CostArea7));
    CostArea99 := CostArea21;
    ColoSeleUpdateColoSele14(2, 1, 'Make autorequest');
    ColoSeleUpdateColoSele14(2, 2, 'Select files');
    ColoSeleUpdateColoSele14(2, 3, 'Edit numbers');
    ColoSeleUpdateColoSele14(2, 5, 'Calls      :');
    ColoSeleUpdateColoSele14(2, 6, 'Files left :');
    ColoSeleUpdateColoSele14(28, 1, ' # Prefix MaxReq Phone/node/searchstring/Pxxx (P12)');
    ColoSeleUpdateColoSele14(2, 9, 'Space = Next');
    ColoSeleUpdateColoSele14(2, 10, 'Esc   = Abort');
    CostArea99 := CostArea22;
    for WritArea38Index := 1 to 10 do
    begin
      ColoSeleUpdateColoSele14(28, WritArea38 + 1, StriMessGetStriMess(WritArea38, 2)+'      '+StriMessGetStriMess2(
  PbSeArea395View[WritArea38].v)+'    '+
StriMessGetStriMess(PbSeArea396View[WritArea38].v, 3)+' '+ClosArea117View[WritArea38]);
    end;
    Num := 0;
    Num14 := 0;
    ProtArea3 := 1;
    Value33 := 1;
    repeat
      DosUti26UpdateDosUti2611('POINTSYS.HLP', '^hAuto request^n');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(1, 3, ProtArea3, CostArea23, 1, 18, 0);
      if LastKey <> 27 then
      begin
        case ProtArea3 of
          1:
            begin
              if ClosArea89 <> 0 then
              begin
                if SetuArea7 = 187 then
                begin
                  Value52 := 1;
                  { Check the keyboard input. }
                  LastKey := DosUti26ClearDosUti26(2, 10, Value52, CostArea23, 28, 30, 0);
                  if LastKey <> 27 then
                  begin
                    SetDirectory(Value52);
                  end;
                end
                else
                begin
                  DialogsUpdateMenu;
                end;
              end
              else
              begin
                TermKeysUpdateTermKeys8('Select files to request first', 1);
              end;
              DosUti26UpdateDosUti2610;
            end;
          2:
            begin
              ClosListUpdateClosList9(1);
            end;
          3:
            begin
              ClosRes3UpdateSelect;
            end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey = 27;
    ColoSeleUpdateColoSele28;
  end;

  {$F+}
  procedure ClosRes3WriteClose2;
  var
    Temp39: TFile;
    Addr2: Pointer;
    Num16: Word;
    Num17: Word;
    Num18: Word;
    Num19: Word;
    Temp36: TByteArray6;
    Num20: Word;
    Num21: Word;
    Num22: Word;
    Num23: Word;
    Value56: Byte;
    Temp40: TByteArray3;
    Temp41: TByteArray4;
    Num24: Word;
    Temp42: TByteArray8;
    Value57: Byte;
    Value58: Byte;
    Num25: Word;
    Num26: Word;
    Num27: Word;
    Num28: Word;
    Num29: Word;
    Num30: Word;
    Num31: Word;
    Num32: Word;
    Num33: Word;
    Num34: Word;
    Num35: Word;
    Num36: Word;
    Temp43: TByteArray20;
    Temp44: TByteArray4;
    Num37: Word;
    Num38: Word;
    Num39: Word;
    Num40: Word;
    Num41: Word;
    TextBuf: String;
    Temp45: TStr5;
    Temp46: TByteArray8;
    Temp47: TByteArray62;
    Temp48: TByteArray4;
    Value59: Byte;
    Value60: Byte;
    Value61: Byte;
    Temp49: TStr26;
    Value62: Byte absolute Temp47;
    Value63: Byte absolute Temp48;
    Value64: Byte absolute Temp49;
    Value65: Byte absolute TextBuf;
    Value66: Byte absolute Num36;
    Temp50: TFields4 absolute Temp46;
    Num42: Word absolute Temp41;
    Num43: Word absolute Temp40;
    Num44: Word absolute Temp36;
    uACb: Byte absolute Temp42;
    Temp51: TFields17 absolute TextBuf;
    uDAb: Byte absolute Temp43;
    uDEw: Word absolute Temp44;
    Value67: Byte absolute Num41;
    Temp52: TFields18 absolute Temp45;
  begin
    if MemAvail<32000 then                                            { Check available heap space. }
    begin
      TermKeysUpdateTermKeys8('Need more memory', 1);
    end
    else
    begin
      Value62 := 0;
      CostArea := 1;
      SetuArea9 := TermKeysGetTermKeys17(ClosArea119Value, 'Node or searchstring', 25, AllCharsView);
      LogCArea2Text := ClosArea119;
      CostArea := 0;
      PbSeArea414Value := 0;
      if (SetuArea9 = 27) or (LogCArea2 = 0) then
      begin
        Exit;
      end;
      Value59 := ClosRes7GetClosRes78(ClosArea146, PbSeArea412Value, PbSeArea413Value, PbSeArea414Value, 0, LogCArea2Text,
  ModeArea71View3[ClosArea113].v, Value63, Value60, Value61,
Value64);
      if (Value59 <> 0) or (DialogsGetDialogs11('System not found, continue anyway', 0, 0) <> 0) then
      begin
        ClearTermKeys(PbSeArea413, ClosArea152Value);
        if PbSeArea414Value = 0 then
        begin
          PbSeArea414 := 'Sysop';
        end;
        SetuArea9 := TermKeysGetTermKeys17(PbSeArea414Value, 'To: ('+ClosArea149Text+', '+TermKeysGetTermKeys9(
  ClosArea152View)+')', 70, AllCharsView);
        PbSeArea414 := Copy(PbSeArea414, 1, 35);                      { Extract the required part of the string. }
        if (SetuArea9 = 27) or (PbSeArea414Value = 0) then
        begin
          Exit;
        end;
        LogCArea2 := 0;
        if ClosArea86 = 0 then
        begin
          DownArea23Text := 'Subject: (No pkt password)';
        end
        else
        begin
          DownArea23Text := 'Subject: (Pkt password: '+ClosArea86Text+')';
        end;
        SetuArea9 := TermKeysGetTermKeys17(LogCArea2, DownArea23Text, 70, AllCharsView);
        if (SetuArea9 = 27) or (LogCArea2 = 0) then
        begin
          Exit;
        end;
        Assign(LogCArea20, 'TERMINAT.MSG');                           { Associate the file with its DOS name. }
        Rewrite(LogCArea20);
        {$I+}WriteLn(LogCArea20, 'Hi '+StriMessGetStriMess29(PbSeArea414, 1));
        WriteLn(LogCArea20, #13#10#13#10#13#10+CostArea46View[ClosArea113]);
        {$I-}Close(LogCArea20);
        Assign(Temp39, 'TERMINAT.MSG');
        Reset(Temp39, 1);
        WritArea41 := FileSize(Temp39);
        Close(Temp39);
        KeysArea22 := IOResult;
        if ReportDialogsEditor('TERMINAT.MSG') = 0 then
        begin
          Exit;
        end;
        Reset(Temp39, 1);                                             { Open an existing file. }
        Num18 := Word(FileSize(Temp39));
        KeysArea22 := IOResult;
        if Num18=WritArea41 then
        begin
          Close(Temp39);
          KeysArea22 := IOResult;
        end
        else
        begin
          if (Num18 > 16384) and (DialogsGetDialogs11('WARNING message bigger than 16k, truncate ?', 1, 1) <> 0) then
          begin
            Num18 := 16384;
          end;
          GetMem(Addr2, Num18);                                       { Allocate the work area. }
          {$I+}BlockRead(Temp39, PByte(Addr2)^, Num18, Num19);
          {$I-}Close(Temp39);
          KeysArea22 := IOResult;
          FillChar(Value65, 256, 0);
          FillChar(Value66, 58, 0);
          GetTime(Num31, Num30, Num29, Num17);
          GetDate(Num34, Num33, Num32, Num16);
          Assign(Temp39, ClosRes7GetClosRes7(ClosArea152View)+'CUT');
          Temp46 := ClosArea152View;
          if ClosArea155 <> 0 then
          begin
            Temp50.v := 0;
            if DialogsGetDialogs12('Where do you want the message routed to        ', 'His/hers Boss : '+
  TermKeysGetTermKeys9(Temp46),
'Directly to   : '+TermKeysGetTermKeys9(ClosArea152View), 1, 1) = 1 then
            begin
              Assign(Temp39, ClosRes7GetClosRes7(Temp46)+'CUT');      { Associate the file with its DOS name. }
            end
            else
            begin
              Temp46 := ClosArea152View;
            end;
          end;
          FindFirst(ClosRes7GetClosRes72(ClosArea152View)+'*.*', 32, SearchRec(ModeArea76View));
          if DosStatus = 3 then
          begin
            ClosRe10GetClosRe105(ClosRes7GetClosRes72(ClosArea152View));
          end;
          Reset(Temp39, 1);                                           { Open an existing file. }
          if IOResult <> 0 then
          begin
            Rewrite(Temp39, 1);
            if IOResult <> 0 then
            begin
              TermKeysUpdateTermKeys8('Could not write message in outbound', 1);
              FreeMem(Addr2, Num18);
              Exit;
            end;
            Num36 := ImpoArea12View[ClosArea113].v;
            Num35 := ClosArea154;
            if ModeArea8<65535 then
            begin
              Num28 := ModeArea8Word;
            end;
            Num27 := 2;
            Num26 := ImpoArea11View[ClosArea113].v;
            Num25 := ClosArea153;
            Value58 := 255;
            { Extract the required part of the string. }
            Value57 := Word(StriMessGetStriMess5(Copy(KeysArea4, 1, 1)));
            Num24 := ModeArea71View3[ClosArea113].v;
            Num42 := ClosArea152;
            Value56 := Word(StriMessGetStriMess5(Copy(KeysArea4, 3, 2)));
            Num43 := 256;
            Num23 := 1;
            Num22 := Num24;
            Num21 := Num42;
            Num20 := ImpoArea13View[ClosArea113].v;
            Num44 := ClosArea155;
            if ClosArea86 <> 0 then
            begin
              Move(ClosArea87Value, uACb, ClosArea86);                { Copy the data to the destination. }
            end;
            {$I+}BlockWrite(Temp39, Value66, 58, Num19);
          end
          else if ClosRe10SetReset(ClosRes7GetClosRes7(Temp46)+'CUT')>58 then
          begin
            Seek(Temp39, FileSize(Temp39) - 2);
          end
          else
          begin
            Seek(Temp39, FileSize(Temp39));                           { Position the file before the next transfer. }
          end;
          Num41 := 2;
          Num40 := ImpoArea12View[ClosArea113].v;
          Num39 := ClosArea154;
          Num38 := ImpoArea11View[ClosArea113].v;
          Num37 := ClosArea153;
          TextBuf := StriMessGetStriMess3(Num32, 2)+' '+MonthAbbrevView[Num33]+' '+StriMessGetStriMess2(Num34 mod 100)+'  '+
  StriMessGetStriMess3(Num31, 2)+
':'+StriMessGetStriMess3(Num30, 2)+':'+StriMessGetStriMess3(Num29, 2)+#0;
          Move(Temp51.v, uDAb, 20);
          uDEw := 4;
          BlockWrite(Temp39, Value67, 34, Num19);                     { Write the buffered data. }
          TextBuf := PbSeArea414+#0;
          BlockWrite(Temp39, Temp51.v, Value65, Num19);
          TextBuf := CostArea46View[ClosArea113]+#0;
          BlockWrite(Temp39, Temp51.v, Value65, Num19);
          TextBuf := LogCArea2Text+#0;
          BlockWrite(Temp39, Temp51.v, Value65, Num19);
          WritArea38 := ClosArea155;
          ClosArea155 := 0;
          LogCArea2Text := TermKeysGetTermKeys9(ClosArea152View);
          ClosArea152View := ModeArea71View[ClosArea113].v;
          ClosArea155 := 0;
          LogCArea2Text := LogCArea2Text+' '+TermKeysGetTermKeys9(ClosArea152View);
          TextBuf := #1'INTL '+LogCArea2Text+#13#10;
          ClosArea155 := WritArea38;
          BlockWrite(Temp39, Temp51.v, Value65, Num19);               { Write the buffered data. }
          DosUArea25 := 1;
          WritArea41 := -1;
          LogCArea2Text := TermKeysGetTermKeys9(ModeArea71View[ClosArea113].v)+ReadDateDosUti28+DosUti28ReadTimeDosUti283;
          DosUArea25 := 0;
          for WritArea38 := 1 to LogCArea2 do
          begin
            WritArea41 := UpdateCrc32(LogCArea2View[WritArea38], WritArea41);
          end;
          LogCArea2Text := #1'MSGID: '+TermKeysGetTermKeys9(ModeArea71View[ClosArea113].v)+' '+StriHelpGetStriHelp11(
  DosUti29GetDosUti29(WritArea41))+
#13;
          BlockWrite(Temp39, CostArea8, LogCArea2, Num19);            { Write the buffered data. }
          if ImpoArea13View[ClosArea113].v <> 0 then
          begin
            TextBuf := #1'FMPT '+StriMessGetStriMess2(ImpoArea13View[ClosArea113].v)+#13#10;
            BlockWrite(Temp39, Temp51.v, Value65, Num19);
          end;
          if ClosArea155 <> 0 then
          begin
            TextBuf := #1'TOPT '+StriMessGetStriMess2(ClosArea155)+#13#10;
            BlockWrite(Temp39, Temp51.v, Value65, Num19);
          end;
          Temp45 := Copy(KeysArea4, 1, 4);                            { Extract the required part of the string. }
          if Copy(Temp45, 3, 2)='00' then
          begin
            Delete(Temp45, 2, 3);
          end
          else if Temp52.v = 48 then
          begin
            Delete(Temp45, 4, 1);
          end;
          TextBuf := #1'PID TER '+Temp45;
          if SetuArea7 = 187 then
          begin
            TextBuf := TextBuf+' +'+StriMessGetStriMess17(StartupGetStartup2(1, 1))+#13#10;
          end
          else
          begin
            TextBuf := TextBuf+' -'+StriMessGetStriMess35(KeysArea36, 666)+#13#10;
          end;
          BlockWrite(Temp39, Temp51.v, Value65, Num19);               { Write the buffered data. }
          BlockWrite(Temp39, PByte(Addr2)^, Num18, Num19);
          TextBuf := #13#10+StriMessGetStriMess37(#189'o'#154#148#22#6'('#255#212'%N'#137#128, 25690, -1161950294)+' '+
  KeysArea4+#0;
          BlockWrite(Temp39, Temp51.v, Value65, Num19);
          TextBuf := #0#0;
          BlockWrite(Temp39, Temp51.v, Value65, Num19);
          Close(Temp39);
          FreeMem(Addr2, Num18);
          ClosRes7UpdateClosRes73(1);
          if (Value59 <> 0) and (ClosArea146 <> 0) and (ClosArea85 = 0) and (DialogsGetDialogs11('Call system now ?', 0,
  1) <> 0) then
          begin
            WriteConnect(ModeArea52View[Value60]+Temp49, ClosArea146Text, PbSeArea412, 0, 1, 0, 0, 'Calling '+
  ClosArea149Text, Value61);
          end;
        end;
      end;
    end;
  end;

  {$F+}
  procedure ClosRes3UpdateClosRes36;
  begin
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele14(23, 0, ClearStriMess(ColoArea14, 40));
    LogCArea2Text := TermKeysGetTermKeys9(ModeArea71View[ClosArea113].v);
    ColoSeleUpdateColoSele14(23, 0, Chr(ModeArea6)+' Outbound '+LogCArea2Text+' '+Chr(ModeArea5));
    ColoSeleUpdateColoSele10(24, 0, LogCArea2 + 34, 0, ModeArea44);
  end;

  {$F+}
  procedure UpdateDial(InnerArg9: Byte);
  var
    Temp37: TByteArray8;
    Value68: Byte;
    Value15: Byte;
    Value69: Byte;
    Value16: Byte;
    Value70: Byte;
    Temp4: TByteArray3;
    Value17: Byte;
    Temp53: TByteArray1;
    Temp54: TItems22 absolute Value68;
    Num45: Word absolute Temp4;
  begin
    Value70 := 0;
    for WritArea38Index := 1 to 8 do
    begin
      if PbSeArea370View3[WritArea38].v <> 0 then
      begin
        Temp54[WritArea38] := HostArea41View[WritArea38].v;
      end
      else
      begin
        Temp54[WritArea38] := 0;
      end;
    end;
    Value17 := 8;
    while (Temp54[Value17] = 0) and (Value17 > 1) do
    begin
      Dec(Value17);
    end;
    Value68 := 0;
    Value15 := ClosArea116;
    ClosArea116 := 1;
    Value69 := 0;
    repeat
      if (Value68 > 0) and (Value16 <> 0) and ((Value69 + 1 < Value15) or (Value15 = 0)) then
      begin
        if Value68 = Value17 then
        begin
          Num45 := ConnArea27;
        end
        else
        begin
          Num45 := ClosArea102;
        end;
        TermKeysUpdateTermKeys7('Dial next system in    ');
        DosUti28ReadTimeDosUti28(8);
        while (Num45>DosUti28GetDosUti28(8)) and (KeyReady = 0) do
        begin
          ColoSeleUpdateColoSele14(23, 2, StriMessGetStriMess(Num45 - DosUti28GetDosUti28(8), 3));
        end;
        if KeyReady <> 0 then
        begin
          LastKey := GetDosUti27;                                     { Check the keyboard input. }
        end;
        ColoSeleUpdateColoSele28;
      end;
      Inc(Value68);
      while (Value68 < 9) and ((HostArea41View[Value68].v = 0) or (PbSeArea370View3[Value68].v = 0)) do
      begin
        Inc(Value68);
      end;
      if Value68 = 9 then
      begin
        Value68 := 1;
        while (Value68 < 9) and ((HostArea41View[Value68].v = 0) or (PbSeArea370View3[Value68].v = 0)) do
        begin
          Inc(Value68);
        end;
        Inc(Value69);
      end;
      { Check the keyboard input. }
      if (Value68 < 9) and ((Value69 < Value15) or (Value15 = 0)) and (LastKey <> 27) and (Temp54[Value68] <> 0) then
      begin
        KeysArea40Value := 0;
        Arg3 := Value68;
        if ClosArea65 <> 0 then
        begin
          PFields13(PbFiArea8Ptr)^.v := PbSeArea370View[Value68];
          PFields14(PbFiArea8Ptr)^.v := HostArea38View[Value68].v;
        end;
        if WriteConnect(ModeArea52View[HostArea38View[Value68].v], PbSeArea370View[Value68],
CostArea62View[Value68], 0, 1, 1, 0, 'Calling '+CostArea60View2[Value68], CostArea61View[Value68].v) <> 0
then
        begin
          Temp54[Value68] := 0;
          Value70 := 1;
        end;
        DosUti26UpdateDosUti2610;
      end;
      Value16 := 0;
      for WritArea38Index := 1 to 8 do
      begin
        if Temp54[WritArea38] <> 0 then
        begin
          Value16 := 1;
        end;
      end;
    { Check the keyboard input. }
    until (Value16 = 0) or (LastKey = 27) or (Value69 >= Value15) and (Value15 <> 0) or (InnerArg9 = 1) and (Value70 <>
  0);
    ClosArea116 := Value15;
  end;

  {$F+}
  procedure ClosRes3UpdateDial;
  begin
    ClosArea72 := 0;
    for WritArea38Index := 2 to 8 do
    begin
      if PbSeArea370View3[WritArea38].v <> 0 then
      begin
        ClosArea72 := 1;
      end;
    end;
    if ClosArea72 = 0 then
    begin
      if ClosArea111Value = 0 then
      begin
        TermKeysUpdateTermKeys8('No primary Boss defined', 1);
        Exit;
      end;
      Arg3 := 1;
      if ClosArea65 <> 0 then
      begin
        PFields13(PbFiArea8Ptr)^.v := ClosArea111;
        PFields14(PbFiArea8Ptr)^.v := ClosArea112;
      end;
      KeysArea40Value := 0;
      WriteConnect(ModeArea52View[HostArea38View[Arg3].v], PbSeArea370View[Arg3],
CostArea62View[Arg3], 0, 1, 1, PbSeArea371View[Arg3].v, 'Calling '+CostArea60View2[Arg3],
CostArea61View[Arg3].v);
    end
    else
    begin
      ColoSeleUpdateColoSele30;
      WriteMemory(10, 2, 63, 13, CostArea20, CostArea21, 3, 1, HostArea15, ' Call Boss ');
      CostArea99 := CostArea21;
      ColoSeleUpdateColoSele14(2, 1, 'Auto Dial Connect    One Boss with several numbers ');
      ColoSeleUpdateColoSele14(2, 2, 'Auto Dial All        Connect to different Boss''s');
      for WritArea38Index := 1 to 8 do
      begin
        if PbSeArea370View3[WritArea38].v <> 0 then
        begin
          ColoSeleUpdateColoSele16(2, WritArea38 + 2, CostArea22, StriMessClearStriMess(CostArea60View2[WritArea38], 21)+
PbSeArea370View[WritArea38]);
          if HostArea41View[WritArea38].v <> 0 then
          begin
            ColoSeleUpdateColoSele16(1, WritArea38 + 2, ModeArea44, Chr(ClosArea99));
          end;
        end;
      end;
      CostArea99 := CostArea20;
      ColoSeleUpdateColoSele11(21, 1, 21, 10, CostArea5);
      ColoSeleUpdateColoSele14(21, 0, Chr(CostArea3));
      ColoSeleUpdateColoSele14(21, 11, Chr(CostArea4));
      ColoSeleUpdateColoSele16(2, 11, HostArea15, ' '+Chr(ClosArea99)+' = Auto Dial ');
      ColoSeleUpdateColoSele16(25, 11, HostArea15, ' SPACE to toggle autodial ');
      repeat
        DosUti26UpdateDosUti2611('POINTSYS.HLP', '^hCall Boss^n');
        SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
        ModeArea3 := 0;
        SetuArea9 := 0;
        for WritArea38Index := 1 to 8 do
        begin
          if (HostArea41View[WritArea38].v <> 0) and (PbSeArea370View3[WritArea38].v <> 0) then
          begin
            Inc(SetuArea9);
          end;
        end;
        if SetuArea9 = 0 then
        begin
          ModeArea17 := 0;
          ModeArea18 := 0;
        end;
        for WritArea38Index := 1 to 8 do
        begin
          if PbSeArea370View3[WritArea38].v = 0 then
          begin
            ModeArea16View[WritArea38 + 2] := 0;
          end;
        end;
        ModeArea4 := 1;
        ModeArea40 := 32;
        { Check the keyboard input. }
        LastKey := DosUti26ClearDosUti26(1, 10, ClosArea139, CostArea23, 1, 20, 0);
        if (LastKey = 32) and (ClosArea139 > 2) then
        begin
          HostArea41View2[ClosArea139 - 2].v := HostArea41View[ClosArea139 - 2].v = 0;
          if HostArea41View[ClosArea139 - 2].v <> 0 then
          begin
            ColoSeleUpdateColoSele16(1, ClosArea139, ModeArea44, Chr(ClosArea99));
          end
          else
          begin
            ColoSeleUpdateColoSele16(1, ClosArea139, CostArea21, ' ');
          end;
        end;
      until (LastKey = 27) or (LastKey = 13);                         { Check the keyboard input. }
      ColoSeleUpdateColoSele28;
      ColoSeleUpdateColoSele31;
      if LastKey <> 27 then
      begin
        Arg3 := ClosArea139 - 2;
        if Idx <= 0 then
        begin
          UpdateDial(ClosArea139);
        end
        else
        begin
          if ClosArea65 <> 0 then
          begin
            PFields13(PbFiArea8Ptr)^.v := PbSeArea370View[Arg3];
            PFields14(PbFiArea8Ptr)^.v := HostArea38View[Arg3].v;
          end;
          KeysArea40Value := 0;
          WriteConnect(ModeArea52View[HostArea38View[Arg3].v], PbSeArea370View[Arg3],
CostArea62View[Arg3], 0, 1, 1, 0, 'Calling '+CostArea60View2[Arg3], CostArea61View[Arg3].v);
        end;
      end;
    end;
  end;

  {$F+}
  procedure UpdateMail;
  begin
    WriteMemory(1, 1, ScreenCols, ScreenRows, 0, 0, 0, 0, 0, '');
    ColoSeleUpdateColoSele16(1, ScreenRows - 1, InfoArea10, ClearStriMess(196, ScreenCols));
    CostEditUpdateCostEdit13;
    ColoSeleUpdateColoSele28;
  end;

begin
  Value9 := 0;
  if TermKeysGetTermKeys2(3) <> 0 then
  begin
    TermKeysUpdateTermKeys12;
    UpdateClosRes7(0);
    if ClosArea65 = 0 then
    begin
      SetSize;
    end;
    if (PbSeArea368 <> 0) and (ClosArea65 = 0) then
    begin
      TermKeysUpdateTermKeys8('The cost-manager requires a phonebook that can be loaded', 1);
    end
    else if MaxAvail<30250 then
    begin
      TermKeysUpdateTermKeys8('Need more memory for point system', 1);
    end
    else
    begin
      GetMem(ClosArea83, 5250);                                       { Allocate the work area. }
      Value3 := WritArea57;
      Value4 := WritArea56;
      Value5 := WritArea55;
      WriteMemory(1, 1, ScreenCols, 1, 7, 7, 0, 0, 0, '');
      WriteMemory(1, 2, ScreenCols, ScreenRows - 1, CostArea20, CostArea21, 3, 0, HostArea15, ' Point system ');
      CostArea99 := CostArea20;
      ColoSeleUpdateColoSele14(0, 16, Chr(CostArea6)+ClearStriMess(InfoArea, ScreenCols - 2)+Chr(CostArea7));
      ColoSeleUpdateColoSele11(20, 1, 20, 15, CostArea5);
      ColoSeleUpdateColoSele14(20, 0, Chr(CostArea3));
      ColoSeleUpdateColoSele14(20, 16, #193);
      ClosRes3UpdateClosRes36;
      ColoSeleUpdateColoSele14(1, ScreenRows - 3, StriMessClearStriMess(Chr(ModeArea6)+' V Log Passw F1-F12  Alt-F',
  ScreenCols - 2));
      ColoSeleUpdateColoSele14(ScreenCols - 50, ScreenRows - 3, ' Space abort/redial  (A)dd time, Timeout in     '+Chr(
  ModeArea5));
      ColoSeleUpdateColoSele14(0, 14, Chr(CostArea6)+ClearStriMess(InfoArea, 19)+Chr(CostArea7));
      ColoSeleUpdateColoSele10(2, ScreenRows - 3, ScreenCols - 3, ScreenRows - 3, WritArea97);
      ColoSeleUpdateColoSele9(3, ScreenRows - 3, InfoArea9);
      ColoSeleUpdateColoSele9(13, ScreenRows - 3, InfoArea9);
      ColoSeleUpdateColoSele10(15, ScreenRows - 3, 21, ScreenRows - 3, InfoArea9);
      ColoSeleUpdateColoSele10(23, ScreenRows - 3, 27, ScreenRows - 3, InfoArea9);
      ColoSeleUpdateColoSele10(ScreenCols - 49, ScreenRows - 3, ScreenCols - 45, ScreenRows - 3, InfoArea9);
      ColoSeleUpdateColoSele9(ScreenCols - 28, ScreenRows - 3, InfoArea9);
      ColoSeleUpdateColoSele16(21, 1, InfoArea7, StriMessClearStriMess(
  '   Node                     Files        Size     Flags ', ScreenCols - 22));
      CostArea99 := CostArea21;
      TermKeysUpdateTermKeys16(2, 1, 'C', 'Call Boss');
      TermKeysUpdateTermKeys16(2, 2, 'M', 'Call system');
      TermKeysUpdateTermKeys16(2, 3, 'S', 'Send files');
      TermKeysUpdateTermKeys16(2, 4, 'R', 'File requests');
      TermKeysUpdateTermKeys16(2, 5, 'K', 'Kill mail');
      TermKeysUpdateTermKeys16(2, 6, 'T', 'Auto request');
      TermKeysUpdateTermKeys16(2, 7, 'Z', 'Zoom mail');
      TermKeysUpdateTermKeys16(2, 8, 'E', 'Main address');
      TermKeysUpdateTermKeys16(2, 9, 'N', 'Send message');
      TermKeysUpdateTermKeys16(2, 10, 'H', 'Change mail');
      TermKeysUpdateTermKeys16(2, 11, 'L', 'Mail editor');
      TermKeysUpdateTermKeys16(2, 12, 'I', 'Import');
      TermKeysUpdateTermKeys16(2, 13, 'X', 'Export');
      TermKeysUpdateTermKeys16(2, 15, 'O', 'Configuration');
      ClosRes7UpdateClosRes7(0);
      ClosRes7UpdateClosRes73(1);
      if Arg <> 0 then
      begin
        UpdateDosUti28(100);
        DosUti24UpdateDosUti2412(WritArea15);
        WritReseClearWritRese;
        KeysArea40Value := 0;
        if Value13 = 0 then
        begin
          if Arg3 = 0 then
          begin
            if CostArea64 <> 0 then
            begin
              UpdateDial(2);
            end
            else
            begin
              UpdateDial(1);
            end;
          end
          else
          begin
            WriteConnect(ModeArea52View[HostArea38View[Arg3].v], PbSeArea370View[Arg3],
CostArea62View[Arg3], 0, 1, 1, 0, 'Calling '+CostArea60View2[Arg3], CostArea61View[Arg3].v);
          end;
        end
        else if ClosRes7GetClosRes78(ClosArea146, PbSeArea412Value, PbSeArea413Value, PbSeArea414Value, 0, Arg2,
  ModeArea71View3[ClosArea113].v, Value10, Value7, Value8,
Value9) <> 0 then
        begin
          WriteConnect(ModeArea52View[Value7]+Temp2, ClosArea146Text, PbSeArea412, 0, 0, 0, Total2, 'Calling '+
  ClosArea149Text, Value8);
        end;
      end
      else
      begin
        repeat
          WritArea57 := 1;
          WritArea56 := 0;
          WritArea55 := 0;
          LogCArea2Text := 'CMSRKTZENHLIX'#0'O';
          Move(CostArea8, CostArea9, LogCArea2);                      { Copy the data to the destination. }
          DosUti26UpdateDosUti2611('POINTSYS.HLP', '^hAlt-F7^n');
          SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
          SetuArea12 := @WritReseGetWritRese6;
          WritReseGetWritRese4(ConnArea14, ConnArea15);
          ModeArea4 := 1;
          ModeArea40Count := 19726675;
          SetuArea15 := 19136598;
          ModeArea42 := 25559429;
          ModeArea43 := 5701921;
          for WritArea38Index := 0 to 9 do
          begin
            ModeArea39View[WritArea38 + 10] := WritArea38 + 315;
          end;
          for WritArea38Index := 0 to 9 do
          begin
            ModeArea39View[WritArea38 + 20] := WritArea38 + 350;
          end;
          ClosArea97 := 25821577;
          ClosArea98Word := 280;
          ModeArea3 := 0;
          ScrArea26 := 0;
          { Check the keyboard input. }
          LastKey := DosUti26ClearDosUti26(1, 15, ClosArea138, CostArea23, 1, 19, 0);
          SetuArea12 := @GetDosUti26;
          CostArea99 := CostArea22;
          if LastKey <> 27 then
          begin
            if LastKey = 301 then
            begin
              WritReseUpdateWritRese24;
            end
            else if LastKey <> 13 then
            begin
              case DosUti26GetDosUti2619(LastKey) of                  { Check the keyboard input. }
                87:
                  begin
                    if TermKeysFindTermKeys(CostArea72) <> 0 then
                    begin
                      LogCArea2Text := KeysArea30Text+CostArea72;
                    end
                    else
                    begin
                      LogCArea2Text := PhonArea18Text+CostArea72;
                    end;
                    ReportDialogsEditor(LogCArea2Text);
                  end;
                280:
                  begin
                    UpdateMail;
                  end;
                289:
                  begin
                    ChangeClosRes9(1);
                  end;
                339:
                  begin
                    ClosRes7SetClose;
                  end;
                86:
                  begin
                    ReportDialogsList(WritArea108, 1);
                    LastKey := 0;                                     { Check the keyboard input. }
                  end;
                292:
                  begin
                    TermKeysUpdateDirectory(SetuArea85, SwapMode);
                  end;
                350..359, 393..394, 315..324, 389..390:
                  begin
                    if LastKey <= 324 then
                    begin
                      Inc(LastKey, 35);
                    end
                    else if LastKey >= 393 then
                    begin
                      Dec(LastKey, 33);
                    end
                    else if LastKey >= 389 then
                    begin
                      Dec(LastKey, 29);
                    end;
                    if DownArea38View2[LastKey - 349].v <> 0 then     { Check the keyboard input. }
                    begin
                      if StriHelpGetStriHelp12(DownArea38View[LastKey - 349])='@HELP' then
                      begin
                        ClosArea61Value := 0;
                        for WritArea38Index := 2 to 18 do
                        begin
                          ClosArea61View := ClosArea61+Chr(ColoSeleGetColoSele(WritArea38Value, ClosArea138));
                        end;
                        ClosArea61View := StriHelpGetStriHelp12(StriMessGetStriMess17(ClosArea61))+'^';
                        SetupIntlUpdateSetupIntl9;
                      end
                      else
                      begin
                        ClosArea148Value := 0;
                        KeysArea40Value := 0;
                        ClosArea149 := 0;
                        ClosArea151Value := 0;
                        DownArea8Value := 0;
                        { Check the keyboard input. }
                        if RunExternalProgram('', DownArea38View[LastKey - 349], 0, 0, 1) <> 0 then
                        begin
                        end;
                      end;
                    end;
                  end;
              end;
              ClosRes7UpdateClosRes73(1);
              LastKey := 0;
            end
            else
            begin
              case ClosArea138 of
                1:
                  begin
                    if DownArea6Value = 1 then
                    begin
                      DialogsUpdateMenu;
                    end
                    else
                    begin
                      ClosRes3UpdateDial;
                    end;
                  end;
                2:
                  begin
                    if DownArea6Value = 1 then
                    begin
                      DialogsUpdateMenu;
                    end
                    else
                    begin
                      ClosRes3UpdateClosRes34;
                    end;
                  end;
                3:
                  begin
                    ClosRes3WriteClose;
                  end;
                4:
                  begin
                    FindAddress;
                  end;
                5:
                  begin
                    ClosRes7SetClose;
                    ClosRes7UpdateClosRes73(1);
                  end;
                6:
                  begin
                    ClosRes3UpdateClosRes35;
                    ClosRes7UpdateClosRes73(1);
                  end;
                7:
                  begin
                    ClosRes7UpdateClosRes74;
                  end;
                8:
                  begin
                    ModemEdUpdateSelect3(ClosArea113);
                    ClosRes3UpdateClosRes36;
                    ClosRes7UpdateClosRes73(1);
                  end;
                9:
                  begin
                    ClosRes3WriteClose2;
                  end;
                10:
                  begin
                    ClosRes7UpdateClosRes75;
                  end;
                11:
                  begin
                    UpdateClosRes3;
                    ClosRes7UpdateClosRes73(1);
                  end;
                12:
                  begin
                    if DownArea6Value = 1 then
                    begin
                      DialogsUpdateMenu;
                    end
                    else
                    begin
                      RunExternalProgram('', CostArea77, 0, 0, 1);
                      DosUti26UpdateDosUti2610;
                      ClosRes7UpdateClosRes73(1);
                    end;
                  end;
                13:
                  begin
                    if DownArea6Value = 1 then
                    begin
                      DialogsUpdateMenu;
                    end
                    else
                    begin
                      RunExternalProgram('', CostArea78, 0, 0, 1);
                      DosUti26UpdateDosUti2610;
                      ClosRes7UpdateClosRes73(1);
                    end;
                  end;
                15:
                  begin
                    UpdateMail;
                  end;
              end;
              LastKey := 0;                                           { Check the keyboard input. }
            end;
          end;
        until (LastKey = 27) or (LastKey = 65535) or (LastKey = 301);
      end;
      ColoSeleUpdateColoSele28;
      ColoSeleUpdateColoSele28;
      WritReseClearWritRese;
      DosUti24UpdateDosUti2412(WritArea15);
      FreeMem(ClosArea83, 5250);
      WritArea57 := Value3;
      WritArea56 := Value4;
      WritArea55 := Value5;
    end;
  end;
end;

end.
