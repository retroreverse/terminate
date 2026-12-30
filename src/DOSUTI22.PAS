{ DOS utilities. }
{$G+,A+}
unit DosUti22;
interface
uses TTypes, TermVars, Dos, TermCnst, StriMess;
type
  TFields = record x: array[1..2] of Byte; v: Byte end;
  TFields2 = record x: array[1..1] of Byte; v: Byte end;
  TFields3 = record x: array[1..2] of Byte; v: Word end;
  TFields4 = record x: array[1..4] of Byte; v: Word end;
  TFields5 = record x: array[1..16] of Byte; v: Word end;
  TFields6 = record x: array[1..14] of Byte; v: Longint end;
  TFields7 = record x: array[1..3] of Byte; v: Word end;
  TFields8 = record x: array[1..1] of Byte; v: Longint end;
  TFields9 = record x: array[1..1] of Byte; v: TByteArray10 end;
  TFields10 = record x: array[1..1] of Byte; v: Word end;
var
  ScrArea16Word: Word absolute ScrArea16;
  ScrArea15Value: Byte absolute ScrArea15;
  StarArea6Value: Byte absolute StarArea6;
procedure UpdateDosUti22(Arg: Longint; var Arg2);
function GetDosUti22(Arg2: TByteArray3): Longint;
procedure DosUti22UpdateDosUti22(Arg: Longint; var Arg2);
function DosUti22GetDosUti22(Arg2: Longint): Longint;
function DosUti22GetDosUti222(Arg2: Longint): String;
function DosUti22GetDosUti223(Arg2: Longint): String;
procedure DosUti22UpdateDosUti222;
function DosUti22GetDosUti224(Arg2: Byte): Byte;
function DosUti22GetDosUti225: Byte;
procedure ClearDosUti22(var Arg; Arg2: Pointer);
function DosUti22ClearDosUti22: Longint;
function DosUti22GetDosUti226: Byte;
function DosUti22GetDosUti227: Byte;
function DosUti22GetDosUti228: Byte;
function DosUti22GetDosUti229: Byte;
function DosUti22GetDosUti2210: Byte;
function DosUti22GetDosUti2211: Byte;
function DosUti22ClearDosUti222(Arg2: Byte): Word;
function DosUti22ClearDosUti223: Longint;
function DosUti22ClearDosUti224: Byte;
procedure DosUti22ClearDosUti225(var Arg; var Arg2);
function DosUti22GetDosUti2212: Byte;
function DosUti22GetDosUti2213: Byte;
procedure DosUti22ClearDosUti226(Arg3: Byte; var Arg; var Arg2);
function DosUti22GetDosUti2214(Arg2: Byte): Longint;
function DosUti22GetDosUti2215(Arg2: Byte): Byte;
function DosUti22GetDosUti2216(Arg2: Byte): Byte;
procedure DosUti22ClearDosUti227(var Arg2);
function DosUti22GetDosUti2217: Byte;
function DosUti22GetDosUti2218: Longint;
function DosUti22GetDosUti2219(Arg2: Byte): Longint;
procedure DosUti22ClearDosUti228(var Arg; Arg2: Pointer);
procedure DosUti22UpdateDosUti223;
procedure DosUti22UpdateDosUti224(Arg2: Byte);
procedure DosUti22UpdateDosUti225;
procedure DosUti22UpdateDosUti226;
procedure DosUti22ClearDosUti229(Arg: Longint; Arg2: Longint);
procedure DosUti22ClearDosUti2210;
procedure DosUti22ClearDosUti2211;
procedure DosUti22UpdateDosUti227;
implementation

{$F+}
procedure UpdateDosUti22(Arg: Longint; var Arg2);
begin
  TFields(Arg2).v := Word(Arg mod 75);
  TFields2(Arg2).v := Word(Arg div 75 mod 60);
  Byte(Arg2) := Word(Arg div 4500);
end;

