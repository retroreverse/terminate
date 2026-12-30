{ Disk error handling. }
{$G+,A+}
unit DiskErro;
interface
uses TTypes, TermVars, Dos, TermCnst, XmsCall, OpCrt, BorlOver;
type
  TFields = record x: array[1..8] of Byte; v: Word end;
  PFields = ^TFields;
  TFields2 = record x: array[1..14] of Byte; v: Word end;
  PFields2 = ^TFields2;
  TFields3 = record x: array[1..22] of Byte; v: Word end;
  PFields3 = ^TFields3;
  TFields4 = record x: array[1..28] of Byte; v: Longint end;
  PFields4 = ^TFields4;
  TFields5 = record x: array[1..16] of Byte; v: Word end;
  PFields5 = ^TFields5;
  TFields6 = record x: array[1..8] of Byte; v: Byte end;
  PFields6 = ^TFields6;
  TItems = array[0..64999] of Byte;
var
  ExitAddress: Longint absolute ExitProc;                         { Previous termination routine }
  DiskArea15Count: Longint absolute DiskArea15;
  DiskArea8View: TCallBack27 absolute DiskArea8;
  DiskArea7Value: Byte absolute DiskArea7;
  DiskArea10Ptr: Pointer absolute DiskArea10;
  DiskArea15Ptr: Pointer absolute DiskArea15;
  PhonArea39Value: Byte absolute PhonArea39;
  PhonArea39View: TStr60 absolute PhonArea39;
  DiskAreaValue: Byte absolute DiskArea;
  DiskArea3Value: Byte absolute DiskArea3;
  DiskArea2Index: Integer absolute DiskArea2;
  DiskArea11Index: Integer absolute DiskArea11;
  PhonArea39View2: TItems absolute PhonArea39;
procedure UpdateDiskErro;
function GetDiskErro: Longint;
function DiskErroGetDiskErro(Arg: Word): Word;
procedure DiskErroUpdateDiskErro;
procedure WriteDisk;
implementation

{$F+}
procedure UpdateDiskErro;
begin
  ExitAddress := DiskArea9;
  DiskArea15Count := DiskArea8;
  if (DiskArea7 <> 0) and (XmsCallGetXmsCall3(DiskArea7) = 0) then
  begin
  end;
end;

{$F+}
function GetDiskErro: Longint;
var
  Temp: Word;
  Total: Longint;
  Addr: Pointer;
  vAp: Pointer absolute Total;
begin
  vAp := nil;
  Temp := OvrCodeList;
  while Temp <> 0 do
  begin
    Addr := Ptr(Temp + PrefixSeg + 16, 0);
    Inc(Total, PFields(Addr)^.v + 1);
    Temp := PFields2(Addr)^.v;
  end;
  GetDiskErro := Total;
end;

{$F+}
function DiskErroGetDiskErro(Arg: Word): Word;
var
  Temp: Longint;
  Total: Longint;
  Num: Word;
  Dispatch3: Pointer;
  Addr2: Pointer absolute Temp;
  vAp: Pointer absolute Total;
begin
  Dispatch3 := Ptr(Arg, 0);
  if PFields3(Dispatch3)^.v = 0 then
  begin
    Num := DiskArea8View(Arg);
    if Num = 0 then
    begin
      PFields4(Dispatch3)^.v := DiskArea10;
      PFields3(Dispatch3)^.v := 1;
      Addr2 := Ptr(PFields5(Dispatch3)^.v, 0);
      Total := DiskArea10;
      if Odd(PFields6(Dispatch3)^.v) then
      begin
        Inc(PFields(Dispatch3)^.v);
      end;
      if XmsCallGetXmsCall4(PFields(Dispatch3)^.v, 0, Temp, DiskArea7, Total) <> 0 then
      begin
        Num := 65532;
      end
      else
      begin
        Inc(DiskArea10, PFields(Dispatch3)^.v);
      end;
    end;
  end
  else
  begin
    vAp := Ptr(PFields5(Dispatch3)^.v, 0);
    Temp := PFields4(Dispatch3)^.v;
    Num := XmsCallGetXmsCall4(PFields(Dispatch3)^.v, DiskArea7, Temp, 0, Total);
  end;
  DiskErroGetDiskErro := Num;
end;

{$F+}
procedure DiskErroUpdateDiskErro;
var
  Total2: Longint;
  Temp: TByteArray2;
  Num2: Word;
  Value: Byte absolute Temp;
  Value2: Byte absolute Num2;
  Num3: Word absolute Total2;
begin
  DiskArea2 := 0;
  Total2 := (GetDiskErro + 1023) shr 10;
  if (GetXmsCall = 0) or (XmsCallGetXmsCall(Value, Value2) <> 0) or not (Num2>=Total2) or (XmsCallGetXmsCall2(Num3,
  DiskArea7Value) <> 0) then
  begin
    DiskArea2 := 65530;
  end
  else
  begin
    DiskArea10Ptr := nil;
    DiskArea8 := DiskArea15Count;
    DiskArea9 := ExitAddress;
    ExitProc := @UpdateDiskErro;                                      { Set the DOS exit procedure. }
    DiskArea15Ptr := @DiskErroGetDiskErro;
  end;
end;

