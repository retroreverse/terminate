{ Async Professional port. }
{$G+,A-}
unit AsynPro8;
interface
uses TTypes, TermVars, Dos, TermCnst;
type
  PByte = ^Byte;
  TView = record case Byte of 0: (Filler: array[1..2] of Byte; FieldValue: Byte);
    1: (Filler2: array[1..3] of Byte; FieldValue2: Byte) end;
  PFields = ^TView;
  TFields = record x: array[1..16] of Byte; v: Word end;
  TFields2 = record x: array[1..2] of Byte; v: Word end;
  TFields3 = record x: array[1..18] of Byte; v: Byte end;
  TItems = array[0..64999] of Byte;
  TFields4 = record x: array[1..1] of Byte; v: Byte end;
  TItems2 = array[0..16249] of Longint;
  TFields5 = record x: array[1..109] of Byte; v: TCallBack73 end;
  TItems3 = array[0..16249] of Pointer;
  PFields2 = ^TFields5;
  TItem = record v: Byte; x: array[1..3] of Byte end;
  TItems4 = array[0..16249] of TItem;
var
  VideoPageFlagsWord: Word absolute VideoPageFlags;
  DosUArea46Ptr: Pointer absolute DosUArea46;
  FaxCArea25Ptr: Pointer absolute FaxCArea25;
  ClosArea156Ptr: Pointer absolute ClosArea156;
  FaxCArea26Ptr: Pointer absolute FaxCArea26;
  ClosArea157Ptr: Pointer absolute ClosArea157;
  ExitAddress: Longint absolute ExitProc;                         { Previous termination routine }
  AsynArea103Word: Word absolute AsynArea103;
  ClosArea154View: TItems2 absolute ClosArea154;
  ClosArea154View2: TItems3 absolute ClosArea154;
  ClosArea154View3: TItems4 absolute ClosArea154;
