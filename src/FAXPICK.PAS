{ Fax pickup / adaptive answer. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FaxPick;
interface
uses TTypes;
procedure FaxPickUpdate2;
procedure WriteReceive(Arg: byte; Arg2: byte);
function GetMemory(Arg: byte): byte;
procedure FaxPickUpdate3(Arg: byte);
procedure FaxPickUpdate(Arg: word; Arg2: word; var Arg3);
function FaxPickGet: byte;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermUtil, FaxRecv, FaxSetup, FaxDial, FaxClass, FaxData, TermEng, ApCom, WinPick,
  KeyInput, Windows, MenuFmt, ApMisc, StrCase, OpCrt;
var
  FaxRAddrValue: byte absolute FaxRAddr;
  FaxRAddrCount: longint absolute FaxRAddr;
  EngTotalPtr: pointer absolute EngTotal;
  UserArea10Text: string absolute UserArea10;
{ Fax pick update. }
procedure FaxPickUpdate(Arg: word; Arg2: word; var Arg3);
begin
  if (word(Arg3) mod 10000)<>2926 then begin
  end;
end;
{ Read a normal or extended key. }
function FaxPickGet: byte;
begin
  FaxPickGet := 0;
  if (KeyReady<>0) and (ReadKeyCode=27) then begin
    FaxPickGet := 1;
  end;
end;
{ Check the result of the port operation. }
procedure FaxPickUpdate2;
var
  Buf194: array[1..770] of byte;
  Val: byte;
  Val2: byte absolute Val;
  Buf195: array[1..81] of byte;
  Val3: byte absolute Buf195;
  Temp: TStr79 absolute Buf195;
begin
  ShowFaxDialPage(0);
  SetApCom6(EngTotalPtr, @FaxPickGet);
  SetApCom3(EngTotalPtr, @FaxPickUpdate);
  FaxRecvUpdate;
  SetFaxClass12(FaxRAddr, 1);
  GetFaxClass(FaxRAddr, FaxSFlag2);
  FaxClassUpdate(FaxRAddr);
  FaxClassSetStatus12(FaxRAddr);
  Val3 := 0;
  repeat
    Val2 := RunFaxClass12(FaxRAddr);
    if Val3=0 then begin
      Temp := GetFaxData4(FaxRAddr);
    end;
  until Val2=3;
  CloseWindow;
  if (Val2=3) and (PortResult=0) and (Val3<>0) and (FaxRFlag20<>0) then begin
    FaxRecvReadBlockPrint(FaxRArea4+StrCaseCopyText3(Temp), 0, 1);
  end;
  if (PortStatus<>0) and (PortStatus<>2926) then begin
    ShowTermUtilTransfer(3);
    TimeTermUtil4(RunApMisc(PortStatus), 30, 1);
  end;
end;
{ Fax Receive settings and help. }
procedure WriteReceive(Arg: byte; Arg2: byte);
begin
  if Arg<>0 then begin
    FaxRFlag14 := GetFaxClass(FaxRAddr, FaxSFlag2);
    SetFaxClass11(FaxRAddr, 1);
    FidoFlag25 := 1;
    if FaxRFlag14 in [2..3] then begin
      FidoFlag25 := FaxClassSetStatus4(FaxRAddr, 'AT+FAA=1');
      if FidoFlag25=0 then begin
        FidoFlag25 := FaxClassSetStatus4(FaxRAddr, 'AT+FAE=1');
      end;
      FlushInBuffer(EngTotal);
      WaitTicks(25);
      if (FidoFlag25=0) and (Arg2<>0) then begin
        writeln(output, 'Cannot use adaptive answer');
        writeln(output, 'Press F1 for information');
        SetHelpTopic('HOSTSETT.HLP', '^hFax Receive^n');
      end else begin
        if (GetFaxClass6(FaxRAddr)=0) and (Arg2<>0) then begin
          writeln(output, 'Fax init error');
        end;
      end;
    end else begin
      if Arg2<>0 then begin
        writeln(output, 'Not a faxmodem');
      end;
    end;
    UpperTermEngDial(UserArea10Text, 0);
  end;
end;
{ Get memory. }
function GetMemory(Arg: byte): byte;
begin
  if Arg<>0 then begin
    if FaxSFlag2=0 then begin
      ShowFaxSetupError;
    end;
    FaxClassSetStatus9(FaxRAddrValue, FaxRArea3, EngTotal);
    GetMemory := 1;
    if FaxRAddrCount=0 then begin
      GetMemory := 0;
      HostFlag30 := 0;
      ShowErrorMessage('Need more memory', 1);
    end else begin
      SetApCom6(EngTotalPtr, @FaxPickGet);
      SetApCom3(EngTotalPtr, @FaxPickUpdate);
      FaxRecvUpdate;
    end;
  end;
end;
{ Fax pick update. }
procedure FaxPickUpdate3(Arg: byte);
begin
  if Arg<>0 then begin
    FreeFaxClass3(FaxRAddrValue);
  end;
end;
end.
