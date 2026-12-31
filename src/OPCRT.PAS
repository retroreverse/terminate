{ Text display, keyboard and screen windows. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O-,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit OpCrt;
interface
uses Imports;
procedure OpCrtUpdateOpCrt34(var Arg);
function CheckMono: boolean;
procedure SetMonoCursor(Arg: byte);
function ExtendedKeyboard: boolean;
procedure OpCrtUpdateOpCrt33;
procedure ExitOpCrt;
procedure OpCrtOpenReset4;
implementation
{ Leave state unchanged; this entry has an empty body. }
procedure OpCrtUpdateOpCrt34(var Arg);
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure OpCrtUpdateOpCrt35; near;
begin end;
function GetAdapterType: byte; near; forward;
procedure OpCrtUpdateOpCrt32; near; forward;
procedure FlushScreen; near; forward;
procedure SetOpCrt; near; forward;

{ Transfer control to near in assembly. }
function CheckMono: boolean;

begin
  asm
    xor bx,bx
    int $11
    and ax,$30
    cmp ax,$30
    jne @Branch1
    mov dx,offset OpCrArea
    in al,dx
    and al,$80
    mov ah,al
    mov cx,$8000
  @Branch2:
    in al,dx
    and al,$80
    cmp al,ah
    jne @Branch3
    loop @Branch2
    jmp near ptr @Branch1
  @Branch3:
    inc bx
  @Branch1:
    mov byte ptr @Result,bl
  end;
end;


{ Set the result to 0 or 1. }
function GetAdapterType: byte;

begin
  if (OpCrArea23<>0) or not CheckMono then begin
    GetAdapterType := 0;
  end else if OpCrArea23=0 then begin
    asm
      mov dx,offset OpCrArea
      in al,dx
      mov ah,al
      and ah,$70
      mov al,3
      cmp ah,$50
      je @Branch4
      dec al
      cmp ah,$10
      je @Branch4
      dec al
    @Branch4:
      mov byte ptr @Result,al
    end;
  end else begin
    GetAdapterType := 1;
  end;
end;


{ Write to the hardware I/O port from assembly. }
procedure SetMonoCursor(Arg: byte); assembler;

  asm
    mov ah,byte ptr Arg
    xor ah,1
    mov cl,5
    shl ah,cl
    mov al,byte ptr OpCrArea7
    and al,$1F
    or ah,al
    mov byte ptr OpCrArea7,ah
    mov al,$17
    mov dx,offset FaxDArea4
    out dx,ax
  end;


{ Update OpCrArea39 and call move. }
procedure OpCrtUpdateOpCrt32;

begin
  OpCrArea39 := ptr(BiosSeg, 96);
  move(PByte(ptr(OpCrArea11, 65514))^, OpCrArea41, 6);                { Copy the data to the destination. }
  move(PByte(ptr(OpCrArea11, 45056))^, OpCrArea42, 6);
end;


{ Write "CRT/OPCRT conflict". }
procedure FlushScreen;

begin
  if (DgroArea341<>0) and ((cseg<>OpCrArea46) and (OpCrArea46<>OpCrArea37)) then begin
    writeln(StdOutput, 'CRT/OPCRT conflict');
    halt(1);
  end;
end;


{ Compute the result using PByte. }
function ExtendedKeyboard: boolean;

begin
  ExtendedKeyboard := PByte(ptr(BiosSeg, 150))^ and 16<>0;
end;


{ Associate a path with Temp3. }
procedure SetOpCrt;
var
  Temp: TByteArray236;  { temp }
  Num: word;
  Temp2: TByteArray18;  { temp2 }
  Temp3: text absolute Temp2;  { file used by SetOpCrt }

begin
  assign(Temp3, '');                                                  { Associate the file with its DOS name. }
  OpCrArea37 := Num;
  if OpCrArea46<>OpCrArea37 then begin
    FlushScreen;
  end;
end;


{ Update ExitAddress and call SetCBreak. }
procedure OpCrtUpdateOpCrt33;

begin
  ExitAddress := OpCrArea38;
  SetCBreak(OpCrArea32);                                              { Set DOS break checking. }
end;


{ Call halt. }
procedure ExitOpCrt;

begin
  halt(255);
end;


{ Update DirectVideo, CheckSnow, OpCrArea38 and call OpCrtUpdateOpCrt32. }
procedure OpCrtOpenReset4;

begin
  OpCrtUpdateOpCrt32;
  SetOpCrt;
  DirectVideo := 1;
  CheckSnow := 0;
  GetCBreak(OpCrArea32);                                              { Read the DOS break setting. }
  SetCBreak(0);
  OpCrArea38 := ExitAddress;
  ExitAddress := longint(@OpCrtUpdateOpCrt33);
  OpCrArea40 := OpCrArea41View='COMPAQ';
  if OpCrArea42View='Zenith' then begin
    OpCrArea40 := true;
  end;
  OpCrtUpdateOpCrt35;
  port[97] := port[97] and 252;
  if OpCrArea25=3 then begin
    SetMonoCursor(1);
  end;
  OpCrtUpdateOpCrt34(OpCrArea45);
  reset(OpCrArea45File);                                              { Open an existing file. }
  OpCrtUpdateOpCrt34(StdOutputValue);
  rewrite(StdOutput);
  case PWord(OpCrArea39)^ of
    1543: begin
      if OpCrArea18=7 then begin
        PWord(OpCrArea39)^ := 2828;
      end;
    end;
    103: begin
      PWord(OpCrArea39)^ := 1543;
    end;
  end;
end;

end.
