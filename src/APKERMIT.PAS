{ Kermit packet handling and file transfers. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit ApKermit;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure InitKermit(var Arg; Arg2: integer; Arg3: integer);
procedure FreeApKermit(var Arg3);
procedure SetApKermit(Arg2: pointer; Arg3: integer);
procedure SetApKermit4(Arg3: pointer);
procedure SetApKermit3(Arg3: pointer);
procedure ApKermitRemoveFile(Arg3: pointer);
function RunApKermit3(Arg4: pointer; var Arg2; Arg3: integer): byte;
implementation
uses ApZmodem, ApAbsPcl, ApCom, ApTimer, ApMisc, HeapUtil, StrCase;
type
  NB=function: byte;
  NlB=function(Arg5: longint): byte;
  NlQ=procedure(Arg5: longint);
  TWriteProc=procedure(Arg5: longint; Arg6: byte);
  NlbbQ=procedure(Arg5: longint; Arg6: byte; Arg7: byte);
  NliQ=procedure(Arg5: longint; Arg6: integer);
  NlvB=function(Arg5: longint; var Arg6): byte;
  TReadProc=procedure(Arg5: longint; var Arg6);
  NlviB=function(Arg5: longint; var Arg6; Arg7: integer): byte;
  TBlock106=record case byte of 0: (f: array[0..105] of byte); 1: (x: array[1..106] of byte) end;
  TBlock1062=record case byte of 0: (f: byte); 1: (x: array[1..106] of byte) end;
  TBlock1063=record case byte of 0: (f: integer); 1: (x: array[1..106] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Total: longint);
    1: (Val: byte);
    2: (Buf2: array[1..65000] of byte);
    3: (Addr: pointer);
    4: (Buf3: array[1..65000] of char);
    5: (Buf4: array[1..613] of TBlock1063);
    6: (Filler: array[1..1] of byte; Val2: byte);
    7: (Filler2: array[1..2] of byte; Buf5: array[1..613] of TBlock1063);
    8: (Filler3: array[1..2] of byte; Buf6: array[1..613] of TBlock1062);
    9: (Filler4: array[1..2] of byte; Idx: integer);
    10: (Filler5: array[1..2] of byte; Val3: byte);
    11: (Filler6: array[1..3] of byte; Val4: byte);
    12: (Filler7: array[1..4] of byte; Buf7: array[1..613] of TBlock1062);
    13: (Filler8: array[1..4] of byte; Val5: byte);
    14: (Filler9: array[1..5] of byte; Val6: byte);
    15: (Filler10: array[1..5] of byte; Buf8: array[1..613] of TBlock1062);
    16: (Filler11: array[1..5] of byte; Buf9: array[1..613] of TBlock106);
    17: (Filler12: array[1..6] of byte; Buf10: array[1..613] of TBlock1062);
    18: (Filler13: array[1..6] of byte; Val7: byte);
    19: (Filler14: array[1..7] of byte; Val8: byte);
    20: (Filler15: array[1..8] of byte; Val9: byte);
    21: (Filler16: array[1..9] of byte; Val10: byte);
    22: (Filler17: array[1..10] of byte; Val11: byte);
    23: (Filler18: array[1..11] of byte; Val12: byte);
    24: (Filler19: array[1..12] of byte; Val13: byte);
    25: (Filler20: array[1..22] of byte; Val14: byte);
    26: (Filler21: array[1..28] of byte; Idx2: integer);
    27: (Filler22: array[1..79] of byte; Val15: byte);
    28: (Filler23: array[1..82] of byte; Val16: byte);
    29: (Filler24: array[1..103] of byte; Val17: byte);
    30: (Filler25: array[1..104] of byte; Val18: byte);
    31: (Filler26: array[1..107] of byte; Val19: byte);
    32: (Filler27: array[1..120] of byte; Temp: NB) end;
  TVariantFieldRec=record case word of 0: (Filler28: array[1..28] of byte; ItemWord: word);
    1: (Filler29: array[1..28] of byte; ItemIndex: integer) end;
  TVariantFieldRec2=record case word of 0: (Filler30: array[1..5] of byte; ItemCount: longint);
    1: (Filler31: array[1..31] of byte; ItemIndex2: integer);
    2: (Filler32: array[1..338] of byte; ItemCount2: longint);
    3: (Filler33: array[1..342] of byte; ItemCount3: longint);
    4: (Filler34: array[1..346] of byte; ItemIndex3: integer);
    5: (Filler35: array[1..348] of byte; ItemIndex4: integer);
    6: (Filler36: array[1..358] of byte; ItemCount4: longint);
    7: (Filler37: array[1..362] of byte; ItemValue: byte) end;
  TVariantFieldRec3=record case word of 0: (ItemPtr: pointer);
    1: (Filler38: array[1..67] of byte; ItemPtr2: pointer);
    2: (Filler39: array[1..71] of byte; ItemWord2: word);
    3: (Filler40: array[1..71] of byte; ItemIndex5: integer);
    4: (Filler41: array[1..71] of byte; ItemValue2: byte);
    5: (Filler42: array[1..75] of byte; ItemValue3: byte);
    6: (Filler43: array[1..75] of byte; ItemFlag: boolean) end;
  TVariantFieldRec4=record case word of 0: (Filler44: array[1..549] of byte; ItemCount5: longint) end;
  TVariantFieldRec5=record case word of 0: (Filler45: array[1..5] of byte; ItemValue4: byte);
    1: (Filler46: array[1..6] of byte; ItemValue5: byte);
    2: (Filler47: array[1..8] of byte; ItemValue6: byte) end;
  TVariantFieldRec6=record case word of 0: (ItemPtr3: pointer);
    1: (Filler48: array[1..18] of byte; ItemField: TVariantFieldRec5);
    2: (Filler49: array[1..18] of byte; ItemValue7: byte);
    3: (Filler50: array[1..50] of byte; ItemValue8: byte);
    4: (Filler51: array[1..51] of byte; ItemValue9: byte);
    5: (Filler52: array[1..67] of byte; ItemPtr4: pointer);
    6: (Filler53: array[1..71] of byte; ItemWord3: word);
    7: (Filler54: array[1..73] of byte; ItemWord4: word);
    8: (Filler55: array[1..73] of byte; ItemIndex6: integer);
    9: (Filler56: array[1..75] of byte; ItemValue10: byte);
    10: (Filler57: array[1..80] of byte; ItemIndex7: integer);
    11: (Filler58: array[1..94] of byte; ItemPtr5: pointer) end;
  TVariantFieldRec7=record case word of 0: (Filler59: array[1..31] of byte; ItemIndex8: integer);
    1: (Filler60: array[1..31] of byte; ItemWord5: word);
    2: (Filler61: array[1..338] of byte; ItemCount6: longint);
    3: (Filler62: array[1..342] of byte; ItemCount7: longint);
    4: (Filler63: array[1..350] of byte; ItemField2: TByteArray8);
    5: (Filler64: array[1..358] of byte; ItemCount8: longint) end;
  TVariantFieldRec8=record case word of 0: (ItemPtr6: pointer);
    1: (Filler65: array[1..4] of byte; ItemValue11: byte);
    2: (Filler66: array[1..5] of byte; ItemValue12: byte);
    3: (Filler67: array[1..6] of byte; ItemPtr7: pointer);
    4: (Filler68: array[1..10] of byte; ItemIndex9: integer);
    5: (Filler69: array[1..12] of byte; ItemIndex10: integer);
    6: (Filler70: array[1..12] of byte; ItemWord6: word);
    7: (Filler71: array[1..14] of byte; ItemIndex11: integer);
    8: (Filler72: array[1..16] of byte; ItemValue13: byte);
    9: (Filler73: array[1..17] of byte; ItemValue14: byte);
    10: (Filler74: array[1..19] of byte; ItemValue15: byte);
    11: (Filler75: array[1..28] of byte; ItemWord7: word);
    12: (Filler76: array[1..54] of byte; ItemValue16: byte);
    13: (Filler77: array[1..54] of byte; ItemIndex12: integer);
    14: (Filler78: array[1..54] of byte; ItemWord8: word);
    15: (Filler79: array[1..56] of byte; ItemIndex13: integer);
    16: (Filler80: array[1..60] of byte; ItemValue17: byte);
    17: (Filler81: array[1..62] of byte; ItemIndex14: integer);
    18: (Filler82: array[1..64] of byte; ItemIndex15: integer);
    19: (Filler83: array[1..66] of byte; ItemValue18: byte);
    20: (Filler84: array[1..67] of byte; ItemPtr8: pointer);
    21: (Filler85: array[1..71] of byte; ItemIndex16: integer);
    22: (Filler86: array[1..71] of byte; ItemValue19: byte);
    23: (Filler87: array[1..71] of byte; ItemWord9: word);
    24: (Filler88: array[1..73] of byte; ItemIndex17: integer);
    25: (Filler89: array[1..75] of byte; ItemFlag2: boolean);
    26: (Filler90: array[1..76] of byte; ItemValue20: byte);
    27: (Filler91: array[1..77] of byte; ItemValue21: byte);
    28: (Filler92: array[1..78] of byte; ItemValue22: byte);
    29: (Filler93: array[1..79] of byte; ItemValue23: byte);
    30: (Filler94: array[1..80] of byte; ItemIndex18: integer);
    31: (Filler95: array[1..80] of byte; ItemCount9: longint);
    32: (Filler96: array[1..80] of byte; ItemWord10: word);
    33: (Filler97: array[1..82] of byte; ItemIndex19: integer);
    34: (Filler98: array[1..84] of byte; ItemValue24: byte);
    35: (Filler99: array[1..84] of byte; ItemField3: TByteArray8);
    36: (Filler100: array[1..92] of byte; ItemValue25: byte);
    37: (Filler101: array[1..94] of byte; ItemPtr9: pointer) end;
  TVariantFieldRec9=record case word of 0: (ItemIndex20: integer);
    1: (Filler102: array[1..2] of byte; ItemIndex21: integer);
    2: (Filler103: array[1..13] of byte; ItemField4: NlbbQ);
    3: (Filler104: array[1..23] of byte; ItemIndex22: integer);
    4: (Filler105: array[1..25] of byte; ItemWord11: word);
    5: (Filler106: array[1..31] of byte; ItemIndex23: integer);
    6: (Filler107: array[1..31] of byte; ItemWord12: word);
    7: (Filler108: array[1..31] of byte; ItemValue26: byte);
    8: (Filler109: array[1..42] of byte; ItemField5: TStr79);
    9: (Filler110: array[1..42] of byte; ItemText: string);
    10: (Filler111: array[1..42] of byte; ItemValue27: byte);
    11: (Filler112: array[1..122] of byte; ItemField6: NlvB);
    12: (Filler113: array[1..326] of byte; ItemField7: TWriteProc);
    13: (Filler114: array[1..330] of byte; ItemField8: NlB);
    14: (Filler115: array[1..338] of byte; ItemCount10: longint);
    15: (Filler116: array[1..342] of byte; ItemCount11: longint);
    16: (Filler117: array[1..346] of byte; ItemIndex24: integer);
    17: (Filler118: array[1..348] of byte; ItemIndex25: integer);
    18: (Filler119: array[1..350] of byte; ItemValue28: byte);
    19: (Filler120: array[1..350] of byte; ItemField9: TByteArray8);
    20: (Filler121: array[1..358] of byte; ItemCount12: longint);
    21: (Filler122: array[1..370] of byte; ItemValue29: byte);
    22: (Filler123: array[1..370] of byte; ItemField10: TByteArray8);
    23: (Filler124: array[1..378] of byte; ItemValue30: byte);
    24: (Filler125: array[1..379] of byte; ItemWord13: word);
    25: (Filler126: array[1..397] of byte; ItemField11: NlviB);
    26: (Filler127: array[1..401] of byte; ItemField12: NlQ);
    27: (Filler128: array[1..549] of byte; ItemCount13: longint) end;
  TVariantFieldRec10=record case word of 0: (Filler129: array[1..9] of byte; ItemValue31: byte);
    1: (Filler130: array[1..12] of byte; ItemIndex26: integer) end;
  TVariantFieldRec11=record case word of 0: (ItemPtr10: pointer);
    1: (Filler131: array[1..16] of byte; ItemValue32: byte);
    2: (Filler132: array[1..60] of byte; ItemValue33: byte) end;
  TVariantFieldRec12=record case word of 0: (Filler133: array[1..9] of byte; ItemValue34: byte);
    1: (Filler134: array[1..10] of byte; ItemIndex27: integer) end;
  TVariantFieldRec13=record case word of 0: (Temp2: TStr79);
    1: (Val20: byte);
    2: (Buf11: array[1..80] of byte);
    3: (Filler135: array[1..1] of byte; Val21: byte) end;
  TVariantFieldRec14=record case word of 0: (Filler136: array[1..9] of byte; ItemValue35: byte);
    1: (Filler137: array[1..10] of byte; ItemIndex28: integer) end;
  TVariantFieldRec15=record case word of 0: (Filler138: array[1..12] of byte; ItemIndex29: integer);
    1: (Filler139: array[1..12] of byte; ItemWord14: word) end;
  TVariantFieldRec16=record case word of 0: (ItemPtr11: pointer);
    1: (Filler140: array[1..37] of byte; ItemValue36: byte) end;
  TVariantFieldRec17=record case word of 0: (ItemPtr12: pointer);
    1: (Filler141: array[1..16] of byte; ItemValue37: byte);
    2: (Filler142: array[1..60] of byte; ItemValue38: byte) end;
  TVariantFieldRec18=record case word of 0: (ItemPtr13: pointer);
    1: (Filler143: array[1..249] of byte; ItemValue39: byte);
    2: (Filler144: array[1..254] of byte; ItemIndex30: integer) end;
  TVariantFieldRec19=record case word of 0: (ItemPtr14: pointer);
    1: (Filler145: array[1..25] of byte; ItemValue40: byte);
    2: (Filler146: array[1..58] of byte; ItemIndex31: integer);
    3: (Filler147: array[1..60] of byte; ItemValue41: byte) end;
  TVariantFieldRec20=record case word of 0: (Filler148: array[1..18] of byte; ItemCount14: longint);
    1: (Filler149: array[1..18] of byte; ItemIndex32: integer) end;
  TVariantFieldRec21=record case word of 0: (ItemPtr15: pointer);
    1: (Filler150: array[1..25] of byte; ItemValue42: byte);
    2: (Filler151: array[1..58] of byte; ItemIndex33: integer);
    3: (Filler152: array[1..60] of byte; ItemValue43: byte) end;
  TVariantFieldRec22=record case word of 0: (ItemCount15: longint);
    1: (Filler153: array[1..18] of byte; ItemValue44: byte);
    2: (Filler154: array[1..18] of byte; ItemIndex34: integer) end;
  TVariantFieldRec23=record case word of 0: (ItemPtr16: pointer);
    1: (Filler155: array[1..25] of byte; ItemValue45: byte);
    2: (Filler156: array[1..58] of byte; ItemIndex35: integer);
    3: (Filler157: array[1..60] of byte; ItemValue46: byte) end;
  TVariantFieldRec24=record case word of 0: (ItemPtr17: pointer);
    1: (Filler158: array[1..6] of byte; ItemValue47: byte);
    2: (Filler159: array[1..17] of byte; ItemValue48: byte);
    3: (Filler160: array[1..18] of byte; ItemField13: TByteArray16);
    4: (Filler161: array[1..25] of byte; ItemValue49: byte);
    5: (Filler162: array[1..50] of byte; ItemValue50: byte);
    6: (Filler163: array[1..51] of byte; ItemValue51: byte);
    7: (Filler164: array[1..52] of byte; ItemValue52: byte);
    8: (Filler165: array[1..61] of byte; ItemValue53: byte);
    9: (Filler166: array[1..62] of byte; ItemIndex36: integer);
    10: (Filler167: array[1..67] of byte; ItemValue54: byte);
    11: (Filler168: array[1..78] of byte; ItemValue55: byte);
    12: (Filler169: array[1..80] of byte; ItemIndex37: integer);
    13: (Filler170: array[1..82] of byte; ItemIndex38: integer);
    14: (Filler171: array[1..92] of byte; ItemValue56: byte);
    15: (Filler172: array[1..93] of byte; ItemValue57: byte);
    16: (Filler173: array[1..94] of byte; ItemValue58: byte) end;
  TVariantFieldRec25=record case word of 0: (Filler174: array[1..18] of byte; ItemValue59: byte);
    1: (Filler175: array[1..18] of byte; ItemIndex39: integer) end;
  TVariantFieldRec26=record case word of 0: (ItemPtr18: pointer);
    1: (Filler176: array[1..6] of byte; ItemPtr19: pointer);
    2: (Filler177: array[1..10] of byte; ItemIndex40: integer);
    3: (Filler178: array[1..66] of byte; ItemValue60: byte);
    4: (Filler179: array[1..93] of byte; ItemValue61: byte) end;
  TVariantFieldRec27=record case word of 0: (ItemValue62: byte) end;
  TVariantFieldRec28=record case word of 0: (ItemCount16: longint) end;
  TVariantFieldRec29=record case word of 0: (ItemPtr20: pointer);
    1: (Filler180: array[1..22] of byte; ItemValue63: byte) end;
  TVariantFieldRec30=record case word of 0: (ItemCount17: longint) end;
  TVariantFieldRec31=record case word of 0: (ItemPtr21: pointer);
    1: (Filler181: array[1..62] of byte; ItemIndex41: integer) end;
  TVariantFieldRec32=record case word of 0: (ItemCount18: longint) end;
  TVariantFieldRec33=record case word of 0: (Filler182: array[1..5] of byte; ItemValue64: byte);
    1: (Filler183: array[1..6] of byte; ItemValue65: byte);
    2: (Filler184: array[1..8] of byte; ItemValue66: byte) end;
  TVariantFieldRec34=record case word of 0: (ItemPtr22: pointer);
    1: (Filler185: array[1..18] of byte; ItemField14: TVariantFieldRec33);
    2: (Filler186: array[1..50] of byte; ItemValue67: byte);
    3: (Filler187: array[1..51] of byte; ItemValue68: byte);
    4: (Filler188: array[1..62] of byte; ItemIndex42: integer) end;
  TVariantFieldRec35=record case word of 0: (ItemCount19: longint) end;
  TVariantFieldRec36=record case word of 0: (Filler189: array[1..4] of byte; ItemValue69: byte);
    1: (Filler190: array[1..17] of byte; ItemValue70: byte);
    2: (Filler191: array[1..22] of byte; ItemValue71: byte);
    3: (Filler192: array[1..29] of byte; ItemIndex43: integer);
    4: (Filler193: array[1..366] of byte; ItemIndex44: integer);
    5: (Filler194: array[1..368] of byte; ItemIndex45: integer);
    6: (Filler195: array[1..397] of byte; ItemPtr23: pointer);
    7: (Filler196: array[1..401] of byte; ItemPtr24: pointer);
    8: (Filler197: array[1..549] of byte; ItemCount20: longint);
    9: (Filler198: array[1..559] of byte; ItemValue72: byte) end;
  TVariantFieldRec37=record case word of 0: (ItemPtr25: pointer);
    1: (Filler199: array[1..56] of byte; ItemIndex46: integer);
    2: (Filler200: array[1..58] of byte; ItemIndex47: integer) end;
  TVariantFieldRec38=record case word of 0: (ItemCount21: longint);
    1: (Filler201: array[1..18] of byte; ItemCount22: longint);
    2: (Filler202: array[1..31] of byte; ItemValue73: byte);
    3: (Filler203: array[1..31] of byte; ItemIndex48: integer) end;
  TVariantFieldRec39=record case word of 0: (ItemPtr26: pointer);
    1: (Filler204: array[1..58] of byte; ItemIndex49: integer) end;
  TVariantFieldRec40=record case word of 0: (ItemCount23: longint);
    1: (Filler205: array[1..18] of byte; ItemCount24: longint) end;
  TVariantFieldRec41=record case word of 0: (ItemPtr27: pointer);
    1: (Filler206: array[1..62] of byte; ItemIndex50: integer) end;
  TVariantFieldRec42=record case word of 0: (ItemCount25: longint) end;
  TVariantFieldRec43=record case word of 0: (Filler207: array[1..80] of byte; ItemIndex51: integer);
    1: (Filler208: array[1..82] of byte; ItemIndex52: integer) end;
  TVariantFieldRec44=record case word of 0: (ItemPtr28: pointer);
    1: (Filler209: array[1..80] of byte; ItemIndex53: integer);
    2: (Filler210: array[1..82] of byte; ItemIndex54: integer);
    3: (Filler211: array[1..94] of byte; ItemPtr29: pointer) end;
  TVariantFieldRec45=record case word of 0: (ItemValue74: byte) end;
  TVariantFieldRec46=record case word of 0: (ItemPtr30: pointer);
    1: (ItemValue75: byte);
    2: (Filler212: array[1..6] of byte; ItemValue76: byte);
    3: (Filler213: array[1..67] of byte; ItemValue77: byte);
    4: (Filler214: array[1..94] of byte; ItemValue78: byte) end;
  TVariantFieldRec47=record case word of 0: (Filler215: array[1..80] of byte; ItemIndex55: integer);
    1: (Filler216: array[1..82] of byte; ItemIndex56: integer);
    2: (Filler217: array[1..94] of byte; ItemPtr31: pointer) end;
  TVariantFieldRec48=record case word of 0: (Filler218: array[1..82] of byte; ItemIndex57: integer);
    1: (Filler219: array[1..82] of byte; ItemWord15: word);
    2: (Filler220: array[1..94] of byte; ItemPtr32: pointer) end;
  TVariantFieldRec49=record case word of 0: (Filler221: array[1..80] of byte; ItemIndex58: integer);
    1: (Filler222: array[1..80] of byte; ItemWord16: word);
    2: (Filler223: array[1..82] of byte; ItemIndex59: integer);
    3: (Filler224: array[1..82] of byte; ItemWord17: word);
    4: (Filler225: array[1..94] of byte; ItemPtr33: pointer) end;
  TVariantFieldRec50=record case word of 0: (ItemPtr34: pointer);
    1: (Filler226: array[1..12] of byte; ItemIndex60: integer);
    2: (Filler227: array[1..17] of byte; ItemValue79: byte);
    3: (Filler228: array[1..25] of byte; ItemValue80: byte);
    4: (Filler229: array[1..53] of byte; ItemValue81: byte);
    5: (Filler230: array[1..54] of byte; ItemIndex61: integer);
    6: (Filler231: array[1..58] of byte; ItemIndex62: integer);
    7: (Filler232: array[1..60] of byte; ItemValue82: byte);
    8: (Filler233: array[1..62] of byte; ItemIndex63: integer) end;
  TVariantFieldRec51=record case word of 0: (ItemCount26: longint);
    1: (ItemPtr35: pointer);
    2: (Filler234: array[1..18] of byte; ItemCount27: longint) end;
  TVariantFieldRec52=record case word of 0: (ItemPtr36: pointer);
    1: (ItemCount28: longint) end;
  TVariantFieldRec53=record case word of 0: (ItemPtr37: pointer);
    1: (Filler235: array[1..12] of byte; ItemIndex64: integer);
    2: (Filler236: array[1..17] of byte; ItemValue83: byte);
    3: (Filler237: array[1..25] of byte; ItemValue84: byte);
    4: (Filler238: array[1..53] of byte; ItemValue85: byte);
    5: (Filler239: array[1..54] of byte; ItemIndex65: integer);
    6: (Filler240: array[1..58] of byte; ItemIndex66: integer);
    7: (Filler241: array[1..60] of byte; ItemValue86: byte);
    8: (Filler242: array[1..62] of byte; ItemIndex67: integer) end;
  TVariantFieldRec54=record case word of 0: (ItemCount29: longint);
    1: (ItemPtr38: pointer);
    2: (Filler243: array[1..18] of byte; ItemCount30: longint) end;
  TVariantFieldRec55=record case word of 0: (ItemPtr39: pointer);
    1: (Filler244: array[1..6] of byte; ItemPtr40: pointer);
    2: (Filler245: array[1..14] of byte; ItemWord18: word);
    3: (Filler246: array[1..61] of byte; ItemValue87: byte) end;
  TVariantFieldRec56=record case word of 0: (Filler247: array[1..5] of byte; ItemCount31: longint);
    1: (Filler248: array[1..9] of byte; ItemCount32: longint);
    2: (Filler249: array[1..405] of byte; ItemField15: file);
    3: (Filler250: array[1..533] of byte; ItemValue88: byte);
    4: (Filler251: array[1..559] of byte; ItemValue89: byte) end;
  TVariantFieldRec57=record case word of 0: (ItemValue90: byte) end;
  TVariantFieldRec58=record case word of 0: (ItemPtr41: pointer);
    1: (Filler252: array[1..17] of byte; ItemValue91: byte);
    2: (Filler253: array[1..53] of byte; ItemValue92: byte);
    3: (Filler254: array[1..62] of byte; ItemIndex68: integer) end;
  TVariantFieldRec59=record case word of 0: (ItemCount33: longint) end;
  TVariantFieldRec60=record case word of 0: (ItemCount34: longint);
    1: (Filler255: array[1..405] of byte; ItemField16: file) end;
  TVariantFieldRec61=record case word of 0: (Filler256: array[1..5] of byte; ItemValue93: byte);
    1: (Filler257: array[1..6] of byte; ItemValue94: byte);
    2: (Filler258: array[1..8] of byte; ItemValue95: byte) end;
  TVariantFieldRec62=record case word of 0: (ItemPtr42: pointer);
    1: (Filler259: array[1..18] of byte; ItemField17: TVariantFieldRec61);
    2: (Filler260: array[1..50] of byte; ItemValue96: byte);
    3: (Filler261: array[1..51] of byte; ItemValue97: byte) end;
  TVariantFieldRec63=record case word of 0: (ItemValue98: byte) end;
  TVariantFieldRec64=record case word of 0: (ItemPtr43: pointer);
    1: (Filler262: array[1..61] of byte; ItemValue99: byte);
    2: (Filler263: array[1..64] of byte; ItemIndex69: integer);
    3: (Filler264: array[1..64] of byte; ItemWord19: word);
    4: (Filler265: array[1..67] of byte; ItemPtr44: pointer) end;
  TVariantFieldRec65=record case word of 0: (ItemCount35: longint);
    1: (ItemPtr45: pointer);
    2: (Filler266: array[1..33] of byte; ItemIndex70: integer);
    3: (Filler267: array[1..338] of byte; ItemCount36: longint);
    4: (Filler268: array[1..342] of byte; ItemCount37: longint);
    5: (Filler269: array[1..405] of byte; ItemField18: file);
    6: (Filler270: array[1..549] of byte; ItemCount38: longint);
    7: (Filler271: array[1..559] of byte; ItemValue100: byte) end;
  TVariantFieldRec66=record case word of 0: (ItemPtr46: pointer);
    1: (Filler272: array[1..6] of byte; ItemPtr47: pointer);
    2: (Filler273: array[1..12] of byte; ItemIndex71: integer);
    3: (Filler274: array[1..12] of byte; ItemWord20: word);
    4: (Filler275: array[1..14] of byte; ItemIndex72: integer);
    5: (Filler276: array[1..14] of byte; ItemValue101: byte);
    6: (Filler277: array[1..17] of byte; ItemValue102: byte);
    7: (Filler278: array[1..62] of byte; ItemIndex73: integer) end;
  TVariantFieldRec67=record case word of 0: (ItemCount39: longint) end;
  TVariantFieldRec68=record case word of 0: (ItemPtr48: pointer);
    1: (Filler279: array[1..18] of byte; ItemField19: TVariantFieldRec10);
    2: (Filler280: array[1..27] of byte; ItemValue103: byte);
    3: (Filler281: array[1..30] of byte; ItemIndex74: integer) end;
  TVariantFieldRec69=record case word of 0: (ItemPtr49: pointer);
    1: (Filler282: array[1..6] of byte; ItemPtr50: pointer);
    2: (Filler283: array[1..12] of byte; ItemIndex75: integer);
    3: (Filler284: array[1..14] of byte; ItemIndex76: integer);
    4: (Filler285: array[1..14] of byte; ItemValue104: byte);
    5: (Filler286: array[1..17] of byte; ItemValue105: byte);
    6: (Filler287: array[1..62] of byte; ItemIndex77: integer) end;
  TVariantFieldRec70=record case word of 0: (ItemCount40: longint) end;
  TVariantFieldRec71=record case word of 0: (ItemPtr51: pointer);
    1: (Filler288: array[1..6] of byte; ItemPtr52: pointer);
    2: (Filler289: array[1..14] of byte; ItemIndex78: integer);
    3: (Filler290: array[1..14] of byte; ItemValue106: byte) end;
  TVariantFieldRec72=record case word of 0: (Filler291: array[1..33] of byte; ItemIndex79: integer);
    1: (Filler292: array[1..42] of byte; ItemValue107: byte);
    2: (Filler293: array[1..42] of byte; ItemText2: string);
    3: (Filler294: array[1..42] of byte; ItemField20: TStr79);
    4: (Filler295: array[1..43] of byte; ItemValue108: byte);
    5: (Filler296: array[1..258] of byte; ItemText3: string) end;
  TVariantFieldRec73=record case word of 0: (ItemPtr53: pointer);
    1: (ItemCount41: longint) end;
  TVariantFieldRec74=record case word of 0: (ItemValue109: byte);
    1: (Filler297: array[1..1] of byte; ItemValue110: byte);
    2: (Filler298: array[1..2] of byte; ItemValue111: byte);
    3: (Filler299: array[1..3] of byte; ItemValue112: byte);
    4: (Filler300: array[1..4] of byte; ItemValue113: byte);
    5: (Filler301: array[1..5] of byte; ItemValue114: byte);
    6: (Filler302: array[1..6] of byte; ItemValue115: byte);
    7: (Filler303: array[1..7] of byte; ItemValue116: byte);
    8: (Filler304: array[1..8] of byte; ItemValue117: byte);
    9: (Filler305: array[1..9] of byte; ItemValue118: byte);
    10: (Filler306: array[1..10] of byte; ItemIndex80: integer);
    11: (Filler307: array[1..10] of byte; ItemValue119: byte);
    12: (Filler308: array[1..12] of byte; ItemWord21: word) end;
  TVariantFieldRec75=record case word of 0: (ItemPtr54: pointer);
    1: (Filler309: array[1..18] of byte; ItemField21: TVariantFieldRec74);
    2: (Filler310: array[1..18] of byte; ItemField22: TVariantFieldRec12);
    3: (Filler311: array[1..27] of byte; ItemValue120: byte);
    4: (Filler312: array[1..28] of byte; ItemIndex81: integer) end;
  TVariantFieldRec76=record case word of 0: (ItemCount42: longint);
    1: (ItemIndex82: integer);
    2: (Filler313: array[1..2] of byte; ItemIndex83: integer);
    3: (Filler314: array[1..33] of byte; ItemWord22: word);
    4: (Filler315: array[1..33] of byte; ItemIndex84: integer) end;
  TVariantFieldRec77=record case word of 0: (Filler316: array[1..6] of byte; ItemPtr55: pointer);
    1: (Filler317: array[1..14] of byte; ItemIndex85: integer) end;
  TVariantFieldRec78=record case word of 0: (Filler318: array[1..2] of byte; ItemValue121: byte);
    1: (Filler319: array[1..3] of byte; ItemValue122: byte) end;
  TVariantFieldRec79=record case word of 0: (ItemPtr56: pointer);
    1: (Filler320: array[1..6] of byte; ItemPtr57: pointer);
    2: (Filler321: array[1..10] of byte; ItemIndex86: integer);
    3: (Filler322: array[1..18] of byte; ItemField23: TVariantFieldRec78);
    4: (Filler323: array[1..25] of byte; ItemValue123: byte) end;
  TVariantFieldRec80=record case word of 0: (ItemCount43: longint);
    1: (Filler324: array[1..33] of byte; ItemWord23: word) end;
  TVariantFieldRec81=record case word of 0: (ItemCount44: longint);
    1: (ItemPtr58: pointer) end;
  TVariantFieldRec82=record case word of 0: (Filler325: array[1..2] of byte; ItemValue124: byte);
    1: (Filler326: array[1..3] of byte; ItemValue125: byte) end;
  TVariantFieldRec83=record case word of 0: (ItemPtr59: pointer);
    1: (Filler327: array[1..18] of byte; ItemField24: TVariantFieldRec82);
    2: (Filler328: array[1..25] of byte; ItemValue126: byte);
    3: (Filler329: array[1..94] of byte; ItemPtr60: pointer) end;
  TVariantFieldRec84=record case word of 0: (ItemCount45: longint);
    1: (ItemIndex87: integer);
    2: (Filler330: array[1..2] of byte; ItemIndex88: integer);
    3: (Filler331: array[1..35] of byte; ItemIndex89: integer) end;
  TVariantFieldRec85=record case word of 0: (ItemPtr61: pointer);
    1: (Filler332: array[1..6] of byte; ItemPtr62: pointer);
    2: (Filler333: array[1..10] of byte; ItemIndex90: integer) end;
  TVariantFieldRec86=record case word of 0: (Filler334: array[1..33] of byte; ItemIndex91: integer);
    1: (Filler335: array[1..42] of byte; ItemText4: string) end;
  TVariantFieldRec87=record case word of 0: (ItemPtr63: pointer);
    1: (Filler336: array[1..5] of byte; ItemValue127: byte);
    2: (Filler337: array[1..6] of byte; ItemPtr64: pointer);
    3: (Filler338: array[1..25] of byte; ItemValue128: byte);
    4: (Filler339: array[1..66] of byte; ItemValue129: byte);
    5: (Filler340: array[1..93] of byte; ItemValue130: byte) end;
  TVariantFieldRec88=record case word of 0: (Filler341: array[1..31] of byte; ItemValue131: byte);
    1: (Filler342: array[1..31] of byte; ItemIndex92: integer) end;
  TVariantFieldRec89=record case word of 0: (ItemValue132: byte) end;
  TVariantFieldRec90=record case word of 0: (Filler343: array[1..7] of byte; ItemValue133: byte) end;
  TVariantFieldRec91=record case word of 0: (ItemPtr65: pointer);
    1: (Filler344: array[1..18] of byte; ItemField25: TVariantFieldRec90) end;
  TVariantFieldRec92=record case word of 0: (ItemValue134: byte);
    1: (Filler345: array[1..1] of byte; ItemValue135: byte);
    2: (Filler346: array[1..12] of byte; ItemIndex93: integer) end;
  TVariantFieldRec93=record case word of 0: (ItemPtr66: pointer);
    1: (Filler347: array[1..6] of byte; ItemPtr67: pointer);
    2: (Filler348: array[1..12] of byte; ItemIndex94: integer);
    3: (Filler349: array[1..16] of byte; ItemValue136: byte);
    4: (Filler350: array[1..18] of byte; ItemValue137: byte);
    5: (Filler351: array[1..18] of byte; ItemField26: TVariantFieldRec92);
    6: (Filler352: array[1..24] of byte; ItemValue138: byte);
    7: (Filler353: array[1..25] of byte; ItemValue139: byte);
    8: (Filler354: array[1..26] of byte; ItemValue140: byte);
    9: (Filler355: array[1..27] of byte; ItemValue141: byte);
    10: (Filler356: array[1..28] of byte; ItemIndex95: integer);
    11: (Filler357: array[1..28] of byte; ItemWord24: word);
    12: (Filler358: array[1..30] of byte; ItemIndex96: integer);
    13: (Filler359: array[1..34] of byte; ItemField27: TByteArray16);
    14: (Filler360: array[1..34] of byte; ItemValue142: byte);
    15: (Filler361: array[1..40] of byte; ItemValue143: byte);
    16: (Filler362: array[1..41] of byte; ItemValue144: byte);
    17: (Filler363: array[1..42] of byte; ItemValue145: byte);
    18: (Filler364: array[1..43] of byte; ItemValue146: byte);
    19: (Filler365: array[1..44] of byte; ItemIndex97: integer);
    20: (Filler366: array[1..50] of byte; ItemValue147: byte);
    21: (Filler367: array[1..51] of byte; ItemValue148: byte);
    22: (Filler368: array[1..61] of byte; ItemValue149: byte);
    23: (Filler369: array[1..62] of byte; ItemIndex98: integer);
    24: (Filler370: array[1..78] of byte; ItemValue150: byte) end;
  TVariantFieldRec94=record case word of 0: (Filler371: array[1..22] of byte; ItemValue151: byte);
    1: (Filler372: array[1..29] of byte; ItemIndex99: integer);
    2: (Filler373: array[1..33] of byte; ItemIndex100: integer);
    3: (Filler374: array[1..368] of byte; ItemIndex101: integer) end;
  TVariantFieldRec95=record case word of 0: (ItemPtr68: pointer);
    1: (Filler375: array[1..6] of byte; ItemPtr69: pointer);
    2: (Filler376: array[1..18] of byte; ItemValue152: byte);
    3: (Filler377: array[1..18] of byte; ItemField28: TVariantFieldRec14);
    4: (Filler378: array[1..27] of byte; ItemValue153: byte);
    5: (Filler379: array[1..28] of byte; ItemIndex102: integer);
    6: (Filler380: array[1..30] of byte; ItemWord25: word);
    7: (Filler381: array[1..60] of byte; ItemValue154: byte) end;
  TVariantFieldRec96=record case word of 0: (ItemCount46: longint);
    1: (Filler382: array[1..33] of byte; ItemWord26: word);
    2: (Filler383: array[1..33] of byte; ItemIndex103: integer) end;
  TVariantFieldRec97=record case word of 0: (ItemPtr70: pointer);
    1: (Filler384: array[1..6] of byte; ItemPtr71: pointer);
    2: (Filler385: array[1..10] of byte; ItemIndex104: integer) end;
  TVariantFieldRec98=record case word of 0: (Filler386: array[1..31] of byte; ItemWord27: word) end;
  TVariantFieldRec99=record case word of 0: (ItemPtr72: pointer);
    1: (Filler387: array[1..4] of byte; ItemValue155: byte);
    2: (Filler388: array[1..18] of byte; ItemField29: TVariantFieldRec15);
    3: (Filler389: array[1..30] of byte; ItemWord28: word);
    4: (Filler390: array[1..30] of byte; ItemIndex105: integer);
    5: (Filler391: array[1..61] of byte; ItemValue156: byte);
    6: (Filler392: array[1..77] of byte; ItemValue157: byte) end;
  TVariantFieldRec100=record case word of 0: (Filler393: array[1..25] of byte; ItemWord29: word);
    1: (Filler394: array[1..29] of byte; ItemIndex106: integer);
    2: (Filler395: array[1..346] of byte; ItemIndex107: integer);
    3: (Filler396: array[1..348] of byte; ItemIndex108: integer) end;
  TVariantFieldRec101=record case word of 0: (ItemPtr73: pointer);
    1: (Filler397: array[1..94] of byte; ItemPtr74: pointer) end;
  TVariantFieldRec102=record case word of 0: (Filler398: array[1..25] of byte; ItemWord30: word);
    1: (Filler399: array[1..346] of byte; ItemIndex109: integer);
    2: (Filler400: array[1..348] of byte; ItemIndex110: integer) end;
  TVariantFieldRec103=record case word of 0: (ItemPtr75: pointer);
    1: (Filler401: array[1..52] of byte; ItemValue158: byte);
    2: (Filler402: array[1..67] of byte; ItemPtr76: pointer);
    3: (Filler403: array[1..71] of byte; ItemWord31: word) end;
  TVariantFieldRec104=record case word of 0: (ItemValue159: byte) end;
  TVariantFieldRec105=record case word of 0: (ItemPtr77: pointer);
    1: (Filler404: array[1..67] of byte; ItemPtr78: pointer);
    2: (Filler405: array[1..71] of byte; ItemIndex111: integer);
    3: (Filler406: array[1..71] of byte; ItemValue160: byte);
    4: (Filler407: array[1..71] of byte; ItemWord32: word);
    5: (Filler408: array[1..75] of byte; ItemFlag3: boolean);
    6: (Filler409: array[1..75] of byte; ItemValue161: byte) end;
  TVariantFieldRec106=record case word of 0: (Filler410: array[1..549] of byte; ItemCount47: longint) end;
  TVariantFieldRec107=record case word of 0: (Filler411: array[1..5] of byte; ItemValue162: byte);
    1: (Filler412: array[1..6] of byte; ItemValue163: byte);
    2: (Filler413: array[1..8] of byte; ItemValue164: byte) end;
  TVariantFieldRec108=record case word of 0: (ItemPtr79: pointer);
    1: (Filler414: array[1..6] of byte; ItemPtr80: pointer);
    2: (Filler415: array[1..10] of byte; ItemIndex112: integer);
    3: (Filler416: array[1..18] of byte; ItemField30: TVariantFieldRec107);
    4: (Filler417: array[1..18] of byte; ItemValue165: byte);
    5: (Filler418: array[1..30] of byte; ItemIndex113: integer);
    6: (Filler419: array[1..50] of byte; ItemValue166: byte);
    7: (Filler420: array[1..51] of byte; ItemValue167: byte);
    8: (Filler421: array[1..61] of byte; ItemValue168: byte);
    9: (Filler422: array[1..67] of byte; ItemPtr81: pointer);
    10: (Filler423: array[1..71] of byte; ItemWord33: word);
    11: (Filler424: array[1..73] of byte; ItemWord34: word);
    12: (Filler425: array[1..73] of byte; ItemIndex114: integer);
    13: (Filler426: array[1..75] of byte; ItemValue169: byte) end;
  TVariantFieldRec109=record case word of 0: (Filler427: array[1..338] of byte; ItemCount48: longint);
    1: (Filler428: array[1..342] of byte; ItemCount49: longint);
    2: (Filler429: array[1..350] of byte; ItemField31: TByteArray8);
    3: (Filler430: array[1..358] of byte; ItemCount50: longint) end;
  TVariantFieldRec110=record case word of 0: (ItemPtr82: pointer);
    1: (Filler431: array[1..52] of byte; ItemValue170: byte);
    2: (Filler432: array[1..67] of byte; ItemPtr83: pointer);
    3: (Filler433: array[1..71] of byte; ItemWord35: word) end;
  TVariantFieldRec111=record case word of 0: (ItemValue171: byte) end;
  POctet=^byte;
  YL=^longint;
  YP=^pointer;
  PDataView=^TDataView;
  PVariant=^TVariantFieldRec;
  PVariant2=^TVariantFieldRec2;
  PVariant3=^TVariantFieldRec3;
  PVariant4=^TVariantFieldRec4;
  PVariant5=^TVariantFieldRec6;
  PVariant6=^TVariantFieldRec7;
  PVariant7=^TVariantFieldRec8;
  PVariant8=^TVariantFieldRec9;
  PVariant9=^TVariantFieldRec11;
  PVariant10=^TVariantFieldRec16;
  PVariant11=^TVariantFieldRec17;
  PVariant12=^TVariantFieldRec18;
  PVariant13=^TVariantFieldRec19;
  PVariant14=^TVariantFieldRec20;
  PVariant15=^TVariantFieldRec21;
  PVariant16=^TVariantFieldRec22;
  PVariant17=^TVariantFieldRec23;
  PVariant18=^TVariantFieldRec24;
  PVariant19=^TVariantFieldRec25;
  PVariant20=^TVariantFieldRec26;
  PVariant21=^TVariantFieldRec27;
  PVariant22=^TVariantFieldRec28;
  PVariant23=^TVariantFieldRec29;
  PVariant24=^TVariantFieldRec30;
  PVariant25=^TVariantFieldRec31;
  PVariant26=^TVariantFieldRec32;
  PVariant27=^TVariantFieldRec34;
  PVariant28=^TVariantFieldRec35;
  PVariant29=^TVariantFieldRec36;
  PVariant30=^TVariantFieldRec37;
  PVariant31=^TVariantFieldRec38;
  PVariant32=^TVariantFieldRec39;
  PVariant33=^TVariantFieldRec40;
  PVariant34=^TVariantFieldRec41;
  PVariant35=^TVariantFieldRec42;
  PVariant36=^TVariantFieldRec43;
  PVariant37=^TVariantFieldRec44;
  PVariant38=^TVariantFieldRec45;
  PVariant39=^TVariantFieldRec46;
  PVariant40=^TVariantFieldRec47;
  PVariant41=^TVariantFieldRec48;
  PVariant42=^TVariantFieldRec49;
  PVariant43=^TVariantFieldRec50;
  PVariant44=^TVariantFieldRec51;
  PVariant45=^TVariantFieldRec52;
  PVariant46=^TVariantFieldRec53;
  PVariant47=^TVariantFieldRec54;
  PVariant48=^TVariantFieldRec55;
  PVariant49=^TVariantFieldRec56;
  PVariant50=^TVariantFieldRec57;
  PVariant51=^TVariantFieldRec58;
  PVariant52=^TVariantFieldRec59;
  PVariant53=^TVariantFieldRec60;
  PVariant54=^TVariantFieldRec62;
  PVariant55=^TVariantFieldRec63;
  PVariant56=^TVariantFieldRec64;
  PVariant57=^TVariantFieldRec65;
  PVariant58=^TVariantFieldRec66;
  PVariant59=^TVariantFieldRec67;
  PVariant60=^TVariantFieldRec68;
  PVariant61=^TVariantFieldRec69;
  PVariant62=^TVariantFieldRec70;
  PVariant63=^TVariantFieldRec71;
  PVariant64=^TVariantFieldRec72;
  PVariant65=^TVariantFieldRec73;
  PVariant66=^TVariantFieldRec75;
  PVariant67=^TVariantFieldRec76;
  PVariant68=^TVariantFieldRec77;
  PVariant69=^TVariantFieldRec79;
  PVariant70=^TVariantFieldRec80;
  PVariant71=^TVariantFieldRec81;
  PVariant72=^TVariantFieldRec83;
  PVariant73=^TVariantFieldRec84;
  PVariant74=^TVariantFieldRec85;
  PVariant75=^TVariantFieldRec86;
  PVariant76=^TVariantFieldRec87;
  PVariant77=^TVariantFieldRec88;
  PVariant78=^TVariantFieldRec89;
  PVariant79=^TVariantFieldRec91;
  PVariant80=^TVariantFieldRec93;
  PVariant81=^TVariantFieldRec94;
  PVariant82=^TVariantFieldRec95;
  PVariant83=^TVariantFieldRec96;
  PVariant84=^TVariantFieldRec97;
  PVariant85=^TVariantFieldRec98;
  PVariant86=^TVariantFieldRec99;
  PVariant87=^TVariantFieldRec100;
  PVariant88=^TVariantFieldRec101;
  PVariant89=^TVariantFieldRec102;
  PVariant90=^TVariantFieldRec103;
  PVariant91=^TVariantFieldRec104;
  PVariant92=^TVariantFieldRec105;
  PVariant93=^TVariantFieldRec106;
  PVariant94=^TVariantFieldRec108;
  PVariant95=^TVariantFieldRec109;
  PVariant96=^TVariantFieldRec110;
  PVariant97=^TVariantFieldRec111;
var
  UILong2View: NlB absolute UILong2;
  UILongView: TWriteProc absolute UILong;
  DigiLong3View: NliQ absolute DigiLong3;
  RegFLongView: TReadProc absolute RegFLong;
  KermitStatesBuffer: array[0..65519] of byte absolute KermitStates;
  KermFlag4Buffer: array[0..65519] of byte absolute KermFlag4;
  KermFlag5Buffer: array[0..65519] of byte absolute KermFlag5;
  KermitSendBuffer: array[0..65519] of byte absolute KermitSend;
  KermitRecvBuffer: array[0..65519] of byte absolute KermitRecv;
  KermitEndBuffer: array[0..65519] of byte absolute KermitEnd;
  KermFlagValue: byte absolute KermFlag;
  KermNumValue: byte absolute KermNum;
  KermitLocalValue: byte absolute KermitLocal;
  KermFlag3Value: byte absolute KermFlag3;
  KermitWaitValue: byte absolute KermitWait;
  KermitReplyValue: byte absolute KermitReply;
  KermNum2Index: integer absolute KermNum2;
  KermNum3Index: integer absolute KermNum3;
  KermitRetriesIndex: integer absolute KermitRetries;
  XferLong6Index: integer absolute XferLong6;
  DigiNum3Index: integer absolute DigiNum3;
  DigiNum3Word: word absolute DigiNum3;
  KermFlag2View: TByteArray16 absolute KermFlag2;
  KermitRemoteView: TByteArray16 absolute KermitRemote;
{$F+}
function GetApKermit(Arg2: pointer; Arg3: integer): word; forward;
procedure AllocateApKermit(var Arg8; Arg9: integer; Arg4: integer; Arg2: TByteArray16; Arg3: integer); forward;
procedure DispatchApKermit(Arg2: pointer; Arg3: byte); forward;
procedure SetApKermit2(Arg3: pointer); forward;
procedure SetApKermit5(Arg2: pointer; Arg3: byte); forward;
procedure DispatchApKermit2(Arg3: pointer); forward;
function GetApKermit2(Arg3: pointer): boolean; forward;
procedure SetApKermit6(Arg3: pointer); forward;
procedure SetApKermit7(Arg3: pointer); forward;
procedure RunApKermit(Arg3: pointer); forward;
procedure SetApKermit8(Arg: pointer; var Arg3); forward;
procedure PutToChar(Arg2: pointer; Arg3: byte); forward;
procedure PollApKermit(Arg10: pointer; var Arg9; var Arg; var Arg3); forward;
procedure SetApKermit9(Arg: pointer; Arg2: byte; Arg3: integer); forward;
procedure SetApKermit10(Arg4: pointer; Arg: byte; Arg2: byte; Arg3: integer); forward;
procedure ScanApKermit(Arg3: pointer); forward;
function GetApKermit3(Arg3: pointer): boolean; forward;
function RunApKermit2(Arg3: pointer): boolean; forward;
function GetApKermit5(Arg2: pointer; Arg3: integer): integer; forward;
procedure SetApKermit11(Arg2: pointer; Arg3: integer); forward;
procedure SetApKermit12(Arg2: pointer; Arg3: integer); forward;
procedure SetApKermit13(Arg3: pointer); forward;
procedure DispatchApKermit3(Arg3: pointer); forward;
function GetApKermit6(Arg3: pointer): boolean; forward;
procedure DispatchApKermit4(Arg3: pointer); forward;
procedure ApKermitClearBuffer(Arg10: pointer; var Arg9; var Arg; var Arg3); forward;
function ApKermitReadBlock(Arg9: pointer; var Arg; var Arg3): boolean; forward;
procedure DispatchApKermit5(Arg3: pointer); forward;
function GetApKermit7(Arg3: pointer): boolean; forward;
procedure ApKermitCopyData(Arg3: pointer); forward;
procedure ApKermitCheckStatus(Arg9: pointer; var Arg; Arg2: integer; Arg3: byte); forward;
procedure RunApKermit4(Arg9: integer; Arg4: integer; var Arg2; Arg3: integer); forward;
procedure SetApKermit14(Arg3: pointer); forward;
procedure ApKermitWriteText(Arg3: pointer); forward;
procedure ProcessApKermit(Arg2: pointer; Arg3: byte); forward;
procedure ProcessApKermit2(Arg2: pointer; Arg3: integer); forward;
procedure ApKermitCopyData2(Arg3: pointer); forward;
procedure SetApKermit15(Arg2: pointer; Arg3: byte); forward;
procedure RunApKermit5(Arg2: pointer; Arg3: byte); forward;
procedure ApKermitCopyData3(Arg3: pointer); forward;
procedure ApKermitCopyData4(Arg3: pointer); forward;
procedure ApKermitCopyData5(Arg: pointer; Arg3: string); forward;
function GetApKermit8(Arg3: pointer): boolean; forward;
function GetApKermit9(Arg2: pointer; Arg3: integer): boolean; forward;
procedure RunApKermit6(Arg3: pointer); forward;
procedure RunApKermit7(Arg3: pointer); forward;
procedure ApKermitStartTimerPacket(Arg3: pointer); forward;
{ Flag is set. }
function FlagIsSet(a, b: word): boolean; inline($5A/$58/$21/$D0/$74/$02/$B0/$01);
{ Set flag. }
procedure SetFlag(var f: word; m: word); inline($58/$5F/$07/$26/$09/$05);
{ Ctl . }
function Ctl(c: byte): byte; inline($58/$35/$40/$00);
{ Hi bit. }
function HiBit(c: byte): byte; inline($58/$0D/$80/$00);
{ Inc . }
function Inc64(w: word): word; inline($58/$40/$25/$3F/$00);
{ Is ctl. }
function IsCtl(c: byte): boolean; inline(
  $58/$25/$7F/$00/$3D/$20/$00/$7D/$06/$B8/$01/$00/$E9/$0E/$00/$3D/$7F/$00/$75/$06/$B8/$01/$00/$E9/$03/$00/$B8/$00/$00);
{ Is hi bit. }
function IsHiBit(c: byte): boolean; inline($58/$3D/$80/$00/$7D/$06/$B8/$00/$00/$E9/$03/$00/$B8/$01/$00);
{ To char. }
function ToChar(c: byte): byte; inline($58/$05/$20/$00);
{ Un char. }
function UnChar(c: byte): byte; inline($58/$2D/$20/$00);
{ Clear flag. }
procedure ClearFlag(var f: word; m: word); inline($58/$5F/$07/$F7/$D0/$26/$21/$05);
{ Return the Kermit packet. }
function GetApKermit(Arg2: pointer; Arg3: integer): word;
begin
  with PVariant(Arg2)^ do
  begin
    if (ItemIndex=0) then
      GetApKermit := 1
    else
    begin
      if (longint(Arg3)=ItemWord) then
        GetApKermit := 1
      else
        GetApKermit := (longint((Arg3 + 1)) mod (ItemWord + 1));
    end;
  end;
end;
{ Init kermit. }
procedure InitKermit(var Arg; Arg2: integer; Arg3: integer);
begin
  AllocateApKermit(Arg, Arg2, Arg3, KermFlag2View, XferLong6Index);
end;
{ Install the service routine. }
procedure AllocateApKermit(var Arg8; Arg9: integer; Arg4: integer; Arg2: TByteArray16; Arg3: integer);
var Total2: longint;
  Val22: byte absolute Total2;
  ParamView: TDataView absolute Arg4;
  Temp3: TDataView absolute Arg2;
begin
  DigiNum3Index := 0;
  longint(Arg8) := 0;
  ApAbsPclSetStatus(Val22, ParamView.Total, Arg3);
  if (DigiNum3Index=0) then
  begin
    if (not TryGetMem(Arg8, 98)) then
    begin
      DigiLong3View(ParamView.Total, 8);
      FreeApAbsPcl(Val22);
    end
    else
    begin
      YL(pointer(Arg8))^ := Total2;
      with PVariant18(pointer(Arg8))^ do
      begin
        with PVariant29(ItemPtr17)^ do
        begin
          if ((not TryGetMem(ItemValue47, 1024)) or (not TryGetMem(ItemValue54, 2048))) then
          begin
            DigiLong3View(ParamView.Total, 8);
            FreeApAbsPcl(Val22);
          end
          else
          begin
            if (not TryGetMem(ItemValue58, 3286)) then
            begin
              ReleaseMem(ItemValue47, 1024);
              ReleaseMem(ItemValue54, 2048);
              DigiLong3View(ParamView.Total, 8);
              FreeApAbsPcl(Val22);
            end
            else
            begin
              ItemValue69 := 7;
              ItemCount20 := 0;
              ItemIndex43 := Temp3.Val;
              ItemValue72 := 0;
              ItemIndex36 := (KermitLocalValue * 18);
              ItemValue50 := 0;
              ItemValue51 := 0;
              ItemField13 := Arg2;
              ItemValue48 := 32;
              ItemValue52 := KermFlagValue;
              ItemValue70 := 1;
              ItemValue53 := 0;
              ItemValue55 := 0;
              ItemIndex38 := 0;
              ItemIndex37 := 0;
              ItemValue56 := 0;
              ItemValue57 := 0;
              ItemIndex44 := KermNum2Index;
              ItemIndex45 := KermNum3Index;
              ItemPtr24 := @ApKermitRemoveFile;
              ItemPtr23 := @RunApKermit3;
              ItemValue71 := KermitStatesBuffer[(ItemValue49 - 48)];
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Free ap kermit. }
procedure FreeApKermit(var Arg3);
begin
  with PVariant39(pointer(Arg3))^ do
  begin
    with PVariant50(ItemPtr30)^ do
      ReleaseMem(ItemValue78, 3286);
    ReleaseMem(ItemValue76, 1024);
    ReleaseMem(ItemValue77, 2048);
    FreeApAbsPcl(ItemValue75);
  end;
  ReleaseMem(Arg3, 98);
