{ Kermit packet handling and file transfers. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A-,D-,L-,N-,E-,P-,T-}
unit ApKermit;
interface
uses TTypes;
procedure InitKermit(var Arg; Arg2: longint);
procedure FreeApKermit3(var Arg);
procedure SetApKermit17(Arg: pointer; Arg2: word);
procedure ApKermitCheckStatus4(Arg: pointer);
procedure ApKermitCheckStatus3(Arg: pointer);
procedure ApKermitRemoveFile2(Arg: pointer);
function AllocateApKermit2(Arg: pointer): byte;
procedure FreeApKermit2(Arg: pointer);
procedure SetApKermit16(Arg: pointer);
procedure ApKermitSetStatus(var Arg; Arg2: longint; Arg3: TByteArray13; Arg4: word);
procedure SetApKermit5(Arg: pointer; Arg2: byte);
procedure DispatchApKermit2(Arg: pointer);
procedure PutToChar(Arg: pointer; Arg2: byte);
procedure SetApKermit9(Arg: pointer; Arg2: byte; Arg3: word);
procedure ApKermitCheckStatus(Arg: pointer; var Arg2; Arg3: word; Arg4: byte);
procedure RunApKermit(Arg: pointer);
procedure ProcessApKermit(Arg: pointer; Arg2: byte);
procedure ApKermitCopyData5(Arg: pointer; Arg2: string);
procedure SetApKermit18(Arg: pointer);
procedure RunApKermit8(Arg: pointer);
function GetApKermit14(Arg: pointer): byte;
procedure SetApKermit2(Arg: pointer);
procedure PollApKermit2(Arg: longint; var Arg2; var Arg3; var Arg4);
procedure ApKermitSetStatus2(Arg: pointer);
function GetApKermit15(Arg: pointer; Arg2: integer): word;
function GetApKermit16(Arg: pointer; Arg2: word): word;
function GetApKermit17(Arg: pointer): byte;
function GetApKermit18(Arg: pointer): byte;
function GetApKermit19(Arg: pointer; Arg2: word): word;
procedure SetApKermit19(Arg: longint; Arg2: word);
procedure RunApKermit9(Arg: pointer; Arg2: byte);
function GetApKermit20(Arg: longint; Arg2: byte; Arg3: byte): byte;
function GetApKermit21(Arg: pointer): byte;
function GetApKermit22(Arg: pointer): byte;
function GetApKermit23(Arg: longint; Arg2: byte; Arg3: byte): byte;
procedure ApKermitCopyData6(Arg: pointer; Arg2: byte);
procedure RunApKermit5(Arg: longint);
procedure SetApKermit20(Arg: pointer; Arg2: byte);
function GetApKermit24(Arg: pointer; Arg2: byte): word;
procedure ApKermitSetStatus3(Arg: pointer);
function GetApKermit25(Arg: pointer; Arg2: byte; Arg3: byte): byte;
procedure ApKermitSetStatus4(Arg: pointer);
procedure ApKermitSetStatus5(Arg: pointer);
procedure ApKermitCopyData(Arg: pointer);
procedure SetApKermit14(Arg: pointer);
procedure ApKermitWriteText(Arg: pointer);
procedure ApKermitCopyData7(Arg: pointer; Arg2: word);
procedure ApKermitCopyData2(Arg: pointer);
procedure ApKermitSetStatus6(Arg: pointer);
procedure ApKermitCopyData4(Arg: pointer);
function ApKermitCheckStatus2(Arg: pointer): byte;
procedure RunApKermit6(Arg: pointer);
procedure ApKermitSetStatusFile(Arg: pointer);
procedure ApKermitSetStatus8(Arg: pointer);
function ApKermitSetStatusProtocol(Arg: pointer): byte;
procedure ApKermitSetStatus9(Arg: pointer);
function ApKermitSetStatus10(Arg: pointer): byte;
implementation
uses Dos, Overlay, TermCnst, TermVars, ApAbsPcl, ApCom, ApTimer, ApMisc, HeapUtil, StrCase;
type
  TFields=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..263] of byte; Val: byte); 2: (
  Buf191: array[0..73] of byte; Val2: byte) end; PFields=^TFields;
  TFields2=record case byte of 0: (Buf192: array[0..28] of byte; Num6: word) end; PFields2=^TFields2;
  TFields3=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..263] of byte; Val: byte); 2: (
  Buf191: array[0..73] of byte; Val2: byte) end; PFields3=^TFields3;
  TFields4=record case byte of 0: (Buf192: array[0..28] of byte; Num6: word) end; PFields4=^TFields4;
  TFields5=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..51] of byte; Val3: byte); 2: (Buf191: array[0..52]
of byte; Val4: byte); 3: (Buf193: array[0..25] of byte; Temp: TByteArray13); 4: (Buf194: array[0..24] of byte; Val5:
  byte); 5: (
  Buf195: array[0..53] of byte; Val6: byte); 6: (Buf196: array[0..61] of byte; Val7: byte) end; PFields5=^TFields5;
  TFields6=record case byte of 0: (Buf192: array[0..3] of byte; Val8: byte); 1: (Buf197: array[0..548] of byte;
Total8: longint); 2: (Buf198: array[0..28] of byte; Num6: word); 3: (Buf199: array[0..558] of byte; Val9: byte); 4: (
  Buf200: array[0..16] of byte; Val10: byte); 5: (Buf201: array[0..365] of byte; Num7: word); 6: (Buf202: array[0..367]
  of byte;
Num8: word) end; PFields6=^TFields6;
  TFields7=record case byte of 0: (Buf203: array[0..9] of byte; Total9: longint); 1: (Buf190: array[0..64] of byte;
Total10: longint); 2: (Buf191: array[0..263] of byte; Total11: longint) end; PFields7=^TFields7;
  TFields8=record case byte of 0: (Addr2: pointer); 1: (Buf197: array[0..25] of byte; Temp2: TByteArray13); 2: (Buf198:
  array[0..73]
of byte; Val11: byte); 3: (Buf199: array[0..9] of byte; Val12: byte); 4: (Buf200: array[0..64] of byte; Val13: byte) end;
  PFields8=^TFields8;
  TFields9=record case byte of 0: (Buf204: array[0..400] of byte; Addr3: pointer); 1: (Buf205: array[0..28] of byte;
Num9: word); 2: (Buf206: array[0..21] of byte; Val14: byte) end; PFields9=^TFields9;
  TFields10=record case byte of 0: (Addr: pointer); 1: (Val15: byte); 2: (Buf191: array[0..9] of byte; Val16: byte); 3: (
  Buf193: array[0..64] of byte; Val17: byte) end; PFields10=^TFields10;
  TFields11=record case byte of 0: (Val18: byte) end; PFields11=^TFields11;
  TFields12=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..25] of byte; Val19: byte) end;
  PFields12=^TFields12;
  TFields13=record case byte of 0: (Total12: longint); 1: (Buf197: array[0..32] of byte; Val20: byte); 2: (Buf198:
  array[0..28]
of byte; Num6: word) end; PFields13=^TFields13;
  TFields14=record case byte of 0: (Buf204: array[0..8] of byte; Val21: byte); 1: (Buf205: array[0..10] of byte; Num10:
  word)
end; PFields14=^TFields14;
  TFields15=record case byte of 0: (Buf207: array[0..8] of byte; Val22: byte) end; PFields15=^TFields15;
  TFields16=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..60] of byte; Val23: byte); 2: (Buf191:
  array[0..32]
of byte; Val24: byte); 3: (Buf193: array[0..58] of byte; Num11: word) end; PFields16=^TFields16;
  TFields17=record case byte of 0: (Buf192: array[0..17] of byte; Total13: longint); 1: (Buf197: array[0..17] of byte;
Num12: word) end; PFields17=^TFields17;
  TFields18=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..60] of byte; Val23: byte); 2: (Buf191:
  array[0..286]
of byte; Val25: byte); 3: (Buf193: array[0..32] of byte; Val24: byte); 4: (Buf194: array[0..58] of byte; Num11: word) end;
  PFields18=^TFields18;
  TFields19=record case byte of 0: (Buf192: array[0..17] of byte; Val26: byte); 1: (Total12: longint); 2: (Buf198:
  array[0..17]
of byte; Num12: word) end; PFields19=^TFields19;
  TFields20=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..58] of byte; Num11: word); 2: (Buf191:
  array[0..56]
of byte; Num13: word) end; PFields20=^TFields20;
  TFields21=record case byte of 0: (Buf192: array[0..17] of byte; Total13: longint); 1: (Total12: longint); 2: (
  Buf198: array[0..30] of byte; Val27: byte); 3: (Buf199: array[0..30] of byte; Num14: word) end; PFields21=^TFields21;
  TFields22=record case byte of 0: (Addr: pointer) end; PFields22=^TFields22;
  TFields23=record case byte of 0: (Addr2: pointer); 1: (Total12: longint) end; PFields23=^TFields23;
  TFields24=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..29] of byte; Val28: byte) end;
  PFields24=^TFields24;
  TFields25=record case byte of 0: (Total12: longint) end; PFields25=^TFields25;
  TFields26=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..25] of byte; Val19: byte); 2: (Buf191:
  array[0..32]
of byte; Val24: byte); 3: (Buf193: array[0..3] of byte; Num15: word); 4: (Buf194: array[0..9] of byte; Addr4: pointer)
  end;
  PFields26=^TFields26;
  TFields27=record case byte of 0: (Total12: longint) end; PFields27=^TFields27;
  TFields28=record case byte of 0: (Buf204: array[0..1] of byte; Val29: byte); 1: (Buf205: array[0..2] of byte; Val30:
  byte)
end; PFields28=^TFields28;
  TFields29=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..3] of byte; Num15: word); 2: (Buf191:
  array[0..9] of
byte; Addr4: pointer) end; PFields29=^TFields29;
  TFields30=record case byte of 0: (Buf192: array[0..30] of byte; Num14: word) end; PFields30=^TFields30;
  TFields31=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..62] of byte; Val31: byte); 2: (Buf191:
  array[0..32]
of byte; Val24: byte); 3: (Buf193: array[0..9] of byte; Total9: longint); 4: (Buf194: array[0..9] of byte; Addr4:
  pointer); 5: (
  Buf195: array[0..3] of byte; Num15: word) end; PFields31=^TFields31;
  TFields32=record case byte of 0: (Buf192: array[0..30] of byte; Num14: word) end; PFields32=^TFields32;
  TFields33=record case byte of 0: (Addr: pointer) end; PFields33=^TFields33;
  TFields34=record case byte of 0: (Total12: longint) end; PFields34=^TFields34;
  TFields35=record case byte of 0: (Addr: pointer) end; PFields35=^TFields35;
  TFields36=record case byte of 0: (Buf192: array[0..361] of byte; Val32: byte); 1: (Buf197: array[0..337] of byte;
Total14: longint); 2: (Buf198: array[0..30] of byte; Num14: word); 3: (Buf199: array[0..4] of byte; Total15: longint); 4:
  (
  Buf200: array[0..341] of byte; Total16: longint); 5: (Buf201: array[0..357] of byte; Total17: longint); 6: (Buf202:
  array[0..345]
of byte; Num16: word); 7: (Buf208: array[0..347] of byte; Num17: word) end; PFields36=^TFields36;
  TFields37=record case byte of 0: (Buf203: array[0..25] of byte; Val19: byte); 1: (Buf190: array[0..263] of byte;
Total11: longint); 2: (Buf191: array[0..51] of byte; Val3: byte); 3: (Buf193: array[0..52] of byte; Val4: byte) end;
  PFields37=^TFields37;
  TFields38=record case byte of 0: (Buf192: array[0..5] of byte; Val33: byte); 1: (Buf197: array[0..4] of byte; Val34:
  byte);
2: (Buf198: array[0..7] of byte; Val35: byte) end; PFields38=^TFields38;
  TFields39=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..14] of byte; Val36: byte); 2: (Buf191:
  array[0..275]
of byte; Total18: longint); 3: (Buf193: array[0..58] of byte; Num11: word); 4: (Buf194: array[0..279] of byte; Num18:
  word);
