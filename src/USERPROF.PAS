{ User-profile picker. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit UserProf;
interface
uses Imports;
function UserProfGetUser(var Arg10): word;
procedure UpdateUserProf(Arg9: word; Arg10: TByteArray247);
procedure UserProfUpdateUserProf(Arg10: word);
procedure UserProfUpdateUserProf3(Arg11: word; Arg10: byte);
procedure UserProfUpdateUserProf4(Arg10: string);
procedure UserProfUpdateUserProf15(Arg10: integer);
implementation

function UserProfGetUser(var Arg10): word;

begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-32, 3, char(CentreCol+32), char(16), UserArea31, UserArea32, 3, 2, HostArea11,
  ' Select user profile to use at login ');
  WriteColourAt(54, 13, UserArea31, ModeArea3+' E Edit '+ModeArea2);
  ColourRect(55, 13, 62, 13, ord(HostArea11));
  UserArea95 := UserArea32;
  for CallArea4 := 1 to 12 do begin
    WriteAt(2, ord(CallArea4Ch), 'User '+NumberField(CallArea4, 2));
  end;
  UserArea95 := UserArea33;
  for CallArea4 := 1 to 12 do begin
    WriteAt(13, ord(CallArea4Ch), CnstArea32View[CallArea4].a);
  end;
  FileArea14 := char(Arg10);
  repeat
    ModeArea := 1;
    ModeArea36 := 2097221;
    SetHelpTopic('USERSSET.HLP', '');                                 { Select help for this screen. }
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(1, 12, FileArea14, ord(UserArea34), 1, 9, 0);
    if LastKey=13 then begin
      char(Arg10) := FileArea14;
    end else if (LastKey=69) or (LastKey=32) then begin
      LastKey := WinPickGetWinPick22(13, ord(FileArea14), UserArea33, char(SetuArea20), 50, CnstArea32View[ord(
  FileArea14)].a, SetuArea);
      CnstArea32View[ord(FileArea14)].a := TrimRight(CnstArea32View[ord(FileArea14)].a);
      LastKey := 0;
    end;
  until (LastKey=27) or (LastKey=13);                                 { Check the keyboard input. }
  CloseWindow;
  UserProfGetUser := LastKey;
  LastKey := 0;
end;


procedure UpdateUserProf(Arg9: word; Arg10: TByteArray247);
var
  Num: word;
  ArgView: TByteArray247 absolute Arg10;

begin
  if PbFiArea3<500 then begin
    if (FileArea15>0) and (Arg9<=FileArea15) then begin
      inc(FileArea15);
    end;
    if Arg9>PbFiArea3+1 then begin
      Arg9 := PbFiArea3+1;
    end;
    if Arg9=0 then begin
      Arg9 := 1;
    end;
    inc(PbFiArea3);
    getmem(DialArea27View[PbFiArea3], 249);                           { Allocate the work area. }
    PWord(DialArea27View[PbFiArea3])^ := 0;
    for Num := PbFiArea3-1 downto Arg9 do begin
      PByteArray249(DialArea27View[Num+1])^ := PByteArray249(DialArea27View[Num])^;
    end;
    PFields2(DialArea27View[Arg9])^.f := ArgView;
    inc(CallArea15);
  end;
end;


procedure UserProfUpdateUserProf(Arg10: word);
var
  Num2: word;

begin
  for Num2 := Arg10 to PbFiArea3-1 do begin
    PByteArray249(DialArea27View[Num2])^ := PByteArray249(DialArea27View[Num2+1])^;
  end;
  freemem(DialArea27View[PbFiArea3], 249);                            { Return the work area to the heap. }
  dec(PbFiArea3);
end;


procedure UserProfUpdateUserProf3(Arg11: word; Arg10: byte);
var
  Flag: byte;

  procedure UserProfUpdateUserProf2(Arg12: byte);

  begin
    UserArea95 := UserArea33;
    case Arg12 of
      1: begin
        ToggleOnOff(70, 15, PFields3(DialArea27View[Arg11])^.f);
      end;
      2: begin
        ToggleOnOff(70, 16, PFields4(DialArea27View[Arg11])^.f);
      end;
      3: begin
        ToggleOnOff(70, 17, PFields5(DialArea27View[Arg11])^.f);
      end;
      4: begin
        SetuArea12 := GetWindows3(53, 3, ord(UserArea31), UserArea32, ord(HostArea11), PFields6(
  DialArea27View[Arg11])^.f);
        PutCellAttr(70, 18, char(PFields6(DialArea27View[Arg11])^.f));
      end;
    end;
    LastKey := 0;                                                     { Check the keyboard input. }
  end;


  procedure UserProfClearPhone;
  var
    Total: longint;
    Temp: TByteArray4;

  begin
    Flag := byte(DialogsGetDialogs20(char(PFields7(DialArea27View[Arg11])^.f)));
    Total := 0;
    move(PFields8(DialArea27View[Arg11])^.f, Total, 3);               { Copy the data to the destination. }
    with PView(@CnstArea39View[Flag].a)^ do begin
    end;
    WriteColourAt(34, 19, UserArea33, LongStr(Total)+'     ');
    WriteAt(64, 19, LongStr(PFields10(DialArea27View[Arg11])^.f)+'      ');
  end;


