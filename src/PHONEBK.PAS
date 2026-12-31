{ Phonebook records and selection. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit PhoneBk;
interface
uses TTypes;
function ShowPhoneBkUser(var Arg): word;
procedure UpperPhoneBk(Arg: string);
procedure PhoneBkUpdate2(Arg: integer);
procedure PhoneBkUpdate(Arg: word; Arg2: byte);
procedure PhoneBkFreeBuffer(Arg: word);
procedure PhoneBkAllocBuffer(Arg: word; Arg2: TByteArray247);
implementation
uses Dos, Overlay, TermCnst, TermVars, TermMain, Config, TermHelp, Dialogs, TermUI, PhoneIO, PhoneImp, TermUtil, Dialer,
  CallStat, HelpList, PhoneSrt, TermEng, FileUtil, ApCom, WinPick, KeyInput, TaskEnv, Windows, MouseDrv, MenuFmt, StrUtil,
  Calendar, OpCrt;
type
TBlock0=TByteArray249; PField=^TBlock0;
  TBlock2=record case byte of 0: (p: array[0..1] of byte; v: TByteArray247) end; PField2=^TBlock2;
  TDataFields=record case byte of 0: (p: array[0..58] of byte; v: byte) end; PField3=^TDataFields;
  TDataFields2=record case byte of 0: (p: array[0..191] of byte; v: byte) end; PField4=^TDataFields2;
  TDataFields3=record case byte of 0: (p: array[0..200] of byte; v: TStr8) end; PField5=^TDataFields3;
  TDataFields4=record case byte of 0: (p: array[0..226] of byte; v: byte) end; PField6=^TDataFields4;
  TDataFields5=record case byte of 0: (p: array[0..228] of byte; v: byte) end; PField7=^TDataFields5;
  TDataFields6=record case byte of 0: (p: array[0..232] of byte; v: byte) end; PField8=^TDataFields6;
  TDataFields7=record case byte of 0: (p: array[0..236] of byte; v: byte) end; PField9=^TDataFields7;
  TDataFields8=record case byte of 0: (p: array[0..240] of byte; v: byte) end; PField10=^TDataFields8;
  TDataFields9=record case byte of 0: (p: array[0..244] of byte; v: byte) end; PField11=^TDataFields9;
  TFields=record case byte of 0: (Buf194: array[0..27] of byte; Val: byte); 1: (Buf195: array[0..28] of byte;
Val2: byte); 2: (Buf196: array[0..29] of byte; Val3: byte) end; PFields=^TFields;
  TFields2=record case byte of 0: (Buf194: array[0..27] of byte; Val: byte); 1: (Buf195: array[0..28] of byte;
Val2: byte); 2: (Buf196: array[0..29] of byte; Val3: byte) end; PFields2=^TFields2;
var
  ConfBufView: ZSet absolute ConfBuf;
  ConfBuf2View: ZSet absolute ConfBuf2;
  UtilBufView: ZSet absolute UtilBuf;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  MonthAbbrevBuffer: array[0..1] of TStr3 absolute MonthAbbrev;
  PhonFlag5View: TByteArray247 absolute PhonFlag5;
  HelpBufPtr: pointer absolute HelpBuf;
  ConfFlag15Buffer: array[0..1] of byte absolute ConfFlag15;
  ConfBuf5Buffer: array[0..1] of word absolute ConfBuf5;
  ConfNumCount: longint absolute ConfNum;
  PhonFlag12View: TStr30 absolute PhonFlag12;
  PhonPosnValue: byte absolute PhonPosn;
  PhonPosn2Value: byte absolute PhonPosn2;
  PhonFlag14View: shortint absolute PhonFlag14;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  DialTotalBuffer2: array[0..1] of pointer absolute DialTotal;
  PhonFlag16Buffer: array[0..1] of TByteArray56 absolute PhonFlag16;
  HostFlag26Buffer: array[0..1] of TStr55 absolute HostFlag26;
  PhonBufBuffer: array[0..1] of TStr55 absolute PhonBuf;
  Slot127: array[0..1] of record v: TStr8; f: array[1..47] of byte end absolute PhonBuf;
  ZoneFlagView: TStr1 absolute ZoneFlag;
  DialArea29Buffer: array[0..1] of TStr30 absolute DialArea29;
  ConfBuf7Buffer: array[0..1] of TStr25 absolute ConfBuf7;
  Slot20: array[0..1] of record v: byte; f: array[1..28] of byte end absolute ConfFlag35;
  CallBuf2Buffer: array[0..1] of TStr40 absolute CallBuf2;
  UserBuf5Buffer: array[0..1] of TStr189 absolute UserBuf5;
  Slot42: array[0..1] of record v: TStr30; f: array[1..159] of byte end absolute UserBuf5;
  CallNumValue: byte absolute CallNum;
  EmsiFlag6Word: word absolute EmsiFlag6;
  CallTotal4Index: integer absolute CallTotal4;
  ImpoFlag8Text: string absolute ImpoFlag8;
  UIFlag41Text: string absolute UIFlag41;
  PhonNum5Value: byte absolute PhonNum5;
{ Window for Select user profile to use at login. }
function ShowPhoneBkUser(var Arg): word;
begin
  OpenWindow(CentreCol - 12, 3, CentreCol + 32, 14, ConfFlag30, UserFlag9, 1, 2, HostFlag27,
  ' Select user profile to use at login ');
  WriteColourAt(35, 11, HostFlag27, ' E Edit ');
  UserFlag50 := UserFlag9;
  for CallNum := 1 to 10 do begin
    WriteAt(2, CallNumValue, 'User '+NumberField(CallNum, 2));
  end;
  UserFlag50 := SetuFlag10;
  for CallNum := 1 to 10 do begin
    WriteAt(13, CallNumValue, UserBuf5Buffer[CallNum]);
  end;
  FileFlag32 := byte(Arg);
  repeat
    ConfFlag3 := 1;
    ConfNumCount := 2097221;
    SetHelpTopic('USERSSET.HLP', '');
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, 10, FileFlag32, ConfFlag31, 1, 9, 0);
    if LastKey=13 then begin
      byte(Arg) := FileFlag32;
    end else begin
      if (LastKey=69) or (LastKey=32) then begin
        LastKey := RunWinPick4(13, FileFlag32, SetuFlag10, SetuFlag11, 30, Slot42[FileFlag32].v, ConfBuf2View);
        Slot42[FileFlag32].v := TrimRight(UserBuf5Buffer[FileFlag32]);
        LastKey := 0;
      end;
    end;
  until (LastKey=27) or (LastKey=13);
  CloseWindow;
  ShowPhoneBkUser := LastKey;
  LastKey := 0;
end;
{ Allocate the work area. }
procedure PhoneBkAllocBuffer(Arg: word; Arg2: TByteArray247);
var
  Buf197: array[1..2] of byte;
  Num6: word absolute Buf197;
begin
  if PhonPosn<500 then begin
    if (KeysPosn>0) and (Arg<=KeysPosn) then begin
      inc(KeysPosn);
    end;
    if Arg>(PhonPosn + 1) then begin
      Arg := PhonPosn + 1;
    end;
    if Arg=0 then begin
      Arg := 1;
    end;
    inc(PhonPosn);
    getmem(DialTotalBuffer2[PhonPosn], 249);
    PWordAt02(DialTotalBuffer[PhonPosn])^ := 0;
    for Num6 := word(PhonPosn) - 1 downto Arg do begin
      PField(DialTotalBuffer[Num6 + 1])^ := PField(DialTotalBuffer[Num6])^;
    end;
    PField2(DialTotalBuffer[Arg])^.v := Arg2;
    inc(CallPosn2);
  end;
end;
{ Return the work area to the heap. }
procedure PhoneBkFreeBuffer(Arg: word);
var
  Buf198: array[1..2] of byte;
  Num7: word absolute Buf198;
begin
  for Num7 := Arg to word(PhonPosn) - 1 do begin
    PField(DialTotalBuffer[Num7])^ := PField(DialTotalBuffer[Num7 + 1])^;
  end;
  freemem(DialTotalBuffer2[PhonPosn], 249);
  dec(PhonPosn);
