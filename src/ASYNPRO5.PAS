{ Async Professional protocol. }
{$G+,A-}
unit AsynPro5;
interface
uses TTypes, TermVars, Dos, TermCnst, AsynPro9, AsynPro6, DosUti24, AsynPro7, AsynPr11, StriHelp;
type
  TFields = record x: array[1..26] of Byte; v: Byte end;
  PFields = ^TFields;
  PLongint = ^Longint;
  TView = record case Byte of 0: (Filler: array[1..4] of Byte; FieldValue: Byte);
    1: (Filler2: array[1..22] of Byte; FieldValue2: Byte);
    2: (Filler3: array[1..363] of Byte; FieldValue3: Byte);
    3: (Filler4: array[1..366] of Byte; FieldWord: Word);
    4: (Filler5: array[1..368] of Byte; FieldWord2: Word) end;
  PFields2 = ^TView;
  TView2 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..5] of Byte; FieldValue4: Byte);
    2: (Filler3: array[1..6] of Byte; FieldValue5: Byte);
    3: (Filler4: array[1..7] of Byte; FieldValue6: Byte);
    4: (Filler5: array[1..8] of Byte; FieldValue7: Byte);
    5: (Filler6: array[1..9] of Byte; FieldValue8: Byte);
    6: (Filler7: array[1..11] of Byte; FieldWord3: Word) end;
  PFields3 = ^TView2;
  PByte = ^Byte;
  TItems = array[0..64999] of Byte;
  TView3 = record case Byte of 0: (Filler: array[1..4] of Byte; FieldValue: Byte);
    1: (Filler2: array[1..29] of Byte; FieldWord4: Word) end;
  PFields4 = ^TView3;
  TView4 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldValue9: Byte);
    2: (Filler3: array[1..5] of Byte; FieldValue4: Byte);
    3: (Filler4: array[1..9] of Byte; FieldValue8: Byte) end;
  PFields5 = ^TView4;
  TFields2 = record x: array[1..6] of Byte; v: Byte end;
  PFields6 = ^TFields2;
  TView5 = record case Byte of 0: (Filler: array[1..22] of Byte; FieldValue2: Byte) end;
  PFields7 = ^TView5;
  TView6 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..9] of Byte; FieldValue8: Byte) end;
  PFields8 = ^TView6;
  TView7 = record case Byte of 0: (FieldCount: Longint);
    1: (FieldPtr: Pointer);
    2: (Filler3: array[1..29] of Byte; FieldWord5: Word);
    3: (Filler4: array[1..364] of Byte; FieldWord6: Word) end;
  PFields9 = ^TView7;
  PPointer = ^Pointer;
  TFields3 = record x: array[1..121] of Byte; v: TCallBack34 end;
  PFields10 = ^TFields3;
  TView8 = record case Byte of 0: (FieldCount2: Longint);
    1: (Filler2: array[1..4] of Byte; FieldValue: Byte);
    2: (Filler3: array[1..22] of Byte; FieldValue2: Byte);
    3: (Filler4: array[1..346] of Byte; FieldWord7: Word);
    4: (Filler5: array[1..348] of Byte; FieldWord8: Word) end;
  PFields11 = ^TView8;
  TView9 = record case Byte of 0: (FieldCount2: Longint);
    1: (Filler2: array[1..29] of Byte; FieldWord4: Word);
    2: (Filler3: array[1..31] of Byte; FieldWord9: Word);
    3: (Filler4: array[1..338] of Byte; FieldCount3: Longint);
    4: (Filler5: array[1..338] of Byte; FieldPtr2: Pointer);
    5: (Filler6: array[1..342] of Byte; FieldCount4: Longint);
    6: (Filler7: array[1..346] of Byte; FieldWord7: Word);
    7: (Filler8: array[1..348] of Byte; FieldWord8: Word);
    8: (Filler9: array[1..350] of Byte; FieldData: TByteArray8);
    9: (Filler10: array[1..358] of Byte; FieldCount5: Longint);
    10: (Filler11: array[1..549] of Byte; FieldCount6: Longint) end;
  PFields12 = ^TView9;
  TView10 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..9] of Byte; FieldValue8: Byte);
    2: (Filler3: array[1..16] of Byte; FieldValue10: Byte);
    3: (Filler4: array[1..30] of Byte; FieldWord10: Word);
    4: (Filler5: array[1..32] of Byte; FieldWord11: Word) end;
  PFields13 = ^TView10;
  TItems2 = array[1..65000] of Byte;
  TView11 = record case Byte of 0: (FieldCount2: Longint);
    1: (FieldPtr3: Pointer);
    2: (Filler3: array[1..18] of Byte; FieldValue11: Byte);
    3: (Filler4: array[1..18] of Byte; FieldCount7: Longint);
    4: (Filler5: array[1..18] of Byte; FieldPtr4: Pointer);
    5: (Filler6: array[1..18] of Byte; FieldWord12: Word);
    6: (Filler7: array[1..19] of Byte; FieldValue12: Byte);
    7: (Filler8: array[1..22] of Byte; FieldValue2: Byte);
    8: (Filler9: array[1..29] of Byte; FieldIndex: Integer);
    9: (Filler10: array[1..29] of Byte; FieldWord4: Word);
    10: (Filler11: array[1..31] of Byte; FieldValue13: Byte);
    11: (Filler12: array[1..346] of Byte; FieldWord7: Word) end;
  PFields14 = ^TView11;
  TView12 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldValue9: Byte);
    2: (Filler3: array[1..5] of Byte; FieldValue4: Byte);
    3: (Filler4: array[1..7] of Byte; FieldValue6: Byte);
    4: (Filler5: array[1..32] of Byte; FieldWord11: Word) end;
  PFields15 = ^TView12;
  TView13 = record case Byte of 0: (FieldCount2: Longint);
    1: (Filler2: array[1..31] of Byte; FieldWord9: Word);
    2: (Filler3: array[1..346] of Byte; FieldWord7: Word) end;
  PFields16 = ^TView13;
  TView14 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..14] of Byte; FieldValue14: Byte) end;
  PFields17 = ^TView14;
  TView15 = record case Byte of 0: (FieldCount2: Longint);
    1: (Filler2: array[1..346] of Byte; FieldWord7: Word);
    2: (Filler3: array[1..348] of Byte; FieldWord8: Word) end;
  PFields18 = ^TView15;
  TView16 = record case Byte of 0: (FieldCount2: Longint) end;
  PFields19 = ^TView16;
  TView17 = record case Byte of 0: (FieldCount2: Longint);
    1: (Filler2: array[1..346] of Byte; FieldWord7: Word) end;
  PFields20 = ^TView17;
  TView18 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..15] of Byte; FieldValue15: Byte);
    2: (Filler3: array[1..16] of Byte; FieldValue10: Byte) end;
  PFields21 = ^TView18;
  TFields4 = record x: array[1..1] of Byte; v: Byte end;
  TFields5 = record x: array[1..2] of Byte; v: Byte end;
  TView19 = record case Byte of 0: (FieldCount2: Longint);
    1: (Filler2: array[1..18] of Byte; FieldValue11: Byte);
    2: (Filler3: array[1..18] of Byte; FieldCount7: Longint);
    3: (Filler4: array[1..18] of Byte; FieldPtr4: Pointer);
    4: (Filler5: array[1..18] of Byte; FieldWord12: Word);
    5: (Filler6: array[1..19] of Byte; FieldValue12: Byte);
    6: (Filler7: array[1..22] of Byte; FieldValue2: Byte);
    7: (Filler8: array[1..29] of Byte; FieldWord4: Word);
    8: (Filler9: array[1..31] of Byte; FieldValue13: Byte);
    9: (Filler10: array[1..31] of Byte; FieldWord9: Word);
    10: (Filler11: array[1..338] of Byte; FieldCount3: Longint);
    11: (Filler12: array[1..338] of Byte; FieldPtr2: Pointer);
    12: (Filler13: array[1..342] of Byte; FieldCount4: Longint);
    13: (Filler14: array[1..346] of Byte; FieldWord7: Word);
    14: (Filler15: array[1..348] of Byte; FieldWord8: Word);
    15: (Filler16: array[1..350] of Byte; FieldData: TByteArray8);
    16: (Filler17: array[1..358] of Byte; FieldCount5: Longint) end;
  PFields22 = ^TView19;
  TView20 = record case Byte of 0: (FieldPtr: Pointer) end;
  PFields23 = ^TView20;
  TView21 = record case Byte of 0: (FieldCount2: Longint);
    1: (Filler2: array[1..23] of Byte; FieldWord13: Word);
    2: (Filler3: array[1..25] of Byte; FieldWord14: Word);
    3: (Filler4: array[1..27] of Byte; FieldWord15: Word) end;
  PFields24 = ^TView21;
  TView22 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..17] of Byte; FieldValue16: Byte) end;
  PFields25 = ^TView22;
  TFields6 = record x: array[1..107] of Byte; v: Byte end;
  PFields26 = ^TFields6;
  TView23 = record case Byte of 0: (FieldPtr3: Pointer);
    1: (Filler2: array[1..22] of Byte; FieldValue2: Byte);
    2: (Filler3: array[1..42] of Byte; FieldValue17: Byte);
    3: (Filler4: array[1..122] of Byte; FieldData2: TCallBack61);
    4: (Filler5: array[1..249] of Byte; FieldValue18: Byte);
    5: (Filler6: array[1..254] of Byte; FieldWord16: Word);
    6: (Filler7: array[1..378] of Byte; FieldValue19: Byte) end;
  PFields27 = ^TView23;
  TView24 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..40] of Byte; FieldValue20: Byte) end;
  PFields28 = ^TView24;
  TFields7 = record x: array[1..8] of Byte; v: Word end;
  PFields29 = ^TFields7;
  TView25 = record case Byte of 0: (FieldCount2: Longint);
    1: (FieldPtr3: Pointer);
    2: (Filler3: array[1..27] of Byte; FieldWord15: Word);
    3: (Filler4: array[1..29] of Byte; FieldWord4: Word);
    4: (Filler5: array[1..31] of Byte; FieldWord9: Word);
    5: (Filler6: array[1..35] of Byte; FieldWord17: Word);
    6: (Filler7: array[1..42] of Byte; FieldText: String);
    7: (Filler8: array[1..42] of Byte; FieldData3: TStr79);
    8: (Filler9: array[1..326] of Byte; FieldData4: TCallBack52);
    9: (Filler10: array[1..346] of Byte; FieldWord7: Word);
    10: (Filler11: array[1..348] of Byte; FieldWord8: Word);
    11: (Filler12: array[1..350] of Byte; FieldValue21: Byte);
    12: (Filler13: array[1..364] of Byte; FieldWord18: Word);
    13: (Filler14: array[1..370] of Byte; FieldValue22: Byte);
    14: (Filler15: array[1..370] of Byte; FieldData5: TByteArray8);
    15: (Filler16: array[1..378] of Byte; FieldValue19: Byte);
    16: (Filler17: array[1..379] of Byte; FieldWord19: Word);
    17: (Filler18: array[1..381] of Byte; FieldData6: TCallBack53);
    18: (Filler19: array[1..385] of Byte; FieldData7: TCallBack56);
    19: (Filler20: array[1..389] of Byte; FieldData8: TCallBack57);
    20: (Filler21: array[1..549] of Byte; FieldPtr5: Pointer) end;
  PFields30 = ^TView25;
  TView26 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..6] of Byte; FieldValue5: Byte);
    2: (Filler3: array[1..7] of Byte; FieldValue6: Byte);
    3: (Filler4: array[1..8] of Byte; FieldValue7: Byte);
    4: (Filler5: array[1..9] of Byte; FieldValue8: Byte);
    5: (Filler6: array[1..11] of Byte; FieldWord3: Word);
    6: (Filler7: array[1..16] of Byte; FieldValue10: Byte);
    7: (Filler8: array[1..17] of Byte; FieldValue16: Byte);
    8: (Filler9: array[1..17] of Byte; FieldData9: TByteArray8);
    9: (Filler10: array[1..25] of Byte; FieldValue23: Byte);
    10: (Filler11: array[1..26] of Byte; FieldPtr6: Pointer);
    11: (Filler12: array[1..30] of Byte; FieldWord10: Word);
    12: (Filler13: array[1..32] of Byte; FieldWord11: Word);
    13: (Filler14: array[1..38] of Byte; FieldValue24: Byte);
    14: (Filler15: array[1..38] of Byte; FieldWord20: Word);
    15: (Filler16: array[1..40] of Byte; FieldValue20: Byte) end;
  PFields31 = ^TView26;
  TView27 = record case Byte of 0: (Filler: array[1..334] of Byte; FieldData10: TCallBack58) end;
  PFields32 = ^TView27;
  TView28 = record case Byte of 0: (FieldPtr3: Pointer);
    1: (Filler2: array[1..37] of Byte; FieldValue25: Byte);
    2: (Filler3: array[1..378] of Byte; FieldValue19: Byte) end;
  PFields33 = ^TView28;
  TView29 = record case Byte of 0: (FieldPtr3: Pointer) end;
  PFields34 = ^TView29;
  TView30 = record case Byte of 0: (Filler: array[1..346] of Byte; FieldWord7: Word);
    1: (Filler2: array[1..348] of Byte; FieldWord8: Word) end;
  PFields35 = ^TView30;
  TView31 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..7] of Byte; FieldValue6: Byte) end;
  PFields36 = ^TView31;
  PFields37 = ^TItems2;
  TView32 = record case Byte of 0: (FieldCount2: Longint);
    1: (Filler2: array[1..22] of Byte; FieldValue2: Byte);
    2: (Filler3: array[1..23] of Byte; FieldWord13: Word);
    3: (Filler4: array[1..29] of Byte; FieldWord4: Word);
    4: (Filler5: array[1..31] of Byte; FieldWord9: Word);
    5: (Filler6: array[1..42] of Byte; FieldValue17: Byte);
    6: (Filler7: array[1..42] of Byte; FieldText: String);
    7: (Filler8: array[1..42] of Byte; FieldData3: TStr79);
    8: (Filler9: array[1..258] of Byte; FieldValue26: Byte);
    9: (Filler10: array[1..258] of Byte; FieldText2: String);
    10: (Filler11: array[1..326] of Byte; FieldData4: TCallBack52);
    11: (Filler12: array[1..330] of Byte; FieldData11: TCallBack54);
    12: (Filler13: array[1..346] of Byte; FieldWord7: Word);
    13: (Filler14: array[1..350] of Byte; FieldValue21: Byte);
    14: (Filler15: array[1..363] of Byte; FieldValue3: Byte);
    15: (Filler16: array[1..370] of Byte; FieldValue22: Byte);
    16: (Filler17: array[1..370] of Byte; FieldData5: TByteArray8);
    17: (Filler18: array[1..378] of Byte; FieldValue19: Byte);
    18: (Filler19: array[1..379] of Byte; FieldWord19: Word);
    19: (Filler20: array[1..393] of Byte; FieldData12: TCallBack55);
    20: (Filler21: array[1..397] of Byte; FieldData13: TCallBack59);
    21: (Filler22: array[1..401] of Byte; FieldData14: TCallBack60);
    22: (Filler23: array[1..549] of Byte; FieldCount6: Longint);
    23: (Filler24: array[1..549] of Byte; FieldPtr5: Pointer) end;
  PFields38 = ^TView32;
  TView33 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..6] of Byte; FieldValue5: Byte);
    2: (Filler3: array[1..7] of Byte; FieldValue6: Byte);
    3: (Filler4: array[1..9] of Byte; FieldValue8: Byte);
    4: (Filler5: array[1..10] of Byte; FieldValue27: Byte);
    5: (Filler6: array[1..13] of Byte; FieldValue28: Byte);
    6: (Filler7: array[1..15] of Byte; FieldValue15: Byte);
    7: (Filler8: array[1..16] of Byte; FieldValue10: Byte);
    8: (Filler9: array[1..17] of Byte; FieldValue16: Byte);
    9: (Filler10: array[1..17] of Byte; FieldData9: TByteArray8);
    10: (Filler11: array[1..26] of Byte; FieldPtr6: Pointer);
    11: (Filler12: array[1..34] of Byte; FieldWord21: Word);
    12: (Filler13: array[1..36] of Byte; FieldWord22: Word);
    13: (Filler14: array[1..40] of Byte; FieldValue20: Byte) end;
  PFields39 = ^TView33;
