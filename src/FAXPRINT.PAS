{ Printing. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FaxPrint;
interface
uses TTypes;
procedure FaxPrintSetStatus(var Arg);
procedure FreeFaxPrint(var Arg);
procedure SetFaxPrint3(var Arg; Arg2: pointer);
procedure SetFaxPrint4(var Arg; Arg2: pointer);
procedure SetFaxPrint5(var Arg; Arg2: pointer);
procedure RunFaxPrint6(var Arg; Arg2: byte);
procedure RunFaxPrint7(var Arg; Arg2: byte);
procedure RunFaxPrint8(var Arg; Arg2: byte);
procedure RunFaxPrint9(var Arg; Arg2: byte);
procedure FaxPrintSetStatus9(Arg: longint; Arg2: byte; Arg3: TStr79; Arg4: TStr79);
function FaxPrintSetStatus5(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: TByteArray16): byte;
function FaxPrintSetStatus6(Arg: word; Arg2: word; var Arg3; Arg4: word; Arg5: TByteArray16): byte;
function FaxPrintSetStatus7(Arg: word; Arg2: word; var Arg3; Arg4: word; Arg5: TByteArray16): byte;
function FaxPrintSetStatus8(Arg: word; Arg2: word; var Arg3; Arg4: word; Arg5: TByteArray16): byte;
procedure RunFaxPrint(var Arg; Arg2: word);
procedure RunFaxPrint2(var Arg; var Arg2; Arg3: word);
function RunFaxPrint3(var Arg; Arg2: word): word;
procedure RunFaxPrint4(var Arg; Arg2: byte);
function FaxPrintFormatNumber(Arg: longint): string;
procedure RunFaxPrint5(var Arg; Arg2: word; var Arg3; var Arg4);
procedure SetFaxPrint(var Arg; Arg2: word);
procedure SetFaxPrint2(var Arg; Arg2: word);
function GetFaxPrint(var Arg; Arg2: word): byte;
function FaxPrintSetStatus2(Arg: word): byte;
function FaxPrintSetStatus3(Arg: word; Arg2: word): byte;
function FaxPrintSetStatus4(Arg: word; Arg2: word): byte;
procedure FaxPrintAssignFile;
procedure FaxPrintWriteBlock;
procedure FaxPrintCloseFile;
procedure PollFaxPrint(var Arg; Arg2: word);
procedure RunFaxPrint10(Arg: string);
function GetFaxPrintPage: string;
procedure SetFaxPrint6(var Arg; Arg2: word; Arg3: byte);
procedure FaxPrintClearBuffer;
procedure RunFaxPrint11;
procedure RunFaxPrint12;
procedure SetFaxPrint7(var Arg; Arg2: word; Arg3: byte);
procedure ProcessFaxPrint;
procedure RunFaxPrint13;
procedure RunFaxPrint14;
procedure RunFaxPrint15(var Arg; Arg2: word; var Arg3; var Arg4);
procedure RunFaxPrint16(var Arg; Arg2: word; var Arg3; var Arg4);
procedure RunFaxPrint17(var Arg; Arg2: word; var Arg3; var Arg4);
procedure ProcessFaxPrint2(var Arg; Arg2: word);
procedure RunFaxPrint18(Arg: string);
function GetFaxPrintPage2: string;
procedure FaxPrintClearBuffer2;
procedure RunFaxPrint19;
procedure RunFaxPrint20;
procedure FaxPrintClearBuffer3;
procedure RunFaxPrint21;
procedure RunFaxPrint22;
implementation
uses Dos, Overlay, TermCnst, TermVars, ApFax, ApMisc, HeapUtil, StrCase;
type
  TBlock0=array[0..1] of record v: byte; f: array[1..2] of byte end; PField=^TBlock0;
  TDataFields=record case byte of 0: (p: array[0..301] of byte; v: word) end; PField2=^TDataFields;
  TBlock138=record case byte of 0: (p: array[0..311] of byte; v: longint) end; PField3=^TBlock138;
  TDataFields2=record case byte of 0: (p: array[0..315] of byte; v: longint) end; PField4=^TDataFields2;
  TBlock140=record case byte of 0: (p: array[0..319] of byte; v: longint) end; PField5=^TBlock140;
  TBlock144=record case byte of 0: (p: array[0..323] of byte; v: pointer) end; PField6=^TBlock144;
  TDataFields3=record case byte of 0: (p: array[0..215] of byte; v: word) end; PField7=^TDataFields3;
  TDataFields4=record case byte of 0: (p: array[0..217] of byte; v: byte) end; PField8=^TDataFields4;
  TDataFields5=record case byte of 0: (p: array[0..217] of byte; v: word) end; PField9=^TDataFields5;
  THandler=function(Arg7: word): byte;
  THandler2=function(Arg7: word; Arg: word): byte;
  TFields=record case byte of 0: (Buf190: array[0..127] of byte; Temp: TStr79); 1: (Buf191: array[0..301] of byte;
Num6: word); 2: (Buf192: array[0..307] of byte; Val: byte); 3: (Buf193: array[0..307] of byte; Addr: pointer); 4: (
  Buf194: array[0..303] of byte; Val2: byte); 5: (Buf195: array[0..303] of byte; Addr2: pointer); 6: (Buf196:
  array[0..323] of
byte; Val3: byte); 7: (Buf197: array[0..323] of byte; Addr3: pointer); 8: (Buf198: array[0..311] of byte; Total8:
  longint);
 9: (Buf199: array[0..315] of byte; Total9: longint); 10: (Buf200: array[0..319] of byte; Total10: longint) end;
  PFields=^TFields;
  TFields2=record case byte of 0: (Buf201: array[0..323] of byte; Val4: byte); 1: (Buf202: array[0..303] of byte;
Val5: byte); 2: (Buf203: array[0..307] of byte; Val6: byte) end; PFields2=^TFields2;
  TFields3=record case byte of 0: (Buf190: array[0..323] of byte; Val3: byte); 1: (Buf191: array[0..303] of byte;
Val2: byte); 2: (Buf192: array[0..307] of byte; Val: byte) end; PFields3=^TFields3;
  TFields4=record case byte of 0: (Buf190: array[0..301] of byte; Num6: word) end; PFields4=^TFields4;
  TFields5=record case byte of 0: (Buf190: array[0..301] of byte; Num6: word) end; PFields5=^TFields5;
  TFields6=record case byte of 0: (Buf190: array[0..315] of byte; Total9: longint); 1: (Buf191: array[0..315] of byte;
Temp2: THandler) end; PFields6=^TFields6;
  TFields7=record case byte of 0: (Buf190: array[0..311] of byte; Total8: longint); 1: (Buf191: array[0..311] of byte;
Temp3: THandler2) end; PFields7=^TFields7;
  TFields8=record case byte of 0: (Buf190: array[0..319] of byte; Total10: longint); 1: (Buf191: array[0..319] of byte;
Temp4: THandler2) end; PFields8=^TFields8;
  TFields9=record case byte of 0: (Temp5: file); 1: (Buf191: array[0..127] of byte; Temp6: string); 2: (Val7: byte); 3: (
  Buf193: array[0..207] of byte; Num7: word) end; PFields9=^TFields9;
  TFields10=record case byte of 0: (Temp5: file); 1: (Buf191: array[0..307] of byte; Addr: pointer); 2: (
  Buf192: array[0..207] of byte; Num7: word) end; PFields10=^TFields10;
  TFields11=record case byte of 0: (Buf190: array[0..207] of byte; Num7: word); 1: (Temp5: file) end;
  PFields11=^TFields11;
  TFields12=record case byte of 0: (Buf190: array[0..207] of byte; Num7: word); 1: (Buf191: array[0..307] of byte;
Total11: longint) end; PFields12=^TFields12;
  TFields13=record case byte of 0: (Buf190: array[0..219] of byte; Temp7: string); 1: (Buf191: array[0..213] of byte;
Num8: word) end; PFields13=^TFields13;
  TFields14=record case byte of 0: (Buf190: array[0..329] of byte; Val8: byte); 1: (Buf191: array[0..303] of byte;
Addr2: pointer); 2: (Buf192: array[0..213] of byte; Num8: word); 3: (Buf193: array[0..330] of byte; Val9: byte); 4: (
  Buf194: array[0..209] of byte; Num9: word) end; PFields14=^TFields14;
  TFields15=record case byte of 0: (Buf190: array[0..329] of byte; Val8: byte); 1: (Buf191: array[0..303] of byte;
Addr2: pointer) end; PFields15=^TFields15;
  TFields16=record case byte of 0: (Buf190: array[0..330] of byte; Val9: byte); 1: (Buf191: array[0..329] of byte;
Val8: byte); 2: (Buf192: array[0..303] of byte; Addr2: pointer); 3: (Buf193: array[0..209] of byte; Num9: word) end;
  PFields16=^TFields16;
  TFields17=record case byte of 0: (Buf190: array[0..329] of byte; Val8: byte); 1: (Buf191: array[0..303] of byte;
Addr2: pointer); 2: (Buf192: array[0..213] of byte; Num8: word); 3: (Buf193: array[0..303] of byte; Total12: longint); 4:
  (
  Buf194: array[0..209] of byte; Num9: word); 5: (Buf195: array[0..217] of byte; Num10: word) end;
  PFields17=^TFields17;
  TFields18=record case byte of 0: (Buf190: array[0..329] of byte; Val8: byte); 1: (Buf191: array[0..303] of byte;
Addr2: pointer) end; PFields18=^TFields18;
  TFields19=record case byte of 0: (Buf190: array[0..217] of byte; Num10: word); 1: (Buf191: array[0..329] of byte;
Val8: byte); 2: (Buf192: array[0..303] of byte; Addr2: pointer) end; PFields19=^TFields19;
  TFields20=record case byte of 0: (Buf201: array[0..209] of byte; Num11: word) end; PFields20=^TFields20;
  TFields21=record case byte of 0: (Buf190: array[0..327] of byte; Num12: word); 1: (Buf191: array[0..299] of byte;
Num13: word); 2: (Buf192: array[0..209] of byte; Num9: word); 3: (Buf193: array[0..327] of byte; Idx: integer) end;
  PFields21=^TFields21;
  TFields22=record case byte of 0: (Buf190: array[0..219] of byte; Temp7: string); 1: (Buf191: array[0..213] of byte;
Num8: word) end; PFields22=^TFields22;
  TFields23=record case byte of 0: (Buf190: array[0..327] of byte; Num12: word); 1: (Buf191: array[0..213] of byte;
Num8: word); 2: (Buf192: array[0..303] of byte; Addr2: pointer); 3: (Buf193: array[0..217] of byte; Num10: word); 4: (
  Buf194: array[0..209] of byte; Num9: word) end; PFields23=^TFields23;
  TFields24=record case byte of 0: (Buf190: array[0..211] of byte; Num14: word); 1: (Buf191: array[0..209] of byte;
Num9: word); 2: (Buf192: array[0..327] of byte; Num12: word); 3: (Buf193: array[0..213] of byte; Num8: word); 4: (
  Buf194: array[0..215] of byte; Num15: word); 5: (Buf195: array[0..217] of byte; Num10: word); 6: (Buf196: array[0..217]
  of byte;
Val10: byte); 7: (Buf197: array[0..323] of byte; Addr3: pointer); 8: (Buf198: array[0..303] of byte; Addr2: pointer) end;
  PFields24=^TFields24;
  TFields25=record case byte of 0: (Buf190: array[0..327] of byte; Num12: word); 1: (Buf191: array[0..213] of byte;
Num8: word); 2: (Buf192: array[0..303] of byte; Addr2: pointer); 3: (Buf193: array[0..217] of byte; Num10: word); 4: (
  Buf194: array[0..209] of byte; Num9: word) end; PFields25=^TFields25;
  TFields26=record case byte of 0: (Buf190: array[0..211] of byte; Num14: word); 1: (Buf191: array[0..209] of byte;
Num9: word); 2: (Buf192: array[0..327] of byte; Num12: word); 3: (Buf193: array[0..213] of byte; Num8: word); 4: (
  Buf194: array[0..215] of byte; Num15: word); 5: (Buf195: array[0..217] of byte; Num10: word); 6: (Buf196: array[0..217]
  of byte;
Val10: byte); 7: (Buf197: array[0..323] of byte; Addr3: pointer); 8: (Buf198: array[0..303] of byte; Addr2: pointer) end;
  PFields26=^TFields26;
  TFields27=record case byte of 0: (Buf190: array[0..127] of byte; Temp: TStr79); 1: (Buf191: array[0..219] of byte;
Temp8: TStr79); 2: (Buf192: array[0..213] of byte; Num8: word); 3: (Buf193: array[0..211] of byte; Num14: word); 4: (
  Buf194: array[0..299] of byte; Num13: word) end; PFields27=^TFields27;
  TFields28=record case byte of 0: (Buf201: array[0..213] of byte; Num16: word); 1: (Buf202: array[0..215] of byte;
Num17: word) end; PFields28=^TFields28;
  TDataFields6=record case byte of 0: (z: array[1..16] of byte); 1: (p: array[1..4] of byte; v: word) end;
var
  PclResetText: string absolute PclReset;
  PclHighResText: string absolute PclHighRes;
  PclLowResText: string absolute PclLowRes;
  PclRasterOnText: string absolute PclRasterOn;
  PclRasterOffText: string absolute PclRasterOff;
  PclDataText: string absolute PclData;
  PclWidthText: string absolute PclWidth;
  PclRunLengthText: string absolute PclRunLength;
  PclDeltaText: string absolute PclDelta;
  PclSkipText: string absolute PclSkip;
  PclMoveText: string absolute PclMove;
  PclRowsText: string absolute PclRows;
  PclMarginText: string absolute PclMargin;
  PclWideLineText: string absolute PclWideLine;
  PclShortLineText: string absolute PclShortLine;
  EpsonResetText: string absolute EpsonReset;
  FormFeedText: string absolute FormFeed;
  FaxModeBitsBuffer: array[0..1] of array[0..1] of byte absolute FaxModeBits;
  FaxPAddrValue: byte absolute FaxPAddr;
  FaxPAddrCount: longint absolute FaxPAddr;
  FaxPFlagCount: longint absolute FaxPFlag;
  FaxPFlagPtr: pointer absolute FaxPFlag;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Run fax print. }