{$F+}
function GetDosUti22(Arg2: TByteArray3): Longint;
var
  Temp: TFields absolute Arg2;
  Temp2: TFields2 absolute Arg2;
  Value: Byte absolute Arg2;
begin
  GetDosUti22 := Temp.v + (Temp2.v * 75 + Longint(Value) * 60 * 75);
end;

{$F+}
procedure DosUti22UpdateDosUti22(Arg: Longint; var Arg2);
var
  Value2: Byte absolute Arg;
  Temp3: TFields2 absolute Arg;
  Temp4: TFields absolute Arg;
begin
  TFields(Arg2).v := Value2;
  TFields2(Arg2).v := Temp3.v;
  Byte(Arg2) := Temp4.v;
end;

{$F+}
function DosUti22GetDosUti22(Arg2: Longint): Longint;
var
  Temp5: TByteArray4;
  Value3: Byte absolute Temp5;
  Temp6: TByteArray3 absolute Temp5;
begin
  DosUti22UpdateDosUti22(Arg2, Value3);
  DosUti22GetDosUti22 := GetDosUti22(Temp6);
end;

{$F+}
function DosUti22GetDosUti222(Arg2: Longint): String;
var
  Value4: TByteArray2;
  Value5: Byte;
  Temp7: Byte;
  Value6: Byte absolute Value4;
begin
  DosUti22UpdateDosUti22(Arg2, Temp7);
  DosUti22GetDosUti222 := StriMessGetStriMess3(Temp7, 2)+':'+StriMessGetStriMess3(Value5, 2)+'.'+StriMessGetStriMess3(
  Value6 * 100 div 75, 2);
end;

{$F+}
function DosUti22GetDosUti223(Arg2: Longint): String;
var
  Value4: TByteArray2;
  Value5: Byte;
  Temp7: Byte;
  Value6: Byte absolute Value4;
begin
  UpdateDosUti22(Arg2, Temp7);
  DosUti22GetDosUti223 := StriMessGetStriMess3(Temp7, 2)+':'+StriMessGetStriMess3(Value5, 2)+'.'+StriMessGetStriMess3(
  Value6 * 100 div 75, 2);
end;

{$F+}
procedure DosUti22UpdateDosUti222;
var
  Dispatch4: TByteArray20;
  Num: Word absolute Dispatch4;
  Temp8: TFields3 absolute Dispatch4;
begin
  Num := 4352;
  Intr(47, Registers(Dispatch4));                                     { Call the Multiplex interrupt. }
  if Num = 255 then
  begin
    Num := 5388;
    Intr(47, Registers(Dispatch4));
    ScrArea16Word := Temp8.v;
    ScrArea15Value := 1;
  end;
end;

{$F+}
function DosUti22GetDosUti224(Arg2: Byte): Byte;
var
  Temp9: TByteArray21;
  Num2: Word absolute Temp9;
  Temp10: TFields4 absolute Temp9;
  Temp11: TByteArray20 absolute Temp9;
  Temp12: TFields3 absolute Temp9;
begin
  DosUti22GetDosUti224 := 0;
  if ScrArea15Value <> 0 then
  begin
    Num2 := 5387;
    Temp10.v := Arg2 - 1;
    Intr(47, Registers(Temp11));                                      { Call the Multiplex interrupt. }
    if (Temp12.v = 44461) and (Num2 <> 0) then
    begin
      DosUti22GetDosUti224 := 1;
    end;
  end;
end;

{$F+}
function DosUti22GetDosUti225: Byte;
var
  Dispatch6: TByteArray27;
  Dispatch11: TByteArray20;
  Num3: Word absolute Dispatch11;
  Temp13: TFields5 absolute Dispatch11;
  Temp14: TFields3 absolute Dispatch11;
  Value7: Byte absolute Dispatch6;
begin
  Num3 := 5389;
  Temp13.v := SSeg;
  Temp14.v := Ofs(Value7);
  Intr(47, Registers(Dispatch11));                                    { Call the Multiplex interrupt. }
  DosUti22GetDosUti225 := Value7;
