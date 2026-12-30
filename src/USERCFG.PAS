{ User profiles, logging, login strings. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit UserCfg;
interface
uses TTypes;
procedure RunUserCfg;
procedure ShowUserCfgFax;
procedure RunUserCfg2;
procedure RunUserCfg4;
procedure RunUserCfg5;
procedure ShowUserCfgFile;
implementation
uses Dos, Overlay, TermCnst, TermVars, Config, TermHelp, Dialogs, TermUI, EntryEd, CostEdit, Startup, TermUtil, HelpList,
  TermEng, FileUtil, WinPick, Windows, StrUtil;
type
  TFields=record case byte of 0: (Val: byte); 1: (Buf190: array[0..0] of byte; Temp: string); 2: (Buf191: array[0..11]
of byte; Temp2: string); 3: (Buf192: array[0..20] of byte; Val2: byte); 4: (Buf193: array[0..21] of byte; Val3: byte); 5:
  (
  Buf194: array[0..22] of byte; Val4: byte); 6: (Buf195: array[0..23] of byte; Val5: byte); 7: (Buf196: array[0..24] of
  byte;
Val6: byte); 8: (Buf197: array[0..25] of byte; Val7: byte); 9: (Buf198: array[0..26] of byte; Val8: byte); 10: (
  Buf199: array[0..27] of byte; Val9: byte); 11: (Buf200: array[0..0] of byte; Temp3: TStr10); 12: (Buf201: array[0..11]
  of byte;
 Val10: byte) end; PFields=^TFields;
  TFields2=record case byte of 0: (Temp4: string); 1: (Temp5: TStr30) end; PFields2=^TFields2;
var
  ConfigCharsView: ZSet absolute ConfigChars;
  AllCharsView: ZSet absolute AllChars;
  ModemCharsView: ZSet absolute ModemChars;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  Slot29: longint absolute RandSeed;
  ModeBufBuffer: array[0..1] of TStr80 absolute ModeBuf;
  HelpBufPtr: pointer absolute HelpBuf;
  UserAreaBuffer: array[0..1] of byte absolute UserArea;
  UserArea2Buffer: array[0..1] of byte absolute UserArea2;
  UserArea3Buffer: array[0..1] of byte absolute UserArea3;
  UserBufView: file absolute UserBuf;
  UserBufView2: FByte absolute UserBuf;
  InfoFlag13View: TStr20 absolute InfoFlag13;
  UserFlag7Buffer: array[0..1] of TStr16 absolute UserFlag7;
  UserFlag7Buffer2: array[0..1] of TByteArray17 absolute UserFlag7;
  DialArea29Buffer: array[0..1] of TStr30 absolute DialArea29;
  UtilFlag6View: TStr46 absolute UtilFlag6;
  ConfFlag32Buffer: array[0..1] of TByteArray29 absolute ConfFlag32;
  Slot20: array[0..1] of record v: byte; f: array[1..28] of byte end absolute ProtFlag33;
  UserArea10Text: string absolute UserArea10;
  UserBuf2Text: string absolute UserBuf2;
  UserBuf2View: TStr30 absolute UserBuf2;
  UserBuf3Buffer: array[0..1] of TStr53 absolute UserBuf3;
  Slot69: array[0..1] of record v: TStr8; f: array[1..45] of byte end absolute UserBuf3;
  InfoBuf9View: TStr50 absolute InfoBuf9;
  Slot70: array[0..1] of record v: TStr44; f: array[1..9] of byte end absolute UserBuf4;
  UserBuf4Buffer: array[0..1] of TStr53 absolute UserBuf4;
  EmsiBufBuffer: array[0..1] of TStr40 absolute EmsiBuf;
  EmsiBuf2Buffer: array[0..1] of TStr40 absolute EmsiBuf2;
  PhonBuf3Buffer: array[0..1] of TStr40 absolute PhonBuf3;
  EmsiBuf3Buffer: array[0..1] of TStr40 absolute EmsiBuf3;
  Slot26: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf5;
  UserBuf5Buffer: array[0..1] of TStr189 absolute UserBuf5;
  Slot43: array[0..1] of record v: TStr30; f: array[1..159] of byte end absolute UserBuf5;
  UserBuf5Buffer2: array[0..1] of TByteArray190 absolute UserBuf5;
  UserBuf6Buffer: array[0..1] of TStr189 absolute UserBuf6;
  Slot71: array[0..1] of record v: TStr30; f: array[1..159] of byte end absolute UserBuf6;
  UserBuf7Buffer: array[0..1] of TStr189 absolute UserBuf7;
  Slot72: array[0..1] of record v: TStr24; f: array[1..165] of byte end absolute UserBuf7;
  UserBuf7Buffer2: array[0..1] of TByteArray190 absolute UserBuf7;
  InfoBuf11View: TStr40 absolute InfoBuf11;
  Slot73: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf8;
  UserBuf8Buffer: array[0..1] of TStr189 absolute UserBuf8;
  Slot74: array[0..1] of record v: TStr24; f: array[1..165] of byte end absolute UserBuf8;
  UserBuf8Buffer2: array[0..1] of TByteArray190 absolute UserBuf8;
  Slot75: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag15;
  UserFlag15Buffer: array[0..1] of TByteArray190 absolute UserFlag15;
  Slot76: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag16;
  UserFlag16Buffer: array[0..1] of TByteArray190 absolute UserFlag16;
  Slot77: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag17;
  UserFlag17Buffer: array[0..1] of TByteArray190 absolute UserFlag17;
  Slot78: array[0..1] of record v: byte; f: array[1..189] of byte end absolute InfoFlag78;
  InfoFlag78Buffer: array[0..1] of TByteArray190 absolute InfoFlag78;
  InfoFlag78View: TStr40 absolute InfoFlag78;
  Slot79: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag18;
  UserFlag18Buffer: array[0..1] of TByteArray190 absolute UserFlag18;
  Slot80: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag19;
  UserFlag19Buffer: array[0..1] of TByteArray190 absolute UserFlag19;
  Slot81: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag20;
  UserFlag20Buffer: array[0..1] of TByteArray190 absolute UserFlag20;
  Slot82: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag21;
  UserFlag21Buffer: array[0..1] of TByteArray190 absolute UserFlag21;
  Slot83: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag22;
  UserFlag22Buffer: array[0..1] of TByteArray190 absolute UserFlag22;
  Slot28: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag23;
  UserFlag23Buffer: array[0..1] of TByteArray190 absolute UserFlag23;
  UserBuf9Buffer: array[0..1] of TStr189 absolute UserBuf9;
  Slot84: array[0..1] of record v: TStr30; f: array[1..159] of byte end absolute UserBuf9;
  ImpoBufBuffer: array[0..1] of TByteArray190 absolute ImpoBuf;
  Slot21: array[0..1] of record v: TByteArray8; f: array[1..182] of byte end absolute ImpoBuf;
  Slot85: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag25;
  Slot86: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag26;
  Slot87: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag27;
  UserFlag27Buffer: array[0..1] of TByteArray190 absolute UserFlag27;
  UserBuf10Buffer: array[0..1] of TStr189 absolute UserBuf10;
  Slot88: array[0..1] of record v: TStr25; f: array[1..164] of byte end absolute UserBuf10;
  Slot89: array[0..1] of record v: byte; f: array[1..12] of byte end absolute UserBuf11;
  UserBuf11Buffer: array[0..1] of TStr12 absolute UserBuf11;
  UserTotal2Value: byte absolute UserTotal2;
  CostNumValue: byte absolute CostNum;
  UserTotal3Value: byte absolute UserTotal3;
  UserTotal4Value: byte absolute UserTotal4;
  Slot90: array[0..1] of record v: TStr16; f: array[1..39] of byte end absolute UserBuf12;
  UserBuf12Buffer2: array[0..1] of TStr55 absolute UserBuf12;
  Slot91: array[0..1] of record v: TStr25; f: array[1..30] of byte end absolute UserBuf13;
  UserBuf13Buffer: array[0..1] of TStr55 absolute UserBuf13;
  Slot92: array[0..1] of record v: byte; f: array[1..55] of byte end absolute UserFlag30;
  UserFlag30Buffer: array[0..1] of TByteArray56 absolute UserFlag30;
  Slot93: array[0..1] of record v: byte; f: array[1..55] of byte end absolute UserFlag31;
  UserFlag31Buffer: array[0..1] of TByteArray56 absolute UserFlag31;
  UserBuf14Buffer: array[0..1] of TStr55 absolute UserBuf14;
  Slot94: array[0..1] of record v: TStr8; f: array[1..47] of byte end absolute UserBuf14;
  UserBuf14Buffer2: array[0..1] of TByteArray56 absolute UserBuf14;
  Slot95: array[0..1] of record v: byte; f: array[1..55] of byte end absolute UserFlag32;
  UserFlag32Buffer: array[0..1] of TByteArray56 absolute UserFlag32;
  Slot96: array[0..1] of record v: byte; f: array[1..55] of byte end absolute UserFlag33;
  UserFlag33Buffer: array[0..1] of TByteArray56 absolute UserFlag33;
  Slot97: array[0..1] of record v: byte; f: array[1..45] of byte end absolute NodeArea;
  NodeAreaBuffer: array[0..1] of TStr45 absolute NodeArea;
  Slot98: array[0..1] of record v: TStr12; f: array[1..13] of byte end absolute UserBuf15;
  UserBuf15Buffer: array[0..1] of TStr25 absolute UserBuf15;
  Slot99: array[0..1] of record v: TStr12; f: array[1..13] of byte end absolute UserArea16;
  UserArea16Buffer: array[0..1] of TStr25 absolute UserArea16;
  UserBuf16Buffer: array[0..1] of TStr25 absolute UserBuf16;
  Slot48: array[0..1] of record v: TStr4; f: array[1..21] of byte end absolute UserBuf16;
  Slot49: array[0..1] of record v: TStr20; f: array[1..5] of byte end absolute UserBuf17;
  UserBuf17Buffer: array[0..1] of TStr25 absolute UserBuf17;
  FidoFlag15Text: string absolute FidoFlag15;
  FidoFlag15View: TStr46 absolute FidoFlag15;
  FidoStreamView: file absolute FidoStream;
  FileNum19Value: byte absolute FileNum19;
  ImpoFlag7Text: string absolute ImpoFlag7;
  UIFlag45Text: string absolute UIFlag45;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  ProgFlagView: TStr80 absolute ProgFlag;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Run user cfg. }