end;
{ Set the Kermit packet. }
procedure SetApKermit(Arg2: pointer; Arg3: integer);
var Num7: word absolute Arg3;
begin
  with PVariant60(Arg2)^ do
  begin
    with PVariant70(ItemPtr48)^ do
    begin
      if (Num7>1024) then
      begin
        DigiLong3View(ItemCount43, 18904);
        exit;
      end;
      if (Num7>0) then
      begin
        SetFlag(ItemWord23, 8192);
        with ItemField19 do
        begin
          ItemValue31 := (ItemValue31 or 2);
          ItemIndex26 := Arg3;
        end;
        DispatchApKermit(Arg2, 2);
        exit;
      end;
      ClearFlag(ItemWord23, 8192);
    end;
    with ItemField19 do
      ItemValue31 := (ItemValue31 and 253);
  end;
end;
{ Dispatch the Kermit packet. }
procedure DispatchApKermit(Arg2: pointer; Arg3: byte);
begin
  with PVariant79(Arg2)^ do
  begin
    with ItemField25 do
    begin
      case Arg3 of
        1:
          ItemValue133 := 49;
        2:
          ItemValue133 := 50;
        5:
          ItemValue133 := 51;
      else
        DigiLong3View(YL(ItemPtr65)^, 18904);
        ItemValue133 := 49;
      end;
      PDataView(ItemPtr65)^.Val14 := KermitStatesBuffer[(ItemValue133 - 48)];
    end;
  end;
