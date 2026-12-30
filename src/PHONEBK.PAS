{ Phonebook records and selection. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit PhoneBk;
interface
uses TTypes;
procedure UpperPhoneBk(Arg: string);
procedure ReportPhoneBkMemory(Arg: integer);
procedure RunPhoneBk(Arg: word; Arg2: byte);
function ShowPhoneBkUser(var Arg): word;
procedure PhoneBkAllocBuffer(Arg: word; Arg2: TByteArray247);
procedure PhoneBkFreeBuffer(Arg: word);
procedure PhoneBkAllocBufferMenu;
procedure ShowPhoneBk(var Arg);
procedure ShowPhoneBk2(Arg: byte; var Arg2);
procedure ShowPhoneBkPassword;
procedure RunPhoneBk5(Arg: byte);
implementation
uses Dos, Overlay, TermCnst, TermVars, TermMain, Config, TermHelp, Dialogs, TermUI, PhoneIO, PhoneImp, TermUtil, Dialer,
  CallStat, HelpList, PhoneSrt, TermEng, FileUtil, ApCom, WinPick, KeyInput, TaskEnv, Windows, MouseDrv, MenuFmt, StrUtil,
  Calendar, OpCrt;
type
TBlock0=TByteArray249; PField=^TBlock0;
  TBlock21=record case byte of 0: (p: array[0..32] of byte; v: array[0..1] of byte) end; PField2=^TBlock21;
  TBlock2=record case byte of 0: (p: array[0..1] of byte; v: TByteArray247) end; PField3=^TBlock2;
  TDataFields=record case byte of 0: (p: array[0..58] of byte; v: byte) end; PField4=^TDataFields;
  TDataFields2=record case byte of 0: (p: array[0..191] of byte; v: byte) end; PField5=^TDataFields2;
  TDataFields3=record case byte of 0: (p: array[0..200] of byte; v: TStr8) end; PField6=^TDataFields3;
  TDataFields4=record case byte of 0: (p: array[0..226] of byte; v: byte) end; PField7=^TDataFields4;
  TDataFields5=record case byte of 0: (p: array[0..228] of byte; v: byte) end; PField8=^TDataFields5;
  TDataFields6=record case byte of 0: (p: array[0..232] of byte; v: byte) end; PField9=^TDataFields6;
  TDataFields7=record case byte of 0: (p: array[0..236] of byte; v: byte) end; PField10=^TDataFields7;
  TDataFields8=record case byte of 0: (p: array[0..240] of byte; v: byte) end; PField11=^TDataFields8;
  TDataFields9=record case byte of 0: (p: array[0..244] of byte; v: byte) end; PField12=^TDataFields9;
  TFields=record case byte of 0: (Buf190: array[0..27] of byte; Val: byte); 1: (Buf191: array[0..28] of byte;
Val2: byte); 2: (Buf192: array[0..29] of byte; Val3: byte) end; PFields=^TFields;
  TFields2=record case byte of 0: (Buf190: array[0..27] of byte; Val: byte); 1: (Buf191: array[0..28] of byte;
Val2: byte); 2: (Buf192: array[0..29] of byte; Val3: byte) end; PFields2=^TFields2;
var
  PhoneKeysBuffer: array[0..1] of byte absolute PhoneKeys;
  ConfigCharsView: ZSet absolute ConfigChars;
  AllCharsView: ZSet absolute AllChars;
  UtilityCharsView: ZSet absolute UtilityChars;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  MonthAbbrevBuffer: array[0..1] of TStr3 absolute MonthAbbrev;
  ConfTotal2Buffer: array[0..1] of longint absolute ConfTotal2;
  PhonFlag7View: TByteArray247 absolute PhonFlag7;
  PhonFlag11View: shortint absolute PhonFlag11;
  PhonFlag12View: TStr20 absolute PhonFlag12;
  HelpBufPtr: pointer absolute HelpBuf;
  ConfFlag4Buffer: array[0..1] of byte absolute ConfFlag4;
  ConfFlag14Buffer: array[0..1] of byte absolute ConfFlag14;
  ConfBuf5Buffer: array[0..1] of word absolute ConfBuf5;
  ConfNumCount: longint absolute ConfNum;
  PhonFlag18View: TStr30 absolute PhonFlag18;
  PhonPosnValue: byte absolute PhonPosn;
  PhonPosn2Value: byte absolute PhonPosn2;
  PhonFlag20View: shortint absolute PhonFlag20;
  PhonPosn3Value: byte absolute PhonPosn3;
  PhonPosn4Value: byte absolute PhonPosn4;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  DialTotalBuffer2: array[0..1] of pointer absolute DialTotal;
  PhonFlag22Buffer: array[0..1] of TByteArray56 absolute PhonFlag22;
  SetuFlag29Buffer: array[0..1] of TStr55 absolute SetuFlag29;
  PhonBuf2Buffer: array[0..1] of TStr55 absolute PhonBuf2;
  Slot131: array[0..1] of record v: TStr8; f: array[1..47] of byte end absolute PhonBuf2;
  ZoneFlagView: TStr1 absolute ZoneFlag;
  DialArea29Buffer: array[0..1] of TStr30 absolute DialArea29;
  ConfBuf7Buffer: array[0..1] of TStr25 absolute ConfBuf7;
  Slot19: array[0..1] of record v: byte; f: array[1..28] of byte end absolute ConfFlag32;
  Slot132: array[0..1] of record v: byte; f: array[1..40] of byte end absolute PhonBuf3;
  PhonBuf3Buffer: array[0..1] of TStr40 absolute PhonBuf3;
  EmsiBuf3Buffer: array[0..1] of TStr40 absolute EmsiBuf3;
  UserBuf5Buffer: array[0..1] of TStr189 absolute UserBuf5;
  Slot43: array[0..1] of record v: TStr30; f: array[1..159] of byte end absolute UserBuf5;
  FileNum19Value: byte absolute FileNum19;
  EmsiFlag5Word: word absolute EmsiFlag5;
  CallTotal3Value: byte absolute CallTotal3;
  CallTotal4Value: byte absolute CallTotal4;
  CallTotal4Index: integer absolute CallTotal4;
  ImpoFlag7Text: string absolute ImpoFlag7;
  UIFlag45Text: string absolute UIFlag45;
  PhonNum5Value: byte absolute PhonNum5;
{ Window for Select user profile to use at login. }
function ShowPhoneBkUser(var Arg): word;
begin
  OpenWindow(CentreCol - 12, 3, CentreCol + 32, 14, SetuFlag31, SetuFlag33, 1, 2, SetuFlag32,
  ' Select user profile to use at login ');
  WriteColourAt(35, 11, SetuFlag32, ' E Edit ');
  UserFlag51 := SetuFlag33;
  for FileNum19 := 1 to 10 do begin
    WriteAt(2, FileNum19Value, 'User '+NumberField(FileNum19, 2));
  end;
  UserFlag51 := SetuFlag34;
  for FileNum19 := 1 to 10 do begin
    WriteAt(13, FileNum19Value, UserBuf5Buffer[FileNum19]);
  end;
  PhonFlag40 := byte(Arg);
  repeat
    ConfFlag3 := 1;
    ConfNumCount := 2097221;
    SetHelpTopic('USERSSET.HLP', '');
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, 10, PhonFlag40, SetuFlag36, 1, 9, 0);
    if LastKey=13 then begin
      byte(Arg) := PhonFlag40;
    end else begin
      if (LastKey=69) or (LastKey=32) then begin
        LastKey := RunWinPick4(13, PhonFlag40, SetuFlag34, SetuFlag35, 30, Slot43[PhonFlag40].v, AllCharsView);
        Slot43[PhonFlag40].v := TrimRight(UserBuf5Buffer[PhonFlag40]);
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
  Buf193: array[1..2] of byte;
  Num6: word absolute Buf193;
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
    PField3(DialTotalBuffer[Arg])^.v := Arg2;
    inc(PhonPosn4);
  end;
end;
{ Return the work area to the heap. }
procedure PhoneBkFreeBuffer(Arg: word);
var
  Buf194: array[1..2] of byte;
  Num7: word absolute Buf194;
begin
  for Num7 := Arg to word(PhonPosn) - 1 do begin
    PField(DialTotalBuffer[Num7])^ := PField(DialTotalBuffer[Num7 + 1])^;
  end;
  freemem(DialTotalBuffer2[PhonPosn], 249);
  dec(PhonPosn);
end;
{ Window for Copy/Move menu. }
procedure PhoneBkAllocBufferMenu;
var
  Buf195: array[1..128] of byte;
  Temp: file absolute Buf195;
  Temp2: FByte absolute Buf195;
