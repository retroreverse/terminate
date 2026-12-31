{ Swap to EMS, XMS or disk while the child runs. }
{$O-,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A-,D-,L-,N-,E-,P-,T-}
unit ExecSwap;
interface
uses TTypes;
procedure SetExecSwap2;
function ExecSwapFindText(Arg: longint; Arg2: TStr79): byte;
function ExecSwapCopyText(Arg: string; Arg2: byte; Arg3: pointer; Arg4: TStr79): word;
function RunExecSwap2(Arg: string; Arg2: byte): word;
procedure SetExecSwap4;
procedure SetSwapMessages(Arg: byte);
function EmsInstalled: byte;
function EmsPageFrame: word;
function AllocEmsPages(Arg: word): word;
procedure FreeEmsPages(Arg: word);
implementation
uses Dos, Overlay, TermCnst, TermVars, XmsDrv;
type
  THandler=procedure(Arg5: byte; Arg: word);
  TFields=record case byte of 0: (Buf194: array[0..21] of byte; Val: byte); 1: (Buf195: array[0..14] of byte;
Val2: byte); 2: (Buf196: array[0..22] of byte; Val3: byte); 3: (Buf197: array[0..14] of byte; Num6: word); 4: (Val4:
  byte);
5: (Buf198: array[0..7] of byte; Val5: byte); 6: (Buf199: array[0..12] of byte; Num7: word) end; PFields=^TFields;
  TFields2=record case byte of 0: (Buf194: array[0..0] of byte; Val6: byte); 1: (Buf195: array[0..15] of byte; Num8:
  word);
 2: (Buf196: array[0..1] of byte; Num9: word); 3: (Buf197: array[0..17] of byte; Val7: byte) end;
  PFields2=^TFields2;
  TFields3=record case byte of 0: (Buf200: array[0..0] of byte; Val8: byte); 1: (Buf201: array[0..13] of byte; Num10:
  word);
2: (Buf202: array[0..5] of byte; Num11: word) end; PFields3=^TFields3;
  TFields4=record case byte of 0: (Buf203: array[0..0] of byte; Val9: byte); 1: (Buf204: array[0..15] of byte; Num12:
  word);
 2: (Buf205: array[0..1] of byte; Num13: word) end; PFields4=^TFields4;
  TDataFields=record case byte of 0: (z: array[1..4] of byte); 1: (v: THandler) end;
var
  ExecFlag3Word: word absolute ExecFlag3;
  Slot2: longint absolute HeapPtr;
  Slot3: pointer absolute HeapPtr;
  Slot4: longint absolute HeapEnd;
  ExitAddress: longint absolute ExitProc;                         { Previous termination routine }
  Slot5: pointer absolute ExitProc;
  Slot6: word absolute PrefixSeg;
  SwapSize: longint absolute SwapBytes;                           { Amount to swap }
  ExecNumValue: byte absolute ExecNum;
  ExecFlag4Word: word absolute ExecFlag4;
  ExecFlag5View: TStr80 absolute ExecFlag5;
  XmsDNumCount: longint absolute XmsDNum;
  DosStatus: word absolute DosError;                              { DOS result code }
{$L EXECSWAP}
{$F-}
procedure SetExecSwap(Arg: word); forward;
function GetExecSwap(var Arg): byte; forward;
function RunExecSwap(Arg: byte; var Arg2): byte; forward;
function GetExecSwap2(Arg: byte): byte; forward;
function GetExecSwap3(Arg: longint): byte; forward;
procedure SwapAndExec; forward;
function LinearAddress(Arg: longint; Arg2: pointer): longint; forward;
{$F+}
{$F-}
{ Set the swap information. }
procedure SetExecSwap(Arg: word);
var
  Buf206: array[1..6] of byte;
  Num14: word absolute Buf206;
  Buf207: array[1..8] of byte;
  Num15: word absolute Buf207;
  Buf208: array[1..2] of byte;
  Num16: word absolute Buf208;
  Buf209: array[1..2] of byte;
  Num17: word absolute Buf209;
  Val10: byte;
  Val11: byte absolute Val10;
  Val12: byte;
  Val13: byte absolute Val12;
  Temp: TByteArray20 absolute Val12;
begin
  Val11 := 62;
  Num17 := Arg;
  msdos(Registers(Temp));
  Val11 := 67;
  Val13 := 1;
  Num16 := 0;
  Num14 := dseg;
  Num15 := ofs(ExecFlag6);
  msdos(Registers(Temp));
  Val11 := 65;
  msdos(Registers(Temp));
