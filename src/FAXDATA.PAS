{ Modem/fax data primitives. }
{$G+,A+}
unit FaxData;
interface
uses TTypes, TermVars, Dos, TermCnst, AsynPro9, FileText, ApFax, AsynPr11, StriHelp;
type
  TView = record case Byte of 0: (Filler: array[1..2] of Byte; FieldWord: Word);
    1: (Filler2: array[1..10] of Byte; FieldWord2: Word);
    2: (Filler3: array[1..16] of Byte; FieldWord3: Word);
    3: (Filler4: array[1..18] of Byte; FieldWord4: Word);
    4: (Filler5: array[1..20] of Byte; FieldWord5: Word);
    5: (Filler6: array[1..22] of Byte; FieldWord6: Word);
    6: (Filler7: array[1..32] of Byte; FieldPtr: Pointer);
    7: (Filler8: array[1..36] of Byte; FieldPtr2: Pointer);
    8: (Filler9: array[1..40] of Byte; FieldPtr3: Pointer);
    9: (Filler10: array[1..44] of Byte; FieldValue: Byte);
    10: (Filler11: array[1..45] of Byte; FieldData: TStr20);
    11: (Filler12: array[1..66] of Byte; FieldValue2: Byte);
    12: (Filler13: array[1..108] of Byte; FieldValue3: Byte);
    13: (Filler14: array[1..268] of Byte; FieldValue4: Byte);
    14: (Filler15: array[1..397] of Byte; FieldValue5: Byte);
    15: (Filler16: array[1..653] of Byte; FieldValue6: Byte);
    16: (Filler17: array[1..909] of Byte; FieldValue7: Byte);
    17: (Filler18: array[1..1165] of Byte; FieldPtr4: Pointer);
    18: (Filler19: array[1..1169] of Byte; FieldPtr5: Pointer);
    19: (Filler20: array[1..1173] of Byte; FieldPtr6: Pointer);
    20: (Filler21: array[1..1177] of Byte; FieldPtr7: Pointer);
    21: (Filler22: array[1..1181] of Byte; FieldPtr8: Pointer) end;
  PFields = ^TView;
  TFields = record x: array[1..201] of Byte; v: Longint end;
  PFields2 = ^TFields;
  TView2 = record case Byte of 0: (Filler: array[1..16] of Byte; FieldWord3: Word);
    1: (Filler2: array[1..32] of Byte; FieldCount: Longint) end;
  PFields3 = ^TView2;
  TView3 = record case Byte of 0: (Filler: array[1..10] of Byte; FieldWord2: Word) end;
  PFields4 = ^TView3;
  PPointer = ^Pointer;
  TView4 = record case Byte of 0: (Filler: array[1..1165] of Byte; FieldCount2: Longint);
    1: (Filler2: array[1..1165] of Byte; FieldData2: TCallBack10) end;
  PFields5 = ^TView4;
  TView5 = record case Byte of 0: (Filler: array[1..1165] of Byte; FieldCount2: Longint) end;
  PFields6 = ^TView5;
  TView6 = record case Byte of 0: (Filler: array[1..397] of Byte; FieldText: String) end;
  PFields7 = ^TView6;
  TView7 = record case Byte of 0: (Filler: array[1..653] of Byte; FieldText2: String) end;
  PFields8 = ^TView7;
  TView8 = record case Byte of 0: (Filler: array[1..909] of Byte; FieldText3: String) end;
  PFields9 = ^TView8;
  TView9 = record case Byte of 0: (Filler: array[1..108] of Byte; FieldData3: TStr79) end;
  PFields10 = ^TView9;
  TView10 = record case Byte of 0: (Filler: array[1..1173] of Byte; FieldCount3: Longint) end;
  PFields11 = ^TView10;
  TView11 = record case Byte of 0: (Filler: array[1..1177] of Byte; FieldCount4: Longint) end;
  PFields12 = ^TView11;
  TView12 = record case Byte of 0: (Filler: array[1..1181] of Byte; FieldCount5: Longint) end;
  PFields13 = ^TView12;
  TView13 = record case Byte of 0: (Filler: array[1..1169] of Byte; FieldCount6: Longint);
    1: (Filler2: array[1..1169] of Byte; FieldData4: TCallBack11) end;
  PFields14 = ^TView13;
  TView14 = record case Byte of 0: (Filler: array[1..1173] of Byte; FieldCount3: Longint);
    1: (Filler2: array[1..1173] of Byte; FieldData5: TCallBack12) end;
  PFields15 = ^TView14;
  TView15 = record case Byte of 0: (Filler: array[1..1177] of Byte; FieldCount4: Longint);
    1: (Filler2: array[1..1177] of Byte; FieldData6: TCallBack13) end;
  PFields16 = ^TView15;
  TView16 = record case Byte of 0: (Filler: array[1..1181] of Byte; FieldCount5: Longint);
    1: (Filler2: array[1..1181] of Byte; FieldData7: TCallBack14) end;
  PFields17 = ^TView16;
  TItems = array[0..64999] of Byte;
  TView17 = record case Byte of 0: (Filler: array[1..1] of Byte; FieldValue8: Byte);
    1: (Filler2: array[1..18] of Byte; FieldIndex: Integer);
    2: (Filler3: array[1..20] of Byte; FieldIndex2: Integer);
    3: (Filler4: array[1..22] of Byte; FieldIndex3: Integer);
    4: (Filler5: array[1..45] of Byte; FieldText4: String);
    5: (Filler6: array[1..397] of Byte; FieldText5: String);
    6: (Filler7: array[1..653] of Byte; FieldText6: String);
    7: (Filler8: array[1..909] of Byte; FieldText7: String) end;
  PFields18 = ^TView17;
  TView18 = record case Byte of 0: (FieldPtr9: Pointer) end;
  PFields19 = ^TView18;
  TFields2 = record x: array[1..2] of Byte; v: Byte end;
  TView19 = record case Byte of 0: (FieldData8: TStr40);
    1: (Filler2: array[1..41] of Byte; FieldData9: TStr79);
    2: (Filler3: array[1..121] of Byte; FieldData10: TStr79);
    3: (Filler4: array[1..201] of Byte; FieldPtr10: Pointer) end;
  PFields20 = ^TView19;
  TView20 = record case Byte of 0: (Filler: array[1..16] of Byte; FieldWord3: Word);
    1: (Filler2: array[1..32] of Byte; FieldCount: Longint);
    2: (Filler3: array[1..36] of Byte; FieldCount7: Longint);
    3: (Filler4: array[1..36] of Byte; FieldPtr2: Pointer);
    4: (Filler5: array[1..40] of Byte; FieldCount8: Longint) end;
  PFields21 = ^TView20;
  TFields3 = record x: array[1..188] of Byte; v: String end;
  PFields22 = ^TFields3;
  TFields4 = record x: array[1..14] of Byte; v: Word end;
  PFields23 = ^TFields4;
  TView21 = record case Byte of 0: (FieldText8: String);
    1: (Filler2: array[1..41] of Byte; FieldText9: String);
    2: (Filler3: array[1..121] of Byte; FieldText10: String);
    3: (Filler4: array[1..201] of Byte; FieldCount9: Longint) end;
  PFields24 = ^TView21;
  TView22 = record case Byte of 0: (Filler: array[1..40] of Byte; FieldCount8: Longint);
    1: (Filler2: array[1..40] of Byte; FieldPtr3: Pointer) end;
  PFields25 = ^TView22;
  TView23 = record case Byte of 0: (Filler: array[1..108] of Byte; FieldValue9: Byte);
    1: (Filler2: array[1..108] of Byte; FieldText11: String) end;
  PFields26 = ^TView23;
  TView24 = record case Byte of 0: (Filler: Byte) end;
  PFields27 = ^TView24;
