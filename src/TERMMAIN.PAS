{ The terminal session and the DOS shell. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit TermMain;
interface
uses TTypes;
procedure ShellInDirectory(Directory: string);
procedure ReportSwapProgress(Action: byte; Count: word);
function RunExternalProgram(Command: string; Arguments: string; SwapOut: byte; WaitForReturn: byte; RestoreDir: byte):
  byte;
procedure RunTerminate;
implementation
uses Dos, Overlay, TermCnst, TermVars, ExecSwap, Config, Dialogs, TermKeys, TermUtil, TermEng, TermEmul, SoundQ, CpuProbe,
  FileUtil, WinPick, KeyInput, Windows, MouseDrv, MenuFmt, StrUtil, OpCrt;
var
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  ExitAddress: longint absolute ExitProc;                         { Previous termination routine }
  BiosSeg: word absolute Seg0040;                                 { BIOS data area }
  SwapSize: longint absolute SwapBytes;                           { Amount to swap }
  UITotalPtr: pointer absolute UITotal;
  EngStreamValue: byte absolute EngStream;
  Slot: array[0..1] of record v: byte; f: array[1..55] of byte end absolute MainFlag6;
  MainFlag7Word: word absolute MainFlag7;
  FileFlag26View: TStr60 absolute FileFlag26;
  UIStreamValue: byte absolute UIStream;
  UtilArea11Value: byte absolute UtilArea11;
  ProgFlagView: TStr80 absolute ProgFlag;
  MainAddrView: TCallBack2 absolute MainAddr;
  MainAddr2View: TCallBack2 absolute MainAddr2;
  MainAddr3View: TCallBack absolute MainAddr3;
  MainAddr4View: TCallBack absolute MainAddr4;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Change to the requested directory before starting the shell. }
procedure ShellInDirectory(Directory: string);
begin
  if (TOctetView5(Directory).v)<>0 then begin
    if ChangeDirectory(Directory)=0 then begin
      ShowErrorMessage('Could not change to directory', 1);
    end;
  end else begin
    ChangeDirectory(ShellDirectory);
  end;
  if RunExternalProgram('', '', SwapMode, 0, 1)<>0 then begin
  end;
end;
{ Show where the program will wait while DOS is active. }
procedure ReportSwapProgress(Action: byte; Count: word);
begin
  case Action of
    0: begin
      write(output, 'Swapping ', (SwapSize div 1024), 'kb to ');
      if SwapToEms<>0 then begin
        writeln(output, 'EMS');
      end else begin
        if SwapToXms<>0 then begin
          writeln(output, 'XMS');
        end else begin
          if SwapToDisk<>0 then begin
            writeln(output, 'Disk');
          end;
        end;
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
{ Save the display and communications state around the DOS call. }
function RunExternalProgram(Command: string; Arguments: string; SwapOut: byte; WaitForReturn: byte; RestoreDir: byte):
  byte;
var
  Buf190: array[1..4] of byte;
  Total8: longint absolute Buf190;
  Buf191: array[1..2] of byte;
  Num6: word absolute Buf191;
  Val: byte;
  Val2: byte absolute Val;
  Val3: byte;
  Val4: byte absolute Val3;
  Val5: byte;
  Val6: byte absolute Val5;
  Val7: byte;
  Val8: byte absolute Val7;
  Val9: byte;
  Val10: byte absolute Val9;
  Val11: byte;
  Val12: byte absolute Val11;
  Val13: byte;
  Val14: byte absolute Val13;
  Buf192: array[1..81] of byte;
  Temp: TStr79 absolute Buf192;
  Buf193: array[1..12] of byte;
  Val15: byte absolute Buf193;
  Val16: byte;
  Val17: byte absolute Val16;
