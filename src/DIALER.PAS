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
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  ConfTotal2Buffer: array[0..1] of longint absolute ConfTotal2;
  Slot27: byte absolute FileMode;
  HelpBufPtr: pointer absolute HelpBuf;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  KeysFlag11Buffer: array[0..1] of byte absolute KeysFlag11;
  KeysFlag11Text: string absolute KeysFlag11;
  DialArea29Buffer: array[0..1] of TStr30 absolute DialArea29;
  ConfBuf7Buffer: array[0..1] of TStr25 absolute ConfBuf7;
  Slot103: array[0..1] of record v: byte; f: array[1..20] of byte end absolute ModeBuf2;
  ModeBuf2Buffer: array[0..1] of TStr20 absolute ModeBuf2;
  InfoBuf8Buffer: array[0..1] of TStr28 absolute InfoBuf8;
  UserBuf5Buffer: array[0..1] of TStr189 absolute UserBuf5;
  UserBuf7Buffer: array[0..1] of TStr189 absolute UserBuf7;
  Slot44: array[0..1] of record v: word; f: array[1..188] of byte end absolute ImpoBuf;
  Slot89: array[0..1] of record v: byte; f: array[1..12] of byte end absolute UserBuf11;
  UserBuf11Buffer: array[0..1] of TStr12 absolute UserBuf11;
  NodeAreaBuffer: array[0..1] of TStr45 absolute NodeArea;
  Slot110: array[0..1] of record v: byte; f: array[1..25] of byte end absolute UserBuf15;
  UserArea16Buffer: array[0..1] of TStr25 absolute UserArea16;
  FileNum19Value: byte absolute FileNum19;
  UIFlag42View: TStr8 absolute UIFlag42;
  StarFlag20View: TStr79 absolute StarFlag20;
  EmsiFlag5Word: word absolute EmsiFlag5;
  ImpoFlag7Text: string absolute ImpoFlag7;
  UIFlag45Buffer: array[0..1] of byte absolute UIFlag45;
  UIFlag45Text: string absolute UIFlag45;
  NodeFlag11View: TStr79 absolute NodeFlag11;
  NodeArea2Value: byte absolute NodeArea2;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  FidoFlag28Word: word absolute FidoFlag28;
  FidoFlag28View: TByteArray8 absolute FidoFlag28;
  UIAddr3View: TCallBack3 absolute UIAddr3;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Read the system date. }
procedure DialerReadDateFile(Arg: string; Arg2: string);
var
  Buf190: array[1..2] of byte;
  Num6: word absolute Buf190;
  Buf191: array[1..2] of byte;
  Num7: word absolute Buf191;
  Buf192: array[1..2] of byte;
  Num8: word absolute Buf192;
  Buf193: array[1..2] of byte;
  Num9: word absolute Buf193;
  Buf194: array[1..256] of byte;
  Buf195: array[0..1] of byte absolute Buf194;
  Temp: string absolute Buf194;
