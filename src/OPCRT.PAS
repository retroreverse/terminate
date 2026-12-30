{ Text display, keyboard and screen windows. }
{$G+,A+,O-}
unit OpCrt;
interface
uses TTypes, TermVars, Dos, TermCnst;
type
  PByte = ^Byte;
  TFields = record x: array[1..18] of Byte; v: Word end;
  PWord = ^Word;
var
  VideoPageFlagsWord: Word absolute VideoPageFlags;
  OpCrArea41Value: Byte absolute OpCrArea41;
  OpCrArea42Value: Byte absolute OpCrArea42;
  OpCrArea4Value: Byte absolute OpCrArea4;
  ExitAddress: Longint absolute ExitProc;                         { Previous termination routine }
  OpCrArea32Flag: Boolean absolute OpCrArea32;
  OpCrArea40Flag: Boolean absolute OpCrArea40;
  Inputb: Byte absolute Input;
  OpCrtView: TFields absolute Input;
  OpCrtValue: Byte absolute Output;
function CheckMono: Byte;
procedure SetMonoCursor(Arg: Byte);
function ExtendedKeyboard: Byte;
procedure OpCrtUpdateOpCrt13;
procedure ExitOpCrt;
procedure OpCrtOpenReset3;
function KeyReady: Byte;
function OpCrtGetOpCrt8: Word;
function OpCrtGetOpCrt9: Byte;
procedure AssignConsole(var Arg);
procedure OpCrtUpdateOpCrt28;
procedure OpCrtUpdateOpCrt29;
procedure MoveCursor(Col: Byte; Row: Byte);
function CursorCol: Byte;
function OpCrtGetOpCrt10: Byte;
procedure OpCrtUpdateOpCrt31(Arg: Word);
procedure SetTextMode(Arg: Word);
procedure SetWindow(Left: Byte; Top: Byte; Right: Byte; Bottom: Byte);
procedure ClearWindow;
procedure WaitMillis(Millis: Word);
procedure StartTone(Frequency: Word);
procedure StopTone;
procedure LinkOpCrt;
implementation
{$L OpCrt.OBJ}
{$F-} function GetAdapterType: Byte; forward;
{$F-} procedure OpCrtUpdateOpCrt12; forward;
{$F-} procedure FlushScreen; forward;
{$F-} procedure SetOpCrt; forward;
{$F-} procedure OpCrtUpdateOpCrt14; forward;
{$F-} procedure OpCrtUpdateOpCrt15; forward;
{$F-} procedure OpCrtUpdateOpCrt16; forward;
{$F-} procedure OpCrtUpdateOpCrt17; forward;
{$F-} procedure OpCrtUpdateOpCrt18; forward;
{$F-} procedure OpCrtUpdateOpCrt19; forward;
{$F-} procedure OpCrtUpdateOpCrt20; forward;
{$F-} procedure OpCrtUpdateOpCrt21; forward;
{$F-} procedure OpCrtUpdateOpCrt22; forward;
{$F-} procedure OpCrtUpdateOpCrt23; forward;
{$F-} procedure OpCrtUpdateOpCrt24; forward;
{$F-} procedure OpCrtUpdateOpCrt25; forward;
{$F-} procedure OpCrtUpdateOpCrt26; forward;
{$F-} procedure OpCrtUpdateOpCrt27; forward;
{$F-} procedure OpCrtUpdateOpCrt30; forward;

{$F+}
function CheckMono: Byte;
var
  Temp: TByteArray1;
begin
  asm
    xor bx,bx
    int $11
    and ax,$30
    cmp ax,$30
    jne @@Temp2
    mov dx,$3BA
    in al,dx
    and al,$80
    mov ah,al
    mov cx,$8000
  @@Temp3:
    in al,dx
    and al,$80
    cmp al,ah
    jne @@Temp4
    loop @@Temp3
    jmp near ptr @@Temp2
  @@Temp4:
    inc bx
  @@Temp2:
    mov byte ptr @Result,bl
  end;
end;

{$F-}
function GetAdapterType: Byte;
var
  Temp: TByteArray1;
begin
  if (OpCrArea23 <> 0) or (CheckMono = 0) then
  begin
    GetAdapterType := 0;
  end
  else if OpCrArea23 = 0 then
  begin
    asm
      mov dx,$3BA
      in al,dx
      mov ah,al
      and ah,$70
      mov al,3
      cmp ah,$50
      je @@Temp5
      dec al
      cmp ah,$10
      je @@Temp5
      dec al
    @@Temp5:
      mov byte ptr @Result,al
    end;
  end
  else
  begin
    GetAdapterType := 1;
  end;
end;

{$F+}
procedure SetMonoCursor(Arg: Byte); assembler;
asm
  mov ah,byte ptr Arg
  xor ah,1
  mov cl,5
  shl ah,cl
  mov al,byte ptr OpCrArea8
  and al,$1F
  or ah,al
  mov byte ptr OpCrArea8,ah
  mov al,$17
  mov dx,$3B4
  out dx,ax
end;

{$F-}
procedure OpCrtUpdateOpCrt12;
begin
  OpCrArea39 := Ptr(BiosSeg, 96);
  Move(PByte(Ptr(VideoPageFlagsWord, 65514))^, OpCrArea41Value, 6);       { Copy the data to the destination. }
  Move(PByte(Ptr(VideoPageFlagsWord, 45056))^, OpCrArea42Value, 6);
end;

{$F-}
procedure FlushScreen;
begin
  if (OpCrArea4Value <> 0) and (CSeg <> OpCrtView.v) and (OpCrtView.v <> OpCrArea37) then
  begin
    WriteLn('CRT/OPCRT conflict');
    Halt(1);
  end;
