{ Default settings and shared tables. }
{$A-,D-,L-}
unit TermCnst;
interface
uses TTypes;
type
  TSetting = 0..255;
  TBitMask = 0..255;
  TFaxRun = packed record
    Code, Mask: word;
    Bits: byte;
    Run: word;
  end;

const
  MainFlag: byte = 1;
  MainFlag2: byte = 1;
  ExecFlag: byte = 0;
  MainFlag3: byte = 1;
  MainFlag4: byte = 0;
  MainFlag5: byte = 1;
  ExecNum: word = 20000;
  HelpFileNames: array[0..19] of string[12] = (
    'TERMINAT.HLP', 'MAINCONF.HLP', 'SCRCOLOR.HLP', 'COMMUNIC.HLP', 'GENERALM.HLP',
    'TOGGLESM.HLP', 'MODEMDIA.HLP', 'FILEPATH.HLP', 'PROTOCOL.HLP', 'EMULATIO.HLP',
    'HOSTSETT.HLP', 'LOGINSCR.HLP', 'USERSSET.HLP', 'POINTSYS.HLP', 'COSTMANA.HLP',
    'PHONEBOO.HLP', 'FILETAGG.HLP', 'FILEMANA.HLP', 'CDROMPLA.HLP', 'ENDOFMAN.HLP');
  ManualName: array[1..11] of char = #12'TERMINAT.D';
  ScreenShades: array[1..15] of char = 'OC'#0#2'€€'#2'€€'#2'≤≤'#2'±±';
  StatusDots: array[1..4] of char = '˙˙.'#0;
  RowChoices: array[0..3] of string[6] = ('Auto  ', '25    ', '43/50 ', 'Custom');
  MenuChoices: array[0..2] of string[10] = ('Yes       ', 'Only menus', 'No        ');
  MenuChoiceEnd: char = #0;
  SwapChoices: array[0..3] of string[12] = ('XMS/EMS/Disk', 'EMS/XMS/Disk', 'XMS/Disk', 'EMS/Disk');
  SwapDiskText: array[1..23] of char = #4'Disk'#0#0#0#0#0#0#0#0#4'None'#0#0#0#0#0;
  StatusChoices: array[1..59] of char =
    #0#0#0#4'Auto'#0#2'25'#0#0#0#5'43/50'#14'Alt-Z for Help' +
    #0#0#0#0#0#0#20'dsrdtr cd sdrd c';
  StatusLabels: array[1..78] of char =
    'tsrt'#11'System name'#0#0#0#0#0#0#0#0#0#0#13'Time 11:5' +
    '9:59'#0#0#0#0#0#0#0#0#0#0#0#0#22'Online 15:59 (min/s' +
    'ec)'#0#0#0;
  OnlineSample: array[1..31] of char = #0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#23'Onli';
  SetupChoices: array[1..84] of char =
    'ne 00:15 (hour/min)'#0#0#9'Options 1'#0#0#0#0#0 +
    #0#0#0#0#0#0#9'Options 2'#0#0#0#0#0#0#0#0#0#0#0#16'External' +
    ' support'#0#0#0#0;
  SetupKeys: array[1..17] of char = #0'SCGTMFPEHLUNARW'#0;
  NewlineModes: array[0..2] of string[5] = ('None', 'Strip', 'CR+LF');
  IrqOffsets: array[0..8] of TSetting = (0, 8, 24, 40, 56, 0, 0, 1, 2);
  IrqPFlag: byte = 3;
  IrqCascade: array[0..1] of TSetting = (0, 4);
  FidoNum: word = 7686;
  FidoNum2: word = 30;
  ZmodemRequest: string[7] = '**'#24'B00';
  ZmodemInit: string[7] = '**'#24'B01';
  MailCommands: array[0..13] of string[15] = (
    'Call Boss', 'Call system', 'Send files', 'File requests', 'Kill mail',
    'Auto request', 'Pick up mail', 'Send AKA''s', 'Zoom mail', 'Main address',
    'Send message', 'Change mail', 'Mail editor', 'Import');
  MailExport: string[14] = 'Export';
  BusySpinner: array[1..5] of char = #0'|/-\';
  EmsPNum: word = 0;
  { DOS device name for the expanded memory manager. }
  EmsDriver: array[1..10] of char = #9'EMMXXXX0'#0;
  FidoFlag: byte = 0;
  FidoFlag2: byte = 0;
  NodeFlag: byte = 1;
  NodeFlag2: byte = 2;
  NodeFlag3: byte = 4;
  NodeFlag4: byte = 8;
  NodeFlag5: byte = 16;
  NodeMasks: array[0..1] of TBitMask = ($20, $40);
  NodeFlag6: byte = 128;
  { Group 3 codes use a 13-bit window. Makeup runs count groups of 64. }
  WhiteRunBase: word = 0;
  FaxWhiteMakeup: array[0..25] of TFaxRun = (
    (Code: $1B00; Mask: $1F00; Bits: 5; Run: 0), (Code: $1200; Mask: $1F00; Bits: 5; Run: 1),
    (Code: $0B80; Mask: $1F80; Bits: 6; Run: 2), (Code: $0DC0; Mask: $1FC0; Bits: 7; Run: 3),
    (Code: $06C0; Mask: $1FE0; Bits: 8; Run: 4), (Code: $06E0; Mask: $1FE0; Bits: 8; Run: 5),
    (Code: $0C80; Mask: $1FE0; Bits: 8; Run: 6), (Code: $0CA0; Mask: $1FE0; Bits: 8; Run: 7),
    (Code: $0D00; Mask: $1FE0; Bits: 8; Run: 8), (Code: $0CE0; Mask: $1FE0; Bits: 8; Run: 9),
    (Code: $0CC0; Mask: $1FF0; Bits: 9; Run: 10), (Code: $0CD0; Mask: $1FF0; Bits: 9; Run: 11),
    (Code: $0D20; Mask: $1FF0; Bits: 9; Run: 12), (Code: $0D30; Mask: $1FF0; Bits: 9; Run: 13),
    (Code: $0D40; Mask: $1FF0; Bits: 9; Run: 14), (Code: $0D50; Mask: $1FF0; Bits: 9; Run: 15),
    (Code: $0D60; Mask: $1FF0; Bits: 9; Run: 16), (Code: $0D70; Mask: $1FF0; Bits: 9; Run: 17),
    (Code: $0D80; Mask: $1FF0; Bits: 9; Run: 18), (Code: $0D90; Mask: $1FF0; Bits: 9; Run: 19),
    (Code: $0DA0; Mask: $1FF0; Bits: 9; Run: 20), (Code: $0DB0; Mask: $1FF0; Bits: 9; Run: 21),
    (Code: $0980; Mask: $1FF0; Bits: 9; Run: 22), (Code: $0990; Mask: $1FF0; Bits: 9; Run: 23),
    (Code: $09A0; Mask: $1FF0; Bits: 9; Run: 24), (Code: $0C00; Mask: $1F80; Bits: 6; Run: 25));
  WhiteLastCodeLo: byte = $B0;
  WhiteCodeBase: word = $F009;
  WhiteMaskBase: word = $091F;
  WhiteBitsBase: byte = 26;
  WhiteTermBase: word = 0;
  FaxWhiteTerm: array[0..62] of TFaxRun = (
    (Code: $06A0; Mask: $1FE0; Bits: 8; Run: 0), (Code: $0380; Mask: $1F80; Bits: 6; Run: 1),
    (Code: $0E00; Mask: $1E00; Bits: 4; Run: 2), (Code: $1000; Mask: $1E00; Bits: 4; Run: 3),
    (Code: $1600; Mask: $1E00; Bits: 4; Run: 4), (Code: $1800; Mask: $1E00; Bits: 4; Run: 5),
    (Code: $1C00; Mask: $1E00; Bits: 4; Run: 6), (Code: $1E00; Mask: $1E00; Bits: 4; Run: 7),
    (Code: $1300; Mask: $1F00; Bits: 5; Run: 8), (Code: $1400; Mask: $1F00; Bits: 5; Run: 9),
    (Code: $0700; Mask: $1F00; Bits: 5; Run: 10), (Code: $0800; Mask: $1F00; Bits: 5; Run: 11),
    (Code: $0400; Mask: $1F80; Bits: 6; Run: 12), (Code: $0180; Mask: $1F80; Bits: 6; Run: 13),
    (Code: $1A00; Mask: $1F80; Bits: 6; Run: 14), (Code: $1A80; Mask: $1F80; Bits: 6; Run: 15),
    (Code: $1500; Mask: $1F80; Bits: 6; Run: 16), (Code: $1580; Mask: $1F80; Bits: 6; Run: 17),
    (Code: $09C0; Mask: $1FC0; Bits: 7; Run: 18), (Code: $0300; Mask: $1FC0; Bits: 7; Run: 19),
    (Code: $0200; Mask: $1FC0; Bits: 7; Run: 20), (Code: $05C0; Mask: $1FC0; Bits: 7; Run: 21),
    (Code: $00C0; Mask: $1FC0; Bits: 7; Run: 22), (Code: $0100; Mask: $1FC0; Bits: 7; Run: 23),
    (Code: $0A00; Mask: $1FC0; Bits: 7; Run: 24), (Code: $0AC0; Mask: $1FC0; Bits: 7; Run: 25),
    (Code: $04C0; Mask: $1FC0; Bits: 7; Run: 26), (Code: $0900; Mask: $1FC0; Bits: 7; Run: 27),
    (Code: $0600; Mask: $1FC0; Bits: 7; Run: 28), (Code: $0040; Mask: $1FE0; Bits: 8; Run: 29),
    (Code: $0060; Mask: $1FE0; Bits: 8; Run: 30), (Code: $0340; Mask: $1FE0; Bits: 8; Run: 31),
    (Code: $0360; Mask: $1FE0; Bits: 8; Run: 32), (Code: $0240; Mask: $1FE0; Bits: 8; Run: 33),
    (Code: $0260; Mask: $1FE0; Bits: 8; Run: 34), (Code: $0280; Mask: $1FE0; Bits: 8; Run: 35),
    (Code: $02A0; Mask: $1FE0; Bits: 8; Run: 36), (Code: $02C0; Mask: $1FE0; Bits: 8; Run: 37),
    (Code: $02E0; Mask: $1FE0; Bits: 8; Run: 38), (Code: $0500; Mask: $1FE0; Bits: 8; Run: 39),
    (Code: $0520; Mask: $1FE0; Bits: 8; Run: 40), (Code: $0540; Mask: $1FE0; Bits: 8; Run: 41),
    (Code: $0560; Mask: $1FE0; Bits: 8; Run: 42), (Code: $0580; Mask: $1FE0; Bits: 8; Run: 43),
    (Code: $05A0; Mask: $1FE0; Bits: 8; Run: 44), (Code: $0080; Mask: $1FE0; Bits: 8; Run: 45),
    (Code: $00A0; Mask: $1FE0; Bits: 8; Run: 46), (Code: $0140; Mask: $1FE0; Bits: 8; Run: 47),
    (Code: $0160; Mask: $1FE0; Bits: 8; Run: 48), (Code: $0A40; Mask: $1FE0; Bits: 8; Run: 49),
    (Code: $0A60; Mask: $1FE0; Bits: 8; Run: 50), (Code: $0A80; Mask: $1FE0; Bits: 8; Run: 51),
    (Code: $0AA0; Mask: $1FE0; Bits: 8; Run: 52), (Code: $0480; Mask: $1FE0; Bits: 8; Run: 53),
    (Code: $04A0; Mask: $1FE0; Bits: 8; Run: 54), (Code: $0B00; Mask: $1FE0; Bits: 8; Run: 55),
    (Code: $0B20; Mask: $1FE0; Bits: 8; Run: 56), (Code: $0B40; Mask: $1FE0; Bits: 8; Run: 57),
    (Code: $0B60; Mask: $1FE0; Bits: 8; Run: 58), (Code: $0940; Mask: $1FE0; Bits: 8; Run: 59),
    (Code: $0960; Mask: $1FE0; Bits: 8; Run: 60), (Code: $0640; Mask: $1FE0; Bits: 8; Run: 61),
    (Code: $0660; Mask: $1FE0; Bits: 8; Run: 62));
  WhiteLastCode: word = $0680;
  WhiteLastMask: word = $1FE0;
  WhiteLastBits: byte = 8;
  WhiteLastRun: word = 63;
  FaxBlackMakeup: array[0..25] of TFaxRun = (
    (Code: $0078; Mask: $1FF8; Bits: 10; Run: 0), (Code: $0190; Mask: $1FFE; Bits: 12; Run: 1),
    (Code: $0192; Mask: $1FFE; Bits: 12; Run: 2), (Code: $00B6; Mask: $1FFE; Bits: 12; Run: 3),
    (Code: $0066; Mask: $1FFE; Bits: 12; Run: 4), (Code: $0068; Mask: $1FFE; Bits: 12; Run: 5),
    (Code: $006A; Mask: $1FFE; Bits: 12; Run: 6), (Code: $006C; Mask: $1FFF; Bits: 13; Run: 7),
    (Code: $006D; Mask: $1FFF; Bits: 13; Run: 8), (Code: $004A; Mask: $1FFF; Bits: 13; Run: 9),
    (Code: $004B; Mask: $1FFF; Bits: 13; Run: 10), (Code: $004C; Mask: $1FFF; Bits: 13; Run: 11),
    (Code: $004D; Mask: $1FFF; Bits: 13; Run: 12), (Code: $0072; Mask: $1FFF; Bits: 13; Run: 13),
    (Code: $0073; Mask: $1FFF; Bits: 13; Run: 14), (Code: $0074; Mask: $1FFF; Bits: 13; Run: 15),
    (Code: $0075; Mask: $1FFF; Bits: 13; Run: 16), (Code: $0076; Mask: $1FFF; Bits: 13; Run: 17),
    (Code: $0077; Mask: $1FFF; Bits: 13; Run: 18), (Code: $0052; Mask: $1FFF; Bits: 13; Run: 19),
    (Code: $0053; Mask: $1FFF; Bits: 13; Run: 20), (Code: $0054; Mask: $1FFF; Bits: 13; Run: 21),
    (Code: $0055; Mask: $1FFF; Bits: 13; Run: 22), (Code: $005A; Mask: $1FFF; Bits: 13; Run: 23),
    (Code: $005B; Mask: $1FFF; Bits: 13; Run: 24), (Code: $0064; Mask: $1FFF; Bits: 13; Run: 25));
  BlackLastCodeLo: byte = $65;
  BlackCodeBase: word = $FF00;
  BlackMaskBase: word = $0D1F;
  BlackBitsBase: byte = 26;
  BlackTermBase: word = 0;
  FaxBlackTerm: array[0..63] of TFaxRun = (
    (Code: $01B8; Mask: $1FF8; Bits: 10; Run: 0), (Code: $0800; Mask: $1C00; Bits: 3; Run: 1),
    (Code: $1800; Mask: $1800; Bits: 2; Run: 2), (Code: $1000; Mask: $1800; Bits: 2; Run: 3),
    (Code: $0C00; Mask: $1C00; Bits: 3; Run: 4), (Code: $0600; Mask: $1E00; Bits: 4; Run: 5),
    (Code: $0400; Mask: $1E00; Bits: 4; Run: 6), (Code: $0300; Mask: $1F00; Bits: 5; Run: 7),
    (Code: $0280; Mask: $1F80; Bits: 6; Run: 8), (Code: $0200; Mask: $1F80; Bits: 6; Run: 9),
    (Code: $0100; Mask: $1FC0; Bits: 7; Run: 10), (Code: $0140; Mask: $1FC0; Bits: 7; Run: 11),
    (Code: $01C0; Mask: $1FC0; Bits: 7; Run: 12), (Code: $0080; Mask: $1FE0; Bits: 8; Run: 13),
    (Code: $00E0; Mask: $1FE0; Bits: 8; Run: 14), (Code: $0180; Mask: $1FF0; Bits: 9; Run: 15),
    (Code: $00B8; Mask: $1FF8; Bits: 10; Run: 16), (Code: $00C0; Mask: $1FF8; Bits: 10; Run: 17),
    (Code: $0040; Mask: $1FF8; Bits: 10; Run: 18), (Code: $019C; Mask: $1FFC; Bits: 11; Run: 19),
    (Code: $01A0; Mask: $1FFC; Bits: 11; Run: 20), (Code: $01B0; Mask: $1FFC; Bits: 11; Run: 21),
    (Code: $00DC; Mask: $1FFC; Bits: 11; Run: 22), (Code: $00A0; Mask: $1FFC; Bits: 11; Run: 23),
    (Code: $005C; Mask: $1FFC; Bits: 11; Run: 24), (Code: $0060; Mask: $1FFC; Bits: 11; Run: 25),
    (Code: $0194; Mask: $1FFE; Bits: 12; Run: 26), (Code: $0196; Mask: $1FFE; Bits: 12; Run: 27),
    (Code: $0198; Mask: $1FFE; Bits: 12; Run: 28), (Code: $019A; Mask: $1FFE; Bits: 12; Run: 29),
    (Code: $00D0; Mask: $1FFE; Bits: 12; Run: 30), (Code: $00D2; Mask: $1FFE; Bits: 12; Run: 31),
    (Code: $00D4; Mask: $1FFE; Bits: 12; Run: 32), (Code: $00D6; Mask: $1FFE; Bits: 12; Run: 33),
    (Code: $01A4; Mask: $1FFE; Bits: 12; Run: 34), (Code: $01A6; Mask: $1FFE; Bits: 12; Run: 35),
    (Code: $01A8; Mask: $1FFE; Bits: 12; Run: 36), (Code: $01AA; Mask: $1FFE; Bits: 12; Run: 37),
    (Code: $01AC; Mask: $1FFE; Bits: 12; Run: 38), (Code: $01AE; Mask: $1FFE; Bits: 12; Run: 39),
    (Code: $00D8; Mask: $1FFE; Bits: 12; Run: 40), (Code: $00DA; Mask: $1FFE; Bits: 12; Run: 41),
    (Code: $01B4; Mask: $1FFE; Bits: 12; Run: 42), (Code: $01B6; Mask: $1FFE; Bits: 12; Run: 43),
    (Code: $00A8; Mask: $1FFE; Bits: 12; Run: 44), (Code: $00AA; Mask: $1FFE; Bits: 12; Run: 45),
    (Code: $00AC; Mask: $1FFE; Bits: 12; Run: 46), (Code: $00AE; Mask: $1FFE; Bits: 12; Run: 47),
    (Code: $00C8; Mask: $1FFE; Bits: 12; Run: 48), (Code: $00CA; Mask: $1FFE; Bits: 12; Run: 49),
    (Code: $00A4; Mask: $1FFE; Bits: 12; Run: 50), (Code: $00A6; Mask: $1FFE; Bits: 12; Run: 51),
    (Code: $0048; Mask: $1FFE; Bits: 12; Run: 52), (Code: $006E; Mask: $1FFE; Bits: 12; Run: 53),
    (Code: $0070; Mask: $1FFE; Bits: 12; Run: 54), (Code: $004E; Mask: $1FFE; Bits: 12; Run: 55),
    (Code: $0050; Mask: $1FFE; Bits: 12; Run: 56), (Code: $00B0; Mask: $1FFE; Bits: 12; Run: 57),
    (Code: $00B2; Mask: $1FFE; Bits: 12; Run: 58), (Code: $0056; Mask: $1FFE; Bits: 12; Run: 59),
    (Code: $0058; Mask: $1FFE; Bits: 12; Run: 60), (Code: $00B4; Mask: $1FFE; Bits: 12; Run: 61),
    (Code: $00CC; Mask: $1FFE; Bits: 12; Run: 62), (Code: $00CE; Mask: $1FFE; Bits: 12; Run: 63));
  PcxINum8: word = 2;
  PcxINum9: word = 8190;
  PcxILong: longint = 12;
  PcxINum10: word = 255;
  PcxINum11: word = 65535;
  PcxINum12: word = 65535;
  PcxIFlag3: byte = 0;
  PcxIFlag4: byte = 0;
  PcxINum13: word = 0;
  PcxINum14: word = 0;
  PcxINum15: word = 0;
  PcxILong2: longint = 0;
  PcxILong3: longint = 0;
  PcxINum16: word = 0;
  PcxINum17: word = 0;
  PcxINum18: word = 0;
  PcxILong4: longint = 0;
  UtilFlag: byte = 0;
  EmsOption: array[1..6] of char = 'ïNOEMS';
  DialFlag: byte = 0;
  StarFlag: byte = 0;
  KeysFlag: byte = 0;
  UtilNum: word = 0;
  UtilNum2: word = 40960;
  FossFlag: byte = 3;
  FossFlag2: byte = 128;
  FileNum: word = 0;
  FileNum2: word = 0;
  UINum: word = 0;
  UIFlag: byte = 0;
  UIFlag2: byte = 0;
  HostNum: word = 0;
  NumFLong: longint = 0;
  XferNum: word = 0;
  FileNum3: word = 0;
  FidoFlag3: byte = 0;
  FidoFlag4: byte = 0;
  XferLong: longint = 0;
  XferLong2: longint = 0;
  XferLong3: longint = 0;
  XferNum2: word = 0;
  XferNum3: word = 0;
  XferLong4: longint = 0;
  XferLong5: longint = 0;
  XferNum4: word = 65535;
  DirectionNames: array[0..1] of string[9] = ('sent', 'rcvd');
  XferFlag: byte = 0;
  WeekdayCodes: array[0..6] of string[2] = ('', 'MO', 'TU', 'WE', 'TH', 'FR', 'SA');
  ArchiveTypes: array[0..11] of string[3] = (
    'SU', 'ARC', 'ARJ', 'ZIP', 'LHA',
    'LZH', 'DWC', 'SQZ', 'ZOO', 'PAK',
    'HYP', 'EXE');
  UartNames: array[0..4] of string[11] = ('No UART', '8250B', '8250A/16450', '16550', '16550A');
  PortAddresses: array[0..7] of word = ($03F8, $02F8, $03E8, $02E8, $4220, $4228, $5220, $5228);
  PortIrqs: array[0..7] of TSetting = (4, 3, 4, 3, 3, 3, 3, 3);
  PortControls: array[0..3] of TSetting = (12, 11, 12, 11);
  UartControls: array[0..3] of TSetting = (11, 11, 11, 11);
  InfoNum: word = 12832;
  InfoNum2: word = 12840;
  UartNum: word = 771;
  InfoLong3: longint = 65538827;
  UartNum2: word = 744;
  PortVectors: array[0..3] of TSetting = (4, 3, 12, 11);
  UartFlag: byte = 0;
  UartOffsets: array[0..7] of TSetting = (8, 24, 40, 56, 0, 0, 1, 2);
  UartCascade: array[0..2] of TSetting = (3, 0, 4);
  UartFlag2: byte = 1;
  UartFlag3: byte = 193;
  UartNum3: word = 0;
  UartNum4: word = 240;
  AsciNum: word = 0;
  AsciNum2: word = 0;
  AsciFlag: byte = 13;
  AsciNum3: word = 1092;
  AsciiDelay: array[0..2] of TSetting = (60, 0, 0);
  KermFlag: byte = 4;
  KermNum: word = 9728;
  KermNum2: word = 20;
  KermNum3: word = 1000;
  KermitRetries: array[0..2] of TSetting = (5, 0, 0);
  KermFlag2: byte = 80;
  KermitLocal: array[1..15] of char = #5#0#0#13'#Y1~'#0#0#0#0#0#0#0;
  KermitRemote: array[1..15] of char = 'P'#5#0#0#13'# 1 '#0#0#0#0#0#0;
  KermitStates: array[0..4] of TSetting = (0, 1, 2, 5, 0);
  KermFlag3: byte = 0;
  KermFlag4: byte = 0;
  KermitWait: array[0..2] of TSetting = (3, 4, 5);
  KermFlag5: byte = 0;
  KermitReply: array[0..2] of TSetting = (3, 4, 5);
  KermitSend: array[0..3] of TSetting = (0, 3, 4, 5);
  KermitRecv: array[0..3] of TSetting = (0, 3, 4, 5);
  KermitEnd: array[0..4] of TSetting = (0, 3, 4, 5, 0);
  XferFlag2: byte = 0;
  XferFlag3: byte = 1;
  FidoFlag5: byte = 1;
  XferFlag4: byte = 0;
  ZmodNum: word = 364;
  ZmodNum2: word = 18;
  ZmodNum3: word = 364;
  ZmodNum4: word = 3;
  ZmodNum5: word = 0;
  ZmodNum6: word = 20;
  ZmodemBlocks: array[0..1] of word = ($0400, $2000);
  ZmodemWindows: array[0..1] of word = ($0800, $4000);
  ZmodemHex: array[1..16] of char = '0123456789abcdef';
  ZmodNum7: word = 0;
  ZmodFlag: byte = 0;
  ZmodemState: array[0..2] of TSetting = (0, 0, 0);
  ZmodFlag2: byte = 0;
  ZmodFlag3: byte = 0;
  ZmodemReceive: array[1..4] of char = 'rz'#13#0;
  ZmodNum8: word = 0;
  ZmodNum9: word = 0;
  YmodFlag: byte = 0;
  YmodNum: word = 0;
  YmodemState: array[0..2] of TSetting = (0, 0, 0);
  YmodFlag2: byte = 5;
  XmodNum: word = 182;
  YmodNum2: word = 5;
  YmodemDelay: array[0..2] of TSetting = (232, 3, 0);
  XmodemRetries: array[0..1] of TSetting = (5, 3);
  XmodemChecks: array[0..1] of TSetting = (4, 2);
  XmodemLimits: array[0..1] of TSetting = (4, 0);
  XmodNum5: word = 0;
  AbsPFlag: byte = 26;
  AbsPFlag2: byte = 0;
  ZmodFlag4: byte = 9;
  XferLong6: longint = $E0000000;
  XferFlag5: byte = 0;
  BlockProtocols: array[0..5] of string[10] = (
    'Xmodem', 'XmodemCRC', 'Xmodem1K', 'Xmodem1KG', 'Ymodem',
    'YmodemG');
  OtherProtocols: array[0..5] of string[10] = ('Zmodem', 'Kermit', 'Ascii', 'ZedZap', 'UserProt2', 'UserProt3');
  OctalDigits: array[1..4] of char = '0123';
  OctalWeights: array[1..4] of char = '4567';
  OctalPowers: array[0..9] of longint = (1, 8, 64, 512, 4096, 32768, 262144, 2097152, 16777216, 134217728);
  AbsPNum: word = 255;
  StarNum: word = 0;
  PhonNum: word = 188;
  PhonFlag: byte = 0;
  PhoneKeys: array[1..23] of char = #0'SPDUWOTXF'#0'A'#0#0'L'#0#0#0'N'#0#0#0#0;
  StarNum2: word = 1;
  StarLong: longint = 0;
  LogiNum: word = 0;
  UtilNum3: word = 0;
  EmulLong: longint = 0;
  EmulNum: word = 0;
  EmulFlag: byte = 0;
  EmulFlag2: byte = 0;
  EmulFlag3: byte = 1;
  EmulFlag4: byte = 0;
  EmulFlag5: byte = 1;
  EmulFlag6: byte = 0;
  TabStops: array[0..16] of TBitMask = (
    $00, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02,
    $02, $02, $02, $02, $02);
  EmulFlag7: byte = 0;
  EmulNum2: word = 0;
  EmulNum3: word = 0;
  SounNum: word = 0;
  SounNum2: word = 0;
  SounNum3: word = 1;
  SounNum4: word = 65535;
  { Speaker frequencies in semitone order. }
  SpeakerHz: array[0..96] of word = (
    1, 33, 35, 37, 39, 41, 44, 46,
    49, 52, 55, 58, 62, 65, 69, 73,
    78, 82, 87, 93, 98, 104, 110, 117,
    123, 131, 139, 147, 156, 165, 175, 185,
    196, 208, 220, 233, 247, 262, 277, 294,
    311, 330, 349, 370, 392, 415, 440, 466,
    494, 523, 554, 587, 622, 659, 698, 740,
    784, 831, 880, 932, 987, 1047, 1109, 1175,
    1245, 1329, 1397, 1480, 1568, 1661, 1760, 1865,
    1976, 2093, 2217, 2349, 2489, 2637, 2794, 2960,
    3136, 3322, 3520, 3729, 3951, 4186, 4435, 4699,
    4978, 5274, 5588, 5920, 6272, 6645, 7040, 7459,
    7902);
  NoteNumbers: array[0..13] of TSetting = (10, 11, 12, 1, 1, 2, 3, 4, 5, 6, 6, 7, 8, 9);
  OplPorts: array[0..1] of word = ($0388, $0389);
  EmulFlag8: byte = 3;
  DialFlag2: byte = 25;
  DialFlag3: byte = 80;
  SetuFlag: byte = 3;
  EmulFlag9: byte = 0;
  UtilFlag2: byte = 0;
  UtilFlag3: byte = 1;
  KeysFlag2: byte = 1;
  UtilFlag4: byte = 1;
  UtilFlag5: byte = 0;
  SounFlag: byte = 0;
  EmulFlag10: byte = 0;
  AvtPrefix: array[1..4] of char = #5'AVT';
  AvtReply: array[1..2] of char = '1'#13;
  AvtSpace: string[75] = '';
  RegILong: longint = 0;
  CpuNames: array[0..10] of string[10] = (
    '8088', '8086', 'NEC V20', 'NEC V30', '80188',
    '80186', '80286', '80386', '80486sx', '80486',
    'Pentium');
  CpuNameEnd: char = #0;
  UINum2: word = 0;
  UIFlag3: byte = 0;
  UIFlag4: byte = 0;
  UINum3: word = 0;
  UIFlag5: byte = 0;
  UIFlag6: byte = 0;
  UINum4: word = 0;
  UIFlag7: byte = 0;
  UIFlag8: byte = 0;
  UINum5: word = 0;
  UtilLong: longint = 268435575;
  PortFlag: byte = 128;
  ParityOptions: byte = $00;
  ParityNames: array[0..4] of string[5] = ('None', 'Odd', 'Even', 'Mark', 'Space');
  DigiFlag: byte = 17;
  DigiFlag2: byte = 19;
  UartDefaults: array[0..9] of TSetting = (2, 0, 8, 1, 119, 0, 0, 8, 30, 8);
  { CRC-32, least significant bit first. }
  Crc32Table: array[0..255] of longint = (
    $00000000, $77073096, $EE0E612C, $990951BA, $076DC419, $706AF48F,
    $E963A535, $9E6495A3, $0EDB8832, $79DCB8A4, $E0D5E91E, $97D2D988,
    $09B64C2B, $7EB17CBD, $E7B82D07, $90BF1D91, $1DB71064, $6AB020F2,
    $F3B97148, $84BE41DE, $1ADAD47D, $6DDDE4EB, $F4D4B551, $83D385C7,
    $136C9856, $646BA8C0, $FD62F97A, $8A65C9EC, $14015C4F, $63066CD9,
    $FA0F3D63, $8D080DF5, $3B6E20C8, $4C69105E, $D56041E4, $A2677172,
    $3C03E4D1, $4B04D447, $D20D85FD, $A50AB56B, $35B5A8FA, $42B2986C,
    $DBBBC9D6, $ACBCF940, $32D86CE3, $45DF5C75, $DCD60DCF, $ABD13D59,
    $26D930AC, $51DE003A, $C8D75180, $BFD06116, $21B4F4B5, $56B3C423,
    $CFBA9599, $B8BDA50F, $2802B89E, $5F058808, $C60CD9B2, $B10BE924,
    $2F6F7C87, $58684C11, $C1611DAB, $B6662D3D, $76DC4190, $01DB7106,
    $98D220BC, $EFD5102A, $71B18589, $06B6B51F, $9FBFE4A5, $E8B8D433,
    $7807C9A2, $0F00F934, $9609A88E, $E10E9818, $7F6A0DBB, $086D3D2D,
    $91646C97, $E6635C01, $6B6B51F4, $1C6C6162, $856530D8, $F262004E,
    $6C0695ED, $1B01A57B, $8208F4C1, $F50FC457, $65B0D9C6, $12B7E950,
    $8BBEB8EA, $FCB9887C, $62DD1DDF, $15DA2D49, $8CD37CF3, $FBD44C65,
    $4DB26158, $3AB551CE, $A3BC0074, $D4BB30E2, $4ADFA541, $3DD895D7,
    $A4D1C46D, $D3D6F4FB, $4369E96A, $346ED9FC, $AD678846, $DA60B8D0,
    $44042D73, $33031DE5, $AA0A4C5F, $DD0D7CC9, $5005713C, $270241AA,
    $BE0B1010, $C90C2086, $5768B525, $206F85B3, $B966D409, $CE61E49F,
    $5EDEF90E, $29D9C998, $B0D09822, $C7D7A8B4, $59B33D17, $2EB40D81,
    $B7BD5C3B, $C0BA6CAD, $EDB88320, $9ABFB3B6, $03B6E20C, $74B1D29A,
    $EAD54739, $9DD277AF, $04DB2615, $73DC1683, $E3630B12, $94643B84,
    $0D6D6A3E, $7A6A5AA8, $E40ECF0B, $9309FF9D, $0A00AE27, $7D079EB1,
    $F00F9344, $8708A3D2, $1E01F268, $6906C2FE, $F762575D, $806567CB,
    $196C3671, $6E6B06E7, $FED41B76, $89D32BE0, $10DA7A5A, $67DD4ACC,
    $F9B9DF6F, $8EBEEFF9, $17B7BE43, $60B08ED5, $D6D6A3E8, $A1D1937E,
    $38D8C2C4, $4FDFF252, $D1BB67F1, $A6BC5767, $3FB506DD, $48B2364B,
    $D80D2BDA, $AF0A1B4C, $36034AF6, $41047A60, $DF60EFC3, $A867DF55,
    $316E8EEF, $4669BE79, $CB61B38C, $BC66831A, $256FD2A0, $5268E236,
    $CC0C7795, $BB0B4703, $220216B9, $5505262F, $C5BA3BBE, $B2BD0B28,
    $2BB45A92, $5CB36A04, $C2D7FFA7, $B5D0CF31, $2CD99E8B, $5BDEAE1D,
    $9B64C2B0, $EC63F226, $756AA39C, $026D930A, $9C0906A9, $EB0E363F,
    $72076785, $05005713, $95BF4A82, $E2B87A14, $7BB12BAE, $0CB61B38,
    $92D28E9B, $E5D5BE0D, $7CDCEFB7, $0BDBDF21, $86D3D2D4, $F1D4E242,
    $68DDB3F8, $1FDA836E, $81BE16CD, $F6B9265B, $6FB077E1, $18B74777,
    $88085AE6, $FF0F6A70, $66063BCA, $11010B5C, $8F659EFF, $F862AE69,
    $616BFFD3, $166CCF45, $A00AE278, $D70DD2EE, $4E048354, $3903B3C2,
    $A7672661, $D06016F7, $4969474D, $3E6E77DB, $AED16A4A, $D9D65ADC,
    $40DF0B66, $37D83BF0, $A9BCAE53, $DEBB9EC5, $47B2CF7F, $30B5FFE9,
    $BDBDF21C, $CABAC28A, $53B39330, $24B4A3A6, $BAD03605, $CDD70693,
    $54DE5729, $23D967BF, $B3667A2E, $C4614AB8, $5D681B02, $2A6F2B94,
    $B40BBE37, $C30C8EA1, $5A05DF1B, $2D02EF8D);
  { CRC-16, polynomial $1021. }
  Crc16Table: array[0..255] of word = (
    $0000, $1021, $2042, $3063, $4084, $50A5, $60C6, $70E7,
    $8108, $9129, $A14A, $B16B, $C18C, $D1AD, $E1CE, $F1EF,
    $1231, $0210, $3273, $2252, $52B5, $4294, $72F7, $62D6,
    $9339, $8318, $B37B, $A35A, $D3BD, $C39C, $F3FF, $E3DE,
    $2462, $3443, $0420, $1401, $64E6, $74C7, $44A4, $5485,
    $A56A, $B54B, $8528, $9509, $E5EE, $F5CF, $C5AC, $D58D,
    $3653, $2672, $1611, $0630, $76D7, $66F6, $5695, $46B4,
    $B75B, $A77A, $9719, $8738, $F7DF, $E7FE, $D79D, $C7BC,
    $48C4, $58E5, $6886, $78A7, $0840, $1861, $2802, $3823,
    $C9CC, $D9ED, $E98E, $F9AF, $8948, $9969, $A90A, $B92B,
    $5AF5, $4AD4, $7AB7, $6A96, $1A71, $0A50, $3A33, $2A12,
    $DBFD, $CBDC, $FBBF, $EB9E, $9B79, $8B58, $BB3B, $AB1A,
    $6CA6, $7C87, $4CE4, $5CC5, $2C22, $3C03, $0C60, $1C41,
    $EDAE, $FD8F, $CDEC, $DDCD, $AD2A, $BD0B, $8D68, $9D49,
    $7E97, $6EB6, $5ED5, $4EF4, $3E13, $2E32, $1E51, $0E70,
    $FF9F, $EFBE, $DFDD, $CFFC, $BF1B, $AF3A, $9F59, $8F78,
    $9188, $81A9, $B1CA, $A1EB, $D10C, $C12D, $F14E, $E16F,
    $1080, $00A1, $30C2, $20E3, $5004, $4025, $7046, $6067,
    $83B9, $9398, $A3FB, $B3DA, $C33D, $D31C, $E37F, $F35E,
    $02B1, $1290, $22F3, $32D2, $4235, $5214, $6277, $7256,
    $B5EA, $A5CB, $95A8, $8589, $F56E, $E54F, $D52C, $C50D,
    $34E2, $24C3, $14A0, $0481, $7466, $6447, $5424, $4405,
    $A7DB, $B7FA, $8799, $97B8, $E75F, $F77E, $C71D, $D73C,
    $26D3, $36F2, $0691, $16B0, $6657, $7676, $4615, $5634,
    $D94C, $C96D, $F90E, $E92F, $99C8, $89E9, $B98A, $A9AB,
    $5844, $4865, $7806, $6827, $18C0, $08E1, $3882, $28A3,
    $CB7D, $DB5C, $EB3F, $FB1E, $8BF9, $9BD8, $ABBB, $BB9A,
    $4A75, $5A54, $6A37, $7A16, $0AF1, $1AD0, $2AB3, $3A92,
    $FD2E, $ED0F, $DD6C, $CD4D, $BDAA, $AD8B, $9DE8, $8DC9,
    $7C26, $6C07, $5C64, $4C45, $3CA2, $2C83, $1CE0, $0CC1,
    $EF1F, $FF3E, $CF5D, $DF7C, $AF9B, $BFBA, $8FD9, $9FF8,
    $6E17, $7E36, $4E55, $5E74, $2E93, $3EB2, $0ED1, $1EF0);
  DateNum: word = 1900;
  { DOS case conversion for characters 128 through 165. }
  DosUpper: array[1..38] of char = 'ÄöEAéAèÄEEEIIIéèêííOôOUUYôöõúùûüAIOU••';
  DosLower: array[1..38] of char = 'áÅÇÉÑÖÜáàâäãåçÑÜÇëëìîïñóòîÅõúùûü†°¢£§§';
  CaseFlags: array[0..31] of TBitMask = (
    $01, $00, $00, $00, $00, $00, $00, $04, $00, $00, $00, $10,
    $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00,
    $00, $00, $00, $00, $00, $00, $00, $00);
  ProtocolChars: array[0..31] of TBitMask = (
    $00, $00, $00, $00, $00, $00, $FF, $03, $7E, $00, $00, $00,
    $7E, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00,
    $00, $00, $00, $00, $00, $00, $00, $00);
  ConfigChars: array[0..31] of TBitMask = (
    $00, $00, $00, $00, $00, $00, $FF, $03, $00, $00, $00, $00,
    $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00,
    $00, $00, $00, $00, $00, $00, $00, $00);
  AllChars: array[0..31] of TBitMask = (
    $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF,
    $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF,
    $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF);
  UtilityChars: array[0..31] of TBitMask = (
    $FF, $FF, $FF, $FF, $05, $8C, $00, $FC, $00, $00, $00, $38,
    $00, $00, $00, $28, $00, $00, $00, $00, $00, $00, $00, $00,
    $00, $00, $00, $00, $00, $00, $00, $00);
  ModemChars: array[0..31] of TBitMask = (
    $FF, $FF, $FF, $FF, $05, $10, $00, $F8, $00, $00, $00, $00,
    $00, $00, $00, $28, $00, $00, $00, $00, $00, $00, $00, $00,
    $00, $00, $00, $00, $00, $00, $00, $00);
  UIFlag9: byte = 0;
  KeysFlag3: byte = 1;
  RegFFlag: byte = 0;
  DialFlag4: byte = 0;
  HelpLine: string[79] = '';
  HelpTopic: string[21] = '';
  WindowWork: string[41] = '';
  HelpNum: word = 1;
  HelpNum2: word = 1;
  WinPFlag: byte = 176;
  SetuFlag2: byte = 113;
  WinPFlag2: byte = 1;
  WinPFlag3: byte = 1;
  WinPFlag4: byte = 1;
  WinPFlag5: byte = 20;
  KeysFlag4: byte = 1;
  DialFlag5: byte = 1;
  InfoFlag: byte = 0;
  PhonFlag2: byte = 1;
  LastKey: byte = 0;                                       { Most recent keystroke }
  PhonFlag3: byte = 0;
  SetuNum: word = 0;
  WinPFlag6: byte = 1;
  HelpFlag: byte = 0;
  DialFlag6: byte = 1;
  ConfFlag: byte = 1;
  PhonFlag4: byte = 80;
  PhonFlag5: byte = 1;
  WinPFlag7: byte = 0;
  ConfFlag2: byte = 0;
  KeyIFlag: byte = 0;
  KeyIFlag2: byte = 0;
  DialNum: word = 0;
  StarFlag2: byte = 0;
  KeysFlag5: byte = 0;
  SetuNum2: word = 0;
  UINum6: word = 0;
  ConfFlag3: byte = 32;
  ConfFlag4: byte = 32;
  ConfFlag5: byte = 32;
  ConfFlag6: byte = 32;
  UIFlag10: byte = 32;
  UIFlag11: byte = 32;
  XferFlag6: byte = 32;
  XferFlag7: byte = 32;
  FidoFlag6: byte = 32;
  PhonFlag6: byte = 32;
  PhonNum2: word = 32;
  WindFlag: byte = 8;
  WindFlag2: byte = 32;
  WindFlag3: byte = 32;
  WindFlag4: byte = 32;
  WindFlag5: byte = 32;
  WindFlag6: byte = 32;
  WindFlag7: byte = 32;
  WindFlag8: byte = 32;
  FrameBlanks: char = #32;
  EmptyFrames: array[0..6] of string[8] = (
    '        ', '        ', '        ', '        ', '        ',
    '        ', '        ');
  Frames437: array[0..7] of string[8] = (
    '        ', '⁄ø¿Ÿƒ≥√¥', '…ª»ºÕ∫Ãπ', '’∏‘æÕ≥∆µ', '÷∑”Ωƒ∫«∂',
    '****-|||', 'ƒƒƒƒƒ √¥', 'ÕÕÕÕÕ ∆µ');
  Frames850: array[0..7] of string[8] = (
    '        ', '⁄ø¿Ÿƒ≥√¥', '…ª»ºÕ∫Ãπ', '⁄ø¿Ÿƒ≥√¥', '…ª»ºÕ∫Ãπ',
    '****-|||', 'ƒƒƒƒƒ √¥', 'ÕÕÕÕÕ Ãπ');
  DialNum2: word = 1;
  MousNum: word = 0;
  DefNum: word = 0;
  MousFlag: byte = 0;
  MousFlag2: byte = 0;
  SetuFlag3: byte = 0;
  DialFlag7: byte = 1;
  MouseKeys: array[0..7] of word = ($0001, $EF00, $EE00, $ED00, $EC00, $EB00, $EA00, $E900);
  MouseBitCount: array[0..7] of TSetting = (0, 1, 1, 2, 1, 2, 2, 3);
  MonthAbbrev: array[0..9] of string[3] = (
    '   ', 'Jan', 'Feb', 'Mar', 'Apr',
    'May', 'Jun', 'Jul', 'Aug', 'Sep');
  OctoberStart: array[1..2] of char = #3'O';
  MonthNames: array[1..2] of char = 'ct';
  LastMonths: array[0..1] of string[3] = ('Nov', 'Dec');
  LongMonths: array[0..10] of string[9] = (
    'January', 'February', 'March', 'April', 'May',
    'June', 'July', 'August', 'September', 'October',
    'November');
  DecemberName: array[1..10] of char = #8'December'#0;
  WeekdayNames: array[0..6] of string[9] = (
    'Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday',
    'Friday', 'Saturday');
  StarNum3: word = 0;
  CountryNumbers: array[0..48] of word = (
    33797, 1, 2, 3, 7, 20, 27, 30,
    31, 32, 33, 34, 36, 37, 39, 41,
    42, 43, 44, 45, 46, 47, 48, 49,
    52, 54, 55, 61, 64, 65, 66, 81,
    90, 91, 92, 298, 299, 351, 352, 353,
    354, 358, 359, 785, 852, 886, 965, 966,
    972);
  BlankField: array[1..6] of char = #5'     ';
  StarFlag3: byte = 255;
  StarFlag4: byte = 255;
  StarLong3: longint = $FFFFFFFF;
  PortFlag2: byte = 0;
  PortFlag3: byte = 0;
  StarFlag5: byte = 0;
  { PC scan codes for A through Z. }
  LetterScans: array[0..26] of TSetting = (
    0, 30, 48, 46, 32, 18, 33, 34, 35, 23, 36, 37,
    38, 50, 49, 24, 25, 16, 19, 31, 20, 22, 47, 17,
    45, 21, 44);
  DeviceNames: array[0..3] of string[13] = ('No device', 'UART/Serial', 'Interrupt 14h', 'Fossil');
  DigiName: string[9] = 'Digiboard';
  BaudRates: array[0..15] of longint = (
    0, 110, 150, 244, 300, 600, 1200, 1800,
    2000, 2400, 3600, 4800, 7200, 9600, 19200, 38400);
  HighSpeed: longint = 57600;
  ConfFlag7: byte = 0;
  UtilFlag6: byte = 194;
  ConnectRates: word = 1;
  ModemRates: array[0..18] of longint = (
    300, 600, 1200, 2400, 4800, 7200, 9600, 12000,
    14400, 16800, 19200, 21600, 24000, 28800, 38400, 57600,
    64000, 115200, 128000);
  KeysNum: word = 0;
  SessionKeys: array[1..4] of char = 'J'#13#27' ';
  SessionRows: array[0..1] of TSetting = (25, 32);
  { Characters available in the keyboard editor. }
  KeyPalette: array[1..73] of char =
    'ABCDEFGHIJKLMNOPQRSTUVWXYZ 012345678' +
    '9 !"#$%&''()*+,-./:;<=>?@[\]_{|}~^'#0#0#0 +
    #0;
  KeySymbols: array[1..81] of char =
    #0#0'P ÄÅÇÉÑÖÜáàâäãåçéèêëíìîïñòôöõúùûü†' +
    '°¢£§•¶ß®©™´¨≠ÆØ‡·‚„‰ÂÊÁËÈÍÎÏÌÓÔÒÚÛÙ' +
    'ıˆ˜¯˘˙˚¸˝';
  KeyBorders: array[1..84] of char =
    '˛ N ∞±≤€‹ﬂ›ﬁ      ≈≥¥√¿Ÿƒ⁄ø¡¬      Œ' +
    '∫πÃ»ºÕ…ª À      ÿ≥µ∆‘æÕ’∏œ—      ◊∫∂' +
    '«”Ωƒ÷∑–“ '#0#0#0;
  StarNum4: word = 0;
  DefFlag: byte = 0;
  DefFlag2: byte = 1;
  OpCrNum: word = 1;
  DefFlag3: byte = 255;
  SetuFlag4: byte = 0;
  DefFlag4: byte = 32;
  OpCrFlag: byte = 39;
  DefFlag5: byte = 0;
  DefNum2: word = 47104;
  DefNum3: word = 45056;
  TimeNum: word = 64;
  VideoPageFlags: array[0..2] of TBitMask = ($00, $F0, $00);
