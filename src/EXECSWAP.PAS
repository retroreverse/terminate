{ Swap to EMS, XMS or disk while the child runs. }
{$G+,A-,O-}
unit ExecSwap;
interface
uses TTypes, TermVars, Dos, TermCnst, XmsCall;
type
  TFields = record x: array[1..1] of Byte; v: Byte end;
  TFields2 = record x: array[1..2] of Byte; v: Word end;
  TFields3 = record x: array[1..4] of Byte; v: Word end;
  TFields4 = record x: array[1..14] of Byte; v: Word end;
  TFields5 = record x: array[1..6] of Byte; v: Word end;
  TFields6 = record x: array[1..18] of Byte; v: Byte end;
  TFields7 = record x: array[1..2] of Byte; v: Byte end;
  TItems = array[1..65000] of Byte;
  PFields = ^TItems;
  TView = record case Byte of 0: (FieldValue: Byte);
    1: (Filler: array[1..8] of Byte; FieldValue2: Byte);
    2: (Filler2: array[1..13] of Byte; FieldWord: Word);
    3: (Filler3: array[1..15] of Byte; FieldValue3: Byte);
    4: (Filler4: array[1..15] of Byte; FieldWord2: Word);
    5: (Filler5: array[1..22] of Byte; FieldValue4: Byte);
    6: (Filler6: array[1..23] of Byte; FieldValue5: Byte) end;
  PFields2 = ^TView;
  TFields8 = record x: array[1..6] of Byte; v: Byte end;
  TFields9 = record x: array[1..16] of Byte; v: Word end;
  TFields10 = record x: array[1..10] of Byte; v: Word end;
  TView2 = record case Byte of 0: (Filler7: array[1..1] of Byte; FieldValue6: Byte);
    1: (Filler: array[1..2] of Byte; FieldWord3: Word);
    2: (Filler2: array[1..16] of Byte; FieldWord4: Word);
    3: (Filler3: array[1..18] of Byte; FieldValue7: Byte) end;
  PByte = ^Byte;
  TView3 = record case Byte of 0: (Filler7: array[1..1] of Byte; FieldValue6: Byte);
    1: (Filler: array[1..6] of Byte; FieldWord5: Word);
    2: (Filler2: array[1..14] of Byte; FieldWord6: Word) end;
  TView4 = record case Byte of 0: (Filler7: array[1..1] of Byte; FieldValue6: Byte);
    1: (Filler: array[1..2] of Byte; FieldWord3: Word);
    2: (Filler2: array[1..16] of Byte; FieldWord4: Word) end;
var
  ExecArea26Value: Byte absolute ExecArea26;
  SwapToXms: Byte absolute ExecArea21;                            { Use extended memory }
  ExecArea28Count: Longint absolute ExecArea28;
  SwapSize: Longint absolute SwapBytes;                           { Amount to swap }
  ExecArea22Value: Byte absolute ExecArea22;
  ExecArea25View: TStr80 absolute ExecArea25;
  SwapToDiskFlag: Boolean absolute SwapToDisk;
  ExecArea24Value: Byte absolute ExecArea24;
  HeapPtrl: Longint absolute HeapPtr;
  HeapEndl: Longint absolute HeapEnd;
  DosStatus: Word absolute DosError;                              { DOS result code }
  ExitAddress: Longint absolute ExitProc;                         { Previous termination routine }
  ExecArea27Count: Longint absolute ExecArea27;
  SwapBytesPtr: Pointer absolute SwapBytes;
