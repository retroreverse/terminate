{ Swap to EMS, XMS or disk while the child runs. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O-,R-,S-,V-,X+}
unit ExecSwap;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure SetExecSwap2;
function ExecSwapFindText(Arg: integer; Arg2: integer; Arg3: TStr79): boolean;
function ExecSwapCopyText(Arg4: string; Arg5: byte; Arg2: pointer; Arg3: TStr79): integer;
function RunExecSwap2(Arg6: string; Arg3: byte): integer;
procedure SetExecSwap4;
procedure FreeEmsPages(Arg3: integer);
function EmsInstalled: byte;
function EmsPageFrame: integer;
function AllocEmsPages(Arg3: integer): integer;
procedure SetSwapMessages(Arg3: byte);
procedure SwapAndExec(var Arg2; var Arg3);
implementation
uses Config, XmsDrv;
type
  NbiQ=procedure(Arg7: byte; Arg8: integer);
  TDataFile=file of byte;
  TDataView=record case word of 0: (Buf2: array[1..65000] of byte);
    1: (Total: longint);
    2: (Val: byte);
    3: (Temp: NbiQ);
    4: (Filler: array[1..1] of byte; Val2: byte);
    5: (Filler2: array[1..1] of byte; Temp2: char) end;
  TVariantFieldRec=record case word of 0: (ItemValue: byte);
    1: (Filler3: array[1..8] of byte; ItemValue2: byte);
    2: (Filler4: array[1..13] of byte; ItemIndex: integer);
    3: (Filler5: array[1..15] of byte; ItemValue3: byte);
    4: (Filler6: array[1..15] of byte; ItemIndex2: integer);
    5: (Filler7: array[1..22] of byte; ItemValue4: byte);
    6: (Filler8: array[1..23] of byte; ItemValue5: byte) end;
  TVariantFieldRec2=record case word of 0: (Filler9: array[1..1] of byte; ItemValue6: byte);
    1: (Filler10: array[1..2] of byte; ItemIndex3: integer);
    2: (Filler11: array[1..16] of byte; ItemIndex4: integer);
    3: (Filler12: array[1..18] of byte; ItemValue7: byte) end;
  TVariantFieldRec3=record case word of 0: (Filler13: array[1..1] of byte; ItemValue8: byte);
    1: (Filler14: array[1..6] of byte; ItemWord: word);
    2: (Filler15: array[1..14] of byte; ItemWord2: word) end;
  TVariantFieldRec4=record case word of 0: (Filler16: array[1..1] of byte; ItemValue9: byte);
    1: (Filler17: array[1..2] of byte; ItemIndex5: integer);
    2: (Filler18: array[1..16] of byte; ItemIndex6: integer) end;
  TVariantFieldRec5=record case word of 0: (Temp3: TByteArray20);
    1: (Val3: byte);
    2: (Buf3: array[1..20] of byte);
    3: (Filler19: array[1..1] of byte; Val4: byte);
    4: (Filler20: array[1..2] of byte; Idx: integer);
    5: (Filler21: array[1..4] of byte; Idx2: integer);
    6: (Filler22: array[1..6] of byte; Num7: word);
    7: (Filler23: array[1..14] of byte; Num8: word) end;
  TVariantFieldRec6=record case word of 0: (Val5: byte);
    1: (Temp4: TByteArray20);
    2: (Idx3: integer);
    3: (Buf4: array[1..20] of byte);
    4: (Filler24: array[1..1] of byte; Val3: byte);
    5: (Filler25: array[1..2] of byte; Idx4: integer);
    6: (Filler26: array[1..4] of byte; Idx5: integer);
    7: (Filler27: array[1..6] of byte; Num9: word);
    8: (Filler28: array[1..14] of byte; Num10: word);
    9: (Filler29: array[1..18] of byte; Val6: byte) end;
  TVariantFieldRec7=record case word of 0: (Temp5: TByteArray20);
    1: (Num11: word);
    2: (Val7: byte);
    3: (Buf5: array[1..22] of byte);
    4: (Filler30: array[1..1] of byte; Val8: byte);
    5: (Filler31: array[1..2] of byte; Idx6: integer);
    6: (Filler32: array[1..6] of byte; Val9: byte);
    7: (Filler33: array[1..10] of byte; Idx7: integer);
    8: (Filler34: array[1..14] of byte; Idx8: integer);
    9: (Filler35: array[1..16] of byte; Idx3: integer) end;
  TVariantFieldRec8=record case word of 0: (Temp6: TByteArray20);
    1: (Idx9: integer);
    2: (Buf6: array[1..20] of byte);
    3: (Filler36: array[1..2] of byte; Idx10: integer) end;
  TVariantFieldRec9=record case word of 0: (Temp6: TByteArray20);
    1: (Idx9: integer);
    2: (Buf7: array[1..20] of byte);
    3: (Filler37: array[1..2] of byte; Idx10: integer);
    4: (Filler38: array[1..4] of byte; Idx11: integer) end;
  POctet=^byte;
  PDataView=^TDataView;
  PVariant=^TVariantFieldRec;
