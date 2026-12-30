{ Registration form, help texts, modem hints. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit InfoText;
interface
uses TTypes;
procedure ScanInfoText;
procedure DrawInfoText;
procedure DrawInfoTextTerminal(Arg: byte);
procedure DispatchInfoText2(Arg: byte);
procedure FormatInfoTextModem2;
procedure SetInfoText;
function RunInfoText: byte;
procedure InfoTextFindFileName2(Arg: byte);
procedure InfoTextAssignFileLog(Arg: TStr12; Arg2: TStr40; Arg3: TStr40; Arg4: TStr40; Arg5: TStr40; Arg6: TStr40);
implementation
uses Dos, Overlay, TermCnst, TermVars, Config, Dialogs, EmsProbe, ImportPB, ModemCfg, IrqProbe, RegInfo, Startup,
  TermUtil, FaxClass, TermLogo, TermEng, ApCom, WinPick, KeyInput, Windows, MouseDrv, MenuFmt, StrUtil, HexTools, Country,
  Calendar, XmsDrv, OpCrt;
type
  TFields=record case byte of 0: (Val: byte); 1: (Buf190: array[0..0] of byte; Val2: byte); 2: (Buf191: array[0..22] of
byte; Total8: longint); 3: (Buf192: array[0..26] of byte; Val3: byte); 4: (Buf193: array[0..27] of byte; Val4: byte); 5: (
  Buf194: array[0..29] of byte; Val5: byte); 6: (Buf195: array[0..28] of byte; Val6: byte); 7: (Buf196: array[0..30] of
  byte;
Total9: longint); 8: (Buf197: array[0..35] of byte; Val7: byte); 9: (Buf198: array[0..37] of byte; Val8: byte); 10: (
  Buf199: array[0..40] of byte; Val9: byte); 11: (Buf200: array[0..41] of byte; Val10: byte); 12: (Buf201: array[0..42] of
byte; Val11: byte); 13: (Buf202: array[0..45] of byte; Temp: TStr8); 14: (Buf203: array[0..54] of byte; Val12: byte); 15:
  (
  Buf204: array[0..43] of byte; Val13: byte) end; PFields=^TFields;
  TFields2=record case byte of 0: (Val: byte); 1: (Buf190: array[0..24] of byte; Val14: byte); 2: (Buf191: array[0..20] of
byte; Val15: byte); 3: (Buf192: array[0..26] of byte; Val3: byte); 4: (Buf193: array[0..25] of byte; Val16: byte); 5: (
  Buf194: array[0..27] of byte; Val4: byte) end; PFields2=^TFields2;
  TFields3=record case byte of 0: (Buf205: array[0..152] of byte; Num6: word); 1: (Buf206: array[0..162] of byte;
Val17: byte); 2: (Buf207: array[0..111] of byte; Val18: byte); 3: (Buf208: array[0..112] of byte; Val19: byte); 4: (
  Buf209: array[0..114] of byte; Val20: byte); 5: (Buf210: array[0..115] of byte; Val21: byte); 6: (Buf211: array[0..116]
  of byte;
Val22: byte); 7: (Buf212: array[0..117] of byte; Val23: byte); 8: (Buf213: array[0..119] of byte; Val24: byte); 9: (
  Buf214: array[0..120] of byte; Val25: byte); 99: (Buf215: array[1..190] of byte) end;
  TFields4=record case byte of 0: (Buf216: array[0..43] of byte; Val26: byte); 1: (Buf217: array[0..53] of byte;
Val27: byte); 2: (Buf218: array[0..54] of byte; Val28: byte); 99: (Buf219: array[1..56] of byte) end;
var
  StatusDotsBuffer: array[0..1] of byte absolute StatusDots;
  PortAddressesBuffer: array[0..1] of word absolute PortAddresses;
  PortIrqsBuffer: array[0..1] of byte absolute PortIrqs;
  PortControlsBuffer: array[0..1] of byte absolute PortControls;
  AllCharsView: ZSet absolute AllChars;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  Slot29: longint absolute RandSeed;
  FaxRAddrValue: byte absolute FaxRAddr;
  FaxRAddrCount: longint absolute FaxRAddr;
  TaskFlagView: shortint absolute TaskFlag;
  EngTotalPtr: pointer absolute EngTotal;
  EntrBuf3Buffer: array[0..1] of TStr40 absolute EntrBuf3;
  InfoArea8View: FByte absolute InfoArea8;
  PhonFlag22Buffer: array[0..1] of TByteArray56 absolute PhonFlag22;
  Slot7: array[0..1] of record v: byte; f: array[1..55] of byte end absolute SetuFlag28;
  Slot30: array[0..1] of record v: TStr20; f: array[1..35] of byte end absolute SetuFlag29;
  Slot31: array[0..1] of record v: word; f: array[1..2] of byte end absolute UIFlag33;
  Slot32: array[0..1] of record v: byte; f: array[1..3] of byte end absolute InfoFlag24;
  Slot33: array[0..1] of record v: byte; f: array[1..3] of byte end absolute ImpoFlag;
  Slot9: array[0..1] of record v: longint; f: array[1..52] of byte end absolute ImpoFlag;
  ImpoFlagBuffer: array[0..1] of TByteArray56 absolute ImpoFlag;
  InfoFlag27Word: word absolute InfoFlag27;
  PhonNum2Count: longint absolute PhonNum2;
  InfoBuf5View: TStr20 absolute InfoBuf5;
  InfoNum7Value: byte absolute InfoNum7;
  DialFlag11View: TStr1 absolute DialFlag11;
  ZoneFlagView: TStr1 absolute ZoneFlag;
  UIFlag34View: TStr1 absolute UIFlag34;
  InfoFlag41View: TStr1 absolute InfoFlag41;
  InfoFlag44View: TStr50 absolute InfoFlag44;
  InfoBuf6View: TStr50 absolute InfoBuf6;
  Slot15: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ConfFlag31;
  Slot34: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag7;
  Slot35: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag8;
  Slot25: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag9;
  DialArea29Buffer: array[0..1] of TStr30 absolute DialArea29;
  InfoBuf7View: TStr30 absolute InfoBuf7;
  ConfBuf7Buffer: array[0..1] of TStr25 absolute ConfBuf7;
  DialNum9Count: longint absolute DialNum9;
  DialBuf3View: TStr20 absolute DialBuf3;
  ExtPBufBuffer: array[0..1] of TStr46 absolute ExtPBuf;
  SetuFlag92View: TStr46 absolute SetuFlag92;
  Slot36: array[0..1] of record v: TStr46; f: array[1..13] of byte end absolute SetuBuf8;
  FileFlag19View: TStr46 absolute FileFlag19;
  UtilFlag6View: TStr46 absolute UtilFlag6;
  HelpFlag4View: TStr46 absolute HelpFlag4;
  InfoFlag45View: TStr20 absolute InfoFlag45;
  Slot17: array[0..1] of record v: byte; f: array[1..1] of byte end absolute ProtFlag30;
  ConfFlag32Buffer: array[0..1] of TByteArray29 absolute ConfFlag32;
  Slot37: array[0..1] of record v: TStr10; f: array[1..18] of byte end absolute ConfBuf8;
  Slot38: array[0..1] of record v: TStr8; f: array[1..20] of byte end absolute InfoBuf8;
  InfoBuf9View: TStr50 absolute InfoBuf9;
  InfoBuf10View: TStr44 absolute InfoBuf10;
  UserBuf5Buffer2: array[0..1] of TByteArray190 absolute UserBuf5;
  InfoBuf11View: TStr40 absolute InfoBuf11;
  InfoFlag78View: TStr40 absolute InfoFlag78;
  FidoBuf3View: TStr30 absolute FidoBuf3;
  InfoArea170Value: byte absolute InfoArea170;
  InfoFlag79View: TStr24 absolute InfoFlag79;
  FidoNum2Value: byte absolute FidoNum2;
  FidoNum2View: TByteArray8 absolute FidoNum2;
  InfoNum8Count: longint absolute InfoNum8;
  DialBuf4View: TStr60 absolute DialBuf4;
  UserBuf12Buffer: array[0..1] of TByteArray56 absolute UserBuf12;
  InfoBuf12View: TStr45 absolute InfoBuf12;
  InfoFlag86View: TStr4 absolute InfoFlag86;
  Slot39: array[0..1] of record v: byte; f: array[1..27] of byte end absolute FidoFlag16;
  Slot40: array[0..1] of record v: byte; f: array[1..27] of byte end absolute FidoFlag17;
  DialFlag16Word: word absolute DialFlag16;
  FileFlag26View: TStr60 absolute FileFlag26;
  InfoFlag88View: TStr60 absolute InfoFlag88;
  FaxDNum4Count: longint absolute FaxDNum4;
  FidoStreamView: file absolute FidoStream;
  FidoArea2File: text absolute FidoArea2;
  FileNum19Value: byte absolute FileNum19;
  FileNum19Count: longint absolute FileNum19;
  PhonNum3Value: byte absolute PhonNum3;
  ImpoFlag7Buffer: array[0..1] of byte absolute ImpoFlag7;
  ImpoFlag7Text: string absolute ImpoFlag7;
  HostBuf3Buffer: array[0..1] of TStr79 absolute HostBuf3;
  InfoFlag90Buffer: array[0..1] of byte absolute InfoFlag90;
  InfoFlag90View: TStr79 absolute InfoFlag90;
  InfoArea193Value: byte absolute InfoArea193;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  FidoFlag27Text: string absolute FidoFlag27;
  PhonNum5View: TByteArray6 absolute PhonNum5;
  ProgFlagView: TStr80 absolute ProgFlag;
  FidoFlag28View: TByteArray8 absolute FidoFlag28;
  InfoAddrView: TCallBack absolute InfoAddr;
  UIAddr3View: TCallBack3 absolute UIAddr3;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Allow for the current screen height. }
procedure ScanInfoText;
begin
  FileNum19Count := 131074;
  if DirectVideo<>0 then begin
    while FileNum19<41 do begin
      ProcessWindows2(CentreCol - FileNum19, ((word(ScreenRows) - 1) shr 1) - SetuNum5, CentreCol + FileNum19, (((word(
  ScreenRows) - 1) shr
1) + SetuNum5) + 1, random(16), 219);
      inc(FileNum19, 2);
      inc(SetuNum5);
      if ((word(ScreenRows) - 1) shr 1)<SetuNum5 then begin
        SetuNum5 := (ScreenRows - 1) shr 1;
      end;
      WaitMillis(1);
    end;
  end;
