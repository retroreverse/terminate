{ Dialling and connection status. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit Dialer;
interface
uses TTypes;
procedure TimeDialer(Arg: word);
procedure DialerReadDateFile(Arg: string; Arg2: string);
procedure SetDialer(Arg: byte; Arg2: byte);
procedure RunDialer(Arg: word);
procedure ShowDialerCall(Arg: word);
procedure DialerFindFileNumber(Arg: byte);
procedure UpperDialer2(Arg: word);
procedure ConfirmDialerSystem(Arg: word);
implementation
uses Dos, Overlay, TermCnst, TermVars, TermMain, TermHelp, Dialogs, PhoneIO, TermUtil, PhoneBk, TermEng, ApCom, WinPick,
  KeyInput, TaskEnv, Windows, MenuFmt, StrUtil, OpCrt;
var
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  ConfTotal2Buffer: array[0..1] of longint absolute ConfTotal2;
  Slot28: byte absolute FileMode;
  HelpBufPtr: pointer absolute HelpBuf;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  KeysFlag10Buffer: array[0..1] of byte absolute KeysFlag10;
  KeysFlag10Text: string absolute KeysFlag10;
  DialArea29Buffer: array[0..1] of TStr30 absolute DialArea29;
  ConfBuf7Buffer: array[0..1] of TStr25 absolute ConfBuf7;
  Slot115: array[0..1] of record v: byte; f: array[1..20] of byte end absolute FidoBuf2;
  FidoBuf2Buffer: array[0..1] of TStr20 absolute FidoBuf2;
  InfoBuf9Buffer: array[0..1] of TStr28 absolute InfoBuf9;
  UserBuf5Buffer: array[0..1] of TStr189 absolute UserBuf5;
  UserBuf7Buffer: array[0..1] of TStr189 absolute UserBuf7;
  Slot43: array[0..1] of record v: word; f: array[1..188] of byte end absolute ImpoBuf;
  Slot69: array[0..1] of record v: byte; f: array[1..12] of byte end absolute HostBuf2;
  HostBuf2Buffer: array[0..1] of TStr12 absolute HostBuf2;
  NodeArea2Buffer: array[0..1] of TStr45 absolute NodeArea2;
  Slot101: array[0..1] of record v: byte; f: array[1..25] of byte end absolute UserBuf14;
  UserArea12Buffer: array[0..1] of TStr25 absolute UserArea12;
  CallNumValue: byte absolute CallNum;
  UIFlag38View: TStr8 absolute UIFlag38;
  StarFlag24View: TStr79 absolute StarFlag24;
  EmsiFlag6Word: word absolute EmsiFlag6;
  ImpoFlag8Text: string absolute ImpoFlag8;
  UIFlag41Buffer: array[0..1] of byte absolute UIFlag41;
  UIFlag41Text: string absolute UIFlag41;
  NodeFlag10View: TStr79 absolute NodeFlag10;
  NodeArea3Value: byte absolute NodeArea3;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  FidoFlag30Word: word absolute FidoFlag30;
  FidoFlag30View: TByteArray8 absolute FidoFlag30;
  UIAddr3View: TCallBack3 absolute UIAddr3;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Read the system date. }
procedure DialerReadDateFile(Arg: string; Arg2: string);
var
  Buf194: array[1..2] of byte;
  Num6: word absolute Buf194;
  Buf195: array[1..2] of byte;
  Num7: word absolute Buf195;
  Buf196: array[1..2] of byte;
  Num8: word absolute Buf196;
  Buf197: array[1..2] of byte;
  Num9: word absolute Buf197;
  Buf198: array[1..256] of byte;
  Buf199: array[0..1] of byte absolute Buf198;
  Temp: string absolute Buf198;
begin
  DialTotal4 := 0;
  DialTotal2 := 0;
  if (FidoFlag12<>0) and (Slot69[DialFlag22].v<>0) then begin
    if TermUtilAssignFile(HostBuf2Buffer[DialFlag22])<>0 then begin
      UIFlag41Text := TrimChars(Arg, [32, 45]);
      CallNum := UIFlag41;
      while (CallNum>0) and (UIFlag41Buffer[CallNum]<>32) and (UIFlag41Buffer[CallNum] in [48..57]) do begin
        dec(CallNum);
      end;
      delete(UIFlag41Text, 1, CallNum);
      UIFlag41Text := UIFlag41Text+TrimChars(Arg2, [32, 45]);
      FidoFlag25 := 0;
      FileFlag32 := MenuFmtReadDate2;
      if FileFlag32=0 then begin
        FileFlag32 := 7;
      end;
      while ((byte(eof(PhonStream)))=0) and (FidoFlag25=0) do begin
        readln(PhonStream, ImpoFlag8Text);
        ImpoFlag8Text := UpperString(ImpoFlag8Text);
        if (ImpoFlag8<>0) and (ImpoFlag9<>37) and (WordAt(ImpoFlag8Text, 4)<>'') and (((pos(TrimChars(ReplaceChars(
WordAt(ImpoFlag8Text, 1), [95], 32), [32, 45]), UIFlag41Text))=1) or (WordAt(ImpoFlag8Text, 1)='ALL')) then begin
          Temp := WordAt(ImpoFlag8Text, 2);
          getdate(Num6, Num7, Num8, Num9);                              { Read the system date. }
          if (Buf199[FileFlag32] in [88, 120]) or ((copy(Temp, 1, 3)='DT:') and (Num8=(LeadingNumber(copy(Temp,
4, 2)))) and (Num7=(LeadingNumber(copy(Temp, 6, 2))))) then begin
            Temp := WordAt(ImpoFlag8Text, 3);
            EmsiFlag6Word := ((LeadingNumber(copy(Temp, 1, 2))) * 60) + (LeadingNumber(copy(Temp, 4, 2)));
            DialNum11 := ((LeadingNumber(copy(Temp, 7, 2))) * 60) + (LeadingNumber(copy(Temp, 10, 2)));
            if EmsiFlag6Word>DialNum11 then begin
              DialNum11 := DialNum11 + 1440;
            end;
            if MenuFmtReadTime4<EmsiFlag6Word then begin
              PhonNum3 := MenuFmtReadTime4 + 1440;
            end else begin
              PhonNum3 := MenuFmtReadTime4;
            end;
            if (PhonNum3>=EmsiFlag6Word) and (PhonNum3<=DialNum11) then begin
              DialTotal4 := LeadingNumber(WordAt(ImpoFlag8Text, 4));
              DialTotal2 := LeadingNumber(WordAt(ImpoFlag8Text, 5));
              DialTotal3 := LeadingNumber(WordAt(ImpoFlag8Text, 6));
              ImpoFlag8Text := 'Costs ';
              if DialTotal2<>0 then begin
                ImpoFlag8Text := ImpoFlag8Text+', start '+CallArea+' '+StrUtilDeleteText4(DialTotal2)+' ';
              end;
              if CostNum=0 then begin
                ImpoFlag8Text := ImpoFlag8Text+CallArea+' '+StrUtilDeleteText4(DialTotal4)+' / minute';
              end else begin
                ImpoFlag8Text := ImpoFlag8Text+' Period '+LongStr(DialTotal4)+' seconds / '+StrUtilDeleteText4(CostNum);
              end;
              UIFlag41Text := ImpoFlag8Text;
              if FidoFlag13<>0 then begin
                ShowErrorMessage(ImpoFlag8Text, 1);
              end;
              FidoFlag25 := 1;
            end;
          end;
        end;
      end;
      close(PhonStream);
      FidoNum3 := ioresult;
      if FidoFlag25=0 then begin
        ShowErrorMessage('Unknown cost', 1);
      end;
    end else begin
      ShowErrorMessage('Cost file not found', 1);
    end;
    ScanWinPick2;
  end;
  if GetApCom3(EngTotal)<>0 then begin
    SetTermUtil10;
  end;
