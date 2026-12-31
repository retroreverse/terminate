{ Number formatting. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit NumFmt;
interface
uses Imports;
procedure SetNumFmt(Arg3: longint; var Arg2);
function GetNumFmt(Arg2: TByteArray3): longint;
procedure SetNumFmt2(Arg3: longint; var Arg2);
function GetNumFmt2(Arg2: longint): longint;
function GetNumFmt3(Arg2: longint): string;
function GetNumFmt4(Arg2: longint): string;
procedure NumFmtUpdateNumFmt7;
function NumFmtGetNumFmt20(Arg2: byte): boolean;
function NumFmtGetNumFmt21: byte;
procedure NumFmtClearBuffer(var Arg3; Arg2: pointer);
function NumFmtCallDos4: longint;
function GetNumFmt5: boolean;
function GetNumFmt6: boolean;
function GetNumFmt7: boolean;
function GetNumFmt8: boolean;
function GetNumFmt9: boolean;
function GetNumFmt10: boolean;
function NumFmtCallDos5(Arg2: byte): word;
function NumFmtCallDos6: longint;
function NumFmtCallDos7: byte;
procedure NumFmtCallDos8(var Arg3; var Arg2);
function GetNumFmt11: byte;
function GetNumFmt12: byte;
procedure NumFmtCallDos9(Arg4: byte; var Arg3; var Arg2);
function GetNumFmt13(Arg2: byte): longint;
function GetNumFmt14(Arg2: byte): boolean;
function GetNumFmt15(Arg2: byte): boolean;
procedure NumFmtCallDos10(var Arg2);
function GetNumFmt16: shortint;
function GetNumFmt17: longint;
function GetNumFmt18(Arg2: byte): longint;
procedure NumFmtClearBuffer2(var Arg3; Arg2: pointer);
procedure NumFmtCallDos11;
procedure NumFmtCallDos12(Arg2: boolean);
procedure NumFmtCallDos13;
procedure NumFmtCallDos17;
procedure NumFmtCallDos14(Arg3: longint; Arg2: longint);
procedure NumFmtCallDos15;
procedure NumFmtClearNumFmt12;
procedure NumFmtUpdateNumFmt8;
implementation

{ Call TFields and TFields2. }
procedure SetNumFmt(Arg3: longint; var Arg2);

begin
  TFields(Arg2).f := Arg3 mod 75;
  TFields2(Arg2).f := Arg3 div 75 mod 60;
  byte(Arg2) := Arg3 div 4500;
end;


{ Return word(ArgView.f)+(ArgView2.f*75+longint(word(ArgView3))*60*75). }
function GetNumFmt(Arg2: TByteArray3): longint;
var
  ArgView: TFields absolute Arg2;
  ArgView2: TFields2 absolute Arg2;
  ArgView3: byte absolute Arg2;

begin
  GetNumFmt := word(ArgView.f)+(ArgView2.f*75+longint(word(ArgView3))*60*75);
end;


{ Call TFields and TFields2. }
procedure SetNumFmt2(Arg3: longint; var Arg2);
var
  ArgView4: byte absolute Arg3;
  ArgView5: TFields2 absolute Arg3;
  ArgView6: TFields absolute Arg3;

begin
  TFields(Arg2).f := ArgView4;
  TFields2(Arg2).f := ArgView5.f;
  byte(Arg2) := ArgView6.f;
end;


{ Return GetNumFmt(Temp2). }
function GetNumFmt2(Arg2: longint): longint;
var
  Temp: TByteArray4;  { argument to SetNumFmt2 }
  Temp2: TByteArray3 absolute Temp;

begin
  SetNumFmt2(Arg2, Temp);
  GetNumFmt2 := GetNumFmt(Temp2);
end;


{ Call SetNumFmt2 and compute the return value. }
function GetNumFmt3(Arg2: longint): string;
var
  Temp3: TByteArray1;  { temp3 }
  Temp4: byte;  { argument to ZeroPad }
  Value: byte;
  Num: byte;

begin
  SetNumFmt2(Arg2, Num);
  GetNumFmt3 := ZeroPad(word(Num), 2)+':'+ZeroPad(word(Value), 2)+'.'+ZeroPad(Temp4*100 div 75, 2);
end;


{ Call SetNumFmt and compute the return value. }
function GetNumFmt4(Arg2: longint): string;
var
  Temp3: TByteArray1;  { temp3 }
  Temp4: byte;  { argument to ZeroPad }
  Value: byte;
  Num: byte;

begin
  SetNumFmt(Arg2, Num);
  GetNumFmt4 := ZeroPad(word(Num), 2)+':'+ZeroPad(word(Value), 2)+'.'+ZeroPad(Temp4*100 div 75, 2);
end;


{ Update CdPlArea2, CdPlArea and call Intr. }
procedure NumFmtUpdateNumFmt7;
var
  Num2: TByteArray16;
  Num3: word;
  Num4: word;
  Value2: byte absolute Num4;

begin
  Num4 := 4352;
  Intr(47, Num4);                                                     { Call the Multiplex interrupt. }
  if Value2=255 then begin
    Num4 := 5388;
    Intr(47, Num4);
    CdPlArea2 := Num3;
    CdPlArea := 1;
  end;
end;


{ Call Intr and compute the return value. }
function NumFmtGetNumFmt20(Arg2: byte): boolean;
var
  Num2: TByteArray15;
  Num3: word;
  Num4: word;
  Num5: word;

begin
  NumFmtGetNumFmt20 := false;
  if CdPlArea<>0 then begin
    Num5 := 5387;
    Num3 := Arg2-1;
    Intr(47, Num5);                                                   { Call the Multiplex interrupt. }
    if (Num4=44461) and (Num5<>0) then begin
      NumFmtGetNumFmt20 := true;
    end;
  end;
end;


{ Update Temp10, Temp7, Temp9 and call Intr. }
function NumFmtGetNumFmt21: byte;
var
  Temp5: TStr26;  { temp5 }
  Temp6: TByteArray2;  { temp6 }
  Temp7: word;  { temp7 }
  Temp8: TByteArray12;  { temp8 }
  Temp9: word;  { ofs result }
  Temp10: word;  { argument to Intr }
  Temp11: byte absolute Temp5;

begin
  Temp10 := 5389;
  Temp7 := sseg;
  Temp9 := ofs(Temp11);
  Intr(47, Temp10);                                                   { Call the Multiplex interrupt. }
  NumFmtGetNumFmt21 := Temp11;
end;


{ Call fillchar and TFields. }
procedure NumFmtClearBuffer(var Arg3; Arg2: pointer);
var
  ArgView: longint absolute Arg2;

begin
  fillchar(byte(Arg3), 26, 0);                                        { Initialise the work area. }
  TFields(Arg3).f := 3;
  TFields2(Arg3).f := NumFArea;
  byte(Arg3) := 26;
  TFields3(Arg3).f := ArgView;
end;


{ Return Temp15.f. }
function NumFmtCallDos4: longint;
var
  Num6: TByteArray2;
  Temp: word;  { temp }
  Num3: TByteArray10;
  Num4: word;
  Num5: word;
  Total: word;  { argument to Intr }
  Temp8: TByteArray20;  { temp8 }
  Value3: byte;
  Temp12: TByteArray5;  { argument to NumFmtClearBuffer }
  Value4: TByteArray1;
  Temp13: TByteArray5;  { temp13 }
  Value5: byte absolute Temp13;
  Temp14: TFields4 absolute Temp12;
  Temp15: TFields5 absolute Temp13;

begin
  fillchar(Value5, 5, 0);                                             { Initialise the work area. }
  NumFmtClearBuffer(Temp12, @Value5);
  Value5 := 6;
  Temp := sseg;
  Num5 := ofs(Temp12);
  Total := 5392;
  Num4 := NumFArea;
  Intr(47, Total);
  NumFArea2 := Temp14.f;
  NumFmtCallDos4 := Temp15.f;
end;


{ Return NumFmtCallDos4 and 1=1. }
function GetNumFmt5: boolean;

begin
  GetNumFmt5 := NumFmtCallDos4 and 1=1;
end;


{ Return NumFmtCallDos4 and 2=0. }
function GetNumFmt6: boolean;

begin
  GetNumFmt6 := NumFmtCallDos4 and 2=0;
end;


{ Return NumFmtCallDos4 and 4=4. }
function GetNumFmt7: boolean;

begin
  GetNumFmt7 := NumFmtCallDos4 and 4=4;
end;


{ Return NumFmtCallDos4 and 16=16. }
function GetNumFmt8: boolean;

begin
  GetNumFmt8 := NumFmtCallDos4 and 16=16;
end;


{ Return NumFmtCallDos4 and 256=256. }
function GetNumFmt9: boolean;

begin
  GetNumFmt9 := NumFmtCallDos4 and 256=256;
end;


{ Return NumFmtCallDos4 and 512=512. }
function GetNumFmt10: boolean;

begin
  GetNumFmt10 := NumFmtCallDos4 and 512=512;
end;


{ Fill the buffer at Total2. }
function NumFmtCallDos5(Arg2: byte): word;
var
  Num5: TByteArray20;
  Value6: byte;
  Temp5: TByteArray5;  { argument to NumFmtClearBuffer }
  Temp6: TByteArray2;  { temp6 }
  Temp7: word;  { temp7 }
  Value7: TByteArray10;
  Temp8: word;  { temp8 }
  Temp9: word;  { ofs result }
  Temp10: word;  { argument to Intr }
  Temp12: word;  { temp12 }
  Value4: byte;
  Total2: byte;  { argument to fillchar }
  Temp11: TFields4 absolute Temp5;

begin
  fillchar(Total2, 4, 0);                                             { Initialise the work area. }
  NumFmtClearBuffer(Temp5, @Total2);
  Total2 := 7;
  Value4 := Arg2;
  Temp7 := sseg;
  Temp9 := ofs(Temp5);
  Temp10 := 5392;
  Temp8 := NumFArea;
  Intr(47, Temp10);
  NumFArea2 := Temp11.f;
  NumFmtCallDos5 := Temp12;
end;


{ Return Temp15.f. }
function NumFmtCallDos6: longint;
var
  Num6: TByteArray2;
  Temp: word;  { temp }
  Num3: TByteArray10;
  Num4: word;
  Num5: word;
  Total: word;  { argument to Intr }
  Temp8: TByteArray20;  { temp8 }
  Value3: byte;
  Temp12: TByteArray5;  { argument to NumFmtClearBuffer }
  Value4: TByteArray1;
  Temp13: TByteArray5;  { temp13 }
  Value5: byte absolute Temp13;
  Temp14: TFields4 absolute Temp12;
  Temp15: TFields5 absolute Temp13;

begin
  fillchar(Value5, 5, 0);                                             { Initialise the work area. }
  NumFmtClearBuffer(Temp12, @Value5);
  Value5 := 8;
  Temp := sseg;
  Num5 := ofs(Temp12);
  Total := 5392;
  Num4 := NumFArea;
  Intr(47, Total);
  NumFArea2 := Temp14.f;
  NumFmtCallDos6 := Temp15.f;
end;


{ Fill the buffer at Temp12. }
function NumFmtCallDos7: byte;
var
  Num: TByteArray3;
  Num6: word;
  Num2: TByteArray10;
  Num3: word;
  Num4: word;
  Num5: word;
  Value7: TByteArray20;
  Value8: byte;
  Temp10: TByteArray5;  { argument to NumFmtClearBuffer }
  Value9: byte;
  Temp12: byte;  { argument to fillchar }
  Temp16: TFields4 absolute Temp10;

begin
  fillchar(Temp12, 2, 0);                                             { Initialise the work area. }
  NumFmtClearBuffer(Temp10, @Temp12);
  Temp12 := 9;
  Num6 := sseg;
  Num4 := ofs(Temp10);
  Num5 := 5392;
  Num3 := NumFArea;
  Intr(47, Num5);
  NumFArea2 := Temp16.f;
  NumFmtCallDos7 := Value9;
end;


{ Fill the buffer at Value11. }
procedure NumFmtCallDos8(var Arg3; var Arg2);
var
  Temp4: TByteArray2;  { temp4 }
  Num: word;
  Temp17: TByteArray10;  { temp17 }
  Num2: word;
  Num3: word;
  Num4: word;
  Temp18: TByteArray20;  { temp18 }
  Temp19: byte;  { temp19 }
  Temp9: TByteArray5;  { argument to NumFmtClearBuffer }
  Temp12: TByteArray4;  { temp12 }
  Value4: byte;
  Total2: byte;  { total2 }
  Value10: byte;
  Value11: byte;
  Temp20: TFields4 absolute Temp9;

begin
  fillchar(Value11, 7, 0);                                            { Initialise the work area. }
  NumFmtClearBuffer(Temp9, @Value11);
  Value11 := 10;
  Num := sseg;
  Num3 := ofs(Temp9);
  Num4 := 5392;
  Num2 := NumFArea;
  Intr(47, Num4);
  NumFArea2 := Temp20.f;
  byte(Arg3) := Value10;
  byte(Arg2) := Total2;
end;


{ Return Temp4. }
function GetNumFmt11: byte;
var
  Temp4: byte;  { argument to NumFmtCallDos8 }
  Value: TByteArray1;

begin
  NumFmtCallDos8(Temp4, Value);
  GetNumFmt11 := Temp4;
end;


{ Call NumFmtCallDos8 and compute the return value. }
function GetNumFmt12: byte;
var
  Temp4: TByteArray1;  { argument to NumFmtCallDos8 }
  Value: byte;

begin
  NumFmtCallDos8(Temp4, Value);
  GetNumFmt12 := Value;
end;


{ Fill the buffer at Value11. }
procedure NumFmtCallDos9(Arg4: byte; var Arg3; var Arg2);
var
  Temp4: TByteArray2;  { temp4 }
  Num: word;
  Temp17: TByteArray10;  { temp17 }
  Num2: word;
  Num3: word;
  Num4: word;
  Temp18: TByteArray20;  { temp18 }
  Temp19: byte;  { temp19 }
  Temp9: TByteArray5;  { argument to NumFmtClearBuffer }
  Value12: TByteArray1;
  Temp10: byte;  { temp10 }
  Total2: longint;  { total2 }
  Value10: byte;
  Value11: byte;
  Temp20: TFields4 absolute Temp9;

begin
  fillchar(Value11, 7, 0);                                            { Initialise the work area. }
  NumFmtClearBuffer(Temp9, @Value11);
  Value11 := 11;
  Value10 := Arg4;
  Num := sseg;
  Num3 := ofs(Temp9);
  Num4 := 5392;
  Num2 := NumFArea;
  Intr(47, Num4);
  NumFArea2 := Temp20.f;
  longint(Arg3) := Total2;
  byte(Arg2) := Temp10;
end;


{ Return Temp. }
function GetNumFmt13(Arg2: byte): longint;
var
  Temp: longint;  { argument to NumFmtCallDos9 }
  Value13: TByteArray1;

begin
  NumFmtCallDos9(Arg2, Temp, Value13);
  GetNumFmt13 := Temp;
end;


{ Return Temp21.f and 32=0. }
function GetNumFmt14(Arg2: byte): boolean;
var
  Temp: TByteArray7;  { temp }
  Temp2: TFields absolute Temp;
  Temp21: TFields2 absolute Temp;

begin
  NumFmtCallDos9(Arg2, Temp2.f, Temp21.f);
  GetNumFmt14 := Temp21.f and 32=0;
end;


{ Return Temp21.f and 64=0. }
function GetNumFmt15(Arg2: byte): boolean;
var
  Temp: TByteArray7;  { temp }
  Temp2: TFields absolute Temp;
  Temp21: TFields2 absolute Temp;

begin
  NumFmtCallDos9(Arg2, Temp2.f, Temp21.f);
  GetNumFmt15 := Temp21.f and 64=0;
end;


{ Fill the buffer at Value14. }
procedure NumFmtCallDos10(var Arg2);
var
  Temp4: TByteArray2;  { temp4 }
  Num: word;
  Temp17: TByteArray10;  { temp17 }
  Num2: word;
  Num3: word;
  Num4: word;
  Temp18: TByteArray20;  { temp18 }
  Temp19: byte;  { temp19 }
  Temp9: TByteArray5;  { argument to NumFmtClearBuffer }
  Temp22: TStr11;  { temp22 }
  Value14: byte absolute Temp22;
  Temp23: TFields4 absolute Temp9;
  Temp24: TFields6 absolute Temp22;

begin
  fillchar(Value14, 11, 0);                                           { Initialise the work area. }
  NumFmtClearBuffer(Temp9, @Value14);
  Value14 := 12;
  Num := sseg;
  Num3 := ofs(Temp9);
  Num4 := 5392;
  Num2 := NumFArea;
  Intr(47, Num4);
  NumFArea2 := Temp23.f;
  TByteArray10(Arg2) := Temp24.f;
end;


{ Call NumFmtCallDos10 and compute the return value. }
function GetNumFmt16: shortint;
var
  Temp25: TStr10;  { temp25 }
  Value15: byte absolute Temp25;
  Temp26: TFields2 absolute Temp25;

begin
  NumFmtCallDos10(Value15);
  if Value15<>1 then begin
    GetNumFmt16 := -1;
  end else begin
    GetNumFmt16 := GetStrUtil16(Temp26.f);
  end;
end;


{ Return word(Value13)+(Value16*75+longint(word(Value17))*60*75). }
function GetNumFmt17: longint;
var
  Temp: TByteArray4;  { temp }
  Value13: byte;
  Value16: byte;
  Value17: byte;
  Temp17: TByteArray3;  { argument to NumFmtCallDos10 }

begin
  NumFmtCallDos10(Temp17);
  GetNumFmt17 := word(Value13)+(Value16*75+longint(word(Value17))*60*75);
end;


{ Compute the result using GetNumFmt2. }
function GetNumFmt18(Arg2: byte): longint;

begin
  if GetNumFmt12<>Arg2 then begin
    GetNumFmt18 := GetNumFmt2(GetNumFmt13(Arg2+1))-GetNumFmt2(GetNumFmt13(Arg2));
  end else begin
    GetNumFmt18 := NumFmtCallDos6-GetNumFmt2(GetNumFmt13(Arg2));
  end;
end;


{ Call fillchar and TFields. }
procedure NumFmtClearBuffer2(var Arg3; Arg2: pointer);
var
  ArgView: longint absolute Arg2;

begin
  fillchar(byte(Arg3), 26, 0);                                        { Initialise the work area. }
  TFields(Arg3).f := 12;
  TFields2(Arg3).f := NumFArea;
  byte(Arg3) := 26;
  TFields3(Arg3).f := ArgView;
end;


{ Update Temp27.f, NumFArea2 and call NumFmtClearBuffer2. }
procedure NumFmtCallDos11;
var
  Temp4: TByteArray2;  { temp4 }
  Num: word;
  Temp17: TByteArray10;  { temp17 }
  Num2: word;
  Num3: word;
  Num4: word;
  Temp18: TByteArray20;  { temp18 }
  Temp19: byte;  { temp19 }
  Temp10: TByteArray7;  { temp10 }
  Temp16: TFields absolute Temp10;
  Temp27: TFields2 absolute Temp10;
  Temp28: TFields7 absolute Temp10;

begin
  NumFmtClearBuffer2(Temp16.f, @Temp27.f);
  Temp27.f := 0;
  Num := sseg;
  Num3 := ofs(Temp16.f);
  Num4 := 5392;
  Num2 := NumFArea;
  Intr(47, Num4);                                                     { Call the Multiplex interrupt. }
  NumFArea2 := Temp28.f;
end;


{ Update Temp10, NumFArea2 and call NumFmtClearBuffer2. }
procedure NumFmtCallDos12(Arg2: boolean);
var
  Temp4: TByteArray2;  { temp4 }
  Num: word;
  Temp17: TByteArray10;  { temp17 }
  Num2: word;
  Num3: word;
  Num4: word;
  Temp18: TByteArray20;  { temp18 }
  Temp19: byte;  { temp19 }
  Temp9: TByteArray5;  { argument to NumFmtClearBuffer2 }
  Value12: byte;
  Temp10: byte;  { argument to NumFmtClearBuffer2 }
  ArgView: byte absolute Arg2;
  Temp23: TFields4 absolute Temp9;

begin
  NumFmtClearBuffer2(Temp9, @Temp10);
  Temp10 := 1;
  Value12 := ArgView;
  Num := sseg;
  Num3 := ofs(Temp9);
  Num4 := 5392;
  Num2 := NumFArea;
  Intr(47, Num4);                                                     { Call the Multiplex interrupt. }
  NumFArea2 := Temp23.f;
end;


{ Update Temp27.f, NumFArea2 and call NumFmtClearBuffer2. }
procedure NumFmtCallDos13;
var
  Temp4: TByteArray2;  { temp4 }
  Num: word;
  Temp17: TByteArray10;  { temp17 }
  Num2: word;
  Num3: word;
  Num4: word;
  Temp18: TByteArray20;  { temp18 }
  Temp19: byte;  { temp19 }
  Temp10: TByteArray7;  { temp10 }
  Temp16: TFields absolute Temp10;
  Temp27: TFields2 absolute Temp10;
  Temp28: TFields7 absolute Temp10;

begin
  NumFmtClearBuffer2(Temp16.f, @Temp27.f);
  Temp27.f := 2;
  Num := sseg;
  Num3 := ofs(Temp16.f);
  Num4 := 5392;
  Num2 := NumFArea;
  Intr(47, Num4);                                                     { Call the Multiplex interrupt. }
  NumFArea2 := Temp28.f;
end;


{ Update Temp27.f, NumFArea2 and call NumFmtClearBuffer2. }
procedure NumFmtCallDos17;
var
  Temp4: TByteArray2;  { temp4 }
  Num: word;
  Temp17: TByteArray10;  { temp17 }
  Num2: word;
  Num3: word;
  Num4: word;
  Temp18: TByteArray20;  { temp18 }
  Temp19: byte;  { temp19 }
  Temp10: TByteArray7;  { temp10 }
  Temp16: TFields absolute Temp10;
  Temp27: TFields2 absolute Temp10;
  Temp28: TFields7 absolute Temp10;

begin
  NumFmtClearBuffer2(Temp16.f, @Temp27.f);
  Temp27.f := 5;
  Num := sseg;
  Num3 := ofs(Temp16.f);
  Num4 := 5392;
  Num2 := NumFArea;
  Intr(47, Num4);                                                     { Call the Multiplex interrupt. }
  NumFArea2 := Temp28.f;
end;


{ Fill the buffer at Value7. }
procedure NumFmtCallDos14(Arg3: longint; Arg2: longint);
var
  Temp4: TByteArray2;  { temp4 }
  Num: word;
  Temp17: TByteArray10;  { temp17 }
  Num2: word;
  Num3: word;
  Num4: word;
  Total: longint;  { total }
  Temp5: longint;  { temp5 }
  Value18: byte;
  Temp29: TByteArray7;  { temp29 }
  Value19: byte;
  Temp18: TByteArray3;  { temp18 }
  Temp19: TByteArray1;  { temp19 }
  Value7: byte;
  Value20: byte absolute Temp18;
  Temp30: TFields8 absolute Temp18;

begin
  fillchar(Value7, 22, 0);                                            { Initialise the work area. }
  Value7 := 22;
  Value20 := 132;
  Value18 := 1;
  Temp5 := Arg3;
  Total := Arg2;
  Num := sseg;
  Num3 := ofs(Value7);
  Num4 := 5392;
  Num2 := NumFArea;
  Intr(47, Num4);                                                     { Call the Multiplex interrupt. }
  NumFArea2 := Temp30.f;
end;


{ Fill the buffer at Value21. }
procedure NumFmtCallDos15;
var
  Temp4: TByteArray2;  { temp4 }
  Num: word;
  Temp17: TByteArray10;  { temp17 }
  Num2: word;
  Num3: word;
  Num4: word;
  Temp5: TByteArray8;  { temp5 }
  Value18: byte;
  Temp7: TByteArray3;  { temp7 }
  Temp31: TByteArray1;  { temp31 }
  Value21: byte;
  Value22: byte absolute Temp7;
  Temp32: TFields8 absolute Temp7;

begin
  fillchar(Value21, 13, 0);                                           { Initialise the work area. }
  Value21 := 13;
  Value22 := 133;
  Num := sseg;
  Num3 := ofs(Value21);
  Num4 := 5392;
  Num2 := NumFArea;
  Intr(47, Num4);
  NumFArea2 := Temp32.f;
end;


{ Fill the buffer at Value21. }
procedure NumFmtClearNumFmt12;
var
  Temp4: TByteArray2;  { temp4 }
  Num: word;
  Temp17: TByteArray10;  { temp17 }
  Num2: word;
  Num3: word;
  Num4: word;
  Temp5: TByteArray8;  { temp5 }
  Value18: byte;
  Temp7: TByteArray3;  { temp7 }
  Temp31: TByteArray1;  { temp31 }
  Value21: byte;
  Value22: byte absolute Temp7;
  Temp32: TFields8 absolute Temp7;

begin
  fillchar(Value21, 13, 0);                                           { Initialise the work area. }
  Value21 := 13;
  Value22 := 136;
  Num := sseg;
  Num3 := ofs(Value21);
  Num4 := 5392;
  Num2 := NumFArea;
  Intr(47, Num4);
  NumFArea2 := Temp32.f;
end;


{ Update NumFArea and call NumFmtUpdateNumFmt7. }
procedure NumFmtUpdateNumFmt8;

begin
  NumFmtUpdateNumFmt7;
  if CdPlArea2<>65535 then begin
    NumFArea := NumFmtGetNumFmt21;
  end;
end;

end.
