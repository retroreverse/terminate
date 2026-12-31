{ ASCII file transfers. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit ApAscii;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure InitAscii(var Arg; Arg2: integer; Arg3: integer);
procedure FreeApAscii(var Arg3);
procedure SetDelays(Arg: pointer; Arg2: integer; Arg3: integer);
procedure SetApAscii(Arg3: pointer);
procedure SetApAscii2(Arg3: pointer);
implementation
uses ApKermit, ApAbsPcl, ApCom, ApTimer, HeapUtil, StrCase;
type
  NB=function: byte;
  NlB=function(Arg4: longint): byte;
  NlQ=procedure(Arg4: longint);
  TWriteProc=procedure(Arg4: longint; Arg5: byte);
  NliQ=procedure(Arg4: longint; Arg5: integer);
  NlvB=function(Arg4: longint; var Arg5): byte;
  NlviB=function(Arg4: longint; var Arg5; Arg6: integer): byte;
  NlviQ=procedure(Arg4: longint; var Arg5; Arg6: integer);
  NlvvB=function(Arg4: longint; var Arg5; var Arg6): byte;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Total: longint);
    1: (Buf2: array[1..65000] of byte);
    2: (Filler: array[1..4] of byte; Val: byte);
    3: (Filler2: array[1..29] of byte; Idx: integer);
    4: (Filler3: array[1..107] of byte; Val2: byte);
    5: (Filler4: array[1..120] of byte; Temp: NB) end;
  TVariantFieldRec=record case word of 0: (ItemCount: longint);
    1: (ItemPtr: pointer);
    2: (Filler5: array[1..4] of byte; ItemIndex: integer);
    3: (Filler6: array[1..6] of byte; ItemIndex2: integer);
    4: (Filler7: array[1..8] of byte; ItemValue: byte);
    5: (Filler8: array[1..9] of byte; ItemValue2: byte);
    6: (Filler9: array[1..10] of byte; ItemIndex3: integer) end;
  TVariantFieldRec2=record case word of 0: (ItemCount2: longint);
    1: (Filler10: array[1..29] of byte; ItemWord: word);
    2: (Filler11: array[1..31] of byte; ItemIndex4: integer);
    3: (Filler12: array[1..338] of byte; ItemCount3: longint);
    4: (Filler13: array[1..342] of byte; ItemCount4: longint);
    5: (Filler14: array[1..350] of byte; ItemValue3: byte);
    6: (Filler15: array[1..350] of byte; ItemField: TByteArray8);
    7: (Filler16: array[1..358] of byte; ItemCount5: longint) end;
  TVariantFieldRec3=record case word of 0: (ItemPtr2: pointer);
    1: (Filler17: array[1..12] of byte; ItemValue4: byte) end;
  TVariantFieldRec4=record case word of 0: (ItemCount6: longint);
    1: (Filler18: array[1..42] of byte; ItemField2: TStr79);
    2: (Filler19: array[1..42] of byte; ItemText: string);
    3: (Filler20: array[1..42] of byte; ItemValue5: byte);
    4: (Filler21: array[1..326] of byte; ItemField3: TWriteProc);
    5: (Filler22: array[1..330] of byte; ItemField4: NlB);
    6: (Filler23: array[1..393] of byte; ItemField5: NlQ);
    7: (Filler24: array[1..397] of byte; ItemField6: NlviB);
    8: (Filler25: array[1..401] of byte; ItemField7: NlQ);
    9: (Filler26: array[1..549] of byte; ItemCount7: longint) end;
  TVariantFieldRec5=record case word of 0: (ItemPtr3: pointer) end;
  TVariantFieldRec6=record case word of 0: (ItemValue6: byte) end;
  TVariantFieldRec7=record case word of 0: (Filler27: array[1..4] of byte; ItemIndex5: integer);
    1: (Filler28: array[1..6] of byte; ItemIndex6: integer) end;
  TVariantFieldRec8=record case word of 0: (ItemPtr4: pointer);
    1: (Filler29: array[1..4] of byte; ItemIndex7: integer);
    2: (Filler30: array[1..4] of byte; ItemWord2: word);
    3: (Filler31: array[1..6] of byte; ItemIndex8: integer);
    4: (Filler32: array[1..6] of byte; ItemWord3: word);
    5: (Filler33: array[1..8] of byte; ItemValue7: byte);
    6: (Filler34: array[1..9] of byte; ItemValue8: byte) end;
  TVariantFieldRec9=record case word of 0: (ItemCount8: longint);
    1: (ItemPtr5: pointer);
    2: (Filler35: array[1..31] of byte; ItemIndex9: integer);
    3: (Filler36: array[1..33] of byte; ItemIndex10: integer);
    4: (Filler37: array[1..35] of byte; ItemIndex11: integer);
    5: (Filler38: array[1..338] of byte; ItemCount9: longint);
    6: (Filler39: array[1..342] of byte; ItemCount10: longint);
    7: (Filler40: array[1..350] of byte; ItemField8: TByteArray8);
    8: (Filler41: array[1..358] of byte; ItemCount11: longint) end;
  TVariantFieldRec10=record case word of 0: (ItemCount12: longint);
    1: (ItemPtr6: pointer);
    2: (ItemIndex12: integer);
    3: (Filler42: array[1..2] of byte; ItemIndex13: integer);
    4: (Filler43: array[1..29] of byte; ItemIndex14: integer);
    5: (Filler44: array[1..29] of byte; ItemWord4: word);
    6: (Filler45: array[1..42] of byte; ItemField9: TStr79);
    7: (Filler46: array[1..42] of byte; ItemText2: string);
    8: (Filler47: array[1..326] of byte; ItemField10: TWriteProc);
    9: (Filler48: array[1..342] of byte; ItemCount13: longint);
    10: (Filler49: array[1..350] of byte; ItemValue9: byte);
    11: (Filler50: array[1..350] of byte; ItemField11: TByteArray8);
    12: (Filler51: array[1..358] of byte; ItemCount14: longint);
    13: (Filler52: array[1..381] of byte; ItemField12: NlQ);
    14: (Filler53: array[1..385] of byte; ItemField13: NlvvB);
    15: (Filler54: array[1..389] of byte; ItemField14: NlQ);
    16: (Filler55: array[1..549] of byte; ItemCount15: longint) end;
  TVariantFieldRec11=record case word of 0: (ItemPtr7: pointer);
    1: (Filler56: array[1..9] of byte; ItemValue10: byte) end;
  TVariantFieldRec12=record case word of 0: (ItemPtr8: pointer);
    1: (Filler57: array[1..31] of byte; ItemIndex15: integer);
    2: (Filler58: array[1..42] of byte; ItemValue11: byte);
    3: (Filler59: array[1..122] of byte; ItemField15: NlvB);
    4: (Filler60: array[1..249] of byte; ItemValue12: byte);
    5: (Filler61: array[1..254] of byte; ItemIndex16: integer) end;
  TVariantFieldRec13=record case word of 0: (ItemPtr9: pointer);
    1: (Filler62: array[1..8] of byte; ItemValue13: byte);
    2: (Filler63: array[1..9] of byte; ItemValue14: byte);
    3: (Filler64: array[1..10] of byte; ItemIndex17: integer);
    4: (Filler65: array[1..12] of byte; ItemValue15: byte) end;
  POctet=^byte;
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
var
  UILongView: TWriteProc absolute UILong;
  DigiLong3View: NliQ absolute DigiLong3;
  UartLong7View: NlviQ absolute UartLong7;
  AsciFlagValue: byte absolute AsciFlag;
  AsciNumIndex: integer absolute AsciNum;
  AsciNum2Index: integer absolute AsciNum2;
  AsciNum3Index: integer absolute AsciNum3;
  AsciiDelayIndex: integer absolute AsciiDelay;
  XferLong6Index: integer absolute XferLong6;
  DigiNum3Index: integer absolute DigiNum3;
  DigiNum3Word: word absolute DigiNum3;
{$F+}
procedure AllocateApAscii(var Arg7; Arg8: integer; Arg9: integer; Arg: integer; Arg2: integer; Arg3: integer); forward;
procedure PollApAscii(Arg9: pointer; var Arg2; Arg3: integer); forward;
procedure ApAsciiStartTimer(Arg3: pointer); forward;
procedure ApAsciiStartTimer2(Arg8: pointer; var Arg; var Arg3); forward;
procedure AllocateApAscii2(Arg3: pointer); forward;
{ Flag is set. }
function FlagIsSet(a, b: word): boolean; inline($5A/$58/$21/$D0/$74/$02/$B0/$01);
{ Init ascii. }
procedure InitAscii(var Arg; Arg2: integer; Arg3: integer);
begin
  AllocateApAscii(Arg, Arg2, Arg3, AsciNumIndex, AsciNum2Index, XferLong6Index);
