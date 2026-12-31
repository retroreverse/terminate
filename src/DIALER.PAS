{ Dialling and connection status. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit Dialer;
interface
uses Imports;
function DialerGetConnect(Arg11: byte): string;
procedure DialerUpdateDialer4;
procedure DialerUpdateConnect(Arg11: word);
procedure DialerReadDateFile(Arg12: string; Arg11: byte);
procedure UpperDialer2(Arg11: word);
procedure SetDialer(Arg12: char; Arg11: byte);
procedure ConfirmDialerSystem(Arg11: word);
procedure TimeDialer(Arg11: longint);
procedure DialerUpdateDialer5(Arg11: word);
procedure ShowDialerCall(Arg11: word);
procedure DialerFindFileNumber(Arg11: byte);
implementation

{ Dispatch on Arg11. }
function DialerGetConnect(Arg11: byte): string;

begin
  case Arg11 of
    1: begin
      DialerGetConnect := '@INFO';
    end;
    2: begin
      DialerGetConnect := '@START';
    end;
    3: begin
      DialerGetConnect := '@CONNECT';
    end;
    4: begin
      DialerGetConnect := '@MINIMUM';
    end;
    5: begin
      DialerGetConnect := '@MAXIMUM';
    end;
    6: begin
      DialerGetConnect := '@CONNECTSEC';
    end;
    7: begin
      DialerGetConnect := '@CHARGESECOND';
    end;
    8: begin
      DialerGetConnect := '@STARTATONCE';
    end;
    9: begin
      DialerGetConnect := '@PAYBYPERIOD';
    end;
    10: begin
      DialerGetConnect := '@DISCOUNT';
    end;
  else
    DialerGetConnect := '';
  end;
end;


{ Update KeysArea24, DialArea8, EngArea20. }
procedure DialerUpdateDialer4;

begin
  KeysArea24 := 0;
  DialArea8 := 0;
  EngArea20 := 0;
  DgroArea306 := 0;
  DialArea9 := UserArea56;
  DialArea16 := PbSeArea376;
  DialArea11 := UserArea57;
  DialArea14 := DialArea46;
  DialArea10 := UserArea58;
  DialArea12 := UserArea59;
  DialArea13 := UserArea60;
  DialArea15 := PbSeArea377;
  DialArea17 := UserArea61;
end;


{ Update UserArea76, Temp, Temp3 and call OpenWindow. }
procedure DialerUpdateConnect(Arg11: word);
var
  Value: TByteArray1;
  Temp: TStr60;  { StrUtilDeleteText4 result }
  Temp2: TByteArray1;  { temp2 }
  Temp3: TStr60;  { temp3 }
  Value2: byte;
  Value3: byte absolute Temp3;

begin
  if EngArea24=#5 then begin
    Value2 := 1;
  end else begin
    Value2 := 0;
  end;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-38, 4, char(CentreCol+38), char(Value2+17), ProtArea10, NodeArea11, 1, 1, NodeArea11,
  ' Cost control ');
  RunWindows4;
  UserArea76 := ProtArea10;
  ProcessWindows(18, 1, 18, Value2+12, ord(DialArea4));
  WriteAt(18, Value2+13, 'С');
  WriteAt(18, 0, 'Т');
  if Arg11>0 then begin
    WriteAt(65, Value2+13, 'Д P Pause У');
    ColourRect(66, Value2+13, 74, 13, ord(NodeArea11));
  end;
  UserArea76 := NodeArea11;
  WriteAt(2, 1, 'Costfile');
  WriteAt(2, 2, 'Location');
  WriteAt(2, 3, 'Start cost');
  WriteAt(2, 4, 'Connect costs');
  WriteAt(2, 5, 'Minimum cost');
  WriteAt(2, 6, 'Maximum cost');
  WriteAt(2, 7, 'Connect seconds');
  WriteAt(2, 8, 'Charge second');
  WriteAt(2, 9, 'Start at once');
  WriteAt(2, 10, 'Minute / period');
  WriteAt(2, 11, 'Discount');
  if Value2=1 then begin
    WriteAt(2, 13, 'CAPI units');
  end;
  WriteAt(20, 1, StrUtilGetStrUtil50(SetuArea94+CnstArea82View[DialArea20], 50));
  WriteAt(20, 2, DgroArea306View);
  WriteAt(20, 3, CallArea17+' '+StrUtilDeleteText4(DialArea9));
  WriteAt(20, 4, CallArea17+' '+StrUtilDeleteText4(DialArea16));
  WriteAt(20, 5, CallArea17+' '+StrUtilDeleteText4(DialArea11));
  WriteAt(20, 6, CallArea17+' '+StrUtilDeleteText4(DialArea14));
  WriteAt(20, 7, LongStr(word(DialArea10))+' seconds');
  WriteAt(20, 8, LongStr(DialArea12)+' seconds');
  WriteAt(20, 9, YesNo(DialArea13));
  WriteAt(20, 11, LongStr(word(DialArea17))+'%');
  if Arg11=0 then begin
    WriteAt(2, 12, 'Used this call');
  end else begin
    WriteAt(2, 12, 'Found at line');
  end;
  if DialArea15=0 then begin
    WriteAt(20, 10, 'Minute charge');
    { Display the text with its screen attribute. }
    WriteColourAt(36, 10, ScrArea17, CallArea17+' '+StrUtilDeleteText4(DialArea8));
  end else begin
    WriteAt(20, 10, 'Pay by period');
    WriteColourAt(36, 10, ScrArea17, 'Add '+CallArea17+' '+StrUtilDeleteText4(DialArea15)+' every '+LongStr(DialArea8)+
  ' seconds');
  end;
  if Arg11=0 then begin
    Value3 := 0;
    while not GetScreSave do begin
      Temp := StrUtilDeleteText4(TermEngGetTermEng10(pointer(ElapsedSecs(1))))+'  '+NumberField(word(DialArea10)+
  ElapsedSecs(1), 5)+' seconds';
      if Temp3<>Temp then begin
        WriteAt(20, 12, CallArea17+' '+Temp);
        if Value2=1 then begin
          WriteAt(20, 13, NumberField(PFields(DigiArea7)^.f, 6));
        end;
        Temp3 := Temp;
      end;
    end;
  end else begin
    WriteColourAt(20, 12, NodeArea11, LongStr(Arg11));                { Display the text with its screen attribute. }
    StartClock(8);
    while (ElapsedTicks(8)<250) and not GetScreSave do begin
      TaskEnvUpdateTaskEnv5;
    end;
    if GetScreSave then begin
      LastKey := GetWinPick10(ScreSaveGetScreSave);
      if LastKey=80 then begin
        WriteColourAt(67, Value2+13, char(ord(NodeArea11) or 128), 'Paused ');
        if Value2=1 then begin
          WriteAt(20, 13, NumberField(PFields(DigiArea7)^.f, 6));
        end;
        LastKey := ScreSaveGetScreSave;                               { Check the keyboard input. }
        LastKey := 0;
      end;
      if LastKey<>27 then begin
        LastKey := 0;
      end;
    end;
  end;
  CloseWindow;
end;


