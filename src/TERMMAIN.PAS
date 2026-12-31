{ The terminal session and the DOS shell. }
{$G+,A+}
unit TermMain;
interface
uses TTypes, TermVars, Dos, TermCnst, ModemEd, Dialogs, TermKeys, SeleDire, CpuProbe, ClosRe10, DosUti26, ColoSele,
  DosUti28, ExecSwap, DownAsci, WritRese, SoundQ, DosUti27, MousAsse, StriMess, StriHelp, OpCrt;
type
  TItem = record v: Byte; x: array[1..55] of Byte end;
  TItems = array[0..1159] of TItem;
var
  SwapSize: Longint absolute SwapBytes;                           { Amount to swap }
  SwapToXms: Byte absolute ExecArea21;                            { Use extended memory }
  DosStatus: Word absolute DosError;                              { DOS result code }
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  AllCharsView: TSet32 absolute AllChars;
  MainArea6Value: Byte absolute MainArea6;
  SetuArea10Ptr: Pointer absolute SetuArea10;
  MainArea8Word: Word absolute MainArea8;
  BaudRatesPtr: Pointer absolute BaudRates;
  MainArea14View: TCallBack absolute MainArea14;
  MainArea13View: TCallBack2 absolute MainArea13;
  ExitAddress: Longint absolute ExitProc;                         { Previous termination routine }
  PhonArea18Text: String absolute PhonArea18;
  ShellDirectory: TStr60 absolute ClosArea127;                    { Working directory for DOS }
  ClosArea127Text: String absolute ClosArea127;
  MainArea15View: TCallBack3 absolute MainArea15;
  MainArea12View: TCallBack4 absolute MainArea12;
  PhonArea17Value: Byte absolute PhonArea17;
  MainArea7View: TItems absolute MainArea7;
procedure ReportSwapProgress(Action: Byte; Count: Word);
function RunExternalProgram(Command: String; Arguments: String; SwapOut: Byte; WaitForReturn: Word; RestoreDir: Byte):
  Byte;
procedure RunTerminate;
procedure LinkTermMain;
implementation
{$F-} function GetTermMain(var Arg2; Arg6: Word): Byte; forward;

{$F+}
{ Show where the program will wait while DOS is active. }
procedure ReportSwapProgress(Action: Byte; Count: Word);
begin
  case Action of
    0:
      begin
        Write('Swapping ', SwapSize div 1024, 'kb to ');
        if SwapToEms <> 0 then
        begin
          WriteLn('EMS');
        end
        else if SwapToXms <> 0 then
        begin
          WriteLn('XMS');                                             { Finish the output line. }
        end
        else if SwapToDisk <> 0 then
        begin
          WriteLn('Disk');
        end;
      end;
    1:
      begin
      end;
    2:
      begin
      end;
    3:
      begin
      end;
  end;
end;

{$F-}
function GetTermMain(var Arg2; Arg6: Word): Byte;
var
  Value: Byte;
begin
  GetTermMain := 0;
  Value := Pos('!25', String(Arg2));                                  { Locate the text in the string. }
  if Value <> 0 then
  begin
    Delete(String(Arg2), Value, 3);
    ColoSeleUpdateColoSele4;
    GetTermMain := 1;
  end;
  Value := Pos('!30', String(Arg2));
  if Value <> 0 then
  begin
    Delete(String(Arg2), Value, 3);                                   { Remove characters from the string. }
    ColoSeleUpdateColoSele5;
    GetTermMain := 1;
  end;
  Value := Pos('!43', String(Arg2));
  if Value = 0 then
  begin
    Value := Pos('!50', String(Arg2));
  end;
  if Value <> 0 then
  begin
    Delete(String(Arg2), Value, 3);                                   { Remove characters from the string. }
    ColoSeleUpdateColoSele6;
    GetTermMain := 1;
  end;
end;

{$F+}
{ Save the display and communications state around the DOS call. }
function RunExternalProgram(Command: String; Arguments: String; SwapOut: Byte; WaitForReturn: Word; RestoreDir: Byte):
  Byte;
