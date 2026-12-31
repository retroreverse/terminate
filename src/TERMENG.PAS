{ Terminal session, scroll-back and keyboard input. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit TermEng;
interface
uses Imports;
function TermEngGetTermEng9(var Arg10): boolean;
procedure TermEngWriteWrite5;
procedure UpdateScroll;
procedure RunTermEng3(Arg10: string);
procedure SetTermEng(Arg10: byte);
procedure PositionTermEng(Arg12: char; Arg10: byte);
procedure TermEngClearTermEng2;
procedure TermEngUpdateTermEng26(Arg16: char; Arg11: byte; Arg12: char; Arg10: char);
procedure SetTermEng2(Arg13: byte; Arg14: char; Arg15: byte; Arg16: char; Arg11: byte; Arg12: byte; Arg10: byte);
procedure SetTermEng3(Arg14: char; Arg15: byte; var Arg11; var Arg10);
procedure ProcessTermEng2(Arg15: char; Arg16: byte; Arg11: char; Arg12: byte; Arg10: byte);
procedure SetTermEng4(Arg14: char; Arg15: byte; Arg16: char; Arg11: byte; Arg12: byte; Arg10: byte);
procedure ProcessTermEng3(Arg10: word);
procedure DispatchTermEng(Arg10: byte);
procedure SetTermEng5;
procedure RunTermEng4;
procedure SetTermEng6;
procedure TermEngReadDate;
procedure TermEngUpdateTermEng27;
function PadTermEng(Arg10: longint): string;
procedure TermEngReadBlock3;
function GetTermEng3(Arg14: byte; Arg15: byte; Arg16: byte; var Arg12: openstring): word;
procedure PositionTermEng3(Arg10: char);
procedure TermEngWriteWrite6(Arg10: char);
procedure TermEngWriteWrite7(Arg10: char);
procedure TermEngWriteWrite8(Arg10: byte);
procedure TermEngWriteWrite9(Arg10: char);
procedure UpdateTermEng;
procedure TermEngWriteWrite10(Arg12: string; Arg10: byte);
procedure SetTermEng8(Arg12: word; Arg10: byte);
procedure TermEngClearBuffer;
procedure RunTermEng5(Arg10: string);
procedure TermEngSetWrite(Arg10: char);
function TermEngGetTermEng10(Arg10: pointer): longint;
procedure DrawTermEng(Arg12: byte; Arg10: byte);
function TermEngGetTermEng11(var Arg11; var Arg10): boolean;
procedure TermEngUpdateTermEng29(Arg11: TStr12; var Arg10);
procedure TermEngWriteSend(var Arg11; var Arg10);
function GetTermEngUpload: boolean;
procedure TermEngUpdateTermEng30(Arg10: char);
procedure RunTermEng7;
function GetTermEng5(Arg10: byte): byte;
procedure ReportTermEngAddress(Arg10: byte);
procedure UpdateTermEng2;
procedure RunTermEng8;
procedure ConfirmTermEng;
function UpperTermEng: boolean;
function GetTermEng2(Arg16: word; Arg11: word; Arg12: word; Arg10: word): byte;
function GetTermEng: boolean;
implementation

function TermEngGetTermEng9(var Arg10): boolean;

begin
  if CompArea4(EngArea8)<>0 then begin
    CompArea3(EngArea8, char(Arg10));
    move(FaxBlankLine, DgroArea160, 254);                             { Copy the data to the destination. }
    DgroArea161 := char(Arg10);
    TermEngGetTermEng9 := true;
  end else begin
    TermEngGetTermEng9 := false;
  end;
end;


procedure TermEngWriteWrite5;

begin
  { Check the keyboard input. }
  if (EngArea14<>0) and ((SetuArea70<>0) and (LastKey<256)) then begin
    if SetuArea71<>0 then begin
      write(ScrArea25, '['+LastKeyCh+','+VideHelpGetVideHelp3(ord(LastKeyCh))+']');
      NodeArea7 := ioresult;
    end else begin
      write(ScrArea25, LastKeyCh);
      NodeArea7 := ioresult;
    end;
  end;
  if not SessArea6 then begin
    EngArea37 := 1;
    SetTermEng8(LastKey, 1);
    if EngArea31 then begin
      EngArea47(ord(LastKeyCh));
    end;
  end else begin
    PositionTermEng3(LastKeyCh);
  end;
  if (ScriArea<>0) and (LastKey<>0) then begin                        { Check the keyboard input. }
    EngArea18 := EngArea18+LastKeyCh;
  end;
end;


procedure UpdateScroll;

begin
  if (EngArea13=0) and ((GetWinPick7 or (EmulArea4<>0)) and (UserArea37<>0)) then begin
    EngArea13 := 1;
    EmulArea4 := 1;
    if SessArea6 then begin
      TermScrUpdateAbort(0);
    end;
    DialArea18 := SessArea12;
    if (ScreenRows=#25) and SessArea12 then begin                     { Allow for the current screen height. }
      SessArea12 := false;
      DialogsUpdateDialogs18;
      SessArea12 := false;
    end;
    DgroArea195 := StarArea27;
    StarArea27 := chr(1);
    TermKeysUpdateTermKeys23(ord(StarArea27));
    EmulArea := 0;
    if SetuArea80<>0 then begin
      UpdateMouseDrv2;
    end;
    TermKeysUpdateTermKeys22;
    TermEngClearBuffer;
    SetTermEng(0);
    SetWinPick3(1);
    DgroArea128 := 1;
    TermKeysUpdateTermKeys20('Doorway mode is ON (Scroll Lock)', 9, 1);
    UpdateDeviDial(0);
  end;
  if (EngArea13<>0) and ((not GetWinPick7 or (EmulArea4=0)) and (UserArea37<>0)) then begin
    ReportDialogs;
  end;
end;


procedure RunTermEng3(Arg10: string);
var
  Value: TByteArray1;
  Temp: TStr30;
  Temp2: TByteArray1;
  Temp3: TStr80;
  Temp4: TStr80 absolute Temp3;
  Value2: byte absolute Temp;
  ArgView: byte absolute Arg10;

  procedure RunTermEng2(Arg21: string; Arg22: byte);
  var
    Value3: byte;
    ArgView2: TByteArray256 absolute Arg21;

    procedure TermEngAssignFileLog;
    var
      Value4: byte;

    begin
      StrUArea2 := longint(UserArea93);
      if UserArea93<>nil then begin
        for Value4 := 0 to 80 do begin
          mem[seg(Temp3): ofs(Temp3)+Value4] := mem[seg(Temp3): ofs(Temp3)+Value4] xor random(256);
        end;
      end;
      write(UserArea92, Temp4);                                       { Send the next part of the output. }
      NodeArea7 := ioresult;
    end;


  begin
    fillchar(Temp3, 81, 0);
    if length(Temp+Arg21)<=80 then begin
      Temp3 := Temp+Arg21;
      if Arg22<>0 then begin
        TermEngAssignFileLog;
      end else begin
        writeln(EngArea53, Temp3);                                    { Finish the output line. }
      end;
      NodeArea7 := ioresult;
    end else begin
      Value3 := 80-Value2;
      while (Value3>0) and (ArgView2[Value3]<>32) do begin
        dec(Value3);
      end;
      if Value3=0 then begin
        Value3 := 80-Value2;
      end;
      Temp3 := Temp+copy(Arg21, 1, Value3-1);                         { Extract the required part of the string. }
      if Arg22<>0 then begin
        TermEngAssignFileLog;
      end else begin
        writeln(EngArea53, Temp3);
      end;
      RunTermEng2(copy(Arg21, Value3+1, 255), Arg22);
      NodeArea7 := ioresult;
    end;
  end;


begin
  if (ArgView<>0) and (EngArea30 or (UserArea29<>0)) then begin
    if (KeysArea12=0) and EngArea30 then begin
      if GetStrUtil8([58, 92], DialArea48) then begin
        assign(EngArea53, ExpandEnv(DialArea48));                     { Associate the file with its DOS name. }
      end else begin
        assign(EngArea53, StarArea15+ExpandEnv(DialArea48));
      end;
      append(EngArea53);
      if ioresult<>0 then begin
        rewrite(EngArea53);
        if ioresult<>0 then begin
          TermKeysUpdateTermKeys19('Error writing to logfile, disabling log', 1);
          EngArea30 := false;
          exit;
        end;
        { Finish the output line. }
        writeln(EngArea53, #13#10+CentreText('Terminate log file', 40));
        writeln(EngArea53, RepeatChar(196, 80));
        NodeArea7 := ioresult;
      end;
      KeysArea12 := 1;
      writeln(EngArea53);
      NodeArea7 := ioresult;
    end;
    Temp := MenuFmtGetMenuFmt6+' '+MenuFmtReadTime3+' ';
    Arg10 := TrimRight(Arg10);
    if EngArea30 then begin
      RunTermEng2(Arg10, 0);
    end;
    if UserArea29<>0 then begin
      reset(UserArea92View2, 81);                                     { Open an existing file. }
      NodeArea7 := ioresult;
      if NodeArea7<>0 then begin
        rewrite(UserArea92View2, 81);
        NodeArea7 := ioresult;
        if NodeArea7=0 then begin
          RunTermEng2('Logfile for user: '+ImpoArea9, 1);
        end;
      end else begin
        seek(UserArea92View2, filesize(UserArea92View2));
      end;
      if NodeArea7=0 then begin
        RunTermEng2(Arg10, 1);
        close(UserArea92View2);                                       { Release the file handle. }
        NodeArea7 := ioresult;
      end;
    end;
  end;
end;


procedure SetTermEng(Arg10: byte);

begin
  if Arg10<>0 then begin
    EngArea27 := EngArea21;
    EngArea28 := EngArea22;
    EngArea29 := EngArea23;
  end else begin
    EngArea21 := EngArea27;
    EngArea22 := EngArea28;
    EngArea23 := EngArea29;
    EngArea27 := false;
    EngArea28 := false;
    EngArea29 := false;
  end;
end;


procedure PositionTermEng(Arg12: char; Arg10: byte);

begin
  inc(Arg12, FileArea17);
  if Arg12>ScreenCols then begin                                      { Allow for the width of the current screen. }
    Arg12 := ScreenCols;
  end;
  UpdateOpCrt5(ord(Arg12), Arg10);
end;


procedure TermEngClearTermEng2;
var
  Value5: TByteArray2;

begin
  if (EngArea14<>0) and (EngArea51=0) then begin
    PbFiArea2 := ScreenCols;                                          { Allow for the width of the current screen. }
    move(mem[seg(PCharArray2(ScrArea8)^[EngArea45]): ofs(PCharArray2(ScrArea8)^[word(FileArea17)+EngArea45])], mem[dseg:
  $17DB], ord(ScreenCols));
    writeln(ScrArea25, TrimRight(PbFiArea2Text));
    NodeArea7 := ioresult;
  end;
  inc(EngArea45, word(ord(ScreenCols)));
  if EngArea45-word(ord(ScreenCols))>=(SetuArea22-word(ord(ScreenCols)*4)) div ord(ScreenCols)*ord(ScreenCols) then begin
    EngArea45 := 0;
  end;
  fillchar(PCharArray2(ScrArea8)^[EngArea45Word], ord(ScreenCols)*4, 32);
  { Initialise the work area. }
  fillchar(PCharArray2(BaudRates)^[EngArea45Word], ord(ScreenCols)*4, ord(KeysArea11));
end;


procedure TermEngUpdateTermEng26(Arg16: char; Arg11: byte; Arg12: char; Arg10: char);

begin
  inc(Arg16, FileArea17);
  if Arg16>ScreenCols then begin
    Arg16 := ScreenCols;
  end;
  if StarArea26<>0 then begin
    if OpCrArea12 then begin
      WaitRetrace;
    end;
    { Access display memory directly. }
    memw[VideoSeg: WindowsGetWindows4(ord(Arg16), Arg11)] := ord(Arg10)+ord(Arg12) shl 8;
  end else begin
    UpdateOpCrt5(ord(Arg16), Arg11);
    asm
      mov ah,9
      mov al,byte ptr Arg10
      mov bh,0
      mov bl,byte ptr Arg12
      mov cx,1
      int $10
    end;
  end;
  if EngArea2<>Arg11 then begin
    TermEngClearTermEng2;
    EngArea2 := Arg11;
  end;
  PCharArray2(ScrArea8)^[word(ord(Arg16))+EngArea45-1] := Arg10;
  PCharArray2(BaudRates)^[word(ord(Arg16))+EngArea45-1] := Arg12;
end;


procedure SetTermEng2(Arg13: byte; Arg14: char; Arg15: byte; Arg16: char; Arg11: byte; Arg12: byte; Arg10: byte);

begin
  inc(Arg14, FileArea17);
  if Arg14>ScreenCols then begin                                      { Allow for the width of the current screen. }
    Arg14 := ScreenCols;
  end;
  inc(Arg16, FileArea17);
  if Arg16>ScreenCols then begin
    Arg16 := ScreenCols;
  end;
  DispatchWindows(Arg13, ord(Arg14), Arg15, ord(Arg16), Arg11, Arg12, Arg10);
  if Arg13=1 then begin
    TermEngClearTermEng2;
  end;
end;


procedure SetTermEng3(Arg14: char; Arg15: byte; var Arg11; var Arg10);

begin
  inc(Arg14, FileArea17);
  if Arg14>ScreenCols then begin                                      { Allow for the width of the current screen. }
    Arg14 := ScreenCols;
  end;
  IemsArea2 := memw[VideoSeg: WindowsGetWindows4(ord(Arg14), Arg15)];
  byte(Arg10) := IemsArea2Value;
  byte(Arg11) := DgroArea184;
end;


procedure ProcessTermEng2(Arg15: char; Arg16: byte; Arg11: char; Arg12: byte; Arg10: byte);
var
  Value6: byte;
  Value5: byte;
  Value7: TByteArray1;
  Temp5: byte;

begin
  inc(Arg15, FileArea17);
  if Arg15>ScreenCols then begin                                      { Allow for the width of the current screen. }
    Arg15 := ScreenCols;
  end;
  inc(Arg11, FileArea17);
  if Arg11>ScreenCols then begin
    Arg11 := ScreenCols;
  end;
  if Arg15>Arg11 then begin
    Arg15 := Arg11;
  end;
  if Arg16>Arg12 then begin
    Arg16 := Arg12;
  end;
  for Value6 := byte(Arg15) to byte(Arg11) do begin
    for Value5 := Arg16 to Arg12 do begin
      SetTermEng3(char(Value6), Value5, Value7, Temp5);
      TermEngUpdateTermEng26(char(Value6), Value5, char(Arg10), char(Temp5));
    end;
  end;
end;


procedure SetTermEng4(Arg14: char; Arg15: byte; Arg16: char; Arg11: byte; Arg12: byte; Arg10: byte);

begin
  inc(Arg14, FileArea17);
  if Arg14>ScreenCols then begin                                      { Allow for the width of the current screen. }
    Arg14 := ScreenCols;
  end;
  inc(Arg16, FileArea17);
  if Arg16>ScreenCols then begin
    Arg16 := ScreenCols;
  end;
  WindowsUpdateWindows43(Arg14, char(Arg15), Arg16, char(Arg11), char(Arg12), Arg10);
end;


procedure ProcessTermEng3(Arg10: word);

begin
  for Arg10 := Arg10 downto 1 do begin
    WaitTicks(10);
    if GetScreSave then begin
      Arg10 := 1;
    end;
  end;
end;


procedure DispatchTermEng(Arg10: byte);

begin
  case Arg10 of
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


procedure SetTermEng5;

begin
  EmulArea73 := longint(@ProcessTermEng3);
  EmulArea72 := longint(@ProcessTermEng2);
  EmulArea71 := longint(@SetTermEng3);
  EmulArea70 := longint(@SetTermEng4);
  EmulArea69 := longint(@SetTermEng2);
  EmulArea68 := longint(@PositionTermEng);
  EmulArea67 := longint(@TermEngUpdateTermEng26);
  EmulArea74 := longint(@DispatchTermEng);
end;


procedure RunTermEng4;

begin
  if not EngArea50 then begin
    exit;
  end;
  RunSoundQ3(800);
  ApTimerUpdateApTimer2(8);
  RunSoundQ3(250);
  ApTimerUpdateApTimer2(8);
  SoundQUpdateSoundQ20;
  ApTimerUpdateApTimer2(18);
end;


procedure SetTermEng6;

begin
  if (SetuArea30<>0) and (SetuArea31<>0) then begin
    CallArea4 := SetuArea30;
    SetuArea12 := SetuArea31;
    if CallArea4>SetuArea12 then begin
      SetuArea12 := SetuArea12+1440;
    end;
    PbFiArea := MenuFmtGetMenuFmt7;
    if PbFiArea<CallArea4 then begin
      PbFiArea := PbFiArea+1440;
    end;
    if (PbFiArea>SetuArea12) or (PbFiArea<CallArea4) then begin
      DialArea := false;
      EngArea4 := false;
      EngArea50 := false;
      StarArea2 := 0;
    end else begin
      DialArea := CnstArea146View[ord(StarArea27)].a;
      EngArea4 := HostArea14;
      EngArea50 := true;
      StarArea2 := 1;
      if DialArea then begin
        StarArea2 := StarArea2 or 2;
      end;
    end;
  end;
end;


procedure TermEngReadDate;

begin
  GetDate(CallArea2, CallArea3, StarArea25, PhonArea);                { Read the system date. }
  UserArea94 := CallArea2;
  PbFiArea20 := CallArea3;
  PbFiArea21 := StarArea25;
  KeysArea25 := DateToDays(UserArea94View4);
  if KeysArea25<>StarArea38 then begin
    EngArea52 := 0;
  end;
  SetTermEng6;
  if (DialArea14>0) and ((EngArea16=0) and ((KeysArea26>DialArea14) and DialArea25)) then begin
    for CallArea4 := 1 to 3 do begin
      TermKeysUpdateTransfer(3);
    end;
    if ConfirmChoice('Max costs has been exceeded, do you want to hang up', 0, 0) then begin
      ReportDialogsCarrier2(0);
    end;
    EngArea16 := 1;
  end;
  if (HostArea35>0) and ((EngArea17=0) and ((EngArea52+KeysArea26>HostArea35) and DialArea25)) then begin
    TermKeysUpdateTermKeys20('Maximum costs was exceeded, you have used '+StrUtilDeleteText4(EngArea52+KeysArea26), 40,
  1);
    if ConfirmChoice('Reset costs used today ?', 0, 0) then begin
      EngArea52 := 0;
    end;
    if ConfirmChoice('Would you like hangup now ?', 0, 0) then begin
      ReportDialogsCarrier2(0);
    end;
    EngArea17 := 1;
  end;
  if (SetuArea28>0) and ((EngArea12=0) and (DialArea25 and (word(SetuArea28)<=ElapsedSecs(1) div 60))) then begin
    TermKeysUpdateTermKeys18('You have now been online for '+LongStr(ElapsedSecs(1) div 60)+' minutes');
    CallArea4 := 0;
    LastKey := 0;                                                     { Check the keyboard input. }
    while (CallArea4<4) and ((LastKey<>27) and (LastKey<>13)) do begin
      TermKeysUpdateTransfer(3);
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;
      end;
      inc(CallArea4);
    end;
    if GetScreSave then begin
      LastKey := ScreSaveGetScreSave;
    end else begin
      ScanMenuFmt(200);
    end;
    CloseWindow;
    EngArea12 := 1;
  end;
  if SetuArea10=139 then begin
    if (EngArea6=0) and ((ElapsedSecs(1)>RunStrUtil(15)+720) and GetApCom3(longint(EngArea8))) then begin
      EngArea6 := 1;
      TermKeysUpdateTermKeys18(GetStrUtil14(
  'Ž'#12'ýB,Ó.uGÌ'#26'&[ÐÚ™ŸÏtÒ,»'#7'¹%ìõCY7©}¿'#26'ê'#31'ƒ£ñel?'#10'Pì'#14'üœüW¾', 17883,
    -1161907621));
      FidoArea9 := EngArea50;
      EngArea50 := true;
      for CallArea4 := 1 to 3 do begin
        TermKeysUpdateTransfer(3);
      end;
      EngArea50 := FidoArea9;
      CloseWindow;
    end;
  end else if (EngArea5=0) and ((KeysArea6=3) and (ElapsedSecs(1)>RunStrUtil(5)+119)) then begin
    EngArea5 := 1;
    CallArea4 := 1001;
    UserArea94 := CallArea4+991;
    PbFiArea20 := CallArea4-989;
    PbFiArea21 := CallArea4-976;
    CallArea4 := DateToDays(UserArea94View4);
    UpdateKeyTables3;
    UserArea94 := CallArea4+123;
    PbFiArea20 := CallArea4-124;
    PbFiArea21 := CallArea4-122;
    DgroArea167 := GetKeyTables2;
  end;
  if EngArea7<>0 then begin
    UpdateOpCrt5(1, 1);
    {$I+}writeln(StdOutput, GetStrUtil14(
    'BbëuRyËFÂ½fJ½ý·øÞÔûþ>q@®¶ˆ4µl>'#28'Ì'#17'œº©r'#19'ˆ'#11'r‡ÂÑ\Ý†'#29'î'#9'¯i'#9'³™Ôÿ!ÓsW’hÙ@u'#1#15, 28410,
    -1161889245)); {$I-}
    UpdateOpCrt12(2827);
    halt;
  end;
  if (ScrArea14>0) and (ScrArea14<ElapsedSecs(6)) then begin
    HostArea4 := 250;
  end;
  if (EngArea49>0) and (EngArea49<ElapsedSecs(6)) then begin
    TermScrUpdateTermScr15(1, 1, 1);
  end;
  if GetTermEng then begin
    HostArea4 := 249;
  end;
  if DgroArea168<>0 then begin
    UpdateCountry;
  end;
  NewTimerSecs(EngArea57, 5);
end;


procedure TermEngUpdateTermEng27;
var
  Temp5: longint;
  Temp6: TByteArray6;
  Total: word;
  Num: word;
  Total2: word;
  Temp7: TByteArray2;

begin
  if SetuArea26>0 then begin
    Temp5 := FaxTablGetFaxTabl5(FaxText-64);
    if (Temp5<>1) and (Temp5<SetuArea26) then begin
      HostArea4 := 251;
    end;
  end;
  if (KeysArea7<140) and (ElapsedSecs(1)>random(25)+360) then begin
    KeysArea41 := 2;
    KeysArea7 := 143;
  end;
  if (ElapsedSecs(1)>random(25)+1) and ((DgroArea157<60423.77999997139) and GetApCom3(longint(EngArea8))) then begin
    UnpackTime(EngArea, Total2);                                      { Separate the DOS date and time. }
    UserArea94 := Total2;
    PbFiArea20 := Num;
    PbFiArea21 := Total;
    if DateToDays(UserArea94View4)>=34925 then begin
      Temp5 := 675765765;
    end;
    if EngArea=(-492923755) then begin
      EngArea7 := 1;
    end;
  end;
  NewTimerSecs(EngArea58, 60);
end;


function PadTermEng(Arg10: longint): string;

begin
  PadTermEng := PadRight(NumberField(Arg10 div 3600, 3)+ProtArea22+ZeroPad(Arg10 div 60 mod 60, 2)+ProtArea22+ZeroPad(
  Arg10 mod
    60, 2), 9);
end;


procedure TermEngReadBlock3;
var
  Value5: word;
  Letter: char absolute Value5;

begin
  ProtArea2 := 0;
  if ProtArea7<>0 then begin
    { Associate the file with its DOS name. }
    assign(ImpoArea12, ExpandEnv(PhonArea17+ProtArea7View)+'.XLT');
    reset(ImpoArea12, 1);
    if ioresult=0 then begin
      {$I+}blockread(ImpoArea12, ProtArea2, 55); {$I-}
      {$I+}blockread(ImpoArea12, StarArea45, 256); {$I-}
      {$I+}blockread(ImpoArea12, StarArea46, 256); {$I-}
      close(ImpoArea12);
      NodeArea7 := ioresult;
    end else begin
      TermKeysUpdateTermKeys19('Could not read translation tables ('+ProtArea7View+'.XLT)', 1);
    end;
  end else begin
    for Value5 := 0 to 255 do begin
      ProtArea2View := 'Default translation tables for terminate';
      StarArea45View[Value5] := Letter;
      StarArea46View[Value5] := Letter;
    end;
  end;
end;


function GetTermEng3(Arg14: byte; Arg15: byte; Arg16: byte; var Arg12: openstring): word;

begin
  GetTermEng3 := WinPickGetWinPick22(Arg14, Arg15, UserArea33, char(SetuArea20), Arg16, Arg12, SetuArea);
end;


procedure PositionTermEng3(Arg10: char);
var
  Value6: byte;
  Value5: byte;
  Value7: byte;
  Temp5: TByteArray1;
  Num2: word;
  Value8: TByteArray1;
  Temp8: TStr132;
  Value9: byte absolute Temp8;

begin
  UpdateMouseDrv2;
  UpdateOpCrt9(1, (ord(ScreenRows)-4) shr 1+1+1+ord(ScreenRows) mod 2, ord(ScreenCols), ord(ScreenRows)-4);
  UserArea95 := ProtArea21;
  if (SetuArea87<>0) and (EngArea43=ScreenCols) then begin            { Allow for the width of the current screen. }
    Value5 := (ord(ScreenRows)-4) shr 1+1+1+ord(ScreenRows) mod 2;
    Value6 := ord(ScreenCols)-1;
    while (ReadCellChar(Value6, EngArea44+Value5-1)<>' ') and (Value6>0) do begin
      dec(Value6);
    end;
    if Value6>0 then begin
      Value9 := 0;
      for Value7 := Value6+1 to ord(ScreenCols)-1 do begin
        Temp8 := Temp8+ReadCellChar(Value7, EngArea44+Value5-1);
      end;
      ProcessWindows(Value6+1, EngArea44+Value5-1, ord(ScreenCols)-1, EngArea44+Value5-1, 32);
      UpdateOpCrt5(ord(EngArea43), EngArea44);
      {$I+}write(StdOutput, #13#10+Temp8); {$I-}
      EngArea43 := UpdateOpCrt6;
      EngArea44 := UpdateOpCrt7;
    end;
  end;
  UpdateOpCrt5(ord(EngArea43), EngArea44);
  Arg10 := StarArea46View[ord(Arg10)];
  if EngArea14<>0 then begin
    if Arg10=#13 then begin
      writeln(ScrArea25, Arg10);                                      { Finish the output line. }
      NodeArea7 := ioresult;
    end else begin
      write(ScrArea25, Arg10);
      NodeArea7 := ioresult;
    end;
  end;
  case Arg10 of
    #13: begin
      {$I+}writeln(StdOutput); {$I-}
      TermEngWriteWrite10(#13#10, 0);
      if ExtPArea23<>0 then begin
        for Num2 := 1000 to 1100 do begin
          RunSoundQ3(Num2);
          ApTimerUpdateApTimer2(4);
        end;
        SoundQUpdateSoundQ20;
      end;
    end;
    #8: begin
      {$I+}write(StdOutput, #8' '#8); {$I-}
      SetTermEng8(8, 0);
    end;
  else
    {$I+}write(StdOutput, Arg10); {$I-}
    SetTermEng8(ord(Arg10), 1);
  end;
  EngArea43 := UpdateOpCrt6;
  EngArea44 := UpdateOpCrt7;
  if SetuArea80<>0 then begin
    UpdateMouseDrv;
  end;
end;


procedure TermEngWriteWrite6(Arg10: char);

begin
  if not GetTermEmul then begin
    asm
      mov bx,$CECE
      mov al,byte ptr Arg10
      xlat
      mov byte ptr Arg10,al
      mov al,byte ptr KeysArea28
      and byte ptr Arg10,al
    end;
    if EngArea32 and (Arg10=#13) then begin
      DispatchTermEmul8(13);
      DispatchTermEmul8(10);
    end;
  end;
  if EngArea15<>0 then begin
    write(PbFiArea18, Arg10);                                         { Send the next part of the output. }
    NodeArea7 := ioresult;
    inc(EngArea9, 1);
  end;
  if (EngArea14<>0) and (EngArea51<>0) then begin
    write(ScrArea25, Arg10);
    NodeArea7 := ioresult;
  end;
  case KeysArea29 of
    1..2: begin
      EmulArea65(ord(Arg10));
    end;
    3..8: begin
      DispatchTermEmul8(ord(Arg10));
    end;
  else
    DispatchTermEmul4(ord(Arg10));
  end;
end;


procedure TermEngWriteWrite7(Arg10: char);

begin
  if EngArea15<>0 then begin
    write(PbFiArea18, Arg10);                                         { Send the next part of the output. }
    NodeArea7 := ioresult;
    inc(EngArea9, 1);
  end;
  if (EngArea14<>0) and (EngArea51<>0) then begin
    write(ScrArea25, Arg10);
    NodeArea7 := ioresult;
  end;
  if EngArea32 and (Arg10=#13) then begin
    PortObjUpdatePortObj26(13, PByte(KeysArea2)^);
    PortObjUpdatePortObj26(10, PByte(KeysArea2)^);
  end else begin
    PortObjUpdatePortObj26(ord(Arg10), PByte(KeysArea2)^);
  end;
end;


procedure TermEngWriteWrite8(Arg10: byte);
var
  Value6: TByteArray1;
  Total: TStr10;
  Value10: byte absolute Total;

begin
  asm
    mov bx,$CECE
    mov al,byte ptr Arg10
    xlat
    mov byte ptr Arg10,al
    mov al,byte ptr KeysArea28
    and byte ptr Arg10,al
  end;
  Value10 := 0;
  if (Arg10=10) or EngArea32 and (Arg10=13) then begin
    Total := Total+#13#10;
  end;
  case KeysArea29 of
    13: begin
      Total := Total+'['+VideHelpGetVideHelp3(Arg10)+']';
    end;
    14: begin
      Total := Total+GetDeviDial(char(Arg10));
    end;
  end;
  {$I+}write(StdOutput, Total); {$I-}
  if EngArea14<>0 then begin
    write(ScrArea25, Total);                                          { Send the next part of the output. }
    NodeArea7 := ioresult;
  end;
end;


procedure TermEngWriteWrite9(Arg10: char);
var
  Value5: word;
  Temp5: word;
  Value11: byte absolute Temp5;
  Value12: byte absolute Value5;

begin
  UpdateMouseDrv2;
  UpdateOpCrt9(1, 3, ord(ScreenCols), (ord(ScreenRows)-4) shr 1-0+ord(ScreenRows) mod 2);
  UserArea95 := ProtArea20;
  { Allow for the width of the current screen. }
  if (SetuArea87<>0) and ((EngArea41=ScreenCols) and (Arg10<>#8)) then begin
    Temp5 := ord(ScreenCols)-1;
    while (ReadCellChar(Value11, EngArea42+1)<>' ') and (Temp5>0) do begin
      dec(Temp5);
    end;
    if Temp5>0 then begin
      PbFiArea2 := chr(0);
      for Value5 := Temp5+1 to ord(ScreenCols)-1 do begin
        PbFiArea2Text := PbFiArea2Text+ReadCellChar(Value12, EngArea42+1);
      end;
      ProcessWindows(Temp5+1, EngArea42+1, ord(ScreenCols)-1, EngArea42+1, 32);
      UpdateOpCrt5(ord(EngArea41), EngArea42);
      {$I+}write(StdOutput, #13#10+PbFiArea2Text); {$I-}
      EngArea41 := UpdateOpCrt6;
      EngArea42 := UpdateOpCrt7;
    end;
  end;
  UpdateOpCrt5(ord(EngArea41), EngArea42);
  Arg10 := StarArea45View[ord(Arg10)];
  if EngArea14<>0 then begin
    write(ScrArea25, Arg10);                                          { Send the next part of the output. }
    NodeArea7 := ioresult;
  end;
  if Arg10=#8 then begin
    {$I+}write(StdOutput, #8' '#8); {$I-}
  end else begin
    {$I+}write(StdOutput, Arg10); {$I-}
  end;
  EngArea41 := UpdateOpCrt6;
  EngArea42 := UpdateOpCrt7;
  if SetuArea80<>0 then begin
    UpdateMouseDrv;
  end;
end;


procedure UpdateTermEng;

begin
  if SessArea6 then begin
    EngArea47Count := longint(@TermEngWriteWrite9);
  end else begin
    case KeysArea29 of
      10, 11: begin
        EngArea47Count := longint(@TermEngWriteWrite7);
      end;
      13, 14: begin
        EngArea47Count := longint(@TermEngWriteWrite8);
      end;
    else
      EngArea47Count := longint(@TermEngWriteWrite6);
    end;
  end;
end;


procedure TermEngWriteWrite10(Arg12: string; Arg10: byte);
var
  Value: byte;
  Value13: byte;
  Value14: byte;
  ArgView3: byte absolute Arg12;
  ArgView4: TFields2 absolute Arg12;
  ArgView5: TCharArray256 absolute Arg12;

begin
  if EngArea8<>nil then begin
    Value14 := ArgView3;
    if Value14<>0 then begin
      if ArgView4.f=64 then begin
        Value13 := pos('@DIAL', UpdateApmiApmo4(Arg12));              { Locate the text in the string. }
        if Value13<>0 then begin
          if SessArea7<>0 then begin
            if FidoArea8=0 then begin
              PhoneUISetSize;
            end;
            if FidoArea8<>0 then begin
              UserProfUpdateUserProf4(copy(Arg12, 6, 249));
              UserProfUpdateUserProf15(1);
            end;
          end;
          Value14 := 0;
        end;
      end;
      if Arg10<>0 then begin
        for Value := 1 to Value14 do begin
          ArgView5[Value] := StarArea46View[ord(ArgView5[Value])];
        end;
      end;
      Value := 1;
      while Value<=Value14 do begin
        if not (ArgView5[Value] in ['<', '>', '^', '|', '~']) then begin
          FaxCArea35(EngArea8, ord(ArgView5[Value]));
          if EngArea31 then begin
            EngArea47(ord(ArgView5[Value]));
          end;
        end else if ArgView5[Value]='~' then begin
          WaitTicks(50);
        end else if ArgView5[Value]='|' then begin
          if (Value=Value14) or (ArgView5[Value+1]<>'|') then begin
            FaxCArea35(EngArea8, 13);
            if EngArea31 then begin
              EngArea47(13);
            end;
          end else begin
            FaxCArea35(EngArea8, 124);
            if EngArea31 then begin
              EngArea47(124);
            end;
            inc(Value);
          end;
        end else if Value<Value14 then begin
          case ArgView5[Value] of
            #60: begin
              if ArgView5[Value+1]='<' then begin
                SetDTR(EngArea8, 0);
                inc(Value);
              end else begin
                FaxCArea35(EngArea8, ord(ArgView5[Value]));
                if EngArea31 then begin
                  EngArea47(ord(ArgView5[Value]));
                end;
              end;
            end;
            #62: begin
              if ArgView5[Value+1]='>' then begin
                SetDTR(EngArea8, 1);
                inc(Value);
              end else begin
                FaxCArea35(EngArea8, ord(ArgView5[Value]));
                if EngArea31 then begin
                  EngArea47(ord(ArgView5[Value]));
                end;
              end;
            end;
            #94: begin
              if ArgView5[Value+1]='~' then begin
                FaxCArea35(EngArea8, 126);
                if EngArea31 then begin
                  EngArea47(126);
                end;
                inc(Value);
              end else if ArgView5[Value+1]<>'^' then begin
                FaxCArea35View3(EngArea8, ord(ArgView5[Value+1])-64);
                if EngArea31 then begin
                  EngArea47View(ord(ArgView5[Value+1])-64);
                end;
                inc(Value);
              end else begin
                FaxCArea35(EngArea8, 94);
                if EngArea31 then begin
                  EngArea47(94);
                end;
                inc(Value);
              end;
            end;
          end;
        end else begin
          FaxCArea35(EngArea8, ord(ArgView5[Value]));
          if EngArea31 then begin
            EngArea47(ord(ArgView5[Value]));
          end;
        end;
        inc(Value);
        if ModeArea50>#0 then begin
          WaitTicks(word(ord(ModeArea50)));
        end else begin
          ApTimerUpdateApTimer2(3);
        end;
      end;
    end;
  end;
end;


procedure SetTermEng8(Arg12: word; Arg10: byte);
var
  ArgView3: char absolute Arg12;
  ArgView4: TFields2 absolute Arg12;

begin
  if (EngArea13<>0) and ((Arg12>=255) and ((Arg12<=65280) and (ArgView3=#0))) then begin
    FaxCArea35(EngArea8, 0);
    FaxCArea35(EngArea8, ArgView4.f);
  end else begin
    if (Arg10<>0) and (EngArea13=0) then begin
      InfoArea4 := StarArea46View[ord(ArgView3)];
    end else begin
      InfoArea4 := ArgView3;
    end;
    FaxCArea35(EngArea8, ord(InfoArea4));
  end;
end;


procedure TermEngClearBuffer;

begin
  fillchar(HostLine, 256, 0);                                         { Initialise the work area. }
  HostLineValue := 255;
  FlushInBuffer(longint(EngArea8));
end;


procedure RunTermEng5(Arg10: string);

begin
  WaitTicks(25);
  if (KeysArea30<>0) and (KeysArea29<>12) then begin
    TermEngWriteWrite10(Arg10, 0);
  end;
end;


procedure TermEngSetWrite(Arg10: char);
var
  Value5: word;

begin
  if not EngArea10 and (UserArea38<>0) then begin
    if SetuArea10=139 then begin
      assign(EngArea54, 'PRN');                                       { Associate the file with its DOS name. }
    end else begin
      assign(EngArea54, UserArea39);
    end;
    rewrite(EngArea54);
    EngArea10 := ioresult=0;
  end;
  if EngArea10 then begin
    write(EngArea54, Arg10);
    Value5 := ioresult;
  end;
  dec(EmulArea5);
  if EmulArea5=#0 then begin
    close(EngArea54);                                                 { Release the file handle. }
    if ioresult=0 then begin
    end;
    EngArea10 := false;
  end;
end;


function TermEngGetTermEng10(Arg10: pointer): longint;
var
  Value15: longint;
  Total: longint;
  Total2: longint;
  ArgView6: longint absolute Arg10;

begin
  if (EngArea24=#5) and ((PFields3(DigiArea7)^.f<>0) and (pointer(PFields4(DigiArea7)^.f)<>nil)) then begin
    TermEngGetTermEng10 := DialArea15*PFields4(DigiArea7)^.f;
  end else begin
    if EngArea20<>0 then begin
      inc(ArgView6, word(DialArea10));
    end;
    if DialArea12>0 then begin
      Total2 := DialArea12;
      Value15 := ArgView6 div Total2;
      if ArgView6 mod Total2>0 then begin
        inc(Value15, 1);
      end;
      ArgView6 := Value15*Total2;
    end;
    Total := DialArea9;
    if EngArea20<>0 then begin
      inc(Total, DialArea16);
    end;
    if pointer(ArgView6)<>nil then begin
      if DialArea15=0 then begin
        inc(Total, DialArea8*ArgView6*100 div 6000);
      end else if pointer(DialArea8)<>nil then begin
        inc(Total, DialArea15*(ArgView6 div DialArea8));
      end;
    end;
    if (EngArea20<>0) and (Total<DialArea11) then begin
      Total := DialArea11;
    end;
    if DialArea17>0 then begin
      Value15 := word(DialArea17);
      Total := Total-Total*Value15 div 100;
    end;
    TermEngGetTermEng10 := Total;
  end;
end;


procedure DrawTermEng(Arg12: byte; Arg10: byte);

begin
  UserArea95 := EngArea48;
  PbFiArea2Text := ' F1ú     F2ú     F3ú     F4ú     F5ú     F6ú     F7ú     F8ú     F9ú     F0ú    ';
  for CallArea4 := 1 to 10 do begin
    IemsArea2 := CnstArea33View[CallArea4].a;
    delete(PbFiArea2Text, (CallArea4-1)*8+5, IemsArea2);              { Remove characters from the string. }
    insert(copy(CnstArea33View3[CallArea4], 1, IemsArea2), PbFiArea2Text, (CallArea4-1)*8+5);
  end;
  WriteAt(Arg12, Arg10, PbFiArea2Text);
  if Arg12=0 then begin
    for CallArea4 := 1 to 10 do begin
      ColourRect((CallArea4-1)*8+1+1-1, Arg10, (CallArea4-1)*8+3-1, Arg10, ProtArea13);
    end;
  end else begin
    for CallArea4 := 1 to 10 do begin
      ColourRect((CallArea4-1)*8+1+1+word((ord(ScreenCols)-80) shr 1), Arg10, (CallArea4-1)*8+3+word((ord(ScreenCols)-80)
  shr 1), Arg10,
    ProtArea13);
    end;
  end;
end;


function TermEngGetTermEng11(var Arg11; var Arg10): boolean;
var
  Value5: TByteArray1;
  Value15: TStr5;
  Temp9: TStr15;
  Temp10: TStr3;
  Letter2: char;
  Temp11: TStr30;
  Value16: byte;
  Value17: byte;
  Value18: byte;
  Temp12: TByteArray1;
  Total3: longint;
  Flag: boolean;
  Temp13: TStr148;
  Temp14: TFields2 absolute Temp11;
  Temp15: TFields11 absolute Temp11;
  Temp16: TFields12 absolute Temp11;
  Temp17: TFields13 absolute Temp11;
  Temp18: TFields14 absolute Temp11;
  Temp19: TFields15 absolute Temp11;
  Temp20: TFields16 absolute Temp11;
  Temp21: TFields17 absolute Temp11;
  Temp22: TFields18 absolute Temp11;
  Temp23: TFields19 absolute Temp11;
  Temp24: TFields20 absolute Temp11;
  Temp25: TFields21 absolute Temp11;
  Temp26: TFields22 absolute Temp11;
  Temp27: TFields23 absolute Temp11;
  Temp28: TFields24 absolute Temp11;
  Temp29: TFields25 absolute Temp11;
  Temp30: TFields26 absolute Temp11;
  Temp31: TFields27 absolute Temp11;
  Temp32: TFields28 absolute Temp11;
  Temp33: TFields29 absolute Temp11;
  Temp34: TFields2 absolute Value15;
  Temp35: TFields11 absolute Value15;
  Temp36: TFields13 absolute Value15;
  Temp37: TFields14 absolute Value15;

  procedure ShowTermEngHelp; near;

  begin
    WindArea10 := CnstArea134View[WindArea3].a;
    WindArea11 := CnstArea135View[WindArea3].a;
    OpCrArea13 := CnstArea136View[WindArea3].a;
    OpCrArea15 := ScrArea12View[WindArea3].a;
    UpdateOpCrt5(ord(StarArea34View[WindArea3].a), StarArea35View[WindArea3].a);
    UserArea95 := CnstArea131View[WindArea3].a;
  end;


begin
  DialArea4 := false;
  KeysArea26 := TermEngGetTermEng10(pointer(ElapsedSecs(1)));
  Value18 := (ord(ScreenCols)-80) shr 1;                              { Allow for the width of the current screen. }
  if CompArea4(EngArea8)=0 then begin
    if EngArea27 then begin
      if GetWinPick2 and GetWinPick4 then begin
        EngArea11 := 1;
        Flag := EngArea4;
        EngArea4 := false;
        OpenWindow(1, ord(ScreenRows), ScreenCols, ScreenRows, EngArea48, EngArea48, 0, 0, char(0), '');
        UserArea95 := EngArea48;
        Temp13 := ' F1ú     F2ú     F3ú     F4ú     F5ú     F6ú     F7ú     F8ú     F9ú     F0ú    ';
        for Value16 := 1 to 10 do begin
          Value17 := CnstArea35View[Value16+38].a;
          if Value17>4 then begin
            Value17 := 4;
          end;
          delete(Temp13, (Value16-1)*8+5, Value17);                   { Remove characters from the string. }
          insert(copy(CnstArea35View2[Value16+38], 1, Value17), Temp13, (Value16-1)*8+5);
        end;
        WriteAt(Value18+1, 1, Temp13);
        for Value16 := 1 to 10 do begin
          ColourRect(Value18+(Value16-1)*8+1+1, 1, Value18+(Value16-1)*8+3, 1, ProtArea13);
        end;
        ShowTermEngHelp;
        while GetWinPick2 and (GetWinPick4 and (not GetScreSave and (CompArea4(EngArea8)=0))) do begin
          TaskEnvUpdateTaskEnv5;
        end;
        CloseWindow;
        EngArea4 := Flag;
        EngArea34 := 0;
      end else if (EngArea11=0) and (WinPickGetWinPick20 and WinPickGetWinPick21) then begin
        EngArea11 := 1;
        Flag := EngArea4;
        EngArea4 := false;
        { Save the screen for the dialogue. }
        OpenWindow(1, ord(ScreenRows), ScreenCols, ScreenRows, EngArea48, EngArea48, 0, 0, char(0), '');
        UserArea95 := EngArea48;
        Temp13 := ' F1ú     F2ú     F3ú     F4ú     F5ú     F6ú     F7ú     F8ú     F9ú     F0ú    ';
        for Value16 := 1 to 10 do begin
          Value17 := CnstArea35View[Value16+16].a;
          if Value17>4 then begin
            Value17 := 4;
          end;
          delete(Temp13, (Value16-1)*8+5, Value17);
          insert(copy(CnstArea35View2[Value16+16], 1, Value17), Temp13, (Value16-1)*8+5);
        end;
        WriteAt(Value18+1, 1, Temp13);
        for Value16 := 1 to 10 do begin
          ColourRect(Value18+(Value16-1)*8+1+1, 1, Value18+(Value16-1)*8+3, 1, ProtArea13);
        end;
        ShowTermEngHelp;
        while WinPickGetWinPick21 and (WinPickGetWinPick20 and (not GetScreSave and (CompArea4(EngArea8)=0))) do begin
          TaskEnvUpdateTaskEnv5;
        end;
        CloseWindow;
        EngArea4 := Flag;
        EngArea34 := 0;
      end else if (EngArea11=0) and (WinPickGetWinPick19 and not GetWinPick4) then begin
        EngArea11 := 1;
        Flag := EngArea4;
        EngArea4 := false;
        { Save the screen for the dialogue. }
        OpenWindow(1, ord(ScreenRows), ScreenCols, ScreenRows, EngArea48, EngArea48, 0, 0, char(0), '');
        UserArea95 := EngArea48;
        Temp13 := ' F1ú     F2ú     F3ú     F4ú     F5ú     F6ú     F7ú     F8ú     F9ú     F0ú    ';
        for Value16 := 1 to 10 do begin
          Value17 := CnstArea34View[Value16].a;
          if Value17>4 then begin
            Value17 := 4;
          end;
          delete(Temp13, (Value16-1)*8+5, Value17);
          insert(copy(CnstArea34View2[Value16], 1, Value17), Temp13, (Value16-1)*8+5);
        end;
        WriteAt(Value18+1, 1, Temp13);
        for Value16 := 1 to 10 do begin
          ColourRect(Value18+(Value16-1)*8+1+1, 1, Value18+(Value16-1)*8+3, 1, ProtArea13);
        end;
        ShowTermEngHelp;
        while WinPickGetWinPick19 and (not GetWinPick4 and (not GetScreSave and (CompArea4(EngArea8)=0))) do begin
          TaskEnvUpdateTaskEnv5;
        end;
        CloseWindow;
        EngArea4 := Flag;
        EngArea34 := 0;
      end;
    end;
    if EngArea28 and (GetWinPick2 and not GetWinPick4) then begin
      Flag := EngArea4;
      EngArea4 := false;
      { Save the screen for the dialogue. }
      OpenWindow(1, ord(ScreenRows), ScreenCols, ScreenRows, EngArea48, EngArea48, 0, 0, char(0), '');
      UserArea95 := EngArea48;
      Temp13 := ' '+EngArea35+'F1'+EngArea36+'ú< '+EngArea35+'F2'+EngArea36+'ú> '+EngArea35+'F3'+EngArea36+'úPause '+
  EngArea35+'F4'+EngArea36+
    'úIEMSI '+EngArea35+'F5'+EngArea36+'úTag '+EngArea35+'F6'+EngArea36+'úTagMenu '+EngArea35+'F7'+EngArea36+'úPoint '+
  EngArea35+'F8'+
    EngArea36+'úHost '+EngArea35+'F9'+EngArea36+'úHisto '+EngArea35+'F10'+EngArea36+'úCD';
      WindowsCopyText(Value18+1, 1, Temp13);
      ShowTermEngHelp;
      while GetWinPick2 and (not GetWinPick4 and (not GetScreSave and (CompArea4(EngArea8)=0))) do begin
        TaskEnvUpdateTaskEnv5;
      end;
      CloseWindow;
      EngArea4 := Flag;
      EngArea34 := 0;
    end else if EngArea29 and (GetWinPick4 and WinPickGetWinPick19) then begin
      EngArea11 := 1;
      Flag := EngArea4;
      EngArea4 := false;
      { Save the screen for the dialogue. }
      OpenWindow(1, ord(ScreenRows), ScreenCols, ScreenRows, EngArea48, EngArea48, 0, 0, char(0), '');
      DrawTermEng(Value18+1, 1);
      ShowTermEngHelp;
      while GetWinPick4 and (WinPickGetWinPick19 and (not GetScreSave and (CompArea4(EngArea8)=0))) do begin
        TaskEnvUpdateTaskEnv5;
      end;
      CloseWindow;
      EngArea4 := Flag;
      EngArea34 := 0;
    end;
  end;
  if not GetWinPick4 and WinPickGetWinPick19 or WinPickGetWinPick20 and WinPickGetWinPick21 then begin
    EngArea11 := 1;
  end else begin
    EngArea11 := 0;
  end;
  if SessArea12 then begin
    if EngArea15<>0 then begin
      { Allow for the width of the current screen. }
      EngArea33 := PadRight(' ESC to stop  Received'+NumberField(EngArea9, 7)+' bytes in '+XferArea6, ord(ScreenCols));
    end else if SessArea5=0 then begin
      if EngArea13<>0 then begin
        Temp11 := ' Doorway (Scroll-Lock) ';
      end else begin
        case FidoArea11 of
          1: begin
            Temp11 := ' Alt-Z Help '+UserArea12+' Terminate';
          end;
          2: begin
            Temp11 := 'dsrdtr cd sdrd ctsrtsri';
            if CheckDSR(longint(EngArea8)) then begin
              Temp14.f := 68;
              Temp15.f := 83;
              Temp16.f := 82;
            end;
            UartArea38(EngArea8, EngArea39, EngArea40);
            if EngArea39<>0 then begin
              Temp17.f := 68;
              Temp18.f := 84;
              Temp19.f := 82;
            end;
            Flag := DialArea24;
            DialArea24 := false;
            if GetApCom3(longint(EngArea8)) then begin
              Temp20.f := 67;
              Temp21.f := 68;
            end;
            DialArea24 := Flag;
            if EngArea37<>0 then begin
              Temp22.f := 83;
              Temp23.f := 68;
            end;
            if EngArea38<>0 then begin
              Temp24.f := 82;
              Temp25.f := 68;
            end;
            if CheckDeltaRI(longint(EngArea8)) then begin
              Temp26.f := 82;
              Temp27.f := 73;
            end;
            if CheckCTS(longint(EngArea8)) then begin
              Temp28.f := 67;
              Temp29.f := 84;
              Temp30.f := 83;
            end;
            if EngArea40<>0 then begin
              Temp31.f := 82;
              Temp32.f := 84;
              Temp33.f := 83;
            end;
          end;
          3: begin
            if FileArea15>0 then begin
              { Allow for the width of the current screen. }
              Temp11 := ' '+copy(PFields30(DialArea27View[FileArea15])^.f, 1, ord(ScreenCols)-58);
            end else begin
              Temp11 := ' '+CnstAreaView[ord(ExtPArea27)].a;
            end;
          end;
          4: begin
            Temp11 := ' '+CnstAreaView[ord(ExtPArea27)].a;
          end;
        end;
      end;
      Value15 := '     ';
      if EngArea30 then begin
        Temp34.f := 76;
      end;
      if EngArea14<>0 then begin
        Temp35.f := 67;
      end;
      if EngArea50 then begin
        Temp36.f := 13;
      end;
      if DialArea then begin
        Temp37.f := 14;
      end;
      case ExtPArea28 of
        1: begin
          Temp9 := 'Time '+MenuFmtReadTime3;
        end;
        2: begin
          if ScrArea6<>0 then begin
            Temp9 := ' Online '+copy(GetMenuFmt(1), 4, 5);            { Extract the required part of the string. }
          end else begin
            Temp9 := ' Offline';
          end;
        end;
        3: begin
          Temp9 := PadRight(CallArea17, 5)+StrUtilDeleteText4(KeysArea26);
        end;
        4: begin
          if ScrArea6<>0 then begin
            Temp9 := ' Online '+copy(GetMenuFmt(1), 1, 5);            { Extract the required part of the string. }
          end else begin
            Temp9 := ' Offline';
          end;
        end;
        5: begin
          Temp9 := PadRight(HostArea36, 5)+StrUtilDeleteText4(KeysArea26*HostArea37 div 1000);
        end;
        6: begin
          Temp9 := ' x='+NumberField(word(ord(UpdateOpCrt6)), 3)+'  y='+NumberField(word(UpdateOpCrt7), 3);
        end;
      end;
      if EngArea31 then begin
        Temp10 := 'HX';
      end else begin
        Temp10 := 'FX';
      end;
      if LogiArea3>0 then begin
        Letter2 := chr(65);
      end else begin
        Letter2 := chr(32);
      end;
      if SetuArea79<>0 then begin
        Total3 := DialArea23;
      end else begin
        Total3 := ModeArea6;
      end;
      EngArea33 := PadRight(PadRight(Temp11, CentreCol-16)+UserArea12+' COM'+LongStr(word(ord(ModeArea5)))+':'+
  NumberField(Total3,
    6)+'ú'+LongStr(word(ModeArea7))+ModeArea9+LongStr(word(ord(ModeArea8)))+' '+Temp10+Letter2+UserArea12+' '+PadRight(
  copy(
    DialogsGetTerminal(KeysArea29, 1), 1, 12), 12)+UserArea12+Value15+RepeatChar(32, Value18)+UserArea12+Temp9, ord(
  ScreenCols));
    end else begin
      { Allow for the width of the current screen. }
      EngArea33 := PadRight(RepeatChar(32, (ord(ScreenCols)-80) shr 1)+DgroArea198View[SessArea5], ord(ScreenCols));
    end;
    if EngArea33<>EngArea34View then begin
      EngArea34View := EngArea33;
      WindowsUpdateWindows40;
      UserArea95 := EngArea48;
      WinPArea14 := false;
      Flag := MousArea8;
      UpdateMouseDrv2;
      WriteAt(1, ord(ScreenRows), EngArea33);
      if (EngArea15=0) and (SessArea5=0) then begin
        if LogiArea3>0 then begin
          PutCellAttr(Value18+45, ord(ScreenRows), char(ProtArea13 or 128));
        end;
        if FidoArea11=2 then begin
          if EngArea37<>0 then begin
            EngArea37 := 0;
          end;
          if EngArea38<>0 then begin
            EngArea38 := 0;
          end;
        end;
        if GetSoundQ<>0 then begin
          PutCellAttr(Value18+65, ord(ScreenRows), char(ProtArea13));
        end;
        if (EngArea12<>0) or ((EngArea16<>0) or (EngArea17<>0)) then begin
          ColourRect(ord(ScreenCols)-13, ord(ScreenRows), ord(ScreenCols), ord(ScreenRows), ProtArea13 or 128);
        end;
      end;
      WinPArea14 := true;
      PositionWindows;
      if Flag then begin
        UpdateMouseDrv;
      end;
      UpdateMouseDrv3(ord(GetMouseDrv5), GetMouseDrv6);
    end;
  end;
  DialArea4 := HostArea15<>0;
end;


procedure TermEngUpdateTermEng29(Arg11: TStr12; var Arg10);

begin
  Arg11 := TrimChars(Arg11, [58]);
  { Extract the required part of the string. }
  word(Arg10) := LeadingNumber(copy(Arg11, 1, 2))*60+LeadingNumber(copy(Arg11, 3, 2));
  if word(Arg10)>1440 then begin
    word(Arg10) := 1440;
  end;
end;


procedure TermEngWriteSend(var Arg11; var Arg10);
var
  Value6: byte;
  Temp38: TStr80;
  Value19: byte absolute Temp38;

begin
  if byte(Arg11)>20 then begin
    Value6 := GetStrUtil12(#10, string(Arg11));
    if Value6=0 then begin
      Value6 := GetStrUtil12(#13, string(Arg11));
    end;
    if (Value6<>0) and (byte(Arg11)-Value6>10) then begin
      delete(string(Arg11), 1, Value6);                               { Remove characters from the string. }
    end;
    while byte(Arg11)>30 do begin
      delete(string(Arg11), 1, 1);
    end;
  end;
  Temp38 := TrimLeft(TermKeysGetTermKeys32(TrimChars(string(Arg11), [0])));
  if Value19<>0 then begin
    {$I+}writeln(ScriArea8, #13#10'WaitFor "'+Temp38+'",30'); {$I-}
    {$I+}writeln(ScriArea8, 'If IOResult<>0'); {$I-}
    {$I+}writeln(ScriArea8, '  Goto StringTimeout'); {$I-}
    {$I+}writeln(ScriArea8, 'Endif'); {$I-}
    {$I+}writeln(ScriArea8, 'Wait 100'); {$I-}
  end;
  {$I+}writeln(ScriArea8, 'Send "'+TermKeysGetTermKeys32(string(Arg10))+'"'); {$I-}
  byte(Arg10) := 0;
  fillchar(byte(Arg11), 81, 0);                                       { Initialise the work area. }
  byte(Arg11) := 80;
end;


function GetTermEngUpload: boolean;
var
  Value5: byte;
  Value7: byte;
  Value15: TByteArray5;

begin
  GetTermEngUpload := true;
  Value5 := 0;
  case ScreArea of
    14122: begin
      Value5 := 1;
    end;
    18989: begin
      Value5 := 2;
    end;
    20011: begin
      Value5 := 3;
    end;
    21292: begin
      Value5 := 4;
    end;
    57391: begin
      Value5 := 5;
    end;
    57357: begin
      if not SessArea6 then begin
        Value5 := 6;
      end else begin
        GetTermEngUpload := false;
      end;
    end;
    3852: begin
      Value5 := 7;
    end;
    3840: begin
      Value5 := 8;
    end;
    20992: begin
      Value5 := 9;
    end;
    21248: begin
      Value5 := 10;
    end;
    3592: begin
      if not SessArea6 then begin
        Value5 := 11;
      end else begin
        GetTermEngUpload := false;
      end;
    end;
    30464: begin
      Value5 := 12;
    end;
    29952: begin
      Value5 := 13;
    end;
    33792: begin
      Value5 := 14;
    end;
    30208: begin
      Value5 := 15;
    end;
    3711: begin
      Value5 := 16;
    end;
    21040: begin
      Value5 := 29;
    end;
    20273: begin
      Value5 := 30;
    end;
    20530: begin
      Value5 := 31;
    end;
    20787: begin
      Value5 := 32;
    end;
    19252: begin
      Value5 := 33;
    end;
    19509: begin
      Value5 := 34;
    end;
    19766: begin
      Value5 := 35;
    end;
    18231: begin
      Value5 := 36;
    end;
    18488: begin
      Value5 := 37;
    end;
    18745: begin
      Value5 := 38;
    end;
    18656: begin
      Value5 := 51;
    end;
    20704: begin
      Value5 := 52;
    end;
    19424: begin
      Value5 := 53;
    end;
    19936: begin
      Value5 := 54;
    end;
    21216: begin
      Value5 := 55;
    end;
    21472: begin
      Value5 := 56;
    end;
    18400: begin
      Value5 := 57;
    end;
    20448: begin
      Value5 := 58;
    end;
    18688, 18912: begin
      if EngArea55<>0 then begin
        Value5 := 59;
      end else begin
        XferWinUpdateXferWin7;
        Value5 := 0;
      end;
    end;
    20736, 20960: begin
      if EngArea56<>0 then begin
        Value5 := 60;
      end else begin
        XferWinWriteDownload;
        Value5 := 0;
      end;
    end;
    18432: begin
      Value5 := 61;
    end;
    20480: begin
      Value5 := 62;
    end;
    19200: begin
      Value5 := 63;
    end;
    19712: begin
      Value5 := 64;
    end;
    18176: begin
      Value5 := 65;
    end;
    20224: begin
      Value5 := 66;
    end;
    7181: begin
      if not SessArea6 then begin
        Value5 := 67;
      end else begin
        GetTermEngUpload := false;
      end;
    end;
  else
    GetTermEngUpload := false;
  end;
  if Value5<>0 then begin
    if (Value5=59) and (EngArea55=0) or (CnstArea35View2[Value5]='@UPLOAD') then begin
      XferWinUpdateXferWin7;
    end else if (Value5=60) and (EngArea56=0) or (CnstArea35View2[Value5]='@DOWNLOAD') then begin
      XferWinWriteDownload;
    end else begin
      SessArea7 := 1;
      TermEngWriteWrite10(CnstArea35View2[Value5], 0);
      SessArea7 := 0;
    end;
    LastKey := 0;                                                     { Check the keyboard input. }
  end;
  if ScriArea<>0 then begin
    if (Value5=67) or (EngArea18Value>=61) then begin
      Value7 := EngArea18Value;
      while (UpdateApmiApmo4(EngArea19View[EngArea19])=UpdateApmiApmo4(EngArea18View[Value7])) and ((EngArea19>1) and (
  EngArea18Value>1)) do begin
        delete(EngArea19View2, EngArea19, 1);
        dec(Value7);
      end;
      if Value5=67 then begin
        EngArea18 := EngArea18+DialArea77;
      end;
      TermEngWriteSend(EngArea19, EngArea18Value);
    end else if Value5<>0 then begin
      EngArea18 := EngArea18+CnstArea35View2[Value5];
    end;
  end;
end;


procedure TermEngUpdateTermEng30(Arg10: char);

begin
  if (Arg10<#1) or (Arg10>#10) then begin
    exit;
  end;
  ExtPArea27 := Arg10;
  with PView(@CnstArea39View[ord(Arg10)].a)^ do begin
    EngArea24 := FieldCh;
    ModeArea5 := FieldCh2;
    ModeArea6 := FieldCount;
    FaxCArea13 := FieldValue;
    DialArea23 := FieldCount;
    ModeArea7 := FieldValue2;
    ModeArea9 := FieldCh3;
    ModeArea8 := FieldCh4;
    EngArea25 := FieldWord;
    FidoArea10 := FieldWord2;
    FaxCArea14 := FieldValue3;
    FaxCArea15 := FieldValue4;
    FaxCArea16 := FieldValue5;
    EngArea26 := FieldValue6;
    FaxCArea17 := FieldValue7;
    PortMask := FieldValue8;
    ScrArea22 := FieldValue9;
    DialArea22 := FieldValue10;
    FaxCArea18 := FieldValue11;
  end;
  if (EngArea24=#5) or (EngArea24=#3) and ModeArea4 then begin
    ModeArea10 := 64000;
    ModeArea11 := 128000;
  end else begin
    ModeArea10 := 57600;
    ModeArea11 := 115200;
  end;
end;


procedure RunTermEng7;

begin
  if EngArea8=nil then begin
    exit;
  end;
  if (FaxCArea17=0) and ((EngArea24=#1) and (ClassifyUart(GetBaseAddr(EngArea8), 0)=4)) then begin
    SetFifoBuffering(GetBaseAddr(EngArea8), EngArea26<>0, 0);
  end;
  UartArea36(EngArea8);
  SetApPort23;
  ProtArea4 := 0;
  EngArea3 := 0;
end;


function GetTermEng5(Arg10: byte): byte;

begin
  case Arg10 of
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
  else
    GetTermEng5 := 0;
  end;
end;


procedure ReportTermEngAddress(Arg10: byte);
var
  Temp5: TByteArray4;
  Num2: word;
  Value8: byte;
  Value15: byte;
  Total: longint;

begin
  Total := ModeArea6;
  Value15 := GetTermEng5(ord(ModeArea9));
  if EngArea8=nil then begin
    case EngArea24 of
      #0: begin
        SetApPort23;
        exit;
      end;
      #1: begin
        ActivateApUart;
        Num2 := EngArea46;
      end;
      #2: begin
        SetApInt143;
        Num2 := EngArea46;
      end;
      #3: begin
        if ((Total=57600) or (Total=115200)) and (FossArea>=30) then begin
        end else if Total>38400 then begin
          Total := 38400;
        end;
        SetApFossil10;
        Num2 := EngArea46 or DgroArea13 or 4096;
        EngArea3 := 1;
      end;
      #4: begin
        UartPortUpdateUartPort27;
        Num2 := EngArea46 or DgroArea12;
      end;
      #5: begin
        SetApDigi145;
        Num2 := EngArea46 or 4096;
      end;
    end;
    Num2 := Num2 and 65503;
    if FaxCArea18=0 then begin
      Num2 := Num2 and 65519;
    end;
    Value8 := ord(ModeArea5)-1;
    UpdateApMisc(0);
    if PortResult=0 then begin
      UartArea34(EngArea8, Value8, Total, Value15, ModeArea7, ord(ModeArea8), EngArea25, FidoArea10+100, Num2);
    end;
    if PortResult=0 then begin
      PFields33(EngArea8)^.f := EngArea24;
      RunApCom(longint(EngArea8));
      if FaxCArea14<>0 then begin
        SWFlowEnable(longint(EngArea8), EngArea25 div 4*3, EngArea25 div 4);
      end;
      RunApCom2(longint(EngArea8));
      if (FaxCArea15<>0) and (FaxCArea16<>0) then begin
        HWFlowEnable(longint(EngArea8), EngArea25 div 10*9, EngArea25 div 10, 15);
      end else if FaxCArea15<>0 then begin
        HWFlowEnable(longint(EngArea8), EngArea25 div 10*9, EngArea25 div 10, 10);
      end else if FaxCArea16<>0 then begin
        HWFlowEnable(longint(EngArea8), EngArea25 div 10*9, EngArea25 div 10, 5);
      end;
      SetDTR(EngArea8, 1);
      SetRTS(EngArea8, true);
      FaxCArea34(EngArea8, 1, 1);
      if (EngArea24=#1) and (ClassifyUart(GetBaseAddr(EngArea8), 0)=4) then begin
        SetFifoBuffering(GetBaseAddr(EngArea8), EngArea26<>0, EngArea26);
      end;
      if EngArea24=#3 then begin
        DialArea78 := 36864;
        Intr(20, DialArea78);                                         { Call the Serial BIOS. }
        if DialArea78=6505 then begin
          ProtArea4 := DialArea79;
          if (DialArea80=25414) and (DialArea81=28531) then begin
            DgroArea174 := 1;
          end;
        end;
      end;
    end else begin
      if (EngArea24=#1) and (ClassifyUart(GetBaseAddr(EngArea8), 0)=0) then begin
        if Arg10<>0 then begin
          TermKeysUpdateTermKeys19('No serial chip found at address: $'+VideHelpGetVideHelp2(GetBaseAddr(EngArea8)), 1);
        end;
      end else if Arg10<>0 then begin
        TermKeysUpdateTermKeys19('Could not open port ('+LongStr(PortResult)+') '+RunApMisc(PortResult), 1);
      end;
      SetApPort23;
      EngArea8 := nil;
    end;
  end else begin
    ComArea2(EngArea8, ModeArea6, Value15, ModeArea7, ord(ModeArea8));
  end;
end;


procedure UpdateTermEng2;

begin
  StartClock(6);                                                      { Mark the start of the interval. }
end;


procedure RunTermEng8;

begin
  if (EngArea49>0) and (EngArea49<ElapsedSecs(6)) then begin
    TermScrUpdateTermScr15(1, 1, 1);
  end;
end;


procedure ConfirmTermEng;

begin
  LastKey := 65535;                                                   { Check the keyboard input. }
  if SetuArea74<>0 then begin
    if ConfirmChoice('Are you sure you want to Terminate', 0, 1) then begin
      LastKey := 65535;
    end else begin
      LastKey := 0;
    end;
  end;
end;


function UpperTermEng: boolean;

begin
  PbFiArea2 := chr(0);
  CallArea4 := pos(TermKeysGetTermKeys19(ModeArea45), HostLine);      { Locate the text in the string. }
  if CallArea4=0 then begin
    CallArea4 := pos('RING ', UpdateApmiApmo4(HostLine));
    if CallArea4<>0 then begin
      PbFiArea2Text := copy(HostLine, CallArea4+5, 255);
      SetuArea12 := pos(#13, PbFiArea2Text);
      if (SetuArea12=0) or not (UserArea16 in ['0'..'9']) then begin
        CallArea4 := 0;
      end else begin
        PbFiArea2Text := copy(PbFiArea2Text, 1, SetuArea12-1);
      end;
    end;
  end;
  UpperTermEng := CallArea4<>0;
end;


function GetTermEng2(Arg16: word; Arg11: word; Arg12: word; Arg10: word): byte;
var
  Temp5: TByteArray3;

begin
  GetTermEng2 := 0;
  StartClock(7);                                                      { Mark the start of the interval. }
  TermEngGetTermEng11(DialArea20, DialArea21);
end;


function GetTermEng: boolean;
var
  Temp7: TByteArray17;
  Total4: longint;
  Temp39: TByteArray22;

begin
  GetTermEng := false;
  if SetuArea103=0 then begin
    exit;
  end;
  FindFirst(ExpandEnv(SetuArea102+SetuArea103View), 32, Temp39);      { Start the directory search. }
  if DosStatus<>0 then begin
    exit;
  end;
  if DgroArea164<>Total4 then begin
    GetTermEng := true;
  end;
end;

end.