{ Associate a path with PbFiArea18. }
procedure DialerReadDateFile(Arg12: string; Arg11: byte);
var
  Temp4: TByteArray2;  { argument to GetDate }
  Num: word;
  Num2: word;
  Temp5: TByteArray2;  { argument to GetDate }
  Num3: word;
  Num4: word;
  Temp6: string;  { WordAt result }
  Num5: word;
  Value4: byte absolute Num3;
  Temp7: TByteArray256 absolute Temp6;

begin
  DialerUpdateDialer4;
  Num5 := 0;
  if (PbSeArea373<>0) and (CnstArea82View3[DialArea20].a<>0) then begin
    assign(PbFiArea18, SetuArea94+CnstArea82View[DialArea20]);        { Associate the file with its DOS name. }
    settextbuf(PbFiArea18, FidoArea43, 4096);
    reset(PbFiArea18);
    if ioresult=0 then begin
      ImpoArea3 := TrimChars(Arg12, [32, 45]);
      FidoArea18 := false;
      FileArea19 := MenuFmtGetMenuFmt8;
      if FileArea19=#0 then begin
        FileArea19 := chr(7);
      end;
      {$I+}while not eof(PbFiArea18) and not FidoArea18 do begin{$I-}
        {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
        inc(Num5);
        Temp6 := PbFiArea2;
        PbFiArea2 := UpdateApmiApmo4(PbFiArea2);
        if (PbFiArea2Ch<>#0) and (HostArea11='@') then begin
          PbFiArea2 := WordAt(PbFiArea2, 1);
          Num4 := 0;
          for Num3 := 1 to 10 do begin
            if PbFiArea2=DialerGetConnect(Value4) then begin
              Num4 := Num3;
              break;
            end;
          end;
          if Num4>0 then begin
            case Num4 of
              1: begin
                { Extract the required part of the string. }
                DgroArea306View := copy(TrimLeft(SkipWord(Temp6, 1)), 1, 50);
              end;
              2: begin
                DialArea9 := LeadingNumber(WordAt(Temp6, 2));
              end;
              3: begin
                DialArea16 := LeadingNumber(WordAt(Temp6, 2));
              end;
              4: begin
                DialArea11 := LeadingNumber(WordAt(Temp6, 2));
              end;
              5: begin
                DialArea14 := LeadingNumber(WordAt(Temp6, 2));
              end;
              6: begin
                DialArea10 := LeadingNumber(WordAt(Temp6, 2));
              end;
              7: begin
                DialArea12 := LeadingNumber(WordAt(Temp6, 2));
              end;
              8: begin
                DialArea13 := UpdateApmiApmo4(WordAt(Temp6, 2))='ON';
              end;
              9: begin
                DialArea15 := LeadingNumber(WordAt(Temp6, 2));
              end;
              10: begin
                DialArea17 := LeadingNumber(WordAt(Temp6, 2));
              end;
            end;
          end;
        end else if (PbFiArea2Ch<>#0) and not (HostArea11 in ['%', ';']) and (length(WordAt(PbFiArea2, 4))<>0) and ((pos(
    TrimChars(ReplaceChars(WordAt(PbFiArea2, 1), [95], 32), [32, 45]), ImpoArea3)=1) or (WordAt(PbFiArea2, 1)='ALL'))
  then begin
          Temp6 := WordAt(PbFiArea2, 2);
          GetDate(Temp4, Num, Num2, Temp5);                           { Read the system date. }
          if (Temp7[ord(FileArea19)] in [88, 120]) or (copy(Temp6, 1, 3)='DT:') and ((Num2=LeadingNumber(copy(Temp6, 4,
  2)))
    and (Num=LeadingNumber(copy(Temp6, 6, 2)))) then begin
            Temp6 := WordAt(PbFiArea2, 3);
            IemsArea2 := LeadingNumber(copy(Temp6, 1, 2))*60+LeadingNumber(copy(Temp6, 4, 2));
            DialArea19 := LeadingNumber(copy(Temp6, 7, 2))*60+LeadingNumber(copy(Temp6, 10, 2));
            if IemsArea2>DialArea19 then begin
              DialArea19 := DialArea19+1440;
            end;
            if MenuFmtGetMenuFmt7<IemsArea2 then begin
              PbFiArea := MenuFmtGetMenuFmt7+1440;
            end else begin
              PbFiArea := MenuFmtGetMenuFmt7;
            end;
            if (PbFiArea>=IemsArea2) and (PbFiArea<=DialArea19) then begin
              DialArea8 := LeadingNumber(WordAt(PbFiArea2, 4));
              PbFiArea2 := 'Costs ';
              if pointer(DialArea9)<>nil then begin
                PbFiArea2 := PbFiArea2+', start '+CallArea17+' '+StrUtilDeleteText4(DialArea9)+' ';
              end;
              if DialArea15=0 then begin
                PbFiArea2 := PbFiArea2+CallArea17+' '+StrUtilDeleteText4(DialArea8)+' / minute';
              end else begin
                PbFiArea2 := PbFiArea2+' Period '+LongStr(DialArea8)+' seconds / '+StrUtilDeleteText4(DialArea15);
              end;
              ImpoArea3 := PbFiArea2;
              if Arg11<>0 then begin
                DialerUpdateConnect(Num5);
              end;
              FidoArea18 := true;
            end;
          end;
        end;
      end;
      close(PbFiArea18);                                              { Release the file handle. }
      NodeArea8 := ioresult;
      if not FidoArea18 then begin
        TermKeysUpdateTermKeys19('Unknown cost', 0);
        ImpoArea3Value := 0;
      end;
    end else begin
      TermKeysUpdateTermKeys19('File not found '+SetuArea94+CnstArea82View[DialArea20], 0);
    end;
  end;
  if GetApCom3(longint(EngArea8)) then begin
    TermKeysUpdateTermKeys4;
  end;
end;


{ Update ModeArea6, ExtPArea29, LogiArea3 and call TermEngWriteWrite10. }
procedure UpperDialer2(Arg11: word);
var
  Value5: word;