5: (Buf195: array[0..284] of byte; Num19: word); 6: (Buf196: array[0..283] of byte; Val37: byte); 7: (Buf209: array[0..5]
  of
byte; Num20: word); 8: (Buf210: array[0..54] of byte; Num21: word); 9: (Buf211: array[0..24] of byte; Val5: byte); 10: (
  Buf212: array[0..284] of byte; Val38: byte); 11: (Buf213: array[0..60] of byte; Val23: byte); 12: (Buf214: array[0..32]
  of
byte; Val24: byte); 13: (Buf215: array[0..5] of byte; Idx: integer) end; PFields39=^TFields39;
  TFields40=record case byte of 0: (Buf192: array[0..17] of byte; Total13: longint); 1: (Total12: longint) end;
  PFields40=^TFields40;
  TFields41=record case byte of 0: (Buf203: array[0..73] of byte; Val2: byte) end; PFields41=^TFields41;
  TFields42=record case byte of 0: (Buf203: array[0..73] of byte; Val2: byte) end; PFields42=^TFields42;
  TFields43=record case byte of 0: (Buf203: array[0..267] of byte; Val39: byte); 1: (Buf190: array[0..67] of byte;
  Buf216: array[0..1] of record v: byte; f: array[1..6] of byte end) end; PFields43=^TFields43;
  TFields44=record case byte of 0: (Buf203: array[0..73] of byte; Val2: byte); 1: (Buf190: array[0..67] of byte;
  Buf216: array[0..1] of record v: byte; f: array[1..6] of byte end) end; PFields44=^TFields44;
  TFields45=record case byte of 0: (Buf203: array[0..73] of byte; Val2: byte); 1: (Buf190: array[0..70] of byte;
  Buf217: array[0..1] of record v: word; f: array[1..5] of byte end) end; PFields45=^TFields45;
  TFields46=record case byte of 0: (Buf203: array[0..67] of byte; Buf216: array[0..1] of record v: byte; f: array[1..6]
of byte end) end; PFields46=^TFields46;
  TFields47=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..64] of byte; Addr5: pointer) end;
  PFields47=^TFields47;
  TFields48=record case byte of 0: (Buf192: array[0..396] of byte; Temp3: TCallBack17); 1: (Buf197: array[0..548] of byte;
Total8: longint) end; PFields48=^TFields48;
  TFields49=record case byte of 0: (Addr6: pointer); 1: (Buf205: array[0..68] of byte; Buf218: array[0..1] of record
  v: integer; f: array[1..5] of byte end); 2: (Buf206: array[0..64] of byte; Total19: longint); 3: (Buf219: array[0..64]
  of byte;
Addr7: pointer) end; PFields49=^TFields49;
  TFields50=record case byte of 0: (Buf207: array[0..28] of byte; Num22: word); 1: (Buf220: array[0..396] of byte;
Temp4: TCallBack17); 2: (Buf221: array[0..548] of byte; Total20: longint) end; PFields50=^TFields50;
  TFields51=record case byte of 0: (Val40: byte) end; PFields51=^TFields51;
  TFields52=record case byte of 0: (Buf203: array[0..73] of byte; Val2: byte); 1: (Buf190: array[0..54] of byte;
Val41: byte); 2: (Buf191: array[0..268] of byte; Val42: byte); 3: (Buf193: array[0..70] of byte; Buf222: array[0..1] of
record v: byte; f: array[1..6] of byte end) end; PFields52=^TFields52;
  TFields53=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..73] of byte; Val2: byte); 2: (Buf191:
  array[0..54]
of byte; Val41: byte); 3: (Buf193: array[0..267] of byte; Val39: byte); 4: (Buf194: array[0..67] of byte;
  Buf223: array[0..1] of TByteArray7) end; PFields53=^TFields53;
  TFields54=record case byte of 0: (Val18: byte) end; PFields54=^TFields54;
  TFields55=record case byte of 0: (Buf204: array[0..4] of byte; Val43: byte); 1: (Val44: byte) end;
  PFields55=^TFields55;
  TFields56=record case byte of 0: (Val40: byte) end; PFields56=^TFields56;
  TFields57=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..267] of byte; Val39: byte); 2: (
  Buf191: array[0..70] of byte; Buf222: array[0..1] of record v: byte; f: array[1..6] of byte end); 3: (Buf193:
  array[0..268]
of byte; Val42: byte); 4: (Buf194: array[0..67] of byte; Buf216: array[0..1] of record v: byte; f: array[1..6] of byte
end); 5: (Buf195: array[0..72] of byte; Buf224: array[0..1] of record v: byte; f: array[1..6] of byte end); 6: (
  Buf196: array[0..70] of byte; Buf217: array[0..1] of record v: word; f: array[1..5] of byte end); 7: (Buf209:
  array[0..68]
of byte; Buf225: array[0..1] of record v: word; f: array[1..5] of byte end); 8: (Buf210: array[0..5] of byte; Num20:
  word);
 9: (Buf211: array[0..9] of byte; Addr4: pointer); 10: (Buf212: array[0..263] of byte; Total11: longint) end;
  PFields57=^TFields57;
  TFields58=record case byte of 0: (Buf192: array[0..28] of byte; Num6: word) end; PFields58=^TFields58;
  TFields59=record case byte of 0: (Val40: byte) end; PFields59=^TFields59;
  TFields60=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..32] of byte; Val24: byte) end;
  PFields60=^TFields60;
  TFields61=record case byte of 0: (Buf192: array[0..30] of byte; Val27: byte); 1: (Buf197: array[0..30] of byte;
Num14: word) end; PFields61=^TFields61;
  TFields62=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..68] of byte; Buf226: array[0..1] of record
  v: integer; f: array[1..5] of byte end) end; PFields62=^TFields62;
  TFields63=record case byte of 0: (Buf192: array[0..28] of byte; Num6: word) end; PFields63=^TFields63;
  TFields64=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..54] of byte; Val41: byte); 2: (Buf191:
  array[0..54]
of byte; Num21: word); 3: (Buf193: array[0..267] of byte; Val39: byte); 4: (Buf194: array[0..70] of byte;
  Buf217: array[0..1] of record v: word; f: array[1..5] of byte end) end; PFields64=^TFields64;
  TFields65=record case byte of 0: (Buf192: array[0..30] of byte; Val27: byte); 1: (Buf197: array[0..30] of byte;
Num14: word); 2: (Buf198: array[0..341] of byte; Total16: longint); 3: (Buf199: array[0..337] of byte; Total14: longint);
  4: (
  Buf200: array[0..357] of byte; Total17: longint); 5: (Buf201: array[0..349] of byte; Temp5: TByteArray8) end;
  PFields65=^TFields65;
  TFields66=record case byte of 0: (Buf203: array[0..73] of byte; Val2: byte) end; PFields66=^TFields66;
  TFields67=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..267] of byte; Val39: byte); 2: (
  Buf191: array[0..67] of byte; Buf223: array[0..1] of TByteArray7) end; PFields67=^TFields67;
  TFields68=record case byte of 0: (Total12: longint) end; PFields68=^TFields68;
  TFields69=record case byte of 0: (Val44: byte); 1: (Buf205: array[0..4] of byte; Val43: byte) end;
  PFields69=^TFields69;
  TFields70=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..7] of byte; Num23: word); 2: (Buf191:
  array[0..9] of
byte; Total9: longint) end; PFields70=^TFields70;
  TFields71=record case byte of 0: (Buf192: array[0..558] of byte; Val9: byte); 1: (Buf197: array[0..404] of byte;
Temp6: file) end; PFields71=^TFields71;
  TFields72=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..5] of byte; Num20: word); 2: (Buf191:
  array[0..7] of
byte; Num23: word); 3: (Buf193: array[0..271] of byte; Num24: word); 4: (Buf194: array[0..275] of byte; Total18: longint);
  5: (
  Buf195: array[0..58] of byte; Num11: word); 6: (Buf196: array[0..279] of byte; Num18: word); 7: (Buf209: array[0..60]
  of byte;
Val23: byte); 8: (Buf210: array[0..286] of byte; Val25: byte); 9: (Buf211: array[0..32] of byte; Val24: byte); 10: (
  Buf212: array[0..15] of byte; Val45: byte); 11: (Buf213: array[0..9] of byte; Total9: longint); 12: (Buf214:
  array[0..287] of
byte; Val46: byte); 13: (Buf215: array[0..288] of byte; Val47: byte); 14: (Buf227: array[0..289] of byte; Val48: byte)
end; PFields72=^TFields72;
  TFields73=record case byte of 0: (Buf192: array[0..17] of byte; Total13: longint); 1: (Total12: longint); 2: (
  Buf198: array[0..17] of byte; Val26: byte) end; PFields73=^TFields73;
  TFields74=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..9] of byte; Addr4: pointer); 2: (Buf191:
  array[0..7]
of byte; Num23: word); 3: (Buf193: array[0..7] of byte; Val49: byte) end; PFields74=^TFields74;
  TFields75=record case byte of 0: (Buf192: array[0..42] of byte; Val50: byte); 1: (Buf197: array[0..41] of byte;
Val51: byte); 2: (Buf198: array[0..32] of byte; Num25: word); 3: (Buf199: array[0..41] of byte; Temp7: string); 4: (
  Buf200: array[0..41] of byte; Temp8: TStr79); 5: (Buf201: array[0..257] of byte; Temp9: string) end;
  PFields75=^TFields75;
  TFields76=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..25] of byte; Val19: byte) end;
  PFields76=^TFields76;
  TFields77=record case byte of 0: (Total12: longint) end; PFields77=^TFields77;
  TFields78=record case byte of 0: (Buf204: array[0..9] of byte; Val52: byte); 1: (Val44: byte); 2: (Buf206: array[0..0]
  of
byte; Val53: byte); 3: (Buf219: array[0..1] of byte; Val29: byte); 4: (Buf228: array[0..2] of byte; Val30: byte); 5: (
  Buf229: array[0..3] of byte; Val54: byte); 6: (Buf230: array[0..4] of byte; Val43: byte); 7: (Buf231: array[0..5] of
  byte;
Val55: byte); 8: (Buf232: array[0..6] of byte; Val56: byte); 9: (Buf233: array[0..7] of byte; Val57: byte); 10: (
  Buf234: array[0..8] of byte; Val21: byte); 11: (Buf235: array[0..10] of byte; Num10: word) end; PFields78=^TFields78;
  TFields79=record case byte of 0: (Buf203: array[0..7] of byte; Idx2: integer); 1: (Buf190: array[0..9] of byte;
Total9: longint) end; PFields79=^TFields79;
  TFields80=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..3] of byte; Num15: word); 2: (Buf191:
  array[0..68] of
byte; Buf225: array[0..1] of record v: word; f: array[1..5] of byte end); 3: (Buf193: array[0..263] of byte;
Total11: longint); 4: (Buf194: array[0..9] of byte; Addr4: pointer); 5: (Buf195: array[0..70] of byte; Buf217:
  array[0..1] of
record v: word; f: array[1..5] of byte end) end; PFields80=^TFields80;
  TFields81=record case byte of 0: (Buf192: array[0..28] of byte; Num6: word); 1: (Buf197: array[0..30] of byte;
Num14: word) end; PFields81=^TFields81;
  TFields82=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..9] of byte; Addr4: pointer); 2: (Buf191:
  array[0..3]
of byte; Num15: word) end; PFields82=^TFields82;
  TFields83=record case byte of 0: (Buf192: array[0..32] of byte; Num25: word); 1: (Buf197: array[0..41] of byte;
Temp7: string) end; PFields83=^TFields83;
  TFields84=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..52] of byte; Val4: byte); 2: (Buf191:
  array[0..51]
of byte; Val3: byte); 3: (Buf193: array[0..38] of byte; Temp10: TByteArray13); 4: (Buf194: array[0..9] of byte; Addr4:
  pointer); 5: (
  Buf195: array[0..38] of byte; Val58: byte); 6: (Buf196: array[0..5] of byte; Num20: word); 7: (Buf209: array[0..46] of
  byte;
Val59: byte); 8: (Buf210: array[0..33] of byte; Val60: byte); 9: (Buf211: array[0..44] of byte; Val61: byte); 10: (
  Buf212: array[0..31] of byte; Val62: byte); 11: (Buf213: array[0..47] of byte; Val63: byte); 12: (Buf214: array[0..34]
  of
byte; Val64: byte); 13: (Buf215: array[0..9] of byte; Total9: longint); 14: (Buf227: array[0..36] of byte; Num26: word);
  15: (
  Buf236: array[0..25] of byte; Val19: byte); 16: (Buf237: array[0..61] of byte; Val7: byte); 17: (Buf238: array[0..73] of
byte; Val2: byte); 18: (Buf239: array[0..48] of byte; Val65: byte); 19: (Buf240: array[0..35] of byte; Val66: byte); 20: (
  Buf241: array[0..13] of byte; Val67: byte); 21: (Buf242: array[0..45] of byte; Val68: byte); 22: (Buf243: array[0..32]
  of byte;
 Val24: byte) end; PFields84=^TFields84;
  TFields85=record case byte of 0: (Buf192: array[0..32] of byte; Num25: word); 1: (Buf197: array[0..21] of byte;
Val69: byte); 2: (Buf198: array[0..28] of byte; Num6: word); 3: (Buf199: array[0..367] of byte; Num8: word); 4: (
Total12: longint) end; PFields85=^TFields85;
  TFields86=record case byte of 0: (Buf204: array[0..11] of byte; Val70: byte) end; PFields86=^TFields86;
  TFields87=record case byte of 0: (Buf207: array[0..10] of byte; Num27: word); 1: (Val71: byte) end;
  PFields87=^TFields87;
  TFields88=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..25] of byte; Val19: byte); 2: (Buf191:
  array[0..9]
of byte; Addr4: pointer); 3: (Buf193: array[0..9] of byte; Total9: longint); 4: (Buf194: array[0..36] of byte; Num26:
  word); 5: (
  Buf195: array[0..60] of byte; Val23: byte) end; PFields88=^TFields88;
  TFields89=record case byte of 0: (Total12: longint) end; PFields89=^TFields89;
  TFields90=record case byte of 0: (Addr: pointer) end; PFields90=^TFields90;
  TFields91=record case byte of 0: (Buf192: array[0..377] of byte; Val72: byte); 1: (Buf197: array[0..345] of byte;
Num16: word); 2: (Buf198: array[0..347] of byte; Num17: word); 3: (Buf199: array[0..24] of byte; Num28: word) end;
  PFields91=^TFields91;
  TFields92=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..68] of byte; Num29: word); 2: (Buf191:
  array[0..64]
of byte; Total10: longint); 3: (Buf193: array[0..53] of byte; Val6: byte) end; PFields92=^TFields92;
  TFields93=record case byte of 0: (Val18: byte) end; PFields93=^TFields93;
  TFields94=record case byte of 0: (Addr6: pointer); 1: (Buf205: array[0..72] of byte; Val73: byte); 2: (Buf206:
  array[0..68]
of byte; Num30: word); 3: (Buf219: array[0..64] of byte; Addr7: pointer); 4: (Buf228: array[0..68] of byte; Val74: byte)
  end;
  PFields94=^TFields94;
  TFields95=record case byte of 0: (Buf207: array[0..384] of byte; Temp11: TCallBack16); 1: (Buf220: array[0..548] of
  byte;
Total20: longint) end; PFields95=^TFields95;
  TFields96=record case byte of 0: (Addr8: pointer); 1: (Buf244: array[0..72] of byte; Val75: byte); 2: (Buf245:
  array[0..70]
of byte; Num31: word); 3: (Buf246: array[0..68] of byte; Num32: word); 4: (Buf247: array[0..25] of byte; Val76: byte); 5:
  (
  Buf248: array[0..61] of byte; Val77: byte); 6: (Buf249: array[0..36] of byte; Num33: word); 7: (Buf250: array[0..64] of
  byte;
Total21: longint); 8: (Buf251: array[0..52] of byte; Val78: byte); 9: (Buf252: array[0..9] of byte; Total22: longint);
  10: (
  Buf253: array[0..51] of byte; Val79: byte); 11: (Buf254: array[0..3] of byte; Num34: word) end; PFields96=^TFields96;
  TFields97=record case byte of 0: (Buf255: array[0..337] of byte; Total23: longint); 1: (Buf256: array[0..341] of byte;
Total24: longint); 2: (Buf257: array[0..357] of byte; Total25: longint); 3: (Buf258: array[0..349] of byte; Temp12:
  TByteArray8) end;
  PFields97=^TFields97;
  TFields98=record case byte of 0: (Buf259: array[0..7] of byte; Val80: byte); 1: (Buf260: array[0..5] of byte; Val81:
  byte);
