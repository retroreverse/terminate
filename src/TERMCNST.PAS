{ Default settings and shared tables. }
{$O-,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A-,D-,L-,N-,E-,P-,T-}

unit TermCnst;
interface
uses TTypes;
type
  TSetting = 0..255;
  TBitMask = 0..255;
  TFaxCode = packed record
    Code, Bits: word;
  end;

const
  MainFlag: byte = 1;
  ExecFlag: byte = 1;
  ExecFlag2: byte = 0;
  MainFlag2: byte = 1;
  MainFlag3: byte = 0;
  MainFlag4: byte = 1;
  ExecFlag3: byte = 32;
  UIFlag: byte = 78;
  InfoFlag: byte = 0;
  ScreenShades: array[1..13] of char = #0#2'€€'#2'€€'#2'≤≤'#2'±±';
  StatusDots: array[1..4] of char = '˙˙.'#0;
  EmsPFlag: byte = 0;
  { DOS device name for the expanded memory manager. }
  EmsDriver: array[1..11] of char = #0#9'EMMXXXX0'#0;
  RowChoices: array[0..4] of string[6] = ('Auto  ', '25    ', '30    ', '43/50 ', 'Custom');
  RowChoiceEnd: char = #0;
  MenuChoices: string[10] = 'Yes       ';
  MenuOnly: array[1..5] of char = #10'Only';
  EmulFlag: char = ' ';
  MenuChoiceText: array[1..17] of char='menus'#10'No        '#0;
  SwapChoices: array[1..7] of char = #12'XMS/EM';
  EmulFlag2: char = 'S';
  SwapChoiceText: array[1..10] of char='/Disk'#12'EMS/';
  DefFlag: char = 'X';
  SwapDiskText: array[1..38] of char = 'MS/Disk'#8'XMS/Disk'#0#0#0#0#8'EMS/Disk'#0#0#0#0#4'Disk';
  SetupChoices: array[1..85] of char =
    #0#0#0#0#0#0#0#0#4'None'#0#0#0#0#0#0#0#0#9'Options 1'#0#0#0#0#0 +
    #0#0#0#0#0#0#9'Options 2'#0#0#0#0#0#0#0#0#0#0#0#16'External' +
    ' support'#0#0#0#0#0;
  NewlineModes: array[0..2] of string[5] = ('None', 'Strip', 'CR+LF');
  IrqPFlag: byte = 0;
  IrqOffsets: array[0..7] of TSetting = (8, 24, 40, 56, 0, 0, 1, 2);
  IrqPFlag2: byte = 3;
  IrqPFlag3: byte = 0;
  DefFlag2: byte = 4;
  RegIFlag: byte = 1;
  DefFlag3: byte = 0;
  RegITotal: longint = 0;
  StarFlag: byte = 0;
  DefFlag4: byte = 0;
  ModeTotal: longint = -1;
  RegITotal2: longint = 0;
  RegITotal3: longint = 0;
  UtilFlag: byte = 0;
  DefFlag5: byte = 0;
  FidoFlag: byte = 6;
  DefFlag6: byte = 30;
  FidoFlag2: byte = 30;
  DefFlag7: byte = 0;
  ZmodemRequest: string[7] = '**'#24'B00';
  ZmodemInit: string[7] = '**'#24'B01';
  MailCommands: array[0..13] of string[15] = (
    'Call Boss', 'Call system', 'Send files', 'File requests', 'Kill mail',
    'Auto request', 'Pick up mail', 'Send AKA''s', 'Zoom mail', 'Main address',
    'Send message', 'Change mail', 'Mail editor', 'Import');
  MailExport: string[15] = 'Export';
  FaxRFlag: byte = 1;
  FaxRFlag2: byte = 0;
  FaxRFlag3: byte = 0;
  FaxRFlag4: byte = 0;
  FaxRFlag5: byte = 0;
  FaxRetryDelay: array[0..2] of TBitMask = ($00, $20, $4E);
  FaxRNum: word = 65535;
  FaxRFlag6: byte = 0;
  FaxRFlag7: byte = 0;
  FaxPNum: word = 1;
  FaxPNum2: word = 0;
  FaxPNum3: word = 60;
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
  PclWideLine: string[11] = #27'*b6WÅ'#255'Å'#255'’'#255;
  PclShortLine: string[9] = #27'*b4WÅ'#255'Î'#255;
  EpsonReset: string[5] = #27'@';
  FormFeed: string[3] = #12;
  FaxModeBits: array[0..3] of TSetting = (0, 1, 1, 3);
  FaxDTotal: longint = 0;
  FaxDTotal2: longint = 0;
  FaxDTotal3: longint = 0;
  FaxDFlag: byte = 1;
  DefFlag8: byte = 0;
  FaxDNum: word = 65535;
  FaxQNum: word = 73;
  FaxQNum2: word = 182;
  FaxQNum3: word = 546;
  FaxQFlag: byte = 13;
  DefFlag9: byte = 10;
  FaxCNum: word = 8;
  FaxCNum2: word = 25;
  FaxCNum3: word = 500;
  FaxScanTimes: array[0..15] of TSetting = (0, 0, 5, 5, 10, 5, 10, 10, 20, 10, 20, 20, 40, 20, 40, 40);
  FaxScanCodes: array[0..11] of TSetting = (112, 112, 16, 16, 32, 16, 32, 32, 0, 32, 0, 0);
  FaxRateText: array[0..3] of TSetting = (64, 0, 64, 64);
  FaxModulations: array[0..4] of string[3] = ('24', '48', '72', '96', '121');
  FaxFastPrefix: array[1..2] of char = #3'1';
  FaxRateTail: array[1..2] of char = '45';
  FaxSpeeds: array[0..5] of word = (2400, 4800, 7200, 9600, 12000, 14400);
  FaxDNum2: word = 1;
  FaxCNum4: word = 2;
  FaxSNum: word = 546;
  FaxCNum5: word = 1092;
  FaxCNum6: word = 1092;
  FaxQNum4: word = 18;
  FaxOptions: string[41] = 'ATE0Q0V1X4S0=0';
  FaxCNum7: word = 10000;
  FaxCNum8: word = 10;
  FaxCNum9: word = 500;
  FaxCNum10: word = 20;
  FaxCNum11: word = 1000;
  FaxCNum12: word = 100;
  FaxCNum13: word = 40;
  FaxCNum14: word = 200;
  FaxCNum15: word = 500;
  FaxLineCount: word = 18;
  FaxCNum16: word = 0;
  FaxCNum17: word = 500;
  FaxDNum3: word = 2;
  FaxNum: word = 16;
  FaxSignature: array[1..6] of char = 'APF10'#26;

