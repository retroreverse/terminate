{ Async Professional protocol. }
{$G+,A-}
unit AsynPro6;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti32, AsynPro9, AsynPr10, DosUti24, AsynPr11, StriHelp;
type
  TFields = record x: array[1..22] of Byte; v: Longint end;
  PFields = ^TFields;
  TView = record case Byte of 0: (FieldCount: Longint);
    1: (FieldPtr: Pointer);
    2: (Filler: array[1..5] of Byte; FieldPtr2: Pointer);
    3: (Filler2: array[1..9] of Byte; FieldPtr3: Pointer);
    4: (Filler3: array[1..13] of Byte; FieldPtr4: Pointer);
    5: (Filler4: array[1..17] of Byte; FieldValue: Byte);
    6: (Filler5: array[1..22] of Byte; FieldValue2: Byte);
    7: (Filler6: array[1..23] of Byte; FieldCount2: Longint);
    8: (Filler7: array[1..29] of Byte; FieldWord: Word);
    9: (Filler8: array[1..33] of Byte; FieldWord2: Word);
    10: (Filler9: array[1..35] of Byte; FieldWord3: Word);
    11: (Filler10: array[1..38] of Byte; FieldPtr5: Pointer);
    12: (Filler11: array[1..42] of Byte; FieldValue3: Byte);
    13: (Filler12: array[1..122] of Byte; FieldPtr6: Pointer);
    14: (Filler13: array[1..169] of Byte; FieldValue4: Byte);
    15: (Filler14: array[1..258] of Byte; FieldValue5: Byte);
    16: (Filler15: array[1..326] of Byte; FieldPtr7: Pointer);
    17: (Filler16: array[1..330] of Byte; FieldPtr8: Pointer);
    18: (Filler17: array[1..334] of Byte; FieldPtr9: Pointer);
    19: (Filler18: array[1..338] of Byte; FieldPtr10: Pointer);
    20: (Filler19: array[1..342] of Byte; FieldPtr11: Pointer);
    21: (Filler20: array[1..358] of Byte; FieldPtr12: Pointer);
    22: (Filler21: array[1..362] of Byte; FieldValue6: Byte);
    23: (Filler22: array[1..363] of Byte; FieldValue7: Byte);
    24: (Filler23: array[1..364] of Byte; FieldWord4: Word);
    25: (Filler24: array[1..366] of Byte; FieldWord5: Word);
    26: (Filler25: array[1..368] of Byte; FieldWord6: Word);
    27: (Filler26: array[1..379] of Byte; FieldWord7: Word);
    28: (Filler27: array[1..381] of Byte; FieldPtr13: Pointer);
    29: (Filler28: array[1..385] of Byte; FieldPtr14: Pointer);
    30: (Filler29: array[1..389] of Byte; FieldPtr15: Pointer);
    31: (Filler30: array[1..393] of Byte; FieldPtr16: Pointer);
    32: (Filler31: array[1..397] of Byte; FieldPtr17: Pointer);
    33: (Filler32: array[1..401] of Byte; FieldPtr18: Pointer);
    34: (Filler33: array[1..533] of Byte; FieldValue8: Byte);
    35: (Filler34: array[1..558] of Byte; FieldValue9: Byte);
    36: (Filler35: array[1..559] of Byte; FieldValue10: Byte) end;
  PFields2 = ^TView;
  TFields2 = record x: array[1..533] of Byte; v: Byte end;
  PFields3 = ^TFields2;
  TFields3 = record x: array[1..13] of Byte; v: Longint end;
  PPointer = ^Pointer;
  PFields4 = ^TFields3;
  TFields4 = record x: array[1..122] of Byte; v: Longint end;
  PFields5 = ^TFields4;
  TFields5 = record x: array[1..169] of Byte; v: TStr79 end;
  PFields6 = ^TFields5;
  TFields6 = record x: array[1..250] of Byte; v: Longint end;
  PFields7 = ^TFields6;
  PByte = ^Byte;
  TFields7 = record x: array[1..256] of Byte; v: Word end;
  PFields8 = ^TFields7;
  PLongint = ^Longint;
  TItems = array[0..64999] of Byte;
  PFields9 = ^TItems;
  TFields8 = record x: array[1..1] of Byte; v: Byte end;
  TView2 = record case Byte of 0: (FieldCount: Longint);
    1: (Filler36: array[1..256] of Byte; FieldWord8: Word) end;
  PFields10 = ^TView2;
  TFields9 = record x: array[1..258] of Byte; v: TStr67 end;
  PFields11 = ^TFields9;
  TView3 = record case Byte of 0: (Filler37: array[1..42] of Byte; FieldData: TStr79);
    1: (Filler36: array[1..258] of Byte; FieldValue5: Byte);
    2: (Filler: array[1..258] of Byte; FieldText: String) end;
  PFields12 = ^TView3;
  TFields10 = record x: array[1..326] of Byte; v: Longint end;
  PFields13 = ^TFields10;
  TFields11 = record x: array[1..330] of Byte; v: Longint end;
  PFields14 = ^TFields11;
  TFields12 = record x: array[1..334] of Byte; v: Longint end;
  PFields15 = ^TFields12;
  TView4 = record case Byte of 0: (Filler37: array[1..23] of Byte; FieldWord9: Word);
    1: (Filler36: array[1..25] of Byte; FieldWord10: Word) end;
  PFields16 = ^TView4;
  TFields13 = record x: array[1..558] of Byte; v: Byte end;
  PFields17 = ^TFields13;
  TFields14 = record x: array[1..364] of Byte; v: Word end;
  PFields18 = ^TFields14;
  TView5 = record case Byte of 0: (Filler37: array[1..42] of Byte; FieldText2: String) end;
  PFields19 = ^TView5;
  TFields15 = record x: array[1..42] of Byte; v: String end;
  PFields20 = ^TFields15;
  TFields16 = record x: array[1..5] of Byte; v: Longint end;
  PFields21 = ^TFields16;
  TView6 = record case Byte of 0: (Filler37: array[1..5] of Byte; FieldCount3: Longint) end;
  PFields22 = ^TView6;
  TView7 = record case Byte of 0: (Filler37: array[1..29] of Byte; FieldWord: Word);
    1: (Filler36: array[1..342] of Byte; FieldCount4: Longint);
    2: (Filler: array[1..366] of Byte; FieldWord5: Word) end;
  PFields23 = ^TView7;
  TFields17 = record x: array[1..358] of Byte; v: Longint end;
  PFields24 = ^TFields17;
  TFields18 = record x: array[1..348] of Byte; v: Word end;
  PFields25 = ^TFields18;
  TFields19 = record x: array[1..4] of Byte; v: Byte end;
  PFields26 = ^TFields19;
  TFields20 = record x: array[1..29] of Byte; v: Word end;
  PFields27 = ^TFields20;
  TFields21 = record x: array[1..17] of Byte; v: Byte end;
  PFields28 = ^TFields21;
  TFields22 = record x: array[1..22] of Byte; v: Byte end;
  PFields29 = ^TFields22;
  TFields23 = record x: array[1..38] of Byte; v: Longint end;
  PFields30 = ^TFields23;
  TView8 = record case Byte of 0: (Filler37: array[1..29] of Byte; FieldWord: Word);
    1: (Filler36: array[1..364] of Byte; FieldWord4: Word);
    2: (Filler: array[1..366] of Byte; FieldWord5: Word);
    3: (Filler2: array[1..368] of Byte; FieldWord6: Word) end;
  PFields31 = ^TView8;
  TView9 = record case Byte of 0: (Filler37: array[1..362] of Byte; FieldValue6: Byte) end;
  PFields32 = ^TView9;
  TView10 = record case Byte of 0: (Filler37: array[1..5] of Byte; FieldPtr2: Pointer);
    1: (Filler36: array[1..31] of Byte; FieldWord11: Word);
    2: (Filler: array[1..338] of Byte; FieldPtr10: Pointer);
    3: (Filler2: array[1..342] of Byte; FieldPtr11: Pointer);
    4: (Filler3: array[1..346] of Byte; FieldWord12: Word);
    5: (Filler4: array[1..348] of Byte; FieldWord13: Word);
    6: (Filler5: array[1..358] of Byte; FieldPtr12: Pointer);
    7: (Filler6: array[1..362] of Byte; FieldValue6: Byte) end;
  PFields33 = ^TView10;
  TItems2 = array[1..65000] of Byte;
  PFields34 = ^TItems2;
  TView11 = record case Byte of 0: (FieldCount: Longint);
    1: (Filler36: array[1..126] of Byte; FieldData2: TByteArray43);
    2: (Filler: array[1..156] of Byte; FieldText3: String);
    3: (Filler2: array[1..169] of Byte; FieldValue4: Byte);
    4: (Filler3: array[1..169] of Byte; FieldText4: String);
    5: (Filler4: array[1..249] of Byte; FieldValue11: Byte) end;
  PFields35 = ^TView11;
  TView12 = record case Byte of 0: (FieldCount: Longint);
    1: (Filler36: array[1..250] of Byte; FieldPtr19: Pointer);
    2: (Filler: array[1..254] of Byte; FieldWord14: Word) end;
  PFields36 = ^TView12;
  TView13 = record case Byte of 0: (FieldCount5: Longint);
    1: (Filler36: array[1..5] of Byte; FieldCount6: Longint);
    2: (Filler: array[1..9] of Byte; FieldCount7: Longint);
    3: (Filler2: array[1..42] of Byte; FieldValue12: Byte);
    4: (Filler3: array[1..42] of Byte; FieldText5: String);
    5: (Filler4: array[1..338] of Byte; FieldCount8: Longint);
    6: (Filler5: array[1..405] of Byte; FieldData3: TFile);
    7: (Filler6: array[1..537] of Byte; FieldPtr20: Pointer);
    8: (Filler7: array[1..541] of Byte; FieldPtr21: Pointer);
    9: (Filler8: array[1..545] of Byte; FieldPtr22: Pointer);
    10: (Filler9: array[1..557] of Byte; FieldValue13: Byte);
    11: (Filler10: array[1..559] of Byte; FieldValue14: Byte);
    12: (Filler11: array[1..560] of Byte; FieldValue15: Byte) end;
  PFields37 = ^TView13;
  TView14 = record case Byte of 0: (FieldPtr: Pointer) end;
  PFields38 = ^TView14;
  TView15 = record case Byte of 0: (Filler37: array[1..405] of Byte; FieldData4: TFile);
    1: (Filler36: array[1..559] of Byte; FieldValue10: Byte) end;
  PFields39 = ^TView15;
  TView16 = record case Byte of 0: (FieldCount: Longint);
    1: (Filler36: array[1..405] of Byte; FieldData4: TFile);
    2: (Filler: array[1..533] of Byte; FieldPtr23: Pointer);
    3: (Filler2: array[1..537] of Byte; FieldCount9: Longint);
    4: (Filler3: array[1..541] of Byte; FieldCount10: Longint);
    5: (Filler4: array[1..545] of Byte; FieldCount11: Longint);
    6: (Filler5: array[1..549] of Byte; FieldCount12: Longint);
    7: (Filler6: array[1..553] of Byte; FieldCount13: Longint);
    8: (Filler7: array[1..553] of Byte; FieldWord15: Word);
    9: (Filler8: array[1..557] of Byte; FieldValue16: Byte) end;
  PFields40 = ^TView16;
  TView17 = record case Byte of 0: (FieldCount: Longint);
    1: (Filler36: array[1..42] of Byte; FieldText2: String);
    2: (Filler: array[1..42] of Byte; FieldData: TStr79);
    3: (Filler2: array[1..405] of Byte; FieldData4: TFile);
    4: (Filler3: array[1..537] of Byte; FieldCount9: Longint);
    5: (Filler4: array[1..537] of Byte; FieldPtr24: Pointer);
    6: (Filler5: array[1..541] of Byte; FieldCount10: Longint);
    7: (Filler6: array[1..545] of Byte; FieldPtr25: Pointer);
    8: (Filler7: array[1..558] of Byte; FieldValue9: Byte);
    9: (Filler8: array[1..559] of Byte; FieldValue10: Byte);
    10: (Filler9: array[1..560] of Byte; FieldValue17: Byte) end;
  PFields41 = ^TView17;
  TView18 = record case Byte of 0: (FieldCount: Longint);
    1: (Filler36: array[1..405] of Byte; FieldData4: TFile);
    2: (Filler: array[1..533] of Byte; FieldPtr23: Pointer);
    3: (Filler2: array[1..537] of Byte; FieldCount9: Longint);
    4: (Filler3: array[1..549] of Byte; FieldCount12: Longint);
    5: (Filler4: array[1..559] of Byte; FieldValue10: Byte) end;
  PFields42 = ^TView18;
  TFields24 = record x: array[1..104] of Byte; v: Byte end;
  PFields43 = ^TFields24;
  TFields25 = record x: array[1..103] of Byte; v: Byte end;
  PFields44 = ^TFields25;
  TView19 = record case Byte of 0: (FieldCount: Longint);
    1: (FieldPtr: Pointer);
    2: (Filler: array[1..33] of Byte; FieldWord2: Word);
    3: (Filler2: array[1..405] of Byte; FieldData4: TFile);
    4: (Filler3: array[1..533] of Byte; FieldPtr23: Pointer) end;
  PFields45 = ^TView19;
  TView20 = record case Byte of 0: (FieldCount: Longint);
    1: (Filler36: array[1..405] of Byte; FieldData4: TFile);
    2: (Filler: array[1..533] of Byte; FieldPtr23: Pointer);
    3: (Filler2: array[1..537] of Byte; FieldCount9: Longint);
    4: (Filler3: array[1..541] of Byte; FieldCount10: Longint);
    5: (Filler4: array[1..545] of Byte; FieldCount11: Longint);
    6: (Filler5: array[1..549] of Byte; FieldCount12: Longint);
    7: (Filler6: array[1..559] of Byte; FieldValue10: Byte) end;
  PFields46 = ^TView20;
  TView21 = record case Byte of 0: (Filler37: array[1..13] of Byte; FieldData5: TCallBack62) end;
  PFields47 = ^TView21;
  TItems3 = array[0..16249] of Longint;
  TFields26 = record x: array[1..2] of Byte; v: Longint end;
  TFields27 = record x: array[1..4] of Byte; v: Longint end;
  TFields28 = record x: array[1..6] of Byte; v: Byte end;
  TFields29 = record x: array[1..8] of Byte; v: Byte end;
  TFields30 = record x: array[1..10] of Byte; v: Byte end;
  TFields31 = record x: array[1..2] of Byte; v: Byte end;
  TFields32 = record x: array[1..6] of Byte; v: Word end;
  TFields33 = record x: array[1..8] of Byte; v: Word end;
  TFields34 = record x: array[1..10] of Byte; v: Word end;
  TFields35 = record x: array[1..2] of Byte; v: Word end;
  TFields36 = record x: array[1..4] of Byte; v: Word end;
