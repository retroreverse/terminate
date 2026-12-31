{ File and resource handling. }
{$G+,A+}
unit ClosRes6;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti32, AsynPro9, AsynPro7, FaxData, AsynPr11, StriHelp;
type
  TItems = array[0..64999] of Byte;
  TFields = record x: array[1..1] of Byte; v: Byte end;
  TView = record case Byte of 0: (Filler: array[1..44] of Byte; FieldValue: Byte) end;
  PFields = ^TView;
  TView2 = record case Byte of 0: (FieldValue2: Byte);
    1: (FieldPtr: Pointer);
    2: (Filler2: array[1..10] of Byte; FieldWord: Word);
    3: (Filler3: array[1..12] of Byte; FieldWord2: Word);
    4: (Filler4: array[1..18] of Byte; FieldPtr2: Pointer);
    5: (Filler5: array[1..2345] of Byte; FieldValue3: Byte) end;
  PFields2 = ^TView2;
  PByte = ^Byte;
  TView3 = record case Byte of 0: (FieldIndex: Integer);
    1: (FieldWord3: Word);
    2: (Filler2: array[1..6] of Byte; FieldWord4: Word);
    3: (Filler3: array[1..14] of Byte; FieldWord5: Word) end;
  TView4 = record case Byte of 0: (Filler: Byte) end;
  PFields3 = ^TView4;
  TView5 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler6: array[1..22] of Byte; FieldValue4: Byte);
    2: (Filler2: array[1..22] of Byte; FieldData: TView3) end;
  PFields4 = ^TView5;
  TView6 = record case Byte of 0: (FieldWord3: Word);
    1: (Filler6: array[1..2] of Byte; FieldWord6: Word);
    2: (Filler2: array[1..4] of Byte; FieldWord7: Word);
    3: (Filler3: array[1..6] of Byte; FieldValue5: Byte);
    4: (Filler4: array[1..7] of Byte; FieldValue6: Byte) end;
  TView7 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler6: array[1..22] of Byte; FieldValue4: Byte);
    2: (Filler2: array[1..22] of Byte; FieldData2: TView6) end;
  PFields5 = ^TView7;
  TView8 = record case Byte of 0: (FieldWord3: Word);
    1: (Filler6: array[1..2] of Byte; FieldWord6: Word);
    2: (Filler2: array[1..6] of Byte; FieldValue5: Byte) end;
  TView9 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler6: array[1..22] of Byte; FieldValue4: Byte);
    2: (Filler2: array[1..22] of Byte; FieldData3: TView8) end;
  PFields6 = ^TView9;
  TView10 = record case Byte of 0: (FieldWord3: Word);
    1: (Filler6: array[1..2] of Byte; FieldWord6: Word);
    2: (Filler2: array[1..4] of Byte; FieldWord7: Word);
    3: (Filler3: array[1..6] of Byte; FieldValue5: Byte) end;
  TView11 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler6: array[1..22] of Byte; FieldValue4: Byte);
    2: (Filler2: array[1..22] of Byte; FieldData4: TView10) end;
  PFields7 = ^TView11;
  TView12 = record case Byte of 0: (FieldIndex: Integer);
    1: (FieldWord3: Word);
    2: (Filler2: array[1..6] of Byte; FieldValue5: Byte);
    3: (Filler3: array[1..7] of Byte; FieldValue6: Byte) end;
  TView13 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler6: array[1..22] of Byte; FieldValue4: Byte);
    2: (Filler2: array[1..22] of Byte; FieldData5: TView12) end;
  PFields8 = ^TView13;
  TView14 = record case Byte of 0: (FieldWord3: Word);
    1: (Filler6: array[1..6] of Byte; FieldWord4: Word);
    2: (Filler2: array[1..14] of Byte; FieldWord5: Word) end;
  TView15 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler6: array[1..22] of Byte; FieldValue4: Byte);
    2: (Filler2: array[1..22] of Byte; FieldData6: TView14) end;
  PFields9 = ^TView15;
  TView16 = record case Byte of 0: (FieldWord3: Word);
    1: (Filler6: array[1..2] of Byte; FieldWord6: Word);
    2: (Filler2: array[1..4] of Byte; FieldWord7: Word);
    3: (Filler3: array[1..6] of Byte; FieldWord4: Word);
    4: (Filler4: array[1..14] of Byte; FieldWord5: Word) end;
  TView17 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler6: array[1..22] of Byte; FieldValue4: Byte);
    2: (Filler2: array[1..22] of Byte; FieldData7: TView16) end;
  PFields10 = ^TView17;
  TView18 = record case Byte of 0: (Filler: array[1..1185] of Byte; FieldValue7: Byte) end;
  PFields11 = ^TView18;
  TView19 = record case Byte of 0: (FieldPtr: Pointer) end;
  PFields12 = ^TView19;
  TItems2 = array[0..16249] of Longint;
  TFields2 = record x: array[1..2] of Byte; v: Word end;
  TView20 = record case Byte of 0: (FieldValue8: Byte);
    1: (Filler6: array[1..1] of Byte; FieldValue9: Byte);
    2: (Filler2: array[1..2] of Byte; FieldWord6: Word);
    3: (Filler3: array[1..4] of Byte; FieldWord7: Word);
    4: (Filler4: array[1..6] of Byte; FieldValue5: Byte);
    5: (Filler5: array[1..38] of Byte; FieldValue10: Byte);
    6: (Filler7: array[1..118] of Byte; FieldValue11: Byte);
    7: (Filler8: array[1..230] of Byte; FieldValue12: Byte);
    8: (Filler9: array[1..254] of Byte; FieldValue13: Byte) end;
  TView21 = record case Byte of 0: (FieldValue8: Byte);
    1: (Filler6: array[1..1] of Byte; FieldValue9: Byte);
    2: (Filler2: array[1..4] of Byte; FieldWord7: Word);
    3: (Filler3: array[1..6] of Byte; FieldWord4: Word);
    4: (Filler4: array[1..8] of Byte; FieldWord8: Word);
    5: (Filler5: array[1..12] of Byte; FieldValue14: Byte);
    6: (Filler7: array[1..239] of Byte; FieldValue15: Byte);
    7: (Filler8: array[1..271] of Byte; FieldValue16: Byte);
    8: (Filler9: array[1..303] of Byte; FieldValue17: Byte) end;
  PFields13 = ^TView21;
  TView22 = record case Byte of 0: (Filler: array[1..10] of Byte; FieldWord9: Word);
    1: (Filler6: array[1..137] of Byte; FieldValue18: Byte) end;
  PFields14 = ^TView22;
  TFields3 = record x: array[1..10] of Byte; v: Word end;
  PFields15 = ^TFields3;
  PFields16 = ^TItems;
  TView23 = record case Byte of 0: (Filler: array[1..10] of Byte; FieldWord10: Word);
    1: (Filler6: array[1..909] of Byte; FieldValue19: Byte);
    2: (Filler2: array[1..910] of Byte; FieldValue20: Byte);
    3: (Filler3: array[1..1185] of Byte; FieldValue7: Byte) end;
  PFields17 = ^TView23;
  TView24 = record case Byte of 0: (FieldValue2: Byte);
    1: (FieldPtr: Pointer);
    2: (Filler2: array[1..22] of Byte; FieldValue4: Byte);
    3: (Filler3: array[1..22] of Byte; FieldData6: TView14);
    4: (Filler4: array[1..43] of Byte; FieldValue21: Byte);
    5: (Filler5: array[1..43] of Byte; FieldData8: TView20);
    6: (Filler7: array[1..2345] of Byte; FieldValue3: Byte);
    7: (Filler8: array[1..2346] of Byte; FieldValue22: Byte) end;
  PFields18 = ^TView24;
  TView25 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler6: array[1..18] of Byte; FieldCount: Longint) end;
  PFields19 = ^TView25;
  TView26 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler6: array[1..18] of Byte; FieldCount: Longint);
    2: (Filler2: array[1..18] of Byte; FieldData9: TCallBack32) end;
  PFields20 = ^TView26;
  TView27 = record case Byte of 0: (Filler: array[1..10] of Byte; FieldWord10: Word);
    1: (Filler6: array[1..66] of Byte; FieldValue23: Byte) end;
  PFields21 = ^TView27;
  TView28 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler6: array[1..6] of Byte; FieldWord11: Word);
    2: (Filler2: array[1..8] of Byte; FieldWord12: Word);
    3: (Filler3: array[1..14] of Byte; FieldCount2: Longint) end;
  PFields22 = ^TView28;
  TView29 = record case Byte of 0: (Filler: array[1..10] of Byte; FieldWord10: Word);
    1: (Filler6: array[1..14] of Byte; FieldWord13: Word);
    2: (Filler2: array[1..66] of Byte; FieldValue23: Byte);
    3: (Filler3: array[1..188] of Byte; FieldValue24: Byte);
    4: (Filler4: array[1..188] of Byte; FieldText: String);
    5: (Filler5: array[1..268] of Byte; FieldValue25: Byte);
    6: (Filler7: array[1..268] of Byte; FieldText2: String);
    7: (Filler8: array[1..348] of Byte; FieldValue26: Byte);
    8: (Filler9: array[1..348] of Byte; FieldText3: String);
    9: (Filler10: array[1..389] of Byte; FieldValue27: Byte);
    10: (Filler11: array[1..389] of Byte; FieldData10: TByteArray8);
    11: (Filler12: array[1..653] of Byte; FieldText4: String) end;
  PFields23 = ^TView29;
  TView30 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler6: array[1..5] of Byte; FieldValue28: Byte);
    2: (Filler2: array[1..6] of Byte; FieldWord11: Word);
    3: (Filler3: array[1..8] of Byte; FieldWord12: Word);
    4: (Filler4: array[1..10] of Byte; FieldWord: Word);
    5: (Filler5: array[1..12] of Byte; FieldWord2: Word);
    6: (Filler7: array[1..14] of Byte; FieldCount2: Longint);
    7: (Filler8: array[1..42] of Byte; FieldValue29: Byte);
    8: (Filler9: array[1..2425] of Byte; FieldValue30: Byte);
    9: (Filler10: array[1..2425] of Byte; FieldData11: TByteArray8) end;
  PFields24 = ^TView30;
  TView31 = record case Byte of 0: (Filler: array[1..14] of Byte; FieldWord13: Word);
    1: (Filler6: array[1..389] of Byte; FieldValue27: Byte) end;
  PFields25 = ^TView31;
  TView32 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler6: array[1..12] of Byte; FieldWord2: Word);
    2: (Filler2: array[1..42] of Byte; FieldValue29: Byte) end;
  PFields26 = ^TView32;
  TView33 = record case Byte of 0: (Filler: array[1..10] of Byte; FieldWord10: Word);
    1: (Filler6: array[1..14] of Byte; FieldWord13: Word);
    2: (Filler2: array[1..66] of Byte; FieldValue23: Byte);
    3: (Filler3: array[1..188] of Byte; FieldText: String);
    4: (Filler4: array[1..188] of Byte; FieldData12: TStr79);
    5: (Filler5: array[1..389] of Byte; FieldValue27: Byte);
    6: (Filler7: array[1..389] of Byte; FieldData10: TByteArray8) end;
  PFields27 = ^TView33;
  TView34 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler6: array[1..4] of Byte; FieldValue31: Byte);
    2: (Filler2: array[1..5] of Byte; FieldFlag: Boolean);
    3: (Filler3: array[1..5] of Byte; FieldValue28: Byte);
    4: (Filler4: array[1..6] of Byte; FieldWord11: Word);
    5: (Filler5: array[1..8] of Byte; FieldWord12: Word);
    6: (Filler7: array[1..12] of Byte; FieldWord2: Word);
    7: (Filler8: array[1..14] of Byte; FieldCount2: Longint);
    8: (Filler9: array[1..42] of Byte; FieldValue29: Byte);
    9: (Filler10: array[1..2425] of Byte; FieldValue30: Byte);
    10: (Filler11: array[1..2425] of Byte; FieldData11: TByteArray8) end;
  PFields28 = ^TView34;
  TFields4 = record x: array[1..5] of Byte; v: Longint end;
  TFields5 = record x: array[1..11] of Byte; v: Word end;
  TFields6 = record x: array[1..129] of Byte; v: Word end;
