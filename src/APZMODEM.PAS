{ Zmodem file transmission and reception. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A-,D-,L-,N-,E-,P-,T-}
unit ApZmodem;
interface
uses TTypes;
procedure InitZmodem(var Arg; Arg2: longint);
procedure FreeApZmodem2(var Arg);
procedure SetFileMgmtOptions(Arg: pointer; Arg2: byte; Arg3: byte; Arg4: byte);
procedure SetApZmodem5(Arg: pointer; Arg2: byte);
procedure SetApZmodem2(Arg: pointer; Arg2: byte);
procedure ApZmodemCheckStatus4(Arg: pointer);
procedure ApZmodemCheckStatus3(Arg: pointer);
procedure ApZmodemAssignFile(var Arg);
procedure ApZmodemWriteBlock(var Arg);
procedure ApZmodemSetStatus(var Arg; Arg2: longint; Arg3: word);
procedure UpdateBlockCheck(Arg: pointer; Arg2: byte);
procedure SendBlockCheck(Arg: pointer);
function VerifyBlockCheck(Arg: pointer): byte;
procedure ApZmodemSetStatus2(Arg: pointer);
procedure RunApZmodem(Arg: pointer);
function GetApZmodem(Arg: pointer): byte;
procedure ApZmodemSetStatus7(Arg: pointer; var Arg2);
procedure ApZmodemStartTimer(Arg: pointer);
procedure PutCharHex(Arg: pointer; Arg2: byte);
procedure ProcessApZmodem(Arg: pointer; Arg2: byte);
procedure ApZmodemSetStatus8(Arg: pointer; var Arg2);
procedure RunApZmodem3(Arg: pointer; var Arg2);
function ApZmodemCheckStatus(Arg: pointer): byte;
function ApZmodemCheckStatus2(Arg: pointer; Arg2: byte): byte;
procedure ApZmodemSetStatus3(Arg: pointer);
function ApZmodemSetStatus9(Arg: pointer; var Arg2; var Arg3; var Arg4): byte;
procedure ApZmodemParseNumber(Arg: pointer);
procedure ApZmodemSetStatus4(Arg: pointer);
procedure ApZmodemSetStatus5(Arg: pointer);
function ApZmodemSetStatusFile(Arg: pointer): byte;
procedure DispatchApZmodem2(Arg: pointer; Arg2: byte);
procedure ProcessApZmodem2(Arg: pointer; Arg2: byte);
function GetApZmodem3(Arg: pointer; Arg2: byte): TStr2;
procedure ApZmodemCopyData(Arg: pointer; var Arg2; Arg3: word);
procedure SetApZmodem3(Arg: pointer);
procedure SetApZmodem4(Arg: pointer);
procedure ApZmodemCopyData2(Arg: pointer);
procedure ApZmodemSetStatus6(Arg: pointer);
function ApZmodemSetStatusFile2(Arg: pointer): byte;
implementation
uses Dos, Overlay, TermCnst, TermVars, ApAbsPcl, ApCom, ApTimer, ApMisc, HeapUtil, StrCase;
type
  TBlock25=record case byte of 0: (p: array[0..36] of byte; v: byte) end; PField=^TBlock25;
  TDataFields=record case byte of 0: (p: array[0..45] of byte; v: byte) end; PField2=^TDataFields;
  TFields=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..84] of byte; Val2: byte); 2: (Buf191: array[0..84]
of byte; Temp: shortint); 3: (Buf192: array[0..88] of byte; Val3: byte); 4: (Buf193: array[0..94] of byte; Val4: byte);
  5: (
  Buf194: array[0..5] of byte; Total8: longint); 6: (Buf195: array[0..3] of byte; Val5: byte); 7: (Buf196: array[0..4] of
  byte;
Val6: byte); 8: (Buf197: array[0..45] of byte; Val7: byte); 9: (Buf198: array[0..9] of byte; Val8: byte); 10: (
  Buf199: array[0..42] of byte; Val9: byte); 11: (Buf200: array[0..44] of byte; Val10: byte); 12: (Buf201: array[0..85] of
byte; Val11: byte); 13: (Buf202: array[0..86] of byte; Num6: word); 14: (Buf203: array[0..66] of byte; Val12: byte); 15: (
  Buf204: array[0..64] of byte; Val13: byte); 16: (Buf205: array[0..46] of byte; Num7: word); 17: (Buf206: array[0..48] of
byte; Val14: byte) end; PFields=^TFields;
  TFields2=record case byte of 0: (Addr2: pointer); 1: (Buf207: array[0..3] of byte; Val15: byte); 2: (Buf208:
  array[0..16] of
byte; Val16: byte); 3: (Buf209: array[0..548] of byte; Total9: longint); 4: (Buf210: array[0..21] of byte; Val17: byte);
  5: (
  Buf211: array[0..8] of byte; Total10: longint); 6: (Buf212: array[0..28] of byte; Num8: word); 7: (Buf213:
  array[0..558] of byte;
Val18: byte); 8: (Buf214: array[0..365] of byte; Num9: word); 9: (Buf215: array[0..367] of byte; Num10: word); 10: (
  Buf216: array[0..22] of byte; Num11: word); 11: (Buf217: array[0..392] of byte; Addr3: pointer); 12: (Buf218:
  array[0..400]
of byte; Addr4: pointer) end; PFields2=^TFields2;
  TFields3=record case byte of 0: (Buf219: array[0..92] of byte; Val19: byte); 1: (Buf220: array[0..7] of byte; Num12:
  word)
end; PFields3=^TFields3;
  TFields4=record case byte of 0: (Buf221: array[0..88] of byte; Val3: byte); 1: (Buf190: array[0..84] of byte;
Temp: shortint); 2: (Buf191: array[0..94] of byte; Val4: byte) end; PFields4=^TFields4;
  TFields5=record case byte of 0: (Buf221: array[0..44] of byte; Val10: byte); 1: (Buf190: array[0..42] of byte;
Val9: byte) end; PFields5=^TFields5;
  TFields6=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..84] of byte; Val2: byte) end;
  PFields6=^TFields6;
  TFields7=record case byte of 0: (Buf222: array[0..32] of byte; Num13: word); 1: (Buf207: array[0..28] of byte;
Num8: word) end; PFields7=^TFields7;
  TFields8=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..3] of byte; Val5: byte) end;
  PFields8=^TFields8;
  TFields9=record case byte of 0: (Buf222: array[0..17] of byte; Total11: longint); 1: (Buf207: array[0..17] of byte;
Num14: word) end; PFields9=^TFields9;
  TFields10=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..3] of byte; Val5: byte) end;
  PFields10=^TFields10;
  TFields11=record case byte of 0: (Buf222: array[0..17] of byte; Total11: longint); 1: (Buf207: array[0..16] of byte;
  Buf223: array[0..1] of byte); 2: (Buf208: array[0..18] of byte; Val20: byte); 3: (Buf209: array[0..17] of byte;
Val21: byte) end; PFields11=^TFields11;
  TFields12=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..3] of byte; Val5: byte) end;
  PFields12=^TFields12;
  TFields13=record case byte of 0: (Buf222: array[0..17] of byte; Total11: longint) end; PFields13=^TFields13;
  TFields14=record case byte of 0: (Addr: pointer) end; PFields14=^TFields14;
  TFields15=record case byte of 0: (Buf222: array[0..28] of byte; Num8: word); 1: (Buf207: array[0..365] of byte;
Num9: word); 2: (Buf208: array[0..341] of byte; Total12: longint); 3: (Total13: longint); 4: (Addr2: pointer) end;
  PFields15=^TFields15;
  TFields16=record case byte of 0: (Addr: pointer) end; PFields16=^TFields16;
  TFields17=record case byte of 0: (Total13: longint) end; PFields17=^TFields17;
  TFields18=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..73] of byte; Val22: byte) end;
  PFields18=^TFields18;
  TFields19=record case byte of 0: (Total13: longint) end; PFields19=^TFields19;
  TFields20=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..8] of byte; Buf224: array[0..1] of byte) end;
  PFields20=^TFields20;
  TFields21=record case byte of 0: (Total13: longint) end; PFields21=^TFields21;
  TFields22=record case byte of 0: (Total14: longint) end; PFields22=^TFields22;
  TFields23=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..3] of byte; Val5: byte); 2: (Buf191:
  array[0..103]
of byte; Buf225: array[0..1] of byte); 3: (Buf192: array[0..49] of byte; Val23: byte) end; PFields23=^TFields23;
  TFields24=record case byte of 0: (Buf222: array[0..17] of byte; Total11: longint); 1: (Addr2: pointer); 2: (
  Buf208: array[0..17] of byte; Num14: word); 3: (Total13: longint) end; PFields24=^TFields24;
  TFields25=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..67] of byte; Val24: byte); 2: (Buf191:
  array[0..66]
of byte; Val12: byte); 3: (Buf192: array[0..73] of byte; Val22: byte) end; PFields25=^TFields25;
  TFields26=record case byte of 0: (Total13: longint) end; PFields26=^TFields26;
  TFields27=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..73] of byte; Val22: byte) end;
  PFields27=^TFields27;
  TFields28=record case byte of 0: (Total13: longint) end; PFields28=^TFields28;
  TFields29=record case byte of 0: (Addr5: pointer); 1: (Buf220: array[0..64] of byte; Val25: byte); 2: (Buf226:
  array[0..65]
of byte; Val26: byte) end; PFields29=^TFields29;
  TFields30=record case byte of 0: (Total15: longint) end; PFields30=^TFields30;
  TFields31=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..64] of byte; Val13: byte); 2: (Buf191:
  array[0..69]
of byte; Val27: byte); 3: (Buf192: array[0..3] of byte; Val5: byte); 4: (Buf193: array[0..69] of byte; Temp2: shortint);
  5: (
  Buf194: array[0..102] of byte; Val28: byte); 6: (Buf195: array[0..98] of byte; Buf227: array[0..1] of byte); 7: (
  Buf196: array[0..51] of byte; Val29: byte) end; PFields31=^TFields31;
  TFields32=record case byte of 0: (Total13: longint); 1: (Buf207: array[0..17] of byte; Total11: longint); 2: (
  Buf208: array[0..347] of byte; Num15: word) end; PFields32=^TFields32;
  TFields33=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..66] of byte; Val12: byte); 2: (Buf191:
  array[0..67]
of byte; Val24: byte); 3: (Buf192: array[0..70] of byte; Val30: byte); 4: (Buf193: array[0..3] of byte; Val5: byte); 5: (
  Buf194: array[0..70] of byte; Temp3: shortint); 6: (Buf195: array[0..102] of byte; Val28: byte); 7: (Buf196:
  array[0..98] of
byte; Buf227: array[0..1] of byte); 8: (Buf197: array[0..51] of byte; Val29: byte) end; PFields33=^TFields33;
  TFields34=record case byte of 0: (Total13: longint); 1: (Buf207: array[0..17] of byte; Total11: longint); 2: (
  Buf208: array[0..347] of byte; Num15: word) end; PFields34=^TFields34;
  TFields35=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..51] of byte; Val29: byte); 2: (Buf191:
  array[0..70]
of byte; Val30: byte); 3: (Buf192: array[0..66] of byte; Val12: byte); 4: (Buf193: array[0..69] of byte; Val27: byte); 5:
  (
  Buf194: array[0..64] of byte; Val13: byte); 6: (Buf195: array[0..49] of byte; Val23: byte); 7: (Buf196: array[0..5] of
  byte;
Total8: longint); 8: (Buf197: array[0..98] of byte; Total16: longint); 9: (Buf198: array[0..102] of byte; Val28: byte)
  end;
  PFields35=^TFields35;
  TFields36=record case byte of 0: (Total13: longint) end; PFields36=^TFields36;
  TFields37=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..92] of byte; Num16: word); 2: (Buf191:
  array[0..71]
of byte; Val31: byte); 3: (Buf192: array[0..3] of byte; Val5: byte); 4: (Buf193: array[0..66] of byte; Val12: byte); 5: (
  Buf194: array[0..67] of byte; Val24: byte); 6: (Buf195: array[0..76] of byte; Val32: byte); 7: (Buf196: array[0..77] of
  byte;
Num17: word) end; PFields37=^TFields37;
  TFields38=record case byte of 0: (Total13: longint); 1: (Buf207: array[0..17] of byte; Total11: longint); 2: (
  Buf208: array[0..28] of byte; Num8: word); 3: (Buf209: array[0..347] of byte; Num15: word); 4: (Buf210: array[0..345]
  of byte;
Num18: word) end; PFields38=^TFields38;
  TFields39=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..88] of byte; Total17: longint) end;
  PFields39=^TFields39;
  TFields40=record case byte of 0: (Buf222: array[0..41] of byte; Temp4: TStr79); 1: (Buf207: array[0..32] of byte;
Num13: word); 2: (Buf208: array[0..41] of byte; Temp5: string); 3: (Buf209: array[0..257] of byte; Temp6: string); 4: (
  Buf210: array[0..4] of byte; Total18: longint); 5: (Buf211: array[0..337] of byte; Total19: longint); 6: (Buf212:
  array[0..341] of
byte; Total12: longint); 7: (Buf213: array[0..8] of byte; Total10: longint) end; PFields40=^TFields40;
  TFields41=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..42] of byte; Val9: byte); 2: (Buf191:
  array[0..45]
of byte; Val7: byte); 3: (Buf192: array[0..41] of byte; Val33: byte) end; PFields41=^TFields41;
  TFields42=record case byte of 0: (Buf222: array[0..404] of byte; Temp7: file); 1: (Buf207: array[0..41] of byte;
Temp5: string); 2: (Total13: longint); 3: (Buf209: array[0..404] of byte; Val34: byte); 4: (Buf210: array[0..4] of byte;
Total18: longint); 5: (Buf211: array[0..37] of byte; Total20: longint); 6: (Buf212: array[0..8] of byte; Total10:
  longint); 7: (
  Buf213: array[0..548] of byte; Total9: longint); 8: (Buf214: array[0..536] of byte; Total21: longint); 9: (Buf215:
  array[0..544]
of byte; Total22: longint); 10: (Buf216: array[0..540] of byte; Total23: longint); 11: (Buf217: array[0..558] of byte;
Val18: byte) end; PFields42=^TFields42;
  TFields43=record case byte of 0: (Addr: pointer) end; PFields43=^TFields43;
  TFields44=record case byte of 0: (Buf222: array[0..558] of byte; Val18: byte); 1: (Buf207: array[0..548] of byte;
Total9: longint); 2: (Buf208: array[0..536] of byte; Total21: longint); 3: (Buf209: array[0..404] of byte; Temp7: file);
  4: (
  Buf210: array[0..532] of byte; Addr6: pointer); 5: (Total13: longint); 6: (Buf212: array[0..8] of byte; Total10:
  longint); 7: (
  Buf213: array[0..404] of byte; Val34: byte) end; PFields44=^TFields44;
  TFields45=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..88] of byte; Addr7: pointer); 2: (
  Buf191: array[0..92] of byte; Num16: word); 3: (Buf192: array[0..74] of byte; Num19: word) end; PFields45=^TFields45;
  TFields46=record case byte of 0: (Buf222: array[0..396] of byte; Temp8: TCallBack17); 1: (Buf207: array[0..548] of byte;
Total9: longint); 2: (Buf208: array[0..337] of byte; Total19: longint); 3: (Buf209: array[0..341] of byte; Total12:
  longint);