begin
  DialTotal3 := 0;
  DialTotal2 := 0;
  if (InfoFlag83<>0) and (Slot89[DialFlag22].v<>0) then begin
    if TermUtilAssignFile(UserBuf11Buffer[DialFlag22])<>0 then begin
      UIFlag45Text := TrimChars(Arg, [32, 45]);
      FileNum19 := UIFlag45;
      while (FileNum19>0) and (UIFlag45Buffer[FileNum19]<>32) and (UIFlag45Buffer[FileNum19] in [48..57]) do begin
        dec(FileNum19);
      end;
      delete(UIFlag45Text, 1, FileNum19);
      UIFlag45Text := UIFlag45Text+TrimChars(Arg2, [32, 45]);
      FidoFlag23 := 0;
      PhonFlag40 := MenuFmtReadDate2;
      if PhonFlag40=0 then begin
        PhonFlag40 := 7;
      end;
      while ((byte(eof(FidoStream)))=0) and (FidoFlag23=0) do begin
        readln(FidoStream, ImpoFlag7Text);
        ImpoFlag7Text := UpperString(ImpoFlag7Text);
        if (ImpoFlag7<>0) and (FidoFlag24<>37) and (WordAt(ImpoFlag7Text, 4)<>'') and (((pos(TrimChars(ReplaceChars(
WordAt(ImpoFlag7Text, 1), [95], 32), [32, 45]), UIFlag45Text))=1) or (WordAt(ImpoFlag7Text, 1)='ALL')) then begin
          Temp := WordAt(ImpoFlag7Text, 2);
          getdate(Num6, Num7, Num8, Num9);                              { Read the system date. }
          if (Buf195[PhonFlag40] in [88, 120]) or ((copy(Temp, 1, 3)='DT:') and (Num8=(LeadingNumber(copy(Temp,
4, 2)))) and (Num7=(LeadingNumber(copy(Temp, 6, 2))))) then begin
            Temp := WordAt(ImpoFlag7Text, 3);
            EmsiFlag5Word := ((LeadingNumber(copy(Temp, 1, 2))) * 60) + (LeadingNumber(copy(Temp, 4, 2)));
            DialNum11 := ((LeadingNumber(copy(Temp, 7, 2))) * 60) + (LeadingNumber(copy(Temp, 10, 2)));
            if EmsiFlag5Word>DialNum11 then begin
              DialNum11 := DialNum11 + 1440;
            end;
            if MenuFmtReadTime4<EmsiFlag5Word then begin
              PhonNum3 := MenuFmtReadTime4 + 1440;
            end else begin
              PhonNum3 := MenuFmtReadTime4;
            end;
            if (PhonNum3>=EmsiFlag5Word) and (PhonNum3<=DialNum11) then begin
              DialTotal3 := LeadingNumber(WordAt(ImpoFlag7Text, 4));
              DialTotal2 := LeadingNumber(WordAt(ImpoFlag7Text, 5));
              ImpoFlag7Text := 'Costs ';
              if DialTotal2<>0 then begin
                ImpoFlag7Text := ImpoFlag7Text+', start '+CallArea+' '+StrUtilDeleteText4(DialTotal2)+' ';
              end;
              if CostNum=0 then begin
                ImpoFlag7Text := ImpoFlag7Text+CallArea+' '+StrUtilDeleteText4(DialTotal3)+' / minute';
              end else begin
                ImpoFlag7Text := ImpoFlag7Text+' Period '+LongStr(DialTotal3)+' seconds / '+StrUtilDeleteText4(CostNum);
              end;
              UIFlag45Text := ImpoFlag7Text;
              if FidoFlag11<>0 then begin
                ShowErrorMessage(ImpoFlag7Text, 1);
              end;
              FidoFlag23 := 1;
            end;
          end;
        end;
      end;
      close(FidoStream);
      FidoNum3 := ioresult;
      if FidoFlag23=0 then begin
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
  if (DialFlag23=0) and (ConfTotal5<>DialTotal5) and ((DialTotal5=1200) or (DialTotal5=2400) or (DialTotal5=4800) or (
  DialTotal5=9600) or (
DialTotal5=19200)) then begin
    UpperTermEngDial(ModeArea11, 0);
    ConfTotal5 := DialTotal5;
    ReportTermEngAddress(1);
    UpperTermEngDial(ModeArea12, 0);
  end;
  XferFlag20 := POctetAt191(DialTotalBuffer[Arg])^.v;
  PWordAt223(DialTotalBuffer[Arg])^.v := UtilNum3;
  PWordAt225(DialTotalBuffer[Arg])^.v := MenuFmtReadTime4;
  EmsiFlag7 := POctetAt190(DialTotalBuffer[Arg])^.v;
  EmsiFlag6 := 0;
  PWordAt02(DialTotalBuffer[Arg])^ := 0;
  if (SetuFlag82<>0) and ((POctetAt2(DialTotalBuffer[Arg])^.v)>5) then begin
    for FileNum19 := 1 to PhonPosn do begin
      if (pos(UpperString(copy(PText255At2(DialTotalBuffer[Arg])^.v, 1, 6)), UpperString(PText255At2(
  DialTotalBuffer[FileNum19])^.v)))<>0 then
begin
        PWordAt02(DialTotalBuffer[FileNum19])^ := 0;
      end;
    end;
  end;
  EngFlag37 := 0;
  EngFlag38 := 0;
  KeysFlag28 := 0;
  KeysFlag24 := KeysFlag18;
  KeysPosn := Arg;
  if StarFlag22<>(POctetAt75(DialTotalBuffer[Arg])^.v) then begin
    StarFlag22 := POctetAt75(DialTotalBuffer[Arg])^.v;
    ReportTermUtil(POctetAt75(DialTotalBuffer[Arg])^.v);
    if (POctetAt66(DialTotalBuffer[Arg])^.v)=0 then begin
      TermUtilAssignFile4(InfoBuf8Buffer[StarFlag22]);
    end;
  end;
  if (POctetAt66(DialTotalBuffer[Arg])^.v)<>0 then begin
    TermUtilAssignFile4(PText255At66(DialTotalBuffer[Arg])^.v);
  end;
  KeysFlag17 := POctetAt107(DialTotalBuffer[Arg])^.v;
  EmulFlag19 := POctetAt221(DialTotalBuffer[Arg])^.v;
  EngFlag34 := POctetAt219(DialTotalBuffer[Arg])^.v;
  UIArea3 := PText255At192(DialTotalBuffer[Arg])^.v;
  TermEngReadBlock3;
  if (POctetAt210(DialTotalBuffer[Arg])^.v)<>0 then begin
    SmarArea := PText255At210(DialTotalBuffer[Arg])^.v;
  end;
  DialerReadDateFile(DialArea29Buffer[POctetAt77(DialTotalBuffer[Arg])^.v], PText255At33(DialTotalBuffer[Arg])^.v);
  if EngFlag24<>0 then begin
    TermUtilAssignFileCapture(0);
  end;
  if (POctetAt201(DialTotalBuffer[Arg])^.v)<>0 then begin
    UIArea2 := PText255At201(DialTotalBuffer[Arg])^.v;
    if KeysFlag23<>0 then begin
      TermUtilAssignFileCapture(0);
    end;
  end else begin
    UIArea2 := SetuArea10;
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
        ReportDialogsCarrier3(0, ModeFlag9);
        WaitTicks(150);
      end;
      TermEngClearBuffer;
    end else begin
      SetTermEng9(Val2);
      ReportTermEngAddress(1);
    end;
    DialTotal5 := ConfTotal5;
  end;
