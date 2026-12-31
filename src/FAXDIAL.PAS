{ Fax transmit/receive status. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FaxDial;
interface
uses TTypes;
procedure DrawFaxDial(Arg: string);
function GetFaxDial(Arg: byte): string;
procedure DrawFaxDial2;
procedure ShowFaxDialPage(Arg: byte);
function RunFaxDial2(Arg: TStr79; Arg2: TStr30; Arg3: TStr24; Arg4: TStr30; Arg5: TStr30; Arg6: TStr40; Arg7: TStr12;
  Arg8: byte): byte;
procedure RunFaxDialError(Arg: word; Arg2: word; var Arg3);
function GetFaxDial2: byte;
procedure DrawFaxDialPage(Arg: pointer; Arg2: byte; Arg3: byte);
procedure FaxDialCheckStatus(Arg: longint; Arg2: string; Arg3: TStr79; Arg4: byte);
implementation
uses Dos, Overlay, TermCnst, TermVars, Dialogs, TermUtil, FaxQueue, FaxClass, FaxData, Dialer, TermEng, FileUtil, ApCom,
  KeyInput, Windows, MenuFmt, StrUtil, ApMisc, StrCase, OpCrt;
type
  TDataFields=record case byte of 0: (p: array[0..62] of byte; v: string) end; PField=^TDataFields;
  TDataFields2=record case byte of 0: (p: array[0..123] of byte; v: string) end; PField2=^TDataFields2;
  TFields=record case byte of 0: (Val: byte) end; PFields=^TFields;
var
  ConfigCharsView: ZSet absolute ConfigChars;
  AllCharsView: ZSet absolute AllChars;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  FaxRAddrValue: byte absolute FaxRAddr;
  FaxRAddrCount: longint absolute FaxRAddr;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  EngTotalPtr: pointer absolute EngTotal;
  EngNum6Count: longint absolute EngNum6;
{ Display the text with its screen attribute. }
procedure DrawFaxDial(Arg: string);
begin
  WriteColourAt(13, 23, SetuFlag34, PadRight(copy(Arg, 1, 60), 60));
end;
{ Get fax dial. }
function GetFaxDial(Arg: byte): string;
begin
  case Arg of
    1: begin
      GetFaxDial := 'Detect ';
    end;
    2: begin
      GetFaxDial := 'Class 1';
    end;
    3: begin
      GetFaxDial := 'Class 2';
    end;
    4: begin
      GetFaxDial := 'CAS    ';
    end;
    else begin
      GetFaxDial := 'Unknown';
    end;
  end;
end;
{ Write the text in the active window. }
procedure DrawFaxDial2;
begin
  UserFlag51 := SetuFlag34;
  WriteAt(16, 1, PadDialogsDevice(XferFlag22));
  WriteAt(16, 3, GetFaxDial(FaxRFlag14));
  WriteAt(16, 6, FaxRArea3);
  if FaxDTotal<>0 then begin
    WriteAt(16, 2, copy(PField(FaxDTotal)^.v, 1, 39));
    WriteAt(16, 4, copy(PText255At2(FaxDTotal)^.v, 1, 39));
    WriteAt(16, 5, copy(PField2(FaxDTotal)^.v, 1, 39));
  end;
end;
{ Save the screen for the dialogue. }
procedure ShowFaxDialPage(Arg: byte);
var
  Val2: array[1..22] of byte;
  Temp: TStr20 absolute Val2;
begin
  if Arg<>0 then begin
    Temp := ' Fax send ';
  end else begin
    Temp := ' Fax receive ';
  end;
  OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, Temp);
  RunWindows4;
  UserFlag51 := SetuFlag31;
  WriteAt(0, 7, 'Ã'+RepeatChar(196, 78)+'´');
  WriteAt(0, 14, 'Ã'+RepeatChar(196, 78)+'´');
  WriteAt(0, 18, 'Ã'+RepeatChar(196, 78)+'´');
  WriteAt(0, 22, 'Ã'+RepeatChar(196, 78)+'´');
  ProcessWindows(14, 1, 14, 6, 179);
  WriteAt(14, 0, chr(UserFlag3));
  WriteAt(14, 7, 'Á');
  ProcessWindows(56, 1, 56, 6, 179);
  WriteAt(56, 0, chr(UserFlag3));
  WriteAt(56, 7, 'Á');
  ProcessWindows(19, 8, 19, 13, 179);
  WriteAt(19, 7, 'Â');
  WriteAt(19, 14, 'Á');
  ProcessWindows(48, 8, 48, 13, 179);
  WriteAt(48, 7, 'Â');
  WriteAt(48, 14, 'Á');
  ProcessWindows(66, 8, 66, 13, 179);
  WriteAt(66, 7, 'Â');
  WriteAt(66, 14, 'Á');
  ProcessWindows(54, 15, 54, 17, 179);
  WriteAt(54, 14, 'Â');
  WriteAt(54, 18, 'Á');
  ProcessWindows(11, 15, 11, 17, 179);
  WriteAt(11, 14, 'Â');
  WriteAt(11, 18, 'Å');
  ProcessWindows(11, 19, 11, 23, 179);
  WriteAt(11, 22, 'Å');
  WriteAt(11, 24, chr(UserFlag4));
  UserFlag51 := SetuFlag33;
  WriteAt(2, 1, 'Device');
  WriteAt(2, 2, 'Chip');
  WriteAt(2, 3, 'Class');
  WriteAt(2, 4, 'Model');
  WriteAt(2, 5, 'Revision');
  WriteAt(2, 6, 'Station ID');
  WriteAt(2, 8, 'Connection speed');
  WriteAt(2, 9, 'Remote ID');
  WriteAt(2, 10, 'Error correction');
  WriteAt(2, 11, 'High resolution');
  WriteAt(2, 12, 'Faxes received');
  WriteAt(2, 13, 'File name');
  WriteAt(50, 8, 'Page');
  if Arg<>0 then begin
    WriteAt(50, 9, 'Bytes sent');
  end else begin
    WriteAt(50, 9, 'Bytes received');
  end;
  WriteAt(50, 10, 'CPS rate');
  WriteAt(50, 11, 'Online');
  if Arg<>0 then begin
    WriteAt(58, 5, '°°°°°°°°°°°°°°°°°°°°');
    WriteAt(58, 6, '0%      50%     100%');
    WriteAt(50, 12, 'Progress');
    WriteAt(50, 13, 'Costs'+StrUtilCopyData(CallArea, 5));
  end;
  WriteAt(2, 15, 'Fax path');
  WriteAt(2, 16, 'Printer');
  WriteAt(2, 17, 'Log');
  if Arg<>0 then begin
    WriteAt(2, 19, 'From');
    WriteAt(2, 20, 'To');
    WriteAt(2, 21, 'Subject');
  end else begin
    WriteAt(56, 15, 'To print');
    WriteAt(56, 16, 'Printing');
    WriteAt(56, 17, 'Page     of');
    WindowsCopyText(13, 21, '^'+LongStr(FileFlag16)+'T^'+LongStr(SetuFlag33)+'oggle printing');
  end;
  WriteAt(2, 23, 'Status');