var
  ClosArea60Word: Word absolute ClosArea60;
  YmodemDelayWord: Word absolute YmodemDelay;
  XmodemRetriesView: TItems absolute XmodemRetries;
  XmodemChecksView: TItems absolute XmodemChecks;
  XmodemLimitsView: TItems absolute XmodemLimits;
procedure UpdateAsynPro5(var Arg; Arg2: Longint; Arg3: Byte; Arg4: Byte);
procedure AsynPro5UpdateAsynPro5(var Arg5; Arg6: Longint; Arg2: Byte; Arg3: Byte; Arg4: Word);
procedure AsynPro5UpdateAsynPro52(var Arg4);
procedure AsynPro5UpdateAsynPro53(Arg3: Pointer; Arg4: Byte);
procedure AsynPro5UpdateAsynPro54(Arg3: Pointer; Arg4: Byte);
function GetAsynPro5(Arg4: Pointer): Byte;
procedure AsynPro5UpdateAsynPro55(Arg4: Pointer);
procedure AsynPro5UpdateAsynPro56(Arg4: Pointer);
function AsynPro5GetAsynPro5(Arg4: Pointer): Byte;
function AsynPro5GetAsynPro52(Arg4: Pointer): Byte;
function AsynPro5GetAsynPro53(Arg4: Pointer): Byte;
procedure AsynPro5UpdateAsynPro57(Arg: Pointer; var Arg2; Arg3: Word; Arg4: Word);
procedure AsynPro5UpdateAsynPro58(Arg3: Pointer; Arg4: Byte);
function AsynPro5GetAsynPro54(Arg4: Pointer): Byte;
procedure AsynPro5UpdateAsynPro59(Arg3: Pointer; Arg4: Byte);
function AsynPro5GetAsynPro55(Arg2: Pointer; var Arg4): Byte;
procedure AsynPro5UpdateAsynPro510(Arg7: Pointer; var Arg; var Arg2; var Arg4);
function AsynPro5GetAsynPro56(Arg4: Pointer): Byte;
procedure AsynPro5UpdateAsynPro511(Arg4: Pointer);
function AsynPro5GetAsynPro57(Arg4: Pointer): Byte;
procedure AsynPro5UpdateAsynPro512(Arg4: Pointer);
procedure AsynPro5UpdateAsynPro513(Arg4: Pointer);
function AsynPro5GetAsynPro59(Arg4: Pointer): Byte;
procedure AsynPro5UpdateAsynPro515(Arg4: Pointer);
implementation