begin
  OpenWindow(CentreCol + 5, 2, CentreCol + 38, 10, SetuFlag31, SetuFlag33, 3, 2, SetuFlag32, ' Copy/Move menu ');
  UserFlag51 := SetuFlag33;
  WriteAt(2, 1, 'Set Range (    -    )');
  WriteAt(2, 2, 'Copy range  -=>');
  WriteAt(2, 3, 'Move range  -=>');
  WriteAt(2, 4, 'Copy tagged -=>');
  WriteAt(2, 5, 'Move tagged -=>');
  WriteAt(2, 6, 'Copy range  -=> Other book');
  WriteAt(2, 7, 'Copy tagged -=> Other book');
  UserFlag51 := SetuFlag34;
  WriteAt(13, 1, NumberField(PhonPosn3, 4));
  WriteAt(18, 1, LongStr(PhonPosn4));
  assign(Temp, 'TERMINAT.TMP');
  repeat
    SetHelpTopic('PHONEBOO.HLP', '^hC^n');
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, 7, PhonFlag37, SetuFlag36, 1, 0, 0);
    if LastKey<>27 then begin
      case PhonFlag37 of
        1: begin
          UserFlag51 := SetuFlag34;
          SetuNum5 := DrawWinPick5(13, 1, SetuFlag34, SetuFlag35, 4, 500, PhonPosn3Value);
          if SetuNum5<>27 then begin
            SetuNum5 := DrawWinPick5(18, 1, SetuFlag34, SetuFlag35, 4, 500, PhonPosn4Value);
          end;
          if PhonPosn4>PhonPosn then begin
            PhonPosn4 := PhonPosn;
          end;
          if PhonPosn3>PhonPosn4 then begin
            PhonPosn3 := PhonPosn4;
          end;
          UserFlag51 := SetuFlag34;
          WriteAt(13, 1, NumberField(PhonPosn3, 4));
          WriteAt(18, 1, PadRight(LongStr(PhonPosn4), 4));
        end;
        2..5: begin
          FileNum19 := 0;
          SetuNum5 := DrawWinPick4(18, PhonFlag37, SetuFlag34, SetuFlag35, 3, PhonPosn + 1, FileNum19Value);
          if (SetuNum5<>27) and (FileNum19>0) then begin
            rewrite(Temp, 247);
            FidoNum3 := ioresult;
            if FidoNum3=0 then begin
              if (PhonFlag37 in [2, 4]) and (((PhonPosn4 - PhonPosn3) + PhonPosn)>500) then begin
                ShowErrorMessage('Not room in phonebook', 1);
              end else begin
                if PhonFlag37 in [2..3] then begin
                  for SetuNum5 := PhonPosn4 downto PhonPosn3 do begin
                    {$I+}write(Temp2, POctetAt2(DialTotalBuffer[SetuNum5])^.v); {$I-}
                  end;
                  if PhonFlag37=3 then begin
                    for SetuNum5 := PhonPosn4 downto PhonPosn3 do begin
                      PhoneBkFreeBuffer(SetuNum5);
                    end;
                  end;
                end else begin
                  for SetuNum5 := PhonPosn downto 1 do begin
                    if (PWordAt02(DialTotalBuffer[SetuNum5])^)<>0 then begin
                      {$I+}write(Temp2, POctetAt2(DialTotalBuffer[SetuNum5])^.v); {$I-}
                    end;
                  end;
                  if PhonFlag37=5 then begin
                    for SetuNum5 := PhonPosn downto 1 do begin
                      if (PWordAt02(DialTotalBuffer[SetuNum5])^)<>0 then begin
                        PhoneBkFreeBuffer(SetuNum5);
                      end;
                    end;
                  end;
                end;
                reset(Temp, 247);
                {$I+}while (byte(eof(Temp)))=0 do begin{$I-}
                  {$I+}read(Temp2, PhonFlag7); {$I-}
                  PhoneBkAllocBuffer(FileNum19, PhonFlag7View);
                end;
                {$I+}close(Temp); {$I-}
                {$I+}erase(Temp); {$I-}
              end;
            end;
          end;
        end;
        6..7: begin
          if PhonFlag37=7 then begin
            EmsiFlag5Word := 0;
            for FileNum19 := 1 to PhonPosn do begin
              if (PWordAt02(DialTotalBuffer[FileNum19])^)<>0 then begin
                inc(EmsiFlag5Word);
              end;
            end;
          end else begin
            EmsiFlag5Word := 1;
          end;
          if EmsiFlag5Word>0 then begin
            rewrite(Temp, 247);
            FidoNum3 := ioresult;
            if FidoNum3=0 then begin
              if PhonFlag37=6 then begin
                for FileNum19 := PhonPosn3 to PhonPosn4 do begin
                  {$I+}write(Temp2, POctetAt2(DialTotalBuffer[FileNum19])^.v); {$I-}
                end;
              end else begin
                for FileNum19 := 1 to PhonPosn do begin
                  if (PWordAt02(DialTotalBuffer[FileNum19])^)<>0 then begin
                    {$I+}write(Temp2, POctetAt2(DialTotalBuffer[FileNum19])^.v); {$I-}
                  end;
                end;
              end;
              {$I+}close(Temp); {$I-}
              if FidoFlag26<>0 then begin
                PhoneIOWriteBlockPhonebook(0);
              end;
              ImpoFlag7Text := PhonArea4;
              RunConfig2(PhonArea4);
              if ImpoFlag7Text<>PhonArea4 then begin
                PhoneIOReadBlockPhonebook;
                reset(Temp, 247);
                if ioresult=0 then begin
                  {$I+}while ((byte(eof(Temp)))=0) and (PhonPosn<500) do begin{$I-}
                    {$I+}inc(PhonPosn); {$I-}
                    getmem(DialTotalBuffer2[PhonPosn], 249);            { Allocate the work area. }
                    PWordAt02(DialTotalBuffer[PhonPosn])^ := 65535;
                    {$I+}read(Temp2, POctetAt2(DialTotalBuffer[PhonPosn])^.v); {$I-}
                  end;
                  {$I+}close(Temp); {$I-}
                  {$I+}erase(Temp); {$I-}
                  if PhonPosn>=500 then begin
                    ShowErrorMessage('Phone book is full, not all copied', 1);
                  end;
                end;
              end;
            end else begin
              ShowErrorMessage('Dos error : '+FormatDialogsError(FidoNum3), 1);
            end;
          end else begin
            ShowErrorMessage('No entries has been tagged', 1);
          end;
        end;
      end;
      if PhonFlag37>1 then begin
        LastKey := 27;
      end;
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
end;
{ Window for Select autologin method. }
procedure ShowPhoneBk(var Arg);
begin
  FileNum19 := 16;
  while (FileNum19>0) and (Slot132[FileNum19].v=0) do begin
    dec(FileNum19);
  end;
  OpenWindow(CentreCol - 39, 3, CentreCol + 40, FileNum19 + 5, SetuFlag31, SetuFlag33, 1, 0, SetuFlag32,
  ' Select autologin method ');
  WriteColourAt(68, FileNum19 + 2, SetuFlag32, ' E Edit ');
  UserFlag51 := SetuFlag34;
  WriteAt(2, 1, 'Autologin disabled');
  for SetuNum5 := 1 to FileNum19 do begin
    WriteAt(2, SetuNum5 + 1, PhonBuf3Buffer[SetuNum5]);
    WriteAt(40, SetuNum5 + 1, EmsiBuf3Buffer[SetuNum5]);
  end;
  PhonFlag40 := byte(Arg) + 1;
  if PhonFlag40>(FileNum19 + 1) then begin
    PhonFlag40 := FileNum19 + 1;
  end;
  ConfFlag2 := 0;
  for SetuNum5 := 1 to 16 do begin
    if Slot132[SetuNum5].v=0 then begin
      ConfFlag4Buffer[SetuNum5 + 1] := 0;
    end;
  end;
  SetHelpTopic('LOGINSCR.HLP', '');
  HelpBufPtr := @ShowContextHelp;
  repeat
    ConfFlag3 := 1;
    ConfNum := 69;
    SetHelpTopic('USERSSET.HLP', '');                                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, FileNum19 + 1, PhonFlag40, SetuFlag36, 1, 0, 0);
    if LastKey=13 then begin
      byte(Arg) := PhonFlag40 - 1;
    end else begin
      if (LastKey=69) and (PhonFlag40>1) then begin
        LastKey := RunWinPick4(40, PhonFlag40, SetuFlag34, SetuFlag35, 38, EmsiBuf3Buffer[PhonFlag40 - 1], AllCharsView);
        LastKey := 0;
      end;
    end;
  until (LastKey=27) or (LastKey=13);
  CloseWindow;
end;
{ Window for BaudRate. }
procedure ShowPhoneBk2(Arg: byte; var Arg2);
var
  Val4: byte;
  Val5: byte absolute Val4;
begin
  OpenWindow(Arg, 2, Arg + 13, 23, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' BaudRate ');
  UserFlag51 := SetuFlag33;
  for Arg := 1 to 20 do begin
    WriteAt(4, Arg, NumberField(ConfTotal2Buffer[Arg], 6));
  end;
  Val5 := 1;
  for Arg := 1 to 20 do begin
    if ConfTotal2Buffer[Arg]=longint(Arg2) then begin
      Val5 := Arg;
    end;
  end;
  if PickItem(1, 20, Val5, SetuFlag36, 1, 0, 0)=13 then begin
    longint(Arg2) := ConfTotal2Buffer[Val5];
  end else begin
    LastKey := 65535;
  end;
  CloseWindow;
