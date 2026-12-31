{ IEMSI server. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit Iemsi;
interface
uses Imports;
procedure IemsiWriteWrite;
procedure ProcessIemsi(Arg3: string);
function GetIemsi(Arg3: string): word;
function IemsiReadKey(var Arg5; Arg3: longint): boolean;
function IemsiReadKey2(Arg3: byte): boolean;
procedure UpperIemsi;
procedure IemsiUnpackDateSession(Arg3: byte);
procedure IemsiClearIemsi3;
function IemsiGetIemsi2: string;
function IemsiClearIemsi4: boolean;
function IemsiClearIemsi5: byte;
procedure IemsiAllocBufferServer;
procedure WriteIrq;
implementation

{ Associate a path with PbFiArea18. }
procedure IemsiWriteWrite;

begin
  if (IemsArea12<>0) and (UserArea18=#4) then begin
    assign(PbFiArea18, StarArea19+'EMSI.TXT');                        { Associate the file with its DOS name. }
    append(PbFiArea18);
    if ioresult<>0 then begin
      {$I+}rewrite(PbFiArea18); {$I-}
    end;
    {$I+}writeln(PbFiArea18, '---- '+MenuFmtGetMenuFmt6+' '+MenuFmtReadTime3+' ----'); {$I-}
    for CallArea4 := 1 to EmsiArea do begin
      {$I+}write(PbFiArea18, PItems(IemsArea3)^[CallArea4]); {$I-}
    end;
    {$I+}writeln(PbFiArea18, #13#10'------------------------------------'); {$I-}
    {$I+}close(PbFiArea18); {$I-}
  end;
end;


{ Update FileArea19 and call PItems. }
procedure ProcessIemsi(Arg3: string);
var
  ArgView: byte absolute Arg3;
  ArgView2: TCharArray256 absolute Arg3;

begin
  if ArgView+EmsiArea>3072 then begin
    exit;
  end;
  for FileArea19 := chr(1) to char(ArgView) do begin
    PItems(IemsArea3)^[ord(FileArea19)+EmsiArea] := ArgView2[ord(FileArea19)];
  end;
  inc(EmsiArea, ArgView);
end;


{ Update IemsArea2. }
function GetIemsi(Arg3: string): word;
var
  Value: byte;
  Value2: byte;
  Num: word;
  ArgView: byte absolute Arg3;
  ArgView2: TCharArray256 absolute Arg3;

begin
  Value := 0;
  IemsArea2 := 1;
  while (ArgView+IemsArea2<=EmsiArea) and (Value=0) do begin
    Value2 := 1;
    Num := 1;
    while (ArgView>Num) and (Value2<>0) do begin
      if PItems(IemsArea3)^[Num+IemsArea2-1]<>ArgView2[Num] then begin
        Value2 := 0;
      end;
      inc(Num);
    end;
    if Value2<>0 then begin
      Value := 1;
    end else begin
      inc(IemsArea2);
    end;
  end;
  if Value=0 then begin
    GetIemsi := 0;
  end else begin
    GetIemsi := IemsArea2;
  end;
end;


{ Call TStr10 and StartClock and compute the return value. }
function IemsiReadKey(var Arg5; Arg3: longint): boolean;

begin
  IemsiReadKey := false;
  if Arg3>1000 then begin
    dec(Arg3, 1000);
  end else begin
    TStr10(Arg5) := '          ';
  end;
  StartClock(6);                                                      { Mark the start of the interval. }
  repeat
    if TermEngGetTermEng9(InfoArea4) then begin
      TStr10(Arg5) := copy(TStr10(Arg5), 2, 9)+InfoArea4;
    end;
    if UpdateApmiApmo4(copy(TStr10(Arg5), 3, 8))='**EMSI_*' then begin
      TStr10(Arg5) := '         *';
    end;
    if (copy(TStr10(Arg5), 1, 9)='         ') and (TFields(Arg5).f<>'*') or (UpdateApmiApmo4(copy(TStr10(Arg5), 3, 7))=
  '**EMSI_') and (pos(
    TFields(Arg5).f, 'RIANCTHD')=0) then begin
      TStr10(Arg5) := '          ';
    end;
    if GetScreSave then begin
      LastKey := ScreSaveGetScreSave;                                 { Check the keyboard input. }
      if LastKey=27 then begin
        exit;
      end;
      LastKey := 0;
    end;
    if not GetApCom3(longint(EngArea8)) or (ElapsedSecs(6)>Arg3) then begin
      exit;
    end;
  until UpdateApmiApmo4(copy(TStr10(Arg5), 1, 7))='**EMSI_';
  IemsiReadKey := true;
end;


{ Update LastKey, EmsiArea, CallArea4 and call fillchar. }
function IemsiReadKey2(Arg3: byte): boolean;
var
  Temp: TByteArray1;  { temp }
  Total: longint;  { UpdateCrc32 result }

begin
  IemsiReadKey2 := false;
  LastKey := 0;                                                       { Check the keyboard input. }
  EmsiArea := 0;
  fillchar(PByte(IemsArea3)^, 3072, 0);
  if Arg3<>0 then begin
    ProcessIemsi('EMSI_ICI');
  end else begin
    ProcessIemsi('EMSI_ISI');
  end;
  StartClock(4);
  CallArea4 := 0;
  repeat
    if TermEngGetTermEng9(HostArea12) then begin
      ProcessIemsi(HostArea12);
      inc(CallArea4);
    end;
    if GetScreSave then begin
      LastKey := ScreSaveGetScreSave;                                 { Check the keyboard input. }
    end;
    if (ElapsedSecs(4)>5) or (LastKey=27) then begin
      exit;
    end;
  until CallArea4>=4;
  CallArea5 := UppercaseVideHelp(PFields2(IemsArea3)^.f+PFields3(IemsArea3)^.f+PFields(IemsArea3)^.f+PFields4(
  IemsArea3)^.f);
  StartClock(4);
  CallArea4 := 0;
  repeat
    if TermEngGetTermEng9(HostArea12) then begin
      ProcessIemsi(HostArea12);
      inc(CallArea4);
    end;
    if GetScreSave then begin
      LastKey := ScreSaveGetScreSave;                                 { Check the keyboard input. }
    end;
    if (ElapsedSecs(4)>12) or (LastKey=27) then begin
      exit;
    end;
  until CallArea4>=CallArea5+8;
  if LastKey<>27 then begin
    Total := -1;
    for IemsArea2 := 1 to CallArea5+12 do begin
      Total := UpdateCrc32(ord(PItems(IemsArea3)^[IemsArea2]), Total);
    end;
    PbFiArea2 := chr(0);
    for FileArea19 := chr(1) to chr(8) do begin
      PbFiArea2Text := PbFiArea2Text+PItems(IemsArea3)^[CallArea5+12+word(ord(FileArea19))];
    end;
    if UppercaseVideHelp(PbFiArea2Text)=Total then begin
      IemsiReadKey2 := true;
    end;
  end;
end;


{ Fill the buffer at IemsArea4. }
procedure UpperIemsi;
var
  Temp: word;  { GetIemsi result }

begin
  HostArea9 := 1;
  fillchar(IemsArea4, 336, 0);                                        { Initialise the work area. }
  Temp := GetIemsi('EMSI_ISI');
  IemsArea2 := Temp+13;
  while PItems(IemsArea3)^[IemsArea2]<>'}' do begin
    if IemsArea4<60 then begin
      IemsArea4View := IemsArea4View+PItems(IemsArea3)^[IemsArea2];
    end;
    inc(IemsArea2);
  end;
  IemsArea4View := GetStrUtil15(IemsArea4View);
  inc(IemsArea2, 2);
  while PItems(IemsArea3)^[IemsArea2]<>'}' do begin
    if IemsArea5<60 then begin
      IemsArea5View := IemsArea5View+PItems(IemsArea3)^[IemsArea2];
    end;
    inc(IemsArea2);
  end;
  if IemsArea5View=GetStrUtil14(#127'W'#12#7'во┴', 43597, -1161943318) then begin
    TermKeysUpdateTransfer(0);
    DgroArea298 := 1;
  end;
  IemsArea5View := GetStrUtil15(IemsArea5View);
  inc(IemsArea2, 2);
  while PItems(IemsArea3)^[IemsArea2]<>'}' do begin
    if IemsArea6<60 then begin
      IemsArea6View := IemsArea6View+PItems(IemsArea3)^[IemsArea2];
    end;
    inc(IemsArea2);
  end;
  IemsArea6View := GetStrUtil15(IemsArea6View);
  inc(IemsArea2, 2);
  while PItems(IemsArea3)^[IemsArea2]<>'}' do begin
    if IemsArea7<60 then begin
      IemsArea7View := IemsArea7View+PItems(IemsArea3)^[IemsArea2];
    end;
    inc(IemsArea2);
  end;
  IemsArea7View := GetStrUtil15(IemsArea7View);
  inc(IemsArea2, 2);
  while PItems(IemsArea3)^[IemsArea2]<>'}' do begin
    if IemsArea8<8 then begin
      IemsArea8View := IemsArea8View+PItems(IemsArea3)^[IemsArea2];
    end;
    inc(IemsArea2);
  end;
  IemsArea8View := GetStrUtil15(IemsArea8View);
  inc(IemsArea2, 2);
  while PItems(IemsArea3)^[IemsArea2]<>'}' do begin
    if IemsArea9<60 then begin
      IemsArea9View := IemsArea9View+PItems(IemsArea3)^[IemsArea2];
    end;
    inc(IemsArea2);
  end;
  IemsArea9View := GetStrUtil15(IemsArea9View);
  inc(IemsArea2, 2);
  while PItems(IemsArea3)^[IemsArea2]<>'}' do begin
    inc(IemsArea2);
  end;
  inc(IemsArea2, 2);
  while PItems(IemsArea3)^[IemsArea2]<>'}' do begin
    if IemsArea10<20 then begin
      IemsArea10View := IemsArea10View+PItems(IemsArea3)^[IemsArea2];
    end;
    inc(IemsArea2);
  end;
  IemsArea10View := GetStrUtil15(IemsArea10View);
  { Locate the text in the string. }
  if (UserArea48View[ord(IemsArea13)].a<>0) and ((pos('ZAP', UpdateApmiApmo4(IemsArea10View))<>0) or (pos('cess,2.',
    IemsArea4View)<>0)) then begin
    SessArea9 := 1;
  end;
end;


{ Update UserArea76, LastKey and call OpenWindow. }
procedure IemsiUnpackDateSession(Arg3: byte);

begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-38, 4, char(CentreCol+38), char(14), UserArea26, UserArea28, 3, 1, UserArea27, ' IEMSI Server ');
  RunWindows4;
  UserArea76 := UserArea26;
  WriteAt(0, 2, UserArea11+RepeatChar(ord(UserArea10), 75)+SmarArea3);
  ProcessWindows(13, 3, 13, 9, ord(DialArea4));
  WriteAt(13, 2, 'б');
  WriteAt(13, 10, ModeArea3);
  UserArea76 := UserArea28;
  WriteAt(2, 3, 'Id');
  WriteAt(2, 4, 'Name');
  WriteAt(2, 5, 'Location');
  WriteAt(2, 6, 'Operator');
  WriteAt(2, 7, 'Notice');
  WriteAt(2, 8, 'Local time');
  WriteAt(2, 9, 'Capabil.');
  UserArea76 := SetuArea17;
  if HostArea9<>0 then begin
    WriteAt(2, 1, 'You have reached');
  end else if IemsArea4=0 then begin
    WriteAt(2, 1, 'No IEMSI connection has been made in this session');
  end else begin
    WriteAt(2, 1, 'Last IEMSI session');
  end;
  WriteAt(15, 3, IemsArea4View);
  WriteAt(15, 4, IemsArea5View);
  WriteAt(15, 5, IemsArea6View);
  WriteAt(15, 6, IemsArea7View);
  WriteAt(15, 7, IemsArea9View);
  WriteAt(15, 9, IemsArea10View);
  if IemsArea8<>0 then begin
    UnpackTime(SmalHel2GetSmalHel2(IemsArea8View), EmsiArea4);        { Separate the DOS date and time. }
    WriteAt(15, 8, ZeroPad(EmsiArea7, 2)+ProtArea20+ZeroPad(EmsiArea8, 2));
  end;
  if Arg3<>0 then begin
    StartClock(2);
    while (UserArea47*10>ElapsedTicks(2)) and not GetScreSave do begin
    end;
  end else begin
    LastKey := ScreSaveGetScreSave;
  end;
  WinPickUpdateWinPick20;
  CloseWindow;
  RunWindows3;
end;


{ Fill the buffer at IemsArea11. }
procedure IemsiClearIemsi3;
var
  Temp: word;  { GetIemsi result }
  Temp2: TByteArray1;  { temp2 }
  Temp3: TStr50;  { argument to UpdateApmiApmo4 }
  Value3: byte absolute Temp3;

begin
  fillchar(IemsArea11, 181, 0);                                       { Initialise the work area. }
  HostArea9 := 1;
  Temp := GetIemsi('EMSI_ICI');
  IemsArea2 := Temp+13;
  while PItems(IemsArea3)^[IemsArea2]<>'}' do begin
    if IemsArea11<50 then begin
      IemsArea11View := IemsArea11View+PItems(IemsArea3)^[IemsArea2];
    end;
    inc(IemsArea2);
  end;
  IemsArea11View := GetStrUtil15(IemsArea11View);
  inc(IemsArea2, 2);
  while PItems(IemsArea3)^[IemsArea2]<>'}' do begin
    inc(IemsArea2);
  end;
  inc(IemsArea2, 2);
  while PItems(IemsArea3)^[IemsArea2]<>'}' do begin
    if HostArea16<50 then begin
      HostArea16View := HostArea16View+PItems(IemsArea3)^[IemsArea2];
    end;
    inc(IemsArea2);
  end;
  HostArea16View := GetStrUtil15(HostArea16View);
  inc(IemsArea2, 2);
  while PItems(IemsArea3)^[IemsArea2]<>'}' do begin
    if HostArea17<25 then begin
      HostArea17View := HostArea17View+PItems(IemsArea3)^[IemsArea2];
    end;
    inc(IemsArea2);
  end;
  HostArea17View := GetStrUtil15(HostArea17View);
  inc(IemsArea2, 2);
  while PItems(IemsArea3)^[IemsArea2]<>'}' do begin
    if HostArea18<25 then begin
      HostArea18View := HostArea18View+PItems(IemsArea3)^[IemsArea2];
    end;
    inc(IemsArea2);
  end;
  HostArea18View := GetStrUtil15(HostArea18View);
  inc(IemsArea2, 2);
  while PItems(IemsArea3)^[IemsArea2]<>'}' do begin
    if HostArea19<24 then begin
      HostArea19View := HostArea19View+PItems(IemsArea3)^[IemsArea2];
    end;
    inc(IemsArea2);
  end;
  HostArea19View := GetStrUtil15(HostArea19View);
  inc(IemsArea2, 2);
  while PItems(IemsArea3)^[IemsArea2]<>'}' do begin
    inc(IemsArea2);
  end;
  Value3 := 0;
  inc(IemsArea2, 2);
  while PItems(IemsArea3)^[IemsArea2]<>'}' do begin
    if Value3<50 then begin
      Temp3 := Temp3+PItems(IemsArea3)^[IemsArea2];
    end;
    inc(IemsArea2);
  end;
  HostArea20 := pos('TTY', UpdateApmiApmo4(Temp3))=0;                 { Locate the text in the string. }
  HostArea21 := LeadingNumber(StrUtilGetStrUtil52(Temp3, 2));
end;


{ Call DaysToDate and compute the return value. }
function IemsiGetIemsi2: string;
var
  Temp: word;  { argument to ZeroPad }
  Num2: word;
  Total: word;  { argument to DaysToDate }
  Temp4: TByteArray4;  { temp4 }

begin
  if (UserArea48=0) or (UserArea48=21914) then begin
    IemsiGetIemsi2 := '{}';
  end else begin
    DaysToDate(UserArea48, Total);
    if Total<1000 then begin
      inc(Total, 1900);
    end;
    IemsiGetIemsi2 := '{'+ZeroPad(Total, 4)+ZeroPad(Num2, 2)+ZeroPad(Temp, 2)+'}';
  end;
end;


{ Dispatch on KeysArea27 and call fillchar, ProcessIemsi. }
function IemsiClearIemsi4: boolean;
var
  Temp: TByteArray1;  { temp }
  Total: longint;  { UpdateCrc32 result }
  Temp5: TByteArray1;  { temp5 }
  Temp6: TStr80;  { argument to ProcessIemsi }
  Value4: TByteArray1;
  Temp7: TStr80;  { argument to ProcessIemsi }
  Value5: byte absolute Temp7;
  Value6: byte absolute Temp6;
  Temp8: TByteArray81 absolute Temp6;

begin
  IemsiClearIemsi4 := true;
  EmsiArea := 0;
  fillchar(PByte(IemsArea3)^, 3072, 0);                               { Initialise the work area. }
  ProcessIemsi('**EMSI_ICI0000');
  Temp7 := CnstArea32View[ord(IemsArea13)].a;
  if Value5=0 then begin
    Temp7 := ImpoArea9;
  end;
  if Value5=0 then begin
    IemsiClearIemsi4 := false;
    PutString(EngArea8, '**EMSI_IIR61E2'#13);
  end else begin
    ProcessIemsi('{'+Temp7+'}{'+StrUtilCopyText7(CnstArea75View[ord(IemsArea13)].a)+'}{'+StrUtilCopyText7(PbSeArea353)+
  '}{'+StrUtilCopyText7(PbSeArea354)+
    '}{}');
    if (FileArea20<>(-1)) and ((FidoArea16<>0) and (PFields7(FidoArea32View[FileArea20])^.f<>0)) then begin
      ProcessIemsi('{'+StrUtilCopyText7(PFields8(FidoArea32View[FileArea20])^.f)+'}');
    end else begin
      ProcessIemsi('{'+StrUtilCopyText7(CnstArea72View[ord(IemsArea13)].a)+'}');
    end;
    ProcessIemsi(IemsiGetIemsi2);
    case KeysArea27 of
      1..2: begin
        PbFiArea2Text := 'ANSI';
      end;
      3..8: begin
        PbFiArea2Text := 'AVT0';
      end;
      9: begin
        PbFiArea2Text := 'VT52';
      end;
      10: begin
        PbFiArea2Text := 'VT100';
      end;
      11: begin
        PbFiArea2Text := 'VT220';
      end;
    else
      PbFiArea2Text := 'TTY';
    end;
    if CnstArea38View[ord(IemsArea13)].a<>0 then begin
      PbSeArea417 := 'CHT,';
    end else begin
      PbSeArea417Value := 0;
    end;
    if UserArea48View[ord(IemsArea13)].a<>0 then begin
      ImpoArea3 := 'ZAP,';
    end else begin
      ImpoArea3Value := 0;
    end;
    ProcessIemsi('{'+PbFiArea2Text+','+LongStr(word(ord(EmulArea21)))+','+LongStr(word(ord(EmulArea22)))+',0}'+'{'+
  ImpoArea3+
    'ZMO,KER}{'+PbSeArea417+'TAB,ASCII8}');
    Temp6 := '{';
    with PView(@CnstArea32View3[ord(IemsArea13)].a)^ do begin
      if FieldValue<>0 then begin
        Temp6 := Temp6+'HOT,';
      end;
      if FieldValue2<>0 then begin
        Temp6 := Temp6+'HUSH,';
      end;
      if FieldValue3<>0 then begin
        Temp6 := Temp6+'MORE,';
      end;
      if FieldValue4<>0 then begin
        Temp6 := Temp6+'FSED,';
      end;
      if FieldValue5<>0 then begin
        Temp6 := Temp6+'NEWS,';
      end;
      if FieldValue6<>0 then begin
        Temp6 := Temp6+'MAIL,';
      end;
      if FieldValue7<>0 then begin
        Temp6 := Temp6+'FILE,';
      end;
      if FieldValue8<>0 then begin
        Temp6 := Temp6+'CLR,';
      end;
      if Temp8[Value6]=44 then begin
        Value6 := Value6-1;
      end;
      Temp6 := Temp6+'}';
      ProcessIemsi(Temp6);
    end;
    ProcessIemsi(TermKeysGetTermKeys5(1));
    PbFiArea2Text := VideHelpGetVideHelp2(EmsiArea-14);
    for FileArea19 := chr(1) to chr(4) do begin
      PItems(IemsArea3)^[ord(FileArea19)+10] := PbFiArea2View[ord(FileArea19)];
    end;
    Total := -1;
    for IemsArea2 := 3 to EmsiArea do begin
      Total := UpdateCrc32(ord(PItems(IemsArea3)^[IemsArea2]), Total);
    end;
    ProcessIemsi(VideHelpGetVideHelp(Total)+#13);
    for IemsArea2 := 1 to EmsiArea do begin
      FaxCArea30(EngArea8, ord(PItems(IemsArea3)^[IemsArea2]));
      UpdateOpCrt11(1);
    end;
  end;
end;


{ Update EmsiArea, PbFiArea2Text, FileArea19 and call fillchar. }
function IemsiClearIemsi5: byte;
var
  Temp: TByteArray1;  { temp }
  Total: longint;  { UpdateCrc32 result }
  Temp6: TByteArray82;  { temp6 }
  Value4: byte;
  Temp9: TByteArray3;  { argument to GetTime }
  Temp10: TByteArray2;  { argument to GetTime }
  Temp11: TByteArray2;  { argument to GetTime }
  Temp12: TByteArray2;  { argument to GetDate }
  Temp13: TByteArray2;  { argument to GetDate }
  Temp14: TByteArray2;  { argument to GetDate }
  Temp15: TByteArray2;  { argument to GetDate }
  Total2: longint;  { argument to PackTime }

begin
  IemsiClearIemsi5 := 1;
  EmsiArea := 0;
  fillchar(PByte(IemsArea3)^, 3072, 0);                               { Initialise the work area. }
  ProcessIemsi('**EMSI_ISI0000');
  ProcessIemsi('{Terminate,'+FidoArea15+',');
  if SetuArea10<>187 then begin
    ProcessIemsi('UnReg');
    if TermKeysGetTermKeys36>21 then begin
      ProcessIemsi('('+LongStr(TermKeysGetTermKeys36)+')');
    end;
  end else begin
    if (IemsArea>=1000) and (IemsArea<=1255) then begin
      Value4 := IemsAreaWord-1000;
    end else begin
      Value4 := 0;
    end;
    ProcessIemsi(UpdateApmiApmo3(VideHelpGetVideHelp3(Value4 xor 255)+VideHelpGetVideHelp(DgroArea286)));
  end;
  ProcessIemsi('}{'+StrUtilCopyText7(HostArea51)+'}{'+StrUtilCopyText7(PbSeArea353)+'}{'+StrUtilCopyText7(ImpoArea9));
  GetDate(Temp14, Temp13, Temp12, Temp15);                            { Read the system date. }
  GetTime(Temp11, Temp10, Temp9, Temp15);
  PackTime(Temp14, Total2);
  ProcessIemsi('}{'+GetSmalHel2(Total2)+'}{Copyright '+'1992,97'+' Strathrory Systems Ltd. All Rights Reserved}');
  ProcessIemsi('{\01}{}');
  PbFiArea2Text := VideHelpGetVideHelp2(EmsiArea-14);
  for FileArea19 := chr(1) to chr(4) do begin
    PItems(IemsArea3)^[ord(FileArea19)+10] := PbFiArea2View[ord(FileArea19)];
  end;
  Total := -1;
  for IemsArea2 := 3 to EmsiArea do begin
    Total := UpdateCrc32(ord(PItems(IemsArea3)^[IemsArea2]), Total);
  end;
  ProcessIemsi(VideHelpGetVideHelp(Total)+#13);
  for IemsArea2 := 1 to EmsiArea do begin
    FaxCArea30(EngArea8, ord(PItems(IemsArea3)^[IemsArea2]));
    UpdateOpCrt11(1);
  end;
end;


{ Write "Received IEMSI request" and other text. }
procedure IemsiAllocBufferServer;
label Branch, Branch2, Branch3;
var
  Value7: byte;
  Temp16: TByteArray11;  { argument to IemsiReadKey }
  Temp17: TStr10 absolute Temp16;

begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol+6, 4, char(CentreCol+38), char(10), ProtArea10, NodeArea11, 3, 1, ScrArea17,
  ' Negotiating IEMSI ');
  UserArea76 := NodeArea11;
  inc(OpCrArea14);
  UpdateOpCrt5(1, 1);
  {$I+}writeln(StdOutput, 'Received IEMSI request'); {$I-}
  if GetSoundQ<>0 then begin
    {$I+}writeln(StdOutput, 'Nice tune'); {$I-}
    SoundQUpdateSoundQ19;
  end;
  getmem(IemsArea3, 3072);
  LastKey := 0;                                                       { Check the keyboard input. }
  StartClock(3);
  Value7 := 0;
Branch:
  {$I+}writeln(StdOutput, 'Sending Client package'); {$I-}
  WaitTicks(20);
  if IemsiClearIemsi4 then begin
    repeat
      StartClock(2);
      inc(Value7);
      repeat
        if (Value7>3) or ((ElapsedSecs(3)>60) or not GetApCom3(longint(EngArea8))) then begin
          goto Branch3;
        end;
        if ElapsedSecs(2)>20 then begin
          goto Branch;
        end;
        if IemsiReadKey(Temp16, 10) and (UpdateApmiApmo4(Temp17)='**EMSI_ISI') then begin
          break;
        end;
        if UpdateApmiApmo4(Temp17)='**EMSI_IIR' then begin
          {$I+}writeln(StdOutput, 'Interrupted'); {$I-}
          goto Branch3;
        end;
        if UpdateApmiApmo4(Temp17)='**EMSI_NAK' then begin
          {$I+}writeln(StdOutput, 'Got NAK'); {$I-}
          goto Branch;
        end;
        if LastKey=27 then begin                                      { Check the keyboard input. }
          PutString(EngArea8, '**EMSI_IIR61E2'#13);
          goto Branch3;
        end;
        inc(Value7);
        {$I+}writeln(StdOutput, 'No Server package ?'); {$I-}
        TermKeysUpdateTermKeys19(Temp17, 1);
      until false;
Branch2:
      {$I+}writeln(StdOutput, 'Received Server package'); {$I-}
      if IemsiReadKey2(0) then begin
        UpperIemsi;
        {$I+}writeln(StdOutput, 'Sending ACK twice'); {$I-}
        PutString(EngArea8, '**EMSI_ACKA490'#13);
        PutString(EngArea8, '**EMSI_ACKA490'#13);
        if IemsArea12<>0 then begin
          IemsiWriteWrite;
        end;
        break;
        break;
      end;
      {$I+}writeln(StdOutput, 'CRC-error, sending NAK'); {$I-}
      PutString(EngArea8, '**EMSI_NAKEEC3'#13);
    until false;
  end;
Branch3:
  freemem(IemsArea3, 3072);                                           { Return the work area to the heap. }
  CloseWindow;
  if HostArea9<>0 then begin
    if UserArea47>0 then begin
      IemsiUnpackDateSession(1);
    end;
    RunTermEng3('----------- IEMSI information -');
    RunTermEng3('Software : '+IemsArea4View);
    RunTermEng3('Name     : '+IemsArea5View);
    RunTermEng3('Location : '+IemsArea6View);
    RunTermEng3('Sysop    : '+IemsArea7View);
    RunTermEng3('Notice   : '+IemsArea9View);
    if IemsArea8<>0 then begin
      UnpackTime(SmalHel2GetSmalHel2(IemsArea8View), EmsiArea4);      { Separate the DOS date and time. }
      RunTermEng3('Time     : '+ZeroPad(EmsiArea7, 2)+ProtArea20+ZeroPad(EmsiArea8, 2));
    end;
    if IemsArea10<>0 then begin
      RunTermEng3('Capabil. : '+IemsArea10View);
    end;
    RunTermEng3('-------------------------------');
  end else begin
    TermKeysUpdateTermKeys19('IEMSI aborted', 1);
    TermEngClearBuffer;
    FlushOutBuffer(longint(EngArea8));
  end;
end;


{ Write "Nice tune" and other text. }
procedure WriteIrq;
label Branch4, Branch5, Branch6, Branch7, Branch8;
var
  Value7: byte;
  Temp16: TByteArray11;  { argument to IemsiReadKey }
  Temp17: TStr10 absolute Temp16;

begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol+6, 4, char(CentreCol+38), char(10), ProtArea10, NodeArea11, 3, 1, ScrArea17,
  ' Negotiating IEMSI ');
  UserArea76 := NodeArea11;
  inc(OpCrArea14);
  UpdateOpCrt5(1, 1);
  if GetSoundQ<>0 then begin
    {$I+}writeln(StdOutput, 'Nice tune'); {$I-}
    SoundQUpdateSoundQ19;
  end;
  getmem(IemsArea3, 3072);
  LastKey := 0;
  StartClock(3);                                                      { Mark the start of the interval. }
  Value7 := 0;
  goto Branch5;
  repeat
    PutString(EngArea8, '**EMSI_IRQ8E08'#13);
Branch4:
    StartClock(2);
    inc(Value7);
    if Value7>3 then begin
      goto Branch8;
    end;
    if IemsiReadKey(Temp16, 10) and (UpdateApmiApmo4(Temp17)='**EMSI_ICI') then begin
      break;
    end;
  until false;
Branch5:
  {$I+}writeln(StdOutput, 'Receiving Client package'); {$I-}
  if IemsiReadKey2(1) then begin
    IemsiClearIemsi3;
    {$I+}writeln(StdOutput, 'Sending Server package'); {$I-}
    IemsiClearIemsi5;
    if IemsArea12<>0 then begin
      IemsiWriteWrite;
    end;
    goto Branch6;
  end else begin
    {$I+}writeln(StdOutput, 'CRC-error, sending NAK'); {$I-}
    PutString(EngArea8, '**EMSI_NAKEEC3'#13);
    goto Branch4;
  end;
Branch6:
  Value7 := 0;
Branch7:
  StartClock(2);                                                      { Mark the start of the interval. }
  inc(Value7);
  if Value7<=3 then begin
    if IemsiReadKey(Temp16, 10) then begin
      if UpdateApmiApmo4(Temp17)='**EMSI_NAK' then begin
        {$I+}writeln(StdOutput, 'Sending Server package'); {$I-}
        IemsiClearIemsi5;
        goto Branch7;
      end;
      if UpdateApmiApmo4(Temp17)='**EMSI_ACK' then begin
        goto Branch8;
      end;
    end;
    if ElapsedSecs(3)>60 then begin
      goto Branch8;
    end;
  end;
Branch8:
  freemem(IemsArea3, 3072);                                           { Return the work area to the heap. }
  CloseWindow;
end;

end.
