{ String and message helpers. }
{$G+,A+}
unit StriMess;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti29, StriHelp;
type
  TFields = record x: array[1..1] of Byte; v: Byte end;
  TItems = array[0..64999] of Byte;
  TFields2 = record x: array[1..2] of Byte; v: Byte end;
  TFields3 = record x: array[1..3] of Byte; v: Byte end;
  PString = ^String;
  PFields = ^TItems;
var
  StriAreaValue: Byte absolute StriArea;
  RandSeedb: Byte absolute RandSeed;
  StriArea5Value: Byte absolute StriArea5;
  StriArea4Value: Byte absolute StriArea4;
  StriArea3Text: String absolute StriArea3;
procedure UpdateStriMess(var Arg: OpenString; Arg2: String; Arg3: Byte);
function GetStriMess(Arg3: String): String;
function StriMessGetStriMess(Arg2: Longint; Arg3: Byte): String;
function StriMessGetStriMess2(Arg3: Longint): String;
function StriMessGetStriMess3(Arg2: Longint; Arg3: Byte): String;
function StriMessGetStriMess4(Arg3: Longint): String;
function StriMessGetStriMess5(Arg3: String): Longint;
function StriMessGetStriMess6(Arg3: String): Byte;
function StriMessGetStriMess7(Arg3: String): Real;
function StriMessGetStriMess8(Arg: Longint; Arg4: Word; Arg2: Byte; Arg3: Byte): String;
function StriMessGetStriMess9(Arg2: String; Arg3: Word): String;
function StriMessGetStriMess10(Arg2: String; Arg3: Byte): String;
function StriMessGetStriMess11(Arg2: Longint; Arg3: Byte): String;
function StriMessGetStriMess12(Arg4: String; Arg3: TSet32): String;
function StriMessGetStriMess13(Arg: String; Arg2: TSet32; Arg3: Byte): String;
function StriMessGetStriMess14(Arg5: String; Arg4: TSet32; Arg3: TStr1): String;
function StriMessGetStriMess15(Arg4: TSet32; Arg3: String): Byte;
function StriMessGetStriMess16(Arg3: String): String;
function StriMessGetStriMess17(Arg3: String): String;
function StriMessGetStriMess18(Arg4: String; Arg3: TSet32): String;
function StriMessGetStriMess19(Arg4: String; Arg3: TSet32): String;
function ClearStriMess(Arg2: Byte; Arg3: Byte): String;
function StriMessClearStriMess(Arg2: String; Arg3: Byte): String;
function StriMessClearStriMess2(Arg2: String; Arg3: Byte): String;
function StriMessGetStriMess20(Arg2: String; Arg3: Word): String;
function StriMessGetStriMess21(Arg2: String; Arg3: Word): String;
function StriMessGetStriMess22(Arg2: String; Arg3: Byte): String;
function StriMessGetStriMess23(Arg3: String): String;
function StriMessGetStriMess24(Arg3: String): String;
function StriMessGetStriMess25(Arg3: Word): String;
function StriMessGetStriMess26(Arg3: String): Byte;
function StriMessGetStriMess27(Arg3: Byte): String;
function StriMessGetStriMess28(Arg3: Byte): String;
function StriMessGetStriMess29(Arg2: String; Arg3: Byte): TStr80;
function StriMessGetStriMess30(Arg2: String; Arg3: Byte): String;
function StriMessGetStriMess31(Arg2: String; Arg3: Byte): String;
function StriMessGetStriMess32(Arg2: String; Arg3: Byte): String;
function StriMessGetStriMess33(Arg2: String; Arg3: Word): String;
function StriMessGetStriMess34(Arg4: String; Arg3: String): Byte;
function StriMessGetStriMess35(Arg4: String; Arg3: Longint): String;
function StriMessGetStriMess36(Arg6: String; Arg5: Real; Arg2: Real; Arg3: Byte): String;
function StriMessGetStriMess37(Arg5: String; Arg4: Longint; Arg3: Longint): String;
function StriMessGetStriMess38(Arg3: String): String;
function StriMessGetStriMess39(Arg3: String): String;
function StriMessGetStriMess40(Arg3: String): String;
function StriMessGetStriMess41(Arg3: Word): Word;
function StriMessGetStriMess42(Arg4: String; Arg3: String): Byte;
function StriMessGetStriMess43(Arg3: Longint): String;
procedure StriMessUpdateStriMess2(Arg5: Longint; var Arg4; var Arg3);
function StriMessGetStriMess44(Arg3: Byte): Byte;
function StriMessGetStriMess45(Arg4: String; Arg3: String): String;
function StriMessGetStriMess46(Arg: Real; Arg3: Real): Real;
function StriMessGetStriMess47(Arg: Real; Arg3: Real): Real;
implementation

{$F+}
procedure UpdateStriMess(var Arg: OpenString; Arg2: String; Arg3: Byte);
begin
  Arg := Copy(Arg2, 1, Arg3);                                         { Extract the required part of the string. }
end;

{$F+}
function GetStriMess(Arg3: String): String;
var
  Value: Word;
  Idx: Integer absolute Value;
  Value2: Byte absolute Arg3;
  Temp: TFields absolute Arg3;
  Temp2: TItems absolute Arg3;