end;
{ Mark the start of the interval. }
procedure ConfirmDialerSystem(Arg: word);
var
  Buf196: array[1..80] of byte;
  Temp2: TStr79 absolute Buf196;
  Val3: byte;
  Val4: byte absolute Val3;
begin
  KeysFlag14 := 0;
  SetDialer(POctetAt58(DialTotalBuffer[Arg])^.v, 1);
  EngFlag11 := 0;
  RunTermEng6(DialFlag17, DialFlag18);
  Val4 := 1;
  if (UserTotal3>0) and (EngTotal2>UserTotal3) then begin
    TimeTermUtil4('Maximum costs was exceeded, you have used '+StrUtilDeleteText4(EngTotal2), 40, 1);
    if ConfirmChoice('Reset costs used today ?', 0, 0)<>0 then begin
      EngTotal2 := 0;
    end;
    Val4 := ConfirmChoice('Would you like spend more money anyway ?', 0, 0);
  end;
  FileNum19 := PWordAt103(DialTotalBuffer[Arg])^.v;
  SetuNum5 := PWordAt105(DialTotalBuffer[Arg])^.v;
  if FileNum19>SetuNum5 then begin
    SetuNum5 := SetuNum5 + 1440;
  end;
  PhonNum3 := MenuFmtReadTime4;
  if PhonNum3<FileNum19 then begin
    PhonNum3 := PhonNum3 + 1440;
  end;
  if (PhonNum3>SetuNum5) or (PhonNum3<FileNum19) then begin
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
  FidoFlag23 := 0;
  while FidoFlag23=0 do begin
    StartClock(6);
    UserFlag51 := SetuFlag34;
    while (TermEngCopyData(HostFlag6)<>0) and (ElapsedSecs(6)<4) do begin
      {$I+}write(output, chr(HostFlag6)); {$I-}
    end;
    SetuNum5 := pos(DialArea29, UpperString(KeysFlag11Text));
    if SetuNum5<>0 then begin
      PhonNum3 := SetuNum5;
      while (PhonNum3<256) and (KeysFlag11Buffer[PhonNum3]<>13) do begin
        inc(PhonNum3);
      end;
      if (PhonNum3<256) and (KeysFlag11Buffer[PhonNum3]=13) then begin
        StarFlag20View := copy(KeysFlag11Text, SetuNum5, PhonNum3 - SetuNum5);
        PhonNum3 := 20;
        while (PhonNum3>=1) and (FidoFlag23=0) do begin
          if (pos(LongStr(ConfTotal2Buffer[PhonNum3]), StarFlag20View))<>0 then begin
            DialTotal5 := ConfTotal2Buffer[PhonNum3];
            if SetuFlag65<>0 then begin
              PLongAt59(DialTotalBuffer[Arg])^.v := DialTotal5;
            end;
            FidoFlag23 := 1;
          end;
          dec(PhonNum3);
        end;
        FidoFlag23 := 1;
        if DialTotal5=0 then begin
          DialTotal5 := ConfTotal5;
          FidoFlag23 := 1;
        end;
      end;
    end;
    if ElapsedSecs(7)>=3 then begin
      FidoFlag23 := 1;
    end;
  end;