begin
  if SetuFlag66<>0 then begin
    CpuProbeCallDos2;
  end;
  RunExternalProgram := 0;
  DosStatus := 0;
  meml[BiosSeg: 240] := -1413825858;
  Val12 := ScreenRows;
  Val14 := ScreenCols;
  SetTermEmul16(Val17);
  OpenWindow(1, 1, ScreenCols, ScreenRows, 7, 7, 0, 0, 0, '');          { Save the screen for the dialogue. }
  if MousFlag4<>0 then begin
    RunMouseDrv16;
    SetMouseDrv2;
  end;
  DialogsCallDos3;
  UserFlag51 := 7;
  PositionWindows2;
  RunWindows3;
  if StarFlag23=0 then begin
    if EngFlag24<>0 then begin
      close(UIStream);
      FidoNum3 := ioresult;
      Val4 := 1;
    end else begin
      Val4 := 0;
    end;
    if MainFlag5<>0 then begin
      close(EngStream);
      FidoNum3 := ioresult;
      Val6 := 1;
    end else begin
      Val6 := 0;
    end;
    MainAddr3View(EngTotal, @Val15);
    if Slot[XferFlag22].v<>0 then begin
      RunTermEng7;
    end else begin
      MainAddr2View(EngTotal, 0);
    end;
    SoundQSetVector2(0);
    if MainFlag8<>0 then begin
      if MainFlag9<>0 then begin
        DialogsWriteBlock;
      end;
      freemem(UITotalPtr, MainFlag7Word);                               { Return the work area to the heap. }
      freemem(DialAddr, MainFlag7Word);
    end;
  end;
  Total8 := ExitAddress;
  Num6 := pos('!E', UpperString(Arguments));
  if ((TOctetView5(Command).v)=0) and (Num6<>0) then begin
    delete(Arguments, Num6, 2);
    TrimLeft(Arguments);
    Command := fexpand(WordAt(Arguments, 1));
    Arguments := SkipWord(Arguments, 1);
  end;
  Num6 := pos('!CD', UpperString(Arguments));
  if Num6=0 then begin
    Val2 := 0;
  end else begin
    Val2 := 1;
    delete(Arguments, Num6, 3);
    if (TOctetView5(Command).v)=0 then begin
      ChangeDirectory(DirectoryPart(WordAt(Arguments, 1)));
    end else begin
      ChangeDirectory(DirectoryPart(WordAt(Command, 1)));
    end;
  end;
  if (TOctetView5(Command).v)=0 then begin
    Command := getenv('COMSPEC');
    if (TOctetView5(Arguments).v)<>0 then begin
      Command := Command+' /C';
    end;
  end;
  if MainFlag10<>0 then begin
    {$I+}writeln(output, #10'Program          : '+ExpandEnv(Command)); {$I-}
    {$I+}writeln(output, 'Parameters       : '+StrUtilFindText('!W', StrUtilFindText('!M', StrUtilFindText('!w',
  StrUtilFindText('!m',
ExpandEnv(FormatTermUtil6(Arguments))))))); {$I-}
  end;
  Arguments := TrimRight(ExpandEnv(FormatTermUtil6(Command+' '+Arguments)));
  TermUtilFindText2(Arguments, 255, SwapOut, WaitForReturn);
  Arguments := ReplaceChars(Arguments, [1], 33);
  if MainFlag10<>0 then begin
    {$I+}writeln(output, 'Swap out memory  : '+YesNo(SwapOut)+#13#10+'Wait for return  : '+YesNo(WaitForReturn)+#13#10+
'Change directory : '+YesNo(Val2)+#13#10); {$I-}
  end;
  MainFlag3 := 1;
  MainFlag := 1;
  MainFlag4 := 1;
  case SetuFlag37 of
    0: begin
      MainFlag4 := 0;
    end;
    1: begin
    end;
    2: begin
      MainFlag := 0;
    end;
    3: begin
      MainFlag3 := 0;
    end;
    4: begin
      MainFlag3 := 0;
      MainFlag := 0;
    end;
    5: begin
      SwapOut := 0;
    end;
  end;
  MainFlag2 := 0;
  ExecFlag := 0;
  setcbreak(boolean(1));
  MainFlag11 := 1;
  if SwapOut<>0 then begin
    Temp := ExpandEnv(SetuArea4);
    if GetStrUtil8([58, 92], Temp)=0 then begin
      Temp := ProgFlagView+Temp;
    end;
    Num6 := ExecSwapCopyText(Arguments, 0, @ReportSwapProgress, Temp);
    if SetuFlag29<>0 then begin
      WindowsCallDos6(1);
    end;
    setcbreak(boolean(0));
    MainFlag11 := 0;
    if Num6=0 then begin
      RunExternalProgram := 1;
    end else begin
      case Num6 of
        65535: begin
          ShowErrorMessage('Need more memory for swapper', 1);
        end;
        65531: begin
          ShowErrorMessage('Need more space', 1);
        end;
        else begin
          ShowErrorMessage(FormatDialogsError(Num6), 1);
          TimeTermUtil4(Arguments, 30, 1);
        end;
      end;
    end;
  end else begin
    MainFlag3 := 0;
    MainFlag := 0;
    Num6 := RunExecSwap2(Arguments, 0);
    if SetuFlag29<>0 then begin
      WindowsCallDos6(1);
    end;
    setcbreak(boolean(0));
    MainFlag11 := 0;
    if Num6=0 then begin
      RunExternalProgram := 1;
    end else begin
      ShowErrorMessage('Error calling external program', 1);
      TimeTermUtil4(Arguments, 30, 1);
    end;
  end;
  ScanWinPick2;
  if (DosStatus=0) and (Num6=0) and (WaitForReturn<>0) then begin
    RunWindows4;
    WriteColourAt(1, ScreenRows, InfoFlag16, PadRight(CentreText('Press any key to return to Terminate', ScreenCols shr
  1),
ScreenCols));
    LastKey := ReadKeyCode;
    ScanWinPick2;
  end;
  ExitAddress := Total8;
  if StarFlag23<>0 then begin
    getdir(0, FileFlag26View);
    FileFlag26View := AddBackslash(FileFlag26View);
  end else begin
    SoundQSetVector2(1);
    MainAddr4View(EngTotal, @Val15);
    if Slot[XferFlag22].v<>0 then begin
      ReportTermEngAddress(1);
    end else begin
      MainAddrView(EngTotal, 0);
    end;
    if RestoreDir<>0 then begin
      chdir(copy(UtilArea11, 1, UtilArea11Value - 10));
      FidoNum3 := ioresult;
    end;
    LastKey := 0;
    if MainFlag8<>0 then begin
      ConfigAllocBufferMemory;
      if MainFlag9<>0 then begin
        DialogsReadBlock2;
      end;
    end;
    if Val4<>0 then begin
      EngFlag24 := TermUtilCreateFile2(UIStreamValue);
      if EngFlag24=0 then begin
        ShowErrorMessage('Error reopening capture file', 1);
      end;
    end;
    if Val6<>0 then begin
      MainFlag5 := TermUtilCreateFile2(EngStreamValue);
      if MainFlag5=0 then begin
        ShowErrorMessage('Error reopening log file', 1);
      end;
    end;
  end;
  Val8 := ScreenRows;
  Val10 := ScreenCols;
  WindowsCallDos;
  if (Val8<>ScreenRows) or (Val10<>ScreenCols) or (Val12<>ScreenRows) or (Val14<>ScreenCols) then begin
    if (SetuFlag27=0) and (Val8<>ScreenRows) then begin
      if Val8=25 then begin
        RunWindows8;
      end else begin
        if Val8=30 then begin
          ProcessWindows4;
        end else begin
          if Val8 in [43, 50] then begin
            RunWindows9;
          end;
        end;
      end;
    end;
    DialogsCallDos;
    UserFlag51 := SetuFlag30;
    PositionWindows2;
  end else begin
    if MousFlag4<>0 then begin
      RunMouseDrv16;
      ResetMouse;
      SetMouseDrv;
      SetMouseWindow(1, 1, ScreenCols, ScreenRows);
    end;
  end;
  if SetuFlag29<>0 then begin
    WindowsCallDos6(1);
  end;
  meml[BiosSeg: 240] := 0;
  CloseWindow;
  if (StarFlag23=0) and (WindFlag14=0) then begin
    Val8 := CursorCol;
    Val10 := CursorRow;
    SetTermEmul11(Val17);
    SetTermEmul12(Val8, Val10);
  end;
  StartClock(6);                                                        { Mark the start of the interval. }
end;
{ Start Terminate. }
procedure RunTerminate;
begin
  StartSession;
end;
end.
