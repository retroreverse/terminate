{ Interrupt detection. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit IrqProbe;
interface
uses TTypes;
procedure RunIrqProbe(var Arg; Arg2: word);
procedure DispatchIrqProbe; interrupt;
implementation
uses Dos, Overlay, TermCnst, TermVars, ApUart, ApCom, HexTools, ApPort;
var
  PortAddressesBuffer: array[0..1] of word absolute PortAddresses;
  IrqPAddrView: TCallBack4 absolute IrqPAddr;
  IrqPAddr2View: TCallBack5 absolute IrqPAddr2;
{ Dispatch irq probe. }
procedure DispatchIrqProbe;
var
  Val: byte;
  Val2: byte absolute Val;
begin
  Val2 := port[PhonNum3 + 2];
  while (Val2 and 1)=0 do begin
    case Val2 of
      6: begin
        PhonFlag40 := port[PhonNum3 + 5];
      end;
      4, 12: begin
        PhonFlag40 := port[PhonNum3];
      end;
      2: begin
        FidoFlag23 := 1;
        port[PhonNum3 + 1] := 0;
      end;
      0: begin
        PhonFlag40 := port[PhonNum3 + 6];
      end;
    end;
    Val2 := port[PhonNum3 + 2];
  end;
  if FileFlag33<>0 then begin
    port[160] := 32;
  end;
  port[32] := 32;
end;
{ Run irq probe. }
procedure RunIrqProbe(var Arg; Arg2: word);
var
  Val: byte;
  Val2: byte absolute Val;
  Temp: shortint absolute Val;
  Val3: byte;
  Val4: byte absolute Val3;
  Buf190: array[1..4] of byte;
  Addr: pointer absolute Buf190;
  Val5: byte;
  Val6: byte absolute Val5;
  Val7: byte;
  Val8: byte absolute Val7;
  Val9: byte;
  Val10: byte absolute Val9;
  Buf191: array[1..5] of byte;
  Val11: byte absolute Buf191;
  Addr2: pointer absolute Buf191;
  { Set irq probe. }
  procedure SetIrqProbe;
  begin
    port[PhonNum3 + 3] := 0;
    port[PhonNum3 + 4] := 8;
    port[PhonNum3 + 1] := 2;
  end;
  { Set irq probe. }
  procedure SetIrqProbe2;
  begin
    port[PhonNum3 + 1] := 0;
    port[PhonNum3 + 4] := 0;
    port[PhonNum3 + 3] := 0;
  end;
  { Save the interrupt vector. }
  procedure IrqProbeSetVector(Val12: byte);
  begin
    if Val12<=7 then begin
      getintvec(Val12 + 8, Addr);
      setintvec(Val12 + 8, @DispatchIrqProbe);
    end else begin
      getintvec(Val12 + 104, Addr);
      setintvec(Val12 + 104, @DispatchIrqProbe);
    end;
  end;
  { Irq probe set vector. }
  procedure IrqProbeSetVector2(Val12: byte);
  begin
    if Val12<=7 then begin
      setintvec(Val12 + 8, Addr);
    end else begin
      setintvec(Val12 + 104, Addr);
    end;
  end;
  { Dispatch irq probe. }
  procedure DispatchIrqProbe2(Val12: byte);
  var
    Val13: byte;
    Val14: byte absolute Val13;
    Val15: byte;
    Val16: byte absolute Val15;
    Val17: byte;
    Val18: byte absolute Val17;
    Buf192: array[1..3] of byte;
    Num6: word absolute Buf192;
  begin
    Val6 := port[33];
    case Val12 of
      0..7: begin
        Val18 := 1 shl Val12;
        Num6 := 33;
      end;
      8..15: begin
        Val18 := 1 shl (Val12 - 8);
        Num6 := 161;
      end;
    end;
    asm
      pushf
      cli
    end;
    Val14 := port[Num6];
    Val16 := not Val18;
    port[Num6] := Val14 and Val16;
    if Val12>7 then begin
      Val16 := port[33];
      port[33] := Val16 and 251;
    end;
    asm
      popf
    end;
    FileFlag33 := byte(Val12>7);
  end;
  { Dispatch irq probe. }
  procedure DispatchIrqProbe3(Val12: byte);
  var
    Val13: byte;
    Val14: byte absolute Val13;
    Val15: byte;
    Val16: byte absolute Val15;
    Buf193: array[1..2] of byte;
    Num7: word absolute Buf193;
  begin
    case Val12 of
      0..7: begin
        Val16 := 1 shl Val12;
        Num7 := 33;
      end;
      8..15: begin
        Val16 := 1 shl (Val12 - 8);
        Num7 := 161;
      end;
    end;
    asm
      pushf
      cli
    end;
    Val14 := port[Num7];
    port[Num7] := Val14 or Val16;
    asm
      popf
    end;
  end;
  { Write a line of text. }
  procedure IrqProbeWriteLine;
  var
    Val13: byte;
    Val14: byte absolute Val13;
    Val15: byte;
    Val16: byte absolute Val15;
    Num8: word absolute Val15;
    Val17: byte;
    Val18: byte absolute Val17;
  begin
    Num8 := 96;
    asm
      pushf
      cli
    end;
    port[PhonNum3 + 3] := 128;
    port[PhonNum3 + 0] := Val16;
    port[PhonNum3 + 1] := Val14;
    asm
      popf
    end;
    Val18 := 0;
    Val18 := (IrqPFlag or IrqPFlag2) or IrqPFlag3;
    port[PhonNum3 + 3] := Val18;
  end;
begin
  Val10 := port[33];
  for Val2 := 0 to 7 do begin
    PhonNum3 := PortAddressesBuffer[Temp];
  end;
  if (UartTest1(PhonNum3)<>0) and (UartTest2(PhonNum3)<>0) then begin
    SetIrqProbe2;
    IrqProbeWriteLine;
  end;
  for Val2 := 0 to 7 do begin
    IrqPAddrView(@Val11, Val2, 2400, 0, 8, 1, 1024, 1024, 0);
    if PortResult=0 then begin
      if (ClassifyUart(GetBaseAddr(Addr2), 0))=4 then begin
        SetFifoBuffering(GetBaseAddr(Addr2), 0, 0);
      end;
      IrqPAddr2View(@Val11);
    end;
    PhonNum3 := PortAddressesBuffer[Temp];
    if (UartTest1(PhonNum3)<>0) and (UartTest2(PhonNum3)<>0) then begin
      if byte(Arg)=0 then begin
        write(output, ' Found   ', ComNameString(Val2), ', $'+HexWord(PhonNum3)+', testing...');
      end;
      Val4 := 0;
      for Val8 := 2 to 7 do begin
        FidoFlag23 := 0;
        IrqProbeSetVector(Val8);
        DispatchIrqProbe2(Val8);
        SetIrqProbe;
        if FidoFlag23<>0 then begin
          if byte(Arg)=0 then begin
            writeln(output, ' uses IRQ ', Val8);
          end else begin
            TOctetAt0(Arg)[Temp + 1] := Val8;
          end;
          Val4 := 1;
        end;
        DispatchIrqProbe3(Val8);
        IrqProbeSetVector2(Val8);
        SetIrqProbe2;
      end;
      if (Val4=0) and (byte(Arg)=0) then begin
        writeln(output, ' could not detect IRQ sorry');
      end;
    end else begin
      if byte(Arg)=0 then begin
        writeln(output, ' No chip ', ComNameString(Val2), ', $'+HexWord(PhonNum3));
      end;
    end;
  end;
  if byte(Arg)=0 then begin
    write(output, ' (This function will not detect on all machines/IRQ''s)');
  end;
  port[33] := Val10;
end;
end.
