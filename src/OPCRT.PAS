{ Text display, keyboard and screen windows. }
{$O-,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit OpCrt;
interface
uses TTypes;
function CheckMono: byte;
procedure SetMonoCursor(Arg: byte);
function ExtendedKeyboard: byte;
procedure InitCrt;
function KeyReady: byte;
function ReadKeyWord: word;
function ReadKeyChar: byte;
procedure AssignConsole(var Arg);
procedure InitVideo;
procedure MoveCursor(Col: byte; Row: byte);
function CursorCol: byte;
function CursorRow: byte;
procedure SetTextMode(Arg: word);
procedure SetWindow(Left: byte; Top: byte; Right: byte; Bottom: byte);
procedure ClearWindow;
procedure WaitMillis(Millis: word);
procedure StartTone(Frequency: word);
procedure StopTone;
implementation
uses Dos, Overlay, TermCnst, TermVars;
var
  ExitAddress: longint absolute ExitProc;                         { Previous termination routine }
  Slot5: pointer absolute ExitProc;
  OpCrTotal2Ptr: pointer absolute OpCrTotal2;
  OpCrFlag9View: TCharArray6 absolute OpCrFlag9;
  OpCrFlag10View: TCharArray6 absolute OpCrFlag10;
  Slot175: byte absolute Input;
  Slot176: text absolute Input;
Slot177: record case byte of 0: (p: array[1..22] of byte); 1: (q: array[1..22] of byte; v: word) end absolute Input;
  Slot178: byte absolute Output;
  Slot179: text absolute Output;
{$L CRTA}
{$F-}
function GetAdapterType: byte; forward;
procedure SaveCrtState; forward;
procedure FlushScreen; forward;
procedure DoneCrt; forward;
procedure ResetConsole; forward;
{$F+}
{ Check mono. }
function CheckMono: byte;
begin
  asm
    xor bx,bx
    int $11
    and ax,$30
    cmp ax,$30
    jne @StepC
    mov dx,$3BA
    in al,dx
    and al,$80
    mov ah,al
    mov cx,$8000
  @ReadPortA: in al,dx
    and al,$80
    cmp al,ah
    jne @AdvanceB
    loop @ReadPortA
    jmp near ptr @StepC
  @AdvanceB: inc bx
  @StepC: mov @Result,bl
  end;
end;
{$F-}
{ Get adapter type. }
function GetAdapterType: byte;
begin
  if (OpCrFlag5<>0) or (CheckMono=0) then begin
    GetAdapterType := 0;
  end else begin
    if OpCrFlag5=0 then begin
      asm
        mov dx,$3BA
        in al,dx
        mov ah,al
        and ah,$70
        mov al,3
        cmp ah,$50
        je @StepA
        dec al
        cmp ah,$10
        je @StepA
        dec al
      @StepA: mov @Result,al
      end;
    end else begin
      GetAdapterType := 1;
    end;
  end;
end;
{$F+}
{ Set mono cursor. }
procedure SetMonoCursor(Arg: byte);
begin
  asm
    mov ah,Arg
    xor ah,1
    mov cl,5
    shl ah,cl
    mov al,OpCrFlag2
    and al,$1F
    or ah,al
    mov OpCrFlag2,ah
    mov al,$17
    mov dx,$3B4
    out dx,ax
  end;
end;
{$F-}
{ Copy the data to the destination. }
procedure SaveCrtState;
begin
  OpCrTotal2Ptr := ptr(TimeNum, 96);
  move(ptr(OpCrNum, 65514)^, OpCrFlag9, 6);
  move(ptr(OpCrNum, 45056)^, OpCrFlag10, 6);
end;
{$F+}
{$F-}
{ Write a line of text. }
procedure FlushScreen;
begin
  if (OpCrFlag<>0) and (cseg<>Slot177.v) and (Slot177.v<>OpCrNum2) then begin
    writeln(output, 'Screen unit error!');
    halt(1);
  end;
end;
{$F+}
{ Extended keyboard. }
function ExtendedKeyboard: byte;
begin
  ExtendedKeyboard := byte(((POctetAt03(ptr(TimeNum, 150))^) and 16)<>0);
end;
{$F-}
{ Done crt. }
procedure DoneCrt;
var
  Buf194: array[1..4] of byte;
  Addr: pointer absolute Buf194;
begin
  mark(Addr);
  asm
    call @RestoreA
  @RestoreA: pop bx
    mov ax,word ptr cs:[bx-5]
    mov OpCrNum2,ax
  end;
  if Slot177.v<>OpCrNum2 then begin
    FlushScreen;
  end;
end;
{$F+}
{ Init crt. }
procedure InitCrt;
begin
  ExitAddress := OpCrTotal;
  setcbreak(boolean(OpCrFlag7));
end;
function KeyReady: byte; external;
function ReadKeyWord: word; external;
function ReadKeyChar: byte; external;
procedure AssignConsole(var Arg); external;
procedure InitVideo; external;
{$F-}
procedure ResetConsole; external;
{$F+}
procedure MoveCursor(Col: byte; Row: byte); external;
function CursorCol: byte; external;
function CursorRow: byte; external;
procedure SetTextMode(Arg: word); external;
procedure SetWindow(Left: byte; Top: byte; Right: byte; Bottom: byte); external;
procedure ClearWindow; external;
procedure WaitMillis(Millis: word); external;
procedure StartTone(Frequency: word); external;
procedure StopTone; external;
begin
  SaveCrtState;
  DoneCrt;
  MainFlag10 := 1;
  OpCrFlag3 := 0;
  getcbreak(boolean(OpCrFlag7));
  setcbreak(boolean(0));
  OpCrTotal := ExitAddress;
  Slot5 := @InitCrt;
  OpCrFlag8 := byte(OpCrFlag9View='COMPAQ');
  if OpCrFlag10View='Zenith' then begin
    OpCrFlag8 := 1;
  end;
  asm
    call ResetConsole
  end;
  port[97] := port[97] and 252;
  if OpCrFlag6=3 then begin
    SetMonoCursor(1);
  end;
  AssignConsole(Slot175);
  reset(Slot176);
  AssignConsole(Slot178);
  rewrite(Slot179);
  case PWordAt02(OpCrTotal2)^ of
    1543: begin
      if OpCrFlag4=7 then begin
        PWordAt02(OpCrTotal2)^ := 2828;
      end;
    end;
    103: begin
      PWordAt02(OpCrTotal2)^ := 1543;
    end;
  end;
end.