FaxCArea: TStr79='APFAX.FNT';
  FaxNum2: word = 50;
  FaxNum3: word = 0;
  FaxNum4: word = 4;
  FaxNum5: word = 3;
  FaxFlag2: byte = 0;
  FaxBitMask: array[0..8] of TBitMask = ($00, $80, $40, $20, $10, $08, $04, $02, $01);
  FaxNum6: word = 24576;
  FaxTotal: longint = 134351888;
  FaxTotal2: longint = 268637232;
  FaxNum7: word = 1;
  FaxNum8: word = 12;
  FaxFlag3: byte = 1;
  DefFlag10: byte = 0;
  FaxNum9: word = 16;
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

  FaxWhiteMakeup: array[0..26] of TFaxCode = (
    (Code: $1B; Bits: 5), (Code: $12; Bits: 5), (Code: $17; Bits: 6),
    (Code: $37; Bits: 7), (Code: $36; Bits: 8), (Code: $37; Bits: 8),
    (Code: $64; Bits: 8), (Code: $65; Bits: 8), (Code: $68; Bits: 8),
    (Code: $67; Bits: 8), (Code: $CC; Bits: 9), (Code: $CD; Bits: 9),
    (Code: $D2; Bits: 9), (Code: $D3; Bits: 9), (Code: $D4; Bits: 9),
    (Code: $D5; Bits: 9), (Code: $D6; Bits: 9), (Code: $D7; Bits: 9),
    (Code: $D8; Bits: 9), (Code: $D9; Bits: 9), (Code: $DA; Bits: 9),
    (Code: $DB; Bits: 9), (Code: $98; Bits: 9), (Code: $99; Bits: 9),
    (Code: $9A; Bits: 9), (Code: $18; Bits: 6), (Code: $9B; Bits: 9));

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

  FaxBlackMakeup: array[0..26] of TFaxCode = (
    (Code: $F; Bits: 10), (Code: $C8; Bits: 12), (Code: $C9; Bits: 12),
    (Code: $5B; Bits: 12), (Code: $33; Bits: 12), (Code: $34; Bits: 12),
    (Code: $35; Bits: 12), (Code: $6C; Bits: 13), (Code: $6D; Bits: 13),
    (Code: $4A; Bits: 13), (Code: $4B; Bits: 13), (Code: $4C; Bits: 13),
    (Code: $4D; Bits: 13), (Code: $72; Bits: 13), (Code: $73; Bits: 13),
    (Code: $74; Bits: 13), (Code: $75; Bits: 13), (Code: $76; Bits: 13),
    (Code: $77; Bits: 13), (Code: $52; Bits: 13), (Code: $53; Bits: 13),
    (Code: $54; Bits: 13), (Code: $55; Bits: 13), (Code: $5A; Bits: 13),
    (Code: $5B; Bits: 13), (Code: $64; Bits: 13), (Code: $65; Bits: 13));

  FaxLeftMask: array[0..7] of TBitMask = ($FF, $80, $C0, $E0, $F0, $F8, $FC, $FE);
  FaxPageWidth: array[0..1] of word = ($06BF, $035F);
  FaxPageHeight: array[0..1] of word = ($00D8, $006C);
  IemsFlag: byte = 0;
  DefFlag11: byte = 0;
  FidoFlag3: byte = 0;
  FidoFlag4: byte = 0;
  NodeFlag: byte = 1;
  NodeFlag2: byte = 2;
  NodeFlag3: byte = 4;
  NodeFlag4: byte = 8;
  NodeFlag5: byte = 16;
  DefBuf14: array[1..2] of char=' @';
  NodeFlag6: byte = 128;
