{ Async Professional protocol. }
{$G+,A-}
unit AsynPro4;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti32, AsynPro9, AsynPro5, AsynPro6, DosUti24, AsynPro7, AsynPr11, StriHelp;
type
  TFields = record x: array[1..127] of Byte; v: Byte end;
  PFields = ^TFields;
  TFields2 = record x: array[1..26] of Byte; v: Byte end;
  PFields2 = ^TFields2;
  PLongint = ^Longint;
  TView = record case Byte of 0: (Filler: array[1..4] of Byte; FieldValue: Byte);
    1: (Filler2: array[1..17] of Byte; FieldValue2: Byte);
    2: (Filler3: array[1..22] of Byte; FieldValue3: Byte);
    3: (Filler4: array[1..363] of Byte; FieldValue4: Byte);
    4: (Filler5: array[1..366] of Byte; FieldWord: Word);
    5: (Filler6: array[1..368] of Byte; FieldWord2: Word);
    6: (Filler7: array[1..558] of Byte; FieldValue5: Byte) end;
  PFields3 = ^TView;
  TView2 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..5] of Byte; FieldValue6: Byte);
    2: (Filler3: array[1..6] of Byte; FieldValue7: Byte);
    3: (Filler4: array[1..7] of Byte; FieldValue8: Byte);
    4: (Filler5: array[1..8] of Byte; FieldValue9: Byte);
    5: (Filler6: array[1..9] of Byte; FieldValue10: Byte) end;
  PFields4 = ^TView2;
  PByte = ^Byte;
  TView3 = record case Byte of 0: (Filler: array[1..127] of Byte; FieldValue11: Byte) end;
  PFields5 = ^TView3;
  TFields3 = record x: array[1..107] of Byte; v: Byte end;
  PFields6 = ^TFields3;
  TView4 = record case Byte of 0: (FieldPtr2: Pointer);
    1: (Filler2: array[1..249] of Byte; FieldValue12: Byte);
    2: (Filler3: array[1..254] of Byte; FieldWord3: Word) end;
  PFields7 = ^TView4;
  TView5 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..41] of Byte; FieldValue13: Byte);
    2: (Filler3: array[1..126] of Byte; FieldValue14: Byte) end;
  PFields8 = ^TView5;
  TView6 = record case Byte of 0: (Filler: array[1..346] of Byte; FieldWord4: Word);
    1: (Filler2: array[1..348] of Byte; FieldWord5: Word) end;
  PFields9 = ^TView6;
  TView7 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..7] of Byte; FieldValue8: Byte) end;
  PFields10 = ^TView7;
  TItems = array[1..65000] of Byte;
  PFields11 = ^TItems;
  TView8 = record case Byte of 0: (FieldCount: Longint);
    1: (FieldPtr2: Pointer);
    2: (Filler3: array[1..5] of Byte; FieldCount2: Longint);
    3: (Filler4: array[1..9] of Byte; FieldCount3: Longint);
    4: (Filler5: array[1..22] of Byte; FieldValue3: Byte);
    5: (Filler6: array[1..27] of Byte; FieldWord6: Word);
    6: (Filler7: array[1..29] of Byte; FieldWord7: Word);
    7: (Filler8: array[1..31] of Byte; FieldWord8: Word);
    8: (Filler9: array[1..33] of Byte; FieldWord9: Word);
    9: (Filler10: array[1..35] of Byte; FieldWord10: Word);
    10: (Filler11: array[1..42] of Byte; FieldValue15: Byte);
    11: (Filler12: array[1..42] of Byte; FieldData: TStr79);
    12: (Filler13: array[1..122] of Byte; FieldData2: TCallBack61);
    13: (Filler14: array[1..326] of Byte; FieldData3: TCallBack52);
    14: (Filler15: array[1..338] of Byte; FieldCount4: Longint);
    15: (Filler16: array[1..342] of Byte; FieldPtr3: Pointer);
    16: (Filler17: array[1..350] of Byte; FieldValue16: Byte);
    17: (Filler18: array[1..358] of Byte; FieldPtr4: Pointer);
    18: (Filler19: array[1..362] of Byte; FieldValue17: Byte);
    19: (Filler20: array[1..370] of Byte; FieldValue18: Byte);
    20: (Filler21: array[1..370] of Byte; FieldData4: TByteArray8);
    21: (Filler22: array[1..378] of Byte; FieldValue19: Byte);
    22: (Filler23: array[1..379] of Byte; FieldWord11: Word);
    23: (Filler24: array[1..381] of Byte; FieldData5: TCallBack53);
    24: (Filler25: array[1..389] of Byte; FieldData6: TCallBack57) end;
  PFields12 = ^TView8;
  TView9 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldValue20: Byte);
    2: (Filler3: array[1..5] of Byte; FieldValue6: Byte);
    3: (Filler4: array[1..6] of Byte; FieldValue7: Byte);
    4: (Filler5: array[1..7] of Byte; FieldValue8: Byte);
    5: (Filler6: array[1..8] of Byte; FieldValue9: Byte);
    6: (Filler7: array[1..9] of Byte; FieldValue10: Byte);
    7: (Filler8: array[1..11] of Byte; FieldWord12: Word);
    8: (Filler9: array[1..17] of Byte; FieldValue21: Byte);
    9: (Filler10: array[1..17] of Byte; FieldData7: TByteArray8);
    10: (Filler11: array[1..30] of Byte; FieldWord13: Word);
    11: (Filler12: array[1..32] of Byte; FieldWord14: Word);
    12: (Filler13: array[1..40] of Byte; FieldValue22: Byte);
    13: (Filler14: array[1..41] of Byte; FieldValue13: Byte);
    14: (Filler15: array[1..42] of Byte; FieldValue23: Byte);
    15: (Filler16: array[1..42] of Byte; FieldText: String);
    16: (Filler17: array[1..122] of Byte; FieldCount5: Longint);
    17: (Filler18: array[1..126] of Byte; FieldValue14: Byte);
    18: (Filler19: array[1..127] of Byte; FieldPtr5: Pointer) end;
  PFields13 = ^TView9;
  TItems2 = array[0..64999] of Byte;
  TFields4 = record x: array[1..1] of Byte; v: Byte end;
  TView10 = record case Byte of 0: (Filler: array[1..334] of Byte; FieldData8: TCallBack58) end;
  PFields14 = ^TView10;
  TView11 = record case Byte of 0: (FieldPtr: Pointer) end;
  PFields15 = ^TView11;
  TView12 = record case Byte of 0: (FieldPtr2: Pointer);
    1: (Filler2: array[1..37] of Byte; FieldValue24: Byte);
    2: (Filler3: array[1..378] of Byte; FieldValue19: Byte) end;
  PFields16 = ^TView12;
  TView13 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..41] of Byte; FieldValue13: Byte) end;
  PFields17 = ^TView13;
  TView14 = record case Byte of 0: (FieldCount: Longint);
    1: (FieldPtr2: Pointer);
    2: (Filler3: array[1..5] of Byte; FieldCount2: Longint);
    3: (Filler4: array[1..5] of Byte; FieldPtr6: Pointer);
    4: (Filler5: array[1..13] of Byte; FieldData9: TCallBack62);
    5: (Filler6: array[1..22] of Byte; FieldValue3: Byte);
    6: (Filler7: array[1..23] of Byte; FieldWord15: Word);
    7: (Filler8: array[1..29] of Byte; FieldWord7: Word);
    8: (Filler9: array[1..31] of Byte; FieldWord8: Word);
    9: (Filler10: array[1..33] of Byte; FieldWord9: Word);
    10: (Filler11: array[1..42] of Byte; FieldValue15: Byte);
    11: (Filler12: array[1..42] of Byte; FieldText2: String);
    12: (Filler13: array[1..42] of Byte; FieldData: TStr79);
    13: (Filler14: array[1..258] of Byte; FieldText3: String);
    14: (Filler15: array[1..338] of Byte; FieldCount4: Longint);
    15: (Filler16: array[1..338] of Byte; FieldPtr7: Pointer);
    16: (Filler17: array[1..342] of Byte; FieldPtr3: Pointer);
    17: (Filler18: array[1..346] of Byte; FieldWord4: Word);
    18: (Filler19: array[1..350] of Byte; FieldValue16: Byte);
    19: (Filler20: array[1..358] of Byte; FieldPtr4: Pointer);
    20: (Filler21: array[1..362] of Byte; FieldValue17: Byte);
    21: (Filler22: array[1..370] of Byte; FieldValue18: Byte);
    22: (Filler23: array[1..370] of Byte; FieldData4: TByteArray8);
    23: (Filler24: array[1..378] of Byte; FieldValue19: Byte);
    24: (Filler25: array[1..379] of Byte; FieldWord11: Word);
    25: (Filler26: array[1..560] of Byte; FieldValue25: Byte) end;
  PFields18 = ^TView14;
  TView15 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..5] of Byte; FieldValue6: Byte);
    2: (Filler3: array[1..7] of Byte; FieldValue8: Byte);
    3: (Filler4: array[1..8] of Byte; FieldValue9: Byte);
    4: (Filler5: array[1..9] of Byte; FieldValue10: Byte);
    5: (Filler6: array[1..10] of Byte; FieldValue26: Byte);
    6: (Filler7: array[1..13] of Byte; FieldValue27: Byte);
    7: (Filler8: array[1..15] of Byte; FieldValue28: Byte);
    8: (Filler9: array[1..16] of Byte; FieldValue29: Byte);
    9: (Filler10: array[1..17] of Byte; FieldValue21: Byte);
    10: (Filler11: array[1..17] of Byte; FieldData7: TByteArray8);
    11: (Filler12: array[1..34] of Byte; FieldWord16: Word);
    12: (Filler13: array[1..36] of Byte; FieldWord17: Word);
    13: (Filler14: array[1..41] of Byte; FieldValue13: Byte);
    14: (Filler15: array[1..122] of Byte; FieldCount5: Longint);
    15: (Filler16: array[1..127] of Byte; FieldPtr5: Pointer);
    16: (Filler17: array[1..131] of Byte; FieldCount6: Longint);
    17: (Filler18: array[1..131] of Byte; FieldPtr8: Pointer) end;
  PFields19 = ^TView15;