begin
  Arg3 := StriHelpGetStriHelp11(Arg3);
  for Idx := 1 to Value2 do
  begin
    if Value = 1 then
    begin
      Temp.v := StriHelpGetStriHelp10(Temp.v);
    end
    else if Temp2[Value - 1] = 32 then
    begin
      Temp2[Value] := StriHelpGetStriHelp10(Temp2[Value]);
    end
    else if (Temp2[Value - 1] in [32..64]) and (Temp2[Value - 1] <> 39) then
    begin
      Temp2[Value] := StriHelpGetStriHelp10(Temp2[Value]);
    end;
  end;
  GetStriMess := Arg3;
end;

{$F+}
function StriMessGetStriMess(Arg2: Longint; Arg3: Byte): String;
var
  Num: TStr21;
  Temp3: TStr20 absolute Num;
  Value3: Byte absolute Num;
begin
  Str(Arg2: Arg3, Temp3);                                             { Convert the number to text. }
  if Value3 > Arg3 then
  begin
    Temp3 := '?'+Copy(Num, Value3 - Arg3 + 2, Value3);
  end;
  StriMessGetStriMess := Num;
end;

{$F+}
function StriMessGetStriMess2(Arg3: Longint): String;
var
  Temp4: TStr11;
begin
  Str(Arg3, Temp4);                                                   { Convert the number to text. }
  StriMessGetStriMess2 := Temp4;
end;

{$F+}
function StriMessGetStriMess3(Arg2: Longint; Arg3: Byte): String;
var
  Temp4: TStr11;
  vCb: Byte absolute Temp4;
begin
  Str(Arg2, Temp4);                                                   { Convert the number to text. }
  while vCb < Arg3 do
  begin
    Temp4 := '0'+Temp4;
  end;
  if vCb > Arg3 then
  begin
    Temp4 := '?'+Copy(Temp4, vCb - Arg3 + 2, 10);
  end;
  StriMessGetStriMess3 := Temp4;
end;

{$F+}
function StriMessGetStriMess4(Arg3: Longint): String;
begin
  if Arg3=0 then
  begin
    StriMessGetStriMess4 := '';
  end
  else
  begin
    StriMessGetStriMess4 := StriMessGetStriMess2(Arg3);
  end;
end;

{$F+}
function StriMessGetStriMess5(Arg3: String): Longint;
var
  Idx2: Integer;
  Total: Longint;
  Temp5: Real;
  Num2: Word absolute Total;
  Num3: Word absolute Idx2;
  Value2: Byte absolute Arg3;
  Temp2: TItems absolute Arg3;
begin
  if Value2 = 0 then
  begin
    StriMessGetStriMess5 := 0;
  end
  else
  begin
    Total := 1;
    while Temp2[Num2] in [45, 48..57] do
    begin
      Inc(Total);
    end;
    Delete(Arg3, Num2, 255);                                          { Remove characters from the string. }
    if Value2 = 0 then
    begin
      StriMessGetStriMess5 := 0;
    end
    else
    begin
      Val(Arg3, Total, Idx2);
      if Num3 = 0 then
      begin
        StriMessGetStriMess5 := Total;
      end
      else
      begin
        Val(Arg3, Temp5, Idx2);                                       { Read the number and return the error position. }
        if (Num3 = 0) and (Temp5<2147483647.0) then
        begin
          StriMessGetStriMess5 := Trunc(Temp5);
        end
        else
        begin
          StriMessGetStriMess5 := 0;
        end;
      end;
    end;
  end;
end;

{$F+}
function StriMessGetStriMess6(Arg3: String): Byte;
var
  Value2: Byte absolute Arg3;
  Temp: TFields absolute Arg3;
begin
  if Value2 = 0 then
  begin
    StriMessGetStriMess6 := 0;
  end
  else
  begin
    StriMessGetStriMess6 := Temp.v;
  end;
end;

{$F+}
function StriMessGetStriMess7(Arg3: String): Real;
var
  Idx3: Integer;
  Temp6: Real;
  Num4: Word absolute Idx3;
  Value2: Byte absolute Arg3;
  Temp2: TItems absolute Arg3;
begin
  if Value2 = 0 then
  begin
    StriMessGetStriMess7 := 0;
  end
  else
  begin
    if Copy(Arg3, 1, 1)='.' then                                      { Extract the required part of the string. }
    begin
      Arg3 := '0'+Arg3;
    end;
    if (Copy(Arg3, 1, 1)='-') and (Copy(Arg3, 2, 1)='.') then
    begin
      Insert('0', Arg3, 2);
    end;
    if Temp2[Value2] = 46 then
    begin
      Delete(Arg3, Value2, 1);                                        { Remove characters from the string. }
    end;
    Val(Arg3, Temp6, Idx3);
    if Num4 = 0 then
    begin
      StriMessGetStriMess7 := Temp6;
    end
    else
    begin
      StriMessGetStriMess7 := 0;
    end;
  end;
end;

{$F+}
function StriMessGetStriMess8(Arg: Longint; Arg4: Word; Arg2: Byte; Arg3: Byte): String;
var
  Num: TStr21;
  Temp3: TStr20 absolute Num;
  Value3: Byte absolute Num;
  Temp7: Real absolute Arg4;
