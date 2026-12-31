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

{ Update UserArea76, CallArea4, FileArea19 and call OpenWindow. }
function UserProfGetUser(var Arg10): word;

begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-32, 3, char(CentreCol+32), char(16), UserArea26, UserArea28, 3, 2, UserArea27,
  ' Select user profile to use at login ');
  WriteColourAt(54, 13, UserArea26, HostArea4+' E Edit '+HostArea3);
  ColourRect(55, 13, 62, 13, ord(UserArea27));
  UserArea76 := UserArea28;
  for CallArea4 := 1 to 12 do begin
    WriteAt(2, ord(CallArea4Ch), 'User '+NumberField(CallArea4, 2));
  end;
  UserArea76 := SetuArea17;
  for CallArea4 := 1 to 12 do begin
    WriteAt(13, ord(CallArea4Ch), CnstArea32View[CallArea4].a);
  end;
  FileArea19 := char(Arg10);
  repeat
    ModeArea := 1;
    ModeArea35 := 2097221;
    SetHelpTopic('USERSSET.HLP', '');                                 { Select help for this screen. }
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(1, 12, FileArea19, ord(ModeArea38), 1, 9, 0);
    if LastKey=13 then begin
      char(Arg10) := FileArea19;
    end else if (LastKey=69) or (LastKey=32) then begin
      LastKey := WinPickGetWinPick22(13, ord(FileArea19), SetuArea17, char(SetuArea18), 50, CnstArea32View[ord(
  FileArea19)].a, SetuArea);
      CnstArea32View[ord(FileArea19)].a := TrimRight(CnstArea32View[ord(FileArea19)].a);
      LastKey := 0;
    end;
  until (LastKey=27) or (LastKey=13);                                 { Check the keyboard input. }
  CloseWindow;
  UserProfGetUser := LastKey;
  LastKey := 0;
end;


{ Call getmem and PWord. }
procedure UpdateUserProf(Arg9: word; Arg10: TByteArray247);
var
  Num: word;
  ArgView: TByteArray247 absolute Arg10;

begin
  if PbFiArea3<500 then begin
    if (FileArea20>0) and (Arg9<=FileArea20) then begin
      inc(FileArea20);
    end;
    if Arg9>PbFiArea3+1 then begin
      Arg9 := PbFiArea3+1;
    end;
    if Arg9=0 then begin
      Arg9 := 1;
    end;
    inc(PbFiArea3);
    getmem(FidoArea32View[PbFiArea3], 249);                           { Allocate the work area. }
    PWord(FidoArea32View[PbFiArea3])^ := 0;
    for Num := PbFiArea3-1 downto Arg9 do begin
      PByteArray249(FidoArea32View[Num+1])^ := PByteArray249(FidoArea32View[Num])^;
    end;
    PFields2(FidoArea32View[Arg9])^.f := ArgView;
    inc(CallArea15);
  end;
end;


{ Call PByteArray249 and freemem. }
procedure UserProfUpdateUserProf(Arg10: word);
var
  Num2: word;

begin
  for Num2 := Arg10 to PbFiArea3-1 do begin
    PByteArray249(FidoArea32View[Num2])^ := PByteArray249(FidoArea32View[Num2+1])^;
  end;
  freemem(FidoArea32View[PbFiArea3], 249);                            { Return the work area to the heap. }
  dec(PbFiArea3);
end;


{ Fill the buffer at FieldValue16. }
procedure UserProfUpdateUserProf3(Arg11: word; Arg10: byte);
var
  Flag: byte;  { byte for UserProfUpdateUserProf3 }

  { Dispatch on Arg12 and call ToggleOnOff, PutCellAttr. }
  procedure UserProfUpdateUserProf2(Arg12: byte);

  begin
    UserArea76 := SetuArea17;
    case Arg12 of
      1: begin
        ToggleOnOff(70, 15, PFields3(FidoArea32View[Arg11])^.f);
      end;
      2: begin
        ToggleOnOff(70, 16, PFields4(FidoArea32View[Arg11])^.f);
      end;
      3: begin
        ToggleOnOff(70, 17, PFields5(FidoArea32View[Arg11])^.f);
      end;
      4: begin
        UserArea12 := WinPickGetWinPick24(53, 3, ord(UserArea26), UserArea28, ord(UserArea27), PFields6(
  FidoArea32View[Arg11])^.f);
        PutCellAttr(70, 18, char(PFields6(FidoArea32View[Arg11])^.f));
      end;
    end;
    LastKey := 0;                                                     { Check the keyboard input. }
  end;


  { Fill the buffer at FieldValue16. }
  procedure UserProfClearPhone;
  var
    Total: longint;  { argument to LongStr }
    Temp: TByteArray4;  { temp }

  begin
    Flag := byte(DialogsGetDialogs20(char(PFields7(FidoArea32View[Arg11])^.f)));
    Total := 0;
    move(PFields8(FidoArea32View[Arg11])^.f, Total, 3);               { Copy the data to the destination. }
    with PView(@CnstArea39View[Flag].a)^ do begin
    end;
    WriteColourAt(34, 19, SetuArea17, LongStr(Total)+'     ');
    WriteAt(64, 19, LongStr(PFields10(FidoArea32View[Arg11])^.f)+'      ');
  end;


