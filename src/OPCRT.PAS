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
procedure OpCrtUpdateOpCrt34(var Arg);
begin end;
procedure OpCrtUpdateOpCrt35; near;
begin end;
function GetAdapterType: byte; near; forward;
procedure OpCrtUpdateOpCrt32; near; forward;
procedure FlushScreen; near; forward;
procedure SetOpCrt; near; forward;

function CheckMono: boolean;

begin
  asm
    xor bx,bx
    int $11
    and ax,$30
    cmp ax,$30
    jne @Branch1
    mov dx,$3BA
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


function GetAdapterType: byte;

begin
  if (OpCrArea22<>0) or not CheckMono then begin
    GetAdapterType := 0;
  end else if OpCrArea22=0 then begin
    asm
      mov dx,$3BA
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


procedure SetMonoCursor(Arg: byte); assembler;

  asm
    mov ah,byte ptr Arg
    xor ah,1
    mov cl,5
    shl ah,cl
    mov al,byte ptr OpCrArea6
    and al,$1F
    or ah,al
    mov byte ptr OpCrArea6,ah
    mov al,$17
    mov dx,$3B4
    out dx,ax
  end;


procedure OpCrtUpdateOpCrt32;

begin
  OpCrArea37 := ptr(BiosSeg, 96);
  move(PByte(ptr(OpCrArea10, 65514))^, OpCrArea40, 6);                { Copy the data to the destination. }
  move(PByte(ptr(OpCrArea10, 45056))^, OpCrArea41, 6);
end;


procedure FlushScreen;

begin
  if (DgroArea206<>0) and ((cseg<>OpCrArea45) and (OpCrArea45<>OpCrArea36)) then begin
    writeln(StdOutput, 'CRT/OPCRT conflict');
    halt(1);
  end;
end;


function ExtendedKeyboard: boolean;

begin
  ExtendedKeyboard := PByte(ptr(BiosSeg, 150))^ and 16<>0;
end;


procedure SetOpCrt;
var
  Temp: TByteArray236;
  Num: word;
  Temp2: TByteArray18;
  Temp3: text absolute Temp2;

begin
  assign(Temp3, '');                                                  { Associate the file with its DOS name. }
  OpCrArea36 := Num;
  if OpCrArea45<>OpCrArea36 then begin
    FlushScreen;
  end;
end;


procedure OpCrtUpdateOpCrt33;

begin
  ExitAddress := OpCrArea38;
  SetCBreak(OpCrArea31);                                              { Set DOS break checking. }
end;


procedure ExitOpCrt;

begin
  halt(255);
end;


procedure OpCrtOpenReset4;

begin
  OpCrtUpdateOpCrt32;
  SetOpCrt;
  DirectVideo := 1;
  CheckSnow := 0;
  GetCBreak(OpCrArea31);                                              { Read the DOS break setting. }
  SetCBreak(0);
  OpCrArea38 := ExitAddress;
  ExitAddress := longint(@OpCrtUpdateOpCrt33);
  OpCrArea39 := OpCrArea40View='COMPAQ';
  if OpCrArea41View='Zenith' then begin
    OpCrArea39 := true;
  end;
  OpCrtUpdateOpCrt35;
  port[97] := port[97] and 252;
  if OpCrArea24=3 then begin
    SetMonoCursor(1);
  end;
  OpCrtUpdateOpCrt34(OpCrArea44);
  reset(OpCrArea44File);                                              { Open an existing file. }
  OpCrtUpdateOpCrt34(StdOutputValue);
  rewrite(StdOutput);
  case PWord(OpCrArea37)^ of
    1543: begin
      if OpCrArea17=7 then begin
        PWord(OpCrArea37)^ := 2828;
      end;
    end;
    103: begin
      PWord(OpCrArea37)^ := 1543;
    end;
  end;
end;

end.