procedure SetExecSwap2;
function ExecSwapFindText(Arg: Longint; Arg2: TStr79): Byte;
function ExecSwapCopyText(Arg3: String; Arg4: Byte; Arg: Pointer; Arg2: TStr79): Word;
function RunExecSwap2(Arg5: String; Arg2: Byte): Word;
procedure ExecSwapUpdateExecSwap9;
procedure SetExecSwap4;
procedure SwapAndExec(var Arg; var Arg2);
procedure SetSwapMessages(Arg2: Word);
function EmsInstalled: Byte;
function EmsPageFrame: Word;
function AllocEmsPages(Arg2: Word): Word;
procedure ExecSwapUpdateExecSwap10(Arg2: Word);
procedure LinkExecSwap;
implementation
{$L ExecSwap.OBJ}
{$F-} procedure SetExecSwap(Arg6: Word); forward;
{$F-} function GetExecSwap(var Arg6): Byte; forward;
{$F-} function RunExecSwap(Arg5: Byte; var Arg6): Byte; forward;
{$F-} function GetExecSwap2(Arg6: Byte): Byte; forward;
{$F-} function GetExecSwap3(Arg6: Longint): Byte; forward;
{$F-} function LinearAddress(Arg5: Longint; Arg6: Pointer): Longint; forward;

{$F-}
procedure SetExecSwap(Arg6: Word);
var
  Dispatch4: TByteArray20;
  Temp: TFields absolute Dispatch4;
  Temp2: TFields2 absolute Dispatch4;
  Value: Byte absolute Dispatch4;
  Temp3: TFields3 absolute Dispatch4;
  Temp4: TFields4 absolute Dispatch4;
  Temp5: TFields5 absolute Dispatch4;
begin
  Temp.v := 62;
  Temp2.v := Arg6;
  MsDos(Registers(Dispatch4));
  Temp.v := 67;
  Value := 1;
  Temp3.v := 0;
  Temp4.v := DSeg;
  Temp5.v := Ofs(ExecArea26Value);
  MsDos(Registers(Dispatch4));
  Temp.v := 65;
  MsDos(Registers(Dispatch4));
end;

{$F+}
procedure SetExecSwap2;
begin
  if SwapToEms <> 0 then                                              { Check the expanded memory option. }
  begin
    ExecSwapUpdateExecSwap10(ExecArea22);
    SwapToEms := 0;
  end
  else if SwapToXms <> 0 then
  begin
    if XmsCallGetXmsCall3(ExecArea22) = 0 then
    begin
      SwapToXms := 0;
    end;
  end
  else if SwapToDisk <> 0 then
  begin
    SetExecSwap(ExecArea24);
    SwapToDisk := 0;
  end;
end;

{$F-}
function GetExecSwap(var Arg6): Byte;
var
  Temp6: TByteArray20;
  Temp7: TFields absolute Temp6;
  Value2: Byte absolute Temp6;
  Temp8: TFields3 absolute Temp6;
  Temp9: TFields4 absolute Temp6;
  Temp10: TFields5 absolute Temp6;
  Temp11: TFields6 absolute Temp6;
  Temp12: TFields7 absolute Temp6;
begin
  GetExecSwap := 0;
  Temp7.v := 67;
  Value2 := 1;
  Temp8.v := 0;
  Temp9.v := DSeg;
  Temp10.v := Ofs(ExecArea26Value);
  MsDos(Registers(Temp6));
  Temp7.v := 60;
  if MainArea2 <> 0 then
  begin
    Temp8.v := 6;
  end
  else
  begin
    Temp8.v := 0;
  end;
  MsDos(Registers(Temp6));
  if Odd(Temp11.v) then
  begin
    Exit;
  end;
  asm
    mov ah,$30
    int $21
    xchg ah,al
    cmp ax,$300
    jb @@Temp13
    mov ax,word ptr Value2
    mov word ptr Temp12.v,ax
    mov byte ptr Temp7.v,$3E
    lea di,Value2
    push ss
    push di
    call MsDos
    mov al,byte ptr Temp11.v
    shr al,1
    jae @@Temp14
    jmp @@Temp15
  @@Temp14:
    mov word ptr Value2,$3D92
    lea di,Value2
    push ss
    push di
    call MsDos
    mov al,byte ptr Temp11.v
    shr al,1
    jae @@Temp13
    jmp @@Temp15
  @@Temp13:
    mov ax,word ptr Value2
    les di,dword ptr Arg6
    mov word ptr es:[di],ax
    mov byte ptr @Result,1
  @@Temp15:
  end;
