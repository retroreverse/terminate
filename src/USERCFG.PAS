{ User profiles, logging, login strings. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit UserCfg;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure RunUserCfg;
procedure ShowUserCfgFax;
procedure RunUserCfg2;
procedure RunUserCfg4;
procedure RunUserCfg5;
procedure ShowUserCfgFile;
implementation
uses EntryEd, Config, TermHelp, Dialogs, TermUI, Startup, CostEdit, TermUtil, HelpList, LoginMac, WinPick, Windows,
  StrUtil;
type
  TBlock13=record case byte of 0: (f: byte); 1: (x: array[1..13] of byte) end;
  TBlock17=record case byte of 0: (f: byte); 1: (x: array[1..17] of byte) end;
  TVariantFieldRec=record case word of 0: (ItemField: TStr189);
    1: (ItemField2: TStr30) end;
  TBlock190=record case byte of 0: (f: TVariantFieldRec); 1: (x: array[1..190] of byte) end;
  TBlock1902=record case byte of 0: (f: byte); 1: (x: array[1..190] of byte) end;
  TBlock1903=record case byte of 0: (f: boolean); 1: (x: array[1..190] of byte) end;
  TBlock1904=record case byte of 0: (f: TStr24); 1: (x: array[1..190] of byte) end;
  TBlock1905=record case byte of 0: (f: TStr25); 1: (x: array[1..190] of byte) end;
  TBlock1906=record case byte of 0: (f: TStr30); 1: (x: array[1..190] of byte) end;
  TBlock1907=record case byte of 0: (f: TByteArray8); 1: (x: array[1..190] of byte) end;
  TBlock26=record case byte of 0: (f: byte); 1: (x: array[1..26] of byte) end;
  TBlock262=record case byte of 0: (f: TStr12); 1: (x: array[1..26] of byte) end;
  TBlock263=record case byte of 0: (f: TStr20); 1: (x: array[1..26] of byte) end;
  TBlock264=record case byte of 0: (f: TStr4); 1: (x: array[1..26] of byte) end;
  TVariantFieldRec2=record case word of 0: (ItemValue: byte);
    1: (Filler: array[1..1] of byte; ItemField3: TStr27);
    2: (Filler2: array[1..1] of byte; ItemField4: TStr10);
    3: (Filler3: array[1..12] of byte; ItemField5: TStr16);
    4: (Filler4: array[1..12] of byte; ItemValue2: byte);
    5: (Filler5: array[1..21] of byte; ItemValue3: byte);
    6: (Filler6: array[1..22] of byte; ItemValue4: byte);
    7: (Filler7: array[1..23] of byte; ItemValue5: byte);
    8: (Filler8: array[1..24] of byte; ItemValue6: byte);
    9: (Filler9: array[1..25] of byte; ItemValue7: byte);
    10: (Filler10: array[1..26] of byte; ItemValue8: byte);
    11: (Filler11: array[1..27] of byte; ItemValue9: byte);
    12: (Filler12: array[1..28] of byte; ItemValue10: byte) end;
  TBlock29=record case byte of 0: (f: TVariantFieldRec2); 1: (x: array[1..29] of byte) end;
  TBlock292=record case byte of 0: (f: byte); 1: (x: array[1..29] of byte) end;
  TBlock31=record case byte of 0: (f: byte); 1: (x: array[1..31] of byte) end;
  TBlock41=record case byte of 0: (f: byte); 1: (x: array[1..41] of byte) end;
  TBlock46=record case byte of 0: (f: byte); 1: (x: array[1..46] of byte) end;
  TBlock54=record case byte of 0: (f: byte); 1: (x: array[1..54] of byte) end;
  TBlock542=record case byte of 0: (f: TStr44); 1: (x: array[1..54] of byte) end;
  TBlock543=record case byte of 0: (f: TStr8); 1: (x: array[1..54] of byte) end;
  TBlock56=record case byte of 0: (f: byte); 1: (x: array[1..56] of byte) end;
  TBlock562=record case byte of 0: (f: TStr16); 1: (x: array[1..56] of byte) end;
  TBlock563=record case byte of 0: (f: TStr25); 1: (x: array[1..56] of byte) end;
  TBlock564=record case byte of 0: (f: TStr8); 1: (x: array[1..56] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue11: byte) end;
  PString=^string;
  PDataView=^TDataView;
var
  PortBuf4Buffer: array[0..5039] of TBlock13 absolute PortBuf4;
  UserFlag2Buffer: array[0..3853] of TBlock17 absolute UserFlag2;
  UserFlag2Buffer2: array[0..3853] of TStr16 absolute UserFlag2;
  UserBuf24Buffer4: array[0..343] of TBlock190 absolute UserBuf24;
  UserBuf24Buffer: array[0..343] of TBlock1902 absolute UserBuf24;
  UserBuf25Buffer: array[0..343] of TBlock1902 absolute UserBuf25;
  UserBuf26Buffer: array[0..343] of TBlock1902 absolute UserBuf26;
  UserNum2Buffer: array[0..343] of TBlock1902 absolute UserNum2;
  UserFlag4Buffer: array[0..343] of TBlock1902 absolute UserFlag4;
  UserFlag5Buffer: array[0..343] of TBlock1902 absolute UserFlag5;
  UserFlag6Buffer: array[0..343] of TBlock1902 absolute UserFlag6;
  UserFlag7Buffer: array[0..343] of TBlock1902 absolute UserFlag7;
  UserFlag8Buffer: array[0..343] of TBlock1902 absolute UserFlag8;
  UserFlag9Buffer: array[0..343] of TBlock1902 absolute UserFlag9;
  UserFlag10Buffer: array[0..343] of TBlock1902 absolute UserFlag10;
  UserFlag11Buffer: array[0..343] of TBlock1902 absolute UserFlag11;
  UserFlag12Buffer: array[0..343] of TBlock1902 absolute UserFlag12;
  UIFlag35Buffer: array[0..343] of TBlock1902 absolute UIFlag35;
  UserBuf27Buffer: array[0..343] of TBlock1902 absolute UserBuf27;
  ImpoNumBuffer2: array[0..343] of TBlock1902 absolute ImpoNum;
  UserFlag13Buffer: array[0..343] of TBlock1902 absolute UserFlag13;
  UserFlag14Buffer: array[0..343] of TBlock1902 absolute UserFlag14;
  UserFlag15Buffer: array[0..343] of TBlock1902 absolute UserFlag15;
  UserBuf29Buffer: array[0..343] of TBlock1902 absolute UserBuf29;
  UserFlag13Buffer2: array[0..343] of TBlock1903 absolute UserFlag13;
  UserBuf26Buffer2: array[0..343] of TBlock1904 absolute UserBuf26;
  UserNum2Buffer2: array[0..343] of TBlock1904 absolute UserNum2;
  UserBuf29Buffer2: array[0..343] of TBlock1905 absolute UserBuf29;
  UserBuf24Buffer3: array[0..343] of TBlock1906 absolute UserBuf24;
  UserBuf25Buffer2: array[0..343] of TBlock1906 absolute UserBuf25;
  UserBuf27Buffer2: array[0..343] of TBlock1906 absolute UserBuf27;
  ImpoNumBuffer: array[0..343] of TBlock1907 absolute ImpoNum;
  UserBuf38Buffer: array[0..2519] of TBlock26 absolute UserBuf38;
  UserBuf39Buffer: array[0..2519] of TBlock26 absolute UserBuf39;
  UserBuf40Buffer2: array[0..2519] of TBlock26 absolute UserBuf40;
  UserBuf41Buffer2: array[0..2519] of TBlock26 absolute UserBuf41;
  UserBuf38Buffer2: array[0..2519] of TBlock262 absolute UserBuf38;
  UserBuf39Buffer2: array[0..2519] of TBlock262 absolute UserBuf39;
  UserBuf41Buffer: array[0..2519] of TBlock263 absolute UserBuf41;
  UserBuf40Buffer: array[0..2519] of TBlock264 absolute UserBuf40;
  ConfFlag44Buffer3: array[0..2258] of TBlock29 absolute ConfFlag44;
  ConfFlag45Buffer: array[0..2258] of TBlock292 absolute ConfFlag45;
  ModeBuf15Buffer: array[0..2112] of TBlock31 absolute ModeBuf15;
  UserBuf21Buffer: array[0..1597] of TBlock41 absolute UserBuf21;
  UserBuf22Buffer: array[0..1597] of TBlock41 absolute UserBuf22;
  UserBuf23Buffer: array[0..1597] of TBlock41 absolute UserBuf23;
  EmsiBuf2Buffer: array[0..1597] of TBlock41 absolute EmsiBuf2;
  UserBuf21Buffer2: array[0..1597] of TStr40 absolute UserBuf21;
  UserBuf22Buffer2: array[0..1597] of TStr40 absolute UserBuf22;
  UserBuf23Buffer2: array[0..1597] of TStr40 absolute UserBuf23;
  EmsiBuf2Buffer2: array[0..1597] of TStr40 absolute EmsiBuf2;
  UserBuf37Buffer2: array[0..1423] of TBlock46 absolute UserBuf37;
  UserBuf37Buffer: array[0..1423] of TStr45 absolute UserBuf37;
  UserBuf18Buffer: array[0..1212] of TBlock54 absolute UserBuf18;
  UserBuf20Buffer: array[0..1212] of TBlock54 absolute UserBuf20;
  UserBuf20Buffer2: array[0..1212] of TBlock542 absolute UserBuf20;
  UserBuf18Buffer2: array[0..1212] of TBlock543 absolute UserBuf18;
  UserBuf33Buffer2: array[0..1169] of TBlock56 absolute UserBuf33;
  UserBuf34Buffer: array[0..1169] of TBlock56 absolute UserBuf34;
  UserFlag17Buffer: array[0..1169] of TBlock56 absolute UserFlag17;
  UserFlag18Buffer: array[0..1169] of TBlock56 absolute UserFlag18;
  UserBuf35Buffer: array[0..1169] of TBlock56 absolute UserBuf35;
  UserFlag19Buffer: array[0..1169] of TBlock56 absolute UserFlag19;
  FidoFlag10Buffer: array[0..1169] of TBlock56 absolute FidoFlag10;
  UserBuf33Buffer3: array[0..1169] of TBlock562 absolute UserBuf33;
  UserBuf34Buffer2: array[0..1169] of TBlock563 absolute UserBuf34;
  UserBuf35Buffer2: array[0..1169] of TBlock564 absolute UserBuf35;
  HelpBuf3Buffer: array[0..807] of TStr80 absolute HelpBuf3;
  HelpFlagValue: byte absolute HelpFlag;
  DialFlag6Value: byte absolute DialFlag6;
  ConfFlagValue: byte absolute ConfFlag;
  ConfFlag2Value: byte absolute ConfFlag2;
  ConfFlag14Value: byte absolute ConfFlag14;
  ConfFlag15Value: byte absolute ConfFlag15;
  UIFlag21Value: byte absolute UIFlag21;
  ConfFlag17Value: byte absolute ConfFlag17;
  CentreColValue: byte absolute CentreCol;
  UserNumValue: byte absolute UserNum;
  DialBuf5Value: byte absolute DialBuf5;
  DialFlag15Value: byte absolute DialFlag15;
  InfoFlag6Value: byte absolute InfoFlag6;
  UserFlagValue: byte absolute UserFlag;
  UserBuf8Value: byte absolute UserBuf8;
  UserBuf10Value: byte absolute UserBuf10;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  ConfFlag38Value: byte absolute ConfFlag38;
  ConfFlag39Value: byte absolute ConfFlag39;
  InfoBuf132Value: byte absolute InfoBuf132;
  HostFlagValue: byte absolute HostFlag;
  UserBuf14Value: byte absolute UserBuf14;
  InfoFlag98Value: byte absolute InfoFlag98;
  UserFlag3Value: byte absolute UserFlag3;
  InfoFlag99Value: byte absolute InfoFlag99;
  InfoFlag100Value: byte absolute InfoFlag100;
  InfoFlag101Value: byte absolute InfoFlag101;
  UIFlag36Value: byte absolute UIFlag36;
  KeysFlag12Value: byte absolute KeysFlag12;
  InfoFlag102Value: byte absolute InfoFlag102;
  InfoFlag103Value: byte absolute InfoFlag103;
  InfoFlag104Value: byte absolute InfoFlag104;
  InfoFlag105Value: byte absolute InfoFlag105;
  UserLong2Value: byte absolute UserLong2;
  InfoFlag106Value: byte absolute InfoFlag106;
  UserNum3Value: byte absolute UserNum3;
  UserFlag16Value: byte absolute UserFlag16;
  UserLong3Value: byte absolute UserLong3;
  ConfFlag46Value: byte absolute ConfFlag46;
  InfoFlag107Value: byte absolute InfoFlag107;
  InfoFlag108Value: byte absolute InfoFlag108;
  UserFlag20Value: byte absolute UserFlag20;
  InfoFlag109Value: byte absolute InfoFlag109;
  UserFlag21Value: byte absolute UserFlag21;
  InfoFlag110Value: byte absolute InfoFlag110;
  InfoFlag111Value: byte absolute InfoFlag111;
  UserBuf46Value: byte absolute UserBuf46;
  InfoFlag151Value: byte absolute InfoFlag151;
  InfoFlag152Value: byte absolute InfoFlag152;
  InfoFlag153Value: byte absolute InfoFlag153;
  InfoFlag154Value: byte absolute InfoFlag154;
  InfoFlag155Value: byte absolute InfoFlag155;
  InfoFlag156Value: byte absolute InfoFlag156;
  InfoFlag157Value: byte absolute InfoFlag157;
  ConfFlag47Value: byte absolute ConfFlag47;
  InfoFlag158Value: byte absolute InfoFlag158;
  InfoFlag159Value: byte absolute InfoFlag159;
  InfoFlag160Value: byte absolute InfoFlag160;
  InfoFlag161Value: byte absolute InfoFlag161;
  ConfNum7Value: byte absolute ConfNum7;
  InfoFlag169Value: byte absolute InfoFlag169;
  FileFlag15Value: byte absolute FileFlag15;
  FileFlag16Value: byte absolute FileFlag16;
  ConfFlag50Value: byte absolute ConfFlag50;
  DialFlag37Value: byte absolute DialFlag37;
  KeysFlag20Value: byte absolute KeysFlag20;
  DialFlag40Value: byte absolute DialFlag40;
  ConfFlag52Value: byte absolute ConfFlag52;
  MainFlag18Value: byte absolute MainFlag18;
  ConfFlag3Ch: char absolute ConfFlag3;
  ConfFlag4Ch: char absolute ConfFlag4;
  SetuFlag17Ch: char absolute SetuFlag17;
  ConfigCharsView: TSB absolute ConfigChars;
  AllCharsView: TSB absolute AllChars;
  ModemCharsView: TSB absolute ModemChars;
  UserBuf7View: file absolute UserBuf7;
  DialBuf39View: file absolute DialBuf39;
  UserBuf7View2: TDataFile absolute UserBuf7;
  LastKeyIndex: integer absolute LastKey;
  ConfNum2Index: integer absolute ConfNum2;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UINum17Index: integer absolute UINum17;
  DosStatus: integer absolute DosError;                           { DOS result code }
  Branch: longint absolute RandSeed;
  UserLongCount: longint absolute UserLong;
  UserLong2Count: longint absolute UserLong2;
  UserLong3Count: longint absolute UserLong3;
  HelpBuf4Ptr: pointer absolute HelpBuf4;
  WinPLong2Ptr: pointer absolute WinPLong2;
  InfoBuf194View: TStr12 absolute InfoBuf194;
  UserBuf30View: TStr12 absolute UserBuf30;
  UserBuf31View: TStr12 absolute UserBuf31;
  UserBuf39View: TStr12 absolute UserBuf39;
  UserBuf10View: TStr16 absolute UserBuf10;
  UserBuf14View: TStr24 absolute UserBuf14;
  UserBuf28View: TStr25 absolute UserBuf28;
  UserBuf16View: TStr30 absolute UserBuf16;
  InfoBuf184View: TStr40 absolute InfoBuf184;
  UserBuf36View: TStr45 absolute UserBuf36;
  UserBuf37View: TStr45 absolute UserBuf37;
  UserBuf9View: TStr46 absolute UserBuf9;
  UserBuf12View: TStr46 absolute UserBuf12;
  UserBuf13View: TStr46 absolute UserBuf13;
  UserBuf17View: TStr46 absolute UserBuf17;
  UserBuf42View: TStr46 absolute UserBuf42;
  UserBuf43View: TStr46 absolute UserBuf43;
  UserBuf44View: TStr46 absolute UserBuf44;
  UserBuf45View: TStr46 absolute UserBuf45;
  UserBuf19View: TStr50 absolute UserBuf19;
  UserBuf11View: TStr57 absolute UserBuf11;
  UserBuf15View: TStr57 absolute UserBuf15;
  UserBuf32View: TStr5 absolute UserBuf32;
  UserBuf9Text: string absolute UserBuf9;
  UserBuf10Text: string absolute UserBuf10;
  InfoBuf64Text: string absolute InfoBuf64;
  InfoFlag71Text: string absolute InfoFlag71;
  ModeBufView: TStr80 absolute ModeBuf;
  ModeBuf2View: TStr80 absolute ModeBuf2;
  ModeBuf3View: TStr80 absolute ModeBuf3;
  ModeBuf4View: TStr80 absolute ModeBuf4;
  ModeBuf5View: TStr80 absolute ModeBuf5;
  ModeBuf6View: TStr80 absolute ModeBuf6;
  ModeBuf7View: TStr80 absolute ModeBuf7;
  ModeBuf8View: TStr80 absolute ModeBuf8;
  ModeBuf9View: TStr80 absolute ModeBuf9;
  ModeBuf10View: TStr80 absolute ModeBuf10;
  ModeBuf11View: TStr80 absolute ModeBuf11;
  HelpBuf5View: TStr80 absolute HelpBuf5;
  HelpBuf6View: TStr80 absolute HelpBuf6;
  ModeBuf12View: TStr80 absolute ModeBuf12;
  ModeBuf13View: TStr80 absolute ModeBuf13;
  ModeBuf14View: TStr80 absolute ModeBuf14;
  UserBufView: TStr80 absolute UserBuf;
  UserBuf2View: TStr80 absolute UserBuf2;
  UserBuf3View: TStr80 absolute UserBuf3;
  UserBuf4View: TStr80 absolute UserBuf4;
  UserBuf5View: TStr80 absolute UserBuf5;
  UserBuf6View: TStr80 absolute UserBuf6;
  UserBuf11Text: string absolute UserBuf11;
  UserBuf12Text: string absolute UserBuf12;
  UserBuf13Text: string absolute UserBuf13;
  UserBuf14Text: string absolute UserBuf14;
  UserBuf15Text: string absolute UserBuf15;
  UserBuf16Text: string absolute UserBuf16;
  UserBuf17Text: string absolute UserBuf17;
  UserBuf19Text: string absolute UserBuf19;
  InfoBuf184Text: string absolute InfoBuf184;
  UserBuf28Text: string absolute UserBuf28;
  InfoBuf194Text: string absolute InfoBuf194;
  UserBuf30Text: string absolute UserBuf30;
  UserBuf31Text: string absolute UserBuf31;
  UserBuf32Text: string absolute UserBuf32;
  UserBuf36Text: string absolute UserBuf36;
  UserBuf37Text: string absolute UserBuf37;
  UserBuf39Text: string absolute UserBuf39;
  UserBuf42Text: string absolute UserBuf42;
  UserBuf43Text: string absolute UserBuf43;
  UserBuf44Text: string absolute UserBuf44;
  UserBuf45Text: string absolute UserBuf45;
  FileFlag15Text: string absolute FileFlag15;
  FileFlag16Text: string absolute FileFlag16;
  ProgBuf2Text: string absolute ProgBuf2;
  DialBuf39File: text absolute DialBuf39;
  UserNum3Word: word absolute UserNum3;
  ConfNum7Word: word absolute ConfNum7;
  ConfBuf11View: TByteArray43 absolute ConfBuf11;
{$F+}
{ Run user cfg. }
procedure RunUserCfg;
  { Setup terminal settings and help. }
  procedure UserCfgFindFileTerminal(Val: byte);
  begin
    OpenWindow((CentreColValue - 25), 8, (CentreColValue + 25), 20, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Terminal setup '+LongStr(Val)+' ');
    MainFlag18Value := ConfFlag33Value;
    ProcessWindows(18, 1, 18, 11, 179);
    WriteAt(18, 0, ConfFlag3Ch);
    WriteAt(18, 12, ConfFlag4Ch);
    MainFlag18Value := ConfFlag35Value;
    WriteAt(2, 1, 'Emulation');
    WriteAt(2, 2, 'Comment');
    WriteAt(2, 3, 'Keyboard file');
    WriteAt(2, 4, 'Scroll screen');
    WriteAt(2, 5, 'Local echo');
    WriteAt(2, 6, 'Add linefeed');
    WriteAt(2, 7, 'Strip high');
    WriteAt(2, 8, 'Erase backspace');
    WriteAt(2, 9, 'Ignore null');
    WriteAt(2, 10, 'Statusline');
    WriteAt(2, 11, 'Ansi music');
    WriteAt(28, 3, '.KBD');
    MainFlag18Value := ConfFlag36Value;
    with ConfFlag44Buffer3[Val].f do
    begin
      WriteAt(20, 1, copy(GetDialogsTerminal(ItemValue), 1, 12));
      WriteAt(20, 2, ItemField3);
      WriteAt(20, 3, ItemField5);
      WriteAt(20, 4, YesNo(ItemValue3));
      WriteAt(20, 5, YesNo(ItemValue4));
      WriteAt(20, 6, YesNo(ItemValue5));
      WriteAt(20, 7, YesNo(ItemValue6));
      WriteAt(20, 8, YesNo(ItemValue7));
      WriteAt(20, 9, YesNo(ItemValue8));
      WriteAt(20, 10, YesNo(ItemValue9));
      WriteAt(20, 11, YesNo(ItemValue10));
      SetHelpTopic('EMULATIO.HLP', '^hSetup terminal^n');               { Select help for this screen. }
      repeat
        HelpBuf4Ptr := @ShowContextHelp;
        FormatHelpListFiles(24);
        ConfFlag2Value := 1;
        ConfNum2Index := 339;
        LastKeyIndex := PickItem(1, 11, InfoFlag153Value, ConfFlag39Value, 1, 17, 1);
        if ((LastKeyIndex=13) or ((InfoFlag153Value=3) and (LastKeyIndex=339))) then
        begin
          case InfoFlag153Value of
            1:
            begin
              ShowConfig5(ItemValue);
              WriteColourAt(20, 1, ConfFlag36Value, copy(GetDialogsTerminal(ItemValue), 1, 12));
            end;
            2:
              ConfNum8Index := GetTermUtil(20, 2, 10, ItemField4);
            3:
            begin
              if (LastKeyIndex=339) then
                ItemValue2 := 0
              else
                RunConfig('Keyboards', InfoBuf64Text, 'KBD', ItemValue2);
              WriteColourAt(20, 3, ConfFlag36Value, PadRight(ItemField5, 8));
            end;
            4:
              ToggleYesNo(20, 4, ItemValue3);
            5:
              ToggleYesNo(20, 5, ItemValue4);
            6:
              ToggleYesNo(20, 6, ItemValue5);
            7:
              ToggleYesNo(20, 7, ItemValue6);
            8:
              ToggleYesNo(20, 8, ItemValue7);
            9:
              ToggleYesNo(20, 9, ItemValue8);
            10:
              ToggleYesNo(20, 10, ItemValue9);
            11:
              ToggleYesNo(20, 11, ItemValue10);
          end;
          LastKeyIndex := 0;
        end;
      until (LastKeyIndex=27);
    end;
    LastKeyIndex := 0;
    CloseWindow;
  end;
begin
  OpenWindow((CentreColValue - 7), 12, (CentreColValue + 17), 16, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value,
  ' Emulation setup ');
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 1, 'Default terminal');
  WriteAt(2, 2, 'Setup terminal');
  WriteAt(2, 3, 'Edit keyboard');
  SetHelpTopic('EMULATIO.HLP', '');                                     { Select help for this screen. }
  repeat
    FormatHelpListFiles(23);
    HelpBuf4Ptr := @ShowContextHelp;
    LastKeyIndex := PickItem(1, 3, InfoFlag151Value, ConfFlag39Value, 1, 0, 1);
    if (LastKeyIndex=13) then
    begin
      case InfoFlag151Value of
        1:
          ShowConfigTerminal(InfoBuf132Value, 0, 0);
        2:
        begin
          ShowConfigTerminal(InfoFlag152Value, 0, 1);
          if (word(LastKeyIndex)<>65535) then
          begin
            UserCfgFindFileTerminal(InfoFlag152Value);
            if (DialFlag40Value=InfoBuf132Value) then
            begin
              ReportTermUtil(DialFlag40Value);
              KeysFlag20Value := ConfFlag45Buffer[DialFlag40Value].f;
              ConfFlag50Value := 1;
            end;
          end;
        end;
        3:
        begin
          FileFlag15Value := 0;
          RunConfig('Keyboards', InfoBuf64Text, 'KBD', FileFlag15Value);
          if (FileFlag15Value<>0) then
          begin
            InfoFlag169Value := 0;
            findfirst(InfoBuf64Text+FileFlag15Text+'.KBD', 32, SearchRec(ConfBuf11View));
            if (DosStatus<>0) then
            begin
              if (ConfirmChoice('Copy from another .KBD file ?', 0, 1)<>0) then
              begin
                RunConfig('Keyboards', InfoBuf64Text, 'KBD', FileFlag16Value);
                TermUtilAssignFile4(FileFlag16Text);
              end
              else
                fillchar(DialBuf5Value, 2000, 0);
            end;
            RunEntryEd(FileFlag15Text, InfoFlag169Value);
          end;
          LastKeyIndex := 0;
        end;
      end;
    end;
  until (LastKeyIndex=27);
  LastKeyIndex := 0;
  CloseWindow;
end;
{ Window for Host settings. }
procedure ShowUserCfgFax;
begin
  OpenWindow((CentreColValue - 38), 3, (CentreColValue + 38), 21, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value,
  ' Host settings ');
  MainFlag18Value := ConfFlag33Value;
  for ConfNum7Index := 1 to 17 do
    WriteAt(16, ConfNum7Value, '³');
  WriteAt(16, 0, ConfFlag3Ch);
  WriteAt(16, 18, ConfFlag4Ch);
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 1, 'Host init');
  WriteAt(2, 2, 'Open system');
  WriteAt(2, 3, 'Send path');
  WriteAt(2, 4, 'Receive path');
  WriteAt(2, 5, 'Shut down pwd');
  WriteAt(2, 6, 'Allow sound');
  WriteAt(2, 7, 'Fax receive');
  WriteAt(2, 8, 'Fax init');
  WriteAt(2, 9, 'Fax answer');
  WriteAt(2, 10, 'Fax internal');
  WriteAt(2, 11, 'Fax directory');
  WriteAt(2, 12, 'Fax command');
  WriteAt(2, 13, 'External 1');
  WriteAt(2, 14, 'External 2');
  WriteAt(2, 15, 'External 3');
  WriteAt(18, 16, '!P=COM1-8  !C=COM0-7  !0=DownloadPath  !E=No COMMAND.COM');
  WriteAt(18, 17, '!M=Swap memory first  !W=Wait for return after  !B=Baud');
  MainFlag18Value := ConfFlag36Value;
  WriteAt(18, 1, UserBuf11Text);
  WriteAt(18, 2, YesNo(HostFlagValue));
  WriteAt(18, 3, UserBuf12Text);
  WriteAt(18, 4, UserBuf13Text);
  WriteAt(18, 5, GetTermUtil4(UserBuf14Text));
  WriteAt(18, 6, YesNo(InfoFlag98Value));
  WriteAt(18, 7, YesNo(UserFlag3Value));
  WriteAt(18, 8, UserBuf15Text);
  WriteAt(18, 9, UserBuf16Text);
  WriteAt(18, 10, YesNo(InfoFlag99Value));
  WriteAt(18, 11, UserBuf17Text);
  WriteAt(18, 12, UserBuf19Text);
  for ConfNum7Index := 1 to 3 do
    WriteAt(18, (ConfNum7Index + 12), PadRight(PString(@UserBuf18Buffer[ConfNum7Index].f)^, 9)+PString(
  @UserBuf20Buffer[ConfNum7Index].f)^);
  repeat
    SetHelpTopic('HOSTSETT.HLP', '');                                   { Select help for this screen. }
    HelpBuf4Ptr := @ShowContextHelp;
    FormatHelpListFiles(25);
    LastKeyIndex := PickItem(1, 15, InfoFlag154Value, ConfFlag39Value, 1, 15, 1);
    if (LastKeyIndex=13) then
    begin
      case InfoFlag154Value of
        1:
          ConfNum8Index := GetTermUtil(18, 1, 57, UserBuf11View);
        2:
          ToggleYesNo(18, 2, HostFlagValue);
        3:
        begin
          repeat
            HelpFlagValue := 1;
            ConfNum8Index := RunWinPick4(18, 3, ConfFlag36Value, ConfFlag38Value, 45, UserBuf12View, (
  AllCharsView-ModemCharsView));
            HelpFlagValue := 0;
            UserBuf12View := AddBackslash(TrimChars(UserBuf12Text, [32]));
            WriteAt(18, 3, PadRight(UserBuf12Text, 47));
          until TermUIFindFileDirectory(UserBuf12Text);
        end;
        4:
        begin
          repeat
            HelpFlagValue := 1;
            ConfNum8Index := RunWinPick4(18, 4, ConfFlag36Value, ConfFlag38Value, 45, UserBuf13View, (
  AllCharsView-ModemCharsView));
            HelpFlagValue := 0;
            UserBuf13View := AddBackslash(TrimChars(UserBuf13Text, [32]));
            WriteAt(18, 4, PadRight(UserBuf13Text, 47));
          until TermUIFindFileDirectory(UserBuf13Text);
        end;
        5:
        begin
          SetDialogsPassword(UserBuf14Value);
          UserBuf14View := UserBuf14Text;
          HelpFlagValue := 1;
          DialFlag6Value := 0;
          repeat
            LastKeyIndex := RunWinPick4(18, 5, ConfFlag36Value, ConfFlag38Value, 24, UserBuf14View, AllCharsView);
          until ((LastKeyIndex=27) or DialogsAllocBufferPassword(UserBuf14Value, 24));
          DialFlag6Value := 1;
          HelpFlagValue := 0;
          WriteAt(18, 5, GetTermUtil4(UserBuf14Text));
        end;
        6:
          ToggleYesNo(18, 6, InfoFlag98Value);
        7:
          ToggleYesNo(18, 7, UserFlag3Value);
        8:
          ConfNum8Index := GetTermUtil(18, 8, 57, UserBuf15View);
        9:
          ConfNum8Index := GetTermUtil(18, 9, 30, UserBuf16View);
        10:
          ToggleYesNo(18, 10, InfoFlag99Value);
        11:
        begin
          repeat
            HelpFlagValue := 1;
            ConfNum8Index := RunWinPick4(18, 11, ConfFlag36Value, ConfFlag38Value, 45, UserBuf17View, (
  AllCharsView-ModemCharsView));
            HelpFlagValue := 0;
            UserBuf17View := AddBackslash(TrimChars(UserBuf17Text, [32]));
            WriteAt(18, 11, PadRight(UserBuf17Text, 47));
          until TermUIFindFileDirectory(UserBuf17Text);
        end;
        12:
          ConfNum8Index := GetTermUtil(18, 12, 50, UserBuf19View);
        13..15:
        begin
          ConfNum8Index := GetTermUtil(18, InfoFlag154Value, 8, UserBuf18Buffer2[(InfoFlag154Value - 12)].f);
          if (ConfNum8Index=13) then
            ConfNum8Index := GetTermUtil(27, InfoFlag154Value, 44, UserBuf20Buffer2[(InfoFlag154Value - 12)].f);
        end;
      end;
      LastKeyIndex := 0;
    end;
  until (LastKeyIndex=27);
  CloseWindow;