begin
  if TermKeysGetTermKeys22(2) then begin
    WinPArea12 := true;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), ScreenRows, UserArea26, UserArea28, 3, 0, UserArea27,
  ' View/Edit phone entry ');
    UserArea76 := UserArea26;
    WriteAt(0, ord(ScreenRows)-1-1, WindArea16+RepeatChar(WindArea13, 78)+WindArea17);
    if ScreenRows>#25 then begin
      WriteAt(0, 23, HostArea3+RepeatChar(WindArea13, 78)+HostArea4);
    end;
    WriteAt(21, 0, ModeArea2);
    ProcessWindows(21, 1, 21, 22, 179);
    WriteAt(21, 23, ModeArea3);
    WriteAt(0, ord(ScreenRows)-1, RepeatChar(32, 80));
    UserArea76 := UserArea28;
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
    ColourRect(49, 15, 49, 18, ord(ModeArea37));
    UserArea76 := SetuArea17;
    with PView2(@PFields11(FidoArea32View[Arg11])^.f)^ do begin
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
      WriteAt(23, 9, PadRight(CnstArea14View[FieldValue6], 17)+'('+TermKeysGetTermKeys29(PbSeArea106View[FieldValue6].a)+
  ')');
      if FieldWord3<>0 then begin
        DaysToDate(FieldWord3, UserArea75);
        WriteAt(23, 10, NumberField(PbFiArea20, 2)+'-'+MonthAbbrevView[PbFiArea19]+'-'+LongStr(UserArea75)+'  '+
  MenuFmtGetMenuFmt10(FieldWord4)+
    ' ('+LongStr(KeysArea23-FieldWord3)+' days ago)');
      end;
      if FieldValue7=0 then begin
        WriteAt(23, 11, 'Autologin disabled');
      end else begin
        WriteAt(23, 11, CnstArea69View[FieldValue7]);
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
        ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
        WinPArea14 := CentreCol-37;
        WinPArea13 := 78;
        if UserArea2=1 then begin
          FormatHelpListFiles(35);
          ModeArea := 1;
          for CallArea4 := 1 to 4 do begin
            CnstArea4View[CallArea4] := CallArea4+48;
          end;
          SetuArea16 := 21692755;
          ModeArea36 := 19988813;
          UserArea16 := 19267593;
          UserArea17 := 271;
          PbFiArea2 := 'SPDUWOTXFRA'#0#0'LKBCNIMGE';
          move(HostArea11, HostArea27, ord(PbFiArea2Ch));             { Copy the data to the destination. }
          LastKey := PickItem(1, 22, UserArea3, ord(ModeArea38), 1, 20, 1);
          if (LastKey>=49) and (LastKey<=52) then begin
            UserProfUpdateUserProf2(LastKey-48);
          end else if (LastKey=331) or ((LastKey=333) or ((LastKey=9) or (LastKey=271))) then begin
            UserArea2 := 2;
          end else if LastKey=305 then begin
            if StarArea12<>0 then begin
              ShowDialogsConfiguration;
            end else if FieldValue13=0 then begin
              TermKeysUpdateTermKeys19('No notefile defined', 1);
            end else if ReportDialogsEditor(PhonArea16+FieldText7+'.NOT') then begin
            end;
          end else if LastKey=294 then begin
            if FieldValue14=0 then begin
              TermKeysUpdateTermKeys19('No capturefile defined for this entry', 1);
            end else if ReportDialogsEditor(SetuArea91+FieldData2+'.CAP') then begin
            end;
          end else if (LastKey<>27) and (LastKey<>339) or ((UserArea3=15) or ((UserArea3=16) or (UserArea3=18))) and (
    LastKey=339) then begin
            case UserArea3 of
              1: begin
                UserArea12 := GetTermEng3(23, 1, 30, FieldData3);
              end;
              2: begin
                if (FieldValue15=0) and ConfirmChoice('International number', 0, 0) then begin
                  CallArea4 := PbSeArea57;
                  ModemEdUpdateModemEd8(CallArea4);
                  FieldData := GetCountry6(PbSeArea57);
                  if LastKey=13 then begin                            { Check the keyboard input. }
                    FieldData := FieldData+LongStr(CallArea4);
                  end;
                  WinPArea11 := 0;
                  LastKey := 0;
                end;
                UserArea12 := GetTermEng3(23, 2, 24, FieldData);
                WriteColourAt(23, 2, SetuArea17, PadRight(TermKeysGetTermKeys29(FieldData), 24));
              end;
              3: begin
                ShowDialogsDevice(50, FieldValue2);
                { Display the text with its screen attribute. }
                WriteColourAt(23, 3, SetuArea17, DeviDialGetError(FieldValue2));
              end;
              4: begin
                UserArea12 := UserProfGetUser(FieldValue3);
                WriteColourAt(23, 4, SetuArea17, PadRight(CnstArea32View[FieldValue3].a, 50));
              end;
              5: begin
                SetDialogsPassword(FieldValue16);
                UserArea6 := 0;
                repeat
                  UserArea12 := WinPickGetWinPick22(23, 5, SetuArea17, char(SetuArea18), 24, FieldData4, SetuArea);
                until (UserArea12=27) or DialogsAllocBufferPassword(FieldValue16, 24, 1);
                UserArea6 := 1;
                if FieldValue16=0 then begin
                  fillchar(FieldValue16, 25, 0);                      { Initialise the work area. }
                end;
                WriteAt(23, 5, PadRight(TermKeysGetTermKeys28(FieldText2), 24));
              end;
              6: begin
                PbFiArea2 := ZeroPad(FieldWord div 60, 2)+':'+ZeroPad(FieldWord mod 60, 2);
                UserArea12 := WinPickGetWinPick22(23, 6, SetuArea17, char(SetuArea18), 5, PbFiArea2, WinPArea+[58]);
                TermEngUpdateTermEng29(PbFiArea2, FieldWord);
                WriteColourAt(23, 6, SetuArea17, ZeroPad(FieldWord div 60, 2)+':'+ZeroPad(FieldWord mod 60, 2));
                if UserArea12<>27 then begin
                  PbFiArea2 := ZeroPad(FieldWord2 div 60, 2)+':'+ZeroPad(FieldWord2 mod 60, 2);
                  UserArea12 := WinPickGetWinPick22(31, 6, SetuArea17, char(SetuArea18), 5, PbFiArea2, WinPArea+[58]);
                  TermEngUpdateTermEng29(PbFiArea2, FieldWord2);
                  { Display the text with its screen attribute. }
                  WriteColourAt(31, 6, SetuArea17, ZeroPad(FieldWord2 div 60, 2)+':'+ZeroPad(FieldWord2 mod 60, 2));
                end;
              end;
              7: begin
                ModemEdUpdateTerminal2(FieldValue4);
                WriteColourAt(23, 7, SetuArea17, PadRight(copy(DialogsGetTerminal(CnstArea10View[FieldValue4].a, 0), 1,
  12), 12));
              end;
              8: begin
                ModemEdUpdateDial3(FieldValue5);
                WriteColourAt(23, 8, SetuArea17, PadRight(CnstArea13View[FieldValue5], 17)+'('+PadRight(
  TermKeysGetTermKeys29(
    CnstArea12View[FieldValue5].a)+')', 36));
              end;
              9: begin
                ModemEdUpdateDial4(FieldValue6);
                { Display the text with its screen attribute. }
                WriteColourAt(23, 9, SetuArea17, PadRight(CnstArea14View[FieldValue6], 17)+'('+PadRight(
  TermKeysGetTermKeys29(
    PbSeArea106View[FieldValue6].a)+')', 36));
              end;
              10: begin
                FieldWord3 := 0;
                FieldWord4 := 0;
                UserArea76 := SetuArea17;
                ProcessWindows3(23, 10, 32, 40);
              end;
              11: begin
                UpdateSelect(FieldValue7);
                UserArea76 := SetuArea17;
                if FieldValue7=0 then begin
                  WriteAt(23, 11, PadRight('Autologin disabled', 40));
                end else begin
                  WriteAt(23, 11, PadRight(CnstArea69View[FieldValue7], 40));
                end;
                LastKey := 0;                                         { Check the keyboard input. }
              end;
              12: begin
                UserArea12 := GetTermEng3(23, 12, 40, FieldData5);
              end;
              13: begin
                UserArea12 := GetTermEng3(23, 13, 40, FieldData6);
              end;
              14: begin
                ModemEdUpdateDownload2(FieldValue8);
                { Display the text with its screen attribute. }
                WriteColourAt(23, 14, SetuArea17, PadRight(ModemEdGetModemEd2(FieldValue8), 47));
              end;
              15: begin
                if LastKey=339 then begin
                  FieldValue17 := 0;
                end else begin
                  ModemEdUpdateModemEd21('Keyboards', PhonArea16, 'KBD', 0, FieldValue17);
                end;
                WriteColourAt(23, 15, SetuArea17, PadRight(FieldText5, 8));
              end;
              16: begin
                if LastKey=339 then begin                             { Check the keyboard input. }
                  FieldValue18 := 0;
                end else begin
                  TermScrWriteClose(FieldValue18);
                end;
                WriteColourAt(23, 16, SetuArea17, PadRight(FieldText6, 8));
              end;
              17: begin
                if FieldValue14=0 then begin
                  FieldData2 := UpdateApmiApmo4(copy(TrimChars(FieldText, SetuArea-[48..57, 65..90, 97..122]), 1, 8));
                end;
                SetuArea8 := 1;
                UserArea12 := WinPickGetWinPick22(23, 17, SetuArea17, char(SetuArea18), 8, FieldData2,
  SetuArea-DgroArea247);
                SetuArea8 := 0;
              end;
              18: begin
                if StarArea12<>0 then begin
                  ShowDialogsConfiguration;
                end else begin
                  if LastKey=339 then begin                           { Check the keyboard input. }
                    FieldValue13 := 0;
                  end else begin
                    ModemEdUpdateModemEd21('Note files', PhonArea16, 'NOT', 0, FieldValue13);
                  end;
                  WriteColourAt(23, 18, SetuArea17, PadRight(FieldText7, 8));
                end;
              end;
              19: begin
                CallArea5 := 0;
                move(FieldValue19, CallArea5, 3);                     { Copy the data to the destination. }
                CallStatUpdateCallStat3(22, CallArea5);
                move(CallArea5, FieldValue19, 3);
                CallStatUpdateCallStat3(25, FieldValue20);
                UserProfClearPhone;
              end;
              20: begin
                WriteAt(36, 20, RepeatChar(32, 9));
                UserArea12 := DrawWinPick6(36, 20, ord(SetuArea17), SetuArea18, 8, pointer(99999999), FieldCount);
                WriteAt(36, 20, PadTermEng(FieldCount));
                if UserArea12<>27 then begin
                  UserArea12 := DrawWinPick4(64, 20, ord(SetuArea17), SetuArea18, 5, 65535, FieldWord5);
                end;
              end;
              21: begin
                UserArea12 := DrawWinPick6(36, 21, ord(SetuArea17), SetuArea18, 8, pointer(99999999), FieldCount2);
                if UserArea12<>27 then begin
                  UserArea12 := DrawWinPick6(64, 21, ord(SetuArea17), SetuArea18, 8, pointer(99999999), FieldCount3);
                end;
              end;
              22: begin
                UserArea12 := DrawWinPick7(36, 22, ord(SetuArea17), SetuArea18, 8, pointer(99999999), FieldCount4);
                if UserArea12<>27 then begin
                  UserArea12 := DrawWinPick7(64, 22, ord(SetuArea17), SetuArea18, 8, pointer(99999999), FieldCount5);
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
          ModeArea35 := 21823819;
          UserArea16 := 17760265;
          FormatHelpListFiles(36);
          { Check the keyboard input. }
          LastKey := PickItem(15, 4, UserArea4, ord(ModeArea38), 51, 65, 1);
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