end;
{ Run fax dial error. }
procedure RunFaxDialError(Arg: word; Arg2: word; var Arg3);
begin
  DrawFaxDial('Error: '+RunApMisc(word(Arg3) mod 10000));
end;
{ Get fax dial. }
function GetFaxDial2: byte;
var
  Val3: byte;
  Val4: byte absolute Val3;
begin
  GetFaxDial2 := 0;
  if KeyReady<>0 then begin
    Val4 := ReadKeyChar;
    if Val4=27 then begin
      GetFaxDial2 := 1;
    end else begin
      if Val4=0 then begin
        Val4 := ReadKeyChar;
      end;
    end;
  end;
end;
{ Mark the start of the interval. }
procedure DrawFaxDialPage(Arg: pointer; Arg2: byte; Arg3: byte);
var
  Buf190: array[1..4] of byte;
  Total8: longint absolute Buf190;
  Buf191: array[1..2] of byte;
  Val5: byte absolute Buf191;
  Num6: word absolute Buf191;
  Buf192: array[1..2] of byte;
  Val6: byte absolute Buf192;
  Num7: word absolute Buf192;
  Buf193: array[1..4] of byte;
  Val7: byte absolute Buf193;
  Total9: longint absolute Buf193;
  Buf194: array[1..4] of byte;
  Val8: byte absolute Buf194;
  Buf195: array[1..4] of byte;
  Val9: byte absolute Buf195;
  Total10: longint absolute Buf195;
  Val10: byte;
  Val11: byte absolute Val10;
  Val2: byte;
  Val12: byte absolute Val2;
  Buf196: array[1..2] of byte;
  Num8: word absolute Buf196;
