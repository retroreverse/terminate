{ User profiles. }
{$G+,A+}
unit UserCfg;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti32, DosUti29, AsynPro8, DosUti24, AsynProf;
type
  TItems = array[0..32499] of Word;
  TItems2 = array[0..64999] of Byte;
var
  DownArea21Word: Word absolute DownArea21;
  ImpoAreaFlag: Boolean absolute ImpoArea;
  IrqOffsetsValue: Byte absolute IrqOffsets;
  IrqCascadeValue: Byte absolute IrqCascade;
  WritArea129View: TCallBack19 absolute WritArea129;
  WritArea130View: TCallBack18 absolute WritArea130;
  PortAddressesView: TItems absolute PortAddresses;
procedure UserCfgUpdateUserCfg7; interrupt;
procedure UserCfgUpdateUserCfg14(var Arg; Arg2: Word);
implementation

{$F+}
procedure UserCfgUpdateUserCfg7;
var
  Value: Byte;
  Value2: TByteArray1;
begin
  Value := Port[DownArea21Word + 2];                                  { Access the hardware port. }
  while Value and 1 = 0 do
  begin
    case Value of
      6:
        begin
          ClosArea71 := Port[DownArea21Word + 5];
        end;
      4, 12:
        begin
          ClosArea71 := Port[DownArea21Word];                         { Access the hardware port. }
        end;
      2:
        begin
          ClosArea72 := 1;
          Port[DownArea21Word + 1] := 0;
        end;
      0:
        begin
          ClosArea71 := Port[DownArea21Word + 6];
        end;
    end;
    Value := Port[DownArea21Word + 2];                                { Access the hardware port. }
  end;
  asm
    cmp byte ptr ImpoArea,0
    je @@Temp
    mov al,$20
    out $A0,al
  @@Temp:
    mov al,$20
    out $20,al
  end;
end;

{$F+}
procedure UserCfgUpdateUserCfg14(var Arg; Arg2: Word);
var
  Value: Byte;
  Value2: Byte;
  Addr: Pointer;
  Temp2: TByteArray2;
  Value3: Byte;
  Temp3: TByteArray5;
  Temp4: Shortint absolute Value;
  vEb: Byte absolute Temp3;
  vEp: Pointer absolute Temp3;
  Value4: Byte absolute Temp2;
  {$F+}
  procedure UserCfgUpdateUserCfg8;
  begin
    Port[DownArea21Word + 3] := 0;                                    { Access the hardware port. }
    Port[DownArea21Word + 4] := 8;
    Port[DownArea21Word + 1] := 2;
  end;

  {$F+}
  procedure UserCfgUpdateUserCfg9;
  begin
    Port[DownArea21Word + 1] := 0;
    Port[DownArea21Word + 4] := 0;
    Port[DownArea21Word + 3] := 0;                                    { Access the hardware port. }
  end;

  {$F+}
  procedure UserCfgUpdateUserCfg10(InnerArg: Byte);
  begin
    if InnerArg <= 7 then
    begin
      GetIntVec(InnerArg + 8, Addr);
      SetIntVec(InnerArg + 8, @UserCfgUpdateUserCfg7);
    end
    else
    begin
      GetIntVec(InnerArg + 104, Addr);                                { Save the interrupt vector. }
      SetIntVec(InnerArg + 104, @UserCfgUpdateUserCfg7);
    end;
  end;

  {$F+}
  procedure UserCfgUpdateUserCfg11(InnerArg: Byte);
  begin
    if InnerArg <= 7 then
    begin
      SetIntVec(InnerArg + 8, Addr);                                  { Set the interrupt vector. }
    end
    else
    begin
      SetIntVec(InnerArg + 104, Addr);
    end;
  end;

  {$F+}
  procedure UserCfgUpdateUserCfg12(InnerArg: Byte);
  var
    Value5: Byte;
    Value6: Byte;
    Value7: Byte;
    Temp5: TByteArray3;
    Num: Word absolute Temp5;
  begin
    asm
      in al,$21
      mov di,word ptr [bp+6]
      mov byte ptr ss:[di-7],al
    end;
    case InnerArg of
      0..7:
        begin
          Value7 := 1 shl InnerArg;
          Num := 33;
        end;
      8..15:
        begin
          Value7 := 1 shl (InnerArg - 8);
          Num := 161;
        end;
    end;
    IntOff;
    Value5 := Port[Num];                                              { Access the hardware port. }
    Value6 := not Value7;
    Port[Num] := Value5 and Value6;
    if InnerArg > 7 then
    begin
      asm
        in al,$21
        mov byte ptr Value6,al
        mov al,byte ptr Value6
        and al,$FB
        out $21,al
      end;
    end;
    IntOn;
    ImpoAreaFlag := InnerArg > 7;
  end;

  {$F+}
  procedure UserCfgUpdateUserCfg13(InnerArg: Byte);
  var
    Value5: Byte;
    Value6: Byte;
    Temp6: Word;
  begin
    case InnerArg of
      0..7:
        begin
          Value6 := 1 shl InnerArg;
          Temp6 := 33;
        end;
      8..15:
        begin
          Value6 := 1 shl (InnerArg - 8);
          Temp6 := 161;
        end;
    end;
    IntOff;
    Value5 := Port[Temp6];                                            { Access the hardware port. }
    Port[Temp6] := Value5 or Value6;
    IntOn;
  end;

  {$F+}
  procedure UserCfgWriteIrq;
  var
    Value5: Byte;
    Value6: Byte;
    Value7: Byte;
    Temp6: TByteArray1;
    Num2: Word absolute Value6;
  begin
    Num2 := 96;
    IntOff;
    Port[DownArea21Word + 3] := 128;                                  { Access the hardware port. }
    Port[DownArea21Word + 0] := Value6;
    Port[DownArea21Word + 1] := Value5;
    IntOn;
    Value7 := 0;
    Value7 := IrqOffsetsValue or UserArea2 or IrqCascadeValue;
    Port[DownArea21Word + 3] := Value7;
  end;