var
  ClosArea60Word: Word absolute ClosArea60;
  YmodemDelayWord: Word absolute YmodemDelay;
procedure UpdateAsynPro4(var Arg; Arg2: Longint; Arg3: Byte; Arg4: Byte);
procedure AsynPro4UpdateAsynPro4(var Arg5; Arg6: Longint; Arg2: Byte; Arg3: Byte; Arg4: Word);
procedure AsynPro4UpdateAsynPro42(var Arg4);
procedure AsynPro4UpdateAsynPro43(Arg4: Pointer);
function GetAsynPro4(Arg4: Pointer): Byte;
procedure AsynPro4UpdateAsynPro44(Arg4: Pointer);
procedure AsynPro4UpdateAsynPro45(Arg4: Pointer);
function AsynPro4GetAsynPro4(Arg4: Pointer): Byte;
procedure AsynPro4UpdateAsynPro46(Arg4: Pointer);
implementation

{$F+}
procedure UpdateAsynPro4(var Arg; Arg2: Longint; Arg3: Byte; Arg4: Byte);
begin
  AsynPro4UpdateAsynPro4(Byte(Arg), Arg2, Arg3, Arg4, ClosArea60Word);
end;

{$F+}
procedure AsynPro4UpdateAsynPro4(var Arg5; Arg6: Longint; Arg2: Byte; Arg3: Byte; Arg4: Word);
var
  Total: Longint;
  Value: Byte absolute Total;
