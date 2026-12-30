{ Default settings and shared tables. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O-,P-,Q-,R-,S-,T-,V-,X+,Y-}

unit TermCnst;
interface
uses Imports;

type
  TCommObjObject = object(TPortObjObject)
    y: array[843..2003] of byte;
    constructor init;
    procedure Dispatch; virtual;
    procedure Dispatch3; virtual;
    procedure Dispatch4; virtual;
    procedure Dispatch5; virtual;
    procedure Dispatch6; virtual;
    procedure Dispatch7; virtual;
    procedure Dispatch8; virtual;
    procedure Dispatch9; virtual;
    procedure Dispatch36; virtual;
    procedure Dispatch37; virtual;
    procedure Dispatch12; virtual;
    procedure Dispatch13; virtual;
    procedure Dispatch14; virtual;
    procedure Dispatch15; virtual;
    procedure Dispatch16; virtual;
    procedure Dispatch17; virtual;
    procedure Dispatch18; virtual;
    procedure Dispatch19; virtual;
    procedure Dispatch20; virtual;
    procedure Dispatch21; virtual;
    procedure Dispatch22; virtual;
    procedure Dispatch23; virtual;
    procedure Dispatch24; virtual;
    procedure Dispatch25; virtual;
    procedure Dispatch26; virtual;
    procedure Dispatch27; virtual;
    procedure Dispatch28; virtual;
    procedure Dispatch29; virtual;
    procedure Dispatch30; virtual;
    procedure Dispatch31; virtual;
    procedure Dispatch32; virtual;
    procedure Dispatch33; virtual;
    procedure Dispatch34; virtual;
    procedure Dispatch35; virtual;
  end;
  TObjectView = object x: array[0..1206] of byte; constructor init; end;
  TObjectView2 = object x: array[0..127] of byte; constructor init; end;
  TObjectView3 = object x: array[0..304] of byte; constructor init; end;
  TObjectView4 = object x: array[0..5] of byte; constructor init; end;
  TObjectView5 = object x: array[0..7] of byte; constructor init; end;
  TObjectView6 = object x: array[0..11] of byte; constructor init; end;
  TObjectView7 = object x: array[0..9] of byte; constructor init; end;
  TObjectView8 = object x: array[0..9] of byte; constructor init; end;
  TObjectView9 = object x: array[0..11] of byte; constructor init; end;
  TObjectView10 = object x: array[0..7] of byte; constructor init; end;
  TObjectView11 = object x: array[0..3] of byte; constructor init; end;
  TObjectView12 = object x: array[0..531] of byte; constructor init; end;
  TObjectView13 = object x: array[0..1019] of byte; constructor init; end;
  TObjectView14 = object x: array[0..23] of byte; constructor init; end;
  TObjectView15 = object x: array[0..11] of byte; constructor init; end;
type
  TSetting = 0..255;
  TBitMask = 0..255;
  TAction = 0..255;
  TFaxCode = packed record
    Code, Bits: word;
  end;

