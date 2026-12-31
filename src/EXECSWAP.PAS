{ Swap to EMS, XMS or disk while the child runs. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O-,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ExecSwap;
interface
uses Imports;
procedure ExecSwapUpdateExecSwap12(Arg3: word);
procedure SetSwapMessages(Arg3: byte);
function EmsInstalled: boolean;
function EmsPageFrame: word;
function AllocEmsPages(Arg3: word): word;
procedure SwapAndExec(var Arg4; var Arg3);
procedure SetExecSwap2;
function ExecSwapFindText(Arg4: longint; Arg3: TStr79): boolean;
function ExecSwapCopyText(Arg5: string; Arg6: byte; Arg4: pointer; Arg3: TStr79): integer;
function RunExecSwap2(Arg7: string; Arg3: byte): integer;
procedure ExecSwapUpdateExecSwap11;
procedure SetExecSwap4;
implementation
{ Leave state unchanged; this entry has an empty body. }
procedure ExecSwapUpdateExecSwap12(Arg3: word);
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure SetSwapMessages(Arg3: byte);
begin end;
{ Leave state unchanged; this entry has an empty body. }
function EmsInstalled: boolean;
begin end;
{ Obtain the segment of the EMS page frame. }
function EmsPageFrame: word;
begin end;
{ Leave state unchanged; this entry has an empty body. }
function AllocEmsPages(Arg3: word): word;
begin end;
{ Save the parent and give its memory to DOS. }
procedure SwapAndExec(var Arg4; var Arg3);
begin end;
{ Leave state unchanged; this entry has an empty body. }
function LinearAddress(Arg7: longint; Arg8: longint): longint; near;
begin end;
procedure SetExecSwap(Arg8: word); near; forward;
function GetExecSwap(var Arg8): boolean; near; forward;
function RunExecSwap(Arg7: char; var Arg8): shortint; near; forward;
function GetExecSwap2(Arg8: byte): boolean; near; forward;
function GetExecSwap3(Arg8: longint): boolean; near; forward;

{ Update Temp2, Addr and call MsDos. }
procedure SetExecSwap(Arg8: word);
var
  Value: TByteArray4;
  Num: word;
  Temp: TByteArray6;  { temp }
  Addr: word;  { ofs result }
  Num2: word;
  Num3: word;
  Temp2: byte;  { temp2 }
  Value2: byte;

begin
  Temp2 := 62;
  Num3 := Arg8;
  MsDos(Value2);
  Temp2 := 67;
  Value2 := 1;
  Num2 := 0;
  Num := dseg;
  Addr := ofs(ExecArea29);
  MsDos(Value2);
  Temp2 := 65;
  MsDos(Value2);
end;


{ Update SwapToEms, SwapToXms, SwapToDisk and call ExecSwapUpdateExecSwap12. }
procedure SetExecSwap2;

begin
  if SwapToEms<>0 then begin                                          { Check the expanded memory option. }
    ExecSwapUpdateExecSwap12(ExecArea25);
    SwapToEms := 0;
  end else if SwapToXms<>0 then begin
    if not GetXmsDrv4(ExecArea25) then begin
      SwapToXms := 0;
    end;
  end else if SwapToDisk then begin
    SetExecSwap(ExecArea27);
    SwapToDisk := false;
  end;
end;


{ Call MsDos and compute the return value. }
function GetExecSwap(var Arg8): boolean;
var
  Temp3: TByteArray1;  { temp3 }
  Temp4: byte;  { argument to odd }
  Num4: TByteArray2;
  Num5: word;
  Temp5: TByteArray6;  { temp5 }
  Value3: word;
  Num6: word;
  Temp2: word;  { temp2 }
  Num7: word;
  Temp6: TFields absolute Num7;
  Value4: byte absolute Num7;

begin
  GetExecSwap := false;
  Temp6.f := 67;
  Value4 := 1;
  Num6 := 0;
  Num5 := dseg;
  Value3 := ofs(ExecArea29);
  MsDos(Value4);
  Temp6.f := 60;
  if MainArea2<>0 then begin
    Num6 := 6;
  end else begin
    Num6 := 0;
  end;
  MsDos(Value4);
  if odd(Temp4) then begin
    exit;
  end;
  asm
    mov ah,$30
    int $21
    xchg ah,al
    cmp ax,$300
    jb @Branch1
    mov ax,word ptr Num7
    mov word ptr Temp2,ax
    mov byte ptr Num7+1,$3E
    lea di,Num7
    push ss
    push di
    call MsDos
    mov al,byte ptr Temp4
    shr al,1
    jae @Branch2
    jmp @Branch3
  @Branch2:
    mov word ptr Num7,$3D92
    lea di,Num7
    push ss
    push di
    call MsDos
    mov al,byte ptr Temp4
    shr al,1
    jae @Branch1
    jmp @Branch3
  @Branch1:
    mov ax,word ptr Num7
    les di,dword ptr Arg8
    mov word ptr es:[di],ax
    mov byte ptr @Result,1
  @Branch3:
  end;
end;


{ Dispatch on FieldWord2 and call MsDos. }
function RunExecSwap(Arg7: char; var Arg8): shortint;
var
  Temp3: byte;  { temp3 }
  Temp4: byte;  { temp4 }
  Value: byte;
  Num: word;
  Addr2: pointer;  { addr2 }
  Addr: pointer;  { addr }
  Value3: byte;
  Temp2: TByteArray4;  { temp2 }
  Num7: word;
  Num8: word;
  Temp7: TByteArray2;  { temp7 }
  Num9: word;
  Temp8: TByteArray3;  { temp8 }
  Value5: byte;
  Temp9: TByteArray2;  { temp9 }
  Num10: word;
  Num11: word;
  Temp10: TFields absolute Num11;
  Value6: byte absolute Num11;

  { Return (Num14<>65535) and (Num13<>0). }
  function ExecSwapClearExecSwap2: boolean; near;
  var
    Num12: TByteArray16;
    Num13: word;
    Num14: word;

  begin
    fillchar(Num14, 20, 0);                                           { Initialise the work area. }
    Num14 := 5376;
    Intr(47, Num14);
    ExecSwapClearExecSwap2 := (Num14<>65535) and (Num13<>0);
  end;


  { Fill the buffer at Num14. }
  function ExecSwapUppercaseExecSwap3(Arg9: char): boolean; near;
  var
    Temp11: TByteArray14;  { temp11 }
    Num12: word;
    Num13: word;
    Num14: word;
    Num15: word;

  begin
    ExecSwapUppercaseExecSwap3 := false;
    fillchar(Num14, 20, 0);                                           { Initialise the work area. }
    Num14 := 5376;
    Intr(47, Num14);
    if Num14=65535 then begin
      exit;
    end;
    if Num13<>0 then begin
      Num15 := ord(upcase(Arg9))-65;
      ExecSwapUppercaseExecSwap3 := (Num15>=Num12) and (Num12+Num13-1>=Num15);
    end;
  end;


begin
  RunExecSwap := 10;
  char(Arg8) := Arg7;
  Arg7 := upcase(Arg7);                                               { Convert the character to upper case. }
  if Arg7 in ['A'..'Z'] then begin
    Temp4 := ord(Arg7)-65;
  end else begin
    exit;
  end;
  Value3 := byte(ExecSwapClearExecSwap2);
  asm
    mov ah,$30
    int $21
    xchg ah,al
    mov al,ah
    mov byte ptr Temp3,al
  end;
  Temp10.f := 50;
  Value5 := Temp4+1;
  MsDos(Value6);
  if Value6<>255 then begin
    Addr2 := ptr(Num8, Num10);
  end else if (Value3<>0) and ExecSwapUppercaseExecSwap3(Arg7) then begin
    RunExecSwap := 12;
    exit;
  end else begin
    Num11 := 61185;
    Num7 := 0;
    Num9 := 0;
    MsDos(Value6);
    Addr := ptr(Num7, Num9);
    if (Addr<>nil) and (PItems(Addr)^[Temp4+1] and 3<>0) then begin
      RunExecSwap := 11;
    end;
    exit;
  end;
  with PView(Addr2)^ do begin
    if (Temp3<4) or (Temp3>=10) then begin
      Value := FieldValue;
      Num := FieldValue2;
    end else begin
      Value := FieldValue3;
      Num := FieldWord;
    end;
    if FieldValue4<>Temp4 then begin
      RunExecSwap := 8;
      char(Arg8) := char(FieldValue4+65);
    end else if FieldValue5=1 then begin
      RunExecSwap := 7;
    end else if Value=248 then begin
      RunExecSwap := 6;
    end else if (Value>=252) and (Num<>2) then begin
      RunExecSwap := 5;
    end else if Value>=249 then begin
      case FieldWord2 of
        355: begin
          RunExecSwap := 0;
        end;
        714, 1423: begin
          RunExecSwap := 1;
        end;
        2372: begin
          RunExecSwap := 2;
        end;
      else
        RunExecSwap := 4;
      end;
    end else if (Value=240) and (FieldWord2=2848) then begin
      RunExecSwap := 3;
    end else if (Value3<>0) and ExecSwapUppercaseExecSwap3(Arg7) then begin
      RunExecSwap := 12;
    end else begin
      RunExecSwap := 9;
    end;
  end;
end;


{ Dispatch on Temp3. }
function GetExecSwap2(Arg8: byte): boolean;
var
  Temp3: shortint;  { RunExecSwap result }
  Temp4: byte;  { temp4 }

begin
  repeat
    Temp3 := RunExecSwap(char(Arg8), Temp4);
    Arg8 := Temp4;
  until Temp3<>8;
  case Temp3 of
    0..4: begin
      GetExecSwap2 := true;
    end;
  else
    GetExecSwap2 := false;
  end;
end;


{ Set the result to Num4>=Num5 or false. }
function GetExecSwap3(Arg8: longint): boolean;
var
  Temp4: TByteArray2;  { argument to GetXmsDrv2 }
  Num4: word;
  Num5: word;

begin
  if (MainArea4=0) and (XmsDArea<>nil) then begin
    Num5 := (Arg8+1023) div 1024;
    if not GetXmsDrv2(Temp4, Num4) then begin
      GetExecSwap3 := Num4>=Num5;
    end else begin
      GetExecSwap3 := false;
    end;
  end else begin
    GetExecSwap3 := false;
  end;
end;


{ Update SwapSize, ExecArea26, ExecArea25 and call SetSwapMessages. }
function ExecSwapFindText(Arg4: longint; Arg3: TStr79): boolean;
var
  Num16: word;
  Letter: char;  { upcase result }
  Temp12: TByteArray4;  { temp12 }
  Num17: word;
  ArgView: byte absolute Arg3;
  ArgView2: TFields2 absolute Arg3;

begin
  ExecSwapFindText := false;
  if (SwapToEms<>0) or SwapToDisk then begin                          { Check the expanded memory option. }
    exit;
  end;
  if SwapToXms=0 then begin
    SwapSize := LinearAddress(Arg4, longint(@SetSwapMessages));
    if SwapSize<=0 then begin
      exit;
    end;
    if (MainArea<>0) and (EmsInstalled and not GetExecSwap3(SwapSize)) then begin
      ExecArea26 := EmsPageFrame;
      if ExecArea26<>0 then begin
        Num16 := (SwapSize+16384-1) div 16384;
        ExecArea25 := AllocEmsPages(Num16);
        if ExecArea25<>65535 then begin
          SwapToEms := 1;                                             { Check the expanded memory option. }
          if ExecArea<>0 then begin
            SetSwapMessages(0);
          end;
          ExecSwapFindText := true;
          exit;
        end;
      end;
    end;
    if (MainArea3<>0) and GetXmsDrv then begin
      Num17 := (SwapSize+1023) div 1024;
      if not GetXmsDrv3(Num17, ExecArea25) then begin
        SwapToXms := 1;
        if ExecArea<>0 then begin
          SetSwapMessages(0);
        end;
        ExecSwapFindText := true;
        exit;
      end;
    end;
    if ArgView<>0 then begin
      ExecArea28 := Arg3+#0;
      if pos(':', Arg3)=2 then begin                                  { Locate the text in the string. }
        Letter := upcase(ArgView2.f);
      end else begin
        asm
          mov ah,$19
          int $21
          add al,$41
          mov byte ptr Letter,al
        end;
      end;
      SwapToDisk := ((ExecArea2<>0) or not GetExecSwap2(ord(Letter))) and ((DiskFree(ord(Letter)-64)>SwapSize) and
  GetExecSwap(ExecArea27));
      if SwapToDisk then begin
        ExecSwapFindText := true;
      end;
    end;
  end;
end;


{ Update Arg6, Temp13, Temp14 and call ArgView4. }
function ExecSwapCopyText(Arg5: string; Arg6: byte; Arg4: pointer; Arg3: TStr79): integer;
var
  Temp13: TStr127;  { copy result }
  Temp14: TStr127;  { copy result }
  Total: longint;  { total }
  Num18: word;
  Num19: word;
  ArgView3: byte absolute Arg5;
  Value7: byte absolute Temp14;
  ArgView4: TCallBack absolute Arg4;  { imported callback for EXECSWAP }

begin
  if not ExecSwapFindText(ExecArea21, Arg3) then begin
    ExecSwapCopyText := -5;
  end else begin
    if ArgView3=0 then begin
      Arg6 := 1;
    end;
    Value7 := 0;
    if Arg6=0 then begin
      Num19 := pos(' ', Arg5);                                        { Locate the text in the string. }
      if Num19=0 then begin
        Temp13 := Arg5;
      end else begin
        Temp14 := copy(Arg5, Num19, ArgView3);
        Temp13 := copy(Arg5, 1, Num19-1);
      end;
    end else begin
      Temp13 := GetEnv('COMSPEC');
      if ArgView3<>0 then begin
        Temp14 := '/C '+Arg5;
      end;
    end;
    if Arg4<>nil then begin
      ArgView4(0, 0);
    end;
    if ArgView3=0 then begin
      Num18 := LinearAddress(ExecArea22, longint(@SetSwapMessages)) shr 4-1;
      if Arg4<>nil then begin
        ArgView4(1, (Num18-240) shr 6);
      end;
    end;
    Total := ExecArea22;
    ExecArea22 := ExecArea21;
    SwapVectors;
    SwapAndExec(Temp13, Value7);                                      { Run the child program. }
    SwapVectors;
    ExecArea22 := Total;
    if Arg4<>nil then begin
      if (ArgView3<>0) or (DosStatus<>0) then begin
        ArgView4(2, 0);
      end;
      ArgView4(3, 0);
    end;
    ExecSwapCopyText := DosStatus;
    SetExecSwap2;
  end;
end;


{ Update Total3, ExecArea22, Arg3 and call ExecSwapCopyText2. }
function RunExecSwap2(Arg7: string; Arg3: byte): integer;
var
  Temp15: TByteArray8;  { temp15 }
  Total2: longint;  { total2 }
  Num20: word;
  Num21: word;
  Num22: word;
  Total3: longint;  { total3 }
  Num23: word;
  Temp16: TStr127;  { temp16 }
  Temp17: TStr127;  { temp17 }
  Temp18: TByteArray20;  { temp18 }
  ArgView5: byte absolute Arg7;
  Value8: byte absolute Temp17;

  { Return not odd(FieldValue7). }
  function GetExecSwap4(var Arg9): boolean; near;

  begin
    with PView2(@Temp18)^ do begin
      FieldValue6 := 74;
      FieldWord3 := ExecArea23;
      FieldWord4 := word(Arg9);
      MsDos(Temp18);
      word(Arg9) := FieldWord4;
      GetExecSwap4 := not odd(FieldValue7);
    end;
  end;


  { Update FieldValue8, FieldWord5, FieldWord6 and call MsDos. }
  procedure SetExecSwap3(Arg9: longint); near;

  begin
    with PView3(@Temp18)^ do begin
      FieldValue8 := 26;
      FieldWord5 := seg(PByte(Arg9)^);
      FieldWord6 := ofs(PByte(Arg9)^);
    end;
    MsDos(Temp18);
  end;


  { Update FieldValue9, RunExecSwap2, Total3 and call MsDos. }
  procedure ExecSwapCopyText2(var Arg9); near;

  begin
    with PView4(@Temp18)^ do begin
      FieldValue9 := 47;
      MsDos(Temp18);
      pointer(Arg9) := ptr(FieldWord7, FieldWord8);
    end;
  end;


begin
  Num20 := memw[ExecArea23-1: $3];
  Num21 := LinearAddress(ExecArea22, ExecArea21) shr 4-1;
  Num22 := Num20-Num21;
  if (Num21>0) and (ExecArea3 shr 4>Num21) then begin
    RunExecSwap2 := -4;
  end else if not GetExecSwap4(Num22) then begin
    RunExecSwap2 := -2;
  end else begin
    Total3 := ExecArea22;
    ExecArea22 := ExecArea21;
    if ArgView5=0 then begin
      Arg3 := 1;
    end;
    Value8 := 0;
    if Arg3=0 then begin
      Num23 := pos(' ', Arg7);                                        { Locate the text in the string. }
      if Num23=0 then begin
        Temp16 := Arg7;
      end else begin
        Temp17 := copy(Arg7, Num23, ArgView5);
        Temp16 := copy(Arg7, 1, Num23-1);
      end;
    end else begin
      Temp16 := GetEnv('COMSPEC');
      if ArgView5<>0 then begin
        Temp17 := '/C '+Arg7;
      end;
    end;
    ExecSwapCopyText2(Total2);
    SwapVectors;
    Exec(Temp16, Value8);                                             { Pass control to the child process. }
    SwapVectors;
    SetExecSwap3(Total2);
    if not GetExecSwap4(Num20) then begin
      RunExecSwap2 := -3;
    end else begin
      ExecArea22 := Total3;
      RunExecSwap2 := DosStatus;
    end;
  end;
end;


{ Update ExitAddress and call SetExecSwap2. }
procedure ExecSwapUpdateExecSwap11;

begin
  ExitAddress := ExecArea30;
  SetExecSwap2;
end;


{ Update SwapToEms, SwapToXms, SwapToDisk. }
procedure SetExecSwap4;

begin
  SwapToEms := 0;                                                     { Check the expanded memory option. }
  SwapToXms := 0;
  SwapToDisk := false;
  SwapSize := 0;
  ExecArea30 := ExitAddress;
  ExitAddress := longint(@ExecSwapUpdateExecSwap11);
end;

end.
