{ DOS utilities. }
{$G+,A+}
unit DosUti23;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti32, AsynPro9, AsynPro6, DosUti24, AsynPro7, AsynPr11, StriHelp;
type
  PLongint = ^Longint;
  TFields = record x: array[1..4] of Byte; v: Byte end;
  PFields = ^TFields;
  TFields2 = record x: array[1..29] of Byte; v: Word end;
  PFields2 = ^TFields2;
  TView = record case Byte of 0: (FieldCount: Longint);
    1: (FieldPtr: Pointer);
    2: (Filler: array[1..4] of Byte; FieldWord: Word);
    3: (Filler2: array[1..6] of Byte; FieldWord2: Word);
    4: (Filler3: array[1..8] of Byte; FieldValue: Byte);
    5: (Filler4: array[1..9] of Byte; FieldValue2: Byte);
    6: (Filler5: array[1..10] of Byte; FieldWord3: Word);
    7: (Filler6: array[1..13] of Byte; FieldWord4: Word);
    8: (Filler7: array[1..20] of Byte; FieldValue3: Byte) end;
  PFields3 = ^TView;
  PByte = ^Byte;
  TFields3 = record x: array[1..20] of Byte; v: Byte end;
  PFields4 = ^TFields3;
  TView2 = record case Byte of 0: (Filler8: Byte) end;
  PFields5 = ^TView2;
  TFields4 = record x: array[1..2] of Byte; v: Word end;
  TView3 = record case Byte of 0: (Filler8: array[1..4] of Byte; FieldWord: Word);
    1: (Filler9: array[1..6] of Byte; FieldWord2: Word) end;
  PFields6 = ^TView3;
  TFields5 = record x: array[1..121] of Byte; v: TCallBack34 end;
  PPointer = ^Pointer;
  PFields7 = ^TFields5;
  TItems = array[1..65000] of Byte;
  TView4 = record case Byte of 0: (FieldCount2: Longint);
    1: (Filler9: array[1..33] of Byte; FieldWord5: Word);
    2: (Filler: array[1..342] of Byte; FieldCount3: Longint) end;
  PFields8 = ^TView4;
  TView5 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler9: array[1..4] of Byte; FieldWord: Word);
    2: (Filler: array[1..6] of Byte; FieldWord2: Word);
    3: (Filler2: array[1..8] of Byte; FieldValue: Byte);
    4: (Filler3: array[1..13] of Byte; FieldWord4: Word);
    5: (Filler4: array[1..15] of Byte; FieldWord6: Word);
    6: (Filler5: array[1..17] of Byte; FieldWord7: Word) end;
  PFields9 = ^TView5;
  TView6 = record case Byte of 0: (Filler8: array[1..338] of Byte; FieldCount4: Longint);
    1: (Filler9: array[1..338] of Byte; FieldPtr2: Pointer);
    2: (Filler: array[1..342] of Byte; FieldCount3: Longint);
    3: (Filler2: array[1..350] of Byte; FieldData: TByteArray8);
    4: (Filler3: array[1..358] of Byte; FieldCount5: Longint) end;
  PFields10 = ^TView6;
  TView7 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler9: array[1..9] of Byte; FieldValue2: Byte) end;
  PFields11 = ^TView7;
  TFields6 = record x: array[1..107] of Byte; v: Byte end;
  PFields12 = ^TFields6;
  TView8 = record case Byte of 0: (FieldPtr3: Pointer);
    1: (Filler9: array[1..31] of Byte; FieldWord8: Word);
    2: (Filler: array[1..42] of Byte; FieldValue4: Byte);
    3: (Filler2: array[1..122] of Byte; FieldData2: TCallBack61);
    4: (Filler3: array[1..249] of Byte; FieldValue5: Byte);
    5: (Filler4: array[1..254] of Byte; FieldWord9: Word);
    6: (Filler5: array[1..378] of Byte; FieldValue6: Byte) end;
  PFields13 = ^TView8;
  TView9 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler9: array[1..9] of Byte; FieldValue2: Byte);
    2: (Filler: array[1..19] of Byte; FieldValue7: Byte) end;
  PFields14 = ^TView9;
  TView10 = record case Byte of 0: (FieldCount2: Longint);
    1: (FieldPtr3: Pointer);
    2: (Filler: array[1..29] of Byte; FieldWord10: Word);
    3: (Filler2: array[1..31] of Byte; FieldWord8: Word);
    4: (Filler3: array[1..35] of Byte; FieldWord11: Word);
    5: (Filler4: array[1..42] of Byte; FieldText: String);
    6: (Filler5: array[1..42] of Byte; FieldData3: TStr79);
    7: (Filler6: array[1..326] of Byte; FieldData4: TCallBack52);
    8: (Filler7: array[1..350] of Byte; FieldValue8: Byte);
    9: (Filler10: array[1..350] of Byte; FieldData: TByteArray8);
    10: (Filler11: array[1..358] of Byte; FieldCount5: Longint);
    11: (Filler12: array[1..370] of Byte; FieldValue9: Byte);
    12: (Filler13: array[1..370] of Byte; FieldData5: TByteArray8);
    13: (Filler14: array[1..378] of Byte; FieldValue6: Byte);
    14: (Filler15: array[1..379] of Byte; FieldWord12: Word);
    15: (Filler16: array[1..549] of Byte; FieldCount6: Longint);
    16: (Filler17: array[1..549] of Byte; FieldPtr4: Pointer) end;
  PFields15 = ^TView10;
  TView11 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler9: array[1..15] of Byte; FieldWord6: Word);
    2: (Filler: array[1..17] of Byte; FieldValue10: Byte);
    3: (Filler2: array[1..17] of Byte; FieldWord7: Word);
    4: (Filler3: array[1..19] of Byte; FieldValue7: Byte);
    5: (Filler4: array[1..20] of Byte; FieldPtr5: Pointer);
    6: (Filler5: array[1..24] of Byte; FieldValue11: Byte);
    7: (Filler6: array[1..25] of Byte; FieldValue12: Byte);
    8: (Filler7: array[1..25] of Byte; FieldData6: TByteArray8) end;
  PFields16 = ^TView11;
  TView12 = record case Byte of 0: (Filler8: array[1..334] of Byte; FieldData7: TCallBack58) end;
  PFields17 = ^TView12;
  TView13 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler9: array[1..19] of Byte; FieldValue7: Byte) end;
  PFields18 = ^TView13;
  TView14 = record case Byte of 0: (FieldPtr3: Pointer);
    1: (Filler9: array[1..37] of Byte; FieldValue13: Byte) end;
  PFields19 = ^TView14;
  TView15 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler9: array[1..12] of Byte; FieldValue14: Byte);
    2: (Filler: array[1..19] of Byte; FieldValue7: Byte) end;
  PFields20 = ^TView15;
  PFields21 = ^TItems;
  TView16 = record case Byte of 0: (FieldCount2: Longint);
    1: (FieldPtr3: Pointer);
    2: (Filler: array[1..29] of Byte; FieldWord10: Word);
    3: (Filler2: array[1..31] of Byte; FieldWord8: Word);
    4: (Filler3: array[1..42] of Byte; FieldValue4: Byte);
    5: (Filler4: array[1..42] of Byte; FieldText: String);
    6: (Filler5: array[1..42] of Byte; FieldData3: TStr79);
    7: (Filler6: array[1..258] of Byte; FieldValue15: Byte);
    8: (Filler7: array[1..258] of Byte; FieldText2: String);
    9: (Filler10: array[1..326] of Byte; FieldData4: TCallBack52);
    10: (Filler11: array[1..330] of Byte; FieldData8: TCallBack54);
    11: (Filler12: array[1..350] of Byte; FieldValue8: Byte);
    12: (Filler13: array[1..370] of Byte; FieldValue9: Byte);
    13: (Filler14: array[1..370] of Byte; FieldData5: TByteArray8);
    14: (Filler15: array[1..378] of Byte; FieldValue6: Byte);
    15: (Filler16: array[1..379] of Byte; FieldWord12: Word);
    16: (Filler17: array[1..549] of Byte; FieldCount6: Longint);
    17: (Filler18: array[1..549] of Byte; FieldPtr4: Pointer) end;
  PFields22 = ^TView16;
  TView17 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler9: array[1..9] of Byte; FieldValue2: Byte);
    2: (Filler: array[1..10] of Byte; FieldWord3: Word);
    3: (Filler2: array[1..12] of Byte; FieldValue14: Byte);
    4: (Filler3: array[1..19] of Byte; FieldValue7: Byte);
    5: (Filler4: array[1..20] of Byte; FieldPtr5: Pointer);
    6: (Filler5: array[1..25] of Byte; FieldValue12: Byte);
    7: (Filler6: array[1..25] of Byte; FieldData6: TByteArray8);
    8: (Filler7: array[1..33] of Byte; FieldWord13: Word) end;
  PFields23 = ^TView17;
  TView18 = record case Byte of 0: (FieldPtr: Pointer) end;
  PFields24 = ^TView18;
