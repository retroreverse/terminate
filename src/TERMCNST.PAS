{ Default settings and shared tables. }
{$A-}
unit TermCnst;
interface
uses TTypes;
type
  TSetting = 0..255;
  TBitMask = 0..255;
  TAction = 0..255;
  TVtAddress = packed record
    Offset, Segment: word;
  end;
  TFaxCode = packed record
    Code, Bits: word;
  end;

const
{$IFDEF MidHead}
  ShadePairs: array[1..10] of char = '€'#2'€€'#2'≤≤'#2'±±';
{$ELSE}
{$IFDEF ShortHead}
  ScrArea: TStr10='';
  ScreenShades: array[0..4] of string[2] = ('', '€€', '€€', '≤≤', '±±');
{$ELSE}
{$IFDEF SmallHead}
  CnstArea: string[2] = '';
  ScreenShades: array[0..4] of string[2] = ('', '€€', '€€', '≤≤', '±±');
{$ELSE}
{$IFDEF TailHead}
  LightShade: array[1..2] of char = '±±';
{$ELSE}
  MainArea: Byte=1;
  ExecArea: Byte=1;
  ExecArea2: Byte=0;
  MainArea2: Byte=1;
  MainArea3: Byte=0;
  MainArea4: Byte=1;
  ExecArea3: Word=20000;
  ScrArea: TStr10='';
  ScreenShades: array[0..4] of string[2] = ('', '€€', '€€', '≤≤', '±±');
{$ENDIF}
{$ENDIF}
{$ENDIF}
{$ENDIF}
  { DOS device name for the expanded memory manager. }
  EmsDriver: array[1..12] of char = #0#0#9'EMMXXXX0'#0;

  NewlineModes: array[0..2] of string[5] = ('None', 'Strip', 'CR+LF');
  IrqOffsets: array[0..8] of TSetting = (0, 8, 24, 40, 56, 0, 0, 1, 2);
  UserArea2: Byte=3;
  IrqCascade: array[0..1] of TSetting = (0, 4);
  StarArea: word = 1;
  PhonArea: word = 0;
  EmulArea: word = 0;
  StarArea2: word = 0;
  StarArea3: word = 0;
  StarArea4: Longint=0;
  StarArea5: Longint=0;
  MailDefaults: array[0..10] of TBitMask = ($FF, $FF, $FF, $FF, $08, $00, $F8, $FF, $00, $00, $00);
  EmulArea2: Byte=0;
  { Operator characters and precedence actions for the expression stack. }
  FormulaTokens: array[1..4] of char = #21#1' <';
  FormulaRank: array[1..16] of char = '>=ÿÚÛ|+-&*/\!^ˆF';
  OpCrArea: array[1..2] of char = '()';
  OperatorActions: array[0..415] of TAction = (
    0, 0, 0, 0, 4, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 5, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1,
    1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1,
    1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1,
    1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1,
    1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1,
    1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
    1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
    2, 1, 1, 2, 5, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1);

  FormulaFlags: array[0..24] of TAction = (
    1, 1, 1, 1, 1, 1, 1, 3, 1, 0, 1, 1,
    1, 1, 1, 1, 1, 0, 0, 1, 1, 0, 0, 0,
    1);
  OperatorFlags: array[0..48] of TAction = (
    1, 1, 0, 0, 1, 1, 0,
    0, 1, 1, 0, 1, 1, 0,
    0, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 1, 1, 1, 0,
    0, 1, 1, 0, 0, 10, 0,
    246, 255, 0, 0, 0, 0, 14,
    0, 242, 255, 0, 0, 0, 0);
  FormulaBounds: array[0..7] of integer = (12, -12, 0, 0, 12, -12, 0, 0);
  KeysArea: Byte=0;
  ErrorBounds: array[0..32] of TSetting = (
    0, 177, 3, 79, 252, 0, 0, 0, 0, 12, 0, 244,
    255, 0, 0, 0, 0, 10, 0, 246, 255, 0, 0, 0,
    0, 6, 0, 250, 255, 0, 0, 0, 0);
  ClosArea: word = 7686;
  ZmodemRequest: word = 30;
  ZmodemStart: string[7] = '**'#24'B00';
  ZmodemInit: string[7] = '**'#24'B01';
  MailBounds: array[0..7] of word = ($0082, $FF7E, $0000, $0000, $0132, $FECE, $0000, $0000);
  DosUArea: word = 0;
  FileArea: Byte=1;
  FileArea2: Byte=0;
  FileArea3: Byte=0;
  FileArea4: Byte=0;
  FaxRetryDelay: array[0..3] of TBitMask = ($00, $00, $20, $4E);
  FileArea6: Word=65535;
  FileArea7: Byte=0;
  FileArea8: Byte=0;
  ClosArea4: Word=1;
  ClosArea5: Word=0;
  ClosArea6: Word=60;
  PclReset: TStr3=#27'E';
  PclHighRes: TStr7=#27'*t300R';
  PclLowRes: TStr7=#27'*t150R';
  PclRasterOn: TStr5=#27'*r0A';
  PclRasterOff: TStr5=#27'*rB';
  PclData: TStr3=#27'*b';
  PclWidth: TStr1='W';
  PclRunLength: TStr5=#27'*b2M';
  PclDelta: TStr5=#27'*b3M';
  PclSkip: TStr5=#27'*b0W';
  PclMove: TStr3=#27'*b';
  PclRows: TStr1='Y';
  PclMargin: TStr5=#27'&l1E';
  PclWideLine: TStr11=#27'*b6W'#129#255#129#255#213#255;
  PclShortLine: TStr9=#27'*b4W'#129#255#235#255;
  EpsonReset: TStr5=#27'@';
  FormFeed: TStr3=#12;
  FaxModeBits: array[0..3] of TSetting = (0, 1, 1, 3);
  PbSeArea: longint = 0;
  ErroArea2: longint = 0;
  ErroArea3: Longint=0;
  ErroArea4: Longint=0;
  ErroArea5: Longint=-1;
  ErroArea6: word = 1;
  ErroArea7: Word=65535;
  ClosArea25: Word=73;
  ClosArea26: Word=182;
  ClosArea27: Word=546;
  LineEnd: array[1..2] of char = #13#10;
  FaxCArea: Word=8;
  FaxCArea2: Word=25;
  FaxCArea3: Word=500;
  FaxScanTimes: array[0..15] of TSetting = (0, 0, 5, 5, 10, 5, 10, 10, 20, 10, 20, 20, 40, 20, 40, 40);
  FaxScanCodes: array[0..11] of TSetting = (112, 112, 16, 16, 32, 16, 32, 32, 0, 32, 0, 0);
  FaxRateText: array[0..3] of TSetting = (64, 0, 64, 64);
  FaxModulations: array[0..4] of string[3] = ('24', '48', '72', '96', '121');
  FaxFastPrefix: array[1..2] of char = #3'1';
  FaxRateTail: array[1..2] of char = '45';
  FaxSpeeds: array[0..5] of word = (2400, 4800, 7200, 9600, 12000, 14400);
  FaxDArea: Word=1;
  FaxCArea8: Word=2;
  PathArea: Word=546;
  FileArea9: Word=1092;
  FaxCArea9: Word=1092;
  ClosArea29: Word=18;
  FaxCArea10: TStr41='ATE0Q0V1X4S0=0S2=43';
  FaxCArea11: Word=10000;
  FaxCArea12: Word=10;
  FaxCArea13: Word=500;
  FaxCArea14: Word=20;
  FaxCArea15: Word=1000;
  FaxCArea16: Word=100;
  FaxCArea17: Word=40;
  FaxCArea18: Word=200;
  FaxCArea19: longint = 1180148;
  FaxCArea20: Word=0;
  FaxCArea21: Word=500;
  FaxCArea22: Word=3;
  FaxCArea23: Word=54;
  FaxDArea2: Word=2;
  FaxArea: Word=16;
  FaxSignature: array[1..6] of char = 'APF10'#26;
  FileArea10: TStr79='APFAX.FNT';
  FaxArea2: Word=50;
  FaxArea3: Word=0;
  FaxArea4: Word=4;
  FaxArea5: Word=3;
  FaxArea6: Byte=0;
  FaxBitMask: array[0..8] of TBitMask = ($00, $80, $40, $20, $10, $08, $04, $02, $01);
  FaxArea8: Word=24576;
  FaxArea9: Longint=134351888;
  FaxArea10: Longint=268637232;
  FaxArea11: Word=1;
  FaxArea12: Word=12;
  FaxArea13: Word=1;
  FaxArea14: Word=16;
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
  ClosArea30: longint = 0;
  ClosArea31: Byte=0;
  TimeArea: Byte=0;
  ClosArea32: Byte=0;
  ClosArea33: Byte=0;
  ClosArea34: Byte=1;
  ClosArea35: Byte=2;
  ClosArea36: Byte=4;
  ClosArea37: Byte=8;
  NodeMasks: array[0..2] of TBitMask = ($10, $20, $40);
  ClosArea39: Byte=128;
  ClosArea40: TStr8='SMART';
  ClosArea41: Byte=0;
  ClosArea42: word = 1;
  PhonArea2: Byte=0;
  EntrArea: Byte=188;
  EntrArea2: Byte=1;
  EntrArea3: Byte=1;
  EntrArea4: word = 1;
  HandlerWords: array[0..78] of word = (
    $0000, $07D4, $F82C, $0000, $0000, $0025, $0605, $002A,
    $0D85, $002A, $0605, $002F, $0605, $0034, $0605, $0039,
    $0605, $003E, $0605, $0043, $0605, $0048, $0605, $002F,
    $0D85, $0034, $0D85, $0057, $0605, $005C, $0605, $0061,
    $0605, $0066, $0605, $006B, $0605, $0070, $0605, $0075,
    $0605, $007A, $0605, $007F, $0605, $0084, $0605, $0089,
    $0605, $008E, $0605, $0093, $0605, $0098, $0605, $009D,
    $0605, $00A2, $0605, $00A7, $0605, $00AC, $0605, $00B1,
    $0605, $00B6, $0605, $00BB, $0605, $00C0, $0605, $00C5,
    $0605, $00CA, $0605, $004D, $0605, $0052, $0605);
  PhonArea3: longint = 0;
  WritArea2: word = 0;
  WritArea3: Word=4096;
  UartArea: Word=1024;
  WritArea4: Word=40960;
  FossArea: Byte=255;
  FossArea2: Byte=255;
  FossArea3: Word=1024;
  WritArea5: word = 0;
  PhonArea4: longint = 0;
  EmulArea3: word = 0;
  { VT100 special graphics on the PC display, including the CP437 frame pieces. }
  VtGraphics: array[1..33] of char = '  '#4'∞'#9#12#13#10'¯Ò'#18#11'Ÿø⁄¿≈ƒƒƒƒƒ√¥¡¬≥ÛÚ„ÿú'#7;
  EmulArea5: Byte=0;
  WritArea6: word = 0;
  EmulArea6: Byte=0;
  EmulArea7: Byte=0;
  EmulArea8: Byte=1;
  EmulArea9: Byte=0;
  EmulArea10: Byte=1;
  EmulArea11: Byte=0;
  TabStops: array[0..16] of TBitMask = (
    $00, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02,
    $02, $02, $02, $02, $02);
  EmulArea13: Byte=0;
  EmulArea14: Byte=0;
  EmulArea15: Boolean=False;
  EmulArea16: Byte=0;
  EmulArea17: Byte=0;
  EmulArea18: word = 0;
  EmulArea19: word = 0;
  ScrArea3: Word=0;
  ScrArea4: Byte=0;
  ScrArea5: Byte=0;
  ScrArea6: word = 0;
  ScrArea7: Byte=0;
  ScrArea8: Byte=0;
  ScrArea9: word = 0;
  ScrArea10: Byte=0;
  ScrArea11: Byte=0;
  ScrArea12: word = 0;
  CpuPArea: Integer=-1;
  ScrArea13: Byte=0;
  ScrArea14: Byte=0;
  ClosArea43: Byte=0;
  ClosArea44: Shortint=0;
  ClosArea45: TStr13='*.*';
  ClosArea46: TStr13='*.*';
  ClosArea47: Word=1;
  ClosArea48: Word=1;
  ClosArea49: Word=1;
  ClosArea50: Word=1;
  ScrArea15: word = 0;
  ScrArea16: Byte=0;
  ScrArea17: Byte=0;
  StarArea6: word = 0;
  DosUArea2: Longint=0;
  ClosArea51: longint = 0;
  DownArea: Longint=0;
  FileArea11: Word=0;
  ClosArea52: Byte=0;
  FileArea12: Byte=0;
  FileArea13: word = 0;
  FileArea14: TStr80='';
  FileArea15: Byte=0;
  FileArea16: word = 0;
  FileArea17: Longint=0;
  FileArea18: Longint=0;
  FileArea19: Longint=0;
  FileArea20: Word=0;
  FileArea21: Longint=0;
  FileArea22: Longint=0;
  FileArea23: Byte=0;
  FileArea24: Byte=0;
  FileArea25: Boolean=False;
  FileArea26: Byte=0;
  FileArea27: word = 0;
  FileArea28: string[5] = '';
  FileArea29: Word=0;
  FileArea30: Longint=0;
  FileArea31: Byte=0;
  FileArea32: Byte=0;
  FileArea33: Word=65535;
  FileArea34: Byte=0;
  WeekdayCodes: array[0..6] of string[2] = ('', 'MO', 'TU', 'WE', 'TH', 'FR', 'SA');
  ArchiveTypes: array[0..11] of string[3] = (
    'SU', 'ARC', 'ARJ', 'ZIP', 'LHA',
    'LZH', 'DWC', 'SQZ', 'ZOO', 'PAK',
    'HYP', 'RAR');
  ImageTypes: array[0..11] of string[3] = (
    'EXE', 'GIF', 'PCX', 'JPG', 'GFB',
    'BMP', 'TGA', 'EPS', 'LBM', 'APF',
    'PCL', 'TIF');
  MediaTypes: array[0..5] of string[3] = ('WPG', 'WAV', 'MOD', 'VOC', 'MID', 'SND');
  UartNames: array[0..4] of string[11] = ('No UART', '8250B', '8250A/16450', '16550', '16550A');
  PortAddresses: array[0..7] of word = ($03F8, $02F8, $03E8, $02E8, $4220, $4228, $5220, $5228);
  PortIrqs: array[0..7] of TSetting = (4, 3, 4, 3, 3, 3, 3, 3);
  PortControls: array[0..3] of TSetting = (12, 11, 12, 11);
  UartControls: array[0..3] of TSetting = (11, 11, 11, 11);
  PbSeArea2: Word=12832;
  AsynArea5: Word=12840;
  AsynArea6: word = 771;
  PbSeArea3: longint = 65538827;
  AsynArea7: word = 744;
  PortVectors: array[0..3] of TSetting = (4, 3, 12, 11);
  AsynArea9: Byte=0;
  UartOffsets: array[0..7] of TSetting = (8, 24, 40, 56, 0, 0, 1, 2);
  UartCascade: array[0..2] of TSetting = (3, 0, 4);
  AsynArea12: Byte=1;
  AsynArea13: Byte=193;
  AsynArea14: word = 0;
  AsynArea15: word = 240;
  BPlusOptions: word = 273;
  BPlusQuery: string[80] = '#IB1,SSxx,GF,PB,DT';
  ClosArea54: Word=0;
  BPlusRetries: array[0..2] of TSetting = (20, 0, 0);
  BPlusMask: array[0..7] of TBitMask = ($FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF);
  BPlusDefaults: array[0..3] of word = (20, 212, 0, 0);
  ClosArea58: Byte=1;
  ClosArea59: Byte=16;
  DosUArea3: Word=0;
  DosUArea4: Word=0;
  DosUArea5: word = 13;
  DosUArea6: Word=364;
  DosUArea7: Word=60;
  DosUArea8: longint = 30;
  AsynArea16: Byte=4;
  KermitQuote: array[0..1] of TBitMask = ($00, $26);
  AsynArea18: Word=182;
  AsynArea19: Word=20;
  AsynArea20: Word=1000;
  KermitRetries: array[0..2] of TSetting = (5, 0, 0);
  KermitLocal: array[1..13] of char = 'P'#5#0#0#13'#Y1~'#0#0#0#0;
  KermitRemote: array[1..12] of char = 'P'#5#0#0#13'# 1 '#0#0#0;
  KermitStates: array[0..3] of TSetting = (0, 1, 2, 5);
  KermitStart: array[0..1] of TSetting = (0, 1);
  KermitSend: array[0..3] of TSetting = (0, 3, 4, 5);
  KermitRecv: array[0..3] of TSetting = (0, 3, 4, 5);
  AsynArea28: Byte=0;
  KermitWait: array[0..2] of TSetting = (3, 4, 5);
  KermitEnd: array[0..4] of TSetting = (0, 3, 4, 5, 0);
  FileArea39: Byte=0;
  FileArea40: Byte=1;
  FileArea41: Byte=1;
  AsynArea31: Byte=0;
  AsynArea32: Word=0;
  AsynArea33: Longint=0;
  AsynArea34: Word=18;
  AsynArea35: Word=364;
  AsynArea36: word = 3;
  AsynArea37: Word=50;
  AsynArea38: Word=0;
  AsynArea39: Word=20;
  ZmodemBlocks: array[0..1] of word = ($0400, $2000);
  ZmodemWindows: array[0..1] of word = ($0800, $4000);
  ZmodemHex: array[1..16] of char = '0123456789abcdef';
  ZmodemReceive: array[1..4] of char = 'rz'#13#0;
  AsynArea44: Byte=5;
  AsynArea45: Word=182;
  AsynArea46: Word=5;
  YmodemDelay: array[0..2] of TSetting = (232, 3, 0);
  XmodemRetries: array[0..1] of TSetting = (5, 3);
  XmodemChecks: array[0..1] of TSetting = (4, 2);
  XmodemLimits: array[0..1] of TSetting = (4, 0);
  AsynArea51: Byte=26;
  AsynArea52: Integer=0;
  AsynArea53: Byte=9;
  ClosArea60: longint = $E0000000;
  FileArea42: word = 0;
  BlockProtocols: array[0..5] of string[10] = (
    'Xmodem', 'XmodemCRC', 'Xmodem1K', 'Xmodem1KG', 'Ymodem',
    'YmodemG');

  OtherProtocols: array[0..6] of string[10] = (
    'Zmodem', 'Kermit', 'Ascii', 'BPlus', 'ZedZap',
    'UserProt2', 'UserProt3');
  ProtocolEnd: char = #0;

  OctalDigits: array[1..4] of char = '0123';
  OctalWeights: array[1..4] of char = '4567';
  OctalPowers: array[0..9] of longint = (1, 8, 64, 512, 4096, 32768, 262144, 2097152, 16777216, 134217728);
  AsynArea56: word = 255;
  { Speaker frequencies in semitone order. }
  SpeakerHz: array[0..96] of word = (
    0, 33, 35, 37, 39, 41, 44, 46,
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
  SounArea2: Word=0;
  SounArea3: word = 0;
  SounArea4: word = 1;
  SounArea5: Word=65535;
  SounArea6: word = 1;
  OplPorts: array[0..1] of word = ($0388, $0389);
  EmulArea20: Byte=3;
  EmulArea21: Byte=25;
  EmulArea22: Byte=80;
  PhonArea5: Byte=3;
  EmulArea23: Byte=0;
  EmulArea24: Byte=0;
  KeysArea2: Byte=1;
  WritArea8: Byte=1;
  EmulArea25: Byte=1;
  EmulArea26: Byte=0;
  SounArea8: Byte=0;
  EmulArea27: Boolean=False;
  AvtPrefix: array[1..4] of char = #5'AVT';
  AvtReply: array[1..2] of char = '1'#13;
  AvtSpace: string[75] = '';
  AvtFlags: array[0..3] of word = ($03FE, $FC02, $0000, $0000);
  { Each entry holds the offset and segment of a translation table. }
  VtPageTables: array[1..6, 0..13] of TVtAddress = (
    { CP437 }
    ((Offset: 0; Segment: 0), (Offset: 0; Segment: 3466), (Offset: 32; Segment: 3466),
     (Offset: 128; Segment: 3466), (Offset: 140; Segment: 3466), (Offset: 152; Segment: 3466),
     (Offset: 164; Segment: 3466), (Offset: 176; Segment: 3466), (Offset: 188; Segment: 3466),
     (Offset: 200; Segment: 3466), (Offset: 212; Segment: 3466), (Offset: 224; Segment: 3466),
     (Offset: 236; Segment: 3466), (Offset: 248; Segment: 3466)),
    { CP850 }
    ((Offset: 0; Segment: 0), (Offset: 260; Segment: 3466), (Offset: 292; Segment: 3466),
     (Offset: 388; Segment: 3466), (Offset: 400; Segment: 3466), (Offset: 412; Segment: 3466),
     (Offset: 424; Segment: 3466), (Offset: 436; Segment: 3466), (Offset: 448; Segment: 3466),
     (Offset: 460; Segment: 3466), (Offset: 472; Segment: 3466), (Offset: 484; Segment: 3466),
     (Offset: 496; Segment: 3466), (Offset: 508; Segment: 3466)),
    { CP857 }
    ((Offset: 0; Segment: 0), (Offset: 520; Segment: 3466), (Offset: 552; Segment: 3466),
     (Offset: 648; Segment: 3466), (Offset: 660; Segment: 3466), (Offset: 672; Segment: 3466),
     (Offset: 684; Segment: 3466), (Offset: 696; Segment: 3466), (Offset: 708; Segment: 3466),
     (Offset: 720; Segment: 3466), (Offset: 732; Segment: 3466), (Offset: 744; Segment: 3466),
     (Offset: 756; Segment: 3466), (Offset: 768; Segment: 3466)),
    { CP860 }
    ((Offset: 0; Segment: 0), (Offset: 780; Segment: 3466), (Offset: 812; Segment: 3466),
     (Offset: 908; Segment: 3466), (Offset: 920; Segment: 3466), (Offset: 932; Segment: 3466),
     (Offset: 944; Segment: 3466), (Offset: 956; Segment: 3466), (Offset: 968; Segment: 3466),
     (Offset: 980; Segment: 3466), (Offset: 992; Segment: 3466), (Offset: 1004; Segment: 3466),
     (Offset: 1016; Segment: 3466), (Offset: 1028; Segment: 3466)),
    { CP863 }
    ((Offset: 0; Segment: 0), (Offset: 1040; Segment: 3466), (Offset: 1072; Segment: 3466),
     (Offset: 1168; Segment: 3466), (Offset: 1180; Segment: 3466), (Offset: 1192; Segment: 3466),
     (Offset: 1204; Segment: 3466), (Offset: 1216; Segment: 3466), (Offset: 1228; Segment: 3466),
     (Offset: 1240; Segment: 3466), (Offset: 1252; Segment: 3466), (Offset: 1264; Segment: 3466),
     (Offset: 1276; Segment: 3466), (Offset: 1288; Segment: 3466)),
    { CP865 }
    ((Offset: 0; Segment: 0), (Offset: 1300; Segment: 3466), (Offset: 1332; Segment: 3466),
     (Offset: 1428; Segment: 3466), (Offset: 1440; Segment: 3466), (Offset: 1452; Segment: 3466),
     (Offset: 1464; Segment: 3466), (Offset: 1476; Segment: 3466), (Offset: 1488; Segment: 3466),
     (Offset: 1500; Segment: 3466), (Offset: 1512; Segment: 3466), (Offset: 1524; Segment: 3466),
     (Offset: 1536; Segment: 3466), (Offset: 1548; Segment: 3466)));

  { Source columns for the national character sets. }
  VtNationalKeys: array[1..12] of char = '#@[\]^_`{|}~';
  VtHighBit: array[0..4] of word = ($8000, 26, $FFE6, 0, 0);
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
  FileArea45: Byte=0;
  DownArea2: Byte=1;
  FidoArea2: Byte=0;
  DownArea3: Byte=0;
  SetuArea: TStr79='';
  SetuArea2: TStr21='';
  ClosArea61: TStr41='';
  SetuArea3: Word=1;
  SetuArea4: Word=1;
  DosUArea9: Byte=176;
  DosUArea10: Byte=0;
  DosUArea11: Byte=1;
  DosUArea12: Byte=1;
  DosUArea13: Byte=1;
  DosUArea14: Byte=20;
  ClosArea62: Byte=1;
  DialArea: Byte=1;
  ConnArea: Byte=0;
  SetuArea5: Byte=0;
  KeyTArea: word = 1;
  DosUArea15: Byte=0;
  EntrArea5: word = 0;
  DosUArea16: Byte=1;
  CostArea: Byte=0;
  CostArea2: Byte=1;
  ModeArea3: Byte=1;
  DosUArea17: Byte=80;
  DosUArea18: Byte=1;
  DosUArea19: Byte=0;
  DosUArea20: Byte=7;
  ModeArea4: Byte=0;
  DosUArea21: Byte=0;
  DosUArea22: Byte=0;
  DialArea2: word = 0;
  DosUArea23: Byte=0;
  WritArea9: Byte=0;
  ScrArea18: word = 255;
  ScrArea19: Byte=0;
  ScrArea20: Byte=0;
  TimeArea2: word = 1;
  TimeArea3: Word=0;
  ColoArea: Byte=0;
  ColoArea2: Byte=3;
  ColoArea3: Byte=0;
  ScreenCols: Byte=80;                                            { Characters per row }
  CentreCol: Byte=40;                                             { Centre of display }
  ScreenRows: Byte=25;                                            { Rows on screen }
  PhonArea7: Byte=6;
  PhonArea8: Byte=7;
  PhonArea9: Byte=0;
  PhonArea10: Byte=0;
  ColoArea4: Byte=0;
  ColoArea5: Byte=0;
  ColoArea6: Byte=0;
  ColoArea7: Byte=0;
  ColoArea8: word = 0;
  ColoArea9: Word=0;
  ColoArea10: Word=0;
  PhonArea11: Byte=0;
  PhonArea12: Byte=0;
  PhonArea13: Byte=0;
  ColoArea11: Byte=0;
  WritArea10: word = 0;
  HostArea: Word=1;
  PbSeArea4: Word=0;
  PbSeArea5: Byte=0;
  ColoArea12: Byte=0;
  WritArea11: Byte=0;
  ColoArea13: Byte=1;
  DialArea3: Byte=0;
  ErroArea8: Byte=1;
  VideoSeg: Word=47104;                                           { Display memory }
  CostArea3: Byte=32;
  CostArea4: Byte=32;
  ModeArea5: Byte=32;
  ModeArea6: Byte=32;
  ScrArea21: Byte=32;
  ScrArea22: Byte=32;
  EntrArea6: Byte=32;
  EntrArea7: Byte=32;
  ColoArea14: Byte=32;
  ColoArea15: Byte=32;
  ColoArea16: Byte=32;
  ColoArea17: Byte=32;
  ColoArea18: Byte=32;
  InfoArea: Byte=32;
  CostArea5: Byte=32;
  HostArea2: Byte=7;
  HostArea3: Byte=3;
  HostArea4: Byte=14;
  HostArea5: Byte=11;
  HostArea6: Byte=30;
  HostArea7: word = 113;
  ColoArea19: Byte=9;
  ColoArea20: Byte=32;
  ColoArea21: Byte=32;
  ColoArea22: Byte=32;
  ColoArea23: Byte=32;
  ColoArea24: Byte=32;
  ColoArea25: Byte=32;
  ColoArea26: Byte=32;
  ColorSpaces: array[1..3] of char = '  '#9;
  HostArea8: Byte=32;
  HostArea9: Byte=32;
  HostIndent: array[1..4] of char = '    ';
  CostArea6: Byte=32;
  CostArea7: Byte=32;
  SetupTab: array[1..2] of char = ' '#9;
  HostArea11: Byte=32;
  HostSpaces: array[1..3] of char = '   ';
  FrameBlanks: array[1..5] of char = '     ';
  FrameSpaces: array[0..4] of string[9] = ('         ', '         ', '         ', '         ', '         ');
  DownArea4: word = 1;
  MousArea: word = 0;
  MousArea2: word = 0;
  MousArea3: Byte=0;
  MousArea4: Byte=0;
  MousArea5: Byte=0;
  DownArea5: Byte=1;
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
  DecemberName: TStr9='December';
  WeekdayNames: array[0..6] of string[9] = (
    'Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday',
    'Friday', 'Saturday');
  DosUArea24: Byte=1;
  DosUArea25: Byte=0;
  ClosArea63: TStr1='-';
  DosUArea26: TStr1=':';
  StriArea: word = 0;
  StriArea2: TStr1='.';
  StriArea3: Byte=1;
  DosUArea27: Byte=44;
  StriArea4: word = 2;
  StriArea5: word = 33797;
  KeysArea4: TStr5='     ';
  PhonArea14: TStr5='     ';
  DownArea6: word = 0;
  PhonArea15: string[2] = '';
  SetuArea7: Byte=139;
  WritArea13: Byte=0;
  WritArea14: Byte=0;
  KeysArea5: Byte=0;
  KeysArea6: Byte=149;
  KeysArea7: word = 0;
  WritArea15: Longint=0;
  PhonArea16: Longint=0;
  DownArea7: Byte=0;
  WritArea16: Byte=0;
  WritArea17: string[252] = '';
  WritArea18: Byte=0;
  DownArea8: TStr81='';
  ScrArea24: TStr9='';
  ConnArea2: TStr79='';
  KeysArea8: TStr79='';
  ClosArea64: TStr79='';
  PhonArea17: TStr79='';
  PhonArea18: Byte=0;
  WritArea19: string[78] = '';
  KeysArea9: TStr9='';
  SetuArea8: TStr21='';
  InfoArea2: TStr55='';
  DownArea9: Word=0;
  PhonArea19: Word=0;
  PbSeArea6: Byte=0;
  DownArea10: Byte=0;
  FileArea47: Byte=0;
  ProtArea3: Byte=0;
  DosUArea28: Byte=0;
  KeysArea10: Byte=3;
  PhonArea20: Byte=255;
  PhonArea21: Byte=255;
  PhonArea22: Longint=-1;
  WritArea20: Longint=0;
  WritArea21: Longint=0;
  ModeArea7: Byte=0;
  CfgArea2: Byte=0;
  FileArea48: Byte=0;
  WritArea22: Byte=0;
  WritArea23: Byte=0;
  WritArea24: Byte=0;
  KeysArea11: Byte=0;
  WritArea25: Byte=0;
  DownArea11: Byte=0;
  DownArea12: Byte=0;
  SessArea: Byte=0;
  DownArea13: Byte=0;
  DownArea14: Byte=0;
  DosUArea29: Byte=0;
  PhonArea23: Byte=0;
  DownArea15: Byte=0;
  DownArea16: Byte=0;
  WritArea26: Byte=0;
  WritArea27: Byte=0;
  WritArea28: Byte=0;
  WritArea29: Byte=0;
  DownArea17: Byte=0;
  ClosArea65: Byte=0;
  ClosArea66: Byte=0;
  DialArea6: Byte=0;
  PhonArea24: Byte=0;
  PhonArea25: Byte=0;
  MainArea6: word = 0;
  KeysArea12: Byte=0;
  KeysArea13: Byte=0;
  PhonArea26: Byte=0;
  DownArea18: word = 0;
  SeleArea: TStr8='';
  ObjeArea4: Byte=0;
  DownArea19: Byte=0;
  BusySpinner: array[1..5] of char = #0'|/-\';
  KeysArea14: word = 0;
  KeysArea15: TStr9='';
  ClosArea67: TStr9='';
  ClosArea68: TStr9='';
  ClosArea69: TStr9='';
  KeysArea16: TStr9='';
  KeysArea17: TStr9='';
  KeysArea18: TStr9='';
  KeysArea19: TStr9='';
  KeysArea20: Word=0;
  WritArea31: Word=0;
  PhonArea27: Word=0;
  WritArea32: Word=0;
  PbFiArea: Word=0;
  KeysArea21: Longint=0;
  ConnArea3: Longint=0;
  WritArea33: word = 0;
  ConnArea4: TStr51='';
  ConnArea5: Longint=0;
  WritArea34: word = 0;
  ConnArea6: Longint=0;
  ConnArea7: Word=0;
  ConnArea8: word = 0;
  ConnArea9: Longint=0;
  ConnArea10: Word=0;
  ConnArea11: Longint=0;
  ConnArea12: Byte=0;
  ScrArea25: string[2] = '';
  DialArea7: Byte=0;
  WritArea35: Byte=0;
  WritArea36: Byte=0;
  WritArea37: Byte=0;
  FileArea49: Byte=0;
  DownArea20: Byte=0;
  ClosArea70: word = 1;
  WritArea38: Word=0;
  SetuArea9: Word=0;
  DownArea21: longint = 0;
  KeysArea22: Word=0;
  ClosArea71: Byte=0;
  DownArea22: Byte=0;
  FidoArea3: word = 0;
  WritArea39: Byte=0;
  WritArea40: Byte=0;
  ConnArea13: Word=0;
  WritArea41: Longint=0;
  WritArea42: Longint=0;
  WritArea43: Longint=0;
  WritArea44: Longint=0;
  WritArea45: Longint=0;
  InfoArea3: Word=0;
  InfoArea4: string[7] = '';
  ClosArea72: Byte=0;
  ImpoArea: Byte=0;
  LogCArea: word = 0;
  LogCArea2: Byte=0;
  CostArea8: Byte=0;
  ImpoArea2: Byte=0;
  ImpoArea3: Byte=0;
  ClosArea73: Byte=0;
  InitArea: Byte=0;
  ImpoArea4: Byte=0;
  ImpoArea5: word = 0;
  ImpoArea6: string[246] = '';
  DownArea23: Byte=0;
  ClosArea74: string[7] = '';
  ClosArea75: string[246] = '';
  ConnArea14: Byte=0;
  ConnArea15: Byte=0;
  FidoArea4: Byte=0;
  FileArea50: Byte=0;
  SendArea: Word=65535;
  FileArea51: Byte=0;
  ConnArea16: Byte=0;
  FileArea52: Byte=0;
  WritArea46: Byte=0;
  WritArea47: word = 0;
  ModeArea8: Longint=0;
  ConnArea17: Longint=0;
  ObjeArea5: Byte=0;
  ModeArea9: Byte=0;
  ModeArea10: Byte=0;
  ModeArea11: Byte=0;
  WritArea48: Word=0;
  WritArea49: Word=0;
  ObjeArea6: Byte=0;
  WritArea50: Byte=0;
  WritArea51: Byte=0;
  WritArea52: Byte=0;
  WritArea53: word = 0;
  PbFiArea2: TStr8='';
  WritArea54: Byte=1;
  KeysArea23: TStr9='';
  InfoArea5: TStr13='';
  ClosArea76: Word=0;
  WritArea55: Byte=0;
  WritArea56: Byte=0;
  WritArea57: Byte=0;
  PhonArea28: Byte=0;
  DownArea24: Byte=0;
  DownArea25: Byte=0;
  WritArea58: Byte=0;
  DownArea26: Byte=0;
  WritArea59: Byte=0;
  DownArea27: Byte=0;
  WritArea60: Byte=0;
  WritArea61: Byte=0;
  DownArea28: Byte=0;
  KeysArea24: Byte=0;
  WritArea62: Byte=0;
  DownArea29: Byte=0;
  WritArea63: TStr133='';
  WritArea64: TStr133='';
  WritArea65: TStr5='';
  WritArea66: TStr4='';
  DownArea30: Byte=0;
  DownArea31: Byte=0;
  ConnArea18: Byte=0;
  WritArea67: Byte=0;
  WritArea68: Byte=0;
  ConnArea19: Byte=0;
  WritArea69: Byte=0;
  WritArea70: Byte=0;
  WritArea71: Byte=0;
  WritArea72: Byte=0;
  WritArea73: Byte=0;
  WritArea74: Byte=0;
  { PC scan codes for A through Z. }
  LetterScans: array[0..26] of TSetting = (
    0, 30, 48, 46, 32, 18, 33, 34, 35, 23, 36, 37,
    38, 50, 49, 24, 25, 16, 19, 31, 20, 22, 47, 17,
    45, 21, 44);
  WritArea75: Longint=0;
  SetuArea10: longint = 0;
  BaudRates: array[0..15] of longint = (
    0, 110, 150, 244, 300, 600, 1200, 1800,
    2000, 2400, 3600, 4800, 7200, 9600, 19200, 38400);
  HighBaudRates: array[0..1] of longint = (57600, 76800);
  ConnectRates: array[0..8] of longint = (115200, 0, 300, 1200, 2400, 4800, 7200, 9600, 12000);
  ConnectRatesEnd: array[0..2] of TSetting = (64, 56, 0);
  ModemExtRates: byte = 0;
  FastConnectRates: array[0..12] of longint = (
    16800, 19200, 21600, 24000, 26400, 28800, 31200, 33600,
    38400, 57600, 64000, 76800, 115200);
  FaxRates: array[0..6] of longint = (128000, 2400, 4800, 7200, 9600, 12000, 14400);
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
  WritArea77: longint = 268435575;
  ParityOptions: byte = $80;
  ParityNames: array[0..4] of string[5] = ('None', 'Odd', 'Even', 'Mark', 'Space');
  AsynArea57: Byte=17;
  AsynArea58: Byte=19;
  UartDefaults: array[0..10] of TSetting = (2, 0, 8, 1, 119, 0, 0, 8, 30, 8, 0);
  ApfHeader: array[1..6] of char = 'APF10'#26;
  FileArea53: TStr3='APF';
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
  PortLimits: array[0..2] of word = ($076C, $FFFF, $0000);
  { DOS case conversion for characters 128 through 165. }
  DosUpper: array[1..38] of char = 'ÄöEAéAèÄEEEIIIéèêííOôOUUYôöùúùûüAIOU••';
  DosLower: array[1..38] of char = 'áÅÇÉÑÖÜáàâäãåçÑÜÇëëìîïñóòîÅõúõûü†°¢£§§';
  CaseFlags: array[0..31] of TBitMask = (
    $01, $00, $00, $00, $00, $00, $00, $04, $00, $00, $00, $10,
    $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00,
    $00, $00, $00, $00, $00, $00, $00, $00);
  DiskArea: word = 0;
  OpCrArea2: Byte=0;
  OpCrArea3: Byte=1;
  OpCrArea4: word = 1;
  OpCrArea5: Byte=255;
  OpCrArea6: Byte=0;
  OpCrArea7: Byte=32;
  OpCrArea8: Byte=39;
  OpCrArea9: Byte=0;
  OpCrArea10: Word=47104;
  PartArea: Word=45056;
  BiosSeg: Word=64;                                               { BIOS data area }
  VideoPageFlags: array[0..2] of TBitMask = ($00, $F0, $00);
  DiskArea2: Word=0;
  CnstArea5: word = 0;
  CnstArea6: word = 0;
  CnstArea7: word = 0;
  DiskArea3: word = 0;
  CnstArea8: word = 0;
  CnstArea9: word = 0;
  CnstArea10: word = 0;
var
  SwapBytes: TByteArray2;                                         { Swap area size }
  SwapSizeHi: TByteArray2;
  SwapToEms: Byte;                                                { Use expanded memory }
  SwapToDisk: Byte;                                               { Use a temporary file }
  ExecArea21: TByteArray2;
  ExecArea22: Word;
  ExecArea23: Word;
  ExecArea24: Word;
  ExecArea25: TByteArray1;
  ExecArea26: TByteArray80;
  ExecArea27: TByteArray5;
  SetuArea11: Pointer;
  StarArea7: TByteArray2;
  ErroArea9: TByteArray43;
  ObjeArea7: TByteArray1;
  ObjeArea8: TByteArray212;
  ObjeArea9: TByteArray30;
  ObjeArea10: TByteArray913;
  ObjeArea11: TByteArray1;
  ObjeArea12: TByteArray644;
  ErrTArea: TByteArray2;
  ErrTArea2: Pointer;
  ErrTArea3: Longint;
  ErrTArea4: TByteArray2;
  ErrTArea5: Word;
  ErrTArea6: Longint;
  ErrTArea7: TByteArray5;
  ErrTArea8: Byte;
  ErrTArea9: TByteArray4;
  ErrTArea10: Byte;
  ErrTArea11: Byte;
  ErrTArea12: Word;
  FileArea54: Longint;
  FileArea55: Byte;
  FileArea56: Byte;
  FileArea57: Longint;
  FileArea58: Longint;
  FileArea59: Longint;
  FileArea60: TStr12;
  FileArea61: Byte;
  FileArea62: TByteArray2;
  FileArea63: TStr13;
  ClosArea78: Pointer;
  ClosArea79: Pointer;
  ClosArea80: TByteArray2;
  PartArea2: Word;
  PartArea3: Byte;
  PartArea4: Word;
  PartArea5: Word;
  PartArea6: Word;
  PartArea7: Byte;
  PartArea8: Byte;
  PartArea9: Byte;
  PartArea10: TByteArray1;
  PartArea11: Byte;
  PartArea12: TByteArray16;
  PartArea13: TByteArray2;
  PartArea14: Byte;
  PartArea15: Byte;
  ReceArea: TByteArray2;
  ClosArea81: Word;
  ClosArea82: Word;
  FaxArea23: Word;
  FaxArea24: Word;
  FaxArea25: Word;
  TimeArea4: Word;
  SessArea2: Pointer;
  SessArea3: TStr60;
  SessArea4: TStr60;
  SessArea5: TStr60;
  SessArea6: TStr60;
  SessArea7: TStr8;
  SessArea8: TStr61;
  SessArea9: TStr20;
  ClosArea83: Pointer;
  ClosArea84: Byte;
  ClosArea85: Byte;
  ClosArea86: Byte;
  ClosArea87: TByteArray9;
  ConnArea20: Word;
  WritArea79: TCallBack7;
  UartArea2: Byte;
  UartArea3: Byte;
  UartArea4: Byte;
  UartArea5: Byte;
  UartArea6: Byte;
  UartArea7: Byte;
  UartArea8: TByteArray1;
  UartArea9: TByteArray9;
  UartArea10: Word;
  UartArea11: Word;
  FossArea4: Byte;
  FossArea5: Byte;
  FossArea6: Word;
  FossArea7: Word;
  FossArea8: TByteArray6;
  FossArea9: TByteArray4;
  FossArea10: Word;
  FossArea11: Word;
  Int1Area: Byte;
  Int1Area2: TByteArray5;
  Int1Area3: TByteArray13;
  EmulArea29: TByteArray1;
  EmulArea30: Byte;
  EmulArea31: Byte;
  EmulArea32: Byte;
  EmulArea33: Byte;
  EmulArea34: Byte;
  EmulArea35: Byte;
  EmulArea36: TByteArray2;
  EmulArea37: Byte;
  EmulArea38: TByteArray167;
  EmulArea39: TByteArray28;
  EmulArea40: Byte;
  EmulArea41: Byte;
  EmulArea42: Byte;
  EmulArea43: Byte;
  EmulArea44: Byte;
  EmulArea45: Byte;
  EmulArea46: Byte;
  EmulArea47: Byte;
  EmulArea48: Byte;
  EmulArea49: Byte;
  EmulArea50: Byte;
  EmulArea51: Byte;
  EmulArea52: Byte;
  EmulArea53: Byte;
  EmulArea54: Byte;
  EmulArea55: Byte;
  EmulArea56: TByteArray2;
  EmulArea57: Byte;
  EmulArea58: TByteArray2;
  EmulArea59: Byte;
  EmulArea60: Boolean;
  EmulArea61: Byte;
  EmulArea62: Byte;
  EmulArea63: Byte;
  EmulArea64: Byte;
  EmulArea65: Byte;
  EmulArea66: TByteArray2;
  EmulArea67: Byte;
  EmulArea68: Byte;
  EmulArea69: TByteArray2;
  CpuPArea2: TStr9;
  CpuPArea3: Byte;
  CpuPArea4: Boolean;
  CpuPArea5: Boolean;
  CpuPArea6: Byte;
  CpuPArea7: Boolean;
  CpuPArea8: Byte;
  CpuPArea9: TByteArray2;
  PbSeArea7: Word;
  CpuPArea10: Byte;
  CpuPArea11: TStr4;
  CpuPArea12: Byte;
  PbSeArea8: Byte;
  CpuPArea13: Byte;
  PbSeArea9: Byte;
  CpuPArea14: Byte;
  PbSeArea10: Byte;
  CpuPArea15: Byte;
  PbSeArea11: TByteArray3;
  CpuPArea16: Boolean;
  CpuPArea17: Boolean;
  CpuPArea18: Boolean;
  PbSeArea12: Byte;
  PbSeArea13: TByteArray4;
  CpuPArea19: TByteArray4;
  CpuPArea20: TByteArray4;
  CpuPArea21: TByteArray4;
  CpuPArea22: Byte;
  CpuPArea23: Byte;
  CpuPArea24: Byte;
  CpuPArea25: TByteArray2;
  CpuPArea26: Byte;
  CpuPArea27: TByteArray16;
  HypeArea: TByteArray2;
  DownArea35: TByteArray1;
  ClosArea88: TByteArray3;
  DownArea36: Longint;
  DownArea37: Longint;
  ClosArea89: Byte;
  ClosArea90: Byte;
  ClosArea91: TByteArray1;
  ClosArea92: TByteArray1458;
  ClosArea93: TByteArray17;
  PhonArea29: TByteArray114;
  ClosArea94: TByteArray1;
  ClosArea95: TByteArray13;
  PhonArea30: TByteArray98;
  ClosArea96: TByteArray14;
  PhonArea31: TByteArray114;
  FileArea64: TByteArray8;
  FileArea65: TByteArray8;
  FileArea66: Byte;
  FileArea67: Byte;
  FileArea68: Byte;
  FileArea69: Byte;
  AsynArea62: Longint;
  AsynArea63: Pointer;
  AsynArea64: Pointer;
  AsynArea65: Pointer;
  AsynArea66: Pointer;
  AsynArea67: Pointer;
  AsynArea68: Pointer;
  AsynArea69: Pointer;
  AsynArea70: TByteArray3;
  AsynArea71: TByteArray9;
  AsynArea72: Integer;
  AsynArea73: Longint;
  AsynArea74: Pointer;
  DosUArea30: Pointer;
  AsynArea75: TByteArray2;
  AsynArea76: Pointer;
  AsynArea77: Pointer;
  SounArea9: Pointer;
  SounArea10: TByteArray2;
  SounArea11: TByteArray2;
  SounArea12: Byte;
  SounArea13: Byte;
  SounArea14: TByteArray480;
  SounArea15: Byte;
  SounArea16: Byte;
  EmulArea70: Pointer;
  EmulArea71: TCallBack46;
  PhonArea32: Pointer;
  WritArea80: Pointer;
  EmulArea72: TCallBack40;
  WritArea81: Pointer;
  EmulArea73: TCallBack42;
  WritArea82: Pointer;
  WritArea83: TByteArray1;
  ModeArea15: TByteArray3;
  WritArea84: Pointer;
  WritArea85: Pointer;
  DosUArea31: Pointer;
  EmulArea74: TCallBack45;
  DosUArea32: TByteArray2;
  SetuArea12: Pointer;
  SetuArea13: TByteArray3;
  ModeArea16: TByteArray1;
  ModeArea17: Byte;
  ModeArea18: Byte;
  ModeArea19: Byte;
  ModeArea20: Byte;
  ProtArea4: Byte;
  ProtArea5: Byte;
  ModeArea21: Byte;
  ModeArea22: Byte;
  ProtArea6: Byte;
  ModeArea23: Byte;
  CfgArea3: Byte;
  ModeArea24: Byte;
  KeybArea: Byte;
  ScrArea26: Byte;
  ProtArea7: Byte;
  ScrArea27: Byte;
  ModeArea25: Byte;
  KeybArea2: TByteArray3;
  SetuArea14: TByteArray5;
  ModeArea26: TByteArray1;
  CostArea9: Byte;
  ModeArea27: Byte;
  CostArea10: Byte;
  ModeArea28: Byte;
  ModeArea29: Byte;
  ModeArea30: Byte;
  ModeArea31: Byte;
  HostArea13: Byte;
  ModeArea32: Byte;
  ModeArea33: Byte;
  HostArea14: Byte;
  CfgArea4: Byte;
  ModeArea34: Byte;
  ModeArea35: Byte;
  ModeArea36: Byte;
  ModeArea37: TByteArray2;
  ModeArea38: TByteArray9;
  LineArea: TStr80;
  LineArea2: TStr80;
  LineArea3: TStr80;
  LineArea4: TStr80;
  LineArea5: TStr80;
  LineArea6: TStr80;
  LineArea7: TStr80;
  LineArea8: TStr80;
  LineArea9: TStr80;
  LineArea10: TStr80;
  LineArea11: TStr80;
  LineArea12: TStr80;
  LineArea13: TStr80;
  LineArea14: TStr80;
  LineArea15: TStr80;
  LineArea16: TStr80;
  LineArea17: TStr80;
  LineArea18: TStr80;
  LineArea19: TStr80;
  LineArea20: TStr80;
  LineArea21: TStr80;
  LineArea22: TByteArray262;
  DialArea9: TByteArray61;
  ModeArea39: TByteArray2;
  ModeArea40: Word;
  ModeArea41: Word;
  SetuArea15: Longint;
  ModeArea42: Longint;
  ModeArea43: Longint;
  EntrArea8: Longint;
  EntrArea9: TByteArray38;
  ClosArea97: Longint;
  ClosArea98: TByteArray8;
  DosUArea33: TByteArray2660;
  ScrArea28: TByteArray666;
  DosUArea34: TCallBack24;
  ScrArea29: Pointer;
  DosUArea35: Pointer;
  TimeArea5: Byte;
  TimeArea6: Byte;
  TimeArea7: Word;
  TimeArea8: Byte;
  TimeArea9: Byte;
  TimeArea10: Byte;
  TimeArea11: TByteArray5;
  TimeArea12: TByteArray4;
  TimeArea13: TByteArray4;
  ColoArea28: Byte;
  PhonArea33: Byte;
  DosUArea36: TByteArray1;
  ColoArea29: TByteArray1;
  DosUArea37: TByteArray1;
  ColoArea30: TByteArray1;
  WritArea86: TByteArray1;
  WritArea87: TByteArray1;
  WritArea88: TByteArray1;
  ColoArea31: TByteArray1;
  ColoArea32: TByteArray1;
  WritArea89: TByteArray2;
  WritArea90: Word;
  ColoArea33: TByteArray1;
  ColoArea34: TByteArray1;
  DosUArea38: TByteArray1;
  ColoArea35: TByteArray1412;
  MousArea8: Byte;
  MousArea9: Byte;
  MousArea10: TByteArray2;
  MousArea11: Byte;
  MousArea12: Byte;
  MousArea13: Byte;
  MousArea14: Byte;
  SetuArea16: Byte;
  EntrArea10: Byte;
  MousArea15: Longint;
  MousArea16: TByteArray2;
  DosUArea39: TByteArray36;
  DosUArea40: TByteArray36;
  StarArea8: TStr7;
  StarArea9: TStr51;
  StarArea10: TStr51;
  StarArea11: TStr51;
  StarArea12: TStr51;
  StarArea13: TStr9;
  StarArea14: TStr9;
  InfoArea6: TStr1;
  DosUArea41: TStr9;
  KeysArea25: TByteArray6;
  CostArea11: TByteArray2;
  CostArea12: TStr69;
  CostArea13: TStr69;
  CostArea14: TStr69;
  PbFiArea3: Byte;
  PbFiArea4: Longint;
  PbFiArea5: TStr5;
  WritArea91: TStr26;
  PbFiArea6: TByteArray3;
  WritArea92: TByteArray1;
  LogCArea3: Word;
  PbFiArea7: TByteArray41;
  WritArea93: Longint;
  WritArea94: Longint;
  EntrArea11: Word;
  EntrArea12: Shortint;
  EntrArea13: Byte;
  WritArea95: Word;
  WritArea96: TByteArray3;
  PbFiArea8: TByteArray8;
  PbFiArea9: Pointer;
  PbFiArea10: Pointer;
  PbFiArea11: Pointer;
  PbFiArea12: Pointer;
  PbFiArea13: Pointer;
  PbFiArea14: Pointer;
  PbFiArea15: Pointer;
  PbFiArea16: Pointer;
  PbFiArea17: TByteArray8;
  PbFiArea18: TByteArray1956;
  KeysArea26: Longint;
  PhonArea34: Byte;
  CostArea15: Byte;
  KeysArea27: TByteArray3;
  CostArea16: TByteArray1;
  PbSeArea14: TStr3;
  PbSeArea15: TStr5;
  KeysArea28: Word;
  PhonArea35: Word;
  KeysArea29: Word;
  CostArea17: TByteArray136;
  CostArea18: TStr46;
  CostArea19: TStr16;
  InfoArea7: Byte;
  InfoArea8: Byte;
  ScrArea30: Byte;
  WritArea97: Byte;
  InfoArea9: Byte;
  CostArea20: Byte;
  InfoArea10: Byte;
  HostArea15: Byte;
  CostArea21: Byte;
  CostArea22: Byte;
  ModeArea44: Byte;
  SetuArea17: Byte;
  CostArea23: Byte;
  InfoArea11: Byte;
  InfoArea12: Byte;
  InfoArea13: Byte;
  InfoArea14: Byte;
  InfoArea15: Byte;
  InfoArea16: Byte;
  InfoArea17: Byte;
  HostArea16: Byte;
  HostArea17: Byte;
  HostArea18: Byte;
  HostArea19: Byte;
  HostArea20: Byte;
  HostArea21: Byte;
  WritArea98: Word;
  HostArea22: Byte;
  ScrArea31: TStr7;
  ScrArea32: TByteArray18;
  HostArea23: Byte;
  HostArea24: Byte;
  HostArea25: Byte;
  PbSeArea16: TStr20;
  PbSeArea17: TStr20;
  PbSeArea18: TStr20;
  PbSeArea19: TByteArray19;
  DialArea10: TByteArray2;
  DialArea11: Word;
  DialArea12: Word;
  DialArea13: Word;
  DialArea14: Word;
  PbSeArea20: TByteArray5;
  CfgArea5: TByteArray1;
  ModeArea45: TByteArray1;
  ModeArea46: TByteArray1;
  DialArea15: Word;
  DialArea16: Word;
  DialArea17: Word;
  DialArea18: Word;
  DialArea19: Word;
  DialArea20: Word;
  DialArea21: Word;
  DialArea22: Word;
  EntrArea14: Byte;
  HostArea26: Byte;
  HostArea27: Byte;
  HostArea28: Byte;
  PbSeArea21: TByteArray5;
  ModeArea47: TByteArray1;
  ModeArea48: TByteArray1;
  ModeArea49: TByteArray2;
  PbSeArea22: Word;
  PbSeArea23: Byte;
  PbSeArea24: Byte;
  PbSeArea25: TByteArray1;
  FileArea70: TByteArray3;
  FileArea71: TByteArray1;
  FileArea72: TByteArray2;
  DialArea23: TByteArray2;
  MainArea7: TByteArray1;
  EntrArea15: TByteArray48;
  ObjeArea13: Byte;
  ObjeArea14: TByteArray3;
  ObjeArea15: TByteArray2;
  ObjeArea16: TByteArray11;
  ObjeArea17: TByteArray169;
  PbSeArea26: Byte;
  PbSeArea27: Byte;
  PbSeArea28: TStr20;
  PbSeArea29: TByteArray8;
  PbSeArea30: TByteArray25;
  PbSeArea31: Byte;
  PbSeArea32: Byte;
  PbSeArea33: TStr20;
  PbSeArea34: Longint;
  PbSeArea35: TByteArray4;
  PbSeArea36: TByteArray5;
  PbSeArea37: TByteArray20;
  PbSeArea38: Byte;
  PbSeArea39: Byte;
  PbSeArea40: TStr20;
  PbSeArea41: TByteArray8;
  PbSeArea42: TByteArray5;
  PbSeArea43: TByteArray21;
  PbSeArea44: Byte;
  PbSeArea45: TStr20;
  PbSeArea46: TByteArray5;
  PbSeArea47: Byte;
  PbSeArea48: TByteArray28;
  PbSeArea49: Byte;
  PbSeArea50: TStr20;
  PbSeArea51: TByteArray89;
  SetuArea18: Byte;
  SwapMode: Byte;                                                 { Shell swap selection }
  EntrArea16: Word;
  MainArea8: TByteArray1;
  WritArea99: TByteArray1;
  SetuArea19: Byte;
  SetuArea20: Byte;
  SetuArea21: TStr1;
  DownArea38: TByteArray19;
  WritArea100: Longint;
  ClosArea99: Byte;
  SetuArea22: Byte;
  WritArea101: Byte;
  PbSeArea52: Byte;
  SetuArea23: Word;
  WritArea102: Word;
  SetuArea24: Word;
  SetuArea25: Word;
  DialArea24: Byte;
  PbSeArea53: Word;
  DialArea25: TByteArray1;
  SetuArea26: Byte;
  WritArea103: TByteArray1;
  SetuArea27: Byte;
  ScrArea33: TByteArray1;
  SetuArea28: Byte;
  PbSeArea54: TByteArray1;
  SetuArea29: Byte;
  WritArea104: Byte;
  ScrArea34: Longint;
  PbSeArea55: Longint;
  MainArea9: Byte;
  InfoArea18: Byte;
  SetuArea30: Byte;
  SetuArea31: Byte;
  SetuArea32: Byte;
  SetuArea33: Byte;
  PbSeArea56: TStr4;
  PbSeArea57: TStr60;
  PbSeArea58: TStr4;
  PbSeArea59: TStr60;
  PbSeArea60: TStr4;
  PbSeArea61: TStr60;
  PbSeArea62: TStr4;
  PbSeArea63: TStr60;
  PbSeArea64: TStr4;
  PbSeArea65: TStr60;
  PbSeArea66: TStr4;
  PbSeArea67: TStr60;
  PbSeArea68: TStr4;
  PbSeArea69: TStr60;
  PbSeArea70: TStr4;
  PbSeArea71: TStr60;
  PbSeArea72: TStr4;
  PbSeArea73: TStr60;
  PbSeArea74: TStr4;
  PbSeArea75: TStr65;
  PbSeArea76: TStr65;
  PbSeArea77: TByteArray58;
  ModeArea50: TByteArray3;
  SetuArea34: Byte;
  SetuArea35: Byte;
  SetuArea36: Byte;
  FileArea73: Byte;
  WritArea105: Byte;
  SetuArea37: Byte;
  SetuArea38: Byte;
  SetuArea39: Byte;
  SetuArea40: Byte;
  SetuArea41: Byte;
  PhonArea36: Byte;
  SetuArea42: Byte;
  SetuArea43: Byte;
  SetuArea44: Byte;
  SetuArea45: Byte;
  SetuArea46: Byte;
  ConnArea22: Byte;
  SetuArea47: Byte;
  SetuArea48: Byte;
  ConnArea23: Byte;
  SetuArea49: Byte;
  DownArea39: Byte;
  SetuArea50: Byte;
  SetuArea51: Byte;
  PhonArea37: Byte;
  SetuArea52: Byte;
  SetuArea53: Byte;
  SetuArea54: Byte;
  SetuArea55: Byte;
  MainArea10: Byte;
  SetuArea56: Byte;
  SetuArea57: Byte;
  SetuArea58: Byte;
  SetuArea59: Byte;
  SetuArea60: Byte;
  WritArea106: Byte;
  SetuArea61: Byte;
  SetuArea62: Byte;
  PbSeArea78: Byte;
  SetuArea63: Byte;
  SetuArea64: Byte;
  SetuArea65: Byte;
  SetuArea66: Byte;
  SetuArea67: Byte;
  SetuArea68: Byte;
  SetuArea69: Byte;
  SetuArea70: Byte;
  SetuArea71: Byte;
  SetuArea72: Byte;
  SetuArea73: Byte;
  SetuArea74: Byte;
  ClosArea100: Byte;
  SetuArea75: Byte;
  SetuArea76: Byte;
  MainArea11: Byte;
  ClosArea101: Byte;
  PbSeArea79: Byte;
  SetuArea77: Byte;
  WritArea107: Byte;
  SetuArea78: Byte;
  SetuArea79: Byte;
  PbSeArea80: TStr12;
  ImpoArea7: TByteArray1;
  ImpoArea8: TByteArray63;
  PbSeArea81: TStr63;
  PbSeArea82: TStr63;
  PbSeArea83: TStr63;
  PbSeArea84: TStr50;
  PbSeArea85: TStr12;
  PbSeArea86: TByteArray287;
  ModeArea51: TByteArray16;
  ModeArea52: TByteArray4;
  ModeArea53: Byte;
  ConnArea24: TStr30;
  PbSeArea87: TStr15;
  ImpoArea9: TByteArray1;
  ImpoArea10: TByteArray35;
  PbSeArea88: TStr15;
  PbSeArea89: TStr35;
  PbSeArea90: TStr15;
  PbSeArea91: TStr35;
  PbSeArea92: TStr51;
  PbSeArea93: TStr51;
  PbSeArea94: TStr51;
  PbSeArea95: TStr51;
  PbSeArea96: TStr51;
  PbSeArea97: TStr15;
  PbSeArea98: TStr35;
  PbSeArea99: TStr15;
  PbSeArea100: TByteArray20;
  ModeArea54: TByteArray16;
  ModeArea55: TStr35;
  PbSeArea101: TStr15;
  ModeArea56: TStr35;
  PbSeArea102: TStr15;
  PbSeArea103: TStr35;
  PbSeArea104: TByteArray52;
  ModeArea57: TStr9;
  FidoArea5: TByteArray21;
  PbSeArea105: TStr20;
  PbSeArea106: TByteArray6;
  ProtArea8: TByteArray15;
  PbSeArea107: TByteArray6;
  ProtArea9: TByteArray15;
  PbSeArea108: TStr20;
  PbSeArea109: TByteArray5;
  ProtArea10: TByteArray16;
  PbSeArea110: TStr20;
  ModeArea58: Byte;
  ModeArea59: TStr12;
  ProtArea11: TByteArray1;
  ProtArea12: TByteArray1;
  PbSeArea111: TByteArray1;
  PbSeArea112: TByteArray1;
  DialArea26: TByteArray1;
  ModeArea60: TByteArray1;
  ProtArea13: TByteArray12;
  ModeArea61: TStr20;
  ModeArea62: TStr20;
  ConnArea25: TStr6;
  ProtArea14: TByteArray24;
  ConnArea26: Word;
  ClosArea102: Word;
  ConnArea27: Word;
  ModeArea63: TStr8;
  DownArea40: TByteArray12;
  ScrArea35: Byte;
  ModeArea64: TStr8;
  DownArea41: TByteArray1;
  ProtArea15: TByteArray6;
  ModeArea65: TStr15;
  ModeArea66: Byte;
  ModeArea67: Byte;
  FidoArea6: TStr46;
  PbSeArea113: TStr46;
  PbSeArea114: TStr222;
  SetuArea80: TByteArray13;
  SetuArea81: TByteArray46;
  SetuArea82: Byte;
  PbSeArea115: TStr12;
  PbSeArea116: TStr46;
  PbSeArea117: TStr12;
  PbSeArea118: TByteArray527;
  PbSeArea119: TStr59;
  PbSeArea120: TStr59;
  PbSeArea121: TStr59;
  PbSeArea122: TStr59;
  PbSeArea123: TStr59;
  PbSeArea124: TStr119;
  PbSeArea125: TStr59;
  PbSeArea126: TStr59;
  SetuArea83: Byte;
  ClosArea103: Byte;
  ClosArea104: TByteArray45;
  SeleArea2: TStr46;
  PbFiArea19: TStr46;
  PbSeArea127: TStr46;
  DialArea27: TStr46;
  DownArea42: TStr46;
  SetuArea84: TStr46;
  SetuArea85: TStr46;
  SetuArea86: TStr46;
  KeysArea30: Byte;
  KeysArea31: Byte;
  KeysArea32: TByteArray45;
  WritArea108: TStr46;
  SetuArea87: Byte;
  SetuArea88: Byte;
  SetuArea89: TByteArray45;
  SetuArea90: TStr46;
  SetuArea91: TStr46;
  SetuArea92: TStr46;
  SetuArea93: TStr12;
  PbSeArea128: TStr7;
  FileArea74: TByteArray13;
  SetuArea94: TStr12;
  SetuArea95: TStr12;
  SetuArea96: TStr12;
  SetuArea97: TStr12;
  SetuArea98: TStr8;
  SetuArea99: TStr8;
  SetuArea100: TStr29;
  SetuArea101: TStr29;
  ClosArea105: TStr46;
  ClosArea106: TStr20;
  ScrArea36: TStr60;
  DownArea43: TStr60;
  ProtArea16: Byte;
  ProtArea17: Byte;
  ProtArea18: Byte;
  ProtArea19: Byte;
  ProtArea20: Byte;
  ProtArea21: Byte;
  ProtArea22: Byte;
  ProtArea23: Byte;
  ProtArea24: Byte;
  ProtArea25: Byte;
  ProtArea26: Byte;
  ProtArea27: Byte;
  ProtArea28: Byte;
  ProtArea29: Byte;
  ProtArea30: Byte;
  ProtArea31: Byte;
  DownArea44: TStr10;
  ProtArea32: Byte;
  ProtArea33: Byte;
  ProtArea34: Byte;
  ProtArea35: Byte;
  DownArea45: Byte;
  PbSeArea129: Byte;
  DownArea46: Byte;
  PbSeArea130: TByteArray2;
  PbSeArea131: TByteArray2;
  PbSeArea132: TByteArray2;
  PbSeArea133: TByteArray2;
  PbSeArea134: TByteArray2;
  PbSeArea135: TByteArray2;
  PbSeArea136: TByteArray2;
  PbSeArea137: TByteArray2;
  PbSeArea138: Byte;
  PbSeArea139: TStr20;
  PbSeArea140: TStr40;
  PbSeArea141: TStr55;
  PbSeArea142: Byte;
  PbSeArea143: TStr60;
  PbSeArea144: TStr61;
  PbSeArea145: TStr20;
  PbSeArea146: TStr20;
  PbSeArea147: TStr40;
  PbSeArea148: TStr55;
  PbSeArea149: Byte;
  PbSeArea150: TStr60;
  PbSeArea151: TStr61;
  PbSeArea152: TStr20;
  PbSeArea153: TStr20;
  PbSeArea154: TStr40;
  PbSeArea155: TStr55;
  PbSeArea156: Byte;
  PbSeArea157: TStr60;
  PbSeArea158: TStr61;
  PbSeArea159: TStr20;
  PbSeArea160: TStr20;
  PbSeArea161: TStr40;
  PbSeArea162: TStr55;
  PbSeArea163: Byte;
  PbSeArea164: TStr60;
  PbSeArea165: TStr61;
  PbSeArea166: TStr20;
  PbSeArea167: TStr20;
  PbSeArea168: TStr40;
  PbSeArea169: TStr55;
  PbSeArea170: Byte;
  PbSeArea171: TStr60;
  PbSeArea172: TStr82;
  PbSeArea173: TStr20;
  PbSeArea174: TStr40;
  PbSeArea175: TStr55;
  PbSeArea176: Byte;
  PbSeArea177: TStr60;
  PbSeArea178: TStr61;
  PbSeArea179: TStr20;
  PbSeArea180: TStr20;
  PbSeArea181: TStr40;
  PbSeArea182: TStr55;
  PbSeArea183: Byte;
  PbSeArea184: TStr60;
  PbSeArea185: TStr61;
  PbSeArea186: TStr20;
  PbSeArea187: TStr20;
  PbSeArea188: TStr40;
  PbSeArea189: TStr55;
  PbSeArea190: Byte;
  PbSeArea191: TStr60;
  PbSeArea192: TStr82;
  PbSeArea193: TStr20;
  PbSeArea194: TStr40;
  PbSeArea195: TStr55;
  PbSeArea196: Byte;
  PbSeArea197: TStr60;
  PbSeArea198: TStr61;
  PbSeArea199: TStr20;
  PbSeArea200: TStr20;
  PbSeArea201: TStr40;
  PbSeArea202: TStr55;
  PbSeArea203: Byte;
  PbSeArea204: TStr60;
  PbSeArea205: TStr82;
  PbSeArea206: TStr20;
  PbSeArea207: TStr40;
  PbSeArea208: TStr55;
  PbSeArea209: Byte;
  PbSeArea210: TStr60;
  PbSeArea211: TStr82;
  PbSeArea212: TStr20;
  PbSeArea213: TStr40;
  PbSeArea214: TStr52;
  PbSeArea215: Byte;
  PbSeArea216: TByteArray2;
  PbSeArea217: Byte;
  PbSeArea218: TStr60;
  PbSeArea219: TByteArray47;
  CostArea24: TByteArray1;
  ModeArea68: TByteArray1;
  ModeArea69: TByteArray11;
  DownArea47: TByteArray2;
  PbSeArea220: TByteArray7;
  DownArea48: TByteArray1;
  PbSeArea221: TByteArray1;
  DialArea28: TByteArray5;
  KeysArea33: TByteArray2;
  WritArea109: TByteArray5;
  ProtArea36: Byte;
  ProtArea37: Byte;
  ModeArea70: Byte;
  PbSeArea222: TByteArray39;
  PbSeArea223: TByteArray23;
  PbSeArea224: TByteArray8;
  PbSeArea225: TByteArray8;
  PbSeArea226: TByteArray234;
  PbSeArea227: Byte;
  PbSeArea228: TByteArray12;
  PbSeArea229: TStr8;
  PbSeArea230: Byte;
  PbSeArea231: TByteArray2;
  PbSeArea232: Byte;
  PbSeArea233: TByteArray4;
  PbSeArea234: TByteArray9;
  PbSeArea235: Byte;
  PbSeArea236: Byte;
  PbSeArea237: TStr10;
  PbSeArea238: TStr8;
  PbSeArea239: Byte;
  PbSeArea240: TByteArray2;
  PbSeArea241: Byte;
  PbSeArea242: TByteArray11;
  PbSeArea243: TByteArray2;
  PbSeArea244: Byte;
  PbSeArea245: Byte;
  PbSeArea246: TStr10;
  PbSeArea247: TStr8;
  PbSeArea248: Byte;
  PbSeArea249: TByteArray2;
  PbSeArea250: Byte;
  PbSeArea251: TByteArray10;
  PbSeArea252: Byte;
  PbSeArea253: TByteArray2;
  PbSeArea254: Byte;
  PbSeArea255: Byte;
  PbSeArea256: TStr10;
  PbSeArea257: TStr8;
  PbSeArea258: Byte;
  PbSeArea259: TByteArray2;
  PbSeArea260: Byte;
  PbSeArea261: TByteArray8;
  PbSeArea262: TByteArray3;
  PbSeArea263: TByteArray2;
  PbSeArea264: Byte;
  PbSeArea265: Byte;
  PbSeArea266: TStr10;
  PbSeArea267: TStr8;
  PbSeArea268: Byte;
  PbSeArea269: TByteArray2;
  PbSeArea270: Byte;
  PbSeArea271: TByteArray8;
  PbSeArea272: TByteArray2;
  PbSeArea273: Byte;
  PbSeArea274: TByteArray3;
  PbSeArea275: TByteArray12;
  PbSeArea276: TStr8;
  PbSeArea277: Byte;
  PbSeArea278: TByteArray2;
  PbSeArea279: Byte;
  PbSeArea280: TByteArray4;
  PbSeArea281: Byte;
  PbSeArea282: TByteArray9;
  PbSeArea283: Byte;
  PbSeArea284: TStr10;
  PbSeArea285: TStr8;
  PbSeArea286: Byte;
  PbSeArea287: TByteArray2;
  PbSeArea288: Byte;
  PbSeArea289: TByteArray11;
  PbSeArea290: TByteArray3;
  PbSeArea291: Byte;
  PbSeArea292: TStr10;
  PbSeArea293: TStr8;
  PbSeArea294: Byte;
  PbSeArea295: TByteArray2;
  PbSeArea296: Byte;
  PbSeArea297: TByteArray4;
  PbSeArea298: Byte;
  PbSeArea299: TByteArray8;
  WritArea110: Byte;
  CostArea25: Byte;
  CostArea26: TStr30;
  CommArea: TStr30;
  FileArea75: Byte;
  CostArea27: Byte;
  KeysArea34: Byte;
  KeysArea35: TByteArray45;
  CostArea28: TStr57;
  CostArea29: TStr46;
  CostArea30: TStr46;
  CostArea31: TStr24;
  FileArea76: Byte;
  CostArea32: Byte;
  FileArea77: Byte;
  FileArea78: Byte;
  CostArea33: TStr57;
  CostArea34: TStr57;
  CostArea35: Byte;
  CostArea36: TStr49;
  CostArea37: TByteArray1;
  CostArea38: Byte;
  CostArea39: Byte;
  CostArea40: Word;
  CostArea41: Word;
  CostArea42: TStr1;
  CostArea43: TByteArray207;
  PbSeArea300: TStr8;
  PbSeArea301: TStr44;
  PbSeArea302: TStr8;
  PbSeArea303: TStr44;
  PbSeArea304: TStr8;
  PbSeArea305: TByteArray6;
  DosUArea42: TByteArray39;
  CostArea44: Byte;
  CostArea45: Byte;
  PbSeArea306: TStr40;
  PbSeArea307: TStr40;
  PbSeArea308: TStr40;
  PbSeArea309: TStr40;
  PbSeArea310: TStr40;
  PbSeArea311: TStr40;
  PbSeArea312: TStr40;
  PbSeArea313: TStr40;
  PbSeArea314: TStr40;
  PbSeArea315: TStr40;
  PbSeArea316: TStr40;
  PbSeArea317: TByteArray328;
  DosUArea43: TByteArray41;
  PbSeArea318: TStr40;
  PbSeArea319: TByteArray738;
  WritArea111: TByteArray41;
  PbSeArea320: TStr40;
  PbSeArea321: TStr40;
  PbSeArea322: TStr40;
  PbSeArea323: TStr40;
  PbSeArea324: TStr40;
  PbSeArea325: TStr40;
  PbSeArea326: TStr40;
  PbSeArea327: TStr40;
  PbSeArea328: TStr40;
  PbSeArea329: TStr40;
  PbSeArea330: TStr40;
  PbSeArea331: TStr40;
  PbSeArea332: TStr40;
  PbSeArea333: TStr81;
  DosUArea44: TByteArray41;
  PbSeArea334: TStr40;
  PbSeArea335: TStr40;
  PbSeArea336: TStr40;
  PbSeArea337: TStr40;
  PbSeArea338: TStr40;
  PbSeArea339: TStr40;
  PbSeArea340: TStr40;
  PbSeArea341: TStr40;
  PbSeArea342: TStr40;
  PbSeArea343: TStr40;
  PbSeArea344: TStr40;
  PbSeArea345: TStr40;
  PbSeArea346: TStr40;
  PbSeArea347: TByteArray28;
  CostArea46: TByteArray51;
  CostArea47: TByteArray44;
  PbSeArea348: TStr6;
  CostArea48: TByteArray25;
  CostArea49: TByteArray9;
  CostArea50: TStr15;
  ModeArea71: TByteArray2;
  ImpoArea11: TByteArray2;
  ImpoArea12: TByteArray2;
  ImpoArea13: TByteArray2;
  CostArea51: TByteArray17;
  DosUArea45: Byte;
  DownArea49: Byte;
  CostArea52: Byte;
  KeysArea36: TStr30;
  CostArea53: Byte;
  CostArea54: TByteArray1;
  PbSeArea349: TByteArray1;
  CostArea55: TByteArray1;
  CostArea56: TByteArray1;
  CostArea57: TByteArray1;
  PbSeArea350: TByteArray1;
  CostArea58: TByteArray1;
  CostArea59: TByteArray1;
  DownArea50: TByteArray1;
  PbSeArea351: TStr101;
  PbSeArea352: TStr49;
  ClosArea107: Word;
  PbSeArea353: Word;
  ClosArea108: Word;
  PbSeArea354: TByteArray63;
  PbSeArea355: TStr101;
  PbSeArea356: TStr114;
  PbSeArea357: TByteArray4;
  PbSeArea358: TStr101;
  PbSeArea359: TStr114;
  PbSeArea360: TByteArray4;
  PbSeArea361: TStr101;
  PbSeArea362: TStr118;
  PbSeArea363: Byte;
  PbSeArea364: TByteArray101;
  PbSeArea365: TStr118;
  PbSeArea366: TStr101;
  PbSeArea367: TByteArray1433;
  HostArea29: TByteArray12;
  PbSeArea368: Byte;
  PbSeArea369: TStr12;
  HostArea30: TStr12;
  HostArea31: TStr5;
  CostArea60: TByteArray7;
  ClosArea109: Byte;
  ClosArea110: Byte;
  HostArea32: Byte;
  HostArea33: Byte;
  WritArea112: TStr5;
  PbSeArea370: Byte;
  WritArea113: Longint;
  WritArea114: Longint;
  HostArea34: TStr5;
  HostArea35: Longint;
  HostArea36: Longint;
  HostArea37: TByteArray3;
  CostArea61: TByteArray1;
  HostArea38: Byte;
  CostArea62: TByteArray3;
  ConnArea28: Longint;
  HostArea39: Byte;
  HostArea40: Byte;
  CostArea63: TByteArray1;
  HostArea41: Byte;
  PbSeArea371: Word;
  HostArea42: Byte;
  CostArea64: Byte;
  PbSeArea372: TStr16;
  ClosArea111: TStr26;
  ClosArea112: Byte;
  ImpoArea14: TStr8;
  PbSeArea373: Byte;
  KeysArea37: TByteArray425;
  ClosArea113: Byte;
  CostArea65: Byte;
  CostArea66: Byte;
  CostArea67: Byte;
  CostArea68: TStr45;
  ClosArea114: TStr29;
  ModeArea72: TByteArray1;
  ModeArea73: TByteArray15;
  CostArea69: TStr31;
  PbSeArea374: TStr46;
  ImpoArea15: TStr45;
  PbSeArea375: Byte;
  PbSeArea376: TStr241;
  CostArea70: TByteArray13;
  CostArea71: TByteArray26;
  CostArea72: TStr12;
  PbSeArea377: TStr38;
  PbSeArea378: TByteArray481;
  CostArea73: TStr16;
  CostArea74: TByteArray7;
  PbSeArea379: TByteArray1;
  PbSeArea380: TByteArray1;
  PbSeArea381: TStr8;
  PbSeArea382: TStr8;
  PbSeArea383: TStr8;
  PbSeArea384: TStr8;
  PbSeArea385: TStr8;
  PbSeArea386: TStr8;
  PbSeArea387: TStr8;
  PbSeArea388: TStr8;
  PbSeArea389: TStr8;
  PbSeArea390: TStr8;
  PbSeArea391: TStr8;
  PbSeArea392: TStr8;
  PbSeArea393: TStr26;
  PbSeArea394: TStr7;
  ClosArea115: Byte;
  CostArea75: Byte;
  ClosArea116: Byte;
  CostArea76: TStr46;
  CostArea77: TStr46;
  CostArea78: TStr46;
  CostArea79: TStr21;
  PbSeArea395: TByteArray1;
  PbSeArea396: TByteArray1;
  ClosArea117: TByteArray1;
  ClosArea118: TByteArray22;
  CostArea80: Byte;
  CostArea81: Byte;
  CostArea82: TByteArray281;
  ClosArea119: TStr40;
  ClosArea120: TStr40;
  ClosArea121: TStr40;
  ClosArea122: TStr30;
  LogCArea4: TStr44;
  LogCArea5: TByteArray1;
  LogCArea6: TByteArray1;
  LogCArea7: Byte;
  LogCArea8: Byte;
  LogCArea9: Byte;
  LogCArea10: Byte;
  LogCArea11: Byte;
  LogCArea12: Byte;
  LogCArea13: Byte;
  LogCArea14: Byte;
  LogCArea15: Byte;
  LogCArea16: Byte;
  LogCArea17: Byte;
  LogCArea18: Byte;
  ClosArea123: Byte;
  ClosArea124: Byte;
  ClosArea125: Byte;
  ClosArea126: Byte;
  ClosArea127: Byte;
  ClosArea128: Byte;
  ClosArea129: TByteArray59;
  ClosArea130: TByteArray1;
  SizeArea: TByteArray60;
  SizeArea2: Longint;
  ClosArea131: Word;
  ClosArea132: Byte;
  PathArea3: Byte;
  PathArea4: Byte;
  PathArea5: Byte;
  PathArea6: Longint;
  PathArea7: Byte;
  PathArea8: TStr38;
  PathArea9: Byte;
  FileArea79: TStr16;
  FileArea80: Byte;
  PathArea10: Word;
  PathArea11: TStr76;
  PathArea12: Byte;
  PathArea13: Byte;
  PathArea14: Word;
  PathArea15: TStr35;
  PathArea16: Word;
  PathArea17: Byte;
  FileArea81: Byte;
  ErroArea10: Word;
  PathArea18: Byte;
  PathArea19: Byte;
  ClosArea133: TStr12;
  ClosArea134: TStr12;
  ClosArea135: TStr12;
  ClosArea136: Word;
  ClosArea137: TStr12;
  FileArea82: Byte;
  FileArea83: TStr46;
  FileArea84: TStr46;
  PathArea20: TStr46;
  PbSeArea397: TStr12;
  FileArea85: TStr12;
  PathArea21: TStr12;
  FileArea86: TStr12;
  FileArea87: Byte;
  FileArea88: TStr8;
  FileArea89: Byte;
  FileArea90: TStr46;
  FileArea91: TStr40;
  FileArea92: Byte;
  FileArea93: Byte;
  FileArea94: Byte;
  FileArea95: Byte;
  FileArea96: TStr30;
  FileArea97: TStr25;
  ImpoArea16: TByteArray1;
  SeleArea3: TByteArray4;
  FileArea98: TStr4;
  SeleArea4: TByteArray20;
  SeleArea5: TStr20;
  PbSeArea398: Byte;
  PbSeArea399: TStr8;
  PbSeArea400: TByteArray1010;
  ZoneArea: Word;
  ZoneArea2: Word;
  ZoneArea3: Word;
  ScrArea37: TStr20;
  PbSeArea401: TByteArray513;
  PbSeArea402: Byte;
  HostArea43: Byte;
  HostArea44: Byte;
  HostArea45: TByteArray2;
  CfgArea6: Byte;
  CfgArea7: Byte;
  SetuArea102: Byte;
  SetuArea103: Byte;
  SetuArea104: Byte;
  SetuArea105: Byte;
  SetuArea106: Byte;
  SetuArea107: Byte;
  ModeArea74: Byte;
  KeysArea38: Byte;
  SetuArea108: Byte;
  SetuArea109: Byte;
  ProtArea38: Byte;
  ProtArea39: Byte;
  ProtArea40: Byte;
  ProtArea41: Byte;
  ProtArea42: Byte;
  ProtArea43: Byte;
  CostArea83: Byte;
  CostArea84: Byte;
  CostArea85: Byte;
  CostArea86: Byte;
  CostArea87: Byte;
  CostArea88: Byte;
  CostArea89: Byte;
  TwoOArea: Byte;
  TwoOArea2: Byte;
  CostArea90: Byte;
  CostArea91: Byte;
  CostArea92: Byte;
  CostArea93: Byte;
  CostArea94: Byte;
  CostArea95: Byte;
  ModeArea75: Byte;
  CostArea96: Byte;
  CostArea97: Byte;
  HostArea46: Byte;
  HostArea47: Byte;
  WritArea115: Byte;
  WritArea116: Byte;
  LogCArea19: Byte;
  WritArea117: Byte;
  SortArea: Byte;
  ClosArea138: Byte;
  ClosArea139: Byte;
  ScrArea38: Byte;
  ScrArea39: Byte;
  ScrArea40: Byte;
  FileArea99: Byte;
  FileArea100: Byte;
  ClosArea140: Byte;
  ClosArea141: Byte;
  PathArea22: Byte;
  PathArea23: Byte;
  PathArea24: Byte;
  ScrArea41: Byte;
  SeleArea6: Byte;
  ScrArea42: Byte;
  PhonArea38: TFile;
  KeysArea39: Text;
  ScrArea43: TByteArray1024;
  WritArea118: Text;
  WritArea119: Text;
  ModeArea76: TByteArray21;
  SizeArea3: Byte;
  ClosArea142: Longint;
  FileArea101: Longint;
  ClosArea143: Byte;
  ClosArea144: TByteArray13;
  PbFiArea20: TFile;
  LogCArea20: Text;
  PbSeArea403: TByteArray255;
  StarArea15: TByteArray1;
  SetuArea110: TByteArray102;
  StarArea16: TByteArray3994;
  ImpoArea17: TFile;
  ClosArea145: TFile;
  WritArea120: TByteArray256;
  WritArea121: TByteArray256;
  WritArea122: TByteArray111;
  WritArea123: TByteArray17;
  CostArea98: Longint;
  DialArea29: TStr20;
  DialArea30: TStr20;
  DialArea31: TStr20;
  DialArea32: TStr20;
  DialArea33: TStr20;
  DialArea34: TStr20;
  DialArea35: TStr62;
  DialArea36: TStr20;
  DialArea37: TByteArray378;
  DialArea38: TStr20;
  DialArea39: TStr20;
  DialArea40: TStr20;
  DialArea41: TStr20;
  DialArea42: TStr20;
  DialArea43: TStr20;
  DialArea44: TStr20;
  DialArea45: TStr20;
  DialArea46: TStr20;
  DialArea47: TByteArray273;
  DialArea48: TStr20;
  DialArea49: TStr20;
  DialArea50: TStr20;
  DialArea51: TStr41;
  DialArea52: TStr62;
  WritArea124: TByteArray21;
  WritArea125: TByteArray21;
  DialArea53: TStr20;
  DialArea54: TStr20;
  DialArea55: TStr20;
  DialArea56: TStr20;
  KeybArea3: TStr20;
  KeybArea4: TByteArray1;
  WritArea126: TByteArray20;
  DialArea57: TStr20;
  PbSeArea404: TStr122;
  PbSeArea405: TStr40;
  PbSeArea406: TStr40;
  PbSeArea407: TStr40;
  PbSeArea408: TStr40;
  PbSeArea409: TStr40;
  PbSeArea410: TStr163;
  KeybArea5: TStr100;
  PbSeArea411: TByteArray80;
  InfoArea19: TByteArray48;
  ScrArea44: Byte;
  ScrArea45: Byte;
  DialArea58: Word;
  DialArea59: Word;
  WritArea127: TByteArray6;
  ScrArea46: TByteArray4;
  ScrArea47: TByteArray4;
  TimeArea14: Word;
  FileArea102: Word;
  TimeArea15: Word;
  TimeArea16: Word;
  TimeArea17: Word;
  TimeArea18: Word;
  DownArea51: TStr79;
  ClosArea146: Byte;
  ImpoArea18: Byte;
  ImpoArea19: Byte;
  ImpoArea20: TByteArray77;
  PbSeArea412: TStr79;
  PbSeArea413: TStr79;
  PbSeArea414: TStr79;
  ClosArea147: TStr79;
  ClosArea148: TStr79;
  KeysArea40: TStr79;
  ClosArea149: Byte;
  ClosArea150: TByteArray79;
  ClosArea151: TStr79;
  WritArea128: Word;
  LogCArea21: Word;
  LogCArea22: Word;
  ClosArea152: Word;
  ClosArea153: Word;
  ClosArea154: Word;
  ClosArea155: Word;
  AsynArea78: TByteArray4;
  AsynArea79: TByteArray4;
  AsynArea80: TByteArray4;
  AsynArea81: TByteArray4;
  AsynArea82: TByteArray4;
  AsynArea83: TByteArray4;
  AsynArea84: TByteArray4;
  AsynArea85: TByteArray116;
  WritArea129: Pointer;
  AsynArea86: Pointer;
  WritArea130: Pointer;
  DosUArea46: TCallBack21;
  AsynArea87: Pointer;
  FaxCArea25: TCallBack20;
  WritArea131: Pointer;
  ClosArea156: TCallBack15;
  AsynArea88: Pointer;
  FaxCArea26: TCallBack6;
  AsynArea89: Pointer;
  ClosArea157: TCallBack9;
  AsynArea90: Pointer;
  DownArea52: Pointer;
  MainArea12: Pointer;
  MainArea13: Pointer;
  MainArea14: Pointer;
  MainArea15: Pointer;
  FaxCArea27: TCallBack35;
  AsynArea91: Pointer;
  AsynArea92: Pointer;
  AsynArea93: Pointer;
  AsynArea94: Pointer;
  AsynArea95: Pointer;
  AsynArea96: Pointer;
  AsynArea97: Pointer;
  AsynArea98: Pointer;
  AsynArea99: Pointer;
  AsynArea100: Pointer;
  AsynArea101: Pointer;
  AsynArea102: Longint;
  AsynArea103: Integer;
  PortResult: Word;                                               { Port status code }
  AsynArea105: Word;
  AsynArea106: Word;
  AsynArea107: TByteArray2;
  FileArea103: Word;
  FileArea104: Word;
  FileArea105: Word;
  FileArea106: TByteArray8;
  FileArea107: TByteArray4;
  FileArea108: TByteArray2;
  FileArea109: TByteArray2;
  FileArea110: TByteArray2;
  FileArea111: TByteArray2;
  FileArea112: TByteArray2;
  FileArea113: TByteArray2;
  StriArea8: TByteArray38;
  StriArea9: TByteArray2;
  StriArea10: TByteArray2;
  DiskArea4: Byte;
  DiskArea5: Byte;
  PhonArea39: TStr61;
  DiskArea6: Longint;
  DiskArea7: Word;
  DiskArea8: Longint;
  DiskArea9: Longint;
  DiskArea10: Longint;
  DiskArea11: Word;
  DiskArea12: Longint;
  DiskArea13: Byte;
  DiskArea14: Byte;
  ExecArea28: TByteArray2;
  ExecArea29: TByteArray2;
  DirectVideo: Byte;
  CheckSnow: Byte;
  ColoArea36: Byte;
  OpCrArea13: Byte;
  CostArea99: Byte;
  OpCrArea14: Byte;
  OpCrArea15: Byte;
  OpCrArea16: Byte;
  OpCrArea17: Byte;
  OpCrArea18: Byte;
  ColoArea37: TByteArray2;
  OpCrArea19: Byte;
  OpCrArea20: Byte;
  OpCrArea21: TByteArray2;
  OpCrArea22: TByteArray2;
  OpCrArea23: Byte;
  OpCrArea24: Byte;
  OpCrArea25: Byte;
  OpCrArea26: Byte;
  OpCrArea27: Byte;
  OpCrArea28: TByteArray2;
  OpCrArea29: TByteArray2;
  OpCrArea30: Byte;
  OpCrArea31: TByteArray2;
  OpCrArea32: Byte;
  OpCrArea33: TByteArray3;
  OpCrArea34: TByteArray2;
  OpCrArea35: TByteArray2;
  OpCrArea36: TByteArray2;
  OpCrArea37: Word;
  OpCrArea38: Longint;
  OpCrArea39: Pointer;
  OpCrArea40: Byte;
  OpCrArea41: TCharArray6;
  OpCrArea42: TCharArray6;
  OpCrArea43: TByteArray51;
implementation
end.