{$F+}
procedure UpdateAsynPro5(var Arg; Arg2: Longint; Arg3: Byte; Arg4: Byte);
begin
  AsynPro5UpdateAsynPro5(Byte(Arg), Arg2, Arg3, Arg4, ClosArea60Word);
end;

{$F+}
procedure AsynPro5UpdateAsynPro5(var Arg5; Arg6: Longint; Arg2: Byte; Arg3: Byte; Arg4: Word);
var
  Num: Longint;
  Value: Byte absolute Num;
begin
  UpdateAsynPro9(0);
  Pointer(Arg5) := nil;
  UpdateAsynPro6(Value, Arg6, Arg4);
  if AsynPro9GetAsynPro95 = 0 then
  begin
    if GetAsynPr11(Byte(Arg5), 41) = 0 then
    begin
      AsynPro6UpdateAsynPro6(Value);
      FaxCArea27(Arg6, 8);
    end
    else if GetAsynPr11(PFields(Pointer(Arg5))^.v, 1029) = 0 then
    begin
      AsynPro6UpdateAsynPro6(Value);
      UpdateAsynPr11(Byte(Arg5), 41);
    end
    else
    begin
      PLongint(Pointer(Arg5))^ := Num;
      with PFields3(Pointer(Arg5))^ do
      begin
        with PFields2(FieldPtr)^ do
        begin
          FieldValue4 := Arg2;
          FieldValue5 := 91;
          FieldValue6 := AsynArea44;
          FieldValue7 := 1;
          FieldWord := AsynArea46;
          FieldWord2 := YmodemDelayWord;
          FieldWord3 := AsynArea45;
          FieldValue8 := Arg3;
          if FieldValue8 <> 0 then
          begin
            FieldValue3 := 0;
            FieldValue4 := 1;
            FieldWord2 := 0;
          end;
          FieldValue2 := 3;
          FieldValue := 1;
        end;
        AsynPro5UpdateAsynPro53(Pointer(Arg5), FieldValue4);
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro5UpdateAsynPro52(var Arg4);
begin
  AsynPro6UpdateAsynPro6(PByte(Pointer(Arg4))^);
  UpdateAsynPr11(PFields(Pointer(Arg4))^.v, 1029);
  UpdateAsynPr11(Byte(Arg4), 41);
end;

{$F+}
procedure AsynPro5UpdateAsynPro53(Arg3: Pointer; Arg4: Byte);
var
  Value2: Shortint;
  Value3: Byte absolute Value2;