2: (Buf261: array[0..4] of byte; Val82: byte) end; PFields98=^TFields98;
  TFields99=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..13] of byte; Val67: byte); 2: (Buf191:
  array[0..282]
of byte; Val83: byte); 3: (Buf193: array[0..54] of byte; Num21: word); 4: (Buf194: array[0..281] of byte; Val84: byte);
  5: (
  Buf195: array[0..62] of byte; Val31: byte); 6: (Buf196: array[0..54] of byte; Val41: byte); 7: (Buf209: array[0..267]
  of byte;
Val39: byte); 8: (Buf210: array[0..268] of byte; Val42: byte); 9: (Buf211: array[0..74] of byte; Val85: byte); 10: (
  Buf212: array[0..77] of byte; Num35: word); 11: (Buf213: array[0..16] of byte; Val86: byte); 12: (Buf214: array[0..273]
  of
byte; Num36: word) end; PFields99=^TFields99;
  TFields100=record case byte of 0: (Buf192: array[0..325] of byte; Temp13: TCallBack2); 1: (Buf197: array[0..329] of
  byte;
Temp14: TCallBack3); 2: (Buf198: array[0..548] of byte; Total8: longint); 3: (Buf199: array[0..30] of byte; Num14: word);
  4: (
  Buf200: array[0..345] of byte; Num16: word); 5: (Buf201: array[0..349] of byte; Val87: byte); 6: (Buf202: array[0..337]
  of
byte; Total14: longint); 7: (Buf208: array[0..341] of byte; Total16: longint); 8: (Buf262: array[0..347] of byte; Num17:
  word);
 9: (Buf263: array[0..4] of byte; Total15: longint); 10: (Buf264: array[0..392] of byte; Temp15: TCallBack6); 11: (
  Buf265: array[0..22] of byte; Num37: word) end; PFields100=^TFields100;
  TFields101=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..62] of byte; Val31: byte); 2: (Buf191:
  array[0..63]
of byte; Val88: byte); 3: (Buf193: array[0..13] of byte; Val67: byte); 4: (Buf194: array[0..14] of byte; Val36: byte); 5:
  (
  Buf195: array[0..273] of byte; Num36: word); 6: (Buf196: array[0..74] of byte; Val85: byte); 7: (Buf209: array[0..267]
  of byte;
Val39: byte); 8: (Buf210: array[0..268] of byte; Val42: byte); 9: (Buf211: array[0..281] of byte; Val84: byte); 10: (
  Buf212: array[0..60] of byte; Val23: byte) end; PFields101=^TFields101;
  TFields102=record case byte of 0: (Total12: longint); 1: (Buf197: array[0..36] of byte; Val89: byte); 2: (Buf198:
  array[0..30]
of byte; Num14: word); 3: (Buf199: array[0..337] of byte; Total14: longint); 4: (Buf200: array[0..341] of byte;
Total16: longint); 5: (Buf201: array[0..347] of byte; Num17: word); 6: (Buf202: array[0..377] of byte; Val72: byte); 7: (
  Buf208: array[0..357] of byte; Total17: longint); 8: (Buf262: array[0..369] of byte; Val90: byte); 9: (Buf263:
  array[0..378] of
byte; Num38: word) end; PFields102=^TFields102;
  TFields103=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..273] of byte; Num36: word); 2: (
  Buf191: array[0..16] of byte; Val86: byte); 3: (Buf193: array[0..13] of byte; Val67: byte); 4: (Buf194: array[0..281]
  of byte;
Val84: byte); 5: (Buf195: array[0..16] of byte; Temp16: TByteArray8); 6: (Buf196: array[0..5] of byte; Num20: word); 7: (
  Buf209: array[0..15] of byte; Val45: byte); 8: (Buf210: array[0..271] of byte; Num24: word); 9: (Buf211: array[0..24]
  of byte;
Val5: byte); 10: (Buf212: array[0..54] of byte; Val41: byte); 11: (Buf213: array[0..9] of byte; Total9: longint); 12: (
  Buf214: array[0..62] of byte; Val31: byte); 13: (Buf215: array[0..54] of byte; Idx3: integer); 14: (Buf227:
  array[0..73] of
byte; Val2: byte); 15: (Buf236: array[0..282] of byte; Val83: byte); 16: (Buf237: array[0..14] of byte; Val36: byte) end;
  PFields103=^TFields103;
  TFields104=record case byte of 0: (Buf192: array[0..377] of byte; Val72: byte); 1: (Buf197: array[0..369] of byte;
Temp17: TByteArray8); 2: (Buf198: array[0..357] of byte; Total17: longint); 3: (Buf199: array[0..349] of byte; Temp5:
  TByteArray8); 4: (
  Buf200: array[0..12] of byte; Temp18: TCallBack8); 5: (Buf201: array[0..369] of byte; Val90: byte); 6: (Buf202:
  array[0..378] of
byte; Num38: word); 7: (Total12: longint); 8: (Buf262: array[0..30] of byte; Num14: word); 9: (Buf263: array[0..22] of
  byte;
Num37: word); 10: (Buf264: array[0..345] of byte; Num16: word); 11: (Buf265: array[0..32] of byte; Num25: word); 12: (
  Buf266: array[0..400] of byte; Temp19: TCallBack6); 13: (Buf267: array[0..325] of byte; Temp13: TCallBack2); 14: (
  Buf268: array[0..388] of byte; Temp20: TCallBack6) end; PFields104=^TFields104;
  TFields105=record case byte of 0: (Addr: pointer) end; PFields105=^TFields105;
  TFields106=record case byte of 0: (Buf192: array[0..333] of byte; Temp21: TCallBack6) end; PFields106=^TFields106;
  TFields107=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..62] of byte; Val31: byte); 2: (Buf191:
  array[0..63]
of byte; Val88: byte); 3: (Buf193: array[0..13] of byte; Val67: byte); 4: (Buf194: array[0..14] of byte; Val36: byte); 5:
  (
  Buf195: array[0..273] of byte; Num36: word); 6: (Buf196: array[0..74] of byte; Val85: byte); 7: (Buf209: array[0..281]
  of byte;
Val84: byte); 8: (Buf210: array[0..60] of byte; Val23: byte) end; PFields107=^TFields107;
  TFields108=record case byte of 0: (Buf192: array[0..248] of byte; Val91: byte); 1: (Buf197: array[0..253] of byte;
Num39: word); 2: (Total12: longint); 3: (Buf199: array[0..30] of byte; Num14: word); 4: (Buf200: array[0..337] of byte;
Total14: longint); 5: (Buf201: array[0..341] of byte; Total16: longint); 6: (Buf202: array[0..347] of byte; Num17: word);
  7: (
  Buf208: array[0..377] of byte; Val72: byte); 8: (Buf262: array[0..357] of byte; Total17: longint); 9: (Buf263:
  array[0..369] of
byte; Val90: byte); 10: (Buf264: array[0..378] of byte; Num38: word) end; PFields108=^TFields108;
  TFields109=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..273] of byte; Num36: word); 2: (
  Buf191: array[0..16] of byte; Val86: byte); 3: (Buf193: array[0..13] of byte; Val67: byte); 4: (Buf194: array[0..281]
  of byte;
Val84: byte); 5: (Buf195: array[0..16] of byte; Temp16: TByteArray8); 6: (Buf196: array[0..15] of byte; Val45: byte); 7: (
  Buf209: array[0..5] of byte; Num20: word); 8: (Buf210: array[0..271] of byte; Num24: word); 9: (Buf211: array[0..24] of
  byte;
Val5: byte); 10: (Buf212: array[0..60] of byte; Val23: byte); 11: (Buf213: array[0..68] of byte; Num29: word); 12: (
  Buf214: array[0..72] of byte; Val92: byte); 13: (Buf215: array[0..64] of byte; Addr5: pointer); 14: (Buf227:
  array[0..68] of
byte; Val93: byte); 15: (Buf236: array[0..70] of byte; Num40: word); 16: (Buf237: array[0..63] of byte; Val88: byte); 17:
  (
  Buf238: array[0..54] of byte; Num21: word); 18: (Buf239: array[0..56] of byte; Num13: word); 19: (Buf240: array[0..267]
  of
byte; Val39: byte); 20: (Buf241: array[0..9] of byte; Addr4: pointer); 21: (Buf242: array[0..263] of byte; Total11:
  longint);
 22: (Buf243: array[0..3] of byte; Num15: word); 23: (Buf269: array[0..68] of byte; Buf225: array[0..1] of record v: word;
  f: array[1..5] of byte end); 24: (Buf270: array[0..67] of byte; Buf216: array[0..1] of record v: byte; f: array[1..6] of
byte end); 25: (Buf271: array[0..70] of byte; Buf217: array[0..1] of record v: word; f: array[1..5] of byte end); 26: (
  Buf272: array[0..73] of byte; Buf273: array[0..1] of record v: byte; f: array[1..6] of byte end); 27: (
  Buf274: array[0..269] of byte; Num41: word); 28: (Buf275: array[0..68] of byte; Buf226: array[0..1] of record v:
  integer;
 f: array[1..5] of byte end); 29: (Buf276: array[0..9] of byte; Total9: longint); 30: (Buf277: array[0..14] of byte;
Val36: byte) end; PFields109=^TFields109;
  TFields110=record case byte of 0: (Buf192: array[0..377] of byte; Val72: byte); 1: (Buf197: array[0..369] of byte;
Temp17: TByteArray8); 2: (Buf198: array[0..357] of byte; Total17: longint); 3: (Buf199: array[0..349] of byte; Temp5:
  TByteArray8); 4: (
  Buf200: array[0..12] of byte; Temp18: TCallBack8); 5: (Buf201: array[0..369] of byte; Val90: byte); 6: (Buf202:
  array[0..378] of
byte; Num38: word); 7: (Total12: longint); 8: (Buf262: array[0..30] of byte; Num14: word); 9: (Buf263: array[0..22] of
  byte;
Num37: word); 10: (Buf264: array[0..345] of byte; Num16: word); 11: (Buf265: array[0..121] of byte; Temp22: TCallBack11);
12: (Buf266: array[0..41] of byte; Val51: byte); 13: (Buf267: array[0..41] of byte; Temp8: TStr79); 14: (Buf268:
  array[0..41]
of byte; Temp7: string); 15: (Buf278: array[0..380] of byte; Temp23: TCallBack6); 16: (Buf279: array[0..548] of byte;
Total8: longint); 17: (Buf280: array[0..384] of byte; Temp24: TCallBack16); 18: (Buf281: array[0..325] of byte;
Temp13: TCallBack2); 19: (Buf282: array[0..349] of byte; Val87: byte); 20: (Buf283: array[0..28] of byte; Num6: word);
21: (Buf284: array[0..34] of byte; Num42: word); 22: (Buf285: array[0..24] of byte; Num28: word); 23: (Buf286:
  array[0..388]
of byte; Temp20: TCallBack6) end; PFields110=^TFields110;
  TFields111=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..13] of byte; Val67: byte) end;
  PFields111=^TFields111;
  TFields112=record case byte of 0: (Buf192: array[0..333] of byte; Temp21: TCallBack6) end; PFields112=^TFields112;
  TDataFields=record case byte of 0: (z: array[1..13] of byte); 1: (p: array[1..11] of byte; v: word) end;
  TDataFields2=record case byte of 0: (z: array[1..13] of byte); 1: (p: array[1..7] of byte; v: byte) end;
var
  KermitLocalView: TByteArray13 absolute KermitLocal;
  KermitRemoteView: TByteArray13 absolute KermitRemote;
  KermitStatesBuffer: array[0..1] of byte absolute KermitStates;
  KermitStartBuffer: array[0..1] of byte absolute KermitStart;
  KermitSendBuffer: array[0..1] of byte absolute KermitSend;
  KermitRecvBuffer: array[0..1] of byte absolute KermitRecv;
  KermFlag4Buffer: array[0..1] of byte absolute KermFlag4;
  KermitEndBuffer: array[0..1] of byte absolute KermitEnd;
  InfoAddrView: TCallBack absolute InfoAddr;
  UIAddr2View: TCallBack2 absolute UIAddr2;
  UIAddr3View: TCallBack3 absolute UIAddr3;
  FaxCAddr3View: TCallBack9 absolute FaxCAddr3;
{ Clear flag. }
procedure ClearFlag(var Flags; FlagMask: word); inline($58/$5F/$07/$F7/$D0/$26/$21/$05);
{ Ctl . }
function Ctl(C: byte): byte; inline($58/$35/$40/$00);
{ Dec . }
function Dec64(W: word): word; inline($58/$48/$79/$03/$B8/$3F/$00);
{ Flag is set. }
function FlagIsSet(Flags, FlagMask: word): byte; inline($5A/$58/$21/$D0/$74/$02/$B0/$01);
{ Hi bit. }
function HiBit(C: byte): byte; inline($58/$0D/$80/$00);
{ Inc . }
function Inc64(W: word): word; inline($58/$40/$25/$3F/$00);
{ Is ctl. }
function IsCtl(C: byte): byte; inline($58/$25/$7F/$00/$3D/$20/$00/$7D/$06/$B8/$01/$00/$E9/$0E/$00/$3D/$7F/$00/$75/$06/
$B8/$01/$00/$E9/$03/$00/$B8/$00/$00);
{ Is hi bit. }
function IsHiBit(C: byte): byte; inline($58/$A9/$80/$00/$75/$06/$B8/$00/$00/$E9/$03/$00/$B8/$01/$00);
{ Set flag. }
procedure SetFlag(var Flags; FlagMask: word); inline($58/$5F/$07/$26/$09/$05);
{ To char. }
function ToChar(C: byte): byte; inline($58/$05/$20/$00);
{ Un char. }
function UnChar(C: byte): byte; inline($58/$2D/$20/$00);
{ Allocate ap kermit. }
function AllocateApKermit2(Arg: pointer): byte;
begin
  with PFields(Arg)^ do begin
    with PFields2(Addr)^ do begin
      AllocateApKermit2 := TryGetMem(Val, Val2 * Num6);
    end;
  end;
end;
{ Free ap kermit. }
procedure FreeApKermit2(Arg: pointer);
begin
  with PFields3(Arg)^ do begin
    with PFields4(Addr)^ do begin
      ReleaseMem(Val, Val2 * Num6);
    end;
  end;