var
  LineEndValue: Byte absolute LineEnd;
function GetClosRes6(var Arg): Byte;
procedure ClearClosRes6(var Arg2; Arg: Byte);
procedure UpdateClosRes6(var Arg);
function ClosRes6GetClosRes6: Byte;
procedure ClosRes6UpdateClosRes6(var Arg3; Arg: TStr20);
procedure ClosRes6UpdateClosRes62(var Arg);
procedure ClosRes6UpdateClosRes63(Arg4: Pointer; Arg3: TStr79; var Arg);
procedure ClosRes6UpdateClosRes64(Arg5: Pointer; Arg4: Byte; Arg6: Byte; Arg3: Word; var Arg);
procedure ClosRes6UpdateClosRes65(Arg6: Pointer; Arg3: Byte; var Arg);
procedure ClosRes6UpdateClosRes66(Arg6: Pointer; Arg3: Word; Arg2: Word; Arg: Byte);
procedure ClosRes6UpdateClosRes67(Arg6: Pointer; var Arg2; Arg: Byte);
procedure ClosRes6UpdateClosRes68(Arg3: Pointer; var Arg);
procedure ClosRes6UpdateClosRes69(Arg4: Pointer; Arg6: Word; Arg3: Word; Arg: TStr79);
procedure ClosRes6UpdateClosRes610(Arg7: Pointer; Arg8: Word; Arg9: Byte; Arg10: Longint; Arg11: String; Arg12: TStr79;
  Arg4: String; Arg3: TStr79; var Arg);