end;
{ Run user cfg. }
procedure RunUserCfg2;
  { Login strings settings and help. }
  procedure ShowUserCfgName;
  begin
    OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 23, ConfFlag33Value, ConfFlag35Value, 3, 0,
  ConfFlag34Value, ' Login strings ');
    MainFlag18Value := ConfFlag35Value;
    WriteAt(7, 1, 'Incoming name questions             Incoming password questions');
    for ConfNum7Index := 1 to 20 do
      WriteAt(2, (ConfNum7Index + 1), NumberField(ConfNum7Word, 2));
    MainFlag18Value := ConfFlag33Value;
    for ConfNum7Index := 1 to 21 do
      WriteAt(5, ConfNum7Value, '³');
    WriteAt(5, 0, ConfFlag3Ch);
    WriteAt(5, 22, ConfFlag4Ch);
    MainFlag18Value := ConfFlag36Value;
    for ConfNum7Index := 1 to 20 do
    begin
      WriteAt(7, (ConfNum7Index + 1), PString(@UserBuf21Buffer[ConfNum7Index].f)^);
      WriteAt(43, (ConfNum7Index + 1), PString(@UserBuf22Buffer[ConfNum7Index].f)^);
    end;
    FormatHelpListFiles(27);
    repeat
      SetHelpTopic('LOGINSCR.HLP', '^hLogin strings^n');
      HelpBuf4Ptr := @ShowContextHelp;
      LastKeyIndex := PickItem(2, 20, InfoFlag157Value, ConfFlag39Value, 1, 4, 1);
      if (LastKeyIndex=13) then
      begin
        HelpFlagValue := 1;
        ConfNum8Index := GetTermUtil(7, (InfoFlag157Value + 1), 35, UserBuf21Buffer2[InfoFlag157Value]);
        WriteAt(7, (InfoFlag157Value + 1), PString(@UserBuf21Buffer[InfoFlag157Value].f)^);
        if (ConfNum8Index=13) then
        begin
          ConfNum8Index := GetTermUtil(43, (InfoFlag157Value + 1), 35, UserBuf22Buffer2[InfoFlag157Value]);
          WriteAt(43, (InfoFlag157Value + 1), PString(@UserBuf22Buffer[InfoFlag157Value].f)^);
        end;
        HelpFlagValue := 0;
        LastKeyIndex := 0;
      end;
    until (LastKeyIndex=27);
    LastKeyIndex := 0;
    CloseWindow;
  end;
  { Login scripts settings and help. }
  procedure ShowUserCfgSend;
  begin
    OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 23, ConfFlag33Value, ConfFlag35Value, 3, 0,
  ConfFlag34Value, ' Mini Scripts ');
    MainFlag18Value := ConfFlag35Value;
    WriteAt(2, 1, 'Login type                            Login script');
    WriteColourAt(0, 18, ConfFlag33Value, 'Ã'+RepeatChar(196, 78)+'´');
    MainFlag18Value := ConfFlag35Value;
    WriteAt(2, 19, '!Dx Delay x seconds      !E  Send escapes      !W   Wait for name question');
    WriteAt(2, 20, '!N  Send full name       !F  Send First name   !L   Send Last name');
    WriteAt(2, 21, '!P  Wait/Send password   !I  IEMSI off         !num (0-255, !13=Return)');
    MainFlag18Value := ConfFlag36Value;
    for ConfNum7Index := 1 to 16 do
    begin
      WriteAt(2, (ConfNum7Index + 1), PString(@UserBuf23Buffer[ConfNum7Index].f)^);
      WriteAt(40, (ConfNum7Index + 1), PString(@EmsiBuf2Buffer[ConfNum7Index].f)^);
    end;
    FormatHelpListFiles(28);
    repeat
      SetHelpTopic('LOGINSCR.HLP', '^hLogin scripts^n');
      HelpBuf4Ptr := @ShowContextHelp;
      LastKeyIndex := PickItem(2, 16, InfoFlag156Value, ConfFlag39Value, 2, 38, 1);
      if (LastKeyIndex=13) then
      begin
        ConfNum8Index := GetTermUtil(2, (InfoFlag156Value + 1), 37, UserBuf23Buffer2[InfoFlag156Value]);
        if (ConfNum8Index=13) then
          ConfNum8Index := GetTermUtil(40, (InfoFlag156Value + 1), 38, EmsiBuf2Buffer2[InfoFlag156Value]);
        LastKeyIndex := 0;
      end;
    until (LastKeyIndex=27);
    LastKeyIndex := 0;
    CloseWindow;
  end;