begin
  Str(Temp7: Arg2: Arg3, Temp3);                                      { Convert the number to text. }
  if Value3 > Arg2 then
  begin
    Temp3 := '?'+Copy(Num, Value3 - Arg2 + 2, Value3);
  end;
  StriMessGetStriMess8 := Num;
end;

{$F+}
function StriMessGetStriMess9(Arg2: String; Arg3: Word): String;
var
  Value4: Byte;
  Value: TByteArray1;
  Value5: Byte absolute Arg2;
  Value2: Byte absolute Arg3;
begin
  Value4 := Word(Value5 + (Value2 - Round((Value5)/2.0) - 1));
  while Value5 < Value4 do
  begin
    Arg2 := ' '+Arg2;
  end;
  StriMessGetStriMess9 := Arg2;
end;

{$F+}
function StriMessGetStriMess10(Arg2: String; Arg3: Byte): String;
var
  Value5: Byte absolute Arg2;
begin
  while Value5 < Arg3 do
  begin
    Arg2 := ' '+Arg2;
  end;
  StriMessGetStriMess10 := Arg2;
end;

{$F+}
function StriMessGetStriMess11(Arg2: Longint; Arg3: Byte): String;
var
  Num: TStr21;
  Temp3: TStr20 absolute Num;
  Value3: Byte absolute Num;
begin
  Temp3 := StriMessGetStriMess(Arg2, 11);
  while Pos(' ', Num) <> 0 do                                         { Locate the text in the string. }
  begin
    Delete(Num, Pos(' ', Num), 1);
  end;
  if Value3 > 3 then
  begin
    Insert(StriArea2, Temp3, Value3 - 2);
  end;
  if Value3 > 7 then
  begin
    Insert(StriArea2, Temp3, Value3 - 6);                             { Insert the text at the requested position. }
  end;
  if Value3 > 11 then
  begin
    Insert(StriArea2, Temp3, Value3 - 10);
  end;
  if Value3 > 15 then
  begin
    Insert(StriArea2, Temp3, Value3 - 14);
  end;
  if Value3 > Arg3 then
  begin
    Temp3 := '?'+Copy(Num, Value3 - Arg3 + 2, Value3);                { Extract the required part of the string. }
  end;
  StriMessGetStriMess11 := StriMessGetStriMess10(Num, Arg3);
end;

{$F+}
function StriMessGetStriMess12(Arg4: String; Arg3: TSet32): String;
var
  Value6: Byte;
  Temp8: TByteArray1;
  Value7: Byte absolute Arg4;
  Temp9: TItems absolute Arg4;
begin
  Value6 := Value7;
  while Value6 > 0 do
  begin
    if Temp9[Value6] in Arg3 then
    begin
      Delete(Arg4, Value6, 1);                                        { Remove characters from the string. }
    end;
    Dec(Value6);
  end;
  StriMessGetStriMess12 := Arg4;
end;

{$F+}
function StriMessGetStriMess13(Arg: String; Arg2: TSet32; Arg3: Byte): String;
var
  Value6: Byte;
  Value8: Byte absolute Arg;
  Temp10: TItems absolute Arg;
begin
  for Value6 := 1 to Value8 do
  begin
    if Temp10[Value6] in Arg2 then
    begin
      Temp10[Value6] := Arg3;
    end;
  end;
  StriMessGetStriMess13 := Arg;
end;

{$F+}
function StriMessGetStriMess14(Arg5: String; Arg4: TSet32; Arg3: TStr1): String;
var
  Value9: Byte;
  Temp11: TByteArray1;
  Value10: Byte absolute Arg5;
  Temp12: TItems absolute Arg5;
begin
  for Value9 := Value10 downto 1 do
  begin
    if Temp12[Value9] in Arg4 then
    begin
      Insert(Arg3, Arg5, Value9);                                     { Insert the text at the requested position. }
    end;
  end;
  StriMessGetStriMess14 := Arg5;
end;

{$F+}
function StriMessGetStriMess15(Arg4: TSet32; Arg3: String): Byte;
var
  Value9: Byte;
  Value2: Byte absolute Arg3;
  Temp2: TItems absolute Arg3;
begin
  StriMessGetStriMess15 := 0;
  for Value9 := 1 to Value2 do
  begin
    if Temp2[Value9] in Arg4 then
    begin
      StriMessGetStriMess15 := 1;
      Break;
    end;
  end;
end;

{$F+}
function StriMessGetStriMess16(Arg3: String): String;
var
  Value2: Byte absolute Arg3;
  Temp: TFields absolute Arg3;
begin
  while (Value2 > 0) and (Temp.v = 32) do
  begin
    Delete(Arg3, 1, 1);                                               { Remove characters from the string. }
  end;
  StriMessGetStriMess16 := Arg3;
end;

{$F+}
function StriMessGetStriMess17(Arg3: String): String;
var
  Temp2: TItems absolute Arg3;
  Value2: Byte absolute Arg3;
begin
  while Temp2[Value2] = 32 do
  begin
    Value2 := Value2 - 1;
  end;
  StriMessGetStriMess17 := Arg3;
end;

{$F+}
function StriMessGetStriMess18(Arg4: String; Arg3: TSet32): String;
var
  Value7: Byte absolute Arg4;
  Temp13: TFields absolute Arg4;