end;
{$F+}
{ Set the swap information. }
procedure SetExecSwap2;
begin
  if SwapToEms<>0 then begin
    FreeEmsPages(ExecNum);
    SwapToEms := 0;
  end else begin
    if SwapToXms<>0 then begin
      if GetXmsDrv4(ExecNum)=0 then begin
        SwapToXms := 0;
      end;
    end else begin
      if SwapToDisk<>0 then begin
        SetExecSwap(ExecFlag4Word);
        SwapToDisk := 0;
      end;
    end;
  end;
end;
{$F-}
{ Return the swap information. }
function GetExecSwap(var Arg): byte;
var
  Val14: byte;
  Val15: byte;
  Val16: byte absolute Val15;
  Val17: byte;
  Val18: array[1..2] of byte;
  Val19: byte;
  Num18: word absolute Val19;
  Val20: byte;
  Buf210: array[1..6] of byte;
  Val21: byte;
  Num19: word absolute Val21;
  Val22: byte;
  Val23: byte;
  Num20: word absolute Val23;
  Buf211: byte;
  Val10: byte;
  Num21: word absolute Val10;
  Val12: byte;
  Val13: byte absolute Val12;
  Val24: byte;
  Val25: byte absolute Val24;
  Total8: longint absolute Val24;
  Num22: word absolute Val24;
  Temp2: TByteArray20 absolute Val24;
begin
  GetExecSwap := 0;
  Val13 := 67;
  Val25 := 1;
  Num20 := 0;
  Num18 := dseg;
  Num19 := ofs(ExecFlag6);
  msdos(Registers(Temp2));
  Val13 := 60;
  if MainFlag2<>0 then begin
    Num20 := 6;
  end else begin
    Num20 := 0;
  end;
  msdos(Registers(Temp2));
  if odd(Val16) then begin
    exit;
  end;
  asm
    mov ah,$30
    int $21
    xchg ah,al
    cmp ax,$300
    jb @StepB
    mov ax,Num22
    mov Num21,ax
    mov Val13,$3E
    lea di,Total8
    push ss
    push di
    call far ptr MsDos
    mov al,Val16
    shr al,1
    jae @StepA
    jmp @DoneC
  @StepA: mov Num22,$3D92
    lea di,Total8
    push ss
    push di
    call far ptr MsDos
    mov al,Val16
    shr al,1
    jae @StepB
    jmp @DoneC
  @StepB: mov ax,Num22
    les di,Arg
    mov word ptr es:[di],ax
    mov @Result,1
  @DoneC:
  end;
end;
{$F+}
{$F-}
{ Call the swap information. }
function RunExecSwap(Arg: byte; var Arg2): byte;
var
  Val26: byte;
  Val27: byte absolute Val26;
  Val15: byte;
  Val16: byte absolute Val15;
  Val28: byte;
  Val29: byte absolute Val28;
  Buf206: array[1..2] of byte;
  Num14: word absolute Buf206;
  Buf212: array[1..4] of byte;
  Addr: pointer absolute Buf212;
  Buf207: array[1..4] of byte;
  Total9: longint absolute Buf207;
  Addr2: pointer absolute Buf207;
  Val21: byte;
  Val30: byte absolute Val21;
  Val14: byte;
  Val17: array[1..4] of byte;
  Val24: byte;
  Num22: word absolute Val24;
  Val18: byte;
  Val31: byte;
  Num23: word absolute Val31;
  Val20: byte;
  Buf210: array[1..2] of byte;
  Val32: byte;
  Num24: word absolute Val32;
  Val22: byte;
  Buf211: array[1..2] of byte;
  Val33: byte;
  Val34: byte absolute Val33;
  Val35: byte;
  Buf213: array[1..2] of byte;
  Val36: byte;
  Num25: word absolute Val36;
  Val37: byte;
  Val38: byte absolute Val37;
  Val39: byte;
  Val40: byte absolute Val39;
  Num26: word absolute Val39;
  Temp3: TByteArray20 absolute Val39;
  { Initialise the work area. }
  function ExecSwapCallDos: byte;
  var
    Val14: byte;
    Val17: array[1..16] of byte;
    Val41: byte;
    Num27: word absolute Val41;
    Val18: byte;
    Val42: byte;
    Val43: byte absolute Val42;
    Num28: word absolute Val42;
    Temp4: TByteArray20 absolute Val42;
  begin
    fillchar(Val43, 20, 0);
    Num28 := 5376;
    intr(47, Registers(Temp4));
    ExecSwapCallDos := byte(Num27<>0);
  end;
  { Initialise the work area. }
  function ExecSwapCallDos2(Addr3: byte): byte;
  var
    Val14: byte;
    Val17: array[1..14] of byte;
    Val44: byte;
    Num29: word absolute Val44;
    Val18: byte;
    Val41: byte;
    Num27: word absolute Val41;
    Val20: byte;
    Val42: byte;
    Val43: byte absolute Val42;
    Num28: word absolute Val42;
    Temp4: TByteArray20 absolute Val42;
  begin
    fillchar(Val43, 20, 0);
    Num28 := 5387;
    Num29 := (byte(upcase(chr(Addr3)))) - 65;
    intr(47, Registers(Temp4));
    ExecSwapCallDos2 := byte((Num28<>0) and (Num27=44461));
  end;