begin
  with PFields5(Arg3)^ do
  begin
    with PFields4(FieldPtr)^ do
    begin
      case FieldValue of
        0, 2, 3, 1:
          begin
            Value3 := 1;
          end;
      else
        Value3 := 0;
      end;
      FieldValue4 := Arg4;
      if FieldValue4 <> 0 then
      begin
        FieldWord4 := 1024;
        FieldValue9 := 2;
        if FieldValue8 <> 0 then
        begin
          FieldValue := XmodemRetriesView[Value2];
        end
        else
        begin
          FieldValue := XmodemChecksView[Value2];
        end;
      end
      else
      begin
        FieldWord4 := 128;
        FieldValue9 := 1;
        FieldValue := XmodemLimitsView[Value2];
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro5UpdateAsynPro54(Arg3: Pointer; Arg4: Byte);
begin
  PFields6(Arg3)^.v := Arg4;
end;

{$F+}
function GetAsynPro5(Arg4: Pointer): Byte;
begin
  with PFields8(Arg4)^ do
  begin
    with PFields7(FieldPtr)^ do
    begin
      if FieldValue8 <> 0 then
      begin
        GetAsynPro5 := 71;
      end
      else if FieldValue2 = 3 then
      begin
        GetAsynPro5 := 67;
      end
      else
      begin
        GetAsynPro5 := 21;
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro5UpdateAsynPro55(Arg4: Pointer);
var
  Value4: TByteArray8;
  Temp: Word;
  Value5: Byte;
  Num2: Word;
  Value6: Byte absolute Value4;
begin
  with PFields9(PPointer(Arg4)^)^ do
  begin
    Num2 := AsynPro9GetAsynPro95;
    DosUti24UpdateDosUti2413(FieldCount);
    FaxCArea26(FieldCount, 24);
    FaxCArea26(FieldCount, 24);
    FaxCArea26(FieldCount, 24);
    UpdateAsynPro7(Value6, 3);
    while (AsynPro9GetAsynPro95 = 0) and (DosUti24GetDosUti242(FieldCount) <> 0) and (GetDosUti24(FieldPtr, Value4) = 0)
  do
    begin
    end;
    Temp := FieldWord5 div FieldWord6 * 18;
    if Temp = 0 then
    begin
      Temp := 9;
    end;
    UpdateAsynPro7(Value6, Temp);
    repeat
      if ClosArea157(FieldCount) <> 0 then
      begin
        ClosArea156(FieldCount, Value5);
      end;
    until AsynPro7GetAsynPro72(Value4) <> 0;
  end;
  if Num2 = 0 then
  begin
    UpdateAsynPro9(9902);
  end
  else
  begin
    UpdateAsynPro9(Num2);
  end;
end;

{$F+}
procedure AsynPro5UpdateAsynPro56(Arg4: Pointer);
var
  Value7: Word;
begin
  Value7 := AsynPro9GetAsynPro95;
  AsynPro5UpdateAsynPro55(Arg4);
  FaxCArea27(PLongint(PPointer(Arg4)^)^, 9902);
  AsynPro6UpdateAsynPro617(Arg4);
  if Value7 <> 2926 then
  begin
    UpdateAsynPro9(Value7);
  end;
end;

{$F+}
function AsynPro5GetAsynPro5(Arg4: Pointer): Byte;
var
  Temp: TByteArray9;
begin
  if PFields10(PPointer(PPointer(Arg4)^)^)^.v <> 0 then
  begin
    UpdateAsynPro9(2926);
    AsynPro5UpdateAsynPro56(Arg4);
    AsynPro5GetAsynPro5 := 1;
  end
  else
  begin
    AsynPro5GetAsynPro5 := 0;
  end;
end;

{$F+}
function AsynPro5GetAsynPro52(Arg4: Pointer): Byte;
var
  Value7: Byte;
begin
  with PFields8(Arg4)^ do
  begin
    with PFields11(FieldPtr)^ do
    begin
      ClosArea156(FieldCount2, Value7);
      if AsynPro9GetAsynPro95 <> 0 then
      begin
        Inc(FieldWord7);
        Inc(FieldWord8);
      end
      else
      begin
        case Value7 of
          24:
            begin
              FaxCArea27(FieldCount2, 9901);
            end;
          21:
            begin
              FieldValue2 := 1;
            end;
          67:
            begin
              FieldValue2 := 3;
              if FieldValue = 0 then
              begin
                FieldValue := 1;
              end;
            end;
          71:
            begin
              FieldValue8 := 1;
              FieldValue2 := 3;
            end;
        else
          Inc(FieldWord7);
          Inc(FieldWord8);
          UpdateAsynPro9(9914);
        end;
      end;
    end;
  end;
  AsynPro5GetAsynPro52 := Ord(AsynPro9GetAsynPro95 = 0);
end;

{$F+}
function AsynPro5GetAsynPro53(Arg4: Pointer): Byte;
var
  Value7: Byte;
begin
  with PFields13(Arg4)^ do
  begin
    with PFields12(FieldPtr)^ do
    begin
      if FieldValue8 <> 0 then
      begin
        UpdateAsynPro9(0);
        Inc(FieldCount4, FieldWord4);
        Dec(FieldCount3, FieldWord4);
        if FieldCount3<0 then
        begin
          FieldPtr2 := nil;
        end;
        FieldCount5 := AsynPro7GetAsynPro73(FieldData);
        Inc(FieldWord9);
        Inc(FieldCount6, FieldWord4);
        if ClosArea157(FieldCount2) <> 0 then
        begin
          ClosArea156(FieldCount2, Value7);
          if Value7 = 24 then
          begin
            FaxCArea27(FieldCount2, 9902);
          end;
        end;
        AsynPro5GetAsynPro53 := Ord(AsynPro9GetAsynPro95 = 0);
      end
      else
      begin
        ClosArea156(FieldCount2, Value7);
        if Value7 <> 24 then
        begin
          FieldValue10 := 0;
        end;
        if AsynPro9GetAsynPro95 = 0 then
        begin
          case Value7 of
            6:
              begin
                Dec(FieldWord10, FieldWord4);
                Inc(FieldWord11, FieldWord4);
                Inc(FieldCount4, FieldWord4);
                Dec(FieldCount3, FieldWord4);
                if FieldCount3<0 then
                begin
                  FieldPtr2 := nil;
                end;
                FieldCount5 := AsynPro7GetAsynPro73(FieldData);
                Inc(FieldWord9);
                Inc(FieldCount6, FieldWord4);
              end;
            24:
              begin
                Inc(FieldValue10);
                if FieldValue10 >= 2 then
                begin
                  FaxCArea27(FieldCount2, 9902);
                end;
              end;
          else
            Inc(FieldWord7);
            Inc(FieldWord8);
            FaxCArea27(FieldCount2, 19914);
          end;
        end
        else
        begin
          Inc(FieldWord7);
          Inc(FieldWord8);
        end;
        AsynPro5GetAsynPro53 := Ord(AsynPro9GetAsynPro95 = 0);
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro5UpdateAsynPro57(Arg: Pointer; var Arg2; Arg3: Word; Arg4: Word);
var
  Value7: Integer;
  Value8: Byte;
  Value9: TByteArray2;
  Value10: Byte absolute Value9;
