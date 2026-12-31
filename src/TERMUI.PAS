{ Terminal helpers, keyboard translation, status line. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit TermUI;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure TermUIWriteLine(Arg: string; Arg2: byte);
procedure TermUIWriteBlock(var Arg2);
procedure RunTermUI;
procedure RunTermUI2;
procedure RunTermUI3(Arg: byte; Arg2: byte);
procedure TermUIAssignFileSend;
procedure RunTermUI4;
procedure RunTermUI6;
function TermUIFindFileDirectory(Arg2: TStr128): boolean;
function RunTermUI5(var Arg3; Arg4: byte; Arg: byte; Arg2: byte): boolean;
procedure TermUIAssignFileSend2;
procedure ShowTermUIScreen(Arg2: byte);
procedure RunTermUI7;
procedure ShowTermUI;
procedure SetTermUI;
implementation
uses InfoText, Config, TermHelp, Dialogs, Startup, TermLogo, FileTags, HostMode, EmsProbe, FaxRecv, TermUtil, ExtProto,
  FileMgr, LoginMac, ApCom, FileUtil, TermEmul, SoundQ, CpuProbe, StrCase, WinPick, KeyInput, TaskEnv, Windows, MouseDrv,
  MenuFmt, StrUtil, HexTools, XmsDrv, OpCrt;
type
  NlB=function(Arg5: longint): byte;
  TWriteProc=procedure(Arg5: longint; Arg6: byte);
  TBlock11=record case byte of 0: (f: byte); 1: (x: array[1..11] of byte) end;
  TBlock129=record case byte of 0: (f: byte); 1: (x: array[1..129] of byte) end;
  TBlock133=record case byte of 0: (f: byte); 1: (x: array[1..133] of byte) end;
  TBlock6=record case byte of 0: (f: byte); 1: (x: array[1..6] of byte) end;
  TBlock180=record case byte of 0: (f: array[0..29] of TBlock6); 1: (x: array[1..180] of byte) end;
  TBlock62=record case byte of 0: (f: shortint); 1: (x: array[1..6] of byte) end;
  TBlock1802=record case byte of 0: (f: array[0..29] of TBlock62); 1: (x: array[1..180] of byte) end;
  TBlock63=record case byte of 0: (f: integer); 1: (x: array[1..6] of byte) end;
  TBlock1803=record case byte of 0: (f: array[0..29] of TBlock63); 1: (x: array[1..180] of byte) end;
  TBlock1804=record case byte of 0: (f: array[0..29] of TByteArray6); 1: (x: array[1..180] of byte) end;
  TBlock1805=record case byte of 0: (f: byte); 1: (x: array[1..180] of byte) end;
  TBlock1806=record case byte of 0: (f: integer); 1: (x: array[1..180] of byte) end;
  TBlock190=record case byte of 0: (f: byte); 1: (x: array[1..190] of byte) end;
  TBlock21=record case byte of 0: (f: byte); 1: (x: array[1..21] of byte) end;
  TBlock3=record case byte of 0: (f: byte); 1: (x: array[1..3] of byte) end;
  TBlock51=record case byte of 0: (f: byte); 1: (x: array[1..51] of byte) end;
  TDataFile=file of byte;
  Temp=array[1..4] of char;
  TDataView=record case word of 0: (Buf2: array[0..64999] of byte);
    1: (Buf3: array[0..64999] of char);
    2: (Val: byte);
    3: (Buf4: array[1..503] of TStr128);
    4: (Buf5: array[1..503] of TBlock129);
    5: (Buf6: array[1..361] of TBlock1806);
    6: (Filler: array[1..1] of byte; Val2: byte);
    7: (Filler2: array[1..2] of byte; Val3: byte);
    8: (Filler3: array[1..2] of byte; Buf7: array[1..361] of TBlock1806);
    9: (Filler4: array[1..4] of byte; Buf8: array[1..361] of TBlock1805);
    10: (Filler5: array[1..5] of byte; Buf9: array[1..361] of TBlock1805);
    11: (Filler6: array[1..174] of byte; Buf10: array[2..361] of TBlock180);
    12: (Filler7: array[1..174] of byte; Buf11: array[2..361] of TBlock1803);
    13: (Filler8: array[1..174] of byte; Buf12: array[2..361] of TBlock1804);
    14: (Filler9: array[1..176] of byte; Buf13: array[2..361] of TBlock180);
    15: (Filler10: array[1..176] of byte; Buf14: array[2..361] of TBlock1803);
    16: (Filler11: array[1..178] of byte; Buf15: array[2..361] of TBlock1802);
    17: (Filler12: array[1..179] of byte; Buf16: array[2..361] of TBlock1802);
    18: (Filler13: array[1..8999] of byte; Buf17: array[0..56000] of byte);
    19: (Filler14: array[1..8999] of byte; Buf18: array[0..56000] of shortint);
    20: (Filler15: array[1..9049] of byte; Buf19: array[0..55950] of byte) end;
  TVariantFieldRec=record case word of 0: (Val4: byte);
    1: (Buf20: array[1..252] of byte);
    2: (Filler16: array[1..1] of byte; Val5: byte) end;
  TVariantFieldRec2=record case word of 0: (Temp2: TStr128);
    1: (Temp3: TStr128);
    2: (Val6: byte);
    3: (Buf21: array[1..129] of byte);
    4: (Buf22: array[0..128] of byte);
    5: (Filler17: array[1..1] of byte; Val7: byte);
    6: (Filler18: array[1..2] of byte; Val8: byte) end;
  TVariantFieldRec3=record case word of 0: (Temp4: TByteArray43);
    1: (Buf23: array[1..44] of byte);
    2: (Filler19: array[1..21] of byte; Val9: byte);
    3: (Filler20: array[1..30] of byte; Temp5: TStr13) end;
  POctet=^byte;
  PString=^string;
  PDataView=^TDataView;
var
  UILong2View: NlB absolute UILong2;
  UILongView: TWriteProc absolute UILong;
  CpuNamesBuffer: array[0..5955] of TBlock11 absolute CpuNames;
  DialBuf3Buffer: array[0..491] of TBlock133 absolute DialBuf3;
  DialBuf3Buffer2: array[0..491] of TStr132 absolute DialBuf3;
  UIFlag35Buffer: array[0..343] of TBlock190 absolute UIFlag35;
  UIBuf5Buffer: array[0..65519] of byte absolute UIBuf5;
  UIBuf6Buffer: array[0..65519] of byte absolute UIBuf6;
  UIFlag40Buffer: array[0..65519] of byte absolute UIFlag40;
  FileFlag15Buffer: array[0..65519] of byte absolute FileFlag15;
  UIBuf5Buffer2: array[0..65519] of char absolute UIBuf5;
  UIBuf6Buffer2: array[0..65519] of char absolute UIBuf6;
  SetuFlag15Buffer: array[0..3119] of TBlock21 absolute SetuFlag15;
  DialFlag16Buffer: array[0..32759] of integer absolute DialFlag16;
  ScreenShadesBuffer: array[0..21839] of TBlock3 absolute ScreenShades;
  ConfNum6Buffer: array[0..1283] of TBlock51 absolute ConfNum6;
  UINumValue: byte absolute UINum;
  UIFlagValue: byte absolute UIFlag;
  UIFlag2Value: byte absolute UIFlag2;
  KeysFlag2Value: byte absolute KeysFlag2;
  UIFlag3Value: byte absolute UIFlag3;
  UIFlag4Value: byte absolute UIFlag4;
  UINum3Value: byte absolute UINum3;
  UIFlag5Value: byte absolute UIFlag5;
  UIFlag6Value: byte absolute UIFlag6;
  UINum4Value: byte absolute UINum4;
  UIFlag7Value: byte absolute UIFlag7;
  UIFlag8Value: byte absolute UIFlag8;
  UINum5Value: byte absolute UINum5;
  UIFlag9Value: byte absolute UIFlag9;
  DialFlag6Value: byte absolute DialFlag6;
  ConfFlagValue: byte absolute ConfFlag;
  ConfFlag2Value: byte absolute ConfFlag2;
  Val10: byte absolute FileMode;
  UIBuf3Value: byte absolute UIBuf3;
  UIFlag12Value: byte absolute UIFlag12;
  UIFlag13Value: byte absolute UIFlag13;
  UIBuf4Value: byte absolute UIBuf4;
  UIBuf5Value: byte absolute UIBuf5;
  UIBuf6Value: byte absolute UIBuf6;
  UtilBuf6Value: byte absolute UtilBuf6;
  UIFlag14Value: byte absolute UIFlag14;
  UIFlag15Value: byte absolute UIFlag15;
  UIFlag16Value: byte absolute UIFlag16;
  UIFlag17Value: byte absolute UIFlag17;
  UIBuf7Value: byte absolute UIBuf7;
  UIFlag18Value: byte absolute UIFlag18;
  SounFlag2Value: byte absolute SounFlag2;
  CpuPNum2Value: byte absolute CpuPNum2;
  UIFlag19Value: byte absolute UIFlag19;
  UIFlag20Value: byte absolute UIFlag20;
  ConfFlag11Value: byte absolute ConfFlag11;
  UIFlag21Value: byte absolute UIFlag21;
  ConfFlag20Value: byte absolute ConfFlag20;
  ConfFlag21Value: byte absolute ConfFlag21;
  ConfFlag23Value: byte absolute ConfFlag23;
  ConfFlag24Value: byte absolute ConfFlag24;
  ConfFlag25Value: byte absolute ConfFlag25;
  ConfFlag26Value: byte absolute ConfFlag26;
  UIFlag22Value: byte absolute UIFlag22;
  UIFlag23Value: byte absolute UIFlag23;
  UIFlag24Value: byte absolute UIFlag24;
  UIFlag25Value: byte absolute UIFlag25;
  ConfFlag28Value: byte absolute ConfFlag28;
  ConfFlag29Value: byte absolute ConfFlag29;
  ConfFlag30Value: byte absolute ConfFlag30;
  UINum14Value: byte absolute UINum14;
  UIFlag26Value: byte absolute UIFlag26;
  UIFlag27Value: byte absolute UIFlag27;
  DialFlag12Value: byte absolute DialFlag12;
  DialFlag14Value: byte absolute DialFlag14;
  UINum16Value: byte absolute UINum16;
  ScreenColsValue: byte absolute ScreenCols;
  CentreColValue: byte absolute CentreCol;
  ScreenRowsValue: byte absolute ScreenRows;
  UIFlag28Value: byte absolute UIFlag28;
  MainFlag7Value: byte absolute MainFlag7;
  UIFlag29Value: byte absolute UIFlag29;
  HelpFlag2Value: byte absolute HelpFlag2;
  HelpFlag3Value: byte absolute HelpFlag3;
  MainFlag8Value: byte absolute MainFlag8;
  MainFlag9Value: byte absolute MainFlag9;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  ConfFlag39Value: byte absolute ConfFlag39;
  DialFlag19Value: byte absolute DialFlag19;
  InfoFlag14Value: byte absolute InfoFlag14;
  UIFlag30Value: byte absolute UIFlag30;
  InfoFlag15Value: byte absolute InfoFlag15;
  SetuFlag23Value: byte absolute SetuFlag23;
  KeysFlag9Value: byte absolute KeysFlag9;
  UIFlag32Value: byte absolute UIFlag32;
  UIFlag33Value: byte absolute UIFlag33;
  UIFlag34Value: byte absolute UIFlag34;
  UIFlag36Value: byte absolute UIFlag36;
  KeysFlag12Value: byte absolute KeysFlag12;
  UIBuf9Value: byte absolute UIBuf9;
  UIFlag37Value: byte absolute UIFlag37;
  UIFlag38Value: byte absolute UIFlag38;
  UIFlag39Value: byte absolute UIFlag39;
  HelpBuf8Value: byte absolute HelpBuf8;
  UIBuf10Value: byte absolute UIBuf10;
  DialFlag33Value: byte absolute DialFlag33;
  MainNum2Value: byte absolute MainNum2;
  ConfNum7Value: byte absolute ConfNum7;
  ConfNum8Value: byte absolute ConfNum8;
  UILong4Value: byte absolute UILong4;
  UINum17Value: byte absolute UINum17;
  UIBuf12Value: byte absolute UIBuf12;
  ConfFlag48Value: byte absolute ConfFlag48;
  UIFlag41Value: byte absolute UIFlag41;
  UIFlag42Value: byte absolute UIFlag42;
  DialFlag34Value: byte absolute DialFlag34;
  RegFFlag2Value: byte absolute RegFFlag2;
  InfoFlag169Value: byte absolute InfoFlag169;
  FileFlag15Value: byte absolute FileFlag15;
  UIFlag43Value: byte absolute UIFlag43;
  UIFlag44Value: byte absolute UIFlag44;
  FileFlag16Value: byte absolute FileFlag16;
  UIFlag45Value: byte absolute UIFlag45;
  UIBuf13Value: byte absolute UIBuf13;
  KeysFlag18Value: byte absolute KeysFlag18;
  KeysFlag19Value: byte absolute KeysFlag19;
  KeysFlag20Value: byte absolute KeysFlag20;
  KeysFlag21Value: byte absolute KeysFlag21;
  KeysFlag22Value: byte absolute KeysFlag22;
  StarFlag22Value: byte absolute StarFlag22;
  MainFlag18Value: byte absolute MainFlag18;
  ConfFlag3Ch: char absolute ConfFlag3;
  ConfFlag4Ch: char absolute ConfFlag4;
  UIFlag10Ch: char absolute UIFlag10;
  UIFlag11Ch: char absolute UIFlag11;
  DialFlag34Ch: char absolute DialFlag34;
  ConfBuf10View: file absolute ConfBuf10;
  UIBuf11View: file absolute UIBuf11;
  UINum14View: shortint absolute UINum14;
  UIFlagIndex: integer absolute UIFlag;
  UINum2Index: integer absolute UINum2;
  UIFlag5Index: integer absolute UIFlag5;
  UIFlag7Index: integer absolute UIFlag7;
  LastKeyIndex: integer absolute LastKey;
  UINum7Index: integer absolute UINum7;
  UINum8Index: integer absolute UINum8;
  UINum9Index: integer absolute UINum9;
  CpuPNumIndex: integer absolute CpuPNum;
  UIFlag19Index: integer absolute UIFlag19;
  ConfNum2Index: integer absolute ConfNum2;
  ConfNum3Index: integer absolute ConfNum3;
  UINum10Index: integer absolute UINum10;
  UINum11Index: integer absolute UINum11;
  UINum12Index: integer absolute UINum12;
  UINum13Index: integer absolute UINum13;
  UIFlag26Index: integer absolute UIFlag26;
  UINum15Index: integer absolute UINum15;
  VideoSegIndex: integer absolute VideoSeg;
  ConfNum5Index: integer absolute ConfNum5;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UILong4Index: integer absolute UILong4;
  UINum17Index: integer absolute UINum17;
  UIFlag41Index: integer absolute UIFlag41;
  DialNum13Index: integer absolute DialNum13;
  DialNum14Index: integer absolute DialNum14;
  DialBuf40Index: integer absolute DialBuf40;
  DosStatus: integer absolute DosError;                           { DOS result code }
  SwapBytesCount: longint absolute SwapBytes;
  UILong3Count: longint absolute UILong3;
  HostNum2Count: longint absolute HostNum2;
  PhonLong17Count: longint absolute PhonLong17;
  UIFlag12Flag: boolean absolute UIFlag12;
  UIFlag13Flag: boolean absolute UIFlag13;
  UIFlag45Flag: boolean absolute UIFlag45;
  SwapBytesPtr: pointer absolute SwapBytes;
  ShellEntryPtr: pointer absolute ShellEntry;
  ShellExitPtr: pointer absolute ShellExit;
  HelpBuf4Ptr: pointer absolute HelpBuf4;
  WinPLong2Ptr: pointer absolute WinPLong2;
  BlankFieldText: string absolute BlankField;
  UIBuf3Text: string absolute UIBuf3;
  StarFlag6Text: string absolute StarFlag6;
  UIBuf4Text: string absolute UIBuf4;
  CpuPBufText: string absolute CpuPBuf;
  UIBuf4View: TStr54 absolute UIBuf4;
  UIBuf9View: TStr60 absolute UIBuf9;
  UIFlag31Text: string absolute UIFlag31;
  ModeBuf26Text: string absolute ModeBuf26;
  UIBuf8Text: string absolute UIBuf8;
  InfoBuf64Text: string absolute InfoBuf64;
  SetuBuf19Text: string absolute SetuBuf19;
  HelpFlag4Text: string absolute HelpFlag4;
  UIBuf12View: TStr8 absolute UIBuf12;
  UIBuf9Text: string absolute UIBuf9;
  UIBuf12Text: string absolute UIBuf12;
  ProgBufText: string absolute ProgBuf;
  FileFlag15Text: string absolute FileFlag15;
  FileFlag16Text: string absolute FileFlag16;
  UtilBuf18Text: string absolute UtilBuf18;
  UIBuf13Text: string absolute UIBuf13;
  FidoFlag14Text: string absolute FidoFlag14;
  DialBuf39File: text absolute DialBuf39;
  MainBuf2File: text absolute MainBuf2;
  UINum6Word: word absolute UINum6;
  UINum9Word: word absolute UINum9;
  ConfNum5Word: word absolute ConfNum5;
  SetuNum7Word: word absolute SetuNum7;
  ConfNum7Word: word absolute ConfNum7;
  ConfNum8Word: word absolute ConfNum8;
  UILong4Word: word absolute UILong4;
  UILong5Word: word absolute UILong5;
  UILong6Word: word absolute UILong6;
  UIFlag41View: TByteArray20 absolute UIFlag41;
  ConfBuf11View: TByteArray43 absolute ConfBuf11;
{$F+}
procedure ShowTermUIKeyboard; forward;
{ Write a line of text. }
procedure TermUIWriteLine(Arg: string; Arg2: byte);
begin
  MainFlag18Value := UIFlag28Value;
  PositionWindows2;
  if (Arg2<>0) then
  begin
    MainFlag18Value := 140;
    writeln('Fatal: '+Arg+#10#10);
  end
  else
    writeln(Arg+#10#10);
  RunWindows3;
  halt(0);
end;
{ Write the buffered data. }
procedure TermUIWriteBlock(var Arg2);
begin
  RunConfig('Translate', InfoBuf64Text, 'XLT', Arg2);
  if ((not FileExists(InfoBuf64Text+string(Arg2)+'.XLT')) and (byte(Arg2)<>0)) then
  begin
    assign(ConfBuf10View, ExpandEnv(InfoBuf64Text+string(Arg2))+'.XLT');
    rewrite(ConfBuf10View, 1);
    if (ioresult=0) then
    begin
      {$I+}blockwrite(ConfBuf10View, UIBuf4Value, 55); {$I-}
      for ConfNum7Index := 1 to 2 do
      begin
        for ConfNum8Index := 0 to 255 do
        begin
          {$I+}blockwrite(ConfBuf10View, ConfNum8Value, 1, UILong4Word); {$I-}
        end;
      end;
      FileFlag15Text := PadRight('', 33);
      {$I+}blockwrite(ConfBuf10View, FileFlag15Value, 33); {$I-}
      close(ConfBuf10View);
      UINum17Index := ioresult;
    end
    else
      ShowErrorMessage('Could not create default tables', 1);
  end;
end;
{ Call the screen settings. }
procedure RunTermUI;
var Temp6: TStr79;
  Temp7: string absolute Temp6;
  Val11: byte absolute Temp6;
  Temp8: TStr79;
  Temp9: string absolute Temp8;
  Val12: byte absolute Temp8;
  { Write the text in the active window. }
  procedure DrawTermUI;
  begin
    if (UIFlag13Value<>0) then
    begin
      if (((ConfNum8Index * 16) + ConfNum7Index)=UIBuf5Buffer[((ConfNum8Index * 16) + ConfNum7Index)]) then
        MainFlag18Value := ConfFlag36Value
      else
        MainFlag18Value := ConfFlag35Value;
      if (UIFlag12Value<>0) then
        WriteAt(((ConfNum7Index*4) + 2), (ConfNum8Index + 4), ' '+UIBuf5Buffer2[((ConfNum8Index * 16) + ConfNum7Index)]+
  ' ')
      else
        WriteAt(((ConfNum7Index*4) + 2), (ConfNum8Index + 4), NumberField(UIBuf5Buffer[((ConfNum8Index * 16) +
  ConfNum7Index)], 3)+' ');
    end
    else
    begin
      if (((ConfNum8Index * 16) + ConfNum7Index)=UIBuf6Buffer[((ConfNum8Index * 16) + ConfNum7Index)]) then
        MainFlag18Value := ConfFlag36Value
      else
        MainFlag18Value := ConfFlag35Value;
      if (UIFlag12Value<>0) then
        WriteAt(((ConfNum7Index*4) + 2), (ConfNum8Index + 4), ' '+UIBuf6Buffer2[((ConfNum8Index * 16) + ConfNum7Index)]+
  ' ')
      else
        WriteAt(((ConfNum7Index*4) + 2), (ConfNum8Index + 4), NumberField(UIBuf6Buffer[((ConfNum8Index * 16) +
  ConfNum7Index)], 3)+' ');
    end;
  end;
  { Write the text in the active window. }
  procedure DrawTermUI2;
  begin
    MainFlag18Value := ConfFlag36Value;
    WriteAt(13, 1, PadRight(UIBuf13Text, 8));
    MainFlag18Value := ConfFlag36Value;
    WriteAt(13, 1, PadRight(UIBuf13Text, 8));
    WriteAt(13, 2, PadRight(UIBuf4Text, 53));
    MainFlag18Value := ConfFlag37Value;
    if (UIFlag13Value<>0) then
      WriteAt(47, 3, '( Incoming table )')
    else
      WriteAt(47, 3, '( Outgoing table )');
    for ConfNum8Index := 0 to 15 do
    begin
      for ConfNum7Index := 0 to 15 do
        DrawTermUI;
    end;
  end;
  { Window for Translation editor. }
  procedure TermUIReadBlockFile;
  var Num7: word;
    Idx: integer absolute Num7;
    Num8: word;
    Idx2: integer absolute Num8;
  begin
    if (ShowTermUtil3(Val11, ' File to convert ', 0) and (RunTermUI5(Val11, 46, 1, 1) and ShowTermUtil3(Val12,
  ' Output to which file ', 0))) then
    begin
      assign(ConfBuf10View, Temp7);
      reset(ConfBuf10View, 1);
      if (ioresult=0) then
      begin
        assign(UIBuf11View, Temp9);
        rewrite(UIBuf11View, 1);
        if (ioresult=0) then
        begin
          repeat
            blockread(ConfBuf10View, HelpBuf8Value, 4096, Num7);
            if (UIFlag13Value<>0) then
            begin
              for ConfNum7Word := 1 to Num7 do
                UIFlag40Buffer[ConfNum7Index] := UIBuf5Buffer[UIFlag40Buffer[ConfNum7Index]];
            end
            else
            begin
              for ConfNum7Word := 1 to Num7 do
                UIFlag40Buffer[ConfNum7Index] := UIBuf6Buffer[UIFlag40Buffer[ConfNum7Index]];
            end;
            blockwrite(UIBuf11View, HelpBuf8Value, Idx, Num8);          { Write the buffered data. }
          until ((Idx=0) or (Idx2<>Idx));
          close(UIBuf11View);
          ShowErrorMessage('Done', 1);
        end
        else
          ShowErrorMessage('Could not write to file', 1);
        close(ConfBuf10View);
      end
      else
        ShowErrorMessage('Could not open file', 1);
    end;
  end;
begin
  Temp6 := UIBuf8Text;
  Temp8 := 'XLATE.TXT';
  OpenWindow((CentreColValue - 33), 1, (CentreColValue + 33), 24, ConfFlag33Value, ConfFlag35Value, 3, 0, ConfFlag34Value,
  ' Translation editor ');
  RunWindows4;
  DrawTermUI2;
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 1, 'Filename :');
  WriteAt(2, 2, 'Comment  :');
  WriteAt(21, 1, '.XLT');
  PutCellAttr(2, 2, ConfFlag37Value);
  WriteAt(4, 21, 'R Reset  L Load  S Save  T Incoming/outgoing  U Ascii/Value');
  PutCellAttr(4, 21, ConfFlag37Value);
  PutCellAttr(13, 21, ConfFlag37Value);
  PutCellAttr(21, 21, ConfFlag37Value);
  PutCellAttr(29, 21, ConfFlag37Value);
  PutCellAttr(50, 21, ConfFlag37Value);
  WriteAt(17, 22, 'X Translate a file using this table');
  PutCellAttr(17, 22, ConfFlag37Value);
  SetHelpTopic('TERMINAT.HLP', '^bAlt-W^n');                            { Select help for this screen. }
  repeat
    MainFlag18Value := ConfFlag37Value;
    if (UIFlag12Value<>0) then
      WriteAt(2, 3, '('+NumberField(((UINum8Index * 16) + UINum7Index), 3)+')')
    else
      WriteAt(2, 3, '( '+chr(((UINum8Index * 16) + UINum7Index))+' )');
    for UILong4Index := 0 to 2 do
      PutCellAttr((longint(((UINum7Index*4) + 2)) + UILong4Word), (UINum8Index + 4), ConfFlag39Value);
    MoveCursor(((UINum7Index*4) + 2), (UINum8Index + 4));
    LastKeyIndex := ReadKeyCode;
    if (LastKeyIndex<>27) then
    begin
      ConfNum7Index := UINum7Index;
      ConfNum8Index := UINum8Index;
      DrawTermUI;
      case LastKeyIndex of
        315:
          ShowContextHelp;
        13, 32:
        begin
          if (UINum7Index>=8) then
            UILong4Index := 2
          else
            UILong4Index := 40;
          if (UIFlag13Value<>0) then
            ConfNum8Index := ShowWindows(UILong4Value, 2, ConfFlag39Value, ConfFlag33Value, ConfFlag36Value,
  ConfFlag34Value, UIBuf5Buffer[((UINum8Index * 16) + UINum7Index)], 0)
          else
            ConfNum8Index := ShowWindows(UILong4Value, 2, ConfFlag39Value, ConfFlag33Value, ConfFlag35Value,
  ConfFlag34Value, UIBuf6Buffer[((UINum8Index * 16) + UINum7Index)], 0);
          ConfNum7Index := UINum7Index;
          ConfNum8Index := UINum8Index;
          DrawTermUI;
        end;
        67, 99:
          ConfNum8Index := GetTermUtil(13, 2, 53, UIBuf4View);
        76, 108:
        begin
          TermUIWriteBlock(UIBuf13Value);
          TermUtilReadBlock;
          DrawTermUI2;
        end;
        82, 114:
        begin
          if (UIFlag13Value<>0) then
          begin
            for ConfNum7Index := 0 to 255 do
              UIBuf5Buffer[ConfNum7Index] := ConfNum7Value;
          end
          else
          begin
            for ConfNum7Index := 0 to 255 do
              UIBuf6Buffer[ConfNum7Index] := ConfNum7Value;
          end;
          DrawTermUI2;
        end;
        83, 115:
        begin
          if ShowTermUtil3(UIBuf13Value, 'Filename', 2) then
          begin
            MainFlag18Value := ConfFlag36Value;
            WriteAt(13, 1, PadRight(UIBuf13Text, 8));
            assign(ConfBuf10View, ExpandEnv(InfoBuf64Text+UIBuf13Text)+'.XLT');
            rewrite(ConfBuf10View, 1);
            if (ioresult=0) then
            begin
              {$I+}blockwrite(ConfBuf10View, UIBuf4Value, 55); {$I-}
              {$I+}blockwrite(ConfBuf10View, UIBuf5Value, 256); {$I-}
              {$I+}blockwrite(ConfBuf10View, UIBuf6Value, 256); {$I-}
              FileFlag15Text := PadRight('', 33);
              {$I+}blockwrite(ConfBuf10View, FileFlag15Value, 33); {$I-}
              close(ConfBuf10View);
              UINum17Index := ioresult;
              ShowErrorMessage('Tables has been saved', 1);
            end
            else
              ShowErrorMessage('Could not create default tables', 1);
          end;
        end;
        84, 116:
        begin
          UIFlag13Flag := (UIFlag13Value=0);
          DrawTermUI2;
        end;
        85, 117:
        begin
          UIFlag12Flag := (UIFlag12Value=0);
          DrawTermUI2;
        end;
        88, 120:
          TermUIReadBlockFile;
        328:
        begin
          if (UINum8Index=0) then
            UINum8Index := 15
          else
            dec(UINum8Index);
        end;
        336:
        begin
          if (UINum8Index=15) then
            UINum8Index := 0
          else
            inc(UINum8Index);
        end;
        327:
        begin
          if (UINum8Index=0) then
            UINum7Index := 0
          else
            UINum8Index := 0;
        end;
        335:
        begin
          if (UINum8Index=15) then
            UINum7Index := 15
          else
            UINum8Index := 15;
        end;
        329:
        begin
          dec(UINum8Index, 4);
          if (UINum8Index<0) then
            UINum8Index := 0;
        end;
        337:
        begin
          inc(UINum8Index, 4);
          if (UINum8Index>15) then
            UINum8Index := 15;
        end;
        271:
        begin
          dec(UINum7Index, 4);
          if (UINum7Index<0) then
            UINum7Index := 0;
        end;
        9:
        begin
          inc(UINum7Index, 4);
          if (UINum7Index>15) then
            UINum7Index := 15;
        end;
        331:
        begin
          dec(UINum7Index);
          if (UINum7Index<0) then
            UINum7Index := 15;
        end;
        333:
        begin
          inc(UINum7Index);
          if (UINum7Index>15) then
            UINum7Index := 0;
        end;
      end;
      LastKeyIndex := 0;
    end;
  until (LastKeyIndex=27);
  CloseWindow;
end;
{ Call the screen settings. }
procedure RunTermUI2;
var Total: longint;
  Idx3: integer absolute Total;
  Num9: word;
  Idx4: integer absolute Num9;
  { Allow for the width of the current screen. }
  procedure DrawTermUIText;
  begin
    MainFlag18Value := MainFlag9Value;
    WriteAt(1, ScreenRowsValue, PadRight(' K-Kill  I-Image  D-Buffer to disk  F-Find text  T-Tag files  G-Grab', (
  ScreenColsValue - 11))+
  '³          ');
  end;
  { Save the screen for the dialogue. }
  procedure ShowTermUIFile;
  var Idx: integer;
  begin
    MainFlag18Value := MainFlag9Value;
    WriteAt((ScreenColsValue - 7), ScreenRowsValue, NumberField((Total div ScreenColsValue), 3)+'/'+NumberField((Num9 div
  ScreenColsValue), 3));
    if ((Num9 - word((ScreenRowsValue * ScreenColsValue)))>Total) then
    begin
      UILong4Index := Idx3;
      for ConfNum8Word := 1 to (ScreenRowsValue - 1) do
      begin
        Idx := ((ScreenColsValue*2) * (ConfNum8Index - 1));
        for ConfNum7Word := 0 to (ScreenColsValue - 1) do
          memw[VideoSegIndex: ((ConfNum7Index*2) + Idx)] := (PDataView(ShellEntryPtr)^.Buf2[(UILong4Index +
  ConfNum7Index)] + swap(PDataView(ShellExitPtr)^.Buf2[(UILong4Index + ConfNum7Index)]));
        inc(UILong4Index, ScreenColsValue);
      end;
    end
    else
    begin
      UILong4Index := Idx3;
      for ConfNum8Word := 1 to word((((Num9 - Total) div ScreenColsValue) - 1)) do
      begin
        Idx := ((ScreenColsValue*2) * (ConfNum8Index - 1));
        for ConfNum7Word := 0 to (ScreenColsValue - 1) do
          memw[VideoSegIndex: ((ConfNum7Index*2) + Idx)] := (PDataView(ShellEntryPtr)^.Buf2[(UILong4Index +
  ConfNum7Index)] + swap(PDataView(ShellExitPtr)^.Buf2[(UILong4Index + ConfNum7Index)]));
        inc(UILong4Index, ScreenColsValue);
      end;
      UILong4Index := 0;
      for ConfNum8Word := ((Num9 - Total) div ScreenColsValue) to (ScreenRowsValue - 1) do
      begin
        Idx := ((ScreenColsValue*2) * (ConfNum8Index - 1));
        for ConfNum7Word := 0 to (ScreenColsValue - 1) do
          memw[VideoSegIndex: ((ConfNum7Index*2) + Idx)] := (PDataView(ShellEntryPtr)^.Buf2[(UILong4Index +
  ConfNum7Index)] + swap(PDataView(ShellExitPtr)^.Buf2[(UILong4Index + ConfNum7Index)]));
        inc(UILong4Index, ScreenColsValue);
      end;
    end;
  end;
begin
  OpenWindow(1, 1, ScreenColsValue, ScreenRowsValue, ConfFlag33Value, ConfFlag35Value, 0, 0, ConfFlag34Value, '');
  RunWindows4;
  DrawTermUIText;
  if ((ConfNum5Word mod ScreenColsValue)=0) then
    Idx4 := ConfNum5Index
  else
    Num9 := ((ConfNum5Word div ScreenColsValue) * ScreenColsValue);
  Total := UINum9Word;
  dec(Total, ((ScreenRowsValue - 1) * ScreenColsValue));
  if (Total<0) then
    Total := (Num9 + Total);
  ShowTermUIFile;
  LastKeyIndex := 0;
  repeat
    SetHelpTopic('TERMINAT.HLP', '^bAlt-B^n');                          { Select help for this screen. }
    LastKeyIndex := ReadKeyCode;
    if (LastKeyIndex<>27) then
    begin
      case LastKeyIndex of
        315:
          ShowContextHelp;
        328:
        begin
          dec(Total, ScreenColsValue);
          if (Total<0) then
            Total := (((Num9 div ScreenColsValue) * ScreenColsValue) - ScreenColsValue);
          ShowTermUIFile;
        end;
        336:
        begin
          inc(Total, ScreenColsValue);
          if ((((Num9 div ScreenColsValue) * ScreenColsValue) - ScreenColsValue)<Total) then
            Total := 0;
          ShowTermUIFile;
        end;
        329:
        begin
          dec(Total, (longint(ScreenColsValue) * (ScreenRowsValue - 1)));
          if (Total<0) then
            Total := (Num9 + Total);
          ShowTermUIFile;
        end;
        337:
        begin
          inc(Total, (longint(ScreenColsValue) * (ScreenRowsValue - 1)));
          if ((Num9 - ScreenColsValue)<Total) then
            Total := (Total - Num9);
          ShowTermUIFile;
        end;
        327:
        begin
          Total := (word((ScreenColsValue*2)) + UINum9Word);
          ShowTermUIFile;
        end;
        335:
        begin
          Total := UINum9Word;
          dec(Total, ((ScreenRowsValue - 2) * ScreenColsValue));
          if (Total<0) then
            Total := (Num9 + Total);
          ShowTermUIFile;
        end;
        75, 107:
        begin
          UINum9Index := 0;
          Total := 0;
          for ConfNum8Word := 0 to (Num9 - 1) do
          begin
            PDataView(ShellEntryPtr)^.Buf2[ConfNum8Index] := 32;
            PDataView(ShellExitPtr)^.Buf2[ConfNum8Index] := MainFlag8Value;
          end;
          ShowTermUIFile;
        end;
        73, 105:
          RunTermUI3((ScreenRowsValue - 1), ScreenColsValue);
        68, 100:
        begin
          FileFlag15Text := UtilBuf18Text;
          if ShowTermUtil3(FileFlag15Value, 'Save buffer in which file ?', 0) then
          begin
            if TermUtilAssignFile2(FileFlag15Text, 1) then
            begin
              MainFlag18Value := MainFlag9Value;
              {$I+}writeln(DialBuf39File, #13#10+RepeatChar(236, 79)); {$I-}
              {$I+}writeln(DialBuf39File, CentreText('Terminate scrollback buffer saved '+MenuFmtReadDate+' '+
  MenuFmtReadTime2, 40)); {$I-}
              {$I+}writeln(DialBuf39File, RepeatChar(236, 79)+#13#10); {$I-}
              ConfNum8Index := 0;
              while (ConfNum8Word<Num9) do
              begin
                if ((ConfNum8Word mod 800)=0) then
                  WriteAt((ScreenColsValue - 7), ScreenRowsValue, NumberField((ConfNum8Word div ScreenColsValue), 3));
                FileFlag15Value := 0;
                for ConfNum7Word := 0 to (ScreenColsValue - 1) do
                  FileFlag15Text := FileFlag15Text+PDataView(ShellEntryPtr)^.Buf3[(ConfNum7Index + ConfNum8Index)];
                {$I+}writeln(DialBuf39File, TrimRight(FileFlag15Text)); {$I-}
                inc(ConfNum8Index, ScreenColsValue);
              end;
              close(DialBuf39File);
              UINum17Index := ioresult;
              WriteAt((ScreenColsValue - 7), ScreenRowsValue, NumberField((Total div 80), 3));
            end
            else
              ShowErrorMessage('Unable to write to file', 1);
          end;
        end;
        70, 102:
        begin
          if ShowTermUtil3(UIBuf3Value, 'Keyword', 1) then
          begin
            MainFlag18Value := MainFlag9Value;
            ConfNum8Index := 0;
            while ((ConfNum8Word<Num9) and (LastKeyIndex<>27)) do
            begin
              if (((ConfNum8Word mod ScreenColsValue) * 10)=0) then
              begin
                WriteAt((ScreenColsValue - 7), ScreenRowsValue, NumberField((ConfNum8Word div ScreenColsValue), 3));
                if (KeyReady<>0) then
                  LastKeyIndex := ReadKeyCode;
              end;
              FileFlag15Value := ScreenColsValue;
              move(PDataView(ShellEntryPtr)^.Buf2[ConfNum8Index], mem[dseg: ofs(UIFlag43Value)], ScreenColsValue);
              FileFlag15Text := UpperText(FileFlag15Text);
              repeat
                UILong4Index := pos(UIBuf3Text, FileFlag15Text);
                if (UILong4Index<>0) then
                begin
                  for ConfNum7Word := 0 to (UIBuf3Value - 1) do
                    PDataView(ShellExitPtr)^.Buf2[(((ConfNum8Index + ConfNum7Index) + UILong4Index) - 1)] := (PDataView(
  ShellExitPtr)^.Buf2[(((ConfNum8Index + ConfNum7Index) + UILong4Index) -
  1)] or 128);
                  for ConfNum7Word := 1 to UILong4Word do
                    FileFlag15Buffer[ConfNum7Index] := 255;
                end;
              until (UILong4Index=0);
              inc(ConfNum8Index, ScreenColsValue);
            end;
            ShowTermUIFile;
          end;
        end;
        84, 116, 364:
        begin
          ShowFileTagsScreen;
          ShowTermUIFile;
          DrawTermUIText;
        end;
        71, 103, 293:
          RunWinPick3;
      end;
      LastKeyIndex := 0;
    end;
  until (LastKeyIndex=27);
  LastKeyIndex := 0;
  CloseWindow;
  RunWindows3;
end;
{ Access the text display directly. }
procedure RunTermUI3(Arg: byte; Arg2: byte);
begin
  if (MainNum2Value=0) then
  begin
    assign(MainBuf2File, ExpandEnv(SetuBuf19Text+UtilBuf18Text)+'.CAP');
    {$I+}settextbuf(MainBuf2File, UIBuf10Value, 2048); {$I-}
    append(MainBuf2File);
    if (ioresult<>0) then
    begin
      rewrite(MainBuf2File);
      if (ioresult<>0) then
      begin
        ShowErrorMessage('Unable to open capture file', 1);
        exit;
      end;
    end;
  end;
  {$I+}writeln(MainBuf2File, #13#10+RepeatChar(SetuFlag23Value, 79)); {$I-}
  {$I+}writeln(MainBuf2File, CentreText('Terminate image saved '+MenuFmtReadDate+' '+MenuFmtReadTime2, 40)); {$I-}
  {$I+}writeln(MainBuf2File, RepeatChar(236, 79)+#13#10); {$I-}
  for ConfNum8Word := 0 to (Arg - 1) do
  begin
    FileFlag15Value := 0;
    for ConfNum7Word := 0 to (Arg2 - 1) do
      FileFlag15Text := FileFlag15Text+char(mem[VideoSegIndex: ((ConfNum8Index * 160) + (ConfNum7Index*2))]);
    {$I+}writeln(MainBuf2File, TrimRight(FileFlag15Text)); {$I-}
  end;
  if (MainNum2Value=0) then
  begin
    close(MainBuf2File);
    UINum17Index := ioresult;
  end;
  ShowErrorMessage('Image saved', 1);
end;
{ Save the screen for the dialogue. }
procedure TermUIAssignFileSend;
var Buf24: array[1..4096] of byte;
  Val13: byte absolute Buf24;
  Temp10: text;
  Temp11: TStr100;
  Temp12: string absolute Temp11;
  Val14: byte;
  Val15: byte;
  Val16: byte;
  Val17: byte;
begin
  ConfFlag48Value := InfoFlag14Value;
  assign(Temp10, HelpFlag4Text+'ALT-Z.HLP');
  {$I+}settextbuf(Temp10, Val13, 4096); {$I-}
  reset(Temp10);
  if (ioresult=0) then
  begin
    Val15 := 1;
    Val16 := 0;
    Val17 := 4;
    OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 25, InfoFlag14Value, DialFlag19Value, 0, 0, 0, '');
    RunWindows4;
    while (not eof(Temp10)) do
    begin
      readln(Temp10, Temp11);
      if (UpperText(WordAt(Temp12, 1))='HELPSTART') then
      begin
        Val14 := 0;
        while ((not eof(Temp10)) and ((Val14<25) and (UpperText(WordAt(Temp12, 1))<>'HELPEND'))) do
        begin
          inc(Val14);
          readln(Temp10, Temp11);
          if (UpperText(WordAt(Temp12, 1))<>'HELPEND') then
            WriteAt(1, Val14, copy(Temp12, 1, 80));
        end;
      end
      else
      begin
        if (UpperText(WordAt(Temp12, 1))='HIGHLIGHT') then
          ColourRect(StrUtilParseNumber(WordAt(Temp12, 2)), StrUtilParseNumber(WordAt(Temp12, 3)), StrUtilParseNumber(
  WordAt(Temp12, 4)),
  StrUtilParseNumber(WordAt(Temp12, 5)), InfoFlag14Value);
      end;
    end;
    close(Temp10);
  end
  else
  begin
    Val15 := 0;
    Val16 := 1;
    Val17 := 3;
    OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 25, InfoFlag14Value, DialFlag19Value, 3, 0, 0, '');
    RunWindows4;
    MainFlag18Value := DialFlag19Value;
    WriteAt(1, 1, 'Alt-A Run editor          Alt-=  Load keymap       Alt-1  Sound        on/off');
    WriteAt(1, 2, 'Alt-B Scrollback buffer   Ct-End Send BREAK        Alt-2  ANSI music   on/off');
    WriteAt(1, 3, 'Alt-C Clear screen        ScrLck Doorway mode      Alt-3  Statusline   on/off');
    WriteAt(1, 4, 'Alt-D Dialing directory   Pg-Dn  Download          Alt-4  Usage log    on/off');
    WriteAt(1, 5, 'Alt-E Local echo          Pg-Up  Upload            Alt-5  Add linefeed on/off');
    WriteAt(1, 6, 'Alt-F File manager                                 Alt-6  IEMSI        on/off');
    WriteAt(1, 7, 'Alt-G Run script          Alt-O  Configuration     Alt-7  Change Ctrl  on/off');
    WriteAt(1, 8, 'Alt-H Hang-up phone       Alt-P  Comm Parameters   Alt-8  Change Alt   on/off');
    WriteAt(1, 9, 'Alt-I Screen Image                                 Alt-9  Change Sh+Ct on/off');
    WriteAt(1, 10, 'Alt-J Jump to DOS shell   Alt-X  Terminate         Alt-0  Auto capture on/off');
    WriteAt(1, 11, 'Alt-K String grabber');
    WriteAt(1, 12, 'Alt-L Capture on/off                               Alt-F1 Statusline left');
    WriteAt(1, 13, 'Alt-M Init/Screen/Host                             Alt-F2 Statusline right');
    WriteAt(1, 14, 'Alt-N Send username           Ctrl-Shift-F1        Alt-F3 Pause');
    WriteAt(1, 15, 'Alt-Q Quit autologin          Online manual        Alt-F4 IEMSI server');
    WriteAt(1, 16, 'Alt-R Download path                                Alt-F5 File tagger');
    WriteAt(1, 17, 'Alt-S Send password                                Alt-F6 Tag menu');
    WriteAt(1, 18, 'Alt-T Terminal emulation   Press F1 in any menu    Alt-F7 Point system');
    WriteAt(1, 19, 'Alt-U System information    to get online help     Alt-F8 System searcher');
    WriteAt(1, 20, 'Alt-V VISIBLE FAST (tm)                            Alt-F9 History strings');
    WriteAt(1, 21, 'Alt-W Translate editor                             Alt-F0 CD audio player');
    WriteAt(1, 22, 'Alt-Y Chat Mode');
    WriteAt(1, 23, 'Alt-Z Help menu           Sh-Esc Runtime info');
    MainFlag18Value := InfoFlag14Value;
    WriteAt(25, 0, ConfFlag3Ch);
    WriteAt(25, 24, ConfFlag4Ch);
    WriteAt(50, 0, ConfFlag3Ch);
    WriteAt(50, 24, ConfFlag4Ch);
    for Val14 := 1 to 23 do
    begin
      WriteAt(25, Val14, '³');
      WriteAt(50, Val14, '³');
    end;
    ColourRect(1, 1, 5, 23, ConfFlag48Value);
    ColourRect(27, 1, 32, 10, ConfFlag48Value);
    ColourRect(52, 1, 57, 23, ConfFlag48Value);
    ColourRect(27, 23, 32, 23, ConfFlag48Value);
    ColourRect(34, 18, 35, 18, ConfFlag48Value);
    ColourRect(31, 14, 43, 14, ConfFlag48Value);
    DrawWindows(29, 13, 45, 16, DialFlag19Value, 1, 0);
  end;
  ColourRect((((Val15 + 71) + Val16) + (ord((KeysFlag9Value=0)) * Val17)), (Val15 + 1), ((Val15 + 73) + (ord((
  KeysFlag9Value=0))*4)), (
  Val15 + 1), ConfFlag48Value);
  ColourRect((((Val15 + 71) + Val16) + (ord((KeysFlag2Value=0)) * Val17)), (Val15 + 2), ((Val15 + 73) + (ord((
  KeysFlag2Value=0))*4)), (
  Val15 + 2), ConfFlag48Value);
  ColourRect((((Val15 + 71) + Val16) + (ord((KeysFlag20Value=0)) * Val17)), (Val15 + 3), ((Val15 + 73) + (ord((
  KeysFlag20Value=0))*4)), (
  Val15 + 3), ConfFlag48Value);
  ColourRect((((Val15 + 71) + Val16) + (ord((KeysFlag19Value=0)) * Val17)), (Val15 + 4), ((Val15 + 73) + (ord((
  KeysFlag19Value=0))*4)), (
  Val15 + 4), ConfFlag48Value);
  ColourRect((((Val15 + 71) + Val16) + (ord((KeysFlag22Value=0)) * Val17)), (Val15 + 5), ((Val15 + 73) + (ord((
  KeysFlag22Value=0))*4)), (
  Val15 + 5), ConfFlag48Value);
  ColourRect((((Val15 + 71) + Val16) + (ord((KeysFlag12Value=0)) * Val17)), (Val15 + 6), ((Val15 + 73) + (ord((
  KeysFlag12Value=0))*4)), (
  Val15 + 6), ConfFlag48Value);
  ColourRect((((Val15 + 71) + Val16) + (ord((UIFlag32Value=0)) * Val17)), (Val15 + 7), ((Val15 + 73) + (ord((
  UIFlag32Value=0))*4)), (
  Val15 + 7), ConfFlag48Value);
  ColourRect((((Val15 + 71) + Val16) + (ord((UIFlag33Value=0)) * Val17)), (Val15 + 8), ((Val15 + 73) + (ord((
  UIFlag33Value=0))*4)), (
  Val15 + 8), ConfFlag48Value);
  ColourRect((((Val15 + 71) + Val16) + (ord((UIFlag34Value=0)) * Val17)), (Val15 + 9), ((Val15 + 73) + (ord((
  UIFlag34Value=0))*4)), (
  Val15 + 9), ConfFlag48Value);
  ColourRect((((Val15 + 71) + Val16) + (ord((KeysFlag18Value=0)) * Val17)), (Val15 + 10), ((Val15 + 73) + (ord((
  KeysFlag18Value=0))*4)), (
  Val15 + 10), ConfFlag48Value);
  while (KeyReady=0) do
    RunTaskEnv2;
  CloseWindow;
end;
{ Call the screen settings. }
procedure RunTermUI4;
var Total: longint;
  Total2: longint;
  Val18: byte absolute Total2;
  Total3: longint;
  Val19: byte absolute Total3;
  Total4: longint;
  Val20: byte absolute Total4;
  Total5: longint;
  Val21: byte absolute Total5;
  { Window for System information. }
  procedure ShowTermUISound;
  var Temp13: TVariantFieldRec;
    Temp14: Temp;
    Val22: byte absolute Temp14;
  begin
    UIFlag41Index := 20224;
    UILong6Word := sseg;
    UILong5Word := ofs(Val22);
    intr(16, Registers(UIFlag41View));
    if ((UIFlag41Value=79) and ((UIFlag42Value=0) and (Temp14='VESA'))) then
    begin
      WriteAt(11, 9, LongStr(Temp13.Val5)+'.'+LongStr(Temp13.Val4));
      ColourRect(2, 9, 15, 9, InfoFlag14Value);
    end;
  end;
begin
  OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 25, InfoFlag14Value, DialFlag19Value, 3, 0, DialFlag19Value,
  ' System information ');
  RunWindows4;
  MainFlag18Value := InfoFlag14Value;
  WriteAt(48, 0, ConfFlag3Ch);
  WriteAt(48, 24, ConfFlag4Ch);
  ProcessWindows(48, 1, 48, 23, 179);
  WriteAt(36, 0, ConfFlag3Ch);
  WriteAt(36, 24, ConfFlag4Ch);
  ProcessWindows(36, 1, 36, 23, 179);
  WriteAt(21, 0, ConfFlag3Ch);
  WriteAt(21, 24, ConfFlag4Ch);
  ProcessWindows(21, 1, 21, 23, 179);
  MainFlag18Value := DialFlag19Value;
  WriteAt(2, 2, 'Video adapter');
  WriteAt(2, 4, 'Hercules (720x348)');
  WriteAt(2, 5, 'CGA      (640x200)');
  WriteAt(2, 6, 'EGA      (640x350)');
  WriteAt(2, 7, 'MCGA     (640x480)');
  WriteAt(2, 8, 'VGA      (640x480)');
  WriteAt(2, 9, 'VESA');
  ColourRect(1, (DialFlag12Value + 4), 20, (DialFlag12Value + 4), InfoFlag14Value);
  ShowTermUISound;
  WriteAt(23, 2, 'Multitasker');
  for ConfNum7Index := 1 to 7 do
    WriteAt(23, (ConfNum7Index + 3), GetTaskEnv(ConfNum7Index));
  if (UINum14View>0) then
    ColourRect(22, (UINum14View + 3), 35, (UINum14View + 3), InfoFlag14Value);
  if ((UINum14Value in [2..3, 5]) and (UIFlag26Index<>0)) then
  begin
    WriteAt(32, (UINum14View + 3), LongStr(UIFlag27Value)+UIFlag31Text+ZeroPad(UIFlag26Value, 2));
    ColourRect(32, (UINum14View + 3), 35, (UINum14View + 3), InfoFlag14Value);
  end;
  WriteAt(38, 2, 'Processor');
  for ConfNum7Index := 0 to 10 do
    WriteAt(38, (ConfNum7Index + 4), PString(@CpuNamesBuffer[ConfNum7Index].f)^);
  if (word(CpuPNumIndex)<>65535) then
    ColourRect(37, (CpuPNumIndex + 4), 47, (CpuPNumIndex + 4), InfoFlag14Value);
  WriteAt(38, 15, 'Cache');
  PutCellAttr(38, 15, InfoFlag14Value);
  WriteAt(50, 2, 'Terminate        '+BlankFieldText);
  WriteAt(50, 3, 'Online time');
  WriteAt(50, 4, 'Date');
  WriteAt(50, 5, 'Time');
  WriteAt(50, 6, 'Operating system');
  if (lo(dosversion)>=20) then
    WriteAt(67, 6, 'OS/2 '+LongStr((lo(dosversion) div 10))+UIFlag31Text+ZeroPad(hi(dosversion), 2))
  else
    WriteAt(67, 6, 'DOS  '+LongStr(lo(dosversion))+UIFlag31Text+ZeroPad(hi(dosversion), 2));
  WriteAt(50, 7, 'FILES=           '+LongStr(word(RunCpuProbe4)));
  WriteAt(50, 8, 'Speed index     ');
  WriteAt(50, 9, 'MSCDEX (CD-ROM) ');
  if (UINumValue<>0) then
  begin
    if (UIFlagIndex=0) then
      WriteAt(67, 9, '<2.00')
    else
      WriteAt(67, 9, LongStr(UIFlag2Value)+UIFlag31Text+ZeroPad(UIFlagValue, 2));
  end
  else
    WriteAt(67, 9, 'No');
  WriteAt(50, 10, 'Mouse');
  if (MainFlag7Value<>0) then
    WriteAt(67, 10, 'Installed')
  else
    WriteAt(67, 10, 'None');
  WriteAt(50, 11, 'Biosdate         '+CpuPBufText);
  WriteAt(50, 12, 'IBM PS/2         '+YesNo(StarFlag22Value));
  WriteAt(50, 13, 'SHARE.EXE        '+YesNo(UIFlag3Value));
  WriteAt(50, 14, 'SuperStor        '+YesNo(UIFlag4Value));
  WriteAt(50, 15, 'Stacker          No');
  if (UIFlag19Index<>0) then
    WriteAt(67, 15, LongStr(UIFlag20Value)+UIFlag31Text+ZeroPad(UIFlag19Value, 2));
  WriteAt(50, 16, 'DoubleSpace      '+YesNo(UINum3Value));
  WriteAt(50, 17, 'Co-processor     '+YesNo(CpuPNum2Value));
  WriteAt(50, 18, 'Code page        '+LongStr(UINum6Word));
  WriteAt(50, 19, 'IPX              '+YesNo(UINum5Value));
  WriteAt(50, 20, 'Screen segment   $'+HexWord(VideoSegIndex));
  WriteAt(50, 21, '4DOS             No');
  if (UIFlag7Index<>0) then
    WriteAt(67, 21, LongStr(UIFlag7Value)+UIFlag31Text+ZeroPad(UIFlag8Value, 2));
  WriteAt(50, 22, 'XMS Free         0kb');
  WriteAt(50, 23, 'EMS Free         0kb');
  if (GetXmsDrv and (GetXmsDrv2(ConfNum7Value, ConfNum8Value)=0)) then
    WriteAt(67, 22, LongStr(ConfNum7Word)+'kb');
  if DetectEms then
    WriteAt(67, 23, LongStr(word((FreeEmsPagesCount * 16)))+'kb');
  ColourRect(67, 2, 78, 23, InfoFlag14Value);
  WriteAt(2, 11, 'Sound adapter');
  WriteAt(2, 13, 'Adlib');
  WriteAt(2, 14, 'Soundblaster');
  if ((SounFlag2Value<>0) and (UINum2Index=0)) then
    ColourRect(2, 13, 6, 13, InfoFlag14Value);
  if (UINum2Index<>0) then
  begin
    WriteAt(15, 14, '$'+copy(HexWord(UINum2Index), 2, 3));
    ColourRect(2, 14, 18, 14, InfoFlag14Value);
  end;
  if (UINum4Value<>0) then
  begin
    WriteAt(2, 17, 'HyperDisk');
    ColourRect(2, 17, 10, 17, InfoFlag14Value);
  end
  else
  begin
    WriteAt(2, 17, 'DiskCache');
    if (UIFlag5Index<>0) then
    begin
      ColourRect(2, 17, 10, 17, InfoFlag14Value);
      WriteAt(16, 17, LongStr(UIFlag6Value)+UIFlag31Text+ZeroPad(UIFlag5Value, 2));
      CpuProbeCallDos(Val18, Val19, Val20, Val21);
      MainFlag18Value := DialFlag19Value;
      if ((Total2<>1) or (Total3<>1)) then
      begin
        WriteAt(2, 18, 'Hits   '+NumberField(Total2, 11));
        WriteAt(2, 19, 'Misses '+NumberField(Total3, 11));
        if ((Total2 + Total3)<>0) then
          WriteAt(2, 20, '% Hits '+NumberField(((Total2 * 100) div (Total2 + Total3)), 11));
      end;
      WriteAt(2, 21, 'Size   '+NumberField(Total4, 11));
      WriteAt(2, 22, 'Windows'+NumberField(Total5, 11));
    end;
  end;
  MainFlag18Value := InfoFlag14Value;
  UIBuf12Value := 0;
  if (DialFlag33Value=0) then
    WriteAt(67, 3, 'Offline');
  StartClock(8);                                                        { Mark the start of the interval. }
  LastKeyIndex := 0;
  repeat
    if (KeyReady<>0) then
    begin
      LastKeyIndex := ReadKeyCode;
      if (GetWinPick10(LastKeyIndex)=67) then
      begin
        if (CpuPNumIndex>=8) then
        begin
          ConfNum7Index := ShowDialogs2('Change internal 486 8kb cache', 'On', 'Off', 'Exit', 3, 3);
          if (ConfNum7Index=1) then
            RunCpuProbe
          else
          begin
            if (ConfNum7Index=2) then
              RunCpuProbe2;
          end;
        end
        else
          ShowErrorMessage('There is no internal cache on this CPU', 1);
        LastKeyIndex := 0;
      end;
    end;
    if (UIBuf12Text<>MenuFmtReadTime3) then
    begin
      WriteAt(67, 4, TrimChars(MenuFmtReadDate, [32])+' ');
      if (DialFlag33Value<>0) then
        WriteAt(67, 3, GetMenuFmt(1));
      WriteAt(67, 5, MenuFmtReadTime3);
      UIBuf12View := MenuFmtReadTime3;
    end;
    Total := TimeTermUtil2;
    WriteAt(67, 8, LongStr((Total div 10))+UIFlag31Text+LongStr((Total mod 10))+'  ');
    if ((CpuPNumIndex=9) and (Total>1800)) then
    begin
      ColourRect(37, (CpuPNumIndex + 4), 47, (CpuPNumIndex + 4), DialFlag19Value);
      CpuPNumIndex := 10;
      ColourRect(37, (CpuPNumIndex + 4), 47, (CpuPNumIndex + 4), (InfoFlag14Value or 128));
    end;
    RunTaskEnv2;
  until (LastKeyIndex<>0);
  ScanWinPick;
  CloseWindow;
end;
{ Start the directory search. }
function TermUIFindFileDirectory(Arg2: TStr128): boolean;
var Temp15: TDataView absolute Arg2;
begin
  TermUIFindFileDirectory := false;
  if (Temp15.Val<>0) then
  begin
    if ((Temp15.Val>1) and ((Temp15.Val3=58) and ((Temp15.Val2 in [65..90]) and (disksize((Temp15.Val2 - 64))=(-1)))))
  then
      ShowErrorMessage('Drive not found', 1)
    else
    begin
      findfirst(ExpandEnv(Arg2)+'*.*', 63, SearchRec(ConfBuf11View));
      if ((DosStatus=0) or (DosStatus=18)) then
        TermUIFindFileDirectory := true
      else
      begin
        if (ConfirmChoice('Directory not found, try to create ?', 0, 1)<>0) then
        begin
          if MakeDirectories(Arg2) then
            TermUIFindFileDirectory := true
          else
            ShowErrorMessage('Could not create directory', 1);
        end;
      end;
    end;
  end
  else
    TermUIFindFileDirectory := true;
end;
{ Call the screen settings. }
function RunTermUI5(var Arg3; Arg4: byte; Arg: byte; Arg2: byte): boolean;
var Temp16: TVariantFieldRec2;
  Addr: pointer;
  Temp17: TStr12;
  Temp18: string absolute Temp17;
  Val23: byte;
  { Start the directory search. }
  procedure TermUIAllocBufferFile(Temp19: TStr128);
  var Temp20: TVariantFieldRec3;
  begin
    WriteColourAt(2, 2, ConfFlag37Value, PadRight(copy(Temp19, 1, 70), 70));
    findfirst(Temp19+'\'+Temp18, 39, SearchRec(ConfBuf11View));
    while (DosStatus=0) do
    begin
      if (Val23<20) then
      begin
        inc(Val23);
        PDataView(Addr)^.Buf4[Val23] := Temp19+'\'+FidoFlag14Text;
        WriteColourAt(2, (Val23 + 3), ConfFlag36Value, PString(@PDataView(Addr)^.Buf5[Val23].f)^);
      end
      else
      begin
        for ConfNum7Index := 1 to 19 do
          PDataView(Addr)^.Buf4[ConfNum7Index] := PString(@PDataView(Addr)^.Buf5[(ConfNum7Index + 1)].f)^;
        PDataView(Addr)^.Buf4[Val23] := Temp19+'\'+FidoFlag14Text;
        DispatchWindows(1, 2, 4, 70, 23, 1, ConfFlag35Value);
        WriteColourAt(2, (Val23 + 3), ConfFlag36Value, PString(@PDataView(Addr)^.Buf5[Val23].f)^);
      end;
      findnext(SearchRec(ConfBuf11View));
    end;
    findfirst(Temp19+'\*.*', 63, SearchRec(Temp20.Temp4));
    while ((DosStatus=0) and (KeyReady=0)) do
    begin
      if (length(Temp19+'\'+Temp20.Temp5)>129) then exit;
      if ((Temp20.Temp5<>'.') and ((Temp20.Temp5<>'..') and ((Temp20.Val9 and 16)=16))) then
        TermUIAllocBufferFile(Temp19+'\'+Temp20.Temp5);
      findnext(SearchRec(Temp20.Temp4));
    end;
  end;
begin
  Temp16.Temp2 := string(Arg3);
  getmem(Addr, 2580);                                                   { Allocate the work area. }
  RunTermUI5 := true;
  if (Temp16.Val6<>0) then
  begin
    if ((Temp16.Val6>1) and ((Temp16.Val8=58) and ((Temp16.Val7 in [65..90]) and (disksize((Temp16.Val7 - 64))=(-1)))))
  then
    begin
      ShowErrorMessage('Drive not found', 1);
      RunTermUI5 := false;
    end
    else
    begin
      assign(ConfBuf10View, Temp16.Temp3);
      ConfFlag48Value := Val10;
      Val10 := 192;
      reset(ConfBuf10View, 128);
      Val10 := ConfFlag48Value;
      UINum17Index := ioresult;
      if (UINum17Index=0) then
      begin
        close(ConfBuf10View);
        UINum17Index := ioresult;
      end;
      if ((UINum17Value in [2..3]) and (Arg2=0)) then
        ShowErrorMessage(FormatDialogsError(UINum17Index), 1)
      else
      begin
        if ((UINum17Value in [2..3, 18]) and (Arg2<>0)) then
        begin
          ConfNum7Index := Temp16.Val6;
          while ((ConfNum7Word>1) and (not (Temp16.Buf22[(ConfNum7Index - 1)] in [58, 92]))) do
            dec(ConfNum7Index);
          Temp17 := copy(Temp16.Temp3, ConfNum7Index, 255);
          FileFlag15Text := copy(Temp16.Temp3, 1, (ConfNum7Index - 1));
          Val23 := 0;
          findfirst(Temp16.Temp3, 32, SearchRec(ConfBuf11View));        { Start the directory search. }
          while ((DosStatus=0) and (Val23<20)) do
          begin
            inc(Val23);
            PDataView(Addr)^.Buf4[Val23] := FileFlag15Text+FidoFlag14Text;
            findnext(SearchRec(ConfBuf11View));
          end;
          InfoFlag169Value := 1;
          if ((Arg<>0) and (Val23=0)) then
            InfoFlag169Value := ConfirmChoice('File not found. Scan drives for matches', 0, 1);
          if (InfoFlag169Value<>0) then
          begin
            if (Val23=1) then
            begin
              Temp16.Temp2 := PString(Addr)^;
              ScanWinPick;
            end
            else
            begin
              OpenWindow(1, 1, ScreenColsValue, 25, ConfFlag33Value, ConfFlag35Value, 3, 0, ConfFlag34Value,
  ' File finder: Space=Next drive, Return=Select, ESC=Abort ');
              RunWindows4;
              WriteAt(2, 1, 'Searching for: ');
              WriteColourAt(17, 1, ConfFlag36Value, Temp18);
              if (Val23=0) then
              begin
                if ((FileFlag15Value=0) or (UIFlag44Value<>58)) then
                  FileFlag15Text := ProgBufText;
                RegFFlag2Value := UIFlag43Value;
                TermUIAllocBufferFile(copy(FileFlag15Text, 1, 2));
                if (KeyReady<>0) then
                  LastKeyIndex := ReadKeyCode;
                DialFlag34Value := 66;
                while ((DialFlag34Value<90) and ((LastKeyIndex<>13) and (LastKeyIndex<>27))) do
                begin
                  if (KeyReady<>0) then
                    LastKeyIndex := ReadKeyCode;
                  DialFlag34Value := (DialFlag34Value + 1);
                  HostNum2Count := (DialFlag34Value - 64);
                  PhonLong17Count := (longint(1) shl HostNum2Count);
                  if ((RegFFlag2Value<>DialFlag34Value) and (((UILong3Count and PhonLong17Count)<>0) and (disksize((
  DialFlag34Value - 64))<>(-1)))) then
                    TermUIAllocBufferFile(DialFlag34Ch+':');
                end;
              end
              else
              begin
                if (Val23>1) then
                begin
                  for ConfNum7Word := 1 to Val23 do
                    WriteAt(2, (ConfNum7Index + 3), PString(@PDataView(Addr)^.Buf5[ConfNum7Index].f)^);
                end;
              end;
              if (Val23=0) then
              begin
                if (LastKeyIndex<>27) then
                  ShowErrorMessage('Could not find file', 1);
                RunTermUI5 := false;
              end
              else
              begin
                if (Val23=1) then
                begin
                  Temp16.Temp2 := PString(Addr)^;
                  ScanWinPick;
                end
                else
                begin
                  ScanWinPick;
                  ConfFlag48Value := 1;
                  LastKeyIndex := PickItem(4, Val23, ConfFlag48Value, ConfFlag39Value, 2, (ScreenColsValue - 3), 0);
                  if (LastKeyIndex<>27) then
                    Temp16.Temp2 := PString(@PDataView(Addr)^.Buf5[ConfFlag48Value].f)^
                  else
                    RunTermUI5 := false;
                end;
              end;
              CloseWindow;
            end;
          end
          else
            RunTermUI5 := false;
        end
        else
        begin
          if (UINum17Index<>0) then
          begin
            ShowErrorMessage(FormatDialogsError(UINum17Index), 1);
            RunTermUI5 := false;
          end;
        end;
      end;
    end;
  end;
  TStr128(Arg3) := copy(Temp16.Temp3, 1, Arg4);
  freemem(Addr, 2580);                                                  { Return the work area to the heap. }
end;
{ Save the screen for the dialogue. }
procedure ShowTermUIKeyboard;
begin
  FileFlag15Text := ShowDialogsPassword('Lock keyboard');
  if ((LastKeyIndex=13) and (FileFlag15Value<>0)) then
  begin
    OpenWindow((CentreColValue - 9), 7, (CentreColValue + 9), 11, 112, 112, 3, 2, 112, '');
    RunWindows4;
    WriteAt(2, 2, 'Keyboard locked');
    StartClock(6);
    repeat
      ReadKeyCode;
      FileFlag16Text := ShowDialogsPassword('Unlock keyboard');
      if ((LastKeyIndex=13) and ((FileFlag16Value<>0) and (FileFlag15Text<>FileFlag16Text))) then
      begin
        for ConfNum8Index := 1 to 3 do
        begin
          for ConfNum7Index := 1200 downto 800 do
          begin
            RunSoundQ3(ConfNum7Index);
            WaitMillis(2);
            RunSoundQ3((1300 - ConfNum7Index));
            WaitMillis(2);
          end;
        end;
        RunSoundQ4;
      end;
      ScanWinPick;
    until (FileFlag15Text=FileFlag16Text);
    CloseWindow;
  end;
end;
{ Window for Miscellaneous functions. }
procedure RunTermUI6;
begin
  if (ScreenColsValue=80) then
    OpenWindow(26, 5, 54, 21, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value, ' Miscellaneous functions ')
  else
    OpenWindow(2, 2, 30, 18, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value, ' Miscellaneous functions ');
  WriteColourAt(0, 3, ConfFlag33Value, 'Ã'+RepeatChar(196, 27)+'´');
  WriteColourAt(0, 9, ConfFlag33Value, 'Ã'+RepeatChar(196, 27)+'´');
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 1, 'Reset device/Init modem');
  WriteAt(2, 2, 'Send auto-answer string');
  WriteAt(2, 4, '25 lines');
  WriteAt(2, 5, '43/50 lines');
  for ConfNum7Index := 1 to 3 do
    WriteAt(4, (ConfNum7Index + 5), PString(@SetuFlag15Buffer[ConfNum7Index].f)^);
  WriteAt(2, 10, 'Hostmode');
  WriteAt(2, 11, 'Choose char to send');
  WriteAt(2, 12, 'Run Download Manager');
  WriteAt(2, 13, 'Lock keyboard');
  WriteAt(2, 14, 'Fax manager');
  WriteAt(2, 15, 'Screen blanker');
  PutCellAttr(20, 1, ConfFlag37Value);
  PutCellAttr(7, 2, ConfFlag37Value);
  PutCellAttr(9, 15, ConfFlag37Value);
  ColourRect(2, 4, 2, 5, ConfFlag37Value);
  MainFlag18Value := ConfFlag37Value;
  WriteAt(2, 6, 'S');
  WriteAt(2, 7, 'O');
  WriteAt(2, 8, 'E');
  ColourRect(2, 10, 2, 14, ConfFlag37Value);
  ConfFlagValue := 0;
  ConfFlag11Value := 0;
  UIFlag21Value := 0;
  ConfFlag20Value := 77;
  ConfFlag21Value := 65;
  ConfFlag23Value := 50;
  ConfFlag24Value := 52;
  ConfFlag25Value := 83;
  ConfFlag26Value := 79;
  UIFlag22Value := 69;
  UIFlag23Value := 72;
  UIFlag24Value := 67;
  UIFlag25Value := 82;
  ConfFlag28Value := 76;
  ConfFlag29Value := 70;
  ConfFlag30Value := 66;
  SetHelpTopic('TERMINAT.HLP', '^bAlt-M^n');                            { Select help for this screen. }
  HelpBuf4Ptr := @ShowContextHelp;
  LastKeyIndex := PickItem(1, 15, UIFlag37Value, ConfFlag39Value, 1, 0, 0);
  CloseWindow;
  if (LastKeyIndex=13) then
  begin
    case UIFlag37Value of
      1:
      begin
        RunTermUtil6;
        ReportTermUtilAddress;
        LastKeyIndex := ShowConfigSend(UIFlag39Value, 1);
        UIFlag18Value := 1;
        if (LastKeyIndex=13) then
          UpperTermUtilDial(PString(@ConfNum6Buffer[UIFlag39Value].f)^, 0)
        else
        begin
          if (LastKeyIndex=83) then
            ReportDialogsCarrier3(1, 1);
        end;
        UIFlag18Value := 0;
      end;
      2:
        UpperTermUtilDial(ModeBuf26Text, 0);
      4..8:
      begin
        if (UIFlag45Value<>0) then
          CloseWindow;
        case UIFlag37Value of
          4:
            RunWindows;
          5:
            RunWindows2;
          6..8:
          begin
            ConfNum8Index := ((UIFlag37Value - 6)*4);
            InfoFlag169Value := 0;
            for ConfNum7Index := 1 to 4 do
            begin
              if (DialFlag16Buffer[(ConfNum7Index + ConfNum8Index)]<>0) then
                InfoFlag169Value := 1;
            end;
            if (InfoFlag169Value<>0) then
            begin
              UIFlag41Index := DialFlag16Buffer[(ConfNum8Index + 1)];
              DialNum13Index := DialFlag16Buffer[(ConfNum8Index + 2)];
              DialNum14Index := DialFlag16Buffer[(ConfNum8Index + 3)];
              DialBuf40Index := DialFlag16Buffer[(ConfNum8Index + 4)];
              intr(16, Registers(UIFlag41View));
            end;
          end;
        end;
        ConfNum7Index := ScreenColsValue;
        WindowsCallDos;
        if (ScreenColsValue<>ConfNum7Index) then
        begin
          UINum9Index := 0;
          for ConfNum8Word := 0 to (ConfNum5Word - 1) do
          begin
            PDataView(ShellEntryPtr)^.Buf2[ConfNum8Index] := 32;
            PDataView(ShellExitPtr)^.Buf2[ConfNum8Index] := MainFlag8Value;
          end;
        end;
        SetDialogs2;
        UtilBuf6Value := 0;
        SetDialogs3;
        UINum15Index := ((((ScreenRowsValue - 1) * 256) + ScreenColsValue) - 1);
        PositionTermUtil5;
        if (UIFlag45Value<>0) then
        begin
          UIFlag45Value := 0;
          ShowTermUIScreen(0);
        end;
        if (MainFlag7Value<>0) then
        begin
          RunMouseDrv2;
          SetMouseDrv2;
          SetMouseDrv;
          SetMouseWindow(1, 1, ScreenColsValue, ScreenRowsValue);
        end;
        RunWindows3;
        RunTermEmul11(0, 0);
      end;
      10:
        RunHostMode;
      11:
      begin
        RegFFlag2Value := 0;
        ConfNum8Index := ShowWindows(40, 2, ConfFlag39Value, ConfFlag33Value, ConfFlag36Value, ConfFlag34Value,
  RegFFlag2Value, 0);
        if (ConfNum8Index<>27) then
          UILongView(SwapBytesCount, RegFFlag2Value);
      end;
      12:
      begin
        if (ConfirmChoice('Powerful function! Read Online Help first! Continue ?', 0, 1)<>0) then
          ExtProtoFindFileDownload(1);
      end;
      13:
        ShowTermUIKeyboard;
      14:
        ReportFaxRecv;
      15:
        RunTermUI7;
    end;
  end;
  if (word(LastKeyIndex)<>65535) then
    LastKeyIndex := 0;
end;
{ Window for History. }
procedure TermUIAssignFileSend2;
var Val24: byte;
begin
  OpenWindow(1, 1, ScreenColsValue, 21, ConfFlag33Value, ConfFlag35Value, 6, 0, ConfFlag34Value, ' History ');
  WriteColourAt(1, 17, ConfFlag33Value, 'Ú'+RepeatChar(196, (ScreenColsValue - 2))+'¿');
  WriteAt(1, 18, '³');
  WriteAt(ScreenColsValue, 18, '³');
  WriteAt(1, 19, '³');
  WriteAt(ScreenColsValue, 19, '³');
  WriteAt(1, 20, 'À');
  WriteAt(ScreenColsValue, 20, 'Ù');
  WriteColourAt((CentreColValue - 37), 18, ConfFlag35Value,
  'Return edit  Space send  L Load  S Save  I Import desc.  C Clear    Esc Exit');
  WriteAt((CentreColValue - 37), 19, 'R Remove first word');
  PutCellAttr((CentreColValue - 37), 19, ConfFlag37Value);
  ColourRect((CentreColValue - 37), 18, (CentreColValue - 32), 18, ConfFlag37Value);
  ColourRect((CentreColValue - 24), 18, (CentreColValue - 20), 18, ConfFlag37Value);
  PutCellAttr((CentreColValue - 12), 18, ConfFlag37Value);
  PutCellAttr((CentreColValue - 4), 18, ConfFlag37Value);
  PutCellAttr((CentreColValue + 4), 18, ConfFlag37Value);
  PutCellAttr((CentreColValue + 20), 18, ConfFlag37Value);
  ColourRect((CentreColValue + 31), 18, (CentreColValue + 33), 18, ConfFlag37Value);
  MainFlag18Value := ConfFlag36Value;
  for ConfNum7Index := 1 to 16 do
    WriteAt(1, ConfNum7Value, PString(@DialBuf3Buffer[ConfNum7Index].f)^);
  repeat
    ConfFlag2Value := 1;
    ConfNum2Index := 32;
    ConfNum3Index := 76;
    UINum10Index := 83;
    UINum11Index := 73;
    UINum12Index := 67;
    UINum13Index := 82;
    SetHelpTopic('TERMINAT.HLP', '^bAlt-F9^n');                         { Select help for this screen. }
    HelpBuf4Ptr := @ShowContextHelp;
    LastKeyIndex := PickItem(1, 16, UIFlag38Value, ConfFlag39Value, 1, ScreenColsValue, 0);
    if (LastKeyIndex=13) then
    begin
      DialFlag6Value := 0;
      LastKeyIndex := GetTermUtil(1, UIFlag38Value, (ScreenColsValue - 1), DialBuf3Buffer2[UIFlag38Value]);
      DialFlag6Value := 1;
      LastKeyIndex := 0;
    end
    else
    begin
      if (GetWinPick10(LastKeyIndex)=76) then
      begin
        DialFlag6Value := 0;
        FileFlag16Text := UIBuf9Text;
        if (ShowTermUtil3(UIBuf9Value, ' Load file into history ', 0) and DialogsAssignFile2(1)) then
        begin
          MainFlag18Value := ConfFlag36Value;
          for ConfNum7Index := 1 to 16 do
            WriteAt(1, ConfNum7Value, PadRight(PString(@DialBuf3Buffer[ConfNum7Index].f)^, ScreenColsValue));
          if ((FileFlag16Text<>UIBuf9Text) and (ConfirmChoice('Use this as history file', 0, 0)=0)) then
            UIBuf9View := FileFlag16Text;
        end;
        DialFlag6Value := 1;
        LastKeyIndex := 0;
      end
      else
      begin
        if (GetWinPick10(LastKeyIndex)=83) then
        begin
          DialFlag6Value := 0;
          FileFlag16Text := UIBuf9Text;
          if ShowTermUtil3(UIBuf9Value, ' Save history in file ', 0) then
          begin
            DialogsAssignFile3;
            if ((FileFlag16Text<>UIBuf9Text) and (ConfirmChoice('Use this as history file', 0, 0)=0)) then
              UIBuf9View := FileFlag16Text;
          end;
          DialFlag6Value := 1;
          LastKeyIndex := 0;
        end
        else
        begin
          if (GetWinPick10(LastKeyIndex)=82) then
          begin
            DialBuf3Buffer2[UIFlag38Value] := TrimLeft(SkipWord(PString(@DialBuf3Buffer[UIFlag38Value].f)^, 1));
            WriteAt(1, UIFlag38Value, PadRight(PString(@DialBuf3Buffer[UIFlag38Value].f)^, ScreenColsValue));
          end
          else
          begin
            if (GetWinPick10(LastKeyIndex)=67) then
            begin
              for ConfNum7Index := 1 to 16 do
              begin
                DialBuf3Buffer[ConfNum7Index].f := 0;
                WriteAt(1, ConfNum7Value, PadRight(PString(@DialBuf3Buffer[ConfNum7Index].f)^, ScreenColsValue));
              end;
            end
            else
            begin
              if (GetWinPick10(LastKeyIndex)=73) then
              begin
                FileMgrShowHelp(0);
                FileFlag16Text := FileFlag15Text;
                if ShowTermUtil3(FileFlag16Value, ' Enter complete filename to search for ', 0) then
                begin
                  Val24 := 0;
                  assign(DialBuf39File, GetStrCase(StrCaseCopyText5(FileFlag16Text))+'FILES.BBS');
                  {$I+}settextbuf(DialBuf39File, HelpBuf8Value, 4096); {$I-}
                  reset(DialBuf39File);
                  UINum17Index := ioresult;
                  if (UINum17Index<>0) then
                  begin
                    assign(DialBuf39File, GetStrCase(StrCaseCopyText5(FileFlag16Text))+'DESCRIPT.ION');
                    {$I+}settextbuf(DialBuf39File, HelpBuf8Value, 4096); {$I-}
                    reset(DialBuf39File);
                    UINum17Index := ioresult;
                    Val24 := 1;
                  end;
                  if (UINum17Index=0) then
                  begin
                    FileFlag16Text := StrCaseCopyText3(FileFlag16Text);
                    InfoFlag169Value := 0;
                    FileFlag15Value := 0;
{$I+}                    while ((not eof(DialBuf39File)) and (pos(FileFlag16Text, UpperText(FileFlag15Text))=0)) do{$I-}
                    begin
                      {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
                    end;
                    if (pos(FileFlag16Text, UpperText(FileFlag15Text))=1) then
                    begin
                      if (Val24=1) then
                        WinPickCopyText(FileFlag15Text)
                      else
                      begin
                        for ConfNum7Index := 1 to 16 do
                          DialBuf3Buffer[ConfNum7Index].f := 0;
                        MainFlag18Value := ConfFlag36Value;
                        ConfNum7Index := 0;
{$I+}                        while ((not eof(DialBuf39File)) and (ConfNum7Word<16)) do{$I-}
                        begin
                          if (FileFlag15Value<>0) then
                          begin
                            inc(ConfNum7Index);
                            DialBuf3Buffer2[ConfNum7Index] := copy(FileFlag15Text, 1, ScreenColsValue);
                          end;
                          {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
                        end;
                        for ConfNum7Index := 1 to 16 do
                          WriteAt(1, ConfNum7Value, PadRight(PString(@DialBuf3Buffer[ConfNum7Index].f)^,
  ScreenColsValue));
                      end;
                    end;
                    close(DialBuf39File);
                    UINum17Index := ioresult;
                  end;
                end;
                LastKeyIndex := 0;
              end;
            end;
          end;
        end;
      end;
    end;
  until ((LastKeyIndex=27) or (LastKeyIndex=32));
  if (LastKeyIndex=32) then
    PutString(SwapBytesPtr, PString(@DialBuf3Buffer[UIFlag38Value].f)^);
  CloseWindow;
end;
{ Save the screen for the dialogue. }
procedure ShowTermUIScreen(Arg2: byte);
begin
  TermUtilClearBuffer;
  UIFlag45Flag := (UIFlag45Value=0);
  if (UIFlag45Value<>0) then
  begin
    OpenWindow(1, 1, ScreenColsValue, (ScreenRowsValue - 4), ConfFlag33Value, ConfFlag35Value, 0, 0, 0, '');
    ColourRect(1, 2, ScreenColsValue, (word((ScreenRowsValue - 4)) div 2), UIFlag30Value);
    ColourRect(1, ((word((ScreenRowsValue - 5)) div 2) + 2), ScreenColsValue, (ScreenRowsValue - 5), InfoFlag15Value);
    MainFlag18Value := HelpFlag2Value;
    ProcessWindows3(1, 1, 205, ScreenColsValue);
    ProcessWindows3(1, ((word((ScreenRowsValue - 5)) div 2) + 1), 205, ScreenColsValue);
    ProcessWindows3(1, (ScreenRowsValue - 4), 205, ScreenColsValue);
    WriteAt((CentreColValue - 10), (ScreenRowsValue - 4), ' Alt-Y to abort chat ');
    WriteAt((CentreColValue - 27), ((word((ScreenRowsValue - 5)) div 2) + 1), UIFlag11Ch+' '#25' Local '#25' '+UIFlag10Ch+
  'ÍÍÍÍÍ'+UIFlag11Ch+
  ' Split screen chat '+UIFlag10Ch+'ÍÍÍÍÍ'+UIFlag11Ch+' '#24' Remote '#24' '+UIFlag10Ch);
    ColourRect((CentreColValue - 26), ((word((ScreenRowsValue - 5)) div 2) + 1), (CentreColValue - 16), ((word((
  ScreenRowsValue - 5)) div 2) + 1), HelpFlag3Value);
    ColourRect((CentreColValue + 18), ((word((ScreenRowsValue - 5)) div 2) + 1), (CentreColValue + 29), ((word((
  ScreenRowsValue - 5)) div 2) + 1), HelpFlag3Value);
    UIBuf7Value := KeysFlag21Value;
    KeysFlag21Value := 0;
    UIFlag14Value := 1;
    UIFlag15Value := 1;
    UIFlag16Value := 1;
    UIFlag17Value := 1;
    MoveCursor(1, 2);
    UINum16Value := 0;
    if ((Arg2<>0) and (UIFlag35Buffer[UIFlag36Value].f<>0)) then
    begin
      UpperTermUtilDial('**EMSI_CHTF5D4'#13, 0);
      StartClock(6);                                                    { Mark the start of the interval. }
      InfoFlag169Value := 0;
      while ((ElapsedSecs(6)<2) and (InfoFlag169Value=0)) do
      begin
        while (TermUtilCopyData(RegFFlag2Value) and (ElapsedSecs(6)<3)) do
          RunTaskEnv2;
        if (pos('**EMSI_ACKA490'#13, UpperText(StarFlag6Text))<>0) then
        begin
          InfoFlag169Value := 1;
          ShowErrorMessage('IEMSI chatter started in other end', 0);
        end;
      end;
      if (InfoFlag169Value=0) then
      begin
        PutString(SwapBytesPtr, 'Terminate full duplex chatter, please start your chatter'#13#10);
        ShowErrorMessage('No auto-chatter in other end', 0);
      end;
    end;
  end
  else
  begin
    CloseWindow;
    KeysFlag21Value := UIBuf7Value;
  end;
end;
{ Allocate the work area. }
procedure RunTermUI7;
var Addr2: pointer;
  Val25: byte;
  Val26: byte;
  Val27: byte;
  Idx5: integer;
begin
  WinPLong2Ptr := @RunWinPick2;
  randomize;
  if (CpuPNumIndex<6) then
    Val27 := 5
  else
  begin
    if (CpuPNumIndex<7) then
      Val27 := (RunStrUtil(3) + 10)
    else
      Val27 := (ScreenRowsValue - RunStrUtil(10));
  end;
  if (Val27>50) then
    Val27 := 50;
  getmem(Addr2, 9100);
  fillchar(POctet(Addr2)^, 9000, 0);
  InfoFlag169Value := DialFlag14Value;
  DialFlag14Value := 1;
  Idx5 := RunStrUtil(4);
  case Idx5 of
    0:
    begin
      for Idx5 := 1 to 50 do
        PDataView(Addr2)^.Buf19[Idx5] := (RunStrUtil(15) + 1);
    end;
    1:
    begin
      for Idx5 := 1 to 50 do
        PDataView(Addr2)^.Buf19[Idx5] := 4;
      Val27 := 1;
    end;
    2:
    begin
      for Idx5 := 1 to 50 do
        PDataView(Addr2)^.Buf19[Idx5] := 6;
    end;
    3:
    begin
      for Idx5 := 1 to 50 do
        PDataView(Addr2)^.Buf19[Idx5] := 7;
    end;
  end;
  OpenWindow(1, 1, ScreenColsValue, ScreenRowsValue, 7, 7, 0, 0, 0, '');
  RunWindows4;
  Val26 := 100;
  for Idx5 := 1 to 50 do
    PDataView(Addr2)^.Buf17[Idx5] := 6;
  if (UIFlag9Value<>0) then
  begin
    TermLogoCopyData2;
    WriteAt(1, 1, 'I hope that Terminate will be your eyes to the world, read next lines');
    WriteAt(1, 2, 'This is normally used as screen blanker, but you should turn it off by');
    WriteAt(1, 3, 'entering a 0 in Screen and Colors. If there is extra things you need,');
    WriteAt(1, 4, 'just send a letter the me. Press any key to continue.');
    MoveCursor(1, 1);
    LastKeyIndex := ReadKeyCode;
    ScanWinPick;
  end
  else
  begin
    if (UIFlag29Value<>0) then
    begin
      repeat
        for Val25 := 1 to Val27 do
        begin
          for Idx5 := (PDataView(Addr2)^.Buf18[Val25] + 1) downto PDataView(Addr2)^.Buf18[Val25] do
          begin
            if ((PDataView(Addr2)^.Buf11[Val25].f[Idx5].f>0) and ((PDataView(Addr2)^.Buf14[Val25].f[Idx5].f>0) and ((
  PDataView(
  Addr2)^.Buf11[Val25].f[Idx5].f<ScreenColsValue) and (PDataView(Addr2)^.Buf14[Val25].f[Idx5].f<ScreenRowsValue)))) then
              WriteAt(PDataView(Addr2)^.Buf10[Val25].f[Idx5].f, PDataView(Addr2)^.Buf13[Val25].f[Idx5].f, '  ');
          end;
          if (PDataView(Addr2)^.Buf6[Val25].f>=(ScreenColsValue - 4)) then
            PDataView(Addr2)^.Buf9[Val25].f := 255;
          if (PDataView(Addr2)^.Buf6[Val25].f<=4) then
            PDataView(Addr2)^.Buf9[Val25].f := 1;
          if (PDataView(Addr2)^.Buf7[Val25].f>=(ScreenRowsValue - 2)) then
            PDataView(Addr2)^.Buf8[Val25].f := 255;
          if (PDataView(Addr2)^.Buf7[Val25].f<=3) then
            PDataView(Addr2)^.Buf8[Val25].f := 1;
          for Idx5 := 30 downto 2 do
            PDataView(Addr2)^.Buf12[Val25].f[Idx5] := PDataView(Addr2)^.Buf12[Val25].f[(Idx5 - 1)];
          if (random(10)=1) then
          begin
            PDataView(Addr2)^.Buf8[Val25].f := (RunStrUtil(3) - 1);
            PDataView(Addr2)^.Buf9[Val25].f := (RunStrUtil(3) - 1);
            Val26 := (RunStrUtil(100) + 50);
            ConfNum8Index := RunStrUtil(2);
            if (PDataView(Addr2)^.Buf18[Val25]<=3) then
              inc(PDataView(Addr2)^.Buf17[Val25])
            else
            begin
              if (PDataView(Addr2)^.Buf18[Val25]>=29) then
                dec(PDataView(Addr2)^.Buf17[Val25])
              else
              begin
                if (ConfNum8Index=0) then
                  inc(PDataView(Addr2)^.Buf17[Val25])
                else
                  dec(PDataView(Addr2)^.Buf17[Val25]);
              end;
            end;
          end;
          PDataView(Addr2)^.Buf6[Val25].f := (PDataView(Addr2)^.Buf6[Val25].f + PDataView(Addr2)^.Buf16[Val25].f[Idx5].f);
          PDataView(Addr2)^.Buf7[Val25].f := (PDataView(Addr2)^.Buf7[Val25].f + PDataView(Addr2)^.Buf15[Val25].f[Idx5].f);
          for Idx5 := PDataView(Addr2)^.Buf18[Val25] downto 1 do
          begin
            MainFlag18Value := PDataView(Addr2)^.Buf19[Val25];
            if (Idx5<5) then
              WriteAt(PDataView(Addr2)^.Buf10[Val25].f[Idx5].f, PDataView(Addr2)^.Buf13[Val25].f[Idx5].f, PString(
  @ScreenShadesBuffer[Idx5].f)^)
            else
              WriteAt(PDataView(Addr2)^.Buf10[Val25].f[Idx5].f, PDataView(Addr2)^.Buf13[Val25].f[Idx5].f, '°°');
          end;
        end;
        if (UINum14View<=0) then
          WaitMillis(Val26)
        else
          RunTaskEnv2;
      until ((KeyReady<>0) or (GetMouseDrv or (GetWinPick4 or (GetWinPick3 or (GetWinPick2 or ((SetuNum7Word>0) and (
  SetuNum7Word<ElapsedSecs(6))))))));
    end
    else
    begin
      repeat
        for Idx5 := 1 to 50 do
          RunTaskEnv2;
      until ((KeyReady<>0) or ((UILong2View(SwapBytesCount)<>0) or (GetMouseDrv or (GetWinPick4 or (GetWinPick3 or (
  GetWinPick2 or ((
  SetuNum7Word>0) and (SetuNum7Word<ElapsedSecs(6)))))))));
    end;
  end;
  ScanInfoText;
  CloseWindow;
  DialFlag14Value := InfoFlag169Value;
  freemem(Addr2, 9100);                                                 { Return the work area to the heap. }
  if (KeyReady<>0) then
    LastKeyIndex := ReadKeyCode;
  if ((SetuNum7Word>0) and (SetuNum7Word<ElapsedSecs(6))) then
  begin
    RunStartup3;
    halt(0);
  end
  else
  begin
    while (not ReportLoginMacPassword(5)) do
    begin
    end;
  end;
  StartClock(6);
  WinPLong2Ptr := @RunTermUtil7;
end;
{ Save the screen for the dialogue. }
procedure ShowTermUI;
begin
  OpenWindow(2, 7, 79, 15, ConfFlag33Value, ConfFlag35Value, 3, 0, ConfFlag34Value, '');
  RunWindows4;
  WriteAt(2, 2, GetStrUtil13(']l"=×@'#255'­hïô:‘‘'#21'C„âÕéQú'#27'˜®õÖáÔ&ü', 2334));
  WriteAt(2, 3, GetStrUtil13('‡Å×ã _âëxù#MjÒU[×W€Öê)NHóˆ'#18'½E“ÑIªâmÞ'#2'Ž1ˆª™™ìúÉH'#11'amx7Ü'#1'&K§ÙaC˜Ç'#25'°',
  23453425));
  WriteAt(2, 4, GetStrUtil13('Åç'#30'—ZÚ'#5'qç¼'#18'½œ#,Æ'#21#3'O`5Ù'#0'«þúÛ×'#5'ƒ‰Æ¯ó85*êÄ'#13'–wñ%šÌ'#18#16#28'?Ð¦'+
  'Õ“­'#8''#31, 999));
  WriteAt(2, 6, GetStrUtil13('ç'#11'Z´}'#19'u—’7(M'#21'ˆ'#255'¶H}MÜ'#16'º ò'#23'2náM®'#29'*\'#21'>ZGùÏž®ÆÐ¼'#4'l¨K7ã'+
  #20'±²‡Sé·d''Á|>Â', 34522345));
  WriteAt(27, 8, GetStrUtil14('qm ^'#14'†§dä'#6'B¾›'#27'–', 31665, (-1161951896)));
  ReadKeyCode;
  CloseWindow;
end;
{ Set the screen settings. }
procedure SetTermUI;
begin
  FileFlag15Value := 0;
  RunConfig('Keyboards', InfoBuf64Text, 'KBD', FileFlag15Value);
  if (FileFlag15Value<>0) then
    TermUtilAssignFile4(FileFlag15Text);
end;
begin
  UINum7Index := 0;
  UINum8Index := 0;
  UIFlag13Value := 1;
  UIFlag12Value := 1;
  UIBuf3Value := 0;
end.