procedure ClosRes6UpdateClosRes611(Arg3: Pointer; Arg: Pointer);
procedure ClosRes6UpdateClosRes612(Arg13: Pointer; var Arg8; var Arg14; var Arg15; var Arg16; var Arg5; var Arg6; var
  Arg2; Arg: Word);
function ClosRes6GetClosRes62(Arg: Pointer): Byte;
procedure ClosRes6UpdateClosRes613(Arg11: Pointer; var Arg12; var Arg4; var Arg3; var Arg);
function ClosRes6GetClosRes63(Arg: Pointer): Byte;
procedure ClosRes6UpdateClosRes614(Arg: Pointer);
procedure ClosRes6UpdateClosRes615(Arg: Longint);
function ClosRes6GetClosRes64(Arg: Pointer): Byte;
implementation

{$F+}
function GetClosRes6(var Arg): Byte;
var
  Temp: Byte;
begin
  Temp := 0;
  while (Temp < 255) and (TItems(Arg)[Temp + 1] <> 0) do
  begin
    Inc(Temp);
  end;
  GetClosRes6 := Temp;
end;

{$F+}
procedure ClearClosRes6(var Arg2; Arg: Byte);
begin
  FillChar(Byte(Arg2), 20, 0);                                        { Initialise the work area. }
  Byte(Arg2) := Arg;
end;

{$F+}
procedure UpdateClosRes6(var Arg);
begin
  TFields(Arg).v := 203;
  ClosArea81 := Byte(Arg);
  Intr(47, Registers(TByteArray20(Arg)));
  ClosArea82 := Word(Arg);
end;

{$F+}
function ClosRes6GetClosRes6: Byte;
var
  Temp2: TByteArray21;
  Value: Byte absolute Temp2;
begin
  ClearClosRes6(Value, 0);
  UpdateClosRes6(Value);
  ClosRes6GetClosRes6 := Ord(Value = 255);
end;

{$F+}
procedure ClosRes6UpdateClosRes6(var Arg3; Arg: TStr20);
begin
  if ClosRes6GetClosRes6 = 0 then
  begin
    UpdateAsynPro9(9804);
  end
  else if GetAsynPr11(Byte(Arg3), 2433) = 0 then
  begin
    UpdateAsynPro9(8);
  end
  else
  begin
    with PFields2(Pointer(Arg3))^ do
    begin
      FaxDataSetStatus(FieldValue2, Arg);
      if AsynPro9GetAsynPro95 <> 0 then
      begin
        UpdateAsynPr11(Byte(Arg3), 2433);
      end
      else
      begin
        with PFields(FieldPtr)^ do
        begin
          FieldWord2 := ClosArea29;
          FieldValue := 5;
        end;
        FieldWord := 1;
        FieldValue3 := 0;
        FieldPtr2 := nil;
      end;
    end;
  end;
end;

{$F+}
procedure ClosRes6UpdateClosRes62(var Arg);
var
  Temp3: TByteArray4;
begin
  FaxDataUpdateFaxData14(PByte(Pointer(Arg))^);
  UpdateAsynPr11(Byte(Arg), 2433);
end;

{$F+}
procedure ClosRes6UpdateClosRes63(Arg4: Pointer; Arg3: TStr79; var Arg);
var
  Temp4: TByteArray82;
  Value2: Byte absolute Temp4;
  Temp5: TItems absolute Temp4;
  Temp6: TFields absolute Arg3;
  Value3: Byte absolute Arg3;