end;
{ Fold the text to upper case. }
procedure UpperDialer2(Arg: word);
begin
  if (DialFlag23=0) and (ConfTotal5<>DialTotal6) and ((DialTotal6=1200) or (DialTotal6=2400) or (DialTotal6=4800) or (
  DialTotal6=9600) or (
DialTotal6=19200)) then begin
    UpperTermEngDial(ModeArea11, 0);
    ConfTotal5 := DialTotal6;
    ReportTermEngAddress(1);
    UpperTermEngDial(ModeArea12, 0);
  end;
  XferFlag21 := POctetAt191(DialTotalBuffer[Arg])^.v;
  PWordAt223(DialTotalBuffer[Arg])^.v := UtilNum3;
  PWordAt225(DialTotalBuffer[Arg])^.v := MenuFmtReadTime4;
  EmsiFlag8 := POctetAt190(DialTotalBuffer[Arg])^.v;
  EmsiFlag7 := 0;
  PWordAt02(DialTotalBuffer[Arg])^ := 0;
  if (SetuFlag57<>0) and ((POctetAt2(DialTotalBuffer[Arg])^.v)>5) then begin
    for CallNum := 1 to PhonPosn do begin
      if (pos(UpperString(copy(PText255At2(DialTotalBuffer[Arg])^.v, 1, 6)), UpperString(PText255At2(
  DialTotalBuffer[CallNum])^.v)))<>0 then
begin
        PWordAt02(DialTotalBuffer[CallNum])^ := 0;
      end;
    end;
  end;
  EngFlag37 := 0;
  EngFlag38 := 0;
  KeysFlag27 := 0;
  KeysFlag23 := KeysFlag17;
  KeysPosn := Arg;
  if StarFlag26<>(POctetAt75(DialTotalBuffer[Arg])^.v) then begin
    StarFlag26 := POctetAt75(DialTotalBuffer[Arg])^.v;
    ReportTermUtil(POctetAt75(DialTotalBuffer[Arg])^.v);
    if (POctetAt66(DialTotalBuffer[Arg])^.v)=0 then begin
      TermUtilAssignFile4(InfoBuf9Buffer[StarFlag26]);
    end;
  end;
  if (POctetAt66(DialTotalBuffer[Arg])^.v)<>0 then begin
    TermUtilAssignFile4(PText255At66(DialTotalBuffer[Arg])^.v);
  end;
  KeysFlag16 := POctetAt107(DialTotalBuffer[Arg])^.v;
  EmulFlag21 := POctetAt221(DialTotalBuffer[Arg])^.v;
  EngFlag33 := POctetAt219(DialTotalBuffer[Arg])^.v;
  TranArea2 := PText255At192(DialTotalBuffer[Arg])^.v;
  TermEngReadBlock3;
  if (POctetAt210(DialTotalBuffer[Arg])^.v)<>0 then begin
    SmarArea := PText255At210(DialTotalBuffer[Arg])^.v;
  end;
  DialerReadDateFile(DialArea29Buffer[POctetAt77(DialTotalBuffer[Arg])^.v], PText255At33(DialTotalBuffer[Arg])^.v);
  if UtilFlag24<>0 then begin
    TermUtilAssignFileCapture(0);
  end;
  if (POctetAt201(DialTotalBuffer[Arg])^.v)<>0 then begin
    UtilArea12 := PText255At201(DialTotalBuffer[Arg])^.v;
    if KeysFlag22<>0 then begin
      TermUtilAssignFileCapture(0);
    end;
  end else begin
    UtilArea12 := SetuArea10;
  end;
end;
{ Set the dialling state. }
procedure SetDialer(Arg: byte; Arg2: byte);
var
  Val: byte;
  Val2: byte absolute Val;
begin
  if Arg<>255 then begin
    if Arg=0 then begin
      Val2 := ImpoFlag;
    end else begin
      Val2 := Arg;
    end;
    if XferFlag22<>Val2 then begin
      RunTermEng7;
      SetTermEng9(Val2);
      ReportTermEngAddress(1);
      if Arg2<>0 then begin
        ReportDialogsCarrier3(0, ModeFlag8);
        WaitTicks(150);
      end;
      TermEngClearBuffer;
    end else begin
      SetTermEng9(Val2);
      ReportTermEngAddress(1);
    end;
    DialTotal6 := ConfTotal5;
  end;
