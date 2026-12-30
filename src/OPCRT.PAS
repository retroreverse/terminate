{ Text display, keyboard and screen windows. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O-,R-,S-,V-,X+}
unit OpCrt;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function CheckMono: byte;
procedure SetMonoCursor(Arg: byte);
function ExtendedKeyboard: boolean;
procedure InitCrt;
procedure MoveCursor(Col: byte; Row: byte);
function KeyReady: byte;
procedure WaitMillis(Millis: integer);
procedure ClearWindow;
procedure InitVideo;
procedure SetWindow(Left: byte; Top: byte; Right: byte; Bottom: byte);
function ReadKeyChar: byte;
procedure StopTone;
function CursorRow: byte;
function CursorCol: byte;
procedure StartTone(Frequency: integer);
procedure SetTextMode(Arg: integer);
function ReadKeyWord: integer;
procedure AssignConsole(var Arg);
implementation
uses BootInit;
type
  TDataFile=file of byte;
  Temp=array[1..6] of char;
  TDataView=record case word of 0: (ItemValue: byte) end;
  POctet=^byte;
  PInteger=^integer;
  PDataView=^TDataView;
var
  OpCrNumValue: byte absolute OpCrNum;
  OpCrFlagValue: byte absolute OpCrFlag;
  MainFlag17Value: byte absolute MainFlag17;
  OpCrFlag2Value: byte absolute OpCrFlag2;
  OpCrFlag3Value: byte absolute OpCrFlag3;
  OpCrFlag4Value: byte absolute OpCrFlag4;
  OpCrFlag5Value: byte absolute OpCrFlag5;
  OpCrFlag7Value: byte absolute OpCrFlag7;
  OpCrBufValue: byte absolute OpCrBuf;
  OpCrBuf2Value: byte absolute OpCrBuf2;
  StdInput: byte absolute Input;
  StdOutput: byte absolute Output;
  TimeNumIndex: integer absolute TimeNum;
  VideoPageFlagsIndex: integer absolute VideoPageFlags;
  OpCrNum2Index: integer absolute OpCrNum2;
  OpCrBufView: Temp absolute OpCrBuf;
  OpCrBuf2View: Temp absolute OpCrBuf2;
  ExitAddress: longint absolute ExitProc;                         { Previous termination routine }
  OpCrLongCount: longint absolute OpCrLong;
  OpCrFlag6Flag: boolean absolute OpCrFlag6;
  OpCrFlag7Flag: boolean absolute OpCrFlag7;
  Addr: pointer absolute ExitProc;
  OpCrLong2Ptr: pointer absolute OpCrLong2;
  InputFile: text absolute Input;
  OutputFile: text absolute Output;
  OpCrNum2Word: word absolute OpCrNum2;
  vInput: record case byte of
    0: (Buf2: array[1..22] of byte; Idx: integer);
    1: (Buf3: array[1..22] of byte; Num7: word);
  end absolute Input;
{$F+}
{$F-}function GetAdapterType: byte; forward; {$F+}
{$F-}procedure SaveCrtState; forward; {$F+}
{$F-}procedure FlushScreen; forward; {$F+}
{$F-}procedure DoneCrt; forward; {$F+}
procedure MoveCursor(Col: byte; Row: byte); external;
function KeyReady: byte; external;
procedure WaitMillis(Millis: integer); external;
procedure ClearWindow; external;
procedure InitVideo; external;
procedure SetWindow(Left: byte; Top: byte; Right: byte; Bottom: byte); external;
function ReadKeyChar: byte; external;
procedure StopTone; external;
function CursorRow: byte; external;
function CursorCol: byte; external;
procedure StartTone(Frequency: integer); external;
procedure SetTextMode(Arg: integer); external;
function ReadKeyWord: integer; external;
{$F-}procedure ResetConsole; external; {$F+}
procedure AssignConsole(var Arg); external;
{ Check mono. }
function CheckMono: byte;
begin
  asm
    xor bx,bx
    int 11h
    and ax,30h
    cmp ax,30h
    jne @3
    mov dx,3BAh
    in al,dx
    and al,80h
    mov ah,al
    mov cx,8000h