var
  DosStatus: Word absolute DosError;                              { DOS result code }
  WritArea131View: TCallBack17 absolute WritArea131;
  AsynArea56View: TDigits absolute AsynArea56;
  AsynArea73View: TByteArray8 absolute AsynArea73;
  AsynArea73Value: Byte absolute AsynArea73;
  OctalDigitsView: TItems absolute OctalDigits;
  OctalWeightsView: TItems3 absolute OctalWeights;
procedure UpdateAsynPro6(var Arg; Arg2: Longint; Arg3: Word);
procedure AsynPro6UpdateAsynPro6(var Arg3);
procedure AsynPro6UpdateAsynPro62(Arg4: Pointer; Arg3: Pointer);
procedure AsynPro6UpdateAsynPro63(Arg4: Pointer; Arg3: Pointer);
procedure AsynPro6UpdateAsynPro64(Arg4: Pointer; Arg3: TStr79);
procedure AsynPro6UpdateAsynPro65(Arg4: Pointer; Arg3: Longint);
procedure ClearAsynPro6(Arg: Pointer; var Arg2; Arg3: Word);
procedure AsynPro6UpdateAsynPro66(Arg: Longint; var Arg2; Arg3: Word);
procedure AsynPro6UpdateAsynPro67(Arg5: Pointer; Arg4: Pointer; Arg3: TStr79);
procedure AsynPro6UpdateAsynPro68(Arg4: Pointer; Arg3: TStr67);
procedure AsynPro6UpdateAsynPro69(Arg4: Pointer; Arg3: TStr79);
procedure AsynPro6UpdateAsynPro610(Arg4: Pointer; Arg3: Pointer);
procedure AsynPro6UpdateAsynPro611(Arg4: Pointer; Arg3: Pointer);
procedure AsynPro6UpdateAsynPro612(Arg4: Pointer; Arg3: Pointer);
procedure AsynPro6UpdateAsynPro613(Arg4: Pointer; Arg2: Word; Arg3: Word);
procedure AsynPro6UpdateAsynPro614(Arg2: Pointer; Arg3: Byte);
procedure AsynPro6UpdateAsynPro615(Arg4: Pointer; Arg3: Longint);
function GetAsynPro6(Arg3: Pointer): TStr79;
function AsynPro6GetAsynPro6(Arg3: Pointer): TStr79;
function AsynPro6GetAsynPro62(Arg3: Pointer): Longint;
function AsynPro6GetAsynPro63(Arg3: Pointer): Longint;
function AsynPro6GetAsynPro64(Arg3: Pointer): Longint;
function AsynPro6GetAsynPro65(Arg3: Pointer): Longint;
function AsynPro6GetAsynPro66(Arg3: Pointer): Word;
function AsynPro6GetAsynPro67(Arg3: Pointer): Byte;
function AsynPro6GetAsynPro68(Arg3: Pointer): Word;
function AsynPro6GetAsynPro69(Arg3: Pointer): Word;
function AsynPro6GetAsynPro610(Arg3: Pointer): Byte;
function AsynPro6GetAsynPro611(Arg3: Pointer): Byte;
function AsynPro6GetAsynPro612(Arg3: Pointer): Longint;
function AsynPro6GetAsynPro613(Arg4: Pointer; Arg3: Longint): Longint;
procedure AsynPro6UpdateAsynPro616(Arg3: Pointer);
procedure AsynPro6UpdateAsynPro617(Arg3: Pointer);
procedure AsynPro6UpdateAsynPro618(Arg3: Pointer);
function AsynPro6SetReset(Arg5: Pointer; Arg4: TStr79; Arg3: Longint): Longint;
procedure AsynPro6UpdateAsynPro619(Arg: Word; Arg4: Word; Arg2: Word; Arg3: Word);
procedure AsynPro6UpdateAsynPro620(Arg4: Word; Arg2: Word; Arg3: Word);
function AsynPro6GetAsynPro614(Arg2: Word; Arg3: Word): Byte;
procedure AsynPro6UpdateAsynPro621(Arg2: Word; Arg3: Word);
function FindAsynPro6(var Arg4; var Arg3): Byte;
function AsynPro6GetAsynPro615(Arg4: Pointer; var Arg3): Byte;
procedure AsynPro6SetReset2(Arg3: Pointer);
procedure AsynPro6CloseClose(Arg3: Pointer);
function SeekAsynPro6(Arg5: Pointer; var Arg4; var Arg3): Byte;
function AsynPro6SetReset3(var Arg3): Byte;
procedure AsynPro6SetClose(Arg3: Pointer);
procedure AsynPro6WriteClose(Arg3: Pointer);
function AsynPro6GetAsynPro616(Arg: Pointer; var Arg2; Arg3: Word): Byte;
procedure AsynPro6UpdateAsynPro622(Arg4: Pointer; Arg2: Byte; Arg3: Byte);
function AsynPro6GetAsynPro617(Arg3: String): String;
function AsynPro6GetAsynPro618(Arg3: Longint): String;
function AsynPro6GetAsynPro619(Arg3: String): Longint;
function AsynPro6GetAsynPro620(Arg3: Longint): Longint;
function AsynPro6GetAsynPro621(Arg3: Longint): Longint;
function ReadTimeAsynPro6: Longint;
procedure AsynPro6UpdateAsynPro623;
implementation