end;
{ Set the Kermit packet. }
procedure SetApKermit2(Arg3: pointer);
var padL: array[1..4] of byte;
begin
  with PVariant2(YP(Arg3)^)^ do
  begin
    if (ItemValue=0) then
    begin
      ItemCount2 := 0;
      ItemIndex2 := 0;
    end;
    ItemCount := 0;
    ItemCount3 := 0;
    ItemCount4 := 0;
    ItemIndex3 := 0;
    ItemIndex4 := 0;
  end;
end;
{ Set the Kermit packet. }
procedure SetApKermit3(Arg3: pointer);
begin
  with PVariant9(Arg3)^ do
  begin
    with PVariant10(ItemPtr10)^ do
    begin
      PDataView(ItemPtr11)^.Val19 := 1;
      ItemValue36 := 0;
      DigiNum3Index := 0;
      SetApKermit2(Arg3);
      DigiNum3Index := 9909;
      ShowFirstStatus(Arg3);
      ItemValue33 := 0;
      ItemValue32 := 0;
      ApKermitStartTimerPacket(Arg3);
      ShowLastStatus(Arg3);
      PDataView(ItemPtr11)^.Val19 := 0;
    end;
  end;
end;
{ Set the Kermit packet. }
procedure SetApKermit4(Arg3: pointer);
begin
  with PVariant11(Arg3)^ do
  begin
    with PVariant12(ItemPtr12)^ do
    begin
      ItemValue39 := 1;
      ItemIndex30 := 1;
      PDataView(ItemPtr13)^.Val19 := 1;
      DigiNum3Index := 0;
      SetApKermit2(Arg3);
      DigiNum3Index := 9909;
      ShowFirstStatus(Arg3);
      ItemValue38 := 0;
      ItemValue37 := 4;
      ApKermitStartTimerPacket(Arg3);
      ShowLastStatus(Arg3);
      PDataView(ItemPtr13)^.Val19 := 0;
    end;
  end;