end;

{$F-}
function RunExecSwap(Arg5: Byte; var Arg6): Byte;
var
  Value3: Byte;
  Temp16: Byte;
  Value4: Byte;
  Num: Word;
  Addr: Pointer;
  Addr2: Pointer;
  Value5: Byte;
  Temp17: TByteArray22;
  Temp18: TFields absolute Temp17;
  Temp19: TFields8 absolute Temp17;
  Temp20: TByteArray20 absolute Temp17;
  Value6: Byte absolute Temp17;
  Temp21: TFields4 absolute Temp17;
  Temp22: TFields2 absolute Temp17;
  Num2: Word absolute Temp17;
  Temp23: TFields9 absolute Temp17;
  Temp24: TFields10 absolute Temp17;
  vEl: Longint absolute Addr2;
  {$F-}
  function ExecSwapClearExecSwap: Byte;
  var
    Temp25: TByteArray20;
    Value7: Byte absolute Temp25;
    Num3: Word absolute Temp25;
    Temp26: TFields2 absolute Temp25;
  begin
    FillChar(Value7, 20, 0);                                          { Initialise the work area. }
    Num3 := 5376;
    Intr(47, Registers(Temp25));
    ExecSwapClearExecSwap := Ord((Num3 <> 65535) and (Temp26.v <> 0));
  end;

  {$F-}
  function ExecSwapUppercaseExecSwap2(InnerArg: Byte): Byte;
  var
    Temp25: TByteArray20;
    Num4: Word;
    Value7: Byte absolute Temp25;
    Num3: Word absolute Temp25;
    Temp26: TFields2 absolute Temp25;
    Temp27: TFields3 absolute Temp25;
  begin
    ExecSwapUppercaseExecSwap2 := 0;
    FillChar(Value7, 20, 0);                                          { Initialise the work area. }
    Num3 := 5376;
    Intr(47, Registers(Temp25));
    if Num3 = 65535 then
    begin
      Exit;
    end;
    if Temp26.v <> 0 then
    begin
      Num4 := Byte(UpCase(Char(InnerArg))) - 65;
      ExecSwapUppercaseExecSwap2 := Ord((Num4 >= Temp27.v) and (Temp27.v + Temp26.v - 1 >= Num4));
    end;
  end;

begin
  RunExecSwap := 10;
  Byte(Arg6) := Arg5;
  Arg5 := Byte(UpCase(Char(Arg5)));                                   { Convert the character to upper case. }
  if Arg5 in [65..90] then
  begin
    Temp16 := Arg5 - 65;
  end
  else
  begin
    Exit;
  end;
  Value5 := ExecSwapClearExecSwap;
  asm
    mov ah,$30
    int $21
    xchg ah,al
    mov al,ah
    mov byte ptr Value3,al
  end;
  Temp18.v := 50;
  Temp19.v := Temp16 + 1;
  MsDos(Registers(Temp20));
  if Value6 <> 255 then
  begin
    Addr := Ptr(Temp21.v, Temp22.v);
  end
  else if (Value5 <> 0) and (ExecSwapUppercaseExecSwap2(Arg5) <> 0) then
  begin
    RunExecSwap := 12;
    Exit;
  end
  else
  begin
    Num2 := 61185;
    Temp23.v := 0;
    Temp24.v := 0;
    MsDos(Registers(Temp20));
    Addr2 := Ptr(Temp23.v, Temp24.v);
    if (vEl<>0) and (PFields(Addr2)^[Temp16 + 1] and 3 <> 0) then
    begin
      RunExecSwap := 11;
    end;
    Exit;
  end;
  with PFields2(Addr)^ do
  begin
    if (Value3 < 4) or (Value3 >= 10) then
    begin
      Value4 := FieldValue4;
      Num := FieldValue3;
    end
    else
    begin
      Value4 := FieldValue5;
      Num := FieldWord2;
    end;
    if FieldValue <> Temp16 then
    begin
      RunExecSwap := 8;
      Byte(Arg6) := FieldValue + 65;
    end
    else if FieldValue2 = 1 then
    begin
      RunExecSwap := 7;
    end
    else if Value4 = 248 then
    begin
      RunExecSwap := 6;
    end
    else if (Value4 >= 252) and (Num <> 2) then
    begin
      RunExecSwap := 5;
    end
    else if Value4 >= 249 then
    begin
      case FieldWord of
        355:
          begin
            RunExecSwap := 0;
          end;
        714, 1423:
          begin
            RunExecSwap := 1;
          end;
        2372:
          begin
            RunExecSwap := 2;
          end;
      else
        RunExecSwap := 4;
      end;
    end
    else if (Value4 = 240) and (FieldWord = 2848) then
    begin
      RunExecSwap := 3;
    end
    else if (Value5 <> 0) and (ExecSwapUppercaseExecSwap2(Arg5) <> 0) then
    begin
      RunExecSwap := 12;
    end
    else
    begin
      RunExecSwap := 9;
    end;
  end;