end;
{ Set the Kermit packet. }
procedure SetApKermit16(Arg: pointer);
begin
  with PFields5(Arg)^ do begin
    with PFields6(Addr)^ do begin
      Val8 := 7;
      Total8 := 0;
      Num6 := ord(KermitLocal[1]);
      Val9 := 0;
      Val3 := 0;
      Val4 := 0;
      Temp := KermitLocalView;
      Val5 := 32;
      Val6 := KermFlag;
      Val10 := 1;
      Val7 := 0;
      Num7 := KermNum2;
      Num8 := KermNum3;
    end;
  end;
end;
{ Init kermit. }
procedure InitKermit(var Arg; Arg2: longint);
begin
  ApKermitSetStatus(Arg, Arg2, KermitLocalView, XferNum3);
end;
{ Check the result of the port operation. }
procedure ApKermitSetStatus(var Arg; Arg2: longint; Arg3: TByteArray13; Arg4: word);
var
  Val94: byte;
  Val95: array[1..2] of byte;
  Val96: byte;
  Val97: byte absolute Val96;
  Total26: longint absolute Val96;
begin
  SetPortStatus(0);
  longint(Arg) := 0;
  ApAbsPclSetStatus(Val97, Arg2, Arg4);
  if PortStatus=0 then begin
    if TryGetMem(Arg, 291)=0 then begin
      FaxCAddr3View(Arg2, 8);
      FreeApAbsPcl4(Val97);
    end else begin
      with PFields7(pointer(Arg))^ do begin
        Total9 := 0;
        Total10 := 0;
        Total11 := 0;
      end;
      PLongAt0(longint(Arg))^ := Total26;
      with PFields8(pointer(Arg))^ do begin
        with PFields9(Addr2)^ do begin
          SetApKermit16(pointer(Arg));
          Addr3 := @ApKermitRemoveFile2;
          Temp2 := Arg3;
          if (TDataFields(Arg3).v)=0 then begin
            Num9 := TOctetView(Arg3).v;
          end else begin
            Num9 := TDataFields(Arg3).v;
          end;
          if (TOctetView2(Arg3).v)=0 then begin
            Val11 := 1;
          end else begin
            Val11 := TOctetView2(Arg3).v;
          end;
          Val14 := KermitStatesBuffer[(TDataFields2(Arg3).v) - 48];
        end;
        if (TryGetMem(Val12, 1024)=0) or (TryGetMem(Val13, 1024)=0) then begin
          FaxCAddr3View(Arg2, 8);
        end else begin
          if (AllocateApKermit2(pointer(Arg)))=0 then begin
            FaxCAddr3View(Arg2, 8);
          end else begin
            exit;
          end;
        end;
      end;
      FreeApKermit3(Arg);
    end;
  end;
end;
{ Free ap kermit. }
procedure FreeApKermit3(var Arg);
begin
  with PFields10(pointer(Arg))^ do begin
    with PFields11(Addr)^ do begin
      FreeApKermit2(pointer(Arg));
      FreeApAbsPcl4(Val15);
      ReleaseMem(Val16, 1024);
      ReleaseMem(Val17, 1024);
    end;
  end;
  ReleaseMem(Arg, 291);
end;
{ Set the Kermit packet. }
procedure SetApKermit17(Arg: pointer; Arg2: word);
begin
  with PFields12(Arg)^ do begin
    with PFields13(Addr)^ do begin
      if Arg2>1024 then begin
        FaxCAddr3View(Total12, 18904);
      end else begin
        FreeApKermit2(Arg);
        if Arg2>0 then begin
          SetFlag(Val20, 8192);
          with PFields14(@Val19)^ do begin
            Val21 := Val21 or 2;
            Num10 := Arg2;
          end;
          Num6 := Arg2;
        end else begin
          ClearFlag(Val20, 8192);
          with PFields15(@Val19)^ do begin
            Val22 := Val22 and 253;
          end;
          Num6 := 80;
        end;
        if AllocateApKermit2(Arg)=0 then begin
          FaxCAddr3View(Total12, 8);
        end;
      end;
    end;
  end;
end;
{ Set the Kermit packet. }
procedure SetApKermit5(Arg: pointer; Arg2: byte);
begin
  with PFields16(Arg)^ do begin
    with PFields17(Addr)^ do begin
      if (Val23=0) or (Val24=49) or (Val24=50) then begin
        Total13 := UpdateChecksum(Arg2, Num12);
      end;
    end;
    if (Val23=0) or (Val24=51) then begin
      Num11 := UpdateCrcKermit(Arg2, Num11);
    end;
  end;
end;
{ Dispatch the Kermit packet. }
procedure DispatchApKermit2(Arg: pointer);
var
  Buf287: array[1..2] of byte;
  Num43: word absolute Buf287;
  Val98: byte;
  Val99: byte absolute Val98;
  Arg5: array[1..1] of byte;
begin
  with PFields18(Arg)^ do begin
    with PFields19(Addr)^ do begin
      if Val23<>0 then begin
        Val25 := Val24;
      end else begin
        Val25 := 49;
      end;
      case Val25 of
        49: begin
          Num43 := Val26;
          Val99 := ToChar(((Num43 shr 6) + Num43) and 63);
          UIAddr2View(Total12, Val99);
        end;
        50: begin
          Num43 := Num12;
          Val99 := ToChar((Num43 shr 6) and 63);
          UIAddr2View(Total12, Val99);
          Val99 := ToChar(Num43 and 63);
          UIAddr2View(Total12, Val99);
        end;
        51: begin
          Num43 := Num11;
          Val99 := ToChar((Num43 shr 12) and 15);
          UIAddr2View(Total12, Val99);
          Val99 := ToChar((Num43 shr 6) and 63);
          UIAddr2View(Total12, Val99);
          Val99 := ToChar(Num43 and 63);
          UIAddr2View(Total12, Val99);
        end;
      end;
    end;
  end;
end;
{ Put to char. }
procedure PutToChar(Arg: pointer; Arg2: byte);
var
  Arg5: array[1..8] of byte;
begin
  UIAddr2View(PLongAt0(PLongAt0(longint(Arg))^)^, ToChar(Arg2));
end;
{ Set the Kermit packet. }
procedure SetApKermit9(Arg: pointer; Arg2: byte; Arg3: word);
var
  Val100: byte;
  Val101: byte absolute Val100;
begin
  with PFields20(Arg)^ do begin
    with PFields21(Addr)^ do begin
      Total13 := 0;
      Num11 := 0;
      UIAddr2View(Total12, 1);
      if Arg3<=96 then begin
        PutToChar(Arg, TFieldRec(Arg3).v);
        PutToChar(Arg, Val27);
        UIAddr2View(Total12, Arg2);
        SetApKermit5(Arg, ToChar(TFieldRec(Arg3).v));
        SetApKermit5(Arg, ToChar(Val27));
        SetApKermit5(Arg, Arg2);
      end else begin
        dec(Arg3, 2);
        PutToChar(Arg, 0);
        PutToChar(Arg, Val27);
        UIAddr2View(Total12, Arg2);
        Val101 := 32;
        inc(Val101, ToChar(Val27));
        inc(Val101, Arg2);
        PutToChar(Arg, Arg3 div 95);
        inc(Val101, ToChar(Arg3 div 95));
        PutToChar(Arg, Arg3 mod 95);
        inc(Val101, ToChar(Arg3 mod 95));
        Val101 := (Val101 + (Val101 shr 6)) and 63;
        PutToChar(Arg, Val101);
        SetApKermit5(Arg, ToChar(0));
        SetApKermit5(Arg, ToChar(Val27));
        SetApKermit5(Arg, Arg2);
        SetApKermit5(Arg, ToChar(Arg3 div 95));
        SetApKermit5(Arg, ToChar(Arg3 mod 95));
        SetApKermit5(Arg, ToChar(Val101));
      end;
      Num13 := Num14;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApKermitCheckStatus(Arg: pointer; var Arg2; Arg3: word; Arg4: byte);
var
  Buf287: array[1..2] of byte;
  Val102: byte absolute Buf287;
  Num43: word absolute Buf287;
  Buf288: array[1..2] of byte;
  Num44: word absolute Buf288;
begin
  with PFields22(Arg)^ do begin
    with PFields23(Addr)^ do begin
      if Arg3=0 then begin
        exit;
      end;
      ApComCopyData(Addr2, Arg2, Arg3, Val102);
      if (PortStatus<>0) or (Num43<>Arg3) then begin
        FaxCAddr3View(Total12, 12921);
      end else begin
        for Num44 := 1 to Arg3 do begin
          SetApKermit5(Arg, TByteArray2Form2(Arg2)[Num44]);
        end;
      end;
    end;
  end;
end;
{ Call the Kermit packet. }
procedure RunApKermit(Arg: pointer);
begin
  with PFields24(Arg)^ do begin
    with PFields25(Addr)^ do begin
      UIAddr2View(Total12, Val28);
    end;
  end;
end;
{ Process the Kermit packet. }
procedure ProcessApKermit(Arg: pointer; Arg2: byte);
var
  Buf287: array[1..2] of byte;
  Num43: word absolute Buf287;
  Val98: byte;
  Val99: byte absolute Val98;
begin
  with PFields26(Arg)^ do begin
    with PFields27(Addr)^ do begin
      with PFields28(@Val19)^ do begin
        for Val99 := 1 to Val29 do begin
          UIAddr2View(Total12, Val30);
        end;
      end;
    end;
    Num43 := (KermitSendBuffer[Val24 - 48]) + Num15;
    SetApKermit9(Arg, Arg2, Num43);
    ApKermitCheckStatus(Arg, Addr4^, Num15, Arg2);
  end;
  DispatchApKermit2(Arg);
  RunApKermit(Arg);
end;
{ Copy the data to the destination. }
procedure ApKermitCopyData5(Arg: pointer; Arg2: string);
begin
  with PFields29(Arg)^ do begin
    with PFields30(Addr)^ do begin
      Num14 := Inc64(Num14);
    end;
    Num15 := TOctetView5(Arg2).v;
    move(TOctetView6(Arg2).v, Addr4^, Num15);
  end;
  ProcessApKermit(Arg, 69);
end;
{ Set the Kermit packet. }
procedure SetApKermit18(Arg: pointer);
var
  Val100: byte;
  Val101: byte absolute Val100;
  Arg5: array[1..1] of byte;
begin
  with PFields31(Arg)^ do begin
    with PFields32(Addr)^ do begin
      if KermFlag2<>0 then begin
        ApKermitCopyData5(Arg, 'Canceled');
      end else begin
        if Val31<>0 then begin
          Val101 := KermitRecvBuffer[Val24 - 48];
          POctetAt03(Total9)^ := 90;
          SetApKermit9(Arg, 89, Val101 + 1);
          ApKermitCheckStatus(Arg, Addr4^, 1, 89);
          DispatchApKermit2(Arg);
          RunApKermit(Arg);
        end else begin
          Num15 := 1;
          POctetAt03(Total9)^ := 68;
          Num14 := Inc64(Num14);
          ProcessApKermit(Arg, 90);
        end;
      end;
    end;
  end;
end;
{ Call the Kermit packet. }
procedure RunApKermit8(Arg: pointer);
var
  Arg5: array[1..2] of byte;
begin
  with PFields33(Arg)^ do begin
    with PFields34(Addr)^ do begin
      SetApKermit18(Arg);
      FaxCAddr3View(Total12, 9902);
    end;
  end;
end;
{ Return the Kermit packet. }
function GetApKermit14(Arg: pointer): byte;
var
  Arg5: array[1..8] of byte;
begin
  if (PFieldAt121(PLongAt0(PLongAt0(longint(Arg))^)^)^.v)<>0 then begin
    RunApKermit8(Arg);
    GetApKermit14 := 1;
  end else begin
    GetApKermit14 := 0;
  end;
end;
{ Set the Kermit packet. }
procedure SetApKermit2(Arg: pointer);
begin
  with PFields35(Arg)^ do begin
    with PFields36(Addr)^ do begin
      if Val32=0 then begin
        Total14 := 0;
        Num14 := 0;
      end;
      Total15 := 0;
      Total16 := 0;
      Total17 := 0;
      Num16 := 0;
      Num17 := 0;
    end;
  end;
end;
{ Poll the Kermit packet. }
procedure PollApKermit2(Arg: longint; var Arg2; var Arg3; var Arg4);
var
  Val100: byte;
  Val101: byte absolute Val100;
  Buf287: byte;
  Val102: byte absolute Buf287;
  Val98: byte;
  Val99: byte absolute Val98;
  Buf288: byte;
  Val103: byte absolute Buf288;
begin
  with PFields37(pointer(Arg))^ do begin
    Val101 := 0;
    Val102 := 0;
    Val99 := 0;
    Val103 := 0;
    word(Arg4) := 1;
    with PFields38(@Val19)^ do begin
      repeat
        byte(Arg2) := POctetAt02(Total11)^[word(Arg3)];
        inc(word(Arg3));
        if (byte(Arg2)=Val33) and (Val3<>0) and (Val99=0) then begin
          if Val102<>0 then begin
            exit;
          end;
          Val99 := 1;
        end else begin
          if byte(Arg2)=Val34 then begin
            if Val102<>0 then begin
              if Val99<>0 then begin
                byte(Arg2) := byte(Arg2) or 128;
              end;
              exit;
            end else begin
              Val102 := 1;
            end;
          end else begin
            if (byte(Arg2)=Val35) and (Val4<>0) and (Val103=0) then begin
              if Val102<>0 then begin
                if Val99<>0 then begin
                  byte(Arg2) := byte(Arg2) or 128;
                end;
                exit;
              end else begin
                byte(Arg2) := POctetAt02(Total11)^[word(Arg3)];
                inc(word(Arg3));
                Val103 := 1;
                word(Arg4) := UnChar(byte(Arg2));
              end;
            end else begin
              Val101 := 1;
              if (Val99<>0) and (Val3<>0) then begin
                byte(Arg2) := byte(Arg2) or 128;
              end;
              if Val102<>0 then begin
                if ((Val34 or 128)=byte(Arg2)) or ((Val4<>0) and ((Val35 or 128)=byte(Arg2))) or ((Val3<>0) and ((
Val33 or 128)=byte(Arg2))) or (byte(Arg2)=Val35) then begin
                end else begin
                  byte(Arg2) := Ctl(byte(Arg2));
                end;
              end;
            end;
          end;
        end;
      until Val101<>0;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApKermitSetStatus2(Arg: pointer);