end;

{$F+}
procedure ClearDosUti22(var Arg; Arg2: Pointer);
begin
  FillChar(Byte(Arg), 26, 0);
  TFields(Arg).v := 3;
  TFields2(Arg).v := StarArea6Value;
  Byte(Arg) := 26;
  TFields6(Arg).v := Longint(Arg2);
end;

{$F+}
function DosUti22ClearDosUti22: Longint;
var
  Dispatch5: TByteArray20;
  Value8: TByteArray26;
  Dispatch13: TByteArray6;
  Value9: Byte absolute Dispatch13;
  Value10: Byte absolute Value8;
  Temp15: TFields5 absolute Dispatch5;
  Temp16: TFields3 absolute Dispatch5;
  Num4: Word absolute Dispatch5;
  Temp17: TFields4 absolute Dispatch5;
  Temp18: TFields7 absolute Value8;
  Temp19: TFields8 absolute Dispatch13;
begin
  FillChar(Value9, 5, 0);                                             { Initialise the work area. }
  ClearDosUti22(Value10, @Value9);
  Value9 := 6;
  Temp15.v := SSeg;
  Temp16.v := Ofs(Value10);
  Num4 := 5392;
  Temp17.v := StarArea6Value;
  Intr(47, Registers(Dispatch5));
  DosUArea2 := Temp18.v;
  DosUti22ClearDosUti22 := Temp19.v;
end;

{$F+}
function DosUti22GetDosUti226: Byte;
var
  Value4: TByteArray1;
begin
  DosUti22GetDosUti226 := Ord(DosUti22ClearDosUti22 and 1=1);
end;

{$F+}
function DosUti22GetDosUti227: Byte;
var
  Value4: TByteArray1;
begin
  DosUti22GetDosUti227 := Ord(DosUti22ClearDosUti22 and 2=0);
end;

{$F+}
function DosUti22GetDosUti228: Byte;
var
  Value4: TByteArray1;
begin
  DosUti22GetDosUti228 := Ord(DosUti22ClearDosUti22 and 4=4);
end;

{$F+}
function DosUti22GetDosUti229: Byte;
var
  Value4: TByteArray1;
begin
  DosUti22GetDosUti229 := Ord(DosUti22ClearDosUti22 and 16=16);
end;

{$F+}
function DosUti22GetDosUti2210: Byte;
var
  Value4: TByteArray1;
begin
  DosUti22GetDosUti2210 := Ord(DosUti22ClearDosUti22 and 256=256);
end;

{$F+}
function DosUti22GetDosUti2211: Byte;
var
  Value4: TByteArray1;
begin
  DosUti22GetDosUti2211 := Ord(DosUti22ClearDosUti22 and 512=512);
end;

{$F+}
function DosUti22ClearDosUti222(Arg2: Byte): Word;
var
  Dispatch6: TByteArray26;
  Dispatch11: TByteArray20;
  Value8: Word;
  Value11: Byte;
  Dispatch12: Byte;
  Value7: Byte absolute Dispatch6;
  Temp13: TFields5 absolute Dispatch11;
  Temp14: TFields3 absolute Dispatch11;
  Num3: Word absolute Dispatch11;
  Temp20: TFields4 absolute Dispatch11;
  Temp21: TFields7 absolute Dispatch6;
begin
  FillChar(Dispatch12, 4, 0);                                         { Initialise the work area. }
  ClearDosUti22(Value7, @Dispatch12);
  Dispatch12 := 7;
  Value11 := Arg2;
  Temp13.v := SSeg;
  Temp14.v := Ofs(Value7);
  Num3 := 5392;
  Temp20.v := StarArea6Value;
  Intr(47, Registers(Dispatch11));
  DosUArea2 := Temp21.v;
  DosUti22ClearDosUti222 := Value8;
end;