{$F+}
procedure WriteDisk;
begin
  PhonArea39Value := 0;
  DiskArea5 := 1;
  DiskArea4 := 1;
  if ParamCount <> 0 then
  begin
    for DiskArea11 := 1 to ParamCount do
    begin
      PhonArea39View := PhonArea39+ParamStr(DiskArea11)+' ';
    end;
    for DiskArea11 := 1 to PhonArea39Value do
    begin
      { Convert the character to upper case. }
      PhonArea39View2[DiskArea11] := Byte(UpCase(Char(PhonArea39View2[DiskArea11])));
    end;
    if (Pos('/SKIP ', PhonArea39) = 0) and (Pos('/F ', PhonArea39) = 0) and (MemL[Seg0040: 240]=-1413825858) then
    begin
      Write('Terminate might already be loaded, load again (y/N) ');
      DiskArea14 := OpCrtGetOpCrt9;
      WriteLn;
      if not (DiskArea14 in [89, 121]) then
      begin
        Halt;
      end;
    end;
    if Pos('?', PhonArea39) <> 0 then                                 { Locate the text in the string. }
    begin
      DiskAreaValue := 1;
    end;
    if Pos('/F ', PhonArea39) <> 0 then
    begin
      DiskArea13 := 1;
    end
    else
    begin
      DiskArea13 := 0;
    end;
    { Locate the text in the string. }
    if (DiskArea13 <> 0) or (Pos('/DISK ', PhonArea39) <> 0) or (Pos('/CONVERT ', PhonArea39) <> 0) or (Pos('/PRINT ',
  PhonArea39) <> 0) then
    begin
      DiskArea5 := 0;
      DiskArea4 := 0;
    end;
    if Pos('/NOXMS ', PhonArea39) <> 0 then
    begin
      DiskArea4 := 0;
    end;
  end;
  if DiskArea13 = 0 then
  begin
    { Finish the output line. }
    WriteLn((#13#10#254' Terminate, Copyright 1992,95 by Stra'+'throry Systems Ltd., All Rights Reserved.'));
    Write(#254' Loading Terminate -=> ');
  end;
  FileMode := 194;
  DiskArea3Value := 192;
  UpdateBorlOver(ParamStr(0));
  if DiskArea2 <> 0 then
  begin
    case DiskArea2 of
      65533:
        begin
          WriteLn('Not enough memory for overlayfile');               { Finish the output line. }
          Halt(254);
        end;
      65532:
        begin
          WriteLn('Overlay IO error, diskerror ?');
          Halt(254);
        end;
      65535:
        begin
          UpdateBorlOver(Copy(ParamStr(0), 1, Length(ParamStr(0)) - 3)+'OVR');
          if DiskArea2 <> 0 then
          begin
            WriteLn('Overlay error: ', DiskArea2Index);               { Finish the output line. }
            Halt(254);
          end;
        end;
    end;
  end;
  if DiskArea5 <> 0 then
  begin
    if DiskArea4 <> 0 then
    begin
      DiskArea4 := 0;
      DiskErroUpdateDiskErro;
      if DiskArea2 = 0 then
      begin
        WriteLn('XMS');                                               { Finish the output line. }
        DiskArea4 := 1;
        DiskArea5 := 0;
      end;
    end;
    if DiskArea4 = 0 then
    begin
      DiskArea5 := 0;
      BorlOverUpdateBorlOver8;
      case DiskArea2 of
        65532:
          begin
            WriteLn('Overlay-fil I/O error');                         { Finish the output line. }
            Halt(254);
          end;
        65531:
          begin
            WriteLn('Disk, No XMS/EMS');
          end;
        65530:
          begin
            WriteLn('Disk, Need more XMS/EMS to load overlays');
          end;
        0:
          begin
            WriteLn('EMS');                                           { Finish the output line. }
            DiskArea5 := 1;
          end;
      else
        WriteLn('Overlay error : ', DiskArea2Index);
        Halt(254);
      end;
    end;
  end
  else if Pos('/F ', PhonArea39) = 0 then
  begin
    WriteLn('Disk, Forced');                                          { Finish the output line. }
  end;
  DiskArea6 := GetBorlOver;
  if Pos('/BUF:', PhonArea39) <> 0 then
  begin
    Val(Copy(PhonArea39, Pos('/BUF:', PhonArea39) + 5, 3), DiskArea12, DiskArea11Index);
    if DiskArea11 <> 0 then
    begin
      Val(Copy(PhonArea39, Pos('/BUF:', PhonArea39) + 5, 2), DiskArea12, DiskArea11Index);
    end;
    if DiskArea12<16 then
    begin
      DiskArea12 := 16;
    end
    else if DiskArea12>128 then
    begin
      DiskArea12 := 128;
    end;
    DiskArea12 := DiskArea12 * 1024;
    if DiskArea12>0 then
    begin
      BorlOverUpdateBorlOver5(DiskArea6 + DiskArea12);
      { Finish the output line. }
      WriteLn('Overlay buffer increased from ', DiskArea6 div 1024, ' kb to ', GetBorlOver div 1024, ' kb');
    end;
  end
  else if MemAvail>200000 then
  begin
    BorlOverUpdateBorlOver5(DiskArea6 + 65356);
  end
  else if MemAvail>100000 then
  begin
    BorlOverUpdateBorlOver5(DiskArea6 + 40000);
  end
  else if MemAvail>50000 then
  begin
    BorlOverUpdateBorlOver5(DiskArea6 + 20000);
  end
  else if MemAvail>30000 then
  begin
    BorlOverUpdateBorlOver5(DiskArea6 + 8192);
  end
  else
  begin
    { Finish the output line. }
    WriteLn('WARNING! Low on memory, overlay buffer not increased by default');
  end;
end;

end.