begin
  OpenWindow((CentreColValue - 10), 10, (CentreColValue + 32), 15, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Login strings/scripts ');
  MainFlag18Value := ConfFlag33Value;
  for ConfNum7Index := 1 to 4 do
    WriteAt(17, ConfNum7Value, '³');
  WriteAt(17, 5, ConfFlag4Ch);
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 1, 'Script delay');
  WriteAt(2, 2, 'Login timeout');
  WriteAt(2, 3, 'Strings');
  WriteAt(2, 4, 'Mini Scripts');
  MainFlag18Value := ConfFlag36Value;
  WriteAt(19, 1, LongStr(InfoFlag100Value));
  WriteAt(19, 2, LongStr(InfoFlag101Value));
  repeat
    FormatHelpListFiles(26);
    SetHelpTopic('LOGINSCR.HLP', '');                                   { Select help for this screen. }
    HelpBuf4Ptr := @ShowContextHelp;
    LastKeyIndex := PickItem(1, 4, InfoFlag155Value, ConfFlag39Value, 1, 16, 1);
    if (LastKeyIndex=13) then
    begin
      case InfoFlag155Value of
        1:
          ConfNum8Index := DrawWinPick3(19, 1, ConfFlag36Value, ConfFlag38Value, 3, 255, InfoFlag100Value);
        2:
          ConfNum8Index := DrawWinPick3(19, 2, ConfFlag36Value, ConfFlag38Value, 3, 255, InfoFlag101Value);
        3:
          ShowUserCfgName;
        4:
          ShowUserCfgSend;
      end;
      LastKeyIndex := 0;
    end;
  until (LastKeyIndex=27);
  CloseWindow;