begin
  if (DgroArea323=0) and ((ModeArea6<>DialArea21) and ((DialArea21=1200) or ((DialArea21=2400) or ((DialArea21=4800) or ((
  DialArea21=9600) or (
    DialArea21=19200)))))) then begin
    TermEngWriteWrite10(ModeArea47, 0);
    ModeArea6 := DialArea21;
    ReportTermEngAddress(1);
    TermEngWriteWrite10(ModeArea48, 0);
  end;
  ExtPArea29 := PFields3(FidoArea32View[Arg11])^.f;
  PFields4(FidoArea32View[Arg11])^.f := KeysArea23;
  PFields5(FidoArea32View[Arg11])^.f := MenuFmtGetMenuFmt7;
  LogiArea3 := PFields6(FidoArea32View[Arg11])^.f;
  LogiArea2 := 0;
  PWord(FidoArea32View[Arg11])^ := 0;
  if (SetuArea52<>0) and (PFields7(FidoArea32View[Arg11])^.f>5) then begin
    for Value5 := 1 to PbFiArea3 do begin
      { Locate the text in the string. }
      if pos(UpdateApmiApmo4(copy(PFields8(FidoArea32View[Arg11])^.f, 1, 6)), UpdateApmiApmo4(PFields8(
  FidoArea32View[Value5])^.f))<>0 then begin
        PWord(FidoArea32View[Value5])^ := 0;
      end;
    end;
  end;
  EngArea16 := 0;
  EngArea17 := 0;
  HostArea9 := 0;
  SessArea12 := SessArea18;
  FileArea20 := Arg11;
  if StarArea30<>PFields9(FidoArea32View[Arg11])^.f then begin
    StarArea30 := PFields9(FidoArea32View[Arg11])^.f;
    TermKeysUpdateTermKeys23(ord(PFields9(FidoArea32View[Arg11])^.f));
    if PFields10(FidoArea32View[Arg11])^.f=0 then begin
      ClearLoad(CnstArea40View[ord(StarArea30)].a);
    end;
  end;
  if PFields10(FidoArea32View[Arg11])^.f<>0 then begin
    ClearLoad(PFields12(FidoArea32View[Arg11])^.f);
  end;
  IemsArea13 := PFields13(FidoArea32View[Arg11])^.f;
  EmulArea25 := PFields14(FidoArea32View[Arg11])^.f;
  EngArea33 := PFields15(FidoArea32View[Arg11])^.f;
  ProtArea6 := PFields16(FidoArea32View[Arg11])^.f;
  if PFields17(FidoArea32View[Arg11])^.f<>0 then begin
    DgroArea26 := PFields18(FidoArea32View[Arg11])^.f;
  end;
  TermEngReadBlock3;
  if DialArea16>0 then begin
    inc(DialArea9, DialArea16);
    DialArea16 := 0;
  end;
  if EngArea14<>0 then begin
    SetCapture(0);
  end;
  if PFields19(FidoArea32View[Arg11])^.f<>0 then begin
    KeysArea8 := PFields20(FidoArea32View[Arg11])^.f;
    if SessArea11 then begin
      SetCapture(0);
    end;
  end else begin
    KeysArea8 := SetuArea107;
  end;
  DosStatus := 1;                                                     { Check the DOS return code. }
end;


{ Call RunTermEng7 and TermEngUpdateTermEng30. }
procedure SetDialer(Arg12: char; Arg11: byte);
var
  Value: char;

begin
  if Arg12<>#255 then begin
    if Arg12=#0 then begin
      Value := ImpoArea4;
    end else begin
      Value := Arg12;
    end;
    if ExtPArea30<>Value then begin
      RunTermEng7;
      TermEngUpdateTermEng30(Value);
      ReportTermEngAddress(1);
      if Arg11<>0 then begin
        WaitTicks(25);
        ReportDialogsCarrier3(0, ModeArea50, 1);
        WaitTicks(150);
      end;
      TermEngClearBuffer;
    end else begin
      TermEngUpdateTermEng30(Value);
      ReportTermEngAddress(1);
    end;
    DialArea21 := ModeArea6;
  end;
end;


{ Update DosStatus, SessArea8, EngArea36 and call SetDialer. }
procedure ConfirmDialerSystem(Arg11: word);
var
  Temp8: TStr79;  { argument to TermEngWriteWrite10 }
  Flag: boolean;  { ConfirmChoice result }

begin
  DosStatus := 0;                                                     { Check the DOS return code. }
  SessArea8 := 0;
  SetDialer(char(PFields21(FidoArea32View[Arg11])^.f), 1);
  EngArea36 := 0;
  TermEngGetTermEng11(FidoArea20, FidoArea21);
  Flag := true;
  if (UserArea53>0) and (EngArea54>UserArea53) then begin
    TermKeysUpdateTermKeys20('Maximum costs was exceeded, you have used '+StrUtilDeleteText4(EngArea54), 40, 1);
    if ConfirmChoice('Reset costs used today ?', 0, 0) then begin
      EngArea54 := 0;
    end;
    Flag := ConfirmChoice('Would you like spend more money anyway ?', 0, 0);
  end;
  CallArea4 := PFields22(FidoArea32View[Arg11])^.f;
  UserArea12 := PFields23(FidoArea32View[Arg11])^.f;
  if CallArea4>UserArea12 then begin
    UserArea12 := UserArea12+1440;
  end;
  PbFiArea := MenuFmtGetMenuFmt7;
  if PbFiArea<CallArea4 then begin
    PbFiArea := PbFiArea+1440;
  end;
  if (PbFiArea>UserArea12) or (PbFiArea<CallArea4) then begin
    Flag := ConfirmChoice('System is closed or person not available, call anyway', 0, 0);
    if not Flag then begin
      if DialArea24<=0 then begin
        LastKey := 27;                                                { Check the keyboard input. }
      end else begin
        PWord(FidoArea32View[Arg11])^ := 0;
        dec(DialArea24);
        if DialArea24=0 then begin
          LastKey := 27;
        end else begin
          LastKey := 32;
        end;
      end;
    end;
  end;
  if Flag then begin
    DialerReadDateFile(PFields24(FidoArea32View[Arg11])^.f, FaxCArea22);
    Temp8 := CnstArea12View[PFields26(FidoArea32View[Arg11])^.f].a+PFields24(FidoArea32View[Arg11])^.f+
  PbSeArea106View[PFields27(FidoArea32View[Arg11])^.f].a;
    WaitTicks(12);
    TermEngClearBuffer;
    WaitTicks(12);
    TermEngWriteWrite10(Temp8, 0);
    RunTermEng3('Dialing '+Temp8);
  end;
  StartClock(1);                                                      { Mark the start of the interval. }
end;


{ Update FidoArea18, UserArea76, UserArea12 and call StartClock. }
procedure TimeDialer(Arg11: longint);
var
  ArgView: word absolute Arg11;

begin
  FidoArea18 := false;
  while not FidoArea18 do begin
    StartClock(6);                                                    { Mark the start of the interval. }
    UserArea76 := SetuArea17;
    while TermEngGetTermEng9(HostArea12) and (ElapsedSecs(6)<4) do begin
      {$I+}write(StdOutput, HostArea12); {$I-}
    end;
    UserArea12 := pos(DialArea41, UpdateApmiApmo4(HostLine));
    if UserArea12<>0 then begin
      PbFiArea := UserArea12;
      while (PbFiArea<256) and (HostLineView[PbFiArea]<>13) do begin
        inc(PbFiArea);
      end;
      if (PbFiArea<256) and (HostLineView[PbFiArea]=13) then begin
        { Extract the required part of the string. }
        DialArea6 := copy(HostLine, UserArea12, PbFiArea-UserArea12);
        PbFiArea := 52;
        while (PbFiArea>=1) and not FidoArea18 do begin
          if pos(LongStr(ModeArea11View[PbFiArea]), DialArea6)<>0 then begin
            DialArea21 := ModeArea11View[PbFiArea];
            if (Arg11<>(-1)) and ((SetuArea58<>0) and (FidoArea16<>0)) then begin
              PFields28(FidoArea32View[ArgView])^.f := DialArea21;
            end;
            FidoArea18 := true;
          end;
          dec(PbFiArea);
        end;
        FidoArea18 := true;
        if pointer(DialArea21)=nil then begin
          DialArea21 := ModeArea6;
          FidoArea18 := true;
        end;
      end;
    end;
    if ElapsedSecs(7)>=3 then begin
      FidoArea18 := true;
    end;
  end;
end;


