{ ANSI, AVATAR and VT terminal emulation. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit TermEmul;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure DispatchTermEmul8(Arg: byte);
procedure DispatchTermEmul4(Arg: byte);
procedure ProcessTermEmul2(Arg2: integer; Arg: integer);
procedure DispatchTermEmul3(Arg: byte);
function GetTermEmul: boolean;
procedure RunTermEmul11(Arg2: byte; Arg: byte);
procedure SetTermEmul10(Arg: byte);
procedure SetTermEmul9;
procedure SetTermEmul11(Arg: byte);
procedure SetTermEmul12(Arg2: byte; Arg: byte);
procedure TermEmulAllocBuffer2;
procedure DispatchTermEmul5(Arg: byte);
procedure DispatchTermEmul6(Arg: byte);
procedure TermEmulAllocBuffer(Arg: byte);
procedure TermEmulFreeBuffer(Arg: byte);
procedure RunTermEmul13(Arg: byte);
procedure DispatchTermEmul(Arg: byte);
procedure RunTermEmul10(Arg: integer);
procedure TermEmulClearBuffer2(Arg: byte);
procedure TermEmulUpperChar(Arg: byte);
procedure DispatchTermEmul2(Arg: byte);
implementation
uses SoundQ, OpCrt;
type
  NQ=procedure;
  NbB=function(Arg3: byte): byte;
  NbQ=procedure(Arg3: byte);
  NbbbbQ=procedure(Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte);
  NbbbbbQ=procedure(Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte; Arg7: byte);
  NbbbbbbQ=procedure(Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte; Arg7: byte; Arg8: byte);
  NbbvvQ=procedure(Arg3: byte; Arg4: byte; var Arg5; var Arg6);
  NbiiiibbQ=procedure(Arg3: byte; Arg4: integer; Arg5: integer; Arg6: integer; Arg7: integer; Arg8: byte; Arg9: byte);
  NcQ=procedure(const Arg3: string);
  NiQ=procedure(Arg3: integer);
  NiiQ=procedure(Arg3: integer; Arg4: integer);
  NvQ=procedure(var Arg3);
  TVariantFieldRec=record case word of 0: (ItemValue: byte);
    1: (Filler: array[1..1] of byte; ItemValue2: byte);
    2: (Filler2: array[1..2] of byte; ItemValue3: byte);
    3: (Filler3: array[1..3] of byte; ItemValue4: byte);
    4: (Filler4: array[1..4] of byte; ItemValue5: byte);
    5: (Filler5: array[1..5] of byte; ItemValue6: byte);
    6: (Filler6: array[1..6] of byte; ItemValue7: byte);
    7: (Filler7: array[1..7] of byte; ItemValue8: byte);
    8: (Filler8: array[1..8] of byte; ItemValue9: byte);
    9: (Filler9: array[1..9] of byte; ItemValue10: byte) end;
  TBlock10=record case byte of 0: (f: TVariantFieldRec); 1: (x: array[1..10] of byte) end;
  TVariantFieldRec2=record case word of 0: (ItemValue11: byte);
    1: (Filler10: array[1..1] of byte; ItemValue12: byte);
    2: (Filler11: array[1..2] of byte; ItemValue13: byte);
    3: (Filler12: array[1..3] of byte; ItemValue14: byte);
    4: (Filler13: array[1..4] of byte; ItemValue15: byte);
    5: (Filler14: array[1..5] of byte; ItemValue16: byte);
    6: (Filler15: array[1..6] of byte; ItemValue17: byte);
    7: (Filler16: array[1..7] of byte; ItemValue18: byte);
    8: (Filler17: array[1..8] of byte; ItemValue19: byte);
    9: (Filler18: array[1..9] of byte; ItemValue20: byte) end;
  TBlock102=record case byte of 0: (f: TVariantFieldRec2); 1: (x: array[1..10] of byte) end;
  TVariantFieldRec3=record case word of 0: (ItemValue21: byte);
    1: (Filler19: array[1..1] of byte; ItemValue22: byte);
    2: (Filler20: array[1..2] of byte; ItemValue23: byte);
    3: (Filler21: array[1..3] of byte; ItemValue24: byte);
    4: (Filler22: array[1..7] of byte; ItemValue25: byte);
    5: (Filler23: array[1..8] of byte; ItemValue26: byte) end;
  TBlock103=record case byte of 0: (f: TVariantFieldRec3); 1: (x: array[1..10] of byte) end;
  TBlock104=record case byte of 0: (f: byte); 1: (x: array[1..10] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Buf2: array[0..6499] of TBlock10);
    1: (Buf3: array[0..6499] of TBlock102);
    2: (Buf4: array[0..6499] of TBlock104);
    3: (Buf5: array[0..6499] of TBlock103);
    4: (Buf6: array[1..65000] of byte);
    5: (Val2: byte);
    6: (Buf7: array[0..2] of byte);
    7: (Filler24: array[1..1] of byte; Val3: byte);
    8: (Filler25: array[1..2] of byte; Val4: byte);
    9: (Filler26: array[1..3] of byte; Val5: byte);
    10: (Filler27: array[1..4] of byte; Val6: byte);
    11: (Filler28: array[1..5] of byte; Val7: byte);
    12: (Filler29: array[1..6] of byte; Val8: byte);
    13: (Filler30: array[1..7] of byte; Val9: byte);
    14: (Filler31: array[1..8] of byte; Val10: byte);
    15: (Filler32: array[1..9] of byte; Val11: byte);
    16: (Filler33: array[1..10] of byte; Val12: byte);
    17: (Filler34: array[1..11] of byte; Val13: byte);
    18: (Filler35: array[1..12] of byte; Val14: byte);
    19: (Filler36: array[1..12] of byte; Temp: boolean);
    20: (Filler37: array[1..13] of byte; Temp2: boolean);
    21: (Filler38: array[1..13] of byte; Val15: byte);
    22: (Filler39: array[1..14] of byte; Temp3: boolean);
    23: (Filler40: array[1..14] of byte; Val16: byte);
    24: (Filler41: array[1..15] of byte; Val17: byte);
    25: (Filler42: array[1..15] of byte; Temp4: boolean);
    26: (Filler43: array[1..16] of byte; Val18: byte) end;
  TVariantFieldRec4=record case word of 0: (Filler44: array[1..6] of byte; ItemValue27: byte);
    1: (Filler45: array[1..7] of byte; ItemValue28: byte);
    2: (Filler46: array[1..8] of byte; ItemValue29: byte) end;
  TVariantFieldRec5=record case word of 0: (Filler47: array[1..7] of byte; ItemValue30: byte);
    1: (Filler48: array[1..8] of byte; ItemValue31: byte) end;
  TVariantFieldRec6=record case word of 0: (Filler49: array[1..4] of byte; ItemValue32: byte);
    1: (Filler50: array[1..5] of byte; ItemValue33: byte) end;
  TVariantFieldRec7=record case word of 0: (Val19: byte);
    1: (Temp5: TStr5);
    2: (Buf8: array[1..6] of byte);
    3: (Filler51: array[1..1] of byte; Val20: byte) end;
  TVariantFieldRec8=record case word of 0: (Idx: integer);
    1: (Temp6: TStr2);
    2: (Temp7: TStr5);
    3: (Buf9: array[1..6] of byte);
    4: (Filler52: array[1..3] of byte; Temp8: TStr2);
    5: (Filler53: array[1..3] of byte; Temp9: TStr2) end;
  PDataView=^TDataView;
  PVariant=^TVariantFieldRec4;
  PVariant2=^TVariantFieldRec5;
  PVariant3=^TVariantFieldRec6;
var
  EmulLong4View: NQ absolute EmulLong4;
  EmulLong5View: NbB absolute EmulLong5;
  EmulLong2View: NbQ absolute EmulLong2;
  UtilLong9View: NbQ absolute UtilLong9;
  UtilLong2View: NbbbbQ absolute UtilLong2;
  UtilLong7View: NbbbbbQ absolute UtilLong7;
  UtilLong5View: NbbbbbbQ absolute UtilLong5;
  UtilLong6View: NbbvvQ absolute UtilLong6;
  UtilLong4View: NbiiiibbQ absolute UtilLong4;
  EmulLong3View: NcQ absolute EmulLong3;
  UtilLong8View: NiQ absolute UtilLong8;
  UtilLong3View: NiiQ absolute UtilLong3;
  EmulLong3View2: NvQ absolute EmulLong3;
  EmulFlag11Buffer: array[0..65519] of byte absolute EmulFlag11;
  EmulFlag11Buffer2: array[0..65519] of char absolute EmulFlag11;
  EmulBuf4Buffer: array[0..16379] of longint absolute EmulBuf4;
  EmulBuf4Buffer2: array[0..16379] of pointer absolute EmulBuf4;
  UtilNum3Value: byte absolute UtilNum3;
  EmulNumValue: byte absolute EmulNum;
  EmulFlagValue: byte absolute EmulFlag;
  EmulFlag2Value: byte absolute EmulFlag2;
  EmulFlag3Value: byte absolute EmulFlag3;
  EmulFlag4Value: byte absolute EmulFlag4;
  EmulFlag5Value: byte absolute EmulFlag5;
  EmulFlag6Value: byte absolute EmulFlag6;
  EmulFlag7Value: byte absolute EmulFlag7;
  EmulNum2Value: byte absolute EmulNum2;
  EmulNum3Value: byte absolute EmulNum3;
  EmulFlag8Value: byte absolute EmulFlag8;
  DialFlag2Value: byte absolute DialFlag2;
  DialFlag3Value: byte absolute DialFlag3;
  SetuFlagValue: byte absolute SetuFlag;
  EmulFlag9Value: byte absolute EmulFlag9;
  UtilFlag2Value: byte absolute UtilFlag2;
  UtilFlag3Value: byte absolute UtilFlag3;
  KeysFlag2Value: byte absolute KeysFlag2;
  UtilFlag4Value: byte absolute UtilFlag4;
  UtilFlag5Value: byte absolute UtilFlag5;
  AvtPrefixValue: byte absolute AvtPrefix;
  AvtReplyValue: byte absolute AvtReply;
  EmulFlag12Value: byte absolute EmulFlag12;
  EmulFlag13Value: byte absolute EmulFlag13;
  EmulFlag14Value: byte absolute EmulFlag14;
  EmulFlag15Value: byte absolute EmulFlag15;
  EmulFlag16Value: byte absolute EmulFlag16;
  EmulFlag17Value: byte absolute EmulFlag17;
  EmulNum4Value: byte absolute EmulNum4;
  EmulFlag18Value: byte absolute EmulFlag18;
  EmulBuf3Value: byte absolute EmulBuf3;
  EmulFlag19Value: byte absolute EmulFlag19;
  EmulFlag20Value: byte absolute EmulFlag20;
  EmulFlag21Value: byte absolute EmulFlag21;
  EmulFlag22Value: byte absolute EmulFlag22;
  EmulFlag23Value: byte absolute EmulFlag23;
  EmulFlag24Value: byte absolute EmulFlag24;
  EmulFlag25Value: byte absolute EmulFlag25;
  EmulFlag26Value: byte absolute EmulFlag26;
  EmulFlag27Value: byte absolute EmulFlag27;
  EmulFlag28Value: byte absolute EmulFlag28;
  EmulFlag29Value: byte absolute EmulFlag29;
  EmulFlag30Value: byte absolute EmulFlag30;
  EmulFlag31Value: byte absolute EmulFlag31;
  EmulFlag32Value: byte absolute EmulFlag32;
  EmulFlag33Value: byte absolute EmulFlag33;
  EmulFlag34Value: byte absolute EmulFlag34;
  EmulNum5Value: byte absolute EmulNum5;
  EmulFlag35Value: byte absolute EmulFlag35;
  EmulFlag36Value: byte absolute EmulFlag36;
  EmulFlag37Value: byte absolute EmulFlag37;
  EmulFlag38Value: byte absolute EmulFlag38;
  EmulFlag39Value: byte absolute EmulFlag39;
  EmulFlag40Value: byte absolute EmulFlag40;
  EmulFlag41Value: byte absolute EmulFlag41;
  EmulFlag42Value: byte absolute EmulFlag42;
  EmulFlag43Value: byte absolute EmulFlag43;
  EmulFlag44Value: byte absolute EmulFlag44;
  EmulNum6Value: byte absolute EmulNum6;
  EmulFlag14Ch: char absolute EmulFlag14;
  TabStopsView: TCharSet absolute TabStops;
  EmulLong2Index: integer absolute EmulLong2;
  EmulLongCount: longint absolute EmulLong;
  EmulLong2Count: longint absolute EmulLong2;
  EmulFlag7Flag: boolean absolute EmulFlag7;
  EmulFlag9Flag: boolean absolute EmulFlag9;
  EmulFlag10Flag: boolean absolute EmulFlag10;
  EmulFlag31Flag: boolean absolute EmulFlag31;
  EmulFlag33Flag: boolean absolute EmulFlag33;
  EmulFlag34Flag: boolean absolute EmulFlag34;
  EmulFlag36Flag: boolean absolute EmulFlag36;
  EmulLongPtr: pointer absolute EmulLong;
  EmulLong2Ptr: pointer absolute EmulLong2;
  EmulLong2Word: word absolute EmulLong2;
{$F+}
procedure SetTermEmul(Arg10: integer; Arg11: integer; var Arg); forward;
procedure SetTermEmul2(Arg10: byte; Arg11: byte; var Arg); forward;
procedure RunTermEmul(Arg11: byte; var Arg); forward;
procedure SetTermEmul3(Arg10: byte; Arg11: byte; var Arg); forward;
procedure SetTermEmul4(Arg10: integer; Arg11: integer; var Arg); forward;
procedure RunTermEmul2(Arg12: byte; Arg13: byte; Arg14: byte; Arg10: byte; Arg11: byte; var Arg); forward;
procedure SetTermEmul5(Arg15: byte; Arg12: byte; Arg13: byte; Arg14: byte; Arg10: byte; Arg11: byte; var Arg); forward;
procedure SetTermEmul6(Arg15: byte; Arg12: byte; Arg13: byte; Arg14: byte; Arg10: byte; Arg11: byte; var Arg); forward;
procedure RunTermEmul3(var Arg); forward;
procedure RunTermEmul4(var Arg); forward;
procedure RunTermEmul5(var Arg); forward;
procedure RunTermEmul6(var Arg); forward;
procedure RunTermEmul7(Arg11: byte; var Arg); forward;
procedure RunTermEmul8(Arg10: byte; Arg11: byte; var Arg); forward;
procedure RunTermEmul9(Arg13: byte; Arg14: byte; Arg10: byte; Arg11: byte; var Arg); forward;
procedure SetTermEmul7(Arg11: byte; var Arg); forward;
procedure SetTermEmul8(var Arg); forward;
procedure ProcessTermEmul; forward;
procedure TermEmulCopyData; forward;
procedure TermEmulFormatNumber(Arg: byte); forward;
procedure TermEmulClearBuffer3; forward;
procedure RunTermEmul12(Arg: byte); forward;
{ Set the emulator state. }
procedure SetTermEmul(Arg10: integer; Arg11: integer; var Arg);
var ParamView: byte absolute Arg10;
  ParamView2: byte absolute Arg11;
begin
  byte(Arg) := 1;
  TDataView(Arg).Val3 := 1;
  TDataView(Arg).Val4 := ParamView;
  TDataView(Arg).Val5 := ParamView2;
  TDataView(Arg).Val6 := 1;
  TDataView(Arg).Val7 := 1;
  TDataView(Arg).Val8 := 0;
  TDataView(Arg).Val9 := 7;
  TDataView(Arg).Val10 := 7;
  TDataView(Arg).Val11 := 0;
end;
{ Set the emulator state. }
procedure SetTermEmul2(Arg10: byte; Arg11: byte; var Arg);
var Val21: byte;
  Val22: byte;
begin
  Val21 := ((TDataView(Arg).Val4 - byte(Arg)) + 1);
  Val22 := ((TDataView(Arg).Val5 - TDataView(Arg).Val3) + 1);
  if (Arg10>Val21) then
    TDataView(Arg).Val6 := Val21
  else
  begin
    if (Arg10>0) then
      TDataView(Arg).Val6 := Arg10;
  end;
  if (Arg11>Val22) then
    TDataView(Arg).Val7 := Val22
  else
  begin
    if (Arg11>0) then
      TDataView(Arg).Val7 := Arg11;
  end;
end;
{ Call the emulator state. }
procedure RunTermEmul(Arg11: byte; var Arg);
begin
  UtilLong7View(byte(Arg), TDataView(Arg).Val3, TDataView(Arg).Val4, TDataView(Arg).Val5, Arg11);
end;
{ Set the emulator state. }
procedure SetTermEmul3(Arg10: byte; Arg11: byte; var Arg);
begin
  if (Arg10>TDataView(Arg).Val12) then
    TDataView(Arg).Val6 := TDataView(Arg).Val12
  else
  begin
    if (Arg10>0) then
      TDataView(Arg).Val6 := Arg10;
  end;
  if (Arg11>TDataView(Arg).Val13) then
    TDataView(Arg).Val7 := TDataView(Arg).Val13
  else
  begin
    if (Arg11>0) then
      TDataView(Arg).Val7 := Arg11;
  end;
  UtilLong3View(((TDataView(Arg).Val6 + byte(Arg)) - 1), ((TDataView(Arg).Val7 + TDataView(Arg).Val3) - 1));
end;
{ Set the emulator state. }
procedure SetTermEmul4(Arg10: integer; Arg11: integer; var Arg);
var ParamView: byte absolute Arg10;
  ParamView2: byte absolute Arg11;
begin
  Arg10 := (TDataView(Arg).Val6 + Arg10);
  Arg11 := (TDataView(Arg).Val7 + Arg11);
  if (Arg10<1) then
    TDataView(Arg).Val6 := 1
  else
  begin
    if (TDataView(Arg).Val12<Arg10) then
      TDataView(Arg).Val6 := TDataView(Arg).Val12
    else
      TDataView(Arg).Val6 := ParamView;
  end;
  if (Arg11<1) then
    TDataView(Arg).Val7 := 1
  else
  begin
    if (TDataView(Arg).Val13<Arg11) then
      TDataView(Arg).Val7 := TDataView(Arg).Val13
    else
      TDataView(Arg).Val7 := ParamView2;
  end;
  UtilLong3View(((TDataView(Arg).Val6 + byte(Arg)) - 1), ((TDataView(Arg).Val7 + TDataView(Arg).Val3) - 1));
end;
{ Call the emulator state. }
procedure RunTermEmul2(Arg12: byte; Arg13: byte; Arg14: byte; Arg10: byte; Arg11: byte; var Arg);
begin
  UtilLong7View(((byte(Arg) + Arg12) - 1), ((TDataView(Arg).Val3 + Arg13) - 1), ((byte(Arg) + Arg14) - 1), ((TDataView(
  Arg).Val3 + Arg10) - 1), Arg11);
end;
{ Set the emulator state. }
procedure SetTermEmul5(Arg15: byte; Arg12: byte; Arg13: byte; Arg14: byte; Arg10: byte; Arg11: byte; var Arg);
begin
  if (Arg11=0) then
  begin
    if (Arg15<3) then
      Arg11 := ((Arg10 - Arg13) + 1)
    else
      Arg11 := ((Arg14 - Arg12) + 1);
  end;
  UtilLong4View(Arg15, ((byte(Arg) + Arg12) - 1), ((TDataView(Arg).Val3 + Arg13) - 1), ((byte(Arg) + Arg14) - 1), ((
  TDataView(Arg).Val3 + Arg10) - 1), Arg11, TDataView(
  Arg).Val10);
end;
{ Set the emulator state. }
procedure SetTermEmul6(Arg15: byte; Arg12: byte; Arg13: byte; Arg14: byte; Arg10: byte; Arg11: byte; var Arg);
var Val21: byte;
  Val22: byte;
begin
  Val21 := ((byte(Arg) + Arg13) - 1);
  Val22 := ((TDataView(Arg).Val3 + Arg14) - 1);
  if (Val21>TDataView(Arg).Val4) then
    Val21 := TDataView(Arg).Val4;
  if (Val22>TDataView(Arg).Val5) then
    Val22 := TDataView(Arg).Val5;
  UtilLong5View(((byte(Arg) + Arg15) - 1), ((TDataView(Arg).Val3 + Arg12) - 1), Val21, Val22, Arg10, Arg11);
end;
{ Call the emulator state. }
procedure RunTermEmul3(var Arg);
begin
  if (TDataView(Arg).Val14<>0) then
  begin
    if (TDataView(Arg).Val17<>0) then
      SetTermEmul6(TDataView(Arg).Val6, TDataView(Arg).Val7, TDataView(Arg).Val6, TDataView(Arg).Val13, TDataView(
  Arg).Val10, 32, Arg)
    else
      SetTermEmul6(TDataView(Arg).Val6, TDataView(Arg).Val7, TDataView(Arg).Val12, TDataView(Arg).Val7, TDataView(
  Arg).Val10, 32, Arg);
  end
  else
  begin
    if (TDataView(Arg).Val17<>0) then
      SetTermEmul6(TDataView(Arg).Val6, 1, TDataView(Arg).Val6, TDataView(Arg).Val7, TDataView(Arg).Val10, 32, Arg)
    else
      SetTermEmul6(1, TDataView(Arg).Val7, TDataView(Arg).Val6, TDataView(Arg).Val7, TDataView(Arg).Val10, 32, Arg);
  end;
end;
{ Call the emulator state. }
procedure RunTermEmul4(var Arg);
begin
  if (TDataView(Arg).Val14<>0) then
  begin
    if (TDataView(Arg).Val17<>0) then
      SetTermEmul5(1, TDataView(Arg).Val6, TDataView(Arg).Val7, TDataView(Arg).Val6, TDataView(Arg).Val13, 1, Arg)
    else
      SetTermEmul5(3, TDataView(Arg).Val6, TDataView(Arg).Val7, TDataView(Arg).Val12, TDataView(Arg).Val7, 1, Arg);
  end
  else
  begin
    if (TDataView(Arg).Val17<>0) then
      SetTermEmul5(2, TDataView(Arg).Val6, 1, TDataView(Arg).Val6, TDataView(Arg).Val7, 1, Arg)
    else
      SetTermEmul5(4, TDataView(Arg).Val7, TDataView(Arg).Val6, TDataView(Arg).Val7, 1, 1, Arg);
  end;
end;
{ Call the emulator state. }
procedure RunTermEmul5(var Arg);
begin
  if (TDataView(Arg).Val17=0) then
    SetTermEmul5(1, 1, succ(TDataView(Arg).Val7), TDataView(Arg).Val12, TDataView(Arg).Val13, 1, Arg)
  else
    SetTermEmul5(3, succ(TDataView(Arg).Val6), 1, TDataView(Arg).Val12, TDataView(Arg).Val13, 1, Arg);
end;
{ Call the emulator state. }
procedure RunTermEmul6(var Arg);
begin
  if (TDataView(Arg).Val17=0) then
    SetTermEmul5(2, 1, TDataView(Arg).Val7, TDataView(Arg).Val12, pred(TDataView(Arg).Val13), 1, Arg)
  else
    SetTermEmul5(4, TDataView(Arg).Val6, 1, pred(TDataView(Arg).Val12), TDataView(Arg).Val13, 1, Arg);
end;
{ Call the emulator state. }
procedure RunTermEmul7(Arg11: byte; var Arg);
begin
  if (TDataView(Arg).Val14<>0) then
  begin
    if (TDataView(Arg).Val17<>0) then
      RunTermEmul2(TDataView(Arg).Val6, TDataView(Arg).Val7, TDataView(Arg).Val6, TDataView(Arg).Val13, Arg11, Arg)
    else
      RunTermEmul2(TDataView(Arg).Val6, TDataView(Arg).Val7, TDataView(Arg).Val12, TDataView(Arg).Val7, Arg11, Arg);
  end
  else
  begin
    if (TDataView(Arg).Val17<>0) then
      RunTermEmul2(TDataView(Arg).Val6, 1, TDataView(Arg).Val6, TDataView(Arg).Val7, Arg11, Arg)
    else
      RunTermEmul2(1, TDataView(Arg).Val7, TDataView(Arg).Val6, TDataView(Arg).Val7, Arg11, Arg);
  end;
end;
{ Call the emulator state. }
procedure RunTermEmul8(Arg10: byte; Arg11: byte; var Arg);
begin
  UtilLong5View(byte(Arg), TDataView(Arg).Val3, TDataView(Arg).Val4, TDataView(Arg).Val5, Arg10, Arg11);
end;
{ Call the emulator state. }
procedure RunTermEmul9(Arg13: byte; Arg14: byte; Arg10: byte; Arg11: byte; var Arg);
begin
  UtilLong2View(((Arg13 + byte(Arg)) - 1), ((Arg14 + TDataView(Arg).Val3) - 1), Arg10, Arg11);
end;
{ Set the emulator state. }
procedure SetTermEmul7(Arg11: byte; var Arg);
begin
  with PDataView(EmulLongPtr)^.Buf2[Arg11].f do
  begin
    byte(Arg) := ItemValue;
    TDataView(Arg).Val3 := ItemValue2;
    TDataView(Arg).Val4 := ItemValue3;
    TDataView(Arg).Val5 := ItemValue4;
    TDataView(Arg).Val6 := ItemValue5;
    TDataView(Arg).Val7 := ItemValue6;
    TDataView(Arg).Val12 := ((TDataView(Arg).Val4 - byte(Arg)) + 1);
    TDataView(Arg).Val13 := ((TDataView(Arg).Val5 - TDataView(Arg).Val3) + 1);
    TDataView(Arg).Val10 := ItemValue8;
    TDataView(Arg).Val11 := ItemValue9;
    if (UtilNum3Value<>0) then
      TDataView(Arg).Val8 := (ItemValue7 and 3)
    else
      TDataView(Arg).Val8 := 3;
    TDataView(Arg).Val9 := (ItemValue7 and 12);
    TDataView(Arg).Temp := ((ItemValue7 and 16)=0);
    TDataView(Arg).Temp2 := ((ItemValue7 and 32)=0);
    TDataView(Arg).Temp3 := ((ItemValue7 and 64)=64);
    TDataView(Arg).Temp4 := ((ItemValue7 and 128)=128);
    TDataView(Arg).Val18 := ItemValue10;
    UtilLong3View(((byte(Arg) + TDataView(Arg).Val6) - 1), ((TDataView(Arg).Val3 + TDataView(Arg).Val7) - 1));
  end;
  EmulNumValue := Arg11;
end;
{ Set the emulator state. }
procedure SetTermEmul8(var Arg);
begin
  with PDataView(EmulLongPtr)^.Buf3[EmulNumValue].f do
  begin
    ItemValue11 := byte(Arg);
    ItemValue12 := TDataView(Arg).Val3;
    ItemValue13 := TDataView(Arg).Val4;
    ItemValue14 := TDataView(Arg).Val5;
    ItemValue15 := TDataView(Arg).Val6;
    ItemValue16 := TDataView(Arg).Val7;
    ItemValue18 := TDataView(Arg).Val10;
    ItemValue19 := TDataView(Arg).Val11;
    ItemValue17 := ((TDataView(Arg).Val17 shl 7) or ((TDataView(Arg).Val16 shl 6) or (((TDataView(Arg).Val8 or TDataView(
  Arg).Val9) or (byte((TDataView(Arg).Val14=0)) shl 4))
  or (byte((TDataView(Arg).Val15=0)) shl 5))));
    ItemValue20 := TDataView(Arg).Val18;
  end;
end;
{ Process the emulator state. }
procedure ProcessTermEmul;
var Val21: byte;
begin
  if (EmulFlag23Value<EmulFlag29Value) then
  begin
    for Val21 := succ(EmulFlag23Value) to EmulFlag29Value do
    begin
      if (Val21 in TabStopsView) then
      begin
        SetTermEmul3(Val21, EmulFlag24Value, EmulFlag19Value);
        exit;
      end;
    end;
  end;
end;
{ Install the service routine. }
procedure DispatchTermEmul(Arg: byte);
begin
  if (Arg=27) then
    EmulLong2Ptr := @RunTermEmul10
  else
  begin
    if ((EmulFlag35Value<>0) and ((Arg>=128) and (Arg<=159))) then
      RunTermEmul10((Arg - 64))
    else
    begin
      if (EmulLong5View(Arg)<>0) then
      begin
        if (Arg in [7..10, 12..13]) then
        begin
          case Arg of
            13:
            begin
              SetTermEmul3(1, EmulFlag24Value, EmulFlag19Value);
              EmulFlag33Value := 0;
            end;
            10:
            begin
              if (EmulFlag24Value=EmulFlag30Value) then
                SetTermEmul5(1, 1, 1, EmulFlag29Value, EmulFlag30Value, 1, EmulFlag19Value)
              else
              begin
                SetTermEmul3(EmulFlag23Value, succ(EmulFlag24Value), EmulFlag19Value);
                if (EmulFlag33Value<>0) then
                  SetTermEmul5(2, 1, EmulFlag24Value, EmulFlag29Value, EmulFlag30Value, 1, EmulFlag19Value);
              end;
            end;
            8:
            begin
              SetTermEmul3(pred(EmulFlag23Value), EmulFlag24Value, EmulFlag19Value);
              if (EmulFlag33Value<>0) then
                SetTermEmul5(3, EmulFlag23Value, EmulFlag24Value, EmulFlag29Value, EmulFlag24Value, 1, EmulFlag19Value)
              else
              begin
                if (UtilFlag4Value<>0) then
                  RunTermEmul9(EmulFlag23Value, EmulFlag24Value, EmulFlag27Value, 32, EmulFlag19Value);
              end;
            end;
            9:
              ProcessTermEmul;
            12:
            begin
              RunTermEmul8(PDataView(EmulLongPtr)^.Val10, 32, EmulFlag19Value);
              SetTermEmul3(1, 1, EmulFlag19Value);
            end;
            7:
              RunSoundQ5;
          end;
        end
        else
        begin
          if ((Arg<>0) or (UtilFlag2Value=0)) then
          begin
            if (EmulFlag33Value<>0) then
              SetTermEmul5(4, EmulFlag23Value, EmulFlag24Value, EmulFlag29Value, EmulFlag24Value, 1, EmulFlag19Value);
            RunTermEmul9(EmulFlag23Value, EmulFlag24Value, EmulFlag27Value, Arg, EmulFlag19Value);
            if ((UtilNum3Value=0) and (EmulFlag23Value=EmulFlag29Value)) then
              SetTermEmul3(1, EmulFlag24Value, EmulFlag19Value)
            else
            begin
              if (EmulFlag23Value=EmulFlag29Value) then
              begin
                if (EmulFlag24Value=EmulFlag30Value) then
                  SetTermEmul5(1, 1, 1, EmulFlag29Value, EmulFlag30Value, 1, EmulFlag19Value);
                SetTermEmul3(1, succ(EmulFlag24Value), EmulFlag19Value);
              end
              else
                SetTermEmul3(succ(EmulFlag23Value), EmulFlag24Value, EmulFlag19Value);
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Call the emulator state. }
procedure RunTermEmul10(Arg: integer);
var Val23: byte absolute Arg;
  padL: array[1..2] of byte;
  { Install the service routine. }
  procedure TermEmulClearBuffer;
  begin
    if ((UtilFlag5Value<>0) and (EmulFlag5Value<>0)) then
      EmulLong2Ptr := @DispatchTermEmul5
    else
      EmulLong2Ptr := @DispatchTermEmul;
    DispatchTermEmul(Val23);
    exit;
  end;