begin
  with PFields15(Arg)^ do
  begin
    with PFields14(FieldPtr)^ do
    begin
      if FieldValue6 < FieldWord7 then
      begin
        if (FieldValue4 <> 0) and (FieldWord4 = 1024) then
        begin
          FieldWord4 := 128;
          FieldValue9 := 1;
          FieldWord7 := 0;
        end
        else
        begin
          AsynPro5UpdateAsynPro55(Arg);
          FaxCArea27(FieldCount2, 9920);
          Exit;
        end;
      end;
      FaxCArea26(FieldCount2, FieldValue9);
      Value8 := FieldValue13;
      FaxCArea26(FieldCount2, Value8);
      FaxCArea26(FieldCount2, not Value8);
      FieldPtr4 := nil;
      DosUti24UpdateDosUti2411(FieldPtr3, TItems2(Arg2)[FieldWord11], FieldWord4, Value10);
      if FieldValue2 = 3 then
      begin
        for Value7 := 1 to FieldIndex do
        begin
          FieldCount7 := AsynPro9GetAsynPro92(TItems2(Arg2)[Word(Longint(FieldWord11) + (Value7 - 1))], FieldWord12);
        end;
      end
      else
      begin
        for Value7 := 1 to FieldIndex do
        begin
          FieldCount7 := AsynPro9GetAsynPro9(TItems2(Arg2)[Word(Longint(FieldWord11) + (Value7 - 1))], FieldWord12);
        end;
      end;
      if FieldValue2 = 3 then
      begin
        FieldCount7 := AsynPro9GetAsynPro92(0, FieldWord12);
        FieldCount7 := AsynPro9GetAsynPro92(0, FieldWord12);
        FaxCArea26(FieldCount2, FieldValue12);
        FaxCArea26(FieldCount2, FieldValue11);
      end
      else
      begin
        FaxCArea26(FieldCount2, FieldValue11);
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro5UpdateAsynPro58(Arg3: Pointer; Arg4: Byte);
begin
  UpdateAsynPro9(0);
  with PFields17(Arg3)^ do
  begin
    with PFields16(FieldPtr)^ do
    begin
      if Arg4 <> 0 then
      begin
        FieldWord7 := 0;
        FieldValue14 := 0;
        Dec(FieldWord9);
      end;
      FaxCArea26(FieldCount2, 4);
    end;
  end;
end;

{$F+}
function AsynPro5GetAsynPro54(Arg4: Pointer): Byte;
var
  Value7: Byte;
begin
  with PFields17(Arg4)^ do
  begin
    with PFields18(FieldPtr)^ do
    begin
      ClosArea156(FieldCount2, Value7);
      if AsynPro9GetAsynPro95 = 0 then
      begin
        case Value7 of
          6:
            begin
              AsynPro5GetAsynPro54 := 1;
              UpdateAsynPro9(9908);
            end;
          24:
            begin
              AsynPro5GetAsynPro54 := 1;
              UpdateAsynPro9(9902);
            end;
          21:
            begin
              AsynPro5GetAsynPro54 := 0;
              Inc(FieldValue14);
              if FieldValue14 >= 3 then
              begin
                Inc(FieldWord7);
                Inc(FieldWord8);
              end;
            end;
        else
          AsynPro5GetAsynPro54 := 0;
          Inc(FieldWord7);
          Inc(FieldWord8);
        end;
      end
      else
      begin
        AsynPro5GetAsynPro54 := 0;
        Inc(FieldWord7);
        Inc(FieldWord8);
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro5UpdateAsynPro59(Arg3: Pointer; Arg4: Byte);
begin
  with PFields8(Arg3)^ do
  begin
    with PFields19(FieldPtr)^ do
    begin
      if (FieldValue8 = 0) or (Arg4 <> 6) then
      begin
        FaxCArea26(FieldCount2, Arg4);
      end;
    end;
  end;
end;

{$F+}
function AsynPro5GetAsynPro55(Arg2: Pointer; var Arg4): Byte;
begin
  UpdateAsynPro9(0);
  AsynPro5GetAsynPro55 := 0;
  with PFields21(Arg2)^ do
  begin
    with PFields20(FieldPtr)^ do
    begin
      FieldWord7 := 0;
      while ClosArea157(FieldCount2) <> 0 do
      begin
        ClosArea156(FieldCount2, Byte(Arg4));
        if AsynPro9GetAsynPro95 = 0 then
        begin
          case Byte(Arg4) of
            1, 2, 4, 24:
              begin
                AsynPro5GetAsynPro55 := 1;
                Break;
              end;
          else
            FaxCArea27(FieldCount2, 19914);
            FieldValue15 := 0;
            FieldValue10 := 0;
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro5UpdateAsynPro510(Arg7: Pointer; var Arg; var Arg2; var Arg4);
var
  Value2: Byte;
  Value7: Byte;
  Temp2: TByteArray4;
  Num3: Byte;
  Value4: Byte;
  Num4: Word absolute Temp2;
begin
  UpdateAsynPro9(0);
  with PFields23(Arg7)^ do
  begin
    with PFields22(FieldPtr)^ do
    begin
      Byte(Arg4) := 21;
      Value2 := Byte(Arg);
      Value7 := TFields4(Arg).v;
      if not Value2 <> Value7 then
      begin
        Inc(FieldWord7);
        Inc(FieldWord8);
        DosUti24UpdateDosUti2412(FieldCount2);
        AsynPro5UpdateAsynPro55(Arg7);
        FaxCArea27(FieldCount2, 9904);
      end
      else
      begin
        FieldPtr4 := nil;
        for Num4 := 3 to FieldWord4 + 2 do
        begin
          if FieldValue2 = 3 then
          begin
            FieldCount7 := AsynPro9GetAsynPro92(TItems2(Arg)[Num4], FieldWord12);
          end
          else
          begin
            FieldCount7 := AsynPro9GetAsynPro9(TItems2(Arg)[Num4], FieldWord12);
          end;
        end;
        if FieldValue2 = 3 then
        begin
          FieldCount7 := AsynPro9GetAsynPro92(0, FieldWord12);
          FieldCount7 := AsynPro9GetAsynPro92(0, FieldWord12);
          Num3 := TItems2(Arg)[FieldWord4 + 3];
          Value4 := TItems2(Arg)[FieldWord4 + 4];
        end
        else
        begin
          Value4 := TItems2(Arg)[FieldWord4 + 3];
        end;
        if FieldValue2 = 3 then
        begin
          if (Num3 <> FieldValue12) or (Value4 <> FieldValue11) then
          begin
            Inc(FieldWord7);
            Inc(FieldWord8);
            DosUti24UpdateDosUti2412(FieldCount2);
            FaxCArea27(FieldCount2, 19915);
            Exit;
          end;
        end
        else if Value4 <> FieldValue11 then
        begin
          Inc(FieldWord7);
          Inc(FieldWord8);
          DosUti24UpdateDosUti2412(FieldCount2);
          FaxCArea27(FieldCount2, 19915);
          Exit;
        end;
        if Lo(FieldWord9 - 1) = Value2 then
        begin
          Byte(Arg4) := 6;
          FieldWord7 := 0;
          FaxCArea27(FieldCount2, 19903);
        end
        else if Value2 <> FieldValue13 then
        begin
          AsynPro5UpdateAsynPro55(Arg7);
          FaxCArea27(FieldCount2, 9904);
        end
        else
        begin
          Byte(Arg4) := 6;
          UpdateAsynPro9(0);
          Move(TFields5(Arg).v, Byte(Arg), FieldWord4);               { Copy the data to the destination. }
          Inc(FieldWord9);
          Inc(FieldCount4, FieldWord4);
          Dec(FieldCount3, FieldWord4);
          if FieldCount3<0 then
          begin
            FieldPtr2 := nil;
          end;
          FieldCount5 := AsynPro7GetAsynPro73(FieldData);
          FieldWord7 := 0;
          Word(Arg2) := FieldWord4;
        end;
      end;
    end;
  end;