end;
{ Call the dialling state. }
procedure RunDialer(Arg: word);
var
  Val5: array[1..2] of byte;
  Num10: word absolute Val5;
  Buf197: array[1..2] of byte;
  Val6: byte absolute Buf197;
  Num11: word absolute Buf197;
  Buf198: array[1..2] of byte;
  Val7: byte absolute Buf198;
  Num12: word absolute Buf198;
  Buf199: array[1..2] of byte;
  Num13: word absolute Buf199;
  Buf200: array[1..2] of byte;
  Num14: word absolute Buf200;
  Val8: byte;
  Val9: byte absolute Val8;
  Val10: byte;
  Val11: byte absolute Val10;
  Buf201: array[1..2] of byte;
  Num15: word absolute Buf201;
  Val12: byte;
  Val13: byte absolute Val12;
  { Window for AutoDialer. }
  procedure ShowDialerCarrier;
  var
    Buf202: array[1..2] of byte;
    Num16: word absolute Buf202;
  begin
    UserFlag51 := SetuFlag34;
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
      ImpoFlag7Text := GetTermUtil4(PText255At78(DialTotalBuffer[Num10])^.v);
    end else begin
      ImpoFlag7Text := 'Default user password ('+GetTermUtil4(UserBuf7Buffer[POctetAt107(DialTotalBuffer[Num10])^.v])+')';
    end;
    WriteAt(17, 9, PadRight(ImpoFlag7Text, 50));
    WriteAt(34, 10, NumberField(PWordAt227(DialTotalBuffer[Num10])^.v, 5));
    WriteAt(62, 10, NumberField(PLongAt59(DialTotalBuffer[Num10])^.v, 6));
    WriteAt(31, 11, NumberField(PLongAt237(DialTotalBuffer[Num10])^.v, 8));
    WriteAt(60, 11, NumberField(PLongAt233(DialTotalBuffer[Num10])^.v, 8));
    WriteAt(30, 12, PadTermEng(PLongAt229(DialTotalBuffer[Num10])^.v));
    WriteAt(60, 12, StrUtilDeleteText4(PLongAt241(DialTotalBuffer[Num10])^.v));
    ProcessWindows2(2, 18, 78, ScreenRows - 3, SetuFlag34, 32);
    MoveCursor(1, 1);
  end;