procedure FaxDataSetStatus(var Arg; Arg2: TStr20);
procedure FaxDataUpdateFaxData14(var Arg2);
procedure FaxDataUpdateFaxData15(Arg3: Pointer; Arg2: Word);
procedure FaxDataUpdateFaxData16(Arg: Pointer; Arg3: Byte; Arg2: Byte);
procedure FaxDataUpdateFaxData17(Arg: Pointer; Arg2: Pointer);
procedure FaxDataUpdateFaxData18(Arg: Pointer; Arg2: String);
procedure FaxDataUpdateFaxData19(Arg: Pointer; Arg2: String);
procedure FaxDataUpdateFaxData20(Arg: Pointer; Arg2: String);
procedure FaxDataUpdateFaxData21(Arg: Pointer; Arg2: TStr79);
procedure FaxDataUpdateFaxData22(Arg: Pointer; Arg2: Pointer);
procedure FaxDataUpdateFaxData23(Arg: Pointer; Arg2: Pointer);
procedure FaxDataUpdateFaxData24(Arg: Pointer; Arg2: Pointer);
function FaxDataGetFaxData8(Arg4: Pointer; var Arg5; Arg6: Word; var Arg; var Arg2): Byte;
procedure RunFaxData2(Arg5: Pointer; Arg7: String; Arg3: TStr79; Arg2: Byte);
function FaxDataGetFaxData9(Arg2: Pointer): TStr79;
function GetFaxData3(Arg: Pointer; Arg2: TStr20): Byte;
function FaxDataGetFaxData10(Arg: Pointer; Arg2: String): String;
procedure FaxDataUpdateFaxData25(Arg8: Pointer; Arg6: String; Arg: TStr79; Arg2: TStr79);
function FaxDataGetFaxData11(Arg2: Pointer): TStr79;
function FaxDataGetFaxData12(Arg2: Pointer): Word;
function FaxDataGetFaxData13(var Arg4; var Arg6: OpenString; var Arg; var Arg2): Byte;
function FaxDataGetFaxData14(var Arg2): TStr79;
implementation