end;
{ Allocate ap ascii. }
procedure AllocateApAscii(var Arg7; Arg8: integer; Arg9: integer; Arg: integer; Arg2: integer; Arg3: integer);
var Total2: longint;
  Val3: byte absolute Total2;
  ParamView: TDataView absolute Arg9;
begin
  DigiNum3Index := 0;
  ApAbsPclSetStatus(Val3, ParamView.Total, Arg3);
  if (DigiNum3Index<>0) then exit;
  if (not TryGetMem(Arg7, 13)) then
  begin
    FreeApAbsPcl(Val3);
    DigiLong3View(ParamView.Total, 8);
  end
  else
  begin
    with PVariant(pointer(Arg7))^ do
    begin
      ItemCount := Total2;
      PDataView(ItemPtr)^.Val := 8;
      ItemIndex := Arg;
      ItemIndex2 := Arg2;
      ItemValue := AsciFlagValue;
      ItemValue2 := 0;
      ItemIndex3 := AsciNum3Index;
      PDataView(ItemPtr)^.Idx := AsciiDelayIndex;
    end;
  end;
end;
{ Free ap ascii. }
procedure FreeApAscii(var Arg3);
begin
  with PVariant6(pointer(Arg3))^ do
    FreeApAbsPcl(POctet(pointer(Arg3))^);
  ReleaseMem(Arg3, 13);