4: (Buf210: array[0..357] of byte; Total24: longint); 5: (Buf211: array[0..349] of byte; Temp9: TByteArray8) end;
  PFields46=^TFields46;
  TFields47=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..68] of byte; Val35: byte); 2: (Buf191:
  array[0..50]
of byte; Val36: byte); 3: (Buf192: array[0..51] of byte; Val29: byte); 4: (Buf193: array[0..74] of byte; Num19: word) end;
  PFields47=^TFields47;
  TFields48=record case byte of 0: (Total13: longint); 1: (Buf207: array[0..36] of byte; Val37: byte); 2: (Buf208:
  array[0..369]
of byte; Val38: byte); 3: (Buf209: array[0..378] of byte; Num20: word) end; PFields48=^TFields48;
  TFields49=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..74] of byte; Num19: word); 2: (Buf191:
  array[0..50]
of byte; Val36: byte); 3: (Buf192: array[0..52] of byte; Temp10: TByteArray8); 4: (Buf193: array[0..73] of byte; Val22:
  byte); 5: (
  Buf194: array[0..103] of byte; Total25: longint); 6: (Buf195: array[0..106] of byte; Val39: byte); 7: (Buf196:
  array[0..52] of
byte; Val40: byte); 8: (Buf197: array[0..68] of byte; Val35: byte); 9: (Buf198: array[0..51] of byte; Val29: byte); 10: (
  Buf199: array[0..88] of byte; Addr7: pointer); 11: (Buf200: array[0..9] of byte; Val8: byte); 12: (Buf201:
  array[0..102] of
byte; Val28: byte); 13: (Buf202: array[0..41] of byte; Val33: byte); 14: (Buf203: array[0..101] of byte; Val41: byte);
  15: (
  Buf204: array[0..43] of byte; Val42: byte); 16: (Buf205: array[0..99] of byte; Val43: byte); 17: (Buf206: array[0..44]
  of
byte; Val10: byte); 18: (Buf228: array[0..42] of byte; Val9: byte); 19: (Buf229: array[0..100] of byte; Val44: byte); 20:
  (
  Buf230: array[0..92] of byte; Num16: word); 21: (Buf231: array[0..71] of byte; Val31: byte); 22: (Buf232: array[0..80]
  of
byte; Val45: byte); 23: (Buf233: array[0..5] of byte; Total8: longint); 24: (Total14: longint); 25: (Buf234: array[0..46]
  of byte;
 Num7: word); 26: (Buf235: array[0..79] of byte; Val46: byte); 27: (Buf236: array[0..48] of byte; Val14: byte) end;
  PFields49=^TFields49;
  TFields50=record case byte of 0: (Buf222: array[0..377] of byte; Val47: byte); 1: (Buf207: array[0..369] of byte;
Temp11: TByteArray8); 2: (Buf208: array[0..369] of byte; Val38: byte); 3: (Buf209: array[0..378] of byte; Num20: word);
  4: (
Total13: longint); 5: (Buf211: array[0..22] of byte; Num11: word); 6: (Buf212: array[0..345] of byte; Num18: word); 7: (
  Buf213: array[0..24] of byte; Num21: word); 8: (Buf214: array[0..325] of byte; Temp12: TCallBack2); 9: (Buf215:
  array[0..329] of
byte; Temp13: TCallBack3); 10: (Buf216: array[0..392] of byte; Temp14: TCallBack6); 11: (Buf217: array[0..548] of byte;
Total9: longint); 12: (Buf218: array[0..337] of byte; Total19: longint); 13: (Buf237: array[0..4] of byte; Total18:
  longint);
14: (Buf238: array[0..341] of byte; Total12: longint); 15: (Buf239: array[0..349] of byte; Val48: byte); 16: (
  Buf240: array[0..347] of byte; Num15: word); 17: (Buf241: array[0..357] of byte; Total24: longint); 18: (
  Buf242: array[0..349] of byte; Temp9: TByteArray8); 19: (Buf243: array[0..400] of byte; Temp15: TCallBack6); 20: (
  Buf244: array[0..558] of byte; Val18: byte); 21: (Buf245: array[0..34] of byte; Num22: word) end;
  PFields50=^TFields50;
  TFields51=record case byte of 0: (Addr: pointer) end; PFields51=^TFields51;
  TFields52=record case byte of 0: (Buf222: array[0..333] of byte; Temp16: TCallBack6) end; PFields52=^TFields52;
  TFields53=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..109] of byte; Val49: byte) end;
  PFields53=^TFields53;
  TFields54=record case byte of 0: (Total13: longint) end; PFields54=^TFields54;
  TFields55=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..3] of byte; Val5: byte); 2: (Buf191: array[0..4]
  of
byte; Val6: byte); 3: (Buf192: array[0..103] of byte; Buf225: array[0..1] of byte); 4: (Buf193: array[0..49] of byte;
Val23: byte) end; PFields55=^TFields55;
  TFields56=record case byte of 0: (Total13: longint); 1: (Buf207: array[0..17] of byte; Total11: longint) end;
  PFields56=^TFields56;
  TFields57=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..109] of byte; Val49: byte) end;
  PFields57=^TFields57;
  TFields58=record case byte of 0: (Val50: byte) end; PFields58=^TFields58;
  TFields59=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..4] of byte; Val6: byte); 2: (Buf191: array[0..3]
  of
byte; Val5: byte); 3: (Buf192: array[0..60] of byte; Num23: word); 4: (Buf193: array[0..94] of byte; Total26: longint)
  end;
  PFields59=^TFields59;
  TFields60=record case byte of 0: (Buf222: array[0..17] of byte; Total11: longint) end; PFields60=^TFields60;
  TFields61=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..60] of byte; Num23: word); 2: (Buf191:
  array[0..94]
of byte; Addr8: pointer); 3: (Buf192: array[0..63] of byte; Val51: byte); 4: (Buf193: array[0..92] of byte; Num16: word)
  end;
  PFields61=^TFields61;
  TFields62=record case byte of 0: (Addr2: pointer); 1: (Total13: longint); 2: (Buf208: array[0..548] of byte;
Total9: longint); 3: (Buf209: array[0..341] of byte; Total12: longint); 4: (Buf210: array[0..337] of byte; Total19:
  longint);