begin
  RunExecSwap := 10;
  byte(Arg2) := Arg;
  Arg := byte(upcase(chr(Arg)));
  if Arg in [65..90] then begin
    Val16 := Arg - 65;
  end else begin
    exit;
  end;
  Val30 := ExecSwapCallDos;
  asm
    mov ah,$30
    int $21
    xchg ah,al
    mov al,ah
    mov Val27,al
  end;
  Val38 := 50;
  Val34 := Val16 + 1;
  msdos(Registers(Temp3));
  if Val40<>255 then begin
    Addr := ptr(Num23, Num25);
  end else begin
    Num26 := 61185;
    Num22 := 0;
    Num24 := 0;
    msdos(Registers(Temp3));
    Addr2 := ptr(Num22, Num24);
    if Total9<>0 then begin
      if ((POctetAt0(Total9)^[Val16 + 1]) and 3)<>0 then begin
        RunExecSwap := 11;
      end else begin
        if (Val30<>0) and (ExecSwapCallDos2(Arg)<>0) then begin
          RunExecSwap := 12;
        end;
      end;
      exit;
    end;
  end;
  with PFields(Addr)^ do begin
    if Val27<4 then begin
      Val29 := Val;
      Num14 := Val2;
    end else begin
      Val29 := Val3;
      Num14 := Num6;
    end;
    if Val4<>Val16 then begin
      RunExecSwap := 8;
      byte(Arg2) := Val4 + 65;
    end else begin
      if Val5=1 then begin
        RunExecSwap := 7;
      end else begin
        if Val29=248 then begin
          RunExecSwap := 6;
        end else begin
          if (Val29>=252) and (Num14<>2) then begin
            RunExecSwap := 5;
          end else begin
            if Val29>=249 then begin
              case Num7 of
                355: begin
                  RunExecSwap := 0;
                end;
                714, 1423: begin
                  RunExecSwap := 1;
                end;
                2372: begin
                  RunExecSwap := 2;
                end;
                else begin
                  RunExecSwap := 4;
                end;
              end;
            end else begin
              if (Val29=240) and (Num7=2848) then begin
                RunExecSwap := 3;
              end else begin
                if (Val30<>0) and (ExecSwapCallDos2(Arg)<>0) then begin
                  RunExecSwap := 12;
                end else begin
                  RunExecSwap := 9;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;
{$F+}
{$F-}
{ Return the swap information. }
function GetExecSwap2(Arg: byte): byte;
var
  Val26: byte;
  Val27: byte absolute Val26;
  Temp5: shortint absolute Val26;
  Val15: byte;
  Val16: byte absolute Val15;
begin
  repeat
    Val27 := RunExecSwap(Arg, Val16);
    Arg := Val16;
  until Val27<>8;
  case Temp5 of
    0..4: begin
      GetExecSwap2 := 1;
    end;
    else begin
      GetExecSwap2 := 0;
    end;
  end;
end;
{$F+}
{$F-}
{ Return the swap information. }
function GetExecSwap3(Arg: longint): byte;
var
  Val14: byte;
  Val15: byte;
  Val16: byte absolute Val15;
  Val17: byte;
  Val45: byte;
  Val46: byte absolute Val45;
  Num30: word absolute Val45;
  Val18: byte;
  Val19: byte;
  Num18: word absolute Val19;
begin
  if (MainFlag4=0) and (XmsDNumCount<>0) then begin
    Num18 := (Arg + 1023) div 1024;
    if GetXmsDrv2(Val16, Val46)=0 then begin
      GetExecSwap3 := byte(Num30>=Num18);
    end else begin
      GetExecSwap3 := 0;
    end;
  end else begin
    GetExecSwap3 := 0;
  end;
