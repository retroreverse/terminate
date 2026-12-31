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
implementation
uses Dos, Overlay, TermCnst, TermVars, Config, TermHelp, Dialogs, TermUI, EntryEd, Startup, TermUtil, HelpList, TermEng,
  FileUtil, WinPick, Windows, StrUtil, Calendar;
type
  TFields=record case byte of 0: (Val: byte); 1: (Buf194: array[0..0] of byte; Temp: string); 2: (Buf195: array[0..11]
of byte; Temp2: string); 3: (Buf196: array[0..20] of byte; Val2: byte); 4: (Buf197: array[0..21] of byte; Val3: byte); 5:
  (
  Buf198: array[0..22] of byte; Val4: byte); 6: (Buf199: array[0..23] of byte; Val5: byte); 7: (Buf200: array[0..24] of
  byte;
Val6: byte); 8: (Buf201: array[0..25] of byte; Val7: byte); 9: (Buf202: array[0..26] of byte; Val8: byte); 10: (
  Buf203: array[0..27] of byte; Val9: byte); 11: (Buf204: array[0..0] of byte; Temp3: TStr10); 12: (Buf205: array[0..11]
  of byte;
 Val10: byte) end; PFields=^TFields;
  TFields2=record case byte of 0: (Temp4: string); 1: (Temp5: TStr30) end; PFields2=^TFields2;
var
  ConfBufView: ZSet absolute ConfBuf;
  ConfBuf2View: ZSet absolute ConfBuf2;
  ConfBuf3View: ZSet absolute ConfBuf3;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  MonthAbbrevBuffer: array[0..1] of TStr3 absolute MonthAbbrev;
  Slot65: longint absolute RandSeed;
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
  DialFlag12View: TStr1 absolute DialFlag12;
  DialArea29Buffer: array[0..1] of TStr30 absolute DialArea29;
  ConfFlag35Buffer: array[0..1] of TByteArray29 absolute ConfFlag35;
  Slot21: array[0..1] of record v: byte; f: array[1..28] of byte end absolute ProtFlag33;
  UserArea10Text: string absolute UserArea10;
  UserBuf2Text: string absolute UserBuf2;
  UserBuf2View: TStr30 absolute UserBuf2;
  UserBuf3Buffer: array[0..1] of TStr53 absolute UserBuf3;
  Slot70: array[0..1] of record v: TStr8; f: array[1..45] of byte end absolute UserBuf3;
  InfoBuf10View: TStr50 absolute InfoBuf10;
  Slot71: array[0..1] of record v: TStr44; f: array[1..9] of byte end absolute UserBuf4;
  UserBuf4Buffer: array[0..1] of TStr53 absolute UserBuf4;
  EmsiBufBuffer: array[0..1] of TStr40 absolute EmsiBuf;
  EmsiBuf2Buffer: array[0..1] of TStr40 absolute EmsiBuf2;
  CallBuf2Buffer: array[0..1] of TStr40 absolute CallBuf2;
  EmsiBuf3Buffer: array[0..1] of TStr40 absolute EmsiBuf3;
  Slot27: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf5;
  UserBuf5Buffer: array[0..1] of TStr189 absolute UserBuf5;
  Slot42: array[0..1] of record v: TStr30; f: array[1..159] of byte end absolute UserBuf5;
  UserBuf5Buffer2: array[0..1] of TByteArray190 absolute UserBuf5;
  UserBuf6Buffer: array[0..1] of TStr189 absolute UserBuf6;
  Slot72: array[0..1] of record v: TStr30; f: array[1..159] of byte end absolute UserBuf6;
  UserBuf7Buffer: array[0..1] of TStr189 absolute UserBuf7;
  Slot73: array[0..1] of record v: TStr24; f: array[1..165] of byte end absolute UserBuf7;
  UserBuf7Buffer2: array[0..1] of TByteArray190 absolute UserBuf7;
  InfoBuf11View: TStr40 absolute InfoBuf11;
  Slot74: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf8;
  UserBuf8Buffer: array[0..1] of TStr189 absolute UserBuf8;
  Slot75: array[0..1] of record v: TStr24; f: array[1..165] of byte end absolute UserBuf8;
  UserBuf8Buffer2: array[0..1] of TByteArray190 absolute UserBuf8;
  Slot76: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag16;
  UserFlag16Buffer: array[0..1] of TByteArray190 absolute UserFlag16;
  Slot77: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag17;
  UserFlag17Buffer: array[0..1] of TByteArray190 absolute UserFlag17;
  Slot78: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag18;
  UserFlag18Buffer: array[0..1] of TByteArray190 absolute UserFlag18;
  Slot79: array[0..1] of record v: byte; f: array[1..189] of byte end absolute InfoFlag70;
  InfoFlag70Buffer: array[0..1] of TByteArray190 absolute InfoFlag70;
  InfoFlag70View: TStr40 absolute InfoFlag70;
  Slot80: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag19;
  UserFlag19Buffer: array[0..1] of TByteArray190 absolute UserFlag19;
  Slot81: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag20;
  UserFlag20Buffer: array[0..1] of TByteArray190 absolute UserFlag20;
  Slot82: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag21;
  UserFlag21Buffer: array[0..1] of TByteArray190 absolute UserFlag21;
  Slot83: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag22;
  UserFlag22Buffer: array[0..1] of TByteArray190 absolute UserFlag22;
  Slot84: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag23;
  UserFlag23Buffer: array[0..1] of TByteArray190 absolute UserFlag23;
  Slot29: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag24;
  UserFlag24Buffer: array[0..1] of TByteArray190 absolute UserFlag24;
  UserBuf9Buffer: array[0..1] of TStr189 absolute UserBuf9;
  Slot85: array[0..1] of record v: TStr30; f: array[1..159] of byte end absolute UserBuf9;
  ImpoBufBuffer: array[0..1] of TByteArray190 absolute ImpoBuf;
  Slot22: array[0..1] of record v: TByteArray8; f: array[1..182] of byte end absolute ImpoBuf;
  Slot86: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag26;
  Slot87: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag27;
  Slot88: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag28;
  UserFlag28Buffer: array[0..1] of TByteArray190 absolute UserFlag28;
  UserBuf10Buffer: array[0..1] of TStr189 absolute UserBuf10;
  Slot89: array[0..1] of record v: TStr25; f: array[1..164] of byte end absolute UserBuf10;
  Slot90: array[0..1] of record v: TStr16; f: array[1..39] of byte end absolute UserBuf11;
  UserBuf11Buffer2: array[0..1] of TStr55 absolute UserBuf11;
  Slot91: array[0..1] of record v: TStr25; f: array[1..30] of byte end absolute UserBuf12;
  UserBuf12Buffer: array[0..1] of TStr55 absolute UserBuf12;
  Slot92: array[0..1] of record v: byte; f: array[1..55] of byte end absolute UserFlag29;
  UserFlag29Buffer: array[0..1] of TByteArray56 absolute UserFlag29;
  Slot93: array[0..1] of record v: byte; f: array[1..55] of byte end absolute UserFlag30;
  UserFlag30Buffer: array[0..1] of TByteArray56 absolute UserFlag30;
  UserBuf13Buffer: array[0..1] of TStr55 absolute UserBuf13;
  Slot94: array[0..1] of record v: TStr8; f: array[1..47] of byte end absolute UserBuf13;
  UserBuf13Buffer2: array[0..1] of TByteArray56 absolute UserBuf13;
  Slot95: array[0..1] of record v: byte; f: array[1..55] of byte end absolute UserFlag31;
  UserFlag31Buffer: array[0..1] of TByteArray56 absolute UserFlag31;
  Slot96: array[0..1] of record v: byte; f: array[1..55] of byte end absolute UserFlag32;
  UserFlag32Buffer: array[0..1] of TByteArray56 absolute UserFlag32;
  Slot97: array[0..1] of record v: byte; f: array[1..45] of byte end absolute NodeArea2;
  NodeArea2Buffer: array[0..1] of TStr45 absolute NodeArea2;
  Slot98: array[0..1] of record v: TStr12; f: array[1..13] of byte end absolute UserBuf14;
  UserBuf14Buffer: array[0..1] of TStr25 absolute UserBuf14;
  Slot99: array[0..1] of record v: TStr12; f: array[1..13] of byte end absolute UserArea12;
  UserArea12Buffer: array[0..1] of TStr25 absolute UserArea12;
  UserBuf15Buffer: array[0..1] of TStr25 absolute UserBuf15;
  Slot47: array[0..1] of record v: TStr4; f: array[1..21] of byte end absolute UserBuf15;
  Slot48: array[0..1] of record v: TStr20; f: array[1..5] of byte end absolute UserBuf16;
  UserBuf16Buffer: array[0..1] of TStr25 absolute UserBuf16;
  FidoFlag17Text: string absolute FidoFlag17;
  FidoFlag17View: TStr46 absolute FidoFlag17;
  PhonStreamView: file absolute PhonStream;
  CallNumValue: byte absolute CallNum;
  ImpoFlag8Text: string absolute ImpoFlag8;
  UIFlag41Text: string absolute UIFlag41;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Run user cfg. }