begin
  if SetuFlag85<>0 then begin
    PhoneIOWriteBlockPhonebook(1);
  end;
  SetTermEng(0);
  FidoFlag23 := 1;
  if (GetApCom3(EngTotal)<>0) or (DialFlag6<>0) then begin
    FidoFlag23 := ConfirmChoice('Carrier Detect is high, hangup ?', 0, 0);
    if FidoFlag23<>0 then begin
      ReportDialogsCarrier2(0);
      FlushInBuffer(EngTotal);
      WaitTicks(25);
    end else begin
      ShowErrorMessage('Can''t call while carrier detected, aborting', 1);
    end;
  end;
  if FidoFlag23<>0 then begin
    SetHelpTopic('PHONEBOO.HLP', '^hD^n');                              { Select help for this screen. }
    DialFlag6 := 0;
    DialFlag7 := GetApCom3(EngTotal);
    Val11 := EngFlag34;
    EngFlag34 := 0;
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, ScreenRows - 1, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32,
  ' AutoDialer ');
    RunWindows4;
    UserFlag51 := SetuFlag31;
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
    ColourRect(71, ScreenRows - 2, 77, ScreenRows - 2, SetuFlag32);
    WriteAt(1, ScreenRows - 2, chr(HelpFlag3)+' Alt-J DOS '+chr(HelpFlag2));
    ColourRect(2, ScreenRows - 2, 12, ScreenRows - 2, SetuFlag32);
    UserFlag51 := SetuFlag33;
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
    PutCellAttr(2, 16, FileFlag16);
    PutCellAttr(15, 16, FileFlag16);
    PutCellAttr(22, 16, FileFlag16);
    PutCellAttr(28, 16, FileFlag16);
    ColourRect(35, 16, 39, 16, FileFlag16);
    if DialFlag15<>0 then begin
      WriteAt(48, 16, 'ESC=abort  Return=hangup/abort');
      ColourRect(48, 16, 50, 16, FileFlag16);
      ColourRect(59, 16, 64, 16, FileFlag16);
    end else begin
      WriteAt(48, 16, 'Return=abort  ESC=hangup/abort');
      ColourRect(48, 16, 53, 16, FileFlag16);
      ColourRect(62, 16, 64, 16, FileFlag16);
    end;
    UserFlag51 := SetuFlag34;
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
      WriteColourAt(54, 2, SetuFlag33, 'Aborting in');
      Val9 := 0;
      while (Num15>ElapsedSecs(8)) and (DialFlag7=0) and (Val9=0) and (LastKey=0) do begin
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
              RunPhoneBk(Num10, 0);
              ShowDialerCarrier;
            end;
            85, 117: begin
              if DialPosn>=1 then begin
                PWordAt02(DialTotalBuffer[Num10])^ := 0;
                LastKey := 32;
                dec(DialPosn);
                if DialPosn=0 then begin
                  Num14 := PhonPosn2;
                end;
              end else begin
                LastKey := 0;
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
        WriteColourAt(66, 2, FileFlag16, NumberField(Num15 - ElapsedSecs(8), 3));
        if (DialFlag7=0) and (UIAddr3View(EngTotal)<>0) then begin
          UserFlag51 := SetuFlag34;
          Num11 := CursorCol;
          Num12 := CursorRow;
          SetWindow(CentreCol - 37, 19, CentreCol + 38, ScreenRows - 2);
          MoveCursor(Val6, Val7);
          StartClock(7);                                                { Mark the start of the interval. }
          while (UIAddr3View(EngTotal)<>0) and (ElapsedSecs(7)<2) and (KeyReady=0) do begin
            while TermEngCopyData(HostFlag6)<>0 do begin
              {$I+}write(output, chr(HostFlag6)); {$I-}
            end;
            WaitTicks(1);
          end;
          if ((pos(DialArea29, UpperString(KeysFlag11Text)))<>0) and (GetApCom3(EngTotal)<>0) then begin
            DialFlag7 := 1;
            WaitTicks(25);
          end;
          if DialFlag7=0 then begin
            for Num11 := 1 to 4 do begin
              if (Slot103[Num11].v<>0) and ((pos(ModeBuf2Buffer[Num11], UpperString(KeysFlag11Text)))<>0) then begin
                Val9 := Val6;
                if (DialFlag13<>0) and (DialPosn=(-1)) then begin
                  ShowErrorMessage(ModeBuf2Buffer[Val9], 1);
                  LastKey := 4095;
                end;
              end;
            end;
            if (pos(TermUtilFindText(ModeArea9), UpperString(KeysFlag11Text)))<>0 then begin
              LastKey := 13;
            end;
          end;
        end;
        RunTermEng6(DialFlag17, DialFlag18);
        RunTaskEnv2;
      end;
      if DialFlag7<>0 then begin
        if UserFlag29=0 then begin
          StartClock(1);                                                { Mark the start of the interval. }
        end;
        UserFlag51 := FileFlag16;
        WriteAt(17, 13, PadRight('Got carrier, determining connect speed', 61));
        StartClock(7);
        TimeDialer(Num10);
        if SetuFlag69<>0 then begin
          OpenWindow(CentreCol - 39, 1, CentreCol + 40, 16, SetuFlag31, SetuFlag33, 0, 0, SetuFlag32, '');
          UserFlag51 := SetuFlag33;
          WriteAt(4, 3, '                       м                      мммм                       ');
          WriteAt(4, 4, '  мллллллм   мллллллм лллм   ллл ллм    лллоллллллл  мллллллмплллллллллм ');
          WriteAt(4, 5, ' лллп  пллл лллп  плллоллллм лллнллллм  лллоллп     лллп  пллнппплллпппп ');
          WriteAt(4, 6, ' ллл       оллн   оллнлллпллмоллнллллллмоллоллмммл оллн          лллн    ');
          WriteAt(4, 7, ' оллн    ммоллн   оллнллн плллллнллл плллллолллпп  оллн    мм   оллл     ');
          WriteAt(4, 8, '  лллмммлллнлллмммллл ллн   плллнллн   плллолллм мл лллмммллл   оллл     ');
          WriteAt(4, 9, '   плллллп  пллллллп  ллл    олл лл     олл ллллллл  плллллп     ллн     ');
          if SetuFlag52<>0 then begin
            ShowTermUtilTransfer(1);
          end;
          ScanMenuFmt(100);
          CloseWindow;
        end else begin
          if SetuFlag52<>0 then begin
            ShowTermUtilTransfer(1);
          end;
        end;
        LastKey := 4094;
      end;
      if (DialFlag7=0) and (LastKey=0) then begin
        UserFlag51 := FileFlag16;
        if Val9=0 then begin
          WriteAt(17, 13, PadRight('Time elapsed without connection', 61));
        end else begin
          WriteAt(17, 13, PadRight(ModeBuf2Buffer[Val9], 61));
        end;
        UpperTermEngDial(DialArea30, 0);
      end;
      if LastKey=32 then begin
        UpperTermEngDial(DialArea30, 0);
        WriteColourAt(17, 13, FileFlag16, PadRight('Skipped', 61));
      end;
      if ((DialFlag15<>0) and (LastKey=13)) or ((DialFlag15=0) and (LastKey=27)) then begin
        UpperTermEngDial(DialArea30, 0);
        WriteColourAt(17, 13, FileFlag16, PadRight('Hanging up', 61));
        ReportDialogsCarrier2(0);
        if DialFlag13<>0 then begin
          LastKey := 4095;
        end else begin
          LastKey := 4093;
        end;
      end;
      if (Val13=0) and (DialFlag7=0) and ((LastKey=0) or (LastKey=32)) then begin
        WriteColourAt(54, 2, SetuFlag33, 'Delaying in');
        StartClock(8);                                                  { Mark the start of the interval. }
        while (FidoNum>ElapsedSecs(8)) and (KeyReady=0) do begin
          UserFlag51 := FileFlag16;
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
        WriteColourAt(54, 2, SetuFlag33, 'Pausing for');
        StartClock(8);
        while (DialNum10>ElapsedSecs(8)) and (KeyReady=0) do begin
          WriteColourAt(66, 2, FileFlag16, NumberField(DialNum10 - ElapsedSecs(8), 3));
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
    until (DialFlag7<>0) or (LastKey=27) or (LastKey=13) or (LastKey=301) or (LastKey>=4093) or (LastKey=4094);
    if (DialFlag7<>0) or (LastKey=27) or (LastKey=13) then begin
      UpperDialer2(Num10);
    end;
    CloseWindow;
    EngFlag34 := Val11;
  end;
  SetTermEng(1);