{$F+}
function DosUti22ClearDosUti223: Longint;
var
  Dispatch5: TByteArray20;
  Value8: TByteArray26;
  Dispatch13: TByteArray6;
  Value9: Byte absolute Dispatch13;
  Value10: Byte absolute Value8;
  Temp15: TFields5 absolute Dispatch5;
  Temp16: TFields3 absolute Dispatch5;
  Num4: Word absolute Dispatch5;
  Temp17: TFields4 absolute Dispatch5;
  Temp18: TFields7 absolute Value8;
  Temp19: TFields8 absolute Dispatch13;
begin
  FillChar(Value9, 5, 0);                                             { Initialise the work area. }
  ClearDosUti22(Value10, @Value9);
  Value9 := 8;
  Temp15.v := SSeg;
  Temp16.v := Ofs(Value10);
  Num4 := 5392;
  Temp17.v := StarArea6Value;
  Intr(47, Registers(Dispatch5));
  DosUArea2 := Temp18.v;
  DosUti22ClearDosUti223 := Temp19.v;
end;

{$F+}
function DosUti22ClearDosUti224: Byte;
var
  Temp9: TByteArray21;
  Dispatch11: TByteArray26;
  Value12: Byte;
  Value8: Byte;
  Value13: Byte absolute Dispatch11;
  Temp22: TFields5 absolute Temp9;
  Temp12: TFields3 absolute Temp9;
  Num2: Word absolute Temp9;
  Temp10: TFields4 absolute Temp9;
  Temp11: TByteArray20 absolute Temp9;
  Temp23: TFields7 absolute Dispatch11;
begin
  FillChar(Value8, 2, 0);                                             { Initialise the work area. }
  ClearDosUti22(Value13, @Value8);
  Value8 := 9;
  Temp22.v := SSeg;
  Temp12.v := Ofs(Value13);
  Num2 := 5392;
  Temp10.v := StarArea6Value;
  Intr(47, Registers(Temp11));
  DosUArea2 := Temp23.v;
  DosUti22ClearDosUti224 := Value12;
end;

{$F+}
procedure DosUti22ClearDosUti225(var Arg; var Arg2);
var
  Dispatch4: TByteArray20;
  Temp24: TByteArray26;
  Dispatch12: TByteArray6;
  Value14: Byte;
  Value15: Byte;
  Value16: Byte absolute Temp24;
  Temp25: TFields5 absolute Dispatch4;
  Temp8: TFields3 absolute Dispatch4;
  Num: Word absolute Dispatch4;
  Temp26: TFields4 absolute Dispatch4;
  Temp27: TFields7 absolute Temp24;
  Value17: Byte absolute Dispatch12;
begin
  FillChar(Value15, 7, 0);                                            { Initialise the work area. }
  ClearDosUti22(Value16, @Value15);
  Value15 := 10;
  Temp25.v := SSeg;
  Temp8.v := Ofs(Value16);
  Num := 5392;
  Temp26.v := StarArea6Value;
  Intr(47, Registers(Dispatch4));
  DosUArea2 := Temp27.v;
  Byte(Arg) := Value14;
  Byte(Arg2) := Value17;
end;

{$F+}
function DosUti22GetDosUti2212: Byte;
var
  Value4: Byte;
  Value5: Byte;
  Temp7: TByteArray1;
begin
  DosUti22ClearDosUti225(Value4, Value5);
  DosUti22GetDosUti2212 := Value4;
end;

{$F+}
function DosUti22GetDosUti2213: Byte;
var
  Value4: Byte;
  Value5: Byte;
  Temp7: TByteArray1;
begin
  DosUti22ClearDosUti225(Value4, Value5);
  DosUti22GetDosUti2213 := Value5;
end;

{$F+}
procedure DosUti22ClearDosUti226(Arg3: Byte; var Arg; var Arg2);
var
  Dispatch4: TByteArray20;
  Temp24: TByteArray26;
  Dispatch11: TByteArray2;
  Dispatch12: Longint;
  Value14: Byte;
  Value15: Byte;
  Value16: Byte absolute Temp24;
  Temp25: TFields5 absolute Dispatch4;
  Temp8: TFields3 absolute Dispatch4;
  Num: Word absolute Dispatch4;
  Temp26: TFields4 absolute Dispatch4;
  Temp27: TFields7 absolute Temp24;
  Value13: Byte absolute Dispatch11;
