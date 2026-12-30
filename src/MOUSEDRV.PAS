{ Mouse cursor and event handling. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit MouseDrv;
interface
uses TTypes;
function GetMouseDrv: byte;
function GetMouseDrv2: word;
procedure RunMouseDrv15;
procedure RunMouseDrv16;
procedure RunMouseDrv3(Arg: byte);
procedure RunMouseDrv4;
procedure SetMouseDrv;
procedure SetMouseDrv2;
function GetMouseDrv3: byte;
procedure SetMouseDrv3;
procedure ResetMouse;
procedure ShowPointer;
procedure HidePointer;
procedure SetMouseWindow(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte);
procedure SetMouseHandler(Arg: byte; Arg2: pointer);
procedure MouseEvent;
function MouseCol: byte;
function MouseRow: byte;
procedure SetMousePos(Arg: byte; Arg2: byte);
function MousePress(Arg: byte; var Arg2; var Arg3; var Arg4): byte;
function MouseRelease(Arg: byte; var Arg2; var Arg3; var Arg4): byte;
implementation
uses Dos, Overlay, TermCnst, TermVars, OpCrt;
var
  MousBufCount: longint absolute MousBuf;
  MouseKeysBuffer: array[0..1] of word absolute MouseKeys;
  MouseBitCountBuffer: array[0..1] of byte absolute MouseBitCount;
  ExitAddress: longint absolute ExitProc;                         { Previous termination routine }
  Slot5: pointer absolute ExitProc;
{$L MOUSEA}
{ Return the mouse state. }
function GetMouseDrv: byte;
begin
  if (MousFlag4=0) or (MousFlag6=0) then begin
    GetMouseDrv := 0;
  end else begin
    GetMouseDrv := byte(MousFlag3<>0);
  end;
end;
{ Return the mouse state. }
function GetMouseDrv2: word;
var
  Val: byte;
  Val2: byte absolute Val;
  Temp: shortint absolute Val;
  Val3: byte;
  Val4: byte absolute Val3;
  Temp2: shortint absolute Val3;
  Val5: byte;
  Val6: byte absolute Val5;
  Val7: byte;
  Val8: byte absolute Val7;
begin
  if (MousFlag4=0) or (MousFlag6=0) then begin
    GetMouseDrv2 := 65535;
  end else begin
    asm
      sti
    end;
    Val2 := MousFlag3;
    while Val2=0 do begin
      asm
        int $28
      end;
      Val2 := MousFlag3;
    end;
    if DialFlag4<>0 then begin
      Val6 := MouseBitCountBuffer[Temp];
      Val4 := MousFlag3;
      while (Val4 and Val2)<>0 do begin
        Val8 := MouseBitCountBuffer[Temp2];
        if Val8>Val6 then begin
          Val2 := Val4;
          Val6 := Val8;
        end;
        asm
          int $28
        end;
        Val4 := MousFlag3;
      end;
    end;
    asm
      cli
    end;
    GetMouseDrv2 := MouseKeysBuffer[Temp];
    PhonFlag15 := SetuFlag2;
    PhonFlag16 := MouseKeys;
    asm
      sti
    end;
  end;
end;
{ Call the mouse state. }
procedure RunMouseDrv15;
begin
  if MousFlag5=0 then begin
    ShowPointer;
  end;
end;
{ Call the mouse state. }
procedure RunMouseDrv16;
begin
  if MousFlag5<>0 then begin
    HidePointer;
  end;
end;
{ Call the mouse state. }
procedure RunMouseDrv3(Arg: byte);
begin
  if Arg<>0 then begin
    RunMouseDrv15;
  end else begin
    RunMouseDrv16;
  end;
end;
{ Call the mouse state. }
procedure RunMouseDrv4;
begin
  SetMouseWindow(1, 1, MousFlag7, MousFlag8);
end;
{ Install the mouse event routine. }
procedure SetMouseDrv;
begin
  if (MousFlag4<>0) and (MousFlag6=0) then begin
    SetMouseHandler(127, @MouseEvent);
    MousFlag6 := 1;
  end;
end;
{ Install the mouse event routine. }
procedure SetMouseDrv2;
begin
  if MousFlag6<>0 then begin
    SetMouseHandler(0, nil);
    MousFlag6 := 0;
    MousBufCount := 0;
    MousFlag := 0;
    MousFlag2 := 0;
    MousFlag3 := 0;
  end;
end;
{ Return the mouse state. }
function GetMouseDrv3: byte;
begin
  GetMouseDrv3 := byte((KeyReady<>0) or (GetMouseDrv<>0));
end;
{ Set the mouse state. }
procedure SetMouseDrv3;
begin
  ExitAddress := MousTotal;
  ResetMouse;
end;
procedure ResetMouse; external;
procedure ShowPointer; external;
procedure HidePointer; external;
procedure SetMouseWindow(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte); external;
procedure SetMouseHandler(Arg: byte; Arg2: pointer); external;
procedure MouseEvent; external;
function MouseCol: byte; external;
function MouseRow: byte; external;
procedure SetMousePos(Arg: byte; Arg2: byte); external;
function MousePress(Arg: byte; var Arg2; var Arg3; var Arg4): byte; external;
function MouseRelease(Arg: byte; var Arg2; var Arg3; var Arg4): byte; external;
begin
  ResetMouse;
  if MousFlag4<>0 then begin
    RunMouseDrv4;
    MousTotal := ExitAddress;
    Slot5 := @SetMouseDrv3;
  end;
end.