var
  ClosArea60Word: Word absolute ClosArea60;
  DosUArea5Value: Byte absolute DosUArea5;
  DosUArea8Word: Word absolute DosUArea8;
procedure UpdateDosUti23(var Arg; Arg2: Longint);
procedure DosUti23UpdateDosUti23(var Arg3; Arg4: Longint; Arg: Word; Arg5: Word; Arg2: Word);
procedure DosUti23UpdateDosUti232(var Arg2);
procedure DosUti23UpdateDosUti233(Arg: Pointer; Arg2: Longint);
function GetDosUti23(Arg2: Pointer): Byte;
function DosUti23GetDosUti23(Arg: Pointer; var Arg2): Byte;
procedure DosUti23UpdateDosUti234(Arg6: Pointer; var Arg7; var Arg; var Arg2);
procedure DosUti23UpdateDosUti235(Arg2: Pointer);
function DosUti23GetDosUti232(Arg2: Pointer): Byte;
procedure DosUti23UpdateDosUti236(Arg2: Pointer);
procedure DosUti23UpdateDosUti237(Arg2: Pointer);
function DosUti23GetDosUti233(Arg2: Pointer): Byte;
procedure DosUti23UpdateDosUti238(Arg2: Pointer);
implementation

{$F+}
procedure UpdateDosUti23(var Arg; Arg2: Longint);
begin
  DosUti23UpdateDosUti23(Byte(Arg), Arg2, DosUArea3, DosUArea4, ClosArea60Word);
