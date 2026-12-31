{ Terminal session, scroll-back and keyboard input. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit TermEng;
interface
uses TTypes;
function TermEngCopyData(var Arg): byte;
procedure RunTermEng3(Arg: string);
procedure SetTermEng(Arg: byte);
procedure PositionTermEng(Arg: byte; Arg2: byte);
procedure TermEngCopyData2;
procedure PositionTermEng2(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte);
procedure SetTermEng2(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte; Arg7: byte);
procedure SetTermEng3(Arg: byte; Arg2: byte; var Arg3; var Arg4);
procedure ProcessTermEng2(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte);
procedure SetTermEng4(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte);
procedure ProcessTermEng3(Arg: word);
procedure DispatchTermEng(Arg: byte);
procedure RunTermEng4;
procedure SetTermEng6;
procedure TermEngReadDate;
procedure SetTermEng7;
function PadTermEng(Arg: longint): string;
procedure TermEngReadBlock3;
function GetTermEng3(Arg: byte; Arg2: byte; Arg3: byte; var Arg4: openstring): word;
procedure PositionTermEng3(Arg: byte);
procedure PositionTermEng4(Arg: byte);
procedure UpperTermEngDial(Arg: string; Arg2: byte);
procedure SetTermEng8(Arg: word; Arg2: byte);
procedure TermEngClearBuffer;
procedure RunTermEng5(Arg: string);
function GetTermEng4(Arg: longint): longint;
procedure DrawTermEng(Arg: byte; Arg2: byte);
function RunTermEng6(var Arg; var Arg2): byte;
procedure TermEngCopyText(Arg: TStr12; var Arg2);
function GetTermEngUpload: byte;
procedure SetTermEng9(Arg: byte);
procedure RunTermEng7;
function GetTermEng5(Arg: byte): byte;
procedure ReportTermEngAddress(Arg: byte);
procedure RunTermEng8;
procedure ConfirmTermEng;
function UpperTermEng: byte;
function TimeTermEng(var Arg; var Arg2): byte;
function TermEngFindFile: byte;
implementation
uses Dos, Overlay, TermCnst, TermVars, Dialogs, TermUI, RegInfo, PhoneIO, TermUtil, PhoneBk, ApDigi14, ApFossil, ApInt14,
  TermEmul, SoundQ, ExtProto, FileUtil, ApUart, ApCom, WinPick, KeyInput, TaskEnv, Windows, MouseDrv, MenuFmt, StrUtil,
  HexTools, ApPort, ApMisc, Calendar, OpCrt;
type
  TFields=record case byte of 0: (Val: byte); 1: (Buf194: array[0..0] of byte; Val2: byte); 2: (Buf195: array[0..22] of
byte; Total8: longint); 3: (Buf196: array[0..26] of byte; Val3: byte); 4: (Buf197: array[0..27] of byte; Val4: byte); 5: (
  Buf198: array[0..28] of byte; Val5: byte); 6: (Buf199: array[0..29] of byte; Val6: byte); 7: (Buf200: array[0..30] of
  byte;
Num6: word); 8: (Buf201: array[0..32] of byte; Num7: word); 9: (Buf202: array[0..34] of byte; Val7: byte); 10: (
  Buf203: array[0..35] of byte; Val8: byte); 11: (Buf204: array[0..36] of byte; Val9: byte); 12: (Buf205: array[0..37] of
byte; Val10: byte); 13: (Buf206: array[0..38] of byte; Val11: byte); 14: (Buf207: array[0..41] of byte; Val12: byte); 15:
  (
  Buf208: array[0..42] of byte; Val13: byte); 16: (Buf209: array[0..54] of byte; Val14: byte); 99: (Buf210: array[1..56]
  of byte)
end;
var
  ConfBuf2View: ZSet absolute ConfBuf2;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  KeyIFlagWord: word absolute KeyIFlag;
  EngBufBuffer: array[0..1] of TStr80 absolute EngBuf;
  Slot65: longint absolute RandSeed;
  EmulAddrView: TCallBack12 absolute EmulAddr;
  Slot129: array[0..1] of record v: byte; f: array[1..21] of byte end absolute WindFlag15;
  Slot130: array[0..1] of record v: byte; f: array[1..21] of byte end absolute StarFlag11;
  Slot131: array[0..1] of record v: byte; f: array[1..21] of byte end absolute EngFlag3;
  Slot132: array[0..1] of record v: byte; f: array[1..21] of byte end absolute EngFlag4;
  Slot133: array[0..1] of record v: byte; f: array[1..21] of byte end absolute EngFlag5;
  Slot134: array[0..1] of record v: word; f: array[1..20] of byte end absolute EngBuf2;
  Slot135: array[0..1] of record v: word; f: array[1..20] of byte end absolute UINum4;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  EngTotalValue: byte absolute EngTotal;
  EngTotalPtr: pointer absolute EngTotal;
  DialAddrCount: longint absolute DialAddr;
  KeysFlag10Text: string absolute KeysFlag10;
  EngFlag11View: TStr132 absolute EngFlag11;
  TranFlag2Buffer: array[0..1] of byte absolute TranFlag2;
  TranFlag3Buffer: array[0..1] of byte absolute TranFlag3;
  UserBufView: file absolute UserBuf;
  UserBufView2: FByte absolute UserBuf;
  EntrBufBuffer: array[0..1] of TStr20 absolute EntrBuf;
  Slot136: array[0..1] of record v: byte; f: array[1..40] of byte end absolute EntrBuf3;
  EntrBuf3Buffer: array[0..1] of TStr40 absolute EntrBuf3;
  UserArea4Value: byte absolute UserArea4;
  PhonFlag16Buffer: array[0..1] of TByteArray56 absolute PhonFlag16;
  HostFlag26Buffer: array[0..1] of TStr55 absolute HostFlag26;
  Slot137: array[0..1] of record v: byte; f: array[1..55] of byte end absolute EngFlag22;
  MainFlag6Word: word absolute MainFlag6;
  Slot138: array[0..1] of record v: byte; f: array[1..65] of byte end absolute SetuFlag13;
  SetuFlag13Buffer: array[0..1] of TStr65 absolute SetuFlag13;
  ZoneFlagView: TStr1 absolute ZoneFlag;
  SetuArea6Value: byte absolute SetuArea6;
  Slot111: array[0..1] of record v: byte; f: array[1..28] of byte end absolute UserFlag10;
  CallNumValue: byte absolute CallNum;
  EmsiFlag6Word: word absolute EmsiFlag6;
  ImpoFlag8Text: string absolute ImpoFlag8;
  TranArea2Value: byte absolute TranArea2;
  PhonNum5View: TByteArray6 absolute PhonNum5;
  ProgFlagView: TStr80 absolute ProgFlag;
  IrqPAddrView: TCallBack4 absolute IrqPAddr;
  IrqPAddr2View: TCallBack5 absolute IrqPAddr2;
  EngAddr10View: TCallBack14 absolute EngAddr10;
  FaxRAddr2View: TCallBack7 absolute FaxRAddr2;
  EngAddr11View: TCallBack13 absolute EngAddr11;
  InfoAddrView: TCallBack absolute InfoAddr;
  UIAddr2View: TCallBack2 absolute UIAddr2;
  UIAddr3View: TCallBack3 absolute UIAddr3;
  StarFlag29Word: word absolute StarFlag29;
  WindFlag34Word: word absolute WindFlag34;
  DosStatus: word absolute DosError;                              { DOS result code }
{$F-}
procedure SetTermEng5; forward;
{$F+}
{ Copy the data to the destination. }
function TermEngCopyData(var Arg): byte;
begin
  if UIAddr3View(EngTotal)<>0 then begin
    InfoAddrView(EngTotal, @Arg);
    move(mem[dseg: ofs(EngFlag8)], mem[dseg: ofs(EngFlag7)], 254);
    EngFlag9 := byte(Arg);
    TermEngCopyData := 1;
  end else begin
    TermEngCopyData := 0;
  end;
end;
{ Call the terminal state. }
procedure RunTermEng3(Arg: string);
var
  Buf211: array[1..32] of byte;
  Val15: byte absolute Buf211;
  Temp: TStr30 absolute Buf211;
  Buf212: array[1..82] of byte;
  Val16: byte absolute Buf212;
  Temp2: TStr80 absolute Buf212;
  { Call the terminal state. }
  procedure RunTermEng2(Temp3: string; Val17: byte);
  var
    Val18: byte;
    Val19: byte absolute Val18;
    { Initialise the work area. }
    procedure TermEngAssignFileLog;
    var
      Val20: byte;
      Val21: byte absolute Val20;
    begin
      Slot65 := UserTotal;
      if UserTotal<>0 then begin
        for Val21 := 0 to 80 do begin
          mem[seg(TOctetView5(Arg).v): ofs(Temp2) + Val21] := (mem[seg(TOctetView5(Arg).v): ofs(Temp2) + Val21]) xor
random(256);
        end;
      end;
      write(UserBufView2, Val16);
      FidoNum3 := ioresult;
    end;
  begin
    fillchar(Temp2, 81, 0);
    if length(Temp+Temp3)<=80 then begin
      Temp2 := Temp+Temp3;
      if Val17<>0 then begin
        TermEngAssignFileLog;
      end else begin
        writeln(EngStream, Temp2);
      end;
      FidoNum3 := ioresult;
    end else begin
      Val19 := 80 - Val15;
      while (Val19>0) and ((TOctetView4(Temp3).v[Val19])<>32) do begin
        dec(Val19);
      end;
      if Val19=0 then begin
        Val19 := 80 - Val15;
      end;
      Temp2 := Temp+copy(Temp3, 1, Val19 - 1);
      if Val17<>0 then begin
        TermEngAssignFileLog;
      end else begin
        writeln(EngStream, Temp2);
      end;
      RunTermEng2(copy(Temp3, Val19 + 1, 255), Val17);
      FidoNum3 := ioresult;
    end;
  end;
begin
  if ((TOctetView5(Arg).v)<>0) and ((EngFlag32<>0) or (UserArea4Value<>0)) then begin
    if (UtilFlag10=0) and (EngFlag32<>0) then begin
      if GetStrUtil8([58, 92], DialArea31)<>0 then begin
        assign(EngStream, ExpandEnv(DialArea31));
      end else begin
        assign(EngStream, ProgFlagView+ExpandEnv(DialArea31));
      end;
      append(EngStream);
      if ioresult<>0 then begin
        rewrite(EngStream);
        if ioresult<>0 then begin
          ShowErrorMessage('Error writing to logfile, disabling log', 1);
          EngFlag32 := 0;
          exit;
        end;
        writeln(EngStream, #13#10+CentreText('Terminate log file', 40));
        writeln(EngStream, RepeatChar(196, 80));
        FidoNum3 := ioresult;
      end;
      UtilFlag10 := 1;
      writeln(EngStream);
      FidoNum3 := ioresult;
    end;
    Temp := MenuFmtReadDate+' '+MenuFmtReadTime2+' ';
    Arg := TrimRight(Arg);
    if EngFlag32<>0 then begin
      RunTermEng2(Arg, 0);
    end;
    if UserArea4Value<>0 then begin
      reset(UserBufView, 81);
      FidoNum3 := ioresult;
      if FidoNum3<>0 then begin
        rewrite(UserBufView, 81);
        FidoNum3 := ioresult;
        if FidoNum3=0 then begin
          RunTermEng2('Logfile for user: '+InfoArea174, 1);
        end;
      end else begin
        seek(UserBufView, filesize(UserBufView));
      end;
      if FidoNum3=0 then begin
        RunTermEng2(Arg, 1);
        close(UserBufView);
        FidoNum3 := ioresult;
      end;
    end;
  end;
end;
{ Set the terminal state. }
procedure SetTermEng(Arg: byte);
begin
  if Arg<>0 then begin
    EngFlag29 := EngFlag25;
    EngFlag30 := EngFlag26;
    EngFlag31 := EngFlag27;
  end else begin
    EngFlag25 := EngFlag29;
    EngFlag26 := EngFlag30;
    EngFlag27 := EngFlag31;
    EngFlag29 := 0;
    EngFlag30 := 0;
    EngFlag31 := 0;
  end;
end;
{ Allow for the width of the current screen. }
procedure PositionTermEng(Arg: byte; Arg2: byte);
begin
  inc(Arg, EngFlag34);
  if Arg>ScreenCols then begin
    Arg := ScreenCols;
  end;
  MoveCursor(Arg, Arg2);
end;
{ Allow for the width of the current screen. }
procedure TermEngCopyData2;
var
  Arg8: array[1..2] of byte;
begin
  if (UtilFlag24<>0) and (SetuFlag55=0) then begin
    ImpoFlag8 := ScreenCols;
    move(mem[seg(POctetAt02(UITotal)^[EngNum4]): ofs(POctetAt02(UITotal)^[EngFlag34 + EngNum4])], mem[dseg: ofs(
  ImpoFlag9)],
ScreenCols);
    writeln(UtilStream, TrimRight(ImpoFlag8Text));
    FidoNum3 := ioresult;
  end;
  inc(EngNum4, ScreenCols);
  if (EngNum4 - ScreenCols)>=(((MainFlag6Word - (word(ScreenCols) * 4)) div ScreenCols) * ScreenCols) then begin
    EngNum4 := 0;
  end;
  fillchar(POctetAt02(UITotal)^[EngNum4], ScreenCols * 4, 32);
  fillchar(POctetAt02(DialAddrCount)^[EngNum4], ScreenCols * 4, SetuFlag9);
end;
{ Allow for the width of the current screen. }
procedure PositionTermEng2(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte);
var
  Val22: array[1..2] of byte;
  Num8: word absolute Val22;
  Val23: byte;
  Val24: byte absolute Val23;
begin
  inc(Arg, EngFlag34);
  if Arg>ScreenCols then begin
    Arg := ScreenCols;
  end;
  if HostFlag42<>0 then begin
    Num8 := Arg4 + (Arg3 shl 8);
    if CheckSnow<>0 then begin
      WaitRetrace;
    end;
    memw[VideoSeg: CellOffset(Arg, Arg2)] := Num8;
  end else begin
    MoveCursor(Arg, Arg2);
    Val24 := Arg4;
    asm
      mov ah,9
      mov al,Val24
      mov bh,0
      mov bl,Arg3
      mov cx,1
      int $10
    end;
  end;
  if EngFlag2<>Arg2 then begin
    TermEngCopyData2;
    EngFlag2 := Arg2;
  end;
  POctetAt02(UITotal)^[(Arg + EngNum4) - 1] := Arg4;
  POctetAt02(DialAddrCount)^[(Arg + EngNum4) - 1] := Arg3;
end;
{ Allow for the width of the current screen. }
procedure SetTermEng2(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte; Arg7: byte);
begin
  inc(Arg2, EngFlag34);
  if Arg2>ScreenCols then begin
    Arg2 := ScreenCols;
  end;
  inc(Arg4, EngFlag34);
  if Arg4>ScreenCols then begin
    Arg4 := ScreenCols;
  end;
  DispatchWindows(Arg, Arg2, Arg3, Arg4, Arg5, Arg6, Arg7);
  if Arg=1 then begin
    TermEngCopyData2;
  end;
end;
{ Allow for the width of the current screen. }
procedure SetTermEng3(Arg: byte; Arg2: byte; var Arg3; var Arg4);
begin
  inc(Arg, EngFlag34);
  if Arg>ScreenCols then begin
    Arg := ScreenCols;
  end;
  EmsiFlag6Word := memw[VideoSeg: CellOffset(Arg, Arg2)];
  byte(Arg4) := EmsiFlag6;
  byte(Arg3) := EngFlag24;
end;
{ Allow for the width of the current screen. }
procedure ProcessTermEng2(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte);
var
  Val25: byte;
  Val26: byte absolute Val25;
  Val22: byte;
  Val27: byte absolute Val22;
  Val23: byte;
  Val24: byte absolute Val23;
  Val28: byte;
  Val29: byte absolute Val28;
begin
  inc(Arg, EngFlag34);
  if Arg>ScreenCols then begin
    Arg := ScreenCols;
  end;
  inc(Arg3, EngFlag34);
  if Arg3>ScreenCols then begin
    Arg3 := ScreenCols;
  end;
  if Arg>Arg3 then begin
    Arg := Arg3;
  end;
  if Arg2>Arg4 then begin
    Arg2 := Arg4;
  end;
  for Val26 := Arg to Arg3 do begin
    for Val27 := Arg2 to Arg4 do begin
      SetTermEng3(Val26, Val27, Val24, Val29);
      PositionTermEng2(Val26, Val27, Arg5, Val29);
    end;
  end;
end;
{ Allow for the width of the current screen. }
procedure SetTermEng4(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte);
begin
  inc(Arg, EngFlag34);
  if Arg>ScreenCols then begin
    Arg := ScreenCols;
  end;
  inc(Arg3, EngFlag34);
  if Arg3>ScreenCols then begin
    Arg3 := ScreenCols;
  end;
  ProcessWindows2(Arg, Arg2, Arg3, Arg4, Arg5, Arg6);
end;
{ Process the terminal state. }
procedure ProcessTermEng3(Arg: word);
begin
  for Arg := Arg downto 1 do begin
    WaitTicks(10);
    if KeyReady<>0 then begin
      Arg := 1;
    end;
  end;
end;
{ Dispatch the terminal state. }
procedure DispatchTermEng(Arg: byte);
begin
  case Arg of
    4: begin
      RunWindows3;
    end;
    8: begin
      RunWindows5;
    end;
    12: begin
      RunWindows4;
    end;
  end;
end;
{$F-}
{ Install the service routine. }
procedure SetTermEng5;
begin
  EngAddr8 := @ProcessTermEng3;
  EngAddr7 := @ProcessTermEng2;
  EngAddr6 := @SetTermEng3;
  EngAddr5 := @SetTermEng4;
  EngAddr4 := @SetTermEng2;
  EngAddr3 := @PositionTermEng;
  EngAddr2 := @PositionTermEng2;
  EngAddr9 := @DispatchTermEng;
end;
{$F+}
{ Call the terminal state. }
procedure RunTermEng4;
begin
  RunSoundQ3(800);
  WaitMillis(8);
  RunSoundQ3(250);
  WaitMillis(8);
  RunSoundQ6;
  WaitMillis(18);
end;
{ Set the terminal state. }
procedure SetTermEng6;
begin
  if (SetuNum2<>0) and (SetuNum3<>0) then begin
    CallNum := SetuNum2;
    SetuNum4 := SetuNum3;
    if CallNum>SetuNum4 then begin
      SetuNum4 := SetuNum4 + 1440;
    end;
    PhonNum3 := MenuFmtReadTime4;
    if PhonNum3<CallNum then begin
      PhonNum3 := PhonNum3 + 1440;
    end;
    if (PhonNum3>SetuNum4) or (PhonNum3<CallNum) then begin
      KeysFlag2 := 0;
      EngFlag6 := 0;
      EngFlag23 := 0;
      KeysFlag := 0;
    end else begin
      KeysFlag2 := Slot111[StarFlag26].v;
      EngFlag6 := HostFlag17;
      EngFlag23 := 1;
      KeysFlag := 1;
      if KeysFlag2<>0 then begin
        KeysFlag := KeysFlag or 2;
      end;
    end;
  end;
end;
{ Mark the start of the interval. }
procedure TermEngReadDate;
begin
  StartClock(7);
  getdate(CallNum2, CallNum3, StarNum3, PhonNum4);
  PhonNum5 := CallNum2;
  PhonNum6 := CallNum3;
  PhonNum7 := StarNum3;
  UtilNum3 := DateToDays(PhonNum5View);
  if UtilNum3<>StarNum2 then begin
    EngTotal2 := 0;
  end;
  SetTermEng6;
  if (HostTotal>0) and (EngFlag37=0) and (UtilTotal>HostTotal) and (DialFlag8<>0) then begin
    for CallNum := 1 to 3 do begin
      ShowTermUtilTransfer(3);
    end;
    if ConfirmChoice('Max costs has been exceeded, do you want to hang up', 0, 0)<>0 then begin
      ReportDialogsCarrier2(0);
    end;
    EngFlag37 := 1;
  end;
  if (HostTotal2>0) and (EngFlag38=0) and ((EngTotal2 + UtilTotal)>HostTotal2) and (DialFlag8<>0) then begin
    TimeTermUtil4('Maximum costs was exceeded, you have used '+StrUtilDeleteText4(EngTotal2 + UtilTotal), 40, 1);
    if ConfirmChoice('Reset costs used today ?', 0, 0)<>0 then begin
      EngTotal2 := 0;
    end;
    if ConfirmChoice('Would you like hangup now ?', 0, 0)<>0 then begin
      ReportDialogsCarrier2(0);
    end;
    EngFlag38 := 1;
  end;
  if (SetuFlag17>0) and (EngFlag10=0) and (DialFlag8<>0) and (SetuFlag17<=(ElapsedSecs(1) div 60)) then begin
    ShowTermUtil('You have now been online for '+LongStr(ElapsedSecs(1) div 60)+' minutes');
    CallNum := 0;
    LastKey := 0;
    while (CallNum<4) and (LastKey<>27) and (LastKey<>13) do begin
      ShowTermUtilTransfer(3);
      if KeyReady<>0 then begin
        LastKey := ReadKeyCode;
      end;
      inc(CallNum);
    end;
    if KeyReady<>0 then begin
      LastKey := ReadKeyCode;
    end else begin
      ScanMenuFmt(200);
    end;
    CloseWindow;
    EngFlag10 := 1;
  end;
  if StarFlag17=3 then begin
    if (EngFlag36=0) and (ElapsedSecs(1)>(RunStrUtil(15) + 720)) and (GetApCom3(EngTotal)<>0) then begin
      EngFlag36 := 1;
      ShowTermUtil(GetStrUtil14('¹NÀ'#27'æÍò˜›ì§'#25'sQPþõøm'#23'¡Â:k3þ'#5'‡'#15'ëIU±‹Ç|', 13856, -1161929611));
      FidoFlag25 := EngFlag23;
      EngFlag23 := 1;
      for CallNum := 1 to 8 do begin
        ShowTermUtilTransfer(3);
      end;
      EngFlag23 := FidoFlag25;
      CloseWindow;
    end;
  end else begin
    if (EngFlag35=0) and (UtilFlag26=3) and (ElapsedSecs(1)>(RunStrUtil(5) + 119)) then begin
      EngFlag35 := 1;
      CallNum := 1001;
      PhonNum5 := CallNum + 991;
      PhonNum6 := CallNum - 989;
      PhonNum7 := CallNum - 976;
      CallNum := DateToDays(PhonNum5View);
      ReadUserRecords;
      PhonNum5 := CallNum + 123;
      PhonNum6 := CallNum - 124;
      PhonNum7 := CallNum - 122;
      UtilFlag7 := MissingUserInfo;
    end;
  end;
  if (UINum5>0) and (UINum5<ElapsedSecs(6)) then begin
    HostFlag7 := 250;
  end;
  if (EngNum5>0) and (EngNum5<ElapsedSecs(6)) then begin
    RunTermUI7(1);
  end;
  if TermEngFindFile<>0 then begin
    HostFlag7 := 249;
  end;
end;
{ Set the terminal state. }
procedure SetTermEng7;
var
  Val28: array[1..4] of byte;
  Total9: longint absolute Val28;
begin
  if SetuTotal2>0 then begin
    Total9 := DriveFree(EngFlag39 - 64);
    if (Total9<>1) and (Total9<SetuTotal2) then begin
      HostFlag7 := 251;
    end;
  end;
  if (UtilFlag6<140) and (ElapsedSecs(1)>(random(25) + 360)) then begin
    UtilFlag22 := 2;
    UtilFlag6 := 143;
  end;
end;
{ Pad term eng. }
function PadTermEng(Arg: longint): string;
begin
  PadTermEng := PadRight(NumberField(Arg div 3600, 3)+ZoneFlagView+ZeroPad((Arg div 60) mod 60, 2)+ZoneFlagView+ZeroPad(
  Arg
mod 60, 2), 9);
end;
{ Read the next block. }
procedure TermEngReadBlock3;
begin
  if TranArea2Value<>0 then begin
    assign(ImpoArea5, ExpandEnv(PhonArea2+TranArea2)+'.XLT');
    reset(ImpoArea5, 1);
    if ioresult=0 then begin
      {$I+}blockread(ImpoArea5, TranArea, 55); {$I-}
      {$I+}blockread(ImpoArea5, TranFlag2, 256); {$I-}
      {$I+}blockread(ImpoArea5, TranFlag3, 256); {$I-}
      close(ImpoArea5);
      FidoNum3 := ioresult;
    end else begin
      ShowErrorMessage('Could not read translation tables ('+TranArea2+'.XLT)', 1);
    end;
  end else begin
    for CallNum := 0 to 255 do begin
      TranArea := 'Default translation tables for terminate';
      TranFlag2Buffer[CallNum] := CallNumValue;
      TranFlag3Buffer[CallNum] := CallNumValue;
    end;
  end;
end;
{ Return the terminal state. }
function GetTermEng3(Arg: byte; Arg2: byte; Arg3: byte; var Arg4: openstring): word;
begin
  GetTermEng3 := RunWinPick4(Arg, Arg2, SetuFlag10, SetuFlag11, Arg3, Arg4, ConfBuf2View);
end;
{ Allow for the width of the current screen. }
procedure PositionTermEng3(Arg: byte);
var
  Val25: byte;
  Val26: byte absolute Val25;
  Val22: byte;
  Val27: byte absolute Val22;
  Val23: byte;
  Val24: byte absolute Val23;
begin
  RunMouseDrv16;
  SetWindow(1, (((ScreenRows - 4) shr 1) + 1) + (ScreenRows mod 2), ScreenCols, ScreenRows - 5);
  UserFlag50 := TranFlag15;
  if (SetuFlag53<>0) and (EngFlag14=ScreenCols) then begin
    Val27 := (((ScreenRows - 4) shr 1) + 1) + (ScreenRows mod 2);
    Val26 := ScreenCols - 1;
    while ((ReadCellChar(Val26, (EngFlag15 + Val27) - 1))<>32) and (Val26>0) do begin
      dec(Val26);
    end;
    if Val26>0 then begin
      ImpoFlag8 := 0;
      for Val24 := byte(Val26 + 1) to byte(ScreenCols - 1) do begin
        ImpoFlag8Text := ImpoFlag8Text+chr(ReadCellChar(Val24, (EngFlag15 + Val27) - 1));
      end;
      ProcessWindows(Val26 + 1, (EngFlag15 + Val27) - 1, ScreenCols - 1, (EngFlag15 + Val27) - 1, 32);
      MoveCursor(EngFlag14, EngFlag15);
      {$I+}write(output, #13#10+ImpoFlag8Text); {$I-}
      EngFlag14 := CursorCol;
      EngFlag15 := CursorRow;
    end;
  end;
  MoveCursor(EngFlag14, EngFlag15);
  Arg := TranFlag3Buffer[Arg];
  if UtilFlag24<>0 then begin
    if Arg=13 then begin
      writeln(UtilStream, chr(Arg));
      FidoNum3 := ioresult;
    end else begin
      write(UtilStream, chr(Arg));
      FidoNum3 := ioresult;
    end;
  end;
  case Arg of
    13: begin
      {$I+}writeln(output); {$I-}
      UpperTermEngDial(#13#10, 0);
    end;
    8: begin
      {$I+}write(output, #8' '#8); {$I-}
      SetTermEng8(8, 0);
    end;
    else begin
      {$I+}write(output, chr(Arg)); {$I-}
      SetTermEng8(Arg, 1);
    end;
  end;
  EngFlag14 := CursorCol;
  EngFlag15 := CursorRow;
  if SetuFlag28<>0 then begin
    RunMouseDrv15;
  end;
end;
{ Allow for the width of the current screen. }
procedure PositionTermEng4(Arg: byte);
var
  Val22: array[1..2] of byte;
  Val27: byte absolute Val22;
  Num8: word absolute Val22;
  Val28: array[1..2] of byte;
  Val29: byte absolute Val28;
  Num9: word absolute Val28;
begin
  if KeysFlag21=0 then begin
    if GetTermEmul=0 then begin
      Arg := TranFlag2Buffer[Arg];
      if UtilFlag25<>0 then begin
        Arg := Arg and 127;
      end;
      if (KeysFlag25<>0) and (Arg=13) then begin
        DispatchTermEmul8(13);
        DispatchTermEmul8(10);
      end;
    end;
    if EngFlag28<>0 then begin
      {$I+}write(PhonStream, chr(Arg)); {$I-}
      inc(EngTotal3, 1);
    end;
    if (UtilFlag24<>0) and (SetuFlag55<>0) then begin
      write(UtilStream, chr(Arg));
      FidoNum3 := ioresult;
    end;
    if IemsFlag4<7 then begin
      DispatchTermEmul8(Arg);
    end else begin
      if IemsFlag4<>12 then begin
        EmulAddrView(Arg);
      end else begin
        DispatchTermEmul4(Arg);
      end;
    end;
  end else begin
    RunMouseDrv16;
    SetWindow(1, 2, ScreenCols, (((ScreenRows - 4) shr 1) - 1) + (ScreenRows mod 2));
    UserFlag50 := TranFlag14;
    if (SetuFlag53<>0) and (EngFlag12=ScreenCols) and (Arg<>8) then begin
      Num9 := ScreenCols - 1;
      while (ReadCellChar(Val29, EngFlag13 + 1)<>32) and (Num9>0) do begin
        dec(Num9);
      end;
      if Num9>0 then begin
        ImpoFlag8 := 0;
        for Num8 := Num9 + 1 to word(ScreenCols) - 1 do begin
          ImpoFlag8Text := ImpoFlag8Text+chr(ReadCellChar(Val27, EngFlag13 + 1));
        end;
        ProcessWindows(Num9 + 1, EngFlag13 + 1, ScreenCols - 1, EngFlag13 + 1, 32);
        MoveCursor(EngFlag12, EngFlag13);
        {$I+}write(output, #13#10+ImpoFlag8Text); {$I-}
        EngFlag12 := CursorCol;
        EngFlag13 := CursorRow;
      end;
    end;
    MoveCursor(EngFlag12, EngFlag13);
    Arg := TranFlag2Buffer[Arg];
    if UtilFlag24<>0 then begin
      write(UtilStream, chr(Arg));
      FidoNum3 := ioresult;
    end;
    if Arg=8 then begin
      {$I+}write(output, #8' '#8); {$I-}
    end else begin
      {$I+}write(output, chr(Arg)); {$I-}
    end;
    EngFlag12 := CursorCol;
    EngFlag13 := CursorRow;
    if SetuFlag28<>0 then begin
      RunMouseDrv15;
    end;
  end;
end;
{ Fold the text to upper case. }
procedure UpperTermEngDial(Arg: string; Arg2: byte);
var
  Val30: byte;
  Val31: byte absolute Val30;
  Val32: byte;
  Val33: byte absolute Val32;
  Val34: byte;
  Val35: byte absolute Val34;
begin
  Val35 := TOctetView5(Arg).v;
  if Val35<>0 then begin
    if (TOctetView6(Arg).v)=64 then begin
      Val33 := pos('@DIAL', UpperString(Arg));
      if Val33<>0 then begin
        if KeysFlag13<>0 then begin
          if FidoFlag27=0 then begin
            PhoneIOReadBlockPhonebook;
          end;
          if FidoFlag27<>0 then begin
            UpperPhoneBk(copy(Arg, 6, 249));
            PhoneBkUpdate2(1);
          end;
        end;
        Val35 := 0;
      end;
    end;
    if Arg2<>0 then begin
      for Val31 := 1 to Val35 do begin
        TOctetView4(Arg).v[Val31] := TranFlag3Buffer[TOctetView4(Arg).v[Val31]];
      end;
    end;
    Val31 := 1;
    while Val31<=Val35 do begin
      if not ((TOctetView4(Arg).v[Val31]) in [60, 62, 94, 124, 126]) then begin
        UIAddr2View(EngTotal, TOctetView4(Arg).v[Val31]);
        if EngFlag33<>0 then begin
          PositionTermEng4(TOctetView4(Arg).v[Val31]);
        end;
      end else begin
        if (TOctetView4(Arg).v[Val31])=126 then begin
          WaitTicks(50);
        end else begin
          if (TOctetView4(Arg).v[Val31])=124 then begin
            if (Val31=Val35) or ((TOctetView4(Arg).v[Val31 + 1])<>124) then begin
              UIAddr2View(EngTotal, 13);
              if EngFlag33<>0 then begin
                PositionTermEng4(13);
              end;
            end else begin
              UIAddr2View(EngTotal, 124);
              if EngFlag33<>0 then begin
                PositionTermEng4(124);
              end;
              inc(Val31);
            end;
          end else begin
            if Val31<Val35 then begin
              case TOctetView4(Arg).v[Val31] of
                60: begin
                  if (TOctetView4(Arg).v[Val31 + 1])=60 then begin
                    SetDTR(EngTotalPtr, 0);
                    inc(Val31);
                  end else begin
                    UIAddr2View(EngTotal, TOctetView4(Arg).v[Val31]);
                    if EngFlag33<>0 then begin
                      PositionTermEng4(TOctetView4(Arg).v[Val31]);
                    end;
                  end;
                end;
                62: begin
                  if (TOctetView4(Arg).v[Val31 + 1])=62 then begin
                    SetDTR(EngTotalPtr, 1);
                    inc(Val31);
                  end else begin
                    UIAddr2View(EngTotal, TOctetView4(Arg).v[Val31]);
                    if EngFlag33<>0 then begin
                      PositionTermEng4(TOctetView4(Arg).v[Val31]);
                    end;
                  end;
                end;
                94: begin
                  if (TOctetView4(Arg).v[Val31 + 1])<>94 then begin
                    UIAddr2View(EngTotal, (TOctetView4(Arg).v[Val31 + 1]) - 64);
                    if EngFlag33<>0 then begin
                      PositionTermEng4((TOctetView4(Arg).v[Val31 + 1]) - 64);
                    end;
                    inc(Val31);
                  end else begin
                    UIAddr2View(EngTotal, 94);
                    if EngFlag33<>0 then begin
                      PositionTermEng4(94);
                    end;
                    inc(Val31);
                  end;
                end;
              end;
            end else begin
              UIAddr2View(EngTotal, TOctetView4(Arg).v[Val31]);
              if EngFlag33<>0 then begin
                PositionTermEng4(TOctetView4(Arg).v[Val31]);
              end;
            end;
          end;
        end;
      end;
      inc(Val31);
      if ModeFlag7>0 then begin
        WaitTicks(ModeFlag7);
      end else begin
        WaitMillis(3);
      end;
    end;
  end;
end;
{ Set the terminal state. }
procedure SetTermEng8(Arg: word; Arg2: byte);
begin
  if (KeysFlag20<>0) and (Arg>=255) and (Arg<=65280) and ((TFieldRec(Arg).v)=0) then begin
    UIAddr2View(EngTotal, 0);
    UIAddr2View(EngTotal, TOctetView8(Arg).v);
  end else begin
    if (Arg2<>0) and (KeysFlag20=0) then begin
      ImpoFlag6 := TranFlag3Buffer[TFieldRec(Arg).v];
    end else begin
      ImpoFlag6 := TFieldRec(Arg).v;
    end;
    UIAddr2View(EngTotal, ImpoFlag6);
  end;
end;
{ Initialise the work area. }
procedure TermEngClearBuffer;
begin
  fillchar(KeysFlag10, 256, 0);
  KeysFlag10 := 255;
  FlushInBuffer(EngTotal);
end;
{ Call the terminal state. }
procedure RunTermEng5(Arg: string);
begin
  WaitTicks(25);
  if (SetuFlag29<>0) and (IemsFlag4<>12) then begin
    UpperTermEngDial(Arg, 0);
  end;
end;
{ Return the terminal state. }
function GetTermEng4(Arg: longint): longint;
begin
  GetTermEng4 := 0;
  if Arg<>0 then begin
    if CostNum=0 then begin
      GetTermEng4 := (((DialTotal4 * 100) div 60) * Arg) div 100;
    end else begin
      if DialTotal4<>0 then begin
        GetTermEng4 := CostNum * (Arg div DialTotal4);
      end;
    end;
  end;
end;
{ Allow for the width of the current screen. }
procedure DrawTermEng(Arg: byte; Arg2: byte);
begin
  UserFlag50 := TranFlag6;
  ImpoFlag8Text := ' F1ú     F2ú     F3ú     F4ú     F5ú     F6ú     F7ú     F8ú     F9ú     F0ú    ';
  for CallNum := 1 to 10 do begin
    EmsiFlag6Word := Slot138[CallNum].v;
    delete(ImpoFlag8Text, ((CallNum - 1) * 8) + 5, EmsiFlag6Word);
    insert(copy(SetuFlag13Buffer[CallNum], 1, EmsiFlag6Word), ImpoFlag8Text, ((CallNum - 1) * 8) + 5);
  end;
  WriteAt(Arg, Arg2, ImpoFlag8Text);
  if Arg=0 then begin
    for CallNum := 1 to 10 do begin
      ColourRect((((CallNum - 1) * 8) + 2) - 1, Arg2, (((CallNum - 1) * 8) + 3) - 1, Arg2, TranFlag7);
    end;
  end else begin
    for CallNum := 1 to 10 do begin
      ColourRect((((CallNum - 1) * 8) + 2) + ((word(ScreenCols) - 80) shr 1), Arg2, (((CallNum - 1) * 8) + 3) + ((word(
ScreenCols) - 80) shr 1), Arg2, TranFlag7);
    end;
  end;
end;
{ Call the terminal state. }
function RunTermEng6(var Arg; var Arg2): byte;
var Val36: byte; Val23: byte; Val24: byte absolute Val23; Val28: byte; Val29: byte absolute Val28; Buf213: array[1..2] of
byte; Val37: byte absolute Buf213; Val38: byte; Val39: byte absolute Val38; Val40: byte; Temp4: TStr5 absolute Val40;
  Buf214: array[1..16] of byte; Temp5: TStr15 absolute Buf214; Buf215: array[1..4] of byte; Temp6: TStr3 absolute Buf215;
  Val41: byte; Val42: byte absolute Val41; Val43: byte; Buf216: array[1..6] of byte; Val44: byte; Val45: byte absolute
  Val44;
  Val46: byte; Val47: byte absolute Val46; Val48: byte; Val49: byte absolute Val48; Val50: byte; Val51: byte absolute
Val50; Val52: byte; Val53: byte absolute Val52; Val54: byte; Val55: byte absolute Val54; Val56: byte; Val57: byte
absolute Val56; Buf217: byte; Val58: byte absolute Buf217; Buf218: array[1..2] of byte; Val59: byte absolute Buf218;
  Val60: byte; Val61: byte absolute Val60; Val62: byte; Val63: byte absolute Val62; Val64: byte; Val65: byte absolute
Val64; Val66: byte; Val67: byte; Val68: byte absolute Val67; Val69: byte; Val70: byte absolute Val69; Buf219: array[1..2]
  of
byte; Val71: byte absolute Buf219; Val72: byte; Val73: byte absolute Val72; Val74: byte; Val75: byte absolute Val74;
  Val76: byte; Val77: byte absolute Val76; Val78: byte; Val79: byte absolute Val78; Val80: byte; Val81: byte absolute
Val80; Val82: byte; Temp7: TStr30 absolute Val82; Val83: byte; Val84: byte absolute Val83; Val85: byte; Val86: byte
absolute Val85; Buf220: array[1..4] of byte; Total10: longint absolute Buf220;
{$F-}
  { Save the screen for the dialogue. }
  procedure ShowTermEngHelp;
  begin
    WindFlag29 := Slot131[WindFlag14].v;
    WindFlag30 := Slot132[WindFlag14].v;
    StarFlag29Word := Slot134[WindFlag14].v;
    WindFlag34Word := Slot135[WindFlag14].v;
    MoveCursor(Slot129[WindFlag14].v, Slot130[WindFlag14].v);
    UserFlag50 := Slot133[WindFlag14].v;
  end;
{$F+}
begin
  DialFlag6 := 0;
  UtilTotal := (GetTermEng4(ElapsedSecs(1))) + DialTotal2;
  Val86 := (ScreenCols - 80) shr 1;
  if (EngFlag30<>0) and (GetWinPick2<>0) and (UIAddr3View(EngTotal)=0) then begin
    FidoFlag25 := EngFlag6;
    EngFlag6 := 0;
    OpenWindow(1, ScreenRows, ScreenCols, ScreenRows, TranFlag6, TranFlag6, 0, 0, 0, '');
    UserFlag50 := TranFlag6;
    ImpoFlag8Text := ' '+EngArea2+'F1'+EngArea3+'ú< '+EngArea2+'F2'+EngArea3+'ú> '+EngArea2+'F3'+EngArea3+'úPause '+
EngArea2+'F4'+EngArea3+'úIEMSI '+EngArea2+'F5'+EngArea3+'úTag '+EngArea2+'F6'+EngArea3+'úTagMenu '+EngArea2+'F7'+
EngArea3+'úPoint '+EngArea2+'F8'+EngArea3+'úHost '+EngArea2+'F9'+EngArea3+'úHisto '+EngArea2+'F10'+EngArea3+'úCD';
    WindowsCopyText(Val86 + 1, 1, ImpoFlag8Text);
    ShowTermEngHelp;
    while (GetWinPick2<>0) and (KeyReady=0) and (UIAddr3View(EngTotal)=0) do begin
      RunTaskEnv2;
    end;
    CloseWindow;
    EngFlag6 := FidoFlag25;
    EngFlag11 := 0;
  end else begin
    if (EngFlag31<>0) and (GetWinPick4<>0) and (GetWinPick3<>0) and (UIAddr3View(EngTotal)=0) then begin
      EngFlag := 1;
      FidoFlag25 := EngFlag6;
      EngFlag6 := 0;
      OpenWindow(1, ScreenRows, ScreenCols, ScreenRows, TranFlag6, TranFlag6, 0, 0, 0, '');
      DrawTermEng(Val86 + 1, 1);
      ShowTermEngHelp;
      while (GetWinPick4<>0) and (GetWinPick3<>0) and (KeyReady=0) and (UIAddr3View(EngTotal)=0) do begin
        RunTaskEnv2;
      end;
      if UIAddr3View(EngTotal)<>0 then begin
        EngFlag := 0;
      end;
      CloseWindow;
      EngFlag6 := FidoFlag25;
      EngFlag11 := 0;
    end else begin
      if (EngFlag29<>0) and (EngFlag=0) and (GetWinPick3<>0) and (GetWinPick4=0) and (UIAddr3View(EngTotal)=0) then begin
        EngFlag := 1;
        FidoFlag25 := EngFlag6;
        EngFlag6 := 0;
        OpenWindow(1, ScreenRows, ScreenCols, ScreenRows, TranFlag6, TranFlag6, 0, 0, 0, '');
        UserFlag50 := TranFlag6;
        ImpoFlag8Text := ' F1ú     F2ú     F3ú     F4ú     F5ú     F6ú     F7ú     F8ú     F9ú     F0ú    ';
        for Val84 := 1 to 10 do begin
          EmsiFlag6Word := Slot136[Val84].v;
          if EmsiFlag6Word>4 then begin
            EmsiFlag6Word := 4;
          end;
          delete(ImpoFlag8Text, ((Val84 - 1) * 8) + 5, EmsiFlag6Word);
          insert(copy(EntrBuf3Buffer[Val84], 1, EmsiFlag6Word), ImpoFlag8Text, ((Val84 - 1) * 8) + 5);
        end;
        WriteAt(Val86 + 1, 1, ImpoFlag8Text);
        for Val84 := 1 to 10 do begin
          ColourRect((Val86 + ((Val84 - 1) * 8)) + 2, 1, (Val86 + ((Val84 - 1) * 8)) + 3, 1, TranFlag7);
        end;
        ShowTermEngHelp;
        while (GetWinPick3<>0) and (GetWinPick4=0) and (KeyReady=0) and (UIAddr3View(EngTotal)=0) do begin
          RunTaskEnv2;
        end;
        if UIAddr3View(EngTotal)<>0 then begin
          EngFlag := 0;
        end;
        CloseWindow;
        EngFlag6 := FidoFlag25;
        EngFlag11 := 0;
      end;
    end;
  end;
  if (GetWinPick4=0) and (GetWinPick3<>0) then begin
    EngFlag := 1;
  end else begin
    EngFlag := 0;
  end;
  if KeysFlag24<>0 then begin
    if EngFlag28<>0 then begin
      EngArea := PadRight(' ESC to stop  Received'+NumberField(EngTotal3, 7)+' bytes in '+ExtPArea2, ScreenCols);
    end else begin
      if KeysFlag7=0 then begin
        if KeysFlag20<>0 then begin
          Temp7 := ' Doorway (Scroll-Lock) ';
        end else begin
          case KeysFlag11 of
            1: begin
              Temp7 := ' Alt-Z Help '+chr(DialFlag4)+' Terminate';
            end;
            2: begin
              Temp7 := 'dsrdtr cd sdrd ctsrtsri';
              if CheckDSR(EngTotal)<>0 then begin
                Val81 := 68;
                Val79 := 83;
                Val77 := 82;
              end;
              EngAddr11View(EngTotal, @EngFlag18, @EngFlag19);
              if EngFlag18<>0 then begin
                Val75 := 68;
                Val73 := 84;
                Val71 := 82;
              end;
              FidoFlag25 := DialFlag7;
              DialFlag7 := 0;
              if GetApCom3(EngTotal)<>0 then begin
                Val70 := 67;
                Val68 := 68;
              end;
              DialFlag7 := FidoFlag25;
              if EngFlag16<>0 then begin
                Val65 := 83;
                Val63 := 68;
              end;
              if EngFlag17<>0 then begin
                Val61 := 82;
                Val59 := 68;
              end;
              if CheckDeltaRI(EngTotal)<>0 then begin
                Val47 := 82;
                Val45 := 73;
              end;
              if CheckCTS(EngTotal)<>0 then begin
                Val58 := 67;
                Val57 := 84;
                Val55 := 83;
              end;
              if EngFlag19<>0 then begin
                Val53 := 82;
                Val51 := 84;
                Val49 := 83;
              end;
            end;
            3: begin
              if KeysPosn>0 then begin
                Temp7 := ' '+copy(PText255At2(DialTotalBuffer[KeysPosn])^.v, 1, ScreenCols - 58);
              end else begin
                Temp7 := ' Manual mode';
              end;
            end;
            4: begin
              Temp7 := ' '+HostFlag26Buffer[XferFlag22];
            end;
          end;
        end;
        Temp4 := '     ';
        if EngFlag32<>0 then begin
          Val39 := 76;
        end;
        if UtilFlag24<>0 then begin
          Val37 := 67;
        end;
        if EngFlag23<>0 then begin
          Val29 := 13;
        end;
        if KeysFlag2<>0 then begin
          Val24 := 14;
        end;
        case KeysFlag12 of
          1: begin
            Temp5 := 'Time '+MenuFmtReadTime3;
          end;
          2: begin
            if KeysFlag18<>0 then begin
              Temp5 := ' Online '+copy(GetMenuFmt(1), 4, 5);
            end else begin
              Temp5 := ' Offline';
            end;
          end;
          3: begin
            Temp5 := PadRight(CallArea, 5)+StrUtilDeleteText4(UtilTotal);
          end;
          4: begin
            if KeysFlag18<>0 then begin
              Temp5 := ' Online '+copy(GetMenuFmt(1), 1, 5);
            end else begin
              Temp5 := ' Offline';
            end;
          end;
          5: begin
            Temp5 := PadRight(HostArea5, 5)+StrUtilDeleteText4((UtilTotal * HostTotal3) div 1000);
          end;
          6: begin
            Temp5 := ' x='+NumberField(CursorCol, 3)+'  y='+NumberField(CursorRow, 3);
          end;
        end;
        if EngFlag33<>0 then begin
          Temp6 := 'HX';
        end else begin
          Temp6 := 'FX';
        end;
        if EmsiFlag8>0 then begin
          Val42 := 65;
        end else begin
          Val42 := 32;
        end;
        if SetuFlag61<>0 then begin
          Total10 := DialTotal6;
        end else begin
          Total10 := ConfTotal5;
        end;
        EngArea := PadRight(PadRight(Temp7, CentreCol - 16)+chr(DialFlag4)+' COM'+LongStr(ConfFlag36)+':'+
NumberField(Total10, 6)+'ú'+LongStr(ConfFlag37)+chr(ConfFlag39)+LongStr(ConfFlag38)+' '+Temp6+chr(Val42)+chr(DialFlag4)+
' '+PadRight(copy(DialogsGet2(IemsFlag4), 1, 12), 12)+chr(DialFlag4)+Temp4+RepeatChar(32, Val86)+chr(DialFlag4)+Temp5,
ScreenCols);
      end else begin
        EngArea := PadRight(RepeatChar(32, (ScreenCols - 80) shr 1)+EngBufBuffer[KeysFlag7], ScreenCols);
      end;
    end;
    if EngArea<>EngFlag11View then begin
      EngFlag11View := EngArea;
      SetWindows3;
      UserFlag50 := TranFlag6;
      WindFlag24 := 0;
      FidoFlag25 := MousFlag5;
      RunMouseDrv16;
      WriteAt(1, ScreenRows, EngArea);
      if (EngFlag28=0) and (KeysFlag7=0) then begin
        if EmsiFlag8>0 then begin
          PutCellAttr(Val86 + 45, ScreenRows, TranFlag7 or 128);
        end;
        if KeysFlag11=2 then begin
          if EngFlag16<>0 then begin
            EngFlag16 := 0;
          end;
          if EngFlag17<>0 then begin
            EngFlag17 := 0;
          end;
        end;
        if GetSoundQ<>0 then begin
          PutCellAttr(Val86 + 65, ScreenRows, TranFlag7);
        end;
        if (EngFlag10<>0) or (EngFlag37<>0) or (EngFlag38<>0) then begin
          ColourRect(ScreenCols - 13, ScreenRows, ScreenCols, ScreenRows, TranFlag7 or 128);
        end;
      end;
      WindFlag24 := 1;
      PositionWindows;
      if FidoFlag25<>0 then begin
        RunMouseDrv15;
      end;
      SetMousePos(MouseCol, MouseRow);
    end;
  end;
  DialFlag6 := byte(HostFlag18<>0);
end;
{ Extract the required part of the string. }
procedure TermEngCopyText(Arg: TStr12; var Arg2);
begin
  Arg := TrimChars(Arg, [58]);
  word(Arg2) := ((LeadingNumber(copy(Arg, 1, 2))) * 60) + (LeadingNumber(copy(Arg, 3, 2)));
  if word(Arg2)>1440 then begin
    word(Arg2) := 1440;
  end;
end;
{ Return the terminal state. }
function GetTermEngUpload: byte;
var
  Val22: byte;
  Val27: byte absolute Val22;
  Arg8: array[1..4] of byte;
begin
  GetTermEngUpload := 1;
  Val27 := 0;
  case KeyIFlagWord of
    14122: begin
      Val27 := 1;
    end;
    18989: begin
      Val27 := 2;
    end;
    20011: begin
      Val27 := 3;
    end;
    21292: begin
      Val27 := 4;
    end;
    57391: begin
      Val27 := 5;
    end;
    57357: begin
      if KeysFlag21=0 then begin
        Val27 := 6;
      end else begin
        GetTermEngUpload := 0;
      end;
    end;
    3852: begin
      Val27 := 7;
    end;
    3840: begin
      Val27 := 8;
    end;
    20992: begin
      Val27 := 9;
    end;
    21248: begin
      Val27 := 10;
    end;
    3592: begin
      if KeysFlag21=0 then begin
        Val27 := 11;
      end else begin
        GetTermEngUpload := 0;
      end;
    end;
    30464: begin
      Val27 := 12;
    end;
    29952: begin
      Val27 := 13;
    end;
    33792: begin
      Val27 := 14;
    end;
    30208: begin
      Val27 := 15;
    end;
    3711: begin
      Val27 := 16;
    end;
    21040: begin
      Val27 := 29;
    end;
    20273: begin
      Val27 := 30;
    end;
    20530: begin
      Val27 := 31;
    end;
    20787: begin
      Val27 := 32;
    end;
    19252: begin
      Val27 := 33;
    end;
    19509: begin
      Val27 := 34;
    end;
    19766: begin
      Val27 := 35;
    end;
    18231: begin
      Val27 := 36;
    end;
    18488: begin
      Val27 := 37;
    end;
    18745: begin
      Val27 := 38;
    end;
    18656: begin
      Val27 := 51;
    end;
    20704: begin
      Val27 := 52;
    end;
    19424: begin
      Val27 := 53;
    end;
    19936: begin
      Val27 := 54;
    end;
    21216: begin
      Val27 := 55;
    end;
    21472: begin
      Val27 := 56;
    end;
    18400: begin
      Val27 := 57;
    end;
    20448: begin
      Val27 := 58;
    end;
    18688, 18912: begin
      if EngFlag20<>0 then begin
        Val27 := 59;
      end else begin
        RunExtProto;
        GetTermEngUpload := 0;
        Val27 := 0;
      end;
    end;
    20736, 20960: begin
      if EngFlag21<>0 then begin
        Val27 := 60;
      end else begin
        ExtProtoAssignFileDownload;
        GetTermEngUpload := 0;
        Val27 := 0;
      end;
    end;
    18432: begin
      Val27 := 61;
    end;
    20480: begin
      Val27 := 62;
    end;
    19200: begin
      Val27 := 63;
    end;
    19712: begin
      Val27 := 64;
    end;
    18176: begin
      Val27 := 65;
    end;
    20224: begin
      Val27 := 66;
    end;
    7181: begin
      if KeysFlag21=0 then begin
        Val27 := 67;
      end else begin
        GetTermEngUpload := 0;
      end;
    end;
    else begin
      GetTermEngUpload := 0;
    end;
  end;
  if Val27<>0 then begin
    if ((Val27=59) and (EngFlag20=0)) or (EntrBufBuffer[Val27]='@UPLOAD') then begin
      RunExtProto;
    end else begin
      if ((Val27=60) and (EngFlag21=0)) or (EntrBufBuffer[Val27]='@DOWNLOAD') then begin
        ExtProtoAssignFileDownload;
      end else begin
        KeysFlag13 := 1;
        UpperTermEngDial(EntrBufBuffer[Val27], 0);
        KeysFlag13 := 0;
      end;
    end;
    LastKey := 0;
  end;
end;
{ Set the terminal state. }
procedure SetTermEng9(Arg: byte);
begin
  XferFlag22 := Arg;
  with TFields(PhonFlag16Buffer[Arg]) do begin
    EngFlag40 := Val;
    ConfFlag36 := Val2;
    ConfTotal5 := Total8;
    DialFlag23 := Val3;
    DialTotal6 := Total8;
    ConfFlag37 := Val4;
    ConfFlag39 := Val5;
    ConfFlag38 := Val6;
    EngNum6 := Num6;
    FidoNum7 := Num7;
    FaxDFlag2 := Val7;
    FaxDFlag3 := Val8;
    FaxDFlag4 := Val9;
    EngFlag41 := Val10;
    EngFlag42 := Val11;
    ComFlag := Val12;
    UIFlag36 := Val13;
    DialFlag22 := Val14;
  end;
end;
{ Call the terminal state. }
procedure RunTermEng7;
begin
  if EngTotal=0 then begin
    exit;
  end;
  if (EngFlag42=0) and (EngFlag40=1) and ((ClassifyUart(GetBaseAddr(EngTotalPtr), 0))=4) then begin
    SetFifoBuffering(GetBaseAddr(EngTotalPtr), byte(EngFlag41<>0), 0);
  end;
  IrqPAddr2View(@EngTotalValue);
end;
{ Return the terminal state. }
function GetTermEng5(Arg: byte): byte;
begin
  case Arg of
    79: begin
      GetTermEng5 := 1;
    end;
    69: begin
      GetTermEng5 := 2;
    end;
    77: begin
      GetTermEng5 := 3;
    end;
    83: begin
      GetTermEng5 := 4;
    end;
    else begin
      GetTermEng5 := 0;
    end;
  end;
end;
{ Report term eng address. }
procedure ReportTermEngAddress(Arg: byte);
var
  Buf213: array[1..6] of byte;
  Num10: word absolute Buf213;
  Val38: byte;
  Val39: byte absolute Val38;
  Val40: byte;
  Val87: byte absolute Val40;
  Buf221: array[1..4] of byte;
  Total11: longint absolute Buf221;
begin
  Total11 := ConfTotal5;
  Val87 := GetTermEng5(ConfFlag39);
  if EngTotal=0 then begin
    case EngFlag40 of
      0: begin
        SetApPort23;
        exit;
      end;
      1: begin
        ActivateApUart;
        Num10 := EngNum3;
      end;
      2: begin
        SetApInt143;
        Num10 := EngNum3;
      end;
      3: begin
        if Total11>38400 then begin
          Total11 := 38400;
        end;
        SetApFossil10;
        Num10 := (EngNum3 or EngNum2) or 128;
      end;
      4: begin
        SetApDigi145;
        Num10 := EngNum3 or EngNum;
      end;
    end;
    Num10 := Num10 and 65503;
    if Slot137[XferFlag22].v=0 then begin
      Num10 := Num10 and 65519;
    end;
    Val39 := ConfFlag36 - 1;
    IrqPAddrView(@EngTotalValue, Val39, Total11, Val87, ConfFlag37, ConfFlag38, EngNum6, FidoNum7 + 100, Num10);
    if PortResult=0 then begin
      RunApCom(EngTotal);
      if FaxDFlag2<>0 then begin
        SWFlowEnable(EngTotal, (EngNum6 div 4) * 3, EngNum6 div 4);
      end;
      RunApCom2(EngTotal);
      if FaxDFlag3<>0 then begin
        HWFlowEnable(EngTotal, (EngNum6 div 10) * 9, EngNum6 div 10, 10);
      end else begin
        if FaxDFlag4<>0 then begin
          HWFlowEnable(EngTotal, (EngNum6 div 10) * 9, EngNum6 div 10, 5);
        end else begin
          if (FaxDFlag3<>0) and (FaxDFlag4<>0) then begin
            HWFlowEnable(EngTotal, (EngNum6 div 10) * 9, EngNum6 div 10, 15);
          end;
        end;
      end;
      SetDTR(EngTotalPtr, 1);
      SetRTS(EngTotalPtr, 1);
      FaxRAddr2View(EngTotal, 1, 1);
      if (EngFlag40=1) and ((ClassifyUart(GetBaseAddr(EngTotalPtr), 0))=4) then begin
        SetFifoBuffering(GetBaseAddr(EngTotalPtr), byte(EngFlag41<>0), EngFlag41);
      end;
    end else begin
      if (EngFlag40=1) and ((ClassifyUart(GetBaseAddr(EngTotalPtr), 0))=0) then begin
        if Arg<>0 then begin
          ShowErrorMessage('No serial chip found at address: $'+HexWord(GetBaseAddr(EngTotalPtr)), 1);
        end;
      end else begin
        if Arg<>0 then begin
          ShowErrorMessage('Could not open port ('+HexWord(PortResult)+') '+RunApMisc(PortResult), 1);
        end;
      end;
      SetApPort23;
      EngTotal := 0;
    end;
  end else begin
    EngAddr10View(EngTotal, ConfTotal5, Val87, ConfFlag37, ConfFlag38);
  end;
end;
{ Call the terminal state. }
procedure RunTermEng8;
begin
  if (EngNum5>0) and (EngNum5<ElapsedSecs(6)) then begin
    RunTermUI7(1);
  end;
end;
{ Confirm Are you sure you want to Terminate. }
procedure ConfirmTermEng;
begin
  LastKey := 65535;
  if SetuFlag31<>0 then begin
    if ConfirmChoice('Are you sure you want to Terminate', 0, 1)<>0 then begin
      LastKey := 65535;
    end else begin
      LastKey := 0;
    end;
  end;
end;
{ Fold the text to upper case. }
function UpperTermEng: byte;
begin
  ImpoFlag8 := 0;
  CallNum := pos(TermUtilFindText(ModeArea9), KeysFlag10Text);
  if CallNum=0 then begin
    CallNum := pos('RING ', UpperString(KeysFlag10Text));
    if CallNum<>0 then begin
      ImpoFlag8Text := copy(KeysFlag10Text, CallNum + 5, 255);
      SetuNum4 := pos(#13, ImpoFlag8Text);
      if (SetuNum4=0) or (not (ImpoFlag9 in [48..57])) then begin
        CallNum := 0;
      end else begin
        ImpoFlag8Text := copy(ImpoFlag8Text, 1, SetuNum4 - 1);
      end;
    end;
  end;
  UpperTermEng := byte(CallNum<>0);
end;
{ Mark the start of the interval. }
function TimeTermEng(var Arg; var Arg2): byte;
var
  Arg8: array[1..2] of byte;
begin
  TimeTermEng := 0;
  StartClock(6);
  while (UIAddr3View(EngTotal)<>0) and (ElapsedSecs(6)<1) do begin
    MoveCursor(byte(Arg), byte(Arg2));
    if KeyReady=0 then begin
      StartClock(6);
    end;
    if TermEngCopyData(HostFlag39)<>0 then begin
      {$I+}write(output, chr(HostFlag39)); {$I-}
    end;
    byte(Arg) := CursorCol;
    byte(Arg2) := CursorRow;
  end;
  RunTermEng6(DialFlag17, DialFlag18);
end;
{ Start the directory search. }
function TermEngFindFile: byte;
var
  Buf222: array[1..21] of byte;
  Total12: longint absolute Buf222;
  Buf217: array[1..22] of byte;
  Temp8: TByteArray43 absolute Buf217;
begin
  TermEngFindFile := 0;
  if SetuArea6Value=0 then begin
    exit;
  end;
  findfirst(ExpandEnv(SetuArea5+SetuArea6), 32, SearchRec(Temp8));
  if DosStatus<>0 then begin
    exit;
  end;
  if StarTotal2<>Total12 then begin
    TermEngFindFile := 1;
  end;
end;
begin
  SetTermEng5;
  EngAddr := @RunTermEng5;
  EngFlag2 := 0;
end.