var
  Val100: byte;
  Val101: byte absolute Val100;
begin
  with PFields39(Arg)^ do begin
    with PFields40(Addr)^ do begin
      SetPortStatus(9938);
      if Val36<>0 then begin
        Total13 := Total18;
        Num11 := Num18;
      end;
      while (UIAddr3View(Total12)<>0) and (Val36<>7) do begin
        InfoAddrView(Total12, @Val101);
        if PortStatus<>0 then begin
          exit;
        end;
        case Val36 of
          0: begin
            if Val101=1 then begin
              Val36 := 1;
              Total13 := 0;
              Num11 := 0;
              Num19 := 32;
            end;
          end;
          1: begin
            Val36 := 2;
            SetApKermit5(Arg, Val101);
            Val101 := UnChar(Val101);
            Val37 := byte(Val101=0);
            Num20 := Val101;
          end;
          2: begin
            Val36 := 3;
            SetApKermit5(Arg, Val101);
            inc(Num19, Val101);
            Val101 := UnChar(Val101);
            Num21 := Val101;
          end;
          3: begin
            Val5 := Val101;
            SetApKermit5(Arg, Val101);
            inc(Num19, Val101);
            if Val37<>0 then begin
              Val36 := 4;
            end else begin
              Val36 := 7;
            end;
          end;
          4: begin
            Val36 := 5;
            SetApKermit5(Arg, Val101);
            inc(Num19, Val101);
            Val101 := UnChar(Val101);
            Num20 := Val101 * 95;
          end;
          5: begin
            Val36 := 6;
            SetApKermit5(Arg, Val101);
            inc(Num19, Val101);
            Val101 := UnChar(Val101);
            inc(Num20, Val101);
          end;
          6: begin
            Val36 := 7;
            Num19 := ((Num19 shr 6) + Num19) and 63;
            SetApKermit5(Arg, Val101);
            Val101 := UnChar(Val101);
            if Val101=Val38 then begin
              FaxCAddr3View(Total12, 19915);
            end;
            inc(Num20, 2);
          end;
        end;
      end;
      if Val36=7 then begin
        SetPortStatus(9937);
        if Val23<>0 then begin
          dec(Num20, KermFlag4Buffer[Val24 - 48]);
        end else begin
          dec(Num20, KermitWait);
        end;
        if Idx<0 then begin
          Num20 := 0;
        end;
      end else begin
        SetPortStatus(9938);
        Total18 := Total13;
        Num18 := Num11;
      end;
    end;
  end;
end;
{ Return the Kermit packet. }
function GetApKermit15(Arg: pointer; Arg2: integer): word;
begin
  with PFields41(Arg)^ do begin
    inc(Arg2);
    if Val2<Arg2 then begin
      Arg2 := 1;
    end;
  end;
  GetApKermit15 := Arg2;
end;
{ Return the Kermit packet. }
function GetApKermit16(Arg: pointer; Arg2: word): word;
begin
  with PFields42(Arg)^ do begin
    dec(Arg2);
    if Arg2=0 then begin
      Arg2 := Val2;
    end;
  end;
  GetApKermit16 := Arg2;
end;
{ Return the Kermit packet. }
function GetApKermit17(Arg: pointer): byte;
var
  Arg5: array[1..2] of byte;
begin
  with PFields43(Arg)^ do begin
    GetApKermit17 := Buf216[GetApKermit15(Arg, Val39)].v;
  end;
end;
{ Return the Kermit packet. }
function GetApKermit18(Arg: pointer): byte;
var
  Val94: byte;
  Val98: byte;
  Idx4: integer absolute Val98;
begin
  with PFields44(Arg)^ do begin
    GetApKermit18 := 1;
    for Idx4 := 1 to Val2 do begin
      if Buf216[Idx4].v<>0 then begin
        exit;
      end;
    end;
  end;
  GetApKermit18 := 0;
end;
{ Return the Kermit packet. }
function GetApKermit19(Arg: pointer; Arg2: word): word;
var
  Buf288: array[1..2] of byte;
  Idx5: integer absolute Buf288;
begin
  with PFields45(Arg)^ do begin
    GetApKermit19 := 65535;
    for Idx5 := 1 to Val2 do begin
      if Buf217[Idx5].v=Arg2 then begin
        GetApKermit19 := Idx5;
        exit;
      end;
    end;
  end;
end;
{ Set the Kermit packet. }
procedure SetApKermit19(Arg: longint; Arg2: word);
var
  Buf287: array[1..2] of byte;
  Num43: word absolute Buf287;
begin
  with PFields46(pointer(Arg))^ do begin
    Num43 := GetApKermit19(pointer(Arg), Arg2);
    if Num43<>65535 then begin
      Buf216[Num43].v := 0;
    end;
  end;
end;
{ Call the Kermit packet. }
procedure RunApKermit9(Arg: pointer; Arg2: byte);
var
  Buf287: array[1..2] of byte;
  Val102: byte absolute Buf287;
  Num43: word absolute Buf287;
  Buf288: array[1..2] of byte;
  Num44: word absolute Buf288;
  Buf289: array[1..2] of byte;
  Num45: word absolute Buf289;
  Buf290: array[1..2] of byte;
  Val104: byte absolute Buf290;
  Num46: word absolute Buf290;
  Buf291: array[1..2] of byte;
  Num47: word absolute Buf291;
  Buf292: array[1..2] of byte;
  Num48: word absolute Buf292;
  Val105: byte;
  Val106: byte absolute Val105;
  Val107: byte;
  Val108: byte absolute Val107;
  { Initialise the work area. }
  procedure ApKermitClearBuffer2;
  begin
    with PFields47(Arg)^ do begin
      with PFields48(Addr)^ do begin
        Val108 := Temp3(longint(Arg), @Addr5^, 1024);
        inc(Total8, 1024);
      end;
    end;
    Num44 := 1;
    Num47 := 1024;
  end;
begin
  with PFields49(Arg)^ do begin
    with PFields50(Addr6)^ do begin
      Num43 := (word(Arg2) - 1) * Num22;
      Num45 := Num43 + Buf218[Arg2].v;
      Num44 := 1;
      Val108 := 0;
      repeat
        PollApKermit2(longint(Arg), Val106, Val102, Val104);
        if Num46=1 then begin
          POctetAt0(Total19)^[Num44] := Val106;
          inc(Num44);
        end else begin
          Num47 := 1024 - (Num44 - 1);
          Num48 := Num46;
          repeat
            if Num47>=Num48 then begin
              fillchar(POctetAt0(Total19)^[Num44], Num48, Val106);
              inc(Num44, Num48);
              Num48 := 0;
            end else begin
              fillchar(POctetAt0(Total19)^[Num44], Num47, Val106);
              inc(Num44, Num47);
              dec(Num48, Num47);
            end;
            if Num44=1025 then begin
              ApKermitClearBuffer2;
            end;
          until (Num48=0) or (Val108<>0);
        end;
        if Num44=1025 then begin
          ApKermitClearBuffer2;
        end;
      until (Num43=Num45) or (Val108<>0);
      if Num44<>1 then begin
        Val108 := Temp4(longint(Arg), @Addr7^, Num44 - 1);
        inc(Total20, Num44 - 1);
      end;
    end;
  end;
end;
{ Return the Kermit packet. }
function GetApKermit20(Arg: longint; Arg2: byte; Arg3: byte): byte;
var
  Val94: byte;
  Val98: byte;
  Idx4: integer absolute Val98;
begin
  with PFields51(pointer(Arg))^ do begin
    Idx4 := Arg2 - Arg3;
    if Idx4>0 then begin
      GetApKermit20 := byte(Idx4<32);
    end else begin
      GetApKermit20 := byte(abs(Idx4)>32);
    end;
  end;
end;
{ Return the Kermit packet. }
function GetApKermit21(Arg: pointer): byte;
begin
  with PFields52(Arg)^ do begin
    if Val2=1 then begin
      GetApKermit21 := Val41;
    end else begin
      GetApKermit21 := Buf222[Val42].v;
    end;
  end;
end;
{ Return the Kermit packet. }
function GetApKermit22(Arg: pointer): byte;
var
  Buf287: byte;
  Val102: byte absolute Buf287;
  Buf288: array[1..2] of byte;
  Val103: byte absolute Buf288;
begin
  with PFields53(Arg)^ do begin
    with PFields54(Addr)^ do begin
      if Val2=1 then begin
        GetApKermit22 := Val41;
      end else begin
        Val102 := GetApKermit16(Arg, Val39);
        Val103 := 0;
        repeat
          with PFields55(@Buf223[Val102])^ do begin
            if (Val43<>0) or (Val44=0) then begin
              inc(Val103);
            end;
          end;
          Val102 := GetApKermit16(Arg, Val102);
        until Val102=Val39;
        inc(Val103, Val41);
        if Val103>64 then begin
          dec(Val103, 64);
        end;
        GetApKermit22 := Val103;
      end;
    end;
  end;
end;
{ Return the Kermit packet. }
function GetApKermit23(Arg: longint; Arg2: byte; Arg3: byte): byte;
begin
  with PFields56(pointer(Arg))^ do begin
    if Arg2>Arg3 then begin
      GetApKermit23 := Arg2 - Arg3;
    end else begin
      GetApKermit23 := (Arg2 + 64) - Arg3;
    end;
  end;
end;
{ Copy the data to the destination. }
procedure ApKermitCopyData6(Arg: pointer; Arg2: byte);
var
  Val100: byte;
  Val101: byte absolute Val100;
  Buf287: byte;
  Val102: byte absolute Buf287;
  Buf288: array[1..2] of byte;
  Num44: word absolute Buf288;
  Buf289: array[1..2] of byte;
  Num45: word absolute Buf289;
begin
  with PFields57(Arg)^ do begin
    with PFields58(Addr)^ do begin
      Val102 := Buf222[Val39].v;
      if (GetApKermit20(longint(Arg), Arg2, Val102))<>0 then begin
        Num45 := GetApKermit23(longint(Arg), Arg2, Val102);
        for Num44 := 1 to Num45 do begin
          Val39 := GetApKermit15(Arg, Val39);
          if Val39=Val42 then begin
            if Buf216[Val42].v<>0 then begin
              RunApKermit9(Arg, Val42);
              Buf216[Val42].v := 0;
              Buf224[Val42].v := 0;
            end;
            Val42 := GetApKermit15(Arg, Val42);
          end;
        end;
        Num44 := Val39;
      end else begin
        Val101 := Val102;
        Num44 := Val39;
        while Val101<>Arg2 do begin
          Val101 := Dec64(Val101);
          Num44 := GetApKermit16(Arg, Num44);
        end;
      end;
      Buf217[Num44].v := Arg2;
      Buf224[Num44].v := 1;
      Buf225[Num44].v := Num20;
      Buf216[Num44].v := 1;
      move(Addr4^, POctetAt02(Total11)^[(Num44 - 1) * Num6], Num20);
    end;
  end;
end;
{ Call the Kermit packet. }
procedure RunApKermit5(Arg: longint);
begin
  with PFields59(pointer(Arg))^ do begin
    SetApKermit9(pointer(Arg), 78, 3);
    DispatchApKermit2(pointer(Arg));
    RunApKermit(pointer(Arg));
  end;
end;
{ Set the Kermit packet. }
procedure SetApKermit20(Arg: pointer; Arg2: byte);
var
  Val100: byte;
  Val101: byte absolute Val100;
  Buf287: byte;
  Val102: byte absolute Buf287;
begin
  with PFields60(Arg)^ do begin
    with PFields61(Addr)^ do begin
      Val101 := KermitEndBuffer[Val24 - 48];
      Val102 := Val27;
      Num14 := Arg2;
      SetApKermit9(Arg, 89, Val101);
      DispatchApKermit2(Arg);
      RunApKermit(Arg);
      Num14 := Val102;
    end;
  end;
end;
{ Return the Kermit packet. }
function GetApKermit24(Arg: pointer; Arg2: byte): word;
var
  Buf288: array[1..2] of byte;
  Val103: byte absolute Buf288;
  Num44: word absolute Buf288;
  Buf289: array[1..2] of byte;
  Num45: word absolute Buf289;
  Buf290: array[1..2] of byte;
  Num46: word absolute Buf290;
  Buf291: array[1..2] of byte;
  Val109: byte absolute Buf291;
  Num47: word absolute Buf291;
  Val110: byte;
  Val111: byte absolute Val110;
begin
  with PFields62(Arg)^ do begin
    with PFields63(Addr)^ do begin
      Num44 := (word(Arg2) - 1) * Num6;
    end;
    Num46 := Num44 + Buf226[Arg2].v;
  end;
  Num45 := 1;
  repeat
    PollApKermit2(longint(Arg), Val111, Val103, Val109);
    inc(Num45, Num47);
  until Num44=Num46;
  GetApKermit24 := Num45 - 1;
end;
{ Check the result of the port operation. }
procedure ApKermitSetStatus3(Arg: pointer);
var
  Buf287: array[1..2] of byte;
  Num43: word absolute Buf287;
  Buf288: array[1..2] of byte;
  Num44: word absolute Buf288;
begin
  with PFields64(Arg)^ do begin
    with PFields65(Addr)^ do begin
      SetPortStatus(0);
      if (((GetApKermit20(longint(Arg), Val41, GetApKermit21(Arg)))<>0) or (GetApKermit21(Arg)=Num21)) and (((
  GetApKermit20(longint(
Arg), GetApKermit22(Arg), Val41))<>0) or (GetApKermit22(Arg)=Num21)) then begin
        ApKermitCopyData6(Arg, Val41);
        if PortStatus<>0 then begin
          exit;
        end;
        if (GetApKermit20(longint(Arg), Val41, Val27))<>0 then begin
          Num43 := Num14;
          repeat
            RunApKermit5(longint(Arg));
            Num43 := Inc64(Num43);
          until Num43=Num21;
        end else begin
          if Num21=Num14 then begin
            Num44 := GetApKermit24(Arg, Val39);
            inc(Total16, Num44);
            dec(Total14, Num44);
            Total17 := ElapsedTime(Temp5);
          end;
        end;
        SetApKermit20(Arg, Val41);
        Num14 := Inc64(Buf217[Val39].v);
      end else begin
        Num14 := Num14;
      end;
    end;
  end;