end;

{$F+}
procedure DosUti23UpdateDosUti23(var Arg3; Arg4: Longint; Arg: Word; Arg5: Word; Arg2: Word);
var
  Num: Longint;
  Value: Byte absolute Num;
begin
  UpdateAsynPro9(0);
  UpdateAsynPro6(Value, Arg4, Arg2);
  if AsynPro9GetAsynPro95 = 0 then
  begin
    if GetAsynPr11(Byte(Arg3), 35) = 0 then
    begin
      AsynPro6UpdateAsynPro6(Value);
      FaxCArea27(Arg4, 8);
    end
    else
    begin
      with PFields3(Pointer(Arg3))^ do
      begin
        FieldCount := Num;
        if GetAsynPr11(FieldValue3, 1024) = 0 then
        begin
          AsynPro6UpdateAsynPro6(Value);
          UpdateAsynPr11(Byte(Arg3), 35);
          FaxCArea27(PLongint(FieldPtr)^, 8);
        end
        else
        begin
          PFields(FieldPtr)^.v := 8;
          FieldWord := Arg;
          FieldWord2 := Arg5;
          FieldValue := DosUArea5Value;
          FieldValue2 := 0;
          FieldWord3 := DosUArea6;
          FieldWord4 := DosUArea8Word;
          PFields2(FieldPtr)^.v := DosUArea7;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure DosUti23UpdateDosUti232(var Arg2);