begin
  with PFields4(Arg4)^ do
  begin
    with PFields3(FieldPtr)^ do
    begin
      ClearClosRes6(FieldValue4, 1);
      Move(Temp6.v, Value2, Value3);                                  { Copy the data to the destination. }
      Temp5[Value3] := 0;
      with FieldData do
      begin
        FieldWord5 := SSeg;
        FieldWord4 := Ofs(Value2);
        UpdateClosRes6(FieldValue4);
        if FieldIndex > 0 then
        begin
          UpdateAsynPro9(0);
          Word(Arg) := FieldWord3;
        end
        else
        begin
          Word(Arg) := 0;
          UpdateAsynPro9(Word(-FieldWord3));
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ClosRes6UpdateClosRes64(Arg5: Pointer; Arg4: Byte; Arg6: Byte; Arg3: Word; var Arg);
begin
  with PFields5(Arg5)^ do
  begin
    with PFields3(FieldPtr)^ do
    begin
      with FieldData2 do
      begin
        ClearClosRes6(FieldValue4, 5);
        FieldWord7 := Arg3;
        FieldValue6 := Arg6;
        FieldValue5 := Arg4;
        UpdateClosRes6(FieldValue4);
        if FieldWord3 = 0 then
        begin
          UpdateAsynPro9(0);
          Word(Arg) := FieldWord6;
        end
        else
        begin
          UpdateAsynPro9(Word(-FieldWord3));
          Word(Arg) := 0;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ClosRes6UpdateClosRes65(Arg6: Pointer; Arg3: Byte; var Arg);
begin
  with PFields6(Arg6)^ do
  begin
    with PFields3(FieldPtr)^ do
    begin
      with FieldData3 do
      begin
        ClearClosRes6(FieldValue4, 6);
        FieldValue5 := Arg3;
        UpdateClosRes6(FieldValue4);
        if FieldWord3 = 0 then
        begin
          UpdateAsynPro9(0);
          Word(Arg) := FieldWord6;
        end
        else
        begin
          UpdateAsynPro9(Word(-FieldWord3));
          Word(Arg) := 0;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ClosRes6UpdateClosRes66(Arg6: Pointer; Arg3: Word; Arg2: Word; Arg: Byte);
begin
  with PFields7(Arg6)^ do
  begin
    with PFields3(FieldPtr)^ do
    begin
      with FieldData4 do
      begin
        ClearClosRes6(FieldValue4, 8);
        FieldWord6 := Arg3;
        FieldWord7 := Arg2;
        FieldValue5 := Arg;
        UpdateClosRes6(FieldValue4);
        if FieldWord3 = 0 then
        begin
          UpdateAsynPro9(0);
        end
        else
        begin
          UpdateAsynPro9(Word(-FieldWord3));
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ClosRes6UpdateClosRes67(Arg6: Pointer; var Arg2; Arg: Byte);
begin
  with PFields8(Arg6)^ do
  begin
    with PFields3(FieldPtr)^ do
    begin
      with FieldData5 do
      begin
        ClearClosRes6(FieldValue4, 15);
        FieldValue5 := Arg;
        FieldValue6 := Byte(Arg2);
        UpdateClosRes6(FieldValue4);
        if FieldIndex >= 0 then
        begin
          UpdateAsynPro9(0);
          Word(Arg2) := FieldWord3;
        end
        else
        begin
          Word(Arg2) := 0;
          UpdateAsynPro9(Word(-FieldWord3));
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ClosRes6UpdateClosRes68(Arg3: Pointer; var Arg);
begin
  with PFields9(Arg3)^ do
  begin
    with PFields3(FieldPtr)^ do
    begin
      with FieldData6 do
      begin
        ClearClosRes6(FieldValue4, 16);
        FieldWord5 := Seg(Byte(Arg));
        FieldWord4 := Ofs(Byte(Arg));
        UpdateClosRes6(FieldValue4);
        if FieldWord3 = 0 then
        begin
          UpdateAsynPro9(0);
        end
        else
        begin
          UpdateAsynPro9(Word(-FieldWord3));
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ClosRes6UpdateClosRes69(Arg4: Pointer; Arg6: Word; Arg3: Word; Arg: TStr79);
var
  Temp4: TByteArray82;
  Value2: Byte absolute Temp4;
  Temp5: TItems absolute Temp4;
  Temp7: TFields absolute Arg;
  Value4: Byte absolute Arg;
begin
  with PFields10(Arg4)^ do
  begin
    with PFields3(FieldPtr)^ do
    begin
      with FieldData7 do
      begin
        Move(Temp7.v, Value2, Value4);                                { Copy the data to the destination. }
        Temp5[Value4] := 0;
        ClearClosRes6(FieldValue4, 20);
        FieldWord6 := Arg6;
        FieldWord7 := Arg3;
        FieldWord5 := SSeg;
        FieldWord4 := Ofs(Value2);
        UpdateClosRes6(FieldValue4);
        if FieldWord3 = 0 then
        begin
          UpdateAsynPro9(0);
        end
        else
        begin
          UpdateAsynPro9(Word(-FieldWord3));
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ClosRes6UpdateClosRes610(Arg7: Pointer; Arg8: Word; Arg9: Byte; Arg10: Longint; Arg11: String; Arg12: TStr79;
  Arg4: String; Arg3: TStr79; var Arg);