{$F+}
procedure FaxDataSetStatus(var Arg; Arg2: TStr20);
begin
  if GetAsynPr11(Byte(Arg), 1186) = 0 then
  begin
    UpdateAsynPro9(8);
  end
  else
  begin
    with PFields(Pointer(Arg))^ do
    begin
      FieldData := Arg2;
      FieldValue5 := 0;
      FieldValue4 := 0;
      FieldValue6 := 0;
      FieldValue3 := 0;
      FieldValue7 := 0;
      FieldWord4 := 0;
      FieldWord5 := 0;
      FieldWord6 := 0;
      FieldValue := 0;
      FieldWord := FaxDArea;
      FieldWord2 := FaxDArea2;
      FieldPtr4 := nil;
      FieldPtr5 := @FaxDataGetFaxData13;
      FieldPtr7 := @FaxDataGetFaxData14;
      FieldPtr6 := nil;
      FieldPtr8 := nil;
      FieldPtr := nil;
      FieldPtr2 := nil;
      FieldPtr3 := nil;
      FieldWord3 := 0;
      FieldValue2 := 0;
    end;
  end;
end;

{$F+}
procedure FaxDataUpdateFaxData14(var Arg2);
var
  Temp: Longint;
  Temp2: Longint;
  Addr: Pointer absolute Temp;
  Value: Byte absolute Temp;
begin
  with PFields3(Pointer(Arg2))^ do
  begin
    if FieldWord3 <> 0 then
    begin
      Temp := FieldCount;
      while Temp<>0 do
      begin
        Temp2 := PFields2(Addr)^.v;
        UpdateAsynPr11(Value, 205);
        Temp := Temp2;
      end;
    end;
  end;
  UpdateAsynPr11(Byte(Arg2), 1186);
end;

{$F+}
procedure FaxDataUpdateFaxData15(Arg3: Pointer; Arg2: Word);
var
  Temp: TByteArray4;
