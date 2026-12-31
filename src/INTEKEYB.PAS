{ Interrupt/keyboard handlers. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit InteKeyb;
interface
uses Imports;
function InteKeybGetInteKeyb: byte;
function GetInteKeyb: byte;
procedure UpdateInteKeyb;
procedure InteKeybUpdateInteKeyb;
implementation
{ Leave state unchanged; this entry has an empty body. }
function InteKeybGetInteKeyb: byte;
begin end;
{ Leave state unchanged; this entry has an empty body. }
function GetInteKeyb: byte;
begin end;

{ Update InteArea, InteArea2. }
procedure UpdateInteKeyb;

begin
  if InteKeybGetInteKeyb=7 then begin
    InteArea := OpCrArea10;
  end else begin
    InteArea := OpCrArea9;
  end;
  InteArea2 := GetInteKeyb=1;
end;


{ Update InteArea12, InteArea8, InteArea3 and call UpdateInteKeyb. }
procedure InteKeybUpdateInteKeyb;

begin
  InteArea12 := PByte(ptr(BiosSeg, 132))^;
  UpdateInteKeyb;
  InteArea8 := 15;
  Intr(16, InteArea7);                                                { Call the Video BIOS. }
  InteArea3 := InteArea8;
  InteArea6 := InteArea7;
  InteArea4 := 25;
  InteArea7Word := 6656;
  Intr(16, InteArea7);
  if InteArea7=26 then begin
    InteArea4 := InteArea12+1;
  end else begin
    InteArea9 := -240;
    InteArea7Word := 4608;
    if (InteArea11<>65535) and (InteArea10 in [0..1]) then begin
      InteArea4 := InteArea12+1;
    end;
  end;
  if InteArea6=7 then begin
    InteArea5 := OpCrArea10;
  end else begin
    InteArea5 := OpCrArea9;
  end;
end;

end.