var
  MainFlagValue: byte absolute MainFlag;
  MainFlag2Value: byte absolute MainFlag2;
  ExecFlagValue: byte absolute ExecFlag;
  MainFlag3Value: byte absolute MainFlag3;
  MainFlag4Value: byte absolute MainFlag4;
  MainFlag5Value: byte absolute MainFlag5;
  SwapToEmsValue: byte absolute SwapToEms;
  SwapToDiskValue: byte absolute SwapToDisk;
  SwapToXmsValue: byte absolute SwapToXms;
  ExecNum2Value: byte absolute ExecNum2;
  ExecNum4Value: byte absolute ExecNum4;
  ExecBufValue: byte absolute ExecBuf;
  Idx12: integer absolute HeapPtr;
  Idx13: integer absolute PrefixSeg;
  ExecNum2Index: integer absolute ExecNum2;
  ExecNum3Index: integer absolute ExecNum3;
  ExecNum4Index: integer absolute ExecNum4;
  DosStatus: integer absolute DosError;                           { DOS result code }
  Branch: longint absolute HeapPtr;
  Branch2: longint absolute HeapEnd;
  ExitAddress: longint absolute ExitProc;                         { Previous termination routine }
  SwapSizeCount: longint absolute SwapSize;
  ExecBuf2Count: longint absolute ExecBuf2;
  XmsDNumCount: longint absolute XmsDNum;
  SwapToDiskFlag: boolean absolute SwapToDisk;
  Addr: pointer absolute HeapPtr;
  Addr2: pointer absolute ExitProc;
  ExecFlag2View: TStr80 absolute ExecFlag2;
  ExecNumWord: word absolute ExecNum;
  vHeapPtr: record case byte of
    0: (Buf8: array[1..2] of byte; Idx14: integer);
  end absolute HeapPtr;
{$F+}
{$F-}procedure SetExecSwap(Arg9: integer); forward; {$F+}
{$F-}function GetExecSwap(var Arg9): boolean; forward; {$F+}
{$F-}function RunExecSwap(Arg6: byte; var Arg9): byte; forward; {$F+}
{$F-}function GetExecSwap2(Arg9: byte): boolean; forward; {$F+}
{$F-}function GetExecSwap3(Arg9: longint): boolean; forward; {$F+}
procedure FreeEmsPages(Arg3: integer); external;
{$F-}function LinearAddress(Arg6: longint; Arg9: pointer): longint; external; {$F+}
function EmsInstalled: byte; external;
function EmsPageFrame: integer; external;
function AllocEmsPages(Arg3: integer): integer; external;
procedure SetSwapMessages(Arg3: byte); external;
procedure SwapAndExec(var Arg2; var Arg3); external;
{ Dos ver. }
function DosVer: word; inline($B4/$30/$CD/$21/$86/$C4);
{ Default drive. }
function DefaultDrive: char; inline($B4/$19/$CD/$21/$04/$41);
{$F-}
{ Set the swap information. }
procedure SetExecSwap(Arg9: integer);
var Temp7: TVariantFieldRec5;
begin
  Temp7.Val4 := 62;
  Temp7.Idx := Arg9;
  msdos(Registers(Temp7.Temp3));
  Temp7.Val4 := 67;
  Temp7.Val3 := 1;
  Temp7.Idx2 := 0;
  Temp7.Num8 := dseg;
  Temp7.Num7 := ofs(ExecBufValue);
  msdos(Registers(Temp7.Temp3));
  Temp7.Val4 := 65;
  msdos(Registers(Temp7.Temp3));