end;
{ Set delays. }
procedure SetDelays(Arg: pointer; Arg2: integer; Arg3: integer);
begin
  with PVariant7(Arg)^ do
  begin
    ItemIndex5 := Arg2;
    ItemIndex6 := Arg3;
  end;
end;
{ Poll the ASCII transfer state. }
procedure PollApAscii(Arg9: pointer; var Arg2; Arg3: integer);
var Idx2: integer;
  Val4: byte;
begin
  with PVariant8(Arg9)^ do
  begin
    with PVariant9(ItemPtr4)^ do
    begin
      if ((ItemValue8=0) or (not FlagIsSet(ItemIndex10, 2048))) then
      begin
        if (not ApAbsPclStartTimer(Arg9, 1024, ItemIndex11)) then
        begin
          if ((DigiNum3Word mod 10000)=2926) then
            DigiLong3View(ItemCount8, 9902)
          else
            DigiLong3View(ItemCount8, 2921);
        end
        else
        begin
          Idx2 := 0;
          repeat
            if (PDataView(ItemPtr5)^.Temp<>0) then
            begin
              DigiNum3Index := 9902;
              exit;
            end;
            inc(ItemCount10, 1);
            dec(ItemCount9, 1);
            if (ItemCount9<0) then
              ItemCount9 := 0;
            inc(Idx2);
            Val4 := TDataView(Arg2).Buf2[Idx2];
            if ((Val4=26) and FlagIsSet(ItemIndex10, 2048)) then
            begin
              Idx2 := Arg3;
              ItemValue8 := 1;
            end
            else
            begin
              UILongView(ItemCount8, Val4);
              if (Val4=ItemValue7) then
              begin
                inc(ItemIndex9);
                if (ItemWord3>0) then
                  Delay(ItemIndex8);
                SetApAbsPcl4(Arg9, 0, 0);
              end
              else
              begin
                if (ItemWord2>0) then
                  Delay(ItemIndex7);
              end;
            end;
          until (Idx2=Arg3);
          if (ItemCount9<0) then
            ItemCount9 := 0;
          ItemCount11 := ElapsedTime(ItemField8);
          SetApAbsPcl4(Arg9, 0, 0);
        end;
      end;
    end;
  end;