{ Update Arg10, ImpoArea3 and call PWord. }
procedure UserProfUpdateUserProf4(Arg10: string);
var
  Num3: word;
  ArgView: byte absolute Arg10;
  Value: byte absolute Num3;

begin
  for Num3 := 1 to PbFiArea3 do begin
    PWord(FidoArea32View[Num3])^ := 0;
  end;
  if (ArgView<>0) and GetStrUtil8(SetuArea-[32, 44, 48..57, 59], Arg10) then begin
    Arg10 := UpdateApmiApmo4(Arg10);
    for Num3 := 1 to PbFiArea3 do begin
      { Locate the text in the string. }
      if pos(Arg10, UpdateApmiApmo4(PFields14(FidoArea32View[Num3])^.f))<>0 then begin
        PWord(FidoArea32View[Num3])^ := 65535;
      end;
    end;
  end else begin
    Arg10 := ReplaceChars(Arg10, [44, 59], 32);
    Num3 := 1;
    repeat
      ImpoArea3 := WordAt(Arg10, Value);
      if (LeadingNumber(ImpoArea3)>0) and (PbFiArea3>=LeadingNumber(ImpoArea3)) then begin
        PWord(FidoArea32View[LeadingNumber(ImpoArea3)])^ := 65535;
      end;
      inc(Num3);
    until ImpoArea3Value=0;
  end;
end;