procedure RunFaxPrint(var Arg; Arg2: word);
begin
  asm
    xor ax,ax
    les di,Arg
    cld
    mov cx,Arg2
    shr cx,1
    rep stosw
    adc cx,cx
    rep stosb
  end;
end;
{ Run fax print. }
procedure RunFaxPrint2(var Arg; var Arg2; Arg3: word);
begin
  asm
    push ds
    mov cx,Arg3
    lds si,Arg
    les di,Arg2
    cld
    shr cx,1
    rep movsw
    adc cx,cx
    rep movsb
    pop ds
  end;
end;
{ Run fax print. }
function RunFaxPrint3(var Arg; Arg2: word): word; assembler;
asm
    mov cx,Arg2
    jcxz @StepB
    les di,Arg
    add di,cx
    dec di
    std
    xor al,al
    repe scasb
    cld
    jne @AdvanceA
    mov cx,$FFFF
  @AdvanceA: inc cx
  @StepB: mov ax,cx
end;
{ Check the DOS return code. }
procedure RunFaxPrint4(var Arg; Arg2: byte);
begin
  asm
    les di,Arg
    mov bx,word ptr es:[di]
    mov ax,$4400
    int $21
    jb @StepB
    xor ax,ax
    test dl,$80
    je @StepB
    and dx,$AF
    or dl,$20
    cmp Arg2,0
    jne @StepA
    and dl,$DF
  @StepA: mov ax,$4401
    int $21
    jb @StepB
    xor ax,ax
  @StepB: mov DosStatus,ax
  end;