end;
{ Set the Kermit packet. }
procedure SetApKermit5(Arg2: pointer; Arg3: byte);
begin
  with PVariant13(Arg2)^ do
  begin
    with PVariant14(ItemPtr14)^ do
    begin
      if ((ItemValue41=0) or ((ItemValue40=49) or (ItemValue40=50))) then
        ItemCount14 := word(UpdateChecksum(Arg3, ItemIndex32));
    end;
    if ((ItemValue41=0) or (ItemValue40=51)) then
      ItemIndex31 := UpdateCrcKermit(Arg3, ItemIndex31);
  end;
end;
{ Dispatch the Kermit packet. }
procedure DispatchApKermit2(Arg3: pointer);
var Idx3: integer;
  Num8: word absolute Idx3;
  Val23: byte;
  Val24: byte;
begin
  with PVariant15(Arg3)^ do
  begin
    with PVariant16(ItemPtr15)^ do
    begin
      if (ItemValue43<>0) then
        Val24 := ItemValue42
      else
        Val24 := 49;
      case Val24 of
        49:
        begin
          Idx3 := ItemValue44;
          Val23 := ToChar((((Num8 shr 6) + word(Idx3)) and 63));
          UILongView(ItemCount15, Val23);
        end;
        50:
        begin
          Idx3 := ItemIndex34;
          Val23 := ToChar(((Num8 shr 6) and 63));
          UILongView(ItemCount15, Val23);
          Val23 := ToChar((Idx3 and 63));
          UILongView(ItemCount15, Val23);
        end;
        51:
        begin
          Idx3 := ItemIndex33;
          Val23 := ToChar(((Num8 shr 12) and 15));
          UILongView(ItemCount15, Val23);
          Val23 := ToChar(((Num8 shr 6) and 63));
          UILongView(ItemCount15, Val23);
          Val23 := ToChar((Idx3 and 63));
          UILongView(ItemCount15, Val23);
        end;
      end;
    end;
  end;
end;
{ Return the Kermit packet. }
function GetApKermit2(Arg3: pointer): boolean;
var Idx4: integer;
  Num9: word absolute Idx4;
  Num10: word;
  Idx5: integer absolute Num10;
  Val25: byte;
  Val26: byte;
begin
  with PVariant17(Arg3)^ do
  begin
    with PVariant19(ItemPtr16)^ do
    begin
      GetApKermit2 := false;
      SetApKermit8(Arg3, Val25);
      if (DigiNum3Index=0) then
      begin
        if (ItemValue46<>0) then
          Val26 := ItemValue45
        else
          Val26 := 49;
        case Val26 of
          49:
          begin
            Idx4 := ItemValue59;
            Num9 := (((Num9 shr 6) + word(Idx4)) and 63);
            if (Val25<>Idx4) then exit;
          end;
          50:
          begin
            Idx4 := ItemIndex39;
            Num10 := ((Num9 shr 6) and 63);
            if (Val25<>Idx5) then exit;
            SetApKermit8(Arg3, Val25);
            if (DigiNum3Index<>0) then exit;
            Idx5 := (Idx4 and 63);
            if (Val25<>Idx5) then exit;
          end;
          51:
          begin
            Idx4 := ItemIndex35;
            Num10 := ((Num9 shr 12) and 15);
            if (Val25<>Idx5) then exit;
            SetApKermit8(Arg3, Val25);
            if (DigiNum3Index<>0) then exit;
            Num10 := ((Num9 shr 6) and 63);
            if (Val25<>Idx5) then exit;
            SetApKermit8(Arg3, Val25);
            if (DigiNum3Index<>0) then exit;
            Idx5 := (Idx4 and 63);
            if (Val25<>Idx5) then exit;
          end;
        end;
        GetApKermit2 := true;
      end;
    end;
  end;
end;
{ Set the Kermit packet. }
procedure SetApKermit6(Arg3: pointer);
begin
  if (KermFlag3Value<>0) then exit;
  with PVariant20(Arg3)^ do
  begin
    with PVariant21(ItemPtr18)^ do
    begin
      KermFlag3Value := 1;
      if (KermNumValue<>0) then
        ApKermitCopyData5(Arg3, 'Canceled')
      else
      begin
        if (ItemValue60<>0) then
          ItemValue61 := 1
        else
        begin
          ItemIndex40 := 1;
          POctet(ItemPtr19)^ := 68;
          ProcessApKermit(Arg3, 90);
        end;
      end;
    end;
  end;
  KermFlag3Value := 0;
end;
{ Set the Kermit packet. }
procedure SetApKermit7(Arg3: pointer);
var Idx3: integer;
  padL: array[1..4] of byte;
begin
  with PVariant22(YP(Arg3)^)^ do
  begin
    Idx3 := DigiNum3Index;
    SetApKermit6(Arg3);
    DigiLong3View(ItemCount16, 9902);
  end;
  SetApAbsPcl4(Arg3, 0, 0);
  if (Idx3<>2926) then
    DigiNum3Index := Idx3;
end;
{ Call the Kermit packet. }
procedure RunApKermit(Arg3: pointer);
begin
  with PVariant23(Arg3)^ do
  begin
    with PVariant24(ItemPtr20)^ do
      UILongView(ItemCount17, ItemValue63);
  end;
end;
{ Set the Kermit packet. }
procedure SetApKermit8(Arg: pointer; var Arg3);
begin
  with PVariant25(Arg)^ do
  begin
    with PVariant26(ItemPtr21)^ do
      ApComStartTimer(ItemCount18, Arg3, ItemIndex41);
  end;
  if (DigiNum3Index=0) then
    byte(Arg3) := UnChar(byte(Arg3));
end;
{ Put to char. }
procedure PutToChar(Arg2: pointer; Arg3: byte);
var padL: array[1..8] of byte;
begin
  UILongView(YL(YP(Arg2)^)^, ToChar(Arg3));
end;
{ Poll the Kermit packet. }
procedure PollApKermit(Arg10: pointer; var Arg9; var Arg; var Arg3);
var Val27: byte;
  Val28: byte;
  Val23: byte;
  Val24: byte;
begin
  Val27 := 0;
  Val28 := 0;
  Val23 := 0;
  Val24 := 0;
  integer(Arg3) := 1;
  with PVariant27(Arg10)^ do
  begin
    with PVariant28(ItemPtr22)^ do
    begin
      with ItemField14 do
      begin
        repeat
          ApComStartTimer(ItemCount19, Arg9, ItemIndex42);
          if (DigiNum3Index<>0) then exit;
          SetApKermit5(Arg10, byte(Arg9));
          inc(integer(Arg));
          if ((byte(Arg9)=ItemValue65) and ((ItemValue67<>0) and (Val23=0))) then
          begin
            if (Val28<>0) then exit;
            Val23 := 1;
          end
          else
          begin
            if (byte(Arg9)=ItemValue64) then
            begin
              if (Val28<>0) then
              begin
                if (Val23<>0) then
                  byte(Arg9) := (byte(Arg9) or 128);
                exit;
              end
              else
                Val28 := 1;
            end
            else
            begin
              if ((byte(Arg9)=ItemValue66) and ((ItemValue68<>0) and (Val24=0))) then
              begin
                if (Val28<>0) then
                begin
                  if (Val23<>0) then
                    byte(Arg9) := (byte(Arg9) or 128);
                  exit;
                end
                else
                begin
                  ApComStartTimer(ItemCount19, Arg9, ItemIndex42);
                  if (DigiNum3Index<>0) then exit;
                  SetApKermit5(Arg10, byte(Arg9));
                  Val24 := 1;
                  inc(integer(Arg));
                  integer(Arg3) := UnChar(byte(Arg9));
                end;
              end
              else
              begin
                Val27 := 1;
                if ((Val23<>0) and (ItemValue67<>0)) then
                  byte(Arg9) := (byte(Arg9) or 128);
                if (Val28<>0) then
                begin
                  if (((ItemValue64 or 128)=byte(Arg9)) or (((ItemValue68<>0) and ((ItemValue66 or 128)=byte(Arg9))) or ((
  (
  ItemValue67<>0) and ((ItemValue65 or 128)=byte(Arg9))) or (byte(Arg9)=ItemValue66)))) then continue;
                  byte(Arg9) := Ctl(byte(Arg9));
                end;
              end;
            end;
          end;
        until (Val27<>0);
      end;
    end;
  end;
end;
{ Set the Kermit packet. }
procedure SetApKermit9(Arg: pointer; Arg2: byte; Arg3: integer);
var Val27: byte;
  Val29: byte absolute Arg3;
  Num7: word absolute Arg3;
begin
  with PVariant30(Arg)^ do
  begin
    with PVariant31(ItemPtr25)^ do
    begin
      ItemCount22 := 0;
      ItemIndex47 := 0;
      UILongView(ItemCount21, 1);
      if (Num7<=96) then
      begin
        PutToChar(Arg, Val29);
        PutToChar(Arg, ItemValue73);
        UILongView(ItemCount21, Arg2);
        SetApKermit5(Arg, ToChar(Val29));
        SetApKermit5(Arg, ToChar(ItemValue73));
        SetApKermit5(Arg, Arg2);
      end
      else
      begin
        dec(Arg3, 2);
        PutToChar(Arg, 0);
        PutToChar(Arg, ItemValue73);
        UILongView(ItemCount21, Arg2);
        Val27 := 32;
        inc(Val27, ToChar(ItemValue73));
        inc(Val27, Arg2);
        PutToChar(Arg, (Num7 div 95));
        inc(Val27, ToChar((Num7 div 95)));
        PutToChar(Arg, (Num7 mod 95));
        inc(Val27, ToChar((Num7 mod 95)));
        Val27 := ((Val27 + (Val27 shr 6)) and 63);
        PutToChar(Arg, Val27);
        SetApKermit5(Arg, ToChar(0));
        SetApKermit5(Arg, ToChar(ItemValue73));
        SetApKermit5(Arg, Arg2);
        SetApKermit5(Arg, ToChar((Num7 div 95)));
        SetApKermit5(Arg, ToChar((Num7 mod 95)));
        SetApKermit5(Arg, ToChar(Val27));
      end;
      ItemIndex46 := ItemIndex48;
    end;
  end;
end;
{ Set the Kermit packet. }
procedure SetApKermit10(Arg4: pointer; Arg: byte; Arg2: byte; Arg3: integer);
var Val29: byte absolute Arg3;
  padL: array[1..2] of byte;
begin
  with PVariant32(Arg4)^ do
  begin
    with PVariant33(ItemPtr26)^ do
    begin
      ItemCount24 := 0;
      ItemIndex49 := 0;
      UILongView(ItemCount23, 1);
      PutToChar(Arg4, Val29);
      PutToChar(Arg4, Arg2);
      UILongView(ItemCount23, Arg);
    end;
  end;
  SetApKermit5(Arg4, ToChar(Val29));
  SetApKermit5(Arg4, ToChar(Arg2));
  SetApKermit5(Arg4, Arg);
end;
{ Scan the Kermit packet. }
procedure ScanApKermit(Arg3: pointer);
var Val27: byte;
  Idx4: integer;
  Num9: word absolute Idx4;
begin
  with PVariant34(Arg3)^ do
  begin
    with PVariant35(ItemPtr27)^ do
    begin
      Idx4 := 0;
      while (Num9<=1024) do
      begin
        ApComStartTimer(ItemCount25, Val27, ItemIndex50);
        if (DigiNum3Index<>0) then exit;
        if (Val27=1) then exit;
        inc(Idx4);
      end;
      DigiLong3View(ItemCount25, 9929);
    end;
  end;
end;
{ Return the Kermit packet. }
function GetApKermit3(Arg3: pointer): boolean;
var padL: array[1..2] of byte;
begin
  with PVariant36(Arg3)^ do
    GetApKermit3 := ((ItemIndex52>0) and (GetApKermit(Arg3, ItemIndex51)=word(ItemIndex52)));