end;
{$F+}
{ Set the swap information. }
procedure SetExecSwap2;
begin
  if (SwapToEmsValue<>0) then
  begin
    FreeEmsPages(ExecNum2Index);
    SwapToEmsValue := 0;
  end
  else
  begin
    if (SwapToXmsValue<>0) then
    begin
      if (GetXmsDrv4(ExecNum2Index)=0) then
        SwapToXmsValue := 0;
    end
    else
    begin
      if (SwapToDiskValue<>0) then
      begin
        SetExecSwap(ExecNum4Index);
        SwapToDiskValue := 0;
      end;
    end;
  end;
end;
{$F-}
{ Return the swap information. }
function GetExecSwap(var Arg9): boolean;
var Temp8: TVariantFieldRec6;
begin
  GetExecSwap := false;
  Temp8.Val3 := 67;
  Temp8.Val5 := 1;
  Temp8.Idx5 := 0;
  Temp8.Num10 := dseg;
  Temp8.Num9 := ofs(ExecBufValue);
  msdos(Registers(Temp8.Temp4));
  Temp8.Val3 := 60;
  if (MainFlag3Value<>0) then
    Temp8.Idx5 := 6
  else
    Temp8.Idx5 := 0;
  msdos(Registers(Temp8.Temp4));
  if odd(Temp8.Val6) then exit;
  if (DosVer>=768) then
  begin
    Temp8.Idx4 := Temp8.Idx3;
    Temp8.Val3 := 62;
    msdos(Registers(Temp8.Temp4));
    if odd(Temp8.Val6) then exit;
    Temp8.Idx3 := 15762;
    msdos(Registers(Temp8.Temp4));
    if odd(Temp8.Val6) then exit;
  end;
  integer(Arg9) := Temp8.Idx3;
  GetExecSwap := true;