{ Update UserArea19, EngArea36 and call PhoneUISetSize. }
procedure UserProfUpdateUserProf15(Arg10: integer);
var
  Flag: boolean;  { boolean for UserProfUpdateUserProf15 }
  Temp2: TByteArray247;  { temp2 }
  Temp3: TByteArray247 absolute Temp2;

  { Write "WARNING". }
  procedure UserProfUpdateUserProf14(Arg12: boolean);
  var
    Idx: integer;
    Temp4: TByteArray1;  { temp4 }
    Temp5: TStr20;  { temp5 }
    Temp6: shortint;  { temp6 }
    Value2: byte absolute Temp5;
    ArgView2: byte absolute Arg12;

    { Dispatch on UserArea21 and call LongStr, ZeroPad. }
    procedure UserProfUpdateUserProf5(Arg13: word; Arg14: word);
    var
      Value3: byte;

    begin
      if Arg14>0 then begin
        if PWord(FidoArea32View[Arg14])^<>0 then begin
          PbFiArea2 := FileArea29;
        end else begin
          PbFiArea2 := ' ';
        end;
        PbFiArea2 := PbFiArea2+NumberField(Arg14, 3)+'  '+PadRight(PFields14(FidoArea32View[Arg14])^.f, 30)+' ';
        case UserArea21 of
          1: begin
            PbFiArea2 := PbFiArea2+PadRight(TermKeysGetTermKeys29(PFields15(FidoArea32View[Arg14])^.f), 25);
            if PFields16(FidoArea32View[Arg14])^.f<>0 then begin
              Value3 := byte(DialogsGetDialogs20(char(PFields7(FidoArea32View[Arg14])^.f)));
              with PView3(@CnstArea39View[Value3].a)^ do begin
                PbFiArea2 := PbFiArea2+NumberField(PFields10(FidoArea32View[Arg14])^.f, 7)+' '+LongStr(word(
  FieldValue21))+'-'+FieldCh+'-'+
    LongStr(word(FieldValue22))+' ';
              end;
              if PFields3(FidoArea32View[Arg14])^.f<>0 then begin
                PbFiArea2 := PbFiArea2+'E';
              end else begin
                PbFiArea2 := PbFiArea2+' ';
              end;
              if PFields4(FidoArea32View[Arg14])^.f<>0 then begin
                PbFiArea2 := PbFiArea2+'S';
              end else begin
                PbFiArea2 := PbFiArea2+' ';
              end;
              if PFields5(FidoArea32View[Arg14])^.f<>0 then begin
                PbFiArea2 := PbFiArea2+' ';
              end else begin
                PbFiArea2 := PbFiArea2+'R';
              end;
            end;
          end;
          2: begin
            PbFiArea2 := PbFiArea2+PFields17(FidoArea32View[Arg14])^.f;
          end;
          3: begin
            PbFiArea2 := PbFiArea2+PFields18(FidoArea32View[Arg14])^.f;
          end;
          4: begin
            PbFiArea2 := PbFiArea2+PadRight(TermKeysGetTermKeys28(PFields19(FidoArea32View[Arg14])^.f), 28)+PadRight(
  ZeroPad(PFields20(
    FidoArea32View[Arg14])^.f div 60, 2)+ProtArea20+ZeroPad(PFields20(FidoArea32View[Arg14])^.f mod 60, 2), 5)+' - '+
  PadRight(ZeroPad(
    PFields21(FidoArea32View[Arg14])^.f div 60, 2)+ProtArea20+ZeroPad(PFields21(FidoArea32View[Arg14])^.f mod 60, 2), 5);
          end;
          5: begin
            PbFiArea2 := PbFiArea2+PadRight(StrUtilGetStrUtil50(CnstArea32View[PFields22(FidoArea32View[Arg14])^.f].a,
  31), 32);
            if PFields23(FidoArea32View[Arg14])^.f<>0 then begin
              PbFiArea2 := PbFiArea2+FileArea29;
            end else begin
              PbFiArea2 := PbFiArea2+' ';
            end;
            PbFiArea2 := PbFiArea2+'   ';
            if PFields24(FidoArea32View[Arg14])^.f<>0 then begin
              PbFiArea2 := PbFiArea2+FileArea29;
            end;
          end;
          6: begin
            { Extract the required part of the string. }
            PbFiArea2 := PbFiArea2+PadRight(TermKeysGetTermKeys29(copy(CnstArea12View[PFields25(
  FidoArea32View[Arg14])^.f].a, 1, 30)), 31)+TermKeysGetTermKeys29(copy(
    PbSeArea106View[PFields26(FidoArea32View[Arg14])^.f].a, 1, 11));
          end;
          7: begin
            if PFields27(FidoArea32View[Arg14])^.f=0 then begin
              PbFiArea2 := PbFiArea2+RepeatChar(32, 30);
            end else begin
              DaysToDate(PFields27(FidoArea32View[Arg14])^.f, UserArea75);
              PbFiArea2 := PbFiArea2+NumberField(PbFiArea20, 2)+'-'+MonthAbbrevView[PbFiArea19]+'-'+NumberField(
  UserArea75, 2)+'  '+MenuFmtGetMenuFmt10(PFields28(
    FidoArea32View[Arg14])^.f)+'  ';
              case KeysArea23-PFields27(FidoArea32View[Arg14])^.f of
                0: begin
                  PbFiArea2 := PbFiArea2+'      Today';
                end;
                1: begin
                  PbFiArea2 := PbFiArea2+'  Yesterday';
                end;
              else
                PbFiArea2 := PbFiArea2+'       '+NumberField(KeysArea23-PFields27(FidoArea32View[Arg14])^.f, 4);
              end;
            end;
            if PFields29(FidoArea32View[Arg14])^.f>0 then begin
              PbFiArea2 := PbFiArea2+'   '+NumberField(PFields29(FidoArea32View[Arg14])^.f, 8);
            end;
          end;
          8: begin
            if PFields30(FidoArea32View[Arg14])^.f<>nil then begin
              PbFiArea2 := PbFiArea2+PadRight(PadTermEng(longint(PFields30(FidoArea32View[Arg14])^.f)), 9);
            end else begin
              PbFiArea2 := PbFiArea2+'         ';
            end;
            PbFiArea2 := PbFiArea2+'  ';
            if PFields31(FidoArea32View[Arg14])^.f<>nil then begin
              PbFiArea2 := PbFiArea2+StrUtilDeleteText4(longint(PFields31(FidoArea32View[Arg14])^.f));
            end else begin
              PbFiArea2 := PbFiArea2+'        ';
            end;
            PbFiArea2 := PbFiArea2+'   ';
            if PFields32(FidoArea32View[Arg14])^.f<>nil then begin
              PbFiArea2 := PbFiArea2+NumberField(longint(PFields32(FidoArea32View[Arg14])^.f), 8);
            end else begin
              PbFiArea2 := PbFiArea2+'        ';
            end;
            PbFiArea2 := PbFiArea2+'   ';
            if PFields33(FidoArea32View[Arg14])^.f<>nil then begin
              PbFiArea2 := PbFiArea2+NumberField(longint(PFields33(FidoArea32View[Arg14])^.f), 8);
            end else begin
              PbFiArea2 := PbFiArea2+'        ';
            end;
          end;
          9: begin
            { Extract the required part of the string. }
            PbFiArea2 := PbFiArea2+copy(DialogsGetTerminal(CnstArea10View[PFields34(FidoArea32View[Arg14])^.f].a, 0), 1,
  12)+'   '+DeviDialGetError(PFields7(
    FidoArea32View[Arg14])^.f);
          end;
        end;
        UserArea76 := PFields35(FidoArea32View[Arg14])^.f;
        if Flag and ((UserArea44<>0) and ((PFields27(FidoArea32View[Arg14])^.f+UserArea44<KeysArea23) and (PFields27(
  FidoArea32View[Arg14])^.f<>0))) then
    begin
          UserArea76 := char(ord(UserArea76) or 128);
        end;
        WriteAt(1, Arg13+3, PadRight(PbFiArea2, 80));
      end;
    end;


    { Dispatch on UserArea21 and call WriteAt. }
    procedure UserProfUpdateName;

    begin
      UserArea76 := ProtArea13;
      WriteAt(1, 1, UserArea8+RepeatChar(32, 78)+UserArea9);
      PbFiArea2 := ' '+PhonArea3+' ';
      if CallArea10<>0 then begin
        PbFiArea2 := PbFiArea2+'( '+CallArea10View+' ) ';
      end;
      WriteAt((80-ord(PbFiArea2Ch)) shr 1, 1, PbFiArea2);
      PbFiArea2Ch := chr(0);
      WriteAt(1, 2, UserArea8+'  #  Name ');
      case UserArea21 of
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
      WriteAt(38, 2, PadRight(PbFiArea2, 42)+UserArea9);
      WriteAt(28, 2, '°°°°°°°°° ');
      UserArea76 := ProtArea14;
      WriteAt(UserArea21+27, 2, #29);
    end;


    { Update UserArea76, Idx, CallArea5 and call WriteAt. }
    procedure UserProfUpdateUserProf6;

    begin
      UserArea76 := ProtArea13;
      WriteAt(12, 2, '°°°°°°°°°°°°°°° ');
      Idx := 1;
      if PbFiArea3>0 then begin
        CallArea5 := UserArea19;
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
      if UserArea19=1 then begin
        Idx := 1;
      end;
      UserArea76 := ProtArea14;
      WriteAt(Idx+11, 2, #18);
    end;


    { Call ColourRect. }
    procedure UserProfUpdateUserProf7;

    begin
      ColourRect(1, UserArea20+3, 80, UserArea20+3, ProtArea15);
    end;


    { Call UserProfUpdateUserProf5. }
    procedure UserProfUpdateUserProf8;

    begin
      UserProfUpdateUserProf5(UserArea20, UserArea19);
    end;


    { Call UserProfUpdateUserProf8 and UserProfUpdateUserProf7. }
    procedure UserProfUpdateUserProf9;

    begin
      if UserArea20>1 then begin
        UserProfUpdateUserProf8;
        dec(UserArea20);
        dec(UserArea19);
        UserProfUpdateUserProf7;
      end else if UserArea19>1 then begin
        UserProfUpdateUserProf8;
        DispatchWindows(2, 1, 4, 80, ord(ScreenRows)-3, 1, ord(ProtArea14));
        dec(UserArea19);
        UserProfUpdateUserProf5(UserArea20, UserArea19);
        UserProfUpdateUserProf7;
      end;
    end;


    { Call UserProfUpdateUserProf8 and UserProfUpdateUserProf7. }
    procedure UserProfUpdateUserProf10;

    begin
      if UserArea19<PbFiArea3 then begin
        if UserArea20<Temp6 then begin
          UserProfUpdateUserProf8;
          inc(UserArea20);
          inc(UserArea19);
          UserProfUpdateUserProf7;
        end else begin
          UserProfUpdateUserProf8;
          DispatchWindows(1, 1, 4, 80, ord(ScreenRows)-3, 1, ord(ProtArea14));
          inc(UserArea19);
          UserProfUpdateUserProf5(UserArea20, UserArea19);
          UserProfUpdateUserProf7;
        end;
      end;
    end;


    { Update UserArea19, UserArea20, Idx2 and call WindowsUpdateWindows43. }
    procedure UserProfUpdateUserProf11;
    var
      Idx2: integer;

    begin
      if UserArea19>PbFiArea3 then begin
        UserArea19 := PbFiArea3;
      end;
      if UserArea19<1 then begin
        UserArea19 := 1;
      end;
      if UserArea20>UserArea19 then begin
        UserArea20 := UserArea19View;
      end else if UserArea20>Temp6 then begin
        UserArea20 := Temp6;
      end;
      if UserArea20<1 then begin
        UserArea20 := 1;
      end;
      if PbFiArea3=0 then begin
        WindowsUpdateWindows43(char(1), char(4), char(80), char(Temp6+3), ProtArea14, 32);
      end else begin
        for Idx2 := 1 to Temp6 do begin
          if UserArea19-UserArea20+Idx2<=PbFiArea3 then begin
            UserProfUpdateUserProf5(Idx2, UserArea19-UserArea20+Idx2);
          end else begin
            WindowsUpdateWindows43(char(1), char(Idx2+3), char(80), char(Idx2+3), ProtArea14, 32);
          end;
        end;
      end;
      UserProfUpdateUserProf7;
      UserProfUpdateUserProf6;
    end;


    { Update UserArea19, UserArea20 and call UserProfUpdateUserProf11. }
    procedure UserProfUpdateUserProf12;

    begin
      if UserArea19>1 then begin
        if Temp6<UserArea19 then begin
          dec(UserArea19, Temp6);
        end else begin
          UserArea19 := 1;
        end;
        UserArea20 := 1;
        UserProfUpdateUserProf11;
      end;
    end;


    { Update UserArea19, UserArea20 and call UserProfUpdateUserProf11. }
    procedure UserProfUpdateUserProf13;

    begin
      if UserArea19<PbFiArea3 then begin
        inc(UserArea19, Temp6);
        if UserArea19>PbFiArea3 then begin
          UserArea19 := PbFiArea3;
        end;
        if Temp6<PbFiArea3 then begin
          UserArea20 := Temp6;
        end else begin
          UserArea20 := PbFiArea3View;
        end;
        UserProfUpdateUserProf11;
      end;
    end;


    { Update WinPArea11, LastKey, ArgView3 and call WindowsUpdateWindows41. }
    function UserProfGetDial(Arg15: byte; Arg14: string): boolean;
    var
      ArgView3: byte absolute Arg14;

    begin
      UserProfGetDial := false;
      WinPArea11 := 0;
      { Check the keyboard input. }
      LastKey := TermKeysGetTermKeys30(ArgView3, 'Quick dialing, enter numbers/keyword to dial', 60, SetuArea);
      if LastKey=27 then begin
        ArgView3 := 0;
      end;
      LastKey := 0;
      if ArgView3<>0 then begin
        if (UserArea40<>0) and ((ScreenRows='+') or (ScreenRows='2')) then begin
          WindowsUpdateWindows41;
          DialogsUpdateDialogs17;
          TermEngGetTermEng11(FidoArea20, FidoArea21);
        end;
        UserProfUpdateUserProf4(Arg14);
        if Arg15<>0 then begin
          CloseWindow;
        end;
        DialerUpdateDialer5(1);
        UserProfGetDial := true;
      end;
    end;


    { Write "WARNING". }
    procedure UserProfWriteEntry;

    begin
      if (PbFiArea3>0) and (UserArea19<=PbFiArea3) then begin
        FidoArea18 := true;
        if (PFields11(FidoArea32View[UserArea19])^.f<>0) or (PFields16(FidoArea32View[UserArea19])^.f<>0) then begin
          FidoArea18 := ConfirmChoice('Delete entry ?', 0, 1);
        end;
        if FidoArea18 then begin
          UserProfUpdateUserProf(UserArea19);
          if UserArea19=FileArea20 then begin
            FileArea20 := -1;
          end else if (FileArea20>0) and (UserArea19<FileArea20) then begin
            dec(FileArea20);
          end;
        end;
      end;
    end;


  begin
    inc(UserArea);
    if (SetuArea53<>0) and UserProfGetDial(0, '') then begin
      exit;
    end;
    { Save the screen for the dialogue. }
    OpenWindow(1, 1, ScreenCols, ScreenRows, UserArea26, UserArea28, 0, 0, UserArea27, '');
    if (UserArea40<>0) and (ScreenRows=#25) then begin
      WindowsUpdateWindows42;
    end;
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), ScreenRows, ProtArea14, ProtArea14, 0, 0, char(0), '');
    RunWindows4;
    WinPArea12 := true;
    UserProfUpdateName;
    UserProfUpdateUserProf6;
    UserArea76 := ProtArea13;
    WriteAt(1, 3, 'Û'+RepeatChar(220, 78)+'Û');
    WriteAt(1, ord(ScreenRows)-1-1, 'Û'+RepeatChar(223, 78)+'Û');
    FileArea19 := char(ord(ReadCellAttr(1, 1)) xor 8);
    PbFiArea2 := '^'+LongStr(word(ord(FileArea19)));
    ImpoArea3 := '^'+LongStr(word(ord(ProtArea13)));
    WriteAt(1, ord(ScreenRows)-1, UserArea8+RepeatChar(32, 78)+UserArea9);
    WindowsCopyText(3, ord(ScreenRows)-1, PbFiArea2+#24#25#27#26+ImpoArea3+'  '+PbFiArea2+'Ins'+ImpoArea3+'/'+PbFiArea2+
  'Del'+ImpoArea3+'  '+PbFiArea2+
    'A'+ImpoArea3+'dd  '+PbFiArea2+'E'+ImpoArea3+'dit/View  '+PbFiArea2+'D'+ImpoArea3+'ial  '+PbFiArea2+'M'+ImpoArea3+
  'anual  '+PbFiArea2+'F'+
    ImpoArea3+'ind    Tagging: '+PbFiArea2+'Space'+ImpoArea3+', '+PbFiArea2+'+-*'+ImpoArea3+' All');
    WriteAt(1, ord(ScreenRows), UserArea8+RepeatChar(32, 78)+UserArea9);
    WindowsCopyText(3, ord(ScreenRows), PbFiArea2+'S'+ImpoArea3+'ort '+PbFiArea2+'I'+ImpoArea3+'mport '+PbFiArea2+'P'+
  ImpoArea3+'honebook '+PbFiArea2+
    'O'+ImpoArea3+'ther'+' '+PbFiArea2+'G'+ImpoArea3+'lobal Sa'+PbFiArea2+'v'+ImpoArea3+'e Voiceca'+PbFiArea2+'l'+
  ImpoArea3+'l '+PbFiArea2+
    'C'+ImpoArea3+'opy'+' Cap'+PbFiArea2+'t'+ImpoArea3+'ure '+PbFiArea2+'N'+ImpoArea3+'ote'+' '+PbFiArea2+'W'+ImpoArea3+
  'arndays');
    Temp6 := ord(ScreenRows)-6;                                       { Allow for the current screen height. }
    if UserArea20>Temp6 then begin
      UserArea20 := Temp6;
    end;
    UserProfUpdateUserProf11;
    repeat
      SetHelpTopic('PHONEBOO.HLP', '');
      UserProfUpdateUserProf6;
      UpdateOpCrt5(7, UserArea20+3);
      StartClock(6);
      if WinPArea8<>0 then begin
        MouseDrvUpdateMouseDrv16;
      end;
      while not GetMouseDrv3 and ((HostArea6=0) and not GetScreSave) do begin
        if (EngArea51>0) and (EngArea51<ElapsedSecs(6)) then begin
          TermScrUpdateTermScr15(1, 1, 1);
        end;
        if (ScrArea18>0) and (ScrArea18<ElapsedSecs(6)) then begin
          HostArea6 := 250;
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
      MouseDrvUpdateMouseDrv17;
      case LastKey of
        315: begin
          SetupIntlUpdateSetupIntl15;
        end;
        61184: begin
          if (FileArea28=#2) and ((ord(FileArea27)>=CentreCol-12) and (ord(FileArea27)<=CentreCol-4)) then begin
            UserArea21 := ord(FileArea27)-(CentreCol-13);
            UserProfUpdateName;
            UserProfUpdateUserProf11;
          end else if (FileArea28=#2) and ((ord(FileArea27)>=CentreCol-28) and (ord(FileArea27)<=CentreCol-14)) then begin
            CallArea4 := ord(FileArea27)-(CentreCol-29);
            if CallArea4<>Idx then begin
              if CallArea4<=Idx then begin
                UserProfUpdateUserProf12;
              end else begin
                UserProfUpdateUserProf13;
              end;
              UserProfUpdateUserProf11;
            end;
          end else if FileArea28>#3 then begin
            dec(FileArea28, 3);
            if (ord(FileArea28)<=PbFiArea3) and (ord(FileArea28)<=Temp6) then begin
              if ord(FileArea28)<UserArea20 then begin
                dec(UserArea19, UserArea20-ord(FileArea28));
                dec(UserArea20, UserArea20-ord(FileArea28));
              end else if ord(FileArea28)>UserArea20 then begin
                inc(UserArea19, ord(FileArea28)-UserArea20);
                inc(UserArea20, ord(FileArea28)-UserArea20);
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
          dec(UserArea21);
          if UserArea21<1 then begin
            UserArea21 := 9;
          end;
          UserProfUpdateName;
          UserProfUpdateUserProf11;
        end;
        333: begin
          inc(UserArea21);
          if UserArea21>9 then begin
            UserArea21 := 1;
          end;
          UserProfUpdateName;
          UserProfUpdateUserProf11;
        end;
        327: begin
          if UserArea19>1 then begin
            UserArea19 := 1;
            UserArea20 := 1;
            UserProfUpdateUserProf11;
          end else begin
            UserArea21 := 1;
            UserProfUpdateName;
            UserProfUpdateUserProf11;
          end;
        end;
        335: begin
          if UserArea19<PbFiArea3 then begin
            if Temp6<PbFiArea3 then begin
              UserArea20 := Temp6;
            end else begin
              UserArea20 := PbFiArea3View;
            end;
            UserArea19 := PbFiArea3;
            UserProfUpdateUserProf11;
          end else begin
            UserArea21 := 9;
            UserProfUpdateName;
            UserProfUpdateUserProf11;
          end;
        end;
        32: begin
          if PbFiArea3>0 then begin
            PWord(FidoArea32View[UserArea19])^ := not PWord(FidoArea32View[UserArea19])^;
            UserProfUpdateUserProf5(UserArea20, UserArea19);
            UserProfUpdateUserProf7;
            if FileArea30<>0 then begin
              UserProfUpdateUserProf10;
            end;
          end;
        end;
        42: begin
          for CallArea4 := 1 to PbFiArea3 do begin
            if PWord(FidoArea32View[CallArea4])^=0 then begin
              PWord(FidoArea32View[CallArea4])^ := 65535;
            end else begin
              PWord(FidoArea32View[CallArea4])^ := 0;
            end;
          end;
          UserProfUpdateUserProf11;
        end;
        43: begin
          for CallArea4 := 1 to PbFiArea3 do begin
            if PWord(FidoArea32View[CallArea4])^=0 then begin
              PWord(FidoArea32View[CallArea4])^ := 65535;
            end;
          end;
          UserProfUpdateUserProf11;
        end;
        45: begin
          for CallArea4 := 1 to PbFiArea3 do begin
            PWord(FidoArea32View[CallArea4])^ := 0;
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
            getmem(FidoArea32View[PbFiArea3], 249);                   { Allocate the work area. }
            PbFilesClearPbFiles(PFields36(FidoArea32View[PbFiArea3])^.f);
            PWord(FidoArea32View[PbFiArea3])^ := 0;
            if PbFiArea3>1 then begin
              PFields6(FidoArea32View[PbFiArea3])^.f := PFields6(FidoArea32View[PbFiArea3-1])^.f;
            end;
            CallArea15 := PbFiArea3;
            UserProfUpdateUserProf11;
          end;
        end;
        338: begin
          if TermKeysGetTermKeys22(2) and (PbFiArea3<500) then begin
            PbFilesClearPbFiles(Temp2);
            UpdateUserProf(UserArea19, Temp3);
            if UserArea19>1 then begin
              PFields6(FidoArea32View[UserArea19])^.f := PFields6(FidoArea32View[UserArea19-1])^.f;
            end;
            PWord(FidoArea32View[UserArea19])^ := 0;
            UserProfUpdateUserProf11;
          end;
        end;
        339: begin
          if TermKeysGetTermKeys22(2) and (PbFiArea3>0) then begin
            IemsArea2 := 0;
            for CallArea4 := 1 to PbFiArea3 do begin
              if PWord(FidoArea32View[CallArea4])^<>0 then begin
                inc(IemsArea2);
              end;
            end;
            if IemsArea2>0 then begin
              CallArea4 := ord(ShowDialogs2('WARNING '+LongStr(IemsArea2)+' entries has been tagged',
    'Delete all tagged entries', 'Delete this entry only', 'Skip', 3, 3));
              if CallArea4=1 then begin
                if ConfirmChoice('Are you sure to delete ALL '+LongStr(IemsArea2)+' entries', 0, 0) then begin
                  for CallArea4 := PbFiArea3 downto 1 do begin
                    if PWord(FidoArea32View[CallArea4])^<>0 then begin
                      UserProfUpdateUserProf(CallArea4);
                    end;
                  end;
                  FileArea20 := -1;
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
            UserProfUpdateUserProf3(UserArea19, 0);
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
              OpenWindow(CentreCol-12, 10, char(CentreCol+12), char(12), ProtArea10, ProtArea10, 3, 1, ScrArea17,
  ' Speed search ');
              WriteColourAt(3, 2, ProtArea10, ' Ctrl-Enter = Next ');
              RunWindows3;
              UserArea76 := NodeArea11;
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
                FidoArea18 := false;
                while (CallArea4<=PbFiArea3) and not FidoArea18 do begin
                  { Locate the text in the string. }
                  if (pos(Temp5, UpdateApmiApmo4(PFields36(FidoArea32View[CallArea4])^.f))<>0) or ((pos(Temp5,
  UpdateApmiApmo4(PFields37(
    FidoArea32View[CallArea4])^.f))<>0) or ((pos(Temp5, UpdateApmiApmo4(PFields38(FidoArea32View[CallArea4])^.f))<>0) or (
  (pos(Temp5, UpdateApmiApmo4(
    PFields39(FidoArea32View[CallArea4])^.f))<>0) or (pos(Temp5, UpdateApmiApmo4(PFields40(
  FidoArea32View[CallArea4])^.f))<>0)))) then begin
                    FidoArea18 := true;
                  end else begin
                    inc(CallArea4);
                  end;
                end;
                if FidoArea18 then begin
                  UserArea19 := CallArea4;
                  if Temp6>=PbFiArea3 then begin
                    UserArea20 := UserArea19View;
                  end else if PbFiArea3-UserArea19>=Temp6 then begin
                    UserArea20 := 1;
                  end else begin
                    UserArea20 := Temp6-(PbFiArea3-UserArea19);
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
            FidoArea18 := false;
            if FileArea20<>(-1) then begin
              FidoArea18 := ConfirmChoice('You are still online a system in this phonebook, assume hangup ?', 0, 0);
              if FidoArea18 then begin
                ReportDialogsCarrier(nil);
                FidoArea18 := true;
              end;
            end else begin
              FidoArea18 := true;
            end;
            if FidoArea18 then begin
              SetHelpTopic('PHONEBOO.HLP', '^hP^n');                  { Select help for this screen. }
              ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
              PbFiArea2 := PhonArea3;
              ModemEdUpdateModemEd9(PbFiArea2);
              if PbFiArea2<>PhonArea3 then begin
                if CnstArea91View[ord(ExtPArea30)].a<>PbFiArea2 then begin
                  FidoArea18 := true;
                  if SetuArea50<>0 then begin
                    FidoArea18 := ConfirmChoice('Use as default book for '+CnstAreaView[ord(ExtPArea30)].a, 0, 0);
                  end;
                  if FidoArea18 then begin
                    CnstArea91View[ord(ExtPArea30)].a := PbFiArea2;
                  end;
                end;
                if FidoArea16<>0 then begin
                  PhoneUIClearSave(0);
                end;
                PhonArea3 := PbFiArea2;
                PhoneUISetSize;
                if FidoArea16<>0 then begin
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
            if PFields23(FidoArea32View[UserArea19])^.f=0 then begin
              TermKeysUpdateTermKeys19('No capturefile defined for this entry', 1);
            end else begin
              PbFiArea2 := SetuArea91+PFields43(FidoArea32View[UserArea19])^.f+'.CAP';
              if ReportDialogsEditor(PbFiArea2) and ConfirmChoice('Delete '+FaxTablGetFaxTabl2(PbFiArea2), 0, 0) then
  begin
                SetFaxTabl(PbFiArea2);
              end;
            end;
          end;
        end;
        78, 110, 305: begin
          if StarArea12<>0 then begin
            ShowDialogsConfiguration;
          end else if PbFiArea3>0 then begin
            if PFields24(FidoArea32View[UserArea19])^.f=0 then begin
              TermKeysUpdateTermKeys19('No notefile defined for this entry', 1);
            end else if ReportDialogsEditor(PhonArea16+PFields44(FidoArea32View[UserArea19])^.f+'.NOT') then begin
            end;
          end;
        end;
        292: begin
          TermKeysUpdateDirectory(SetuArea92, SwapMode);
        end;
        119, 87: begin
          Flag := not Flag;
          UserProfUpdateUserProf11;
          if Flag and (UserArea44>0) then begin
            TermKeysUpdateTermKeys20('Flashing entries has not been called in '+LongStr(UserArea44)+' days', 30, 1);
          end;
        end;
        301: begin
          ConfirmTermEng;
        end;
      end;
    { Check the keyboard input. }
    until ((LastKeyCh in [#13, #27, 'D', 'L', 'd', 'l']) and (UserArea5=0) or ((LastKey=65520) or (LastKey=4096))) and (
    PbFiArea3>0) or ((LastKey=27) and (PbFiArea3=0) or ((LastKey=65535) or (HostArea6<>0)));
    CloseWindow;
    if (UserArea40<>0) and ((ScreenRows='+') or (ScreenRows='2')) then begin
      WindowsUpdateWindows41;
      DialogsUpdateDialogs17;
      TermEngGetTermEng11(FidoArea20, FidoArea21);
    end;
    CloseWindow;
    if (ArgView2<>0) or (LastKey=4096) then begin
      if (LastKeyCh in [#13, 'D', 'd']) and ((UserArea5=0) and (PbFiArea3>0)) then begin
        DialerUpdateDialer5(1);
      end else if (LastKey<>27) and (DialArea22 or GetApCom3(longint(EngArea8))) then begin
        TermKeysUpdateTermKeys19('You are already online, hangup first', 1);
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
  if FidoArea16=0 then begin
    PhoneUISetSize;
  end;
  if FidoArea16<>0 then begin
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
        if (UserArea>189) and ((DgroArea9<>0) and (ElapsedSecs(1)>30)) then begin
          TermKeysUpdateTermKeys14;
        end;
      end else if PbFiArea3>0 then begin
        if Arg10<=PbFiArea3 then begin
          UserArea19 := Arg10;
        end;
        DialerUpdateDialer5(1);
      end;
      EngArea36 := 0;
      StartClock(6);                                                  { Mark the start of the interval. }
    end;
  end;
end;

end.