end;
{ Convert the number to text. }
function FaxPrintFormatNumber(Arg: longint): string;
var
  Buf204: array[1..256] of byte;
  Temp9: string absolute Buf204;
begin
  str(Arg, Temp9);
  FaxPrintFormatNumber := Temp9;
end;
{ Run fax print. }
procedure RunFaxPrint5(var Arg; Arg2: word; var Arg3; var Arg4);
begin
  asm
    push ds
    lds si,Arg
    mov ax,Arg2
    les di,Arg3
    push di
    cld
    xor dx,dx
    mov cx,3
    div cx
    mov cx,ax
    cmp cx,$200
    jbe @SaveA
    mov cx,$200
  @SaveA: push cx
    lodsw
    xchg al,ah
    mov bx,ax
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl cx,1
    shl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    or cx,dx
    xchg cl,ch
    mov word ptr es:[di],cx
    inc di
    inc di
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl cx,1
    shl ax,1
    rcl cx,1
    shl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl dx,1
    shl bx,1
    rcl dx,1
    lodsb
    mov bl,al
    shl al,1
    rcl cx,1
    shl al,1
    rcl cx,1
    shl cx,1
    shl al,1
    rcl cx,1
    shl al,1
    rcl cx,1
    shl al,1
    rcl cx,1
    shl cx,1
    shl al,1
    rcl cx,1
    shl al,1
    rcl cx,1
    shl al,1
    rcl cx,1
    shl cx,1
    shl bl,1
    rcl dx,1
    shl bl,1
    rcl dx,1
    shl dx,1
    shl bl,1
    rcl dx,1
    shl bl,1
    rcl dx,1
    shl bl,1
    rcl dx,1
    shl dx,1
    shl bl,1
    rcl dx,1
    shl bl,1
    rcl dx,1
    shl bl,1
    rcl dx,1
    or cx,dx
    xchg cl,ch
    mov word ptr es:[di],cx
    inc di
    inc di
    pop cx
    dec cx
    jcxz @RestoreB
    jmp @SaveA
  @RestoreB: pop bx
    sub di,bx
    mov bx,di
    les di,Arg4
    mov word ptr es:[di],bx
    pop ds
  end;
end;
{ Check the result of the port operation. }
procedure FaxPrintSetStatus(var Arg);
label Branch;
begin
  SetPortStatus(0);
  if TryGetMem(Arg, 332)=0 then begin
    SetPortStatus(8);
  end else begin
    RunFaxPrint(pointer(Arg)^, 332);
    with PFields(pointer(Arg))^ do begin
      Temp := 'PRN';
      Num6 := FaxPNum;
      if TryGetMem(Val, 2048)<>0 then begin
        RunFaxPrint(Addr^, 2048);
        if TryGetMem(Val2, 9216)=0 then begin
          goto Branch;
        end;
        RunFaxPrint(Addr2^, 9216);
        if TryGetMem(Val3, 2048)=0 then begin
          goto Branch;
        end;
        RunFaxPrint(Addr3^, 2048);
        Total8 := 0;
        Total9 := 0;
        Total10 := 0;
        exit;
      end;
    end;
    Branch: ;
    SetPortStatus(8);
    with PFields2(pointer(Arg))^ do begin
      ReleaseMem(Val4, 2048);
      ReleaseMem(Val5, 9216);
      ReleaseMem(Val6, 2048);
    end;
    ReleaseMem(Arg, 332);
  end;
end;
{ Free fax print. }
procedure FreeFaxPrint(var Arg);
begin
  with PFields3(pointer(Arg))^ do begin
    ReleaseMem(Val3, 2048);
    ReleaseMem(Val2, 9216);
    ReleaseMem(Val, 2048);
  end;
  ReleaseMem(Arg, 332);
end;
{ Set fax print. }
procedure SetFaxPrint(var Arg; Arg2: word);
begin
  with PFields4(pointer(Arg))^ do begin
    Num6 := ((not FaxPNum2) and Arg2) or Num6;
  end;
end;
{ Set fax print. }
procedure SetFaxPrint2(var Arg; Arg2: word);
begin
  with PFields5(pointer(Arg))^ do begin
    Num6 := (not ((not FaxPNum2) and Arg2)) and Num6;
  end;
end;
{ Get fax print. }
function GetFaxPrint(var Arg; Arg2: word): byte;
var
  Arg8: array[1..4] of byte;
begin
  GetFaxPrint := byte(((PField2(longint(Arg))^.v) and Arg2)=Arg2);
end;
{ Set fax print. }
procedure SetFaxPrint3(var Arg; Arg2: pointer);
begin
  PField3(longint(Arg))^.v := longint(Arg2);
end;
{ Set fax print. }
procedure SetFaxPrint4(var Arg; Arg2: pointer);
begin
  PField4(longint(Arg))^.v := longint(Arg2);
end;
{ Set fax print. }
procedure SetFaxPrint5(var Arg; Arg2: pointer);
begin
  PField5(longint(Arg))^.v := longint(Arg2);