begin
  with PFields5(Pointer(Arg2))^ do
  begin
    AsynPro6UpdateAsynPro6(PByte(Pointer(Arg2))^);
    UpdateAsynPr11(PFields4(Pointer(Arg2))^.v, 1024);
    UpdateAsynPr11(Byte(Arg2), 35);
  end;
end;

{$F+}
procedure DosUti23UpdateDosUti233(Arg: Pointer; Arg2: Longint);
var
  Temp: TFields4 absolute Arg2;
  Num2: Word absolute Arg2;
begin
  with PFields6(Arg)^ do
  begin
    FieldWord := Temp.v;
    FieldWord2 := Num2;
  end;
end;

{$F+}
function GetDosUti23(Arg2: Pointer): Byte;
var
  Temp2: TByteArray9;
begin
  if PFields7(PPointer(PPointer(Arg2)^)^)^.v <> 0 then
  begin
    UpdateAsynPro9(2926);
    GetDosUti23 := 1;
  end
  else
  begin
    GetDosUti23 := 0;
  end;
end;

{$F+}
function DosUti23GetDosUti23(Arg: Pointer; var Arg2): Byte;
var
  Temp3: Byte;
  Value2: Byte;
  Num: TByteArray1;
begin
  with PFields9(Arg)^ do
  begin
    with PFields8(FieldPtr)^ do
    begin
      DosUti23GetDosUti23 := 0;
      Value2 := 0;
      repeat
        Temp3 := TItems(Arg2)[FieldWord6];
        { Test the selected bits. }
        if (Temp3 = 26) and (FlagIsSet(FieldWord5, 2048) <> 0) then
        begin
          DosUti23GetDosUti23 := 1;
          Exit;
        end;
        FaxCArea26(FieldCount2, Temp3);
        Inc(FieldWord6);
        Inc(FieldCount3);
        if FieldWord > 0 then
        begin
          AsynPro7UpdateAsynPro73(FieldWord);
          Inc(Value2);
          if Value2 > FieldWord4 then
          begin
            Exit;
          end;
        end;
        if (Temp3 = FieldValue) and (FieldWord2 > 0) then
        begin
          AsynPro7UpdateAsynPro73(FieldWord2);
          Inc(Value2);
          if Value2 > FieldWord4 then
          begin
            Exit;
          end;
        end;
      until FieldWord6 > FieldWord7;
    end;
  end;
  DosUti23GetDosUti23 := 1;
end;

{$F+}
procedure DosUti23UpdateDosUti234(Arg6: Pointer; var Arg7; var Arg; var Arg2);
var
  Temp3: Word;
begin
  with PFields11(Arg6)^ do
  begin
    with PFields10(FieldPtr)^ do
    begin
      for Temp3 := 1 to Word(Arg) do
      begin
        if TItems(Arg7)[Temp3] = 26 then
        begin
          Word(Arg) := Temp3;
          FieldValue2 := 1;
        end;
      end;
      Inc(FieldCount3, Word(Arg));
      Dec(FieldCount4, Word(Arg));
      if FieldCount4<0 then
      begin
        FieldPtr2 := nil;
      end;
      FieldCount5 := AsynPro7GetAsynPro73(FieldData);
    end;
  end;
end;

