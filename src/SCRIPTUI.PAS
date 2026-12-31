{ Script engine: run and QuickLearn. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ScriptUI;
interface
uses Imports;
procedure ScriptUIGetRun(Arg9: TStr79; Arg10: string);
procedure ScriptUIWriteClose;
procedure ScriptUIUpdateSelect;
implementation

procedure ScriptUIGetRun(Arg9: TStr79; Arg10: string);
var
  Temp: TByteArray2;
  Addr: pointer;
  Temp2: TByteArray1;
  ArgView: byte absolute Arg9;

begin
  if ArgView<>0 then begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-36, 2, char(CentreCol+36), char(15), ProtArea11, ProtArea12, 3, 0, ScrArea13,
  ' Compiling script ');
    UpdateOpCrt9(CentreCol-34, 3, CentreCol+34, 11);
    Addr := pointer(ScriCompGetScriComp(ScriArea5+Arg9));
    if Addr<>nil then begin
      writeln(StdOutput, 'Could not open script ?');
      LastKey := ScreSaveGetScreSave;
    end;
    CloseWindow;
    if Addr=nil then begin
      WindArea4 := WindArea3;
      DgroArea171 := ApmiApmoGetApmiApmo7(Arg9);
      inc(StarArea24);
      FaxCommGetFaxComm4(ScriArea5+Arg9, Arg10);
      dec(StarArea24);
      DgroArea171Value := 0;
      WindowsUpdateWindows45;
      RunWindows3;
      WindArea4 := 0;
      LastKey := 0;                                                   { Check the keyboard input. }
    end else begin
      SessArea4 := 290;
    end;
  end;
end;


procedure ScriptUIWriteClose;
var
  Value: TByteArray1;
  Temp3: TStr12;
  Temp4: TByteArray8;
  Value2: byte absolute Temp3;