end;
{ Return the Kermit packet. }
function GetApKermit25(Arg: pointer; Arg2: byte; Arg3: byte): byte;
begin
  with PFields66(Arg)^ do begin
    inc(Arg2, Arg3);
    if Arg2>Val2 then begin
      dec(Arg2, Val2);
    end;
  end;
  GetApKermit25 := Arg2;
end;
{ Check the result of the port operation. }
procedure ApKermitSetStatus4(Arg: pointer);
var
  Buf287: array[1..2] of byte;
  Num43: word absolute Buf287;
  Buf288: array[1..2] of byte;
  Val103: byte absolute Buf288;
  Num44: word absolute Buf288;
begin
  with PFields67(Arg)^ do begin
    with PFields68(Addr)^ do begin
      Num43 := GetApKermit25(Arg, Val39, 1);
      Num44 := Num43;
      repeat
        with PFields69(@Buf223[Num44])^ do begin
          if Val44<>0 then begin
            if Val43<>0 then begin
              RunApKermit9(Arg, Val103);
            end else begin
              SetPortStatus(2930);
              FaxCAddr3View(Total12, 2930);
              exit;
            end;
          end;
        end;
        Num44 := GetApKermit25(Arg, Val103, 1);
      until Num44=Num43;
    end;
  end;
end;
{ Check the file operation. }
procedure ApKermitRemoveFile2(Arg: pointer);
begin
  with PFields70(Arg)^ do begin
    with PFields71(Addr)^ do begin
      if Val9<>0 then begin
        ApAbsPclWriteBlock(Arg);
        if (Num23>=1) and ((POctetAt03(Total9)^)=68) then begin
          erase(Temp6);
          if ioresult=0 then begin
          end;
        end;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApKermitSetStatus5(Arg: pointer);
var
  Val100: byte;
  Val101: byte absolute Val100;
  Buf288: array[1..3] of byte;
  Num44: word absolute Buf288;
  Buf289: array[1..2] of byte;
  Num45: word absolute Buf289;
  Buf290: array[1..2] of byte;
  Num46: word absolute Buf290;
begin
  with PFields72(Arg)^ do begin
    with PFields73(Addr)^ do begin
      if Num20>1024 then begin
        Num20 := 1024;
      end;
      Num23 := Num20;
      if Num24<>1 then begin
        Total13 := Total18;
        Num11 := Num18;
      end;
      if Val23<>0 then begin
        Val25 := Val24;
      end else begin
        Val25 := 49;
      end;
      while UIAddr3View(Total12)<>0 do begin
        InfoAddrView(Total12, @Val101);
        case Val45 of
          0: begin
            POctetAt0(Total9)^[Num24] := Val101;
            SetApKermit5(Arg, Val101);
            inc(Num24);
            if Num24>Num20 then begin
              Val45 := 1;
            end;
          end;
          1: begin
            Val46 := UnChar(Val101);
            if Val25=49 then begin
              Num44 := Val26;
              Num44 := ((Num44 shr 6) + Num44) and 63;
              if Val46<>Num44 then begin
                FaxCAddr3View(Total12, 9915);
              end else begin
                SetPortStatus(9954);
              end;
              exit;
            end else begin
              Val45 := 2;
            end;
          end;
          2: begin
            Val47 := UnChar(Val101);
            if Val25=50 then begin
              Num44 := (Total13 shr 6) and 63;
              Num45 := Total13 and 63;
              if (Val46<>Num44) or (Val47<>Num45) then begin
                FaxCAddr3View(Total12, 9915);
              end else begin
                SetPortStatus(9954);
              end;
              exit;
            end else begin
              Val45 := 3;
            end;
          end;
          3: begin
            Val48 := UnChar(Val101);
            Num44 := (Num11 shr 12) and 15;
            Num45 := (Num11 shr 6) and 63;
            Num46 := Num11 and 63;
            if (Val46<>Num44) or (Val47<>Num45) or (Val48<>Num46) then begin
              FaxCAddr3View(Total12, 9915);
            end else begin
              SetPortStatus(9954);
            end;
            exit;
          end;
        end;
      end;
      SetPortStatus(9955);
      Total18 := Total13;
    end;
    Num18 := Num11;
  end;
end;
{ Copy the data to the destination. }
procedure ApKermitCopyData(Arg: pointer);
var
  Buf293: array[1..68] of byte;
  Temp25: TStr67 absolute Buf293;
  Val94: array[1..8] of byte;
  Val112: byte;
  Temp26: string absolute Val112;
  Temp27: TStr8 absolute Val112;
  Buf294: array[1..5] of byte;
  Temp28: string absolute Buf294;
  Temp29: TStr4 absolute Buf294;
begin
  with PFields74(Arg)^ do begin
    with PFields75(Addr)^ do begin
      move(Addr4^, Val50, Num23);
      Val51 := Val49;
      if FlagIsSet(Num25, 2)=0 then begin
        fsplit(Temp7, Temp25, Temp27, Temp29);
        Temp8 := GetStrCase(Temp9)+Temp26+Temp28;
        Temp8 := UpperText(Temp7);
      end;
    end;
  end;
end;
{ Set the Kermit packet. }
procedure SetApKermit14(Arg: pointer);
var
  Val100: byte;
  Val101: byte absolute Val100;
  Arg5: array[1..1] of byte;
begin
  with PFields76(Arg)^ do begin
    with PFields77(Addr)^ do begin
      SetApKermit9(Arg, 83, 16);
      with PFields78(@Val19)^ do begin
        Val52 := Val52 and 31;
        PutToChar(Arg, Val44);
        PutToChar(Arg, Val53);
        PutToChar(Arg, Val29);
        UIAddr2View(Total12, Ctl(Val30));
        PutToChar(Arg, Val54);
        UIAddr2View(Total12, Val43);
        UIAddr2View(Total12, Val55);
        UIAddr2View(Total12, Val56);
        UIAddr2View(Total12, Val57);
        PutToChar(Arg, Val21);
        PutToChar(Arg, Val52);
        PutToChar(Arg, Num10 div 95);
        PutToChar(Arg, Num10 mod 95);
        Val101 := Val56;
        Val56 := 49;
        SetApKermit5(Arg, ToChar(Val44));
        SetApKermit5(Arg, ToChar(Val53));
        SetApKermit5(Arg, ToChar(Val29));
        SetApKermit5(Arg, Ctl(Val30));
        SetApKermit5(Arg, ToChar(Val54));
        SetApKermit5(Arg, Val43);
        SetApKermit5(Arg, Val55);
        SetApKermit5(Arg, Val101);
        SetApKermit5(Arg, Val57);
        SetApKermit5(Arg, ToChar(Val21));
        SetApKermit5(Arg, ToChar(Val52));
        SetApKermit5(Arg, ToChar(Num10 div 95));
        SetApKermit5(Arg, ToChar(Num10 mod 95));
        DispatchApKermit2(Arg);
        RunApKermit(Arg);
        FlushInBuffer(Total12);
        Val56 := Val101;
      end;
    end;
  end;
end;
{ Ap kermit write text. }
procedure ApKermitWriteText(Arg: pointer);
var
  Buf287: array[1..2] of byte;
  Idx6: integer absolute Buf287;
begin
  with PFields79(Arg)^ do begin
    for Idx6 := 1 to Idx2 do begin
      write(output, chr(POctetAt0(Total9)^[Idx6]));
    end;
  end;
end;
{ Copy the data to the destination. }
procedure ApKermitCopyData7(Arg: pointer; Arg2: word);
var
  Buf287: array[1..2] of byte;
  Num43: word absolute Buf287;
begin
  with PFields80(Arg)^ do begin
    with PFields81(Addr)^ do begin
      Num15 := Buf225[Arg2].v;
      move(POctetAt02(Total11)^[(Arg2 - 1) * Num6], Addr4^, Num15);
      Num43 := Num14;
      Num14 := Buf217[Arg2].v;
      ProcessApKermit(Arg, 68);
      Num14 := Num43;
    end;
  end;
end;
{ Copy the data to the destination. }
procedure ApKermitCopyData2(Arg: pointer);
var
  Val94: array[1..78] of byte;
  Val113: byte;
  Val114: byte absolute Val113;
  Val115: byte;
  Val116: byte absolute Val115;
  Temp30: TStr79 absolute Val115;
begin
  with PFields82(Arg)^ do begin
    with PFields83(Addr)^ do begin
      if FlagIsSet(Num25, 8)<>0 then begin
        Temp30 := Temp7;
      end else begin
        Temp30 := StrCaseCopyText3(Temp7);
      end;
    end;
    move(Val114, Addr4^, Val116);
    Num15 := Val116;
  end;
  ProcessApKermit(Arg, 70);
end;
{ Check the result of the port operation. }
procedure ApKermitSetStatus6(Arg: pointer);
var
  Val100: byte;
  Val101: byte absolute Val100;
  Val94: byte;
  Val98: byte;
  Num49: word absolute Val98;
  Val95: byte;
  Val117: byte;
  Val118: byte absolute Val117;
  Num50: word absolute Val117;
  Val119: byte;
  Val120: byte;
  Num51: word absolute Val120;
begin
  with PFields84(Arg)^ do begin
    with PFields85(Addr)^ do begin
      SetPortStatus(0);
      Val4 := 0;
      Val3 := 0;
      Temp10 := KermitRemoteView;
      move(Addr4^, Val58, Num20);
      Val101 := Val59;
      if (Val101=Val60) and (((Val101>32) and (Val101<63)) or ((Val101>95) and (Val101<127))) then begin
        Val4 := 1;
      end;
      Val101 := Val61;
      if ((Val101>32) and (Val101<63)) or ((Val101>95) and (Val101<127)) then begin
        Val3 := 1;
        Val62 := Val61;
      end;
      if Val3=0 then begin
        Val101 := Val62;
        if (((Val101>32) and (Val101<63)) or ((Val101>95) and (Val101<127))) and (Val61=89) then begin
          Val3 := 1;
        end;
      end;
      if ((Val63 and 2)<>0) and (FlagIsSet(Num25, 8192)<>0) then begin
        Val64 := Val64 or 2;
        with PFields86(Addr4)^ do begin
          Num49 := ((UnChar(POctetAt11(Total9)^.v)) * 95) + UnChar(Val70);
        end;
        if Num49=0 then begin
          Num26 := Val19;
        end else begin
          if (Num49>0) and (Num49<=1024) then begin
            Num26 := Num49;
          end else begin
            Num26 := 500;
          end;
        end;
        Val7 := 1;
      end;
      Num50 := Val2;
      if ((Val63 and 4)<>0) and (FlagIsSet(Num25, 16384)<>0) then begin
        Val64 := Val64 or 4;
        Val101 := Val65 and 31;
        if Val101<Val66 then begin
          Val66 := Val101;
          Num50 := Val101;
        end;
      end else begin
        Num50 := 1;
        Val66 := 1;
      end;
      if Val67=23 then begin
        if (Val68>=49) and (Val68<=51) then begin
          Val24 := Val68;
        end else begin
          if Val24<>Val68 then begin
            Val24 := 49;
          end;
        end;
      end;
      Val69 := KermitStatesBuffer[Val24 - 48];
      Num51 := Num6;
      with PFields87(@Val19)^ do begin
        if Val7<>0 then begin
          Num51 := Num27;
        end else begin
          Num51 := Val71;
        end;
      end;
      if Num50>1 then begin
        Num8 := KermNum4;
      end else begin
        Num8 := KermNum3;
      end;
      if (Val2<>Num50) or (Num51<>Num6) then begin
        FreeApKermit2(Arg);
        Val2 := Val118;
        Num6 := Num51;
        if AllocateApKermit2(Arg)=0 then begin
          FaxCAddr3View(Total12, 8);
        end;
      end;
    end;
  end;
end;
{ Copy the data to the destination. }
procedure ApKermitCopyData4(Arg: pointer);
var
  Val100: byte;
  Val101: byte absolute Val100;
begin
  with PFields88(Arg)^ do begin
    with PFields89(Addr)^ do begin
      move(Val19, Addr4^, 13);
      POctetAt11(Total9)^.v := Num26 div 95;
      POctetAt12(Total9)^.v := Num26 mod 95;
      Val101 := 16;
      SetApKermit9(Arg, 89, Val101);
      PutToChar(Arg, POctetAt03(Total9)^);
      SetApKermit5(Arg, ToChar(POctetAt03(Total9)^));
      PutToChar(Arg, POctetAt1(Total9)^.v);
      SetApKermit5(Arg, ToChar(POctetAt1(Total9)^.v));
      PutToChar(Arg, POctetAt2(Total9)^.v);
      SetApKermit5(Arg, ToChar(POctetAt2(Total9)^.v));
      UIAddr2View(Total12, Ctl(POctetAt3(Total9)^.v));
      SetApKermit5(Arg, Ctl(POctetAt3(Total9)^.v));
      PutToChar(Arg, POctetAt4(Total9)^.v);
      SetApKermit5(Arg, ToChar(POctetAt4(Total9)^.v));
      UIAddr2View(Total12, POctetAt5(Total9)^.v);
      SetApKermit5(Arg, POctetAt5(Total9)^.v);
      UIAddr2View(Total12, POctetAt6(Total9)^.v);
      SetApKermit5(Arg, POctetAt6(Total9)^.v);
      UIAddr2View(Total12, POctetAt7(Total9)^.v);
      SetApKermit5(Arg, POctetAt7(Total9)^.v);
      UIAddr2View(Total12, POctetAt8(Total9)^.v);
    end;
    SetApKermit5(Arg, POctetAt8(Total9)^.v);
    PutToChar(Arg, POctetAt9(Total9)^.v);
    SetApKermit5(Arg, ToChar(POctetAt9(Total9)^.v));
    PutToChar(Arg, POctetAt10(Total9)^.v);
    SetApKermit5(Arg, ToChar(POctetAt10(Total9)^.v));
    PutToChar(Arg, POctetAt11(Total9)^.v);
    SetApKermit5(Arg, ToChar(POctetAt11(Total9)^.v));
    PutToChar(Arg, POctetAt12(Total9)^.v);
    SetApKermit5(Arg, ToChar(POctetAt12(Total9)^.v));
    DispatchApKermit2(Arg);
    RunApKermit(Arg);
    Val23 := 1;
  end;
end;
{ Check the result of the port operation. }
function ApKermitCheckStatus2(Arg: pointer): byte;
begin
  with PFields90(Arg)^ do begin
    with PFields91(Addr)^ do begin
      Val72 := 1;
      if (PortStatus mod 10000)=9902 then begin
        ApKermitCheckStatus2 := 1;
      end else begin
        inc(Num16);
        inc(Num17);
        ApKermitCheckStatus2 := byte(Num16>Num28);
      end;
    end;
  end;
