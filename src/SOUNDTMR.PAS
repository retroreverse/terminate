{ Sound/timer primitives. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit SoundTmr;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure RunSoundTmr(Arg: string);
procedure RunSoundTmr2(Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
procedure RunSoundTmr3(Arg4: integer; Arg: integer);
procedure RunSoundTmr4(Arg5: integer; Arg6: integer; Arg7: integer; Arg2: integer; Arg3: integer; Arg4: integer; Arg:
  integer);
procedure RunSoundTmr5(Arg6: integer; Arg7: integer; Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
procedure RunSoundTmr6(Arg6: integer; Arg7: integer; Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
procedure RunSoundTmr7(Arg7: integer; Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
procedure RunSoundTmr8(Arg: integer);
procedure RunSoundTmr9(Arg: integer);
procedure SetSoundTmr;
function GetSoundTmr(Arg: integer): boolean;
procedure PollSoundTmr(Arg: integer);
implementation
uses ReleaseU, TaskEnv;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  TVariantFieldRec=record case word of 0: (Idx: integer);
    1: (Addr: pointer);
    2: (Buf2: array[1..4] of byte);
    3: (Filler: array[1..2] of byte; Idx2: integer) end;
  YL=^longint;
  PDataView=^TDataView;
var
  SounNum7Value: byte absolute SounNum7;
  EmulLong3Ptr: pointer absolute EmulLong3;
  UtilLong2Ptr: pointer absolute UtilLong2;
  UtilLong3Ptr: pointer absolute UtilLong3;
  UtilLong4Ptr: pointer absolute UtilLong4;
  UtilLong5Ptr: pointer absolute UtilLong5;
  UtilLong6Ptr: pointer absolute UtilLong6;
  UtilLong7Ptr: pointer absolute UtilLong7;
  UtilLong8Ptr: pointer absolute UtilLong8;
  UtilLong9Ptr: pointer absolute UtilLong9;
  EmulLong4Ptr: pointer absolute EmulLong4;
  EmulLong5Ptr: pointer absolute EmulLong5;
{$F+}
{$F-}procedure SetSoundTmr2; forward; {$F+}
{ Call the timer state. }
procedure RunSoundTmr(Arg: string);
begin
end;
{ Call the timer state. }
procedure RunSoundTmr2(Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
begin
end;
{ Call the timer state. }
procedure RunSoundTmr3(Arg4: integer; Arg: integer);
begin
end;
{ Call the timer state. }
procedure RunSoundTmr4(Arg5: integer; Arg6: integer; Arg7: integer; Arg2: integer; Arg3: integer; Arg4: integer; Arg:
  integer);
begin
end;
{ Call the timer state. }
procedure RunSoundTmr5(Arg6: integer; Arg7: integer; Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
begin
end;
{ Call the timer state. }
procedure RunSoundTmr6(Arg6: integer; Arg7: integer; Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
begin
end;
{ Call the timer state. }
procedure RunSoundTmr7(Arg7: integer; Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
begin
end;
{ Call the timer state. }
procedure RunSoundTmr8(Arg: integer);
begin
end;
{ Call the timer state. }
procedure RunSoundTmr9(Arg: integer);
begin
end;
{ Set the timer state. }
procedure SetSoundTmr;
begin
  integer(memw[64: 26]) := integer(memw[64: 28]);
end;
{ Return the timer state. }
function GetSoundTmr(Arg: integer): boolean;
begin
  GetSoundTmr := true;
end;
{$F-}
{ Install the service routine. }
procedure SetSoundTmr2;
begin
  EmulLong3Ptr := @RunSoundTmr;
  UtilLong2Ptr := @RunSoundTmr2;
  UtilLong3Ptr := @RunSoundTmr3;
  UtilLong4Ptr := @RunSoundTmr4;
  UtilLong5Ptr := @RunSoundTmr5;
  UtilLong6Ptr := @RunSoundTmr6;
  UtilLong7Ptr := @RunSoundTmr7;
  UtilLong8Ptr := @RunSoundTmr8;
  UtilLong9Ptr := @RunSoundTmr9;
  EmulLong4Ptr := @SetSoundTmr;
  EmulLong5Ptr := @GetSoundTmr;
  asm
    mov ah,3
    int 16
    mov word ptr SounNum7Value,cx
end;
end;
{$F+}
{ Poll the timer state. }
procedure PollSoundTmr(Arg: integer);
var Temp: TVariantFieldRec;
  Total: longint;
  Total2: longint;
  Num7: word absolute Arg;
begin
  Temp.Idx := 108;
  Temp.Idx2 := 64;
  Total2 := YL(Temp.Addr)^;
  Total := 0;
  repeat
    if (YL(Temp.Addr)^<Total2) then
      Total := (1573040 - (Total2 - YL(Temp.Addr)^))
    else
      Total := (YL(Temp.Addr)^ - Total2);
    RunTaskEnv2;
  until (Num7<=Total);
end;
begin
  SetSoundTmr2;
end.