begin
  FillChar(Value15, 7, 0);                                            { Initialise the work area. }
  ClearDosUti22(Value16, @Value15);
  Value15 := 11;
  Value14 := Arg3;
  Temp25.v := SSeg;
  Temp8.v := Ofs(Value16);
  Num := 5392;
  Temp26.v := StarArea6Value;
  Intr(47, Registers(Dispatch4));
  DosUArea2 := Temp27.v;
  Longint(Arg) := Dispatch12;
  Byte(Arg2) := Value13;
end;

{$F+}
function DosUti22GetDosUti2214(Arg2: Byte): Longint;
var
  Temp5: Longint;
  Value18: Byte;
  Value19: TByteArray1;
  Value3: Byte absolute Temp5;
begin
  DosUti22ClearDosUti226(Arg2, Value3, Value18);
  DosUti22GetDosUti2214 := Temp5;
end;

{$F+}
function DosUti22GetDosUti2215(Arg2: Byte): Byte;
var
  Temp28: TByteArray5;
  Value20: Byte;
  Temp5: TByteArray1;
  Value21: Byte absolute Temp28;
begin
  DosUti22ClearDosUti226(Arg2, Value21, Value20);
  DosUti22GetDosUti2215 := Ord(Value20 and 32 = 0);
end;

{$F+}
function DosUti22GetDosUti2216(Arg2: Byte): Byte;
var
  Temp28: TByteArray5;
  Value20: Byte;
  Temp5: TByteArray1;
  Value21: Byte absolute Temp28;
begin
  DosUti22ClearDosUti226(Arg2, Value21, Value20);
  DosUti22GetDosUti2216 := Ord(Value20 and 64 = 0);
end;

{$F+}
procedure DosUti22ClearDosUti227(var Arg2);
var
  Dispatch4: TByteArray20;
  Temp24: TByteArray26;
  Temp29: TByteArray12;
  Value22: Byte absolute Temp29;
  Value16: Byte absolute Temp24;
  Temp25: TFields5 absolute Dispatch4;
  Temp8: TFields3 absolute Dispatch4;
  Num: Word absolute Dispatch4;
  Temp26: TFields4 absolute Dispatch4;
  Temp27: TFields7 absolute Temp24;
  Temp30: TFields9 absolute Temp29;
begin
  FillChar(Value22, 11, 0);                                           { Initialise the work area. }
  ClearDosUti22(Value16, @Value22);
  Value22 := 12;
  Temp25.v := SSeg;
  Temp8.v := Ofs(Value16);
  Num := 5392;
  Temp26.v := StarArea6Value;
  Intr(47, Registers(Dispatch4));
  DosUArea2 := Temp27.v;
  TByteArray10(Arg2) := Temp30.v;
end;

{$F+}
function DosUti22GetDosUti2217: Byte;
var
  Value19: TByteArray9;
  Value23: Byte;
  Value24: Byte;
begin
  DosUti22ClearDosUti227(Value24);
  if Value24 <> 1 then
  begin
    DosUti22GetDosUti2217 := 255;
  end
  else
  begin
    DosUti22GetDosUti2217 := StriMessGetStriMess44(Value23);
  end;
end;

{$F+}
function DosUti22GetDosUti2218: Longint;
var
  Temp5: TByteArray4;
  Value18: Byte;
  Value19: Byte;
  Value23: Byte;
  Temp31: TByteArray3;
  vEb: Byte absolute Temp31;
begin
  DosUti22ClearDosUti227(vEb);
  DosUti22GetDosUti2218 := Value18 + (Value19 * 75 + Longint(Value23) * 60 * 75);
end;

