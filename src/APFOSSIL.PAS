{ FOSSIL communications services. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ApFossil;
interface
uses Imports;
procedure ApFossilUpdateApFossil42(var Arg4);
procedure SetApFossil(Arg4: pointer);
procedure ApFossilClearBuffer(Arg3: pointer; var Arg4);
procedure AllocateApFossil(var Arg6; Arg3: shortint; Arg4: longint);
procedure fInitPort(Arg7: pointer; Arg8: byte; Arg9: longint; Arg10: byte; Arg11: byte; Arg6: byte; Arg5: longint; Arg4:
    word);
procedure ApFossilClearApFossil3(Arg4: pointer);
procedure ApFossilUpdateApFossil43(var Arg4);
procedure ApFossilUpdateApFossil44(Arg6: word; Arg3: word; Arg5: word; Arg4: word);
function GetApFossil(Arg3: longint; var Arg4): boolean;
procedure ApFossilClearApFossil4(Arg10: pointer; Arg6: pointer; Arg3: byte; Arg5: shortint; Arg4: shortint);
procedure DispatchApFossil(Arg7: pointer; var Arg12; var Arg10; var Arg6; var Arg5; Arg4: byte);
procedure SetApFossil12(Arg3: pointer; Arg5: byte; Arg4: byte);
procedure ApFossilUpdateApFossil45(Arg11: longint; Arg3: pointer; Arg4: pointer);
function fCharReady(Arg4: pointer): boolean;
procedure ApFossilUpdateApFossil31(Arg4: pointer);
procedure fGetChar(Arg3: pointer; var Arg4);
procedure ApFossilUpdateApFossil32(Arg3: pointer; var Arg4);
procedure ApFossilUpdateApFossil33(Arg3: pointer; Arg4: pointer);
procedure ApFossilUpdateApFossil46(Arg6: pointer; var Arg5; Arg4: word);
procedure ApFossilUpdateApFossil47(Arg6: pointer; var Arg5; Arg4: word);
procedure ApFossilUpdateApFossil48(Arg6: pointer; Arg5: pointer; Arg4: word);
procedure fPutChar(Arg5: pointer; Arg4: byte);
function ApFossilGetApFossil5(Arg4: pointer): boolean;
function fTransReady(Arg4: pointer): boolean;
procedure RunApFossil(Arg4: longint);
procedure ApFossilUpdateApFossil49(Arg3: word; Arg5: word; Arg4: word);
procedure ApFossilUpdateApFossil50(Arg3: word; Arg5: word; Arg4: word);
procedure ApFossilUpdateApFossil51(Arg6: word; Arg3: word; Arg5: word; Arg4: word);
procedure ApFossilUpdateApFossil52(Arg6: word; Arg3: word; Arg5: word; Arg4: word);
procedure SetApFossil6(Arg5: pointer; Arg4: word);
function GetApFossil2(Arg4: pointer): byte;
function GetApFossil3(Arg4: pointer): byte;
procedure RunApFossil11(Arg11: pointer; Arg6: byte; Arg3: word; Arg5: word; Arg4: word);
function GetApFossil4(Arg4: pointer): byte;
procedure SetApFossil8(Arg11: pointer; Arg6: byte; Arg3: word; Arg5: word; Arg4: word);
function GetApFossil5(Arg4: pointer): byte;
procedure RunApFossil6(Arg6: longint; Arg3: word; Arg5: word; Arg4: word);
procedure SetApFossil9(Arg8: pointer; Arg9: pointer; Arg11: pointer; Arg3: pointer; Arg4: pointer);
procedure ApFossilUpdateApFossil53(Arg3: pointer; Arg5: byte; Arg4: byte);
procedure SetApFossil10;
procedure ApFossilUpdateApFossil54;
implementation

{ Call Intr. }
procedure ApFossilUpdateApFossil42(var Arg4);

begin
  Intr(20, byte(Arg4));                                               { Call the Serial BIOS. }
end;


{ Update FossArea7, FossArea12, FieldValue and call ApFossilUpdateApFossil42. }
procedure SetApFossil(Arg4: pointer);

begin
  with PView(Arg4)^ do begin
    FossArea7 := 3;
    FossArea12 := FieldData;
    ApFossilUpdateApFossil42(FossArea6);
    FieldValue := FossArea6 and FossArea4;
    FieldValue2 := FossArea7 and FossArea3;
  end;
end;


{ Update FossArea14, FossArea13, FossArea7 and call fillchar. }
procedure ApFossilClearBuffer(Arg3: pointer; var Arg4);

begin
  fillchar(byte(Arg4), 21, 255);                                      { Initialise the work area. }
  FossArea14 := seg(byte(Arg4));
  FossArea13 := ofs(byte(Arg4));
  FossArea7 := 27;
  FossArea10 := 21;
  FossArea12 := PFields(Arg3)^.f;
  ApFossilUpdateApFossil42(FossArea6);
end;


{ Fill the buffer at FossArea6. }
procedure AllocateApFossil(var Arg6; Arg3: shortint; Arg4: longint);
var
  Value: byte;
  Idx: byte;

begin
  PortResult := 0;
  fillchar(FossArea6, 20, 0);                                         { Initialise the work area. }
  FossArea7 := 4;
  FossArea8 := 0;
  FossArea12 := Arg3;
  ApFossilUpdateApFossil42(FossArea6);
  if FossArea6Word<>6484 then begin
    PortResult := 2950;
  end else begin
    FossArea := FossArea8Value;
    if not GetSmalHel3(pointer(Arg6), 166) then begin
      PortResult := 8;
    end else begin
      with PView2(pointer(Arg6))^ do begin
        Value := 0;
        Idx := 9;
        while (Value=0) and (Idx<=36) do begin
          if TimeArea3View[Idx]=nil then begin
            FieldValue3 := Idx;
            TimeArea3View[Idx] := pointer(Arg6);
            Value := 1;
          end else begin
            inc(Idx);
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
          FieldWord := EngArea48 or DgroArea14;
          FieldValue14 := 0;
          FieldValue15 := 0;
          FieldValue16 := 1;
          FieldValue17 := 0;
          FieldValue18 := 0;
          FieldCount := longint(@ApFossilUpdateApFossil43);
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
          if not GetSmalHel3(FieldCount5, FossArea5) then begin
            PortResult := 8;
            ApFossilUpdateApFossil43(pointer(Arg6));
          end else begin
            FieldCount6 := FieldCount5;
            FieldCount14 := FieldCount5;
            FieldCount7 := FieldCount5;
            inc(FieldWord6, FossArea5);
            DispatchApFossil(pointer(Arg6), FieldValue22, FieldValue23, FieldValue24, FieldValue25, 1);
          end;
        end;
      end;
    end;
  end;
end;


{ Update PortResult, TimeArea3View, FieldWord7 and call AllocateApFossil. }
procedure fInitPort(Arg7: pointer; Arg8: byte; Arg9: longint; Arg10: byte; Arg11: byte; Arg6: byte; Arg5: longint; Arg4:
    word);

begin
  PortResult := 0;
  AllocateApFossil(PPointer(Arg7)^, Arg8, Arg5);
  if PortResult<>0 then begin
    exit;
  end;
  with PView3(PPointer(Arg7)^)^ do begin
    ApFossilClearApFossil4(PPointer(Arg7)^, pointer(Arg9), Arg10, Arg11, Arg6);
    if PortResult<>0 then begin
      UpdateSmalHel3(PPointer(Arg7)^, 166);
      TimeArea3View[FieldValue26] := nil;
    end;
    FieldWord7 := Arg4 or 4096;
  end;
end;


{ Fill the buffer at FossArea6. }
procedure ApFossilClearApFossil3(Arg4: pointer);

begin
  fillchar(FossArea6, 20, 0);                                         { Initialise the work area. }
  FossArea7 := 30;
  FossArea12 := shortint(PFields2(Arg4)^.f and 7);
  FossArea10Value := 255;
end;


{ Update PortResult, Idx, FossArea7 and call ApFossilUpdateApFossil42. }
procedure ApFossilUpdateApFossil43(var Arg4);
var
  Idx: word;

begin
  PortResult := 0;
  if pointer(Arg4)=nil then begin
    exit;
  end;
  Idx := PFields3(pointer(Arg4))^.f;
  FossArea7 := 5;
  FossArea12 := PFields(pointer(Arg4))^.f;
  ApFossilUpdateApFossil42(FossArea6);
  if (FossArea>=30) and (FossArea2>38400) then begin
    ApFossilClearApFossil3(pointer(Arg4));
  end;
  FossArea := 0;
  FossArea2 := 0;
  with PView4(pointer(Arg4))^ do begin
    if FlagIsSet(FieldWord8, 4096) then begin                         { Test the selected bits. }
      UpdateSmalHel3(FieldValue27, FossArea5);
    end;
  end;
  UpdateSmalHel3(pointer(Arg4), 166);
  pointer(Arg4) := nil;
  TimeArea3View[Idx] := nil;
end;


{ Update PortResult. }
procedure ApFossilUpdateApFossil44(Arg6: word; Arg3: word; Arg5: word; Arg4: word);

begin
  PortResult := 18911;
end;


{ Set the result to true or false. }
function GetApFossil(Arg3: longint; var Arg4): boolean;

begin
  GetApFossil := true;
  case Arg3 div 10 of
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
      byte(Arg4) := 0;
    end;
    3840: begin
      byte(Arg4) := 1;
    end;
  else
    byte(Arg4) := 0;
    GetApFossil := false;
  end;
end;


{ Fill the buffer at FossArea6. }
procedure ApFossilClearApFossil4(Arg10: pointer; Arg6: pointer; Arg3: byte; Arg5: shortint; Arg4: shortint);
var
  Value: byte;
  Idx: byte;
  Value2: byte;
  Addr: byte;  { addr }
  Temp: word;  { temp }
  ArgView: longint absolute Arg6;

begin
  PortResult := 0;
  if (FossArea>=30) and (ArgView>38400) then begin
    fillchar(FossArea6, 20, 0);                                       { Initialise the work area. }
    FossArea7 := 30;
    case Arg3 of
      0: begin
        FossArea9 := 0;
      end;
      1: begin
        FossArea9 := 1;
      end;
      2: begin
        FossArea9 := 2;
      end;
      3: begin
        FossArea9 := 3;
      end;
      4: begin
        FossArea9 := 4;
      end;
    end;
    if Arg4<>0 then begin
      FossArea8Value := 1;
    end;
    case Arg5 of
      5: begin
        FossArea11 := 0;
      end;
      6: begin
        FossArea11 := 1;
      end;
      7: begin
        FossArea11 := 2;
      end;
      8: begin
        FossArea11 := 3;
      end;
    end;
    if ArgView=57600 then begin
      FossArea10Value := 130;
    end else begin
      FossArea10Value := 132;
    end;
    FossArea12 := shortint(PFields2(Arg10)^.f and 7);
    Temp := FossArea6Word;
    ApFossilUpdateApFossil42(FossArea6);
    if Temp=FossArea6Word then begin
      SetApFossil6(Arg10, 8900);
      exit;
    end;
    FossArea2 := longint(Arg6);
  end else begin
    if (FossArea>=30) and (FossArea2>38400) then begin
      ApFossilClearApFossil3(Arg10);
    end;
    FossArea7 := 0;
    if Arg6=nil then begin
      if GetApFossil(PFields4(Arg10)^.f, Value) then begin
      end;
    end else if not GetApFossil(longint(Arg6), Value) then begin
      SetApFossil6(Arg10, 8903);
      exit;
    end;
    case Arg3 of
      0: begin
        Idx := 0;
      end;
      1: begin
        Idx := 1;
      end;
      2: begin
        Idx := 3;
      end;
    else
      SetApFossil6(Arg10, 8907);
      exit;
    end;
    Addr := Arg4-1;
    Value2 := Arg5-5;
    FossArea6 := Value2+(Value shl 5+Idx shl 3+Addr shl 2);
    FossArea12 := shortint(PFields2(Arg10)^.f and 7);
    Temp := FossArea6Word;
    ApFossilUpdateApFossil42(FossArea6);
    if Temp=FossArea6Word then begin
      SetApFossil6(Arg10, 8900);
    end else begin
      with PView5(Arg10)^ do begin
        if Arg6<>nil then begin
          FieldCount15 := longint(Arg6);
        end;
        FieldValue28 := Arg3;
        FieldData3 := Arg5;
        FieldData4 := Arg4;
      end;
    end;
  end;
end;


{ Call ApFossilClearBuffer. }
procedure DispatchApFossil(Arg7: pointer; var Arg12; var Arg10; var Arg6; var Arg5; Arg4: byte);
var
  Idx: TByteArray2;
  Value2: byte;
  Temp2: TByteArray18;  { argument to ApFossilClearBuffer }

begin
  with PView6(Arg7)^ do begin
    if Arg4=0 then begin
      longint(Arg12) := FieldCount16;
      byte(Arg10) := FieldValue29;
      byte(Arg6) := FieldValue30;
      byte(Arg5) := FieldValue31;
    end else begin
      ApFossilClearBuffer(Arg7, Temp2);
      case Value2 shr 5 of
        2: begin
          longint(Arg12) := 300;
        end;
        3: begin
          longint(Arg12) := 600;
        end;
        4: begin
          longint(Arg12) := 1200;
        end;
        5: begin
          longint(Arg12) := 2400;
        end;
        6: begin
          longint(Arg12) := 4800;
        end;
        7: begin
          longint(Arg12) := 9600;
        end;
        0: begin
          longint(Arg12) := 19200;
        end;
        1: begin
          longint(Arg12) := 38400;
        end;
      end;
      byte(Arg10) := 0;
      byte(Arg6) := 8;
      byte(Arg5) := 1;
    end;
  end;
  if FossArea2>38400 then begin
    longint(Arg12) := FossArea2;
  end;
end;


{ Update FossArea7, FossArea6, FossArea12 and call ApFossilUpdateApFossil42. }
procedure SetApFossil12(Arg3: pointer; Arg5: byte; Arg4: byte);

begin
  with PView7(Arg3)^ do begin
    FossArea7 := 6;
    FossArea6 := Arg5;
    FossArea12 := FieldData5;
    ApFossilUpdateApFossil42(FossArea6);
    if Arg5<>0 then begin
      FieldValue32 := FieldValue32 or 1;
    end else begin
      FieldValue32 := FieldValue32 and 254;
    end;
    if Arg4<>0 then begin
      FieldValue32 := FieldValue32 or 2;
    end else begin
      FieldValue32 := FieldValue32 and 253;
    end;
  end;
end;


{ Call SetApFossil6 and PByte. }
procedure ApFossilUpdateApFossil45(Arg11: longint; Arg3: pointer; Arg4: pointer);

begin
  SetApFossil6(pointer(Arg11), 18911);
  PByte(Arg3)^ := 1;
  PByte(Arg4)^ := 1;
end;


{ Return odd(FossArea7). }
function fCharReady(Arg4: pointer): boolean;

begin
  with PView8(Arg4)^ do begin
    FossArea7 := 3;
    FossArea12 := FieldData6;
    ApFossilUpdateApFossil42(FossArea6);
    FieldValue33 := FossArea6 and FossArea4;
    FieldValue34 := FossArea7 and FossArea3;
  end;
  fCharReady := odd(FossArea7);
end;


{ Call ApFossilUpdateApFossil30. }
procedure ApFossilUpdateApFossil31(Arg4: pointer);
var
  Idx: integer;

  { Update FossArea7, FossArea14, FossArea13 and call ApFossilUpdateApFossil42. }
  procedure ApFossilUpdateApFossil30;

  begin
    with PView9(Arg4)^ do begin
      FossArea7 := 24;
      FossArea14 := FieldWord9;
      FossArea13 := FieldWord10;
      FossArea10 := Idx;
      FossArea12 := FieldData7;
      ApFossilUpdateApFossil42(FossArea6);
      inc(FieldWord11, FossArea6Word);
      inc(FieldWord10, FossArea6Word);
      if FieldCount17=FieldCount18 then begin
        FieldCount17 := FieldCount19;
      end;
    end;
  end;


begin
  with PView10(Arg4)^ do begin
    if FieldWord12>=FieldWord13 then begin
      if fCharReady(Arg4) then begin
        Idx := FieldWord14-FieldWord12;
        ApFossilUpdateApFossil30;
      end;
      if fCharReady(Arg4) and (FieldCount20=FieldCount21) then begin
        Idx := FieldWord13-FieldWord15;
        if Idx>0 then begin
          ApFossilUpdateApFossil30;
        end;
      end;
    end else if fCharReady(Arg4) then begin
      Idx := FieldWord13-FieldWord12;
      if Idx>0 then begin
        ApFossilUpdateApFossil30;
      end;
    end;
  end;
end;


{ Update FossArea7, FossArea12, FieldValue35 and call ApFossilUpdateApFossil42. }
procedure fGetChar(Arg3: pointer; var Arg4);

begin
  with PView11(Arg3)^ do begin
    if ApFossilGetApFossil5(Arg3) then begin
      FossArea7 := 2;
      FossArea12 := FieldData8;
      ApFossilUpdateApFossil42(FossArea6);
      if FossArea7 and 7=7 then begin
        byte(Arg4) := 255;
        SetApFossil6(Arg3, 12923);
      end else begin
        byte(Arg4) := FossArea6;
        FieldValue35 := FossArea7 and FossArea3;
      end;
    end else begin
      SetApFossil6(Arg3, 12922);
    end;
  end;
end;


{ Call ApFossilUpdateApFossil31 and SetApFossil6. }
procedure ApFossilUpdateApFossil32(Arg3: pointer; var Arg4);

begin
  with PView12(Arg3)^ do begin
    if (FieldCount22=longint(FieldPtr)) and fCharReady(Arg3) then begin
      ApFossilUpdateApFossil31(Arg3);
    end;
    if FieldWord16>0 then begin
      byte(Arg4) := PByte(FieldPtr)^;
      inc(FieldWord17);
      if longint(FieldPtr)=FieldCount23 then begin
        FieldPtr := FieldPtr2;
      end;
      dec(FieldWord16);
    end else begin
      SetApFossil6(Arg3, 12922);
    end;
  end;
end;


{ Update PortResult and call ApFossilUpdateApFossil32. }
procedure ApFossilUpdateApFossil33(Arg3: pointer; Arg4: pointer);

begin
  PortResult := 0;
  if FlagIsSet(PFields5(Arg3)^.f, 4096) then begin                    { Test the selected bits. }
    ApFossilUpdateApFossil32(Arg3, PByte(Arg4)^);
  end else begin
    fGetChar(Arg3, PByte(Arg4)^);
  end;
end;


{ Update FossArea7, FossArea12, PortResult and call SetApFossil6. }
procedure ApFossilUpdateApFossil46(Arg6: pointer; var Arg5; Arg4: word);

begin
  if Arg4<>1 then begin
    byte(Arg5) := 255;
    SetApFossil6(Arg6, 18904);
  end else begin
    with PView13(Arg6)^ do begin
      FossArea7 := 12;
      FossArea12 := FieldData9;
      ApFossilUpdateApFossil42(FossArea6);
      if FossArea7=255 then begin
        SetApFossil6(Arg6, 12922);
      end else begin
        PortResult := 0;
        FieldValue36 := FossArea7 and FossArea3;
        byte(Arg5) := FossArea6;
      end;
    end;
  end;
end;


{ Update PortResult, Temp, Addr and call ApFossilUpdateApFossil31. }
procedure ApFossilUpdateApFossil47(Arg6: pointer; var Arg5; Arg4: word);
var
  Addr: pointer;  { argument to PByte }
  Temp: word;  { temp }
  Num: word absolute Addr;

begin
  PortResult := 0;
  with PView14(Arg6)^ do begin
    if Arg4>FieldWord18 then begin
      ApFossilUpdateApFossil31(Arg6);
      if Arg4>FieldWord18 then begin
        byte(Arg5) := 255;
        SetApFossil6(Arg6, 18904);
        exit;
      end;
    end;
    Temp := FieldWord19+Arg4-1;
    if Temp>=FieldWord20 then begin
      dec(Temp, FossArea5);
    end;
    Addr := FieldPtr3;
  end;
  inc(Num, Temp);
  byte(Arg5) := PByte(Addr)^;
end;


{ Call ApFossilUpdateApFossil47 and ApFossilUpdateApFossil46. }
procedure ApFossilUpdateApFossil48(Arg6: pointer; Arg5: pointer; Arg4: word);

begin
  PortResult := 0;
  if FlagIsSet(PFields5(Arg6)^.f, 4096) then begin                    { Test the selected bits. }
    ApFossilUpdateApFossil47(Arg6, PByte(Arg5)^, Arg4);
  end else begin
    ApFossilUpdateApFossil46(Arg6, PByte(Arg5)^, Arg4);
  end;
end;


{ Update PortResult, FossArea6, FossArea7 and call ApFossilUpdateApFossil42. }
procedure fPutChar(Arg5: pointer; Arg4: byte);

begin
  PortResult := 0;
  with PView15(Arg5)^ do begin
    FossArea6 := Arg4;
    if FlagIsSet(FossArea15, 8192) then begin                         { Test the selected bits. }
      FossArea7 := 1;
    end else begin
      FossArea7 := 11;
    end;
    FossArea12 := FieldData10;
    ApFossilUpdateApFossil42(FossArea6);
    if not FlagIsSet(FossArea15, 8192) and (FossArea6Word=0) then begin
      SetApFossil6(Arg5, 12921);
    end else begin
      FieldValue37 := FossArea6 and FossArea4;
      FieldValue38 := FossArea7 and FossArea3;
    end;
  end;
end;


{ Set the result to fCharReady(Arg4) or true. }
function ApFossilGetApFossil5(Arg4: pointer): boolean;

begin
  with PView16(Arg4)^ do begin
    ApFossilGetApFossil5 := fCharReady(Arg4);
    { Test the selected bits. }
    if FlagIsSet(FieldWord21, 4096) and (FieldCount24<>FieldCount25) then begin
      ApFossilGetApFossil5 := true;
    end;
  end;
end;


{ Update FossArea7, FossArea12, FieldValue39 and call ApFossilUpdateApFossil42. }
function fTransReady(Arg4: pointer): boolean;

begin
  with PView17(Arg4)^ do begin
    FossArea7 := 3;
    FossArea12 := FieldData11;
    ApFossilUpdateApFossil42(FossArea6);
    FieldValue39 := FossArea6 and FossArea4;
    FieldValue40 := FossArea7 and FossArea3;
  end;
  fTransReady := FossArea7 and 32=32;
end;


{ Call SetApFossil6. }
procedure RunApFossil(Arg4: longint);

begin
  SetApFossil6(pointer(Arg4), 18911);
end;


{ Leave state unchanged; this entry has an empty body. }
procedure ApFossilUpdateApFossil49(Arg3: word; Arg5: word; Arg4: word);

begin
end;


{ Leave state unchanged; this entry has an empty body. }
procedure ApFossilUpdateApFossil50(Arg3: word; Arg5: word; Arg4: word);

begin
end;


{ Leave state unchanged; this entry has an empty body. }
procedure ApFossilUpdateApFossil51(Arg6: word; Arg3: word; Arg5: word; Arg4: word);

begin
end;


{ Leave state unchanged; this entry has an empty body. }
procedure ApFossilUpdateApFossil52(Arg6: word; Arg3: word; Arg5: word; Arg4: word);

begin
end;


{ Call FieldData12. }
procedure SetApFossil6(Arg5: pointer; Arg4: word);

begin
  PortResult := Arg4;
  with PView18(Arg5)^ do begin
    if longint(@ApPortUpdateApPort48)<>FieldCount26 then begin
      FieldData12(FieldCount27, Arg4);
      if FieldValue41<>0 then begin
        PortResult := PortResult mod 10000;
      end;
    end;
  end;
end;


{ Call SetApFossil and compute the return value. }
function GetApFossil2(Arg4: pointer): byte;

begin
  SetApFossil(Arg4);
  GetApFossil2 := PFields6(Arg4)^.f;
end;


{ Call SetApFossil and compute the return value. }
function GetApFossil3(Arg4: pointer): byte;

begin
  SetApFossil(Arg4);
  GetApFossil3 := PFields7(Arg4)^.f;
end;


{ Update PortResult, FossArea7, FossArea6 and call SetApFossil6. }
procedure RunApFossil11(Arg11: pointer; Arg6: byte; Arg3: word; Arg5: word; Arg4: word);

  { Update PortResult, FossArea7, FossArea6 and call SetApFossil6. }
  procedure SetApFossil13(var Arg13);

  begin
    with PView19(Arg11)^ do begin
      if FlagIsSet(FieldValue42, 2) then begin                        { Test the selected bits. }
        byte(Arg13) := byte(Arg13) or 1;
      end;
      if FlagIsSet(FieldValue42, 1) then begin
        byte(Arg13) := byte(Arg13) or 8;
      end;
    end;
  end;


begin
  PortResult := 0;
  with PView20(Arg11)^ do begin
    if Arg6<>0 then begin
      if Arg4 and 10<>10 then begin
        SetApFossil6(Arg11, 8904);
        exit;
      end;
      FossArea7 := 15;
      FossArea6 := 2;
      SetApFossil13(FossArea6);
      FossArea12 := FieldData13;
      ApFossilUpdateApFossil42(FossArea6);
      FieldValue43 := 1;
    end else begin
      FossArea7 := 15;
      FossArea6 := 0;
      SetApFossil13(FossArea6);
      FossArea12 := FieldData13;
      ApFossilUpdateApFossil42(FossArea6);
      FieldValue43 := 0;
    end;
  end;
end;


{ Set the result to 1 or 0. }
function GetApFossil4(Arg4: pointer): byte;
var
  Temp: TByteArray5;  { temp }

begin
  if PFields8(Arg4)^.f=1 then begin
    GetApFossil4 := 1;
  end else begin
    GetApFossil4 := 0;
  end;
end;


{ Update PortResult, FossArea6, FossArea7 and call ApFossilUpdateApFossil42. }
procedure SetApFossil8(Arg11: pointer; Arg6: byte; Arg3: word; Arg5: word; Arg4: word);
var
  ArgView2: byte absolute Arg4;

begin
  PortResult := 0;
  with PView21(Arg11)^ do begin
    if Arg6<>0 then begin
      if FlagIsSet(Arg4, 2) then begin                                { Test the selected bits. }
        FossArea6 := 1;
      end else begin
        FossArea6 := 0;
      end;
      if FlagIsSet(Arg4, 1) then begin
        FossArea6 := FossArea6 or 8;
      end;
      FossArea7 := 15;
      FossArea12 := FieldData14;
      if FieldValue44=1 then begin
        FossArea6 := FossArea6 or 2;
      end;
      ApFossilUpdateApFossil42(FossArea6);
      FieldValue45 := ArgView2;
    end else begin
      FossArea7 := 15;
      FossArea6 := 0;
      if FieldValue44=1 then begin
        FossArea6 := FossArea6 or 2;
      end;
      FossArea12 := FieldData14;
      ApFossilUpdateApFossil42(FossArea6);
      FieldValue45 := 0;
    end;
  end;
end;


{ Set the result to 1 or 0. }
function GetApFossil5(Arg4: pointer): byte;
var
  Temp: TByteArray5;  { temp }

begin
  if PFields9(Arg4)^.f<>0 then begin
    GetApFossil5 := 1;
  end else begin
    GetApFossil5 := 0;
  end;
end;


{ Call SetApFossil6. }
procedure RunApFossil6(Arg6: longint; Arg3: word; Arg5: word; Arg4: word);

begin
  SetApFossil6(pointer(Arg6), 18911);
end;


{ Call ApFossilClearBuffer and PWord. }
procedure SetApFossil9(Arg8: pointer; Arg9: pointer; Arg11: pointer; Arg3: pointer; Arg4: pointer);
var
  Temp3: TByteArray5;  { temp3 }
  Num2: word;
  Num3: word;
  Num4: word;
  Num5: word;
  Temp2: TByteArray8;  { argument to ApFossilClearBuffer }
  Num6: word;
  Num7: word;
  Temp4: TByteArray2;  { temp4 }
  Num8: word;

begin
  ApFossilClearBuffer(Arg8, Temp2);
  with PView22(Arg8)^ do begin
    PWord(Arg9)^ := Num4;
    if FieldWord22 and 16384=16384 then begin
      Num7 := Num2;
      { Test the selected bits. }
      if FlagIsSet(FieldWord22, 32768) and (Num3-1=Num7) then begin
        Num7 := Num3;
      end;
      PWord(Arg11)^ := Num7;
    end else begin
      PWord(Arg11)^ := 0;
      if Num3<>0 then begin
        Num8 := longint(Num2)*100 div Num3;
        if Num8>90 then begin
          PWord(Arg11)^ := 65535;
        end;
      end else begin
        PWord(Arg11)^ := 65535;
      end;
    end;
    PWord(Arg3)^ := Num5-Num4;
    Num6 := Num3-Num2;
    if FlagIsSet(FieldWord22, 32768) and (Num6=1) then begin          { Test the selected bits. }
      Num6 := 0;
    end;
  end;
  PWord(Arg4)^ := Num6;
end;


{ Update FossArea7, FossArea12, FieldCount28 and call ApFossilUpdateApFossil42. }
procedure ApFossilUpdateApFossil53(Arg3: pointer; Arg5: byte; Arg4: byte);

begin
  with PView23(Arg3)^ do begin
    if Arg5<>0 then begin
      FossArea7 := 10;
      FossArea12 := FieldData15;
      ApFossilUpdateApFossil42(FossArea6);
      if FlagIsSet(PFields5(Arg3)^.f, 4096) then begin                { Test the selected bits. }
        FieldCount28 := FieldCount29;
        FieldCount30 := FieldCount29;
      end;
    end;
    if Arg4<>0 then begin
      FossArea7 := 9;
      FossArea12 := FieldData15;
      ApFossilUpdateApFossil42(FossArea6);
    end;
  end;
end;


{ Update UartArea35, UartArea36, UartArea37. }
procedure SetApFossil10;

begin
  UartArea35 := longint(@fInitPort);
  UartArea36 := longint(@AllocateApFossil);
  UartArea37 := longint(@ApFossilUpdateApFossil43);
  ComArea3 := longint(@ApFossilClearApFossil4);
  UartArea38 := longint(@DispatchApFossil);
  ExtPArea39 := longint(@SetApFossil12);
  UartArea39 := longint(@ApFossilUpdateApFossil45);
  CompArea4 := longint(@ApFossilUpdateApFossil33);
  UartArea40 := longint(@ApFossilUpdateApFossil48);
  FaxCArea30 := longint(@fPutChar);
  CompArea5 := longint(@ApFossilGetApFossil5);
  UartArea41 := longint(@fTransReady);
  UartArea42 := longint(@RunApFossil);
  ComArea5 := longint(@ApFossilUpdateApFossil49);
  UartArea43 := longint(@ApFossilUpdateApFossil50);
  UartArea44 := longint(@ApFossilUpdateApFossil51);
  UartArea45 := longint(@ApFossilUpdateApFossil52);
  CompArea6 := longint(@SetApFossil6);
  UartArea46 := longint(@GetApFossil2);
  UartArea47 := longint(@GetApFossil3);
  UartArea48 := longint(@RunApFossil11);
  UartArea49 := longint(@GetApFossil4);
  ComArea6 := longint(@SetApFossil8);
  UartArea50 := longint(@GetApFossil5);
  UartArea51 := longint(@RunApFossil6);
  ComArea7 := longint(@SetApFossil9);
  ComArea8 := longint(@ApFossilUpdateApFossil53);
  UartArea52 := longint(@ApFossilUpdateApFossil44);
end;


{ Update UartArea53. }
procedure ApFossilUpdateApFossil54;

begin
  UartArea53 := longint(@fPutChar);
end;

end.