function GetAsynPro8: Byte;
function AsynPro8GetAsynPro8(Arg: Byte): String;
function UppercaseAsynPro8(var Arg2; Arg3: Byte; Arg4: String; Arg: Byte): Byte;
procedure UpdateAsynPro8(Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
procedure AsynPro8UpdateAsynPro8(Arg6: Word; Arg7: Word; Arg8: Word; Arg9: Word; Arg10: Word; Arg11: Word; Arg2: Word;
  Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
procedure AsynPro8UpdateAsynPro82(Arg2: Word; Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
procedure AsynPro8UpdateAsynPro83(Arg4: Word; Arg: Word);
procedure AsynPro8UpdateAsynPro84(Arg10: Word; Arg11: Word; Arg2: Word; Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
procedure AsynPro8UpdateAsynPro85(Arg6: Word; Arg7: Word; Arg8: Word; Arg9: Word; Arg10: Word; Arg11: Word; Arg2: Word;
  Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
procedure AsynPro8UpdateAsynPro86(Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
procedure AsynPro8UpdateAsynPro87(Arg11: Word; Arg2: Word; Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
procedure AsynPro8UpdateAsynPro88(Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
procedure AsynPro8UpdateAsynPro89(Arg2: Word; Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
procedure AsynPro8UpdateAsynPro810(Arg5: Word; Arg4: Word; Arg: Word);
procedure AsynPro8UpdateAsynPro811(Arg4: Word; Arg: Word);
function AsynPro8GetAsynPro82(Arg4: Word; Arg: Word): Byte;
function AsynPro8GetAsynPro83(Arg4: Word; Arg: Word): Byte;
procedure AsynPro8UpdateAsynPro812(Arg4: Word; Arg: Word);
procedure AsynPro8UpdateAsynPro813(Arg5: Word; Arg4: Word; Arg: Word);
procedure AsynPro8UpdateAsynPro814(Arg5: Word; Arg4: Word; Arg: Word);
procedure AsynPro8UpdateAsynPro815(Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
procedure AsynPro8UpdateAsynPro816(Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
function AsynPro8GetAsynPro84(Arg4: Word; Arg: Word): Byte;
function AsynPro8GetAsynPro85(Arg4: Word; Arg: Word): Byte;
procedure AsynPro8UpdateAsynPro817(Arg11: Word; Arg2: Word; Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
function AsynPro8GetAsynPro86(Arg4: Word; Arg: Word): Byte;
procedure AsynPro8UpdateAsynPro818(Arg11: Word; Arg2: Word; Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
function AsynPro8GetAsynPro87(Arg4: Word; Arg: Word): Byte;
procedure AsynPro8UpdateAsynPro819(Arg2: Word; Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
procedure AsynPro8UpdateAsynPro820(Arg7: Word; Arg8: Word; Arg9: Word; Arg10: Word; Arg11: Word; Arg2: Word; Arg3: Word;
  Arg5: Word; Arg4: Word; Arg: Word);
procedure AsynPro8UpdateAsynPro821(Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
procedure AsynPro8UpdateAsynPro822(Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
procedure AsynPro8UpdateAsynPro823;
function AsynPro8GetAsynPro88: Byte;
procedure AsynPro8UpdateAsynPro824;
procedure AsynPro8UpdateAsynPro825;
implementation

{$F+}
function GetAsynPro8: Byte;
var
  Num: Word;
  Num2: Word;
  Temp: TByteArray20;
  Addr: Pointer;
  Num3: Word absolute Temp;
  Temp2: TFields absolute Temp;
  Temp3: TFields2 absolute Temp;
  Temp4: TFields3 absolute Temp;
  Addr2: Pointer absolute Num2;
begin
  GetAsynPro8 := 0;
  Addr := Ptr(VideoPageFlagsWord, 65534);
  if PByte(Addr)^ > 252 then
  begin
    Exit;
  end;
  Num3 := 49152;
  Temp2.v := 0;
  Temp3.v := 0;
  Intr(21, Registers(Temp));
  if (Temp2.v = 0) and (Temp3.v = 0) or Odd(Temp4.v) then
  begin
    Exit;
  end;
  Num := Temp2.v;
  Num2 := Temp3.v;
  with PFields(Addr2)^ do
  begin
    if FieldValue2 and 128 = 128 then
    begin
      Exit;
    end;
    if (FieldValue < 252) or (FieldValue = 252) and (FieldValue2 > 3) then
    begin
      GetAsynPro8 := 1;
    end;
  end;
end;

{$F+}
function AsynPro8GetAsynPro8(Arg: Byte): String;
var
  Temp5: TStr3;
  Temp6: Shortint absolute Arg;
begin
  Str(Temp6 + 1, Temp5);                                              { Convert the number to text. }
  AsynPro8GetAsynPro8 := 'COM'+Temp5;
end;

{$F+}
function UppercaseAsynPro8(var Arg2; Arg3: Byte; Arg4: String; Arg: Byte): Byte;
var
  Temp7: TItems absolute Arg4;
  Value: Byte absolute Arg4;
  Temp8: TFields4 absolute Arg4;
begin
  UppercaseAsynPro8 := 0;
  Inc(Byte(Arg2));
  if Arg <> 0 then
  begin
    Arg3 := Byte(UpCase(Char(Arg3)));                                 { Convert the character to upper case. }
    Temp7[Byte(Arg2)] := Byte(UpCase(Char(Temp7[Byte(Arg2)])));
  end;
  if Temp7[Byte(Arg2)] = Arg3 then
  begin
    if Byte(Arg2) = Value then
    begin
      Byte(Arg2) := 0;
      UppercaseAsynPro8 := 1;
    end;
  end
  else if Byte(UpCase(Char(Temp8.v))) = Arg3 then
  begin
    Byte(Arg2) := 1;
  end
  else
  begin
    Byte(Arg2) := 0;
  end;
end;

{$F+}
procedure UpdateAsynPro8(Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
begin
end;

{$F+}
procedure AsynPro8UpdateAsynPro8(Arg6: Word; Arg7: Word; Arg8: Word; Arg9: Word; Arg10: Word; Arg11: Word; Arg2: Word;
  Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
begin
  PortResult := 8905;
end;

{$F+}
procedure AsynPro8UpdateAsynPro82(Arg2: Word; Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
begin
  PortResult := 8905;
end;

{$F+}
procedure AsynPro8UpdateAsynPro83(Arg4: Word; Arg: Word);
begin
  PortResult := 8905;
end;

{$F+}
procedure AsynPro8UpdateAsynPro84(Arg10: Word; Arg11: Word; Arg2: Word; Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
begin
  PortResult := 8905;
end;

{$F+}
procedure AsynPro8UpdateAsynPro85(Arg6: Word; Arg7: Word; Arg8: Word; Arg9: Word; Arg10: Word; Arg11: Word; Arg2: Word;
  Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
begin
  PortResult := 8905;
end;

{$F+}
procedure AsynPro8UpdateAsynPro86(Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
begin
  PortResult := 8905;
end;

{$F+}
procedure AsynPro8UpdateAsynPro87(Arg11: Word; Arg2: Word; Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
begin
  PortResult := 8905;
end;

{$F+}
procedure AsynPro8UpdateAsynPro88(Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
begin
  PortResult := 8905;
end;

{$F+}
procedure AsynPro8UpdateAsynPro89(Arg2: Word; Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
begin
  PortResult := 8905;
end;

{$F+}
procedure AsynPro8UpdateAsynPro810(Arg5: Word; Arg4: Word; Arg: Word);
begin
  PortResult := 8905;
end;

{$F+}
procedure AsynPro8UpdateAsynPro811(Arg4: Word; Arg: Word);
begin
  PortResult := 8905;
end;

{$F+}
function AsynPro8GetAsynPro82(Arg4: Word; Arg: Word): Byte;
begin
  PortResult := 8905;
  AsynPro8GetAsynPro82 := 0;
end;

{$F+}
function AsynPro8GetAsynPro83(Arg4: Word; Arg: Word): Byte;
begin
  PortResult := 8905;
  AsynPro8GetAsynPro83 := 0;
end;

{$F+}
procedure AsynPro8UpdateAsynPro812(Arg4: Word; Arg: Word);
begin
  PortResult := 8905;
end;

{$F+}
procedure AsynPro8UpdateAsynPro813(Arg5: Word; Arg4: Word; Arg: Word);
begin
  PortResult := 8905;
end;

{$F+}
procedure AsynPro8UpdateAsynPro814(Arg5: Word; Arg4: Word; Arg: Word);
begin
  PortResult := 8905;
end;

{$F+}
procedure AsynPro8UpdateAsynPro815(Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
begin
  PortResult := 8905;
end;

{$F+}
procedure AsynPro8UpdateAsynPro816(Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
begin
  PortResult := 8905;
end;

{$F+}
function AsynPro8GetAsynPro84(Arg4: Word; Arg: Word): Byte;
begin
  PortResult := 8905;
  AsynPro8GetAsynPro84 := 0;
end;

{$F+}
function AsynPro8GetAsynPro85(Arg4: Word; Arg: Word): Byte;
begin
  PortResult := 8905;
  AsynPro8GetAsynPro85 := 0;
end;

{$F+}
procedure AsynPro8UpdateAsynPro817(Arg11: Word; Arg2: Word; Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
begin
  PortResult := 8905;
end;

{$F+}
function AsynPro8GetAsynPro86(Arg4: Word; Arg: Word): Byte;
begin
  PortResult := 8905;
  AsynPro8GetAsynPro86 := 0;
end;

{$F+}
procedure AsynPro8UpdateAsynPro818(Arg11: Word; Arg2: Word; Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
begin
  PortResult := 8905;
end;

{$F+}
function AsynPro8GetAsynPro87(Arg4: Word; Arg: Word): Byte;
begin
  PortResult := 8905;
  AsynPro8GetAsynPro87 := 0;
end;

{$F+}
procedure AsynPro8UpdateAsynPro819(Arg2: Word; Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
begin
  PortResult := 8905;
end;

{$F+}
procedure AsynPro8UpdateAsynPro820(Arg7: Word; Arg8: Word; Arg9: Word; Arg10: Word; Arg11: Word; Arg2: Word; Arg3: Word;
  Arg5: Word; Arg4: Word; Arg: Word);
begin
  PortResult := 8905;
end;

{$F+}
procedure AsynPro8UpdateAsynPro821(Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
begin
  PortResult := 8905;
end;

{$F+}
procedure AsynPro8UpdateAsynPro822(Arg3: Word; Arg5: Word; Arg4: Word; Arg: Word);
begin
  PortResult := 8905;
end;

{$F+}
procedure AsynPro8UpdateAsynPro823;
begin
  WritArea129 := @AsynPro8UpdateAsynPro8;
  AsynArea86 := @AsynPro8UpdateAsynPro82;
  WritArea130 := @AsynPro8UpdateAsynPro83;
  DosUArea46Ptr := @AsynPro8UpdateAsynPro84;
  AsynArea87 := @AsynPro8UpdateAsynPro85;
  FaxCArea25Ptr := @AsynPro8UpdateAsynPro86;
  WritArea131 := @AsynPro8UpdateAsynPro87;
  ClosArea156Ptr := @AsynPro8UpdateAsynPro88;
  AsynArea88 := @AsynPro8UpdateAsynPro89;
  FaxCArea26Ptr := @AsynPro8UpdateAsynPro810;
  AsynArea89 := @AsynPro8UpdateAsynPro811;
  ClosArea157Ptr := @AsynPro8GetAsynPro82;
  AsynArea90 := @AsynPro8GetAsynPro83;
  DownArea52 := @AsynPro8UpdateAsynPro812;
  MainArea12 := @AsynPro8UpdateAsynPro813;
  MainArea13 := @AsynPro8UpdateAsynPro814;
  MainArea14 := @AsynPro8UpdateAsynPro815;
  MainArea15 := @AsynPro8UpdateAsynPro816;
  AsynArea91 := @AsynPro8GetAsynPro84;
  AsynArea92 := @AsynPro8GetAsynPro85;
  AsynArea93 := @AsynPro8UpdateAsynPro817;
  AsynArea94 := @AsynPro8GetAsynPro86;
  AsynArea95 := @AsynPro8UpdateAsynPro818;
  AsynArea96 := @AsynPro8GetAsynPro87;
  AsynArea97 := @AsynPro8UpdateAsynPro819;
  AsynArea98 := @AsynPro8UpdateAsynPro820;
  AsynArea99 := @AsynPro8UpdateAsynPro821;
  AsynArea100 := @AsynPro8UpdateAsynPro822;
end;

{$F+}
function AsynPro8GetAsynPro88: Byte;
begin
  AsynPro8GetAsynPro88 := 0;
end;

{$F+}
procedure AsynPro8UpdateAsynPro824;
var
  Value2: Byte;
begin
  ExitAddress := AsynArea102;
  for Value2 := 1 to 36 do
  begin
    if ClosArea154View[Value2]<>0 then
    begin
      PFields2(ClosArea154View2[Value2])^.v(ClosArea154View3[Value2].v);
    end;
  end;
end;

{$F+}
procedure AsynPro8UpdateAsynPro825;
begin
  AsynPro8UpdateAsynPro823;
  for AsynArea103 := 1 to 36 do
  begin
    ClosArea154View2[AsynArea103Word] := nil;
  end;
  AsynArea102 := ExitAddress;
  ExitProc := @AsynPro8UpdateAsynPro824;                              { Set the DOS exit procedure. }
  AsynArea101 := @AsynPro8UpdateAsynPro810;
end;

end.