end;
{ Window for Voice call. }
procedure ShowDialerCall(Arg: word);
var
  Val: byte;
  Val2: byte absolute Val;
  Buf197: array[1..3] of byte;
  Num11: word absolute Buf197;
  Buf198: array[1..2] of byte;
  Num12: word absolute Buf198;
  Val14: byte;
  Val15: byte absolute Val14;
begin
  if EngFlag34<>0 then begin
    Val2 := 1;
    EngFlag34 := 0;
  end else begin
    Val2 := 0;
  end;
  OpenWindow(CentreCol - 30, 4, CentreCol + 30, 19, SetuFlag31, SetuFlag33, 3, 2, SetuFlag32, ' Voice call ');
  RunWindows4;
  if Arg=0 then begin
    Num11 := 0;
  end else begin
    Num11 := PhonPosn2;
  end;
  WriteColourAt(0, 9, SetuFlag31, 'У'+RepeatChar(196, 59)+'Д');
  WriteAt(12, 0, chr(UserFlag3));
  ProcessWindows(12, 1, 12, 8, 179);
  WriteAt(12, 9, 'С');
  WriteColourAt(2, 1, SetuFlag33, 'Human');
  WriteAt(2, 2, 'Number');
  WriteAt(2, 3, 'Time');
  WriteAt(2, 4, 'Time used');
  WriteAt(2, 5, CallArea);
  WriteAt(2, 6, UserArea14);
  WriteAt(2, 7, 'Comments');
  EmsiFlag6 := 0;
  WriteAt(7, 11, 'Pick up phone then press space. Esc to abort');
  ColourRect(39, 11, 41, 11, FileFlag16);
  WriteColourAt(14, 1, SetuFlag34, PText255At2(DialTotalBuffer[Num11])^.v);
  WriteAt(14, 2, PText255At33(DialTotalBuffer[Num11])^.v);
  WriteAt(14, 7, PText255At108(DialTotalBuffer[Num11])^.v);
  WriteAt(14, 8, PText255At149(DialTotalBuffer[Num11])^.v);
  Num12 := DialNum9;
  repeat
    WriteColourAt(7, 13, SetuFlag33, '(A)dd time, Timeout in     seconds');
    PutCellAttr(8, 13, FileFlag16);
    ConfirmDialerSystem(Num11);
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
      WriteColourAt(30, 13, FileFlag16, NumberField(Num12 - ElapsedSecs(8), 3));
      StartClock(7);
      while (UIAddr3View(EngTotal)<>0) and (ElapsedSecs(7)<2) and (KeyReady=0) do begin
        while (TermEngCopyData(HostFlag6)<>0) and (ElapsedSecs(7)<3) do begin
          RunTaskEnv2;
        end;
        WaitTicks(1);
      end;
      if (pos(DialArea29, UpperString(KeysFlag11Text)))<>0 then begin
        ShowErrorMessage(DialArea29, 1);
        Val15 := 255;
      end else begin
        for FileNum19 := 1 to 4 do begin
          if (Slot103[FileNum19].v<>0) and ((pos(ModeBuf2Buffer[FileNum19], UpperString(KeysFlag11Text)))<>0) then begin
            Val15 := FileNum19Value;
            ShowErrorMessage(ModeBuf2Buffer[FileNum19], 1);
          end;
        end;
      end;
      RunTermEng6(DialFlag17, DialFlag18);
    end;
    if Val15<>255 then begin
      UpperTermEngDial(DialArea30, 0);
    end;
    if (LastKey<>32) and (LastKey<>27) then begin
      WriteColourAt(7, 13, SetuFlag33, PadRight('Delaying in     seconds', 40));
      StartClock(8);                                                    { Mark the start of the interval. }
      while (DialNum10>ElapsedSecs(8)) and (KeyReady=0) do begin
        WriteColourAt(19, 13, FileFlag16, NumberField(DialNum10 - ElapsedSecs(8), 3));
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
  WriteColourAt(7, 13, SetuFlag33, RepeatChar(32, 40));
  if LastKey<>27 then begin
    RunTermEng3('Voice call  : '+PText255At2(DialTotalBuffer[Num11])^.v+', '+PText255At33(DialTotalBuffer[Num11])^.v);
    WriteAt(7, 11, PadRight('Esc         Stop voice call', 48));
    WriteAt(7, 13, 'Return      Continue in Terminate');
    ColourRect(7, 11, 14, 13, FileFlag16);
    UpperDialer2(Num11);
    EmsiFlag7 := 0;
    UIFlag42 := 0;
    EngFlag37 := 0;
    EngFlag38 := 0;
    DialFlag6 := 1;
    SetuNum5 := 0;
    while (SetuNum5<>27) and (SetuNum5<>13) and (DialFlag6<>0) do begin
      if UIFlag42View<>MenuFmtReadTime3 then begin
        DialFlag7 := 1;
        RunTermEng6(DialFlag17, DialFlag18);
        DialFlag7 := 0;
        UserFlag51 := SetuFlag34;
        WriteAt(14, 3, MenuFmtReadTime3);
        WriteAt(14, 4, GetMenuFmt(1));
        UtilTotal := (GetTermEng4(ElapsedSecs(1))) + DialTotal2;
        if (UserTotal2>0) and (UtilTotal>=UserTotal2) then begin
          UserFlag51 := SetuFlag34 or 128;
        end else begin
          UserFlag51 := SetuFlag34;
        end;
        WriteAt(14, 5, StrUtilDeleteText4(UtilTotal));
        if UserTotal4<>0 then begin
          WriteAt(14, 6, StrUtilDeleteText4((UtilTotal * UserTotal4) div 1000));
        end;
        UIFlag42View := MenuFmtReadTime3;
      end;
      RunTaskEnv2;
      if KeyReady<>0 then begin
        SetuNum5 := ReadKeyCode;
        case SetuNum5 of
          27: begin
            ReportDialogsCarrier2(1);
            if FidoFlag12<>0 then begin
              TimeTermUtil4('You used '+CallArea+' '+StrUtilDeleteText4(UtilTotal), 30, 1);
            end;
            KeysPosn := Num11;
            PadTermUtilTime(1, 0);
            inc(PWordAt227(DialTotalBuffer[Num11])^.v);
            if DialFlag13<>0 then begin
              LastKey := 4095;
            end;
          end;
          13: begin
            TimeTermUtil4('Press Alt-H to stop voice call and update costs', 61, 1);
          end;
        end;
      end;
    end;
    if SetuNum5<>13 then begin
      DialFlag6 := 0;
    end;
  end;
  CloseWindow;
  if Val2<>0 then begin
    EngFlag34 := 1;
  end;
  EmsiFlag6 := 0;