end;
{ Mark the start of the interval. }
procedure ConfirmDialerSystem(Arg: word);
var
  Buf200: array[1..80] of byte;
  Temp2: TStr79 absolute Buf200;
  Val3: byte;
  Val4: byte absolute Val3;
begin
  KeysFlag13 := 0;
  SetDialer(POctetAt58(DialTotalBuffer[Arg])^.v, 1);
  EngFlag11 := 0;
  RunTermEng6(DialFlag17, DialFlag18);
  Val4 := 1;
  if (HostTotal2>0) and (EngTotal2>HostTotal2) then begin
    TimeTermUtil4('Maximum costs was exceeded, you have used '+StrUtilDeleteText4(EngTotal2), 40, 1);
    if ConfirmChoice('Reset costs used today ?', 0, 0)<>0 then begin
      EngTotal2 := 0;
    end;
    Val4 := ConfirmChoice('Would you like spend more money anyway ?', 0, 0);
  end;
  CallNum := PWordAt103(DialTotalBuffer[Arg])^.v;
  SetuNum4 := PWordAt105(DialTotalBuffer[Arg])^.v;
  if CallNum>SetuNum4 then begin
    SetuNum4 := SetuNum4 + 1440;
  end;
  PhonNum3 := MenuFmtReadTime4;
  if PhonNum3<CallNum then begin
    PhonNum3 := PhonNum3 + 1440;
  end;
  if (PhonNum3>SetuNum4) or (PhonNum3<CallNum) then begin
    Val4 := ConfirmChoice('System is closed or person not available, call anyway', 0, 0);
    if Val4=0 then begin
      if DialPosn<=0 then begin
        LastKey := 27;
      end else begin
        PWordAt02(DialTotalBuffer[Arg])^ := 0;
        dec(DialPosn);
        if DialPosn=0 then begin
          LastKey := 27;
        end else begin
          LastKey := 32;
        end;
      end;
    end;
  end;
  if Val4<>0 then begin
    Temp2 := DialArea29Buffer[POctetAt77(DialTotalBuffer[Arg])^.v]+PText255At33(DialTotalBuffer[Arg])^.v+
  ConfBuf7Buffer[POctetAt76(
DialTotalBuffer[Arg])^.v];
    WaitTicks(12);
    TermEngClearBuffer;
    WaitTicks(12);
    UpperTermEngDial(Temp2, 0);
  end;
  StartClock(1);                                                        { Mark the start of the interval. }
end;
{ Mark the start of the interval. }
procedure TimeDialer(Arg: word);
begin
  FidoFlag25 := 0;
  while FidoFlag25=0 do begin
    StartClock(6);
    UserFlag50 := SetuFlag10;
    while (TermEngCopyData(HostFlag39)<>0) and (ElapsedSecs(6)<4) do begin
      {$I+}write(output, chr(HostFlag39)); {$I-}
    end;
    SetuNum4 := pos(DialArea29, UpperString(KeysFlag10Text));
    if SetuNum4<>0 then begin
      PhonNum3 := SetuNum4;
      while (PhonNum3<256) and (KeysFlag10Buffer[PhonNum3]<>13) do begin
        inc(PhonNum3);
      end;
      if (PhonNum3<256) and (KeysFlag10Buffer[PhonNum3]=13) then begin
        StarFlag24View := copy(KeysFlag10Text, SetuNum4, PhonNum3 - SetuNum4);
        PhonNum3 := 21;
        while (PhonNum3>=1) and (FidoFlag25=0) do begin
          if (pos(LongStr(ConfTotal2Buffer[PhonNum3]), StarFlag24View))<>0 then begin
            DialTotal6 := ConfTotal2Buffer[PhonNum3];
            if SetuFlag40<>0 then begin
              PLongAt59(DialTotalBuffer[Arg])^.v := DialTotal6;
            end;
            FidoFlag25 := 1;
          end;
          dec(PhonNum3);
        end;
        FidoFlag25 := 1;
        if DialTotal6=0 then begin
          DialTotal6 := ConfTotal5;
          FidoFlag25 := 1;
        end;
      end;
    end;
    if ElapsedSecs(7)>=3 then begin
      FidoFlag25 := 1;
    end;
  end;
end;
{ Call the dialling state. }
procedure RunDialer(Arg: word);
var
  Val5: array[1..2] of byte;
  Num10: word absolute Val5;
  Buf201: array[1..2] of byte;
  Val6: byte absolute Buf201;
  Num11: word absolute Buf201;
  Buf202: array[1..2] of byte;
  Val7: byte absolute Buf202;
  Num12: word absolute Buf202;
  Buf203: array[1..2] of byte;
  Num13: word absolute Buf203;
  Buf204: array[1..2] of byte;
  Num14: word absolute Buf204;
  Val8: byte;
  Val9: byte absolute Val8;
  Val10: byte;
  Val11: byte absolute Val10;
  Buf205: array[1..2] of byte;
  Num15: word absolute Buf205;
  Val12: byte;
  Val13: byte absolute Val12;
  { Window for AutoDialer. }
  procedure ShowDialerCarrier;
  var
    Buf206: array[1..2] of byte;
    Num16: word absolute Buf206;
  begin
    UserFlag50 := SetuFlag10;
    if DialPosn<=0 then begin
      Num16 := 1;
    end else begin
      Num16 := DialPosn;
    end;
    WriteAt(57, 1, NumberField(Num16, 3));
    WriteAt(47, 2, LongStr(Num13));
    WriteAt(17, 2, MenuFmtReadDate+' '+MenuFmtReadTime3);
    WriteAt(17, 4, PadRight(PText255At2(DialTotalBuffer[Num10])^.v, 30));
    WriteAt(17, 5, PadRight(UserBuf5Buffer[POctetAt107(DialTotalBuffer[Num10])^.v], 30));
    WriteAt(17, 6, PadRight(PText255At33(DialTotalBuffer[Num10])^.v, 25));
    WriteAt(17, 7, PadRight(PText255At108(DialTotalBuffer[Num10])^.v, 40));
    WriteAt(17, 8, PadRight(PText255At149(DialTotalBuffer[Num10])^.v, 40));
    if (POctetAt78(DialTotalBuffer[Num10])^.v)<>0 then begin
      ImpoFlag8Text := GetTermUtil4(PText255At78(DialTotalBuffer[Num10])^.v);
    end else begin
      ImpoFlag8Text := 'Default user password ('+GetTermUtil4(UserBuf7Buffer[POctetAt107(DialTotalBuffer[Num10])^.v])+')';
    end;
    WriteAt(17, 9, PadRight(ImpoFlag8Text, 50));
    WriteAt(34, 10, NumberField(PWordAt227(DialTotalBuffer[Num10])^.v, 5));
    WriteAt(62, 10, NumberField(PLongAt59(DialTotalBuffer[Num10])^.v, 6));
    WriteAt(31, 11, NumberField(PLongAt237(DialTotalBuffer[Num10])^.v, 8));
    WriteAt(60, 11, NumberField(PLongAt233(DialTotalBuffer[Num10])^.v, 8));
    WriteAt(30, 12, PadTermEng(PLongAt229(DialTotalBuffer[Num10])^.v));
    WriteAt(60, 12, StrUtilDeleteText4(PLongAt241(DialTotalBuffer[Num10])^.v));
    ProcessWindows2(2, 18, 78, ScreenRows - 3, SetuFlag10, 32);
    MoveCursor(1, 1);
  end;