begin
  with PFields4(PPointer(Arg3)^)^ do
  begin
    FieldWord2 := Arg2 and 65535 or FieldWord2;
  end;
end;

{$F+}
procedure FaxDataUpdateFaxData16(Arg: Pointer; Arg3: Byte; Arg2: Byte);
var
  Temp: TByteArray4;
begin
  with PFields5(PPointer(Arg)^)^ do
  begin
    if FieldCount2<>0 then
    begin
      FieldData2(Longint(Arg), Arg3, Arg2);
    end;
  end;
end;

{$F+}
procedure FaxDataUpdateFaxData17(Arg: Pointer; Arg2: Pointer);
var
  Temp: TByteArray4;
begin
  with PFields6(PPointer(Arg)^)^ do
  begin
    FieldCount2 := Longint(Arg2);
  end;
end;

{$F+}
procedure FaxDataUpdateFaxData18(Arg: Pointer; Arg2: String);
var
  Num: TByteArray4;
begin
  with PFields7(PPointer(Arg)^)^ do
  begin
    FieldText := Arg2;
  end;
end;

{$F+}
procedure FaxDataUpdateFaxData19(Arg: Pointer; Arg2: String);
var
  Num: TByteArray4;
begin
  with PFields8(PPointer(Arg)^)^ do
  begin
    FieldText2 := Arg2;
  end;
end;

{$F+}
procedure FaxDataUpdateFaxData20(Arg: Pointer; Arg2: String);
var
  Num: TByteArray4;
begin
  with PFields9(PPointer(Arg)^)^ do
  begin
    FieldText3 := Arg2;
  end;
end;

{$F+}
procedure FaxDataUpdateFaxData21(Arg: Pointer; Arg2: TStr79);
var
  Dispatch20: TByteArray4;
begin
  with PFields10(PPointer(Arg)^)^ do
  begin
    FieldData3 := StriHelpGetStriHelp12(Arg2);
  end;
end;

{$F+}
procedure FaxDataUpdateFaxData22(Arg: Pointer; Arg2: Pointer);
var
  Temp: TByteArray4;
begin
  with PFields11(PPointer(Arg)^)^ do
  begin
    FieldCount3 := Longint(Arg2);
  end;
end;

{$F+}
procedure FaxDataUpdateFaxData23(Arg: Pointer; Arg2: Pointer);
var
  Temp: TByteArray4;
begin
  with PFields12(PPointer(Arg)^)^ do
  begin
    FieldCount4 := Longint(Arg2);
  end;
end;

{$F+}
procedure FaxDataUpdateFaxData24(Arg: Pointer; Arg2: Pointer);
var
  Temp: TByteArray4;
begin
  with PFields13(PPointer(Arg)^)^ do
  begin
    FieldCount5 := Longint(Arg2);
  end;
end;

{$F+}
function FaxDataGetFaxData8(Arg4: Pointer; var Arg5; Arg6: Word; var Arg; var Arg2): Byte;
var
  Temp3: TByteArray5;
begin
  with PFields14(PPointer(Arg4)^)^ do
  begin
    if FieldCount6<>0 then
    begin
      FaxDataGetFaxData8 := FieldData4(Longint(Arg4), Byte(Arg5), Arg6, Byte(Arg), Byte(Arg2));
      TStr79(Arg) := StriHelpGetStriHelp12(String(Arg));
      TStr79(Arg2) := StriHelpGetStriHelp12(String(Arg2));
    end
    else
    begin
      FaxDataGetFaxData8 := 0;
    end;
  end;
end;

{$F+}
procedure RunFaxData2(Arg5: Pointer; Arg7: String; Arg3: TStr79; Arg2: Byte);
var
  Temp4: TByteArray4;
  Value2: Byte absolute Arg7;
  Value3: Byte absolute Arg3;
begin
  with PFields15(PPointer(Arg5)^)^ do
  begin
    if FieldCount3<>0 then
    begin
      FieldData5(Longint(Arg5), Value2, Value3, Arg2);
    end;
  end;