end;

{$F+}
function AsynPro5GetAsynPro56(Arg4: Pointer): Byte;
begin
  with PFields25(Arg4)^ do
  begin
    with PFields24(FieldPtr)^ do
    begin
      UpdateAsynPro7(FieldValue16, FieldWord13);
      Inc(FieldWord15);
      if FieldWord15 > FieldWord14 then
      begin
        AsynPro5GetAsynPro56 := 0;
        FaxCArea27(FieldCount2, 2923);
      end
      else
      begin
        AsynPro5GetAsynPro56 := 1;
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro5UpdateAsynPro511(Arg4: Pointer);
begin
  with PFields28(Arg4)^ do
  begin
    with PFields27(FieldPtr)^ do
    begin
      FieldValue18 := 1;
      FieldWord16 := 0;
      PFields26(FieldPtr3)^.v := 1;
      AsynPro6UpdateAsynPro618(Arg4);
      FieldValue2 := 1;
      AsynPro6UpdateAsynPro616(Arg4);
      if FieldData2(Longint(Arg4), FieldValue17) = 0 then
      begin
        AsynPro6UpdateAsynPro617(Arg4);
        PFields26(FieldPtr3)^.v := 0;
      end
      else
      begin
        FieldValue19 := 1;
        FieldValue20 := 0;
        UpdateAsynPro9(0);
      end;
    end;
  end;
end;

{$F+}
function AsynPro5GetAsynPro57(Arg4: Pointer): Byte;
label Branch;
var
  Value7: TByteArray1;
begin
  with PFields31(Arg4)^ do
  begin
    with PFields30(FieldPtr)^ do
    begin
      if AsynPro5GetAsynPro5(Arg4) <> 0 then
      begin
        FieldValue20 := 11;
      end
      else if (AsynPro7GetAsynPro72(FieldData5) <> 0) or (FieldValue19 <> 0) then
      begin
        FieldValue19 := 0;
        UpdateAsynPro7(FieldValue22, FieldWord19);
        AsynPro6UpdateAsynPro622(Arg4, 0, 0);
      end;
      case FieldValue20 of
        0:
          begin
            AsynPro6UpdateAsynPro618(Arg4);
            FieldValue23 := 0;
            FieldData3 := StriHelpGetStriHelp12(FieldText);
            FieldData4(Longint(Arg4), 4);
            FieldData6(Longint(Arg4));
            if AsynPro9GetAsynPro95 <> 0 then
            begin
              FieldValue20 := 11;
              goto Branch;
            end;
            FieldWord9 := FieldValue7;
            if DosUti24GetDosUti24(FieldCount2) > 1 then
            begin
              DosUti24UpdateDosUti2412(FieldCount2);
            end;
            FieldValue20 := 1;
            FieldWord15 := 0;
            if AsynPro5GetAsynPro56(Arg4) = 0 then
            begin
              FieldValue20 := 11;
            end;
          end;
        1:
          begin
            if ClosArea157(FieldCount2) <> 0 then
            begin
              if AsynPro5GetAsynPro52(Arg4) <> 0 then
              begin
                UpdateAsynPro7(FieldValue21, 1);
                UpdateAsynPro7(FieldValue16, FieldWord17);
                FieldValue20 := 2;
                FieldPtr5 := nil;
                if FieldValue8 <> 0 then
                begin
                  FieldValue6 := 0;
                end;
              end
              else if AsynPro9GetAsynPro95 = 9901 then
              begin
                FieldValue20 := 11;
              end
              else if AsynPro5GetAsynPro56(Arg4) = 0 then
              begin
                FieldValue20 := 11;
              end;
            end
            else if (AsynPro7GetAsynPro72(FieldData9) <> 0) and (AsynPro5GetAsynPro56(Arg4) = 0) then
            begin
              FieldValue20 := 11;
            end;
          end;
        2:
          begin
            FieldWord20 := FieldWord4;
            FieldWord10 := FieldWord4;
            FieldWord11 := 1;
            FieldWord7 := 0;
            FieldValue23 := FieldData7(Longint(Arg4), PByte(FieldPtr6)^, FieldValue24);
            if AsynPro9GetAsynPro95 = 0 then
            begin
              FieldValue20 := 3;
              UpdateAsynPro7(FieldValue16, FieldWord17);
            end
            else
            begin
              FieldValue20 := 11;
            end;
          end;
        3:
          begin
            if FieldWord4 + 5 < DosUti24GetDosUti243(FieldCount2) then
            begin
              FieldValue20 := 4;
            end
            else if AsynPro7GetAsynPro72(FieldData9) <> 0 then
            begin
              FaxCArea27(FieldCount2, 2921);
              FieldValue20 := 11;
            end;
          end;
        4:
          begin
            if FieldWord20 <= 0 then
            begin
              FieldValue20 := 8;
            end
            else if AsynPro9GetAsynPro95 = 0 then
            begin
              AsynPro5UpdateAsynPro57(Arg4, PByte(FieldPtr6)^, FieldWord4, 32);
              if AsynPro9GetAsynPro95 <> 0 then
              begin
                DosUti24UpdateDosUti2413(FieldCount2);
                FieldValue20 := 11;
              end;
              if FieldValue8 <> 0 then
              begin
                FieldValue20 := 6;
              end
              else
              begin
                FieldValue20 := 5;
                UpdateAsynPro7(FieldValue16, 1092);
              end;
              FieldValue19 := 1;
            end;
          end;
        5:
          begin
            if (DosUti24GetDosUti242(FieldCount2) <= 1) or (AsynPro7GetAsynPro72(FieldData9) <> 0) then
            begin
              UpdateAsynPro7(FieldValue16, FieldValue5);
              FieldValue20 := 6;
            end;
          end;
        6:
          begin
            if (ClosArea157(FieldCount2) <> 0) or (FieldValue8 <> 0) then
            begin
              if AsynPro5GetAsynPro53(Arg4) <> 0 then
              begin
                if FieldValue23 <> 0 then
                begin
                  FieldValue20 := 7;
                  UpdateAsynPro7(FieldValue16, AsynPro7GetAsynPro7(PFields29(FieldPtr3)^.v div FieldWord18) * 2);
                end
                else
                begin
                  FieldValue20 := 2;
                end;
              end
              else if AsynPro9GetAsynPro95 = 9902 then
              begin
                DosUti24UpdateDosUti2413(FieldCount2);
                FieldValue20 := 11;
              end
              else if FieldValue10 > 0 then
              begin
                FieldValue20 := 6;
              end
              else
              begin
                FieldValue20 := 3;
                UpdateAsynPro9(0);
              end;
            end
            else if AsynPro7GetAsynPro72(FieldData9) <> 0 then
            begin
              FieldValue20 := 4;
              Inc(FieldWord7);
              Inc(FieldWord8);
            end;
          end;
        7:
          begin
            if (DosUti24GetDosUti242(FieldCount2) <= 1) or (AsynPro7GetAsynPro72(FieldData9) <> 0) then
            begin
              FieldValue20 := 8;
            end;
          end;
        8:
          begin
            AsynPro5UpdateAsynPro58(Arg4, 1);
            if FieldValue8 <> 0 then
            begin
              UpdateAsynPro7(FieldValue16, FieldValue5 + FieldWord3);
            end
            else
            begin
              UpdateAsynPro7(FieldValue16, FieldValue5);
            end;
            FieldValue20 := 10;
          end;
        9:
          begin
            AsynPro5UpdateAsynPro58(Arg4, 0);
            UpdateAsynPro7(FieldValue16, FieldValue5);
            if FieldValue6 >= FieldWord7 then
            begin
              FieldValue20 := 10;
            end
            else
            begin
              FieldValue20 := 11;
              FaxCArea27(FieldCount2, 9920);
            end;
          end;
        10:
          begin
            if ClosArea157(FieldCount2) <> 0 then
            begin
              if AsynPro5GetAsynPro54(Arg4) <> 0 then
              begin
                FieldValue20 := 11;
              end
              else
              begin
                FieldValue20 := 9;
              end;
            end
            else if AsynPro7GetAsynPro72(FieldData9) <> 0 then
            begin
              FieldValue20 := 9;
            end;
          end;
        11:
          begin
            if AsynPro9GetAsynPro95 = 9902 then
            begin
              DosUti24UpdateDosUti2412(FieldCount2);
            end;
            FieldData8(Longint(Arg4));
            if AsynPro9GetAsynPro95 = 9908 then
            begin
              UpdateAsynPro9(0);
              FieldData4(Longint(Arg4), 5);
            end
            else
            begin
              FieldData4(Longint(Arg4), 6);
            end;
            AsynPro6UpdateAsynPro617(Arg4);
            FieldValue20 := 12;
            PFields26(FieldPtr3)^.v := 0;
          end;
      end;
    end;
    Branch:
    case FieldValue20 of
      0, 2, 4, 8, 9, 11:
        begin
          AsynPro5GetAsynPro57 := 0;
        end;
      7, 1, 3, 5, 6, 10:
        begin
          AsynPro5GetAsynPro57 := 1;
        end;
      12:
        begin
          AsynPro5GetAsynPro57 := 2;
        end;
    end;
  end;
