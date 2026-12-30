{ Host sessions and remote commands. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit HostMode;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function UpperHostModeFax: boolean;
procedure RunHostMode;
implementation
uses EmsProbe, TermMain, TermHelp, Dialogs, TermUI, AnsiAttr, FaxRecv, TermUtil, NumFmt, XferWin, ApAbsPcl, ApCom,
  FileUtil, WinPick, KeyInput, TaskEnv, Windows, MenuFmt, StrUtil, OpCrt;
type
  NlB=function(Arg: longint): byte;
  TReadProc=procedure(Arg: longint; var Arg2);
  TBlock10=record case byte of 0: (f: byte); 1: (x: array[1..10] of byte) end;
  TBlock11=record case byte of 0: (f: byte); 1: (x: array[1..11] of byte) end;
  TBlock190=record case byte of 0: (f: byte); 1: (x: array[1..190] of byte) end;
  TBlock2=record case byte of 0: (f: byte); 1: (x: array[1..2] of byte) end;
  TBlock22=record case byte of 0: (f: char); 1: (x: array[1..2] of byte) end;
  TBlock31=record case byte of 0: (f: byte); 1: (x: array[1..31] of byte) end;
  TBlock4=record case byte of 0: (f: byte); 1: (x: array[1..4] of byte) end;
  TBlock54=record case byte of 0: (f: byte); 1: (x: array[1..54] of byte) end;
  TBlock80=record case byte of 0: (f: byte); 1: (x: array[1..80] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  TVariantFieldRec=record case word of 0: (Temp: TStr46);
    1: (Temp2: TStr47);
    2: (Buf2: array[1..48] of byte);
    3: (Filler: array[1..1] of byte; Val: byte) end;
  TVariantFieldRec2=record case word of 0: (Temp3: TByteArray43);
    1: (Buf3: array[1..44] of byte);
    2: (Filler2: array[1..21] of byte; Val2: byte);
    3: (Filler3: array[1..30] of byte; Temp4: TStr13) end;
  TVariantFieldRec3=record case word of 0: (Val3: byte);
    1: (Buf4: array[1..4] of byte);
    2: (Filler4: array[1..1] of byte; Val4: byte) end;
  PString=^string;
  PDataView=^TDataView;
var
  UILong2View: NlB absolute UILong2;
  RegFLongView: TReadProc absolute RegFLong;
  WeekdayNamesBuffer: array[0..6551] of TBlock10 absolute WeekdayNames;
  CpuNamesBuffer: array[0..5955] of TBlock11 absolute CpuNames;
  UserBuf24Buffer: array[0..343] of TBlock190 absolute UserBuf24;
  UserNum2Buffer: array[0..343] of TBlock190 absolute UserNum2;
  UserFlag13Buffer: array[0..343] of TBlock190 absolute UserFlag13;
  UserFlag14Buffer: array[0..343] of TBlock190 absolute UserFlag14;
  UserFlag15Buffer: array[0..343] of TBlock190 absolute UserFlag15;
  UserBuf29Buffer: array[0..343] of TBlock190 absolute UserBuf29;
  FileFlag15Buffer: array[0..65519] of byte absolute FileFlag15;
  BusySpinnerBuffer: array[0..65519] of char absolute BusySpinner;
  ProtFlag20Buffer: array[0..32759] of TBlock2 absolute ProtFlag20;
  ProtFlag21Buffer: array[0..32759] of TBlock2 absolute ProtFlag21;
  ProtFlag21Buffer2: array[0..32759] of TBlock22 absolute ProtFlag21;
  ModeBuf15Buffer: array[0..2112] of TBlock31 absolute ModeBuf15;
  MonthAbbrevBuffer: array[0..16379] of TBlock4 absolute MonthAbbrev;
  UserBuf18Buffer: array[0..1212] of TBlock54 absolute UserBuf18;
  UserBuf20Buffer: array[0..1212] of TBlock54 absolute UserBuf20;
  InfoBuf212Buffer: array[0..818] of TBlock80 absolute InfoBuf212;
  InfoBuf212Buffer2: array[0..818] of TStr79 absolute InfoBuf212;
  HostNumValue: byte absolute HostNum;
  XferNumValue: byte absolute XferNum;
  LastKeyValue: byte absolute LastKey;
  StarFlag5Value: byte absolute StarFlag5;
  HostLongValue: byte absolute HostLong;
  HostBuf3Value: byte absolute HostBuf3;
  UINum16Value: byte absolute UINum16;
  ScreenColsValue: byte absolute ScreenCols;
  CentreColValue: byte absolute CentreCol;
  ScreenRowsValue: byte absolute ScreenRows;
  DialFlag15Value: byte absolute DialFlag15;
  InfoFlag6Value: byte absolute InfoFlag6;
  ConfFlag33Value: byte absolute ConfFlag33;
  InfoFlag10Value: byte absolute InfoFlag10;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  SetuFlag23Value: byte absolute SetuFlag23;
  SetuFlag24Value: byte absolute SetuFlag24;
  ModeFlag4Value: byte absolute ModeFlag4;
  ConfFlag43Value: byte absolute ConfFlag43;
  HostFlagValue: byte absolute HostFlag;
  UserBuf14Value: byte absolute UserBuf14;
  InfoFlag98Value: byte absolute InfoFlag98;
  UserFlag3Value: byte absolute UserFlag3;
  InfoFlag99Value: byte absolute InfoFlag99;
  HelpBuf8Value: byte absolute HelpBuf8;
  DialFlag33Value: byte absolute DialFlag33;
  ConfNum7Value: byte absolute ConfNum7;
  ConfNum8Value: byte absolute ConfNum8;
  ConfFlag48Value: byte absolute ConfFlag48;
  HostNum2Value: byte absolute HostNum2;
  DialFlag34Value: byte absolute DialFlag34;
  RegFFlag2Value: byte absolute RegFFlag2;
  InfoFlag169Value: byte absolute InfoFlag169;
  IrqPFlag2Value: byte absolute IrqPFlag2;
  NodeNum2Value: byte absolute NodeNum2;
  FileFlag15Value: byte absolute FileFlag15;
  UIFlag43Value: byte absolute UIFlag43;
  UIFlag44Value: byte absolute UIFlag44;
  InfoBuf213Value: byte absolute InfoBuf213;
  InfoFlag170Value: byte absolute InfoFlag170;
  HostBuf5Value: byte absolute HostBuf5;
  HostBuf6Value: byte absolute HostBuf6;
  FidoBuf9Value: byte absolute FidoBuf9;
  FidoBuf12Value: byte absolute FidoBuf12;
  UIFlag45Value: byte absolute UIFlag45;
  KeysFlag21Value: byte absolute KeysFlag21;
  HostFlag2Value: byte absolute HostFlag2;
  ConfFlag54Value: byte absolute ConfFlag54;
  ConfFlag55Value: byte absolute ConfFlag55;
  ConfFlag56Value: byte absolute ConfFlag56;
  MainFlag18Value: byte absolute MainFlag18;
  ConfFlag5Ch: char absolute ConfFlag5;
  ConfFlag6Ch: char absolute ConfFlag6;
  RegFFlag2Ch: char absolute RegFFlag2;
  ConfFlag57Ch: char absolute ConfFlag57;
  DialBuf39View: file absolute DialBuf39;
  ConfBuf10View: file absolute ConfBuf10;
  UINum14View: shortint absolute UINum14;
  FileNum3Index: integer absolute FileNum3;
  LastKeyIndex: integer absolute LastKey;
  SwapBytesIndex: integer absolute SwapBytes;
  DialNum3Index: integer absolute DialNum3;
  CpuPNumIndex: integer absolute CpuPNum;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UINum17Index: integer absolute UINum17;
  HostNum2Index: integer absolute HostNum2;
  HostNum3Index: integer absolute HostNum3;
  DosStatus: integer absolute DosError;                           { DOS result code }
  SwapBytesCount: longint absolute SwapBytes;
  HostLongCount: longint absolute HostLong;
  FidoLong3Count: longint absolute FidoLong3;
  InfoLong5Count: longint absolute InfoLong5;
  HostNum2Count: longint absolute HostNum2;
  PhonLong17Count: longint absolute PhonLong17;
  DialLongCount: longint absolute DialLong;
  HostLong2Count: longint absolute HostLong2;
  DialLong2Count: longint absolute DialLong2;
  HelpLong2Count: longint absolute HelpLong2;
  ConfLong2Count: longint absolute ConfLong2;
  HostFlagFlag: boolean absolute HostFlag;
  SwapBytesPtr: pointer absolute SwapBytes;
  HostLongPtr: pointer absolute HostLong;
  FidoLong3Ptr: pointer absolute FidoLong3;
  BlankFieldText: string absolute BlankField;
  HostBuf4View: TStr30 absolute HostBuf4;
  StarFlag6Text: string absolute StarFlag6;
  DialFlag22Text: string absolute DialFlag22;
  ModeBuf17Text: string absolute ModeBuf17;
  ModeBuf23Text: string absolute ModeBuf23;
  ModeBuf24Text: string absolute ModeBuf24;
  ModeBuf25Text: string absolute ModeBuf25;
  ModeBuf26Text: string absolute ModeBuf26;
  SetuBuf20Text: string absolute SetuBuf20;
  InfoFlag71Text: string absolute InfoFlag71;
  InfoBuf213View: TStr79 absolute InfoBuf213;
  InfoFlag170View: TStr79 absolute InfoFlag170;
  HostBuf5View: TStr79 absolute HostBuf5;
  HostBuf6View: TStr79 absolute HostBuf6;
  FidoBuf9View: TStr79 absolute FidoBuf9;
  HostBuf3View: TStr80 absolute HostBuf3;
  UserBuf11Text: string absolute UserBuf11;
  UserBuf12Text: string absolute UserBuf12;
  UserBuf13Text: string absolute UserBuf13;
  UserBuf14Text: string absolute UserBuf14;
  UserBuf15Text: string absolute UserBuf15;
  UserBuf16Text: string absolute UserBuf16;
  UserBuf19Text: string absolute UserBuf19;
  InfoBuf141Text: string absolute InfoBuf141;
  InfoBuf143Text: string absolute InfoBuf143;
  InfoBuf145Text: string absolute InfoBuf145;
  HostBuf4Text: string absolute HostBuf4;
  FileFlag15Text: string absolute FileFlag15;
  FileFlag16Text: string absolute FileFlag16;
  InfoBuf213Text: string absolute InfoBuf213;
  InfoFlag170Text: string absolute InfoFlag170;
  HostBuf5Text: string absolute HostBuf5;
  HostBuf6Text: string absolute HostBuf6;
  FidoBuf9Text: string absolute FidoBuf9;
  FidoBuf12Text: string absolute FidoBuf12;
  FidoFlag14Text: string absolute FidoFlag14;
  ProgBuf2Text: string absolute ProgBuf2;
  DialBuf39File: text absolute DialBuf39;
  LastKeyWord: word absolute LastKey;
  SetuNum5Word: word absolute SetuNum5;
  ModeNumWord: word absolute ModeNum;
  ConfNum7Word: word absolute ConfNum7;
  ConfNum8Word: word absolute ConfNum8;
  EmsiNum3Word: word absolute EmsiNum3;
  HostNum3Word: word absolute HostNum3;
  EmsiNum4Word: word absolute EmsiNum4;
  EmsiNum5Word: word absolute EmsiNum5;
  EmsiNum6Word: word absolute EmsiNum6;
  EmsiNum3View: TByteArray12 absolute EmsiNum3;
  ConfBuf11View: TByteArray43 absolute ConfBuf11;
{$F+}
{ Fold the text to upper case. }
function UpperHostModeFax: boolean;
begin
  UpperHostModeFax := false;
  if ((UserFlag3Value<>0) and ((pos(TermUtilFindText(UserBuf16Text), UpperString(StarFlag6Text))<>0) or (pos('+FCON',
  StarFlag6Text)<>0))) then
  begin
    TermUtilClearBuffer;
    if (InfoFlag99Value<>0) then
      RunFaxRecv
    else
      RunExternalProgram('', UserBuf19Text, 0, 0, 1);
    UpperHostModeFax := true;
  end;
end;
{ Call the host session. }
procedure RunHostMode;
var Val5: byte;
  Val6: byte;
  Val7: byte;
  Val8: byte;
  Val9: byte;
  Temp5: boolean absolute Val9;
  Val10: byte;
  Temp6: TVariantFieldRec;
  Temp7: TStr46;
  Temp8: string absolute Temp7;
  Val11: byte;
  { Set the host session. }
  procedure SetHostMode;
  begin
    if (Val9<>0) then
      PutString(SwapBytesPtr, #12);
    ClearWindow;
    Val5 := 0;
    InfoFlag169Value := 0;
  end;
  { Scan the host session. }
  procedure ScanHostMode;
  begin
    ScanWinPick;
    if (Val9<>0) then
    begin
      while TermUtilCopyData(RegFFlag2Value) do
      begin
      end;
      TermUtilClearBuffer;
    end;
  end;
  { Return the host session. }
  function GetHostMode: boolean;
  begin
    GetHostMode := ((KeyReady<>0) or (UILong2View(SwapBytesCount)<>0));
  end;
  { Allow for the width of the current screen. }
  function DrawHostMode(Val12: byte): integer;
  begin
    LastKeyIndex := 0;
    while (LastKeyIndex=0) do
    begin
      if ((KeyReady=0) and ((Val9<>0) and (not GetApCom3(DialNum3Index, SwapBytesIndex)))) then
      begin
        if (InfoFlag98Value<>0) then
          ShowTermUtilTransfer(3);
        ReportDialogsCarrier2(0);
        LastKeyIndex := 291;
      end;
      if (LastKeyIndex<>291) then
      begin
        if (KeyReady<>0) then
        begin
          LastKeyIndex := ReadKeyCode;
          if (LastKeyIndex=292) then
            ShellInDirectory(SetuBuf20Text)
          else
          begin
            if (LastKeyIndex=277) then
            begin
              WriteColourAt((ScreenColsValue - 10), (ScreenRowsValue - 2), ConfFlag37Value, '         ');
              MainFlag18Value := ConfFlag35Value;
              SetHostMode;
              ShowTermUIScreen(1);
              LastKeyIndex := 0;
              while (LastKeyIndex<>277) do
              begin
                while (KeyReady<>0) do
                begin
                  LastKeyIndex := ReadKeyCode;
                  if (LastKeyIndex<>277) then
                    PositionTermUtil3(LastKeyValue);
                end;
                while TermUtilCopyData(RegFFlag2Value) do
                  PositionTermUtil4(RegFFlag2Value);
              end;
              PutString(SwapBytesPtr, '**EMSI_TCH3C60'#13);
              ShowTermUIScreen(0);
              WaitTicks(50);
              TermUtilClearBuffer;
              ScanHostMode;
              LastKeyIndex := 13;
            end;
          end;
        end
        else
        begin
          if (UILong2View(SwapBytesCount)<>0) then
          begin
            RegFLongView(SwapBytesCount, RegFFlag2Value);
            LastKeyIndex := RegFFlag2Value;
          end;
        end;
      end;
    end;
    if (Val12<>0) then
      LastKeyWord := GetWinPick10(LastKeyIndex);
    DrawHostMode := LastKeyIndex;
  end;
  { Write host text. }
  procedure WriteHostText(Val12: string);
  begin
    write(Val12);
    if (Val9<>0) then
      PutString(SwapBytesPtr, Val12);
  end;
  { Send host mode. }
  procedure SendHostMode;
  begin
    Val5 := 0;
    WriteHostText(#13'Press ENTER to continue');
    DrawHostMode(0);
    WriteHostText(#13#10);
  end;
  { Remove characters from the string. }
  function SendHostMode2(var QC: openstring; QA: byte; Val12: byte): integer;
  var Val13: byte;
    Temp9: char absolute Val13;
  begin
    Val13 := 0;
    WriteHostText(QC);
    if (QA<byte(QC[0])) then
      QA := byte(QC[0]);
    repeat
      LastKeyIndex := DrawHostMode(0);
      if (LastKeyIndex<>291) then
      begin
        Val13 := LastKeyValue;
        if (Val6<>0) then
          Val13 := UpperCode(Val13);
        if (Val13=8) then
        begin
          if (byte(QC[0])>0) then
          begin
            delete(QC, byte(QC[0]), 1);
            if (DialFlag33Value<>0) then
              WriteHostText(#8)
            else
              WriteHostText(#8' '#8);
          end;
        end;
        if (Val13=0) then
        begin
          Val13 := ReadKeyChar;
          Val13 := 0;
        end;
        if ((Val13 in [32..255]) and (byte(QC[0])<QA)) then
        begin
          QC := QC+Temp9;
          if (Val12<>0) then
            WriteHostText('.')
          else
            WriteHostText(Temp9);
        end;
      end;
    until ((byte(QC[0])>=QA) or ((Val13=13) or (LastKeyIndex=291)));
  end;
  { Send host mode. }
  procedure SendHostMode3;
  begin
    if (Val5>20) then
    begin
      if (Val5=255) then exit;
      Val5 := 0;
      WriteHostText(#13'More (Y/n/=)');
      LastKeyIndex := DrawHostMode(1);
      WriteHostText(#13'            '#13);
      case LastKeyIndex of
        78:
          InfoFlag169Value := 1;
        61:
          Val5 := 255;
      end;
      WriteHostText(#13);
    end
    else
      inc(Val5);
    if (LastKeyIndex<>291) then
      LastKeyIndex := 0;
  end;
  { Start the directory search. }
  procedure HostModeFindFileDirectory(Val12: TStr79);
  var Temp10: TVariantFieldRec2;
  begin
    inc(ConfNum7Index);
    if (ConfNum7Word>4) then
      ConfNum7Index := 1;
    WriteHostText(#13+BusySpinnerBuffer[ConfNum7Index]);
    findfirst(Val12+'\'+FileFlag16Text, 63, SearchRec(ConfBuf11View));
    while ((DosStatus=0) and (InfoFlag169Value=0)) do
    begin
      if ((HostFlag2Value and 16)=16) then
        WriteHostText(#13'     DIRECTORY  '+Val12+'\'+FidoFlag14Text+#13#10)
      else
        WriteHostText(#13+StrUtilCopyText3(HelpLong2Count, 14)+'  '+Val12+'\'+FidoFlag14Text+#13#10);
      SendHostMode3;
      findnext(SearchRec(ConfBuf11View));
    end;
    findfirst(Val12+'\*.*', 63, SearchRec(Temp10.Temp3));
    while ((DosStatus=0) and (not GetHostMode)) do
    begin
      if ((Temp10.Temp4<>'.') and ((Temp10.Temp4<>'..') and ((Temp10.Val2 and 16)=16))) then
        HostModeFindFileDirectory(Val12+'\'+Temp10.Temp4);
      findnext(SearchRec(Temp10.Temp3));
    end;
  end;
  { Display the text with its screen attribute. }
  procedure DrawHostMode2(Val12: string);
  begin
    WriteColourAt(4, 6, ConfFlag35Value, PadRight(copy(Val12, 1, 27), 27));
  end;
  { Mark the start of the interval. }
  function TimeHostModeModem(Val12: byte): boolean;
  var Val14: byte;
    Val13: byte;
  begin
    StartClock(6);
    while (TermUtilCopyData(RegFFlag2Value) and (ElapsedSecs(6)<5)) do
    begin
    end;
    TermUtilClearBuffer;
    TimeHostModeModem := false;
    Val14 := 0;
    Val13 := 0;
    if (Val12<>0) then
      DrawHostMode2('Initialising modem');
    while ((Val13<5) and ((Val14=0) and (KeyReady=0))) do
    begin
      inc(Val13);
      if ((Val13>1) and (Val12<>0)) then
        DrawHostMode2('Initialise failure (#'+LongStr((Val13 - 1))+')');
      TermUtilClearBuffer;
      UpperTermUtilDial(UserBuf11Text, 0);
      write(chr(13));
      if (UserFlag3Value<>0) then
      begin
        WaitTicks(50);
        PutString(SwapBytesPtr, 'AT+FCLASS=2'#13);
        WaitTicks(20);
        PutString(SwapBytesPtr, 'AT+FCR=1'#13);
        WaitTicks(20);
        PutString(SwapBytesPtr, 'AT+FBOR=0'#13);
        WaitTicks(20);
        PutString(SwapBytesPtr, 'AT+FAA=1'#13);
        WaitTicks(20);
        PutString(SwapBytesPtr, 'AT+FDCC=1,2,0,2,0,0,0,4'#13);
        WaitTicks(20);
        UpperTermUtilDial(UserBuf15Text, 0);
        write(chr(13));
      end;
      StartClock(6);                                                    { Mark the start of the interval. }
      while ((ElapsedSecs(6)<5) and ((Val14=0) and (KeyReady=0))) do
      begin
        while (TermUtilCopyData(RegFFlag2Value) and (ElapsedSecs(6)<4)) do
          write(RegFFlag2Ch);
        if (pos(GetTermUtil2(ModeBuf24Text), UpperString(StarFlag6Text))<>0) then
        begin
          TimeHostModeModem := true;
          Val14 := 1;
        end;
      end;
    end;
  end;
  { Mark the start of the interval. }
  function ReportHostModePassword(Val12: byte): boolean;
  begin
    ReportHostModePassword := false;
    RunTermUtil2('Callback in progress, calling '+PString(@UserBuf29Buffer[Val12].f)^);
    SetHostMode;
    WriteHostText('Call back in progress, be ready to pick up the phone'#13#10);
    WaitTicks(200);
    ReportDialogsCarrier2(0);
    UpperTermUtilDial(ModeBuf25Text, 0);
    WaitTicks(100);
    ReportDialogsCarrier3(0, ModeFlag4Value);
    WaitTicks(100);
    if GetApCom3(DialNum3Index, SwapBytesIndex) then
    begin
      ShowErrorMessage('The carrier is still high or could not initialize modem', 1);
      RunTermUtil2('Aborted');
    end
    else
    begin
      FlushInBuffer(DialNum3Index, SwapBytesIndex);
      WaitTicks(200);
      StartClock(8);
      UpperTermUtilDial(PString(@ModeBuf15Buffer[UserFlag15Buffer[Val12].f].f)^+PString(@UserBuf29Buffer[Val12].f)^+
  ModeBuf17Text, 0);
      write('Aborting in ');
      while ((ModeNumWord>ElapsedSecs(8)) and ((not GetApCom3(DialNum3Index, SwapBytesIndex)) and (LastKeyIndex<>27))) do
      begin
        MoveCursor(14, CursorRow);
        write(NumberField((ModeNumWord - ElapsedSecs(8)), 3));
        ScanMenuFmt(100);
        if (KeyReady<>0) then
          LastKeyIndex := ReadKeyCode;
      end;
      LastKeyIndex := 0;
      if GetApCom3(DialNum3Index, SwapBytesIndex) then
      begin
        RunTermUtil2('Got carrier');
        WaitTicks(200);
        TermUtilClearBuffer;
        FlushInBuffer(DialNum3Index, SwapBytesIndex);
        SetHostMode;
        WriteHostText('Terminate callback procedure in progress'#13#10#10);
        WriteHostText('Password: ');
        FileFlag15Value := 0;
        TermUtilClearBuffer;
        SendHostMode2(FileFlag15Text, 30, 1);
        if (UpperString(FileFlag15Text)=UpperString(PString(@UserNum2Buffer[Val12].f)^)) then
          ReportHostModePassword := true
        else
        begin
          RunTermUtil2('Wrong password, disconnecting');
          WriteHostText(#13#10#10'Sorry wrong password, try again, aborting callback'#13#10);
          WaitTicks(200);
          ReportDialogsCarrier2(0);
          exit;
        end;
        RunTermUtil2('Password matched');
      end
      else
        RunTermUtil2('No connection, aborting');
    end;
  end;
  { Send host mode protocol. }
  function SendHostModeProtocol(var Val12): boolean;
  var Val14: byte;
  begin
    SendHostModeProtocol := false;
    byte(Val12) := 255;
    SetHostMode;
    WriteHostText(#13#10#10'Choose protocol ?'#13#10#10);
    for ConfNum7Index := 1 to 9 do
    begin
      if ((ProtFlag20Buffer[ConfNum7Index].f<>0) or (ConfNum7Index=1)) then
        WriteHostText('('+ProtFlag21Buffer2[ConfNum7Index].f+') '+GetDialogsProtocol(ConfNum7Value)+#13#10);
    end;
    LastKeyWord := GetWinPick10(DrawHostMode(1));
    if (LastKeyIndex=13) then exit;
    Val14 := LastKeyValue;
    for ConfNum7Index := 1 to 9 do
    begin
      if (((ProtFlag20Buffer[ConfNum7Index].f<>0) or (ConfNum7Index=1)) and (Val14=ProtFlag21Buffer[ConfNum7Index].f))
  then
      begin
        byte(Val12) := ConfNum7Value;
        ConfNum7Index := 9;
      end;
    end;
    if (byte(Val12)<>255) then
      SendHostModeProtocol := true;
  end;
  { Host mode get directory drive. }
  procedure HostModeGetDirectoryDrive;
  var Temp11: TVariantFieldRec3;
    Buf5: array[1..24] of byte;
    Buf6: array[3..32759] of byte absolute Buf5;
  begin
    for HostNum2Count := 3 to 26 do
    begin
      PhonLong17Count := (longint(1) shl HostNum2Count);
      if ((InfoLong5Count and PhonLong17Count)<>0) then
      begin
        if (DriveCapacity(HostNum2Value)<>(-1)) then
          Buf6[HostNum2Index] := 1
        else
          Buf6[HostNum2Index] := 0;
      end;
    end;
    SetHostMode;
    WriteHostText('Drive  Size          Free  Current dir'#13#10#10);
    InfoFlag169Value := 0;
    IrqPFlag2Value := 0;
    NodeNum2Value := 0;
    for ConfNum7Index := 3 to 26 do
    begin
      if NumFmtCallDos2(ConfNum7Value) then
      begin
        HostNumValue := (ConfNum7Index - 1);
        SetNumFmt(NumFmtCallDos6, Temp11.Val3);
        HostNum2Count := (((Temp11.Val4 + (longint(Temp11.Val3) * 60)) * 75) * word(NumFmtCallDos5(0)));
        getdir(ConfNum7Value, FileFlag15Text);
        WriteHostText(PadRight('  '+chr((ConfNum7Index + 64))+'  CD-ROM  App. '+NumberField((HostNum2Count div 1000000),
  4)+' MB', 27)+
  FileFlag15Text+#13#10);
      end
      else
      begin
        if ((Buf6[ConfNum7Index]<>0) and (DriveCapacity(ConfNum7Value)<>(-1))) then
        begin
          FileFlag15Text := '  '+chr((ConfNum7Index + 64))+' ';
          if (DriveCapacity(ConfNum7Value)=1) then
          begin
            FileFlag15Text := FileFlag15Text+'>1 Giga';
            IrqPFlag2Value := 1;
          end
          else
            FileFlag15Text := FileFlag15Text+'  '+NumberField((DriveCapacity(ConfNum7Value) div 1000000), 4)+'M';
          if (DriveFree(ConfNum7Value)=1) then
          begin
            FileFlag15Text := FileFlag15Text+'       >1 Giga';
            NodeNum2Value := 1;
          end
          else
            FileFlag15Text := FileFlag15Text+StrUtilCopyText3(DriveFree(ConfNum7Value), 14);
          getdir(ConfNum7Value, InfoBuf213View);
          FileFlag16Text := AddBackslash(InfoBuf213Text)+'.';
          if CanonicalPath(FileFlag16Text) then
            InfoBuf213View := FileFlag16Text;
          FileFlag15Text := FileFlag15Text+'  '+InfoBuf213Text;
          WriteHostText(FileFlag15Text+#13#10);
        end;
      end;
    end;
    HostNum2Count := 0;
    PhonLong17Count := 0;
    for ConfNum7Index := 3 to 26 do
    begin
      if (Buf6[ConfNum7Index]<>0) then
      begin
        DialLongCount := DriveCapacity(ConfNum7Value);
        HostLong2Count := DriveFree(ConfNum7Value);
        inc(HostNum2Count, DialLongCount);
        inc(PhonLong17Count, HostLong2Count);
        Buf6[ConfNum7Index] := 0;
        for ConfNum8Index := 3 to 26 do
        begin
          if ((Buf6[ConfNum8Index]<>0) and (DriveFree(ConfNum8Value)=HostLong2Count)) then
            Buf6[ConfNum8Index] := 0;
        end;
      end;
    end;
    FileFlag15Text := 'Total:  ';
    if (IrqPFlag2Value<>0) then
      FileFlag15Text := FileFlag15Text+'>1 Giga   '
    else
      FileFlag15Text := FileFlag15Text+NumberField((HostNum2Count div 1000000), 5)+'M';
    FileFlag15Text := FileFlag15Text+'   Free:  ';
    if (NodeNum2Value<>0) then
      FileFlag15Text := FileFlag15Text+'>1 Giga'
    else
      FileFlag15Text := FileFlag15Text+StrUtilCopyText3(PhonLong17Count, 14);
    WriteHostText(#10+FileFlag15Text+#13#10);
    if ((IrqPFlag2Value<>0) or (NodeNum2Value<>0)) then
      WriteHostText('(OS fails to report larger than 1 Giga)'#13#10);
    SendHostMode;
  end;
  { Using the hostmode settings and help. }
  procedure HostModeFindFileFiles;
  var Num7: word;
    Idx: integer absolute Num7;
    Val14: byte absolute Num7;
    Val13: byte;
    Val15: byte;
    Val16: byte;
  begin
    TermUtilClearBuffer;
    RunTermUtil2('User online');
    WriteColourAt(1, ScreenRowsValue, ConfFlag37Value, PadRight('Alt-H Hangup  Alt-Y Toggle chatter  Alt-J DOS',
  ScreenColsValue));
    OpenWindow(1, 3, ScreenColsValue, (ScreenRowsValue - 2), ConfFlag33Value, ConfFlag35Value, 0, 0, ConfFlag34Value, '');
    RunWindows3;
    SetHostMode;
    if TermUtilFindFile('WELCOME.ASC') then
      assign(DialBuf39File, InfoFlag71Text+'WELCOME.ASC')
    else
      assign(DialBuf39File, 'WELCOME.ASC');
    reset(DialBuf39File);
    if (ioresult=0) then
    begin
  {$I+}    while (not eof(DialBuf39File)) do{$I-}
      begin
        {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
        WriteHostText(FileFlag15Text+#13#10);
      end;
      close(DialBuf39File);
      UINum17Index := ioresult;
    end;
    WriteHostText('Welcome to Terminate '+BlankFieldText+' hostmode'+#13#10);
    WriteHostText(RepeatChar(SetuFlag23Value, 35)+#13#10#13#10);
    if (DialFlag15Value=3) then
      WriteHostText('Unregistered evaluation copy'#13#10);
    Num7 := 65535;
    Val13 := 0;
    LastKeyIndex := 0;
    while ((Val13<3) and ((Idx<0) and (LastKeyIndex<>291))) do
    begin
      FileFlag15Value := 0;
      while ((FileFlag15Value=0) and (LastKeyIndex<>291)) do
      begin
        WriteHostText(#13#10'Name    : ');
        TermUtilClearBuffer;
        SendHostMode2(FileFlag15Text, 30, 0);
        RunTermUtil2('Name entered: '+FileFlag15Text);
      end;
      FileFlag16Text := FileFlag15Text;
      if (HostFlagValue<>0) then
        Idx := 0;
      for ConfNum7Index := 1 to 10 do
      begin
        if (UpperString(FileFlag15Text)=UpperString(PString(@UserBuf24Buffer[ConfNum7Index].f)^)) then
          Idx := ConfNum7Index;
      end;
      if ((HostFlagValue=0) and (Idx=0)) then
        WriteHostText(#13#10'This is a closed system, you must have a username'#13#10);
      inc(Val13);
    end;
    if ((Idx<0) or (LastKeyIndex=291)) then
    begin
      RunTermUtil2('Closed system, disconnecting');
      if (LastKeyIndex<>291) then
        WriteHostText(#13#10'Sorry this is a closed system, you must have a username and a password'#13#10);
      WaitTicks(100);
      if (Val9<>0) then
        ReportDialogsCarrier2(0);
      CloseWindow;
      exit;
    end
    else
    begin
      Val10 := 0;
      if (Idx>0) then
      begin
        if (UserNum2Buffer[Idx].f=0) then
        begin
          InfoBuf213View := 'No password defined for this user, disconnecting';
          RunTermUtil2(InfoBuf213Text);
          WriteHostText(#13#10+InfoBuf213Text+#13#10);
          WaitTicks(100);
          if (Val9<>0) then
            ReportDialogsCarrier2(0);
          CloseWindow;
          exit;
        end;
        Val13 := 0;
        InfoFlag169Value := 0;
        repeat
          FileFlag15Value := 0;
          while ((FileFlag15Value=0) and (LastKeyIndex<>291)) do
          begin
            WriteHostText(#13#10'Password: ');
            TermUtilClearBuffer;
            SendHostMode2(FileFlag15Text, 30, 1);
          end;
          if (UpperString(FileFlag15Text)=UpperString(PString(@UserNum2Buffer[Idx].f)^)) then
            InfoFlag169Value := 1;
          inc(Val13);
        until ((InfoFlag169Value<>0) or (Val13>2));
        if ((Val13=3) or (LastKeyIndex=291)) then
        begin
          RunTermUtil2('Password error, disconnecting');
          WriteHostText(#13#10'Disconnecting'#13#10);
          WaitTicks(100);
          if (Val9<>0) then
            ReportDialogsCarrier2(0);
          CloseWindow;
          exit;
        end;
        if ((UserFlag14Buffer[Idx].f<>0) and (not ReportHostModePassword(Val14))) then
        begin
          if (Val9<>0) then
            ReportDialogsCarrier2(0);
          CloseWindow;
          exit;
        end;
        Val10 := UserFlag13Buffer[Idx].f;
      end;
      if (Val10<>0) then
      begin
        WriteHostText(#13#10'Welcome supervisor, you have total access to this computer'#13#10);
        RunTermUtil2('Supervisor status');
      end
      else
      begin
        WriteHostText(#13#10'Welcome you have normal access'#13#10);
        RunTermUtil2('Normal status');
      end;
      WriteHostText('Lastcaller: '+HostBuf4Text);
      HostBuf4View := FileFlag16Text;
      TermUtilAssignFile3(0);
    end;
    if ((Val9<>0) and ((InfoFlag6Value<>0) and (Val10<>0))) then
    begin
      WriteHostText(#13#10#10'!!! Supervisor access is only available in Terminate PROFESSIONAL !!!'#13#10);
      Val10 := 0;
    end;
    Temp6.Temp := AddBackslash(fexpand(UserBuf12Text));
    Temp7 := AddBackslash(fexpand(UserBuf13Text));
    repeat
      WriteHostText(#13#10#13#10'Options   : (C)hat  (M)essage  (F)iles  (T)ype  (D)ownload  (U)pload  (G)oodbye'#13#10);
      if (Val10<>0) then
      begin
        WriteHostText('Supervisor: (E)rase (H)D-free  (L)ocate (R)ead  (S)hutdown  (N)ew dir (I)nfo-HD'#13#10);
        WriteHostText('            (1) '+PadRight(InfoBuf141Text, 15)+'(2) '+PadRight(InfoBuf143Text, 13)+'(3) '+
  InfoBuf145Text+#13#10);
        WriteHostText(#13#10'Path      : '+Temp6.Temp2+#13#10);
      end;
      WriteHostText(#13#10'Command   : ');
      LastKeyIndex := DrawHostMode(1);
      case LastKeyWord of
        67:
        begin
          RunTermUtil2('Wants chat');
          WriteColourAt((ScreenColsValue - 10), (ScreenRowsValue - 2), (ConfFlag37Value or 128), 'WANT CHAT');
          MainFlag18Value := 7;
          if (InfoFlag98Value<>0) then
            ShowTermUtilTransfer(0);
          WriteHostText(#13#10'Operator paged'#13#10);
        end;
        77:
        begin
          SetHostMode;
          WriteHostText('Enter up to 10 lines of text, empty line to stop'#13#10#13#10);
          fillchar(InfoBuf213Value, 800, 0);
          ConfNum7Index := 0;
          InfoFlag169Value := 0;
          repeat
            inc(ConfNum7Index);
            WriteHostText(NumberField(ConfNum7Word, 2)+' > ');
            SendHostMode2(InfoBuf212Buffer2[ConfNum7Index], 70, 0);
            WriteHostText(#13#10);
            if ((ConfNum7Word>1) and ((InfoBuf212Buffer[ConfNum7Index].f=0) or (ConfNum7Index=10))) then
            begin
              WriteHostText(#13#10'(S)ave, (A)bort: ');
              LastKeyIndex := 0;
              repeat
                LastKeyIndex := DrawHostMode(1);
              until ((LastKeyIndex=291) or ((LastKeyIndex=65) or (LastKeyIndex=83)));
              InfoFlag169Value := 1;
            end;
          until ((InfoFlag169Value<>0) or ((LastKeyIndex=291) or (InfoBuf213Value=0)));
          if ((LastKeyIndex=291) or (LastKeyIndex=83)) then
          begin
            RunTermUtil2('Message written');
            WriteHostText(#13#10'Saving'#13#10);
            TermUtilAssignFile2(ProgBuf2Text+'HOSTMODE.MSG', 1);
            {$I+}writeln(DialBuf39File, #13#10+MenuFmtReadDate+' '+MenuFmtReadTime2+' Message from '+HostBuf4Text); {$I-}
            {$I+}writeln(DialBuf39File, RepeatChar(SetuFlag23Value, 79)); {$I-}
            for ConfNum8Word := 1 to (ConfNum7Word - 1) do
            begin
              {$I+}writeln(DialBuf39File, PString(@InfoBuf212Buffer[ConfNum8Index].f)^); {$I-}
            end;
            if ((ConfNum7Index=10) and (FidoBuf12Value<>0)) then
            begin
              {$I+}writeln(DialBuf39File, FidoBuf12Text); {$I-}
            end;
            {$I+}writeln(DialBuf39File, RepeatChar(SetuFlag23Value, 79)); {$I-}
            close(DialBuf39File);
            UINum17Index := ioresult;
          end
          else
            WriteHostText(#13#10'Aborted');
          LastKeyIndex := 0;
        end;
        70:
        begin
          RunTermUtil2('Looked at files in : '+Temp6.Temp2);
          SetHostMode;
          findfirst(Temp6.Temp2+'FILES.BBS', 32, SearchRec(ConfBuf11View));
          UINum17Index := DosStatus;
          if (UINum17Index=0) then
          begin
            WriteHostText(#13#10'FILES.BBS found, show instead (Y/n): ');
            LastKeyIndex := DrawHostMode(1);
            WriteHostText(#13#10#13#10);
            if (LastKeyIndex<>78) then
            begin
              assign(DialBuf39File, Temp6.Temp2+'FILES.BBS');
              reset(DialBuf39File);
              if (ioresult=0) then
              begin
                Val5 := 0;
                InfoFlag169Value := 0;
                InfoBuf213View := RunAnsiAttr2(15);
                InfoFlag170View := RunAnsiAttr2(14);
                HostBuf5View := RunAnsiAttr2(13);
                HostBuf6View := RunAnsiAttr2(10);
                FidoBuf9View := RunAnsiAttr2(11);
                if (Val9=0) then
                begin
                  InfoBuf213Value := 0;
                  InfoFlag170Value := 0;
                  HostBuf5Value := 0;
                  HostBuf6Value := 0;
                  FidoBuf9Value := 0;
                end;
  {$I+}              while ((not eof(DialBuf39File)) and ((InfoFlag169Value=0) and ((LastKeyIndex<>291) and (UILong2View(
  SwapBytesCount)=0)))) do{$I-}
                begin
                  {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
                  if (FileFlag15Value<>0) then
                  begin
                    if (not (UIFlag43Value in [32, 45])) then
                    begin
                      findfirst(Temp6.Temp2+WordAt(FileFlag15Text, 1), 32, SearchRec(ConfBuf11View));
                      if (DosStatus=0) then
                      begin
                        unpacktime(DialLong2Count, DateTime(EmsiNum3View));
                        FileFlag16Text := NumberField(HelpLong2Count, 10)+' '+NumberField(EmsiNum4Word, 2)+DialFlag22Text+
  PString(@MonthAbbrevBuffer[HostNum3Index].f)^+DialFlag22Text+copy(
  LongStr(EmsiNum3Word), 3, 2)+' ';
                        FileFlag15Text := PadRight(FileFlag15Text, 14);
                        insert(FileFlag16Text, FileFlag15Text, 14);
                      end
                      else
                        insert('             Offline ', FileFlag15Text, 14);
                      insert(FidoBuf9Text, FileFlag15Text, 35);
                      insert(HostBuf6Text, FileFlag15Text, 25);
                      insert(HostBuf5Text, FileFlag15Text, 15);
                      insert(InfoFlag170Text, FileFlag15Text, 1);
                    end
                    else
                      FileFlag15Text := InfoBuf213Text+FileFlag15Text;
                  end;
                  WriteHostText(TrimRight(FileFlag15Text)+#13#10);
                  SendHostMode3;
                end;
                close(DialBuf39File);
                UINum17Index := ioresult;
              end
              else
                WriteHostText(#13#10'Unable to open FILES.BBS'#13#10);
            end
            else
              UINum17Index := 1;
          end;
          if (UINum17Index<>0) then
          begin
            findfirst(Temp6.Temp2+'DESCRIPT.ION', 34, SearchRec(ConfBuf11View));
            UINum17Index := DosStatus;
            if (UINum17Index=0) then
            begin
              WriteHostText(#13#10'DESCRIPT.ION found, show instead (Y/n): ');
              LastKeyIndex := DrawHostMode(1);
              WriteHostText(#13#10#13#10);
              if (LastKeyIndex<>78) then
              begin
                assign(DialBuf39File, Temp6.Temp2+'DESCRIPT.ION');
                reset(DialBuf39File);
                if (ioresult=0) then
                begin
                  Val5 := 0;
                  InfoFlag169Value := 0;
                  if (Val9=0) then
                  begin
                    InfoBuf213Value := 0;
                    InfoFlag170Value := 0;
                    HostBuf5Value := 0;
                    HostBuf6Value := 0;
                    FidoBuf9Value := 0;
                  end;
  {$I+}                while ((not eof(DialBuf39File)) and ((InfoFlag169Value=0) and ((LastKeyIndex<>291) and (
  UILong2View(SwapBytesCount)=0)))) do{$I-}
                  begin
                    {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
                    if (FileFlag15Value<>0) then
                    begin
                      findfirst(Temp6.Temp2+WordAt(FileFlag15Text, 1), 32, SearchRec(ConfBuf11View));
                      if (DosStatus=0) then
                      begin
                        unpacktime(DialLong2Count, DateTime(EmsiNum3View));
                        FileFlag16Text := NumberField(HelpLong2Count, 10)+' '+NumberField(EmsiNum4Word, 2)+DialFlag22Text+
  PString(@MonthAbbrevBuffer[HostNum3Index].f)^+DialFlag22Text+copy(
  LongStr(EmsiNum3Word), 3, 2)+' ';
                        FileFlag15Text := PadRight(FileFlag15Text, 14);
                        ConfNum7Index := 1;
                        while (FileFlag15Buffer[ConfNum7Index]<>32) do
                          inc(ConfNum7Index);
                        FileFlag15Text := PadRight(copy(WordAt(FileFlag15Text, 1), 1, 13), 13)+FileFlag16Text+copy(
  FileFlag15Text, (ConfNum7Index + 1), 255);
                      end;
                    end;
                    WriteHostText(TrimRight(FileFlag15Text)+#13#10);
                    SendHostMode3;
                  end;
                  close(DialBuf39File);
                  UINum17Index := ioresult;
                end
                else
                  WriteHostText(#13#10'Unable to open FILES.BBS'#13#10);
              end
              else
                UINum17Index := 1;
            end;
          end;
          if (UINum17Index<>0) then
          begin
            WriteHostText(#13#10'Wildcard, (RETURN = *.*) : ');
            TermUtilClearBuffer;
            FileFlag15Value := 0;
            Val6 := 1;
            SendHostMode2(FileFlag15Text, 12, 0);
            Val6 := 0;
            WriteHostText(#13#10#10);
            if ((FileFlag15Value=0) or (FileFlag15Text='*')) then
              FileFlag15Text := '*.*'
            else
            begin
              if GetStrUtil8([58, 92], FileFlag15Text) then
                FileFlag15Text := '*.*';
            end;
            findfirst(Temp6.Temp2+FileFlag15Text, 63, SearchRec(ConfBuf11View));
            InfoFlag169Value := 0;
            Val5 := 0;
            while ((DosStatus=0) and ((InfoFlag169Value=0) and ((LastKeyIndex<>291) and (UILong2View(SwapBytesCount)=
  0)))) do
            begin
              unpacktime(DialLong2Count, DateTime(EmsiNum3View));
              if ((HostNum3Word>=1) and (HostNum3Word<=12)) then
                FileFlag15Text := '   '+NumberField(EmsiNum4Word, 2)+'-'+PString(@MonthAbbrevBuffer[HostNum3Index].f)^+'-'+
  copy(LongStr(EmsiNum3Word), 3, 2)+' '+
  NumberField(EmsiNum5Word, 2)+':'+ZeroPad(EmsiNum6Word, 2)
              else
                FileFlag15Value := 0;
              if ((HostFlag2Value and 16)=16) then
                WriteHostText(PadRight(FidoFlag14Text, 14)+'             '+FileFlag15Text+'  DIRECTORY'+#13#10)
              else
                WriteHostText(PadRight(FidoFlag14Text, 14)+NumberField(HelpLong2Count, 13)+FileFlag15Text+#13#10);
              findnext(SearchRec(ConfBuf11View));
              SendHostMode3;
            end;
          end;
          if (LastKeyIndex<>291) then
            SendHostMode;
        end;
        84:
        begin
          FileFlag15Value := 0;
          WriteHostText(#13#10'File to type : ');
          Val6 := 1;
          SendHostMode2(FileFlag15Text, 46, 0);
          Val6 := 0;
          WriteHostText(#13#10);
          if (Val10=0) then
            assign(DialBuf39File, Temp6.Temp2+TrimChars(FileFlag15Text, [58, 92]))
          else
          begin
            if ((pos(':', FileFlag15Text)<>0) or (pos(':', FileFlag15Text)<>0)) then
              assign(DialBuf39File, FileFlag15Text)
            else
              assign(DialBuf39File, Temp6.Temp2+FileFlag15Text);
          end;
          {$I+}settextbuf(DialBuf39File, HelpBuf8Value, 4096); {$I-}
          reset(DialBuf39File);
          if (ioresult=0) then
          begin
            RunTermUtil2('Typed file : '+Temp6.Temp2+FileFlag15Text);
            Val5 := 0;
            InfoFlag169Value := 0;
  {$I+}          while ((not eof(DialBuf39File)) and ((InfoFlag169Value=0) and ((not TermUtilCopyData(RegFFlag2Value))
  and (KeyReady=0)))) do{$I-}
            begin
              {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
              WriteHostText(FileFlag15Text+#13#10);
              SendHostMode3;
            end;
            close(DialBuf39File);
            UINum17Index := ioresult;
          end
          else
            WriteHostText(#13#10'Could not open file'#13#10);
        end;
        71:
        begin
          WriteHostText(#13#10'Say goodbye (y/N): ');
          LastKeyIndex := DrawHostMode(1);
          if (LastKeyIndex=89) then
          begin
            if (Val9<>0) then
              ReportDialogsCarrier2(0);
            RunTermUtil2('User off-line');
            LastKeyIndex := 291;
          end;
        end;
        85:
        begin
          if SendHostModeProtocol(Val16) then
          begin
            LastKeyIndex := 0;
            if (Val10<>0) then
            begin
              WriteHostText(#13#10#10'Where to put uploads ?'#13#10#10);
              WriteHostText('(1) '+Temp8+#13#10);
              WriteHostText('(2) '+Temp6.Temp2+#13#10);
              LastKeyIndex := DrawHostMode(1);
              case LastKeyIndex of
                49:
                  FileFlag15Text := Temp8;
                50:
                  FileFlag15Text := Temp6.Temp2;
              else
                LastKeyIndex := 4095;
              end;
            end
            else
              FileFlag15Text := Temp8;
            if ((LastKeyIndex<>291) and (LastKeyIndex<>4095)) then
            begin
              SetHostMode;
              if (Val16 in [1..2, 7..9]) then
              begin
                WriteHostText('Protocol: '+GetDialogsProtocol(Val16)+#13#10);
                WriteHostText('Start sending file(s), hold down CTRL-X to abort'#13#10);
                case Val16 of
                  1:
                    ConfFlag48Value := 6;
                  2:
                    ConfFlag48Value := 9;
                  7:
                    ConfFlag48Value := 4;
                  8:
                    ConfFlag48Value := 5;
                  9:
                    ConfFlag48Value := 7;
                end;
                RunXferWin3(DialNum3Index, SwapBytesIndex, 1, ConfFlag48Value, 2, FileFlag15Text);
                DialFlag34Value := 18;
              end
              else
              begin
                WriteHostText('Protocol: '+GetDialogsProtocol(Val16)+#13#10);
                WriteHostText(#13#10'File    : ');
                TermUtilClearBuffer;
                HostBuf3Value := 0;
                SendHostMode2(HostBuf3View, 12, 0);
                if (HostBuf3Value<>0) then
                begin
                  WriteHostText(#13#10#10'Start sending file(s), hold down CTRL-X to abort'#13#10);
                  case Val16 of
                    3:
                      ConfFlag48Value := 8;
                    4:
                      ConfFlag48Value := 0;
                    5:
                      ConfFlag48Value := 2;
                    6:
                      ConfFlag48Value := 3;
                  end;
                  RunXferWin3(DialNum3Index, SwapBytesIndex, 1, ConfFlag48Value, 2, '');
                end;
                DialFlag34Value := 18;
              end;
              FlushInBuffer(DialNum3Index, SwapBytesIndex);
              TermUtilClearBuffer;
            end;
          end;
        end;
        68:
        begin
          if SendHostModeProtocol(Val16) then
          begin
            SetHostMode;
            WriteHostText('Download from current directory, wildcards (*,?) are allowed'#13#10#10);
            FileFlag15Value := 0;
            WriteHostText('Files: ');
            Val6 := 1;
            SendHostMode2(FileFlag15Text, 70, 0);
            Val6 := 0;
            WriteHostText(#13#10#10);
            if (FileFlag15Value<>0) then
            begin
              FileNum3Index := 5000;
              ApAbsPclSetStatus2(FidoLong3Ptr, HostLongValue, FileNum3Index);
              ConfNum7Index := 1;
              HostNum2Count := 0;
              while (WordAt(FileFlag15Text, ConfNum7Value)<>'') do
              begin
                findfirst(Temp6.Temp2+WordAt(FileFlag15Text, ConfNum7Value), 32, SearchRec(ConfBuf11View));
                while (DosStatus=0) do
                begin
                  ApAbsPclSetStatus3(FidoLong3Ptr, HostLongPtr, Temp6.Temp2+FidoFlag14Text);
                  inc(HostNum2Count, HelpLong2Count);
                  WriteHostText(StrUtilCopyText3(HelpLong2Count, 14)+' '+FidoFlag14Text+#13#10);
                  findnext(SearchRec(ConfBuf11View));
                end;
                inc(ConfNum7Index);
              end;
              if ((HostLongCount<>0) and (HostNum2Count>0)) then
              begin
                WriteHostText(#10'Total size : '+StrUtilCopyText3(HostNum2Count, 14)+#13#10);
                WriteHostText(#10'RETURN to start, (G)oodbye after transfer, (A)bort'#13#10#10);
                LastKeyIndex := 0;
                while ((LastKeyIndex<>13) and ((LastKeyIndex<>65) and ((LastKeyIndex<>71) and (LastKeyIndex<>291)))) do
                  LastKeyIndex := DrawHostMode(1);
                Val15 := 0;
                if (LastKeyIndex=71) then
                begin
                  LastKeyIndex := 13;
                  Val15 := 1;
                end;
                if (LastKeyIndex=13) then
                begin
                  WriteHostText('Protocol: '+GetDialogsProtocol(Val16)+#13#10);
                  case Val16 of
                    1:
                      ConfFlag48Value := 6;
                    2:
                    begin
                      ConfFlag48Value := 9;
                      PutString(SwapBytesPtr, 'ZAP');
                    end;
                    3:
                      ConfFlag48Value := 8;
                    4:
                      ConfFlag48Value := 0;
                    5:
                      ConfFlag48Value := 2;
                    6:
                      ConfFlag48Value := 3;
                    7:
                      ConfFlag48Value := 4;
                    8:
                      ConfFlag48Value := 5;
                    9:
                      ConfFlag48Value := 7;
                  end;
                  WriteHostText('Start receiving file(s), hold down CTRL-X to abort'#13#10);
                  RunXferWin3(DialNum3Index, SwapBytesIndex, 0, ConfFlag48Value, 0, '');
                  TermUtilClearBuffer;
                  if (Val15<>0) then
                  begin
                    if (Val9<>0) then
                      ReportDialogsCarrier2(0);
                    LastKeyIndex := 291;
                  end;
                end;
              end;
              FreeApAbsPcl2(FidoLong3Count, HostLongCount, FileNum3Index);
            end;
          end;
        end;
        73:
        begin
          if (Val10<>0) then
            HostModeGetDirectoryDrive;
        end;
        82:
        begin
          if (Val10<>0) then
          begin
            SetHostMode;
            InfoFlag169Value := 0;
            Val5 := 0;
            assign(DialBuf39File, ProgBuf2Text+'HOSTMODE.MSG');
            {$I+}settextbuf(DialBuf39File, HelpBuf8Value, 4096); {$I-}
            reset(DialBuf39File);
            if (ioresult=0) then
            begin
              RunTermUtil2('Reading messages');
  {$I+}            while ((not eof(DialBuf39File)) and (InfoFlag169Value=0)) do{$I-}
              begin
                {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
                WriteHostText(FileFlag15Text+#13#10);
                SendHostMode3;
              end;
              close(DialBuf39File);
              UINum17Index := ioresult;
            end
            else
              WriteHostText(#13#10'No messages'#13#10);
          end;
        end;
        83:
        begin
          if (Val10<>0) then
          begin
            if (UserBuf14Value=0) then
              WriteHostText(#13#10'You must define a password first'#13#10)
            else
            begin
              FileFlag15Value := 0;
              WriteHostText(#13#10'Shutdown password : ');
              Val6 := 1;
              SendHostMode2(FileFlag15Text, 24, 1);
              Val6 := 0;
              if (FileFlag15Text=UpperString(UserBuf14Text)) then
              begin
                if (Val9<>0) then
                  ReportDialogsCarrier2(0);
                RunTermUtil2('System shut down. Terminate terminated.');
                LastKeyWord := 65535;
              end;
            end;
          end;
        end;
        72:
        begin
          if (Val10<>0) then
          begin
            ConfNum7Index := (Temp6.Val - 64);
            if NumFmtCallDos2(ConfNum7Value) then
              FileFlag15Text := 'CD-ROM drive no free space'
            else
            begin
              if (diskfree(ConfNum7Value)<>(-1)) then
              begin
                if (diskfree(ConfNum7Value)=1073725440) then
                  FileFlag15Text := 'More than 1 Giga free'
                else
                  FileFlag15Text := 'Free space: '+StrUtilCopyText3(diskfree(ConfNum7Value), 15)+' bytes';
              end
              else
                FileFlag15Text := 'Drive not found';
            end;
            RunTermUtil2(FileFlag15Text);
            WriteHostText(#13#10+FileFlag15Text+#13#10);
          end;
        end;
        78:
        begin
          if (Val10<>0) then
          begin
            WriteHostText(#13#10'New path  : ');
            FileFlag15Text := Temp6.Temp2;
            Val6 := 1;
            SendHostMode2(FileFlag15Text, 46, 0);
            Val6 := 0;
            if (FileFlag15Text<>Temp6.Temp2) then
            begin
              FileFlag15Text := fexpand(AddBackslash(UpperString(FileFlag15Text)));
              findfirst(FileFlag15Text+'*.*', 63, SearchRec(ConfBuf11View));
              if ((DosStatus=0) or (DosStatus=18)) then
              begin
                Temp6.Temp := FileFlag15Text;
                RunTermUtil2('Change directory : '+Temp6.Temp2);
              end
              else
                WriteHostText(#13#10'Path not found'#13#10);
            end;
          end;
        end;
        69:
        begin
          if (Val10<>0) then
          begin
            WriteHostText(#13#10'Erase     : ');
            FileFlag15Value := 0;
            Val6 := 1;
            SendHostMode2(FileFlag15Text, 46, 0);
            Val6 := 0;
            FileFlag15Text := TrimChars(FileFlag15Text, [58, 92]);
            if (FileFlag15Value<>0) then
            begin
              assign(DialBuf39File, Temp6.Temp2+FileFlag15Text);
              setfattr(DialBuf39View, 32);
              UINum17Index := ioresult;
              if (UINum17Index=0) then
              begin
                erase(DialBuf39View);
                UINum17Index := ioresult;
                if (UINum17Index=0) then
                begin
                  WriteHostText(#13#10'File erased'#13#10);
                  RunTermUtil2('Erased : '+Temp6.Temp2+FileFlag15Text);
                end;
              end;
              if (UINum17Index<>0) then
                WriteHostText(#13#10'Could not erase file'#13#10);
            end;
          end;
        end;
        76:
        begin
          if (Val10<>0) then
          begin
            SetHostMode;
            WriteHostText('Enter wildcard (CONFIG.SYS, D:AUTO*.*, E:HELLO?.TXT). Any key to stop search'#13#10);
            WriteHostText('Wildcard: ');
            FileFlag15Value := 0;
            Val6 := 1;
            SendHostMode2(FileFlag15Text, 14, 0);
            Val6 := 0;
            WriteHostText(#13#10#10);
            if (FileFlag15Value<>0) then
            begin
              RunTermUtil2('Locating : '+FileFlag15Text);
              ConfNum7Index := FileFlag15Value;
              while ((ConfNum7Word>1) and (not (FileFlag15Buffer[(ConfNum7Index - 1)] in [58, 92]))) do
                dec(ConfNum7Index);
              FileFlag16Text := copy(FileFlag15Text, ConfNum7Index, 255);
              ConfNum7Index := 0;
              if ((FileFlag15Value>1) and ((UIFlag43Value in [65..90]) and (UIFlag44Value=58))) then
                HostModeFindFileDirectory(copy(FileFlag15Text, 1, 2))
              else
                HostModeFindFileDirectory(copy(Temp6.Temp2, 1, 2));
              WriteHostText(#13' '#13#10);
            end;
          end;
        end;
        49..51:
        begin
          if (Val10<>0) then
          begin
            ConfNum7Index := (LastKeyIndex - 48);
            if (UserBuf20Buffer[ConfNum7Index].f<>0) then
            begin
              RunTermUtil2('Calling external: '+PString(@UserBuf18Buffer[ConfNum7Index].f)^);
              TermUtilAssignFile3(0);
              if RunExternalProgram('', PString(@UserBuf20Buffer[ConfNum7Index].f)^, 0, 0, 1) then;
            end
            else
              WriteHostText(#13#10'No command defined'#13#10);
          end;
        end;
      end;
      if ((LastKeyIndex<>291) and (word(LastKeyIndex)<>65535)) then
        ScanHostMode;
    until ((LastKeyIndex=291) or (word(LastKeyIndex)=65535));
    if ((LastKeyIndex=291) and (Val9<>0)) then
      ReportDialogsCarrier2(0);
    CloseWindow;
  end;
begin
  Val11 := ConfFlag43Value;
  ConfFlag43Value := 0;
  Val6 := 0;
  LastKeyIndex := 0;
  if (UIFlag45Value<>0) then
    ShowTermUIScreen(0);
  Val8 := KeysFlag21Value;
  KeysFlag21Value := 0;
  Val9 := 1;
  XferNumValue := 0;
  OpenWindow(1, 1, ScreenColsValue, ScreenRowsValue, ConfFlag33Value, ConfFlag35Value, 0, 0, ConfFlag34Value, '');
  RunWindows4;
  WriteColourAt(1, 1, ConfFlag37Value, PadRight(CentreText('Terminate Host Mode', CentreColValue), ScreenColsValue));
  WriteColourAt(1, 2, InfoFlag10Value, RepeatChar(196, ScreenColsValue));
  ProcessWindows2(1, 3, ScreenColsValue, (ScreenRowsValue - 2), 7, SetuFlag24Value);
  WriteColourAt(1, (ScreenRowsValue - 1), InfoFlag10Value, RepeatChar(205, ScreenColsValue));
  DrawWindows(2, 4, 32, 8, ConfFlag33Value, 3, 1);
  DrawWindows(2, 10, 32, 16, ConfFlag33Value, 3, 1);
  DrawWindows(2, 18, 32, 22, ConfFlag33Value, 3, 1);
  DrawWindows((ScreenColsValue - 42), 4, (ScreenColsValue - 1), 22, ConfFlag33Value, 3, 1);
  MainFlag18Value := ConfFlag33Value;
  WriteAt(22, 4, ConfFlag6Ch+' Status '+ConfFlag5Ch);
  ColourRect(23, 4, 30, 4, ConfFlag34Value);
  WriteAt(23, 10, ConfFlag6Ch+' Modem '+ConfFlag5Ch);
  ColourRect(24, 10, 30, 10, ConfFlag34Value);
  WriteAt(24, 18, ConfFlag6Ch+' Time '+ConfFlag5Ch);
  ColourRect(25, 18, 30, 18, ConfFlag34Value);
  WriteAt((ScreenColsValue - 11), 4, ConfFlag6Ch+' System '+ConfFlag5Ch);
  ColourRect((ScreenColsValue - 10), 4, (ScreenColsValue - 3), 4, ConfFlag34Value);
  MainFlag18Value := ConfFlag35Value;
  WriteAt((ScreenColsValue - 40), 5, 'Environment : '+GetTaskEnv(UINum14View)+' ('+PString(
  @CpuNamesBuffer[CpuPNumIndex].f)^+')');
  WriteAt((ScreenColsValue - 40), 6, 'Comm.       : COM'+LongStr(ConfFlag54Value)+','+LongStr(ConfLong2Count)+' '+LongStr(
  ConfFlag55Value)+ConfFlag57Ch+
  LongStr(ConfFlag56Value));
  for ConfNum7Index := 1 to 10 do
  begin
    if (UserFlag13Buffer[ConfNum7Index].f<>0) then
      FileFlag15Text := 'Supervisor'
    else
      FileFlag15Text := 'Normal';
    WriteAt((ScreenColsValue - 40), (ConfNum7Index + 11), PadRight(FileFlag15Text, 11)+YesNo(
  UserFlag14Buffer[ConfNum7Index].f)+'  '+copy(PString(
  @UserBuf24Buffer[ConfNum7Index].f)^, 1, 22));
  end;
  WriteColourAt((ScreenColsValue - 40), 11, ConfFlag36Value, 'Status     Call Username');
  SetWindow(4, 11, 30, 15);
  MoveCursor(1, 1);
  {$I+}writeln(#10#10#10#13); {$I-}
  if (StarFlag5Value<>0) then
  begin
    Temp5 := GetApCom3(DialNum3Index, SwapBytesIndex);
    WaitTicks(50);
    if (GetApCom3(DialNum3Index, SwapBytesIndex)<>Temp5) then
      Val9 := 1;
    HostModeFindFileFiles;
  end
  else
  begin
    if GetApCom3(DialNum3Index, SwapBytesIndex) then
    begin
      FileFlag15Text := 'Carrier is high, logging in';
      RunTermUtil2(FileFlag15Text);
      ShowErrorMessage(FileFlag15Text, 0);
      if (KeyReady<>0) then
        LastKeyIndex := ReadKeyCode;
      if (LastKeyIndex<>27) then
        HostModeFindFileFiles;
    end;
    FileFlag15Value := 0;
    if (LastKeyIndex<>27) then
    begin
      repeat
        SetHelpTopic('HOSTSETT.HLP', '^hUsing the hostmode^n');         { Select help for this screen. }
        StartClock(6);
        WriteColourAt(1, ScreenRowsValue, ConfFlag37Value, PadRight(
  'Esc-Exit  L-Logon  E-Edit messages  O-Open system  Alt-J DOS', ScreenColsValue));
        if ((not TimeHostModeModem(1)) and (KeyReady=0)) then
          ShowErrorMessage('Unable to initialise modem, retrying in 3 minutes', 1);
        DrawHostMode2('Waiting for a call');
        findfirst(ProgBuf2Text+'HOSTMODE.MSG', 32, SearchRec(ConfBuf11View));
        Val7 := 0;
        if (DosStatus=0) then
          Val7 := 1;
        MainFlag18Value := ConfFlag35Value;
        WriteAt((ScreenColsValue - 40), 7, 'Last caller : '+PadRight(copy(HostBuf4Text, 1, 24), 24));
        WriteAt((ScreenColsValue - 40), 8, 'Open system : '+YesNo(HostFlagValue));
        WriteAt((ScreenColsValue - 40), 9, 'Messages    : '+YesNo(Val7));
        WriteAt((ScreenColsValue - 40), 10, 'Fax receive : '+YesNo(UserFlag3Value));
        while ((KeyReady=0) and (not GetApCom3(DialNum3Index, SwapBytesIndex))) do
        begin
          if ((SetuNum5Word>0) and (SetuNum5Word<ElapsedSecs(6))) then
            RunTermUI7;
          FileFlag16Text := MenuFmtReadTime2+' ('+copy(PString(@WeekdayNamesBuffer[MenuFmtReadDate2].f)^, 1, 3)+')  '+
  MenuFmtReadDate;
          if (FileFlag15Text<>FileFlag16Text) then
          begin
            UINum16Value := 0;
            WriteColourAt(5, 20, ConfFlag35Value, FileFlag16Text);
            UINum16Value := 1;
            FileFlag15Text := FileFlag16Text;
          end;
          SetTermUtil6;
          if (UILong2View(SwapBytesCount)<>0) then
          begin
            WaitTicks(50);
            while TermUtilCopyData(RegFFlag2Value) do
            begin
              {$I+}write(RegFFlag2Ch); {$I-}
            end;
            FileFlag15Value := 0;
            ConfNum7Index := pos(TermUtilFindText(ModeBuf23Text), UpperString(StarFlag6Text));
            if (ConfNum7Index=0) then
            begin
              ConfNum7Index := pos('RING ', UpperString(StarFlag6Text));
              if (ConfNum7Index<>0) then
              begin
                FileFlag15Text := copy(StarFlag6Text, (ConfNum7Index + 5), 255);
                ConfNum8Index := pos(#13, FileFlag15Text);
                if ((ConfNum8Index=0) or (not (UIFlag43Value in [48..57]))) then
                  ConfNum7Index := 0
                else
                  FileFlag15Text := copy(FileFlag15Text, 1, (ConfNum8Index - 1));
              end;
            end;
            if (ConfNum7Index<>0) then
            begin
              TermUtilClearBuffer;
              if (FileFlag15Value<>0) then
              begin
                FileFlag15Text := 'CallerID: '+FileFlag15Text;
                RunTermUtil2(FileFlag15Text);
                {$I+}writeln(#13+FileFlag15Text); {$I-}
              end;
              WaitTicks(50);
              UpperTermUtilDial(ModeBuf26Text, 0);
              DrawHostMode2('Picking up phone');
            end;
            if UpperHostModeFax then
              TimeHostModeModem(1);
          end;
          RunTaskEnv2;
        end;
        if (KeyReady<>0) then
        begin
          LastKeyIndex := ReadKeyCode;
          case LastKeyIndex of
            292:
              ShellInDirectory(SetuBuf20Text);
            315:
              ShowContextHelp;
            79, 111:
              HostFlagFlag := (HostFlagValue=0);
            69, 101:
            begin
              if ReportDialogsEditor(ProgBuf2Text+'HOSTMODE.MSG') then;
              if (ConfirmChoice('Delete messages', 0, 0)<>0) then
              begin
                assign(ConfBuf10View, ProgBuf2Text+'HOSTMODE.MSG');
                erase(ConfBuf10View);
                UINum17Index := ioresult;
              end;
            end;
            76, 108:
            begin
              Val9 := 0;
              RunTermUtil2('Local login');
              HostModeFindFileFiles;
              Val9 := 1;
            end;
            301:
              ConfirmTermUtil;
          end;
          if ((word(LastKeyIndex)<>65535) and (LastKeyIndex<>27)) then
            LastKeyIndex := 0;
        end
        else
        begin
          if GetApCom3(DialNum3Index, SwapBytesIndex) then
          begin
            UpperHostModeFax;
            StartClock(6);                                              { Mark the start of the interval. }
            while ((ElapsedSecs(6)<2) and (KeyReady=0)) do
              RunTaskEnv2;
            if (KeyReady<>0) then
              LastKeyIndex := ReadKeyCode;
            if (LastKeyIndex<>27) then
              HostModeFindFileFiles;
          end;
        end;
      until ((LastKeyIndex=27) or ((word(LastKeyIndex)=65535) or (LastKeyIndex=301)));
    end;
  end;
  if ((LastKeyIndex=301) or (StarFlag5Value<>0)) then
    LastKeyWord := 65535;
  CloseWindow;
  KeysFlag21Value := Val8;
  if (StarFlag5Value=0) then
    ReportDialogsCarrier3(0, ModeFlag4Value);
  ConfFlag43Value := Val11;
end;
end.