begin
  asm
    in al,$21
    mov byte ptr Value3,al
  end;
  for Value := 0 to 7 do
  begin
    DownArea21Word := PortAddressesView[Temp4];
  end;
  if (AsynProfGetAsynProf6(DownArea21Word) <> 0) and (AsynProfGetAsynProf7(DownArea21Word) <> 0) then
  begin
    UserCfgUpdateUserCfg9;
    UserCfgWriteIrq;
  end;
  for Value := 0 to 7 do
  begin
    WritArea129View(vEb, Value, 2400, 0, 8, 1, 1024, 1024, 0);
    if PortResult = 0 then
    begin
      if AsynProfGetAsynProf8(DosUti24GetDosUti2411(vEp), 0) = 4 then
      begin
        AsynProfUpdateAsynProf23(DosUti24GetDosUti2411(vEp), 0, 0);
      end;
      WritArea130View(vEb);
    end;
    DownArea21Word := PortAddressesView[Temp4];
    if (AsynProfGetAsynProf6(DownArea21Word) <> 0) and (AsynProfGetAsynProf7(DownArea21Word) <> 0) then
    begin
      if Byte(Arg) = 0 then
      begin
        { Send the next part of the output. }
        Write(' Found   ', AsynPro8GetAsynPro8(Value), ', $'+DosUti29GetDosUti292(DownArea21Word)+', testing...');
      end;
      Value2 := 0;
      for Value4 := 2 to 7 do
      begin
        ClosArea72 := 0;
        UserCfgUpdateUserCfg10(Value4);
        UserCfgUpdateUserCfg12(Value4);
        UserCfgUpdateUserCfg8;
        if ClosArea72 <> 0 then
        begin
          if Byte(Arg) = 0 then
          begin
            WriteLn(' uses IRQ ', Value4);                            { Finish the output line. }
          end
          else
          begin
            TItems2(Arg)[Temp4 + 1] := Value4;
          end;
          Value2 := 1;
        end;
        UserCfgUpdateUserCfg13(Value4);
        UserCfgUpdateUserCfg11(Value4);
        UserCfgUpdateUserCfg9;
      end;
      if (Value2 = 0) and (Byte(Arg) = 0) then
      begin
        WriteLn(' could not detect IRQ sorry');                       { Finish the output line. }
      end;
    end
    else if Byte(Arg) = 0 then
    begin
      WriteLn(' No chip ', AsynPro8GetAsynPro8(Value), ', $'+DosUti29GetDosUti292(DownArea21Word));
    end;
  end;
  if Byte(Arg) = 0 then
  begin
    { Send the next part of the output. }
    Write(' (This function will not detect on all machines/IRQ''s)');
  end;
  asm
    mov al,byte ptr Value3
    out $21,al
  end;
end;

end.