begin
  Value2 := 0;
  ModemEdUpdateModemEd21('Scripts', ScriArea5, 'TSL', 1, Value2);
  if Value2<>0 then begin
    if pos('.', Temp3)=0 then begin                                   { Locate the text in the string. }
      Temp3 := Temp3+'.TSL';
    end;
    assign(ScriArea8, ScriArea5+Temp3);
    reset(ScriArea8);
    if ioresult=0 then begin
      close(ScriArea8);
      if not ConfirmChoice(Temp3+' exist overwrite ?', 0, 0) then begin
        exit;
      end;
    end;
    rewrite(ScriArea8);                                               { Start a new file. }
    if ioresult<>0 then begin
      TermKeysUpdateTermKeys19('Unable to write to file', 1);
    end else begin
      close(ScriArea8);
      erase(ScriArea8View);
      NodeArea7 := ioresult;
      if not RunPickCall4(HostArea55, NodeArea14, PbSeArea418, FileArea14, FileArea15, 0) or not ConfirmChoice(
    'QuickLearn is ready to dial, proceed ?', 0, 1) then begin
        exit;
      end;
      UserProfUpdateUserProf4(LongStr(FileArea15));
      UserProfUpdateUserProf15(1);
      if DosStatus<>1 then begin                                      { Check the DOS return code. }
        close(ScriArea8);
        erase(ScriArea8View);
        NodeArea7 := ioresult;
        TermKeysUpdateTermKeys19('No connection QuickLearn aborted', 1);
      end else begin
        rewrite(ScriArea8);
        {$I+}writeln(ScriArea8, '% PreScription quicklearn script recorded by Terminate '+MenuFmtGetMenuFmt6+' '+
  MenuFmtReadTime2); {$I-}
        {$I+}writeln(ScriArea8, '% (Please note that this file will need editing'#13#10); {$I-}
        {$I+}writeln(ScriArea8, 'Dial ', FileArea15); {$I-}
        {$I+}writeln(ScriArea8, 'If IOResult=0'); {$I-}
        {$I+}writeln(ScriArea8, '  Goto NoConnect'); {$I-}
        {$I+}writeln(ScriArea8, 'Endif'#13#10); {$I-}
        ScriArea := 1;
        EngArea18 := 0;
        fillchar(EngArea19, 81, 0);                                   { Initialise the work area. }
        EngArea19 := 80;
        repeat
          CloseDownload;
        until not GetApCom3(longint(EngArea8)) or (FaxCArea12<>0);
        ScriArea := 0;
        FaxCArea12 := 0;
        {$I+}writeln(ScriArea8, #13#10'Hangup'); {$I-}
        {$I+}writeln(ScriArea8, 'Goto End'#13#10); {$I-}
        {$I+}writeln(ScriArea8, ':StringTimeout'); {$I-}
        {$I+}writeln(ScriArea8, '  ClearScreen'); {$I-}
        {$I+}writeln(ScriArea8, '  PrintLn "Script timed out waiting for string"'); {$I-}
        {$I+}writeln(ScriArea8, '  Goto End'#13#10); {$I-}
        {$I+}writeln(ScriArea8, ':NoConnect'); {$I-}
        {$I+}writeln(ScriArea8, '  PrintLn "Connection aborted"'); {$I-}
        {$I+}writeln(ScriArea8, '  Hangup'); {$I-}
        {$I+}writeln(ScriArea8, '  Goto End'#13#10); {$I-}
        {$I+}writeln(ScriArea8, ':End'); {$I-}
        {$I+}close(ScriArea8); {$I-}
        TermKeysUpdateTermKeys19('QuickLearn completed', 1);
      end;
    end;
  end;
end;


procedure ScriptUIUpdateSelect;
var
  Value: byte;
  Temp5: TByteArray1;
  Temp6: TStr79;
  Temp7: TStr79;
  Value3: byte absolute Temp6;

begin
  Value3 := 0;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), UserArea31, UserArea32, 3, 0, HostArea11, ' Script Manager ');
  UserArea95 := UserArea31;
  ProcessWindows(4, 1, 4, 23, ord(UserArea12));
  WriteAt(4, 0, UserArea8);
  WriteAt(4, 24, UserArea9);
  ProcessWindows(15, 1, 15, 23, ord(UserArea12));
  WriteAt(15, 0, UserArea8);
  WriteAt(15, 24, UserArea9);
  WriteAt(0, 21, UserArea13+RepeatChar(ord(ProtArea), 78)+UserArea14);
  WriteAt(4, 21, 'Å');
  WriteAt(15, 21, 'Å');
  UserArea95 := UserArea32;
  for Value := 1 to 20 do begin
    WriteColourAt(2, Value, ModeArea39, CnstArea57View[Value].a);     { Display the text with its screen attribute. }
    WriteColourAt(6, Value, UserArea33, CnstArea100View[Value].a);
    WriteColourAt(17, Value, UserArea32, CnstArea101View[Value]);
  end;
  WriteColourAt(2, 22, char(SetuArea20), 'R');
  WriteAt(2, 23, 'E');
  WriteColourAt(6, 22, UserArea33, 'Run');
  WriteAt(6, 23, 'Edit');
  WriteColourAt(17, 22, UserArea32, 'Select from directory and execute script');
  WriteAt(17, 23, 'Select from directory and edit script');
  UserArea95 := UserArea31;
  WriteAt(17, 21, '´ E Edit Ã');
  ColourRect(18, 21, 25, 21, ord(HostArea11));
  { Display the text with its screen attribute. }
  WriteColourAt(17, 24, UserArea31, ModeArea3+' Alt: E=Edit L=QuickLearn R=Run J=DOS F=Filemanager '+ModeArea2);
  ColourRect(18, 24, 69, 24, ord(HostArea11));
  repeat
    for Value := 1 to 20 do begin
      CnstArea3View[Value] := CnstArea57View[Value].a;
    end;
    SetuArea9 := 0;
    SetuArea16 := 0;
    ModeArea := 1;
    ModeArea36 := 20643909;
    SetuArea17 := 18940196;
    SetuArea18 := 18022674;
    ModeArea38 := 19267870;
    UserArea20 := 339;
    { Check the keyboard input. }
    LastKey := PickItem(1, 23, ScriArea7, ord(UserArea34), 5, 14, 0);
    if LastKey=286 then begin
      RunSmartPad4;
    end else if LastKey=275 then begin
      if (ScriArea7<=20) and (CnstArea100View2[ScriArea7].a<>0) then begin
        Temp6 := CnstArea100View[ScriArea7].a;
        LastKey := 27;
      end else begin
        ScriArea7 := 22;
        LastKey := 13;
      end;
    end else if LastKey=339 then begin
      if (ScriArea7<=20) and ConfirmChoice('Delete entry', 0, 1) then begin
        with PView(@CnstArea57View[ScriArea7].a)^ do begin
          FieldValue := 32;
          FieldValue2 := 0;
          FieldValue3 := 0;
          WriteColourAt(2, ScriArea7, ModeArea39, ' ');               { Display the text with its screen attribute. }
          WriteColourAt(6, ScriArea7, UserArea33, '        ');
          WriteColourAt(17, ScriArea7, UserArea32, RepeatChar(32, 40));
        end;
      end;
    end else if LastKey=274 then begin
      if (ScriArea7<=20) and (CnstArea100View2[ScriArea7].a<>0) then begin
        ReportDialogsEditor(ScriArea5+ApmiApmoGetApmiApmo4(CnstArea100View[ScriArea7].a, 'TSL'));
        LastKey := 0;
      end else begin
        LastKey := 69;                                                { Check the keyboard input. }
      end;
    end else if LastKey=289 then begin
      Temp7 := ShellDirectory;
      ShellDirectory := FExpand(ScriArea5);
      ChangeFileMgr(1);
      ShellDirectory := Temp7;
      LastKey := 0;
    end else if LastKey=292 then begin
      TermKeysUpdateDirectory(ScriArea5, SwapMode);
      LastKey := 0;                                                   { Check the keyboard input. }
    end else if LastKey=315 then begin
      LastKey := TermKeysGetTermKeys30(ScriArea6, 'Search string', 20, SetuArea);
      if LastKey<>27 then begin
        SetHelpTopic('PRSCRIPT.HLP', ScriArea6);
        SetuArea11 := ScriArea6;
        SetupIntlUpdateSetupIntl15;
      end;
      LastKey := 0;
    end;
    if (LastKey=13) or (LastKey=69) then begin                        { Check the keyboard input. }
      case ScriArea7 of
        1..20: begin
          if LastKey=13 then begin
            Temp6 := CnstArea100View[ScriArea7].a;
            if Value3<>0 then begin
              LastKey := 27;
            end;
          end else if LastKey=69 then begin
            PbFiArea2 := CnstArea57View[ScriArea7].a;
            UserArea6 := 1;
            { Check the keyboard input. }
            LastKey := WinPickGetWinPick22(2, ScriArea7, ModeArea39, char(SetuArea20), 1, PbFiArea2, SetuArea-[69]);
            if LastKey=13 then begin
              CnstArea57View[ScriArea7].a := UserArea16;
              PbFiArea2Ch := chr(0);
              ModemEdUpdateModemEd21('Scripts', ScriArea5, 'TSL', 1, PbFiArea2);
              if PbFiArea2Ch<>#0 then begin
                CnstArea100View[ScriArea7].a := copy(PbFiArea2+'.', 1, pos('.', PbFiArea2+'.')-1);
                LastKey := GetTermEng3(6, ScriArea7, 8, CnstArea100View[ScriArea7].a);
                UserArea6 := 0;
                if LastKey=13 then begin
                  { Check the keyboard input. }
                  LastKey := WinPickGetWinPick22(17, ScriArea7, UserArea32, char(SetuArea20), 40,
  CnstArea101View2[ScriArea7].a, SetuArea);
                end;
              end;
            end;
            UserArea6 := 0;
            LastKey := 0;
          end;
        end;
        22: begin
          if LastKey<>69 then begin
            PbFiArea2Ch := chr(0);
            ModemEdUpdateModemEd21('Scripts', ScriArea5, 'TS?', 1, PbFiArea2);
            if PbFiArea2Ch<>#0 then begin
              Temp6 := PbFiArea2;
              LastKey := 27;                                          { Check the keyboard input. }
            end;
          end;
        end;
        23: begin
          if LastKey<>69 then begin
            PbFiArea2Ch := chr(0);
            ModemEdUpdateModemEd21('Scripts', ScriArea5, 'TSL', 1, PbFiArea2);
            if PbFiArea2Ch<>#0 then begin
              ReportDialogsEditor(ScriArea5+ApmiApmoGetApmiApmo4(PbFiArea2, 'TSL'));
            end;
            LastKey := 0;                                             { Check the keyboard input. }
          end;
        end;
      end;
    end;
  until (LastKey=27) or (LastKey=294);
  CloseWindow;
  if LastKey=294 then begin
    ScriptUIWriteClose;
  end else if Value3<>0 then begin
    ScriptUIGetRun(Temp6, '');
  end;
end;

end.