{$F+}
procedure UpdateAsynPro6(var Arg; Arg2: Longint; Arg3: Word);
begin
  UpdateAsynPro9(0);
  if GetAsynPr11(Byte(Arg), 561) = 0 then
  begin
    FaxCArea27(Arg2, 8);
  end
  else
  begin
    with PFields2(Pointer(Arg))^ do
    begin
      if GetAsynPr11(FieldValue8, 8192) = 0 then
      begin
        UpdateAsynPr11(Byte(Arg), 561);
        FaxCArea27(FieldCount, 8);
      end
      else
      begin
        FieldCount := Arg2;
        FieldPtr4 := @AsynPro6UpdateAsynPro619;
        FieldCount2 := 655542;
        FieldWord := 128;
        FieldValue3 := 0;
        FieldPtr2 := nil;
        FieldPtr3 := nil;
        FieldPtr12 := nil;
        FieldPtr10 := nil;
        FieldPtr11 := nil;
        FieldValue6 := 0;
        FieldValue7 := 1;
        FieldValue := 0;
        FieldValue9 := 0;
        FieldValue10 := 0;
        FieldPtr6 := @FindAsynPro6;
        FieldValue4 := 0;
        FieldWord2 := Arg3;
        FieldPtr7 := @AsynPro6UpdateAsynPro620;
        FieldPtr8 := @AsynPro6GetAsynPro614;
        FieldPtr9 := @AsynPro6UpdateAsynPro621;
        FieldValue5 := 0;
        FieldValue2 := 0;
        FieldWord4 := Word(PFields(FieldPtr)^.v div 10);
        FieldWord7 := 91;
        FieldWord5 := 0;
        FieldWord6 := 0;
        FieldPtr5 := nil;
        FieldWord3 := 1092;
        FieldPtr13 := @AsynPro6SetReset2;
        FieldPtr14 := @SeekAsynPro6;
        FieldPtr15 := @AsynPro6CloseClose;
        FieldPtr16 := @AsynPro6SetClose;
        FieldPtr17 := @AsynPro6GetAsynPro616;
        FieldPtr18 := @AsynPro6WriteClose;
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro6UpdateAsynPro6(var Arg3);
begin
  UpdateAsynPr11(PFields3(Pointer(Arg3))^.v, 8192);
  UpdateAsynPr11(Byte(Arg3), 561);
