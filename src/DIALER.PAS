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
procedure TimeDialer(Arg11: word);
procedure DialerUpdateDialer5(Arg11: word);
procedure ShowDialerCall(Arg11: word);
procedure DialerFindFileNumber(Arg11: byte);
implementation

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


procedure DialerUpdateDialer4;

begin
  KeysArea26 := 0;
  DialArea8 := 0;
  EngArea20 := 0;
  DgroArea178 := 0;
  DialArea9 := HostArea38;
  DialArea16 := PbSeArea376;
  DialArea11 := HostArea39;
  DialArea14 := DialArea49;
  DialArea10 := HostArea40;
  DialArea12 := HostArea41;
  DialArea13 := HostArea42;
  DialArea15 := PbSeArea377;
  DialArea17 := HostArea43;
end;


procedure DialerUpdateConnect(Arg11: word);
var
  Value: TByteArray1;
  Temp: TStr60;
  Temp2: TByteArray1;
  Temp3: TStr60;
  Value2: byte;
  Value3: byte absolute Temp3;

begin
  if EngArea24=#5 then begin
    Value2 := 1;
  end else begin
    Value2 := 0;
  end;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-38, 4, char(CentreCol+38), char(Value2+17), ProtArea11, ProtArea12, 1, 1, ProtArea12,
  ' Cost control ');
  RunWindows4;
  UserArea95 := ProtArea11;
  ProcessWindows(18, 1, 18, Value2+12, ord(UserArea12));
  WriteAt(18, Value2+13, 'С');
  WriteAt(18, 0, 'Т');
  if Arg11>0 then begin
    WriteAt(65, Value2+13, 'Д P Pause У');
    ColourRect(66, Value2+13, 74, 13, ord(ProtArea12));
  end;
  UserArea95 := ProtArea12;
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
  WriteAt(20, 1, StrUtilGetStrUtil50(SetuArea96+CnstArea67View[DialArea22], 50));
  WriteAt(20, 2, DgroArea178View);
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
    WriteColourAt(36, 10, ScrArea13, CallArea17+' '+StrUtilDeleteText4(DialArea8));
  end else begin
    WriteAt(20, 10, 'Pay by period');
    WriteColourAt(36, 10, ScrArea13, 'Add '+CallArea17+' '+StrUtilDeleteText4(DialArea15)+' every '+LongStr(DialArea8)+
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
    WriteColourAt(20, 12, ProtArea12, LongStr(Arg11));                { Display the text with its screen attribute. }
    StartClock(8);
    while (ElapsedTicks(8)<250) and not GetScreSave do begin
      TaskEnvUpdateTaskEnv5;
    end;
    if GetScreSave then begin
      LastKey := GetWinPick10(ScreSaveGetScreSave);
      if LastKey=80 then begin
        WriteColourAt(67, Value2+13, char(ord(ProtArea12) or 128), 'Paused ');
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


procedure DialerReadDateFile(Arg12: string; Arg11: byte);
var
  Temp4: TByteArray2;
  Num: word;
  Num2: word;
  Temp5: TByteArray2;
  Num3: word;
  Num4: word;
  Temp6: string;
  Num5: word;
  Value4: byte absolute Num3;
  Temp7: TByteArray256 absolute Temp6;

begin
  DialerUpdateDialer4;
  Num5 := 0;
  if (PbSeArea373<>0) and (CnstArea67View3[DialArea22].a<>0) then begin
    assign(PbFiArea18, SetuArea96+CnstArea67View[DialArea22]);        { Associate the file with its DOS name. }
    settextbuf(PbFiArea18, PbFiArea19, 4096);
    reset(PbFiArea18);
    if ioresult=0 then begin
      ImpoArea3 := TrimChars(Arg12, [32, 45]);
      FidoArea9 := false;
      FileArea14 := MenuFmtGetMenuFmt8;
      if FileArea14=#0 then begin
        FileArea14 := chr(7);
      end;
      {$I+}while not eof(PbFiArea18) and not FidoArea9 do begin{$I-}
        {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
        inc(Num5);
        Temp6 := PbFiArea2;
        PbFiArea2 := UpdateApmiApmo4(PbFiArea2);
        if (PbFiArea2Ch<>#0) and (UserArea16='@') then begin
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
                DgroArea178View := copy(TrimLeft(SkipWord(Temp6, 1)), 1, 50);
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
        end else if (PbFiArea2Ch<>#0) and not (UserArea16 in ['%', ';']) and (length(WordAt(PbFiArea2, 4))<>0) and ((pos(
    TrimChars(ReplaceChars(WordAt(PbFiArea2, 1), [95], 32), [32, 45]), ImpoArea3)=1) or (WordAt(PbFiArea2, 1)='ALL'))
  then begin
          Temp6 := WordAt(PbFiArea2, 2);
          GetDate(Temp4, Num, Num2, Temp5);                           { Read the system date. }
          if (Temp7[ord(FileArea14)] in [88, 120]) or (copy(Temp6, 1, 3)='DT:') and ((Num2=LeadingNumber(copy(Temp6, 4,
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
              FidoArea9 := true;
            end;
          end;
        end;
      end;
      close(PbFiArea18);                                              { Release the file handle. }
      NodeArea7 := ioresult;
      if not FidoArea9 then begin
        TermKeysUpdateTermKeys19('Unknown cost', 0);
        ImpoArea3Value := 0;
      end;
    end else begin
      TermKeysUpdateTermKeys19('File not found '+SetuArea96+CnstArea67View[DialArea22], 0);
    end;
  end;
  if GetApCom3(longint(EngArea8)) then begin
    TermKeysUpdateTermKeys4;
  end;
end;


procedure UpperDialer2(Arg11: word);
var
  Value5: word;

begin
  if (FaxCArea13=0) and ((ModeArea6<>DialArea23) and ((DialArea23=1200) or ((DialArea23=2400) or ((DialArea23=4800) or ((
  DialArea23=9600) or (
    DialArea23=19200)))))) then begin
    TermEngWriteWrite10(ModeArea48, 0);
    ModeArea6 := DialArea23;
    ReportTermEngAddress(1);
    TermEngWriteWrite10(ModeArea49, 0);
  end;
  ExtPArea26 := PFields3(DialArea27View[Arg11])^.f;
  PFields4(DialArea27View[Arg11])^.f := KeysArea25;
  PFields5(DialArea27View[Arg11])^.f := MenuFmtGetMenuFmt7;
  LogiArea3 := PFields6(DialArea27View[Arg11])^.f;
  LogiArea2 := 0;
  PWord(DialArea27View[Arg11])^ := 0;
  if (SetuArea54<>0) and (PFields7(DialArea27View[Arg11])^.f>5) then begin
    for Value5 := 1 to PbFiArea3 do begin
      { Locate the text in the string. }
      if pos(UpdateApmiApmo4(copy(PFields8(DialArea27View[Arg11])^.f, 1, 6)), UpdateApmiApmo4(PFields8(
  DialArea27View[Value5])^.f))<>0 then begin
        PWord(DialArea27View[Value5])^ := 0;
      end;
    end;
  end;
  EngArea16 := 0;
  EngArea17 := 0;
  IemsArea := 0;
  SessArea11 := SessArea15;
  FileArea15 := Arg11;
  if StarArea27<>PFields9(DialArea27View[Arg11])^.f then begin
    StarArea27 := PFields9(DialArea27View[Arg11])^.f;
    TermKeysUpdateTermKeys23(ord(PFields9(DialArea27View[Arg11])^.f));
    if PFields10(DialArea27View[Arg11])^.f=0 then begin
      ClearLoad(CnstArea40View[ord(StarArea27)].a);
    end;
  end;
  if PFields10(DialArea27View[Arg11])^.f<>0 then begin
    ClearLoad(PFields12(DialArea27View[Arg11])^.f);
  end;
  IemsArea11 := PFields13(DialArea27View[Arg11])^.f;
  EmulArea24 := PFields14(DialArea27View[Arg11])^.f;
  EngArea31 := PFields15(DialArea27View[Arg11])^.f;
  ProtArea7 := PFields16(DialArea27View[Arg11])^.f;
  if PFields17(DialArea27View[Arg11])^.f<>0 then begin
    DgroArea16 := PFields18(DialArea27View[Arg11])^.f;
  end;
  TermEngReadBlock3;
  DialerReadDateFile(PFields19(DialArea27View[Arg11])^.f, FaxCArea26);
  if DialArea16>0 then begin
    inc(DialArea9, DialArea16);
    DialArea16 := 0;
  end;
  if EngArea14<>0 then begin
    SetCapture(0);
  end;
  if PFields20(DialArea27View[Arg11])^.f<>0 then begin
    KeysArea10 := PFields21(DialArea27View[Arg11])^.f;
    if SessArea10 then begin
      SetCapture(0);
    end;
  end else begin
    KeysArea10 := SetuArea108;
  end;
  DosStatus := 1;                                                     { Check the DOS return code. }
end;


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
    if ExtPArea27<>Value then begin
      RunTermEng7;
      TermEngUpdateTermEng30(Value);
      ReportTermEngAddress(1);
      if Arg11<>0 then begin
        ReportDialogsCarrier3(0, ModeArea51, 1);
        WaitTicks(150);
      end;
      TermEngClearBuffer;
    end else begin
      TermEngUpdateTermEng30(Value);
      ReportTermEngAddress(1);
    end;
    DialArea23 := ModeArea6;
  end;
end;


procedure ConfirmDialerSystem(Arg11: word);
var
  Temp8: TStr79;
  Flag: boolean;

begin
  DosStatus := 0;                                                     { Check the DOS return code. }
  SessArea7 := 0;
  SetDialer(char(PFields22(DialArea27View[Arg11])^.f), 1);
  EngArea34 := 0;
  TermEngGetTermEng11(DialArea20, DialArea21);
  Flag := true;
  if (HostArea35>0) and (EngArea52>HostArea35) then begin
    TermKeysUpdateTermKeys20('Maximum costs was exceeded, you have used '+StrUtilDeleteText4(EngArea52), 40, 1);
    if ConfirmChoice('Reset costs used today ?', 0, 0) then begin
      EngArea52 := 0;
    end;
    Flag := ConfirmChoice('Would you like spend more money anyway ?', 0, 0);
  end;
  CallArea4 := PFields23(DialArea27View[Arg11])^.f;
  SetuArea12 := PFields24(DialArea27View[Arg11])^.f;
  if CallArea4>SetuArea12 then begin
    SetuArea12 := SetuArea12+1440;
  end;
  PbFiArea := MenuFmtGetMenuFmt7;
  if PbFiArea<CallArea4 then begin
    PbFiArea := PbFiArea+1440;
  end;
  if (PbFiArea>SetuArea12) or (PbFiArea<CallArea4) then begin
    Flag := ConfirmChoice('System is closed or person not available, call anyway', 0, 0);
    if not Flag then begin
      if DialArea26<=0 then begin
        LastKey := 27;                                                { Check the keyboard input. }
      end else begin
        PWord(DialArea27View[Arg11])^ := 0;
        dec(DialArea26);
        if DialArea26=0 then begin
          LastKey := 27;
        end else begin
          LastKey := 32;
        end;
      end;
    end;
  end;
  if Flag then begin
    Temp8 := CnstArea12View[PFields26(DialArea27View[Arg11])^.f].a+PFields19(DialArea27View[Arg11])^.f+
  PbSeArea104View[PFields27(DialArea27View[Arg11])^.f].a;
    WaitTicks(12);
    TermEngClearBuffer;
    WaitTicks(12);
    TermEngWriteWrite10(Temp8, 0);
    RunTermEng3('Dialing '+Temp8);
  end;
  StartClock(1);                                                      { Mark the start of the interval. }
end;


procedure TimeDialer(Arg11: word);

begin
  FidoArea9 := false;
  while not FidoArea9 do begin
    StartClock(6);
    UserArea95 := UserArea33;
    while TermEngGetTermEng9(HostArea7) and (ElapsedSecs(6)<4) do begin
      {$I+}write(StdOutput, HostArea7); {$I-}
    end;
    SetuArea12 := pos(DialArea44, UpdateApmiApmo4(HostLine));         { Locate the text in the string. }
    if SetuArea12<>0 then begin
      PbFiArea := SetuArea12;
      while (PbFiArea<256) and (HostLineView[PbFiArea]<>13) do begin
        inc(PbFiArea);
      end;
      if (PbFiArea<256) and (HostLineView[PbFiArea]=13) then begin
        DialArea6 := copy(HostLine, SetuArea12, PbFiArea-SetuArea12);
        PbFiArea := 23;
        while (PbFiArea>=1) and not FidoArea9 do begin
          { Locate the text in the string. }
          if pos(LongStr(ModeArea11View[PbFiArea]), DialArea6)<>0 then begin
            DialArea23 := ModeArea11View[PbFiArea];
            if SetuArea60<>0 then begin
              PFields28(DialArea27View[Arg11])^.f := DialArea23;
            end;
            FidoArea9 := true;
          end;
          dec(PbFiArea);
        end;
        FidoArea9 := true;
        if pointer(DialArea23)=nil then begin
          DialArea23 := ModeArea6;
          FidoArea9 := true;
        end;
      end;
    end;
    if ElapsedSecs(7)>=3 then begin
      FidoArea9 := true;
    end;
  end;
end;


procedure DialerUpdateDialer5(Arg11: word);
var
  Value5: word;
  Num6: word;
  Num7: word;
  Num8: word;
  Num9: word;
  Value6: byte;
  Flag2: boolean;
  Num10: word;
  Value7: byte;
  Temp9: TByteArray1;
  Total: longint;
  Value8: byte absolute Num6;
  Value9: byte absolute Num7;

  procedure ShowDialerCarrier;
  var
    Num11: word;
    Total2: longint;

  begin
    UserArea95 := UserArea33;
    if DialArea26<=0 then begin
      Num11 := 1;
    end else begin
      Num11 := DialArea26;
    end;
    WriteAt(57, 1, NumberField(Num11, 3));
    WriteAt(47, 2, LongStr(Num8));
    WriteAt(17, 2, MenuFmtGetMenuFmt6+' '+MenuFmtReadTime3);
    with PView(@PFields7(DialArea27View[Value5])^.f)^ do begin
      WriteAt(17, 4, PadRight(FieldText, 30));
      WriteAt(17, 5, PadRight(CnstArea32View[FieldValue].a, 50));
      WriteAt(17, 6, PadRight(TermKeysGetTermKeys29(FieldText2), 25));
      WriteAt(17, 7, PadRight(FieldText3, 40));
      WriteAt(17, 8, PadRight(FieldText4, 40));
      if PFields30(DialArea27View[Value5])^.f<>0 then begin
        PbFiArea2 := TermKeysGetTermKeys28(FieldText5);
      end else begin
        PbFiArea2 := 'Default user password ('+TermKeysGetTermKeys28(CnstArea74View[FieldValue].a)+')';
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
    WindowsUpdateWindows43(char(2), char(18), char(78), char(ord(ScreenRows)-4), UserArea33, 32);
    UpdateOpCrt5(1, 1);
    if DialArea2<>0 then begin
      UpdateMouseDrv;
      SetMouseWindow(CentreCol-38, 18, CentreCol+39, 18);
    end;
  end;


begin
  TermKeysUpdateTermKeys22;
  if SetuArea63<>0 then begin
    PhoneUIClearSave(1);
  end;
  SetTermEng(0);
  UpdateDeviDial(1);
  FidoArea9 := true;
  if GetApCom3(longint(EngArea8)) or DialArea24 then begin
    FidoArea9 := ConfirmChoice('Carrier Detect is high, hangup ?', 0, 0);
    if FidoArea9 then begin
      ReportDialogsCarrier2(0);
      FlushInBuffer(longint(EngArea8));
      WaitTicks(25);
    end else begin
      TermKeysUpdateTermKeys19('Can''t call while carrier detected, aborting', 1);
    end;
  end;
  if FidoArea9 then begin
    SetHelpTopic('PHONEBOO.HLP', '^hD^n');                            { Select help for this screen. }
    DialArea24 := false;
    DialArea25 := GetApCom3(longint(EngArea8));
    Flag2 := EngArea31;
    EngArea31 := false;
    OpenWindow(1, 1, ScreenCols, char(1), char(7), char(7), 0, 0, char(0), '');
    OpenWindow(CentreCol-39, 2, char(CentreCol+40), char(ord(ScreenRows)-1), UserArea31, UserArea32, 3, 0, HostArea11,
  ' AutoDialer ');
    RunWindows4;
    UserArea95 := UserArea31;
    WriteAt(0, 3, 'У'+RepeatChar(196, 78)+'Д');
    WriteAt(0, 15, 'У'+RepeatChar(196, 78)+'Д');
    WriteAt(0, 17, 'У'+RepeatChar(196, 78)+'Д');
    WriteAt(15, 0, UserArea8);
    for Num6 := 1 to 14 do begin
      WriteAt(15, Value8, 'Г');
    end;
    WriteAt(15, 3, 'Х');
    WriteAt(15, 15, 'С');
    WriteAt(70, ord(ScreenRows)-3, ModeArea3+' Modem '+ModeArea2);
    ColourRect(71, ord(ScreenRows)-3, 77, ord(ScreenRows)-3, ord(HostArea11));
    WriteAt(1, ord(ScreenRows)-3, ModeArea3+' Alt-J DOS '+ModeArea2);
    ColourRect(2, ord(ScreenRows)-3, 12, ord(ScreenRows)-3, ord(HostArea11));
    UserArea95 := UserArea32;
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
    PutCellAttr(2, 16, ModeArea39);
    PutCellAttr(15, 16, ModeArea39);
    PutCellAttr(22, 16, ModeArea39);
    PutCellAttr(28, 16, ModeArea39);
    ColourRect(35, 16, 39, 16, ord(ModeArea39));
    if DialArea43<>0 then begin
      WriteAt(48, 16, 'ESC=abort  Return=hangup/abort');
      ColourRect(48, 16, 50, 16, ord(ModeArea39));
      ColourRect(59, 16, 64, 16, ord(ModeArea39));
    end else begin
      WriteAt(48, 16, 'Return=abort  ESC=hangup/abort');
      ColourRect(48, 16, 53, 16, ord(ModeArea39));
      ColourRect(62, 16, 64, 16, ord(ModeArea39));
    end;
    UserArea95 := UserArea33;
    WriteAt(17, 1, MenuFmtGetMenuFmt6+' '+MenuFmtReadTime3);
    Num8 := 0;
    StartClock(5);                                                    { Mark the start of the interval. }
    if Arg11=0 then begin
      Num9 := 0;
      DialArea26 := -1;
    end else begin
      DialArea26 := 0;
      for Num6 := 1 to PbFiArea3 do begin
        if (PWord(DialArea27View[Num6])^<>0) and (PFields32(DialArea27View[Num6])^.f<>0) then begin
          inc(DialArea26);
        end;
      end;
      if DialArea26=0 then begin
        Num9 := UserArea24;
        DialArea26 := -1;
      end else begin
        Num9 := 1;
        while (PWord(DialArea27View[Num9])^=0) or (PFields32(DialArea27View[Num9])^.f=0) do begin
          inc(Num9);
        end;
      end;
    end;
    UpdateOpCrt9(CentreCol-37, 20, CentreCol+38, ord(ScreenRows)-1-1);
    TermEngClearBuffer;
    TermEngWriteWrite10(DialArea45, 0);
    TermEngClearBuffer;
    repeat
      LastKey := 0;                                                   { Check the keyboard input. }
      Num10 := DialArea46;
      Value7 := 0;
      Value5 := Num9;
      StartClock(8);
      inc(Num8);
      ShowDialerCarrier;
      if SetuArea58<>0 then begin
        WriteAt(2, 18, 'Private dialing enabled');
      end;
      ConfirmDialerSystem(Value5);
      if DialArea26>0 then begin
        inc(Num9);
        while ((PWord(DialArea27View[Num9])^=0) or (PFields32(DialArea27View[Num9])^.f=0)) and (Num9<=PbFiArea3) do begin
          inc(Num9);
        end;
        if Num9>PbFiArea3 then begin
          Num9 := 1;
          while (PWord(DialArea27View[Num9])^=0) or (PFields32(DialArea27View[Num9])^.f=0) do begin
            inc(Num9);
          end;
          if DialArea47>0 then begin
            Value7 := 1;
          end;
        end;
        if Num9<=PbFiArea3 then begin
          WriteAt(17, 14, PadRight(PFields8(DialArea27View[Num9])^.f, 30));
        end;
      end else begin
        Value7 := 1;
      end;
      WriteColourAt(53, 2, UserArea32, 'Aborting in ');               { Display the text with its screen attribute. }
      Value6 := 0;
      while (Num10>ElapsedSecs(8)) and (not DialArea25 and ((Value6=0) and (LastKey=0))) do begin
        if GetMouseDrv3 or GetScreSave then begin
          if GetScreSave then begin
            LastKey := ScreSaveGetScreSave;
          end else if GetMouseDrv then begin
            LastKey := GetMouseDrv2;
            if LastKey=60928 then begin
              if DialArea43<>0 then begin
                LastKey := 27;                                        { Check the keyboard input. }
              end else begin
                LastKey := 13;
              end;
            end else if LastKey=61184 then begin
              if SetuArea19<=#14 then begin
                LastKey := 65;
              end else if SetuArea19<=#21 then begin
                LastKey := 85;
              end else if SetuArea19<=#27 then begin
                LastKey := 69;                                        { Check the keyboard input. }
              end else if SetuArea19<='"' then begin
                LastKey := 82;
              end else if SetuArea19<='/' then begin
                LastKey := 32;
              end else if SetuArea19<='=' then begin
                if DialArea43<>0 then begin
                  LastKey := 27;
                end else begin
                  LastKey := 13;
                end;
              end else if DialArea43<>0 then begin
                LastKey := 13;                                        { Check the keyboard input. }
              end else begin
                LastKey := 27;
              end;
            end;
          end;
          if DialArea2<>0 then begin
            UpdateMouseDrv2;
            RunMouseDrv4;
          end;
          case LastKey of                                             { Check the keyboard input. }
            315: begin
              SetupIntlUpdateSetupIntl15;
            end;
            292: begin
              TermKeysUpdateDirectory(SetuArea94, SwapMode);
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
              if DialArea26>1 then begin
                PWord(DialArea27View[Value5])^ := 0;
                LastKey := 32;
                dec(DialArea26);
                if DialArea26=0 then begin
                  Num9 := UserArea24;
                end;
              end else if DialArea26=1 then begin
                PWord(DialArea27View[Value5])^ := 0;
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
          if DialArea2<>0 then begin
            UpdateMouseDrv;
            SetMouseWindow(CentreCol-38, 18, CentreCol+39, 18);
          end;
        end;
        WriteColourAt(66, 2, ModeArea39, NumberField(Num10-ElapsedSecs(8), 3));
        if not DialArea25 and (CompArea4(EngArea8)<>0) then begin
          UserArea95 := UserArea33;
          Num6 := ord(UpdateOpCrt6);
          Num7 := UpdateOpCrt7;
          UpdateOpCrt9(CentreCol-37, 20, CentreCol+38, ord(ScreenRows)-1-1);
          UpdateOpCrt5(Value8, Value9);
          StartClock(7);                                              { Mark the start of the interval. }
          while (CompArea4(EngArea8)<>0) and ((ElapsedSecs(7)<2) and not GetScreSave) do begin
            while TermEngGetTermEng9(HostArea7) do begin
              if SetuArea58=0 then begin
                {$I+}write(StdOutput, HostArea7); {$I-}
              end;
            end;
            WaitTicks(1);
          end;
          if (pos(DialArea44, UpdateApmiApmo4(HostLine))<>0) and GetApCom3(longint(EngArea8)) then begin
            DialArea25 := true;
            WaitTicks(25);
          end;
          if not DialArea25 then begin
            for Num6 := 1 to 6 do begin
              { Locate the text in the string. }
              if (CnstArea66View[Num6].a<>0) and (pos(CnstArea66View2[Num6], UpdateApmiApmo4(HostLine))<>0) then begin
                Value6 := Value8;
                if (DialArea42<>0) and (DialArea26=(-1)) then begin
                  TermKeysUpdateTermKeys19(CnstArea66View2[Value6], 1);
                  LastKey := 4095;
                end;
              end;
            end;
            if pos(TermKeysGetTermKeys19(ModeArea45), UpdateApmiApmo4(HostLine))<>0 then begin
              LastKey := 13;
            end;
          end;
        end;
        TermEngGetTermEng11(DialArea20, DialArea21);
        TaskEnvUpdateTaskEnv5;
      end;
      if DialArea25 then begin
        if not DialArea13 then begin
          StartClock(1);                                              { Mark the start of the interval. }
        end;
        UserArea95 := ModeArea39;
        WriteAt(17, 13, PadRight('Got carrier, determining connect speed', 61));
        StartClock(7);
        TimeDialer(Value5);
        Total := 0;
        move(PFields34(DialArea27View[Value5])^.f, Total, 3);
        if (Total>0) and (DialArea23<Total) then begin
          TermKeysUpdateTermKeys18('Connect baud only '+LongStr(DialArea23)+', minimum is '+LongStr(Total)+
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
              DialArea25 := false;
              Value7 := 0;
            end;
          end;
        end;
        if DialArea25 then begin
          if SetuArea56<>0 then begin
            OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(16), UserArea31, UserArea32, 0, 0, HostArea11, '');
            UserArea95 := UserArea32;
            WriteAt(4, 3, '                       м                      мммм                       ');
            WriteAt(4, 4, '  мллллллм   мллллллм лллм   ллл ллм    лллоллллллл  мллллллмплллллллллм ');
            WriteAt(4, 5, ' лллп  пллл лллп  плллоллллм лллнллллм  лллоллп     лллп  пллнппплллпппп ');
            WriteAt(4, 6, ' ллл       оллн   оллнлллпллмоллнллллллмоллоллмммл оллн          лллн    ');
            WriteAt(4, 7, ' оллн    ммоллн   оллнллн плллллнллл плллллолллпп  оллн    мм   оллл     ');
            WriteAt(4, 8, '  лллмммлллнлллмммллл ллн   плллнллн   плллолллм мл лллмммллл   оллл     ');
            WriteAt(4, 9, '   плллллп  пллллллп  ллл    олл лл     олл ллллллл  плллллп     ллн     ');
            if SetuArea44<>0 then begin
              TermKeysUpdateTransfer(1);
            end;
            ScanMenuFmt(100);
            CloseWindow;
          end else if SetuArea44<>0 then begin
            TermKeysUpdateTransfer(1);
          end;
          LastKey := 4094;                                            { Check the keyboard input. }
        end;
      end;
      if not DialArea25 and (LastKey=0) then begin
        UserArea95 := ModeArea39;
        if Value6=0 then begin
          WriteAt(17, 13, PadRight('Time elapsed without connection', 61));
        end else begin
          WriteAt(17, 13, PadRight(CnstArea66View2[Value6], 61));
        end;
        TermEngWriteWrite10(DialArea45, 0);
      end;
      if LastKey=32 then begin                                        { Check the keyboard input. }
        TermEngWriteWrite10(DialArea45, 0);
        WriteColourAt(17, 13, ModeArea39, PadRight('Skipped', 61));
      end;
      if (DialArea43<>0) and (LastKey=13) or (DialArea43=0) and (LastKey=27) then begin
        WriteColourAt(17, 13, ModeArea39, PadRight('Hanging up', 61));
        TermEngWriteWrite10(DialArea45, 0);
        WaitTicks(25);
        ReportDialogsCarrier2(0);
        if DialArea42<>0 then begin
          LastKey := 4095;                                            { Check the keyboard input. }
        end else begin
          LastKey := 4093;
        end;
      end;
      if (Value7=0) and (not DialArea25 and ((LastKey=0) or (LastKey=32))) then begin
        WriteColourAt(53, 2, UserArea32, 'Delaying for');
        StartClock(8);
        if DialArea2<>0 then begin
          UpdateMouseDrv;
          SetMouseWindow(CentreCol-4, 18, CentreCol+6, 18);
        end;
        while (FidoArea18>ElapsedSecs(8)) and (not GetMouseDrv3 and not GetScreSave) do begin
          UserArea95 := ModeArea39;
          WriteAt(65, 2, NumberField(FidoArea18-ElapsedSecs(8), 4));
          TaskEnvUpdateTaskEnv5;
        end;
        if GetScreSave then begin
          LastKey := ScreSaveGetScreSave;                             { Check the keyboard input. }
          if LastKey=292 then begin
            TermKeysUpdateDirectory(SetuArea94, SwapMode);
          end else if (LastKey=27) or (LastKey=13) then begin
            LastKey := 4093;
          end;
        end else if GetMouseDrv then begin
          LastKey := GetMouseDrv2;
          if LastKey=60928 then begin
            if DialArea43<>0 then begin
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
        WriteColourAt(53, 2, UserArea32, 'Pausing for ');             { Display the text with its screen attribute. }
        StartClock(8);
        if DialArea2<>0 then begin
          UpdateMouseDrv;
          SetMouseWindow(CentreCol-4, 18, CentreCol+6, 18);
        end;
        while (DialArea47>ElapsedSecs(8)) and (not GetMouseDrv3 and not GetScreSave) do begin
          WriteColourAt(66, 2, ModeArea39, NumberField(DialArea47-ElapsedSecs(8), 3));
          TermEngGetTermEng11(DialArea20, DialArea21);
          TaskEnvUpdateTaskEnv5;
        end;
        if GetScreSave then begin
          LastKey := ScreSaveGetScreSave;                             { Check the keyboard input. }
        end else if GetMouseDrv then begin
          LastKey := GetMouseDrv2;
          if LastKey=60928 then begin
            if DialArea43<>0 then begin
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
    until DialArea25 or ((LastKey=27) or ((LastKey=13) or ((LastKey=301) or ((LastKey>=4093) or (LastKey=4094)))));
    if DialArea25 or ((LastKey=27) or (LastKey=13)) then begin
      UpperDialer2(Value5);
    end else begin
      EngArea31 := Flag2;
    end;
    CloseWindow;
    CloseWindow;
  end;
  if DialArea2<>0 then begin
    UpdateMouseDrv2;
    RunMouseDrv4;
  end;
  UpdateDeviDial(0);
  SetTermEng(1);
  TermKeysUpdateTermKeys22;
end;


procedure ShowDialerCall(Arg11: word);
var
  Value: byte;
  Value5: TByteArray1;
  Num6: word;
  Num7: word;
  Letter: char;

begin
  if EngArea31 then begin
    Value := 1;
    EngArea31 := false;
  end else begin
    Value := 0;
  end;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-30, 4, char(CentreCol+30), char(19), UserArea31, UserArea32, 3, 2, HostArea11, ' Voice call ');
  RunWindows4;
  if Arg11=0 then begin
    Num6 := 0;
  end else begin
    Num6 := UserArea24;
  end;
  WriteColourAt(0, 9, UserArea31, 'У'+RepeatChar(196, 59)+'Д');
  WriteAt(12, 0, UserArea8);
  ProcessWindows(12, 1, 12, 8, 179);
  WriteAt(12, 9, 'С');
  WriteColourAt(2, 1, UserArea32, 'Human');                           { Display the text with its screen attribute. }
  WriteAt(2, 2, 'Number');
  WriteAt(2, 3, 'Time');
  WriteAt(2, 4, 'Time used');
  WriteAt(2, 5, CallArea17);
  WriteAt(2, 6, HostArea36);
  WriteAt(2, 7, 'Comments');
  LogiArea2 := 0;
  WriteAt(7, 11, 'Pick up phone then press space. Esc to abort');
  ColourRect(39, 11, 41, 11, ord(ModeArea39));
  { Display the text with its screen attribute. }
  WriteColourAt(14, 1, UserArea33, PFields8(DialArea27View[Num6])^.f);
  WriteAt(14, 2, PFields19(DialArea27View[Num6])^.f);
  WriteAt(14, 7, PFields35(DialArea27View[Num6])^.f);
  WriteAt(14, 8, PFields36(DialArea27View[Num6])^.f);
  Num7 := DialArea46;
  repeat
    WriteColourAt(7, 13, UserArea32, '(A)dd time, Timeout in     seconds');
    PutCellAttr(8, 13, ModeArea39);
    if StarArea11<>1 then begin
      ConfirmDialerSystem(Num6);
    end;
    FlushInBuffer(longint(EngArea8));
    TermEngClearBuffer;
    StartClock(8);                                                    { Mark the start of the interval. }
    Num7 := DialArea46;
    LastKey := 0;
    Letter := chr(0);
    while (Num7>ElapsedSecs(8)) and ((Letter=#0) and (LastKey=0)) do begin
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;
        case LastKey of
          292: begin
            TermKeysUpdateDirectory(SetuArea94, SwapMode);
          end;
          65, 97: begin
            if Num7<300 then begin
              inc(Num7, 15);
            end;
            LastKey := 0;                                             { Check the keyboard input. }
          end;
        end;
      end;
      WriteColourAt(30, 13, ModeArea39, NumberField(Num7-ElapsedSecs(8), 3));
      StartClock(7);
      while (CompArea4(EngArea8)<>0) and ((ElapsedSecs(7)<2) and not GetScreSave) do begin
        while TermEngGetTermEng9(HostArea7) and (ElapsedSecs(7)<3) do begin
          TaskEnvUpdateTaskEnv5;
        end;
        WaitTicks(1);
      end;
      if pos(DialArea44, UpdateApmiApmo4(HostLine))<>0 then begin     { Locate the text in the string. }
        TermKeysUpdateTermKeys19(DialArea44, 1);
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
      TermEngGetTermEng11(DialArea20, DialArea21);
    end;
    if Letter<>#255 then begin
      TermEngWriteWrite10(DialArea45, 0);
    end;
    if (LastKey<>32) and (LastKey<>27) then begin                     { Check the keyboard input. }
      WriteColourAt(7, 13, UserArea32, PadRight('Delaying in     seconds', 40));
      StartClock(8);
      while (DialArea47>ElapsedSecs(8)) and not GetScreSave do begin
        WriteColourAt(19, 13, ModeArea39, NumberField(DialArea47-ElapsedSecs(8), 3));
      end;
      LastKey := 0;
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;
      end;
      if LastKey<>27 then begin                                       { Check the keyboard input. }
        LastKey := 0;
      end;
    end;
  until (LastKey=27) or (LastKey=32);
  WriteColourAt(7, 13, UserArea32, RepeatChar(32, 40));
  if LastKey<>27 then begin
    RunTermEng3('Voice call  : '+PFields8(DialArea27View[Num6])^.f+', '+PFields19(DialArea27View[Num6])^.f);
    WriteAt(7, 11, PadRight('Esc         Stop voice call', 48));
    WriteAt(7, 13, 'Return      Continue in Terminate');
    ColourRect(7, 11, 14, 13, ord(ModeArea39));
    if not DialArea13 then begin
      StartClock(1);                                                  { Mark the start of the interval. }
    end;
    DialerReadDateFile(PFields19(DialArea27View[Num6])^.f, FaxCArea26);
    if DialArea16>0 then begin
      inc(DialArea9, DialArea16);
      DialArea16 := 0;
    end;
    LogiArea3 := 0;
    DialArea16 := 0;
    DialArea10 := 0;
    EngArea20 := 1;
    DgroArea162 := 0;
    EngArea16 := 0;
    EngArea17 := 0;
    DialArea24 := true;
    SetuArea12 := 0;
    while (SetuArea12<>27) and ((SetuArea12<>13) and DialArea24) do begin
      if DgroArea162View<>MenuFmtReadTime3 then begin
        DialArea25 := true;
        TermEngGetTermEng11(DialArea20, DialArea21);
        DialArea25 := false;
        UserArea95 := UserArea33;
        WriteAt(14, 3, MenuFmtReadTime3);
        WriteAt(14, 4, GetMenuFmt(1));
        KeysArea26 := TermEngGetTermEng10(pointer(ElapsedSecs(1)));
        if (DialArea49>0) and (KeysArea26>=DialArea49) then begin
          UserArea95 := char(ord(UserArea33) or 128);
        end else begin
          UserArea95 := UserArea33;
        end;
        WriteAt(14, 5, StrUtilDeleteText4(KeysArea26));
        if pointer(HostArea37)<>nil then begin
          WriteAt(14, 6, StrUtilDeleteText4(KeysArea26*HostArea37 div 1000));
        end;
        DgroArea162View := MenuFmtReadTime3;
      end;
      TaskEnvUpdateTaskEnv5;
      if GetScreSave then begin
        SetuArea12 := ScreSaveGetScreSave;
        if StarArea11=1 then begin
          ShowDialogsConfiguration;
          SetuArea12 := 27;
        end;
        case SetuArea12 of
          27: begin
            ReportDialogsCarrier2(1);
            FileArea15 := Num6;
            TermKeysUpdateTime(1, nil);
            inc(PFields37(DialArea27View[Num6])^.f);
            if DialArea42<>0 then begin
              LastKey := 4095;                                        { Check the keyboard input. }
            end;
          end;
          13: begin
            TermKeysUpdateTermKeys20('Press Alt-H to stop voice call and update costs', 61, 1);
          end;
        end;
      end;
    end;
    if SetuArea12<>13 then begin
      DialArea24 := false;
    end;
  end;
  CloseWindow;
  if Value<>0 then begin
    EngArea31 := true;
  end;
  LogiArea2 := 0;
end;


procedure DialerFindFileNumber(Arg11: byte);
var
  Value: byte;
  Value5: byte;

begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-35, 5, char(CentreCol+35), char(11), UserArea31, UserArea32, 3, 2, HostArea11, ' Manual dialing ');
  UserArea95 := UserArea31;
  for CallArea4 := 1 to 5 do begin
    WriteAt(21, ord(CallArea4Ch), 'Г');
  end;
  WriteAt(21, 0, UserArea8);
  WriteAt(21, 6, UserArea9);
  WriteColourAt(2, 1, UserArea32, 'Dial modem number');
  WriteAt(2, 2, 'Dial voice number');
  WriteAt(2, 3, 'Search nodelist');
  WriteAt(2, 4, 'Nodelists');
  WriteAt(2, 5, 'Edit manual record');
  WriteColourAt(23, 1, UserArea33, PFields38(DialArea27)^.f);         { Display the text with its screen attribute. }
  WriteAt(23, 2, PFields38(DialArea27)^.f);
  PFields7(DialArea27)^.f := 0;
  PFields39(DialArea27)^.f := CallArea13;
  ProtArea3 := 1;
  NodeArea15 := 0;
  NodeArea17 := 0;
  PFields26(DialArea27)^.f := 1;
  repeat
    SetHelpTopic('PHONEBOO.HLP', '^hM^n');
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    { Check the keyboard input. }
    LastKey := PickItem(1, 5, ProtArea3, ord(UserArea34), 1, 20, 0);
    if LastKey=13 then begin
      case ProtArea3 of
        1..2: begin
          SetuArea12 := GetTermEng3(23, ProtArea3, 25, PFields38(DialArea27)^.f);
          LastKey := 0;
          if (SetuArea12<>27) and (PFields32(DialArea27)^.f<>0) then begin
            if Arg11=0 then begin
              TermKeysUpdateTermKeys19('You cannot call from here', 1);
            end else if ProtArea3=1 then begin
              LastKey := 57344;                                       { Check the keyboard input. }
            end else begin
              LastKey := 57345;
            end;
          end;
        end;
        3: begin
          UserArea6 := 1;
          SetuArea12 := GetTermEng3(31, 3, 38, NodeArea15View);
          UserArea6 := 0;
          NodeArea15View := UpdateApmiApmo4(NodeArea15View);
          if (SetuArea12<>27) and (NodeArea15<>0) then begin
            HostArea6 := TermKeysGetTermKeys25(NodeArea15View, CnstArea19View[FidoArea22].a);
            { Display the text with its screen attribute. }
            WriteColourAt(31, 3, UserArea33, PadRight(NodeArea15View, 38));
            FileArea14 := FaxArea8;
            FaxArea8 := chr(192);
            Value5 := 1;
            WriteAt(23, 3, LongStr(word(Value5)));
            repeat
              FidoArea9 := false;
              if (length(TermKeysGetTermKeys24(Value5))<>0) and CnstArea25View[Value5].a then begin
                assign(PbFiArea18, TermKeysGetTermKeys24(Value5));
                {$I+}settextbuf(PbFiArea18, PbFiArea19, 4096); {$I-}
                reset(PbFiArea18);                                    { Open an existing file. }
                NodeArea7 := ioresult;
                if NodeArea7=0 then begin
                  WriteAt(23, 3, LongStr(word(Value5)));
                  ImpoArea3Value := 0;
                  CallArea5 := 0;
                  LastKey := 0;
                  FidoArea9 := false;
                  {$I+}while not eof(PbFiArea18) and ((LastKey<>27) and not FidoArea9) do begin{$I-}
                    if CallArea5 mod 100=0 then begin
                      WriteAt(25, 3, NumberField(CallArea5, 5));
                      if GetScreSave then begin
                        LastKey := ScreSaveGetScreSave;               { Check the keyboard input. }
                      end;
                    end;
                    ReadTermKeys(0);
                    if PbFiArea2Ch<>#0 then begin
                      if HostArea6<>0 then begin
                        if TermKeysGetTermKeys10 and (PbFiArea2Ch<>#0) then begin
                          FidoArea9 := true;
                        end;
                      end else if pos(NodeArea15View, UpdateApmiApmo4(PbFiArea2))<>0 then begin
                        FidoArea9 := true;
                      end;
                    end;
                    if FidoArea9 then begin
                      FidoArea31 := LeadingNumber(KeysArea17);
                      FidoArea32 := LeadingNumber(KeysArea18);
                      FidoArea33 := LeadingNumber(KeysArea19);
                      FidoArea34 := LeadingNumber(KeysArea20);
                      UserArea18 := 89;
                      ModeArea24 := 78;
                      { Extract the required part of the string. }
                      CallArea4 := ord(ShowDialogs2(copy(TermKeysGetTermKeys9(FidoArea31View3)+', '+copy(ReplaceChars(
  StrUtilGetStrUtil52(PbFiArea2, 5), [95],
    32), 1, 35)+', '+copy(ReplaceChars(StrUtilGetStrUtil52(PbFiArea2, 3), [95], 32), 1, 30), 1, ord(ScreenCols)-10),
  'Yes', 'No', 'Exit', 3, 1));
                      case CallArea4 of
                        1: begin
                          LastKey := 13;
                        end;
                        2: begin
                          FidoArea9 := false;
                        end;
                        3: begin
                          LastKey := 27;                              { Check the keyboard input. }
                          FidoArea9 := false;
                        end;
                      end;
                    end;
                  end;
                  close(PbFiArea18);
                  NodeArea7 := ioresult;
                  WriteAt(25, 3, NumberField(CallArea5, 5));
                  UserArea95 := UserArea33;
                  if FidoArea9 then begin
                    { Extract the required part of the string. }
                    NodeArea15View := copy(ReplaceChars(StrUtilGetStrUtil52(PbFiArea2, 3), [95], 32), 1, 30);
                    NodeArea17View := copy(ReplaceChars(StrUtilGetStrUtil52(PbFiArea2, 6), [95], 32), 1, 25);
                    PFields26(DialArea27)^.f := NodeArea11;
                    if TermKeysGetTermKeys7(NodeArea17View, Value) then begin
                      delete(NodeArea17View, 1, CnstArea87View[Value].a);
                      NodeArea17View := FidoArea23View[Value]+NodeArea17View;
                    end else begin
                      NodeArea17View := PbSeArea104+NodeArea17View;
                    end;
                    for CallArea4 := 1 to 2 do begin
                      WriteAt(23, ord(CallArea4Ch), PadRight(copy(NodeArea17View, 1, 30), 30));
                    end;
                    { Extract the required part of the string. }
                    NodeArea15View := copy(ReplaceChars(StrUtilGetStrUtil52(PbFiArea2, 3)+', '+StrUtilGetStrUtil52(
  PbFiArea2, 5), [95], 32), 1, 39);
                    WriteAt(31, 3, PadRight(copy(NodeArea15View, 1, 38), 38));
                    PFields43(DialArea27)^.f := NodeArea15View;
                    PFields38(DialArea27)^.f := NodeArea17View;
                  end else begin
                    WriteAt(31, 3, PadRight('No luck', 38));
                  end;
                end else begin
                  TermKeysUpdateTermKeys19(FormatDialogsError(NodeArea7), 1);
                end;
              end;
              inc(Value5);
            until FidoArea9 or ((Value5>8) or (LastKey=27));          { Check the keyboard input. }
            LastKey := 0;
            FaxArea8 := FileArea14;
          end;
          LastKey := 0;
        end;
        4: begin
          ModemEdUpdateSetup2;
        end;
        5: begin
          PFields39(DialArea27)^.f := CallArea13;
          UserProfUpdateUserProf3(0, 0);
          CallArea13 := PFields39(DialArea27)^.f;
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