end;
{ Check the result of the port operation. }
function FaxPrintSetStatus2(Arg: word): byte;
begin
  with PFields6(FaxPAddr)^ do begin
    if Total9<>0 then begin
      FaxPrintSetStatus2 := Temp2(Arg);
    end else begin
      FaxPrintSetStatus2 := 0;
    end;
  end;
  SetPortStatus(0);
end;
{ Check the result of the port operation. }
function FaxPrintSetStatus3(Arg: word; Arg2: word): byte;
begin
  with PFields7(FaxPAddr)^ do begin
    if Total8<>0 then begin
      FaxPrintSetStatus3 := Temp3(Arg, Arg2);
    end else begin
      FaxPrintSetStatus3 := 0;
    end;
  end;
  SetPortStatus(0);
end;
{ Check the result of the port operation. }
function FaxPrintSetStatus4(Arg: word; Arg2: word): byte;
begin
  with PFields8(FaxPAddr)^ do begin
    if Total10<>0 then begin
      FaxPrintSetStatus4 := Temp4(Arg, Arg2);
    end else begin
      FaxPrintSetStatus4 := 0;
    end;
  end;
  SetPortStatus(0);
end;
{ Run fax print. }
procedure RunFaxPrint6(var Arg; Arg2: byte);
begin
  if Arg2<>0 then begin
    SetFaxPrint(Arg, 1);
  end else begin
    SetFaxPrint2(Arg, 1);
  end;
end;
{ Run fax print. }
procedure RunFaxPrint7(var Arg; Arg2: byte);
begin
  if Arg2<>0 then begin
    SetFaxPrint(Arg, 2);
  end else begin
    SetFaxPrint2(Arg, 2);
  end;
end;
{ Run fax print. }
procedure RunFaxPrint8(var Arg; Arg2: byte);
begin
  if Arg2<>0 then begin
    SetFaxPrint(Arg, 4);
  end else begin
    SetFaxPrint2(Arg, 4);
  end;
end;
{ Run fax print. }
procedure RunFaxPrint9(var Arg; Arg2: byte);
begin
  if Arg2<>0 then begin
    SetFaxPrint(Arg, 8);
  end else begin
    SetFaxPrint2(Arg, 8);
  end;
end;
{ Check the result of the port operation. }
procedure FaxPrintAssignFile;
begin
  with PFields9(FaxPAddr)^ do begin
    assign(Temp5, Temp6);
    rewrite(Temp5, 1);
    SetPortStatus(ioresult);
    if PortStatus<>0 then begin
      exit;
    end;
    RunFaxPrint4(Val7, 1);
    Num7 := 0;
  end;
end;
{ Write the buffered data. }
procedure FaxPrintWriteBlock;
begin
  with PFields10(FaxPAddr)^ do begin
    blockwrite(Temp5, Addr^, Num7);
    SetPortStatus(ioresult);
    Num7 := 0;
    if FaxPrintSetStatus2(Num7)<>0 then begin
      SetPortStatus(2926);
    end;
  end;
end;
{ Check the file operation. }
procedure FaxPrintCloseFile;
begin
  with PFields11(FaxPAddr)^ do begin
    if Num7>0 then begin
      FaxPrintWriteBlock;
    end;
    close(Temp5);
  end;
  if ioresult<>0 then begin
  end;
end;
{ Poll fax print. }
procedure PollFaxPrint(var Arg; Arg2: word);
var
  Buf205: array[1..2] of byte;
  Num18: word absolute Buf205;
  Buf206: array[1..2] of byte;
  Num19: word absolute Buf206;
begin
  with PFields12(FaxPAddr)^ do begin
    Num19 := 0;
    repeat
      if Arg2>2048 then begin
        Num18 := 2048;
      end else begin
        Num18 := Arg2;
      end;
      if (Num7 + Num18)>2048 then begin
        FaxPrintWriteBlock;
      end;
      RunFaxPrint2(TOctetAt0(Arg)[Num19], POctetAt02(Total11)^[Num7], Num18);
      inc(Num7, Num18);
      inc(Num19, Num18);
      dec(Arg2, Num18);
    until Arg2=0;
  end;
end;
{ Run fax print. }
procedure RunFaxPrint10(Arg: string);
begin
  PollFaxPrint(TOctetView6(Arg).v, TOctetView5(Arg).v);
end;
{ Get fax print page. }
function GetFaxPrintPage: string;
var
  Buf207: array[1..102] of byte;
  Temp10: TStr100 absolute Buf207;
begin
  with PFields13(FaxPAddr)^ do begin
    Temp10 := 'Filename: '+UpperText(StrCaseCopyText3(Temp7))+' Printed: '+GetApFax4+'  '+GetApFax3+
'                     Page '+FaxPrintFormatNumber(Num8);
  end;
  GetFaxPrintPage := #13#10+Temp10;
end;
{ Set fax print. }
procedure SetFaxPrint6(var Arg; Arg2: word; Arg3: byte);
var
  Val11: byte;
  Val12: byte absolute Val11;
  Buf205: byte;
  Val13: byte absolute Buf205;
