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

procedure SetNumFmt(Arg3: longint; var Arg2);

begin
  TFields(Arg2).f := Arg3 mod 75;
  TFields2(Arg2).f := Arg3 div 75 mod 60;
  byte(Arg2) := Arg3 div 4500;
end;


function GetNumFmt(Arg2: TByteArray3): longint;
var
  ArgView: TFields absolute Arg2;
  ArgView2: TFields2 absolute Arg2;
  ArgView3: byte absolute Arg2;

begin
  GetNumFmt := word(ArgView.f)+(ArgView2.f*75+longint(word(ArgView3))*60*75);
end;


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


function GetNumFmt2(Arg2: longint): longint;
var
  Temp: TByteArray4;
  Temp2: TByteArray3 absolute Temp;

begin
  SetNumFmt2(Arg2, Temp);
  GetNumFmt2 := GetNumFmt(Temp2);
end;


function GetNumFmt3(Arg2: longint): string;
var
  Temp3: TByteArray1;
  Temp4: byte;
  Value: byte;
  Num: byte;

begin
  SetNumFmt2(Arg2, Num);
  GetNumFmt3 := ZeroPad(word(Num), 2)+':'+ZeroPad(word(Value), 2)+'.'+ZeroPad(Temp4*100 div 75, 2);
end;


function GetNumFmt4(Arg2: longint): string;
var
  Temp3: TByteArray1;
  Temp4: byte;
  Value: byte;
  Num: byte;

begin
  SetNumFmt(Arg2, Num);
  GetNumFmt4 := ZeroPad(word(Num), 2)+':'+ZeroPad(word(Value), 2)+'.'+ZeroPad(Temp4*100 div 75, 2);
end;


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


function NumFmtGetNumFmt21: byte;
var
  Temp5: TStr26;
  Temp6: TByteArray2;
  Temp7: word;
  Temp8: TByteArray12;
  Temp9: word;
  Temp10: word;
  Temp11: byte absolute Temp5;

begin
  Temp10 := 5389;
  Temp7 := sseg;
  Temp9 := ofs(Temp11);
  Intr(47, Temp10);                                                   { Call the Multiplex interrupt. }
  NumFmtGetNumFmt21 := Temp11;
end;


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


function NumFmtCallDos4: longint;
var
  Num6: TByteArray2;
  Temp: word;
  Num3: TByteArray10;
  Num4: word;
  Num5: word;
  Total: word;
  Temp8: TByteArray20;
  Value3: byte;
  Temp12: TByteArray5;
  Value4: TByteArray1;
  Temp13: TByteArray5;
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


function GetNumFmt5: boolean;

begin
  GetNumFmt5 := NumFmtCallDos4 and 1=1;
end;


function GetNumFmt6: boolean;

begin
  GetNumFmt6 := NumFmtCallDos4 and 2=0;
end;


function GetNumFmt7: boolean;

begin
  GetNumFmt7 := NumFmtCallDos4 and 4=4;
end;


function GetNumFmt8: boolean;

begin
  GetNumFmt8 := NumFmtCallDos4 and 16=16;
end;


function GetNumFmt9: boolean;

begin
  GetNumFmt9 := NumFmtCallDos4 and 256=256;
end;


function GetNumFmt10: boolean;

begin
  GetNumFmt10 := NumFmtCallDos4 and 512=512;
end;


function NumFmtCallDos5(Arg2: byte): word;
var
  Num5: TByteArray20;
  Value6: byte;
  Temp5: TByteArray5;
  Temp6: TByteArray2;
  Temp7: word;
  Value7: TByteArray10;
  Temp8: word;
  Temp9: word;
  Temp10: word;
  Temp12: word;
  Value4: byte;
  Total2: byte;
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


function NumFmtCallDos6: longint;
var
  Num6: TByteArray2;
  Temp: word;
  Num3: TByteArray10;
  Num4: word;
  Num5: word;
  Total: word;
  Temp8: TByteArray20;
  Value3: byte;
  Temp12: TByteArray5;
  Value4: TByteArray1;
  Temp13: TByteArray5;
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
  Temp10: TByteArray5;
  Value9: byte;
  Temp12: byte;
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


procedure NumFmtCallDos8(var Arg3; var Arg2);
var
  Temp4: TByteArray2;
  Num: word;
  Temp17: TByteArray10;
  Num2: word;
  Num3: word;
  Num4: word;
  Temp18: TByteArray20;
  Temp19: byte;
  Temp9: TByteArray5;
  Temp12: TByteArray4;
  Value4: byte;
  Total2: byte;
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


function GetNumFmt11: byte;
var
  Temp4: byte;
  Value: TByteArray1;

begin
  NumFmtCallDos8(Temp4, Value);
  GetNumFmt11 := Temp4;
end;


function GetNumFmt12: byte;
var
  Temp4: TByteArray1;
  Value: byte;

begin
  NumFmtCallDos8(Temp4, Value);
  GetNumFmt12 := Value;
end;


