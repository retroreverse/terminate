{ The terminal session and the DOS shell. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit TermMain;
interface
uses Imports;
procedure ReportSwapProgress(Action: byte; Count: word);
function RunExternalProgram(Command: string; Arguments: string; SwapOut: byte; WaitForReturn: byte; RestoreDir: byte):
  boolean;
procedure RunTerminate;
implementation
function GetTermMain(var Arg3; Arg14: word): byte; near; forward;

{ Show where the program will wait while DOS is active. }
procedure ReportSwapProgress(Action: byte; Count: word);

begin
  case Action of
    0: begin
      write(StdOutput, 'Swapping ', SwapSize div 1024, 'kb to ');
      if SwapToEms<>0 then begin
        writeln(StdOutput, 'EMS');
      end else if SwapToXms<>0 then begin
        writeln(StdOutput, 'XMS');
      end else if SwapToDisk then begin
        writeln(StdOutput, 'Disk');                                   { Finish the output line. }
      end;
    end;
    1: begin
    end;
    2: begin
    end;
    3: begin
    end;
  end;
end;


{ Call delete and WindowsUpdateWindows41 and compute the return value. }
function GetTermMain(var Arg3; Arg14: word): byte;
var
  Value: byte;

begin
  GetTermMain := 0;
  Value := pos('!25', string(Arg3));                                  { Locate the text in the string. }
  if Value<>0 then begin
    delete(string(Arg3), Value, 3);
    WindowsUpdateWindows41;
    GetTermMain := 1;
  end;
  Value := pos('!30', string(Arg3));
  if Value<>0 then begin
    delete(string(Arg3), Value, 3);
    ProcessWindows4;
    GetTermMain := 1;
  end;
  Value := pos('!43', string(Arg3));                                  { Locate the text in the string. }
  if Value=0 then begin
    Value := pos('!50', string(Arg3));
  end;
  if Value<>0 then begin
    delete(string(Arg3), Value, 3);
    WindowsUpdateWindows42;
    GetTermMain := 1;
  end;
end;


{ Save the display and communications state around the DOS call. }
function RunExternalProgram(Command: string; Arguments: string; SwapOut: byte; WaitForReturn: byte; RestoreDir: byte):
  boolean;
var
  Total: longint;  { total }
  Idx: integer;
  Value2: byte;
  Letter: char;  { letter }
  Letter2: char;  { letter2 }
  Letter3: char;  { letter3 }
  Letter4: char;  { letter4 }
  Temp: TByteArray1;  { temp }
  Temp2: TStr79;  { ExpandEnv result }
  Temp3: TByteArray12;  { argument to UartArea44 }
  Temp4: TByteArray1;  { temp4 }
  Value3: byte;
  Temp5: TStr51;  { argument to insert }
  Value4: byte absolute Temp5;
  ArgView: byte absolute Command;
  ArgView2: byte absolute Arguments;

begin
  if HostArea60<>0 then begin
    StartClock(6);                                                    { Mark the start of the interval. }
    TermKeysUpdateTermKeys19('Contact your Administrator/Supervisor', 1);
    exit;
    RunExternalProgram := true;
  end;
  if SetuArea80<>0 then begin
    CpuProbeUpdateCpuProbe19;
  end;
  RunExternalProgram := false;
  DosStatus := 0;
  Idx := pos('!Q', UpdateApmiApmo4(Arguments));                       { Locate the text in the string. }
  if Idx=0 then begin
    Value2 := 0;
  end else begin
    delete(Arguments, Idx, 2);
    Value4 := 0;
    LastKey := TermKeysGetTermKeys30(Value4, 'Enter string', 50, SetuArea);
    insert(Temp5, Arguments, Idx);
    if LastKey<>13 then begin
      RunExternalProgram := true;
      exit;
    end;
  end;
  Idx := pos('@SCRIPT', UpdateApmiApmo4(Command+' '+Arguments));      { Locate the text in the string. }
  if Idx<>0 then begin
    Arguments := Command+' '+Arguments;
    delete(Arguments, Idx, 7);
    Arguments := TrimLeft(TrimRight(ExpandEnv(TermKeysGetTermKeys27(Arguments))));
    TermKeysUpdateTermKeys21(Arguments, 255, SwapOut, WaitForReturn);
    Value3 := GetTermMain(Arguments, 255);
    RunExternalProgram := boolean(ScriptUIGetRun(WordAt(Arguments, 1), TrimLeft(SkipWord(Arguments, 1))));
  end else begin
    meml[64: $F0] := -1413825858;
    Letter3 := ScreenRows;                                            { Allow for the current screen height. }
    Letter4 := ScreenCols;
    OpenWindow(1, 1, ScreenCols, ScreenRows, char(7), char(7), 0, 0, char(0), '');
    if MousArea6<>0 then begin
      MouseDrvUpdateMouseDrv17;
      SetMouseDrv2;
    end;
    DialogsCallDos3;
    UserArea76 := chr(7);
    PositionWindows2;
    RunWindows3;
    if StarArea26=0 then begin
      TermKeysCloseClose;
      if SetuArea34<>0 then begin
        if SetuArea62<>0 then begin
          DialogsWriteBlock;
        end;
        freemem(ScrArea11, SetuArea20);                               { Return the work area to the heap. }
        freemem(BaudRates, SetuArea20);
      end;
      UartArea44(EngArea8, Temp3);
      if CnstArea104View[ord(ExtPArea30)].a<>0 then begin
        RunTermEng7;
      end else begin
        UartArea43(EngArea8, 0);
      end;
      SoundQSetVector2(0);
    end;
    Total := ExitAddress;
    Idx := pos('!E', UpdateApmiApmo4(Arguments));                     { Locate the text in the string. }
    if Idx<>0 then begin
      delete(Arguments, Idx, 2);
    end;
    if (ArgView=0) and (Idx<>0) then begin
      TrimLeft(Arguments);
      Command := FSearch(WordAt(Arguments, 1), GetEnv('PATH'));
      if ArgView=0 then begin
        Command := FExpand(WordAt(Arguments, 1));
      end;
      Arguments := SkipWord(Arguments, 1);
    end;
    Idx := pos('!CD', UpdateApmiApmo4(Arguments));                    { Locate the text in the string. }
    if Idx=0 then begin
      Value2 := 0;
    end else begin
      Value2 := 1;
      delete(Arguments, Idx, 3);
      if ArgView=0 then begin
        ChangeFaxTabl(FaxTablGetFaxTabl3(WordAt(Arguments, 1)));
      end else begin
        ChangeFaxTabl(FaxTablGetFaxTabl3(WordAt(Command, 1)));
      end;
    end;
    if ArgView=0 then begin
      Command := GetEnv('COMSPEC');
      if ArgView2<>0 then begin
        Command := Command+' /C';
      end;
    end;
    Value3 := GetTermMain(Arguments, 255);
    if SetuArea83<>0 then begin
      DrawWindows(1, 2, ord(ScreenCols), 6, NodeArea11, 0, 1);
      WriteAt(2, 2, 'Program     ³ '+TrimLeft(ExpandEnv(Command)));
      WriteAt(2, 3, 'Parameters  ³ '+TrimLeft(StrUtilGetStrUtil54('!W', StrUtilGetStrUtil54('!M', StrUtilGetStrUtil54(
  '!w', StrUtilGetStrUtil54('!m',
    ExpandEnv(TermKeysGetTermKeys27(Arguments))))))));
    end;
    Arguments := TrimRight(ExpandEnv(TermKeysGetTermKeys27(Command+' '+Arguments)));
    TermKeysUpdateTermKeys21(Arguments, 255, SwapOut, WaitForReturn);
    Arguments := ReplaceChars(Arguments, [1], 33);
    if SetuArea83<>0 then begin
      WriteAt(2, 4, 'Swap memory ³ '+YesNo(boolean(SwapOut)));
      WriteAt(2, 5, 'Wait after  ³ '+YesNo(boolean(WaitForReturn)));
      WriteAt(2, 6, 'ChDir       ³ '+YesNo(boolean(Value2)));
      ColourRect(2, 2, 14, 6, ord(ProtArea10));
      UserArea76 := chr(7);
      UpdateOpCrt5(1, 8);
    end;
    MainArea3 := 1;
    MainArea := 1;
    MainArea4 := 1;
    case SetuArea19 of
      0: begin
        MainArea4 := 0;
      end;
      1: begin
      end;
      2: begin
        MainArea := 0;
      end;
      3: begin
        MainArea3 := 0;
      end;
      4: begin
        MainArea3 := 0;
        MainArea := 0;
      end;
      5: begin
        SwapOut := 0;
      end;
    end;
    MainArea2 := 0;
    ExecArea := 0;
    SetCBreak(1);                                                     { Set DOS break checking. }
    DirectVideo := 1;
    if SwapOut<>0 then begin
      Temp2 := ExpandEnv(SetuArea93);
      if not GetStrUtil8([58, 92], Temp2) then begin
        Temp2 := StarArea19+Temp2;
      end;
      Idx := ExecSwapCopyText(Arguments, 0, @ReportSwapProgress, Temp2);
      if UserArea42<>0 then begin
        WindowsCallDos6(1);
      end;
      SetCBreak(0);                                                   { Set DOS break checking. }
      DirectVideo := 0;
      if Idx=0 then begin
        RunExternalProgram := true;
      end else begin
        case Idx of
          -1: begin
            TermKeysUpdateTermKeys19('Need more memory for swapper', 1);
          end;
          -5: begin
            TermKeysUpdateTermKeys19('Need more space', 1);
          end;
        else
          TermKeysUpdateTermKeys19(FormatDialogsError(Idx), 1);
          TermKeysUpdateTermKeys20(Arguments, 30, 1);
        end;
      end;
    end else begin
      MainArea3 := 0;
      MainArea := 0;
      Idx := RunExecSwap2(Arguments, 0);
      if UserArea42<>0 then begin
        WindowsCallDos6(1);
      end;
      SetCBreak(0);                                                   { Set DOS break checking. }
      DirectVideo := 0;
      if Idx=0 then begin
        RunExternalProgram := true;
      end else begin
        TermKeysUpdateTermKeys19('Error calling external program '+LongStr(Idx), 1);
        TermKeysUpdateTermKeys20(Arguments, 30, 1);
      end;
    end;
    WinPickUpdateWinPick20;
    StartClock(6);                                                    { Mark the start of the interval. }
    if (DosStatus=0) and ((Idx=0) and (WaitForReturn<>0)) then begin
      RunWindows4;
      WriteColourAt(1, ord(ScreenRows), EngArea50, PadRight(CentreText('Press any key to return to Terminate', ord(
  ScreenCols) shr 1),
    ord(ScreenCols)));
      ScanMenuFmt(1500);
      WinPickUpdateWinPick20;
    end;
    ExitAddress := Total;
    if StarArea26<>0 then begin
      getdir(0, ShellDirectory);                                      { Save the current directory. }
      ShellDirectory := ApmiApmoGetApmiApmo9(ShellDirectory);
    end else begin
      SoundQSetVector2(1);
      UartArea45(EngArea8, Temp3);
      if CnstArea104View[ord(ExtPArea30)].a<>0 then begin
        ReportTermEngAddress(1);
      end else begin
        ComArea5(EngArea8, 0);
      end;
      if RestoreDir<>0 then begin
        chdir(copy(StarArea18, 1, StarArea18Value-10));               { Change working directory. }
        NodeArea8 := ioresult;
      end;
      LastKey := 0;
      if SetuArea34<>0 then begin
        ModemEdUpdateMemory2;
        if SetuArea62<>0 then begin
          DialogsReadBlock2;
        end;
      end;
      TermKeysUpdateError;
    end;
    Letter := ScreenRows;                                             { Allow for the current screen height. }
    Letter2 := ScreenCols;
    WindowsCallDos;
    if (Letter<>ScreenRows) or ((Letter2<>ScreenCols) or ((Letter3<>ScreenRows) or (Letter4<>ScreenCols))) then begin
      if UserArea39=0 then begin
        if Letter<>ScreenRows then begin
          if Letter=#25 then begin
            WindowsUpdateWindows41;
          end else if Letter=#30 then begin
            ProcessWindows4;
          end else if Letter in ['+', '2'] then begin
            WindowsUpdateWindows42;
          end;
        end else if Value3<>0 then begin
          if Letter3=#25 then begin
            WindowsUpdateWindows41;
          end else if Letter3=#30 then begin
            ProcessWindows4;
          end else if Letter3 in ['+', '2'] then begin
            WindowsUpdateWindows42;
          end;
        end;
      end;
      DialogsCallDos;
    end else if MousArea6<>0 then begin
      MouseDrvUpdateMouseDrv17;
      ResetMouse;
      SetMouseDrv;
      WinPickUpdateWinPick19;
    end;
    if UserArea42<>0 then begin
      WindowsCallDos6(1);
    end;
    meml[64: $F0] := 0;
    CloseWindow;
    if StarArea26=0 then begin
      if WindArea3=0 then begin
      end;
    end;
  end;
end;


{ Start Terminate. }
procedure RunTerminate;

begin
  ExitTermSess;
end;

end.