end;
{ Call the Kermit packet. }
procedure RunApKermit6(Arg: pointer);
var
  Buf287: array[1..2] of byte;
  Num43: word absolute Buf287;
  Buf288: array[1..2] of byte;
  Num44: word absolute Buf288;
  Buf289: array[1..2] of byte;
  Num45: word absolute Buf289;
  Buf290: array[1..2] of byte;
  Val104: byte absolute Buf290;
  Num46: word absolute Buf290;
  Val121: byte;
  Val122: byte absolute Val121;
  Val94: byte;
  Val110: byte;
  Num52: word absolute Val110; label Branch;
  { Return the Kermit packet. }
  function GetApKermit26(Val123: byte; var Temp31): byte;
  var
    Val94: byte;
    Val124: byte;
    Num53: word absolute Val124;
  begin
    with PFields92(Arg)^ do begin
      with PFields93(Addr)^ do begin
        Num53 := Num43;
        word(Temp31) := 1;
        while (Num53<=Num29) and ((POctetAt0(Total10)^[Num53])=Val123) and (word(Temp31)<94) do begin
          inc(word(Temp31));
          inc(Num53);
        end;
        GetApKermit26 := byte(Val6<word(Temp31));
      end;
    end;
  end;
  { Check the result of the port operation. }
  function ApKermitSetStatus7: byte;
  begin
    with PFields94(Arg)^ do begin
      with PFields95(Addr6)^ do begin
        ApKermitSetStatus7 := 0;
        if (Val73=0) or (Num43<=Num30) then begin
          if Num43>1024 then begin
            Num30 := 1024;
            Val73 := Temp11(longint(Arg), @Addr7^, @Val74);
            if (Val73<>0) and (Num30=0) then begin
              exit;
            end;
            if PortStatus=0 then begin
              Num43 := 1;
              inc(Total20, Num30);
            end else begin
              RunApKermit8(Arg);
              exit;
            end;
          end;
          ApKermitSetStatus7 := 1;
        end;
      end;
    end;
  end;
begin
  with PFields96(Arg)^ do begin
    with PFields97(Addr8)^ do begin
      if (Val75<>0) and (Num31>Num32) then begin
        SetPortStatus(9908);
      end else begin
        with PFields98(@Val76)^ do begin
          Num43 := Num31;
          Num44 := 1;
          Num52 := 0;
          if Val77<>0 then begin
            Num45 := Num33 - 5;
          end else begin
            Num45 := Val76 - 5;
          end;
          while Num44<Num45 do begin
            Val122 := POctetAt0(Total21)^[Num43];
            inc(Num43);
            inc(Num52);
            if (Val78<>0) and (GetApKermit26(Val122, Val104)<>0) then begin
              POctetAt0(Total22)^[Num44] := Val80;
              POctetAt0(Total22)^[Num44 + 1] := ToChar(Val104);
              inc(Num44, 2);
              inc(Num43, Num46 - 1);
              inc(Num52, Num46 - 1);
            end;
            if Val79<>0 then begin
              if (Val122=Val81) or ((Val81 or 128)=Val122) then begin
                if IsHiBit(Val122)<>0 then begin
                  POctetAt0(Total22)^[Num44] := Val81;
                  inc(Num44);
                end;
                POctetAt0(Total22)^[Num44] := Val82;
                POctetAt0(Total22)^[Num44 + 1] := Val81;
                inc(Num44, 2);
                goto Branch;
              end else begin
                if IsHiBit(Val122)<>0 then begin
                  Val122 := Val122 and 127;
                  POctetAt0(Total22)^[Num44] := Val81;
                  inc(Num44);
                end;
              end;
            end;
            if IsCtl(Val122)<>0 then begin
              POctetAt0(Total22)^[Num44] := Val82;
              POctetAt0(Total22)^[Num44 + 1] := Ctl(Val122);
              inc(Num44, 2);
            end else begin
              if (Val122=Val82) or (HiBit(Val82)=Val122) then begin
                POctetAt0(Total22)^[Num44] := Val82;
                POctetAt0(Total22)^[Num44 + 1] := Val122;
                inc(Num44, 2);
              end else begin
                if (Val78<>0) and ((Val122=Val80) or (HiBit(Val80)=Val122)) then begin
                  POctetAt0(Total22)^[Num44] := Val82;
                  POctetAt0(Total22)^[Num44 + 1] := Val122;
                  inc(Num44, 2);
                end else begin
                  POctetAt0(Total22)^[Num44] := Val122;
                  inc(Num44);
                end;
              end;
            end;
            Branch: ;
            if ApKermitSetStatus7=0 then begin
              Num34 := Num44 - 1;
              dec(Total23, Num52);
              inc(Total24, Num52);
              Total25 := ElapsedTime(Temp12);
              Num31 := Num43;
              exit;
            end;
          end;
        end;
        Num34 := Num44 - 1;
        dec(Total23, Num52);
        inc(Total24, Num52);
        Total25 := ElapsedTime(Temp12);
        Num31 := Num43;
      end;
    end;
  end;
end;
{ Start the timeout. }
procedure ApKermitSetStatusFile(Arg: pointer);
begin
  with PFields99(Arg)^ do begin
    with PFields100(Addr)^ do begin
      Val67 := 30;
      ApKermitCopyData(Arg);
      Temp13(longint(Arg), 0);
      Val83 := 0;
      if (Temp14(longint(Arg)))=0 then begin
        SetApKermit18(Arg);
        Val83 := 1;
      end else begin
        Total8 := 0;
        Num14 := Inc64(Num21);
        Num16 := 0;
        NewTimer(Val87, 1);
        Val84 := 0;
        Total14 := 0;
        Total16 := 0;
        Num17 := 0;
        Total15 := 0;
        SetPortStatus(0);
        Temp15(longint(Arg));
        if PortStatus=0 then begin
          Val31 := 1;
          SetApKermit20(Arg, Val41);
          Val39 := 1;
          Val42 := 1;
          fillchar(Val85, 189, 0);
          Num35 := Num21;
          Val67 := 26;
          NewTimer(Val86, Num37);                                       { Start the timeout. }
        end else begin
          if PortStatus=9911 then begin
            Val83 := 1;
            ApKermitCopyData5(Arg, 'Not allowed to overwrite existing file');
            SetPortStatus(9911);
          end else begin
            Num36 := PortStatus;
            ApKermitCopyData5(Arg, 'Error opening or writing file');
            SetPortStatus(Num36);
          end;
        end;
      end;
    end;
  end;
end;
{ Start the timeout. }
procedure ApKermitSetStatus8(Arg: pointer);
begin
  with PFields101(Arg)^ do begin
    with PFields102(Addr)^ do begin
      POctetAt107(Total12)^.v := 1;
      Val89 := 0;
      SetPortStatus(0);
      Num14 := 0;
      Val31 := 0;
      Val88 := 0;
      Total14 := 0;
      Total16 := 0;
      Num17 := 0;
      Val72 := 1;
      Val67 := 21;
      Val36 := 0;
      Num36 := 0;
      fillchar(Val85, 189, 0);
      Total17 := 0;
      SetApKermit2(Arg);
      ShowFirstStatus(Arg);
      NewTimer(Val90, Num38);
    end;
    Val39 := 1;
    Val42 := 1;
    Val84 := 0;
    Val23 := 0;
  end;
end;
{ Start the timeout. }
function ApKermitSetStatusProtocol(Arg: pointer): byte;
begin
  with PFields103(Arg)^ do begin
    with PFields104(Addr)^ do begin
      SetPortStatus(Num36);
      if (PortStatus<>9902) and (GetApKermit14(Arg)<>0) then begin
        SetPortStatus(9902);
        NewTimer(Val86, KermNum);
        Val67 := 29;
      end;
      if (Val72<>0) or (TimerExpired(Temp17)<>0) then begin
        if Val84<>0 then begin
          Total17 := ElapsedTime(Temp5);
        end;
        Temp18(longint(Arg), 0, 0);
        NewTimer(Val90, Num38);
        Val72 := 0;
      end;
      if Val67 in [22, 24, 26] then begin
        if UIAddr3View(Total12)<>0 then begin
          ApKermitSetStatus2(Arg);
          case PortStatus of
            0, 9938, 9937: begin
            end;
            else begin
              if ApKermitCheckStatus2(Arg)<>0 then begin
                Val67 := 30;
              end;
            end;
          end;
        end else begin
          if TimerExpired(Temp16)<>0 then begin
            if ApKermitCheckStatus2(Arg)<>0 then begin
              Val67 := 30;
            end else begin
              SetPortStatus(2923);
            end;
          end else begin
            SetPortStatus(9938);
          end;
        end;
      end;
      if Val67 in [23, 25, 27] then begin
        if UIAddr3View(Total12)<>0 then begin
          ApKermitSetStatus5(Arg);
          case PortStatus of
            0, 9955, 9954: begin
            end;
            else begin
              Val72 := 1;
              if ApKermitCheckStatus2(Arg)<>0 then begin
                Val67 := 30;
              end;
            end;
          end;
        end else begin
          if TimerExpired(Temp16)<>0 then begin
            Val72 := 1;
            if ApKermitCheckStatus2(Arg)<>0 then begin
              Val67 := 30;
            end else begin
              SetPortStatus(2923);
            end;
          end else begin
            SetPortStatus(9955);
          end;
        end;
      end;
      case Val67 of
        21: begin
          Num14 := 0;
          NewTimer(Val86, Num37);                                       { Start the timeout. }
          Val67 := 22;
          Num20 := 0;
        end;
        22: begin
          case PortStatus of
            9937: begin
              Val67 := 23;
              Val45 := KermitStartBuffer[shortint(byte(Num20=0))];
              Num24 := 1;
            end;
            9938: begin
            end;
            else begin
              NewTimer(Val86, Num37);
            end;
          end;
        end;
        23: begin
          case PortStatus of
            9954: begin
              case Val5 of
                83: begin
                  ApKermitSetStatus6(Arg);
                  if PortStatus=0 then begin
                    ApKermitCopyData4(Arg);
                    Num16 := 0;
                    Val67 := 24;
                  end else begin
                    Val67 := 30;
                  end;
                end;
                69: begin
                  Val67 := 30;
                end;
                else begin
                  Val67 := 22;
                  NewTimer(Val86, Num37);                               { Start the timeout. }
                end;
              end;
            end;
            9955: begin
            end;
            else begin
              Val67 := 22;
              NewTimer(Val86, Num37);
            end;
          end;
        end;
        24: begin
          case PortStatus of
            9937: begin
              Val67 := 25;
              Val45 := KermitStartBuffer[shortint(byte(Num20=0))];
              Num24 := 1;
            end;
            9938: begin
            end;
            else begin
              RunApKermit5(longint(Arg));
            end;
          end;
        end;
        25: begin
          case PortStatus of
            9954: begin
              case Val5 of
                70: begin
                  ApKermitSetStatusFile(Arg);
                end;
                83: begin
                  ApKermitSetStatus6(Arg);
                  if PortStatus=0 then begin
                    ApKermitCopyData4(Arg);
                    Num16 := 0;
                    Val67 := 24;
                  end else begin
                    Val67 := 30;
                  end;
                end;
                88: begin
                  if FlagIsSet(Num25, 4096)<>0 then begin
                    ApKermitWriteText(Arg);
                  end;
                end;
                66: begin
                  SetApKermit20(Arg, Val41);
                  Val67 := 28;
                end;
                90: begin
                  SetApKermit20(Arg, Val41);
                  if ApKermitCheckStatus2(Arg)<>0 then begin
                    ApKermitCopyData5(Arg, 'Failed to syncronize protocol');
                    Val67 := 30;
                  end;
                  Val67 := 24;
                end;
                else begin
                  Val67 := 30;
                end;
              end;
            end;
            9955: begin
            end;
            else begin
              Val67 := 24;
              RunApKermit5(longint(Arg));
              NewTimer(Val86, Num37);                                   { Start the timeout. }
            end;
          end;
        end;
        26: begin
          case PortStatus of
            9937: begin
              Val67 := 27;
              Val45 := KermitStartBuffer[shortint(byte(Num20=0))];
              Num24 := 1;
            end;
            9938: begin
            end;
            else begin
              NewTimer(Val86, Num37);
            end;
          end;
        end;
        27: begin
          case PortStatus of
            9954: begin
              case Val5 of
                68: begin
                  Val72 := 1;
                  ApKermitSetStatus3(Arg);
                  if PortStatus=0 then begin
                    Num16 := 0;
                    Val67 := 26;
                    NewTimer(Val86, Num37);                             { Start the timeout. }
                  end else begin
                    Num36 := PortStatus;
                    SetApKermit18(Arg);
                    SetPortStatus(Num36);
                    Val67 := 30;
                  end;
                end;
                90: begin
                  if (POctetAt03(Total9)^)=68 then begin
                    Val67 := 30;
                    SetPortStatus(9902);
                  end else begin
                    ApKermitSetStatus4(Arg);
                    Temp19(longint(Arg));
                    SetPortStatus(0);
                    Temp13(longint(Arg), 1);
                    Val31 := 0;
                    SetApKermit20(Arg, Val41);
                    Num14 := GetApKermit15(Arg, Idx3);
                    Num16 := 0;
                    Val67 := 24;
                    Val84 := 0;
                  end;
                end;
                70: begin
                  SetApKermit20(Arg, Val41);
                  if ApKermitCheckStatus2(Arg)<>0 then begin
                    ApKermitCopyData5(Arg, 'Failed to syncronize protocol');
                    Val67 := 30;
                  end else begin
                    NewTimer(Val86, Num37);                             { Start the timeout. }
                  end;
                end;
              end;
            end;
            9955: begin
            end;
            else begin
              if Val2=1 then begin
                RunApKermit5(longint(Arg));
              end;
              Val67 := 26;
              NewTimer(Val86, Num37);
            end;
          end;
        end;
        28: begin
          Val67 := 31;
          ShowLastStatus(Arg);
          POctetAt107(Total12)^.v := 0;
        end;
        29: begin
          if (TimerExpired(Temp16)<>0) or (OutBuffUsed(Total12)<=1) then begin
            Val67 := 30;
          end;
        end;
        30: begin
          if PortStatus=0 then begin
            SetPortStatus(9902);
          end;
          Temp20(longint(Arg));
          if Val83<>0 then begin
            Temp13(longint(Arg), 3);
          end else begin
            Temp13(longint(Arg), 2);
          end;
          Val67 := 31;
          ShowLastStatus(Arg);
          POctetAt107(Total12)^.v := 0;
        end;
      end;
    end;
    if PortStatus=9937 then begin
      Val36 := 0;
    end;
    case PortStatus of
      9937, 9938, 9954, 9955: begin
        SetPortStatus(0);
      end;
    end;
    Num36 := PortStatus;
    case Val67 of
      22, 23, 24, 25, 26, 27, 29: begin
        ApKermitSetStatusProtocol := 1;
      end;
      21, 30, 28: begin
        ApKermitSetStatusProtocol := 0;
      end;
      31: begin
        ApKermitSetStatusProtocol := 2;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApKermitCheckStatus3(Arg: pointer);
