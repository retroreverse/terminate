{ Zmodem file transmission and reception. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit ApZmodem;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure InitZmodem(var Arg; Arg2: integer; Arg3: integer);
procedure FreeApZmodem(var Arg3);
procedure SetFileMgmtOptions(Arg4: pointer; Arg: byte; Arg2: byte; Arg3: byte);
procedure SetApZmodem(Arg2: pointer; Arg3: byte);
procedure SetApZmodem2(Arg2: pointer; Arg3: byte);
procedure ApZmodemCheckStatus4(Arg3: pointer);
procedure ApZmodemCheckStatus3(Arg3: pointer);
procedure ApZmodemAssignFile(Arg3: pointer);
procedure ApZmodemWriteBlock(var Arg3);
implementation
uses ApYmodem, ApAbsPcl, ApCom, ApTimer, ApMisc, HeapUtil, StrCase;
type
  NB=function: byte;
  NlB=function(Arg5: longint): byte;
  NlQ=procedure(Arg5: longint);
  TWriteProc=procedure(Arg5: longint; Arg6: byte);
  NliQ=procedure(Arg5: longint; Arg6: integer);
  NlvB=function(Arg5: longint; var Arg6): byte;
  TReadProc=procedure(Arg5: longint; var Arg6);
  NlviB=function(Arg5: longint; var Arg6; Arg7: integer): byte;
  NlvvB=function(Arg5: longint; var Arg6; var Arg7): byte;
  TDataFile=file of byte;
  Temp=array[1..16] of char;
  TDataView=record case word of 0: (Total: longint);
    1: (Buf2: array[1..65000] of byte);
    2: (Filler: array[1..37] of byte; Val2: byte);
    3: (Filler2: array[1..46] of byte; Val3: byte);
    4: (Filler3: array[1..107] of byte; Val4: byte);
    5: (Filler4: array[1..120] of byte; Temp2: NB) end;
  TVariantFieldRec=record case word of 0: (ItemPtr: pointer);
    1: (Filler5: array[1..4] of byte; ItemValue: byte);
    2: (Filler6: array[1..5] of byte; ItemValue2: byte);
    3: (Filler7: array[1..6] of byte; ItemCount: longint);
    4: (Filler8: array[1..10] of byte; ItemValue3: byte);
    5: (Filler9: array[1..43] of byte; ItemValue4: byte);
    6: (Filler10: array[1..45] of byte; ItemValue5: byte);
    7: (Filler11: array[1..46] of byte; ItemValue6: byte);
    8: (Filler12: array[1..47] of byte; ItemIndex: integer);
    9: (Filler13: array[1..49] of byte; ItemValue7: byte);
    10: (Filler14: array[1..65] of byte; ItemValue8: byte);
    11: (Filler15: array[1..66] of byte; ItemValue9: byte);
    12: (Filler16: array[1..75] of byte; ItemFlag: boolean);
    13: (Filler17: array[1..75] of byte; ItemField: shortint);
    14: (Filler18: array[1..75] of byte; ItemValue10: byte);
    15: (Filler19: array[1..76] of byte; ItemValue11: byte);
    16: (Filler20: array[1..77] of byte; ItemIndex2: integer);
    17: (Filler21: array[1..79] of byte; ItemValue12: byte);
    18: (Filler22: array[1..85] of byte; ItemValue13: byte);
    19: (Filler23: array[1..93] of byte; ItemIndex3: integer) end;
  TVariantFieldRec2=record case word of 0: (ItemPtr2: pointer);
    1: (Filler24: array[1..4] of byte; ItemValue14: byte) end;
  TVariantFieldRec3=record case word of 0: (Filler25: array[1..17] of byte; ItemBuffer: array[0..64982] of byte);
    1: (Filler26: array[1..18] of byte; ItemCount2: longint);
    2: (Filler27: array[1..18] of byte; ItemValue15: byte);
    3: (Filler28: array[1..19] of byte; ItemValue16: byte) end;
  TVariantFieldRec4=record case word of 0: (ItemPtr3: pointer);
    1: (Filler29: array[1..4] of byte; ItemValue17: byte) end;
  TVariantFieldRec5=record case word of 0: (Filler30: array[1..18] of byte; ItemCount3: longint) end;
  TVariantFieldRec6=record case word of 0: (ItemIndex4: integer);
    1: (ItemPtr4: pointer);
    2: (Filler31: array[1..2] of byte; ItemIndex5: integer);
    3: (Filler32: array[1..29] of byte; ItemWord: word);
    4: (Filler33: array[1..342] of byte; ItemCount4: longint);
    5: (Filler34: array[1..366] of byte; ItemIndex6: integer) end;
  TVariantFieldRec7=record case word of 0: (ItemCount5: longint) end;
  TVariantFieldRec8=record case word of 0: (ItemPtr5: pointer);
    1: (Filler35: array[1..72] of byte; ItemValue18: byte) end;
  TVariantFieldRec9=record case word of 0: (ItemCount6: longint) end;
  TVariantFieldRec10=record case word of 0: (ItemPtr6: pointer);
    1: (Filler36: array[1..9] of byte; ItemBuffer2: array[0..64990] of byte) end;
  TVariantFieldRec11=record case word of 0: (ItemCount7: longint) end;
  TVariantFieldRec12=record case word of 0: (ItemPtr7: pointer);
    1: (Filler37: array[1..4] of byte; ItemValue19: byte);
    2: (Filler38: array[1..9] of byte; ItemCount8: longint);
    3: (Filler39: array[1..17] of byte; ItemValue20: byte);
    4: (Filler40: array[1..22] of byte; ItemValue21: byte);
    5: (Filler41: array[1..23] of byte; ItemIndex7: integer);
    6: (Filler42: array[1..29] of byte; ItemIndex8: integer);
    7: (Filler43: array[1..366] of byte; ItemIndex9: integer);
    8: (Filler44: array[1..368] of byte; ItemIndex10: integer);
    9: (Filler45: array[1..393] of byte; ItemPtr8: pointer);
    10: (Filler46: array[1..401] of byte; ItemPtr9: pointer);
    11: (Filler47: array[1..549] of byte; ItemCount9: longint);
    12: (Filler48: array[1..559] of byte; ItemValue22: byte) end;
  TVariantFieldRec13=record case word of 0: (ItemCount10: longint) end;
  TVariantFieldRec14=record case word of 0: (ItemPtr10: pointer);
    1: (Filler49: array[1..4] of byte; ItemValue23: byte);
    2: (Filler50: array[1..50] of byte; ItemValue24: byte);
    3: (Filler51: array[1..96] of byte; ItemBuffer3: array[0..64903] of byte) end;
  TVariantFieldRec15=record case word of 0: (ItemPtr11: pointer);
    1: (ItemCount11: longint);
    2: (Filler52: array[1..18] of byte; ItemCount12: longint);
    3: (Filler53: array[1..18] of byte; ItemIndex11: integer) end;
  TVariantFieldRec16=record case word of 0: (ItemPtr12: pointer);
    1: (Filler54: array[1..66] of byte; ItemValue25: byte);
    2: (Filler55: array[1..72] of byte; ItemValue26: byte) end;
  TVariantFieldRec17=record case word of 0: (ItemCount13: longint) end;
  TVariantFieldRec18=record case word of 0: (ItemPtr13: pointer);
    1: (Filler56: array[1..72] of byte; ItemValue27: byte) end;
  TVariantFieldRec19=record case word of 0: (ItemCount14: longint) end;
  TVariantFieldRec20=record case word of 0: (ItemPtr14: pointer);
    1: (Filler57: array[1..65] of byte; ItemValue28: byte) end;
  TVariantFieldRec21=record case word of 0: (ItemCount15: longint) end;
  TVariantFieldRec22=record case word of 0: (ItemPtr15: pointer);
    1: (Filler58: array[1..4] of byte; ItemValue29: byte);
    2: (Filler59: array[1..52] of byte; ItemValue30: byte);
    3: (Filler60: array[1..65] of byte; ItemValue31: byte);
    4: (Filler61: array[1..68] of byte; ItemValue32: byte);
    5: (Filler62: array[1..68] of byte; ItemField2: shortint);
    6: (Filler63: array[1..89] of byte; ItemBuffer4: array[0..64910] of byte);
    7: (Filler64: array[1..95] of byte; ItemValue33: byte) end;
  TVariantFieldRec23=record case word of 0: (Filler65: array[1..8] of byte; ItemWord2: word);
    1: (Filler66: array[1..93] of byte; ItemValue34: byte) end;
  TVariantFieldRec24=record case word of 0: (ItemCount16: longint);
    1: (Filler67: array[1..18] of byte; ItemCount17: longint);
    2: (Filler68: array[1..348] of byte; ItemIndex12: integer) end;
  TVariantFieldRec25=record case word of 0: (ItemPtr16: pointer);
    1: (Filler69: array[1..4] of byte; ItemValue35: byte);
    2: (Filler70: array[1..52] of byte; ItemValue36: byte);
    3: (Filler71: array[1..66] of byte; ItemValue37: byte);
    4: (Filler72: array[1..69] of byte; ItemValue38: byte);
    5: (Filler73: array[1..69] of byte; ItemField3: shortint);
    6: (Filler74: array[1..89] of byte; ItemBuffer5: array[0..64910] of byte);
    7: (Filler75: array[1..95] of byte; ItemValue39: byte) end;
  TVariantFieldRec26=record case word of 0: (ItemCount18: longint);
    1: (Filler76: array[1..18] of byte; ItemCount19: longint);
    2: (Filler77: array[1..348] of byte; ItemIndex13: integer) end;
  TVariantFieldRec27=record case word of 0: (ItemPtr17: pointer);
    1: (Filler78: array[1..6] of byte; ItemCount20: longint);
    2: (Filler79: array[1..50] of byte; ItemValue40: byte);
    3: (Filler80: array[1..52] of byte; ItemValue41: byte);
    4: (Filler81: array[1..65] of byte; ItemValue42: byte);
    5: (Filler82: array[1..66] of byte; ItemValue43: byte);
    6: (Filler83: array[1..68] of byte; ItemValue44: byte);
    7: (Filler84: array[1..69] of byte; ItemValue45: byte);
    8: (Filler85: array[1..89] of byte; ItemCount21: longint);
    9: (Filler86: array[1..95] of byte; ItemValue46: byte) end;
  TVariantFieldRec28=record case word of 0: (ItemCount22: longint) end;
  TVariantFieldRec29=record case word of 0: (ItemPtr18: pointer);
    1: (Filler87: array[1..4] of byte; ItemValue47: byte);
    2: (Filler88: array[1..66] of byte; ItemValue48: byte);
    3: (Filler89: array[1..70] of byte; ItemValue49: byte);
    4: (Filler90: array[1..83] of byte; ItemIndex14: integer);
    5: (Filler91: array[1..83] of byte; ItemWord3: word) end;
  TVariantFieldRec30=record case word of 0: (ItemCount23: longint);
    1: (Filler92: array[1..18] of byte; ItemCount24: longint);
    2: (Filler93: array[1..29] of byte; ItemWord4: word);
    3: (Filler94: array[1..346] of byte; ItemIndex15: integer);
    4: (Filler95: array[1..348] of byte; ItemIndex16: integer) end;
  TVariantFieldRec31=record case word of 0: (ItemPtr19: pointer);
    1: (Filler96: array[1..79] of byte; ItemPtr20: pointer) end;
  TVariantFieldRec32=record case word of 0: (Filler97: array[1..5] of byte; ItemCount25: longint);
    1: (Filler98: array[1..9] of byte; ItemCount26: longint);
    2: (Filler99: array[1..33] of byte; ItemIndex17: integer);
    3: (Filler100: array[1..42] of byte; ItemField4: TStr79);
    4: (Filler101: array[1..42] of byte; ItemText: string);
    5: (Filler102: array[1..258] of byte; ItemText2: string);
    6: (Filler103: array[1..338] of byte; ItemCount27: longint);
    7: (Filler104: array[1..342] of byte; ItemCount28: longint) end;
  TVariantFieldRec33=record case word of 0: (ItemPtr21: pointer);
    1: (Filler105: array[1..42] of byte; ItemValue50: byte);
    2: (Filler106: array[1..43] of byte; ItemValue51: byte);
    3: (Filler107: array[1..46] of byte; ItemValue52: byte) end;
  TVariantFieldRec34=record case word of 0: (Filler108: array[1..75] of byte; ItemFlag2: boolean);
    1: (Filler109: array[1..75] of byte; ItemField5: shortint);
    2: (Filler110: array[1..79] of byte; ItemValue53: byte);
    3: (Filler111: array[1..85] of byte; ItemValue54: byte) end;
  TVariantFieldRec35=record case word of 0: (ItemCount29: longint);
    1: (Filler112: array[1..5] of byte; ItemCount30: longint);
    2: (Filler113: array[1..9] of byte; ItemCount31: longint);
    3: (Filler114: array[1..38] of byte; ItemCount32: longint);
    4: (Filler115: array[1..42] of byte; ItemText3: string);
    5: (Filler116: array[1..405] of byte; ItemField6: file);
    6: (Filler117: array[1..533] of byte; ItemValue55: byte);
    7: (Filler118: array[1..537] of byte; ItemCount33: longint);
    8: (Filler119: array[1..541] of byte; ItemCount34: longint);
    9: (Filler120: array[1..545] of byte; ItemCount35: longint);
    10: (Filler121: array[1..549] of byte; ItemCount36: longint);
    11: (Filler122: array[1..559] of byte; ItemValue56: byte) end;
  TVariantFieldRec36=record case word of 0: (ItemCount37: longint);
    1: (Filler123: array[1..9] of byte; ItemIndex18: integer);
    2: (Filler124: array[1..11] of byte; ItemIndex19: integer);
    3: (Filler125: array[1..405] of byte; ItemField7: file);
    4: (Filler126: array[1..533] of byte; ItemPtr22: pointer);
    5: (Filler127: array[1..533] of byte; ItemValue57: byte);
    6: (Filler128: array[1..537] of byte; ItemCount38: longint);
    7: (Filler129: array[1..549] of byte; ItemCount39: longint);
    8: (Filler130: array[1..559] of byte; ItemValue58: byte) end;
  TVariantFieldRec37=record case word of 0: (ItemPtr23: pointer);
    1: (Filler131: array[1..73] of byte; ItemIndex20: integer);
    2: (Filler132: array[1..79] of byte; ItemPtr24: pointer);
    3: (Filler133: array[1..83] of byte; ItemIndex21: integer);
    4: (Filler134: array[1..83] of byte; ItemWord5: word) end;
  TVariantFieldRec38=record case word of 0: (Filler135: array[1..338] of byte; ItemCount40: longint);
    1: (Filler136: array[1..342] of byte; ItemCount41: longint);
    2: (Filler137: array[1..350] of byte; ItemField8: TByteArray8);
    3: (Filler138: array[1..358] of byte; ItemCount42: longint);
    4: (Filler139: array[1..397] of byte; ItemField9: NlviB);
    5: (Filler140: array[1..549] of byte; ItemCount43: longint) end;
  TVariantFieldRec39=record case word of 0: (ItemPtr25: pointer);
    1: (Filler141: array[1..51] of byte; ItemValue59: byte);
    2: (Filler142: array[1..52] of byte; ItemValue60: byte);
    3: (Filler143: array[1..67] of byte; ItemValue61: byte);
    4: (Filler144: array[1..73] of byte; ItemIndex22: integer) end;
  TVariantFieldRec40=record case word of 0: (ItemPtr26: pointer);
    1: (ItemIndex23: integer);
    2: (Filler145: array[1..2] of byte; ItemIndex24: integer);
    3: (Filler146: array[1..37] of byte; ItemValue62: byte);
    4: (Filler147: array[1..370] of byte; ItemValue63: byte);
    5: (Filler148: array[1..379] of byte; ItemWord6: word) end;
  TVariantFieldRec41=record case word of 0: (ItemPtr27: pointer);
    1: (Filler149: array[1..6] of byte; ItemCount44: longint);
    2: (Filler150: array[1..10] of byte; ItemValue64: byte);
    3: (Filler151: array[1..42] of byte; ItemValue65: byte);
    4: (Filler152: array[1..43] of byte; ItemValue66: byte);
    5: (Filler153: array[1..44] of byte; ItemValue67: byte);
    6: (Filler154: array[1..45] of byte; ItemValue68: byte);
    7: (Filler155: array[1..47] of byte; ItemWord7: word);
    8: (Filler156: array[1..49] of byte; ItemValue69: byte);
    9: (Filler157: array[1..51] of byte; ItemValue70: byte);
    10: (Filler158: array[1..52] of byte; ItemValue71: byte);
    11: (Filler159: array[1..53] of byte; ItemField10: TByteArray8);
    12: (Filler160: array[1..53] of byte; ItemValue72: byte);
    13: (Filler161: array[1..67] of byte; ItemValue73: byte);
    14: (Filler162: array[1..70] of byte; ItemValue74: byte);
    15: (Filler163: array[1..72] of byte; ItemValue75: byte);
    16: (Filler164: array[1..73] of byte; ItemIndex25: integer);
    17: (Filler165: array[1..79] of byte; ItemPtr28: pointer);
    18: (Filler166: array[1..83] of byte; ItemIndex26: integer);
    19: (Filler167: array[1..90] of byte; ItemValue76: byte);
    20: (Filler168: array[1..91] of byte; ItemValue77: byte);
    21: (Filler169: array[1..92] of byte; ItemValue78: byte);
    22: (Filler170: array[1..95] of byte; ItemValue79: byte);
    23: (Filler171: array[1..96] of byte; ItemCount45: longint);
    24: (Filler172: array[1..99] of byte; ItemValue80: byte) end;
  TVariantFieldRec42=record case word of 0: (ItemCount46: longint);
    1: (ItemIndex27: integer);
    2: (ItemPtr29: pointer);
    3: (Filler173: array[1..2] of byte; ItemIndex28: integer);
    4: (Filler174: array[1..5] of byte; ItemCount47: longint);
    5: (Filler175: array[1..23] of byte; ItemWord8: word);
    6: (Filler176: array[1..25] of byte; ItemWord9: word);
    7: (Filler177: array[1..35] of byte; ItemWord10: word);
    8: (Filler178: array[1..326] of byte; ItemField11: TWriteProc);
    9: (Filler179: array[1..330] of byte; ItemField12: NlB);
    10: (Filler180: array[1..338] of byte; ItemCount48: longint);
    11: (Filler181: array[1..342] of byte; ItemCount49: longint);
    12: (Filler182: array[1..346] of byte; ItemIndex29: integer);
    13: (Filler183: array[1..346] of byte; ItemWord11: word);
    14: (Filler184: array[1..348] of byte; ItemIndex30: integer);
    15: (Filler185: array[1..350] of byte; ItemValue81: byte);
    16: (Filler186: array[1..350] of byte; ItemField13: TByteArray8);
    17: (Filler187: array[1..358] of byte; ItemCount50: longint);
    18: (Filler188: array[1..370] of byte; ItemValue82: byte);
    19: (Filler189: array[1..370] of byte; ItemField14: TByteArray8);
    20: (Filler190: array[1..378] of byte; ItemValue83: byte);
    21: (Filler191: array[1..379] of byte; ItemWord12: word);
    22: (Filler192: array[1..393] of byte; ItemField15: NlQ);
    23: (Filler193: array[1..401] of byte; ItemField16: NlQ);
    24: (Filler194: array[1..549] of byte; ItemCount51: longint);
    25: (Filler195: array[1..559] of byte; ItemValue84: byte) end;
  TVariantFieldRec43=record case word of 0: (Filler196: array[1..334] of byte; ItemField17: NlQ) end;
  TVariantFieldRec44=record case word of 0: (ItemPtr30: pointer);
    1: (Filler197: array[1..102] of byte; ItemValue85: byte) end;
  TVariantFieldRec45=record case word of 0: (Filler198: array[1..43] of byte; ItemValue86: byte);
    1: (Filler199: array[1..45] of byte; ItemValue87: byte) end;
  TVariantFieldRec46=record case word of 0: (ItemCount52: longint) end;
  TVariantFieldRec47=record case word of 0: (ItemPtr31: pointer);
    1: (Filler200: array[1..4] of byte; ItemValue88: byte);
    2: (Filler201: array[1..5] of byte; ItemValue89: byte);
    3: (Filler202: array[1..50] of byte; ItemValue90: byte);
    4: (Filler203: array[1..96] of byte; ItemBuffer6: array[0..64903] of byte) end;
  TVariantFieldRec48=record case word of 0: (ItemCount53: longint);
    1: (Filler204: array[1..18] of byte; ItemCount54: longint) end;
  TVariantFieldRec49=record case word of 0: (ItemPtr32: pointer);
    1: (Filler205: array[1..102] of byte; ItemValue91: byte);
    2: (Filler206: array[1..102] of byte; ItemCh: char) end;
  TVariantFieldRec50=record case word of 0: (ItemValue92: byte) end;
  TVariantFieldRec51=record case word of 0: (ItemPtr33: pointer);
    1: (Filler207: array[1..4] of byte; ItemValue93: byte);
    2: (Filler208: array[1..5] of byte; ItemValue94: byte);
    3: (Filler209: array[1..61] of byte; ItemIndex31: integer);
    4: (Filler210: array[1..85] of byte; ItemPtr34: pointer) end;
  TVariantFieldRec52=record case word of 0: (Filler211: array[1..18] of byte; ItemCount55: longint) end;
  TVariantFieldRec53=record case word of 0: (ItemPtr35: pointer);
    1: (Filler212: array[1..61] of byte; ItemIndex32: integer);
    2: (Filler213: array[1..64] of byte; ItemValue95: byte);
    3: (Filler214: array[1..83] of byte; ItemWord13: word);
    4: (Filler215: array[1..85] of byte; ItemPtr36: pointer) end;
  TVariantFieldRec54=record case word of 0: (ItemPtr37: pointer);
    1: (ItemCount56: longint);
    2: (Filler216: array[1..338] of byte; ItemCount57: longint);
    3: (Filler217: array[1..342] of byte; ItemCount58: longint);
    4: (Filler218: array[1..378] of byte; ItemValue96: byte);
    5: (Filler219: array[1..549] of byte; ItemCount59: longint) end;
  TVariantFieldRec55=record case word of 0: (ItemPtr38: pointer);
    1: (Filler220: array[1..5] of byte; ItemFlag3: boolean);
    2: (Filler221: array[1..5] of byte; ItemValue97: byte);
    3: (Filler222: array[1..89] of byte; ItemValue98: byte);
    4: (Filler223: array[1..90] of byte; ItemValue99: byte);
    5: (Filler224: array[1..92] of byte; ItemValue100: byte);
    6: (Filler225: array[1..100] of byte; ItemIndex33: integer) end;
  TVariantFieldRec56=record case word of 0: (ItemPtr39: pointer);
    1: (Filler226: array[1..75] of byte; ItemValue101: byte) end;
  TVariantFieldRec57=record case word of 0: (Filler227: array[1..22] of byte; ItemValue102: byte) end;
  TVariantFieldRec58=record case word of 0: (ItemPtr40: pointer);
    1: (Filler228: array[1..79] of byte; ItemPtr41: pointer);
    2: (Filler229: array[1..83] of byte; ItemIndex34: integer) end;
  TVariantFieldRec59=record case word of 0: (Filler230: array[1..5] of byte; ItemCount60: longint);
    1: (Filler231: array[1..9] of byte; ItemCount61: longint);
    2: (Filler232: array[1..33] of byte; ItemIndex35: integer);
    3: (Filler233: array[1..42] of byte; ItemField18: TStr79);
    4: (Filler234: array[1..42] of byte; ItemText4: string);
    5: (Filler235: array[1..338] of byte; ItemCount62: longint);
    6: (Filler236: array[1..342] of byte; ItemCount63: longint);
    7: (Filler237: array[1..378] of byte; ItemValue103: byte) end;
  TVariantFieldRec60=record case word of 0: (ItemPtr42: pointer);
    1: (Filler238: array[1..51] of byte; ItemValue104: byte);
    2: (Filler239: array[1..52] of byte; ItemValue105: byte);
    3: (Filler240: array[1..71] of byte; ItemValue106: byte);
    4: (Filler241: array[1..73] of byte; ItemIndex36: integer) end;
  TVariantFieldRec61=record case word of 0: (ItemPtr43: pointer);
    1: (Filler242: array[1..249] of byte; ItemValue107: byte);
    2: (Filler243: array[1..254] of byte; ItemIndex37: integer);
    3: (Filler244: array[1..370] of byte; ItemValue108: byte);
    4: (Filler245: array[1..378] of byte; ItemValue109: byte);
    5: (Filler246: array[1..379] of byte; ItemWord14: word) end;
  TVariantFieldRec62=record case word of 0: (ItemPtr44: pointer);
    1: (Filler247: array[1..10] of byte; ItemValue110: byte);
    2: (Filler248: array[1..43] of byte; ItemValue111: byte);
    3: (Filler249: array[1..46] of byte; ItemValue112: byte);
    4: (Filler250: array[1..47] of byte; ItemWord15: word);
    5: (Filler251: array[1..51] of byte; ItemValue113: byte);
    6: (Filler252: array[1..52] of byte; ItemValue114: byte);
    7: (Filler253: array[1..53] of byte; ItemField19: TByteArray8);
    8: (Filler254: array[1..53] of byte; ItemValue115: byte);
    9: (Filler255: array[1..61] of byte; ItemWord16: word);
    10: (Filler256: array[1..63] of byte; ItemValue116: byte);
    11: (Filler257: array[1..64] of byte; ItemValue117: byte);
    12: (Filler258: array[1..71] of byte; ItemValue118: byte);
    13: (Filler259: array[1..72] of byte; ItemValue119: byte);
    14: (Filler260: array[1..73] of byte; ItemIndex38: integer);
    15: (Filler261: array[1..75] of byte; ItemField20: shortint);
    16: (Filler262: array[1..76] of byte; ItemValue120: byte);
    17: (Filler263: array[1..77] of byte; ItemIndex39: integer);
    18: (Filler264: array[1..77] of byte; ItemWord17: word);
    19: (Filler265: array[1..79] of byte; ItemPtr45: pointer);
    20: (Filler266: array[1..83] of byte; ItemIndex40: integer);
    21: (Filler267: array[1..83] of byte; ItemValue121: byte);
    22: (Filler268: array[1..89] of byte; ItemCount64: longint);
    23: (Filler269: array[1..95] of byte; ItemValue122: byte);
    24: (Filler270: array[1..96] of byte; ItemCount65: longint);
    25: (Filler271: array[1..98] of byte; ItemValue123: byte);
    26: (Filler272: array[1..99] of byte; ItemValue124: byte);
    27: (Filler273: array[1..100] of byte; ItemIndex41: integer);
    28: (Filler274: array[1..100] of byte; ItemWord18: word) end;
  TVariantFieldRec63=record case word of 0: (ItemCount66: longint);
    1: (ItemIndex42: integer);
    2: (ItemPtr46: pointer);
    3: (Filler275: array[1..2] of byte; ItemIndex43: integer);
    4: (Filler276: array[1..5] of byte; ItemCount67: longint);
    5: (Filler277: array[1..23] of byte; ItemWord19: word);
    6: (Filler278: array[1..25] of byte; ItemWord20: word);
    7: (Filler279: array[1..29] of byte; ItemIndex44: integer);
    8: (Filler280: array[1..29] of byte; ItemWord21: word);
    9: (Filler281: array[1..35] of byte; ItemWord22: word);
    10: (Filler282: array[1..38] of byte; ItemCount68: longint);
    11: (Filler283: array[1..42] of byte; ItemValue125: byte);
    12: (Filler284: array[1..42] of byte; ItemField21: TStr79);
    13: (Filler285: array[1..42] of byte; ItemText5: string);
    14: (Filler286: array[1..122] of byte; ItemField22: NlvB);
    15: (Filler287: array[1..326] of byte; ItemField23: TWriteProc);
    16: (Filler288: array[1..338] of byte; ItemCount69: longint);
    17: (Filler289: array[1..342] of byte; ItemCount70: longint);
    18: (Filler290: array[1..346] of byte; ItemIndex45: integer);
    19: (Filler291: array[1..346] of byte; ItemWord23: word);
    20: (Filler292: array[1..348] of byte; ItemIndex46: integer);
    21: (Filler293: array[1..350] of byte; ItemField24: TByteArray8);
    22: (Filler294: array[1..350] of byte; ItemValue126: byte);
    23: (Filler295: array[1..358] of byte; ItemCount71: longint);
    24: (Filler296: array[1..370] of byte; ItemValue127: byte);
    25: (Filler297: array[1..370] of byte; ItemField25: TByteArray8);
    26: (Filler298: array[1..378] of byte; ItemValue128: byte);
    27: (Filler299: array[1..379] of byte; ItemIndex47: integer);
    28: (Filler300: array[1..381] of byte; ItemField26: NlQ);
    29: (Filler301: array[1..385] of byte; ItemField27: NlvvB);
    30: (Filler302: array[1..549] of byte; ItemCount72: longint) end;
  TVariantFieldRec64=record case word of 0: (ItemPtr47: pointer);
    1: (Filler303: array[1..51] of byte; ItemValue129: byte) end;
  TVariantFieldRec65=record case word of 0: (ItemPtr48: pointer);
    1: (Filler304: array[1..334] of byte; ItemField28: NlQ) end;
  TVariantFieldRec66=record case word of 0: (Idx: integer);
    1: (Val5: byte);
    2: (Buf3: array[1..2] of byte);
    3: (Filler305: array[1..1] of byte; Val6: byte) end;
  TVariantFieldRec67=record case word of 0: (Filler306: array[1..29] of byte; ItemIndex48: integer);
    1: (Filler307: array[1..33] of byte; ItemIndex49: integer) end;
  TVariantFieldRec68=record case word of 0: (Temp3: TStr2);
    1: (Val7: byte);
    2: (Buf4: array[1..3] of byte);
    3: (Filler308: array[1..1] of byte; Val8: byte) end;
  TVariantFieldRec69=record case word of 0: (ItemPtr49: pointer);
    1: (Filler309: array[1..4] of byte; ItemValue130: byte) end;
  TVariantFieldRec70=record case word of 0: (Filler310: array[1..18] of byte; ItemCount73: longint);
    1: (Filler311: array[1..18] of byte; ItemIndex50: integer) end;
  POctet=^byte;
  YL=^longint;
  YP=^pointer;
  PDataView=^TDataView;
  PVariant=^TVariantFieldRec;
  PVariant2=^TVariantFieldRec2;
  PVariant3=^TVariantFieldRec3;
  PVariant4=^TVariantFieldRec4;
  PVariant5=^TVariantFieldRec5;
  PVariant6=^TVariantFieldRec6;
  PVariant7=^TVariantFieldRec7;
  PVariant8=^TVariantFieldRec8;
  PVariant9=^TVariantFieldRec9;
  PVariant10=^TVariantFieldRec10;
  PVariant11=^TVariantFieldRec11;
  PVariant12=^TVariantFieldRec12;
  PVariant13=^TVariantFieldRec13;
  PVariant14=^TVariantFieldRec14;
  PVariant15=^TVariantFieldRec15;
  PVariant16=^TVariantFieldRec16;
  PVariant17=^TVariantFieldRec17;
  PVariant18=^TVariantFieldRec18;
  PVariant19=^TVariantFieldRec19;
  PVariant20=^TVariantFieldRec20;
  PVariant21=^TVariantFieldRec21;
  PVariant22=^TVariantFieldRec22;
  PVariant23=^TVariantFieldRec23;
  PVariant24=^TVariantFieldRec24;
  PVariant25=^TVariantFieldRec25;
  PVariant26=^TVariantFieldRec26;
  PVariant27=^TVariantFieldRec27;
  PVariant28=^TVariantFieldRec28;
  PVariant29=^TVariantFieldRec29;
  PVariant30=^TVariantFieldRec30;
  PVariant31=^TVariantFieldRec31;
  PVariant32=^TVariantFieldRec32;
  PVariant33=^TVariantFieldRec33;
  PVariant34=^TVariantFieldRec34;
  PVariant35=^TVariantFieldRec35;
  PVariant36=^TVariantFieldRec36;
  PVariant37=^TVariantFieldRec37;
  PVariant38=^TVariantFieldRec38;
  PVariant39=^TVariantFieldRec39;
  PVariant40=^TVariantFieldRec40;
  PVariant41=^TVariantFieldRec41;
  PVariant42=^TVariantFieldRec42;
  PVariant43=^TVariantFieldRec43;
  PVariant44=^TVariantFieldRec44;
  PVariant45=^TVariantFieldRec45;
  PVariant46=^TVariantFieldRec46;
  PVariant47=^TVariantFieldRec47;
  PVariant48=^TVariantFieldRec48;
  PVariant49=^TVariantFieldRec49;
  PVariant50=^TVariantFieldRec50;
  PVariant51=^TVariantFieldRec51;
  PVariant52=^TVariantFieldRec52;
  PVariant53=^TVariantFieldRec53;
  PVariant54=^TVariantFieldRec54;
  PVariant55=^TVariantFieldRec55;
  PVariant56=^TVariantFieldRec56;
  PVariant57=^TVariantFieldRec57;
  PVariant58=^TVariantFieldRec58;
  PVariant59=^TVariantFieldRec59;
  PVariant60=^TVariantFieldRec60;
  PVariant61=^TVariantFieldRec61;
  PVariant62=^TVariantFieldRec62;
  PVariant63=^TVariantFieldRec63;
  PVariant64=^TVariantFieldRec64;
  PVariant65=^TVariantFieldRec65;
  PVariant66=^TVariantFieldRec67;
  PVariant67=^TVariantFieldRec69;
  PVariant68=^TVariantFieldRec70;
var
  UILong2View: NlB absolute UILong2;
  KeysLong2View: NlQ absolute KeysLong2;
  UILongView: TWriteProc absolute UILong;
  DigiLong3View: NliQ absolute DigiLong3;
  RegFLongView: TReadProc absolute RegFLong;
  ZmodemHexBuffer: array[0..65519] of byte absolute ZmodemHex;
  ZmodemBlocksBuffer: array[0..32759] of integer absolute ZmodemBlocks;
  ZmodemWindowsBuffer: array[0..32759] of integer absolute ZmodemWindows;
  ZmodLongBuffer2: array[0..32759] of word absolute ZmodemBlocks;
  ZmodLong2Buffer2: array[0..32759] of word absolute ZmodemWindows;
  XferFlag2Value: byte absolute XferFlag2;
  FidoFlag5Value: byte absolute FidoFlag5;
  XferFlag4Value: byte absolute XferFlag4;
  ZmodNum4Value: byte absolute ZmodNum4;
  ZmodNum7Value: byte absolute ZmodNum7;
  ZmodFlagValue: byte absolute ZmodFlag;
  ZmodFlag2Value: byte absolute ZmodFlag2;
  ZmodFlag3Value: byte absolute ZmodFlag3;
  ZmodemReceiveValue: byte absolute ZmodemReceive;
  ZmodNum9Value: byte absolute ZmodNum9;
  ZmodFlag4Value: byte absolute ZmodFlag4;
  XferFlag5Value: byte absolute XferFlag5;
  ZmodNumIndex: integer absolute ZmodNum;
  ZmodNum2Index: integer absolute ZmodNum2;
  ZmodNum3Index: integer absolute ZmodNum3;
  ZmodNum5Index: integer absolute ZmodNum5;
  ZmodNum6Index: integer absolute ZmodNum6;
  ZmodemStateIndex: integer absolute ZmodemState;
  ZmodNum8Index: integer absolute ZmodNum8;
  XferLong6Index: integer absolute XferLong6;
  DigiNum3Index: integer absolute DigiNum3;
  ZmodemHexView: Temp absolute ZmodemHex;
  ZmodNum2Word: word absolute ZmodNum2;
  ZmodNum8Word: word absolute ZmodNum8;
  StarNum5Word: word absolute StarNum5;
  DigiNum3Word: word absolute DigiNum3;
{$F+}
procedure ApZmodemSetStatus(var Arg4; Arg: integer; Arg2: integer; Arg3: integer); forward;
procedure UpdateBlockCheck(Arg2: pointer; Arg3: byte); forward;
procedure SendBlockCheck(Arg3: pointer); forward;
function VerifyBlockCheck(Arg3: pointer): boolean; forward;
procedure ApZmodemSetStatus2(Arg3: pointer); forward;
procedure RunApZmodem(Arg3: pointer); forward;
function GetApZmodem(Arg3: pointer): boolean; forward;
procedure PollApZmodem(Arg: pointer; var Arg3); forward;
procedure ApZmodemStartTimer(Arg3: pointer); forward;
procedure PutCharHex(Arg2: pointer; Arg3: byte); forward;
procedure ProcessApZmodem(Arg2: pointer; Arg3: byte); forward;
procedure DispatchApZmodem(Arg: pointer; var Arg3); forward;
procedure RunApZmodem2(Arg: pointer; var Arg3); forward;
function ApZmodemCheckStatus(Arg3: pointer): boolean; forward;
function ApZmodemCheckStatus2(Arg2: pointer; Arg3: byte): boolean; forward;
procedure ApZmodemSetStatus3(Arg3: pointer); forward;
function GetApZmodem2(Arg8: pointer; var Arg9; var Arg; var Arg3): boolean; forward;
procedure ApZmodemParseNumber(Arg3: pointer); forward;
procedure ApZmodemSetStatus4(Arg3: pointer); forward;
procedure ApZmodemSetStatus5(Arg3: pointer); forward;
function ApZmodemSetStatusFile(Arg3: pointer): byte; forward;
procedure DispatchApZmodem2(Arg2: pointer; Arg3: byte); forward;
procedure ProcessApZmodem2(Arg2: pointer; Arg3: byte); forward;
function GetApZmodem3(Arg2: pointer; Arg3: byte): TStr2; forward;
procedure ApZmodemCopyData(Arg4: pointer; var Arg2; Arg3: integer); forward;
procedure SetApZmodem3(Arg3: pointer); forward;
procedure SetApZmodem4(Arg3: pointer); forward;
procedure ApZmodemCopyData2(Arg3: pointer); forward;
procedure ApZmodemSetStatus6(Arg3: pointer); forward;
function ApZmodemSetStatusFile2(Arg3: pointer): byte; forward;
{ Flag is set. }
function FlagIsSet(a, b: word): boolean; inline($5A/$58/$21/$D0/$74/$02/$B0/$01);
{ Include one character in the running CRC. }
function UpdateCrc32(b: byte; c: longint): longint;
inline($5B/$5A/$59/$52/$53/$31/$CB/$30/$FF/$D1/$E3/$D1/$E3/$03/$1E/>StarNum5Word/$8B/$07/
$8B/$4F/$02/$5B/$5A/$51/$B9/$08/$00/$D1/$EA/$D1/$DB/$E2/$FA/$81/$E2/$FF/$00/
$59/$31/$D8/$89/$CB/$31/$DA);
{ Lo case. }
function LoCase(c: byte): byte; inline($58/$3C/$41/$72/$06/$3C/$5A/$77/$02/$0C/$20);
{ Init zmodem. }
procedure InitZmodem(var Arg; Arg2: integer; Arg3: integer);
begin
  ApZmodemSetStatus(Arg, Arg2, Arg3, XferLong6Index);
end;
{ Install the service routine. }
procedure ApZmodemSetStatus(var Arg4; Arg: integer; Arg2: integer; Arg3: integer);
var Total2: longint;
  Val9: byte absolute Total2;
  Temp4: TDataView absolute Arg2;
begin
  DigiNum3Index := 0;
  ApAbsPclSetStatus(Val9, Temp4.Total, Arg3);
  if (DigiNum3Index=0) then
  begin
    if (not TryGetMem(Arg4, 103)) then
    begin
      DigiLong3View(Temp4.Total, 8);
      FreeApAbsPcl(Val9);
    end
    else
    begin
      YL(pointer(Arg4))^ := Total2;
      with PVariant(pointer(Arg4))^ do
      begin
        with PVariant12(ItemPtr)^ do
        begin
          ItemFlag := FlagIsSet(Arg3, 32768);
          with PVariant23(ItemPtr7)^ do
          begin
            if ((ItemValue34<>0) and ((ZmodLong2Buffer2[ItemField] + 30)>ItemWord2)) then
            begin
              DigiNum3Index := 19936;
              FreeApAbsPcl(Val9);
              exit;
            end;
          end;
          if ((not TryGetMem(ItemValue12, ZmodemBlocksBuffer[ItemField])) or (not TryGetMem(ItemValue13,
  ZmodemWindowsBuffer[ItemField]))) then
          begin
            ReleaseMem(ItemValue12, ZmodemBlocksBuffer[ItemField]);
            ReleaseMem(ItemValue13, ZmodemWindowsBuffer[ItemField]);
            FreeApAbsPcl(Val9);
            DigiLong3View(Temp4.Total, 8);
            exit;
          end;
          ItemValue19 := 6;
          ItemValue20 := 1;
          ItemCount9 := 0;
          ItemCount := 0;
          ItemIndex3 := ZmodNumIndex;
          ItemValue21 := 4;
          ItemValue := 1;
          ItemValue2 := 1;
          ItemCount8 := 0;
          ItemValue6 := 0;
          ItemValue10 := 0;
          ItemIndex8 := ZmodemBlocksBuffer[ItemField];
          fillchar(ItemValue3, 32, 0);
          ItemValue4 := 5;
          ItemValue5 := 0;
          ItemValue22 := 0;
          ItemIndex9 := ZmodNum6Index;
          ItemIndex10 := ZmodNum5Index;
          ItemIndex7 := 1092;
          ItemPtr8 := @ApZmodemAssignFile;
          ItemPtr9 := @ApZmodemWriteBlock;
        end;
        ItemValue11 := 0;
        ItemIndex2 := 0;
        ItemValue9 := 0;
        ItemValue8 := 0;
        ItemIndex := ZmodNum3Index;
        ItemValue7 := ZmodNum4Value;
      end;
    end;
  end;
end;
{ Free ap zmodem. }
procedure FreeApZmodem(var Arg3);
begin
  with PVariant34(pointer(Arg3))^ do
  begin
    ItemFlag2 := FlagIsSet(XferLong6Index, 32768);
    ReleaseMem(ItemValue53, ZmodemBlocksBuffer[ItemField5]);
    ReleaseMem(ItemValue54, ZmodemWindowsBuffer[ItemField5]);
  end;
  FreeApAbsPcl(POctet(pointer(Arg3))^);
  ReleaseMem(Arg3, 103);
end;
{ Set file mgmt options. }
procedure SetFileMgmtOptions(Arg4: pointer; Arg: byte; Arg2: byte; Arg3: byte);
var Val10: byte;
begin
  with PVariant45(Arg4)^ do
  begin
    ItemValue87 := Arg;
    if (Arg2<>0) then
      Val10 := 128
    else
      Val10 := 0;
    ItemValue86 := ((Arg3 and 7) or Val10);
  end;
end;
{ Set the Zmodem transfer state. }
procedure SetApZmodem(Arg2: pointer; Arg3: byte);
begin
  PDataView(Arg2)^.Val3 := Arg3;
end;
{ Set the Zmodem transfer state. }
procedure SetApZmodem2(Arg2: pointer; Arg3: byte);
var Temp5: shortint absolute Arg3;
begin
  with PVariant56(Arg2)^ do
  begin
    with PVariant66(ItemPtr39)^ do
    begin
      if FlagIsSet(ItemIndex49, 32768) then
      begin
        ItemValue101 := Arg3;
        ItemIndex48 := ZmodemBlocksBuffer[Temp5];
      end;
    end;
  end;
end;
{ Update block check. }
procedure UpdateBlockCheck(Arg2: pointer; Arg3: byte);
begin
  with PVariant67(Arg2)^ do
  begin
    with PVariant68(ItemPtr49)^ do
    begin
      if (ItemValue130<>0) then
        ItemCount73 := UpdateCrc32(Arg3, ItemCount73)
      else
        ItemCount73 := word(UpdateCrc(Arg3, ItemIndex50));
    end;
  end;
end;
{ Send block check. }
procedure SendBlockCheck(Arg3: pointer);
var Val10: byte;
begin
  with PVariant2(Arg3)^ do
  begin
    with PVariant3(ItemPtr2)^ do
    begin
      if (ItemValue14<>0) then
      begin
        ItemCount2 := (not ItemCount2);
        for Val10 := 1 to 4 do
          DispatchApZmodem2(Arg3, ItemBuffer[Val10]);
      end
      else
      begin
        UpdateBlockCheck(Arg3, 0);
        UpdateBlockCheck(Arg3, 0);
        DispatchApZmodem2(Arg3, ItemValue16);
        DispatchApZmodem2(Arg3, ItemValue15);
      end;
    end;
  end;
end;
{ Verify block check. }
function VerifyBlockCheck(Arg3: pointer): boolean;
var padL: array[1..2] of byte;
begin
  with PVariant4(Arg3)^ do
  begin
    with PVariant5(ItemPtr3)^ do
    begin
      VerifyBlockCheck := false;
      if (ItemValue17<>0) then
      begin
        if (ItemCount3<>(-558161693)) then exit;
      end
      else
      begin
        UpdateBlockCheck(Arg3, 0);
        UpdateBlockCheck(Arg3, 0);
        if (ItemCount3<>0) then exit;
      end;
      VerifyBlockCheck := true;
    end;
  end;
end;
{ Ap zmodem set status. }
procedure ApZmodemSetStatus2(Arg3: pointer);
var Num7: word;
  Num8: word;
  padL: array[1..4] of byte;
begin
  with PVariant6(YP(Arg3)^)^ do
  begin
    Num8 := OutBuffUsed(YL(YP(Arg3)^)^);
    if (Num8>ItemWord) then
    begin
      Num7 := ((Num8 div ItemWord) * word(ItemIndex6));
      dec(ItemCount4, (Num8 - Num7));
    end;
    FlushOutBuffer(ItemIndex5, ItemIndex4);
    PutString(ItemPtr4, #24#24#24#24#24#24#24#24#8#8#8#8#8#8#8#8#8#8);
    DrainOutBuffer(ItemPtr4, 1);
  end;
  DigiNum3Index := 9902;
end;
{ Call the Zmodem transfer state. }
procedure RunApZmodem(Arg3: pointer);
var padL: array[1..6] of byte;
begin
  with PVariant7(YP(Arg3)^)^ do
  begin
    ApZmodemSetStatus2(Arg3);
    DigiLong3View(ItemCount5, 9902);
  end;
end;
{ Return the Zmodem transfer state. }
function GetApZmodem(Arg3: pointer): boolean;
var padL: array[1..8] of byte;
begin
  if (PDataView(YP(YP(Arg3)^)^)^.Temp2<>0) then
  begin
    RunApZmodem(Arg3);
    GetApZmodem := true;
  end
  else
    GetApZmodem := false;
end;
{ Poll the Zmodem transfer state. }
procedure PollApZmodem(Arg: pointer; var Arg3);
begin
  with PVariant8(Arg)^ do
  begin
    with PVariant9(ItemPtr5)^ do
    begin
      repeat
        if (UILong2View(ItemCount6)<>0) then
          RegFLongView(ItemCount6, Arg3)
        else
          DigiNum3Index := 2922;
      until ((not (byte(Arg3) in [17, 19])) or (DigiNum3Index<>0));
      byte(Arg3) := (byte(Arg3) and 127);
      if (byte(Arg3)=24) then
      begin
        inc(ItemValue18);
        if (ItemValue18>=5) then
          DigiLong3View(ItemCount6, 9902);
        exit;
      end;
    end;
    ItemValue18 := 0;
  end;
end;
{ Start the timeout. }
procedure ApZmodemStartTimer(Arg3: pointer);
var Idx2: integer;
  Temp6: TByteArray8;
  Val11: byte absolute Temp6;
begin
  with PVariant10(Arg3)^ do
  begin
    with PVariant11(ItemPtr6)^ do
    begin
      Idx2 := 1;
      while (ItemBuffer2[Idx2]<>0) do
      begin
        case ItemBuffer2[Idx2] of
          221:
            KeysLong2View(ItemCount7);
          222:
          begin
            NewTimer(Val11, 18);
            repeat
            until TimerExpired(Temp6);
          end;
        else
          UILongView(ItemCount7, ItemBuffer2[Idx2]);
          if (DigiNum3Index<>0) then exit;
        end;
        inc(Idx2);
      end;
    end;
  end;
end;
{ Put char hex. }
procedure PutCharHex(Arg2: pointer; Arg3: byte);
begin
  with PVariant13(YP(Arg2)^)^ do
  begin
    UILongView(ItemCount10, ZmodemHexBuffer[(Arg3 shr 4)]);
    UILongView(ItemCount10, ZmodemHexBuffer[(Arg3 and 15)]);
  end;
end;
{ Process the Zmodem transfer state. }
procedure ProcessApZmodem(Arg2: pointer; Arg3: byte);
var Temp7: TVariantFieldRec66;
  Val12: byte;
  Val9: byte;
  Val13: byte;
begin
  with PVariant14(Arg2)^ do
  begin
    with PVariant15(ItemPtr10)^ do
    begin
      Val13 := ItemValue23;
      ItemValue23 := 0;
      ItemCount12 := 0;
      PutString(ItemPtr11, '**'#24'B');
      PutCharHex(Arg2, Arg3);
      UpdateBlockCheck(Arg2, Arg3);
      for Val12 := 0 to 3 do
      begin
        PutCharHex(Arg2, ItemBuffer3[Val12]);
        UpdateBlockCheck(Arg2, ItemBuffer3[Val12]);
      end;
      UpdateBlockCheck(Arg2, 0);
      UpdateBlockCheck(Arg2, 0);
      Temp7.Idx := ItemIndex11;
      PutCharHex(Arg2, Temp7.Val6);
      PutCharHex(Arg2, Temp7.Val5);
      UILongView(ItemCount11, 13);
      Val9 := 138;
      UILongView(ItemCount11, Val9);
      if ((Arg3<>8) and (Arg3<>3)) then
        UILongView(ItemCount11, 17);
    end;
    ItemValue24 := Arg3;
    ItemValue23 := Val13;
  end;
end;
{ Dispatch the Zmodem transfer state. }
procedure DispatchApZmodem(Arg: pointer; var Arg3);
label Branch;
begin
  with PVariant16(Arg)^ do
  begin
    with PVariant17(ItemPtr12)^ do
    begin
      if (ItemValue25<>0) then goto Branch;
      RegFLongView(ItemCount13, Arg3);
      if (byte(Arg3)<>24) then
      begin
        ItemValue26 := 0;
        exit;
      end
      else
      begin
        inc(ItemValue26);
        if (ItemValue26>5) then
        begin
          DigiLong3View(ItemCount13, 9902);
          exit;
        end;
      end;
Branch:
      if (UILong2View(ItemCount13)<>0) then
      begin
        ItemValue25 := 0;
        RegFLongView(ItemCount13, Arg3);
        if (byte(Arg3)=24) then
        begin
          inc(ItemValue26);
          if (ItemValue26=5) then
            DigiLong3View(ItemCount13, 9902);
        end
        else
        begin
          ItemValue26 := 0;
          case byte(Arg3) of
            104:
              DigiNum3Index := 9925;
            105:
              DigiNum3Index := 9928;
            106:
              DigiNum3Index := 9927;
            107:
              DigiNum3Index := 9926;
            108:
              byte(Arg3) := 127;
            109:
              byte(Arg3) := 255;
          else
            byte(Arg3) := (byte(Arg3) xor 64);
          end;
        end;
        exit;
      end;
    end;
    ItemValue25 := 1;
  end;
end;
{ Call the Zmodem transfer state. }
procedure RunApZmodem2(Arg: pointer; var Arg3);
label Branch2;
  { Locate the text in the string. }
  function ApZmodemFindText: byte;
  var Val14: byte;
    Val15: byte;
    Temp8: char absolute Val15;
  begin
    with PVariant18(Arg)^ do
    begin
      with PVariant19(ItemPtr13)^ do
      begin
        ApZmodemFindText := 0;
        RegFLongView(ItemCount14, Val15);
        if (Val15=24) then
        begin
          inc(ItemValue27);
          if (ItemValue27>=5) then
          begin
            DigiLong3View(ItemCount14, 9902);
            exit;
          end;
        end
        else
          ItemValue27 := 0;
    Val14 := pos(Temp8, ZmodemHexView);
    if (Val14<>0) then
      dec(Val14);
    if (Val14<>0) then
      ApZmodemFindText := Val14
    else
      ApZmodemFindText := 0;
    end;
    end;
  end;
begin
  with PVariant20(Arg)^ do
  begin
    with PVariant21(ItemPtr14)^ do
    begin
      if (ItemValue28<>0) then goto Branch2;
      ZmodNum7Value := (ApZmodemFindText shl 4);
Branch2:
      if (UILong2View(ItemCount15)<>0) then
      begin
        ItemValue28 := 0;
        ZmodNum7Value := (ZmodNum7Value + ApZmodemFindText);
        byte(Arg3) := ZmodNum7Value;
        exit;
      end;
    end;
    ItemValue28 := 1;
  end;
end;
{ Ap zmodem check status. }
function ApZmodemCheckStatus(Arg3: pointer): boolean;
var Val16: byte;
begin
  with PVariant22(Arg3)^ do
  begin
    with PVariant24(ItemPtr15)^ do
    begin
      ApZmodemCheckStatus := false;
      if (UILong2View(ItemCount16)<>0) then
      begin
        RunApZmodem2(Arg3, Val16);
        if (ItemValue31=0) then
        begin
          if (DigiNum3Index=9902) then exit;
          begin
            if (ItemValue32=0) then
              ItemCount17 := 0;
            ItemValue29 := 0;
            UpdateBlockCheck(Arg3, Val16);
            case ItemField2 of
              0:
                ItemValue33 := Val16;
              1..4:
                ItemBuffer4[(ItemField2 - 1)] := Val16;
              5:
              begin
              end;
              6:
              begin
                if (not VerifyBlockCheck(Arg3)) then
                begin
                  DigiLong3View(ItemCount16, 19915);
                  inc(ItemIndex12);
                  ItemValue30 := 0;
                end
                else
                  ApZmodemCheckStatus := true;
              end;
            end;
            inc(ItemValue32);
          end;
        end;
      end;
    end;
  end;
end;
{ Ap zmodem check status. }
function ApZmodemCheckStatus2(Arg2: pointer; Arg3: byte): boolean;
var Val16: byte;
begin
  with PVariant25(Arg2)^ do
  begin
    with PVariant26(ItemPtr16)^ do
    begin
      ApZmodemCheckStatus2 := false;
      if (UILong2View(ItemCount18)<>0) then
      begin
        DispatchApZmodem(Arg2, Val16);
        if (ItemValue37=0) then
        begin
          if (DigiNum3Index=9902) then exit;
          begin
            if (ItemValue38=0) then
            begin
              ItemValue35 := Arg3;
              if (ItemValue35<>0) then
                ItemCount19 := (-1)
              else
                ItemCount19 := 0;
            end;
            UpdateBlockCheck(Arg2, Val16);
            case ItemField3 of
              0:
                ItemValue39 := Val16;
              1..4:
                ItemBuffer5[(ItemField3 - 1)] := Val16;
              6:
              begin
                if (ItemValue35=0) then
                begin
                  if (not VerifyBlockCheck(Arg2)) then
                  begin
                    DigiLong3View(ItemCount18, 19915);
                    inc(ItemIndex13);
                    ItemValue36 := 0;
                  end
                  else
                    ApZmodemCheckStatus2 := true;
                end;
              end;
              8:
              begin
                if (not VerifyBlockCheck(Arg2)) then
                begin
                  DigiLong3View(ItemCount18, 19915);
                  inc(ItemIndex13);
                  ItemValue36 := 0;
                end
                else
                  ApZmodemCheckStatus2 := true;
              end;
            end;
            inc(ItemValue38);
          end;
        end;
      end;
    end;
  end;
end;
{ Ap zmodem set status. }
procedure ApZmodemSetStatus3(Arg3: pointer);
var Val10: byte;
begin
  with PVariant27(Arg3)^ do
  begin
    with PVariant28(ItemPtr17)^ do
    begin
      DigiNum3Index := 9938;
      while (UILong2View(ItemCount22)<>0) do
      begin
        case ItemValue41 of
          0, 1, 2:
          begin
            PollApZmodem(Arg3, Val10);
            if (DigiNum3Index=9902) then exit;
          end;
        end;
        DigiNum3Index := 9938;
        case ItemValue41 of
          0:
          begin
            if (Val10=42) then
              ItemValue41 := 1;
          end;
          1:
          begin
            case Val10 of
              42:
              begin
              end;
              24:
                ItemValue41 := 2;
            else
              ItemValue41 := 0;
            end;
          end;
          2:
          begin
            case Val10 of
              65:
              begin
                ItemValue41 := 3;
                ItemValue45 := 0;
                ItemValue43 := 0;
                if ApZmodemCheckStatus2(Arg3, 0) then
                  ItemValue41 := 6;
              end;
              67:
              begin
                ItemValue41 := 4;
                ItemValue45 := 0;
                ItemValue43 := 0;
                if ApZmodemCheckStatus2(Arg3, 1) then
                  ItemValue41 := 6;
              end;
              66:
              begin
                ItemValue41 := 5;
                ItemValue44 := 0;
                ItemValue42 := 0;
                if ApZmodemCheckStatus(Arg3) then
                  ItemValue41 := 6;
              end;
            else
              ItemValue41 := 0;
            end;
          end;
          3:
          begin
            if ApZmodemCheckStatus2(Arg3, 0) then
              ItemValue41 := 6;
          end;
          4:
          begin
            if ApZmodemCheckStatus2(Arg3, 1) then
              ItemValue41 := 6;
          end;
          5:
          begin
            if ApZmodemCheckStatus(Arg3) then
              ItemValue41 := 6;
          end;
        end;
        if (ItemValue41=6) then
        begin
          DigiNum3Index := 9937;
          case ItemValue40 of
            9, 3, 10, 11:
              ItemCount20 := ItemCount21;
          end;
          ItemValue40 := ItemValue46;
          exit;
        end;
        if (not ((DigiNum3Index=0) or (DigiNum3Index=9938))) then exit;
      end;
    end;
  end;
end;
{ Return the Zmodem transfer state. }
function GetApZmodem2(Arg8: pointer; var Arg9; var Arg; var Arg3): boolean;
var Val16: byte;
begin
  with PVariant29(Arg8)^ do
  begin
    with PVariant30(ItemPtr18)^ do
    begin
      GetApZmodem2 := false;
      while (UILong2View(ItemCount23)<>0) do
      begin
        if ((ItemIndex14=0) and (ItemValue49=0)) then
        begin
          if (ItemValue47<>0) then
            ItemCount24 := (-1)
          else
            ItemCount24 := 0;
        end;
        DispatchApZmodem(Arg8, Val16);
        if (ItemValue48<>0) then exit;
        if (DigiNum3Index=9902) then exit;
        UpdateBlockCheck(Arg8, Val16);
        case ItemValue49 of
          0:
          begin
            case DigiNum3Index of
              0:
              begin
                inc(ItemIndex14);
                if (ItemWord3>ItemWord4) then
                begin
                  DigiLong3View(ItemCount23, 19907);
                  inc(ItemIndex16);
                  inc(ItemIndex15);
                  GetApZmodem2 := true;
                  exit;
                end;
                TDataView(Arg9).Buf2[ItemIndex14] := Val16;
              end;
              9925, 9928, 9927, 9926:
              begin
                ItemValue49 := 1;
                ZmodFlagValue := 0;
                ZmodemStateIndex := DigiNum3Index;
              end;
              9902:
                exit;
            end;
          end;
          1:
          begin
            inc(ZmodFlagValue);
            if (((ItemValue47<>0) and (ZmodFlagValue=4)) or ((ItemValue47=0) and (ZmodFlagValue=2))) then
            begin
              if (not VerifyBlockCheck(Arg8)) then
              begin
                inc(ItemIndex15);
                inc(ItemIndex16);
                DigiLong3View(ItemCount23, 19915);
              end
              else
                DigiNum3Index := ZmodemStateIndex;
              GetApZmodem2 := true;
              exit;
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Convert the text to a number. }
procedure ApZmodemParseNumber(Arg3: pointer);
var Idx2: integer;
  Num7: word absolute Idx2;
  Temp9: string;
  Val17: byte absolute Temp9;
  Idx3: integer;
  Val18: byte absolute Idx3;
  Idx4: integer;
  Temp10: TStr67;
  Temp11: TStr8;
  Temp12: string absolute Temp11;
  Temp13: TStr4;
  Temp14: string absolute Temp13;
  Buf5: array[0..32759] of byte absolute Temp9;
begin
  with PVariant31(Arg3)^ do
  begin
    with PVariant32(ItemPtr19)^ do
    begin
      Idx2 := 1;
      while ((PDataView(ItemPtr20)^.Buf2[Idx2]<>0) and (Num7<255)) do
      begin
        Buf5[Idx2] := PDataView(ItemPtr20)^.Buf2[Idx2];
        inc(Idx2);
      end;
      Val17 := (Idx2 - 1);
      for Idx3 := 1 to Val17 do
      begin
        if (Buf5[Idx3]=47) then
          Buf5[Idx3] := 92;
        Buf5[Idx3] := CountryUpper(Buf5[Idx3]);
      end;
      ItemField4 := Temp9;
      if (not FlagIsSet(ItemIndex17, 2)) then
      begin
        fsplit(ItemText, Temp10, Temp11, Temp13);
        ItemField4 := GetStrCase(ItemText2)+Temp12+Temp14;
      end;
      Idx3 := 1;
      inc(Idx2);
      while ((PDataView(ItemPtr20)^.Buf2[Idx2]<>0) and ((PDataView(ItemPtr20)^.Buf2[Idx2]<>32) and (Idx3<=255))) do
      begin
        Buf5[Idx3] := PDataView(ItemPtr20)^.Buf2[Idx2];
        inc(Idx3);
        inc(Idx2);
      end;
      dec(Idx3);
      Val17 := Val18;
      if (Val17=0) then
        ItemCount25 := 0
      else
      begin
        val(Temp9, ItemCount25, Idx4);
        if (Idx4<>0) then
          ItemCount25 := 0;
      end;
      ItemCount27 := ItemCount25;
      ItemCount28 := 0;
      Idx3 := 1;
      inc(Idx2);
      while ((PDataView(ItemPtr20)^.Buf2[Idx2]<>0) and ((PDataView(ItemPtr20)^.Buf2[Idx2]<>32) and (Idx3<=255))) do
      begin
        Buf5[Idx3] := PDataView(ItemPtr20)^.Buf2[Idx2];
        inc(Idx3);
        inc(Idx2);
      end;
      dec(Idx3);
      Val17 := Val18;
      Temp9 := TrimZeros(Temp9);
      if (Val17=0) then
        ItemCount26 := CurrentTimeStamp
      else
        ItemCount26 := OctalStr2Long(Temp9);
    end;
  end;
end;
{ Check the file operation. }
procedure ApZmodemAssignFile(Arg3: pointer);
label Branch3;
var Idx2: integer;
  Temp15: boolean;
  Val12: byte absolute Temp15;
  Total3: longint;
  Buf6: array[1..8] of byte;
  Total4: longint absolute Buf6;
  Val19: byte;
  Temp16: boolean;
  Val20: byte absolute Temp16;
  Total5: longint;
  Total6: longint;
begin
  with PVariant33(Arg3)^ do
  begin
    with PVariant35(ItemPtr21)^ do
    begin
      DigiNum3Index := 0;
      if (not TryGetMem(ItemValue55, 8192)) then
      begin
        DigiLong3View(ItemCount29, 8);
        SetApAbsPcl4(Arg3, 0, 0);
      end
      else
      begin
        Temp16 := ((ItemValue51 and 128)=128);
        Val19 := (ItemValue51 and 7);
        if (ItemValue52<>0) then
          ItemValue50 := (ItemValue50 or 3);
        assign(ItemField6, ItemText3);
        reset(ItemField6, 1);
        Idx2 := ioresult;
        if ((Idx2<>0) and (Idx2<>2)) then
          DigiLong3View(ItemCount29, (Idx2 + 0))
        else
        begin
          Temp15 := (Idx2=0);
          if (Val12<>0) then
          begin
            Total3 := filesize(ItemField6);
            getftime(ItemField6, Total4);
            Total4 := ApAbsPclUnpackDate(Total4);
          end;
          close(ItemField6);
          if (ioresult=0) then;
          if ((Val12<>0) and ((ItemCount30>Total3) and ((ItemValue50 and 3)=3))) then
          begin
            Total5 := Total3;
            Total6 := Total3;
            ItemCount32 := Total3;
          end
          else
          begin
            ItemCount32 := 0;
            if ((Val20<>0) and (Val12=0)) then
            begin
              DigiNum3Index := 9932;
              goto Branch3;
            end;
            Total5 := 0;
            Total6 := 0;
            case Val19 of
              1:
              begin
                if ((Val12<>0) and ((ItemCount31<=Total4) and (ItemCount30<=Total3))) then
                begin
                  DigiNum3Index := 9933;
                  goto Branch3;
                end;
              end;
              3:
              begin
                if (Val12<>0) then
                  Total5 := Total3;
              end;
              4:
              begin
              end;
              6:
              begin
                if ((Val12<>0) and ((ItemCount31=Total4) and (ItemCount30=Total3))) then
                begin
                  DigiNum3Index := 9933;
                  goto Branch3;
                end;
              end;
              7:
              begin
                if (Val12<>0) then
                begin
                  DigiNum3Index := 9933;
                  goto Branch3;
                end;
              end;
              2, 5:
              begin
                if ((Val12<>0) and (ItemCount31<=Total4)) then
                begin
                  DigiNum3Index := 9933;
                  goto Branch3;
                end;
              end;
            end;
          end;
          assign(ItemField6, ItemText3);
          if (Total5=0) then
            rewrite(ItemField6, 1)
          else
          begin
            reset(ItemField6, 1);
            seek(ItemField6, Total5);
          end;
          Idx2 := ioresult;
          if (Idx2<>0) then
            DigiLong3View(ItemCount29, (Idx2 + 0))
          else
          begin
            ItemCount36 := Total6;
            ItemCount33 := Total6;
            ItemCount35 := Total6;
            ItemCount34 := (ItemCount33 + 8192);
            ItemValue56 := 1;
            exit;
          end;
        end;
Branch3:
        close(ItemField6);
        if (ioresult<>0) then;
        ReleaseMem(ItemValue55, 8192);
      end;
    end;
  end;
end;
{ Write the buffered data. }
procedure ApZmodemWriteBlock(var Arg3);
var Idx2: integer;
  Num8: word;
  Idx5: integer absolute Num8;
  Idx6: integer;
  Total7: longint;
  padL: array[1..4] of byte;
begin
  with PVariant36(pointer(Arg3))^ do
  begin
    if (ItemValue58<>0) then
    begin
      Idx2 := (ItemCount39 - ItemCount38);
      blockwrite(ItemField7, POctet(ItemPtr22)^, Idx2, Num8);
      Idx6 := ioresult;
      if ((Idx6<>0) or (Idx2<>Idx5)) then
        DigiLong3View(ItemCount37, (Idx6 + 0));
      if (XferFlag2Value=0) then
      begin
        Total7 := ApAbsPclPackDate(ItemIndex19, ItemIndex18);
        setftime(ItemField7, Total7);
      end;
      close(ItemField7);
      if (ioresult<>0) then;
      ReleaseMem(ItemValue57, 8192);
      ItemValue58 := 0;
    end;
  end;
end;
{ Ap zmodem set status. }
procedure ApZmodemSetStatus4(Arg3: pointer);
var Buf7: array[1..3] of byte;
  Val12: byte absolute Buf7;
  Total8: longint absolute Arg3;
begin
  with PVariant37(Arg3)^ do
  begin
    with PVariant38(ItemPtr23)^ do
    begin
      Val12 := ItemField9(Total8, POctet(ItemPtr24)^, ItemIndex21);
      if (Val12<>0) then
      begin
        ItemIndex20 := DigiNum3Index;
        ApZmodemSetStatus2(Arg3);
        DigiNum3Index := ItemIndex20;
      end
      else
      begin
        inc(ItemCount43, ItemWord5);
        dec(ItemCount40, ItemWord5);
        inc(ItemCount41, ItemWord5);
        ItemCount42 := ElapsedTime(ItemField8);
      end;
    end;
  end;
end;
{ Start the timeout. }
procedure ApZmodemSetStatus5(Arg3: pointer);
begin
  with PVariant39(Arg3)^ do
  begin
    with PVariant40(ItemPtr25)^ do
    begin
      PDataView(ItemPtr26)^.Val4 := 1;
      ItemValue62 := 0;
      ResetStatus(Arg3);
      ShowFirstStatus(Arg3);
      NewTimer(ItemValue63, ItemWord6);
      FlushInBuffer(ItemIndex24, ItemIndex23);
    end;
    ItemValue61 := 1;
    ItemValue59 := 17;
    ItemValue60 := 0;
    ItemIndex22 := 0;
  end;
  DigiNum3Index := 0;
end;
{ Check for timeout. }
function ApZmodemSetStatusFile(Arg3: pointer): byte;
label Branch4;
var Buf7: array[1..2] of byte;
  Val12: byte absolute Buf7;
  Val9: byte;
  Val13: byte;
  Total8: longint absolute Arg3;
begin
  with PVariant41(Arg3)^ do
  begin
    with PVariant42(ItemPtr27)^ do
    begin
      DigiNum3Index := ItemIndex25;
      if ((ItemIndex25<>9902) and GetApZmodem(Arg3)) then
      begin
        DigiNum3Index := 9902;
        ItemValue70 := 32;
      end;
      if ((ItemValue83<>0) or TimerExpired(ItemField14)) then
      begin
        SetApAbsPcl4(Arg3, 0, 0);
        NewTimer(ItemValue82, ItemWord12);
        ItemValue83 := 0;
      end;
      case ItemValue70 of
        19, 25, 28:
        begin
          if (UILong2View(ItemCount46)<>0) then
          begin
            ApZmodemSetStatus3(Arg3);
            if (DigiNum3Index=9902) then
              ItemValue70 := 32;
          end
          else
          begin
            if TimerExpired(ItemField10) then
              DigiNum3Index := 2923
            else
              DigiNum3Index := 9938;
          end;
        end;
      end;
      case ItemValue70 of
        17:
        begin
          if (XferFlag5Value<>0) then
            writeln('Request file');
          ItemValue75 := 0;
          ItemCount45 := 0;
          ItemValue80 := 39;
          NewTimer(ItemValue72, ZmodFlag4Value);                        { Start the timeout. }
          ItemValue70 := 18;
        end;
        18:
        begin
          if TimerExpired(ItemField10) then
          begin
            ProcessApZmodem(Arg3, ItemValue73);
            ItemValue70 := 19;
            ItemValue71 := 0;
            NewTimer(ItemValue72, ItemWord8);
          end;
        end;
        22:
        begin
          if (UILong2View(ItemCount46)<>0) then
          begin
            if GetApZmodem2(Arg3, POctet(ItemPtr28)^, Val12, Val9) then
            begin
              if (DigiNum3Index=9915) then
                ItemValue70 := 17
              else
                ItemValue70 := 21;
            end
            else
            begin
              if (DigiNum3Index=9902) then
                ItemValue70 := 32;
            end;
          end
          else
          begin
            if TimerExpired(ItemField10) then
            begin
              inc(ItemIndex29);
              if (ItemWord11<ItemWord9) then
              begin
                ProcessApZmodem(Arg3, 6);
                NewTimer(ItemValue72, ItemWord8);                       { Start the timeout. }
                ItemValue70 := 19;
                ItemValue71 := 0;
              end
              else
                ItemValue70 := 34;
            end;
          end;
        end;
        21:
        begin
          move(POctet(ItemPtr28)^, ItemValue64, 32);
          ProcessApZmodem(Arg3, 3);
          ItemValue70 := 19;
          NewTimer(ItemValue72, ItemWord8);
        end;
        19:
        begin
          case DigiNum3Index of
            9937:
            begin
              if (XferFlag5Value<>0) then
                writeln('Wait file ');
              case ItemValue79 of
                0:
                  ItemValue70 := 17;
                4:
                begin
                  ItemValue65 := ItemValue78;
                  ItemValue67 := ItemValue76;
                  if (ItemValue68=0) then
                    ItemValue66 := ItemValue77;
                  if (ItemValue66=0) then
                    ItemValue66 := 7;
                  ItemValue70 := 20;
                  ItemIndex29 := 0;
                  ItemIndex26 := 0;
                  ItemValue74 := 0;
                  NewTimer(ItemValue72, ItemWord8);                     { Start the timeout. }
                end;
                2:
                begin
                  ItemIndex29 := 0;
                  ItemIndex26 := 0;
                  ItemValue74 := 0;
                  NewTimer(ItemValue72, ItemWord8);
                  ItemValue70 := 22;
                end;
                17:
                begin
                  ItemCount45 := diskfree(0);
                  ProcessApZmodem(Arg3, 3);
                end;
                18:
                  ProcessApZmodem(Arg3, 6);
                15, 8:
                begin
                  ItemValue70 := 30;
                  ItemIndex29 := 0;
                end;
              end;
              NewTimer(ItemValue72, ItemWord8);
            end;
            9938:
            begin
            end;
            9915, 2923:
            begin
              inc(ItemIndex29);
              if (ItemWord11<ItemWord9) then
                ItemValue70 := 17
              else
              begin
                DigiLong3View(ItemCount46, 19934);
                ItemValue70 := 34;
              end;
            end;
          end;
        end;
        20:
        begin
          if (UILong2View(ItemCount46)<>0) then
          begin
            if GetApZmodem2(Arg3, POctet(ItemPtr28)^, Val12, Val9) then
            begin
              if (DigiNum3Index=9915) then
                ItemValue70 := 17
              else
                ItemValue70 := 24;
            end
            else
            begin
              if (DigiNum3Index=9902) then
                ItemValue70 := 32;
            end;
          end
          else
          begin
            if TimerExpired(ItemField10) then
            begin
              inc(ItemIndex29);
              if (ItemWord11<ItemWord9) then
              begin
                ProcessApZmodem(Arg3, 6);
                NewTimer(ItemValue72, ItemWord8);                       { Start the timeout. }
              end
              else
                ItemValue70 := 34;
            end;
          end;
        end;
        24:
        begin
          if (XferFlag5Value<>0) then
            writeln('Start file');
          ApZmodemParseNumber(Arg3);
          ItemField11(Total8, 0);
          if (ItemField12(Total8)=0) then
          begin
            ItemValue73 := 5;
            ItemField11(Total8, 3);
            ItemValue70 := 17;
            DigiNum3Index := 9933;
            ItemValue83 := 1;
            goto Branch4;
          end;
          ItemField15(Total8);
          case (DigiNum3Word mod 10000) of
            0:
            begin
            end;
            9933, 9932:
            begin
              ItemValue73 := 5;
              ItemField11(Total8, 3);
              ItemValue70 := 17;
              ItemValue83 := 1;
              goto Branch4;
            end;
          else
            ItemIndex25 := DigiNum3Index;
            ApZmodemSetStatus2(Arg3);
            DigiNum3Index := ItemIndex25;
            ItemValue70 := 32;
            goto Branch4;
          end;
          ItemValue70 := 23;
          ItemValue83 := 1;
          ZmodFlag3Value := 1;
        end;
        23:
        begin
          if (XferFlag5Value<>0) then
            writeln('Synchronize');
          FlushInBuffer(ItemIndex28, ItemIndex27);
          NewTimer(ItemValue72, ItemWord8);                             { Start the timeout. }
          ItemCount45 := ItemCount51;
          ProcessApZmodem(Arg3, 9);
          ItemCount48 := (ItemCount47 - ItemCount51);
          ItemCount49 := ItemCount51;
          if (ZmodFlag3Value<>0) then
          begin
            ZmodFlag3Value := 0;
            NewTimer(ItemValue81, 1);
          end;
          ItemValue70 := 25;
          ItemValue71 := 0;
        end;
        25:
        begin
          case DigiNum3Index of
            9937:
            begin
              case ItemValue79 of
                10:
                begin
                  if (ItemCount51<>ItemCount44) then
                  begin
                    inc(ItemIndex29);
                    inc(ItemIndex30);
                    if (ItemWord11>50) then
                    begin
                      ApZmodemSetStatus2(Arg3);
                      DigiLong3View(ItemCount46, 9920);
                      ItemValue70 := 32;
                      goto Branch4;
                    end;
                    ApZmodemStartTimer(Arg3);
                    ItemValue70 := 23;
                  end
                  else
                  begin
                    ItemIndex29 := 0;
                    ItemValue70 := 26;
                    ItemIndex26 := 0;
                    ItemValue74 := 0;
                    NewTimer(ItemValue72, ItemWord8);                   { Start the timeout. }
                  end;
                end;
                6:
                begin
                  ItemCount50 := ElapsedTime(ItemField13);
                  inc(ItemIndex30);
                  inc(ItemIndex29);
                  if (ItemWord11>50) then
                  begin
                    ApZmodemSetStatus2(Arg3);
                    DigiLong3View(ItemCount46, 9920);
                    ItemValue70 := 32;
                  end
                  else
                    ItemValue70 := 23;
                end;
                4:
                  ItemValue70 := 20;
                11:
                begin
                  PDataView(ItemPtr27)^.Val2 := 1;
                  ItemCount50 := ElapsedTime(ItemField13);
                  DigiNum3Index := 9908;
                  ItemValue70 := 29;
                end;
              else
                inc(ItemIndex30);
                inc(ItemIndex29);
                if (ItemWord11>50) then
                begin
                  ApZmodemSetStatus2(Arg3);
                  DigiLong3View(ItemCount46, 9920);
                  ItemValue70 := 32;
                  goto Branch4;
                end;
                ApZmodemStartTimer(Arg3);
                ItemValue70 := 23;
              end;
            end;
            9938:
            begin
            end;
            9915, 2923:
            begin
              if (XferFlag5Value<>0) then
                writeln('Request file');
              inc(ItemIndex29);
              inc(ItemIndex30);
              if (ItemWord11>ItemWord9) then
              begin
                DigiLong3View(ItemCount46, 9934);
                ItemValue70 := 32;
              end
              else
                ItemValue70 := 23;
            end;
          end;
        end;
        26:
        begin
          if (UILong2View(ItemCount46)<>0) then
          begin
            NewTimer(ItemValue72, ItemWord8);                           { Start the timeout. }
            if (XferFlag4Value<>0) then
            begin
              if (XferFlag5Value<>0) then
                writeln('Skip file');
              ItemField11(Total8, 3);
              ProcessApZmodem(Arg3, 5);
              ItemField16(Total8);
              XferFlag4Value := 0;
              ItemValue70 := 17;
              FlushInBuffer(ItemIndex28, ItemIndex27);
            end
            else
            begin
              if GetApZmodem2(Arg3, POctet(ItemPtr28)^, Val12, Val9) then
              begin
                if (XferFlag5Value<>0) then
                  writeln('Received block');
                ItemIndex25 := DigiNum3Index;
                case DigiNum3Index of
                  9902:
                    ItemValue70 := 32;
                  9926:
                  begin
                    ApZmodemSetStatus4(Arg3);
                    if (DigiNum3Index=0) then
                    begin
                      ItemCount45 := ItemCount51;
                      ProcessApZmodem(Arg3, 3);
                      ItemValue70 := 25;
                      ItemValue71 := 0;
                    end
                    else
                      ItemValue70 := 32;
                  end;
                  9927:
                  begin
                    ApZmodemSetStatus4(Arg3);
                    if (DigiNum3Index=0) then
                    begin
                      ItemCount45 := ItemCount51;
                      ProcessApZmodem(Arg3, 3);
                    end
                    else
                      ItemValue70 := 32;
                  end;
                  9928:
                  begin
                    ApZmodemSetStatus4(Arg3);
                    if (DigiNum3Index<>0) then
                      ItemValue70 := 32;
                  end;
                  9925:
                  begin
                    ApZmodemSetStatus4(Arg3);
                    if (DigiNum3Index=0) then
                    begin
                      ItemValue70 := 28;
                      ItemValue71 := 0;
                      ItemIndex29 := 0;
                    end
                    else
                      ItemValue70 := 32;
                  end;
                else
                  if (ItemWord11<50) then
                  begin
                    ApZmodemStartTimer(Arg3);
                    ItemValue70 := 23;
                  end
                  else
                  begin
                    DigiLong3View(ItemCount46, 9929);
                    ItemValue70 := 32;
                  end;
                end;
                if (DigiNum3Index<>0) then
                  DigiNum3Index := ItemIndex25;
                ItemValue83 := 1;
                ItemIndex26 := 0;
                ItemValue74 := 0;
              end
              else
              begin
                if (DigiNum3Index=9902) then
                  ItemValue70 := 32;
              end;
            end;
          end
          else
          begin
            if TimerExpired(ItemField10) then
            begin
              inc(ItemIndex29);
              if (ItemWord11<50) then
              begin
                ApZmodemStartTimer(Arg3);
                inc(ItemIndex30);
                inc(ItemIndex29);
                ItemValue70 := 23;
              end
              else
                ItemValue70 := 32;
            end;
          end;
        end;
        28:
        begin
          case DigiNum3Index of
            9937:
            begin
              case ItemValue79 of
                11:
                begin
                  PDataView(ItemPtr27)^.Val2 := 1;
                  ItemCount50 := ElapsedTime(ItemField13);
                  DigiNum3Index := 9908;
                  SetApAbsPcl4(Arg3, 0, 0);
                  ItemIndex25 := DigiNum3Index;
                  ItemField16(Total8);
                  DigiNum3Index := ItemIndex25;
                  if (DigiNum3Index=9908) then
                    ItemField11(Total8, 1)
                  else
                    ItemField11(Total8, 2);
                  ItemValue70 := 17;
                end;
              else
                inc(ItemIndex30);
                inc(ItemIndex29);
                if (ItemWord11>50) then
                begin
                  ApZmodemSetStatus2(Arg3);
                  DigiLong3View(ItemCount46, 9920);
                  ItemValue70 := 32;
                  goto Branch4;
                end;
                ApZmodemStartTimer(Arg3);
                ItemValue70 := 23;
              end;
            end;
            9938:
            begin
            end;
            9915, 2923:
            begin
              inc(ItemIndex29);
              inc(ItemIndex30);
              if (ItemWord11>ItemWord9) then
              begin
                DigiLong3View(ItemCount46, 9934);
                ItemValue70 := 32;
              end
              else
                ItemValue70 := 23;
            end;
          end;
        end;
        29:
        begin
          if (ItemCount51=ItemCount44) then
          begin
            if (XferFlag5Value<>0) then
              writeln('End of file');
            ItemField16(Total8);
            DigiNum3Index := ItemIndex25;
            if (DigiNum3Index=9908) then
              ItemField11(Total8, 1)
            else
              ItemField11(Total8, 2);
            ItemValue70 := 17;
          end
          else
            ItemValue70 := 23;
        end;
        30:
        begin
          ItemCount45 := ItemCount51;
          ProcessApZmodem(Arg3, 8);
          ItemValue70 := 31;
          NewTimer(ItemValue72, ItemWord7);                             { Start the timeout. }
          ZmodFlag2Value := 0;
        end;
        31:
        begin
          if (UILong2View(ItemCount46)<>0) then
          begin
            RegFLongView(ItemCount46, Val13);
            if (Val13=79) then
            begin
              inc(ZmodFlag2Value);
              if (ZmodFlag2Value=2) then
                ItemValue70 := 34;
            end;
          end
          else
          begin
            if TimerExpired(ItemField10) then
            begin
              inc(ItemIndex29);
              if (ItemValue69>ItemWord11) then
                ItemValue70 := 30
              else
                ItemValue70 := 34;
            end;
          end;
        end;
        32:
        begin
          if (XferFlag5Value<>0) then
            writeln('Receive error');
          if (ItemValue84<>0) then
          begin
            ItemIndex25 := DigiNum3Index;
            ItemField16(Total8);
            DigiNum3Index := ItemIndex25;
            ItemField11(Total8, 2);
          end;
          ItemValue70 := 34;
          if (OutBuffUsed(ItemCount46)>0) then
          begin
            NewTimer(ItemValue72, ItemWord10);                          { Start the timeout. }
            ItemValue70 := 33;
          end
          else
            ItemValue70 := 34;
        end;
        33:
        begin
          if ((OutBuffUsed(ItemCount46)=0) or TimerExpired(ItemField10)) then
            ItemValue70 := 34;
        end;
        34:
        begin
          ShowLastStatus(Arg3);
          FlushInBuffer(ItemIndex28, ItemIndex27);
          PDataView(ItemPtr29)^.Val4 := 0;
          ItemValue70 := 35;
        end;
      end;
    end;
Branch4:
    case ItemValue70 of
      17, 21, 22, 23, 24, 27, 29, 30, 31, 32, 34:
        ApZmodemSetStatusFile := 0;
      18, 33, 19, 20, 25, 26, 28:
        ApZmodemSetStatusFile := 1;
      35:
        ApZmodemSetStatusFile := 2;
    end;
    if ((DigiNum3Index=9937) or (DigiNum3Index=9938)) then
      DigiNum3Index := 0;
    if (ItemValue71=6) then
      ItemValue71 := 0;
    ItemIndex25 := DigiNum3Index;
  end;
end;
{ Ap zmodem check status. }
procedure ApZmodemCheckStatus3(Arg3: pointer);
var Val10: byte;
  Total8: longint absolute Arg3;
  padL: array[1..4] of byte;
begin
  with PVariant43(YP(Arg3)^)^ do
  begin
    ApZmodemSetStatus5(Arg3);
    if (DigiNum3Index<>0) then exit;
    repeat
      Val10 := ApZmodemSetStatusFile(Arg3);
      if (Val10=1) then
        ItemField17(Total8);
    until (Val10=2);
  end;
end;
{ Dispatch the Zmodem transfer state. }
procedure DispatchApZmodem2(Arg2: pointer; Arg3: byte);
var Val10: byte;
  Val16: byte;
begin
  with PVariant44(Arg2)^ do
  begin
    with PVariant46(ItemPtr30)^ do
    begin
      if ((Arg3 and 17)=0) then
        ItemValue85 := Arg3
      else
      begin
        Val10 := (Arg3 and 127);
        Val16 := (ItemValue85 and 127);
        case Arg3 of
          17, 19, 16, 145, 147, 144, 24:
          begin
            UILongView(ItemCount52, 24);
            ItemValue85 := (Arg3 xor 64);
          end;
        else
          if ((Val10=13) and (Val16=64)) then
          begin
            UILongView(ItemCount52, 24);
            ItemValue85 := (Arg3 xor 64);
          end
          else
            ItemValue85 := Arg3;
        end;
      end;
      UILongView(ItemCount52, ItemValue85);
    end;
  end;
end;
{ Process the Zmodem transfer state. }
procedure ProcessApZmodem2(Arg2: pointer; Arg3: byte);
var Idx2: integer;
begin
  with PVariant47(Arg2)^ do
  begin
    with PVariant48(ItemPtr31)^ do
    begin
      ItemValue88 := ItemValue89;
      UILongView(ItemCount53, 42);
      UILongView(ItemCount53, 24);
      if (ItemValue88<>0) then
      begin
        UILongView(ItemCount53, 67);
        ItemCount54 := (-1);
      end
      else
      begin
        UILongView(ItemCount53, 65);
        ItemCount54 := 0;
      end;
    end;
    DispatchApZmodem2(Arg2, Arg3);
    UpdateBlockCheck(Arg2, Arg3);
    for Idx2 := 0 to 3 do
    begin
      DispatchApZmodem2(Arg2, ItemBuffer6[Idx2]);
      UpdateBlockCheck(Arg2, ItemBuffer6[Idx2]);
    end;
    SendBlockCheck(Arg2);
    ItemValue90 := Arg3;
  end;
end;
{ Return the Zmodem transfer state. }
function GetApZmodem3(Arg2: pointer; Arg3: byte): TStr2;
var Val10: byte;
  Val16: byte;
begin
  with PVariant49(Arg2)^ do
  begin
    with PVariant50(ItemPtr32)^ do
    begin
      if ((Arg3 and 17)=0) then
        ItemValue91 := Arg3
      else
      begin
        Val10 := (Arg3 and 127);
        Val16 := (ItemValue91 and 127);
        case Arg3 of
          17, 19, 16, 145, 147, 144, 24:
          begin
            ItemValue91 := (Arg3 xor 64);
            GetApZmodem3 := #24+ItemCh;
            exit;
          end;
        else
          if ((Val10=13) and (Val16=64)) then
          begin
            ItemValue91 := (Arg3 xor 64);
            GetApZmodem3 := #24+ItemCh;
            exit;
          end
          else
            ItemValue91 := Arg3;
        end;
      end;
      GetApZmodem3 := ItemCh;
    end;
  end;
end;
{ Copy the data to the destination. }
procedure ApZmodemCopyData(Arg4: pointer; var Arg2; Arg3: integer);
var Idx2: integer;
  Num7: word absolute Idx2;
  Temp17: TVariantFieldRec68;
  Num9: word absolute Arg3;
begin
  with PVariant51(Arg4)^ do
  begin
    with PVariant52(ItemPtr33)^ do
    begin
      if (ItemValue94<>0) then
      begin
        ItemValue93 := 1;
        ItemCount55 := (-1);
      end
      else
      begin
        ItemValue93 := 0;
        ItemCount55 := 0;
      end;
      if (Num9>0) then
      begin
        ItemIndex31 := 1;
        Idx2 := 1;
        repeat
          Temp17.Temp3 := GetApZmodem3(Arg4, TDataView(Arg2).Buf2[Idx2]);
          UpdateBlockCheck(Arg4, TDataView(Arg2).Buf2[Idx2]);
          move(Temp17.Val8, PDataView(ItemPtr34)^.Buf2[ItemIndex31], Temp17.Val7);
          inc(Idx2);
          inc(ItemIndex31, Temp17.Val7);
        until (Num7>Num9);
        dec(ItemIndex31);
        exit;
      end;
    end;
    ItemIndex31 := 0;
  end;
end;
{ Set the Zmodem transfer state. }
procedure SetApZmodem3(Arg3: pointer);
var Buf8: array[1..2] of byte;
  Val16: byte absolute Buf8;
begin
  with PVariant53(Arg3)^ do
  begin
    with PVariant54(ItemPtr35)^ do
    begin
      if (ItemIndex32<>0) then
        ApComCopyData(ItemPtr37, POctet(ItemPtr36)^, ItemIndex32, Val16);
      UpdateBlockCheck(Arg3, ItemValue95);
      UILongView(ItemCount56, 24);
      UILongView(ItemCount56, ItemValue95);
      SendBlockCheck(Arg3);
      if (ItemValue95=107) then
        UILongView(ItemCount56, 17);
      inc(ItemCount59, ItemWord13);
      inc(ItemCount58, ItemWord13);
      dec(ItemCount57, ItemWord13);
      ItemValue96 := 1;
    end;
  end;
end;
{ Set the Zmodem transfer state. }
procedure SetApZmodem4(Arg3: pointer);
begin
  with PVariant55(Arg3)^ do
  begin
    with PVariant57(ItemPtr38)^ do
    begin
      ItemIndex33 := (ItemValue98 + (ItemValue99 shl 8));
      ItemFlag3 := ((ItemValue100 and 32)=32);
      if (ItemValue97<>0) then
        ItemValue102 := 4
      else
        ItemValue102 := 3;
    end;
  end;
end;
{ Copy the data to the destination. }
procedure ApZmodemCopyData2(Arg3: pointer);
var Num7: word;
  Idx2: integer absolute Num7;
  Temp18: TStr67;
  Temp19: TStr8;
  Temp20: string absolute Temp19;
  Temp21: TStr4;
  Temp22: string absolute Temp21;
  Buf9: array[1..255] of byte;
  Val21: byte absolute Buf9;
  Val22: byte;
  Temp23: string absolute Val22;
  Val23: byte;
  Buf10: array[0..32759] of byte absolute Val22;
begin
  with PVariant58(Arg3)^ do
  begin
    with PVariant59(ItemPtr40)^ do
    begin
      fillchar(POctet(ItemPtr41)^, 1024, 0);
      ItemField18 := UpperText(ItemText4);
      fsplit(ItemText4, Temp18, Temp19, Temp21);
      if FlagIsSet(ItemIndex35, 1) then
        Temp23 := ItemText4
      else
        Temp23 := Temp20+Temp22;
      Val23 := Val22;
      for Num7 := 1 to Val23 do
      begin
        Buf10[Idx2] := LoCase(Buf10[Idx2]);
        if (Buf10[Idx2]=92) then
          Buf10[Idx2] := 47;
      end;
      move(Val21, POctet(ItemPtr41)^, Val23);
      str(ItemCount60, Temp23);
      move(Val21, PDataView(ItemPtr41)^.Buf2[(Val23 + 2)], Val22);
      inc(Val23, (Val22 + 1));
      if (ItemCount61<>0) then
      begin
        Temp23 := ' '+OctalStr(ApAbsPclUnpackDate(ItemCount61));
        move(Val21, PDataView(ItemPtr41)^.Buf2[(Val23 + 1)], Val22);
        Val23 := ((Val23 + Val22) + 1);
      end;
      ItemIndex34 := Val23;
      ItemCount62 := ItemCount60;
      ItemCount63 := 0;
      ItemValue103 := 1;
    end;
  end;
end;
{ Start the timeout. }
procedure ApZmodemSetStatus6(Arg3: pointer);
begin
  with PVariant60(Arg3)^ do
  begin
    with PVariant61(ItemPtr42)^ do
    begin
      ItemValue107 := 1;
      ItemIndex37 := 0;
      PDataView(ItemPtr43)^.Val4 := 1;
      ItemValue105 := 0;
      ResetStatus(Arg3);
      ShowFirstStatus(Arg3);
      NewTimer(ItemValue108, ItemWord14);
      ItemValue109 := 0;
    end;
    ItemValue104 := 0;
    ItemValue106 := 0;
    ItemIndex36 := 0;
  end;
  DigiNum3Index := 0;
end;
{ Check for timeout. }
function ApZmodemSetStatusFile2(Arg3: pointer): byte;
label Branch5;
var Total9: longint;
  Idx7: integer;
  Num10: word absolute Idx7;
  Total8: longint absolute Arg3;
begin
  with PVariant62(Arg3)^ do
  begin
    with PVariant63(ItemPtr44)^ do
    begin
      DigiNum3Index := ItemIndex38;
      if ((DigiNum3Index<>9902) and GetApZmodem(Arg3)) then
      begin
        DigiNum3Index := 9902;
        ItemValue113 := 14;
      end;
      if ((ItemValue128<>0) or TimerExpired(ItemField25)) then
      begin
        if (ZmodNum9Value<>0) then
          ItemCount71 := ElapsedTime(ItemField24);
        SetApAbsPcl4(Arg3, 0, 0);
        if (ItemValue113=10) then
          Idx7 := ZmodNum2Index
        else
          Idx7 := ItemIndex47;
        NewTimer(ItemValue127, Num10);                                  { Start the timeout. }
        ItemValue128 := 0;
      end;
      case ItemValue113 of
        1, 4, 11, 13, 7, 8:
        begin
          if (UILong2View(ItemCount66)<>0) then
          begin
            ApZmodemSetStatus3(Arg3);
            if (DigiNum3Index=9902) then
              ItemValue113 := 14;
          end
          else
          begin
            if TimerExpired(ItemField19) then
              DigiNum3Index := 2923
            else
              DigiNum3Index := 9938;
          end;
        end;
      end;
      case ItemValue113 of
        0:
        begin
          ItemValue119 := 0;
          move(ZmodemReceiveValue, ItemValue110, 4);
          ApZmodemStartTimer(Arg3);
          fillchar(ItemValue110, 32, 0);
          ItemCount65 := 0;
          ProcessApZmodem(Arg3, 0);
          ItemIndex45 := 0;
          NewTimer(ItemValue115, ItemWord19);                           { Start the timeout. }
          ItemValue113 := 1;
          ItemValue114 := 0;
        end;
        1:
        begin
          case DigiNum3Index of
            9937:
            begin
              case ItemValue122 of
                1:
                begin
                  SetApZmodem4(Arg3);
                  ItemValue113 := 2;
                end;
                14:
                begin
                  ItemCount65 := ItemCount64;
                  ProcessApZmodem(Arg3, 3);
                end;
                18:
                  ProcessApZmodem(Arg3, 6);
                0:
                begin
                end;
              else
                ProcessApZmodem(Arg3, 6);
              end;
            end;
            9938:
            begin
            end;
            9915, 2923:
            begin
              inc(ItemIndex45);
              inc(ItemIndex46);
              if (ItemWord23>ItemWord20) then
              begin
                DigiLong3View(ItemCount66, 9934);
                ItemValue113 := 14;
              end
              else
              begin
                ProcessApZmodem(Arg3, 0);
                NewTimer(ItemValue115, ItemWord19);                     { Start the timeout. }
              end;
            end;
          end;
        end;
        2:
        begin
          if (ItemField22(Total8, ItemValue125)=0) then
          begin
            ItemValue113 := 12;
            goto Branch5;
          end
          else
            ItemValue118 := 1;
          ItemField21 := UpperText(ItemText5);
          ItemField23(Total8, 4);
          ItemField26(Total8);
          if (DigiNum3Index<>0) then
          begin
            ApZmodemSetStatus2(Arg3);
            ItemValue113 := 14;
            goto Branch5;
          end;
          NewTimer(ItemValue126, 1);
          ZmodNum9Value := 1;
          ItemCount65 := 0;
          ItemValue123 := ItemValue111;
          if (ItemValue112<>0) then
            ItemValue124 := 3;
          ApZmodemCopyData2(Arg3);
          ItemValue128 := 1;
          ItemValue113 := 3;
        end;
        3:
        begin
          ProcessApZmodem2(Arg3, 4);
          ItemValue117 := 107;
          ApZmodemCopyData(Arg3, POctet(ItemPtr45)^, ItemIndex40);
          SetApZmodem3(Arg3);
          ItemCount70 := 0;
          ItemCount69 := 0;
          ItemIndex45 := 0;
          NewTimer(ItemValue115, ItemWord19);                           { Start the timeout. }
          ItemValue113 := 4;
          ItemValue114 := 0;
        end;
        4:
        begin
          case DigiNum3Index of
            9937:
            begin
              case ItemValue122 of
                1:
                begin
                end;
                13:
                begin
                  Total9 := ApAbsPclReadBlock(Arg3, ItemText5, 0);
                  if (DigiNum3Index=0) then
                  begin
                    ItemCount65 := Total9;
                    ProcessApZmodem(Arg3, 13);
                  end
                  else
                    ItemValue113 := 14;
                end;
                5:
                begin
                  if (XferFlag5Value<>0) then
                    writeln('Skip file');
                  DigiNum3Index := 9930;
                  SetApAbsPcl4(Arg3, 0, 0);
                  DigiNum3Index := 0;
                  FreeApAbsPcl3(Arg3);
                  ItemField23(Total8, 7);
                  ItemValue113 := 2;
                end;
                9:
                begin
                  if (XferFlag5Value<>0) then
                    writeln('Position');
                  ItemCount72 := ItemCount64;
                  ItemCount70 := ItemCount72;
                  ItemCount68 := ItemCount72;
                  ItemCount69 := (ItemCount67 - ItemCount70);
                  ItemValue113 := 5;
                end;
              end;
            end;
            9938:
            begin
            end;
            9915, 2923:
            begin
              inc(ItemIndex45);
              inc(ItemIndex46);
              if (ItemWord23>ItemWord20) then
              begin
                DigiLong3View(ItemCount66, 2923);
                ItemValue113 := 14;
              end
              else
              begin
                ProcessApZmodem2(Arg3, 4);
                SetApZmodem3(Arg3);
                NewTimer(ItemValue115, ItemWord19);                     { Start the timeout. }
              end;
            end;
          end;
        end;
        5:
        begin
          if (XferFlag5Value<>0) then
            writeln('Start transmit');
          ZmodNum8Index := 0;
          ItemIndex45 := 0;
          ItemCount65 := ItemCount72;
          ProcessApZmodem2(Arg3, 10);
          ItemValue113 := 6;
        end;
        6:
        begin
          if (ItemValue120<>0) then
          begin
            inc(ItemIndex39);
            if (ItemWord17>4) then
            begin
              ItemValue120 := 0;
              if (ZmodLongBuffer2[ItemField20]>ItemWord21) then
                ItemIndex44 := ZmodemBlocksBuffer[ItemField20];
            end;
          end;
          ItemIndex40 := ItemIndex44;
          ItemValue116 := ItemField27(Total8, POctet(ItemPtr45)^, ItemValue121);
          if (DigiNum3Index<>0) then
          begin
            ItemIndex38 := DigiNum3Index;
            ApZmodemSetStatus2(Arg3);
            DigiNum3Index := ItemIndex38;
            ItemValue113 := 14;
            goto Branch5;
          end;
          if (ItemIndex41<>0) then
            inc(ZmodNum8Index, ItemIndex40);
          if (ItemValue116<>0) then
            ItemValue117 := 104
          else
          begin
            if ((ItemIndex41<>0) and (ZmodNum8Word>=ItemWord18)) then
              ItemValue117 := 107
            else
              ItemValue117 := 105;
          end;
          ApZmodemCopyData(Arg3, POctet(ItemPtr45)^, ItemIndex40);
          ItemValue113 := 7;
          NewTimer(ItemValue115, ItemWord22);                           { Start the timeout. }
          ItemIndex45 := 0;
        end;
        7:
        begin
          case DigiNum3Index of
            9938:
            begin
              if ((ItemWord16 + 30)<OutBuffFree(ItemIndex43, ItemIndex42)) then
              begin
                if (XferFlag5Value<>0) then
                  writeln('Transmit block');
                SetApZmodem3(Arg3);
                if (ItemValue116<>0) then
                begin
                  ItemValue113 := 9;
                  ItemIndex45 := 0;
                end
                else
                begin
                  if (ItemValue117=107) then
                  begin
                    NewTimer(ItemValue115, ItemWord22);
                    ItemValue113 := 8;
                  end
                  else
                    ItemValue113 := 6;
                end;
                ItemValue128 := 1;
              end;
            end;
            9937:
            begin
              case ItemValue122 of
                16, 7:
                begin
                  DigiLong3View(ItemCount66, 9902);
                  ItemValue113 := 14;
                end;
                9:
                begin
                  if (XferFlag5Value<>0) then
                    writeln('Position');
                  inc(ItemIndex46);
                  ItemCount72 := ItemCount64;
                  ItemCount70 := ItemCount72;
                  ItemCount69 := (ItemCount67 - ItemCount70);
                  if (ItemWord21>256) then
                    ItemWord21 := (ItemWord21 div 2);
                  ItemValue120 := 1;
                  ItemIndex39 := 0;
                  FlushOutBuffer(ItemIndex43, ItemIndex42);
                  ItemValue113 := 5;
                end;
                3:
                begin
                end;
                5, 1:
                begin
                end;
              else
                if (XferFlag5Value<>0) then
                  writeln('ZNak');
                ProcessApZmodem2(Arg3, 6);
              end;
            end;
            9915:
              ProcessApZmodem2(Arg3, 6);
            2923:
            begin
              if TimerExpired(ItemField19) then
              begin
                DigiLong3View(ItemCount66, 2921);
                ItemValue113 := 14;
              end;
            end;
          end;
        end;
        8:
        begin
          case DigiNum3Index of
            9937:
            begin
              case ItemValue122 of
                16, 7:
                begin
                  DigiLong3View(ItemCount66, 9902);
                  ItemValue113 := 14;
                end;
                3:
                  ItemValue113 := 5;
                9:
                begin
                  ItemCount72 := ItemCount64;
                  ItemCount70 := ItemCount72;
                  ItemCount69 := (ItemCount67 - ItemCount70);
                  inc(ItemIndex46);
                  if (ItemWord21>256) then
                    ItemWord21 := (ItemWord21 div 2);
                  ItemValue120 := 1;
                  ItemIndex39 := 0;
                  FlushOutBuffer(ItemIndex43, ItemIndex42);
                  ItemValue113 := 5;
                end;
              else
                ProcessApZmodem2(Arg3, 6);
              end;
            end;
            9915, 2923:
            begin
              inc(ItemIndex46);
              if (ItemWord23>50) then
                ItemValue113 := 14
              else
                ItemValue113 := 5;
            end;
          end;
        end;
        9:
        begin
          ItemCount65 := ItemCount72;
          ProcessApZmodem2(Arg3, 11);
          NewTimer(ItemValue115, ItemWord22);                           { Start the timeout. }
          ItemValue113 := 10;
          NewTimer(ItemValue127, ZmodNum2Word);
        end;
        10:
        begin
          if (OutBuffUsed(ItemCount66)=0) then
          begin
            ItemValue113 := 11;
            ItemValue114 := 0;
            NewTimer(ItemValue115, ItemWord15);
          end
          else
          begin
            if TimerExpired(ItemField19) then
            begin
              DigiNum3Index := 2923;
              ItemValue113 := 14;
            end;
          end;
        end;
        11:
        begin
          case DigiNum3Index of
            9937:
            begin
              case ItemValue122 of
                16, 7:
                begin
                  DigiLong3View(ItemCount66, 9902);
                  ItemValue113 := 14;
                end;
                9:
                begin
                  ItemCount72 := ItemCount64;
                  ItemCount70 := ItemCount72;
                  ItemCount69 := (ItemCount67 - ItemCount70);
                  if (ItemWord21>256) then
                    ItemWord21 := (ItemWord21 div 2);
                  ItemValue120 := 1;
                  ItemIndex39 := 0;
                  FlushOutBuffer(ItemIndex43, ItemIndex42);
                  ItemValue113 := 5;
                end;
                3:
                begin
                end;
                5, 1:
                begin
                  FreeApAbsPcl3(Arg3);
                  DigiNum3Index := 0;
                  ItemField23(Total8, 5);
                  ItemValue113 := 2;
                end;
              else
                ProcessApZmodem2(Arg3, 6);
              end;
            end;
            9938:
            begin
            end;
            9915, 2923:
            begin
              inc(ItemIndex45);
              inc(ItemIndex46);
              if (ItemWord23>50) then
                ItemValue113 := 14
              else
                ItemValue113 := 9;
            end;
          end;
        end;
        12:
        begin
          ItemCount65 := ItemCount72;
          if (FidoFlag5Value<>0) then
          begin
            ProcessApZmodem(Arg3, 8);
            NewTimer(ItemValue115, ItemWord15);                         { Start the timeout. }
          end;
          ItemValue113 := 13;
          ItemIndex45 := 0;
          ItemValue114 := 0;
        end;
        13:
        begin
          if (FidoFlag5Value=0) then
          begin
            ItemValue113 := 15;
            DigiNum3Index := 0;
          end
          else
          begin
            case DigiNum3Index of
              9937:
              begin
                case ItemValue122 of
                  8:
                  begin
                    UILongView(ItemCount66, 79);
                    UILongView(ItemCount66, 79);
                    ItemValue113 := 15;
                  end;
                else
                  DigiNum3Index := 0;
                  ItemValue113 := 15;
                end;
              end;
              9938:
              begin
              end;
              9915, 2923:
              begin
                ItemValue113 := 15;
                DigiNum3Index := 0;
              end;
            end;
          end;
        end;
        14:
        begin
          if (ItemValue118<>0) then
          begin
            FreeApAbsPcl3(Arg3);
            ItemField23(Total8, 6);
          end;
          ItemValue113 := 15;
          FlushOutBuffer(ItemIndex43, ItemIndex42);
        end;
        15:
        begin
          FlushInBuffer(ItemIndex43, ItemIndex42);
          ShowLastStatus(Arg3);
          PDataView(ItemPtr46)^.Val4 := 0;
          ItemValue113 := 16;
          if ((DigiNum3Index=0) and (ItemValue118=0)) then
            DigiNum3Index := 9906;
          ZmodNum9Value := 0;
        end;
      end;
    end;
Branch5:
    case ItemValue113 of
      1, 4, 6, 7, 8, 10, 11, 13:
        ApZmodemSetStatusFile2 := 1;
      0, 2, 3, 5, 9, 12, 14, 15:
        ApZmodemSetStatusFile2 := 0;
      16:
        ApZmodemSetStatusFile2 := 2;
    end;
    if ((DigiNum3Index=9937) or (DigiNum3Index=9938)) then
      DigiNum3Index := 0;
    if (ItemValue114=6) then
      ItemValue114 := 0;
    ItemIndex38 := DigiNum3Index;
  end;
end;
{ Ap zmodem check status. }
procedure ApZmodemCheckStatus4(Arg3: pointer);
var Total8: longint absolute Arg3;
begin
  with PVariant64(Arg3)^ do
  begin
    with PVariant65(ItemPtr47)^ do
    begin
      ApZmodemSetStatus6(Arg3);
      if (DigiNum3Index<>0) then exit;
      ItemValue129 := 0;
      repeat
        ItemField28(Total8);
      until (ApZmodemSetStatusFile2(Arg3)=2);
      ShowLastStatus(Arg3);
      PDataView(ItemPtr48)^.Val4 := 0;
    end;
  end;
end;
end.