end;

{$F+}
function FaxDataGetFaxData9(Arg2: Pointer): TStr79;
var
  Temp: TByteArray4;
begin
  with PFields16(PPointer(Arg2)^)^ do
  begin
    if FieldCount4<>0 then
    begin
      FaxDataGetFaxData9 := FieldData6(Longint(Arg2));
    end
    else
    begin
      FaxDataGetFaxData9 := 'NONAME.APF';
    end;
  end;
end;

{$F+}
function GetFaxData3(Arg: Pointer; Arg2: TStr20): Byte;
var
  Temp5: TByteArray4;
  Value4: Byte absolute Arg2;
begin
  with PFields17(PPointer(Arg)^)^ do
  begin
    if FieldCount5<>0 then
    begin
      GetFaxData3 := FieldData7(Longint(Arg), Value4);
    end
    else
    begin
      GetFaxData3 := 1;
    end;
  end;
end;

{$F+}
function FaxDataGetFaxData10(Arg: Pointer; Arg2: String): String;
var
  Num2: Word;
  Num: Word;
  TextBuf: String;
  Idx: Integer absolute Num2;
  Idx2: Integer absolute Num;
  Temp6: TFields2 absolute TextBuf;
  Value5: Byte absolute TextBuf;
  Value4: Byte absolute Arg2;
  Temp7: TItems absolute Arg2;
begin
  with PFields19(Arg)^ do
  begin
    with PFields18(FieldPtr9)^ do
    begin
      Num2 := Pos('$', Arg2);                                         { Locate the text in the string. }
      while Idx > 0 do
      begin
        Num := Num2;
        while (Value4 >= Idx2) and (Temp7[Num] <> 32) do
        begin
          Inc(Num);
        end;
        Dec(Num, Num2);
        TextBuf := Copy(Arg2, Num2, Num);
        Delete(Arg2, Num2, Num);                                      { Remove characters from the string. }
        case StriHelpGetStriHelp10(Temp6.v) of
          68:
            begin
              TextBuf := ApFaxGetApFax26;
            end;
          84:
            begin
              TextBuf := ApFaxGetApFax27;
            end;
          73:
            begin
              TextBuf := FieldText4;
            end;
          83:
            begin
              TextBuf := FieldText5;
            end;
          80:
            begin
              if FieldIndex3 > 0 then
              begin
                if FieldValue8 <> 0 then
                begin
                  TextBuf := '1';
                end
                else
                begin
                  Str(FieldIndex + 1, TextBuf);                       { Convert the number to text. }
                end;
              end
              else
              begin
                Str(FieldIndex, TextBuf);
              end;
            end;
          78:
            begin
              Str(FieldIndex2 + FieldIndex3, TextBuf);                { Convert the number to text. }
            end;
          70:
            begin
              TextBuf := FieldText7;
            end;
          82:
            begin
              TextBuf := FieldText6;
            end;
        else
          Value5 := 0;
        end;
        Insert(TextBuf, Arg2, Num2);                                  { Insert the text at the requested position. }
        Num2 := Pos('$', Arg2);
      end;
    end;
  end;
  FaxDataGetFaxData10 := Arg2;
end;

{$F+}
procedure FaxDataUpdateFaxData25(Arg8: Pointer; Arg6: String; Arg: TStr79; Arg2: TStr79);
var
  Total: Longint;
  Temp8: TByteArray4;
  Value6: Byte absolute Total;
  Addr2: Pointer absolute Total;
begin
  with PFields21(PPointer(Arg8)^)^ do
  begin
    if GetAsynPr11(Value6, 205) <> 0 then
    begin
      UpdateAsynPro9(0);
      with PFields20(Addr2)^ do
      begin
        FieldData8 := Arg6;
        FieldData9 := Arg;
        FieldData10 := Arg2;
        FieldPtr10 := nil;
      end;
      if FieldCount=0 then
      begin
        FieldCount := Total;
        FieldCount7 := Total;
        FieldCount8 := Total;
        FieldWord3 := 1;
      end
      else
      begin
        PFields2(FieldPtr2)^.v := Total;
        FieldCount7 := Total;
        Inc(FieldWord3);
      end;
    end
    else
    begin
      UpdateAsynPro9(8);
    end;
  end;
