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
uses Dos, Overlay, TermCnst, TermVars, ExecSwap, Config, Dialogs, TermUtil, TermKeys, TermEng, TermEmul, SoundQ, CpuProbe,
  FileUtil, WinPick, KeyInput, Windows, MouseDrv, MenuFmt, StrUtil, OpCrt;
var
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  ExitAddress: longint absolute ExitProc;                         { Previous termination routine }
  BiosSeg: word absolute Seg0040;                                 { BIOS data area }
  SwapSize: longint absolute SwapBytes;                           { Amount to swap }
  UITotalPtr: pointer absolute UITotal;
  Slot: array[0..1] of record v: byte; f: array[1..55] of byte end absolute MainFlag5;
  MainFlag6Word: word absolute MainFlag6;
  FileFlag24View: TStr60 absolute FileFlag24;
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
  Buf194: array[1..4] of byte;
  Total8: longint absolute Buf194;
  Buf195: array[1..2] of byte;
  Num6: word absolute Buf195;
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
  Buf196: array[1..81] of byte;
  Temp: TStr79 absolute Buf196;
  Buf197: array[1..12] of byte;
  Val11: byte absolute Buf197;
  Val12: byte;
  Val13: byte absolute Val12;
  Val14: byte;
  Val15: byte absolute Val14;
begin
  if SetuFlag41<>0 then begin
    CpuProbeCallDos2;
  end;
  RunExternalProgram := 0;
  DosStatus := 0;
  meml[BiosSeg: 240] := -1413825858;
  Val8 := ScreenRows;
  Val10 := ScreenCols;
  SetTermEmul16(Val13);
  OpenWindow(1, 1, ScreenCols, ScreenRows, 7, 7, 0, 0, 0, '');          { Save the screen for the dialogue. }
  if MousFlag4<>0 then begin
    RunMouseDrv16;
    SetMouseDrv2;
  end;
  DialogsCallDos3;
  UserFlag50 := 7;
  PositionWindows2;
  RunWindows3;
  if StarFlag27=0 then begin
    TermUtilUpdate3;
    if MainFlag7<>0 then begin
      if MainFlag8<>0 then begin
        DialogsWriteBlock;
      end;
      freemem(UITotalPtr, MainFlag6Word);
      freemem(DialAddr, MainFlag6Word);
    end;
    MainAddr3View(EngTotal, @Val11);
    if Slot[XferFlag22].v<>0 then begin
      RunTermEng7;
    end else begin
      MainAddr2View(EngTotal, 0);
    end;
    SoundQSetVector2(0);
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
  Val15 := 0;
  Num6 := pos('!25', Arguments);
  if Num6<>0 then begin
    delete(Arguments, Num6, 3);
    RunWindows8;
    Val15 := 1;
  end;
  Num6 := pos('!30', Arguments);
  if Num6<>0 then begin
    delete(Arguments, Num6, 3);
    ProcessWindows4;
    Val15 := 1;
  end;
  Num6 := pos('!43', Arguments);
  if Num6=0 then begin
    Num6 := pos('!50', Arguments);
  end;
  if Num6<>0 then begin
    delete(Arguments, Num6, 3);
    RunWindows9;
    Val15 := 1;
  end;
  if MainFlag9<>0 then begin
    writeln(output, #10'Program          : '+ExpandEnv(Command));
    writeln(output, 'Parameters       : '+StrUtilFindText('!W', StrUtilFindText('!M', StrUtilFindText('!w',
  StrUtilFindText('!m', ExpandEnv(
FormatTermUtil6(Arguments)))))));
  end;
  Arguments := TrimRight(ExpandEnv(FormatTermUtil6(Command+' '+Arguments)));
  TermUtilFindText2(Arguments, 255, SwapOut, WaitForReturn);
  Arguments := ReplaceChars(Arguments, [1], 33);
  if MainFlag9<>0 then begin
    writeln(output, 'Swap out memory  : '+YesNo(SwapOut)+#13#10+'Wait for return  : '+YesNo(WaitForReturn)+#13#10+
'Change directory : '+YesNo(Val2)+#13#10);
  end;
  MainFlag3 := 1;
  MainFlag := 1;
  MainFlag4 := 1;
  case SetuFlag12 of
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
  MainFlag10 := 1;
  if SwapOut<>0 then begin
    Temp := ExpandEnv(SetuArea4);
    if GetStrUtil8([58, 92], Temp)=0 then begin
      Temp := ProgFlagView+Temp;
    end;
    Num6 := ExecSwapCopyText(Arguments, 0, @ReportSwapProgress, Temp);
    if HostFlag26<>0 then begin
      WindowsCallDos6(1);
    end;
    setcbreak(boolean(0));
    MainFlag10 := 0;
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
    if HostFlag26<>0 then begin
      WindowsCallDos6(1);
    end;
    setcbreak(boolean(0));
    MainFlag10 := 0;
    if Num6=0 then begin
      RunExternalProgram := 1;
    end else begin
      ShowErrorMessage('Error calling external program', 1);
      TimeTermUtil4(Arguments, 30, 1);
    end;
  end;
  ScanWinPick2;
  StartClock(6);                                                        { Mark the start of the interval. }
  if (DosStatus=0) and (Num6=0) and (WaitForReturn<>0) then begin
    RunWindows4;
    WriteColourAt(1, ScreenRows, TranFlag6, PadRight(CentreText('Press any key to return to Terminate', ScreenCols shr 1),
ScreenCols));
    LastKey := ReadKeyCode;
    ScanWinPick2;
  end;
  ExitAddress := Total8;
  if StarFlag27<>0 then begin
    getdir(0, FileFlag24View);
    FileFlag24View := AddBackslash(FileFlag24View);
  end else begin
    SoundQSetVector2(1);
    MainAddr4View(EngTotal, @Val11);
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
    if MainFlag7<>0 then begin
      ConfigAllocBufferMemory;
      if MainFlag8<>0 then begin
        DialogsReadBlock2;
      end;
    end;
    TermUtilUpdate4;
  end;
  Val4 := ScreenRows;
  Val6 := ScreenCols;
  WindowsCallDos;
  if (Val4<>ScreenRows) or (Val6<>ScreenCols) or (Val8<>ScreenRows) or (Val10<>ScreenCols) then begin
    if HostFlag24=0 then begin
      if Val4<>ScreenRows then begin
        if Val4=25 then begin
          RunWindows8;
        end else begin
          if Val4=30 then begin
            ProcessWindows4;
          end else begin
            if Val4 in [43, 50] then begin
              RunWindows9;
            end;
          end;
        end;
      end else begin
        if Val15<>0 then begin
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
      end;
    end;
    DialogsCallDos;
    UserFlag50 := SetuFlag9;
    PositionWindows2;
  end else begin
    if MousFlag4<>0 then begin
      RunMouseDrv16;
      ResetMouse;
      SetMouseDrv;
      SetMouseWindow(1, 1, ScreenCols, ScreenRows);
    end;
  end;
  if HostFlag26<>0 then begin
    WindowsCallDos6(1);
  end;
  meml[BiosSeg: 240] := 0;
  CloseWindow;
  if (StarFlag27=0) and (WindFlag14=0) then begin
    Val4 := CursorCol;
    Val6 := CursorRow;
    SetTermEmul11(Val13);
    SetTermEmul12(Val4, Val6);
  end;
end;
{ Start Terminate. }
procedure RunTerminate;
begin
  StartSession;
end;
end.
