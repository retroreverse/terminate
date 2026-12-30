{ Report DOS and run-time errors. }
{$G+,A+}
unit ErrTrap;
interface
uses TTypes, TermVars, Dos, TermCnst;
type
  PByte = ^Byte;
  TFields = record x: array[1..1] of Byte; v: Pointer end;
  TFields2 = record x: array[1..1] of Byte; v: Byte end;
var
  ErrTAreaValue: Byte absolute ErrTArea;
  ErrTArea4Ptr: Pointer absolute ErrTArea4;
  ExitCodew: Word absolute ExitCode;
  ErrTArea7Value: Byte absolute ErrTArea7;
  ErrTArea4Count: Longint absolute ErrTArea4;
  ErrTArea9Value: Byte absolute ErrTArea9;
  ErrTArea6Word: Word absolute ErrTArea6;
procedure RunErrorUpdateRunError4(Arg: Byte; Arg2: Pointer);
procedure RunErrorUpdateRunError5;
procedure RunErrorUpdateRunError6;
procedure SetErrTrap;
procedure LinkErrTrap;
implementation
{$L ErrTrap.OBJ}
{$F-} function RunErrTrap: Longint; forward;
{$F-} function RunErrorGetRunError2: Byte; forward;
{$F-} procedure RunErrTrap2; forward;

{$F+}
procedure RunErrorUpdateRunError4(Arg: Byte; Arg2: Pointer);
begin
  if ErrTAreaValue = 0 then
  begin
    Exit;
  end;
  if Arg <> 0 then
  begin
    Move(ErrTArea8, PByte(ErrTArea4Ptr)^, 5);                         { Copy the data to the destination. }
    ExitCodew := 0;
    ErrTArea3 := Longint(Arg2);
    SetIntVec(0, @RunErrorUpdateRunError6);
  end
  else
  begin
    Move(ErrTArea7Value, PByte(ErrTArea4Ptr)^, 5);
    SetIntVec(0, ErrTArea2);
  end;
end;

{$F-}
function RunErrTrap: Longint;
label Branch;
begin
  goto Branch;
  RunError(255);
  Branch:
  asm
    mov bx,offset Branch
    sub bx,4
    mov ax,word ptr cs:[bx]
    mov dx,word ptr cs:[bx+2]
    add ax,$B
    mov word ptr @Result,ax
    mov word ptr @Result[2],dx
  end;
end;

{$F-}
function RunErrorGetRunError2: Byte;
var
  Temp: TByteArray5;
  Temp2: TFields absolute Temp;
  Temp3: TFields2 absolute Temp;
begin
  GetIntVec(0, ErrTArea2);                                            { Save the interrupt vector. }
  ErrTArea4Count := RunErrTrap;
  Move(PByte(ErrTArea4Ptr)^, ErrTArea7Value, 5);
  ErrTArea8 := 234;
  Temp2.v := @SetErrTrap;
  Move(Temp3.v, ErrTArea9Value, 4);
  ErrTArea6 := ErrTArea4Count;
  Inc(ErrTArea6Word, 5);
  ErrTArea5 := ErrTArea5 + ErrTArea12;
  SetIntVec(0, @RunErrorUpdateRunError6);
  RunErrTrap2;
  RunErrorGetRunError2 := 1;
end;

{$F+}
procedure RunErrorUpdateRunError5;
begin
  ErrTArea10 := 0;
  ErrTArea12 := 0;
  ErrTArea11 := 0;
  ErrTAreaValue := RunErrorGetRunError2;
  if ErrTAreaValue <> 0 then
  begin
    RunErrorUpdateRunError4(1, nil);
  end;
end;

{$F-}
procedure RunErrTrap2; external;

{$F+}
procedure RunErrorUpdateRunError6; external;

{$F+}
procedure SetErrTrap; external;

procedure LinkErrTrap; begin
ErrorAddr := @RunErrTrap;                                             { Keep the procedure addresses together. }
ErrorAddr := @RunErrorGetRunError2;
ErrorAddr := @RunErrTrap2;
end;
end.