end;

{$F+}
procedure AsynPro6UpdateAsynPro62(Arg4: Pointer; Arg3: Pointer);
begin
  PFields4(PPointer(Arg4)^)^.v := Longint(Arg3);
end;

{$F+}
procedure AsynPro6UpdateAsynPro63(Arg4: Pointer; Arg3: Pointer);
begin
  PFields5(PPointer(Arg4)^)^.v := Longint(Arg3);
end;

{$F+}
procedure AsynPro6UpdateAsynPro64(Arg4: Pointer; Arg3: TStr79);
begin
  PFields6(PPointer(Arg4)^)^.v := Arg3;
end;

{$F+}
procedure AsynPro6UpdateAsynPro65(Arg4: Pointer; Arg3: Longint);
begin
  PFields7(PPointer(Arg4)^)^.v := Arg3;
end;

{$F+}
procedure ClearAsynPro6(Arg: Pointer; var Arg2; Arg3: Word);
begin
  UpdateAsynPro9(0);
  if GetAsynPr11(Byte(Arg2), Arg3) <> 0 then
  begin
    FillChar(PByte(Pointer(Arg2))^, Arg3, 0);                         { Initialise the work area. }
    PFields8(PPointer(Arg)^)^.v := Arg3;
  end
  else
  begin
    FaxCArea27(PLongint(PPointer(Arg)^)^, 8);
  end;
end;

{$F+}
procedure AsynPro6UpdateAsynPro66(Arg: Longint; var Arg2; Arg3: Word);
begin
  UpdateAsynPr11(Byte(Arg2), Arg3);
end;

{$F+}
procedure AsynPro6UpdateAsynPro67(Arg5: Pointer; Arg4: Pointer; Arg3: TStr79);
var
  Temp: Word;
  Value: Byte absolute Arg3;
  Temp2: TFields8 absolute Arg3;
begin
  UpdateAsynPro9(0);
  with PFields10(PPointer(Arg5)^)^ do
  begin
    for Temp := 0 to FieldWord8 - 1 do
    begin
      if PFields9(Arg4)^[Temp] = 0 then
      begin
        if FieldWord8<=Longint(Temp) + Value + 1 then
        begin
          FaxCArea27(FieldCount, 10008);
          Exit;
        end
        else
        begin
          if Temp <> 0 then
          begin
            PFields9(Arg4)^[Temp] := 59;
            Inc(Temp);
          end;
          Move(Temp2.v, PFields9(Arg4)^[Temp], Value);                { Copy the data to the destination. }
          PFields9(Arg4)^[Value + Temp] := 0;
          Exit;
        end;
      end;
    end;
  end;
  FaxCArea27(PLongint(PPointer(Arg5)^)^, 9921);
end;

{$F+}
procedure AsynPro6UpdateAsynPro68(Arg4: Pointer; Arg3: TStr67);
begin
  PFields11(PPointer(Arg4)^)^.v := StriHelpGetStriHelp12(Arg3);
end;

{$F+}
procedure AsynPro6UpdateAsynPro69(Arg4: Pointer; Arg3: TStr79);
var
  Dispatch20: TByteArray4;
begin
  with PFields12(PPointer(Arg4)^)^ do
  begin
    if (FieldValue5 <> 0) and (Length(StriHelpGetStriHelp7(Arg3)) = 0) then
    begin
      FieldData := StriHelpGetStriHelp8(FieldText)+Arg3;
    end
    else
    begin
      FieldData := Arg3;
    end;
  end;
end;

{$F+}
procedure AsynPro6UpdateAsynPro610(Arg4: Pointer; Arg3: Pointer);
begin
  PFields13(PPointer(Arg4)^)^.v := Longint(Arg3);
end;

{$F+}
procedure AsynPro6UpdateAsynPro611(Arg4: Pointer; Arg3: Pointer);
begin
  PFields14(PPointer(Arg4)^)^.v := Longint(Arg3);
end;

{$F+}
procedure AsynPro6UpdateAsynPro612(Arg4: Pointer; Arg3: Pointer);
begin
  PFields15(PPointer(Arg4)^)^.v := Longint(Arg3);
end;

{$F+}
procedure AsynPro6UpdateAsynPro613(Arg4: Pointer; Arg2: Word; Arg3: Word);
begin
  with PFields16(PPointer(Arg4)^)^ do
  begin
    if Arg2 <> 0 then
    begin
      FieldWord9 := Arg2;
    end;
    if Arg3 <> 0 then
    begin
      FieldWord10 := Arg3;
    end;
  end;
end;

{$F+}
procedure AsynPro6UpdateAsynPro614(Arg2: Pointer; Arg3: Byte);
begin
  PFields17(PPointer(Arg2)^)^.v := Arg3;
end;

{$F+}
procedure AsynPro6UpdateAsynPro615(Arg4: Pointer; Arg3: Longint);
begin
  PFields18(PPointer(Arg4)^)^.v := Word(Arg3 div 10);
end;

{$F+}
function GetAsynPro6(Arg3: Pointer): TStr79;
begin
  with PFields19(PPointer(Arg3)^)^ do
  begin
    GetAsynPro6 := StriHelpGetStriHelp5(FieldText2);
  end;
end;

{$F+}
function AsynPro6GetAsynPro6(Arg3: Pointer): TStr79;
var
  Num: TByteArray4;
begin
  AsynPro6GetAsynPro6 := PFields20(PPointer(Arg3)^)^.v;
end;

{$F+}
function AsynPro6GetAsynPro62(Arg3: Pointer): Longint;
var
  Total: TByteArray4;
begin
  AsynPro6GetAsynPro62 := PFields21(PPointer(Arg3)^)^.v;
end;

{$F+}
function AsynPro6GetAsynPro63(Arg3: Pointer): Longint;
var
  Total: Longint;
  Addr: Pointer absolute Total;
begin
  with PFields22(PPointer(Arg3)^)^ do
  begin
    Total := FieldCount3 - AsynPro6GetAsynPro64(Arg3);
  end;
  if Total<0 then
  begin
    Addr := nil;
  end;
  AsynPro6GetAsynPro63 := Total;
end;

{$F+}
function AsynPro6GetAsynPro64(Arg3: Pointer): Longint;
var
  Num2: Word;
  Total: Word;
  Total2: Longint;