begin
  if SetuFlag60<>0 then begin
    PhoneIOWriteBlockPhonebook(1);
  end;
  SetTermEng(0);
  FidoFlag25 := 1;
  if (GetApCom3(EngTotal)<>0) or (DialFlag7<>0) then begin
    FidoFlag25 := ConfirmChoice('Carrier Detect is high, hangup ?', 0, 0);
    if FidoFlag25<>0 then begin
      ReportDialogsCarrier2(0);
      FlushInBuffer(EngTotal);
      WaitTicks(25);
    end else begin
      ShowErrorMessage('Can''t call while carrier detected, aborting', 1);
    end;
  end;
  if FidoFlag25<>0 then begin
    SetHelpTopic('PHONEBOO.HLP', '^hD^n');                              { Select help for this screen. }
    DialFlag7 := 0;
    DialFlag8 := GetApCom3(EngTotal);
    Val11 := EngFlag33;
    EngFlag33 := 0;
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, ScreenRows - 1, ConfFlag30, UserFlag9, 3, 0, HostFlag27,
  ' AutoDialer ');
    RunWindows4;
    UserFlag50 := ConfFlag30;
    WriteAt(0, 3, 'У'+RepeatChar(196, 78)+'Д');
    WriteAt(0, 15, 'У'+RepeatChar(196, 78)+'Д');
    WriteAt(0, 17, 'У'+RepeatChar(196, 78)+'Д');
    WriteAt(15, 0, chr(UserFlag3));
    for Num11 := 1 to 14 do begin
      WriteAt(15, Val6, 'Г');
    end;
    WriteAt(15, 3, 'Х');
    WriteAt(15, 15, 'С');
    WriteAt(70, ScreenRows - 2, chr(HelpFlag3)+' Modem '+chr(HelpFlag2));
    ColourRect(71, ScreenRows - 2, 77, ScreenRows - 2, HostFlag27);
    WriteAt(1, ScreenRows - 2, chr(HelpFlag3)+' Alt-J DOS '+chr(HelpFlag2));
    ColourRect(2, ScreenRows - 2, 12, ScreenRows - 2, HostFlag27);
    UserFlag50 := UserFlag9;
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
    WriteAt(17, 12, 'Time used                 Costs      '+CallArea);
    WriteAt(2, 13, 'Last attempt');
    WriteAt(2, 14, 'Next system');
    WriteAt(2, 16, 'Add 15 sec.  Untag  Edit  Retry  Space=cycle');
    PutCellAttr(2, 16, FileFlag14);
    PutCellAttr(15, 16, FileFlag14);
    PutCellAttr(22, 16, FileFlag14);
    PutCellAttr(28, 16, FileFlag14);
    ColourRect(35, 16, 39, 16, FileFlag14);
    if DialFlag16<>0 then begin
      WriteAt(48, 16, 'ESC=abort  Return=hangup/abort');
      ColourRect(48, 16, 50, 16, FileFlag14);
      ColourRect(59, 16, 64, 16, FileFlag14);
    end else begin
      WriteAt(48, 16, 'Return=abort  ESC=hangup/abort');
      ColourRect(48, 16, 53, 16, FileFlag14);
      ColourRect(62, 16, 64, 16, FileFlag14);
    end;
    UserFlag50 := SetuFlag10;
    WriteAt(17, 1, MenuFmtReadDate+' '+MenuFmtReadTime3);
    Num13 := 0;
    StartClock(5);                                                      { Mark the start of the interval. }
    if Arg=0 then begin
      Num14 := 0;
      DialPosn := -1;
    end else begin
      DialPosn := 0;
      for Num11 := 1 to PhonPosn do begin
        if ((PWordAt02(DialTotalBuffer[Num11])^)<>0) and ((POctetAt33(DialTotalBuffer[Num11])^.v)<>0) then begin
          inc(DialPosn);
        end;
      end;
      if DialPosn=0 then begin
        Num14 := PhonPosn2;
        DialPosn := -1;
      end else begin
        Num14 := 1;
        while ((PWordAt02(DialTotalBuffer[Num14])^)=0) or ((POctetAt33(DialTotalBuffer[Num14])^.v)=0) do begin
          inc(Num14);
        end;
      end;
    end;
    TermEngClearBuffer;
    UpperTermEngDial(DialArea30, 0);
    TermEngClearBuffer;
    repeat
      LastKey := 0;
      Num15 := DialNum9;
      Val13 := 0;
      Num10 := Num14;
      StartClock(8);                                                    { Mark the start of the interval. }
      inc(Num13);
      ShowDialerCarrier;
      ConfirmDialerSystem(Num10);
      if DialPosn>0 then begin
        inc(Num14);
        while (((PWordAt02(DialTotalBuffer[Num14])^)=0) or ((POctetAt33(DialTotalBuffer[Num14])^.v)=0)) and (Num14<=
  PhonPosn) do begin
          inc(Num14);
        end;
        if Num14>PhonPosn then begin
          Num14 := 1;
          while ((PWordAt02(DialTotalBuffer[Num14])^)=0) or ((POctetAt33(DialTotalBuffer[Num14])^.v)=0) do begin
            inc(Num14);
          end;
          if DialNum10>0 then begin
            Val13 := 1;
          end;
        end;
        if Num14<=PhonPosn then begin
          WriteAt(17, 14, PadRight(PText255At2(DialTotalBuffer[Num14])^.v, 30));
        end;
      end else begin
        Val13 := 1;
      end;
      WriteColourAt(54, 2, UserFlag9, 'Aborting in');
      Val9 := 0;
      while (Num15>ElapsedSecs(8)) and (DialFlag8=0) and (Val9=0) and (LastKey=0) do begin
        if KeyReady<>0 then begin
          LastKey := ReadKeyCode;
          case LastKey of
            315: begin
              ShowContextHelp;
            end;
            292: begin
              ShellInDirectory(SetuArea3);
            end;
            65, 97: begin
              if Num15<300 then begin
                inc(Num15, 15);
              end;
              LastKey := 0;
            end;
            69, 101: begin
              PhoneBkUpdate(Num10, 0);
              ShowDialerCarrier;
            end;
            85, 117: begin
              if DialPosn>1 then begin
                PWordAt02(DialTotalBuffer[Num10])^ := 0;
                LastKey := 32;
                dec(DialPosn);
                if DialPosn=0 then begin
                  Num14 := PhonPosn2;
                end;
              end else begin
                if DialPosn=1 then begin
                  PWordAt02(DialTotalBuffer[Num10])^ := 0;
                  LastKey := 27;
                end else begin
                  LastKey := 0;
                end;
              end;
            end;
            82, 114: begin
              Num14 := Num10;
              LastKey := 32;
            end;
            32, 13, 27: begin
            end;
            else begin
              LastKey := 0;
            end;
          end;
        end;
        WriteColourAt(66, 2, FileFlag14, NumberField(Num15 - ElapsedSecs(8), 3));
        if (DialFlag8=0) and (UIAddr3View(EngTotal)<>0) then begin
          UserFlag50 := SetuFlag10;
          Num11 := CursorCol;
          Num12 := CursorRow;
          SetWindow(CentreCol - 37, 19, CentreCol + 38, ScreenRows - 2);
          MoveCursor(Val6, Val7);
          StartClock(7);                                                { Mark the start of the interval. }
          while (UIAddr3View(EngTotal)<>0) and (ElapsedSecs(7)<2) and (KeyReady=0) do begin
            while TermEngCopyData(HostFlag39)<>0 do begin
              {$I+}write(output, chr(HostFlag39)); {$I-}
            end;
            WaitTicks(1);
          end;
          if ((pos(DialArea29, UpperString(KeysFlag10Text)))<>0) and (GetApCom3(EngTotal)<>0) then begin
            DialFlag8 := 1;
            WaitTicks(25);
          end;
          if DialFlag8=0 then begin
            for Num11 := 1 to 4 do begin
              if (Slot115[Num11].v<>0) and ((pos(FidoBuf2Buffer[Num11], UpperString(KeysFlag10Text)))<>0) then begin
                Val9 := Val6;
                if (DialFlag14<>0) and (DialPosn=(-1)) then begin
                  ShowErrorMessage(FidoBuf2Buffer[Val9], 1);
                  LastKey := 4095;
                end;
              end;
            end;
            if (pos(TermUtilFindText(ModeArea9), UpperString(KeysFlag10Text)))<>0 then begin
              LastKey := 13;
            end;
          end;
        end;
        RunTermEng6(DialFlag17, DialFlag18);
        RunTaskEnv2;
      end;
      if DialFlag8<>0 then begin
        if HostFlag32=0 then begin
          StartClock(1);                                                { Mark the start of the interval. }
        end;
        UserFlag50 := FileFlag14;
        WriteAt(17, 13, PadRight('Got carrier, determining connect speed', 61));
        StartClock(7);
        TimeDialer(Num10);
        inc(DialTotal2, DialTotal3);
        DialTotal3 := 0;
        if SetuFlag44<>0 then begin
          OpenWindow(CentreCol - 39, 1, CentreCol + 40, 16, ConfFlag30, UserFlag9, 0, 0, HostFlag27, '');
          UserFlag50 := UserFlag9;
          WriteAt(4, 3, '                       м                      мммм                       ');
          WriteAt(4, 4, '  мллллллм   мллллллм лллм   ллл ллм    лллоллллллл  мллллллмплллллллллм ');
          WriteAt(4, 5, ' лллп  пллл лллп  плллоллллм лллнллллм  лллоллп     лллп  пллнппплллпппп ');
          WriteAt(4, 6, ' ллл       оллн   оллнлллпллмоллнллллллмоллоллмммл оллн          лллн    ');
          WriteAt(4, 7, ' оллн    ммоллн   оллнллн плллллнллл плллллолллпп  оллн    мм   оллл     ');
          WriteAt(4, 8, '  лллмммлллнлллмммллл ллн   плллнллн   плллолллм мл лллмммллл   оллл     ');
          WriteAt(4, 9, '   плллллп  пллллллп  ллл    олл лл     олл ллллллл  плллллп     ллн     ');
          if SetuFlag27<>0 then begin
            ShowTermUtilTransfer(1);
          end;
          ScanMenuFmt(100);
          CloseWindow;
        end else begin
          if SetuFlag27<>0 then begin
            ShowTermUtilTransfer(1);
          end;
        end;
        LastKey := 4094;
      end;
      if (DialFlag8=0) and (LastKey=0) then begin
        UserFlag50 := FileFlag14;
        if Val9=0 then begin
          WriteAt(17, 13, PadRight('Time elapsed without connection', 61));
        end else begin
          WriteAt(17, 13, PadRight(FidoBuf2Buffer[Val9], 61));
        end;
        UpperTermEngDial(DialArea30, 0);
      end;
      if LastKey=32 then begin
        UpperTermEngDial(DialArea30, 0);
        WriteColourAt(17, 13, FileFlag14, PadRight('Skipped', 61));
      end;
      if ((DialFlag16<>0) and (LastKey=13)) or ((DialFlag16=0) and (LastKey=27)) then begin
        WriteColourAt(17, 13, FileFlag14, PadRight('Hanging up', 61));
        UpperTermEngDial(DialArea30, 0);
        WaitTicks(25);
        ReportDialogsCarrier2(0);
        if DialFlag14<>0 then begin
          LastKey := 4095;
        end else begin
          LastKey := 4093;
        end;
      end;
      if (Val13=0) and (DialFlag8=0) and ((LastKey=0) or (LastKey=32)) then begin
        WriteColourAt(54, 2, UserFlag9, 'Delaying in');
        StartClock(8);                                                  { Mark the start of the interval. }
        while (FidoNum>ElapsedSecs(8)) and (KeyReady=0) do begin
          UserFlag50 := FileFlag14;
          WriteAt(65, 2, NumberField(FidoNum - ElapsedSecs(8), 4));
          RunTaskEnv2;
        end;
        if KeyReady<>0 then begin
          LastKey := ReadKeyCode;
          if LastKey=292 then begin
            ShellInDirectory(SetuArea3);
          end else begin
            if (LastKey=27) or (LastKey=13) then begin
              LastKey := 4093;
            end;
          end;
        end;
      end;
      if (Val13<>0) and (LastKey<4093) and (LastKey<>27) and (LastKey<>13) then begin
        WriteColourAt(54, 2, UserFlag9, 'Pausing for');
        StartClock(8);
        while (DialNum10>ElapsedSecs(8)) and (KeyReady=0) do begin
          WriteColourAt(66, 2, FileFlag14, NumberField(DialNum10 - ElapsedSecs(8), 3));
          RunTermEng6(DialFlag17, DialFlag18);
          RunTaskEnv2;
        end;
        if KeyReady<>0 then begin
          LastKey := ReadKeyCode;
        end;
        if LastKey=27 then begin
          LastKey := 4094;
        end;
      end;
    until (DialFlag8<>0) or (LastKey=27) or (LastKey=13) or (LastKey=301) or (LastKey>=4093) or (LastKey=4094);
    if (DialFlag8<>0) or (LastKey=27) or (LastKey=13) then begin
      UpperDialer2(Num10);
    end;
    CloseWindow;
    EngFlag33 := Val11;
  end;
  SetTermEng(1);