end;
{ Call the Kermit packet. }
function RunApKermit2(Arg3: pointer): boolean;
var Idx4: integer;
  { Return the Kermit packet. }
  function GetApKermit4(Idx6: integer): integer;
  begin
    dec(Idx6);
    if (Idx6<1) then
      Idx6 := PDataView(Arg3)^.Idx2;
    GetApKermit4 := Idx6;
  end;
begin
  with PVariant37(Arg3)^ do
  begin
    with PVariant38(ItemPtr28)^ do
    begin
      if (ItemIndex53=ItemIndex54) then
      begin
        RunApKermit2 := false;
        exit;
      end;
    end;
    RunApKermit2 := true;
    Idx4 := ItemIndex53;
    repeat
      if (PDataView(ItemPtr29)^.Buf7[Idx4].f=0) then exit;
      Idx4 := GetApKermit4(Idx4);
    until (GetApKermit4(ItemIndex54)=Idx4);
    RunApKermit2 := false;
  end;
end;
{ Return the Kermit packet. }
function GetApKermit5(Arg2: pointer; Arg3: integer): integer;
var Idx7: integer;
  Num11: word absolute Idx7;
begin
  with PVariant40(Arg2)^ do
  begin
    GetApKermit5 := (-1);
    Idx7 := ItemIndex56;
    repeat
      if (PDataView(ItemPtr31)^.Buf5[Idx7].f=Arg3) then
      begin
        GetApKermit5 := Idx7;
        exit;
      end;
      Num11 := GetApKermit(Arg2, Idx7);
    until (GetApKermit(Arg2, ItemIndex55)=word(Idx7));
  end;
end;
{ Set the Kermit packet. }
procedure SetApKermit11(Arg2: pointer; Arg3: integer);
var Idx3: integer;
begin
  with PVariant41(Arg2)^ do
  begin
    Idx3 := GetApKermit5(Arg2, Arg3);
    if (Idx3<0) then exit;
    PDataView(ItemPtr32)^.Buf7[Idx3].f := 1;
    if (Idx3=ItemIndex57) then
      ItemWord15 := GetApKermit(Arg2, ItemIndex57);
  end;
end;
{ Set the Kermit packet. }
procedure SetApKermit12(Arg2: pointer; Arg3: integer);
var padL: array[1..2] of byte;
begin
  with PVariant42(Arg2)^ do
  begin
    ItemWord16 := GetApKermit(Arg2, ItemIndex58);
    if (ItemIndex58=ItemIndex59) then
      ItemWord17 := GetApKermit(Arg2, ItemIndex59);
    PDataView(ItemPtr33)^.Buf5[ItemIndex58].f := Arg3;
    if (ItemIndex59=0) then
      ItemIndex59 := 1;
  end;
end;
{ Set the Kermit packet. }
procedure SetApKermit13(Arg3: pointer);
begin
  with PDataView(Arg3)^ do
    Val15 := Val16;
end;
{ Dispatch the Kermit packet. }
procedure DispatchApKermit3(Arg3: pointer);
var Val27: byte;
  Val28: byte;
  Val23: byte;
  Temp4: boolean;
  Val24: byte absolute Temp4;
  Val30: byte;
begin
  with PVariant43(Arg3)^ do
  begin
    with PVariant44(ItemPtr34)^ do
    begin
      if (PDataView(ItemPtr35)^.Temp<>0) then
        SetApKermit7(Arg3)
      else
      begin
        ScanApKermit(Arg3);
        if (DigiNum3Index=0) then
        begin
          ItemCount27 := 0;
          ItemIndex62 := 0;
          Val30 := 32;
          SetApKermit8(Arg3, Val27);
          if (DigiNum3Index=0) then
          begin
            Temp4 := (Val27=0);
            ItemIndex60 := Val27;
            SetApKermit5(Arg3, ToChar(Val27));
            SetApKermit8(Arg3, Val27);
            if (DigiNum3Index=0) then
            begin
              ItemIndex61 := Val27;
              SetApKermit5(Arg3, ToChar(Val27));
              inc(Val30, ToChar(Val27));
              ApComStartTimer(ItemCount26, Val27, ItemIndex63);
              if (DigiNum3Index=0) then
              begin
                ItemValue79 := Val27;
                SetApKermit5(Arg3, Val27);
                inc(Val30, Val27);
                if (Val24<>0) then
                begin
                  SetApKermit8(Arg3, Val28);
                  SetApKermit5(Arg3, ToChar(Val28));
                  SetApKermit8(Arg3, Val23);
                  SetApKermit5(Arg3, ToChar(Val23));
                  ItemIndex60 := ((Val28 * 95) + Val23);
                  inc(Val30, ToChar(Val28));
                  inc(Val30, ToChar(Val23));
                  Val30 := ((Val30 + (Val30 shr 6)) and 63);
                  SetApKermit8(Arg3, Val28);
                  if (Val28<>Val30) then
                  begin
                    DigiLong3View(ItemCount26, 19915);
                    exit;
                  end;
                  SetApKermit5(Arg3, ToChar(Val28));
                  inc(ItemIndex60, 2);
                end;
                if (ItemValue82<>0) then
                  dec(ItemIndex60, KermFlag4Buffer[(ItemValue80 - 48)])
                else
                  dec(ItemIndex60, KermitWaitValue);
                if (ItemIndex60<0) then
                  ItemIndex60 := 0;
                case ItemValue79 of
                  83, 89:
                    ItemValue81 := 0;
                else
                  ItemValue81 := 1;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Return the Kermit packet. }
function GetApKermit6(Arg3: pointer): boolean;
var Val28: byte;
  Idx7: integer;
  Num11: word absolute Idx7;
  padL: array[1..4] of byte;
begin
  with PVariant45(YP(Arg3)^)^ do
  begin
    GetApKermit6 := false;
    Idx7 := 0;
    repeat
      if (PDataView(ItemPtr36)^.Temp<>0) then
      begin
        SetApKermit7(Arg3);
        exit;
      end;
      if (UILong2View(ItemCount28)=0) then exit;
      RegFLongView(ItemCount28, Val28);
      if (DigiNum3Index<>0) then exit;
      if (Val28=1) then
      begin
        GetApKermit6 := true;
        exit;
      end;
      inc(Idx7);
    until (Num11>1024);
    if (Num11>=1024) then
      DigiLong3View(ItemCount28, 9929);
  end;
end;
{ Dispatch the Kermit packet. }
procedure DispatchApKermit4(Arg3: pointer);
var Val27: byte;
  padX: byte;
  padL: array[1..2] of byte;
begin
  with PVariant46(Arg3)^ do
  begin
    with PVariant47(ItemPtr37)^ do
    begin
      if (PDataView(ItemPtr38)^.Temp<>0) then
        SetApKermit7(Arg3)
      else
      begin
        ItemCount30 := 0;
        ItemIndex66 := 0;
        SetApKermit8(Arg3, Val27);
        if (DigiNum3Index=0) then
        begin
          if (ItemValue86<>0) then
            ItemIndex64 := (Val27 - KermFlag5Buffer[(ItemValue84 - 48)])
          else
            ItemIndex64 := (Val27 - KermitReplyValue);
          SetApKermit5(Arg3, ToChar(Val27));
          SetApKermit8(Arg3, Val27);
          if (DigiNum3Index<>0) then exit;
          ItemIndex65 := Val27;
          SetApKermit5(Arg3, ToChar(Val27));
          ApComStartTimer(ItemCount29, Val27, ItemIndex67);
          if (DigiNum3Index<>0) then exit;
          ItemValue83 := Val27;
          SetApKermit5(Arg3, Val27);
          case ItemValue83 of
            83, 89:
              ItemValue85 := 0;
          else
            ItemValue85 := 1;
          end;
        end;
      end;
    end;
  end;
end;
{ Check the file operation. }
procedure ApKermitRemoveFile(Arg3: pointer);
begin
  with PVariant48(Arg3)^ do
  begin
    with PVariant49(ItemPtr39)^ do
    begin
      if (ItemValue89<>0) then
      begin
        if (ItemValue87<>0) then
        begin
          ItemCount31 := filesize(ItemField15);
          getftime(ItemField15, ItemCount32);
          close(ItemField15);
          if (ioresult<>0) then;
          ReleaseMem(ItemValue88, 8192);
          ItemValue89 := 0;
        end
        else
          ApAbsPclWriteBlock(Arg3);
        if ((ItemWord18>=1) and (POctet(ItemPtr40)^=68)) then
        begin
          erase(ItemField15);
          if (ioresult=0) then;
        end;
      end;
    end;
  end;
end;
{ Initialise the work area. }
procedure ApKermitClearBuffer(Arg10: pointer; var Arg9; var Arg; var Arg3);
var Idx3: integer;
  Val28: byte absolute Idx3;
  Num8: word absolute Idx3;
  Idx7: integer;
  Val24: byte absolute Idx7;
  Num11: word absolute Idx7;
  Idx8: integer;
  Num12: word absolute Idx8;
  Val26: byte;
begin
  with PVariant51(Arg10)^ do
  begin
    with PVariant52(ItemPtr41)^ do
    begin
      byte(Arg9) := 0;
      Idx3 := 1;
      Idx8 := 1;
      while (Num8<=word(Arg)) do
      begin
        if ((ItemValue92<>0) and (ItemValue91<>68)) then
          PollApKermit(Arg10, Val26, Val28, Val24)
        else
        begin
          Idx7 := 1;
          inc(Idx3);
          ApComStartTimer(ItemCount33, Val26, ItemIndex68);
          SetApKermit5(Arg10, Val26);
        end;
        if (DigiNum3Index<>0) then exit;
        if (Idx7=1) then
        begin
          TDataView(Arg9).Buf2[Idx8] := Val26;
          inc(Idx8);
        end
        else
        begin
          if ((Num8 + Num11)<=((1024 - Num12) + 1)) then
          begin
            fillchar(TDataView(Arg9).Buf2[Idx8], Idx7, Val26);
            inc(Idx8, Idx7);
          end
          else
          begin
            DigiLong3View(ItemCount33, 9950);
            exit;
          end;
        end;
      end;
      integer(Arg) := (Idx8 - 1);
    end;
  end;
end;
{ Read the next block. }
function ApKermitReadBlock(Arg9: pointer; var Arg; var Arg3): boolean;
var Num9: word;
  Idx4: integer absolute Num9;
  Idx5: integer;
  Num10: word absolute Idx5;
  Idx9: integer;
  padL: array[1..4] of byte;
begin
  with PVariant53(YP(Arg9)^)^ do
  begin
    ApKermitReadBlock := false;
    DigiNum3Index := 0;
    Idx5 := integer(Arg3);
    blockread(ItemField16, Arg, Idx5, Num9);
    Idx9 := ioresult;
    if (Idx9<>0) then
    begin
      DigiLong3View(ItemCount34, (Idx9 + 0));
      ApKermitReadBlock := true;
      integer(Arg3) := 0;
      exit;
    end
    else
      integer(Arg3) := Idx4;
  end;
  ApKermitReadBlock := (Num9<Num10);
end;
{ Call the Kermit packet. }
function RunApKermit3(Arg4: pointer; var Arg2; Arg3: integer): byte;
var Idx4: integer;
  Val23: byte absolute Idx4;
  Num9: word absolute Idx4;
  Val24: byte;
  Idx8: integer;
  Val25: byte absolute Idx8;
  Buf12: array[1..255] of byte;
  Val31: byte absolute Buf12;
  Val32: byte;
  Num13: word;
  Idx10: integer absolute Num13;
  Idx11: integer;
  Buf13: array[1..2] of byte;
  Val33: byte absolute Buf13;
  Num7: word absolute Arg3;
  { Write the buffered data. }
  procedure PollApKermit2(var Temp5; var QC; var Idx6);
  var Val34: byte;
    Val35: byte;
    Val36: byte;
    Val37: byte;
  begin
    Val34 := 0;
    Val35 := 0;
    Val36 := 0;
    Val37 := 0;
    integer(Idx6) := 1;
    with PVariant54(Arg4)^ do
    begin
      with PVariant55(ItemPtr42)^ do
      begin
        with ItemField17 do
        begin
          repeat
            byte(QC) := TDataView(Arg2).Buf2[integer(Temp5)];
            inc(integer(Temp5));
            if ((byte(QC)=ItemValue94) and ((ItemValue96<>0) and (Val36=0))) then
            begin
              if (Val35<>0) then exit;
              Val36 := 1;
            end
            else
            begin
              if (byte(QC)=ItemValue93) then
              begin
                if (Val35<>0) then
                begin
                  if (Val36<>0) then
                    byte(QC) := (byte(QC) or 128);
                  exit;
                end
                else
                  Val35 := 1;
              end
              else
              begin
                if ((byte(QC)=ItemValue95) and ((ItemValue97<>0) and (Val37=0))) then
                begin
                  if (Val35<>0) then
                  begin
                    if (Val36<>0) then
                      byte(QC) := (byte(QC) or 128);
                    exit;
                  end
                  else
                  begin
                    Val37 := 1;
                    byte(QC) := TDataView(Arg2).Buf2[integer(Temp5)];
                    inc(integer(Temp5));
                    integer(Idx6) := UnChar(byte(QC));
                  end;
                end
                else
                begin
                  Val34 := 1;
                  if ((Val36<>0) and (ItemValue96<>0)) then
                    byte(QC) := (byte(QC) or 128);
                  if (Val35<>0) then
                  begin
                    if (((ItemValue93 or 128)=byte(QC)) or (((ItemValue97<>0) and ((ItemValue95 or 128)=byte(QC))) or (((
  ItemValue96<>0) and ((ItemValue94 or 128)=byte(QC))) or (byte(QC)=ItemValue95)))) then continue;
                    byte(QC) := Ctl(byte(QC));
                  end;
                end;
              end;
            end;
          until (Val34<>0);
        end;
      end;
    end;
  end;
begin
  with PVariant56(Arg4)^ do
  begin
    with PVariant57(ItemPtr43)^ do
    begin
      if (ItemValue99<>0) then
      begin
        DigiNum3Index := 0;
        RunApKermit3 := 1;
        if (ItemValue100=0) then
        begin
          DigiLong3View(ItemCount35, 103);
          exit;
        end;
        if FlagIsSet(ItemIndex70, 4) then
        begin
          if (FlagIsSet(PDataView(ItemPtr45)^.Val18, 2) and FlagIsSet(PDataView(ItemPtr45)^.Val17, 32)) then
            Val33 := 1
          else
            Val33 := 0;
          SetRTS(ItemPtr45, Val33);
        end;
        Idx11 := 0;
        Idx4 := 1;
        ItemIndex69 := 0;
        while ((Num9<=Num7) and (Idx11=0)) do
        begin
          PollApKermit2(Val23, Val24, Val25);
          if (Idx8>1) then
          begin
            inc(ItemIndex69, Idx8);
            fillchar(Val31, Idx8, Val24);
            Val32 := Val25;
            blockwrite(ItemField18, Val31, Val32, Num13);               { Write the buffered data. }
            Idx11 := ioresult;
            if (longint(Num13)<>Idx8) then
              Idx11 := 160;
          end
          else
          begin
            inc(ItemIndex69);
            blockwrite(ItemField18, Val24, 1, Num13);
            Idx11 := ioresult;
            if (Idx10<>1) then
              Idx11 := 160;
          end;
        end;
        if FlagIsSet(ItemIndex70, 4) then
          SetRTS(ItemPtr45, byte((Val33=0)));
        if (Idx11<>0) then
        begin
          DigiLong3View(ItemCount35, (Idx11 + 0));
          exit;
        end;
        RunApKermit3 := 0;
      end
      else
      begin
        Idx4 := 1;
        ItemIndex69 := 0;
        while (Num9<=Num7) do
        begin
          PollApKermit2(Val23, Val24, Val25);
          if (Idx8>1) then
          begin
            fillchar(PDataView(ItemPtr44)^.Buf2[(ItemIndex69 + 1)], Idx8, Val24);
            inc(ItemIndex69, Idx8);
          end
          else
          begin
            PDataView(ItemPtr44)^.Buf2[(ItemIndex69 + 1)] := Val24;
            inc(ItemIndex69);
          end;
        end;
        RunApKermit3 := byte(RunApAbsPcl4(Arg4, POctet(ItemPtr44)^, ItemIndex69));
      end;
      inc(ItemCount37, ItemWord19);
      inc(ItemCount38, ItemWord19);
      if (ItemCount36>0) then
        dec(ItemCount36, ItemWord19);
    end;
  end;
end;
{ Dispatch the Kermit packet. }
procedure DispatchApKermit5(Arg3: pointer);
label Branch;
var Val27: byte;
  Val28: byte;
begin
  with PVariant58(Arg3)^ do
  begin
    with PVariant59(ItemPtr46)^ do
    begin
      ItemIndex71 := 0;
      DispatchApKermit3(Arg3);
      if (DigiNum3Index=0) then
      begin
        if (ItemWord20>1024) then
          ItemIndex71 := 1024;
        ItemIndex72 := ItemIndex71;
        if (ItemIndex72<>0) then
        begin
          ApKermitClearBuffer(Arg3, POctet(ItemPtr47)^, ItemValue101, Val27);
          if (DigiNum3Index<>0) then goto Branch;
        end
        else
        begin
          if (ItemValue102<>78) then
            POctet(ItemPtr47)^ := 0;
        end;
        if (not GetApKermit2(Arg3)) then
        begin
          if ((DigiNum3Word mod 10000)=2926) then
            goto Branch
          else
            DigiLong3View(ItemCount39, 19915);
        end
        else
          ApComStartTimer(ItemCount39, Val28, ItemIndex73);
      end;
    end;
Branch:
    case DigiNum3Index of
      0:
      begin
      end;
      2923:
        ItemValue102 := 0;
      2926:
      begin
        SetApKermit7(Arg3);
        ItemValue102 := 69;
      end;
    else
      ItemValue102 := 69;
    end;
  end;
