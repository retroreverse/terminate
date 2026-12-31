{ Setup: general toggles, memory, editor. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit SetupGen;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure ShowSetupGen2;
implementation
uses ProtoCfg, TermMain, Config, TermHelp, Dialogs, TermUI, InfoText, ModemCfg, PortCfg, UserCfg, RegForm, TermUtil,
  HelpList, LoginMac, FileUtil, TermEmul, WinPick, Windows, MouseDrv, MenuFmt, StrUtil, HexTools, Country, OpCrt;
type
  TBlock11=record case byte of 0: (f: byte); 1: (x: array[1..11] of byte) end;
  TBlock13=record case byte of 0: (f: byte); 1: (x: array[1..13] of byte) end;
  TBlock21=record case byte of 0: (f: byte); 1: (x: array[1..21] of byte) end;
  TBlock26=record case byte of 0: (f: byte); 1: (x: array[1..26] of byte) end;
  TBlock47=record case byte of 0: (f: byte); 1: (x: array[1..47] of byte) end;
  TBlock60=record case byte of 0: (f: byte); 1: (x: array[1..60] of byte) end;
  TBlock602=record case byte of 0: (f: TStr12); 1: (x: array[1..60] of byte) end;
  TBlock603=record case byte of 0: (f: TStr46); 1: (x: array[1..60] of byte) end;
  TBlock66=record case byte of 0: (f: byte); 1: (x: array[1..66] of byte) end;
  TBlock662=record case byte of 0: (f: TStr4); 1: (x: array[1..66] of byte) end;
  TBlock663=record case byte of 0: (f: TStr60); 1: (x: array[1..66] of byte) end;
  TBlock6=record case byte of 0: (f: byte); 1: (x: array[1..6] of byte) end;
  TBlock7=record case byte of 0: (f: byte); 1: (x: array[1..7] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  TVariantFieldRec=record case word of 0: (Temp: TByteArray120);
    1: (Val: byte);
    2: (Buf2: array[1..120] of byte);
    3: (Buf3: array[1..20] of TBlock6);
    4: (Filler: array[1..1] of byte; Val2: byte);
    5: (Filler2: array[1..1] of byte; Buf4: array[1..19] of TBlock6);
    6: (Filler3: array[1..2] of byte; Val3: byte);
    7: (Filler4: array[1..2] of byte; Buf5: array[1..19] of TBlock6) end;
  PString=^string;
  PDataView=^TDataView;
var
  MenuChoicesBuffer: array[0..5955] of TBlock11 absolute MenuChoices;
  SwapChoicesBuffer: array[0..5039] of TBlock13 absolute SwapChoices;
  SetupKeysBuffer: array[0..65519] of byte absolute SetupKeys;
  ConfFlag8Buffer: array[0..65519] of byte absolute ConfFlag8;
  ConfFlag19Buffer: array[0..65519] of byte absolute ConfFlag19;
  StatusChoicesBuffer: array[0..3119] of TBlock21 absolute StatusChoices;
  SetupChoicesBuffer: array[0..3119] of TBlock21 absolute SetupChoices;
  SetuFlag15Buffer: array[0..3119] of TBlock21 absolute SetuFlag15;
  SetuFlag15Buffer2: array[0..3119] of TStr20 absolute SetuFlag15;
  StatusLabelsBuffer: array[0..2519] of TBlock26 absolute StatusLabels;
  DialFlag16Buffer: array[0..32759] of integer absolute DialFlag16;
  ConfBuf8Buffer: array[0..1393] of TBlock47 absolute ConfBuf8;
  ConfBuf8Buffer2: array[0..1393] of TStr46 absolute ConfBuf8;
  SetuBuf15Buffer: array[0..1091] of TBlock60 absolute SetuBuf15;
  SetuBuf16Buffer2: array[0..1091] of TBlock60 absolute SetuBuf16;
  SetuBuf15Buffer2: array[0..1091] of TBlock602 absolute SetuBuf15;
  SetuBuf16Buffer: array[0..1091] of TBlock603 absolute SetuBuf16;
  SetuBuf12Buffer: array[0..991] of TBlock66 absolute SetuBuf12;
  SetuBuf13Buffer: array[0..991] of TBlock66 absolute SetuBuf13;
  SetuBuf12Buffer2: array[0..991] of TBlock662 absolute SetuBuf12;
  SetuBuf13Buffer2: array[0..991] of TBlock663 absolute SetuBuf13;
  RowChoicesBuffer: array[0..9359] of TBlock7 absolute RowChoices;
  SetuFlagValue: byte absolute SetuFlag;
  UIFlag9Value: byte absolute UIFlag9;
  WinPFlagValue: byte absolute WinPFlag;
  SetuFlag2Value: byte absolute SetuFlag2;
  InfoFlagValue: byte absolute InfoFlag;
  SetuNumValue: byte absolute SetuNum;
  WinPFlag6Value: byte absolute WinPFlag6;
  HelpFlagValue: byte absolute HelpFlag;
  ConfFlagValue: byte absolute ConfFlag;
  ConfFlag2Value: byte absolute ConfFlag2;
  SetuNum2Value: byte absolute SetuNum2;
  SetuFlag3Value: byte absolute SetuFlag3;
  DialFlag7Value: byte absolute DialFlag7;
  MouseKeysValue: byte absolute MouseKeys;
  ConfFlag13Value: byte absolute ConfFlag13;
  UIFlag23Value: byte absolute UIFlag23;
  UINum14Value: byte absolute UINum14;
  DialFlag13Value: byte absolute DialFlag13;
  DialFlag14Value: byte absolute DialFlag14;
  ScreenColsValue: byte absolute ScreenCols;
  CentreColValue: byte absolute CentreCol;
  ScreenRowsValue: byte absolute ScreenRows;
  SetuFlag5Value: byte absolute SetuFlag5;
  SetuFlag6Value: byte absolute SetuFlag6;
  SetuFlag7Value: byte absolute SetuFlag7;
  SetuFlag8Value: byte absolute SetuFlag8;
  SetuFlag9Value: byte absolute SetuFlag9;
  SetuNum3Value: byte absolute SetuNum3;
  SetuNum4Value: byte absolute SetuNum4;
  DialFlag15Value: byte absolute DialFlag15;
  InfoFlag6Value: byte absolute InfoFlag6;
  SetuFlag10Value: byte absolute SetuFlag10;
  SetuFlag11Value: byte absolute SetuFlag11;
  SetuFlag12Value: byte absolute SetuFlag12;
  SetuFlag13Value: byte absolute SetuFlag13;
  InfoFlag7Value: byte absolute InfoFlag7;
  InfoFlag8Value: byte absolute InfoFlag8;
  SetuNum5Value: byte absolute SetuNum5;
  UIFlag29Value: byte absolute UIFlag29;
  SetuFlag14Value: byte absolute SetuFlag14;
  DialFlag16Value: byte absolute DialFlag16;
  DialFlag17Value: byte absolute DialFlag17;
  ConfFlag32Value: byte absolute ConfFlag32;
  StarFlag15Value: byte absolute StarFlag15;
  HelpFlag2Value: byte absolute HelpFlag2;
  HelpFlag3Value: byte absolute HelpFlag3;
  MainFlag8Value: byte absolute MainFlag8;
  MainFlag9Value: byte absolute MainFlag9;
  InfoFlag9Value: byte absolute InfoFlag9;
  ConfFlag33Value: byte absolute ConfFlag33;
  InfoFlag10Value: byte absolute InfoFlag10;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  ConfFlag38Value: byte absolute ConfFlag38;
  ConfFlag39Value: byte absolute ConfFlag39;
  InfoFlag11Value: byte absolute InfoFlag11;
  InfoFlag12Value: byte absolute InfoFlag12;
  InfoFlag13Value: byte absolute InfoFlag13;
  DialFlag19Value: byte absolute DialFlag19;
  InfoFlag14Value: byte absolute InfoFlag14;
  UIFlag30Value: byte absolute UIFlag30;
  InfoFlag15Value: byte absolute InfoFlag15;
  MainFlag11Value: byte absolute MainFlag11;
  SwapModeValue: byte absolute SwapMode;
  SwapFlagsValue: byte absolute SwapFlags;
  InfoFlag25Value: byte absolute InfoFlag25;
  InfoFlag26Value: byte absolute InfoFlag26;
  SetuFlag16Value: byte absolute SetuFlag16;
  SetuFlag17Value: byte absolute SetuFlag17;
  SetuFlag18Value: byte absolute SetuFlag18;
  InfoFlag27Value: byte absolute InfoFlag27;
  InfoFlag28Value: byte absolute InfoFlag28;
  SetuNum6Value: byte absolute SetuNum6;
  SetuNum7Value: byte absolute SetuNum7;
  SetuNum8Value: byte absolute SetuNum8;
  SetuNum9Value: byte absolute SetuNum9;
  DialFlag21Value: byte absolute DialFlag21;
  SetuNum10Value: byte absolute SetuNum10;
  SetuFlag19Value: byte absolute SetuFlag19;
  SetuFlag20Value: byte absolute SetuFlag20;
  SetuFlag21Value: byte absolute SetuFlag21;
  SetuFlag22Value: byte absolute SetuFlag22;
  SetuFlag23Value: byte absolute SetuFlag23;
  UILong3Value: byte absolute UILong3;
  InfoLong5Value: byte absolute InfoLong5;
  MainFlag12Value: byte absolute MainFlag12;
  SetuFlag24Value: byte absolute SetuFlag24;
  DialFlag23Value: byte absolute DialFlag23;
  InfoFlag31Value: byte absolute InfoFlag31;
  DialFlag24Value: byte absolute DialFlag24;
  InfoFlag32Value: byte absolute InfoFlag32;
  KeysFlag9Value: byte absolute KeysFlag9;
  InfoFlag33Value: byte absolute InfoFlag33;
  InfoFlag34Value: byte absolute InfoFlag34;
  InfoFlag35Value: byte absolute InfoFlag35;
  DialFlag25Value: byte absolute DialFlag25;
  InfoFlag36Value: byte absolute InfoFlag36;
  InfoFlag37Value: byte absolute InfoFlag37;
  InfoFlag38Value: byte absolute InfoFlag38;
  InfoFlag39Value: byte absolute InfoFlag39;
  InfoFlag40Value: byte absolute InfoFlag40;
  InfoFlag41Value: byte absolute InfoFlag41;
  InfoFlag42Value: byte absolute InfoFlag42;
  InfoFlag43Value: byte absolute InfoFlag43;
  InfoFlag44Value: byte absolute InfoFlag44;
  InfoFlag45Value: byte absolute InfoFlag45;
  InfoFlag46Value: byte absolute InfoFlag46;
  InfoFlag47Value: byte absolute InfoFlag47;
  InfoFlag48Value: byte absolute InfoFlag48;
  MainFlag13Value: byte absolute MainFlag13;
  DialFlag26Value: byte absolute DialFlag26;
  MainFlag14Value: byte absolute MainFlag14;
  InfoFlag49Value: byte absolute InfoFlag49;
  InfoFlag50Value: byte absolute InfoFlag50;
  InfoFlag51Value: byte absolute InfoFlag51;
  InfoFlag52Value: byte absolute InfoFlag52;
  InfoFlag53Value: byte absolute InfoFlag53;
  UIFlag32Value: byte absolute UIFlag32;
  UIFlag33Value: byte absolute UIFlag33;
  UIFlag34Value: byte absolute UIFlag34;
  InfoFlag54Value: byte absolute InfoFlag54;
  InfoFlag55Value: byte absolute InfoFlag55;
  InfoFlag56Value: byte absolute InfoFlag56;
  InfoFlag57Value: byte absolute InfoFlag57;
  InfoFlag58Value: byte absolute InfoFlag58;
  InfoFlag59Value: byte absolute InfoFlag59;
  InfoFlag60Value: byte absolute InfoFlag60;
  DialFlag27Value: byte absolute DialFlag27;
  DialFlag28Value: byte absolute DialFlag28;
  InfoFlag61Value: byte absolute InfoFlag61;
  MainFlag15Value: byte absolute MainFlag15;
  InfoFlag62Value: byte absolute InfoFlag62;
  SetuFlag25Value: byte absolute SetuFlag25;
  SetuFlag26Value: byte absolute SetuFlag26;
  SetuFlag27Value: byte absolute SetuFlag27;
  InfoFlag63Value: byte absolute InfoFlag63;
  InfoFlag64Value: byte absolute InfoFlag64;
  InfoFlag65Value: byte absolute InfoFlag65;
  InfoFlag66Value: byte absolute InfoFlag66;
  InfoFlag67Value: byte absolute InfoFlag67;
  SetuBuf14Value: byte absolute SetuBuf14;
  SetuFlag28Value: byte absolute SetuFlag28;
  ConfFlag43Value: byte absolute ConfFlag43;
  SetuBuf29Value: byte absolute SetuBuf29;
  InfoFlag128Value: byte absolute InfoFlag128;
  InfoFlag129Value: byte absolute InfoFlag129;
  InfoFlag130Value: byte absolute InfoFlag130;
  InfoFlag131Value: byte absolute InfoFlag131;
  InfoFlag135Value: byte absolute InfoFlag135;
  InfoFlag136Value: byte absolute InfoFlag136;
  InfoFlag137Value: byte absolute InfoFlag137;
  InfoFlag138Value: byte absolute InfoFlag138;
  InfoFlag139Value: byte absolute InfoFlag139;
  InfoFlag140Value: byte absolute InfoFlag140;
  InfoFlag143Value: byte absolute InfoFlag143;
  InfoFlag144Value: byte absolute InfoFlag144;
  InfoBuf210Value: byte absolute InfoBuf210;
  ConfNum7Value: byte absolute ConfNum7;
  UILong4Value: byte absolute UILong4;
  ConfFlag48Value: byte absolute ConfFlag48;
  InfoFlag169Value: byte absolute InfoFlag169;
  FileFlag15Value: byte absolute FileFlag15;
  SetuNum11Value: byte absolute SetuNum11;
  ConfFlag50Value: byte absolute ConfFlag50;
  SetuFlag30Value: byte absolute SetuFlag30;
  KeysFlag15Value: byte absolute KeysFlag15;
  KeysFlag16Value: byte absolute KeysFlag16;
  KeysFlag17Value: byte absolute KeysFlag17;
  SetuFlag31Value: byte absolute SetuFlag31;
  KeysFlag18Value: byte absolute KeysFlag18;
  KeysFlag19Value: byte absolute KeysFlag19;
  KeysFlag20Value: byte absolute KeysFlag20;
  InfoFlag171Value: byte absolute InfoFlag171;
  SetuFlag32Value: byte absolute SetuFlag32;
  MainFlag18Value: byte absolute MainFlag18;
  ConfFlag3Ch: char absolute ConfFlag3;
  ConfFlag4Ch: char absolute ConfFlag4;
  ConfFlag5Ch: char absolute ConfFlag5;
  ConfFlag6Ch: char absolute ConfFlag6;
  SetuFlag16Ch: char absolute SetuFlag16;
  SetuFlag17Ch: char absolute SetuFlag17;
  SetuFlag18Ch: char absolute SetuFlag18;
  SetuFlag23Ch: char absolute SetuFlag23;
  SetuFlag24Ch: char absolute SetuFlag24;
  ProtocolCharsView: TSB absolute ProtocolChars;
  ConfigCharsView: TSB absolute ConfigChars;
  AllCharsView: TSB absolute AllChars;
  ModemCharsView: TSB absolute ModemChars;
  DialBuf39View: file absolute DialBuf39;
  ConfBuf10View: file absolute ConfBuf10;
  UINum14View: shortint absolute UINum14;
  LastKeyIndex: integer absolute LastKey;
  ConfNum2Index: integer absolute ConfNum2;
  ConfNum3Index: integer absolute ConfNum3;
  UINum10Index: integer absolute UINum10;
  UINum11Index: integer absolute UINum11;
  UINum12Index: integer absolute UINum12;
  ConfNum5Index: integer absolute ConfNum5;
  SetuNum10Index: integer absolute SetuNum10;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UILong4Index: integer absolute UILong4;
  UINum17Index: integer absolute UINum17;
  DosStatus: integer absolute DosError;                           { DOS result code }
  HostNum2Count: longint absolute HostNum2;
  PhonLong17Count: longint absolute PhonLong17;
  HelpLong2Count: longint absolute HelpLong2;
  SetuFlag4Flag: boolean absolute SetuFlag4;
  ShellEntryPtr: pointer absolute ShellEntry;
  ShellExitPtr: pointer absolute ShellExit;
  HelpBuf4Ptr: pointer absolute HelpBuf4;
  SetuBuf25View: TStr12 absolute SetuBuf25;
  SetuBuf26View: TStr12 absolute SetuBuf26;
  SetuBuf27View: TStr12 absolute SetuBuf27;
  InfoBuf198View: TStr12 absolute InfoBuf198;
  UIBuf13View: TStr12 absolute UIBuf13;
  MenuNumView: TStr1 absolute MenuNum;
  MenuNum2View: TStr1 absolute MenuNum2;
  StrUNumView: TStr1 absolute StrUNum;
  StrUFlagView: TStr1 absolute StrUFlag;
  InfoBuf65View: TStr20 absolute InfoBuf65;
  OnlineSampleView: TStr25 absolute OnlineSample;
  ModeBuf16View: TStr30 absolute ModeBuf16;
  SetuBuf10View: TStr4 absolute SetuBuf10;
  SetuBuf11View: TStr4 absolute SetuBuf11;
  SetuBuf14View: TStr46 absolute SetuBuf14;
  SetuFlag28View: TStr46 absolute SetuFlag28;
  SetuFlag29View: TStr46 absolute SetuFlag29;
  SetuBuf17View: TStr46 absolute SetuBuf17;
  InfoBuf64View: TStr46 absolute InfoBuf64;
  DialBuf34View: TStr46 absolute DialBuf34;
  DialBuf35View: TStr46 absolute DialBuf35;
  SetuBuf18View: TStr46 absolute SetuBuf18;
  SetuBuf19View: TStr46 absolute SetuBuf19;
  SetuBuf20View: TStr46 absolute SetuBuf20;
  SetuBuf21View: TStr46 absolute SetuBuf21;
  InfoFlag71View: TStr46 absolute InfoFlag71;
  SetuBuf22View: TStr46 absolute SetuBuf22;
  HelpFlag4View: TStr46 absolute HelpFlag4;
  SetuBuf23View: TStr46 absolute SetuBuf23;
  SetuBuf24View: TStr46 absolute SetuBuf24;
  DialFlag22Text: string absolute DialFlag22;
  InfoFlag29Text: string absolute InfoFlag29;
  UIFlag31Text: string absolute UIFlag31;
  InfoFlag30Text: string absolute InfoFlag30;
  UIBuf8Text: string absolute UIBuf8;
  SetuFlag29Text: string absolute SetuFlag29;
  SetuBuf17Text: string absolute SetuBuf17;
  InfoBuf64Text: string absolute InfoBuf64;
  DialBuf34Text: string absolute DialBuf34;
  DialBuf35Text: string absolute DialBuf35;
  SetuBuf18Text: string absolute SetuBuf18;
  SetuBuf19Text: string absolute SetuBuf19;
  SetuBuf20Text: string absolute SetuBuf20;
  SetuBuf21Text: string absolute SetuBuf21;
  InfoFlag71Text: string absolute InfoFlag71;
  SetuBuf22Text: string absolute SetuBuf22;
  HelpFlag4Text: string absolute HelpFlag4;
  SetuBuf23Text: string absolute SetuBuf23;
  SetuBuf24Text: string absolute SetuBuf24;
  InfoBuf65Text: string absolute InfoBuf65;
  SetuBuf25Text: string absolute SetuBuf25;
  SetuBuf26Text: string absolute SetuBuf26;
  SetuBuf27Text: string absolute SetuBuf27;
  SetuBuf28Text: string absolute SetuBuf28;
  SetuBuf29Text: string absolute SetuBuf29;
  SetuBuf28View: TStr8 absolute SetuBuf28;
  UserBuf32Text: string absolute UserBuf32;
  FileFlag15Text: string absolute FileFlag15;
  ProgBuf2Text: string absolute ProgBuf2;
  DialBuf39File: text absolute DialBuf39;
  SetuNum5Word: word absolute SetuNum5;
  SwapFlagsWord: word absolute SwapFlags;
  ConfNum5Word: word absolute ConfNum5;
  SetuNum6Word: word absolute SetuNum6;
  SetuNum7Word: word absolute SetuNum7;
  SetuNum8Word: word absolute SetuNum8;
  SetuNum9Word: word absolute SetuNum9;
  SetuNum10Word: word absolute SetuNum10;
  ConfNum7Word: word absolute ConfNum7;
  UILong4Word: word absolute UILong4;
  ConfBuf11View: TByteArray43 absolute ConfBuf11;
{$F+}
procedure RunSetupGen7; forward;
{ Run setup gen. }
procedure RunSetupGen7;
var Idx: integer;
  { Colors settings and help. }
  procedure ShowSetupGenMenu;
  begin
    OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 23, ConfFlag33Value, ConfFlag35Value, 3, 0,
  ConfFlag34Value, ' Colors ');
    MainFlag18Value := ConfFlag35Value;
    WriteAt(2, 1, 'Choose palette');
    WriteAt(2, 2, 'Information');
    WriteAt(2, 3, 'Information Bold');
    WriteAt(2, 4, 'Terminal');
    WriteAt(2, 5, 'Status line');
    WriteAt(2, 6, 'Status line high');
    WriteAt(2, 7, 'Menus');
    WriteAt(2, 8, 'Menu line');
    WriteAt(2, 9, 'Menu head');
    WriteAt(2, 10, 'Menu text');
    WriteAt(2, 11, 'Menu text high');
    WriteAt(2, 12, 'Menu text bold');
    WriteAt(2, 13, 'Edit');
    WriteAt(2, 14, 'Menu bar');
    WriteAt(2, 15, 'Phonebook top/bottom');
    WriteAt(2, 16, 'Phonebook text');
    WriteAt(2, 17, 'Phone bar');
    WriteAt(2, 18, 'Help/sysinfo menu');
    WriteAt(2, 19, 'Help/sysinfo menu high');
    WriteAt(2, 20, 'Chat remote');
    WriteAt(2, 21, 'Chat local');
    WriteAt(31, 2, 'ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»');
    WriteAt(31, 3, 'Terminating call');
    WriteAt(31, 4, 'Now i am writing on the terminal screen');
    WriteAt(31, 5, ' Alt-Z for Help        ³ COM1:  2400ú8N1 FDX ³');
    WriteAt(31, 6, 'DSRDTR CD rdsd ctsrtsri³ COM1:  2400ú8N1 FDX ³');
    WriteAt(31, 7, 'ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿');
    WriteAt(31, 8, 'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ');
    WriteAt(31, 9, ' Select color ');
    WriteAt(31, 10, 'Screen and colors');
    WriteAt(31, 11, 'Direct writes');
    WriteAt(31, 12, 'Filenames and paths');
    WriteAt(31, 13, 'Bo Bendtsen');
    WriteAt(31, 14, 'Screen and colors');
    WriteAt(31, 15, 'Name');
    WriteAt(31, 16, 'DAN BBS line 1');
    WriteAt(31, 17, 'DAN BBS line 1');
    WriteAt(31, 18, 'Send files...PgUp');
    WriteAt(31, 19, 'Send files...PgUp');
    WriteAt(31, 20, 'How are you today');
    WriteAt(31, 21, 'I am fine, thanks');
    for ConfNum7Index := 2 to 21 do
      WriteAt(26, ConfNum7Value, '-=>');
    repeat
      ColourRect(31, 2, 46, 2, HelpFlag2Value);
      ColourRect(31, 3, 46, 3, HelpFlag3Value);
      ColourRect(31, 4, 73, 4, MainFlag8Value);
      ColourRect(31, 5, 73, 5, MainFlag9Value);
      ColourRect(41, 6, 44, 6, InfoFlag9Value);
      ColourRect(31, 7, 52, 7, ConfFlag33Value);
      ColourRect(31, 8, 58, 8, InfoFlag10Value);
      ColourRect(31, 9, 44, 9, ConfFlag34Value);
      ColourRect(31, 10, 47, 10, ConfFlag35Value);
      ColourRect(31, 11, 43, 11, ConfFlag36Value);
      ColourRect(31, 12, 49, 12, ConfFlag35Value);
      PutCellAttr(31, 12, ConfFlag37Value);
      ColourRect(31, 13, 43, 13, ConfFlag38Value);
      ColourRect(31, 14, 47, 14, ConfFlag39Value);
      ColourRect(31, 15, 44, 15, InfoFlag11Value);
      ColourRect(31, 16, 44, 16, InfoFlag12Value);
      ColourRect(31, 17, 44, 17, InfoFlag13Value);
      ColourRect(31, 18, 47, 19, DialFlag19Value);
      ColourRect(44, 19, 47, 19, InfoFlag14Value);
      ColourRect(31, 20, 48, 20, UIFlag30Value);
      ColourRect(31, 21, 48, 21, InfoFlag15Value);
      SetHelpTopic('SCRCOLOR.HLP', '^hColors^n');                       { Select help for this screen. }
      HelpBuf4Ptr := @ShowContextHelp;
      FormatHelpListFiles(2);
      LastKeyIndex := PickItem(1, 21, InfoFlag130Value, ConfFlag39Value, 1, 24, 1);
      if (LastKeyIndex=13) then
      begin
        SetuFlag30Value := 0;
        Idx := 27;
        case InfoFlag130Value of
          1:
          begin
            OpenWindow((CentreColValue - 37), 2, (CentreColValue - 7), 12, ConfFlag33Value, ConfFlag35Value, 3, 0,
  ConfFlag34Value, ' Choose color palette ');
            MainFlag18Value := ConfFlag35Value;
            for ConfFlag48Value := 1 to 6 do
              WriteAt(2, ConfFlag48Value, 'Color '+LongStr(ConfFlag48Value));
            WriteAt(2, 7, 'LCD/composite/black & white');
            WriteAt(2, 8, 'Monochrome');
            WriteAt(2, 9, 'Flashy');
            SetHelpTopic('SCRCOLOR.HLP', '^hPalette^n');
            HelpBuf4Ptr := @ShowContextHelp;
            FormatHelpListFiles(3);
            LastKeyIndex := PickItem(1, 9, InfoFlag131Value, ConfFlag39Value, 1, 0, 1);
            if (LastKeyIndex=13) then
              DispatchInfoText(InfoFlag131Value);
            CloseWindow;
            if (LastKeyIndex=27) then
              LastKeyIndex := 0
            else
              LastKeyIndex := 27;
            FormatHelpListFiles(2);
          end;
          2:
            ConfNum8Index := RunWindows6((CentreColValue + 15), 4, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  HelpFlag2Value);
          3:
            ConfNum8Index := RunWindows6((CentreColValue + 15), 4, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  HelpFlag3Value);
          4:
            ConfNum8Index := RunWindows6((CentreColValue + 15), 4, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  MainFlag8Value);
          5:
            ConfNum8Index := RunWindows6((CentreColValue + 15), 4, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  MainFlag9Value);
          6:
            ConfNum8Index := RunWindows6((CentreColValue + 15), 4, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  InfoFlag9Value);
          7:
            ConfNum8Index := RunWindows6((CentreColValue + 15), 4, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  ConfFlag33Value);
          8:
            ConfNum8Index := RunWindows6((CentreColValue + 15), 4, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  InfoFlag10Value);
          9:
            ConfNum8Index := RunWindows6((CentreColValue + 15), 4, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  ConfFlag34Value);
          10:
            ConfNum8Index := RunWindows6((CentreColValue + 15), 4, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  ConfFlag35Value);
          11:
            ConfNum8Index := RunWindows6((CentreColValue + 15), 4, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  ConfFlag36Value);
          12:
            ConfNum8Index := RunWindows6((CentreColValue + 15), 4, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  ConfFlag37Value);
          13:
            ConfNum8Index := RunWindows6((CentreColValue + 15), 4, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  ConfFlag38Value);
          14:
          begin
            ConfNum8Index := RunWindows6((CentreColValue + 15), 4, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  ConfFlag39Value);
            SetuFlag2Value := ConfFlag39Value;
          end;
          15:
            ConfNum8Index := RunWindows6((CentreColValue + 15), 4, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  InfoFlag11Value);
          16:
            ConfNum8Index := RunWindows6((CentreColValue + 15), 4, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  InfoFlag12Value);
          17:
            ConfNum8Index := RunWindows6((CentreColValue + 15), 4, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  InfoFlag13Value);
          18:
            ConfNum8Index := RunWindows6((CentreColValue + 15), 4, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  DialFlag19Value);
          19:
            ConfNum8Index := RunWindows6((CentreColValue + 15), 4, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  InfoFlag14Value);
          20:
            ConfNum8Index := RunWindows6((CentreColValue + 15), 4, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  UIFlag30Value);
          21:
            ConfNum8Index := RunWindows6((CentreColValue + 15), 4, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  InfoFlag15Value);
        end;
      end;
    until (LastKeyIndex=27);
    CloseWindow;
    SetuBuf10View := '^'+LongStr(InfoFlag9Value);
    SetuBuf11View := '^'+LongStr(MainFlag9Value);
    SetuFlag5Value := ConfFlag35Value;
    SetuFlag6Value := ConfFlag36Value;
    SetuFlag7Value := ConfFlag37Value;
    SetuFlag8Value := ConfFlag33Value;
    SetuFlag9Value := ConfFlag34Value;
    SetuNum3Value := ConfFlag39Value;
  end;
  { Run setup gen. }
  procedure RunSetupGen2;
    { Run setup gen. }
    procedure RunSetupGen;
    var Temp2: TVariantFieldRec;
      Val4: byte;
      { Start the directory search. }
      function SetupGenFindFile: byte;
      begin
        SetupGenFindFile := 0;
        findfirst(InfoFlag71Text+'SCANMODE.EXE', 32, SearchRec(ConfBuf11View));
        if (DosStatus<>0) then
          ShowErrorMessage('Need '+InfoFlag71Text+'SCANMODE.EXE', 1)
        else
        begin
          assign(DialBuf39File, 'RUNSCAN.BAT');
          rewrite(DialBuf39File);
          writeln(DialBuf39File, 'SET MODEINFO='+ProgBuf2Text);
          writeln(DialBuf39File, InfoFlag71Text+'SCANMODE');
          writeln(DialBuf39File, 'SET MODEINFO=');
          close(DialBuf39File);
          if (ioresult<>0) then
            ShowTermUtilTransfer(3)
          else
            SetupGenFindFile := byte(RunExternalProgram('', getenv('COMSPEC')+'/E:1024 /C RUNSCAN.BAT', 1, 1, 1));
          erase(DialBuf39View);
          UINum17Index := ioresult;
        end;
      end;
      { Window for Screen and colors. }
      procedure SetupGenReadBlockFile(SC: TStr40; SA: byte; Val5: byte);
      var Val6: byte;
      begin
        OpenWindow(52, 2, 70, (Val4 + 3), ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value, SC);
        for ConfNum7Word := 1 to Val4 do
          WriteAt(2, ConfNum7Value, 'Mode '+HexOctet(Temp2.Buf3[ConfNum7Index].f)+' '+NumberField(
  Temp2.Buf4[ConfNum7Index].f, 4)+'x'+
  LongStr(Temp2.Buf5[ConfNum7Index].f));
        Val6 := 1;
        LastKeyIndex := PickItem(1, Val4, Val6, ConfFlag39Value, 1, 0, 0);
        if (LastKeyIndex=13) then
        begin
          SetuFlag15Buffer2[SA] := 'VGA '+NumberField(Temp2.Buf4[Val6].f, 4)+'x'+LongStr(Temp2.Buf5[Val6].f);
          DialFlag16Buffer[Val5] := Temp2.Buf3[Val6].f;
          DialFlag16Buffer[(Val5 + 1)] := 0;
          DialFlag16Buffer[(Val5 + 2)] := 0;
          DialFlag16Buffer[(Val5 + 3)] := 0;
        end;
        CloseWindow;
      end;
    begin
      if (not ((UINum14View<=0) or (ConfirmChoice('DANGER, running under multitasker, try anyway ?', 0, 0)<>0))) then
  exit;
      findfirst('MODEINFO.DAT', 32, SearchRec(ConfBuf11View));
      if ((DosStatus<>0) or (HelpLong2Count<=1)) then
        SetupGenFindFile
      else
      begin
        if (ConfirmChoice('MODEINFO.DAT allready found, run SCANMODE again ?', 0, 0)<>0) then
          SetupGenFindFile;
      end;
      findfirst('MODEINFO.DAT', 32, SearchRec(ConfBuf11View));          { Start the directory search. }
      if ((DosStatus<>0) or (HelpLong2Count<=1)) then
        ShowErrorMessage('No MODEINFO.DAT file', 1)
      else
      begin
        assign(ConfBuf10View, 'MODEINFO.DAT');
        reset(ConfBuf10View, 1);
        seek(ConfBuf10View, 1);
        Val4 := 1;
        fillchar(Temp2.Temp, 120, 0);
        Temp2.Val := 3;
        Temp2.Val2 := 80;
        Temp2.Val3 := 25;
        while ((not eof(ConfBuf10View)) and (Val4<20)) do
        begin
          inc(Val4);
          blockread(ConfBuf10View, Temp2.Buf3[Val4].f, 6);
        end;
        close(ConfBuf10View);
        SetupGenReadBlockFile(' Start ', 1, 1);
        SetupGenReadBlockFile(' Other ', 2, 5);
        SetupGenReadBlockFile(' Exit ', 3, 9);
        for ConfNum8Index := 0 to 2 do
        begin
          WriteColourAt(23, (ConfNum8Index + 12), ConfFlag36Value, PadRight(PString(@SetuFlag15Buffer[(ConfNum8Index +
  1)].f)^, 20));
          for ConfNum7Index := 1 to 4 do
          begin
            if (DialFlag16Buffer[((ConfNum8Index*4) + ConfNum7Index)]<>0) then
              WriteAt(((ConfNum7Index * 5) + 52), (ConfNum8Index + 12), HexWord(DialFlag16Buffer[((ConfNum8Index*4) +
  ConfNum7Index)]));
          end;
        end;
      end;
    end;
  begin
    OpenWindow((CentreColValue - 38), 4, (CentreColValue + 39), 22, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Screen and colors ');
    MainFlag18Value := ConfFlag33Value;
    ProcessWindows(21, 1, 21, 17, 179);
    WriteAt(21, 0, ConfFlag3Ch);
    WriteAt(21, 18, ConfFlag4Ch);
    MainFlag18Value := ConfFlag35Value;
    WriteAt(2, 1, 'Colors');
    WriteAt(2, 2, 'Auto palette');
    WriteAt(23, 2, 'Color     Mono');
    WriteAt(2, 3, 'Windows sound');
    WriteAt(2, 4, 'Exploding windows');
    WriteAt(2, 5, 'Direct writes');
    WriteAt(2, 6, 'Snow checking');
    WriteAt(2, 7, 'Screen blanker');
    WriteAt(2, 8, 'Show snakes');
    WriteAt(2, 9, 'VGA Fadeout');
    WriteAt(2, 10, 'Center screen');
    WriteAt(2, 11, 'Screen size');
    WriteAt(58, 11, 'Ax   Bx   Cx   Dx');
    WriteAt(2, 12, 'ÃÄStart mode');
    WriteAt(2, 13, 'ÃÄOther mode');
    WriteAt(2, 14, 'ÀÄExit  mode');
    WriteAt(2, 15, 'Big phonebook');
    WriteAt(2, 16, 'Force CP-850');
    WriteAt(2, 17, 'Find textmodes');
    for ConfNum7Index := 0 to 2 do
      WriteAt(23, (ConfNum7Index + 12), '                       Registers:');
    MainFlag18Value := ConfFlag36Value;
    WriteAt(30, 2, LongStr(SetuFlag11Value));
    WriteAt(39, 2, LongStr(SetuFlag10Value));
    WriteAt(23, 3, OnOff(SetuFlag12Value));
    WriteAt(23, 4, OnOff(SetuFlag13Value));
    WriteAt(23, 5, PString(@MenuChoicesBuffer[InfoFlag7Value].f)^);
    WriteAt(23, 6, OnOff(InfoFlag8Value));
    WriteAt(23, 7, LongStr(SetuNum5Word));
    WriteAt(23, 8, OnOff(UIFlag29Value));
    WriteAt(23, 9, OnOff(SetuFlag14Value));
    WriteAt(23, 10, OnOff(DialFlag16Value));
    WriteAt(23, 11, PString(@RowChoicesBuffer[DialFlag17Value].f)^);
    for ConfNum8Index := 0 to 2 do
    begin
      WriteAt(23, (ConfNum8Index + 12), PString(@SetuFlag15Buffer[(ConfNum8Index + 1)].f)^);
      for ConfNum7Index := 1 to 4 do
      begin
        if (DialFlag16Buffer[((ConfNum8Index*4) + ConfNum7Index)]<>0) then
          WriteAt(((ConfNum7Index * 5) + 52), (ConfNum8Index + 12), HexWord(DialFlag16Buffer[((ConfNum8Index*4) +
  ConfNum7Index)]));
      end;
    end;
    WriteAt(23, 15, OnOff(ConfFlag32Value));
    WriteAt(23, 16, OnOff(StarFlag15Value));
    repeat
      SetHelpTopic('SCRCOLOR.HLP', '');                                 { Select help for this screen. }
      HelpBuf4Ptr := @ShowContextHelp;
      FormatHelpListFiles(1);
      LastKeyIndex := PickItem(1, 17, InfoFlag129Value, ConfFlag39Value, 1, 20, 1);
      if (LastKeyIndex=13) then
      begin
        case InfoFlag129Value of
          1:
            ShowSetupGenMenu;
          2:
          begin
            InfoFlag169Value := WinPFlag6Value;
            WinPFlag6Value := 0;
            ConfNum8Index := DrawWinPick3(30, 2, ConfFlag36Value, ConfFlag38Value, 1, 8, SetuFlag11Value);
            if (ConfNum8Index=13) then
              ConfNum8Index := DrawWinPick3(39, 2, ConfFlag36Value, ConfFlag38Value, 1, 8, SetuFlag10Value);
            WinPFlag6Value := InfoFlag169Value;
          end;
          3:
          begin
            if (InfoFlag6Value<>0) then
              ShowDialogsConfiguration
            else
            begin
              ToggleOnOff(23, 3, SetuFlag12Value);
              DialFlag13Value := SetuFlag12Value;
            end;
          end;
          4:
          begin
            ToggleOnOff(23, 4, SetuFlag13Value);
            DialFlag14Value := SetuFlag13Value;
          end;
          5:
          begin
            inc(InfoFlag7Value);
            if (InfoFlag7Value>2) then
              InfoFlag7Value := 0;
            WriteAt(23, 5, PString(@MenuChoicesBuffer[InfoFlag7Value].f)^);
            InfoFlag171Value := 0;
            SetuFlag31Value := 0;
            if (InfoFlag7Value=0) then
            begin
              InfoFlag171Value := 1;
              SetuFlag31Value := 1;
            end
            else
            begin
              if (InfoFlag7Value=1) then
                InfoFlag171Value := 1;
            end;
          end;
          6:
          begin
            InfoFlag169Value := 1;
            if ((InfoFlag8Value=0) and (UINum14Value=2)) then
              InfoFlag169Value := ConfirmChoice('Not advised under OS/2, use anyway', 0, 0);
            if (InfoFlag169Value<>0) then
              ToggleOnOff(23, 6, InfoFlag8Value);
            SetuFlag32Value := InfoFlag8Value;
          end;
          7:
            ConfNum8Index := DrawWinPick4(23, 7, ConfFlag36Value, ConfFlag38Value, 5, (-1), SetuNum5Value);
          8:
            ToggleOnOff(23, 8, UIFlag29Value);
          9:
            ToggleOnOff(23, 9, SetuFlag14Value);
          10:
          begin
            ToggleOnOff(23, 10, DialFlag16Value);
            SetDialogs2;
          end;
          11:
          begin
            inc(DialFlag17Value);
            if (DialFlag17Value>3) then
              DialFlag17Value := 0;
            WriteAt(23, 11, PString(@RowChoicesBuffer[DialFlag17Value].f)^);
          end;
          12..14:
          begin
            GetTermUtil(23, InfoFlag129Value, 20, SetuFlag15Buffer2[(InfoFlag129Value - 11)]);
            if (LastKeyIndex=13) then
            begin
              HelpFlagValue := 1;
              WinPFlag6Value := 0;
              LastKeyIndex := 0;
              for ConfNum7Index := 1 to 4 do
              begin
                if (LastKeyIndex=13) then
                begin
                  UILong4Index := (((InfoFlag129Value - 12)*4) + ConfNum7Index);
                  FileFlag15Text := HexWord(DialFlag16Buffer[UILong4Index]);
                  LastKeyIndex := RunWinPick4(((ConfNum7Index * 5) + 52), InfoFlag129Value, ConfFlag36Value,
  ConfFlag38Value, 4, FileFlag15Text, ProtocolCharsView);
                  DialFlag16Buffer[UILong4Index] := HexToLong(FileFlag15Text);
                  if (DialFlag16Buffer[UILong4Index]=0) then
                    WriteAt(((ConfNum7Index * 5) + 52), InfoFlag129Value, '    ')
                  else
                    WriteAt(((ConfNum7Index * 5) + 52), InfoFlag129Value, HexWord(DialFlag16Buffer[UILong4Index]));
                  HelpFlagValue := 0;
                end;
              end;
            end;
            LastKeyIndex := 0;
          end;
          15:
            ToggleOnOff(23, 15, ConfFlag32Value);
          16:
          begin
            ToggleOnOff(23, 16, StarFlag15Value);
            if (StarFlag15Value<>0) then
              DispatchWindows2(850)
            else
              DispatchWindows2(865);
          end;
          17:
            RunSetupGen;
        end;
        LastKeyIndex := 0;
      end;
    until ((LastKeyIndex=27) or (SetuFlag30Value=0));
    LastKeyIndex := 0;
    CloseWindow;
  end;
  { Run setup gen. }
  procedure RunSetupGen3;
    { Filefinder/Scan drives settings and help. }
    procedure SetupGenFreeBufferTime(var Temp3);
    begin
      OpenWindow((CentreColValue + 5), 1, (CentreColValue + 16), 26, ConfFlag33Value, ConfFlag35Value, 3, 0,
  ConfFlag34Value, ' Drives ');
      MainFlag18Value := ConfFlag35Value;
      for ConfNum7Index := 3 to 26 do
        WriteAt(3, (ConfNum7Index - 2), chr((ConfNum7Index + 64))+':');
      ConfFlag48Value := 1;
      repeat
        MainFlag18Value := ConfFlag35Value;
        for HostNum2Count := 3 to 26 do
        begin
          PhonLong17Count := (longint(1) shl HostNum2Count);
          if ((longint(Temp3) and PhonLong17Count)=0) then
            WriteAt(8, (HostNum2Count - 2), ' ')
          else
            WriteAt(8, (HostNum2Count - 2), 'þ');
        end;
        ConfFlag2Value := 1;
        ConfNum2Index := 32;
        SetHelpTopic('GENERALM.HLP', '^hFilefinder/Scan drives^n');
        HelpBuf4Ptr := @ShowContextHelp;
        LastKeyIndex := PickItem(1, 24, ConfFlag48Value, ConfFlag39Value, 2, 5, 0);
        HostNum2Count := ConfFlag48Value;
        PhonLong17Count := (longint(1) shl (HostNum2Count + 2));
        if ((LastKeyIndex=13) or (LastKeyIndex=32)) then
          longint(Temp3) := (longint(Temp3) xor PhonLong17Count);
      until (LastKeyIndex=27);
      CloseWindow;
      FormatHelpListFiles(8);
    end;
  begin
    OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 23, ConfFlag33Value, ConfFlag35Value, 3, 0,
  ConfFlag34Value, ' General options 1 ');
    MainFlag18Value := ConfFlag33Value;
    for ConfNum7Index := 1 to 21 do
      WriteAt(23, ConfNum7Value, '³');
    WriteAt(23, 0, ConfFlag3Ch);
    WriteAt(23, 22, ConfFlag4Ch);
    MainFlag18Value := ConfFlag35Value;
    WriteAt(2, 1, 'Swap method');
    WriteAt(2, 2, 'Swap when shelling');
    WriteAt(2, 3, 'Warning days');
    WriteAt(2, 4, 'ScrollBack buffer kb');
    WriteAt(2, 5, 'Time format');
    WriteAt(2, 6, 'Country code');
    WriteAt(2, 7, 'Pause time');
    WriteAt(2, 8, 'Pause char');
    WriteAt(2, 9, 'Tag char');
    WriteAt(2, 10, 'Edit background');
    WriteAt(2, 11, 'Online warn minutes');
    WriteAt(2, 12, 'Information time');
    WriteAt(2, 13, 'Max log size kb');
    WriteAt(2, 14, 'Inactivity seconds');
    WriteAt(2, 15, 'Audio control');
    WriteAt(2, 16, 'Auto password');
    WriteAt(2, 17, 'Separators');
    WriteAt(2, 18, 'Filefinder drives');
    WriteAt(2, 19, 'Scan drives');
    WriteAt(2, 20, 'Release buffer');
    WriteAt(2, 21, 'Menu background');
    WriteAt(25, 17, 'Thousand    Decimal    Date    Time    Lines');
    MainFlag18Value := ConfFlag36Value;
    WriteAt(25, 1, PString(@SwapChoicesBuffer[MainFlag11Value].f)^);
    WriteAt(25, 2, OnOff(SwapModeValue));
    WriteAt(25, 3, LongStr(SwapFlagsWord));
    WriteAt(25, 4, LongStr((ConfNum5Word div 500)));
    if (InfoFlag25Value<>0) then
      WriteAt(25, 5, '24-hour')
    else
      WriteAt(25, 5, '12-hour');
    WriteAt(25, 6, LongStr(SetuNum10Word));
    WriteAt(30, 6, PadRight(GetCountry5(SetuNum10Index), 30));
    WriteAt(25, 7, LongStr(InfoFlag26Value));
    WriteAt(25, 8, SetuFlag16Ch);
    WriteAt(25, 9, SetuFlag17Ch);
    WriteAt(25, 10, SetuFlag18Ch);
    WriteAt(25, 11, LongStr(InfoFlag27Value));
    WriteAt(25, 12, LongStr(InfoFlag28Value));
    WriteAt(25, 13, LongStr(SetuNum6Word));
    WriteAt(25, 14, LongStr(SetuNum7Word));
    WriteAt(25, 15, ZeroPad((SetuNum8Word div 60), 2)+':'+ZeroPad((SetuNum8Word mod 60), 2)+' - '+ZeroPad((SetuNum9Word
  div 60), 2)+
  ':'+ZeroPad((SetuNum9Word mod 60), 2));
    WriteAt(25, 16, LongStr(DialFlag21Value));
    WriteAt(34, 17, InfoFlag30Text);
    WriteAt(45, 17, UIFlag31Text);
    WriteAt(53, 17, DialFlag22Text);
    WriteAt(61, 17, InfoFlag29Text);
    WriteAt(70, 17, SetuFlag23Ch);
    WriteAt(25, 20, YesNo(MainFlag12Value));
    WriteAt(25, 21, SetuFlag24Ch);
    FormatHelpListFiles(8);
    repeat
      SetHelpTopic('GENERALM.HLP', '^hGeneral options 1^n');            { Select help for this screen. }
      HelpBuf4Ptr := @ShowContextHelp;
      LastKeyIndex := PickItem(1, 21, InfoFlag136Value, ConfFlag39Value, 1, 22, 1);
      if (LastKeyIndex=13) then
      begin
        case InfoFlag136Value of
          1:
          begin
            OpenWindow((CentreColValue - 13), 7, (CentreColValue + 11), 14, ConfFlag33Value, ConfFlag35Value, 1, 2,
  ConfFlag34Value, ' Select swap method ');
            MainFlag18Value := ConfFlag35Value;
            for ConfNum7Index := 0 to 5 do
              WriteAt(2, (ConfNum7Index + 1), PString(@SwapChoicesBuffer[ConfNum7Index].f)^);
            FormatHelpListFiles(9);
            repeat
              ConfFlag48Value := (MainFlag11Value + 1);
              SetHelpTopic('GENERALM.HLP', '^hSwap method^n');
              HelpBuf4Ptr := @ShowContextHelp;
              LastKeyIndex := PickItem(1, 6, ConfFlag48Value, ConfFlag39Value, 1, 0, 1);
              if ((LastKeyIndex=13) or (LastKeyIndex=32)) then
                MainFlag11Value := (ConfFlag48Value - 1);
            until ((LastKeyIndex=27) or ((LastKeyIndex=13) or (LastKeyIndex=32)));
            CloseWindow;
            WriteColourAt(25, 1, ConfFlag36Value, PadRight(PString(@SwapChoicesBuffer[MainFlag11Value].f)^, 12));
            FormatHelpListFiles(8);
            LastKeyIndex := 0;
          end;
          2:
            ToggleOnOff(25, 2, SwapModeValue);
          3:
            ConfNum8Index := DrawWinPick4(25, 3, ConfFlag36Value, ConfFlag38Value, 4, 1095, SwapFlagsValue);
          4:
          begin
            UILong4Word := (ConfNum5Word div 500);
            ConfNum8Index := DrawWinPick4(25, 4, ConfFlag36Value, ConfFlag38Value, 3, 128, UILong4Value);
            if (UILong4Word<10) then
              UILong4Index := 10
            else
            begin
              if (UILong4Word>128) then
                UILong4Index := 128;
            end;
            if ((UILong4Index * 500)<>ConfNum5Index) then
            begin
              if (((UILong4Word * 500)>ConfNum5Word) and (((UILong4Word * 500) - ConfNum5Word)>(maxavail + 10000))) then
                ShowErrorMessage('Not enough memory', 1)
              else
              begin
                freemem(ShellEntryPtr, ConfNum5Index);                  { Return the work area to the heap. }
                freemem(ShellExitPtr, ConfNum5Index);
                ConfNum5Index := (UILong4Index * 500);
                ConfigAllocBufferMemory;
              end;
            end;
            FormatHelpListFiles(8);
            WriteColourAt(25, 4, ConfFlag36Value, LongStr((ConfNum5Word div 500))+' ');
          end;
          5:
          begin
            ToggleOnOff(25, 5, InfoFlag25Value);
            if (InfoFlag25Value<>0) then
              WriteAt(25, 5, '24-hour')
            else
              WriteAt(25, 5, '12-hour');
            SetuNum4Value := InfoFlag25Value;
          end;
          6:
          begin
            ShowDialogs3(1);
            UILong4Index := SetuNum10Index;
            ConfNum8Index := DrawWinPick4(25, 6, ConfFlag36Value, ConfFlag38Value, 3, 999, SetuNum10Value);
            WriteAt(30, 6, PadRight(GetCountry5(SetuNum10Index), 30));
            if ((UILong4Index<>SetuNum10Index) and (ConfirmChoice('Install international prefix and phoneconvert', 0,
  1)<>0)) then
            begin
              InfoBuf198View := LongStr(SetuNum10Word)+'-';
              ModeBuf16View := 'ATDT '+GetCountry6(SetuNum10Index);
            end;
            FormatHelpListFiles(8);
          end;
          7:
          begin
            UILong4Index := InfoFlag26Value;
            ConfNum8Index := DrawWinPick3(25, 7, ConfFlag36Value, ConfFlag38Value, 3, 255, InfoFlag26Value);
            if (InfoFlag26Value<5) then
              InfoFlag26Value := 5;
            WriteColourAt(25, 7, ConfFlag36Value, LongStr(InfoFlag26Value));
          end;
          8:
          begin
            ConfNum8Index := ShowWindows(40, 2, ConfFlag39Value, ConfFlag33Value, ConfFlag36Value, ConfFlag34Value,
  SetuFlag16Value, 0);
            WriteColourAt(25, 8, ConfFlag36Value, SetuFlag16Ch);
          end;
          9:
          begin
            ConfNum8Index := ShowWindows(40, 2, ConfFlag39Value, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  SetuFlag17Value, 0);
            WriteColourAt(25, 9, ConfFlag36Value, SetuFlag17Ch);
          end;
          10:
          begin
            ConfNum8Index := ShowWindows(40, 2, ConfFlag39Value, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  SetuFlag18Value, 0);
            WriteColourAt(25, 10, ConfFlag36Value, SetuFlag18Ch);
            WinPFlagValue := SetuFlag18Value;
          end;
          11:
            ConfNum8Index := DrawWinPick3(25, 11, ConfFlag36Value, ConfFlag38Value, 3, 255, InfoFlag27Value);
          12:
            ConfNum8Index := DrawWinPick3(25, 12, ConfFlag36Value, ConfFlag38Value, 3, 100, InfoFlag28Value);
          13:
            ConfNum8Index := DrawWinPick4(25, 13, ConfFlag36Value, ConfFlag38Value, 4, 1024, SetuNum6Value);
          14:
            ConfNum8Index := DrawWinPick4(25, 14, ConfFlag36Value, ConfFlag38Value, 5, (-1), SetuNum7Value);
          15:
          begin
            if (InfoFlag6Value<>0) then
              ShowDialogsConfiguration
            else
            begin
              FileFlag15Text := ZeroPad((SetuNum8Word div 60), 2)+':'+ZeroPad((SetuNum8Word mod 60), 2);
              ConfNum8Index := RunWinPick4(25, 15, ConfFlag36Value, ConfFlag38Value, 5, FileFlag15Text, (ConfigCharsView+
  [58]));
              TermUtilCopyText(FileFlag15Text, SetuNum8Value);
              WriteColourAt(25, 15, ConfFlag36Value, ZeroPad((SetuNum8Word div 60), 2)+':'+ZeroPad((SetuNum8Word mod 60),
  2));
              FileFlag15Text := ZeroPad((SetuNum9Word div 60), 2)+':'+ZeroPad((SetuNum9Word mod 60), 2);
              ConfNum8Index := RunWinPick4(33, 15, ConfFlag36Value, ConfFlag38Value, 5, FileFlag15Text, (ConfigCharsView+
  [58]));
              TermUtilCopyText(FileFlag15Text, SetuNum9Value);
              WriteColourAt(33, 15, ConfFlag36Value, ZeroPad((SetuNum9Word div 60), 2)+':'+ZeroPad((SetuNum9Word mod 60),
  2));
            end;
          end;
          16:
            ConfNum8Index := DrawWinPick3(25, 16, ConfFlag36Value, ConfFlag38Value, 2, 24, DialFlag21Value);
          17:
          begin
            ConfNum8Index := GetWinPick9(34, 17, ConfFlag36Value, ConfFlag38Value, SetuFlag22Value);
            StrUNumView := InfoFlag30Text;
            if (ConfNum8Index=13) then
              ConfNum8Index := GetWinPick9(45, 17, ConfFlag36Value, ConfFlag38Value, SetuFlag21Value);
            StrUFlagView := UIFlag31Text;
            if (ConfNum8Index=13) then
              ConfNum8Index := GetWinPick9(53, 17, ConfFlag36Value, ConfFlag38Value, SetuFlag19Value);
            MenuNumView := DialFlag22Text;
            if (ConfNum8Index=13) then
              ConfNum8Index := GetWinPick9(61, 17, ConfFlag36Value, ConfFlag38Value, SetuFlag20Value);
            MenuNum2View := InfoFlag29Text;
            if (ConfNum8Index=13) then
              ConfNum8Index := ShowWindows(40, 2, ConfFlag39Value, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  SetuFlag23Value, 0);
            WriteColourAt(70, 17, ConfFlag36Value, SetuFlag23Ch);
            FormatHelpListFiles(8);
          end;
          18:
            SetupGenFreeBufferTime(UILong3Value);
          19:
            SetupGenFreeBufferTime(InfoLong5Value);
          20:
            ToggleYesNo(25, 20, MainFlag12Value);
          21:
          begin
            ConfNum8Index := ShowWindows(40, 2, ConfFlag39Value, ConfFlag33Value, ConfFlag35Value, ConfFlag34Value,
  SetuFlag24Value, 0);
            WriteColourAt(25, 21, ConfFlag36Value, SetuFlag24Ch);
          end;
        end;
        LastKeyIndex := 0;
      end;
    until (LastKeyIndex=27);
    CloseWindow;
  end;
  { General options 2 settings and help. }
  procedure ShowSetupGenStatus;
  begin
    OpenWindow((CentreColValue - 37), 10, (CentreColValue + 37), 15, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' General options 2 ');
    MainFlag18Value := ConfFlag33Value;
    for ConfNum7Index := 1 to 4 do
      WriteAt(23, ConfNum7Value, '³');
    WriteAt(23, 0, ConfFlag3Ch);
    WriteAt(23, 5, ConfFlag4Ch);
    MainFlag18Value := ConfFlag35Value;
    WriteAt(2, 1, 'Status start offline');
    WriteAt(2, 2, 'Status start online');
    WriteAt(2, 3, 'Status end offline');
    WriteAt(2, 4, 'Status end online');
    OnlineSampleView := PadRight(UserBuf32Text, 5)+StrUtilDeleteText4(375);
    MainFlag18Value := ConfFlag36Value;
    WriteAt(25, 1, PString(@StatusChoicesBuffer[DialFlag23Value].f)^);
    WriteAt(25, 2, PString(@StatusChoicesBuffer[InfoFlag31Value].f)^);
    WriteAt(25, 3, PString(@StatusLabelsBuffer[DialFlag24Value].f)^);
    WriteAt(25, 4, PString(@StatusLabelsBuffer[InfoFlag32Value].f)^);
    FormatHelpListFiles(10);
    repeat
      SetHelpTopic('GENERALM.HLP', '^hGeneral options 2');
      HelpBuf4Ptr := @ShowContextHelp;
      LastKeyIndex := PickItem(1, 4, InfoFlag137Value, ConfFlag39Value, 1, 22, 1);
      if (LastKeyIndex=13) then
      begin
        case InfoFlag137Value of
          1:
          begin
            inc(DialFlag23Value);
            if (DialFlag23Value>3) then
              DialFlag23Value := 1;
            WriteAt(25, 1, PadRight(PString(@StatusChoicesBuffer[DialFlag23Value].f)^, 25));
          end;
          2:
          begin
            inc(InfoFlag31Value);
            if (InfoFlag31Value>3) then
              InfoFlag31Value := 1;
            WriteAt(25, 2, PadRight(PString(@StatusChoicesBuffer[InfoFlag31Value].f)^, 25));
          end;
          3:
          begin
            inc(DialFlag24Value);
            if (DialFlag24Value>4) then
              DialFlag24Value := 1;
            WriteAt(25, 3, PadRight(PString(@StatusLabelsBuffer[DialFlag24Value].f)^, 25));
          end;
          4:
          begin
            inc(InfoFlag32Value);
            if (InfoFlag32Value>4) then
              InfoFlag32Value := 1;
            WriteAt(25, 4, PadRight(PString(@StatusLabelsBuffer[InfoFlag32Value].f)^, 25));
          end;
        end;
        LastKeyIndex := 0;
      end;
    until (LastKeyIndex=27);
    CloseWindow;
  end;
  { External support settings and help. }
  procedure ShowSetupGenHelp;
  begin
    OpenWindow((CentreColValue - 38), 2, (CentreColValue + 38), 22, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' External support ');
    MainFlag18Value := ConfFlag35Value;
    WriteAt(3, 15, '!P=COM1-8  !C=COM0-7  !0=DownloadPath  !E=No COMMAND.COM');
    WriteAt(3, 16, '!M=Swap memory first  !W=Wait for return after  !B=Baud');
    WriteAt(3, 17, '!F=Name in filemana.  !CD=Change to path first');
    WriteAt(3, 18, '@HELP for online help');
    for ConfNum7Index := 1 to 12 do
    begin
      MainFlag18Value := ConfFlag35Value;
      WriteAt(3, (ConfNum7Index + 1), 'F'+LongStr(ConfNum7Word));
      if (ConfNum7Word<10) then
        PutCellAttr(4, (ConfNum7Index + 1), ConfFlag37Value);
      MainFlag18Value := ConfFlag36Value;
      WriteAt(9, (ConfNum7Index + 1), PString(@SetuBuf12Buffer[ConfNum7Index].f)^);
      WriteAt(15, (ConfNum7Index + 1), PString(@SetuBuf13Buffer[ConfNum7Index].f)^);
    end;
    PutCellAttr(5, 11, ConfFlag37Value);
    FormatHelpListFiles(11);
    repeat
      UIFlag23Value := 48;
      for ConfNum7Index := 1 to 9 do
        ConfFlag19Buffer[ConfNum7Index] := (ConfNum7Index + 48);
      SetHelpTopic('GENERALM.HLP', '^hExternal support^n');
      HelpBuf4Ptr := @ShowContextHelp;
      LastKeyIndex := PickItem(2, 12, InfoFlag138Value, ConfFlag39Value, 2, 6, 1);
      if (LastKeyIndex=13) then
      begin
        ConfNum8Index := 13;
        if (InfoFlag138Value<=10) then
          ConfNum8Index := GetTermUtil(9, (InfoFlag138Value + 1), 4, SetuBuf12Buffer2[InfoFlag138Value].f);
        if (ConfNum8Index=13) then
          ConfNum8Index := GetTermUtil(15, (InfoFlag138Value + 1), 60, SetuBuf13Buffer2[InfoFlag138Value].f);
        LastKeyIndex := 0;
      end;
    until (LastKeyIndex=27);
    LastKeyIndex := 0;
    CloseWindow;
  end;
  { Window for General options. }
  procedure ShowSetupGen;
  begin
    OpenWindow(CentreColValue, 10, (CentreColValue + 22), 14, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value,
  ' General options ');
    MainFlag18Value := ConfFlag35Value;
    for ConfNum7Index := 1 to 3 do
      WriteAt(2, ConfNum7Value, PString(@SetupChoicesBuffer[ConfNum7Index].f)^);
    repeat
      FormatHelpListFiles(7);
      SetHelpTopic('GENERALM.HLP', '');
      HelpBuf4Ptr := @ShowContextHelp;
      LastKeyIndex := PickItem(1, 3, InfoFlag135Value, ConfFlag39Value, 1, 0, 1);
      if (LastKeyIndex=13) then
      begin
        case InfoFlag135Value of
          1:
            RunSetupGen3;
          2:
            ShowSetupGenStatus;
          3:
            ShowSetupGenHelp;
        end;
        LastKeyIndex := 0;
      end;
    until (LastKeyIndex=27);
    CloseWindow;
  end;
  { Run setup gen. }
  procedure RunSetupGen4;
    { Write the text in the active window. }
    procedure DrawSetupGen;
    begin
      MainFlag18Value := ConfFlag36Value;
      WriteAt(22, 1, OnOff(KeysFlag9Value));
      WriteAt(22, 2, OnOff(InfoFlag33Value));
      WriteAt(22, 3, OnOff(InfoFlag34Value));
      WriteAt(22, 4, OnOff(InfoFlag35Value));
      WriteAt(22, 5, OnOff(DialFlag25Value));
      WriteAt(22, 6, OnOff(InfoFlag36Value));
      WriteAt(22, 7, OnOff(InfoFlag37Value));
      WriteAt(22, 8, OnOff(InfoFlag38Value));
      WriteAt(22, 9, OnOff(InfoFlag39Value));
      WriteAt(22, 10, OnOff(InfoFlag40Value));
      WriteAt(22, 11, OnOff(InfoFlag41Value));
      WriteAt(22, 12, OnOff(InfoFlag42Value));
      WriteAt(22, 13, OnOff(InfoFlag43Value));
      WriteAt(22, 14, OnOff(InfoFlag44Value));
      WriteAt(22, 15, OnOff(InfoFlag45Value));
      WriteAt(22, 16, OnOff(InfoFlag46Value));
      WriteAt(22, 17, OnOff(InfoFlag47Value));
      WriteAt(22, 18, OnOff(InfoFlag48Value));
      WriteAt(22, 19, OnOff(MainFlag13Value));
      WriteAt(22, 20, OnOff(DialFlag26Value));
      WriteAt(22, 21, OnOff(MainFlag14Value));
      WriteAt(22, 22, OnOff(InfoFlag49Value));
      WriteAt(50, 1, OnOff(InfoFlag61Value));
      WriteAt(50, 2, OnOff(InfoFlag50Value));
      WriteAt(50, 3, OnOff(InfoFlag51Value));
      WriteAt(50, 4, OnOff(InfoFlag52Value));
      WriteAt(50, 5, OnOff(InfoFlag53Value));
      WriteAt(50, 6, OnOff(UIFlag32Value));
      WriteAt(50, 7, OnOff(UIFlag33Value));
      WriteAt(50, 8, OnOff(UIFlag34Value));
      WriteAt(50, 9, OnOff(InfoFlag54Value));
      WriteAt(50, 10, OnOff(InfoFlag55Value));
      WriteAt(50, 11, OnOff(InfoFlag56Value));
      WriteAt(50, 12, OnOff(InfoFlag57Value));
      WriteAt(50, 13, OnOff(InfoFlag58Value));
      WriteAt(50, 14, OnOff(InfoFlag59Value));
      WriteAt(50, 15, OnOff(InfoFlag60Value));
      WriteAt(50, 16, OnOff(DialFlag27Value));
      WriteAt(50, 17, OnOff(DialFlag28Value));
      WriteAt(50, 18, OnOff(MainFlag15Value));
      WriteAt(50, 19, OnOff(InfoFlag62Value));
      WriteAt(50, 20, OnOff(SetuFlag25Value));
      WriteAt(50, 21, OnOff(SetuFlag26Value));
      WriteAt(50, 22, OnOff(SetuFlag27Value));
      WriteAt(75, 1, OnOff(InfoFlag63Value));
      WriteAt(75, 2, OnOff(InfoFlag64Value));
      WriteAt(75, 3, OnOff(InfoFlag65Value));
      WriteAt(75, 4, OnOff(InfoFlag66Value));
      WriteAt(75, 5, OnOff(InfoFlag67Value));
      WriteAt(75, 6, OnOff(InfoBuf210Value));
    end;
    { Auto untag in dialer settings and help. }
    procedure ShowSetupGenPhone;
    begin
      if (KeysFlag9Value<>0) then
        SetuFlagValue := (SetuFlagValue or 1)
      else
        SetuFlagValue := (SetuFlagValue and 254);
      InfoFlagValue := DialFlag25Value;
      if (DialFlag25Value<>0) then
        RunMouseDrv
      else
        RunMouseDrv2;
      KeysFlag19Value := InfoFlag41Value;
      SetuFlag4Flag := (ExtendedKeyboard and (InfoFlag44Value<>0));
      KeysFlag15Value := UIFlag32Value;
      KeysFlag16Value := UIFlag33Value;
      KeysFlag17Value := UIFlag34Value;
      KeysFlag18Value := InfoFlag55Value;
      SetuNumValue := InfoFlag59Value;
      SetuNum2Value := DialFlag27Value;
      UIFlag9Value := DialFlag27Value;
      if (UIFlag9Value<>0) then
        RunWindows3
      else
        RunWindows4;
    end;
  begin
    OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 24, ConfFlag33Value, ConfFlag35Value, 3, 0,
  ConfFlag34Value, '');
    MainFlag18Value := ConfFlag33Value;
    for ConfNum7Index := 1 to 22 do
    begin
      WriteAt(20, ConfNum7Value, '³');
      WriteAt(26, ConfNum7Value, '³');
      WriteAt(48, ConfNum7Value, '³');
      WriteAt(54, ConfNum7Value, '³');
      WriteAt(73, ConfNum7Value, '³');
    end;
    WriteAt(20, 0, ConfFlag3Ch);
    WriteAt(20, 23, ConfFlag4Ch);
    WriteAt(26, 0, ConfFlag3Ch);
    WriteAt(26, 23, ConfFlag4Ch);
    WriteAt(48, 0, ConfFlag3Ch);
    WriteAt(48, 23, ConfFlag4Ch);
    WriteAt(54, 0, ConfFlag3Ch);
    WriteAt(54, 23, ConfFlag4Ch);
    WriteAt(73, 0, ConfFlag3Ch);
    WriteAt(73, 23, ConfFlag4Ch);
    WriteAt(61, 0, ConfFlag6Ch+' Toggles '+ConfFlag5Ch);
    ColourRect(62, 0, 70, 0, ConfFlag34Value);
    MainFlag18Value := ConfFlag35Value;
    WriteAt(2, 1, 'Sound');
    WriteAt(2, 2, 'Transfer info');
    WriteAt(2, 3, 'Hide passwords');
    WriteAt(2, 4, 'Connect noise');
    WriteAt(2, 5, 'Mouse');
    WriteAt(2, 6, 'Tag advance');
    WriteAt(2, 7, 'Auto Ansi');
    WriteAt(2, 8, 'Start in phone');
    WriteAt(2, 9, 'Ask at Alt-X');
    WriteAt(2, 10, 'Ask at Alt-H');
    WriteAt(2, 11, 'Open logfile');
    WriteAt(2, 12, 'Quick dialing bar');
    WriteAt(2, 13, 'Start in top');
    WriteAt(2, 14, 'Enhanced keyboard');
    WriteAt(2, 15, 'Autosave config');
    WriteAt(2, 16, 'Crypt cfg/fon');
    WriteAt(2, 17, 'Opening screen');
    WriteAt(2, 18, 'Auto update baud');
    WriteAt(2, 19, 'Flush Cache');
    WriteAt(2, 20, 'Phonebook after');
    WriteAt(2, 21, 'Save scrollback');
    WriteAt(2, 22, 'Save tagfile');
    WriteAt(28, 1, 'Dialer auto untag');
    WriteAt(28, 2, 'Auto save history');
    WriteAt(28, 3, 'Show big CONNECT');
    WriteAt(28, 4, 'Jump back to phone');
    WriteAt(28, 5, 'Backup cfg/phone');
    WriteAt(28, 6, 'Change when Ctrl');
    WriteAt(28, 7, 'Change when Alt');
    WriteAt(28, 8, 'Change when Ctrl+Sh');
    WriteAt(28, 9, 'After transfer beep');
    WriteAt(28, 10, 'Auto-open capture');
    WriteAt(28, 11, 'Overwrite capture');
    WriteAt(28, 12, 'Return aborts dial');
    WriteAt(28, 13, 'Wrap word in chat');
    WriteAt(28, 14, 'Key click');
    WriteAt(28, 15, 'Ctrl in capture');
    WriteAt(28, 16, 'Blind support');
    WriteAt(28, 17, 'Password checking');
    WriteAt(28, 18, 'Shell information');
    WriteAt(28, 19, 'Import descriptions');
    WriteAt(28, 20, 'Capture keystrokes');
    WriteAt(28, 21, 'Ask device at start');
    WriteAt(28, 22, 'Save before dial');
    WriteAt(56, 1, 'Closing screen');
    WriteAt(56, 2, 'Baud in status');
    WriteAt(56, 3, 'Transfer slice');
    WriteAt(56, 4, 'RegInfo bright');
    WriteAt(56, 5, 'Ask phone');
    WriteAt(56, 6, 'Second backup');
    WriteAt(56, 22, 'Reset toggles');
    DrawSetupGen;
    repeat
      if (InfoFlag139Value=1) then
      begin
        FormatHelpListFiles(12);
        repeat
          ConfFlag2Value := 1;
          ConfNum2Index := 331;
          ConfNum3Index := 333;
          UINum10Index := 9;
          UINum11Index := 271;
          UINum12Index := 32;
          SetHelpTopic('TOGGLESM.HLP', '');                             { Select help for this screen. }
          HelpBuf4Ptr := @ShowContextHelp;
          LastKeyIndex := PickItem(1, 22, InfoFlag140Value, ConfFlag39Value, 1, 19, 1);
          if ((DialFlag25Value<>0) and (MousePress(SetuFlag3Value, ConfNum7Value, DialFlag7Value, MouseKeysValue)<>0)) then
          begin
            if (DialFlag7Value>=49) then
              LastKeyIndex := 271
            else
            begin
              if (DialFlag7Value>=27) then
                LastKeyIndex := 9
              else
                LastKeyIndex := 13;
            end;
          end;
          if ((LastKeyIndex=32) or (LastKeyIndex=13)) then
          begin
            case InfoFlag140Value of
              1:
              begin
                if (InfoFlag6Value<>0) then
                  ShowDialogsConfiguration
                else
                begin
                  ToggleOnOff(22, 1, KeysFlag9Value);
                  ShowSetupGenPhone;
                end;
              end;
              2:
                ToggleOnOff(22, 2, InfoFlag33Value);
              3:
              begin
                if (InfoFlag6Value<>0) then
                  ShowDialogsConfiguration
                else
                  ToggleOnOff(22, 3, InfoFlag34Value);
              end;
              4:
              begin
                if (InfoFlag6Value<>0) then
                  ShowDialogsConfiguration
                else
                  ToggleOnOff(22, 4, InfoFlag35Value);
              end;
              5:
              begin
                ToggleOnOff(22, 5, DialFlag25Value);
                ShowSetupGenPhone;
              end;
              6:
                ToggleOnOff(22, 6, InfoFlag36Value);
              7:
                ToggleOnOff(22, 7, InfoFlag37Value);
              8:
                ToggleOnOff(22, 8, InfoFlag38Value);
              9:
                ToggleOnOff(22, 9, InfoFlag39Value);
              10:
                ToggleOnOff(22, 10, InfoFlag40Value);
              11:
              begin
                ToggleOnOff(22, 11, InfoFlag41Value);
                ShowSetupGenPhone;
              end;
              12:
                ToggleOnOff(22, 12, InfoFlag42Value);
              13:
                ToggleOnOff(22, 13, InfoFlag43Value);
              14:
              begin
                ToggleOnOff(22, 14, InfoFlag44Value);
                ShowSetupGenPhone;
              end;
              15:
                ToggleOnOff(22, 15, InfoFlag45Value);
              16:
              begin
                if (InfoFlag6Value<>0) then
                  ShowDialogsConfiguration
                else
                  ToggleOnOff(22, 16, InfoFlag46Value);
              end;
              17:
              begin
                if (DialFlag15Value=3) then
                  ShowDialogsConfiguration
                else
                  ToggleOnOff(22, 17, InfoFlag47Value);
              end;
              18:
                ToggleOnOff(22, 18, InfoFlag48Value);
              19:
                ToggleOnOff(22, 19, MainFlag13Value);
              20:
                ToggleOnOff(22, 20, DialFlag26Value);
              21:
                ToggleOnOff(22, 21, MainFlag14Value);
              22:
                ToggleOnOff(22, 22, InfoFlag49Value);
            end;
          end;
        until ((LastKeyIndex=27) or ((LastKeyIndex=9) or ((LastKeyIndex=271) or ((LastKeyIndex=331) or (LastKeyIndex=
  333)))));
      end
      else
      begin
        if (InfoFlag139Value=2) then
        begin
          if (InfoFlag140Value>22) then
            InfoFlag140Value := 22;
          FormatHelpListFiles(13);
          repeat
            ConfFlag2Value := 1;
            ConfNum2Index := 331;
            ConfNum3Index := 333;
            UINum10Index := 9;
            UINum11Index := 271;
            UINum12Index := 32;
            SetHelpTopic('TOGGLESM.HLP', '^hAuto untag in dialer^n');   { Select help for this screen. }
            HelpBuf4Ptr := @ShowContextHelp;
            LastKeyIndex := PickItem(1, 22, InfoFlag140Value, ConfFlag39Value, 27, 47, 1);
            if ((DialFlag25Value<>0) and (MousePress(SetuFlag3Value, ConfNum7Value, DialFlag7Value, MouseKeysValue)<>0))
  then
            begin
              if (DialFlag7Value<=26) then
                LastKeyIndex := 271
              else
              begin
                if (DialFlag7Value>=49) then
                  LastKeyIndex := 9
                else
                  LastKeyIndex := 13;
              end;
            end;
            if ((LastKeyIndex=32) or (LastKeyIndex=13)) then
            begin
              case InfoFlag140Value of
                1:
                  ToggleOnOff(50, 1, InfoFlag61Value);
                2:
                  ToggleOnOff(50, 2, InfoFlag50Value);
                3:
                  ToggleOnOff(50, 3, InfoFlag51Value);
                4:
                  ToggleOnOff(50, 4, InfoFlag52Value);
                5:
                  ToggleOnOff(50, 5, InfoFlag53Value);
                6:
                begin
                  ToggleOnOff(50, 6, UIFlag32Value);
                  ShowSetupGenPhone;
                end;
                7:
                begin
                  ToggleOnOff(50, 7, UIFlag33Value);
                  ShowSetupGenPhone;
                end;
                8:
                begin
                  ToggleOnOff(50, 8, UIFlag34Value);
                  ShowSetupGenPhone;
                end;
                9:
                  ToggleOnOff(50, 9, InfoFlag54Value);
                10:
                begin
                  ToggleOnOff(50, 10, InfoFlag55Value);
                  ShowSetupGenPhone;
                end;
                11:
                  ToggleOnOff(50, 11, InfoFlag56Value);
                12:
                  ToggleOnOff(50, 12, InfoFlag57Value);
                13:
                  ToggleOnOff(50, 13, InfoFlag58Value);
                14:
                begin
                  if (InfoFlag6Value<>0) then
                    ShowDialogsConfiguration
                  else
                  begin
                    ToggleOnOff(50, 14, InfoFlag59Value);
                    ShowSetupGenPhone;
                  end;
                end;
                15:
                  ToggleOnOff(50, 15, InfoFlag60Value);
                16:
                begin
                  ToggleOnOff(50, 16, DialFlag27Value);
                  ShowSetupGenPhone;
                end;
                17:
                  ToggleOnOff(50, 17, DialFlag28Value);
                18:
                  ToggleOnOff(50, 18, MainFlag15Value);
                19:
                  ToggleOnOff(50, 19, InfoFlag62Value);
                20:
                begin
                  if (DialFlag15Value=3) then
                    ShowDialogsConfiguration
                  else
                    ToggleOnOff(50, 20, SetuFlag25Value);
                end;
                21:
                begin
                  if (DialFlag15Value=3) then
                    ShowDialogsConfiguration
                  else
                    ToggleOnOff(50, 21, SetuFlag26Value);
                end;
                22:
                  ToggleOnOff(50, 22, SetuFlag27Value);
              end;
              LastKeyIndex := 0;
            end;
          until ((LastKeyIndex=27) or ((LastKeyIndex=9) or ((LastKeyIndex=271) or ((LastKeyIndex=331) or (LastKeyIndex=
  333)))));
        end
        else
        begin
          if (InfoFlag139Value=3) then
          begin
            if (InfoFlag140Value>6) then
              InfoFlag140Value := 6;
            FormatHelpListFiles(14);
            repeat
              ConfFlag2Value := 1;
              ConfNum2Index := 331;
              ConfNum3Index := 333;
              UINum10Index := 9;
              UINum11Index := 271;
              UINum12Index := 32;
              SetHelpTopic('TOGGLESM.HLP', '');                         { Select help for this screen. }
              HelpBuf4Ptr := @ShowContextHelp;
              ConfFlagValue := 0;
              for ConfNum7Index := 7 to 21 do
                ConfFlag8Buffer[ConfNum7Index] := 0;
              LastKeyIndex := PickItem(1, 22, InfoFlag140Value, ConfFlag39Value, 55, 72, 1);
              if ((DialFlag25Value<>0) and (MousePress(SetuFlag3Value, ConfNum7Value, DialFlag7Value, MouseKeysValue)<>0))
  then
              begin
                if (DialFlag7Value<=26) then
                  LastKeyIndex := 9
                else
                begin
                  if (DialFlag7Value<=48) then
                    LastKeyIndex := 271
                  else
                    LastKeyIndex := 13;
                end;
              end;
              if ((LastKeyIndex=32) or (LastKeyIndex=13)) then
              begin
                case InfoFlag140Value of
                  1:
                  begin
                    if (DialFlag15Value=3) then
                      ShowDialogsConfiguration
                    else
                      ToggleOnOff(75, 1, InfoFlag63Value);
                  end;
                  2:
                    ToggleOnOff(75, 2, InfoFlag64Value);
                  3:
                    ToggleOnOff(75, 3, InfoFlag65Value);
                  4:
                  begin
                    if (DialFlag15Value=3) then
                      ShowDialogsConfiguration
                    else
                      ToggleOnOff(75, 4, InfoFlag66Value);
                  end;
                  5:
                    ToggleOnOff(75, 5, InfoFlag67Value);
                  6:
                    ToggleOnOff(75, 6, InfoBuf210Value);
                  22:
                  begin
                    if (ConfirmChoice('Are you sure ?', 0, 0)<>0) then
                    begin
                      SetInfoText;
                      ShowSetupGenPhone;
                      DrawSetupGen;
                    end;
                  end;
                end;
                LastKeyIndex := 0;
              end;
            until ((LastKeyIndex=27) or ((LastKeyIndex=9) or ((LastKeyIndex=271) or ((LastKeyIndex=331) or (LastKeyIndex=
  333)))));
          end;
        end;
      end;
      if ((LastKeyIndex=9) or (LastKeyIndex=333)) then
        inc(InfoFlag139Value)
      else
      begin
        if ((LastKeyIndex=271) or (LastKeyIndex=331)) then
          dec(InfoFlag139Value);
      end;
      if (InfoFlag139Value<1) then
        InfoFlag139Value := 3
      else
      begin
        if (InfoFlag139Value>3) then
          InfoFlag139Value := 1;
      end;
    until (LastKeyIndex=27);
    CloseWindow;
  end;
  { Run setup gen. }
  procedure RunSetupGen6;
    { Download manager settings and help. }
    procedure RunSetupGen5;
    begin
      OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 23, ConfFlag33Value, ConfFlag35Value, 3, 0,
  ConfFlag34Value, ' Download manager ');
      MainFlag18Value := ConfFlag33Value;
      ProcessWindows(21, 1, 21, 21, 179);
      WriteAt(21, 0, ConfFlag3Ch);
      WriteAt(21, 22, ConfFlag4Ch);
      WriteColourAt(0, 5, ConfFlag33Value, 'Ã'+RepeatChar(196, 78)+'´');
      WriteAt(21, 5, 'Å');
      MainFlag18Value := ConfFlag35Value;
      WriteAt(2, 1, 'Download directory');
      WriteAt(2, 2, 'Alternate download');
      WriteAt(2, 3, 'Alternate download');
      WriteAt(2, 4, 'Use wildcards');
      MainFlag18Value := ConfFlag36Value;
      for ConfNum7Index := 1 to 3 do
        WriteAt(23, ConfNum7Value, PString(@ConfBuf8Buffer[ConfNum7Index].f)^);
      WriteAt(23, 4, YesNo(ConfFlag43Value));
      for ConfNum7Index := 1 to 16 do
      begin
        WriteAt(2, (ConfNum7Index + 5), PString(@SetuBuf15Buffer[ConfNum7Index].f)^);
        WriteAt(23, (ConfNum7Index + 5), PString(@SetuBuf16Buffer2[ConfNum7Index].f)^);
      end;
      repeat
        SetHelpTopic('FILEPATH.HLP', '^hDownload manager^n');
        HelpBuf4Ptr := @ShowContextHelp;
        FormatHelpListFiles(16);
        ConfFlagValue := 0;
        ConfFlag13Value := 0;
        LastKeyIndex := PickItem(1, 21, InfoFlag144Value, ConfFlag39Value, 1, 20, 1);
        HelpFlagValue := 1;
        if (LastKeyIndex=13) then
        begin
          case InfoFlag144Value of
            1..3:
            begin
              repeat
                ConfNum8Index := RunWinPick4(23, InfoFlag144Value, ConfFlag36Value, ConfFlag38Value, 45,
  ConfBuf8Buffer2[InfoFlag144Value], (AllCharsView-ModemCharsView));
                ConfBuf8Buffer2[InfoFlag144Value] := AddBackslash(TrimChars(PString(@ConfBuf8Buffer[InfoFlag144Value].f)^,
  [32]));
              until TermUIFindFileDirectory(PString(@ConfBuf8Buffer[InfoFlag144Value].f)^);
              if (InfoFlag144Value=1) then
              begin
                if (SetuBuf14Value=0) then
                  SetuBuf14View := UIBuf8Text;
                if (SetuFlag28Value=0) then
                  SetuFlag28View := UIBuf8Text;
              end;
              for ConfNum7Index := 1 to 3 do
                WriteAt(23, ConfNum7Value, PadRight(PString(@ConfBuf8Buffer[ConfNum7Index].f)^, 47));
            end;
            4:
              ToggleYesNo(23, 4, ConfFlag43Value);
            6..21:
            begin
              ConfNum8Index := GetTermUtil(2, InfoFlag144Value, 12, SetuBuf15Buffer2[(InfoFlag144Value - 5)].f);
              if (ConfNum8Index=13) then
              begin
                repeat
                  ConfNum8Index := RunWinPick4(23, InfoFlag144Value, ConfFlag36Value, ConfFlag38Value, 45,
  SetuBuf16Buffer[(InfoFlag144Value - 5)].f, (AllCharsView-ModemCharsView));
                  SetuBuf16Buffer[(InfoFlag144Value - 5)].f := AddBackslash(TrimChars(PString(@SetuBuf16Buffer2[(
  InfoFlag144Value - 5)].f)^, [32]));
                  WriteAt(23, InfoFlag144Value, PadRight(PString(@SetuBuf16Buffer2[(InfoFlag144Value - 5)].f)^, 47));
                until TermUIFindFileDirectory(PString(@SetuBuf16Buffer2[(InfoFlag144Value - 5)].f)^);
              end;
            end;
          end;
          LastKeyIndex := 0;
        end;
      until (LastKeyIndex=27);
      HelpFlagValue := 0;
      LastKeyIndex := 0;
      CloseWindow;
    end;
  begin
    OpenWindow((CentreColValue - 38), 2, (CentreColValue + 38), 22, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Filenames and paths ');
    MainFlag18Value := ConfFlag33Value;
    ProcessWindows(26, 1, 26, 19, 179);
    WriteAt(26, 0, ConfFlag3Ch);
    WriteAt(26, 20, ConfFlag4Ch);
    MainFlag18Value := ConfFlag35Value;
    WriteAt(2, 1, 'Download manager');
    WriteAt(2, 2, 'Upload directory');
    WriteAt(2, 3, 'Script directory');
    WriteAt(2, 4, 'Translation file');
    WriteAt(2, 5, 'Phonebook directory');
    WriteAt(2, 6, 'Capture directory');
    WriteAt(2, 7, 'Capture file');
    WriteAt(2, 8, 'Log file');
    WriteAt(2, 9, 'Editor filename');
    WriteAt(2, 10, 'Line command');
    WriteAt(2, 11, 'Viewer filename');
    WriteAt(2, 12, 'Protocol directory');
    WriteAt(2, 13, 'Shell directory');
    WriteAt(2, 14, 'Swap file');
    WriteAt(2, 15, 'Utility directory');
    WriteAt(2, 16, 'Manual directory');
    WriteAt(2, 17, 'Run after download');
    WriteAt(2, 18, 'Run after upload');
    WriteAt(2, 19, 'QWK reply files');
    WriteAt(36, 4, '.XLT');
    WriteAt(36, 7, '.CAP');
    MainFlag18Value := ConfFlag36Value;
    WriteAt(28, 2, SetuFlag29Text);
    WriteAt(28, 3, SetuBuf17Text);
    WriteAt(28, 4, SetuBuf29Text);
    WriteAt(28, 5, InfoBuf64Text);
    WriteAt(28, 6, SetuBuf19Text);
    WriteAt(28, 7, SetuBuf28Text);
    WriteAt(28, 8, SetuBuf22Text);
    WriteAt(28, 9, DialBuf34Text);
    WriteAt(28, 10, InfoBuf65Text);
    WriteAt(28, 11, DialBuf35Text);
    WriteAt(28, 12, SetuBuf18Text);
    WriteAt(28, 13, SetuBuf20Text);
    WriteAt(28, 14, SetuBuf21Text);
    WriteAt(28, 15, InfoFlag71Text);
    WriteAt(28, 16, HelpFlag4Text);
    WriteAt(28, 17, SetuBuf23Text);
    WriteAt(28, 18, SetuBuf24Text);
    WriteAt(28, 19, SetuBuf25Text);
    WriteAt(42, 19, SetuBuf26Text);
    WriteAt(56, 19, SetuBuf27Text);
    repeat
      SetHelpTopic('FILEPATH.HLP', '');                                 { Select help for this screen. }
      HelpBuf4Ptr := @ShowContextHelp;
      FormatHelpListFiles(15);
      ConfFlag2Value := 1;
      ConfNum2Index := 339;
      LastKeyIndex := PickItem(1, 19, InfoFlag143Value, ConfFlag39Value, 1, 25, 1);
      HelpFlagValue := 1;
      if (((LastKeyIndex=13) and (LastKeyIndex<>339)) or ((LastKeyIndex=339) and (InfoFlag143Value=4))) then
      begin
        case InfoFlag143Value of
          1:
            RunSetupGen5;
          2:
          begin
            repeat
              ConfNum8Index := RunWinPick4(28, 2, ConfFlag36Value, ConfFlag38Value, 45, SetuFlag29View, (
  AllCharsView-ModemCharsView));
              SetuFlag29View := AddBackslash(TrimChars(SetuFlag29Text, [32]));
              WriteAt(28, 2, PadRight(SetuFlag29Text, 47));
            until TermUIFindFileDirectory(SetuFlag29Text);
          end;
          3:
          begin
            repeat
              ConfNum8Index := RunWinPick4(28, 3, ConfFlag36Value, ConfFlag38Value, 45, SetuBuf17View, (
  AllCharsView-ModemCharsView));
              SetuBuf17View := AddBackslash(TrimChars(SetuBuf17Text, [32]));
              WriteAt(28, 3, PadRight(SetuBuf17Text, 47));
            until TermUIFindFileDirectory(SetuBuf17Text);
          end;
          4:
          begin
            if (LastKeyIndex=339) then
              SetuBuf29Value := 0
            else
              TermUIWriteBlock(SetuBuf29Value);
            UIBuf13View := SetuBuf29Text;
            MainFlag18Value := ConfFlag36Value;
            WriteAt(28, 4, PadRight(SetuBuf29Text, 8));
          end;
          5:
          begin
            if ReportLoginMacPassword(2) then
            begin
              repeat
                ConfNum8Index := RunWinPick4(28, 5, ConfFlag36Value, ConfFlag38Value, 45, InfoBuf64View, (
  AllCharsView-ModemCharsView));
                InfoBuf64View := AddBackslash(TrimChars(InfoBuf64Text, [32]));
                WriteAt(28, 5, PadRight(InfoBuf64Text, 47));
              until TermUIFindFileDirectory(InfoBuf64Text);
            end;
          end;
          6:
          begin
            repeat
              ConfNum8Index := RunWinPick4(28, 6, ConfFlag36Value, ConfFlag38Value, 45, SetuBuf19View, (
  AllCharsView-ModemCharsView));
              SetuBuf19View := AddBackslash(TrimChars(SetuBuf19Text, [32]));
              WriteAt(28, 6, PadRight(SetuBuf19Text, 47));
            until TermUIFindFileDirectory(SetuBuf19Text);
          end;
          7:
            ConfNum8Index := GetTermUtil(28, 7, 8, SetuBuf28View);
          8:
            ConfNum8Index := GetTermUtil(28, 8, 45, SetuBuf22View);
          9:
          begin
            ConfNum8Index := GetTermUtil(28, 9, 46, DialBuf34View);
            FileFlag15Text := WordAt(DialBuf34Text, 1);
            if (not GetStrUtil8([58, 92], FileFlag15Text)) then
            begin
              FileFlag15Text := fsearch(NamePart(FileFlag15Text), getenv('PATH'));
              if (FileFlag15Value=0) then
                ShowErrorMessage('Not in PATH', 1);
            end;
          end;
          10:
            ConfNum8Index := GetTermUtil(28, 10, 20, InfoBuf65View);
          11:
            ConfNum8Index := GetTermUtil(28, 11, 46, DialBuf35View);
          12:
          begin
            repeat
              ConfNum8Index := RunWinPick4(28, 12, ConfFlag36Value, ConfFlag38Value, 45, SetuBuf18View, (
  AllCharsView-ModemCharsView));
              SetuBuf18View := AddBackslash(TrimChars(SetuBuf18Text, [32]));
              WriteAt(28, 12, PadRight(SetuBuf18Text, 47));
            until TermUIFindFileDirectory(SetuBuf18Text);
          end;
          13:
          begin
            repeat
              ConfNum8Index := RunWinPick4(28, 13, ConfFlag36Value, ConfFlag38Value, 45, SetuBuf20View, (
  AllCharsView-ModemCharsView));
              SetuBuf20View := AddBackslash(TrimChars(SetuBuf20Text, [32]));
              WriteAt(28, 13, PadRight(SetuBuf20Text, 47));
            until TermUIFindFileDirectory(SetuBuf20Text);
          end;
          14:
            ConfNum8Index := RunWinPick4(28, 14, ConfFlag36Value, ConfFlag38Value, 45, SetuBuf21View, (
  AllCharsView-ModemCharsView));
          15:
          begin
            repeat
              ConfNum8Index := RunWinPick4(28, 15, ConfFlag36Value, ConfFlag38Value, 45, InfoFlag71View, (
  AllCharsView-ModemCharsView));
              InfoFlag71View := AddBackslash(TrimChars(InfoFlag71Text, [32]));
              WriteAt(28, 15, PadRight(InfoFlag71Text, 47));
            until TermUIFindFileDirectory(InfoFlag71Text);
          end;
          16:
          begin
            repeat
              ConfNum8Index := RunWinPick4(28, 16, ConfFlag36Value, ConfFlag38Value, 45, HelpFlag4View, (
  AllCharsView-ModemCharsView));
              HelpFlag4View := AddBackslash(TrimChars(HelpFlag4Text, [32]));
              WriteAt(28, 16, PadRight(HelpFlag4Text, 47));
            until TermUIFindFileDirectory(HelpFlag4Text);
          end;
          17:
            ConfNum8Index := GetTermUtil(28, 17, 46, SetuBuf23View);
          18:
            ConfNum8Index := GetTermUtil(28, 18, 46, SetuBuf24View);
          19:
          begin
            ConfNum8Index := GetTermUtil(28, 19, 12, SetuBuf25View);
            if (ConfNum8Index=13) then
              ConfNum8Index := GetTermUtil(42, 19, 12, SetuBuf26View);
            if (ConfNum8Index=13) then
              ConfNum8Index := GetTermUtil(56, 19, 12, SetuBuf27View);
          end;
        end;
        LastKeyIndex := 0;
      end;
    until (LastKeyIndex=27);
    HelpFlagValue := 0;
    CloseWindow;
  end;
begin
  SetWindows;
  DrawInfoTextTerminal;
  if (DialFlag15Value=7) then
    ConfNum7Index := 15
  else
    ConfNum7Index := CentreColValue;
  OpenWindow((ConfNum7Index - 13), 6, (ConfNum7Index + 14), 22, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value,
  ' Change configuration ');
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 1, 'Screen and colors');
  WriteAt(2, 2, 'Communications setup');
  WriteAt(2, 3, 'General options');
  WriteAt(2, 4, 'Toggles');
  WriteAt(2, 5, 'Modem and dialing');
  WriteAt(2, 6, 'Filenames and paths');
  WriteAt(2, 7, 'Protocol options');
  WriteAt(2, 8, 'Emulation/keyboard setup');
  WriteAt(2, 9, 'Host settings');
  WriteAt(2, 10, 'Login strings/scripts');
  WriteAt(2, 11, 'Users/IEMSI/Security');
  WriteAt(2, 12, 'Point system');
  WriteAt(2, 13, 'Cost management');
  WriteAt(2, 14, 'Registration info');
  WriteAt(2, 15, 'Write setup to disk');
  ColourRect(2, 1, 2, 11, ConfFlag37Value);
  PutCellAttr(5, 12, ConfFlag37Value);
  PutCellAttr(8, 13, ConfFlag37Value);
  PutCellAttr(2, 14, ConfFlag37Value);
  PutCellAttr(2, 15, ConfFlag37Value);
  Idx := 0;
  repeat
    SetHelpTopic('MAINCONF.HLP', '');                                   { Select help for this screen. }
    HelpBuf4Ptr := @ShowContextHelp;
    FormatHelpListFiles(0);
    for ConfNum7Index := 1 to 15 do
      ConfFlag19Buffer[ConfNum7Index] := SetupKeysBuffer[ConfNum7Index];
    ConfFlag2Value := 1;
    ConfNum2Index := 79;
    Idx := PickItem(1, 15, InfoFlag128Value, ConfFlag39Value, 1, 0, 1);
    if (Idx=79) then
    begin
      SetuNum11Value := 1;
      RunSetupGen4;
    end
    else
    begin
      if (Idx=13) then
      begin
        SetuNum11Value := 1;
        case InfoFlag128Value of
          1:
            RunSetupGen2;
          2:
            RunPortCfg2;
          3:
            ShowSetupGen;
          4:
            RunSetupGen4;
          5:
            RunModemCfg;
          6:
            RunSetupGen6;
          7:
            RunProtoCfg3;
          8:
            RunUserCfg;
          9:
            ShowUserCfgFax;
          10:
            RunUserCfg2;
          11:
            RunUserCfg4;
          12:
            RunUserCfg5;
          13:
            ShowUserCfgFile;
          14:
            RunRegForm3;
          15:
            TermUtilAssignFile3(1);
        end;
      end;
    end;
  until (Idx=27);
  if ((InfoFlag45Value<>0) and (SetuNum11Value<>0)) then
    TermUtilAssignFile3(0);
  CloseWindow;
  RunWindows3;
  PositionWindows;