begin
  if PortStatus=0 then begin
    Num8 := GetFaxData5(Arg);
    if Num8<>FaxDNum then begin
      FaxDFlag := 1;
      if (FaxDNum=3) or (FaxDNum=4) then begin
        FaxDNum := Num8;
      end;
    end else begin
      FaxDFlag := 0;
    end;
    if Arg2<>0 then begin
      DrawFaxDial('Fax transmission beginning');
      FaxDNum := 65535;
    end else begin
      if Arg3<>0 then begin
        DrawFaxDial('Fax transmission ended');
      end else begin
        if FaxDFlag=0 then begin
          case Num8 of
            4, 3: begin
            end;
            else begin
              exit;
            end;
          end;
        end;
        case Num8 of
          20: begin
            DrawFaxDial('Waiting to process CAS send event');
          end;
          1: begin
            DrawFaxDial('Initializing fax modem');
          end;
          2: begin
            WriteColourAt(21, 13, SetuFlag34, PadRight(StrCaseCopyText3(GetFaxData4(Arg)), 12));
            DrawFaxDial('Dialing/waiting for connection: '+FaxRArea10);
          end;
          41: begin
            DrawFaxDial('Got called-station ID');
            WriteColourAt(21, 9, SetuFlag34, PadRight(copy(TrimLeft(GetFaxClass3(Arg)), 1, 26), 26));
            RunTermEng3('Station ID: '+TrimLeft(GetFaxClass3(Arg)));
            StartClock(1);                                              { Mark the start of the interval. }
            StartClock(6);
          end;
          40: begin
            SetFaxClass6(Arg, Val9, Val11, Val12);
            WriteColourAt(21, 8, SetuFlag34, LongStr(Total10)+'  ');
            WriteAt(21, 10, OnOff(Val12));
            WriteAt(21, 11, OnOff(Val11));
          end;
          4: begin
            if FaxRFlag14=4 then begin
              SetFaxQueue2(Arg, Val5, Val6, Val7, Val8);
            end else begin
              SetFaxClass5(Arg, Val5, Val6, Val7, Val8);
            end;
            if ElapsedSecs(6)>0 then begin
              WriteAt(69, 10, NumberField(Total9 div ElapsedSecs(6), 9));
            end;
            if Num7=0 then begin
              WriteColourAt(69, 8, SetuFlag34, 'Coverpage');
            end else begin
              Total9 := FaxDTotal3 + (PLongAt22(PLongAt0(longint(Arg))^)^.v);
              WriteColourAt(69, 8, SetuFlag34, NumberField(Num7, 9));
              if FaxDTotal2<>0 then begin
                Total8 := trunc(((Total9*1.0)/FaxDTotal2)*100.0);
              end else begin
                Total8 := 0;
              end;
              if (Num7=Num6) and (Total8>=90) then begin
                Total8 := 100;
              end;
              WriteAt(69, 12, NumberField(Total8, 8)+'%');
              WriteAt(58, 5, RepeatChar(219, word(Total8 div 5)));
            end;
            DrawFaxDial('Sending page');
            WriteAt(69, 9, NumberField(Total9, 9));
            WriteAt(73, 11, copy(GetMenuFmt(1), 4, 5));
            WriteAt(70, 13, StrUtilDeleteText4((GetTermEng4(ElapsedSecs(1))) + DialTotal2));
          end;
          5: begin
            if Num7<>0 then begin
              inc(FaxDTotal3, PLongAt22(PLongAt0(longint(Arg))^)^.v);
            end;
            DrawFaxDial('Sending end-of-page');
          end;
          7: begin
            DrawFaxDial('Page accepted');
            StartClock(6);                                              { Mark the start of the interval. }
          end;
        end;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure FaxDialCheckStatus(Arg: longint; Arg2: string; Arg3: TStr79; Arg4: byte);