end;
{ Phone bk update. }
procedure PhoneBkUpdate(Arg: word; Arg2: byte);
var
  Val4: byte;
  Val5: byte absolute Val4;
  Buf199: array[1..23] of byte;
  Buf200: array[0..1] of byte absolute Buf199;
  Temp: TStr22 absolute Buf199;
  { Dispatch the phonebook entry. }
  procedure DispatchPhoneBk(Val6: byte);
  begin
    UserFlag50 := SetuFlag10;
    case Val6 of
      1: begin
        ToggleOnOff(75, 2, POctetAt219(DialTotalBuffer[Arg])^.v);
      end;
      2: begin
        ToggleOnOff(75, 3, POctetAt220(DialTotalBuffer[Arg])^.v);
      end;
      3: begin
        ToggleOnOff(75, 4, POctetAt221(DialTotalBuffer[Arg])^.v);
      end;
      4: begin
        SetuNum4 := RunWindows6(53, 3, ConfFlag30, UserFlag9, HostFlag27, POctetAt222(DialTotalBuffer[Arg])^.v);
        PutCellAttr(75, 5, POctetAt222(DialTotalBuffer[Arg])^.v);
      end;
    end;
    LastKey := 0;
  end;
  { Window for View/Edit phone entry. }
  procedure ShowPhoneBkEntry;
  begin
    Val5 := GetDialogs3(POctetAt58(DialTotalBuffer[Arg])^.v);
    with PFields(@PhonFlag16Buffer[Val5])^ do begin
      WriteColourAt(23, 10, SetuFlag10, LongStr(PLongAt59(DialTotalBuffer[Arg])^.v)+' '+LongStr(Val)+chr(Val2)+LongStr(
Val3));
    end;
  end;