var
  Val100: byte;
  Val101: byte absolute Val100;
begin
  with PFields105(Arg)^ do begin
    with PFields106(Addr)^ do begin
      ApKermitSetStatus8(Arg);
      if PortStatus<>0 then begin
        exit;
      end;
      repeat
        Val101 := ApKermitSetStatusProtocol(Arg);
        if Val101=1 then begin
          Temp21(longint(Arg));
        end;
      until Val101=2;
    end;
  end;
end;
{ Start the timeout. }
procedure ApKermitSetStatus9(Arg: pointer);
begin
  with PFields107(Arg)^ do begin
    with PFields108(Addr)^ do begin
      Val91 := 1;
      Num39 := 0;
      POctetAt107(Total12)^.v := 1;
      SetPortStatus(0);
      Num14 := 0;
      Val31 := 0;
      Val88 := 0;
      Total14 := 0;
      Total16 := 0;
      Num17 := 0;
      Val72 := 1;
      Val67 := 0;
      Val36 := 0;
      Num36 := 0;
      fillchar(Val85, 189, 0);
      Total17 := 0;
      SetApKermit2(Arg);
      ShowFirstStatus(Arg);
      NewTimer(Val90, Num38);
    end;
    Val84 := 0;
    Val23 := 0;
  end;
end;
{ Start the timeout. }
function ApKermitSetStatus10(Arg: pointer): byte;
begin
  with PFields109(Arg)^ do begin
    with PFields110(Addr)^ do begin
      SetPortStatus(Num36);
      if (PortStatus<>9902) and (GetApKermit14(Arg)<>0) then begin
        SetPortStatus(9902);
        NewTimer(Val86, KermNum);
        Val67 := 18;
      end;
      if (Val72<>0) or (TimerExpired(Temp17)<>0) then begin
        if Val84<>0 then begin
          Total17 := ElapsedTime(Temp5);
        end;
        Temp18(longint(Arg), 0, 0);
        NewTimer(Val90, Num38);
        Val72 := 0;
      end;
      if Val67 in [1, 5, 9, 12, 15] then begin
        if UIAddr3View(Total12)<>0 then begin
          ApKermitSetStatus2(Arg);
        end else begin
          if TimerExpired(Temp16)<>0 then begin
            Val72 := 1;
            if ApKermitCheckStatus2(Arg)<>0 then begin
              Val67 := 19;
            end else begin
              SetPortStatus(2923);
            end;
          end else begin
            SetPortStatus(9938);
          end;
        end;
      end;
      if Val67 in [2, 6, 10, 13, 16] then begin
        if UIAddr3View(Total12)<>0 then begin
          ApKermitSetStatus5(Arg);
          case PortStatus of
            0, 9955, 9954: begin
            end;
            else begin
              Val72 := 1;
              if ApKermitCheckStatus2(Arg)<>0 then begin
                Val67 := 19;
              end;
            end;
          end;
        end else begin
          if TimerExpired(Temp16)<>0 then begin
            Val72 := 1;
            if ApKermitCheckStatus2(Arg)<>0 then begin
              Val67 := 19;
            end else begin
              SetPortStatus(2923);
            end;
          end else begin
            SetPortStatus(9955);
          end;
        end;
      end;
      case Val67 of
        0: begin
          Num14 := 0;
          SetApKermit14(Arg);
          NewTimer(Val86, Num37);                                       { Start the timeout. }
          Val67 := 1;
        end;
        1: begin
          case PortStatus of
            9937: begin
              Val67 := 2;
              Val45 := KermitStartBuffer[shortint(byte(Num20=0))];
              Num24 := 1;
            end;
            9938: begin
            end;
            else begin
              Val67 := 0;
            end;
          end;
        end;
        2: begin
          case PortStatus of
            9954: begin
              case Val5 of
                89: begin
                  ApKermitSetStatus6(Arg);
                  if PortStatus=0 then begin
                    Val67 := 3;
                    Num16 := 0;
                    Val23 := 1;
                  end else begin
                    Val67 := 19;
                  end;
                end;
                69: begin
                  Val67 := 19;
                end;
                else begin
                  if ApKermitCheckStatus2(Arg)<>0 then begin
                    Val67 := 19;
                  end else begin
                    Val67 := 0;
                  end;
                end;
              end;
            end;
            9955: begin
            end;
            else begin
              Val67 := 0;
            end;
          end;
        end;
        3: begin
          Val72 := 1;
          SetApKermit2(Arg);
          if (Temp22(longint(Arg), @Val51))=0 then begin
            Val67 := 19;
          end else begin
            Val72 := 1;
            Temp8 := UpperText(Temp7);
            Temp23(longint(Arg));
            if PortStatus=0 then begin
              Num29 := 1024;
              Total8 := 0;
              Val92 := Temp24(longint(Arg), @Addr5^, @Val93);
              if PortStatus=0 then begin
                Total8 := Num29;
                Num40 := 1;
                Val88 := 1;
                Temp13(longint(Arg), 4);
                Val67 := 4;
                NewTimer(Val87, 1);                                     { Start the timeout. }
                Val84 := 1;
              end else begin
                Val67 := 19;
              end;
            end else begin
              Val67 := 19;
            end;
          end;
        end;
        4: begin
          Val72 := 1;
          Num14 := Inc64(Num14);
          ApKermitCopyData2(Arg);
          NewTimer(Val86, Num37);
          Val67 := 5;
        end;
        5: begin
          case PortStatus of
            9937: begin
              Val67 := 6;
              Val45 := KermitStartBuffer[shortint(byte(Num20=0))];
              Num24 := 1;
            end;
            9938: begin
            end;
            else begin
              Val67 := 4;
            end;
          end;
        end;
        6: begin
          case PortStatus of
            9954: begin
              case Val5 of
                89: begin
                  if Num21=Num13 then begin
                    Num16 := 0;
                    Val39 := 1;
                    Val67 := 7;
                  end else begin
                    if ApKermitCheckStatus2(Arg)<>0 then begin
                      Val67 := 19;
                    end else begin
                      Val67 := 4;
                    end;
                  end;
                end;
                90, 69: begin
                  Val67 := 19;
                end;
                else begin
                  if ApKermitCheckStatus2(Arg)<>0 then begin
                    Val67 := 19;
                  end else begin
                    Val67 := 4;
                  end;
                end;
              end;
            end;
            9955: begin
            end;
            else begin
              Val67 := 4;
            end;
          end;
        end;
        7: begin
          if GetApKermit17(Arg)=0 then begin
            RunApKermit6(Arg);
            if PortStatus=9908 then begin
              if GetApKermit18(Arg)<>0 then begin
                Val67 := 9;
              end else begin
                Val67 := 11;
              end;
            end else begin
              Num14 := Inc64(Num14);
              Val39 := GetApKermit15(Arg, Val39);
              move(Addr4^, POctetAt02(Total11)^[(word(Val39) - 1) * Num6], Num15);
              Buf225[Val39].v := Num15;
              Buf216[Val39].v := 1;
              Buf217[Val39].v := Num14;
              Buf273[Val39].v := 0;
              Num41 := Val39;
              Val67 := 8;
              NewTimer(Val86, Num42);                                   { Start the timeout. }
            end;
          end else begin
            Val67 := 9;
          end;
        end;
        8: begin
          if (Buf226[Num41].v + 20)<OutBuffFree(Total12) then begin
            Val72 := 1;
            ApKermitCopyData7(Arg, Num41);
            Val67 := 9;
            NewTimer(Val86, Num37);
          end else begin
            if TimerExpired(Temp16)<>0 then begin
              FaxCAddr3View(Total12, 2923);
              Val67 := 19;
            end;
          end;
        end;
        9: begin
          case PortStatus of
            9937: begin
              Val67 := 10;
              Val45 := KermitStartBuffer[shortint(byte(Num20=0))];
              Num24 := 1;
            end;
            9938: begin
              Val67 := 7;
            end;
            else begin
              Val67 := 8;
              NewTimer(Val86, Num42);                                   { Start the timeout. }
            end;
          end;
        end;
        10: begin
          case PortStatus of
            9954: begin
              case Val5 of
                89: begin
                  Num16 := 0;
                  if (Num20>0) and ((POctetAt03(Total9)^) in [68, 88, 90]) then begin
                    Val67 := 19;
                  end else begin
                    SetApKermit19(longint(Arg), Num21);
                    Val67 := 7;
                    NewTimer(Val86, Num37);
                  end;
                end;
                69: begin
                  Val67 := 19;
                end;
                else begin
                  if ApKermitCheckStatus2(Arg)<>0 then begin
                    Val67 := 19;
                  end else begin
                    Num41 := GetApKermit19(Arg, Num21);
                    if Num41<>65535 then begin
                      inc(Buf273[Num41].v);
                      if Buf273[Num41].v<Num28 then begin
                        Val67 := 8;
                        NewTimer(Val86, Num42);                         { Start the timeout. }
                      end else begin
                        Val67 := 19;
                      end;
                    end else begin
                      Num41 := Val39;
                      Val67 := 7;
                    end;
                  end;
                end;
              end;
            end;
            9955: begin
            end;
            else begin
              Val67 := 8;
            end;
          end;
        end;
        11: begin
          Val72 := 1;
          Temp20(longint(Arg));
          SetPortStatus(0);
          Temp13(longint(Arg), 5);
          Val88 := 0;
          Num15 := 0;
          Num14 := Inc64(Num14);
          ProcessApKermit(Arg, 90);
          Val67 := 12;
          NewTimer(Val86, Num37);                                       { Start the timeout. }
        end;
        12: begin
          case PortStatus of
            9937: begin
              Val67 := 13;
              Val45 := KermitStartBuffer[shortint(byte(Num20=0))];
              Num24 := 1;
            end;
            9938: begin
            end;
            else begin
              Val67 := 11;
            end;
          end;
        end;
        13: begin
          case PortStatus of
            9954: begin
              case Val5 of
                89: begin
                  Num16 := 0;
                  if (Temp22(longint(Arg), @Val51))=0 then begin
                    Val67 := 14;
                    SetPortStatus(0);
                  end else begin
                    SetApKermit2(Arg);
                    Temp8 := UpperText(Temp7);
                    Temp23(longint(Arg));
                    if PortStatus=0 then begin
                      Num29 := 1024;
                      Total8 := 0;
                      Val92 := Temp24(longint(Arg), @Addr5^, @Val93);
                      if PortStatus=0 then begin
                        Total8 := Num29;
                        Num40 := 1;
                        Val88 := 1;
                        Temp13(longint(Arg), 4);
                        Val67 := 4;
                        NewTimer(Val87, 1);                             { Start the timeout. }
                        Val84 := 1;
                      end else begin
                        Val67 := 19;
                      end;
                    end else begin
                      Val67 := 19;
                    end;
                  end;
                end;
                69: begin
                  Val67 := 19;
                end;
                else begin
                  if ApKermitCheckStatus2(Arg)<>0 then begin
                    Val67 := 19;
                  end else begin
                    Val67 := 11;
                  end;
                end;
              end;
            end;
            9955: begin
            end;
            else begin
              Val67 := 11;
            end;
          end;
        end;
        14: begin
          Val72 := 1;
          Num15 := 0;
          Num14 := Inc64(Num14);
          ProcessApKermit(Arg, 66);
          Val67 := 15;
        end;
        15: begin
          case PortStatus of
            9937: begin
              Val67 := 16;
              Val45 := KermitStartBuffer[shortint(byte(Num20=0))];
              Num24 := 1;
            end;
            9938: begin
            end;
            else begin
              Val67 := 14;
            end;
          end;
        end;
        16: begin
          case PortStatus of
            9954: begin
              if Val5 in [89] then begin
                Val67 := 17;
              end else begin
                Val67 := 19;
              end;
            end;
            9955: begin
            end;
            else begin
              Val67 := 14;
            end;
          end;
        end;
        17: begin
          Val67 := 20;
          ShowLastStatus(Arg);
          Val84 := 0;
          POctetAt107(Total12)^.v := 0;
        end;
        18: begin
          if (TimerExpired(Temp16)<>0) or (OutBuffUsed(Total12)<=1) then begin
            Val67 := 19;
          end;
        end;
        19: begin
          if PortStatus=0 then begin
            SetPortStatus(9902);
          end;
          Temp20(longint(Arg));
          Temp13(longint(Arg), 6);
          Val67 := 20;
          ShowLastStatus(Arg);
          Val84 := 0;
          POctetAt107(Total12)^.v := 0;
        end;
      end;
    end;
    if PortStatus=9937 then begin
      Val36 := 0;
    end;
    case PortStatus of
      9937, 9938, 9954, 9955: begin
        SetPortStatus(0);
      end;
    end;
    Num36 := PortStatus;
    case Val67 of
      1, 2, 5, 6, 9, 10, 12, 13, 15, 16, 18: begin
        ApKermitSetStatus10 := 1;
      end;
      0, 3, 4, 7, 8, 11, 14, 17, 19: begin
        ApKermitSetStatus10 := 0;
      end;
      20: begin
        ApKermitSetStatus10 := 2;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApKermitCheckStatus4(Arg: pointer);
begin
  with PFields111(Arg)^ do begin
    with PFields112(Addr)^ do begin
      ApKermitSetStatus9(Arg);
      if PortStatus<>0 then begin
        exit;
      end;
      Val67 := 0;
      repeat
        Temp21(longint(Arg));
      until ApKermitSetStatus10(Arg)=2;
    end;
  end;
end;
end.