end;

{$F-}
function GetExecSwap2(Arg6: Byte): Byte;
var
  Value3: Byte;
  Temp16: Byte;
  Temp28: Shortint absolute Value3;
begin
  repeat
    Value3 := RunExecSwap(Arg6, Temp16);
    Arg6 := Temp16;
  until Value3 <> 8;
  case Temp28 of
    0..4:
      begin
        GetExecSwap2 := 1;
      end;
  else
    GetExecSwap2 := 0;
  end;
end;

{$F-}
function GetExecSwap3(Arg6: Longint): Byte;
var
  Temp16: TByteArray2;
  Num5: Word;
  Num6: Word;
  Value8: Byte absolute Temp16;
  Value9: Byte absolute Num5;
begin
  if (MainArea4 = 0) and (ExecArea28Count<>0) then
  begin
    Num6 := Word((Arg6 + 1023) div 1024);
    if XmsCallGetXmsCall(Value8, Value9) = 0 then
    begin
      GetExecSwap3 := Ord(Num5 >= Num6);
    end
    else
    begin
      GetExecSwap3 := 0;
    end;
  end
  else
  begin
    GetExecSwap3 := 0;
  end;
end;

{$F+}
function ExecSwapFindText(Arg: Longint; Arg2: TStr79): Byte;
var
  Num7: Word;
  Dispatch20: Byte;
  Temp29: TByteArray6;
  Num8: Word absolute Temp29;
  Value10: Byte absolute Arg2;
  Temp30: TFields absolute Arg2;
begin
  ExecSwapFindText := 0;
  if (SwapToEms <> 0) or (SwapToDisk <> 0) then                       { Check the expanded memory option. }
  begin
    Exit;
  end;
  if SwapToXms = 0 then
  begin
    SwapSize := LinearAddress(Arg, @SetSwapMessages);
    if SwapSize<=0 then
    begin
      Exit;
    end;
    if (MainArea <> 0) and (EmsInstalled <> 0) and (GetExecSwap3(SwapSize) = 0) then
    begin
      ExecArea23 := EmsPageFrame;
      if ExecArea23 <> 0 then
      begin
        Num7 := Word((SwapSize + 16384 - 1) div 16384);
        ExecArea22 := AllocEmsPages(Num7);
        if ExecArea22 <> 65535 then
        begin
          SwapToEms := 1;                                             { Check the expanded memory option. }
          if ExecArea <> 0 then
          begin
            SetSwapMessages(0);
          end;
          ExecSwapFindText := 1;
          Exit;
        end;
      end;
    end;
    if (MainArea3 <> 0) and (GetXmsCall <> 0) then
    begin
      Num8 := Word((SwapSize + 1023) div 1024);
      if XmsCallGetXmsCall2(Num8, ExecArea22Value) = 0 then
      begin
        SwapToXms := 1;
        if ExecArea <> 0 then
        begin
          SetSwapMessages(0);
        end;
        ExecSwapFindText := 1;
        Exit;
      end;
    end;
    if Value10 <> 0 then
    begin
      ExecArea25View := Arg2+#0;
      if Pos(':', Arg2) = 2 then                                      { Locate the text in the string. }
      begin
        Dispatch20 := Byte(UpCase(Char(Temp30.v)));
      end
      else
      begin
        asm
          mov ah,$19
          int $21
          add al,$41
          mov byte ptr Dispatch20,al
        end;
      end;
      SwapToDiskFlag := ((ExecArea2 <> 0) or (GetExecSwap2(Dispatch20) = 0)) and (DiskFree(Dispatch20 - 64)>SwapSize) and
  (GetExecSwap(ExecArea24Value) <>
0);
      if SwapToDisk <> 0 then
      begin
        ExecSwapFindText := 1;
      end;
    end;
  end;