end;
{ Return the Kermit packet. }
function GetApKermit7(Arg3: pointer): boolean;
label Branch2;
var Val28: byte;
  Val23: byte;
begin
  with PVariant61(Arg3)^ do
  begin
    with PVariant62(ItemPtr49)^ do
    begin
      GetApKermit7 := false;
      if (not GetApKermit6(Arg3)) then
      begin
        if (DigiNum3Index=9902) then
          goto Branch2
        else
          exit;
      end;
      DigiNum3Index := 0;
      DispatchApKermit4(Arg3);
      if (DigiNum3Index=0) then
      begin
        ItemIndex76 := ItemIndex75;
        ApKermitClearBuffer(Arg3, POctet(ItemPtr50)^, ItemValue104, Val28);
        if (DigiNum3Index<>0) then goto Branch2;
        if (not GetApKermit2(Arg3)) then
        begin
          if ((DigiNum3Word mod 10000)=2926) then
            goto Branch2
          else
            DigiLong3View(ItemCount40, 19915);
        end
        else
        begin
          ApComStartTimer(ItemCount40, Val23, ItemIndex77);
          DigiNum3Index := 0;
        end;
      end;
    end;
Branch2:
    GetApKermit7 := true;
    case DigiNum3Index of
      0:
      begin
      end;
      2923:
        ItemValue105 := 0;
    else
      ItemValue105 := 69;
    end;
  end;
end;
{ Copy the data to the destination. }
procedure ApKermitCopyData(Arg3: pointer);
var Temp6: TStr67;
  Temp7: TStr8;
  Temp8: string absolute Temp7;
  Temp9: TStr4;
  Temp10: string absolute Temp9;
begin
  with PVariant63(Arg3)^ do
  begin
    with PVariant64(ItemPtr51)^ do
    begin
      move(POctet(ItemPtr52)^, ItemValue108, ItemIndex78);
      ItemValue107 := ItemValue106;
      if (not FlagIsSet(ItemIndex79, 2)) then
      begin
        fsplit(ItemText2, Temp6, Temp7, Temp9);
        ItemField20 := GetStrCase(ItemText3)+Temp8+Temp10;
        ItemField20 := UpperText(ItemText2);
      end;
    end;
  end;
end;
{ Ap kermit check status. }
procedure ApKermitCheckStatus(Arg9: pointer; var Arg; Arg2: integer; Arg3: byte);
var Idx3: integer;
  Val28: byte absolute Idx3;
  Num11: word;
  Idx7: integer absolute Num11;
  Num14: word absolute Arg2;
  padL: array[1..4] of byte;
begin
  with PVariant65(YP(Arg9)^)^ do
  begin
    if (Arg2=0) then exit;
    ApComCopyData(ItemPtr53, Arg, Arg2, Val28);
    if ((DigiNum3Index<>0) or (Idx3<>Arg2)) then
      DigiLong3View(ItemCount41, 12921)
    else
    begin
      for Num11 := 1 to Num14 do
      begin
        SetApKermit5(Arg9, TDataView(Arg).Buf2[Idx7]);
        if (DigiNum3Index<>0) then exit;
      end;
    end;
  end;
end;
{ Call the Kermit packet. }
procedure RunApKermit4(Arg9: integer; Arg4: integer; var Arg2; Arg3: integer);
var Buf14: array[1..5] of byte;
  Val30: byte absolute Buf14;
  ParamView: TDataView absolute Arg4;
begin
  ApKermitCheckStatus(ParamView.Addr, Arg2, Arg3, Val30);
end;
{ Set the Kermit packet. }
procedure SetApKermit14(Arg3: pointer);
var Val27: byte;
  padL: array[1..1] of byte;
begin
  with PVariant66(Arg3)^ do
  begin
    with PVariant67(ItemPtr54)^ do
    begin
      if FlagIsSet(ItemIndex84, 8192) then
      begin
        ClearFlag(ItemWord22, 16384);
        with ItemField22 do
        begin
          ItemValue34 := (ItemValue34 and 251);
          ItemIndex27 := 0;
        end;
      end;
      SetApKermit9(Arg3, 83, 16);
      with ItemField21 do
      begin
        ItemIndex80 := (ItemIndex80 and 31);
        PutToChar(Arg3, ItemValue109);
        PutToChar(Arg3, ItemValue110);
        PutToChar(Arg3, ItemValue111);
        UILongView(ItemCount42, Ctl(ItemValue112));
        PutToChar(Arg3, ItemValue113);
        UILongView(ItemCount42, ItemValue114);
        UILongView(ItemCount42, ItemValue115);
        UILongView(ItemCount42, ItemValue116);
        UILongView(ItemCount42, ItemValue117);
        PutToChar(Arg3, ItemValue118);
        PutToChar(Arg3, ItemValue119);
        PutToChar(Arg3, (ItemWord21 div 95));
        PutToChar(Arg3, (ItemWord21 mod 95));
        Val27 := ItemValue116;
        ItemValue116 := 49;
        SetApKermit5(Arg3, ToChar(ItemValue109));
        SetApKermit5(Arg3, ToChar(ItemValue110));
        SetApKermit5(Arg3, ToChar(ItemValue111));
        SetApKermit5(Arg3, Ctl(ItemValue112));
        SetApKermit5(Arg3, ToChar(ItemValue113));
        SetApKermit5(Arg3, ItemValue114);
        SetApKermit5(Arg3, ItemValue115);
        SetApKermit5(Arg3, Val27);
        SetApKermit5(Arg3, ItemValue117);
        SetApKermit5(Arg3, ToChar(ItemValue118));
        SetApKermit5(Arg3, ToChar(ItemValue119));
        SetApKermit5(Arg3, ToChar((ItemWord21 div 95)));
        SetApKermit5(Arg3, ToChar((ItemWord21 mod 95)));
        DispatchApKermit2(Arg3);
        RunApKermit(Arg3);
        FlushInBuffer(ItemIndex83, ItemIndex82);
        ItemValue116 := Val27;
      end;
    end;
  end;
end;
{ Ap kermit write text. }
procedure ApKermitWriteText(Arg3: pointer);
var Idx3: integer;
begin
  with PVariant68(Arg3)^ do
  begin
    for Idx3 := 1 to ItemIndex85 do
      write(PDataView(ItemPtr55)^.Buf3[Idx3]);
  end;
end;
{ Process the Kermit packet. }
procedure ProcessApKermit(Arg2: pointer; Arg3: byte);
var Idx3: integer;
  Val23: byte;
begin
  with PVariant69(Arg2)^ do
  begin
    with PVariant71(ItemPtr56)^ do
    begin
      with ItemField23 do
      begin
        for Val23 := 1 to ItemValue121 do
          UILongView(ItemCount44, ItemValue122);
      end;
      Idx3 := (KermitSendBuffer[(ItemValue123 - 48)] + ItemIndex86);
      SetApKermit9(Arg2, Arg3, Idx3);
      ApKermitCheckStatus(Arg2, POctet(ItemPtr57)^, ItemIndex86, Arg3);
      if (PDataView(ItemPtr58)^.Temp<>0) then
      begin
        SetApKermit7(Arg2);
        exit;
      end;
    end;
  end;
  DispatchApKermit2(Arg2);
  RunApKermit(Arg2);
end;
{ Process the Kermit packet. }
procedure ProcessApKermit2(Arg2: pointer; Arg3: integer);
var Idx3: integer;
  Num8: word absolute Idx3;
  Val23: byte;
  Idx12: integer absolute Arg2;
  Temp3: TDataView absolute Arg2;
  padL: array[1..1] of byte;
begin
  with PVariant72(Arg2)^ do
  begin
    with PVariant73(ItemPtr59)^ do
    begin
      with ItemField24 do
      begin
        for Val23 := 1 to ItemValue124 do
          UILongView(ItemCount45, ItemValue125);
      end;
      Idx3 := PDataView(ItemPtr60)^.Buf4[Arg3].f;
      inc(Idx3, KermitRecvBuffer[(ItemValue126 - 48)]);
      if (((Num8 + 20)>OutBuffFree(ItemIndex88, ItemIndex87)) and (not ApAbsPclStartTimer(Arg2, (Idx3 + 20),
  ItemIndex89))) then
      begin
        if ((DigiNum3Word mod 10000)=2926) then
          SetApKermit7(Arg2)
        else
          DigiLong3View(ItemCount45, 2921);
        exit;
      end;
    end;
    SetApKermit10(Arg2, 68, PDataView(ItemPtr60)^.Buf6[Arg3].f, Idx3);
    dec(Idx3, KermitRecvBuffer[(ItemValue126 - 48)]);
    RunApKermit4(Temp3.Idx, Idx12, PDataView(ItemPtr60)^.Buf10[Arg3].f, Idx3);
  end;
  if (DigiNum3Index<>0) then exit;
  DispatchApKermit2(Arg2);
  RunApKermit(Arg2);
end;
{ Copy the data to the destination. }
procedure ApKermitCopyData2(Arg3: pointer);
var Temp11: TVariantFieldRec13;
begin
  with PVariant74(Arg3)^ do
  begin
    with PVariant75(ItemPtr61)^ do
    begin
      if FlagIsSet(ItemIndex91, 8) then
        Temp11.Temp2 := ItemText4
      else
        Temp11.Temp2 := StrCaseCopyText3(ItemText4);
    end;
    move(Temp11.Val21, POctet(ItemPtr62)^, Temp11.Val20);
    ItemIndex90 := Temp11.Val20;
  end;
  ProcessApKermit(Arg3, 70);
end;
{ Set the Kermit packet. }
procedure SetApKermit15(Arg2: pointer; Arg3: byte);
var Val27: byte;
  Val28: byte;
begin
  with PVariant76(Arg2)^ do
  begin
    with PVariant77(ItemPtr63)^ do
    begin
      Val28 := ItemValue131;
      ItemIndex92 := Arg3;
      Val27 := KermitEndBuffer[(ItemValue128 - 48)];
      if ((ItemValue129<>0) and (ItemValue130<>0)) then
      begin
        POctet(ItemPtr64)^ := 68;
        inc(Val27);
        SetApKermit9(Arg2, 89, (Val27 + 1));
        ApKermitCheckStatus(Arg2, POctet(ItemPtr64)^, 1, 89);
      end
      else
        SetApKermit9(Arg2, 89, Val27);
      DispatchApKermit2(Arg2);
      RunApKermit(Arg2);
      ItemValue127 := 0;
      ItemIndex92 := Val28;
    end;
  end;
end;
{ Call the Kermit packet. }
procedure RunApKermit5(Arg2: pointer; Arg3: byte);
var padL: array[1..4] of byte;
begin
  with PVariant78(YP(Arg2)^)^ do
    SetApKermit9(Arg2, 78, 3);
  DispatchApKermit2(Arg2);
  RunApKermit(Arg2);
end;
{ Copy the data to the destination. }
procedure ApKermitCopyData3(Arg3: pointer);
var Val27: byte;
  Idx4: integer;
  Num9: word absolute Idx4;
begin
  with PVariant80(Arg3)^ do
  begin
    with PVariant81(ItemPtr66)^ do
    begin
      ItemValue149 := 0;
      ItemValue150 := 0;
      ItemValue148 := 0;
      ItemValue147 := 0;
      ItemField27 := KermitRemoteView;
      move(POctet(ItemPtr67)^, ItemValue142, ItemIndex94);
      Val27 := ItemValue145;
      if (((Val27=ItemValue140) and ((Val27>32) and (Val27<63))) or ((Val27>95) and (Val27<127))) then
        ItemValue148 := 1;
      Val27 := ItemValue143;
      if (((Val27>32) and (Val27<63)) or ((Val27>95) and (Val27<127))) then
      begin
        ItemValue147 := 1;
        ItemValue138 := ItemValue143;
      end;
      if (ItemValue147=0) then
      begin
        Val27 := ItemValue138;
        if ((((Val27>32) and (Val27<63)) or ((Val27>95) and (Val27<127))) and (ItemValue143=89)) then
          ItemValue147 := 1;
      end;
      if (((ItemValue146 and 2)<>0) and FlagIsSet(ItemIndex100, 8192)) then
      begin
        ItemValue141 := (ItemValue141 or 2);
        Idx4 := ((UnChar(PDataView(ItemPtr67)^.Val12) * 95) + UnChar(PDataView(ItemPtr67)^.Val13));
        if (Idx4=0) then
          ItemIndex96 := ItemValue137
        else
        begin
          if ((Num9>0) and (Num9<=1024)) then
            ItemIndex96 := Idx4
          else
            ItemIndex96 := 500;
        end;
        ItemValue149 := 1;
      end;
      if (((ItemValue146 and 4)<>0) and (FlagIsSet(ItemIndex100, 16384) and (ItemValue149=0))) then
      begin
        ItemValue141 := (ItemValue141 or 4);
        Val27 := (ItemIndex97 and 31);
        if (Val27<ItemWord24) then
          ItemIndex95 := Val27;
        if (Val27>1) then
          ItemValue150 := 1;
      end;
      if (ItemValue136=0) then
        ItemValue139 := ItemValue144
      else
      begin
        if (ItemValue139<>ItemValue144) then
          ItemValue139 := 49;
      end;
      ItemValue151 := KermitStatesBuffer[(ItemValue139 - 48)];
      with ItemField26 do
      begin
        if (ItemValue149<>0) then
          ItemIndex99 := ItemIndex93
        else
          ItemIndex99 := ItemValue134;
        ItemIndex98 := (ItemValue135 * 18);
      end;
      if (ItemValue150<>0) then
        ItemIndex101 := KermitRetriesIndex
      else
        ItemIndex101 := KermNum3Index;
    end;
  end;
end;
{ Copy the data to the destination. }
procedure ApKermitCopyData4(Arg3: pointer);
var Val27: byte;
begin
  with PVariant82(Arg3)^ do
  begin
    with PVariant83(ItemPtr68)^ do
    begin
      if FlagIsSet(ItemIndex103, 8192) then
      begin
        ClearFlag(ItemWord26, 16384);
        with ItemField28 do
        begin
          ItemValue35 := (ItemValue35 and 251);
          ItemIndex28 := 0;
        end;
      end;
      move(ItemValue152, POctet(ItemPtr69)^, 13);
      PDataView(ItemPtr69)^.Val12 := (ItemWord25 div 95);
      PDataView(ItemPtr69)^.Val13 := (ItemWord25 mod 95);
      Val27 := 16;
      SetApKermit9(Arg3, 89, Val27);
      PutToChar(Arg3, POctet(ItemPtr69)^);
      SetApKermit5(Arg3, ToChar(POctet(ItemPtr69)^));
      PutToChar(Arg3, PDataView(ItemPtr69)^.Val2);
      SetApKermit5(Arg3, ToChar(PDataView(ItemPtr69)^.Val2));
      PutToChar(Arg3, PDataView(ItemPtr69)^.Val3);
      SetApKermit5(Arg3, ToChar(PDataView(ItemPtr69)^.Val3));
      UILongView(ItemCount46, Ctl(PDataView(ItemPtr69)^.Val4));
      SetApKermit5(Arg3, Ctl(PDataView(ItemPtr69)^.Val4));
      PutToChar(Arg3, PDataView(ItemPtr69)^.Val5);
      SetApKermit5(Arg3, ToChar(PDataView(ItemPtr69)^.Val5));
      UILongView(ItemCount46, PDataView(ItemPtr69)^.Val6);
      SetApKermit5(Arg3, PDataView(ItemPtr69)^.Val6);
      UILongView(ItemCount46, PDataView(ItemPtr69)^.Val7);
      SetApKermit5(Arg3, PDataView(ItemPtr69)^.Val7);
      UILongView(ItemCount46, PDataView(ItemPtr69)^.Val8);
      SetApKermit5(Arg3, PDataView(ItemPtr69)^.Val8);
      UILongView(ItemCount46, PDataView(ItemPtr69)^.Val9);
    end;
    SetApKermit5(Arg3, PDataView(ItemPtr69)^.Val9);
    PutToChar(Arg3, PDataView(ItemPtr69)^.Val10);
    SetApKermit5(Arg3, ToChar(PDataView(ItemPtr69)^.Val10));
    PutToChar(Arg3, PDataView(ItemPtr69)^.Val11);
    SetApKermit5(Arg3, ToChar(PDataView(ItemPtr69)^.Val11));
    PutToChar(Arg3, PDataView(ItemPtr69)^.Val12);
    SetApKermit5(Arg3, ToChar(PDataView(ItemPtr69)^.Val12));
    PutToChar(Arg3, PDataView(ItemPtr69)^.Val13);
    SetApKermit5(Arg3, ToChar(PDataView(ItemPtr69)^.Val13));
    DispatchApKermit2(Arg3);
    RunApKermit(Arg3);
    ItemValue154 := 1;
  end;
end;
{ Copy the data to the destination. }
procedure ApKermitCopyData5(Arg: pointer; Arg3: string);
var Temp12: TDataView absolute Arg3;
begin
  with PVariant84(Arg)^ do
  begin
    with PVariant85(ItemPtr70)^ do
      ItemWord27 := Inc64(ItemWord27);
    ItemIndex104 := Temp12.Val;
    move(Temp12.Val2, POctet(ItemPtr71)^, ItemIndex104);
  end;
  ProcessApKermit(Arg, 69);
end;
{ Return the Kermit packet. }
function GetApKermit8(Arg3: pointer): boolean;
begin
  with PVariant86(Arg3)^ do
  begin
    with PVariant87(ItemPtr72)^ do
    begin
      if ((DigiNum3Word mod 10000)=9902) then
        GetApKermit8 := true
      else
      begin
        inc(ItemValue155);
        if (ItemValue155>ItemWord29) then
          GetApKermit8 := true
        else
        begin
          GetApKermit8 := false;
          inc(ItemIndex107);
          inc(ItemIndex108);
          if ((ItemValue156<>0) and (ItemValue157<>0)) then
          with ItemField29 do
          if ItemWord14>95 then begin
            ItemWord14 := (ItemWord14 div 2);
            ItemIndex106 := ItemIndex29;
          end;
        end;
      end;
    end;
  end;