procedure RunUserCfg;
  { Setup terminal settings and help. }
  procedure UserCfgFindFileTerminal(Val11: byte);
  begin
    OpenWindow(CentreCol - 25, 8, CentreCol + 25, 20, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Terminal setup '+
  LongStr(Val11)+' ');
    UserFlag51 := SetuFlag31;
    ProcessWindows(18, 1, 18, 11, 179);
    WriteAt(18, 0, chr(UserFlag3));
    WriteAt(18, 12, chr(UserFlag4));
    UserFlag51 := SetuFlag33;
    WriteAt(2, 1, 'Emulation');
    WriteAt(2, 2, 'Comment');
    WriteAt(2, 3, 'Keyboard file');
    WriteAt(2, 4, 'Scroll screen');
    WriteAt(2, 5, 'Local echo');
    WriteAt(2, 6, 'Add linefeed');
    WriteAt(2, 7, 'Strip high');
    WriteAt(2, 8, 'Erase backspace');
    WriteAt(2, 9, 'Ignore null');
    WriteAt(2, 10, 'Statusline');
    WriteAt(2, 11, 'ANSI music');
    WriteAt(28, 3, '.KBD');
    UserFlag51 := SetuFlag34;
    with PFields(@ConfFlag32Buffer[Val11])^ do begin
      WriteAt(20, 1, copy(GetDialogsTerminal(Val), 1, 12));
      WriteAt(20, 2, Temp);
      WriteAt(20, 3, Temp2);
      WriteAt(20, 4, YesNo(Val2));
      WriteAt(20, 5, YesNo(Val3));
      WriteAt(20, 6, YesNo(Val4));
      WriteAt(20, 7, YesNo(Val5));
      WriteAt(20, 8, YesNo(Val6));
      WriteAt(20, 9, YesNo(Val7));
      WriteAt(20, 10, YesNo(Val8));
      WriteAt(20, 11, YesNo(Val9));
      SetHelpTopic('EMULATIO.HLP', '^hSetup terminal^n');               { Select help for this screen. }
      repeat
        HelpBufPtr := @ShowContextHelp;
        FormatHelpListFiles(24);
        ConfFlag3 := 1;
        ConfNum := 339;
        LastKey := PickItem(1, 11, UserFlag41, SetuFlag36, 1, 17, 1);
        if (LastKey=13) or ((UserFlag41=3) and (LastKey=339)) then begin
          case UserFlag41 of
            1: begin
              ShowConfig5(Val);
              WriteColourAt(20, 1, SetuFlag34, copy(GetDialogsTerminal(Val), 1, 12));
            end;
            2: begin
              SetuNum5 := GetTermEng3(20, 2, 10, Temp3);
            end;
            3: begin
              if LastKey=339 then begin
                Val10 := 0;
              end else begin
                RunConfig3('Keyboards', PhonArea2, 'KBD', Val10);
              end;
              WriteColourAt(20, 3, SetuFlag34, PadRight(Temp2, 8));
            end;
            4: begin
              ToggleYesNo(20, 4, Val2);
            end;
            5: begin
              ToggleYesNo(20, 5, Val3);
            end;
            6: begin
              ToggleYesNo(20, 6, Val4);
            end;
            7: begin
              ToggleYesNo(20, 7, Val5);
            end;
            8: begin
              ToggleYesNo(20, 8, Val6);
            end;
            9: begin
              ToggleYesNo(20, 9, Val7);
            end;
            10: begin
              ToggleYesNo(20, 10, Val8);
            end;
            11: begin
              ToggleYesNo(20, 11, Val9);
            end;
          end;
          LastKey := 0;
        end;
      until LastKey=27;
    end;
    LastKey := 0;
    CloseWindow;
  end;
begin
  OpenWindow(CentreCol - 7, 12, CentreCol + 17, 16, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Emulation setup ');
  UserFlag51 := SetuFlag33;
  WriteAt(2, 1, 'Default terminal');
  WriteAt(2, 2, 'Setup terminal');
  WriteAt(2, 3, 'Edit keyboard');
  SetHelpTopic('EMULATIO.HLP', '');                                     { Select help for this screen. }
  repeat
    FormatHelpListFiles(23);
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, 3, UserFlag39, SetuFlag36, 1, 0, 1);
    if LastKey=13 then begin
      case UserFlag39 of
        1: begin
          ShowConfigTerminal(UserFlag9, 0, 0);
        end;
        2: begin
          ShowConfigTerminal(UserFlag40, 0, 1);
          if LastKey<>65535 then begin
            UserCfgFindFileTerminal(UserFlag40);
            if StarFlag22=UserFlag9 then begin
              ReportTermUtil(StarFlag22);
              KeysFlag25 := Slot20[StarFlag22].v;
              SetuFlag110 := 1;
            end;
          end;
        end;
        3: begin
          ImpoFlag7 := 0;
          RunConfig3('Keyboards', PhonArea2, 'KBD', ImpoFlag7Text);
          if ImpoFlag7<>0 then begin
            FidoFlag23 := 0;
            findfirst(PhonArea2+ImpoFlag7Text+'.KBD', 32, SearchRec(ConfBuf9View));
            if DosStatus<>0 then begin
              if ConfirmChoice('Copy from another .KBD file ?', 0, 1)<>0 then begin
                RunConfig3('Keyboards', PhonArea2, 'KBD', UIFlag45Text);
                TermUtilAssignFile4(UIFlag45Text);
              end else begin
                fillchar(InfoFlag13View, 2000, 0);
              end;
            end;
            RunEntryEd(ImpoFlag7Text, FidoFlag23);
          end;
          LastKey := 0;
        end;
      end;
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
end;
{ Window for Host settings. }
procedure ShowUserCfgFax;
begin
  OpenWindow(CentreCol - 38, 3, CentreCol + 38, 22, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Host settings ');
  UserFlag51 := SetuFlag31;
  for FileNum19 := 1 to 18 do begin
    WriteAt(16, FileNum19Value, '³');
  end;
  WriteAt(16, 0, chr(UserFlag3));
  WriteAt(16, 19, chr(UserFlag4));
  UserFlag51 := SetuFlag33;
  WriteAt(2, 1, 'Host init');
  WriteAt(2, 2, 'Open system');
  WriteAt(2, 3, 'Send path');
  WriteAt(2, 4, 'Receive path');
  WriteAt(2, 5, 'Shut down pwd');
  WriteAt(2, 6, 'Allow sound');
  WriteAt(2, 7, 'Ring count');
  WriteAt(2, 8, 'Callback wait');
  WriteAt(2, 9, 'Fax receive');
  WriteAt(2, 10, 'Fax init');
  WriteAt(2, 11, 'Fax answer');
  WriteAt(2, 12, 'Fax internal');
  WriteAt(2, 13, 'Fax command');
  WriteAt(2, 14, 'External 1');
  WriteAt(2, 15, 'External 2');
  WriteAt(2, 16, 'External 3');
  WriteAt(18, 17, '!P=COM1-8  !C=COM0-7  !0=DownloadPath  !E=No COMMAND.COM');
  WriteAt(18, 18, '!M=Swap mem.  !W=Wait after  !B=Baud  !I=Irq  !A=Address');
  UserFlag51 := SetuFlag34;
  WriteAt(18, 1, UserArea6);
  WriteAt(18, 2, YesNo(HostFlag3));
  WriteAt(18, 3, UserArea7);
  WriteAt(18, 4, UserArea8);
  WriteAt(18, 5, GetTermUtil4(UserArea9));
  WriteAt(18, 6, YesNo(UserFlag10));
  WriteAt(18, 7, LongStr(UserFlag11));
  WriteAt(18, 8, LongStr(HostFlag4));
  WriteAt(18, 9, YesNo(HostFlag5));
  WriteAt(18, 10, UserArea10Text);
  WriteAt(18, 11, UserBuf2Text);
  WriteAt(18, 12, YesNo(UserFlag12));
  WriteAt(18, 13, InfoBuf9View);
  for FileNum19 := 1 to 3 do begin
    WriteAt(18, FileNum19 + 13, PadRight(UserBuf3Buffer[FileNum19], 9)+UserBuf4Buffer[FileNum19]);
  end;
  repeat
    SetHelpTopic('HOSTSETT.HLP', '');                                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    FormatHelpListFiles(25);
    LastKey := PickItem(1, 16, UserFlag42, SetuFlag36, 1, 15, 1);
    if LastKey=13 then begin
      case UserFlag42 of
        1: begin
          SetuNum5 := GetTermEng3(18, 1, 57, UserArea6);
        end;
        2: begin
          ToggleYesNo(18, 2, HostFlag3);
        end;
        3: begin
          repeat
            UserFlag := 1;
            SetuNum5 := RunWinPick4(18, 3, SetuFlag34, SetuFlag35, 45, UserArea7, AllCharsView-ModemCharsView);
            UserFlag := 0;
            UserArea7 := AddBackslash(TrimChars(UserArea7, [32]));
            WriteAt(18, 3, PadRight(UserArea7, 47));
          until TermUIFindFileDirectory(UserArea7)<>0;
        end;
        4: begin
          repeat
            UserFlag := 1;
            SetuNum5 := RunWinPick4(18, 4, SetuFlag34, SetuFlag35, 45, UserArea8, AllCharsView-ModemCharsView);
            UserFlag := 0;
            UserArea8 := AddBackslash(TrimChars(UserArea8, [32]));
            WriteAt(18, 4, PadRight(UserArea8, 47));
          until TermUIFindFileDirectory(UserArea8)<>0;
        end;
        5: begin
          SetDialogsPassword(UserArea9);
          UserArea9 := UserArea9;
          UserFlag := 1;
          UserFlag2 := 0;
          repeat
            LastKey := RunWinPick4(18, 5, SetuFlag34, SetuFlag35, 24, UserArea9, AllCharsView);
          until (LastKey=27) or (DialogsAllocBufferPassword(UserArea9, 24)<>0);
          UserFlag2 := 1;
          UserFlag := 0;
          WriteAt(18, 5, GetTermUtil4(UserArea9));
        end;
        6: begin
          ToggleYesNo(18, 6, UserFlag10);
        end;
        7: begin
          SetuNum5 := DrawWinPick3(18, 7, SetuFlag34, SetuFlag35, 3, 100, UserFlag11);
        end;
        8: begin
          SetuNum5 := DrawWinPick3(18, 8, SetuFlag34, SetuFlag35, 3, 255, HostFlag4);
        end;
        9: begin
          ToggleYesNo(18, 9, HostFlag5);
        end;
        10: begin
          SetuNum5 := GetTermEng3(18, 10, 57, UserArea10);
        end;
        11: begin
          SetuNum5 := GetTermEng3(18, 11, 30, UserBuf2View);
        end;
        12: begin
          ToggleYesNo(18, 12, UserFlag12);
        end;
        13: begin
          SetuNum5 := GetTermEng3(18, 13, 50, InfoBuf9View);
        end;
        14..16: begin
          SetuNum5 := GetTermEng3(18, UserFlag42, 8, Slot69[UserFlag42 - 13].v);
          if SetuNum5=13 then begin
            SetuNum5 := GetTermEng3(27, UserFlag42, 44, Slot70[UserFlag42 - 13].v);
          end;
        end;
      end;
      LastKey := 0;
    end;
  until LastKey=27;
  CloseWindow;
end;
{ Run user cfg. }
procedure RunUserCfg2;
  { Login strings settings and help. }
  procedure ShowUserCfgName;
  begin
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 23, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, ' Login strings ');
    UserFlag51 := SetuFlag33;
    WriteAt(7, 1, 'Incoming name questions             Incoming password questions');
    for FileNum19 := 1 to 20 do begin
      WriteAt(2, FileNum19 + 1, NumberField(FileNum19, 2));
    end;
    UserFlag51 := SetuFlag31;
    for FileNum19 := 1 to 21 do begin
      WriteAt(5, FileNum19Value, '³');
    end;
    WriteAt(5, 0, chr(UserFlag3));
    WriteAt(5, 22, chr(UserFlag4));
    UserFlag51 := SetuFlag34;
    for FileNum19 := 1 to 20 do begin
      WriteAt(7, FileNum19 + 1, EmsiBufBuffer[FileNum19]);
      WriteAt(43, FileNum19 + 1, EmsiBuf2Buffer[FileNum19]);
    end;
    FormatHelpListFiles(27);
    repeat
      SetHelpTopic('LOGINSCR.HLP', '^hLogin strings^n');
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(2, 20, UserFlag45, SetuFlag36, 1, 4, 1);
      if LastKey=13 then begin
        UserFlag := 1;
        SetuNum5 := GetTermEng3(7, UserFlag45 + 1, 35, EmsiBufBuffer[UserFlag45]);
        WriteAt(7, UserFlag45 + 1, EmsiBufBuffer[UserFlag45]);
        if SetuNum5=13 then begin
          SetuNum5 := GetTermEng3(43, UserFlag45 + 1, 35, EmsiBuf2Buffer[UserFlag45]);
          WriteAt(43, UserFlag45 + 1, EmsiBuf2Buffer[UserFlag45]);
        end;
        UserFlag := 0;
        LastKey := 0;
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
  end;
  { Mini scripts settings and help. }
  procedure ShowUserCfgSend;
  begin
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 23, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, ' Mini Scripts ');
    UserFlag51 := SetuFlag33;
    WriteAt(2, 1, 'Login type                            Mini script');
    WriteColourAt(0, 18, SetuFlag31, 'Ã'+RepeatChar(196, 78)+'´');
    UserFlag51 := SetuFlag33;
    WriteAt(2, 19, '!Dx Delay x seconds      !E  Send escapes      !W   Wait for name question');
    WriteAt(2, 20, '!N  Send full name       !F  Send First name   !L   Send Last name');
    WriteAt(2, 21, '!P  Wait/Send password   !I  IEMSI off         !num (0-255, !13=Return)');
    UserFlag51 := SetuFlag34;
    for FileNum19 := 1 to 16 do begin
      WriteAt(2, FileNum19 + 1, PhonBuf3Buffer[FileNum19]);
      WriteAt(40, FileNum19 + 1, EmsiBuf3Buffer[FileNum19]);
    end;
    FormatHelpListFiles(28);
    repeat
      SetHelpTopic('LOGINSCR.HLP', '^hMini scripts^n');
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(2, 16, UserFlag44, SetuFlag36, 2, 38, 1);
      if LastKey=13 then begin
        SetuNum5 := GetTermEng3(2, UserFlag44 + 1, 37, PhonBuf3Buffer[UserFlag44]);
        if SetuNum5=13 then begin
          SetuNum5 := GetTermEng3(40, UserFlag44 + 1, 38, EmsiBuf3Buffer[UserFlag44]);
        end;
        LastKey := 0;
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
  end;