{ Dispatch on LastKey and call TermKeysUpdateTermKeys22, PhoneUIClearSave. }
procedure DialerUpdateDialer5(Arg11: word);
var
  Value5: integer;
  Num6: word;
  Num7: word;
  Num8: word;
  Num9: word;
  Value6: byte;
  Flag2: boolean;  { boolean for DialerUpdateDialer5 }
  Num10: word;
  Value7: byte;
  Temp9: TByteArray1;  { temp9 }
  Total: longint;  { total }
  Value8: byte absolute Num6;
  Value9: byte absolute Num7;

  { Dispatch on LastKey and call WriteAt, move. }
  procedure ShowDialerCarrier;
  var
    Num11: word;
    Total2: longint;  { argument to move }

  begin
    UserArea76 := SetuArea17;
    if DialArea24<=0 then begin
      Num11 := 1;
    end else begin
      Num11 := DialArea24;
    end;
    WriteAt(57, 1, NumberField(Num11, 3));
    WriteAt(47, 2, LongStr(Num8));
    WriteAt(17, 2, MenuFmtGetMenuFmt6+' '+MenuFmtReadTime3);
    with PView(@PFields7(FidoArea32View[Value5])^.f)^ do begin
      WriteAt(17, 4, PadRight(FieldText, 30));
      WriteAt(17, 5, PadRight(CnstArea32View[FieldValue].a, 50));
      WriteAt(17, 6, PadRight(TermKeysGetTermKeys29(FieldText2), 25));
      WriteAt(17, 7, PadRight(FieldText3, 40));
      WriteAt(17, 8, PadRight(FieldText4, 40));
      if PFields30(FidoArea32View[Value5])^.f<>0 then begin
        PbFiArea2 := TermKeysGetTermKeys28(FieldText5);
      end else begin
        PbFiArea2 := 'Default user password ('+TermKeysGetTermKeys28(CnstArea72View[FieldValue].a)+')';
      end;
      WriteAt(17, 9, PadRight(PbFiArea2, 50));
      WriteAt(34, 10, NumberField(FieldWord, 5));
      Total2 := 0;
      move(FieldValue2, Total2, 3);                                   { Copy the data to the destination. }
      WriteAt(62, 10, NumberField(Total2, 6));
      WriteAt(70, 10, NumberField(FieldCount, 6));
      WriteAt(31, 11, NumberField(FieldCount2, 8));
      WriteAt(60, 11, NumberField(FieldCount3, 8));
      WriteAt(30, 12, PadTermEng(FieldCount4));
      WriteAt(60, 12, StrUtilDeleteText4(FieldCount5));
    end;
    WindowsUpdateWindows43(char(2), char(18), char(78), char(ord(ScreenRows)-4), SetuArea17, 32);
    UpdateOpCrt5(1, 1);
    if WinPArea8<>0 then begin
      MouseDrvUpdateMouseDrv16;
      SetMouseWindow(CentreCol-38, 18, CentreCol+39, 18);
    end;
  end;


