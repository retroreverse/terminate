{ Communications timers. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ApTimer;
interface
uses Imports;
function Tics2Secs(Ticks: longint): longint;
function Secs2Tics(Seconds: longint): longint;
procedure NewTimer(var Timer; Ticks: longint);
procedure NewTimerSecs(var Timer; Seconds: longint);
function TimerExpired(Timer: TByteArray8): boolean;
function ElapsedTime(Timer: TByteArray8): longint;
function RemainingTimeInSecs(Timer: TByteArray8): longint;
function GetApTimer(Arg: TByteArray8): longint;
procedure ApTimerUpdateApTimer;
procedure ApTimerUpdateApTimer2(Arg: word);
procedure ApTimerUpdateApTimer3;
procedure ApTimerUpdateApTimer4;
implementation

{ Convert BIOS clock ticks to seconds. }
function Tics2Secs(Ticks: longint): longint;

begin
  Tics2Secs := (Ticks+9)*92 div 1675;
end;


{ Convert seconds to BIOS clock ticks. }
function Secs2Tics(Seconds: longint): longint;

begin
  Secs2Tics := Seconds*1675 div 92;
end;


{ Start a timer in BIOS clock ticks. }
procedure NewTimer(var Timer; Ticks: longint);

begin
  if Ticks>1573040 then begin
    Ticks := 1573040;
  end;
  with PView(@Timer)^ do begin
    FieldCount := PLongint(TimeArea2)^;
    FieldCount2 := FieldCount+Ticks;
  end;
end;


{ Convert seconds to clock ticks before starting the timer. }
procedure NewTimerSecs(var Timer; Seconds: longint);

begin
  NewTimer(byte(Timer), Secs2Tics(Seconds));
end;


{ Test the deadline against the system clock. }
function TimerExpired(Timer: TByteArray8): boolean;
var
  Total: longint;  { PLongint result }
  ArgView: TFields absolute Timer;
  ArgView2: longint absolute Timer;

begin
  Total := PLongint(TimeArea2)^;
  TimerExpired := true;
  if Total>ArgView.f then begin
    exit;
  end;
  if (Total<ArgView2) and (Total+1573040>ArgView.f) then begin
    exit;
  end;
  TimerExpired := false;
end;


{ Return the time since the timer started. }
function ElapsedTime(Timer: TByteArray8): longint;
var
  Total2: longint;  { PLongint result }
  ArgView: longint absolute Timer;

begin
  Total2 := PLongint(TimeArea2)^;
  if Total2>=ArgView then begin
    ElapsedTime := Total2-ArgView;
  end else begin
    ElapsedTime := 1573040-ArgView+Total2;
  end;
end;


{ Return Tics2Secs(ElapsedTime(ArgView)). }
function RemainingTimeInSecs(Timer: TByteArray8): longint;
var
  ArgView: TByteArray8 absolute Timer;

begin
  RemainingTimeInSecs := Tics2Secs(ElapsedTime(ArgView));
end;


{ Return ElapsedTime(ArgView)*55. }
function GetApTimer(Arg: TByteArray8): longint;
var
  ArgView: TByteArray8 absolute Arg;

begin
  GetApTimer := ElapsedTime(ArgView)*55;
end;


{ Run the assembly loop with CX as the counter. }
procedure ApTimerUpdateApTimer; assembler;

  asm
    push cx
  @Branch1:
    mov cx,$A
  @Branch2:
    loop @Branch2
    sub ax,1
    sbb dx,0
    jb @Branch3
    cmp bl,byte ptr es:[di]
    je @Branch1
  @Branch3:
    pop cx
  end;


{ Transfer control to ApTimerUpdateApTimer in assembly. }
procedure ApTimerUpdateApTimer2(Arg: word); assembler;

  asm
    mov cx,word ptr Arg
    jcxz @Branch4
    mov es,word ptr BiosSeg
    xor di,di
    mov bl,byte ptr es:[di]
  @Branch5:
    mov ax,word ptr TimeArea
    xor dx,dx
    call ApTimerUpdateApTimer
    loop @Branch5
  @Branch4:
  end;


{ Transfer control to ApTimerUpdateApTimer in assembly. }
procedure ApTimerUpdateApTimer3; assembler;

  asm
    mov es,word ptr BiosSeg
    mov di,$6C
    sti
    mov bl,byte ptr es:[di]
  @Branch6:
    cmp bl,byte ptr es:[di]
    je @Branch6
    mov ax,$FFE4
    cwd
    mov bl,byte ptr es:[di]
    call ApTimerUpdateApTimer
    not ax
    not dx
    mov cx,$37
    div cx
    mov word ptr TimeArea,ax
  end;


{ Update TimeArea2, TimeArea3 and call ApTimerUpdateApTimer3. }
procedure ApTimerUpdateApTimer4;

begin
  TimeArea2 := ptr(BiosSeg, 108);
  TimeArea3 := ptr(BiosSeg, 108);
  ApTimerUpdateApTimer3;
end;

end.