{$F+}
function DosUti22GetDosUti2219(Arg2: Byte): Longint;
begin
  if DosUti22GetDosUti2213 <> Arg2 then
  begin
    DosUti22GetDosUti2219 := DosUti22GetDosUti22(DosUti22GetDosUti2214(Arg2 + 1)) - DosUti22GetDosUti22(
  DosUti22GetDosUti2214(Arg2));
  end
  else
  begin
    DosUti22GetDosUti2219 := DosUti22ClearDosUti223 - DosUti22GetDosUti22(DosUti22GetDosUti2214(Arg2));
  end;
end;

{$F+}
procedure DosUti22ClearDosUti228(var Arg; Arg2: Pointer);
begin
  FillChar(Byte(Arg), 26, 0);                                         { Initialise the work area. }
  TFields(Arg).v := 12;
  TFields2(Arg).v := StarArea6Value;
  Byte(Arg) := 26;
  TFields6(Arg).v := Longint(Arg2);
end;

{$F+}
procedure DosUti22UpdateDosUti223;
var
  Dispatch4: TByteArray20;
  Temp24: TByteArray26;
  Value25: Byte;
  Dispatch11: TByteArray1;
  Value16: Byte absolute Temp24;
  Temp25: TFields5 absolute Dispatch4;
  Temp8: TFields3 absolute Dispatch4;
  Num: Word absolute Dispatch4;
  Temp26: TFields4 absolute Dispatch4;
  Temp27: TFields7 absolute Temp24;
begin
  DosUti22ClearDosUti228(Value16, @Value25);
  Value25 := 0;
  Temp25.v := SSeg;
  Temp8.v := Ofs(Value16);
  Num := 5392;
  Temp26.v := StarArea6Value;
  Intr(47, Registers(Dispatch4));                                     { Call the Multiplex interrupt. }
  DosUArea2 := Temp27.v;
end;

{$F+}
procedure DosUti22UpdateDosUti224(Arg2: Byte);
var
  Dispatch4: TByteArray20;
  Temp24: TByteArray26;
  Value25: Byte;
  Dispatch11: Byte;
  Value16: Byte absolute Temp24;
  Temp25: TFields5 absolute Dispatch4;
  Temp8: TFields3 absolute Dispatch4;
  Num: Word absolute Dispatch4;
  Temp26: TFields4 absolute Dispatch4;
  Temp27: TFields7 absolute Temp24;
begin
  DosUti22ClearDosUti228(Value16, @Dispatch11);
  Dispatch11 := 1;
  Value25 := Arg2;
  Temp25.v := SSeg;
  Temp8.v := Ofs(Value16);
  Num := 5392;
  Temp26.v := StarArea6Value;
  Intr(47, Registers(Dispatch4));                                     { Call the Multiplex interrupt. }
  DosUArea2 := Temp27.v;
end;

{$F+}
procedure DosUti22UpdateDosUti225;
var
  Dispatch4: TByteArray20;
  Temp24: TByteArray26;
  Value25: Byte;
  Dispatch11: TByteArray1;
  Value16: Byte absolute Temp24;
  Temp25: TFields5 absolute Dispatch4;
  Temp8: TFields3 absolute Dispatch4;
  Num: Word absolute Dispatch4;
  Temp26: TFields4 absolute Dispatch4;
  Temp27: TFields7 absolute Temp24;
begin
  DosUti22ClearDosUti228(Value16, @Value25);
  Value25 := 2;
  Temp25.v := SSeg;
  Temp8.v := Ofs(Value16);
  Num := 5392;
  Temp26.v := StarArea6Value;
  Intr(47, Registers(Dispatch4));                                     { Call the Multiplex interrupt. }
  DosUArea2 := Temp27.v;
end;