begin
  if TermKeysGetTermKeys22(2) then begin
    WinPArea9 := true;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), ScreenRows, UserArea31, UserArea32, 3, 0, HostArea11,
  ' View/Edit phone entry ');
    UserArea95 := UserArea31;
    WriteAt(0, ord(ScreenRows)-1-1, WindArea16+RepeatChar(WindArea13, 78)+WindArea17);
    if ScreenRows>#25 then begin
      WriteAt(0, 23, ModeArea2+RepeatChar(WindArea13, 78)+ModeArea3);
    end;
    WriteAt(21, 0, UserArea8);
    ProcessWindows(21, 1, 21, 22, 179);
    WriteAt(21, 23, UserArea9);
    WriteAt(0, ord(ScreenRows)-1, RepeatChar(32, 80));
    UserArea95 := UserArea32;
    TermKeysUpdateTermKeys16(2, 1, 'S', 'System name');
    TermKeysUpdateTermKeys16(2, 2, 'P', 'Phone number');
    TermKeysUpdateTermKeys16(2, 3, 'D', 'Device');
    TermKeysUpdateTermKeys16(2, 4, 'U', 'User profile');
    TermKeysUpdateTermKeys16(2, 5, 'W', 'Password');
    TermKeysUpdateTermKeys16(2, 6, 'O', 'Opening hours');
    TermKeysUpdateTermKeys16(2, 7, 'T', 'Terminal');
    TermKeysUpdateTermKeys16(2, 8, 'X', 'Dial prefix');
    TermKeysUpdateTermKeys16(2, 9, 'F', 'Dial suffix');
    TermKeysUpdateTermKeys16(2, 10, 'R', 'Clear last call');
    TermKeysUpdateTermKeys16(2, 11, 'A', 'Autologin');
    TermKeysUpdateTermKeys16(2, 12, '', 'Comment 1');
    TermKeysUpdateTermKeys16(2, 13, '', 'Comment 2');
    TermKeysUpdateTermKeys16(2, 14, 'L', 'Download path');
    TermKeysUpdateTermKeys16(2, 15, 'K', 'Keyboard mapping');
    TermKeysUpdateTermKeys16(2, 16, 'B', 'Translation table');
    TermKeysUpdateTermKeys16(2, 17, 'C', 'Capture file');
    TermKeysUpdateTermKeys16(2, 18, 'N', 'Note file');
    TermKeysUpdateTermKeys16(2, 19, 'I', 'Baud information');
    TermKeysUpdateTermKeys16(2, 20, 'M', 'Time used/Connects');
    TermKeysUpdateTermKeys16(2, 21, 'G', 'Transfer guess');
    TermKeysUpdateTermKeys16(2, 22, 'E', 'Costs used');
    WriteAt(23, 19, 'Minimum  :                Last call  :');
    WriteAt(23, 20, 'Time used:                Connects   :');
    WriteAt(23, 21, 'Upload kb:                Download kb:');
    WriteAt(23, 22, 'Total    :                This month :');
    WriteAt(31, 15, '.KBD');
    WriteAt(31, 16, '.XLT');
    WriteAt(31, 17, '.CAP');
    WriteAt(31, 18, '.NOT');
    WriteAt(49, 15, '1 Local Echo');
    WriteAt(49, 16, '2 StripHigh');
    WriteAt(49, 17, '3 Erase backspace');
    WriteAt(49, 18, '4 Color');
    ColourRect(49, 15, 49, 18, ord(ModeArea39));
    UserArea95 := UserArea33;
    with PView2(@PFields11(DialArea27View[Arg11])^.f)^ do begin
      WriteAt(23, 1, FieldText);
      WriteAt(23, 2, TermKeysGetTermKeys29(FieldData));
      WriteAt(23, 3, DeviDialGetError(FieldValue2));
      WriteAt(23, 4, CnstArea32View[FieldValue3].a);
      WriteAt(23, 5, TermKeysGetTermKeys28(FieldText2));
      WriteAt(23, 6, ZeroPad(FieldWord div 60, 2)+':'+ZeroPad(FieldWord mod 60, 2)+' - '+ZeroPad(FieldWord2 div 60, 2)+
    ':'+ZeroPad(FieldWord2 mod 60, 2));
      WriteAt(23, 7, copy(DialogsGetTerminal(CnstArea10View[FieldValue4].a, 0), 1, 12));
      WriteAt(23, 8, PadRight(CnstArea13View[FieldValue5], 17)+'('+TermKeysGetTermKeys29(CnstArea12View[FieldValue5].a)+
  ')');
      WriteAt(23, 9, PadRight(CnstArea14View[FieldValue6], 17)+'('+TermKeysGetTermKeys29(PbSeArea104View[FieldValue6].a)+
  ')');
      if FieldWord3<>0 then begin
        DaysToDate(FieldWord3, UserArea94);
        WriteAt(23, 10, NumberField(PbFiArea21, 2)+'-'+MonthAbbrevView[PbFiArea20]+'-'+LongStr(UserArea94)+'  '+
  MenuFmtGetMenuFmt10(FieldWord4)+
    ' ('+LongStr(KeysArea25-FieldWord3)+' days ago)');
      end;
      if FieldValue7=0 then begin
        WriteAt(23, 11, 'Autologin disabled');
      end else begin
        WriteAt(23, 11, CnstArea71View[FieldValue7]);
      end;
      WriteAt(23, 12, FieldText3);
      WriteAt(23, 13, FieldText4);
      WriteAt(23, 14, ModemEdGetModemEd2(FieldValue8));
      WriteAt(23, 15, FieldText5);
      WriteAt(23, 16, FieldText6);
      WriteAt(23, 17, FieldData2);
      WriteAt(23, 18, FieldText7);
      UserProfClearPhone;
      WriteAt(36, 20, PadTermEng(FieldCount));
      WriteAt(64, 20, LongStr(FieldWord5));
      WriteAt(36, 21, LongStr(FieldCount2));
      WriteAt(64, 21, LongStr(FieldCount3));
      WriteAt(36, 22, StrUtilDeleteText4(FieldCount4));
      WriteAt(64, 22, StrUtilDeleteText4(FieldCount5));
      WriteAt(70, 15, OnOff(boolean(FieldValue9)));
      WriteAt(70, 16, OnOff(boolean(FieldValue10)));
      WriteAt(70, 17, OnOff(boolean(FieldValue11)));
      WriteColourAt(70, 18, char(FieldValue12), 'þ');                 { Display the text with its screen attribute. }
      WriteColourAt(0, ord(ScreenRows)-1, char(7), '  ');
      repeat
        SetHelpTopic('PHONEBOO.HLP', '');
        UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
        WinPArea11 := CentreCol-37;
        WinPArea10 := 78;
        if UserArea2=1 then begin
          FormatHelpListFiles(35);
          ModeArea := 1;
          for CallArea4 := 1 to 4 do begin
            CnstArea4View[CallArea4] := CallArea4+48;
          end;
          SetuArea18 := 21692755;
          ModeArea38 := 19988813;
          UserArea20 := 19267593;
          UserArea21 := 271;
          PbFiArea2 := 'SPDUWOTXFRA'#0#0'LKBCNIMGE';
          move(UserArea16, UserArea18, ord(PbFiArea2Ch));             { Copy the data to the destination. }
          LastKey := PickItem(1, 22, UserArea3, ord(UserArea34), 1, 20, 1);
          if (LastKey>=49) and (LastKey<=52) then begin
            UserProfUpdateUserProf2(LastKey-48);
          end else if (LastKey=331) or ((LastKey=333) or ((LastKey=9) or (LastKey=271))) then begin
            UserArea2 := 2;
          end else if LastKey=305 then begin
            if StarArea11<>0 then begin
              ShowDialogsConfiguration;
            end else if FieldValue13=0 then begin
              TermKeysUpdateTermKeys19('No notefile defined', 1);
            end else if ReportDialogsEditor(PhonArea17+FieldText7+'.NOT') then begin
            end;
          end else if LastKey=294 then begin
            if FieldValue14=0 then begin
              TermKeysUpdateTermKeys19('No capturefile defined for this entry', 1);
            end else if ReportDialogsEditor(SetuArea93+FieldData2+'.CAP') then begin
            end;
          end else if (LastKey<>27) and (LastKey<>339) or ((UserArea3=15) or ((UserArea3=16) or (UserArea3=18))) and (
    LastKey=339) then begin
            case UserArea3 of
              1: begin
                SetuArea12 := GetTermEng3(23, 1, 30, FieldData3);
              end;
              2: begin
                if (FieldValue15=0) and ConfirmChoice('International number', 0, 0) then begin
                  CallArea4 := PbSeArea56;
                  ModemEdUpdateModemEd8(CallArea4);
                  FieldData := GetCountry6(PbSeArea56);
                  if LastKey=13 then begin                            { Check the keyboard input. }
                    FieldData := FieldData+LongStr(CallArea4);
                  end;
                  WinPArea8 := 0;
                  LastKey := 0;
                end;
                SetuArea12 := GetTermEng3(23, 2, 24, FieldData);
                WriteColourAt(23, 2, UserArea33, PadRight(TermKeysGetTermKeys29(FieldData), 24));
              end;
              3: begin
                ShowDialogsDevice(50, FieldValue2);
                { Display the text with its screen attribute. }
                WriteColourAt(23, 3, UserArea33, DeviDialGetError(FieldValue2));
              end;
              4: begin
                SetuArea12 := UserProfGetUser(FieldValue3);
                WriteColourAt(23, 4, UserArea33, PadRight(CnstArea32View[FieldValue3].a, 50));
              end;
              5: begin
                SetDialogsPassword(FieldValue16);
                UserArea7 := 0;
                repeat
                  SetuArea12 := WinPickGetWinPick22(23, 5, UserArea33, char(SetuArea20), 24, FieldData4, SetuArea);
                until (SetuArea12=27) or DialogsAllocBufferPassword(FieldValue16, 24, 1);
                UserArea7 := 1;
                if FieldValue16=0 then begin
                  fillchar(FieldValue16, 25, 0);                      { Initialise the work area. }
                end;
                WriteAt(23, 5, PadRight(TermKeysGetTermKeys28(FieldText2), 24));
              end;
              6: begin
                PbFiArea2 := ZeroPad(FieldWord div 60, 2)+':'+ZeroPad(FieldWord mod 60, 2);
                SetuArea12 := WinPickGetWinPick22(23, 6, UserArea33, char(SetuArea20), 5, PbFiArea2, WinPArea+[58]);
                TermEngUpdateTermEng29(PbFiArea2, FieldWord);
                WriteColourAt(23, 6, UserArea33, ZeroPad(FieldWord div 60, 2)+':'+ZeroPad(FieldWord mod 60, 2));
                if SetuArea12<>27 then begin
                  PbFiArea2 := ZeroPad(FieldWord2 div 60, 2)+':'+ZeroPad(FieldWord2 mod 60, 2);
                  SetuArea12 := WinPickGetWinPick22(31, 6, UserArea33, char(SetuArea20), 5, PbFiArea2, WinPArea+[58]);
                  TermEngUpdateTermEng29(PbFiArea2, FieldWord2);
                  { Display the text with its screen attribute. }
                  WriteColourAt(31, 6, UserArea33, ZeroPad(FieldWord2 div 60, 2)+':'+ZeroPad(FieldWord2 mod 60, 2));
                end;
              end;
              7: begin
                ModemEdUpdateTerminal2(FieldValue4);
                WriteColourAt(23, 7, UserArea33, PadRight(copy(DialogsGetTerminal(CnstArea10View[FieldValue4].a, 0), 1,
  12), 12));
              end;
              8: begin
                ModemEdUpdateDial3(FieldValue5);
                WriteColourAt(23, 8, UserArea33, PadRight(CnstArea13View[FieldValue5], 17)+'('+PadRight(
  TermKeysGetTermKeys29(
    CnstArea12View[FieldValue5].a)+')', 36));
              end;
              9: begin
                ModemEdUpdateDial4(FieldValue6);
                { Display the text with its screen attribute. }
                WriteColourAt(23, 9, UserArea33, PadRight(CnstArea14View[FieldValue6], 17)+'('+PadRight(
  TermKeysGetTermKeys29(
    PbSeArea104View[FieldValue6].a)+')', 36));
              end;
              10: begin
                FieldWord3 := 0;
                FieldWord4 := 0;
                UserArea95 := UserArea33;
                ProcessWindows3(23, 10, 32, 40);
              end;
              11: begin
                UpdateSelect(FieldValue7);
                UserArea95 := UserArea33;
                if FieldValue7=0 then begin
                  WriteAt(23, 11, PadRight('Autologin disabled', 40));
                end else begin
                  WriteAt(23, 11, PadRight(CnstArea71View[FieldValue7], 40));
                end;
                LastKey := 0;                                         { Check the keyboard input. }
              end;
              12: begin
                SetuArea12 := GetTermEng3(23, 12, 40, FieldData5);
              end;
              13: begin
                SetuArea12 := GetTermEng3(23, 13, 40, FieldData6);
              end;
              14: begin
                ModemEdUpdateDownload2(FieldValue8);
                { Display the text with its screen attribute. }
                WriteColourAt(23, 14, UserArea33, PadRight(ModemEdGetModemEd2(FieldValue8), 47));
              end;
              15: begin
                if LastKey=339 then begin
                  FieldValue17 := 0;
                end else begin
                  ModemEdUpdateModemEd21('Keyboards', PhonArea17, 'KBD', 0, FieldValue17);
                end;
                WriteColourAt(23, 15, UserArea33, PadRight(FieldText5, 8));
              end;
              16: begin
                if LastKey=339 then begin                             { Check the keyboard input. }
                  FieldValue18 := 0;
                end else begin
                  TermScrWriteClose(FieldValue18);
                end;
                WriteColourAt(23, 16, UserArea33, PadRight(FieldText6, 8));
              end;
              17: begin
                if FieldValue14=0 then begin
                  FieldData2 := UpdateApmiApmo4(copy(TrimChars(FieldText, SetuArea-[48..57, 65..90, 97..122]), 1, 8));
                end;
                UserArea6 := 1;
                SetuArea12 := WinPickGetWinPick22(23, 17, UserArea33, char(SetuArea20), 8, FieldData2,
  SetuArea-DgroArea121);
                UserArea6 := 0;
              end;
              18: begin
                if StarArea11<>0 then begin
                  ShowDialogsConfiguration;
                end else begin
                  if LastKey=339 then begin                           { Check the keyboard input. }
                    FieldValue13 := 0;
                  end else begin
                    ModemEdUpdateModemEd21('Note files', PhonArea17, 'NOT', 0, FieldValue13);
                  end;
                  WriteColourAt(23, 18, UserArea33, PadRight(FieldText7, 8));
                end;
              end;
              19: begin
                CallArea5 := 0;
                move(FieldValue19, CallArea5, 3);                     { Copy the data to the destination. }
                UpdateCallStat(34, CallArea5);
                move(CallArea5, FieldValue19, 3);
                UpdateCallStat(64, FieldValue20);
                UserProfClearPhone;
              end;
              20: begin
                WriteAt(36, 20, RepeatChar(32, 9));
                SetuArea12 := DrawWinPick6(36, 20, ord(UserArea33), SetuArea20, 8, pointer(99999999), FieldCount);
                WriteAt(36, 20, PadTermEng(FieldCount));
                if SetuArea12<>27 then begin
                  SetuArea12 := DrawWinPick4(64, 20, ord(UserArea33), SetuArea20, 5, 65535, FieldWord5);
                end;
              end;
              21: begin
                SetuArea12 := DrawWinPick6(36, 21, ord(UserArea33), SetuArea20, 8, pointer(99999999), FieldCount2);
                if SetuArea12<>27 then begin
                  SetuArea12 := DrawWinPick6(64, 21, ord(UserArea33), SetuArea20, 8, pointer(99999999), FieldCount3);
                end;
              end;
              22: begin
                SetuArea12 := DrawWinPick7(36, 22, ord(UserArea33), SetuArea20, 8, pointer(99999999), FieldCount4);
                if SetuArea12<>27 then begin
                  SetuArea12 := DrawWinPick7(64, 22, ord(UserArea33), SetuArea20, 8, pointer(99999999), FieldCount5);
                end;
              end;
            end;
            LastKey := 0;                                             { Check the keyboard input. }
          end;
        end else if UserArea2=2 then begin
          for CallArea4 := 1 to 4 do begin
            CnstArea3View[CallArea4] := char(CallArea4+48);
          end;
          ModeArea := 1;
          ModeArea36 := 21823819;
          UserArea20 := 17760265;
          FormatHelpListFiles(36);
          { Check the keyboard input. }
          LastKey := PickItem(15, 4, UserArea4, ord(UserArea34), 51, 65, 1);
          if (LastKey=331) or ((LastKey=333) or ((LastKey=9) or (LastKey=271))) then begin
            UserArea2 := 1;
          end else if LastKey<>27 then begin
            UserProfUpdateUserProf2(UserArea4);
          end;
        end;
      until LastKey=27;
    end;
    LastKey := 0;
    CloseWindow;
  end;