begin
  while (Value7 > 0) and (Temp13.v in Arg3) do
  begin
    Delete(Arg4, 1, 1);                                               { Remove characters from the string. }
  end;
  StriMessGetStriMess18 := Arg4;
end;

{$F+}
function StriMessGetStriMess19(Arg4: String; Arg3: TSet32): String;
var
  Temp9: TItems absolute Arg4;
  Value7: Byte absolute Arg4;
begin
  while Temp9[Value7] in Arg3 do
  begin
    Value7 := Value7 - 1;
  end;
  StriMessGetStriMess19 := Arg4;
end;

{$F+}
function ClearStriMess(Arg2: Byte; Arg3: Byte): String;
var
  Temp14: TByteArray254;
  Value11: Byte;
  Value12: Byte;
  TextBuf: String absolute Value12;
begin
  if Arg3 > 132 then
  begin
    Arg3 := 132;
  end;
  FillChar(Value11, Arg3, Arg2);                                      { Initialise the work area. }
  Value12 := Arg3;
  ClearStriMess := TextBuf;
end;

{$F+}
function StriMessClearStriMess(Arg2: String; Arg3: Byte): String;
var
  Temp15: TByteArray254;
  Value13: Byte;
  Value14: Byte;
  Temp16: TItems absolute Value14;
  TextBuf2: String absolute Value14;
  Value5: Byte absolute Arg2;
  Temp17: TFields absolute Arg2;
begin
  if Value5 >= Arg3 then
  begin
    StriMessClearStriMess := Arg2;
  end
  else
  begin
    Value14 := Arg3;
    Move(Temp17.v, Value13, Value5);                                  { Copy the data to the destination. }
    if Value5 < 255 then
    begin
      FillChar(Temp16[Succ(Value5)], Arg3 - Value5, 32);
    end;
    StriMessClearStriMess := TextBuf2;
  end;
end;

{$F+}
function StriMessClearStriMess2(Arg2: String; Arg3: Byte): String;
var
  Temp15: TByteArray254;
  Value13: Byte;
  Value14: Byte;
  Temp16: TItems absolute Value14;
  TextBuf2: String absolute Value14;
  Value5: Byte absolute Arg2;
  Temp17: TFields absolute Arg2;
begin
  if Value5 >= Arg3 then
  begin
    StriMessClearStriMess2 := Arg2;
  end
  else if Value5 < 255 then
  begin
    Value14 := Arg3;
    Move(Temp17.v, Temp16[Arg3 + 1 - Value5], Value5);                { Copy the data to the destination. }
    FillChar(Value13, Arg3 - Value5, 32);
    StriMessClearStriMess2 := TextBuf2;
  end;
end;

{$F+}
function StriMessGetStriMess20(Arg2: String; Arg3: Word): String;
var
  Value4: Byte;
  Value2: Byte absolute Arg3;
begin
  for Value4 := 1 to Value2 do
  begin
    Arg2 := Arg2+' ';
  end;
  StriMessGetStriMess20 := Arg2;
end;

{$F+}
function StriMessGetStriMess21(Arg2: String; Arg3: Word): String;
var
  Value4: Byte;
  Value2: Byte absolute Arg3;
begin
  for Value4 := 1 to Value2 do
  begin
    Arg2 := ' '+Arg2;
  end;
  StriMessGetStriMess21 := Arg2;
end;

{$F+}
function StriMessGetStriMess22(Arg2: String; Arg3: Byte): String;
var
  Value5: Byte absolute Arg2;
begin
  if Value5 <= Arg3 then
  begin
    StriMessGetStriMess22 := Arg2;
  end
  else
  begin
    Delete(Arg2, Arg3, 255);                                          { Remove characters from the string. }
    StriMessGetStriMess22 := Arg2+#16;
  end;
end;

{$F+}
function StriMessGetStriMess23(Arg3: String): String;
var
  Temp2: TItems absolute Arg3;
  Value2: Byte absolute Arg3;
begin
  Arg3 := StriMessGetStriMess12(Arg3, [32]);
  if (Temp2[Value2] <> 92) and (Temp2[Value2] <> 58) and (Value2 <> 0) then
  begin
    Arg3 := Arg3+'\';
  end;
  StriMessGetStriMess23 := Arg3;
end;

{$F+}
function StriMessGetStriMess24(Arg3: String): String;
var
  Value2: Byte absolute Arg3;
  Temp2: TItems absolute Arg3;
  Temp18: TFields2 absolute Arg3;
  Temp19: TFields3 absolute Arg3;
begin
  if (Value2 <> 0) and (Temp2[Value2] = 92) and ((Value2 <> 3) or (Temp18.v <> 58) or
(Temp19.v <> 92)) then
  begin
    Value2 := Value2 - 1;
  end;
  StriMessGetStriMess24 := Arg3;
end;

{$F+}
function StriMessGetStriMess25(Arg3: Word): String;
var
  Temp20: TStr17;
  Dispatch4: Integer;
  Num: Word;
  Temp21: TStr16 absolute Temp20;
  Num5: Word absolute Dispatch4;
  Temp22: TItems absolute Temp20;