end;
{ Return the Kermit packet. }
function GetApKermit9(Arg2: pointer; Arg3: integer): boolean;
var Idx4: integer;
begin
  with PVariant88(Arg2)^ do
  begin
    with PVariant89(ItemPtr73)^ do
    begin
      if ((DigiNum3Word mod 10000)=9902) then
        GetApKermit9 := true
      else
      begin
        GetApKermit9 := false;
        Idx4 := GetApKermit5(Arg2, Arg3);
        if (Idx4>0) then
        begin
          inc(PDataView(ItemPtr74)^.Buf8[Idx4].f);
          if (PDataView(ItemPtr74)^.Buf8[Idx4].f>ItemWord30) then
            GetApKermit9 := true
          else
          begin
            GetApKermit9 := false;
            inc(ItemIndex109);
            inc(ItemIndex110);
          end;
        end
        else
        begin
          GetApKermit9 := false;
          inc(ItemIndex109);
          inc(ItemIndex110);
        end;
      end;
    end;
  end;
end;
{ Call the Kermit packet. }
procedure RunApKermit6(Arg3: pointer);
label Branch3;
var Idx3: integer;
  Num8: word absolute Idx3;
  Idx7: integer;
  Num11: word absolute Idx7;
  Idx8: integer;
  Num12: word absolute Idx8;
  Idx13: integer;
  Val38: byte absolute Idx13;
  Val39: byte;
  Idx14: integer;
  Num15: word absolute Idx14;
  { Return the Kermit packet. }
  function GetApKermit10(QC: byte; var Idx6): boolean;
  label Branch4;
  var Idx15: integer;
    Num16: word absolute Idx15;
  begin
    with PVariant90(Arg3)^ do
    begin
      with PVariant91(ItemPtr75)^ do
        Idx15 := Idx3;
      integer(Idx6) := 1;
  Branch4:
      if ((PDataView(ItemPtr76)^.Buf2[Idx15]=QC) and (Num16<=ItemWord31)) then
      begin
        if (word(Idx6)<94) then
        begin
          inc(integer(Idx6));
          inc(Idx15);
          goto Branch4;
        end;
      end;
      GetApKermit10 := (ItemValue158<word(Idx6));
    end;
  end;
  { Return the Kermit packet. }
  function GetApKermit11: boolean;
  begin
    with PVariant92(Arg3)^ do
    begin
      with PVariant93(ItemPtr77)^ do
      begin
        GetApKermit11 := false;
        if ((ItemValue161=0) or (Num8<=ItemWord32)) then
        begin
          if (Num8>1024) then
          begin
            ItemIndex111 := 1024;
            ItemFlag3 := ApKermitReadBlock(Arg3, POctet(ItemPtr78)^, ItemValue160);
            if (not ((ItemValue161=0) or (ItemIndex111<>0))) then exit;
            if (DigiNum3Index=0) then
            begin
              Idx3 := 1;
              inc(ItemCount47, ItemWord32);
            end
            else
            begin
              SetApKermit7(Arg3);
              exit;
            end;
          end;
          GetApKermit11 := true;
        end;
      end;
    end;
  end;
begin
  with PVariant94(Arg3)^ do
  begin
    with PVariant95(ItemPtr79)^ do
    begin
      if ((ItemValue169<>0) and (ItemWord34>ItemWord33)) then
      begin
        DigiNum3Index := 9908;
        exit;
      end;
      with ItemField30 do
      begin
        Idx3 := ItemIndex114;
        Idx7 := 1;
        Idx14 := 0;
        if (ItemValue168<>0) then
          Idx8 := (ItemIndex113 - 5)
        else
          Idx8 := (ItemValue165 - 5);
        while (Num11<Num12) do
        begin
          Val39 := PDataView(ItemPtr81)^.Buf2[Idx3];
          inc(Idx3);
          inc(Idx14);
          if ((ItemValue167<>0) and GetApKermit10(Val39, Val38)) then
          begin
            PDataView(ItemPtr80)^.Buf2[Idx7] := ItemValue164;
            PDataView(ItemPtr80)^.Buf2[(Idx7 + 1)] := ToChar(Val38);
            inc(Idx7, 2);
            inc(Idx3, (Idx13 - 1));
            inc(Idx14, (Idx13 - 1));
          end;
          if (ItemValue166<>0) then
          begin
            if ((Val39=ItemValue163) or ((ItemValue163 or 128)=Val39)) then
            begin
              if IsHiBit(Val39) then
              begin
                PDataView(ItemPtr80)^.Buf2[Idx7] := ItemValue163;
                inc(Idx7);
              end;
              PDataView(ItemPtr80)^.Buf2[Idx7] := ItemValue162;
              PDataView(ItemPtr80)^.Buf2[(Idx7 + 1)] := ItemValue163;
              inc(Idx7, 2);
              goto Branch3;
            end
            else
            begin
              if IsHiBit(Val39) then
              begin
                Val39 := (Val39 and 127);
                PDataView(ItemPtr80)^.Buf2[Idx7] := ItemValue163;
                inc(Idx7);
              end;
            end;
          end;
          if IsCtl(Val39) then
          begin
            PDataView(ItemPtr80)^.Buf2[Idx7] := ItemValue162;
            PDataView(ItemPtr80)^.Buf2[(Idx7 + 1)] := Ctl(Val39);
            inc(Idx7, 2);
          end
          else
          begin
            if ((Val39=ItemValue162) or (HiBit(ItemValue162)=Val39)) then
            begin
              PDataView(ItemPtr80)^.Buf2[Idx7] := ItemValue162;
              PDataView(ItemPtr80)^.Buf2[(Idx7 + 1)] := Val39;
              inc(Idx7, 2);
            end
            else
            begin
              if ((ItemValue167<>0) and ((Val39=ItemValue164) or (HiBit(ItemValue164)=Val39))) then
              begin
                PDataView(ItemPtr80)^.Buf2[Idx7] := ItemValue162;
                PDataView(ItemPtr80)^.Buf2[(Idx7 + 1)] := Val39;
                inc(Idx7, 2);
              end
              else
              begin
                PDataView(ItemPtr80)^.Buf2[Idx7] := Val39;
                inc(Idx7);
              end;
            end;
          end;
Branch3:
          if (not GetApKermit11) then
          begin
            ItemIndex112 := (Idx7 - 1);
            dec(ItemCount48, Num15);
            inc(ItemCount49, Num15);
            ItemCount50 := ElapsedTime(ItemField31);
            ItemIndex114 := Idx3;
            exit;
          end;
        end;
      end;
      ItemIndex112 := (Idx7 - 1);
      dec(ItemCount48, Num15);
      inc(ItemCount49, Num15);
      ItemCount50 := ElapsedTime(ItemField31);
    end;
    ItemIndex114 := Idx3;
  end;
end;
{ Call the Kermit packet. }
procedure RunApKermit7(Arg3: pointer);
label Branch5;
var Idx3: integer;
  Num8: word absolute Idx3;
  Idx7: integer;
  Num11: word absolute Idx7;
  Idx8: integer;
  Num12: word absolute Idx8;
  Idx13: integer;
  Val38: byte absolute Idx13;
  Val39: byte;
  Idx14: integer;
  Num15: word absolute Idx14;
  { Return the Kermit packet. }
  function GetApKermit12(QC: byte; var Idx6): boolean;
  label Branch6;
  var Idx15: integer;
    Num16: word absolute Idx15;
  begin
    with PVariant96(Arg3)^ do
    begin
      with PVariant97(ItemPtr82)^ do
        Idx15 := Idx3;
      integer(Idx6) := 1;
  Branch6:
      if ((PDataView(ItemPtr83)^.Buf2[Idx15]=QC) and (Num16<=ItemWord35)) then
      begin
        if (word(Idx6)<94) then
        begin
          inc(integer(Idx6));
          inc(Idx15);
          goto Branch6;
        end;
      end;
      GetApKermit12 := (ItemValue170<word(Idx6));
    end;
  end;
  { Return the Kermit packet. }
  function GetApKermit13: boolean;
  begin
    with PVariant3(Arg3)^ do
    begin
      with PVariant4(ItemPtr)^ do
      begin
        GetApKermit13 := false;
        if (not ((ItemValue3=0) or (Num8<=ItemWord2))) then exit;
        if (Num8>1024) then
        begin
          ItemIndex5 := 1024;
          ItemFlag := ApKermitReadBlock(Arg3, POctet(ItemPtr2)^, ItemValue2);
          if (DigiNum3Index=0) then
          begin
            Idx3 := 1;
            inc(ItemCount5, ItemWord2);
          end
          else
          begin
            SetApKermit7(Arg3);
            exit;
          end;
        end;
        GetApKermit13 := true;
      end;
    end;
  end;
begin
  with PVariant5(Arg3)^ do
  begin
    with PVariant6(ItemPtr3)^ do
    begin
      DigiNum3Index := 0;
      if ((ItemValue10<>0) and (ItemWord4>ItemWord3)) then
      begin
        DigiNum3Index := 9908;
        exit;
      end;
      with ItemField do
      begin
        Idx3 := ItemIndex6;
        Idx7 := 1;
        Idx14 := 0;
        Idx8 := (ItemValue7 - 5);
        while (Num11<Num12) do
        begin
          Val39 := PDataView(ItemPtr4)^.Buf2[Idx3];
          inc(Idx3);
          inc(Idx14);
          if ((ItemValue9<>0) and GetApKermit12(Val39, Val38)) then
          begin
            PDataView(ItemPtr5)^.Buf9[ItemIndex7].f[Idx7] := ItemValue6;
            PDataView(ItemPtr5)^.Buf9[ItemIndex7].f[(Idx7 + 1)] := ToChar(Val38);
            inc(Idx7, 2);
            inc(Idx3, (Idx13 - 1));
            inc(Idx14, (Idx13 - 1));
          end;
          if (ItemValue8<>0) then
          begin
            if ((Val39=ItemValue5) or ((ItemValue5 or 128)=Val39)) then
            begin
              if IsHiBit(Val39) then
              begin
                PDataView(ItemPtr5)^.Buf9[ItemIndex7].f[Idx7] := ItemValue5;
                inc(Idx7);
              end;
              PDataView(ItemPtr5)^.Buf9[ItemIndex7].f[Idx7] := ItemValue4;
              PDataView(ItemPtr5)^.Buf9[ItemIndex7].f[(Idx7 + 1)] := ItemValue5;
              inc(Idx7, 2);
              goto Branch5;
            end
            else
            begin
              if IsHiBit(Val39) then
              begin
                Val39 := (Val39 and 127);
                PDataView(ItemPtr5)^.Buf9[ItemIndex7].f[Idx7] := ItemValue5;
                inc(Idx7);
              end;
            end;
          end;
          if IsCtl(Val39) then
          begin
            PDataView(ItemPtr5)^.Buf9[ItemIndex7].f[Idx7] := ItemValue4;
            PDataView(ItemPtr5)^.Buf9[ItemIndex7].f[(Idx7 + 1)] := Ctl(Val39);
            inc(Idx7, 2);
          end
          else
          begin
            if ((Val39=ItemValue4) or (HiBit(ItemValue4)=Val39)) then
            begin
              PDataView(ItemPtr5)^.Buf9[ItemIndex7].f[Idx7] := ItemValue4;
              PDataView(ItemPtr5)^.Buf9[ItemIndex7].f[(Idx7 + 1)] := Val39;
              inc(Idx7, 2);
            end
            else
            begin
              if ((ItemValue9<>0) and ((Val39=ItemValue6) or (HiBit(ItemValue6)=Val39))) then
              begin
                PDataView(ItemPtr5)^.Buf9[ItemIndex7].f[Idx7] := ItemValue4;
                PDataView(ItemPtr5)^.Buf9[ItemIndex7].f[(Idx7 + 1)] := Val39;
                inc(Idx7, 2);
              end
              else
              begin
                PDataView(ItemPtr5)^.Buf9[ItemIndex7].f[Idx7] := Val39;
                inc(Idx7);
              end;
            end;
          end;
Branch5:
          if (not GetApKermit13) then
          begin
            PDataView(ItemPtr5)^.Buf4[ItemIndex7].f := (Idx7 - 1);
            PDataView(ItemPtr5)^.Buf7[ItemIndex7].f := 0;
            PDataView(ItemPtr5)^.Buf8[ItemIndex7].f := 0;
            PDataView(ItemPtr5)^.Buf5[ItemIndex7].f := ItemIndex8;
            ItemWord5 := Inc64(ItemWord5);
            dec(ItemCount6, Num15);
            inc(ItemCount7, Num15);
            ItemCount8 := ElapsedTime(ItemField2);
            ItemIndex6 := Idx3;
            exit;
          end;
        end;
      end;
      PDataView(ItemPtr5)^.Buf4[ItemIndex7].f := (Idx7 - 1);
      PDataView(ItemPtr5)^.Buf7[ItemIndex7].f := 0;
      PDataView(ItemPtr5)^.Buf8[ItemIndex7].f := 0;
      PDataView(ItemPtr5)^.Buf5[ItemIndex7].f := ItemIndex8;
      ItemWord5 := Inc64(ItemWord5);
      dec(ItemCount6, Num15);
      inc(ItemCount7, Num15);
      ItemCount8 := ElapsedTime(ItemField2);
    end;
    ItemIndex6 := Idx3;
  end;
end;
{ Check for timeout. }
procedure ApKermitStartTimerPacket(Arg3: pointer);
var Val27: byte;
  Temp13: boolean absolute Val27;
  Val28: byte;
  Val23: byte;
  Val24: byte;
  Idx8: integer;
  Idx13: integer;
  Buf15: array[1..3] of byte;
  Idx14: integer absolute Buf15;
  Val40: byte absolute Buf15;
  Num15: word absolute Buf15;
  Total3: longint absolute Arg3;