begin
  with PFields23(PPointer(Arg3)^)^ do
  begin
    Total := DosUti24GetDosUti242(PLongint(PPointer(Arg3)^)^);
    if Total >= FieldWord then
    begin
      if FieldWord <> 0 then
      begin
        Num2 := Total div FieldWord * FieldWord5;
      end
      else
      begin
        Num2 := FieldWord5;
      end;
      Total2 := FieldCount4 - (Total - Num2);
      if Total2>0 then
      begin
        AsynPro6GetAsynPro64 := Total2;
      end
      else
      begin
        AsynPro6GetAsynPro64 := 0;
      end;
    end
    else
    begin
      AsynPro6GetAsynPro64 := FieldCount4;
    end;
  end;
end;

{$F+}
function AsynPro6GetAsynPro65(Arg3: Pointer): Longint;
var
  Total: TByteArray4;
begin
  AsynPro6GetAsynPro65 := PFields24(PPointer(Arg3)^)^.v;
end;

{$F+}
function AsynPro6GetAsynPro66(Arg3: Pointer): Word;
var
  Num2: TByteArray4;
begin
  AsynPro6GetAsynPro66 := PFields25(PPointer(Arg3)^)^.v;
end;

{$F+}
function AsynPro6GetAsynPro67(Arg3: Pointer): Byte;
var
  Num2: TByteArray5;
begin
  AsynPro6GetAsynPro67 := PFields26(PPointer(Arg3)^)^.v;
end;

{$F+}
function AsynPro6GetAsynPro68(Arg3: Pointer): Word;
var
  Num2: TByteArray4;
begin
  AsynPro6GetAsynPro68 := PFields27(PPointer(Arg3)^)^.v;
end;

{$F+}
function AsynPro6GetAsynPro69(Arg3: Pointer): Word;
var
  Num2: TByteArray4;
begin
  AsynPro6GetAsynPro69 := Word(AsynPro6GetAsynPro64(Arg3) div PFields27(PPointer(Arg3)^)^.v);
end;

{$F+}
function AsynPro6GetAsynPro610(Arg3: Pointer): Byte;
var
  Num2: TByteArray5;
begin
  AsynPro6GetAsynPro610 := PFields28(PPointer(Arg3)^)^.v;
end;

{$F+}
function AsynPro6GetAsynPro611(Arg3: Pointer): Byte;
var
  Num2: TByteArray5;
begin
  AsynPro6GetAsynPro611 := PFields29(PPointer(Arg3)^)^.v;
end;

{$F+}
function AsynPro6GetAsynPro612(Arg3: Pointer): Longint;
var
  Total: TByteArray4;
begin
  AsynPro6GetAsynPro612 := PFields30(PPointer(Arg3)^)^.v;
end;

{$F+}
function AsynPro6GetAsynPro613(Arg4: Pointer; Arg3: Longint): Longint;
var
  Total: Longint;
  Total2: Longint;
begin
  with PFields31(PPointer(Arg4)^)^ do
  begin
    if Arg3=0 then
    begin
      AsynPro6GetAsynPro613 := 0;
    end
    else
    begin
      Total := Longint(FieldWord) * 100 div (FieldWord + FieldWord5 + Longint(FieldWord6) * FieldWord4 div 1000);
      Total2 := FieldWord4 * Total div 100;
      if Total2>0 then
      begin
        AsynPro6GetAsynPro613 := Arg3 div Total2;
      end
      else
      begin
        AsynPro6GetAsynPro613 := 0;
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro6UpdateAsynPro616(Arg3: Pointer);
begin
  with PFields32(PPointer(Arg3)^)^ do
  begin
    AsynPro6UpdateAsynPro622(Arg3, Ord(FieldValue6 = 0), 0);
    Inc(FieldValue6);
  end;
end;

{$F+}
procedure AsynPro6UpdateAsynPro617(Arg3: Pointer);
begin
  with PFields32(PPointer(Arg3)^)^ do
  begin
    if FieldValue6 <> 0 then
    begin
      Dec(FieldValue6);
      AsynPro6UpdateAsynPro622(Arg3, 0, Ord(FieldValue6 = 0));
    end;
  end;
end;

{$F+}
procedure AsynPro6UpdateAsynPro618(Arg3: Pointer);
begin
  with PFields33(PPointer(Arg3)^)^ do
  begin
    if FieldValue6 = 0 then
    begin
      FieldPtr2 := nil;
      FieldPtr10 := nil;
    end;
    FieldPtr11 := nil;
    FieldPtr12 := nil;
    FieldWord12 := 0;
    FieldWord13 := 0;
    FieldWord11 := 0;
  end;
end;

{$F+}
function AsynPro6SetReset(Arg5: Pointer; Arg4: TStr79; Arg3: Longint): Longint;
var
  Num3: Word;
  Dispatch21: Word;
  Num4: Word;
  Temp3: TFile;
  Addr2: Pointer;
  Total3: Longint;
  Total4: Longint;
  Value2: Byte;
  vDEb: Byte absolute Addr2;
  Addr3: Pointer absolute Total3;
begin
  UpdateAsynPro9(0);
  if Arg3=0 then
  begin
    Arg3 := 2147483647;
  end;
  if GetAsynPr11(vDEb, 8192) = 0 then
  begin
    FaxCArea27(PLongint(PPointer(Arg5)^)^, 10008);
  end
  else
  begin
    Value2 := FileMode;
    FileMode := 64;
    Assign(Temp3, Arg4);                                              { Associate the file with its DOS name. }
    Reset(Temp3, 1);
    FileMode := Value2;
    Num4 := IOResult;
    if Num4 <> 0 then
    begin
      FaxCArea27(PLongint(PPointer(Arg5)^)^, Num4 + 10000);
    end
    else
    begin
      Total4 := -1;
      Addr3 := nil;
      repeat
        BlockRead(Temp3, PByte(Addr2)^, 8192, Num3);                  { Read the next block. }
        Num4 := IOResult;
        if Num4 = 0 then
        begin
          if Arg3<>2147483647 then
          begin
            Inc(Total3, Num3);
            if Total3>Arg3 then
            begin
              Num3 := Word(Num3 - (Total3 - Arg3));
            end;
          end;
          for Dispatch21 := 1 to Num3 do
          begin
            Total4 := UpdateCrc32(PFields34(Addr2)^[Dispatch21], Total4);
          end;
        end;
      until (Num3 = 0) or (Num4 <> 0) or (Total3>=Arg3);
      Close(Temp3);                                                   { Release the file handle. }
      if IOResult = 0 then
      begin
      end;
    end;
    AsynPro6SetReset := Total4;
    UpdateAsynPr11(vDEb, 8192);
  end;
end;

{$F+}
procedure AsynPro6UpdateAsynPro619(Arg: Word; Arg4: Word; Arg2: Word; Arg3: Word);
begin
end;

{$F+}
procedure AsynPro6UpdateAsynPro620(Arg4: Word; Arg2: Word; Arg3: Word);
begin
end;

{$F+}
function AsynPro6GetAsynPro614(Arg2: Word; Arg3: Word): Byte;
begin
  AsynPro6GetAsynPro614 := 1;
end;

