{ Error handlers. }
{$G+,A+}
unit ErroAddr;
interface
uses TTypes, TermVars, Dos, TermCnst, Dialogs, DosUti29, PhoneUI, TermKeys, DosUti26, ColoSele, DosUti28, ErrTrap,
  StriMess;
type
  PByte = ^Byte;
var
  ErroArea9File: Text absolute ErroArea9;
  PhonArea18Text: String absolute PhonArea18;
  LogCArea2Text: String absolute LogCArea2;
  ExitCodew: Word absolute ExitCode;
  SeleAreaValue: Byte absolute SeleArea;
  ErrorBoundsValue: Byte absolute ErrorBounds;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  MainArea6Value: Byte absolute MainArea6;
procedure SetLog;
procedure WriteError;
function ErroAddrWriteError: Byte;
procedure UpdateErroAddr;
implementation

{$F+}
procedure SetLog;
begin
  Assign(ErroArea9File, PhonArea18Text+'ERRORS.LOG');                 { Associate the file with its DOS name. }
  Append(ErroArea9File);
  KeysArea22 := IOResult;
  if KeysArea22 <> 0 then
  begin
    Rewrite(ErroArea9File);
    KeysArea22 := IOResult;
  end;
end;

{$F+}
procedure WriteError;
begin
  SetLog;
  if KeysArea22 = 0 then
  begin
    WriteLn(ErroArea9File, ClearStriMess(196, 80));                   { Finish the output line. }
    for SetuArea9 := 0 to ScreenRows - 1 do
    begin
      LogCArea2 := 0;
      for WritArea38 := 0 to ScreenCols - 1 do
      begin
        LogCArea2Text := LogCArea2Text+Chr(Mem[VideoSeg: ScreenCols * SetuArea9 shl 1 + WritArea38 shl 1]);
      end;
      WriteLn(ErroArea9File, LogCArea2Text);
    end;
    { Finish the output line. }
    WriteLn(ErroArea9File, #10+ReadDateDosUti28+' '+DosUti28ReadTimeDosUti282+' Version '+KeysArea4+#10);
    WriteLn(ErroArea9File, 'Terminate has discovered a runtime error');
    WriteLn(ErroArea9File, 'Please make a note of the following error and address and what');
    WriteLn(ErroArea9File, 'you where doing when you got this error.');
    WriteLn(ErroArea9File, 'Error '+StriMessGetStriMess2(ExitCode)+' ('+FormatDialogsError(ExitCodew)+') Address '+
  DosUti29GetDosUti292(Seg(PByte(
ErrorAddr)^))+':'+DosUti29GetDosUti292(Ofs(PByte(ErrorAddr)^)));
    WriteLn(ErroArea9File, ClearStriMess(196, 80));
    ColoSeleUpdateColoSele19(PhonArea7, PhonArea8);
    KeysArea22 := IOResult;
    if KeysArea22 = 0 then
    begin
      Close(ErroArea9File);                                           { Release the file handle. }
    end;
    KeysArea22 := IOResult;
  end;
end;

{$F+}
function ErroAddrWriteError: Byte;
var
  Temp: TByteArray3;
  Num: Word;
  Temp2: TByteArray4;
  Value: Byte;
  Value2: Byte;
  Value3: Byte;
  Num2: Word absolute Temp;
begin
  Num := IOResult;                                                    { Check the file operation. }
  if KeysArea <> 0 then
  begin
    ErrorAddr := nil;
    ErroAddrWriteError := 1;
  end
  else if SeleAreaValue <> 0 then
  begin
    Value3 := 112;
    Value2 := 112;
    if ErroArea8 <> 0 then
    begin
      Value2 := 71;
      Value3 := 78;
    end;
    WriteMemory(CentreCol - 38, 2, CentreCol + 38, 14, Value2, Value2, 3, 1, Value3 or 128, ' Script runtime error ');
    ColoSeleUpdateColoSele16(2, 1, Value2, 'Error code : '+StriMessGetStriMess2(ExitCode));
    ColoSeleUpdateColoSele14(2, 2, 'Error text : '+FormatDialogsError(ExitCodew));
    ColoSeleUpdateColoSele14(2, 3, 'Script     : '+StriMessClearStriMess(SeleArea, 10));
    ColoSeleUpdateColoSele14(0, 4, #195+ClearStriMess(196, 75)+#180);
    ColoSeleUpdateColoSele14(2, 5, 'A runtime error is serious and would normally stop a script.');
    ColoSeleUpdateColoSele14(2, 6, ('However, PreScriptions'' integrated '+'errorhandler allows you to continue.'));
    ColoSeleUpdateColoSele14(0, 7, #195+ClearStriMess(196, 75)+#180);
    ColoSeleUpdateColoSele14(2, 8, 'Select action');
    ColoSeleUpdateColoSele14(0, 9, #195+ClearStriMess(196, 75)+#180);
    ColoSeleUpdateColoSele14(2, 10, 'Kill script process');
    ColoSeleUpdateColoSele14(2, 11, 'Continue');
    Value := 1;
    Num2 := DosUti26ClearDosUti26(10, 2, Value, CostArea23, 1, 0, 0);
    ErrorAddr := nil;
    ErroAddrWriteError := 1;
    if Value = 1 then
    begin
      ObjeArea4 := 1;
    end;
    ColoSeleUpdateColoSele28;
  end
  else if ErrorBoundsValue <> 0 then
  begin
    SetLog;
    if KeysArea22 = 0 then
    begin
      { Finish the output line. }
      WriteLn(ErroArea9File, #10+ReadDateDosUti28+' '+DosUti28ReadTimeDosUti282+' Version '+KeysArea4+
  '  Division by zero '+DosUti29GetDosUti292(Seg(PByte(
ErrorAddr)^))+':'+DosUti29GetDosUti292(Ofs(PByte(ErrorAddr)^))+#10);
      KeysArea22 := IOResult;
      if KeysArea22 = 0 then
      begin
        Close(ErroArea9File);
      end;
      KeysArea22 := IOResult;
    end;
    ErrorAddr := nil;
    ErroAddrWriteError := 1;
  end
  else
  begin
    WriteError;
    Value3 := 112;
    Value2 := 112;
    if ErroArea8 <> 0 then
    begin
      Value2 := 71;
      Value3 := 78;
    end;
    WriteMemory(CentreCol - 38, 2, CentreCol + 38, 17, Value2, Value2, 3, 1, Value3 or 128, ' Runtime error ');
    ColoSeleUpdateColoSele16(2, 1, Value2, 'Error code : '+StriMessGetStriMess2(ExitCode));
    ColoSeleUpdateColoSele14(2, 2, 'Error text : '+FormatDialogsError(ExitCodew));
    ColoSeleUpdateColoSele14(2, 3, 'Address    : '+DosUti29GetDosUti292(Seg(PByte(ErrorAddr)^))+':'+DosUti29GetDosUti292(
  Ofs(PByte(ErrorAddr)^)));
    ColoSeleUpdateColoSele14(0, 4, #195+ClearStriMess(196, 75)+#180);
    ColoSeleUpdateColoSele14(2, 5, 'A runtime error is serious and would normally stop a program.');
    ColoSeleUpdateColoSele14(2, 6, ('However, Terminates'' integrated er'+'rorhandler allows you to continue.'));
    ColoSeleUpdateColoSele14(2, 7, 'Screen was saved in ERRORS.LOG');
    ColoSeleUpdateColoSele14(2, 8, 'Please report the error as soon as possible...');
    ColoSeleUpdateColoSele14(0, 9, #195+ClearStriMess(196, 75)+#180);
    ColoSeleUpdateColoSele14(2, 10, 'Select action');
    ColoSeleUpdateColoSele14(0, 11, #195+ClearStriMess(196, 75)+#180);
    ColoSeleUpdateColoSele14(2, 12, 'Save files and shutdown');
    ColoSeleUpdateColoSele14(2, 13, 'Continue');
    ColoSeleUpdateColoSele14(2, 14, 'Exit to DOS without saving');
    Value := 1;
    Num2 := DosUti26ClearDosUti26(12, 3, Value, CostArea23, 1, 0, 0);
    ColoSeleUpdateColoSele28;
    ErrorAddr := nil;
    ErroAddrWriteError := 1;
    LastKey := 0;                                                     { Check the keyboard input. }
    case Value of
      2:
        begin
          Exit;
        end;
      1, 3:
        begin
          ColoSeleUpdateColoSele29;
          if MainArea6Value = 0 then
          begin
            DialogsCallDos3;
            if SetuArea51 <> 0 then
            begin
              TermKeysSetWrite(0);
            end;
            if PhonArea37 <> 0 then
            begin
              DialogsSetClose5;
            end;
            if MainArea10 <> 0 then
            begin
              DialogsWriteBlock;
            end;
          end;
          if (Value = 3) or (MainArea6Value <> 0) then
          begin
            ColoSeleUpdateColoSele2;
            ColoSeleUpdateColoSele19(PhonArea7, PhonArea8);
            DosUti26UpdateDosUti264(PhonArea24);
          end
          else
          begin
            PhoneUIUpdatePhoneUI4;
          end;
          Halt(255);
        end;
    end;
  end;
end;

{$F+}
procedure UpdateErroAddr;
begin
  RunErrorUpdateRunError4(1, @ErroAddrWriteError);
end;

end.