SmarArea: TStr8='SMARTPAD';
  SmarFlag: byte = 0;
  SmarFlag2: byte = 1;
  DefFlag12: byte = 0;
  StarFlag2: byte = 0;
  DefFlag13: byte = 0;
  PhonFlag: byte = 188;
  DefFlag14: byte = 0;
  PhonFlag2: byte = 0;
  PhoneKeys: array[1..23] of char = #0'SPDUWOTXF'#0'A'#0#0'L'#0#0#0'N'#0#0#0#0;
  EngNum: word = 0;
  EngNum2: word = 40960;
  FossFlag: byte = 3;
  FossFlag2: byte = 128;
  EmulFlag3: byte = 0;
  DefFlag15: byte = 0;
  EmulTotal: longint = 0;
  EmulFlag4: byte = 0;
  DefFlag16: byte = 0;
  EmulFlag5: byte = 0;
  EmulFlag6: byte = 0;
  EmulFlag7: byte = 1;
  EmulFlag8: byte = 0;
  EmulFlag9: byte = 1;
  EmulFlag10: byte = 0;
  TabStops: array[0..16] of TBitMask = (
    $00, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02,
    $02, $02, $02, $02, $02);
  EmulFlag11: byte = 0;
  EmulFlag12: byte = 0;
  DefFlag17: byte = 0;
  EmulFlag13: byte = 0;
  DefFlag18: byte = 0;
  SounPosn: integer = 0;
  SounFlag: byte = 0;
  DefFlag19: byte = 0;
  SounFlag2: byte = 1;
  DefFlag20: byte = 0;
  SounNum: word = 65535;
  SpeakerIndex: byte = 1;
  NoteHz: byte = 0;
  { Speaker frequencies in semitone order. }
  SpeakerHz: array[0..95] of word = (
    33, 35, 37, 39, 41, 44, 46, 49, 52, 55,
    58, 62, 65, 69, 73, 78, 82, 87, 93, 98,
    104, 110, 117, 123, 131, 139, 147, 156, 165, 175,
    185, 196, 208, 220, 233, 247, 262, 277, 294, 311,
    330, 349, 370, 392, 415, 440, 466, 494, 523, 554,
    587, 622, 659, 698, 740, 784, 831, 880, 932, 987,
    1047, 1109, 1175, 1245, 1329, 1397, 1480, 1568, 1661, 1760,
    1865, 1976, 2093, 2217, 2349, 2489, 2637, 2794, 2960, 3136,
    3322, 3520, 3729, 3951, 4186, 4435, 4699, 4978, 5274, 5588,
    5920, 6272, 6645, 7040, 7459, 7902);
  NoteNumbers: array[0..13] of TSetting = (10, 11, 12, 1, 1, 2, 3, 4, 5, 6, 6, 7, 8, 9);
  OplPorts: byte = $88;
  OplPortTail: byte = 3;
  OplDataPort: word = $0389;
  EmulFlag14: byte = 3;
  EmulFlag15: byte = 25;
  EmulFlag16: byte = 80;
  KeysFlag: byte = 3;
  EmulFlag17: byte = 0;
  EmulFlag18: byte = 0;
  UtilFlag2: byte = 1;
  KeysFlag2: byte = 1;
  EmulFlag19: byte = 1;
  EmulFlag20: byte = 0;
  SounFlag5: byte = 0;
  EmulFlag21: byte = 0;
  AvtPrefix: array[1..4] of char = #5'AVT';
  AvtReply: byte = 49;
  AvtReplyTail: char = #13;
  AvtSpace: string[75] = '';
  UINum: word = 0;
  UIFlag2: byte = 0;
  UIFlag3: byte = 0;
  UIFlag4: byte = 0;
  DefFlag21: byte = 0;
  UIFlag5: byte = 0;
  UIFlag6: byte = 0;
  CpuPFlag: byte = 0;
  DefFlag22: byte = 0;
  UIFlag7: byte = 0;
  UIFlag8: byte = 0;
  UIFlag9: byte = 0;
  DefFlag23: byte = 0;
  FileFlag: byte = 0;
  DefFlag24: byte = 0;
  FileNum: word = 0;
  CdPlFlag: byte = 0;
  DefFlag25: byte = 0;
  UIFlag10: byte = 0;
  UIFlag11: byte = 0;
  NumFFlag: byte = 0;
  DefFlag26: byte = 0;
  NumFTotal: longint = 0;
  ConfFlag: byte = 0;
  SessionWork: string[2] = '';
  XferFlag: byte = 0;
  DefFlag27: byte = 0;
  FileNum2: word = 0;
  XferFlag2: byte = 0;
  FidoFlag5: byte = 0;
  XferTotal: longint = 0;
  XferTotal2: longint = 0;
  XferTotal3: longint = 0;
  XferFlag3: byte = 0;
  DefFlag28: byte = 0;
  XferNum: word = 0;
  XferTotal4: longint = 0;
  XferTotal5: longint = 0;
  XferNum2: word = 65535;
  XferFlag4: byte = 0;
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
  UartFlag: byte = 3;
  DefFlag29: byte = 3;
  InfoFlag2: byte = 11;
  PortVectorTail: array[0..2] of TBitMask = ($0B, $E8, $03);
  UartBuf2: word = 744;
  PortVectors: array[0..3] of TSetting = (4, 3, 12, 11);
  UartFlag2: byte = 0;
  UartOffsets: array[0..7] of TSetting = (8, 24, 40, 56, 0, 0, 1, 2);
  UartCascade: array[0..2] of TSetting = (3, 0, 4);
  UartFlag3: byte = 1;
  UartFlag4: byte = 193;
  UartFlag5: byte = 0;
  DefFlag30: byte = 0;
  UartFlag6: byte = 240;
  DefFlag31: byte = 0;
  ProtNum: word = 273;
  BPlusOptions: string[80] = '#IB1,SSxx,GF,PB,DT';
  ProtNum2: word = 0;
  ProtNum3: word = 20;
  DefFlag32: byte = 0;
  BPlusMask: array[0..7] of TBitMask = ($FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF);
  BPlusDefaults: array[0..3] of word = (20, 212, 0, 0);
  ProtFlag: byte = 1;
  ProtFlag2: byte = 16;
  AsciNum: word = 0;
  AsciNum2: word = 0;
  AsciFlag: byte = 13;
  DefFlag33: byte = 0;
  AsciNum3: word = 364;
  AsciNum4: word = 60;
  AsciNum5: word = 30;
  BPlusCount: word = 0;
  KermFlag: byte = 4;
  KermFlag2: byte = 0;
  DefFlag34: byte = 38;
  KermNum: word = 182;
  KermNum2: word = 20;
  KermNum3: word = 1000;
  KermNum4: word = 5;
  DefFlag35: byte = 0;
  KermitLocal: array[1..13] of char = 'P'#5#0#0#13'#Y1~'#0#0#0#0;

  KermitRemote: array[1..12] of char = 'P'#5#0#0#13'# 1 '#0#0#0;
  KermitStates: array[0..3] of TSetting = (0, 1, 2, 5);
  KermitStart: array[0..1] of TSetting = (0, 1);
  KermitSend: array[0..3] of TSetting = (0, 3, 4, 5);
  KermitRecv: array[0..3] of TSetting = (0, 3, 4, 5);
  KermFlag4: byte = 0;
  KermitWait: byte = 3;
  KermitWaitTail: array[0..1] of TSetting = (4, 5);
  KermitEnd: array[0..4] of TSetting = (0, 3, 4, 5, 0);
  XferFlag5: byte = 0;
  XferFlag6: byte = 1;
  XferFlag7: byte = 1;
  ZmodFlag: byte = 0;
  ZmodNum: word = 18;
  ZmodNum2: word = 364;
  ZmodFlag2: byte = 3;
  DefFlag36: byte = 0;
  ZmodNum3: word = 50;
  ZmodNum4: word = 0;
  ZmodNum5: word = 20;
  ZmodemBlocks: array[0..1] of word = ($0400, $2000);
  ZmodemWindows: array[0..1] of word = ($0800, $4000);
  ZmodemHex: array[1..16] of char = '0123456789abcdef';
  ZmodemReceive: array[1..4] of char = 'rz'#13#0;

  YmodFlag: byte = 5;
  XmodNum: word = 182;
  YmodNum: word = 5;
  YmodNum2: word = 1000;
  DefFlag37: byte = 0;
  XmodemRetries: array[0..1] of TSetting = (5, 3);
  XmodemChecks: array[0..1] of TSetting = (4, 2);
  XmodemLimits: array[0..1] of TSetting = (4, 0);
  AbsPFlag: byte = 26;
  AbsPPosn: integer = 0;
  ZmodFlag4: byte = 9;
  XferNum3: word = 0;
  TransferFlags: array[0..1] of TBitMask = ($00, $E0);
  ZmodFlag5: byte = 0;
  DefFlag38: byte = 0;
  BlockProtocols: array[0..5] of string[10] = (
    'Xmodem', 'XmodemCRC', 'Xmodem1K', 'Xmodem1KG', 'Ymodem',
    'YmodemG');