procedure RunUserCfg;
  { Setup terminal settings and help. }
  procedure UserCfgFindFileTerminal(Val11: byte);
  begin
    OpenWindow(CentreCol - 25, 8, CentreCol + 25, 20, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Terminal setup '+LongStr(
  Val11)+' ');
    UserFlag50 := ConfFlag30;
    ProcessWindows(18, 1, 18, 11, DialFlag4);
    WriteAt(18, 0, chr(UserFlag3));
    WriteAt(18, 12, chr(UserFlag4));
    UserFlag50 := UserFlag9;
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
    UserFlag50 := SetuFlag10;
    with PFields(@ConfFlag35Buffer[Val11])^ do begin
      WriteAt(20, 1, copy(DialogsGet2(Val), 1, 12));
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
        LastKey := PickItem(1, 11, UserFlag41, ConfFlag31, 1, 17, 1);
        if (LastKey=13) or ((UserFlag41=3) and (LastKey=339)) then begin
          case UserFlag41 of
            1: begin
              ShowConfig5(Val);
              WriteColourAt(20, 1, SetuFlag10, copy(DialogsGet2(Val), 1, 12));
            end;
            2: begin
              SetuNum4 := GetTermEng3(20, 2, 10, Temp3);
            end;
            3: begin
              if LastKey=339 then begin
                Val10 := 0;
              end else begin
                RunConfig3('Keyboards', PhonArea2, 'KBD', 0, Val10);
              end;
              WriteColourAt(20, 3, SetuFlag10, PadRight(Temp2, 8));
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
  OpenWindow(CentreCol - 7, 12, CentreCol + 17, 16, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Emulation setup ');
  UserFlag50 := UserFlag9;
  WriteAt(2, 1, 'Default terminal');
  WriteAt(2, 2, 'Setup terminal');
  WriteAt(2, 3, 'Edit keyboard');
  SetHelpTopic('EMULATIO.HLP', '');                                     { Select help for this screen. }
  repeat
    FormatHelpListFiles(23);
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, 3, UserFlag39, ConfFlag31, 1, 0, 1);
    if LastKey=13 then begin
      case UserFlag39 of
        1: begin
          ShowConfigTerminal(UserFlag10, 0, 0);
        end;
        2: begin
          ShowConfigTerminal(UserFlag40, 0, 1);
          if LastKey<>65535 then begin
            UserCfgFindFileTerminal(UserFlag40);
            if StarFlag26=UserFlag10 then begin
              ReportTermUtil(StarFlag26);
              KeysFlag24 := Slot21[StarFlag26].v;
              SetuFlag87 := 1;
            end;
          end;
        end;
        3: begin
          ImpoFlag8 := 0;
          RunConfig3('Keyboards', PhonArea2, 'KBD', 0, ImpoFlag8Text);
          if ImpoFlag8<>0 then begin
            findfirst(PhonArea2+ImpoFlag8Text+'.KBD', 32, SearchRec(ConfBuf9View));
            if DosStatus<>0 then begin
              if ConfirmChoice('Copy from another .KBD file ?', 0, 1)<>0 then begin
                RunConfig3('Keyboards', PhonArea2, 'KBD', 0, UIFlag41Text);
                TermUtilAssignFile4(UIFlag41Text);
              end else begin
                fillchar(InfoFlag13View, 2000, 0);
              end;
              EntryEdUpdate(ImpoFlag8Text, 1, 0);
            end else begin
              EntryEdUpdate(ImpoFlag8Text, 0, 1);
            end;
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
  OpenWindow(CentreCol - 38, 3, CentreCol + 39, 22, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Host settings ');
  UserFlag50 := ConfFlag30;
  ProcessWindows(16, 1, 16, 18, DialFlag4);
  WriteAt(16, 0, chr(UserFlag3));
  WriteAt(16, 19, chr(UserFlag4));
  UserFlag50 := UserFlag9;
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
  WriteAt(18, 17, '!P=COM1-8   !C=COM0-7   !0=DownPath   !E=No COMMAND.COM');
  WriteAt(18, 18, '!M=Swap !W=Wait  !B=Baud !L=LinkRate  !I=Irq !A=Address');
  UserFlag50 := SetuFlag10;
  WriteAt(18, 1, UserArea6);
  WriteAt(18, 2, YesNo(HostFlag28));
  WriteAt(18, 3, UserArea7);
  WriteAt(18, 4, UserArea8);
  WriteAt(18, 5, GetTermUtil4(UserArea9));
  WriteAt(18, 6, YesNo(UserFlag11));
  WriteAt(18, 7, LongStr(UserFlag12));
  WriteAt(18, 8, LongStr(HostFlag29));
  WriteAt(18, 9, YesNo(HostFlag30));
  WriteAt(18, 10, UserArea10Text);
  WriteAt(18, 11, UserBuf2Text);
  WriteAt(18, 12, YesNo(UserFlag13));
  WriteAt(18, 13, InfoBuf10View);
  for CallNum := 1 to 3 do begin
    WriteAt(18, CallNum + 13, PadRight(UserBuf3Buffer[CallNum], 9)+UserBuf4Buffer[CallNum]);
  end;
  repeat
    SetHelpTopic('HOSTSETT.HLP', '');                                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    FormatHelpListFiles(25);
    LastKey := PickItem(1, 16, UserFlag42, ConfFlag31, 1, 15, 1);
    if LastKey=13 then begin
      case UserFlag42 of
        1: begin
          SetuNum4 := GetTermEng3(18, 1, 57, UserArea6);
        end;
        2: begin
          ToggleYesNo(18, 2, HostFlag28);
        end;
        3: begin
          repeat
            UserFlag := 1;
            SetuNum4 := RunWinPick4(18, 3, SetuFlag10, SetuFlag11, 45, UserArea7, ConfBuf2View-ConfBuf3View);
            UserFlag := 0;
            UserArea7 := AddBackslash(TrimChars(UserArea7, [32]));
            WriteAt(18, 3, PadRight(UserArea7, 47));
          until TermUIFindFileDirectory(UserArea7)<>0;
        end;
        4: begin
          repeat
            UserFlag := 1;
            SetuNum4 := RunWinPick4(18, 4, SetuFlag10, SetuFlag11, 45, UserArea8, ConfBuf2View-ConfBuf3View);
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
            LastKey := RunWinPick4(18, 5, SetuFlag10, SetuFlag11, 24, UserArea9, ConfBuf2View);
          until (LastKey=27) or (DialogsAllocBufferPassword(UserArea9, 24)<>0);
          UserFlag2 := 1;
          UserFlag := 0;
          WriteAt(18, 5, GetTermUtil4(UserArea9));
        end;
        6: begin
          ToggleYesNo(18, 6, UserFlag11);
        end;
        7: begin
          SetuNum4 := DrawWinPick3(18, 7, SetuFlag10, SetuFlag11, 3, 100, UserFlag12);
        end;
        8: begin
          SetuNum4 := DrawWinPick3(18, 8, SetuFlag10, SetuFlag11, 3, 255, HostFlag29);
        end;
        9: begin
          ToggleYesNo(18, 9, HostFlag30);
        end;
        10: begin
          SetuNum4 := GetTermEng3(18, 10, 57, UserArea10);
        end;
        11: begin
          SetuNum4 := GetTermEng3(18, 11, 30, UserBuf2View);
        end;
        12: begin
          ToggleYesNo(18, 12, UserFlag13);
        end;
        13: begin
          SetuNum4 := GetTermEng3(18, 13, 50, InfoBuf10View);
        end;
        14..16: begin
          SetuNum4 := GetTermEng3(18, UserFlag42, 8, Slot70[UserFlag42 - 13].v);
          if SetuNum4=13 then begin
            SetuNum4 := GetTermEng3(27, UserFlag42, 44, Slot71[UserFlag42 - 13].v);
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
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 23, ConfFlag30, UserFlag9, 3, 0, HostFlag27, ' Login strings ');
    UserFlag50 := UserFlag9;
    WriteAt(7, 1, 'Incoming name questions             Incoming password questions');
    for CallNum := 1 to 20 do begin
      WriteAt(2, CallNum + 1, NumberField(CallNum, 2));
    end;
    UserFlag50 := ConfFlag30;
    ProcessWindows(5, 1, 5, 21, DialFlag4);
    WriteAt(5, 0, chr(UserFlag3));
    WriteAt(5, 22, chr(UserFlag4));
    UserFlag50 := SetuFlag10;
    for CallNum := 1 to 20 do begin
      WriteAt(7, CallNum + 1, EmsiBufBuffer[CallNum]);
      WriteAt(43, CallNum + 1, EmsiBuf2Buffer[CallNum]);
    end;
    FormatHelpListFiles(27);
    repeat
      SetHelpTopic('LOGINSCR.HLP', '^hLogin strings^n');
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(2, 20, UserFlag45, ConfFlag31, 1, 4, 1);
      if LastKey=13 then begin
        UserFlag := 1;
        SetuNum4 := GetTermEng3(7, UserFlag45 + 1, 35, EmsiBufBuffer[UserFlag45]);
        WriteAt(7, UserFlag45 + 1, EmsiBufBuffer[UserFlag45]);
        if SetuNum4=13 then begin
          SetuNum4 := GetTermEng3(43, UserFlag45 + 1, 35, EmsiBuf2Buffer[UserFlag45]);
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
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 23, ConfFlag30, UserFlag9, 3, 0, HostFlag27, ' Mini Scripts ');
    UserFlag50 := UserFlag9;
    WriteAt(2, 1, 'Login type                            Mini script');
    WriteColourAt(0, 18, ConfFlag30, chr(SmarFlag3)+RepeatChar(TranFlag, 78)+chr(SmarFlag4));
    UserFlag50 := UserFlag9;
    WriteAt(2, 19, '!Dx Delay x seconds      !E  Send escapes      !W   Wait for name question');
    WriteAt(2, 20, '!N  Send full name       !F  Send First name   !L   Send Last name');
    WriteAt(2, 21, '!P  Wait/Send password   !I  IEMSI off         !num (0-255, !13=Return)');
    UserFlag50 := SetuFlag10;
    for CallNum := 1 to 16 do begin
      WriteAt(2, CallNum + 1, CallBuf2Buffer[CallNum]);
      WriteAt(40, CallNum + 1, EmsiBuf3Buffer[CallNum]);
    end;
    FormatHelpListFiles(28);
    repeat
      SetHelpTopic('LOGINSCR.HLP', '^hMini scripts^n');
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(2, 16, UserFlag44, ConfFlag31, 2, 38, 1);
      if LastKey=13 then begin
        SetuNum4 := GetTermEng3(2, UserFlag44 + 1, 37, CallBuf2Buffer[UserFlag44]);
        if SetuNum4=13 then begin
          SetuNum4 := GetTermEng3(40, UserFlag44 + 1, 38, EmsiBuf3Buffer[UserFlag44]);
        end;
        LastKey := 0;
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
  end;