end;
{$F+}
{ Locate the text in the string. }
function ExecSwapFindText(Arg: longint; Arg2: TStr79): byte;
var
  Val14: byte;
  Val47: byte;
  Num31: word absolute Val47;
  Val48: byte;
  Val49: byte absolute Val48;
  Buf214: array[1..6] of byte;
  Num32: word absolute Buf214;
begin
  ExecSwapFindText := 0;
  if (SwapToEms<>0) or (SwapToDisk<>0) then begin
  end else begin
    if SwapToXms=0 then begin
      SwapSize := LinearAddress(Arg, @SetSwapMessages);
      if SwapSize<=0 then begin
      end else begin
        if (MainFlag<>0) and (EmsInstalled<>0) and (GetExecSwap3(SwapSize)=0) then begin
          ExecNum2 := EmsPageFrame;
          if ExecNum2<>0 then begin
            Num31 := ((SwapSize + 16384) - 1) div 16384;
            ExecNum := AllocEmsPages(Num31);
            if ExecNum<>65535 then begin
              SwapToEms := 1;
              if ExecFlag<>0 then begin
                SetSwapMessages(0);
              end;
              ExecSwapFindText := 1;
              exit;
            end;
          end;
        end;
        if (MainFlag3<>0) and (GetXmsDrv<>0) then begin
          Num32 := (SwapSize + 1023) div 1024;
          if GetXmsDrv3(Num32, ExecNumValue)=0 then begin
            SwapToXms := 1;
            if ExecFlag<>0 then begin
              SetSwapMessages(0);
            end;
            ExecSwapFindText := 1;
            exit;
          end;
        end;
        if (TOctetView15(Arg2).v)<>0 then begin
          ExecFlag5View := Arg2+#0;
          if pos(':', Arg2)=2 then begin
            Val49 := byte(upcase(chr(TOctetView16(Arg2).v)));
          end else begin
            asm
              mov ah,$19
              int $21
              add al,$41
              mov Val49,al
            end;
          end;
          SwapToDisk := byte(((ExecFlag2<>0) or (GetExecSwap2(Val49)=0)) and (diskfree(Val49 - 64)>SwapSize) and (
  GetExecSwap(
ExecFlag4)<>0));
          if SwapToDisk<>0 then begin
            ExecSwapFindText := 1;
          end;
        end;
      end;
    end;
  end;
end;
{ Check the DOS return code. }
function ExecSwapCopyText(Arg: string; Arg2: byte; Arg3: pointer; Arg4: TStr79): word;
var
  Buf215: array[1..128] of byte;
  Total10: longint absolute Buf215;
  Temp6: TStr127 absolute Buf215;
  Buf216: array[1..128] of byte;
  Val50: byte absolute Buf216;
  Total11: longint absolute Buf216;
  Temp7: TStr127 absolute Buf216;
  Buf217: array[1..4] of byte;
  Total12: longint absolute Buf217;
  Buf218: array[1..2] of byte;
  Num33: word absolute Buf218;
  Buf219: array[1..2] of byte;
  Num34: word absolute Buf219;
begin
  if ExecSwapFindText(Slot2, Arg4)=0 then begin
    ExecSwapCopyText := 65531;
  end else begin
    if (TOctetView5(Arg).v)=0 then begin
      Arg2 := 1;
    end;
    Val50 := 0;
    if Arg2=0 then begin
      Num34 := pos(' ', Arg);
      if Num34=0 then begin
        Temp6 := Arg;
      end else begin
        Temp7 := copy(Arg, Num34, TOctetView5(Arg).v);
        Temp6 := copy(Arg, 1, Num34 - 1);
      end;
    end else begin
      Temp6 := getenv('COMSPEC');
      if (TOctetView5(Arg).v)<>0 then begin
        Temp7 := '/C '+Arg;
      end;
    end;
    if longint(Arg3)<>0 then begin
      TDataFields(Arg3).v(0, 0);
    end;
    if (TOctetView5(Arg).v)=0 then begin
      Num33 := (LinearAddress(Slot4, @SetSwapMessages) shr 4) - 1;
      if longint(Arg3)<>0 then begin
        TDataFields(Arg3).v(1, (Num33 - 240) shr 6);
      end;
    end;
    Total12 := Slot4;
    Slot4 := Slot2;
    swapvectors;
    asm
      lea di,Total10
      push ss
      push di
      lea di,Total11
      push ss
      push di
      push cs
      call SwapAndExec
    end;
    swapvectors;
    Slot4 := Total12;
    if longint(Arg3)<>0 then begin
      if ((TOctetView5(Arg).v)<>0) or (DosStatus<>0) then begin
        TDataFields(Arg3).v(2, 0);
      end;
      TDataFields(Arg3).v(3, 0);
    end;
    ExecSwapCopyText := DosStatus;
    SetExecSwap2;
  end;
