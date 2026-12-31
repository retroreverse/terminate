{ Interrupt detection. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit IrqProbe;
interface
uses Imports;
procedure DispatchIrqProbe; interrupt;
procedure RunIrqProbe(var Arg12; Arg11: word);
implementation

{ Dispatch on Temp. }
procedure DispatchIrqProbe;
var
  Temp: byte;  { temp }

begin
  Temp := port[PbFiArea+1+1];                                         { Access the hardware port. }
  while Temp and 1=0 do begin
    case Temp of
      6: begin
        FileArea19 := char(port[PbFiArea+5]);
      end;
      4, 12: begin
        FileArea19 := char(port[PbFiArea]);
      end;
      2: begin
        FidoArea18 := true;
        port[PbFiArea+1] := 0;                                        { Access the hardware port. }
      end;
      0: begin
        FileArea19 := char(port[PbFiArea+6]);
      end;
    end;
    Temp := port[PbFiArea+1+1];
  end;
  if ImpoArea then begin
    port[160] := 32;
  end;
  port[32] := 32;                                                     { Access the hardware port. }
end;


{ Write "Found" and other text. }
procedure RunIrqProbe(var Arg12; Arg11: word);
var
  Temp: shortint;  { temp }
  Value: byte;
  Total: longint;  { total }
  Value2: byte;
  Value3: byte;
  Value4: byte;
  Temp2: TByteArray1;  { temp2 }
  Total2: longint;  { total2 }

  { Update port. }
  procedure SetIrqProbe;

  begin
    port[PbFiArea+3] := 0;                                            { Access the hardware port. }
    port[PbFiArea+4] := 8;
    port[PbFiArea+1] := 2;
  end;


  { Update port. }
  procedure SetIrqProbe2;

  begin
    port[PbFiArea+1] := 0;
    port[PbFiArea+4] := 0;                                            { Access the hardware port. }
    port[PbFiArea+3] := 0;
  end;


  { Call GetIntVec and SetIntVec. }
  procedure IrqProbeSetVector(Arg13: byte);

  begin
    if Arg13<=7 then begin
      GetIntVec(Arg13+8, Total);
      SetIntVec(Arg13+8, longint(@DispatchIrqProbe));                 { Set the interrupt vector. }
    end else begin
      GetIntVec(Arg13+104, Total);
      SetIntVec(Arg13+104, longint(@DispatchIrqProbe));
    end;
  end;


  { Call SetIntVec. }
  procedure IrqProbeSetVector2(Arg13: byte);

  begin
    if Arg13<=7 then begin
      SetIntVec(Arg13+8, Total);                                      { Set the interrupt vector. }
    end else begin
      SetIntVec(Arg13+104, Total);
    end;
  end;


  { Dispatch on Arg13 and call IntOff, IntOn. }
  procedure DispatchIrqProbe2(Arg13: byte);
  var
    Value5: byte;
    Num: byte;
    Value6: byte;
    Num2: TByteArray1;
    Num3: word;

  begin
    Value2 := port[33];                                               { Access the hardware port. }
    case Arg13 of
      0..7: begin
        Value6 := 1 shl Arg13;
        Num3 := 33;
      end;
      8..15: begin
        Value6 := 1 shl (Arg13-8);
        Num3 := 161;
      end;
    end;
    IntOff;
    Value5 := port[Num3];                                             { Access the hardware port. }
    Num := not Value6;
    port[Num3] := Value5 and Num;
    if Arg13>7 then begin
      Num := port[33];
      port[33] := Num and 251;
    end;
    IntOn;
    ImpoArea := Arg13>7;
  end;


  { Dispatch on Arg13 and call IntOff, IntOn. }
  procedure DispatchIrqProbe3(Arg13: byte);
  var
    Value5: byte;
    Num: byte;
    Num2: word;

  begin
    case Arg13 of
      0..7: begin
        Num := 1 shl Arg13;
        Num2 := 33;
      end;
      8..15: begin
        Num := 1 shl (Arg13-8);
        Num2 := 161;
      end;
    end;
    IntOff;
    Value5 := port[Num2];                                             { Access the hardware port. }
    port[Num2] := Value5 or Num;
    IntOn;
  end;


  { Write "Found" and other text. }
  procedure IrqProbeWriteLine;
  var
    Num: word;
    Value6: byte;
    Value7: byte absolute Num;
    Temp3: TFields absolute Num;

  begin
    Num := 96;
    IntOff;
    port[PbFiArea+3] := 128;                                          { Access the hardware port. }
    port[PbFiArea+0] := Value7;
    port[PbFiArea+1] := Temp3.f;
    IntOn;
    Value6 := 0;
    Value6 := IrqOffsets or DgroArea63 or IrqCascade;
    port[PbFiArea+3] := Value6;
  end;


begin
  Value4 := port[33];                                                 { Access the hardware port. }
  for Temp := 0 to 7 do begin
    PbFiArea := CnstArea42View[Temp];
  end;
  if UartTest1(PbFiArea) and UartTest2(PbFiArea) then begin
    SetIrqProbe2;
    IrqProbeWriteLine;
  end;
  for Temp := 0 to 7 do begin
    UartArea35(Total2, Temp, 2400, 0, 8, 1, 1024, 1024, 0);
    if PortResult=0 then begin
      if ClassifyUart(GetBaseAddr(pointer(Total2)), 0)=4 then begin
        SetFifoBuffering(GetBaseAddr(pointer(Total2)), false, 0);
      end;
      UartArea37(Total2);
    end;
    PbFiArea := CnstArea42View[Temp];
    if UartTest1(PbFiArea) and UartTest2(PbFiArea) then begin
      if byte(Arg12)=0 then begin
        { Send the next part of the output. }
        write(StdOutput, ' Found   ', ComNameString(Temp), ', $'+VideHelpGetVideHelp2(PbFiArea)+', testing...');
      end;
      Value := 0;
      for Value3 := 2 to 7 do begin
        FidoArea18 := false;
        IrqProbeSetVector(Value3);
        DispatchIrqProbe2(Value3);
        SetIrqProbe;
        if FidoArea18 then begin
          if byte(Arg12)=0 then begin
            writeln(StdOutput, ' uses IRQ ', word(Value3));           { Finish the output line. }
          end else begin
            TByteArray2(Arg12)[Temp+1] := Value3;
          end;
          Value := 1;
        end;
        DispatchIrqProbe3(Value3);
        IrqProbeSetVector2(Value3);
        SetIrqProbe2;
      end;
      if (Value=0) and (byte(Arg12)=0) then begin
        writeln(StdOutput, ' could not detect IRQ sorry');            { Finish the output line. }
      end;
    end else if byte(Arg12)=0 then begin
      writeln(StdOutput, ' No chip ', ComNameString(Temp), ', $'+VideHelpGetVideHelp2(PbFiArea));
    end;
  end;
  if byte(Arg12)=0 then begin
    write(StdOutput, ' (This function will not detect on all machines/IRQ''s)');
  end;
  port[33] := Value4;
end;

end.