begin
  OpenWindow(CentreCol - 10, 10, CentreCol + 32, 15, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Login strings/scripts ');
  UserFlag51 := SetuFlag31;
  for FileNum19 := 1 to 4 do begin
    WriteAt(17, FileNum19Value, '³');
  end;
  WriteAt(17, 5, chr(UserFlag4));
  UserFlag51 := SetuFlag33;
  WriteAt(2, 1, 'Script delay');
  WriteAt(2, 2, 'Login timeout');
  WriteAt(2, 3, 'Strings');
  WriteAt(2, 4, 'Mini Scripts');
  UserFlag51 := SetuFlag34;
  WriteAt(19, 1, LongStr(UserFlag13));
  WriteAt(19, 2, LongStr(UserFlag14));
  repeat
    FormatHelpListFiles(26);
    SetHelpTopic('LOGINSCR.HLP', '');                                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, 4, UserFlag43, SetuFlag36, 1, 16, 1);
    if LastKey=13 then begin
      case UserFlag43 of
        1: begin
          SetuNum5 := DrawWinPick3(19, 1, SetuFlag34, SetuFlag35, 3, 255, UserFlag13);
        end;
        2: begin
          SetuNum5 := DrawWinPick3(19, 2, SetuFlag34, SetuFlag35, 3, 255, UserFlag14);
        end;
        3: begin
          ShowUserCfgName;
        end;
        4: begin
          ShowUserCfgSend;
        end;
      end;
      LastKey := 0;
    end;
  until LastKey=27;
  CloseWindow;
