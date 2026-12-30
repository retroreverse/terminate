{ Receive and answer calls. }
{$G+,A+}
unit ReceAnsw;
interface
uses TTypes, TermVars, Dos, TermCnst, AsynPro9, TermKeys, FileSend, PathPrin, ErroStat, FaxClass, DosUti24, DosUti26,
  ColoSele, DosUti28, FaxData, WritRese, DosUti27, StriHelp, OpCrt;
var
  WritArea15Ptr: Pointer absolute WritArea15;
  PbSeAreaPtr: Pointer absolute PbSeArea;
  ReceAreaValue: Byte absolute ReceArea;
  PbSeAreaValue: Byte absolute PbSeArea;
  PbSeAreaCount: Longint absolute PbSeArea;
procedure UpdateReceAnsw(Arg: Word; Arg2: Word; var Arg3);
function GetReceAnsw: Byte;
procedure ReceAnswUpdateReceAnsw;
procedure ReceAnswWriteReceive(Arg4: Byte; Arg3: Byte);
function ReceAnswGetMemory(Arg3: Byte): Byte;
procedure ReceAnswUpdateReceAnsw2(Arg3: Byte);
implementation

{$F+}
procedure UpdateReceAnsw(Arg: Word; Arg2: Word; var Arg3);
begin
  if Word(Arg3) mod 10000 <> 2926 then
  begin
  end;
end;

{$F+}
function GetReceAnsw: Byte;
var
  Temp: TByteArray1;
begin
  GetReceAnsw := 0;
  if (KeyReady <> 0) and (GetDosUti27 = 27) then
  begin
    GetReceAnsw := 1;
  end;
end;

{$F+}
procedure ReceAnswUpdateReceAnsw;
var
  Temp2: TByteArray770;
  Value: Byte;
  Temp3: TStr80;
  Value2: Byte absolute Temp3;
  Temp4: TStr79 absolute Temp3;
begin
  UpdateReceive(0);
  DosUti24UpdateDosUti2423(WritArea15Ptr, @GetReceAnsw);
  DosUti24UpdateDosUti2422(WritArea15Ptr, @UpdateReceAnsw);
  FileSendUpdateFileSend11;
  FaxClassUpdateFaxClass58(PbSeAreaPtr, 1);
  GetFaxClass(PbSeAreaPtr, PathArea4);
  FaxClassUpdateFaxClass55(PbSeAreaPtr);
  FaxClassSetStatus12(PbSeAreaPtr);
  Value2 := 0;
  repeat
    Value := RunFaxClass12(PbSeAreaPtr);
    if Value2 = 0 then
    begin
      Temp4 := FaxDataGetFaxData11(PbSeAreaPtr);
    end;
  until Value = 3;
  ColoSeleUpdateColoSele28;
  if (Value = 3) and (PortResult = 0) and (Value2 <> 0) and (FileArea94 <> 0) then
  begin
    FileSendWritePrint(FileArea84+StriHelpGetStriHelp5(Temp3), 0, 1);
  end;
  if (AsynPro9GetAsynPro95 <> 0) and (AsynPro9GetAsynPro95 <> 2926) then
  begin
    UpdateTransfer(3);
    TermKeysUpdateTermKeys9(GetAsynPro9(AsynPro9GetAsynPro95), 30, 1);
  end;
end;

{$F+}
procedure ReceAnswWriteReceive(Arg4: Byte; Arg3: Byte);
var
  Temp5: TByteArray1;
begin
  if Arg4 <> 0 then
  begin
    ReceAreaValue := GetFaxClass(PbSeAreaPtr, PathArea4);
    FaxClassUpdateFaxClass57(PbSeAreaPtr, 1);
    ClosArea72 := 1;
    if ReceAreaValue in [2..3] then
    begin
      ClosArea72 := FaxClassSetStatus4(PbSeAreaPtr, 'AT+FAA=1');
      if ClosArea72 = 0 then
      begin
        ClosArea72 := FaxClassSetStatus4(PbSeAreaPtr, 'AT+FAE=1');
      end;
      DosUti24UpdateDosUti2412(WritArea15);
      UpdateDosUti28(25);
      if (ClosArea72 = 0) and (Arg3 <> 0) then
      begin
        WriteLn('Cannot use adaptive answer');                        { Finish the output line. }
        WriteLn('Press F1 for information');
        DosUti26UpdateDosUti2611('HOSTSETT.HLP', '^hFax Receive^n');
      end
      else if (GetFaxClass6(PbSeAreaPtr) = 0) and (Arg3 <> 0) then
      begin
        WriteLn('Fax init error');
      end;
    end
    else if Arg3 <> 0 then
    begin
      WriteLn('Not a faxmodem');                                      { Finish the output line. }
    end;
    WritReseUpdateDial(CostArea33, 0);
  end;
end;

{$F+}
function ReceAnswGetMemory(Arg3: Byte): Byte;
begin
  if Arg3 <> 0 then
  begin
    if PathArea4 = 0 then
    begin
      PathPrinWriteError;
    end;
    FaxClassClearFaxClass5(PbSeAreaValue, FileArea79, WritArea15);
    ReceAnswGetMemory := 1;
    if PbSeAreaCount=0 then
    begin
      ReceAnswGetMemory := 0;
      FileArea78 := 0;
      TermKeysUpdateTermKeys8('Need more memory', 1);
    end
    else
    begin
      DosUti24UpdateDosUti2423(WritArea15Ptr, @GetReceAnsw);
      DosUti24UpdateDosUti2422(WritArea15Ptr, @UpdateReceAnsw);
      FileSendUpdateFileSend11;
    end;
  end;
end;

{$F+}
procedure ReceAnswUpdateReceAnsw2(Arg3: Byte);
begin
  if Arg3 <> 0 then
  begin
    FreeFaxClass3(PbSeAreaValue);
  end;
end;

end.