{$F+}
procedure AsynPro6UpdateAsynPro621(Arg2: Word; Arg3: Word);
begin
end;

{$F+}
function FindAsynPro6(var Arg4; var Arg3): Byte;
begin
  UpdateAsynPro9(0);
  with PFields35(Pointer(Arg4))^ do
  begin
    if FieldValue4 = 0 then
    begin
      FaxCArea27(FieldCount, 9916);
      UpdateAsynPro9(9916);
      FindAsynPro6 := 0;
    end
    else
    begin
      if FieldValue11 <> 0 then
      begin
        FindFirst(FieldText4, 39, SearchRec(FieldData2));             { Start the directory search. }
        if DosStatus = 18 then
        begin
          FaxCArea27(FieldCount, 9906);
          Byte(Arg3) := 0;
          FindAsynPro6 := 0;
          Exit;
        end
        else
        begin
          FieldValue11 := 0;
        end;
      end
      else
      begin
        FindNext(SearchRec(FieldData2));                              { Continue the directory search. }
      end;
      if DosStatus <> 0 then
      begin
        case DosStatus of
          3:
            begin
              FaxCArea27(FieldCount, 9905);
            end;
        end;
        Byte(Arg3) := 0;
        FindAsynPro6 := 0;
      end
      else
      begin
        TStr79(Arg3) := StriHelpGetStriHelp8(StriHelpGetStriHelp7(FieldText4))+FieldText3;
        FindAsynPro6 := 1;
      end;
    end;
  end;
end;

{$F+}
function AsynPro6GetAsynPro615(Arg4: Pointer; var Arg3): Byte;
var
  Num5: Word;
  Num6: Word;
  Num7: Word;
  Value3: Byte absolute Num7;
begin
  UpdateAsynPro9(0);
  with PFields36(PPointer(Arg4)^)^ do
  begin
    if PFields9(FieldPtr19)^[FieldWord14] = 0 then
    begin
      AsynPro6GetAsynPro615 := 0;
      Byte(Arg3) := 0;
    end
    else
    begin
      if FieldWord14 <> 0 then
      begin
        Inc(FieldWord14);
      end;
      if Longint(FieldWord14) + 80>65535 then
      begin
        Num5 := 65535;
      end
      else
      begin
        Num5 := FieldWord14 + 80;
      end;
      for Num6 := FieldWord14 to Num5 do
      begin
        if (PFields9(FieldPtr19)^[Num6] = 59) or (PFields9(FieldPtr19)^[Num6] = 0) then
        begin
          Num7 := Num6 - FieldWord14;
          { Copy the data to the destination. }
          Move(PFields9(FieldPtr19)^[FieldWord14], TFields8(Arg3).v, Num7);
          Byte(Arg3) := Value3;
          AsynPro6GetAsynPro615 := 1;
          Inc(FieldWord14, Num7);
          Exit;
        end;
      end;
      FaxCArea27(FieldCount, 9921);
      AsynPro6GetAsynPro615 := 0;
      Byte(Arg3) := 0;
    end;
  end;
end;

{$F+}
procedure AsynPro6SetReset2(Arg3: Pointer);
var
  Idx: Word;
begin
  with PFields38(Arg3)^ do
  begin
    with PFields37(FieldPtr)^ do
    begin
      UpdateAsynPro9(0);
      if FieldValue14 <> 0 then
      begin
        Exit;
      end;
      if FieldValue12 = 0 then
      begin
        FaxCArea27(FieldCount5, 2);
      end
      else
      begin
        FieldValue15 := FileMode;
        FileMode := 64;
        Assign(FieldData3, FieldText5);                               { Associate the file with its DOS name. }
        Reset(FieldData3, 1);
        FileMode := FieldValue15;
        Idx := IOResult;
        if Idx <> 0 then
        begin
          FaxCArea27(FieldCount5, Idx + 0);
        end
        else
        begin
          FieldCount6 := FileSize(FieldData3);                        { Get the file length in records. }
          FieldCount8 := FieldCount6;
          AsynPro6UpdateAsynPro622(Arg3, 0, 0);
          GetFTime(FieldData3, FieldCount7);
          FieldPtr20 := nil;
          FieldPtr21 := nil;
          FieldPtr22 := nil;
          FieldValue13 := 0;
          FieldValue14 := 1;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro6CloseClose(Arg3: Pointer);
begin
  with PFields39(PPointer(Arg3)^)^ do
  begin
    if FieldValue10 <> 0 then
    begin
      Close(FieldData4);                                              { Release the file handle. }
      if IOResult <> 0 then
      begin
      end;
      FieldValue10 := 0;
    end;
  end;
end;

{$F+}
function SeekAsynPro6(Arg5: Pointer; var Arg4; var Arg3): Byte;
var
  Num5: Word;
  Num6: Word;
  Num7: Word;
  Num8: Word;
begin
  UpdateAsynPro9(0);
  with PFields40(PPointer(Arg5)^)^ do
  begin
    if FieldCount12>FieldCount10 then
    begin
      FieldCount10 := FieldCount12;
    end;
    if FieldCount12<FieldCount11 then
    begin
      FieldCount10 := FieldCount12;
    end;
    if Word(Arg3) + FieldCount12>FieldCount10 then
    begin
      Num6 := Word(FieldCount10 - FieldCount12);
      if Num6 > 0 then
      begin
        { Copy the data to the destination. }
        Move(PFields9(FieldPtr23)^[Word(FieldCount12 - FieldCount9)], PByte(FieldPtr23)^, Num6);
      end;
      Num7 := 8192 - Num6;
      Seek(FieldData4, FieldCount10);
      BlockRead(FieldData4, PFields9(FieldPtr23)^[Num6], Num7, Num5);
      Num8 := IOResult;
      if Num8 <> 0 then
      begin
        FaxCArea27(FieldCount, Num8 + 0);
        SeekAsynPro6 := 1;
        Word(Arg3) := 0;
        Exit;
      end
      else
      begin
        FieldCount9 := FieldCount12;
        FieldCount10 := FieldCount12 + 8192;
      end;
      if Num5 < Num7 then
      begin
        FieldCount13 := Num6 + Num5;
        { Initialise the work area. }
        FillChar(PFields9(FieldPtr23)^[FieldWord15], Word(8192 - FieldCount13), AsynArea51);
        Inc(FieldCount13, FieldCount9);
        FieldValue16 := 1;
      end
      else
      begin
        FieldValue16 := 0;
      end;
    end;
    Move(PFields9(FieldPtr23)^[Word(FieldCount12 - FieldCount9)], Byte(Arg4), Word(Arg3));
    SeekAsynPro6 := 0;
    FieldCount11 := FieldCount12;
    if (FieldValue16 <> 0) and (Word(Arg3) + FieldCount12>=FieldCount13) then
    begin
      SeekAsynPro6 := 1;
      Word(Arg3) := Word(FieldCount13 - FieldCount12);
    end;
  end;
end;

{$F+}
function AsynPro6SetReset3(var Arg3): Byte;
var
  Temp4: TStr67;
  Temp5: TStr8;
  Temp6: TStr4;
  Num9: Word;
  Temp7: TFile;
  Value4: Byte absolute Temp6;
  Temp8: TItems absolute Temp6;