begin
  if Arg2>1920 then begin
    Arg2 := 1920;
  end;
  Arg2 := RunFaxPrint3(Arg, Arg2);
  if Arg2>0 then begin
    Val12 := Arg2 and 255;
    Val13 := Arg2 shr 8;
    RunFaxPrint10(#27'Z'+chr(Val12)+chr(Val13));
    PollFaxPrint(Arg, Arg2);
    RunFaxPrint(Arg, 1920);
  end;
  RunFaxPrint10(#27'J'+chr(Arg3)+#13);
end;
{ Initialise the work area. }
procedure FaxPrintClearBuffer;
begin
  with PFields14(FaxPAddr)^ do begin
    if Val8<7 then begin
      SetFaxPrint6(Addr2^, 1920, 24);
    end;
    RunFaxPrint10(EpsonResetText);
    inc(Num8);
    if GetFaxPrint(FaxPAddrValue, 2)<>0 then begin
      RunFaxPrint10(GetFaxPrintPage);
      RunFaxPrint10(#13#10);
      fillchar(Addr2^, 1920, 128);
      SetFaxPrint6(Addr2^, 1920, 8);
    end;
    Val8 := 7;
    Val9 := 0;
    Num9 := 0;
  end;
end;
{ Run fax print. }
procedure RunFaxPrint11;
begin
  FaxPrintAssignFile;
  FaxPrintClearBuffer;
end;
{ Run fax print. }
procedure RunFaxPrint12;
begin
  with PFields15(FaxPAddr)^ do begin
    if Val8<7 then begin
      SetFaxPrint6(Addr2^, 1920, 24);
    end;
  end;
  RunFaxPrint10(FormFeedText);
  FaxPrintCloseFile;
end;
{ Check the result of the port operation. }
function FaxPrintSetStatus5(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: TByteArray16): byte;
var
  Val14: byte;
  Val15: byte absolute Val14;
  Temp11: shortint absolute Val14;
begin
  SetPortStatus(0);
  if Arg5=0 then begin
    FaxPrintSetStatus5 := 0;
  end else begin
    if Arg5>240 then begin
      Arg5 := 240;
    end;
    asm
      push ds
      les di,FaxPAddrCount
      mov ch,byte ptr es:[di+$14A]
      les di,dword ptr es:[di+$130]
      lds si,dword ptr Arg4
      mov dx,si
      add dx,Arg5
      jmp @StepD
    @StepA: mov ah,byte ptr [si]
    @StepB: mov al,ah
      shr al,cl
      and al,1
      xchg ch,cl
      shl al,cl
      xchg ch,cl
      or byte ptr es:[di],al
      inc di
      or cl,cl
      je @AdvanceC
      dec cl
      jmp @StepB
    @AdvanceC: inc si
    @StepD: mov cl,7
      cmp si,dx
      jb @StepA
      pop ds
    end;
    with PFields16(FaxPAddr)^ do begin
      Val15 := GetFaxPrint(FaxPAddrValue, 1);
      if (FaxModeBitsBuffer[shortint(byte(((TDataFields6(Arg6).v) and 1)<>0))][Temp11])<=Val9 then begin
        Val9 := 0;
        if Val8=0 then begin
          Val8 := 7;
          SetFaxPrint6(Addr2^, 1920, 24);
          if PortStatus<>0 then begin
            FaxPrintSetStatus5 := 1;
            exit;
          end;
        end else begin
          dec(Val8);
        end;
      end else begin
        inc(Val9);
      end;
      inc(Num9);
      if FaxPrintSetStatus3(Num9, Arg5)<>0 then begin
        FaxPrintSetStatus5 := 1;
      end else begin
        FaxPrintSetStatus5 := 0;
      end;
    end;
  end;
end;
{ Set fax print. }
procedure SetFaxPrint7(var Arg; Arg2: word; Arg3: byte);
var
  Val11: byte;
  Val12: byte absolute Val11;
  Buf205: byte;
  Val13: byte absolute Buf205;
  Buf206: array[1..2] of byte;
  Num19: word absolute Buf206;
begin
  Arg2 := RunFaxPrint3(Arg, Arg2);
  Num19 := Arg2 mod 3;
  if Num19<>0 then begin
    inc(Arg2, 3 - Num19);
  end;
  if Arg2>0 then begin
    Num19 := Arg2 div 3;
    Val12 := Num19 and 255;
    Val13 := Num19 shr 8;
    RunFaxPrint10(#27'*('+chr(Val12)+chr(Val13));
    PollFaxPrint(Arg, Arg2);
    RunFaxPrint(Arg, 9216);
  end;
  RunFaxPrint10(#27'J'+chr(Arg3)+#13);
end;
{ Process fax print. }
procedure ProcessFaxPrint;
var
  Buf205: array[1..2] of byte;
  Num18: word absolute Buf205;
begin
  with PFields17(FaxPAddr)^ do begin
    if Val8<23 then begin
      SetFaxPrint7(Addr2^, 9216, 24);
    end;
    RunFaxPrint10(EpsonResetText);
    inc(Num8);
    if GetFaxPrint(FaxPAddrValue, 2)<>0 then begin
      RunFaxPrint10(GetFaxPrintPage);
      RunFaxPrint10(#13#10);
      RunFaxPrint(Addr2^, 9216);
      for Num18 := 0 to 3071 do begin
        PField(Total12)^[Num18].v := 128;
      end;
      SetFaxPrint7(Addr2^, 9216, 8);
    end;
    Val8 := 23;
    Num9 := 0;
    Num10 := 0;
  end;
end;
{ Run fax print. }
procedure RunFaxPrint13;
begin
  FaxPrintAssignFile;
  ProcessFaxPrint;
end;
{ Run fax print. }
procedure RunFaxPrint14;
begin
  with PFields18(FaxPAddr)^ do begin
    if Val8<23 then begin
      SetFaxPrint7(Addr2^, 9216, 24);
    end;
  end;
  RunFaxPrint10(FormFeedText);
  FaxPrintCloseFile;
end;
{ Check the result of the port operation. }
function FaxPrintSetStatus6(Arg: word; Arg2: word; var Arg3; Arg4: word; Arg5: TByteArray16): byte;
var
  Buf208: array[1..2] of byte;
  Val16: byte absolute Buf208;
  Num20: word absolute Buf208;
  Buf209: array[1..2] of byte;
  Num21: word absolute Buf209;
  Buf210: array[1..2] of byte;
  Num22: word absolute Buf210;
  Val17: byte;
  Val18: byte absolute Val17;
  Buf211: byte;
  Val19: byte absolute Buf211;
begin
  SetPortStatus(0);
  if Arg4=0 then begin
    FaxPrintSetStatus6 := 0;
  end else begin
    Val18 := GetFaxPrint(FaxPAddrValue, 1);
    Val19 := byte(((TDataFields6(Arg5).v) and 1)<>0);
    inc(PField9(FaxPAddrCount)^.v);
    if (Val18<>0) and (Arg4>=3) then begin
      RunFaxPrint5(Arg3, Arg4, PField6(FaxPAddrCount)^.v^, Val16);
    end else begin
      RunFaxPrint2(Arg3, PField6(FaxPAddrCount)^.v^, Arg4);
      Num20 := Arg4;
    end;
    if (Val18<>0) and (Val19=0) and (odd(PField8(FaxPAddrCount)^.v)) then begin
      Num21 := 2;
    end else begin
      Num21 := 1;
    end;
    if Num20>384 then begin
      Num20 := 384;
    end;
    for Num22 := 1 to Num21 do begin
      asm
        push ds
        les di,FaxPAddrCount
        mov ch,byte ptr es:[di+$14A]
        lds si,dword ptr es:[di+$144]
        les di,dword ptr es:[di+$130]
        mov al,ch
        and ch,7
        neg al
        add al,$17
        xor ah,ah
        shr ax,1
        shr ax,1
        shr ax,1
        add di,ax
        mov dx,si
        add dx,Num20
        jmp @StepD
      @StepA: mov ah,byte ptr [si]
      @StepB: mov al,ah
        shr al,cl
        and al,1
        xchg ch,cl
        shl al,cl
        xchg ch,cl
        or byte ptr es:[di],al
        add di,3
        or cl,cl
        je @AdvanceC
        dec cl
        jmp @StepB
      @AdvanceC: inc si
      @StepD: mov cl,7
        cmp si,dx
        jb @StepA
        pop ds
      end;
      with PFields19(FaxPAddr)^ do begin
        if (Val19<>0) and ((Num10 and 3)=0) then begin
          continue;
        end;
        if Val8=0 then begin
          Val8 := 23;
          SetFaxPrint7(Addr2^, 9216, 24);
          if PortStatus<>0 then begin
            FaxPrintSetStatus6 := 1;
            exit;
          end;
        end else begin
          dec(Val8);
        end;
      end;
    end;
    with PFields20(FaxPAddr)^ do begin
      inc(Num11);
      if FaxPrintSetStatus3(Num11, Arg4)<>0 then begin
        FaxPrintSetStatus6 := 1;
      end else begin
        FaxPrintSetStatus6 := 0;
      end;
    end;
  end;
end;
{ Run fax print. }
procedure RunFaxPrint15(var Arg; Arg2: word; var Arg3; var Arg4);
begin
  asm
    push ds
    mov ax,Arg2
    or ax,ax
    jne @StepA
    xor di,di
    jmp @StepK
  @StepA: les di,Arg3
    mov dx,di
    mov bx,di
    mov byte ptr es:[bx],0
    lds si,Arg
    cmp ax,1
    ja @StepB
    mov al,byte ptr [si]
    mov byte ptr es:[bx+1],al
    mov di,2
    jmp @StepK
  @StepB: cld
    mov cx,si
    add cx,ax
    mov ax,word ptr [si]
    cmp ah,al
    je @CountDownC
    inc di
    mov byte ptr es:[di],al
    inc di
    inc si
  @CountDownC: dec si
  @AdvanceD: inc si
    cmp si,cx
    jae @RestoreJ
    mov ax,word ptr [si]
    cmp ah,al
    jne @CompareG
    mov bx,di
    mov byte ptr es:[bx],0
    mov byte ptr es:[bx+1],al
  @AdvanceE: inc si
    cmp si,cx
    jae @CountDownF
    cmp byte ptr [si],al
    jne @CountDownF
    cmp byte ptr es:[bx],$81
    je @CountDownF
    dec byte ptr es:[bx]
    jmp @AdvanceE
  @CountDownF: dec si
    inc di
    inc di
    jmp @AdvanceD
  @CompareG: cmp byte ptr es:[bx],$7F
    jb @AdvanceH
    mov bx,di
    mov byte ptr es:[bx],0
    inc di
    jmp @StepI
  @AdvanceH: inc byte ptr es:[bx]
  @StepI: stosb
    jmp @AdvanceD
  @RestoreJ: pop ds
    sub di,dx
  @StepK: les si,Arg4
    mov word ptr es:[si],di
  end;
end;
{ Run fax print. }
procedure RunFaxPrint16(var Arg; Arg2: word; var Arg3; var Arg4);
begin
  asm
    push ds
    lds si,Arg
    les di,Arg3
    mov cx,Arg2
    shr cx,1
    cmp cx,$800
    jbe @SaveA
    mov cx,$800
  @SaveA: push cx
    cld
  @StepB: lodsw
    xchg al,ah
    shr ax,1
    rcr bx,1
    shr ax,1
    rcr dx,1
    shr ax,1
    rcr bx,1
    shr ax,1
    rcr dx,1
    shr ax,1
    rcr bx,1
    shr ax,1
    rcr dx,1
    shr ax,1
    rcr bx,1
    shr ax,1
    rcr dx,1
    shr ax,1
    rcr bx,1
    shr ax,1
    rcr dx,1
    shr ax,1
    rcr bx,1
    shr ax,1
    rcr dx,1
    shr ax,1
    rcr bx,1
    shr ax,1
    rcr dx,1
    shr ax,1
    rcr bx,1
    shr ax,1
    rcr dx,1
    or bx,dx
    mov byte ptr es:[di],bh
    inc di
    loop @StepB
    pop cx
    les di,Arg4
    mov word ptr es:[di],cx
    pop ds
  end;
end;
{ Run fax print. }
procedure RunFaxPrint17(var Arg; Arg2: word; var Arg3; var Arg4);
begin
  asm
    push ds
    lds si,Arg
    les di,Arg3
    push di
    cld
    mov ax,Arg2
    xor dx,dx
    mov cx,3
    div cx
    mov cx,ax
    cmp cx,$400
    jbe @TestBitsA
    mov cx,$400
  @TestBitsA: or cx,cx
    jne @NextCharB
    jmp @RestoreC
  @NextCharB: lodsb
    shl al,1
    rcl bx,1
    shl al,1
    rcl dl,1
    shl al,1
    rcl dh,1
    or dl,dh
    shr dl,1
    rcl bx,1
    shl al,1
    rcl bx,1
    shl al,1
    rcl dl,1
    shl al,1
    rcl dh,1
    or dl,dh
    shr dl,1
    rcl bx,1
    shl al,1
    rcl bx,1
    shl al,1
    rcl dl,1
    lodsb
    shl al,1
    rcl dh,1
    or dl,dh
    shr dl,1
    rcl bx,1
    shl al,1
    rcl bx,1
    shl al,1
    rcl dl,1
    shl al,1
    rcl dh,1
    or dl,dh
    shr dl,1
    rcl bx,1
    shl al,1
    rcl bx,1
    shl al,1
    rcl dl,1
    shl al,1
    rcl dh,1
    or dl,dh
    shr dl,1
    rcl bx,1
    shl al,1
    rcl bx,1
    lodsb
    shl al,1
    rcl dl,1
    shl al,1
    rcl dh,1
    or dl,dh
    shr dl,1
    rcl bx,1
    shl al,1
    rcl bx,1
    shl al,1
    rcl dl,1
    shl al,1
    rcl dh,1
    or dl,dh
    shr dl,1
    rcl bx,1
    shl al,1
    rcl bx,1
    shl al,1
    rcl dl,1
    shl al,1
    rcl dh,1
    or dl,dh
    shr dl,1
    rcl bx,1
    mov ax,bx
    xchg ah,al
    stosw
    dec cx
    jcxz @RestoreC
    jmp @NextCharB
  @RestoreC: pop bx
    sub di,bx
    les si,Arg4
    mov word ptr es:[si],di
    pop ds
  end;
end;
{ Process fax print. }
procedure ProcessFaxPrint2(var Arg; Arg2: word);
var
  Buf212: array[1..20] of byte;
  Val20: byte;
  Val21: byte absolute Val20;
  Buf209: byte;
  Val22: byte absolute Buf209;
  Temp12: TStr21 absolute Buf209;
  Buf210: array[1..2] of byte;
  Idx2: integer absolute Buf210;
begin
  with PFields21(FaxPAddr)^ do begin
    if Num12>0 then begin
      if (GetFaxPrint(FaxPAddrValue, 8)<>0) and (Num12>Num13) then begin
        dec(Num9, Num12 - Num13);
        Num12 := Num13;
      end;
      if GetFaxPrint(FaxPAddrValue, 4)<>0 then begin
        Temp12 := PclMoveText+FaxPrintFormatNumber(Num12)+PclRowsText;
        PollFaxPrint(Val21, Val22);
      end else begin
        Temp12 := PclDataText+'0'+PclWidthText;
        for Idx2 := 1 to Idx do begin
          PollFaxPrint(Val21, Val22);
        end;
      end;
      Num12 := 0;
    end;
  end;
  PollFaxPrint(Arg, Arg2);
end;
{ Run fax print. }
procedure RunFaxPrint18(Arg: string);
begin
  ProcessFaxPrint2(TOctetView6(Arg).v, TOctetView5(Arg).v);
end;
{ Get fax print page. }
function GetFaxPrintPage2: string;
var
  Buf207: array[1..102] of byte;
  Temp10: TStr100 absolute Buf207;
begin
  with PFields22(FaxPAddr)^ do begin
    Temp10 := 'Filename: '+UpperText(StrCaseCopyText3(Temp7))+' Printed: '+GetApFax4+'  '+GetApFax3+
'                     Page '+FaxPrintFormatNumber(Num8);
  end;
  if GetFaxPrint(FaxPAddrValue, 4)=0 then begin
    Temp10 := #13#10+Temp10;
  end;
  GetFaxPrintPage2 := Temp10;
end;
{ Initialise the work area. }
procedure FaxPrintClearBuffer2;
begin
  with PFields23(FaxPAddr)^ do begin
    Num12 := 0;
    RunFaxPrint18(PclResetText);
    RunFaxPrint18(PclMarginText+PclLowResText);
    inc(Num8);
    if GetFaxPrint(FaxPAddrValue, 2)<>0 then begin
      RunFaxPrint18(GetFaxPrintPage2);
      RunFaxPrint18(PclRasterOnText);
      inc(Num12, 7);
    end else begin
      RunFaxPrint18(PclRasterOnText);
    end;
    if GetFaxPrint(FaxPAddrValue, 4)<>0 then begin
      RunFaxPrint18(PclRunLengthText);
      if GetFaxPrint(FaxPAddrValue, 2)<>0 then begin
        RunFaxPrint18(PclShortLineText);
      end;
    end else begin
      if GetFaxPrint(FaxPAddrValue, 2)<>0 then begin
        fillchar(Addr2^, 150, 255);
        RunFaxPrint18(#27'*b150W');
        ProcessFaxPrint2(Addr2^, 150);
      end;
    end;
    Num10 := 0;
    Num9 := 0;
  end;
end;
{ Run fax print. }
procedure RunFaxPrint19;
begin
  FaxPrintAssignFile;
  FaxPrintClearBuffer2;
end;
{ Run fax print. }
procedure RunFaxPrint20;
begin
  RunFaxPrint18(PclRasterOffText+PclResetText);
  FaxPrintCloseFile;
end;
{ Check the result of the port operation. }
function FaxPrintSetStatus7(Arg: word; Arg2: word; var Arg3; Arg4: word; Arg5: TByteArray16): byte;
var
  Buf208: array[1..2] of byte;
  Val16: byte absolute Buf208;
  Num20: word absolute Buf208;
  Buf209: array[1..2] of byte;
  Num21: word absolute Buf209;
  Buf210: array[1..2] of byte;
  Val23: byte absolute Buf210;
  Num22: word absolute Buf210;
  Buf213: array[1..26] of byte;
  Temp13: TStr25 absolute Buf213;
  Buf214: array[1..4] of byte;
  Total13: longint absolute Buf214;
begin
  SetPortStatus(0);
  FaxPrintSetStatus7 := 0;
  while Arg4<3 do begin
    TOctetAt0(Arg3)[Arg4] := 0;
    inc(Arg4);
  end;
  with PFields24(FaxPAddr)^ do begin
    if (Num14 - 30)<=Num9 then begin
      Total13 := longint(Num9) - Num12;
      if (Num14<=Total13) and (RunFaxPrint3(Arg3, Arg4)>0) then begin
        FaxPrintClearBuffer2;
        if FaxPrintSetStatus4(Num8, Num15)<>0 then begin
          FaxPrintSetStatus7 := 1;
          exit;
        end;
      end;
    end;
    Num21 := 0;
    inc(Num10);
    if ((TDataFields6(Arg5).v) and 1)<>0 then begin
      if (Num10 and 3)=0 then begin
        exit;
      end;
    end else begin
      if odd(Val10) then begin
        inc(Num21);
      end;
    end;
    if RunFaxPrint3(Arg3, Arg4)=0 then begin
      inc(Num12, Num21 + 1);
      inc(Num9, Num21 + 1);
    end else begin
      if GetFaxPrint(FaxPAddrValue, 1)<>0 then begin
        RunFaxPrint17(Arg3, Arg4, Addr3^, Val16);
      end else begin
        RunFaxPrint16(Arg3, Arg4, Addr3^, Val16);
      end;
      if GetFaxPrint(FaxPAddrValue, 4)<>0 then begin
        RunFaxPrint15(Addr3^, Num20, Addr2^, Val23);
      end else begin
        RunFaxPrint2(Addr3^, Addr2^, Num20);
        Num22 := Num20;
      end;
      RunFaxPrint18(PclDataText);
      Temp13 := FaxPrintFormatNumber(Num22)+PclWidthText;
      RunFaxPrint18(Temp13);
      ProcessFaxPrint2(Addr2^, Num22);
      inc(Num9);
      if Num21>0 then begin
        if GetFaxPrint(FaxPAddrValue, 4)<>0 then begin
          RunFaxPrint18(PclDeltaText);
          RunFaxPrint18(PclSkipText);
        end else begin
          RunFaxPrint18(PclDataText);
          RunFaxPrint18(Temp13);
          ProcessFaxPrint2(Addr2^, Num22);
        end;
        inc(Num9);
        if GetFaxPrint(FaxPAddrValue, 4)<>0 then begin
          RunFaxPrint18(PclRunLengthText);
        end;
      end;
      if PortStatus<>0 then begin
        FaxPrintSetStatus7 := 1;
      end;
      if FaxPrintSetStatus3(Num9, Arg4)<>0 then begin
        FaxPrintSetStatus7 := 1;
      end;
    end;
  end;
end;
{ Initialise the work area. }
procedure FaxPrintClearBuffer3;
begin
  with PFields25(FaxPAddr)^ do begin
    Num12 := 0;
    RunFaxPrint18(PclResetText);
    RunFaxPrint18(PclMarginText+PclHighResText);
    inc(Num8);
    if GetFaxPrint(FaxPAddrValue, 2)<>0 then begin
      RunFaxPrint18(GetFaxPrintPage2);
      RunFaxPrint18(PclRasterOnText);
      inc(Num12, 14);
    end else begin
      RunFaxPrint18(PclRasterOnText);
    end;
    if GetFaxPrint(FaxPAddrValue, 4)<>0 then begin
      RunFaxPrint18(PclRunLengthText);
      if GetFaxPrint(FaxPAddrValue, 2)<>0 then begin
        RunFaxPrint18(PclWideLineText);
      end;
    end else begin
      if GetFaxPrint(FaxPAddrValue, 2)<>0 then begin
        fillchar(Addr2^, 300, 255);
        RunFaxPrint18(#27'*b300W');
        ProcessFaxPrint2(Addr2^, 300);
      end;
    end;
    Num10 := 0;
    Num9 := 0;
    Num12 := 0;
  end;
end;
{ Run fax print. }
procedure RunFaxPrint21;
begin
  FaxPrintAssignFile;
  FaxPrintClearBuffer3;
end;
{ Run fax print. }
procedure RunFaxPrint22;
begin
  RunFaxPrint20;
end;
{ Check the result of the port operation. }
function FaxPrintSetStatus8(Arg: word; Arg2: word; var Arg3; Arg4: word; Arg5: TByteArray16): byte;
var
  Buf208: array[1..2] of byte;
  Val16: byte absolute Buf208;
  Num20: word absolute Buf208;
  Buf209: array[1..2] of byte;
  Num21: word absolute Buf209;
  Buf210: array[1..2] of byte;
  Num22: word absolute Buf210;
  Buf211: array[1..2] of byte;
  Val19: byte absolute Buf211;
  Num23: word absolute Buf211;
  Buf215: array[1..26] of byte;
  Temp14: TStr25 absolute Buf215;
  Buf216: array[1..4] of byte;
  Total14: longint absolute Buf216;
begin
  SetPortStatus(0);
  FaxPrintSetStatus8 := 0;
  while Arg4<3 do begin
    TOctetAt0(Arg3)[Arg4] := 0;
    inc(Arg4);
  end;
  with PFields26(FaxPAddr)^ do begin
    if (Num14 - 60)<=Num9 then begin
      Total14 := longint(Num9) - Num12;
      if (Num14<=Total14) and (RunFaxPrint3(Arg3, Arg4)>0) then begin
        FaxPrintClearBuffer3;
        if FaxPrintSetStatus4(Num8, Num15)<>0 then begin
          FaxPrintSetStatus8 := 1;
          exit;
        end;
      end;
    end;
    inc(Num10);
    if ((TDataFields6(Arg5).v) and 1)<>0 then begin
      if odd(Val10) then begin
        Num22 := 0;
      end else begin
        Num22 := 1;
      end;
    end else begin
      Num22 := 2;
    end;
    if RunFaxPrint3(Arg3, Arg4)=0 then begin
      inc(Num12, Num22 + 1);
      inc(Num9, Num22 + 1);
    end else begin
      if GetFaxPrint(FaxPAddrValue, 1)<>0 then begin
        RunFaxPrint5(Arg3, Arg4, Addr3^, Val16);
      end else begin
        RunFaxPrint2(Arg3, Addr3^, Arg4);
        Num20 := Arg4;
      end;
      if GetFaxPrint(FaxPAddrValue, 4)<>0 then begin
        RunFaxPrint15(Addr3^, Num20, Addr2^, Val19);
      end else begin
        RunFaxPrint2(Addr3^, Addr2^, Num20);
        Num23 := Num20;
      end;
      RunFaxPrint18(PclDataText);
      Temp14 := FaxPrintFormatNumber(Num23)+PclWidthText;
      RunFaxPrint18(Temp14);
      ProcessFaxPrint2(Addr2^, Num23);
      inc(Num9);
      if Num22>0 then begin
        if GetFaxPrint(FaxPAddrValue, 4)<>0 then begin
          RunFaxPrint18(PclDeltaText);
          for Num21 := 1 to Num22 do begin
            RunFaxPrint18(PclSkipText);
            inc(Num9);
          end;
        end else begin
          for Num21 := 1 to Num22 do begin
            RunFaxPrint18(PclDataText);
            RunFaxPrint18(Temp14);
            ProcessFaxPrint2(Addr2^, Num23);
            inc(Num9);
          end;
        end;
        if GetFaxPrint(FaxPAddrValue, 4)<>0 then begin
          RunFaxPrint18(PclRunLengthText);
        end;
      end;
      if PortStatus<>0 then begin
        FaxPrintSetStatus8 := 1;
      end;
      if FaxPrintSetStatus3(Num9, Arg4)<>0 then begin
        FaxPrintSetStatus8 := 1;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure FaxPrintSetStatus9(Arg: longint; Arg2: byte; Arg3: TStr79; Arg4: TStr79);
var
  Buf217: array[1..2] of byte;
  Num24: word absolute Buf217;
  Buf218: array[1..32] of byte;
  Num25: word absolute Buf218;
  Buf219: array[1..32] of byte;
  Val24: byte absolute Buf219;
  Buf220: array[1..2] of byte;
  Num26: word absolute Buf220;
begin
  FaxPAddrCount := Arg;
  ApFaxSetStatus12(FaxPFlag);
  if PortStatus=0 then begin
    FaxPFlag2 := Arg2;
    with PFields27(FaxPAddr)^ do begin
      Temp := Arg3;
      Temp8 := Arg4;
      Num8 := 0;
      case FaxPFlag2 of
        0, 1: begin
          Num14 := 65535;
        end;
        2: begin
          Num14 := 1567;
          if GetFaxPrint(FaxPAddrValue, 4)=0 then begin
            dec(Num14, 50);
          end;
          Num13 := FaxPNum3 shr 1;
        end;
        3: begin
          Num14 := 3135;
          if GetFaxPrint(FaxPAddrValue, 4)=0 then begin
            dec(Num14, 100);
          end;
          Num13 := FaxPNum3;
        end;
      end;
    end;
    ApFaxReadBlock13(FaxPFlagCount, Arg4, Val24);
    if PortStatus=0 then begin
      case FaxPFlag2 of
        0: begin
          SetApFax13(FaxPFlagPtr, @FaxPrintSetStatus5);
        end;
        1: begin
          SetApFax13(FaxPFlagPtr, @FaxPrintSetStatus6);
        end;
        2: begin
          SetApFax13(FaxPFlagPtr, @FaxPrintSetStatus7);
        end;
        3: begin
          SetApFax13(FaxPFlagPtr, @FaxPrintSetStatus8);
        end;
      end;
      Num24 := 1;
      PField7(FaxPAddrCount)^.v := Num25;
      repeat
        case FaxPFlag2 of
          0: begin
            RunFaxPrint11;
          end;
          1: begin
            RunFaxPrint13;
          end;
          2: begin
            RunFaxPrint19;
          end;
          3: begin
            RunFaxPrint21;
          end;
        end;
        if PortStatus=0 then begin
          with PFields28(FaxPAddr)^ do begin
            if FaxPrintSetStatus4(Num16, Num17)<>0 then begin
              SetPortStatus(2926);
            end;
          end;
          RunApFax12(FaxPFlagPtr, Arg4, Num24);
          inc(Num24);
          Num26 := PortStatus;
          case FaxPFlag2 of
            0: begin
              RunFaxPrint12;
            end;
            1: begin
              RunFaxPrint14;
            end;
            2: begin
              RunFaxPrint20;
            end;
            3: begin
              RunFaxPrint22;
            end;
          end;
          SetPortStatus(Num26);
        end;
      until (Num24>(PField7(FaxPAddrCount)^.v)) or (PortStatus<>0);
    end;
    FreeApFax9(FaxPFlag);
  end;
end;
end.
