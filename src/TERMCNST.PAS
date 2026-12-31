{ Default settings and shared tables. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O-,P-,Q-,R-,S-,T-,V-,X+,Y-}

unit TermCnst;
interface
uses Imports;

type
  TCommObjObject = object(TPortObjObject)
    y: array[843..2003] of byte;  { raw bytes of TCommObjObject }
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
  TObjectView = object x: array[0..1206] of byte; constructor init; end;  { raw bytes of TObjectView }
  TObjectView2 = object x: array[0..127] of byte; constructor init; end;  { raw bytes of TObjectView2 }
  TObjectView3 = object x: array[0..304] of byte; constructor init; end;  { raw bytes of TObjectView3 }
  TObjectView4 = object x: array[0..5] of byte; constructor init; end;  { raw bytes of TObjectView4 }
  TObjectView5 = object x: array[0..7] of byte; constructor init; end;  { raw bytes of TObjectView5 }
  TObjectView6 = object x: array[0..11] of byte; constructor init; end;  { raw bytes of TObjectView6 }
  TObjectView7 = object x: array[0..9] of byte; constructor init; end;  { raw bytes of TObjectView7 }
  TObjectView8 = object x: array[0..9] of byte; constructor init; end;  { raw bytes of TObjectView8 }
  TObjectView9 = object x: array[0..11] of byte; constructor init; end;  { raw bytes of TObjectView9 }
  TObjectView10 = object x: array[0..7] of byte; constructor init; end;  { raw bytes of TObjectView10 }
  TObjectView11 = object x: array[0..3] of byte; constructor init; end;  { raw bytes of TObjectView11 }
  TObjectView12 = object x: array[0..531] of byte; constructor init; end;  { raw bytes of TObjectView12 }
  TObjectView13 = object x: array[0..1019] of byte; constructor init; end;  { raw bytes of TObjectView13 }
  TObjectView14 = object x: array[0..23] of byte; constructor init; end;  { raw bytes of TObjectView14 }
  TObjectView15 = object x: array[0..11] of byte; constructor init; end;  { raw bytes of TObjectView15 }
type
  TSetting = 0..255;
  TBitMask = 0..255;
  TAction = 0..255;
  TFaxCode = packed record
    Code, Bits: word;  { code, bits }
  end;

