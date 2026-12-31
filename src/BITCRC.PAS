{ Bit/CRC primitives. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit BitCrc;
interface
uses Imports;
procedure BitCrcUpdateBitCrc3;
procedure BitCrcUpdateBitCrc4;
procedure UpdateBitCrc(Arg: byte; Arg2: pointer);
procedure BitCrcUpdateBitCrc;
implementation
{ Leave state unchanged; this entry has an empty body. }
procedure BitCrcUpdateBitCrc3;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure BitCrcUpdateBitCrc4;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure BitCrcUpdateBitCrc2; near;
begin end;
function GetBitCrc: pointer; near; forward;
function BitCrcGetBitCrc: byte; near; forward;

{ Update ErrTArea2, BitCArea9 and call move. }
procedure UpdateBitCrc(Arg: byte; Arg2: pointer);
var
  ArgView: longint absolute Arg2;

begin
  if BitCArea7=0 then begin
    exit;
  end;
  if Arg<>0 then begin
    move(BitCArea14, PByte(BitCArea10)^, 5);                          { Copy the data to the destination. }
    ErrTArea2 := 0;
    BitCArea9 := ArgView;
    SetIntVec(0, longint(@BitCrcUpdateBitCrc3));
  end else begin
    move(BitCArea13, PByte(BitCArea10)^, 5);
    SetIntVec(0, BitCArea8);
  end;
end;


{ Call runerror and compute the return value. }
function GetBitCrc: pointer;
label
  l;

begin
  goto l;
  runerror($FF);
l:
  asm
    mov bx,offset l
    sub bx,4
    mov ax,cs:[bx]
    mov dx,cs:[bx+2]
    add ax,$B
    mov word ptr @result,ax
    mov word ptr @result+2,dx
  end;
end;


{ Copy data from Temp2.f to BitCArea15. }
function BitCrcGetBitCrc: byte;
var
  Temp: TByteArray5;  { temp }
  Temp2: TFields absolute Temp;

begin
  GetIntVec(0, BitCArea8);                                            { Save the interrupt vector. }
  BitCArea10 := GetBitCrc;
  move(PByte(BitCArea10)^, BitCArea13, 5);
  BitCArea14 := 234;
  Temp2.f := longint(@BitCrcUpdateBitCrc4);
  move(Temp2.f, BitCArea15, 4);
  BitCArea12 := BitCArea10;
  inc(BitCArea12Word, 5);
  BitCArea11 := BitCArea11+BitCArea18;
  SetIntVec(0, longint(@BitCrcUpdateBitCrc3));
  BitCrcUpdateBitCrc2;
  BitCrcGetBitCrc := 1;
end;


{ Update BitCArea16, BitCArea18, BitCArea17 and call UpdateBitCrc. }
procedure BitCrcUpdateBitCrc;

begin
  BitCArea16 := 0;
  BitCArea18 := 0;
  BitCArea17 := 0;
  BitCArea7 := BitCrcGetBitCrc;
  if BitCArea7<>0 then begin
    UpdateBitCrc(1, nil);
  end;
end;

end.
