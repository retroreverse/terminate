{ Number formatting. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit NumFmt;
interface
uses TTypes;
procedure SetNumFmt(Arg: longint; var Arg2);
function GetNumFmt2(Arg: longint): longint;
function GetNumFmt3(Arg: longint): string;
function GetNumFmt4(Arg: longint): string;
function NumFmtCallDos2(Arg: byte): byte;
function NumFmtCallDos3: byte;
function GetNumFmt5: byte;
function GetNumFmt6: byte;
function GetNumFmt7: byte;
function GetNumFmt8: byte;
function GetNumFmt9: byte;
function GetNumFmt10: byte;
function NumFmtCallDos5(Arg: byte): word;
function NumFmtCallDos6: longint;
function NumFmtCallDos7: byte;
function GetNumFmt11: byte;
function GetNumFmt12: byte;
function GetNumFmt13(Arg: byte): longint;
function GetNumFmt14(Arg: byte): byte;
function GetNumFmt15(Arg: byte): byte;
function GetNumFmt16: byte;
function GetNumFmt17: longint;
function GetNumFmt18(Arg: byte): longint;
procedure NumFmtCallDos11;
procedure NumFmtCallDos12(Arg: byte);
procedure NumFmtCallDos13;
procedure NumFmtCallDos17;
procedure NumFmtCallDos14(Arg: longint; Arg2: longint);
procedure NumFmtCallDos15;
procedure NumFmtCallDos16;
function GetNumFmt(Arg: TByteArray3): longint;
procedure SetNumFmt2(Arg: longint; var Arg2);
procedure NumFmtCallDos;
procedure NumFmtClearBuffer(var Arg; Arg2: pointer);
function NumFmtCallDos4: longint;
procedure NumFmtCallDos8(var Arg; var Arg2);
procedure NumFmtCallDos9(Arg: byte; var Arg2; var Arg3);
procedure NumFmtCallDos10(var Arg);
procedure NumFmtClearBuffer2(var Arg; Arg2: pointer);
implementation
uses Dos, Overlay, TermCnst, TermVars, StrUtil;
type
TBlock0=TByteArray10; PField=^TBlock0;
  TDataFields=record case byte of 0: (p: array[0..13] of byte; v: longint) end; PField2=^TDataFields;
  TDataFields2=record case byte of 0: (z: array[1..3] of byte); 1: (v: byte) end;
  TDataFields3=record case byte of 0: (z: array[1..3] of byte); 1: (p: array[1..1] of byte; v: byte) end;
  TDataFields4=record case byte of 0: (z: array[1..3] of byte); 1: (p: array[1..2] of byte; v: byte) end;
var
  UIFlag10Word: word absolute UIFlag10;
  NumFNumView: TByteArray20 absolute NumFNum;
{ Set the numeric value. }
procedure SetNumFmt(Arg: longint; var Arg2);
begin
  TOctetAt2(Arg2).v := word(Arg mod 75);
  TOctetAt1(Arg2).v := word((Arg div 75) mod 60);
  byte(Arg2) := word(Arg div 4500);
end;
{ Return the numeric value. }
function GetNumFmt(Arg: TByteArray3): longint;
begin
  GetNumFmt := (TDataFields4(Arg).v) + (((TDataFields3(Arg).v) * 75) + (((longint(TDataFields2(Arg).v)) * 60) * 75));
end;
{ Set the numeric value. }
procedure SetNumFmt2(Arg: longint; var Arg2);
begin
  TOctetAt2(Arg2).v := TOctetView11(Arg).v;
  TOctetAt1(Arg2).v := TOctetView12(Arg).v;
  byte(Arg2) := TOctetView13(Arg).v;
end;
{ Return the numeric value. }
function GetNumFmt2(Arg: longint): longint;
var
  Buf194: array[1..4] of byte;
  Val: byte absolute Buf194;
  Temp: TByteArray3 absolute Buf194;
begin
  SetNumFmt2(Arg, Val);
  GetNumFmt2 := GetNumFmt(Temp);
end;
{ Return the numeric value. }
function GetNumFmt3(Arg: longint): string;
var
  Val2: array[1..2] of byte;
  Val3: byte absolute Val2;
  Val4: byte;
  Val5: byte absolute Val4;
  Buf195: byte;
  Val6: byte absolute Buf195;
begin
  SetNumFmt2(Arg, Val6);
  GetNumFmt3 := ZeroPad(Val6, 2)+':'+ZeroPad(Val5, 2)+'.'+ZeroPad((Val3 * 100) div 75, 2);
end;
{ Return the numeric value. }
function GetNumFmt4(Arg: longint): string;
var
  Val2: array[1..2] of byte;
  Val3: byte absolute Val2;
  Val4: byte;
  Val5: byte absolute Val4;
  Buf195: byte;
  Val6: byte absolute Buf195;
begin
  SetNumFmt(Arg, Val6);
  GetNumFmt4 := ZeroPad(Val6, 2)+':'+ZeroPad(Val5, 2)+'.'+ZeroPad((Val3 * 100) div 75, 2);
end;
{ Call the Multiplex interrupt. }
procedure NumFmtCallDos;
begin
  NumFNum := 4352;
  intr(47, Registers(NumFNumView));
  if NumFNum=255 then begin
    NumFNum := 5388;
    intr(47, Registers(NumFNumView));
    UIFlag10Word := NumFNum2;
    CdPlFlag2 := 1;
  end;
end;
{ Call the Multiplex interrupt. }
function NumFmtCallDos2(Arg: byte): byte;
begin
  NumFmtCallDos2 := 0;
  if CdPlFlag2<>0 then begin
    NumFNum := 5387;
    NumFNum3 := Arg - 1;
    intr(47, Registers(NumFNumView));
    if (NumFNum2=44461) and (NumFNum<>0) then begin
      NumFmtCallDos2 := 1;
    end;
  end;
end;
{ Call the Multiplex interrupt. }
function NumFmtCallDos3: byte;
var
  Val7: array[1..27] of byte;
  Val8: byte absolute Val7;
begin
  NumFNum := 5389;
  NumFNum4 := sseg;
  NumFNum2 := ofs(Val8);
  intr(47, Registers(NumFNumView));
  NumFmtCallDos3 := Val8;
end;
{ Initialise the work area. }
procedure NumFmtClearBuffer(var Arg; Arg2: pointer);
begin
  fillchar(Arg, 26, 0);
  TOctetAt2(Arg).v := 3;
  TOctetAt1(Arg).v := NumFFlag;
  byte(Arg) := 26;
  TDataFields(Arg).v := longint(Arg2);
end;
{ Initialise the work area. }
function NumFmtCallDos4: longint;
var
  Buf196: array[1..22] of byte;
  Val9: byte;
  Num6: word absolute Val9;
  Val10: array[1..3] of byte;
  Val11: byte absolute Val10;
  Buf197: array[1..4] of byte;
  Val12: byte;
  Total8: longint absolute Val12;
  Val13: byte;
  Val14: byte absolute Val13;
begin
  fillchar(Val14, 5, 0);
  NumFmtClearBuffer(Val11, @Val14);
  Val14 := 6;
  NumFNum4 := sseg;
  NumFNum2 := ofs(Val11);
  NumFNum := 5392;
  NumFNum3 := NumFFlag;
  intr(47, Registers(NumFNumView));
  NumFTotal := Num6;
  NumFmtCallDos4 := Total8;
end;
{ Return the numeric value. }
function GetNumFmt5: byte;
begin
  GetNumFmt5 := byte((NumFmtCallDos4 and 1)=1);
end;
{ Return the numeric value. }
function GetNumFmt6: byte;
begin
  GetNumFmt6 := byte((NumFmtCallDos4 and 2)=0);
end;
{ Return the numeric value. }
function GetNumFmt7: byte;
begin
  GetNumFmt7 := byte((NumFmtCallDos4 and 4)=4);
end;
{ Return the numeric value. }
function GetNumFmt8: byte;
begin
  GetNumFmt8 := byte((NumFmtCallDos4 and 16)=16);
end;
{ Return the numeric value. }
function GetNumFmt9: byte;
begin
  GetNumFmt9 := byte((NumFmtCallDos4 and 256)=256);
end;
{ Return the numeric value. }
function GetNumFmt10: byte;
begin
  GetNumFmt10 := byte((NumFmtCallDos4 and 512)=512);
end;
{ Initialise the work area. }
function NumFmtCallDos5(Arg: byte): word;
var
  Buf196: array[1..22] of byte;
  Val15: byte;
  Num7: word absolute Val15;
  Val7: array[1..3] of byte;
  Val8: byte absolute Val7;
  Val10: array[1..2] of byte;
  Num8: word absolute Val10;
  Val16: byte;
  Val17: byte absolute Val16;
  Buf198: byte;
  Val18: byte absolute Buf198;
begin
  fillchar(Val18, 4, 0);
  NumFmtClearBuffer(Val8, @Val18);
  Val18 := 7;
  Val17 := Arg;
  NumFNum4 := sseg;
  NumFNum2 := ofs(Val8);
  NumFNum := 5392;
  NumFNum3 := NumFFlag;
  intr(47, Registers(NumFNumView));
  NumFTotal := Num7;
  NumFmtCallDos5 := Num8;
end;
{ Initialise the work area. }
function NumFmtCallDos6: longint;
var
  Buf196: array[1..22] of byte;
  Val9: byte;
  Num6: word absolute Val9;
  Val10: array[1..3] of byte;
  Val11: byte absolute Val10;
  Buf197: array[1..4] of byte;
  Val12: byte;
  Total8: longint absolute Val12;
  Val13: byte;
  Val14: byte absolute Val13;
begin
  fillchar(Val14, 5, 0);
  NumFmtClearBuffer(Val11, @Val14);
  Val14 := 8;
  NumFNum4 := sseg;
  NumFNum2 := ofs(Val11);
  NumFNum := 5392;
  NumFNum3 := NumFFlag;
  intr(47, Registers(NumFNumView));
  NumFTotal := Num6;
  NumFmtCallDos6 := Total8;
end;
{ Initialise the work area. }
function NumFmtCallDos7: byte;
var
  Buf196: byte;
  Buf197: array[1..22] of byte;
  Val15: byte;
  Num7: word absolute Val15;
  Val7: array[1..3] of byte;
  Val8: byte absolute Val7;
  Val19: byte;
  Val20: byte absolute Val19;
  Val10: byte;
  Val11: byte absolute Val10;
begin
  fillchar(Val11, 2, 0);
  NumFmtClearBuffer(Val8, @Val11);
  Val11 := 9;
  NumFNum4 := sseg;
  NumFNum2 := ofs(Val8);
  NumFNum := 5392;
  NumFNum3 := NumFFlag;
  intr(47, Registers(NumFNumView));
  NumFTotal := Num7;
  NumFmtCallDos7 := Val20;
end;
{ Initialise the work area. }
procedure NumFmtCallDos8(var Arg; var Arg2);
var
  Buf196: array[1..22] of byte;
  Val21: byte;
  Num9: word absolute Val21;
  Buf199: array[1..3] of byte;
  Val22: byte absolute Buf199;
  Buf198: array[1..6] of byte;
  Val18: byte absolute Buf198;
  Val23: byte;
  Val24: byte absolute Val23;
  Val25: byte;
  Val26: byte absolute Val25;
begin
  fillchar(Val26, 7, 0);
  NumFmtClearBuffer(Val22, @Val26);
  Val26 := 10;
  NumFNum4 := sseg;
  NumFNum2 := ofs(Val22);
  NumFNum := 5392;
  NumFNum3 := NumFFlag;
  intr(47, Registers(NumFNumView));
  NumFTotal := Num9;
  byte(Arg) := Val24;
  byte(Arg2) := Val18;
end;
{ Return the numeric value. }
function GetNumFmt11: byte;
var
  Val2: byte;
  Val3: byte absolute Val2;
  Val4: byte;
  Val5: byte absolute Val4;
begin
  NumFmtCallDos8(Val3, Val5);
  GetNumFmt11 := Val3;
end;
{ Return the numeric value. }
function GetNumFmt12: byte;
var
  Val2: byte;
  Val3: byte absolute Val2;
  Val4: byte;
  Val5: byte absolute Val4;
begin
  NumFmtCallDos8(Val3, Val5);
  GetNumFmt12 := Val5;
end;
{ Initialise the work area. }
procedure NumFmtCallDos9(Arg: byte; var Arg2; var Arg3);
var
  Buf196: array[1..22] of byte;
  Val21: byte;
  Num9: word absolute Val21;
  Buf199: array[1..3] of byte;
  Val22: byte absolute Buf199;
  Val7: array[1..2] of byte;
  Val8: byte absolute Val7;
  Buf198: array[1..4] of byte;
  Total9: longint absolute Buf198;
  Val23: byte;
  Val24: byte absolute Val23;
  Val25: byte;
  Val26: byte absolute Val25;
begin
  fillchar(Val26, 7, 0);
  NumFmtClearBuffer(Val22, @Val26);
  Val26 := 11;
  Val24 := Arg;
  NumFNum4 := sseg;
  NumFNum2 := ofs(Val22);
  NumFNum := 5392;
  NumFNum3 := NumFFlag;
  intr(47, Registers(NumFNumView));
  NumFTotal := Num9;
  longint(Arg2) := Total9;
  byte(Arg3) := Val8;
end;
{ Return the numeric value. }
function GetNumFmt13(Arg: byte): longint;
var
  Buf194: array[1..4] of byte;
  Val: byte absolute Buf194;
  Total10: longint absolute Buf194;
  Val27: byte;
  Val28: byte absolute Val27;
begin
  NumFmtCallDos9(Arg, Val, Val28);
  GetNumFmt13 := Total10;
end;
{ Return the numeric value. }
function GetNumFmt14(Arg: byte): byte;
var
  Buf200: array[1..5] of byte;
  Val29: byte absolute Buf200;
  Val30: byte;
  Val31: byte absolute Val30;
begin
  NumFmtCallDos9(Arg, Val29, Val31);
  GetNumFmt14 := byte((Val31 and 32)=0);
end;
{ Return the numeric value. }
function GetNumFmt15(Arg: byte): byte;
var
  Buf200: array[1..5] of byte;
  Val29: byte absolute Buf200;
  Val30: byte;
  Val31: byte absolute Val30;
begin
  NumFmtCallDos9(Arg, Val29, Val31);
  GetNumFmt15 := byte((Val31 and 64)=0);
end;
{ Initialise the work area. }
procedure NumFmtCallDos10(var Arg);
var
  Buf196: array[1..22] of byte;
  Val21: byte;
  Num9: word absolute Val21;
  Buf199: array[1..3] of byte;
  Val22: byte absolute Buf199;
  Buf197: array[1..10] of byte;
  Val32: byte;
  Temp2: TByteArray10 absolute Val32;
  Val33: byte;
  Val34: byte absolute Val33;
begin
  fillchar(Val34, 11, 0);
  NumFmtClearBuffer(Val22, @Val34);
  Val34 := 12;
  NumFNum4 := sseg;
  NumFNum2 := ofs(Val22);
  NumFNum := 5392;
  NumFNum3 := NumFFlag;
  intr(47, Registers(NumFNumView));
  NumFTotal := Num9;
  TByteArray10(Arg) := Temp2;
end;
{ Return the numeric value. }
function GetNumFmt16: byte;
var
  Buf196: byte;
  Buf197: array[1..8] of byte;
  Val35: byte;
  Val36: byte absolute Val35;
  Val37: byte;
  Val38: byte absolute Val37;
begin
  NumFmtCallDos10(Val38);
  if Val38<>1 then begin
    GetNumFmt16 := 255;
  end else begin
    GetNumFmt16 := GetStrUtil16(Val36);
  end;
end;
{ Return the numeric value. }
function GetNumFmt17: longint;
var
  Buf196: array[1..4] of byte;
  Val27: byte;
  Val28: byte absolute Val27;
  Val39: byte;
  Val40: byte absolute Val39;
  Val35: byte;
  Val36: byte absolute Val35;
  Buf201: array[1..3] of byte;
  Val41: byte absolute Buf201;
begin
  NumFmtCallDos10(Val41);
  GetNumFmt17 := Val28 + ((Val40 * 75) + ((longint(Val36) * 60) * 75));
end;
{ Return the numeric value. }
function GetNumFmt18(Arg: byte): longint;
begin
  if GetNumFmt12<>Arg then begin
    GetNumFmt18 := (GetNumFmt2(GetNumFmt13(Arg + 1))) - (GetNumFmt2(GetNumFmt13(Arg)));
  end else begin
    GetNumFmt18 := NumFmtCallDos6 - (GetNumFmt2(GetNumFmt13(Arg)));
  end;
end;
{ Initialise the work area. }
procedure NumFmtClearBuffer2(var Arg; Arg2: pointer);
begin
  fillchar(Arg, 26, 0);
  TOctetAt2(Arg).v := 12;
  TOctetAt1(Arg).v := NumFFlag;
  byte(Arg) := 26;
  TDataFields(Arg).v := longint(Arg2);
end;
{ Call the Multiplex interrupt. }
procedure NumFmtCallDos11;
var
  Buf196: array[1..22] of byte;
  Val21: byte;
  Num9: word absolute Val21;
  Buf199: array[1..3] of byte;
  Val22: byte absolute Buf199;
  Val9: byte;
  Val42: byte absolute Val9;
begin
  NumFmtClearBuffer2(Val22, @Val42);
  Val42 := 0;
  NumFNum4 := sseg;
  NumFNum2 := ofs(Val22);
  NumFNum := 5392;
  NumFNum3 := NumFFlag;
  intr(47, Registers(NumFNumView));
  NumFTotal := Num9;
end;
{ Call the Multiplex interrupt. }
procedure NumFmtCallDos12(Arg: byte);
var
  Buf196: array[1..22] of byte;
  Val21: byte;
  Num9: word absolute Val21;
  Buf199: array[1..3] of byte;
  Val22: byte absolute Buf199;
  Val9: byte;
  Val42: byte absolute Val9;
  Val7: byte;
  Val8: byte absolute Val7;
begin
  NumFmtClearBuffer2(Val22, @Val8);
  Val8 := 1;
  Val42 := Arg;
  NumFNum4 := sseg;
  NumFNum2 := ofs(Val22);
  NumFNum := 5392;
  NumFNum3 := NumFFlag;
  intr(47, Registers(NumFNumView));
  NumFTotal := Num9;
end;
{ Call the Multiplex interrupt. }
procedure NumFmtCallDos13;
var
  Buf196: array[1..22] of byte;
  Val21: byte;
  Num9: word absolute Val21;
  Buf199: array[1..3] of byte;
  Val22: byte absolute Buf199;
  Val9: byte;
  Val42: byte absolute Val9;
begin
  NumFmtClearBuffer2(Val22, @Val42);
  Val42 := 2;
  NumFNum4 := sseg;
  NumFNum2 := ofs(Val22);
  NumFNum := 5392;
  NumFNum3 := NumFFlag;
  intr(47, Registers(NumFNumView));
  NumFTotal := Num9;
end;
{ Call the Multiplex interrupt. }
procedure NumFmtCallDos17;
var
  Buf196: array[1..22] of byte;
  Val21: byte;
  Num9: word absolute Val21;
  Buf199: array[1..3] of byte;
  Val22: byte absolute Buf199;
  Val9: byte;
  Val42: byte absolute Val9;
begin
  NumFmtClearBuffer2(Val22, @Val42);
  Val42 := 5;
  NumFNum4 := sseg;
  NumFNum2 := ofs(Val22);
  NumFNum := 5392;
  NumFNum3 := NumFFlag;
  intr(47, Registers(NumFNumView));
  NumFTotal := Num9;
end;
{ Initialise the work area. }
procedure NumFmtCallDos14(Arg: longint; Arg2: longint);
var
  Buf195: array[1..4] of byte;
  Total11: longint absolute Buf195;
  Buf194: array[1..4] of byte;
  Total10: longint absolute Buf194;
  Val27: byte;
  Val28: byte absolute Val27;
  Buf196: byte;
  Buf197: array[1..8] of byte;
  Val43: byte;
  Num10: word absolute Val43;
  Val44: byte;
  Val45: byte absolute Val44;
  Buf202: array[1..2] of byte;
  Val46: byte absolute Buf202;
begin
  fillchar(Val46, 22, 0);
  Val46 := 22;
  Val45 := 132;
  Val28 := 1;
  Total10 := Arg;
  Total11 := Arg2;
  NumFNum4 := sseg;
  NumFNum2 := ofs(Val46);
  NumFNum := 5392;
  NumFNum3 := NumFFlag;
  intr(47, Registers(NumFNumView));
  NumFTotal := Num10;
end;
{ Initialise the work area. }
procedure NumFmtCallDos15;
var
  Buf196: array[1..10] of byte;
  Val35: byte;
  Num11: word absolute Val35;
  Val37: byte;
  Val38: byte absolute Val37;
  Buf201: array[1..2] of byte;
  Val41: byte absolute Buf201;
begin
  fillchar(Val41, 13, 0);
  Val41 := 13;
  Val38 := 133;
  NumFNum4 := sseg;
  NumFNum2 := ofs(Val41);
  NumFNum := 5392;
  NumFNum3 := NumFFlag;
  intr(47, Registers(NumFNumView));
  NumFTotal := Num11;
end;
{ Initialise the work area. }
procedure NumFmtCallDos16;
var
  Buf196: array[1..10] of byte;
  Val35: byte;
  Num11: word absolute Val35;
  Val37: byte;
  Val38: byte absolute Val37;
  Buf201: array[1..2] of byte;
  Val41: byte absolute Buf201;
begin
  fillchar(Val41, 13, 0);
  Val41 := 13;
  Val38 := 136;
  NumFNum4 := sseg;
  NumFNum2 := ofs(Val41);
  NumFNum := 5392;
  NumFNum3 := NumFFlag;
  intr(47, Registers(NumFNumView));
  NumFTotal := Num11;
end;
begin
  NumFmtCallDos;
  if UIFlag10Word<>65535 then begin
    NumFFlag := NumFmtCallDos3;
  end;
end.