begin
  FSplit(String(Arg3), Temp4, Temp5, Temp6);                          { Separate the drive, path, name and extension. }
  Temp8[Value4] := 49;
  repeat
    TStr79(Arg3) := Temp4+Temp5+Temp6;
    Assign(Temp7, String(Arg3));
    Reset(Temp7, 1);
    Num9 := IOResult;
    if Num9 = 0 then
    begin
      Close(Temp7);
      Temp8[Value4] := Temp8[Value4] + 1;
    end;
  until (Num9 <> 0) or (Temp8[Value4] > 57);
  if Num9 = 0 then
  begin
    Temp8[Value4] := 65;
    repeat
      TStr79(Arg3) := Temp4+Temp5+Temp6;
      Assign(Temp7, String(Arg3));                                    { Associate the file with its DOS name. }
      Reset(Temp7, 1);
      Num9 := IOResult;
      if Num9 = 0 then
      begin
        Close(Temp7);
        Temp8[Value4] := Temp8[Value4] + 1;
      end;
    until (Num9 <> 0) or (Temp8[Value4] > 90);
  end;
  AsynPro6SetReset3 := Ord(Num9 <> 0);
end;

{$F+}
procedure AsynPro6SetClose(Arg3: Pointer);
var
  Dispatch16: TStr67;
  Dispatch18: TByteArray8;
  Temp9: TByteArray1;
  Temp: TStr4;
  Dispatch20: Word;
  TextBuf: String absolute Temp9;
  Value5: Byte absolute Dispatch18;
begin
  with PFields41(PPointer(Arg3)^)^ do
  begin
    FieldValue17 := FileMode;
    FileMode := 64;
    Assign(FieldData4, FieldText2);                                   { Associate the file with its DOS name. }
    Reset(FieldData4, 1);
    FileMode := FieldValue17;
    Dispatch20 := IOResult;
    if (Dispatch20 <> 0) and (Dispatch20 <> 2) then
    begin
      FaxCArea27(FieldCount, Dispatch20 + 0);
    end
    else if (Dispatch20 = 0) and (FieldValue9 = 0) then
    begin
      FaxCArea27(FieldCount, 19911);
    end
    else
    begin
      Close(FieldData4);                                              { Release the file handle. }
      if IOResult = 0 then
      begin
      end;
      if (Dispatch20 = 0) and (FieldValue9 = 1) then
      begin
        FSplit(FieldText2, Dispatch16, TextBuf, Temp);
        Value5 := 36;
        FieldData := Dispatch16+TextBuf+Temp;
        FaxCArea27(FieldCount, 19910);
      end;
      AsynPro6UpdateAsynPro622(Arg3, 0, 0);
      UpdateAsynPro9(0);
      Assign(FieldData4, FieldText2);                                 { Associate the file with its DOS name. }
      Rewrite(FieldData4, 1);
      Dispatch20 := IOResult;
      if Dispatch20 <> 0 then
      begin
        FaxCArea27(FieldCount, Dispatch20 + 0);
      end
      else
      begin
        FieldPtr24 := nil;
        FieldPtr25 := nil;
        FieldCount10 := FieldCount9 + 8192;
        FieldValue10 := 1;
        UpdateAsynPro9(0);
        Exit;
      end;
    end;
    Close(FieldData4);                                                { Release the file handle. }
  end;
  if IOResult <> 0 then
  begin
  end;
end;

{$F+}
procedure AsynPro6WriteClose(Arg3: Pointer);
var
  Idx: Word;
  Num: Word;
  Num2: Word;
begin
  with PFields42(PPointer(Arg3)^)^ do
  begin
    if FieldValue10 <> 0 then
    begin
      Idx := Word(FieldCount12 - FieldCount9);
      BlockWrite(FieldData4, PByte(FieldPtr23)^, Idx, Num);           { Write the buffered data. }
      Num2 := IOResult;
      if Num2 <> 0 then
      begin
        FaxCArea27(FieldCount, Num2 + 0);
      end;
      if Idx <> Num then
      begin
        FaxCArea27(FieldCount, 101);
      end;
      Close(FieldData4);                                              { Release the file handle. }
      if IOResult <> 0 then
      begin
      end;
      FieldValue10 := 0;
    end;
  end;
end;

{$F+}
function AsynPro6GetAsynPro616(Arg: Pointer; var Arg2; Arg3: Word): Byte;
var
  Num5: Word;
  Num6: Word;
  Num7: Word;
  {$F+}
  procedure AsynPro6SeekAsynPro6;
  var
    Value6: Byte;
    Value7: Byte;
    Value8: Byte;
    Value9: Byte;
    Temp10: TByteArray4;
    Temp11: Boolean absolute Value9;
  begin
    with PFields45(PPointer(Arg)^)^ do
    begin
      if FlagIsSet(FieldWord2, 4) <> 0 then                           { Test the selected bits. }
      begin
        IntOff;
        WritArea131View(FieldCount, Value7, Value8);
        if (FlagIsSet(PFields43(FieldPtr)^.v, 2) <> 0) and (FlagIsSet(PFields44(FieldPtr)^.v, 32) <> 0) then
        begin
          Value6 := 1;
          Temp11 := Value8 = 0;
        end
        else
        begin
          Value6 := 0;
          Value9 := Value8;
        end;
        if Value9 <> 0 then
        begin
          DosUti24UpdateDosUti2421(FieldPtr, Value6);
        end;
        IntOn;
      end
      else
      begin
        Value9 := 0;
      end;
      BlockWrite(FieldData4, PByte(FieldPtr23)^, Num6, Num7);         { Write the buffered data. }
      if (FlagIsSet(FieldWord2, 4) <> 0) and (Value9 <> 0) then
      begin
        DosUti24UpdateDosUti2421(FieldPtr, Ord(Value6 = 0));
      end;
    end;
    UpdateAsynPro9(0);
  end;

begin
  UpdateAsynPro9(0);
  AsynPro6GetAsynPro616 := 1;
  with PFields46(PPointer(Arg)^)^ do
  begin
    if FieldValue10 = 0 then
    begin
      FaxCArea27(FieldCount, 103);
    end
    else
    begin
      if FieldCount12<FieldCount11 then
      begin
        if FieldCount12>FieldCount9 then
        begin
          Seek(FieldData4, FieldCount9);                              { Position the file before the next transfer. }
          Num6 := Word(FieldCount12 - FieldCount9);
          AsynPro6SeekAsynPro6;
          Num5 := IOResult;
          if Num5 <> 0 then
          begin
            FaxCArea27(FieldCount, Num5 + 0);
            Exit;
          end;
          if Num6 <> Num7 then
          begin
            FaxCArea27(FieldCount, 101);
            Exit;
          end;
        end
        else
        begin
          FieldCount9 := FieldCount12;
          FieldCount10 := FieldCount9 + 8192;
          Seek(FieldData4, FieldCount12);                             { Position the file before the next transfer. }
          Num5 := IOResult;
          if Num5 <> 0 then
          begin
            FaxCArea27(FieldCount, Num5 + 0);
            Exit;
          end;
        end;
      end;
      if Arg3 + FieldCount12>FieldCount10 then
      begin
        Num6 := Word(FieldCount12 - FieldCount9);
        AsynPro6SeekAsynPro6;
        Num5 := IOResult;                                             { Check the file operation. }
        if Num5 <> 0 then
        begin
          FaxCArea27(FieldCount, Num5 + 0);
          Exit;
        end;
        if Num6 <> Num7 then
        begin
          FaxCArea27(FieldCount, 101);
          Exit;
        end;
        FieldCount9 := FieldCount12;
        FieldCount10 := FieldCount9 + 8192;
        FieldCount11 := FieldCount12;
      end;
      { Copy the data to the destination. }
      Move(Byte(Arg2), PFields9(FieldPtr23)^[Word(FieldCount12 - FieldCount9)], Arg3);
      Inc(FieldCount11, Arg3);
      AsynPro6GetAsynPro616 := 0;
    end;
  end;