XferArea: TStr10='Zmodem';
  OtherProtocols: array[0..5] of string[10] = ('Kermit', 'Ascii', 'BPlus', 'ZedZap', 'UserProt2', 'UserProt3');
  ProtocolEnd: char = #0;
  OctalDigits: array[1..4] of char = '0123';
  OctalWeights: array[1..4] of char = '4567';
  OctalPowers: array[0..9] of longint = (1, 8, 64, 512, 4096, 32768, 262144, 2097152, 16777216, 134217728);
  AbsPBuf3: word = 255;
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
  XferFlag8: byte = 0;
  KeysFlag3: byte = 1;
  ModeFlag: byte = 0;
  KeysFlag4: byte = 0;
HelpArea: TStr79='';
HelpArea2: TStr20='';
  DefFlag39: byte = 0;
  HelpFlag: byte = 0;
  WindowWork: string[40] = '';
  HelpPosn: integer = 1;
  HelpPosn2: integer = 1;
  WinPFlag: byte = 176;
  SmarFlag3: byte = 0;
  SetuFlag: byte = 113;
  WinPFlag2: byte = 1;
  WinPFlag3: byte = 1;
  WinPFlag4: byte = 1;
  WinPFlag5: byte = 20;
  KeysFlag5: byte = 1;
  DialFlag: byte = 1;
  WinPFlag6: byte = 0;
  WinPFlag7: byte = 1;
  DefFlag40: byte = 0;
  WinPFlag8: byte = 0;
  PhonFlag3: byte = 0;
  DefFlag41: byte = 0;
  WinPFlag9: byte = 1;
  UserFlag: byte = 0;
  UserFlag2: byte = 1;
  ConfFlag2: byte = 1;
  WinPFlag10: byte = 80;
  WinPFlag11: byte = 1;
  WinPFlag12: byte = 0;
  ConfFlag3: byte = 0;
  DefFlag42: byte = 0;
  KeyIFlag: byte = 0;
  KeyIFlag2: byte = 0;
  DialFlag2: byte = 0;
  DefFlag43: byte = 0;
  StarFlag3: byte = 0;
  DialFlag3: byte = 0;
  InfoFlag3: byte = 0;
  DefFlag44: byte = 0;
  InfoNum3: word = 0;
  UserFlag3: byte = 32;
  UserFlag4: byte = 32;
  HelpFlag2: byte = 32;
  HelpFlag3: byte = 32;
  UIFlag12: byte = 32;
  UIFlag13: byte = 32;
  PhonFlag4: byte = 32;
  PhonFlag5: byte = 32;
  PhonFlag6: byte = 32;
  WindFlag: byte = 32;
  WindFlag2: byte = 32;
  WindFlag3: byte = 32;
  WindFlag4: byte = 32;
  DefFlag45: byte = 0;
  WindFlag5: byte = 8;
  WindFlag6: byte = 32;
  WindFlag7: byte = 32;
  WindFlag8: byte = 32;
  WindFlag9: byte = 32;
  WindFlag10: byte = 32;
  WindFlag11: byte = 32;
  WindFlag12: byte = 32;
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
  DialFlag4: byte = 1;
  DefFlag46: byte = 0;
  MousBuf: word = 0;
  DefNum: word = 0;
  MousFlag: byte = 0;
  MousFlag2: byte = 0;
  MousFlag3: byte = 0;
  SetuFlag2: byte = 1;
  MouseKeys: byte = 1;
  MouseKeyWords: byte = 0;
  MouseScanCodes: array[0..6] of word = ($EF00, $EE00, $ED00, $EC00, $EB00, $EA00, $E900);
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
  MenuFlag: byte = 1;
  MenuFlag2: byte = 0;