begin
  UpdateAsynPro9(0);
  Pointer(Arg5) := nil;
  UpdateAsynPro6(Value, Arg6, Arg4);
  if AsynPro9GetAsynPro95 = 0 then
  begin
    if GetAsynPr11(Byte(Arg5), 135) = 0 then
    begin
      AsynPro6UpdateAsynPro6(Value);
      FaxCArea27(Arg6, 8);
    end
    else if GetAsynPr11(PFields(Pointer(Arg5))^.v, 1024) = 0 then
    begin
      AsynPro6UpdateAsynPro6(Value);
      UpdateAsynPr11(Byte(Arg5), 135);
      FaxCArea27(Arg6, 8);
    end
    else if GetAsynPr11(PFields2(Pointer(Arg5))^.v, 1029) = 0 then
    begin
      AsynPro6UpdateAsynPro6(Value);
      UpdateAsynPr11(PFields(Pointer(Arg5))^.v, 1024);
      UpdateAsynPr11(Byte(Arg5), 135);
    end
    else
    begin
      PLongint(Pointer(Arg5))^ := Total;
      with PFields4(Pointer(Arg5))^ do
      begin
        with PFields3(FieldPtr)^ do
        begin
          FieldValue6 := Arg2;
          AsynPro5UpdateAsynPro53(Pointer(Arg5), Arg2);
          FieldValue7 := 91;
          FieldValue8 := AsynArea44;
          FieldValue9 := 1;
          FieldWord := AsynArea46;
          FieldWord2 := YmodemDelayWord;
          FieldValue3 := 3;
          FieldValue2 := 1;
          FieldValue10 := Arg3;
          if FieldValue10 <> 0 then
          begin
            FieldValue := 5;
            FieldWord2 := 0;
          end
          else
          begin
            FieldValue := 4;
          end;
          FieldValue4 := 0;
          FieldValue5 := 1;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro4UpdateAsynPro42(var Arg4);
begin
  with PFields5(Pointer(Arg4))^ do
  begin
    AsynPro6UpdateAsynPro6(PByte(Pointer(Arg4))^);
    UpdateAsynPr11(FieldValue11, 1024);
  end;
  UpdateAsynPr11(PFields2(Pointer(Arg4))^.v, 1029);
  UpdateAsynPr11(Byte(Arg4), 135);
end;

{$F+}
procedure AsynPro4UpdateAsynPro43(Arg4: Pointer);
begin
  with PFields8(Arg4)^ do
  begin
    with PFields7(FieldPtr)^ do
    begin
      FieldValue12 := 1;
      FieldWord3 := 0;
      FieldValue14 := 0;
      PFields6(FieldPtr2)^.v := 1;
    end;
    AsynPro6UpdateAsynPro618(Arg4);
    UpdateAsynPro9(9909);
    AsynPro6UpdateAsynPro616(Arg4);
    UpdateAsynPro9(0);
    FieldValue13 := 0;
  end;