var
  Total: Longint;
  Num: Word;
  Value2: Byte;
  Value3: Byte;
  Value4: Byte;
  Value5: Byte;
  Value6: Byte;
  Temp: TStr80;
  Temp2: TByteArray12;
  Temp3: TByteArray2;
  Temp4: TStr51;
  Value7: Byte absolute Temp4;
  Value8: Byte absolute Temp3;
  Value9: Byte absolute Temp2;
  Temp5: TStr79 absolute Temp;
  Idx: Integer absolute Num;
  Value10: Byte absolute Arguments;
  Value11: Byte absolute WaitForReturn;
  Value12: Byte absolute Command;
begin
  if SetuArea74 <> 0 then
  begin
    CpuProbeUpdateCpuProbe15;
  end;
  RunExternalProgram := 0;
  DosStatus := 0;                                                     { Check the DOS return code. }
  Num := Pos('!Q', StriHelpGetStriHelp12(Arguments));
  if Num = 0 then
  begin
    Value2 := 0;
  end
  else
  begin
    Delete(Arguments, Num, 2);
    Value7 := 0;
    { Check the keyboard input. }
    LastKey := TermKeysGetTermKeys17(Value7, 'Enter string', 50, AllCharsView);
    Insert(Temp4, Arguments, Num);
    if LastKey <> 13 then
    begin
      RunExternalProgram := 1;
      Exit;
    end;
  end;
  Num := Pos('@SCRIPT', StriHelpGetStriHelp12(Command+' '+Arguments));
  if Num <> 0 then
  begin
    Arguments := Command+' '+Arguments;
    Delete(Arguments, Num, 7);                                        { Remove characters from the string. }
    Arguments := StriMessGetStriMess16(StriMessGetStriMess17(StriMessGetStriMess38(TermKeysGetTermKeys13(Arguments))));
    TermKeysUpdateTermKeys10(Value10, 255, SwapOut, Value11);
    Value8 := GetTermMain(Value10, 255);
    UpdateSeleDire(StriMessGetStriMess29(Arguments, 1), StriMessGetStriMess16(StriMessGetStriMess30(Arguments, 1)));
  end
  else
  begin
    MemL[Seg0040: 240] := -1413825858;
    Value5 := ScreenRows;
    Value6 := ScreenCols;                                             { Allow for the width of the current screen. }
    WriteMemory(1, 1, ScreenCols, ScreenRows, 7, 7, 0, 0, 0, '');
    if MousArea8 <> 0 then
    begin
      MousAsseUpdateMousAsse;
      MousAsseUpdateMousAsse5;
    end;
    DialogsCallDos3;
    CostArea99 := 7;
    ColoSeleUpdateColoSele2;
    ColoSeleUpdateColoSele21;
    if MainArea6Value = 0 then
    begin
      TermKeysCloseClose;
      if MainArea9 <> 0 then
      begin
        if MainArea10 <> 0 then
        begin
          DialogsWriteBlock;
        end;
        FreeMem(SetuArea10Ptr, MainArea8Word);                        { Return the work area to the heap. }
        FreeMem(BaudRatesPtr, MainArea8Word);
      end;
      MainArea14View(WritArea15, Value9);
      if MainArea7View[FileArea52].v <> 0 then
      begin
        WritReseUpdateWritRese21;
      end
      else
      begin
        MainArea13View(WritArea15, 0);
      end;
      SoundQSetVector2(0);
    end;
    Total := ExitAddress;
    Num := Pos('!E', StriHelpGetStriHelp12(Arguments));               { Locate the text in the string. }
    if Num <> 0 then
    begin
      Delete(Arguments, Num, 2);
    end;
    if (Value12 = 0) and (Num <> 0) then
    begin
      StriMessGetStriMess16(Arguments);
      Command := FSearch(StriMessGetStriMess29(Arguments, 1), GetEnv('PATH'));
      if Value12 = 0 then
      begin
        Command := FExpand(StriMessGetStriMess29(Arguments, 1));
      end;
      Arguments := StriMessGetStriMess30(Arguments, 1);
    end;
    Num := Pos('!CD', StriHelpGetStriHelp12(Arguments));              { Locate the text in the string. }
    if Num = 0 then
    begin
      Value2 := 0;
    end
    else
    begin
      Value2 := 1;
      Delete(Arguments, Num, 3);
      if Value12 = 0 then
      begin
        ChangeClosRe10(ClosRe10GetClosRe102(StriMessGetStriMess29(Arguments, 1)));
      end
      else
      begin
        ChangeClosRe10(ClosRe10GetClosRe102(StriMessGetStriMess29(Command, 1)));
      end;
    end;
    if Value12 = 0 then
    begin
      Command := GetEnv('COMSPEC');
      if Value10 <> 0 then
      begin
        Command := Command+' /C';
      end;
    end;
    Value8 := GetTermMain(Value10, 255);
    if MainArea11 <> 0 then
    begin
      ColoSeleUpdateColoSele26(1, 2, ScreenCols, 6, InfoArea8, 0, 1);
      ColoSeleUpdateColoSele14(2, 2, 'Program     '#179' '+StriMessGetStriMess16(StriMessGetStriMess38(Command)));
      ColoSeleUpdateColoSele14(2, 3, 'Parameters  '#179' '+StriMessGetStriMess16(StriMessGetStriMess45('!W',
  StriMessGetStriMess45('!M', StriMessGetStriMess45('!w', StriMessGetStriMess45('!m',
StriMessGetStriMess38(TermKeysGetTermKeys13(Arguments))))))));
    end;
    Arguments := StriMessGetStriMess17(StriMessGetStriMess38(TermKeysGetTermKeys13(Command+' '+Arguments)));
    TermKeysUpdateTermKeys10(Value10, 255, SwapOut, Value11);
    Arguments := StriMessGetStriMess13(Arguments, [1], 33);
    if MainArea11 <> 0 then
    begin
      ColoSeleUpdateColoSele14(2, 4, 'Swap memory '#179' '+StriMessGetStriMess28(SwapOut));
      ColoSeleUpdateColoSele14(2, 5, 'Wait after  '#179' '+StriMessGetStriMess28(Value11));
      ColoSeleUpdateColoSele14(2, 6, 'ChDir       '#179' '+StriMessGetStriMess28(Value2));
      ColoSeleUpdateColoSele10(2, 2, 14, 6, InfoArea7);
      CostArea99 := 7;
      MoveCursor(1, 8);                                               { Position the cursor in the window. }
    end;
    MainArea3 := 1;
    MainArea := 1;
    MainArea4 := 1;
    case SetuArea18 of
      0:
        begin
          MainArea4 := 0;
        end;
      1:
        begin
        end;
      2:
        begin
          MainArea := 0;
        end;
      3:
        begin
          MainArea3 := 0;
        end;
      4:
        begin
          MainArea3 := 0;
          MainArea := 0;
        end;
      5:
        begin
          SwapOut := 0;
        end;
    end;
    MainArea2 := 0;
    ExecArea := 0;
    SetCBreak(Boolean(1));                                            { Set DOS break checking. }
    DirectVideo := 1;
    if SwapOut <> 0 then
    begin
      Temp5 := StriMessGetStriMess38(SetuArea86);
      if StriMessGetStriMess15([58, 92], Temp) = 0 then
      begin
        Temp5 := PhonArea18Text+Temp;
      end;
      Num := ExecSwapCopyText(Arguments, 0, @ReportSwapProgress, Temp);
      if HostArea27 <> 0 then
      begin
        ColoSeleUpdateColoSele39(1);
      end;
      SetCBreak(Boolean(0));                                          { Set DOS break checking. }
      DirectVideo := 0;
      if Num = 0 then
      begin
        RunExternalProgram := 1;
      end
      else
      begin
        case Num of
          65535:
            begin
              TermKeysUpdateTermKeys8('Need more memory for swapper', 1);
            end;
          65531:
            begin
              TermKeysUpdateTermKeys8('Need more space', 1);
            end;
        else
          TermKeysUpdateTermKeys8(FormatDialogsError(Num), 1);
          TermKeysUpdateTermKeys9(Arguments, 30, 1);
        end;
      end;
    end
    else
    begin
      MainArea3 := 0;
      MainArea := 0;
      Num := RunExecSwap2(Arguments, 0);
      if HostArea27 <> 0 then
      begin
        ColoSeleUpdateColoSele39(1);
      end;
      SetCBreak(Boolean(0));                                          { Set DOS break checking. }
      DirectVideo := 0;
      if Num = 0 then
      begin
        RunExternalProgram := 1;
      end
      else
      begin
        TermKeysUpdateTermKeys8('Error calling external program '+StriMessGetStriMess2(Idx), 1);
        TermKeysUpdateTermKeys9(Arguments, 30, 1);
      end;
    end;
    DosUti26UpdateDosUti2610;
    DosUti28ReadTimeDosUti28(6);
    if (DosStatus = 0) and (Num = 0) and (Value11 <> 0) then          { Check the DOS return code. }
    begin
      ColoSeleUpdateColoSele22;
      ColoSeleUpdateColoSele16(1, ScreenRows, WritArea97, StriMessClearStriMess(StriMessGetStriMess9(
  'Press any key to return to Terminate', ScreenCols shr 1), ScreenCols));
      LastKey := GetDosUti27;
      DosUti26UpdateDosUti2610;
    end;
    ExitAddress := Total;
    if MainArea6Value <> 0 then
    begin
      GetDir(0, ShellDirectory);                                      { Save the current directory. }
      ShellDirectory := StriHelpGetStriHelp8(ClosArea127Text);
    end
    else
    begin
      SoundQSetVector2(1);
      MainArea15View(WritArea15, Value9);
      if MainArea7View[FileArea52].v <> 0 then
      begin
        WritReseUpdateOpen(1);
      end
      else
      begin
        MainArea12View(WritArea15, 0);
      end;
      if RestoreDir <> 0 then
      begin
        ChDir(Copy(PhonArea17, 1, PhonArea17Value - 10));             { Change working directory. }
        KeysArea22 := IOResult;
      end;
      LastKey := 0;
      if MainArea9 <> 0 then
      begin
        ModemEdUpdateMemory;
        if MainArea10 <> 0 then
        begin
          DialogsReadBlock2;
        end;
      end;
      TermKeysUpdateError;
    end;
    Value3 := ScreenRows;                                             { Allow for the current screen height. }
    Value4 := ScreenCols;
    ColoSeleUpdateColoSele3;
    if (Value3 <> ScreenRows) or (Value4 <> ScreenCols) or (Value5 <> ScreenRows) or (Value6 <> ScreenCols) then
    begin
      if HostArea25 = 0 then
      begin
        if Value3 <> ScreenRows then
        begin
          if Value3 = 25 then
          begin
            ColoSeleUpdateColoSele4;
          end
          else if Value3 = 30 then
          begin
            ColoSeleUpdateColoSele5;
          end
          else
          begin
            case Value3 of
              43, 50:
                begin
                  ColoSeleUpdateColoSele6;
                end;
            end;
          end;
        end
        else if Value8 <> 0 then
        begin
          if Value5 = 25 then
          begin
            ColoSeleUpdateColoSele4;
          end
          else if Value5 = 30 then
          begin
            ColoSeleUpdateColoSele5;
          end
          else
          begin
            case Value5 of
              43, 50:
                begin
                  ColoSeleUpdateColoSele6;
                end;
            end;
          end;
        end;
      end;
      DialogsCallDos;
    end
    else if MousArea8 <> 0 then
    begin
      MousAsseUpdateMousAsse;
      MousAsseUpdateMousAsse8;
      MousAsseUpdateMousAsse4;
      MousAsseUpdateMousAsse15(1, 1, ScreenCols, ScreenRows);
    end;
    if HostArea27 <> 0 then
    begin
      ColoSeleUpdateColoSele39(1);
    end;
    Pointer(MemL[Seg0040: 240]) := nil;                               { Access the BIOS data area. }
    ColoSeleUpdateColoSele28;
    if (MainArea6Value = 0) and (ColoArea4 = 0) then
    begin
    end;
  end;
end;

{$F+}
{ Start Terminate. }
procedure RunTerminate;
begin
  ExitDownAsci;
end;

procedure LinkTermMain; begin
ErrorAddr := @GetTermMain;
end;
end.