begin
  with PFields(pointer(Arg))^ do begin
    case Arg4 of
      0: begin
        RunTermEng3('StartSend '+Arg3+'  to '+Arg2);
      end;
      1: begin
        RunTermEng3('EndSend ');
      end;
      2: begin
        RunTermEng3('FailSend '+RunApMisc(PortStatus));
      end;
    end;
  end;
end;
{ Run fax dial. }
function RunFaxDial2(Arg: TStr79; Arg2: TStr30; Arg3: TStr24; Arg4: TStr30; Arg5: TStr30; Arg6: TStr40; Arg7: TStr12;
  Arg8: byte): byte;
var
  Buf197: array[1..2] of byte;
  Val13: byte absolute Buf197;
  Num9: word absolute Buf197;
  Val14: byte;
  Val15: byte absolute Val14;
  Buf198: array[1..81] of byte;
  Val16: byte absolute Buf198;
  Temp2: TStr79 absolute Buf198;
  Val17: byte;
  Val18: byte absolute Val17;
  Buf199: array[1..3] of byte;
  Num10: word absolute Buf199;
  Buf200: array[1..2] of byte;
  Num11: word absolute Buf200;
  Val19: byte;
  Val20: byte absolute Val19;
  Val21: byte;
  Val22: byte absolute Val21;
  Val23: byte;
  Val24: byte absolute Val23;
  { Run fax dial. }
  procedure RunFaxDial;
    { Mark the start of the interval. }
    procedure DrawFaxDial3;
    begin
      if FaxDNum4<>0 then begin
        StartClock(6);
        repeat
          WriteColourAt(74, 23, FileFlag16, NumberField(FaxDNum4 - ElapsedSecs(6), 3));
          ScanMenuFmt(100);
        until (FaxDNum4<=ElapsedSecs(6)) or (KeyReady<>0);
        if KeyReady<>0 then begin
          LastKey := ReadKeyCode;
          if LastKey=27 then begin
            SetPortStatus(2926);
          end else begin
            dec(Val15);
          end;
        end;
      end;
    end;
  begin
    Val15 := 0;
    if (TOctetView(Arg7).v)<>0 then begin
      Temp2 := FaxCArea5+Arg7;
    end else begin
      Val16 := 0;
    end;
    FaxDataSetStatus2(FaxRAddr, Arg3, Arg, Temp2);
    if FaxRFlag14=4 then begin
      PollFaxQueue(FaxRAddrCount);
    end else begin
      repeat
        inc(Val15);
        PollFaxClass2(FaxRAddrCount);
        if PortStatus=9802 then begin
          if Val15<Arg8 then begin
            DrawFaxDial('Busy, waiting to redial ESC=abort, SPACE=dial');
            DrawFaxDial3;
            WriteColourAt(74, 23, SetuFlag33, '   ');
          end else begin
            Val15 := 255;
          end;
        end;
      until (PortStatus<>9802) or ((Val15=255) and (Arg8<>0));
    end;
  end;
  { Check the result of the port operation. }
  procedure ReportFaxDialStatus;
  begin
    FaxQueueSetStatus(FaxRAddrValue, FaxRArea3);
    if PortStatus<>0 then begin
      ShowErrorMessage('Could not initialize CAS fax record, status = '+LongStr(PortStatus), 1);
    end else begin
      SetFaxQueue(FaxRAddr, @GetFaxDial2);
      SetFaxData2(FaxRAddr, @DrawFaxDialPage);
      SetFaxData7(FaxRAddr, @FaxDialCheckStatus);
      SetFaxData5(FaxRAddr, Arg4);
      SetFaxData4(FaxRAddr, Arg5);
      RunFaxDial;
      if PortStatus=0 then begin
        RunFaxDial2 := 0;
      end;
      FreeFaxQueue(FaxRAddrValue);
    end;
  end;
  { Mark the start of the interval. }
  procedure DrawFaxDialModem;
  var
    Buf201: array[1..4] of byte;
    Val25: byte absolute Buf201;
    Total11: longint absolute Buf201;
    Val26: byte;
    Val27: byte absolute Val26;
    Buf202: array[1..81] of byte;
    Val28: byte absolute Buf202;
    Temp3: TStr80 absolute Buf202;
  begin
    FaxClassSetStatus7(FaxRAddrValue, FaxRArea3, EngTotal);
    if FaxRAddrCount=0 then begin
      ShowErrorMessage('Could not start fax, status = '+LongStr(PortStatus), 1);
      Num9 := 6;
    end else begin
      FaxCArea := FaxCArea5+InfoArea190;
      SetApCom6(EngTotalPtr, @GetFaxDial2);
      SetApCom3(EngTotalPtr, @RunFaxDialError);
      SetFaxData2(FaxRAddr, @DrawFaxDialPage);
      Temp3 := FaxSArea3;
      FileNum19 := pos('$V', Temp3);
      if (Val28<76) and (FileNum19<>0) then begin
        delete(Temp3, FileNum19, 2);
        insert(UtilArea, Temp3, FileNum19);
      end;
      SetFaxClass8(FaxRAddrCount, Temp3);
      SetFaxData3(FaxRAddr, Arg6);
      SetFaxData5(FaxRAddr, FaxRArea8);
      SetFaxData4(FaxRAddr, FaxRArea9);
      SetFaxClass(FaxRAddr, FaxSArea);
      SetFaxClass9(FaxRAddr, Arg2);
      SetFaxData7(FaxRAddr, @FaxDialCheckStatus);
      SetFaxData(FaxRAddr, 1);
      SetFaxData(FaxRAddr, 4);
      FaxRFlag14 := FaxSFlag3;
      if (POctetAt03(FaxDTotal)^)=0 then begin
        DrawFaxDial('Retrieving modem information...');
        if (FaxClassCopyText2(FaxRAddr, POctetAt1(FaxDTotal)^.v, PText60At2(FaxDTotal)^.v, PText60At63(FaxDTotal)^.v,
  PText60At124(FaxDTotal)^.v, 1))<>0
