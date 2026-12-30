{ Communications port services. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit ApCom;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure ChangeBufferSizes(Arg: pointer; Arg2: integer; Arg3: integer);
procedure ApComStartTimer(Arg4: longint; var Arg2; Arg3: integer);
procedure PutString(Arg: pointer; Arg3: string);
procedure ApComCopyData(Arg5: pointer; var Arg4; Arg: integer; var Arg3);
procedure FlushInBuffer(Arg2: integer; Arg3: integer);
procedure FlushOutBuffer(Arg2: integer; Arg3: integer);
function InBuffUsed(Arg2: integer; Arg3: integer): word;
function OutBuffUsed(Arg3: longint): word;
function OutBuffFree(Arg2: integer; Arg3: integer): word;
procedure DrainOutBuffer(Arg2: pointer; Arg3: integer);
procedure SWFlowEnable(Arg4: integer; Arg: integer; Arg2: integer; Arg3: integer);
procedure RunApCom(Arg2: integer; Arg3: integer);
function GetApCom(Arg3: longint): byte;
procedure HWFlowEnable(Arg6: integer; Arg4: integer; Arg: integer; Arg2: integer; Arg3: integer);
procedure RunApCom2(Arg2: integer; Arg3: integer);
function GetApCom2(Arg3: longint): byte;
procedure SetDTR(Arg2: pointer; Arg3: byte);
procedure SetRTS(Arg2: pointer; Arg3: byte);
function CheckCTS(Arg2: integer; Arg3: integer): boolean;
function CheckDSR(Arg2: integer; Arg3: integer): boolean;
function GetApCom3(Arg2: integer; Arg3: integer): boolean;
function CheckDeltaRI(Arg2: integer; Arg3: integer): boolean;
function GetBaseAddr(Arg3: pointer): integer;
procedure SetApCom3(Arg: pointer; Arg3: pointer);
procedure SetApCom4(Arg: pointer; Arg3: pointer);
function ProtocolInProgress(Arg3: pointer): byte;
function ApComCheckTimer(Arg: pointer; Arg3: TByteArray8): boolean;
procedure SetApCom5(Arg: integer; Arg2: integer; Arg3: integer);
implementation
uses ApTimer, ApMisc, HeapUtil;
type
  Temp=array[0..65519] of byte;
  NB=function: byte;
  NlB=function(Arg7: longint): byte;
  NlQ=procedure(Arg7: longint);
  TWriteProc=procedure(Arg7: longint; Arg8: byte);
  NlbbQ=procedure(Arg7: longint; Arg8: byte; Arg9: byte);
  NlbiiiQ=procedure(Arg7: longint; Arg8: byte; Arg9: integer; Arg10: integer; Arg11: integer);
  NlbliQ=procedure(Arg7: longint; Arg8: byte; Arg9: longint; Arg10: integer);
  NliQ=procedure(Arg7: longint; Arg8: integer);
  TReadProc=procedure(Arg7: longint; var Arg8);
  NlvvvvQ=procedure(Arg7: longint; var Arg8; var Arg9; var Arg10; var Arg11);
  TDataFile=file of byte;
  TDataView=record case word of 0: (Val: byte);
    1: (Buf2: array[0..254] of byte);
    2: (Total: longint);
    3: (Addr: pointer);
    4: (Filler: array[1..2] of byte; Idx: integer);
    5: (Filler2: array[1..10] of byte; Idx2: integer);
    6: (Filler3: array[1..80] of byte; Val2: byte);
    7: (Filler4: array[1..81] of byte; Val3: byte);
    8: (Filler5: array[1..93] of byte; Val4: byte);
    9: (Filler6: array[1..107] of byte; Val5: byte);
    10: (Filler7: array[1..120] of byte; Temp2: NB);
    11: (Filler8: array[1..120] of byte; Total2: longint) end;
  TVariantFieldRec=record case word of 0: (Filler9: array[1..4] of byte; ItemIndex: integer);
    1: (Filler10: array[1..6] of byte; ItemIndex2: integer);
    2: (Filler11: array[1..26] of byte; ItemCount: longint);
    3: (Filler12: array[1..30] of byte; ItemCount2: longint);
    4: (Filler13: array[1..34] of byte; ItemCount3: longint);
    5: (Filler14: array[1..38] of byte; ItemCount4: longint);
    6: (Filler15: array[1..38] of byte; ItemIndex3: integer) end;
  TVariantFieldRec2=record case word of 0: (Filler16: array[1..8] of byte; ItemIndex4: integer);
    1: (Filler17: array[1..10] of byte; ItemIndex5: integer);
    2: (Filler18: array[1..42] of byte; ItemCount5: longint);
    3: (Filler19: array[1..46] of byte; ItemCount6: longint);
    4: (Filler20: array[1..50] of byte; ItemCount7: longint);
    5: (Filler21: array[1..54] of byte; ItemCount8: longint);
    6: (Filler22: array[1..54] of byte; ItemIndex6: integer) end;
  TVariantFieldRec3=record case word of 0: (Filler23: array[1..4] of byte; ItemIndex7: integer);
    1: (Filler24: array[1..58] of byte; ItemCount9: longint);
    2: (Filler25: array[1..62] of byte; ItemCount10: longint);
    3: (Filler26: array[1..66] of byte; ItemCount11: longint);
    4: (Filler27: array[1..70] of byte; ItemCount12: longint);
    5: (Filler28: array[1..70] of byte; ItemIndex8: integer) end;
  TVariantFieldRec4=record case word of 0: (Filler29: array[1..4] of byte; ItemIndex9: integer);
    1: (Filler30: array[1..8] of byte; ItemIndex10: integer);
    2: (Filler31: array[1..26] of byte; ItemValue: byte);
    3: (Filler32: array[1..42] of byte; ItemValue2: byte);
    4: (Filler33: array[1..58] of byte; ItemValue3: byte);
    5: (Filler34: array[1..93] of byte; ItemValue4: byte);
    6: (Filler35: array[1..94] of byte; ItemValue5: byte) end;
  TVariantFieldRec5=record case word of 0: (Filler36: array[1..10] of byte; ItemIndex11: integer);
    1: (Filler37: array[1..42] of byte; ItemPtr: pointer);
    2: (Filler38: array[1..42] of byte; ItemCount13: longint);
    3: (Filler39: array[1..46] of byte; ItemIndex12: integer);
    4: (Filler40: array[1..46] of byte; ItemPtr2: pointer);
    5: (Filler41: array[1..46] of byte; ItemCount14: longint);
    6: (Filler42: array[1..46] of byte; ItemWord: word);
    7: (Filler43: array[1..50] of byte; ItemWord2: word);
    8: (Filler44: array[1..54] of byte; ItemIndex13: integer);
    9: (Filler45: array[1..54] of byte; ItemCount15: longint) end;
  TVariantFieldRec6=record case word of 0: (Filler46: array[1..80] of byte; ItemValue6: byte) end;
  TVariantFieldRec7=record case word of 0: (Filler47: array[1..112] of byte; ItemCount16: longint);
    1: (Filler48: array[1..116] of byte; ItemCount17: longint) end;
  POctet=^byte;
  PInteger=^integer;
  PDataView=^TDataView;
  PVariant=^TVariantFieldRec;
  PVariant2=^TVariantFieldRec2;
  PVariant3=^TVariantFieldRec3;
  PVariant4=^TVariantFieldRec4;
  PVariant5=^TVariantFieldRec5;
  PVariant6=^TVariantFieldRec6;
  PVariant7=^TVariantFieldRec7;
var
  UILong2View: NlB absolute UILong2;
  DigiLong5View: NlB absolute DigiLong5;
  DigiLong6View: NlB absolute DigiLong6;
  DigiLong7View: NlB absolute DigiLong7;
  UartLong8View: NlQ absolute UartLong8;
  UILongView: TWriteProc absolute UILong;
  MainLongView: TWriteProc absolute MainLong;
  UtilLong11View: NlbbQ absolute UtilLong11;
  DigiLong10View: NlbbQ absolute DigiLong10;
  ComLong2View: NlbiiiQ absolute ComLong2;
  ComLong3View: NlbiiiQ absolute ComLong3;
  ComLong2View2: NlbliQ absolute ComLong2;
  ComLong3View2: NlbliQ absolute ComLong3;
  DigiLong3View: NliQ absolute DigiLong3;
  RegFLongView: TReadProc absolute RegFLong;
  DigiLong9View: NlvvvvQ absolute DigiLong9;
  PortFlagValue: byte absolute PortFlag;
  DigiNum3Index: integer absolute DigiNum3;
  ComLongPtr: pointer absolute ComLong;
  DigiNum3Word: word absolute DigiNum3;
{$F+}
procedure PutBlock(Arg5: pointer; var Arg4; Arg: integer; var Arg3); forward;
function GetModemStatusPrim(Arg2: pointer; Arg3: byte): byte; forward;
{ Flag is set. }
function FlagIsSet(a, b: word): boolean; inline($5A/$58/$21/$D0/$74/$02/$B0/$01);
{ Check for timeout. }
function ApComCheckTimer(Arg: pointer; Arg3: TByteArray8): boolean;
begin
  ApComCheckTimer := true;
  if TimerExpired(Arg3) then
    DigiNum3Index := 2923
  else
  begin
    if (PDataView(Arg)^.Temp2<>0) then
      DigiNum3Index := 2926
    else
      ApComCheckTimer := false;
  end;
end;
{ Change buffer sizes. }
procedure ChangeBufferSizes(Arg: pointer; Arg2: integer; Arg3: integer);
label Branch, Branch2, Branch3;
var Idx3: integer;
  ParamView: longint absolute Arg;
  { Set the port status. }
  procedure SetApCom(Idx4: integer);
  begin
    with PVariant(Arg)^ do
    begin
      ItemIndex := Idx4;
      ItemIndex2 := 0;
      ItemCount2 := ItemCount;
      ItemCount3 := ItemCount;
      ItemCount4 := ItemCount;
      inc(ItemIndex3, ItemIndex);
    end;
  end;
  { Set the port status. }
  procedure SetApCom2(Idx4: integer);
  begin
    with PVariant2(Arg)^ do
    begin
      ItemIndex4 := Idx4;
      ItemIndex5 := 0;
      ItemCount6 := ItemCount5;
      ItemCount7 := ItemCount5;
      ItemCount8 := ItemCount5;
      inc(ItemIndex6, ItemIndex4);
    end;
  end;
  { Allocate ap com. }
  procedure AllocateApCom;
  begin
    with PVariant3(Arg)^ do
    begin
      ItemCount10 := ItemCount9;
      ItemCount11 := ItemCount9;
      ItemCount12 := ItemCount9;
      inc(ItemIndex8, ItemIndex7);
    end;
  end;
begin
  DigiNum3Index := 0;
  if ((Arg2<>0) or (Arg3<>0)) then
  begin
    if ((Arg2<>0) and (not GetApMisc(Arg2, 10, (-15)))) then
      DigiLong3View(ParamView, 18904)
    else
    begin
      if ((Arg3<>0) and (not GetApMisc(Arg3, 10, (-15)))) then
        DigiLong3View(ParamView, 18904)
      else
      begin
        with PVariant4(Arg)^ do
        begin
          if (ItemValue4=0) then
          begin
            DigiLong3View(ParamView, 18910);
            exit;
          end;
          MainLongView(ParamView, 0);
          Idx3 := ItemIndex9;
          if (Arg2<>0) then
          begin
            ReleaseMem(ItemValue, ItemIndex9);
            if (not TryGetMem(ItemValue, Arg2)) then
            begin
              if TryGetMem(ItemValue, ItemIndex9) then;
              SetApCom(ItemIndex9);
              goto Branch3;
            end;
            if (ItemValue5<>0) then
            begin
              ReleaseMem(ItemValue3, ItemIndex9);
              if (not TryGetMem(ItemValue3, Arg2)) then
              begin
                if TryGetMem(ItemValue3, ItemIndex9) then;
                ItemIndex9 := Idx3;
                AllocateApCom;
                goto Branch2;
              end;
            end;
          end;
          if (Arg3<>0) then
          begin
            ReleaseMem(ItemValue2, ItemIndex10);
            if (not TryGetMem(ItemValue2, Arg3)) then
            begin
              if TryGetMem(ItemValue2, ItemIndex10) then;
              SetApCom2(ItemIndex10);
              goto Branch;
            end;
          end;
          if (Arg2<>0) then
          begin
            SetApCom(Arg2);
            if (ItemValue5<>0) then
              AllocateApCom;
          end;
          if (Arg3<>0) then
            SetApCom2(Arg3);
          MainLongView(ParamView, 0);
          exit;
Branch:
          if ((Arg2<>0) and (ItemValue5<>0)) then
          begin
            ReleaseMem(ItemValue3, Arg2);
            if TryGetMem(ItemValue3, ItemIndex9) then;
            AllocateApCom;
          end;
Branch2:
          if (Arg2<>0) then
          begin
            ReleaseMem(ItemValue, Arg2);
            if TryGetMem(ItemValue, ItemIndex9) then;
            SetApCom(ItemIndex9);
          end;
        end;
Branch3:
        MainLongView(ParamView, 0);
        DigiLong3View(ParamView, 10008);
      end;
    end;
  end;
end;
{ Start the timeout. }
procedure ApComStartTimer(Arg4: longint; var Arg2; Arg3: integer);
var Temp3: TByteArray8;
  Val6: byte absolute Temp3;
  Num7: word absolute Arg3;
  Addr2: pointer absolute Arg4;
begin
  DigiNum3Index := 0;
  byte(Arg2) := 255;
  if (UILong2View(Arg4)<>0) then
    RegFLongView(Arg4, Arg2)
  else
  begin
    NewTimer(Val6, Num7);
    repeat
    until ((UILong2View(Arg4)<>0) or ApComCheckTimer(Addr2, Temp3));
    if ((DigiNum3Index=2923) or (DigiNum3Index=2926)) then
      DigiLong3View(Arg4, (DigiNum3Index + 10000))
    else
      RegFLongView(Arg4, Arg2);
  end;
end;
{ Put string. }
procedure PutString(Arg: pointer; Arg3: string);
var Idx5: integer;
  ParamView: longint absolute Arg;
  ParamView2: integer absolute Arg;
  Temp4: TDataView absolute Arg3;
  ParamView3: TDataView absolute Arg;
begin
  DigiNum3Index := 0;
  if ((not FlagIsSet(PDataView(Arg)^.Idx, 4)) and (Temp4.Val>OutBuffFree(ParamView3.Idx, ParamView2))) then
    DigiLong3View(ParamView, 12921)
  else
  begin
    for Idx5 := 1 to Temp4.Val do
    begin
      UILongView(ParamView, Temp4.Buf2[Idx5]);
      if (DigiNum3Index<>0) then exit;
    end;
  end;
end;
{ Put block. }
procedure PutBlock(Arg5: pointer; var Arg4; Arg: integer; var Arg3);
var Idx3: integer;
  Total3: longint absolute Arg5;
  Idx6: integer absolute Arg5;
  ParamView4: word absolute Arg;
  Temp5: TDataView absolute Arg5;
begin
  DigiNum3Index := 0;
  integer(Arg3) := 0;
  if (Arg=0) then
    DigiLong3View(Total3, 18904)
  else
  begin
    if ((not FlagIsSet(PDataView(Arg5)^.Idx, 4)) and (OutBuffFree(Temp5.Idx, Idx6)<ParamView4)) then
      DigiLong3View(Total3, 12921)
    else
    begin
      Idx3 := 0;
      repeat
        UILongView(Total3, Temp(Arg4)[Idx3]);
        if (DigiNum3Index=0) then
          inc(Idx3);
      until ((DigiNum3Index<>0) or (Idx3=Arg));
      integer(Arg3) := Idx3;
    end;
  end;
end;
{ Copy the data to the destination. }
procedure ApComCopyData(Arg5: pointer; var Arg4; Arg: integer; var Arg3);
var Idx3: integer;
  Num8: word absolute Idx3;
  Total3: longint absolute Arg5;
  Idx6: integer absolute Arg5;
  ParamView4: word absolute Arg;
  Temp5: TDataView absolute Arg5;
  padL: array[1..2] of byte;
begin
  DigiNum3Index := 0;
  integer(Arg3) := 0;
  if (Arg=0) then
    DigiLong3View(Total3, 18904)
  else
  begin
    if (PDataView(Arg5)^.Val4=0) then
      PutBlock(Arg5, Arg4, Arg, Arg3)
    else
    begin
      if ((not FlagIsSet(PDataView(Arg5)^.Idx, 4)) and (OutBuffFree(Temp5.Idx, Idx6)<ParamView4)) then
        DigiLong3View(Total3, 12921)
      else
      begin
        if (OutBuffFree(Temp5.Idx, Idx6)<ParamView4) then
          ParamView4 := OutBuffFree(Temp5.Idx, Idx6);
        with PVariant5(Arg5)^ do
        begin
          asm
    pushf
    cli
end;
          if (ItemWord>=ItemWord2) then
          begin
            Idx3 := (ItemIndex13 - ItemIndex12);
            if (Num8>=ParamView4) then
            begin
              move(Arg4, POctet(ItemPtr2)^, Arg);
              inc(ItemIndex12, Arg);
            end
            else
            begin
              move(Arg4, POctet(ItemPtr2)^, Idx3);
              move(Temp(Arg4)[Idx3], POctet(ItemPtr)^, (Arg - Idx3));
              ItemCount14 := ItemCount13;
              inc(ItemIndex12, (Arg - Idx3));
            end;
          end
          else
          begin
            move(Arg4, POctet(ItemPtr2)^, Arg);
            inc(ItemIndex12, Arg);
          end;
          inc(ItemIndex11, Arg);
          if (ItemCount14=ItemCount15) then
            ItemCount14 := ItemCount13;
        end;
        UartLong8View(Total3);
        asm
    popf
end;
        integer(Arg3) := Arg;
      end;
    end;
  end;
end;
{ Flush in buffer. }
procedure FlushInBuffer(Arg2: integer; Arg3: integer);
var Temp4: TDataView absolute Arg3;
begin
  DigiLong10View(Temp4.Total, 1, 0);
end;
{ Flush out buffer. }
procedure FlushOutBuffer(Arg2: integer; Arg3: integer);
var Temp4: TDataView absolute Arg3;
begin
  DigiLong10View(Temp4.Total, 0, 1);
end;
{ In buff used. }
function InBuffUsed(Arg2: integer; Arg3: integer): word;
var Buf3: array[1..2] of byte;
  Val7: byte absolute Buf3;
  Buf4: array[1..2] of byte;
  Val8: byte absolute Buf4;
  Num9: word;
  Val6: byte absolute Num9;
  Buf5: array[1..2] of byte;
  Val9: byte absolute Buf5;
  Temp4: TDataView absolute Arg3;
begin
  DigiLong9View(Temp4.Total, Val7, Val8, Val6, Val9);
  InBuffUsed := Num9;
end;
{ Out buff used. }
function OutBuffUsed(Arg3: longint): word;
var Buf3: array[1..2] of byte;
  Val7: byte absolute Buf3;
  Buf4: array[1..2] of byte;
  Val8: byte absolute Buf4;
  Buf6: array[1..2] of byte;
  Val6: byte absolute Buf6;
  Num10: word;
  Val9: byte absolute Num10;
begin
  DigiLong9View(Arg3, Val7, Val8, Val6, Val9);
  OutBuffUsed := Num10;
end;
{ Out buff free. }
function OutBuffFree(Arg2: integer; Arg3: integer): word;
var Buf3: array[1..2] of byte;
  Val7: byte absolute Buf3;
  Num11: word;
  Val8: byte absolute Num11;
  Buf6: array[1..2] of byte;
  Val6: byte absolute Buf6;
  Buf5: array[1..2] of byte;
  Val9: byte absolute Buf5;
  Temp4: TDataView absolute Arg3;
begin
  DigiLong9View(Temp4.Total, Val7, Val8, Val6, Val9);
  OutBuffFree := Num11;
end;
{ Start the timeout. }
procedure DrainOutBuffer(Arg2: pointer; Arg3: integer);
var Temp3: TByteArray8;
  Val6: byte absolute Temp3;
  Num7: word absolute Arg3;
  Total4: longint absolute Arg2;
begin
  DigiNum3Index := 0;
  NewTimer(Val6, Num7);
  while ((DigiNum3Index=0) and ((PDataView(Arg2)^.Idx2<>0) and (not ApComCheckTimer(Arg2, Temp3)))) do
  begin
  end;
  if (((DigiNum3Word mod 10000)=2923) or ((DigiNum3Word mod 10000)=2926)) then
    DigiLong3View(Total4, ((DigiNum3Word mod 10000) + 10000));
end;
{ S w flow enable. }
procedure SWFlowEnable(Arg4: integer; Arg: integer; Arg2: integer; Arg3: integer);
var Temp4: TDataView absolute Arg3;
  ParamView3: TDataView absolute Arg;
begin
  ComLong3View2(ParamView3.Total, 1, Temp4.Total, 3);
end;
{ Call the port status. }
procedure RunApCom(Arg2: integer; Arg3: integer);
var Temp4: TDataView absolute Arg3;
begin
  ComLong3View(Temp4.Total, 0, 0, 0, 0);
end;
{ Return the port status. }
function GetApCom(Arg3: longint): byte;
begin
  GetApCom := DigiLong7View(Arg3);
end;
{ H w flow enable. }
procedure HWFlowEnable(Arg6: integer; Arg4: integer; Arg: integer; Arg2: integer; Arg3: integer);
var ParamView5: TDataView absolute Arg4;
  Temp6: TDataView absolute Arg2;
begin
  ComLong2View2(ParamView5.Total, 1, Temp6.Total, Arg3);
end;
{ Call the port status. }
procedure RunApCom2(Arg2: integer; Arg3: integer);
var Temp4: TDataView absolute Arg3;
begin
  ComLong2View(Temp4.Total, 0, 0, 0, 0);
end;
{ Return the port status. }
function GetApCom2(Arg3: longint): byte;
begin
  GetApCom2 := DigiLong6View(Arg3);
end;
{ Set d t r. }
procedure SetDTR(Arg2: pointer; Arg3: byte);
var Total4: longint absolute Arg2;
begin
  with PDataView(Arg2)^ do
    UtilLong11View(Total4, Arg3, byte(((Val3 and 2)=2)));
end;
{ Set r t s. }
procedure SetRTS(Arg2: pointer; Arg3: byte);
var Total4: longint absolute Arg2;
begin
  with PDataView(Arg2)^ do
    UtilLong11View(Total4, byte(((Val3 and 1)=1)), Arg3);
end;
{ Get modem status prim. }
function GetModemStatusPrim(Arg2: pointer; Arg3: byte): byte;
var Total4: longint absolute Arg2;
begin
  with PVariant6(Arg2)^ do
  begin
    asm
    pushf
    cli
end;
    PDataView(Arg2)^.Val2 := DigiLong5View(Total4);
    asm
    popf
end;
    GetModemStatusPrim := ItemValue6;
    asm
    pushf
    cli
end;
    ItemValue6 := (ItemValue6 and Arg3);
  end;
  asm
    popf
end;
end;
{ Check c t s. }
function CheckCTS(Arg2: integer; Arg3: integer): boolean;
var Temp4: TDataView absolute Arg3;
begin
  CheckCTS := ((GetModemStatusPrim(Temp4.Addr, 255) and 16)=16);
end;
{ Check d s r. }
function CheckDSR(Arg2: integer; Arg3: integer): boolean;
var Temp4: TDataView absolute Arg3;
begin
  CheckDSR := ((GetModemStatusPrim(Temp4.Addr, 255) and 32)=32);
end;
{ Return the port status. }
function GetApCom3(Arg2: integer; Arg3: integer): boolean;
var Temp4: TDataView absolute Arg3;
begin
  GetApCom3 := ((GetModemStatusPrim(Temp4.Addr, 255) and PortFlagValue)=PortFlagValue);
end;
{ Check delta r i. }
function CheckDeltaRI(Arg2: integer; Arg3: integer): boolean;
var Temp4: TDataView absolute Arg3;
begin
  CheckDeltaRI := ((GetModemStatusPrim(Temp4.Addr, 251) and 4)=4);
end;
{ Get base addr. }
function GetBaseAddr(Arg3: pointer): integer;
begin
  GetBaseAddr := PInteger(Arg3)^;
end;
{ Set the port status. }
procedure SetApCom3(Arg: pointer; Arg3: pointer);
var Total5: longint absolute Arg3;
  ParamView: longint absolute Arg;
begin
  with PVariant7(Arg)^ do
  begin
    ItemCount16 := Total5;
    ItemCount17 := ParamView;
  end;
end;
{ Set the port status. }
procedure SetApCom4(Arg: pointer; Arg3: pointer);
var Total5: longint absolute Arg3;
begin
  PDataView(Arg)^.Total2 := Total5;
end;
{ Protocol in progress. }
function ProtocolInProgress(Arg3: pointer): byte;
begin
  ProtocolInProgress := PDataView(Arg3)^.Val5;
end;
{ Install the service routine. }
procedure SetApCom5(Arg: integer; Arg2: integer; Arg3: integer);
begin
end;
begin
  ComLongPtr := @SetApCom5;
end.