end;
{ Run user cfg. }
procedure RunUserCfg4;
  { Run user cfg. }
  procedure RunUserCfg3;
  var
    Val12: byte;
    Val13: byte absolute Val12;
    { Encrypt logfile settings and help. }
    procedure UserCfgAssignFilePassword;
    var
      Val14: byte;
      Val15: byte absolute Val14;
      Buf202: array[1..81] of byte;
      Val16: byte absolute Buf202;
      Temp6: string absolute Buf202;
    begin
      UserArea4 := GetStrUtil13(UserArea4, 83312654);
      UserArea5 := GetStrUtil13(UserArea5, 85654);
      OpenWindow(CentreCol - 37, 8, CentreCol + 37, 12, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Encrypted logfile ');
      UserFlag51 := SetuFlag31;
      ProcessWindows(25, 1, 25, 3, 179);
      WriteAt(25, 0, chr(UserFlag3));
      WriteAt(25, 4, chr(UserFlag4));
      UserFlag51 := SetuFlag33;
      WriteAt(2, 1, 'Secondary logfile');
      WriteAt(2, 2, 'Password');
      WriteAt(2, 3, 'Decrypt/View logfile');
      UserFlag51 := SetuFlag34;
      WriteAt(27, 1, UserArea4);
      WriteAt(27, 2, GetTermUtil4(UserArea5));
      Val15 := 1;
      repeat
        HelpArea3 := 'Filename of extra logfile';
        HelpArea4 := 'Password to use when encrypting logfile';
        HelpArea5 := 'Decrypt and view encrypted logfile';
        SetHelpTopic('USERSSET.HLP', '^hEncrypt logfile^n');            { Select help for this screen. }
        HelpBufPtr := @ShowContextHelp;
        LastKey := PickItem(1, 3, Val15, SetuFlag36, 1, 24, 1);
        if LastKey=13 then begin
          if StarFlag16<>7 then begin
            ShowDialogsConfiguration;
          end else begin
            case Val15 of
              1: begin
                GetTermEng3(27, 1, 45, UserArea4);
                assign(UserBufView, ExpandEnv(UserArea4));
              end;
              2: begin
                UserFlag := 1;
                UserFlag2 := 0;
                repeat
                  LastKey := GetTermEng3(27, 2, 16, UserArea5);
                until (LastKey=27) or (DialogsAllocBufferPassword(UserArea5, 16)<>0);
                UserFlag2 := 1;
                UserFlag := 0;
                WriteAt(27, 2, GetTermUtil4(UserArea5));
                UserTotal := GetStartup2(GetStrUtil13(UserArea5, 85654));
              end;
              3: begin
                ImpoFlag7Text := 'DECRYPT.LOG';
                SetuNum5 := ShowTermUtil2(ImpoFlag7Text, 'Enter new filename', 39, AllCharsView);
                if SetuNum5=13 then begin
                  reset(UserBufView, 81);
                  if ioresult<>0 then begin
                    ShowErrorMessage('Could not open '+UserArea4, 1);
                  end else begin
                    assign(FidoStream, ImpoFlag7Text);
                    rewrite(FidoStream);
                    if ioresult<>0 then begin
                      ShowErrorMessage('Could not write to '+ImpoFlag7Text, 1);
                    end else begin
                      ShowTermUtil('Decrypting');
                      while (byte(eof(UserBufView)))=0 do begin
                        Slot29 := UserTotal;
                        read(UserBufView2, Val16);
                        if UserTotal<>0 then begin
                          for FileNum19 := 0 to 80 do begin
                            mem[sseg: ofs(Val16) + FileNum19] := (mem[sseg: ofs(Val16) + FileNum19]) xor random(256);
                          end;
                        end;
                        writeln(FidoStream, copy(Temp6, 1, 80));
                      end;
                      close(FidoStream);
                      CloseWindow;
                      if ioresult<>0 then begin
                        ShowErrorMessage('Write error', 1);
                      end else begin
                        ReportDialogsList(ImpoFlag7Text);
                        if ConfirmChoice('Erase '+ImpoFlag7Text, 0, 1)<>0 then begin
                          erase(FidoStreamView);
                        end;
                      end;
                    end;
                    close(UserBufView);
                    FidoNum3 := ioresult;
                  end;
                end;
              end;
            end;
          end;
        end;
      until LastKey=27;
      CloseWindow;
      UserArea5 := GetStrUtil13(UserArea5, 85654);
      UserArea4 := GetStrUtil13(UserArea4, 83312654);
      LastKey := 0;
    end;
    { Run user cfg. }
    procedure RunUserCfg6;
    var
      Val14: byte;
      Val15: byte absolute Val14;
      { Network lock settings and help. }
      procedure UserCfgSeekFilePassword;
      var
        Buf203: array[1..128] of byte;
        Val17: byte absolute Buf203;
        Temp7: file absolute Buf203;
        Temp8: FByte absolute Buf203;
        Arg: array[1..1] of byte;
      begin
        TermUtilAssignFile6(Val17);
        if PhonFlag40<>0 then begin
          ShowErrorMessage('Lock error', 1);
        end else begin
          {$I+}seek(Temp7, CallTotal3 + 6); {$I-}
          ImpoFlag6 := 5;
          UserFlag5 := ImpoFlag6;
          {$I+}write(Temp8, ImpoFlag6); {$I-}
          UserArea := GetStrUtil13(PadRight(UserArea, 69), 56363);
          for FileNum19 := 0 to 69 do begin
            ImpoFlag6 := UserAreaBuffer[FileNum19];
            {$I+}write(Temp8, ImpoFlag6); {$I-}
          end;
          UserArea2 := GetStrUtil13(PadRight(UserArea2, 69), 12345);
          for FileNum19 := 0 to 69 do begin
            ImpoFlag6 := UserArea2Buffer[FileNum19];
            {$I+}write(Temp8, ImpoFlag6); {$I-}
          end;
          UserArea3 := GetStrUtil13(PadRight(UserArea3, 69), 3421);
          for FileNum19 := 0 to 69 do begin
            ImpoFlag6 := UserArea3Buffer[FileNum19];
            {$I+}write(Temp8, ImpoFlag6); {$I-}
          end;
          {$I+}close(Temp7); {$I-}
          ShowErrorMessage('Locked', 1);
        end;
      end;
    begin
      OpenWindow(CentreCol - 39, 8, CentreCol + 39, 13, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Network lock ');
      UserFlag51 := SetuFlag31;
      ProcessWindows(7, 1, 7, 4, 179);
      WriteAt(7, 0, chr(UserFlag3));
      WriteAt(7, 5, chr(UserFlag4));
      UserFlag51 := SetuFlag33;
      WriteAt(2, 1, 'Lock');
      WriteAt(2, 2, 'EXE');
      WriteAt(2, 3, 'KEY');
      WriteAt(2, 4, 'CFG');
      UserFlag51 := SetuFlag34;
      UserArea := UtilArea11+'EXE';
      CanonicalPath(UserArea);
      UserArea2 := UtilArea11+'KEY';
      CanonicalPath(UserArea2);
      UserArea3 := UtilArea11+'CFG';
      CanonicalPath(UserArea3);
      WriteAt(9, 2, UserArea);
      WriteAt(9, 3, UserArea2);
      WriteAt(9, 4, UserArea3);
      Val15 := 1;
      repeat
        HelpArea3 := 'Lock Terminate';
        HelpArea4 := 'Path and filename to TERMINAT.EXE';
        HelpArea5 := 'Path to keyfile, please rename the keyfile and make it hidden';
        HelpArea6 := 'Path to the only configuration file that can be used';
        SetHelpTopic('USERSSET.HLP', '^hNetwork lock^n');               { Select help for this screen. }
        HelpBufPtr := @ShowContextHelp;
        LastKey := PickItem(1, 4, Val15, SetuFlag36, 1, 6, 1);
        if LastKey=13 then begin
          if StarFlag16<>7 then begin
            ShowDialogsConfiguration;
          end else begin
            case Val15 of
              1: begin
                if (UserFlag5=4) and (ConfirmChoice('Remember to keep a backup of TERMINAT.EXE, continue', 0, 0)<>0) then
begin
                  UserCfgSeekFilePassword;
                  CloseWindow;
                  exit;
                end;
              end;
              2: begin
                UserFlag := 1;
                UserFlag2 := 0;
                LastKey := GetTermEng3(9, 2, 69, UserArea);
                UserFlag2 := 1;
                UserFlag := 0;
              end;
              3: begin
                UserFlag := 1;
                UserFlag2 := 0;
                LastKey := GetTermEng3(9, 3, 69, UserArea2);
                UserFlag2 := 1;
                UserFlag := 0;
              end;
              4: begin
                UserFlag := 1;
                UserFlag2 := 0;
                LastKey := GetTermEng3(9, 4, 69, UserArea3);
                UserFlag2 := 1;
                UserFlag := 0;
              end;
            end;
          end;
        end;
      until LastKey=27;
      CloseWindow;
      LastKey := 0;
    end;
  begin
    if ReportTermUtilPassword(7)<>0 then begin
      UIAddr := @RunWinPick6;
      for FileNum19 := 1 to 8 do begin
        UserFlag7Buffer[FileNum19] := GetStrUtil13(UserFlag7Buffer[FileNum19], 542323);
      end;
      OpenWindow(2, 4, 46, 15, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Security ');
      UserFlag51 := SetuFlag31;
      ProcessWindows(20, 1, 20, 10, 179);
      WriteAt(20, 0, chr(UserFlag3));
      WriteAt(20, 11, chr(UserFlag4));
      UserFlag51 := SetuFlag33;
      WriteAt(2, 1, 'Configuration');
      WriteAt(2, 2, 'Phonebook');
      WriteAt(2, 3, 'Point system');
      WriteAt(2, 4, 'File manager');
      WriteAt(2, 5, 'Screen blanker');
      WriteAt(2, 6, 'System Searcher');
      WriteAt(2, 7, 'Security menu');
      WriteAt(2, 8, 'Fax manager');
      WriteAt(2, 9, 'Encrypt logfile');
      UserFlag51 := SetuFlag34;
      for FileNum19 := 1 to 8 do begin
        WriteAt(22, FileNum19Value, GetTermUtil4(UserFlag7Buffer[FileNum19]));
      end;
      Val13 := 1;
      repeat
        UserFlag51 := SetuFlag33;
        if UserFlag5=4 then begin
          WriteAt(2, 10, 'Network lock');
        end else begin
          WriteAt(2, 10, '-> Locked <-');
        end;
        ImpoFlag7Text := 'Administrator password to access ';
        HelpArea3 := ImpoFlag7Text+'configuration menu (Alt-O)';
        HelpArea4 := ImpoFlag7Text+'phonebook changes (Alt-D)';
        HelpArea5 := ImpoFlag7Text+'point system (Alt-F7)';
        HelpArea6 := ImpoFlag7Text+'file manager (Alt-F)';
        HelpArea7 := ImpoFlag7Text+'screen blanker and any key is pressed';
        HelpArea8 := ImpoFlag7Text+'System Searcher';
        HelpArea9 := ImpoFlag7Text+'this menu';
        HelpArea10 := ImpoFlag7Text+'fax manager (Alt-F12)';
        HelpArea11 := 'Create extra secondary encrypted logfile';
        HelpArea12 := 'Lock TERMINAT.EXE and keyfile to a path';
        SetHelpTopic('USERSSET.HLP', '^hSecurity^n');                   { Select help for this screen. }
        HelpBufPtr := @ShowContextHelp;
        ConfFlag2 := 0;
        if UserFlag5<>4 then begin
          FileNum19 := 9;
        end else begin
          FileNum19 := 10;
        end;
        LastKey := PickItem(1, FileNum19Value, Val13, SetuFlag36, 1, 19, 1);
        if LastKey=13 then begin
          if Val13=9 then begin
            UserCfgAssignFilePassword;
          end else begin
            if Val13=10 then begin
              RunUserCfg6;
            end else begin
              if StarFlag16<>7 then begin
                ShowDialogsConfiguration;
              end else begin
                UserFlag2 := 0;
                UserFlag := 1;
                repeat
                  LastKey := GetTermEng3(22, Val13, 16, UserFlag7Buffer[Val13]);
                until (LastKey=27) or (DialogsAllocBufferPassword(UserFlag7Buffer2[Val13], 16)<>0);
                WriteAt(22, Val13, PadRight(GetTermUtil4(UserFlag7Buffer[Val13]), 16));
                UserFlag2 := 1;
                UserFlag := 0;
              end;
            end;
          end;
        end;
      until LastKey=27;
      CloseWindow;
      if (UserFlag8<>0) and (ConfirmChoice('WARNING, configuration now protected are you sure ?', 0, 1)=0) then begin
        UserFlag8 := 0;
      end;
      for FileNum19 := 1 to 8 do begin
        UserFlag7Buffer[FileNum19] := GetStrUtil13(UserFlag7Buffer[FileNum19], 542323);
      end;
      UIAddr := @RunTermEng8;
    end;
  end;
begin
  OpenWindow(CentreCol - 36, 1, CentreCol + 24, 22, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Users/IEMSI ');
  UserFlag51 := SetuFlag31;
  ProcessWindows(12, 1, 12, 20, 179);
  WriteAt(12, 0, chr(UserFlag3));
  WriteAt(12, 21, chr(UserFlag4));
  UserFlag51 := SetuFlag33;
  WriteAt(2, 13, 'IEMSI');
  WriteAt(2, 14, 'Info time');
  WriteAt(2, 15, 'Location');
  WriteAt(2, 16, 'Phone #');
  WriteAt(2, 17, 'Prg. Pwd');
  WriteAt(2, 18, 'Security');
  WriteAt(15, 20, chr(FileFlag17)+' Active user');
  for FileNum19 := 1 to 10 do begin
    WriteColourAt(2, FileNum19 + 1, SetuFlag33, 'User '+NumberField(FileNum19, 2));
    WriteColourAt(15, FileNum19 + 1, SetuFlag34, UserBuf5Buffer[FileNum19]);
  end;
  WriteAt(15, 13, OnOff(KeysFlag18));
  WriteAt(15, 14, LongStr(UserFlag24));
  WriteAt(15, 15, InfoBuf11View);
  WriteAt(15, 16, InfoFlag78View);
  WriteAt(15, 17, OnOff(UserFlag6));
  repeat
    for FileNum19 := 1 to 10 do begin
      ModeBufBuffer[FileNum19] := 'ENTER to change user-profile to modify, SPACE to select active user';
    end;
    HelpArea14 := 'Enable/Disable IEMSI connections';
    HelpArea15 := 'How long to show IEMSI server info at logon in 1/10 sec, 0=Disable (Alt-F4)';
    HelpArea16 := 'Location that will be sent in IEMSI/EMSI package';
    HelpArea17 := 'Phone number that will be sent in IEMSI/EMSI package';
    HelpArea18 := 'Ask password at startup, All Prg.Pwd in users can be used';
    HelpArea19 := 'Protect certain parts of Terminate with password';
    for FileNum19 := 1 to 10 do begin
      if KeysFlag17=FileNum19 then begin
        WriteColourAt(13, FileNum19 + 1, FileFlag16, chr(FileFlag17));
      end else begin
        WriteColourAt(13, FileNum19 + 1, SetuFlag33, ' ');
      end;
    end;
    ConfFlag2 := 0;
    ConfFlag11 := 0;
    ConfFlag3 := 1;
    ConfNum := 32;
    SetHelpTopic('USERSSET.HLP', '');                                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(2, 17, UserFlag46, SetuFlag36, 1, 11, 1);
    if (LastKey=32) and (UserFlag46<=10) then begin
      if Slot26[UserFlag46].v<>0 then begin
        KeysFlag17 := UserFlag46;
      end;
    end else begin
      if LastKey=13 then begin
        case UserFlag46 of
          1..10: begin
            ShowTermUtil4;
            OpenWindow(CentreCol - 24, 1, CentreCol + 33, 22, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' User profile ');
            UserFlag51 := SetuFlag31;
            if XferFlag8=0 then begin
              WriteAt(0, 0, chr(UserFlag3));
              WriteAt(0, 21, chr(UserFlag4));
            end;
            WriteAt(0, 7, 'Ã'+RepeatChar(196, 56)+'´');
            ProcessWindows(16, 1, 16, 6, 179);
            WriteAt(16, 0, chr(UserFlag3));
            WriteAt(16, 7, 'Á');
            WriteAt(0, 9, 'Ã'+RepeatChar(196, 56)+'´');
            ProcessWindows(16, 10, 16, 20, 179);
            WriteAt(16, 21, chr(UserFlag4));
            WriteAt(16, 9, 'Â');
            UserFlag51 := SetuFlag33;
            WriteAt(2, 1, 'Username');
            WriteAt(2, 2, 'Password');
            WriteAt(2, 3, 'Prg/host Pwd');
            WriteAt(2, 4, 'Address');
            WriteAt(2, 5, 'Comment');
            WriteAt(2, 6, 'Host settings');
            WriteAt(2, 8, 'IEMSI Profile (Interactive Elec. Mail Standard Id.)');
            WriteAt(2, 10, 'Handle');
            WriteAt(2, 11, 'Zmodem 8k');
            WriteAt(2, 12, 'Hot-keys');
            WriteAt(2, 13, 'Quiet');
            WriteAt(2, 14, 'Pausing');
            WriteAt(2, 15, 'Editor');
            WriteAt(2, 16, 'News');
            WriteAt(2, 17, 'New mail');
            WriteAt(2, 18, 'New files');
            WriteAt(2, 19, 'Screen Clr');
            WriteAt(2, 20, 'Auto chat');
            UserFlag51 := SetuFlag34;
            WriteAt(18, 1, UserBuf5Buffer[UserFlag46]);
            WriteAt(18, 2, GetTermUtil4(UserBuf7Buffer[UserFlag46]));
            WriteAt(18, 3, GetTermUtil4(UserBuf8Buffer[UserFlag46]));
            WriteAt(18, 4, FormatTermUtil3(Slot21[UserFlag46].v));
            WriteAt(18, 5, UserBuf9Buffer[UserFlag46]);
            WriteAt(18, 10, UserBuf6Buffer[UserFlag46]);
            WriteAt(18, 11, YesNo(Slot75[UserFlag46].v));
            WriteAt(18, 12, YesNo(Slot76[UserFlag46].v));
            WriteAt(18, 13, YesNo(Slot77[UserFlag46].v));
            WriteAt(18, 14, YesNo(Slot78[UserFlag46].v));
            WriteAt(18, 15, YesNo(Slot79[UserFlag46].v));
            WriteAt(18, 16, YesNo(Slot80[UserFlag46].v));
            WriteAt(18, 17, YesNo(Slot81[UserFlag46].v));
            WriteAt(18, 18, YesNo(Slot82[UserFlag46].v));
            WriteAt(18, 19, YesNo(Slot83[UserFlag46].v));
            WriteAt(18, 20, YesNo(Slot28[UserFlag46].v));
            repeat
              HelpArea3 := 'Name to use at autologon or IEMSI connections';
              HelpArea4 := 'Default password for user, if no password in phonebook, then this will be used';
              HelpArea5 := 'Password to ask when starting Terminate up or in hostmode for this user';
              HelpArea6 := 'Zone:Net/Node[.point],DAN BBS: 2:236/111.0,Used for nodesearch and pointsystem';
              HelpArea7 := 'Any kind of comment you would like to remember about this profile';
              HelpArea8 := 'Settings used in host mode, when this user logs on';
              HelpArea12 := 'Alias for IEMSI package';
              HelpArea13 := 'Use 8k zmodem if other system supports the ZAP in capabilities';
              HelpArea14 := 'Do you want to enable hotkeys, when you call a BBS';
              HelpArea15 := 'Yes=Disable online messages, No=Enable online messages';
              HelpArea16 := 'Enable/Disable More (Yes/No) prompts';
              HelpArea17 := 'Use fullscreen editor';
              HelpArea18 := 'See the news file at login';
              HelpArea19 := 'Look for new mail when logging in';
              HelpArea20 := 'Look for new files when logging in';
              HelpArea21 := 'Enable/Disable screen clearing codes to be send to you';
              HelpArea22 := 'Use the auto Fullscreen Chatter';
              ConfFlag2 := 0;
              ConfFlag9 := 0;
              SetuFlag6 := 0;
              ProtFlag4 := 0;
              SetHelpTopic('USERSSET.HLP', '^hEdit user profiles^n');   { Select help for this screen. }
              HelpBufPtr := @ShowContextHelp;
              SetuNum5 := PickItem(1, 20, UserFlag47, SetuFlag36, 1, 15, 1);
              if SetuNum5=13 then begin
                case UserFlag47 of
                  1: begin
                    with PFields2(@UserBuf5Buffer2[UserFlag46])^ do begin
                      LastKey := RunWinPick4(18, 1, SetuFlag34, SetuFlag35, 30, Slot43[UserFlag46].v, AllCharsView);
                      if Slot26[UserFlag46].v<>0 then begin
                        while pos(' ', Temp4)=1 do begin
                          delete(Temp4, 1, 1);
                        end;
                        Temp5 := TrimRight(Temp4);
                        if ConfirmChoice('Capitalize name ?', 0, 1)<>0 then begin
                          Temp5 := TrimLeft(GetStrUtil4(Temp4));
                          Temp5 := TrimRight(WordAt(Temp4, 1)+' '+WordAt(Temp4, 2)+' '+WordAt(
Temp4, 3)+' '+WordAt(Temp4, 4)+' '+WordAt(Temp4, 5)+' '+WordAt(Temp4, 6));
                        end;
                        WriteColourAt(18, 1, SetuFlag34, PadRight(Temp4, 30));
                      end;
                    end;
                  end;
                  2: begin
                    SetDialogsPassword(UserBuf7Buffer2[UserFlag46]);
                    UserFlag2 := 0;
                    repeat
                      LastKey := RunWinPick4(18, 2, SetuFlag34, SetuFlag35, 24, Slot72[UserFlag46].v, AllCharsView);
                    until (LastKey=27) or (DialogsAllocBufferPassword(UserBuf7Buffer2[UserFlag46], 24)<>0);
                    UserFlag2 := 1;
                    WriteAt(18, 2, GetTermUtil4(UserBuf7Buffer[UserFlag46]));
                  end;
                  3: begin
                    SetDialogsPassword(UserBuf8Buffer2[UserFlag46]);
                    UserFlag2 := 0;
                    repeat
                      LastKey := GetTermEng3(18, 3, 24, Slot74[UserFlag46].v);
                    until (LastKey=27) or (DialogsAllocBufferPassword(UserBuf8Buffer2[UserFlag46], 24)<>0);
                    UserFlag2 := 1;
                    WriteAt(18, 3, GetTermUtil4(UserBuf8Buffer[UserFlag46]));
                    if (Slot85[UserFlag46].v<>0) and (Slot73[UserFlag46].v=0) then begin
                      TimeTermUtil4('Disabling Supervisor flag, must have password defined', 30, 1);
                      Slot85[UserFlag46].v := 0;
                    end;
                  end;
                  4: begin
                    ImpoFlag7Text := FormatTermUtil3(Slot21[UserFlag46].v);
                    LastKey := RunWinPick4(18, 4, SetuFlag34, SetuFlag35, 20, ImpoFlag7Text, ConfigCharsView+[46..47, 58]);
                    if LastKey=13 then begin
                      TermUtilClearBuffer2(ImpoFlag7Text, ImpoBufBuffer[UserFlag46]);
                      WriteColourAt(18, 4, SetuFlag34, PadRight(FormatTermUtil3(Slot21[UserFlag46].v), 20));
                    end;
                  end;
                  5: begin
                    LastKey := GetTermEng3(18, 5, 30, Slot84[UserFlag46].v);
                  end;
                  6: begin
                    OpenWindow(CentreCol - 12, 6, CentreCol + 38, 11, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32,
  ' Host settings ');
                    UserFlag51 := SetuFlag31;
                    for FileNum19 := 1 to 4 do begin
                      WriteAt(17, FileNum19Value, '³');
                    end;
                    WriteAt(17, 0, 'Ñ');
                    WriteAt(17, 5, 'Ï');
                    UserFlag51 := SetuFlag33;
                    WriteAt(2, 1, 'Access');
                    WriteAt(2, 2, 'Callback');
                    WriteAt(2, 3, 'Dial prefix');
                    WriteAt(2, 4, 'Phone number');
                    UserFlag51 := SetuFlag34;
                    if Slot85[UserFlag46].v<>0 then begin
                      WriteAt(19, 1, 'Supervisor');
                    end else begin
                      WriteAt(19, 1, 'Normal');
                    end;
                    WriteAt(19, 2, GetTermUtil11(Slot86[UserFlag46].v));
                    WriteAt(19, 3, DialArea29Buffer[Slot87[UserFlag46].v]);
                    WriteAt(19, 4, UserBuf10Buffer[UserFlag46]);
                    repeat
                      HelpArea3 := 'Supervisors have all rights, Normal user has limited access';
                      HelpArea4 := 'Do you want to call back when this username is entered in the hostmode';
                      HelpArea5 := 'Which dial prefix do you want to use for callback';
                      HelpArea6 := 'Which phone number this user has';
                      SetHelpTopic('USERSSET.HLP', '^hHost settings^n');
                      HelpBufPtr := @ShowContextHelp;
                      SetuNum5 := PickItem(1, 4, UserFlag48, SetuFlag36, 1, 16, 1);
                      if SetuNum5=13 then begin
                        case UserFlag48 of
                          1: begin
                            if (Slot73[UserFlag46].v<>0) or (Slot85[UserFlag46].v<>0) then begin
                              Slot85[UserFlag46].v := byte(Slot85[UserFlag46].v=0);
                              if Slot85[UserFlag46].v<>0 then begin
                                WriteAt(19, 1, 'Supervisor');
                              end else begin
                                WriteAt(19, 1, 'Normal    ');
                              end;
                            end else begin
                              TimeTermUtil4('Supervisors MUST have a password defined', 30, 1);
                            end;
                          end;
                          2: begin
                            inc(Slot86[UserFlag46].v);
                            if Slot86[UserFlag46].v>2 then begin
                              Slot86[UserFlag46].v := 0;
                            end;
                            WriteColourAt(19, 2, SetuFlag34, GetTermUtil11(Slot86[UserFlag46].v));
                          end;
                          3: begin
                            ShowConfigDial(UserFlag27Buffer[UserFlag46]);
                            UserFlag51 := SetuFlag34;
                            WriteAt(19, 3, PadRight(DialArea29Buffer[Slot87[UserFlag46].v], 30));
                          end;
                          4: begin
                            LastKey := GetTermEng3(19, 4, 25, Slot88[UserFlag46].v);
                          end;
                        end;
                        SetuNum5 := 0;
                      end;
                    until SetuNum5=27;
                    CloseWindow;
                    LastKey := 0;
                    SetuNum5 := 0;
                  end;
                  10: begin
                    LastKey := RunWinPick4(18, 10, SetuFlag34, SetuFlag35, 30, Slot71[UserFlag46].v, AllCharsView);
                  end;
                  11: begin
                    ToggleYesNo(18, 11, UserFlag15Buffer[UserFlag46]);
                  end;
                  12: begin
                    ToggleYesNo(18, 12, UserFlag16Buffer[UserFlag46]);
                  end;
                  13: begin
                    ToggleYesNo(18, 13, UserFlag17Buffer[UserFlag46]);
                  end;
                  14: begin
                    ToggleYesNo(18, 14, InfoFlag78Buffer[UserFlag46]);
                  end;
                  15: begin
                    ToggleYesNo(18, 15, UserFlag18Buffer[UserFlag46]);
                  end;
                  16: begin
                    ToggleYesNo(18, 16, UserFlag19Buffer[UserFlag46]);
                  end;
                  17: begin
                    ToggleYesNo(18, 17, UserFlag20Buffer[UserFlag46]);
                  end;
                  18: begin
                    ToggleYesNo(18, 18, UserFlag21Buffer[UserFlag46]);
                  end;
                  19: begin
                    ToggleYesNo(18, 19, UserFlag22Buffer[UserFlag46]);
                  end;
                  20: begin
                    ToggleYesNo(18, 20, UserFlag23Buffer[UserFlag46]);
                  end;
                end;
                LastKey := 0;
              end;
            until SetuNum5=27;
            SetuNum5 := 0;
            LastKey := 0;
            CloseWindow;
            CloseTermUtil;
            WriteColourAt(15, UserFlag46 + 1, SetuFlag34, PadRight(UserBuf5Buffer[UserFlag46], 30));
            if Slot26[UserFlag46].v<>0 then begin
              KeysFlag17 := UserFlag46;
            end;
          end;
          12: begin
            if SetuFlag3<>0 then begin
              ShowDialogsConfiguration;
            end else begin
              UserFlag51 := SetuFlag34;
              ToggleOnOff(15, 13, KeysFlag18);
              KeysFlag24 := KeysFlag18;
            end;
          end;
          13: begin
            SetuNum5 := DrawWinPick3(15, 14, SetuFlag34, SetuFlag35, 3, 100, UserFlag24);
          end;
          14: begin
            SetuNum5 := RunWinPick4(15, 15, SetuFlag34, SetuFlag35, 40, InfoBuf11View, AllCharsView);
          end;
          15: begin
            SetuNum5 := RunWinPick4(15, 16, SetuFlag34, SetuFlag35, 40, InfoFlag78View, AllCharsView);
          end;
          16: begin
            UserFlag51 := SetuFlag34;
            ToggleOnOff(15, 17, UserFlag6);
          end;
          17: begin
            RunUserCfg3;
          end;
        end;
        LastKey := 0;
      end;
    end;
  until LastKey=27;
  CloseWindow;
end;
{ Run user cfg. }
procedure RunUserCfg5;
  { Boss setup settings and help. }
  procedure ShowUserCfgSetup(Val11: byte);
  var
    Val12: byte;
    Val13: byte absolute Val12;
  begin
    OpenWindow(CentreCol - 28, 9, CentreCol + 22, 17, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Boss setup ');
    UserFlag51 := SetuFlag31;
    ProcessWindows(16, 1, 16, 7, 179);
    WriteAt(16, 0, chr(UserFlag3));
    WriteAt(16, 8, chr(UserFlag4));
    UserFlag51 := SetuFlag33;
    WriteAt(2, 1, 'Boss Comment');
    WriteAt(2, 2, 'Boss phone');
    WriteAt(2, 3, 'Boss device');
    WriteAt(2, 4, 'Boss prefix');
    WriteAt(2, 5, 'Boss password');
    WriteAt(2, 6, 'Boss synch');
    WriteAt(2, 7, 'Boss autodial');
    UserFlag51 := SetuFlag34;
    WriteAt(18, 1, UserBuf12Buffer2[Val11]);
    WriteAt(18, 2, UserBuf13Buffer[Val11]);
    WriteAt(18, 3, PadDialogsDevice(Slot92[Val11].v));
    WriteAt(18, 4, DialArea29Buffer[Slot93[Val11].v]);
    WriteAt(18, 5, GetTermUtil4(UserBuf14Buffer[Val11]));
    WriteAt(18, 6, YesNo(Slot95[Val11].v));
    WriteAt(18, 7, YesNo(Slot96[Val11].v));
    Val13 := 1;
    repeat
      SetHelpTopic('POINTSYS.HLP', '^hBoss setup^n');                   { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      HelpArea3 := 'Small comment to describe the system';
      HelpArea4 := 'The data number for this Boss';
      HelpArea5 := 'Which device to use when dialing this Boss';
      HelpArea6 := 'What dial prefix to use when calling this Boss';
      HelpArea7 := 'The mail session password used when calling this Boss';
      HelpArea8 := 'Force your DOS system time to synchronise with Boss''s clock';
      HelpArea9 := 'Include this Boss in the autodial function';
      LastKey := PickItem(1, 7, Val13, SetuFlag36, 1, 15, 1);
      if LastKey=13 then begin
        case Val13 of
          1: begin
            SetuNum5 := GetTermEng3(18, 1, 16, Slot90[Val11].v);
          end;
          2: begin
            SetuNum5 := GetTermEng3(18, 2, 25, Slot91[Val11].v);
          end;
          3: begin
            ShowDialogsDevice(50, UserFlag30Buffer[Val11]);
            WriteAt(18, 3, PadDialogsDevice(Slot92[Val11].v));
          end;
          4: begin
            ShowConfigDial(UserFlag31Buffer[Val11]);
            WriteAt(18, 4, PadRight(DialArea29Buffer[Slot93[Val11].v], 30));
          end;
          5: begin
            UserFlag2 := 0;
            repeat
              SetuNum5 := GetTermEng3(18, 5, 8, Slot94[Val11].v);
            until (SetuNum5=27) or (DialogsAllocBufferPassword(UserBuf14Buffer2[Val11], 8)<>0);
            UserFlag2 := 1;
            WriteAt(18, 5, GetTermUtil4(UserBuf14Buffer[Val11]));
          end;
          6: begin
            ToggleYesNo(18, 6, UserFlag32Buffer[Val11]);
          end;
          7: begin
            ToggleYesNo(18, 7, UserFlag33Buffer[Val11]);
          end;
        end;
        LastKey := 0;
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
  end;
  { Boss setup settings and help. }
  procedure ShowUserCfgSetup2;
  begin
    ShowTermUtil4;
    OpenWindow(CentreCol - 30, 6, CentreCol + 20, 15, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Choose Boss ');
    UserFlag51 := SetuFlag31;
    ProcessWindows(9, 1, 9, 8, 179);
    WriteAt(9, 0, chr(UserFlag3));
    WriteAt(9, 9, chr(UserFlag4));
    for FileNum19 := 1 to 8 do begin
      WriteColourAt(2, FileNum19Value, SetuFlag33, 'Boss '+LongStr(FileNum19));
      WriteColourAt(11, FileNum19Value, SetuFlag34, UserBuf12Buffer2[FileNum19]);
    end;
    ProtFlag40 := 1;
    repeat
      SetHelpTopic('POINTSYS.HLP', '^hBoss setup^n');
      HelpBufPtr := @ShowContextHelp;
      HelpArea3 := 'Primary Boss';
      for FileNum19 := 2 to 8 do begin
        ModeBufBuffer[FileNum19] := 'Alternate Boss setup';
      end;
      LastKey := PickItem(1, 8, ProtFlag40, SetuFlag36, 1, 8, 1);
      if LastKey=13 then begin
        ShowUserCfgSetup(ProtFlag40);
        WriteColourAt(11, ProtFlag40, SetuFlag34, PadRight(UserBuf12Buffer2[ProtFlag40], 16));
        LastKey := 0;
      end;
    until LastKey=27;
    CloseWindow;
    CloseTermUtil;
  end;
  { Get user cfg. }
  function GetUserCfg(Val11: byte): TStr20;
  begin
    case Val11 of
      0: begin
        GetUserCfg := 'Auto           ';
      end;
      1: begin
        GetUserCfg := 'Only EMSI      ';
      end;
      2: begin
        GetUserCfg := 'Only Yoohoo/2U2';
      end;
    end;
  end;
  { Phone convert settings and help. }
  procedure UserCfgFindFileMail;
  begin
    HelpArea3 := 'Which primary nodenumber and username to use in mail transfer';
    HelpArea4 := 'Configure any 1 of 8 Boss systems to call';
    HelpArea5 := 'Look for FILES.BBS when sending files and append description file';
    HelpArea6 := 'How many times to try calling. 0 will keep on dialing until connection';
    HelpArea7 := 'What dial prefix to use when calling another system';
    HelpArea8 := 'ZedZap is zmodem with 8192 blocks; only for good connections';
    HelpArea9 := 'Ask which device to use before dialing from outbound, nodelist or manually';
    HelpArea10 := 'If Yes, then Terminate will simulate Portal of Power identification';
    HelpArea11 := 'If this is YES then the Zone must match, if NO zone is ignored when comparing';
    HelpArea12 := 'Force YooHoo/2U2 or EMSI. Auto will try both';
    HelpArea13 := 'Where files received will be stored';
    HelpArea14 := 'Directory where all outgoing mail packages files is saved';
    HelpArea15 := 'Raw nodelist. If wildcards used, then latest (date) will be used. (*=nnn,eg:123)';
    HelpArea16 := 'Alternate nodelist - use this if you have a secondary nodelist, wildcards ok';
    HelpArea17 := 'Alternate nodelist';
    HelpArea18 := 'Scan this list and use password when calling a system other than your Boss';
    HelpArea19 := 'In nodelist we have to strip country prefix, some will need a 0 before number';
    HelpArea20 := 'Send strings to modem, depending on which flags in nodelist';
    HelpArea21 := 'Command to start up a mail editor inside the point system';
    HelpArea22 := 'Command to import new mail to point system';
    HelpArea23 := 'Command to export mail from point system';
    HelpArea24 := 'When you get incoming mail/files this program will be started, Swap out = !M';
  end;
begin
  OpenWindow(CentreCol - 39, 1, CentreCol + 40, 24, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, ' Point system ');
  UserFlag51 := SetuFlag31;
  for FileNum19 := 1 to 22 do begin
    WriteAt(16, FileNum19Value, '³');
  end;
  WriteAt(16, 0, chr(UserFlag3));
  WriteAt(16, 23, chr(UserFlag4));
  UserFlag51 := SetuFlag33;
  WriteAt(2, 1, 'Main address');
  WriteAt(2, 2, 'Boss setup');
  WriteAt(2, 3, 'Descriptions');
  WriteAt(2, 4, 'Redial tries');
  WriteAt(2, 5, 'Dial prefix');
  WriteAt(2, 6, 'Allow ZedZap');
  WriteAt(2, 7, 'Ask device');
  WriteAt(2, 8, 'Pop simulate');
  WriteAt(2, 9, 'Zone match');
  WriteAt(2, 10, 'Handshake');
  WriteAt(2, 11, 'Inbound');
  WriteAt(2, 12, 'Outbound');
  WriteAt(2, 13, 'Nodelist 1');
  WriteAt(2, 14, 'Nodelist 2');
  WriteAt(2, 15, 'Nodelist 3');
  WriteAt(2, 16, 'Password file');
  WriteAt(2, 17, 'Phone convert');
  WriteAt(2, 18, 'Modem strings');
  WriteAt(2, 19, 'Mail editor');
  WriteAt(2, 20, 'Import');
  WriteAt(2, 21, 'Export');
  WriteAt(2, 22, 'After mail');
  UserFlag51 := SetuFlag34;
  WriteAt(18, 1, FormatTermUtil3(Slot21[FidoFlag13].v));
  WriteAt(18, 3, YesNo(UserFlag37));
  WriteAt(18, 4, LongStr(FidoFlag14));
  WriteAt(18, 5, DialArea29Buffer[UserFlag34]);
  WriteAt(18, 6, YesNo(EmsiFlag4));
  WriteAt(18, 7, YesNo(UserFlag36));
  WriteAt(18, 8, YesNo(EmsiFlag3));
  WriteAt(18, 9, YesNo(UserFlag35));
  WriteAt(18, 10, GetUserCfg(UserFlag38));
  WriteAt(18, 11, UserArea15);
  WriteAt(18, 12, NodeArea);
  for FileNum19 := 1 to 3 do begin
    WriteAt(18, FileNum19 + 12, NodeAreaBuffer[FileNum19]);
  end;
  WriteAt(18, 16, UserArea16);
  WriteAt(18, 19, UserArea17);
  WriteAt(18, 20, UserArea18);
  WriteAt(18, 21, UserArea19);
  WriteAt(18, 22, FidoFlag15Text);
  repeat
    SetHelpTopic('POINTSYS.HLP', '');                                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    UserCfgFindFileMail;
    LastKey := PickItem(1, 22, UserFlag49, SetuFlag36, 1, 15, 1);
    if LastKey=13 then begin
      case UserFlag49 of
        1: begin
          ShowConfigUser(FidoFlag13);
          WriteAt(18, 1, PadRight(FormatTermUtil3(Slot21[FidoFlag13].v), 20));
        end;
        2: begin
          ShowUserCfgSetup2;
        end;
        3: begin
          ToggleYesNo(18, 3, UserFlag37);
        end;
        4: begin
          SetuNum5 := DrawWinPick3(18, 4, SetuFlag34, SetuFlag35, 3, 255, FidoFlag14);
        end;
        5: begin
          ShowConfigDial(UserFlag34);
          WriteAt(18, 5, PadRight(DialArea29Buffer[UserFlag34], 30));
        end;
        6: begin
          ToggleYesNo(18, 6, EmsiFlag4);
        end;
        7: begin
          ToggleYesNo(18, 7, UserFlag36);
        end;
        8: begin
          if StarFlag16=7 then begin
            ToggleYesNo(18, 8, EmsiFlag3);
          end else begin
            ShowDialogsConfiguration;
          end;
        end;
        9: begin
          ToggleYesNo(18, 9, UserFlag35);
        end;
        10: begin
          inc(UserFlag38);
          if UserFlag38>2 then begin
            UserFlag38 := 0;
          end;
          WriteAt(18, 10, GetUserCfg(UserFlag38));
        end;
        11: begin
          repeat
            UserFlag := 1;
            SetuNum5 := RunWinPick4(18, 11, SetuFlag34, SetuFlag35, 45, UserArea15, AllCharsView-ModemCharsView);
            UserFlag := 0;
            UserArea15 := AddBackslash(TrimChars(UserArea15, [32]));
            WriteAt(18, 11, PadRight(UserArea15, 47));
          until TermUIFindFileDirectory(UserArea15)<>0;
        end;
        12: begin
          repeat
            UserFlag := 1;
            SetuNum5 := RunWinPick4(18, 12, SetuFlag34, SetuFlag35, 45, NodeArea, AllCharsView-ModemCharsView);
            UserFlag := 0;
            NodeArea := AddBackslash(TrimChars(NodeArea, [32]));
            WriteAt(18, 12, PadRight(NodeArea, 47));
          until TermUIFindFileDirectory(NodeArea)<>0;
        end;
        13..15: begin
          UserFlag := 1;
          SetuNum5 := GetTermEng3(18, UserFlag49, 45, NodeAreaBuffer[UserFlag49 - 12]);
          UserFlag := 0;
          if Slot97[UserFlag49].v<>0 then begin
            findfirst(NodeAreaBuffer[UserFlag49], 32, SearchRec(ConfBuf9View));
            if DosStatus<>0 then begin
              ShowErrorMessage(FormatDialogsError(DosStatus), 1);
            end;
          end;
        end;
        16: begin
          UserFlag := 1;
          SetuNum5 := GetTermEng3(18, 16, 12, UserArea16);
          UserFlag := 0;
        end;
        17: begin
          OpenWindow(2, 12, 37, 19, SetuFlag31, SetuFlag33, 1, 2, SetuFlag32, ' Phone convert ');
          SetuNum5 := 0;
          WriteColourAt(4, 1, SetuFlag33, 'Strip         Add before');
          for FileNum19 := 1 to 5 do begin
            UserFlag51 := SetuFlag33;
            WriteAt(2, FileNum19 + 1, LongStr(FileNum19));
            UserFlag51 := SetuFlag34;
            WriteAt(4, FileNum19 + 1, UserBuf15Buffer[FileNum19]);
            WriteAt(18, FileNum19 + 1, UserArea16Buffer[FileNum19]);
          end;
          ProtFlag40 := 1;
          repeat
            SetHelpTopic('POINTSYS.HLP', '^hPhone convert^n');          { Select help for this screen. }
            HelpBufPtr := @ShowContextHelp;
            for FileNum19 := 1 to 5 do begin
              ModeBufBuffer[FileNum19] := 'Strip first this if first in number, then add a string';
            end;
            LastKey := PickItem(2, 5, ProtFlag40, SetuFlag36, 2, 2, 1);
            if LastKey=13 then begin
              SetuNum5 := GetTermEng3(4, ProtFlag40 + 1, 12, Slot98[ProtFlag40].v);
              if SetuNum5=13 then begin
                SetuNum5 := GetTermEng3(18, ProtFlag40 + 1, 12, Slot99[ProtFlag40].v);
              end;
              LastKey := 0;
            end;
          until LastKey=27;
          CloseWindow;
          LastKey := 0;
          UserCfgFindFileMail;
        end;
        18: begin
          OpenWindow(2, 13, 31, 20, SetuFlag31, SetuFlag33, 1, 2, SetuFlag32, ' Nodelist flags/strings ');
          SetuNum5 := 0;
          WriteColourAt(2, 1, SetuFlag33, 'Flag  String to send');
          UserFlag51 := SetuFlag34;
          for FileNum19 := 1 to 5 do begin
            WriteAt(2, FileNum19 + 1, UserBuf16Buffer[FileNum19]);
            WriteAt(8, FileNum19 + 1, UserBuf17Buffer[FileNum19]);
          end;
          ProtFlag40 := 1;
          repeat
            for FileNum19 := 1 to 5 do begin
              ModeBufBuffer[FileNum19] := 'If your modem does not require this, please erase all entries';
            end;
            SetHelpTopic('POINTSYS.HLP', '^hModem strings^n');          { Select help for this screen. }
            HelpBufPtr := @ShowContextHelp;
            LastKey := PickItem(2, 5, ProtFlag40, SetuFlag36, 2, 5, 1);
            if LastKey=13 then begin
              SetuNum5 := GetTermEng3(2, ProtFlag40 + 1, 4, Slot48[ProtFlag40].v);
              if SetuNum5=13 then begin
                SetuNum5 := GetTermEng3(8, ProtFlag40 + 1, 20, Slot49[ProtFlag40].v);
              end;
              LastKey := 0;
            end;
          until LastKey=27;
          CloseWindow;
          LastKey := 0;
          UserCfgFindFileMail;
        end;
        19: begin
          SetuNum5 := GetTermEng3(18, 19, 46, UserArea17);
        end;
        20: begin
          SetuNum5 := GetTermEng3(18, 20, 46, UserArea18);
        end;
        21: begin
          SetuNum5 := GetTermEng3(18, 21, 46, UserArea19);
        end;
        22: begin
          SetuNum5 := GetTermEng3(18, 22, 46, FidoFlag15View);
        end;
      end;
      LastKey := 0;
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
end;
{ Window for Cost management. }
procedure ShowUserCfgFile;
begin
  OpenWindow(CentreCol - 22, 4, CentreCol + 21, 22, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Cost management ');
  UserFlag51 := SetuFlag31;
  for FileNum19 := 1 to 17 do begin
    WriteAt(22, FileNum19Value, '³');
  end;
  WriteAt(22, 0, chr(UserFlag3));
  WriteAt(22, 18, chr(UserFlag4));
  UserFlag51 := SetuFlag33;
  WriteAt(2, 1, 'Calculate costs');
  WriteAt(2, 2, 'Cost file 1');
  WriteAt(2, 3, 'Cost file 2');
  WriteAt(2, 4, 'Cost file 3');
  WriteAt(2, 5, 'Show at connect');
  WriteAt(2, 6, 'Show costs after');
  WriteAt(2, 7, 'Start at once');
  WriteAt(2, 8, 'Currency string');
  WriteAt(2, 9, 'Decimalpoint');
  WriteAt(2, 10, 'Pay by period');
  WriteAt(2, 11, 'Max costs');
  WriteAt(2, 12, 'Max costs per day');
  WriteAt(2, 13, 'Cost editor');
  WriteAt(2, 14, 'External editor');
  WriteAt(2, 15, '2. currency string');
  WriteAt(2, 16, '2. currency calc.');
  WriteAt(2, 17, '2. calculator');
  UserFlag51 := SetuFlag34;
  WriteAt(24, 1, OnOff(InfoFlag83));
  WriteAt(24, 2, UserArea11);
  WriteAt(24, 3, UserArea12);
  WriteAt(24, 4, UserArea13);
  WriteAt(24, 5, OnOff(FidoFlag11));
  WriteAt(24, 6, OnOff(FidoFlag12));
  WriteAt(24, 7, OnOff(UserFlag29));
  WriteAt(24, 8, CallArea);
  WriteAt(24, 9, LongStr(UserFlag28));
  WriteAt(24, 10, LongStr(CostNum));
  WriteAt(24, 11, StrUtilDeleteText4(UserTotal2));
  WriteAt(24, 12, StrUtilDeleteText4(UserTotal3));
  WriteAt(24, 15, UserArea14);
  WriteAt(24, 16, LongStr(UserTotal4));
  repeat
    FormatHelpListFiles(29);
    SetHelpTopic('COSTMANA.HLP', '');                                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, 17, UserFlag50, SetuFlag36, 1, 21, 1);
    if LastKey=13 then begin
      case UserFlag50 of
        1: begin
          ToggleOnOff(24, 1, InfoFlag83);
        end;
        2: begin
          SetuNum5 := GetTermEng3(24, 2, 12, UserArea11);
        end;
        3: begin
          SetuNum5 := GetTermEng3(24, 3, 12, UserArea12);
        end;
        4: begin
          SetuNum5 := GetTermEng3(24, 4, 12, UserArea13);
        end;
        5: begin
          ToggleOnOff(24, 5, FidoFlag11);
        end;
        6: begin
          ToggleOnOff(24, 6, FidoFlag12);
        end;
        7: begin
          ToggleOnOff(24, 7, UserFlag29);
        end;
        8: begin
          SetuNum5 := GetTermEng3(24, 8, 5, CallArea);
        end;
        9: begin
          SetuNum5 := DrawWinPick3(24, 9, SetuFlag34, SetuFlag35, 1, 3, UserFlag28);
          WinPFlag16 := UserFlag28;
        end;
        10: begin
          SetuNum5 := DrawWinPick4(24, 10, SetuFlag34, SetuFlag35, 5, 65535, CostNumValue);
        end;
        11: begin
          SetuNum5 := DrawWinPick7(24, 11, SetuFlag34, SetuFlag35, 8, 99999999, UserTotal2Value);
        end;
        12: begin
          SetuNum5 := DrawWinPick7(24, 12, SetuFlag34, SetuFlag35, 8, 99999999, UserTotal3Value);
        end;
        13: begin
          FileNum19 := ShowDialogs2('Select costfile', UserArea11, UserArea12, UserArea13, 0, 1);
          if FileNum19>0 then begin
            if Slot89[FileNum19].v<>0 then begin
              RunCostEdit2(FileNum19Value);
            end else begin
              ShowErrorMessage('No costfile defined', 1);
            end;
          end;
        end;
        14: begin
          FileNum19 := ShowDialogs2('Select costfile', UserArea11, UserArea12, UserArea13, 0, 1);
          if FileNum19>0 then begin
            if TermUtilFindFile(UserBuf11Buffer[FileNum19])<>0 then begin
              if ReportDialogsEditor(UtilFlag6View+UserBuf11Buffer[FileNum19])<>0 then begin
              end;
            end else begin
              if ReportDialogsEditor(ProgFlagView+UserBuf11Buffer[FileNum19])<>0 then begin
              end;
            end;
          end;
        end;
        15: begin
          SetuNum5 := GetTermEng3(24, 15, 5, UserArea14);
        end;
        16: begin
          SetuNum5 := DrawWinPick6(24, 16, SetuFlag34, SetuFlag35, 6, 999999, UserTotal4Value);
        end;
        17: begin
          ImpoFlag7Text := '0';
          LastKey := ShowTermUtil2(ImpoFlag7Text, 'How much would you pay for 1000 '+UserArea14, 60, ConfigCharsView);
          if LastKey<>65535 then begin
            CallTotal3 := LeadingNumber(ImpoFlag7Text);
            if CallTotal3<>0 then begin
              UserTotal4 := 1000000 div CallTotal3;
              WriteAt(24, 16, LongStr(UserTotal4)+'     ');
            end;
          end;
        end;
      end;
      LastKey := 0;
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
end;
end.
