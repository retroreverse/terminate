{ Fax pickup / adaptive answer. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FaxPick;
interface
uses Imports;
procedure UpdateFaxPick(Arg5: word; Arg2: word; Arg: pointer);
function GetFaxPick: byte;
procedure FaxPickUpdateFaxPick;
procedure WriteReceive(Arg3: byte; Arg: byte);
function GetMemory(Arg: byte): boolean;
procedure FaxPickUpdateFaxPick2(Arg: byte);
implementation

procedure UpdateFaxPick(Arg5: word; Arg2: word; Arg: pointer);

begin
  if PWord(Arg)^ mod 10000<>2926 then begin
  end;
end;


function GetFaxPick: byte;

begin
  GetFaxPick := 0;
  if GetScreSave and (ScreSaveGetScreSave=27) then begin
    GetFaxPick := 1;
  end;
end;


procedure FaxPickUpdateFaxPick;
var
  Temp: TByteArray770;
  Value: byte;
  Temp2: TByteArray1;
  Temp3: TStr79;
  Value2: byte absolute Temp3;

begin
  ShowFaxDialPage(0);
  SetApCom6(EngArea8, @GetFaxPick);
  SetApCom3(EngArea8, @UpdateFaxPick);
  FaxRecvUpdateFaxRecv16;
  SetFaxClass12(FaxRArea6, 1);
  GetFaxClass(FaxRArea6, FaxVArea3);
  FaxClassUpdateFaxClass60(FaxRArea6);
  FaxRArea := 1;
  FaxClassSetStatus12(FaxRArea6);
  Value2 := 0;
  StartClock(8);                                                      { Mark the start of the interval. }
  if ModeArea6>19200 then begin
    ChangeBaud(EngArea8, 19200);
  end;
  repeat
    Value := RunFaxClass12(FaxRArea6);
    if Value2=0 then begin
      Temp3 := GetFaxData4(FaxRArea6);
    end;
  until (Value=3) or (FaxPArea6>0) and (word(FaxPArea6)<ElapsedSecs(8));
  if ModeArea6>19200 then begin
    ChangeBaud(EngArea8, ModeArea6);
  end;
  CloseWindow;
  if (Value=3) and ((PortResult=0) and ((Value2<>0) and FaxRArea32)) then begin
    FaxRecvReadBlockPrint(FaxRArea24+ApmiApmoGetApmiApmo6(Temp3), 0, 1);
  end;
  if (PortStatus<>0) and (PortStatus<>2926) then begin
    TermKeysUpdateTransfer(3);
    TermKeysUpdateTermKeys20(RunApMisc(PortStatus), 30, 1);
  end;
end;


procedure WriteReceive(Arg3: byte; Arg: byte);

begin
  if Arg3<>0 then begin
    FaxRArea20 := GetFaxClass(FaxRArea6, FaxVArea3);
    SetFaxClass11(FaxRArea6, 1);
    FidoArea9 := true;
    if FaxRArea20 in [2..3] then begin
      FidoArea9 := FaxClassSetStatus4(FaxRArea6, 'AT+FAA=1');
      if not FidoArea9 then begin
        FidoArea9 := FaxClassSetStatus4(FaxRArea6, 'AT+FAE=1');
      end;
      FlushInBuffer(longint(EngArea8));
      WaitTicks(25);
      TermEngWriteWrite10(UserArea46, 0);
      WaitTicks(25);
      FlushInBuffer(longint(EngArea8));
      if not FidoArea9 and (Arg<>0) then begin
        writeln(StdOutput, 'Cannot use adaptive answer');             { Finish the output line. }
        writeln(StdOutput, 'Press F1 for information');
        SetHelpTopic('HOSTSETT.HLP', '^hFax Receive^n');
      end else if GetFaxClass6(FaxRArea6) then begin
        FidoArea9 := FaxClassSetStatus4(FaxRArea6, 'AT+FAA=1');
        if not FidoArea9 then begin
          FidoArea9 := FaxClassSetStatus4(FaxRArea6, 'AT+FAE=1');
        end;
      end else if Arg<>0 then begin
        writeln(StdOutput, 'Fax init error');
      end;
    end else if Arg<>0 then begin
      writeln(StdOutput, 'Not a faxmodem');                           { Finish the output line. }
    end;
  end;
end;


function GetMemory(Arg: byte): boolean;

begin
  if Arg<>0 then begin
    if FaxVArea3=0 then begin
      OpenInit;
    end;
    FaxClassSetStatus9(FaxRArea6, FaxRArea21, longint(EngArea8));
    GetMemory := true;
    if FaxRArea6=nil then begin
      GetMemory := false;
      HostArea30 := 0;
      TermKeysUpdateTermKeys19('Need more memory', 1);
    end else begin
      SetApCom6(EngArea8, @GetFaxPick);
      SetApCom3(EngArea8, @UpdateFaxPick);
      FaxRecvUpdateFaxRecv16;
    end;
  end;
end;


procedure FaxPickUpdateFaxPick2(Arg: byte);

begin
  if Arg<>0 then begin
    FreeFaxClass3(FaxRArea6);
  end;
end;

end.