begin
  if Arg3 < 256 then
  begin
    Temp21 := '00000000';
    for Dispatch4 := 0 to 7 do
    begin
      Num := 1 shl Num5;
      if Arg3 and Num = Num then
      begin
        Temp22[8 - Num5] := 49;
      end;
    end;
  end
  else
  begin
    Temp21 := ClearStriMess(48, 16);
    for Dispatch4 := 0 to 15 do
    begin
      Num := 1 shl Num5;
      if Arg3 and Num = Num then
      begin
        Temp22[16 - Num5] := 49;
      end;
    end;
  end;
  StriMessGetStriMess25 := Temp20;
end;

{$F+}
function StriMessGetStriMess26(Arg3: String): Byte;
var
  Value2: Byte absolute Arg3;
  Temp: TFields absolute Arg3;
begin
  if Value2 = 0 then
  begin
    StriMessGetStriMess26 := 0;
  end
  else
  begin
    StriMessGetStriMess26 := Temp.v;
  end;
end;

{$F+}
function StriMessGetStriMess27(Arg3: Byte): String;
begin
  if Arg3 <> 0 then
  begin
    StriMessGetStriMess27 := 'On ';
  end
  else
  begin
    StriMessGetStriMess27 := 'Off';
  end;
end;

{$F+}
function StriMessGetStriMess28(Arg3: Byte): String;
begin
  if Arg3 <> 0 then
  begin
    StriMessGetStriMess28 := 'Yes';
  end
  else
  begin
    StriMessGetStriMess28 := 'No ';
  end;
end;

{$F+}
function StriMessGetStriMess29(Arg2: String; Arg3: Byte): TStr80;
var
  Value4: Byte;
  Value: Byte;
  Temp23: TStr81;
  Value15: Byte absolute Temp23;
  Temp24: TStr80 absolute Temp23;
  Temp25: TItems absolute Arg2;
  Value5: Byte absolute Arg2;
begin
  Value15 := 0;
  Value4 := 1;
  Value := 1;
  while Arg3 > 0 do
  begin
    while (Temp25[Value4] = 32) or (Temp25[Value4] = 9) do
    begin
      Inc(Value4);
    end;
    Value := Value4;
    while (Temp25[Value] <> 32) and (Value <= Value5) and (Value < 255) do
    begin
      Inc(Value);
    end;
    Temp24 := Copy(Arg2, Value4, Value - Value4);                     { Extract the required part of the string. }
    Value4 := Value;
    Dec(Arg3);
  end;
  StriMessGetStriMess29 := Temp23;
end;

{$F+}
function StriMessGetStriMess30(Arg2: String; Arg3: Byte): String;
var
  Value4: Byte;
  Value: Byte;
  Value16: Byte;
  Total2: TByteArray1;
  Temp25: TItems absolute Arg2;
  Value5: Byte absolute Arg2;
begin
  Value4 := 1;
  Value := 1;
  while Arg3 > 0 do
  begin
    while (Temp25[Value4] = 32) or (Temp25[Value4] = 9) do
    begin
      Inc(Value4);
    end;
    Value16 := Value4;
    Value := Value4;
    while (Temp25[Value] <> 32) and (Value <= Value5) and (Value < 255) do
    begin
      Inc(Value);
    end;
    Value4 := Value;
    Dec(Arg3);
  end;
  Delete(Arg2, Value16, Value4 - Value16);                            { Remove characters from the string. }
  StriMessGetStriMess30 := Arg2;
end;

{$F+}
function StriMessGetStriMess31(Arg2: String; Arg3: Byte): String;
var
  Value: Word;
  Value17: Byte absolute Value;
  Value5: Byte absolute Arg2;
  Temp25: TItems absolute Arg2;
begin
  StriMessGetStriMess31 := '';
  if (Arg3 > 0) and (Value5 <> 0) then
  begin
    Arg2 := Arg2+',';
    Value := 1;
    Dec(Arg3);
    while (Arg3 > 0) and (Value5 > Value) do
    begin
      if Temp25[Value] = 44 then
      begin
        Dec(Arg3);
      end;
      Inc(Value);
    end;
    Arg3 := Value17;
    while (Temp25[Arg3] <> 44) and (Arg3 < Value5) do
    begin
      Inc(Arg3);
    end;
    StriMessGetStriMess31 := Copy(Arg2, Value, Arg3 - Value);         { Extract the required part of the string. }
  end;
end;

{$F+}
function StriMessGetStriMess32(Arg2: String; Arg3: Byte): String;
var
  Value: Word;
  Value17: Byte absolute Value;
  Value5: Byte absolute Arg2;
  Temp25: TItems absolute Arg2;
begin
  StriMessGetStriMess32 := '';
  if (Arg3 > 0) and (Value5 <> 0) then
  begin
    Value := 1;
    Arg3 := Arg3 shl 1 - 1;
    while (Arg3 > 0) and (Value5 > Value) do
    begin
      if Temp25[Value] = 34 then
      begin
        Dec(Arg3);
      end;
      Inc(Value);
    end;
    Arg3 := Value17;
    while (Temp25[Arg3] <> 34) and (Arg3 <= Value5) do
    begin
      Inc(Arg3);
    end;
    StriMessGetStriMess32 := Copy(Arg2, Value, Arg3 - Value);         { Extract the required part of the string. }
  end;
end;