end;
{ Start the timeout. }
procedure ApAsciiStartTimer(Arg3: pointer);
label Branch;
var Addr: pointer;
  Val3: byte absolute Addr;
  Val5: byte;
  Idx3: integer;
  Val6: byte absolute Idx3;
  Num7: word absolute Idx3;
  Num8: word;
  Idx4: integer absolute Num8;
  Num9: word;
  Idx5: integer absolute Num9;
  Val7: byte;
  Val8: byte;
  Total3: longint absolute Arg3;
  padL: array[1..4] of byte;
begin
  with PVariant10(YP(Arg3)^)^ do
  begin
    if (not TryGetMem(Val3, 1024)) then
    begin
      DigiLong3View(ItemCount12, 8);
      ShowLastStatus(Arg3);
    end
    else
    begin
      ItemField9 := UpperText(ItemText2);
      ItemField10(Total3, 4);
      DigiNum3Index := 0;
      ItemField12(Total3);
      if (DigiNum3Index=0) then
      begin
        NewTimer(ItemValue9, 1);                                        { Start the timeout. }
        ItemCount15 := 0;
        Idx3 := ItemIndex14;
        repeat
          Val5 := ItemField13(Total3, POctet(Addr)^, Val6);
          if (Num7<=0) then
            Val5 := 1
          else
          begin
            if (DigiNum3Index=0) then
            begin
              PollApAscii(Arg3, POctet(Addr)^, Idx3);
              if (DigiNum3Index<>0) then goto Branch;
              inc(ItemCount15, Num7);
            end;
          end;
        until (Val5<>0);
        DigiNum3Index := 9908;
        Num8 := OutBuffUsed(ItemCount12);
        while (OutBuffUsed(ItemCount12)>0) do
        begin
          Num9 := OutBuffUsed(ItemCount12);
          if ((Num8 - Num9)>ItemWord4) then
          begin
            ItemCount14 := ElapsedTime(ItemField11);
            SetApAbsPcl4(Arg3, 0, 0);
            if (PDataView(ItemPtr6)^.Temp<>0) then
            begin
              ItemCount13 := GetApAbsPcl(Arg3);
              break;
            end;
            if (InBuffUsed(ItemIndex13, ItemIndex12)>=2) then
            begin
              UartLong7View(ItemCount12, Val7, 1);
              UartLong7View(ItemCount12, Val8, 2);
              if ((Val7=24) and (Val8=24)) then
              begin
                FlushOutBuffer(ItemIndex13, ItemIndex12);
                DigiLong3View(ItemCount12, 9902);
                SetApAbsPcl4(Arg3, 0, 0);
                break;
              end;
            end;
            Idx4 := Idx5;
          end;
        end;
      end;
    end;
Branch:
    ItemField14(Total3);
    if (DigiNum3Index=9908) then
    begin
      DigiNum3Index := 0;
      ItemField10(Total3, 5);
    end
    else
      ItemField10(Total3, 6);
  end;
  ShowLastStatus(Arg3);
  ReleaseMem(Val3, 1024);
end;
{ Set the ASCII transfer state. }
procedure SetApAscii(Arg3: pointer);
var Total3: longint absolute Arg3;
begin
  with PVariant11(Arg3)^ do
  begin
    with PVariant12(ItemPtr7)^ do
    begin
      ResetStatus(Arg3);
      ShowFirstStatus(Arg3);
      ItemValue10 := 0;
      ItemIndex15 := 0;
      ItemValue12 := 1;
      ItemIndex16 := 0;
      if (ItemField15(Total3, ItemValue11)=0) then
      begin
        ShowLastStatus(Arg3);
        PDataView(ItemPtr8)^.Val2 := 0;
      end
      else
      begin
        ApAsciiStartTimer(Arg3);
        ShowLastStatus(Arg3);
        PDataView(ItemPtr8)^.Val2 := 0;
      end;
    end;
  end;
end;
{ Start the timeout. }
procedure ApAsciiStartTimer2(Arg8: pointer; var Arg; var Arg3);
var Val9: byte;
  Idx6: integer;
  Num10: word absolute Idx6;
  Val3: byte;
  Idx7: integer;