begin
  TermKeysUpdateTermKeys22;
  if SetuArea61<>0 then begin
    PhoneUIClearSave(1);
  end;
  SetTermEng(0);
  UpdateDeviDial(1);
  FidoArea18 := true;
  if GetApCom3(longint(EngArea8)) or DialArea22 then begin
    FidoArea18 := ConfirmChoice('Carrier Detect is high, hangup ?', 0, 0);
    if FidoArea18 then begin
      ReportDialogsCarrier2(0);
      FlushInBuffer(longint(EngArea8));
      WaitTicks(25);
    end else begin
      TermKeysUpdateTermKeys19('Can''t call while carrier detected, aborting', 1);
    end;
  end;
  if FidoArea18 then begin
    SetHelpTopic('PHONEBOO.HLP', '^hD^n');                            { Select help for this screen. }
    DialArea22 := false;
    DialArea23 := GetApCom3(longint(EngArea8));
    Flag2 := EngArea33;
    EngArea33 := false;
    OpenWindow(1, 1, ScreenCols, char(1), char(7), char(7), 0, 0, char(0), '');
    OpenWindow(CentreCol-39, 2, char(CentreCol+40), char(ord(ScreenRows)-1), UserArea26, UserArea28, 3, 0, UserArea27,
  ' AutoDialer ');
    RunWindows4;
    UserArea76 := UserArea26;
    WriteAt(0, 3, 'У'+RepeatChar(196, 78)+'Д');
    WriteAt(0, 15, 'У'+RepeatChar(196, 78)+'Д');
    WriteAt(0, 17, 'У'+RepeatChar(196, 78)+'Д');
    WriteAt(15, 0, ModeArea2);
    for Num6 := 1 to 14 do begin
      WriteAt(15, Value8, 'Г');
    end;
    WriteAt(15, 3, 'Х');
    WriteAt(15, 15, 'С');
    WriteAt(70, ord(ScreenRows)-3, HostArea4+' Modem '+HostArea3);
    ColourRect(71, ord(ScreenRows)-3, 77, ord(ScreenRows)-3, ord(UserArea27));
    WriteAt(1, ord(ScreenRows)-3, HostArea4+' Alt-J DOS '+HostArea3);
    ColourRect(2, ord(ScreenRows)-3, 12, ord(ScreenRows)-3, ord(UserArea27));
    UserArea76 := UserArea28;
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
    WriteAt(17, 10, 'Connects                  Minimum/Last Baud');
    WriteAt(17, 11, 'Download kb               Upload kb');
    WriteAt(17, 12, 'Time used                 Costs      '+CallArea17);
    WriteAt(2, 13, 'Last attempt');
    WriteAt(2, 14, 'Next system');
    WriteAt(2, 16, 'Add 15 sec.  Untag  Edit  Retry  Space=cycle');
    PutCellAttr(2, 16, ModeArea37);
    PutCellAttr(15, 16, ModeArea37);
    PutCellAttr(22, 16, ModeArea37);
    PutCellAttr(28, 16, ModeArea37);
    ColourRect(35, 16, 39, 16, ord(ModeArea37));
    if DialArea40<>0 then begin
      WriteAt(48, 16, 'ESC=abort  Return=hangup/abort');
      ColourRect(48, 16, 50, 16, ord(ModeArea37));
      ColourRect(59, 16, 64, 16, ord(ModeArea37));
    end else begin
      WriteAt(48, 16, 'Return=abort  ESC=hangup/abort');
      ColourRect(48, 16, 53, 16, ord(ModeArea37));
      ColourRect(62, 16, 64, 16, ord(ModeArea37));
    end;
    UserArea76 := SetuArea17;
    WriteAt(17, 1, MenuFmtGetMenuFmt6+' '+MenuFmtReadTime3);
    Num8 := 0;
    StartClock(5);                                                    { Mark the start of the interval. }
    if Arg11=0 then begin
      Num9 := 0;
      DialArea24 := -1;
    end else begin
      DialArea24 := 0;
      for Num6 := 1 to PbFiArea3 do begin
        if (PWord(FidoArea32View[Num6])^<>0) and (PFields32(FidoArea32View[Num6])^.f<>0) then begin
          inc(DialArea24);
        end;
      end;
      if DialArea24=0 then begin
        Num9 := UserArea19;
        DialArea24 := -1;
      end else begin
        Num9 := 1;
        while (PWord(FidoArea32View[Num9])^=0) or (PFields32(FidoArea32View[Num9])^.f=0) do begin
          inc(Num9);
        end;
      end;
    end;
    UpdateOpCrt9(CentreCol-37, 20, CentreCol+38, ord(ScreenRows)-1-1);
    TermEngClearBuffer;
    TermEngWriteWrite10(DialArea42, 0);
    TermEngClearBuffer;
    repeat
      LastKey := 0;                                                   { Check the keyboard input. }
      Num10 := DialArea43;
      Value7 := 0;
      Value5 := Num9;
      StartClock(8);
      inc(Num8);
      ShowDialerCarrier;
      if SetuArea56<>0 then begin
        WriteAt(2, 18, 'Private dialing enabled');
      end;
      ConfirmDialerSystem(Value5);
      if DialArea24>0 then begin
        inc(Num9);
        while ((PWord(FidoArea32View[Num9])^=0) or (PFields32(FidoArea32View[Num9])^.f=0)) and (Num9<=PbFiArea3) do begin
          inc(Num9);
        end;
        if Num9>PbFiArea3 then begin
          Num9 := 1;
          while (PWord(FidoArea32View[Num9])^=0) or (PFields32(FidoArea32View[Num9])^.f=0) do begin
            inc(Num9);
          end;
          if DialArea44>0 then begin
            Value7 := 1;
          end;
        end;
        if Num9<=PbFiArea3 then begin
          WriteAt(17, 14, PadRight(PFields8(FidoArea32View[Num9])^.f, 30));
        end;
      end else begin
        Value7 := 1;
      end;
      WriteColourAt(53, 2, UserArea28, 'Aborting in ');               { Display the text with its screen attribute. }
      Value6 := 0;
      while (Num10>ElapsedSecs(8)) and (not DialArea23 and ((Value6=0) and (LastKey=0))) do begin
        if GetMouseDrv3 or GetScreSave then begin
          if GetScreSave then begin
            LastKey := ScreSaveGetScreSave;
          end else if GetMouseDrv then begin
            LastKey := GetMouseDrv2;
            if LastKey=60928 then begin
              if DialArea40<>0 then begin
                LastKey := 27;                                        { Check the keyboard input. }
              end else begin
                LastKey := 13;
              end;
            end else if LastKey=61184 then begin
              if FileArea27<=#14 then begin
                LastKey := 65;
              end else if FileArea27<=#21 then begin
                LastKey := 85;
              end else if FileArea27<=#27 then begin
                LastKey := 69;                                        { Check the keyboard input. }
              end else if FileArea27<='"' then begin
                LastKey := 82;
              end else if FileArea27<='/' then begin
                LastKey := 32;
              end else if FileArea27<='=' then begin
                if DialArea40<>0 then begin
                  LastKey := 27;
                end else begin
                  LastKey := 13;
                end;
              end else if DialArea40<>0 then begin
                LastKey := 13;                                        { Check the keyboard input. }
              end else begin
                LastKey := 27;
              end;
            end;
          end;
          if WinPArea8<>0 then begin
            MouseDrvUpdateMouseDrv17;
            RunMouseDrv4;
          end;
          case LastKey of                                             { Check the keyboard input. }
            315: begin
              SetupIntlUpdateSetupIntl15;
            end;
            292: begin
              TermKeysUpdateDirectory(SetuArea92, SwapMode);
            end;
            65, 97: begin
              if Num10<300 then begin
                inc(Num10, 15);
              end;
              LastKey := 0;                                           { Check the keyboard input. }
            end;
            69, 101: begin
              UserProfUpdateUserProf3(Value5, 0);
              ShowDialerCarrier;
            end;
            85, 117: begin
              if DialArea24>1 then begin
                PWord(FidoArea32View[Value5])^ := 0;
                LastKey := 32;
                dec(DialArea24);
                if DialArea24=0 then begin
                  Num9 := UserArea19;
                end;
              end else if DialArea24=1 then begin
                PWord(FidoArea32View[Value5])^ := 0;
                LastKey := 27;                                        { Check the keyboard input. }
              end else begin
                LastKey := 0;
              end;
            end;
            82, 114: begin
              Num9 := Value5;
              LastKey := 32;
            end;
            32, 13, 27: begin
            end;
          else
            LastKey := 0;                                             { Check the keyboard input. }
          end;
          if WinPArea8<>0 then begin
            MouseDrvUpdateMouseDrv16;
            SetMouseWindow(CentreCol-38, 18, CentreCol+39, 18);
          end;
        end;
        WriteColourAt(66, 2, ModeArea37, NumberField(Num10-ElapsedSecs(8), 3));
        if not DialArea23 and (CompArea5(EngArea8)<>0) then begin
          UserArea76 := SetuArea17;
          Num6 := ord(UpdateOpCrt6);
          Num7 := UpdateOpCrt7;
          UpdateOpCrt9(CentreCol-37, 20, CentreCol+38, ord(ScreenRows)-1-1);
          UpdateOpCrt5(Value8, Value9);
          StartClock(7);                                              { Mark the start of the interval. }
          while (CompArea5(EngArea8)<>0) and ((ElapsedSecs(7)<2) and not GetScreSave) do begin
            while TermEngGetTermEng9(HostArea12) do begin
              if SetuArea56=0 then begin
                {$I+}write(StdOutput, HostArea12); {$I-}
              end;
            end;
            WaitTicks(1);
          end;
          if (pos(DialArea41, UpdateApmiApmo4(HostLine))<>0) and GetApCom3(longint(EngArea8)) then begin
            DialArea23 := true;
            WaitTicks(25);
          end;
          if not DialArea23 then begin
            for Num6 := 1 to 6 do begin
              { Locate the text in the string. }
              if (CnstArea66View[Num6].a<>0) and (pos(CnstArea66View2[Num6], UpdateApmiApmo4(HostLine))<>0) then begin
                Value6 := Value8;
                if (DialArea39<>0) and (DialArea24=(-1)) then begin
                  TermKeysUpdateTermKeys19(CnstArea66View2[Value6], 1);
                  LastKey := 4095;
                end;
              end;
            end;
            if pos(TermKeysGetTermKeys19(ModeArea44), UpdateApmiApmo4(HostLine))<>0 then begin
              LastKey := 13;
            end;
          end;
        end;
        TermEngGetTermEng11(FidoArea20, FidoArea21);
        TaskEnvUpdateTaskEnv5;
        TaskEnvUpdateTaskEnv5;
        TaskEnvUpdateTaskEnv5;
        TaskEnvUpdateTaskEnv5;
        TaskEnvUpdateTaskEnv5;
      end;
      if DialArea23 then begin
        if not DialArea13 then begin
          StartClock(1);                                              { Mark the start of the interval. }
        end;
        UserArea76 := ModeArea37;
        WriteAt(17, 13, PadRight('Got carrier, determining connect speed', 61));
        StartClock(7);
        TimeDialer(Value5);
        Total := 0;
        move(PFields34(FidoArea32View[Value5])^.f, Total, 3);
        if (Total>0) and (DialArea21<Total) then begin
          TermKeysUpdateTermKeys18('Connect baud only '+LongStr(DialArea21)+', minimum is '+LongStr(Total)+
    '. Press ESC to hangup now!');
          StartClock(6);                                              { Mark the start of the interval. }
          while not GetScreSave and (ElapsedSecs(6)<10) do begin
            WriteAt(3, 3, NumberField(10-ElapsedSecs(6), 2));
          end;
          CloseWindow;
          if GetScreSave then begin
            LastKey := ScreSaveGetScreSave;
            if LastKey=27 then begin
              ReportDialogsCarrier2(1);
              Num9 := Value5;
              LastKey := 32;                                          { Check the keyboard input. }
              DialArea23 := false;
              Value7 := 0;
            end;
          end;
        end;
        if DialArea23 then begin
          if SetuArea54<>0 then begin
            OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(16), UserArea26, UserArea28, 0, 0, UserArea27, '');
            UserArea76 := UserArea28;
            WriteAt(4, 3, '                       м                      мммм                       ');
            WriteAt(4, 4, '  мллллллм   мллллллм лллм   ллл ллм    лллоллллллл  мллллллмплллллллллм ');
            WriteAt(4, 5, ' лллп  пллл лллп  плллоллллм лллнллллм  лллоллп     лллп  пллнппплллпппп ');
            WriteAt(4, 6, ' ллл       оллн   оллнлллпллмоллнллллллмоллоллмммл оллн          лллн    ');
            WriteAt(4, 7, ' оллн    ммоллн   оллнллн плллллнллл плллллолллпп  оллн    мм   оллл     ');
            WriteAt(4, 8, '  лллмммлллнлллмммллл ллн   плллнллн   плллолллм мл лллмммллл   оллл     ');
            WriteAt(4, 9, '   плллллп  пллллллп  ллл    олл лл     олл ллллллл  плллллп     ллн     ');
            if SetuArea42<>0 then begin
              TermKeysUpdateTransfer(1);
            end;
            ScanMenuFmt(100);
            CloseWindow;
          end else if SetuArea42<>0 then begin
            TermKeysUpdateTransfer(1);
          end;
          LastKey := 4094;                                            { Check the keyboard input. }
        end;
      end;
      if not DialArea23 and (LastKey=0) then begin
        UserArea76 := ModeArea37;
        if Value6=0 then begin
          WriteAt(17, 13, PadRight('Time elapsed without connection', 61));
        end else begin
          WriteAt(17, 13, PadRight(CnstArea66View2[Value6], 61));
        end;
        TermEngWriteWrite10(DialArea42, 0);
      end;
      if LastKey=32 then begin                                        { Check the keyboard input. }
        TermEngWriteWrite10(DialArea42, 0);
        WriteColourAt(17, 13, ModeArea37, PadRight('Skipped', 61));
      end;
      if (DialArea40<>0) and (LastKey=13) or (DialArea40=0) and (LastKey=27) then begin
        WriteColourAt(17, 13, ModeArea37, PadRight('Hanging up', 61));
        TermEngWriteWrite10(DialArea42, 0);
        WaitTicks(25);
        ReportDialogsCarrier2(0);
        if DialArea39<>0 then begin
          LastKey := 4095;                                            { Check the keyboard input. }
        end else begin
          LastKey := 4093;
        end;
      end;
      if (Value7=0) and (not DialArea23 and ((LastKey=0) or (LastKey=32))) then begin
        WriteColourAt(53, 2, UserArea28, 'Delaying for');
        StartClock(8);
        if WinPArea8<>0 then begin
          MouseDrvUpdateMouseDrv16;
          SetMouseWindow(CentreCol-4, 18, CentreCol+6, 18);
        end;
        while (FidoArea34>ElapsedSecs(8)) and (not GetMouseDrv3 and not GetScreSave) do begin
          UserArea76 := ModeArea37;
          WriteAt(65, 2, NumberField(FidoArea34-ElapsedSecs(8), 4));
          TaskEnvUpdateTaskEnv5;
        end;
        if GetScreSave then begin
          LastKey := ScreSaveGetScreSave;                             { Check the keyboard input. }
          if LastKey=292 then begin
            TermKeysUpdateDirectory(SetuArea92, SwapMode);
          end else if (LastKey=27) or (LastKey=13) then begin
            LastKey := 4093;
          end;
        end else if GetMouseDrv then begin
          LastKey := GetMouseDrv2;
          if LastKey=60928 then begin
            if DialArea40<>0 then begin
              LastKey := 27;                                          { Check the keyboard input. }
            end else begin
              LastKey := 13;
            end;
          end else if LastKey=61184 then begin
            LastKey := 32;
          end;
        end;
      end;
      if (Value7<>0) and ((LastKey<4093) and ((LastKey<>27) and (LastKey<>13))) then begin
        WriteColourAt(53, 2, UserArea28, 'Pausing for ');             { Display the text with its screen attribute. }
        StartClock(8);
        if WinPArea8<>0 then begin
          MouseDrvUpdateMouseDrv16;
          SetMouseWindow(CentreCol-4, 18, CentreCol+6, 18);
        end;
        while (DialArea44>ElapsedSecs(8)) and (not GetMouseDrv3 and not GetScreSave) do begin
          WriteColourAt(66, 2, ModeArea37, NumberField(DialArea44-ElapsedSecs(8), 3));
          TermEngGetTermEng11(FidoArea20, FidoArea21);
          TaskEnvUpdateTaskEnv5;
        end;
        if GetScreSave then begin
          LastKey := ScreSaveGetScreSave;                             { Check the keyboard input. }
        end else if GetMouseDrv then begin
          LastKey := GetMouseDrv2;
          if LastKey=60928 then begin
            if DialArea40<>0 then begin
              LastKey := 27;
            end else begin
              LastKey := 13;
            end;
          end else if LastKey=61184 then begin
            LastKey := 32;                                            { Check the keyboard input. }
          end;
        end;
        if LastKey=27 then begin
          LastKey := 4094;
        end;
      end;
    until DialArea23 or ((LastKey=27) or ((LastKey=13) or ((LastKey=301) or ((LastKey>=4093) or (LastKey=4094)))));
    if DialArea23 or ((LastKey=27) or (LastKey=13)) then begin
      UpperDialer2(Value5);
    end else begin
      EngArea33 := Flag2;
    end;
    CloseWindow;
    CloseWindow;
  end;
  if WinPArea8<>0 then begin
    MouseDrvUpdateMouseDrv17;
    RunMouseDrv4;
  end;
  UpdateDeviDial(0);
  SetTermEng(1);
  TermKeysUpdateTermKeys22;