{$F+}
function StriMessGetStriMess33(Arg2: String; Arg3: Word): String;
var
  Temp25: TItems absolute Arg2;
  Idx4: Integer absolute Arg3;
  Value5: Byte absolute Arg2;
begin
  while (Temp25[Arg3] = 32) and (Value5 > Idx4) do
  begin
    Inc(Arg3);
  end;
  { Extract the required part of the string. }
  StriMessGetStriMess33 := StriMessGetStriMess17(Copy(Arg2, Arg3, 255));
end;

{$F+}
function StriMessGetStriMess34(Arg4: String; Arg3: String): Byte;
var
  Value18: Byte;
  Temp26: Byte;
  Value19: Byte;
  Value2: Byte absolute Arg3;
  Value7: Byte absolute Arg4;
  Temp9: TItems absolute Arg4;
  Temp2: TItems absolute Arg3;
begin
  StriMessGetStriMess34 := 0;
  Temp26 := Value2 - Value7 + 1;
  while Temp26 >= 1 do
  begin
    Value18 := 1;
    for Value19 := Temp26 to Lo(Temp26 + Value7 - 1) do
    begin
      if Temp2[Value19] <> Temp9[Value19 - Temp26 + 1] then
      begin
        Value18 := 0;
      end;
    end;
    if Value18 <> 0 then
    begin
      StriMessGetStriMess34 := Temp26;
      Break;
    end;
    Dec(Temp26);
  end;
end;

{$F+}
function StriMessGetStriMess35(Arg4: String; Arg3: Longint): String;
var
  Value4: Byte;
  Value7: Byte absolute Arg4;
  Temp9: TItems absolute Arg4;
begin
  RandSeed := Arg3;
  for Value4 := 1 to Value7 do
  begin
    Temp9[Value4] := Temp9[Value4] xor StriMessGetStriMess41(256);
  end;
  StriMessGetStriMess35 := Arg4;
end;

{$F+}
function StriMessGetStriMess36(Arg6: String; Arg5: Real; Arg2: Real; Arg3: Byte): String;
var
  Total2: Pointer;
  Value20: Byte;
  Temp27: TByteArray257;
  Num6: Word;
  Temp28: TItems absolute Temp27;
  TextBuf3: String absolute Temp27;
  Value21: Byte absolute Arg6;
begin
  Randomize;
  Num6 := Random(4) + 237;
  GetMem(Total2, Num6);                                               { Allocate the work area. }
  RandSeed := Random(20000);
  for Value20 := 1 to 237 do
  begin
    Temp28[Value20] := Random(256);
  end;
  TextBuf3 := Arg6;
  PString(Total2)^ := Arg6;
  Arg6 := TextBuf3;
  if Arg3 <> 0 then
  begin
    RandSeed := Trunc(Arg5);
  end
  else
  begin
    RandSeed := Round(Arg2);
  end;
  for Value20 := 1 to Value21 do
  begin
    PFields(Total2)^[Value20] := PFields(Total2)^[Value20] xor Random(256);
  end;
  for Value20 := 1 to Value21 do
  begin
    PFields(Total2)^[Value20] := PFields(Total2)^[Value20] xor 255;
  end;
  if Arg3 <> 0 then
  begin
    RandSeed := Round(Arg2);
  end
  else
  begin
    RandSeed := Trunc(Arg5);
  end;
  for Value20 := 1 to Value21 do
  begin
    PFields(Total2)^[Value20] := PFields(Total2)^[Value20] xor Random(256);
  end;
  TextBuf3 := PString(Total2)^;
  TextBuf3 := Arg6;
  StriMessGetStriMess36 := PString(Total2)^;
  FreeMem(Total2, Num6);                                              { Return the work area to the heap. }
end;

{$F+}
function StriMessGetStriMess37(Arg5: String; Arg4: Longint; Arg3: Longint): String;
var
  Total2: Longint;
  Value20: Byte;
  Addr: Pointer absolute Total2;
  Value10: Byte absolute Arg5;
  Temp12: TItems absolute Arg5;
begin
  Arg5 := StriMessGetStriMess35(Arg5, Arg4);
  Addr := nil;
  for Value20 := 1 to Value10 do
  begin
    if Value20 mod 3 = 0 then
    begin
      Total2 := Temp12[Value20] * 13 + Total2;
    end
    else if Value20 mod 2 = 0 then
    begin
      Total2 := Temp12[Value20] * 11 + Total2;
    end
    else
    begin
      Total2 := Temp12[Value20] + Total2;
    end;
  end;
  if Total2 xor (-1161942338)<>Arg3 then
  begin
    StriAreaValue := 1;
  end;
  StriMessGetStriMess37 := Arg5;
end;

{$F+}
function StriMessGetStriMess38(Arg3: String): String;
var
  Value4: Byte;
  Value: Byte;
  Value16: Byte;
  Temp26: TByteArray257;
  TextBuf4: String absolute Temp26;
  Value22: Byte absolute Temp26;
  Value2: Byte absolute Arg3;
  Temp2: TItems absolute Arg3;