end;

{$F+}
function ExtendedKeyboard: Byte;
var
  Temp: TByteArray1;
begin
  ExtendedKeyboard := Ord(PByte(Ptr(BiosSeg, 150))^ and 16 <> 0);
end;

{$F-}
procedure SetOpCrt;
var
  Temp6: Text;
  Temp7: TFields absolute Temp6;
begin
  Assign(Temp6, '');                                                  { Associate the file with its DOS name. }
  OpCrArea37 := Temp7.v;
  if OpCrtView.v <> OpCrArea37 then
  begin
    FlushScreen;
  end;
end;

{$F+}
procedure OpCrtUpdateOpCrt13;
begin
  ExitAddress := OpCrArea38;
  SetCBreak(Boolean(OpCrArea32));                                     { Set DOS break checking. }
end;

{$F+}
procedure ExitOpCrt;
begin
  Halt(255);
end;

{$F+}
procedure OpCrtOpenReset3;
begin
  OpCrtUpdateOpCrt12;
  SetOpCrt;
  DirectVideo := 1;
  CheckSnow := 0;
  GetCBreak(OpCrArea32Flag);                                          { Read the DOS break setting. }
  SetCBreak(Boolean(0));
  OpCrArea38 := ExitAddress;
  ExitProc := @OpCrtUpdateOpCrt13;
  OpCrArea40Flag := OpCrArea41='COMPAQ';
  if OpCrArea42='Zenith' then
  begin
    OpCrArea40 := 1;
  end;
  OpCrtUpdateOpCrt30;
  asm
    in al,$61
    and al,$FC
    out $61,al
  end;
  if OpCrArea25 = 3 then
  begin
    SetMonoCursor(1);
  end;
  AssignConsole(Inputb);
  Reset(Input);                                                       { Open an existing file. }
  AssignConsole(OpCrtValue);
  Rewrite(Output);
  case PWord(OpCrArea39)^ of
    1543:
      begin
        if OpCrArea18 = 7 then
        begin
          PWord(OpCrArea39)^ := 2828;
        end;
      end;
    103:
      begin
        PWord(OpCrArea39)^ := 1543;
      end;
  end;
end;

{$F-}
procedure OpCrtUpdateOpCrt14; external;

{$F+}
function KeyReady: Byte; external;

{$F+}
function OpCrtGetOpCrt8: Word; external;

{$F-}
procedure OpCrtUpdateOpCrt15; external;

{$F+}
function OpCrtGetOpCrt9: Byte; external;

{$F-}
procedure OpCrtUpdateOpCrt16; external;

{$F-}
procedure OpCrtUpdateOpCrt17; external;

{$F-}
procedure OpCrtUpdateOpCrt18; external;

{$F-}
procedure OpCrtUpdateOpCrt19; external;

{$F-}
procedure OpCrtUpdateOpCrt20; external;

{$F-}
procedure OpCrtUpdateOpCrt21; external;

{$F-}
procedure OpCrtUpdateOpCrt22; external;

{$F-}
procedure OpCrtUpdateOpCrt23; external;

{$F-}
procedure OpCrtUpdateOpCrt24; external;

{$F-}
procedure OpCrtUpdateOpCrt25; external;

{$F-}
procedure OpCrtUpdateOpCrt26; external;

{$F-}
procedure OpCrtUpdateOpCrt27; external;

{$F+}
procedure AssignConsole(var Arg); external;

{$F+}
procedure OpCrtUpdateOpCrt28; external;

{$F+}
procedure OpCrtUpdateOpCrt29; external;

{$F-}
procedure OpCrtUpdateOpCrt30; external;

{$F+}
procedure MoveCursor(Col: Byte; Row: Byte); external;

{$F+}
function CursorCol: Byte; external;

{$F+}
function OpCrtGetOpCrt10: Byte; external;

{$F+}
procedure OpCrtUpdateOpCrt31(Arg: Word); external;

{$F+}
procedure SetTextMode(Arg: Word); external;

{$F+}
procedure SetWindow(Left: Byte; Top: Byte; Right: Byte; Bottom: Byte); external;

{$F+}
procedure ClearWindow; external;

{$F+}
procedure WaitMillis(Millis: Word); external;

{$F+}
procedure StartTone(Frequency: Word); external;

{$F+}
procedure StopTone; external;

procedure LinkOpCrt; begin
ErrorAddr := @GetAdapterType;                                         { Keep the procedure addresses together. }
ErrorAddr := @OpCrtUpdateOpCrt12;
ErrorAddr := @FlushScreen;
ErrorAddr := @SetOpCrt;
ErrorAddr := @OpCrtUpdateOpCrt14;
ErrorAddr := @OpCrtUpdateOpCrt15;
ErrorAddr := @OpCrtUpdateOpCrt16;
ErrorAddr := @OpCrtUpdateOpCrt17;
ErrorAddr := @OpCrtUpdateOpCrt18;
ErrorAddr := @OpCrtUpdateOpCrt19;
ErrorAddr := @OpCrtUpdateOpCrt20;                                     { Keep the procedure addresses together. }
ErrorAddr := @OpCrtUpdateOpCrt21;
ErrorAddr := @OpCrtUpdateOpCrt22;
ErrorAddr := @OpCrtUpdateOpCrt23;
ErrorAddr := @OpCrtUpdateOpCrt24;
ErrorAddr := @OpCrtUpdateOpCrt25;
ErrorAddr := @OpCrtUpdateOpCrt26;
ErrorAddr := @OpCrtUpdateOpCrt27;
ErrorAddr := @OpCrtUpdateOpCrt30;
end;
end.