end;

{$F+}
procedure AsynPro6UpdateAsynPro622(Arg4: Pointer; Arg2: Byte; Arg3: Byte);
var
  Idx: Word;
begin
  with PFields47(PPointer(Arg4)^)^ do
  begin
    Idx := AsynPro9GetAsynPro95;
    if (AsynPro9GetAsynPro95 = 9938) or (AsynPro9GetAsynPro95 = 9937) then
    begin
      UpdateAsynPro9(0);
    end;
    FieldData5(Longint(Arg4), Arg2, Arg3);
  end;
  UpdateAsynPro9(Idx);
end;

{$F+}
function AsynPro6GetAsynPro617(Arg3: String): String;
var
  Num10: Word;
  Value: Byte absolute Arg3;
  Temp12: TItems absolute Arg3;
begin
  while (Value > 0) and (Temp12[Value] <= 32) do
  begin
    Dec(Value);
  end;
  Num10 := 1;
  while (Value >= Num10) and ((Temp12[Num10] <= 32) or (Temp12[Num10] = 48)) do
  begin
    Inc(Num10);
  end;
  Dec(Num10);
  if Num10 > 0 then
  begin
    Delete(Arg3, 1, Num10);                                           { Remove characters from the string. }
  end;
  AsynPro6GetAsynPro617 := Arg3;
end;

{$F+}
function AsynPro6GetAsynPro618(Arg3: Longint): String;
var
  Idx: Integer;
  Num11: Word absolute Idx;
begin
  AsynPro6GetAsynPro618[0] := #12;
  for Idx := 0 to 11 do
  begin
    AsynPro6GetAsynPro618[12 - Num11] := Char(OctalDigitsView[Word(Arg3 and 7)]);
    Arg3 := Arg3 shr 3;
  end;
end;

{$F+}
function AsynPro6GetAsynPro619(Arg3: String): Longint;
var
  Idx2: Integer;
  Num12: Word;
  Total5: Longint;
  Total6: Longint;
  Idx3: Integer;
  Addr4: Pointer absolute Total6;
  Num13: Word absolute Idx2;
  Value: Byte absolute Arg3;
  Temp12: TItems absolute Arg3;
begin
  AsynPro6GetAsynPro619 := 0;
  Arg3 := AsynPro6GetAsynPro617(Arg3);
  if Value <= 10 then
  begin
    Addr4 := nil;
    Num12 := 1;
    for Idx2 := Value downto 1 do
    begin
      if not (Temp12[Num13] in AsynArea56View) then
      begin
        Exit;
      end;
      Val(Chr(Temp12[Num13]), Total5, Idx3);                          { Read the number and return the error position. }
      Total6 := Total5 * OctalWeightsView[Num12] + Total6;
      Inc(Num12);
    end;
    AsynPro6GetAsynPro619 := Total6;
  end;
end;

{$F+}
function AsynPro6GetAsynPro620(Arg3: Longint): Longint;
var
  Dispatch3: TByteArray12;
  Dispatch5: TByteArray8;
  Num14: Word;
  Value10: Longint;
  Total7: Longint absolute Dispatch5;
  Temp13: TFields26 absolute Dispatch3;
  Num15: Word absolute Dispatch3;
  Temp14: TFields27 absolute Dispatch5;
  Temp15: TFields28 absolute Dispatch3;
  Temp16: TFields29 absolute Dispatch3;
  Temp17: TFields30 absolute Dispatch3;
  Value11: Byte absolute Dispatch5;
  Value12: Byte absolute Num14;
  Value13: Byte absolute Value10;
begin
  UnpackTime(Arg3, DateTime(Dispatch3));                              { Separate the DOS date and time. }
  Total7 := AsynPr10GetAsynPr103(Temp13.v, Num15);
  Temp14.v := AsynPr10GetAsynPr104(Temp15.v, Temp16.v, Temp17.v);
  AsynPr10UpdateAsynPr103(Value11, Value11, 0, -(AsynArea52 * 3600));
  AsynPr10UpdateAsynPr102(Dispatch5, AsynArea73View, Value12, Value13);
  AsynPro6GetAsynPro620 := Longint(Num14) * 86400 + Value10;
end;

{$F+}
function AsynPro6GetAsynPro621(Arg3: Longint): Longint;
var
  Dispatch3: TByteArray12;
  Dispatch4: Longint;
  Dispatch5: Longint;
  Dispatch6: Longint;
  Value14: Byte;
  Value10: Byte;
  Value15: Byte;
  Value11: Byte absolute Dispatch5;
  Temp18: TFields19 absolute Dispatch3;
  Temp19: TFields31 absolute Dispatch3;
  Value16: Byte absolute Dispatch3;
  Temp20: TFields32 absolute Dispatch3;
  Temp21: TFields33 absolute Dispatch3;
  Temp22: TFields34 absolute Dispatch3;
begin
  AsynPr10UpdateAsynPr103(AsynArea73Value, Value11, 0, Arg3);
  AsynPr10UpdateAsynPr103(Value11, Value11, 0, AsynArea52 * 3600);
  UpdateAsynPr10(Dispatch5, Temp18.v, Temp19.v, Value16);
  AsynPr10UpdateAsynPr10(Dispatch4, Value14, Value10, Value15);
  Temp20.v := Value14;
  Temp21.v := Value10;
  Temp22.v := Value15;
  PackTime(DateTime(Dispatch3), Dispatch6);                           { Pack the date and time for DOS. }
  AsynPro6GetAsynPro621 := Dispatch6;
end;

{$F+}
function ReadTimeAsynPro6: Longint;
var
  Total: Longint;
  Dispatch4: TByteArray12;
  Num16: Word;
  Dispatch5: Word;
  Temp23: TFields32 absolute Dispatch4;
  Temp24: TFields33 absolute Dispatch4;
  Temp25: TFields34 absolute Dispatch4;
  Num17: Word absolute Dispatch4;
  Temp26: TFields35 absolute Dispatch4;
  Temp27: TFields36 absolute Dispatch4;
begin
  GetTime(Temp23.v, Temp24.v, Temp25.v, Num16);                       { Read the system clock. }
  GetDate(Num17, Temp26.v, Temp27.v, Dispatch5);
  PackTime(DateTime(Dispatch4), Total);
  ReadTimeAsynPro6 := AsynPro6GetAsynPro620(Total);
end;

{$F+}
procedure AsynPro6UpdateAsynPro623;
begin
  AsynArea74 := nil;
  AsynArea73 := AsynPr10GetAsynPr103(65537, 1970);
end;

end.
