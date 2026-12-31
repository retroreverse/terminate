{ Com driver thunks. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit UartPort;
interface
uses Imports;
procedure UartPortUpdateUartPort29(var Arg4);
procedure UartPortUpdateUartPort(Arg4: pointer);
procedure UartPortUpdateUartPort2(var Arg6; Arg3: shortint; Arg4: longint);
procedure UartPortUpdateUartPort3(Arg7: pointer; Arg8: byte; Arg9: longint; Arg10: byte; Arg11: byte; Arg6: byte; Arg5:
  longint; Arg4:
    word);
procedure UartPortUpdateUartPort30(var Arg4);
procedure UartPortUpdateUartPort31(Arg6: word; Arg3: word; Arg5: word; Arg4: word);
function GetUartPort(Arg3: longint; var Arg4): boolean;
procedure UartPortUpdateUartPort6(Arg10: pointer; Arg6: pointer; Arg3: byte; Arg5: shortint; Arg4: shortint);
procedure UartPortUpdateUartPort7(Arg7: pointer; Arg12: pointer; Arg10: pointer; Arg6: pointer; Arg5: pointer; Arg4:
  byte);
procedure UartPortUpdateUartPort8(Arg3: pointer; Arg5: byte; Arg4: byte);
procedure UartPortUpdateUartPort9(Arg11: pointer; Arg3: pointer; Arg4: pointer);
function UartPortGetUartPort(Arg4: pointer): boolean;
procedure UartPortUpdateUartPort11(Arg4: pointer);
procedure UartPortUpdateUartPort12(Arg3: pointer; var Arg4);
procedure UartPortUpdateUartPort13(Arg3: pointer; var Arg4);
procedure UartPortUpdateUartPort14(Arg3: pointer; Arg4: pointer);
procedure UartPortUpdateUartPort32(Arg6: pointer; var Arg5; Arg4: word);
procedure UartPortUpdateUartPort33(Arg6: pointer; var Arg5; Arg4: word);
procedure UartPortUpdateUartPort34(Arg6: pointer; Arg5: pointer; Arg4: word);
procedure UartPortUpdateUartPort15(Arg5: pointer; Arg4: byte);
function UartPortGetUartPort2(Arg4: pointer): boolean;
function UartPortGetUartPort3(Arg4: pointer): boolean;
procedure UartPortUpdateUartPort35(Arg4: pointer);
procedure UartPortUpdateUartPort36(Arg3: word; Arg5: word; Arg4: word);
procedure UartPortUpdateUartPort37(Arg3: word; Arg5: word; Arg4: word);
procedure UartPortUpdateUartPort38(Arg6: word; Arg3: word; Arg5: word; Arg4: word);
procedure UartPortUpdateUartPort39(Arg6: word; Arg3: word; Arg5: word; Arg4: word);
procedure UartPortUpdateUartPort21(Arg5: pointer; Arg4: word);
function UartPortGetUartPort8(Arg4: pointer): byte;
function UartPortGetUartPort9(Arg4: pointer): byte;
procedure UartPortUpdateUartPort22(Arg11: pointer; Arg6: byte; Arg3: word; Arg5: word; Arg4: word);
function UartPortGetUartPort10(Arg4: pointer): byte;
procedure UartPortUpdateUartPort23(Arg11: pointer; Arg6: byte; Arg3: word; Arg5: word; Arg4: word);
function UartPortGetUartPort11(Arg4: pointer): byte;
procedure UartPortUpdateUartPort24(Arg6: pointer; Arg3: byte; Arg5: byte; Arg4: byte);
procedure UartPortUpdateUartPort25(Arg8: pointer; Arg9: pointer; Arg11: pointer; Arg3: pointer; Arg4: pointer);
procedure UartPortUpdateUartPort40(Arg3: pointer; Arg5: byte; Arg4: byte);
procedure UartPortUpdateUartPort27;
procedure UartPortUpdateUartPort41;
implementation

procedure UartPortUpdateUartPort29(var Arg4);

begin
  Intr(20, byte(Arg4));                                               { Call the Serial BIOS. }
end;


procedure UartPortUpdateUartPort(Arg4: pointer);

begin
  with PView(Arg4)^ do begin
    UartArea8 := 3;
    UartArea13 := FieldData;
    UartPortUpdateUartPort29(UartArea7);
    FieldValue := UartArea7;
    FieldValue2 := UartArea8;
  end;
end;


procedure UartPortUpdateUartPort2(var Arg6; Arg3: shortint; Arg4: longint);
var
  Value: byte;
  Temp: byte;
  Addr: TByteArray2;

begin
  PortResult := 0;
  UartArea8 := 6;
  UartArea7 := 1;
  UartArea13 := Arg3;
  UartArea11 := 255;
  UartPortUpdateUartPort29(UartArea7);
  if UartArea11=255 then begin
    PortResult := 8900;
  end else if UartArea8=255 then begin
    PortResult := 2960;
  end;
  if PortResult=0 then begin
    if not GetSmalHel3(pointer(Arg6), 166) then begin
      PortResult := 8;
    end else begin
      with PView2(pointer(Arg6))^ do begin
        Value := 0;
        Temp := 9;
        while (Value=0) and (Temp<=36) do begin
          if TimeArea3View[Temp]=nil then begin
            FieldValue3 := Temp;
            TimeArea3View[Temp] := pointer(Arg6);
            Value := 1;
          end else begin
            inc(Temp);
          end;
        end;
        if Value=0 then begin
          UpdateSmalHel3(pointer(Arg6), 166);
          PortResult := 2900;
        end else begin
          FieldData2 := Arg3;
          FieldValue4 := 0;
          FieldValue5 := 0;
          FieldValue6 := 0;
          FieldValue7 := 0;
          FieldValue8 := DgroArea332;
          FieldValue9 := DgroArea333;
          FieldValue10 := 0;
          FieldValue11 := 0;
          FieldValue12 := 0;
          FieldValue13 := 0;
          FieldWord := EngArea48 or DgroArea13;
          FieldValue14 := 0;
          FieldValue15 := 0;
          FieldValue16 := 1;
          FieldValue17 := 0;
          FieldValue18 := 0;
          FieldCount := longint(@UartPortUpdateUartPort30);
          FieldCount2 := longint(@ApPortUpdateApPort48);
          FieldCount3 := 0;
          FieldCount4 := longint(@ApPortGetApPort7);
          FieldValue19 := 0;
          FieldValue20 := 0;
          FieldCount5 := 0;
          FieldCount6 := 0;
          FieldCount7 := 0;
          FieldWord2 := 65535;
          FieldWord3 := 0;
          FieldCount8 := 0;
          FieldCount9 := 0;
          FieldCount10 := 0;
          FieldWord4 := 65535;
          FieldWord5 := 0;
          FieldValue21 := 0;
          FieldCount11 := 0;
          FieldCount12 := 0;
          FieldCount13 := 0;
          UartArea8 := 27;
          UartArea13 := FieldData2;
          UartArea7 := 0;
          UartArea9 := 0;
          UartPortUpdateUartPort29(UartArea7);
          if UartArea14<>255 then begin
            FieldWord4 := UartArea9;
          end;
          UartArea8 := 27;
          UartArea13 := FieldData2;
          UartArea7 := 1;
          UartPortUpdateUartPort29(UartArea7);
          if UartArea14<>255 then begin
            FieldWord2 := UartArea9;
          end;
          if not GetSmalHel3(FieldCount5, UartArea) then begin
            PortResult := 8;
            UartPortUpdateUartPort30(pointer(Arg6));
          end else begin
            FieldCount6 := FieldCount5;
            FieldCount14 := FieldCount5;
            FieldCount7 := FieldCount5;
            inc(FieldWord6, UartArea);
            UartArea8 := 32;
            UartArea13 := FieldData2;
            if UartArea16 and 32768=32768 then begin
              UartArea7 := 1;
            end else begin
              UartArea7 := 0;
            end;
            UartPortUpdateUartPort29(UartArea7);
          end;
        end;
      end;
    end;
  end;
end;


procedure UartPortUpdateUartPort3(Arg7: pointer; Arg8: byte; Arg9: longint; Arg10: byte; Arg11: byte; Arg6: byte; Arg5:
  longint; Arg4:
    word);

begin
  PortResult := 0;
  UartPortUpdateUartPort2(PPointer(Arg7)^, Arg8, Arg5);
  if PortResult=0 then begin
    with PView3(PPointer(Arg7)^)^ do begin
      UartPortUpdateUartPort6(PPointer(Arg7)^, pointer(Arg9), Arg10, Arg11, Arg6);
      if PortResult<>0 then begin
        UpdateSmalHel3(PPointer(Arg7)^, 166);
        TimeArea3View[FieldValue22] := nil;
      end;
      FieldWord7 := Arg4 or 4096;
      if FieldWord7 and 16384=16384 then begin
        UartArea8 := 30;
        UartArea13 := FieldData3;
        UartArea9 := 0;
        UartPortUpdateUartPort29(UartArea7);
      end;
    end;
  end;
end;


procedure UartPortUpdateUartPort30(var Arg4);
var
  Temp: word;

begin
  PortResult := 0;
  Temp := PFields(pointer(Arg4))^.f;
  with PView4(pointer(Arg4))^ do begin
    if FlagIsSet(FieldWord8, 4096) then begin                         { Test the selected bits. }
      UpdateSmalHel3(FieldValue23, UartArea);
    end;
  end;
  UpdateSmalHel3(pointer(Arg4), 166);
  pointer(Arg4) := nil;
  TimeArea3View[Temp] := nil;
end;


procedure UartPortUpdateUartPort31(Arg6: word; Arg3: word; Arg5: word; Arg4: word);

begin
end;


function GetUartPort(Arg3: longint; var Arg4): boolean;

begin
  GetUartPort := true;
  case Arg3 div 10 of
    11: begin
      byte(Arg4) := 0;
    end;
    15: begin
      byte(Arg4) := 1;
    end;
    30: begin
      byte(Arg4) := 2;
    end;
    60: begin
      byte(Arg4) := 3;
    end;
    120: begin
      byte(Arg4) := 4;
    end;
    240: begin
      byte(Arg4) := 5;
    end;
    480: begin
      byte(Arg4) := 6;
    end;
    960: begin
      byte(Arg4) := 7;
    end;
    1920: begin
      byte(Arg4) := 8;
    end;
    3840: begin
      byte(Arg4) := 9;
    end;
    5760: begin
      byte(Arg4) := 10;
    end;
    7680: begin
      byte(Arg4) := 11;
    end;
    11520: begin
      byte(Arg4) := 12;
    end;
    5: begin
      byte(Arg4) := 13;
    end;
    7: begin
      byte(Arg4) := 14;
    end;
    13: begin
      byte(Arg4) := 15;
    end;
    20: begin
      byte(Arg4) := 16;
    end;
    180: begin
      byte(Arg4) := 17;
    end;
  else
    byte(Arg4) := 0;
    GetUartPort := false;
  end;
end;


procedure UartPortUpdateUartPort6(Arg10: pointer; Arg6: pointer; Arg3: byte; Arg5: shortint; Arg4: shortint);

begin
  PortResult := 0;
  UartArea8 := 4;
  UartArea13 := PFields2(Arg10)^.f;
  UartArea7 := 0;
  case Arg3 of
    0: begin
      UartArea10 := 0;
    end;
    1: begin
      UartArea10 := 1;
    end;
    2: begin
      UartArea10 := 2;
    end;
  else
    UartPortUpdateUartPort21(Arg10, 8904);
    exit;
  end;
  UartArea9Value := Arg4-1;
  UartArea12 := Arg5-5;
  if Arg6=nil then begin
    if GetUartPort(PFields3(Arg10)^.f, UartArea11) then begin
    end;
  end else if not GetUartPort(longint(Arg6), UartArea11) then begin
    UartPortUpdateUartPort21(Arg10, 8903);
    exit;
  end;
  UartPortUpdateUartPort29(UartArea7);
  if UartArea8=255 then begin
    UartPortUpdateUartPort21(Arg10, 12960);
  end else begin
    with PView5(Arg10)^ do begin
      FieldValue24 := UartArea8;
      FieldValue25 := UartArea7;
      if Arg6<>nil then begin
        FieldPtr := Arg6;
      end;
      FieldValue26 := Arg3;
      FieldData4 := Arg5;
      FieldData5 := Arg4;
    end;
  end;
end;


procedure UartPortUpdateUartPort7(Arg7: pointer; Arg12: pointer; Arg10: pointer; Arg6: pointer; Arg5: pointer; Arg4:
  byte);

begin
  with PView6(Arg7)^ do begin
    if Arg4<>0 then begin
      UartArea8 := 12;
      UartArea13 := FieldData6;
      UartPortUpdateUartPort29(UartArea7);
      if UartArea8=255 then begin
        UartPortUpdateUartPort21(Arg7, 12960);
      end else begin
        case UartArea10 of
          0: begin
            FieldValue27 := 0;
          end;
          1: begin
            FieldValue27 := 1;
          end;
          2: begin
            FieldValue27 := 2;
          end;
        end;
        FieldValue28 := UartArea9Value+1;
        FieldValue29 := UartArea12+5;
        case UartArea11Value of
          2: begin
            FieldCount15 := 300;
          end;
          3: begin
            FieldCount15 := 600;
          end;
          4: begin
            FieldCount15 := 1200;
          end;
          5: begin
            FieldCount15 := 2400;
          end;
          6: begin
            FieldCount15 := 4800;
          end;
          7: begin
            FieldCount15 := 9600;
          end;
          8: begin
            FieldCount15 := 19200;
          end;
          9: begin
            FieldCount15 := 38400;
          end;
          10: begin
            FieldCount15 := 57600;
          end;
          12: begin
            FieldCount15 := 115200;
          end;
        end;
      end;
    end;
    PLongint(Arg12)^ := FieldCount15;
    PByte(Arg10)^ := FieldValue27;
    PByte(Arg6)^ := FieldValue29;
    PByte(Arg5)^ := FieldValue28;
  end;
end;


procedure UartPortUpdateUartPort8(Arg3: pointer; Arg5: byte; Arg4: byte);

begin
  with PView7(Arg3)^ do begin
    UartArea8 := 5;
    UartArea13 := FieldData7;
    UartArea7 := 1;
    UartArea9Value := 0;
    FieldValue30 := 0;
    if Arg5<>0 then begin
      UartArea9Value := 1;
      FieldValue30 := 1;
    end;
    if Arg4<>0 then begin
      UartArea9Value := UartArea9Value or 2;
      FieldValue30 := FieldValue30 or 2;
    end;
    UartPortUpdateUartPort29(UartArea7);
    FieldValue31 := UartArea8;
    FieldValue32 := UartArea7;
  end;
end;


procedure UartPortUpdateUartPort9(Arg11: pointer; Arg3: pointer; Arg4: pointer);

begin
  with PView8(Arg11)^ do begin
    UartArea8 := 5;
    UartArea13 := FieldData8;
    UartArea7 := 0;
    UartPortUpdateUartPort29(UartArea7);
    FieldValue33 := UartArea8;
    FieldValue34 := UartArea7;
  end;
  PBoolean(Arg3)^ := UartArea9Value and 1=1;
  PBoolean(Arg4)^ := UartArea9Value and 2=2;
end;


function UartPortGetUartPort(Arg4: pointer): boolean;

begin
  with PView9(Arg4)^ do begin
    UartArea8 := 3;
    UartArea13 := FieldData9;
    UartPortUpdateUartPort29(UartArea7);
    FieldValue35 := UartArea7;
    FieldValue36 := UartArea8;
  end;
  UartPortGetUartPort := odd(UartArea8);
end;


procedure UartPortUpdateUartPort11(Arg4: pointer);
var
  Temp: integer;

  procedure UartPortUpdateUartPort10;

  begin
    with PView10(Arg4)^ do begin
      UartArea8 := 15;
      UartArea15 := FieldWord9;
      UartArea9 := FieldWord10;
      UartArea11 := Temp;
      UartArea13 := FieldData10;
      UartPortUpdateUartPort29(UartArea7);
      inc(FieldWord11, UartArea7Word);
      inc(FieldWord10, UartArea7Word);
      if FieldCount16=FieldCount17 then begin
        FieldCount16 := FieldCount18;
      end;
    end;
  end;


begin
  with PView11(Arg4)^ do begin
    if FieldWord12>=FieldWord13 then begin
      if UartPortGetUartPort(Arg4) then begin
        Temp := FieldWord14-FieldWord12;
        UartPortUpdateUartPort10;
      end;
      if UartPortGetUartPort(Arg4) and (FieldCount19=FieldCount20) then begin
        Temp := FieldWord13-FieldWord15;
        if Temp>0 then begin
          UartPortUpdateUartPort10;
        end;
      end;
    end else if UartPortGetUartPort(Arg4) then begin
      Temp := FieldWord13-FieldWord12;
      if Temp>0 then begin
        UartPortUpdateUartPort10;
      end;
    end;
  end;
end;


procedure UartPortUpdateUartPort12(Arg3: pointer; var Arg4);

begin
  with PView12(Arg3)^ do begin
    UartArea8 := 2;
    UartArea13 := FieldData11;
    UartPortUpdateUartPort29(UartArea7);
    if UartArea8 and 128=128 then begin
      byte(Arg4) := 255;
      UartPortUpdateUartPort21(Arg3, 12922);
    end else begin
      byte(Arg4) := UartArea7;
      FieldValue37 := UartArea8;
      if FieldValue37 and 14<>0 then begin
        if FieldValue37 and 2=2 then begin
          PortResult := 2901;
        end else if FieldValue37 and 4=4 then begin
          PortResult := 2902;
        end else if FieldValue37 and 8=8 then begin
          PortResult := 2903;
        end;
        UartPortUpdateUartPort21(Arg3, PortResult+10000);
      end;
      if FieldValue37 and 16=16 then begin
        FieldValue38 := 1;
      end;
    end;
  end;
end;


procedure UartPortUpdateUartPort13(Arg3: pointer; var Arg4);
var
  Temp: TByteArray2;

begin
  with PView13(Arg3)^ do begin
    if (FieldCount21=longint(FieldPtr2)) and UartPortGetUartPort(Arg3) then begin
      UartPortUpdateUartPort11(Arg3);
    end;
    if FieldWord16>0 then begin
      byte(Arg4) := PByte(FieldPtr2)^;
      inc(FieldWord17);
      if longint(FieldPtr2)=FieldCount22 then begin
        FieldPtr2 := FieldPtr3;
      end;
      dec(FieldWord16);
    end else begin
      UartPortUpdateUartPort21(Arg3, 12922);
    end;
  end;
end;


procedure UartPortUpdateUartPort14(Arg3: pointer; Arg4: pointer);

begin
  PortResult := 0;
  if FlagIsSet(PFields4(Arg3)^.f, 4096) then begin                    { Test the selected bits. }
    UartPortUpdateUartPort13(Arg3, PByte(Arg4)^);
  end else begin
    UartPortUpdateUartPort12(Arg3, PByte(Arg4)^);
  end;
end;


procedure UartPortUpdateUartPort32(Arg6: pointer; var Arg5; Arg4: word);

begin
  if Arg4<>1 then begin
    UartPortUpdateUartPort21(Arg6, 18904);
  end else begin
    with PView14(Arg6)^ do begin
      UartArea8 := 8;
      UartArea13 := FieldData12;
      UartPortUpdateUartPort29(UartArea7);
      if UartArea8=255 then begin
        UartPortUpdateUartPort21(Arg6, 2922);
      end else begin
        PortResult := 0;
        FieldValue39 := UartArea8;
        byte(Arg5) := UartArea7;
      end;
    end;
  end;
end;


procedure UartPortUpdateUartPort33(Arg6: pointer; var Arg5; Arg4: word);
var
  Addr: pointer;
  Temp2: word;
  Num: word absolute Addr;

begin
  PortResult := 0;
  with PView15(Arg6)^ do begin
    if Arg4>FieldWord18 then begin
      UartPortUpdateUartPort11(Arg6);
      if Arg4>FieldWord18 then begin
        byte(Arg5) := 255;
        UartPortUpdateUartPort21(Arg6, 12922);
        exit;
      end;
    end;
    Temp2 := FieldWord19+Arg4-1;
    if Temp2>=FieldWord20 then begin
      dec(Temp2, UartArea);
    end;
    Addr := FieldPtr4;
  end;
  inc(Num, Temp2);
  byte(Arg5) := PByte(Addr)^;
end;


procedure UartPortUpdateUartPort34(Arg6: pointer; Arg5: pointer; Arg4: word);

begin
  PortResult := 0;
  if FlagIsSet(PFields4(Arg6)^.f, 4096) then begin                    { Test the selected bits. }
    UartPortUpdateUartPort33(Arg6, PByte(Arg5)^, Arg4);
  end else begin
    UartPortUpdateUartPort32(Arg6, PByte(Arg5)^, Arg4);
  end;
end;


procedure UartPortUpdateUartPort15(Arg5: pointer; Arg4: byte);

begin
  PortResult := 0;
  with PView16(Arg5)^ do begin
    UartArea8 := 1;
    UartArea13 := FieldData13;
    UartArea7 := Arg4;
    UartPortUpdateUartPort29(UartArea7);
    if UartArea8=255 then begin
      UartPortUpdateUartPort21(Arg5, 12960);
    end else if UartArea8 and 128=128 then begin
      UartPortUpdateUartPort21(Arg5, 12921);
    end else begin
      FieldValue40 := UartArea8;
      FieldValue41 := UartArea7;
    end;
  end;
end;


function UartPortGetUartPort2(Arg4: pointer): boolean;

begin
  with PView17(Arg4)^ do begin
    UartPortGetUartPort2 := UartPortGetUartPort(Arg4);
    { Test the selected bits. }
    if FlagIsSet(FieldWord21, 4096) and (FieldCount23<>FieldCount24) then begin
      UartPortGetUartPort2 := true;
    end;
  end;
end;


function UartPortGetUartPort3(Arg4: pointer): boolean;

begin
  with PView18(Arg4)^ do begin
    UartArea8 := 3;
    UartArea13 := FieldData14;
    UartPortUpdateUartPort29(UartArea7);
    FieldValue42 := UartArea7;
    FieldValue43 := UartArea8;
  end;
  UartPortGetUartPort3 := UartArea8 and 64=64;
end;


procedure UartPortUpdateUartPort35(Arg4: pointer);

begin
  with PView19(Arg4)^ do begin
    UartArea8 := 7;
    UartArea13 := FieldData15;
  end;
  UartArea7 := 0;
  UartPortUpdateUartPort29(UartArea7);
end;


procedure UartPortUpdateUartPort36(Arg3: word; Arg5: word; Arg4: word);

begin
end;


procedure UartPortUpdateUartPort37(Arg3: word; Arg5: word; Arg4: word);

begin
end;


procedure UartPortUpdateUartPort38(Arg6: word; Arg3: word; Arg5: word; Arg4: word);

begin
end;


procedure UartPortUpdateUartPort39(Arg6: word; Arg3: word; Arg5: word; Arg4: word);

begin
end;


procedure UartPortUpdateUartPort21(Arg5: pointer; Arg4: word);

begin
  PortResult := Arg4;
  with PView20(Arg5)^ do begin
    if longint(@ApPortUpdateApPort48)<>FieldCount25 then begin
      FieldData16(FieldCount26, Arg4);
      if FieldValue44<>0 then begin
        PortResult := PortResult mod 10000;
      end;
    end;
  end;
end;


function UartPortGetUartPort8(Arg4: pointer): byte;

begin
  UartPortUpdateUartPort(Arg4);
  UartPortGetUartPort8 := PFields5(Arg4)^.f;
end;


function UartPortGetUartPort9(Arg4: pointer): byte;

begin
  UartPortUpdateUartPort(Arg4);
  UartPortGetUartPort9 := PFields6(Arg4)^.f;
end;


procedure UartPortUpdateUartPort22(Arg11: pointer; Arg6: byte; Arg3: word; Arg5: word; Arg4: word);
var
  Value: byte;

begin
  PortResult := 0;
  with PView21(Arg11)^ do begin
    if Arg6<>0 then begin
      if Arg4 and 240<>0 then begin
        UartPortUpdateUartPort21(Arg11, 18904);
        exit;
      end;
      if (Arg5>=Arg3) or (Arg3>=FieldWord22) then begin
        UartPortUpdateUartPort21(Arg11, 18904);
        exit;
      end;
      UartArea8 := 28;
      UartArea13 := FieldData17;
      UartArea7 := 2;
      UartArea9 := Arg3;
      UartPortUpdateUartPort29(UartArea7);
      UartArea8 := 28;
      UartArea13 := FieldData17;
      UartArea7 := 1;
      UartArea9 := Arg5;
      UartPortUpdateUartPort29(UartArea7);
      Value := 0;
      if Arg4 and 1=1 then begin
        Value := Value or 1;
      end;
      if Arg4 and 2=2 then begin
        Value := Value or 2;
      end;
      if Arg4 and 4=4 then begin
        Value := Value or 32;
      end;
      if Arg4 and 8=8 then begin
        Value := Value or 16;
      end;
      UartArea8 := 30;
      UartArea13 := FieldData17;
      UartArea10 := 0;
      UartArea9Value := Value;
      UartPortUpdateUartPort29(UartArea7);
      if UartArea8=255 then begin
        UartPortUpdateUartPort21(Arg11, 12960);
        FieldValue45 := 0;
      end else begin
        FieldValue45 := 1;
        FieldValue46 := 0;
      end;
    end else begin
      UartArea8 := 30;
      UartArea13 := FieldData17;
      UartArea10 := 0;
      UartArea9Value := 0;
      UartPortUpdateUartPort29(UartArea7);
      if UartArea8=255 then begin
        UartPortUpdateUartPort21(Arg11, 12960);
      end;
      FieldValue45 := 0;
    end;
  end;
end;


function UartPortGetUartPort10(Arg4: pointer): byte;
var
  Temp2: TByteArray5;

begin
  if PFields7(Arg4)^.f=1 then begin
    UartPortGetUartPort10 := 1;
  end else begin
    UartPortGetUartPort10 := 0;
  end;
end;


procedure UartPortUpdateUartPort23(Arg11: pointer; Arg6: byte; Arg3: word; Arg5: word; Arg4: word);
var
  ArgView: byte absolute Arg4;

begin
  PortResult := 0;
  with PView22(Arg11)^ do begin
    if Arg6<>0 then begin
      if FlagIsSet(Arg4, 1) then begin                                { Test the selected bits. }
        if (Arg5>=Arg3) or ((Arg3>=FieldWord23) or (Arg3>=FieldWord24)) then begin
          UartPortUpdateUartPort21(Arg11, 18904);
          exit;
        end;
        UartArea8 := 28;
        UartArea13 := FieldData18;
        UartArea7 := 2;
        UartArea9 := Arg3;
        UartPortUpdateUartPort29(UartArea7);
        UartArea8 := 28;
        UartArea13 := FieldData18;
        UartArea7 := 1;
        UartArea9 := Arg5;
        UartPortUpdateUartPort29(UartArea7);
      end;
      if FlagIsSet(Arg4, 2) then begin                                { Test the selected bits. }
        UartArea10 := 1;
      end else begin
        UartArea10 := 0;
      end;
      if FlagIsSet(Arg4, 1) then begin
        UartArea10 := UartArea10 or 2;
      end;
      UartArea8 := 30;
      UartArea13 := FieldData18;
      UartArea9Value := 0;
      UartPortUpdateUartPort29(UartArea7);
      if UartArea8=255 then begin
        UartPortUpdateUartPort21(Arg11, 12960);
        FieldValue47 := 0;
      end else begin
        FieldValue47 := ArgView;
        FieldValue48 := 0;
      end;
    end else begin
      UartArea8 := 30;
      UartArea13 := FieldData18;
      UartArea9 := 0;
      UartPortUpdateUartPort29(UartArea7);
      FieldValue47 := 0;
    end;
  end;
end;


function UartPortGetUartPort11(Arg4: pointer): byte;
var
  Temp2: TByteArray5;

begin
  if PFields8(Arg4)^.f<>0 then begin
    UartPortGetUartPort11 := 1;
  end else begin
    UartPortGetUartPort11 := 0;
  end;
end;


procedure UartPortUpdateUartPort24(Arg6: pointer; Arg3: byte; Arg5: byte; Arg4: byte);

begin
  PortResult := 0;
  with PView23(Arg6)^ do begin
    if Arg4<>0 then begin
      UartArea8 := 23;
      UartArea13 := FieldData19;
      UartArea7 := 1;
      UartPortUpdateUartPort29(UartArea7);
    end;
    if Arg3<>Arg5 then begin
      UartArea8 := 30;
      UartArea13 := FieldData19;
      UartArea10 := 2;
      UartArea11Value := Arg3;
      UartArea12 := Arg5;
      UartPortUpdateUartPort29(UartArea7);
      if UartArea8=255 then begin
        UartPortUpdateUartPort21(Arg6, 12960);
      end;
    end;
  end;
end;


procedure UartPortUpdateUartPort25(Arg8: pointer; Arg9: pointer; Arg11: pointer; Arg3: pointer; Arg4: pointer);

begin
  with PView24(Arg8)^ do begin
    UartArea8 := 10;
    UartArea13 := FieldData20;
  end;
  UartPortUpdateUartPort29(UartArea7);
  if UartArea14=255 then begin
    UartPortUpdateUartPort21(Arg8, 12960);
    with PView25(Arg3)^ do begin
      FieldWord25 := 0;
    end;
    with PView26(Arg9)^ do begin
      FieldWord26 := 0;
    end;
  end else begin
    PWord(Arg3)^ := UartArea7Word;
    PWord(Arg9)^ := PFields9(Arg8)^.f-PWord(Arg3)^;
  end;
  UartArea8 := 18;
  UartArea13 := PFields2(Arg8)^.f;
  UartPortUpdateUartPort29(UartArea7);
  if UartArea14=255 then begin
    UartPortUpdateUartPort21(Arg8, 12960);
    with PView27(Arg4)^ do begin
      FieldWord27 := 0;
    end;
    with PView28(Arg11)^ do begin
      FieldWord28 := 0;
    end;
  end else begin
    PWord(Arg11)^ := UartArea7Word;
    PWord(Arg4)^ := PFields10(Arg8)^.f-PWord(Arg11)^;
  end;
end;


procedure UartPortUpdateUartPort40(Arg3: pointer; Arg5: byte; Arg4: byte);

begin
  with PView29(Arg3)^ do begin
    if Arg5<>0 then begin
      UartArea8 := 16;
      UartArea13 := PFields2(Arg3)^.f;
      UartPortUpdateUartPort29(UartArea7);
      if UartArea8=255 then begin
        UartPortUpdateUartPort21(Arg3, 12960);
      end;
      if FlagIsSet(PFields4(Arg3)^.f, 4096) then begin                { Test the selected bits. }
        FieldCount27 := FieldCount28;
        FieldCount29 := FieldCount28;
      end;
    end;
  end;
  if Arg4<>0 then begin
    UartArea8 := 17;
    UartArea13 := PFields2(Arg3)^.f;
    UartPortUpdateUartPort29(UartArea7);
    if UartArea8=255 then begin
      UartPortUpdateUartPort21(Arg3, 12960);
    end;
  end;
end;


procedure UartPortUpdateUartPort27;

begin
  UartArea35 := longint(@UartPortUpdateUartPort3);
  UartArea36 := longint(@UartPortUpdateUartPort2);
  UartArea37 := longint(@UartPortUpdateUartPort30);
  ComArea3 := longint(@UartPortUpdateUartPort6);
  UartArea38 := longint(@UartPortUpdateUartPort7);
  ExtPArea39 := longint(@UartPortUpdateUartPort8);
  UartArea39 := longint(@UartPortUpdateUartPort9);
  CompArea4 := longint(@UartPortUpdateUartPort14);
  UartArea40 := longint(@UartPortUpdateUartPort34);
  FaxCArea30 := longint(@UartPortUpdateUartPort15);
  CompArea5 := longint(@UartPortGetUartPort2);
  UartArea41 := longint(@UartPortGetUartPort3);
  UartArea42 := longint(@UartPortUpdateUartPort35);
  ComArea5 := longint(@UartPortUpdateUartPort36);
  UartArea43 := longint(@UartPortUpdateUartPort37);
  UartArea44 := longint(@UartPortUpdateUartPort38);
  UartArea45 := longint(@UartPortUpdateUartPort39);
  CompArea6 := longint(@UartPortUpdateUartPort21);
  UartArea46 := longint(@UartPortGetUartPort8);
  UartArea47 := longint(@UartPortGetUartPort9);
  UartArea48 := longint(@UartPortUpdateUartPort22);
  UartArea49 := longint(@UartPortGetUartPort10);
  ComArea6 := longint(@UartPortUpdateUartPort23);
  UartArea50 := longint(@UartPortGetUartPort11);
  UartArea51 := longint(@UartPortUpdateUartPort24);
  ComArea7 := longint(@UartPortUpdateUartPort25);
  ComArea8 := longint(@UartPortUpdateUartPort40);
  UartArea52 := longint(@UartPortUpdateUartPort31);
end;


procedure UartPortUpdateUartPort41;

begin
  UartArea53 := longint(@UartPortUpdateUartPort15);
end;

end.