begin
  case Val23 of
    91:
    begin
      EmulFlag42Value := 1;
      EmulLong2Ptr := @TermEmulClearBuffer2;
      fillchar(EmulFlag12Value, 180, 0);
      exit;
    end;
    65:
      SetTermEmul3(EmulFlag23Value, pred(EmulFlag24Value), EmulFlag19Value);
    66:
      SetTermEmul3(EmulFlag23Value, succ(EmulFlag24Value), EmulFlag19Value);
    67:
      SetTermEmul3(succ(EmulFlag23Value), EmulFlag24Value, EmulFlag19Value);
    68:
    begin
      if (EmulFlag9Value<>0) then
        SetTermEmul3(pred(EmulFlag23Value), EmulFlag24Value, EmulFlag19Value)
      else
      begin
        if (succ(EmulFlag24Value)>EmulFlag30Value) then
          SetTermEmul5(1, 1, 1, EmulFlag29Value, EmulFlag30Value, 1, EmulFlag19Value)
        else
          SetTermEmul3(EmulFlag23Value, succ(EmulFlag24Value), EmulFlag19Value);
      end;
    end;
    69:
    begin
      if (EmulFlag9Value<>0) then
        RunTermEmul8(PDataView(EmulLongPtr)^.Val10, 32, EmulFlag19Value)
      else
      begin
        if (EmulFlag24Value=EmulFlag30Value) then
          SetTermEmul5(1, 1, 1, EmulFlag29Value, EmulFlag30Value, 1, EmulFlag19Value)
        else
          SetTermEmul3(1, succ(EmulFlag24Value), EmulFlag19Value);
      end;
    end;
    72:
    begin
      if (EmulFlag9Value<>0) then
        SetTermEmul3(1, 1, EmulFlag19Value)
      else
        TabStopsView := (TabStopsView+[EmulFlag23Value]);
    end;
    73:
    begin
      if (EmulFlag9Value<>0) then
      begin
        if (EmulFlag24Value=1) then
          SetTermEmul5(2, 1, 1, EmulFlag29Value, EmulFlag30Value, 1, EmulFlag19Value)
        else
          SetTermEmul3(EmulFlag23Value, pred(EmulFlag24Value), EmulFlag19Value);
      end
      else
        ProcessTermEmul;
    end;
    74:
    begin
      if (EmulFlag9Value<>0) then
        SetTermEmul6(1, EmulFlag24Value, EmulFlag29Value, EmulFlag30Value, EmulFlag27Value, 0, EmulFlag19Value)
      else
        TermEmulClearBuffer;
    end;
    75:
    begin
      if (EmulFlag9Value<>0) then
        SetTermEmul6(EmulFlag23Value, EmulFlag24Value, EmulFlag29Value, EmulFlag24Value, EmulFlag27Value, 0,
  EmulFlag19Value)
      else
        TermEmulClearBuffer;
    end;
    76:
    begin
      if (EmulFlag9Value<>0) then
        SetTermEmul5(2, 1, succ(EmulFlag24Value), EmulFlag29Value, EmulFlag30Value, 1, EmulFlag19Value)
      else
        TermEmulClearBuffer;
    end;
    77:
    begin
      if (EmulFlag9Value<>0) then
        SetTermEmul5(1, 1, EmulFlag24Value, EmulFlag29Value, EmulFlag30Value, 1, EmulFlag19Value)
      else
      begin
        if (EmulFlag24Value=1) then
          SetTermEmul5(2, 1, 1, EmulFlag29Value, EmulFlag30Value, 1, EmulFlag19Value)
        else
          SetTermEmul3(EmulFlag23Value, pred(EmulFlag24Value), EmulFlag19Value);
      end;
    end;
    78:
    begin
      if (EmulFlag9Value<>0) then
        SetTermEmul5(3, EmulFlag23Value, EmulFlag24Value, EmulFlag29Value, EmulFlag24Value, 1, EmulFlag19Value)
      else
        TermEmulClearBuffer;
    end;
    79:
    begin
      if (EmulFlag9Value<>0) then
        EmulFlag33Value := 0
      else
        TermEmulClearBuffer;
    end;
    89, 32:
    begin
      if (EmulFlag9Value<>0) then
      begin
        EmulLong2Ptr := @DispatchTermEmul2;
        fillchar(EmulFlag12Value, 180, 0);
        EmulFlag42Value := 1;
        EmulBuf3Value := Val23;
        exit;
      end
      else
        TermEmulClearBuffer;
    end;
    90:
    begin
      if (EmulFlag9Value<>0) then
        EmulLong3View(#27'/Z')
      else
        EmulLong3View2(AvtPrefixValue);
    end;
    70:
    begin
      if (EmulFlag9Value=0) then
        TermEmulClearBuffer;
    end;
    71:
    begin
      if (EmulFlag9Value=0) then
        TermEmulClearBuffer;
    end;
    64:
      EmulFlag33Value := 1;
    62:
    begin
    end;
    61:
    begin
    end;
    55:
    begin
      EmulFlag43Value := EmulFlag23Value;
      EmulFlag44Value := EmulFlag24Value;
      EmulNum6Value := EmulFlag27Value;
    end;
    56:
    begin
      SetTermEmul3(EmulFlag43Value, EmulFlag44Value, EmulFlag19Value);
      EmulFlag27Value := EmulNum6Value;
    end;
  else
    TermEmulClearBuffer;
  end;
  if ((UtilFlag5Value<>0) and (EmulFlag5Value<>0)) then
    EmulLong2Ptr := @DispatchTermEmul5
  else
    EmulLong2Ptr := @DispatchTermEmul;
end;
{ Install the service routine. }
procedure TermEmulClearBuffer2(Arg: byte);
begin
  case Arg of
    48..57:
      EmulFlag11Buffer[EmulFlag42Value] := ((EmulFlag11Buffer[EmulFlag42Value] * 10) + (Arg - 48));
    59:
    begin
      if (EmulFlag42Value<180) then
        inc(EmulFlag42Value);
    end;
    63:
      EmulNum2Value := 1;
    77:
    begin
      if ((KeysFlag2Value<>0) and (EmulFlag42Value=1)) then
      begin
        fillchar(EmulFlag12Value, 180, 0);
        EmulFlag12Value := 77;
        EmulFlag42Value := 2;
        EmulLong2Ptr := @TermEmulUpperChar;
      end
      else
        TermEmulFormatNumber(Arg);
    end;
  else
    TermEmulFormatNumber(Arg);
  end;
end;
{ Install the service routine. }
procedure TermEmulCopyData;
var Total: longint;
  Idx2: integer absolute Total;
  Total2: longint;
  Total3: longint;
  Idx3: integer absolute Total3;
  Total4: longint;
  Idx4: integer absolute Total4;
  Total5: longint;
  Idx5: integer;
  Num7: word absolute Idx5;
  Idx6: integer;
  Val24: byte absolute Idx6;
  Idx7: integer;
  Val25: byte;
  Temp10: shortint absolute Val25;
  Val26: byte;
  Temp11: shortint absolute Val26;
  Temp12: TVariantFieldRec7;
begin
  if ((UtilFlag5Value<>0) and (EmulFlag5Value<>0)) then
    EmulLong2Ptr := @DispatchTermEmul5
  else
    EmulLong2Ptr := @DispatchTermEmul;
  Idx7 := 1;
  while (EmulFlag42Value>Idx7) do
  begin
    case EmulFlag11Buffer[Idx7] of
      77:
      begin
        case EmulFlag11Buffer[(Idx7 + 1)] of
          70:
          begin
          end;
          66:
          begin
          end;
          78:
            EmulFlag41Value := 1;
          76:
            EmulFlag41Value := 2;
          83:
            EmulFlag41Value := 3;
        end;
        inc(Idx7);
      end;
      65..71:
      begin
        Val26 := ((EmulFlag11Buffer[Idx7] - 65)*2);
        Idx5 := 0;
        if (EmulFlag11Buffer[(Idx7 + 1)]=43) then
        begin
          inc(Val26);
          if (Temp11>13) then
          begin
            Val26 := 0;
            Idx5 := 1;
          end;
          inc(Idx7);
        end
        else
        begin
          if (EmulFlag11Buffer[(Idx7 + 1)]=45) then
          begin
            dec(Val26);
            if (Temp11<0) then
            begin
              Val26 := 13;
              Num7 := 65535;
            end;
            inc(Idx7);
          end;
        end;
        Val25 := (EmulFlag38Value + Idx5);
        Total2 := EmulFlag40Value;
        case EmulFlag11Buffer[(Idx7 + 1)] of
          48..57:
          begin
            Idx5 := (Idx7 + 1);
            while (EmulFlag11Buffer[(Idx5 + 1)] in [48..57]) do
              inc(Idx5);
            Idx6 := (Idx5 - Idx7);
            move(EmulFlag11Buffer[(Idx7 + 1)], Temp12.Val20, (Idx5 - Idx7));
            Temp12.Val19 := (Idx5 - Idx7);
            val(Temp12.Temp5, Total2, Idx5);
            if (Total2>64) then
              Total2 := 64;
            if (Total2<=0) then
              Total2 := 1;
            inc(Idx7, Idx6);
          end;
        end;
        Idx6 := ((1092 div integer((word(EmulFlag39Value) div 4))) div Total2);
        if (Idx6=0) then
          Idx6 := 1;
        while (EmulFlag11Buffer[(Idx7 + 1)]=46) do
        begin
          Idx6 := ((Idx6 * 15) div 10);
          inc(Idx7);
        end;
        if ((SetuFlagValue and 2)=2) then
        begin
          case EmulFlag41Value of
            1:
            begin
              SetSoundQ3(Val26, Val25, ((Idx6 * 7) div 8));
              SetSoundQ3(14, 0, (Idx6 div 8));
            end;
            2:
              SetSoundQ3(Val26, Val25, Val24);
            3:
            begin
              Idx6 := ((Idx6 * 3) div 4);
              if (Idx6=0) then
              begin
                SetSoundQ3(Val26, Val25, 1);
                SetSoundQ3(14, Val25, 1);
              end
              else
              begin
                SetSoundQ3(Val26, Val25, ((Idx6 * 3) div 4));
                SetSoundQ3(14, 0, (Idx6 div 4));
              end;
            end;
          end;
        end;
      end;
      78:
      begin
      end;
      79:
      begin
        EmulFlag38Value := EmulFlag11Buffer[(Idx7 + 1)];
        if (EmulFlag38Value>6) then
          EmulFlag38Value := 6;
        inc(Idx7);
      end;
      76:
      begin
        EmulFlag40Value := EmulFlag11Buffer[(Idx7 + 1)];
        if (EmulFlag40Value>64) then
          EmulFlag40Value := 64;
        if (EmulFlag40Value=0) then
          EmulFlag40Value := 1;
        inc(Idx7);
      end;
      80:
      begin
        Idx5 := EmulFlag11Buffer[(Idx7 + 1)];
        if (Idx5>64) then
          Idx5 := 64;
        SetSoundQ3(14, 0, (((364 div integer((word(EmulFlag39Value) div 4))) div EmulFlag40Value) * Idx5));
        inc(Idx7);
      end;
      84:
      begin
        EmulFlag39Value := EmulFlag11Buffer[(Idx7 + 1)];
        if (EmulFlag39Value<32) then
          EmulFlag39Value := 32;
        inc(Idx7);
      end;
      62:
      begin
        if (EmulFlag38Value<6) then
          inc(EmulFlag38Value);
      end;
      60:
      begin
        if (EmulFlag38Value>0) then
          dec(EmulFlag38Value);
      end;
      59, 48..57:
      begin
        if (EmulFlag11Buffer[(Idx7 + 1)] in [48..57, 59]) then
        begin
          Total := 0;
          Total2 := 0;
          Total3 := 0;
          Total4 := 0;
          Total5 := 0;
          if (EmulFlag11Buffer[Idx7]=59) then
            inc(Idx7)
          else
          begin
            while ((EmulFlag11Buffer[Idx7]<>59) and (EmulFlag42Value>Idx7)) do
            begin
              Total := ((EmulFlag11Buffer[Idx7] - 48) + (Total * 10));
              inc(Idx7);
            end;
          end;
          if (Total<0) then
            Total := 0;
          if (Total>10000) then
            Total := 10000;
          inc(Idx7);
          while ((EmulFlag11Buffer[Idx7]<>59) and (EmulFlag42Value>Idx7)) do
          begin
            Total2 := ((EmulFlag11Buffer[Idx7] - 48) + (Total2 * 10));
            inc(Idx7);
          end;
          if (Total2<0) then
            Total2 := 0;
          if (Total2>10000) then
            Total2 := 10000;
          inc(Idx7);
          while ((EmulFlag11Buffer[Idx7]<>59) and (EmulFlag42Value>Idx7)) do
          begin
            Total3 := ((EmulFlag11Buffer[Idx7] - 48) + (Total3 * 10));
            inc(Idx7);
          end;
          if (Total3<0) then
            Total3 := 0;
          if (Total3>10000) then
            Total3 := 10000;
          inc(Idx7);
          while ((EmulFlag11Buffer[Idx7]<>59) and (EmulFlag42Value>Idx7)) do
          begin
            Total4 := ((EmulFlag11Buffer[Idx7] - 48) + (Total4 * 10));
            inc(Idx7);
          end;
          if (Total4<0) then
            Total4 := 0;
          if (Total4>65535) then
            Total4 := 65535;
          inc(Idx7);
          Val25 := 1;
          if (EmulFlag11Buffer[Idx7]=45) then
          begin
            Val25 := 255;
            inc(Idx7);
          end;
          while ((EmulFlag11Buffer[Idx7]<>32) and (EmulFlag42Value>Idx7)) do
          begin
            Total5 := ((EmulFlag11Buffer[Idx7] - 48) + (Total5 * 10));
            inc(Idx7);
          end;
          Total5 := (Temp10 * Total5);
          if (Total5<(-1000)) then
            Total5 := (-1000);
          if (Total5>1000) then
            Total5 := 1000;
          if ((SetuFlagValue and 2)=2) then
          begin
            for Idx5 := 1 to Idx3 do
            begin
              ScanSoundQ(Idx2, integer((Total2 div 55)));
              WaitMillis(Idx4);
              inc(Total, Total5);
            end;
          end;
        end;
      end;
    end;
    inc(Idx7);
  end;
end;
{ Convert the character to upper case. }
procedure TermEmulUpperChar(Arg: byte);
var Temp13: char absolute Arg;
begin
  if ((not (Arg in [10, 13..14, 27])) and (EmulFlag42Value<180)) then
  begin
    if ((Arg in [48..57]) and (not (EmulFlag11Buffer[(EmulFlag42Value - 1)] in [32, 35, 43, 45, 48..57, 59, 65..71])))
  then
    begin
      EmulFlag37Value := 1;
      EmulFlag11Buffer[EmulFlag42Value] := ((EmulFlag11Buffer[EmulFlag42Value] * 10) + (Arg - 48));
    end
    else
    begin
      if (EmulFlag37Value<>0) then
      begin
        EmulFlag37Value := 0;
        inc(EmulFlag42Value);
      end;
      EmulFlag11Buffer2[EmulFlag42Value] := upcase(Temp13);
      inc(EmulFlag42Value);
    end;
  end
  else
    TermEmulCopyData;
end;
{ Install the service routine. }
procedure DispatchTermEmul2(Arg: byte);
begin
  case EmulBuf3Value of
    89:
    begin
      EmulFlag11Buffer[EmulFlag42Value] := (Arg - 31);
      if (EmulFlag42Value>=2) then
      begin
        SetTermEmul3(EmulFlag13Value, EmulFlag12Value, EmulFlag19Value);
        if ((UtilFlag5Value<>0) and (EmulFlag5Value<>0)) then
          EmulLong2Ptr := @DispatchTermEmul5
        else
          EmulLong2Ptr := @DispatchTermEmul;
        EmulFlag42Value := 1;
      end
      else
        inc(EmulFlag42Value);
    end;
    32:
    begin
      case Arg of
        70:
          EmulFlag35Value := 0;
        71:
          EmulFlag35Value := 1;
        64:
          SetTermEmul5(3, 1, 1, EmulFlag29Value, EmulFlag30Value, EmulFlag12Value, EmulFlag19Value);
        65:
          SetTermEmul5(4, 1, 1, EmulFlag29Value, EmulFlag30Value, EmulFlag12Value, EmulFlag19Value);
      end;
    end;
    35:
    begin
      if (Arg=56) then
        RunTermEmul8(EmulFlag27Value, 69, EmulFlag19Value);
    end;
  end;
end;
{ Install the service routine. }
procedure TermEmulFormatNumber(Arg: byte);
var Temp14: TVariantFieldRec8;
  Val27: byte;
begin
  if ((UtilFlag5Value<>0) and (EmulFlag5Value<>0)) then
    EmulLong2Ptr := @DispatchTermEmul5
  else
    EmulLong2Ptr := @DispatchTermEmul;
  case Arg of
    109:
    begin
      Val27 := EmulFlag27Value;
      for Temp14.Idx := 1 to EmulFlag42Value do
      begin
        case EmulFlag11Buffer[Temp14.Idx] of
          0:
            Val27 := 7;
          1:
            Val27 := ((Val27 and 255) or 8);
          5:
            Val27 := (Val27 or 128);
          30..37:
          begin
            case EmulFlag11Buffer[Temp14.Idx] of
              30:
                Val27 := (Val27 and 248);
              31:
                Val27 := ((Val27 and 248) or 4);
              32:
                Val27 := ((Val27 and 248) or 2);
              33:
                Val27 := ((Val27 and 248) or 6);
              34:
                Val27 := ((Val27 and 248) or 1);
              35:
                Val27 := ((Val27 and 248) or 5);
              36:
                Val27 := ((Val27 and 248) or 3);
              37:
                Val27 := ((Val27 and 248) or 7);
            end;
          end;
          40..47:
          begin
            case EmulFlag11Buffer[Temp14.Idx] of
              40:
                Val27 := (Val27 and 143);
              41:
                Val27 := ((Val27 and 143) or 64);
              42:
                Val27 := ((Val27 and 143) or 32);
              43:
                Val27 := ((Val27 and 143) or 96);
              44:
                Val27 := ((Val27 and 143) or 16);
              45:
                Val27 := ((Val27 and 143) or 80);
              46:
                Val27 := ((Val27 and 143) or 48);
              47:
                Val27 := ((Val27 and 143) or 112);
            end;
          end;
          21, 22, 2:
            Val27 := (Val27 and 247);
          7:
            Val27 := ((Val27 and 136) or 112);
          27:
            Val27 := ((Val27 and 136) or 7);
          24:
            Val27 := ((Val27 and 248) or 4);
          25:
            Val27 := (Val27 and 127);
          4:
            Val27 := ((Val27 and 248) or 1);
          8:
            Val27 := ((Val27 and 240) or ((Val27 and 240) shr 4));
        end;
      end;
      EmulFlag27Value := Val27;
    end;
    67:
    begin
      if (EmulFlag12Value=0) then
        EmulFlag12Value := 1;
      SetTermEmul3((EmulFlag23Value + EmulFlag12Value), EmulFlag24Value, EmulFlag19Value);
    end;
    68:
    begin
      if (EmulFlag12Value=0) then
        EmulFlag12Value := 1;
      SetTermEmul3((EmulFlag23Value - EmulFlag12Value), EmulFlag24Value, EmulFlag19Value);
    end;
    65:
    begin
      if (EmulFlag12Value=0) then
        EmulFlag12Value := 1;
      SetTermEmul3(EmulFlag23Value, (EmulFlag24Value - EmulFlag12Value), EmulFlag19Value);
    end;
    66:
    begin
      if (EmulFlag12Value=0) then
        EmulFlag12Value := 1;
      SetTermEmul3(EmulFlag23Value, (EmulFlag24Value + EmulFlag12Value), EmulFlag19Value);
    end;
    72, 102:
    begin
      if (EmulFlag12Value=0) then
        EmulFlag12Value := 1;
      if (EmulFlag13Value=0) then
        EmulFlag13Value := 1;
      SetTermEmul3(EmulFlag13Value, EmulFlag12Value, EmulFlag19Value);
    end;
    74:
    begin
      if ((UtilFlag3Value<>0) and (EmulFlag42Value=1)) then
        EmulFlag12Value := 2;
      case EmulFlag12Value of
        2:
        begin
          RunTermEmul8(EmulFlag27Value, 32, EmulFlag19Value);
          if (UtilFlag3Value<>0) then
            SetTermEmul3(1, 1, EmulFlag19Value);
        end;
        0:
        begin
          if (EmulFlag24Value<EmulFlag30Value) then
            SetTermEmul6(1, succ(EmulFlag24Value), EmulFlag29Value, EmulFlag30Value, EmulFlag27Value, 0, EmulFlag19Value);
          SetTermEmul6(EmulFlag23Value, EmulFlag24Value, EmulFlag29Value, EmulFlag24Value, EmulFlag27Value, 0,
  EmulFlag19Value);
        end;
        1:
        begin
          if (EmulFlag24Value>1) then
            SetTermEmul6(1, 1, EmulFlag29Value, pred(EmulFlag24Value), EmulFlag27Value, 0, EmulFlag19Value);
          SetTermEmul6(1, EmulFlag24Value, EmulFlag23Value, EmulFlag24Value, EmulFlag27Value, 0, EmulFlag19Value);
        end;
      end;
    end;
    75:
    begin
      case EmulFlag12Value of
        0:
          SetTermEmul6(EmulFlag23Value, EmulFlag24Value, EmulFlag29Value, EmulFlag24Value, EmulFlag27Value, 0,
  EmulFlag19Value);
        1:
          SetTermEmul6(1, EmulFlag24Value, EmulFlag23Value, EmulFlag24Value, EmulFlag27Value, 0, EmulFlag19Value);
        2:
          SetTermEmul6(1, EmulFlag24Value, EmulFlag29Value, EmulFlag24Value, EmulFlag27Value, 0, EmulFlag19Value);
      end;
    end;
    76:
    begin
      if (EmulFlag12Value=0) then
        EmulFlag12Value := 1;
      SetTermEmul5(2, 1, EmulFlag24Value, EmulFlag29Value, EmulFlag30Value, EmulFlag12Value, EmulFlag19Value);
    end;
    77:
    begin
      if (EmulFlag12Value=0) then
        EmulFlag12Value := 1;
      SetTermEmul5(1, 1, EmulFlag24Value, EmulFlag29Value, EmulFlag30Value, EmulFlag12Value, EmulFlag19Value);
    end;
    80:
    begin
      if (EmulFlag12Value=0) then
        EmulFlag12Value := 1;
      SetTermEmul5(3, EmulFlag23Value, EmulFlag24Value, EmulFlag29Value, EmulFlag24Value, EmulFlag12Value,
  EmulFlag19Value);
    end;
    64:
    begin
      if (EmulFlag12Value=0) then
        EmulFlag12Value := 1;
      SetTermEmul5(4, EmulFlag23Value, EmulFlag24Value, EmulFlag29Value, EmulFlag24Value, EmulFlag12Value,
  EmulFlag19Value);
    end;
    115:
    begin
      EmulFlag43Value := EmulFlag23Value;
      EmulFlag44Value := EmulFlag24Value;
    end;
    117:
      SetTermEmul3(EmulFlag43Value, EmulFlag44Value, EmulFlag19Value);
    110:
    begin
      case EmulFlag12Value of
        5:
          EmulLong3View(#27'[0n');
        6:
        begin
          str(EmulFlag23Value, Temp14.Temp6);
          str(EmulFlag24Value, Temp14.Temp8);
          if (EmulFlag12Value=6) then
            EmulLong3View(#27'['+Temp14.Temp7+';'+Temp14.Temp9+'R');
        end;
      end;
    end;
    114:
    begin
      if (EmulFlag42Value=1) then
      begin
        EmulFlag20Value := 1;
        EmulFlag22Value := DialFlag2Value;
      end
      else
      begin
        EmulFlag20Value := EmulFlag12Value;
        if (EmulFlag42Value>2) then
          EmulFlag22Value := EmulFlag13Value;
      end;
      if (EmulFlag7Value<>0) then
        EmulFlag30Value := ((EmulFlag22Value - EmulFlag20Value) + 1);
    end;
    103:
    begin
      case EmulFlag12Value of
        0:
          TabStopsView := (TabStopsView-[EmulFlag23Value]);
        3:
          TabStopsView := [];
      end;
    end;
    99:
      EmulLong3View(#27'[?6c');
    108, 104:
    begin
      if (EmulNum2Value=0) then
      begin
        case EmulFlag12Value of
          4:
            EmulFlag33Flag := (Arg=104);
          20:
            EmulFlag10Flag := (Arg=104);
        end;
      end
      else
      begin
        case EmulFlag12Value of
          2:
            EmulFlag9Flag := (Arg=108);
          5:
            EmulFlag36Flag := (Arg=104);
          6:
          begin
            EmulFlag7Flag := (Arg=104);
            if (EmulFlag7Value<>0) then
              EmulFlag30Value := ((EmulFlag22Value - EmulFlag20Value) + 1)
            else
              EmulFlag30Value := DialFlag2Value;
          end;
          7:
          begin
            if (Arg=104) then
              EmulFlag25Value := 0
            else
              EmulFlag25Value := 3;
          end;
          25:
          begin
            if (Arg=104) then
              UtilLong9View(4)
            else
              UtilLong9View(12);
          end;
        end;
      end;
    end;
  end;
end;
{ Initialise the work area. }
procedure TermEmulClearBuffer3;
begin
  fillchar(EmulFlag12Value, 180, 0);
  EmulFlag43Value := 1;
  EmulFlag44Value := 1;
  EmulNum6Value := 7;
  EmulFlag42Value := 1;
  EmulFlag36Value := 0;
  EmulFlag35Value := 0;
  EmulFlag39Value := 120;
  EmulFlag38Value := 4;
  EmulFlag40Value := 4;
  EmulFlag37Value := 0;
  EmulFlag41Value := 1;
end;
{ Return the emulator state. }
function GetTermEmul: boolean;
begin
  GetTermEmul := (((ofs(DispatchTermEmul5)<>EmulLong2Word) and (ofs(DispatchTermEmul)<>EmulLong2Word)) or (
  EmulFlag2Value>0));
end;
{ Call the emulator state. }
procedure RunTermEmul11(Arg2: byte; Arg: byte);
begin
  SetTermEmul3(Arg2, Arg, EmulFlag19Value);
end;
{ Install the service routine. }
procedure ProcessTermEmul2(Arg2: integer; Arg: integer);
var Idx8: integer;
  Val28: byte;
  Val29: byte;
  Val30: byte absolute Arg2;
  Val23: byte absolute Arg;
begin
  Val28 := CursorCol;
  Val29 := CursorRow;
  DialFlag3Value := Val30;
  DialFlag2Value := Val23;
  TermEmulClearBuffer3;
  for Idx8 := 0 to 255 do
    SetTermEmul(Arg2, Arg, PDataView(EmulLongPtr)^.Buf4[Idx8].f);
  SetTermEmul7(0, EmulFlag19Value);
  SetTermEmul12(Val28, Val29);
  EmulFlagValue := 0;
  EmulFlag2Value := 0;
  EmulFlag3Value := 1;
  EmulFlag4Value := 0;
  EmulFlag5Value := 1;
  EmulFlag6Value := 0;
  EmulLong2Ptr := @DispatchTermEmul5;
  KeysFlag2Value := 1;
  UtilFlag5Value := 0;
  UtilFlag4Value := 1;
  AvtReplyValue := 49;
  EmulFlag35Value := 0;
  EmulFlag9Value := 0;
  UtilFlag2Value := 0;
  EmulFlag8Value := 3;
end;
{ Install the service routine. }
procedure DispatchTermEmul3(Arg: byte);
begin
  ProcessTermEmul2(DialFlag3Value, DialFlag2Value);
  case Arg of
    0:
    begin
      EmulFlag6Value := 1;
      EmulFlag3Value := 0;
      EmulLong2Ptr := @DispatchTermEmul4;
    end;
    1:
      SetTermEmul9;
    2:
      SetTermEmul10(1);
    4:
    begin
      SetTermEmul9;
      EmulFlag25Value := 3;
      EmulFlag9Value := 1;
      UtilFlag2Value := 1;
      UtilFlag4Value := 0;
      KeysFlag2Value := 0;
    end;
  end;
  EmulFlag8Value := Arg;
end;
{ Dispatch the emulator state. }
procedure DispatchTermEmul4(Arg: byte);
var Idx8: integer;
  Num8: word absolute Idx8;
begin
  if (EmulLong5View(Arg)<>0) then
  begin
    if (Arg in [7..10, 13]) then
    begin
      case Arg of
        13:
        begin
          if (EmulFlag25Value=2) then
          begin
            EmulFlag25Value := 0;
            EmulFlag31Value := 1;
            EmulFlag34Value := 0;
          end;
          if (EmulFlag31Value<>0) then
          begin
            if (EmulFlag34Value<>0) then
              SetTermEmul3(0, 1, EmulFlag19Value)
            else
              SetTermEmul3(1, 0, EmulFlag19Value);
          end
          else
          begin
            if (EmulFlag34Value<>0) then
              SetTermEmul3(0, 255, EmulFlag19Value)
            else
              SetTermEmul3(255, 0, EmulFlag19Value);
          end;
          if (EmulFlag25Value=1) then
            EmulFlag31Flag := (EmulFlag31Value=0);
        end;
        10:
        begin
          if (EmulFlag32Value<>0) then
          begin
            if (EmulFlag34Value<>0) then
            begin
              if (EmulFlag23Value=EmulFlag29Value) then
                SetTermEmul5(3, 1, 1, EmulFlag29Value, EmulFlag30Value, 1, EmulFlag19Value);
              SetTermEmul4(1, 0, EmulFlag19Value);
            end
            else
            begin
              if (EmulFlag24Value=EmulFlag30Value) then
                SetTermEmul5(1, 1, 1, EmulFlag29Value, EmulFlag30Value, 1, EmulFlag19Value);
              SetTermEmul4(0, 1, EmulFlag19Value);
            end;
          end
          else
          begin
            if (EmulFlag34Value<>0) then
            begin
              if (EmulFlag23Value=1) then
                SetTermEmul5(4, 1, 1, EmulFlag29Value, EmulFlag30Value, 1, EmulFlag19Value);
              SetTermEmul4((-1), 0, EmulFlag19Value);
            end
            else
            begin
              if (EmulFlag24Value=1) then
                SetTermEmul5(2, 1, 1, EmulFlag29Value, EmulFlag30Value, 1, EmulFlag19Value);
              SetTermEmul4(0, (-1), EmulFlag19Value);
            end;
          end;
        end;
        8:
        begin
          if (EmulNum5Value=0) then
          begin
            if (EmulFlag31Value<>0) then
            begin
              if (EmulFlag34Value<>0) then
                SetTermEmul4(0, (-1), EmulFlag19Value)
              else
                SetTermEmul4((-1), 0, EmulFlag19Value);
            end
            else
            begin
              if (EmulFlag34Value<>0) then
                SetTermEmul4(0, 1, EmulFlag19Value)
              else
                SetTermEmul4(1, 0, EmulFlag19Value);
            end;
            if (UtilFlag4Value<>0) then
              RunTermEmul9(EmulFlag23Value, EmulFlag24Value, EmulFlag27Value, 32, EmulFlag19Value);
          end
          else
          begin
            if (EmulFlag31Value<>0) then
            begin
              if (EmulFlag34Value<>0) then
                SetTermEmul5(1, EmulFlag23Value, EmulFlag24Value, EmulFlag23Value, EmulFlag30Value, 1, EmulFlag19Value)
              else
                SetTermEmul5(3, EmulFlag23Value, EmulFlag24Value, EmulFlag29Value, EmulFlag24Value, 1, EmulFlag19Value);
            end
            else
            begin
              if (EmulFlag34Value<>0) then
                SetTermEmul5(2, EmulFlag23Value, 1, EmulFlag23Value, EmulFlag24Value, 1, EmulFlag19Value)
              else
                SetTermEmul5(4, 1, EmulFlag24Value, EmulFlag23Value, EmulFlag24Value, 1, EmulFlag19Value);
            end;
          end;
        end;
        9:
        begin
          if (EmulFlag31Value<>0) then
          begin
            if (EmulFlag34Value<>0) then
              SetTermEmul4(0, 8, EmulFlag19Value)
            else
              SetTermEmul4(8, 0, EmulFlag19Value);
          end
          else
          begin
            if (EmulFlag34Value<>0) then
              SetTermEmul4(0, (-8), EmulFlag19Value)
            else
              SetTermEmul4((-8), 0, EmulFlag19Value);
          end;
        end;
        7:
        begin
          if ((SetuFlagValue and 1)=1) then
            RunSoundQ5;
        end;
      end;
    end
    else
    begin
      if ((Arg<>0) or (UtilFlag2Value=0)) then
      begin
        if (EmulFlag33Value<>0) then
        begin
          if (EmulFlag31Value<>0) then
          begin
            if (EmulFlag34Value<>0) then
            begin
              if (pred(EmulFlag30Value)>EmulFlag24Value) then
                SetTermEmul5(2, EmulFlag23Value, EmulFlag24Value, EmulFlag23Value, EmulFlag30Value, 1, EmulFlag19Value)
              else
              begin
                if (pred(EmulFlag29Value)>EmulFlag23Value) then
                  SetTermEmul5(4, EmulFlag23Value, EmulFlag24Value, EmulFlag29Value, EmulFlag24Value, 1, EmulFlag19Value);
              end;
            end;
          end
          else
          begin
            if (EmulFlag34Value<>0) then
            begin
              if (EmulFlag24Value>1) then
                SetTermEmul5(1, EmulFlag23Value, 1, EmulFlag23Value, EmulFlag24Value, 1, EmulFlag19Value)
              else
              begin
                if (EmulFlag23Value>1) then
                  SetTermEmul5(3, 1, EmulFlag24Value, EmulFlag23Value, EmulFlag24Value, 1, EmulFlag19Value);
              end;
            end;
          end;
        end;
        RunTermEmul9(EmulFlag23Value, EmulFlag24Value, EmulFlag27Value, Arg, EmulFlag19Value);
        if (EmulNum5Value=0) then
        begin
          if (EmulFlag31Value<>0) then
          begin
            if (EmulFlag34Value<>0) then
            begin
              if (EmulFlag24Value<EmulFlag30Value) then
                SetTermEmul4(0, 1, EmulFlag19Value)
              else
              begin
                if (EmulFlag32Value<>0) then
                  Idx8 := 1
                else
                  Num8 := 65535;
                if (EmulFlag25Value<=1) then
                begin
                  if ((EmulFlag32Value<>0) and (EmulFlag23Value=EmulFlag29Value)) then
                    SetTermEmul5(3, 1, 1, EmulFlag29Value, EmulFlag30Value, 1, EmulFlag19Value)
                  else
                  begin
                    if ((EmulFlag32Value=0) and (EmulFlag23Value=1)) then
                      SetTermEmul5(4, 1, 1, EmulFlag29Value, EmulFlag30Value, 1, EmulFlag19Value);
                  end;
                end;
                case EmulFlag25Value of
                  0:
                    SetTermEmul4(Idx8, (-255), EmulFlag19Value);
                  1:
                  begin
                    SetTermEmul4(Idx8, 255, EmulFlag19Value);
                    EmulFlag31Value := 0;
                  end;
                  2:
                  begin
                    SetTermEmul4((-1), 255, EmulFlag19Value);
                    EmulFlag31Value := 0;
                    EmulFlag34Value := 0;
                  end;
                end;
              end;
            end
            else
            begin
              if (EmulFlag23Value<EmulFlag29Value) then
                SetTermEmul4(1, 0, EmulFlag19Value)
              else
              begin
                if (EmulFlag32Value<>0) then
                  Idx8 := 1
                else
                  Num8 := 65535;
                if (EmulFlag25Value<=1) then
                begin
                  if ((EmulFlag32Value<>0) and (EmulFlag24Value=EmulFlag30Value)) then
                    SetTermEmul5(1, 1, 1, EmulFlag29Value, EmulFlag30Value, 1, EmulFlag19Value)
                  else
                  begin
                    if ((EmulFlag32Value=0) and (EmulFlag24Value=1)) then
                      SetTermEmul5(2, 1, 1, EmulFlag29Value, EmulFlag30Value, 1, EmulFlag19Value);
                  end;
                end;
                case EmulFlag25Value of
                  0:
                    SetTermEmul4((-255), Idx8, EmulFlag19Value);
                  1:
                  begin
                    SetTermEmul4(255, Idx8, EmulFlag19Value);
                    EmulFlag31Value := 0;
                  end;
                  2:
                  begin
                    SetTermEmul4(255, 1, EmulFlag19Value);
                    EmulFlag31Value := 1;
                    EmulFlag34Value := 1;
                  end;
                end;
              end;
            end;
          end
          else
          begin
            if (EmulFlag34Value<>0) then
            begin
              if (EmulFlag24Value>1) then
                SetTermEmul4(0, (-1), EmulFlag19Value)
              else
              begin
                if (EmulFlag32Value<>0) then
                  Idx8 := 1
                else
                  Num8 := 65535;
                if (EmulFlag25Value<=1) then
                begin
                  if ((EmulFlag32Value<>0) and (EmulFlag23Value=EmulFlag29Value)) then
                    SetTermEmul5(3, 1, 1, EmulFlag29Value, EmulFlag30Value, 1, EmulFlag19Value)
                  else
                  begin
                    if ((EmulFlag32Value=0) and (EmulFlag23Value=1)) then
                      SetTermEmul5(4, 1, 1, EmulFlag29Value, EmulFlag30Value, 1, EmulFlag19Value);
                  end;
                end;
                case EmulFlag25Value of
                  0:
                    SetTermEmul4(Idx8, 255, EmulFlag19Value);
                  1:
                  begin
                    SetTermEmul4(Idx8, (-255), EmulFlag19Value);
                    EmulFlag31Value := 1;
                  end;
                  2:
                  begin
                    SetTermEmul4(1, (-255), EmulFlag19Value);
                    EmulFlag31Value := 1;
                    EmulFlag34Value := 0;
                  end;
                end;
              end;
            end
            else
            begin
              if (EmulFlag23Value>1) then
                SetTermEmul4((-1), 0, EmulFlag19Value)
              else
              begin
                if (EmulFlag32Value<>0) then
                  Idx8 := 1
                else
                  Num8 := 65535;
                if (EmulFlag25Value<=1) then
                begin
                  if ((EmulFlag32Value<>0) and (EmulFlag24Value=EmulFlag30Value)) then
                    SetTermEmul5(1, 1, 1, EmulFlag29Value, EmulFlag30Value, 1, EmulFlag19Value)
                  else
                  begin
                    if ((EmulFlag32Value=0) and (EmulFlag24Value=1)) then
                      SetTermEmul5(2, 1, 1, EmulFlag29Value, EmulFlag30Value, 1, EmulFlag19Value);
                  end;
                end;
                case EmulFlag25Value of
                  0:
                    SetTermEmul4(255, Idx8, EmulFlag19Value);
                  1:
                  begin
                    SetTermEmul4((-255), Idx8, EmulFlag19Value);
                    EmulFlag31Value := 1;
                  end;
                  2:
                  begin
                    SetTermEmul4((-255), (-1), EmulFlag19Value);
                    EmulFlag31Value := 0;
                    EmulFlag34Value := 1;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Call the emulator state. }
procedure RunTermEmul12(Arg: byte);
  { Return the emulator state. }
  function GetTermEmul2(Temp15: byte): TStr2;
  var Temp16: char absolute Temp15;
  begin
    if ((EmulFlag3Value<>0) and (Temp15<32)) then
      GetTermEmul2 := #16+chr((Temp15 or 64))
    else
      GetTermEmul2 := Temp16;
  end;
begin
  case (Arg and 63) of
    1, 2:
      EmulLong3View(#22#1+GetTermEmul2(EmulFlag27Value));
    8:
      EmulLong3View(#22+GetTermEmul2(8)+GetTermEmul2(EmulFlag24Value)+GetTermEmul2(EmulFlag23Value));
    17:
      EmulLong3View2(AvtPrefixValue);
    22:
      EmulLong3View(#22#22+GetTermEmul2(EmulNumValue)+GetTermEmul2(EmulFlag28Value)+GetTermEmul2(EmulFlag20Value)+
  GetTermEmul2(EmulFlag19Value)+GetTermEmul2(EmulFlag22Value)+
  GetTermEmul2(EmulFlag21Value));
    23:
      EmulLong3View(#22#23+GetTermEmul2(EmulNumValue));
    28, 29:
    begin
      if (EmulFlag5Value<>0) then
        EmulLong3View(#22+GetTermEmul2(29))
      else
        EmulLong3View(#22+GetTermEmul2(28));
    end;
    30, 31:
    begin
      if (EmulFlag34Value<>0) then
        EmulLong3View(#22+GetTermEmul2(30))
      else
        EmulLong3View(#22+GetTermEmul2(31));
    end;
    34, 36, 35:
    begin
      case EmulFlag25Value of
        0:
          EmulLong3View(#22'$');
        3:
          EmulLong3View(#22'"');
        2:
          EmulLong3View(#22+GetTermEmul2(15));
        1:
          EmulLong3View(#22'#');
      end;
    end;
    37, 38:
    begin
      if (EmulFlag32Value<>0) then
        EmulLong3View(#22'&')
      else
        EmulLong3View(#22'%');
    end;
    40, 41:
    begin
      if (EmulFlag31Value<>0) then
        EmulLong3View(#22'(')
      else
        EmulLong3View(#22')');
    end;
    58:
      EmulLong3View(#22':0');
    61:
    begin
      if (EmulFlag3Value<>0) then
        EmulLong3View(#22'=C')
      else
        EmulLong3View(#22'=R');
    end;
  end;
end;
{ Install the service routine. }
procedure DispatchTermEmul5(Arg: byte);
begin
  if (Arg>27) then
  begin
    if ((EmulFlag9Value<>0) and ((EmulFlag35Value<>0) and ((UtilFlag5Value<>0) and ((Arg>=128) and ((Arg<=159) and (
  longint(@DispatchTermEmul5)=EmulLong2Count))))))
  then
      RunTermEmul10((Arg - 64))
    else
      DispatchTermEmul4(Arg);
  end
  else
  begin
    case Arg of
      22:
        EmulLong2Ptr := @DispatchTermEmul6;
      12:
      begin
        RunTermEmul8(EmulFlag28Value, 32, EmulFlag19Value);
        EmulFlag27Value := EmulFlag28Value;
        SetTermEmul3(1, 1, EmulFlag19Value);
        EmulFlag33Value := 0;
        exit;
      end;
      25:
      begin
        EmulLong2Ptr := @TermEmulAllocBuffer;
        EmulFlagValue := 2;
      end;
      27:
      begin
        if ((UtilFlag5Value<>0) and (EmulFlag2Value=0)) then
          EmulLong2Ptr := @RunTermEmul10
        else
          EmulLong2Ptr := @RunTermEmul13;
      end;
    else
      DispatchTermEmul4(Arg);
      exit;
    end;
    EmulFlag12Value := Arg;
  end;
end;
{ Install the service routine. }
procedure DispatchTermEmul6(Arg: byte);
begin
  EmulLong2Ptr := @DispatchTermEmul5;
  EmulFlag13Value := Arg;
  if (not (Arg in [22..23, 25])) then
    EmulFlag33Value := 0;
  case Arg of
    1:
    begin
      EmulFlagValue := 1;
      EmulLong2Ptr := @TermEmulAllocBuffer;
    end;
    8:
    begin
      EmulFlagValue := 2;
      EmulLong2Ptr := @TermEmulAllocBuffer;
    end;
    2:
      EmulFlag27Value := (EmulFlag27Value or 128);
    5:
      SetTermEmul4((-1), 0, EmulFlag19Value);
    6:
      SetTermEmul4(1, 0, EmulFlag19Value);
    3:
      SetTermEmul4(0, (-1), EmulFlag19Value);
    4:
      SetTermEmul4(0, 1, EmulFlag19Value);
    10, 11:
    begin
      EmulFlagValue := 5;
      EmulLong2Ptr := @TermEmulAllocBuffer;
      if (Arg=10) then
        EmulNum4Value := 1
      else
        EmulNum4Value := 2;
    end;
    12, 19:
    begin
      EmulFlagValue := 3;
      EmulLong2Ptr := @TermEmulAllocBuffer;
    end;
    9:
      EmulFlag33Value := 1;
    13:
    begin
      EmulFlagValue := 4;
      EmulLong2Ptr := @TermEmulAllocBuffer;
    end;
    7:
      RunTermEmul3(EmulFlag19Value);
    14:
      RunTermEmul4(EmulFlag19Value);
    22:
    begin
      EmulFlagValue := 6;
      EmulLong2Ptr := @TermEmulAllocBuffer;
    end;
    23:
    begin
      EmulFlagValue := 1;
      EmulLong2Ptr := @TermEmulAllocBuffer;
    end;
    45:
      RunTermEmul5(EmulFlag19Value);
    43:
      RunTermEmul6(EmulFlag19Value);
    46:
    begin
      EmulFlag34Flag := (EmulFlag34Value=0);
      RunTermEmul5(EmulFlag19Value);
      EmulFlag34Flag := (EmulFlag34Value=0);
    end;
    44:
    begin
      EmulFlag34Flag := (EmulFlag34Value=0);
      RunTermEmul6(EmulFlag19Value);
      EmulFlag34Flag := (EmulFlag34Value=0);
    end;
    62, 60:
    begin
      EmulFlagValue := 5;
      EmulLong2Ptr := @TermEmulAllocBuffer;
      if (Arg=60) then
        EmulNum4Value := 3
      else
        EmulNum4Value := 4;
    end;
    18:
    begin
      EmulFlagValue := 0;
      if (EmulFlag8Value<>2) then
        ProcessTermEmul2(DialFlag3Value, DialFlag2Value);
    end;
    34:
      EmulFlag25Value := 3;
    35:
      EmulFlag25Value := 1;
    36:
      EmulFlag25Value := 0;
    37:
      EmulFlag32Value := 0;
    38:
      EmulFlag32Value := 1;
    40:
      EmulFlag31Value := 1;
    41:
      EmulFlag31Value := 0;
    30:
      EmulFlag34Value := 1;
    31:
      EmulFlag34Value := 0;
    15:
      EmulFlag25Value := 2;
    17, 20:
    begin
      EmulFlagValue := 1;
      EmulLong2Ptr := @TermEmulAllocBuffer;
    end;
    33:
    begin
      EmulFlagValue := 4;
      EmulLong2Ptr := @TermEmulAllocBuffer;
    end;
    63, 21:
    begin
      EmulFlagValue := 2;
      EmulLong2Ptr := @TermEmulAllocBuffer;
    end;
    48, 49, 58, 61, 47, 42, 39:
    begin
      EmulFlagValue := 1;
      EmulLong2Ptr := @TermEmulAllocBuffer;
    end;
    25:
    begin
      EmulFlagValue := 255;
      EmulLong2Ptr := @TermEmulAllocBuffer;
    end;
    24:
      EmulLong4View;
    28:
    begin
      EmulFlag5Value := 0;
      EmulFlag12Value := 0;
      EmulLong2Ptr := @DispatchTermEmul;
    end;
  end;
end;
{ Allocate the work area. }
procedure TermEmulAllocBuffer(Arg: byte);
var Val21: byte;
  Temp17: char absolute Val21;
  Val22: byte;
  Temp18: char absolute Val22;
  Idx2: integer;
  Val29: byte absolute Idx2;
  Idx9: integer;
  Val31: byte absolute Idx9;
  Temp13: char absolute Arg;
begin
  if (EmulFlag12Value=22) then
  begin
    case EmulFlag13Value of
      1:
      begin
        EmulFlag27Value := (Arg and 127);
        EmulFlagValue := 0;
      end;
      8:
      begin
        if (EmulFlagValue=1) then
          SetTermEmul3(Arg, EmulFlag14Value, EmulFlag19Value)
        else
          EmulFlag11Buffer[(5 - EmulFlagValue)] := Arg;
        dec(EmulFlagValue);
      end;
      10, 11, 60, 62:
      begin
        if (EmulFlagValue>1) then
        begin
          EmulFlag11Buffer[(8 - EmulFlagValue)] := Arg;
          dec(EmulFlagValue);
        end
        else
        begin
          SetTermEmul5(EmulNum4Value, EmulFlag16Value, EmulFlag15Value, Arg, EmulFlag17Value, EmulFlag14Value,
  EmulFlag19Value);
          EmulFlagValue := 0;
        end;
      end;
      12:
      begin
        if (EmulFlagValue>1) then
        begin
          EmulFlag11Buffer[(6 - EmulFlagValue)] := Arg;
          dec(EmulFlagValue);
        end
        else
        begin
          SetTermEmul6(EmulFlag23Value, EmulFlag24Value, ((EmulFlag23Value + Arg) - 1), ((EmulFlag24Value +
  EmulFlag15Value) - 1), EmulFlag14Value, 32, EmulFlag19Value);
          EmulFlag27Value := EmulFlag14Value;
          EmulFlagValue := 0;
        end;
      end;
      13:
      begin
        if (EmulFlagValue>1) then
        begin
          EmulFlag11Buffer[(7 - EmulFlagValue)] := Arg;
          dec(EmulFlagValue);
        end
        else
        begin
          SetTermEmul6(EmulFlag23Value, EmulFlag24Value, ((EmulFlag23Value + Arg) - 1), ((EmulFlag24Value +
  EmulFlag16Value) - 1), EmulFlag14Value, EmulFlag15Value, EmulFlag19Value);
          EmulFlag27Value := EmulFlag14Value;
          EmulFlagValue := 0;
        end;
      end;
      17:
      begin
        RunTermEmul12(Arg);
        EmulFlagValue := 0;
      end;
      19:
      begin
        if (EmulFlagValue>1) then
        begin
          EmulFlag11Buffer[(6 - EmulFlagValue)] := Arg;
          dec(EmulFlagValue);
        end
        else
        begin
          if ((SetuFlagValue and 2)=2) then
            RunSoundQ(EmulFlag14Value, EmulFlag15Value, Arg);
          EmulFlagValue := 0;
        end;
      end;
      20:
      begin
        RunTermEmul2(EmulFlag23Value, EmulFlag24Value, EmulFlag23Value, EmulFlag24Value, Arg, EmulFlag19Value);
        EmulFlagValue := 0;
      end;
      21:
      begin
        if (EmulFlagValue>1) then
        begin
          EmulFlag11Buffer[(5 - EmulFlagValue)] := Arg;
          dec(EmulFlagValue);
        end
        else
        begin
          RunTermEmul(Arg, PDataView(EmulLongPtr)^.Buf4[EmulFlag14Value].f);
          EmulFlagValue := 0;
        end;
      end;
      22:
      begin
        if (EmulFlagValue>1) then
        begin
          EmulFlag11Buffer[(9 - EmulFlagValue)] := Arg;
          dec(EmulFlagValue);
        end
        else
        begin
          if (EmulFlag14Value>0) then
          begin
            with PDataView(EmulLongPtr)^.Buf5[EmulFlag14Value].f do
            begin
              if (EmulFlag14Value=EmulNumValue) then
              begin
                Idx2 := (((EmulFlag19Value + EmulFlag23Value) - 1) - EmulFlag17Value);
                Idx9 := (((EmulFlag20Value + EmulFlag24Value) - 1) - EmulFlag16Value);
                if (Idx2<1) then
                  Idx2 := 1;
                if (Idx9<1) then
                  Idx9 := 1;
                if ((Arg - EmulFlag17Value)<Idx2) then
                  Idx2 := (Arg - EmulFlag17Value);
                if ((Arg - EmulFlag16Value)<Idx9) then
                  Idx9 := (Arg - EmulFlag16Value);
                SetTermEmul2(Val29, Val31, ItemValue21);
              end
              else
                SetTermEmul2(1, 1, ItemValue21);
              ItemValue21 := EmulFlag17Value;
              ItemValue22 := EmulFlag16Value;
              ItemValue23 := Arg;
              ItemValue24 := EmulNum4Value;
              ItemValue26 := EmulFlag15Value;
              ItemValue25 := ItemValue26;
            end;
            if (EmulFlag14Value=EmulNumValue) then
              SetTermEmul7(EmulNumValue, EmulFlag19Value);
          end;
          EmulFlagValue := 0;
        end;
      end;
      23:
      begin
        SetTermEmul8(EmulFlag19Value);
        SetTermEmul7(Arg, EmulFlag19Value);
        EmulFlagValue := 0;
      end;
      33:
      begin
        if (EmulFlagValue>1) then
        begin
          EmulFlag11Buffer[(7 - EmulFlagValue)] := Arg;
          dec(EmulFlagValue);
        end
        else
        begin
          UtilLong2View(Arg, EmulFlag16Value, EmulFlag15Value, EmulFlag14Value);
          EmulFlagValue := 0;
        end;
      end;
      39:
      begin
        case Arg of
          1:
            EmulFlag26Value := 4;
          2:
            EmulFlag26Value := 12;
          3:
            EmulFlag26Value := 8;
        end;
        EmulFlagValue := 0;
      end;
      42:
      begin
        if (Arg=0) then
          UtilLong8View((-29536))
        else
          UtilLong8View(Arg);
        EmulFlagValue := 0;
      end;
      47:
      begin
        case Arg of
          91:
            EmulNum5Value := 1;
          93:
            EmulNum5Value := 0;
        end;
        EmulFlagValue := 0;
      end;
      48:
      begin
        RunTermEmul7(Arg, EmulFlag19Value);
        EmulFlagValue := 0;
      end;
      49:
      begin
        EmulFlag31Flag := (EmulFlag31Value=0);
        RunTermEmul7(Arg, EmulFlag19Value);
        EmulFlag31Flag := (EmulFlag31Value=0);
        EmulFlagValue := 0;
      end;
      58:
      begin
        EmulLong3View(#22':0');
        EmulFlagValue := 0;
      end;
      61:
      begin
        Arg := (Arg and 31);
        case Arg of
          18:
            EmulFlag3Value := 0;
          3:
            EmulFlag3Value := 1;
        end;
        EmulFlagValue := 0;
      end;
      63:
      begin
        if (EmulFlagValue>1) then
        begin
          EmulFlag14Value := Arg;
          dec(EmulFlagValue);
        end
        else
        begin
          UtilLong6View(Arg, EmulFlag14Value, Val21, Val22);
          EmulLong3View(#22'!'+EmulFlag14Ch+Temp13+Temp17+Temp18);
          EmulFlagValue := 0;
        end;
      end;
      25:
      begin
        EmulFlag14Value := Arg;
        EmulFlagValue := Arg;
        inc(EmulFlag2Value);
        if (EmulFlag2Value>6) then
        begin
          if (EmulFlagValue>0) then
          begin
            dec(EmulFlagValue);
            DispatchTermEmul8(Arg);
          end
          else
            EmulLong2Ptr := @DispatchTermEmul5;
        end
        else
        begin
          if (Arg>0) then
          begin
            EmulLong2Ptr := @TermEmulFreeBuffer;
            EmulFlag18Value := Arg;
            getmem(EmulBuf4Buffer2[EmulFlag2Value], EmulFlag18Value);   { Allocate the work area. }
            if (EmulBuf4Buffer[EmulFlag2Value]=0) then
            begin
              writeln('PAVT120: GetMem Failure.');
              EmulLong2Ptr := @DispatchTermEmul5;
              EmulFlagValue := 0;
            end;
          end;
        end;
        exit;
      end;
    end;
  end
  else
  begin
    if (EmulFlag12Value=25) then
    begin
      if (EmulFlagValue=1) then
      begin
        for EmulFlag14Value := Arg downto 1 do
          DispatchTermEmul4(EmulFlag13Value);
      end
      else
        EmulFlag13Value := Arg;
      dec(EmulFlagValue);
    end;
  end;
  if (EmulFlagValue=0) then
    EmulLong2Ptr := @DispatchTermEmul5;
end;
{ Return the work area to the heap. }
procedure TermEmulFreeBuffer(Arg: byte);
var Val21: byte;
  Val22: byte;
  Val28: byte;
  Val29: byte;
  Val32: byte;
begin
  if (EmulFlagValue>=1) then
  begin
    dec(EmulFlagValue);
    PDataView(EmulBuf4Buffer2[EmulFlag2Value])^.Buf6[(EmulFlag14Value - EmulFlagValue)] := Arg;
  end
  else
  begin
    EmulLong2Ptr := @DispatchTermEmul5;
    Val22 := EmulFlag14Value;
    Val21 := EmulFlag2Value;
    Val32 := EmulFlag3Value;
    EmulFlag3Value := 0;
    for Val29 := 1 to Arg do
    begin
      for Val28 := 1 to Val22 do
        DispatchTermEmul8(PDataView(EmulBuf4Buffer2[Val21])^.Buf6[Val28]);
    end;
    freemem(EmulBuf4Buffer2[EmulFlag2Value], EmulFlag18Value);
    dec(EmulFlag2Value);
    EmulLong2Ptr := @DispatchTermEmul5;
    EmulFlag3Value := Val32;
  end;
end;
{ Call the emulator state. }
procedure RunTermEmul13(Arg: byte);
var Temp13: char absolute Arg;
  { Install the service routine. }
  procedure DispatchTermEmul7(Temp15: TStr3);
  var Val33: byte;
    Temp19: TDataView absolute Temp15;
  begin
    DispatchTermEmul4(27);
    for Val33 := 1 to Temp19.Val2 do
      DispatchTermEmul4(Temp19.Buf7[Val33]);
  end;
begin
  case EmulNum3Value of
    0:
    begin
      if (Arg<>91) then
      begin
        EmulLong2Ptr := @DispatchTermEmul5;
        DispatchTermEmul7(Temp13);
        EmulNum3Value := 0;
        exit;
      end;
    end;
    91:
    begin
      if (Arg<>50) then
      begin
        EmulLong2Ptr := @DispatchTermEmul5;
        DispatchTermEmul7('['+Temp13);
        EmulNum3Value := 0;
        exit;
      end;
    end;
    50:
    begin
      if (Arg<>74) then
        DispatchTermEmul7('[2'+Temp13)
      else
        RunTermEmul8(EmulFlag27Value, 32, EmulFlag19Value);
      EmulLong2Ptr := @DispatchTermEmul5;
      EmulNum3Value := 0;
      exit;
    end;
  end;
  EmulNum3Value := Arg;
end;
{ Install the service routine. }
procedure DispatchTermEmul8(Arg: byte);
begin
  if (EmulFlag5Value<>0) then
  begin
    if (EmulFlag3Value<>0) then
    begin
      if (Arg<>16) then
      begin
        if (EmulFlag4Value<>0) then
        begin
          Arg := (Arg and 63);
          EmulFlag4Value := 0;
        end;
      end
      else
      begin
        EmulFlag4Value := 1;
        exit;
      end;
    end;
    EmulLong2View(Arg);
  end
  else
  begin
    case EmulFlagValue of
      0:
      begin
        if (Arg<>22) then
          EmulLong2View(Arg)
        else
          EmulFlagValue := 2;
      end;
      2:
      begin
        case Arg of
          17:
            EmulFlagValue := 1;
          29:
          begin
            EmulFlag5Value := 1;
            EmulFlagValue := 0;
            EmulLong2Ptr := @DispatchTermEmul5;
          end;
        else
          EmulLong2View(22);
          EmulLong2View(Arg);
          EmulFlagValue := 0;
        end;
      end;
      1:
      begin
        RunTermEmul12(Arg);
        EmulFlagValue := 0;
      end;
    end;
  end;
end;
{ Install the service routine. }
procedure SetTermEmul9;
begin
  UtilFlag5Value := 0;
  EmulFlag5Value := 0;
  EmulLong2Ptr := @DispatchTermEmul;
  EmulFlag8Value := 1;
end;
{ Set the emulator state. }
procedure SetTermEmul10(Arg: byte);
begin
  AvtReplyValue := 48;
  EmulFlag3Value := 0;
  UtilFlag5Value := Arg;
  UtilFlag4Value := 0;
  with PVariant(EmulLongPtr)^ do
  begin
    ItemValue28 := 3;
    ItemValue29 := 3;
    ItemValue27 := 0;
  end;
  SetTermEmul7(0, EmulFlag19Value);
  EmulFlag8Value := 2;
end;
{ Set the emulator state. }
procedure SetTermEmul11(Arg: byte);
begin
  with PVariant2(EmulLongPtr)^ do
  begin
    ItemValue30 := Arg;
    ItemValue31 := Arg;
  end;
  SetTermEmul7(0, EmulFlag19Value);
end;
{ Set the emulator state. }
procedure SetTermEmul12(Arg2: byte; Arg: byte);
begin
  with PVariant3(EmulLongPtr)^ do
  begin
    ItemValue32 := Arg2;
    ItemValue33 := Arg;
  end;
  SetTermEmul7(0, EmulFlag19Value);
end;
{ Allocate the work area. }
procedure TermEmulAllocBuffer2;
begin
  if ((maxavail - 8)<4) then
  begin
    writeln('Out of mem.');
    runerror(203);
  end;
  getmem(EmulLongPtr, 2560);
  if (EmulLongCount=0) then
  begin
    writeln('Out of mem.');
    runerror(203);
  end;
  ProcessTermEmul2(DialFlag3Value, DialFlag2Value);
end;
end.