{$F+}
procedure DosUti22UpdateDosUti226;
var
  Dispatch4: TByteArray20;
  Temp24: TByteArray26;
  Value25: Byte;
  Dispatch11: TByteArray1;
  Value16: Byte absolute Temp24;
  Temp25: TFields5 absolute Dispatch4;
  Temp8: TFields3 absolute Dispatch4;
  Num: Word absolute Dispatch4;
  Temp26: TFields4 absolute Dispatch4;
  Temp27: TFields7 absolute Temp24;
begin
  DosUti22ClearDosUti228(Value16, @Value25);
  Value25 := 5;
  Temp25.v := SSeg;
  Temp8.v := Ofs(Value16);
  Num := 5392;
  Temp26.v := StarArea6Value;
  Intr(47, Registers(Dispatch4));                                     { Call the Multiplex interrupt. }
  DosUArea2 := Temp27.v;
end;

{$F+}
procedure DosUti22ClearDosUti229(Arg: Longint; Arg2: Longint);
var
  Dispatch4: TByteArray20;
  Dispatch5: Longint;
  Dispatch6: Longint;
  Value26: Byte;
  Dispatch9: TByteArray11;
  Temp32: TByteArray2;
  Value27: Byte absolute Temp32;
  Value28: Byte absolute Dispatch9;
  Temp25: TFields5 absolute Dispatch4;
  Temp8: TFields3 absolute Dispatch4;
  Num: Word absolute Dispatch4;
  Temp26: TFields4 absolute Dispatch4;
  Temp33: TFields10 absolute Dispatch9;
begin
  FillChar(Value27, 22, 0);                                           { Initialise the work area. }
  Value27 := 22;
  Value28 := 132;
  Value26 := 1;
  Dispatch6 := Arg;
  Dispatch5 := Arg2;
  Temp25.v := SSeg;
  Temp8.v := Ofs(Value27);
  Num := 5392;
  Temp26.v := StarArea6Value;
  Intr(47, Registers(Dispatch4));                                     { Call the Multiplex interrupt. }
  DosUArea2 := Temp33.v;
end;

{$F+}
procedure DosUti22ClearDosUti2210;
var
  Dispatch4: TByteArray20;
  Dispatch7: TByteArray12;
  Temp34: TByteArray2;
  Value29: Byte absolute Temp34;
  Value30: Byte absolute Dispatch7;
  Temp25: TFields5 absolute Dispatch4;
  Temp8: TFields3 absolute Dispatch4;
  Num: Word absolute Dispatch4;
  Temp26: TFields4 absolute Dispatch4;
  Temp35: TFields10 absolute Dispatch7;
begin
  FillChar(Value29, 13, 0);                                           { Initialise the work area. }
  Value29 := 13;
  Value30 := 133;
  Temp25.v := SSeg;
  Temp8.v := Ofs(Value29);
  Num := 5392;
  Temp26.v := StarArea6Value;
  Intr(47, Registers(Dispatch4));
  DosUArea2 := Temp35.v;
end;

{$F+}
procedure DosUti22ClearDosUti2211;
var
  Dispatch4: TByteArray20;
  Dispatch7: TByteArray12;
  Temp34: TByteArray2;
  Value29: Byte absolute Temp34;
  Value30: Byte absolute Dispatch7;
  Temp25: TFields5 absolute Dispatch4;
  Temp8: TFields3 absolute Dispatch4;
  Num: Word absolute Dispatch4;
  Temp26: TFields4 absolute Dispatch4;
  Temp35: TFields10 absolute Dispatch7;
begin
  FillChar(Value29, 13, 0);                                           { Initialise the work area. }
  Value29 := 13;
  Value30 := 136;
  Temp25.v := SSeg;
  Temp8.v := Ofs(Value29);
  Num := 5392;
  Temp26.v := StarArea6Value;
  Intr(47, Registers(Dispatch4));
  DosUArea2 := Temp35.v;
end;

{$F+}
procedure DosUti22UpdateDosUti227;
begin
  DosUti22UpdateDosUti222;
  if ScrArea16Word <> 65535 then
  begin
    StarArea6Value := DosUti22GetDosUti225;
  end;
end;

end.