procedure NumFmtCallDos9(Arg4: byte; var Arg3; var Arg2);
var
  Temp4: TByteArray2;
  Num: word;
  Temp17: TByteArray10;
  Num2: word;
  Num3: word;
  Num4: word;
  Temp18: TByteArray20;
  Temp19: byte;
  Temp9: TByteArray5;
  Value12: TByteArray1;
  Temp10: byte;
  Total2: longint;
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


function GetNumFmt13(Arg2: byte): longint;
var
  Temp: longint;
  Value13: TByteArray1;

begin
  NumFmtCallDos9(Arg2, Temp, Value13);
  GetNumFmt13 := Temp;
end;


function GetNumFmt14(Arg2: byte): boolean;
var
  Temp: TByteArray7;
  Temp2: TFields absolute Temp;
  Temp21: TFields2 absolute Temp;

begin
  NumFmtCallDos9(Arg2, Temp2.f, Temp21.f);
  GetNumFmt14 := Temp21.f and 32=0;
end;


function GetNumFmt15(Arg2: byte): boolean;
var
  Temp: TByteArray7;
  Temp2: TFields absolute Temp;
  Temp21: TFields2 absolute Temp;

begin
  NumFmtCallDos9(Arg2, Temp2.f, Temp21.f);
  GetNumFmt15 := Temp21.f and 64=0;
end;


procedure NumFmtCallDos10(var Arg2);
var
  Temp4: TByteArray2;
  Num: word;
  Temp17: TByteArray10;
  Num2: word;
  Num3: word;
  Num4: word;
  Temp18: TByteArray20;
  Temp19: byte;
  Temp9: TByteArray5;
  Temp22: TStr11;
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


function GetNumFmt16: shortint;
var
  Temp25: TStr10;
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


function GetNumFmt17: longint;
var
  Temp: TByteArray4;
  Value13: byte;
  Value16: byte;
  Value17: byte;
  Temp17: TByteArray3;

begin
  NumFmtCallDos10(Temp17);
  GetNumFmt17 := word(Value13)+(Value16*75+longint(word(Value17))*60*75);
end;


function GetNumFmt18(Arg2: byte): longint;

begin
  if GetNumFmt12<>Arg2 then begin
    GetNumFmt18 := GetNumFmt2(GetNumFmt13(Arg2+1))-GetNumFmt2(GetNumFmt13(Arg2));
  end else begin
    GetNumFmt18 := NumFmtCallDos6-GetNumFmt2(GetNumFmt13(Arg2));
  end;
end;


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


procedure NumFmtCallDos11;
var
  Temp4: TByteArray2;
  Num: word;
  Temp17: TByteArray10;
  Num2: word;
  Num3: word;
  Num4: word;
  Temp18: TByteArray20;
  Temp19: byte;
  Temp10: TByteArray7;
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


procedure NumFmtCallDos12(Arg2: boolean);
var
  Temp4: TByteArray2;
  Num: word;
  Temp17: TByteArray10;
  Num2: word;
  Num3: word;
  Num4: word;
  Temp18: TByteArray20;
  Temp19: byte;
  Temp9: TByteArray5;
  Value12: byte;
  Temp10: byte;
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


procedure NumFmtCallDos13;
var
  Temp4: TByteArray2;
  Num: word;
  Temp17: TByteArray10;
  Num2: word;
  Num3: word;
  Num4: word;
  Temp18: TByteArray20;
  Temp19: byte;
  Temp10: TByteArray7;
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


procedure NumFmtCallDos17;
var
  Temp4: TByteArray2;
  Num: word;
  Temp17: TByteArray10;
  Num2: word;
  Num3: word;
  Num4: word;
  Temp18: TByteArray20;
  Temp19: byte;
  Temp10: TByteArray7;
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


procedure NumFmtCallDos14(Arg3: longint; Arg2: longint);
var
  Temp4: TByteArray2;
  Num: word;
  Temp17: TByteArray10;
  Num2: word;
  Num3: word;
  Num4: word;
  Total: longint;
  Temp5: longint;
  Value18: byte;
  Temp29: TByteArray7;
  Value19: byte;
  Temp18: TByteArray3;
  Temp19: TByteArray1;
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


procedure NumFmtCallDos15;
var
  Temp4: TByteArray2;
  Num: word;
  Temp17: TByteArray10;
  Num2: word;
  Num3: word;
  Num4: word;
  Temp5: TByteArray8;
  Value18: byte;
  Temp7: TByteArray3;
  Temp31: TByteArray1;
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


procedure NumFmtClearNumFmt12;
var
  Temp4: TByteArray2;
  Num: word;
  Temp17: TByteArray10;
  Num2: word;
  Num3: word;
  Num4: word;
  Temp5: TByteArray8;
  Value18: byte;
  Temp7: TByteArray3;
  Temp31: TByteArray1;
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


procedure NumFmtUpdateNumFmt8;

begin
  NumFmtUpdateNumFmt7;
  if CdPlArea2<>65535 then begin
    NumFArea := NumFmtGetNumFmt21;
  end;
end;

end.