end;
{$F+}
{$F-}
{ Call the swap information. }
function RunExecSwap(Arg6: byte; var Arg9): byte;
var Val10: byte;
  Val11: byte;
  Val12: byte;
  Idx15: integer;
  Addr3: pointer;
  Addr4: pointer;
  Total2: longint absolute Addr4;
  Temp9: boolean;
  Val13: byte absolute Temp9;
  Temp10: TVariantFieldRec7;
  Temp11: char absolute Arg6;
{$F-}
  { Initialise the work area. }
  function ExecSwapCallDos: boolean;
  var Temp12: TVariantFieldRec8;
  begin
    fillchar(Temp12.Temp6, 20, 0);
    Temp12.Idx9 := 5376;
    intr(47, Registers(Temp12.Temp6));
    ExecSwapCallDos := (Temp12.Idx10<>0);
  end;
{$F+}
{$F-}
  { Initialise the work area. }
  function ExecSwapCallDos2(Addr5: byte): boolean;
  var Temp12: TVariantFieldRec9;
    Temp13: char absolute Addr5;
  begin
    fillchar(Temp12.Temp6, 20, 0);
    Temp12.Idx9 := 5387;
    Temp12.Idx11 := (ord(upcase(Temp13)) - 65);
    intr(47, Registers(Temp12.Temp6));
    ExecSwapCallDos2 := ((Temp12.Idx9<>0) and (word(Temp12.Idx10)=44461));
  end;
{$F+}
begin
  RunExecSwap := 10;
  byte(Arg9) := Arg6;
  Temp11 := upcase(Temp11);
  case Arg6 of
    65..90:
      Val11 := (Arg6 - 65);
  else
    exit;
  end;
  Temp9 := ExecSwapCallDos;
  Val10 := hi(DosVer);
  Temp10.Val8 := 50;
  Temp10.Val9 := (Val11 + 1);
  msdos(Registers(Temp10.Temp5));
  if (Temp10.Val7<>255) then
    Addr3 := ptr(Temp10.Idx8, Temp10.Idx6)
  else
  begin
    Temp10.Num11 := 61185;
    Temp10.Idx3 := 0;
    Temp10.Idx7 := 0;
    msdos(Registers(Temp10.Temp5));
    Addr4 := ptr(Temp10.Idx3, Temp10.Idx7);
    if (Total2<>0) then
    begin
      if ((PDataView(Addr4)^.Buf2[(Val11 + 1)] and 3)<>0) then
        RunExecSwap := 11
      else
      begin
        if ((Val13<>0) and ExecSwapCallDos2(Arg6)) then
          RunExecSwap := 12;
      end;
      exit;
    end;
  end;
  with PVariant(Addr3)^ do
  begin
    if (Val10<4) then
    begin
      Val12 := ItemValue4;
      Idx15 := ItemValue3;
    end
    else
    begin
      Val12 := ItemValue5;
      Idx15 := ItemIndex2;
    end;
    if (ItemValue<>Val11) then
    begin
      RunExecSwap := 8;
      byte(Arg9) := (ItemValue + 65);
      exit;
    end;
    if (ItemValue2=1) then
    begin
      RunExecSwap := 7;
      exit;
    end;
    if (Val12=248) then
    begin
      RunExecSwap := 6;
      exit;
    end;
    if ((Val12>=252) and (Idx15<>2)) then
    begin
      RunExecSwap := 5;
      exit;
    end;
    if (Val12>=249) then
    begin
      case ItemIndex of
        355:
          RunExecSwap := 0;
        714, 1423:
          RunExecSwap := 1;
        2372:
          RunExecSwap := 2;
      else
        RunExecSwap := 4;
      end;
      exit;
    end;
    if ((Val12=240) and (ItemIndex=2848)) then
    begin
      RunExecSwap := 3;
      exit;
    end;
  end;
  if ((Val13<>0) and ExecSwapCallDos2(Arg6)) then
    RunExecSwap := 12
  else
    RunExecSwap := 9;
end;
{$F+}
{$F-}
{ Return the swap information. }
function GetExecSwap2(Arg9: byte): boolean;
var Val10: byte;
  Temp14: shortint absolute Val10;
  Val11: byte;
begin
  repeat
    Val10 := RunExecSwap(Arg9, Val11);
    Arg9 := Val11;
  until (Val10<>8);
  case Temp14 of
    0..4:
      GetExecSwap2 := true;
  else
    GetExecSwap2 := false;
  end;
end;
{$F+}
{$F-}
{ Return the swap information. }
function GetExecSwap3(Arg9: longint): boolean;
var Buf9: array[1..2] of byte;
  Val11: byte absolute Buf9;
  Num12: word;
  Val14: byte absolute Num12;
  Idx16: integer;
  Num13: word absolute Idx16;
begin
  if ((MainFlag5Value=0) and (XmsDNumCount<>0)) then
  begin
    Idx16 := ((Arg9 + 1023) div 1024);
    if (GetXmsDrv2(Val11, Val14)=0) then
      GetExecSwap3 := (Num12>=Num13)
    else
      GetExecSwap3 := false;
  end
  else
    GetExecSwap3 := false;
end;
{$F+}
{ Locate the text in the string. }
function ExecSwapFindText(Arg: integer; Arg2: integer; Arg3: TStr79): boolean;
var Idx17: integer;
  Temp15: char;
  Val15: byte absolute Temp15;
  Buf10: array[1..6] of byte;
  Idx18: integer absolute Buf10;
  Temp16: TDataView absolute Arg3;
  ParamView: TDataView absolute Arg2;
