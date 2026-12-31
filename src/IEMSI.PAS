{ IEMSI server. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit Iemsi;
interface
uses Imports;
procedure IemsiWriteWrite;
procedure ProcessIemsi(Arg3: string);
function GetIemsi(Arg3: string): word;
function IemsiReadKey(var Arg5; Arg3: longint): boolean;
function IemsiReadKey2: boolean;
procedure UpperIemsi;
procedure IemsiUnpackDateSession(Arg3: byte);
function IemsiGetIemsi2: string;
function IemsiClearIemsi4: boolean;
procedure IemsiAllocBufferServer;
implementation

procedure IemsiWriteWrite;

begin
  if (SetuArea88<>0) and (UserArea23=#4) then begin
    assign(PbFiArea18, StarArea15+'EMSI.TXT');                        { Associate the file with its DOS name. }
    append(PbFiArea18);
    if ioresult<>0 then begin
      {$I+}rewrite(PbFiArea18); {$I-}
    end;
    {$I+}writeln(PbFiArea18, '---- '+MenuFmtGetMenuFmt6+' '+MenuFmtReadTime3+' ----'); {$I-}
    for CallArea4 := 1 to EmsiArea2 do begin
      {$I+}write(PbFiArea18, PItems(IemsArea3)^[CallArea4]); {$I-}
    end;
    {$I+}writeln(PbFiArea18, #13#10'------------------------------------'); {$I-}
    {$I+}close(PbFiArea18); {$I-}
  end;
end;


procedure ProcessIemsi(Arg3: string);
var
  ArgView: byte absolute Arg3;
  ArgView2: TCharArray256 absolute Arg3;

begin
  if ArgView+EmsiArea2>2048 then begin
    exit;
  end;
  for FileArea14 := chr(1) to char(ArgView) do begin
    PItems(IemsArea3)^[ord(FileArea14)+EmsiArea2] := ArgView2[ord(FileArea14)];
  end;
  inc(EmsiArea2, ArgView);
end;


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
  while (ArgView+IemsArea2<=EmsiArea2) and (Value=0) do begin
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


function IemsiReadKey(var Arg5; Arg3: longint): boolean;

begin
  IemsiReadKey := false;
  TStr10(Arg5) := '          ';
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


function IemsiReadKey2: boolean;
var
  Temp: TByteArray1;
  Total: longint;

begin
  IemsiReadKey2 := false;
  LastKey := 0;                                                       { Check the keyboard input. }
  EmsiArea2 := 0;
  fillchar(PByte(IemsArea3)^, 2048, 0);
  ProcessIemsi('EMSI_ISI');
  StartClock(4);
  CallArea4 := 0;
  repeat
    if TermEngGetTermEng9(HostArea7) then begin
      ProcessIemsi(HostArea7);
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
    if TermEngGetTermEng9(HostArea7) then begin
      ProcessIemsi(HostArea7);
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
    for FileArea14 := chr(1) to chr(8) do begin
      PbFiArea2Text := PbFiArea2Text+PItems(IemsArea3)^[CallArea5+12+word(ord(FileArea14))];
    end;
    if UppercaseVideHelp(PbFiArea2Text)=Total then begin
      IemsiReadKey2 := true;
    end;
  end;
end;


procedure UpperIemsi;
var
  Temp: word;

begin
  IemsArea := 1;
  Temp := GetIemsi('EMSI_ISI');
  fillchar(IemsArea4, 336, 0);                                        { Initialise the work area. }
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
    DgroArea168 := 1;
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
  if (UserArea58View[ord(IemsArea11)].a<>0) and ((pos('ZAP', UpdateApmiApmo4(IemsArea10View))<>0) or (pos('cess,2.',
    IemsArea4View)<>0)) then begin
    SessArea8 := 1;
  end;
end;


procedure IemsiUnpackDateSession(Arg3: byte);

begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-38, 4, char(CentreCol+38), char(14), UserArea31, UserArea32, 3, 1, HostArea11, ' IEMSI Server ');
  RunWindows4;
  UserArea95 := UserArea31;
  WriteAt(0, 2, UserArea13+RepeatChar(ord(ProtArea), 75)+UserArea14);
  ProcessWindows(13, 3, 13, 9, ord(UserArea12));
  WriteAt(13, 2, 'б');
  WriteAt(13, 10, UserArea9);
  UserArea95 := UserArea32;
  WriteAt(2, 3, 'Id');
  WriteAt(2, 4, 'Name');
  WriteAt(2, 5, 'Location');
  WriteAt(2, 6, 'Operator');
  WriteAt(2, 7, 'Notice');
  WriteAt(2, 8, 'Local time');
  WriteAt(2, 9, 'Capabil.');
  UserArea95 := UserArea33;
  if IemsArea<>0 then begin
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
    UnpackTime(SmalHel2GetSmalHel2(IemsArea8View), EmsiArea3);        { Separate the DOS date and time. }
    WriteAt(15, 8, ZeroPad(EmsiArea5, 2)+ProtArea22+ZeroPad(EmsiArea6, 2));
  end;
  if Arg3<>0 then begin
    StartClock(2);
    while (UserArea57*10>ElapsedTicks(2)) and not GetScreSave do begin
    end;
  end else begin
    LastKey := ScreSaveGetScreSave;
  end;
  WinPickUpdateWinPick20;
  CloseWindow;
  RunWindows3;
end;


function IemsiGetIemsi2: string;
var
  Temp: word;
  Num2: word;
  Total: word;
  Temp2: TByteArray4;

begin
  if (UserArea58=0) or (UserArea58=21914) then begin
    IemsiGetIemsi2 := '{}';
  end else begin
    DaysToDate(UserArea58, Total);
    if Total<1000 then begin
      inc(Total, 1900);
    end;
    IemsiGetIemsi2 := '{'+ZeroPad(Total, 4)+ZeroPad(Num2, 2)+ZeroPad(Temp, 2)+'}';
  end;
end;


function IemsiClearIemsi4: boolean;
var
  Temp: TByteArray1;
  Total: longint;
  Temp3: TByteArray1;
  Temp4: TStr80;
  Value3: byte absolute Temp4;
  Temp5: TByteArray81 absolute Temp4;

begin
  IemsiClearIemsi4 := true;
  EmsiArea2 := 0;
  fillchar(PByte(IemsArea3)^, 2048, 0);                               { Initialise the work area. }
  ProcessIemsi('**EMSI_ICI0000');
  ImpoArea3 := CnstArea32View[ord(IemsArea11)].a;
  if ImpoArea3Value=0 then begin
    ImpoArea3 := ImpoArea9;
  end;
  if ImpoArea3Value=0 then begin
    IemsiClearIemsi4 := false;
    PutString(EngArea8, '**EMSI_IIR61E2'#13);
  end else begin
    ProcessIemsi('{'+ImpoArea3+'}{'+StrUtilCopyText7(CnstArea77View[ord(IemsArea11)].a)+PbFiArea2Text+'}'+'{'+
  StrUtilCopyText7(PbSeArea353)+'}{'+
    StrUtilCopyText7(PbSeArea354)+'}{}');
    if (FileArea15<>(-1)) and ((FidoArea8<>0) and (PFields7(DialArea27View[FileArea15])^.f<>0)) then begin
      ProcessIemsi('{'+StrUtilCopyText7(PFields8(DialArea27View[FileArea15])^.f)+'}');
    end else begin
      ProcessIemsi('{'+StrUtilCopyText7(CnstArea74View[ord(IemsArea11)].a)+'}');
    end;
    ProcessIemsi(IemsiGetIemsi2);
    case KeysArea29 of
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
    if CnstArea38View[ord(IemsArea11)].a<>0 then begin
      HostArea55 := 'CHT,';
    end else begin
      HostArea55Value := 0;
    end;
    if UserArea58View[ord(IemsArea11)].a<>0 then begin
      ImpoArea3 := 'ZAP,';
    end else begin
      ImpoArea3Value := 0;
    end;
    ProcessIemsi('{'+PbFiArea2Text+','+LongStr(word(ord(EmulArea20)))+','+LongStr(word(ord(EmulArea21)))+',0}'+'{'+
  ImpoArea3+
    'ZMO,KER}{'+HostArea55+'TAB,ASCII8}');
    Temp4 := '{';
    with PView(@CnstArea32View3[ord(IemsArea11)].a)^ do begin
      if FieldValue<>0 then begin
        Temp4 := Temp4+'HOT,';
      end;
      if FieldValue2<>0 then begin
        Temp4 := Temp4+'HUSH,';
      end;
      if FieldValue3<>0 then begin
        Temp4 := Temp4+'MORE,';
      end;
      if FieldValue4<>0 then begin
        Temp4 := Temp4+'FSED,';
      end;
      if FieldValue5<>0 then begin
        Temp4 := Temp4+'NEWS,';
      end;
      if FieldValue6<>0 then begin
        Temp4 := Temp4+'MAIL,';
      end;
      if FieldValue7<>0 then begin
        Temp4 := Temp4+'FILE,';
      end;
      if FieldValue8<>0 then begin
        Temp4 := Temp4+'CLR,';
      end;
      if Temp5[Value3]=44 then begin
        Value3 := Value3-1;
      end;
      Temp4 := Temp4+'}';
      ProcessIemsi(Temp4);
    end;
    ProcessIemsi(TermKeysGetTermKeys5(1));
    PbFiArea2Text := VideHelpGetVideHelp2(EmsiArea2-14);
    for FileArea14 := chr(1) to chr(4) do begin
      PItems(IemsArea3)^[ord(FileArea14)+10] := PbFiArea2View[ord(FileArea14)];
    end;
    Total := -1;
    for IemsArea2 := 3 to EmsiArea2 do begin
      Total := UpdateCrc32(ord(PItems(IemsArea3)^[IemsArea2]), Total);
    end;
    ProcessIemsi(VideHelpGetVideHelp(Total)+#13);
    for IemsArea2 := 1 to EmsiArea2 do begin
      FaxCArea35(EngArea8, ord(PItems(IemsArea3)^[IemsArea2]));
      UpdateOpCrt11(1);
    end;
  end;
end;


procedure IemsiAllocBufferServer;
label Branch, Branch2, Branch3;
var
  Value4: byte;
  Temp6: TByteArray11;
  Temp7: TStr10 absolute Temp6;

begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol+6, 4, char(CentreCol+38), char(10), ProtArea11, ProtArea12, 3, 1, ScrArea13,
  ' Negotiating IEMSI ');
  UserArea95 := ProtArea12;
  inc(OpCrArea13);
  UpdateOpCrt5(1, 1);
  {$I+}writeln(StdOutput, 'Recieved IEMSI request'); {$I-}
  if GetSoundQ<>0 then begin
    {$I+}writeln(StdOutput, 'Nice tune'); {$I-}
    SoundQUpdateSoundQ19;
  end;
  getmem(IemsArea3, 2048);
  LastKey := 0;                                                       { Check the keyboard input. }
  StartClock(3);
  Value4 := 0;
Branch:
  {$I+}writeln(StdOutput, 'Sending Client package'); {$I-}
  WaitTicks(20);
  if IemsiClearIemsi4 then begin
    repeat
      StartClock(2);
      inc(Value4);
      repeat
        if (Value4>3) or ((ElapsedSecs(3)>60) or not GetApCom3(longint(EngArea8))) then begin
          goto Branch3;
        end;
        if ElapsedSecs(2)>20 then begin
          goto Branch;
        end;
        if IemsiReadKey(Temp6, 10) and (UpdateApmiApmo4(Temp7)='**EMSI_ISI') then begin
          break;
        end;
        if UpdateApmiApmo4(Temp7)='**EMSI_IIR' then begin
          {$I+}writeln(StdOutput, 'Interrupted'); {$I-}
          goto Branch3;
        end;
        if UpdateApmiApmo4(Temp7)='**EMSI_NAK' then begin
          {$I+}writeln(StdOutput, 'Got NAK'); {$I-}
          goto Branch;
        end;
        if LastKey=27 then begin                                      { Check the keyboard input. }
          PutString(EngArea8, '**EMSI_IIR61E2'#13);
          goto Branch3;
        end;
        inc(Value4);
        {$I+}writeln(StdOutput, 'No Server package ?'); {$I-}
      until false;
Branch2:
      {$I+}writeln(StdOutput, 'Received Server package'); {$I-}
      if IemsiReadKey2 then begin
        UpperIemsi;
        {$I+}writeln(StdOutput, 'Sending ACK twice'); {$I-}
        PutString(EngArea8, '**EMSI_ACKA490'#13);
        PutString(EngArea8, '**EMSI_ACKA490'#13);
        if SetuArea88<>0 then begin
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
  freemem(IemsArea3, 2048);                                           { Return the work area to the heap. }
  CloseWindow;
  if IemsArea<>0 then begin
    if UserArea57>0 then begin
      IemsiUnpackDateSession(1);
    end;
    RunTermEng3('----------- IEMSI information -');
    RunTermEng3('Software : '+IemsArea4View);
    RunTermEng3('Name     : '+IemsArea5View);
    RunTermEng3('Location : '+IemsArea6View);
    RunTermEng3('Sysop    : '+IemsArea7View);
    RunTermEng3('Notice   : '+IemsArea9View);
    if IemsArea8<>0 then begin
      UnpackTime(SmalHel2GetSmalHel2(IemsArea8View), EmsiArea3);      { Separate the DOS date and time. }
      RunTermEng3('Time     : '+ZeroPad(EmsiArea5, 2)+ProtArea22+ZeroPad(EmsiArea6, 2));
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

end.
