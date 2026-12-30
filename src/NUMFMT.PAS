{ Number formatting. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit NumFmt;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure SetNumFmt(Arg: longint; var Arg2);
function GetNumFmt2(Arg2: longint): longint;
function GetNumFmt3(Arg2: longint): string;
function GetNumFmt4(Arg2: longint): string;
function NumFmtCallDos2(Arg2: byte): boolean;
function NumFmtCallDos3: byte;
function GetNumFmt5: boolean;
function GetNumFmt6: boolean;
function GetNumFmt7: boolean;
function GetNumFmt8: boolean;
function GetNumFmt9: boolean;
function GetNumFmt10: boolean;
function NumFmtCallDos5(Arg2: byte): integer;
function NumFmtCallDos6: longint;
function NumFmtCallDos7: byte;
function GetNumFmt11: byte;
function GetNumFmt12: byte;
function GetNumFmt13(Arg2: byte): longint;
function GetNumFmt14(Arg2: byte): boolean;
function GetNumFmt15(Arg2: byte): boolean;
function GetNumFmt16: byte;
function GetNumFmt17: longint;
function GetNumFmt18(Arg2: byte): longint;
procedure NumFmtCallDos11;
procedure NumFmtCallDos12(Arg2: byte);
procedure NumFmtCallDos13;
procedure NumFmtCallDos14(Arg: longint; Arg2: longint);
procedure NumFmtCallDos15;
procedure NumFmtCallDos16;
implementation
uses XferWin, StrUtil;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (Val: byte);
    1: (Filler: array[1..1] of byte; Val2: byte);
    2: (Filler2: array[1..2] of byte; Val3: byte);
    3: (Filler3: array[1..2] of byte; Idx: integer);
    4: (Filler4: array[1..14] of byte; Total: longint) end;
  TVariantFieldRec=record case word of 0: (Val4: byte);
    1: (Buf2: array[1..26] of byte);
    2: (Filler5: array[1..3] of byte; Num7: word) end;
  TVariantFieldRec2=record case word of 0: (Temp: TByteArray7);
    1: (Val5: byte);
    2: (Buf3: array[1..8] of byte);
    3: (Filler6: array[1..1] of byte; Val6: byte);
    4: (Filler7: array[1..2] of byte; Val7: byte) end;
  TVariantFieldRec3=record case word of 0: (Val8: byte);
    1: (Buf4: array[1..26] of byte);
    2: (Filler8: array[1..3] of byte; Num8: word) end;
  TVariantFieldRec4=record case word of 0: (Temp: TByteArray7);
    1: (Val5: byte);
    2: (Buf5: array[1..8] of byte);
    3: (Filler9: array[1..1] of byte; Val6: byte);
    4: (Filler10: array[1..2] of byte; Total2: longint);
    5: (Filler11: array[1..6] of byte; Val9: byte) end;
  TVariantFieldRec5=record case word of 0: (Val8: byte);
    1: (Buf6: array[1..26] of byte);
    2: (Filler12: array[1..3] of byte; Num8: word) end;
  TVariantFieldRec6=record case word of 0: (Temp2: TByteArray11);
    1: (Val10: byte);
    2: (Buf7: array[1..12] of byte);
    3: (Filler13: array[1..1] of byte; Temp3: TByteArray10) end;
  TVariantFieldRec7=record case word of 0: (Val11: byte);
    1: (Buf8: array[1..11] of byte);
    2: (Filler14: array[1..1] of byte; Val12: byte) end;
  TVariantFieldRec8=record case word of 0: (Val13: byte);
    1: (Buf9: array[1..6] of byte);
    2: (Filler15: array[1..1] of byte; Val14: byte) end;
  TVariantFieldRec9=record case word of 0: (Val8: byte);
    1: (Buf10: array[1..26] of byte);
    2: (Filler16: array[1..3] of byte; Num8: word) end;
  TVariantFieldRec10=record case word of 0: (Val8: byte);
    1: (Buf11: array[1..26] of byte);
    2: (Filler17: array[1..3] of byte; Num8: word) end;
  TVariantFieldRec11=record case word of 0: (Val8: byte);
    1: (Buf12: array[1..26] of byte);
    2: (Filler18: array[1..3] of byte; Num8: word) end;
  TVariantFieldRec12=record case word of 0: (Temp4: TByteArray5);
    1: (Val15: byte);
    2: (Buf13: array[1..6] of byte);
    3: (Filler19: array[1..1] of byte; Total3: longint) end;
  TVariantFieldRec13=record case word of 0: (Temp5: TByteArray22);
    1: (Val16: byte);
    2: (Buf14: array[1..22] of byte);
    3: (Filler20: array[1..2] of byte; Val17: byte);
    4: (Filler21: array[1..3] of byte; Num9: word);
    5: (Filler22: array[1..13] of byte; Val14: byte);
    6: (Filler23: array[1..14] of byte; Total4: longint);
    7: (Filler24: array[1..18] of byte; Total5: longint) end;
  TVariantFieldRec14=record case word of 0: (Temp6: TByteArray13);
    1: (Val18: byte);
    2: (Buf15: array[1..14] of byte);
    3: (Filler25: array[1..2] of byte; Val11: byte);
    4: (Filler26: array[1..3] of byte; Num10: word) end;
  TVariantFieldRec15=record case word of 0: (Temp6: TByteArray13);
    1: (Val18: byte);
    2: (Buf16: array[1..14] of byte);
    3: (Filler27: array[1..2] of byte; Val11: byte);
    4: (Filler28: array[1..3] of byte; Num10: word) end;
  TVariantFieldRec16=record case word of 0: (Val9: byte);
    1: (Buf17: array[1..26] of byte);
    2: (Filler29: array[1..3] of byte; Num11: word) end;
  TVariantFieldRec17=record case word of 0: (Temp7: TByteArray4);
    1: (Val7: byte);
    2: (Buf18: array[1..4] of byte);
    3: (Filler30: array[1..1] of byte; Val19: byte);
    4: (Filler31: array[1..2] of byte; Idx2: integer) end;
  TVariantFieldRec18=record case word of 0: (Val4: byte);
    1: (Buf19: array[1..26] of byte);
    2: (Filler32: array[1..3] of byte; Num7: word) end;
  TVariantFieldRec19=record case word of 0: (Temp4: TByteArray5);
    1: (Val15: byte);
    2: (Buf20: array[1..6] of byte);
    3: (Filler33: array[1..1] of byte; Total3: longint) end;
  TVariantFieldRec20=record case word of 0: (Val9: byte);
    1: (Buf21: array[1..27] of byte);
    2: (Filler34: array[1..3] of byte; Num11: word) end;
  TVariantFieldRec21=record case word of 0: (Temp8: TByteArray2);
    1: (Val4: byte);
    2: (Buf22: array[1..2] of byte);
    3: (Filler35: array[1..1] of byte; Val20: byte) end;
  TVariantFieldRec22=record case word of 0: (Val8: byte);
    1: (Buf23: array[1..26] of byte);
    2: (Filler36: array[1..3] of byte; Num8: word) end;
  PDataView=^TDataView;
var
  UINumValue: byte absolute UINum;
  HostNumValue: byte absolute HostNum;
  UIFlagIndex: integer absolute UIFlag;
  NumFNumIndex: integer absolute NumFNum;
  NumFNum2Index: integer absolute NumFNum2;
  NumFBufIndex: integer absolute NumFBuf;
  NumFLongCount: longint absolute NumFLong;
  NumFNum2Word: word absolute NumFNum2;
  NumFLong2Word: word absolute NumFLong2;
  NumFNumView: TByteArray20 absolute NumFNum;
{$F+}
function GetNumFmt(Arg2: TByteArray3): longint; forward;
procedure SetNumFmt2(Arg3: integer; Arg: integer; var Arg2); forward;
procedure NumFmtCallDos; forward;
procedure NumFmtClearBuffer(var Arg; Arg2: longint); forward;
function NumFmtCallDos4: longint; forward;
procedure NumFmtCallDos8(var Arg; var Arg2); forward;
procedure NumFmtCallDos9(Arg4: byte; var Arg; var Arg2); forward;
procedure NumFmtCallDos10(var Arg2); forward;
procedure NumFmtClearBuffer2(var Arg; Arg2: longint); forward;
{ Set the numeric value. }
procedure SetNumFmt(Arg: longint; var Arg2);
begin
  TDataView(Arg2).Val3 := (Arg mod 75);
  TDataView(Arg2).Val2 := ((Arg div 75) mod 60);
  byte(Arg2) := (Arg div 4500);
end;
{ Return the numeric value. }
function GetNumFmt(Arg2: TByteArray3): longint;
var Temp9: TDataView absolute Arg2;
begin
  GetNumFmt := (Temp9.Val3 + ((Temp9.Val2 * 75) + ((longint(Temp9.Val) * 60) * 75)));
end;
{ Set the numeric value. }
procedure SetNumFmt2(Arg3: integer; Arg: integer; var Arg2);
var ParamView: byte absolute Arg;
  ParamView2: byte absolute Arg3;
  ParamView3: TDataView absolute Arg;
begin
  TDataView(Arg2).Val3 := ParamView;
  TDataView(Arg2).Val2 := ParamView3.Val2;
  byte(Arg2) := ParamView2;
end;
{ Return the numeric value. }
function GetNumFmt2(Arg2: longint): longint;
var Temp10: TByteArray3;
  Val21: byte absolute Temp10;
  Idx3: integer absolute Arg2;
  Temp9: TDataView absolute Arg2;
begin
  SetNumFmt2(Temp9.Idx, Idx3, Val21);
  GetNumFmt2 := GetNumFmt(Temp10);
end;
{ Return the numeric value. }
function GetNumFmt3(Arg2: longint): string;
var Buf24: array[1..2] of byte;
  Val22: byte absolute Buf24;
  Val23: byte;
  Val24: byte;
  Idx3: integer absolute Arg2;
  Temp9: TDataView absolute Arg2;
begin
  SetNumFmt2(Temp9.Idx, Idx3, Val24);
  GetNumFmt3 := ZeroPad(Val24, 2)+':'+ZeroPad(Val23, 2)+'.'+ZeroPad(((Val22 * 100) div 75), 2);
end;
{ Return the numeric value. }
function GetNumFmt4(Arg2: longint): string;
var Buf24: array[1..2] of byte;
  Val22: byte absolute Buf24;
  Val23: byte;
  Val24: byte;
begin
  SetNumFmt(Arg2, Val24);
  GetNumFmt4 := ZeroPad(Val24, 2)+':'+ZeroPad(Val23, 2)+'.'+ZeroPad(((Val22 * 100) div 75), 2);
end;
{ Call the Multiplex interrupt. }
procedure NumFmtCallDos;
begin
  NumFNumIndex := 4352;
  intr(47, Registers(NumFNumView));
  if (NumFNumIndex=255) then
  begin
    NumFNumIndex := 5388;
    intr(47, Registers(NumFNumView));
    UIFlagIndex := NumFNum2Index;
    UINumValue := 1;
  end;
end;
{ Call the Multiplex interrupt. }
function NumFmtCallDos2(Arg2: byte): boolean;
begin
  NumFmtCallDos2 := false;
  if (UINumValue<>0) then
  begin
    NumFNumIndex := 5387;
    NumFBufIndex := (Arg2 - 1);
    intr(47, Registers(NumFNumView));
    if ((word(NumFNum2Index)=44461) and (NumFNumIndex<>0)) then
      NumFmtCallDos2 := true;
  end;
end;
{ Call the Multiplex interrupt. }
function NumFmtCallDos3: byte;
var Buf25: array[1..27] of byte;
  Val25: byte absolute Buf25;
begin
  NumFNumIndex := 5389;
  NumFLong2Word := sseg;
  NumFNum2Word := ofs(Val25);
  intr(47, Registers(NumFNumView));
  NumFmtCallDos3 := Val25;
end;
{ Initialise the work area. }
procedure NumFmtClearBuffer(var Arg; Arg2: longint);
begin
  fillchar(Arg, 26, 0);
  TDataView(Arg).Val3 := 3;
  TDataView(Arg).Val2 := HostNumValue;
  byte(Arg) := 26;
  TDataView(Arg).Total := Arg2;
end;
{ Initialise the work area. }
function NumFmtCallDos4: longint;
var Temp11: TVariantFieldRec;
  Temp12: TVariantFieldRec12;
begin
  fillchar(Temp12.Temp4, 5, 0);
  NumFmtClearBuffer(Temp11.Val4, longint(@Temp12.Val15));
  Temp12.Val15 := 6;
  NumFLong2Word := sseg;
  NumFNum2Word := ofs(Temp11.Val4);
  NumFNumIndex := 5392;
  NumFBufIndex := HostNumValue;
  intr(47, Registers(NumFNumView));
  NumFLongCount := Temp11.Num7;
  NumFmtCallDos4 := Temp12.Total3;
end;
{ Return the numeric value. }
function GetNumFmt5: boolean;
begin
  GetNumFmt5 := ((NumFmtCallDos4 and 1)=1);
end;
{ Return the numeric value. }
function GetNumFmt6: boolean;
begin
  GetNumFmt6 := ((NumFmtCallDos4 and 2)=0);
end;
{ Return the numeric value. }
function GetNumFmt7: boolean;
begin
  GetNumFmt7 := ((NumFmtCallDos4 and 4)=4);
end;
{ Return the numeric value. }
function GetNumFmt8: boolean;
begin
  GetNumFmt8 := ((NumFmtCallDos4 and 16)=16);
end;
{ Return the numeric value. }
function GetNumFmt9: boolean;
begin
  GetNumFmt9 := ((NumFmtCallDos4 and 256)=256);
end;
{ Return the numeric value. }
function GetNumFmt10: boolean;
begin
  GetNumFmt10 := ((NumFmtCallDos4 and 512)=512);
end;
{ Initialise the work area. }
function NumFmtCallDos5(Arg2: byte): integer;
var Temp13: TVariantFieldRec16;
  Temp14: TVariantFieldRec17;
begin
  fillchar(Temp14.Temp7, 4, 0);
  NumFmtClearBuffer(Temp13.Val9, longint(@Temp14.Val7));
  Temp14.Val7 := 7;
  Temp14.Val19 := Arg2;
  NumFLong2Word := sseg;
  NumFNum2Word := ofs(Temp13.Val9);
  NumFNumIndex := 5392;
  NumFBufIndex := HostNumValue;
  intr(47, Registers(NumFNumView));
  NumFLongCount := Temp13.Num11;
  NumFmtCallDos5 := Temp14.Idx2;
end;
{ Initialise the work area. }
function NumFmtCallDos6: longint;
var Temp11: TVariantFieldRec18;
  Temp12: TVariantFieldRec19;
begin
  fillchar(Temp12.Temp4, 5, 0);
  NumFmtClearBuffer(Temp11.Val4, longint(@Temp12.Val15));
  Temp12.Val15 := 8;
  NumFLong2Word := sseg;
  NumFNum2Word := ofs(Temp11.Val4);
  NumFNumIndex := 5392;
  NumFBufIndex := HostNumValue;
  intr(47, Registers(NumFNumView));
  NumFLongCount := Temp11.Num7;
  NumFmtCallDos6 := Temp12.Total3;
end;
{ Initialise the work area. }
function NumFmtCallDos7: byte;
var Temp13: TVariantFieldRec20;
  Temp11: TVariantFieldRec21;
begin
  fillchar(Temp11.Temp8, 2, 0);
  NumFmtClearBuffer(Temp13.Val9, longint(@Temp11.Val4));
  Temp11.Val4 := 9;
  NumFLong2Word := sseg;
  NumFNum2Word := ofs(Temp13.Val9);
  NumFNumIndex := 5392;
  NumFBufIndex := HostNumValue;
  intr(47, Registers(NumFNumView));
  NumFLongCount := Temp13.Num11;
  NumFmtCallDos7 := Temp11.Val20;
end;
{ Initialise the work area. }
procedure NumFmtCallDos8(var Arg; var Arg2);
var Temp15: TVariantFieldRec22;
  Temp16: TVariantFieldRec2;
begin
  fillchar(Temp16.Temp, 7, 0);
  NumFmtClearBuffer(Temp15.Val8, longint(@Temp16.Val5));
  Temp16.Val5 := 10;
  NumFLong2Word := sseg;
  NumFNum2Word := ofs(Temp15.Val8);
  NumFNumIndex := 5392;
  NumFBufIndex := HostNumValue;
  intr(47, Registers(NumFNumView));
  NumFLongCount := Temp15.Num8;
  byte(Arg) := Temp16.Val6;
  byte(Arg2) := Temp16.Val7;
end;
{ Return the numeric value. }
function GetNumFmt11: byte;
var Val22: byte;
  Val23: byte;
begin
  NumFmtCallDos8(Val22, Val23);
  GetNumFmt11 := Val22;
end;
{ Return the numeric value. }
function GetNumFmt12: byte;
var Val22: byte;
  Val23: byte;
begin
  NumFmtCallDos8(Val22, Val23);
  GetNumFmt12 := Val23;
end;
{ Initialise the work area. }
procedure NumFmtCallDos9(Arg4: byte; var Arg; var Arg2);
var Temp15: TVariantFieldRec3;
  Temp16: TVariantFieldRec4;
begin
  fillchar(Temp16.Temp, 7, 0);
  NumFmtClearBuffer(Temp15.Val8, longint(@Temp16.Val5));
  Temp16.Val5 := 11;
  Temp16.Val6 := Arg4;
  NumFLong2Word := sseg;
  NumFNum2Word := ofs(Temp15.Val8);
  NumFNumIndex := 5392;
  NumFBufIndex := HostNumValue;
  intr(47, Registers(NumFNumView));
  NumFLongCount := Temp15.Num8;
  longint(Arg) := Temp16.Total2;
  byte(Arg2) := Temp16.Val9;
end;
{ Return the numeric value. }
function GetNumFmt13(Arg2: byte): longint;
var Total6: longint;
  Val21: byte absolute Total6;
  Val26: byte;
begin
  NumFmtCallDos9(Arg2, Val21, Val26);
  GetNumFmt13 := Total6;
end;
{ Return the numeric value. }
function GetNumFmt14(Arg2: byte): boolean;
var Buf26: array[1..5] of byte;
  Val27: byte absolute Buf26;
  Val28: byte;
begin
  NumFmtCallDos9(Arg2, Val27, Val28);
  GetNumFmt14 := ((Val28 and 32)=0);
end;
{ Return the numeric value. }
function GetNumFmt15(Arg2: byte): boolean;
var Buf26: array[1..5] of byte;
  Val27: byte absolute Buf26;
  Val28: byte;
begin
  NumFmtCallDos9(Arg2, Val27, Val28);
  GetNumFmt15 := ((Val28 and 64)=0);
end;
{ Initialise the work area. }
procedure NumFmtCallDos10(var Arg2);
var Temp15: TVariantFieldRec5;
  Temp17: TVariantFieldRec6;
begin
  fillchar(Temp17.Temp2, 11, 0);
  NumFmtClearBuffer(Temp15.Val8, longint(@Temp17.Val10));
  Temp17.Val10 := 12;
  NumFLong2Word := sseg;
  NumFNum2Word := ofs(Temp15.Val8);
  NumFNumIndex := 5392;
  NumFBufIndex := HostNumValue;
  intr(47, Registers(NumFNumView));
  NumFLongCount := Temp15.Num8;
  TByteArray10(Arg2) := Temp17.Temp3;
end;
{ Return the numeric value. }
function GetNumFmt16: byte;
var Temp18: TVariantFieldRec7;
begin
  NumFmtCallDos10(Temp18.Val11);
  if (Temp18.Val11<>1) then
    GetNumFmt16 := 255
  else
    GetNumFmt16 := GetStrUtil16(Temp18.Val12);
end;
{ Return the numeric value. }
function GetNumFmt17: longint;
var Temp19: TVariantFieldRec8;
  Val29: byte;
  Buf27: array[1..3] of byte;
  Val30: byte absolute Buf27;
begin
  NumFmtCallDos10(Val30);
  GetNumFmt17 := (Temp19.Val14 + ((Temp19.Val13 * 75) + ((longint(Val29) * 60) * 75)));
end;
{ Return the numeric value. }
function GetNumFmt18(Arg2: byte): longint;
begin
  if (GetNumFmt12<>Arg2) then
    GetNumFmt18 := (GetNumFmt2(GetNumFmt13((Arg2 + 1))) - GetNumFmt2(GetNumFmt13(Arg2)))
  else
    GetNumFmt18 := (NumFmtCallDos6 - GetNumFmt2(GetNumFmt13(Arg2)));
end;
{ Initialise the work area. }
procedure NumFmtClearBuffer2(var Arg; Arg2: longint);
begin
  fillchar(Arg, 26, 0);
  TDataView(Arg).Val3 := 12;
  TDataView(Arg).Val2 := HostNumValue;
  byte(Arg) := 26;
  TDataView(Arg).Total := Arg2;
end;
{ Call the Multiplex interrupt. }
procedure NumFmtCallDos11;
var Temp15: TVariantFieldRec9;
  Val31: byte;
begin
  NumFmtClearBuffer2(Temp15.Val8, longint(@Val31));
  Val31 := 0;
  NumFLong2Word := sseg;
  NumFNum2Word := ofs(Temp15.Val8);
  NumFNumIndex := 5392;
  NumFBufIndex := HostNumValue;
  intr(47, Registers(NumFNumView));
  NumFLongCount := Temp15.Num8;
end;
{ Call the Multiplex interrupt. }
procedure NumFmtCallDos12(Arg2: byte);
var Temp15: TVariantFieldRec10;
  Val31: byte;
  Val25: byte;
begin
  NumFmtClearBuffer2(Temp15.Val8, longint(@Val25));
  Val25 := 1;
  Val31 := Arg2;
  NumFLong2Word := sseg;
  NumFNum2Word := ofs(Temp15.Val8);
  NumFNumIndex := 5392;
  NumFBufIndex := HostNumValue;
  intr(47, Registers(NumFNumView));
  NumFLongCount := Temp15.Num8;
end;
{ Call the Multiplex interrupt. }
procedure NumFmtCallDos13;
var Temp15: TVariantFieldRec11;
  Val31: byte;
begin
  NumFmtClearBuffer2(Temp15.Val8, longint(@Val31));
  Val31 := 2;
  NumFLong2Word := sseg;
  NumFNum2Word := ofs(Temp15.Val8);
  NumFNumIndex := 5392;
  NumFBufIndex := HostNumValue;
  intr(47, Registers(NumFNumView));
  NumFLongCount := Temp15.Num8;
end;
{ Initialise the work area. }
procedure NumFmtCallDos14(Arg: longint; Arg2: longint);
var Temp20: TVariantFieldRec13;
begin
  fillchar(Temp20.Temp5, 22, 0);
  Temp20.Val16 := 22;
  Temp20.Val17 := 132;
  Temp20.Val14 := 1;
  Temp20.Total4 := Arg;
  Temp20.Total5 := Arg2;
  NumFLong2Word := sseg;
  NumFNum2Word := ofs(Temp20.Val16);
  NumFNumIndex := 5392;
  NumFBufIndex := HostNumValue;
  intr(47, Registers(NumFNumView));
  NumFLongCount := Temp20.Num9;
end;
{ Initialise the work area. }
procedure NumFmtCallDos15;
var Temp21: TVariantFieldRec14;
begin
  fillchar(Temp21.Temp6, 13, 0);
  Temp21.Val18 := 13;
  Temp21.Val11 := 133;
  NumFLong2Word := sseg;
  NumFNum2Word := ofs(Temp21.Val18);
  NumFNumIndex := 5392;
  NumFBufIndex := HostNumValue;
  intr(47, Registers(NumFNumView));
  NumFLongCount := Temp21.Num10;
end;
{ Initialise the work area. }
procedure NumFmtCallDos16;
var Temp21: TVariantFieldRec15;
begin
  fillchar(Temp21.Temp6, 13, 0);
  Temp21.Val18 := 13;
  Temp21.Val11 := 136;
  NumFLong2Word := sseg;
  NumFNum2Word := ofs(Temp21.Val18);
  NumFNumIndex := 5392;
  NumFBufIndex := HostNumValue;
  intr(47, Registers(NumFNumView));
  NumFLongCount := Temp21.Num10;
end;
begin
  NumFmtCallDos;
  if (word(UIFlagIndex)<>65535) then
    HostNumValue := NumFmtCallDos3;
end.