then begin
          POctetAt03(FaxDTotal)^ := 1;
        end else begin
          FreeFaxClass2(FaxRAddrValue);
          if PortResult<>2926 then begin
            ShowErrorMessage('Not a faxmodem', 1);
          end;
          Num9 := 6;
          exit;
        end;
      end;
      if (POctetAt1(FaxDTotal)^.v)=49 then begin
        FaxRFlag14 := 2;
      end;
      FaxRFlag14 := GetFaxClass(FaxRAddr, FaxSFlag3);
      DrawFaxDial2;
      WriteAt(13, 15, copy(FaxSArea4, 1, 40));
      if FaxRFlag14=3 then begin
        DrawFaxDial('Testing modem features...');
        DispatchFaxClass(FaxRAddr, Val25, Val27);
        DrawFaxDial('Max bits/second: '+LongStr(Total11)+'  Error checking: '+OnOff(byte(Val27=49)));
        SetFaxClass4(FaxRAddr, FaxSTotal, Val27);
      end;
      SetFaxClass4(FaxRAddr, FaxSTotal, FaxSFlag4);
      RunFaxDial;
      case PortStatus of
        0: begin
          DrawFaxDial('Fax transmit session complete');
          Num9 := 0;
        end;
        2923, 2926, 9800, 9801, 9802, 9803, 9805, 9806: begin
          DrawFaxDial(RunApMisc(PortStatus));
        end;
        9807: begin
          DrawFaxDial('Error during session');
          DrawFaxDial('Hangup result was '+LongStr(GetFaxClass4(FaxRAddr)));
        end;
        else begin
          DrawFaxDial(RunApMisc(PortStatus));
        end;
      end;
      case PortStatus of
        0: begin
          Num9 := 0;
          FaxCNum18 := ElapsedSecs(1);
        end;
        2923: begin
          Num9 := 1;
        end;
        2926: begin
          Num9 := 2;
        end;
        9800: begin
          Num9 := 3;
        end;
        9801: begin
          Num9 := 4;
        end;
        9802: begin
          Num9 := 5;
        end;
        else begin
          Num9 := 6;
        end;
      end;
      FreeFaxClass2(FaxRAddrValue);
    end;
  end;