end;
{ Allow for the width of the current screen. }
procedure DrawInfoText;
begin
  RunWindows4;
  ScanInfoText;
  UserFlag51 := 14;
  PositionWindows2;
  Slot29 := 100;
  for FileNum19 := 1 to (word(ScreenRows) - 1) * 8 do begin
    SetuNum5 := RunStrUtil(3);
    if SetuNum5<2 then begin
      UserFlag51 := 7;
    end else begin
      UserFlag51 := 15;
    end;
    WriteAt(RunStrUtil(ScreenCols) + 1, RunStrUtil(ScreenRows) + 1, chr(StatusDotsBuffer[RunStrUtil(3)]));
  end;
  DrawLogo(ScreenRows - 7);
  if WindFlag13=0 then begin
    ColourRect(1, 1, ScreenCols, ScreenRows, 7);
  end;
  DrawWindows(CentreCol - 20, 4, CentreCol + 19, 12, InfoFlag14, 3, 1);
  UserFlag51 := InfoFlag15;
  WriteAt(CentreCol - 13, 6, GetStrUtil14('oVí◊¯7@√ü£wπ'#9'”~[em;⁄ò!óÄz', 98190, -1161921180));
  WriteAt(CentreCol - 4, 8, GetStrUtil14('üWÇîö*F', 85010, -1161940970));
  WriteAt(CentreCol - 15, 10, GetStrUtil14('€ˆƒÓe'#11'!H∞q>ﬁ±õ^Ñ='#0'@ Gyˆ'#6'G $ùÿµ', 42705, -1161922881));
  WaitTicks(100);
  UserFlag51 := 7;
  PositionWindows2;
end;
{ Allow for the width of the current screen. }
procedure DrawInfoTextTerminal(Arg: byte);
begin
  if InfoFlag18=1 then begin
    PhonFlag40 := 113;
  end else begin
    PhonFlag40 := 112;
  end;
  UserFlag51 := 7;
  PositionWindows2;
  ProcessWindows2(1, 5, ScreenCols, ScreenRows - 2, 7, InfoFlag42);
  if (Arg<>0) and (StarFlag16=7) then begin
    FileNum19 := ScreenCols - 48;
    DrawWindows(FileNum19Value, 6, ScreenCols - 1, 11, SetuFlag31, 3, 1);
    WriteColourAt(FileNum19 + 30, 6, SetuFlag32, chr(HelpFlag3)+' Registered to '+chr(HelpFlag2));
    PutCellAttr(FileNum19 + 30, 6, SetuFlag31);
    PutCellAttr(FileNum19 + 46, 6, SetuFlag31);
    if InfoFlag43<>0 then begin
      UserFlag51 := SetuFlag33;
    end else begin
      UserFlag51 := 8;
    end;
    WriteAt(FileNum19 + 1, 7, ' '+PadRight(CentreText(TrimRight(copy(RegistrationLine(1, 0), 1, 44)), 22), 45));
    WriteAt(FileNum19 + 1, 8, ' '+PadRight(CentreText(TrimRight(copy(RegistrationLine(2, 0), 1, 44)), 22), 45));
    WriteAt(FileNum19 + 1, 9, ' '+PadRight(CentreText(TrimRight(copy(RegistrationLine(3, 0), 1, 44)), 22), 45));
    WriteAt(FileNum19 + 1, 10, ' '+PadRight(CentreText(TrimRight(copy(RegistrationLine(4, 0), 1, 44)), 22), 45));
  end;
  UserFlag51 := 7;
  if SetuFlag3=0 then begin
    InfoArea191 := '€€€∞    €€€€€∞';
    InfoFlag90View := ' €€∞    €€∞';
    InfoArea192 := ' €€∞    €€€€€∞';
    InfoArea193 := ' €€∞       €€∞';
    FidoArea3 := ' €€∞ €∞ €€€€€∞';
    CallTotal3 := 0;
    for FileNum19 := 1 to InfoFlag90 do begin
      CallTotal3 := InfoFlag90Buffer[FileNum19] + CallTotal3;
    end;
    if CallTotal3<>1388 then begin
      TermUtilReadDate2;
    end;
    if StarFlag16=7 then begin
      PhonNum3 := ScreenCols - 26;
    end else begin
      PhonNum3 := ScreenCols - 16;
    end;
    for FileNum19 := 1 to 5 do begin
      WriteAt(PhonNum3Value, (word(ScreenRows) - 8) + FileNum19, ReplaceChars(HostBuf3Buffer[FileNum19], [32],
  InfoFlag42));
    end;
    if StarFlag16=7 then begin
      InfoArea191 := '€€€€€€∞';
      InfoFlag90View := '€€∞ €€∞';
      InfoArea192 := '€€€€€€∞';
      InfoArea193 := '€€∞';
      FidoArea3 := '€€∞';
      for FileNum19 := 1 to 5 do begin
        WriteAt(ScreenCols - 8, (word(ScreenRows) - 8) + FileNum19, ReplaceChars(HostBuf3Buffer[FileNum19], [32],
  InfoFlag42));
      end;
    end;
  end else begin
    if SetuFlag3=1 then begin
      InfoArea191 := '€€∞   €€∞ €€€€€€∞ €€€€∞';
      InfoFlag90View := '€€∞   €€∞   €€∞   €€∞';
      InfoArea192 := '€€∞   €€∞   €€∞   €€€∞';
      InfoArea193 := '€€∞   €€∞   €€∞   €€∞';
      FidoArea3 := '€€€€∞ €€∞   €€∞   €€€€∞';
      for FileNum19 := 1 to 5 do begin
        WriteAt(ScreenCols - 23, (word(ScreenRows) - 8) + FileNum19, ReplaceChars(HostBuf3Buffer[FileNum19], [32],
  InfoFlag42));
      end;
    end else begin
      if SetuFlag3=2 then begin
        InfoArea191 := '€€€€∞ €∞  €∞€∞ €€€∞';
        InfoFlag90View := '€€∞€∞ €∞  €∞€∞ €∞  ';
        InfoArea192 := '€€€€∞ €∞  €∞€∞ €€€∞';
        InfoArea193 := '€€∞   €∞  €∞€∞   €∞';
        FidoArea3 := '€€∞   €€∞ €€€∞ €€€∞';
        for FileNum19 := 1 to 5 do begin
          WriteAt(ScreenCols - 19, (word(ScreenRows) - 8) + FileNum19, ReplaceChars(HostBuf3Buffer[FileNum19], [32],
  InfoFlag42));
        end;
      end else begin
        halt;
      end;
    end;
  end;
  UserFlag51 := InfoFlag18;
  ProcessWindows3(1, ScreenRows - 1, 196, ScreenCols);
  if InfoFlag18<6 then begin
    WindowsCopyText(1, ScreenRows - 1, '^'+LongStr(InfoFlag18 + 10)+'ƒ^'+LongStr(InfoFlag18 + 2)+'ƒ^'+LongStr(InfoFlag18 +
  8)+
'ƒ');
    WindowsCopyText(ScreenCols - 2, ScreenRows - 1, '^'+LongStr(InfoFlag18 + 8)+'ƒ^'+LongStr(InfoFlag18 + 2)+'ƒ^'+LongStr(
InfoFlag18 + 10)+'ƒ');
  end;
  DrawWindows(1, 1, ScreenCols, 4, PhonFlag40, 6, 1);
  UserFlag51 := PhonFlag40;
  if StarFlag16=7 then begin
    ImpoFlag7Text := GetStrUtil14('s4∞¨∂>Ê[ƒ'#9'V'#16, 43985, -1161939719)+' ';
  end else begin
    if SetuFlag3=1 then begin
      ImpoFlag7Text := GetStrUtil14('í'#11'>'#11, 95323, -1161945068)+' ';
    end else begin
      if SetuFlag3=2 then begin
        ImpoFlag7Text := GetStrUtil14(#8'wx'#16'°', 82110, -1161944792);
      end else begin
        ImpoFlag7 := 0;
      end;
    end;
  end;
  ImpoFlag7Text := 'TERMINATE '+ImpoFlag7Text+'˙ The final terminal program ˙ version '+UtilArea;
  WriteAt((CentreCol - (ImpoFlag7 shr 1)) + 1, 2, ImpoFlag7Text);
  WriteAt(CentreCol - 37, 3, GetStrUtil14(
'∂“S'#20#24#14'M•Mˆ—Ñ∏π˙Éy]˝åü‹'#6'¯øWF—S1◊/ÒNbY~ŒQeB≤LX^«€pyÈ¿öï_f—©s◊j÷¸ﬂ'#3'pÆ¡ÃbÌçúÄíΩ', 6402, -1161889439));
end;
{ Dispatch info text. }
procedure DispatchInfoText2(Arg: byte);
var
  Val29: byte;
  Val30: byte absolute Val29;
begin
  Val30 := 0;
  SetuFlag30 := 3;
  case Arg of
    1: begin
      InfoFlag14 := 25;
      InfoFlag15 := 30;
      InfoFlag16 := 23;
      InfoFlag17 := 31;
      SetuFlag31 := 11;
      InfoFlag18 := 1;
      SetuFlag32 := 30;
      SetuFlag33 := 7;
      SetuFlag34 := 3;
      FileFlag16 := 14;
      SetuFlag35 := 11;
      SetuFlag36 := 113;
      InfoFlag19 := 23;
      InfoFlag20 := 7;
      InfoFlag21 := 79;
      InfoFlag22 := 48;
      UIFlag33 := 59;
      InfoFlag23 := 113;
      InfoFlag24 := 112;
    end;
    2: begin
      InfoFlag14 := 48;
      InfoFlag15 := 59;
      InfoFlag16 := 48;
      InfoFlag17 := 62;
      SetuFlag31 := 10;
      InfoFlag18 := 4;
      SetuFlag32 := 30;
      SetuFlag33 := 7;
      SetuFlag34 := 3;
      FileFlag16 := 14;
      SetuFlag35 := 11;
      SetuFlag36 := 112;
      InfoFlag19 := 3;
      InfoFlag20 := 48;
      InfoFlag21 := 32;
      InfoFlag22 := 48;
      UIFlag33 := 59;
      InfoFlag23 := 112;
      InfoFlag24 := 48;
    end;
    3: begin
      SetuFlag30 := 48;
      InfoFlag14 := 59;
      InfoFlag15 := 62;
      InfoFlag16 := 112;
      InfoFlag17 := 127;
      SetuFlag31 := 48;
      InfoFlag18 := 59;
      SetuFlag32 := 62;
      SetuFlag33 := 63;
      SetuFlag34 := 59;
      FileFlag16 := 62;
      SetuFlag35 := 14;
      SetuFlag36 := 112;
      InfoFlag19 := 27;
      InfoFlag20 := 7;
      InfoFlag21 := 112;
      InfoFlag22 := 27;
      UIFlag33 := 30;
      InfoFlag23 := 14;
      InfoFlag24 := 2;
    end;
    4: begin
      InfoFlag14 := 25;
      InfoFlag15 := 30;
      InfoFlag16 := 23;
      InfoFlag17 := 31;
      SetuFlag31 := 30;
      InfoFlag18 := 27;
      SetuFlag32 := 30;
      SetuFlag33 := 31;
      SetuFlag34 := 31;
      FileFlag16 := 30;
      SetuFlag35 := 31;
      SetuFlag36 := 113;
      InfoFlag19 := 7;
      InfoFlag20 := 112;
      InfoFlag21 := 48;
      InfoFlag22 := 48;
      UIFlag33 := 62;
      InfoFlag23 := 79;
      InfoFlag24 := 23;
    end;
    5: begin
      InfoFlag14 := 25;
      InfoFlag15 := 30;
      InfoFlag16 := 78;
      InfoFlag17 := 79;
      SetuFlag31 := 31;
      InfoFlag18 := 27;
      SetuFlag32 := 31;
      SetuFlag33 := 30;
      SetuFlag34 := 31;
      FileFlag16 := 31;
      SetuFlag35 := 31;
      SetuFlag36 := 79;
      InfoFlag19 := 31;
      InfoFlag20 := 30;
      InfoFlag21 := 79;
      InfoFlag22 := 30;
      UIFlag33 := 31;
      InfoFlag23 := 79;
      InfoFlag24 := 23;
    end;
    6: begin
      SetuFlag30 := 23;
      InfoFlag14 := 112;
      InfoFlag15 := 127;
      InfoFlag16 := 48;
      InfoFlag17 := 79;
      SetuFlag31 := 112;
      InfoFlag18 := 123;
      SetuFlag32 := 15;
      SetuFlag33 := 112;
      SetuFlag34 := 127;
      FileFlag16 := 116;
      SetuFlag35 := 15;
      SetuFlag36 := 15;
      InfoFlag19 := 23;
      InfoFlag20 := 30;
      InfoFlag21 := 15;
      InfoFlag22 := 112;
      UIFlag33 := 113;
      InfoFlag23 := 79;
      InfoFlag24 := 23;
    end;
    7: begin
      SetuFlag30 := 7;
      InfoFlag14 := 7;
      InfoFlag15 := 15;
      InfoFlag16 := 112;
      InfoFlag17 := 15;
      SetuFlag31 := 15;
      InfoFlag18 := 7;
      SetuFlag32 := 112;
      SetuFlag33 := 7;
      SetuFlag34 := 15;
      FileFlag16 := 112;
      SetuFlag35 := 112;
      SetuFlag36 := 112;
      InfoFlag19 := 7;
      InfoFlag20 := 15;
      InfoFlag21 := 112;
      InfoFlag22 := 112;
      UIFlag33 := 15;
      InfoFlag23 := 15;
      InfoFlag24 := 112;
    end;
    8: begin
      SetuFlag30 := 7;
      InfoFlag14 := 112;
      InfoFlag15 := 127;
      InfoFlag16 := 112;
      InfoFlag17 := 127;
      SetuFlag31 := 112;
      InfoFlag18 := 112;
      SetuFlag32 := 15;
      SetuFlag33 := 112;
      SetuFlag34 := 127;
      FileFlag16 := 127;
      SetuFlag35 := 112;
      SetuFlag36 := 15;
      InfoFlag19 := 7;
      InfoFlag20 := 15;
      InfoFlag21 := 112;
      InfoFlag22 := 112;
      UIFlag33 := 127;
      InfoFlag23 := 15;
      InfoFlag24 := 112;
    end;
    9: begin
      InfoFlag14 := 93;
      InfoFlag15 := 94;
      InfoFlag16 := 76;
      InfoFlag17 := 78;
      SetuFlag31 := 42;
      InfoFlag18 := 8;
      SetuFlag32 := 47;
      SetuFlag33 := 32;
      SetuFlag34 := 42;
      FileFlag16 := 46;
      SetuFlag35 := 11;
      SetuFlag36 := 79;
      InfoFlag19 := 112;
      InfoFlag20 := 7;
      InfoFlag21 := 48;
      InfoFlag22 := 19;
      UIFlag33 := 27;
      InfoFlag23 := 46;
      InfoFlag24 := 71;
    end;
    10: begin
      InfoFlag14 := 80;
      InfoFlag15 := 93;
      InfoFlag16 := 93;
      InfoFlag17 := 94;
      SetuFlag31 := 87;
      InfoFlag18 := 8;
      SetuFlag32 := 92;
      SetuFlag33 := 80;
      SetuFlag34 := 94;
      FileFlag16 := 92;
      SetuFlag35 := 80;
      SetuFlag36 := 71;
      InfoFlag19 := 87;
      InfoFlag20 := 80;
      InfoFlag21 := 71;
      InfoFlag22 := 93;
      UIFlag33 := 92;
      InfoFlag23 := 92;
      InfoFlag24 := 93;
    end;
    11: begin
      Val30 := 1;
      InfoFlag14 := 176;
      InfoFlag15 := 185;
      InfoFlag16 := 159;
      InfoFlag17 := 155;
      SetuFlag31 := 155;
      InfoFlag18 := 1;
      SetuFlag32 := 155;
      SetuFlag33 := 159;
      SetuFlag34 := 155;
      FileFlag16 := 158;
      SetuFlag35 := 11;
      SetuFlag36 := 207;
      InfoFlag19 := 159;
      InfoFlag20 := 240;
      InfoFlag21 := 224;
      InfoFlag22 := 135;
      UIFlag33 := 142;
      InfoFlag23 := 113;
      InfoFlag24 := 112;
    end;
    12: begin
      Val30 := 1;
      InfoFlag14 := 241;
      InfoFlag15 := 240;
      InfoFlag16 := 159;
      InfoFlag17 := 155;
      SetuFlag31 := 185;
      InfoFlag18 := 1;
      SetuFlag32 := 185;
      SetuFlag33 := 176;
      SetuFlag34 := 188;
      FileFlag16 := 185;
      SetuFlag35 := 11;
      SetuFlag36 := 159;
      InfoFlag19 := 159;
      InfoFlag20 := 240;
      InfoFlag21 := 224;
      InfoFlag22 := 135;
      UIFlag33 := 142;
      InfoFlag23 := 135;
      InfoFlag24 := 143;
    end;
    13: begin
      Val30 := 1;
      InfoFlag14 := 241;
      InfoFlag15 := 240;
      InfoFlag16 := 241;
      InfoFlag17 := 252;
      SetuFlag31 := 135;
      InfoFlag18 := 1;
      SetuFlag32 := 142;
      SetuFlag33 := 135;
      SetuFlag34 := 143;
      FileFlag16 := 142;
      SetuFlag35 := 11;
      SetuFlag36 := 159;
      InfoFlag19 := 139;
      InfoFlag20 := 240;
      InfoFlag21 := 159;
      InfoFlag22 := 135;
      UIFlag33 := 142;
      InfoFlag23 := 159;
      InfoFlag24 := 176;
    end;
    14: begin
      SetuFlag30 := 7;
      InfoFlag14 := 7;
      InfoFlag15 := 7;
      InfoFlag16 := 112;
      InfoFlag17 := 112;
      SetuFlag31 := 7;
      InfoFlag18 := 7;
      SetuFlag32 := 112;
      SetuFlag33 := 7;
      SetuFlag34 := 7;
      FileFlag16 := 7;
      SetuFlag35 := 112;
      SetuFlag36 := 7;
      InfoFlag19 := 7;
      InfoFlag20 := 15;
      InfoFlag21 := 112;
      InfoFlag22 := 112;
      UIFlag33 := 112;
      InfoFlag23 := 15;
      InfoFlag24 := 7;
    end;
  end;
  SetuFlag29 := Val30;
end;
{ Set info text. }
procedure SetInfoText;
begin
  EngFlag23 := 1;
  SetuFlag51 := 1;
  DialFlag12 := 1;
  SetuFlag52 := 1;
  SetuFlag53 := 0;
  FileFlag18 := 1;
  SetuFlag54 := 1;
  SetuFlag55 := 0;
  SetuFlag56 := 0;
  SetuFlag57 := 0;
  SetuFlag58 := 1;
  SetuFlag59 := 0;
  SetuFlag60 := 0;
  SetuFlag61 := byte(CpuPPosn>=6);
  SetuFlag62 := 1;
  SetuFlag63 := 0;
  SetuFlag64 := 1;
  SetuFlag65 := 1;
  SetuFlag66 := 1;
  SetuFlag67 := 0;
  MainFlag9 := 1;
  SetuFlag68 := 1;
  StarFlag18 := 1;
  SetuFlag69 := 0;
  DialFlag13 := 0;
  SetuFlag70 := 1;
  SetuFlag71 := 1;
  SetuFlag72 := 1;
  SetuFlag73 := 1;
  SetuFlag74 := 0;
  SetuFlag75 := 1;
  SetuFlag76 := 0;
  SetuFlag77 := 0;
  SetuFlag78 := 1;
  SetuFlag79 := 0;
  SetuFlag80 := 0;
  SetuFlag81 := 0;
  DialFlag14 := 1;
  SetuFlag82 := 1;
  MainFlag10 := 1;
  FidoFlag10 := 1;
  StarFlag19 := 1;
  SetuFlag86 := 1;
  SetuFlag87 := 0;
  InfoFlag43 := 1;
  SetuFlag88 := 1;
  SetuFlag89 := 1;
  SetuFlag90 := 0;
  SetuFlag91 := 0;
  DialFlag15 := 0;
end;
{ Format info text modem. }
procedure FormatInfoTextModem2;
begin
  ImpoFlag := 1;
  for FileNum19 := 1 to 10 do begin
    with PFields(@PhonFlag22Buffer[FileNum19])^ do begin
      Val := 1;
      Val2 := 1;
      Total8 := 19200;
      Val3 := 1;
      Val4 := 8;
      Val5 := 1;
      Val6 := 78;
      Total9 := 268437504;
      Val7 := 1;
      Val8 := 14;
      Val9 := 2;
      Val10 := 128;
      Val11 := 1;
      Temp := 'TERMINAT';
      Val12 := 1;
      Val13 := 1;
    end;
  end;
  for FileNum19 := 1 to 4 do begin
    Slot30[FileNum19].v := 'Async Modem COM'+LongStr(FileNum19)+' 8N1';
    Slot7[FileNum19].v := FileNum19Value;
  end;
  InfoFlag28 := 2;
  InfoFlag29 := 1;
  InfoArea14 := 'Interrupt 14h';
  InfoTotal2 := 134219776;
  InfoTotal := 9600;
  InfoFlag30 := 3;
  InfoFlag31 := 1;
  InfoArea15 := 'ISDN';
  InfoTotal3 := 64000;
  InfoTotal4 := 134221824;
  InfoFlag32 := 0;
  InfoFlag33 := 3;
  InfoFlag34 := 1;
  InfoArea16 := 'Fossil';
  InfoTotal5 := 38400;
  InfoTotal6 := 134221824;
  InfoFlag35 := 0;
end;
{ Window for Default Ctrl strings (. }
procedure InfoTextAssignFileLog(Arg: TStr12; Arg2: TStr40; Arg3: TStr40; Arg4: TStr40; Arg5: TStr40; Arg6: TStr40);
begin
  assign(InfoArea8, PhonArea2+Arg);
  reset(InfoArea8, 2000);
  if ioresult<>0 then begin
    SetDialogs;
  end else begin
    read(InfoArea8View, InfoFlag13);
    FidoNum3 := ioresult;
    close(InfoArea8);
    FidoNum3 := ioresult;
  end;
  if StarFlag16=7 then begin
    for FileNum19 := 1 to 4 do begin
      EntrBuf3Buffer[FileNum19] := RegistrationLine(FileNum19Value, 0)+'^M';
    end;
    InfoArea170 := copy(RegistrationLine(1, 0), 1, 30);
    FileNum19 := pos('/', InfoArea170);
    if FileNum19<>0 then begin
      delete(InfoArea170, FileNum19, 255);
    end;
    InfoArea170 := TrimRight(InfoArea170);
  end else begin
    if InfoArea170Value<>0 then begin
      InfoArea := InfoArea170+'^M';
    end;
    InfoArea2 := InfoBuf11View+'^M';
  end;
  if Arg2<>'@' then begin
    InfoArea3 := Arg2+'^M';
    InfoArea4 := Arg3+'^M';
  end;
  if Arg4<>',' then begin
    InfoArea5 := Arg4+'^M';
    InfoArea6 := Arg5+'^M';
  end;
  if (TOctetView10(Arg6).v)<>0 then begin
    InfoArea7 := Arg6+'^M';
  end;
  OpenWindow(2, 6, 79, 22, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Default Ctrl strings ('+Arg+')');
  UserFlag51 := SetuFlag31;
  ProcessWindows(11, 1, 11, 12, 179);
  PutCellChar(11, 0, UserFlag3);
  WriteAt(0, 13, '√'+RepeatChar(196, 76)+'¥');
  PutCellChar(11, 13, 193);
  UserFlag51 := SetuFlag33;
  for FileNum19 := 1 to 12 do begin
    WriteAt(2, FileNum19Value, 'Ctrl-F'+LongStr(FileNum19));
  end;
  WriteAt(2, 14, 'These strings could be sent whenever you log into a new system.');
  WriteAt(2, 15, 'Alt-A for ASCII selector, ^M = Return, Press ESC when finished');
  UserFlag51 := SetuFlag34;
  for FileNum19 := 1 to 12 do begin
    WriteAt(13, FileNum19Value, EntrBuf3Buffer[FileNum19]);
  end;
  PhonFlag40 := 1;
  repeat
    LastKey := PickItem(1, 12, PhonFlag40, SetuFlag36, 1, 10, 0);
    if LastKey<>27 then begin
      GetTermEng3(13, PhonFlag40, 40, EntrBuf3Buffer[PhonFlag40]);
      LastKey := 0;
    end;
  until LastKey=27;
  if ConfirmChoice('Save changes in '+Arg, 0, 1)<>0 then begin
    rewrite(InfoArea8, 2000);
    if ioresult=0 then begin
      write(InfoArea8View, InfoFlag13);
      FidoNum3 := ioresult;
      close(InfoArea8);
      FidoNum3 := ioresult;
    end;
  end;
  CloseWindow;
end;
{ Run info text. }
function RunInfoText: byte;
var
  Val31: byte;
  Val32: byte absolute Val31;
  Buf220: array[1..62] of byte;
  Temp2: string absolute Buf220;
  Temp3: TStr60 absolute Buf220;
  Buf221: array[1..62] of byte;
  Temp4: string absolute Buf221;
  Temp5: TStr60 absolute Buf221;
  Buf222: array[1..62] of byte;
  Temp6: string absolute Buf222;
  Temp7: TStr60 absolute Buf222;
  Buf223: array[1..4] of byte;
  Total10: longint absolute Buf223;
  Buf224: array[1..2] of byte;
  Val33: byte absolute Buf224;
  Num7: word absolute Buf224;
  { Mark the start of the interval. }
  function TimeInfoText: byte;
  var
    Buf225: array[1..257] of byte;
    Val34: byte absolute Buf225;
    Temp8: string absolute Buf225;
    Val35: byte;
    Val36: byte absolute Val35;
  begin
    TimeInfoText := 0;
    Val34 := 0;
    StartClock(1);
    Val36 := 0;
    MoveCursor(15, 1);
    UserFlag51 := SetuFlag33;
    while (ElapsedSecs(1)<4) and (pos('OK', Temp8)=0) do begin
      if Val36<ElapsedSecs(1) then begin
        Val36 := word(ElapsedSecs(1));
        {$I+}write(output, chr(46)); {$I-}
      end;
      while UIAddr3View(EngTotal)<>0 do begin
        InfoAddrView(EngTotal, @ImpoFlag6);
        Temp8 := Temp8+chr(ImpoFlag6);
      end;
    end;
    if pos('OK', Temp8)<>0 then begin
      TimeInfoText := 1;
    end;
  end;
  { Window for Modem auto installation. }
  function ShowInfoTextModem(Val37: byte): longint;
  begin
    case Val37 of
      1: begin
        ShowInfoTextModem := 300;
      end;
      2: begin
        ShowInfoTextModem := 1200;
      end;
      3: begin
        ShowInfoTextModem := 2400;
      end;
      4: begin
        ShowInfoTextModem := 4800;
      end;
      5: begin
        ShowInfoTextModem := 9600;
      end;
      6: begin
        ShowInfoTextModem := 19200;
      end;
      7: begin
        ShowInfoTextModem := 38400;
      end;
      8: begin
        ShowInfoTextModem := 57600;
      end;
      9: begin
        ShowInfoTextModem := 115200;
      end;
    end;
  end;
begin
  RunInfoText := 0;
  if (ShowDialogs('Hardware configuration                     ', 'Use standard IRQ    (Select for normal use)',
'Detect IRQ on ports (Reboot if machine hangs)', 1, 1))=2 then begin
    ImpoFlag7Text := #0#0#0#0#0#0#0#0;
    RunIrqProbe(ImpoFlag7Text, 255);
    for FileNum19 := 1 to 4 do begin
      if ImpoFlag7Buffer[FileNum19]<>0 then begin
        Slot32[FileNum19].v := ImpoFlag7Buffer[FileNum19];
      end;
    end;
  end;
  OpenWindow(2, 6, 79, 22, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Modem auto installation ');
  WriteColourAt(0, 2, SetuFlag31, '√'+RepeatChar(196, 76)+'¥');
  WriteAt(0, 7, '√'+RepeatChar(196, 76)+'¥');
  WriteAt(0, 10, '√'+RepeatChar(196, 76)+'¥');
  ProcessWindows(12, 3, 12, 15, 179);
  WriteAt(12, 2, '¬');
  WriteAt(12, 7, '¡');
  WriteAt(12, 10, '¬');
  WriteAt(12, 16, chr(UserFlag4));
  WriteColourAt(2, 11, SetuFlag33, 'Chip');
  WriteAt(2, 12, 'Model');
  WriteAt(2, 13, 'Revision');
  WriteAt(2, 14, 'Fax class');
  WriteAt(2, 15, 'Max baud');
  WriteAt(2, 8, 'Make sure your cable is shielded and in proper condition, especially when');
  WriteAt(2, 9, 'using baudrates above 19200');
  for FileNum19 := 1 to 4 do begin
    WriteColourAt(2, FileNum19 + 2, SetuFlag33, 'COM'+LongStr(FileNum19));
    WriteColourAt(14, FileNum19 + 2, SetuFlag34, 'Address $'+HexWord(Slot31[FileNum19].v)+' IRQ '+LongStr(
Slot32[FileNum19].v));
  end;
  for Num7 := 1 to 4 do begin
    SetTermEng9(Val33);
    ConfTotal5 := 1200;
    ReportTermEngAddress(0);
    WriteColourAt(2, 1, SetuFlag33, 'Scanning COM'+LongStr(Num7)+'        ');
    if PortResult=0 then begin
      UpperTermEngDial('ATS0=0'#13, 0);
      if TimeInfoText<>0 then begin
        WriteColourAt(36, Num7 + 2, SetuFlag34, 'Modem found');
        FaxClassSetStatus7(FaxRAddrValue, FaxRArea3, EngTotal);
        if (FaxRAddrCount<>0) and (FaxClassCopyText2(FaxRAddr, Val32, Temp3, Temp5, Temp7, 1)<>0) then begin
          WriteColourAt(14, 11, SetuFlag34, PadRight(Temp4, 60));
          WriteAt(14, 12, PadRight(Temp2, 60));
          WriteAt(14, 13, PadRight(Temp6, 60));
          WriteAt(14, 14, chr(Val32));
        end;
        FreeFaxClass2(FaxRAddrValue);
        Total10 := 1200;
        for FileNum19 := 1 to 9 do begin
          ConfTotal5 := ShowInfoTextModem(FileNum19Value);
          ChangeBaud(EngTotalPtr, ConfTotal5);
          FlushInBuffer(EngTotal);
          UpperTermEngDial('ATS0=0'#13, 0);
          if TimeInfoText<>0 then begin
            WriteColourAt(14, 15, SetuFlag34, LongStr(ConfTotal5)+'   ');
            Total10 := ConfTotal5;
          end else begin
            FileNum19 := 9;
          end;
          WaitTicks(25);
        end;
        InfoFlag := 1;
        if ConfirmChoice('Use this modem as default device', 0, 1)<>0 then begin
          RunInfoText := 1;
          ImpoFlag := Val33;
          Slot9[Num7].v := Total10;
          InfoFlag := 0;
          if ConfirmChoice('Select modem from list', 0, 1)<>0 then begin
            ModemCfgAllocBufferKey;
          end;
          Num7 := 4;
        end;
        InfoFlag := 0;
      end else begin
        WriteColourAt(36, Num7 + 2, SetuFlag34, 'No response');
      end;
      RunTermEng7;
    end else begin
      if PortResult=8906 then begin
        WriteColourAt(36, Num7 + 2, SetuFlag34, 'UART chip not found');
      end;
    end;
  end;
  WindFlag24 := 0;
  WriteColourAt(1, ScreenRows, FileFlag16, PadRight('Press any key', ScreenCols));
  ReadKeyCode;
  LastKey := 0;
  CloseWindow;
end;
{ Window for New configuration. }
procedure InfoTextFindFileName2(Arg: byte);
var
  Val29: byte;
  Val30: byte absolute Val29;
  Temp9: shortint absolute Val29;
  Val31: byte;
  Val32: byte absolute Val31;
begin
  Val32 := 0;
  StartupReadKeyError(0);
  fillchar(UtilFlag5, 16777, 0);
  InfoArea9 := 'BBC';
  InfoArea10 := UtilArea;
  getdate(CallNum, CallNum2, StarNum2, PhonNum4);
  PhonNum5 := CallNum;
  PhonNum6 := CallNum2;
  PhonNum7 := StarNum2;
  UtilNum := DateToDays(PhonNum5View);
  UtilNum3 := UtilNum;
  StarNum := UtilNum3;
  DispatchInfoText2(7);
  InfoNum7 := InfoNum4;
  SetuFlag22 := 0;
  SetuFlag23 := byte(WindFlag13=1);
  EngNum5 := 0;
  if TaskFlagView<=0 then begin
    SetuFlag24 := 1;
  end;
  SetuFlag26 := 1;
  DialNum2 := 42;
  InfoNum5 := 20;
  DialNum5 := 3;
  InfoArea11 := 'Tseng 4000    100x40';
  InfoArea12 := 'XGA           132x25';
  InfoArea13 := 'Reset          80x25';
  InfoFlag42 := 177;
  SetInfoText;
  DialFlag10 := 8;
  FileFlag25 := 1;
  if Arg=0 then begin
    if WindFlag13=0 then begin
      PhonFlag40 := 2;
    end else begin
      PhonFlag40 := 1;
    end;
    repeat
      PhonFlag40 := ShowDialogs5('Select video display adaptor', 'Color / VGA-Mono', 'LCD/composite/black & white',
'Monochrome', 'Blind support', 0, PhonFlag40);
    until PhonFlag40<>0;
    case PhonFlag40 of
      1: begin
        DispatchInfoText2(1);
      end;
      2: begin
        DispatchInfoText2(7);
      end;
      3: begin
        DispatchInfoText2(8);
      end;
      4: begin
        Val32 := 1;
        XferFlag8 := 1;
      end;
    end;
    RunMouseDrv16;
    WinPFlag6 := 0;
    UserFlag51 := 7;
    ClearWindow;
    RunWindows4;
    InfoFlag40 := 25;
    TimeTermUtil4('Try ''TERMINAT ?'' for all commandline switches', 50, 1);
    FileNum19 := GetCountry4(InfoNum4);
    if FileNum19<>0 then begin
      FidoFlag23 := 0;
      if InfoNum4=1 then begin
        FidoFlag23 := ConfirmChoice('Are you living in USA or Canada ?', 0, 0);
        if FidoFlag23<>0 then begin
          ShowErrorMessage('Installing with defaults for USA and Canada', 1);
        end;
      end else begin
        if InfoNum4=49 then begin
          SetuNum5 := ShowDialogs2('Which country are you living in', 'Germany', 'Austria', 'Other country', 0, 1);
          if (SetuNum5=1) or (SetuNum5=2) then begin
            if SetuNum5=2 then begin
              InfoNum7 := 43;
              InfoNum4 := 43;
            end;
            FileNum19 := GetCountry4(InfoNum4);
            FidoFlag23 := 1;
            ShowErrorMessage('Installing with defaults for: '+GetCountry9(FileNum19), 1);
          end;
        end else begin
          if InfoNum4=44 then begin
            SetuNum5 := ShowDialogs2('Which country are you living in', 'Great Britain / UK', 'Ireland / Eire',
'Other country', 0, 1);
            if (SetuNum5=1) or (SetuNum5=2) then begin
              if SetuNum5=2 then begin
                InfoNum7 := 353;
                InfoNum4 := 353;
              end;
              FileNum19 := GetCountry4(InfoNum4);
              FidoFlag23 := 1;
              ShowErrorMessage('Installing with defaults for: '+GetCountry9(FileNum19), 1);
            end;
          end else begin
            if InfoNum7=61 then begin
              PhonFlag40 := ShowDialogs2('Which country', 'Australia', 'New Zealand', 'Other country', 1, 1);
              if PhonFlag40=2 then begin
                InfoNum7 := 64;
              end;
              FidoFlag23 := byte(PhonFlag40<>3);
            end else begin
              FidoFlag23 := ConfirmChoice('You are living in '''+GetCountry9(FileNum19)+''' right ?', 0, 1);
              if FidoFlag23<>0 then begin
                ShowErrorMessage('Installing with defaults for: '+GetCountry9(FileNum19), 1);
              end;
            end;
          end;
        end;
      end;
      if FidoFlag23=0 then begin
        UserFlag51 := StarFlag13;
        PositionWindows2;
        {$I+}writeln(output, 'The first time you run Terminate you must install COUNTRY in CONFIG.SYS.'); {$I-}
        {$I+}writeln(output, 'A lot of the setup information is taken from COUNTRY.SYS, just install'); {$I-}
        {$I+}writeln(output, 'in your CONFIG.SYS, boot, run Terminate once, remove CONNTRY again, boot.'); {$I-}
        {$I+}writeln(output, 'Remember COUNTRY does not take up any memory in your computer, but just'); {$I-}
        {$I+}writeln(output, 'replaces the currency, decimalpoints, time-seperators etc.'); {$I-}
        {$I+}writeln(output, 'Terminate will determine which international dialprefixes depending on the'); {$I-}
        {$I+}writeln(output, 'country code, that is another reason, why this is so important.'); {$I-}
        {$I+}writeln(output, #10'Example for Denmark in CONFIG.SYS:'); {$I-}
        {$I+}writeln(output, #10'COUNTRY = 45,,C:\DOS\COUNTRY.SYS'); {$I-}
        {$I+}writeln(output, #10'45 is the Country code the same as your country dial code'); {$I-}
        {$I+}writeln(output, 'If you do not know your country code, look at the next page'); {$I-}
        {$I+}writeln(output, 'or in a phonebook directory, press any key.'); {$I-}
        {$I+}writeln(output, 'NOTE: New Zealand should use 61 in CONFIG.SYS'); {$I-}
        ReadKeyCode;
        RunDialogs2;
        RunWindows3;
        halt;
      end;
    end;
    DrawInfoTextTerminal(1);
    OpenWindow(2, 6, 56, 20, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' New configuration ');
    UserFlag51 := SetuFlag33;
    WriteAt(2, 2, 'Welcome to Terminate, the final terminal program');
    WriteAt(2, 5, 'Defaults has been generated');
    WriteAt(2, 10, 'Please do not get confused over all the commands,');
    WriteAt(2, 11, 'options, features, terms. Generally if you do not');
    WriteAt(2, 12, 'understand an option, do NOT change it.');
  end;
  for Val30 := 0 to 7 do begin
    Slot31[Temp9 + 1].v := PortAddressesBuffer[Temp9];
    Slot32[Temp9 + 1].v := PortIrqsBuffer[Temp9];
    Slot33[Temp9 + 1].v := PortControlsBuffer[Temp9];
  end;
  if StarFlag24<>0 then begin
    OpenWindow(1, 1, ScreenCols, ScreenRows, 7, 7, 0, 0, 0, '');        { Save the screen for the dialogue. }
    RunWindows4;
    UserFlag51 := 7;
    WriteAt(1, 1, 'Some PS/2 machines will hang if you try to access a comport that does not exist');
    WriteAt(1, 2, 'If your PS/2 machine hangs, remove TERMINAT.CFG or use the commandline switch');
    WriteAt(1, 3, '/CONFIG.    Type ''TERMINAT ?'' to see all commandline options.');
    WriteAt(1, 4, 'Read ERRORS.DOC if you have problems. A common problem for PS/2 owners is');
    WriteAt(1, 5, 'forgetting to exclude memory regions when using a memory manager.');
    WriteAt(1, 6, 'Try DEVICE = C:\QEMM\QEMM386.SYS RAM X=B000-FFFF and you will know if it''s QEMM!');
    WriteAt(1, 7, 'If you can afford to buy a PS/2, please consider registering Terminate!');
    UserFlag51 := 9;
    WriteAt(CentreCol - 24, ScreenRows - 9, '‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹‹‹‹‹‹‹‹‹   ‹‹‹‹‹‹‹       ‹‹‹‹‹‹‹');
    WriteAt(CentreCol - 24, ScreenRows - 8, '‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹‹‹‹     ‹‹‹‹‹‹‹‹');
    WriteAt(CentreCol - 24, ScreenRows - 7, '  ‹‹‹‹‹      ‹‹‹‹‹   ‹‹‹‹‹  ‹‹‹‹‹‹‹‹   ‹‹‹‹‹‹‹‹');
    WriteAt(CentreCol - 24, ScreenRows - 6, '  ‹‹‹‹‹      ‹‹‹‹‹   ‹‹‹‹   ‹‹‹‹‹‹‹‹‹ ‹‹‹‹‹‹‹‹‹');
    WriteAt(CentreCol - 24, ScreenRows - 5, '  ‹‹‹‹‹      ‹‹‹‹‹‹‹‹‹‹‹    ‹‹‹‹ ‹‹‹‹‹‹‹‹‹ ‹‹‹‹');
    WriteAt(CentreCol - 24, ScreenRows - 4, '  ‹‹‹‹‹      ‹‹‹‹‹   ‹‹‹‹   ‹‹‹‹  ‹‹‹‹‹‹‹  ‹‹‹‹');
    WriteAt(CentreCol - 24, ScreenRows - 3, '  ‹‹‹‹‹      ‹‹‹‹‹   ‹‹‹‹‹  ‹‹‹‹   ‹‹‹‹‹   ‹‹‹‹');
    WriteAt(CentreCol - 24, ScreenRows - 2, '‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹    ‹‹‹    ‹‹‹‹‹');
    WriteAt(CentreCol - 24, ScreenRows - 1, '‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹‹‹‹‹‹‹‹‹   ‹‹‹‹‹     ‹     ‹‹‹‹‹');
    FileNum19 := ShowDialogs('IBM PS/2 detected, choose default setup for COM3 & COM4',
'COM3: $03E8,4,$0C  COM4: $02E8,3,$0B ', 'COM3: $3220,3,$0B  COM4: $3228,3,$0B ', 1, 1);
    if FileNum19=2 then begin
      InfoNum6 := InfoNum;
      InfoFlag27Word := InfoNum2;
      InfoFlag25 := UartFlag;
      InfoFlag26 := InfoFlag2;
    end;
    CloseWindow;
  end;
  FormatInfoTextModem2;
  SetuFlag37 := 0;
  PhonNum2Count := 1048576030;
  if (GetXmsDrv=0) and (DetectEms=0) then begin
    SwapMode := 0;
  end else begin
    SwapMode := 1;
  end;
  SetuFlag39 := InfoFlag12;
  SetuFlag40 := 30;
  InfoBuf5View := #13;
  SetuTotal2 := 250000;
  FileFlag17 := 254;
  SetuFlag41 := 176;
  SetuFlag42 := 15;
  InfoFlag40 := 15;
  SetuNum2 := 64;
  UIFlag34View := '.';
  if InfoFlag6<>0 then begin
    UIFlag34View := chr(InfoFlag7);
  end;
  InfoFlag41View := ',';
  if InfoFlag4<>0 then begin
    InfoFlag41View := chr(InfoFlag5);
  end;
  DialFlag11View := '-';
  if InfoFlag8<>0 then begin
    DialFlag11View := chr(InfoFlag9);
  end;
  ZoneFlagView := ':';
  if InfoFlag10<>0 then begin
    ZoneFlagView := chr(InfoFlag11);
  end;
  CallFlag2 := 196;
  UITotal2 := -1;
  InfoTotal9 := -1;
  SetuFlag47 := 1;
  SetuFlag48 := 3;
  SetuFlag49 := 1;
  SetuFlag50 := 3;
  InfoArea19 := 'Help';
  InfoArea20 := '@HELP';
  InfoArea21 := 'Robo';
  InfoArea22 := 'C:\ROBOMAIL\ROBOMAIL.EXE !M !CD !E';
  InfoArea23 := 'Qwk';
  InfoArea24 := 'C:\XPRESS\XPREAD !M';
  InfoArea25 := 'Vira';
  InfoArea26 := 'SCAN C: !M';
  InfoArea27 := 'Edit';
  InfoArea28 := 'Q !M';
  InfoArea29 := 'Echo';
  InfoArea30 := 'ECHO %COMSPEC% %DIRCMD% %PATH% !W';
  InfoArea31 := 'VPic';
  InfoArea32 := 'VPIC !F !M';
  InfoArea33 := 'Pack';
  InfoArea34 := 'SHEZ !F !M';
  InfoArea35 := 'Salv';
  InfoArea36 := 'SALVAGE';
  InfoArea37 := 'NCD';
  InfoArea38 := 'NCD !M';
  InfoArea39 := 'DIR /w|more !W';
  InfoArea40 := 'Q !D\!F !D2\!F2 !M';
  InfoFlag44View := 'ATZ^M';
  InfoArea41 := 'ATZ^M~~~AT S7=60 S0=0 V1 X4^M';
  InfoBuf6View := 'AT&C1&D2S0=0S7=60V1X4Z^M';
  for FileNum19 := 1 to 4 do begin
    DialArea29Buffer[FileNum19] := 'ATDT';
  end;
  FidoFlag23 := 0;
  if InfoNum7=44 then begin
    FidoFlag23 := ConfirmChoice('Are you using Mercury for international and long distance calls', 0, 0);
    if FidoFlag23<>0 then begin
      SetuNum5 := ShowDialogs2('Which service do you use', '131 Pincode service', '132 Residential service',
  'None of these',
3, 1);
      if SetuNum5=1 then begin
        InfoArea42 := 'ATDT 132 '+GetCountry6(InfoNum7);
        ImpoFlag7Text := '0000000000';
        SetuNum5 := ShowTermUtil2(ImpoFlag7Text, 'Pincode', 16, AllCharsView);
        InfoBuf7View := 'ATDT 131 '+ImpoFlag7Text+' '+GetCountry6(InfoNum7);
      end else begin
        if SetuNum5=2 then begin
          InfoBuf7View := 'ATDT 132 '+GetCountry6(InfoNum7);
        end else begin
          FidoFlag23 := 0;
        end;
      end;
    end;
  end;
  if FidoFlag23=0 then begin
    InfoArea42 := 'ATDP';
    InfoBuf7View := 'ATDT '+GetCountry6(InfoNum7);
  end;
  for FileNum19 := 1 to 3 do begin
    ConfBuf7Buffer[FileNum19] := '^M';
  end;
  DialArea29 := 'CONNECT';
  ModeArea4 := 'NO CARRIER';
  ModeArea5 := 'BUSY';
  ModeArea6 := 'VOICE';
  ModeArea7 := 'NO DIAL TONE';
  ModeFlag6 := 100;
  ModeArea8 := '^M~~~+++~~~ATH0^M';
  ModeArea9 := 'RING^M';
  ModeArea10 := 'OK^M';
  DialArea30 := '^M~^M~';
  DialNum9Count := 131117;
  DialNum10 := 60;
  DialBuf3View := '~ATA^M';
  ModeArea11 := '~~~+++~~~';
  ModeArea12 := 'ATO^M';
  ModeFlag8 := 0;
  findfirst('DOWNLOAD\*.*', 63, SearchRec(ConfBuf9View));               { Start the directory search. }
  if DosStatus<>3 then begin
    for FileNum19 := 1 to 3 do begin
      ExtPBufBuffer[FileNum19] := 'DOWNLOAD\';
    end;
    SetuFlag92View := 'DOWNLOAD\PICTURES\';
  end;
  for FileNum19 := 1 to 5 do begin
    Slot36[FileNum19].v := 'DOWNLOAD\PICTURES\';
  end;
  InfoArea43 := '*.GIF';
  InfoArea44 := '*.PCX';
  InfoArea45 := '*.JPG';
  InfoArea46 := '*.GFB';
  InfoArea47 := '*.BMP';
  for FileNum19 := 6 to 16 do begin
    Slot36[FileNum19].v := 'DOWNLOAD\';
  end;
  InfoArea48 := 'NODEDIFF.*';
  InfoArea49 := 'Z?-DIFF.*';
  InfoArea50 := '*MAIL';
  InfoArea51 := '*.QW?';
  InfoArea52 := '*.OP?';
  for FileNum19 := 12 to 14 do begin
    Slot36[FileNum19].v := 'IN\';
  end;
  InfoArea53 := '*ARCHIVE';
  FileFlag19View := 'UPLOAD\';
  SetuArea := 'SCRIPT\';
  ExtPArea := 'PROTOCOL\';
  findfirst('CAPTURE\*.*', 63, SearchRec(ConfBuf9View));                { Start the directory search. }
  if DosStatus<>3 then begin
    SetuArea2 := 'CAPTURE\';
  end;
  SetuArea10 := 'TERMINAT.';
  DialArea31 := 'TERMINAT.LOG';
  findfirst('PHONE\*.*', 63, SearchRec(ConfBuf9View));
  if DosStatus<>3 then begin
    PhonArea2 := 'PHONE\';
  end;
  SetuArea4 := 'TERMINAT.SWP';
  findfirst('UTILS\*.*', 63, SearchRec(ConfBuf9View));
  if DosStatus<>3 then begin
    UtilFlag6View := 'UTILS\';
  end;
  assign(FidoStream, UtilFlag6View+'UPLOAD.TXT');
  reset(FidoStream);
  if ioresult<>0 then begin
    rewrite(FidoStream);
    if ioresult=0 then begin
      FileNum19 := 0;
      findfirst('GIVEAWAY\*.*', 32, SearchRec(ConfBuf9View));
      while (DosStatus=0) and (FileNum19<20) do begin
        inc(FileNum19);
        writeln(FidoStream, 'GIVEAWAY\'+FidoFlag27Text);
        findnext(SearchRec(ConfBuf9View));
      end;
      close(FidoStream);
      FidoNum3 := ioresult;
    end;
  end;
  findfirst('MANUAL\*.*', 63, SearchRec(ConfBuf9View));                 { Start the directory search. }
  if DosStatus<>3 then begin
    HelpFlag4View := 'MANUAL\';
  end;
  SetuArea7 := 'DANBBS.REP';
  findfirst(PhonArea2+'AVATAR.KBD', 32, SearchRec(ConfBuf9View));
  if DosStatus=2 then begin
    SetDialogs;
    assign(InfoArea8, PhonArea2+'AVATAR.KBD');
    rewrite(InfoArea8, 2000);
    if ioresult=0 then begin
      write(InfoArea8View, InfoFlag13);
      close(InfoArea8);
      FidoNum3 := ioresult;
    end;
  end;
  ProtFlag14 := 1;
  ProtFlag13 := 24;
  ProtFlag15 := 1;
  ProtFlag22 := 1;
  ProtFlag23 := 1;
  ProtFlag25 := 1;
  ProtArea := 'rz'#13'**'#24;
  ProtFlag28 := 1;
  ProtFlag29 := 4;
  ProtFlag30 := 10;
  for FileNum19 := 1 to 10 do begin
    Slot17[FileNum19].v := 1;
  end;
  InfoFlag46 := 90;
  InfoFlag47 := 80;
  InfoFlag48 := 65;
  InfoFlag49 := 88;
  InfoFlag50 := 49;
  InfoFlag51 := 69;
  InfoFlag52 := 89;
  InfoFlag53 := 71;
  InfoFlag54 := 75;
  InfoFlag55 := 67;
  for FileNum19 := 11 to 22 do begin
    Slot15[FileNum19].v := 1;
    Slot25[FileNum19].v := 1;
    Slot35[FileNum19].v := 1;
    Slot34[FileNum19].v := 1;
  end;
  InfoArea56 := 'Puma/Mpt';
  InfoArea57 := 'Very fast and nice protocol';
  InfoArea58 := 'MPT.EXE';
  InfoArea60 := 'P!P S!B R !0';
  InfoArea59 := 'P!P S!B S';
  InfoFlag56 := 77;
  InfoFlag57 := 1;
  InfoArea61 := #22#8#22#8#22#13#22#8#22;
  InfoArea62 := 'BiModem';
  InfoArea63 := 'Upload/Download/chat at the same time';
  InfoArea64 := 'BIMODEM.COM';
  InfoArea66 := '/B!B /L!P!M';
  InfoArea65 := '/B!B /L!P!M';
  InfoFlag58 := 66;
  InfoArea67 := ' '#8' '#8' '#8' '#8' '#8' '#8' '#8' '#8;
  InfoArea68 := 'HSlink';
  InfoArea69 := 'Upload/Download at the same time';
  InfoArea70 := 'HSLINK.EXE';
  InfoArea72 := '-P!P -B!B -U!0 -O -R !M';
  InfoArea71 := '-P!P -B!B -U!0 -O -R !M';
  InfoFlag59 := 72;
  InfoFlag60 := 1;
  InfoArea73 := 'HS*'#2'R';
  InfoArea74 := 'Super Zmodem';
  InfoArea75 := 'Improved zmodem protocol';
  InfoArea76 := 'SZMODEM.EXE';
  InfoArea78 := 'PORT !P SPEED !B RZ /CFGPATH SZMODEM.CFG!M';
  InfoArea77 := 'PORT !P SPEED !B SZ /CFGPATH SZMODEM.CFG!M';
  InfoFlag61 := 83;
  InfoArea79 := 'Lynx';
  InfoArea80 := 'Another fast protocol';
  InfoArea81 := 'LYNX.EXE';
  InfoArea83 := 'R /!B /!P /R /S /H';
  InfoArea82 := 'S /!B /!P /R /S /H';
  InfoFlag62 := 76;
  InfoArea84 := 'CMP - Chatmanager';
  InfoArea85 := 'Chat with other users and DL';
  InfoArea86 := 'CMP.EXE';
  InfoArea87 := '/P!P /D!0 /S';
  InfoFlag63 := 81;
  InfoArea88 := '-#CMP#-'#8#8#8;
  InfoArea89 := 'Jmodem';
  InfoArea90 := 'Fast protocol up to 8k blocks';
  InfoArea91 := 'JMODEM.EXE';
  InfoArea93 := 'R!P *.*';
  InfoArea92 := 'S!P ';
  InfoFlag64 := 74;
  InfoArea94 := 'Zmodem external';
  InfoArea95 := 'The immortal protocol';
  InfoArea96 := 'GSZ.EXE';
  InfoArea98 := 'handshake on port !P speed !B pB4096 rz -Z -m -rr';
  InfoArea97 := 'handshake on port !P speed !B sz';
  InfoFlag65 := 90;
  InfoFlag66 := 1;
  InfoArea99 := 'rz'#13'**'#24;
  InfoArea100 := 'Zmodem GIFLINK';
  InfoArea101 := 'View GIF pictures while transfering';
  InfoArea102 := 'GIFLINK.EXE';
  InfoArea104 := '-p!P -b!B rz -rg!M';
  InfoArea103 := '-p!P -b!B sz!M';
  InfoFlag67 := 73;
  InfoFlag68 := 0;
  InfoArea105 := 'rz'#13'**'#24;
  InfoArea106 := 'Fax receive';
  InfoArea107 := 'When Terminate gets a CONNECT/FAX';
  InfoArea108 := 'GETFAX.EXE';
  InfoArea109 := '/D!0 /P!P /S!B';
  InfoFlag69 := 70;
  InfoArea110 := 'CONNECT/FAX'#13#10;
  InfoArea111 := 'HydraCom';
  InfoArea112 := 'Hydracom Bi-directional protocol';
  InfoArea113 := 'HYDRACOM.EXE';
  InfoArea115 := 'Port !P Speed !B Get !M';
  InfoArea114 := 'Port !P Speed !B Send !M';
  InfoFlag70 := 79;
  InfoFlag71 := 1;
  InfoArea116 := #24'cA\f5\a3'#24'a';
  InfoFlag72 := 0;
  InfoArea117 := 'Free slot';
  ProtFlag32 := 1;
  ProtFlag33 := 1;
  UserFlag9 := 1;
  for FileNum19 := 1 to 16 do begin
    with PFields2(@ConfFlag32Buffer[FileNum19])^ do begin
      Val := FileNum19Value;
      if FileNum19>12 then begin
        Val := 1;
      end;
      Val14 := 1;
      Val15 := 1;
      Val3 := 1;
      Val16 := 1;
      Val4 := 1;
    end;
  end;
  InfoFlag73 := 0;
  for FileNum19 := 1 to 6 do begin
    Slot38[FileNum19].v := 'AVATAR';
  end;
  for FileNum19 := 7 to 8 do begin
    Slot38[FileNum19].v := 'ANSI';
  end;
  InfoArea118 := 'VT52';
  InfoArea119 := 'VT102';
  InfoFlag74 := 0;
  InfoArea120 := 'TTY';
  for FileNum19 := 13 to 15 do begin
    Slot37[FileNum19].v := 'User '+LongStr(FileNum19 - 12);
  end;
  InfoArea122 := 'PROCOM23';
  InfoArea121 := 'Procomm';
  InfoFlag75 := 10;
  InfoFlag76 := 0;
  InfoFlag77 := 0;
  UserArea6 := 'ATS0=0^M';
  UserArea9 := GetDialogs;
  UserArea8 := 'DOWNLOAD\';
  UserArea7 := 'UPLOAD\';
  UserFlag10 := 1;
  UserFlag11 := 1;
  HostFlag4 := 5;
  UserFlag12 := 1;
  InfoBuf9View := 'RCVFAX 2 /p:1 /r:0 /w:c:\terminat\fax';
  InfoArea123 := 'Doorway';
  InfoArea124 := 'DOOR.BAT !P !B';
  InfoArea125 := 'Boot';
  InfoArea126 := 'BOOT.COM';
  InfoArea127 := 'BiModem';
  InfoBuf10View := 'BIMODEM.COM';
  UserFlag13 := 50;
  UserFlag14 := 90;
  InfoArea128 := 'PLEASE ENTER YOUR FULL NAME';
  InfoArea129 := 'WHAT IS YOUR NAME';
  InfoArea130 := 'WHAT IS YOUR FIRST AND LAST NAME';
  InfoArea131 := 'WHAT IS YOUR FIRST NAME';
  InfoArea132 := 'ENTER YOUR FIRST AND LAST NAME';
  InfoArea133 := 'YOUR NAME';
  InfoArea134 := 'ENTER YOUR FULL NAME';
  InfoArea135 := 'USERNAME';
  InfoArea136 := 'NAME    :';
  InfoArea137 := 'USER ID:';
  InfoArea140 := 'PASSWORD';
  if InfoNum4=45 then begin
    InfoArea138 := 'HVAD HEDDER DU';
    InfoArea139 := 'INDTAST DIT NAVN';
    InfoArea141 := 'KODEORD';
  end;
  InfoArea142 := 'Escapes, Name, Password';
  InfoArea156 := '!E!W!N!P';
  InfoArea143 := 'Escapes, Name, Y, Password';
  InfoArea157 := '!E!W!NY!13!P';
  InfoArea144 := 'Escapes, Name, J, Password';
  InfoArea158 := '!E!W!NJ!13!P';
  InfoArea145 := 'Escapes, First, Last name, Password';
  InfoArea159 := '!E!W!F!L!P';
  InfoArea146 := 'Escapes, IEMSI';
  InfoArea160 := '!E';
  InfoArea147 := 'Name, Password';
  InfoArea161 := '!W!N!P';
  InfoArea148 := 'Name, Y, Password';
  InfoArea162 := '!W!NY!13!P';
  InfoArea149 := 'Name, J, Password';
  InfoArea163 := '!W!NJ!13!P';
  InfoArea150 := 'First name, Last name, Password';
  InfoArea164 := '!W!F!L!P';
  InfoArea151 := 'Disable autologin and IEMSI';
  InfoArea165 := '!I';
  InfoArea152 := '1 Escape, Name, Password';
  InfoArea166 := '!27!W!N!P';
  InfoArea153 := 'PCBoard (e.g. The Owl''s Nest)';
  InfoArea167 := '!13!D1!13!W!N!13!P';
  InfoArea154 := 'InfoNet World-Connect CompuServe';
  InfoArea168 := '!D3!13!13!13!D3C!13!D3CPS!13!W!N!P';
  InfoArea155 := 'InfoNet Euro-Connect CompuServe';
  InfoArea169 := '!D3!13!13!13!D3C!13!D3CSF!13!W!N!P';
  KeysFlag17 := 1;
  KeysFlag18 := 1;
  UserFlag24 := 10;
  InfoBuf11View := GetCountry5(InfoNum7);
  InfoFlag78 := 0;
  randomize;
  InfoFlag80 := 1;
  InfoNum8Count := 7274732;
  InfoNum9 := 9999;
  InfoArea171 := 'Guest';
  InfoArea172 := 'Guest';
  InfoArea173 := 'Terminat';
  InfoArea174 := 'Terminat';
  if InfoNum4=49 then begin
    InfoArea175 := 'Gast';
    InfoArea176 := 'Gast';
  end;
  SetuNum5 := GetCountry7(InfoNum4);
  for FileNum19 := 1 to 10 do begin
    with TFields3(UserBuf5Buffer2[FileNum19]) do begin
      Num6 := SetuNum5;
      Val17 := 1;
      Val18 := 1;
      Val19 := 1;
      Val20 := 1;
      Val21 := 1;
      Val22 := 1;
      Val23 := 1;
      Val24 := 1;
      Val25 := 1;
    end;
  end;
  InfoFlag81 := 0;
  InfoFlag82 := 0;
  InfoFlag83 := 1;
  UserArea11 := 'TERMINAT.CST';
  UserArea12 := 'ALTERNA1.CST';
  UserArea13 := 'ALTERNA2.CST';
  findfirst(UserArea11, 32, SearchRec(ConfBuf9View));                   { Start the directory search. }
  if DosStatus<>0 then begin
    findfirst(UtilFlag6View+UserArea11, 32, SearchRec(ConfBuf9View));
    if DosStatus<>0 then begin
      InfoFlag83 := 0;
    end;
  end;
  FidoFlag11 := 1;
  FidoFlag12 := 1;
  if InfoNum4=972 then begin
    CallArea := 'á"ô';
  end else begin
    CallArea := CpuPArea2;
  end;
  UserFlag28 := CpuPFlag13;
  UserArea14 := 'USD';
  UserTotal4 := 0;
  ExtPArea2 := 'TERMINAT.ASC';
  DialArea32 := 'SEARCHER.TXT';
  DialArea33 := 'CARRIERS.TXT';
  DialArea34 := 'ATDT';
  DialFlag16Word := 15;
  FileArea4 := UtilFlag6View+'DANBBS.*';
  DialBuf4View := UtilFlag6View+'TERMINAT.HIS';
  for FileNum19 := 1 to 8 do begin
    with TFields4(UserBuf12Buffer[FileNum19]) do begin
      Val26 := 1;
      Val27 := 1;
      Val28 := 1;
    end;
  end;
  InfoArea181 := 'DAN BBS';
  InfoArea182 := '43623990';
  if InfoNum4<>45 then begin
    InfoFlag85 := 0;
    InfoFlag84 := 6;
    InfoArea182 := '45 43623990';
  end;
  FidoFlag13 := 1;
  UserFlag34 := 1;
  FidoFlag19 := 1;
  EmsiFlag4 := 1;
  FidoFlag20 := 1;
  UserFlag35 := 1;
  UserArea15 := 'IN\';
  NodeArea := 'OUT\ZONE\';
  InfoArea183 := UtilFlag6View+'NODELIST.*';
  if InfoNum7=45 then begin
    InfoBuf12View := 'DK-POINT.LST';
  end;
  UserArea16 := 'PASSWORD.TXT';
  InfoArea184 := LongStr(InfoNum7)+'-';
  if InfoNum7Value in [39, 44, 61] then begin
    InfoArea185 := '0';
  end;
  for FileNum19 := 1 to 10 do begin
    Slot39[FileNum19].v := 1;
    Slot40[FileNum19].v := 100;
  end;
  UserFlag37 := 1;
  FidoFlag14 := 3;
  UserArea17 := 'TMAIL\TMAIL.EXE !M !E';
  UserArea18 := 'TMAIL\TMAIL.EXE /CLEAN !M !E';
  UserArea19 := 'TMAIL\TMAIL.EXE /SCAN !M !E';
  FidoArea := '2:236/111';
  FileArea5 := 'DANHOME.EXE';
  PhonFlag24 := 1;
  PhonFlag25 := 24;
  PhonFlag26 := 26;
  PhonFlag27 := 33;
  PhonFlag28 := 35;
  PhonFlag29 := 39;
  PhonFlag30 := 49;
  PhonFlag31 := 79;
  PhonFlag32 := 81;
  PhonFlag33 := 108;
  FaxSFlag := 9;
  FaxSFlag3 := 1;
  FaxSTotal := 9600;
  FaxSFlag4 := 48;
  FaxRArea3 := 'TERMINATE';
  FaxSFlag5 := 1;
  FaxRFlag15 := 3;
  FaxDNum4Count := 113246268;
  FaxSFlag7 := 0;
  FaxSNum3 := 60;
  FaxSFlag6 := 0;
  case SetuFlag3 of
    1: begin
      ImpoFlag7Text := ' LITE';
    end;
    2: begin
      ImpoFlag7Text := ' PLUS';
    end;
    else begin
      ImpoFlag7 := 0;
    end;
  end;
  FaxSArea3 := 'Page $P of $N, Via Terminate'+ImpoFlag7Text+' $V:  $D  $T,  Sender:  $I';
  findfirst('FAX\*.*', 63, SearchRec(ConfBuf9View));                    { Start the directory search. }
  if DosStatus<>3 then begin
    FaxCArea5 := 'FAX\';
  end;
  findfirst('FAX\IN\*.*', 63, SearchRec(ConfBuf9View));
  if DosStatus<>3 then begin
    FaxRArea4 := 'FAX\IN\';
  end;
  findfirst('FAX\OUT\*.*', 63, SearchRec(ConfBuf9View));
  if DosStatus<>3 then begin
    FaxSArea4 := 'FAX\OUT\';
  end;
  if (InfoNum3=850) or (InfoNum3=857) or (InfoNum3=860) or (InfoNum3=863) or (InfoNum3=865) then begin
    InfoArea190 := 'T-'+LongStr(InfoNum3)+'.FNT';
  end else begin
    InfoArea190 := 'T-437.FNT';
  end;
  if InfoNum7=90 then begin
    InfoArea190 := 'T-857.FNT';
  end;
  FaxSFlag10 := 0;
  FaxSArea5 := 'LOGO.PCX';
  FaxRArea5 := 'COVER.TXT';
  FaxRArea6 := 'TERMINAT';
  FaxCArea2 := 'MULTI.LST';
  FaxCArea3 := 'MULTIFAX.TXT';
  FaxCArea4 := 'COVER.TXT';
  FaxCNum18 := 60;
  FaxRFlag17 := 1;
  FaxRArea7 := 'PRN';
  FaxRFlag18 := 1;
  FaxRFlag19 := 0;
  FaxRFlag20 := 0;
  FaxRFlag21 := 1;
  SetuFlag97 := 1;
  SetuFlag98 := 1;
  SetuFlag99 := 1;
  SetuFlag100 := 1;
  PortFlag3 := 1;
  PortFlag4 := 1;
  SetuFlag101 := 1;
  SetuFlag102 := 1;
  SetuFlag103 := 1;
  SetuFlag104 := 1;
  SetuFlag105 := 1;
  SetuFlag106 := 1;
  ModeFlag10 := 1;
  SetuFlag107 := 1;
  SetuFlag108 := 1;
  ProtFlag34 := 1;
  ProtFlag35 := 1;
  ProtFlag36 := 1;
  ProtFlag37 := 1;
  ProtFlag38 := 1;
  ProtFlag39 := 1;
  UserFlag39 := 1;
  UserFlag40 := 1;
  UserFlag41 := 1;
  UserFlag42 := 1;
  UserFlag43 := 1;
  UserFlag44 := 1;
  UserFlag45 := 1;
  UserFlag46 := 1;
  UserFlag47 := 2;
  UserFlag48 := 1;
  UserFlag49 := 1;
  UserFlag50 := 1;
  PhonFlag36 := 1;
  PhonFlag37 := 1;
  PhonFlag38 := 1;
  CallFlag3 := 1;
  PhonFlag39 := 1;
  FidoFlag21 := 1;
  FidoFlag22 := 1;
  UIFlag35 := 1;
  UIFlag36 := 1;
  UIFlag37 := 1;
  FaxRFlag22 := 1;
  FaxRFlag23 := 1;
  FaxCFlag2 := 1;
  FileFlag32 := 1;
  FaxSFlag11 := 1;
  FaxSFlag12 := 1;
  FaxSFlag13 := 1;
  UtilFlag15 := 1;
  InfoFlag89 := 1;
  UIFlag38 := 1;
  FileFlag22 := 1;
  FileFlag23 := 1;
  FileFlag24 := 0;
  FileFlag26View := '\';
  InfoFlag88View := '\';
  FileTotal := 1000000;
  FileFlag30 := 1;
  ZonePosn := -1;
  if Val32<>0 then begin
    DialFlag12 := 0;
    SetuFlag81 := 1;
    XferFlag8 := 1;
    InfoFlag3 := 1;
    SetuFlag51 := 0;
    ZmodFlag5 := 0;
    SetuFlag112 := 0;
    DirectVideo := 1;
    SetuFlag22 := 1;
    EngFlag6 := 1;
    SetuFlag20 := 1;
    StarFlag3 := 1;
    SetuFlag79 := 1;
    DialFlag10 := 0;
    FileFlag25 := 0;
    FileFlag17 := 42;
    RunWindows3;
    ShowTermUtil4;
    TermLogoCopyData(CentreCol - 25, (ScreenRows shr 1) - 2);
    TermLogoCopyData(CentreCol + 5, (ScreenRows shr 1) - 2);
    UserFlag51 := 7;
    WriteAt(1, 1, 'We hope that Terminate will be your eyes to the world. Read next lines');
    WriteAt(1, 2, 'To make things a little easier for you to setup, everything is allready');
    WriteAt(1, 3, 'changed to best performance. Terminate has been developed together with');
    WriteAt(1, 4, 'several blind people, who all have got the changes that they requested.');
    WriteAt(1, 5, 'Please if you have any suggestions that particular can help blind people');
    WriteAt(1, 6, 'send a letter to us at once, so it can be included at soon as possible.');
    WriteAt(1, 7, 'SerWiz Comm, the worldwide distributor of Terminate. Press any key to continue');
    MoveCursor(1, 1);
    ReadKeyCode;
    ScanWinPick2;
    CloseTermUtil;
    if (ShowDialogs(PadRight('Color palette', 70), 'Blind palette or press cursor down',
'Monochrome palette or press cursor up', 1, 1))=1 then begin
      DispatchInfoText2(14);
    end else begin
      DispatchInfoText2(8);
    end;
    if ConfirmChoice('Do you want to view BLIND.DOC using your external editor', 0, 1)<>0 then begin
      ReportDialogsEditor('DOCS\BLIND.DOC');
    end;
  end;
  InfoArea54 := 'Q.EXE !M!E';
  InfoFlag45View := '-N@LINE';
  InfoArea55 := '@LIST';
  if Arg=0 then begin
    findfirst('LANGUAGE\TERMINAT.HLP', 32, SearchRec(ConfBuf9View));    { Start the directory search. }
    if (DosStatus=0) and (ShowDialogs('Language for online manuals', 'Local language', 'English', 2, 1)=1) then begin
      HelpFlag4View := 'LANGUAGE\';
    end;
    ImpoFlag := 255;
    if pos('/NOIMPORT ', StarArea3)=0 then begin
      ImportPBReadBlockPassword;
    end;
    if Arg=0 then begin
      FileNum19 := 0;
      ImpoFlag7Text := fsearch('Q.EXE', getenv('PATH'));
      if ImpoFlag7<>0 then begin
        inc(FileNum19);
        HostBuf3Buffer[FileNum19] := ImpoFlag7Text;
      end;
      ImpoFlag7Text := fsearch('EDIT.COM', getenv('PATH'));
      if ImpoFlag7<>0 then begin
        inc(FileNum19);
        HostBuf3Buffer[FileNum19] := ImpoFlag7Text;
      end;
      ImpoFlag7Text := fsearch('NCEDIT.EXE', getenv('PATH'));
      if ImpoFlag7<>0 then begin
        inc(FileNum19);
        HostBuf3Buffer[FileNum19] := ImpoFlag7Text;
      end;
      if FileNum19>0 then begin
        for SetuNum5 := 1 to FileNum19 do begin
          HostBuf3Buffer[FileNum19] := fexpand(HostBuf3Buffer[FileNum19]);
        end;
        ImpoFlag7Text := '           Select ASCII editor for editing DOS text files           ';
        SetuNum5 := FileNum19;
        if FileNum19=1 then begin
          InfoArea54 := InfoArea191;
        end else begin
          if FileNum19=2 then begin
            FileNum19 := ShowDialogs(ImpoFlag7Text, InfoArea191, InfoFlag90View, 1, 1);
            InfoArea54 := HostBuf3Buffer[FileNum19];
          end else begin
            if FileNum19=3 then begin
              FileNum19 := ShowDialogs2(ImpoFlag7Text, InfoArea191, InfoFlag90View, InfoArea192, 1, 1);
              InfoArea54 := HostBuf3Buffer[FileNum19];
            end;
          end;
        end;
        if pos('Q.EXE', InfoArea54)=0 then begin
          InfoFlag45 := 0;
        end;
        InfoArea54 := InfoArea54+' !E!M';
      end;
      FileNum19 := 0;
      ImpoFlag7Text := fsearch('LIST.COM', getenv('PATH'));
      if ImpoFlag7<>0 then begin
        inc(FileNum19);
        HostBuf3Buffer[FileNum19] := ImpoFlag7Text;
      end;
      ImpoFlag7Text := fsearch('WPVIEW.EXE', getenv('PATH'));
      if ImpoFlag7<>0 then begin
        inc(FileNum19);
        HostBuf3Buffer[FileNum19] := ImpoFlag7Text;
      end;
      ImpoFlag7Text := fsearch(ProgFlagView+'UTILS\SHO.COM', getenv('PATH'));
      if ImpoFlag7<>0 then begin
        inc(FileNum19);
        HostBuf3Buffer[FileNum19] := ImpoFlag7Text;
      end;
      if FileNum19>0 then begin
        for SetuNum5 := 1 to FileNum19 do begin
          HostBuf3Buffer[FileNum19] := fexpand(HostBuf3Buffer[FileNum19]);
        end;
        ImpoFlag7Text := '           Select file viewer                                       ';
        SetuNum5 := FileNum19;
        if FileNum19=1 then begin
          InfoArea55 := InfoArea191;
        end else begin
          if FileNum19=2 then begin
            FileNum19 := ShowDialogs(ImpoFlag7Text, InfoArea191, InfoFlag90View, 1, 1);
            InfoArea55 := HostBuf3Buffer[FileNum19];
          end else begin
            if FileNum19=3 then begin
              FileNum19 := ShowDialogs2(ImpoFlag7Text, InfoArea191, InfoFlag90View, InfoArea192, 1, 1);
              InfoArea55 := HostBuf3Buffer[FileNum19];
            end;
          end;
        end;
        InfoArea55 := InfoArea55+' !M!E';
      end;
    end;
    if (ImpoFlag=255) or (ImpoFlag<1) or (ImpoFlag>10) then begin
      ImpoFlag := 1;
      FidoFlag23 := 0;
      if ShowDialogs('Default device installation       ', 'Autodetect modem on port COM1-COM4',
'Select device manually', 1, 0)=1 then begin
        FidoFlag23 := RunInfoText;
      end;
      if FidoFlag23=0 then begin
        ShowConfigDevice(ScreenCols - 31, ImpoFlag);
      end;
      if LastKey<>65535 then begin
        ShowConfigBaud(60, ImpoFlagBuffer[ImpoFlag], 1);
      end;
      InfoArea17 := 'Async Modem COM2 7E1';
      InfoFlag36 := Slot7[ImpoFlag].v;
      InfoTotal7 := Slot9[ImpoFlag].v;
      InfoFlag37 := 7;
      InfoFlag38 := 69;
      InfoArea18 := 'Fax device';
      InfoFlag39 := Slot7[ImpoFlag].v;
      InfoTotal8 := 19200;
    end;
    FileNum18 := Slot9[ImpoFlag].v div 10;
    repeat
      ShowTermUtil2(InfoArea170, 'Name to use at logins (username)', 35, AllCharsView);
      InfoArea170 := TrimRight(InfoArea170);
    until InfoArea170Value<>0;
    InfoArea170 := GetStrUtil4(InfoArea170);
    ShowTermUtil2(InfoBuf11View, 'City / State / Country', 40, AllCharsView);
    repeat
      ShowTermUtil2(InfoFlag78View, 'Your phone numbers (voice, data, fax)', 40, AllCharsView);
    until InfoFlag78<>0;
    InfoTextAssignFileLog('AVATAR.KBD', '', '', '', '', '');
    InfoArea191 := '@';
    InfoFlag90 := 0;
    LastKey := ShowTermUtil2(InfoArea191, 'Internet address, RETURN=None/Accept (example: bobo@diku.dk)', 70,
  AllCharsView);
    if InfoArea191<>'@' then begin
      InfoArea177 := copy(InfoArea191, 1, 30);
      LastKey := ShowTermUtil2(InfoFlag90View, 'Internet password', 70, AllCharsView);
      InfoArea178 := copy(InfoFlag90View, 1, 24);
    end;
    InfoArea192 := ',';
    InfoArea193Value := 0;
    LastKey := ShowTermUtil2(InfoArea192, 'CompuServe address, RETURN=None/Accept (example: 100332,3335)', 70,
  AllCharsView);
    if InfoArea192<>',' then begin
      InfoArea179 := copy(InfoArea192, 1, 30);
      LastKey := ShowTermUtil2(InfoArea193, 'CompuServe password', 70, AllCharsView);
      InfoArea180 := copy(InfoArea193, 1, 24);
    end;
    FidoArea3 := FormatTermUtil3(FidoNum2View);
    LastKey := ShowTermUtil2(FidoArea3, 'Fidonet-style address, RETURN=None/Accept (example: 2:236/111.9999)', 70,
  AllCharsView);
    TermUtilClearBuffer2(FidoArea3, FidoNum2Value);
    if (InfoArea191<>'@') or (InfoFlag90View<>',') then begin
      InfoTextAssignFileLog('VT102.KBD', copy(InfoArea191, 1, 40), copy(InfoFlag90View, 1, 40), copy(InfoArea192, 1, 40),
  copy(InfoArea193, 1, 40), copy(
FidoArea3, 1, 40));
    end;
    if InfoFlag86=0 then begin
      InfoFlag86View := 'V32';
      InfoArea186 := 'HST';
      InfoArea187 := 'V32B';
      InfoArea188 := 'H16';
      InfoArea189 := 'ZYX';
      InfoFlag87 := 0;
    end;
    ShowImportPB2;
    assign(FidoStream, 'TMAIL\TMAIL.CFG');
    assign(FidoArea2File, 'TMAIL\TMAIL.NEW');
    reset(FidoStream);
    if ioresult=0 then begin
      rewrite(FidoArea2File);
      if ioresult=0 then begin
        {$I+}while (byte(eof(FidoStream)))=0 do begin{$I-}
          {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
          if (UpperString(WordAt(ImpoFlag7Text, 1))='USER') and (WordAt(ImpoFlag7Text, 2)='1') then begin
            {$I+}writeln(FidoArea2File, ImpoFlag7Text); {$I-}
            {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
            {$I+}writeln(FidoArea2File, 'Name        '+InfoArea170); {$I-}
            {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
            FidoFlag28View := FidoNum2View;
            {$I+}writeln(FidoArea2File, 'Address     '+FormatTermUtil3(FidoFlag28View)); {$I-}
            {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
            FidoNum6 := 0;
            {$I+}writeln(FidoArea2File, 'Route-To    '+FormatTermUtil3(FidoFlag28View)); {$I-}
          end else begin
            if UpperString(WordAt(ImpoFlag7Text, 1))='EDITOR' then begin
              {$I+}writeln(FidoArea2File, 'Editor      '+WordAt(InfoArea54, 1)+' @FILE'); {$I-}
              {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
              ImpoFlag7Text := 'LineCommand';
              if InfoFlag45=0 then begin
                ImpoFlag7Text := '% '+ImpoFlag7Text;
              end else begin
                ImpoFlag7Text := ImpoFlag7Text+' '+InfoFlag45View;
              end;
              {$I+}writeln(FidoArea2File, ImpoFlag7Text); {$I-}
            end else begin
              if UpperString(WordAt(ImpoFlag7Text, 1))='VIEWER' then begin
                {$I+}writeln(FidoArea2File, 'Viewer      '+WordAt(InfoArea55, 1)); {$I-}
              end else begin
                if UpperString(WordAt(ImpoFlag7Text, 1))='REALTIME24' then begin
                  if MenuFlag<>0 then begin
                    {$I+}writeln(FidoArea2File, ImpoFlag7Text); {$I-}
                  end else begin
                    {$I+}writeln(FidoArea2File, '% RealTime24'); {$I-}
                  end;
                end else begin
                  {$I+}writeln(FidoArea2File, ImpoFlag7Text); {$I-}
                end;
              end;
            end;
          end;
        end;
        close(FidoArea2File);
        FidoNum3 := ioresult;
      end;
      close(FidoStream);
      FidoNum3 := ioresult;
      if FidoNum3=0 then begin
        erase(FidoStreamView);
        rename(FidoArea2, 'TMAIL\TMAIL.CFG');
        FidoNum3 := ioresult;
      end;
    end;
    InfoArea55 := '@LIST';
    UserFlag2 := 0;
    InfoFlag79View := 'Secret';
    repeat
      ShowTermUtil2(InfoFlag79View, 'Default password', 24, AllCharsView);
    until (DialogsAllocBufferPassword(InfoFlag79View, 24)<>0) and (InfoFlag79<>0);
    UserFlag2 := 1;
    FidoBuf3View := GetStrUtil13(InfoArea170, 666);
    CloseWindow;
    RunWindows3;
  end else begin
    ImpoFlag := 1;
    assign(StarArea2, 'UPGRADE.CFG');
  end;
  TermUtilAssignFile3(0);
end;
end.