begin
  if (Pos('%', Arg3) <> 0) and (Value2 > 3) then                      { Locate the text in the string. }
  begin
    Value16 := 1;
    while Value16 < Value2 do
    begin
      Value4 := Value16;
      while (Temp2[Value4] <> 37) and (Value4 <= Value2) do
      begin
        Inc(Value4);
      end;
      Value := Value4 + 1;
      while not (Temp2[Value] in [32, 37]) and (Value < Value2) do
      begin
        Inc(Value);
      end;
      if Temp2[Value] = 32 then
      begin
        Value16 := Value + 1;
      end
      else if (Value <= Value2) and (Temp2[Value] <> 37) then
      begin
        Value16 := 255;
      end
      else
      begin
        { Extract the required part of the string. }
        TextBuf4 := GetEnv(StriHelpGetStriHelp12(Copy(Arg3, Value4 + 1, Value - Value4 - 1)));
        Delete(Arg3, Value4, Value - Value4 + 1);
        Insert(TextBuf4, Arg3, Value4);
        Value16 := Value4 + Value22;
      end;
    end;
  end;
  StriMessGetStriMess38 := Arg3;
end;

{$F+}
function StriMessGetStriMess39(Arg3: String): String;
var
  Value4: Byte;
  Temp29: TByteArray257;
  Value23: Byte absolute Temp29;
  TextBuf5: String absolute Temp29;
  Value2: Byte absolute Arg3;
  Temp2: TItems absolute Arg3;
begin
  Value23 := 0;
  for Value4 := 1 to Value2 do
  begin
    if (Temp2[Value4] < 128) and not (Temp2[Value4] in [0..31, 34, 42, 43, 47, 58..63, 91..93,
123, 125]) then
    begin
      TextBuf5 := TextBuf5+Chr(Temp2[Value4]);
    end
    else if Temp2[Value4] = 92 then
    begin
      TextBuf5 := TextBuf5+'\\';
    end
    else
    begin
      TextBuf5 := TextBuf5+'\'+DosUti29GetDosUti293(Temp2[Value4]);
    end;
  end;
  StriMessGetStriMess39 := Copy(TextBuf5, 1, 256);                    { Extract the required part of the string. }
end;

{$F+}
function StriMessGetStriMess40(Arg3: String): String;
var
  Value4: Byte;
  Temp29: TByteArray257;
  Value23: Byte absolute Temp29;
  TextBuf5: String absolute Temp29;
  Value2: Byte absolute Arg3;
  Temp2: TItems absolute Arg3;
begin
  Value23 := 0;
  Value4 := 1;
  while Value4 <= Value2 do
  begin
    if Temp2[Value4] <> 92 then
    begin
      TextBuf5 := TextBuf5+Chr(Temp2[Value4]);
    end
    else if (Temp2[Value4] = 92) and (Temp2[Value4 + 1] = 92) then
    begin
      TextBuf5 := TextBuf5+'\';
      Inc(Value4);
    end
    else
    begin
      TextBuf5 := TextBuf5+Chr(Word(UppercaseDosUti29(Chr(Temp2[Value4 + 1])+Chr(Temp2[Value4 +
2]))));
      Inc(Value4, 2);
    end;
    Inc(Value4);
  end;
  StriMessGetStriMess40 := TextBuf5;
end;

{$F+}
function StriMessGetStriMess41(Arg3: Word): Word; assembler;
asm
  mov ax,word ptr RandSeedb
  mov bx,word ptr RandSeed+2
  mov cx,ax
  mul word ptr StriArea5Value
  shl cx,1
  shl cx,1
  shl cx,1
  add ch,cl
  add dx,cx
  add dx,bx
  shl bx,1
  shl bx,1
  add dx,bx
  add dh,bl
  mov cl,5
  shl bx,cl
  add dh,bl
  add ax,1
  adc dx,0
  mov word ptr RandSeedb,ax
  mov word ptr RandSeed+2,dx
  xor ax,ax
  mov bx,word ptr Arg3
  or bx,bx
  je @@Temp30
  xchg dx,ax
  div bx
  xchg dx,ax
@@Temp30:
end;

{$F+}
function StriMessGetStriMess42(Arg4: String; Arg3: String): Byte;
var
  Value18: Byte;
  Temp26: TByteArray1;
  Value7: Byte absolute Arg4;
  Value2: Byte absolute Arg3;
  Temp: TFields absolute Arg3;
  Temp18: TFields2 absolute Arg3;
  Temp2: TItems absolute Arg3;
  Temp9: TItems absolute Arg4;
  {$F+}
  procedure StriMessUpdateStriMess(var InnerArg: OpenString);
  var
    Temp31: TStr9;
    Temp32: TStr3;
    Temp33: TStr8 absolute Temp31;
    Value24: Byte absolute InnerArg;
  begin
    Temp32 := '   ';
    Value18 := Pos('.', InnerArg);                                    { Locate the text in the string. }
    if Value18 <> 0 then
    begin
      UpdateStriMess(Temp32, StriMessClearStriMess(Copy(InnerArg, Value18 + 1, 255), 3), 3);
    end
    else
    begin
      Value18 := Value24 + 1;
    end;
    if Pos('*', Temp32) <> 0 then
    begin
      UpdateStriMess(Temp32, Copy(Temp32, 1, Pos('*', Temp32))+StriMessGetStriMess13(Copy(Temp32, Pos('*', Temp32) + 1,
  255), [0..255], 42), 3);
    end;
    UpdateStriMess(Temp33, StriMessClearStriMess(Copy(InnerArg, 1, Value18 - 1), 8), 8);
    if Pos('*', Temp31) <> 0 then                                     { Locate the text in the string. }
    begin
      UpdateStriMess(Temp33, Copy(Temp31, 1, Pos('*', Temp31))+StriMessGetStriMess13(Copy(Temp31, Pos('*', Temp31) + 1,
  255), [0..255], 42), 8);
    end;
    InnerArg := Temp31+Temp32;
  end;

