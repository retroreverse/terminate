{ BIOS serial communications services. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ApInt14;
interface
uses Imports;
procedure ApInt14CallDos(Arg4: pointer);
procedure AllocateApInt14(var Arg6; Arg3: shortint; Arg4: longint);
procedure iInitPort(Arg7: pointer; Arg8: byte; Arg9: longint; Arg10: byte; Arg11: byte; Arg6: byte; Arg5: longint; Arg4:
    word);
procedure iDonePort(Arg4: pointer);
procedure ApInt14UpdateApInt1442(Arg6: word; Arg3: word; Arg5: word; Arg4: word);
procedure iSetLine(Arg10: pointer; Arg6: longint; Arg3: byte; Arg5: shortint; Arg4: shortint);
procedure iGetLine(Arg7: pointer; Arg12: pointer; Arg10: pointer; Arg6: pointer; Arg5: pointer; Arg4: byte);
procedure iSetModem(Arg3: longint; Arg5: word; Arg4: word);
procedure SetApInt14(Arg11: longint; Arg3: pointer; Arg4: pointer);
procedure ApInt14CallDos2(Arg3: pointer; var Arg4);
procedure ApInt14UpdateApInt1429(Arg6: pointer; Arg5: pointer; Arg4: word);
procedure ApInt14CallDos3(Arg5: pointer; Arg4: byte);
function iCharReady(Arg4: pointer): boolean;
function iTransReady(Arg4: pointer): boolean;
procedure RunApInt142(Arg4: longint);
procedure ApInt14UpdateApInt1443(Arg3: word; Arg5: word; Arg4: word);
procedure ApInt14UpdateApInt1444(Arg3: word; Arg5: word; Arg4: word);
procedure ApInt14UpdateApInt1445(Arg6: word; Arg3: word; Arg5: word; Arg4: word);
procedure ApInt14UpdateApInt1446(Arg6: word; Arg3: word; Arg5: word; Arg4: word);
procedure SetApInt142(Arg5: pointer; Arg4: word);
function GetApInt14(Arg4: pointer): byte;
function GetApInt142(Arg4: pointer): byte;
procedure RunApInt147(Arg11: longint; Arg6: word; Arg3: word; Arg5: word; Arg4: word);
function GetApInt143(Arg4: longint): byte;
procedure RunApInt148(Arg11: longint; Arg6: word; Arg3: word; Arg5: word; Arg4: word);
function GetApInt144(Arg4: longint): byte;
procedure RunApInt149(Arg6: longint; Arg3: word; Arg5: word; Arg4: word);
procedure ApInt14UpdateApInt1447(Arg7: word; Arg8: word; Arg9: pointer; Arg11: pointer; Arg3: pointer; Arg4: pointer);
procedure ApInt14UpdateApInt1448(Arg6: word; Arg3: word; Arg5: word; Arg4: word);
procedure SetApInt143;
procedure ApInt14UpdateApInt1449;
implementation

{ Update Int1Area2, Int1Area3, FieldValue and call Intr. }
procedure ApInt14CallDos(Arg4: pointer);

begin
  with PView(Arg4)^ do begin
    Int1Area2 := 3;
    Int1Area3 := FieldData;
    Intr(20, Int1Area);                                               { Call the Serial BIOS. }
    FieldValue := Int1Area;
    FieldValue2 := Int1Area2;
  end;
end;


{ Update PortResult, FieldValue3, TimeArea3View and call UpdateSmalHel3. }
procedure AllocateApInt14(var Arg6; Arg3: shortint; Arg4: longint);
var
  Value: byte;
  Value2: byte;

begin
  PortResult := 0;
  if Arg3>3 then begin
    PortResult := 8900;
  end else if not GetSmalHel3(pointer(Arg6), 166) then begin
    PortResult := 8;
  end else begin
    with PView2(pointer(Arg6))^ do begin
      Value := 0;
      Value2 := 9;
      while (Value=0) and (Value2<=36) do begin
        if TimeArea3View[Value2]=nil then begin
          FieldValue3 := Value2;
          TimeArea3View[Value2] := pointer(Arg6);
          Value := 1;
        end else begin
          inc(Value2);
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
        FieldWord := EngArea48;
        FieldValue14 := 0;
        FieldValue15 := 0;
        FieldValue16 := 1;
        FieldValue17 := 0;
        FieldValue18 := 0;
        FieldCount := longint(@iDonePort);
        FieldCount2 := longint(@ApPortUpdateApPort48);
        FieldCount3 := 0;
        FieldCount4 := longint(@ApPortGetApPort7);
        FieldValue19 := 0;
        FieldValue20 := 0;
        FieldValue21 := 0;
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
        FieldValue22 := 0;
        FieldCount11 := 0;
        FieldCount12 := 0;
        FieldCount13 := 0;
      end;
    end;
  end;
end;


{ Update PortResult, TimeArea3View and call AllocateApInt14. }
procedure iInitPort(Arg7: pointer; Arg8: byte; Arg9: longint; Arg10: byte; Arg11: byte; Arg6: byte; Arg5: longint; Arg4:
    word);

begin
  PortResult := 0;
  AllocateApInt14(PPointer(Arg7)^, Arg8, Arg5);
  if PortResult<>0 then begin
    exit;
  end;
  with PView3(PPointer(Arg7)^)^ do begin
    iSetLine(PPointer(Arg7)^, Arg9, Arg10, Arg11, Arg6);
    if PortResult<>0 then begin
      UpdateSmalHel3(PPointer(Arg7)^, 166);
      TimeArea3View[FieldValue23] := nil;
    end;
  end;
end;


{ Update PortResult, TimeArea3View and call UpdateSmalHel3. }
procedure iDonePort(Arg4: pointer);

begin
  PortResult := 0;
  TimeArea3View[PFields(PPointer(Arg4)^)^.f] := nil;
  UpdateSmalHel3(PPointer(Arg4)^, 166);
  PPointer(Arg4)^ := nil;
end;


{ Leave state unchanged; this entry has an empty body. }
procedure ApInt14UpdateApInt1442(Arg6: word; Arg3: word; Arg5: word; Arg4: word);

begin
end;


{ Dispatch on ArgView and call SetApInt142, Intr. }
procedure iSetLine(Arg10: pointer; Arg6: longint; Arg3: byte; Arg5: shortint; Arg4: shortint);
var
  Value: byte;
  Value2: byte;
  Value3: byte;
  Value4: byte;
  Num: word;
  ArgView: word absolute Arg6;

begin
  PortResult := 0;
  Int1Area2 := 0;
  case ArgView of
    110: begin
      Value := 0;
    end;
    150: begin
      Value := 1;
    end;
    300: begin
      Value := 2;
    end;
    600: begin
      Value := 3;
    end;
    1200: begin
      Value := 4;
    end;
    2400: begin
      Value := 5;
    end;
    4800: begin
      Value := 6;
    end;
    9600: begin
      Value := 7;
    end;
  else
    SetApInt142(Arg10, 8903);
    exit;
  end;
  case Arg3 of
    0: begin
      Value2 := 0;
    end;
    1: begin
      Value2 := 1;
    end;
    2: begin
      Value2 := 3;
    end;
  else
    SetApInt142(Arg10, 8907);
    exit;
  end;
  Value4 := Arg4-1;
  Value3 := Arg5-5;
  Int1Area := Value3+(Value shl 5+Value2 shl 3+Value4 shl 2);
  Int1Area3 := shortint(PFields2(Arg10)^.f and 7);
  Num := Int1AreaWord;
  Intr(20, Int1Area);                                                 { Call the Serial BIOS. }
  with PView4(Arg10)^ do begin
    FieldValue24 := Int1Area2;
    FieldValue25 := Int1Area;
    FieldValue26 := 0;
    FieldValue27 := 0;
    FieldCount14 := Arg6;
    FieldValue28 := Arg3;
    FieldData3 := Arg5;
    FieldData4 := Arg4;
  end;
end;


{ Call PLongint and PByte. }
procedure iGetLine(Arg7: pointer; Arg12: pointer; Arg10: pointer; Arg6: pointer; Arg5: pointer; Arg4: byte);

begin
  with PView5(Arg7)^ do begin
    if Arg4=0 then begin
      PLongint(Arg12)^ := FieldCount15;
      PByte(Arg10)^ := FieldValue29;
      PByte(Arg6)^ := FieldValue30;
      PByte(Arg5)^ := FieldValue31;
    end else begin
      PLongint(Arg12)^ := 0;
      PByte(Arg6)^ := 5;
      PByte(Arg5)^ := 1;
      SetApInt142(Arg7, 18911);
    end;
  end;
end;


{ Call SetApInt142. }
procedure iSetModem(Arg3: longint; Arg5: word; Arg4: word);

begin
  SetApInt142(pointer(Arg3), 18911);
end;


{ Call SetApInt142 and PByte. }
procedure SetApInt14(Arg11: longint; Arg3: pointer; Arg4: pointer);

begin
  SetApInt142(pointer(Arg11), 18911);
  PByte(Arg3)^ := 0;
  PByte(Arg4)^ := 0;
end;


{ Update PortResult, FieldValue32, Int1Area2 and call Intr. }
procedure ApInt14CallDos2(Arg3: pointer; var Arg4);

begin
  PortResult := 0;
  with PView6(Arg3)^ do begin
    if FieldValue32<>0 then begin
      FieldValue32 := 0;
      byte(Arg4) := FieldValue33;
    end else begin
      Int1Area2 := 2;
      Int1Area3 := FieldData5;
      Intr(20, Int1Area);                                             { Call the Serial BIOS. }
      if Int1Area2 and 128=128 then begin
        byte(Arg4) := 255;
        SetApInt142(Arg3, 12923);
      end else begin
        byte(Arg4) := Int1Area;
        FieldValue34 := Int1Area2;
        if FieldValue34 and 14<>0 then begin
          SetApInt142(Arg3, 12911);
        end;
      end;
    end;
  end;
end;


{ Update FieldValue36, FieldValue35 and call PByte. }
procedure ApInt14UpdateApInt1429(Arg6: pointer; Arg5: pointer; Arg4: word);

begin
  with PView7(Arg6)^ do begin
    if Arg4<>1 then begin
      PByte(Arg5)^ := 255;
      SetApInt142(Arg6, 18904);
    end else if FieldValue35<>0 then begin
      PByte(Arg5)^ := FieldValue36;
    end else if not iCharReady(Arg6) then begin
      PByte(Arg5)^ := 255;
      SetApInt142(Arg6, 12922);
    end else begin
      ApInt14CallDos2(Arg6, PByte(Arg5)^);
      FieldValue36 := PByte(Arg5)^;
      FieldValue35 := 1;
    end;
  end;
end;


{ Update PortResult, Int1Area, Int1Area2 and call Intr. }
procedure ApInt14CallDos3(Arg5: pointer; Arg4: byte);

begin
  PortResult := 0;
  with PView8(Arg5)^ do begin
    Int1Area := Arg4;
    Int1Area2 := 1;
    Int1Area3 := FieldData6;
    Intr(20, Int1Area);                                               { Call the Serial BIOS. }
    if Int1Area2 and 128=128 then begin
      SetApInt142(Arg5, 12910);
    end else begin
      FieldValue37 := Int1Area2;
    end;
  end;
end;


{ Return odd(Temp3.f). }
function iCharReady(Arg4: pointer): boolean;
var
  Temp: TByteArray12;  { temp }
  Num2: word;
  Temp2: TStr5;  { temp2 }
  Temp3: TFields3 absolute Temp2;
  Value5: byte absolute Temp2;

begin
  with PView9(Arg4)^ do begin
    Temp3.f := 3;
    Num2 := FieldData7;
    Intr(20, Value5);                                                 { Call the Serial BIOS. }
    FieldValue38 := Value5;
    FieldValue39 := Temp3.f;
  end;
  iCharReady := odd(Temp3.f);
end;


{ Update Int1Area2, Int1Area3, FieldValue40 and call Intr. }
function iTransReady(Arg4: pointer): boolean;

begin
  with PView10(Arg4)^ do begin
    Int1Area2 := 3;
    Int1Area3 := FieldData8;
    Intr(20, Int1Area);                                               { Call the Serial BIOS. }
    FieldValue40 := Int1Area;
    FieldValue41 := Int1Area2;
  end;
  iTransReady := Int1Area2 and 64=64;
end;


{ Call SetApInt142. }
procedure RunApInt142(Arg4: longint);

begin
  SetApInt142(pointer(Arg4), 18911);
end;


{ Leave state unchanged; this entry has an empty body. }
procedure ApInt14UpdateApInt1443(Arg3: word; Arg5: word; Arg4: word);

begin
end;


{ Leave state unchanged; this entry has an empty body. }
procedure ApInt14UpdateApInt1444(Arg3: word; Arg5: word; Arg4: word);

begin
end;


{ Leave state unchanged; this entry has an empty body. }
procedure ApInt14UpdateApInt1445(Arg6: word; Arg3: word; Arg5: word; Arg4: word);

begin
end;


{ Leave state unchanged; this entry has an empty body. }
procedure ApInt14UpdateApInt1446(Arg6: word; Arg3: word; Arg5: word; Arg4: word);

begin
end;


{ Call FieldData9. }
procedure SetApInt142(Arg5: pointer; Arg4: word);

begin
  PortResult := Arg4;
  with PView11(Arg5)^ do begin
    if longint(@ApPortUpdateApPort48)<>FieldCount16 then begin
      FieldData9(FieldCount17, Arg4);
      if FieldValue42<>0 then begin
        PortResult := PortResult mod 10000;
      end;
    end;
  end;
end;


{ Call ApInt14CallDos and compute the return value. }
function GetApInt14(Arg4: pointer): byte;

begin
  ApInt14CallDos(Arg4);
  GetApInt14 := PFields4(Arg4)^.f;
end;


{ Call ApInt14CallDos and compute the return value. }
function GetApInt142(Arg4: pointer): byte;

begin
  ApInt14CallDos(Arg4);
  GetApInt142 := PFields5(Arg4)^.f;
end;


{ Call SetApInt142. }
procedure RunApInt147(Arg11: longint; Arg6: word; Arg3: word; Arg5: word; Arg4: word);

begin
  SetApInt142(pointer(Arg11), 18911);
end;


{ Call SetApInt142 and compute the return value. }
function GetApInt143(Arg4: longint): byte;

begin
  SetApInt142(pointer(Arg4), 18911);
  GetApInt143 := 0;
end;


{ Call SetApInt142. }
procedure RunApInt148(Arg11: longint; Arg6: word; Arg3: word; Arg5: word; Arg4: word);

begin
  SetApInt142(pointer(Arg11), 18911);
end;


{ Call SetApInt142 and compute the return value. }
function GetApInt144(Arg4: longint): byte;

begin
  SetApInt142(pointer(Arg4), 18911);
  GetApInt144 := 0;
end;


{ Call SetApInt142. }
procedure RunApInt149(Arg6: longint; Arg3: word; Arg5: word; Arg4: word);

begin
  SetApInt142(pointer(Arg6), 18911);
end;


{ Call PWord. }
procedure ApInt14UpdateApInt1447(Arg7: word; Arg8: word; Arg9: pointer; Arg11: pointer; Arg3: pointer; Arg4: pointer);

begin
  PWord(Arg9)^ := 65535;
  PWord(Arg11)^ := 65535;
  PWord(Arg3)^ := 1;
  PWord(Arg4)^ := 0;
end;


{ Leave state unchanged; this entry has an empty body. }
procedure ApInt14UpdateApInt1448(Arg6: word; Arg3: word; Arg5: word; Arg4: word);

begin
end;


{ Update UartArea35, UartArea36, UartArea37. }
procedure SetApInt143;

begin
  UartArea35 := longint(@iInitPort);
  UartArea36 := longint(@AllocateApInt14);
  UartArea37 := longint(@iDonePort);
  ComArea3 := longint(@iSetLine);
  UartArea38 := longint(@iGetLine);
  ExtPArea39 := longint(@iSetModem);
  UartArea39 := longint(@SetApInt14);
  UartArea40 := longint(@ApInt14UpdateApInt1429);
  CompArea4 := longint(@ApInt14CallDos2);
  FaxCArea30 := longint(@ApInt14CallDos3);
  CompArea5 := longint(@iCharReady);
  UartArea41 := longint(@iTransReady);
  UartArea42 := longint(@RunApInt142);
  ComArea5 := longint(@ApInt14UpdateApInt1443);
  UartArea43 := longint(@ApInt14UpdateApInt1444);
  UartArea44 := longint(@ApInt14UpdateApInt1445);
  UartArea45 := longint(@ApInt14UpdateApInt1446);
  CompArea6 := longint(@SetApInt142);
  UartArea46 := longint(@GetApInt14);
  UartArea47 := longint(@GetApInt142);
  UartArea48 := longint(@RunApInt147);
  UartArea49 := longint(@GetApInt143);
  ComArea6 := longint(@RunApInt148);
  UartArea50 := longint(@GetApInt144);
  UartArea51 := longint(@RunApInt149);
  ComArea7 := longint(@ApInt14UpdateApInt1447);
  ComArea8 := longint(@ApInt14UpdateApInt1448);
  UartArea52 := longint(@ApInt14UpdateApInt1442);
end;


{ Update UartArea53. }
procedure ApInt14UpdateApInt1449;

begin
  UartArea53 := longint(@ApInt14CallDos3);
end;

end.