end;


procedure UserProfUpdateUserProf4(Arg10: string);
var
  Num3: word;
  ArgView: byte absolute Arg10;
  Value: byte absolute Num3;

begin
  for Num3 := 1 to PbFiArea3 do begin
    PWord(DialArea27View[Num3])^ := 0;
  end;
  if (ArgView<>0) and GetStrUtil8(SetuArea-[32, 44, 48..57, 59], Arg10) then begin
    Arg10 := UpdateApmiApmo4(Arg10);
    for Num3 := 1 to PbFiArea3 do begin
      { Locate the text in the string. }
      if pos(Arg10, UpdateApmiApmo4(PFields14(DialArea27View[Num3])^.f))<>0 then begin
        PWord(DialArea27View[Num3])^ := 65535;
      end;
    end;
  end else begin
    Arg10 := ReplaceChars(Arg10, [44, 59], 32);
    Num3 := 1;
    repeat
      ImpoArea3 := WordAt(Arg10, Value);
      if (LeadingNumber(ImpoArea3)>0) and (PbFiArea3>=LeadingNumber(ImpoArea3)) then begin
        PWord(DialArea27View[LeadingNumber(ImpoArea3)])^ := 65535;
      end;
      inc(Num3);
    until ImpoArea3Value=0;
  end;