end;
{ Window for Global edit. }
procedure ShowPhoneBkPassword;
begin
  PhonFlag2 := 0;
  OpenWindow(CentreCol + 4, 1, CentreCol + 39, 25, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, ' Global edit ');
  UserFlag51 := SetuFlag33;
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
  UserFlag51 := SetuFlag34;
  WriteAt(13, 1, NumberField(PhonPosn3, 4));
  WriteAt(18, 1, LongStr(PhonPosn4));
  WriteAt(30, 2, YesNo(PhonFlag2));
  WriteAt(30, 14, LongStr(PhonFlag13));
  repeat
    SetHelpTopic('PHONEBOO.HLP', '^hG^n');                              { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, 23, PhonFlag36, SetuFlag36, 1, 0, 0);
    if LastKey<>27 then begin
      case PhonFlag36 of
        1: begin
          UserFlag51 := SetuFlag34;
          SetuNum5 := DrawWinPick5(13, 1, SetuFlag34, SetuFlag35, 4, 500, PhonPosn3Value);
          if SetuNum5<>27 then begin
            SetuNum5 := DrawWinPick5(18, 1, SetuFlag34, SetuFlag35, 4, 500, PhonPosn4Value);
          end;
          if PhonPosn4>PhonPosn then begin
            PhonPosn4 := PhonPosn;
          end;
          if PhonPosn3>PhonPosn4 then begin
            PhonPosn3 := PhonPosn4;
          end;
          UserFlag51 := SetuFlag34;
          WriteAt(13, 1, NumberField(PhonPosn3, 4));
          WriteAt(18, 1, PadRight(LongStr(PhonPosn4), 4));
        end;
        2: begin
          ToggleYesNo(30, 2, PhonFlag2);
        end;
        3: begin
          CallTotal3 := ConfTotal5;
          CallTotal4 := ConfTotal5;
          ShowPhoneBk2(60, CallTotal3Value);
          if LastKey<>65535 then begin
            ShowPhoneBk2(60, CallTotal4Value);
            if (LastKey<>65535) and ((ConfirmChoice('Replace '+LongStr(CallTotal3)+' with '+LongStr(CallTotal4)+' ?', 0,
0))<>0) then begin
              for FileNum19 := PhonPosn3 to PhonPosn4 do begin
                if ((PhonFlag2=0) or ((PhonFlag2<>0) and ((PWordAt02(DialTotalBuffer[FileNum19])^)<>0))) and ((PLongAt59(
DialTotalBuffer[FileNum19])^.v)=CallTotal3) then begin
                  PLongAt59(DialTotalBuffer[FileNum19])^.v := CallTotal4;
                end;
              end;
            end;
          end;
        end;
        4: begin
          CallTotal3 := ConfTotal5;
          ShowPhoneBk2(60, CallTotal3Value);
          if (LastKey<>65535) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then begin
            for FileNum19 := PhonPosn3 to PhonPosn4 do begin
              if (PhonFlag2=0) or ((PhonFlag2<>0) and ((PWordAt02(DialTotalBuffer[FileNum19])^)<>0)) then begin
                PLongAt59(DialTotalBuffer[FileNum19])^.v := CallTotal3;
              end;
            end;
          end;
        end;
        5: begin
          PhonFlag40 := XferFlag22;
          ShowDialogsDevice(50, PhonFlag40);
          if (LastKey<>65535) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then begin
            for FileNum19 := PhonPosn3 to PhonPosn4 do begin
              if (PhonFlag2=0) or ((PhonFlag2<>0) and ((PWordAt02(DialTotalBuffer[FileNum19])^)<>0)) then begin
                POctetAt58(DialTotalBuffer[FileNum19])^.v := PhonFlag40;
              end;
            end;
          end;
        end;
        6: begin
          PhonFlag40 := 1;
          ShowPhoneBk(PhonFlag40);
          if (LastKey<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then begin
            for FileNum19 := PhonPosn3 to PhonPosn4 do begin
              if (PhonFlag2=0) or ((PhonFlag2<>0) and ((PWordAt02(DialTotalBuffer[FileNum19])^)<>0)) then begin
                POctetAt190(DialTotalBuffer[FileNum19])^.v := PhonFlag40;
              end;
            end;
          end;
        end;
        7: begin
          PhonFlag40 := 1;
          ShowConfigDownload(PhonFlag40);
          if (LastKey<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then begin
            for FileNum19 := PhonPosn3 to PhonPosn4 do begin
              if (PhonFlag2=0) or ((PhonFlag2<>0) and ((PWordAt02(DialTotalBuffer[FileNum19])^)<>0)) then begin
                POctetAt191(DialTotalBuffer[FileNum19])^.v := PhonFlag40;
              end;
            end;
          end;
        end;
        8: begin
          PhonFlag40 := KeysFlag17;
          if (ShowPhoneBkUser(PhonFlag40)<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then begin
            for FileNum19 := PhonPosn3 to PhonPosn4 do begin
              if (PhonFlag2=0) or ((PhonFlag2<>0) and ((PWordAt02(DialTotalBuffer[FileNum19])^)<>0)) then begin
                POctetAt107(DialTotalBuffer[FileNum19])^.v := PhonFlag40;
              end;
            end;
          end;
        end;
        9: begin
          PhonFlag40 := InfoFlag20;
          SetuNum5 := RunWindows6(55, 6, SetuFlag31, SetuFlag33, SetuFlag32, PhonFlag40);
          if (SetuNum5<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then begin
            for FileNum19 := PhonPosn3 to PhonPosn4 do begin
              if (PhonFlag2=0) or ((PhonFlag2<>0) and ((PWordAt02(DialTotalBuffer[FileNum19])^)<>0)) then begin
                POctetAt222(DialTotalBuffer[FileNum19])^.v := PhonFlag40;
              end;
            end;
          end;
        end;
        10: begin
          PhonFlag40 := StarFlag22;
          ShowConfigTerminal(PhonFlag40, 0, 1);
          if (LastKey<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then begin
            for FileNum19 := PhonPosn3 to PhonPosn4 do begin
              if (PhonFlag2=0) or ((PhonFlag2<>0) and ((PWordAt02(DialTotalBuffer[FileNum19])^)<>0)) then begin
                POctetAt75(DialTotalBuffer[FileNum19])^.v := PhonFlag40;
              end;
            end;
          end;
        end;
        11: begin
          PhonFlag40 := 1;
          ShowConfigDial(PhonFlag40);
          if (LastKey<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then begin
            for FileNum19 := PhonPosn3 to PhonPosn4 do begin
              if (PhonFlag2=0) or ((PhonFlag2<>0) and ((PWordAt02(DialTotalBuffer[FileNum19])^)<>0)) then begin
                POctetAt77(DialTotalBuffer[FileNum19])^.v := PhonFlag40;
              end;
            end;
          end;
        end;
        12: begin
          PhonFlag40 := 1;
          ShowConfigDial2(PhonFlag40);
          if (LastKey<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then begin
            for FileNum19 := PhonPosn3 to PhonPosn4 do begin
              if (PhonFlag2=0) or ((PhonFlag2<>0) and ((PWordAt02(DialTotalBuffer[FileNum19])^)<>0)) then begin
                POctetAt76(DialTotalBuffer[FileNum19])^.v := PhonFlag40;
              end;
            end;
          end;
        end;
        13: begin
          for FileNum19 := PhonPosn3 to PhonPosn4 do begin
            PWordAt02(DialTotalBuffer[FileNum19])^ := 65535;
          end;
        end;
        14: begin
          SetuNum5 := DrawWinPick3(30, 14, SetuFlag34, SetuFlag35, 2, 20, PhonFlag13);
          if (SetuNum5<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then begin
            for FileNum19 := PhonPosn3 to PhonPosn4 do begin
              if ((PhonFlag2=0) or ((PhonFlag2<>0) and ((PWordAt02(DialTotalBuffer[FileNum19])^)<>0))) and ((POctetAt33(
DialTotalBuffer[FileNum19])^.v)<>0) then begin
                PText24At33(DialTotalBuffer[FileNum19])^.v := TrimChars(PText255At33(DialTotalBuffer[FileNum19])^.v,
  [45]);
                if PhonFlag13>0 then begin
                  insert('-', PText24At33(DialTotalBuffer[FileNum19])^.v, PhonFlag13);
                end;
              end;
            end;
          end;
        end;
        15: begin
          ImpoFlag7 := 0;
          if ShowTermUtil3(ImpoFlag7Text, 'Search', 1)<>0 then begin
            ImpoFlag7Text := UpperString(ImpoFlag7Text);
            for FileNum19 := PhonPosn3 to PhonPosn4 do begin
              if ((pos(ImpoFlag7Text, UpperString(PText255At2(DialTotalBuffer[FileNum19])^.v)))<>0) or ((pos(
  ImpoFlag7Text, UpperString(
PText255At33(DialTotalBuffer[FileNum19])^.v)))<>0) or ((pos(ImpoFlag7Text, UpperString(PText255At78(
  DialTotalBuffer[FileNum19])^.v)))<>0) or ((
pos(ImpoFlag7Text, UpperString(PText255At108(DialTotalBuffer[FileNum19])^.v)))<>0) or ((pos(ImpoFlag7Text, UpperString(
  PText255At149(
DialTotalBuffer[FileNum19])^.v)))<>0) then begin
                PWordAt02(DialTotalBuffer[FileNum19])^ := 65535;
              end;
            end;
          end;
        end;
        16: begin
          for FileNum19 := PhonPosn3 to PhonPosn4 do begin
            PWordAt02(DialTotalBuffer[FileNum19])^ := 65535;
            for SetuNum5 := 1 to POctetAt33(DialTotalBuffer[FileNum19])^.v do begin
              if (PField2(DialTotalBuffer[FileNum19])^.v[SetuNum5]) in [48..57] then begin
                PWordAt02(DialTotalBuffer[FileNum19])^ := 0;
              end;
            end;
          end;
        end;
        17: begin
          for FileNum19 := PhonPosn3 to PhonPosn4 do begin
            if (PhonFlag2=0) or ((PhonFlag2<>0) and ((PWordAt02(DialTotalBuffer[FileNum19])^)<>0)) then begin
              if (POctetAt78(DialTotalBuffer[FileNum19])^.v)<>0 then begin
                PWordAt02(DialTotalBuffer[FileNum19])^ := 65535;
              end else begin
                PWordAt02(DialTotalBuffer[FileNum19])^ := 0;
              end;
            end;
          end;
        end;
        18: begin
          ImpoFlag7 := 0;
          SetDialogsPassword(ImpoFlag7Text);
          UserFlag2 := 0;
          repeat
            SetuNum5 := ShowTermUtil2(ImpoFlag7Text, 'Password', 24, AllCharsView);
          until (SetuNum5=27) or (DialogsAllocBufferPassword(ImpoFlag7Text, 255)<>0);
          UserFlag2 := 1;
          if (SetuNum5<>27) and (SetuNum5<>65535) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then begin
            FidoFlag23 := 1;
            for FileNum19 := PhonPosn3 to PhonPosn4 do begin
              if ((PhonFlag2=0) or ((PhonFlag2<>0) and ((PWordAt02(DialTotalBuffer[FileNum19])^)<>0))) and ((POctetAt78(
DialTotalBuffer[FileNum19])^.v)<>0) then begin
                FidoFlag23 := 0;
              end;
            end;
            if FidoFlag23=0 then begin
              FidoFlag23 := ConfirmChoice('WARNING. Some of the password are used. Are you still sure ?', 0, 0);
            end;
            if FidoFlag23<>0 then begin
              for FileNum19 := PhonPosn3 to PhonPosn4 do begin
                if (PhonFlag2=0) or ((PhonFlag2<>0) and ((PWordAt02(DialTotalBuffer[FileNum19])^)<>0)) then begin
                  PText24At78(DialTotalBuffer[FileNum19])^.v := ImpoFlag7Text;
                end;
              end;
            end;
          end;
        end;
        19: begin
          if ConfirmChoice('Are you sure ?', 0, 0)<>0 then begin
            for FileNum19 := PhonPosn3 to PhonPosn4 do begin
              PWordAt223(DialTotalBuffer[FileNum19])^.v := 0;
              PWordAt225(DialTotalBuffer[FileNum19])^.v := 0;
            end;
          end;
        end;
        20: begin
          if ConfirmChoice('Are you sure ?', 0, 0)<>0 then begin
            for FileNum19 := PhonPosn3 to PhonPosn4 do begin
              if (PhonFlag2=0) or ((PhonFlag2<>0) and ((PWordAt02(DialTotalBuffer[FileNum19])^)<>0)) then begin
                PLongAt241(DialTotalBuffer[FileNum19])^.v := 0;
                PLongAt245(DialTotalBuffer[FileNum19])^.v := 0;
              end;
            end;
          end;
        end;
        21: begin
          if ConfirmChoice('Are you sure ?', 0, 0)<>0 then begin
            for FileNum19 := PhonPosn3 to PhonPosn4 do begin
              if (PhonFlag2=0) or ((PhonFlag2<>0) and ((PWordAt02(DialTotalBuffer[FileNum19])^)<>0)) then begin
                PLongAt229(DialTotalBuffer[FileNum19])^.v := 0;
              end;
            end;
          end;
        end;
        22: begin
          if ConfirmChoice('Are you sure ?', 0, 0)<>0 then begin
            for FileNum19 := PhonPosn3 to PhonPosn4 do begin
              if (PhonFlag2=0) or ((PhonFlag2<>0) and ((PWordAt02(DialTotalBuffer[FileNum19])^)<>0)) then begin
                POctetAt219(DialTotalBuffer[FileNum19])^.v := 0;
                POctetAt220(DialTotalBuffer[FileNum19])^.v := 0;
                POctetAt221(DialTotalBuffer[FileNum19])^.v := 1;
              end;
            end;
          end;
        end;
        23: begin
          if ConfirmChoice('Are you sure ?', 0, 0)<>0 then begin
            for FileNum19 := PhonPosn3 to PhonPosn4 do begin
              if (PhonFlag2=0) or ((PhonFlag2<>0) and ((PWordAt02(DialTotalBuffer[FileNum19])^)<>0)) then begin
                PWordAt227(DialTotalBuffer[FileNum19])^.v := 0;
              end;
            end;
          end;
        end;
      end;
      if PhonFlag36>2 then begin
        LastKey := 27;
      end else begin
        LastKey := 0;
      end;
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
end;
{ Call the phonebook entry. }
procedure RunPhoneBk(Arg: word; Arg2: byte);
var
  Val4: byte;
  Val5: byte absolute Val4;
  { Dispatch the phonebook entry. }
  procedure DispatchPhoneBk(Val6: byte);
  begin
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
        SetuNum5 := RunWindows6(53, 3, SetuFlag31, SetuFlag33, SetuFlag32, POctetAt222(DialTotalBuffer[Arg])^.v);
        PutCellAttr(75, 5, POctetAt222(DialTotalBuffer[Arg])^.v);
      end;
    end;
    LastKey := 0;
  end;
  { Window for View/Edit phone entry. }
  procedure ShowPhoneBkEntry;
  begin
    Val5 := GetDialogs3(POctetAt58(DialTotalBuffer[Arg])^.v);
    with PFields(@PhonFlag22Buffer[Val5])^ do begin
      WriteColourAt(23, 10, SetuFlag34, LongStr(PLongAt59(DialTotalBuffer[Arg])^.v)+' '+LongStr(Val)+chr(Val2)+LongStr(
Val3));
    end;
  end;
begin
  if ReportTermUtilPassword(2)<>0 then begin
    WinPFlag9 := 1;
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, ScreenRows, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32,
  ' View/Edit phone entry ');
    UserFlag51 := SetuFlag31;
    WriteAt(0, ScreenRows - 2, chr(WindFlag3)+RepeatChar(PhonFlag6, 78)+chr(WindFlag4));
    if ScreenRows>25 then begin
      WriteAt(0, 23, chr(HelpFlag2)+RepeatChar(PhonFlag6, 78)+chr(HelpFlag3));
    end;
    WriteAt(21, 0, chr(UserFlag3));
    WriteAt(21, 23, chr(UserFlag4));
    for FileNum19 := 1 to 22 do begin
      WriteAt(21, FileNum19Value, '³');
    end;
    for FileNum19 := 1 to 6 do begin
      WriteAt(54, FileNum19Value, '³');
    end;
    WriteAt(54, 7, 'À'+RepeatChar(196, 24)+'´');
    WriteAt(0, ScreenRows - 1, RepeatChar(32, 80));
    UserFlag51 := SetuFlag33;
    WriteAt(56, 2, '1 Local Echo');
    WriteAt(56, 3, '2 StripHigh');
    WriteAt(56, 4, '3 Erase backspace');
    WriteAt(56, 5, '4 Color');
    ColourRect(56, 2, 56, 5, FileFlag16);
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
    ColourRect(2, 1, 2, 4, FileFlag16);
    PutCellAttr(6, 5, FileFlag16);
    PutCellAttr(2, 6, FileFlag16);
    PutCellAttr(2, 7, FileFlag16);
    PutCellAttr(12, 8, FileFlag16);
    PutCellAttr(9, 9, FileFlag16);
    PutCellAttr(2, 11, FileFlag16);
    PutCellAttr(6, 14, FileFlag16);
    WriteAt(23, 20, 'Time used:                Connects   :');
    WriteAt(23, 21, 'Upload kb:                Download kb:');
    WriteAt(23, 22, 'Total    :                This month :');
    WriteAt(31, 15, '.KBD');
    WriteAt(31, 16, '.XLT');
    WriteAt(31, 17, '.CAP');
    WriteAt(31, 18, '.NOT');
    PutCellAttr(2, 18, FileFlag16);
    UserFlag51 := SetuFlag34;
    WriteAt(23, 1, PText255At2(DialTotalBuffer[Arg])^.v);
    WriteAt(23, 2, PText255At33(DialTotalBuffer[Arg])^.v);
    WriteAt(23, 3, PadDialogsDevice(POctetAt58(DialTotalBuffer[Arg])^.v));
    WriteAt(23, 4, UserBuf5Buffer[POctetAt107(DialTotalBuffer[Arg])^.v]);
    WriteAt(23, 5, GetTermUtil4(PText255At78(DialTotalBuffer[Arg])^.v));
    WriteAt(23, 6, ZeroPad((PWordAt103(DialTotalBuffer[Arg])^.v) div 60, 2)+':'+ZeroPad((PWordAt103(
  DialTotalBuffer[Arg])^.v) mod 60,
2)+' - '+ZeroPad((PWordAt105(DialTotalBuffer[Arg])^.v) div 60, 2)+':'+ZeroPad((PWordAt105(DialTotalBuffer[Arg])^.v) mod
  60, 2));
    WriteAt(23, 7, copy(GetDialogsTerminal(Slot19[POctetAt75(DialTotalBuffer[Arg])^.v].v), 1, 12));
    WriteAt(23, 8, DialArea29Buffer[POctetAt77(DialTotalBuffer[Arg])^.v]);
    WriteAt(23, 9, ConfBuf7Buffer[POctetAt76(DialTotalBuffer[Arg])^.v]);
    ShowPhoneBkEntry;
    if (POctetAt190(DialTotalBuffer[Arg])^.v)=0 then begin
      WriteAt(23, 11, 'Autologin disabled');
    end else begin
      WriteAt(23, 11, PhonBuf3Buffer[POctetAt190(DialTotalBuffer[Arg])^.v]);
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
      WinPFlag11 := CentreCol - 37;
      WinPFlag10 := 78;
      if PhonFlag8=1 then begin
        FormatHelpListFiles(30);
        for FileNum19 := 1 to 22 do begin
          ConfFlag14Buffer[FileNum19] := PhoneKeysBuffer[FileNum19];
        end;
        ConfFlag3 := 1;
        for FileNum19 := 1 to 4 do begin
          ConfBuf5Buffer[FileNum19] := FileNum19 + 48;
        end;
        ConfTotal3 := 21692755;
        ConfTotal4 := 19988813;
        PhonTotal := 19267593;
        PhonNum := 271;
        LastKey := PickItem(1, 22, PhonFlag9, SetuFlag36, 1, 20, 1);
        if (LastKey>=49) and (LastKey<=52) then begin
          DispatchPhoneBk(LastKey - 48);
        end else begin
          if (LastKey=331) or (LastKey=333) or (LastKey=9) or (LastKey=271) then begin
            PhonFlag8 := 2;
          end else begin
            if LastKey=305 then begin
              if SetuFlag3<>0 then begin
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
                if ((LastKey<>27) and (LastKey<>339)) or (((PhonFlag9=15) or (PhonFlag9=16) or (PhonFlag9=18)) and (
LastKey=339)) then begin
                  case PhonFlag9 of
                    1: begin
                      SetuNum5 := GetTermEng3(23, 1, 30, PText30At2(DialTotalBuffer[Arg])^.v);
                    end;
                    2: begin
                      SetuNum5 := GetTermEng3(23, 2, 24, PText24At33(DialTotalBuffer[Arg])^.v);
                    end;
                    3: begin
                      ShowDialogsDevice(50, POctetAt58(DialTotalBuffer[Arg])^.v);
                      WriteColourAt(23, 3, SetuFlag34, PadDialogsDevice(POctetAt58(DialTotalBuffer[Arg])^.v));
                      ShowPhoneBkEntry;
                    end;
                    4: begin
                      SetuNum5 := ShowPhoneBkUser(POctetAt107(DialTotalBuffer[Arg])^.v);
                      WriteColourAt(23, 4, SetuFlag34, PadRight(UserBuf5Buffer[POctetAt107(DialTotalBuffer[Arg])^.v],
  30));
                    end;
                    5: begin
                      SetDialogsPassword(POctetAt78(DialTotalBuffer[Arg])^.v);
                      UserFlag2 := 0;
                      repeat
                        SetuNum5 := RunWinPick4(23, 5, SetuFlag34, SetuFlag35, 24, PText24At78(DialTotalBuffer[Arg])^.v,
  AllCharsView);
                      until (SetuNum5=27) or ((DialogsAllocBufferPassword(POctetAt78(DialTotalBuffer[Arg])^.v, 24))<>0);
                      UserFlag2 := 1;
                      if (POctetAt78(DialTotalBuffer[Arg])^.v)=0 then begin
                        fillchar(POctetAt78(DialTotalBuffer[Arg])^.v, 25, 0);
                      end;
                      WriteAt(23, 5, PadRight(GetTermUtil4(PText255At78(DialTotalBuffer[Arg])^.v), 24));
                    end;
                    6: begin
                      ImpoFlag7Text := ZeroPad((PWordAt103(DialTotalBuffer[Arg])^.v) div 60, 2)+':'+ZeroPad((PWordAt103(
DialTotalBuffer[Arg])^.v) mod 60, 2);
                      SetuNum5 := RunWinPick4(23, 6, SetuFlag34, SetuFlag35, 5, ImpoFlag7Text, ConfigCharsView+[58]);
                      TermEngCopyText(ImpoFlag7Text, POctetAt103(DialTotalBuffer[Arg])^.v);
                      WriteColourAt(23, 6, SetuFlag34, ZeroPad((PWordAt103(DialTotalBuffer[Arg])^.v) div 60, 2)+':'+
  ZeroPad((PWordAt103(
DialTotalBuffer[Arg])^.v) mod 60, 2));
                      if SetuNum5<>27 then begin
                        ImpoFlag7Text := ZeroPad((PWordAt105(DialTotalBuffer[Arg])^.v) div 60, 2)+':'+ZeroPad((PWordAt105(
DialTotalBuffer[Arg])^.v) mod 60, 2);
                        SetuNum5 := RunWinPick4(31, 6, SetuFlag34, SetuFlag35, 5, ImpoFlag7Text, ConfigCharsView+[58]);
                        TermEngCopyText(ImpoFlag7Text, POctetAt105(DialTotalBuffer[Arg])^.v);
                        WriteColourAt(31, 6, SetuFlag34, ZeroPad((PWordAt105(DialTotalBuffer[Arg])^.v) div 60, 2)+':'+
  ZeroPad((PWordAt105(
DialTotalBuffer[Arg])^.v) mod 60, 2));
                      end;
                    end;
                    7: begin
                      ShowConfigTerminal(POctetAt75(DialTotalBuffer[Arg])^.v, 0, 1);
                      WriteColourAt(23, 7, SetuFlag34, PadRight(copy(GetDialogsTerminal(Slot19[POctetAt75(
  DialTotalBuffer[Arg])^.v].v), 1,
12), 12));
                    end;
                    8: begin
                      ShowConfigDial(POctetAt77(DialTotalBuffer[Arg])^.v);
                      WriteColourAt(23, 8, SetuFlag34, PadRight(DialArea29Buffer[POctetAt77(DialTotalBuffer[Arg])^.v],
  30));
                    end;
                    9: begin
                      ShowConfigDial2(POctetAt76(DialTotalBuffer[Arg])^.v);
                      WriteColourAt(23, 9, SetuFlag34, PadRight(ConfBuf7Buffer[POctetAt76(DialTotalBuffer[Arg])^.v], 25));
                    end;
                    10: begin
                      ShowPhoneBk2(24, PField4(DialTotalBuffer[Arg])^.v);
                      ShowPhoneBkEntry;
                    end;
                    11: begin
                      ShowPhoneBk(POctetAt190(DialTotalBuffer[Arg])^.v);
                      UserFlag51 := SetuFlag34;
                      if (POctetAt190(DialTotalBuffer[Arg])^.v)=0 then begin
                        WriteAt(23, 11, PadRight('Autologin disabled', 40));
                      end else begin
                        WriteAt(23, 11, PadRight(PhonBuf3Buffer[POctetAt190(DialTotalBuffer[Arg])^.v], 40));
                      end;
                      LastKey := 0;
                    end;
                    12: begin
                      SetuNum5 := GetTermEng3(23, 12, 40, PText40At108(DialTotalBuffer[Arg])^.v);
                    end;
                    13: begin
                      SetuNum5 := GetTermEng3(23, 13, 40, PText40At149(DialTotalBuffer[Arg])^.v);
                    end;
                    14: begin
                      ShowConfigDownload(POctetAt191(DialTotalBuffer[Arg])^.v);
                      WriteColourAt(23, 14, SetuFlag34, PadRight(GetConfig(POctetAt191(DialTotalBuffer[Arg])^.v), 47));
                    end;
                    15: begin
                      if LastKey=339 then begin
                        POctetAt66(DialTotalBuffer[Arg])^.v := 0;
                      end else begin
                        RunConfig3('Keyboards', PhonArea2, 'KBD', POctetAt66(DialTotalBuffer[Arg])^.v);
                      end;
                      WriteColourAt(23, 15, SetuFlag34, PadRight(PText255At66(DialTotalBuffer[Arg])^.v, 8));
                    end;
                    16: begin
                      if LastKey=339 then begin
                        PField5(DialTotalBuffer[Arg])^.v := 0;
                      end else begin
                        TermUIWriteBlock(PField5(DialTotalBuffer[Arg])^.v);
                      end;
                      WriteColourAt(23, 16, SetuFlag34, PadRight(PText255At192(DialTotalBuffer[Arg])^.v, 8));
                    end;
                    17: begin
                      if (POctetAt201(DialTotalBuffer[Arg])^.v)=0 then begin
                        PField6(DialTotalBuffer[Arg])^.v := UpperString(copy(TrimChars(PText255At2(
  DialTotalBuffer[Arg])^.v,
AllCharsView-[48..57, 65..90, 97..122]), 1, 8));
                      end;
                      UserFlag := 1;
                      SetuNum5 := RunWinPick4(23, 17, SetuFlag34, SetuFlag35, 8, PField6(DialTotalBuffer[Arg])^.v,
  AllCharsView-UtilityCharsView);
                      UserFlag := 0;
                    end;
                    18: begin
                      if SetuFlag3<>0 then begin
                        ShowDialogsConfiguration;
                      end else begin
                        if LastKey=339 then begin
                          POctetAt210(DialTotalBuffer[Arg])^.v := 0;
                        end else begin
                          RunConfig3('Note files', PhonArea2, 'NOT', POctetAt210(DialTotalBuffer[Arg])^.v);
                        end;
                        WriteColourAt(23, 18, SetuFlag34, PadRight(PText255At210(DialTotalBuffer[Arg])^.v, 8));
                      end;
                    end;
                    19: begin
                      PWordAt223(DialTotalBuffer[Arg])^.v := 0;
                      PWordAt225(DialTotalBuffer[Arg])^.v := 0;
                      UserFlag51 := SetuFlag34;
                      ProcessWindows3(23, 19, 32, 40);
                    end;
                    20: begin
                      WriteAt(36, 20, RepeatChar(32, 9));
                      SetuNum5 := DrawWinPick6(36, 20, SetuFlag34, SetuFlag35, 8, 99999999, PField8(
  DialTotalBuffer[Arg])^.v);
                      WriteAt(36, 20, PadTermEng(PLongAt229(DialTotalBuffer[Arg])^.v));
                      if SetuNum5<>27 then begin
                        SetuNum5 := DrawWinPick4(64, 20, SetuFlag34, SetuFlag35, 5, 65535, PField7(
  DialTotalBuffer[Arg])^.v);
                      end;
                    end;
                    21: begin
                      SetuNum5 := DrawWinPick6(36, 21, SetuFlag34, SetuFlag35, 8, 99999999, PField9(
  DialTotalBuffer[Arg])^.v);
                      if SetuNum5<>27 then begin
                        SetuNum5 := DrawWinPick6(64, 21, SetuFlag34, SetuFlag35, 8, 99999999, PField10(
  DialTotalBuffer[Arg])^.v);
                      end;
                    end;
                    22: begin
                      SetuNum5 := DrawWinPick7(36, 22, SetuFlag34, SetuFlag35, 8, 99999999, PField11(
  DialTotalBuffer[Arg])^.v);
                      if SetuNum5<>27 then begin
                        SetuNum5 := DrawWinPick7(64, 22, SetuFlag34, SetuFlag35, 8, 99999999, PField12(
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
        if PhonFlag8=2 then begin
          for FileNum19 := 1 to 4 do begin
            ConfFlag14Buffer[FileNum19] := FileNum19 + 48;
          end;
          ConfFlag3 := 1;
          ConfNumCount := 21823819;
          PhonTotal := 17760265;
          FormatHelpListFiles(31);
          LastKey := PickItem(2, 4, PhonFlag10, SetuFlag36, 58, 72, 1);
          if (LastKey=331) or (LastKey=333) or (LastKey=9) or (LastKey=271) then begin
            PhonFlag8 := 1;
          end else begin
            if LastKey<>27 then begin
              DispatchPhoneBk(PhonFlag10);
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
  Buf196: array[1..2] of byte;
  Val7: byte absolute Buf196;
  Num8: word absolute Buf196;
begin
  for Num8 := 1 to PhonPosn do begin
    PWordAt02(DialTotalBuffer[Num8])^ := 0;
  end;
  if ((TOctetView5(Arg).v)<>0) and (GetStrUtil8(AllCharsView-[32, 44, 48..57, 59], Arg)<>0) then begin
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
      UIFlag45Text := WordAt(Arg, Val7);
      if (LeadingNumber(UIFlag45Text)>0) and (PhonPosn>=LeadingNumber(UIFlag45Text)) then begin
        PWordAt02(DialTotalBuffer[word(LeadingNumber(UIFlag45Text))])^ := 65535;
      end;
      inc(Num8);
    until UIFlag45=0;
  end;
end;
{ Call the phonebook entry. }
procedure RunPhoneBk5(Arg: byte);
var
  Buf194: array[1..2] of byte;
  Idx: integer absolute Buf194; label Branch;
  { Write the text in the active window. }
  procedure DrawPhoneBk(Val6: word; Temp3: word);
  var
    Val8: byte;
    Val9: byte absolute Val8;
  begin
    if Temp3>0 then begin
      if (PWordAt02(DialTotalBuffer[Temp3])^)<>0 then begin
        ImpoFlag7Text := chr(FileFlag17);
      end else begin
        ImpoFlag7Text := ' ';
      end;
      ImpoFlag7Text := ImpoFlag7Text+NumberField(Temp3, 3)+'  '+PadRight(PText255At2(DialTotalBuffer[Temp3])^.v, 30)+' ';
      case PhonFlag21 of
        1: begin
          ImpoFlag7Text := ImpoFlag7Text+PadRight(PText255At33(DialTotalBuffer[Temp3])^.v, 25);
          if (POctetAt33(DialTotalBuffer[Temp3])^.v)<>0 then begin
            Val9 := GetDialogs3(POctetAt58(DialTotalBuffer[Temp3])^.v);
            with PFields2(@PhonFlag22Buffer[Val9])^ do begin
              ImpoFlag7Text := ImpoFlag7Text+NumberField(PLongAt59(DialTotalBuffer[Temp3])^.v, 7)+' '+LongStr(Val)+'-'+
  chr(Val2)+
'-'+LongStr(Val3)+' ';
            end;
            if (POctetAt219(DialTotalBuffer[Temp3])^.v)<>0 then begin
              ImpoFlag7Text := ImpoFlag7Text+'E';
            end else begin
              ImpoFlag7Text := ImpoFlag7Text+' ';
            end;
            if (POctetAt220(DialTotalBuffer[Temp3])^.v)<>0 then begin
              ImpoFlag7Text := ImpoFlag7Text+'S';
            end else begin
              ImpoFlag7Text := ImpoFlag7Text+' ';
            end;
            if (POctetAt221(DialTotalBuffer[Temp3])^.v)<>0 then begin
              ImpoFlag7Text := ImpoFlag7Text+' ';
            end else begin
              ImpoFlag7Text := ImpoFlag7Text+'R';
            end;
          end;
        end;
        2: begin
          ImpoFlag7Text := ImpoFlag7Text+PText255At108(DialTotalBuffer[Temp3])^.v;
        end;
        3: begin
          ImpoFlag7Text := ImpoFlag7Text+PText255At149(DialTotalBuffer[Temp3])^.v;
        end;
        4: begin
          ImpoFlag7Text := ImpoFlag7Text+PadRight(GetTermUtil4(PText255At78(DialTotalBuffer[Temp3])^.v), 28)+PadRight(
  ZeroPad((PWordAt103(
DialTotalBuffer[Temp3])^.v) div 60, 2)+ZoneFlagView+ZeroPad((PWordAt103(DialTotalBuffer[Temp3])^.v) mod 60, 2), 5)+' - '+
  PadRight(ZeroPad(
(PWordAt105(DialTotalBuffer[Temp3])^.v) div 60, 2)+ZoneFlagView+ZeroPad((PWordAt105(DialTotalBuffer[Temp3])^.v) mod 60,
  2), 5);
        end;
        5: begin
          ImpoFlag7Text := ImpoFlag7Text+PadRight(UserBuf5Buffer[POctetAt107(DialTotalBuffer[Temp3])^.v], 32);
          if (POctetAt201(DialTotalBuffer[Temp3])^.v)<>0 then begin
            ImpoFlag7Text := ImpoFlag7Text+chr(FileFlag17);
          end else begin
            ImpoFlag7Text := ImpoFlag7Text+' ';
          end;
          ImpoFlag7Text := ImpoFlag7Text+'   ';
          if (POctetAt210(DialTotalBuffer[Temp3])^.v)<>0 then begin
            ImpoFlag7Text := ImpoFlag7Text+chr(FileFlag17);
          end;
        end;
        6: begin
          ImpoFlag7Text := ImpoFlag7Text+PadRight(copy(DialArea29Buffer[POctetAt77(DialTotalBuffer[Temp3])^.v], 1, 30),
  31)+copy(
ConfBuf7Buffer[POctetAt76(DialTotalBuffer[Temp3])^.v], 1, 11);
        end;
        7: begin
          if (PWordAt223(DialTotalBuffer[Temp3])^.v)=0 then begin
            ImpoFlag7Text := ImpoFlag7Text+RepeatChar(32, 30);
          end else begin
            DaysToDate(PWordAt223(DialTotalBuffer[Temp3])^.v, PhonNum5Value);
            ImpoFlag7Text := ImpoFlag7Text+NumberField(PhonNum7, 2)+'-'+MonthAbbrevBuffer[PhonNum6]+'-'+NumberField(PhonNum5,
  2)+'  '+
PadCallStat(PWordAt225(DialTotalBuffer[Temp3])^.v)+'  ';
            case UtilNum3 - (PWordAt223(DialTotalBuffer[Temp3])^.v) of
              0: begin
                ImpoFlag7Text := ImpoFlag7Text+'      Today';
              end;
              1: begin
                ImpoFlag7Text := ImpoFlag7Text+'  Yesterday';
              end;
              else begin
                ImpoFlag7Text := ImpoFlag7Text+'       '+NumberField(UtilNum3 - (PWordAt223(DialTotalBuffer[Temp3])^.v),
  4);
              end;
            end;
          end;
          if (PWordAt227(DialTotalBuffer[Temp3])^.v)>0 then begin
            ImpoFlag7Text := ImpoFlag7Text+'   '+NumberField(PWordAt227(DialTotalBuffer[Temp3])^.v, 8);
          end;
        end;
        8: begin
          if (PLongAt229(DialTotalBuffer[Temp3])^.v)<>0 then begin
            ImpoFlag7Text := ImpoFlag7Text+PadRight(PadTermEng(PLongAt229(DialTotalBuffer[Temp3])^.v), 9);
          end else begin
            ImpoFlag7Text := ImpoFlag7Text+'         ';
          end;
          ImpoFlag7Text := ImpoFlag7Text+'  ';
          if (PLongAt241(DialTotalBuffer[Temp3])^.v)<>0 then begin
            ImpoFlag7Text := ImpoFlag7Text+StrUtilDeleteText4(PLongAt241(DialTotalBuffer[Temp3])^.v);
          end else begin
            ImpoFlag7Text := ImpoFlag7Text+'        ';
          end;
          ImpoFlag7Text := ImpoFlag7Text+'   ';
          if (PLongAt237(DialTotalBuffer[Temp3])^.v)<>0 then begin
            ImpoFlag7Text := ImpoFlag7Text+NumberField(PLongAt237(DialTotalBuffer[Temp3])^.v, 8);
          end else begin
            ImpoFlag7Text := ImpoFlag7Text+'        ';
          end;
          ImpoFlag7Text := ImpoFlag7Text+'   ';
          if (PLongAt233(DialTotalBuffer[Temp3])^.v)<>0 then begin
            ImpoFlag7Text := ImpoFlag7Text+NumberField(PLongAt233(DialTotalBuffer[Temp3])^.v, 8);
          end else begin
            ImpoFlag7Text := ImpoFlag7Text+'        ';
          end;
        end;
        9: begin
          ImpoFlag7Text := ImpoFlag7Text+copy(GetDialogsTerminal(Slot19[POctetAt75(DialTotalBuffer[Temp3])^.v].v), 1, 12)+
  '   '+PadDialogsDevice(
POctetAt58(DialTotalBuffer[Temp3])^.v);
        end;
      end;
      UserFlag51 := POctetAt222(DialTotalBuffer[Temp3])^.v;
      if (PhonFlag14<>0) and (PhonNum2<>0) and (((PWordAt223(DialTotalBuffer[Temp3])^.v) + PhonNum2)<UtilNum3) and ((
  PWordAt223(
DialTotalBuffer[Temp3])^.v)<>0) then begin
        UserFlag51 := UserFlag51 or 128;
      end;
      WriteAt(1, Val6 + 3, PadRight(ImpoFlag7Text, 80));
    end;
  end;
  { Write the text in the active window. }
  procedure DrawPhoneBkName;
  begin
    UserFlag51 := InfoFlag19;
    WriteAt(1, 1, chr(PhonFlag4)+RepeatChar(32, 78)+chr(PhonFlag5));
    ImpoFlag7Text := ' '+PhonArea4+' ';
    if PhonFlag18<>0 then begin
      ImpoFlag7Text := ImpoFlag7Text+'( '+PhonFlag18View+' ) ';
    end;
    WriteAt((80 - ImpoFlag7) shr 1, 1, ImpoFlag7Text);
    ImpoFlag7 := 0;
    WriteAt(1, 2, chr(PhonFlag4)+'  #  Name ');
    case PhonFlag21 of
      1: begin
        ImpoFlag7Text := ImpoFlag7Text+'Phone Number                Baud Comm.';
      end;
      2: begin
        ImpoFlag7Text := ImpoFlag7Text+'Comment 1';
      end;
      3: begin
        ImpoFlag7Text := ImpoFlag7Text+'Comment 2';
      end;
      4: begin
        ImpoFlag7Text := ImpoFlag7Text+'Password                    Opening hours';
      end;
      5: begin
        ImpoFlag7Text := ImpoFlag7Text+'Username to use at login        Cap Note';
      end;
      6: begin
        ImpoFlag7Text := ImpoFlag7Text+'Prefix                         Suffix';
      end;
      7: begin
        ImpoFlag7Text := ImpoFlag7Text+'   Last called        Days ago   Connects';
      end;
      8: begin
        ImpoFlag7Text := ImpoFlag7Text+'Time used     '+StrUtilCopyData(CallArea, 5)+'  Downloads    Uploads';
      end;
      9: begin
        ImpoFlag7Text := ImpoFlag7Text+'Terminal       Device';
      end;
    end;
    WriteAt(38, 2, PadRight(ImpoFlag7Text, 42)+chr(PhonFlag5));
    WriteAt(28, 2, '°°°°°°°°° ');
    UserFlag51 := InfoFlag20;
    WriteAt(PhonFlag21 + 27, 2, #29);
  end;
  { Write the text in the active window. }
  procedure DrawPhoneBk2;
  begin
    UserFlag51 := InfoFlag19;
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
    UserFlag51 := InfoFlag20;
    WriteAt(Idx + 11, 2, #18);
  end;
  { Paint phone bk. }
  procedure PaintPhoneBk;
  begin
    ColourRect(1, PhonFlag20View + 3, 80, PhonFlag20View + 3, InfoFlag21);
  end;
  { Call the phonebook entry. }
  procedure RunPhoneBk2;
  begin
    DrawPhoneBk(PhonFlag20View, PhonPosn2);
  end;
  { Allow for the current screen height. }
  procedure RunPhoneBk3;
  begin
    if PhonFlag20View>1 then begin
      RunPhoneBk2;
      dec(PhonFlag20);
      dec(PhonPosn2);
      PaintPhoneBk;
    end else begin
      if PhonPosn2>1 then begin
        RunPhoneBk2;
        DispatchWindows(2, 1, 4, 80, ScreenRows - 3, 1, InfoFlag20);
        dec(PhonPosn2);
        DrawPhoneBk(PhonFlag20View, PhonPosn2);
        PaintPhoneBk;
      end;
    end;
  end;
  { Allow for the current screen height. }
  procedure RunPhoneBk4;
  begin
    if PhonPosn2<PhonPosn then begin
      if PhonFlag20View<PhonFlag11View then begin
        RunPhoneBk2;
        inc(PhonFlag20);
        inc(PhonPosn2);
        PaintPhoneBk;
      end else begin
        RunPhoneBk2;
        DispatchWindows(1, 1, 4, 80, ScreenRows - 3, 1, InfoFlag20);
        inc(PhonPosn2);
        DrawPhoneBk(PhonFlag20View, PhonPosn2);
        PaintPhoneBk;
      end;
    end;
  end;
  { Process the phonebook entry. }
  procedure ProcessPhoneBk;
  var
    Buf197: array[1..2] of byte;
    Idx2: integer absolute Buf197;
  begin
    if PhonPosn2>PhonPosn then begin
      PhonPosn2 := PhonPosn;
    end;
    if PhonPosn2<1 then begin
      PhonPosn2 := 1;
    end;
    if PhonFlag20View>PhonPosn2 then begin
      PhonFlag20 := PhonPosn2Value;
    end else begin
      if PhonFlag20View>PhonFlag11View then begin
        PhonFlag20 := PhonFlag11;
      end;
    end;
    if PhonFlag20View<1 then begin
      PhonFlag20 := 1;
    end;
    if PhonPosn=0 then begin
      ProcessWindows2(1, 4, 80, PhonFlag11View + 3, InfoFlag20, 32);
    end else begin
      for Idx2 := 1 to PhonFlag11View do begin
        if ((PhonPosn2 - PhonFlag20View) + Idx2)<=PhonPosn then begin
          DrawPhoneBk(Idx2, (PhonPosn2 - PhonFlag20View) + Idx2);
        end else begin
          ProcessWindows2(1, Idx2 + 3, 80, Idx2 + 3, InfoFlag20, 32);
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
      if PhonFlag11View<PhonPosn2 then begin
        dec(PhonPosn2, PhonFlag11View);
      end else begin
        PhonPosn2 := 1;
      end;
      PhonFlag20 := 1;
      ProcessPhoneBk;
    end;
  end;
  { Set the phonebook entry. }
  procedure SetPhoneBk2;
  begin
    if PhonPosn2<PhonPosn then begin
      inc(PhonPosn2, PhonFlag11View);
      if PhonPosn2>PhonPosn then begin
        PhonPosn2 := PhonPosn;
      end;
      if PhonFlag11View<PhonPosn then begin
        PhonFlag20 := PhonFlag11;
      end else begin
        PhonFlag20 := PhonPosnValue;
      end;
      ProcessPhoneBk;
    end;
  end;
  { Allow for the current screen height. }
  function ClosePhoneBkDial(Val6: byte; Temp3: string): byte;
  begin
    ClosePhoneBkDial := 0;
    WinPFlag7 := 0;
    LastKey := ShowTermUtil2(Temp3, 'Quick dialing, enter numbers/keyword to dial', 60, AllCharsView);
    if LastKey=27 then begin
      TOctetView5(Temp3).v := 0;
    end;
    LastKey := 0;
    if (TOctetView5(Temp3).v)<>0 then begin
      if (PhonFlag22<>0) and ((ScreenRows=43) or (ScreenRows=50)) then begin
        RunWindows8;
        SetDialogs2;
        RunTermEng6(DialFlag17, DialFlag18);
      end;
      UpperPhoneBk(Temp3);
      if Val6<>0 then begin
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
      FidoFlag23 := 1;
      if ((POctetAt2(DialTotalBuffer[PhonPosn2])^.v)<>0) or ((POctetAt33(DialTotalBuffer[PhonPosn2])^.v)<>0) then begin
        FidoFlag23 := ConfirmChoice('Delete entry ?', 0, 1);
      end;
      if FidoFlag23<>0 then begin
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
  if (SetuFlag59<>0) and (ClosePhoneBkDial(0, '')<>0) then begin
    exit;
  end;
  OpenWindow(1, 1, ScreenCols, ScreenRows, SetuFlag31, SetuFlag33, 0, 0, SetuFlag32, '');
  if (PhonFlag22<>0) and (ScreenRows=25) then begin
    RunWindows9;
  end;
  OpenWindow(CentreCol - 39, 1, CentreCol + 40, ScreenRows, InfoFlag20, InfoFlag20, 0, 0, 0, '');
  RunWindows4;
  WinPFlag9 := 1;
  DrawPhoneBkName;
  DrawPhoneBk2;
  UserFlag51 := InfoFlag19;
  WriteAt(1, 3, 'Û'+RepeatChar(220, 78)+'Û');
  WriteAt(1, ScreenRows - 2, 'Û'+RepeatChar(223, 78)+'Û');
  PhonFlag40 := ReadCellAttr(1, 1) xor 8;
  ImpoFlag7Text := '^'+LongStr(PhonFlag40);
  UIFlag45Text := '^'+LongStr(InfoFlag19);
  WriteAt(1, ScreenRows - 1, chr(PhonFlag4)+RepeatChar(32, 78)+chr(PhonFlag5));
  WindowsCopyText(3, ScreenRows - 1, ImpoFlag7Text+#24#25#27#26+UIFlag45Text+'  '+ImpoFlag7Text+'Ins'+UIFlag45Text+'/'+
  ImpoFlag7Text+'Del'+
UIFlag45Text+'  '+ImpoFlag7Text+'A'+UIFlag45Text+'dd  '+ImpoFlag7Text+'E'+UIFlag45Text+'dit/View  '+ImpoFlag7Text+'D'+
  UIFlag45Text+
'ial  '+ImpoFlag7Text+'M'+UIFlag45Text+'anual  '+ImpoFlag7Text+'F'+UIFlag45Text+'ind    Tagging: '+ImpoFlag7Text+'Space'+
UIFlag45Text+', '+ImpoFlag7Text+'+-*'+UIFlag45Text+' All');
  WriteAt(1, ScreenRows, chr(PhonFlag4)+RepeatChar(32, 78)+chr(PhonFlag5));
  WindowsCopyText(3, ScreenRows, ImpoFlag7Text+'S'+UIFlag45Text+'ort '+ImpoFlag7Text+'I'+UIFlag45Text+'mport '+
  ImpoFlag7Text+'P'+UIFlag45Text+
'honebook '+ImpoFlag7Text+'O'+UIFlag45Text+'ther'+' '+ImpoFlag7Text+'G'+UIFlag45Text+'lobal Sa'+ImpoFlag7Text+'v'+
  UIFlag45Text+
'e Voiceca'+ImpoFlag7Text+'l'+UIFlag45Text+'l '+ImpoFlag7Text+'C'+UIFlag45Text+'opy'+' Cap'+ImpoFlag7Text+'t'+
  UIFlag45Text+'ure '+
ImpoFlag7Text+'N'+UIFlag45Text+'ote'+' '+ImpoFlag7Text+'W'+UIFlag45Text+'arndays');
  PhonFlag11 := ScreenRows - 6;
  if PhonFlag20View>PhonFlag11View then begin
    PhonFlag20 := PhonFlag11;
  end;
  ProcessPhoneBk;
  repeat
    SetHelpTopic('PHONEBOO.HLP', '');                                   { Select help for this screen. }
    DrawPhoneBk2;
    MoveCursor(7, PhonFlag20View + 3);
    StartClock(6);
    if WinPFlag6<>0 then begin
      RunMouseDrv15;
    end;
    while GetMouseDrv3=0 do begin
      if (EngNum5>0) and (EngNum5<ElapsedSecs(6)) then begin
        RunTermUI7(1);
      end;
      RunTaskEnv2;
    end;
    if KeyReady<>0 then begin
      LastKey := ReadKeyCode;
    end else begin
      LastKey := GetMouseDrv2;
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
        if (PhonFlag16=2) and (PhonFlag15>=(CentreCol - 12)) and (PhonFlag15<=(CentreCol - 4)) then begin
          PhonFlag21 := PhonFlag15 - (CentreCol - 13);
          DrawPhoneBkName;
          ProcessPhoneBk;
        end else begin
          if (PhonFlag16=2) and (PhonFlag15>=(CentreCol - 28)) and (PhonFlag15<=(CentreCol - 14)) then begin
            FileNum19 := PhonFlag15 - (CentreCol - 29);
            if FileNum19<>Idx then begin
              if FileNum19<=Idx then begin
                SetPhoneBk;
              end else begin
                SetPhoneBk2;
              end;
              ProcessPhoneBk;
            end;
          end else begin
            if PhonFlag16>3 then begin
              dec(PhonFlag16, 3);
              if (PhonFlag16<=PhonPosn) and (PhonFlag16<=PhonFlag11View) then begin
                if PhonFlag16<PhonFlag20View then begin
                  dec(PhonPosn2, PhonFlag20View - PhonFlag16);
                  dec(PhonFlag20, byte(PhonFlag20View - PhonFlag16));
                end else begin
                  if PhonFlag16>PhonFlag20View then begin
                    inc(PhonPosn2, PhonFlag16 - PhonFlag20View);
                    inc(PhonFlag20, byte(PhonFlag16 - PhonFlag20View));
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
        dec(PhonFlag21);
        if PhonFlag21<1 then begin
          PhonFlag21 := 9;
        end;
        DrawPhoneBkName;
        ProcessPhoneBk;
      end;
      333: begin
        inc(PhonFlag21);
        if PhonFlag21>9 then begin
          PhonFlag21 := 1;
        end;
        DrawPhoneBkName;
        ProcessPhoneBk;
      end;
      327: begin
        if PhonPosn2>1 then begin
          PhonPosn2 := 1;
          PhonFlag20 := 1;
          ProcessPhoneBk;
        end else begin
          PhonFlag21 := 1;
          DrawPhoneBkName;
          ProcessPhoneBk;
        end;
      end;
      335: begin
        if PhonPosn2<PhonPosn then begin
          if PhonFlag11View<PhonPosn then begin
            PhonFlag20 := PhonFlag11;
          end else begin
            PhonFlag20 := PhonPosnValue;
          end;
          PhonPosn2 := PhonPosn;
          ProcessPhoneBk;
        end else begin
          PhonFlag21 := 9;
          DrawPhoneBkName;
          ProcessPhoneBk;
        end;
      end;
      32: begin
        if PhonPosn>0 then begin
          PWordAt02(DialTotalBuffer[PhonPosn2])^ := not (PWordAt02(DialTotalBuffer[PhonPosn2])^);
          DrawPhoneBk(PhonFlag20View, PhonPosn2);
          PaintPhoneBk;
          if FileFlag18<>0 then begin
            RunPhoneBk4;
          end;
        end;
      end;
      42: begin
        for FileNum19 := 1 to PhonPosn do begin
          if (PWordAt02(DialTotalBuffer[FileNum19])^)=0 then begin
            PWordAt02(DialTotalBuffer[FileNum19])^ := 65535;
          end else begin
            PWordAt02(DialTotalBuffer[FileNum19])^ := 0;
          end;
        end;
        ProcessPhoneBk;
      end;
      43: begin
        for FileNum19 := 1 to PhonPosn do begin
          if (PWordAt02(DialTotalBuffer[FileNum19])^)=0 then begin
            PWordAt02(DialTotalBuffer[FileNum19])^ := 65535;
          end;
        end;
        ProcessPhoneBk;
      end;
      45: begin
        for FileNum19 := 1 to PhonPosn do begin
          PWordAt02(DialTotalBuffer[FileNum19])^ := 0;
        end;
        ProcessPhoneBk;
      end;
      48..57: begin
        if (PhonPosn>0) and ((ClosePhoneBkDial(1, chr(WinPFlag8)))<>0) then begin
          exit;
        end;
      end;
      65, 97: begin
        if (ReportTermUtilPassword(2)<>0) and (PhonPosn<500) then begin
          inc(PhonPosn);
          getmem(DialTotalBuffer2[PhonPosn], 249);                      { Allocate the work area. }
          PhoneImpClearBuffer(POctetAt2(DialTotalBuffer[PhonPosn])^.v);
          PWordAt02(DialTotalBuffer[PhonPosn])^ := 0;
          if PhonPosn>1 then begin
            POctetAt222(DialTotalBuffer[PhonPosn])^.v := POctetAt222(DialTotalBuffer[PhonPosn - 1])^.v;
          end;
          PhonPosn4 := PhonPosn;
          ProcessPhoneBk;
        end;
      end;
      338: begin
        if (ReportTermUtilPassword(2)<>0) and (PhonPosn<500) then begin
          PhoneImpClearBuffer(PhonFlag7);
          PhoneBkAllocBuffer(PhonPosn2, PhonFlag7View);
          if PhonPosn2>1 then begin
            POctetAt222(DialTotalBuffer[PhonPosn2])^.v := POctetAt222(DialTotalBuffer[PhonPosn2 - 1])^.v;
          end;
          PWordAt02(DialTotalBuffer[PhonPosn2])^ := 0;
          ProcessPhoneBk;
        end;
      end;
      339: begin
        if (ReportTermUtilPassword(2)<>0) and (PhonPosn>0) then begin
          EmsiFlag5Word := 0;
          for FileNum19 := 1 to PhonPosn do begin
            if (PWordAt02(DialTotalBuffer[FileNum19])^)<>0 then begin
              inc(EmsiFlag5Word);
            end;
          end;
          if EmsiFlag5Word>0 then begin
            FileNum19 := ShowDialogs2('WARNING '+LongStr(EmsiFlag5Word)+' entries has been tagged',
  'Delete all tagged entries',
'Delete this entry only', 'Skip', 3, 3);
            if FileNum19=1 then begin
              if (ConfirmChoice('Are you sure to delete ALL '+LongStr(EmsiFlag5Word)+' entries', 0, 0))<>0 then begin
                for FileNum19 := PhonPosn downto 1 do begin
                  if (PWordAt02(DialTotalBuffer[FileNum19])^)<>0 then begin
                    PhoneBkFreeBuffer(FileNum19);
                  end;
                end;
                KeysPosn := -1;
              end;
            end else begin
              if FileNum19=2 then begin
                PhoneBkAllocBufferEntry;
              end;
            end;
          end else begin
            PhoneBkAllocBufferEntry;
          end;
          PhonPosn4 := PhonPosn;
          PhonPosn3 := 1;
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
          ShowPhoneBkPassword;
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
          RunPhoneBk(PhonPosn2, 0);
          ProcessPhoneBk;
        end;
      end;
      67, 99: begin
        if (ReportTermUtilPassword(2)<>0) and (PhonPosn>0) then begin
          PhoneBkAllocBufferMenu;
          ProcessPhoneBk;
          DrawPhoneBkName;
        end;
      end;
      70, 102: begin
        if PhonPosn>0 then begin
          FileNum19 := 1;
          FileFlag33 := EngFlag6;
          EngFlag6 := 0;
          PhonFlag12 := 0;
          LastKey := 0;
          repeat
            OpenWindow(CentreCol - 12, 10, CentreCol + 12, 12, InfoFlag14, InfoFlag14, 3, 1, InfoFlag15,
  ' Speed search ');
            WriteColourAt(3, 2, InfoFlag14, ' Ctrl-Enter = Next ');
            RunWindows3;
            UserFlag51 := InfoFlag15;
            ProcessWindows3(2, 1, 32, 20);
            MoveCursor(2, 1);
            {$I+}write(output, PhonFlag12View); {$I-}
            LastKey := ReadKeyCode;
            if LastKey=10 then begin
              inc(FileNum19);
            end else begin
              if LastKey>255 then begin
                goto Branch;
              end;
              if (LastKey=8) and (PhonFlag12<>0) then begin
                delete(PhonFlag12View, PhonFlag12, 1);
                FileNum19 := 1;
              end else begin
                if (PhonFlag12<21) and (LastKey>31) then begin
                  PhonFlag12View := PhonFlag12View+chr(WinPFlag8);
                  FileNum19 := 1;
                end;
              end;
            end;
            Branch: ;
            PhonFlag12View := UpperString(PhonFlag12View);
            CloseWindow;
            RunWindows4;
            if PhonFlag12<>0 then begin
              FidoFlag23 := 0;
              while (FileNum19<=PhonPosn) and (FidoFlag23=0) do begin
                if ((pos(PhonFlag12View, UpperString(PText255At2(DialTotalBuffer[FileNum19])^.v)))<>0) or ((pos(
  PhonFlag12View, UpperString(
PText255At33(DialTotalBuffer[FileNum19])^.v)))<>0) or ((pos(PhonFlag12View, UpperString(PText255At78(
  DialTotalBuffer[FileNum19])^.v)))<>0) or ((
pos(PhonFlag12View, UpperString(PText255At108(DialTotalBuffer[FileNum19])^.v)))<>0) or ((pos(PhonFlag12View, UpperString(
  PText255At149(
DialTotalBuffer[FileNum19])^.v)))<>0) then begin
                  FidoFlag23 := 1;
                end else begin
                  inc(FileNum19);
                end;
              end;
              if FidoFlag23<>0 then begin
                PhonPosn2 := FileNum19;
                if PhonFlag11View>=PhonPosn then begin
                  PhonFlag20 := PhonPosn2Value;
                end else begin
                  if (PhonPosn - PhonPosn2)>=PhonFlag11View then begin
                    PhonFlag20 := 1;
                  end else begin
                    PhonFlag20 := PhonFlag11View - (PhonPosn - PhonPosn2);
                  end;
                end;
                ProcessPhoneBk;
                DrawPhoneBk2;
              end;
            end;
          until (LastKey=13) or (LastKey=27) or (LastKey=328) or (LastKey=336) or (PhonFlag12=0);
          if LastKey<>13 then begin
            LastKey := 0;
          end;
          EngFlag6 := FileFlag33;
        end;
      end;
      77, 109: begin
        if ReportTermUtilPassword(2)<>0 then begin
          LastKey := 4096;
        end;
      end;
      80, 112: begin
        if ReportTermUtilPassword(2)<>0 then begin
          FidoFlag23 := 0;
          if KeysPosn<>(-1) then begin
            FidoFlag23 := ConfirmChoice('You are still online a system in this phonebook, assume hangup ?', 0, 0);
            if FidoFlag23<>0 then begin
              ReportDialogsCarrier(0);
              FidoFlag23 := 1;
            end;
          end else begin
            FidoFlag23 := 1;
          end;
          if FidoFlag23<>0 then begin
            SetHelpTopic('PHONEBOO.HLP', '^hP^n');                      { Select help for this screen. }
            HelpBufPtr := @ShowContextHelp;
            ImpoFlag7Text := PhonArea4;
            RunConfig2(ImpoFlag7Text);
            if ImpoFlag7Text<>PhonArea4 then begin
              if PhonBuf2Buffer[XferFlag22]<>ImpoFlag7Text then begin
                FidoFlag23 := 1;
                if SetuFlag88<>0 then begin
                  FidoFlag23 := ConfirmChoice('Use as default book for '+SetuFlag29Buffer[XferFlag22], 0, 0);
                end;
                if FidoFlag23<>0 then begin
                  Slot131[XferFlag22].v := ImpoFlag7Text;
                end;
              end;
              if FidoFlag26<>0 then begin
                PhoneIOWriteBlockPhonebook(0);
              end;
              PhonArea4 := ImpoFlag7Text;
              PhoneIOReadBlockPhonebook;
              if FidoFlag26<>0 then begin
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
            ImpoFlag7Text := SetuArea2+PText255At201(DialTotalBuffer[PhonPosn2])^.v+'.CAP';
            if (ReportDialogsEditor(ImpoFlag7Text)<>0) and ((ConfirmChoice('Delete '+NamePart(ImpoFlag7Text), 0, 0))<>0)
  then begin
              EraseFile(ImpoFlag7Text);
            end;
          end;
        end;
      end;
      78, 110, 305: begin
        if SetuFlag3<>0 then begin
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
        PhonFlag14 := byte(PhonFlag14=0);
        ProcessPhoneBk;
        if (PhonFlag14<>0) and (PhonNum2>0) then begin
          TimeTermUtil4('Flashing entries has not been called in '+LongStr(PhonNum2)+' days', 30, 1);
        end;
      end;
      301: begin
        ConfirmTermEng;
      end;
    end;
  until ((((WinPFlag8 in [13, 27, 68, 76, 100, 108]) and (PhonFlag3=0)) or (LastKey=65520) or (LastKey=4096)) and (
  PhonPosn>0))
or ((LastKey=27) and (PhonPosn=0)) or (LastKey=65535);
  CloseWindow;
  if (PhonFlag22<>0) and ((ScreenRows=43) or (ScreenRows=50)) then begin
    RunWindows8;
    SetDialogs2;
    RunTermEng6(DialFlag17, DialFlag18);
  end;
  CloseWindow;
  if (Arg<>0) or (LastKey=4096) then begin
    if (WinPFlag8 in [13, 68, 100]) and (PhonFlag3=0) and (PhonPosn>0) then begin
      RunDialer(1);
    end else begin
      if (LastKey<>27) and ((DialFlag6<>0) or (GetApCom3(EngTotal)<>0)) then begin
        ShowErrorMessage('You are allready online, hangup first', 1);
      end else begin
        if LastKey=4096 then begin
          DialerFindFileNumber(Arg);
        end else begin
          if (WinPFlag8 in [76, 108]) and (PhonFlag3=0) and (PhonPosn>0) then begin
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
{ Mark the start of the interval. }
procedure ReportPhoneBkMemory(Arg: integer);
begin
  if FidoFlag26=0 then begin
    PhoneIOReadBlockPhonebook;
  end;
  if FidoFlag26<>0 then begin
    if maxavail<16384 then begin
      ShowErrorMessage('Not enough memory', 1);
    end else begin
      if Arg<0 then begin
        PhonFlag14 := 0;
        repeat
          RunPhoneBk5(byte(Arg<>(-2)));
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
  PhonFlag8 := 1;
  PhonFlag9 := 1;
  PhonFlag10 := 1;
  PhoneIOReadDate;
  FidoFlag26 := 0;
  PhonFlag13 := 3;
end.