end;

{$F+}
function ExecSwapCopyText(Arg3: String; Arg4: Byte; Arg: Pointer; Arg2: TStr79): Word;
var
  Temp31: TStr127;
  Temp32: TStr127;
  Total: Longint;
  Num9: Word;
  Num10: Word;
  Value11: Byte absolute Temp32;
  Value12: Byte absolute Temp31;
  Value13: Byte absolute Arg3;
  Temp33: TCallBack5 absolute Arg;
begin
  if ExecSwapFindText(HeapPtrl, Arg2) = 0 then
  begin
    ExecSwapCopyText := 65531;
  end
  else
  begin
    if Value13 = 0 then
    begin
      Arg4 := 1;
    end;
    Value11 := 0;
    if Arg4 = 0 then
    begin
      Num10 := Pos(' ', Arg3);                                        { Locate the text in the string. }
      if Num10 = 0 then
      begin
        Temp31 := Arg3;
      end
      else
      begin
        Temp32 := Copy(Arg3, Num10, Value13);
        Temp31 := Copy(Arg3, 1, Num10 - 1);
      end;
    end
    else
    begin
      Temp31 := GetEnv('COMSPEC');
      if Value13 <> 0 then
      begin
        Temp32 := '/C '+Arg3;
      end;
    end;
    if Longint(Arg)<>0 then
    begin
      Temp33(0, 0);
    end;
    if Value13 = 0 then
    begin
      Num9 := Word(LinearAddress(HeapEndl, @SetSwapMessages) shr 4 - 1);
      if Longint(Arg)<>0 then
      begin
        Temp33(1, (Num9 - 240) shr 6);
      end;
    end;
    Total := HeapEndl;
    HeapEndl := HeapPtrl;
    SwapVectors;
    SwapAndExec(Value12, Value11);                                    { Run the child program. }
    SwapVectors;
    HeapEndl := Total;
    if Longint(Arg)<>0 then
    begin
      if (Value13 <> 0) or (DosStatus <> 0) then
      begin
        Temp33(2, 0);
      end;
      Temp33(3, 0);
    end;
    ExecSwapCopyText := DosStatus;                                    { Check the DOS return code. }
    SetExecSwap2;
  end;
end;

{$F+}
function RunExecSwap2(Arg5: String; Arg2: Byte): Word;
var
  Temp34: TByteArray12;
  Num11: Word;
  Num12: Word;
  Num13: Word;
  Total2: Longint;
  Num14: Word;
  Temp35: TStr127;
  Temp36: TStr127;
  Temp37: TByteArray20;
  Value14: Byte absolute Num13;
  Value15: Byte absolute Temp36;
  Value16: Byte absolute Temp34;
  Addr3: Pointer absolute Temp34;
  Value17: Byte absolute Num11;
  Temp38: TView2 absolute Temp37;
  Temp39: TView3 absolute Temp37;
  Temp40: TView4 absolute Temp37;
  Value18: Byte absolute Arg5;
  {$F-}
  function GetExecSwap4(var InnerArg): Byte;
  begin
    with Temp38 do
    begin
      FieldValue6 := 74;
      FieldWord4 := PrefixSeg;
      FieldWord3 := Word(InnerArg);
      MsDos(Registers(Temp37));
      Word(InnerArg) := FieldWord3;
      GetExecSwap4 := Ord(not Odd(FieldValue7));
    end;
  end;

  {$F-}
  procedure SetExecSwap3(InnerArg: Pointer);
  begin
    with Temp39 do
    begin
      FieldValue6 := 26;
      FieldWord6 := Seg(PByte(InnerArg)^);
      FieldWord5 := Ofs(PByte(InnerArg)^);
    end;
    MsDos(Registers(Temp37));
  end;

  {$F-}
  procedure ExecSwapCopyText2(var InnerArg);
  begin
    with Temp40 do
    begin
      FieldValue6 := 47;
      MsDos(Registers(Temp37));
      Pointer(InnerArg) := Ptr(FieldWord4, FieldWord3);
    end;
  end;