begin
  with PVariant7(Arg3)^ do
  begin
    with PVariant8(ItemPtr6)^ do
    begin
      ItemIndex23 := 0;
      ItemValue11 := 0;
      ItemValue12 := 0;
      Val28 := 0;
      Val24 := 0;
      Val23 := 0;
      ItemValue18 := 0;
      ItemValue21 := 0;
      Val27 := 0;
      ItemIndex18 := 0;
      ItemIndex19 := 0;
      ItemValue23 := 0;
      ItemCount10 := 0;
      ItemCount11 := 0;
      ItemIndex25 := 0;
      ItemIndex15 := 0;
      ItemValue30 := 1;
      SetApKermit2(Arg3);
      repeat
        if (TimerExpired(ItemField10) or (ItemValue30<>0)) then
        begin
          ItemValue30 := 0;
          NewTimer(ItemValue29, ItemWord13);                            { Start the timeout. }
          ItemField4(Total3, 0, 0);
        end;
        case ItemValue13 of
          0:
          begin
            ItemIndex23 := 0;
            if (ItemValue12=0) then
              ItemValue11 := 0;
            Idx13 := ItemIndex14;
            ItemIndex14 := ItemIndex22;
            DispatchApKermit5(Arg3);
            ItemIndex14 := Idx13;
            ItemValue30 := 1;
            case ItemValue14 of
              83:
              begin
                ApKermitCopyData3(Arg3);
                ApKermitCopyData4(Arg3);
                ItemWord12 := Inc64(ItemWord12);
                ItemIndex24 := 0;
                ItemValue13 := 1;
              end;
              0:
              begin
                if GetApKermit8(Arg3) then
                begin
                  ApKermitCopyData5(Arg3, 'Timeout waiting for RecInit packet');
                  ItemValue13 := 14;
                end
                else
                begin
                  RunApKermit5(Arg3, ItemValue26);
                  ItemValue12 := 1;
                  ItemValue13 := 0;
                end;
              end;
              69:
                ItemValue13 := 14;
            else
              ApKermitCopyData5(Arg3, 'Failed to syncronize protocol');
              ItemValue13 := 14;
            end;
          end;
          1:
          begin
            ItemValue30 := 1;
            DispatchApKermit5(Arg3);
            case ItemValue14 of
              70:
              begin
                ApKermitCopyData(Arg3);
                ItemField7(Total3, 0);
                ItemValue18 := 1;
                if (ItemField8(Total3)=0) then
                begin
                  SetApKermit6(Arg3);
                  ItemField7(Total3, 3);
                  ItemValue18 := 0;
                  ItemValue13 := 14;
                end
                else
                begin
                  ApAbsPclAssignFile3(Arg3);
                  if (DigiNum3Index=0) then
                  begin
                    ItemCount13 := 0;
                    SetApKermit15(Arg3, ItemValue26);
                    ItemWord12 := Inc64(ItemWord12);
                    ItemIndex24 := 0;
                    if (ItemValue22<>0) then
                      ItemValue13 := 3
                    else
                      ItemValue13 := 2;
                    NewTimer(ItemValue28, 1);                           { Start the timeout. }
                    ItemCount10 := 0;
                    ItemCount11 := 0;
                    ItemIndex25 := 0;
                    ItemIndex15 := 0;
                    SetApKermit2(Arg3);
                  end
                  else
                  begin
                    if (DigiNum3Index=9911) then
                    begin
                      ItemField7(Total3, 3);
                      ApKermitCopyData5(Arg3, 'Not allowed to overwrite existing file');
                      DigiNum3Index := 9911;
                      ItemValue18 := 0;
                    end
                    else
                    begin
                      Idx8 := DigiNum3Index;
                      ApKermitCopyData5(Arg3, 'Error opening or writing file');
                      DigiNum3Index := Idx8;
                    end;
                    ItemValue13 := 14;
                  end;
                end;
              end;
              88:
                ApKermitWriteText(Arg3);
              66:
              begin
                SetApKermit15(Arg3, ItemValue26);
                ItemValue13 := 13;
              end;
              90:
              begin
                SetApKermit15(Arg3, ItemValue26);
                if GetApKermit8(Arg3) then
                begin
                  ApKermitCopyData5(Arg3, 'Failed to syncronize protocol');
                  ItemValue13 := 14;
                end
                else
                  ItemValue12 := 1;
                ItemValue13 := 1;
              end;
              0:
              begin
                SetApKermit15(Arg3, ItemValue26);
                if GetApKermit8(Arg3) then
                begin
                  ApKermitCopyData5(Arg3, 'Timeout waiting for File packet');
                  ItemValue13 := 14;
                end
                else
                  ItemValue12 := 1;
              end;
              69:
                ItemValue13 := 14;
            else
              ApKermitCopyData5(Arg3, 'Blockcheck or other error');
              ItemValue13 := 14;
            end;
          end;
          2:
          begin
            ItemValue30 := 1;
            DispatchApKermit5(Arg3);
            case ItemValue14 of
              68:
              begin
                if (ItemIndex23=ItemIndex12) then
                begin
                  Val23 := ItemField11(Total3, POctet(ItemPtr7)^, ItemIndex11);
                  if (Val23<>0) then
                  begin
                    Idx8 := DigiNum3Index;
                    SetApKermit6(Arg3);
                    DigiNum3Index := Idx8;
                    ItemValue13 := 14;
                  end
                  else
                  begin
                    ItemCount12 := ElapsedTime(ItemField9);
                    SetApKermit15(Arg3, ItemValue26);
                    ItemWord12 := Inc64(ItemWord12);
                    ItemIndex24 := 0;
                  end;
                end
                else
                begin
                  SetApKermit15(Arg3, ItemValue16);
                  if GetApKermit8(Arg3) then
                  begin
                    ApKermitCopyData5(Arg3, 'Timeout waiting for Data packet');
                    ItemValue13 := 14;
                  end
                  else
                    ItemValue12 := 1;
                end;
              end;
              90:
              begin
                if (POctet(ItemPtr7)^=68) then
                begin
                  ItemValue13 := 14;
                  DigiNum3Index := 9902;
                end
                else
                begin
                  ItemField12(Total3);
                  DigiNum3Index := 0;
                  ItemField7(Total3, 1);
                  ItemValue18 := 0;
                  SetApKermit15(Arg3, ItemValue26);
                  ItemWord12 := Inc64(ItemWord12);
                  ItemIndex24 := 0;
                  ItemIndex15 := 0;
                  ItemValue13 := 1;
                end;
              end;
              70:
              begin
                SetApKermit15(Arg3, ItemValue26);
                if GetApKermit8(Arg3) then
                begin
                  ApKermitCopyData5(Arg3, 'Failed to syncronize protocol');
                  ItemValue13 := 14;
                end
                else
                  ItemValue12 := 1;
              end;
              0:
              begin
                SetApKermit15(Arg3, ItemValue26);
                if GetApKermit8(Arg3) then
                begin
                  ApKermitCopyData5(Arg3, 'Timeout waiting for Data packet');
                  ItemValue13 := 14;
                end
                else
                  ItemValue12 := 1;
              end;
            else
              if ((DigiNum3Index=9902) or ((ItemValue14=69) and (DigiNum3Index=0))) then
              begin
                ApKermitCopyData5(Arg3, 'Canceled');
                ItemValue13 := 14;
              end
              else
              begin
                if GetApKermit8(Arg3) then
                begin
                  ApKermitCopyData5(Arg3, 'Blockcheck or other error');
                  ItemValue13 := 14;
                end
                else
                begin
                  ItemValue12 := 1;
                  RunApKermit5(Arg3, ItemValue26);
                  ItemValue13 := 2;
                end;
              end;
            end;
          end;
          3:
          begin
            ItemValue30 := 1;
            DispatchApKermit5(Arg3);
            case ItemValue14 of
              68:
              begin
                if (ItemIndex12=ItemIndex23) then
                begin
                  SetApKermit15(Arg3, ItemValue26);
                  Val23 := ItemField11(Total3, POctet(ItemPtr7)^, ItemIndex11);
                  if (Val23<>0) then
                  begin
                    Idx8 := DigiNum3Index;
                    SetApKermit6(Arg3);
                    DigiNum3Index := Idx8;
                    ItemValue13 := 14;
                  end
                  else
                  begin
                    SetApKermit12(Arg3, ItemIndex23);
                    ItemCount12 := ElapsedTime(ItemField9);
                    ItemWord12 := Inc64(ItemWord12);
                    ItemIndex24 := 0;
                  end;
                end
                else
                begin
                  if GetApKermit8(Arg3) then
                  begin
                    ApKermitCopyData5(Arg3, 'Canceled');
                    ItemValue13 := 14;
                  end
                  else
                  begin
                    ItemValue12 := 1;
                    if (GetApKermit5(Arg3, ItemIndex12)<=0) then
                      ItemValue13 := 3
                    else
                    begin
                      if ((ItemWord8>ItemWord12) or ((ItemWord12 - ItemWord7)>ItemWord8)) then
                      begin
                        Idx14 := ItemIndex12;
                        while (longint(Idx14)<>Inc64(ItemWord12)) do
                        begin
                          RunApKermit5(Arg3, Val40);
                          Num15 := Inc64(Num15);
                        end;
                        ItemValue13 := 3;
                      end
                      else
                      begin
                        RunApKermit5(Arg3, ItemValue26);
                        ItemValue13 := 3;
                      end;
                    end;
                  end;
                end;
              end;
              90:
              begin
                if (POctet(ItemPtr7)^=68) then
                begin
                  ItemValue13 := 14;
                  DigiNum3Index := 9902;
                end
                else
                begin
                  ItemField12(Total3);
                  DigiNum3Index := 0;
                  ItemField7(Total3, 1);
                  ItemValue18 := 0;
                  SetApKermit15(Arg3, ItemValue26);
                  ItemWord12 := Inc64(ItemWord12);
                  ItemIndex24 := 0;
                  ItemIndex15 := 0;
                  ItemValue13 := 1;
                end;
              end;
              70:
              begin
                SetApKermit15(Arg3, ItemValue26);
                if GetApKermit8(Arg3) then
                begin
                  ApKermitCopyData5(Arg3, 'Failed to syncronize protocol');
                  ItemValue13 := 14;
                end
                else
                  ItemValue12 := 1;
              end;
              0:
              begin
                SetApKermit15(Arg3, ItemValue26);
                if GetApKermit8(Arg3) then
                begin
                  ApKermitCopyData5(Arg3, 'Timeout waiting for Data packet');
                  ItemValue13 := 14;
                end
                else
                  ItemValue12 := 1;
              end;
            else
              if (((DigiNum3Word mod 10000)=9902) or ((ItemValue14=69) and (DigiNum3Index=0))) then
              begin
                ApKermitCopyData5(Arg3, 'Canceled');
                ItemValue13 := 14;
              end
              else
              begin
                if GetApKermit8(Arg3) then
                begin
                  ApKermitCopyData5(Arg3, 'Blockcheck or other error');
                  ItemValue13 := 14;
                end
                else
                begin
                  ItemValue12 := 1;
                  RunApKermit5(Arg3, ItemValue26);
                  ItemValue14 := 68;
                  ItemValue13 := 3;
                end;
              end;
            end;
          end;
          4:
          begin
            ItemIndex23 := 0;
            if (ItemValue12=0) then
              ItemValue11 := 0;
            SetApKermit14(Arg3);
            Idx13 := ItemIndex14;
            ItemIndex14 := ItemIndex22;
            DispatchApKermit5(Arg3);
            ItemIndex14 := Idx13;
            ItemValue30 := 1;
            case ItemValue14 of
              89:
              begin
                ApKermitCopyData3(Arg3);
                ItemValue13 := 5;
                ItemWord12 := Inc64(ItemWord12);
                ItemIndex24 := 0;
                ItemValue17 := 1;
              end;
              69:
                ItemValue13 := 14;
            else
              if GetApKermit8(Arg3) then
                ItemValue13 := 14
              else
              begin
                ItemValue13 := 4;
                ItemValue12 := 1;
              end;
            end;
          end;
          5:
          begin
            ItemValue30 := 1;
            SetApKermit2(Arg3);
            if (ItemField6(Total3, ItemValue27)=0) then
              ItemValue13 := 14
            else
            begin
              ItemValue30 := 1;
              ItemField5 := UpperText(ItemText);
              ApAbsPclAssignFile(Arg3);
              if (DigiNum3Index<>0) then
                ItemValue13 := 14
              else
              begin
                ItemValue13 := 6;
                ItemValue20 := 0;
                ItemValue21 := 1;
                ItemField7(Total3, 4);
              end;
            end;
          end;
          6:
          begin
            ItemValue30 := 1;
            ApKermitCopyData2(Arg3);
            DispatchApKermit5(Arg3);
            case ItemValue14 of
              89:
              begin
                if (ItemIndex12=ItemIndex13) then
                begin
                  ItemWord12 := Inc64(ItemWord12);
                  ItemIndex24 := 0;
                  if (ItemValue22<>0) then
                  begin
                    ItemValue13 := 8;
                    ItemCount9 := 65537;
                  end
                  else
                    ItemValue13 := 7;
                  ItemIndex16 := 1024;
                  ItemFlag2 := ApKermitReadBlock(Arg3, POctet(ItemPtr8)^, ItemValue19);
                  if (DigiNum3Index<>0) then
                  begin
                    Idx8 := DigiNum3Index;
                    SetApKermit6(Arg3);
                    DigiNum3Index := Idx8;
                    ItemValue13 := 14;
                  end
                  else
                  begin
                    ItemCount13 := ItemWord9;
                    ItemIndex25 := 0;
                    NewTimer(ItemValue28, 1);                           { Start the timeout. }
                    ItemIndex17 := 1;
                    ItemValue12 := 0;
                    if (ItemValue22=0) then
                      RunApKermit6(Arg3);
                    ItemValue30 := 0;
                  end;
                end;
              end;
              69:
                ItemValue13 := 14;
            else
              if GetApKermit8(Arg3) then
                ItemValue13 := 14
              else
              begin
                ItemValue12 := 1;
                ItemValue13 := 6;
              end;
            end;
          end;
          7:
          begin
            ItemValue30 := 1;
            ProcessApKermit(Arg3, 68);
            if (DigiNum3Index<>0) then
              ItemValue13 := 14
            else
            begin
              ItemIndex10 := 0;
              DispatchApKermit5(Arg3);
              case ItemValue14 of
                89:
                begin
                  ItemWord12 := Inc64(ItemWord12);
                  ItemIndex24 := 0;
                  if ((ItemWord6>0) and (POctet(ItemPtr7)^ in [68, 88])) then
                  begin
                    Val23 := 1;
                    ItemValue13 := 10;
                  end
                  else
                  begin
                    RunApKermit6(Arg3);
                    if (DigiNum3Index=9908) then
                      ItemValue13 := 10
                    else
                    begin
                      if (DigiNum3Index<>0) then
                        ItemValue13 := 14;
                    end;
                  end;
                end;
                69:
                  ItemValue13 := 14;
                0, 78:
                begin
                  if GetApKermit8(Arg3) then
                    ItemValue13 := 14
                  else
                  begin
                    ItemValue12 := 1;
                    ItemValue13 := 7;
                  end;
                end;
              else
                ItemValue13 := 14;
              end;
            end;
          end;
          8:
          begin
            if GetApKermit3(Arg3) then
            begin
              if (TimerExpired(ItemField3) or (Val27<>0)) then
              begin
                if TimerExpired(ItemField3) then
                begin
                  inc(ItemValue25);
                  if (ItemValue25>ItemWord11) then
                    ItemValue13 := 14
                  else
                  begin
                    NewTimerSecs(ItemValue24, ItemValue15);
                    Val27 := 1;
                    SetApKermit13(Arg3);
                    ItemValue12 := 1;
                    ItemValue30 := 1;
                    ProcessApKermit2(Arg3, ItemValue23);
                    if (DigiNum3Index<>0) then
                      ItemValue13 := 14;
                    ItemValue23 := GetApKermit(Arg3, ItemValue23);
                    Temp13 := (ItemValue23=ItemIndex19);
                    ItemValue13 := 9;
                  end;
                end
                else
                begin
                  ItemValue30 := 1;
                  ProcessApKermit2(Arg3, ItemValue23);
                  if (DigiNum3Index<>0) then
                    ItemValue13 := 14;
                  ItemValue23 := GetApKermit(Arg3, ItemValue23);
                  Temp13 := (ItemValue23=ItemIndex19);
                  ItemValue13 := 9;
                end;
              end
              else
                ItemValue13 := 9;
            end
            else
            begin
              if (ItemValue12<>0) then
              begin
                ProcessApKermit2(Arg3, ItemValue23);
                if (DigiNum3Index<>0) then
                  ItemValue13 := 14
                else
                begin
                  ItemValue30 := 1;
                  ItemCount12 := ElapsedTime(ItemField9);
                  Val27 := 0;
                  ItemValue23 := GetApKermit(Arg3, ItemValue23);
                  if (ItemValue23=ItemIndex18) then
                    ItemValue12 := 0;
                  ItemValue13 := 9;
                end;
                NewTimerSecs(ItemValue24, ItemValue15);
              end
              else
              begin
                ItemValue25 := 0;
                ItemValue30 := 1;
                ItemCount12 := ElapsedTime(ItemField9);
                RunApKermit7(Arg3);
                if (DigiNum3Index=9908) then
                  ItemValue13 := 11
                else
                begin
                  if (DigiNum3Index<>0) then
                    ItemValue13 := 14
                  else
                  begin
                    ProcessApKermit2(Arg3, ItemIndex18);
                    Val27 := 0;
                    if (DigiNum3Index<>0) then
                      ItemValue13 := 14
                    else
                    begin
                      ItemWord10 := GetApKermit(Arg3, ItemIndex18);
                      ItemValue13 := 9;
                    end;
                    NewTimerSecs(ItemValue24, ItemValue15);
                  end;
                end;
              end;
            end;
          end;
          9:
          begin
            if (Val24<>0) then
              ItemValue13 := 11
            else
              ItemValue13 := 8;
            DigiNum3Index := 0;
            if GetApKermit7(Arg3) then
            begin
              case ItemValue14 of
                89:
                begin
                  if ((ItemWord6>0) and (POctet(ItemPtr7)^ in [88, 90])) then
                  begin
                    Val23 := 1;
                    ItemValue13 := 10;
                  end
                  else
                  begin
                    SetApKermit11(Arg3, ItemIndex12);
                    NewTimerSecs(ItemValue24, ItemValue15);
                    if (Val24<>0) then
                      ItemValue30 := 1;
                    ItemValue13 := 8;
                  end;
                end;
                0:
                begin
                  SetApKermit13(Arg3);
                  if (DigiNum3Index<>0) then
                    ItemValue13 := 14;
                  ItemValue12 := 1;
                  ProcessApKermit2(Arg3, ItemValue23);
                  if (DigiNum3Index<>0) then
                    ItemValue13 := 14;
                end;
                69, 78:
                begin
                  if ((DigiNum3Word mod 10000)=9902) then
                    ItemValue13 := 14
                  else
                  begin
                    if GetApKermit9(Arg3, ItemIndex12) then
                      ItemValue13 := 14
                    else
                    begin
                      ItemValue12 := 1;
                      Idx14 := GetApKermit5(Arg3, ItemIndex12);
                      if (Idx14>0) then
                      begin
                        ItemValue23 := Val40;
                        inc(PDataView(ItemPtr9)^.Buf8[ItemValue23].f);
                        if (PDataView(ItemPtr9)^.Buf8[ItemValue23].f>ItemWord11) then
                        begin
                          ApKermitCopyData5(Arg3, 'Canceled');
                          ItemValue13 := 14;
                        end;
                      end;
                    end;
                  end;
                end;
              else
                ItemValue13 := 14;
              end;
            end;
          end;
          10:
          begin
            ItemValue30 := 1;
            FreeApAbsPcl3(Arg3);
            DigiNum3Index := 0;
            ItemField7(Total3, 5);
            ItemValue21 := 0;
            ItemIndex9 := 0;
            if (Val23<>0) then
            begin
              ItemIndex9 := 1;
              POctet(ItemPtr7)^ := 68;
            end;
            ProcessApKermit(Arg3, 90);
            DispatchApKermit5(Arg3);
            case ItemValue14 of
              89:
              begin
                ItemWord12 := Inc64(ItemWord12);
                ItemIndex24 := 0;
                if ((Val23<>0) or (ItemField6(Total3, ItemValue27)=0)) then
                begin
                  ItemValue13 := 12;
                  DigiNum3Index := 0;
                end
                else
                begin
                  SetApKermit2(Arg3);
                  ItemField5 := UpperText(ItemText);
                  ApAbsPclAssignFile(Arg3);
                  if (DigiNum3Index<>0) then
                    ItemValue13 := 14
                  else
                  begin
                    ItemValue13 := 6;
                    ItemIndex19 := 0;
                    ItemIndex18 := 0;
                    ItemValue20 := 0;
                    Val24 := 0;
                    ItemField7(Total3, 4);
                    ItemValue21 := 1;
                    ApTimerStartTimer(36);
                  end;
                end;
              end;
            else
              ItemValue13 := 14;
            end;
          end;
          11:
          begin
            Val24 := 1;
            if RunApKermit2(Arg3) then
              ItemValue13 := 9
            else
              ItemValue13 := 10;
          end;
          12:
          begin
            ItemValue30 := 1;
            ItemIndex9 := 0;
            ApTimerStartTimer(36);
            ProcessApKermit(Arg3, 66);
            DispatchApKermit5(Arg3);
            case ItemValue14 of
              89:
                ItemValue13 := 13;
            else
              ItemValue13 := 14;
            end;
          end;
          13:
            Val28 := 1;
          14:
          begin
            ItemValue30 := 1;
            if (DigiNum3Index=0) then
              DigiNum3Index := 9902;
            if (ItemValue18<>0) then
            begin
              ItemField12(Total3);
              ItemField7(Total3, 2);
            end
            else
            begin
              if (ItemValue21<>0) then
              begin
                FreeApAbsPcl3(Arg3);
                ItemField7(Total3, 6);
              end;
            end;
            Val28 := 1;
          end;
        end;
      until (Val28<>0);
      FlushInBuffer(ItemIndex21, ItemIndex20);
    end;
  end;
end;
end.