5: (Buf211: array[0..377] of byte; Val47: byte) end; PFields62=^TFields62;
  TFields63=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..107] of byte; Num24: word); 2: (Buf191:
  array[0..98]
of byte; Val52: byte); 3: (Buf192: array[0..99] of byte; Val43: byte); 4: (Buf193: array[0..4] of byte; Val6: byte); 5: (
  Buf194: array[0..101] of byte; Val41: byte) end; PFields63=^TFields63;
  TFields64=record case byte of 0: (Buf222: array[0..21] of byte; Val17: byte) end; PFields64=^TFields64;
  TFields65=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..88] of byte; Addr7: pointer); 2: (
  Buf191: array[0..88] of byte; Total17: longint); 3: (Buf192: array[0..92] of byte; Num16: word) end;
  PFields65=^TFields65;
  TFields66=record case byte of 0: (Buf222: array[0..41] of byte; Temp4: TStr79); 1: (Buf207: array[0..41] of byte;
Temp5: string); 2: (Buf208: array[0..32] of byte; Num13: word); 3: (Buf209: array[0..4] of byte; Total18: longint); 4: (
  Buf210: array[0..8] of byte; Total10: longint); 5: (Buf211: array[0..337] of byte; Total19: longint); 6: (Buf212:
  array[0..341] of
byte; Total12: longint); 7: (Buf213: array[0..377] of byte; Val47: byte) end; PFields66=^TFields66;
  TFields67=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..51] of byte; Val29: byte); 2: (Buf191:
  array[0..83]
of byte; Val53: byte); 3: (Buf192: array[0..50] of byte; Val36: byte); 4: (Buf193: array[0..72] of byte; Val54: byte); 5:
  (
  Buf194: array[0..74] of byte; Num19: word) end; PFields67=^TFields67;
  TFields68=record case byte of 0: (Buf222: array[0..248] of byte; Val55: byte); 1: (Buf207: array[0..253] of byte;
Num25: word); 2: (Total13: longint); 3: (Buf209: array[0..369] of byte; Val38: byte); 4: (Buf210: array[0..378] of byte;
Num20: word); 5: (Buf211: array[0..377] of byte; Val47: byte) end; PFields68=^TFields68;
  TFields69=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..74] of byte; Num19: word); 2: (Buf191:
  array[0..50]
of byte; Val36: byte); 3: (Buf192: array[0..83] of byte; Val53: byte); 4: (Buf193: array[0..52] of byte; Temp10:
  TByteArray8); 5: (
  Buf194: array[0..73] of byte; Val22: byte); 6: (Buf195: array[0..9] of byte; Val8: byte); 7: (Buf196: array[0..103] of
  byte;
Total25: longint); 8: (Buf197: array[0..52] of byte; Val40: byte); 9: (Buf198: array[0..51] of byte; Val29: byte); 10: (
  Buf199: array[0..102] of byte; Val28: byte); 11: (Buf200: array[0..98] of byte; Total16: longint); 12: (Buf201:
  array[0..72] of
byte; Val54: byte); 13: (Buf202: array[0..105] of byte; Val56: byte); 14: (Buf203: array[0..42] of byte; Val9: byte); 15:
  (
  Buf204: array[0..45] of byte; Val7: byte); 16: (Buf205: array[0..106] of byte; Val39: byte); 17: (Buf206: array[0..63]
  of
byte; Val51: byte); 18: (Buf228: array[0..88] of byte; Addr7: pointer); 19: (Buf229: array[0..92] of byte; Num16: word);
20: (Buf230: array[0..81] of byte; Num26: word); 21: (Buf231: array[0..85] of byte; Val11: byte); 22: (Buf232:
  array[0..86] of
byte; Num6: word); 23: (Buf233: array[0..84] of byte; Temp: shortint); 24: (Buf246: array[0..62] of byte; Val57: byte);
25: (Buf234: array[0..92] of byte; Val58: byte); 26: (Buf235: array[0..107] of byte; Num24: word); 27: (Buf236:
  array[0..60]
of byte; Num23: word); 28: (Buf247: array[0..46] of byte; Num7: word) end; PFields69=^TFields69;
  TFields70=record case byte of 0: (Buf222: array[0..377] of byte; Val47: byte); 1: (Buf207: array[0..369] of byte;
Temp11: TByteArray8); 2: (Buf208: array[0..357] of byte; Total24: longint); 3: (Buf209: array[0..349] of byte; Temp9:
  TByteArray8); 4: (
  Buf210: array[0..378] of byte; Num20: word); 5: (Buf211: array[0..369] of byte; Val38: byte); 6: (Total13: longint); 7:
  (
  Buf213: array[0..345] of byte; Num18: word); 8: (Buf214: array[0..22] of byte; Num11: word); 9: (Buf215: array[0..347]
  of byte;
Num15: word); 10: (Buf216: array[0..24] of byte; Num21: word); 11: (Buf217: array[0..121] of byte; Temp17: TCallBack11);
  12: (
  Buf218: array[0..41] of byte; Val59: byte); 13: (Buf237: array[0..41] of byte; Temp4: TStr79); 14: (Buf238:
  array[0..41] of
byte; Temp5: string); 15: (Buf239: array[0..325] of byte; Temp12: TCallBack2); 16: (Buf240: array[0..380] of byte;
Temp18: TCallBack6); 17: (Buf241: array[0..349] of byte; Val48: byte); 18: (Buf242: array[0..341] of byte;
Total12: longint); 19: (Buf243: array[0..337] of byte; Total19: longint); 20: (Buf244: array[0..548] of byte;
Total9: longint); 21: (Buf245: array[0..37] of byte; Total20: longint); 22: (Buf248: array[0..4] of byte; Total18:
  longint); 23: (
  Buf249: array[0..28] of byte; Num8: word); 24: (Buf250: array[0..384] of byte; Temp19: TCallBack16); 25: (
  Buf251: array[0..34] of byte; Num22: word) end; PFields70=^TFields70;
  TFields71=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..50] of byte; Val36: byte) end;
  PFields71=^TFields71;
  TFields72=record case byte of 0: (Buf222: array[0..333] of byte; Temp16: TCallBack6); 1: (Total13: longint) end;
  PFields72=^TFields72;
var
  ZmodemBlocksBuffer: array[0..1] of word absolute ZmodemBlocks;
  ZmodemWindowsBuffer: array[0..1] of word absolute ZmodemWindows;
  ZmodemHexBuffer: array[0..1] of byte absolute ZmodemHex;
  ZmodemHexView: TCharArray16 absolute ZmodemHex;
  InfoAddrView: TCallBack absolute InfoAddr;
  UIAddr2View: TCallBack2 absolute UIAddr2;
  UIAddr3View: TCallBack3 absolute UIAddr3;
  KeysAddrView: TCallBack6 absolute KeysAddr;
  FaxCAddr3View: TCallBack9 absolute FaxCAddr3;
{ Flag is set. }
function FlagIsSet(Flags, FlagMask: word): byte; inline($5A/$58/$21/$D0/$74/$02/$B0/$01);
{ Lo case mac. }
function LoCaseMac(Ch: byte): byte; inline($58/$3C/$41/$72/$06/$3C/$5A/$77/$02/$0C/$20);
{ Include one character in the running CRC. }
function UpdateCrc32(CurByte: byte; CurCrc: longint): longint; inline($5B/$5A/$59/$52/$53/$31/$CB/$30/$FF/$D1/$E3/$D1/$E3/
$03/$1E/>RegINum/$8B/$07/$8B/$4F/$02/$5B/$5A/$51/$B9/$08/$00/$D1/$EA/$D1/$DB/$E2/$FA/$81/$E2/$FF/$00/$59/$31/$D8/$89/
$CB/$31/$DA);
{ Init zmodem. }
procedure InitZmodem(var Arg; Arg2: longint);
begin
  ApZmodemSetStatus(Arg, Arg2, XferNum3);
end;
{ Check the result of the port operation. }
procedure ApZmodemSetStatus(var Arg; Arg2: longint; Arg3: word);
var
  Buf252: array[1..4] of byte;
  Val60: byte absolute Buf252;
  Total27: longint absolute Buf252;
begin
  SetPortStatus(0);
  ApAbsPclSetStatus(Val60, Arg2, Arg3);
  if PortStatus=0 then begin
    if TryGetMem(Arg, 111)=0 then begin
      FaxCAddr3View(Arg2, 8);
      FreeApAbsPcl4(Val60);
    end else begin
      PLongAt0(longint(Arg))^ := Total27;
      with PFields(pointer(Arg))^ do begin
        with PFields2(Addr)^ do begin
          Val2 := FlagIsSet(Arg3, 32768);
          with PFields3(Addr2)^ do begin
            if (Val19<>0) and ((ZmodemWindowsBuffer[Temp] + 30)>Num12) then begin
              SetPortStatus(19936);
              FreeApAbsPcl4(Val60);
            end else begin
              if (TryGetMem(Val3, ZmodemBlocksBuffer[Temp])=0) or (TryGetMem(Val4, ZmodemWindowsBuffer[Temp])=0) then begin
                ReleaseMem(Val3, ZmodemBlocksBuffer[Temp]);
                ReleaseMem(Val4, ZmodemWindowsBuffer[Temp]);
                FreeApAbsPcl4(Val60);
                FaxCAddr3View(Arg2, 8);
              end else begin
                Val15 := 6;
                Val16 := 1;
                Total9 := 0;
                Total8 := 0;
                Val17 := 4;
                Val5 := 1;
                Val6 := 1;
                Total10 := 0;
                Val7 := 0;
                Val2 := 0;
                Num8 := ZmodemBlocksBuffer[Temp];
                fillchar(Val8, 32, 0);
                Val9 := 5;
                Val10 := 0;
                Val18 := 0;
                Num9 := ZmodNum5;
                Num10 := ZmodNum4;
                Num11 := 1092;
                Addr3 := @ApZmodemAssignFile;
                Addr4 := @ApZmodemWriteBlock;
                Val11 := 0;
                Num6 := 0;
                Val12 := 0;
                Val13 := 0;
                Num7 := ZmodNum2;
                Val14 := ZmodFlag2;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Free ap zmodem. }
procedure FreeApZmodem2(var Arg);
begin
  with PFields4(pointer(Arg))^ do begin
    ReleaseMem(Val3, ZmodemBlocksBuffer[Temp]);
    ReleaseMem(Val4, ZmodemWindowsBuffer[Temp]);
  end;
  FreeApAbsPcl4(pointer(Arg)^);
  ReleaseMem(Arg, 111);
end;
{ Set file mgmt options. }
procedure SetFileMgmtOptions(Arg: pointer; Arg2: byte; Arg3: byte; Arg4: byte);
var
  Val61: byte;
  Val62: byte absolute Val61;
begin
  with PFields5(Arg)^ do begin
    Val10 := Arg2;
    if Arg3<>0 then begin
      Val62 := 128;
    end else begin
      Val62 := 0;
    end;
    Val9 := (Arg4 and 7) or Val62;
  end;
end;
{ Set the Zmodem transfer state. }
procedure SetApZmodem5(Arg: pointer; Arg2: byte);
begin
  PField2(longint(Arg))^.v := Arg2;
end;
{ Set the Zmodem transfer state. }
procedure SetApZmodem2(Arg: pointer; Arg2: byte);
begin
  with PFields6(Arg)^ do begin
    with PFields7(Addr)^ do begin
      if FlagIsSet(Num13, 32768)<>0 then begin
        Val2 := Arg2;
        Num8 := ZmodemBlocksBuffer[shortint(Arg2)];
      end;
    end;
  end;
end;
{ Update block check. }
procedure UpdateBlockCheck(Arg: pointer; Arg2: byte);
begin
  with PFields8(Arg)^ do begin
    with PFields9(Addr)^ do begin
      if Val5<>0 then begin
        Total11 := UpdateCrc32(Arg2, Total11);
      end else begin
        Total11 := UpdateCrc(Arg2, Num14);
      end;
    end;
  end;
end;
{ Send block check. }
procedure SendBlockCheck(Arg: pointer);
var
  Val61: byte;
  Val62: byte absolute Val61;
begin
  with PFields10(Arg)^ do begin
    with PFields11(Addr)^ do begin
      if Val5<>0 then begin
        Total11 := not Total11;
        for Val62 := 1 to 4 do begin
          DispatchApZmodem2(Arg, Buf223[Val62]);
        end;
      end else begin
        UpdateBlockCheck(Arg, 0);
        UpdateBlockCheck(Arg, 0);
        DispatchApZmodem2(Arg, Val20);
        DispatchApZmodem2(Arg, Val21);
      end;
    end;
  end;
end;
{ Verify block check. }
function VerifyBlockCheck(Arg: pointer): byte;
var
  Arg5: array[1..2] of byte;
begin
  with PFields12(Arg)^ do begin
    with PFields13(Addr)^ do begin
      VerifyBlockCheck := 0;
      if Val5<>0 then begin
        if Total11<>(-558161693) then begin
          exit;
        end;
      end else begin
        UpdateBlockCheck(Arg, 0);
        UpdateBlockCheck(Arg, 0);
        if Total11<>0 then begin
          exit;
        end;
      end;
    end;
  end;
  VerifyBlockCheck := 1;
end;
{ Check the result of the port operation. }
procedure ApZmodemSetStatus2(Arg: pointer);
var
  Buf253: array[1..2] of byte;
  Num27: word absolute Buf253;
  Buf252: array[1..2] of byte;
  Num28: word absolute Buf252;
