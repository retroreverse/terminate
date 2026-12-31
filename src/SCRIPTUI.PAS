{ Script engine: run and QuickLearn. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ScriptUI;
interface
uses Imports;
function ScriptUIGetRun(Arg3: TStr79; Arg2: string): byte;
procedure ScriptUIWriteClose;
procedure ScriptUIUpdateSelect;
implementation

{ Update Addr, WindArea4, DgroArea300 and call TermKeysUpdateTermKeys19. }
function ScriptUIGetRun(Arg3: TStr79; Arg2: string): byte;
var
  Value: byte;
  Temp: TByteArray1;  { temp }
  Addr: pointer;  { addr }
  Temp2: TByteArray2;  { temp2 }
  ArgView: byte absolute Arg3;

begin
  ScriptUIGetRun := 0;
  if ArgView<>0 then begin
    if sptr<10000 then begin
      TermKeysUpdateTermKeys19('Out of stack cannot run: '+Arg3, 1);
    end else begin
      Addr := pointer(ScriCompGetScriComp(ScriArea6+Arg3));
      if Addr=nil then begin
        WindArea4 := WindArea3;
        Value := WindArea3;
        DgroArea300 := ApmiApmoGetApmiApmo7(Arg3);
        inc(StarArea28);
        FaxCommGetFaxComm4(ScriArea6+Arg3, Arg2);
        dec(StarArea28);
        DgroArea300Value := 0;
        WindArea4 := 0;
        while WindArea3>Value do begin
          CloseWindow;
        end;
        RunWindows3;
        ScriptUIGetRun := 1;
        LastKey := 0;                                                 { Check the keyboard input. }
      end else begin
        SessArea5 := 290;
      end;
    end;
  end;
end;


{ Write "% PreScription quicklearn script recorded by Terminate" and other text. }
procedure ScriptUIWriteClose;
var
  Value2: TByteArray1;
  Temp3: TStr12;  { argument to pos }
  Temp4: TByteArray8;  { temp4 }
  Value3: byte absolute Temp3;

begin
  Value3 := 0;
  ModemEdUpdateModemEd21('Scripts', ScriArea6, 'TSL', 1, Value3);
  if Value3<>0 then begin
    if pos('.', Temp3)=0 then begin                                   { Locate the text in the string. }
      Temp3 := Temp3+'.TSL';
    end;
    assign(ScriArea9, ScriArea6+Temp3);
    reset(ScriArea9);
    if ioresult=0 then begin
      close(ScriArea9);
      if not ConfirmChoice(Temp3+' exist overwrite ?', 0, 0) then begin
        exit;
      end;
    end;
    rewrite(ScriArea9);                                               { Start a new file. }
    if ioresult<>0 then begin
      TermKeysUpdateTermKeys19('Unable to write to file', 1);
    end else begin
      close(ScriArea9);
      erase(ScriArea9View);
      NodeArea8 := ioresult;
      if not RunPickCall4(PbSeArea417, NodeArea17, PbSeArea418, FileArea19, FileArea20, 0) or not ConfirmChoice(
    'QuickLearn is ready to dial, proceed ?', 0, 1) then begin
        exit;
      end;
      UserProfUpdateUserProf4(LongStr(FileArea20));
      UserProfUpdateUserProf15(1);
      if DosStatus<>1 then begin                                      { Check the DOS return code. }
        close(ScriArea9);
        erase(ScriArea9View);
        NodeArea8 := ioresult;
        TermKeysUpdateTermKeys19('No connection QuickLearn aborted', 1);
      end else begin
        rewrite(ScriArea9);
        {$I+}writeln(ScriArea9, '% PreScription quicklearn script recorded by Terminate '+MenuFmtGetMenuFmt6+' '+
  MenuFmtReadTime2); {$I-}
        {$I+}writeln(ScriArea9, '% (Please note that this file will need editing'#13#10); {$I-}
        {$I+}writeln(ScriArea9, 'Dial ', FileArea20); {$I-}
        {$I+}writeln(ScriArea9, 'If IOResult=0'); {$I-}
        {$I+}writeln(ScriArea9, '  Goto NoConnect'); {$I-}
        {$I+}writeln(ScriArea9, 'Endif'#13#10); {$I-}
        ScriArea2 := 1;
        EngArea18 := 0;
        fillchar(EngArea19, 81, 0);                                   { Initialise the work area. }
        EngArea19 := 80;
        repeat
          CloseDownload;
        until not GetApCom3(longint(EngArea8)) or (FaxCArea13<>0);
        ScriArea2 := 0;
        FaxCArea13 := 0;
        {$I+}writeln(ScriArea9, #13#10'Hangup'); {$I-}
        {$I+}writeln(ScriArea9, 'Goto End'#13#10); {$I-}
        {$I+}writeln(ScriArea9, ':StringTimeout'); {$I-}
        {$I+}writeln(ScriArea9, '  ClearScreen'); {$I-}
        {$I+}writeln(ScriArea9, '  PrintLn "Script timed out waiting for string"'); {$I-}
        {$I+}writeln(ScriArea9, '  Goto End'#13#10); {$I-}
        {$I+}writeln(ScriArea9, ':NoConnect'); {$I-}
        {$I+}writeln(ScriArea9, '  PrintLn "Connection aborted"'); {$I-}
        {$I+}writeln(ScriArea9, '  Hangup'); {$I-}
        {$I+}writeln(ScriArea9, '  Goto End'#13#10); {$I-}
        {$I+}writeln(ScriArea9, ':End'); {$I-}
        {$I+}close(ScriArea9); {$I-}
        TermKeysUpdateTermKeys19('QuickLearn completed', 1);
      end;
    end;
  end;
end;


{ Dispatch on ScriArea8 and call OpenWindow, ProcessWindows. }
procedure ScriptUIUpdateSelect;
var
  Value2: byte;
  Temp5: TByteArray1;  { temp5 }
  Temp6: TStr79;  { argument to ScriptUIGetRun }
  Temp7: TStr79;  { temp7 }
  Value4: byte absolute Temp6;

begin
  Value4 := 0;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), UserArea26, UserArea28, 3, 0, UserArea27, ' Script Manager ');
  UserArea76 := UserArea26;
  ProcessWindows(4, 1, 4, 23, ord(DialArea4));
  WriteAt(4, 0, ModeArea2);
  WriteAt(4, 24, ModeArea3);
  ProcessWindows(15, 1, 15, 23, ord(DialArea4));
  WriteAt(15, 0, ModeArea2);
  WriteAt(15, 24, ModeArea3);
  WriteAt(0, 21, UserArea11+RepeatChar(ord(UserArea10), 78)+SmarArea3);
  WriteAt(4, 21, 'Å');
  WriteAt(15, 21, 'Å');
  UserArea76 := UserArea28;
  for Value2 := 1 to 20 do begin
    { Display the text with its screen attribute. }
    WriteColourAt(2, Value2, ModeArea37, CnstArea57View[Value2].a);
    WriteColourAt(6, Value2, SetuArea17, CnstArea110View[Value2].a);
    WriteColourAt(17, Value2, UserArea28, CnstArea111View[Value2]);
  end;
  WriteColourAt(2, 22, char(SetuArea18), 'R');
  WriteAt(2, 23, 'E');
  WriteColourAt(6, 22, SetuArea17, 'Run');
  WriteAt(6, 23, 'Edit');
  WriteColourAt(17, 22, UserArea28, 'Select from directory and execute script');
  WriteAt(17, 23, 'Select from directory and edit script');
  UserArea76 := UserArea26;
  WriteAt(17, 21, '´ E Edit Ã');
  ColourRect(18, 21, 25, 21, ord(UserArea27));
  { Display the text with its screen attribute. }
  WriteColourAt(17, 24, UserArea26, HostArea4+' Alt: E=Edit L=QuickLearn R=Run J=DOS F=Filemanager '+HostArea3);
  ColourRect(18, 24, 69, 24, ord(UserArea27));
  repeat
    for Value2 := 1 to 20 do begin
      CnstArea3View[Value2] := CnstArea57View[Value2].a;
    end;
    SetuArea9 := 0;
    SetuArea14 := 0;
    ModeArea := 1;
    ModeArea35 := 20643909;
    SetuArea15 := 18940196;
    SetuArea16 := 18022674;
    ModeArea36 := 19267870;
    UserArea16 := 339;
    { Check the keyboard input. }
    LastKey := PickItem(1, 23, ScriArea8, ord(ModeArea38), 5, 14, 0);
    if LastKey=286 then begin
      RunSmartPad4;
    end else if LastKey=275 then begin
      if (ScriArea8<=20) and (CnstArea110View2[ScriArea8].a<>0) then begin
        Temp6 := CnstArea110View[ScriArea8].a;
        LastKey := 27;
      end else begin
        ScriArea8 := 22;
        LastKey := 13;
      end;
    end else if LastKey=339 then begin
      if (ScriArea8<=20) and ConfirmChoice('Delete entry', 0, 1) then begin
        with PView(@CnstArea57View[ScriArea8].a)^ do begin
          FieldValue := 32;
          FieldValue2 := 0;
          FieldValue3 := 0;
          WriteColourAt(2, ScriArea8, ModeArea37, ' ');               { Display the text with its screen attribute. }
          WriteColourAt(6, ScriArea8, SetuArea17, '        ');
          WriteColourAt(17, ScriArea8, UserArea28, RepeatChar(32, 40));
        end;
      end;
    end else if LastKey=274 then begin
      if (ScriArea8<=20) and (CnstArea110View2[ScriArea8].a<>0) then begin
        ReportDialogsEditor(ScriArea6+ApmiApmoGetApmiApmo4(CnstArea110View[ScriArea8].a, 'TSL'));
        LastKey := 0;
      end else begin
        LastKey := 69;                                                { Check the keyboard input. }
      end;
    end else if LastKey=289 then begin
      Temp7 := ShellDirectory;
      ShellDirectory := FExpand(ScriArea6);
      ChangeFileMgr(1);
      ShellDirectory := Temp7;
      LastKey := 0;
    end else if LastKey=292 then begin
      TermKeysUpdateDirectory(ScriArea6, SwapMode);
      LastKey := 0;                                                   { Check the keyboard input. }
    end else if LastKey=315 then begin
      SetuArea8 := 1;
      LastKey := TermKeysGetTermKeys30(ScriArea7, 'Search string', 20, SetuArea);
      SetuArea8 := 0;
      if LastKey<>27 then begin
        SetHelpTopic('PRSCRIPT.HLP', ScriArea7);
        SetuArea11 := ScriArea7;
        ScriArea := 1;
        SetupIntlUpdateSetupIntl15;
        ScriArea := 0;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
    if (LastKey=13) or (LastKey=69) then begin
      case ScriArea8 of
        1..20: begin
          if LastKey=13 then begin
            Temp6 := CnstArea110View[ScriArea8].a;
            if Value4<>0 then begin
              LastKey := 27;
            end;
          end else if LastKey=69 then begin
            PbFiArea2 := CnstArea57View[ScriArea8].a;
            SetuArea8 := 1;
            { Check the keyboard input. }
            LastKey := WinPickGetWinPick22(2, ScriArea8, ModeArea37, char(SetuArea18), 1, PbFiArea2, SetuArea-[69]);
            if LastKey=13 then begin
              CnstArea57View[ScriArea8].a := HostArea11;
              PbFiArea2Ch := chr(0);
              ModemEdUpdateModemEd21('Scripts', ScriArea6, 'TSL', 1, PbFiArea2);
              if PbFiArea2Ch<>#0 then begin
                CnstArea110View[ScriArea8].a := copy(PbFiArea2+'.', 1, pos('.', PbFiArea2+'.')-1);
                LastKey := GetTermEng3(6, ScriArea8, 8, CnstArea110View[ScriArea8].a);
                SetuArea8 := 0;
                if LastKey=13 then begin
                  { Check the keyboard input. }
                  LastKey := WinPickGetWinPick22(17, ScriArea8, UserArea28, char(SetuArea18), 40,
  CnstArea111View2[ScriArea8].a, SetuArea);
                end;
              end;
            end;
            SetuArea8 := 0;
            LastKey := 0;
          end;
        end;
        22: begin
          if LastKey<>69 then begin
            PbFiArea2Ch := chr(0);
            ModemEdUpdateModemEd21('Scripts', ScriArea6, 'TS?', 1, PbFiArea2);
            if PbFiArea2Ch<>#0 then begin
              Temp6 := PbFiArea2;
              LastKey := 27;                                          { Check the keyboard input. }
            end;
          end;
        end;
        23: begin
          if LastKey<>69 then begin
            PbFiArea2Ch := chr(0);
            ModemEdUpdateModemEd21('Scripts', ScriArea6, 'TSL', 1, PbFiArea2);
            if PbFiArea2Ch<>#0 then begin
              ReportDialogsEditor(ScriArea6+ApmiApmoGetApmiApmo4(PbFiArea2, 'TSL'));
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
  end else if Value4<>0 then begin
    ScriptUIGetRun(Temp6, '');
  end;
end;

end.