end;
{ Call the swap information. }
function RunExecSwap2(Arg: string; Arg2: byte): word;
var Buf220: array[1..12] of byte; Val51: byte absolute Buf220; Addr4: pointer absolute Buf220; Buf221: array[1..2] of
  byte;
  Val52: byte absolute Buf221; Num35: word absolute Buf221; Buf222: array[1..2] of byte; Num36: word absolute Buf222;
  Buf223: array[1..2] of byte; Val53: byte absolute Buf223; Num37: word absolute Buf223; Buf224: array[1..4] of byte;
  Total13: longint absolute Buf224; Buf225: array[1..2] of byte; Num38: word absolute Buf225; Buf226: array[1..128] of
  byte;
  Temp8: TStr127 absolute Buf226; Buf227: array[1..128] of byte; Val54: byte absolute Buf227; Temp9: TStr127 absolute
  Buf227;
 Buf228: array[1..20] of byte; Val55: byte absolute Buf228; Temp10: TByteArray20 absolute Buf228;
{$F-}
  { Return the swap information. }
  function GetExecSwap4(var Addr3): byte;
  begin
    with PFields2(@Val55)^ do begin
      Val6 := 74;
      Num8 := Slot6;
      Num9 := word(Addr3);
      msdos(Registers(Temp10));
      word(Addr3) := Num9;
      GetExecSwap4 := byte(not (odd(Val7)));
    end;
  end;
{$F+}
{$F-}
  { Set the swap information. }
  procedure SetExecSwap3(Addr3: pointer);
  begin
    with PFields3(@Val55)^ do begin
      Val8 := 26;
      Num10 := seg(Addr3^);
      Num11 := ofs(Addr3^);
    end;
    msdos(Registers(Temp10));
  end;
{$F+}
{$F-}
  { Check the DOS return code. }
  procedure ExecSwapCopyText2(var Addr3);
  begin
    with PFields4(@Val55)^ do begin
      Val9 := 47;
      msdos(Registers(Temp10));
      pointer(Addr3) := ptr(Num12, Num13);
    end;
  end;
{$F+}
begin
  Num35 := memw[Slot6 - 1: 3];
  Num36 := (LinearAddress(Slot4, Slot3) shr 4) - 1;
  Num37 := Num35 - Num36;
  if (Num36>0) and ((ExecFlag3Word shr 4)>Num36) then begin
    RunExecSwap2 := 65532;
  end else begin
    if GetExecSwap4(Val53)=0 then begin
      RunExecSwap2 := 65534;
    end else begin
      Total13 := Slot4;
      Slot4 := Slot2;
      if (TOctetView5(Arg).v)=0 then begin
        Arg2 := 1;
      end;
      Val54 := 0;
      if Arg2=0 then begin
        Num38 := pos(' ', Arg);
        if Num38=0 then begin
          Temp8 := Arg;
        end else begin
          Temp9 := copy(Arg, Num38, TOctetView5(Arg).v);
          Temp8 := copy(Arg, 1, Num38 - 1);
        end;
      end else begin
        Temp8 := getenv('COMSPEC');
        if (TOctetView5(Arg).v)<>0 then begin
          Temp9 := '/C '+Arg;
        end;
      end;
      ExecSwapCopyText2(Val51);
      swapvectors;
      exec(Temp8, Temp9);
      swapvectors;
      SetExecSwap3(Addr4);
      if GetExecSwap4(Val52)=0 then begin
        RunExecSwap2 := 65533;
      end else begin
        Slot4 := Total13;
        RunExecSwap2 := DosStatus;
      end;
    end;
  end;
end;
{ Set the swap information. }
procedure SetExecSwap4;
begin
  ExitAddress := ExecTotal;
  SetExecSwap2;
end;
{$F-}
procedure SwapAndExec; external;
{$F+}
procedure SetSwapMessages(Arg: byte); external;
function EmsInstalled: byte; external;
{$F-}
function LinearAddress(Arg: longint; Arg2: pointer): longint; external;
{$F+}
function EmsPageFrame: word; external;
function AllocEmsPages(Arg: word): word; external;
procedure FreeEmsPages(Arg: word); external;
begin
  SwapToEms := 0;
  SwapToXms := 0;
  SwapToDisk := 0;
  SwapSize := 0;
  ExecTotal := ExitAddress;
  Slot5 := @SetExecSwap4;
end.