end;

{$F+}
function GetAsynPro4(Arg4: Pointer): Byte;
var
  TextBuf: String;
  Value2: Byte;
  Num: Word;
  Temp: TStr67;
  Temp2: TStr8;
  Temp3: TStr4;
  Value3: Byte;
  Value4: Byte;
  Value5: Byte absolute TextBuf;
  Idx: Integer absolute Num;
  Temp4: TItems2 absolute TextBuf;
  Temp5: TFields4 absolute TextBuf;
  {$F+}
  function ClearAsynPro4: Byte;
  begin
    with PFields10(Arg4)^ do
    begin
      with PFields9(FieldPtr)^ do
      begin
        Inc(FieldWord4);
        Inc(FieldWord5);
        ClearAsynPro4 := Ord(FieldValue8 < FieldWord4);
      end;
    end;
  end;

begin
  with PFields13(Arg4)^ do
  begin
    with PFields12(FieldPtr)^ do
    begin
      if FieldValue13 <> 7 then
      begin
        if (FieldValue13 <> 9) and (FieldValue13 <> 8) and (AsynPro5GetAsynPro5(Arg4) <> 0) then
        begin
          FieldValue13 := 8;
          FieldData3(Longint(Arg4), 6);
        end;
        if (AsynPro7GetAsynPro72(FieldData4) <> 0) or (FieldValue19 <> 0) then
        begin
          FieldValue19 := 0;
          UpdateAsynPro7(FieldValue18, FieldWord11);
          AsynPro6UpdateAsynPro622(Arg4, 0, 0);
        end;
      end;
      case FieldValue13 of
        0:
          begin
            FieldValue13 := 1;
            FieldWord6 := 0;
            if AsynPro5GetAsynPro56(Arg4) = 0 then
            begin
              FieldValue13 := 8;
            end;
          end;
        1:
          begin
            if ClosArea157(FieldCount) <> 0 then
            begin
              if AsynPro5GetAsynPro52(Arg4) <> 0 then
              begin
                UpdateAsynPro7(FieldValue16, 1);
                UpdateAsynPro7(FieldValue21, FieldWord10);
                FieldValue13 := 2;
                if FieldValue10 <> 0 then
                begin
                  FieldValue8 := 0;
                end;
              end
              else if AsynPro9GetAsynPro95 = 9901 then
              begin
                FieldValue13 := 8;
              end
              else if AsynPro5GetAsynPro56(Arg4) = 0 then
              begin
                FieldValue13 := 8;
              end;
            end
            else if (AsynPro7GetAsynPro72(FieldData7) <> 0) and (AsynPro5GetAsynPro56(Arg4) = 0) then
            begin
              FieldValue13 := 8;
            end;
          end;
        2:
          begin
            if FieldData2(Longint(Arg4), FieldValue23) <> 0 then
            begin
              FieldData := StriHelpGetStriHelp12(FieldText);
              FillChar(PByte(FieldPtr5)^, 1024, 0);                   { Initialise the work area. }
              FSplit(FieldText, Temp, Temp2, Temp3);
              if FlagIsSet(FieldWord9, 1) <> 0 then
              begin
                TextBuf := FieldText;
              end
              else
              begin
                TextBuf := Temp2+Temp3;
              end;
              Value2 := Value5;
              for Idx := 1 to Value2 do
              begin
                Temp4[Num] := LoCaseB(Temp4[Num]);
                if Temp4[Num] = 92 then
                begin
                  Temp4[Num] := 47;
                end;
              end;
              Move(Temp5.v, PByte(FieldPtr5)^, Value2);               { Copy the data to the destination. }
              FieldData5(Longint(Arg4));
              if AsynPro9GetAsynPro95 = 0 then
              begin
                FieldCount5 := FieldCount2;
                Str(FieldCount2, TextBuf);
                Move(Temp5.v, PFields11(FieldPtr5)^[Value2 + 2], Value5);
                Inc(Value2, Value5);
                if FieldCount3<>0 then
                begin
                  TextBuf := ' '+AsynPro6GetAsynPro618(AsynPro6GetAsynPro620(FieldCount3));
                  { Copy the data to the destination. }
                  Move(Temp5.v, PFields11(FieldPtr5)^[Value2 + 2], Value5);
                  Value2 := Value2 + 2 + Value5;
                end;
                if Value2 <= 128 then
                begin
                  FieldWord7 := 128;
                  FieldValue6 := 0;
                  FieldValue20 := 1;
                end
                else
                begin
                  FieldWord7 := 1024;
                  FieldValue6 := 1;
                  FieldValue20 := 2;
                end;
                FieldCount2 := FieldWord7;
                FieldCount4 := FieldWord7;
                FieldPtr3 := nil;
                FieldPtr4 := nil;
                FieldValue15 := 0;
                FieldValue13 := 3;
                FieldWord13 := 0;
                FieldWord14 := 1;
              end
              else
              begin
                FaxCArea27(FieldCount, AsynPro9GetAsynPro95);
                AsynPro6UpdateAsynPro617(Arg4);
                FieldValue13 := 11;
                PFields6(FieldPtr2)^.v := 0;
              end;
            end
            else
            begin
              FieldValue13 := 8;
            end;
          end;
        3:
          begin
            FieldWord8 := 0;
            AsynPro5UpdateAsynPro57(Arg4, PByte(FieldPtr5)^, FieldWord7, 32);
            if AsynPro9GetAsynPro95 <> 0 then
            begin
              FieldValue13 := 8;
              GetAsynPro4 := 0;
              Exit;
            end;
            FieldValue14 := 1;
            FieldValue13 := 4;
            UpdateAsynPro7(FieldValue21, 1092);
          end;
        4:
          begin
            if (DosUti24GetDosUti242(FieldCount) <= 1) or (AsynPro7GetAsynPro72(FieldData7) <> 0) then
            begin
              UpdateAsynPro7(FieldValue21, FieldValue7);
              FieldValue13 := 5;
            end;
          end;
        5:
          begin
            if ClosArea157(FieldCount) <> 0 then
            begin
              if FieldValue10 <> 0 then
              begin
                FieldValue13 := 6;
              end
              else if AsynPro5GetAsynPro53(Arg4) <> 0 then
              begin
                FieldValue13 := 6;
              end
              else if ClearAsynPro4 <> 0 then
              begin
                FieldValue13 := 8;
              end
              else
              begin
                FieldValue13 := 3;
              end;
            end
            else if AsynPro7GetAsynPro72(FieldData7) <> 0 then
            begin
              if ClearAsynPro4 <> 0 then
              begin
                FieldValue13 := 8;
              end
              else
              begin
                FieldValue13 := 3;
              end;
            end;
          end;
        6:
          begin
            FieldPtr3 := nil;
            FieldPtr4 := nil;
            Inc(FieldValue17);
            FieldData := StriHelpGetStriHelp12(FieldText);
            FieldCount2 := FieldCount5;
            FieldCount4 := FieldCount5;
            FieldValue6 := 1;
            FieldWord7 := 1024;
            FieldValue20 := 2;
            FieldValue9 := 1;
            FieldValue3 := 1;
            FieldValue19 := 1;
            FieldValue22 := 0;
            FieldValue13 := 7;
            Value4 := 0;
          end;
        7:
          begin
            Value4 := AsynPro5GetAsynPro57(Arg4);
            if Value4 = 2 then
            begin
              if AsynPro9GetAsynPro95 = 0 then
              begin
                FieldValue13 := 0;
              end
              else
              begin
                FieldValue14 := 0;
                FieldValue13 := 8;
              end;
            end;
            PFields6(FieldPtr2)^.v := 1;
          end;
        8:
          begin
            FieldValue13 := 9;
            FieldData6(Longint(Arg4));
            if (AsynPro9GetAsynPro95 = 2926) or (AsynPro9GetAsynPro95 = 9902) then
            begin
              AsynPro6UpdateAsynPro617(Arg4);
              FieldValue13 := 11;
              PFields6(FieldPtr2)^.v := 0;
            end;
            if (FieldValue14 <> 0) and (FieldValue13 <> 11) then
            begin
              FillChar(PByte(FieldPtr5)^, 128, 0);                    { Initialise the work area. }
              FieldWord8 := 0;
              FieldValue6 := 0;
              FieldWord7 := 128;
              FieldValue20 := 1;
              FieldWord13 := 0;
              FieldWord14 := 1;
              AsynPro5UpdateAsynPro57(Arg4, PByte(FieldPtr5)^, FieldWord7, 32);
            end;
            UpdateAsynPro7(FieldValue21, FieldWord12);
          end;
        9:
          begin
            if (DosUti24GetDosUti242(FieldCount) <= 1) or (AsynPro7GetAsynPro72(FieldData7) <> 0) then
            begin
              FieldValue13 := 10;
              UpdateAsynPro7(FieldValue21, FieldValue7);
            end;
          end;
        10:
          begin
            if (ClosArea157(FieldCount) <> 0) or (AsynPro7GetAsynPro72(FieldData7) <> 0) then
            begin
              if ClosArea157(FieldCount) <> 0 then
              begin
                ClosArea156(FieldCount, Value3);
              end;
              FieldValue13 := 11;
              AsynPro6UpdateAsynPro617(Arg4);
              PFields6(FieldPtr2)^.v := 0;
            end;
          end;
      end;
    end;
    case FieldValue13 of
      7:
        begin
          GetAsynPro4 := Value4;
        end;
      0, 2, 3, 6, 8:
        begin
          GetAsynPro4 := 0;
        end;
      10, 9, 1, 4, 5:
        begin
          GetAsynPro4 := 1;
        end;
      11:
        begin
          GetAsynPro4 := 2;
        end;
    end;
  end;