var
  Temp8: TByteArray4;
  Num: Word;
  Num2: Word;
  Value5: Byte;
  Temp9: TByteArray5;
  Total: Longint;
  Temp10: TByteArray112;
  Value6: Byte;
  Temp11: TByteArray13;
  Value7: Byte;
  Value8: Byte;
  Temp12: TFile;
  TextBuf: String;
  Temp13: TStr79;
  Value9: Byte absolute Temp9;
  Addr: Pointer absolute Temp9;
  Temp14: TFields4 absolute Temp11;
  Temp15: TFields5 absolute Temp11;
  Total2: Longint absolute Temp9;
  Num3: Word absolute Total;
  Addr2: Pointer absolute Total;
  Num4: Word absolute Temp8;
  Value10: Byte absolute TextBuf;
  Temp16: TFields absolute TextBuf;
  Value11: Byte absolute Arg8;
  Temp17: TFields2 absolute Arg10;
  Num5: Word absolute Arg10;
  Temp18: TFields absolute Arg11;
  Value12: Byte absolute Arg11;
  Temp19: TFields absolute Arg12;
  Value13: Byte absolute Arg12;
  Temp20: TFields absolute Arg4;
  Value14: Byte absolute Arg4;
  Value3: Byte absolute Arg3;
  {$F+}
  function ClosRes6SetReset(var InnerArg): Byte;
  var
    Temp21: TByteArray257;
    Num6: Word;
    Value15: Byte;
    Temp22: TByteArray1;
    Temp23: Text absolute Temp21;
  begin
    with PFields12(Arg7)^ do
    begin
      with PFields11(FieldPtr)^ do
      begin
        ClosRes6SetReset := 0;
        FieldValue7 := FileMode;
        FileMode := 64;
        Assign(Temp23, Arg3);                                         { Associate the file with its DOS name. }
        Reset(Temp23);
        FileMode := FieldValue7;
        UpdateAsynPro9(IOResult);
        if AsynPro9GetAsynPro95 = 0 then
        begin
          FillChar(Byte(InnerArg), 2048, 0);
          Num6 := 0;
          Value15 := 0;
          repeat
            ReadLn(Temp23, TextBuf);                                  { Read through the end of the line. }
            Value15 := Byte(Eof(Temp23));
            TextBuf := FaxDataGetFaxData10(Arg7, TextBuf);
            if Value10 + Num6 < 2048 then
            begin
              Move(Temp16.v, TItems(InnerArg)[Num6], Value10);
              Inc(Num6, Value10);
              Move(LineEndValue, TItems(InnerArg)[Num6], 2);
              Inc(Num6, 2);
            end
            else
            begin
              Value15 := 1;
            end;
          until Value15 <> 0;
          Close(Temp23);                                              { Release the file handle. }
          if IOResult <> 0 then
          begin
          end;
          Num4 := Num6;
          ClosRes6SetReset := 1;
        end;
      end;
    end;
  end;

  {$F+}
  function ClosRes6SetClose: Word;
  var
    Num7: Word;
    Num8: Word;
    Num9: Word;
    Num10: Word;
    Num11: Word;
    Temp24: TFile;
    Temp25: Text;
    Temp26: TByteArray4100;
    Value16: Byte;
    Temp27: TByteArray1;
    Value17: Byte absolute Temp26;
    Temp28: TItems2 absolute Temp26;
  begin
    ClosRes6SetClose := 0;
    case Value8 of
      0:
        begin
          Value16 := FileMode;
          FileMode := 64;
          Assign(Temp25, Arg12);                                      { Associate the file with its DOS name. }
          Reset(Temp25);
          FileMode := Value16;
          UpdateAsynPro9(IOResult);
          Num7 := 0;
          Num8 := 0;
          while (AsynPro9GetAsynPro95 = 0) and (Byte(Eof(Temp25)) = 0) do
          begin
            ReadLn(Temp25, TextBuf);
            UpdateAsynPro9(IOResult);
            Inc(Num7);
            { Locate the text in the string. }
            if (Pos(#12, TextBuf) <> 0) or (Num7 > ClosArea25) then
            begin
              Inc(Num8);
              Num7 := 0;
            end;
          end;
          Close(Temp25);
          if IOResult <> 0 then
          begin
          end;
          if Num7 <> 0 then
          begin
            Inc(Num8);
          end;
          ClosRes6SetClose := Num8;
        end;
      1:
        begin
          ClosRes6SetClose := 1;
        end;
      2:
        begin
          Value16 := FileMode;
          FileMode := 64;
          Assign(Temp24, Arg12);                                      { Associate the file with its DOS name. }
          Reset(Temp24, 1);
          FileMode := Value16;
          BlockRead(Temp24, Value17, 4100, Num10);
          Close(Temp24);
          UpdateAsynPro9(IOResult);
          if AsynPro9GetAsynPro95 <> 0 then
          begin
            Exit;
          end;
          if Num10 < 1028 then
          begin
            Num9 := (Num10 - 4) shr 2;
          end
          else
          begin
            Num9 := 1024;
          end;
          Num11 := 1;
          while (Num11 <= Num9) and (Temp28[Num11]<>0) do
          begin
            Inc(Num11);
          end;
          ClosRes6SetClose := Num11 - 1;
        end;
    else
      ClosRes6SetClose := 1;
    end;
  end;

begin
  with PFields18(Arg7)^ do
  begin
    with PFields17(FieldPtr)^ do
    begin
      if FlagIsSet(FieldWord10, 8) = 0 then                           { Test the selected bits. }
      begin
        FillChar(FieldValue21, 2302, 0);
        with FieldData8 do
        begin
          FieldValue8 := Value11;
          FieldValue9 := Arg9;
          FieldWord6 := Temp17.v;
          FieldWord7 := Num5;
          Move(Temp18.v, FieldValue5, Value12);
          Move(Temp19.v, FieldValue10, Value13);                      { Copy the data to the destination. }
          Move(Temp20.v, FieldValue11, Value14);
          FieldValue12 := 0;
          if Value3 <> 0 then
          begin
            if ClosRes6SetReset(FieldValue13) = 0 then
            begin
              Exit;
            end;
            FieldValue12 := 1;
          end;
        end;
        with FieldData6 do
        begin
          ClearClosRes6(FieldValue4, 21);
          FieldWord5 := Seg(FieldValue2);
          FieldWord4 := Ofs(FieldValue21);
          UpdateClosRes6(FieldValue4);
          if FieldWord3 > 0 then
          begin
            UpdateAsynPro9(0);
            Word(Arg) := FieldWord3;
          end
          else
          begin
            UpdateAsynPro9(Word(-FieldWord3));
            Word(Arg) := 0;
          end;
        end;
      end
      else
      begin
        Num := 2559;
        if GetAsynPr11(Value9, Num) = 0 then
        begin
          Word(Arg) := 0;
          UpdateAsynPro9(8);
        end
        else
        begin
          FillChar(PByte(Addr)^, Num, 0);                             { Initialise the work area. }
          with PFields13(Addr)^ do
          begin
            FieldValue8 := 0;
            FieldValue9 := Value11;
            FieldWord7 := Temp17.v;
            FieldWord4 := Num5;
            if Value13 = 0 then
            begin
              FieldWord8 := 0;
            end
            else
            begin
              FieldWord8 := 1;
            end;
            Move(Temp20.v, FieldValue14, Value14);                    { Copy the data to the destination. }
            Move(Temp18.v, FieldValue15, Value12);
            Move(FieldValue20, FieldValue16, FieldValue19);
            Move(FieldValue22, FieldValue17, FieldValue3);
          end;
          FillChar(Value8, 128, 0);
          Value7 := Arg9;
          Value5 := Pos('.', Arg12);
          if Value5 = 0 then
          begin
            Value8 := 0;
          end
          else
          begin
            TextBuf := Copy(Arg12, Value5 + 1, 3);                    { Extract the required part of the string. }
            TextBuf := StriHelpGetStriHelp12(TextBuf);
            if TextBuf='PCX' then
            begin
              Value8 := 1;
            end
            else if TextBuf='DCX' then
            begin
              Value8 := 2;
            end
            else
            begin
              Value8 := 0;
            end;
          end;
          FieldValue7 := FileMode;
          FileMode := 64;
          Assign(Temp12, Arg12);                                      { Associate the file with its DOS name. }
          Reset(Temp12, 1);
          FileMode := FieldValue7;
          Temp14.v := FileSize(Temp12);
          Close(Temp12);
          if IOResult <> 0 then
          begin
          end;
          Temp15.v := ClosRes6SetClose;
          if AsynPro9GetAsynPro95 = 0 then
          begin
            Move(Temp19.v, Value6, Value13);                          { Copy the data to the destination. }
            Total := Total2;
            Inc(Num3, 383);
            with PFields14(Addr)^ do
            begin
              if Value3 <> 0 then
              begin
                if ClosRes6SetReset(PByte(Addr2)^) = 0 then
                begin
                  UpdateAsynPr11(Value9, Num);
                  Exit;
                end;
                FieldValue18 := 1;
                FieldWord9 := Num4 + 383;
              end
              else
              begin
                Num4 := 0;
                FieldValue18 := 0;
                FieldWord9 := 383;
              end;
            end;
            { Copy the data to the destination. }
            Move(Value8, PFields16(Addr)^[PFields15(Addr)^.v], 128);
            GetDir(0, Temp13);
            TextBuf := StriHelpGetStriHelp8(Temp13)+'TEMP.QUE';
            Assign(Temp12, TextBuf);
            Rewrite(Temp12, 1);
            BlockWrite(Temp12, PByte(Addr)^, Num4 + 511, Num2);
            Close(Temp12);
            UpdateAsynPro9(IOResult);
            if Num4 + 511 <> Num2 then
            begin
              UpdateAsynPro9(101);
            end;
            UpdateAsynPr11(Value9, Num);
            ClosRes6UpdateClosRes63(Arg7, TextBuf, Byte(Arg));
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ClosRes6UpdateClosRes611(Arg3: Pointer; Arg: Pointer);
begin
  with PFields19(Arg3)^ do
  begin
    with PFields3(FieldPtr)^ do
    begin
      FieldCount := Longint(Arg);
    end;
  end;
end;

{$F+}
procedure ClosRes6UpdateClosRes612(Arg13: Pointer; var Arg8; var Arg14; var Arg15; var Arg16; var Arg5; var Arg6; var
  Arg2; Arg: Word);
var
  Temp29: TByteArray114;
  Dispatch28: Word;
  Temp30: TByteArray10;
  Temp31: TByteArray168;
  Temp32: TByteArray216;
  Temp33: TByteArray2;
  Value18: Byte;
  Temp34: TByteArray1;
  Value19: Byte absolute Temp33;
  Num12: Word absolute Temp32;
  Temp35: TFields6 absolute Temp32;
  Value20: Byte absolute Temp31;
  Total3: Longint absolute Temp30;
  Value21: Byte absolute Temp29;
begin
  with PFields12(Arg13)^ do
  begin
    with PFields3(FieldPtr)^ do
    begin
      ClosRes6UpdateClosRes68(Arg13, Value19);
      if AsynPro9GetAsynPro95 = 0 then
      begin
        Byte(Arg8) := Value19;
        Word(Arg14) := Num12;
        Word(Arg15) := Temp35.v;
        Value18 := GetClosRes6(Value20);
        Move(Value20, TFields(Arg2).v, Value18);                      { Copy the data to the destination. }
        Byte(Arg2) := Value18;
        Longint(Arg5) := Total3;
        Word(Arg16) := Dispatch28;
        Value18 := GetClosRes6(Value21);
        Move(Value21, TFields(Arg6).v, Value18);
        Byte(Arg6) := Value18;
      end;
    end;
  end;
end;

{$F+}
function ClosRes6GetClosRes62(Arg: Pointer): Byte;
var
  Temp: TByteArray1;
begin
  with PFields20(Arg)^ do
  begin
    with PFields3(FieldPtr)^ do
    begin
      if FieldCount<>0 then
      begin
        if FieldData9 <> 0 then
        begin
          UpdateAsynPro9(2926);
          ClosRes6GetClosRes62 := 1;
        end
        else
        begin
          ClosRes6GetClosRes62 := 0;
        end;
      end
      else
      begin
        ClosRes6GetClosRes62 := 0;
      end;
    end;
  end;
end;

{$F+}
procedure ClosRes6UpdateClosRes613(Arg11: Pointer; var Arg12; var Arg4; var Arg3; var Arg);
var
  Temp: TByteArray2;
  Value22: Byte;
  Temp36: TByteArray3;
  Temp37: TByteArray80;
  Value23: Byte absolute Temp36;
  Value24: Byte absolute Temp37;
begin
  with PFields22(Arg11)^ do
  begin
    with PFields21(FieldPtr)^ do
    begin
      if FlagIsSet(FieldWord10, 2) = 0 then                           { Test the selected bits. }
      begin
        ClosRes6UpdateClosRes612(Arg11, Value22, Value23, Byte(Arg4), Byte(Arg12), Byte(Arg3), Value24, FieldValue23, 20);
      end
      else
      begin
        Word(Arg12) := FieldWord11;
        Word(Arg4) := FieldWord12;
        Longint(Arg3) := FieldCount2;
        Pointer(Arg) := nil;
      end;
    end;
  end;
end;

{$F+}
function ClosRes6GetClosRes63(Arg: Pointer): Byte;
var
  Temp3: TByteArray3;
  Value25: Byte;
  Temp38: TByteArray3;
  Num13: Word;
  Num14: Word;
  Dispatch3: Longint;
  Dispatch23: TByteArray80;
  Value26: Byte absolute Temp38;
  vAb: Byte absolute Num13;
  vCb: Byte absolute Num14;
  Value27: Byte absolute Dispatch3;
  Value28: Byte absolute Dispatch23;
  Num15: Word absolute Temp38;
  Value29: Byte absolute Temp3;
begin
  with PFields24(Arg)^ do
  begin
    with PFields23(FieldPtr)^ do
    begin
      if (AsynPro9GetAsynPro95 <> 2926) and (ClosRes6GetClosRes62(Arg) <> 0) then
      begin
        FieldValue29 := 4;
      end;
      if (FieldValue29 <> 1) and (AsynPro7GetAsynPro72(FieldData10) <> 0) then
      begin
        ClosRes6UpdateClosRes612(Arg, Value25, Value26, vAb, vCb, Value27, Value28, FieldValue23, 20);
        FieldWord11 := Num14;
        FieldWord12 := Num13;
        FieldCount2 := Dispatch3;
        if AsynPro9GetAsynPro95 = 0 then
        begin
          case Num15 of
            0, 1:
              begin
                FieldWord13 := 20;
              end;
            2:
              begin
                FieldWord13 := 2;
              end;
            3:
              begin
                FieldWord13 := 4;
              end;
            5:
              begin
                UpdateAsynPro9(2926);
              end;
          end;
          UpdateAsynPro7(FieldValue30, ClosArea26);
        end
        else if AsynPro9GetAsynPro95 = 514 then
        begin
          FieldWord13 := 20;
        end
        else
        begin
          FieldValue29 := 4;
        end;
        FaxDataUpdateFaxData16(Arg, 0, 0);
        UpdateAsynPro7(FieldValue27, FieldWord2);
      end;
      case FieldValue29 of
        1:
          begin
            FieldWord13 := 20;
            FaxDataUpdateFaxData16(Arg, 1, 0);
            UpdateAsynPro7(FieldValue27, FieldWord2);
            FieldValue29 := 2;
            FieldValue28 := 0;
          end;
        2:
          begin
            if FaxDataGetFaxData8(Arg, FieldValue26, 40, FieldValue24, FieldValue25) <> 0 then
            begin
              RunFaxData2(Arg, FieldText3, FieldText, 0);
              ClosRes6UpdateClosRes610(Arg, FieldWord, 0, 0, FieldText4, FieldText, FieldText3, FieldText2, Value29);
              if AsynPro9GetAsynPro95 = 0 then
              begin
                RunFaxData2(Arg, FieldText3, FieldText, 1);
              end
              else
              begin
                RunFaxData2(Arg, FieldText3, FieldText, 2);
              end;
            end
            else
            begin
              if FlagIsSet(FieldWord10, 2) <> 0 then                  { Test the selected bits. }
              begin
                FieldValue29 := 3;
              end
              else
              begin
                UpdateAsynPro9(0);
                FaxDataUpdateFaxData16(Arg, 0, 1);
                FieldValue29 := 5;
              end;
              UpdateAsynPro7(FieldValue30, ClosArea26);
            end;
          end;
        3:
          begin
            if AsynPro7GetAsynPro72(FieldData11) <> 0 then
            begin
              UpdateAsynPro9(0);
              FaxDataUpdateFaxData16(Arg, 0, 1);
              FieldValue29 := 5;
            end;
          end;
        4:
          begin
            FaxDataUpdateFaxData16(Arg, 0, 1);
            FieldValue29 := 5;
          end;
      end;
    end;
    if FieldValue29 = 5 then
    begin
      ClosRes6GetClosRes63 := 3;
    end
    else
    begin
      ClosRes6GetClosRes63 := 1;
    end;
  end;
end;

{$F+}
procedure ClosRes6UpdateClosRes614(Arg: Pointer);
begin
  with PFields26(Arg)^ do
  begin
    with PFields25(FieldPtr)^ do
    begin
      UpdateAsynPro9(0);
      FieldWord13 := 20;
      FieldValue29 := 1;
      UpdateAsynPro7(FieldValue27, FieldWord2);
    end;
  end;
end;

{$F+}
procedure ClosRes6UpdateClosRes615(Arg: Longint);
var
  Value30: Byte;
  Temp: TByteArray1;
begin
  ClosRes6UpdateClosRes614(Pointer(Arg));
  repeat
    Value30 := ClosRes6GetClosRes63(Pointer(Arg));
  until Value30 = 3;
end;

{$F+}
function ClosRes6GetClosRes64(Arg: Pointer): Byte;
var
  Temp3: TByteArray3;
  Value25: Byte;
  Temp38: TByteArray3;
  Num13: Word;
  Num14: Word;
  Dispatch3: Longint;
  Dispatch23: TByteArray80;
  Temp39: TByteArray256;
  Value26: Byte absolute Temp38;
  vAb: Byte absolute Num13;
  vCb: Byte absolute Num14;
  Value27: Byte absolute Dispatch3;
  Value28: Byte absolute Dispatch23;
  Num15: Word absolute Temp38;
  Value29: Byte absolute Temp3;
  Num16: Word absolute Temp3;
begin
  with PFields28(Arg)^ do
  begin
    with PFields27(FieldPtr)^ do
    begin
      if (AsynPro9GetAsynPro95 <> 2926) and (ClosRes6GetClosRes62(Arg) <> 0) then
      begin
        FieldValue29 := 4;
      end;
      if (FieldValue29 <> 1) and (AsynPro7GetAsynPro72(FieldData10) <> 0) then
      begin
        ClosRes6UpdateClosRes612(Arg, Value25, Value26, vAb, vCb, Value27, Value28, FieldValue23, 20);
        FieldWord11 := Num14;
        FieldWord12 := Num13;
        FieldCount2 := Dispatch3;
        if (AsynPro9GetAsynPro95 = 0) and (FieldValue28 = 0) then
        begin
          FieldFlag := Num15 <> 0;
          if FieldValue28 <> 0 then
          begin
            FaxDataUpdateFaxData16(Arg, 1, 0);
          end;
        end
        else if (AsynPro9GetAsynPro95 <> 0) and (FieldValue28 <> 0) then
        begin
          UpdateAsynPro7(FieldValue30, 0);
          FieldValue28 := 0;
          UpdateAsynPro9(0);
          FaxDataUpdateFaxData16(Arg, 0, 1);
        end;
        if AsynPro9GetAsynPro95 = 0 then
        begin
          case Num15 of
            0:
              begin
                if FieldValue28 <> 0 then
                begin
                  UpdateAsynPro7(FieldValue30, 0);
                  FieldValue28 := 0;
                  UpdateAsynPro9(0);
                  FaxDataUpdateFaxData16(Arg, 0, 1);
                end
                else
                begin
                  FieldWord13 := 20;
                end;
              end;
            1:
              begin
                FieldWord13 := 20;
              end;
            4:
              begin
                FieldWord13 := 24;
              end;
            5:
              begin
                UpdateAsynPro9(2926);
              end;
          end;
        end
        else if AsynPro9GetAsynPro95 = 514 then
        begin
          FieldWord13 := 20;
          UpdateAsynPro9(0);
        end
        else
        begin
          FieldValue29 := 4;
        end;
        if FieldValue28 <> 0 then
        begin
          FaxDataUpdateFaxData16(Arg, 0, 0);
          UpdateAsynPro7(FieldValue27, FieldWord2);
        end;
      end;
      case FieldValue29 of
        1:
          begin
            FieldWord13 := 20;
            UpdateAsynPro7(FieldValue27, FieldWord2);
            FieldValue29 := 3;
            FieldValue28 := 0;
            FieldValue31 := 1;
          end;
        3:
          begin
            if FieldValue28 <> 0 then
            begin
              ClosRes6GetClosRes64 := 1;
              Exit;
            end;
            if (FieldValue31 <> 0) and (AsynPro7GetAsynPro72(FieldData11) = 0) then
            begin
              ClosRes6GetClosRes64 := 1;
              Exit;
            end;
            if FieldValue31 <> 0 then
            begin
              ClosRes6UpdateClosRes64(Arg, 1, 0, 0, Value29);
              FieldValue31 := 0;
            end
            else
            begin
              ClosRes6UpdateClosRes65(Arg, 1, Value29);
            end;
            if AsynPro9GetAsynPro95 = 0 then
            begin
              FieldData12 := FaxDataGetFaxData9(Arg);
              RunFaxData2(Arg, '', FieldText, 3);
              ClosRes6UpdateClosRes69(Arg, Num16, 1, FieldText);
              if AsynPro9GetAsynPro95 = 0 then
              begin
                RunFaxData2(Arg, '', FieldText, 4);
                ClosRes6UpdateClosRes66(Arg, Num16, 0, 1);
              end
              else
              begin
                RunFaxData2(Arg, '', FieldText, 6);
              end;
            end
            else
            begin
              FieldValue31 := 1;
              if FlagIsSet(FieldWord10, 2) = 0 then                   { Test the selected bits. }
              begin
                FaxDataUpdateFaxData16(Arg, 0, 1);
                FieldValue29 := 5;
              end
              else
              begin
                UpdateAsynPro7(FieldValue30, ClosArea27);
              end;
            end;
          end;
        4:
          begin
            if FieldValue28 <> 0 then
            begin
              FaxDataUpdateFaxData16(Arg, 0, 1);
            end;
            FieldValue29 := 5;
          end;
      end;
    end;
    if FieldValue29 = 5 then
    begin
      ClosRes6GetClosRes64 := 3;
    end
    else
    begin
      ClosRes6GetClosRes64 := 1;
    end;
  end;
end;

end.