end;
{ Run user cfg. }
procedure RunUserCfg4;
  { Run user cfg. }
  procedure RunUserCfg3;
  var Val2: byte;
    { Encrypt logfile settings and help. }
    procedure UserCfgAssignFilePassword;
    var Val3: byte;
      Buf2: array[1..81] of byte;
      Val4: byte absolute Buf2;
      Temp: string absolute Buf2;
    begin
      WinPLong2Ptr := @RunWinPick2;
      UserBuf9View := GetStrUtil13(UserBuf9Text, 83312654);
      UserBuf10View := GetStrUtil13(UserBuf10Text, 85654);
      OpenWindow((CentreColValue - 37), 8, (CentreColValue + 37), 12, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Encrypted logfile ');
      MainFlag18Value := ConfFlag33Value;
      ProcessWindows(25, 1, 25, 3, 179);
      WriteAt(25, 0, ConfFlag3Ch);
      WriteAt(25, 4, ConfFlag4Ch);
      MainFlag18Value := ConfFlag35Value;
      WriteAt(2, 1, 'Secondary logfile');
      WriteAt(2, 2, 'Password');
      WriteAt(2, 3, 'Decrypt/View logfile');
      MainFlag18Value := ConfFlag36Value;
      WriteAt(27, 1, UserBuf9Text);
      WriteAt(27, 2, GetTermUtil4(UserBuf10Text));
      Val3 := 1;
      repeat
        ModeBufView := 'Filename of extra logfile';
        ModeBuf2View := 'Password to use when encrypting logfile';
        ModeBuf3View := 'Decrypt and view encrypted logfile';
        SetHelpTopic('USERSSET.HLP', '^hEncrypt logfile^n');            { Select help for this screen. }
        HelpBuf4Ptr := @ShowContextHelp;
        LastKeyIndex := PickItem(1, 3, Val3, ConfFlag39Value, 1, 24, 1);
        if (LastKeyIndex=13) then
        begin
          if (DialFlag15Value<>7) then
            ShowDialogsConfiguration
          else
          begin
            case Val3 of
              1:
              begin
                GetTermUtil(27, 1, 45, UserBuf9View);
                assign(UserBuf7View, ExpandEnv(UserBuf9Text));
              end;
              2:
              begin
                HelpFlagValue := 1;
                DialFlag6Value := 0;
                repeat
                  LastKeyIndex := GetTermUtil(27, 2, 16, UserBuf10View);
                until ((LastKeyIndex=27) or DialogsAllocBufferPassword(UserBuf10Value, 16));
                DialFlag6Value := 1;
                HelpFlagValue := 0;
                WriteAt(27, 2, GetTermUtil4(UserBuf10Text));
                UserLongCount := GetStartup(GetStrUtil13(UserBuf10Text, 85654));
              end;
              3:
              begin
                FileFlag15Text := 'DECRYPT.LOG';
                ConfNum8Index := ShowTermUtil2(FileFlag15Value, 'Enter new filename', 39, AllCharsView);
                if (ConfNum8Index=13) then
                begin
                  reset(UserBuf7View, 81);
                  if (ioresult<>0) then
                    ShowErrorMessage('Could not open '+UserBuf9Text, 1)
                  else
                  begin
                    assign(DialBuf39File, FileFlag15Text);
                    rewrite(DialBuf39File);
                    if (ioresult<>0) then
                      ShowErrorMessage('Could not write to '+FileFlag15Text, 1)
                    else
                    begin
                      ShowTermUtil('Decrypting');
                      while (not eof(UserBuf7View)) do
                      begin
                        Branch := UserLongCount;
                        read(UserBuf7View2, Val4);
                        if (UserLongCount<>0) then
                        begin
                          for ConfNum7Index := 0 to 80 do
                            mem[sseg: (ofs(Val4) + word(ConfNum7Index))] := (mem[sseg: (ofs(Val4) + word(ConfNum7Index))]
  xor random(256));
                        end;
                        writeln(DialBuf39File, copy(Temp, 1, 80));
                      end;
                      close(DialBuf39File);
                      CloseWindow;
                      if (ioresult<>0) then
                        ShowErrorMessage('Write error', 1)
                      else
                      begin
                        ReportDialogsList(FileFlag15Text);
                        if (ConfirmChoice('Erase '+FileFlag15Text, 0, 1)<>0) then
                          erase(DialBuf39View);
                      end;
                    end;
                    close(UserBuf7View);
                    UINum17Index := ioresult;
                  end;
                end;
              end;
            end;
          end;
        end;
      until (LastKeyIndex=27);
      CloseWindow;
      UserBuf10View := GetStrUtil13(UserBuf10Text, 85654);
      UserBuf9View := GetStrUtil13(UserBuf9Text, 83312654);
      WinPLong2Ptr := @RunTermUtil7;
      LastKeyIndex := 0;
    end;
  begin
    if ReportLoginMacPassword(7) then
    begin
      WinPLong2Ptr := @RunWinPick2;
      for ConfNum7Index := 1 to 7 do
        UserFlag2Buffer2[ConfNum7Index] := GetStrUtil13(PString(@UserFlag2Buffer[ConfNum7Index].f)^, 542323);
      OpenWindow((CentreColValue - 22), 4, (CentreColValue + 22), 13, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Security ');
      MainFlag18Value := ConfFlag33Value;
      ProcessWindows(20, 1, 20, 8, 179);
      WriteAt(20, 0, ConfFlag3Ch);
      WriteAt(20, 9, ConfFlag4Ch);
      MainFlag18Value := ConfFlag35Value;
      WriteAt(2, 1, 'Configuration');
      WriteAt(2, 2, 'Phonebook');
      WriteAt(2, 3, 'Point system');
      WriteAt(2, 4, 'File manager');
      WriteAt(2, 5, 'Screen blanker');
      WriteAt(2, 6, 'System Searcher');
      WriteAt(2, 7, 'Security menu');
      WriteAt(2, 8, 'Encrypt logfile');
      MainFlag18Value := ConfFlag36Value;
      for ConfNum7Index := 1 to 7 do
        WriteAt(22, ConfNum7Value, GetTermUtil4(PString(@UserFlag2Buffer[ConfNum7Index].f)^));
      Val2 := 1;
      repeat
        FileFlag15Text := 'Administrator password to access ';
        ModeBufView := FileFlag15Text+'configuration menu (Alt-O)';
        ModeBuf2View := FileFlag15Text+'phonebook changes (Alt-D)';
        ModeBuf3View := FileFlag15Text+'point system (Alt-F7)';
        ModeBuf4View := FileFlag15Text+'file manager (Alt-F)';
        ModeBuf5View := FileFlag15Text+'screen blanker and any key is pressed';
        ModeBuf6View := FileFlag15Text+'System Searcher (Alt-F8)';
        ModeBuf7View := FileFlag15Text+'this menu';
        ModeBuf8View := 'Create extra secondary encrypted logfile';
        SetHelpTopic('USERSSET.HLP', '^hSecurity^n');                   { Select help for this screen. }
        HelpBuf4Ptr := @ShowContextHelp;
        LastKeyIndex := PickItem(1, 8, Val2, ConfFlag39Value, 1, 19, 1);
        if (LastKeyIndex=13) then
        begin
          if (Val2=8) then
            UserCfgAssignFilePassword
          else
          begin
            if (DialFlag15Value<>7) then
              ShowDialogsConfiguration
            else
            begin
              DialFlag6Value := 0;
              HelpFlagValue := 1;
              repeat
                LastKeyIndex := GetTermUtil(22, Val2, 16, UserFlag2Buffer2[Val2]);
              until ((LastKeyIndex=27) or DialogsAllocBufferPassword(UserFlag2Buffer[Val2].f, 16));
              WriteAt(22, Val2, GetTermUtil4(PString(@UserFlag2Buffer[Val2].f)^));
              DialFlag6Value := 1;
              HelpFlagValue := 0;
            end;
          end;
        end;
      until (LastKeyIndex=27);
      CloseWindow;
      if ((UserBuf8Value<>0) and (ConfirmChoice('WARNING, configuration now protected are you sure ?', 0, 1)=0)) then
        UserBuf8Value := 0;
      for ConfNum7Index := 1 to 7 do
        UserFlag2Buffer2[ConfNum7Index] := GetStrUtil13(PString(@UserFlag2Buffer[ConfNum7Index].f)^, 542323);
      WinPLong2Ptr := @RunTermUtil7;
    end;
  end;
begin
  OpenWindow((CentreColValue - 36), 1, (CentreColValue + 24), 22, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value,
  ' Users/IEMSI ');
  MainFlag18Value := ConfFlag33Value;
  ProcessWindows(12, 1, 12, 20, 179);
  WriteAt(12, 0, ConfFlag3Ch);
  WriteAt(12, 21, ConfFlag4Ch);
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 13, 'IEMSI');
  WriteAt(2, 14, 'Info time');
  WriteAt(2, 15, 'Location');
  WriteAt(2, 16, 'Phone #');
  WriteAt(2, 17, 'Prg. Pwd');
  WriteAt(2, 18, 'Security');
  WriteAt(15, 20, SetuFlag17Ch+' Active user');
  for ConfNum7Index := 1 to 10 do
  begin
    WriteColourAt(2, (ConfNum7Index + 1), ConfFlag35Value, 'User '+NumberField(ConfNum7Word, 2));
    WriteColourAt(15, (ConfNum7Index + 1), ConfFlag36Value, PString(@UserBuf24Buffer[ConfNum7Index].f)^);
  end;
  WriteAt(15, 13, OnOff(KeysFlag12Value));
  WriteAt(15, 14, LongStr(InfoFlag102Value));
  WriteAt(15, 15, InfoBuf184Text);
  WriteAt(15, 16, UserBuf28Text);
  WriteAt(15, 17, OnOff(UserFlagValue));
  repeat
    for ConfNum7Index := 1 to 10 do
      HelpBuf3Buffer[ConfNum7Index] := 'ENTER to change user-profile to modify, SPACE to select active user';
    HelpBuf5View := 'Enable/Disable IEMSI connections';
    HelpBuf6View := 'How long to show IEMSI server info at logon in 1/10 sec, 0=Disable (Alt-F4)';
    ModeBuf12View := 'Location that will be sent in IEMSI/EMSI package';
    ModeBuf13View := 'Phone number that will be sent in IEMSI/EMSI package';
    ModeBuf14View := 'Ask password at startup, All Prg.Pwd in users can be used';
    UserBufView := 'Protect certain parts of Terminate with password';
    for ConfNum7Index := 1 to 10 do
    begin
      if (UIFlag36Value=ConfNum7Index) then
        WriteColourAt(13, (ConfNum7Index + 1), ConfFlag37Value, SetuFlag17Ch)
      else
        WriteColourAt(13, (ConfNum7Index + 1), ConfFlag35Value, ' ');
    end;
    ConfFlagValue := 0;
    ConfFlag17Value := 0;
    ConfFlag2Value := 1;
    ConfNum2Index := 32;
    SetHelpTopic('USERSSET.HLP', '');                                   { Select help for this screen. }
    HelpBuf4Ptr := @ShowContextHelp;
    LastKeyIndex := PickItem(2, 17, ConfFlag47Value, ConfFlag39Value, 1, 11, 1);
    if ((LastKeyIndex=32) and (ConfFlag47Value<=10)) then
    begin
      if (UserBuf24Buffer[ConfFlag47Value].f<>0) then
        UIFlag36Value := ConfFlag47Value;
    end
    else
    begin
      if (LastKeyIndex=13) then
      begin
        case ConfFlag47Value of
          1..10:
          begin
            OpenWindow((CentreColValue - 24), 1, (CentreColValue + 33), 22, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' User profile ');
            MainFlag18Value := ConfFlag33Value;
            WriteAt(0, 0, ConfFlag3Ch);
            WriteAt(0, 21, ConfFlag4Ch);
            WriteAt(0, 7, 'Ã'+RepeatChar(196, 56)+'´');
            ProcessWindows(16, 1, 16, 6, 179);
            WriteAt(16, 0, ConfFlag3Ch);
            WriteAt(16, 7, 'Á');
            WriteAt(0, 9, 'Ã'+RepeatChar(196, 56)+'´');
            ProcessWindows(16, 10, 16, 20, 179);
            WriteAt(16, 21, ConfFlag4Ch);
            WriteAt(16, 9, 'Â');
            MainFlag18Value := ConfFlag35Value;
            WriteAt(2, 1, 'Username');
            WriteAt(2, 2, 'Password');
            WriteAt(2, 3, 'Prg/host Pwd');
            WriteAt(2, 4, 'Address');
            WriteAt(2, 5, 'Comment');
            WriteAt(2, 6, 'Host settings');
            WriteAt(2, 8, 'IEMSI Profile (Interactive Elec. Mail Standard Id.)');
            WriteAt(2, 10, 'Handle');
            WriteAt(2, 11, 'Zmodem 8k');
            WriteAt(2, 12, 'Hot-keys');
            WriteAt(2, 13, 'Quiet');
            WriteAt(2, 14, 'Pausing');
            WriteAt(2, 15, 'Editor');
            WriteAt(2, 16, 'News');
            WriteAt(2, 17, 'New mail');
            WriteAt(2, 18, 'New files');
            WriteAt(2, 19, 'Screen Clr');
            WriteAt(2, 20, 'Auto chat');
            MainFlag18Value := ConfFlag36Value;
            WriteAt(18, 1, PString(@UserBuf24Buffer[ConfFlag47Value].f)^);
            WriteAt(18, 2, GetTermUtil4(PString(@UserBuf26Buffer[ConfFlag47Value].f)^));
            WriteAt(18, 3, GetTermUtil4(PString(@UserNum2Buffer[ConfFlag47Value].f)^));
            WriteAt(18, 4, FormatTermUtil3(ImpoNumBuffer[ConfFlag47Value].f));
            WriteAt(18, 5, PString(@UserBuf27Buffer[ConfFlag47Value].f)^);
            WriteAt(18, 10, PString(@UserBuf25Buffer[ConfFlag47Value].f)^);
            WriteAt(18, 11, YesNo(UserFlag4Buffer[ConfFlag47Value].f));
            WriteAt(18, 12, YesNo(UserFlag5Buffer[ConfFlag47Value].f));
            WriteAt(18, 13, YesNo(UserFlag6Buffer[ConfFlag47Value].f));
            WriteAt(18, 14, YesNo(UserFlag7Buffer[ConfFlag47Value].f));
            WriteAt(18, 15, YesNo(UserFlag8Buffer[ConfFlag47Value].f));
            WriteAt(18, 16, YesNo(UserFlag9Buffer[ConfFlag47Value].f));
            WriteAt(18, 17, YesNo(UserFlag10Buffer[ConfFlag47Value].f));
            WriteAt(18, 18, YesNo(UserFlag11Buffer[ConfFlag47Value].f));
            WriteAt(18, 19, YesNo(UserFlag12Buffer[ConfFlag47Value].f));
            WriteAt(18, 20, YesNo(UIFlag35Buffer[ConfFlag47Value].f));
            repeat
              ModeBufView := 'Name to use at autologon or IEMSI connections';
              ModeBuf2View := 'Default password for user, if no password in phonebook, then this will be used';
              ModeBuf3View := 'Password to ask when starting Terminate up or in hostmode for this user';
              ModeBuf4View := 'Zone:Net/Node[.point],DAN BBS: 2:231/111.0,Used for nodesearch and pointsystem';
              ModeBuf5View := 'Any kind of comment you would like to remember about this profile';
              ModeBuf6View := 'Settings used in host mode, when this user logs on';
              ModeBuf10View := 'Alias for IEMSI package';
              ModeBuf11View := 'Use 8k zmodem if other system supports the ZAP in capabilities';
              HelpBuf5View := 'Do you want to enable hotkeys, when you call a BBS';
              HelpBuf6View := 'Yes=Disable online messages, No=Enable online messages';
              ModeBuf12View := 'Enable/Disable More (Yes/No) prompts';
              ModeBuf13View := 'Use fullscreen editor';
              ModeBuf14View := 'See the news file at login';
              UserBufView := 'Look for new mail when logging in';
              UserBuf2View := 'Look for new files when logging in';
              UserBuf3View := 'Enable/Disable screen clearing codes to be send to you';
              UserBuf4View := 'Use the auto Fullscreen Chatter';
              ConfFlagValue := 0;
              ConfFlag14Value := 0;
              ConfFlag15Value := 0;
              UIFlag21Value := 0;
              SetHelpTopic('USERSSET.HLP', '^hEdit user profiles^n');   { Select help for this screen. }
              HelpBuf4Ptr := @ShowContextHelp;
              ConfNum8Index := PickItem(1, 20, InfoFlag158Value, ConfFlag39Value, 1, 15, 1);
              if (ConfNum8Index=13) then
              begin
                case InfoFlag158Value of
                  1:
                  begin
                    with UserBuf24Buffer4[ConfFlag47Value].f do
                    begin
                      LastKeyIndex := RunWinPick4(18, 1, ConfFlag36Value, ConfFlag38Value, 30,
  UserBuf24Buffer3[ConfFlag47Value].f, AllCharsView);
                      if (UserBuf24Buffer[ConfFlag47Value].f<>0) then
                      begin
                        while (pos(' ', ItemField)=1) do
                          delete(ItemField, 1, 1);
                        ItemField2 := TrimRight(ItemField);
                        if (ConfirmChoice('Capitalize name ?', 0, 1)<>0) then
                        begin
                          ItemField2 := TrimLeft(GetStrUtil4(ItemField));
                          ItemField2 := TrimRight(WordAt(ItemField, 1)+' '+WordAt(ItemField, 2)+' '+WordAt(
  ItemField, 3)+' '+WordAt(ItemField, 4)+' '+WordAt(ItemField, 5)+' '+WordAt(ItemField, 6));
                        end;
                        WriteColourAt(18, 1, ConfFlag36Value, PadRight(ItemField, 30));
                      end;
                    end;
                  end;
                  2:
                  begin
                    SetDialogsPassword(UserBuf26Buffer[ConfFlag47Value].f);
                    DialFlag6Value := 0;
                    repeat
                      LastKeyIndex := RunWinPick4(18, 2, ConfFlag36Value, ConfFlag38Value, 24,
  UserBuf26Buffer2[ConfFlag47Value].f, AllCharsView);
                    until ((LastKeyIndex=27) or DialogsAllocBufferPassword(UserBuf26Buffer[ConfFlag47Value].f, 24));
                    DialFlag6Value := 1;
                    WriteAt(18, 2, GetTermUtil4(PString(@UserBuf26Buffer[ConfFlag47Value].f)^));
                  end;
                  3:
                  begin
                    SetDialogsPassword(UserNum2Buffer[ConfFlag47Value].f);
                    DialFlag6Value := 0;
                    repeat
                      LastKeyIndex := GetTermUtil(18, 3, 24, UserNum2Buffer2[ConfFlag47Value].f);
                    until ((LastKeyIndex=27) or DialogsAllocBufferPassword(UserNum2Buffer[ConfFlag47Value].f, 24));
                    DialFlag6Value := 1;
                    WriteAt(18, 3, GetTermUtil4(PString(@UserNum2Buffer[ConfFlag47Value].f)^));
                    if ((UserFlag13Buffer[ConfFlag47Value].f<>0) and (UserNum2Buffer[ConfFlag47Value].f=0)) then
                    begin
                      TimeTermUtil('Disabling Supervisor flag, must have password defined', 30, 1);
                      UserFlag13Buffer[ConfFlag47Value].f := 0;
                    end;
                  end;
                  4:
                  begin
                    FileFlag15Text := FormatTermUtil3(ImpoNumBuffer[ConfFlag47Value].f);
                    LastKeyIndex := RunWinPick4(18, 4, ConfFlag36Value, ConfFlag38Value, 20, FileFlag15Text, (ConfigCharsView+
  [46..47, 58]));
                    if (LastKeyIndex=13) then
                    begin
                      TermUtilClearBuffer2(FileFlag15Text, ImpoNumBuffer2[ConfFlag47Value].f);
                      WriteColourAt(18, 4, ConfFlag36Value, PadRight(FormatTermUtil3(ImpoNumBuffer[ConfFlag47Value].f),
  20));
                    end;
                  end;
                  5:
                    LastKeyIndex := GetTermUtil(18, 5, 30, UserBuf27Buffer2[ConfFlag47Value].f);
                  6:
                  begin
                    OpenWindow((CentreColValue - 12), 6, (CentreColValue + 38), 11, ConfFlag33Value, ConfFlag35Value, 3,
  1, ConfFlag34Value, ' Host settings ');
                    MainFlag18Value := ConfFlag33Value;
                    for ConfNum7Index := 1 to 4 do
                      WriteAt(17, ConfNum7Value, '³');
                    WriteAt(17, 0, 'Ñ');
                    WriteAt(17, 5, 'Ï');
                    MainFlag18Value := ConfFlag35Value;
                    WriteAt(2, 1, 'Access');
                    WriteAt(2, 2, 'Callback');
                    WriteAt(2, 3, 'Dial prefix');
                    WriteAt(2, 4, 'Phone number');
                    MainFlag18Value := ConfFlag36Value;
                    if (UserFlag13Buffer[ConfFlag47Value].f<>0) then
                      WriteAt(19, 1, 'Supervisor')
                    else
                      WriteAt(19, 1, 'Normal');
                    WriteAt(19, 2, YesNo(UserFlag14Buffer[ConfFlag47Value].f));
                    WriteAt(19, 3, PString(@ModeBuf15Buffer[UserFlag15Buffer[ConfFlag47Value].f].f)^);
                    WriteAt(19, 4, PString(@UserBuf29Buffer[ConfFlag47Value].f)^);
                    repeat
                      ModeBufView := 'Supervisors have all rights, Normal user has limited access';
                      ModeBuf2View := 'Do you want to call back when this username is entered in the hostmode';
                      ModeBuf3View := 'Which dial prefix do you want to use for callback';
                      ModeBuf4View := 'Which phone number this user has';
                      SetHelpTopic('USERSSET.HLP', '^hHost settings^n');
                      HelpBuf4Ptr := @ShowContextHelp;
                      ConfNum8Index := PickItem(1, 4, InfoFlag159Value, ConfFlag39Value, 1, 16, 1);
                      if (ConfNum8Index=13) then
                      begin
                        case InfoFlag159Value of
                          1:
                          begin
                            if ((UserNum2Buffer[ConfFlag47Value].f<>0) or (UserFlag13Buffer[ConfFlag47Value].f<>0)) then
                            begin
                              UserFlag13Buffer2[ConfFlag47Value].f := (UserFlag13Buffer[ConfFlag47Value].f=0);
                              if (UserFlag13Buffer[ConfFlag47Value].f<>0) then
                                WriteAt(19, 1, 'Supervisor')
                              else
                                WriteAt(19, 1, 'Normal    ');
                            end
                            else
                              TimeTermUtil('Supervisors MUST have a password defined', 30, 1);
                          end;
                          2:
                            ToggleYesNo(19, 2, UserFlag14Buffer[ConfFlag47Value].f);
                          3:
                          begin
                            ShowConfigDial(UserFlag15Buffer[ConfFlag47Value].f);
                            MainFlag18Value := ConfFlag36Value;
                            WriteAt(19, 3, PadRight(PString(@ModeBuf15Buffer[UserFlag15Buffer[ConfFlag47Value].f].f)^,
  30));
                          end;
                          4:
                            LastKeyIndex := GetTermUtil(19, 4, 25, UserBuf29Buffer2[ConfFlag47Value].f);
                        end;
                        ConfNum8Index := 0;
                      end;
                    until (ConfNum8Index=27);
                    CloseWindow;
                    LastKeyIndex := 0;
                    ConfNum8Index := 0;
                  end;
                  10:
                    LastKeyIndex := RunWinPick4(18, 10, ConfFlag36Value, ConfFlag38Value, 30,
  UserBuf25Buffer2[ConfFlag47Value].f, AllCharsView);
                  11:
                    ToggleYesNo(18, 11, UserFlag4Buffer[ConfFlag47Value].f);
                  12:
                    ToggleYesNo(18, 12, UserFlag5Buffer[ConfFlag47Value].f);
                  13:
                    ToggleYesNo(18, 13, UserFlag6Buffer[ConfFlag47Value].f);
                  14:
                    ToggleYesNo(18, 14, UserFlag7Buffer[ConfFlag47Value].f);
                  15:
                    ToggleYesNo(18, 15, UserFlag8Buffer[ConfFlag47Value].f);
                  16:
                    ToggleYesNo(18, 16, UserFlag9Buffer[ConfFlag47Value].f);
                  17:
                    ToggleYesNo(18, 17, UserFlag10Buffer[ConfFlag47Value].f);
                  18:
                    ToggleYesNo(18, 18, UserFlag11Buffer[ConfFlag47Value].f);
                  19:
                    ToggleYesNo(18, 19, UserFlag12Buffer[ConfFlag47Value].f);
                  20:
                    ToggleYesNo(18, 20, UIFlag35Buffer[ConfFlag47Value].f);
                end;
                LastKeyIndex := 0;
              end;
            until (ConfNum8Index=27);
            ConfNum8Index := 0;
            LastKeyIndex := 0;
            CloseWindow;
            WriteColourAt(15, (ConfFlag47Value + 1), ConfFlag36Value, PadRight(PString(
  @UserBuf24Buffer[ConfFlag47Value].f)^, 30));
            if (UserBuf24Buffer[ConfFlag47Value].f<>0) then
              UIFlag36Value := ConfFlag47Value;
          end;
          12:
          begin
            if (InfoFlag6Value<>0) then
              ShowDialogsConfiguration
            else
            begin
              MainFlag18Value := ConfFlag36Value;
              ToggleOnOff(15, 13, KeysFlag12Value);
              DialFlag37Value := KeysFlag12Value;
            end;
          end;
          13:
            ConfNum8Index := DrawWinPick3(15, 14, ConfFlag36Value, ConfFlag38Value, 3, 100, InfoFlag102Value);
          14:
            ConfNum8Index := RunWinPick4(15, 15, ConfFlag36Value, ConfFlag38Value, 40, InfoBuf184View, AllCharsView);
          15:
            ConfNum8Index := RunWinPick4(15, 16, ConfFlag36Value, ConfFlag38Value, 25, UserBuf28View, AllCharsView);
          16:
          begin
            MainFlag18Value := ConfFlag36Value;
            ToggleOnOff(15, 17, UserFlagValue);
          end;
          17:
            RunUserCfg3;
        end;
        LastKeyIndex := 0;
      end;
    end;
  until (LastKeyIndex=27);
  CloseWindow;
end;
{ Run user cfg. }
procedure RunUserCfg5;
  { Boss setup settings and help. }
  procedure ShowUserCfgSetup(Val: byte);
  var Val2: byte;
  begin
    OpenWindow((CentreColValue - 25), 9, (CentreColValue + 25), 17, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Boss setup ');
    MainFlag18Value := ConfFlag33Value;
    ProcessWindows(16, 1, 16, 7, 179);
    WriteAt(16, 0, ConfFlag3Ch);
    WriteAt(16, 8, ConfFlag4Ch);
    MainFlag18Value := ConfFlag35Value;
    WriteAt(2, 1, 'Boss Comment');
    WriteAt(2, 2, 'Boss phone');
    WriteAt(2, 3, 'Boss device');
    WriteAt(2, 4, 'Boss prefix');
    WriteAt(2, 5, 'Boss password');
    WriteAt(2, 6, 'Boss synch');
    WriteAt(2, 7, 'Boss autodial');
    MainFlag18Value := ConfFlag36Value;
    WriteAt(18, 1, PString(@UserBuf33Buffer2[Val].f)^);
    WriteAt(18, 2, PString(@UserBuf34Buffer[Val].f)^);
    WriteAt(18, 3, PadDialogsDevice(UserFlag17Buffer[Val].f));
    WriteAt(18, 4, PString(@ModeBuf15Buffer[UserFlag18Buffer[Val].f].f)^);
    WriteAt(18, 5, GetTermUtil4(PString(@UserBuf35Buffer[Val].f)^));
    WriteAt(18, 6, YesNo(UserFlag19Buffer[Val].f));
    WriteAt(18, 7, YesNo(FidoFlag10Buffer[Val].f));
    Val2 := 1;
    repeat
      SetHelpTopic('POINTSYS.HLP', '^hBoss setup^n');                   { Select help for this screen. }
      HelpBuf4Ptr := @ShowContextHelp;
      ModeBufView := 'Small comment to describe the system';
      ModeBuf2View := 'The data number for this Boss';
      ModeBuf3View := 'Which device to use when dialing this Boss';
      ModeBuf4View := 'What dial prefix to use when calling this Boss';
      ModeBuf5View := 'The mail session password used when calling this Boss';
      ModeBuf6View := 'Force your DOS system time to synchronise with Boss''s clock';
      ModeBuf7View := 'Include this Boss in the autodial function';
      LastKeyIndex := PickItem(1, 7, Val2, ConfFlag39Value, 1, 15, 1);
      if (LastKeyIndex=13) then
      begin
        case Val2 of
          1:
            ConfNum8Index := GetTermUtil(18, 1, 16, UserBuf33Buffer3[Val].f);
          2:
            ConfNum8Index := GetTermUtil(18, 2, 25, UserBuf34Buffer2[Val].f);
          3:
          begin
            ShowDialogsDevice(50, UserFlag17Buffer[Val].f);
            WriteAt(18, 3, PadDialogsDevice(UserFlag17Buffer[Val].f));
          end;
          4:
          begin
            ShowConfigDial(UserFlag18Buffer[Val].f);
            WriteAt(18, 4, PadRight(PString(@ModeBuf15Buffer[UserFlag18Buffer[Val].f].f)^, 30));
          end;
          5:
          begin
            DialFlag6Value := 0;
            repeat
              ConfNum8Index := GetTermUtil(18, 5, 8, UserBuf35Buffer2[Val].f);
            until ((ConfNum8Index=27) or DialogsAllocBufferPassword(UserBuf35Buffer[Val].f, 8));
            DialFlag6Value := 1;
            WriteAt(18, 5, GetTermUtil4(PString(@UserBuf35Buffer[Val].f)^));
          end;
          6:
            ToggleYesNo(18, 6, UserFlag19Buffer[Val].f);
          7:
            ToggleYesNo(18, 7, FidoFlag10Buffer[Val].f);
        end;
        LastKeyIndex := 0;
      end;
    until (LastKeyIndex=27);
    LastKeyIndex := 0;
    CloseWindow;
  end;
  { Boss setup settings and help. }
  procedure ShowUserCfgSetup2;
  begin
    OpenWindow((CentreColValue - 30), 6, (CentreColValue + 20), 15, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Choose Boss ');
    MainFlag18Value := ConfFlag33Value;
    ProcessWindows(9, 1, 9, 8, 179);
    WriteAt(9, 0, ConfFlag3Ch);
    WriteAt(9, 9, ConfFlag4Ch);
    for ConfNum7Index := 1 to 8 do
    begin
      WriteColourAt(2, ConfNum7Value, ConfFlag35Value, 'Boss '+LongStr(ConfNum7Word));
      WriteColourAt(11, ConfNum7Value, ConfFlag36Value, PString(@UserBuf33Buffer2[ConfNum7Index].f)^);
    end;
    ConfFlag52Value := 1;
    repeat
      SetHelpTopic('POINTSYS.HLP', '^hBoss setup^n');
      HelpBuf4Ptr := @ShowContextHelp;
      ModeBufView := 'Primary Boss';
      for ConfNum7Index := 2 to 8 do
        HelpBuf3Buffer[ConfNum7Index] := 'Alternate Boss setup';
      LastKeyIndex := PickItem(1, 8, ConfFlag52Value, ConfFlag39Value, 1, 8, 1);
      if (LastKeyIndex=13) then
      begin
        ShowUserCfgSetup(ConfFlag52Value);
        WriteColourAt(11, ConfFlag52Value, ConfFlag36Value, PadRight(PString(@UserBuf33Buffer2[ConfFlag52Value].f)^, 16));
        LastKeyIndex := 0;
      end;
    until (LastKeyIndex=27);
    CloseWindow;
  end;
  { Get user cfg. }
  function GetUserCfg(Val: byte): TStr20;
  begin
    case Val of
      0:
        GetUserCfg := 'Auto           ';
      1:
        GetUserCfg := 'Only EMSI      ';
      2:
        GetUserCfg := 'Only Yoohoo/2U2';
    end;
  end;
  { Phone convert settings and help. }
  procedure UserCfgFindFileMail;
  begin
    ModeBufView := 'Which primary nodenumber and username to use in mail transfer';
    ModeBuf2View := 'Configure any 1 of 8 Boss systems to call';
    ModeBuf3View := 'Look for FILES.BBS when sending files and append description file';
    ModeBuf4View := 'How many times to try calling. 0 will keep on dialing until connection';
    ModeBuf5View := 'What dial prefix to use when calling another system';
    ModeBuf6View := 'ZedZap is zmodem with 8192 blocks; only for good connections';
    ModeBuf7View := 'Ask which device to use before dialing from outbound, nodelist or manually';
    ModeBuf8View := 'If Yes, then Terminate will simulate Portal of Power identification';
    ModeBuf9View := 'If this is OFF then the Zone must match, if ON zone is ignored when comparing';
    ModeBuf10View := 'Force YooHoo/2U2 or EMSI. Auto will try both';
    ModeBuf11View := 'Where files received will be stored';
    HelpBuf5View := 'Directory where all outgoing mail packages files is saved';
    HelpBuf6View := 'Raw nodelist. If wildcards used, then latest (date) will be used. (*=nnn,eg:123)';
    ModeBuf12View := 'Alternate nodelist - use this if you have a secondary nodelist, wildcards ok';
    ModeBuf13View := 'Alternate nodelist';
    ModeBuf14View := 'Scan this list and use password when calling a system other than your Boss';
    UserBufView := 'In nodelist we have to strip country prefix, some will need a 0 before number';
    UserBuf2View := 'Send strings to modem, depending on which flags in nodelist';
    UserBuf3View := 'Command to start up a mail editor inside the point system';
    UserBuf4View := 'Command to import new mail to point system';
    UserBuf5View := 'Command to export mail from point system';
    UserBuf6View := 'When you get incoming mail/files this program will be started, Swap out = !M';
  end;
begin
  OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 24, ConfFlag33Value, ConfFlag35Value, 3, 0, ConfFlag34Value,
  ' Point system ');
  MainFlag18Value := ConfFlag33Value;
  for ConfNum7Index := 1 to 22 do
    WriteAt(16, ConfNum7Value, '³');
  WriteAt(16, 0, ConfFlag3Ch);
  WriteAt(16, 23, ConfFlag4Ch);
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 1, 'Main address');
  WriteAt(2, 2, 'Boss setup');
  WriteAt(2, 3, 'Descriptions');
  WriteAt(2, 4, 'Redial tries');
  WriteAt(2, 5, 'Dial prefix');
  WriteAt(2, 6, 'Allow ZedZap');
  WriteAt(2, 7, 'Ask device');
  WriteAt(2, 8, 'Pop simulate');
  WriteAt(2, 9, 'Zone match');
  WriteAt(2, 10, 'Handshake');
  WriteAt(2, 11, 'Inbound');
  WriteAt(2, 12, 'Outbound');
  WriteAt(2, 13, 'Nodelist 1');
  WriteAt(2, 14, 'Nodelist 2');
  WriteAt(2, 15, 'Nodelist 3');
  WriteAt(2, 16, 'Password file');
  WriteAt(2, 17, 'Phone convert');
  WriteAt(2, 18, 'Modem strings');
  WriteAt(2, 19, 'Mail editor');
  WriteAt(2, 20, 'Import');
  WriteAt(2, 21, 'Export');
  WriteAt(2, 22, 'After mail');
  MainFlag18Value := ConfFlag36Value;
  WriteAt(18, 1, FormatTermUtil3(ImpoNumBuffer[ConfFlag46Value].f));
  WriteAt(18, 3, YesNo(InfoFlag110Value));
  WriteAt(18, 4, LongStr(InfoFlag111Value));
  WriteAt(18, 5, PString(@ModeBuf15Buffer[InfoFlag107Value].f)^);
  WriteAt(18, 6, YesNo(InfoFlag109Value));
  WriteAt(18, 7, YesNo(UserFlag21Value));
  WriteAt(18, 8, YesNo(UserFlag20Value));
  WriteAt(18, 9, YesNo(InfoFlag108Value));
  WriteAt(18, 10, GetUserCfg(UserBuf46Value));
  WriteAt(18, 11, UserBuf36Text);
  WriteAt(18, 12, UserBuf37Text);
  for ConfNum7Index := 1 to 3 do
    WriteAt(18, (ConfNum7Index + 12), PString(@UserBuf37Buffer2[ConfNum7Index].f)^);
  WriteAt(18, 16, UserBuf39Text);
  WriteAt(18, 19, UserBuf42Text);
  WriteAt(18, 20, UserBuf43Text);
  WriteAt(18, 21, UserBuf44Text);
  WriteAt(18, 22, UserBuf45Text);
  repeat
    SetHelpTopic('POINTSYS.HLP', '^bAlt-O,N^n');                        { Select help for this screen. }
    HelpBuf4Ptr := @ShowContextHelp;
    UserCfgFindFileMail;
    LastKeyIndex := PickItem(1, 22, InfoFlag160Value, ConfFlag39Value, 1, 15, 1);
    if (LastKeyIndex=13) then
    begin
      case InfoFlag160Value of
        1:
        begin
          ShowConfigUser(ConfFlag46Value);
          WriteAt(18, 1, PadRight(FormatTermUtil3(ImpoNumBuffer[ConfFlag46Value].f), 20));
        end;
        2:
          ShowUserCfgSetup2;
        3:
          ToggleYesNo(18, 3, InfoFlag110Value);
        4:
          ConfNum8Index := DrawWinPick3(18, 4, ConfFlag36Value, ConfFlag38Value, 3, 255, InfoFlag111Value);
        5:
        begin
          ShowConfigDial(InfoFlag107Value);
          WriteAt(18, 5, PadRight(PString(@ModeBuf15Buffer[InfoFlag107Value].f)^, 30));
        end;
        6:
          ToggleYesNo(18, 6, InfoFlag109Value);
        7:
          ToggleYesNo(18, 7, UserFlag21Value);
        8:
        begin
          if (DialFlag15Value=7) then
            ToggleYesNo(18, 8, UserFlag20Value)
          else
            ShowDialogsConfiguration;
        end;
        9:
          ToggleYesNo(18, 9, InfoFlag108Value);
        10:
        begin
          inc(UserBuf46Value);
          if (UserBuf46Value>2) then
            UserBuf46Value := 0;
          WriteAt(18, 10, GetUserCfg(UserBuf46Value));
        end;
        11:
        begin
          repeat
            HelpFlagValue := 1;
            ConfNum8Index := RunWinPick4(18, 11, ConfFlag36Value, ConfFlag38Value, 45, UserBuf36View, (
  AllCharsView-ModemCharsView));
            HelpFlagValue := 0;
            UserBuf36View := AddBackslash(TrimChars(UserBuf36Text, [32]));
            WriteAt(18, 11, PadRight(UserBuf36Text, 47));
          until TermUIFindFileDirectory(UserBuf36Text);
        end;
        12:
        begin
          repeat
            HelpFlagValue := 1;
            ConfNum8Index := RunWinPick4(18, 12, ConfFlag36Value, ConfFlag38Value, 45, UserBuf37View, (
  AllCharsView-ModemCharsView));
            HelpFlagValue := 0;
            UserBuf37View := AddBackslash(TrimChars(UserBuf37Text, [32]));
            WriteAt(18, 12, PadRight(UserBuf37Text, 47));
          until TermUIFindFileDirectory(UserBuf37Text);
        end;
        13..15:
        begin
          HelpFlagValue := 1;
          ConfNum8Index := GetTermUtil(18, InfoFlag160Value, 45, UserBuf37Buffer[(InfoFlag160Value - 12)]);
          HelpFlagValue := 0;
          if (UserBuf37Buffer2[InfoFlag160Value].f<>0) then
          begin
            findfirst(PString(@UserBuf37Buffer2[InfoFlag160Value].f)^, 32, SearchRec(ConfBuf11View));
            if (DosStatus<>0) then
              ShowErrorMessage(FormatDialogsError(DosStatus), 1);
          end;
        end;
        16:
        begin
          HelpFlagValue := 1;
          ConfNum8Index := GetTermUtil(18, 16, 12, UserBuf39View);
          HelpFlagValue := 0;
        end;
        17:
        begin
          OpenWindow(CentreColValue, 12, (CentreColValue + 36), 19, ConfFlag33Value, ConfFlag35Value, 1, 2,
  ConfFlag34Value, ' Phone convert ');
          ConfNum8Index := 0;
          WriteColourAt(4, 1, ConfFlag35Value, 'Strip         Add before');
          for ConfNum7Index := 1 to 5 do
          begin
            MainFlag18Value := ConfFlag35Value;
            WriteAt(2, (ConfNum7Index + 1), LongStr(ConfNum7Word));
            MainFlag18Value := ConfFlag36Value;
            WriteAt(4, (ConfNum7Index + 1), PString(@UserBuf38Buffer[ConfNum7Index].f)^);
            WriteAt(18, (ConfNum7Index + 1), PString(@UserBuf39Buffer[ConfNum7Index].f)^);
          end;
          ConfFlag52Value := 1;
          repeat
            SetHelpTopic('POINTSYS.HLP', '^hPhone convert^n');          { Select help for this screen. }
            HelpBuf4Ptr := @ShowContextHelp;
            for ConfNum7Index := 1 to 5 do
              HelpBuf3Buffer[ConfNum7Index] := 'Strip first this if first in number, then add a string';
            LastKeyIndex := PickItem(2, 5, ConfFlag52Value, ConfFlag39Value, 2, 2, 1);
            if (LastKeyIndex=13) then
            begin
              ConfNum8Index := GetTermUtil(4, (ConfFlag52Value + 1), 12, UserBuf38Buffer2[ConfFlag52Value].f);
              if (ConfNum8Index=13) then
                ConfNum8Index := GetTermUtil(18, (ConfFlag52Value + 1), 12, UserBuf39Buffer2[ConfFlag52Value].f);
              LastKeyIndex := 0;
            end;
          until (LastKeyIndex=27);
          CloseWindow;
          LastKeyIndex := 0;
          UserCfgFindFileMail;
        end;
        18:
        begin
          OpenWindow(CentreColValue, 13, (CentreColValue + 29), 20, ConfFlag33Value, ConfFlag35Value, 1, 2,
  ConfFlag34Value, ' Nodelist flags/strings ');
          ConfNum8Index := 0;
          WriteColourAt(2, 1, ConfFlag35Value, 'Flag  String to send');
          MainFlag18Value := ConfFlag36Value;
          for ConfNum7Index := 1 to 5 do
          begin
            WriteAt(2, (ConfNum7Index + 1), PString(@UserBuf40Buffer2[ConfNum7Index].f)^);
            WriteAt(8, (ConfNum7Index + 1), PString(@UserBuf41Buffer2[ConfNum7Index].f)^);
          end;
          ConfFlag52Value := 1;
          repeat
            for ConfNum7Index := 1 to 5 do
              HelpBuf3Buffer[ConfNum7Index] := 'If your modem does not require this, please erase all entries';
            SetHelpTopic('POINTSYS.HLP', '^hModem strings^n');          { Select help for this screen. }
            HelpBuf4Ptr := @ShowContextHelp;
            LastKeyIndex := PickItem(2, 5, ConfFlag52Value, ConfFlag39Value, 2, 5, 1);
            if (LastKeyIndex=13) then
            begin
              ConfNum8Index := GetTermUtil(2, (ConfFlag52Value + 1), 4, UserBuf40Buffer[ConfFlag52Value].f);
              if (ConfNum8Index=13) then
                ConfNum8Index := GetTermUtil(8, (ConfFlag52Value + 1), 20, UserBuf41Buffer[ConfFlag52Value].f);
              LastKeyIndex := 0;
            end;
          until (LastKeyIndex=27);
          CloseWindow;
          LastKeyIndex := 0;
          UserCfgFindFileMail;
        end;
        19:
          ConfNum8Index := GetTermUtil(18, 19, 46, UserBuf42View);
        20:
          ConfNum8Index := GetTermUtil(18, 20, 46, UserBuf43View);
        21:
          ConfNum8Index := GetTermUtil(18, 21, 46, UserBuf44View);
        22:
          ConfNum8Index := GetTermUtil(18, 22, 46, UserBuf45View);
      end;
      LastKeyIndex := 0;
    end;
  until (LastKeyIndex=27);
  LastKeyIndex := 0;
  CloseWindow;
end;
{ Window for Cost management. }
procedure ShowUserCfgFile;
begin
  OpenWindow((CentreColValue - 22), 6, (CentreColValue + 21), 21, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value,
  ' Cost management ');
  MainFlag18Value := ConfFlag33Value;
  for ConfNum7Index := 1 to 14 do
    WriteAt(22, ConfNum7Value, '³');
  WriteAt(22, 0, ConfFlag3Ch);
  WriteAt(22, 15, ConfFlag4Ch);
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 1, 'Calculate costs');
  WriteAt(2, 2, 'Cost file 1');
  WriteAt(2, 3, 'Cost file 2');
  WriteAt(2, 4, 'Cost file 3');
  WriteAt(2, 5, 'Show at connect');
  WriteAt(2, 6, 'Show costs after');
  WriteAt(2, 7, 'Start at once');
  WriteAt(2, 8, 'Currency string');
  WriteAt(2, 9, 'Decimalpoint');
  WriteAt(2, 10, 'Pay by period');
  WriteAt(2, 11, 'Max costs');
  WriteAt(2, 12, 'Max costs per day');
  WriteAt(2, 13, 'Cost editor');
  WriteAt(2, 14, 'External editor');
  MainFlag18Value := ConfFlag36Value;
  WriteAt(24, 1, OnOff(InfoFlag103Value));
  WriteAt(24, 2, InfoBuf194Text);
  WriteAt(24, 3, UserBuf30Text);
  WriteAt(24, 4, UserBuf31Text);
  WriteAt(24, 5, OnOff(InfoFlag104Value));
  WriteAt(24, 6, OnOff(InfoFlag105Value));
  WriteAt(24, 7, OnOff(UserFlag16Value));
  WriteAt(24, 8, UserBuf32Text);
  WriteAt(24, 9, LongStr(InfoFlag106Value));
  WriteAt(24, 10, LongStr(UserNum3Word));
  WriteAt(24, 11, StrUtilDeleteText4(UserLong2Count));
  WriteAt(24, 12, StrUtilDeleteText4(UserLong3Count));
  repeat
    FormatHelpListFiles(29);
    SetHelpTopic('COSTMANA.HLP', '');                                   { Select help for this screen. }
    HelpBuf4Ptr := @ShowContextHelp;
    LastKeyIndex := PickItem(1, 14, InfoFlag161Value, ConfFlag39Value, 1, 21, 1);
    if (LastKeyIndex=13) then
    begin
      case InfoFlag161Value of
        1:
          ToggleOnOff(24, 1, InfoFlag103Value);
        2:
          ConfNum8Index := GetTermUtil(24, 2, 12, InfoBuf194View);
        3:
          ConfNum8Index := GetTermUtil(24, 3, 12, UserBuf30View);
        4:
          ConfNum8Index := GetTermUtil(24, 4, 12, UserBuf31View);
        5:
          ToggleOnOff(24, 5, InfoFlag104Value);
        6:
          ToggleOnOff(24, 6, InfoFlag105Value);
        7:
          ToggleOnOff(24, 7, UserFlag16Value);
        8:
          ConfNum8Index := GetTermUtil(24, 8, 5, UserBuf32View);
        9:
        begin
          ConfNum8Index := DrawWinPick3(24, 9, ConfFlag36Value, ConfFlag38Value, 1, 3, InfoFlag106Value);
          UserNumValue := InfoFlag106Value;
        end;
        10:
          ConfNum8Index := DrawWinPick4(24, 10, ConfFlag36Value, ConfFlag38Value, 5, (-1), UserNum3Value);
        11:
          ConfNum8Index := DrawWinPick7(24, 11, ConfFlag36Value, ConfFlag38Value, 8, 99999999, UserLong2Value);
        12:
          ConfNum8Index := DrawWinPick7(24, 12, ConfFlag36Value, ConfFlag38Value, 8, 99999999, UserLong3Value);
        13:
        begin
          ConfNum7Index := ShowDialogs2('Select costfile', InfoBuf194Text, UserBuf30Text, UserBuf31Text, 0, 1);
          if (ConfNum7Word>0) then
          begin
            if (PortBuf4Buffer[ConfNum7Index].f<>0) then
              RunCostEdit2(ConfNum7Value)
            else
              ShowErrorMessage('No costfile defined', 1);
          end;
        end;
        14:
        begin
          ConfNum7Index := ShowDialogs2('Select costfile', InfoBuf194Text, UserBuf30Text, UserBuf31Text, 0, 1);
          if (ConfNum7Word>0) then
          begin
            if TermUtilFindFile(PString(@PortBuf4Buffer[ConfNum7Index].f)^) then
            begin
              if ReportDialogsEditor(InfoFlag71Text+PString(@PortBuf4Buffer[ConfNum7Index].f)^) then;
            end
            else
            begin
              if ReportDialogsEditor(ProgBuf2Text+PString(@PortBuf4Buffer[ConfNum7Index].f)^) then;
            end;
          end;
        end;
      end;
      LastKeyIndex := 0;
    end;
  until (LastKeyIndex=27);
  LastKeyIndex := 0;
  CloseWindow;
end;
end.
