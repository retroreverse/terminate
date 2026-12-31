{ Mouse cursor and event handling. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit MouseDrv;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function GetMouseDrv: boolean;
function GetMouseDrv2: integer;
procedure RunMouseDrv;
procedure RunMouseDrv2;
procedure RunMouseDrv3(Arg: byte);
procedure RunMouseDrv4;
procedure SetMouseDrv;
procedure SetMouseDrv2;
function GetMouseDrv3: boolean;
procedure SetMouseDrv3;
procedure ResetMouse;
procedure SetMouseWindow(Arg2: byte; Arg3: byte; Arg4: byte; Arg: byte);
function MouseRelease(Arg5: byte; var Arg6; var Arg3; var Arg): byte;
function MouseCol: byte;
function MouseRow: byte;
function MousePress(Arg5: byte; var Arg6; var Arg3; var Arg): byte;
procedure SetMousePos(Arg4: byte; Arg: byte);
procedure ShowPointer;
procedure HidePointer;
procedure SetMouseHandler(Arg3: byte; Arg: pointer);
procedure MouseEvent;
implementation
uses MenuFmt, OpCrt;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  PDataView=^TDataView;
var
  MouseBitCountBuffer: array[0..65519] of byte absolute MouseBitCount;
  MouseKeysBuffer: array[0..32759] of integer absolute MouseKeys;
  DialNum2Value: byte absolute DialNum2;
  MousFlagValue: byte absolute MousFlag;
  MousFlag2Value: byte absolute MousFlag2;
  SetuFlag3Value: byte absolute SetuFlag3;
  DialFlag7Value: byte absolute DialFlag7;
  MouseKeysValue: byte absolute MouseKeys;
  MainFlag7Value: byte absolute MainFlag7;
  UtilNum7Value: byte absolute UtilNum7;
  MousFlag3Value: byte absolute MousFlag3;
  FileFlag8Value: byte absolute FileFlag8;
  MousNum2Value: byte absolute MousNum2;
  MousNum3Value: byte absolute MousNum3;
  MousNum4Value: byte absolute MousNum4;
  MousNumCount: longint absolute MousNum;
  ExitAddress: longint absolute ExitProc;                         { Previous termination routine }
  MousLongCount: longint absolute MousLong;
  Addr: pointer absolute ExitProc;
{$F+}
procedure ResetMouse; external;
procedure SetMouseWindow(Arg2: byte; Arg3: byte; Arg4: byte; Arg: byte); external;
function MouseRelease(Arg5: byte; var Arg6; var Arg3; var Arg): byte; external;
function MouseCol: byte; external;
function MouseRow: byte; external;
function MousePress(Arg5: byte; var Arg6; var Arg3; var Arg): byte; external;
procedure SetMousePos(Arg4: byte; Arg: byte); external;
procedure ShowPointer; external;
procedure HidePointer; external;
procedure SetMouseHandler(Arg3: byte; Arg: pointer); external;
procedure MouseEvent; external;
{ Return the mouse state. }
function GetMouseDrv: boolean;
begin
  if ((MainFlag7Value=0) or (MousNum2Value=0)) then
    GetMouseDrv := false
  else
    GetMouseDrv := (SetuFlag3Value<>0);
end;
{ Return the mouse state. }
function GetMouseDrv2: integer;
var Val: byte;
  Temp: shortint absolute Val;
  Val2: byte;
  Temp2: shortint absolute Val2;
  Val3: byte;
  Val4: byte;
begin
  if ((MainFlag7Value=0) or (MousNum2Value=0)) then
    GetMouseDrv2 := (-1)
  else
  begin
    asm
    sti
end;
    Val := SetuFlag3Value;
    while (Val=0) do
    begin
      asm
    int 40
end;
      Val := SetuFlag3Value;
    end;
    if (DialNum2Value<>0) then
    begin
      Val3 := MouseBitCountBuffer[Temp];
      Val2 := SetuFlag3Value;
      while ((Val2 and Val)<>0) do
      begin
        Val4 := MouseBitCountBuffer[Temp2];
        if (Val4>Val3) then
        begin
          Val := Val2;
          Val3 := Val4;
        end;
        asm
    int 40
end;
        Val2 := SetuFlag3Value;
      end;
    end;
    asm
    cli
end;
    GetMouseDrv2 := MouseKeysBuffer[Temp];
    MousFlag3Value := DialFlag7Value;
    FileFlag8Value := MouseKeysValue;
    asm
    sti
end;
  end;
end;
{ Call the mouse state. }
procedure RunMouseDrv;
begin
  if (UtilNum7Value=0) then
    ShowPointer;
end;
{ Call the mouse state. }
procedure RunMouseDrv2;
begin
  if (UtilNum7Value<>0) then
    HidePointer;
end;
{ Call the mouse state. }
procedure RunMouseDrv3(Arg: byte);
begin
  if (Arg<>0) then
    RunMouseDrv
  else
    RunMouseDrv2;
end;
{ Call the mouse state. }
procedure RunMouseDrv4;
begin
  SetMouseWindow(1, 1, MousNum3Value, MousNum4Value);
end;
{ Install the mouse event routine. }
procedure SetMouseDrv;
begin
  if ((MainFlag7Value<>0) and (MousNum2Value=0)) then
  begin
    SetMouseHandler(127, @MouseEvent);
    MousNum2Value := 1;
  end;
end;
{ Install the mouse event routine. }
procedure SetMouseDrv2;
begin
  if (MousNum2Value<>0) then
  begin
    SetMouseHandler(0, nil);
    MousNum2Value := 0;
    MousNumCount := 0;
    MousFlagValue := 0;
    MousFlag2Value := 0;
    SetuFlag3Value := 0;
  end;
end;
{ Return the mouse state. }
function GetMouseDrv3: boolean;
begin
  GetMouseDrv3 := ((KeyReady<>0) or GetMouseDrv);
end;
{ Install the service routine. }
procedure SetMouseDrv3;
begin
  ExitAddress := MousLongCount;
  ResetMouse;
end;
{$L MouseA.OBJ}
begin
  ResetMouse;
  if (MainFlag7Value<>0) then
  begin
    RunMouseDrv4;
    MousLongCount := ExitAddress;
    Addr := @SetMouseDrv3;
  end;
end.