@1: in al,dx
    and al,80h
    cmp al,ah
    jne @2
    loop @1
    jmp near ptr @3
@2: inc bx
@3: mov @Result,bl
  end;
end;
{$F-}
{ Get adapter type. }
function GetAdapterType: byte;
begin
  if (OpCrFlag4Value<>0) or (CheckMono=0) then GetAdapterType := 0
  else if OpCrFlag4Value=0 then
    asm
      mov dx,3BAh
      in al,dx
      mov ah,al
      and ah,70h
      mov al,3
      cmp ah,50h
      je @1
      dec al
      cmp ah,10h
      je @1
      dec al
@1:   mov @Result,al
    end
  else GetAdapterType := 1;
end;
{$F+}
{ Set mono cursor. }
procedure SetMonoCursor(Arg: byte);
begin
  asm
    mov ah,byte ptr Arg
    xor ah,1
    mov cl,5
    shl ah,cl
    mov al,byte ptr OpCrFlagValue
    and al,31
    or ah,al
    mov byte ptr OpCrFlagValue,ah
    mov al,23
    mov dx,948
    out dx,ax
end;
end;
{$F-}
{ Copy the data to the destination. }
procedure SaveCrtState;
begin
  OpCrLong2Ptr := ptr(TimeNumIndex, 96);
  move(POctet(ptr(VideoPageFlagsIndex, 65514))^, OpCrBufValue, 6);
  move(POctet(ptr(VideoPageFlagsIndex, 45056))^, OpCrBuf2Value, 6);
end;
{$F+}
{$F-}
{ Write a line of text. }
procedure FlushScreen;
begin
  if ((OpCrNumValue<>0) and ((cseg<>word(vInput.Idx)) and (vInput.Idx<>OpCrNum2Index))) then
  begin
    writeln('Screen unit error!');
    halt(1);
  end;
end;
{$F+}
{ Extended keyboard. }
function ExtendedKeyboard: boolean;
begin
  ExtendedKeyboard := ((POctet(ptr(TimeNumIndex, 150))^ and 16)<>0);
end;
{$F-}
{ Done crt. }
procedure DoneCrt;
var Addr2: pointer;
begin
  mark(Addr2);
  inline($E8/$00/$00/
    $5B/
    $2E/$8B/$47/<-5/
    $A3/>OpCrNum2Word);
  if vInput.Num7<>OpCrNum2Word then FlushScreen;
end;
{$F+}
{ Install the service routine. }
procedure InitCrt;
begin
  ExitAddress := OpCrLongCount;
  setcbreak(OpCrFlag6Flag);
end;
{$L CrtA.OBJ}
begin
  SaveCrtState;
  DoneCrt;
  MainFlag17Value := 1;
  OpCrFlag2Value := 0;
  getcbreak(OpCrFlag6Flag);
  setcbreak(false);
  OpCrLongCount := ExitAddress;
  Addr := @InitCrt;
  OpCrFlag7Flag := (OpCrBufView='COMPAQ');
  if (OpCrBuf2View='Zenith') then
    OpCrFlag7Value := 1;
  ResetConsole;
  Port[97] := (Port[97] and 252);
  if (OpCrFlag5Value=3) then
    SetMonoCursor(1);
  AssignConsole(StdInput);
  reset(InputFile);
  AssignConsole(StdOutput);
  rewrite(OutputFile);
  case PInteger(OpCrLong2Ptr)^ of
    1543:
    begin
      if (OpCrFlag3Value=7) then
        PInteger(OpCrLong2Ptr)^ := 2828;
    end;
    103:
      PInteger(OpCrLong2Ptr)^ := 1543;
  end;
end.
