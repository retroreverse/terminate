{ Report DOS and run-time errors. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ErrTrap;
interface
uses Imports;
procedure RunErrorSetLog;
procedure RunErrorWriteError;
function RunErrorWriteError2: byte;
procedure RunErrorUpdateRunError7;
implementation

{ Associate a path with ErrTArea4. }
procedure RunErrorSetLog;

begin
  assign(ErrTArea4, StarArea19+'ERRORS.LOG');                         { Associate the file with its DOS name. }
  append(ErrTArea4);
  NodeArea8 := ioresult;
  if NodeArea8<>0 then begin
    rewrite(ErrTArea4);
    NodeArea8 := ioresult;
  end;
end;


{ Write "Terminate has discovered a runtime error" and other text. }
procedure RunErrorWriteError;

begin
  RunErrorSetLog;
  if NodeArea8=0 then begin
    writeln(ErrTArea4, RepeatChar(196, 80));                          { Finish the output line. }
    for UserArea12 := 0 to ord(ScreenRows)-1 do begin
      PbFiArea2 := chr(0);
      for CallArea4 := 0 to ord(ScreenCols)-1 do begin
        PbFiArea2Text := PbFiArea2Text+char(mem[VideoSeg: ord(ScreenCols)*UserArea12 shl 1+CallArea4 shl 1]);
      end;
      writeln(ErrTArea4, PbFiArea2Text);
    end;
    writeln(ErrTArea4, #10+MenuFmtGetMenuFmt6+' '+MenuFmtReadTime2+' Version '+FidoArea15+#10);
    writeln(ErrTArea4, 'Terminate has discovered a runtime error');
    { Finish the output line. }
    writeln(ErrTArea4, 'Please make a note of the following error and address and what');
    writeln(ErrTArea4, 'you where doing when you got this error.');
    writeln(ErrTArea4, 'Error '+LongStr(ErrTArea2)+' ('+FormatDialogsError(ErrTArea2)+') Address '+VideHelpGetVideHelp2(
  seg(PByte(ErrTArea3)^))+':'+
    VideHelpGetVideHelp2(ofs(PByte(ErrTArea3)^)));
    writeln(ErrTArea4, RepeatChar(196, 80));
    SetCursorPos(StarArea4, StarArea5);
    NodeArea8 := ioresult;
    if NodeArea8=0 then begin
      close(ErrTArea4);
    end;
    NodeArea8 := ioresult;                                            { Check the file operation. }
  end;
end;


{ Dispatch on Temp3.f and call OpenWindow, WriteColourAt. }
function RunErrorWriteError2: byte;
var
  Temp: TByteArray1;  { temp }
  Num: word;
  Num2: word;
  Temp2: TByteArray6;  { temp2 }
  Value: byte;
  Value2: byte absolute Temp2;
  Temp3: TFields absolute Temp2;

begin
  Num2 := ioresult;                                                   { Check the file operation. }
  if ScrArea3<>0 then begin
    ErrTArea3 := nil;
    RunErrorWriteError2 := 1;
  end else if DgroArea300<>0 then begin
    if (ErrTArea2=200) and (sptr<2048) then begin
      ErrTArea2 := 202;
    end;
    Value := 112;
    Value2 := 112;
    if ErrTArea then begin
      Value2 := 71;
      Value := 78;
    end;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-38, 2, char(CentreCol+38), char(15), char(Value2), char(Value2), 3, 1, char(Value or 128),
    ' Script runtime error ');
    WriteColourAt(2, 1, char(Value2), 'Error code : '+LongStr(ErrTArea2));
    WriteAt(2, 2, 'Error text : '+FormatDialogsError(ErrTArea2));
    WriteAt(2, 3, 'Script     : '+PadRight(DgroArea300View, 10));
    WriteAt(2, 4, 'Address    : '+VideHelpGetVideHelp2(seg(PByte(ErrTArea3)^))+':'+VideHelpGetVideHelp2(ofs(PByte(
  ErrTArea3)^)));
    WriteAt(0, 5, 'Ã'+RepeatChar(196, 75)+'´');
    WriteAt(2, 6, 'A runtime error is serious and would normally stop a script.');
    WriteAt(2, 7, 'However, PreScriptions'' integrated errorhandler allows you to continue.');
    WriteAt(0, 8, 'Ã'+RepeatChar(196, 75)+'´');
    WriteAt(2, 9, 'Select action');
    WriteAt(0, 10, 'Ã'+RepeatChar(196, 75)+'´');
    WriteAt(2, 11, 'Kill script process');
    WriteAt(2, 12, 'Continue');
    Temp3.f := 1;
    Num := PickItem(11, 2, Temp3.f, ord(ModeArea38), 1, 0, 0);
    ErrTArea3 := nil;
    RunErrorWriteError2 := 1;
    if Temp3.f=1 then begin
      FaxCArea13 := 1;
    end;
    CloseWindow;
  end else if DgroArea25<>0 then begin
    RunErrorSetLog;
    if NodeArea8=0 then begin
      { Finish the output line. }
      writeln(ErrTArea4, #10+MenuFmtGetMenuFmt6+' '+MenuFmtReadTime2+' Version '+FidoArea15+'  Division by zero '+
  VideHelpGetVideHelp2(seg(PByte(ErrTArea3)^))+
    ':'+VideHelpGetVideHelp2(ofs(PByte(ErrTArea3)^))+#10);
      NodeArea8 := ioresult;
      if NodeArea8=0 then begin
        close(ErrTArea4);
      end;
      NodeArea8 := ioresult;
    end;
    ErrTArea3 := nil;
    RunErrorWriteError2 := 1;
  end else begin
    RunErrorWriteError;
    Value := 112;
    Value2 := 112;
    if ErrTArea then begin
      Value2 := 71;
      Value := 78;
    end;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-38, 2, char(CentreCol+38), char(17), char(Value2), char(Value2), 3, 1, char(Value or 128),
  ' Runtime error ');
    WriteColourAt(2, 1, char(Value2), 'Error code : '+LongStr(ErrTArea2));
    WriteAt(2, 2, 'Error text : '+FormatDialogsError(ErrTArea2));
    WriteAt(2, 3, 'Address    : '+VideHelpGetVideHelp2(seg(PByte(ErrTArea3)^))+':'+VideHelpGetVideHelp2(ofs(PByte(
  ErrTArea3)^)));
    WriteAt(0, 4, 'Ã'+RepeatChar(196, 75)+'´');
    WriteAt(2, 5, 'A runtime error is serious and would normally stop a program.');
    WriteAt(2, 6, 'However, Terminates'' integrated errorhandler allows you to continue.');
    WriteAt(2, 7, 'Screen was saved in ERRORS.LOG');
    WriteAt(2, 8, 'Please report the error as soon as possible...');
    WriteAt(0, 9, 'Ã'+RepeatChar(196, 75)+'´');
    WriteAt(2, 10, 'Select action');
    WriteAt(0, 11, 'Ã'+RepeatChar(196, 75)+'´');
    WriteAt(2, 12, 'Save files and shutdown');
    WriteAt(2, 13, 'Continue');
    WriteAt(2, 14, 'Exit to DOS without saving');
    Temp3.f := 1;
    Num := PickItem(12, 3, Temp3.f, ord(ModeArea38), 1, 0, 0);
    CloseWindow;
    ErrTArea3 := nil;
    RunErrorWriteError2 := 1;
    LastKey := 0;                                                     { Check the keyboard input. }
    case Temp3.f of
      2: begin
        exit;
      end;
      1, 3: begin
        WindowsUpdateWindows45;
        if StarArea26=0 then begin
          DialogsCallDos3;
          if SetuArea57<>0 then begin
            TermKeysSetWrite(0);
          end;
          if StarArea45<>0 then begin
            DialogsSetClose5;
          end;
          if SetuArea62<>0 then begin
            DialogsWriteBlock;
          end;
        end;
        if (Temp3.f=3) or (StarArea26<>0) then begin
          PositionWindows2;
          SetCursorPos(StarArea4, StarArea5);
          SetWinPick3(ord(StarArea24));
        end else begin
          RunStartup3;
        end;
        halt(255);
      end;
    end;
  end;
end;


{ Call UpdateBitCrc. }
procedure RunErrorUpdateRunError7;

begin
  UpdateBitCrc(1, @RunErrorWriteError2);
end;

end.