{$F+}
procedure DosUti23UpdateDosUti235(Arg2: Pointer);
begin
  with PFields14(Arg2)^ do
  begin
    with PFields13(FieldPtr)^ do
    begin
      FieldValue5 := 1;
      FieldWord9 := 0;
      PFields12(FieldPtr3)^.v := 1;
      UpdateAsynPro9(0);
      AsynPro6UpdateAsynPro618(Arg2);
      AsynPro6UpdateAsynPro616(Arg2);
      FieldValue2 := 0;
      FieldWord8 := 0;
      FieldValue5 := 1;
      if FieldData2(Longint(Arg2), FieldValue4) = 0 then
      begin
        AsynPro6UpdateAsynPro617(Arg2);
        PFields12(FieldPtr3)^.v := 0;
      end
      else
      begin
        FieldValue6 := 1;
        FieldValue7 := 0;
      end;
    end;
  end;
end;

{$F+}
function DosUti23GetDosUti232(Arg2: Pointer): Byte;
label Branch;
var
  Temp3: TByteArray1;
begin
  with PFields16(Arg2)^ do
  begin
    with PFields15(FieldPtr)^ do
    begin
      if GetDosUti23(Arg2) <> 0 then
      begin
        FieldValue7 := 5;
        FieldValue6 := 0;
      end;
      if (AsynPro7GetAsynPro72(FieldData5) <> 0) or (FieldValue6 <> 0) then
      begin
        FieldValue6 := 0;
        UpdateAsynPro7(FieldValue9, FieldWord12);
        AsynPro6UpdateAsynPro622(Arg2, 0, 0);
      end;
      case FieldValue7 of
        0:
          begin
            AsynPro6UpdateAsynPro618(Arg2);
            FieldValue11 := 0;
            FieldData3 := StriHelpGetStriHelp12(FieldText);
            FieldData4(Longint(Arg2), 4);
            AsynPro6SetReset2(Arg2);
            if AsynPro9GetAsynPro95 <> 0 then
            begin
              FieldValue7 := 5;
              goto Branch;
            end;
            FieldPtr4 := nil;
            FieldValue7 := 1;
            UpdateAsynPro7(FieldValue8, 1);
          end;
        1:
          begin
            FieldWord7 := FieldWord10;
            FieldValue11 := SeekAsynPro6(Arg2, PByte(FieldPtr5)^, FieldValue10);
            FieldValue7 := 2;
            UpdateAsynPro7(FieldValue12, FieldWord11);
            FieldWord6 := 1;
          end;
        2:
          begin
            if DosUti24GetDosUti243(FieldCount2) > FieldWord10 then
            begin
              FieldValue7 := 3;
            end
            else if AsynPro7GetAsynPro72(FieldData6) <> 0 then
            begin
              FaxCArea27(FieldCount2, 2921);
              FieldValue7 := 5;
            end;
          end;
        3:
          begin
            if FieldWord7 <= 0 then
            begin
              FieldValue7 := 5;
            end
            else if AsynPro9GetAsynPro95 = 0 then
            begin
              if DosUti23GetDosUti23(Arg2, PByte(FieldPtr5)^) <> 0 then
              begin
                if AsynPro9GetAsynPro95 <> 0 then
                begin
                  DosUti24UpdateDosUti2413(FieldCount2);
                  FieldValue7 := 5;
                  goto Branch;
                end;
                Inc(FieldWord8);
                Inc(FieldCount6, FieldWord10);
                if FieldValue11 <> 0 then
                begin
                  FieldValue7 := 4;
                  UpdateAsynPro7(FieldValue12, FieldWord11);
                end
                else
                begin
                  FieldValue7 := 1;
                end;
                FieldValue6 := 1;
                FieldCount5 := AsynPro7GetAsynPro73(FieldData);
              end;
            end
            else
            begin
              FieldValue7 := 5;
            end;
          end;
        4:
          begin
            if DosUti24GetDosUti242(FieldCount2) <= 1 then
            begin
              FieldValue7 := 5;
              UpdateAsynPro9(9908);
            end;
            if AsynPro7GetAsynPro72(FieldData6) <> 0 then
            begin
              FaxCArea27(FieldCount2, 12923);
              FieldValue7 := 5;
            end;
          end;
        5:
          begin
            if AsynPro9GetAsynPro95 = 9902 then
            begin
              DosUti24UpdateDosUti2412(FieldCount2);
            end;
            AsynPro6CloseClose(Arg2);
            if AsynPro9GetAsynPro95 = 9908 then
            begin
              UpdateAsynPro9(0);
              FieldData4(Longint(Arg2), 5);
            end
            else
            begin
              FieldData4(Longint(Arg2), 6);
            end;
            AsynPro6UpdateAsynPro617(Arg2);
            FieldValue7 := 6;
            PFields12(FieldPtr3)^.v := 0;
          end;
      end;
    end;
    Branch:
    case FieldValue7 of
      0, 1, 3, 5:
        begin
          DosUti23GetDosUti232 := 0;
        end;
      4, 2:
        begin
          DosUti23GetDosUti232 := 1;
        end;
      6:
        begin
          DosUti23GetDosUti232 := 2;
        end;
    end;
  end;