end;

{$F+}
procedure AsynPro5UpdateAsynPro512(Arg4: Pointer);
var
  Value2: Byte;
begin
  with PFields28(Arg4)^ do
  begin
    with PFields32(FieldPtr)^ do
    begin
      AsynPro5UpdateAsynPro511(Arg4);
      if AsynPro9GetAsynPro95 <> 0 then
      begin
        Exit;
      end;
      FieldValue20 := 0;
      repeat
        Value2 := AsynPro5GetAsynPro57(Arg4);
        if Value2 = 1 then
        begin
          FieldData10(Longint(Arg4));
        end;
      until Value2 = 2;
    end;
  end;
end;

{$F+}
procedure AsynPro5UpdateAsynPro513(Arg4: Pointer);
begin
  with PFields28(Arg4)^ do
  begin
    with PFields33(FieldPtr)^ do
    begin
      PFields26(FieldPtr3)^.v := 1;
      FieldValue25 := 0;
      FieldValue20 := 13;
      FieldValue19 := 1;
    end;
  end;
  UpdateAsynPro9(0);
  AsynPro6UpdateAsynPro618(Arg4);
end;

{$F+}
function AsynPro5GetAsynPro59(Arg4: Pointer): Byte;
label Branch2;
var
  Value7: Byte;
  Num: Word;
  Value9: Byte;
  Num3: Word;
  Num5: Word;
  Value: Byte absolute Num;
  {$F+}
  procedure AsynPro5UpdateAsynPro514(InnerArg: Word);
  begin
    with PFields28(Arg4)^ do
    begin
      with PFields34(FieldPtr)^ do
      begin
        AsynPro6UpdateAsynPro617(Arg4);
        FieldValue20 := 20;
        PFields26(FieldPtr3)^.v := 0;
      end;
    end;
  end;

  {$F+}
  function AsynPro5GetAsynPro58: Byte;
  begin
    with PFields36(Arg4)^ do
    begin
      with PFields35(FieldPtr)^ do
      begin
        Inc(FieldWord7);
        Inc(FieldWord8);
        if FieldValue6 < FieldWord7 then
        begin
          AsynPro5GetAsynPro58 := 1;
          FaxCArea27(PLongint(PPointer(Arg4)^)^, 2923);
        end
        else
        begin
          AsynPro5GetAsynPro58 := 0;
        end;
      end;
    end;
  end;