MenuArea: TStr1='-';
MenuArea2: TStr1=':';
  StarFlag4: byte = 0;
  DefFlag47: byte = 0;
  StrUNum: word = 33797;
UtilArea: TStr5='     ';
  SetuFlag3: byte = 0;
  StarFlag5: byte = 0;
  EngFlag: byte = 0;
  UtilFlag3: byte = 149;
  EmsOption: array[1..5] of char='NOEMS';
  EmsiFlag: byte = 0;
  StarFlag6: byte = 0;
  KeysFlag7: byte = 0;
  StarTotal: longint = 0;
  StarFlag7: byte = 255;
  StarFlag8: byte = 255;
  StarTotal2: longint = -1;
  HostFlag: byte = 0;
  PortFlag: byte = 0;
  PortFlag2: byte = 0;
  HostFlag2: byte = 0;
  { PC scan codes for A through Z. }
  LetterScans: array[0..25] of TSetting = (
    30, 48, 46, 32, 18, 33, 34, 35, 23, 36, 37, 38,
    50, 49, 24, 25, 16, 19, 31, 20, 22, 47, 17, 45,
    21, 44);
  DeviceNames: array[0..3] of string[13] = ('No device', 'UART/Serial', 'Interrupt 14h', 'Fossil');
  DigiName: string[9] = 'Digiboard';
  BaudRates: array[0..15] of longint = (
    0, 110, 150, 244, 300, 600, 1200, 1800,
    2000, 2400, 3600, 4800, 7200, 9600, 19200, 38400);
  ConfTotal: longint = 57600;
  HighSpeed: longint = 76800;
  ConfTotal2: longint = 115200;
  ConnectRates: array[0..6] of longint = (300, 600, 1200, 2400, 4800, 7200, 9600);
  ConnectRatesEnd: array[0..0] of TSetting = (224);
  ModemExtRates: array[1..3] of TSetting = (46, 0, 0);
  FastConnectRates: array[0..10] of longint = (
    14400, 16800, 19200, 21600, 24000, 28800, 38400, 57600,
    64000, 76800, 115200);
  FaxRates: array[0..5] of longint = (128000, 2400, 4800, 7200, 9600, 12000);
  FaxRatesEnd: word = 14400;
  FaxRatePad: byte = 0;
  BusySpinner: array[1..5] of char = #0'|/-\';
  KeysFlag8: byte = 0;
  DefFlag48: byte = 0;
  SessionKeys: array[1..4] of char = 'J'#13#27' ';
  KeysFlag9: byte = 25;
  DefFlag49: byte = 32;
  KeyPalette: byte = 65;
  PaletteChars: array[1..72] of char =
    'BCDEFGHIJKLMNOPQRSTUVWXYZ 0123456789' +
    ' !"#$%&''()*+,-./:;<=>?@[\]_{|}~^'#0#0#0#0;
  KeySymbols: array[1..81] of char =
    #0#0'P ÄÅÇÉÑÖÜáàâäãåçéèêëíìîïñòôöõúùûü†' +
    '°¢£§•¶ß®©™´¨≠ÆØ‡·‚„‰ÂÊÁËÈÍÎÏÌÓÔÒÚÛÙ' +
    'ıˆ˜¯˘˙˚¸˝';
  KeyBorders: array[1..84] of char =
    '˛ N ∞±≤€‹ﬂ›ﬁ      ≈≥¥√¿Ÿƒ⁄ø¡¬      Œ' +
    '∫πÃ»ºÕ…ª À      ÿ≥µ∆‘æÕ’∏œ—      ◊∫∂' +
    '«”Ωƒ÷∑–“ '#0#0#0;
  EngNum3: word = 119;
  UartBufferSize: word = 4096;
  ComFlag: byte = 128;
  ParityNames: array[0..4] of string[5] = ('None', 'Odd', 'Even', 'Mark', 'Space');
  DigiFlag: byte = 17;
  DigiFlag2: byte = 19;
  UartFlag7: byte = 2;
  UartDefaults: array[0..9] of TSetting = (0, 8, 1, 119, 0, 0, 8, 30, 8, 0);
  ApfHeader: array[1..6] of char = 'APF10'#26;