begin
  StriMessGetStriMess42 := 0;
  if (Value7 = 0) or (Value2 = 0) or (Arg3='.') or (Value7 > 12) or (Value2 > 12) or (Pos('*', Arg3) = 0) and (
Pos('?', Arg3) = 0) and (Arg4<>Arg3) then
  begin
    Exit;
  end;
  if Temp.v = 46 then
  begin
    Insert('*', Arg3, 1);                                             { Insert the text at the requested position. }
  end;
  if (Arg3='*.*') or (Arg3='*') then
  begin
    StriMessGetStriMess42 := 1;
  end
  else
  begin
    Arg4 := StriHelpGetStriHelp12(Arg4);
    Arg3 := StriHelpGetStriHelp12(Arg3);
    if (Temp.v = 42) and (Temp18.v <> 46) then
    begin
      if Pos(Copy(Arg3, 2, 255), Arg4) <> 0 then                      { Locate the text in the string. }
      begin
        StriMessGetStriMess42 := 1;
      end;
    end
    else
    begin
      StriMessUpdateStriMess(Arg4);
      StriMessUpdateStriMess(Arg3);
      Value18 := 1;
      while ((Temp9[Value18] = Temp2[Value18]) or (Temp2[Value18] = 42) or (
Temp2[Value18] = 63) and (Temp9[Value18] <> 32)) and (Value18 < 12) do
      begin
        Inc(Value18);
      end;
      if Value18 = 12 then
      begin
        StriMessGetStriMess42 := 1;
      end;
    end;
  end;
end;

{$F+}
function StriMessGetStriMess43(Arg3: Longint): String;
var
  Temp20: TStr17;
  Dispatch4: Integer;
  Num: Word;
  Dispatch5: Word;
  Temp21: TStr16 absolute Temp20;
  Num5: Word absolute Dispatch4;
  Temp22: TItems absolute Temp20;
begin
  Temp21 := StriMessGetStriMess(Arg3, 8);
  if StriArea4Value <> 0 then
  begin
    Num := 1;
    for Dispatch5 := 1 to StriArea4Value do
    begin
      Num := Num * 10;
    end;
    if Num<=Arg3 then
    begin
      Delete(Temp20, 1, 1);                                           { Remove characters from the string. }
      Insert(StriArea3Text, Temp21, 8 - StriArea4Value);
    end
    else
    begin
      Delete(Temp20, 1, 2);
      Insert('0'+StriArea3Text, Temp21, 7 - StriArea4Value);
      for Dispatch4 := 5 to 8 do
      begin
        if Temp22[Num5] = 32 then
        begin
          Temp22[Num5] := 48;
        end;
      end;
    end;
  end;
  if StriArea3 = 0 then
  begin
    Temp21 := Temp20+' ';
  end;
  StriMessGetStriMess43 := Temp20;
end;

{$F+}
procedure StriMessUpdateStriMess2(Arg5: Longint; var Arg4; var Arg3);
var
  Total3: Longint;
  Value25: Byte absolute Total3;
  Value10: Byte absolute Arg5;
begin
  Move(Value10, Value25, 4);                                          { Copy the data to the destination. }
  Word(Arg3) := Word(Total3 and 65535);
  Word(Arg4) := Word(Total3 shr 16 and 65535);
end;

{$F+}
function StriMessGetStriMess44(Arg3: Byte): Byte;
var
  Temp34: TByteArray1;
begin
  StriMessGetStriMess44 := Lo(Arg3 and 240 shr 4 * 10 + Arg3 and 15);
end;

{$F+}
function StriMessGetStriMess45(Arg4: String; Arg3: String): String;
var
  Value26: Byte;
  Temp29: TByteArray1;
  Value7: Byte absolute Arg4;
begin
  repeat
    Value26 := Pos(Arg4, Arg3);                                       { Locate the text in the string. }
    if Value26 <> 0 then
    begin
      Delete(Arg3, Value26, Value7);
    end;
  until Value26 = 0;
  StriMessGetStriMess45 := Arg3;
end;

{$F+}
function StriMessGetStriMess46(Arg: Real; Arg3: Real): Real;
begin
  if Arg>0 then
  begin
    StriMessGetStriMess46 := Exp(Ln(Arg) * Arg3);
  end
  else if Arg<0 then
  begin
    StriMessGetStriMess46 := 1.0/Exp(Ln(-Arg) * Arg3);
  end
  else
  begin
    StriMessGetStriMess46 := 1.0;
  end;
end;

{$F+}
function StriMessGetStriMess47(Arg: Real; Arg3: Real): Real;
begin
  StriMessGetStriMess47 := Arg3 - (Trunc(Arg3/Arg)) * Arg;
end;

end.