begin
  with PFields39(Arg4)^ do
  begin
    with PFields38(FieldPtr)^ do
    begin
      if AsynPro5GetAsynPro5(Arg4) <> 0 then
      begin
        FieldValue20 := 19;
      end;
      case FieldValue20 of
        13:
          begin
            UpdateAsynPro9(9909);
            AsynPro6UpdateAsynPro616(Arg4);
            if FieldValue17 = 0 then
            begin
              FaxCArea27(FieldCount2, 9917);
              AsynPro5UpdateAsynPro514(1);
              goto Branch2;
            end
            else
            begin
              if (Length(StriHelpGetStriHelp7(FieldText)) = 0) and (FieldValue26 <> 0) then
              begin
                FieldData3 := StriHelpGetStriHelp8(FieldText2)+FieldText;
              end;
              FieldData3 := StriHelpGetStriHelp12(FieldText);
            end;
            FieldData4(Longint(Arg4), 0);
            if FieldData11(Longint(Arg4)) = 0 then
            begin
              AsynPro5UpdateAsynPro55(Arg4);
              FaxCArea27(FieldCount2, 19919);
              FieldValue20 := 18;
              goto Branch2;
            end;
            FieldData12(Longint(Arg4));
            if AsynPro9GetAsynPro95 <> 0 then
            begin
              AsynPro5UpdateAsynPro55(Arg4);
              FieldValue20 := 19;
              goto Branch2;
            end;
            FieldValue28 := GetAsynPro5(Arg4);
            FieldPtr5 := nil;
            FieldValue20 := 14;
            AsynPro5UpdateAsynPro59(Arg4, FieldValue28);
            FieldWord9 := 1;
            FieldValue15 := 0;
            FieldValue10 := 0;
            UpdateAsynPro7(FieldValue16, FieldWord13);
            FieldValue27 := 1;
            if FieldValue2 = 3 then
            begin
              FieldWord22 := 4;
            end
            else
            begin
              FieldWord22 := 3;
            end;
          end;
        14:
          begin
            if ClosArea157(FieldCount2) <> 0 then
            begin
              FieldValue20 := 15;
            end
            else if AsynPro7GetAsynPro72(FieldData9) <> 0 then
            begin
              if AsynPro5GetAsynPro58 <> 0 then
              begin
                FieldValue20 := 19;
              end
              else
              begin
                if (FieldValue28 = 67) and (FieldWord7 > 3) then
                begin
                  FieldValue28 := 21;
                  FieldWord7 := 0;
                  Dec(FieldWord22);
                  FieldValue2 := 1;
                end;
                FaxCArea26(FieldCount2, FieldValue28);
                UpdateAsynPro7(FieldValue16, FieldWord13);
              end;
            end;
          end;
        15:
          begin
            if ClosArea157(FieldCount2) <> 0 then
            begin
              if FieldValue27 <> 0 then
              begin
                UpdateAsynPro7(FieldValue21, 0);
                FieldValue27 := 0;
                if FieldValue8 <> 0 then
                begin
                  FieldValue6 := 0;
                end;
              end;
              if AsynPro5GetAsynPro55(Arg4, Value7) <> 0 then
              begin
                case Value7 of
                  1, 2:
                    begin
                      if Value7 = 1 then
                      begin
                        FieldWord4 := 128;
                      end
                      else
                      begin
                        FieldWord4 := 1024;
                      end;
                      FieldValue20 := 16;
                      UpdateAsynPro7(FieldValue16, FieldValue5);
                      FieldWord21 := 0;
                    end;
                  24:
                    begin
                      FieldValue15 := 0;
                      Inc(FieldValue10);
                      if FieldValue10 > 2 then
                      begin
                        AsynPro5UpdateAsynPro55(Arg4);
                        FieldValue20 := 19;
                      end;
                    end;
                  4:
                    begin
                      FieldValue10 := 0;
                      Inc(FieldValue15);
                      if FieldValue15 > FieldValue3 then
                      begin
                        FaxCArea26(FieldCount2, 6);
                        FieldValue20 := 19;
                        UpdateAsynPro9(9908);
                      end
                      else
                      begin
                        FaxCArea26(FieldCount2, 21);
                        FieldValue20 := 15;
                        UpdateAsynPro7(FieldValue16, FieldValue5);
                      end;
                    end;
                end;
              end
              else if AsynPro5GetAsynPro58 = 0 then
              begin
                DosUti24UpdateDosUti2412(FieldCount2);
                FaxCArea26(FieldCount2, 21);
              end
              else
              begin
                FieldValue20 := 19;
              end;
            end
            else if AsynPro7GetAsynPro72(FieldData9) <> 0 then
            begin
              if FieldValue15 <> 0 then
              begin
                FaxCArea26(FieldCount2, 6);
                FieldValue20 := 19;
                UpdateAsynPro9(9908);
              end
              else if (AsynPro5GetAsynPro58 <> 0) or (FieldValue10 <> 0) then
              begin
                FieldValue20 := 19;
              end
              else
              begin
                FieldValue20 := 14;
                AsynPro5UpdateAsynPro59(Arg4, FieldValue28);
                UpdateAsynPro7(FieldValue16, FieldValue5);
              end;
            end;
          end;
        16:
          begin
            Num5 := 1;
            while (ClosArea157(FieldCount2) <> 0) and (Num5 < 10) and (FieldWord4 + FieldWord22 > FieldWord21) do
            begin
              ClosArea156(FieldCount2, Value7);
              Inc(FieldWord21);
              Inc(Num5);
              PFields37(FieldPtr6)^[FieldWord21] := Value7;
              UpdateAsynPro7(FieldValue16, FieldValue5);
            end;
            if FieldWord4 + FieldWord22 <= FieldWord21 then
            begin
              FieldValue20 := 17;
            end
            else if AsynPro7GetAsynPro72(FieldData9) <> 0 then
            begin
              FaxCArea27(FieldCount2, 12923);
              FaxCArea26(FieldCount2, 21);
              FieldValue20 := 15;
              UpdateAsynPro7(FieldValue16, FieldValue5);
            end;
          end;
        17:
          begin
            AsynPro5UpdateAsynPro510(Arg4, PByte(FieldPtr6)^, Value, FieldValue28);
            Num3 := AsynPro9GetAsynPro95;
            AsynPro5UpdateAsynPro59(Arg4, FieldValue28);
            if Num3 = 0 then
            begin
              Value9 := FieldData13(Longint(Arg4), PByte(FieldPtr6)^, Num);
              if AsynPro9GetAsynPro95 = 0 then
              begin
                Inc(FieldCount6, Num);
              end
              else
              begin
                AsynPro5UpdateAsynPro55(Arg4);
                FieldValue20 := 19;
                goto Branch2;
              end;
              FieldValue20 := 15;
              UpdateAsynPro7(FieldValue16, FieldValue5);
              FieldValue19 := 1;
            end
            else
            begin
              UpdateAsynPro9(Num3);
              if (AsynPro9GetAsynPro95 = 9904) or (FieldValue8 <> 0) then
              begin
                if FieldValue8 <> 0 then
                begin
                  AsynPro5UpdateAsynPro55(Arg4);
                end;
                DosUti24UpdateDosUti2413(FieldCount2);
                FieldValue20 := 19;
                goto Branch2;
              end
              else
              begin
                FieldValue20 := 14;
                FieldValue19 := 1;
                UpdateAsynPro7(FieldValue16, FieldWord13);
                goto Branch2;
              end;
            end;
          end;
        18:
          begin
            FieldData14(Longint(Arg4));
            FieldData4(Longint(Arg4), 3);
            AsynPro5UpdateAsynPro514(1);
            goto Branch2;
          end;
        19:
          begin
            FieldData14(Longint(Arg4));
            if AsynPro9GetAsynPro95 = 9908 then
            begin
              UpdateAsynPro9(0);
              FieldData4(Longint(Arg4), 1);
            end
            else
            begin
              FieldData4(Longint(Arg4), 2);
            end;
            AsynPro5UpdateAsynPro514(1);
            goto Branch2;
          end;
      end;
      if (AsynPro7GetAsynPro72(FieldData5) <> 0) or (FieldValue19 <> 0) then
      begin
        FieldValue19 := 0;
        UpdateAsynPro7(FieldValue22, FieldWord19);
        AsynPro6UpdateAsynPro622(Arg4, 0, 0);
      end;
    end;
    Branch2:
    case FieldValue20 of
      13, 18, 17, 19:
        begin
          AsynPro5GetAsynPro59 := 0;
        end;
      14, 15, 16:
        begin
          AsynPro5GetAsynPro59 := 1;
        end;
      20:
        begin
          AsynPro5GetAsynPro59 := 2;
        end;
    end;
  end;
end;

{$F+}
procedure AsynPro5UpdateAsynPro515(Arg4: Pointer);
var
  Value2: Byte;
begin
  with PFields23(Arg4)^ do
  begin
    with PFields32(FieldPtr)^ do
    begin
      AsynPro5UpdateAsynPro513(Arg4);
      if AsynPro9GetAsynPro95 <> 0 then
      begin
        Exit;
      end;
      repeat
        Value2 := AsynPro5GetAsynPro59(Arg4);
        if Value2 = 1 then
        begin
          FieldData10(Longint(Arg4));
        end;
      until Value2 = 2;
    end;
  end;
end;

end.