end;
{ Window for Manual dialing. }
procedure DialerFindFileNumber(Arg: byte);
var
  Val: byte;
  Val2: byte absolute Val;
  Val5: byte;
  Val16: byte absolute Val5;
begin
  OpenWindow(CentreCol - 35, 5, CentreCol + 35, 13, SetuFlag31, SetuFlag33, 3, 2, SetuFlag32, ' Manual dialing ');
  UserFlag51 := SetuFlag31;
  for FileNum19 := 1 to 7 do begin
    WriteAt(21, FileNum19Value, 'Г');
  end;
  WriteAt(21, 0, chr(UserFlag3));
  WriteAt(21, 8, chr(UserFlag4));
  WriteColourAt(2, 1, SetuFlag33, 'Dial modem number');
  WriteAt(2, 2, 'Dial voice number');
  WriteAt(2, 3, 'Search nodelist');
  WriteAt(2, 4, 'Nodelist 1');
  WriteAt(2, 5, 'Nodelist 2');
  WriteAt(2, 6, 'Nodelist 3');
  WriteAt(2, 7, 'Edit manual record');
  WriteColourAt(23, 1, SetuFlag34, PText255At33(DialTotal)^.v);
  WriteAt(23, 2, PText255At33(DialTotal)^.v);
  for FileNum19 := 1 to 3 do begin
    WriteAt(23, FileNum19 + 3, NodeAreaBuffer[FileNum19]);
  end;
  POctetAt2(DialTotal)^.v := 0;
  PLongAt241(DialTotal)^.v := CallTotal2;
  ProtFlag40 := 1;
  NodeFlag11 := 0;
  NodeArea2Value := 0;
  POctetAt77(DialTotal)^.v := 1;
  repeat
    SetHelpTopic('PHONEBOO.HLP', '^hM^n');                              { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, 7, ProtFlag40, SetuFlag36, 1, 20, 0);
    if LastKey=13 then begin
      case ProtFlag40 of
        1..2: begin
          SetuNum5 := GetTermEng3(23, ProtFlag40, 25, PText24At33(DialTotal)^.v);
          LastKey := 0;
          if (SetuNum5<>27) and ((POctetAt33(DialTotal)^.v)<>0) then begin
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
          SetuNum5 := GetTermEng3(31, 3, 38, NodeFlag11View);
          UserFlag := 0;
          if (SetuNum5<>27) and (NodeFlag11<>0) then begin
            FileFlag34 := FormatTermUtil2(NodeFlag11View, Slot44[FidoFlag13].v);
            WriteColourAt(31, 3, SetuFlag34, PadRight(NodeFlag11View, 38));
            PhonFlag40 := Slot27;
            Slot27 := 192;
            Val16 := 1;
            WriteAt(23, 3, LongStr(Val16));
            repeat
              FidoFlag23 := 0;
              if TermUtilFindFile2(Val16)<>'' then begin
                assign(FidoStream, TermUtilFindFile2(Val16));
                {$I+}settextbuf(FidoStream, UIFlag40, 4096); {$I-}
                reset(FidoStream);
                FidoNum3 := ioresult;
                if FidoNum3=0 then begin
                  WriteAt(23, 3, LongStr(Val16));
                  UIFlag45 := 0;
                  CallTotal3 := 0;
                  LastKey := 0;
                  FidoFlag23 := 0;
                  {$I+}while ((byte(eof(FidoStream)))=0) and (LastKey<>27) and (FidoFlag23=0) do begin{$I-}
                    {$I+}if (CallTotal3 mod 100)=0 then begin{$I-}
                      WriteAt(25, 3, NumberField(CallTotal3, 5));
                      if KeyReady<>0 then begin
                        LastKey := ReadKeyCode;
                      end;
                    end;
                    FormatTermUtilHost(0);
                    if ImpoFlag7<>0 then begin
                      if FileFlag34<>0 then begin
                        if (GetTermUtil5<>0) and (ImpoFlag7<>0) then begin
                          FidoFlag23 := 1;
                        end;
                      end else begin
                        if (pos(NodeFlag11View, UpperString(ImpoFlag7Text)))<>0 then begin
                          FidoFlag23 := 1;
                        end;
                      end;
                    end;
                    if FidoFlag23<>0 then begin
                      FidoFlag28Word := LeadingNumber(UtilArea2);
                      FidoNum4 := LeadingNumber(UtilArea3);
                      FidoNum5 := LeadingNumber(UtilArea4);
                      FidoNum6 := LeadingNumber(UtilArea5);
                      ConfFlag15 := 89;
                      ConfFlag16 := 78;
                      FileNum19 := ShowDialogs2(copy(FormatTermUtil3(FidoFlag28View)+', '+copy(ReplaceChars(
  StrUtilCopyText4(ImpoFlag7Text, 5),
[95], 32), 1, 35)+', '+copy(ReplaceChars(StrUtilCopyText4(ImpoFlag7Text, 3), [95], 32), 1, 30), 1, ScreenCols - 10),
  'Yes', 'No', 'Exit', 3, 1);
                      case FileNum19 of
                        1: begin
                          LastKey := 13;
                        end;
                        2: begin
                          FidoFlag23 := 0;
                        end;
                        3: begin
                          LastKey := 27;
                          FidoFlag23 := 0;
                        end;
                      end;
                    end;
                  end;
                  close(FidoStream);
                  FidoNum3 := ioresult;
                  WriteAt(25, 3, NumberField(CallTotal3, 5));
                  UserFlag51 := SetuFlag34;
                  if FidoFlag23<>0 then begin
                    NodeFlag11View := copy(ReplaceChars(StrUtilCopyText4(ImpoFlag7Text, 3), [95], 32), 1, 30);
                    NodeArea2 := copy(ReplaceChars(StrUtilCopyText4(ImpoFlag7Text, 6), [95], 32), 1, 25);
                    if TermUtilFindText4(NodeArea2, Val2)<>0 then begin
                      POctetAt77(DialTotal)^.v := UserFlag34;
                      delete(NodeArea2, 1, Slot110[Val2].v);
                      NodeArea2 := UserArea16Buffer[Val2]+NodeArea2;
                    end else begin
                      POctetAt77(DialTotal)^.v := 6;
                    end;
                    for FileNum19 := 1 to 2 do begin
                      WriteAt(23, FileNum19Value, PadRight(copy(NodeArea2, 1, 30), 30));
                    end;
                    NodeFlag11View := copy(ReplaceChars(StrUtilCopyText4(ImpoFlag7Text, 3)+', '+StrUtilCopyText4(
  ImpoFlag7Text, 5), [95], 32), 1, 39);
                    WriteAt(31, 3, PadRight(copy(NodeFlag11View, 1, 38), 38));
                    PText30At2(DialTotal)^.v := NodeFlag11View;
                    PText24At33(DialTotal)^.v := NodeArea2;
                  end else begin
                    WriteAt(31, 3, PadRight('No luck', 38));
                  end;
                end else begin
                  ShowErrorMessage(FormatDialogsError(FidoNum3), 1);
                end;
              end;
              inc(Val16);
            until (FidoFlag23<>0) or (Val16>3) or (LastKey=27);
            LastKey := 0;
            Slot27 := PhonFlag40;
          end;
          LastKey := 0;
        end;
        4..6: begin
          UserFlag := 1;
          SetuNum5 := GetTermEng3(23, ProtFlag40, 45, NodeAreaBuffer[ProtFlag40 - 3]);
          UserFlag := 0;
          findfirst(NodeAreaBuffer[ProtFlag40 - 3], 32, SearchRec(ConfBuf9View));
          if DosStatus<>0 then begin
            ShowErrorMessage(FormatDialogsError(DosStatus), 1);
          end;
          LastKey := 0;
        end;
        7: begin
          PLongAt241(DialTotal)^.v := CallTotal2;
          RunPhoneBk(0, 0);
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