end;

{$F+}
procedure DosUti23UpdateDosUti236(Arg2: Pointer);
var
  Value3: Byte;
  Temp3: TByteArray1;
begin
  with PFields18(Arg2)^ do
  begin
    with PFields17(FieldPtr)^ do
    begin
      DosUti23UpdateDosUti235(Arg2);
      if AsynPro9GetAsynPro95 <> 0 then
      begin
        Exit;
      end;
      FieldValue7 := 0;
      repeat
        Value3 := DosUti23GetDosUti232(Arg2);
        if Value3 = 1 then
        begin
          FieldData7(Longint(Arg2));
        end;
      until Value3 = 2;
    end;
  end;
end;

{$F+}
procedure DosUti23UpdateDosUti237(Arg2: Pointer);
begin
  with PFields20(Arg2)^ do
  begin
    with PFields19(FieldPtr)^ do
    begin
      PFields12(FieldPtr3)^.v := 1;
      FieldValue13 := 0;
    end;
    UpdateAsynPro9(0);
    FieldValue14 := 0;
    FieldValue7 := 7;
  end;
  AsynPro6UpdateAsynPro618(Arg2);
  UpdateAsynPro9(0);
  AsynPro6UpdateAsynPro616(Arg2);
end;

{$F+}
function DosUti23GetDosUti233(Arg2: Pointer): Byte;
label Branch2;
var
  Temp3: Byte;
  Num: Word;
  Value4: Byte;
  Value5: Byte;
  Num3: Word;
  Value6: Byte;
  Temp2: TByteArray1;
  Value: Byte absolute Num;
