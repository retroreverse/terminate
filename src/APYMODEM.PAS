{ Ymodem batch file transfers. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit ApYmodem;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure RunApYmodem(var Arg; Arg2: integer; Arg3: integer; Arg4: byte; Arg5: byte);
procedure FreeApYmodem(var Arg5);
procedure ApYmodemCheckStatus(Arg5: pointer);
procedure PollApYmodem(Arg5: pointer);
implementation
uses ApXmodem, ApAbsPcl, ApCom, ApTimer, HeapUtil, StrCase;
type
  NlB=function(Arg6: longint): byte;
  NlQ=procedure(Arg6: longint);
  TWriteProc=procedure(Arg6: longint; Arg7: byte);
  NlbbQ=procedure(Arg6: longint; Arg7: byte; Arg8: byte);
  NliQ=procedure(Arg6: longint; Arg7: integer);
  NlvB=function(Arg6: longint; var Arg7): byte;
  TReadProc=procedure(Arg6: longint; var Arg7);
  TDataFile=file of byte;
  TDataView=record case word of 0: (Total: longint);
    1: (Buf2: array[1..65000] of byte);
    2: (Filler: array[1..107] of byte; Val2: byte);
    3: (Filler2: array[1..124] of byte; Val3: byte) end;
  TVariantFieldRec=record case word of 0: (ItemPtr: pointer);
    1: (Filler3: array[1..5] of byte; ItemValue: byte);
    2: (Filler4: array[1..6] of byte; ItemValue2: byte);
    3: (Filler5: array[1..7] of byte; ItemValue3: byte);
    4: (Filler6: array[1..8] of byte; ItemValue4: byte);
    5: (Filler7: array[1..9] of byte; ItemValue5: byte) end;
  TVariantFieldRec2=record case word of 0: (Filler8: array[1..334] of byte; ItemField: NlQ) end;
  TVariantFieldRec3=record case word of 0: (ItemPtr2: pointer);
    1: (Filler9: array[1..38] of byte; ItemValue6: byte) end;
  TVariantFieldRec4=record case word of 0: (ItemPtr3: pointer);
    1: (Filler10: array[1..37] of byte; ItemValue7: byte);
    2: (Filler11: array[1..378] of byte; ItemValue8: byte) end;
  TVariantFieldRec5=record case word of 0: (ItemPtr4: pointer);
    1: (Filler12: array[1..7] of byte; ItemValue9: byte) end;
  TVariantFieldRec6=record case word of 0: (Filler13: array[1..346] of byte; ItemIndex: integer);
    1: (Filler14: array[1..346] of byte; ItemWord: word);
    2: (Filler15: array[1..348] of byte; ItemIndex2: integer) end;
  TVariantFieldRec7=record case word of 0: (ItemPtr5: pointer);
    1: (Filler16: array[1..5] of byte; ItemValue10: byte);
    2: (Filler17: array[1..7] of byte; ItemValue11: byte);
    3: (Filler18: array[1..8] of byte; ItemValue12: byte);
    4: (Filler19: array[1..9] of byte; ItemValue13: byte);
    5: (Filler20: array[1..10] of byte; ItemValue14: byte);
    6: (Filler21: array[1..14] of byte; ItemValue15: byte);
    7: (Filler22: array[1..15] of byte; ItemValue16: byte);
    8: (Filler23: array[1..16] of byte; ItemValue17: byte);
    9: (Filler24: array[1..16] of byte; ItemField2: TByteArray8);
    10: (Filler25: array[1..33] of byte; ItemIndex3: integer);
    11: (Filler26: array[1..33] of byte; ItemWord2: word);
    12: (Filler27: array[1..38] of byte; ItemValue18: byte);
    13: (Filler28: array[1..119] of byte; ItemCount: longint);
    14: (Filler29: array[1..124] of byte; ItemPtr6: pointer) end;
  TVariantFieldRec8=record case word of 0: (ItemCount2: longint);
    1: (ItemPtr7: pointer);
    2: (Filler30: array[1..5] of byte; ItemCount3: longint);
    3: (Filler31: array[1..13] of byte; ItemField3: NlbbQ);
    4: (Filler32: array[1..22] of byte; ItemValue19: byte);
    5: (Filler33: array[1..23] of byte; ItemWord3: word);
    6: (Filler34: array[1..29] of byte; ItemIndex4: integer);
    7: (Filler35: array[1..29] of byte; ItemWord4: word);
    8: (Filler36: array[1..31] of byte; ItemIndex5: integer);
    9: (Filler37: array[1..33] of byte; ItemIndex6: integer);
    10: (Filler38: array[1..42] of byte; ItemValue20: byte);
    11: (Filler39: array[1..42] of byte; ItemField4: TStr79);
    12: (Filler40: array[1..42] of byte; ItemText: string);
    13: (Filler41: array[1..258] of byte; ItemText2: string);
    14: (Filler42: array[1..338] of byte; ItemCount4: longint);
    15: (Filler43: array[1..342] of byte; ItemCount5: longint);
    16: (Filler44: array[1..346] of byte; ItemWord5: word);
    17: (Filler45: array[1..350] of byte; ItemValue21: byte);
    18: (Filler46: array[1..358] of byte; ItemCount6: longint);
    19: (Filler47: array[1..362] of byte; ItemValue22: byte);
    20: (Filler48: array[1..370] of byte; ItemValue23: byte);
    21: (Filler49: array[1..370] of byte; ItemField5: TByteArray8);
    22: (Filler50: array[1..378] of byte; ItemValue24: byte);
    23: (Filler51: array[1..379] of byte; ItemWord6: word) end;
  TVariantFieldRec9=record case word of 0: (Filler52: array[1..334] of byte; ItemField6: NlQ) end;
  TVariantFieldRec10=record case word of 0: (Filler53: array[1..4] of byte; ItemValue25: byte);
    1: (Filler54: array[1..17] of byte; ItemValue26: byte);
    2: (Filler55: array[1..22] of byte; ItemValue27: byte);
    3: (Filler56: array[1..363] of byte; ItemValue28: byte);
    4: (Filler57: array[1..366] of byte; ItemIndex7: integer);
    5: (Filler58: array[1..368] of byte; ItemIndex8: integer);
    6: (Filler59: array[1..558] of byte; ItemValue29: byte) end;
  TVariantFieldRec11=record case word of 0: (Filler60: array[1..124] of byte; ItemValue30: byte) end;
  TVariantFieldRec12=record case word of 0: (ItemPtr8: pointer);
    1: (Filler61: array[1..38] of byte; ItemValue31: byte);
    2: (Filler62: array[1..123] of byte; ItemValue32: byte) end;
  TVariantFieldRec13=record case word of 0: (ItemPtr9: pointer);
    1: (Filler63: array[1..249] of byte; ItemValue33: byte);
    2: (Filler64: array[1..254] of byte; ItemIndex9: integer) end;
  TVariantFieldRec14=record case word of 0: (ItemPtr10: pointer);
    1: (Filler65: array[1..7] of byte; ItemValue34: byte) end;
  TVariantFieldRec15=record case word of 0: (Filler66: array[1..346] of byte; ItemIndex10: integer);
    1: (Filler67: array[1..346] of byte; ItemWord7: word);
    2: (Filler68: array[1..348] of byte; ItemIndex11: integer) end;
  TVariantFieldRec16=record case word of 0: (ItemPtr11: pointer);
    1: (Filler69: array[1..4] of byte; ItemValue35: byte);
    2: (Filler70: array[1..5] of byte; ItemValue36: byte);
    3: (Filler71: array[1..6] of byte; ItemValue37: byte);
    4: (Filler72: array[1..7] of byte; ItemValue38: byte);
    5: (Filler73: array[1..8] of byte; ItemValue39: byte);
    6: (Filler74: array[1..9] of byte; ItemValue40: byte);
    7: (Filler75: array[1..11] of byte; ItemWord8: word);
    8: (Filler76: array[1..16] of byte; ItemValue41: byte);
    9: (Filler77: array[1..16] of byte; ItemField7: TByteArray8);
    10: (Filler78: array[1..25] of byte; ItemCount7: longint);
    11: (Filler79: array[1..29] of byte; ItemIndex12: integer);
    12: (Filler80: array[1..31] of byte; ItemIndex13: integer);
    13: (Filler81: array[1..37] of byte; ItemValue42: byte);
    14: (Filler82: array[1..38] of byte; ItemValue43: byte);
    15: (Filler83: array[1..39] of byte; ItemText3: string);
    16: (Filler84: array[1..39] of byte; ItemValue44: byte);
    17: (Filler85: array[1..119] of byte; ItemCount8: longint);
    18: (Filler86: array[1..123] of byte; ItemValue45: byte);
    19: (Filler87: array[1..124] of byte; ItemPtr12: pointer) end;
  TVariantFieldRec17=record case word of 0: (ItemCount9: longint);
    1: (ItemPtr13: pointer);
    2: (Filler88: array[1..5] of byte; ItemCount10: longint);
    3: (Filler89: array[1..9] of byte; ItemCount11: longint);
    4: (Filler90: array[1..22] of byte; ItemValue46: byte);
    5: (Filler91: array[1..27] of byte; ItemIndex14: integer);
    6: (Filler92: array[1..29] of byte; ItemIndex15: integer);
    7: (Filler93: array[1..29] of byte; ItemWord9: word);
    8: (Filler94: array[1..31] of byte; ItemIndex16: integer);
    9: (Filler95: array[1..33] of byte; ItemIndex17: integer);
    10: (Filler96: array[1..35] of byte; ItemWord10: word);
    11: (Filler97: array[1..42] of byte; ItemField8: TStr79);
    12: (Filler98: array[1..42] of byte; ItemValue47: byte);
    13: (Filler99: array[1..122] of byte; ItemField9: NlvB);
    14: (Filler100: array[1..338] of byte; ItemCount12: longint);
    15: (Filler101: array[1..342] of byte; ItemCount13: longint);
    16: (Filler102: array[1..350] of byte; ItemValue48: byte);
    17: (Filler103: array[1..358] of byte; ItemCount14: longint);
    18: (Filler104: array[1..362] of byte; ItemValue49: byte);
    19: (Filler105: array[1..370] of byte; ItemValue50: byte);
    20: (Filler106: array[1..370] of byte; ItemField10: TByteArray8);
    21: (Filler107: array[1..378] of byte; ItemValue51: byte);
    22: (Filler108: array[1..379] of byte; ItemWord11: word);
    23: (Filler109: array[1..381] of byte; ItemField11: NlQ);
    24: (Filler110: array[1..389] of byte; ItemField12: NlQ) end;
  POctet=^byte;
  YL=^longint;
  YP=^pointer;
  PDataView=^TDataView;
  PVariant=^TVariantFieldRec;
  PVariant2=^TVariantFieldRec2;
  PVariant3=^TVariantFieldRec3;
  PVariant4=^TVariantFieldRec4;
  PVariant5=^TVariantFieldRec5;
  PVariant6=^TVariantFieldRec6;
  PVariant7=^TVariantFieldRec7;
  PVariant8=^TVariantFieldRec8;
  PVariant9=^TVariantFieldRec9;
  PVariant10=^TVariantFieldRec10;
  PVariant11=^TVariantFieldRec11;
  PVariant12=^TVariantFieldRec12;
  PVariant13=^TVariantFieldRec13;
  PVariant14=^TVariantFieldRec14;
  PVariant15=^TVariantFieldRec15;
  PVariant16=^TVariantFieldRec16;
  PVariant17=^TVariantFieldRec17;
var
  UILong2View: NlB absolute UILong2;
  UILongView: TWriteProc absolute UILong;
  DigiLong3View: NliQ absolute DigiLong3;
  RegFLongView: TReadProc absolute RegFLong;
  YmodFlagValue: byte absolute YmodFlag;
  YmodFlag2Value: byte absolute YmodFlag2;
  ZmodFlag4Value: byte absolute ZmodFlag4;
  YmodNumIndex: integer absolute YmodNum;
  YmodemStateIndex: integer absolute YmodemState;
  YmodNum2Index: integer absolute YmodNum2;
  YmodemDelayIndex: integer absolute YmodemDelay;
  XferLong6Index: integer absolute XferLong6;
  DigiNum3Index: integer absolute DigiNum3;
  YmodNumCount: longint absolute YmodNum;
{$F+}
procedure AllocateApYmodem(var Arg9; Arg: integer; Arg2: integer; Arg3: byte; Arg4: byte; Arg5: integer); forward;
procedure SetApYmodem(Arg5: pointer); forward;
function RunApYmodem2(Arg5: pointer): byte; forward;
procedure SetApYmodem2(Arg5: pointer); forward;
function RunApYmodem3(Arg5: pointer): byte; forward;
{ Flag is set. }
function FlagIsSet(a, b: word): boolean; inline($5A/$58/$21/$D0/$74/$02/$B0/$01);
{ Lo case. }
function LoCase(c: byte): byte; inline($58/$3C/$41/$72/$06/$3C/$5A/$77/$02/$0C/$20);
{ Call the Ymodem batch. }
procedure RunApYmodem(var Arg; Arg2: integer; Arg3: integer; Arg4: byte; Arg5: byte);
begin
  AllocateApYmodem(Arg, Arg2, Arg3, Arg4, Arg5, XferLong6Index);
end;
{ Allocate ap ymodem. }
procedure AllocateApYmodem(var Arg9; Arg: integer; Arg2: integer; Arg3: byte; Arg4: byte; Arg5: integer);
var Total2: longint;
  Val4: byte absolute Total2;
  ParamView: TDataView absolute Arg2;
begin
  DigiNum3Index := 0;
  longint(Arg9) := 0;
  ApAbsPclSetStatus(Val4, ParamView.Total, Arg5);
  if (DigiNum3Index=0) then
  begin
    if (not TryGetMem(Arg9, 128)) then
    begin
      FreeApAbsPcl(Val4);
      DigiLong3View(ParamView.Total, 8);
    end
    else
    begin
      if (not TryGetMem(PDataView(pointer(Arg9))^.Val3, 1029)) then
      begin
        FreeApAbsPcl(Val4);
        ReleaseMem(Arg9, 128);
        DigiLong3View(ParamView.Total, 8);
      end
      else
      begin
        YL(pointer(Arg9))^ := Total2;
        with PVariant(pointer(Arg9))^ do
        begin
          with PVariant10(ItemPtr)^ do
          begin
            ItemValue := Arg3;
            Set1KMode(pointer(Arg9), Arg3);
            ItemValue2 := 91;
            ItemValue3 := YmodFlag2Value;
            ItemValue4 := 1;
            ItemIndex7 := YmodNum2Index;
            ItemIndex8 := YmodemDelayIndex;
            ItemValue27 := 3;
            ItemValue26 := 1;
            ItemValue5 := Arg4;
            if (ItemValue5<>0) then
            begin
              ItemValue25 := 5;
              ItemIndex8 := 0;
            end
            else
              ItemValue25 := 4;
            ItemValue28 := 0;
            ItemValue29 := 1;
          end;
        end;
      end;
    end;
  end;
end;
{ Free ap ymodem. }
procedure FreeApYmodem(var Arg5);
begin
  with PVariant11(pointer(Arg5))^ do
  begin
    FreeApAbsPcl(POctet(pointer(Arg5))^);
    ReleaseMem(ItemValue30, 1029);
  end;
  ReleaseMem(Arg5, 128);
end;
{ Set the Ymodem batch. }
procedure SetApYmodem(Arg5: pointer);
begin
  with PVariant12(Arg5)^ do
  begin
    with PVariant13(ItemPtr8)^ do
    begin
      ItemValue33 := 1;
      ItemIndex9 := 0;
      ItemValue32 := 0;
      PDataView(ItemPtr9)^.Val2 := 1;
    end;
    ResetStatus(Arg5);
    DigiNum3Index := 9909;
    ShowFirstStatus(Arg5);
    DigiNum3Index := 0;
    ItemValue31 := 0;
  end;
end;
{ Call the Ymodem batch. }
function RunApYmodem2(Arg5: pointer): byte;
var Buf3: array[1..255] of byte;
  Val5: byte absolute Buf3;
  Val6: byte;
  Temp: string absolute Val6;
  Val7: byte;
  Idx: integer;
  Temp2: TStr67;
  Temp3: TStr8;
  Temp4: string absolute Temp3;
  Temp5: TStr4;
  Temp6: string absolute Temp5;
  Val8: byte;
  Buf4: array[0..32759] of byte absolute Val6;
  Total3: longint absolute Arg5;
  { Check for timeout. }
  function ApYmodemStartTimer: boolean;
  begin
    with PVariant14(Arg5)^ do
    begin
      with PVariant15(ItemPtr10)^ do
      begin
        inc(ItemIndex10);
        inc(ItemIndex11);
        ApYmodemStartTimer := (ItemValue34<ItemWord7);
      end;
    end;
  end;
begin
  with PVariant16(Arg5)^ do
  begin
    with PVariant17(ItemPtr11)^ do
    begin
      if (ItemValue43<>7) then
      begin
        if ((ItemValue43<>9) and ApXmodemSetStatus2(Arg5)) then
          ItemValue43 := 8;
        if (TimerExpired(ItemField10) or (ItemValue51<>0)) then
        begin
          ItemValue51 := 0;
          NewTimer(ItemValue50, ItemWord11);
          SetApAbsPcl4(Arg5, 0, 0);
        end;
      end;
      case ItemValue43 of
        0:
        begin
          ItemValue43 := 1;
          ItemIndex14 := 0;
          if (not ApXmodemStartTimer(Arg5)) then
            ItemValue43 := 8;
        end;
        1:
        begin
          if (UILong2View(ItemCount9)<>0) then
          begin
            if GetApXmodem(Arg5) then
            begin
              NewTimer(ItemValue48, 1);                                 { Start the timeout. }
              NewTimer(ItemValue41, ItemWord10);
              ItemValue43 := 2;
              if (ItemValue40<>0) then
                ItemValue38 := 0;
            end
            else
            begin
              if (DigiNum3Index=9901) then
                ItemValue43 := 8
              else
              begin
                if (not ApXmodemStartTimer(Arg5)) then
                  ItemValue43 := 8;
              end;
            end;
          end
          else
          begin
            if (TimerExpired(ItemField7) and (not ApXmodemStartTimer(Arg5))) then
              ItemValue43 := 8;
          end;
        end;
        2:
        begin
          if (ItemField9(Total3, ItemValue44)<>0) then
          begin
            ItemField8 := UpperText(ItemText3);
            fillchar(POctet(ItemPtr12)^, 1024, 0);
            fsplit(ItemText3, Temp2, Temp3, Temp5);
            if FlagIsSet(ItemIndex17, 1) then
              Temp := ItemText3
            else
              Temp := Temp4+Temp6;
            Val7 := Val6;
            for Idx := 1 to Val7 do
            begin
              Buf4[Idx] := LoCase(Buf4[Idx]);
              if (Buf4[Idx]=92) then
                Buf4[Idx] := 47;
            end;
            move(Val5, POctet(ItemPtr12)^, Val7);
            ItemField11(Total3);
            if (DigiNum3Index=0) then
            begin
              ItemCount8 := ItemCount10;
              str(ItemCount10, Temp);
              move(Val5, PDataView(ItemPtr12)^.Buf2[(Val7 + 2)], Val6);
              inc(Val7, Val6);
              if (ItemCount11<>0) then
              begin
                Temp := ' '+OctalStr(ApAbsPclUnpackDate(ItemCount11));
                move(Val5, PDataView(ItemPtr12)^.Buf2[(Val7 + 2)], Val6);
                Val7 := ((Val7 + 2) + Val6);
              end;
              if (Val7<=128) then
              begin
                ItemIndex15 := 128;
                ItemValue36 := 0;
                ItemValue35 := 1;
              end
              else
              begin
                ItemIndex15 := 1024;
                ItemValue36 := 1;
                ItemValue35 := 2;
              end;
              ItemCount10 := ItemWord9;
              ItemCount12 := ItemWord9;
              ItemCount13 := 0;
              ItemCount14 := 0;
              ItemValue47 := 0;
              ItemValue43 := 3;
              ItemIndex12 := 0;
              ItemIndex13 := 1;
            end;
          end
          else
            ItemValue43 := 8;
        end;
        3:
        begin
          ItemIndex16 := 0;
          ProcessApXmodem(Arg5, POctet(ItemPtr12)^, ItemIndex15, 32);
          if (DigiNum3Index<>0) then
          begin
            ItemValue43 := 8;
            RunApYmodem2 := 0;
            exit;
          end;
          ItemValue45 := 1;
          ItemValue43 := 4;
          NewTimer(ItemValue41, 1092);                                  { Start the timeout. }
        end;
        4:
        begin
          if ((OutBuffUsed(ItemCount9)<=1) or TimerExpired(ItemField7)) then
          begin
            NewTimer(ItemValue41, ItemValue37);
            ItemValue43 := 5;
          end;
        end;
        5:
        begin
          if (UILong2View(ItemCount9)<>0) then
          begin
            if (ItemValue40<>0) then
              ItemValue43 := 6
            else
            begin
              if ApXmodemSetStatus3(Arg5) then
                ItemValue43 := 6
              else
              begin
                if ApYmodemStartTimer then
                  ItemValue43 := 8
                else
                  ItemValue43 := 3;
              end;
            end;
          end
          else
          begin
            if TimerExpired(ItemField7) then
            begin
              if ApYmodemStartTimer then
                ItemValue43 := 8
              else
                ItemValue43 := 3;
            end;
          end;
        end;
        6:
        begin
          ItemCount13 := 0;
          ItemCount14 := 0;
          inc(ItemValue49);
          ItemField8 := UpperText(ItemText3);
          ItemCount10 := ItemCount8;
          ItemCount12 := ItemCount8;
          ItemValue36 := 1;
          ItemIndex15 := 1024;
          ItemValue35 := 2;
          ItemValue39 := 1;
          ItemValue46 := 1;
          ItemValue51 := 1;
          ItemValue42 := 0;
          ItemValue43 := 7;
          Val8 := 0;
          ItemCount7 := 0;
        end;
        7:
        begin
          Val8 := ApXmodemSetStatus6(Arg5);
          if (Val8=2) then
          begin
            if (DigiNum3Index=0) then
              ItemValue43 := 0
            else
            begin
              ItemValue45 := 0;
              ItemValue43 := 8;
            end;
          end;
          PDataView(ItemPtr13)^.Val2 := 1;
        end;
        8:
        begin
          ItemField12(Total3);
          if (ItemValue45<>0) then
          begin
            fillchar(POctet(ItemPtr12)^, 128, 0);
            ItemIndex16 := 0;
            ItemValue36 := 0;
            ItemIndex15 := 128;
            ItemValue35 := 1;
            ItemIndex12 := 0;
            ItemIndex13 := 1;
            ProcessApXmodem(Arg5, POctet(ItemPtr12)^, ItemIndex15, 32);
          end;
          NewTimer(ItemValue41, ItemWord8);                             { Start the timeout. }
          ItemValue43 := 9;
        end;
        9:
        begin
          if ((OutBuffUsed(ItemCount9)<=1) or TimerExpired(ItemField7)) then
          begin
            ShowLastStatus(Arg5);
            ItemValue43 := 10;
            PDataView(ItemPtr13)^.Val2 := 0;
          end;
        end;
      end;
    end;
    case ItemValue43 of
      7:
        RunApYmodem2 := Val8;
      0, 2, 3, 6, 8:
        RunApYmodem2 := 0;
      9, 1, 4, 5:
        RunApYmodem2 := 1;
      10:
        RunApYmodem2 := 2;
    end;
  end;
end;
{ Ap ymodem check status. }
procedure ApYmodemCheckStatus(Arg5: pointer);
var Val9: byte;
  Total3: longint absolute Arg5;
  padL: array[1..4] of byte;
begin
  with PVariant2(YP(Arg5)^)^ do
  begin
    SetApYmodem(Arg5);
    if (DigiNum3Index<>0) then exit;
    repeat
      Val9 := RunApYmodem2(Arg5);
      if (Val9=1) then
        ItemField(Total3);
    until (Val9=2);
  end;
end;
{ Set the Ymodem batch. }
procedure SetApYmodem2(Arg5: pointer);
begin
  with PVariant3(Arg5)^ do
  begin
    with PVariant4(ItemPtr2)^ do
    begin
      PDataView(ItemPtr3)^.Val2 := 1;
      ItemValue7 := 0;
      ResetStatus(Arg5);
      ShowFirstStatus(Arg5);
      ItemValue8 := 1;
    end;
    ItemValue6 := 11;
  end;
end;
{ Call the Ymodem batch. }
function RunApYmodem3(Arg5: pointer): byte;
label Branch;
var Temp7: TStr67;
  Temp8: TStr8;
  Temp9: string absolute Temp8;
  Temp10: TStr4;
  Temp11: string absolute Temp10;
  Val10: byte;
  Temp12: file;
  Temp13: string;
  Val11: byte absolute Temp13;
  Total4: longint;
  Idx2: integer;
  Val12: byte absolute Idx2;
  Idx3: integer;
  Idx4: integer;
  Val13: byte absolute Idx4;
  Val14: byte;
  Idx5: integer;
  Idx6: integer;
  Val15: byte;
  Idx7: integer;
  Idx8: integer;
  Num7: word absolute Idx8;
  Buf5: array[0..32759] of byte absolute Temp13;
  Total3: longint absolute Arg5;
  { Check for timeout. }
  function ApYmodemAssignFile: boolean;
  begin
    with PVariant5(Arg5)^ do
    begin
      with PVariant6(ItemPtr4)^ do
      begin
        inc(ItemIndex);
        inc(ItemIndex2);
        ApYmodemAssignFile := (ItemValue9<ItemWord);
      end;
    end;
  end;
begin
  with PVariant7(Arg5)^ do
  begin
    with PVariant8(ItemPtr5)^ do
    begin
      if (ItemValue18<>19) then
      begin
        if ApXmodemSetStatus2(Arg5) then
          ItemValue18 := 20;
        if (TimerExpired(ItemField5) or (ItemValue24<>0)) then
        begin
          ItemValue24 := 0;
          NewTimer(ItemValue23, ItemWord6);
          if (ItemValue22<>0) then
            SetApAbsPcl4(Arg5, 0, 0);
        end;
      end;
      case ItemValue18 of
        11:
        begin
          ItemCount3 := 0;
          ItemCount4 := 0;
          ItemCount5 := 0;
          ItemCount6 := 0;
          ItemIndex5 := 0;
          ItemValue20 := 0;
          fillchar(POctet(ItemPtr6)^, 1024, 0);
          ItemValue19 := 3;
          ItemValue10 := 0;
          Idx2 := 128;
          ItemIndex5 := 0;
          NewTimer(ItemValue17, ZmodFlag4Value);                        { Start the timeout. }
          ItemValue18 := 12;
        end;
        12:
        begin
          if TimerExpired(ItemField2) then
          begin
            YmodFlagValue := GetHandshakeChar(Arg5);
            UILongView(ItemCount2, YmodFlagValue);
            ItemValue15 := 0;
            ItemValue16 := 0;
            ItemValue18 := 13;
            NewTimer(ItemValue17, ItemWord3);
            ItemValue14 := 1;
          end;
        end;
        13:
        begin
          if (UILong2View(ItemCount2)<>0) then
          begin
            ItemValue18 := 14;
            if (ItemValue13<>0) then
              ItemValue11 := 0;
          end
          else
          begin
            if TimerExpired(ItemField2) then
            begin
              if ApYmodemAssignFile then
                ItemValue18 := 8
              else
              begin
                if (ItemWord5>3) then
                  YmodFlagValue := 21;
                UILongView(ItemCount2, 21);
                NewTimer(ItemValue17, ItemWord3);                       { Start the timeout. }
              end;
            end;
          end;
        end;
        14:
        begin
          if (UILong2View(ItemCount2)<>0) then
          begin
            if GetApXmodem3(Arg5, Val10) then
            begin
              case Val10 of
                1, 2:
                begin
                  if (Val10=1) then
                    ItemIndex4 := 128
                  else
                    ItemIndex4 := 1024;
                  if (ItemValue14<>0) then
                    NewTimer(ItemValue21, 1);
                  ItemValue18 := 15;
                  ItemIndex3 := 0;
                end;
                24:
                begin
                  ItemValue15 := 0;
                  inc(ItemValue16);
                  if (ItemValue16>2) then
                  begin
                    ApXmodemSetStatus(Arg5);
                    ItemValue18 := 20;
                  end;
                end;
                4:
                begin
                  ItemValue16 := 0;
                  inc(ItemValue15);
                  if (ItemValue15=1) then
                    UILongView(ItemCount2, 21)
                  else
                  begin
                    UILongView(ItemCount2, 6);
                    ItemValue18 := 20;
                  end;
                end;
              end;
            end;
          end
          else
          begin
            if TimerExpired(ItemField2) then
            begin
              if ApYmodemAssignFile then
                ItemValue18 := 8
              else
                NewTimer(ItemValue17, ItemWord3);                       { Start the timeout. }
            end;
          end;
        end;
        15:
        begin
          if (UILong2View(ItemCount2)<>0) then
          begin
            Idx8 := 1;
            while ((UILong2View(ItemCount2)<>0) and ((Num7<10) and ((ItemWord4 + 4)>ItemWord2))) do
            begin
              RegFLongView(ItemCount2, Val10);
              inc(ItemIndex3);
              inc(Idx8);
              PDataView(ItemPtr6)^.Buf2[ItemIndex3] := Val10;
            end;
            if ((ItemWord4 + 4)<=ItemWord2) then
              ItemValue18 := 16
            else
            begin
              if TimerExpired(ItemField2) then
              begin
                if ApYmodemAssignFile then
                  ItemValue18 := 20
                else
                  ItemValue18 := 11;
              end;
            end;
          end;
        end;
        16:
        begin
          ApXmodemSetStatus4(Arg5, POctet(ItemPtr6)^, Val12, YmodFlagValue);
          Idx7 := DigiNum3Index;
          SendHandshakeChar(Arg5, YmodFlagValue);
          if (Idx7=0) then
          begin
            Val14 := 1;
            Idx4 := 1;
            while ((Idx4<129) and (Val14<>0)) do
            begin
              if (PDataView(ItemPtr6)^.Buf2[Idx4]<>0) then
                Val14 := 0;
              inc(Idx4);
            end;
            if (Val14<>0) then
            begin
              ItemValue18 := 20;
              goto Branch;
            end;
            Idx3 := 1;
            Idx4 := 0;
            while ((PDataView(ItemPtr6)^.Buf2[Idx3]<>0) and (Idx3<255)) do
            begin
              inc(Idx4);
              Buf5[Idx4] := PDataView(ItemPtr6)^.Buf2[Idx3];
              inc(Idx3);
            end;
            Val11 := Val13;
            for Idx4 := 1 to Val11 do
            begin
              if (Buf5[Idx4]=47) then
                Buf5[Idx4] := 92;
              Buf5[Idx4] := CountryUpper(Buf5[Idx4]);
            end;
            ItemField4 := Temp13;
            fsplit(ItemText, Temp7, Temp8, Temp10);
            if (not FlagIsSet(ItemIndex6, 2)) then
              ItemField4 := GetStrCase(ItemText2)+Temp9+Temp11;
            Idx4 := 1;
            inc(Idx3);
            while ((PDataView(ItemPtr6)^.Buf2[Idx3]<>0) and ((PDataView(ItemPtr6)^.Buf2[Idx3]<>32) and (Idx4<=255))) do
            begin
              Buf5[Idx4] := PDataView(ItemPtr6)^.Buf2[Idx3];
              inc(Idx4);
              inc(Idx3);
            end;
            dec(Idx4);
            Val11 := Val13;
            if (Val11=0) then
              ItemCount3 := 0
            else
            begin
              val(Temp13, ItemCount3, Idx5);
              if (Idx5<>0) then
                ItemCount3 := 0;
            end;
            ItemCount4 := ItemCount3;
            Idx4 := 1;
            inc(Idx3);
            while ((PDataView(ItemPtr6)^.Buf2[Idx3]<>0) and ((PDataView(ItemPtr6)^.Buf2[Idx3]<>32) and (Idx4<=255))) do
            begin
              Buf5[Idx4] := PDataView(ItemPtr6)^.Buf2[Idx3];
              inc(Idx4);
              inc(Idx3);
            end;
            dec(Idx4);
            Val11 := Val13;
            if (Val11=0) then
              YmodNumCount := 0
            else
            begin
              YmodNumCount := OctalStr2Long(Temp13);
              if (YmodNumCount=0) then
              begin
                DigiLong3View(ItemCount2, 19913);
                YmodNumCount := 0;
                ItemField3(Total3, 0, 0);
                DigiNum3Index := 0;
              end;
            end;
            ItemCount5 := 0;
            ItemCount6 := 0;
            ItemValue19 := 3;
            ItemValue10 := 1;
            ItemIndex4 := 1024;
            ItemValue12 := 1;
            ItemCount := ItemCount3;
            ItemValue18 := 18;
          end
          else
          begin
            if (ItemValue13<>0) then
              ItemValue18 := 20
            else
            begin
              ItemValue18 := 13;
              NewTimer(ItemValue17, ItemWord3);                         { Start the timeout. }
            end;
          end;
        end;
        18:
        begin
          SetApXmodem4(Arg5);
          ItemValue18 := 19;
          Val15 := 0;
        end;
        19:
        begin
          Val15 := RunApXmodem2(Arg5);
          if (Val15=2) then
          begin
            if (DigiNum3Index=0) then
            begin
              assign(Temp12, ItemText);
              reset(Temp12, 1);
              if (ioresult=0) then
              begin
                if (ItemCount<>0) then
                begin
                  Total4 := filesize(Temp12);
                  if ((Total4 - ItemCount)<1024) then
                  begin
                    seek(Temp12, ItemCount);
                    truncate(Temp12);
                    Idx6 := ioresult;
                    if (Idx6<>0) then
                    begin
                      DigiLong3View(ItemCount2, (Idx6 + 10000));
                      DigiNum3Index := 0;
                    end;
                  end;
                end;
                if (YmodNumCount<>0) then
                begin
                  YmodNumCount := ApAbsPclPackDate(YmodemStateIndex, YmodNumIndex);
                  setftime(Temp12, YmodNumCount);
                  Idx6 := ioresult;
                  if (Idx6<>0) then
                  begin
                    DigiLong3View(ItemCount2, (Idx6 + 10000));
                    DigiNum3Index := 0;
                  end;
                end;
              end;
              close(Temp12);
              if (ioresult<>0) then;
              ItemValue18 := 11;
              NewTimer(ItemValue17, ItemWord3);                         { Start the timeout. }
              ItemValue24 := 1;
            end
            else
              ItemValue18 := 20;
          end;
        end;
        20:
        begin
          ShowLastStatus(Arg5);
          ItemValue18 := 21;
          PDataView(ItemPtr7)^.Val2 := 0;
        end;
      end;
    end;
Branch:
    case ItemValue18 of
      19:
        RunApYmodem3 := Val15;
      11, 17, 16, 20, 18:
        RunApYmodem3 := 0;
      12, 13, 14, 15:
        RunApYmodem3 := 1;
      21:
        RunApYmodem3 := 2;
    end;
  end;
end;
{ Poll the Ymodem batch. }
procedure PollApYmodem(Arg5: pointer);
var Val9: byte;
  Total3: longint absolute Arg5;
  padL: array[1..4] of byte;
begin
  with PVariant9(YP(Arg5)^)^ do
  begin
    SetApYmodem2(Arg5);
    if (DigiNum3Index<>0) then exit;
    repeat
      Val9 := RunApYmodem3(Arg5);
      if (Val9=1) then
        ItemField6(Total3);
    until (Val9=2);
  end;
end;
end.