begin
  if ReportTermUtilPassword(2)<>0 then begin
    Temp := 'SPDUWOTXF'#0'A'#0#0'L'#0#0#0'N'#0#0#0#0;
    WinPFlag10 := 1;
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, ScreenRows, ConfFlag30, UserFlag9, 3, 0, HostFlag27,
  ' View/Edit phone entry ');
    UserFlag50 := ConfFlag30;
    WriteAt(0, ScreenRows - 2, chr(WindFlag4)+RepeatChar(WindFlag, 78)+chr(WindFlag5));
    if ScreenRows>25 then begin
      WriteAt(0, 23, chr(HelpFlag2)+RepeatChar(WindFlag, 78)+chr(HelpFlag3));
    end;
    WriteAt(21, 0, chr(UserFlag3));
    WriteAt(21, 23, chr(UserFlag4));
    for CallNum := 1 to 22 do begin
      WriteAt(21, CallNumValue, '³');
    end;
    for CallNum := 1 to 6 do begin
      WriteAt(54, CallNumValue, '³');
    end;
    WriteAt(54, 7, 'À'+RepeatChar(196, 24)+'´');
    WriteAt(0, ScreenRows - 1, RepeatChar(32, 80));
    UserFlag50 := UserFlag9;
    WriteAt(56, 2, '1 Local Echo');
    WriteAt(56, 3, '2 StripHigh');
    WriteAt(56, 4, '3 Erase backspace');
    WriteAt(56, 5, '4 Color');
    ColourRect(56, 2, 56, 5, FileFlag14);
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
    ColourRect(2, 1, 2, 4, FileFlag14);
    PutCellAttr(6, 5, FileFlag14);
    PutCellAttr(2, 6, FileFlag14);
    PutCellAttr(2, 7, FileFlag14);
    PutCellAttr(12, 8, FileFlag14);
    PutCellAttr(9, 9, FileFlag14);
    PutCellAttr(2, 11, FileFlag14);
    PutCellAttr(6, 14, FileFlag14);
    WriteAt(23, 20, 'Time used:                Connects   :');
    WriteAt(23, 21, 'Upload kb:                Download kb:');
    WriteAt(23, 22, 'Total    :                This month :');
    WriteAt(31, 15, '.KBD');
    WriteAt(31, 16, '.XLT');
    WriteAt(31, 17, '.CAP');
    WriteAt(31, 18, '.NOT');
    PutCellAttr(2, 18, FileFlag14);
    UserFlag50 := SetuFlag10;
    WriteAt(23, 1, PText255At2(DialTotalBuffer[Arg])^.v);
    WriteAt(23, 2, PText255At33(DialTotalBuffer[Arg])^.v);
    WriteAt(23, 3, PadDialogsDevice(POctetAt58(DialTotalBuffer[Arg])^.v));
    WriteAt(23, 4, UserBuf5Buffer[POctetAt107(DialTotalBuffer[Arg])^.v]);
    WriteAt(23, 5, GetTermUtil4(PText255At78(DialTotalBuffer[Arg])^.v));
    WriteAt(23, 6, ZeroPad((PWordAt103(DialTotalBuffer[Arg])^.v) div 60, 2)+':'+ZeroPad((PWordAt103(
  DialTotalBuffer[Arg])^.v) mod 60,
2)+' - '+ZeroPad((PWordAt105(DialTotalBuffer[Arg])^.v) div 60, 2)+':'+ZeroPad((PWordAt105(DialTotalBuffer[Arg])^.v) mod
  60, 2));
    WriteAt(23, 7, copy(DialogsGet2(Slot20[POctetAt75(DialTotalBuffer[Arg])^.v].v), 1, 12));
    WriteAt(23, 8, DialArea29Buffer[POctetAt77(DialTotalBuffer[Arg])^.v]);
    WriteAt(23, 9, ConfBuf7Buffer[POctetAt76(DialTotalBuffer[Arg])^.v]);
    ShowPhoneBkEntry;
    if (POctetAt190(DialTotalBuffer[Arg])^.v)=0 then begin
      WriteAt(23, 11, 'Autologin disabled');
    end else begin
      WriteAt(23, 11, CallBuf2Buffer[POctetAt190(DialTotalBuffer[Arg])^.v]);
    end;
    WriteAt(23, 12, PText255At108(DialTotalBuffer[Arg])^.v);
    WriteAt(23, 13, PText255At149(DialTotalBuffer[Arg])^.v);
    WriteAt(23, 14, GetConfig(POctetAt191(DialTotalBuffer[Arg])^.v));
    WriteAt(23, 15, PText255At66(DialTotalBuffer[Arg])^.v);
    WriteAt(23, 16, PText255At192(DialTotalBuffer[Arg])^.v);
    WriteAt(23, 17, PText255At201(DialTotalBuffer[Arg])^.v);
    WriteAt(23, 18, PText255At210(DialTotalBuffer[Arg])^.v);
    if (PWordAt223(DialTotalBuffer[Arg])^.v)<>0 then begin
      DaysToDate(PWordAt223(DialTotalBuffer[Arg])^.v, PhonNum5Value);
      WriteAt(23, 19, NumberField(PhonNum7, 2)+'-'+MonthAbbrevBuffer[PhonNum6]+'-'+LongStr(PhonNum5)+'  '+PadCallStat(
  PWordAt225(
DialTotalBuffer[Arg])^.v)+' ('+LongStr(UtilNum3 - (PWordAt223(DialTotalBuffer[Arg])^.v))+' days ago)');
    end;
    WriteAt(36, 20, PadTermEng(PLongAt229(DialTotalBuffer[Arg])^.v));
    WriteAt(64, 20, LongStr(PWordAt227(DialTotalBuffer[Arg])^.v));
    WriteAt(36, 21, LongStr(PLongAt233(DialTotalBuffer[Arg])^.v));
    WriteAt(64, 21, LongStr(PLongAt237(DialTotalBuffer[Arg])^.v));
    WriteAt(36, 22, StrUtilDeleteText4(PLongAt241(DialTotalBuffer[Arg])^.v));
    WriteAt(64, 22, StrUtilDeleteText4(PLongAt245(DialTotalBuffer[Arg])^.v));
    WriteAt(75, 2, OnOff(POctetAt219(DialTotalBuffer[Arg])^.v));
    WriteAt(75, 3, OnOff(POctetAt220(DialTotalBuffer[Arg])^.v));
    WriteAt(75, 4, OnOff(POctetAt221(DialTotalBuffer[Arg])^.v));
    WriteAt(75, 5, 'þ');
    PutCellAttr(75, 5, POctetAt222(DialTotalBuffer[Arg])^.v);
    WriteColourAt(0, ScreenRows - 1, 7, '  ');
    repeat
      SetHelpTopic('PHONEBOO.HLP', '');                                 { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      WinPFlag12 := CentreCol - 37;
      WinPFlag11 := 78;
      if PhonFlag6=1 then begin
        FormatHelpListFiles(30);
        for CallNum := 1 to 22 do begin
          ConfFlag15Buffer[CallNum] := Buf200[CallNum];
        end;
        ConfFlag3 := 1;
        for CallNum := 1 to 4 do begin
          ConfBuf5Buffer[CallNum] := CallNum + 48;
        end;
        ConfTotal3 := 21692755;
        ConfTotal4 := 19988813;
        PhonTotal := 19267593;
        PhonNum := 271;
        LastKey := PickItem(1, 22, PhonFlag7, ConfFlag31, 1, 20, 1);
        if (LastKey>=49) and (LastKey<=52) then begin
          DispatchPhoneBk(LastKey - 48);
        end else begin
          if (LastKey=331) or (LastKey=333) or (LastKey=9) or (LastKey=271) then begin
            PhonFlag6 := 2;
          end else begin
            if LastKey=305 then begin
              if StarFlag5<>0 then begin
                ShowDialogsConfiguration;
              end else begin
                if (POctetAt210(DialTotalBuffer[Arg])^.v)=0 then begin
                  ShowErrorMessage('No notefile defined', 1);
                end else begin
                  if (ReportDialogsEditor(PhonArea2+PText255At210(DialTotalBuffer[Arg])^.v+'.NOT'))<>0 then begin
                  end;
                end;
              end;
            end else begin
              if LastKey=294 then begin
                if (POctetAt201(DialTotalBuffer[Arg])^.v)=0 then begin
                  ShowErrorMessage('No capturefile defined for this entry', 1);
                end else begin
                  if (ReportDialogsEditor(SetuArea2+PText255At201(DialTotalBuffer[Arg])^.v+'.CAP'))<>0 then begin
                  end;
                end;
              end else begin
                if ((LastKey<>27) and (LastKey<>339)) or (((PhonFlag7=15) or (PhonFlag7=16) or (PhonFlag7=18)) and (
LastKey=339)) then begin
                  case PhonFlag7 of
                    1: begin
                      SetuNum4 := GetTermEng3(23, 1, 30, PText30At2(DialTotalBuffer[Arg])^.v);
                    end;
                    2: begin
                      SetuNum4 := GetTermEng3(23, 2, 24, PText24At33(DialTotalBuffer[Arg])^.v);
                    end;
                    3: begin
                      ShowDialogsDevice(50, POctetAt58(DialTotalBuffer[Arg])^.v);
                      WriteColourAt(23, 3, SetuFlag10, PadDialogsDevice(POctetAt58(DialTotalBuffer[Arg])^.v));
                      ShowPhoneBkEntry;
                    end;
                    4: begin
                      SetuNum4 := ShowPhoneBkUser(POctetAt107(DialTotalBuffer[Arg])^.v);
                      WriteColourAt(23, 4, SetuFlag10, PadRight(UserBuf5Buffer[POctetAt107(DialTotalBuffer[Arg])^.v],
  30));
                    end;
                    5: begin
                      SetDialogsPassword(POctetAt78(DialTotalBuffer[Arg])^.v);
                      UserFlag2 := 0;
                      repeat
                        SetuNum4 := RunWinPick4(23, 5, SetuFlag10, SetuFlag11, 24, PText24At78(DialTotalBuffer[Arg])^.v,
  ConfBuf2View);
                      until (SetuNum4=27) or ((DialogsAllocBufferPassword(POctetAt78(DialTotalBuffer[Arg])^.v, 24))<>0);
                      UserFlag2 := 1;
                      if (POctetAt78(DialTotalBuffer[Arg])^.v)=0 then begin
                        fillchar(POctetAt78(DialTotalBuffer[Arg])^.v, 25, 0);
                      end;
                      WriteAt(23, 5, PadRight(GetTermUtil4(PText255At78(DialTotalBuffer[Arg])^.v), 24));
                    end;
                    6: begin
                      ImpoFlag8Text := ZeroPad((PWordAt103(DialTotalBuffer[Arg])^.v) div 60, 2)+':'+ZeroPad((PWordAt103(
DialTotalBuffer[Arg])^.v) mod 60, 2);
                      SetuNum4 := RunWinPick4(23, 6, SetuFlag10, SetuFlag11, 5, ImpoFlag8Text, ConfBufView+[58]);
                      TermEngCopyText(ImpoFlag8Text, POctetAt103(DialTotalBuffer[Arg])^.v);
                      WriteColourAt(23, 6, SetuFlag10, ZeroPad((PWordAt103(DialTotalBuffer[Arg])^.v) div 60, 2)+':'+
  ZeroPad((PWordAt103(
DialTotalBuffer[Arg])^.v) mod 60, 2));
                      if SetuNum4<>27 then begin
                        ImpoFlag8Text := ZeroPad((PWordAt105(DialTotalBuffer[Arg])^.v) div 60, 2)+':'+ZeroPad((PWordAt105(
DialTotalBuffer[Arg])^.v) mod 60, 2);
                        SetuNum4 := RunWinPick4(31, 6, SetuFlag10, SetuFlag11, 5, ImpoFlag8Text, ConfBufView+[58]);
                        TermEngCopyText(ImpoFlag8Text, POctetAt105(DialTotalBuffer[Arg])^.v);
                        WriteColourAt(31, 6, SetuFlag10, ZeroPad((PWordAt105(DialTotalBuffer[Arg])^.v) div 60, 2)+':'+
  ZeroPad((PWordAt105(
DialTotalBuffer[Arg])^.v) mod 60, 2));
                      end;
                    end;
                    7: begin
                      ShowConfigTerminal(POctetAt75(DialTotalBuffer[Arg])^.v, 0, 1);
                      WriteColourAt(23, 7, SetuFlag10, PadRight(copy(DialogsGet2(Slot20[POctetAt75(
  DialTotalBuffer[Arg])^.v].v), 1,
12), 12));
                    end;
                    8: begin
                      ShowConfigDial(POctetAt77(DialTotalBuffer[Arg])^.v);
                      WriteColourAt(23, 8, SetuFlag10, PadRight(DialArea29Buffer[POctetAt77(DialTotalBuffer[Arg])^.v],
  30));
                    end;
                    9: begin
                      ShowConfigDial2(POctetAt76(DialTotalBuffer[Arg])^.v);
                      WriteColourAt(23, 9, SetuFlag10, PadRight(ConfBuf7Buffer[POctetAt76(DialTotalBuffer[Arg])^.v], 25));
                    end;
                    10: begin
                      CallStatUpdate(24, PField3(DialTotalBuffer[Arg])^.v);
                      ShowPhoneBkEntry;
                    end;
                    11: begin
                      CallStatUpdate4(POctetAt190(DialTotalBuffer[Arg])^.v);
                      UserFlag50 := SetuFlag10;
                      if (POctetAt190(DialTotalBuffer[Arg])^.v)=0 then begin
                        WriteAt(23, 11, PadRight('Autologin disabled', 40));
                      end else begin
                        WriteAt(23, 11, PadRight(CallBuf2Buffer[POctetAt190(DialTotalBuffer[Arg])^.v], 40));
                      end;
                      LastKey := 0;
                    end;
                    12: begin
                      SetuNum4 := GetTermEng3(23, 12, 40, PText40At108(DialTotalBuffer[Arg])^.v);
                    end;
                    13: begin
                      SetuNum4 := GetTermEng3(23, 13, 40, PText40At149(DialTotalBuffer[Arg])^.v);
                    end;
                    14: begin
                      ShowConfigDownload(POctetAt191(DialTotalBuffer[Arg])^.v);
                      WriteColourAt(23, 14, SetuFlag10, PadRight(GetConfig(POctetAt191(DialTotalBuffer[Arg])^.v), 47));
                    end;
                    15: begin
                      if LastKey=339 then begin
                        POctetAt66(DialTotalBuffer[Arg])^.v := 0;
                      end else begin
                        RunConfig3('Keyboards', PhonArea2, 'KBD', 0, POctetAt66(DialTotalBuffer[Arg])^.v);
                      end;
                      WriteColourAt(23, 15, SetuFlag10, PadRight(PText255At66(DialTotalBuffer[Arg])^.v, 8));
                    end;
                    16: begin
                      if LastKey=339 then begin
                        PField4(DialTotalBuffer[Arg])^.v := 0;
                      end else begin
                        TermUIWriteBlock(PField4(DialTotalBuffer[Arg])^.v);
                      end;
                      WriteColourAt(23, 16, SetuFlag10, PadRight(PText255At192(DialTotalBuffer[Arg])^.v, 8));
                    end;
                    17: begin
                      if (POctetAt201(DialTotalBuffer[Arg])^.v)=0 then begin
                        PField5(DialTotalBuffer[Arg])^.v := UpperString(copy(TrimChars(PText255At2(
  DialTotalBuffer[Arg])^.v,
ConfBuf2View-[48..57, 65..90, 97..122]), 1, 8));
                      end;
                      UserFlag := 1;
                      SetuNum4 := RunWinPick4(23, 17, SetuFlag10, SetuFlag11, 8, PField5(DialTotalBuffer[Arg])^.v,
  ConfBuf2View-UtilBufView);
                      UserFlag := 0;
                    end;
                    18: begin
                      if StarFlag5<>0 then begin
                        ShowDialogsConfiguration;
                      end else begin
                        if LastKey=339 then begin
                          POctetAt210(DialTotalBuffer[Arg])^.v := 0;
                        end else begin
                          RunConfig3('Note files', PhonArea2, 'NOT', 0, POctetAt210(DialTotalBuffer[Arg])^.v);
                        end;
                        WriteColourAt(23, 18, SetuFlag10, PadRight(PText255At210(DialTotalBuffer[Arg])^.v, 8));
                      end;
                    end;
                    19: begin
                      PWordAt223(DialTotalBuffer[Arg])^.v := 0;
                      PWordAt225(DialTotalBuffer[Arg])^.v := 0;
                      UserFlag50 := SetuFlag10;
                      ProcessWindows3(23, 19, 32, 40);
                    end;
                    20: begin
                      WriteAt(36, 20, RepeatChar(32, 9));
                      SetuNum4 := DrawWinPick6(36, 20, SetuFlag10, SetuFlag11, 8, 99999999, PField7(
  DialTotalBuffer[Arg])^.v);
                      WriteAt(36, 20, PadTermEng(PLongAt229(DialTotalBuffer[Arg])^.v));
                      if SetuNum4<>27 then begin
                        SetuNum4 := DrawWinPick4(64, 20, SetuFlag10, SetuFlag11, 5, 65535, PField6(
  DialTotalBuffer[Arg])^.v);
                      end;
                    end;
                    21: begin
                      SetuNum4 := DrawWinPick6(36, 21, SetuFlag10, SetuFlag11, 8, 99999999, PField8(
  DialTotalBuffer[Arg])^.v);
                      if SetuNum4<>27 then begin
                        SetuNum4 := DrawWinPick6(64, 21, SetuFlag10, SetuFlag11, 8, 99999999, PField9(
  DialTotalBuffer[Arg])^.v);
                      end;
                    end;
                    22: begin
                      SetuNum4 := DrawWinPick7(36, 22, SetuFlag10, SetuFlag11, 8, 99999999, PField10(
  DialTotalBuffer[Arg])^.v);
                      if SetuNum4<>27 then begin
                        SetuNum4 := DrawWinPick7(64, 22, SetuFlag10, SetuFlag11, 8, 99999999, PField11(
  DialTotalBuffer[Arg])^.v);
                      end;
                    end;
                  end;
                  LastKey := 0;
                end;
              end;
            end;
          end;
        end;
      end else begin
        if PhonFlag6=2 then begin
          for CallNum := 1 to 4 do begin
            ConfFlag15Buffer[CallNum] := CallNum + 48;
          end;
          ConfFlag3 := 1;
          ConfNumCount := 21823819;
          PhonTotal := 17760265;
          FormatHelpListFiles(31);
          LastKey := PickItem(2, 4, PhonFlag8, ConfFlag31, 58, 72, 1);
          if (LastKey=331) or (LastKey=333) or (LastKey=9) or (LastKey=271) then begin
            PhonFlag6 := 1;
          end else begin
            if LastKey<>27 then begin
              DispatchPhoneBk(PhonFlag8);
            end;
          end;
        end;
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
  end;
end;
{ Fold the text to upper case. }
procedure UpperPhoneBk(Arg: string);
var
  Buf201: array[1..2] of byte;
  Val7: byte absolute Buf201;
  Num8: word absolute Buf201;
begin
  for Num8 := 1 to PhonPosn do begin
    PWordAt02(DialTotalBuffer[Num8])^ := 0;
  end;
  if ((TOctetView5(Arg).v)<>0) and (GetStrUtil8(ConfBuf2View-[32, 44, 48..57, 59], Arg)<>0) then begin
    Arg := UpperString(Arg);
    for Num8 := 1 to PhonPosn do begin
      if (pos(Arg, UpperString(PText255At2(DialTotalBuffer[Num8])^.v)))<>0 then begin
        PWordAt02(DialTotalBuffer[Num8])^ := 65535;
      end;
    end;
  end else begin
    Arg := ReplaceChars(Arg, [44, 59], 32);
    Num8 := 1;
    repeat
      UIFlag41Text := WordAt(Arg, Val7);
      if (LeadingNumber(UIFlag41Text)>0) and (PhonPosn>=LeadingNumber(UIFlag41Text)) then begin
        PWordAt02(DialTotalBuffer[word(LeadingNumber(UIFlag41Text))])^ := 65535;
      end;
      inc(Num8);
    until UIFlag41=0;
  end;
end;
{ Phone bk update. }
procedure PhoneBkUpdate2(Arg: integer);
var
  Val4: byte;
  Val5: byte absolute Val4;
  { Phone bk update. }
  procedure PhoneBkUpdate3(Val6: byte);
  var
    Buf202: array[1..2] of byte;
    Idx: integer absolute Buf202;
    Buf203: array[1..22] of byte;
    Val8: byte absolute Buf203;
    Temp2: TStr20 absolute Buf203;
    Val9: byte;
    Val10: byte absolute Val9;
    Temp3: shortint absolute Val9; label Branch;
    { Write the text in the active window. }
    procedure DrawPhoneBk(TCharArray1: word; Temp4: word);
    var
      Val11: byte;
      Val12: byte absolute Val11;
    begin
      if Temp4>0 then begin
        if (PWordAt02(DialTotalBuffer[Temp4])^)<>0 then begin
          ImpoFlag8Text := chr(FileFlag15);
        end else begin
          ImpoFlag8Text := ' ';
        end;
        ImpoFlag8Text := ImpoFlag8Text+NumberField(Temp4, 3)+'  '+PadRight(PText255At2(DialTotalBuffer[Temp4])^.v, 30)+
  ' ';
        case PhonFlag15 of
          1: begin
            ImpoFlag8Text := ImpoFlag8Text+PadRight(PText255At33(DialTotalBuffer[Temp4])^.v, 25);
            if (POctetAt33(DialTotalBuffer[Temp4])^.v)<>0 then begin
              Val12 := GetDialogs3(POctetAt58(DialTotalBuffer[Temp4])^.v);
              with PFields2(@PhonFlag16Buffer[Val12])^ do begin
                ImpoFlag8Text := ImpoFlag8Text+NumberField(PLongAt59(DialTotalBuffer[Temp4])^.v, 7)+' '+LongStr(Val)+'-'+
  chr(Val2)+
'-'+LongStr(Val3)+' ';
              end;
              if (POctetAt219(DialTotalBuffer[Temp4])^.v)<>0 then begin
                ImpoFlag8Text := ImpoFlag8Text+'E';
              end else begin
                ImpoFlag8Text := ImpoFlag8Text+' ';
              end;
              if (POctetAt220(DialTotalBuffer[Temp4])^.v)<>0 then begin
                ImpoFlag8Text := ImpoFlag8Text+'S';
              end else begin
                ImpoFlag8Text := ImpoFlag8Text+' ';
              end;
              if (POctetAt221(DialTotalBuffer[Temp4])^.v)<>0 then begin
                ImpoFlag8Text := ImpoFlag8Text+' ';
              end else begin
                ImpoFlag8Text := ImpoFlag8Text+'R';
              end;
            end;
          end;
          2: begin
            ImpoFlag8Text := ImpoFlag8Text+PText255At108(DialTotalBuffer[Temp4])^.v;
          end;
          3: begin
            ImpoFlag8Text := ImpoFlag8Text+PText255At149(DialTotalBuffer[Temp4])^.v;
          end;
          4: begin
            ImpoFlag8Text := ImpoFlag8Text+PadRight(GetTermUtil4(PText255At78(DialTotalBuffer[Temp4])^.v), 28)+PadRight(
  ZeroPad((
PWordAt103(DialTotalBuffer[Temp4])^.v) div 60, 2)+ZoneFlagView+ZeroPad((PWordAt103(DialTotalBuffer[Temp4])^.v) mod 60, 2),
  5)+' - '+PadRight(
ZeroPad((PWordAt105(DialTotalBuffer[Temp4])^.v) div 60, 2)+ZoneFlagView+ZeroPad((PWordAt105(DialTotalBuffer[Temp4])^.v)
  mod 60, 2), 5);
          end;
          5: begin
            ImpoFlag8Text := ImpoFlag8Text+PadRight(UserBuf5Buffer[POctetAt107(DialTotalBuffer[Temp4])^.v], 32);
            if (POctetAt201(DialTotalBuffer[Temp4])^.v)<>0 then begin
              ImpoFlag8Text := ImpoFlag8Text+chr(FileFlag15);
            end else begin
              ImpoFlag8Text := ImpoFlag8Text+' ';
            end;
            ImpoFlag8Text := ImpoFlag8Text+'   ';
            if (POctetAt210(DialTotalBuffer[Temp4])^.v)<>0 then begin
              ImpoFlag8Text := ImpoFlag8Text+chr(FileFlag15);
            end;
          end;
          6: begin
            ImpoFlag8Text := ImpoFlag8Text+PadRight(copy(DialArea29Buffer[POctetAt77(DialTotalBuffer[Temp4])^.v], 1, 30),
  31)+copy(
ConfBuf7Buffer[POctetAt76(DialTotalBuffer[Temp4])^.v], 1, 11);
          end;
          7: begin
            if (PWordAt223(DialTotalBuffer[Temp4])^.v)=0 then begin
              ImpoFlag8Text := ImpoFlag8Text+RepeatChar(32, 30);
            end else begin
              DaysToDate(PWordAt223(DialTotalBuffer[Temp4])^.v, PhonNum5Value);
              ImpoFlag8Text := ImpoFlag8Text+NumberField(PhonNum7, 2)+'-'+MonthAbbrevBuffer[PhonNum6]+'-'+NumberField(
  PhonNum5, 2)+'  '+
PadCallStat(PWordAt225(DialTotalBuffer[Temp4])^.v)+'  ';
              case UtilNum3 - (PWordAt223(DialTotalBuffer[Temp4])^.v) of
                0: begin
                  ImpoFlag8Text := ImpoFlag8Text+'      Today';
                end;
                1: begin
                  ImpoFlag8Text := ImpoFlag8Text+'  Yesterday';
                end;
                else begin
                  ImpoFlag8Text := ImpoFlag8Text+'       '+NumberField(UtilNum3 - (PWordAt223(DialTotalBuffer[Temp4])^.v),
  4);
                end;
              end;
            end;
            if (PWordAt227(DialTotalBuffer[Temp4])^.v)>0 then begin
              ImpoFlag8Text := ImpoFlag8Text+'   '+NumberField(PWordAt227(DialTotalBuffer[Temp4])^.v, 8);
            end;
          end;
          8: begin
            if (PLongAt229(DialTotalBuffer[Temp4])^.v)<>0 then begin
              ImpoFlag8Text := ImpoFlag8Text+PadRight(PadTermEng(PLongAt229(DialTotalBuffer[Temp4])^.v), 9);
            end else begin
              ImpoFlag8Text := ImpoFlag8Text+'         ';
            end;
            ImpoFlag8Text := ImpoFlag8Text+'  ';
            if (PLongAt241(DialTotalBuffer[Temp4])^.v)<>0 then begin
              ImpoFlag8Text := ImpoFlag8Text+StrUtilDeleteText4(PLongAt241(DialTotalBuffer[Temp4])^.v);
            end else begin
              ImpoFlag8Text := ImpoFlag8Text+'        ';
            end;
            ImpoFlag8Text := ImpoFlag8Text+'   ';
            if (PLongAt237(DialTotalBuffer[Temp4])^.v)<>0 then begin
              ImpoFlag8Text := ImpoFlag8Text+NumberField(PLongAt237(DialTotalBuffer[Temp4])^.v, 8);
            end else begin
              ImpoFlag8Text := ImpoFlag8Text+'        ';
            end;
            ImpoFlag8Text := ImpoFlag8Text+'   ';
            if (PLongAt233(DialTotalBuffer[Temp4])^.v)<>0 then begin
              ImpoFlag8Text := ImpoFlag8Text+NumberField(PLongAt233(DialTotalBuffer[Temp4])^.v, 8);
            end else begin
              ImpoFlag8Text := ImpoFlag8Text+'        ';
            end;
          end;
          9: begin
            ImpoFlag8Text := ImpoFlag8Text+copy(DialogsGet2(Slot20[POctetAt75(DialTotalBuffer[Temp4])^.v].v), 1, 12)+
  '   '+PadDialogsDevice(
POctetAt58(DialTotalBuffer[Temp4])^.v);
          end;
        end;
        UserFlag50 := POctetAt222(DialTotalBuffer[Temp4])^.v;
        if (Val5<>0) and (PhonNum2<>0) and (((PWordAt223(DialTotalBuffer[Temp4])^.v) + PhonNum2)<UtilNum3) and ((
  PWordAt223(
DialTotalBuffer[Temp4])^.v)<>0) then begin
          UserFlag50 := UserFlag50 or 128;
        end;
        WriteAt(1, TCharArray1 + 3, PadRight(ImpoFlag8Text, 80));
      end;
    end;
    { Write the text in the active window. }
    procedure DrawPhoneBkName;
    begin
      UserFlag50 := TranFlag9;
      WriteAt(1, 1, chr(PhonFlag3)+RepeatChar(32, 78)+chr(PhonFlag4));
      ImpoFlag8Text := ' '+PhonArea4+' ';
      if PhonFlag12<>0 then begin
        ImpoFlag8Text := ImpoFlag8Text+'( '+PhonFlag12View+' ) ';
      end;
      WriteAt((80 - ImpoFlag8) shr 1, 1, ImpoFlag8Text);
      ImpoFlag8 := 0;
      WriteAt(1, 2, chr(PhonFlag3)+'  #  Name ');
      case PhonFlag15 of
        1: begin
          ImpoFlag8Text := ImpoFlag8Text+'Phone Number                Baud Comm.';
        end;
        2: begin
          ImpoFlag8Text := ImpoFlag8Text+'Comment 1';
        end;
        3: begin
          ImpoFlag8Text := ImpoFlag8Text+'Comment 2';
        end;
        4: begin
          ImpoFlag8Text := ImpoFlag8Text+'Password                    Opening hours';
        end;
        5: begin
          ImpoFlag8Text := ImpoFlag8Text+'Username to use at login        Cap Note';
        end;
        6: begin
          ImpoFlag8Text := ImpoFlag8Text+'Prefix                         Suffix';
        end;
        7: begin
          ImpoFlag8Text := ImpoFlag8Text+'   Last called        Days ago   Connects';
        end;
        8: begin
          ImpoFlag8Text := ImpoFlag8Text+'Time used     '+StrUtilCopyData(CallArea, 5)+'  Downloads    Uploads';
        end;
        9: begin
          ImpoFlag8Text := ImpoFlag8Text+'Terminal       Device';
        end;
      end;
      WriteAt(38, 2, PadRight(ImpoFlag8Text, 42)+chr(PhonFlag4));
      WriteAt(28, 2, '°°°°°°°°° ');
      UserFlag50 := TranFlag10;
      WriteAt(PhonFlag15 + 27, 2, #29);
    end;
    { Write the text in the active window. }
    procedure DrawPhoneBk2;
    begin
      UserFlag50 := TranFlag9;
      WriteAt(12, 2, '°°°°°°°°°°°°°°° ');
      Idx := 1;
      if PhonPosn>0 then begin
        CallTotal3 := PhonPosn2;
        CallTotal4 := PhonPosn;
        CallTotal3 := (CallTotal3 * 100) div CallTotal4;
        CallTotal4 := (CallTotal3 * 15) div 100;
        Idx := CallTotal4Index;
        if Idx<1 then begin
          Idx := 1;
        end;
        if Idx>15 then begin
          Idx := 15;
        end;
      end;
      if PhonPosn=1 then begin
        Idx := 1;
      end;
      if PhonPosn2=1 then begin
        Idx := 1;
      end;
      UserFlag50 := TranFlag10;
      WriteAt(Idx + 11, 2, #18);
    end;
    { Paint phone bk. }
    procedure PaintPhoneBk;
    begin
      ColourRect(1, PhonFlag14View + 3, 80, PhonFlag14View + 3, TranFlag11);
    end;
    { Call the phonebook entry. }
    procedure RunPhoneBk2;
    begin
      DrawPhoneBk(PhonFlag14View, PhonPosn2);
    end;
    { Allow for the current screen height. }
    procedure RunPhoneBk3;
    begin
      if PhonFlag14View>1 then begin
        RunPhoneBk2;
        dec(PhonFlag14);
        dec(PhonPosn2);
        PaintPhoneBk;
      end else begin
        if PhonPosn2>1 then begin
          RunPhoneBk2;
          DispatchWindows(2, 1, 4, 80, ScreenRows - 3, 1, TranFlag10);
          dec(PhonPosn2);
          DrawPhoneBk(PhonFlag14View, PhonPosn2);
          PaintPhoneBk;
        end;
      end;
    end;
    { Allow for the current screen height. }
    procedure RunPhoneBk4;
    begin
      if PhonPosn2<PhonPosn then begin
        if PhonFlag14View<Temp3 then begin
          RunPhoneBk2;
          inc(PhonFlag14);
          inc(PhonPosn2);
          PaintPhoneBk;
        end else begin
          RunPhoneBk2;
          DispatchWindows(1, 1, 4, 80, ScreenRows - 3, 1, TranFlag10);
          inc(PhonPosn2);
          DrawPhoneBk(PhonFlag14View, PhonPosn2);
          PaintPhoneBk;
        end;
      end;
    end;
    { Process the phonebook entry. }
    procedure ProcessPhoneBk;
    var
      Buf204: array[1..2] of byte;
      Idx2: integer absolute Buf204;
    begin
      if PhonPosn2>PhonPosn then begin
        PhonPosn2 := PhonPosn;
      end;
      if PhonPosn2<1 then begin
        PhonPosn2 := 1;
      end;
      if PhonFlag14View>PhonPosn2 then begin
        PhonFlag14 := PhonPosn2Value;
      end else begin
        if PhonFlag14View>Temp3 then begin
          PhonFlag14 := Val10;
        end;
      end;
      if PhonFlag14View<1 then begin
        PhonFlag14 := 1;
      end;
      if PhonPosn=0 then begin
        ProcessWindows2(1, 4, 80, Temp3 + 3, TranFlag10, 32);
      end else begin
        for Idx2 := 1 to Temp3 do begin
          if ((PhonPosn2 - PhonFlag14View) + Idx2)<=PhonPosn then begin
            DrawPhoneBk(Idx2, (PhonPosn2 - PhonFlag14View) + Idx2);
          end else begin
            ProcessWindows2(1, Idx2 + 3, 80, Idx2 + 3, TranFlag10, 32);
          end;
        end;
      end;
      PaintPhoneBk;
      DrawPhoneBk2;
    end;
    { Set the phonebook entry. }
    procedure SetPhoneBk;
    begin
      if PhonPosn2>1 then begin
        if Temp3<PhonPosn2 then begin
          dec(PhonPosn2, Temp3);
        end else begin
          PhonPosn2 := 1;
        end;
        PhonFlag14 := 1;
        ProcessPhoneBk;
      end;
    end;
    { Set the phonebook entry. }
    procedure SetPhoneBk2;
    begin
      if PhonPosn2<PhonPosn then begin
        inc(PhonPosn2, Temp3);
        if PhonPosn2>PhonPosn then begin
          PhonPosn2 := PhonPosn;
        end;
        if Temp3<PhonPosn then begin
          PhonFlag14 := Val10;
        end else begin
          PhonFlag14 := PhonPosnValue;
        end;
        ProcessPhoneBk;
      end;
    end;
    { Allow for the current screen height. }
    function ClosePhoneBkDial(TCharArray1: byte; Temp4: string): byte;
    begin
      ClosePhoneBkDial := 0;
      WinPFlag8 := 0;
      LastKey := ShowTermUtil2(Temp4, 'Quick dialing, enter numbers/keyword to dial', 60, ConfBuf2View);
      if LastKey=27 then begin
        TOctetView5(Temp4).v := 0;
      end;
      LastKey := 0;
      if (TOctetView5(Temp4).v)<>0 then begin
        if (PhonFlag16<>0) and ((ScreenRows=43) or (ScreenRows=50)) then begin
          RunWindows8;
          SetDialogs2;
          RunTermEng6(DialFlag17, DialFlag18);
        end;
        UpperPhoneBk(Temp4);
        if TCharArray1<>0 then begin
          CloseWindow;
        end;
        RunDialer(1);
        ClosePhoneBkDial := 1;
      end;
    end;
    { Window for Speed search. }
    procedure PhoneBkAllocBufferEntry;
    begin
      if (PhonPosn>0) and (PhonPosn2<=PhonPosn) then begin
        FidoFlag25 := 1;
        if ((POctetAt2(DialTotalBuffer[PhonPosn2])^.v)<>0) or ((POctetAt33(DialTotalBuffer[PhonPosn2])^.v)<>0) then begin
          FidoFlag25 := ConfirmChoice('Delete entry ?', 0, 1);
        end;
        if FidoFlag25<>0 then begin
          PhoneBkFreeBuffer(PhonPosn2);
          if PhonPosn2=KeysPosn then begin
            KeysPosn := -1;
          end else begin
            if (KeysPosn>0) and (PhonPosn2<KeysPosn) then begin
              dec(KeysPosn);
            end;
          end;
        end;
      end;
    end;
  begin
    inc(PhonFlag);
    if (SetuFlag34<>0) and (ClosePhoneBkDial(0, '')<>0) then begin
      exit;
    end;
    OpenWindow(1, 1, ScreenCols, ScreenRows, ConfFlag30, UserFlag9, 0, 0, HostFlag27, '');
    if (PhonFlag16<>0) and (ScreenRows=25) then begin
      RunWindows9;
    end;
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, ScreenRows, TranFlag10, TranFlag10, 0, 0, 0, '');
    RunWindows4;
    WinPFlag10 := 1;
    DrawPhoneBkName;
    DrawPhoneBk2;
    UserFlag50 := TranFlag9;
    WriteAt(1, 3, 'Û'+RepeatChar(220, 78)+'Û');
    WriteAt(1, ScreenRows - 2, 'Û'+RepeatChar(223, 78)+'Û');
    FileFlag32 := ReadCellAttr(1, 1) xor 8;
    ImpoFlag8Text := '^'+LongStr(FileFlag32);
    UIFlag41Text := '^'+LongStr(TranFlag9);
    WriteAt(1, ScreenRows - 1, chr(PhonFlag3)+RepeatChar(32, 78)+chr(PhonFlag4));
    WindowsCopyText(3, ScreenRows - 1, ImpoFlag8Text+#24#25#27#26+UIFlag41Text+'  '+ImpoFlag8Text+'Ins'+UIFlag41Text+'/'+
  ImpoFlag8Text+'Del'+
UIFlag41Text+'  '+ImpoFlag8Text+'A'+UIFlag41Text+'dd  '+ImpoFlag8Text+'E'+UIFlag41Text+'dit/View  '+ImpoFlag8Text+'D'+
  UIFlag41Text+
'ial  '+ImpoFlag8Text+'M'+UIFlag41Text+'anual  '+ImpoFlag8Text+'F'+UIFlag41Text+'ind    Tagging: '+ImpoFlag8Text+'Space'+
UIFlag41Text+', '+ImpoFlag8Text+'+-*'+UIFlag41Text+' All');
    WriteAt(1, ScreenRows, chr(PhonFlag3)+RepeatChar(32, 78)+chr(PhonFlag4));
    WindowsCopyText(3, ScreenRows, ImpoFlag8Text+'S'+UIFlag41Text+'ort '+ImpoFlag8Text+'I'+UIFlag41Text+'mport '+
  ImpoFlag8Text+'P'+
UIFlag41Text+'honebook '+ImpoFlag8Text+'O'+UIFlag41Text+'ther'+' '+ImpoFlag8Text+'G'+UIFlag41Text+'lobal Sa'+
  ImpoFlag8Text+'v'+
UIFlag41Text+'e Voiceca'+ImpoFlag8Text+'l'+UIFlag41Text+'l '+ImpoFlag8Text+'C'+UIFlag41Text+'opy'+' Cap'+ImpoFlag8Text+
  't'+
UIFlag41Text+'ure '+ImpoFlag8Text+'N'+UIFlag41Text+'ote'+' '+ImpoFlag8Text+'W'+UIFlag41Text+'arndays');
    Val10 := ScreenRows - 6;
    if PhonFlag14View>Temp3 then begin
      PhonFlag14 := Val10;
    end;
    ProcessPhoneBk;
    repeat
      SetHelpTopic('PHONEBOO.HLP', '');                                 { Select help for this screen. }
      DrawPhoneBk2;
      MoveCursor(7, PhonFlag14View + 3);
      StartClock(6);
      if WinPFlag7<>0 then begin
        RunMouseDrv15;
      end;
      while (GetMouseDrv3=0) and (HostFlag7=0) do begin
        if (EngNum5>0) and (EngNum5<ElapsedSecs(6)) then begin
          RunTermUI7(1);
        end;
        if (UINum5>0) and (UINum5<ElapsedSecs(6)) then begin
          HostFlag7 := 250;
        end;
        RunTaskEnv2;
      end;
      if KeyReady<>0 then begin
        LastKey := ReadKeyCode;
      end else begin
        if GetMouseDrv<>0 then begin
          LastKey := GetMouseDrv2;
        end;
      end;
      if LastKey=60928 then begin
        LastKey := 27;
      end;
      RunMouseDrv16;
      case LastKey of
        315: begin
          ShowContextHelp;
        end;
        61184: begin
          if (PhonFlag10=2) and (PhonFlag9>=(CentreCol - 12)) and (PhonFlag9<=(CentreCol - 4)) then begin
            PhonFlag15 := PhonFlag9 - (CentreCol - 13);
            DrawPhoneBkName;
            ProcessPhoneBk;
          end else begin
            if (PhonFlag10=2) and (PhonFlag9>=(CentreCol - 28)) and (PhonFlag9<=(CentreCol - 14)) then begin
              CallNum := PhonFlag9 - (CentreCol - 29);
              if CallNum<>Idx then begin
                if CallNum<=Idx then begin
                  SetPhoneBk;
                end else begin
                  SetPhoneBk2;
                end;
                ProcessPhoneBk;
              end;
            end else begin
              if PhonFlag10>3 then begin
                dec(PhonFlag10, 3);
                if (PhonFlag10<=PhonPosn) and (PhonFlag10<=Temp3) then begin
                  if PhonFlag10<PhonFlag14View then begin
                    dec(PhonPosn2, PhonFlag14View - PhonFlag10);
                    dec(PhonFlag14, byte(PhonFlag14View - PhonFlag10));
                  end else begin
                    if PhonFlag10>PhonFlag14View then begin
                      inc(PhonPosn2, PhonFlag10 - PhonFlag14View);
                      inc(PhonFlag14, byte(PhonFlag10 - PhonFlag14View));
                    end;
                  end;
                  LastKey := 13;
                end;
              end;
            end;
          end;
        end;
        328: begin
          RunPhoneBk3;
        end;
        336: begin
          RunPhoneBk4;
        end;
        329: begin
          SetPhoneBk;
        end;
        337: begin
          SetPhoneBk2;
        end;
        331: begin
          dec(PhonFlag15);
          if PhonFlag15<1 then begin
            PhonFlag15 := 9;
          end;
          DrawPhoneBkName;
          ProcessPhoneBk;
        end;
        333: begin
          inc(PhonFlag15);
          if PhonFlag15>9 then begin
            PhonFlag15 := 1;
          end;
          DrawPhoneBkName;
          ProcessPhoneBk;
        end;
        327: begin
          if PhonPosn2>1 then begin
            PhonPosn2 := 1;
            PhonFlag14 := 1;
            ProcessPhoneBk;
          end else begin
            PhonFlag15 := 1;
            DrawPhoneBkName;
            ProcessPhoneBk;
          end;
        end;
        335: begin
          if PhonPosn2<PhonPosn then begin
            if Temp3<PhonPosn then begin
              PhonFlag14 := Val10;
            end else begin
              PhonFlag14 := PhonPosnValue;
            end;
            PhonPosn2 := PhonPosn;
            ProcessPhoneBk;
          end else begin
            PhonFlag15 := 9;
            DrawPhoneBkName;
            ProcessPhoneBk;
          end;
        end;
        32: begin
          if PhonPosn>0 then begin
            PWordAt02(DialTotalBuffer[PhonPosn2])^ := not (PWordAt02(DialTotalBuffer[PhonPosn2])^);
            DrawPhoneBk(PhonFlag14View, PhonPosn2);
            PaintPhoneBk;
            if FileFlag16<>0 then begin
              RunPhoneBk4;
            end;
          end;
        end;
        42: begin
          for CallNum := 1 to PhonPosn do begin
            if (PWordAt02(DialTotalBuffer[CallNum])^)=0 then begin
              PWordAt02(DialTotalBuffer[CallNum])^ := 65535;
            end else begin
              PWordAt02(DialTotalBuffer[CallNum])^ := 0;
            end;
          end;
          ProcessPhoneBk;
        end;
        43: begin
          for CallNum := 1 to PhonPosn do begin
            if (PWordAt02(DialTotalBuffer[CallNum])^)=0 then begin
              PWordAt02(DialTotalBuffer[CallNum])^ := 65535;
            end;
          end;
          ProcessPhoneBk;
        end;
        45: begin
          for CallNum := 1 to PhonPosn do begin
            PWordAt02(DialTotalBuffer[CallNum])^ := 0;
          end;
          ProcessPhoneBk;
        end;
        48..57: begin
          if (PhonPosn>0) and ((ClosePhoneBkDial(1, chr(WinPFlag9)))<>0) then begin
            exit;
          end;
        end;
        65, 97: begin
          if (ReportTermUtilPassword(2)<>0) and (PhonPosn<500) then begin
            inc(PhonPosn);
            getmem(DialTotalBuffer2[PhonPosn], 249);                    { Allocate the work area. }
            PhoneImpClearBuffer(POctetAt2(DialTotalBuffer[PhonPosn])^.v);
            PWordAt02(DialTotalBuffer[PhonPosn])^ := 0;
            if PhonPosn>1 then begin
              POctetAt222(DialTotalBuffer[PhonPosn])^.v := POctetAt222(DialTotalBuffer[PhonPosn - 1])^.v;
            end;
            CallPosn2 := PhonPosn;
            ProcessPhoneBk;
          end;
        end;
        338: begin
          if (ReportTermUtilPassword(2)<>0) and (PhonPosn<500) then begin
            PhoneImpClearBuffer(PhonFlag5);
            PhoneBkAllocBuffer(PhonPosn2, PhonFlag5View);
            if PhonPosn2>1 then begin
              POctetAt222(DialTotalBuffer[PhonPosn2])^.v := POctetAt222(DialTotalBuffer[PhonPosn2 - 1])^.v;
            end;
            PWordAt02(DialTotalBuffer[PhonPosn2])^ := 0;
            ProcessPhoneBk;
          end;
        end;
        339: begin
          if (ReportTermUtilPassword(2)<>0) and (PhonPosn>0) then begin
            EmsiFlag6Word := 0;
            for CallNum := 1 to PhonPosn do begin
              if (PWordAt02(DialTotalBuffer[CallNum])^)<>0 then begin
                inc(EmsiFlag6Word);
              end;
            end;
            if EmsiFlag6Word>0 then begin
              CallNum := ShowDialogs2('WARNING '+LongStr(EmsiFlag6Word)+' entries has been tagged',
'Delete all tagged entries', 'Delete this entry only', 'Skip', 3, 3);
              if CallNum=1 then begin
                if (ConfirmChoice('Are you sure to delete ALL '+LongStr(EmsiFlag6Word)+' entries', 0, 0))<>0 then begin
                  for CallNum := PhonPosn downto 1 do begin
                    if (PWordAt02(DialTotalBuffer[CallNum])^)<>0 then begin
                      PhoneBkFreeBuffer(CallNum);
                    end;
                  end;
                  KeysPosn := -1;
                end;
              end else begin
                if CallNum=2 then begin
                  PhoneBkAllocBufferEntry;
                end;
              end;
            end else begin
              PhoneBkAllocBufferEntry;
            end;
            CallPosn2 := PhonPosn;
            CallPosn := 1;
            ProcessPhoneBk;
          end;
        end;
        83, 115: begin
          if (ReportTermUtilPassword(2)<>0) and (PhonPosn>0) then begin
            ShowPhoneSrtMenu;
            ProcessPhoneBk;
          end;
        end;
        86, 118: begin
          if PhoneIOWriteBlockPhonebook(1)<>0 then begin
            ShowErrorMessage('Phonebook saved', 1);
          end;
        end;
        79, 111: begin
          RunCallStat2;
          DrawPhoneBkName;
        end;
        71, 103: begin
          if (ReportTermUtilPassword(2)<>0) and (PhonPosn>0) then begin
            CallStatUpdate3;
            ProcessPhoneBk;
          end;
        end;
        73, 105: begin
          if ReportTermUtilPassword(2)<>0 then begin
            RunPhoneImp;
            ProcessPhoneBk;
            DrawPhoneBkName;
          end;
        end;
        69, 101: begin
          if PhonPosn>0 then begin
            PhoneBkUpdate(PhonPosn2, 0);
            ProcessPhoneBk;
          end;
        end;
        67, 99: begin
          if (ReportTermUtilPassword(2)<>0) and (PhonPosn>0) then begin
            CallStatUpdate2;
            ProcessPhoneBk;
            DrawPhoneBkName;
          end;
        end;
        70, 102: begin
          if PhonPosn>0 then begin
            CallNum := 1;
            ImpoFlag7 := EngFlag6;
            EngFlag6 := 0;
            Val8 := 0;
            LastKey := 0;
            repeat
              OpenWindow(CentreCol - 12, 10, CentreCol + 12, 12, TranFlag4, TranFlag4, 3, 1, TranFlag5, ' Speed search ');
              WriteColourAt(3, 2, TranFlag4, ' Ctrl-Enter = Next ');
              RunWindows3;
              UserFlag50 := TranFlag5;
              ProcessWindows3(2, 1, 32, 20);
              MoveCursor(2, 1);
              write(output, Temp2);
              LastKey := ReadKeyCode;
              if LastKey=10 then begin
                inc(CallNum);
              end else begin
                if LastKey>255 then begin
                  goto Branch;
                end;
                if (LastKey=8) and (Val8<>0) then begin
                  delete(Temp2, Val8, 1);
                  CallNum := 1;
                end else begin
                  if (Val8<21) and (LastKey>31) then begin
                    Temp2 := Temp2+chr(WinPFlag9);
                    CallNum := 1;
                  end;
                end;
              end;
              Branch: ;
              Temp2 := UpperString(Temp2);
              CloseWindow;
              RunWindows4;
              if Val8<>0 then begin
                FidoFlag25 := 0;
                while (CallNum<=PhonPosn) and (FidoFlag25=0) do begin
                  if ((pos(Temp2, UpperString(PText255At2(DialTotalBuffer[CallNum])^.v)))<>0) or ((pos(Temp2, UpperString(
PText255At33(DialTotalBuffer[CallNum])^.v)))<>0) or ((pos(Temp2, UpperString(PText255At78(
  DialTotalBuffer[CallNum])^.v)))<>0) or ((pos(
Temp2, UpperString(PText255At108(DialTotalBuffer[CallNum])^.v)))<>0) or ((pos(Temp2, UpperString(PText255At149(
DialTotalBuffer[CallNum])^.v)))<>0) then begin
                    FidoFlag25 := 1;
                  end else begin
                    inc(CallNum);
                  end;
                end;
                if FidoFlag25<>0 then begin
                  PhonPosn2 := CallNum;
                  if Temp3>=PhonPosn then begin
                    PhonFlag14 := PhonPosn2Value;
                  end else begin
                    if (PhonPosn - PhonPosn2)>=Temp3 then begin
                      PhonFlag14 := 1;
                    end else begin
                      PhonFlag14 := Temp3 - (PhonPosn - PhonPosn2);
                    end;
                  end;
                  ProcessPhoneBk;
                  DrawPhoneBk2;
                end;
              end;
            until (LastKey=13) or (LastKey=27) or (LastKey=328) or (LastKey=336) or (Val8=0);
            if LastKey<>13 then begin
              LastKey := 0;
            end;
            EngFlag6 := ImpoFlag7;
          end;
        end;
        77, 109: begin
          if ReportTermUtilPassword(2)<>0 then begin
            LastKey := 4096;
          end;
        end;
        80, 112: begin
          if ReportTermUtilPassword(2)<>0 then begin
            FidoFlag25 := 0;
            if KeysPosn<>(-1) then begin
              FidoFlag25 := ConfirmChoice('You are still online a system in this phonebook, assume hangup ?', 0, 0);
              if FidoFlag25<>0 then begin
                ReportDialogsCarrier(0);
                FidoFlag25 := 1;
              end;
            end else begin
              FidoFlag25 := 1;
            end;
            if FidoFlag25<>0 then begin
              SetHelpTopic('PHONEBOO.HLP', '^hP^n');                    { Select help for this screen. }
              HelpBufPtr := @ShowContextHelp;
              ImpoFlag8Text := PhonArea4;
              RunConfig2(ImpoFlag8Text);
              if ImpoFlag8Text<>PhonArea4 then begin
                if PhonBufBuffer[XferFlag22]<>ImpoFlag8Text then begin
                  FidoFlag25 := 1;
                  if SetuFlag64<>0 then begin
                    FidoFlag25 := ConfirmChoice('Use as default book for '+HostFlag26Buffer[XferFlag22], 0, 0);
                  end;
                  if FidoFlag25<>0 then begin
                    Slot127[XferFlag22].v := ImpoFlag8Text;
                  end;
                end;
                if FidoFlag27<>0 then begin
                  PhoneIOWriteBlockPhonebook(0);
                end;
                PhonArea4 := ImpoFlag8Text;
                PhoneIOReadBlockPhonebook;
                if FidoFlag27<>0 then begin
                  DrawPhoneBkName;
                  ProcessPhoneBk;
                end else begin
                  LastKey := 65520;
                end;
              end;
            end;
          end;
        end;
        84, 116, 294: begin
          if PhonPosn>0 then begin
            if (POctetAt201(DialTotalBuffer[PhonPosn2])^.v)=0 then begin
              ShowErrorMessage('No capturefile defined for this entry', 1);
            end else begin
              ImpoFlag8Text := SetuArea2+PText255At201(DialTotalBuffer[PhonPosn2])^.v+'.CAP';
              if (ReportDialogsEditor(ImpoFlag8Text)<>0) and ((ConfirmChoice('Delete '+NamePart(ImpoFlag8Text), 0,
  0))<>0) then begin
                EraseFile(ImpoFlag8Text);
              end;
            end;
          end;
        end;
        78, 110, 305: begin
          if StarFlag5<>0 then begin
            ShowDialogsConfiguration;
          end else begin
            if PhonPosn>0 then begin
              if (POctetAt210(DialTotalBuffer[PhonPosn2])^.v)=0 then begin
                ShowErrorMessage('No notefile defined for this entry', 1);
              end else begin
                if (ReportDialogsEditor(PhonArea2+PText255At210(DialTotalBuffer[PhonPosn2])^.v+'.NOT'))<>0 then begin
                end;
              end;
            end;
          end;
        end;
        292: begin
          ShellInDirectory(SetuArea3);
        end;
        119, 87: begin
          Val5 := byte(Val5=0);
          ProcessPhoneBk;
          if (Val5<>0) and (PhonNum2>0) then begin
            TimeTermUtil4('Flashing entries has not been called in '+LongStr(PhonNum2)+' days', 30, 1);
          end;
        end;
        301: begin
          ConfirmTermEng;
        end;
      end;
    until ((((WinPFlag9 in [13, 27, 68, 76, 100, 108]) and (PhonFlag2=0)) or (LastKey=65520) or (LastKey=4096)) and (
PhonPosn>0)) or ((LastKey=27) and (PhonPosn=0)) or (LastKey=65535) or (HostFlag7<>0);
    CloseWindow;
    if (PhonFlag16<>0) and ((ScreenRows=43) or (ScreenRows=50)) then begin
      RunWindows8;
      SetDialogs2;
      RunTermEng6(DialFlag17, DialFlag18);
    end;
    CloseWindow;
    if (Val6<>0) or (LastKey=4096) then begin
      if (WinPFlag9 in [13, 68, 100]) and (PhonFlag2=0) and (PhonPosn>0) then begin
        RunDialer(1);
      end else begin
        if (LastKey<>27) and ((DialFlag7<>0) or (GetApCom3(EngTotal)<>0)) then begin
          ShowErrorMessage('You are allready online, hangup first', 1);
        end else begin
          if LastKey=4096 then begin
            DialerFindFileNumber(Val6);
          end else begin
            if (WinPFlag9 in [76, 108]) and (PhonFlag2=0) and (PhonPosn>0) then begin
              ShowDialerCall(1);
            end;
          end;
        end;
      end;
    end else begin
      if LastKey<>27 then begin
        ShowErrorMessage('You cannot call from here', 1);
      end;
    end;
  end;
begin
  if FidoFlag27=0 then begin
    PhoneIOReadBlockPhonebook;
  end;
  if FidoFlag27<>0 then begin
    if maxavail<16384 then begin
      ShowErrorMessage('Not enough memory', 1);
    end else begin
      if Arg<0 then begin
        Val5 := 0;
        repeat
          PhoneBkUpdate3(byte(Arg<>(-2)));
        until LastKey<>4095;
        if (PhonFlag>189) and (StarFlag2<>0) and (ElapsedSecs(1)>30) then begin
          TermUtilAllocBuffer;
        end;
      end else begin
        if PhonPosn>0 then begin
          if Arg<=PhonPosn then begin
            PhonPosn2 := Arg;
          end;
          RunDialer(1);
        end;
      end;
      EngFlag11 := 0;
      StartClock(6);                                                    { Mark the start of the interval. }
    end;
  end;
end;
begin
  PhonFlag6 := 1;
  PhonFlag7 := 1;
  PhonFlag8 := 1;
  PhoneIOReadDate;
  FidoFlag27 := 0;
end.