begin
  with PFields23(Arg2)^ do
  begin
    with PFields22(FieldPtr)^ do
    begin
      if FieldValue7 <> 10 then
      begin
        if GetDosUti23(Arg2) <> 0 then
        begin
          FieldValue7 := 9;
          UpdateAsynPro9(9908);
          FieldValue6 := 0;
          Value6 := 1;
        end
        else
        begin
          Value6 := 0;
        end;
      end;
      if (FieldValue7 <> 10) and ((AsynPro7GetAsynPro72(FieldData5) <> 0) or (FieldValue6 <> 0)) then
      begin
        FieldValue6 := 0;
        UpdateAsynPro7(FieldValue9, FieldWord12);
        Num3 := AsynPro9GetAsynPro95;
        if AsynPro9GetAsynPro95 = 0 then
        begin
          UpdateAsynPro9(9918);
        end;
        AsynPro6UpdateAsynPro622(Arg2, 0, 0);
        UpdateAsynPro9(Num3);
      end;
      case FieldValue7 of
        7:
          begin
            if FieldValue4 = 0 then
            begin
              FaxCArea27(FieldCount2, 9917);
              FieldValue7 := 10;
              goto Branch2;
            end
            else
            begin
              if (Length(StriHelpGetStriHelp7(FieldText)) = 0) and (FieldValue15 <> 0) then
              begin
                FieldData3 := StriHelpGetStriHelp8(FieldText2)+FieldText;
              end;
              FieldData3 := StriHelpGetStriHelp12(FieldText);
            end;
            FieldData4(Longint(Arg2), 0);
            if FieldData8(Longint(Arg2)) = 0 then
            begin
              FaxCArea27(FieldCount2, 19919);
              FieldValue7 := 10;
              goto Branch2;
            end;
            AsynPro6SetClose(Arg2);
            if AsynPro9GetAsynPro95 <> 0 then
            begin
              FieldValue7 := 10;
              goto Branch2;
            end;
            FieldValue7 := 8;
            FieldPtr4 := nil;
            FieldWord8 := 1;
            UpdateAsynPro7(FieldValue12, FieldWord3);
            FieldValue14 := 1;
            FieldWord13 := 0;
            FieldValue6 := 1;
          end;
        8:
          begin
            while (ClosArea157(FieldCount2) <> 0) and (FieldWord13 < FieldWord10) do
            begin
              if FieldValue14 <> 0 then
              begin
                FieldValue14 := 0;
                UpdateAsynPro7(FieldValue8, 1);
              end;
              ClosArea156(FieldCount2, Temp3);
              Inc(FieldWord13);
              PFields21(FieldPtr5)^[FieldWord13] := Temp3;
            end;
            if FieldWord13 >= FieldWord10 then
            begin
              FieldValue7 := 9;
            end
            else if AsynPro7GetAsynPro72(FieldData6) <> 0 then
            begin
              FieldValue2 := 1;
              FieldValue7 := 9;
            end;
          end;
        9:
          begin
            Num := FieldWord13;
            DosUti23UpdateDosUti234(Arg2, PByte(FieldPtr5)^, Value, Value5);
            if (AsynPro9GetAsynPro95 = 0) or (AsynPro9GetAsynPro95 = 9908) then
            begin
              Value4 := AsynPro6GetAsynPro616(Arg2, PByte(FieldPtr5)^, Num);
              if AsynPro9GetAsynPro95 = 0 then
              begin
                Inc(FieldCount6, Num);
                UpdateAsynPro7(FieldValue12, FieldWord3);
                FieldValue6 := 1;
                FieldWord13 := 0;
                if (FieldValue2 <> 0) or (Value6 <> 0) then
                begin
                  FieldValue7 := 10;
                end
                else
                begin
                  FieldValue7 := 8;
                end;
              end
              else
              begin
                FieldValue7 := 10;
              end;
            end
            else
            begin
              FieldValue7 := 10;
            end;
          end;
        10:
          begin
            AsynPro6WriteClose(Arg2);
            FieldData4(Longint(Arg2), 1);
            AsynPro6UpdateAsynPro617(Arg2);
            PFields12(FieldPtr3)^.v := 0;
            FieldValue7 := 11;
            UpdateAsynPro9(0);
          end;
      end;
    end;
    Branch2:
    case FieldValue7 of
      7, 9, 10:
        begin
          DosUti23GetDosUti233 := 0;
        end;
      8:
        begin
          DosUti23GetDosUti233 := 1;
        end;
      11:
        begin
          DosUti23GetDosUti233 := 2;
        end;
    end;
  end;
end;

{$F+}
procedure DosUti23UpdateDosUti238(Arg2: Pointer);
var
  Value3: Byte;
  Temp3: TByteArray1;
begin
  with PFields24(Arg2)^ do
  begin
    with PFields17(FieldPtr)^ do
    begin
      DosUti23UpdateDosUti237(Arg2);
      if AsynPro9GetAsynPro95 <> 0 then
      begin
        Exit;
      end;
      repeat
        Value3 := DosUti23GetDosUti233(Arg2);
        if Value3 = 1 then
        begin
          FieldData7(Longint(Arg2));
        end;
      until Value3 = 2;
    end;
  end;
end;

end.
