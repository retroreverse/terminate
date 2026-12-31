{ Mouse cursor and event handling. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit MouseDrv;
interface
uses Imports;
procedure ShowPointer;
procedure HidePointer;
procedure SetMouseWindow(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte);
procedure SetMouseHandler(Arg2: byte; Arg4: longint);
procedure MouseDrvUpdateMouseDrv20;
procedure ResetMouse;
function GetMouseDrv: boolean;
function GetMouseDrv2: word;
procedure MouseDrvUpdateMouseDrv16;
procedure MouseDrvUpdateMouseDrv17;
procedure RunMouseDrv3(Arg4: byte);
procedure RunMouseDrv4;
procedure SetMouseDrv;
procedure SetMouseDrv2;
function GetMouseDrv3: boolean;
procedure MouseDrvUpdateMouseDrv18;
procedure MouseDrvUpdateMouseDrv19;
implementation
{ Leave state unchanged; this entry has an empty body. }
procedure ShowPointer;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure HidePointer;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure SetMouseWindow(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte);
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure SetMouseHandler(Arg2: byte; Arg4: longint);
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure MouseDrvUpdateMouseDrv20;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure ResetMouse;
begin end;

{ Set the result to false or MousArea5<>0. }
function GetMouseDrv: boolean;

begin
  if (MousArea6=0) or (MousArea14=0) then begin
    GetMouseDrv := false;
  end else begin
    GetMouseDrv := MousArea5<>0;
  end;
end;


{ Update Temp, Temp2, FileArea27. }
function GetMouseDrv2: word;
var
  Temp: shortint;  { temp }
  Temp2: shortint;  { temp2 }
  Value: byte;
  Value2: byte;

begin
  if (MousArea6=0) or (MousArea14=0) then begin
    GetMouseDrv2 := 65535;
  end else begin
    asm
      sti
    end;
    Temp := MousArea5;
    while Temp=0 do begin
      asm
        int $28
      end;
      Temp := MousArea5;
    end;
    if DialArea5<>0 then begin
      Value := MouseBitCountView[Temp];
      Temp2 := MousArea5;
      while Temp2 and Temp<>0 do begin
        Value2 := MouseBitCountView[Temp2];
        if Value2>Value then begin
          Temp := Temp2;
          Value := Value2;
        end;
        asm
          int $28
        end;
        Temp2 := MousArea5;
      end;
    end;
    asm
      cli
    end;
    GetMouseDrv2 := MouseKeysView[Temp];
    FileArea27 := SessArea3;
    FileArea28 := MouseKeys;
    asm
      sti
    end;
  end;
end;


{ Call ShowPointer. }
procedure MouseDrvUpdateMouseDrv16;

begin
  if not MousArea8 then begin
    ShowPointer;
  end;
end;


{ Call HidePointer. }
procedure MouseDrvUpdateMouseDrv17;

begin
  if MousArea8 then begin
    HidePointer;
  end;
end;


{ Call MouseDrvUpdateMouseDrv16 and MouseDrvUpdateMouseDrv17. }
procedure RunMouseDrv3(Arg4: byte);

begin
  if Arg4<>0 then begin
    MouseDrvUpdateMouseDrv16;
  end else begin
    MouseDrvUpdateMouseDrv17;
  end;
end;


{ Call SetMouseWindow. }
procedure RunMouseDrv4;

begin
  SetMouseWindow(1, 1, OpCrArea21, OpCrArea22);
end;


{ Update MousArea14 and call SetMouseHandler. }
procedure SetMouseDrv;

begin
  if (MousArea6<>0) and (MousArea14=0) then begin
    SetMouseHandler(127, longint(@MouseDrvUpdateMouseDrv20));
    MousArea14 := 1;
  end;
end;


{ Update MousArea14, MousArea, MousArea3 and call SetMouseHandler. }
procedure SetMouseDrv2;

begin
  if MousArea14<>0 then begin
    SetMouseHandler(0, 0);
    MousArea14 := 0;
    MousArea := 0;
    MousArea3 := 0;
    MousArea4 := 0;
    MousArea5 := 0;
  end;
end;


{ Return UpdateOpCrt or GetMouseDrv. }
function GetMouseDrv3: boolean;

begin
  GetMouseDrv3 := UpdateOpCrt or GetMouseDrv;
end;


{ Update ExitAddress and call ResetMouse. }
procedure MouseDrvUpdateMouseDrv18;

begin
  ExitAddress := MousArea13;
  ResetMouse;
end;


{ Update MousArea13, ExitAddress and call ResetMouse. }
procedure MouseDrvUpdateMouseDrv19;

begin
  ResetMouse;
  if MousArea6<>0 then begin
    RunMouseDrv4;
    MousArea13 := ExitAddress;
    ExitAddress := longint(@MouseDrvUpdateMouseDrv18);
  end;
end;

end.