end;

{$F+}
function FaxDataGetFaxData11(Arg2: Pointer): TStr79;
var
  Temp2: TByteArray8;
begin
  FaxDataGetFaxData11 := PFields22(PPointer(Arg2)^)^.v;
end;

{$F+}
function FaxDataGetFaxData12(Arg2: Pointer): Word;
var
  Temp9: TByteArray8;
begin
  FaxDataGetFaxData12 := PFields23(PPointer(Arg2)^)^.v;
end;

{$F+}
function FaxDataGetFaxData13(var Arg4; var Arg6: OpenString; var Arg; var Arg2): Byte;
var
  Temp9: TByteArray9;
begin
  with PFields25(Pointer(Arg4))^ do
  begin
    if FieldCount8<>0 then
    begin
      FaxDataGetFaxData13 := 1;
      with PFields24(FieldPtr3)^ do
      begin
        Arg6 := FieldText8;
        TStr79(Arg) := FieldText9;
        TStr79(Arg2) := FieldText10;
        FieldCount8 := FieldCount9;
      end;
    end
    else
    begin
      FaxDataGetFaxData13 := 0;
    end;
  end;
end;

{$F+}
function FaxDataGetFaxData14(var Arg2): TStr79;
var
  Num3: Word;
  Temp3: TStr3;
  Temp9: TStr3;
  Dispatch3: TStr5;
  TextBuf2: String;
  Num4: Word;
  Temp10: Word;
  Temp11: Word;
  Num5: Word;
  Temp12: TStr2 absolute Temp3;
  Temp13: TStr2 absolute Temp9;
  Temp14: TStr4 absolute Dispatch3;
  Idx3: Integer absolute Num3;
  Temp15: TItems absolute Dispatch3;
  {$F+}
  procedure FaxDataReadDate(InnerArg: Word);
  var
    Temp16: TStr5;
    Idx4: Integer;
    Temp17: TStr4 absolute Temp16;
    Num6: Word absolute Idx4;
    Temp18: TItems absolute Temp16;
  begin
    Str(InnerArg: 4, Temp17);                                         { Convert the number to text. }
    for Idx4 := 1 to 4 do
    begin
      if Temp18[Num6] = 32 then
      begin
        Temp18[Num6] := 48;
      end;
    end;
    TextBuf2 := Dispatch3+Temp16+'.'+FileArea53;
    with TView18(Arg2) do
    begin
      with PFields26(FieldPtr9)^ do
      begin
        if FieldValue9 <> 0 then
        begin
          TextBuf2 := StriHelpGetStriHelp8(FieldText11)+TextBuf2;
        end;
      end;
    end;
  end;

begin
  with TView18(Arg2) do
  begin
    with PFields27(FieldPtr9)^ do
    begin
      GetDate(Num4, Temp10, Temp11, Num5);                            { Read the system date. }
      Str(Temp10: 2, Temp12);
      Str(Temp11: 2, Temp13);
      Temp14 := Temp3+Temp9;
      for Idx3 := 1 to 4 do
      begin
        if Temp15[Num3] = 32 then
        begin
          Temp15[Num3] := 48;
        end;
      end;
      Num3 := 0;
      repeat
        Inc(Num3);
        FaxDataReadDate(Num3);
      until (FileTextGetFileText8(TextBuf2) = 0) or (Num3 = 10000);
      if Num3 < 10000 then
      begin
        FaxDataReadDate(Num3);
        FaxDataGetFaxData14 := TextBuf2;
      end
      else
      begin
        UpdateAsynPro9(4);
        FaxDataGetFaxData14 := 'NONAME.APF';
      end;
    end;
  end;
end;

end.
