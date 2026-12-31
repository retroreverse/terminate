{ Fax pickup / adaptive answer. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FaxPick;
interface
uses Imports;
procedure UpdateFaxPick(Arg5: word; Arg2: word; Arg: pointer);
function GetFaxPick: byte;
procedure FaxPickUpdateFaxPick(var Arg);
procedure WriteReceive(Arg3: byte; Arg: byte);
function GetMemory(Arg: byte): boolean;
procedure FaxPickUpdateFaxPick2(Arg: byte);
implementation

{ Call PWord. }
procedure UpdateFaxPick(Arg5: word; Arg2: word; Arg: pointer);

begin
  if PWord(Arg)^ mod 10000<>2926 then begin
  end;
end;


{ Set the result to 0 or 1. }
function GetFaxPick: byte;

begin
  GetFaxPick := 0;
  if GetScreSave and (ScreSaveGetScreSave=27) then begin
    GetFaxPick := 1;
  end;
end;


{ Update FaxRArea, Temp3, LastKey and call ShowFaxDialPage. }
procedure FaxPickUpdateFaxPick(var Arg);
var
  Temp: TByteArray770;  { temp }
  Value: byte;
  Temp2: TByteArray1;  { temp2 }
  Temp3: TStr79;  { GetFaxData4 result }
  Value2: byte absolute Temp3;

begin
  ShowFaxDialPage(0);
  SetApCom6(EngArea8, @GetFaxPick);
  SetApCom3(EngArea8, @UpdateFaxPick);
  FaxRecvUpdateFaxRecv16;
  SetFaxClass12(FaxRArea7, 1);
  GetFaxClass(FaxRArea7, FaxVArea3);
  FaxClassUpdateFaxClass60(FaxRArea7);
  FaxRArea := 1;
  FaxClassSetStatus12(FaxRArea7);
  Value2 := 0;
  StartClock(8);                                                      { Mark the start of the interval. }
  if (HostArea103<>0) and (ModeArea6>19200) then begin
    WaitTicks(20);
    ChangeBaud(EngArea8, 19200);
  end;
  repeat
    Value := RunFaxClass12(FaxRArea7);
    if Value2=0 then begin
      Temp3 := GetFaxData4(FaxRArea7);
    end;
    if GetScreSave then begin
      LastKey := ScreSaveGetScreSave;                                 { Check the keyboard input. }
    end;
  until (Value=3) or ((LastKey=27) or (FaxRArea23>0) and (word(FaxRArea23)<ElapsedSecs(8)));
  if (HostArea103<>0) and (ModeArea6>19200) then begin
    WaitTicks(20);
    ChangeBaud(EngArea8, ModeArea6);
  end;
  CloseWindow;
  if (Value=3) and ((PortResult=0) and ((Value2<>0) and FaxRArea34)) then begin
    FaxRecvReadBlockPrint(FaxRArea26+ApmiApmoGetApmiApmo6(Temp3), 0, 1);
  end;
  if (PortStatus<>0) and (PortStatus<>2926) then begin
    TermKeysUpdateTransfer(3);
    TermKeysUpdateTermKeys20(RunApMisc(PortStatus), 30, 1);
  end;
  TStr20(Arg) := GetFaxClass3(FaxRArea7);
end;


{ Write "Not a faxmodem". }
procedure WriteReceive(Arg3: byte; Arg: byte);

begin
  if Arg3<>0 then begin
    FaxRArea21 := GetFaxClass(FaxRArea7, FaxVArea3);
    SetFaxClass11(FaxRArea7, 1);
    FidoArea18 := true;
    if FaxRArea21 in [2..3] then begin
      FlushInBuffer(longint(EngArea8));
      WaitTicks(25);
      TermEngWriteWrite10(HostArea38, 0);
      WaitTicks(25);
      FlushInBuffer(longint(EngArea8));
      if not FidoArea18 and (Arg<>0) then begin
        HostMessWriteWrite(#13);
        HostMessWriteWrite('Cannot use adaptive answer');
        HostMessWriteWrite(#13);
        HostMessWriteWrite('Press F1 for information');
        HostMessWriteWrite(#13);
        SetHelpTopic('HOSTSETT.HLP', '^hFax Receive^n');              { Select help for this screen. }
      end else begin
        WaitTicks(25);
        FlushInBuffer(longint(EngArea8));
        if GetFaxClass6(FaxRArea7) then begin
          FidoArea18 := FaxClassSetStatus4(FaxRArea7, 'AT+FAA=1');
          if not FidoArea18 then begin
            FidoArea18 := FaxClassSetStatus4(FaxRArea7, 'AT+FAE=1');
          end;
        end else if (Arg<>0) and not GetScreSave then begin
          WaitTicks(50);
          FlushInBuffer(longint(EngArea8));
        end;
        if HostArea102<>0 then begin
          FlushInBuffer(longint(EngArea8));
          WaitTicks(25);
          TermEngWriteWrite10(HostArea102Text, 0);
          WaitTicks(25);
          FlushInBuffer(longint(EngArea8));
        end;
      end;
    end else if Arg<>0 then begin
      HostMessWriteWrite(#13);
      writeln(StdOutput, 'Not a faxmodem');                           { Finish the output line. }
      HostMessWriteWrite(#13);
    end;
  end;
end;


{ Call OpenInit and FaxClassSetStatus9 and compute the return value. }
function GetMemory(Arg: byte): boolean;

begin
  if Arg<>0 then begin
    if FaxVArea3=0 then begin
      OpenInit;
    end;
    FaxClassSetStatus9(FaxRArea7, FaxRArea22, longint(EngArea8));
    GetMemory := true;
    if FaxRArea7=nil then begin
      GetMemory := false;
      HostArea37 := 0;
      TermKeysUpdateTermKeys19('Need more memory', 1);
    end else begin
      SetApCom6(EngArea8, @GetFaxPick);
      SetApCom3(EngArea8, @UpdateFaxPick);
      FaxRecvUpdateFaxRecv16;
    end;
  end;
end;


{ Call FreeFaxClass3. }
procedure FaxPickUpdateFaxPick2(Arg: byte);

begin
  if Arg<>0 then begin
    FreeFaxClass3(FaxRArea7);
  end;
end;

end.