begin
  ExecSwapFindText := false;
  if ((SwapToEmsValue<>0) or (SwapToDiskValue<>0)) then exit;
  if (SwapToXmsValue=0) then
  begin
    SwapSizeCount := LinearAddress(ParamView.Total, @SetSwapMessages);
    if (SwapSizeCount<=0) then exit;
    if ((MainFlagValue<>0) and ((EmsInstalled<>0) and (not GetExecSwap3(SwapSizeCount)))) then
    begin
      ExecNum3Index := EmsPageFrame;
      if (ExecNum3Index<>0) then
      begin
        Idx17 := (((SwapSizeCount + 16384) - 1) div 16384);
        ExecNum2Index := AllocEmsPages(Idx17);
        if (word(ExecNum2Index)<>65535) then
        begin
          SwapToEmsValue := 1;
          if (MainFlag2Value<>0) then
            SetSwapMessages(0);
          ExecSwapFindText := true;
          exit;
        end;
      end;
    end;
    if ((MainFlag4Value<>0) and GetXmsDrv) then
    begin
      Idx18 := ((SwapSizeCount + 1023) div 1024);
      if (GetXmsDrv3(Idx18, ExecNum2Value)=0) then
      begin
        SwapToXmsValue := 1;
        if (MainFlag2Value<>0) then
          SetSwapMessages(0);
        ExecSwapFindText := true;
        exit;
      end;
    end;
    if (Temp16.Val<>0) then
    begin
      ExecFlag2View := Arg3+#0;
      if (pos(':', Arg3)=2) then
        Temp15 := upcase(Temp16.Temp2)
      else
        Temp15 := DefaultDrive;
      SwapToDiskFlag := (((ExecFlagValue<>0) or (not GetExecSwap2(Val15))) and ((diskfree((Val15 - 64))>SwapSizeCount)
  and GetExecSwap(ExecNum4Value)));
      if (SwapToDiskValue<>0) then
        ExecSwapFindText := true;
    end;
  end;
end;
{ Run the child program. }
function ExecSwapCopyText(Arg4: string; Arg5: byte; Arg2: pointer; Arg3: TStr79): integer;
var Temp17: TStr127;
  Val16: byte absolute Temp17;
  Temp18: TStr127;
  Val17: byte absolute Temp18;
  Total3: longint;
  Idx19: integer;
  Num14: word absolute Idx19;
  Idx20: integer;
  ParamView2: longint absolute Arg2;
  Temp19: TDataView absolute Arg4;
  ParamView: TDataView absolute Arg2;
begin
  if (not ExecSwapFindText(vHeapPtr.Idx14, Idx12, Arg3)) then
    ExecSwapCopyText := (-5)
  else
  begin
    if (Temp19.Val=0) then
      Arg5 := 1;
    Val17 := 0;
    if (Arg5=0) then
    begin
      Idx20 := pos(' ', Arg4);
      if (Idx20=0) then
        Temp17 := Arg4
      else
      begin
        Temp18 := copy(Arg4, Idx20, Temp19.Val);
        Temp17 := copy(Arg4, 1, (Idx20 - 1));
      end;
    end
    else
    begin
      Temp17 := getenv('COMSPEC');
      if (Temp19.Val<>0) then
        Temp18 := '/C '+Arg4;
    end;
    if (ParamView2<>0) then
      ParamView.Temp(0, 0);
    if (Temp19.Val=0) then
    begin
      Idx19 := ((LinearAddress(Branch2, @SetSwapMessages) shr 4) - 1);
      if (ParamView2<>0) then
        ParamView.Temp(1, ((Num14 - 240) shr 6));
    end;
    Total3 := Branch2;
    Branch2 := Branch;
    swapvectors;
    SwapAndExec(Val16, Val17);                                          { Run the child program. }
    swapvectors;
    Branch2 := Total3;
    if (ParamView2<>0) then
    begin
      if ((Temp19.Val<>0) or (DosStatus<>0)) then
        ParamView.Temp(2, 0);
      ParamView.Temp(3, 0);
    end;
    ExecSwapCopyText := DosStatus;
    SetExecSwap2;
  end;