begin
  OpenWindow(CentreCol - 10, 10, CentreCol + 32, 15, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Login strings/scripts ');
  UserFlag50 := ConfFlag30;
  ProcessWindows(17, 1, 17, 4, DialFlag4);
  WriteAt(17, 5, chr(UserFlag4));
  UserFlag50 := UserFlag9;
  WriteAt(2, 1, 'Script delay');
  WriteAt(2, 2, 'Login timeout');
  WriteAt(2, 3, 'Strings');
  WriteAt(2, 4, 'Mini Scripts');
  UserFlag50 := SetuFlag10;
  WriteAt(19, 1, LongStr(UserFlag14));
  WriteAt(19, 2, LongStr(UserFlag15));
  repeat
    FormatHelpListFiles(26);
    SetHelpTopic('LOGINSCR.HLP', '');                                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, 4, UserFlag43, ConfFlag31, 1, 16, 1);
    if LastKey=13 then begin
      case UserFlag43 of
        1: begin
          SetuNum4 := DrawWinPick3(19, 1, SetuFlag10, SetuFlag11, 3, 255, UserFlag14);
        end;
        2: begin
          SetuNum4 := DrawWinPick3(19, 2, SetuFlag10, SetuFlag11, 3, 255, UserFlag15);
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
      Buf206: array[1..81] of byte;
      Val16: byte absolute Buf206;
      Temp6: string absolute Buf206;
    begin
      UserArea4 := GetStrUtil13(UserArea4, 83312654);
      UserArea5 := GetStrUtil13(UserArea5, 85654);
      OpenWindow(CentreCol - 37, 8, CentreCol + 37, 12, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Encrypted logfile ');
      UserFlag50 := ConfFlag30;
      ProcessWindows(25, 1, 25, 3, DialFlag4);
      WriteAt(25, 0, chr(UserFlag3));
      WriteAt(25, 4, chr(UserFlag4));
      UserFlag50 := UserFlag9;
      WriteAt(2, 1, 'Secondary logfile');
      WriteAt(2, 2, 'Password');
      WriteAt(2, 3, 'Decrypt/View logfile');
      UserFlag50 := SetuFlag10;
      WriteAt(27, 1, UserArea4);
      WriteAt(27, 2, GetTermUtil4(UserArea5));
      Val15 := 1;
      repeat
        HelpArea3 := 'Filename of extra logfile';
        HelpArea4 := 'Password to use when encrypting logfile';
        HelpArea5 := 'Decrypt and view encrypted logfile';
        SetHelpTopic('USERSSET.HLP', '^hEncrypt logfile^n');            { Select help for this screen. }
        HelpBufPtr := @ShowContextHelp;
        LastKey := PickItem(1, 3, Val15, ConfFlag31, 1, 24, 1);
        if LastKey=13 then begin
          if StarFlag17<>7 then begin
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
                ImpoFlag8Text := 'DECRYPT.LOG';
                SetuNum4 := ShowTermUtil2(ImpoFlag8Text, 'Enter new filename', 39, ConfBuf2View);
                if SetuNum4=13 then begin
                  reset(UserBufView, 81);
                  if ioresult<>0 then begin
                    ShowErrorMessage('Could not open '+UserArea4, 1);
                  end else begin
                    assign(PhonStream, ImpoFlag8Text);
                    rewrite(PhonStream);
                    if ioresult<>0 then begin
                      ShowErrorMessage('Could not write to '+ImpoFlag8Text, 1);
                    end else begin
                      ShowTermUtil('Decrypting');
                      while (byte(eof(UserBufView)))=0 do begin
                        Slot65 := UserTotal;
                        read(UserBufView2, Val16);
                        if UserTotal<>0 then begin
                          for CallNum := 0 to 80 do begin
                            mem[sseg: ofs(Val16) + CallNum] := (mem[sseg: ofs(Val16) + CallNum]) xor random(256);
                          end;
                        end;
                        writeln(PhonStream, copy(Temp6, 1, 80));
                      end;
                      close(PhonStream);
                      CloseWindow;
                      if ioresult<>0 then begin
                        ShowErrorMessage('Write error', 1);
                      end else begin
                        ReportDialogsList(ImpoFlag8Text, 0);
                        if ConfirmChoice('Erase '+ImpoFlag8Text, 0, 1)<>0 then begin
                          erase(PhonStreamView);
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
      procedure UserCfgUpdate;
      var
        Buf207: array[1..128] of byte;
        Val17: byte absolute Buf207;
        Temp7: file absolute Buf207;
        Temp8: FByte absolute Buf207;
        Arg: array[1..1] of byte;
      begin
        TermUtilAssignFile6(Val17);
        if FileFlag32<>0 then begin
          ShowErrorMessage('Lock error', 1);
        end else begin
          {$I+}seek(Temp7, CallTotal3 + 6); {$I-}
          ImpoFlag6 := 5;
          UserFlag5 := ImpoFlag6;
          {$I+}write(Temp8, ImpoFlag6); {$I-}
          UserArea := GetStrUtil13(PadRight(UserArea, 69), 56363);
          for CallNum := 0 to 69 do begin
            ImpoFlag6 := UserAreaBuffer[CallNum];
            {$I+}write(Temp8, ImpoFlag6); {$I-}
          end;
          UserArea2 := GetStrUtil13(PadRight(UserArea2, 69), 12345);
          for CallNum := 0 to 69 do begin
            ImpoFlag6 := UserArea2Buffer[CallNum];
            {$I+}write(Temp8, ImpoFlag6); {$I-}
          end;
          UserArea3 := GetStrUtil13(PadRight(UserArea3, 69), 3421);
          for CallNum := 0 to 69 do begin
            ImpoFlag6 := UserArea3Buffer[CallNum];
            {$I+}write(Temp8, ImpoFlag6); {$I-}
          end;
          {$I+}close(Temp7); {$I-}
          ShowErrorMessage('Locked', 1);
        end;
      end;
    begin
      OpenWindow(CentreCol - 39, 8, CentreCol + 39, 13, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Network lock ');
      UserFlag50 := ConfFlag30;
      ProcessWindows(7, 1, 7, 4, DialFlag4);
      WriteAt(7, 0, chr(UserFlag3));
      WriteAt(7, 5, chr(UserFlag4));
      UserFlag50 := UserFlag9;
      WriteAt(2, 1, 'Lock');
      WriteAt(2, 2, 'EXE');
      WriteAt(2, 3, 'KEY');
      WriteAt(2, 4, 'CFG');
      UserFlag50 := SetuFlag10;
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
        LastKey := PickItem(1, 4, Val15, ConfFlag31, 1, 6, 1);
        if LastKey=13 then begin
          case Val15 of
            1: begin
              if StarFlag17<>7 then begin
                ShowDialogsConfiguration;
              end else begin
                if UserFlag5=4 then begin
                  if ConfirmChoice('Remember to keep a backup of TERMINAT.EXE, continue', 0, 0)<>0 then begin
                    UserCfgUpdate;
                    CloseWindow;
                    exit;
                  end;
                end else begin
                  ShowErrorMessage('Already locked', 1);
                end;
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
          LastKey := 0;
        end;
      until LastKey=27;
      CloseWindow;
      LastKey := 0;
    end;
  begin
    if ReportTermUtilPassword(7)<>0 then begin
      UIAddr := @RunWinPick6;
      for CallNum := 1 to 8 do begin
        UserFlag7Buffer[CallNum] := GetStrUtil13(UserFlag7Buffer[CallNum], 542323);
      end;
      OpenWindow(2, 4, 46, 15, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Security ');
      UserFlag50 := ConfFlag30;
      ProcessWindows(20, 1, 20, 10, DialFlag4);
      WriteAt(20, 0, chr(UserFlag3));
      WriteAt(20, 11, chr(UserFlag4));
      UserFlag50 := UserFlag9;
      WriteAt(2, 1, 'Configuration');
      WriteAt(2, 2, 'Phonebook');
      WriteAt(2, 3, 'Point system');
      WriteAt(2, 4, 'File manager');
      WriteAt(2, 5, 'Screen blanker');
      WriteAt(2, 6, 'System Searcher');
      WriteAt(2, 7, 'Security menu');
      WriteAt(2, 8, 'Fax manager');
      WriteAt(2, 9, 'Encrypt logfile');
      UserFlag50 := SetuFlag10;
      for CallNum := 1 to 8 do begin
        WriteAt(22, CallNumValue, GetTermUtil4(UserFlag7Buffer[CallNum]));
      end;
      Val13 := 1;
      repeat
        UserFlag50 := UserFlag9;
        if UserFlag5=4 then begin
          WriteAt(2, 10, 'Network lock');
        end else begin
          WriteAt(2, 10, '-> Locked <-');
        end;
        ImpoFlag8Text := 'Administrator password to access ';
        HelpArea3 := ImpoFlag8Text+'configuration menu (Alt-O)';
        HelpArea4 := ImpoFlag8Text+'phonebook changes (Alt-D)';
        HelpArea5 := ImpoFlag8Text+'point system (Alt-F7)';
        HelpArea6 := ImpoFlag8Text+'file manager (Alt-F)';
        HelpArea7 := ImpoFlag8Text+'screen blanker and any key is pressed';
        HelpArea8 := ImpoFlag8Text+'System Searcher';
        HelpArea9 := ImpoFlag8Text+'this menu';
        HelpArea10 := ImpoFlag8Text+'fax manager (Alt-F12)';
        HelpArea11 := 'Create extra secondary encrypted logfile';
        HelpArea12 := 'Lock TERMINAT.EXE and keyfile to a path';
        SetHelpTopic('USERSSET.HLP', '^hSecurity^n');                   { Select help for this screen. }
        HelpBufPtr := @ShowContextHelp;
        ConfFlag2 := 0;
        if UserFlag5<>4 then begin
          CallNum := 9;
        end else begin
          CallNum := 10;
        end;
        LastKey := PickItem(1, CallNumValue, Val13, ConfFlag31, 1, 19, 1);
        if LastKey=13 then begin
          if Val13=9 then begin
            UserCfgAssignFilePassword;
          end else begin
            if Val13=10 then begin
              RunUserCfg6;
            end else begin
              if StarFlag17<>7 then begin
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
      for CallNum := 1 to 8 do begin
        UserFlag7Buffer[CallNum] := GetStrUtil13(UserFlag7Buffer[CallNum], 542323);
      end;
      UIAddr := @RunTermEng8;
    end;
  end;
  { Edit user profiles settings and help. }
  procedure UserCfgSeekFilePassword;
  var
    Buf208: array[1..2] of byte;
    Num6: word absolute Buf208;
    Buf209: array[1..2] of byte;
    Num7: word absolute Buf209;
    Buf210: array[1..2] of byte;
    Val18: byte absolute Buf210;
    Num8: word absolute Buf210;
    Buf211: array[1..2] of byte;
    Num9: word absolute Buf211;
    Buf212: array[1..2] of byte;
    Num10: word absolute Buf212;
    Buf213: array[1..2] of byte;
    Num11: word absolute Buf213;
    Buf214: array[1..2] of byte;
    Num12: word absolute Buf214;
  begin
    DaysToDate(IemsNum, Val18);
    if Num8>80 then begin
      inc(Num8, 1800);
    end else begin
      inc(Num8, 1900);
    end;
    getdate(Num10, Num9, Num11, Num12);
    dec(Num10, Num8);
    if (Num7>Num9) or ((Num7=Num9) and (Num6>Num11)) then begin
      dec(Num10);
    end;
    WriteColourAt(15, 18, SetuFlag10, ZeroPad(Num6, 2)+DialFlag12View+MonthAbbrevBuffer[Num7]+DialFlag12View+LongStr(
  Num8)+'  '+
NumberField(Num10, 4)+' years old ('+LongStr(CalendarGet - IemsNum)+' days)');
  end;
begin
  OpenWindow(CentreCol - 36, 1, CentreCol + 24, 22, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Users/IEMSI ');
  UserFlag50 := ConfFlag30;
  ProcessWindows(12, 1, 12, 20, DialFlag4);
  WriteAt(12, 0, chr(UserFlag3));
  WriteAt(12, 21, chr(UserFlag4));
  UserFlag50 := UserFlag9;
  WriteAt(2, 13, 'IEMSI');
  WriteAt(2, 14, 'Info time');
  WriteAt(2, 15, 'Location');
  WriteAt(2, 16, 'Phone #');
  WriteAt(2, 17, 'Prg. Pwd');
  WriteAt(2, 18, 'Birthday');
  WriteAt(2, 19, 'Security');
  WriteAt(15, 20, chr(FileFlag15)+' Active user');
  for CallNum := 1 to 10 do begin
    WriteColourAt(2, CallNum + 1, UserFlag9, 'User '+NumberField(CallNum, 2));
    WriteColourAt(15, CallNum + 1, SetuFlag10, UserBuf5Buffer[CallNum]);
  end;
  WriteAt(15, 13, OnOff(KeysFlag17));
  WriteAt(15, 14, LongStr(UserFlag25));
  WriteAt(15, 15, InfoBuf11View);
  WriteAt(15, 16, InfoFlag70View);
  WriteAt(15, 17, OnOff(UserFlag6));
  UserCfgSeekFilePassword;
  repeat
    for CallNum := 1 to 10 do begin
      ModeBufBuffer[CallNum] := 'ENTER to change user-profile to modify, SPACE to select active user';
    end;
    HelpArea14 := 'Enable/Disable IEMSI connections';
    HelpArea15 := 'How long to show IEMSI server info at logon in 1/10 sec, 0=Disable (Alt-F4)';
    HelpArea16 := 'Location that will be sent in IEMSI/EMSI package';
    HelpArea17 := 'Phone number that will be sent in IEMSI/EMSI package';
    HelpArea18 := 'Ask password at startup, All Prg.Pwd in users can be used';
    HelpArea19 := 'Your birthday, will be used in future IEMSI logins';
    HelpArea20 := 'Protect certain parts of Terminate with password';
    for CallNum := 1 to 10 do begin
      if KeysFlag16=CallNum then begin
        WriteColourAt(13, CallNum + 1, FileFlag14, chr(FileFlag15));
      end else begin
        WriteColourAt(13, CallNum + 1, UserFlag9, ' ');
      end;
    end;
    ConfFlag2 := 0;
    ConfFlag12 := 0;
    ConfFlag3 := 1;
    ConfNum := 32;
    SetHelpTopic('USERSSET.HLP', '');                                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(2, 18, UserFlag46, ConfFlag31, 1, 11, 1);
    if (LastKey=32) and (UserFlag46<=10) then begin
      if Slot27[UserFlag46].v<>0 then begin
        KeysFlag16 := UserFlag46;
      end;
    end else begin
      if LastKey=13 then begin
        case UserFlag46 of
          1..10: begin
            ShowTermUtil4;
            OpenWindow(CentreCol - 24, 1, CentreCol + 33, 22, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' User profile ');
            UserFlag50 := ConfFlag30;
            if XferFlag8=0 then begin
              WriteAt(0, 0, chr(UserFlag3));
              WriteAt(0, 21, chr(UserFlag4));
            end;
            WriteAt(0, 7, chr(SmarFlag3)+RepeatChar(TranFlag, 56)+chr(SmarFlag4));
            ProcessWindows(16, 1, 16, 6, DialFlag4);
            WriteAt(16, 0, chr(UserFlag3));
            WriteAt(16, 7, 'Á');
            WriteAt(0, 9, chr(SmarFlag3)+RepeatChar(TranFlag, 56)+chr(SmarFlag4));
            ProcessWindows(16, 10, 16, 20, DialFlag4);
            WriteAt(16, 21, chr(UserFlag4));
            WriteAt(16, 9, 'Â');
            UserFlag50 := UserFlag9;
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
            UserFlag50 := SetuFlag10;
            WriteAt(18, 1, UserBuf5Buffer[UserFlag46]);
            WriteAt(18, 2, GetTermUtil4(UserBuf7Buffer[UserFlag46]));
            WriteAt(18, 3, GetTermUtil4(UserBuf8Buffer[UserFlag46]));
            WriteAt(18, 4, FormatTermUtil3(Slot22[UserFlag46].v));
            WriteAt(18, 5, UserBuf9Buffer[UserFlag46]);
            WriteAt(18, 10, UserBuf6Buffer[UserFlag46]);
            WriteAt(18, 11, YesNo(Slot76[UserFlag46].v));
            WriteAt(18, 12, YesNo(Slot77[UserFlag46].v));
            WriteAt(18, 13, YesNo(Slot78[UserFlag46].v));
            WriteAt(18, 14, YesNo(Slot79[UserFlag46].v));
            WriteAt(18, 15, YesNo(Slot80[UserFlag46].v));
            WriteAt(18, 16, YesNo(Slot81[UserFlag46].v));
            WriteAt(18, 17, YesNo(Slot82[UserFlag46].v));
            WriteAt(18, 18, YesNo(Slot83[UserFlag46].v));
            WriteAt(18, 19, YesNo(Slot84[UserFlag46].v));
            WriteAt(18, 20, YesNo(Slot29[UserFlag46].v));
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
              ConfFlag10 := 0;
              SetuFlag5 := 0;
              ProtFlag4 := 0;
              SetHelpTopic('USERSSET.HLP', '^hEdit user profiles^n');   { Select help for this screen. }
              HelpBufPtr := @ShowContextHelp;
              SetuNum4 := PickItem(1, 20, UserFlag47, ConfFlag31, 1, 15, 1);
              if SetuNum4=13 then begin
                case UserFlag47 of
                  1: begin
                    with PFields2(@UserBuf5Buffer2[UserFlag46])^ do begin
                      LastKey := RunWinPick4(18, 1, SetuFlag10, SetuFlag11, 30, Slot42[UserFlag46].v, ConfBuf2View);
                      if Slot27[UserFlag46].v<>0 then begin
                        while pos(' ', Temp4)=1 do begin
                          delete(Temp4, 1, 1);
                        end;
                        Temp5 := TrimRight(Temp4);
                        if ConfirmChoice('Capitalize name ?', 0, 1)<>0 then begin
                          Temp5 := TrimLeft(GetStrUtil4(Temp4));
                          Temp5 := TrimRight(WordAt(Temp4, 1)+' '+WordAt(Temp4, 2)+' '+WordAt(
Temp4, 3)+' '+WordAt(Temp4, 4)+' '+WordAt(Temp4, 5)+' '+WordAt(Temp4, 6));
                        end;
                        WriteColourAt(18, 1, SetuFlag10, PadRight(Temp4, 30));
                      end;
                    end;
                  end;
                  2: begin
                    SetDialogsPassword(UserBuf7Buffer2[UserFlag46]);
                    UserFlag2 := 0;
                    repeat
                      LastKey := RunWinPick4(18, 2, SetuFlag10, SetuFlag11, 24, Slot73[UserFlag46].v, ConfBuf2View);
                    until (LastKey=27) or (DialogsAllocBufferPassword(UserBuf7Buffer2[UserFlag46], 24)<>0);
                    UserFlag2 := 1;
                    WriteAt(18, 2, GetTermUtil4(UserBuf7Buffer[UserFlag46]));
                  end;
                  3: begin
                    SetDialogsPassword(UserBuf8Buffer2[UserFlag46]);
                    UserFlag2 := 0;
                    repeat
                      LastKey := GetTermEng3(18, 3, 24, Slot75[UserFlag46].v);
                    until (LastKey=27) or (DialogsAllocBufferPassword(UserBuf8Buffer2[UserFlag46], 24)<>0);
                    UserFlag2 := 1;
                    WriteAt(18, 3, GetTermUtil4(UserBuf8Buffer[UserFlag46]));
                    if (Slot86[UserFlag46].v<>0) and (Slot74[UserFlag46].v=0) then begin
                      TimeTermUtil4('Disabling Supervisor flag, must have password defined', 30, 1);
                      Slot86[UserFlag46].v := 0;
                    end;
                  end;
                  4: begin
                    ImpoFlag8Text := FormatTermUtil3(Slot22[UserFlag46].v);
                    LastKey := RunWinPick4(18, 4, SetuFlag10, SetuFlag11, 20, ImpoFlag8Text, ConfBufView+[46..47, 58]);
                    if LastKey=13 then begin
                      TermUtilClearBuffer2(ImpoFlag8Text, ImpoBufBuffer[UserFlag46]);
                      WriteColourAt(18, 4, SetuFlag10, PadRight(FormatTermUtil3(Slot22[UserFlag46].v), 20));
                    end;
                  end;
                  5: begin
                    LastKey := GetTermEng3(18, 5, 30, Slot85[UserFlag46].v);
                  end;
                  6: begin
                    OpenWindow(CentreCol - 12, 6, CentreCol + 38, 11, ConfFlag30, UserFlag9, 3, 1, HostFlag27,
  ' Host settings ');
                    UserFlag50 := ConfFlag30;
                    for CallNum := 1 to 4 do begin
                      WriteAt(17, CallNumValue, chr(DialFlag4));
                    end;
                    WriteAt(17, 0, chr(UserFlag3));
                    WriteAt(17, 5, chr(UserFlag4));
                    UserFlag50 := UserFlag9;
                    WriteAt(2, 1, 'Access');
                    WriteAt(2, 2, 'Callback');
                    WriteAt(2, 3, 'Dial prefix');
                    WriteAt(2, 4, 'Phone number');
                    UserFlag50 := SetuFlag10;
                    if Slot86[UserFlag46].v<>0 then begin
                      WriteAt(19, 1, 'Supervisor');
                    end else begin
                      WriteAt(19, 1, 'Normal');
                    end;
                    WriteAt(19, 2, GetTermUtil11(Slot87[UserFlag46].v));
                    WriteAt(19, 3, DialArea29Buffer[Slot88[UserFlag46].v]);
                    WriteAt(19, 4, UserBuf10Buffer[UserFlag46]);
                    repeat
                      HelpArea3 := 'Supervisors have all rights, Normal user has limited access';
                      HelpArea4 := 'Do you want to call back when this username is entered in the hostmode';
                      HelpArea5 := 'Which dial prefix do you want to use for callback';
                      HelpArea6 := 'Which phone number this user has';
                      SetHelpTopic('USERSSET.HLP', '^hHost settings^n');
                      HelpBufPtr := @ShowContextHelp;
                      SetuNum4 := PickItem(1, 4, UserFlag48, ConfFlag31, 1, 16, 1);
                      if SetuNum4=13 then begin
                        case UserFlag48 of
                          1: begin
                            if (Slot74[UserFlag46].v<>0) or (Slot86[UserFlag46].v<>0) then begin
                              Slot86[UserFlag46].v := byte(Slot86[UserFlag46].v=0);
                              if Slot86[UserFlag46].v<>0 then begin
                                WriteAt(19, 1, 'Supervisor');
                              end else begin
                                WriteAt(19, 1, 'Normal    ');
                              end;
                            end else begin
                              TimeTermUtil4('Supervisors MUST have a password defined', 30, 1);
                            end;
                          end;
                          2: begin
                            inc(Slot87[UserFlag46].v);
                            if Slot87[UserFlag46].v>2 then begin
                              Slot87[UserFlag46].v := 0;
                            end;
                            WriteColourAt(19, 2, SetuFlag10, GetTermUtil11(Slot87[UserFlag46].v));
                          end;
                          3: begin
                            ShowConfigDial(UserFlag28Buffer[UserFlag46]);
                            UserFlag50 := SetuFlag10;
                            WriteAt(19, 3, PadRight(DialArea29Buffer[Slot88[UserFlag46].v], 30));
                          end;
                          4: begin
                            LastKey := GetTermEng3(19, 4, 25, Slot89[UserFlag46].v);
                          end;
                        end;
                        SetuNum4 := 0;
                      end;
                    until SetuNum4=27;
                    CloseWindow;
                    LastKey := 0;
                    SetuNum4 := 0;
                  end;
                  10: begin
                    LastKey := RunWinPick4(18, 10, SetuFlag10, SetuFlag11, 30, Slot72[UserFlag46].v, ConfBuf2View);
                  end;
                  11: begin
                    ToggleYesNo(18, 11, UserFlag16Buffer[UserFlag46]);
                  end;
                  12: begin
                    ToggleYesNo(18, 12, UserFlag17Buffer[UserFlag46]);
                  end;
                  13: begin
                    ToggleYesNo(18, 13, UserFlag18Buffer[UserFlag46]);
                  end;
                  14: begin
                    ToggleYesNo(18, 14, InfoFlag70Buffer[UserFlag46]);
                  end;
                  15: begin
                    ToggleYesNo(18, 15, UserFlag19Buffer[UserFlag46]);
                  end;
                  16: begin
                    ToggleYesNo(18, 16, UserFlag20Buffer[UserFlag46]);
                  end;
                  17: begin
                    ToggleYesNo(18, 17, UserFlag21Buffer[UserFlag46]);
                  end;
                  18: begin
                    ToggleYesNo(18, 18, UserFlag22Buffer[UserFlag46]);
                  end;
                  19: begin
                    ToggleYesNo(18, 19, UserFlag23Buffer[UserFlag46]);
                  end;
                  20: begin
                    ToggleYesNo(18, 20, UserFlag24Buffer[UserFlag46]);
                  end;
                end;
                LastKey := 0;
              end;
            until SetuNum4=27;
            SetuNum4 := 0;
            LastKey := 0;
            CloseWindow;
            CloseTermUtil;
            WriteColourAt(15, UserFlag46 + 1, SetuFlag10, PadRight(UserBuf5Buffer[UserFlag46], 30));
            if Slot27[UserFlag46].v<>0 then begin
              KeysFlag16 := UserFlag46;
            end;
          end;
          12: begin
            if StarFlag5<>0 then begin
              ShowDialogsConfiguration;
            end else begin
              UserFlag50 := SetuFlag10;
              ToggleOnOff(15, 13, KeysFlag17);
              KeysFlag23 := KeysFlag17;
            end;
          end;
          13: begin
            SetuNum4 := DrawWinPick3(15, 14, SetuFlag10, SetuFlag11, 3, 100, UserFlag25);
          end;
          14: begin
            SetuNum4 := RunWinPick4(15, 15, SetuFlag10, SetuFlag11, 40, InfoBuf11View, ConfBuf2View);
          end;
          15: begin
            SetuNum4 := RunWinPick4(15, 16, SetuFlag10, SetuFlag11, 40, InfoFlag70View, ConfBuf2View);
          end;
          16: begin
            UserFlag50 := SetuFlag10;
            ToggleOnOff(15, 17, UserFlag6);
          end;
          17: begin
            DialogsUpdate2;
            UserCfgSeekFilePassword;
          end;
          18: begin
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
    OpenWindow(CentreCol - 28, 9, CentreCol + 22, 17, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Boss setup ');
    UserFlag50 := ConfFlag30;
    ProcessWindows(16, 1, 16, 7, DialFlag4);
    WriteAt(16, 0, chr(UserFlag3));
    WriteAt(16, 8, chr(UserFlag4));
    UserFlag50 := UserFlag9;
    WriteAt(2, 1, 'Boss Comment');
    WriteAt(2, 2, 'Boss phone');
    WriteAt(2, 3, 'Boss device');
    WriteAt(2, 4, 'Boss prefix');
    WriteAt(2, 5, 'Boss password');
    WriteAt(2, 6, 'Boss synch');
    WriteAt(2, 7, 'Boss autodial');
    UserFlag50 := SetuFlag10;
    WriteAt(18, 1, UserBuf11Buffer2[Val11]);
    WriteAt(18, 2, UserBuf12Buffer[Val11]);
    WriteAt(18, 3, PadDialogsDevice(Slot92[Val11].v));
    WriteAt(18, 4, DialArea29Buffer[Slot93[Val11].v]);
    WriteAt(18, 5, GetTermUtil4(UserBuf13Buffer[Val11]));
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
      LastKey := PickItem(1, 7, Val13, ConfFlag31, 1, 15, 1);
      if LastKey=13 then begin
        case Val13 of
          1: begin
            SetuNum4 := GetTermEng3(18, 1, 16, Slot90[Val11].v);
          end;
          2: begin
            SetuNum4 := GetTermEng3(18, 2, 25, Slot91[Val11].v);
          end;
          3: begin
            ShowDialogsDevice(50, UserFlag29Buffer[Val11]);
            WriteAt(18, 3, PadDialogsDevice(Slot92[Val11].v));
          end;
          4: begin
            ShowConfigDial(UserFlag30Buffer[Val11]);
            WriteAt(18, 4, PadRight(DialArea29Buffer[Slot93[Val11].v], 30));
          end;
          5: begin
            UserFlag2 := 0;
            repeat
              SetuNum4 := GetTermEng3(18, 5, 8, Slot94[Val11].v);
            until (SetuNum4=27) or (DialogsAllocBufferPassword(UserBuf13Buffer2[Val11], 8)<>0);
            UserFlag2 := 1;
            WriteAt(18, 5, GetTermUtil4(UserBuf13Buffer[Val11]));
          end;
          6: begin
            ToggleYesNo(18, 6, UserFlag31Buffer[Val11]);
          end;
          7: begin
            ToggleYesNo(18, 7, UserFlag32Buffer[Val11]);
          end;
        end;
        LastKey := 0;
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
  end;
  { User cfg update. }
  procedure UserCfgUpdate2;
    { Boss setup settings and help. }
    function ShowUserCfgSetup2(TCharArray1: byte): TStr20;
    begin
      if TCharArray1<>0 then begin
        ShowUserCfgSetup2 := 'Dial every Boss   ';
      end else begin
        ShowUserCfgSetup2 := 'Dial until connect';
      end;
    end;
  begin
    ShowTermUtil4;
    OpenWindow(CentreCol - 30, 6, CentreCol + 20, 16, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Choose Boss ');
    UserFlag50 := ConfFlag30;
    ProcessWindows(9, 1, 9, 9, DialFlag4);
    WriteAt(9, 0, chr(UserFlag3));
    WriteAt(9, 10, chr(UserFlag4));
    for CallNum := 1 to 8 do begin
      WriteColourAt(2, CallNumValue, UserFlag9, 'Boss '+LongStr(CallNum));
      WriteColourAt(11, CallNumValue, SetuFlag10, UserBuf11Buffer2[CallNum]);
    end;
    WriteColourAt(2, 9, UserFlag9, 'Dial');
    WriteColourAt(11, 9, SetuFlag10, ShowUserCfgSetup2(UserFlag38));
    ProtFlag40 := 1;
    repeat
      SetHelpTopic('POINTSYS.HLP', '^hBoss setup^n');
      HelpBufPtr := @ShowContextHelp;
      HelpArea3 := 'Primary Boss';
      for CallNum := 2 to 8 do begin
        ModeBufBuffer[CallNum] := 'Alternate Boss setup';
      end;
      HelpArea11 := 'Default dial type when using command line';
      LastKey := PickItem(1, 9, ProtFlag40, ConfFlag31, 1, 8, 1);
      if LastKey=13 then begin
        if ProtFlag40=9 then begin
          UserFlag38 := byte(UserFlag38=0);
          WriteColourAt(11, 9, SetuFlag10, ShowUserCfgSetup2(UserFlag38));
        end else begin
          ShowUserCfgSetup(ProtFlag40);
          WriteColourAt(11, ProtFlag40, SetuFlag10, PadRight(UserBuf11Buffer2[ProtFlag40], 16));
        end;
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
  OpenWindow(CentreCol - 39, 1, CentreCol + 40, 24, ConfFlag30, UserFlag9, 3, 0, HostFlag27, ' Point system ');
  UserFlag50 := ConfFlag30;
  ProcessWindows(16, 1, 16, 22, DialFlag4);
  WriteAt(16, 0, chr(UserFlag3));
  WriteAt(16, 23, chr(UserFlag4));
  UserFlag50 := UserFlag9;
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
  UserFlag50 := SetuFlag10;
  WriteAt(18, 1, FormatTermUtil3(Slot22[FidoFlag15].v));
  WriteAt(18, 3, YesNo(UserFlag36));
  WriteAt(18, 4, LongStr(FidoFlag16));
  WriteAt(18, 5, DialArea29Buffer[UserFlag33]);
  WriteAt(18, 6, YesNo(EmsiFlag5));
  WriteAt(18, 7, YesNo(UserFlag35));
  WriteAt(18, 8, YesNo(EmsiFlag4));
  WriteAt(18, 9, YesNo(UserFlag34));
  WriteAt(18, 10, GetUserCfg(UserFlag37));
  WriteAt(18, 11, UserArea11);
  WriteAt(18, 12, NodeArea2);
  for CallNum := 1 to 3 do begin
    WriteAt(18, CallNum + 12, NodeArea2Buffer[CallNum]);
  end;
  WriteAt(18, 16, UserArea12);
  WriteAt(18, 19, UserArea13);
  WriteAt(18, 20, UserArea14);
  WriteAt(18, 21, UserArea15);
  WriteAt(18, 22, FidoFlag17Text);
  repeat
    SetHelpTopic('POINTSYS.HLP', '');                                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    UserCfgFindFileMail;
    LastKey := PickItem(1, 22, UserFlag49, ConfFlag31, 1, 15, 1);
    if LastKey=13 then begin
      case UserFlag49 of
        1: begin
          ShowConfigUser(FidoFlag15);
          WriteAt(18, 1, PadRight(FormatTermUtil3(Slot22[FidoFlag15].v), 20));
        end;
        2: begin
          UserCfgUpdate2;
        end;
        3: begin
          ToggleYesNo(18, 3, UserFlag36);
        end;
        4: begin
          SetuNum4 := DrawWinPick3(18, 4, SetuFlag10, SetuFlag11, 3, 255, FidoFlag16);
        end;
        5: begin
          ShowConfigDial(UserFlag33);
          WriteAt(18, 5, PadRight(DialArea29Buffer[UserFlag33], 30));
        end;
        6: begin
          ToggleYesNo(18, 6, EmsiFlag5);
        end;
        7: begin
          ToggleYesNo(18, 7, UserFlag35);
        end;
        8: begin
          if StarFlag17=7 then begin
            ToggleYesNo(18, 8, EmsiFlag4);
          end else begin
            ShowDialogsConfiguration;
          end;
        end;
        9: begin
          ToggleYesNo(18, 9, UserFlag34);
        end;
        10: begin
          inc(UserFlag37);
          if UserFlag37>2 then begin
            UserFlag37 := 0;
          end;
          WriteAt(18, 10, GetUserCfg(UserFlag37));
        end;
        11: begin
          repeat
            UserFlag := 1;
            SetuNum4 := RunWinPick4(18, 11, SetuFlag10, SetuFlag11, 45, UserArea11, ConfBuf2View-ConfBuf3View);
            UserFlag := 0;
            UserArea11 := AddBackslash(TrimChars(UserArea11, [32]));
            WriteAt(18, 11, PadRight(UserArea11, 47));
          until TermUIFindFileDirectory(UserArea11)<>0;
        end;
        12: begin
          repeat
            UserFlag := 1;
            SetuNum4 := RunWinPick4(18, 12, SetuFlag10, SetuFlag11, 45, NodeArea2, ConfBuf2View-ConfBuf3View);
            UserFlag := 0;
            NodeArea2 := AddBackslash(TrimChars(NodeArea2, [32]));
            WriteAt(18, 12, PadRight(NodeArea2, 47));
          until TermUIFindFileDirectory(NodeArea2)<>0;
        end;
        13..15: begin
          UserFlag := 1;
          SetuNum4 := GetTermEng3(18, UserFlag49, 45, NodeArea2Buffer[UserFlag49 - 12]);
          UserFlag := 0;
          if Slot97[UserFlag49].v<>0 then begin
            findfirst(NodeArea2Buffer[UserFlag49], 32, SearchRec(ConfBuf9View));
            if DosStatus<>0 then begin
              ShowErrorMessage(FormatDialogsError(DosStatus), 1);
            end;
          end;
        end;
        16: begin
          UserFlag := 1;
          SetuNum4 := GetTermEng3(18, 16, 12, UserArea12);
          UserFlag := 0;
        end;
        17: begin
          OpenWindow(2, 12, 37, 19, ConfFlag30, UserFlag9, 1, 2, HostFlag27, ' Phone convert ');
          SetuNum4 := 0;
          WriteColourAt(4, 1, UserFlag9, 'Strip         Add before');
          for CallNum := 1 to 5 do begin
            UserFlag50 := UserFlag9;
            WriteAt(2, CallNum + 1, LongStr(CallNum));
            UserFlag50 := SetuFlag10;
            WriteAt(4, CallNum + 1, UserBuf14Buffer[CallNum]);
            WriteAt(18, CallNum + 1, UserArea12Buffer[CallNum]);
          end;
          ProtFlag40 := 1;
          repeat
            SetHelpTopic('POINTSYS.HLP', '^hPhone convert^n');          { Select help for this screen. }
            HelpBufPtr := @ShowContextHelp;
            for CallNum := 1 to 5 do begin
              ModeBufBuffer[CallNum] := 'Strip first this if first in number, then add a string';
            end;
            LastKey := PickItem(2, 5, ProtFlag40, ConfFlag31, 2, 2, 1);
            if LastKey=13 then begin
              SetuNum4 := GetTermEng3(4, ProtFlag40 + 1, 12, Slot98[ProtFlag40].v);
              if SetuNum4=13 then begin
                SetuNum4 := GetTermEng3(18, ProtFlag40 + 1, 12, Slot99[ProtFlag40].v);
              end;
              LastKey := 0;
            end;
          until LastKey=27;
          CloseWindow;
          LastKey := 0;
          UserCfgFindFileMail;
        end;
        18: begin
          OpenWindow(2, 13, 31, 20, ConfFlag30, UserFlag9, 1, 2, HostFlag27, ' Nodelist flags/strings ');
          SetuNum4 := 0;
          WriteColourAt(2, 1, UserFlag9, 'Flag  String to send');
          UserFlag50 := SetuFlag10;
          for CallNum := 1 to 5 do begin
            WriteAt(2, CallNum + 1, UserBuf15Buffer[CallNum]);
            WriteAt(8, CallNum + 1, UserBuf16Buffer[CallNum]);
          end;
          ProtFlag40 := 1;
          repeat
            for CallNum := 1 to 5 do begin
              ModeBufBuffer[CallNum] := 'If your modem does not require this, please erase all entries';
            end;
            SetHelpTopic('POINTSYS.HLP', '^hModem strings^n');          { Select help for this screen. }
            HelpBufPtr := @ShowContextHelp;
            LastKey := PickItem(2, 5, ProtFlag40, ConfFlag31, 2, 5, 1);
            if LastKey=13 then begin
              SetuNum4 := GetTermEng3(2, ProtFlag40 + 1, 4, Slot47[ProtFlag40].v);
              if SetuNum4=13 then begin
                SetuNum4 := GetTermEng3(8, ProtFlag40 + 1, 20, Slot48[ProtFlag40].v);
              end;
              LastKey := 0;
            end;
          until LastKey=27;
          CloseWindow;
          LastKey := 0;
          UserCfgFindFileMail;
        end;
        19: begin
          SetuNum4 := GetTermEng3(18, 19, 46, UserArea13);
        end;
        20: begin
          SetuNum4 := GetTermEng3(18, 20, 46, UserArea14);
        end;
        21: begin
          SetuNum4 := GetTermEng3(18, 21, 46, UserArea15);
        end;
        22: begin
          SetuNum4 := GetTermEng3(18, 22, 46, FidoFlag17View);
        end;
      end;
      LastKey := 0;
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
end;
end.