end;


procedure UserProfUpdateUserProf15(Arg10: integer);
var
  Flag: boolean;
  Temp2: TByteArray247;
  Temp3: TByteArray247 absolute Temp2;

  procedure UserProfUpdateUserProf14(Arg12: boolean);
  var
    Idx: integer;
    Temp4: TByteArray1;
    Temp5: TStr20;
    Temp6: shortint;
    Value2: byte absolute Temp5;
    ArgView2: byte absolute Arg12;

    procedure UserProfUpdateUserProf5(Arg13: word; Arg14: word);
    var
      Value3: byte;

    begin
      if Arg14>0 then begin
        if PWord(DialArea27View[Arg14])^<>0 then begin
          PbFiArea2 := FileArea22;
        end else begin
          PbFiArea2 := ' ';
        end;
        PbFiArea2 := PbFiArea2+NumberField(Arg14, 3)+'  '+PadRight(PFields14(DialArea27View[Arg14])^.f, 30)+' ';
        case UserArea26 of
          1: begin
            PbFiArea2 := PbFiArea2+PadRight(TermKeysGetTermKeys29(PFields15(DialArea27View[Arg14])^.f), 25);
            if PFields16(DialArea27View[Arg14])^.f<>0 then begin
              Value3 := byte(DialogsGetDialogs20(char(PFields7(DialArea27View[Arg14])^.f)));
              with PView3(@CnstArea39View[Value3].a)^ do begin
                PbFiArea2 := PbFiArea2+NumberField(PFields10(DialArea27View[Arg14])^.f, 7)+' '+LongStr(word(
  FieldValue21))+'-'+FieldCh+'-'+
    LongStr(word(FieldValue22))+' ';
              end;
              if PFields3(DialArea27View[Arg14])^.f<>0 then begin
                PbFiArea2 := PbFiArea2+'E';
              end else begin
                PbFiArea2 := PbFiArea2+' ';
              end;
              if PFields4(DialArea27View[Arg14])^.f<>0 then begin
                PbFiArea2 := PbFiArea2+'S';
              end else begin
                PbFiArea2 := PbFiArea2+' ';
              end;
              if PFields5(DialArea27View[Arg14])^.f<>0 then begin
                PbFiArea2 := PbFiArea2+' ';
              end else begin
                PbFiArea2 := PbFiArea2+'R';
              end;
            end;
          end;
          2: begin
            PbFiArea2 := PbFiArea2+PFields17(DialArea27View[Arg14])^.f;
          end;
          3: begin
            PbFiArea2 := PbFiArea2+PFields18(DialArea27View[Arg14])^.f;
          end;
          4: begin
            PbFiArea2 := PbFiArea2+PadRight(TermKeysGetTermKeys28(PFields19(DialArea27View[Arg14])^.f), 28)+PadRight(
  ZeroPad(PFields20(
    DialArea27View[Arg14])^.f div 60, 2)+ProtArea22+ZeroPad(PFields20(DialArea27View[Arg14])^.f mod 60, 2), 5)+' - '+
  PadRight(ZeroPad(
    PFields21(DialArea27View[Arg14])^.f div 60, 2)+ProtArea22+ZeroPad(PFields21(DialArea27View[Arg14])^.f mod 60, 2), 5);
          end;
          5: begin
            PbFiArea2 := PbFiArea2+PadRight(StrUtilGetStrUtil50(CnstArea32View[PFields22(DialArea27View[Arg14])^.f].a,
  31), 32);
            if PFields23(DialArea27View[Arg14])^.f<>0 then begin
              PbFiArea2 := PbFiArea2+FileArea22;
            end else begin
              PbFiArea2 := PbFiArea2+' ';
            end;
            PbFiArea2 := PbFiArea2+'   ';
            if PFields24(DialArea27View[Arg14])^.f<>0 then begin
              PbFiArea2 := PbFiArea2+FileArea22;
            end;
          end;
          6: begin
            { Extract the required part of the string. }
            PbFiArea2 := PbFiArea2+PadRight(TermKeysGetTermKeys29(copy(CnstArea12View[PFields25(
  DialArea27View[Arg14])^.f].a, 1, 30)), 31)+TermKeysGetTermKeys29(copy(
    PbSeArea104View[PFields26(DialArea27View[Arg14])^.f].a, 1, 11));
          end;
          7: begin
            if PFields27(DialArea27View[Arg14])^.f=0 then begin
              PbFiArea2 := PbFiArea2+RepeatChar(32, 30);
            end else begin
              DaysToDate(PFields27(DialArea27View[Arg14])^.f, UserArea94);
              PbFiArea2 := PbFiArea2+NumberField(PbFiArea21, 2)+'-'+MonthAbbrevView[PbFiArea20]+'-'+NumberField(
  UserArea94, 2)+'  '+MenuFmtGetMenuFmt10(PFields28(
    DialArea27View[Arg14])^.f)+'  ';
              case KeysArea25-PFields27(DialArea27View[Arg14])^.f of
                0: begin
                  PbFiArea2 := PbFiArea2+'      Today';
                end;
                1: begin
                  PbFiArea2 := PbFiArea2+'  Yesterday';
                end;
              else
                PbFiArea2 := PbFiArea2+'       '+NumberField(KeysArea25-PFields27(DialArea27View[Arg14])^.f, 4);
              end;
            end;
            if PFields29(DialArea27View[Arg14])^.f>0 then begin
              PbFiArea2 := PbFiArea2+'   '+NumberField(PFields29(DialArea27View[Arg14])^.f, 8);
            end;
          end;
          8: begin
            if PFields30(DialArea27View[Arg14])^.f<>nil then begin
              PbFiArea2 := PbFiArea2+PadRight(PadTermEng(longint(PFields30(DialArea27View[Arg14])^.f)), 9);
            end else begin
              PbFiArea2 := PbFiArea2+'         ';
            end;
            PbFiArea2 := PbFiArea2+'  ';
            if PFields31(DialArea27View[Arg14])^.f<>nil then begin
              PbFiArea2 := PbFiArea2+StrUtilDeleteText4(longint(PFields31(DialArea27View[Arg14])^.f));
            end else begin
              PbFiArea2 := PbFiArea2+'        ';
            end;
            PbFiArea2 := PbFiArea2+'   ';
            if PFields32(DialArea27View[Arg14])^.f<>nil then begin
              PbFiArea2 := PbFiArea2+NumberField(longint(PFields32(DialArea27View[Arg14])^.f), 8);
            end else begin
              PbFiArea2 := PbFiArea2+'        ';
            end;
            PbFiArea2 := PbFiArea2+'   ';
            if PFields33(DialArea27View[Arg14])^.f<>nil then begin
              PbFiArea2 := PbFiArea2+NumberField(longint(PFields33(DialArea27View[Arg14])^.f), 8);
            end else begin
              PbFiArea2 := PbFiArea2+'        ';
            end;
          end;
          9: begin
            { Extract the required part of the string. }
            PbFiArea2 := PbFiArea2+copy(DialogsGetTerminal(CnstArea10View[PFields34(DialArea27View[Arg14])^.f].a, 0), 1,
  12)+'   '+DeviDialGetError(PFields7(
    DialArea27View[Arg14])^.f);
          end;
        end;
        UserArea95 := PFields35(DialArea27View[Arg14])^.f;
        if Flag and ((UserArea36<>0) and ((PFields27(DialArea27View[Arg14])^.f+UserArea36<KeysArea25) and (PFields27(
  DialArea27View[Arg14])^.f<>0))) then
    begin
          UserArea95 := char(ord(UserArea95) or 128);
        end;
        WriteAt(1, Arg13+3, PadRight(PbFiArea2, 80));
      end;
    end;


    procedure UserProfUpdateName;

    begin
      UserArea95 := ProtArea15;
      WriteAt(1, 1, UserArea10+RepeatChar(32, 78)+UserArea11);
      PbFiArea2 := ' '+PhonArea2+' ';
      if CallArea10<>0 then begin
        PbFiArea2 := PbFiArea2+'( '+CallArea10View+' ) ';
      end;
      WriteAt((80-ord(PbFiArea2Ch)) shr 1, 1, PbFiArea2);
      PbFiArea2Ch := chr(0);
      WriteAt(1, 2, UserArea10+'  #  Name ');
      case UserArea26 of
        1: begin
          PbFiArea2 := PbFiArea2+'Phone Number                Baud Comm.';
        end;
        2: begin
          PbFiArea2 := PbFiArea2+'Comment 1';
        end;
        3: begin
          PbFiArea2 := PbFiArea2+'Comment 2';
        end;
        4: begin
          PbFiArea2 := PbFiArea2+'Password                    Opening hours';
        end;
        5: begin
          PbFiArea2 := PbFiArea2+'Username to use at login        Cap Note';
        end;
        6: begin
          PbFiArea2 := PbFiArea2+'Prefix                         Suffix';
        end;
        7: begin
          PbFiArea2 := PbFiArea2+'   Last called        Days ago   Connects';
        end;
        8: begin
          PbFiArea2 := PbFiArea2+'Time used     '+StrUtilCopyData(CallArea17, 5)+'  Downloads    Uploads';
        end;
        9: begin
          PbFiArea2 := PbFiArea2+'Terminal       Device';
        end;
      end;
      WriteAt(38, 2, PadRight(PbFiArea2, 42)+UserArea11);
      WriteAt(28, 2, '°°°°°°°°° ');
      UserArea95 := ProtArea16;
      WriteAt(UserArea26+27, 2, #29);
    end;


    procedure UserProfUpdateUserProf6;

    begin
      UserArea95 := ProtArea15;
      WriteAt(12, 2, '°°°°°°°°°°°°°°° ');
      Idx := 1;
      if PbFiArea3>0 then begin
        CallArea5 := UserArea24;
        CallArea6 := PbFiArea3;
        CallArea5 := CallArea5*100 div CallArea6;
        CallArea6 := CallArea5*15 div 100;
        Idx := CallArea6Index;
        if Idx<1 then begin
          Idx := 1;
        end;
        if Idx>15 then begin
          Idx := 15;
        end;
      end;
      if PbFiArea3=1 then begin
        Idx := 1;
      end;
      if UserArea24=1 then begin
        Idx := 1;
      end;
      UserArea95 := ProtArea16;
      WriteAt(Idx+11, 2, #18);
    end;


    procedure UserProfUpdateUserProf7;

    begin
      ColourRect(1, UserArea25+3, 80, UserArea25+3, ProtArea17);
    end;


    procedure UserProfUpdateUserProf8;

    begin
      UserProfUpdateUserProf5(UserArea25, UserArea24);
    end;


    procedure UserProfUpdateUserProf9;

    begin
      if UserArea25>1 then begin
        UserProfUpdateUserProf8;
        dec(UserArea25);
        dec(UserArea24);
        UserProfUpdateUserProf7;
      end else if UserArea24>1 then begin
        UserProfUpdateUserProf8;
        DispatchWindows(2, 1, 4, 80, ord(ScreenRows)-3, 1, ord(ProtArea16));
        dec(UserArea24);
        UserProfUpdateUserProf5(UserArea25, UserArea24);
        UserProfUpdateUserProf7;
      end;
    end;


    procedure UserProfUpdateUserProf10;

    begin
      if UserArea24<PbFiArea3 then begin
        if UserArea25<Temp6 then begin
          UserProfUpdateUserProf8;
          inc(UserArea25);
          inc(UserArea24);
          UserProfUpdateUserProf7;
        end else begin
          UserProfUpdateUserProf8;
          DispatchWindows(1, 1, 4, 80, ord(ScreenRows)-3, 1, ord(ProtArea16));
          inc(UserArea24);
          UserProfUpdateUserProf5(UserArea25, UserArea24);
          UserProfUpdateUserProf7;
        end;
      end;
    end;


    procedure UserProfUpdateUserProf11;
    var
      Idx2: integer;

    begin
      if UserArea24>PbFiArea3 then begin
        UserArea24 := PbFiArea3;
      end;
      if UserArea24<1 then begin
        UserArea24 := 1;
      end;
      if UserArea25>UserArea24 then begin
        UserArea25 := UserArea24View;
      end else if UserArea25>Temp6 then begin
        UserArea25 := Temp6;
      end;
      if UserArea25<1 then begin
        UserArea25 := 1;
      end;
      if PbFiArea3=0 then begin
        WindowsUpdateWindows43(char(1), char(4), char(80), char(Temp6+3), ProtArea16, 32);
      end else begin
        for Idx2 := 1 to Temp6 do begin
          if UserArea24-UserArea25+Idx2<=PbFiArea3 then begin
            UserProfUpdateUserProf5(Idx2, UserArea24-UserArea25+Idx2);
          end else begin
            WindowsUpdateWindows43(char(1), char(Idx2+3), char(80), char(Idx2+3), ProtArea16, 32);
          end;
        end;
      end;
      UserProfUpdateUserProf7;
      UserProfUpdateUserProf6;
    end;


    procedure UserProfUpdateUserProf12;

    begin
      if UserArea24>1 then begin
        if Temp6<UserArea24 then begin
          dec(UserArea24, Temp6);
        end else begin
          UserArea24 := 1;
        end;
        UserArea25 := 1;
        UserProfUpdateUserProf11;
      end;
    end;


    procedure UserProfUpdateUserProf13;

    begin
      if UserArea24<PbFiArea3 then begin
        inc(UserArea24, Temp6);
        if UserArea24>PbFiArea3 then begin
          UserArea24 := PbFiArea3;
        end;
        if Temp6<PbFiArea3 then begin
          UserArea25 := Temp6;
        end else begin
          UserArea25 := PbFiArea3View;
        end;
        UserProfUpdateUserProf11;
      end;
    end;


    function UserProfGetDial(Arg15: byte; Arg14: string): boolean;
    var
      ArgView3: byte absolute Arg14;

    begin
      UserProfGetDial := false;
      WinPArea8 := 0;
      { Check the keyboard input. }
      LastKey := TermKeysGetTermKeys30(ArgView3, 'Quick dialing, enter numbers/keyword to dial', 60, SetuArea);
      if LastKey=27 then begin
        ArgView3 := 0;
      end;
      LastKey := 0;
      if ArgView3<>0 then begin
        if (UserArea35<>0) and ((ScreenRows='+') or (ScreenRows='2')) then begin
          WindowsUpdateWindows41;
          DialogsUpdateDialogs17;
          TermEngGetTermEng11(DialArea20, DialArea21);
        end;
        UserProfUpdateUserProf4(Arg14);
        if Arg15<>0 then begin
          CloseWindow;
        end;
        DialerUpdateDialer5(1);
        UserProfGetDial := true;
      end;
    end;


    procedure UserProfWriteEntry;

    begin
      if (PbFiArea3>0) and (UserArea24<=PbFiArea3) then begin
        FidoArea9 := true;
        if (PFields11(DialArea27View[UserArea24])^.f<>0) or (PFields16(DialArea27View[UserArea24])^.f<>0) then begin
          FidoArea9 := ConfirmChoice('Delete entry ?', 0, 1);
        end;
        if FidoArea9 then begin
          UserProfUpdateUserProf(UserArea24);
          if UserArea24=FileArea15 then begin
            FileArea15 := -1;
          end else if (FileArea15>0) and (UserArea24<FileArea15) then begin
            dec(FileArea15);
          end;
        end;
      end;
    end;


  begin
    inc(UserArea);
    if (SetuArea55<>0) and UserProfGetDial(0, '') then begin
      exit;
    end;
    { Save the screen for the dialogue. }
    OpenWindow(1, 1, ScreenCols, ScreenRows, UserArea31, UserArea32, 0, 0, HostArea11, '');
    if (UserArea35<>0) and (ScreenRows=#25) then begin
      WindowsUpdateWindows42;
    end;
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), ScreenRows, ProtArea16, ProtArea16, 0, 0, char(0), '');
    RunWindows4;
    WinPArea9 := true;
    UserProfUpdateName;
    UserProfUpdateUserProf6;
    UserArea95 := ProtArea15;
    WriteAt(1, 3, 'Û'+RepeatChar(220, 78)+'Û');
    WriteAt(1, ord(ScreenRows)-1-1, 'Û'+RepeatChar(223, 78)+'Û');
    FileArea14 := char(ord(ReadCellAttr(1, 1)) xor 8);
    PbFiArea2 := '^'+LongStr(word(ord(FileArea14)));
    ImpoArea3 := '^'+LongStr(word(ord(ProtArea15)));
    WriteAt(1, ord(ScreenRows)-1, UserArea10+RepeatChar(32, 78)+UserArea11);
    WindowsCopyText(3, ord(ScreenRows)-1, PbFiArea2+#24#25#27#26+ImpoArea3+'  '+PbFiArea2+'Ins'+ImpoArea3+'/'+PbFiArea2+
  'Del'+ImpoArea3+'  '+PbFiArea2+
    'A'+ImpoArea3+'dd  '+PbFiArea2+'E'+ImpoArea3+'dit/View  '+PbFiArea2+'D'+ImpoArea3+'ial  '+PbFiArea2+'M'+ImpoArea3+
  'anual  '+PbFiArea2+'F'+
    ImpoArea3+'ind    Tagging: '+PbFiArea2+'Space'+ImpoArea3+', '+PbFiArea2+'+-*'+ImpoArea3+' All');
    WriteAt(1, ord(ScreenRows), UserArea10+RepeatChar(32, 78)+UserArea11);
    WindowsCopyText(3, ord(ScreenRows), PbFiArea2+'S'+ImpoArea3+'ort '+PbFiArea2+'I'+ImpoArea3+'mport '+PbFiArea2+'P'+
  ImpoArea3+'honebook '+PbFiArea2+
    'O'+ImpoArea3+'ther'+' '+PbFiArea2+'G'+ImpoArea3+'lobal Sa'+PbFiArea2+'v'+ImpoArea3+'e Voiceca'+PbFiArea2+'l'+
  ImpoArea3+'l '+PbFiArea2+
    'C'+ImpoArea3+'opy'+' Cap'+PbFiArea2+'t'+ImpoArea3+'ure '+PbFiArea2+'N'+ImpoArea3+'ote'+' '+PbFiArea2+'W'+ImpoArea3+
  'arndays');
    Temp6 := ord(ScreenRows)-6;                                       { Allow for the current screen height. }
    if UserArea25>Temp6 then begin
      UserArea25 := Temp6;
    end;
    UserProfUpdateUserProf11;
    repeat
      SetHelpTopic('PHONEBOO.HLP', '');
      UserProfUpdateUserProf6;
      UpdateOpCrt5(7, UserArea25+3);
      StartClock(6);
      if DialArea2<>0 then begin
        UpdateMouseDrv;
      end;
      while not GetMouseDrv3 and ((HostArea4=0) and not GetScreSave) do begin
        if (EngArea49>0) and (EngArea49<ElapsedSecs(6)) then begin
          TermScrUpdateTermScr15(1, 1, 1);
        end;
        if (ScrArea14>0) and (ScrArea14<ElapsedSecs(6)) then begin
          HostArea4 := 250;
        end;
        TaskEnvUpdateTaskEnv5;
      end;
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;                               { Check the keyboard input. }
      end else if GetMouseDrv then begin
        LastKey := GetMouseDrv2;
      end;
      if LastKey=60928 then begin
        LastKey := 27;
      end;
      UpdateMouseDrv2;
      case LastKey of
        315: begin
          SetupIntlUpdateSetupIntl15;
        end;
        61184: begin
          if (UserArea22=#2) and ((ord(SetuArea19)>=CentreCol-12) and (ord(SetuArea19)<=CentreCol-4)) then begin
            UserArea26 := ord(SetuArea19)-(CentreCol-13);
            UserProfUpdateName;
            UserProfUpdateUserProf11;
          end else if (UserArea22=#2) and ((ord(SetuArea19)>=CentreCol-28) and (ord(SetuArea19)<=CentreCol-14)) then begin
            CallArea4 := ord(SetuArea19)-(CentreCol-29);
            if CallArea4<>Idx then begin
              if CallArea4<=Idx then begin
                UserProfUpdateUserProf12;
              end else begin
                UserProfUpdateUserProf13;
              end;
              UserProfUpdateUserProf11;
            end;
          end else if UserArea22>#3 then begin
            dec(UserArea22, 3);
            if (ord(UserArea22)<=PbFiArea3) and (ord(UserArea22)<=Temp6) then begin
              if ord(UserArea22)<UserArea25 then begin
                dec(UserArea24, UserArea25-ord(UserArea22));
                dec(UserArea25, UserArea25-ord(UserArea22));
              end else if ord(UserArea22)>UserArea25 then begin
                inc(UserArea24, ord(UserArea22)-UserArea25);
                inc(UserArea25, ord(UserArea22)-UserArea25);
              end;
              LastKey := 13;                                          { Check the keyboard input. }
            end;
          end;
        end;
        328: begin
          UserProfUpdateUserProf9;
        end;
        336: begin
          UserProfUpdateUserProf10;
        end;
        329: begin
          UserProfUpdateUserProf12;
        end;
        337: begin
          UserProfUpdateUserProf13;
        end;
        331: begin
          dec(UserArea26);
          if UserArea26<1 then begin
            UserArea26 := 9;
          end;
          UserProfUpdateName;
          UserProfUpdateUserProf11;
        end;
        333: begin
          inc(UserArea26);
          if UserArea26>9 then begin
            UserArea26 := 1;
          end;
          UserProfUpdateName;
          UserProfUpdateUserProf11;
        end;
        327: begin
          if UserArea24>1 then begin
            UserArea24 := 1;
            UserArea25 := 1;
            UserProfUpdateUserProf11;
          end else begin
            UserArea26 := 1;
            UserProfUpdateName;
            UserProfUpdateUserProf11;
          end;
        end;
        335: begin
          if UserArea24<PbFiArea3 then begin
            if Temp6<PbFiArea3 then begin
              UserArea25 := Temp6;
            end else begin
              UserArea25 := PbFiArea3View;
            end;
            UserArea24 := PbFiArea3;
            UserProfUpdateUserProf11;
          end else begin
            UserArea26 := 9;
            UserProfUpdateName;
            UserProfUpdateUserProf11;
          end;
        end;
        32: begin
          if PbFiArea3>0 then begin
            PWord(DialArea27View[UserArea24])^ := not PWord(DialArea27View[UserArea24])^;
            UserProfUpdateUserProf5(UserArea25, UserArea24);
            UserProfUpdateUserProf7;
            if FileArea23<>0 then begin
              UserProfUpdateUserProf10;
            end;
          end;
        end;
        42: begin
          for CallArea4 := 1 to PbFiArea3 do begin
            if PWord(DialArea27View[CallArea4])^=0 then begin
              PWord(DialArea27View[CallArea4])^ := 65535;
            end else begin
              PWord(DialArea27View[CallArea4])^ := 0;
            end;
          end;
          UserProfUpdateUserProf11;
        end;
        43: begin
          for CallArea4 := 1 to PbFiArea3 do begin
            if PWord(DialArea27View[CallArea4])^=0 then begin
              PWord(DialArea27View[CallArea4])^ := 65535;
            end;
          end;
          UserProfUpdateUserProf11;
        end;
        45: begin
          for CallArea4 := 1 to PbFiArea3 do begin
            PWord(DialArea27View[CallArea4])^ := 0;
          end;
          UserProfUpdateUserProf11;
        end;
        48..57: begin
          if (PbFiArea3>0) and UserProfGetDial(1, LastKeyCh) then begin
            exit;
          end;
        end;
        65, 97: begin
          if TermKeysGetTermKeys22(2) and (PbFiArea3<500) then begin
            inc(PbFiArea3);
            getmem(DialArea27View[PbFiArea3], 249);                   { Allocate the work area. }
            PbFilesClearPbFiles(PFields36(DialArea27View[PbFiArea3])^.f);
            PWord(DialArea27View[PbFiArea3])^ := 0;
            if PbFiArea3>1 then begin
              PFields6(DialArea27View[PbFiArea3])^.f := PFields6(DialArea27View[PbFiArea3-1])^.f;
            end;
            CallArea15 := PbFiArea3;
            UserProfUpdateUserProf11;
          end;
        end;
        338: begin
          if TermKeysGetTermKeys22(2) and (PbFiArea3<500) then begin
            PbFilesClearPbFiles(Temp2);
            UpdateUserProf(UserArea24, Temp3);
            if UserArea24>1 then begin
              PFields6(DialArea27View[UserArea24])^.f := PFields6(DialArea27View[UserArea24-1])^.f;
            end;
            PWord(DialArea27View[UserArea24])^ := 0;
            UserProfUpdateUserProf11;
          end;
        end;
        339: begin
          if TermKeysGetTermKeys22(2) and (PbFiArea3>0) then begin
            IemsArea2 := 0;
            for CallArea4 := 1 to PbFiArea3 do begin
              if PWord(DialArea27View[CallArea4])^<>0 then begin
                inc(IemsArea2);
              end;
            end;
            if IemsArea2>0 then begin
              CallArea4 := ord(ShowDialogs2('WARNING '+LongStr(IemsArea2)+' entries has been tagged',
    'Delete all tagged entries', 'Delete this entry only', 'Skip', 3, 3));
              if CallArea4=1 then begin
                if ConfirmChoice('Are you sure to delete ALL '+LongStr(IemsArea2)+' entries', 0, 0) then begin
                  for CallArea4 := PbFiArea3 downto 1 do begin
                    if PWord(DialArea27View[CallArea4])^<>0 then begin
                      UserProfUpdateUserProf(CallArea4);
                    end;
                  end;
                  FileArea15 := -1;
                end;
              end else if CallArea4=2 then begin
                UserProfWriteEntry;
              end;
            end else begin
              UserProfWriteEntry;
            end;
            CallArea15 := PbFiArea3;
            CallArea14 := 1;
            UserProfUpdateUserProf11;
          end;
        end;
        83, 115: begin
          if TermKeysGetTermKeys22(2) and (PbFiArea3>0) then begin
            ShowPhoneSrtMenu;
            UserProfUpdateUserProf11;
          end;
        end;
        86, 118: begin
          if PhoneUIClearSave(1) then begin
            TermKeysUpdateTermKeys19('Phonebook saved', 1);
          end;
        end;
        79, 111: begin
          CallStatUpdateCallStat4;
          UserProfUpdateName;
        end;
        71, 103: begin
          if TermKeysGetTermKeys22(2) and (PbFiArea3>0) then begin
            UpdateClear;
            UserProfUpdateUserProf11;
          end;
        end;
        73, 105: begin
          if TermKeysGetTermKeys22(2) then begin
            PbFilesUpdatePbFiles2;
            UserProfUpdateUserProf11;
            UserProfUpdateName;
          end;
        end;
        69, 101: begin
          if PbFiArea3>0 then begin
            UserProfUpdateUserProf3(UserArea24, 0);
            UserProfUpdateUserProf11;
          end;
        end;
        67, 99: begin
          if TermKeysGetTermKeys22(2) and (PbFiArea3>0) then begin
            WriteCopy;
            UserProfUpdateUserProf11;
            UserProfUpdateName;
          end;
        end;
        70, 102: begin
          if PbFiArea3>0 then begin
            CallArea4 := 1;
            ImpoArea := EngArea4;
            EngArea4 := false;
            Value2 := 0;
            LastKey := 0;                                             { Check the keyboard input. }
            repeat
              OpenWindow(CentreCol-12, 10, char(CentreCol+12), char(12), ProtArea11, ProtArea11, 3, 1, ScrArea13,
  ' Speed search ');
              WriteColourAt(3, 2, ProtArea11, ' Ctrl-Enter = Next ');
              RunWindows3;
              UserArea95 := ProtArea12;
              ProcessWindows3(2, 1, 32, 20);
              UpdateOpCrt5(2, 1);
              write(StdOutput, Temp5);
              LastKey := ScreSaveGetScreSave;
              if LastKey=10 then begin                                { Check the keyboard input. }
                inc(CallArea4);
              end else if LastKey>255 then begin
              end else if (LastKey=8) and (Value2<>0) then begin
                delete(Temp5, Value2, 1);
                CallArea4 := 1;
              end else if (Value2<21) and (LastKey>31) then begin
                Temp5 := Temp5+LastKeyCh;
                CallArea4 := 1;
              end;
              Temp5 := UpdateApmiApmo4(Temp5);
              CloseWindow;
              RunWindows4;
              if Value2<>0 then begin
                FidoArea9 := false;
                while (CallArea4<=PbFiArea3) and not FidoArea9 do begin
                  { Locate the text in the string. }
                  if (pos(Temp5, UpdateApmiApmo4(PFields36(DialArea27View[CallArea4])^.f))<>0) or ((pos(Temp5,
  UpdateApmiApmo4(PFields37(
    DialArea27View[CallArea4])^.f))<>0) or ((pos(Temp5, UpdateApmiApmo4(PFields38(DialArea27View[CallArea4])^.f))<>0) or (
  (pos(Temp5, UpdateApmiApmo4(
    PFields39(DialArea27View[CallArea4])^.f))<>0) or (pos(Temp5, UpdateApmiApmo4(PFields40(
  DialArea27View[CallArea4])^.f))<>0)))) then begin
                    FidoArea9 := true;
                  end else begin
                    inc(CallArea4);
                  end;
                end;
                if FidoArea9 then begin
                  UserArea24 := CallArea4;
                  if Temp6>=PbFiArea3 then begin
                    UserArea25 := UserArea24View;
                  end else if PbFiArea3-UserArea24>=Temp6 then begin
                    UserArea25 := 1;
                  end else begin
                    UserArea25 := Temp6-(PbFiArea3-UserArea24);
                  end;
                  UserProfUpdateUserProf11;
                  UserProfUpdateUserProf6;
                end;
              end;
            { Check the keyboard input. }
            until (LastKey=13) or ((LastKey=27) or ((LastKey=328) or ((LastKey=336) or (Value2=0))));
            if LastKey<>13 then begin
              LastKey := 0;
            end;
            EngArea4 := ImpoArea;
          end;
        end;
        77, 109: begin
          if TermKeysGetTermKeys22(2) then begin
            LastKey := 4096;
          end;
        end;
        80, 112: begin
          if TermKeysGetTermKeys22(2) then begin
            FidoArea9 := false;
            if FileArea15<>(-1) then begin
              FidoArea9 := ConfirmChoice('You are still online a system in this phonebook, assume hangup ?', 0, 0);
              if FidoArea9 then begin
                ReportDialogsCarrier(nil);
                FidoArea9 := true;
              end;
            end else begin
              FidoArea9 := true;
            end;
            if FidoArea9 then begin
              SetHelpTopic('PHONEBOO.HLP', '^hP^n');                  { Select help for this screen. }
              UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
              PbFiArea2 := PhonArea2;
              ModemEdUpdateModemEd9(PbFiArea2);
              if PbFiArea2<>PhonArea2 then begin
                if CnstArea91View[ord(ExtPArea27)].a<>PbFiArea2 then begin
                  FidoArea9 := true;
                  if SetuArea52<>0 then begin
                    FidoArea9 := ConfirmChoice('Use as default book for '+CnstAreaView[ord(ExtPArea27)].a, 0, 0);
                  end;
                  if FidoArea9 then begin
                    CnstArea91View[ord(ExtPArea27)].a := PbFiArea2;
                  end;
                end;
                if FidoArea8<>0 then begin
                  PhoneUIClearSave(0);
                end;
                PhonArea2 := PbFiArea2;
                PhoneUISetSize;
                if FidoArea8<>0 then begin
                  UserProfUpdateName;
                  UserProfUpdateUserProf11;
                end else begin
                  LastKey := 65520;                                   { Check the keyboard input. }
                end;
              end;
            end;
          end;
        end;
        84, 116, 294: begin
          if PbFiArea3>0 then begin
            if PFields23(DialArea27View[UserArea24])^.f=0 then begin
              TermKeysUpdateTermKeys19('No capturefile defined for this entry', 1);
            end else begin
              PbFiArea2 := SetuArea93+PFields43(DialArea27View[UserArea24])^.f+'.CAP';
              if ReportDialogsEditor(PbFiArea2) and ConfirmChoice('Delete '+FaxTablGetFaxTabl2(PbFiArea2), 0, 0) then
  begin
                SetFaxTabl(PbFiArea2);
              end;
            end;
          end;
        end;
        78, 110, 305: begin
          if StarArea11<>0 then begin
            ShowDialogsConfiguration;
          end else if PbFiArea3>0 then begin
            if PFields24(DialArea27View[UserArea24])^.f=0 then begin
              TermKeysUpdateTermKeys19('No notefile defined for this entry', 1);
            end else if ReportDialogsEditor(PhonArea17+PFields44(DialArea27View[UserArea24])^.f+'.NOT') then begin
            end;
          end;
        end;
        292: begin
          TermKeysUpdateDirectory(SetuArea94, SwapMode);
        end;
        119, 87: begin
          Flag := not Flag;
          UserProfUpdateUserProf11;
          if Flag and (UserArea36>0) then begin
            TermKeysUpdateTermKeys20('Flashing entries has not been called in '+LongStr(UserArea36)+' days', 30, 1);
          end;
        end;
        301: begin
          ConfirmTermEng;
        end;
      end;
    { Check the keyboard input. }
    until ((LastKeyCh in [#13, #27, 'D', 'L', 'd', 'l']) and (UserArea5=0) or ((LastKey=65520) or (LastKey=4096))) and (
    PbFiArea3>0) or ((LastKey=27) and (PbFiArea3=0) or ((LastKey=65535) or (HostArea4<>0)));
    CloseWindow;
    if (UserArea35<>0) and ((ScreenRows='+') or (ScreenRows='2')) then begin
      WindowsUpdateWindows41;
      DialogsUpdateDialogs17;
      TermEngGetTermEng11(DialArea20, DialArea21);
    end;
    CloseWindow;
    if (ArgView2<>0) or (LastKey=4096) then begin
      if (LastKeyCh in [#13, 'D', 'd']) and ((UserArea5=0) and (PbFiArea3>0)) then begin
        DialerUpdateDialer5(1);
      end else if (LastKey<>27) and (DialArea24 or GetApCom3(longint(EngArea8))) then begin
        TermKeysUpdateTermKeys19('You are allready online, hangup first', 1);
      end else if LastKey=4096 then begin
        DialerFindFileNumber(ArgView2);
      end else if (LastKeyCh in ['L', 'l']) and ((UserArea5=0) and (PbFiArea3>0)) then begin
        ShowDialerCall(1);
      end;
    end else if LastKey<>27 then begin
      TermKeysUpdateTermKeys19('You cannot call from here', 1);
    end;
  end;


begin
  if FidoArea8=0 then begin
    PhoneUISetSize;
  end;
  if FidoArea8<>0 then begin
    if maxavail<16384 then begin                                      { Check the largest free heap block. }
      TermKeysUpdateTermKeys19('Not enough memory', 1);
    end else begin
      if Arg10<0 then begin
        Flag := false;
        repeat
          UserProfUpdateUserProf14(Arg10<>(-2));
          if (EngArea24=#5) and (LastKey=4095) then begin
            StartClock(6);
            while TermEngGetTermEng9(InfoArea4) and (ElapsedSecs(6)<=1) do begin
            end;
          end;
        until LastKey<>4095;                                          { Check the keyboard input. }
        if (UserArea>189) and ((DgroArea8<>0) and (ElapsedSecs(1)>30)) then begin
          TermKeysUpdateTermKeys14;
        end;
      end else if PbFiArea3>0 then begin
        if Arg10<=PbFiArea3 then begin
          UserArea24 := Arg10;
        end;
        DialerUpdateDialer5(1);
      end;
      EngArea34 := 0;
      StartClock(6);                                                  { Mark the start of the interval. }
    end;
  end;
end;

end.