begin
  DigiNum3Index := 9918;
  with PVariant13(Arg8)^ do
  begin
    with PVariant2(ItemPtr9)^ do
    begin
      if (ItemValue14<>0) then
      begin
        DigiNum3Index := 9908;
        exit;
      end;
      Val9 := 0;
      Idx6 := 1;
      repeat
        ApComStartTimer(ItemCount2, Val3, ItemIndex17);
        if (DigiNum3Index=0) then
        begin
          TDataView(Arg).Buf2[Idx6] := Val3;
          inc(Idx6);
          if (Val3=ItemValue13) then
            inc(ItemIndex4);
        end
        else
        begin
          if ((DigiNum3Word mod 10000)=2923) then
          begin
            DigiNum3Index := 0;
            Val9 := 1;
            ItemValue14 := 1;
          end
          else
          begin
            if ((DigiNum3Word mod 10000)=2926) then
            begin
              DigiNum3Index := 0;
              Val9 := 1;
              ItemValue14 := 1;
            end;
          end;
        end;
        if (ItemValue15=0) then
        begin
          ItemValue15 := 1;
          NewTimer(ItemValue3, 1);                                      { Start the timeout. }
        end;
        if (Val3=26) then
        begin
          Val9 := 1;
          ItemValue14 := 1;
        end;
        if (Num10>ItemWord) then
          Val9 := 1;
      until (Val9<>0);
      dec(Idx6);
      integer(Arg3) := Idx6;
      inc(ItemCount4, Num10);
      dec(ItemCount3, Num10);
      if (ItemCount3<0) then
        ItemCount3 := 0;
      ItemCount5 := ElapsedTime(ItemField);
    end;
  end;
  Idx7 := DigiNum3Index;
  DigiNum3Index := 9918;
  SetApAbsPcl4(Arg8, 0, 0);
  DigiNum3Index := Idx7;
end;
{ Allocate ap ascii. }
procedure AllocateApAscii2(Arg3: pointer);
var Idx2: integer;
  Val10: byte absolute Idx2;
  Num11: word absolute Idx2;
  Addr2: pointer;
  Val11: byte absolute Addr2;
  Val6: byte;
  Val12: byte;
  Total3: longint absolute Arg3;
begin
  with PVariant3(Arg3)^ do
  begin
    with PVariant4(ItemPtr2)^ do
    begin
      ResetStatus(Arg3);
      DigiNum3Index := 0;
      ShowFirstStatus(Arg3);
      if (not TryGetMem(Val11, 1024)) then
      begin
        DigiLong3View(ItemCount6, 8);
        ShowLastStatus(Arg3);
        exit;
      end;
      if (ItemValue5=0) then
      begin
        DigiLong3View(ItemCount6, 9917);
        ShowLastStatus(Arg3);
        ReleaseMem(Val11, 4);
        exit;
      end
      else
        ItemField2 := UpperText(ItemText);
      ItemField3(Total3, 0);
      Val12 := 0;
      if (ItemField4(Total3)=0) then
      begin
        Val12 := 1;
        DigiLong3View(ItemCount6, 19919);
      end
      else
      begin
        ItemField5(Total3);
        if (DigiNum3Index<>0) then
        begin
          if (DigiNum3Index=9911) then
            Val12 := 1;
        end
        else
        begin
          ItemValue4 := 0;
          ItemCount7 := 0;
          repeat
            ApAsciiStartTimer2(Arg3, POctet(Addr2)^, Val10);
            if (DigiNum3Index=0) then
            begin
              Val6 := ItemField6(Total3, POctet(Addr2)^, Idx2);
              if (DigiNum3Index=0) then
                inc(ItemCount7, Num11)
              else
                break;
            end
            else
              Val6 := 1;
          until (Val6<>0);
        end;
      end;
      ItemField7(Total3);
      if (DigiNum3Index=9908) then
      begin
        DigiNum3Index := 0;
        ItemField3(Total3, 1);
      end
      else
      begin
        if (Val12<>0) then
          ItemField3(Total3, 3)
        else
          ItemField3(Total3, 2);
      end;
    end;
  end;
  ShowLastStatus(Arg3);
  ReleaseMem(Val11, 1024);
end;
{ Set the ASCII transfer state. }
procedure SetApAscii2(Arg3: pointer);
var padL: array[1..4] of byte;
begin
  with PVariant5(YP(Arg3)^)^ do
  begin
    AllocateApAscii2(Arg3);
    PDataView(ItemPtr3)^.Val2 := 0;
  end;
end;
end.