end;
{ Window for Voice call. }
procedure ShowDialerCall(Arg: word);
var
  Val: byte;
  Val2: byte absolute Val;
  Buf201: array[1..3] of byte;
  Num11: word absolute Buf201;
  Buf202: array[1..2] of byte;
  Num12: word absolute Buf202;
  Val14: byte;
  Val15: byte absolute Val14;
begin
  if EngFlag33<>0 then begin
    Val2 := 1;
    EngFlag33 := 0;
  end else begin
    Val2 := 0;
  end;
  OpenWindow(CentreCol - 30, 4, CentreCol + 30, 19, ConfFlag30, UserFlag9, 3, 2, HostFlag27, ' Voice call ');
  RunWindows4;
  if Arg=0 then begin
    Num11 := 0;
  end else begin
    Num11 := PhonPosn2;
  end;
  WriteColourAt(0, 9, ConfFlag30, 'У'+RepeatChar(196, 59)+'Д');
  WriteAt(12, 0, chr(UserFlag3));
  ProcessWindows(12, 1, 12, 8, 179);
  WriteAt(12, 9, 'С');
  WriteColourAt(2, 1, UserFlag9, 'Human');
  WriteAt(2, 2, 'Number');
  WriteAt(2, 3, 'Time');
  WriteAt(2, 4, 'Time used');
  WriteAt(2, 5, CallArea);
  WriteAt(2, 6, HostArea5);
  WriteAt(2, 7, 'Comments');
  EmsiFlag7 := 0;
  WriteAt(7, 11, 'Pick up phone then press space. Esc to abort');
  ColourRect(39, 11, 41, 11, FileFlag14);
  WriteColourAt(14, 1, SetuFlag10, PText255At2(DialTotalBuffer[Num11])^.v);
  WriteAt(14, 2, PText255At33(DialTotalBuffer[Num11])^.v);
  WriteAt(14, 7, PText255At108(DialTotalBuffer[Num11])^.v);
  WriteAt(14, 8, PText255At149(DialTotalBuffer[Num11])^.v);
  Num12 := DialNum9;
  repeat
    WriteColourAt(7, 13, UserFlag9, '(A)dd time, Timeout in     seconds');
    PutCellAttr(8, 13, FileFlag14);
    if StarFlag5<>1 then begin
      ConfirmDialerSystem(Num11);
    end;
    FlushInBuffer(EngTotal);
    TermEngClearBuffer;
    StartClock(8);                                                      { Mark the start of the interval. }
    Num12 := DialNum9;
    LastKey := 0;
    Val15 := 0;
    while (Num12>ElapsedSecs(8)) and (Val15=0) and (LastKey=0) do begin
      if KeyReady<>0 then begin
        LastKey := ReadKeyCode;
        case LastKey of
          292: begin
            ShellInDirectory(SetuArea3);
          end;
          65, 97: begin
            if Num12<300 then begin
              inc(Num12, 15);
            end;
            LastKey := 0;
          end;
        end;
      end;
      WriteColourAt(30, 13, FileFlag14, NumberField(Num12 - ElapsedSecs(8), 3));
      StartClock(7);
      while (UIAddr3View(EngTotal)<>0) and (ElapsedSecs(7)<2) and (KeyReady=0) do begin
        while (TermEngCopyData(HostFlag39)<>0) and (ElapsedSecs(7)<3) do begin
          RunTaskEnv2;
        end;
        WaitTicks(1);
      end;
      if (pos(DialArea29, UpperString(KeysFlag10Text)))<>0 then begin
        ShowErrorMessage(DialArea29, 1);
        Val15 := 255;
      end else begin
        for CallNum := 1 to 4 do begin
          if (Slot115[CallNum].v<>0) and ((pos(FidoBuf2Buffer[CallNum], UpperString(KeysFlag10Text)))<>0) then begin
            Val15 := CallNumValue;
            ShowErrorMessage(FidoBuf2Buffer[CallNum], 1);
          end;
        end;
      end;
      RunTermEng6(DialFlag17, DialFlag18);
    end;
    if Val15<>255 then begin
      UpperTermEngDial(DialArea30, 0);
    end;
    if (LastKey<>32) and (LastKey<>27) then begin
      WriteColourAt(7, 13, UserFlag9, PadRight('Delaying in     seconds', 40));
      StartClock(8);                                                    { Mark the start of the interval. }
      while (DialNum10>ElapsedSecs(8)) and (KeyReady=0) do begin
        WriteColourAt(19, 13, FileFlag14, NumberField(DialNum10 - ElapsedSecs(8), 3));
      end;
      LastKey := 0;
      if KeyReady<>0 then begin
        LastKey := ReadKeyCode;
      end;
      if LastKey<>27 then begin
        LastKey := 0;
      end;
    end;
  until (LastKey=27) or (LastKey=32);
  WriteColourAt(7, 13, UserFlag9, RepeatChar(32, 40));
  if LastKey<>27 then begin
    inc(DialTotal2, DialTotal3);
    DialTotal3 := 0;
    RunTermEng3('Voice call  : '+PText255At2(DialTotalBuffer[Num11])^.v+', '+PText255At33(DialTotalBuffer[Num11])^.v);
    WriteAt(7, 11, PadRight('Esc         Stop voice call', 48));
    WriteAt(7, 13, 'Return      Continue in Terminate');
    ColourRect(7, 11, 14, 13, FileFlag14);
    UpperDialer2(Num11);
    EmsiFlag8 := 0;
    UIFlag38 := 0;
    EngFlag37 := 0;
    EngFlag38 := 0;
    DialFlag7 := 1;
    SetuNum4 := 0;
    while (SetuNum4<>27) and (SetuNum4<>13) and (DialFlag7<>0) do begin
      if UIFlag38View<>MenuFmtReadTime3 then begin
        DialFlag8 := 1;
        RunTermEng6(DialFlag17, DialFlag18);
        DialFlag8 := 0;
        UserFlag50 := SetuFlag10;
        WriteAt(14, 3, MenuFmtReadTime3);
        WriteAt(14, 4, GetMenuFmt(1));
        UtilTotal := (GetTermEng4(ElapsedSecs(1))) + DialTotal2;
        if (HostTotal>0) and (UtilTotal>=HostTotal) then begin
          UserFlag50 := SetuFlag10 or 128;
        end else begin
          UserFlag50 := SetuFlag10;
        end;
        WriteAt(14, 5, StrUtilDeleteText4(UtilTotal));
        if HostTotal3<>0 then begin
          WriteAt(14, 6, StrUtilDeleteText4((UtilTotal * HostTotal3) div 1000));
        end;
        UIFlag38View := MenuFmtReadTime3;
      end;
      RunTaskEnv2;
      if KeyReady<>0 then begin
        SetuNum4 := ReadKeyCode;
        if StarFlag5=1 then begin
          ShowDialogsConfiguration;
          SetuNum4 := 27;
        end;
        case SetuNum4 of
          27: begin
            ReportDialogsCarrier2(1);
            if FidoFlag14<>0 then begin
              TimeTermUtil4('You used '+CallArea+' '+StrUtilDeleteText4(UtilTotal), 30, 1);
            end;
            KeysPosn := Num11;
            PadTermUtilTime(1, 0);
            inc(PWordAt227(DialTotalBuffer[Num11])^.v);
            if DialFlag14<>0 then begin
              LastKey := 4095;
            end;
          end;
          13: begin
            TimeTermUtil4('Press Alt-H to stop voice call and update costs', 61, 1);
          end;
        end;
      end;
    end;
    if SetuNum4<>13 then begin
      DialFlag7 := 0;
    end;
  end;
  CloseWindow;
  if Val2<>0 then begin
    EngFlag33 := 1;
  end;
  EmsiFlag7 := 0;
