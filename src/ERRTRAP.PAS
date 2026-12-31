{ Report DOS and run-time errors. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit ErrTrap;
interface
uses TTypes;
procedure ErrTrapSetVector(Arg: byte; Arg2: pointer);
procedure RunErrTrap3;
procedure SetErrTrap;
implementation
uses Dos, Overlay, TermCnst, TermVars;
var
  Slot122: integer absolute ExitCode;
  ErrTBufCount: longint absolute ErrTBuf;
  ErrTBufPtr: pointer absolute ErrTBuf;
  ErrTTotal2Word: word absolute ErrTTotal2;
{$L ERRTRAP}
{$F-}
function RunErrTrap: longint; forward;
function ErrTrapSetVector2: byte; forward;
procedure RunErrTrap2; forward;
{$F+}
{ Copy the data to the destination. }
procedure ErrTrapSetVector(Arg: byte; Arg2: pointer);
begin
  if ErrTFlag=0 then begin
    exit;
  end;
  if Arg<>0 then begin
    move(ErrTFlag3, ErrTBufPtr^, 5);
    Slot122 := 0;
    ErrTTotal := longint(Arg2);
    setintvec(0, @RunErrTrap3);
  end else begin
    move(ErrTFlag2, ErrTBufPtr^, 5);
    setintvec(0, ErrTAddr);
  end;
end;
{$F-}
{ Run err trap. }
function RunErrTrap: longint;

label Branch;
begin
  goto Branch;
  runerror(255);
Branch:
  asm
@here:
    mov bx,offset @here
    sub bx,4
    mov ax,word ptr cs:[bx]
    mov dx,word ptr cs:[bx+2]
    add ax,11
    mov word ptr @Result,ax
    mov word ptr @Result+2,dx
  end;
end;
{$F+}
{$F-}
{ Save the interrupt vector. }
function ErrTrapSetVector2: byte;
var
  Val: byte;
  Buf194: array[1..2] of byte;
  Val2: byte;
  Val3: byte absolute Val2;
  Addr: pointer absolute Val2;
begin
  getintvec(0, ErrTAddr);
  ErrTBufCount := RunErrTrap;
  move(ErrTBufPtr^, ErrTFlag2, 5);
  ErrTFlag3 := 234;
  Addr := @SetErrTrap;
  move(Val3, ErrTFlag4, 4);
  ErrTTotal2 := ErrTBufCount;
  inc(ErrTTotal2Word, 5);
  ErrTNum := ErrTNum + ErrTNum2;
  setintvec(0, @RunErrTrap3);
  asm
    call RunErrTrap2
  end;
  ErrTrapSetVector2 := 1;
end;
{$F+}
{$F-}
procedure RunErrTrap2; external;
{$F+}
procedure RunErrTrap3; external;
procedure SetErrTrap; external;
begin
  ErrTFlag5 := 0;
  ErrTNum2 := 0;
  ErrTFlag6 := 0;
  ErrTFlag := ErrTrapSetVector2;
  if ErrTFlag<>0 then begin
    ErrTrapSetVector(1, nil);
  end;
end.