end;


{ Dispatch on LastKey and call OpenWindow, RunWindows4. }
procedure ShowDialerCall(Arg11: word);
var
  Value: byte;
  Value5: TByteArray1;
  Num6: word;
  Num7: word;
  Letter: char;  { letter }

begin
  if EngArea33 then begin
    Value := 1;
    EngArea33 := false;
  end else begin
    Value := 0;
  end;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-30, 4, char(CentreCol+30), char(19), UserArea26, UserArea28, 3, 2, UserArea27, ' Voice call ');
  RunWindows4;
  if Arg11=0 then begin
    Num6 := 0;
  end else begin
    Num6 := UserArea19;
  end;
  WriteColourAt(0, 9, UserArea26, 'У'+RepeatChar(196, 59)+'Д');
  WriteAt(12, 0, ModeArea2);
  ProcessWindows(12, 1, 12, 8, 179);
  WriteAt(12, 9, 'С');
  WriteColourAt(2, 1, UserArea28, 'Human');                           { Display the text with its screen attribute. }
  WriteAt(2, 2, 'Number');
  WriteAt(2, 3, 'Time');
  WriteAt(2, 4, 'Time used');
  WriteAt(2, 5, CallArea17);
  WriteAt(2, 6, UserArea54);
  WriteAt(2, 7, 'Comments');
  LogiArea2 := 0;
  WriteAt(7, 11, 'Pick up phone then press space. Esc to abort');
  ColourRect(39, 11, 41, 11, ord(ModeArea37));
  { Display the text with its screen attribute. }
  WriteColourAt(14, 1, SetuArea17, PFields8(FidoArea32View[Num6])^.f);
  WriteAt(14, 2, PFields24(FidoArea32View[Num6])^.f);
  WriteAt(14, 7, PFields35(FidoArea32View[Num6])^.f);
  WriteAt(14, 8, PFields36(FidoArea32View[Num6])^.f);
  Num7 := DialArea43;
  repeat
    WriteColourAt(7, 13, UserArea28, '(A)dd time, Timeout in     seconds');
    PutCellAttr(8, 13, ModeArea37);
    if StarArea12<>1 then begin
      ConfirmDialerSystem(Num6);
    end;
    FlushInBuffer(longint(EngArea8));
    TermEngClearBuffer;
    StartClock(8);                                                    { Mark the start of the interval. }
    Num7 := DialArea43;
    LastKey := 0;
    Letter := chr(0);
    while (Num7>ElapsedSecs(8)) and ((Letter=#0) and (LastKey=0)) do begin
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;
        case LastKey of
          292: begin
            TermKeysUpdateDirectory(SetuArea92, SwapMode);
          end;
          65, 97: begin
            if Num7<300 then begin
              inc(Num7, 15);
            end;
            LastKey := 0;                                             { Check the keyboard input. }
          end;
        end;
      end;
      WriteColourAt(30, 13, ModeArea37, NumberField(Num7-ElapsedSecs(8), 3));
      StartClock(7);
      while (CompArea5(EngArea8)<>0) and ((ElapsedSecs(7)<2) and not GetScreSave) do begin
        while TermEngGetTermEng9(HostArea12) and (ElapsedSecs(7)<3) do begin
          TaskEnvUpdateTaskEnv5;
        end;
        WaitTicks(1);
      end;
      { Locate the text in the string. }
      if pos(DialArea41, UpdateApmiApmo4(HostLine))<>0 then begin
        TermKeysUpdateTermKeys19(DialArea41, 1);
        Letter := chr(255);
      end else begin
        for CallArea4 := 1 to 6 do begin
          if (CnstArea66View[CallArea4].a<>0) and (pos(CnstArea66View2[CallArea4], UpdateApmiApmo4(HostLine))<>0) then
  begin
            Letter := CallArea4Ch;
            TermKeysUpdateTermKeys19(CnstArea66View2[CallArea4], 1);
          end;
        end;
      end;
      TermEngGetTermEng11(FidoArea20, FidoArea21);
    end;
    if Letter<>#255 then begin
      TermEngWriteWrite10(DialArea42, 0);
    end;
    if (LastKey<>32) and (LastKey<>27) then begin                     { Check the keyboard input. }
      WriteColourAt(7, 13, UserArea28, PadRight('Delaying in     seconds', 40));
      StartClock(8);
      while (DialArea44>ElapsedSecs(8)) and not GetScreSave do begin
        WriteColourAt(19, 13, ModeArea37, NumberField(DialArea44-ElapsedSecs(8), 3));
      end;
      LastKey := 0;
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;
      end;
      if LastKey<>27 then begin                                       { Check the keyboard input. }
        LastKey := 0;
      end;
    end;
    TaskEnvUpdateTaskEnv5;
  until (LastKey=27) or (LastKey=32);
  WriteColourAt(7, 13, UserArea28, RepeatChar(32, 40));
  if LastKey<>27 then begin
    RunTermEng3('Voice call  : '+PFields8(FidoArea32View[Num6])^.f+', '+PFields24(FidoArea32View[Num6])^.f);
    WriteAt(7, 11, PadRight('Esc         Stop voice call', 48));
    WriteAt(7, 13, 'Return      Continue in Terminate');
    ColourRect(7, 11, 14, 13, ord(ModeArea37));
    if not DialArea13 then begin
      StartClock(1);                                                  { Mark the start of the interval. }
    end;
    DialerReadDateFile(PFields24(FidoArea32View[Num6])^.f, FaxCArea22);
    if DialArea16>0 then begin
      inc(DialArea9, DialArea16);
      DialArea16 := 0;
    end;
    LogiArea3 := 0;
    DialArea16 := 0;
    DialArea10 := 0;
    EngArea20 := 1;
    DgroArea291 := 0;
    EngArea16 := 0;
    EngArea17 := 0;
    DialArea22 := true;
    UserArea12 := 0;
    while (UserArea12<>27) and ((UserArea12<>13) and DialArea22) do begin
      if DgroArea291View<>MenuFmtReadTime3 then begin
        DialArea23 := true;
        TermEngGetTermEng11(FidoArea20, FidoArea21);
        DialArea23 := false;
        UserArea76 := SetuArea17;
        WriteAt(14, 3, MenuFmtReadTime3);
        WriteAt(14, 4, GetMenuFmt(1));
        KeysArea24 := TermEngGetTermEng10(pointer(ElapsedSecs(1)));
        if (DialArea46>0) and (KeysArea24>=DialArea46) then begin
          UserArea76 := char(ord(SetuArea17) or 128);
        end else begin
          UserArea76 := SetuArea17;
        end;
        WriteAt(14, 5, StrUtilDeleteText4(KeysArea24));
        if pointer(UserArea55)<>nil then begin
          WriteAt(14, 6, StrUtilDeleteText4(KeysArea24*UserArea55 div 1000));
        end;
        DgroArea291View := MenuFmtReadTime3;
      end;
      TaskEnvUpdateTaskEnv5;
      if GetScreSave then begin
        UserArea12 := ScreSaveGetScreSave;
        if StarArea12=1 then begin
          ShowDialogsConfiguration;
          UserArea12 := 27;
        end;
        case UserArea12 of
          27: begin
            ReportDialogsCarrier2(1);
            FileArea20 := Num6;
            TermKeysUpdateTime(1, nil);
            inc(PFields37(FidoArea32View[Num6])^.f);
            if DialArea39<>0 then begin
              LastKey := 4095;                                        { Check the keyboard input. }
            end;
          end;
          13: begin
            TermKeysUpdateTermKeys20('Press Alt-H to stop voice call and update costs', 61, 1);
          end;
        end;
      end;
    end;
    if UserArea12<>13 then begin
      DialArea22 := false;
    end;
  end;
  CloseWindow;
  if Value<>0 then begin
    EngArea33 := true;
  end;
  LogiArea2 := 0;
end;


{ Associate a path with PbFiArea18. }
procedure DialerFindFileNumber(Arg11: byte);
var
  Value: byte;
  Value5: byte;

begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-35, 5, char(CentreCol+35), char(11), UserArea26, UserArea28, 3, 2, UserArea27, ' Manual dialing ');
  UserArea76 := UserArea26;
  for CallArea4 := 1 to 5 do begin
    WriteAt(21, ord(CallArea4Ch), 'Г');
  end;
  WriteAt(21, 0, ModeArea2);
  WriteAt(21, 6, ModeArea3);
  WriteColourAt(2, 1, UserArea28, 'Dial modem number');
  WriteAt(2, 2, 'Dial voice number');
  WriteAt(2, 3, 'Search nodelist');
  WriteAt(2, 4, 'Nodelists');
  WriteAt(2, 5, 'Edit manual record');
  WriteColourAt(23, 1, SetuArea17, PFields38(FidoArea32)^.f);         { Display the text with its screen attribute. }
  WriteAt(23, 2, PFields38(FidoArea32)^.f);
  PFields7(FidoArea32)^.f := 0;
  ProtArea2 := 1;
  NodeArea18 := 0;
  NodeArea20 := 0;
  repeat
    SetHelpTopic('PHONEBOO.HLP', '^hM^n');
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(1, 5, ProtArea2, ord(ModeArea38), 1, 20, 0);
    if LastKey=13 then begin                                          { Check the keyboard input. }
      case ProtArea2 of
        1..2: begin
          UserArea12 := GetTermEng3(23, ProtArea2, 25, PFields38(FidoArea32)^.f);
          LastKey := 0;
          if (UserArea12<>27) and (PFields32(FidoArea32)^.f<>0) then begin
            if Arg11=0 then begin
              TermKeysUpdateTermKeys19('You cannot call from here', 1);
            end else if ProtArea2=1 then begin
              LastKey := 57344;
            end else begin
              LastKey := 57345;                                       { Check the keyboard input. }
            end;
          end;
        end;
        3: begin
          SetuArea8 := 1;
          UserArea12 := GetTermEng3(31, 3, 38, NodeArea18View);
          SetuArea8 := 0;
          NodeArea18View := UpdateApmiApmo4(NodeArea18View);
          if (UserArea12<>27) and (NodeArea18<>0) then begin
            HostArea10 := TermKeysGetTermKeys25(NodeArea18View, CnstArea19View[FidoArea37].a);
            { Display the text with its screen attribute. }
            WriteColourAt(31, 3, SetuArea17, PadRight(NodeArea18View, 38));
            FileArea19 := FaxArea12;
            FaxArea12 := chr(192);
            Value5 := 1;
            WriteAt(23, 3, LongStr(word(Value5)));
            repeat
              FidoArea18 := false;
              if (length(TermKeysGetTermKeys24(Value5))<>0) and CnstArea25View[Value5].a then begin
                assign(PbFiArea18, TermKeysGetTermKeys24(Value5));
                {$I+}settextbuf(PbFiArea18, FidoArea43, 4096); {$I-}
                reset(PbFiArea18);                                    { Open an existing file. }
                NodeArea8 := ioresult;
                if NodeArea8=0 then begin
                  WriteAt(23, 3, LongStr(word(Value5)));
                  ImpoArea3Value := 0;
                  CallArea5 := 0;
                  LastKey := 0;
                  FidoArea18 := false;
                  {$I+}while not eof(PbFiArea18) and ((LastKey<>27) and not FidoArea18) do begin{$I-}
                    if CallArea5 mod 100=0 then begin
                      WriteAt(25, 3, NumberField(CallArea5, 5));
                      if GetScreSave then begin
                        LastKey := ScreSaveGetScreSave;               { Check the keyboard input. }
                      end;
                    end;
                    ReadTermKeys(0);
                    if PbFiArea2Ch<>#0 then begin
                      if HostArea10<>0 then begin
                        if TermKeysGetTermKeys10 and (PbFiArea2Ch<>#0) then begin
                          FidoArea18 := true;
                        end;
                      end else if pos(NodeArea18View, UpdateApmiApmo4(PbFiArea2))<>0 then begin
                        FidoArea18 := true;
                      end;
                    end;
                    if FidoArea18 then begin
                      FidoArea46 := LeadingNumber(KeysArea15);
                      FidoArea47 := LeadingNumber(KeysArea16);
                      FidoArea48 := LeadingNumber(KeysArea17);
                      FidoArea49 := LeadingNumber(KeysArea18);
                      HostArea27 := 89;
                      ModeArea22 := 78;
                      { Extract the required part of the string. }
                      CallArea4 := ord(ShowDialogs2(copy(TermKeysGetTermKeys9(FidoArea46View2)+', '+copy(ReplaceChars(
  StrUtilGetStrUtil52(PbFiArea2, 5), [95],
    32), 1, 35)+', '+copy(ReplaceChars(StrUtilGetStrUtil52(PbFiArea2, 3), [95], 32), 1, 30), 1, ord(ScreenCols)-10),
  'Yes', 'No', 'Exit', 3, 1));
                      case CallArea4 of
                        1: begin
                          LastKey := 13;
                        end;
                        2: begin
                          FidoArea18 := false;
                        end;
                        3: begin
                          LastKey := 27;                              { Check the keyboard input. }
                          FidoArea18 := false;
                        end;
                      end;
                    end;
                  end;
                  close(PbFiArea18);
                  NodeArea8 := ioresult;
                  WriteAt(25, 3, NumberField(CallArea5, 5));
                  UserArea76 := SetuArea17;
                  if FidoArea18 then begin
                    { Extract the required part of the string. }
                    NodeArea18View := copy(ReplaceChars(StrUtilGetStrUtil52(PbFiArea2, 3), [95], 32), 1, 30);
                    NodeArea20View := copy(ReplaceChars(StrUtilGetStrUtil52(PbFiArea2, 6), [95], 32), 1, 25);
                    PFields41(FidoArea32)^.f := NodeArea14;
                    if TermKeysGetTermKeys7(NodeArea20View, Value) then begin
                      delete(NodeArea20View, 1, CnstArea87View[Value].a);
                      NodeArea20View := HostArea52View[Value]+NodeArea20View;
                    end else begin
                      NodeArea20View := PbSeArea106+NodeArea20View;
                    end;
                    for CallArea4 := 1 to 2 do begin
                      WriteAt(23, ord(CallArea4Ch), PadRight(copy(NodeArea20View, 1, 30), 30));
                    end;
                    { Extract the required part of the string. }
                    NodeArea18View := copy(ReplaceChars(StrUtilGetStrUtil52(PbFiArea2, 3)+', '+StrUtilGetStrUtil52(
  PbFiArea2, 5), [95], 32), 1, 39);
                    WriteAt(31, 3, PadRight(copy(NodeArea18View, 1, 38), 38));
                    PFields43(FidoArea32)^.f := NodeArea18View;
                    PFields38(FidoArea32)^.f := NodeArea20View;
                  end else begin
                    WriteAt(31, 3, PadRight('No luck', 38));
                  end;
                end else begin
                  TermKeysUpdateTermKeys19(FormatDialogsError(NodeArea8), 1);
                end;
              end;
              inc(Value5);
            until FidoArea18 or ((Value5>8) or (LastKey=27));         { Check the keyboard input. }
            LastKey := 0;
            FaxArea12 := FileArea19;
          end;
          LastKey := 0;
        end;
        4: begin
          ModemEdUpdateSetup2;
        end;
        5: begin
          PFields44(FidoArea32)^.f := CallArea13;
          UserProfUpdateUserProf3(0, 0);
          CallArea13 := PFields44(FidoArea32)^.f;
          LastKey := 0;                                               { Check the keyboard input. }
        end;
      end;
    end;
  until (LastKey=27) or (LastKey>=57344);
  CloseWindow;
  if LastKey=57344 then begin
    DialerUpdateDialer5(0);
  end else if LastKey=57345 then begin
    ShowDialerCall(0);
  end;
end;

end.