const
  MainArea: byte = 1;
  ExecArea: byte = 1;
  ExecArea2: byte = 0;
  MainArea2: byte = 1;
  MainArea3: byte = 0;
  MainArea4: byte = 1;
  ExecArea3: word = 20000;
  ScriArea: byte = 0;
  DgroArea: byte = 0;
  ScrArea: string[10] = '';
  ScreenShades: array[0..4] of string[2] = ('', #219#219, #219#219, #178#178, #177#177);
  { DOS device name for the expanded memory manager. }
  EmsDriver: array[1..12] of char = #0#0#9'EMMXXXX0'#0;
  NewlineModes: array[0..2] of string[5] = ('None', 'Strip', 'CR+LF');
  KeyTArea: byte = 1;
  DgroArea3: byte = 0;
  StarArea: pointer = nil;
  KeyTArea2: longint = -171798643;
  KeyTArea3: word = 6016;
  DgroArea4: byte = 0;
  DgroArea5: byte = 0;
  KeyTArea4: byte = 0;
  DgroArea6: byte = 0;
  KeysArea: longint = 0;
  EngArea: longint = 0;
  InfoArea: longint = -1;
  DgroArea7: byte = 1;
  FidoArea: byte = 0;
  FidoArea2: byte = 6;
  DgroArea8: byte = 0;
  DgroArea9: byte = 0;
  UserArea: byte = 188;
  UserArea2: byte = 1;
  UserArea3: byte = 1;
  UserArea4: byte = 1;
  DgroArea10: byte = 0;
  CallArea: byte = 0;
  DgroArea11: byte = 0;
const
  KeysArea2: pointer = nil;
  EngArea2: byte = 0;
  DgroArea12: byte = 0;
  DgroArea13: word = 4096;
  UartArea: word = 1024;
  DgroArea14: word = 40960;
  FossArea: byte = 0;
  FossArea2: longint = 0;
  FossArea3: byte = 255;
  FossArea4: byte = 255;
  FossArea5: word = 1024;
  DgroArea15: byte = 0;
  ExtPArea: pointer = nil;
  XferArea: pointer = nil;
  XferArea2: word = 0;
  FidoArea3: byte = 0;
  ExtPArea2: boolean = false;
  ExtPArea3: byte = 0;
  DgroArea16: byte = 0;
  XferArea3: string[51] = '';
  BitCArea: word = 0;
  BitCArea2: word = 0;
  BitCArea3: word = 0;
  BitCArea4: word = 0;
  TransferWork: string[20] = '';
  ExtPArea4: byte = 0;
  FidoArea4: byte = 0;
  ExtPArea5: byte = 0;
  ExtPArea6: longint = 0;
  ExtPArea7: longint = 0;
  ExtPArea8: longint = 0;
  ExtPArea9: word = 0;
  ExtPArea10: longint = 0;
  ExtPArea11: longint = 0;
  ExtPArea12: byte = 0;
  ExtPArea13: byte = 0;
  ExtPArea14: boolean = false;
  ExtPArea15: byte = 0;
  ExtPArea16: boolean = false;
  DgroArea18: byte = 0;
  TransferRate: real = 0.0;
  ExtPArea18: word = 0;
  TransferTotal: word = 0;
  ExtPArea19: word = 0;
  ExtPArea20: byte = 0;
  ExtPArea21: byte = 0;
  DgroArea20: word = 65535;
  TransferStart: byte = 0;
  WeekdayCodes: array[0..6] of string[2] = ('', 'MO', 'TU', 'WE', 'TH', 'FR', 'SA');
  ArchiveTypes: array[0..12] of string[3] = ('SU', 'ARC', 'ARJ', 'ZIP', 'LHA', 'LZH', 'DWC', 'SQZ', 'ZOO', 'PAK', 'HYP',
  'RAR', 'EXE');
  ImageTypes: array[0..11] of string[3] = ('J', 'GIF', 'PCX', 'JPG', 'GFB', 'BMP', 'TGA', 'EPS', 'LBM', 'APF', 'PCL',
  'TIF');
  MediaTypes: array[0..5] of string[3] = ('WPG', 'WAV', 'MOD', 'VOC', 'MID', 'SND');
  ScrArea3: byte = 0;
  DgroArea25: byte = 0;
const
  DgroArea26: string[8] = 'SMART';
  SmarArea: byte = 0;
  SmarArea2: boolean = true;
  DgroArea27: byte = 0;
const
  { Host menu selections and numbered options. }
  HostCommandKeys: array[1..26] of char = 'AFTDUHINLECMRPBSOKG0123456';
  EmulArea: byte = 0;
  DgroArea29: byte = 0;
  EmulArea2: pointer = nil;
  EmulArea3: char = #0;
  DgroArea30: byte = 0;
  { VT100 special graphics on the PC display, including the CP437 frame pieces. }
  VtGraphics: array[1..33] of char = '  '#4'∞'#9#12#13#10'¯Ò'#18#11'Ÿø⁄¿≈ƒƒƒƒƒ√¥¡¬≥ÛÚ„ÿú'#7;
  EmulArea4: byte = 0;
  EmulArea5: char = #0;
  DgroArea32: byte = 0;
  EmulArea6: char = #0;
  EmulArea7: byte = 0;
  EmulArea8: byte = 1;
  EmulArea9: byte = 0;
  EmulArea10: byte = 1;
  EmulArea11: byte = 0;
  TabStops: array[0..16] of TBitMask = (
    $00, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02,
    $02, $02, $02, $02, $02);
  EmulArea13: byte = 0;
  EmulArea14: byte = 0;
  EmulArea15: boolean = false;
  EmulArea16: byte = 0;
  EmulArea17: byte = 0;
  EmulArea18: byte = 0;
  DgroArea33: byte = 0;
  EmulArea19: char = #0;
  DgroArea34: byte = 0;
  ScrArea4: word = 0;
  DgroArea35: boolean = false;
  DgroArea36: byte = 0;
  DgroArea37: byte = 0;
  DgroArea38: byte = 0;
  CpuPArea: byte = 0;
  DgroArea39: byte = 0;
  CpuPArea2: byte = 0;
  DgroArea40: byte = 0;
  DgroArea41: byte = 0;
  DgroArea42: byte = 0;
  DgroArea43: byte = 0;
  DgroArea44: byte = 0;
  ScrArea5: integer = -1;
  DgroArea45: byte = 0;
  DgroArea46: byte = 0;
  DgroArea47: byte = 0;
  DgroArea48: byte = 0;
  FaxRArea: byte = 0;
  DgroArea49: byte = 0;
  FaxRArea2: byte = 1;
  DgroArea50: byte = 0;
  FaxRArea3: byte = 0;
  FaxRetryDelay: array[0..2] of TBitMask = ($00, $20, $4E);
  DgroArea51: word = 65535;
  FaxRArea5: byte = 0;
  FaxRArea6: byte = 0;
  DgroArea52: word = 1;
  FaxPArea: word = 0;
  FaxPArea2: word = 60;
  PclReset: string[3] = #27'E';
  PclHighRes: string[7] = #27'*t300R';
  PclLowRes: string[7] = #27'*t150R';
  PclRasterOn: string[5] = #27'*r0A';
  PclRasterOff: string[5] = #27'*rB';
  PclData: string[3] = #27'*b';
  PclWidth: string[1] = 'W';
  PclRunLength: string[5] = #27'*b2M';
  PclDelta: string[5] = #27'*b3M';
  PclSkip: string[5] = #27'*b0W';
  PclMove: string[3] = #27'*b';
  PclRows: string[1] = 'Y';
  PclMargin: string[5] = #27'&l1E';
  PclWideLine: string[11] = #27'*b6W'#129#255#129#255#213#255;
  PclShortLine: string[9] = #27'*b4W'#129#255#235#255;
  EpsonReset: string[5] = #27'@';
  FormFeed: string[3] = #12;
  FaxModeBits: array[0..3] of TSetting = (0, 1, 1, 3);
  FidoArea5: pointer = nil;
  FidoArea6: byte = 0;
  FidoArea7: byte = 0;
  FidoArea8: boolean = false;
  DgroArea61: byte = 0;
  HostArea: byte = 0;
  FidoArea9: byte = 0;
  FidoArea10: boolean = false;
  HostArea2: byte = 1;
  NodeArea: byte = 1;
  NodeArea2: byte = 2;
  NodeArea3: byte = 4;
  NodeArea4: byte = 8;
  NodeMasks: array[0..2] of TBitMask = ($10, $20, $40);
  NodeArea6: byte = 128;
  IrqOffsets: array[0..8] of TSetting = (0, 8, 24, 40, 56, 0, 0, 1, 2);
  DgroArea63: byte = 3;
  IrqCascade: array[0..1] of TSetting = (0, 4);
  FaxRArea7: pointer = nil;
  FileArea: shortint = 0;
  FileArea2: char = #0;
  FileArea3: string[13] = '*.*';
  FileArea4: string[13] = '*.*';
  FileArea5: integer = 1;
  FileArea6: word = 1;
  FileArea7: integer = 1;
  FileArea8: word = 1;
  FaxRArea8: pointer = nil;
  FaxDArea: longint = 0;
  FaxDArea2: longint = 0;
  FaxRArea9: longint = -1;
  FaxDArea3: byte = 1;
  DgroArea65: byte = 0;
  FaxDArea4: word = 65535;
  DgroArea66: word = 73;
  FaxQArea: word = 182;
  OpCrArea: word = 546;
  LineEnd: array[1..2] of char = #13#10;
  FaxCArea: word = 8;
  FaxCArea2: word = 25;
  FaxCArea3: word = 500;
  FaxScanTimes: array[0..15] of TSetting = (0, 0, 5, 5, 10, 5, 10, 10, 20, 10, 20, 20, 40, 20, 40, 40);
  FaxScanCodes: array[0..11] of TSetting = (112, 112, 16, 16, 32, 16, 32, 32, 0, 32, 0, 0);
  FaxRateText: array[0..3] of TSetting = (64, 0, 64, 64);
  FaxModulations: array[0..4] of string[3] = ('24', '48', '72', '96', '121');
  FaxFastPrefix: array[1..2] of char = #3'1';
  FaxRateTail: array[0..6] of word = (13620, 2400, 4800, 7200, 9600, 12000, 14400);
const
  DgroArea72: word = 1;
  DgroArea73: word = 2;
  FaxVArea: word = 546;
  DgroArea74: word = 1092;
  DgroArea75: word = 1092;
  DgroArea76: word = 18;
  FaxOptions: string[41] = 'ATE0Q0V1X3S0=0S2=43';
  DgroArea77: word = 10000;
  DgroArea78: word = 10;
  FaxCArea5: word = 500;
  DgroArea79: word = 20;
  FaxCArea6: word = 1000;
  DgroArea80: word = 250;
  FaxCArea7: word = 40;
  FaxCArea8: word = 200;
  DgroArea81: array[0..1] of word = (500, 18);
  DgroArea82: word = 20;
  FaxCArea9: word = 500;
  DgroArea83: word = 3;
  FaxCArea10: word = 54;
  DgroArea84: word = 2;
  FaxArea: word = 16;
  FaxCArea11: array[0..5] of char = 'APF10'#26;
  FaxCArea12: string[79] = 'APFAX.FNT';
  DgroArea85: word = 50;
  DgroArea86: word = 0;
  DgroArea87: word = 4;
  DgroArea88: word = 3;
  FaxState: byte = 0;
  FaxBitMask: array[0..8] of TBitMask = ($00, $80, $40, $20, $10, $08, $04, $02, $01);
  FaxArea2: word = 24576;
  DgroArea91: longint = 134351888;
  FaxArea3: longint = 268637232;
  FaxArea4: word = 1;
  FaxArea5: word = 12;
  FaxArea6: word = 1;
  FaxArea7: word = 16;
  FaxFlags: array[0..1] of TBitMask = ($10, $20);
  { Group 3 terminating runs and multiples of 64 pixels. }
  FaxWhiteTerm: array[0..63] of TFaxCode = (
    (Code: $35; Bits: 8), (Code: $7; Bits: 6), (Code: $7; Bits: 4),
    (Code: $8; Bits: 4), (Code: $B; Bits: 4), (Code: $C; Bits: 4),
    (Code: $E; Bits: 4), (Code: $F; Bits: 4), (Code: $13; Bits: 5),
    (Code: $14; Bits: 5), (Code: $7; Bits: 5), (Code: $8; Bits: 5),
    (Code: $8; Bits: 6), (Code: $3; Bits: 6), (Code: $34; Bits: 6),
    (Code: $35; Bits: 6), (Code: $2A; Bits: 6), (Code: $2B; Bits: 6),
    (Code: $27; Bits: 7), (Code: $C; Bits: 7), (Code: $8; Bits: 7),
    (Code: $17; Bits: 7), (Code: $3; Bits: 7), (Code: $4; Bits: 7),
    (Code: $28; Bits: 7), (Code: $2B; Bits: 7), (Code: $13; Bits: 7),
    (Code: $24; Bits: 7), (Code: $18; Bits: 7), (Code: $2; Bits: 8),
    (Code: $3; Bits: 8), (Code: $1A; Bits: 8), (Code: $1B; Bits: 8),
    (Code: $12; Bits: 8), (Code: $13; Bits: 8), (Code: $14; Bits: 8),
    (Code: $15; Bits: 8), (Code: $16; Bits: 8), (Code: $17; Bits: 8),
    (Code: $28; Bits: 8), (Code: $29; Bits: 8), (Code: $2A; Bits: 8),
    (Code: $2B; Bits: 8), (Code: $2C; Bits: 8), (Code: $2D; Bits: 8),
    (Code: $4; Bits: 8), (Code: $5; Bits: 8), (Code: $A; Bits: 8),
    (Code: $B; Bits: 8), (Code: $52; Bits: 8), (Code: $53; Bits: 8),
    (Code: $54; Bits: 8), (Code: $55; Bits: 8), (Code: $24; Bits: 8),
    (Code: $25; Bits: 8), (Code: $58; Bits: 8), (Code: $59; Bits: 8),
    (Code: $5A; Bits: 8), (Code: $5B; Bits: 8), (Code: $4A; Bits: 8),
    (Code: $4B; Bits: 8), (Code: $32; Bits: 8), (Code: $33; Bits: 8),
    (Code: $34; Bits: 8));
  FaxWhiteMakeup: array[0..39] of TFaxCode = (
    (Code: $1B; Bits: 5), (Code: $12; Bits: 5), (Code: $17; Bits: 6),
    (Code: $37; Bits: 7), (Code: $36; Bits: 8), (Code: $37; Bits: 8),
    (Code: $64; Bits: 8), (Code: $65; Bits: 8), (Code: $68; Bits: 8),
    (Code: $67; Bits: 8), (Code: $CC; Bits: 9), (Code: $CD; Bits: 9),
    (Code: $D2; Bits: 9), (Code: $D3; Bits: 9), (Code: $D4; Bits: 9),
    (Code: $D5; Bits: 9), (Code: $D6; Bits: 9), (Code: $D7; Bits: 9),
    (Code: $D8; Bits: 9), (Code: $D9; Bits: 9), (Code: $DA; Bits: 9),
    (Code: $DB; Bits: 9), (Code: $98; Bits: 9), (Code: $99; Bits: 9),
    (Code: $9A; Bits: 9), (Code: $18; Bits: 6), (Code: $9B; Bits: 9),
    (Code: $8; Bits: 11), (Code: $C; Bits: 11), (Code: $D; Bits: 11),
    (Code: $12; Bits: 12), (Code: $13; Bits: 12), (Code: $14; Bits: 12),
    (Code: $15; Bits: 12), (Code: $16; Bits: 12), (Code: $17; Bits: 12),
    (Code: $1C; Bits: 12), (Code: $1D; Bits: 12), (Code: $1E; Bits: 12),
    (Code: $1F; Bits: 12));
  FaxBlackTerm: array[0..63] of TFaxCode = (
    (Code: $37; Bits: 10), (Code: $2; Bits: 3), (Code: $3; Bits: 2),
    (Code: $2; Bits: 2), (Code: $3; Bits: 3), (Code: $3; Bits: 4),
    (Code: $2; Bits: 4), (Code: $3; Bits: 5), (Code: $5; Bits: 6),
    (Code: $4; Bits: 6), (Code: $4; Bits: 7), (Code: $5; Bits: 7),
    (Code: $7; Bits: 7), (Code: $4; Bits: 8), (Code: $7; Bits: 8),
    (Code: $18; Bits: 9), (Code: $17; Bits: 10), (Code: $18; Bits: 10),
    (Code: $8; Bits: 10), (Code: $67; Bits: 11), (Code: $68; Bits: 11),
    (Code: $6C; Bits: 11), (Code: $37; Bits: 11), (Code: $28; Bits: 11),
    (Code: $17; Bits: 11), (Code: $18; Bits: 11), (Code: $CA; Bits: 12),
    (Code: $CB; Bits: 12), (Code: $CC; Bits: 12), (Code: $CD; Bits: 12),
    (Code: $68; Bits: 12), (Code: $69; Bits: 12), (Code: $6A; Bits: 12),
    (Code: $6B; Bits: 12), (Code: $D2; Bits: 12), (Code: $D3; Bits: 12),
    (Code: $D4; Bits: 12), (Code: $D5; Bits: 12), (Code: $D6; Bits: 12),
    (Code: $D7; Bits: 12), (Code: $6C; Bits: 12), (Code: $6D; Bits: 12),
    (Code: $DA; Bits: 12), (Code: $DB; Bits: 12), (Code: $54; Bits: 12),
    (Code: $55; Bits: 12), (Code: $56; Bits: 12), (Code: $57; Bits: 12),
    (Code: $64; Bits: 12), (Code: $65; Bits: 12), (Code: $52; Bits: 12),
    (Code: $53; Bits: 12), (Code: $24; Bits: 12), (Code: $37; Bits: 12),
    (Code: $38; Bits: 12), (Code: $27; Bits: 12), (Code: $28; Bits: 12),
    (Code: $58; Bits: 12), (Code: $59; Bits: 12), (Code: $2B; Bits: 12),
    (Code: $2C; Bits: 12), (Code: $5A; Bits: 12), (Code: $66; Bits: 12),
    (Code: $67; Bits: 12));
  FaxBlackMakeup: array[0..39] of TFaxCode = (
    (Code: $F; Bits: 10), (Code: $C8; Bits: 12), (Code: $C9; Bits: 12),
    (Code: $5B; Bits: 12), (Code: $33; Bits: 12), (Code: $34; Bits: 12),
    (Code: $35; Bits: 12), (Code: $6C; Bits: 13), (Code: $6D; Bits: 13),
    (Code: $4A; Bits: 13), (Code: $4B; Bits: 13), (Code: $4C; Bits: 13),
    (Code: $4D; Bits: 13), (Code: $72; Bits: 13), (Code: $73; Bits: 13),
    (Code: $74; Bits: 13), (Code: $75; Bits: 13), (Code: $76; Bits: 13),
    (Code: $77; Bits: 13), (Code: $52; Bits: 13), (Code: $53; Bits: 13),
    (Code: $54; Bits: 13), (Code: $55; Bits: 13), (Code: $5A; Bits: 13),
    (Code: $5B; Bits: 13), (Code: $64; Bits: 13), (Code: $65; Bits: 13),
    (Code: $8; Bits: 11), (Code: $C; Bits: 11), (Code: $D; Bits: 11),
    (Code: $12; Bits: 12), (Code: $13; Bits: 12), (Code: $14; Bits: 12),
    (Code: $15; Bits: 12), (Code: $16; Bits: 12), (Code: $17; Bits: 12),
    (Code: $1C; Bits: 12), (Code: $1D; Bits: 12), (Code: $1E; Bits: 12),
    (Code: $1F; Bits: 12));
  FaxLeftMask: array[0..7] of TBitMask = ($FF, $80, $C0, $E0, $F0, $F8, $FC, $FE);
  DgroArea94: longint = 56559295;
  DgroArea95: longint = 7078104;
const
  { Operator characters and precedence actions for the expression stack. }
  FormulaTokens: string[21] = #1' <>=ÿÚÛ|+-&*/\!^ˆF()';
  FormulaRank: array[1..21, 1..21] of TAction = (
    (0, 0, 0, 0, 4, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1),
    (1, 1, 1, 5, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1),
    (1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1),
    (1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1),
    (1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1),
    (1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1),
    (1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1),
    (1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1),
    (1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1),
    (1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1),
    (1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1),
    (1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1),
    (1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1),
    (1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1),
    (1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1),
    (1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1),
    (1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1),
    (1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2),
    (1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2),
    (2, 1, 1, 2, 5, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1),
    (1, 1, 1, 3, 1, 0, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 0, 0, 0, 1));
  FormulaFlags: array[0..32] of TAction = (
    1, 1, 0, 0, 1, 1, 0,
    0, 1, 1, 0, 1, 1, 0,
    0, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 1, 1, 1, 0,
    0, 1, 1, 0, 0);
const
  CdPlArea: byte = 0;
  DgroArea98: byte = 0;
  CdPlArea2: byte = 0;
  DgroArea99: byte = 0;
  NumFArea: byte = 0;
  DgroArea100: byte = 0;
  NumFArea2: longint = 0;
  DgroArea101: word = 273;
  BPlusOptions: string[80] = '#IB1,SSxx,GF,PB,DT';
  DgroArea103: word = 0;
  DgroArea104: word = 20;
  DgroArea105: byte = 0;
  BPlusMask: array[0..7] of TBitMask = ($FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF);
  BPlusDefaults: array[0..3] of word = (20, 212, 0, 0);
  CompArea2: byte = 1;
  CompArea3: byte = 16;
  DgroArea107: word = 0;
  DgroArea108: word = 0;
  DgroArea109: byte = 13;
  DgroArea110: byte = 0;
  DgroArea111: word = 364;
  DgroArea112: word = 60;
  DgroArea113: array[0..1] of word = (30, 0);
  DgroArea114: byte = 4;
  KermitQuote: array[0..1] of TBitMask = ($00, $26);
  KermArea: word = 182;
  DgroArea116: word = 20;
  KermArea2: word = 1000;
  DgroArea117: word = 5;
  DgroArea118: byte = 0;
  KermitLocal: array[1..13] of char = 'P'#5#0#0#13'#Y1~'#0#0#0#0;
  KermitRemote: array[1..12] of char = 'P'#5#0#0#13'# 1 '#0#0#0;
  KermitStates: array[0..3] of TSetting = (0, 1, 2, 5);
  KermitStart: array[0..1] of TSetting = (0, 1);
  KermitSend: array[0..3] of TSetting = (0, 3, 4, 5);
  KermitRecv: array[0..3] of TSetting = (0, 3, 4, 5);
  KermitIdle: byte = 0;
  KermitWait: array[0..2] of TSetting = (3, 4, 5);
  KermitEnd: array[0..4] of TSetting = (0, 3, 4, 5, 0);
  DgroArea128: byte = 0;
  DgroArea129: byte = 1;
  ExtPArea23: byte = 1;
  ZmodArea: byte = 1;
  FidoArea11: byte = 1;
  ZmodArea2: byte = 0;
  ZmodArea3: byte = 0;
  ZmodArea4: word = 0;
  ZmodArea5: longint = 0;
  ZmodArea6: word = 18;
  FidoArea12: word = 364;
  DgroArea130: byte = 3;
  DgroArea131: byte = 0;
  ZmodArea7: word = 50;
  DgroArea132: word = 0;
  DgroArea133: word = 20;
  DgroArea134: array[0..1] of word = (1024, 8192);
  ZmodemWindows: array[0..1] of word = (2048, 16384);
  ZmodemPad: byte = 0;
const
  ZmodemReceive: array[1..4] of char = 'rz'#13#0;
  DgroArea137: byte = 5;
  DgroArea138: word = 182;
  DgroArea139: word = 5;
  DgroArea140: word = 1000;
  DgroArea141: byte = 0;
const
  DgroArea142: byte = 26;
  AbsPArea: integer = 0;
  DgroArea143: byte = 9;
  ExtPArea24: array[0..1] of word = (0, 57344);
  ZmodArea9: boolean = false;
  DgroArea144: byte = 0;
  BlockProtocols: array[0..5] of string[10] = (
    'Xmodem', 'XmodemCRC', 'Xmodem1K', 'Xmodem1KG', 'Ymodem',
    'YmodemG');
  OtherProtocols: string[10] = 'Zmodem';
  MoreProtocols: array[0..5] of string[10] = ('Kermit', 'Ascii', 'BPlus', 'ZedZap', 'UserProt2', 'UserProt3');
  ProtocolEnd: char = #0;
const
  EngArea3: byte = 0;
  DgroArea148: byte = 0;
  DgroArea149: word = 0;
  DgroArea150: byte = 0;
  DgroArea151: byte = 0;
  DgroArea152: word = 0;
  DigiArea: string[5] = '    ';
  DigiArea2: string[4] = '    ';
  MailFlags: array[0..1] of TBitMask = ($01, $01);
  DgroArea153: byte = 4;
  DigiArea3: array[0..2] of pointer = (nil, nil, nil);
  DigiArea4: byte = 0;
  DgroArea154: byte = 0;
const
  DigiArea5: word = 0;
  DigiArea6: pointer = nil;
  IsdnArea: word = 0;
  IsdnArea2: word = 0;
  DgroArea155: array[0..96] of word = (16713, 33, 35, 37, 39, 41, 44, 46, 49, 52, 55, 58, 62, 65, 69, 73, 78, 82, 87, 93,
  98, 104, 110, 117, 123,
    131, 139, 147, 156, 165, 175, 185, 196, 208, 220, 233, 247, 262, 277, 294, 311, 330, 349, 370, 392, 415, 440, 466,
  494, 523, 554, 587, 622,
    659, 698, 740, 784, 831, 880, 932, 987, 1047, 1109, 1175, 1245, 1329, 1397, 1480, 1568, 1661, 1760, 1865, 1976, 2093,
  2217, 2349, 2489,
    2637, 2794, 2960, 3136, 3322, 3520, 3729, 3951, 4186, 4435, 4699, 4978, 5274, 5588, 5920, 6272, 6645, 7040, 7459,
  7902);
  NoteNumbers: array[0..13] of TSetting = (10, 11, 12, 1, 1, 2, 3, 4, 5, 6, 6, 7, 8, 9);
  SounArea: integer = 0;
  SounArea2: byte = 0;
  DgroArea157: byte = 0;
  SounArea3: byte = 1;
  DgroArea158: byte = 0;
  SounArea4: integer = -1;
  SounArea5: byte = 1;
  DgroArea159: byte = 0;
  OplPorts: array[0..1] of word = ($0388, $0389);
  EmulArea20: byte = 3;
  EmulArea21: char = #25;
  EmulArea22: char = 'P';
  StarArea2: byte = 3;
  EmulArea23: boolean = false;
  EmulArea24: byte = 0;
  KeysArea3: byte = 1;
  DialArea: boolean = true;
  EmulArea25: byte = 1;
  EmulArea26: byte = 0;
  SounArea7: byte = 0;
  DgroArea160: boolean = false;
  AvtPrefix: array[1..4] of char = #5'AVT';
  AvtReply: array[1..2] of char = '1'#13;
  AvtSpace: string[75] = '';
const
  { Each page starts with plain ASCII, followed by graphics, DEC and national sets. }
  VtAsciiPtr: pointer = nil;
  VtLineDrawPtr: pointer = @VtLineDraw;
  VtDecSupplPtr: pointer = @VtDecSuppl;
  VtUkPtr: pointer = @VtUk;
  VtDutchPtr: pointer = @VtDutch;
  VtFinnishPtr: pointer = @VtFinnish;
  VtFrenchPtr: pointer = @VtFrench;
  VtCanadianPtr: pointer = @VtCanadian;
  VtGermanPtr: pointer = @VtGerman;
  VtItalianPtr: pointer = @VtItalian;
  VtNordicPtr: pointer = @VtNordic;
  VtSpanishPtr: pointer = @VtSpanish;
  VtSwedishPtr: pointer = @VtSwedish;
  VtSwissPtr: pointer = @VtSwiss;
  VtAsciiPtr850: pointer = nil;
  VtLineDrawPtr850: pointer = @VtLineDraw850;
  VtDecSupplPtr850: pointer = @VtDecSuppl850;
  VtUkPtr850: pointer = @VtUk850;
  VtDutchPtr850: pointer = @VtDutch850;
  VtFinnishPtr850: pointer = @VtFinnish850;
  VtFrenchPtr850: pointer = @VtFrench850;
  VtCanadianPtr850: pointer = @VtCanadian850;
  VtGermanPtr850: pointer = @VtGerman850;
  VtItalianPtr850: pointer = @VtItalian850;
  VtNordicPtr850: pointer = @VtNordic850;
  VtSpanishPtr850: pointer = @VtSpanish850;
  VtSwedishPtr850: pointer = @VtSwedish850;
  VtSwissPtr850: pointer = @VtSwiss850;
  VtAsciiPtr857: pointer = nil;
  VtLineDrawPtr857: pointer = @VtLineDraw857;
  VtDecSupplPtr857: pointer = @VtDecSuppl857;
  VtUkPtr857: pointer = @VtUk857;
  VtDutchPtr857: pointer = @VtDutch857;
  VtFinnishPtr857: pointer = @VtFinnish857;
  VtFrenchPtr857: pointer = @VtFrench857;
  VtCanadianPtr857: pointer = @VtCanadian857;
  VtGermanPtr857: pointer = @VtGerman857;
  VtItalianPtr857: pointer = @VtItalian857;
  VtNordicPtr857: pointer = @VtNordic857;
  VtSpanishPtr857: pointer = @VtSpanish857;
  VtSwedishPtr857: pointer = @VtSwedish857;
  VtSwissPtr857: pointer = @VtSwiss857;
  VtAsciiPtr860: pointer = nil;
  VtLineDrawPtr860: pointer = @VtLineDraw860;
  VtDecSupplPtr860: pointer = @VtDecSuppl860;
  VtUkPtr860: pointer = @VtUk860;
  VtDutchPtr860: pointer = @VtDutch860;
  VtFinnishPtr860: pointer = @VtFinnish860;
  VtFrenchPtr860: pointer = @VtFrench860;
  VtCanadianPtr860: pointer = @VtCanadian860;
  VtGermanPtr860: pointer = @VtGerman860;
  VtItalianPtr860: pointer = @VtItalian860;
  VtNordicPtr860: pointer = @VtNordic860;
  VtSpanishPtr860: pointer = @VtSpanish860;
  VtSwedishPtr860: pointer = @VtSwedish860;
  VtSwissPtr860: pointer = @VtSwiss860;
  VtAsciiPtr863: pointer = nil;
  VtLineDrawPtr863: pointer = @VtLineDraw863;
  VtDecSupplPtr863: pointer = @VtDecSuppl863;
  VtUkPtr863: pointer = @VtUk863;
  VtDutchPtr863: pointer = @VtDutch863;
  VtFinnishPtr863: pointer = @VtFinnish863;
  VtFrenchPtr863: pointer = @VtFrench863;
  VtCanadianPtr863: pointer = @VtCanadian863;
  VtGermanPtr863: pointer = @VtGerman863;
  VtItalianPtr863: pointer = @VtItalian863;
  VtNordicPtr863: pointer = @VtNordic863;
  VtSpanishPtr863: pointer = @VtSpanish863;
  VtSwedishPtr863: pointer = @VtSwedish863;
  VtSwissPtr863: pointer = @VtSwiss863;
  VtAsciiPtr865: pointer = nil;
  VtLineDrawPtr865: pointer = @VtLineDraw865;
  VtDecSupplPtr865: pointer = @VtDecSuppl865;
  VtUkPtr865: pointer = @VtUk865;
  VtDutchPtr865: pointer = @VtDutch865;
  VtFinnishPtr865: pointer = @VtFinnish865;
  VtFrenchPtr865: pointer = @VtFrench865;
  VtCanadianPtr865: pointer = @VtCanadian865;
  VtGermanPtr865: pointer = @VtGerman865;
  VtItalianPtr865: pointer = @VtItalian865;
  VtNordicPtr865: pointer = @VtNordic865;
  VtSpanishPtr865: pointer = @VtSpanish865;
  VtSwedishPtr865: pointer = @VtSwedish865;
  VtSwissPtr865: pointer = @VtSwiss865;
  { Source columns for the national character sets. }
  VtNationalKeys: array[1..12] of char = '#@[\]^_`{|}~';
  VtHighBit: array[0..1] of TBitMask = ($00, $80);
const
  FileArea9: set of char = ['0'..'9', 'A'..'F', 'a'..'f'];
  WinPArea: set of char = ['0'..'9'];
  SetuArea: set of char = [#0..#255];
  DgroArea247: set of char = [#0..' ', '"', '*'..'+', '/', ':'..'?', '['..']', '{', '}'];
  SetuArea2: set of char = [#0..' ', '"', ',', ';'..'?', '{', '}'];
  ExtPArea26: byte = 0;
  SessArea: byte = 1;
  InfoArea2: byte = 0;
  SessArea2: byte = 0;
  SetuArea3: string[79] = '';
  SetuArea4: string[21] = '';
  SetuArea5: string[41] = '';
  SetuArea6: integer = 1;
  SetuArea7: integer = 1;
  WinPArea2: char = #176;
  WinPArea3: byte = 0;
  WinPArea4: char = #1;
  WinPArea5: byte = 1;
  WinPArea6: byte = 1;
  WinPArea7: char = #20;
  FileArea10: byte = 1;
  DgroArea248: byte = 1;
  FileArea11: byte = 0;
  FileArea12: byte = 0;
  FileArea13: byte = 0;
  FileArea14: char = #0;
  WinPArea8: byte = 0;
  WinPArea9: byte = 0;
  WinPArea10: byte = 0;
  WinPArea11: byte = 1;
  LastKey: char = #0;
  UserArea5: byte = 0;
  DgroArea249: byte = 0;
  WinPArea12: boolean = true;
  SetuArea8: byte = 0;
  UserArea6: byte = 1;
  SetuArea9: byte = 1;
  WinPArea13: byte = 80;
  WinPArea14: byte = 1;
  WinPArea15: char = #0;
  WinPArea16: char = #7;
  ModeArea: byte = 0;
  ScreArea: byte = 0;
  DgroArea250: byte = 0;
  DialArea2: byte = 0;
  DgroArea251: byte = 0;
  WinPArea17: word = 0;
  FileArea15: byte = 0;
  StarArea3: byte = 0;
  DgroArea252: byte = 0;
  DgroArea253: byte = 0;
  ScreArea2: array[0..16] of word = (0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
  TaskArea: shortint = -1;
  DgroArea254: byte = 0;
  TaskArea2: byte = 0;
  DgroArea255: byte = 0;
  DgroArea256: byte = 1;
  DgroArea257: byte = 0;
  TaskArea3: word = 0;
  WindArea: byte = 0;
  WindArea2: byte = 3;
  DgroArea258: byte = 0;
  ScreenCols: char = 'P';
  CentreCol: byte = 40;
  ScreenRows: char = #25;
  StarArea4: byte = 6;
  StarArea5: byte = 7;
  StarArea6: char = #0;
  StarArea7: char = #0;
  WindArea3: byte = 0;
  WindArea4: byte = 0;
  WindArea5: char = #0;
  WindArea6: byte = 0;
  WindArea7: char = #0;
  DgroArea259: byte = 0;
  WindArea8: word = 0;
  WindArea9: word = 0;
  StarArea8: char = #0;
  StarArea9: char = #0;
  DgroArea260: char = #0;
  WindArea10: byte = 0;
  WindArea11: byte = 0;
  DgroArea261: byte = 0;
  UserArea7: word = 1;
  PbSeArea5: word = 0;
  DgroArea262: byte = 0;
  WinPArea18: boolean = false;
  EngArea4: boolean = false;
  WindArea12: byte = 1;
  DialArea3: boolean = false;
  ErrTArea: boolean = true;
  VideoSeg: word = 47104;
  ModeArea2: char = ' ';
  ModeArea3: char = ' ';
  HostArea3: char = ' ';
  HostArea4: char = ' ';
  ScrArea6: char = ' ';
  ScrArea7: char = ' ';
  UserArea8: char = ' ';
  UserArea9: char = ' ';
  WindArea13: byte = 32;
  WindArea14: char = ' ';
  WindArea15: char = ' ';
  WindArea16: char = ' ';
  WindArea17: char = ' ';
  UserArea10: char = ' ';
  DialArea4: char = ' ';
  DgroArea263: char = #7;
  DgroArea264: char = #3;
  DgroArea265: char = #14;
  DgroArea266: char = #11;
  DgroArea267: char = #30;
  DgroArea268: char = 'q';
  DgroArea269: byte = 0;
  VtBlankRow: string[9] = '         ';
  VtRowEnd: byte = 9;
  DgroArea271: char = ' ';
  DgroArea272: char = ' ';
  DgroArea273: array[0..3] of char = '    ';
  UserArea11: char = ' ';
  SmarArea3: char = ' ';
  CfgArea: array[0..1] of char = ' '#9;
  DgroArea274: char = ' ';
  DgroArea275: array[0..2] of char = '   ';
  FrameBlanks: array[1..5] of char = '     ';
  FrameSpaces: array[0..4] of string[9] = ('         ', '         ', '         ', '         ', '         ');
  DialArea5: byte = 1;
  DgroArea276: byte = 0;
  MousArea: word = 0;
  MousArea2: word = 0;
  MousArea3: byte = 0;
  MousArea4: byte = 0;
  MousArea5: shortint = 0;
  SessArea3: char = #1;
  MouseKeys: array[0..7] of word = (1, 61184, 60928, 60672, 60416, 60160, 59904, 59648);
  MouseBitCount: array[0..7] of TSetting = (0, 1, 1, 2, 1, 2, 2, 3);
  MonthAbbrev: array[0..12] of string[3] = (
    '   ', 'Jan', 'Feb', 'Mar', 'Apr',
    'May', 'Jun', 'Jul', 'Aug', 'Sep',
    'Oct', 'Nov', 'Dec');
  MonthNames: array[0..10] of string[9] = (
    'January', 'February', 'March', 'April', 'May',
    'June', 'July', 'August', 'September', 'October',
    'November');
  DecemberName: string[9] = 'December';
  WeekdayNames: array[0..6] of string[9] = ('Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday');
  MenuArea: boolean = true;
  FidoArea14: byte = 0;
  NodeArea7: string[1] = '-';
  MenuArea2: string[1] = ':';
  StarArea10: byte = 0;
  DgroArea282: byte = 0;
  StrUArea: string[1] = '.';
  WinPArea19: byte = 1;
  WinPArea20: char = ',';
  WinPArea21: byte = 2;
  DgroArea283: char = #16;
  DgroArea284: word = 33797;
  FidoArea15: string[5] = '     ';
  StarArea11: string[5] = '     ';
  StarArea12: byte = 0;
  DgroArea285: byte = 0;
  StarArea13: array[0..1] of word = (0, 0);
  DgroArea286: longint = -1557921863;
  IemsArea: longint = -147671079;
  SetuArea10: byte = 139;
  EngArea5: byte = 0;
  EngArea6: byte = 0;
  KeysArea5: byte = 0;
  KeysArea6: byte = 149;
  KeysArea7: byte = 0;
  StarArea14: longint = 257698193;
  StarArea15: word = 6099;
  EngArea7: byte = 0;
  DgroArea287: byte = 0;
  EngArea8: pointer = nil;
  StarArea16: longint = 0;
  HostLine: byte = 0;
  DgroArea288: byte = 0;
  FaxBlankLine: string[252] = '';
  DgroArea290: char = #0;
  FileArea16: string[81] = '';
  DgroArea291: string[9] = '';
  DialArea6: string[79] = '';
  StarArea17: string[79] = '';
  FileArea17: string[79] = '';
  StarArea18: string[79] = '';
  StarArea19: byte = 0;
  FaxText: string[78] = '';
  KeysArea8: string[9] = '';
  SetuArea11: string[21] = '';
  ProtArea: string[55] = '';
  SessArea5: word = 0;
  StarArea20: word = 0;
  PbSeArea6: byte = 0;
  SessArea6: byte = 0;
  HostArea6: word = 0;
  DgroArea293: word = 0;
  ProtArea2: byte = 0;
  KeysArea9: char = #3;
  StarArea21: char = #255;
  StarArea22: char = #255;
  StarArea23: longint = -1;
  DgroArea294: longint = 0;
  EngArea9: longint = 0;
  DgroArea295: byte = 0;
  PortArea: byte = 0;
  HostArea7: boolean = false;
  HostArea8: boolean = false;
  EngArea10: boolean = false;
  EngArea11: byte = 0;
  EngArea12: byte = 0;
  KeysArea10: byte = 0;
  EngArea13: byte = 0;
  SessArea7: boolean = false;
  KeysArea11: byte = 0;
  HostArea9: byte = 0;
  SessArea8: byte = 0;
  SessArea9: byte = 0;
  LogiArea: byte = 0;
  DgroArea296: byte = 0;
  DgroArea297: byte = 0;
  ScrArea9: byte = 0;
  EngArea14: byte = 0;
  EngArea15: byte = 0;
  EngArea16: byte = 0;
  EngArea17: byte = 0;
  DgroArea298: byte = 0;
  FidoArea16: byte = 0;
  FileArea18: byte = 0;
  DialArea7: boolean = false;
  StarArea24: boolean = false;
  StarArea25: boolean = false;
  StarArea26: byte = 0;
  DgroArea299: byte = 0;
  KeysArea12: byte = 0;
  KeysArea13: byte = 0;
  StarArea27: byte = 0;
  LogiArea2: byte = 0;
  LogiArea3: byte = 0;
  StarArea28: byte = 0;
  DgroArea300: string[8] = '';
  FaxCArea13: byte = 0;
  FaxCArea14: byte = 0;
  ScriArea2: byte = 0;
  EngArea18: byte = 0;
  DgroArea301: array[0..60] of char = #0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0+
    #0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0;
  EngArea19: string[80] = '';
  ModeArea4: boolean = false;
  DgroArea302: byte = 0;
  ProtArea3: array[0..4] of char = #0'|/-\';
  KeysArea14: byte = 0;
  DgroArea303: byte = 0;
  KeysArea15: string[9] = '';
  KeysArea16: string[9] = '';
  KeysArea17: string[9] = '';
  KeysArea18: string[9] = '';
  KeysArea19: string[9] = '';
  KeysArea20: string[9] = '';
  KeysArea21: string[9] = '';
  KeysArea22: string[9] = '';
  FidoArea17: word = 1;
  KeysArea23: word = 0;
  CallArea2: word = 0;
  PhonArea: word = 0;
  CallArea3: word = 0;
  PhonArea2: byte = 0;
  DgroArea304: byte = 0;
  KeysArea24: longint = 0;
  DialArea8: longint = 0;
  EngArea20: byte = 0;
  DgroArea305: byte = 0;
  DgroArea306: string[51] = '';
  DialArea9: longint = 0;
  DialArea10: byte = 0;
  DgroArea307: byte = 0;
  DialArea11: longint = 0;
  DialArea12: word = 0;
  DialArea13: boolean = false;
  DgroArea308: byte = 0;
  DialArea14: longint = 0;
  DialArea15: word = 0;
  DialArea16: longint = 0;
  DialArea17: byte = 0;
  ScrArea10: array[0..2] of boolean = (false, false, false);
  DialArea18: boolean = false;
  EngArea21: boolean = false;
  EngArea22: boolean = false;
  EngArea23: boolean = false;
  ExtPArea27: char = #0;
  DgroArea309: byte = 0;
  ExtPArea28: byte = 1;
  DgroArea310: byte = 0;
  CallArea4: word = 0;
  UserArea12: word = 0;
  PbFiArea: array[0..1] of word = (0, 0);
  NodeArea8: integer = 0;
  FileArea19: char = #0;
  SessArea10: char = #0;
  InfoArea3: byte = 0;
  DgroArea311: byte = 0;
  IemsArea2: byte = 0;
  DgroArea312: byte = 0;
  DialArea19: word = 0;
  CallArea5: longint = 0;
  CallArea6: longint = 0;
  CallArea7: longint = 0;
  CallArea8: longint = 0;
  CallArea9: longint = 0;
  ProtArea4: integer = 0;
  ProtArea5: array[0..3] of integer = (0, 0, 0, 0);
  FidoArea18: boolean = false;
  ImpoArea: boolean = false;
  HostArea10: byte = 0;
  DgroArea313: byte = 0;
  PbFiArea2: char = #0;
  HostArea11: char = #0;
  ImpoArea2: char = #0;
  DgroArea314: byte = 0;
  DgroArea315: byte = 0;
  DgroArea316: char = #0;
  DgroArea317: byte = 0;
  DgroArea318: byte = 0;
  DgroArea319: byte = 0;
  DgroArea320: array[0..246] of char = #0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0+
    #0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0+
    #0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0+
    #0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0+
    #0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0;
  ImpoArea3: byte = 0;
  MailHeader: string[7] = '';
  MailText: string[246] = '';
  FidoArea20: byte = 0;
  FidoArea21: byte = 0;
  InfoArea4: char = #0;
  HostArea12: char = #0;
  FileArea20: integer = -1;
  ExtPArea29: byte = 0;
  DialArea20: byte = 0;
  ExtPArea30: char = #0;
  EngArea24: char = #0;
  ModeArea5: char = #0;
  DgroArea322: byte = 0;
  ModeArea6: longint = 0;
  DialArea21: longint = 0;
  HostArea13: pointer = nil;
  DgroArea323: byte = 0;
  ModeArea7: byte = 0;
  ModeArea8: char = #0;
  ModeArea9: char = #0;
  EngArea25: word = 0;
  FidoArea22: word = 0;
  FaxDArea5: byte = 0;
  FaxDArea6: byte = 0;
  FaxDArea7: byte = 0;
  EngArea26: byte = 0;
  EngArea27: byte = 0;
  DgroArea324: byte = 0;
  PhonArea3: string[8] = '';
  EngArea28: byte = 1;
  KeysArea25: string[9] = '';
  ProtArea6: string[13] = '';
  FileArea21: word = 0;
  EngArea29: boolean = false;
  EngArea30: boolean = false;
  EngArea31: boolean = false;
  StarArea29: byte = 0;
  SessArea11: boolean = false;
  SessArea12: boolean = false;
  EngArea32: boolean = false;
  SessArea13: boolean = false;
  EngArea33: boolean = false;
  EngArea34: boolean = false;
  KeysArea26: byte = 0;
  FileArea22: byte = 0;
  XferArea4: byte = 0;
  KeysArea27: byte = 0;
  DgroArea325: char = #0;
  StarArea30: char = #0;
  KeysArea28: byte = 0;
  DgroArea326: byte = 0;
  EngArea35: string[133] = '';
  EngArea36: string[133] = '';
  EngArea37: string[5] = '';
  EngArea38: string[4] = '';
  FidoArea23: byte = 0;
  ExtPArea31: byte = 0;
  DialArea22: boolean = false;
  EngArea39: byte = 0;
  EngArea40: byte = 0;
  DialArea23: boolean = false;
  EngArea41: byte = 0;
  EngArea42: byte = 0;
  EngArea43: char = #0;
  EngArea44: byte = 0;
  EngArea45: char = #0;
  EngArea46: byte = 0;
  { PC scan codes for A through Z. }
  LetterScans: array[0..26] of TSetting = (
    0, 30, 48, 46, 32, 18, 33, 34, 35, 23, 36, 37,
    38, 50, 49, 24, 25, 16, 19, 31, 20, 22, 47, 17,
    45, 21, 44);
  EngArea47: longint = 0;
  ScrArea11: pointer = nil;
  BaudRates: array[0..15] of longint = (0, 110, 150, 244, 300, 600, 1200, 1800, 2000, 2400, 3600, 4800, 7200, 9600, 19200,
  38400);
  ModeArea10: array[0..1] of longint = (57600, 76800);
  ModeArea11: longint = 115200;
  ConnectRates: array[0..50] of longint = (
    0, 300, 600, 1200, 2400, 4800, 7200, 9600,
    12000, 14400, 16800, 19200, 21600, 24000, 26400, 28800,
    31200, 32000, 33333, 33600, 34000, 36000, 37333, 38000,
    38400, 40000, 41333, 42000, 42666, 44000, 45333, 46000,
    46666, 48000, 49333, 50000, 50666, 52000, 53333, 54000,
    54666, 56000, 57333, 57600, 58000, 58666, 60000, 61333,
    64000, 76800, 115200);

  DgroArea330: array[0..6] of longint = (128000, 2400, 4800, 7200, 9600, 12000, 14400);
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
  EngArea48: array[0..1] of word = (119, 4096);
  PortMask: byte = $80;
  ParityNames: array[0..4] of string[5] = ('None', 'Odd', 'Even', 'Mark', 'Space');
  DgroArea332: byte = 17;
  DgroArea333: byte = 19;
  UartDefaults: array[0..10] of TSetting = (2, 0, 8, 1, 119, 0, 0, 8, 30, 8, 0);
const
  FaxSignature: array[1..6] of char = 'APF10'#26;
  FaxRArea10: string[3] = 'APF';
  DgroArea335: byte = 64;
  DgroArea336: byte = 0;
const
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
const
  CostLimit: longint = 65535;
  { DOS case conversion for characters 128 through 165. }
  DosUpper: array[1..38] of char = 'ÄöEAéAèÄEEEIIIéèêííOôOUUYôöùúùûüAIOU••';
  DosLower: array[1..38] of char = 'áÅÇÉÑÖÜáàâäãåçÑÜÇëëìîïñóòîÅõúõûü†°¢£§§';
  miApArea2: set of char = [#0, ':', '\'];
  DgroArea339: byte = 0;
  DgroArea340: byte = 0;
  OpCrArea2: byte = 0;
  OpCrArea3: byte = 1;
  DgroArea341: byte = 1;
  DgroArea342: byte = 0;
  OpCrArea4: byte = 255;
  OpCrArea5: boolean = false;
  OpCrArea6: byte = 32;
  OpCrArea7: byte = 39;
const
  SwapSize: word = 0;
  ExecArea24: word = 0;
  SwapToEms: byte = 0;
implementation
constructor TCommObjObject.init;
begin end;
procedure TCommObjObject.Dispatch;
begin end;
procedure TCommObjObject.Dispatch3;
begin end;
procedure TCommObjObject.Dispatch4;
begin end;
procedure TCommObjObject.Dispatch5;
begin end;
procedure TCommObjObject.Dispatch6;
begin end;
procedure TCommObjObject.Dispatch7;
begin end;
procedure TCommObjObject.Dispatch8;
begin end;
procedure TCommObjObject.Dispatch9;
begin end;
procedure TCommObjObject.Dispatch36;
begin end;
procedure TCommObjObject.Dispatch37;
begin end;
procedure TCommObjObject.Dispatch12;
begin end;
procedure TCommObjObject.Dispatch13;
begin end;
procedure TCommObjObject.Dispatch14;
begin end;
procedure TCommObjObject.Dispatch15;
begin end;
procedure TCommObjObject.Dispatch16;
begin end;
procedure TCommObjObject.Dispatch17;
begin end;
procedure TCommObjObject.Dispatch18;
begin end;
procedure TCommObjObject.Dispatch19;
begin end;
procedure TCommObjObject.Dispatch20;
begin end;
procedure TCommObjObject.Dispatch21;
begin end;
procedure TCommObjObject.Dispatch22;
begin end;
procedure TCommObjObject.Dispatch23;
begin end;
procedure TCommObjObject.Dispatch24;
begin end;
procedure TCommObjObject.Dispatch25;
begin end;
procedure TCommObjObject.Dispatch26;
begin end;
procedure TCommObjObject.Dispatch27;
begin end;
procedure TCommObjObject.Dispatch28;
begin end;
procedure TCommObjObject.Dispatch29;
begin end;
procedure TCommObjObject.Dispatch30;
begin end;
procedure TCommObjObject.Dispatch31;
begin end;
procedure TCommObjObject.Dispatch32;
begin end;
procedure TCommObjObject.Dispatch33;
begin end;
procedure TCommObjObject.Dispatch34;
begin end;
procedure TCommObjObject.Dispatch35;
begin end;
constructor TObjectView.init;
begin end;
constructor TObjectView2.init;
begin end;
constructor TObjectView3.init;
begin end;
constructor TObjectView4.init;
begin end;
constructor TObjectView5.init;
begin end;
constructor TObjectView6.init;
begin end;
constructor TObjectView7.init;
begin end;
constructor TObjectView8.init;
begin end;
constructor TObjectView9.init;
begin end;
constructor TObjectView10.init;
begin end;
constructor TObjectView11.init;
begin end;
constructor TObjectView12.init;
begin end;
constructor TObjectView13.init;
begin end;
constructor TObjectView14.init;
begin end;
constructor TObjectView15.init;
begin end;
end.