FaxRArea: TStr3='APF';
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

  DatePosn: integer = 1900;
  { DOS case conversion for characters 128 through 165. }
  DosUpper: array[1..38] of char = 'ÄöEAéAèÄEEEIIIéèêííOôOUUYôöõúùûüAIOU••';
  DosLower: array[1..38] of char = 'áÅÇÉÑÖÜáàâäãåçÑÜÇëëìîïñóòîÅõúùûü†°¢£§§';

  CaseFlags: array[0..31] of TBitMask = (
    $01, $00, $00, $00, $00, $00, $00, $04, $00, $00, $00, $10,
    $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00,
    $00, $00, $00, $00, $00, $00, $00, $00);
  StarFlag9: byte = 0;
  DefFlag51: byte = 0;
  DefFlag52: byte = 0;
  DefFlag53: byte = 1;
  OpCrFlag: byte = 1;
  DefFlag54: byte = 0;
  DefFlag55: byte = 255;
  SetuFlag4: byte = 0;
  DefFlag56: byte = 32;
  OpCrFlag2: byte = 39;
  DefFlag57: byte = 0;
  VideNum: word = 47104;
  VideNum2: word = 45056;
  TimeNum: word = 64;
  OpCrNum: word = 61440;
  DefFlag58: byte = 0;
implementation
end.