begin
  Num11 := MemW[PrefixSeg - 1: 3];
  Num12 := Word(LinearAddress(HeapEndl, HeapPtr) shr 4 - 1);
  Num13 := Num11 - Num12;
  if (Num12 > 0) and (ExecArea3 shr 4 > Num12) then
  begin
    RunExecSwap2 := 65532;
  end
  else if GetExecSwap4(Value14) = 0 then
  begin
    RunExecSwap2 := 65534;
  end
  else
  begin
    Total2 := HeapEndl;
    HeapEndl := HeapPtrl;
    if Value18 = 0 then
    begin
      Arg2 := 1;
    end;
    Value15 := 0;
    if Arg2 = 0 then
    begin
      Num14 := Pos(' ', Arg5);                                        { Locate the text in the string. }
      if Num14 = 0 then
      begin
        Temp35 := Arg5;
      end
      else
      begin
        Temp36 := Copy(Arg5, Num14, Value18);
        Temp35 := Copy(Arg5, 1, Num14 - 1);
      end;
    end
    else
    begin
      Temp35 := GetEnv('COMSPEC');
      if Value18 <> 0 then
      begin
        Temp36 := '/C '+Arg5;
      end;
    end;
    ExecSwapCopyText2(Value16);
    SwapVectors;
    Exec(Temp35, Temp36);                                             { Pass control to the child process. }
    SwapVectors;
    SetExecSwap3(Addr3);
    if GetExecSwap4(Value17) = 0 then
    begin
      RunExecSwap2 := 65533;
    end
    else
    begin
      HeapEndl := Total2;
      RunExecSwap2 := DosStatus;                                      { Check the DOS return code. }
    end;
  end;
end;

{$F+}
procedure ExecSwapUpdateExecSwap9;
begin
  ExitAddress := ExecArea27Count;
  SetExecSwap2;
end;

{$F+}
procedure SetExecSwap4;
begin
  SwapToEms := 0;                                                     { Check the expanded memory option. }
  SwapToXms := 0;
  SwapToDisk := 0;
  SwapBytesPtr := nil;
  ExecArea27Count := ExitAddress;
  ExitProc := @ExecSwapUpdateExecSwap9;
end;

{$F+}
procedure SwapAndExec(var Arg; var Arg2); external;

{$F+}
procedure SetSwapMessages(Arg2: Word); external;

{$F+}
function EmsInstalled: Byte; external;

{$F-}
function LinearAddress(Arg5: Longint; Arg6: Pointer): Longint; external;

{$F+}
function EmsPageFrame: Word; external;

{$F+}
function AllocEmsPages(Arg2: Word): Word; external;

{$F+}
procedure ExecSwapUpdateExecSwap10(Arg2: Word); external;

procedure LinkExecSwap; begin
ErrorAddr := @SetExecSwap;                                            { Keep the procedure addresses together. }
ErrorAddr := @GetExecSwap;
ErrorAddr := @RunExecSwap;
ErrorAddr := @GetExecSwap2;
ErrorAddr := @GetExecSwap3;
ErrorAddr := @LinearAddress;
end;
end.