begin
  FaxDTotal3 := 0;
  FaxDTotal2 := FileLength(Arg);
  if EngFlag40=1 then begin
    RunTermEng7;
    Num10 := EngNum6;
    Num11 := FidoNum7;
    EngNum6Count := 536872960;
    Val20 := FaxDFlag2;
    FaxDFlag2 := 1;
    Val22 := FaxDFlag3;
    FaxDFlag3 := 0;
    Val24 := FaxDFlag4;
    FaxDFlag4 := 0;
    ReportTermEngAddress(1);
  end;
  if ConfTotal5>19200 then begin
    ChangeBaud(EngTotalPtr, 19200);
  end;
  Num9 := 6;
  ShowFaxDialPage(1);
  RunTermEng3('Fax started ');
  FaxRArea10 := Arg3;
  FaxRArea9 := Arg5;
  WriteColourAt(13, 19, SetuFlag34, Arg4);
  WriteAt(13, 20, Arg5);
  WriteAt(45, 20, Arg3);
  WriteAt(13, 21, Arg6);
  Val18 := FidoFlag11;
  FidoFlag11 := 0;
  DialerReadDateFile(Arg2, Arg3);
  if ((pos('42643357', TrimChars(Arg3, AllCharsView-ConfigCharsView)))<>0) or ((pos('713941230', TrimChars(Arg3,
  AllCharsView-ConfigCharsView)))<>0)
then begin
    TimeTermUtil4('REMEMBER! This is ONLY an order/bug-report line', 40, 1);
  end;
  FidoFlag11 := Val18;
  StartClock(1);                                                        { Mark the start of the interval. }
  if FaxRFlag14=4 then begin
    ReportFaxDialStatus;
  end else begin
    DrawFaxDialModem;
  end;
  RunTermEng3('Fax ended');
  ReportDialogsCarrier2(1);
  if XferFlag8<>0 then begin
    ShowTermUtilTransfer(2);
  end;
  if (Num9=0) and (KeysPosn<>(-1)) and (ElapsedSecs(1)>15) then begin
    inc(PWordAt227(DialTotalBuffer[KeysPosn])^.v);
  end;
  PadTermUtilTime(1, 0);
  CloseWindow;
  RunFaxDial2 := Val13;
  if EngFlag40=1 then begin
    ChangeBaud(EngTotalPtr, ConfTotal5);
    RunTermEng7;
    EngNum6 := Num10;
    FidoNum7 := Num11;
    FaxDFlag2 := Val20;
    FaxDFlag3 := Val22;
    FaxDFlag4 := Val24;
    ReportTermEngAddress(1);
  end;
end;
end.