end;
{ Save the screen for the dialogue. }
procedure ShowSetupGen2;
begin
  if ReportLoginMacPassword(1) then
  begin
    FormatHelpListFiles(0);
    SetuFlag30Value := 0;
    WinPFlag6Value := 1;
    while (SetuFlag30Value=0) do
    begin
      OpenWindow(1, 1, ScreenColsValue, ScreenRowsValue, 0, 0, 0, 0, 0, '');
      SetuFlag30Value := 1;
      RunSetupGen7;
      CloseWindow;
      if (SetuFlag30Value=0) then
      begin
        SetTermEmul11(MainFlag8Value);
        MainFlag18Value := MainFlag8Value;
        if (KeysFlag20Value<>0) then
          ProcessWindows2(1, 1, ScreenColsValue, (ScreenRowsValue - 1), MainFlag8Value, 32)
        else
          ProcessWindows2(1, 1, ScreenColsValue, ScreenRowsValue, MainFlag8Value, 32);
      end
      else
      begin
        if (ConfFlag50Value<>0) then
        begin
          if (KeysFlag20Value<>0) then
            ProcessWindows2(1, 1, ScreenColsValue, (ScreenRowsValue - 1), MainFlag8Value, 32)
          else
            ProcessWindows2(1, 1, ScreenColsValue, ScreenRowsValue, MainFlag8Value, 32);
          ConfFlag50Value := 0;
        end;
      end;
    end;
    StartClock(6);                                                      { Mark the start of the interval. }
  end;
end;
end.