var
  SwapSize: TByteArray2Form2;                                     { Amount to swap }
  DefNum4: TByteArray2Form2;
  SwapToEms: TByteArray1;                                         { Use expanded memory }
  SwapToDisk: TByteArray1;                                        { Use a temporary file }
  SwapToXms: TByteArray2Form2;                                    { Use extended memory }
  ExecNum2: TByteArray2Form2;
  ExecNum3: TByteArray2Form2;
  ExecNum4: TByteArray2Form2;
  ExecFlag2: TByteArray1;
  ExecBuf: TByteArray80;
  ExecBuf2: TByteArray5Form2;
  UIBuf3: TByteArray7Form2;
  FileBuf: TByteArray7Form2;
  UINum7: TByteArray2Form2;
  UINum8: TByteArray2Form2;
  UIFlag12: TByteArray1;
  UIFlag13: TByteArray1;
  FileBuf2: TByteArray1275;
  FileBuf3: TByteArray15;
  StarBuf3: TByteArray128Form2;
  FileNum4: TByteArray2Form2;
  FileNum5: TByteArray2Form2;
  AnsiNum: TByteArray2Form2;
  AnsiBuf: TByteArray256Form2;
  AnsiNum2: TByteArray2Form2;
  FidoLong: TByteArray4Form2;
  FidoFlag7: TByteArray1;
  FidoFlag8: TByteArray1;
  FidoFlag9: TByteArray1;
  FidoBuf3: TByteArray41;
  CdPlNum: TByteArray2Form2;
  EmsiNum: TByteArray2Form2;
  FidoLong2: TByteArray4Form2;
  EmsiBuf: TByteArray12Form2;
  IemsNum: TByteArray2Form2;
  IemsLong: TByteArray4Form2;
  EmsiNum2: TByteArray2Form2;
  IemsBuf2: TByteArray61;
  IemsBuf3: TByteArray61;
  IemsBuf4: TByteArray61;
  IemsBuf5: TByteArray61;
  IemsBuf6: TByteArray9;
  IemsBuf7: TByteArray62;
  IemsBuf8: TByteArray21Form2;
  IemsBuf9: TByteArray81Form2;
  PcxIFlag5: TByteArray1;
  PcxIBuf4: TByteArray4096;
  PcxINum19: TByteArray2Form2;
  PcxIBuf5: TByteArray128Form2;
  SwapBytes: TByteArray2Form2;                                    { Swap area size }
  DialNum3: TByteArray2Form2;
  ShellEntry: TByteArray4Form2;
  ShellExit: TByteArray4Form2;
  UINum9: TByteArray2Form2;
  StarFlag6: TByteArray1;
  UtilFlag7: TByteArray1;
  UtilBuf3: TByteArray253;
  UtilFlag8: TByteArray1;
  UtilBuf4: TByteArray133;
  DialFlag8: TByteArray1;
  MainNum: TByteArray2Form2;
  MainBuf: TByteArray256Form2;
  UIBuf4: TByteArray56;
  UIBuf5: TByteArray256Form2;
  UIBuf6: TByteArray256Form2;
  DialFlag9: TByteArray1;
  DialFlag10: TByteArray1;
  UtilBuf5: TByteArray134Form2;
  UtilBuf6: TByteArray134Form2;
  SetuBuf10: TByteArray6Form2;
  SetuBuf11: TByteArray5Form2;
  UIFlag14: TByteArray1;
  UIFlag15: TByteArray1;
  UIFlag16: TByteArray1;
  UIFlag17: TByteArray1;
  UIBuf7: TByteArray3Form2;
  DialNum4: TByteArray2Form2;
  NodeNum: TByteArray2Form2;
  UtilBuf7: TByteArray10Form2;
  UtilBuf8: TByteArray10Form2;
  NodeBuf: TByteArray10Form2;
  UtilBuf9: TByteArray10Form2;
  UtilBuf10: TByteArray10Form2;
  UtilBuf11: TByteArray10Form2;
  UtilBuf12: TByteArray10Form2;
  UtilBuf13: TByteArray9;
  DialFlag11: TByteArray1;
  KeysFlag6: TByteArray1;
  KeysFlag7: TByteArray1;
  KeysFlag8: TByteArray1;
  UtilFlag9: TByteArray1;
  UtilFlag10: TByteArray1;
  UIFlag18: TByteArray1;
  UtilNum4: TByteArray2Form2;
  DigiFlag3: TByteArray1;
  DigiFlag4: TByteArray1;
  DigiFlag5: TByteArray1;
  DigiFlag6: TByteArray1;
  DigiFlag7: TByteArray1;
  DigiFlag8: TByteArray1;
  DigiFlag9: TByteArray1;
  DigiBuf2: TByteArray11Form2;
  DigiNum: TByteArray2Form2;
  FossFlag3: TByteArray1;
  FossFlag4: TByteArray1;
  FossNum: TByteArray2Form2;
  FossNum2: TByteArray2Form2;
  FossBuf: TByteArray6Form2;
  FossLong: TByteArray4Form2;
  FossNum3: TByteArray2Form2;
  FossNum4: TByteArray2Form2;
  Int1Flag: TByteArray1;
  Int1Buf: TByteArray5Form2;
  Int1Buf2: TByteArray12Form2;
  FileFlag: TByteArray1;
  FileFlag2: TByteArray1;
  ExtPLong: TByteArray4Form2;
  ExtPLong2: TByteArray4Form2;
  ExtPLong3: TByteArray4Form2;
  FileBuf4: TByteArray98;
  FileBuf5: TByteArray14Form2;
  FileBuf6: TByteArray112;
  FileFlag3: TByteArray1;
  FileFlag4: TByteArray1;
  FileBuf7: TByteArray14Form2;
  FileBuf8: TByteArray14Form2;
  FileNum6: TByteArray2Form2;
  FileNum7: TByteArray2Form2;
  FileNum8: TByteArray2Form2;
  FileNum9: TByteArray2Form2;
  NumFNum: TByteArray2Form2;
  NumFNum2: TByteArray2Form2;
  NumFBuf: TByteArray12Form2;
  NumFLong2: TByteArray4Form2;
  HostLong: TByteArray4Form2;
  HostBuf3: TByteArray82;
  FidoLong3: TByteArray4Form2;
  FidoBuf4: TByteArray3Form2;
  XferFlag8: TByteArray1;
  XferFlag9: TByteArray1;
  XferFlag10: TByteArray1;
  XferBuf6: TByteArray8Form2;
  XferBuf7: TByteArray6Form2;
  XferBuf8: TByteArray6Form2;
  XferFlag11: TByteArray1;
  XferFlag12: TByteArray1;
  XferNum5: TByteArray2Form2;
  UartLong3: TByteArray4Form2;
  UartLong4: TByteArray4Form2;
  UartLong5: TByteArray4Form2;
  UartLong6: TByteArray4Form2;
  UartBuf3: TByteArray3Form2;
  UartBuf4: TByteArray5Form2;
  UartNum5: TByteArray2Form2;
  AbsPLong2: TByteArray4Form2;
  AbsPLong3: TByteArray4Form2;
  PhonFlag7: TByteArray1;
  PhonFlag8: TByteArray1;
  PhonFlag9: TByteArray1;
  PhonFlag10: TByteArray1;
  PhonBuf2: TByteArray21Form2;
  PhonFlag11: TByteArray1;
  PhonNum3: TByteArray2Form2;
  DialNum5: TByteArray2Form2;
  RegIFlag: TByteArray1;
  RegIFlag2: TByteArray1;
  RegINum: TByteArray2Form2;
  ComLong: TByteArray4Form2;
  TimeNum2: TByteArray2Form2;
  TimeLong: TByteArray4Form2;
  TimeLong2: TByteArray4Form2;
  FileBuf9: TByteArray44;
  FileFlag5: TByteArray1;
  FileFlag6: TByteArray1;
  FileNum10: TByteArray2Form2;
  FileNum11: TByteArray2Form2;
  FileLong: TByteArray4Form2;
  FileNum12: TByteArray2Form2;
  FileNum13: TByteArray2Form2;
  FileNum14: TByteArray2Form2;
  FileNum15: TByteArray2Form2;
  FileFlag7: TByteArray1;
  EmulFlag11: TByteArray1;
  EmulFlag12: TByteArray1;
  EmulFlag13: TByteArray1;
  EmulFlag14: TByteArray1;
  EmulFlag15: TByteArray1;
  EmulFlag16: TByteArray1;
  EmulFlag17: TByteArray1;
  EmulNum4: TByteArray2Form2;
  EmulFlag18: TByteArray1;
  EmulBuf3: TByteArray167;
  EmulBuf4: TByteArray28;
  EmulFlag19: TByteArray1;
  EmulFlag20: TByteArray1;
  EmulFlag21: TByteArray1;
  EmulFlag22: TByteArray1;
  EmulFlag23: TByteArray1;
  EmulFlag24: TByteArray1;
  EmulFlag25: TByteArray1;
  EmulFlag26: TByteArray1;
  EmulFlag27: TByteArray1;
  EmulFlag28: TByteArray1;
  EmulFlag29: TByteArray1;
  EmulFlag30: TByteArray1;
  EmulFlag31: TByteArray1;
  EmulFlag32: TByteArray1;
  EmulFlag33: TByteArray1;
  EmulFlag34: TByteArray1;
  EmulNum5: TByteArray2Form2;
  EmulFlag35: TByteArray1;
  EmulFlag36: TByteArray1;
  EmulFlag37: TByteArray1;
  EmulFlag38: TByteArray1;
  EmulFlag39: TByteArray1;
  EmulFlag40: TByteArray1;
  EmulFlag41: TByteArray1;
  EmulFlag42: TByteArray1;
  EmulFlag43: TByteArray1;
  EmulFlag44: TByteArray1;
  EmulNum6: TByteArray2Form2;
  SounLong2: TByteArray4Form2;
  SounNum5: TByteArray2Form2;
  SounNum6: TByteArray2Form2;
  SounFlag2: TByteArray1;
  SounFlag3: TByteArray1;
  SounBuf3: TByteArray480;
  SounFlag4: TByteArray1;
  SounFlag5: TByteArray1;
  EmulLong2: TByteArray4Form2;
  EmulLong3: TByteArray4Form2;
  UtilLong2: TByteArray4Form2;
  UtilLong3: TByteArray4Form2;
  UtilLong4: TByteArray4Form2;
  UtilLong5: TByteArray4Form2;
  UtilLong6: TByteArray4Form2;
  UtilLong7: TByteArray4Form2;
  UtilLong8: TByteArray4Form2;
  UtilLong9: TByteArray4Form2;
  EmulLong4: TByteArray4Form2;
  EmulLong5: TByteArray4Form2;
  SounNum7: TByteArray2Form2;
  ReleaseInfo: TByteArray8Form2;                                  { Distribution flags }
  ReleaseLineOne: TByteArray52;
  ReleaseLineTwo: TByteArray52;
  ReleaseLineThree: TByteArray52;
  ReleaseLineFour: TByteArray52;
  ReleaseId: TByteArray10Form2;
  ReleaseDate: TByteArray10Form2;
  PhonBuf3: TByteArray248;
  CpuPNum: TByteArray2Form2;
  CpuPBuf: TByteArray10Form2;
  CpuPFlag: TByteArray1;
  CpuPFlag2: TByteArray1;
  CpuPFlag3: TByteArray1;
  CpuPFlag4: TByteArray1;
  CpuPFlag5: TByteArray1;
  CpuPFlag6: TByteArray1;
  CpuPNum2: TByteArray2Form2;
  InfoNum3: TByteArray2Form2;
  CpuPFlag7: TByteArray1;
  CpuPBuf2: TByteArray5Form2;
  CpuPFlag8: TByteArray1;
  InfoFlag2: TByteArray1;
  CpuPFlag9: TByteArray1;
  InfoFlag3: TByteArray1;
  CpuPFlag10: TByteArray1;
  InfoFlag4: TByteArray1;
  CpuPFlag11: TByteArray1;
  InfoBuf3: TByteArray3Form2;
  CpuPFlag12: TByteArray1;
  CpuPFlag13: TByteArray1;
  CpuPFlag14: TByteArray1;
  InfoFlag5: TByteArray1;
  InfoNum4: TByteArray2Form2;
  CpuPFlag15: TByteArray1;
  CpuPFlag16: TByteArray1;
  CpuPFlag17: TByteArray1;
  CpuPFlag18: TByteArray1;
  CpuPFlag19: TByteArray1;
  CpuPFlag20: TByteArray1;
  CpuPFlag21: TByteArray1;
  CpuPFlag22: TByteArray1;
  UIFlag19: TByteArray1;
  UIFlag20: TByteArray1;
  CpuPNum3: TByteArray2Form2;
  CpuPNum4: TByteArray2Form2;
  CpuPNum5: TByteArray2Form2;
  CpuPNum6: TByteArray2Form2;
  CpuPBuf3: TByteArray7Form2;
  CpuPNum7: TByteArray2Form2;
  CpuPNum8: TByteArray2Form2;
  CpuPNum9: TByteArray2Form2;
  CpuPNum10: TByteArray2Form2;
  CpuPFlag23: TByteArray1;
  CpuPFlag24: TByteArray1;
  CpuPBuf4: TByteArray19;
  CpuPNum11: TByteArray2Form2;
  CpuPFlag25: TByteArray1;
  CpuPFlag26: TByteArray1;
  CpuPNum12: TByteArray2Form2;
  CpuPNum13: TByteArray2Form2;
  CpuPFlag27: TByteArray1;
  CpuPFlag28: TByteArray1;
  CpuPNum14: TByteArray2Form2;
  CpuPNum15: TByteArray2Form2;
  CpuPLong: TByteArray4Form2;
  PortNum: TByteArray2Form2;
  HypeNum: TByteArray2Form2;
  DefLong: TByteArray4Form2;
  DefLong2: TByteArray4Form2;
  DefLong3: TByteArray4Form2;
  DefBuf2: TByteArray132;
  IrqPLong: TByteArray4Form2;
  DigiNum2: TByteArray2Form2;
  StrCNum: TByteArray2Form2;
  IrqPLong2: TByteArray4Form2;
  UtilLong10: TByteArray4Form2;
  DigiLong: TByteArray4Form2;
  UtilLong11: TByteArray4Form2;
  UtilLong12: TByteArray4Form2;
  RegFLong: TByteArray4Form2;
  UartLong7: TByteArray4Form2;
  UILong: TByteArray4Form2;
  UartLong8: TByteArray4Form2;
  UILong2: TByteArray4Form2;
  DigiLong2: TByteArray4Form2;
  KeysLong2: TByteArray4Form2;
  MainLong: TByteArray4Form2;
  MainLong2: TByteArray4Form2;
  MainLong3: TByteArray4Form2;
  MainLong4: TByteArray4Form2;
  DigiLong3: TByteArray4Form2;
  DigiLong4: TByteArray4Form2;
  DigiLong5: TByteArray4Form2;
  ComLong2: TByteArray4Form2;
  DigiLong6: TByteArray4Form2;
  ComLong3: TByteArray4Form2;
  DigiLong7: TByteArray4Form2;
  DigiLong8: TByteArray4Form2;
  DigiLong9: TByteArray4Form2;
  DigiLong10: TByteArray4Form2;
  DigiLong11: TByteArray4Form2;
  DigiLong12: TByteArray4Form2;
  PortLong: TByteArray4Form2;
  PortNum2: TByteArray2Form2;
  StarNum5: TByteArray2Form2;
  DigiNum3: TByteArray2Form2;
  DateNum2: TByteArray2Form2;
  DateNum3: TByteArray2Form2;
  StrCBuf3: TByteArray21Form2;
  HelpBuf3: TByteArray17;
  StrCNum2: TByteArray2Form2;
  DefNum5: TByteArray2Form2;
  HelpLong: TByteArray4Form2;
  HelpBuf4: TByteArray3Form2;
  ConfFlag8: TByteArray1;
  ConfFlag9: TByteArray1;
  ConfFlag10: TByteArray1;
  ConfFlag11: TByteArray1;
  ConfFlag12: TByteArray1;
  ConfFlag13: TByteArray1;
  ProtFlag: TByteArray1;
  ConfFlag14: TByteArray1;
  ConfFlag15: TByteArray1;
  UIFlag21: TByteArray1;
  ConfFlag16: TByteArray1;
  ConfFlag17: TByteArray1;
  ConfFlag18: TByteArray1;
  EntrFlag: TByteArray1;
  ProtFlag2: TByteArray1;
  ProtFlag3: TByteArray1;
  ProtFlag4: TByteArray1;
  ProtFlag5: TByteArray1;
  EntrFlag2: TByteArray1;
  RegFNum: TByteArray2Form2;
  EntrBuf: TByteArray5Form2;
  ConfFlag19: TByteArray1;
  ConfFlag20: TByteArray1;
  ConfFlag21: TByteArray1;
  ConfFlag22: TByteArray1;
  ConfFlag23: TByteArray1;
  ConfFlag24: TByteArray1;
  ConfFlag25: TByteArray1;
  ConfFlag26: TByteArray1;
  UIFlag22: TByteArray1;
  ConfFlag27: TByteArray1;
  UIFlag23: TByteArray1;
  UIFlag24: TByteArray1;
  UIFlag25: TByteArray1;
  ConfFlag28: TByteArray1;
  ConfFlag29: TByteArray1;
  ConfFlag30: TByteArray1;
  ConfFlag31: TByteArray1;
  ConfBuf6: TByteArray10Form2;
  ModeBuf: TByteArray81Form2;
  ModeBuf2: TByteArray81Form2;
  ModeBuf3: TByteArray81Form2;
  ModeBuf4: TByteArray81Form2;
  ModeBuf5: TByteArray81Form2;
  ModeBuf6: TByteArray81Form2;
  ModeBuf7: TByteArray81Form2;
  ModeBuf8: TByteArray81Form2;
  ModeBuf9: TByteArray81Form2;
  ModeBuf10: TByteArray81Form2;
  ModeBuf11: TByteArray81Form2;
  HelpBuf5: TByteArray81Form2;
  HelpBuf6: TByteArray81Form2;
  ModeBuf12: TByteArray81Form2;
  ModeBuf13: TByteArray81Form2;
  ModeBuf14: TByteArray81Form2;
  UserBuf: TByteArray81Form2;
  UserBuf2: TByteArray81Form2;
  UserBuf3: TByteArray81Form2;
  UserBuf4: TByteArray81Form2;
  UserBuf5: TByteArray81Form2;
  UserBuf6: TByteArray262;
  DialBuf3: TByteArray61;
  ConfNum: TByteArray2Form2;
  ConfNum2: TByteArray2Form2;
  ConfNum3: TByteArray2Form2;
  UINum10: TByteArray2Form2;
  UINum11: TByteArray2Form2;
  UINum12: TByteArray2Form2;
  UINum13: TByteArray2Form2;
  FidoNum3: TByteArray2Form2;
  FidoNum4: TByteArray2Form2;
  PhonNum4: TByteArray2Form2;
  PhonNum5: TByteArray2Form2;
  PhonBuf4: TByteArray38Form2;
  FidoNum5: TByteArray2Form2;
  FidoBuf5: TByteArray10Form2;
  WinPBuf2: TByteArray2128;
  WinPNum: TByteArray2Form2;
  WinPLong: TByteArray4Form2;
  WinPLong2: TByteArray4Form2;
  StarLong4: TByteArray4Form2;
  UINum14: TByteArray2Form2;
  UIFlag26: TByteArray1;
  UIFlag27: TByteArray1;
  TaskNum: TByteArray2Form2;
  TaskFlag: TByteArray1;
  TaskFlag2: TByteArray1;
  TaskNum2: TByteArray2Form2;
  TaskFlag3: TByteArray1;
  TaskFlag4: TByteArray1;
  TaskFlag5: TByteArray1;
  TaskBuf: TByteArray5Form2;
  TaskLong: TByteArray4Form2;
  TaskLong2: TByteArray4Form2;
  DialFlag12: TByteArray1;
  MainFlag6: TByteArray1;
  WindFlag9: TByteArray1;
  StarFlag7: TByteArray1;
  ModeFlag: TByteArray1;
  WindFlag10: TByteArray1;
  ModeFlag2: TByteArray1;
  WindFlag11: TByteArray1;
  UtilFlag11: TByteArray1;
  UtilFlag12: TByteArray1;
  UtilFlag13: TByteArray1;
  WindFlag12: TByteArray1;
  WindFlag13: TByteArray1;
  UtilNum5: TByteArray2Form2;
  UINum15: TByteArray2Form2;
  WindFlag14: TByteArray1;
  WindFlag15: TByteArray1;
  WinPFlag8: TByteArray1;
  WindBuf4: TByteArray708;
  WindNum: TByteArray2Form2;
  DialFlag13: TByteArray1;
  DialFlag14: TByteArray1;
  StarFlag8: TByteArray1;
  WindFlag16: TByteArray1;
  UINum16: TByteArray2Form2;
  VideoSeg: TByteArray2Form2;                                     { Display memory }
  WindFlag17: TByteArray1;
  WindFlag18: TByteArray1;
  ScreenCols: TByteArray1;                                        { Characters per row }
  CentreCol: TByteArray1;                                         { Centre of display }
  ScreenRows: TByteArray1;                                        { Rows on screen }
  StarFlag9: TByteArray1;
  StarFlag10: TByteArray1;
  UtilFlag14: TByteArray1;
  UtilNum6: TByteArray2Form2;
  StarFlag11: TByteArray1;
  StarBuf4: TByteArray3Form2;
  WindFlag19: TByteArray1;
  WindFlag20: TByteArray1;
  WindNum2: TByteArray2Form2;
  WindNum3: TByteArray2Form2;
  WindNum4: TByteArray2Form2;
  UIFlag28: TByteArray1;
  StarFlag12: TByteArray1;
  StarFlag13: TByteArray1;
  SetuFlag5: TByteArray1;
  SetuFlag6: TByteArray1;
  SetuFlag7: TByteArray1;
  SetuFlag8: TByteArray1;
  SetuFlag9: TByteArray1;
  SetuNum3: TByteArray2Form2;
  MainFlag7: TByteArray1;
  DefFlag6: TByteArray1;
  UtilNum7: TByteArray2Form2;
  DefFlag7: TByteArray1;
  DefFlag8: TByteArray1;
  DefFlag9: TByteArray1;
  DefFlag10: TByteArray1;
  MousFlag3: TByteArray1;
  FileFlag8: TByteArray1;
  MousLong: TByteArray4Form2;
  MousNum2: TByteArray2Form2;
  SetuNum4: TByteArray2Form2;
  MenuNum: TByteArray2Form2;
  MenuNum2: TByteArray2Form2;
  MenuNum3: TByteArray2Form2;
  MenuNum4: TByteArray2Form2;
  MenuNum5: TByteArray2Form2;
  MenuNum6: TByteArray2Form2;
  MenuNum7: TByteArray2Form2;
  MenuNum8: TByteArray2Form2;
  MenuNum9: TByteArray2Form2;
  MenuNum10: TByteArray2Form2;
  MenuBuf: TByteArray36;
  MenuBuf2: TByteArray36;
  MenuNum11: TByteArray2Form2;
  StrUNum: TByteArray2Form2;
  StrUFlag: TByteArray1;
  WinPFlag9: TByteArray1;
  UserNum: TByteArray2Form2;
  PhonFlag12: TByteArray1;
  PhonLong: TByteArray4Form2;
  PhonBuf5: TByteArray6Form2;
  PhonBuf6: TByteArray30;
  CallFlag: TByteArray1;
  PhonNum6: TByteArray2Form2;
  PhonBuf7: TByteArray41;
  CallLong: TByteArray4Form2;
  CallLong2: TByteArray4Form2;
  PhonNum7: TByteArray2Form2;
  PhonFlag13: TByteArray1;
  PhonFlag14: TByteArray1;
  PhonNum8: TByteArray2Form2;
  PhonBuf8: TByteArray3Form2;
  PhonBuf9: TByteArray8Form2;
  PhonLong2: TByteArray4Form2;
  PhonLong3: TByteArray4Form2;
  PhonLong4: TByteArray4Form2;
  PhonLong5: TByteArray4Form2;
  PhonLong6: TByteArray4Form2;
  PhonLong7: TByteArray4Form2;
  PhonLong8: TByteArray4Form2;
  PhonLong9: TByteArray4Form2;
  PhonLong10: TByteArray4Form2;
  PhonLong11: TByteArray4Form2;
  PhonLong12: TByteArray4Form2;
  PhonLong13: TByteArray4Form2;
  PhonLong14: TByteArray4Form2;
  PhonLong15: TByteArray4Form2;
  PhonLong16: TByteArray4Form2;
  PhonBuf10: TByteArray1936;
  UserBuf7: TByteArray113;
  DialBuf4: TByteArray15;
  UserLong: TByteArray4Form2;
  KeysNum3: TByteArray2Form2;
  DialBuf5: TByteArray21Form2;
  DialBuf6: TByteArray21Form2;
  DialBuf7: TByteArray21Form2;
  DialBuf8: TByteArray21Form2;
  DialBuf9: TByteArray21Form2;
  DialBuf10: TByteArray21Form2;
  DialBuf11: TByteArray63;
  DialBuf12: TByteArray21Form2;
  DialBuf13: TByteArray378;
  DialBuf14: TByteArray21Form2;
  DialBuf15: TByteArray21Form2;
  DialBuf16: TByteArray21Form2;
  DialBuf17: TByteArray21Form2;
  DialBuf18: TByteArray21Form2;
  DialBuf19: TByteArray21Form2;
  DialBuf20: TByteArray21Form2;
  DialBuf21: TByteArray21Form2;
  DialBuf22: TByteArray21Form2;
  DialBuf23: TByteArray273;
  DialBuf24: TByteArray21Form2;
  DialBuf25: TByteArray21Form2;
  DialBuf26: TByteArray21Form2;
  DialBuf27: TByteArray42;
  DialBuf28: TByteArray63;
  UtilBuf14: TByteArray21Form2;
  UtilBuf15: TByteArray21Form2;
  DialBuf29: TByteArray21Form2;
  DialBuf30: TByteArray21Form2;
  DialBuf31: TByteArray21Form2;
  DialBuf32: TByteArray21Form2;
  EntrBuf2: TByteArray21Form2;
  EntrFlag3: TByteArray1;
  InfoBuf4: TByteArray20Form2;
  DialBuf33: TByteArray21Form2;
  InfoBuf5: TByteArray123;
  InfoBuf6: TByteArray369;
  EntrBuf3: TByteArray101;
  InfoBuf7: TByteArray128Form2;
  DialFlag15: TByteArray1;
  InfoFlag6: TByteArray1;
  StarLong5: TByteArray4Form2;
  StarFlag14: TByteArray1;
  UserFlag: TByteArray1;
  UtilBuf16: TByteArray3Form2;
  UserFlag2: TByteArray1;
  InfoLong4: TByteArray4Form2;
  InfoBuf8: TByteArray6Form2;
  InfoNum5: TByteArray2Form2;
  StarNum6: TByteArray2Form2;
  LogiNum2: TByteArray2Form2;
  UserBuf8: TByteArray119Form2;
  UserBuf9: TByteArray47;
  UserBuf10: TByteArray17;
  SetuFlag10: TByteArray1;
  SetuFlag11: TByteArray1;
  SetuFlag12: TByteArray1;
  SetuFlag13: TByteArray1;
  InfoFlag7: TByteArray1;
  InfoFlag8: TByteArray1;
  SetuNum5: TByteArray2Form2;
  UIFlag29: TByteArray1;
  SetuFlag14: TByteArray1;
  DialFlag16: TByteArray1;
  DialFlag17: TByteArray1;
  DialNum6: TByteArray2Form2;
  DialFlag18: TByteArray1;
  SetuFlag15: TByteArray1;
  DialNum7: TByteArray2Form2;
  DialNum8: TByteArray2Form2;
  InfoBuf9: TByteArray8Form2;
  DialNum9: TByteArray2Form2;
  DialNum10: TByteArray2Form2;
  DialNum11: TByteArray2Form2;
  DialNum12: TByteArray2Form2;
  InfoBuf10: TByteArray21Form2;
  InfoBuf11: TByteArray21Form2;
  InfoBuf12: TByteArray20Form2;
  PortFlag4: TByteArray1;
  ConfFlag32: TByteArray1;
  StarFlag15: TByteArray1;
  HelpFlag2: TByteArray1;
  HelpFlag3: TByteArray1;
  MainFlag8: TByteArray1;
  MainFlag9: TByteArray1;
  InfoFlag9: TByteArray1;
  ConfFlag33: TByteArray1;
  InfoFlag10: TByteArray1;
  ConfFlag34: TByteArray1;
  ConfFlag35: TByteArray1;
  ConfFlag36: TByteArray1;
  ConfFlag37: TByteArray1;
  ConfFlag38: TByteArray1;
  ConfFlag39: TByteArray1;
  InfoFlag11: TByteArray1;
  InfoFlag12: TByteArray1;
  InfoFlag13: TByteArray1;
  DialFlag19: TByteArray1;
  InfoFlag14: TByteArray1;
  UIFlag30: TByteArray1;
  InfoFlag15: TByteArray1;
  InfoBuf13: TByteArray5Form2;
  ConfFlag40: TByteArray1;
  ConfFlag41: TByteArray1;
  ConfNum4: TByteArray2Form2;
  InfoNum6: TByteArray2Form2;
  InfoFlag16: TByteArray1;
  InfoFlag17: TByteArray1;
  InfoFlag18: TByteArray1;
  XferBuf9: TByteArray3Form2;
  XferFlag13: TByteArray1;
  XferNum6: TByteArray2Form2;
  DialFlag20: TByteArray1;
  UtilFlag15: TByteArray1;
  MainFlag10: TByteArray1;
  PhonBuf11: TByteArray234;
  InfoFlag19: TByteArray1;
  InfoFlag20: TByteArray1;
  InfoBuf14: TByteArray21Form2;
  InfoBuf15: TByteArray8Form2;
  InfoNum7: TByteArray2Form2;
  InfoBuf16: TByteArray23Form2;
  InfoFlag21: TByteArray1;
  InfoFlag22: TByteArray1;
  InfoBuf17: TByteArray21Form2;
  InfoBuf18: TByteArray8Form2;
  InfoNum8: TByteArray2Form2;
  InfoBuf19: TByteArray3Form2;
  InfoBuf20: TByteArray20Form2;
  InfoFlag23: TByteArray1;
  InfoFlag24: TByteArray1;
  InfoBuf21: TByteArray21Form2;
  InfoBuf22: TByteArray8Form2;
  InfoNum9: TByteArray2Form2;
  InfoBuf23: TByteArray3Form2;
  InfoBuf24: TByteArray169;
  SetuBuf12: TByteArray5Form2;
  SetuBuf13: TByteArray14Form2;
  MainFlag11: TByteArray1;
  SwapMode: TByteArray1;                                          { Shell swap selection }
  SwapFlags: TByteArray2Form2;
  ConfNum5: TByteArray2Form2;
  InfoFlag25: TByteArray1;
  InfoFlag26: TByteArray1;
  SetuFlag16: TByteArray1;
  SetuFlag17: TByteArray1;
  SetuFlag18: TByteArray1;
  InfoFlag27: TByteArray1;
  InfoFlag28: TByteArray1;
  SetuNum6: TByteArray2Form2;
  SetuNum7: TByteArray2Form2;
  SetuNum8: TByteArray2Form2;
  SetuNum9: TByteArray2Form2;
  DialFlag21: TByteArray1;
  SetuNum10: TByteArray2Form2;
  DialFlag22: TByteArray1;
  SetuFlag19: TByteArray1;
  InfoFlag29: TByteArray1;
  SetuFlag20: TByteArray1;
  UIFlag31: TByteArray1;
  SetuFlag21: TByteArray1;
  InfoFlag30: TByteArray1;
  SetuFlag22: TByteArray1;
  SetuFlag23: TByteArray1;
  UILong3: TByteArray4Form2;
  InfoLong5: TByteArray4Form2;
  MainFlag12: TByteArray1;
  SetuFlag24: TByteArray1;
  DialFlag23: TByteArray1;
  InfoFlag31: TByteArray1;
  DialFlag24: TByteArray1;
  InfoFlag32: TByteArray1;
  InfoBuf25: TByteArray5Form2;
  InfoBuf26: TByteArray61;
  InfoBuf27: TByteArray5Form2;
  InfoBuf28: TByteArray61;
  InfoBuf29: TByteArray5Form2;
  InfoBuf30: TByteArray61;
  InfoBuf31: TByteArray5Form2;
  InfoBuf32: TByteArray61;
  InfoBuf33: TByteArray5Form2;
  InfoBuf34: TByteArray61;
  InfoBuf35: TByteArray5Form2;
  InfoBuf36: TByteArray61;
  InfoBuf37: TByteArray5Form2;
  InfoBuf38: TByteArray61;
  InfoBuf39: TByteArray5Form2;
  InfoBuf40: TByteArray61;
  InfoBuf41: TByteArray5Form2;
  InfoBuf42: TByteArray61;
  InfoBuf43: TByteArray5Form2;
  InfoBuf44: TByteArray191;
  ConfNum6: TByteArray2Form2;
  KeysFlag9: TByteArray1;
  InfoFlag33: TByteArray1;
  InfoFlag34: TByteArray1;
  InfoFlag35: TByteArray1;
  DialFlag25: TByteArray1;
  InfoFlag36: TByteArray1;
  InfoFlag37: TByteArray1;
  InfoFlag38: TByteArray1;
  InfoFlag39: TByteArray1;
  InfoFlag40: TByteArray1;
  InfoFlag41: TByteArray1;
  InfoFlag42: TByteArray1;
  InfoFlag43: TByteArray1;
  InfoFlag44: TByteArray1;
  InfoFlag45: TByteArray1;
  InfoFlag46: TByteArray1;
  InfoFlag47: TByteArray1;
  InfoFlag48: TByteArray1;
  MainFlag13: TByteArray1;
  DialFlag26: TByteArray1;
  MainFlag14: TByteArray1;
  InfoFlag49: TByteArray1;
  InfoFlag50: TByteArray1;
  InfoFlag51: TByteArray1;
  InfoFlag52: TByteArray1;
  InfoFlag53: TByteArray1;
  UIFlag32: TByteArray1;
  UIFlag33: TByteArray1;
  UIFlag34: TByteArray1;
  InfoFlag54: TByteArray1;
  InfoFlag55: TByteArray1;
  InfoFlag56: TByteArray1;
  InfoFlag57: TByteArray1;
  InfoFlag58: TByteArray1;
  InfoFlag59: TByteArray1;
  InfoFlag60: TByteArray1;
  DialFlag27: TByteArray1;
  DialFlag28: TByteArray1;
  InfoFlag61: TByteArray1;
  MainFlag15: TByteArray1;
  InfoFlag62: TByteArray1;
  SetuFlag25: TByteArray1;
  SetuFlag26: TByteArray1;
  SetuFlag27: TByteArray1;
  InfoFlag63: TByteArray1;
  InfoFlag64: TByteArray1;
  InfoFlag65: TByteArray1;
  InfoFlag66: TByteArray1;
  InfoFlag67: TByteArray1;
  ImpoFlag: TByteArray1;
  ImpoBuf: TByteArray50;
  InfoBuf45: TByteArray39;
  ProtBuf2: TByteArray12Form2;
  InfoBuf46: TByteArray9;
  ProtBuf3: TByteArray41;
  ProtBuf4: TByteArray51;
  ProtFlag6: TByteArray1;
  ProtFlag7: TByteArray1;
  InfoFlag68: TByteArray1;
  InfoFlag69: TByteArray1;
  DialFlag29: TByteArray1;
  ConfFlag42: TByteArray1;
  ProtBuf5: TByteArray46;
  ModeFlag3: TByteArray1;
  ModeBuf15: TByteArray14Form2;
  ProtBuf6: TByteArray17;
  ImpoFlag2: TByteArray1;
  ImpoBuf2: TByteArray30;
  ImpoBuf3: TByteArray13Form2;
  ProtFlag8: TByteArray1;
  ProtBuf7: TByteArray17;
  ImpoBuf4: TByteArray62;
  InfoBuf47: TByteArray31;
  ModeBuf16: TByteArray5Form2;
  ConfBuf7: TByteArray26Form2;
  ModeBuf17: TByteArray26Form2;
  ModeBuf18: TByteArray26Form2;
  ModeBuf19: TByteArray26Form2;
  ModeBuf20: TByteArray10Form2;
  ModeBuf21: TByteArray21Form2;
  InfoBuf48: TByteArray21Form2;
  InfoBuf49: TByteArray21Form2;
  InfoBuf50: TByteArray21Form2;
  InfoBuf51: TByteArray21Form2;
  DialFlag30: TByteArray1;
  ModeBuf22: TByteArray31;
  ModeBuf23: TByteArray21Form2;
  ModeBuf24: TByteArray21Form2;
  ModeBuf25: TByteArray31;
  ModeNum: TByteArray2Form2;
  ModeNum2: TByteArray2Form2;
  ModeNum3: TByteArray2Form2;
  ModeBuf26: TByteArray9;
  ConfBuf8: TByteArray12Form2;
  DialFlag31: TByteArray1;
  ModeBuf27: TByteArray16Form2;
  ModeBuf28: TByteArray16Form2;
  InfoFlag70: TByteArray1;
  ModeFlag4: TByteArray1;
  UIBuf8: TByteArray47;
  SetuBuf14: TByteArray35;
  SetuBuf15: TByteArray12Form2;
  SetuFlag28: TByteArray1;
  SetuBuf16: TByteArray46;
  ConfFlag43: TByteArray1;
  InfoBuf52: TByteArray60Form2;
  InfoBuf53: TByteArray60Form2;
  InfoBuf54: TByteArray60Form2;
  InfoBuf55: TByteArray60Form2;
  InfoBuf56: TByteArray60Form2;
  InfoBuf57: TByteArray60Form2;
  InfoBuf58: TByteArray60Form2;
  InfoBuf59: TByteArray60Form2;
  InfoBuf60: TByteArray360;
  InfoBuf61: TByteArray13Form2;
  InfoBuf62: TByteArray47;
  InfoBuf63: TByteArray60Form2;
  SetuFlag29: TByteArray1;
  FileFlag9: TByteArray1;
  FileBuf10: TByteArray45Form2;
  SetuBuf17: TByteArray47;
  InfoBuf64: TByteArray47;
  DialBuf34: TByteArray47;
  DialBuf35: TByteArray47;
  SetuBuf18: TByteArray47;
  SetuBuf19: TByteArray47;
  SetuBuf20: TByteArray47;
  SetuBuf21: TByteArray47;
  InfoFlag71: TByteArray1;
  UtilFlag16: TByteArray1;
  UtilBuf17: TByteArray45Form2;
  SetuBuf22: TByteArray47;
  HelpFlag4: TByteArray1;
  HelpFlag5: TByteArray1;
  HelpBuf7: TByteArray45Form2;
  SetuBuf23: TByteArray47;
  SetuBuf24: TByteArray47;
  InfoBuf65: TByteArray8Form2;
  XferBuf10: TByteArray13Form2;
  SetuBuf25: TByteArray13Form2;
  SetuBuf26: TByteArray13Form2;
  SetuBuf27: TByteArray13Form2;
  SetuBuf28: TByteArray9;
  SetuBuf29: TByteArray9;
  ProtFlag9: TByteArray1;
  ProtFlag10: TByteArray1;
  InfoFlag72: TByteArray1;
  InfoFlag73: TByteArray1;
  ProtFlag11: TByteArray1;
  ProtFlag12: TByteArray1;
  ProtFlag13: TByteArray1;
  ProtFlag14: TByteArray1;
  ProtFlag15: TByteArray1;
  ProtFlag16: TByteArray1;
  InfoFlag74: TByteArray1;
  InfoFlag75: TByteArray1;
  ProtFlag17: TByteArray1;
  InfoFlag76: TByteArray1;
  ProtFlag18: TByteArray1;
  ProtFlag19: TByteArray1;
  ProtBuf8: TByteArray11Form2;
  InfoFlag77: TByteArray1;
  InfoFlag78: TByteArray1;
  ProtFlag20: TByteArray1;
  ProtFlag21: TByteArray1;
  KeysFlag10: TByteArray1;
  InfoFlag79: TByteArray1;
  KeysFlag11: TByteArray1;
  InfoNum10: TByteArray2Form2;
  InfoNum11: TByteArray2Form2;
  InfoNum12: TByteArray2Form2;
  InfoNum13: TByteArray2Form2;
  InfoNum14: TByteArray2Form2;
  InfoNum15: TByteArray2Form2;
  InfoNum16: TByteArray2Form2;
  InfoFlag80: TByteArray1;
  InfoBuf66: TByteArray21Form2;
  InfoBuf67: TByteArray41;
  InfoBuf68: TByteArray56;
  InfoFlag81: TByteArray1;
  InfoBuf69: TByteArray61;
  InfoBuf70: TByteArray61;
  InfoFlag82: TByteArray1;
  InfoBuf71: TByteArray21Form2;
  InfoBuf72: TByteArray21Form2;
  InfoBuf73: TByteArray41;
  InfoBuf74: TByteArray56;
  InfoFlag83: TByteArray1;
  InfoBuf75: TByteArray61;
  InfoBuf76: TByteArray62;
  InfoBuf77: TByteArray21Form2;
  InfoBuf78: TByteArray21Form2;
  InfoBuf79: TByteArray41;
  InfoBuf80: TByteArray56;
  InfoFlag84: TByteArray1;
  InfoBuf81: TByteArray61;
  InfoBuf82: TByteArray61;
  InfoFlag85: TByteArray1;
  InfoBuf83: TByteArray21Form2;
  InfoBuf84: TByteArray21Form2;
  InfoBuf85: TByteArray41;
  InfoBuf86: TByteArray56;
  InfoFlag86: TByteArray1;
  InfoBuf87: TByteArray61;
  InfoBuf88: TByteArray83;
  InfoBuf89: TByteArray21Form2;
  InfoBuf90: TByteArray41;
  InfoBuf91: TByteArray56;
  InfoFlag87: TByteArray1;
  InfoBuf92: TByteArray61;
  InfoBuf93: TByteArray83;
  InfoBuf94: TByteArray21Form2;
  InfoBuf95: TByteArray41;
  InfoBuf96: TByteArray56;
  InfoBuf97: TByteArray62;
  InfoBuf98: TByteArray62;
  InfoBuf99: TByteArray21Form2;
  InfoBuf100: TByteArray21Form2;
  InfoBuf101: TByteArray41;
  InfoBuf102: TByteArray56;
  InfoFlag88: TByteArray1;
  InfoBuf103: TByteArray61;
  InfoBuf104: TByteArray83;
  InfoBuf105: TByteArray21Form2;
  InfoBuf106: TByteArray41;
  InfoBuf107: TByteArray56;
  InfoFlag89: TByteArray1;
  InfoBuf108: TByteArray61;
  InfoBuf109: TByteArray61;
  InfoFlag90: TByteArray1;
  InfoBuf110: TByteArray21Form2;
  InfoBuf111: TByteArray21Form2;
  InfoBuf112: TByteArray41;
  InfoBuf113: TByteArray56;
  InfoFlag91: TByteArray1;
  InfoBuf114: TByteArray61;
  InfoBuf115: TByteArray61;
  InfoFlag92: TByteArray1;
  InfoBuf116: TByteArray21Form2;
  InfoBuf117: TByteArray21Form2;
  InfoBuf118: TByteArray41;
  InfoBuf119: TByteArray56;
  InfoBuf120: TByteArray62;
  InfoBuf121: TByteArray62;
  InfoBuf122: TByteArray21Form2;
  InfoBuf123: TByteArray21Form2;
  InfoBuf124: TByteArray41;
  InfoBuf125: TByteArray56;
  InfoFlag93: TByteArray1;
  InfoBuf126: TByteArray61;
  InfoBuf127: TByteArray61;
  InfoFlag94: TByteArray1;
  InfoBuf128: TByteArray21Form2;
  InfoBuf129: TByteArray113;
  InfoBuf130: TByteArray124;
  ConfFlag44: TByteArray1;
  ConfBuf9: TByteArray11Form2;
  InfoBuf131: TByteArray9;
  UtilFlag17: TByteArray1;
  UtilFlag18: TByteArray1;
  UtilFlag19: TByteArray1;
  UtilFlag20: TByteArray1;
  UtilFlag21: TByteArray1;
  InfoFlag95: TByteArray1;
  ConfFlag45: TByteArray1;
  InfoBuf132: TByteArray245;
  InfoBuf133: TByteArray14Form2;
  InfoBuf134: TByteArray15;
  InfoBuf135: TByteArray16Form2;
  InfoBuf136: TByteArray42;
  InfoBuf137: TByteArray104;
  InfoFlag96: TByteArray1;
  InfoBuf138: TByteArray11Form2;
  InfoBuf139: TByteArray9;
  InfoBuf140: TByteArray7Form2;
  InfoFlag97: TByteArray1;
  HostFlag: TByteArray1;
  UserBuf11: TByteArray58Form2;
  UserBuf12: TByteArray47;
  UserBuf13: TByteArray47;
  UserBuf14: TByteArray25;
  InfoFlag98: TByteArray1;
  UserFlag3: TByteArray1;
  UserBuf15: TByteArray58Form2;
  UserBuf16: TByteArray31;
  InfoFlag99: TByteArray1;
  UserBuf17: TByteArray44;
implementation
end.