end;

{$F+}
procedure AsynPro4UpdateAsynPro44(Arg4: Pointer);
var
  Value6: Byte;
begin
  with PFields15(Arg4)^ do
  begin
    with PFields14(FieldPtr)^ do
    begin
      AsynPro4UpdateAsynPro43(Arg4);
      if AsynPro9GetAsynPro95 <> 0 then
      begin
        Exit;
      end;
      repeat
        Value6 := GetAsynPro4(Arg4);
        if Value6 = 1 then
        begin
          FieldData8(Longint(Arg4));
        end;
      until Value6 = 2;
    end;
  end;
end;

{$F+}
procedure AsynPro4UpdateAsynPro45(Arg4: Pointer);
begin
  with PFields17(Arg4)^ do
  begin
    with PFields16(FieldPtr)^ do
    begin
      PFields6(FieldPtr2)^.v := 1;
      FieldValue24 := 0;
      AsynPro6UpdateAsynPro618(Arg4);
      AsynPro6UpdateAsynPro616(Arg4);
      FieldValue19 := 1;
    end;
    FieldValue13 := 12;
  end;
end;

{$F+}
function AsynPro4GetAsynPro4(Arg4: Pointer): Byte;
label Branch;
var
  Temp6: TStr67;
  Temp7: TStr8;
  Temp8: TStr4;
  Dispatch20: Byte;
  Temp9: TFile;
  TextBuf2: String;
  Total2: Longint;
  Num2: Word;
  Num3: Word;
  Num4: Word;
  Value7: Byte;
  Idx2: Integer;
  Num5: Word;
  Value8: Byte;
  Num6: Word;
  Num7: Word;
  Value9: Byte absolute Num2;
  Idx3: Integer absolute Num4;
  Idx4: Integer absolute Num3;
  Temp10: TItems2 absolute TextBuf2;
  Value10: Byte absolute TextBuf2;
  Value11: Byte absolute Num4;
  Num8: Word absolute Idx2;
  {$F+}
  function AsynPro4ClearReset: Byte;
  begin
    with PFields10(Arg4)^ do
    begin
      with PFields9(FieldPtr)^ do
      begin
        Inc(FieldWord4);
        Inc(FieldWord5);
        AsynPro4ClearReset := Ord(FieldValue8 < FieldWord4);
      end;
    end;
  end;

