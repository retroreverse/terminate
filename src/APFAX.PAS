{ Fax encoder / scan-line tables. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ApFax;
interface
uses Imports;
procedure RunApFax(var Arg9; Arg5: word);
procedure ProcessApFax(var Arg8; var Arg5);
procedure RunApFax2;
procedure ApFaxUpdateApFax85(var Arg9; Arg5: word);
function ApFaxGetApFax33(Arg5: string): string;
function ApFaxReadDate: longint;
procedure ApFaxCopyData(var Arg8; Arg9: word; Arg5: byte);
procedure ApFaxUpdateApFax86(var Arg9: openstring);
function GetApFax2(var Arg5): boolean;
function GetApFax3: string;
function GetApFax4: string;
procedure ApFaxUpdateApFax87(Arg5: pointer);
procedure ApFaxSetStatus(var Arg5);
procedure FreeApFax(var Arg5);
procedure ApFaxSetStatus2(var Arg5);
procedure FreeApFax2(var Arg5);
function GetApFax5(Arg8: pointer; Arg9: byte; Arg5: byte): byte;
procedure SetApFax(Arg8: pointer; Arg5: pointer);
procedure SetApFax2(Arg7: pointer; var Arg8; var Arg5);
procedure SetApFax3(Arg8: pointer; Arg5: TStr79);
procedure SetApFax4(Arg8: pointer; Arg5: TStr20);
procedure SetApFax5(Arg8: pointer; Arg9: word; Arg5: word);
function ApFaxReadBlock(Arg8: pointer; Arg9: byte; Arg5: boolean): boolean;
procedure RunApFax4(Arg9: pointer; Arg5: byte);
procedure RunApFax5(Arg9: pointer; Arg5: byte);
function ApFaxReadBlock2(Arg5: pointer): longint;
function ApFaxReadBlock3(Arg5: pointer): boolean;
function ApFaxReadBlock4(Arg5: pointer): byte;
function ApFaxReadBlock5(Arg5: pointer): boolean;
function RunApFax6(Arg10: pointer; Arg9: TStr79; Arg5: shortint): boolean;
procedure SetApFax7(Arg9: pointer; Arg5: word);
procedure SetApFax8(Arg9: pointer; Arg5: byte);
procedure ApFaxUpdateApFax88(Arg5: pointer);
function ApFaxWriteBlock(Arg8: pointer; Arg5: TStr79): word;
function ApFaxWriteBlock2(Arg5: pointer): word;
function ApFaxReadBlock7(Arg9: pointer; Arg5: word): word;
function ApFaxWriteBlock3(Arg10: pointer; Arg8: word; var Arg5): word;
procedure SetApFax9(Arg8: pointer; Arg9: word; Arg5: word);
procedure RunApFax7(Arg8: longint; Arg9: word; Arg5: byte);
procedure ApFaxClearBuffer4(Arg8: pointer; var Arg5);
procedure RunApFax8(var Arg8; var Arg5);
procedure ApFaxUpdateApFax90(Arg7: pointer; Arg8: string; Arg9: byte; Arg5: byte);
procedure ApFaxUpdateApFax91(Arg11: pointer; Arg6: string; Arg12: byte; var Arg10; var Arg9; Arg5: byte);
procedure ApFaxCopyData4(Arg7: pointer; var Arg8; var Arg5);
function ApFaxWriteBlock4(Arg7: pointer; var Arg8; Arg9: word; Arg5: byte): boolean;
function GetApFax7(Arg10: pointer; var Arg9; Arg5: word): boolean;
function ApFaxCopyData5(Arg9: pointer; Arg5: word): boolean;
procedure ApFaxSetStatus3(var Arg5);
procedure FreeApFax3(var Arg5);
function ApFaxAssignFile(Arg5: pointer): word;
procedure ApFaxRemoveFile(Arg8: pointer; Arg5: TStr79);
procedure ApFaxSetStatus4(var Arg5);
procedure FreeApFax4(var Arg5);
function GetApFax8(Arg5: pointer): boolean;
procedure ApFaxReadBlock8(Arg8: pointer; var Arg5);
procedure ApFaxSetStatus5(Arg5: pointer);
function ApFaxReadBlock9(Arg5: pointer): word;
procedure ApFaxSetStatus6(var Arg5);
procedure FreeApFax5(var Arg5);
procedure ApFaxRemoveFile2(Arg8: pointer; Arg5: TStr79);
procedure ApFaxSetStatus7(var Arg5);
procedure FreeApFax6(var Arg5);
function ApFaxReadBlock10(Arg5: pointer): word;
procedure ApFaxReadBlock11(Arg8: pointer; Arg5: TStr79);
procedure ApFaxSetStatus8(var Arg5);
procedure FreeApFax7(var Arg5);
function ApFaxSetReset9(Arg5: pointer): word;
function ApFaxSeekFile(Arg8: pointer; Arg5: longint): boolean;
function ApFaxReadBlock12(Arg5: pointer): byte;
function ApFaxGetApFax29(Arg5: pointer): word;
function ApFaxGetApFax30(Arg5: pointer): longint;
function GetApFax11(Arg5: pointer): boolean;
function RunApFax10(Arg5: pointer): longint;
function ApFaxCheckStatus(Arg5: pointer): boolean;
procedure ApFaxClearBuffer5(Arg8: pointer; var Arg5);
procedure ApFaxSetStatus10(Arg5: pointer);
procedure RunApFax11(Arg8: pointer; Arg5: TStr79);
procedure ApFaxClearApFax18(var Arg5);
procedure ApFaxUpdateApFax92(var Arg5);
procedure ApFaxCloseClose12(Arg8: pointer; Arg5: TStr79);
function ApFaxGetApFax34(Arg5: pointer): word;
procedure ApFaxUpdateApFax93(var Arg9; Arg5: word);
procedure ApFaxSeekApFax4(Arg8: pointer; var Arg5);
procedure SetApFax10(Arg10: pointer; Arg9: longint; Arg5: word);
procedure SetApFax11(Arg7: pointer; Arg8: pointer; Arg9: word; Arg5: word);
function GetApFax12(Arg7: pointer; var Arg8; var Arg5): word;
procedure DispatchApFax(Arg6: pointer; Arg7: longint; var Arg8; var Arg5);
procedure ApFaxSetStatus11(Arg8: pointer; var Arg5);
procedure ApFaxCheckStatus2(Arg5: pointer);
procedure FreeApFax8(Arg5: pointer);
procedure ApFaxSetStatus12(var Arg5);
procedure FreeApFax9(var Arg5);
procedure SetApFax12(Arg9: pointer; Arg5: word);
procedure ApFaxReadBlock13(Arg7: pointer; Arg8: TStr79; var Arg5);
procedure SetApFax13(Arg8: pointer; Arg5: pointer);
procedure SetApFax14(Arg8: pointer; Arg9: byte; Arg5: integer);
function GetApFax13(Arg9: pointer; Arg5: word): boolean;
function ApFaxSetStatus13(Arg5: pointer): byte;
procedure RunApFax12(Arg10: pointer; Arg9: TStr79; Arg5: word);
procedure ApFaxReadBlock15(Arg8: pointer; Arg5: TStr79);
procedure ApFaxSetStatus14(var Arg5);
procedure ApFaxUpdateApFax94(var Arg5);
procedure ApFaxSetStatus15(var Arg5);
procedure FreeApFax11(var Arg5);
procedure ApFaxWriteBlock5(Arg5: pointer);
procedure ApFaxWriteBlock6(Arg5: pointer);
procedure ApFaxWriteBlock7(Arg9: pointer; Arg5: byte);
function GetApFax14(Arg12: pointer; Arg7: word; Arg10: word; Arg8: word; Arg5: TByteArray16): byte;
procedure ApFaxAssignFile3(Arg7: pointer; Arg8: TStr79; Arg5: TStr79);
procedure RunApFax13(var Arg5);
procedure RunApFax14(var Arg5);
procedure ApFaxWriteBlock8(Arg7: pointer; Arg8: TStr79; Arg5: TStr79);
procedure ApFaxUpdateApFax95;
implementation
{ Leave state unchanged; this entry has an empty body. }
procedure ApFaxUpdateApFax89; near;
begin end;

{ Run the assembly loop with CX as the counter. }
procedure RunApFax(var Arg9; Arg5: word); assembler;

  asm
    les di,dword ptr Arg9
    mov dx,word ptr es:[di]
    xor ax,ax
    mov cx,$10
  @Branch1:
    shr dx,1
    rcl ax,1
    loop @Branch1
    mov cx,$10
    sub cx,word ptr Arg5
    shr ax,cl
    mov word ptr es:[di],ax
  end;


{ Call RunApFax. }
procedure ProcessApFax(var Arg8; var Arg5);
type
  code = record bits, len: word end;  { bits, len }
  codes = array[0..63] of code;
var
  Num: word;

begin
  for Num := 0 to 63 do with codes(Arg8)[Num] do RunApFax(bits, len);
  for Num := 0 to 39 do with codes(Arg5)[Num] do RunApFax(bits, len);
end;


{ Call ProcessApFax and RunApFax. }
procedure RunApFax2;

begin
  ProcessApFax(FaxWhiteTerm, FaxWhiteMakeup);
  ProcessApFax(FaxBlackTerm, FaxBlackMakeup);
  RunApFax(FaxArea4, FaxArea5);
  RunApFax(FaxArea6, FaxArea7);
end;


{ Fill the destination with words from AX. }
procedure ApFaxUpdateApFax85(var Arg9; Arg5: word); assembler;

  asm
    xor ax,ax
    les di,dword ptr Arg9
    cld
    mov cx,word ptr Arg5
    shr cx,1
    rep stosw
    adc cx,cx
    rep stosb
  end;


{ Return ApmiApmoGetApmiApmo(Arg5). }
function ApFaxGetApFax33(Arg5: string): string;
var
  ArgView: TFields absolute Arg5;
  ArgView2: byte absolute Arg5;
  ArgView3: TByteArray256 absolute Arg5;

begin
  Arg5 := ApmiApmoGetApmiApmo(Arg5);
  if ArgView.f=34 then begin
    ArgView.f := 32;
  end;
  while (ArgView2>0) and not (UpdateApmiApmo2(ArgView3[ArgView2]) in ['0'..'9', 'A'..'Z']) do begin
    dec(ArgView2);
  end;
  ApFaxGetApFax33 := ApmiApmoGetApmiApmo(Arg5);
end;


{ Call GetDate and GetTime and compute the return value. }
function ApFaxReadDate: longint;
var
  Num2: longint;
  Num3: TByteArray2;
  Total: TByteArray2;  { argument to GetTime }
  Num4: TByteArray2;
  Total2: TByteArray2;  { argument to GetDate }
  Num5: TByteArray2;
  Idx: TByteArray2;
  Idx2: TByteArray2;

begin
  GetDate(Idx, Num5, Total2, Idx2);                                   { Read the system date. }
  GetTime(Num4, Total, Num3, Idx2);
  PackTime(Idx, Num2);
  ApFaxReadDate := Num2;
end;


{ Call move and TByteArray2. }
procedure ApFaxCopyData(var Arg8; Arg9: word; Arg5: byte);

begin
  if byte(Arg8)>254 then begin
    move(TFields2(Arg8).f, TFields(Arg8).f, byte(Arg8)-1);            { Copy the data to the destination. }
  end else begin
    inc(byte(Arg8));
  end;
  TByteArray2(Arg8)[byte(Arg8)] := Arg5;
end;


{ Call delete. }
procedure ApFaxUpdateApFax86(var Arg9: openstring);
var
  Num: integer;

begin
  Arg9 := ApmiApmoGetApmiApmo(Arg9);
  Num := pos(':', Arg9);                                              { Locate the text in the string. }
  if Num=0 then begin
    Num := pos('=', Arg9);
  end;
  if Num>0 then begin
    delete(Arg9, 1, Num);
  end;
  Arg9 := ApmiApmoGetApmiApmo(Arg9);
end;


{ Return TItems(Arg5)=FaxCArea11. }
function GetApFax2(var Arg5): boolean;

begin
  GetApFax2 := TItems(Arg5)=FaxCArea11;
end;


{ Return MenuFmtGetMenuFmt6. }
function GetApFax3: string;

begin
  GetApFax3 := MenuFmtGetMenuFmt6;
end;


{ Return MenuFmtReadTime2. }
function GetApFax4: string;

begin
  GetApFax4 := MenuFmtReadTime2;
end;


{ Update FieldWord, FieldWord2 and call ApFaxUpdateApFax85. }
procedure ApFaxUpdateApFax87(Arg5: pointer);

begin
  with PView(Arg5)^ do begin
    ApFaxUpdateApFax85(PByte(FieldPtr)^, 2048);
    FieldWord := 0;
    FieldWord2 := 0;
  end;
end;


{ Copy data from FaxCArea11Value to FieldValue4. }
procedure ApFaxSetStatus(var Arg5);

begin
  if not GetSmalHel3(pointer(Arg5), 1046) then begin
    ApMiscUpdateApMisc(8);
  end else begin
    with PView2(pointer(Arg5))^ do begin
      FieldCount := 0;
      FieldCount2 := 0;
      FieldCount3 := 0;
      if not GetSmalHel3(FieldCount, 2048) or (not GetSmalHel3(FieldCount2, 2048) or not GetSmalHel3(FieldCount3,
  FaxArea2)) then begin
        FreeApFax(pointer(Arg5));
      end else begin
        ApFaxUpdateApFax87(pointer(Arg5));
        FieldValue := 0;
        FieldValue2 := 0;
        FieldValue3 := 0;
        FieldData := ClearApmiApmo(' ', 32, 20);
        FieldCount4 := 0;
        ApFaxUpdateApFax85(FieldValue4, 64);
        move(FaxCArea11Value, FieldValue4, 6);                        { Copy the data to the destination. }
        FieldCount5 := 64;
        ApFaxUpdateApFax85(FieldValue5, 16);
        FieldCount6 := 0;
        FieldWord3 := 0;
        FieldWord4 := 0;
        FieldValue6 := 0;
        FieldValue7 := 0;
        FieldWord5 := DgroArea88;
        FieldWord6 := 1728;
        FieldValue8 := 0;
        FieldWord7 := DgroArea85;
        FieldWord8 := DgroArea86;
        ApMiscUpdateApMisc(0);
      end;
    end;
  end;
end;


{ Call UpdateSmalHel3. }
procedure FreeApFax(var Arg5);

begin
  if pointer(Arg5)=nil then begin
    exit;
  end;
  with PView3(pointer(Arg5))^ do begin
    UpdateSmalHel3(FieldValue9, FaxArea2);
    UpdateSmalHel3(FieldValue10, 2048);
    UpdateSmalHel3(FieldValue11, 2048);
  end;
  UpdateSmalHel3(pointer(Arg5), 1046);
end;


{ Call ApMiscUpdateApMisc and ApFaxSetStatus. }
procedure ApFaxSetStatus2(var Arg5);

begin
  if not GetSmalHel3(pointer(Arg5), 4) then begin
    ApMiscUpdateApMisc(8);
  end else begin
    with PView4(pointer(Arg5))^ do begin
      ApFaxSetStatus(FieldPtr2);
      if FieldPtr2=nil then begin
        ApMiscUpdateApMisc(8);
        UpdateSmalHel3(pointer(Arg5), 4);
      end else begin
        ApMiscUpdateApMisc(0);
      end;
    end;
  end;
end;


{ Call FreeApFax and UpdateSmalHel3. }
procedure FreeApFax2(var Arg5);
var
  Num6: TByteArray4;

begin
  FreeApFax(PByte(pointer(Arg5))^);
  UpdateSmalHel3(pointer(Arg5), 4);
end;


{ Compute the result using PView5. }
function GetApFax5(Arg8: pointer; Arg9: byte; Arg5: byte): byte;
var
  Temp: TByteArray5;  { temp }

begin
  with PView5(PPointer(Arg8)^)^ do begin
    if FieldPtr3<>nil then begin
      GetApFax5 := lo(FieldData2(Arg8, Arg9, Arg5));
    end else begin
      GetApFax5 := 0;
    end;
  end;
end;


{ Update FieldCount7. }
procedure SetApFax(Arg8: pointer; Arg5: pointer);
var
  Num6: TByteArray4;
  ArgView: longint absolute Arg5;

begin
  with PView6(PPointer(Arg8)^)^ do begin
    FieldCount7 := ArgView;
  end;
end;


{ Call PView7. }
procedure SetApFax2(Arg7: pointer; var Arg8; var Arg5);
var
  Num6: TByteArray4;

begin
  with PView7(PPointer(Arg7)^)^ do begin
    longint(Arg8) := FieldCount8;
    word(Arg5) := FieldWord9;
  end;
end;


{ Update FieldData3. }
procedure SetApFax3(Arg8: pointer; Arg5: TStr79);
var
  Num7: TByteArray4;

begin
  with PView8(PPointer(Arg8)^)^ do begin
    FieldData3 := Arg5;
  end;
end;


{ Update FieldData4. }
procedure SetApFax4(Arg8: pointer; Arg5: TStr20);
var
  Addr: TByteArray4;  { addr }

begin
  with PView9(PPointer(Arg8)^)^ do begin
    FieldData4 := ClearApmiApmo(Arg5, 32, 20);
  end;
end;


{ Update FieldWord10, FieldWord11. }
procedure SetApFax5(Arg8: pointer; Arg9: word; Arg5: word);
var
  Num6: TByteArray4;

begin
  with PView10(PPointer(Arg8)^)^ do begin
    FieldWord10 := Arg9;
    FieldWord11 := Arg5;
  end;
end;


{ Read a block from Temp4. }
function ApFaxReadBlock(Arg8: pointer; Arg9: byte; Arg5: boolean): boolean;
var
  Temp2: TByteArray129;  { temp2 }
  Num8: word;
  Num9: word;
  Idx3: integer;
  Idx4: integer;
  Num10: word;
  Num11: word;
  Num12: word;
  Temp3: TByteArray4;  { temp3 }
  Temp4: TFields3 absolute Temp2;  { file used by ApFaxReadBlock }
  ArgView2: byte absolute Arg5;
  Value: byte absolute Num12;

begin
  with PView12(PPointer(Arg8)^)^ do begin
    ApFaxReadBlock := false;
    FieldCh := FaxArea12;
    FaxArea12 := chr(64);
    assign(Temp4, FaxCArea12);                                        { Associate the file with its DOS name. }
    reset(Temp4, 1);
    FaxArea12 := FieldCh;
    ApMiscUpdateApMisc(ioresult);
    if PortStatus=0 then begin
      ApFaxUpdateApFax85(PByte(FieldPtr4)^, FaxArea2);
      case Arg9 of
        16: begin
          FieldCount9 := DgroArea91;
        end;
        48: begin
          FieldCount9 := FaxArea3;
          seek(Temp4, 4096);                                          { Position the file before the next transfer. }
        end;
      end;
      ApMiscUpdateApMisc(ioresult);
      if PortStatus=0 then begin
        Num8 := FieldValue15*256;
        blockread(Temp4, PByte(FieldPtr4)^, Num8, Num9);
        ApMiscUpdateApMisc(ioresult);
        if Num9<>Num8 then begin
          ApMiscUpdateApMisc(161);
        end;
        if PortStatus=0 then begin
          if (ArgView2<>0) and (PortStatus=0) then begin
            with PView11(@FieldCount9)^ do begin
              Num12 := FieldValue12 shl 1;
              for Idx4 := 255 downto 0 do begin
                Num11 := 0;
                Num10 := 0;
                for Idx3 := 1 to FieldValue13 do begin
                  { Copy the data to the destination. }
                  move(PByteArray2(FieldPtr4)^[FieldValue12*Idx4+Num10], PByteArray2(FieldPtr4)^[Num11+Idx4*Num12],
  FieldValue14);
                  move(PByteArray2(FieldPtr4)^[FieldValue12*Idx4+Num10], PByteArray2(FieldPtr4)^[word(FieldValue14)+(
  Num11+Idx4*Num12)], FieldValue14);
                  inc(Num10, FieldValue14);
                  inc(Num11, FieldValue14 shl 1);
                end;
              end;
              FieldValue12 := Value;
              FieldValue13 := FieldValue13 shl 1;
            end;
          end;
          FieldValue16 := 1;
          ApFaxReadBlock := true;
        end;
      end;
      close(Temp4);                                                   { Release the file handle. }
      if ioresult=0 then begin
      end;
    end;
  end;
end;


{ Call ApFaxUpdateApFax85 and ApFaxClearBuffer2. }
procedure RunApFax4(Arg9: pointer; Arg5: byte);
type
  bytes = array[0..65000] of byte;
  pins = array[1..512] of byte;
  { layout padding, count }
  fonthead = record Filler: array[$286..$28F] of byte; count: word; Filler23: array[$292..$2A3] of byte; pos:
  array[1..20] of
    word end;
  font = record
    { layout padding, wide }
    Filler: longint; wide: shortint; Filler24: array[5..$25] of byte; buf: ^bytes; Filler25: array[$2A..$285] of byte;
    head: fonthead; columns: array[1..256] of word;  { head, columns }
  end;
  job = record a: ^font end;
  pjob = ^job;
var
  Num: word;
  Num6: word;
  Temp: word;  { temp }
  Temp5: TByteArray512;  { temp5 }
  Num13: word;
  Num14: word;
  Temp6: TFields4 absolute Num13;

  { Update Temp7. }
  function GetApFax6(Arg13: word; Arg14: word): boolean;
  var
    Num15: TByteArray1;
    Num16: word;
    Temp7: word;  { temp7 }
    Temp8: TByteArray4;  { temp8 }

  begin
    with PView13(PPointer(Arg9)^)^ do begin
      Num16 := (Arg13-1)*FieldWord12+(Arg14-1) div 8+1;
      Temp7 := Arg14 mod 8;
      if Temp7=0 then begin
        Temp7 := 8;
      end;
      GetApFax6 := PItems2(FieldPtr5)^[Num16] and FaxBitMaskView[Temp7]=FaxBitMaskView[Temp7];
    end;
  end;


  { Update Temp6.f, Temp and call ApFaxUpdateApFax85. }
  procedure ApFaxClearBuffer2(Arg13: word; Arg14: word);
  var
    Num15: word;
    Num16: word;
    Temp9: TByteArray4;  { temp9 }

  begin
    with PView14(PPointer(Arg9)^)^ do begin
    end;
    Num15 := (Arg13-1)*3+(Arg14-1) div 8+1;
    Num16 := Arg14 mod 8;
    if Num16=0 then begin
      Num16 := 8;
    end;
    Temp6.f[Num15] := Temp6.f[Num15] or FaxBitMaskView[Num16];
  end;


begin
  with pjob(Arg9)^ do with a^ do begin
    ApFaxUpdateApFax85(Temp5, 512);
    with head do begin
      for Num6 := 1 to head.count do
        for Temp := 1 to 20 do if GetApFax6(Num6, head.pos[Temp]) then ApFaxClearBuffer2(Num6, Temp);
      if wide<>0 then Num14 := 96 else Num14 := 48;
      Num6 := 0;
      for Num13 := 1 to FaxFlagsView[wide] do begin
        Num := columns[Num13];
        buf^[Arg5*Num14+Num6] := pins(Temp5)[Num+1];
        buf^[Arg5*Num14+Num6+1] := pins(Temp5)[Num+2];
        buf^[Arg5*Num14+Num6+2] := pins(Temp5)[Num+3];
        inc(Num6, 3);
      end;
    end;
  end;
end;


{ Update FieldIndex4, Temp, Temp10.f and call ApFaxUpdateApFax85. }
procedure RunApFax5(Arg9: pointer; Arg5: byte);
var
  Num: word;
  Num6: word;
  Temp: word;  { temp }
  Num2: word;
  Num3: word;
  Num4: longint;
  Num5: TByteArray4;
  Temp10: TFields5 absolute Num4;
  Num17: word absolute Num4;

  { Call PItems2. }
  procedure SetApFax6(Arg14: word);
  var
    Num16: TByteArray4;

  begin
    with PView16(PPointer(Arg9)^)^ do begin
      Num := Arg14 div 8+1;
      Num6 := Arg14 mod 8+1;
      if Num<=1024 then begin
        PItems2(FieldPtr7)^[Num] := PItems2(FieldPtr7)^[Num] or FaxBitMaskView[Num6];
      end;
    end;
  end;


  { Update ArgView4.f, ArgView5, FieldIndex4 and call ApFaxUpdateApFax85. }
  function ApFaxClearBuffer3(Arg14: longint): boolean;
  var
    Temp7: TByteArray5;  { temp7 }
    ArgView4: TFields5 absolute Arg14;
    ArgView5: word absolute Arg14;

  begin
    with PView18(PPointer(Arg9)^)^ do begin
      with PView17(@FieldValue18)^ do begin
        ArgView4.f := ArgView4.f-FieldIndex;
        ArgView5 := ArgView5-FieldIndex2-1;
      end;
      Num := (ArgView4.f-1)*Temp+ArgView5 div 8+1;
      Num6 := ArgView5 mod 8+1;
      if Num<=1024 then begin
        ApFaxClearBuffer3 := PItems2(FieldPtr8)^[Num] and FaxBitMaskView[Num6]=FaxBitMaskView[Num6];
      end else begin
        ApFaxClearBuffer3 := false;
      end;
    end;
  end;


begin
  with PView21(PPointer(Arg9)^)^ do begin
    with PView20(@FieldValue19)^ do begin
      with PView19(@FieldValue20)^ do begin
        FieldIndex4 := FieldWord14-word(FieldIndex4);
        Temp := (FieldIndex5+7) shr 3;
        Num2 := (FieldWord15+7) and 248;
        ApFaxUpdateApFax85(PByte(FieldPtr9)^, 2048);
        for Num3 := 1 to Num2*FieldIndex3 do begin
          Temp10.f := Num3 div Num2+1;
          Num17 := Num3 mod Num2+1;
          if (Temp10.f>FieldIndex4) and ((Temp10.f<=FieldIndex6+FieldIndex4) and ((Num17>FieldIndex7) and ((Num17<=
  FieldIndex5+FieldIndex7)
    and ApFaxClearBuffer3(Num4)))) then begin
            SetApFax6(Num3);
          end;
        end;
      end;
    end;
  end;
end;


{ Read a block from FieldData8. }
function ApFaxReadBlock2(Arg5: pointer): longint;
var
  Num2: longint;
  Num3: word;
  Temp11: TByteArray14;  { temp11 }
  Temp12: TFields6 absolute Temp11;
  Temp13: TFields7 absolute Temp11;
  Temp14: TFields8 absolute Temp11;
  Value2: byte absolute Num3;
  Temp15: TFields9 absolute Temp11;

begin
  with PView22(PPointer(Arg5)^)^ do begin
    Num3 := 1;
    repeat
      blockread(FieldData8, Temp12.f, 1);                             { Read the next block. }
      Temp13.f[Num3] := Temp12.f;
      inc(Num3);
    until (Temp12.f<48) or (Temp12.f>57);
  end;
  Num3 := Num3-1-1;
  Temp14.f := Value2;
  val(Temp15.f, Num2, Num3);
  ApFaxReadBlock2 := Num2;
end;


{ Read a block from FieldData9. }
function ApFaxReadBlock3(Arg5: pointer): boolean;
var
  Num: TByteArray1;
  Num6: word;
  Temp: word;  { argument to blockread }
  Num3: TStr3;
  Num4: TByteArray4;
  Value3: TFields absolute Num3;
  Temp16: byte absolute Num3;

begin
  with PView23(PPointer(Arg5)^)^ do begin
    ApFaxReadBlock3 := false;
    blockread(FieldData9, Value3.f, 3, Temp);                         { Read the next block. }
    Temp16 := 3;
    if Num3<>#27')s' then begin
      exit;
    end;
    Num6 := ApFaxReadBlock2(Arg5);
    blockread(FieldData9, FieldValue21, 14, Temp);
    if (Temp<>14) or (ioresult<>0) then begin
      exit;
    end;
    seek(FieldData9, Num6-14+filepos(FieldData9));                    { Position the file before the next transfer. }
  end;
  if ioresult<>0 then begin
    exit;
  end;
  ApFaxReadBlock3 := true;
end;


{ Call blockread and compute the return value. }
function ApFaxReadBlock4(Arg5: pointer): byte;
var
  Temp: TStr4;  { temp }
  Num2: word;
  Total2: TByteArray8;  { total2 }
  Temp17: TFields absolute Temp;
  Value4: byte absolute Temp;

begin
  blockread(PFields10(PLongint(Arg5)^)^.f, Temp17.f, 3, Num2);        { Read the next block. }
  Value4 := 3;
  if Temp=#27'*c' then begin
    ApFaxReadBlock4 := ApFaxReadBlock2(Arg5);
  end else begin
    ApFaxReadBlock4 := 0;
  end;
end;


{ Read a block from FieldData10. }
function ApFaxReadBlock5(Arg5: pointer): boolean;
var
  Num: TByteArray1;
  Num6: word;
  Temp: word;  { argument to blockread }
  Num3: TStr3;
  Num4: TByteArray4;
  Value3: TFields absolute Num3;
  Temp16: byte absolute Num3;

begin
  with PView24(PPointer(Arg5)^)^ do begin
    blockread(FieldData10, Value3.f, 3, Temp);                        { Read the next block. }
    Temp16 := 3;
    if Num3=#27'(s' then begin
      Num6 := ApFaxReadBlock2(Arg5);
      blockread(FieldData10, FieldValue22, 16, Temp);
      FieldWord16 := Num6-16;
      ApFaxReadBlock5 := (Temp=16) and (ioresult=0);
    end else begin
      ApFaxReadBlock5 := false;
    end;
  end;
end;


{ Read a block from FieldData13. }
function RunApFax6(Arg10: pointer; Arg9: TStr79; Arg5: shortint): boolean;
var
  Num7: word;
  Num18: word;
  Num19: word;
  Temp18: real;  { temp18 }
  Num20: TByteArray4;

  { Read a block from FieldData13. }
  procedure ApFaxReadBlock6;
  var
    Num16: TByteArray4;

  begin
    with PView25(PPointer(Arg10)^)^ do begin
      close(FieldData11);                                             { Release the file handle. }
      if ioresult<>0 then begin
      end;
      UpdateSmalHel3(FieldValue23, 1024);
      UpdateSmalHel3(FieldValue24, 2048);
    end;
  end;


begin
  with PView29(PPointer(Arg10)^)^ do begin
    RunApFax6 := false;
    FieldData12 := Arg5;
    FieldCh2 := FaxArea12;
    FaxArea12 := chr(64);
    assign(FieldData13, Arg9);                                        { Associate the file with its DOS name. }
    reset(FieldData13, 1);
    FaxArea12 := FieldCh2;
    Num7 := ioresult;
    if Num7<>0 then begin
      ApMiscUpdateApMisc(Num7);
    end else begin
      FieldPtr10 := nil;
      FieldCount10 := 0;
      if not GetSmalHel3(FieldPtr10, 1024) or not GetSmalHel3(FieldCount10, 2048) then begin
        ApFaxReadBlock6;
        ApMiscUpdateApMisc(8);
      end else begin
        ApMiscUpdateApMisc(9971);
        if not ApFaxReadBlock3(Arg10) then begin
          ApFaxReadBlock6;
        end else begin
          with PView28(@FieldValue28)^ do begin
            FieldWord19 := swap(FieldWord19);
            FieldIndex12 := swap(FieldIndex12);
            FieldIndex13 := swap(FieldIndex13);
            if (FieldValue26<>0) or ((FieldValue27<>0) or ((FieldIndex12+7) shr 3*FieldIndex13>2048)) then begin
              ApFaxReadBlock6;
            end else begin
              ApFaxUpdateApFax85(PByte(FieldPtr11)^, FaxArea2);
              with PView26(@FieldValue28)^ do begin
                FieldWord20 := (FieldIndex8+7) shr 3;
                Temp18 := FieldIndex8/20.0;
                for Num19 := 1 to 20 do begin
                  FieldData14[Num19] := round(Num19*Temp18);
                end;
                if Arg5<>0 then begin
                  Temp18 := FieldIndex9/32.0;
                end else begin
                  Temp18 := FieldIndex9/16.0;
                end;
                for Num19 := 1 to FaxFlagsView[Arg5] do begin
                  FieldData15[Num19] := round((Num19-1)*Temp18)*3;
                end;
              end;
              repeat
                FieldValue29 := ApFaxReadBlock4(Arg10);
                if FieldValue29<>0 then begin
                  if not ApFaxReadBlock5(Arg10) then begin
                    ApFaxReadBlock6;
                    exit;
                  end;
                  with PView27(@FieldValue30)^ do begin
                    if FieldValue31=0 then begin
                      FieldIndex10 := swap(FieldIndex10);
                      FieldWord17 := swap(FieldWord17);
                      FieldWord18 := swap(FieldWord18);
                      FieldIndex11 := swap(FieldIndex11);
                    end;
                    if FieldValue25>1 then begin
                      ApFaxReadBlock6;
                      exit;
                    end;
                    if FieldWord21>1024 then begin
                      FieldWord21 := 1024;
                    end;
                    { Read the next block. }
                    blockread(FieldData13, PByte(FieldPtr10)^, FieldWord21, Num18);
                    Num7 := ioresult;
                    if Num18<>FieldWord21 then begin
                      Num7 := 100;
                    end;
                    if Num7<>0 then begin
                      ApFaxReadBlock6;
                      ApMiscUpdateApMisc(Num7);
                      exit;
                    end;
                    ApMiscUpdateApMisc(9972);
                    if GetApFax5(Arg10, 0, 0)<>0 then begin
                      ApFaxReadBlock6;
                      ApMiscUpdateApMisc(2926);
                      exit;
                    end;
                    RunApFax5(Arg10, FieldValue29);
                    RunApFax4(Arg10, FieldValue29);
                  end;
                end;
              until eof(FieldData13);                                 { Check for the end of the file. }
              ApFaxReadBlock6;
              ApMiscUpdateApMisc(0);
              RunApFax6 := true;
              FieldValue32 := 1;
              FieldCount11 := FaxArea3;
              if Arg5<>0 then begin
                FieldValue33 := 32;
                FieldValue34 := 96;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;


{ Update FieldWord22. }
procedure SetApFax7(Arg9: pointer; Arg5: word);
var
  Num6: TByteArray4;

begin
  with PView30(PPointer(Arg9)^)^ do begin
    FieldWord22 := Arg5;
  end;
end;


{ Update FieldValue35. }
procedure SetApFax8(Arg9: pointer; Arg5: byte);
var
  Num6: TByteArray4;

begin
  with PView31(PPointer(Arg9)^)^ do begin
    FieldValue35 := Arg5;
  end;
end;


{ Copy data from FaxCArea11Value to FieldValue36. }
procedure ApFaxUpdateApFax88(Arg5: pointer);
var
  Num6: TByteArray4;

begin
  with PView32(PPointer(Arg5)^)^ do begin
    ApFaxUpdateApFax85(FieldValue36, 64);
    move(FaxCArea11Value, FieldValue36, 6);                           { Copy the data to the destination. }
    FieldCount12 := 64;
    ApFaxUpdateApFax85(FieldValue37, 16);
  end;
end;


{ Write a block to FieldData17. }
function ApFaxWriteBlock(Arg8: pointer; Arg5: TStr79): word;
var
  Num7: word;
  Num18: word;
  Idx5: TByteArray4;

begin
  with PView33(PPointer(Arg8)^)^ do begin
    if FieldValue38=0 then begin
      Arg5 := UpdateApmiApmo4(Arg5);
      FieldData16 := ApmiApmoGetApmiApmo9(ApmiApmoGetApmiApmo8(Arg5))+ApmiApmoGetApmiApmo4(ApmiApmoGetApmiApmo6(Arg5),
  FaxRArea10);
    end else begin
      Arg5 := ApmiApmoGetApmiApmo6(Arg5);
      FieldData16 := ApmiApmoGetApmiApmo9(FieldText)+ApmiApmoGetApmiApmo4(UpdateApmiApmo4(Arg5), FaxRArea10);
    end;
    assign(FieldData17, FieldData16);                                 { Associate the file with its DOS name. }
    rewrite(FieldData17, 1);
    Num7 := ioresult;
    if Num7=0 then begin
      blockwrite(FieldData17, FieldValue39, 64, Num18);
      Num7 := ioresult;
      if (Num7=0) and (Num18<>64) then begin
        Num7 := 160;
      end;
    end;
  end;
  ApFaxWriteBlock := Num7;
end;


{ Write a block to FieldData19. }
function ApFaxWriteBlock2(Arg5: pointer): word;
var
  Num6: word;
  Num2: longint;
  Num3: word;
  Num4: TByteArray4;

begin
  with PView35(PPointer(Arg5)^)^ do begin
    with PView34(@FieldValue40)^ do begin
      FieldData18 := FieldText2;
      FieldCount13 := ApFaxReadDate;
    end;
    Num2 := filepos(FieldData19);                                     { Read the current record number. }
    Num6 := ioresult;
    if Num6=0 then begin
      seek(FieldData19, 0);
      Num6 := ioresult;
      if Num6<>0 then begin
      end else begin
        blockwrite(FieldData19, FieldValue40, 64, Num3);
        Num6 := ioresult;
        if (Num6=0) and (Num3<>64) then begin
          Num6 := 160;
        end;
        if Num6<>0 then begin
        end else begin
          seek(FieldData19, Num2);                                    { Position the file before the next transfer. }
          Num6 := ioresult;
        end;
      end;
    end;
  end;
  ApFaxWriteBlock2 := Num6;
end;


{ Read a block from FieldData20. }
function ApFaxReadBlock7(Arg9: pointer; Arg5: word): word;
var
  Num6: word;
  Temp: integer;
  Num3: longint;
  Idx2: TByteArray12;
  Addr: longint;  { argument to blockread }
  Temp19: TByteArray4;  { temp19 }

begin
  with PView36(PPointer(Arg9)^)^ do begin
    if (Arg5<1) or (Arg5>FieldWord23) then begin
      ApFaxReadBlock7 := 65535;
    end else begin
      Num3 := FieldCount14;
      seek(FieldData20, Num3);                                        { Position the file before the next transfer. }
      Num6 := ioresult;
      if (Num6<>0) or (Arg5=1) then begin
      end else begin
        for Temp := 1 to Arg5-1 do begin
          blockread(FieldData20, Addr, 16);
          Num6 := ioresult;
          if Num6<>0 then begin
            break;
          end;
          inc(Num3, Addr+16);
          seek(FieldData20, Num3);                                    { Position the file before the next transfer. }
          Num6 := ioresult;
          if Num6<>0 then begin
            break;
          end;
        end;
      end;
      ApFaxReadBlock7 := Num6;
    end;
  end;
end;


{ Write a block to FieldData21. }
function ApFaxWriteBlock3(Arg10: pointer; Arg8: word; var Arg5): word;
var
  Num6: word;
  Temp: word;  { temp }
  Num3: longint;
  Num4: TByteArray4;

begin
  with PView37(PPointer(Arg10)^)^ do begin
    Num3 := filepos(FieldData21);                                     { Read the current record number. }
    Num6 := ioresult;
    if Num6<>0 then begin
    end else begin
      Num6 := ApFaxReadBlock7(Arg10, Arg8);
      if Num6<>0 then begin
      end else begin
        blockwrite(FieldData21, byte(Arg5), 16, Temp);
        Num6 := ioresult;
        if (Num6=0) and (Temp<>16) then begin
          Num6 := 160;
        end;
        if Num6<>0 then begin
        end else begin
          seek(FieldData21, Num3);                                    { Position the file before the next transfer. }
          Num6 := ioresult;
        end;
      end;
    end;
  end;
  ApFaxWriteBlock3 := Num6;
end;


{ Call PView38. }
procedure SetApFax9(Arg8: pointer; Arg9: word; Arg5: word);
var
  Num6: pointer;
  Num2: TByteArray4;

begin
  with PView38(PPointer(Arg8)^)^ do begin
  end;
  Num6 := PPointer(Arg8)^;
  asm
    les di,dword ptr Num6
    mov ax,word ptr Arg9
    xor dx,dx
    mov cx,word ptr es:[di+$A]
    mov si,cx
    jcxz @Branch2
  @Branch3:
    shl ax,1
    rcl dx,1
    loop @Branch3
  @Branch2:
    mov bx,word ptr es:[di+8]
    add si,word ptr Arg5
    mov cx,si
    shr cx,1
    shr cx,1
    shr cx,1
    add word ptr es:[di+8],cx
    and si,7
    mov word ptr es:[di+$A],si
    les di,dword ptr es:[di+$1E]
    add di,bx
    or word ptr es:[di],ax
    or byte ptr es:[di+2],dl
  end;
end;


{ Call ApFaxUpdateApFax89. }
procedure RunApFax7(Arg8: longint; Arg9: word; Arg5: byte);

begin
  asm
    mov al,byte ptr Arg5
    mov bx,word ptr Arg9
    cmp bx,$40
    jb @Branch4
    or al,al
    je @Branch5
    shr bx,1
    shr bx,1
    shr bx,1
    shr bx,1
    shr bx,1
    shr bx,1
    dec bx
    mov si,$658
    call ApFaxUpdateApFax89
    mov bx,word ptr Arg9
    and bx,$3F
    mov si,$558
    jmp @Branch6
  @Branch5:
    shr bx,1
    shr bx,1
    shr bx,1
    shr bx,1
    shr bx,1
    shr bx,1
    dec bx
    mov si,$7F8
    call ApFaxUpdateApFax89
    mov bx,word ptr Arg9
    and bx,$3F
    mov si,$6F8
    jmp @Branch6
  @Branch4:
    or al,al
    je @Branch7
    mov si,$558
    jmp @Branch6
  @Branch7:
    mov si,$6F8
  @Branch6:
  end;
  ApFaxUpdateApFax89;
  asm
    jmp @Branch8
    shl bx,1
    shl bx,1
    les di,dword ptr Arg8
    push es
    push di
    push word ptr [bx+si]
    push word ptr [bx+si+2]
    call SetApFax9
    retn
  @Branch8:
  end;
end;


{ Update FieldWord24, FieldWord25, Total and call ApFaxUpdateApFax85. }
procedure ApFaxClearBuffer4(Arg8: pointer; var Arg5);
var
  Num: word;
  Num6: word;
  Num2: pointer;
  Num3: word;
  Flag: boolean;  { copied from Temp16.f }
  Total: byte;  { total }
  Num4: word;
  Total2: word;  { total2 }
  Num5: word;
  Value3: byte absolute Num3;
  Temp16: TFields absolute Num3;

begin
  with PView40(Arg8)^ do begin
    with PView39(FieldPtr13)^ do begin
      ApFaxUpdateApFax85(PByte(FieldPtr12)^, FieldWord24+1);
      FieldWord24 := 0;
      FieldWord25 := 0;
      SetApFax9(Arg8, FaxArea6, FaxArea7);
      Total := FieldValue41;
      Num2 := @byte(Arg5);
      Num6 := FieldWord26;
      asm
        les di,dword ptr Num2
        xor al,al
        mov cx,word ptr Num6
        shr cx,1
        shr cx,1
        shr cx,1
        cld
        repe scasb
        mov byte ptr Num3,1
        je @Branch9
        mov byte ptr Num3,0
      @Branch9:
      end;
      if Value3<>0 then begin
        RunApFax7(longint(Arg8), Num6, 1);
      end else begin
        Total2 := FieldWord26;
        Num5 := FieldWord27;
        if Num5<>0 then begin
          RunApFax7(longint(Arg8), FieldWord27, 1);
          RunApFax7(longint(Arg8), 0, 0);
          dec(Total2, Num5);
        end;
        Num4 := 0;
        Temp16.f := PByte(Num2)^;
        Flag := Temp16.f and 128=0;
        if Flag then begin
          Value3 := 1;
        end else begin
          RunApFax7(longint(Arg8), 0, 1);
          Value3 := 0;
        end;
        Num := 1;
        asm
          mov dl,byte ptr Num3+1
          mov dh,$40
          mov bh,byte ptr Flag
          mov cx,word ptr Num6
          sub cx,word ptr Num5
        @Branch10:
          mov bl,1
          test dl,dh
          je @Branch11
          dec bl
        @Branch11:
          mov al,dh
          shr al,1
          jne @Branch12
          inc word ptr Num2
          les di,dword ptr Num2
          mov dl,byte ptr es:[di]
          mov al,$80
        @Branch12:
          mov dh,al
          cmp bh,bl
          jne @Branch13
          cmp cx,1
          jne @Branch14
          test byte ptr Total,1
          je @Branch13
          mov ax,word ptr Total2
          sub ax,word ptr Num4
          mov word ptr Num,ax
          shr word ptr Num,1
        @Branch13:
          push bx
          push cx
          push dx
          test byte ptr Total,1
          je @Branch15
          shl word ptr Num,1
        @Branch15:
          mov ax,word ptr Num4
          add ax,word ptr Num
          mov word ptr Num4,ax
          les di,dword ptr Arg8
          push es
          push di
          push word ptr Num
          push word ptr Num3
          call RunApFax7
          pop dx
          pop cx
          pop bx
          xor byte ptr Num3,1
          mov word ptr Num,0
          mov bh,bl
        @Branch14:
          inc word ptr Num
          loop @Branch10
        end;
      end;
    end;
    Num2 := FieldPtr13;
  end;
  asm
    les di,dword ptr Num2
    mov ax,word ptr es:[di+8]
    add ax,2
    mov word ptr es:[di+8],ax
  end;
end;


{ Rotate source bytes into the destination fax bitmap at the selected bit offset. }
procedure RunApFax8(var Arg8; var Arg5); assembler;

  asm
    les di,dword ptr Arg5
    add di,word ptr FaxArea13
    mov cx,word ptr FaxArea14
    mov dx,word ptr FaxArea15
    cld
    push ds
    lds si,dword ptr Arg8
  @Branch16:
    lodsb
    xor ah,ah
    ror ax,cl
    or word ptr es:[di],ax
    mov ax,dx
    cmp ax,8
    jb @Branch17
    inc di
    sub dx,8
    jne @Branch16
    jmp @Branch18
  @Branch17:
    sub dx,ax
    add cx,ax
    mov ax,cx
    shr ax,1
    shr ax,1
    shr ax,1
    add di,ax
    and cx,7
    or dx,dx
    jne @Branch16
  @Branch18:
    pop ds
    mov si,word ptr Arg5
    sub di,si
    mov word ptr FaxArea13,di
    mov word ptr FaxArea14,cx
  end;


{ Update Idx8, FaxArea15, ArgView6 and call ApFaxUpdateApFax85. }
procedure ApFaxUpdateApFax90(Arg7: pointer; Arg8: string; Arg9: byte; Arg5: byte);
var
  Idx6: integer;
  Temp35: integer;  { temp35 }
  Temp36: TByteArray2;  { temp36 }
  Num21: word;
  Idx7: integer;
  Num22: word;
  Idx8: integer;
  Num23: word;
  Temp37: TByteArray4;  { temp37 }
  ArgView6: byte absolute Arg8;
  ArgView7: TByteArray256 absolute Arg8;
  Value5: byte absolute Idx6;

  { Fill the buffer at Value6. }
  procedure ApFaxCopyData3;
  var
    Temp38: string;  { temp38 }
    Num24: word;
    Value6: byte absolute Temp38;
    Temp39: TByteArray256 absolute Temp38;

  begin
    fillchar(Value6, 256, 32);                                        { Initialise the work area. }
    Value6 := 1;
    for Num24 := 1 to ArgView6 do begin
      if ArgView7[Num24]=9 then begin
        repeat
          inc(Value6);
        until Value6 mod DgroArea87=1;
      end else begin
        Temp39[Value6] := ArgView7[Num24];
        inc(Value6);
      end;
    end;
    dec(Value6);
    Arg8 := Temp38;
  end;


begin
  with PView42(PPointer(Arg7)^)^ do begin
    if FieldValue46=0 then begin
      exit;
    end;
    with PView41(@FieldValue47)^ do begin
      Idx8 := FieldValue42;
      Num22 := FieldValue43;
      Num23 := FieldValue44;
      FaxArea15 := FieldValue45;
    end;
    if Arg9<=Idx8 then begin
      ArgView6 := ArgView6;
      if ArgView6=0 then begin
        ApFaxUpdateApFax85(FieldValue48, 256);
        ApFaxClearBuffer4(Arg7, FieldValue48);
      end else begin
        ApFaxCopyData3;
        Idx7 := FieldWord28 div FaxArea15;
        Idx6 := FieldWord29 div FaxArea15-Idx7;
        if ArgView6>Idx6 then begin
          ArgView6 := Value5;
        end;
        Num21 := word(Arg9-1)*Num22;
        ApFaxUpdateApFax85(FieldValue48, 256);
        FaxArea13 := 0;
        FaxArea14 := 0;
        for Temp35 := 1 to ArgView6 do begin
          RunApFax8(PByteArray2(FieldCount15)^[ArgView7[Temp35]*Num23+Num21], FieldValue48);
        end;
        ApFaxClearBuffer4(Arg7, FieldValue48);
      end;
    end;
  end;
end;


{ Call ApFaxUpdateApFax90 and TFields. }
procedure ApFaxUpdateApFax91(Arg11: pointer; Arg6: string; Arg12: byte; var Arg10; var Arg9; Arg5: byte);
var
  Temp35: TByteArray4;  { temp35 }

begin
  with PView43(PPointer(Arg11)^)^ do begin
    ApFaxUpdateApFax90(Arg11, Arg6, Arg12, Arg5);
    word(Arg9) := 0;
    if Arg5<>0 then begin
      byte(Arg10) := FieldValue49;
      TFields(Arg10).f := FieldWord30 shr 8;
      inc(word(Arg9), 2);
    end;
    { Copy the data to the destination. }
    move(PByte(FieldPtr14)^, TByteArray2(Arg10)[word(Arg9)], FieldWord30);
    inc(word(Arg9), FieldWord30);
  end;
end;


{ Call ApFaxUpdateApFax87 and SetApFax9. }
procedure ApFaxCopyData4(Arg7: pointer; var Arg8; var Arg5);
var
  Num: word;

begin
  with PView45(Arg7)^ do begin
    with PView44(FieldPtr16)^ do begin
      ApFaxUpdateApFax87(FieldPtr16);
      for Num := 1 to 6 do begin
        SetApFax9(Arg7, FaxArea4, FaxArea5);
      end;
      move(PByte(FieldPtr15)^, byte(Arg8), FieldWord31);              { Copy the data to the destination. }
      word(Arg5) := FieldWord31;
    end;
  end;
end;


{ Return (ioresult=0) and (Num6=Arg9). }
function ApFaxWriteBlock4(Arg7: pointer; var Arg8; Arg9: word; Arg5: byte): boolean;
var
  Num: TByteArray1;
  Num6: word;
  Num2: TByteArray4;

begin
  with PView46(PPointer(Arg7)^)^ do begin
    blockwrite(FieldData22, byte(Arg8), Arg9, Num6);                  { Write the buffered data. }
    ApFaxWriteBlock4 := (ioresult=0) and (Num6=Arg9);
    if Arg5<>0 then begin
      inc(FieldCount16, Arg9);
    end;
  end;
end;


{ Compute the result using PView47. }
function GetApFax7(Arg10: pointer; var Arg9; Arg5: word): boolean;
var
  Temp: TByteArray5;  { temp }

begin
  with PView47(PPointer(Arg10)^)^ do begin
  end;
  GetApFax7 := ApFaxWriteBlock4(Arg10, Arg5, 2, 1) and ApFaxWriteBlock4(Arg10, byte(Arg9), Arg5, 1);
end;


{ Update Temp, FieldWord34 and call ApFaxUpdateApFax87. }
function ApFaxCopyData5(Arg9: pointer; Arg5: word): boolean;
var
  Num: TByteArray1;
  Num6: word;
  Temp: word;  { temp }

begin
  with PView49(Arg9)^ do begin
    with PView48(FieldPtr18)^ do begin
      ApFaxUpdateApFax87(FieldPtr18);
      if FieldWord32=1728 then begin
        Temp := 4;
      end else begin
        Temp := 5;
      end;
      for Num6 := 1 to Arg5 do begin
        move(Temp, PByteArray2(FieldPtr17)^[FieldWord33], 2);         { Copy the data to the destination. }
        inc(FieldWord33, 2);
        SetApFax9(Arg9, FaxArea4, FaxArea5);
        RunApFax7(longint(Arg9), FieldWord32, 1);
        inc(FieldWord33);
        FieldWord34 := 0;
      end;
      ApFaxCopyData5 := ApFaxWriteBlock4(Arg9, PByte(FieldPtr17)^, (Temp+1+1)*Arg5, 1);
    end;
  end;
end;


{ Call ApMiscUpdateApMisc and ApFaxSetStatus. }
procedure ApFaxSetStatus3(var Arg5);

begin
  if not GetSmalHel3(pointer(Arg5), 264) then begin
    ApMiscUpdateApMisc(8);
  end else begin
    with PView50(pointer(Arg5))^ do begin
      FieldCount17 := 0;
      ApFaxSetStatus(FieldPtr19);
      if FieldPtr19=nil then begin
        ApMiscUpdateApMisc(8);
        FreeApFax3(pointer(Arg5));
      end else if not GetSmalHel3(FieldCount17, 8192) then begin
        ApMiscUpdateApMisc(8);
        FreeApFax3(pointer(Arg5));
      end else begin
        ApMiscUpdateApMisc(0);
      end;
    end;
  end;
end;


{ Call FreeApFax and UpdateSmalHel3. }
procedure FreeApFax3(var Arg5);

begin
  with PView51(pointer(Arg5))^ do begin
    FreeApFax(FieldValue50);
    UpdateSmalHel3(FieldValue51, 8192);
  end;
  UpdateSmalHel3(pointer(Arg5), 264);
end;


{ Associate a path with FieldFile. }
function ApFaxAssignFile(Arg5: pointer): word;

begin
  with PView53(Arg5)^ do begin
    with PView52(FieldPtr20)^ do begin
      assign(FieldFile, FieldText3);                                  { Associate the file with its DOS name. }
    end;
    settextbuf(FieldFile, PByte(FieldPtr21)^, 8192);
    reset(FieldFile);
  end;
  ApFaxAssignFile := ioresult;
end;


{ Update FieldWord36, FieldData23, FieldCount18 and call ApFaxUpdateApFax88. }
procedure ApFaxRemoveFile(Arg8: pointer; Arg5: TStr79);
label Branch;
var
  Num25: integer;
  Num7: integer;
  Value7: byte;
  Num18: byte;
  Num19: word;
  Temp40: string;  { argument to readln }
  Value8: byte absolute Temp40;
  Temp41: TFields absolute Temp40;
  Value9: byte absolute Num7;

begin
  with PView56(Arg8)^ do begin
    with PView55(FieldPtr24)^ do begin
      ApFaxUpdateApFax88(Arg8);
      FieldWord36 := 0;
      FieldData23 := UpdateApmiApmo4(Arg5);
      if (FieldValue52=0) and not ApFaxReadBlock(Arg8, 48, boolean(FieldValue53)) then begin
        ApMiscUpdateApMisc(9803);
      end else begin
        ApMiscUpdateApMisc(0);
        if GetApFax5(Arg8, 1, 0)<>0 then begin
          ApMiscUpdateApMisc(2926);
        end else begin
          ApMiscUpdateApMisc(ApFaxAssignFile(Arg8));
          if PortStatus<>0 then begin
            if GetApFax5(Arg8, 0, 1)<>0 then begin
            end;
          end else begin
            ApMiscUpdateApMisc(ApFaxWriteBlock(Arg8, Arg5));
            if PortStatus=0 then begin
              Num18 := 0;
              repeat
                inc(FieldWord36);
                FieldCount18 := 1;
                ApFaxUpdateApFax85(FieldValue54, 16);
                with PView54(@FieldValue54)^ do begin
                  FieldWord35 := 4;
                  if FieldValue53<>0 then begin
                    FieldWord35 := FieldWord35 or 1;
                  end;
                  if FieldWord37=2048 then begin
                    FieldWord35 := FieldWord35 or 2;
                  end;
                end;
                if not ApFaxWriteBlock4(Arg8, FieldValue54, 16, 0) then begin
                  ApMiscUpdateApMisc(160);
                  break;
                end;
                Value7 := 0;
                Num25 := 0;
                if (FieldWord38<>0) and not ApFaxCopyData5(Arg8, FieldWord38) then begin
                  ApMiscUpdateApMisc(160);
                  break;
                end;
                while not eof(FieldFile2) and (Value7=0) do begin     { Check for the end of the file. }
                  if Num18=0 then begin
                    readln(FieldFile2, Temp40);
                  end;
                  Num18 := 0;
                  if ioresult<>0 then begin
                    ApMiscUpdateApMisc(161);
                    goto Branch;
                  end;
                  if (Value8<>0) and (Temp41.f=12) then begin
                    Value7 := 1;
                    delete(Temp40, 1, 1);                             { Remove characters from the string. }
                    Num18 := 1;
                  end else begin
                    for Num7 := 1 to FieldValue55 do begin
                      ApFaxUpdateApFax90(Arg8, Temp40, Value9, 0);
                      if not GetApFax7(Arg8, PByte(FieldPtr22)^, FieldWord39) then begin
                        ApMiscUpdateApMisc(160);
                        goto Branch;
                      end;
                    end;
                    inc(FieldCount18, 1);
                    inc(Num25);
                    if (FieldIndex14>0) and (Num25>=FieldIndex14) then begin
                      Value7 := 1;
                    end;
                    if GetApFax5(Arg8, 0, 0)<>0 then begin
                      ApMiscUpdateApMisc(2926);
                      goto Branch;
                    end;
                  end;
                end;
                { Check for the end of the file. }
                if (eof(FieldFile2) or (Value7<>0)) and ((FieldIndex14>0) and (Num25<FieldIndex14)) then begin
                  for Num7 := Num25 to FieldIndex14-1 do begin
                    if not ApFaxCopyData5(Arg8, FieldValue55) then begin
                      ApMiscUpdateApMisc(160);
                      goto Branch;
                    end;
                  end;
                end;
                ApFaxCopyData4(Arg8, PByte(FieldPtr23)^, Num19);
                if not GetApFax7(Arg8, PByte(FieldPtr23)^, Num19) then begin
                  ApMiscUpdateApMisc(160);
                  break;
                end;
                if GetApFax5(Arg8, 0, 0)<>0 then begin
                  ApMiscUpdateApMisc(2926);
                  break;
                end;
                inc(FieldWord40);
                if ApFaxWriteBlock3(Arg8, FieldWord40, FieldValue54)<>0 then begin
                  ApMiscUpdateApMisc(160);
                  break;
                end;
                if eof(FieldFile2) then begin                         { Check for the end of the file. }
                  if ApFaxWriteBlock2(Arg8)<>0 then begin
                    ApMiscUpdateApMisc(160);
                    break;
                  end;
                  close(FieldData24);
                  if ioresult=0 then begin
                  end;
                  close(FieldFile2);
                  if ioresult=0 then begin
                  end;
                  ApMiscUpdateApMisc(0);
                  if GetApFax5(Arg8, 0, 1)<>0 then begin
                  end;
                  exit;
                end;
              until false;
            end;
Branch:
            erase(FieldData24);                                       { Remove the file from disk. }
            if ioresult=0 then begin
            end;
            close(FieldFile2);
            if ioresult=0 then begin
            end;
            if GetApFax5(Arg8, 0, 1)<>0 then begin
            end;
          end;
        end;
      end;
    end;
  end;
end;


{ Call ApMiscUpdateApMisc and FreeApFax4. }
procedure ApFaxSetStatus4(var Arg5);

begin
  pointer(Arg5) := nil;
  if not GetSmalHel3(pointer(Arg5), 270) then begin
    ApMiscUpdateApMisc(8);
  end else begin
    with PView57(pointer(Arg5))^ do begin
      FieldCount19 := 0;
      if not GetSmalHel3(FieldCount19, 8192) then begin
        FreeApFax4(pointer(Arg5));
      end else begin
        ApFaxUpdateApFax85(FieldValue56, 128);
        ApMiscUpdateApMisc(0);
      end;
    end;
  end;
end;


{ Call UpdateSmalHel3. }
procedure FreeApFax4(var Arg5);
var
  Num6: TByteArray4;

begin
  UpdateSmalHel3(PFields8(longint(Arg5))^.f, 8192);
  UpdateSmalHel3(longint(Arg5), 270);
end;


{ Set the result to false or true. }
function GetApFax8(Arg5: pointer): boolean;

begin
  with PView61(Arg5)^ do begin
    with PView60(FieldPtr25)^ do begin
      with PView59(FieldPtr26)^ do begin
        GetApFax8 := false;
        with PView58(@FieldValue60)^ do begin
          if (FieldValue57<>10) or (FieldValue58<>1) then begin
            exit;
          end;
          if FieldValue59<>1 then begin
            exit;
          end;
          if FieldWord41-FieldWord42>FieldWord43 then begin
            exit;
          end;
        end;
      end;
    end;
  end;
  GetApFax8 := true;
end;


{ Read a block from FieldData25. }
procedure ApFaxReadBlock8(Arg8: pointer; var Arg5);
var
  Num: integer;
  Value10: byte;
  Num6: byte;
  Value11: byte;
  Temp: boolean;  { temp }

begin
  with PView64(Arg8)^ do begin
    with PView63(FieldPtr28)^ do begin
      with PView62(FieldPtr29)^ do begin
        ApMiscUpdateApMisc(0);
        Value11 := 0;
        Num := 0;
        while (FieldCount20>0) and (Num<FieldWord44) do begin
          if FieldWord45>=FieldWord46 then begin
            { Read the next block. }
            blockread(FieldData25, PByte(FieldPtr27)^, 8192, FieldWord46);
            ApMiscUpdateApMisc(ioresult);
            if PortStatus<>0 then begin
              exit;
            end;
            if FieldWord46>FieldCount20 then begin
              FieldWord46 := FieldWord47;
            end;
            FieldWord45 := 0;
          end;
          Value10 := PByteArray2(FieldPtr27)^[FieldWord45];
          inc(FieldWord45);
          if Value11<>0 then begin
            Value10 := not Value10;
            if Num6+Num<2048 then begin
              if FieldValue61<=3 then begin
                Temp := Num6+Num<=FieldWord48;
              end else begin
                Temp := true;
              end;
              if Temp then begin
                fillchar(TByteArray2(Arg5)[Num], Num6, Value10);      { Initialise the work area. }
              end;
            end;
            inc(Num, Num6);
            Value11 := 0;
          end else if Value10 and 192=192 then begin
            Num6 := Value10 and 63;
            Value11 := 1;
          end else begin
            if Num<2048 then begin
              TByteArray2(Arg5)[Num] := not Value10;
            end;
            inc(Num);
          end;
          dec(FieldCount20, 1);
        end;
      end;
    end;
  end;
end;


{ Update FieldFlag, Temp, FieldWord51 and call ApMiscUpdateApMisc. }
procedure ApFaxSetStatus5(Arg5: pointer);
var
  Num: integer;
  Num6: word;
  Temp: word;  { temp }
  Num2: word;

begin
  with PView69(Arg5)^ do begin
    with PView68(FieldPtr32)^ do begin
      with PView67(FieldPtr33)^ do begin
        if not GetApFax8(Arg5) then begin
          ApMiscUpdateApMisc(9973);
        end else begin
          with PView65(@FieldValue62)^ do begin
            Num6 := FieldWord49-FieldWord50+1;
          end;
          if FlagIsSet(FieldWord53, 1) then begin                     { Test the selected bits. }
            FieldFlag := (FieldValue63=0) and (Num6 shl 1<=FieldWord54-FieldWord55);
          end;
          Temp := 0;
          if FlagIsSet(FieldWord53, 2) and (FieldWord54-Num6>=16) then begin
            if FieldFlag then begin
              Temp := (FieldWord54-Num6 shl 1) div 32;
            end else begin
              Temp := (FieldWord54-Num6) div 16;
            end;
          end;
          ApFaxUpdateApFax85(FieldValue64, 16);
          with PView66(@FieldValue64)^ do begin
            FieldWord51 := 4;
            if FieldValue63<>0 then begin
              FieldWord51 := FieldWord51 or 1;
            end;
            if FieldWord54=2048 then begin
              FieldWord51 := FieldWord51 or 2;
            end;
          end;
          if not ApFaxWriteBlock4(Arg5, FieldValue64, 16, 0) then begin
            ApMiscUpdateApMisc(160);
          end else if (FieldWord56<>0) and not ApFaxCopyData5(Arg5, FieldWord56) then begin
            ApMiscUpdateApMisc(160);
          end else begin
            Num := 0;
            FieldCount21 := -65535;
            while (FieldCount22>0) and ((PortStatus=0) and (FieldWord52<>0)) do begin
              ApFaxUpdateApFax85(PByte(FieldPtr30)^, 2048);
              ApFaxReadBlock8(Arg5, PByte(FieldPtr30)^);
              if FieldWord52<>0 then begin
                Num2 := Num6 div 8;
                if (Temp<>0) and (Temp+Num2<2048) then begin
                  { Copy the data to the destination. }
                  move(PByte(FieldPtr30)^, PByteArray2(FieldPtr30)^[Temp], Num6 div 8);
                  ApFaxUpdateApFax85(PByte(FieldPtr30)^, Temp);
                end;
                ApFaxClearBuffer4(Arg5, PByte(FieldPtr30)^);
                if not GetApFax7(Arg5, PByte(FieldPtr31)^, FieldWord57) then begin
                  ApMiscUpdateApMisc(160);
                  exit;
                end;
                inc(Num);
                if Num>=FaxArea then begin
                  inc(FieldCount23, 1);
                  Num := 0;
                  if GetApFax5(Arg5, 0, 0)<>0 then begin
                    ApMiscUpdateApMisc(2926);
                    exit;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;


{ Leave state unchanged; this entry has an empty body. }
function ApFaxReadBlock9(Arg5: pointer): word;
var
  Num6: word;

begin
end;


{ Update FieldCount24, FieldPtr34 and call ApMiscUpdateApMisc. }
procedure ApFaxSetStatus6(var Arg5);

begin
  if not GetSmalHel3(pointer(Arg5), 8) then begin
    ApMiscUpdateApMisc(8);
  end else begin
    with PView70(pointer(Arg5))^ do begin
      FieldCount24 := 0;
      FieldPtr34 := nil;
      ApFaxSetStatus4(FieldCount24);
      if PortStatus<>0 then begin
        FreeApFax5(pointer(Arg5));
      end else begin
        ApFaxSetStatus(FieldPtr34);
        if FieldPtr34=nil then begin
          FreeApFax5(pointer(Arg5));
          ApMiscUpdateApMisc(8);
        end else begin
          ApMiscUpdateApMisc(0);
        end;
      end;
    end;
  end;
end;


{ Call FreeApFax4 and FreeApFax. }
procedure FreeApFax5(var Arg5);

begin
  with PView71(pointer(Arg5))^ do begin
    FreeApFax4(FieldValue65);
    FreeApFax(FieldValue66);
  end;
  UpdateSmalHel3(pointer(Arg5), 8);
end;


{ Update FieldWord58, FieldData27, FieldValue68 and call ApFaxUpdateApFax88. }
procedure ApFaxRemoveFile2(Arg8: pointer; Arg5: TStr79);
var
  Num25: word;

begin
  with PView74(Arg8)^ do begin
    with PView73(FieldPtr36)^ do begin
      with PView72(FieldPtr37)^ do begin
        ApFaxUpdateApFax88(Arg8);
        FieldWord58 := 1;
        FieldData27 := UpdateApmiApmo4(Arg5);
        FieldData27 := ApmiApmoGetApmiApmo3(FieldData27, 'PCX');
        ApMiscUpdateApMisc(0);
        if GetApFax5(Arg8, 1, 0)<>0 then begin
          ApMiscUpdateApMisc(2926);
        end else begin
          ApMiscUpdateApMisc(ApFaxReadBlock9(Arg8));
          if PortStatus<>0 then begin
            if GetApFax5(Arg8, 0, 1)<>0 then begin
            end;
          end else begin
            ApMiscUpdateApMisc(ApFaxWriteBlock(Arg8, Arg5));
            if PortStatus=0 then begin
              ApFaxSetStatus5(Arg8);
              if PortStatus=0 then begin
                ApFaxCopyData4(Arg8, PByte(FieldPtr35)^, Num25);
                if not GetApFax7(Arg8, PByte(FieldPtr35)^, Num25) then begin
                  ApMiscUpdateApMisc(160);
                end else begin
                  inc(FieldWord59);
                  if ApFaxWriteBlock3(Arg8, FieldWord59, FieldValue67)<>0 then begin
                    ApMiscUpdateApMisc(160);
                  end else if ApFaxWriteBlock2(Arg8)<>0 then begin
                    ApMiscUpdateApMisc(160);
                  end else if GetApFax5(Arg8, 0, 0)<>0 then begin
                    ApMiscUpdateApMisc(2926);
                  end else begin
                    ApMiscUpdateApMisc(0);
                    close(FieldData26);                               { Release the file handle. }
                    if ioresult=0 then begin
                    end;
                    close(FieldData28);
                    if ioresult=0 then begin
                    end;
                    FieldValue68 := 0;
                    exit;
                  end;
                end;
              end;
            end;
            close(FieldData28);                                       { Release the file handle. }
            erase(FieldData28);
            if ioresult=0 then begin
            end;
            close(FieldData26);
            if ioresult=0 then begin
            end;
            if GetApFax5(Arg8, 0, 1)<>0 then begin
            end;
            FieldValue68 := 0;
          end;
        end;
      end;
    end;
  end;
end;


{ Update FieldCount25, FieldPtr38 and call ApMiscUpdateApMisc. }
procedure ApFaxSetStatus7(var Arg5);

begin
  if not GetSmalHel3(pointer(Arg5), 8206) then begin
    ApMiscUpdateApMisc(8);
  end else begin
    with PView75(pointer(Arg5))^ do begin
      FieldCount25 := 0;
      FieldPtr38 := nil;
      ApFaxSetStatus4(FieldCount25);
      if PortStatus<>0 then begin
        FreeApFax6(pointer(Arg5));
      end else begin
        ApFaxSetStatus(FieldPtr38);
        if FieldPtr38=nil then begin
          FreeApFax5(pointer(Arg5));
          ApMiscUpdateApMisc(8);
        end else begin
          ApMiscUpdateApMisc(0);
        end;
      end;
    end;
  end;
end;


{ Call FreeApFax4 and FreeApFax. }
procedure FreeApFax6(var Arg5);

begin
  with PView76(pointer(Arg5))^ do begin
    FreeApFax4(FieldValue69);
    FreeApFax(FieldValue70);
  end;
  UpdateSmalHel3(pointer(Arg5), 8206);
end;


{ Read a block from FieldData29. }
function ApFaxReadBlock10(Arg5: pointer): word;
label Branch2;
var
  Num6: word;
  Temp: word;  { temp }
  Num2: word;
  Num3: word;
  Total: word;  { total }
  Total2: longint;  { total2 }
  Idx: longint;

begin
  with PView79(Arg5)^ do begin
    with PView78(FieldPtr39)^ do begin
      with PView77(FieldPtr40)^ do begin
        FieldCh3 := FaxArea12;
        FaxArea12 := chr(64);
        assign(FieldData29, FieldText4);                              { Associate the file with its DOS name. }
        reset(FieldData29, 1);
        FaxArea12 := FieldCh3;
        Num6 := ioresult;
        if Num6=0 then begin
          blockread(FieldData29, FieldValue71, 4100, Temp);
          Idx := filesize(FieldData29);
          Num6 := ioresult;
          if Num6=0 then begin
            FieldWord60 := 1;
            while FieldData30[FieldWord60]<>nil do begin
              inc(FieldWord60);
            end;
            dec(FieldWord60);
            move(FieldCount26, FieldCount27, FieldWord60*4);          { Copy the data to the destination. }
            if FieldWord60<=1 then begin
            end else begin
              repeat
                Total2 := FieldCount27;
                for Num3 := 2 to FieldWord60 do begin
                  Total := Num3-1;
                  if FieldData31[Total]>FieldData31[Num3] then begin
                    Total2 := FieldData31[Total];
                    FieldData31[Total] := FieldData31[Num3];
                    FieldData31[Num3] := Total2;
                  end;
                end;
              until Total2=FieldCount27;
              for Num2 := 1 to FieldWord60-1 do begin
                FieldData31[Num2] := FieldData31[Num2+1]-FieldData31[Num2];
              end;
              FieldData31[FieldWord60] := Idx-FieldData31[FieldWord60];
              goto Branch2;
            end;
            FieldCount27 := filesize(FieldData29)-FieldCount26+1;     { Get the file length in records. }
          end;
        end;
      end;
    end;
  end;
Branch2:
  ApFaxReadBlock10 := Num6;
end;


{ Read a block from FieldData32. }
procedure ApFaxReadBlock11(Arg8: pointer; Arg5: TStr79);
label Branch3;
var
  Num25: word;

begin
  with PView82(Arg8)^ do begin
    with PView81(FieldPtr42)^ do begin
      with PView80(FieldPtr43)^ do begin
        ApFaxUpdateApFax88(Arg8);
        FieldData33 := UpdateApmiApmo4(Arg5);
        FieldData33 := ApmiApmoGetApmiApmo3(FieldData33, 'DCX');
        ApMiscUpdateApMisc(0);
        if GetApFax5(Arg8, 1, 0)<>0 then begin
          ApMiscUpdateApMisc(2926);
        end else begin
          ApMiscUpdateApMisc(ApFaxReadBlock10(Arg8));
          if PortStatus<>0 then begin
            if GetApFax5(Arg8, 0, 1)<>0 then begin
            end;
          end else if FieldCount30<>987654321 then begin
            ApMiscUpdateApMisc(9973);
          end else begin
            ApMiscUpdateApMisc(ApFaxWriteBlock(Arg8, Arg5));
            if PortStatus=0 then begin
              FieldWord61 := 1;
              while FieldData35[FieldWord61]<>nil do begin
                FieldCount29 := 1;
                if GetApFax5(Arg8, 0, 0)<>0 then begin
                  ApMiscUpdateApMisc(2926);
                  goto Branch3;
                end;
                { Position the file before the next transfer. }
                seek(FieldData32, longint(FieldData35[FieldWord61]));
                blockread(FieldData32, FieldValue72, 128);
                ApMiscUpdateApMisc(ioresult);
                if PortStatus<>0 then begin
                  goto Branch3;
                end;
                FieldCount28 := FieldData36[FieldWord61]-128;
                ApFaxSetStatus5(Arg8);
                if PortStatus<>0 then begin
                  goto Branch3;
                end;
                ApFaxCopyData4(Arg8, PByte(FieldPtr41)^, Num25);
                if not GetApFax7(Arg8, PByte(FieldPtr41)^, Num25) then begin
                  ApMiscUpdateApMisc(160);
                  goto Branch3;
                end;
                inc(FieldWord62);
                if ApFaxWriteBlock3(Arg8, FieldWord62, FieldValue73)<>0 then begin
                  ApMiscUpdateApMisc(160);
                  goto Branch3;
                end;
                inc(FieldWord61);
              end;
              dec(FieldWord61);
              ApMiscUpdateApMisc(ApFaxWriteBlock2(Arg8));
              if PortStatus<>0 then begin
                goto Branch3;
              end;
              close(FieldData32);                                     { Release the file handle. }
              if ioresult=0 then begin
              end;
              close(FieldData34);
              if ioresult=0 then begin
              end;
              ApMiscUpdateApMisc(0);
              FieldValue74 := 0;
              if GetApFax5(Arg8, 0, 1)<>0 then begin
              end;
            end else begin
Branch3:
              close(FieldData32);                                     { Release the file handle. }
              if ioresult=0 then begin
              end;
              close(FieldData34);
              if ioresult=0 then begin
              end;
              erase(FieldData34);
              if ioresult=0 then begin
              end;
              FieldValue74 := 0;
              if GetApFax5(Arg8, 0, 1)<>0 then begin
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;


{ Update FieldCount31, FieldWord63, FieldWord64 and call ApMiscUpdateApMisc. }
procedure ApFaxSetStatus8(var Arg5);

begin
  if not GetSmalHel3(pointer(Arg5), 180) then begin
    ApMiscUpdateApMisc(8);
  end else begin
    with PView83(pointer(Arg5))^ do begin
      FieldCount31 := 0;
      ApFaxSetStatus(FieldPtr44);
      if FieldPtr44=nil then begin
        FreeApFax7(pointer(Arg5));
        ApMiscUpdateApMisc(8);
      end else if not GetSmalHel3(FieldCount31, 8192) then begin
        ApMiscUpdateApMisc(8);
        FreeApFax7(pointer(Arg5));
      end else begin
        FieldWord63 := 0;
        FieldWord64 := 0;
        FieldWord65 := 0;
        FieldWord66 := 0;
        FieldWord67 := 1;
        FieldWord68 := 0;
        FieldCount32 := 0;
        FieldCount33 := 0;
        FieldCount34 := 0;
        FieldCount35 := 0;
        ApMiscUpdateApMisc(0);
      end;
    end;
  end;
end;


{ Call FreeApFax and UpdateSmalHel3. }
procedure FreeApFax7(var Arg5);

begin
  with PView84(pointer(Arg5))^ do begin
    FreeApFax(FieldValue75);
    UpdateSmalHel3(FieldValue76, 8192);
  end;
  UpdateSmalHel3(pointer(Arg5), 180);
end;


{ Associate a path with FieldData37. }
function ApFaxSetReset9(Arg5: pointer): word;
var
  Num6: word;

begin
  with PView86(Arg5)^ do begin
    with PView85(FieldPtr45)^ do begin
      FieldWord69 := 0;
      FieldWord70 := 65535;
      FieldCh4 := FaxArea12;
      FaxArea12 := chr(64);
      assign(FieldData37, FieldText5);                                { Associate the file with its DOS name. }
      reset(FieldData37, 1);
      FaxArea12 := FieldCh4;
    end;
  end;
  Num6 := ioresult;
  ApFaxSetReset9 := Num6;
end;


{ Position the file cursor in FieldData38. }
function ApFaxSeekFile(Arg8: pointer; Arg5: longint): boolean;

begin
  with PView88(Arg8)^ do begin
    with PView87(FieldPtr46)^ do begin
    end;
    seek(FieldData38, Arg5);                                          { Position the file before the next transfer. }
    ApMiscUpdateApMisc(ioresult);
    ApFaxSeekFile := PortStatus=0;
    FieldWord71 := 0;
    FieldWord72 := 999;
  end;
end;


{ Read a block from FieldData39. }
function ApFaxReadBlock12(Arg5: pointer): byte;

begin
  with PView90(Arg5)^ do begin
    with PView89(FieldPtr47)^ do begin
    end;
    ApMiscUpdateApMisc(0);
    if FieldWord73>=FieldWord74 then begin
      { Read the next block. }
      blockread(FieldData39, PByte(FieldPtr48)^, 8192, FieldWord74);
      ApMiscUpdateApMisc(ioresult);
      FieldWord73 := 0;
    end;
    ApFaxReadBlock12 := PByteArray2(FieldPtr48)^[FieldWord73];
    inc(FieldWord73);
  end;
end;


{ Set the result to Value10+Num6 shl 8 or Num6+Value10 shl 8. }
function ApFaxGetApFax29(Arg5: pointer): word;
var
  Value10: byte;
  Num6: byte;

begin
  with PView92(Arg5)^ do begin
    with PView91(FieldPtr49)^ do begin
    end;
    Value10 := ApFaxReadBlock12(Arg5);
    Num6 := ApFaxReadBlock12(Arg5);
    if FieldValue77<>0 then begin
      ApFaxGetApFax29 := Value10+Num6 shl 8;
    end else begin
      ApFaxGetApFax29 := Num6+Value10 shl 8;
    end;
  end;
end;


{ Update Temp. }
function ApFaxGetApFax30(Arg5: pointer): longint;
var
  Value11: byte;
  Temp: byte;  { temp }
  Value12: byte;
  Num2: byte;

begin
  with PView94(Arg5)^ do begin
    with PView93(FieldPtr50)^ do begin
    end;
    Value11 := ApFaxReadBlock12(Arg5);
    Temp := ApFaxReadBlock12(Arg5);
    Value12 := ApFaxReadBlock12(Arg5);
    Num2 := ApFaxReadBlock12(Arg5);
    if FieldValue78<>0 then begin
      ApFaxGetApFax30 := word(Value11)+(longint(word(Num2)) shl 24+longint(word(Value12)) shl 16+longint(word(Temp)) shl
  8);
    end else begin
      ApFaxGetApFax30 := word(Num2)+(longint(word(Value11)) shl 24+longint(word(Temp)) shl 16+longint(word(Value12)) shl
  8);
    end;
  end;
end;


{ Update FieldValue79, FieldWord75. }
function GetApFax11(Arg5: pointer): boolean;
var
  Num: byte;
  Value10: byte;
  Num6: TByteArray1;
  Num2: longint;

begin
  with PView96(Arg5)^ do begin
    with PView95(FieldPtr51)^ do begin
    end;
    GetApFax11 := false;
    Num := ApFaxReadBlock12(Arg5);
    Value10 := ApFaxReadBlock12(Arg5);
    if (Num=73) and (Value10=73) then begin
      FieldValue79 := 1;
    end else if (Num=77) and (Value10=77) then begin
      FieldValue79 := 0;
    end else begin
      exit;
    end;
    FieldWord75 := ApFaxGetApFax29(Arg5);
    if FieldWord75<>42 then begin
      exit;
    end;
  end;
  Num2 := ApFaxGetApFax30(Arg5);
  if (Num2>0) and ApFaxSeekFile(Arg5, Num2) then begin
    GetApFax11 := true;
  end;
end;


{ Dispatch on Num2 and call ApMiscUpdateApMisc. }
function RunApFax10(Arg5: pointer): longint;
var
  Temp: word;  { temp }
  Num2: word;
  Total: longint;  { total }
  Total2: longint;  { total2 }
  Num26: word absolute Total2;

  { Dispatch on Num2 and call ApMiscUpdateApMisc. }
  function ApFaxSetStatus9(Arg14: word): word;
  var
    Temp7: TByteArray4;  { temp7 }

  begin
    with PView97(PPointer(Arg5)^)^ do begin
    end;
    if Arg14 and 7<>0 then begin
      ApFaxSetStatus9 := Arg14 shr 3+1;
    end else begin
      ApFaxSetStatus9 := Arg14 shr 3;
    end;
  end;


begin
  with PView99(Arg5)^ do begin
    with PView98(FieldPtr52)^ do begin
    end;
    if PortStatus=0 then begin
      Temp := ApFaxGetApFax29(Arg5);
      Num2 := ApFaxGetApFax29(Arg5);
      case Num2 of
        3: begin
          Total := ApFaxGetApFax29(Arg5);
          if ApFaxGetApFax29(Arg5)=0 then begin
          end;
          Total2 := ApFaxGetApFax29(Arg5);
          if ApFaxGetApFax29(Arg5)=0 then begin
          end;
        end;
        4: begin
          Total := ApFaxGetApFax30(Arg5);
          Total2 := ApFaxGetApFax30(Arg5);
        end;
      else
        Total := ApFaxGetApFax30(Arg5);
        Total2 := ApFaxGetApFax30(Arg5);
      end;
      case Temp of
        255: begin
          FieldWord76 := Num26;
        end;
        256: begin
          FieldWord77 := Num26;
          FieldWord78 := ApFaxSetStatus9(FieldWord77)-1;
          FieldValue80 := FaxLeftMaskView[FieldWord77 mod 8];
        end;
        257: begin
          FieldWord79 := Num26;
        end;
        278: begin
          if Num2=4 then begin
            FieldCount36 := Total2;
          end else begin
            FieldCount36 := Total2 and 65535;
          end;
        end;
        273: begin
          if Num2=4 then begin
            FieldCount37 := Total2;
            FieldCount38 := Total;
          end else begin
            FieldCount37 := Total2 and 65535;
            FieldCount38 := Total and 65535;
          end;
        end;
        259: begin
          FieldWord80 := Num26;
          if (FieldWord80<>1) and (FieldWord80<>32773) then begin
            ApMiscUpdateApMisc(9973);
          end;
        end;
        262: begin
          FieldWord81 := Num26;
        end;
        258: begin
          if Total2<>1 then begin
            ApMiscUpdateApMisc(9973);
          end;
        end;
        279: begin
          FieldCount39 := Total2;
        end;
      else
      end;
      RunApFax10 := Total;
    end;
  end;
end;


{ Update Temp. }
function ApFaxCheckStatus(Arg5: pointer): boolean;
var
  Num: TByteArray1;
  Num6: word;
  Temp: word;  { temp }

begin
  with PView101(Arg5)^ do begin
    with PView100(FieldPtr53)^ do begin
      ApFaxCheckStatus := false;
      Num6 := ApFaxGetApFax29(Arg5);
      for Temp := 1 to Num6 do begin
        if RunApFax10(Arg5)=0 then begin
        end;
        if PortStatus<>0 then begin
          exit;
        end;
      end;
      if (FieldWord82=0) or ((FieldWord83=0) or (FieldPtr54=nil)) then begin
        exit;
      end;
      ApFaxCheckStatus := true;
    end;
  end;
end;


{ Call TByteArray2 and fillchar. }
procedure ApFaxClearBuffer5(Arg8: pointer; var Arg5);
var
  Num: word;
  Value10: byte;
  Num6: byte;

begin
  with PView103(Arg8)^ do begin
    with PView102(FieldPtr55)^ do begin
      if FieldWord84=1 then begin
        for Num := 0 to FieldWord85 do begin
          TByteArray2(Arg5)[Num] := ApFaxReadBlock12(Arg8);
        end;
      end else if FieldWord84=32773 then begin
        Num := 0;
        while Num<FieldWord85 do begin
          Value10 := ApFaxReadBlock12(Arg8);
          if Value10>128 then begin
            Value10 := not Value10+1+1;
            Num6 := ApFaxReadBlock12(Arg8);
            if Value10+Num<2048 then begin
              fillchar(TByteArray2(Arg5)[Num], Value10, Num6);        { Initialise the work area. }
            end;
            inc(Num, Value10);
          end else begin
            Value10 := Value10+1;
            while Value10>0 do begin
              if Num<2048 then begin
                TByteArray2(Arg5)[Num] := ApFaxReadBlock12(Arg8);
              end;
              inc(Num);
              dec(Value10);
            end;
          end;
        end;
      end;
      if FieldWord86>0 then begin
        for Num := 0 to FieldWord85 do begin
          TByteArray2(Arg5)[Num] := not TByteArray2(Arg5)[Num];
          if Num=FieldWord85 then begin
            TByteArray2(Arg5)[Num] := TByteArray2(Arg5)[Num] and FieldValue81;
          end;
        end;
      end;
    end;
  end;
end;


{ Call ApMiscUpdateApMisc and PFields12. }
procedure ApFaxSetStatus10(Arg5: pointer);
var
  Num: word;
  Num6: word;

begin
  with PView105(Arg5)^ do begin
    with PView104(FieldPtr56)^ do begin
    end;
    Num := FieldCount40*8;
    if not GetSmalHel3(FieldPtr57, Num) then begin
      ApMiscUpdateApMisc(8);
    end else if ApFaxSeekFile(Arg5, FieldCount41) then begin
      Num6 := 1;
      while (Num6<=FieldCount40) and (PortStatus=0) do begin
        PFields12(FieldPtr57)^.f[Num6].a := ApFaxGetApFax30(Arg5);
        inc(Num6);
      end;
      if PortStatus<>0 then begin
        exit;
      end;
      if not ApFaxSeekFile(Arg5, FieldCount42) then begin
        exit;
      end;
      Num6 := 1;
      while (Num6<=FieldCount40) and (PortStatus=0) do begin
        PItems5(FieldPtr57)^[Num6].a := ApFaxGetApFax30(Arg5);
        inc(Num6);
      end;
    end;
  end;
end;


{ Update FieldWord91, FieldData40, FieldWord90 and call ApFaxUpdateApFax88. }
procedure RunApFax11(Arg8: pointer; Arg5: TStr79);
label Branch4;
var
  Num25: integer;
  Num7: TByteArray2;
  Num18: word;
  Idx5: longint;
  Temp18: TByteArray4;  { temp18 }
  Addr2: word;  { addr2 }
  Num20: word;
  Num27: word;
  Num28: word absolute Idx5;

  { Update FieldWord91, FieldData40, FieldWord90 and call ApFaxUpdateApFax85. }
  procedure ApFaxRemoveFile3;
  var
    Num15: word;

  begin
    with PView107(Arg8)^ do begin
      with PView106(FieldPtr60)^ do begin
        Num25 := 0;
        for Num15 := 0 to FieldWord88-1 do begin
          ApFaxUpdateApFax85(PByte(FieldPtr58)^, 2048);
          ApFaxClearBuffer5(Arg8, PByte(FieldPtr58)^);
          Num20 := FieldWord89 div 8+word(shortint(FieldWord89 mod 8<>0));
          if (Addr2<>0) and (Addr2+Num20<2048) then begin
            { Copy the data to the destination. }
            move(PByte(FieldPtr58)^, PByteArray2(FieldPtr58)^[Addr2], Num20);
            ApFaxUpdateApFax85(PByte(FieldPtr58)^, Addr2);
          end;
          ApFaxClearBuffer4(Arg8, PByte(FieldPtr58)^);
          if not GetApFax7(Arg8, PByte(FieldPtr59)^, FieldWord87) then begin
            ApMiscUpdateApMisc(160);
            exit;
          end;
          inc(Num25);
          if Num25>=FaxArea then begin
            inc(FieldCount43, 1);
            Num25 := 0;
            if GetApFax5(Arg8, 0, 0)<>0 then begin
              ApMiscUpdateApMisc(2926);
              exit;
            end;
          end;
        end;
      end;
    end;
  end;


begin
  with PView110(Arg8)^ do begin
    with PView109(FieldPtr62)^ do begin
      ApFaxUpdateApFax88(Arg8);
      FieldWord91 := 1;
      FieldData40 := UpdateApmiApmo4(Arg5);
      FieldData40 := ApmiApmoGetApmiApmo3(FieldData40, 'TIF');
      ApMiscUpdateApMisc(0);
      if GetApFax5(Arg8, 1, 0)<>0 then begin
        ApMiscUpdateApMisc(2926);
      end else begin
        ApMiscUpdateApMisc(ApFaxSetReset9(Arg8));
        if PortStatus<>0 then begin
          if GetApFax5(Arg8, 0, 1)<>0 then begin
          end;
        end else begin
          if not GetApFax11(Arg8) or not ApFaxCheckStatus(Arg8) then begin
            ApMiscUpdateApMisc(9973);
          end else begin
            if FieldCount44>1 then begin
              ApFaxSetStatus10(Arg8);
              if PortStatus<>0 then begin
                goto Branch4;
              end;
            end;
            ApMiscUpdateApMisc(ApFaxWriteBlock(Arg8, Arg5));
            if PortStatus=0 then begin
              ApFaxUpdateApFax85(FieldValue82, 16);
              with PView108(@FieldValue82)^ do begin
                FieldWord90 := 4;
                if FieldValue83<>0 then begin
                  FieldWord90 := FieldWord90 or 1;
                end;
                if FieldWord92=2048 then begin
                  FieldWord90 := FieldWord90 or 2;
                end;
              end;
              if not ApFaxWriteBlock4(Arg8, FieldValue82, 16, 0) then begin
                ApMiscUpdateApMisc(160);
              end else if (FieldWord93<>0) and not ApFaxCopyData5(Arg8, FieldWord93) then begin
                ApMiscUpdateApMisc(160);
              end else begin
                if FlagIsSet(FieldWord94, 1) then begin               { Test the selected bits. }
                  FieldFlag2 := (FieldValue83=0) and (FieldWord97 shl 1<=FieldWord92-FieldWord95);
                end;
                Addr2 := 0;
                if FlagIsSet(FieldWord94, 2) and (FieldWord92-FieldWord97>=16) then begin
                  if FieldFlag2 then begin
                    Addr2 := (FieldWord92-FieldWord97 shl 1) div 32;
                  end else begin
                    Addr2 := (FieldWord92-FieldWord97) div 16;
                  end;
                end;
                Num25 := 0;
                if FieldCount44=1 then begin
                  if not ApFaxSeekFile(Arg8, FieldCount45+FieldCount46) then begin
                    goto Branch4;
                  end;
                  ApFaxRemoveFile3;
                  if PortStatus<>0 then begin
                    goto Branch4;
                  end;
                end else begin
                  for Idx5 := 1 to FieldCount44 do begin
                    if not ApFaxSeekFile(Arg8, PItems5(FieldPtr63)^[Num28].a) then begin
                      goto Branch4;
                    end;
                    FieldWord98 := PFields12(FieldPtr63)^.f[Num28].a div FieldWord99;
                    if PFields12(FieldPtr63)^.f[Num28].a mod FieldWord99<>0 then begin
                      inc(FieldWord98);
                    end;
                    ApFaxRemoveFile3;
                    if PortStatus<>0 then begin
                      goto Branch4;
                    end;
                  end;
                  Num27 := FieldCount44*8;
                  UpdateSmalHel3(FieldPtr63, Num27);
                end;
                ApFaxCopyData4(Arg8, PByte(FieldPtr61)^, Num18);
                if not GetApFax7(Arg8, PByte(FieldPtr61)^, Num18) then begin
                  ApMiscUpdateApMisc(160);
                end else begin
                  inc(FieldWord96);
                  if ApFaxWriteBlock3(Arg8, FieldWord96, FieldValue82)<>0 then begin
                    ApMiscUpdateApMisc(160);
                  end else if ApFaxWriteBlock2(Arg8)<>0 then begin
                    ApMiscUpdateApMisc(160);
                  end else if GetApFax5(Arg8, 0, 0)<>0 then begin
                    ApMiscUpdateApMisc(2926);
                  end else begin
                    ApMiscUpdateApMisc(0);
                  end;
                end;
              end;
            end;
          end;
Branch4:
          if PortStatus<>0 then begin
            erase(FieldData41);                                       { Remove the file from disk. }
          end else begin
            close(FieldData41);
          end;
          if ioresult=0 then begin
          end;
          close(FieldData42);
          if ioresult=0 then begin
          end;
          if GetApFax5(Arg8, 0, 1)<>0 then begin
          end;
        end;
      end;
    end;
  end;
end;


{ Fill the buffer at FieldValue84. }
procedure ApFaxClearApFax18(var Arg5);

begin
  if not GetSmalHel3(pointer(Arg5), 194) then begin
    ApMiscUpdateApMisc(8);
  end else begin
    with PView111(pointer(Arg5))^ do begin
      ApFaxSetStatus(FieldPtr64);
      if FieldPtr64=nil then begin
        ApFaxUpdateApFax92(pointer(Arg5));
        ApMiscUpdateApMisc(8);
      end else begin
        FieldWord100 := 0;
        FieldWord101 := 0;
        FieldCount47 := 0;
        fillchar(FieldValue84, 14, 0);                                { Initialise the work area. }
        fillchar(FieldValue85, 40, 0);
      end;
    end;
  end;
end;


{ Call FreeApFax and UpdateSmalHel3. }
procedure ApFaxUpdateApFax92(var Arg5);

begin
  FreeApFax(PByte(pointer(Arg5))^);
  UpdateSmalHel3(pointer(Arg5), 194);
end;


{ Update FieldWord103, FieldData43, FieldWord102 and call ApFaxUpdateApFax88. }
procedure ApFaxCloseClose12(Arg8: pointer; Arg5: TStr79);
label Branch5;
var
  Num25: word;
  Num7: word;
  Num18: word;

begin
  with PView114(Arg8)^ do begin
    with PView113(FieldPtr67)^ do begin
      ApFaxUpdateApFax88(Arg8);
      FieldWord103 := 1;
      FieldData43 := ApmiApmoGetApmiApmo3(UpdateApmiApmo4(Arg5), 'BMP');
      ApMiscUpdateApMisc(0);
      if GetApFax5(Arg8, 1, 0)<>0 then begin
        ApMiscUpdateApMisc(2926);
      end else begin
        ApMiscUpdateApMisc(ApFaxGetApFax34(Arg8));
        if PortStatus<>0 then begin
          if GetApFax5(Arg8, 0, 1)<>0 then begin
          end;
        end else begin
          ApMiscUpdateApMisc(ApFaxWriteBlock(Arg8, Arg5));
          if PortStatus=0 then begin
            ApFaxUpdateApFax85(FieldValue86, 16);
            with PView112(@FieldValue86)^ do begin
              FieldWord102 := 4;
              if FieldValue87<>0 then begin
                FieldWord102 := FieldWord102 or 1;
              end;
              if FieldWord104=2048 then begin
                FieldWord102 := FieldWord102 or 2;
              end;
            end;
            if not ApFaxWriteBlock4(Arg8, FieldValue86, 16, 0) then begin
              ApMiscUpdateApMisc(160);
              goto Branch5;
            end;
            if (FieldWord105<>0) and not ApFaxCopyData5(Arg8, FieldWord105) then begin
              ApMiscUpdateApMisc(160);
              goto Branch5;
            end;
            if FlagIsSet(FieldWord106, 1) then begin                  { Test the selected bits. }
              FieldFlag3 := (FieldValue87=0) and (FieldWord104-FieldWord107>=FieldCount49*2);
            end;
            Num25 := 0;
            if FlagIsSet(FieldWord106, 2) and (FieldWord104-FieldCount49>=16) then begin
              if FieldFlag3 then begin
                Num25 := (FieldWord104-FieldCount49*2) div 32;
              end else begin
                Num25 := (FieldWord104-FieldCount49) div 16;
              end;
            end;
            Num18 := 0;
            FieldCount48 := 1;
            while FieldCount50<>FieldCount51 do begin
              ApFaxSeekApFax4(Arg8, PByte(FieldPtr65)^);
              if PortStatus<>0 then begin
                goto Branch5;
              end;
              if (Num25<>0) and (Num25+FieldWord110<2048) then begin
                { Copy the data to the destination. }
                move(PByte(FieldPtr65)^, PByteArray2(FieldPtr65)^[Num25], FieldWord110);
                ApFaxUpdateApFax85(PByte(FieldPtr65)^, Num25);
              end;
              ApFaxClearBuffer4(Arg8, PByte(FieldPtr65)^);
              if not GetApFax7(Arg8, PByte(FieldPtr66)^, FieldWord108) then begin
                ApMiscUpdateApMisc(160);
                goto Branch5;
              end;
              inc(Num18);
              if Num18>=FaxArea then begin
                inc(FieldCount48, 1);
                Num18 := 0;
                if GetApFax5(Arg8, 0, 0)<>0 then begin
                  ApMiscUpdateApMisc(2926);
                  exit;
                end;
              end;
            end;
            ApFaxCopyData4(Arg8, PByte(FieldPtr65)^, Num7);
            if not GetApFax7(Arg8, PByte(FieldPtr65)^, Num7) then begin
              ApMiscUpdateApMisc(160);
              goto Branch5;
            end;
            inc(FieldWord109);
            if ApFaxWriteBlock3(Arg8, FieldWord109, FieldValue86)<>0 then begin
              ApMiscUpdateApMisc(160);
              goto Branch5;
            end;
            if ApFaxWriteBlock2(Arg8)<>0 then begin
              ApMiscUpdateApMisc(160);
              goto Branch5;
            end;
            if GetApFax5(Arg8, 0, 0)<>0 then begin
              ApMiscUpdateApMisc(2926);
              goto Branch5;
            end;
            close(FieldData44);                                       { Release the file handle. }
            if ioresult<>0 then begin
              ApMiscUpdateApMisc(160);
              goto Branch5;
            end;
            ApMiscUpdateApMisc(0);
            close(FieldData45);
            if ioresult=0 then begin
            end;
            FieldFlag3 := false;
          end else begin
Branch5:
            close(FieldData44);                                       { Release the file handle. }
            if ioresult=0 then begin
            end;
            erase(FieldData44);
            if ioresult=0 then begin
            end;
            close(FieldData45);
            if ioresult=0 then begin
            end;
            if GetApFax5(Arg8, 0, 1)<>0 then begin
            end;
            FieldFlag3 := false;
          end;
        end;
      end;
    end;
  end;
end;


{ Read a block from FieldData46. }
function ApFaxGetApFax34(Arg5: pointer): word;
var
  Num6: word;

  { Read a block from FieldData46. }
  function ReadClose: boolean;

  begin
    with PView115(Arg5)^ do begin
      ReadClose := (PFields13(FieldPtr68)^.f>=FieldCount52) and ((FieldWord111=1) and (FieldWord112=19778));
    end;
  end;


begin
  with PView116(Arg5)^ do begin
    assign(FieldData46, PFields14(FieldCount53)^.f);                  { Associate the file with its DOS name. }
    reset(FieldData46, 1);
    Num6 := ioresult;
    if Num6<>0 then begin
      ApFaxGetApFax34 := Num6;
    end else begin
      blockread(FieldData46, FieldValue88, 14);
      blockread(FieldData46, FieldValue89, 40);
      Num6 := ioresult;
      if Num6<>0 then begin
        ApFaxGetApFax34 := Num6;
        close(FieldData46);                                           { Release the file handle. }
        if ioresult=0 then begin
        end;
      end else if not ReadClose then begin
        ApFaxGetApFax34 := 9973;
        close(FieldData46);
        if ioresult=0 then begin
        end;
      end else begin
        FieldWord113 := FieldCount54 div 8;
        FieldWord114 := (FieldWord113+3) and 65532;
        FieldCount55 := filesize(FieldData46)-FieldWord114;           { Get the file length in records. }
        ApFaxGetApFax34 := 0;
      end;
    end;
  end;
end;


{ Run the assembly loop with CX as the counter. }
procedure ApFaxUpdateApFax93(var Arg9; Arg5: word); assembler;

  asm
    push ds
    lds si,dword ptr Arg9
    xor ax,ax
    mov cx,word ptr Arg5
    shr cx,1
    adc ax,ax
    jcxz @Branch19
  @Branch20:
    not word ptr [si]
    inc si
    inc si
    loop @Branch20
  @Branch19:
    or ax,ax
    je @Branch21
    not byte ptr [si]
  @Branch21:
    pop ds
  end;


{ Read a block from FieldData47. }
procedure ApFaxSeekApFax4(Arg8: pointer; var Arg5);

begin
  with PView117(Arg8)^ do begin
    ApFaxUpdateApFax85(byte(Arg5), 2048);
    seek(FieldData47, FieldCount56);                                  { Position the file before the next transfer. }
    blockread(FieldData47, byte(Arg5), FieldWord115);
    if ioresult<>0 then begin
      ApMiscUpdateApMisc(160);
    end else begin
      dec(FieldCount56, FieldWord116);
      ApFaxUpdateApFax93(byte(Arg5), FieldWord116);
    end;
  end;
end;


{ Update FieldIndex15, FieldIndex16. }
procedure SetApFax10(Arg10: pointer; Arg9: longint; Arg5: word);

begin
  with PView119(Arg10)^ do begin
    inc(FieldIndex17);
    if FieldIndex17>306 then begin
      exit;
    end;
    with PView118(@PItems6(Arg9)^[FieldWord117])^ do begin
      if Arg5=1 then begin
        FieldIndex15 := FieldIndex17;
      end else begin
        FieldIndex16 := FieldIndex17;
      end;
    end;
  end;
end;


{ Update FieldWord118, FieldWord119. }
procedure SetApFax11(Arg7: pointer; Arg8: pointer; Arg9: word; Arg5: word);
var
  Num6: TByteArray4;

begin
  with PView120(@PItems7(Arg8)^[PFields16(Arg7)^.f].a)^ do begin
    FieldWord118 := Arg9;
    FieldWord119 := Arg5;
  end;
end;


{ Call RunApFax and compute the return value. }
function GetApFax12(Arg7: pointer; var Arg8; var Arg5): word;
var
  Num6: word;
  Temp: word;  { temp }

begin
  with PView123(Arg7)^ do begin
    Temp := FieldWord124;
    RunApFax(Temp, FieldWord125);
    for Num6 := 0 to 63 do begin
      with PView121(@TItems6(Arg8)[Num6])^ do begin
        if (Temp=FieldWord120) and (FieldWord125=FieldWord121) then begin
          GetApFax12 := Num6;
          exit;
        end;
      end;
    end;
    for Num6 := 0 to 39 do begin
      with PView122(@TItems6(Arg5)[Num6])^ do begin
        if (Temp=FieldWord122) and (FieldWord125=FieldWord123) then begin
          GetApFax12 := (Num6+1)*64;
          exit;
        end;
      end;
    end;
    if (Temp=FaxArea4) and (FieldWord125=FaxArea5) then begin
      GetApFax12 := 65534;
    end else begin
      GetApFax12 := 65535;
    end;
  end;
end;


{ Dispatch on FieldWord128 and call SetApFax10, SetApFax11. }
procedure DispatchApFax(Arg6: pointer; Arg7: longint; var Arg8; var Arg5);
var
  Num: word;

begin
  with PView124(Arg6)^ do begin
    if FieldWord126<13 then begin
      SetApFax10(Arg6, Arg7, 0);
      inc(FieldWord126);
      FieldWord127 := FieldWord127 shl 1;
      FieldWord128 := GetApFax12(Arg6, byte(Arg8), byte(Arg5));
      case FieldWord128 of
        65534: begin
          SetApFax11(Arg6, pointer(Arg7), 65534, 0);
        end;
        65535: begin
          Num := FieldWord129;
          FieldWord129 := FieldWord130;
          DispatchApFax(Arg6, Arg7, byte(Arg8), byte(Arg5));
          FieldWord129 := Num;
        end;
      else
        SetApFax11(Arg6, pointer(Arg7), 65535, FieldWord128);
      end;
      SetApFax10(Arg6, Arg7, 1);
      FieldWord127 := FieldWord127 or 1;
      FieldWord128 := GetApFax12(Arg6, byte(Arg8), byte(Arg5));
      case FieldWord128 of
        65534: begin
          SetApFax11(Arg6, pointer(Arg7), 65534, 0);
        end;
        65535: begin
          Num := FieldWord129;
          FieldWord129 := FieldWord130;
          DispatchApFax(Arg6, Arg7, byte(Arg8), byte(Arg5));
          FieldWord129 := Num;
        end;
      else
        SetApFax11(Arg6, pointer(Arg7), 65535, FieldWord128);
      end;
      FieldWord127 := FieldWord127 shr 1;
      dec(FieldWord126);
    end;
  end;
end;


{ Update FieldWord131, FieldWord132, FieldWord133 and call ApFaxUpdateApFax85. }
procedure ApFaxSetStatus11(Arg8: pointer; var Arg5);

begin
  with PView125(Arg8)^ do begin
    if GetSmalHel3(pointer(Arg5), 1228) then begin
      ApFaxUpdateApFax85(PByte(pointer(Arg5))^, 1228);
      FieldWord131 := 0;
      FieldWord132 := 0;
      FieldWord133 := 0;
      FieldWord134 := 0;
      ApMiscUpdateApMisc(0);
    end else begin
      ApMiscUpdateApMisc(8);
    end;
  end;
end;


{ Call ApFaxSetStatus11 and DispatchApFax. }
procedure ApFaxCheckStatus2(Arg5: pointer);

begin
  with PView126(Arg5)^ do begin
    ApFaxSetStatus11(Arg5, FieldPtr69);
    if PortStatus<>0 then begin
      exit;
    end;
    DispatchApFax(Arg5, longint(FieldPtr69), FaxWhiteTerm, FaxWhiteMakeup);
    PFields17(FieldPtr69)^.f := 11;
    ApFaxSetStatus11(Arg5, FieldPtr70);
    if PortStatus<>0 then begin
      exit;
    end;
    DispatchApFax(Arg5, longint(FieldPtr70), FaxBlackTerm, FaxBlackMakeup);
    PFields17(FieldPtr70)^.f := 11;
  end;
end;


{ Call UpdateSmalHel3. }
procedure FreeApFax8(Arg5: pointer);

begin
  with PView127(Arg5)^ do begin
    UpdateSmalHel3(FieldValue90, 1228);
    UpdateSmalHel3(FieldValue91, 1228);
  end;
end;


{ Update FieldCount57, FieldCount58, FieldCount59 and call ApMiscUpdateApMisc. }
procedure ApFaxSetStatus12(var Arg5);

begin
  if not GetSmalHel3(pointer(Arg5), 127) then begin
    ApMiscUpdateApMisc(8);
  end else begin
    with PView128(pointer(Arg5))^ do begin
      FieldCount57 := 0;
      FieldCount58 := 0;
      FieldCount59 := 0;
      FieldCount60 := 0;
      if not GetSmalHel3(FieldCount57, 512) or not GetSmalHel3(FieldCount58, 2048) then begin
        FreeApFax9(pointer(Arg5));
      end else begin
        ApFaxCheckStatus2(pointer(Arg5));
        if PortStatus<>0 then begin
          FreeApFax9(pointer(Arg5));
        end else begin
          FieldCount61 := 0;
          ApMiscUpdateApMisc(0);
          FieldWord135 := FaxState;
        end;
      end;
    end;
  end;
end;


{ Call FreeApFax8 and UpdateSmalHel3. }
procedure FreeApFax9(var Arg5);

begin
  with PView129(pointer(Arg5))^ do begin
    FreeApFax8(pointer(Arg5));
    UpdateSmalHel3(FieldValue92, 2048);
    UpdateSmalHel3(FieldValue93, 512);
  end;
  UpdateSmalHel3(pointer(Arg5), 127);
end;


{ Update FieldWord136. }
procedure SetApFax12(Arg9: pointer; Arg5: word);

begin
  with PView130(Arg9)^ do begin
    FieldWord136 := Arg5 and 65535 or FieldWord136;
  end;
end;


{ Read a block from Temp43. }
procedure ApFaxReadBlock13(Arg7: pointer; Arg8: TStr79; var Arg5);
var
  Temp42: TByteArray128;  { temp42 }
  Temp43: TFields3 absolute Temp42;  { file used by ApFaxReadBlock13 }

begin
  with PView131(Arg7)^ do begin
    ApMiscUpdateApMisc(0);
    FieldCh5 := FaxArea12;
    FaxArea12 := chr(64);
    assign(Temp43, Arg8);                                             { Associate the file with its DOS name. }
    reset(Temp43, 1);
    FaxArea12 := FieldCh5;
  end;
  ApMiscUpdateApMisc(ioresult);
  if PortStatus<>0 then begin
    exit;
  end;
  blockread(Temp43, byte(Arg5), 64);
  ApMiscUpdateApMisc(ioresult);
  if PortStatus<>0 then begin
  end else if not GetApFax2(byte(Arg5)) then begin
    ApMiscUpdateApMisc(9970);
  end;
  close(Temp43);                                                      { Release the file handle. }
  if ioresult<>0 then begin
  end;
end;


{ Update FieldCount62. }
procedure SetApFax13(Arg8: pointer; Arg5: pointer);
var
  ArgView: longint absolute Arg5;

begin
  with PView132(Arg8)^ do begin
    FieldCount62 := ArgView;
  end;
end;


{ Fill the destination with bytes from AL. }
procedure SetApFax14(Arg8: pointer; Arg9: byte; Arg5: integer);
var
  ArgView: byte absolute Arg5;

begin
  with PView133(Arg8)^ do begin
    if FieldValue94<>0 then begin
      if odd(ArgView) then begin
        Arg5 := Arg5 shr 1;
        if FieldFlag4 then begin
          inc(Arg5);
        end;
        FieldFlag4 := not FieldFlag4;
      end else begin
        Arg5 := Arg5 shr 1;
      end;
    end;
  end;
  if Arg5>0 then begin
    if Arg9<>0 then begin
      asm
        les di,dword ptr Arg8
        mov bx,word ptr es:[di+6]
        add bx,word ptr Arg5
        mov ax,bx
        shr ax,1
        shr ax,1
        shr ax,1
        add word ptr es:[di+4],ax
        and bx,7
        mov word ptr es:[di+6],bx
      end;
    end else begin
      asm
        mov cx,word ptr Arg5
        les di,dword ptr Arg8
        mov bx,word ptr es:[di+6]
        mov ax,word ptr es:[di+4]
        les di,dword ptr es:[di+$1C]
        add di,ax
        cmp bx,0
        je @Branch22
        mov dx,cx
        mov al,$80
        mov cl,bl
        shr al,cl
        mov cx,dx
      @Branch23:
        or byte ptr es:[di],al
        inc bx
        shr al,1
        dec cx
        cmp bx,8
        jae @Branch24
        jcxz @Branch24
        jmp @Branch23
      @Branch24:
        mov ax,bx
        shr ax,1
        shr ax,1
        shr ax,1
        add di,ax
        and bx,7
      @Branch22:
        cmp cx,8
        jb @Branch25
        mov dx,cx
        shr cx,1
        shr cx,1
        shr cx,1
        cld
        mov al,$FF
        rep stosb
        and dx,7
        mov cx,dx
      @Branch25:
        jcxz @Branch26
        mov dx,cx
        mov al,$80
        mov cl,bl
        shr al,cl
        mov cx,dx
      @Branch27:
        or byte ptr es:[di],al
        inc bx
        shr al,1
        loop @Branch27
      @Branch26:
        mov ax,di
        les di,dword ptr Arg8
        sub ax,word ptr es:[di+$1C]
        mov word ptr es:[di+4],ax
        mov word ptr es:[di+6],bx
      end;
    end;
  end;
end;


{ Set the result to (Arg5=108) or (Arg5=128) or (Arg5=216) or (Arg5=256). }
function GetApFax13(Arg9: pointer; Arg5: word): boolean;
var
  Temp: TByteArray5;  { temp }

begin
  if PFields18(Arg9)^.f<>0 then begin
    GetApFax13 := (Arg5=108) or (Arg5=128);
  end else begin
    GetApFax13 := (Arg5=216) or (Arg5=256);
  end;
end;


{ Return lo(FieldData48(Arg5, FieldCount63, FieldWord137, FieldValue95)). }
function ApFaxSetStatus13(Arg5: pointer): byte;

begin
  with PView134(Arg5)^ do begin
    ApMiscUpdateApMisc(0);
    if FieldPtr71<>nil then begin
      ApFaxSetStatus13 := lo(FieldData48(Arg5, FieldCount63, FieldWord137, FieldValue95));
    end else begin
      runerror(211);
    end;
  end;
end;


{ Read a block from Temp53. }
procedure RunApFax12(Arg10: pointer; Arg9: TStr79; Arg5: word);
label Branch6, Branch7;
var
  Value13: byte;
  Num25: byte;
  Num7: word;
  Num18: word;
  Num19: word;
  Idx5: integer;
  Idx9: integer;
  Addr2: pointer;  { addr2 }
  Flag2: boolean;  { boolean for RunApFax12 }
  Temp50: TByteArray129;  { temp50 }
  Value14: byte;
  Temp51: TByteArray1;  { temp51 }
  Num29: word;
  Total3: longint;  { total3 }
  Total4: longint;  { total4 }
  Value15: byte;
  Temp52: TByteArray1;  { temp52 }
  Num30: word;
  Temp53: TFields3 absolute Temp50;

  { Read a block from Temp53. }
  function ApFaxReadBlock14: word;
  var
    Num16: word;

  begin
    with PView135(Arg10)^ do begin
      blockread(Temp53, Num16, 2, Num18);                             { Read the next block. }
      if (ioresult<>0) or (Num18<>2) then begin
        ApFaxReadBlock14 := 100;
      end else begin
        if Num16>2048 then begin
          Num16 := 2048;
        end;
        blockread(Temp53, PByte(FieldPtr72)^, Num16, Num18);
        if (ioresult=0) and (Num18=Num16) then begin
          ApFaxReadBlock14 := 0;
        end else begin
          ApFaxReadBlock14 := 100;
        end;
      end;
    end;
  end;


begin
  with PView136(Arg10)^ do begin
    FieldWord138 := 0;
    Value14 := 1;
    FieldCh6 := FaxArea12;
    FaxArea12 := chr(64);
    assign(Temp53, Arg9);                                             { Associate the file with its DOS name. }
    reset(Temp53, 1);
    FaxArea12 := FieldCh6;
    ApMiscUpdateApMisc(ioresult);
    if PortStatus=0 then begin
      FieldWord139 := Arg5;
      blockread(Temp53, FieldValue96, 64);
      ApMiscUpdateApMisc(ioresult);
      if PortStatus=0 then begin
        if not GetApFax2(FieldValue96) then begin
          ApMiscUpdateApMisc(9970);
        end else if Arg5>FieldWord140 then begin
          ApMiscUpdateApMisc(9970);
        end else begin
          seek(Temp53, FieldCount64);                                 { Position the file before the next transfer. }
          ApMiscUpdateApMisc(ioresult);
          if PortStatus=0 then begin
            blockread(Temp53, FieldCount65, 16);
            Value15 := byte(FlagIsSet(FieldWord141, 4));
            ApMiscUpdateApMisc(ioresult);
            if PortStatus=0 then begin
              Total3 := filepos(Temp53);
              if Arg5>1 then begin
                for Num29 := 1 to Arg5-1 do begin
                  inc(Total3, FieldCount65);
                  seek(Temp53, Total3);                               { Position the file before the next transfer. }
                  ApMiscUpdateApMisc(ioresult);
                  if PortStatus<>0 then begin
                    goto Branch7;
                  end;
                  blockread(Temp53, FieldCount65, 16);
                  Value15 := byte(FlagIsSet(FieldWord141, 4));
                  ApMiscUpdateApMisc(ioresult);
                  if PortStatus<>0 then begin
                    goto Branch7;
                  end;
                  Total3 := filepos(Temp53);                          { Read the current record number. }
                end;
              end;
              ApFaxUpdateApFax85(PByte(FieldPtr73)^, 512);
              Flag2 := true;
              Addr2 := FieldPtr74;
              Idx5 := 0;
              FieldWord142 := 0;
              FieldWord143 := 0;
              Num19 := 0;
              Num7 := 0;
              Num18 := 0;
              Total4 := 0;
              FieldValue97 := byte(FlagIsSet(FieldWord144, 1));       { Test the selected bits. }
              while Num19<3 do begin
                if Num7>=Num18 then begin
                  if Value15<>0 then begin
                    Num30 := ApFaxReadBlock14;
                    if Num30<>0 then begin
                      ApMiscUpdateApMisc(Num30);
                      break;
                    end;
                  end else begin
Branch6:
                    if (Total4>=FieldCount65) and (Total4>0) then begin
                      break;
                    end;
                    { Read the next block. }
                    blockread(Temp53, PByte(FieldPtr75)^, 2048, Num18);
                    ApMiscUpdateApMisc(ioresult);
                    if PortStatus<>0 then begin
                      break;
                    end;
                    if Num18=0 then begin
                      ApMiscUpdateApMisc(9970);
                      break;
                    end;
                  end;
                  inc(Total4, Num18);
                  Num7 := 0;
                end;
                if Value14<>0 then begin
                  while (Num7<Num18) and (PByteArray2(FieldPtr75)^[Num7]<>0) do begin
                    inc(Num7);
                  end;
                  if Num7>=Num18 then begin
                    goto Branch6;
                  end else begin
                    Value14 := 0;
                  end;
                end;
                Value13 := PByteArray2(FieldPtr75)^[Num7];
                inc(Num7);
                Num25 := 1;
                while Num25<>0 do begin
                  if Value13 and Num25<>0 then begin
                    Idx5 := PFields20(Addr2)^.f[Idx5].a;
                  end else begin
                    Idx5 := PItems8(Addr2)^[Idx5].a;
                  end;
                  case PItems8(Addr2)^[Idx5].a of
                    -1: begin
                      Idx9 := PFields20(Addr2)^.f[Idx5].a;
                      if FieldWord142+Idx9 shr 3<512 then begin
                        SetApFax14(Arg10, ord(Flag2), Idx9);
                        if Idx9<64 then begin
                          Flag2 := not Flag2;
                          if Flag2 then begin
                            Addr2 := FieldPtr74;
                          end else begin
                            Addr2 := FieldPtr76;
                          end;
                        end;
                      end;
                      Idx5 := 0;
                      Num19 := 0;
                    end;
                    -2: begin
                      if (FieldWord142>0) or (FieldWord143>0) then begin
                        if GetApFax13(Arg10, FieldWord142) and (ApFaxSetStatus13(Arg10)<>0) then begin
                          ApMiscUpdateApMisc(2926);
                          goto Branch7;
                        end;
                        ApFaxUpdateApFax85(PByte(FieldPtr73)^, FieldWord142);
                        FieldWord142 := 0;
                        FieldWord143 := 0;
                        Flag2 := true;
                        Addr2 := FieldPtr74;
                      end;
                      Idx5 := 0;
                      inc(Num19);
                    end;
                    0: begin
                      Idx5 := 0;
                      inc(FieldWord138);
                    end;
                  end;
                  Num25 := Num25 shl 1;
                end;
              end;
            end;
          end;
        end;
      end;
Branch7:
      close(Temp53);                                                  { Release the file handle. }
      if ioresult=0 then begin
      end;
    end;
  end;
end;


{ Read a block from Temp55. }
procedure ApFaxReadBlock15(Arg8: pointer; Arg5: TStr79);
var
  Num25: word;
  Temp54: TByteArray128;  { temp54 }
  Num31: word;
  Temp55: TFields3 absolute Temp54;  { file used by ApFaxReadBlock15 }

begin
  with PView137(Arg8)^ do begin
    FieldCh7 := FaxArea12;
    FaxArea12 := chr(64);
    assign(Temp55, Arg5);                                             { Associate the file with its DOS name. }
    reset(Temp55, 1);
    FaxArea12 := FieldCh7;
    ApMiscUpdateApMisc(ioresult);
    if PortStatus=0 then begin
      blockread(Temp55, FieldValue98, 64);
      ApMiscUpdateApMisc(ioresult);
      if PortStatus<>0 then begin
        close(Temp55);
        if ioresult<>0 then begin
        end;
      end else begin
        Num31 := FieldWord145;
        close(Temp55);                                                { Release the file handle. }
        if ioresult<>0 then begin
        end;
        for Num25 := 1 to Num31 do begin
          RunApFax12(Arg8, Arg5, Num25);
          if PortStatus<>0 then begin
            exit;
          end;
        end;
      end;
    end;
  end;
end;


{ Call ApMiscUpdateApMisc. }
procedure ApFaxSetStatus14(var Arg5);

begin
  if not GetSmalHel3(byte(Arg5), 728) then begin
    ApMiscUpdateApMisc(8);
    exit;
  end;
end;


{ Call UpdateSmalHel3. }
procedure ApFaxUpdateApFax94(var Arg5);

begin
  UpdateSmalHel3(byte(Arg5), 728);
end;


{ Update FieldCount66, FieldPtr77 and call ApMiscUpdateApMisc. }
procedure ApFaxSetStatus15(var Arg5);

begin
  if not GetSmalHel3(pointer(Arg5), 12) then begin
    ApMiscUpdateApMisc(8);
  end else begin
    with PView138(pointer(Arg5))^ do begin
      FieldCount66 := 0;
      FieldPtr77 := nil;
      ApFaxSetStatus14(FieldCount66);
      if PortStatus<>0 then begin
        FreeApFax11(pointer(Arg5));
      end else begin
        ApFaxSetStatus12(FieldPtr77);
        if PortStatus<>0 then begin
          FreeApFax11(pointer(Arg5));
          ApMiscUpdateApMisc(8);
        end else begin
          PFields21(FieldPtr77)^.f := pointer(Arg5);
        end;
      end;
    end;
  end;
end;


{ Call ApFaxUpdateApFax94 and FreeApFax9. }
procedure FreeApFax11(var Arg5);

begin
  ApFaxUpdateApFax94(PByte(pointer(Arg5))^);
  FreeApFax9(PFields22(pointer(Arg5))^.f);
  UpdateSmalHel3(pointer(Arg5), 12);
end;


{ Write a block to f. }
procedure ApFaxWriteBlock5(Arg5: pointer);
type
  pcxhead = record
    { id, version, encoding, bits, layout padding, hres, vres, pal }
    id, version, encoding, bits: byte; Filler23, Filler3, Filler26, Filler4, hres, vres: word; pal: array[0..47] of byte;
    res, planes: byte; line, kind: word; rest: array[70..127] of byte;  { res, planes, line, kind, rest }
  end;
  image = record Filler: array[0..9] of byte; flags: word end;  { view starts at +0x0A, flags }
  fax = record Filler: longint; f: file end;  { layout padding, fax member f }
  job = record a: ^fax; b: ^image end;
  pjob = ^job;
  words = array[boolean] of word;
var
  Temp56: pcxhead;  { argument to ApFaxUpdateApFax85 }
  Flag3: boolean;  { FlagIsSet result }

begin
  with pjob(Arg5)^ do with a^, b^ do begin
    Flag3 := FlagIsSet(flags, 1);                                     { Test the selected bits. }
    ApFaxUpdateApFax85(Temp56, 128);
    with Temp56 do begin
      id := 10; version := 2; encoding := 1; bits := 1;
      Filler26 := words(DgroArea94)[Flag3]; Filler4 := 0;
      planes := 1; line := words(DgroArea95)[Flag3]; kind := 0;
    end;
    blockwrite(f, Temp56, 128);
  end;
  ApMiscUpdateApMisc(ioresult);
end;


{ Write a block to FieldData49. }
procedure ApFaxWriteBlock6(Arg5: pointer);

begin
  with PView141(Arg5)^ do begin
    with PView140(FieldPtr78)^ do begin
      with PView139(FieldPtr79)^ do begin
      end;
      seek(FieldData49, FieldCount67+10);                             { Position the file before the next transfer. }
      dec(FieldWord146, 2);
      if ioresult=0 then begin
        blockwrite(FieldData49, FieldWord146, 2);
      end;
    end;
  end;
  if ioresult=0 then begin
  end;
end;


{ Write a block to FieldData50. }
procedure ApFaxWriteBlock7(Arg9: pointer; Arg5: byte);

begin
  with PView144(Arg9)^ do begin
    with PView143(FieldPtr80)^ do begin
      with PView142(FieldPtr81)^ do begin
      end;
      if (Arg5<>0) or (FieldWord147>500) then begin
        blockwrite(FieldData50, FieldValue99, FieldWord147);          { Write the buffered data. }
        ApMiscUpdateApMisc(ioresult);
        FieldWord147 := 0;
      end;
    end;
  end;
end;


{ Update Addr, Idx2, Idx and call ApFaxWriteBlock7. }
function GetApFax14(Arg12: pointer; Arg7: word; Arg10: word; Arg8: word; Arg5: TByteArray16): byte;
var
  Idx: integer;
  Idx2: integer;
  Addr: pointer;  { PFields21 result }
  Value16: byte absolute Idx;

begin
  Addr := PFields21(Arg12)^.f;
  with PView147(Addr)^ do begin
    with PView146(FieldPtr83)^ do begin
      with PView145(FieldPtr84)^ do begin
        inc(FieldWord148);
        Idx2 := 0;
        while Idx2<FieldWord150 do begin
          Idx := 0;
          while (PByteArray2(FieldPtr82)^[Idx2+Idx]=PByteArray2(FieldPtr82)^[Idx2+Idx+1]) and ((Idx2+Idx<FieldWord150)
  and (Idx<63)) do
    begin
            inc(Idx);
          end;
          if Idx>0 then begin
            FieldData51[FieldWord149] := Value16 or 192;
            FieldData51[FieldWord149+1] := not PByteArray2(FieldPtr82)^[Idx2];
            inc(FieldWord149, 2);
            ApFaxWriteBlock7(Addr, 0);
            inc(Idx2, Idx);
          end else begin
            if not PByteArray2(FieldPtr82)^[Idx2] and 192=192 then begin
              FieldData51[FieldWord149] := 193;
              inc(FieldWord149);
            end;
            FieldData51[FieldWord149] := not PByteArray2(FieldPtr82)^[Idx2];
            inc(FieldWord149);
            ApFaxWriteBlock7(Addr, 0);
            inc(Idx2);
          end;
        end;
      end;
      if FieldPtr85<>nil then begin
        GetApFax14 := lo(FieldData52(FieldPtr83, FieldPtr82, FieldWord150+1, FieldValue100));
      end else begin
        GetApFax14 := 0;
      end;
    end;
  end;
end;


{ Associate a path with FieldData54. }
procedure ApFaxAssignFile3(Arg7: pointer; Arg8: TStr79; Arg5: TStr79);

begin
  with PView150(Arg7)^ do begin
    with PView149(FieldPtr86)^ do begin
      with PView148(FieldPtr87)^ do begin
        ApMiscUpdateApMisc(0);
        FieldCount70 := FieldCount69;
        FieldCount69 := longint(@GetApFax14);
        FieldData53 := Arg5;
        assign(FieldData54, FieldData53);                             { Associate the file with its DOS name. }
        rewrite(FieldData54, 1);
        ApMiscUpdateApMisc(ioresult);
        if PortStatus=0 then begin
          FieldCount68 := 0;
          ApFaxWriteBlock5(Arg7);
          if PortStatus<>0 then begin
            close(FieldData54);
            if ioresult<>0 then begin
            end;
          end else begin
            FieldWord151 := 0;
            FieldWord152 := 0;
            ApFaxReadBlock15(FieldPtr86, Arg8);
            if PortStatus<>0 then begin
              close(FieldData54);                                     { Release the file handle. }
              if ioresult<>0 then begin
              end;
            end else begin
              ApFaxWriteBlock7(Arg7, 1);
              ApFaxWriteBlock6(Arg7);
              close(FieldData54);
              ApMiscUpdateApMisc(ioresult);
            end;
          end;
        end;
      end;
    end;
  end;
end;


{ Call ApFaxSetStatus15. }
procedure RunApFax13(var Arg5);

begin
  ApFaxSetStatus15(byte(Arg5));
end;


{ Call FreeApFax11. }
procedure RunApFax14(var Arg5);

begin
  FreeApFax11(byte(Arg5));
end;


{ Write a block to FieldData56. }
procedure ApFaxWriteBlock8(Arg7: pointer; Arg8: TStr79; Arg5: TStr79);
label Branch8;
var
  Temp57: TByteArray4096;  { temp57 }
  Total5: longint;  { argument to ApFaxUpdateApFax85 }
  Num32: word;
  Temp58: TItems9 absolute Total5;

begin
  with PView153(Arg7)^ do begin
    with PView152(FieldPtr88)^ do begin
      with PView151(FieldPtr89)^ do begin
        ApMiscUpdateApMisc(0);
        FieldCount73 := FieldCount72;
        FieldCount72 := longint(@GetApFax14);
        FieldData55 := Arg5;
        assign(FieldData56, FieldData55);                             { Associate the file with its DOS name. }
        rewrite(FieldData56, 1);
        ApMiscUpdateApMisc(ioresult);
        if PortStatus=0 then begin
          ApFaxUpdateApFax85(Total5, 4100);
          Total5 := 987654321;
          blockwrite(FieldData56, Total5, 4100);
          ApMiscUpdateApMisc(ioresult);
          if PortStatus=0 then begin
            ApFaxReadBlock13(FieldPtr88, Arg8, FieldValue101);
            if PortStatus<>0 then begin
              goto Branch8;
            end;
            for Num32 := 1 to FieldWord155 do begin
              FieldCount71 := filesize(FieldData56);                  { Get the file length in records. }
              Temp58[Num32] := FieldCount71;
              seek(FieldData56, FieldCount71);
              ApFaxWriteBlock5(Arg7);
              if PortStatus<>0 then begin
                goto Branch8;
              end;
              FieldWord153 := 0;
              FieldWord154 := 0;
              RunApFax12(FieldPtr88, Arg8, Num32);
              if PortStatus<>0 then begin
                goto Branch8;
              end;
              ApFaxWriteBlock7(Arg7, 1);
              ApFaxWriteBlock6(Arg7);
            end;
            seek(FieldData56, 0);                                     { Position the file before the next transfer. }
            blockwrite(FieldData56, Total5, 4100);
            ApMiscUpdateApMisc(ioresult);
            if PortStatus<>0 then begin
              goto Branch8;
            end;
            close(FieldData56);
          end else begin
Branch8:
            close(FieldData56);
            if ioresult=0 then begin                                  { Check the file operation. }
            end;
            erase(FieldData56);
            if ioresult=0 then begin
            end;
          end;
        end;
      end;
    end;
  end;
end;


{ Call RunApFax2. }
procedure ApFaxUpdateApFax95;

begin
  RunApFax2;
end;

end.
