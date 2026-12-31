{ Low-level services. }
{$G+,A+}
unit PartAsse;
interface
uses TTypes, TermVars, Dos, TermCnst;
type
  PByte = ^Byte;
var
  PartArea3Flag: Boolean absolute PartArea3;
  PartArea13Value: Byte absolute PartArea13;
  PartArea8View: TByteArray20 absolute PartArea8;
  PartArea8Word: Word absolute PartArea8;
  PartArea10Count: Longint absolute PartArea10;
  PartArea12Word: Word absolute PartArea12;
procedure UpdatePartAsse;
procedure PartAsseUpdatePartAsse;
function GetPartAsse: Byte;
function PartAsseGetPartAsse: Byte;
procedure LinkPartAsse;
implementation
{$L PartAsse.OBJ}
{$F-} procedure PartAsseUpdatePartAsse2; forward;

{$F+}
procedure UpdatePartAsse;
begin
  if PartAsseGetPartAsse = 7 then
  begin
    PartArea2 := PartArea;
  end
  else
  begin
    PartArea2 := OpCrArea10;
  end;
  PartArea3Flag := GetPartAsse = 1;
end;

{$F+}
procedure PartAsseUpdatePartAsse;
begin
  PartArea13Value := PByte(Ptr(BiosSeg, 132))^;
  UpdatePartAsse;
  PartArea9 := 15;
  Intr(16, Registers(PartArea8View));                                 { Call the Video BIOS. }
  PartArea4 := PartArea9;
  PartArea7 := PartArea8;
  PartArea5 := 25;
  PartArea8Word := 6656;
  Intr(16, Registers(PartArea8View));
  if PartArea8 = 26 then
  begin
    PartArea5 := PartArea13Value + 1;
  end
  else
  begin
    PartArea10Count := -240;
    PartArea8Word := 4608;
    if (PartArea12Word <> 65535) and (PartArea11 in [0, 1]) then
    begin
      PartArea5 := PartArea13Value + 1;
    end;
  end;
  if PartArea7 = 7 then
  begin
    PartArea6 := PartArea;
  end
  else
  begin
    PartArea6 := OpCrArea10;
  end;
end;

{$F-}
procedure PartAsseUpdatePartAsse2; external;

{$F+}
function GetPartAsse: Byte; external;

{$F+}
function PartAsseGetPartAsse: Byte; external;

procedure LinkPartAsse; begin
ErrorAddr := @PartAsseUpdatePartAsse2;                                { Keep the procedure addresses together. }
end;
end.
