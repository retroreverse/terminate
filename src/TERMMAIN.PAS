{ The terminal session and the DOS shell. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit TermMain;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure ShellInDirectory(Directory: string);
procedure ReportSwapProgress(Action: byte; Count: integer);
function RunExternalProgram(Command: string; Arguments: string; SwapOut: byte; WaitForReturn: byte; RestoreDir: byte):
  boolean;
procedure RunTerminate;
implementation
uses ExecSwap, Config, Dialogs, TermKeys, TermUtil, FileUtil, TermEmul, SoundQ, CpuProbe, WinPick, KeyInput, Windows,
  MouseDrv, MenuFmt, StrUtil, OpCrt;
type
  TWriteProc=procedure(Arg6: longint; Arg7: byte);
  TReadProc=procedure(Arg6: longint; var Arg7);
  TBlock56=record case byte of 0: (f: byte); 1: (x: array[1..56] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Val: byte) end;
  PDataView=^TDataView;
var
  MainLongView: TWriteProc absolute MainLong;
  MainLong2View: TWriteProc absolute MainLong2;
  MainLong3View: TReadProc absolute MainLong3;
  MainLong4View: TReadProc absolute MainLong4;
  MainFlag10Buffer: array[0..1169] of TBlock56 absolute MainFlag10;
  MainFlagValue: byte absolute MainFlag;
  MainFlag2Value: byte absolute MainFlag2;
  MainFlag3Value: byte absolute MainFlag3;
  MainFlag4Value: byte absolute MainFlag4;
  MainFlag5Value: byte absolute MainFlag5;
  SwapToEmsValue: byte absolute SwapToEms;
  SwapToDiskValue: byte absolute SwapToDisk;
  SwapToXmsValue: byte absolute SwapToXms;
  MainNumValue: byte absolute MainNum;
  MainBufValue: byte absolute MainBuf;
  MainFlag6Value: byte absolute MainFlag6;
  ScreenColsValue: byte absolute ScreenCols;
  ScreenRowsValue: byte absolute ScreenRows;
  MainFlag7Value: byte absolute MainFlag7;
  MainFlag8Value: byte absolute MainFlag8;
  MainFlag9Value: byte absolute MainFlag9;
  MainFlag11Value: byte absolute MainFlag11;
  SwapModeValue: byte absolute SwapMode;
  MainFlag12Value: byte absolute MainFlag12;
  MainFlag13Value: byte absolute MainFlag13;
  MainFlag14Value: byte absolute MainFlag14;
  MainFlag15Value: byte absolute MainFlag15;
  MainBuf2Value: byte absolute MainBuf2;
  MainNum2Value: byte absolute MainNum2;
  ProgBufValue: byte absolute ProgBuf;
  MainNum3Value: byte absolute MainNum3;
  MainFlag16Value: byte absolute MainFlag16;
  MainFlag17Value: byte absolute MainFlag17;
  MainFlag18Value: byte absolute MainFlag18;
  LastKeyIndex: integer absolute LastKey;
  BiosSeg: integer absolute Seg0040;                              { BIOS data area }
  ConfNum5Index: integer absolute ConfNum5;
  UINum17Index: integer absolute UINum17;
  DosStatus: integer absolute DosError;                           { DOS result code }
  ExitAddress: longint absolute ExitProc;                         { Previous termination routine }
  SwapSizeCount: longint absolute SwapSize;
  SwapBytesCount: longint absolute SwapBytes;
  MainNumFlag: boolean absolute MainNum;
  MainNum2Flag: boolean absolute MainNum2;
  ShellEntryPtr: pointer absolute ShellEntry;
  ShellExitPtr: pointer absolute ShellExit;
  FileFlag12View: TStr60 absolute FileFlag12;
  SetuBuf21Text: string absolute SetuBuf21;
  FileFlag12Text: string absolute FileFlag12;
  ShellDirectoryText: string absolute ShellDirectory;
  ProgBufText: string absolute ProgBuf;
  ProgBuf2Text: string absolute ProgBuf2;
  MainBufFile: text absolute MainBuf;
  MainBuf2File: text absolute MainBuf2;
{$F+}
{ Change to the requested directory before starting the shell. }
procedure ShellInDirectory(Directory: string);
var Temp: TDataView absolute Directory;
begin
  if (Temp.Val<>0) then
  begin
    if (not ChangeDirectory(Directory)) then
      ShowErrorMessage('Could not change to directory', 1);
  end
  else
    ChangeDirectory(ShellDirectoryText);
  if RunExternalProgram('', '', SwapModeValue, 0, 1) then;
end;
{ Show where the program will wait while DOS is active. }
procedure ReportSwapProgress(Action: byte; Count: integer);
begin
  case Action of
    0:
    begin
      write('Swapping ', (SwapSizeCount div 1024), 'kb to ');
      if (SwapToEmsValue<>0) then
        writeln('EMS')
      else
      begin
        if (SwapToXmsValue<>0) then
          writeln('XMS')
        else
        begin
          if (SwapToDiskValue<>0) then
            writeln('Disk');
        end;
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
{ Save the display and communications state around the DOS call. }
function RunExternalProgram(Command: string; Arguments: string; SwapOut: byte; WaitForReturn: byte; RestoreDir: byte):
  boolean;
var Total: longint;
  Idx: integer;
  Val2: byte;
  Val3: byte;
  Val4: byte;
  Val5: byte;
  Val6: byte;
  Val7: byte;
  Val8: byte;
  Temp2: TStr79;
  Temp3: string absolute Temp2;
  Buf2: array[1..12] of byte;
  Val9: byte absolute Buf2;
  ParamView: TDataView absolute Arguments;
  Temp4: TDataView absolute Command;
begin
  if (MainFlag13Value<>0) then
    CpuProbeCallDos2;
  RunExternalProgram := false;
  DosStatus := 0;
  meml[BiosSeg: 240] := (-1413825858);
  Val7 := ScreenRowsValue;
  Val8 := ScreenColsValue;
  OpenWindow(1, 1, ScreenColsValue, ScreenRowsValue, 7, 7, 0, 0, 0, '');
  if (MainFlag7Value<>0) then
  begin
    RunMouseDrv2;
    SetMouseDrv2;
  end;
  DialogsCallDos2;
  MainFlag18Value := 7;
  PositionWindows2;
  RunWindows3;
  if (MainNum3Value=0) then
  begin
    if (MainNum2Value<>0) then
    begin
      close(MainBuf2File);
      UINum17Index := ioresult;
      Val3 := 1;
    end
    else
      Val3 := 0;
    if (MainNumValue<>0) then
    begin
      close(MainBufFile);
      UINum17Index := ioresult;
      Val4 := 1;
    end
    else
      Val4 := 0;
    MainLong3View(SwapBytesCount, Val9);
    if (MainFlag10Buffer[MainFlag16Value].f<>0) then
      RunTermUtil6
    else
      MainLong2View(SwapBytesCount, 0);
    SoundQSetVector2(0);
    if (MainFlag12Value<>0) then
    begin
      if (MainFlag14Value<>0) then
        DialogsWriteBlock;
      freemem(ShellEntryPtr, ConfNum5Index);                            { Return the work area to the heap. }
      freemem(ShellExitPtr, ConfNum5Index);
    end;
  end;
  Total := ExitAddress;
  Idx := pos('!E', UpperString(Arguments));
  if ((Temp4.Val=0) and (Idx<>0)) then
  begin
    delete(Arguments, Idx, 2);
    TrimLeft(Arguments);
    Command := fexpand(WordAt(Arguments, 1));
    Arguments := SkipWord(Arguments, 1);
  end;
  Idx := pos('!CD', UpperString(Arguments));
  if (Idx=0) then
    Val2 := 0
  else
  begin
    Val2 := 1;
    delete(Arguments, Idx, 3);
    if (Temp4.Val=0) then
      ChangeDirectory(DirectoryPart(WordAt(Arguments, 1)))
    else
      ChangeDirectory(DirectoryPart(WordAt(Command, 1)));
  end;
  if (Temp4.Val=0) then
  begin
    Command := getenv('COMSPEC');
    if (ParamView.Val<>0) then
      Command := Command+' /C';
  end;
  if (MainFlag15Value<>0) then
  begin
    {$I+}writeln(#10'Program          : '+ExpandEnv(Command)); {$I-}
    {$I+}writeln('Parameters       : '+StrUtilFindText('!W', StrUtilFindText('!M', StrUtilFindText('!w', StrUtilFindText(
  '!m', ExpandEnv(
  FormatTermUtil(Arguments))))))); {$I-}
  end;
  Arguments := TrimRight(ExpandEnv(FormatTermUtil(Command+' '+Arguments)));
  TermUtilFindText2(ParamView.Val, 255, SwapOut, WaitForReturn);
  if (MainFlag15Value<>0) then
  begin
    {$I+}writeln('Swap out memory  : '+YesNo(SwapOut)+#13#10+'Wait for return  : '+YesNo(WaitForReturn)+#13#10+
  'Change directory : '+YesNo(Val2)+#13#10); {$I-}
  end;
  MainFlag4Value := 1;
  MainFlagValue := 1;
  MainFlag5Value := 1;
  case MainFlag11Value of
    0:
      MainFlag5Value := 0;
    1:
    begin
    end;
    2:
      MainFlagValue := 0;
    3:
      MainFlag4Value := 0;
    4:
    begin
      MainFlag4Value := 0;
      MainFlagValue := 0;
    end;
    5:
      SwapOut := 0;
  end;
  MainFlag3Value := 0;
  MainFlag2Value := 0;
  setcbreak(true);
  MainFlag17Value := 1;
  if (SwapOut<>0) then
  begin
    Temp2 := ExpandEnv(SetuBuf21Text);
    if (not GetStrUtil8([58, 92], Temp3)) then
      Temp2 := ProgBuf2Text+Temp3;
    Idx := ExecSwapCopyText(Arguments, 0, @ReportSwapProgress, Temp3);
    setcbreak(false);
    MainFlag17Value := 0;
    if (Idx=0) then
      RunExternalProgram := true
    else
    begin
      case Idx of
        -1:
          ShowErrorMessage('Need more memory for swapper', 1);
        -5:
          ShowErrorMessage('Need more space', 1);
      else
        ShowErrorMessage(FormatDialogsError(Idx), 1);
        TimeTermUtil(Arguments, 30, 1);
      end;
    end;
  end
  else
  begin
    MainFlag4Value := 0;
    MainFlagValue := 0;
    Idx := RunExecSwap2(Arguments, 0);
    setcbreak(false);
    MainFlag17Value := 0;
    if (Idx=0) then
      RunExternalProgram := true
    else
    begin
      ShowErrorMessage('Error calling external program', 1);
      TimeTermUtil(Arguments, 30, 1);
    end;
  end;
  ScanWinPick;
  if ((DosStatus=0) and ((Idx=0) and (WaitForReturn<>0))) then
  begin
    RunWindows4;
    WriteColourAt(1, ScreenRowsValue, MainFlag9Value, PadRight(CentreText('Press any key to return to Terminate', (word(
  ScreenColsValue) div 2)), ScreenColsValue));
    LastKeyIndex := ReadKeyCode;
    ScanWinPick;
  end;
  ExitAddress := Total;
  getdir(0, FileFlag12View);
  FileFlag12View := AddBackslash(FileFlag12Text);
  if (MainNum3Value=0) then
  begin
    SoundQSetVector2(1);
    MainLong4View(SwapBytesCount, Val9);
    if (MainFlag10Buffer[MainFlag16Value].f<>0) then
      ReportTermUtilAddress
    else
      MainLongView(SwapBytesCount, 0);
    if (RestoreDir<>0) then
    begin
      chdir(copy(ProgBufText, 1, (ProgBufValue - 10)));
      UINum17Index := ioresult;
    end;
    LastKeyIndex := 0;
    if (MainFlag12Value<>0) then
    begin
      ConfigAllocBufferMemory;
      if (MainFlag14Value<>0) then
        DialogsReadBlock;
    end;
    if (Val3<>0) then
    begin
      MainNum2Flag := TermUtilCreateFile(MainBuf2Value);
      if (MainNum2Value=0) then
        ShowErrorMessage('Error reopening capture file', 1);
    end;
    if (Val4<>0) then
    begin
      MainNumFlag := TermUtilCreateFile(MainBufValue);
      if (MainNumValue=0) then
        ShowErrorMessage('Error reopening log file', 1);
    end;
  end;
  Val5 := ScreenRowsValue;
  Val6 := ScreenColsValue;
  WindowsCallDos;
  if ((Val5<>ScreenRowsValue) or ((Val6<>ScreenColsValue) or ((Val7<>ScreenRowsValue) or (Val8<>ScreenColsValue)))) then
  begin
    DialogsCallDos;
    MainFlag18Value := MainFlag8Value;
    PositionWindows2;
  end
  else
  begin
    if (MainFlag7Value<>0) then
    begin
      RunMouseDrv2;
      ResetMouse;
      SetMouseDrv;
      SetMouseWindow(1, 1, ScreenColsValue, ScreenRowsValue);
    end;
  end;
  meml[BiosSeg: 240] := 0;
  CloseWindow;
  if ((MainNum3Value=0) and (MainFlag6Value=0)) then
    SetTermEmul12(CursorCol, CursorRow);
  StartClock(6);                                                        { Mark the start of the interval. }
end;
{ Start Terminate. }
procedure RunTerminate;
begin
  StartSession;
end;
end.