const
  MainArea: byte = 1;  { referenced in EXECSWAP, TERMMAIN }
  ExecArea: byte = 1;  { referenced in EXECSWAP, TERMMAIN }
  ExecArea2: byte = 0;  { referenced in EXECSWAP }
  MainArea2: byte = 1;  { referenced in EXECSWAP, TERMMAIN }
  MainArea3: byte = 0;  { referenced in EXECSWAP, TERMMAIN }
  MainArea4: byte = 1;  { referenced in EXECSWAP, TERMMAIN }
  ExecArea3: word = 20000;  { referenced in EXECSWAP }
  ScriArea: byte = 0;  { referenced in SCRIPTUI, SETUPINT }
  DgroArea: byte = 0;  { byte for TERMCNST }
  ScrArea: string[10] = '';  { referenced in TERMSCR }
  ScreenShades: array[0..4] of string[2] = ('', #219#219, #219#219, #178#178, #177#177);  { screen shades }
  { DOS device name for the expanded memory manager. }
  EmsDriver: array[1..12] of char = #0#0#9'EMMXXXX0'#0;  { referenced in EMSPROBE }
  NewlineModes: array[0..2] of string[5] = ('None', 'Strip', 'CR+LF');  { newline modes }
  KeyTArea: byte = 1;  { referenced in KEYTABLE, STARTUP }
  DgroArea3: byte = 0;  { byte for TERMCNST }
  StarArea: pointer = nil;  { referenced in KEYTABLE, STARTUP }
  KeyTArea2: longint = -171798643;  { referenced in KEYTABLE }
  KeyTArea3: word = 6016;  { referenced in KEYTABLE }
  DgroArea4: byte = 0;  { referenced in KEYTABLE }
  DgroArea5: byte = 0;  { byte for TERMCNST }
  KeyTArea4: byte = 0;  { referenced in KEYTABLE }
  DgroArea6: byte = 0;  { byte for TERMCNST }
  KeysArea: longint = 0;  { referenced in KEYTABLE, TERMKEYS }
  EngArea: longint = 0;  { referenced in STARTUP, TERMENG }
  InfoArea: longint = -1;  { referenced in INFOTEXT }
  DgroArea7: byte = 1;  { referenced in FIDOMAIL, HOSTMAIL }
  FidoArea: byte = 0;  { referenced in FIDOMAIL, HOSTMODE }
  FidoArea2: byte = 6;  { referenced in FIDOMAIL }
  DgroArea8: byte = 0;  { byte for TERMCNST }
  DgroArea9: byte = 0;  { referenced in STARTUP, USERPROF }
  UserArea: byte = 188;  { referenced in USERPROF }
  UserArea2: byte = 1;  { referenced in USERPROF }
  UserArea3: byte = 1;  { referenced in USERPROF }
  UserArea4: byte = 1;  { referenced in USERPROF }
  DgroArea10: byte = 0;  { byte for TERMCNST }
  CallArea: byte = 0;  { referenced in CALLSTAT }
  DgroArea11: byte = 0;  { byte for TERMCNST }
const
  KeysArea2: pointer = nil;  { referenced in DIALOGS, STARTUP }
  EngArea2: byte = 0;  { referenced in TERMENG }
  DgroArea12: byte = 0;  { byte for TERMCNST }
  DgroArea13: word = 4096;  { referenced in TERMENG, UARTPORT }
  UartArea: word = 1024;  { referenced in UARTPORT }
  DgroArea14: word = 40960;  { referenced in APFOSSIL, TERMENG }
  FossArea: byte = 0;  { referenced in APFOSSIL, MODEMED }
  FossArea2: longint = 0;  { referenced in APFOSSIL }
  FossArea3: byte = 255;  { referenced in APFOSSIL }
  FossArea4: byte = 255;  { referenced in APFOSSIL }
  FossArea5: word = 1024;  { referenced in APFOSSIL }
  DgroArea15: byte = 0;  { byte for TERMCNST }
  ExtPArea: pointer = nil;  { referenced in EXTPROTO, FAXCOMM }
  XferArea: pointer = nil;  { referenced in EXTPROTO, FAXCOMM }
  XferArea2: word = 0;  { referenced in FAXCOMM, FIDOMAIL }
  FidoArea3: byte = 0;  { referenced in EXTPROTO, FIDOMAIL }
  ExtPArea2: boolean = false;  { referenced in EXTPROTO, FIDOMAIL }
  ExtPArea3: byte = 0;  { referenced in EXTPROTO }
  DgroArea16: byte = 0;  { byte for TERMCNST }
  XferArea3: string[51] = '';  { referenced in EXTPROTO, HOSTMESS }
  BitCArea: word = 0;  { word for TERMCNST }
  BitCArea2: word = 0;  { word for TERMCNST }
  BitCArea3: word = 0;  { word for TERMCNST }
  BitCArea4: word = 0;  { word for TERMCNST }
  TransferWork: string[20] = '';  { transfer work }
  ExtPArea4: byte = 0;  { referenced in EXTPROTO, FIDOMAIL }
  FidoArea4: byte = 0;  { referenced in EMSILINK, EXTPROTO }
  ExtPArea5: byte = 0;  { referenced in EXTPROTO }
  ExtPArea6: longint = 0;  { referenced in EXTPROTO }
  ExtPArea7: longint = 0;  { referenced in EXTPROTO }
  ExtPArea8: longint = 0;  { referenced in EXTPROTO }
  ExtPArea9: word = 0;  { referenced in EXTPROTO }
  ExtPArea10: longint = 0;  { referenced in EXTPROTO }
  ExtPArea11: longint = 0;  { referenced in EXTPROTO }
  ExtPArea12: byte = 0;  { referenced in EXTPROTO }
  ExtPArea13: byte = 0;  { referenced in EXTPROTO }
  ExtPArea14: boolean = false;  { referenced in EXTPROTO }
  ExtPArea15: byte = 0;  { referenced in EXTPROTO }
  ExtPArea16: boolean = false;  { referenced in EXTPROTO }
  DgroArea18: byte = 0;  { byte for TERMCNST }
  TransferRate: real = 0.0;  { referenced in EXTPROTO }
  ExtPArea18: word = 0;  { referenced in EXTPROTO }
  TransferTotal: word = 0;  { referenced in EXTPROTO }
  ExtPArea19: word = 0;  { referenced in EXTPROTO }
  ExtPArea20: byte = 0;  { referenced in EXTPROTO }
  ExtPArea21: byte = 0;  { referenced in EXTPROTO }
  DgroArea20: word = 65535;  { referenced in EXTPROTO }
  TransferStart: byte = 0;  { referenced in EXTPROTO }
  WeekdayCodes: array[0..6] of string[2] = ('', 'MO', 'TU', 'WE', 'TH', 'FR', 'SA');  { weekday codes }
  { archive types }
  ArchiveTypes: array[0..12] of string[3] = ('SU', 'ARC', 'ARJ', 'ZIP', 'LHA', 'LZH', 'DWC', 'SQZ', 'ZOO', 'PAK', 'HYP',
  'RAR', 'EXE');
  { image types }
  ImageTypes: array[0..11] of string[3] = ('J', 'GIF', 'PCX', 'JPG', 'GFB', 'BMP', 'TGA', 'EPS', 'LBM', 'APF', 'PCL',
  'TIF');
  MediaTypes: array[0..5] of string[3] = ('WPG', 'WAV', 'MOD', 'VOC', 'MID', 'SND');  { media types }
  ScrArea3: byte = 0;  { referenced in CDPLAYER, ERRTRAP }
  DgroArea25: byte = 0;  { referenced in ERRTRAP }
const
  DgroArea26: string[8] = 'SMART';  { referenced in DIALER, SMARTPAD }
  SmarArea: byte = 0;  { referenced in SMARTPAD, TERMSCR }
  SmarArea2: boolean = true;  { referenced in SMARTPAD }
  DgroArea27: byte = 0;  { byte for TERMCNST }
const
  { Host menu selections and numbered options. }
  HostCommandKeys: array[1..26] of char = 'AFTDUHINLECMRPBSOKG0123456';  { referenced in HOSTMODE }
  EmulArea: byte = 0;  { referenced in TERMEMUL, TERMENG }
  DgroArea29: byte = 0;  { byte for TERMCNST }
  EmulArea2: pointer = nil;  { referenced in STARTUP, TERMEMUL }
  EmulArea3: char = #0;  { referenced in TERMEMUL }
  DgroArea30: byte = 0;  { byte for TERMCNST }
  { VT100 special graphics on the PC display, including the CP437 frame pieces. }
  VtGraphics: array[1..33] of char = '  '#4'∞'#9#12#13#10'¯Ò'#18#11'Ÿø⁄¿≈ƒƒƒƒƒ√¥¡¬≥ÛÚ„ÿú'#7;  { vt graphics }
  EmulArea4: byte = 0;  { referenced in DIALOGS, TERMEMUL }
  EmulArea5: char = #0;  { referenced in TERMEMUL, TERMENG }
  DgroArea32: byte = 0;  { byte for TERMCNST }
  EmulArea6: char = #0;  { referenced in TERMEMUL }
  EmulArea7: byte = 0;  { referenced in TERMEMUL }
  EmulArea8: byte = 1;  { referenced in TERMEMUL }
  EmulArea9: byte = 0;  { referenced in TERMEMUL }
  EmulArea10: byte = 1;  { referenced in TERMEMUL }
  EmulArea11: byte = 0;  { referenced in TERMEMUL }
  TabStops: array[0..16] of TBitMask = (  { referenced in TERMEMUL }
    $00, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02,
    $02, $02, $02, $02, $02);
  EmulArea13: byte = 0;  { referenced in TERMEMUL }
  EmulArea14: byte = 0;  { referenced in TERMEMUL }
  EmulArea15: boolean = false;  { referenced in TERMEMUL }
  EmulArea16: byte = 0;  { referenced in TERMEMUL }
  EmulArea17: byte = 0;  { referenced in TERMEMUL }
  EmulArea18: byte = 0;  { referenced in TERMEMUL }
  DgroArea33: byte = 0;  { byte for TERMCNST }
  EmulArea19: char = #0;  { referenced in TERMEMUL }
  DgroArea34: byte = 0;  { byte for TERMCNST }
  ScrArea4: word = 0;  { referenced in CPUPROBE, TERMSCR }
  DgroArea35: boolean = false;  { referenced in CPUPROBE, TERMSCR }
  DgroArea36: byte = 0;  { referenced in CPUPROBE, TERMSCR }
  DgroArea37: byte = 0;  { referenced in CPUPROBE, TERMSCR }
  DgroArea38: byte = 0;  { byte for TERMCNST }
  CpuPArea: byte = 0;  { referenced in CPUPROBE, STARTUP }
  DgroArea39: byte = 0;  { referenced in TERMSCR }
  CpuPArea2: byte = 0;  { referenced in CPUPROBE, TERMSCR }
  DgroArea40: byte = 0;  { byte for TERMCNST }
  DgroArea41: byte = 0;  { referenced in CPUPROBE, TERMSCR }
  DgroArea42: byte = 0;  { referenced in TERMSCR }
  DgroArea43: byte = 0;  { referenced in CPUPROBE, TERMSCR }
  DgroArea44: byte = 0;  { byte for TERMCNST }
  ScrArea5: integer = -1;  { referenced in CPUPROBE, HOSTMODE }
  DgroArea45: byte = 0;  { referenced in CPUPROBE, TERMSCR }
  DgroArea46: byte = 0;  { referenced in TERMSCR }
  DgroArea47: byte = 0;  { referenced in FORMCOUN }
  DgroArea48: byte = 0;  { byte for TERMCNST }
  FaxRArea: byte = 0;  { referenced in FAXPICK, FAXRECV }
  DgroArea49: byte = 0;  { byte for TERMCNST }
  FaxRArea2: byte = 1;  { referenced in FAXRECV }
  DgroArea50: byte = 0;  { referenced in FAXRECV }
  FaxRArea3: byte = 0;  { referenced in FAXRECV }
  FaxRetryDelay: array[0..2] of TBitMask = ($00, $20, $4E);  { referenced in FAXRECV }
  DgroArea51: word = 65535;  { referenced in FAXRECV }
  FaxRArea5: byte = 0;  { referenced in FAXRECV }
  FaxRArea6: byte = 0;  { referenced in FAXRECV }
  DgroArea52: word = 1;  { referenced in FAXPRINT }
  FaxPArea: word = 0;  { referenced in FAXPRINT }
  FaxPArea2: word = 60;  { referenced in FAXPRINT }
  PclReset: string[3] = #27'E';  { referenced in FAXPRINT }
  PclHighRes: string[7] = #27'*t300R';  { referenced in FAXPRINT }
  PclLowRes: string[7] = #27'*t150R';  { referenced in FAXPRINT }
  PclRasterOn: string[5] = #27'*r0A';  { referenced in FAXPRINT }
  PclRasterOff: string[5] = #27'*rB';  { referenced in FAXPRINT }
  PclData: string[3] = #27'*b';  { referenced in FAXPRINT }
  PclWidth: string[1] = 'W';  { referenced in FAXPRINT }
  PclRunLength: string[5] = #27'*b2M';  { referenced in FAXPRINT }
  PclDelta: string[5] = #27'*b3M';  { referenced in FAXPRINT }
  PclSkip: string[5] = #27'*b0W';  { referenced in FAXPRINT }
  PclMove: string[3] = #27'*b';  { referenced in FAXPRINT }
  PclRows: string[1] = 'Y';  { referenced in FAXPRINT }
  PclMargin: string[5] = #27'&l1E';  { referenced in FAXPRINT }
  PclWideLine: string[11] = #27'*b6W'#129#255#129#255#213#255;  { referenced in FAXPRINT }
  PclShortLine: string[9] = #27'*b4W'#129#255#235#255;  { referenced in FAXPRINT }
  EpsonReset: string[5] = #27'@';  { referenced in FAXPRINT }
  FormFeed: string[3] = #12;  { referenced in FAXPRINT }
  FaxModeBits: array[0..3] of TSetting = (0, 1, 1, 3);  { fax mode bits }
  FidoArea5: pointer = nil;  { referenced in EMSILINK, FIDOMAIL }
  FidoArea6: byte = 0;  { referenced in EMSILINK, FIDOMAIL }
  FidoArea7: byte = 0;  { referenced in EMSILINK, FIDOMAIL }
  FidoArea8: boolean = false;  { referenced in EMSILINK, FIDOMAIL }
  DgroArea61: byte = 0;  { byte for TERMCNST }
  HostArea: byte = 0;  { referenced in FIDOMAIL, HOSTMODE }
  FidoArea9: byte = 0;  { referenced in FIDOMAIL, HOSTMODE }
  FidoArea10: boolean = false;  { referenced in FIDOMAIL, HOSTMODE }
  HostArea2: byte = 1;  { referenced in HOSTMODE, NODELIST }
  NodeArea: byte = 1;  { referenced in NODELIST }
  NodeArea2: byte = 2;  { referenced in NODELIST }
  NodeArea3: byte = 4;  { referenced in FIDOMAIL, NODELIST }
  NodeArea4: byte = 8;  { referenced in NODELIST }
  NodeMasks: array[0..2] of TBitMask = ($10, $20, $40);  { referenced in NODELIST }
  NodeArea6: byte = 128;  { referenced in NODELIST }
  IrqOffsets: array[0..8] of TSetting = (0, 8, 24, 40, 56, 0, 0, 1, 2);  { referenced in IRQPROBE }
  DgroArea63: byte = 3;  { referenced in IRQPROBE }
  IrqCascade: array[0..1] of TSetting = (0, 4);  { referenced in IRQPROBE }
  FaxRArea7: pointer = nil;  { referenced in FAXDIAL, FAXPICK }
  FileArea: shortint = 0;  { referenced in FILEMGR }
  FileArea2: char = #0;  { referenced in FILEMGR }
  FileArea3: string[13] = '*.*';  { referenced in FILEMGR }
  FileArea4: string[13] = '*.*';  { referenced in FILEMGR }
  FileArea5: integer = 1;  { referenced in FILEMGR }
  FileArea6: word = 1;  { referenced in FILEMGR }
  FileArea7: integer = 1;  { referenced in FILEMGR }
  FileArea8: word = 1;  { referenced in FILEMGR }
  FaxRArea8: pointer = nil;  { referenced in FAXDIAL, FAXRECV }
  FaxDArea: longint = 0;  { referenced in FAXDIAL }
  FaxDArea2: longint = 0;  { referenced in FAXDIAL }
  FaxRArea9: longint = -1;  { referenced in FAXDIAL, FAXRECV }
  FaxDArea3: byte = 1;  { referenced in FAXDIAL }
  DgroArea65: byte = 0;  { byte for TERMCNST }
  FaxDArea4: word = 65535;  { referenced in FAXDIAL, OPCRT }
  DgroArea66: word = 73;  { referenced in FAXQUEUE }
  FaxQArea: word = 182;  { referenced in FAXQUEUE }
  OpCrArea: word = 546;  { referenced in FAXQUEUE, OPCRT }
  LineEnd: array[1..2] of char = #13#10;  { referenced in FAXQUEUE }
  FaxCArea: word = 8;  { referenced in FAXCLASS }
  FaxCArea2: word = 25;  { referenced in FAXCLASS }
  FaxCArea3: word = 500;  { referenced in FAXCLASS, WINDOWS }
  FaxScanTimes: array[0..15] of TSetting = (0, 0, 5, 5, 10, 5, 10, 10, 20, 10, 20, 20, 40, 20, 40, 40);  { fax scan times }
  FaxScanCodes: array[0..11] of TSetting = (112, 112, 16, 16, 32, 16, 32, 32, 0, 32, 0, 0);  { fax scan codes }
  FaxRateText: array[0..3] of TSetting = (64, 0, 64, 64);  { fax rate text }
  FaxModulations: array[0..4] of string[3] = ('24', '48', '72', '96', '121');  { fax modulations }
  FaxFastPrefix: array[1..2] of char = #3'1';  { fax fast prefix }
  FaxRateTail: array[0..6] of word = (13620, 2400, 4800, 7200, 9600, 12000, 14400);  { fax rate tail }
const
  DgroArea72: word = 1;  { referenced in FAXDATA }
  DgroArea73: word = 2;  { referenced in FAXCLASS }
  FaxVArea: word = 546;  { referenced in FAXCLASS, FAXVIEW }
  DgroArea74: word = 1092;  { referenced in FAXCLASS, FAXDIAL }
  DgroArea75: word = 1092;  { referenced in FAXCLASS }
  DgroArea76: word = 18;  { referenced in FAXCLASS, FAXQUEUE }
  FaxOptions: string[41] = 'ATE0Q0V1X3S0=0S2=43';  { referenced in FAXCLASS }
  DgroArea77: word = 10000;  { referenced in FAXCLASS }
  DgroArea78: word = 10;  { referenced in FAXCLASS }
  FaxCArea5: word = 500;  { referenced in FAXCLASS }
  DgroArea79: word = 20;  { referenced in FAXCLASS }
  FaxCArea6: word = 1000;  { referenced in FAXCLASS }
  DgroArea80: word = 250;  { referenced in FAXCLASS }
  FaxCArea7: word = 40;  { referenced in FAXCLASS }
  FaxCArea8: word = 200;  { referenced in FAXCLASS }
  DgroArea81: array[0..1] of word = (500, 18);  { referenced in FAXCLASS }
  DgroArea82: word = 20;  { referenced in FAXCLASS }
  FaxCArea9: word = 500;  { referenced in FAXCLASS }
  DgroArea83: word = 3;  { referenced in FAXCLASS }
  FaxCArea10: word = 54;  { referenced in FAXCLASS }
  DgroArea84: word = 2;  { referenced in FAXDATA }
  FaxArea: word = 16;  { referenced in APFAX }
  FaxCArea11: array[0..5] of char = 'APF10'#26;  { referenced in APFAX, FAXCLASS }
  FaxCArea12: string[79] = 'APFAX.FNT';  { referenced in APFAX, FAXCONV }
  DgroArea85: word = 50;  { referenced in APFAX }
  DgroArea86: word = 0;  { referenced in APFAX }
  DgroArea87: word = 4;  { referenced in APFAX }
  DgroArea88: word = 3;  { referenced in APFAX }
  FaxState: byte = 0;  { referenced in APFAX }
  FaxBitMask: array[0..8] of TBitMask = ($00, $80, $40, $20, $10, $08, $04, $02, $01);  { fax bit mask }
  FaxArea2: word = 24576;  { referenced in APFAX }
  DgroArea91: longint = 134351888;  { referenced in APFAX }
  FaxArea3: longint = 268637232;  { referenced in APFAX }
  FaxArea4: word = 1;  { referenced in APFAX }
  FaxArea5: word = 12;  { referenced in APFAX }
  FaxArea6: word = 1;  { referenced in APFAX }
  FaxArea7: word = 16;  { referenced in APFAX }
  FaxFlags: array[0..1] of TBitMask = ($10, $20);  { fax flags }
  { Group 3 terminating runs and multiples of 64 pixels. }
  FaxWhiteTerm: array[0..63] of TFaxCode = (  { referenced in APFAX }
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
  FaxWhiteMakeup: array[0..39] of TFaxCode = (  { referenced in APFAX }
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
  FaxBlackTerm: array[0..63] of TFaxCode = (  { referenced in APFAX }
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
  FaxBlackMakeup: array[0..39] of TFaxCode = (  { referenced in APFAX }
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
  FaxLeftMask: array[0..7] of TBitMask = ($FF, $80, $C0, $E0, $F0, $F8, $FC, $FE);  { fax left mask }
  DgroArea94: longint = 56559295;  { referenced in APFAX }
  DgroArea95: longint = 7078104;  { referenced in APFAX }
const
  { Operator characters and precedence actions for the expression stack. }
  FormulaTokens: string[21] = #1' <>=ÿÚÛ|+-&*/\!^ˆF()';  { referenced in FORMSCRI }
  FormulaRank: array[1..21, 1..21] of TAction = (  { formula rank }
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
  FormulaFlags: array[0..32] of TAction = (  { formula flags }
    1, 1, 0, 0, 1, 1, 0,
    0, 1, 1, 0, 1, 1, 0,
    0, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 1, 1, 1, 0,
    0, 1, 1, 0, 0);
const
  CdPlArea: byte = 0;  { referenced in CDPLAYER, NUMFMT }
  DgroArea98: byte = 0;  { byte for TERMCNST }
  CdPlArea2: byte = 0;  { referenced in CDPLAYER, NUMFMT }
  DgroArea99: byte = 0;  { referenced in CDPLAYER, TERMSCR }
  NumFArea: byte = 0;  { referenced in CDPLAYER, FILEMANA }
  DgroArea100: byte = 0;  { byte for TERMCNST }
  NumFArea2: longint = 0;  { referenced in NUMFMT }
  DgroArea101: word = 273;  { referenced in COMPB }
  BPlusOptions: string[80] = '#IB1,SSxx,GF,PB,DT';  { bplus options }
  DgroArea103: word = 0;  { referenced in COMPB }
  DgroArea104: word = 20;  { referenced in COMPB }
  DgroArea105: byte = 0;  { byte for TERMCNST }
  BPlusMask: array[0..7] of TBitMask = ($FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF);  { referenced in COMPB }
  BPlusDefaults: array[0..3] of word = (20, 212, 0, 0);  { referenced in COMPB }
  CompArea2: byte = 1;  { referenced in COMPB }
  CompArea3: byte = 16;  { referenced in COMPB }
  DgroArea107: word = 0;  { referenced in PROTHELP }
  DgroArea108: word = 0;  { referenced in PROTHELP }
  DgroArea109: byte = 13;  { referenced in PROTHELP }
  DgroArea110: byte = 0;  { byte for TERMCNST }
  DgroArea111: word = 364;  { referenced in PROTHELP }
  DgroArea112: word = 60;  { referenced in PROTHELP }
  DgroArea113: array[0..1] of word = (30, 0);  { referenced in PROTHELP }
  DgroArea114: byte = 4;  { referenced in APKERMIT }
  KermitQuote: array[0..1] of TBitMask = ($00, $26);  { referenced in APKERMIT }
  KermArea: word = 182;  { referenced in APKERMIT }
  DgroArea116: word = 20;  { referenced in APKERMIT }
  KermArea2: word = 1000;  { referenced in APKERMIT }
  DgroArea117: word = 5;  { referenced in APKERMIT }
  DgroArea118: byte = 0;  { byte for TERMCNST }
  KermitLocal: array[1..13] of char = 'P'#5#0#0#13'#Y1~'#0#0#0#0;  { referenced in APKERMIT }
  KermitRemote: array[1..12] of char = 'P'#5#0#0#13'# 1 '#0#0#0;  { referenced in APKERMIT }
  KermitStates: array[0..3] of TSetting = (0, 1, 2, 5);  { kermit states }
  KermitStart: array[0..1] of TSetting = (0, 1);  { kermit start }
  KermitSend: array[0..3] of TSetting = (0, 3, 4, 5);  { kermit send }
  KermitRecv: array[0..3] of TSetting = (0, 3, 4, 5);  { kermit recv }
  KermitIdle: byte = 0;  { kermit idle }
  KermitWait: array[0..2] of TSetting = (3, 4, 5);  { referenced in APKERMIT }
  KermitEnd: array[0..4] of TSetting = (0, 3, 4, 5, 0);  { kermit end }
  DgroArea128: byte = 0;  { referenced in APZMODEM, EXTPROTO }
  DgroArea129: byte = 1;  { referenced in APZMODEM, EXTPROTO }
  ExtPArea23: byte = 1;  { referenced in APZMODEM, EXTPROTO }
  ZmodArea: byte = 1;  { referenced in APZMODEM }
  FidoArea11: byte = 1;  { referenced in APZMODEM, FIDOMAIL }
  ZmodArea2: byte = 0;  { referenced in APZMODEM, EXTPROTO }
  ZmodArea3: byte = 0;  { referenced in APZMODEM, FIDOMAIL }
  ZmodArea4: word = 0;  { referenced in APZMODEM, EXTPROTO }
  ZmodArea5: longint = 0;  { referenced in APZMODEM, EXTPROTO }
  ZmodArea6: word = 18;  { referenced in APZMODEM }
  FidoArea12: word = 364;  { referenced in APZMODEM, FIDOMAIL }
  DgroArea130: byte = 3;  { referenced in APZMODEM }
  DgroArea131: byte = 0;  { byte for TERMCNST }
  ZmodArea7: word = 50;  { referenced in APZMODEM }
  DgroArea132: word = 0;  { referenced in APZMODEM }
  DgroArea133: word = 20;  { referenced in APZMODEM }
  DgroArea134: array[0..1] of word = (1024, 8192);  { array for TERMCNST }
  ZmodemWindows: array[0..1] of word = (2048, 16384);  { zmodem windows }
  ZmodemPad: byte = 0;  { zmodem pad }
const
  ZmodemReceive: array[1..4] of char = 'rz'#13#0;  { referenced in APZMODEM }
  DgroArea137: byte = 5;  { referenced in APXMODEM, APYMODEM }
  DgroArea138: word = 182;  { referenced in APXMODEM }
  DgroArea139: word = 5;  { referenced in APXMODEM, APYMODEM }
  DgroArea140: word = 1000;  { referenced in APXMODEM, APYMODEM }
  DgroArea141: byte = 0;  { byte for TERMCNST }
const
  DgroArea142: byte = 26;  { referenced in APABSPCL }
  AbsPArea: integer = 0;  { referenced in APABSPCL }
  DgroArea143: byte = 9;  { referenced in APYMODEM, APZMODEM }
  ExtPArea24: array[0..1] of word = (0, 57344);  { referenced in APKERMIT, APXMODEM }
  ZmodArea9: boolean = false;  { referenced in APZMODEM, EXTPROTO }
  DgroArea144: byte = 0;  { byte for TERMCNST }
  BlockProtocols: array[0..5] of string[10] = (  { block protocols }
    'Xmodem', 'XmodemCRC', 'Xmodem1K', 'Xmodem1KG', 'Ymodem',
    'YmodemG');
  OtherProtocols: string[10] = 'Zmodem';  { referenced in EXTPROTO }
  { more protocols }
  MoreProtocols: array[0..5] of string[10] = ('Kermit', 'Ascii', 'BPlus', 'ZedZap', 'UserProt2', 'UserProt3');
  ProtocolEnd: char = #0;  { protocol end }
const
  EngArea3: byte = 0;  { referenced in APCOM, APZMODEM }
  DgroArea148: byte = 0;  { byte for TERMCNST }
  DgroArea149: word = 0;  { referenced in APDIGI14, EXTPROTO }
  DgroArea150: byte = 0;  { referenced in APDIGI14, EXTPROTO }
  DgroArea151: byte = 0;  { byte for TERMCNST }
  DgroArea152: word = 0;  { referenced in APDIGI14, EXTPROTO }
  DigiArea: string[5] = '    ';  { referenced in APDIGI14, EXTPROTO }
  DigiArea2: string[4] = '    ';  { referenced in APDIGI14, EXTPROTO }
  MailFlags: array[0..1] of TBitMask = ($01, $01);  { referenced in APDIGI14, FIDOMAIL }
  DgroArea153: byte = 4;  { referenced in APDIGI14 }
  DigiArea3: array[0..2] of pointer = (nil, nil, nil);  { referenced in APDIGI14 }
  DigiArea4: byte = 0;  { referenced in APDIGI14 }
  DgroArea154: byte = 0;  { byte for TERMCNST }
const
  DigiArea5: word = 0;  { referenced in APDIGI14, CAPIISDN }
  DigiArea6: pointer = nil;  { referenced in APDIGI14, ISDNUTIL }
  IsdnArea: word = 0;  { referenced in ISDNUTIL }
  IsdnArea2: word = 0;  { referenced in ISDNUTIL }
  { referenced in ISDNUTIL }
  DgroArea155: array[0..96] of word = (16713, 33, 35, 37, 39, 41, 44, 46, 49, 52, 55, 58, 62, 65, 69, 73, 78, 82, 87, 93,
  98, 104, 110, 117, 123,
    131, 139, 147, 156, 165, 175, 185, 196, 208, 220, 233, 247, 262, 277, 294, 311, 330, 349, 370, 392, 415, 440, 466,
  494, 523, 554, 587, 622,
    659, 698, 740, 784, 831, 880, 932, 987, 1047, 1109, 1175, 1245, 1329, 1397, 1480, 1568, 1661, 1760, 1865, 1976, 2093,
  2217, 2349, 2489,
    2637, 2794, 2960, 3136, 3322, 3520, 3729, 3951, 4186, 4435, 4699, 4978, 5274, 5588, 5920, 6272, 6645, 7040, 7459,
  7902);
  NoteNumbers: array[0..13] of TSetting = (10, 11, 12, 1, 1, 2, 3, 4, 5, 6, 6, 7, 8, 9);  { note numbers }
  SounArea: integer = 0;  { referenced in SOUNDQ }
  SounArea2: byte = 0;  { referenced in SOUNDQ }
  DgroArea157: byte = 0;  { byte for TERMCNST }
  SounArea3: byte = 1;  { referenced in SOUNDQ }
  DgroArea158: byte = 0;  { byte for TERMCNST }
  SounArea4: integer = -1;  { referenced in SOUNDQ }
  SounArea5: byte = 1;  { referenced in SOUNDQ }
  DgroArea159: byte = 0;  { byte for TERMCNST }
  OplPorts: array[0..1] of word = ($0388, $0389);  { referenced in SOUNDQ }
  EmulArea20: byte = 3;  { referenced in TERMEMUL }
  EmulArea21: char = #25;  { referenced in DIALOGS, IEMSI }
  EmulArea22: char = 'P';  { referenced in DIALOGS, IEMSI }
  StarArea2: byte = 3;  { referenced in DIALOGS, SETUPGEN }
  EmulArea23: boolean = false;  { referenced in TERMEMUL, TERMKEYS }
  EmulArea24: byte = 0;  { referenced in TERMCFG, TERMEMUL }
  KeysArea3: byte = 1;  { referenced in TERMEMUL, TERMKEYS }
  DialArea: boolean = true;  { referenced in DIALOGS, PROTOMSG }
  EmulArea25: byte = 1;  { referenced in DIALER, TERMEMUL }
  EmulArea26: byte = 0;  { referenced in TERMEMUL, TERMKEYS }
  SounArea7: byte = 0;  { referenced in SOUNDQ }
  DgroArea160: boolean = false;  { referenced in TERMEMUL }
  AvtPrefix: array[1..4] of char = #5'AVT';  { referenced in TERMEMUL, TERMKEYS }
  AvtReply: array[1..2] of char = '1'#13;  { referenced in TERMEMUL, TERMKEYS }
  AvtSpace: string[75] = '';  { avt space }
const
  { Each page starts with plain ASCII, followed by graphics, DEC and national sets. }
  VtAsciiPtr: pointer = nil;  { vt ascii ptr }
  VtLineDrawPtr: pointer = @VtLineDraw;  { vt line draw ptr }
  VtDecSupplPtr: pointer = @VtDecSuppl;  { vt dec suppl ptr }
  VtUkPtr: pointer = @VtUk;  { vt uk ptr }
  VtDutchPtr: pointer = @VtDutch;  { vt dutch ptr }
  VtFinnishPtr: pointer = @VtFinnish;  { vt finnish ptr }
  VtFrenchPtr: pointer = @VtFrench;  { vt french ptr }
  VtCanadianPtr: pointer = @VtCanadian;  { vt canadian ptr }
  VtGermanPtr: pointer = @VtGerman;  { vt german ptr }
  VtItalianPtr: pointer = @VtItalian;  { vt italian ptr }
  VtNordicPtr: pointer = @VtNordic;  { vt nordic ptr }
  VtSpanishPtr: pointer = @VtSpanish;  { vt spanish ptr }
  VtSwedishPtr: pointer = @VtSwedish;  { vt swedish ptr }
  VtSwissPtr: pointer = @VtSwiss;  { vt swiss ptr }
  VtAsciiPtr850: pointer = nil;  { vt ascii ptr850 }
  VtLineDrawPtr850: pointer = @VtLineDraw850;  { vt line draw ptr850 }
  VtDecSupplPtr850: pointer = @VtDecSuppl850;  { vt dec suppl ptr850 }
  VtUkPtr850: pointer = @VtUk850;  { vt uk ptr850 }
  VtDutchPtr850: pointer = @VtDutch850;  { vt dutch ptr850 }
  VtFinnishPtr850: pointer = @VtFinnish850;  { vt finnish ptr850 }
  VtFrenchPtr850: pointer = @VtFrench850;  { vt french ptr850 }
  VtCanadianPtr850: pointer = @VtCanadian850;  { vt canadian ptr850 }
  VtGermanPtr850: pointer = @VtGerman850;  { vt german ptr850 }
  VtItalianPtr850: pointer = @VtItalian850;  { vt italian ptr850 }
  VtNordicPtr850: pointer = @VtNordic850;  { vt nordic ptr850 }
  VtSpanishPtr850: pointer = @VtSpanish850;  { vt spanish ptr850 }
  VtSwedishPtr850: pointer = @VtSwedish850;  { vt swedish ptr850 }
  VtSwissPtr850: pointer = @VtSwiss850;  { vt swiss ptr850 }
  VtAsciiPtr857: pointer = nil;  { vt ascii ptr857 }
  VtLineDrawPtr857: pointer = @VtLineDraw857;  { vt line draw ptr857 }
  VtDecSupplPtr857: pointer = @VtDecSuppl857;  { vt dec suppl ptr857 }
  VtUkPtr857: pointer = @VtUk857;  { vt uk ptr857 }
  VtDutchPtr857: pointer = @VtDutch857;  { vt dutch ptr857 }
  VtFinnishPtr857: pointer = @VtFinnish857;  { vt finnish ptr857 }
  VtFrenchPtr857: pointer = @VtFrench857;  { vt french ptr857 }
  VtCanadianPtr857: pointer = @VtCanadian857;  { vt canadian ptr857 }
  VtGermanPtr857: pointer = @VtGerman857;  { vt german ptr857 }
  VtItalianPtr857: pointer = @VtItalian857;  { vt italian ptr857 }
  VtNordicPtr857: pointer = @VtNordic857;  { vt nordic ptr857 }
  VtSpanishPtr857: pointer = @VtSpanish857;  { vt spanish ptr857 }
  VtSwedishPtr857: pointer = @VtSwedish857;  { vt swedish ptr857 }
  VtSwissPtr857: pointer = @VtSwiss857;  { vt swiss ptr857 }
  VtAsciiPtr860: pointer = nil;  { vt ascii ptr860 }
  VtLineDrawPtr860: pointer = @VtLineDraw860;  { vt line draw ptr860 }
  VtDecSupplPtr860: pointer = @VtDecSuppl860;  { vt dec suppl ptr860 }
  VtUkPtr860: pointer = @VtUk860;  { vt uk ptr860 }
  VtDutchPtr860: pointer = @VtDutch860;  { vt dutch ptr860 }
  VtFinnishPtr860: pointer = @VtFinnish860;  { vt finnish ptr860 }
  VtFrenchPtr860: pointer = @VtFrench860;  { vt french ptr860 }
  VtCanadianPtr860: pointer = @VtCanadian860;  { vt canadian ptr860 }
  VtGermanPtr860: pointer = @VtGerman860;  { vt german ptr860 }
  VtItalianPtr860: pointer = @VtItalian860;  { vt italian ptr860 }
  VtNordicPtr860: pointer = @VtNordic860;  { vt nordic ptr860 }
  VtSpanishPtr860: pointer = @VtSpanish860;  { vt spanish ptr860 }
  VtSwedishPtr860: pointer = @VtSwedish860;  { vt swedish ptr860 }
  VtSwissPtr860: pointer = @VtSwiss860;  { vt swiss ptr860 }
  VtAsciiPtr863: pointer = nil;  { vt ascii ptr863 }
  VtLineDrawPtr863: pointer = @VtLineDraw863;  { vt line draw ptr863 }
  VtDecSupplPtr863: pointer = @VtDecSuppl863;  { vt dec suppl ptr863 }
  VtUkPtr863: pointer = @VtUk863;  { vt uk ptr863 }
  VtDutchPtr863: pointer = @VtDutch863;  { vt dutch ptr863 }
  VtFinnishPtr863: pointer = @VtFinnish863;  { vt finnish ptr863 }
  VtFrenchPtr863: pointer = @VtFrench863;  { vt french ptr863 }
  VtCanadianPtr863: pointer = @VtCanadian863;  { vt canadian ptr863 }
  VtGermanPtr863: pointer = @VtGerman863;  { vt german ptr863 }
  VtItalianPtr863: pointer = @VtItalian863;  { vt italian ptr863 }
  VtNordicPtr863: pointer = @VtNordic863;  { vt nordic ptr863 }
  VtSpanishPtr863: pointer = @VtSpanish863;  { vt spanish ptr863 }
  VtSwedishPtr863: pointer = @VtSwedish863;  { vt swedish ptr863 }
  VtSwissPtr863: pointer = @VtSwiss863;  { vt swiss ptr863 }
  VtAsciiPtr865: pointer = nil;  { vt ascii ptr865 }
  VtLineDrawPtr865: pointer = @VtLineDraw865;  { vt line draw ptr865 }
  VtDecSupplPtr865: pointer = @VtDecSuppl865;  { vt dec suppl ptr865 }
  VtUkPtr865: pointer = @VtUk865;  { vt uk ptr865 }
  VtDutchPtr865: pointer = @VtDutch865;  { vt dutch ptr865 }
  VtFinnishPtr865: pointer = @VtFinnish865;  { vt finnish ptr865 }
  VtFrenchPtr865: pointer = @VtFrench865;  { vt french ptr865 }
  VtCanadianPtr865: pointer = @VtCanadian865;  { vt canadian ptr865 }
  VtGermanPtr865: pointer = @VtGerman865;  { vt german ptr865 }
  VtItalianPtr865: pointer = @VtItalian865;  { vt italian ptr865 }
  VtNordicPtr865: pointer = @VtNordic865;  { vt nordic ptr865 }
  VtSpanishPtr865: pointer = @VtSpanish865;  { vt spanish ptr865 }
  VtSwedishPtr865: pointer = @VtSwedish865;  { vt swedish ptr865 }
  VtSwissPtr865: pointer = @VtSwiss865;  { vt swiss ptr865 }
  { Source columns for the national character sets. }
  VtNationalKeys: array[1..12] of char = '#@[\]^_`{|}~';
  VtHighBit: array[0..1] of TBitMask = ($00, $80);  { vt high bit }
const
  FileArea9: set of char = ['0'..'9', 'A'..'F', 'a'..'f'];  { referenced in FILEMGR, PORTCFG }
  WinPArea: set of char = ['0'..'9'];  { referenced in COSTEDIT, FAXCOVER }
  SetuArea: set of char = [#0..#255];  { referenced in CALLSTAT, COSTEDIT }
  DgroArea247: set of char = [#0..' ', '"', '*'..'+', '/', ':'..'?', '['..']', '{', '}'];
  SetuArea2: set of char = [#0..' ', '"', ',', ';'..'?', '{', '}'];
  ExtPArea26: byte = 0;  { referenced in DIALOGS, EXTPROTO }
  SessArea: byte = 1;  { referenced in SCRESAVE, TERMSESS }
  InfoArea2: byte = 0;  { referenced in INFOTEXT, WINPICK }
  SessArea2: byte = 0;  { referenced in DIALOGS, TERMSESS }
  SetuArea3: string[79] = '';  { referenced in SETUPINT, WINPICK }
  SetuArea4: string[21] = '';  { referenced in SETUPINT, WINPICK }
  SetuArea5: string[41] = '';  { referenced in FIDOMAIL, SETUPINT }
  SetuArea6: integer = 1;  { referenced in SETUPINT, WINPICK }
  SetuArea7: integer = 1;  { referenced in SETUPINT, WINPICK }
  WinPArea2: char = #176;  { referenced in SETUPGEN, STARTUP }
  WinPArea3: byte = 0;  { referenced in SMARTPAD, WINPICK }
  WinPArea4: char = #1;  { referenced in SMARTPAD, WINPICK }
  WinPArea5: byte = 1;  { referenced in SMARTPAD, WINPICK }
  WinPArea6: byte = 1;  { referenced in WINPICK }
  WinPArea7: char = #20;  { referenced in WINPICK }
  FileArea10: byte = 1;  { referenced in FILEMGR, SCRESAVE }
  DgroArea248: byte = 1;  { referenced in DIALOGS, WINPICK }
  FileArea11: byte = 0;  { referenced in FILEMANA, FILEMGR }
  FileArea12: byte = 0;  { referenced in FILEMANA, FILEMGR }
  FileArea13: byte = 0;  { referenced in FILEMANA, FILEMGR }
  FileArea14: char = #0;  { referenced in FILEMANA, FILEMGR }
  WinPArea8: byte = 0;  { referenced in CDPLAYER, DIALER }
  WinPArea9: byte = 0;  { referenced in WINPICK }
  WinPArea10: byte = 0;  { referenced in CALLSTAT, CDPLAYER }
  WinPArea11: byte = 1;  { referenced in COSTEDIT, FILEMGR }
  LastKey: char = #0;  { referenced in CALLSTAT, CDPLAYER }
  UserArea5: byte = 0;  { referenced in USERPROF }
  DgroArea249: byte = 0;  { byte for TERMCNST }
  WinPArea12: boolean = true;  { referenced in PORTCFG, PROTOCFG }
  SetuArea8: byte = 0;  { referenced in CALLSTAT, COSTEDIT }
  UserArea6: byte = 1;  { referenced in CALLSTAT, DIALOGS }
  SetuArea9: byte = 1;  { referenced in CALLSTAT, FIDOMAIL }
  WinPArea13: byte = 80;  { referenced in USERPROF, WINPICK }
  WinPArea14: byte = 1;  { referenced in USERPROF, WINPICK }
  WinPArea15: char = #0;  { referenced in FAXCOMM, WINPICK }
  WinPArea16: char = #7;  { referenced in WINPICK }
  ModeArea: byte = 0;  { referenced in CALLSTAT, CDPLAYER }
  ScreArea: byte = 0;  { referenced in SCRESAVE, TERMENG }
  DgroArea250: byte = 0;  { referenced in SCRESAVE }
  DialArea2: byte = 0;  { referenced in DIALOGS, WINPICK }
  DgroArea251: byte = 0;  { byte for TERMCNST }
  WinPArea17: word = 0;  { referenced in DIALOGS, WINPICK }
  FileArea15: byte = 0;  { referenced in FILEMGR, WINPICK }
  StarArea3: byte = 0;  { referenced in STARTUP }
  DgroArea252: byte = 0;  { referenced in PBSERV, SCRESAVE }
  DgroArea253: byte = 0;  { referenced in DIALOGS, SCRESAVE }
  ScreArea2: array[0..16] of word = (0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);  { referenced in SCRESAVE }
  TaskArea: shortint = -1;  { referenced in CDPLAYER, DIALOGS }
  DgroArea254: byte = 0;  { byte for TERMCNST }
  TaskArea2: byte = 0;  { referenced in INFOTEXT, TASKENV }
  DgroArea255: byte = 0;  { referenced in TERMSCR }
  DgroArea256: byte = 1;  { referenced in SETUPGEN, STARTUP }
  DgroArea257: byte = 0;  { byte for TERMCNST }
  TaskArea3: word = 0;  { referenced in TASKENV }
  WindArea: byte = 0;  { referenced in DIALOGS, PBSERV }
  WindArea2: byte = 3;  { referenced in WINDOWS }
  DgroArea258: byte = 0;  { referenced in WINDOWS }
  ScreenCols: char = 'P';  { referenced in COMMOBJ, DIALER }
  CentreCol: byte = 40;  { referenced in CALLSTAT, CDPLAYER }
  ScreenRows: char = #25;  { referenced in COMMOBJ, COSTEDIT }
  StarArea4: byte = 6;  { referenced in ERRTRAP, STARTUP }
  StarArea5: byte = 7;  { referenced in ERRTRAP, STARTUP }
  StarArea6: char = #0;  { referenced in STARTUP, WINDOWS }
  StarArea7: char = #0;  { referenced in STARTUP, WINDOWS }
  WindArea3: byte = 0;  { referenced in SCRIPTUI, TERMENG }
  WindArea4: byte = 0;  { referenced in SCRIPTUI, WINDOWS }
  WindArea5: char = #0;  { referenced in WINDOWS }
  WindArea6: byte = 0;  { referenced in WINDOWS }
  WindArea7: char = #0;  { referenced in WINDOWS }
  DgroArea259: byte = 0;  { byte for TERMCNST }
  WindArea8: word = 0;  { referenced in WINDOWS }
  WindArea9: word = 0;  { referenced in WINDOWS }
  StarArea8: char = #0;  { referenced in KEYTABLE, PBSERV }
  StarArea9: char = #0;  { referenced in STARTUP, WINDOWS }
  DgroArea260: char = #0;  { referenced in STARTUP, WINDOWS }
  WindArea10: byte = 0;  { referenced in TERMENG, WINDOWS }
  WindArea11: byte = 0;  { referenced in TERMENG, WINDOWS }
  DgroArea261: byte = 0;  { byte for TERMCNST }
  UserArea7: word = 1;  { referenced in STARTUP, USERCFG }
  PbSeArea5: word = 0;  { referenced in PBSERV, PROTOMSG }
  DgroArea262: byte = 0;  { referenced in PBSERV, SETUPGEN }
  WinPArea18: boolean = false;  { referenced in EXTPROTO, FAXSETUP }
  EngArea4: boolean = false;  { referenced in DIALOGS, PBSERV }
  WindArea12: byte = 1;  { referenced in WINDOWS }
  DialArea3: boolean = false;  { referenced in DIALOGS, STARTUP }
  ErrTArea: boolean = true;  { referenced in COMMOBJ, ERRTRAP }
  VideoSeg: word = 47104;  { referenced in ERRTRAP, TASKENV }
  ModeArea2: char = ' ';  { referenced in CALLSTAT, CDPLAYER }
  ModeArea3: char = ' ';  { referenced in CALLSTAT, CDPLAYER }
  HostArea3: char = ' ';  { referenced in CALLSTAT, COSTEDIT }
  HostArea4: char = ' ';  { referenced in CALLSTAT, COSTEDIT }
  ScrArea6: char = ' ';  { referenced in TERMSCR, WINDOWS }
  ScrArea7: char = ' ';  { referenced in TERMSCR, WINDOWS }
  UserArea8: char = ' ';  { referenced in USERPROF, WINDOWS }
  UserArea9: char = ' ';  { referenced in USERPROF, WINDOWS }
  WindArea13: byte = 32;  { referenced in HOSTMODE, USERPROF }
  WindArea14: char = ' ';  { referenced in FILEMANA, WINDOWS }
  WindArea15: char = ' ';  { referenced in FILEMANA, WINDOWS }
  WindArea16: char = ' ';  { referenced in USERPROF, WINDOWS }
  WindArea17: char = ' ';  { referenced in USERPROF, WINDOWS }
  UserArea10: char = ' ';  { referenced in CDPLAYER, COSTEDIT }
  DialArea4: char = ' ';  { referenced in CDPLAYER, DIALER }
  DgroArea263: char = #7;  { referenced in STARTUP, USERCFG }
  DgroArea264: char = #3;  { referenced in STARTUP, USERCFG }
  DgroArea265: char = #14;  { referenced in STARTUP, USERCFG }
  DgroArea266: char = #11;  { referenced in STARTUP, USERCFG }
  DgroArea267: char = #30;  { referenced in STARTUP, USERCFG }
  DgroArea268: char = 'q';  { referenced in STARTUP, USERCFG }
  DgroArea269: byte = 0;  { byte for TERMCNST }
  VtBlankRow: string[9] = '         ';  { vt blank row }
  VtRowEnd: byte = 9;  { vt row end }
  DgroArea271: char = ' ';  { referenced in USERCFG }
  DgroArea272: char = ' ';  { referenced in USERCFG }
  DgroArea273: array[0..3] of char = '    ';  { referenced in USERCFG }
  UserArea11: char = ' ';  { referenced in CDPLAYER, EXTPROTO }
  SmarArea3: char = ' ';  { referenced in CDPLAYER, EXTPROTO }
  CfgArea: array[0..1] of char = ' '#9;  { referenced in EXTPROTO, SETUPGEN }
  DgroArea274: char = ' ';  { referenced in USERCFG }
  DgroArea275: array[0..2] of char = '   ';  { referenced in USERCFG }
  FrameBlanks: array[1..5] of char = '     ';  { referenced in TERMSCR, USERCFG }
  FrameSpaces: array[0..4] of string[9] = ('         ', '         ', '         ', '         ', '         ');  { frame spaces }
  DialArea5: byte = 1;  { referenced in DIALOGS, MOUSEDRV }
  DgroArea276: byte = 0;  { byte for TERMCNST }
  MousArea: word = 0;  { referenced in MOUSEDRV }
  MousArea2: word = 0;  { word for TERMCNST }
  MousArea3: byte = 0;  { referenced in MOUSEDRV }
  MousArea4: byte = 0;  { referenced in MOUSEDRV }
  MousArea5: shortint = 0;  { referenced in MOUSEDRV }
  SessArea3: char = #1;  { referenced in DIALOGS, MOUSEDRV }
  MouseKeys: array[0..7] of word = (1, 61184, 60928, 60672, 60416, 60160, 59904, 59648);  { referenced in DIALOGS, MOUSEDRV }
  MouseBitCount: array[0..7] of TSetting = (0, 1, 1, 2, 1, 2, 2, 3);  { mouse bit count }
  MonthAbbrev: array[0..12] of string[3] = (  { month abbrev }
    '   ', 'Jan', 'Feb', 'Mar', 'Apr',
    'May', 'Jun', 'Jul', 'Aug', 'Sep',
    'Oct', 'Nov', 'Dec');
  MonthNames: array[0..10] of string[9] = (  { month names }
    'January', 'February', 'March', 'April', 'May',
    'June', 'July', 'August', 'September', 'October',
    'November');
  DecemberName: string[9] = 'December';  { referenced in CALLSTAT }
  { weekday names }
  WeekdayNames: array[0..6] of string[9] = ('Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday');
  MenuArea: boolean = true;  { referenced in MENUFMT, PBSERV }
  FidoArea14: byte = 0;  { referenced in EMSILINK, FIDOMAIL }
  NodeArea7: string[1] = '-';  { referenced in CPUPROBE, FILEMGR }
  MenuArea2: string[1] = ':';  { referenced in CPUPROBE, FILEMGR }
  StarArea10: byte = 0;  { referenced in STARTUP, STRUTIL }
  DgroArea282: byte = 0;  { byte for TERMCNST }
  StrUArea: string[1] = '.';  { referenced in CPUPROBE, SETUPGEN }
  WinPArea19: byte = 1;  { referenced in CPUPROBE, SETUPGEN }
  WinPArea20: char = ',';  { referenced in WINPICK }
  WinPArea21: byte = 2;  { referenced in CPUPROBE, STARTUP }
  DgroArea283: char = #16;  { referenced in STRUTIL }
  DgroArea284: word = 33797;  { referenced in STRUTIL }
  FidoArea15: string[5] = '     ';  { referenced in EMSILINK, ERRTRAP }
  StarArea11: string[5] = '     ';  { referenced in PROTOMSG, STARTUP }
  StarArea12: byte = 0;  { referenced in DIALER, FAXDIAL }
  DgroArea285: byte = 0;  { byte for TERMCNST }
  StarArea13: array[0..1] of word = (0, 0);  { referenced in INFOTEXT, PROTOMSG }
  DgroArea286: longint = -1557921863;  { referenced in IEMSI, KEYTABLE }
  IemsArea: longint = -147671079;  { referenced in IEMSI, KEYTABLE }
  SetuArea10: byte = 139;  { referenced in CALLSTAT, DIALOGS }
  EngArea5: byte = 0;  { referenced in TERMENG }
  EngArea6: byte = 0;  { referenced in TERMENG }
  KeysArea5: byte = 0;  { referenced in STARTUP, TERMENG }
  KeysArea6: byte = 149;  { referenced in TERMENG, TERMKEYS }
  KeysArea7: byte = 0;  { referenced in TERMKEYS }
  StarArea14: longint = 257698193;  { referenced in STARTUP, TERMENG }
  StarArea15: word = 6099;  { referenced in STARTUP }
  EngArea7: byte = 0;  { referenced in TERMENG }
  DgroArea287: byte = 0;  { byte for TERMCNST }
  EngArea8: pointer = nil;  { referenced in COMMOBJ, DIALER }
  StarArea16: longint = 0;  { referenced in STARTUP }
  HostLine: byte = 0;  { referenced in DIALER, FAXCOMM }
  DgroArea288: byte = 0;  { referenced in SCRIVARI, TERMENG }
  FaxBlankLine: string[252] = '';  { referenced in SCRIVARI, TERMENG }
  DgroArea290: char = #0;  { referenced in SCRIVARI, TERMENG }
  FileArea16: string[81] = '';  { referenced in FIDOMAIL, FILEMGR }
  DgroArea291: string[9] = '';  { referenced in DIALER, TERMSCR }
  DialArea6: string[79] = '';  { referenced in DEVIDIAL, DIALER }
  StarArea17: string[79] = '';  { referenced in STARTUP, TERMKEYS }
  FileArea17: string[79] = '';  { referenced in FAXRECV, FILEMGR }
  StarArea18: string[79] = '';  { referenced in FILEMGR, KEYTABLE }
  StarArea19: byte = 0;  { referenced in DIALOGS, ERRTRAP }
  FaxText: string[78] = '';  { referenced in TERMENG }
  KeysArea8: string[9] = '';  { referenced in DIALER, STARTUP }
  SetuArea11: string[21] = '';  { referenced in SCRIPTUI, SETUPINT }
  ProtArea: string[55] = '';  { referenced in PROTOMSG, TERMENG }
  SessArea5: word = 0;  { referenced in PROTOMSG, SCRIPTUI }
  StarArea20: word = 0;  { referenced in STARTUP, TERMKEYS }
  PbSeArea6: byte = 0;  { referenced in DIALOGS, PBSERV }
  SessArea6: byte = 0;  { referenced in TERMENG, TERMSESS }
  HostArea6: word = 0;  { referenced in FAXCOMM, FAXRECV }
  DgroArea293: word = 0;  { referenced in STARTUP, TERMENG }
  ProtArea2: byte = 0;  { referenced in DIALER, FAXRECV }
  KeysArea9: char = #3;  { referenced in DIALOGS, MODEMED }
  StarArea21: char = #255;  { referenced in STARTUP }
  StarArea22: char = #255;  { referenced in STARTUP }
  StarArea23: longint = -1;  { referenced in STARTUP }
  DgroArea294: longint = 0;  { referenced in STARTUP, TERMENG }
  EngArea9: longint = 0;  { referenced in TERMENG, XFERWIN }
  DgroArea295: byte = 0;  { referenced in MODEMED, PORTCFG }
  PortArea: byte = 0;  { referenced in FAXVIEW, PBSERV }
  HostArea7: boolean = false;  { referenced in HOSTMAIL, STARTUP }
  HostArea8: boolean = false;  { referenced in HOSTMAIL, HOSTMESS }
  EngArea10: boolean = false;  { referenced in STARTUP, TERMENG }
  EngArea11: byte = 0;  { referenced in TERMENG }
  EngArea12: byte = 0;  { referenced in DIALOGS, TERMENG }
  KeysArea10: byte = 0;  { referenced in STARTUP, TERMENG }
  EngArea13: byte = 0;  { referenced in DIALOGS, TERMENG }
  SessArea7: boolean = false;  { referenced in DIALOGS, HOSTMAIL }
  KeysArea11: byte = 0;  { referenced in TERMKEYS, TERMSESS }
  HostArea9: byte = 0;  { referenced in DEVIDIAL, DIALER }
  SessArea8: byte = 0;  { referenced in DIALER, STARTUP }
  SessArea9: byte = 0;  { referenced in DIALOGS, IEMSI }
  LogiArea: byte = 0;  { referenced in DIALOGS, LOGIDETE }
  DgroArea296: byte = 0;  { referenced in STARTUP, TERMKEYS }
  DgroArea297: byte = 0;  { referenced in TERMENG, TERMKEYS }
  ScrArea9: byte = 0;  { referenced in DEVIDIAL, DIALOGS }
  EngArea14: byte = 0;  { referenced in DIALER, DIALOGS }
  EngArea15: byte = 0;  { referenced in TERMENG, TERMSESS }
  EngArea16: byte = 0;  { referenced in DIALER, DIALOGS }
  EngArea17: byte = 0;  { referenced in DIALER, DIALOGS }
  DgroArea298: byte = 0;  { referenced in DIALOGS, IEMSI }
  FidoArea16: byte = 0;  { referenced in CALLSTAT, DIALER }
  FileArea18: byte = 0;  { referenced in DIALOGS, FILEMGR }
  DialArea7: boolean = false;  { referenced in DIALOGS, FILEMGR }
  StarArea24: boolean = false;  { referenced in ERRTRAP, STARTUP }
  StarArea25: boolean = false;  { referenced in PBSERV, STARTUP }
  StarArea26: byte = 0;  { referenced in DIALOGS, ERRTRAP }
  DgroArea299: byte = 0;  { byte for TERMCNST }
  KeysArea12: byte = 0;  { referenced in TERMKEYS }
  KeysArea13: byte = 0;  { referenced in TERMKEYS }
  StarArea27: byte = 0;  { referenced in STARTUP }
  LogiArea2: byte = 0;  { referenced in DIALER, DIALOGS }
  LogiArea3: byte = 0;  { referenced in DIALER, DIALOGS }
  StarArea28: byte = 0;  { referenced in FAXCOMM2, SCRIPTUI }
  DgroArea300: string[8] = '';  { referenced in ERRTRAP, SCRIPTUI }
  FaxCArea13: byte = 0;  { referenced in ERRTRAP, FAXCOMM }
  FaxCArea14: byte = 0;  { referenced in FAXCOMM }
  ScriArea2: byte = 0;  { referenced in SCRIPTUI, TERMENG }
  EngArea18: byte = 0;  { referenced in SCRIPTUI, TERMENG }
  { referenced in TERMSESS }
  DgroArea301: array[0..60] of char = #0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0+
    #0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0;
  EngArea19: string[80] = '';  { referenced in SCRIPTUI, TERMENG }
  ModeArea4: boolean = false;  { referenced in EXTPROTO, FIDOMAIL }
  DgroArea302: byte = 0;  { referenced in DEVIDIAL, EXTPROTO }
  ProtArea3: array[0..4] of char = #0'|/-\';  { referenced in DEVIDIAL, EXTPROTO }
  KeysArea14: byte = 0;  { referenced in NODELIST, TERMKEYS }
  DgroArea303: byte = 0;  { byte for TERMCNST }
  KeysArea15: string[9] = '';  { referenced in DIALER, NODELIST }
  KeysArea16: string[9] = '';  { referenced in DIALER, NODELIST }
  KeysArea17: string[9] = '';  { referenced in DIALER, NODELIST }
  KeysArea18: string[9] = '';  { referenced in DIALER, NODELIST }
  KeysArea19: string[9] = '';  { referenced in NODELIST, TERMKEYS }
  KeysArea20: string[9] = '';  { referenced in NODELIST, TERMKEYS }
  KeysArea21: string[9] = '';  { referenced in TERMKEYS }
  KeysArea22: string[9] = '';  { referenced in TERMKEYS }
  FidoArea17: word = 1;  { referenced in FIDOMAIL, NODELIST }
  KeysArea23: word = 0;  { referenced in DIALER, HOSTMAIL }
  CallArea2: word = 0;  { referenced in CALLSTAT, EMSILINK }
  PhonArea: word = 0;  { referenced in CALLSTAT, EMSILINK }
  CallArea3: word = 0;  { referenced in CALLSTAT, EMSILINK }
  PhonArea2: byte = 0;  { referenced in CALLSTAT, EMSILINK }
  DgroArea304: byte = 0;  { byte for TERMCNST }
  KeysArea24: longint = 0;  { referenced in DIALER, TERMENG }
  DialArea8: longint = 0;  { referenced in DIALER, STARTUP }
  EngArea20: byte = 0;  { referenced in DEVIDIAL, DIALER }
  DgroArea305: byte = 0;  { byte for TERMCNST }
  DgroArea306: string[51] = '';  { referenced in DIALER }
  DialArea9: longint = 0;  { referenced in DIALER, STARTUP }
  DialArea10: byte = 0;  { referenced in DIALER, TERMENG }
  DgroArea307: byte = 0;  { byte for TERMCNST }
  DialArea11: longint = 0;  { referenced in DIALER, TERMENG }
  DialArea12: word = 0;  { referenced in DIALER, TERMENG }
  DialArea13: boolean = false;  { referenced in DIALER, FIDOMAIL }
  DgroArea308: byte = 0;  { byte for TERMCNST }
  DialArea14: longint = 0;  { referenced in DIALER, TERMENG }
  DialArea15: word = 0;  { referenced in DIALER, TERMENG }
  DialArea16: longint = 0;  { referenced in DIALER, TERMENG }
  DialArea17: byte = 0;  { referenced in DIALER, TERMENG }
  ScrArea10: array[0..2] of boolean = (false, false, false);  { referenced in TERMSCR }
  DialArea18: boolean = false;  { referenced in DIALOGS, TERMENG }
  EngArea21: boolean = false;  { referenced in TERMENG }
  EngArea22: boolean = false;  { referenced in TERMENG }
  EngArea23: boolean = false;  { referenced in TERMENG }
  ExtPArea27: char = #0;  { referenced in EXTPROTO }
  DgroArea309: byte = 0;  { byte for TERMCNST }
  ExtPArea28: byte = 1;  { referenced in EXTPROTO, FIDOMAIL }
  DgroArea310: byte = 0;  { byte for TERMCNST }
  CallArea4: word = 0;  { referenced in CALLSTAT, CDPLAYER }
  UserArea12: word = 0;  { referenced in CALLSTAT, CDPLAYER }
  PbFiArea: array[0..1] of word = (0, 0);  { referenced in CDPLAYER, DIALER }
  NodeArea8: integer = 0;  { referenced in CALLSTAT, COSTEDIT }
  FileArea19: char = #0;  { referenced in CALLSTAT, CDPLAYER }
  SessArea10: char = #0;  { referenced in FILEMGR, FILETAGS }
  InfoArea3: byte = 0;  { referenced in INFOTEXT, NODELIST }
  DgroArea311: byte = 0;  { byte for TERMCNST }
  IemsArea2: byte = 0;  { referenced in CALLSTAT, COSTEDIT }
  DgroArea312: byte = 0;  { referenced in TERMENG }
  DialArea19: word = 0;  { referenced in DIALER, TERMSESS }
  CallArea5: longint = 0;  { referenced in CALLSTAT, CDPLAYER }
  CallArea6: longint = 0;  { referenced in CALLSTAT, CDPLAYER }
  CallArea7: longint = 0;  { referenced in CALLSTAT, DIALOGS }
  CallArea8: longint = 0;  { referenced in CALLSTAT, FILEMANA }
  CallArea9: longint = 0;  { referenced in CALLSTAT }
  ProtArea4: integer = 0;  { referenced in FILEMGR, PROTOMSG }
  ProtArea5: array[0..3] of integer = (0, 0, 0, 0);  { referenced in PROTOMSG }
  FidoArea18: boolean = false;  { referenced in CALLSTAT, DIALER }
  ImpoArea: boolean = false;  { referenced in FAXRECV, FIDOMAIL }
  HostArea10: byte = 0;  { referenced in DIALER, FILEMANA }
  DgroArea313: byte = 0;  { byte for TERMCNST }
  PbFiArea2: char = #0;  { referenced in CALLSTAT, COSTEDIT }
  HostArea11: char = #0;  { referenced in COSTEDIT, DIALER }
  ImpoArea2: char = #0;  { referenced in FILEMGR, HOSTMAIL }
  DgroArea314: byte = 0;  { referenced in NODELIST }
  DgroArea315: byte = 0;  { referenced in FILEMGR, NODELIST }
  DgroArea316: char = #0;  { referenced in FAXSETUP, NODELIST }
  DgroArea317: byte = 0;  { referenced in IMPORTPB, NODELIST }
  DgroArea318: byte = 0;  { referenced in IMPORTPB, NODELIST }
  DgroArea319: byte = 0;  { byte for TERMCNST }
  { referenced in IMPORTPB }
  DgroArea320: array[0..246] of char = #0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0+
    #0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0+
    #0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0+
    #0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0+
    #0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0#0;
  ImpoArea3: byte = 0;  { referenced in COSTEDIT, DIALER }
  MailHeader: string[7] = '';  { referenced in FIDOMAIL, HOSTMESS }
  MailText: string[246] = '';  { referenced in FILETAGS }
  FidoArea20: byte = 0;  { referenced in DIALER, DIALOGS }
  FidoArea21: byte = 0;  { referenced in DIALER, DIALOGS }
  InfoArea4: char = #0;  { referenced in DIALOGS, EMSILINK }
  HostArea12: char = #0;  { referenced in DIALER, DIALOGS }
  FileArea20: integer = -1;  { referenced in DEVIDIAL, DIALER }
  ExtPArea29: byte = 0;  { referenced in DIALER, DIALOGS }
  DialArea20: byte = 0;  { referenced in DIALER, FAXCOMM }
  ExtPArea30: char = #0;  { referenced in CALLSTAT, DIALER }
  EngArea24: char = #0;  { referenced in DIALER, DIALOGS }
  ModeArea5: char = #0;  { referenced in DEVIDIAL, EXTPROTO }
  DgroArea322: byte = 0;  { byte for TERMCNST }
  ModeArea6: longint = 0;  { referenced in CALLSTAT, DIALER }
  DialArea21: longint = 0;  { referenced in DEVIDIAL, DIALER }
  HostArea13: pointer = nil;  { referenced in HOSTMAIL, STARTUP }
  DgroArea323: byte = 0;  { referenced in DIALER, FAXCOMM }
  ModeArea7: byte = 0;  { referenced in EXTPROTO, FAXCOMM }
  ModeArea8: char = #0;  { referenced in EXTPROTO, FAXCOMM }
  ModeArea9: char = #0;  { referenced in EXTPROTO, FAXCOMM }
  EngArea25: word = 0;  { referenced in FAXCOMM, FAXDIAL }
  FidoArea22: word = 0;  { referenced in EXTPROTO, FAXCOMM }
  FaxDArea5: byte = 0;  { referenced in FAXCOMM, FAXDIAL }
  FaxDArea6: byte = 0;  { referenced in FAXCOMM, FAXDIAL }
  FaxDArea7: byte = 0;  { referenced in FAXCOMM, FAXDIAL }
  EngArea26: byte = 0;  { referenced in FAXCOMM, TERMENG }
  EngArea27: byte = 0;  { referenced in FAXCOMM, TERMENG }
  DgroArea324: byte = 0;  { byte for TERMCNST }
  PhonArea3: string[8] = '';  { referenced in CALLSTAT, FAXRECV }
  EngArea28: byte = 1;  { referenced in FAXCOMM, TERMENG }
  KeysArea25: string[9] = '';  { referenced in STARTUP, TERMKEYS }
  ProtArea6: string[13] = '';  { referenced in DIALER, PROTOMSG }
  FileArea21: word = 0;  { referenced in FILEMANA, FILEMGR }
  EngArea29: boolean = false;  { referenced in FIDOMAIL, SETUPGEN }
  EngArea30: boolean = false;  { referenced in FIDOMAIL, SETUPGEN }
  EngArea31: boolean = false;  { referenced in FIDOMAIL, SETUPGEN }
  StarArea29: byte = 0;  { referenced in PBSERV, STARTUP }
  SessArea11: boolean = false;  { referenced in DIALER, PROTOMSG }
  SessArea12: boolean = false;  { referenced in DEVIDIAL, DIALER }
  EngArea32: boolean = false;  { referenced in PROTOMSG, SETUPGEN }
  SessArea13: boolean = false;  { referenced in DIALOGS, FAXCOMM }
  EngArea33: boolean = false;  { referenced in DIALER, FIDOMAIL }
  EngArea34: boolean = false;  { referenced in PROTOMSG, TERMENG }
  KeysArea26: byte = 0;  { referenced in TERMENG, TERMKEYS }
  FileArea22: byte = 0;  { referenced in DIALOGS, FILETAGS }
  XferArea4: byte = 0;  { referenced in FILEMGR, PROTOCFG }
  KeysArea27: byte = 0;  { referenced in DIALOGS, IEMSI }
  DgroArea325: char = #0;  { referenced in DIALOGS, TERMENG }
  StarArea30: char = #0;  { referenced in CALLSTAT, DIALER }
  KeysArea28: byte = 0;  { referenced in TERMENG, TERMKEYS }
  DgroArea326: byte = 0;  { byte for TERMCNST }
  EngArea35: string[133] = '';  { referenced in TERMENG }
  EngArea36: string[133] = '';  { referenced in DIALER, DIALOGS }
  EngArea37: string[5] = '';  { referenced in STARTUP, TERMENG }
  EngArea38: string[4] = '';  { referenced in STARTUP, TERMENG }
  FidoArea23: byte = 0;  { referenced in DEVIDIAL, DIALOGS }
  ExtPArea31: byte = 0;  { referenced in DEVIDIAL, DIALOGS }
  DialArea22: boolean = false;  { referenced in DIALER, DIALOGS }
  EngArea39: byte = 0;  { referenced in TERMENG }
  EngArea40: byte = 0;  { referenced in TERMENG, TERMSESS }
  DialArea23: boolean = false;  { referenced in DIALER, DIALOGS }
  EngArea41: byte = 0;  { referenced in TERMENG }
  EngArea42: byte = 0;  { referenced in TERMENG }
  EngArea43: char = #0;  { referenced in TERMENG, TERMSCR }
  EngArea44: byte = 0;  { referenced in TERMENG, TERMSCR }
  EngArea45: char = #0;  { referenced in TERMENG, TERMSCR }
  EngArea46: byte = 0;  { referenced in TERMENG, TERMSCR }
  { PC scan codes for A through Z. }
  LetterScans: array[0..26] of TSetting = (  { letter scans }
    0, 30, 48, 46, 32, 18, 33, 34, 35, 23, 36, 37,
    38, 50, 49, 24, 25, 16, 19, 31, 20, 22, 47, 17,
    45, 21, 44);
  EngArea47: longint = 0;  { referenced in DIALOGS, LOGINMAC }
  ScrArea11: pointer = nil;  { referenced in DIALOGS, LOGINMAC }
  { referenced in DIALOGS, MODEMED }
  BaudRates: array[0..15] of longint = (0, 110, 150, 244, 300, 600, 1200, 1800, 2000, 2400, 3600, 4800, 7200, 9600, 19200,
  38400);
  ModeArea10: array[0..1] of longint = (57600, 76800);  { referenced in MODEMED, TERMENG }
  ModeArea11: longint = 115200;  { referenced in MODEMED, TERMENG }
  ConnectRates: array[0..50] of longint = (  { connect rates }
    0, 300, 600, 1200, 2400, 4800, 7200, 9600,
    12000, 14400, 16800, 19200, 21600, 24000, 26400, 28800,
    31200, 32000, 33333, 33600, 34000, 36000, 37333, 38000,
    38400, 40000, 41333, 42000, 42666, 44000, 45333, 46000,
    46666, 48000, 49333, 50000, 50666, 52000, 53333, 54000,
    54666, 56000, 57333, 57600, 58000, 58666, 60000, 61333,
    64000, 76800, 115200);

  DgroArea330: array[0..6] of longint = (128000, 2400, 4800, 7200, 9600, 12000, 14400);  { array for TERMCNST }
  SessionKeys: array[1..4] of char = 'J'#13#27' ';  { referenced in TERMSESS }
  SessionRows: array[0..1] of TSetting = (25, 32);  { referenced in TERMSESS }
  { Characters available in the keyboard editor. }
  KeyPalette: array[1..73] of char =  { referenced in TERMSESS }
    'ABCDEFGHIJKLMNOPQRSTUVWXYZ 012345678' +
    '9 !"#$%&''()*+,-./:;<=>?@[\]_{|}~^'#0#0#0 +
    #0;
  KeySymbols: array[1..81] of char =  { key symbols }
    #0#0'P ÄÅÇÉÑÖÜáàâäãåçéèêëíìîïñòôöõúùûü†' +
    '°¢£§•¶ß®©™´¨≠ÆØ‡·‚„‰ÂÊÁËÈÍÎÏÌÓÔÒÚÛÙ' +
    'ıˆ˜¯˘˙˚¸˝';
  KeyBorders: array[1..84] of char =  { key borders }
    '˛ N ∞±≤€‹ﬂ›ﬁ      ≈≥¥√¿Ÿƒ⁄ø¡¬      Œ' +
    '∫πÃ»ºÕ…ª À      ÿ≥µ∆‘æÕ’∏œ—      ◊∫∂' +
    '«”Ωƒ÷∑–“ '#0#0#0;
  EngArea48: array[0..1] of word = (119, 4096);  { referenced in APDIGI14, APFOSSIL }
  PortMask: byte = $80;  { referenced in APCOM, FAXCOMM }
  ParityNames: array[0..4] of string[5] = ('None', 'Odd', 'Even', 'Mark', 'Space');  { parity names }
  DgroArea332: byte = 17;  { referenced in APDIGI14, APFOSSIL }
  DgroArea333: byte = 19;  { referenced in APDIGI14, APFOSSIL }
  UartDefaults: array[0..10] of TSetting = (2, 0, 8, 1, 119, 0, 0, 8, 30, 8, 0);  { referenced in APUART, STARTUP }
const
  FaxSignature: array[1..6] of char = 'APF10'#26;  { fax signature }
  FaxRArea10: string[3] = 'APF';  { referenced in APFAX, FAXCLASS }
  DgroArea335: byte = 64;  { referenced in APMISC }
  DgroArea336: byte = 0;  { byte for TERMCNST }
const
  { CRC-32, least significant bit first. }
  Crc32Table: array[0..255] of longint = (  { referenced in APMISC }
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
  CostLimit: longint = 65535;  { cost limit }
  { DOS case conversion for characters 128 through 165. }
  DosUpper: array[1..38] of char = 'ÄöEAéAèÄEEEIIIéèêííOôOUUYôöùúùûüAIOU••';  { referenced in APMIAPMO }
  DosLower: array[1..38] of char = 'áÅÇÉÑÖÜáàâäãåçÑÜÇëëìîïñóòîÅõúõûü†°¢£§§';  { dos lower }
  miApArea2: set of char = [#0, ':', '\'];  { referenced in APMIAPMO }
  DgroArea339: byte = 0;  { referenced in OVERLAYM, STARTUP }
  DgroArea340: byte = 0;  { byte for TERMCNST }
  OpCrArea2: byte = 0;  { byte for TERMCNST }
  OpCrArea3: byte = 1;  { byte for TERMCNST }
  DgroArea341: byte = 1;  { referenced in OPCRT }
  DgroArea342: byte = 0;  { byte for TERMCNST }
  OpCrArea4: byte = 255;  { byte for TERMCNST }
  OpCrArea5: boolean = false;  { referenced in SETUPGEN, STARTUP }
  OpCrArea6: byte = 32;  { byte for TERMCNST }
  OpCrArea7: byte = 39;  { referenced in OPCRT }
const
  SwapSize: word = 0;  { referenced in EXECSWAP, TERMMAIN }
  ExecArea24: word = 0;  { word for TERMCNST }
  SwapToEms: byte = 0;  { referenced in EXECSWAP, TERMMAIN }
implementation
{ Initialize the TCommObjObject instance. }
constructor TCommObjObject.init;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch3;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch4;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch5;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch6;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch7;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch8;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch9;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch36;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch37;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch12;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch13;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch14;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch15;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch16;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch17;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch18;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch19;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch20;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch21;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch22;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch23;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch24;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch25;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch26;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch27;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch28;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch29;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch30;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch31;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch32;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch33;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch34;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure TCommObjObject.Dispatch35;
begin end;
{ Initialize the TObjectView instance. }
constructor TObjectView.init;
begin end;
{ Initialize the TObjectView2 instance. }
constructor TObjectView2.init;
begin end;
{ Initialize the TObjectView3 instance. }
constructor TObjectView3.init;
begin end;
{ Initialize the TObjectView4 instance. }
constructor TObjectView4.init;
begin end;
{ Initialize the TObjectView5 instance. }
constructor TObjectView5.init;
begin end;
{ Initialize the TObjectView6 instance. }
constructor TObjectView6.init;
begin end;
{ Initialize the TObjectView7 instance. }
constructor TObjectView7.init;
begin end;
{ Initialize the TObjectView8 instance. }
constructor TObjectView8.init;
begin end;
{ Initialize the TObjectView9 instance. }
constructor TObjectView9.init;
begin end;
{ Initialize the TObjectView10 instance. }
constructor TObjectView10.init;
begin end;
{ Initialize the TObjectView11 instance. }
constructor TObjectView11.init;
begin end;
{ Initialize the TObjectView12 instance. }
constructor TObjectView12.init;
begin end;
{ Initialize the TObjectView13 instance. }
constructor TObjectView13.init;
begin end;
{ Initialize the TObjectView14 instance. }
constructor TObjectView14.init;
begin end;
{ Initialize the TObjectView15 instance. }
constructor TObjectView15.init;
begin end;
end.
