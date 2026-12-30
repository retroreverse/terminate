{ Interrupt detection. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit IrqProbe;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure RunIrqProbe;
procedure DispatchIrqProbe; interrupt;
implementation
uses UserCfg, ApUart, ApCom, ApPort, HexTools;
type
  NvQ=procedure(var Arg);
  NvblbbbiiiQ=procedure(var Arg; Arg2: byte; Arg3: longint; Arg4: byte; Arg5: byte; Arg6: byte; Arg7: integer; Arg8:
  integer; Arg9: integer);
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  TVariantFieldRec=record case word of 0: (Idx: integer);
    1: (Val: byte);
    2: (Buf2: array[1..2] of byte);
    3: (Filler: array[1..1] of byte; Val2: byte) end;
  PDataView=^TDataView;
var
  IrqPLong2View: NvQ absolute IrqPLong2;
  IrqPLongView: NvblbbbiiiQ absolute IrqPLong;
  PortAddressesBuffer: array[0..32759] of integer absolute PortAddresses;
  IrqOffsetsValue: byte absolute IrqOffsets;
  IrqPFlagValue: byte absolute IrqPFlag;
  IrqCascadeValue: byte absolute IrqCascade;
  ConfFlag48Value: byte absolute ConfFlag48;
  InfoFlag169Value: byte absolute InfoFlag169;
  IrqPFlag2Value: byte absolute IrqPFlag2;
  DigiNum3Index: integer absolute DigiNum3;
  UILong4Index: integer absolute UILong4;
  IrqPFlag2Flag: boolean absolute IrqPFlag2;
{$F+}
{ Dispatch irq probe. }
procedure DispatchIrqProbe;
var Val3: byte;
begin
  Val3 := Port[UILong4Index+2];
  while (Val3 and 1)=0 do
  begin
    case Val3 of
      6: ConfFlag48Value := Port[UILong4Index+5];
      4, 12: ConfFlag48Value := Port[UILong4Index];
      2: begin
           InfoFlag169Value := 1;
           Port[UILong4Index+1] := 0;
         end;
      0: ConfFlag48Value := Port[UILong4Index+6];
    end;
    Val3 := Port[UILong4Index+2];
  end;
  if IrqPFlag2Value<>0 then Port[$A0] := $20;
  Port[$20] := $20;
end;
{ Run irq probe. }
procedure RunIrqProbe;
var Val3: byte;
  Temp: shortint absolute Val3;
  Val4: byte;
  Addr: pointer;
  Val5: byte;
  Val6: byte;
  Val7: byte;
  Addr2: pointer;
  Val8: byte absolute Addr2;
  { Set irq probe. }
  procedure SetIrqProbe;
  begin
    Port[(UILong4Index + 3)] := 0;
    Port[(UILong4Index + 4)] := 8;
    Port[(UILong4Index + 1)] := 2;
  end;
  { Set irq probe. }
  procedure SetIrqProbe2;
  begin
    Port[(UILong4Index + 1)] := 0;
    Port[(UILong4Index + 4)] := 0;
    Port[(UILong4Index + 3)] := 0;
  end;
  { Save the interrupt vector. }
  procedure IrqProbeSetVector(Val9: byte);
  begin
    if (Val9<=7) then
    begin
      getintvec((Val9 + 8), Addr);
      setintvec((Val9 + 8), @DispatchIrqProbe);
    end
    else
    begin
      getintvec((Val9 + 104), Addr);
      setintvec((Val9 + 104), @DispatchIrqProbe);
    end;
  end;
  { Irq probe set vector. }
  procedure IrqProbeSetVector2(Val9: byte);
  begin
    if (Val9<=7) then
      setintvec((Val9 + 8), Addr)
    else
      setintvec((Val9 + 104), Addr);
  end;
  { Dispatch irq probe. }
  procedure DispatchIrqProbe2(Val9: byte);
  var Val10: byte;
    Val11: byte;
    Val12: byte;
    Idx2: integer;
  begin
    Val5 := Port[33];
    case Val9 of
      0..7:
      begin
        Val12 := (1 shl Val9);
        Idx2 := 33;
      end;
      8..15:
      begin
        Val12 := (1 shl (Val9 - 8));
        Idx2 := 161;
      end;
    end;
    asm
    pushf
    cli
end;
    Val10 := Port[Idx2];
    Val11 := (not Val12);
    Port[Idx2] := (Val10 and Val11);
    if (Val9>7) then
    begin
      Val11 := Port[33];
      Port[33] := (Val11 and 251);
    end;
    asm
    popf
end;
    IrqPFlag2Flag := (Val9>7);
  end;
  { Dispatch irq probe. }
  procedure DispatchIrqProbe3(Val9: byte);
  var Val10: byte;
    Val11: byte;
    Idx3: integer;
  begin
    case Val9 of
      0..7:
      begin
        Val11 := (1 shl Val9);
        Idx3 := 33;
      end;
      8..15:
      begin
        Val11 := (1 shl (Val9 - 8));
        Idx3 := 161;
      end;
    end;
    asm
    pushf
    cli
end;
    Val10 := Port[Idx3];
    Port[Idx3] := (Val10 or Val11);
    asm
    popf
end;
  end;
  { Write a line of text. }
  procedure IrqProbeWriteLine;
  var Temp2: TVariantFieldRec;
    Val12: byte;
  begin
    Temp2.Idx := 96;
    asm
    pushf
    cli
end;
    Port[(UILong4Index + 3)] := 128;
    Port[(UILong4Index + 0)] := Temp2.Val;
    Port[(UILong4Index + 1)] := Temp2.Val2;
    asm
    popf
end;
    Val12 := 0;
    Val12 := ((IrqOffsetsValue or IrqPFlagValue) or IrqCascadeValue);
    Port[(UILong4Index + 3)] := Val12;
  end;
begin
  Val7 := Port[33];
  for Val3 := 0 to 7 do
    UILong4Index := PortAddressesBuffer[Temp];
  if (UartTest1(UILong4Index) and UartTest2(UILong4Index)) then
  begin
    SetIrqProbe2;
    IrqProbeWriteLine;
  end;
  for Val3 := 0 to 7 do
  begin
    IrqPLongView(Val8, Val3, 2400, 0, 8, 1, 1024, 1024, 0);
    if (DigiNum3Index=0) then
    begin
      if (ClassifyUart(GetBaseAddr(Addr2), 0)=4) then
        SetFifoBuffering(GetBaseAddr(Addr2), 0, 0);
      IrqPLong2View(Val8);
    end;
    UILong4Index := PortAddressesBuffer[Temp];
    if (UartTest1(UILong4Index) and UartTest2(UILong4Index)) then
    begin
      write(' Found   ', ComNameString(Val3), ', $'+HexWord(UILong4Index)+', testing...');
      Val4 := 0;
      for Val6 := 2 to 7 do
      begin
        InfoFlag169Value := 0;
        IrqProbeSetVector(Val6);
        DispatchIrqProbe2(Val6);
        SetIrqProbe;
        if (InfoFlag169Value<>0) then
        begin
          writeln(' uses IRQ ', Val6);
          Val4 := 1;
        end;
        DispatchIrqProbe3(Val6);
        IrqProbeSetVector2(Val6);
        SetIrqProbe2;
      end;
      if (Val4=0) then
        writeln(' could not detect IRQ sorry');
    end
    else
      writeln(' No chip ', ComNameString(Val3), ', $'+HexWord(UILong4Index));
  end;
  write(' (This function will not detect on all machines/IRQ''s)');
  Port[33] := Val7;
end;
end.