end;
{ Window for Manual dialing. }
procedure DialerFindFileNumber(Arg: byte);
var
  Val: byte;
  Val2: byte absolute Val;
  Val5: byte;
  Val16: byte absolute Val5;
begin
  OpenWindow(CentreCol - 35, 5, CentreCol + 35, 13, ConfFlag30, UserFlag9, 3, 2, HostFlag27, ' Manual dialing ');
  UserFlag50 := ConfFlag30;
  for CallNum := 1 to 7 do begin
    WriteAt(21, CallNumValue, 'Г');
  end;
  WriteAt(21, 0, chr(UserFlag3));
  WriteAt(21, 8, chr(UserFlag4));
  WriteColourAt(2, 1, UserFlag9, 'Dial modem number');
  WriteAt(2, 2, 'Dial voice number');
  WriteAt(2, 3, 'Search nodelist');
  WriteAt(2, 4, 'Nodelist 1');
  WriteAt(2, 5, 'Nodelist 2');
  WriteAt(2, 6, 'Nodelist 3');
  WriteAt(2, 7, 'Edit manual record');
  WriteColourAt(23, 1, SetuFlag10, PText255At33(DialTotal)^.v);
  WriteAt(23, 2, PText255At33(DialTotal)^.v);
  for CallNum := 1 to 3 do begin
    WriteAt(23, CallNum + 3, NodeArea2Buffer[CallNum]);
  end;
  POctetAt2(DialTotal)^.v := 0;
  PLongAt241(DialTotal)^.v := CallTotal2;
  ProtFlag40 := 1;
  NodeFlag10 := 0;
  NodeArea3Value := 0;
  POctetAt77(DialTotal)^.v := 1;
  repeat
    SetHelpTopic('PHONEBOO.HLP', '^hM^n');                              { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, 7, ProtFlag40, ConfFlag31, 1, 20, 0);
    if LastKey=13 then begin
      case ProtFlag40 of
        1..2: begin
          SetuNum4 := GetTermEng3(23, ProtFlag40, 25, PText24At33(DialTotal)^.v);
          LastKey := 0;
          if (SetuNum4<>27) and ((POctetAt33(DialTotal)^.v)<>0) then begin
            if Arg=0 then begin
              ShowErrorMessage('You cannot call from here', 1);
            end else begin
              if ProtFlag40=1 then begin
                LastKey := 57344;
              end else begin
                LastKey := 57345;
              end;
            end;
          end;
        end;
        3: begin
          UserFlag := 1;
          SetuNum4 := GetTermEng3(31, 3, 38, NodeFlag10View);
          UserFlag := 0;
          if (SetuNum4<>27) and (NodeFlag10<>0) then begin
            HostFlag40 := FormatTermUtil2(NodeFlag10View, Slot43[FidoFlag15].v);
            WriteColourAt(31, 3, SetuFlag10, PadRight(NodeFlag10View, 38));
            FileFlag32 := Slot28;
            Slot28 := 192;
            Val16 := 1;
            WriteAt(23, 3, LongStr(Val16));
            repeat
              FidoFlag25 := 0;
              if TermUtilFindFile2(Val16)<>'' then begin
                assign(PhonStream, TermUtilFindFile2(Val16));
                {$I+}settextbuf(PhonStream, PhonFlag33, 4096); {$I-}
                reset(PhonStream);
                FidoNum3 := ioresult;
                if FidoNum3=0 then begin
                  WriteAt(23, 3, LongStr(Val16));
                  UIFlag41 := 0;
                  CallTotal3 := 0;
                  LastKey := 0;
                  FidoFlag25 := 0;
                  {$I+}while ((byte(eof(PhonStream)))=0) and (LastKey<>27) and (FidoFlag25=0) do begin{$I-}
                    {$I+}if (CallTotal3 mod 100)=0 then begin{$I-}
                      WriteAt(25, 3, NumberField(CallTotal3, 5));
                      if KeyReady<>0 then begin
                        LastKey := ReadKeyCode;
                      end;
                    end;
                    FormatTermUtilHost(0);
                    if ImpoFlag8<>0 then begin
                      if HostFlag40<>0 then begin
                        if (GetTermUtil5<>0) and (ImpoFlag8<>0) then begin
                          FidoFlag25 := 1;
                        end;
                      end else begin
                        if (pos(NodeFlag10View, UpperString(ImpoFlag8Text)))<>0 then begin
                          FidoFlag25 := 1;
                        end;
                      end;
                    end;
                    if FidoFlag25<>0 then begin
                      FidoFlag30Word := LeadingNumber(UtilArea2);
                      FidoNum4 := LeadingNumber(UtilArea3);
                      FidoNum5 := LeadingNumber(UtilArea4);
                      FidoNum6 := LeadingNumber(UtilArea5);
                      ConfFlag16 := 89;
                      ConfFlag17 := 78;
                      CallNum := ShowDialogs2(copy(FormatTermUtil3(FidoFlag30View)+', '+copy(ReplaceChars(
  StrUtilCopyText4(ImpoFlag8Text, 5),
[95], 32), 1, 35)+', '+copy(ReplaceChars(StrUtilCopyText4(ImpoFlag8Text, 3), [95], 32), 1, 30), 1, ScreenCols - 10),
  'Yes', 'No', 'Exit', 3, 1);
                      case CallNum of
                        1: begin
                          LastKey := 13;
                        end;
                        2: begin
                          FidoFlag25 := 0;
                        end;
                        3: begin
                          LastKey := 27;
                          FidoFlag25 := 0;
                        end;
                      end;
                    end;
                  end;
                  close(PhonStream);
                  FidoNum3 := ioresult;
                  WriteAt(25, 3, NumberField(CallTotal3, 5));
                  UserFlag50 := SetuFlag10;
                  if FidoFlag25<>0 then begin
                    NodeFlag10View := copy(ReplaceChars(StrUtilCopyText4(ImpoFlag8Text, 3), [95], 32), 1, 30);
                    NodeArea3 := copy(ReplaceChars(StrUtilCopyText4(ImpoFlag8Text, 6), [95], 32), 1, 25);
                    if TermUtilFindText4(NodeArea3, Val2)<>0 then begin
                      POctetAt77(DialTotal)^.v := UserFlag33;
                      delete(NodeArea3, 1, Slot101[Val2].v);
                      NodeArea3 := UserArea12Buffer[Val2]+NodeArea3;
                    end else begin
                      POctetAt77(DialTotal)^.v := 6;
                    end;
                    for CallNum := 1 to 2 do begin
                      WriteAt(23, CallNumValue, PadRight(copy(NodeArea3, 1, 30), 30));
                    end;
                    NodeFlag10View := copy(ReplaceChars(StrUtilCopyText4(ImpoFlag8Text, 3)+', '+StrUtilCopyText4(
  ImpoFlag8Text, 5), [95], 32), 1, 39);
                    WriteAt(31, 3, PadRight(copy(NodeFlag10View, 1, 38), 38));
                    PText30At2(DialTotal)^.v := NodeFlag10View;
                    PText24At33(DialTotal)^.v := NodeArea3;
                  end else begin
                    WriteAt(31, 3, PadRight('No luck', 38));
                  end;
                end else begin
                  ShowErrorMessage(FormatDialogsError(FidoNum3), 1);
                end;
              end;
              inc(Val16);
            until (FidoFlag25<>0) or (Val16>3) or (LastKey=27);
            LastKey := 0;
            Slot28 := FileFlag32;
          end;
          LastKey := 0;
        end;
        4..6: begin
          UserFlag := 1;
          SetuNum4 := GetTermEng3(23, ProtFlag40, 45, NodeArea2Buffer[ProtFlag40 - 3]);
          UserFlag := 0;
          findfirst(NodeArea2Buffer[ProtFlag40 - 3], 32, SearchRec(ConfBuf9View));
          if DosStatus<>0 then begin
            ShowErrorMessage(FormatDialogsError(DosStatus), 1);
          end;
          LastKey := 0;
        end;
        7: begin
          PLongAt241(DialTotal)^.v := CallTotal2;
          PhoneBkUpdate(0, 0);
          CallTotal2 := PLongAt241(DialTotal)^.v;
          LastKey := 0;
        end;
      end;
    end;
  until (LastKey=27) or (LastKey>=57344);
  CloseWindow;
  if LastKey=57344 then begin
    RunDialer(0);
  end else begin
    if LastKey=57345 then begin
      ShowDialerCall(0);
    end;
  end;
end;
end.