begin
  with PFields14(Arg)^ do begin
    with PFields15(Addr)^ do begin
      Num28 := OutBuffUsed(PLongAt0(PLongAt0(longint(Arg))^)^);
      if Num28>Num8 then begin
        Num27 := (Num28 div Num8) * Num9;
        dec(Total12, Num28 - Num27);
      end;
      FlushOutBuffer(Total13);
      PutString(Addr2, #24#24#24#24#24#24#24#24#8#8#8#8#8#8#8#8#8#8);
      DrainOutBuffer(Addr2, 1);
      SetPortStatus(9902);
    end;
  end;
end;
{ Call the Zmodem transfer state. }
procedure RunApZmodem(Arg: pointer);
var
  Arg5: array[1..2] of byte;
begin
  with PFields16(Arg)^ do begin
    with PFields17(Addr)^ do begin
      ApZmodemSetStatus2(Arg);
      FaxCAddr3View(Total13, 9902);
    end;
  end;
end;
{ Return the Zmodem transfer state. }
function GetApZmodem(Arg: pointer): byte;
var
  Arg5: array[1..8] of byte;
begin
  if (PFieldAt121(PLongAt0(PLongAt0(longint(Arg))^)^)^.v)<>0 then begin
    RunApZmodem(Arg);
    GetApZmodem := 1;
  end else begin
    GetApZmodem := 0;
  end;
end;
{ Check the result of the port operation. }
procedure ApZmodemSetStatus7(Arg: pointer; var Arg2);
begin
  with PFields18(Arg)^ do begin
    with PFields19(Addr)^ do begin
      repeat
        if UIAddr3View(Total13)<>0 then begin
          InfoAddrView(Total13, @Arg2);
        end else begin
          SetPortStatus(2922);
        end;
      until (not (byte(Arg2) in [17, 19])) or (PortStatus<>0);
      byte(Arg2) := byte(Arg2) and 127;
      if byte(Arg2)=24 then begin
        inc(Val22);
        if Val22>=5 then begin
          FaxCAddr3View(Total13, 9902);
        end;
      end else begin
        Val22 := 0;
      end;
    end;
  end;
end;
{ Start the timeout. }
procedure ApZmodemStartTimer(Arg: pointer);
var
  Buf253: array[1..2] of byte;
  Num27: word absolute Buf253;
  Buf254: array[1..8] of byte;
  Val63: byte absolute Buf254;
  Temp20: TByteArray8 absolute Buf254;
begin
  with PFields20(Arg)^ do begin
    with PFields21(Addr)^ do begin
      Num27 := 1;
      while Buf224[Num27]<>0 do begin
        case Buf224[Num27] of
          221: begin
            KeysAddrView(Total13);
          end;
          222: begin
            NewTimer(Val63, 18);
            repeat
            until TimerExpired(Temp20)<>0;
          end;
          else begin
            UIAddr2View(Total13, Buf224[Num27]);
            if PortStatus<>0 then begin
              exit;
            end;
          end;
        end;
        inc(Num27);
      end;
    end;
  end;
end;
{ Put char hex. }
procedure PutCharHex(Arg: pointer; Arg2: byte);
begin
  with PFields22(PPointerAt0(longint(Arg))^)^ do begin
    UIAddr2View(Total14, ZmodemHexBuffer[Arg2 shr 4]);
    UIAddr2View(Total14, ZmodemHexBuffer[Arg2 and 15]);
  end;
end;
{ Process the Zmodem transfer state. }
procedure ProcessApZmodem(Arg: pointer; Arg2: byte);
var
  Val61: byte;
  Val62: byte absolute Val61;
  Buf253: byte;
  Val64: byte absolute Buf253;
  Num27: word absolute Buf253;
  Val65: byte;
  Val66: byte absolute Val65;
  Buf252: byte;
  Val60: byte absolute Buf252;
  Val67: byte;
  Val68: byte absolute Val67;
begin
  with PFields23(Arg)^ do begin
    with PFields24(Addr)^ do begin
      Val68 := Val5;
      Val5 := 0;
      Total11 := 0;
      PutString(Addr2, '**'#24'B');
      PutCharHex(Arg, Arg2);
      UpdateBlockCheck(Arg, Arg2);
      for Val66 := 0 to 3 do begin
        PutCharHex(Arg, Buf225[Val66]);
        UpdateBlockCheck(Arg, Buf225[Val66]);
      end;
      UpdateBlockCheck(Arg, 0);
      UpdateBlockCheck(Arg, 0);
      Num27 := Num14;
      PutCharHex(Arg, Val62);
      PutCharHex(Arg, Val64);
      UIAddr2View(Total13, 13);
      Val60 := 138;
      UIAddr2View(Total13, Val60);
      if (Arg2<>8) and (Arg2<>3) then begin
        UIAddr2View(Total13, 17);
      end;
    end;
    Val23 := Arg2;
    Val5 := Val68;
  end;
end;
{ Check the result of the port operation. }
procedure ApZmodemSetStatus8(Arg: pointer; var Arg2);
label Branch;
begin
  with PFields25(Arg)^ do begin
    with PFields26(Addr)^ do begin
      Val24 := 0;
      if Val12<>0 then begin
        goto Branch;
      end;
      InfoAddrView(Total13, @Arg2);
      case byte(Arg2) of
        17, 19, 145, 147: begin
          Val24 := 1;
          exit;
        end;
        24: begin
          inc(Val22);
          if Val22>5 then begin
            FaxCAddr3View(Total13, 9902);
            exit;
          end;
        end;
        else begin
          Val22 := 0;
          exit;
        end;
      end;
      Branch: ;
      if UIAddr3View(Total13)<>0 then begin
        Val12 := 0;
        InfoAddrView(Total13, @Arg2);
        if byte(Arg2)=24 then begin
          inc(Val22);
          if Val22=5 then begin
            FaxCAddr3View(Total13, 9902);
          end;
        end else begin
          Val22 := 0;
          case byte(Arg2) of
            104: begin
              SetPortStatus(9925);
            end;
            105: begin
              SetPortStatus(9928);
            end;
            106: begin
              SetPortStatus(9927);
            end;
            107: begin
              SetPortStatus(9926);
            end;
            108: begin
              byte(Arg2) := 127;
            end;
            109: begin
              byte(Arg2) := 255;
            end;
            else begin
              byte(Arg2) := byte(Arg2) xor 64;
            end;
          end;
        end;
      end else begin
        Val12 := 1;
      end;
    end;
  end;
end;
{ Call the Zmodem transfer state. }
procedure RunApZmodem3(Arg: pointer; var Arg2);
label Branch2;
  { Locate the text in the string. }
  function ApZmodemFindText: byte;
  var
    Val69: byte;
    Val70: byte absolute Val69;
    Val71: byte;
    Val72: byte absolute Val71;
  begin
    with PFields27(Arg)^ do begin
      with PFields28(Addr)^ do begin
        ApZmodemFindText := 0;
        InfoAddrView(Total13, @Val72);
        if Val72=24 then begin
          inc(Val22);
          if Val22>=5 then begin
            FaxCAddr3View(Total13, 9902);
            exit;
          end;
        end else begin
          Val22 := 0;
        end;
        Val70 := pos(chr(Val72), ZmodemHexView);
      end;
    end;
    if Val70<>0 then begin
      dec(Val70);
    end;
    if Val70<>0 then begin
      ApZmodemFindText := Val70;
    end else begin
      ApZmodemFindText := 0;
    end;
  end;
begin
  with PFields29(Arg)^ do begin
    with PFields30(Addr5)^ do begin
      if Val25<>0 then begin
        goto Branch2;
      end;
      Val26 := ApZmodemFindText shl 4;
      Branch2: ;
      if UIAddr3View(Total15)<>0 then begin
        Val25 := 0;
        Val26 := Val26 + ApZmodemFindText;
        byte(Arg2) := Val26;
      end else begin
        Val25 := 1;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
function ApZmodemCheckStatus(Arg: pointer): byte;
var
  Buf253: byte;
  Val64: byte absolute Buf253;
begin
  with PFields31(Arg)^ do begin
    with PFields32(Addr)^ do begin
      ApZmodemCheckStatus := 0;
      if UIAddr3View(Total13)<>0 then begin
        RunApZmodem3(Arg, Val64);
        if (Val13=0) and (PortStatus<>9902) then begin
          if Val27=0 then begin
            Total11 := 0;
          end;
          Val5 := 0;
          UpdateBlockCheck(Arg, Val64);
          case Temp2 of
            0: begin
              Val28 := Val64;
            end;
            1..4: begin
              Buf227[Temp2 - 1] := Val64;
            end;
            5: begin
            end;
            6: begin
              if VerifyBlockCheck(Arg)=0 then begin
                FaxCAddr3View(Total13, 19915);
                inc(Num15);
                Val29 := 0;
              end else begin
                ApZmodemCheckStatus := 1;
              end;
            end;
          end;
          inc(Val27);
        end;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
function ApZmodemCheckStatus2(Arg: pointer; Arg2: byte): byte;
var
  Buf253: byte;
  Val64: byte absolute Buf253;
begin
  with PFields33(Arg)^ do begin
    with PFields34(Addr)^ do begin
      ApZmodemCheckStatus2 := 0;
      if UIAddr3View(Total13)<>0 then begin
        ApZmodemSetStatus8(Arg, Val64);
        if (Val12<>0) or (Val24<>0) then begin
        end else begin
          if PortStatus<>9902 then begin
            if Val30=0 then begin
              Val5 := Arg2;
              if Val5<>0 then begin
                Total11 := -1;
              end else begin
                Total11 := 0;
              end;
            end;
            UpdateBlockCheck(Arg, Val64);
            case Temp3 of
              0: begin
                Val28 := Val64;
              end;
              1..4: begin
                Buf227[Temp3 - 1] := Val64;
              end;
              6: begin
                if Val5=0 then begin
                  if VerifyBlockCheck(Arg)=0 then begin
                    FaxCAddr3View(Total13, 19915);
                    inc(Num15);
                    Val29 := 0;
                  end else begin
                    ApZmodemCheckStatus2 := 1;
                  end;
                end;
              end;
              8: begin
                if VerifyBlockCheck(Arg)=0 then begin
                  FaxCAddr3View(Total13, 19915);
                  inc(Num15);
                  Val29 := 0;
                end else begin
                  ApZmodemCheckStatus2 := 1;
                end;
              end;
            end;
            inc(Val30);
          end;
        end;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApZmodemSetStatus3(Arg: pointer);
var
  Val61: byte;
  Val62: byte absolute Val61;
begin
  with PFields35(Arg)^ do begin
    with PFields36(Addr)^ do begin
      SetPortStatus(9938);
      while UIAddr3View(Total13)<>0 do begin
        case Val29 of
          0, 1, 2: begin
            ApZmodemSetStatus7(Arg, Val62);
            if PortStatus=9902 then begin
              exit;
            end;
          end;
        end;
        SetPortStatus(9938);
        case Val29 of
          0: begin
            if Val62=42 then begin
              Val29 := 1;
            end;
          end;
          1: begin
            case Val62 of
              42: begin
              end;
              24: begin
                Val29 := 2;
              end;
              else begin
                Val29 := 0;
              end;
            end;
          end;
          2: begin
            case Val62 of
              65: begin
                Val29 := 3;
                Val30 := 0;
                Val12 := 0;
                if ApZmodemCheckStatus2(Arg, 0)<>0 then begin
                  Val29 := 6;
                end;
              end;
              67: begin
                Val29 := 4;
                Val30 := 0;
                Val12 := 0;
                if ApZmodemCheckStatus2(Arg, 1)<>0 then begin
                  Val29 := 6;
                end;
              end;
              66: begin
                Val29 := 5;
                Val27 := 0;
                Val13 := 0;
                if ApZmodemCheckStatus(Arg)<>0 then begin
                  Val29 := 6;
                end;
              end;
              else begin
                Val29 := 0;
              end;
            end;
          end;
          3: begin
            if ApZmodemCheckStatus2(Arg, 0)<>0 then begin
              Val29 := 6;
            end;
          end;
          4: begin
            if ApZmodemCheckStatus2(Arg, 1)<>0 then begin
              Val29 := 6;
            end;
          end;
          5: begin
            if ApZmodemCheckStatus(Arg)<>0 then begin
              Val29 := 6;
            end;
          end;
        end;
        if Val29=6 then begin
          SetPortStatus(9937);
          case Val23 of
            9, 3, 10, 11: begin
              Total8 := Total16;
            end;
          end;
          Val23 := Val28;
          exit;
        end;
        if (PortStatus<>0) and (PortStatus<>9938) then begin
          exit;
        end;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
function ApZmodemSetStatus9(Arg: pointer; var Arg2; var Arg3; var Arg4): byte;
var
  Buf253: byte;
  Val64: byte absolute Buf253;
begin
  with PFields37(Arg)^ do begin
    with PFields38(Addr)^ do begin
      ApZmodemSetStatus9 := 0;
      while UIAddr3View(Total13)<>0 do begin
        if (Num16=0) and (Val31=0) then begin
          if Val5<>0 then begin
            Total11 := -1;
          end else begin
            Total11 := 0;
          end;
        end;
        ApZmodemSetStatus8(Arg, Val64);
        if (Val12<>0) or (Val24<>0) then begin
          exit;
        end;
        if PortStatus=9902 then begin
          exit;
        end;
        UpdateBlockCheck(Arg, Val64);
        case Val31 of
          0: begin
            case PortStatus of
              0: begin
                inc(Num16);
                if Num16>Num8 then begin
                  FaxCAddr3View(Total13, 19907);
                  inc(Num15);
                  inc(Num18);
                  ApZmodemSetStatus9 := 1;
                  exit;
                end;
                TByteArray2Form2(Arg2)[Num16] := Val64;
              end;
              9925, 9928, 9927, 9926: begin
                Val31 := 1;
                Val32 := 0;
                Num17 := PortStatus;
              end;
              9902: begin
                exit;
              end;
              else begin
                inc(Num16);
                if Num16>Num8 then begin
                  FaxCAddr3View(Total13, 19907);
                  inc(Num15);
                  inc(Num18);
                  ApZmodemSetStatus9 := 1;
                  exit;
                end;
                TByteArray2Form2(Arg2)[Num16] := Val64;
              end;
            end;
          end;
          1: begin
            inc(Val32);
            if ((Val5<>0) and (Val32=4)) or ((Val5=0) and (Val32=2)) then begin
              if VerifyBlockCheck(Arg)=0 then begin
                inc(Num18);
                inc(Num15);
                FaxCAddr3View(Total13, 19915);
              end else begin
                SetPortStatus(Num17);
              end;
              ApZmodemSetStatus9 := 1;
              exit;
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Convert the text to a number. }
procedure ApZmodemParseNumber(Arg: pointer);
var
  Buf253: array[1..2] of byte;
  Num27: word absolute Buf253;
  Buf255: array[1..256] of byte;
  Buf256: array[0..1] of byte absolute Buf255;
  Val73: byte absolute Buf255;
  Temp21: string absolute Buf255;
  Buf257: array[1..2] of byte;
  Val74: byte absolute Buf257;
  Idx: integer absolute Buf257;
  Buf258: array[1..2] of byte;
  Idx2: integer absolute Buf258;
  Num29: word absolute Buf258;
  Buf259: array[1..68] of byte;
  Temp22: TStr67 absolute Buf259;
  Val75: array[1..8] of byte;
  Val76: byte;
  Temp23: string absolute Val76;
  Temp24: TStr8 absolute Val76;
  Buf260: array[1..5] of byte;
  Temp25: string absolute Buf260;
  Temp26: TStr4 absolute Buf260;
begin
  with PFields39(Arg)^ do begin
    with PFields40(Addr)^ do begin
      Num27 := 1;
      while ((POctetAt0(Total17)^[Num27])<>0) and (Num27<255) do begin
        Buf256[Num27] := POctetAt0(Total17)^[Num27];
        inc(Num27);
      end;
      Val73 := Num27 - 1;
      for Idx := 1 to Val73 do begin
        if Buf256[Idx]=47 then begin
          Buf256[Idx] := 92;
        end;
        Buf256[Idx] := CountryUpper(Buf256[Idx]);
      end;
      Temp4 := Temp21;
      if FlagIsSet(Num13, 2)=0 then begin
        fsplit(Temp5, Temp22, Temp24, Temp26);
        Temp4 := GetStrCase(Temp6)+Temp23+Temp25;
      end;
      Idx := 1;
      inc(Num27);
      while ((POctetAt0(Total17)^[Num27])<>0) and ((POctetAt0(Total17)^[Num27])<>32) and (Idx<=255) do begin
        Buf256[Idx] := POctetAt0(Total17)^[Num27];
        inc(Idx);
        inc(Num27);
      end;
      dec(Idx);
      Val73 := Val74;
      if Val73=0 then begin
        Total18 := 0;
      end else begin
        val(Temp21, Total18, Idx2);
        if Num29<>0 then begin
          Total18 := 0;
        end;
      end;
      Total19 := Total18;
      Total12 := 0;
      Idx := 1;
      inc(Num27);
      while ((POctetAt0(Total17)^[Num27])<>0) and ((POctetAt0(Total17)^[Num27])<>32) and (Idx<=255) do begin
        Buf256[Idx] := POctetAt0(Total17)^[Num27];
        inc(Idx);
        inc(Num27);
      end;
      dec(Idx);
      Val73 := Val74;
      Temp21 := TrimZeros(Temp21);
      if Val73=0 then begin
        Total10 := CurrentTimeStamp;
      end else begin
        Total10 := OctalStr2Long(Temp21);
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApZmodemAssignFile(var Arg);
var
  Buf253: array[1..2] of byte;
  Num27: word absolute Buf253;
  Val65: byte;
  Val66: byte absolute Val65;
  Val75: byte;
  Buf261: array[1..2] of byte;
  Val77: byte;
  Total28: longint absolute Val77;
  Val78: byte;
  Buf262: array[1..6] of byte;
  Val79: byte;
  Total29: longint absolute Val79;
  Val80: byte;
  Val81: byte absolute Val80;
  Val82: byte;
  Val83: byte absolute Val82;
  Val84: byte;
  Buf263: array[1..2] of byte;
  Val85: byte;
  Total30: longint absolute Val85;
  Val86: byte;
  Buf264: array[1..2] of byte;
  Val87: byte;
  Total31: longint absolute Val87; label Branch3;
begin
  with TFields41(Arg) do begin
    with PFields42(Addr)^ do begin
      SetPortStatus(0);
      Val83 := byte((Val9 and 128)=128);
      Val81 := Val9 and 7;
      if Val7<>0 then begin
        Val33 := Val33 or 3;
      end;
      assign(Temp7, Temp5);
      reset(Temp7, 1);
      Num27 := ioresult;
      if (Num27<>0) and (Num27<>2) then begin
        FaxCAddr3View(Total13, Num27 + 0);
      end else begin
        Val66 := byte(Num27=0);
        if Val66<>0 then begin
          Total28 := filesize(Temp7);
          getftime(Val34, Total29);
          Total29 := ApAbsPclUnpackDate(Total29);
        end;
        close(Temp7);
        if ioresult=0 then begin
        end;
        if (Val66<>0) and (Total18>Total28) and ((Val33 and 3)=3) then begin
          Total30 := Total28;
          Total31 := Total28;
          Total20 := Total28;
        end else begin
          Total20 := 0;
          if (Val83<>0) and (Val66=0) then begin
            SetPortStatus(9932);
            goto Branch3;
          end;
          Total30 := 0;
          Total31 := 0;
          case Val81 of
            1: begin
              if (Val66<>0) and (Total10<=Total29) and (Total18<=Total28) then begin
                SetPortStatus(9933);
                goto Branch3;
              end;
            end;
            3: begin
              if Val66<>0 then begin
                Total30 := Total28;
              end;
            end;
            4: begin
            end;
            6: begin
              if (Val66<>0) and (Total10=Total29) and (Total18=Total28) then begin
                SetPortStatus(9933);
                goto Branch3;
              end;
            end;
            7: begin
              if Val66<>0 then begin
                SetPortStatus(9933);
                goto Branch3;
              end;
            end;
            2, 5: begin
              if (Val66<>0) and (Total10<=Total29) then begin
                SetPortStatus(9933);
                goto Branch3;
              end;
            end;
          end;
        end;
        assign(Temp7, Temp5);
        if Total30=0 then begin
          rewrite(Temp7, 1);
        end else begin
          reset(Temp7, 1);
          seek(Temp7, Total30);
        end;
        Num27 := ioresult;
        if Num27<>0 then begin
          FaxCAddr3View(Total13, Num27 + 0);
        end else begin
          Total9 := Total31;
          Total21 := Total31;
          Total22 := Total31;
          Total23 := Total21 + 8192;
          Val18 := 1;
          exit;
        end;
      end;
      Branch3: ;
      close(Temp7);
    end;
  end;
  if ioresult<>0 then begin
  end;
end;
{ Write the buffered data. }
procedure ApZmodemWriteBlock(var Arg);
var
  Buf253: array[1..2] of byte;
  Num27: word absolute Buf253;
  Buf252: array[1..2] of byte;
  Num28: word absolute Buf252;
  Buf265: array[1..2] of byte;
  Num30: word absolute Buf265;
  Buf254: array[1..4] of byte;
  Total32: longint absolute Buf254;
begin
  with TFields43(Arg) do begin
    with PFields44(Addr)^ do begin
      if Val18<>0 then begin
        Num27 := Total9 - Total21;
        blockwrite(Temp7, Addr6^, Num27, Num28);
        Num30 := ioresult;
        if (Num30<>0) or (Num27<>Num28) then begin
          FaxCAddr3View(Total13, Num30 + 0);
        end;
        if XferFlag5=0 then begin
          Total32 := ApAbsPclPackDate(Total10);
          setftime(Val34, Total32);
        end;
        close(Temp7);
        if ioresult<>0 then begin
        end;
        Val18 := 0;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApZmodemSetStatus4(Arg: pointer);
var
  Val75: array[1..2] of byte;
  Val65: byte;
  Val66: byte absolute Val65;
begin
  with PFields45(Arg)^ do begin
    with PFields46(Addr)^ do begin
      Val66 := Temp8(longint(Arg), @Addr7^, Num16);
      if Val66<>0 then begin
        Num19 := PortStatus;
        ApZmodemSetStatus2(Arg);
        SetPortStatus(Num19);
      end else begin
        inc(Total9, Num16);
        dec(Total19, Num16);
        inc(Total12, Num16);
        Total24 := ElapsedTime(Temp9);
      end;
    end;
  end;
end;
{ Start the timeout. }
procedure ApZmodemSetStatus5(Arg: pointer);
begin
  with PFields47(Arg)^ do begin
    with PFields48(Addr)^ do begin
      POctetAt107(Total13)^.v := 1;
      Val37 := 0;
      ResetStatus(Arg);
      ShowFirstStatus(Arg);
      NewTimer(Val38, Num20);
      FlushInBuffer(Total13);
    end;
    Val35 := 1;
    Val36 := 17;
    Val29 := 0;
    Num19 := 0;
  end;
  SetPortStatus(0);
end;
{ Check for timeout. }
function ApZmodemSetStatusFile(Arg: pointer): byte;
var
  Val75: byte;
  Val65: byte;
  Val66: byte absolute Val65;
  Buf252: byte;
  Val60: byte absolute Buf252;
  Val67: byte;
  Val68: byte absolute Val67; label Branch4;
begin
  with PFields49(Arg)^ do begin
    with PFields50(Addr)^ do begin
      SetPortStatus(Num19);
      if (Num19<>9902) and (GetApZmodem(Arg)<>0) then begin
        SetPortStatus(9902);
        Val36 := 32;
      end;
      if (Val47<>0) or (TimerExpired(Temp11)<>0) then begin
        ApAbsPclSetStatus5(Arg, 0, 0);
        NewTimer(Val38, Num20);
        Val47 := 0;
      end;
      if Val36 in [19, 25, 28] then begin
        if UIAddr3View(Total13)<>0 then begin
          ApZmodemSetStatus3(Arg);
          if PortStatus=9902 then begin
            Val36 := 32;
          end;
        end else begin
          if TimerExpired(Temp10)<>0 then begin
            SetPortStatus(2923);
          end else begin
            SetPortStatus(9938);
          end;
        end;
      end;
      case Val36 of
        17: begin
          if ZmodFlag5<>0 then begin
            writeln(output, 'Request file');
          end;
          Val22 := 0;
          Total25 := 0;
          Val39 := 39;
          NewTimer(Val40, ZmodFlag4);                                   { Start the timeout. }
          Val36 := 18;
        end;
        18: begin
          if TimerExpired(Temp10)<>0 then begin
            ProcessApZmodem(Arg, Val35);
            Val36 := 19;
            Val29 := 0;
            NewTimer(Val40, Num11);
          end;
        end;
        22: begin
          if UIAddr3View(Total13)<>0 then begin
            if ApZmodemSetStatus9(Arg, Addr7^, Val66, Val60)<>0 then begin
              if PortStatus=9915 then begin
                Val36 := 17;
              end else begin
                Val36 := 21;
              end;
            end else begin
              if PortStatus=9902 then begin
                Val36 := 32;
              end;
            end;
          end else begin
            if TimerExpired(Temp10)<>0 then begin
              inc(Num18);
              if Num18<Num21 then begin
                ProcessApZmodem(Arg, 6);
                NewTimer(Val40, Num11);                                 { Start the timeout. }
                Val36 := 19;
                Val29 := 0;
              end else begin
                Val36 := 34;
              end;
            end;
          end;
        end;
        21: begin
          move(Addr7^, Val8, 32);
          ProcessApZmodem(Arg, 3);
          Val36 := 19;
          NewTimer(Val40, Num11);
        end;
        19: begin
          case PortStatus of
            9937: begin
              if ZmodFlag5<>0 then begin
                writeln(output, 'Wait file ');
              end;
              case Val28 of
                0: begin
                  Val36 := 17;
                end;
                4: begin
                  Val33 := Val41;
                  Val42 := Val43;
                  if Val10=0 then begin
                    Val9 := Val44;
                  end;
                  if Val9=0 then begin
                    Val9 := 5;
                  end;
                  Val36 := 20;
                  Num18 := 0;
                  Num16 := 0;
                  Val31 := 0;
                  NewTimer(Val40, Num11);                               { Start the timeout. }
                end;
                2: begin
                  Num18 := 0;
                  Num16 := 0;
                  Val31 := 0;
                  NewTimer(Val40, Num11);
                  Val36 := 22;
                end;
                17: begin
                  Total25 := diskfree(0);
                  ProcessApZmodem(Arg, 3);
                end;
                18: begin
                  ProcessApZmodem(Arg, 6);
                end;
                15, 8: begin
                  Val36 := 30;
                  Num18 := 0;
                end;
              end;
              NewTimer(Val40, Num11);
            end;
            9938: begin
            end;
            9915, 2923: begin
              inc(Num18);
              if Num18<Num21 then begin
                Val36 := 17;
              end else begin
                FaxCAddr3View(Total13, 19934);
                Val36 := 34;
              end;
            end;
          end;
        end;
        20: begin
          if UIAddr3View(Total13)<>0 then begin
            if ApZmodemSetStatus9(Arg, Addr7^, Val66, Val60)<>0 then begin
              if PortStatus=9915 then begin
                Val36 := 17;
              end else begin
                Val36 := 24;
              end;
            end else begin
              if PortStatus=9902 then begin
                Val36 := 32;
              end;
            end;
          end else begin
            if TimerExpired(Temp10)<>0 then begin
              inc(Num18);
              if Num18<Num21 then begin
                ProcessApZmodem(Arg, 6);
                NewTimer(Val40, Num11);                                 { Start the timeout. }
              end else begin
                Val36 := 34;
              end;
            end;
          end;
        end;
        24: begin
          if ZmodFlag5<>0 then begin
            writeln(output, 'Start file');
          end;
          ApZmodemParseNumber(Arg);
          Temp12(longint(Arg), 0);
          if (Temp13(longint(Arg)))=0 then begin
            Val35 := 5;
            Temp12(longint(Arg), 3);
            Val36 := 17;
            SetPortStatus(9933);
            Val47 := 1;
            goto Branch4;
          end;
          Temp14(longint(Arg));
          case PortStatus mod 10000 of
            0: begin
            end;
            9933, 9932: begin
              Val35 := 5;
              Temp12(longint(Arg), 3);
              Val36 := 17;
              Val47 := 1;
              goto Branch4;
            end;
            else begin
              Num19 := PortStatus;
              ApZmodemSetStatus2(Arg);
              SetPortStatus(Num19);
              Val36 := 32;
              goto Branch4;
            end;
          end;
          Val36 := 23;
          Val47 := 1;
          Val45 := 1;
        end;
        23: begin
          if ZmodFlag5<>0 then begin
            writeln(output, 'Synchronize');
          end;
          FlushInBuffer(Total13);
          NewTimer(Val40, Num11);                                       { Start the timeout. }
          Total25 := Total9;
          ProcessApZmodem(Arg, 9);
          Total19 := Total18 - Total9;
          Total12 := Total9;
          if Val45<>0 then begin
            Val45 := 0;
            NewTimer(Val48, 1);
          end;
          Val36 := 25;
          Val29 := 0;
        end;
        25: begin
          case PortStatus of
            9937: begin
              case Val28 of
                10: begin
                  if Total9<>Total8 then begin
                    inc(Num18);
                    inc(Num15);
                    if Num18>ZmodNum3 then begin
                      ApZmodemSetStatus2(Arg);
                      FaxCAddr3View(Total13, 9920);
                      Val36 := 32;
                      goto Branch4;
                    end;
                    ApZmodemStartTimer(Arg);
                    Val36 := 23;
                  end else begin
                    Num18 := 0;
                    Val36 := 26;
                    Num16 := 0;
                    Val31 := 0;
                    NewTimer(Val40, Num11);                             { Start the timeout. }
                  end;
                end;
                6: begin
                  Total24 := ElapsedTime(Temp9);
                  inc(Num15);
                  inc(Num18);
                  if Num18>ZmodNum3 then begin
                    ApZmodemSetStatus2(Arg);
                    FaxCAddr3View(Total13, 9920);
                    Val36 := 32;
                  end else begin
                    Val36 := 23;
                  end;
                end;
                4: begin
                  Val36 := 23;
                end;
                11: begin
                  PField(Total14)^.v := 1;
                  Total24 := ElapsedTime(Temp9);
                  SetPortStatus(9908);
                  Val36 := 29;
                end;
                else begin
                  inc(Num15);
                  inc(Num18);
                  if Num18>ZmodNum3 then begin
                    ApZmodemSetStatus2(Arg);
                    FaxCAddr3View(Total13, 9920);
                    Val36 := 32;
                    goto Branch4;
                  end;
                  ApZmodemStartTimer(Arg);
                  Val36 := 23;
                end;
              end;
            end;
            9938: begin
            end;
            9915, 2923: begin
              if ZmodFlag5<>0 then begin
                writeln(output, 'Request file');
              end;
              inc(Num18);
              inc(Num15);
              if Num18>Num21 then begin
                FaxCAddr3View(Total13, 9934);
                Val36 := 32;
              end else begin
                Val36 := 23;
              end;
            end;
          end;
        end;
        26: begin
          if UIAddr3View(Total13)<>0 then begin
            NewTimer(Val40, Num11);                                     { Start the timeout. }
            if ZmodFlag<>0 then begin
              if ZmodFlag5<>0 then begin
                writeln(output, 'Skip file');
              end;
              Temp12(longint(Arg), 3);
              ProcessApZmodem(Arg, 5);
              Temp15(longint(Arg));
              ZmodFlag := 0;
              Val36 := 17;
              FlushInBuffer(Total13);
            end else begin
              if ApZmodemSetStatus9(Arg, Addr7^, Val66, Val60)<>0 then begin
                if ZmodFlag5<>0 then begin
                  writeln(output, 'Received block');
                end;
                Num19 := PortStatus;
                case PortStatus of
                  9902: begin
                    Val36 := 32;
                  end;
                  9926: begin
                    ApZmodemSetStatus4(Arg);
                    if PortStatus=0 then begin
                      Total25 := Total9;
                      ProcessApZmodem(Arg, 3);
                      Val36 := 25;
                      Val29 := 0;
                    end else begin
                      Val36 := 32;
                    end;
                  end;
                  9927: begin
                    ApZmodemSetStatus4(Arg);
                    if PortStatus=0 then begin
                      Total25 := Total9;
                      ProcessApZmodem(Arg, 3);
                    end else begin
                      Val36 := 32;
                    end;
                  end;
                  9928: begin
                    ApZmodemSetStatus4(Arg);
                    if PortStatus<>0 then begin
                      Val36 := 32;
                    end;
                  end;
                  9925: begin
                    ApZmodemSetStatus4(Arg);
                    if PortStatus=0 then begin
                      Val36 := 28;
                      Val29 := 0;
                      Num18 := 0;
                    end else begin
                      Val36 := 32;
                    end;
                  end;
                  else begin
                    if Num18<ZmodNum3 then begin
                      ApZmodemStartTimer(Arg);
                      Val36 := 23;
                    end else begin
                      FaxCAddr3View(Total13, 9929);
                      Val36 := 32;
                    end;
                  end;
                end;
                if PortStatus<>0 then begin
                  SetPortStatus(Num19);
                end;
                Val47 := 1;
                Num16 := 0;
                Val31 := 0;
              end else begin
                if PortStatus=9902 then begin
                  Val36 := 32;
                end;
              end;
            end;
          end else begin
            if TimerExpired(Temp10)<>0 then begin
              inc(Num18);
              if Num18<ZmodNum3 then begin
                ApZmodemStartTimer(Arg);
                inc(Num15);
                inc(Num18);
                Val36 := 23;
              end else begin
                Val36 := 32;
              end;
            end;
          end;
        end;
        28: begin
          case PortStatus of
            9937: begin
              if Val28 in [11] then begin
                PField(Total14)^.v := 1;
                Total24 := ElapsedTime(Temp9);
                SetPortStatus(9908);
                ApAbsPclSetStatus5(Arg, 0, 0);
                Num19 := PortStatus;
                Temp15(longint(Arg));
                SetPortStatus(Num19);
                if PortStatus=9908 then begin
                  Temp12(longint(Arg), 1);
                end else begin
                  Temp12(longint(Arg), 2);
                end;
                Val36 := 17;
              end else begin
                inc(Num15);
                inc(Num18);
                if Num18>ZmodNum3 then begin
                  ApZmodemSetStatus2(Arg);
                  FaxCAddr3View(Total13, 9920);
                  Val36 := 32;
                  goto Branch4;
                end;
                ApZmodemStartTimer(Arg);
                Val36 := 23;
              end;
            end;
            9938: begin
            end;
            9915, 2923: begin
              inc(Num18);
              inc(Num15);
              if Num18>Num21 then begin
                FaxCAddr3View(Total13, 9934);
                Val36 := 32;
              end else begin
                Val36 := 23;
              end;
            end;
          end;
        end;
        29: begin
          if Total9=Total8 then begin
            if ZmodFlag5<>0 then begin
              writeln(output, 'End of file');
            end;
            Temp15(longint(Arg));
            SetPortStatus(Num19);
            if PortStatus=9908 then begin
              Temp12(longint(Arg), 1);
            end else begin
              Temp12(longint(Arg), 2);
            end;
            Val36 := 17;
          end else begin
            Val36 := 23;
          end;
        end;
        30: begin
          Total25 := Total9;
          ProcessApZmodem(Arg, 8);
          Val36 := 31;
          NewTimer(Val40, Num7);                                        { Start the timeout. }
          Val46 := 0;
        end;
        31: begin
          if UIAddr3View(Total13)<>0 then begin
            InfoAddrView(Total13, @Val68);
            if Val68=79 then begin
              inc(Val46);
              if Val46=2 then begin
                Val36 := 34;
              end;
            end;
          end else begin
            if TimerExpired(Temp10)<>0 then begin
              inc(Num18);
              if Val14>Num18 then begin
                Val36 := 30;
              end else begin
                Val36 := 34;
              end;
            end;
          end;
        end;
        32: begin
          if ZmodFlag5<>0 then begin
            writeln(output, 'Receive error');
          end;
          if Val18<>0 then begin
            Num19 := PortStatus;
            Temp15(longint(Arg));
            SetPortStatus(Num19);
            Temp12(longint(Arg), 2);
          end;
          Val36 := 34;
          if OutBuffUsed(Total13)>0 then begin
            NewTimer(Val40, Num22);                                     { Start the timeout. }
            Val36 := 33;
          end else begin
            Val36 := 34;
          end;
        end;
        33: begin
          if (OutBuffUsed(Total13)=0) or (TimerExpired(Temp10)<>0) then begin
            Val36 := 34;
          end;
        end;
        34: begin
          ShowLastStatus(Arg);
          FlushInBuffer(Total13);
          POctetAt107(Total13)^.v := 0;
          Val36 := 35;
        end;
      end;
    end;
    Branch4: ;
    case Val36 of
      17, 21, 22, 23, 24, 27, 29, 30, 32, 34: begin
        ApZmodemSetStatusFile := 0;
      end;
      31, 18, 33, 19, 20, 25, 26, 28: begin
        ApZmodemSetStatusFile := 1;
      end;
      35: begin
        ApZmodemSetStatusFile := 2;
      end;
    end;
    if (PortStatus=9937) or (PortStatus=9938) then begin
      SetPortStatus(0);
    end;
    if Val29=6 then begin
      Val29 := 0;
    end;
    Num19 := PortStatus;
  end;
end;
{ Check the result of the port operation. }
procedure ApZmodemCheckStatus3(Arg: pointer);
var
  Val61: byte;
  Val62: byte absolute Val61;
begin
  with PFields51(Arg)^ do begin
    with PFields52(Addr)^ do begin
      ApZmodemSetStatus5(Arg);
      if PortStatus<>0 then begin
        exit;
      end;
      repeat
        Val62 := ApZmodemSetStatusFile(Arg);
        if Val62=1 then begin
          Temp16(longint(Arg));
        end;
      until Val62=2;
    end;
  end;
end;
{ Dispatch the Zmodem transfer state. }
procedure DispatchApZmodem2(Arg: pointer; Arg2: byte);
var
  Val61: byte;
  Val62: byte absolute Val61;
  Buf253: byte;
  Val64: byte absolute Buf253;
begin
  with PFields53(Arg)^ do begin
    with PFields54(Addr)^ do begin
      if (Arg2 and 17)=0 then begin
        Val49 := Arg2;
      end else begin
        Val62 := Arg2 and 127;
        Val64 := Val49 and 127;
        case Arg2 of
          17, 19, 16, 145, 147, 144, 24: begin
            UIAddr2View(Total13, 24);
            Val49 := Arg2 xor 64;
          end;
          else begin
            if (Val62=13) and (Val64=64) then begin
              UIAddr2View(Total13, 24);
              Val49 := Arg2 xor 64;
            end else begin
              Val49 := Arg2;
            end;
          end;
        end;
      end;
      UIAddr2View(Total13, Val49);
    end;
  end;
end;
{ Process the Zmodem transfer state. }
procedure ProcessApZmodem2(Arg: pointer; Arg2: byte);
var
  Buf253: array[1..2] of byte;
  Num27: word absolute Buf253;
begin
  with PFields55(Arg)^ do begin
    with PFields56(Addr)^ do begin
      Val5 := Val6;
      UIAddr2View(Total13, 42);
      UIAddr2View(Total13, 24);
      if Val5<>0 then begin
        UIAddr2View(Total13, 67);
        Total11 := -1;
      end else begin
        UIAddr2View(Total13, 65);
        Total11 := 0;
      end;
    end;
    DispatchApZmodem2(Arg, Arg2);
    UpdateBlockCheck(Arg, Arg2);
    for Num27 := 0 to 3 do begin
      DispatchApZmodem2(Arg, Buf225[Num27]);
      UpdateBlockCheck(Arg, Buf225[Num27]);
    end;
    SendBlockCheck(Arg);
    Val23 := Arg2;
  end;
end;
{ Return the Zmodem transfer state. }
function GetApZmodem3(Arg: pointer; Arg2: byte): TStr2;
var
  Val61: byte;
  Val62: byte absolute Val61;
  Buf253: byte;
  Val64: byte absolute Buf253;
begin
  with PFields57(Arg)^ do begin
    with PFields58(Addr)^ do begin
      if (Arg2 and 17)=0 then begin
        Val49 := Arg2;
      end else begin
        Val62 := Arg2 and 127;
        Val64 := Val49 and 127;
        case Arg2 of
          17, 19, 16, 145, 147, 144, 24: begin
            Val49 := Arg2 xor 64;
            GetApZmodem3 := #24+chr(Val49);
            exit;
          end;
          else begin
            if (Val62=13) and (Val64=64) then begin
              Val49 := Arg2 xor 64;
              GetApZmodem3 := #24+chr(Val49);
              exit;
            end else begin
              Val49 := Arg2;
            end;
          end;
        end;
      end;
      GetApZmodem3 := chr(Val49);
    end;
  end;
end;
{ Copy the data to the destination. }
procedure ApZmodemCopyData(Arg: pointer; var Arg2; Arg3: word);
var
  Buf253: array[1..2] of byte;
  Num27: word absolute Buf253;
  Buf252: array[1..2] of byte;
  Val60: byte absolute Buf252;
  Val67: byte;
  Val68: byte absolute Val67;
  Temp27: TStr2 absolute Val67;
begin
  with PFields59(Arg)^ do begin
    with PFields60(Addr)^ do begin
      if Val6<>0 then begin
        Val5 := 1;
        Total11 := -1;
      end else begin
        Val5 := 0;
        Total11 := 0;
      end;
      if Arg3>0 then begin
        Num23 := 1;
        Num27 := 1;
        repeat
          Temp27 := GetApZmodem3(Arg, TByteArray2Form2(Arg2)[Num27]);
          UpdateBlockCheck(Arg, TByteArray2Form2(Arg2)[Num27]);
          move(Val60, POctetAt0(Total26)^[Num23], Val68);
          inc(Num27);
          inc(Num23, Val68);
        until Num27>Arg3;
        dec(Num23);
      end else begin
        Num23 := 0;
      end;
    end;
  end;
end;
{ Set the Zmodem transfer state. }
procedure SetApZmodem3(Arg: pointer);
var
  Buf253: array[1..2] of byte;
  Val64: byte absolute Buf253;
begin
  with PFields61(Arg)^ do begin
    with PFields62(Addr)^ do begin
      if Num23<>0 then begin
        ApComCopyData(Addr2, Addr8^, Num23, Val64);
      end;
      UpdateBlockCheck(Arg, Val51);
      UIAddr2View(Total13, 24);
      UIAddr2View(Total13, Val51);
      SendBlockCheck(Arg);
      if Val51=107 then begin
        UIAddr2View(Total13, 17);
      end;
      inc(Total9, Num16);
      inc(Total12, Num16);
      dec(Total19, Num16);
      Val47 := 1;
    end;
  end;
end;
{ Set the Zmodem transfer state. }
procedure SetApZmodem4(Arg: pointer);
begin
  with PFields63(Arg)^ do begin
    with PFields64(Addr)^ do begin
      Num24 := Val52 + (Val43 shl 8);
      Val6 := byte((Val41 and 32)=32);
      if Val6<>0 then begin
        Val17 := 4;
      end else begin
        Val17 := 3;
      end;
    end;
  end;
end;
{ Copy the data to the destination. }
procedure ApZmodemCopyData2(Arg: pointer);
var
  Buf253: array[1..2] of byte;
  Num27: word absolute Buf253;
  Buf266: array[1..68] of byte;
  Temp28: TStr67 absolute Buf266;
  Val75: array[1..8] of byte;
  Val88: byte;
  Temp29: string absolute Val88;
  Temp30: TStr8 absolute Val88;
  Buf267: array[1..5] of byte;
  Temp31: string absolute Buf267;
  Temp32: TStr4 absolute Buf267;
  Buf261: array[1..254] of byte;
  Val76: byte;
  Buf268: array[1..2] of byte absolute Val76;
  Val89: byte absolute Val76;
  Val90: byte;
  Val91: byte absolute Val90;
  Temp33: string absolute Val90;
  Val92: byte;
  Val93: byte absolute Val92;
begin
  with PFields65(Arg)^ do begin
    with PFields66(Addr)^ do begin
      fillchar(Addr7^, 1024, 0);
      Temp4 := UpperText(Temp5);
      fsplit(Temp5, Temp28, Temp30, Temp32);
      if FlagIsSet(Num13, 1)<>0 then begin
        Temp33 := Temp5;
      end else begin
        Temp33 := Temp29+Temp31;
      end;
      Val93 := Val91;
      for Num27 := 1 to Val93 do begin
        Buf268[Num27] := LoCaseMac(Buf268[Num27]);
        if Buf268[Num27]=92 then begin
          Buf268[Num27] := 47;
        end;
      end;
      move(Val89, Addr7^, Val93);
      str(Total18, Temp33);
      move(Val89, POctetAt0(Total17)^[Val93 + 2], Val91);
      inc(Val93, byte(Val91 + 1));
      if Total10<>0 then begin
        Temp33 := ' '+OctalStr(ApAbsPclUnpackDate(Total10));
        move(Val89, POctetAt0(Total17)^[Val93 + 1], Val91);
        Val93 := (Val93 + Val91) + 1;
      end;
      Num16 := Val93;
      Total19 := Total18;
      Total12 := 0;
      Val47 := 1;
    end;
  end;
end;
{ Start the timeout. }
procedure ApZmodemSetStatus6(Arg: pointer);
begin
  with PFields67(Arg)^ do begin
    with PFields68(Addr)^ do begin
      Val55 := 1;
      Num25 := 0;
      POctetAt107(Total13)^.v := 1;
      Val29 := 0;
      ResetStatus(Arg);
      ShowFirstStatus(Arg);
      NewTimer(Val38, Num20);
      Val47 := 0;
    end;
    Val53 := 0;
    Val36 := 0;
    Val54 := 0;
    Num19 := 0;
  end;
  SetPortStatus(0);
end;
{ Check for timeout. }
function ApZmodemSetStatusFile2(Arg: pointer): byte;
var
  Val75: byte;
  Buf261: array[1..2] of byte;
  Val67: byte;
  Total33: longint absolute Val67;
  Val78: byte;
  Val77: byte;
  Num31: word absolute Val77; label Branch5;
begin
  with PFields69(Arg)^ do begin
    with PFields70(Addr)^ do begin
      SetPortStatus(Num19);
      if (PortStatus<>9902) and (GetApZmodem(Arg)<>0) then begin
        SetPortStatus(9902);
        Val36 := 14;
      end;
      if (Val47<>0) or (TimerExpired(Temp11)<>0) then begin
        if Val53<>0 then begin
          Total24 := ElapsedTime(Temp9);
        end;
        ApAbsPclSetStatus5(Arg, 0, 0);
        if Val36=10 then begin
          Num31 := ZmodNum;
        end else begin
          Num31 := Num20;
        end;
        NewTimer(Val38, Num31);                                         { Start the timeout. }
        Val47 := 0;
      end;
      case Val36 of
        1, 4, 11, 13, 7, 8: begin
          if UIAddr3View(Total13)<>0 then begin
            ApZmodemSetStatus3(Arg);
            if PortStatus=9902 then begin
              Val36 := 14;
            end;
          end else begin
            if TimerExpired(Temp10)<>0 then begin
              SetPortStatus(2923);
            end else begin
              SetPortStatus(9938);
            end;
          end;
        end;
      end;
      case Val36 of
        0: begin
          Val22 := 0;
          move(ZmodemReceive, Val8, 4);
          ApZmodemStartTimer(Arg);
          fillchar(Val8, 32, 0);
          Total25 := 0;
          ProcessApZmodem(Arg, 0);
          Num18 := 0;
          NewTimer(Val40, Num11);                                       { Start the timeout. }
          Val36 := 1;
          Val29 := 0;
        end;
        1: begin
          case PortStatus of
            9937: begin
              case Val28 of
                1: begin
                  SetApZmodem4(Arg);
                  Val36 := 2;
                end;
                14: begin
                  Total25 := Total16;
                  ProcessApZmodem(Arg, 3);
                end;
                18: begin
                  ProcessApZmodem(Arg, 6);
                end;
                0: begin
                end;
                else begin
                  ProcessApZmodem(Arg, 6);
                end;
              end;
            end;
            9938: begin
            end;
            9915, 2923: begin
              inc(Num18);
              inc(Num15);
              if Num18>Num21 then begin
                FaxCAddr3View(Total13, 9934);
                Val36 := 14;
              end else begin
                ProcessApZmodem(Arg, 0);
                NewTimer(Val40, Num11);                                 { Start the timeout. }
              end;
            end;
          end;
        end;
        2: begin
          if (Temp17(longint(Arg), @Val59))=0 then begin
            Val36 := 12;
            goto Branch5;
          end else begin
            Val54 := 1;
          end;
          Temp4 := UpperText(Temp5);
          Temp12(longint(Arg), 4);
          Temp18(longint(Arg));
          if PortStatus<>0 then begin
            ApZmodemSetStatus2(Arg);
            Val36 := 14;
            goto Branch5;
          end;
          NewTimer(Val48, 1);
          Val53 := 1;
          Total25 := 0;
          Val56 := Val9;
          if Val7<>0 then begin
            Val39 := 3;
          end;
          ApZmodemCopyData2(Arg);
          Val47 := 1;
          Val36 := 3;
        end;
        3: begin
          ProcessApZmodem2(Arg, 4);
          Val51 := 107;
          ApZmodemCopyData(Arg, Addr7^, Num16);
          SetApZmodem3(Arg);
          Total12 := 0;
          Total19 := 0;
          Num18 := 0;
          NewTimer(Val40, Num11);                                       { Start the timeout. }
          Val36 := 4;
          Val29 := 0;
        end;
        4: begin
          case PortStatus of
            9937: begin
              case Val28 of
                1: begin
                end;
                13: begin
                  Total33 := ApAbsPclReadBlock(Arg, Temp5, 0);
                  if PortStatus=0 then begin
                    Total25 := Total33;
                    ProcessApZmodem(Arg, 13);
                  end else begin
                    Val36 := 14;
                  end;
                end;
                5: begin
                  if ZmodFlag5<>0 then begin
                    writeln(output, 'Skip file');
                  end;
                  SetPortStatus(9930);
                  ApAbsPclSetStatus5(Arg, 0, 0);
                  SetPortStatus(0);
                  ApAbsPclCloseFile(Arg);
                  Temp12(longint(Arg), 7);
                  Val36 := 2;
                end;
                9: begin
                  if ZmodFlag5<>0 then begin
                    writeln(output, 'Position');
                  end;
                  Total9 := Total16;
                  Total12 := Total9;
                  Total20 := Total9;
                  Total19 := Total18 - Total12;
                  Val36 := 5;
                end;
              end;
            end;
            9938: begin
            end;
            9915, 2923: begin
              inc(Num18);
              inc(Num15);
              if Num18>Num21 then begin
                FaxCAddr3View(Total13, 2923);
                Val36 := 14;
              end else begin
                ProcessApZmodem2(Arg, 4);
                SetApZmodem3(Arg);
                NewTimer(Val40, Num11);                                 { Start the timeout. }
              end;
            end;
          end;
        end;
        5: begin
          if ZmodFlag5<>0 then begin
            writeln(output, 'Start transmit');
          end;
          Num26 := 0;
          Num18 := 0;
          Total25 := Total9;
          ProcessApZmodem2(Arg, 10);
          Val36 := 6;
        end;
        6: begin
          if Val11<>0 then begin
            inc(Num6);
            if Num6>4 then begin
              Val11 := 0;
              if ZmodemBlocksBuffer[Temp]>Num8 then begin
                Num8 := ZmodemBlocksBuffer[Temp];
              end;
            end;
          end;
          Num16 := Num8;
          Val57 := Temp19(longint(Arg), @Addr7^, @Val58);
          if PortStatus<>0 then begin
            Num19 := PortStatus;
            ApZmodemSetStatus2(Arg);
            SetPortStatus(Num19);
            Val36 := 14;
            goto Branch5;
          end;
          if Num24<>0 then begin
            inc(Num26, Num16);
          end;
          if Val57<>0 then begin
            Val51 := 104;
          end else begin
            if (Num24<>0) and (Num26>=Num24) then begin
              Val51 := 107;
            end else begin
              Val51 := 105;
            end;
          end;
          ApZmodemCopyData(Arg, Addr7^, Num16);
          Val36 := 7;
          NewTimer(Val40, Num22);                                       { Start the timeout. }
          Num18 := 0;
        end;
        7: begin
          case PortStatus of
            9938: begin
              if (Num23 + 30)<OutBuffFree(Total13) then begin
                if ZmodFlag5<>0 then begin
                  writeln(output, 'Transmit block');
                end;
                SetApZmodem3(Arg);
                if Val57<>0 then begin
                  Val36 := 9;
                  Num18 := 0;
                end else begin
                  if Val51=107 then begin
                    NewTimer(Val40, Num22);
                    Val36 := 8;
                  end else begin
                    Val36 := 6;
                  end;
                end;
                Val47 := 1;
              end;
            end;
            9937: begin
              case Val28 of
                16, 7: begin
                  FaxCAddr3View(Total13, 9902);
                  Val36 := 14;
                end;
                9: begin
                  if ZmodFlag5<>0 then begin
                    writeln(output, 'Position');
                  end;
                  inc(Num15);
                  Total9 := Total16;
                  Total12 := Total9;
                  Total19 := Total18 - Total12;
                  if Num8>256 then begin
                    Num8 := Num8 shr 1;
                  end;
                  Val11 := 1;
                  Num6 := 0;
                  FlushOutBuffer(Total13);
                  Val36 := 5;
                end;
                3: begin
                end;
                5, 1: begin
                end;
                else begin
                  if ZmodFlag5<>0 then begin
                    writeln(output, 'ZNak');
                  end;
                  ProcessApZmodem2(Arg, 6);
                end;
              end;
            end;
            9915: begin
              ProcessApZmodem2(Arg, 6);
            end;
            2923: begin
              if TimerExpired(Temp10)<>0 then begin
                FaxCAddr3View(Total13, 2921);
                Val36 := 14;
              end;
            end;
          end;
        end;
        8: begin
          case PortStatus of
            9937: begin
              case Val28 of
                16, 7: begin
                  FaxCAddr3View(Total13, 9902);
                  Val36 := 14;
                end;
                3: begin
                  Val36 := 5;
                end;
                9: begin
                  Total9 := Total16;
                  Total12 := Total9;
                  Total19 := Total18 - Total12;
                  inc(Num15);
                  if Num8>256 then begin
                    Num8 := Num8 shr 1;
                  end;
                  Val11 := 1;
                  Num6 := 0;
                  FlushOutBuffer(Total13);
                  Val36 := 5;
                end;
                else begin
                  ProcessApZmodem2(Arg, 6);
                end;
              end;
            end;
            9915, 2923: begin
              inc(Num15);
              if Num18>ZmodNum3 then begin
                Val36 := 14;
              end else begin
                Val36 := 5;
              end;
            end;
          end;
        end;
        9: begin
          Total25 := Total9;
          ProcessApZmodem2(Arg, 11);
          NewTimer(Val40, Num22);                                       { Start the timeout. }
          Val36 := 10;
          NewTimer(Val38, ZmodNum);
        end;
        10: begin
          if OutBuffUsed(Total13)=0 then begin
            Val36 := 11;
            Val29 := 0;
            NewTimer(Val40, Num7);
          end else begin
            if TimerExpired(Temp10)<>0 then begin
              SetPortStatus(2923);
              Val36 := 14;
            end;
          end;
        end;
        11: begin
          case PortStatus of
            9937: begin
              case Val28 of
                16, 7: begin
                  FaxCAddr3View(Total13, 9902);
                  Val36 := 14;
                end;
                9: begin
                  Total9 := Total16;
                  Total12 := Total9;
                  Total19 := Total18 - Total12;
                  if Num8>256 then begin
                    Num8 := Num8 shr 1;
                  end;
                  Val11 := 1;
                  Num6 := 0;
                  FlushOutBuffer(Total13);
                  Val36 := 5;
                end;
                3: begin
                end;
                5, 1: begin
                  ApAbsPclCloseFile(Arg);
                  SetPortStatus(0);
                  Temp12(longint(Arg), 5);
                  Val36 := 2;
                end;
                else begin
                  ProcessApZmodem2(Arg, 6);
                end;
              end;
            end;
            9938: begin
            end;
            9915, 2923: begin
              inc(Num18);
              inc(Num15);
              if Num18>ZmodNum3 then begin
                Val36 := 14;
              end else begin
                Val36 := 9;
              end;
            end;
          end;
        end;
        12: begin
          Total25 := Total9;
          if XferFlag7<>0 then begin
            ProcessApZmodem(Arg, 8);
            NewTimer(Val40, Num7);                                      { Start the timeout. }
          end;
          Num18 := 0;
          Val36 := 13;
          Val29 := 0;
        end;
        13: begin
          if XferFlag7=0 then begin
            Val36 := 15;
            PortResult := 0;
          end else begin
            case PortStatus of
              9937: begin
                if Val28 in [8] then begin
                  UIAddr2View(Total13, 79);
                  UIAddr2View(Total13, 79);
                  Val36 := 15;
                end else begin
                  SetPortStatus(0);
                  Val36 := 15;
                end;
              end;
              9938: begin
              end;
              9915, 2923: begin
                Val36 := 15;
                SetPortStatus(0);
              end;
            end;
          end;
        end;
        14: begin
          if Val54<>0 then begin
            ApAbsPclCloseFile(Arg);
            Temp12(longint(Arg), 6);
          end;
          Val36 := 15;
          FlushOutBuffer(Total13);
        end;
        15: begin
          FlushInBuffer(Total13);
          ShowLastStatus(Arg);
          POctetAt107(Total13)^.v := 0;
          Val36 := 16;
          if (PortStatus=0) and (Val54=0) then begin
            SetPortStatus(9906);
          end;
          Val53 := 0;
        end;
      end;
    end;
    Branch5: ;
    case Val36 of
      1, 4, 6, 7, 8, 10, 11, 13: begin
        ApZmodemSetStatusFile2 := 1;
      end;
      0, 2, 3, 5, 9, 12, 14, 15: begin
        ApZmodemSetStatusFile2 := 0;
      end;
      16: begin
        ApZmodemSetStatusFile2 := 2;
      end;
    end;
    if (PortStatus=9937) or (PortStatus=9938) then begin
      SetPortStatus(0);
    end;
    if Val29=6 then begin
      Val29 := 0;
    end;
    Num19 := PortStatus;
  end;
end;
{ Check the result of the port operation. }
procedure ApZmodemCheckStatus4(Arg: pointer);
begin
  with PFields71(Arg)^ do begin
    with PFields72(Addr)^ do begin
      ApZmodemSetStatus6(Arg);
      if PortStatus<>0 then begin
        exit;
      end;
      Val36 := 0;
      repeat
        Temp16(longint(Arg));
      until ApZmodemSetStatusFile2(Arg)=2;
      ShowLastStatus(Arg);
      POctetAt107(Total13)^.v := 0;
    end;
  end;
end;
end.