end;
{ Call the swap information. }
function RunExecSwap2(Arg6: string; Arg3: byte): integer;
var Buf11: array[1..12] of byte;
  Val18: byte absolute Buf11;
  Addr6: pointer absolute Buf11;
  Idx21: integer;
  Val19: byte absolute Idx21;
  Idx22: integer;
  Num15: word absolute Idx22;
  Idx23: integer;
  Val20: byte absolute Idx23;
  Total4: longint;
  Idx24: integer;
  Temp20: TStr127;
  Temp21: string absolute Temp20;
  Temp22: TStr127;
  Val21: byte absolute Temp22;
  Temp23: string absolute Temp22;
  Temp24: TByteArray20;
  Temp25: TVariantFieldRec2 absolute Temp24;
  Temp26: TVariantFieldRec3 absolute Temp24;
  Temp27: TVariantFieldRec4 absolute Temp24;
  Temp28: TDataView absolute Arg6;
{$F-}
  { Return the swap information. }
  function GetExecSwap4(var Addr5): boolean;
  begin
    with Temp25 do
    begin
      ItemValue6 := 74;
      ItemIndex4 := Idx13;
      ItemIndex3 := integer(Addr5);
      msdos(Registers(Temp24));
      integer(Addr5) := ItemIndex3;
      GetExecSwap4 := (not odd(ItemValue7));
    end;
  end;
{$F+}
{$F-}
  { Set the swap information. }
  procedure SetExecSwap3(Addr5: pointer);
  begin
    with Temp26 do
    begin
      ItemValue8 := 26;
      ItemWord2 := seg(Addr5^);
      ItemWord := ofs(POctet(Addr5)^);
    end;
    msdos(Registers(Temp24));
  end;
{$F+}
{$F-}
  { Check the DOS return code. }
  procedure ExecSwapCopyText2(var Addr5);
  begin
    with Temp27 do
    begin
      ItemValue9 := 47;
      msdos(Registers(Temp24));
      pointer(Addr5) := ptr(ItemIndex6, ItemIndex5);
    end;
  end;
{$F+}
begin
  Idx21 := integer(memw[(Idx13 - 1): 3]);
  Idx22 := ((LinearAddress(Branch2, Addr) shr 4) - 1);
  Idx23 := (Idx21 - Idx22);
  if ((Num15>0) and ((ExecNumWord shr 4)>Num15)) then
    RunExecSwap2 := (-4)
  else
  begin
    if (not GetExecSwap4(Val20)) then
      RunExecSwap2 := (-2)
    else
    begin
      Total4 := Branch2;
      Branch2 := Branch;
      if (Temp28.Val=0) then
        Arg3 := 1;
      Val21 := 0;
      if (Arg3=0) then
      begin
        Idx24 := pos(' ', Arg6);
        if (Idx24=0) then
          Temp20 := Arg6
        else
        begin
          Temp22 := copy(Arg6, Idx24, Temp28.Val);
          Temp20 := copy(Arg6, 1, (Idx24 - 1));
        end;
      end
      else
      begin
        Temp20 := getenv('COMSPEC');
        if (Temp28.Val<>0) then
          Temp22 := '/C '+Arg6;
      end;
      ExecSwapCopyText2(Val18);
      swapvectors;
      exec(Temp21, Temp23);
      swapvectors;
      SetExecSwap3(Addr6);
      if (not GetExecSwap4(Val19)) then
        RunExecSwap2 := (-3)
      else
      begin
        Branch2 := Total4;
        RunExecSwap2 := DosStatus;
      end;
    end;
  end;
end;
{ Install the service routine. }
procedure SetExecSwap4;
begin
  ExitAddress := ExecBuf2Count;
  SetExecSwap2;
end;
{$L ExecSwap.OBJ}
begin
  SwapToEmsValue := 0;
  SwapToXmsValue := 0;
  SwapToDiskValue := 0;
  SwapSizeCount := 0;
  ExecBuf2Count := ExitAddress;
  Addr2 := @SetExecSwap4;
end.