begin
  with PFields19(Arg4)^ do
  begin
    with PFields18(FieldPtr)^ do
    begin
      if FieldValue13 <> 20 then
      begin
        if AsynPro5GetAsynPro5(Arg4) <> 0 then
        begin
          FieldValue13 := 21;
        end;
        if (AsynPro7GetAsynPro72(FieldData4) <> 0) or (FieldValue19 <> 0) then
        begin
          FieldValue19 := 0;
          UpdateAsynPro7(FieldValue18, FieldWord11);
          if FieldValue17 <> 0 then
          begin
            AsynPro6UpdateAsynPro622(Arg4, 0, 0);
          end;
        end;
      end;
      case FieldValue13 of
        12:
          begin
            FieldPtr6 := nil;
            FieldPtr7 := nil;
            FieldPtr3 := nil;
            FieldPtr4 := nil;
            FieldWord8 := 0;
            FieldValue15 := 0;
            FillChar(PByte(FieldPtr5)^, 1024, 0);                     { Initialise the work area. }
            FieldValue3 := 3;
            FieldWord17 := 4;
            FieldValue6 := 0;
            Num2 := 128;
            FieldWord8 := 0;
            UpdateAsynPro7(FieldValue21, AsynArea53);
            FieldValue13 := 13;
          end;
        13:
          begin
            if AsynPro7GetAsynPro72(FieldData7) <> 0 then
            begin
              FieldValue27 := GetAsynPro5(Arg4);
              FaxCArea26(FieldCount, FieldValue27);
              FieldValue28 := 0;
              FieldValue29 := 0;
              FieldValue13 := 14;
              UpdateAsynPro7(FieldValue21, FieldWord15);
              FieldValue26 := 1;
            end;
          end;
        14:
          begin
            if ClosArea157(FieldCount) <> 0 then
            begin
              FieldValue13 := 15;
            end
            else if AsynPro7GetAsynPro72(FieldData7) <> 0 then
            begin
              if AsynPro4ClearReset <> 0 then
              begin
                FieldValue13 := 21;
              end
              else
              begin
                if FieldWord4 > 3 then
                begin
                  FieldValue3 := 1;
                  FieldValue27 := 21;
                  FieldWord17 := 3;
                end;
                FaxCArea26(FieldCount, FieldValue27);
                UpdateAsynPro7(FieldValue21, FieldWord15);
              end;
            end;
          end;
        15:
          begin
            if ClosArea157(FieldCount) <> 0 then
            begin
              if AsynPro5GetAsynPro55(Arg4, Dispatch20) <> 0 then
              begin
                case Dispatch20 of
                  1, 2:
                    begin
                      if Dispatch20 = 1 then
                      begin
                        FieldWord7 := 128;
                      end
                      else
                      begin
                        FieldWord7 := 1024;
                      end;
                      if FieldValue26 <> 0 then
                      begin
                        UpdateAsynPro7(FieldValue16, 1);
                      end;
                      FieldValue13 := 16;
                      FieldWord16 := 0;
                      if FieldValue10 <> 0 then
                      begin
                        FieldValue8 := 0;
                      end;
                    end;
                  24:
                    begin
                      FieldValue28 := 0;
                      Inc(FieldValue29);
                      if FieldValue29 > 2 then
                      begin
                        AsynPro5UpdateAsynPro55(Arg4);
                        FieldValue13 := 21;
                      end;
                    end;
                  4:
                    begin
                      FieldValue29 := 0;
                      Inc(FieldValue28);
                      if FieldValue28 = 1 then
                      begin
                        FaxCArea26(FieldCount, 21);
                      end
                      else
                      begin
                        FaxCArea26(FieldCount, 6);
                        FieldValue13 := 21;
                      end;
                    end;
                end;
              end;
            end
            else if AsynPro7GetAsynPro72(FieldData7) <> 0 then
            begin
              if AsynPro4ClearReset <> 0 then
              begin
                FieldValue13 := 21;
              end
              else
              begin
                DosUti24UpdateDosUti2412(FieldCount);
                FieldValue13 := 13;
              end;
            end;
          end;
        16:
          begin
            if ClosArea157(FieldCount) <> 0 then
            begin
              Num7 := 1;
              while (ClosArea157(FieldCount) <> 0) and (Num7 < 10) and (FieldWord7 + FieldWord17 > FieldWord16) do
              begin
                ClosArea156(FieldCount, Dispatch20);
                Inc(FieldWord16);
                Inc(Num7);
                PFields11(FieldPtr5)^[FieldWord16] := Dispatch20;
              end;
              if FieldWord7 + FieldWord17 <= FieldWord16 then
              begin
                FieldValue13 := 17;
              end
              else if AsynPro7GetAsynPro72(FieldData7) <> 0 then
              begin
                if AsynPro4ClearReset <> 0 then
                begin
                  FieldValue13 := 21;
                end
                else
                begin
                  FieldValue13 := 12;
                end;
              end;
            end;
          end;
        17:
          begin
            AsynPro5UpdateAsynPro510(Arg4, PByte(FieldPtr5)^, Value9, FieldValue27);
            Num6 := AsynPro9GetAsynPro95;
            AsynPro5UpdateAsynPro59(Arg4, FieldValue27);
            if Num6 = 0 then
            begin
              Value7 := 1;
              Num4 := 1;
              while (Idx3 < 129) and (Value7 <> 0) do
              begin
                if PFields11(FieldPtr5)^[Num4] <> 0 then
                begin
                  Value7 := 0;
                end;
                Inc(Num4);
              end;
              if Value7 <> 0 then
              begin
                FieldValue13 := 21;
                goto Branch;
              end;
              Num3 := 1;
              Num4 := 0;
              while (PFields11(FieldPtr5)^[Num3] <> 0) and (Idx4 < 255) do
              begin
                Inc(Num4);
                Temp10[Num4] := PFields11(FieldPtr5)^[Num3];
                Inc(Num3);
              end;
              Value10 := Value11;
              for Idx3 := 1 to Value10 do
              begin
                if Temp10[Num4] = 47 then
                begin
                  Temp10[Num4] := 92;
                end;
                Temp10[Num4] := StriHelpGetStriHelp10(Temp10[Num4]);
              end;
              FieldData := TextBuf2;
              FSplit(FieldText2, Temp6, Temp7, Temp8);                { Separate the drive, path, name and extension. }
              if FlagIsSet(FieldWord9, 2) = 0 then
              begin
                FieldData := StriHelpGetStriHelp8(FieldText3)+Temp7+Temp8;
              end;
              Num4 := 1;
              Inc(Num3);
              while (PFields11(FieldPtr5)^[Num3] <> 0) and (PFields11(FieldPtr5)^[Num3] <>
32) and (Idx3 <= 255) do
              begin
                Temp10[Num4] := PFields11(FieldPtr5)^[Num3];
                Inc(Num4);
                Inc(Num3);
              end;
              Dec(Num4);
              Value10 := Value11;
              if Value10 = 0 then
              begin
                FieldPtr6 := nil;
              end
              else
              begin
                Val(TextBuf2, FieldCount2, Idx2);                     { Read the number and return the error position. }
                if Num8 <> 0 then
                begin
                  FieldPtr6 := nil;
                end;
              end;
              FieldCount4 := FieldCount2;
              Num4 := 1;
              Inc(Num3);
              while (PFields11(FieldPtr5)^[Num3] <> 0) and (PFields11(FieldPtr5)^[Num3] <>
32) and (Idx3 <= 255) do
              begin
                Temp10[Num4] := PFields11(FieldPtr5)^[Num3];
                Inc(Num4);
                Inc(Num3);
              end;
              Dec(Num4);
              Value10 := Value11;
              if Value10 = 0 then
              begin
                FieldPtr8 := nil;
              end
              else
              begin
                FieldCount6 := AsynPro6GetAsynPro619(TextBuf2);
                if FieldCount6=0 then
                begin
                  FaxCArea27(FieldCount, 19913);
                  FieldPtr8 := nil;
                  FieldData9(Longint(Arg4), 0, 0);
                  UpdateAsynPro9(0);
                end;
              end;
              FieldPtr3 := nil;
              FieldPtr4 := nil;
              FieldValue3 := 3;
              FieldValue6 := 1;
              FieldWord7 := 1024;
              FieldValue9 := 1;
              FieldCount5 := FieldCount2;
              FieldValue13 := 19;
            end
            else if FieldValue10 <> 0 then
            begin
              FieldValue13 := 21;
            end
            else
            begin
              FieldValue13 := 14;
              UpdateAsynPro7(FieldValue21, FieldWord15);
            end;
          end;
        19:
          begin
            AsynPro5UpdateAsynPro513(Arg4);
            FieldValue13 := 20;
            Value8 := 0;
          end;
        20:
          begin
            Value8 := AsynPro5GetAsynPro59(Arg4);
            if Value8 = 2 then
            begin
              if AsynPro9GetAsynPro95 = 0 then
              begin
                FieldValue25 := FileMode;
                FileMode := 64;
                Assign(Temp9, FieldText2);                            { Associate the file with its DOS name. }
                Reset(Temp9, 1);
                FileMode := FieldValue25;
                if IOResult = 0 then
                begin
                  if FieldCount5<>0 then
                  begin
                    Total2 := FileSize(Temp9);
                    if Total2 - FieldCount5<1024 then
                    begin
                      Seek(Temp9, FieldCount5);                       { Position the file before the next transfer. }
                      Truncate(Temp9);
                      Num5 := IOResult;
                      if Num5 <> 0 then
                      begin
                        FaxCArea27(FieldCount, Num5 + 10000);
                        UpdateAsynPro9(0);
                      end;
                    end;
                  end;
                  if FieldCount6<>0 then
                  begin
                    FieldCount6 := AsynPro6GetAsynPro621(FieldCount6);
                    SetFTime(Temp9, FieldCount6);                     { Set the file date and time. }
                    Num5 := IOResult;
                    if Num5 <> 0 then
                    begin
                      FaxCArea27(FieldCount, Num5 + 10000);
                      UpdateAsynPro9(0);
                    end;
                  end;
                end;
                Close(Temp9);
                if IOResult <> 0 then                                 { Check the file operation. }
                begin
                end;
                FieldValue13 := 12;
                UpdateAsynPro7(FieldValue21, FieldWord15);
                FieldValue19 := 1;
              end
              else
              begin
                FieldValue13 := 21;
              end;
            end;
            PFields6(FieldPtr2)^.v := 1;
          end;
        21:
          begin
            AsynPro6UpdateAsynPro617(Arg4);
            FieldValue13 := 22;
            PFields6(FieldPtr2)^.v := 0;
          end;
      end;
    end;
    Branch:
    case FieldValue13 of
      20:
        begin
          AsynPro4GetAsynPro4 := Value8;
        end;
      12, 18, 17, 21, 19:
        begin
          AsynPro4GetAsynPro4 := 0;
        end;
      13, 14, 15, 16:
        begin
          AsynPro4GetAsynPro4 := 1;
        end;
      22:
        begin
          AsynPro4GetAsynPro4 := 2;
        end;
    end;
  end;
end;

{$F+}
procedure AsynPro4UpdateAsynPro46(Arg4: Pointer);
var
  Value6: Byte;
begin
  with PFields15(Arg4)^ do
  begin
    with PFields14(FieldPtr)^ do
    begin
      AsynPro4UpdateAsynPro45(Arg4);
      if AsynPro9GetAsynPro95 <> 0 then
      begin
        Exit;
      end;
      repeat
        Value6 := AsynPro4GetAsynPro4(Arg4);
        if Value6 = 1 then
        begin
          FieldData8(Longint(Arg4));
        end;
      until Value6 = 2;
    end;
  end;
end;

end.
