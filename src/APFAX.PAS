{ Fax encoder / scan-line tables. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit ApFax;
interface
uses TTypes;
procedure ApFaxSetStatus2(var Arg);
procedure FreeApFax2(var Arg);
procedure RunApFax9(Arg: pointer; Arg2: string; Arg3: byte; var Arg4; var Arg5; Arg6: byte);
procedure ApFaxCopyData4(Arg: pointer; var Arg2; var Arg3);
procedure SetApFax(Arg: pointer; Arg2: pointer);
function ApFaxReadBlock(Arg: pointer; Arg2: byte; Arg3: byte): byte;
function RunApFax6(Arg: pointer; Arg2: TStr79; Arg3: byte): byte;
procedure SetApFax7(Arg: pointer; Arg2: word);
procedure SetApFax8(Arg: pointer; Arg2: byte);
procedure SetApFax3(Arg: pointer; Arg2: TStr79);
procedure SetApFax4(Arg: pointer; Arg2: TStr20);
procedure SetApFax5(Arg: pointer; Arg2: word; Arg3: word);
procedure SetApFax2(Arg: pointer; var Arg2; var Arg3);
procedure ApFaxSetStatus3(var Arg);
procedure FreeApFax3(var Arg);
procedure ApFaxRemoveFile(Arg: pointer; Arg2: TStr79);
procedure ApFaxSetStatus6(var Arg);
procedure FreeApFax5(var Arg);
procedure ApFaxRemoveFile2(Arg: pointer; Arg2: TStr79);
procedure ApFaxSetStatus7(var Arg);
procedure ApFaxReadBlock11(Arg: pointer; Arg2: TStr79);
procedure ApFaxSetStatus8(var Arg);
procedure FreeApFax7(var Arg);
procedure RunApFax11(Arg: pointer; Arg2: TStr79);
procedure ApFaxSetStatus12(var Arg);
procedure FreeApFax9(var Arg);
procedure SetApFax12(Arg: pointer; Arg2: word);
procedure ApFaxReadBlock13(Arg: longint; Arg2: TStr79; var Arg3);
procedure SetApFax13(Arg: pointer; Arg2: pointer);
procedure RunApFax12(Arg: pointer; Arg2: TStr79; Arg3: word);
procedure ApFaxSetStatus15(var Arg);
procedure FreeApFax11(var Arg);
procedure ApFaxAssignFile3(Arg: pointer; Arg2: TStr79; Arg3: TStr79);
procedure RunApFax13(var Arg);
procedure RunApFax14(var Arg);
procedure ApFaxWriteBlock8(Arg: pointer; Arg2: TStr79; Arg3: TStr79);
function GetApFax3: string;
function GetApFax4: string;
procedure ApFaxCopyData(var Arg; Arg2: word; Arg3: byte);
function ApFaxDeleteText(Arg: string): string;
function GetApFax(Arg: string): string;
procedure ApFaxFindText(var Arg: openstring);
function RunApFax3(Arg: string; Arg2: TStr4): string;
function ApFaxReadDate: longint;
procedure SetApFax9(Arg: pointer; Arg2: word; Arg3: word);
procedure RunApFax7(Arg: longint; Arg2: word; Arg3: byte);
function GetApFax14(var Arg; Arg2: word; Arg3: word; Arg4: word; Arg5: TByteArray16): byte;
procedure RunApFax(var Arg; Arg2: word);
procedure ProcessApFax(var Arg; var Arg2);
procedure RunApFax2;
function GetApFax2(var Arg): byte;
procedure ApFaxClearBuffer(Arg: pointer);
procedure ApFaxSetStatus(var Arg);
procedure FreeApFax(var Arg);
function GetApFax5(Arg: pointer; Arg2: byte; Arg3: byte): byte;
procedure RunApFax4(Arg: pointer; Arg2: byte);
procedure RunApFax5(Arg: pointer; Arg2: byte);
function ApFaxReadBlock2(Arg: pointer): longint;
function ApFaxReadBlock3(Arg: pointer): byte;
function ApFaxReadBlock4(Arg: pointer): byte;
function ApFaxReadBlock5(Arg: pointer): byte;
procedure ApFaxCopyData2(Arg: pointer);
function ApFaxWriteBlock(Arg: pointer; Arg2: TStr79): word;
function ApFaxWriteBlock2(Arg: pointer): word;
function ApFaxReadBlock7(Arg: pointer; Arg2: word): word;
function ApFaxWriteBlock3(Arg: pointer; Arg2: word; var Arg3): word;
procedure ApFaxClearBuffer4(Arg: pointer; var Arg2);
procedure RunApFax8(var Arg; var Arg2);
function ApFaxWriteBlock4(Arg: pointer; var Arg2; Arg3: word; Arg4: byte): byte;
function GetApFax7(Arg: pointer; var Arg2; Arg3: word): byte;
function ApFaxCopyData5(Arg: pointer; Arg2: word): byte;
function ApFaxAssignFile(Arg: pointer): word;
procedure ApFaxSetStatus4(var Arg);
procedure FreeApFax4(var Arg);
function GetApFax8(Arg: pointer): byte;
procedure ApFaxReadBlock8(Arg: pointer; var Arg2);
procedure ApFaxSetStatus5(Arg: pointer);
function ApFaxReadBlock9(Arg: pointer): word;
procedure FreeApFax6(var Arg);
function ApFaxReadBlock10(Arg: pointer): word;
function ApFaxAssignFile2(Arg: pointer): word;
function ApFaxSeekFile(Arg: pointer; Arg2: longint): byte;
function ApFaxReadBlock12(Arg: pointer): byte;
function GetApFax9(Arg: pointer): word;
function GetApFax10(Arg: pointer): longint;
function GetApFax11(Arg: pointer): byte;
function RunApFax10(Arg: pointer): longint;
function ApFaxCheckStatus(Arg: pointer): byte;
procedure ApFaxClearBuffer5(Arg: pointer; var Arg2);
procedure ApFaxSetStatus10(Arg: pointer);
procedure SetApFax10(Arg: pointer; Arg2: pointer; Arg3: word);
procedure SetApFax11(Arg: pointer; Arg2: pointer; Arg3: word; Arg4: word);
function GetApFax12(Arg: pointer; var Arg2; var Arg3): word;
procedure DispatchApFax(Arg: pointer; Arg2: longint; var Arg3; var Arg4);
procedure ApFaxSetStatus11(Arg: longint; var Arg2);
procedure ApFaxCheckStatus2(Arg: pointer);
procedure FreeApFax8(Arg: pointer);
procedure SetApFax14(Arg: pointer; Arg2: byte; Arg3: integer);
function GetApFax13(Arg: pointer; Arg2: word): byte;
function ApFaxSetStatus13(Arg: longint): byte;
procedure ApFaxReadBlock15(Arg: longint; Arg2: TStr79);
procedure ApFaxSetStatus14(var Arg);
procedure FreeApFax10(var Arg);
procedure ApFaxWriteBlock5(Arg: pointer);
procedure ApFaxWriteBlock6(Arg: pointer);
procedure ApFaxWriteBlock7(Arg: pointer; Arg2: byte);
implementation
uses Dos, Overlay, TermCnst, TermVars, MenuFmt, ApMisc, HeapUtil, StrCase;
type
  TBlock0=array[0..1] of record v: word; f: array[1..2] of byte end; PField=^TBlock0;
  TBlock02=array[0..1] of TByteArray4; PField2=^TBlock02;
  TBlock03=array[1..2] of record v: longint; f: array[1..4] of byte end; PField3=^TBlock03;
  TBlock186=record case byte of 0: (p: array[0..389] of byte; v: file) end; PField4=^TBlock186;
  TDataFields=record case byte of 0: (p: array[0..43] of byte; v: word) end; PField5=^TDataFields;
  TBlock2=record case byte of 0: (p: array[0..1] of byte; v: array[0..1] of record v: word; f: array[1..2] of byte end)
  end;
  PField6=^TBlock2;
  TBlock4=record case byte of 0: (p: array[0..3] of byte; v: array[1..2] of record v: longint; f: array[1..4] of byte end)
end; PField7=^TBlock4;
  TBlock74=record case byte of 0: (p: array[0..115] of byte; v: byte) end; PField8=^TBlock74;
  THandler=function(Arg7: longint; Arg: longint; Arg2: word; Arg3: pointer): byte;
  TFields=record case byte of 0: (Temp: TByteArray4); 1: (Buf190: array[0..1] of byte; Num6: word); 99: (Buf191:
  array[1..4] of byte)
end;
  TFields2=record case byte of 0: (Temp2: TByteArray4); 1: (Buf192: array[0..1] of byte; Num7: word); 99: (Buf193:
  array[1..4] of byte)
end;
  TFields3=record case byte of 0: (Buf194: array[0..29] of byte; Addr: pointer); 1: (Buf190: array[0..7] of byte;
Num8: word); 2: (Buf195: array[0..9] of byte; Num9: word) end; PFields=^TFields3;
  TFields4=record case byte of 0: (Buf194: array[0..29] of byte; Total8: longint); 1: (Buf190: array[0..33] of byte;
Total9: longint); 2: (Buf195: array[0..37] of byte; Total10: longint); 3: (Buf196: array[0..29] of byte; Val2: byte); 4: (
  Buf197: array[0..33] of byte; Val3: byte); 5: (Buf198: array[0..37] of byte; Val4: byte); 6: (Buf199: array[0..800] of
  byte;
Val5: byte); 7: (Buf200: array[0..880] of byte; Val6: byte); 8: (Buf201: array[0..960] of byte; Val7: byte); 9: (
  Buf202: array[0..779] of byte; Temp3: TStr20); 10: (Buf203: array[0..1040] of byte; Total11: longint); 11: (
  Buf204: array[0..305] of byte; Val8: byte); 12: (Buf205: array[0..339] of byte; Total12: longint); 13: (
  Buf206: array[0..369] of byte; Val9: byte); 14: (Buf207: array[0..25] of byte; Total13: longint); 15: (Buf208:
  array[0..21]
of byte; Num10: word); 16: (Buf209: array[0..23] of byte; Num11: word); 17: (Buf210: array[0..0] of byte; Val10: byte);
  18: (
  Buf211: array[0..1] of byte; Val11: byte); 19: (Buf212: array[0..5] of byte; Num12: word); 20: (Buf213: array[0..11] of
  byte;
Num13: word); 21: (Buf214: array[0..2] of byte; Val12: byte); 22: (Buf215: array[0..17] of byte; Num14: word); 23: (
  Buf216: array[0..19] of byte; Num15: word) end; PFields2=^TFields4;
  TFields5=record case byte of 0: (Buf194: array[0..37] of byte; Val4: byte); 1: (Buf190: array[0..33] of byte;
Val3: byte); 2: (Buf195: array[0..29] of byte; Val2: byte) end; PFields3=^TFields5;
  TFields6=record case byte of 0: (Val13: byte); 1: (Total14: longint) end; PFields4=^TFields6;
  TFields7=record case byte of 0: (Buf194: array[0..1040] of byte; Total11: longint); 1: (Buf190: array[0..1040] of byte;
Temp4: TCallBack10) end; PFields5=^TFields7;
  TFields8=record case byte of 0: (Buf194: array[0..1040] of byte; Total11: longint) end; PFields6=^TFields8;
  TFields9=record case byte of 0: (Addr2: pointer) end; PFields7=^TFields9;
  TFields10=record case byte of 0: (Buf217: array[0..25] of byte; Total15: longint); 1: (Buf192: array[0..21] of byte;
Num16: word) end; PFields8=^TFields10;
  TFields11=record case byte of 0: (Addr2: pointer) end; PFields9=^TFields11;
  TFields12=record case byte of 0: (Buf217: array[0..800] of byte; Temp5: TStr79) end; PFields10=^TFields12;
  TFields13=record case byte of 0: (Addr2: pointer) end; PFields11=^TFields13;
  TFields14=record case byte of 0: (Buf217: array[0..779] of byte; Temp6: TStr20) end; PFields12=^TFields14;
  TFields15=record case byte of 0: (Buf194: array[0..17] of byte; Num14: word); 1: (Buf190: array[0..19] of byte;
Num15: word) end; PFields13=^TFields15;
  TFields16=record case byte of 0: (Addr2: pointer) end; PFields14=^TFields16;
  TFields17=record case byte of 0: (Buf217: array[0..37] of byte; Addr3: pointer); 1: (Buf192: array[0..385] of byte;
Total16: longint); 2: (Buf218: array[0..385] of byte; Val14: byte); 3: (Buf219: array[0..37] of byte; Total17: longint);
  4: (
  Buf220: array[0..0] of byte; Val15: byte) end; PFields15=^TFields17;
  TFields18=record case byte of 0: (Val16: byte); 1: (Buf221: array[0..2] of byte; Val17: byte); 2: (Buf222: array[0..1]
  of
byte; Val18: byte) end; PFields16=^TFields18;
  TFields19=record case byte of 0: (Addr2: pointer) end; PFields17=^TFields19;
  TFields20=record case byte of 0: (Buf217: array[0..13] of byte; Num17: word); 1: (Buf192: array[0..45] of byte;
Total18: longint) end; PFields18=^TFields20;
  TFields21=record case byte of 0: (Val19: byte) end; PFields19=^TFields21;
  TFields22=record case byte of 0: (Addr4: pointer) end; PFields20=^TFields22;
  TFields23=record case byte of 0: (Buf223: array[0..645] of byte; Val20: byte); 1: (Buf224: array[0..655] of byte;
Num18: word); 2: (Buf225: array[0..673] of byte; Buf226: array[0..1] of word); 3: (Buf227: array[0..3] of byte;
Val21: byte); 4: (Buf228: array[0..3] of byte; Temp7: shortint); 5: (Buf229: array[0..713] of byte; Buf230: array[0..1] of
word); 6: (Buf231: array[0..37] of byte; Total19: longint) end; PFields21=^TFields23;
  TFields24=record case byte of 0: (Val22: byte) end; PFields22=^TFields24;
  TFields25=record case byte of 0: (Addr2: pointer) end; PFields23=^TFields25;
  TFields26=record case byte of 0: (Buf217: array[0..45] of byte; Total18: longint) end; PFields24=^TFields26;
  TFields27=record case byte of 0: (Addr5: pointer) end; PFields25=^TFields27;
  TFields28=record case byte of 0: (Buf232: array[0..659] of byte; Val23: byte); 1: (Buf233: array[0..41] of byte;
Total20: longint) end; PFields26=^TFields28;
  TFields29=record case byte of 0: (Buf223: array[0..7] of byte; Idx: integer); 1: (Buf224: array[0..5] of byte;
Idx2: integer) end; PFields27=^TFields29;
  TFields30=record case byte of 0: (Addr6: pointer) end; PFields28=^TFields30;
  TFields31=record case byte of 0: (Buf234: array[0..659] of byte; Val24: byte); 1: (Buf235: array[0..645] of byte;
Val25: byte); 2: (Buf236: array[0..45] of byte; Addr7: pointer) end; PFields29=^TFields31;
  TFields32=record case byte of 0: (Buf237: array[0..7] of byte; Num19: word); 1: (Buf238: array[0..9] of byte; Num20:
  word);
2: (Buf239: array[0..7] of byte; Idx3: integer); 3: (Buf240: array[0..11] of byte; Idx4: integer); 4: (Buf241:
  array[0..5] of
byte; Idx5: integer); 5: (Buf242: array[0..9] of byte; Idx6: integer) end; PFields30=^TFields32;
  TFields33=record case byte of 0: (Buf243: array[0..5] of byte; Num21: word); 1: (Buf244: array[0..7] of byte; Num22:
  word);
2: (Buf245: array[0..9] of byte; Idx7: integer) end; PFields31=^TFields33;
  TFields34=record case byte of 0: (Addr2: pointer) end; PFields32=^TFields34;
  TFields35=record case byte of 0: (Buf217: array[0..389] of byte; Temp8: file) end; PFields33=^TFields35;
  TFields36=record case byte of 0: (Addr2: pointer) end; PFields34=^TFields36;
  TFields37=record case byte of 0: (Buf217: array[0..389] of byte; Temp8: file); 1: (Buf192: array[0..645] of byte;
Val26: byte) end; PFields35=^TFields37;
  TFields38=record case byte of 0: (Addr2: pointer) end; PFields36=^TFields38;
  TFields39=record case byte of 0: (Buf217: array[0..389] of byte; Temp8: file); 1: (Buf192: array[0..659] of byte;
Val27: byte); 2: (Buf218: array[0..15] of byte; Num23: word) end; PFields37=^TFields39;
  TFields40=record case byte of 0: (Addr2: pointer) end; PFields38=^TFields40;
  TFields41=record case byte of 0: (Buf217: array[0..389] of byte; Temp8: file); 1: (Buf192: array[0..41] of byte;
Val28: byte); 2: (Buf218: array[0..45] of byte; Val29: byte) end; PFields39=^TFields41;
  TFields42=record case byte of 0: (Addr5: pointer) end; PFields40=^TFields42;
  TFields43=record case byte of 0: (Buf232: array[0..3] of byte; Val30: byte); 1: (Buf233: array[0..389] of byte;
Temp9: file); 2: (Buf246: array[0..41] of byte; Total20: longint); 3: (Buf247: array[0..45] of byte; Total21: longint);
  4: (
  Buf248: array[0..41] of byte; Val31: byte); 5: (Buf249: array[0..45] of byte; Val32: byte); 6: (Buf250: array[0..645]
  of byte;
Val33: byte); 7: (Buf251: array[0..37] of byte; Addr8: pointer); 8: (Buf252: array[0..13] of byte; Num24: word); 9: (
  Buf253: array[0..673] of byte; Buf254: array[0..1] of word); 10: (Buf255: array[0..713] of byte; Buf256: array[0..1]
of word); 11: (Val34: byte); 12: (Buf257: array[0..659] of byte; Val23: byte); 13: (Buf258: array[0..647] of byte;
Val35: byte); 14: (Buf259: array[0..15] of byte; Num25: word); 15: (Buf260: array[0..41] of byte; Addr9: pointer); 16: (
  Buf261: array[0..0] of byte; Val36: byte); 17: (Buf262: array[0..385] of byte; Total22: longint); 18: (Buf263:
  array[0..388] of
byte; Val37: byte); 19: (Buf264: array[0..385] of byte; Val38: byte) end; PFields41=^TFields43;
  TFields44=record case byte of 0: (Buf223: array[0..5] of byte; Num26: word); 1: (Buf224: array[0..7] of byte; Num27:
  word);
2: (Buf225: array[0..9] of byte; Num28: word); 3: (Buf227: array[0..1] of byte; Val39: byte); 4: (Buf228: array[0..11] of
  byte;
Val40: byte); 5: (Buf229: array[0..7] of byte; Idx: integer); 6: (Buf231: array[0..9] of byte; Idx8: integer) end;
  PFields42=^TFields44;
  TFields45=record case byte of 0: (Buf265: array[0..7] of byte; Num29: word); 1: (Buf266: array[0..7] of byte;
Idx9: integer); 2: (Buf267: array[0..9] of byte; Idx10: integer) end; PFields43=^TFields45;
  TFields46=record case byte of 0: (Buf234: array[0..9] of byte; Num30: word); 1: (Buf235: array[0..11] of byte; Num31:
  word);
2: (Buf236: array[0..5] of byte; Num32: word); 3: (Buf268: array[0..7] of byte; Num33: word); 4: (Buf269: array[0..2] of
  byte;
Val41: byte) end; PFields44=^TFields46;
  TFields47=record case byte of 0: (Buf194: array[0..23] of byte; Num11: word) end; PFields45=^TFields47;
  TFields48=record case byte of 0: (Buf194: array[0..2] of byte; Val12: byte) end; PFields46=^TFields48;
  TFields49=record case byte of 0: (Addr2: pointer) end; PFields47=^TFields49;
  TFields50=record case byte of 0: (Buf217: array[0..305] of byte; Val42: byte); 1: (Buf192: array[0..339] of byte;
Total23: longint); 2: (Buf218: array[0..369] of byte; Val43: byte) end; PFields48=^TFields50;
  TFields51=record case byte of 0: (Addr2: pointer) end; PFields49=^TFields51;
  TFields52=record case byte of 0: (Buf217: array[0..800] of byte; Val44: byte); 1: (Buf192: array[0..880] of byte;
Temp10: TStr79); 2: (Buf218: array[0..800] of byte; Temp11: string); 3: (Buf219: array[0..517] of byte; Temp12: file); 4:
  (
  Buf220: array[0..880] of byte; Temp13: string); 5: (Buf270: array[0..305] of byte; Val42: byte) end;
  PFields50=^TFields52;
  TFields53=record case byte of 0: (Addr2: pointer) end; PFields51=^TFields53;
  TFields54=record case byte of 0: (Buf217: array[0..305] of byte; Val42: byte); 1: (Buf192: array[0..779] of byte;
Temp14: string); 2: (Buf218: array[0..517] of byte; Temp12: file) end; PFields52=^TFields54;
  TFields55=record case byte of 0: (Buf271: array[0..9] of byte; Temp15: TStr20); 1: (Buf221: array[0..5] of byte;
Total24: longint) end; PFields53=^TFields55;
  TFields56=record case byte of 0: (Addr2: pointer) end; PFields54=^TFields56;
  TFields57=record case byte of 0: (Buf217: array[0..337] of byte; Num34: word); 1: (Buf192: array[0..339] of byte;
Total23: longint); 2: (Buf218: array[0..517] of byte; Temp12: file) end; PFields55=^TFields57;
  TFields58=record case byte of 0: (Addr2: pointer) end; PFields56=^TFields58;
  TFields59=record case byte of 0: (Buf217: array[0..517] of byte; Temp12: file) end; PFields57=^TFields59;
  TFields60=record case byte of 0: (Val45: byte) end; PFields58=^TFields60;
  TFields61=record case byte of 0: (Addr2: pointer); 1: (Total14: longint) end; PFields59=^TFields61;
  TFields62=record case byte of 0: (Buf217: array[0..29] of byte; Addr10: pointer); 1: (Buf192: array[0..7] of byte;
Num35: word); 2: (Buf218: array[0..9] of byte; Num36: word); 3: (Buf219: array[0..1] of byte; Val46: byte); 4: (Buf220:
  array[0..11]
of byte; Num37: word); 5: (Buf270: array[0..17] of byte; Num38: word) end; PFields60=^TFields62;
  TFields63=record case byte of 0: (Buf271: array[0..7] of byte; Num39: word) end; PFields61=^TFields63;
  TFields64=record case byte of 0: (Addr2: pointer) end; PFields62=^TFields64;
  TFields65=record case byte of 0: (Buf217: array[0..0] of byte; Val15: byte); 1: (Buf192: array[0..385] of byte;
Val14: byte); 2: (Buf218: array[0..49] of byte; Val47: byte); 3: (Buf219: array[0..7] of byte; Val48: byte); 4: (
  Buf220: array[0..7] of byte; Num35: word); 5: (Buf270: array[0..29] of byte; Addr10: pointer); 6: (Buf272: array[0..17]
  of byte;
Num38: word); 7: (Buf273: array[0..11] of byte; Num37: word); 8: (Buf274: array[0..37] of byte; Total17: longint) end;
  PFields63=^TFields65;
  TFields66=record case byte of 0: (Buf271: array[0..2] of byte; Val17: byte); 1: (Buf221: array[0..1] of byte; Val18:
  byte);
2: (Val16: byte); 3: (Buf275: array[0..0] of byte; Val49: byte) end; PFields64=^TFields66;
  TFields67=record case byte of 0: (Addr2: pointer) end; PFields65=^TFields67;
  TFields68=record case byte of 0: (Buf217: array[0..29] of byte; Addr10: pointer); 1: (Buf192: array[0..7] of byte;
Num35: word) end; PFields66=^TFields68;
  TFields69=record case byte of 0: (Addr2: pointer) end; PFields67=^TFields69;
  TFields70=record case byte of 0: (Buf217: array[0..517] of byte; Temp12: file); 1: (Buf192: array[0..369] of byte;
Total25: longint) end; PFields68=^TFields70;
  TFields71=record case byte of 0: (Val45: byte) end; PFields69=^TFields71;
  TFields72=record case byte of 0: (Addr2: pointer) end; PFields70=^TFields72;
  TFields73=record case byte of 0: (Buf217: array[0..7] of byte; Num35: word); 1: (Buf192: array[0..29] of byte;
Total26: longint); 2: (Buf218: array[0..11] of byte; Num37: word); 3: (Buf219: array[0..9] of byte; Num36: word); 4: (
  Buf220: array[0..29] of byte; Addr10: pointer) end; PFields71=^TFields73;
  TFields74=record case byte of 0: (Buf194: array[0..3] of byte; Total27: longint); 1: (Val13: byte); 2: (Total14:
  longint); 3: (
  Buf196: array[0..3] of byte; Val50: byte) end; PFields72=^TFields74;
  TFields75=record case byte of 0: (Val13: byte); 1: (Buf190: array[0..3] of byte; Val50: byte) end;
  PFields73=^TFields75;
  TFields76=record case byte of 0: (Addr2: pointer); 1: (Buf190: array[0..7] of byte; Temp16: text); 2: (Buf195:
  array[0..3] of
byte; Addr11: pointer) end; PFields74=^TFields76;
  TFields77=record case byte of 0: (Buf217: array[0..960] of byte; Temp17: string) end; PFields75=^TFields77;
  TFields78=record case byte of 0: (Addr2: pointer); 1: (Buf190: array[0..7] of byte; Temp16: text) end;
  PFields76=^TFields78;
  TFields79=record case byte of 0: (Buf217: array[0..21] of byte; Num16: word); 1: (Buf192: array[0..960] of byte;
Temp18: TStr79); 2: (Buf218: array[0..0] of byte; Val15: byte); 3: (Buf219: array[0..2] of byte; Val51: byte); 4: (
  Buf220: array[0..25] of byte; Total15: longint); 5: (Buf270: array[0..369] of byte; Val43: byte); 6: (Buf272:
  array[0..19] of
byte; Num40: word); 7: (Buf273: array[0..388] of byte; Val52: byte); 8: (Buf274: array[0..33] of byte; Addr12: pointer);
  9: (
  Buf276: array[0..23] of byte; Idx11: integer); 10: (Buf277: array[0..23] of byte; Num41: word); 11: (Buf278:
  array[0..337] of
byte; Num34: word); 12: (Buf279: array[0..517] of byte; Temp12: file) end; PFields77=^TFields79;
  TFields80=record case byte of 0: (Buf271: array[0..3] of byte; Num42: word) end; PFields78=^TFields80;
  TFields81=record case byte of 0: (Buf194: array[0..5] of byte; Total28: longint); 1: (Buf190: array[0..5] of byte;
Val53: byte); 2: (Buf195: array[0..9] of byte; Val54: byte) end; PFields79=^TFields81;
  TFields82=record case byte of 0: (Addr2: pointer); 1: (Buf190: array[0..3] of byte; Addr11: pointer) end;
  PFields80=^TFields82;
  TFields83=record case byte of 0: (Buf217: array[0..11] of byte; Num37: word) end; PFields81=^TFields83;
  TFields84=record case byte of 0: (Buf271: array[0..9] of byte; Val55: byte) end; PFields82=^TFields84;
  TFields85=record case byte of 0: (Val34: byte); 1: (Buf233: array[0..1] of byte; Val56: byte); 2: (Buf246: array[0..2]
  of
byte; Val57: byte); 3: (Buf247: array[0..7] of byte; Num43: word); 4: (Buf248: array[0..3] of byte; Num44: word) end;
  PFields83=^TFields85;
  TFields86=record case byte of 0: (Addr2: pointer); 1: (Buf190: array[0..3] of byte; Addr11: pointer) end;
  PFields84=^TFields86;
  TFields87=record case byte of 0: (Val58: byte) end; PFields85=^TFields87;
  TFields88=record case byte of 0: (Buf271: array[0..137] of byte; Total29: longint); 1: (Buf221: array[0..75] of byte;
Num45: word); 2: (Buf222: array[0..1] of byte; Num46: word); 3: (Num47: word); 4: (Buf280: array[0..141] of byte; Temp19:
  file);
5: (Buf281: array[0..5] of byte; Addr13: pointer); 6: (Buf282: array[0..137] of byte; Num48: word); 7: (Buf283:
  array[0..5] of byte;
 Total24: longint); 8: (Buf284: array[0..10] of byte; Val59: byte); 9: (Buf285: array[0..3] of byte; Num42: word) end;
  PFields86=^TFields88;
  TFields89=record case byte of 0: (Addr2: pointer); 1: (Buf190: array[0..3] of byte; Addr11: pointer) end;
  PFields87=^TFields89;
  TFields90=record case byte of 0: (Buf217: array[0..5] of byte; Num49: word); 1: (Buf192: array[0..1] of byte; Val46:
  byte);
2: (Buf218: array[0..2] of byte; Val51: byte); 3: (Buf219: array[0..11] of byte; Num37: word); 4: (Buf220: array[0..17]
  of byte;
Num38: word); 5: (Buf270: array[0..369] of byte; Val43: byte); 6: (Buf272: array[0..19] of byte; Num40: word); 7: (
  Buf273: array[0..33] of byte; Addr12: pointer); 8: (Buf274: array[0..33] of byte; Total30: longint); 9: (Buf276:
  array[0..29] of
byte; Addr10: pointer); 10: (Buf277: array[0..7] of byte; Num35: word); 11: (Buf278: array[0..25] of byte; Total15:
  longint)
end; PFields88=^TFields90;
  TFields91=record case byte of 0: (Buf271: array[0..9] of byte; Val55: byte); 1: (Total31: longint); 2: (Buf222:
  array[0..137]
of byte; Total29: longint); 3: (Num47: word) end; PFields89=^TFields91;
  TFields92=record case byte of 0: (Buf232: array[0..7] of byte; Num43: word); 1: (Buf233: array[0..3] of byte; Num44:
  word)
end; PFields90=^TFields92;
  TFields93=record case byte of 0: (Buf223: array[0..3] of byte; Num50: word) end; PFields91=^TFields93;
  TFields94=record case byte of 0: (Addr2: pointer); 1: (Buf190: array[0..3] of byte; Addr11: pointer) end;
  PFields92=^TFields94;
  TFields95=record case byte of 0: (Buf217: array[0..960] of byte; Temp17: string) end; PFields93=^TFields95;
  TFields96=record case byte of 0: (Buf271: array[0..141] of byte; Temp19: file); 1: (Buf221: array[0..9] of byte;
Val55: byte); 2: (Buf222: array[0..137] of byte; Total29: longint); 3: (Buf275: array[0..3] of byte; Num42: word); 4: (
  Buf280: array[0..17] of byte; Num51: word); 5: (Buf281: array[0..13] of byte; Num52: word) end; PFields94=^TFields96;
  TFields97=record case byte of 0: (Val60: byte) end; PFields95=^TFields97;
  TFields98=record case byte of 0: (Buf194: array[0..3] of byte; Total27: longint); 1: (Total14: longint); 2: (Buf195:
  array[0..3]
of byte; Val50: byte); 3: (Val13: byte) end; PFields96=^TFields98;
  TFields99=record case byte of 0: (Buf194: array[0..3] of byte; Val50: byte); 1: (Val13: byte) end;
  PFields97=^TFields99;
  TFields100=record case byte of 0: (Addr2: pointer); 1: (Buf190: array[0..3] of byte; Addr11: pointer) end;
  PFields98=^TFields100;
  TFields101=record case byte of 0: (Buf217: array[0..21] of byte; Num16: word); 1: (Buf192: array[0..960] of byte;
Temp18: TStr79); 2: (Buf218: array[0..960] of byte; Temp17: string); 3: (Buf219: array[0..33] of byte; Addr12: pointer);
  4: (
  Buf220: array[0..337] of byte; Num34: word); 5: (Buf270: array[0..369] of byte; Val43: byte); 6: (Buf272: array[0..517]
  of
byte; Temp12: file); 7: (Buf273: array[0..1] of byte; Val46: byte) end; PFields99=^TFields101;
  TFields102=record case byte of 0: (Buf271: array[0..141] of byte; Temp19: file) end; PFields100=^TFields102;
  TFields103=record case byte of 0: (Buf194: array[0..3] of byte; Total27: longint); 1: (Total14: longint); 2: (Buf195:
  array[0..3]
of byte; Val50: byte); 3: (Val13: byte) end; PFields101=^TFields103;
  TFields104=record case byte of 0: (Buf194: array[0..3] of byte; Val50: byte); 1: (Val13: byte) end;
  PFields102=^TFields104;
  TFields105=record case byte of 0: (Addr2: pointer); 1: (Buf190: array[0..3] of byte; Addr11: pointer); 2: (Buf195:
  array[0..7]
of byte; Val61: byte); 3: (Buf196: array[0..8203] of byte; Num53: word); 4: (Buf197: array[0..7] of byte;
  Buf286: array[0..1] of longint); 5: (Buf198: array[0..11] of byte; Val62: byte); 6: (Buf199: array[0..4107] of byte;
Val63: byte); 7: (Buf200: array[0..4107] of byte; Total32: longint); 8: (Buf201: array[0..4103] of byte;
  Buf287: array[0..1] of longint); 9: (Buf202: array[0..11] of byte; Total33: longint) end; PFields103=^TFields105;
  TFields106=record case byte of 0: (Buf217: array[0..960] of byte; Temp17: string) end; PFields104=^TFields106;
  TFields107=record case byte of 0: (Buf271: array[0..141] of byte; Temp19: file) end; PFields105=^TFields107;
  TFields108=record case byte of 0: (Addr2: pointer); 1: (Buf190: array[0..3] of byte; Addr11: pointer); 2: (Buf195:
  array[0..7]
of byte; Total34: longint); 3: (Buf196: array[0..7] of byte; Buf286: array[0..1] of longint); 4: (Buf197: array[0..4103]
  of
byte; Buf287: array[0..1] of longint) end; PFields106=^TFields108;
  TFields109=record case byte of 0: (Buf217: array[0..960] of byte; Temp18: TStr79); 1: (Buf192: array[0..960] of byte;
Temp17: string); 2: (Buf218: array[0..21] of byte; Num16: word); 3: (Buf219: array[0..25] of byte; Total15: longint); 4: (
  Buf220: array[0..33] of byte; Addr12: pointer); 5: (Buf270: array[0..337] of byte; Num34: word); 6: (Buf272:
  array[0..369] of
byte; Val43: byte); 7: (Buf273: array[0..517] of byte; Temp12: file); 8: (Buf274: array[0..1] of byte; Val46: byte) end;
  PFields107=^TFields109;
  TFields110=record case byte of 0: (Buf271: array[0..141] of byte; Temp19: file); 1: (Buf221: array[0..9] of byte;
Val55: byte); 2: (Buf222: array[0..137] of byte; Total29: longint) end; PFields108=^TFields110;
  TFields111=record case byte of 0: (Buf194: array[0..47] of byte; Total35: longint); 1: (Val13: byte); 2: (Total14:
  longint); 3: (
  Buf196: array[0..47] of byte; Val64: byte); 4: (Buf197: array[0..11] of byte; Num13: word); 5: (Buf198: array[0..13] of
  byte;
Num54: word); 6: (Buf199: array[0..15] of byte; Num55: word); 7: (Buf200: array[0..17] of byte; Num14: word); 8: (
  Buf201: array[0..19] of byte; Num15: word); 9: (Buf202: array[0..21] of byte; Num10: word); 10: (Buf203: array[0..23]
  of byte;
Total36: longint); 11: (Buf204: array[0..27] of byte; Total37: longint); 12: (Buf205: array[0..31] of byte; Total38:
  longint);
13: (Buf206: array[0..43] of byte; Total39: longint) end; PFields109=^TFields111;
  TFields112=record case byte of 0: (Val13: byte); 1: (Buf190: array[0..47] of byte; Val64: byte) end;
  PFields110=^TFields112;
  TFields113=record case byte of 0: (Addr2: pointer); 1: (Buf190: array[0..5] of byte; Num12: word); 2: (Buf195:
  array[0..7] of
byte; Num8: word); 3: (Buf196: array[0..51] of byte; Temp20: file) end; PFields111=^TFields113;
  TFields114=record case byte of 0: (Buf217: array[0..960] of byte; Temp17: string) end; PFields112=^TFields114;
  TFields115=record case byte of 0: (Addr2: pointer); 1: (Buf190: array[0..51] of byte; Temp20: file); 2: (Buf195:
  array[0..5]
of byte; Num12: word); 3: (Buf196: array[0..7] of byte; Num8: word) end; PFields113=^TFields115;
  TFields116=record case byte of 0: (Val58: byte) end; PFields114=^TFields116;
  TFields117=record case byte of 0: (Addr2: pointer); 1: (Buf190: array[0..7] of byte; Num8: word); 2: (Buf195:
  array[0..5] of
byte; Num12: word); 3: (Buf196: array[0..51] of byte; Temp20: file); 4: (Buf197: array[0..47] of byte; Addr14: pointer);
  5: (
  Buf198: array[0..47] of byte; Total35: longint) end; PFields115=^TFields117;
  TFields118=record case byte of 0: (Val58: byte) end; PFields116=^TFields118;
  TFields119=record case byte of 0: (Addr2: pointer); 1: (Buf190: array[0..3] of byte; Val50: byte) end;
  PFields117=^TFields119;
  TFields120=record case byte of 0: (Val58: byte) end; PFields118=^TFields120;
  TFields121=record case byte of 0: (Addr2: pointer); 1: (Buf190: array[0..3] of byte; Val50: byte) end;
  PFields119=^TFields121;
  TFields122=record case byte of 0: (Val58: byte) end; PFields120=^TFields122;
  TFields123=record case byte of 0: (Addr2: pointer); 1: (Buf190: array[0..3] of byte; Val50: byte); 2: (Buf195:
  array[0..9] of
byte; Num9: word) end; PFields121=^TFields123;
  TFields124=record case byte of 0: (Val58: byte) end; PFields122=^TFields124;
  TFields125=record case byte of 0: (Val45: byte) end; PFields123=^TFields125;
  TFields126=record case byte of 0: (Addr15: pointer); 1: (Buf192: array[0..11] of byte; Num37: word); 2: (Buf218:
  array[0..13]
of byte; Num17: word); 3: (Buf219: array[0..15] of byte; Num23: word); 4: (Buf220: array[0..4] of byte; Val65: byte); 5: (
  Buf270: array[0..17] of byte; Num38: word); 6: (Buf272: array[0..23] of byte; Total40: longint); 7: (Buf273:
  array[0..27] of byte;
Total41: longint); 8: (Buf274: array[0..31] of byte; Total42: longint); 9: (Buf276: array[0..19] of byte; Num40: word);
  10: (
  Buf277: array[0..21] of byte; Num16: word); 11: (Buf278: array[0..39] of byte; Total43: longint) end;
  PFields124=^TFields126;
  TFields127=record case byte of 0: (Val19: byte) end; PFields125=^TFields127;
  TFields128=record case byte of 0: (Addr2: pointer); 1: (Buf190: array[0..13] of byte; Num54: word); 2: (Buf195:
  array[0..17]
of byte; Num14: word); 3: (Buf196: array[0..27] of byte; Total37: longint) end; PFields126=^TFields128;
  TFields129=record case byte of 0: (Val58: byte) end; PFields127=^TFields129;
  TFields130=record case byte of 0: (Addr2: pointer); 1: (Buf190: array[0..19] of byte; Num15: word); 2: (Buf195:
  array[0..15]
of byte; Num55: word); 3: (Buf196: array[0..21] of byte; Num10: word); 4: (Buf197: array[0..4] of byte; Val66: byte) end;
  PFields128=^TFields130;
  TFields131=record case byte of 0: (Val58: byte) end; PFields129=^TFields131;
  TFields132=record case byte of 0: (Addr2: pointer); 1: (Buf190: array[0..31] of byte; Total38: longint); 2: (
  Buf195: array[0..35] of byte; Val67: byte); 3: (Buf196: array[0..39] of byte; Total44: longint); 4: (Buf197:
  array[0..35] of byte;
Total45: longint); 5: (Buf198: array[0..27] of byte; Total37: longint) end; PFields130=^TFields132;
  TFields133=record case byte of 0: (Val58: byte) end; PFields131=^TFields133;
  TFields134=record case byte of 0: (Addr2: pointer); 1: (Buf190: array[0..17] of byte; Num14: word); 2: (Buf195:
  array[0..13]
of byte; Num54: word) end; PFields132=^TFields134;
  TFields135=record case byte of 0: (Buf217: array[0..33] of byte; Addr12: pointer); 1: (Buf192: array[0..33] of byte;
Total30: longint); 2: (Buf218: array[0..29] of byte; Addr10: pointer); 3: (Buf219: array[0..7] of byte; Num35: word); 4: (
  Buf220: array[0..25] of byte; Total15: longint) end; PFields133=^TFields135;
  TFields136=record case byte of 0: (Addr5: pointer); 1: (Buf221: array[0..31] of byte; Total46: longint); 2: (
  Buf222: array[0..13] of byte; Num52: word); 3: (Buf275: array[0..43] of byte; Total47: longint); 4: (Buf280:
  array[0..27] of byte;
Total48: longint); 5: (Buf281: array[0..35] of byte; Total49: longint); 6: (Buf282: array[0..17] of byte; Num51: word);
  7: (
  Buf283: array[0..15] of byte; Num56: word); 8: (Buf284: array[0..35] of byte; Val68: byte); 9: (Buf285: array[0..51] of
  byte;
Temp21: file) end; PFields134=^TFields136;
  TFields137=record case byte of 0: (Buf232: array[0..21] of byte; Num57: word); 1: (Buf233: array[0..960] of byte;
Temp22: TStr79); 2: (Buf246: array[0..960] of byte; Temp23: string); 3: (Buf247: array[0..369] of byte; Val69: byte); 4: (
  Buf248: array[0..2] of byte; Val57: byte); 5: (Buf249: array[0..19] of byte; Num58: word); 6: (Buf250: array[0..5] of
  byte;
Num59: word); 7: (Buf251: array[0..1] of byte; Val56: byte); 8: (Buf252: array[0..11] of byte; Num60: word); 9: (
  Buf253: array[0..17] of byte; Num61: word); 10: (Buf255: array[0..33] of byte; Addr16: pointer); 11: (Buf288:
  array[0..337] of
byte; Num62: word); 12: (Buf257: array[0..517] of byte; Temp24: file) end; PFields135=^TFields137;
  TFields138=record case byte of 0: (Buf223: array[0..3] of byte; Num50: word) end; PFields136=^TFields138;
  TFields139=record case byte of 0: (Buf194: array[0..15] of byte; Num55: word); 1: (Buf190: array[0..15] of byte;
Idx12: integer); 2: (Buf195: array[0..13] of byte; Num54: word) end; PFields137=^TFields139;
  TFields140=record case byte of 0: (Buf217: array[0..1] of byte; Num7: word); 1: (Num63: word) end;
  PFields138=^TFields140;
  TFields141=record case byte of 0: (Num64: word); 1: (Buf190: array[0..1] of byte; Num6: word); 99: (Buf191: array[1..4]
  of
byte) end;
  TFields142=record case byte of 0: (Num64: word); 1: (Buf190: array[0..1] of byte; Num6: word) end;
  PFields139=^TFields142;
  TFields143=record case byte of 0: (Num63: word); 1: (Buf192: array[0..1] of byte; Num7: word) end;
  PFields140=^TFields143;
  TFields144=record case byte of 0: (Num47: word); 1: (Buf221: array[0..1] of byte; Num46: word) end;
  PFields141=^TFields144;
  TFields145=record case byte of 0: (Buf194: array[0..1] of byte; Num6: word); 1: (Num64: word); 2: (Buf195: array[0..17]
  of
byte; Num14: word); 3: (Buf196: array[0..13] of byte; Num54: word); 4: (Buf197: array[0..15] of byte; Num55: word) end;
  PFields142=^TFields145;
  TFields146=record case byte of 0: (Buf194: array[0..13] of byte; Num54: word); 1: (Buf190: array[0..15] of byte;
Num55: word); 2: (Num64: word); 3: (Buf196: array[0..1] of byte; Num6: word) end; PFields143=^TFields146;
  TFields147=record case byte of 0: (Buf194: array[0..19] of byte; Val70: byte); 1: (Buf190: array[0..19] of byte;
Total50: longint); 2: (Buf195: array[0..23] of byte; Val71: byte); 3: (Buf196: array[0..23] of byte; Total36: longint)
  end;
  PFields144=^TFields147;
  TFields148=record case byte of 0: (Buf194: array[0..19] of byte; Val70: byte); 1: (Buf190: array[0..23] of byte;
Val71: byte) end; PFields145=^TFields148;
  TFields149=record case byte of 0: (Buf194: array[0..27] of byte; Total37: longint); 1: (Buf190: array[0..31] of byte;
Total38: longint); 2: (Buf195: array[0..19] of byte; Total50: longint); 3: (Buf196: array[0..23] of byte; Total36:
  longint); 4: (
  Buf197: array[0..27] of byte; Val72: byte); 5: (Buf198: array[0..31] of byte; Val73: byte); 6: (Buf199: array[0..117]
  of byte;
Total51: longint); 7: (Buf200: array[0..9] of byte; Num9: word) end; PFields146=^TFields149;
  TFields150=record case byte of 0: (Buf194: array[0..31] of byte; Val73: byte); 1: (Buf190: array[0..27] of byte;
Val72: byte) end; PFields147=^TFields150;
  TFields151=record case byte of 0: (Buf194: array[0..9] of byte; Num9: word) end; PFields148=^TFields151;
  TFields152=record case byte of 0: (Val45: byte) end; PFields149=^TFields152;
  TFields153=record case byte of 0: (Buf194: array[0..117] of byte; Total51: longint) end; PFields150=^TFields153;
  TFields154=record case byte of 0: (Buf194: array[0..115] of byte; Val74: byte); 1: (Buf190: array[0..116] of byte;
Val75: byte) end; PFields151=^TFields154;
  TFields155=record case byte of 0: (Buf194: array[0..117] of byte; Total51: longint); 1: (Buf190: array[0..117] of byte;
Temp25: THandler); 2: (Buf195: array[0..27] of byte; Total37: longint); 3: (Buf196: array[0..3] of byte; Num65: word); 4:
  (
  Buf197: array[0..99] of byte; Val76: byte) end; PFields152=^TFields155;
  TFields156=record case byte of 0: (Buf194: array[0..31] of byte; Addr17: pointer) end; PFields153=^TFields156;
  TFields157=record case byte of 0: (Buf217: array[0..11] of byte; Num37: word); 1: (Buf192: array[0..7] of byte; Num35:
  word);
2: (Buf218: array[0..35] of byte; Val77: byte); 3: (Buf219: array[0..67] of byte; Num66: word); 4: (Buf220: array[0..69]
  of byte;
Total52: longint); 5: (Buf270: array[0..99] of byte; Val78: byte); 6: (Buf272: array[0..103] of byte; Num67: word); 7: (
  Buf273: array[0..99] of byte; Total53: longint); 8: (Buf274: array[0..27] of byte; Addr18: pointer); 9: (Buf276:
  array[0..19] of
byte; Total54: longint); 10: (Buf277: array[0..3] of byte; Num68: word); 11: (Buf278: array[0..5] of byte; Num49: word);
  12: (
  Buf279: array[0..115] of byte; Val79: byte); 13: (Buf289: array[0..9] of byte; Num36: word); 14: (Buf290: array[0..31]
  of byte;
 Addr19: pointer); 15: (Buf291: array[0..31] of byte; Total42: longint); 16: (Buf292: array[0..23] of byte; Total40:
  longint)
end; PFields154=^TFields157;
  TFields158=record case byte of 0: (Buf194: array[0..35] of byte; Val67: byte); 1: (Buf190: array[0..67] of byte;
Num69: word) end; PFields155=^TFields158;
  TFields159=record case byte of 0: (Total14: longint); 1: (Buf190: array[0..3] of byte; Total27: longint); 2: (Val13:
  byte); 3: (
  Buf196: array[0..3] of byte; Val50: byte) end; PFields156=^TFields159;
  TFields160=record case byte of 0: (Addr2: pointer); 1: (Buf190: array[0..3] of byte; Addr11: pointer) end;
  PFields157=^TFields160;
  TFields161=record case byte of 0: (Buf217: array[0..3] of byte; Temp26: file) end; PFields158=^TFields161;
  TFields162=record case byte of 0: (Buf271: array[0..9] of byte; Num70: word) end; PFields159=^TFields162;
  TFields163=record case byte of 0: (Addr2: pointer); 1: (Buf190: array[0..3] of byte; Addr11: pointer) end;
  PFields160=^TFields163;
  TFields164=record case byte of 0: (Buf217: array[0..3] of byte; Temp26: file); 1: (Buf192: array[0..131] of byte;
Total55: longint); 2: (Num63: word); 3: (Val80: byte) end; PFields161=^TFields164;
  TFields165=record case byte of 0: (Val19: byte) end; PFields162=^TFields165;
  TFields166=record case byte of 0: (Addr2: pointer); 1: (Buf190: array[0..3] of byte; Addr11: pointer) end;
  PFields163=^TFields166;
  TFields167=record case byte of 0: (Buf217: array[0..1] of byte; Num7: word); 1: (Buf192: array[0..3] of byte; Temp26:
  file);
2: (Buf218: array[0..215] of byte; Val81: byte) end; PFields164=^TFields167;
  TFields168=record case byte of 0: (Val19: byte) end; PFields165=^TFields168;
  TFields169=record case byte of 0: (Buf194: array[0..3] of byte; Addr11: pointer); 1: (Addr2: pointer); 2: (Buf195:
  array[0..7]
of byte; Total34: longint); 3: (Buf196: array[0..7] of byte; Temp27: THandler); 4: (Buf197: array[0..3] of byte; Total27:
  longint)
end; PFields166=^TFields169;
  TFields170=record case byte of 0: (Buf217: array[0..3] of byte; Num68: word); 1: (Buf192: array[0..27] of byte;
Total41: longint); 2: (Buf218: array[0..99] of byte; Val78: byte) end; PFields167=^TFields170;
  TFields171=record case byte of 0: (Num47: word); 1: (Buf221: array[0..1] of byte; Num46: word); 2: (Buf222:
  array[0..215] of
byte; Buf293: array[0..1] of byte) end; PFields168=^TFields171;
  TFields172=record case byte of 0: (Buf194: array[0..3] of byte; Addr11: pointer); 1: (Addr2: pointer); 2: (Buf195:
  array[0..7]
of byte; Total34: longint); 3: (Buf196: array[0..3] of byte; Total27: longint) end; PFields169=^TFields172;
  TFields173=record case byte of 0: (Buf217: array[0..117] of byte; Total56: longint); 1: (Buf192: array[0..117] of byte;
Addr20: pointer) end; PFields170=^TFields173;
  TFields174=record case byte of 0: (Buf271: array[0..135] of byte; Temp28: TStr79); 1: (Buf221: array[0..3] of byte;
Temp29: file); 2: (Buf222: array[0..135] of byte; Temp30: string); 3: (Buf275: array[0..131] of byte; Total57: longint);
  4: (
Num47: word); 5: (Buf281: array[0..1] of byte; Num46: word) end; PFields171=^TFields174;
  TFields175=record case byte of 0: (Buf194: array[0..3] of byte; Addr11: pointer); 1: (Addr2: pointer); 2: (Buf195:
  array[0..7]
of byte; Total34: longint); 3: (Buf196: array[0..3] of byte; Total27: longint) end; PFields172=^TFields175;
  TFields176=record case byte of 0: (Buf217: array[0..117] of byte; Total56: longint); 1: (Buf192: array[0..117] of byte;
Addr20: pointer); 2: (Buf218: array[0..35] of byte; Val77: byte); 3: (Buf219: array[0..67] of byte; Num66: word) end;
  PFields173=^TFields176;
  TFields177=record case byte of 0: (Buf271: array[0..135] of byte; Temp28: TStr79); 1: (Buf221: array[0..3] of byte;
Temp29: file); 2: (Buf222: array[0..135] of byte; Temp30: string); 3: (Buf275: array[0..131] of byte; Total57: longint);
  4: (
Num47: word); 5: (Buf281: array[0..1] of byte; Num46: word) end; PFields174=^TFields177;
var
  FaxSignatureView: TCharArray6 absolute FaxSignature;
  FaxFlag2Word: word absolute FaxFlag2;
  FaxBitMaskBuffer: array[0..1] of byte absolute FaxBitMask;
  FaxNum7Value: byte absolute FaxNum7;
  FaxFlag3Word: word absolute FaxFlag3;
  FaxFlagsBuffer: array[0..1] of byte absolute FaxFlags;
  FaxLeftMaskBuffer: array[0..1] of byte absolute FaxLeftMask;
  FaxPageWidthBuffer: array[0..1] of word absolute FaxPageWidth;
  FaxPageHeightBuffer: array[0..1] of word absolute FaxPageHeight;
{ Flag is set. }
function FlagIsSet(Flags, FlagMask: word): byte; inline($5A/$58/$21/$D0/$74/$02/$B0/$01);
{ Call the fax scan line. }
procedure RunApFax(var Arg; Arg2: word);
begin
  asm
    les di,Arg
    mov dx,word ptr es:[di]
    xor ax,ax
    mov cx,$10
  @ShiftRightA: shr dx,1
    rcl ax,1
    loop @ShiftRightA
    mov cx,$10
    sub cx,Arg2
    shr ax,cl
    mov word ptr es:[di],ax
  end;
end;
{ Process the fax scan line. }
procedure ProcessApFax(var Arg; var Arg2);
var
  Buf294: array[1..2] of byte;
  Num71: word absolute Buf294;
begin
  for Num71 := 0 to 63 do begin
    with TFields(TBlock02(Arg)[Num71]) do begin
      RunApFax(Temp, Num6);
    end;
  end;
  for Num71 := 0 to 26 do begin
    with TFields2(TBlock02(Arg2)[Num71]) do begin
      RunApFax(Temp2, Num7);
    end;
  end;
end;
{ Call the fax scan line. }
procedure RunApFax2;
begin
  ProcessApFax(FaxWhiteTerm, FaxWhiteMakeup);
  ProcessApFax(FaxBlackTerm, FaxBlackMakeup);
  RunApFax(FaxNum7Value, FaxNum8);
  RunApFax(FaxFlag3, FaxNum9);
end;
{ Call the fax scan line. }
function RunApFax3(Arg: string; Arg2: TStr4): string;
var
  Buf295: array[1..2] of byte;
  Val82: byte absolute Buf295;
  Num72: word absolute Buf295;
  { Locate the text in the string. }
  function ApFaxCopyText(Num73: string; var Num74): byte;
  var
    Buf296: array[1..2] of byte;
    Num75: word absolute Buf296;
  begin
    word(Num74) := 0;
    for Num75 := TOctetView5(Num73).v downto 1 do begin
      if ((TOctetView4(Num73).v[Num75])=46) and (word(Num74)=0) then begin
        word(Num74) := Num75;
      end;
    end;
    ApFaxCopyText := byte((word(Num74)>0) and ((pos('\', copy(Num73, word(Num74) + 1, 64)))=0));
  end;
begin
  if (TOctetView5(Arg).v)=0 then begin
    RunApFax3 := '';
  end else begin
    if ApFaxCopyText(Arg, Val82)<>0 then begin
      RunApFax3 := copy(Arg, 1, Num72)+Arg2;
    end else begin
      RunApFax3 := Arg+'.'+Arg2;
    end;
  end;
end;
{ Remove characters from the string. }
function ApFaxDeleteText(Arg: string): string;
var
  Buf297: array[1..2] of byte;
  Num76: word absolute Buf297;
begin
  while ((TOctetView5(Arg).v)>0) and ((TOctetView4(Arg).v[TOctetView5(Arg).v])<=32) do begin
    dec(TOctetView5(Arg).v);
  end;
  Num76 := 1;
  while ((TOctetView5(Arg).v)>=Num76) and ((TOctetView4(Arg).v[Num76])<=32) do begin
    inc(Num76);
  end;
  dec(Num76);
  if Num76>0 then begin
    delete(Arg, 1, Num76);
  end;
  ApFaxDeleteText := Arg;
end;
{ Return the fax scan line. }
function GetApFax(Arg: string): string;
begin
  Arg := ApFaxDeleteText(Arg);
  if (TOctetView6(Arg).v)=34 then begin
    TOctetView6(Arg).v := 32;
  end;
  while ((TOctetView5(Arg).v)>0) and (not ((CountryUpper(TOctetView4(Arg).v[TOctetView5(Arg).v])) in [48..57, 65..90]))
  do begin
    dec(TOctetView5(Arg).v);
  end;
  GetApFax := ApFaxDeleteText(Arg);
end;
{ Read the system date. }
function ApFaxReadDate: longint;
var
  Buf298: array[1..4] of byte;
  Total58: longint absolute Buf298;
  Buf299: array[1..2] of byte;
  Num77: word absolute Buf299;
  Buf300: array[1..2] of byte;
  Num78: word absolute Buf300;
  Buf301: array[1..2] of byte;
  Num79: word absolute Buf301;
  Buf302: array[1..2] of byte;
  Num80: word absolute Buf302;
  Buf303: array[1..2] of byte;
  Num81: word absolute Buf303;
  Buf304: array[1..2] of byte;
  Num82: word absolute Buf304;
  Temp31: TByteArray12 absolute Buf304;
  Buf305: array[1..2] of byte;
  Num83: word absolute Buf305;
begin
  getdate(Num82, Num81, Num80, Num83);
  gettime(Num79, Num78, Num77, Num83);
  packtime(DateTime(Temp31), Total58);
  ApFaxReadDate := Total58;
end;
{ Copy the data to the destination. }
procedure ApFaxCopyData(var Arg; Arg2: word; Arg3: byte);
begin
  if byte(Arg)>254 then begin
    move(TOctetAt2(Arg).v, TOctetAt1(Arg).v, byte(Arg) - 1);
  end else begin
    inc(byte(Arg));
  end;
  TOctetAt0(Arg)[byte(Arg)] := Arg3;
end;
{ Locate the text in the string. }
procedure ApFaxFindText(var Arg: openstring);
var
  Buf294: array[1..2] of byte;
  Idx13: integer absolute Buf294;
begin
  Arg := ApFaxDeleteText(Arg);
  Idx13 := pos(':', Arg);
  if Idx13=0 then begin
    Idx13 := pos('=', Arg);
  end;
  if Idx13>0 then begin
    delete(Arg, 1, Idx13);
  end;
  Arg := ApFaxDeleteText(Arg);
end;
{ Return the fax scan line. }
function GetApFax2(var Arg): byte;
begin
  GetApFax2 := byte(TCharArray6(Arg)=FaxSignatureView);
end;
{ Return the fax scan line. }
function GetApFax3: string;
begin
  GetApFax3 := MenuFmtReadDate;
end;
{ Return the fax scan line. }
function GetApFax4: string;
begin
  GetApFax4 := MenuFmtReadTime2;
end;
{ Initialise the work area. }
procedure ApFaxClearBuffer(Arg: pointer);
begin
  with PFields(Arg)^ do begin
    fillchar(Addr^, 2048, 0);
    Num8 := 0;
    Num9 := 0;
  end;
end;
{ Check the result of the port operation. }
procedure ApFaxSetStatus(var Arg);
begin
  if TryGetMem(Arg, 1045)=0 then begin
    SetPortStatus(8);
  end else begin
    with PFields2(pointer(Arg))^ do begin
      Total8 := 0;
      Total9 := 0;
      Total10 := 0;
      if (TryGetMem(Val2, 2048)=0) or (TryGetMem(Val3, 2048)=0) or (TryGetMem(Val4, FaxNum6)=0) then begin
        FreeApFax(Arg);
      end else begin
        ApFaxClearBuffer(pointer(Arg));
        Val5 := 0;
        Val6 := 0;
        Val7 := 0;
        Temp3 := StrCaseClearBuffer(' ', 32, 20);
        Total11 := 0;
        fillchar(Val8, 64, 0);
        move(FaxSignature, Val8, 6);
        Total12 := 64;
        fillchar(Val9, 16, 0);
        Total13 := 0;
        Num10 := 0;
        Num11 := 0;
        Val10 := 0;
        Val11 := 0;
        Num12 := FaxNum5;
        Num13 := 1728;
        Val12 := 0;
        Num14 := FaxNum2;
        Num15 := FaxNum3;
        SetPortStatus(0);
      end;
    end;
  end;
end;
{ Free ap fax. }
procedure FreeApFax(var Arg);
begin
  with PFields3(pointer(Arg))^ do begin
    ReleaseMem(Val4, FaxNum6);
    ReleaseMem(Val3, 2048);
    ReleaseMem(Val2, 2048);
  end;
  ReleaseMem(Arg, 1045);
end;
{ Check the result of the port operation. }
procedure ApFaxSetStatus2(var Arg);
begin
  if TryGetMem(Arg, 4)=0 then begin
    SetPortStatus(8);
  end else begin
    with PFields4(pointer(Arg))^ do begin
      ApFaxSetStatus(Val13);
      if Total14=0 then begin
        SetPortStatus(8);
        ReleaseMem(Arg, 4);
      end else begin
        SetPortStatus(0);
      end;
    end;
  end;
end;
{ Free ap fax. }
procedure FreeApFax2(var Arg);
var
  Arg8: array[1..4] of byte;
begin
  FreeApFax(pointer(Arg)^);
  ReleaseMem(Arg, 4);
end;
{ Return the fax scan line. }
function GetApFax5(Arg: pointer; Arg2: byte; Arg3: byte): byte;
var
  Arg8: array[1..4] of byte;
begin
  with PFields5(PPointerAt0(longint(Arg))^)^ do begin
    if Total11<>0 then begin
      GetApFax5 := Temp4(longint(Arg), Arg2, Arg3);
    end else begin
      GetApFax5 := 0;
    end;
  end;
end;
{ Set the fax scan line. }
procedure SetApFax(Arg: pointer; Arg2: pointer);
var
  Arg8: array[1..4] of byte;
begin
  with PFields6(PPointerAt0(longint(Arg))^)^ do begin
    Total11 := longint(Arg2);
  end;
end;
{ Set the fax scan line. }
procedure SetApFax2(Arg: pointer; var Arg2; var Arg3);
begin
  with PFields7(Arg)^ do begin
    with PFields8(Addr2)^ do begin
      longint(Arg2) := Total15;
      word(Arg3) := Num16;
    end;
  end;
end;
{ Set the fax scan line. }
procedure SetApFax3(Arg: pointer; Arg2: TStr79);
begin
  with PFields9(Arg)^ do begin
    with PFields10(Addr2)^ do begin
      Temp5 := Arg2;
    end;
  end;
end;
{ Set the fax scan line. }
procedure SetApFax4(Arg: pointer; Arg2: TStr20);
begin
  with PFields11(Arg)^ do begin
    with PFields12(Addr2)^ do begin
      Temp6 := StrCaseClearBuffer(Arg2, 32, 20);
    end;
  end;
end;
{ Set the fax scan line. }
procedure SetApFax5(Arg: pointer; Arg2: word; Arg3: word);
var
  Arg8: array[1..4] of byte;
begin
  with PFields13(PPointerAt0(longint(Arg))^)^ do begin
    Num14 := Arg2;
    Num15 := Arg3;
  end;
end;
{ Read the next block. }
function ApFaxReadBlock(Arg: pointer; Arg2: byte; Arg3: byte): byte;
var
  Buf306: array[1..129] of byte;
  Temp32: file absolute Buf306;
  Buf307: array[1..2] of byte;
  Num84: word absolute Buf307;
  Buf308: array[1..2] of byte;
  Num85: word absolute Buf308;
  Buf309: array[1..2] of byte;
  Idx14: integer absolute Buf309;
  Buf310: array[1..2] of byte;
  Idx15: integer absolute Buf310;
  Buf311: array[1..2] of byte;
  Num86: word absolute Buf311;
  Buf312: array[1..2] of byte;
  Num87: word absolute Buf312;
  Buf313: array[1..2] of byte;
  Val83: byte absolute Buf313;
  Num88: word absolute Buf313;
begin
  with PFields14(Arg)^ do begin
    with PFields15(Addr2)^ do begin
      ApFaxReadBlock := 0;
      assign(Temp32, FaxCArea);
      reset(Temp32, 1);
      SetPortStatus(ioresult);
      if PortStatus=0 then begin
        fillchar(Addr3^, FaxNum6, 0);
        case Arg2 of
          16: begin
            Total16 := FaxTotal;
          end;
          48: begin
            Total16 := FaxTotal2;
            seek(Temp32, 4096);
          end;
        end;
        SetPortStatus(ioresult);
        if PortStatus=0 then begin
          Num84 := Val14 * 256;
          blockread(Temp32, Addr3^, Num84, Num85);                      { Read the next block. }
          SetPortStatus(ioresult);
          if Num85<>Num84 then begin
            SetPortStatus(161);
          end;
          if PortStatus=0 then begin
            if (Arg3<>0) and (PortStatus=0) then begin
              with PFields16(@Val14)^ do begin
                Num88 := Val16 shl 1;
                for Idx15 := 255 downto 0 do begin
                  Num87 := 0;
                  Num86 := 0;
                  for Idx14 := 1 to Val17 do begin
                    move(POctetAt02(Total17)^[word((Val16 * Idx15) + Num86)], POctetAt02(Total17)^[word(Num87 + (Idx15 *
Num88))], Val18);
                    move(POctetAt02(Total17)^[word((Val16 * Idx15) + Num86)], POctetAt02(Total17)^[word(Val18 + (Num87 + (
Idx15 * Num88)))], Val18);
                    inc(Num86, Val18);
                    inc(Num87, Val18 shl 1);
                  end;
                end;
                Val16 := Val83;
                Val17 := Val17 shl 1;
              end;
            end;
            Val15 := 1;
            ApFaxReadBlock := 1;
          end;
        end;
        close(Temp32);
        if ioresult=0 then begin
        end;
      end;
    end;
  end;
end;
{ Call the fax scan line. }
procedure RunApFax4(Arg: pointer; Arg2: byte);
var
  Buf294: array[1..2] of byte;
  Num71: word absolute Buf294;
  Buf314: array[1..2] of byte;
  Num89: word absolute Buf314;
  Buf315: array[1..2] of byte;
  Total59: longint absolute Buf315;
  Num90: word absolute Buf315;
  Buf316: array[1..512] of byte;
  Buf317: array[1..2] of byte absolute Buf316;
  Val84: byte absolute Buf316;
  Buf318: array[1..2] of byte;
  Num91: word absolute Buf318;
  Buf319: array[1..2] of byte;
  Num92: word absolute Buf319;
  { Return the fax scan line. }
  function GetApFax6(Num73: word; Num74: word): byte;
  var
    Buf320: array[1..3] of byte;
    Num93: word absolute Buf320;
    Buf321: array[1..2] of byte;
    Num94: word absolute Buf321;
  begin
    with PFields17(Arg)^ do begin
      with PFields18(Addr2)^ do begin
        Num93 := (((Num73 - 1) * Num17) + ((Num74 - 1) div 8)) + 1;
        Num94 := Num74 mod 8;
        if Num94=0 then begin
          Num94 := 8;
        end;
        GetApFax6 := byte(((POctetAt0(Total18)^[Num93]) and FaxBitMaskBuffer[Num94])=FaxBitMaskBuffer[Num94]);
      end;
    end;
  end;
  { Initialise the work area. }
  procedure ApFaxClearBuffer2(Num73: longint);
  var
    Buf322: array[1..2] of byte;
    Num95: word absolute Buf322;
    Buf320: array[1..2] of byte;
    Num93: word absolute Buf320;
    Arg8: array[1..4] of byte;
  begin
    with PFields19(PPointerAt0(longint(Arg))^)^ do begin
      Num95 := ((((TWordView2(Num73).v) - 1) * 3) + (((TWordView(Num73).v) - 1) div 8)) + 1;
      Num93 := (TWordView(Num73).v) mod 8;
      if Num93=0 then begin
        Num93 := 8;
      end;
      Buf317[Num95] := Buf317[Num95] or FaxBitMaskBuffer[Num93];
    end;
  end;
begin
  with PFields20(Arg)^ do begin
    with PFields21(Addr4)^ do begin
      fillchar(Val84, 512, 0);
      with PFields22(@Val20)^ do begin
        for Num89 := 1 to Num18 do begin
          for Num90 := 1 to 20 do begin
            if GetApFax6(Num89, Buf226[Num90])<>0 then begin
              ApFaxClearBuffer2(Total59);
            end;
          end;
        end;
        if Val21<>0 then begin
          Num92 := 96;
        end else begin
          Num92 := 48;
        end;
        Num89 := 0;
        for Num91 := 1 to FaxFlagsBuffer[Temp7] do begin
          Num71 := Buf230[Num91];
          POctetAt02(Total19)^[(Arg2 * Num92) + Num89] := Buf317[Num71 + 1];
          POctetAt02(Total19)^[((Arg2 * Num92) + Num89) + 1] := Buf317[Num71 + 2];
          POctetAt02(Total19)^[((Arg2 * Num92) + Num89) + 2] := Buf317[Num71 + 3];
          inc(Num89, 3);
        end;
      end;
    end;
  end;
end;
{ Call the fax scan line. }
procedure RunApFax5(Arg: pointer; Arg2: byte);
var
  Buf294: array[1..2] of byte;
  Num71: word absolute Buf294;
  Buf314: array[1..2] of byte;
  Num89: word absolute Buf314;
  Buf315: array[1..2] of byte;
  Num90: word absolute Buf315;
  Buf298: array[1..2] of byte;
  Num96: word absolute Buf298;
  Buf299: array[1..2] of byte;
  Num77: word absolute Buf299;
  Buf300: array[1..2] of byte;
  Num78: word absolute Buf300;
  Buf301: array[1..2] of byte;
  Total60: longint absolute Buf301;
  Num79: word absolute Buf301;
  { Set the fax scan line. }
  procedure SetApFax6(Num73: word);
  begin
    with PFields23(Arg)^ do begin
      with PFields24(Addr2)^ do begin
        Num71 := (Num73 div 8) + 1;
        Num89 := (Num73 mod 8) + 1;
        if Num71<=1024 then begin
          POctetAt0(Total18)^[Num71] := (POctetAt0(Total18)^[Num71]) or FaxBitMaskBuffer[Num89];
        end;
      end;
    end;
  end;
  { Initialise the work area. }
  function ApFaxClearBuffer3(Num73: longint): byte;
  begin
    with PFields25(Arg)^ do begin
      with PFields26(Addr5)^ do begin
        with PFields27(@Val23)^ do begin
          TWordView2(Num73).v := (TWordView2(Num73).v) - Idx;
          TWordView(Num73).v := ((TWordView(Num73).v) - Idx2) - 1;
        end;
        Num71 := ((((TWordView2(Num73).v) - 1) * Num90) + ((TWordView(Num73).v) div 8)) + 1;
        Num89 := ((TWordView(Num73).v) mod 8) + 1;
        if Num71<=1024 then begin
          ApFaxClearBuffer3 := byte(((POctetAt0(Total20)^[Num71]) and FaxBitMaskBuffer[Num89])=FaxBitMaskBuffer[Num89]);
        end else begin
          ApFaxClearBuffer3 := 0;
        end;
      end;
    end;
  end;
begin
  with PFields28(Arg)^ do begin
    with PFields29(Addr6)^ do begin
      with PFields30(@Val24)^ do begin
        with PFields31(@Val25)^ do begin
          Num19 := Num21 - Num19;
          Num90 := (Num20 + 7) shr 3;
          Num96 := (Num22 + 7) and 248;
          fillchar(Addr7^, 2048, 0);
          for Num77 := 1 to word(Num96 * Idx7) do begin
            Num78 := (Num77 div Num96) + 1;
            Num79 := (Num77 mod Num96) + 1;
            if (Num78>Idx3) and (Num78<=(Idx4 + Idx3)) and (Num79>Idx5) and (Num79<=(Idx6 + Idx5)) and (
ApFaxClearBuffer3(Total60)<>0) then begin
              SetApFax6(Num77);
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Read the next block. }
function ApFaxReadBlock2(Arg: pointer): longint;
var
  Buf298: array[1..4] of byte;
  Total58: longint absolute Buf298;
  Buf299: array[1..2] of byte;
  Val85: byte absolute Buf299;
  Idx16: integer absolute Buf299;
  Num77: word absolute Buf299;
  Buf303: array[1..8] of byte;
  Buf323: array[0..1] of byte absolute Buf303;
  Val86: byte absolute Buf303;
  Temp33: string absolute Buf303;
  Val87: byte;
  Val88: byte absolute Val87;
begin
  with PFields32(Arg)^ do begin
    with PFields33(Addr2)^ do begin
      Num77 := 1;
      repeat
        blockread(Temp8, Val88, 1);
        Buf323[Num77] := Val88;
        inc(Num77);
      until (Val88<48) or (Val88>57);
      Num77 := Num77 - 2;
      Val86 := Val85;
      val(Temp33, Total58, Idx16);
      ApFaxReadBlock2 := Total58;
    end;
  end;
end;
{ Read the next block. }
function ApFaxReadBlock3(Arg: pointer): byte;
var
  Buf314: array[1..3] of byte;
  Num89: word absolute Buf314;
  Buf315: array[1..2] of byte;
  Num90: word absolute Buf315;
  Buf324: array[1..2] of byte;
  Val89: byte;
  Val90: byte absolute Val89;
  Buf299: byte;
  Val85: byte absolute Buf299;
  Temp34: string absolute Buf299;
begin
  with PFields34(Arg)^ do begin
    with PFields35(Addr2)^ do begin
      ApFaxReadBlock3 := 0;
      blockread(Temp8, Val90, 3, Num90);
      Val85 := 3;
      if Temp34<>#27')s' then begin
        exit;
      end;
      Num89 := ApFaxReadBlock2(Arg);
      blockread(Temp8, Val26, 14, Num90);
      if (Num90<>14) or (ioresult<>0) then begin
      end else begin
        seek(Temp8, (Num89 - 14) + filepos(Temp8));
        if ioresult<>0 then begin
          exit;
        end;
        ApFaxReadBlock3 := 1;
      end;
    end;
  end;
end;
{ Read the next block. }
function ApFaxReadBlock4(Arg: pointer): byte;
var
  Buf324: byte;
  Buf325: array[1..2] of byte;
  Val91: byte;
  Val92: byte absolute Val91;
  Buf315: byte;
  Val93: byte absolute Buf315;
  Temp35: string absolute Buf315;
  Buf298: array[1..2] of byte;
  Num96: word absolute Buf298;
  Arg8: array[1..8] of byte;
begin
  blockread(PField4(PLongAt0(longint(Arg))^)^.v, Val92, 3, Num96);
  Val93 := 3;
  if Temp35=#27'*c' then begin
    ApFaxReadBlock4 := word(ApFaxReadBlock2(Arg));
  end else begin
    ApFaxReadBlock4 := 0;
  end;
end;
{ Read the next block. }
function ApFaxReadBlock5(Arg: pointer): byte;
var
  Buf314: array[1..3] of byte;
  Num89: word absolute Buf314;
  Buf315: array[1..2] of byte;
  Num90: word absolute Buf315;
  Buf324: array[1..2] of byte;
  Val89: byte;
  Val90: byte absolute Val89;
  Buf299: byte;
  Val85: byte absolute Buf299;
  Temp34: string absolute Buf299;
begin
  with PFields36(Arg)^ do begin
    with PFields37(Addr2)^ do begin
      blockread(Temp8, Val90, 3, Num90);
      Val85 := 3;
      if Temp34=#27'(s' then begin
        Num89 := ApFaxReadBlock2(Arg);
        blockread(Temp8, Val27, 16, Num90);
        Num23 := Num89 - 16;
        ApFaxReadBlock5 := byte((Num90=16) and (ioresult=0));
      end else begin
        ApFaxReadBlock5 := 0;
      end;
    end;
  end;
end;
{ Call the fax scan line. }
function RunApFax6(Arg: pointer; Arg2: TStr79; Arg3: byte): byte;
var
  Buf326: array[1..2] of byte;
  Num97: word absolute Buf326;
  Buf327: array[1..2] of byte;
  Num98: word absolute Buf327;
  Buf328: array[1..2] of byte;
  Num99: word absolute Buf328;
  Buf329: array[1..6] of byte;
  Temp36: real absolute Buf329;
  { Read the next block. }
  procedure ApFaxReadBlock6;
  begin
    with PFields38(Arg)^ do begin
      with PFields39(Addr2)^ do begin
        close(Temp8);
        if ioresult<>0 then begin
        end;
        ReleaseMem(Val28, 1024);
        ReleaseMem(Val29, 2048);
      end;
    end;
  end;
begin
  with PFields40(Arg)^ do begin
    with PFields41(Addr5)^ do begin
      RunApFax6 := 0;
      Val30 := Arg3;
      assign(Temp9, Arg2);
      reset(Temp9, 1);
      Num97 := ioresult;
      if Num97<>0 then begin
        SetPortStatus(Num97);
      end else begin
        Total20 := 0;
        Total21 := 0;
        if (TryGetMem(Val31, 1024)=0) or (TryGetMem(Val32, 2048)=0) then begin
          ApFaxReadBlock6;
          SetPortStatus(8);
        end else begin
          SetPortStatus(9971);
          if ApFaxReadBlock3(Arg)=0 then begin
            ApFaxReadBlock6;
          end else begin
            with PFields42(@Val33)^ do begin
              Num26 := swap(Num26);
              Num27 := swap(Num27);
              Num28 := swap(Num28);
              if (Val39<>0) or (Val40<>0) or ((((Idx + 7) shr 3) * Idx8)>2048) then begin
                ApFaxReadBlock6;
              end else begin
                fillchar(Addr8^, FaxNum6, 0);
                with PFields43(@Val33)^ do begin
                  Num24 := (Num29 + 7) shr 3;
                  Temp36 := Idx9/20.0;
                  for Num99 := 1 to 20 do begin
                    Buf254[Num99] := round(Num99*Temp36);
                  end;
                  if Arg3<>0 then begin
                    Temp36 := Idx10/32.0;
                  end else begin
                    Temp36 := Idx10/16.0;
                  end;
                  for Num99 := 1 to FaxFlagsBuffer[shortint(Arg3)] do begin
                    Buf256[Num99] := (round((Num99 - 1)*Temp36)) * 3;
                  end;
                end;
                  repeat
                    Val34 := ApFaxReadBlock4(Arg);
                    if Val34<>0 then begin
                      if ApFaxReadBlock5(Arg)=0 then begin
                        ApFaxReadBlock6;
                        exit;
                      end;
                      with PFields44(@Val23)^ do begin
                        if Val35=0 then begin
                          Num30 := swap(Num30);
                          Num31 := swap(Num31);
                          Num32 := swap(Num32);
                          Num33 := swap(Num33);
                        end;
                        if Val41>1 then begin
                          ApFaxReadBlock6;
                          exit;
                        end;
                        if Num25>1024 then begin
                          Num25 := 1024;
                        end;
                        blockread(Temp9, Addr9^, Num25, Num98);         { Read the next block. }
                        Num97 := ioresult;
                        if Num98<>Num25 then begin
                          Num97 := 100;
                        end;
                        if Num97<>0 then begin
                          ApFaxReadBlock6;
                          SetPortStatus(Num97);
                          exit;
                        end;
                        SetPortStatus(9972);
                        if GetApFax5(Arg, 0, 0)<>0 then begin
                          ApFaxReadBlock6;
                          SetPortStatus(2926);
                          exit;
                        end;
                        RunApFax5(Arg, Val34);
                        RunApFax4(Arg, Val34);
                      end;
                    end;
                  until (byte(eof(Temp9)))<>0;
                  ApFaxReadBlock6;
                  SetPortStatus(0);
                  RunApFax6 := 1;
                  Val36 := 1;
                  Total22 := FaxTotal2;
                  if Arg3<>0 then begin
                    Val37 := 32;
                    Val38 := 96;
                  end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Set the fax scan line. }
procedure SetApFax7(Arg: pointer; Arg2: word);
var
  Arg8: array[1..4] of byte;
begin
  with PFields45(PPointerAt0(longint(Arg))^)^ do begin
    Num11 := Arg2;
  end;
end;
{ Set the fax scan line. }
procedure SetApFax8(Arg: pointer; Arg2: byte);
var
  Arg8: array[1..4] of byte;
begin
  with PFields46(PPointerAt0(longint(Arg))^)^ do begin
    Val12 := Arg2;
  end;
end;
{ Copy the data to the destination. }
procedure ApFaxCopyData2(Arg: pointer);
begin
  with PFields47(Arg)^ do begin
    with PFields48(Addr2)^ do begin
      fillchar(Val42, 64, 0);
      move(FaxSignature, Val42, 6);
      Total23 := 64;
      fillchar(Val43, 16, 0);
    end;
  end;
end;
{ Write the buffered data. }
function ApFaxWriteBlock(Arg: pointer; Arg2: TStr79): word;
var
  Buf326: array[1..2] of byte;
  Num97: word absolute Buf326;
  Buf327: array[1..2] of byte;
  Num98: word absolute Buf327;
begin
  with PFields49(Arg)^ do begin
    with PFields50(Addr2)^ do begin
      if Val44=0 then begin
        Arg2 := UpperText(Arg2);
        Temp10 := GetStrCase(StrCaseCopyText5(Arg2))+RunApFax3(StrCaseCopyText3(Arg2), FaxRArea);
      end else begin
        Arg2 := StrCaseCopyText3(Arg2);
        Temp10 := GetStrCase(Temp11)+RunApFax3(UpperText(Arg2), FaxRArea);
      end;
      assign(Temp12, Temp13);
      rewrite(Temp12, 1);
      Num97 := ioresult;
      if Num97=0 then begin
        blockwrite(Temp12, Val42, 64, Num98);
        Num97 := ioresult;
        if (Num97=0) and (Num98<>64) then begin
          Num97 := 160;
        end;
      end;
      ApFaxWriteBlock := Num97;
    end;
  end;
end;
{ Write the buffered data. }
function ApFaxWriteBlock2(Arg: pointer): word;
var
  Buf314: array[1..2] of byte;
  Num89: word absolute Buf314;
  Buf298: array[1..4] of byte;
  Total58: longint absolute Buf298;
  Buf299: array[1..2] of byte;
  Num77: word absolute Buf299; label Branch;
begin
  with PFields51(Arg)^ do begin
    with PFields52(Addr2)^ do begin
      with PFields53(@Val42)^ do begin
        Temp15 := Temp14;
        Total24 := ApFaxReadDate;
        Total58 := filepos(Temp12);
        Num89 := ioresult;
        if Num89=0 then begin
          seek(Temp12, 0);
          Num89 := ioresult;
          if Num89<>0 then begin
            goto Branch;
          end;
          blockwrite(Temp12, Val42, 64, Num77);
          Num89 := ioresult;
          if (Num89=0) and (Num77<>64) then begin
            Num89 := 160;
          end;
          if Num89<>0 then begin
            goto Branch;
          end;
          seek(Temp12, Total58);
          Num89 := ioresult;
        end;
        Branch: ;
        ApFaxWriteBlock2 := Num89;
      end;
    end;
  end;
end;
{ Read the next block. }
function ApFaxReadBlock7(Arg: pointer; Arg2: word): word;
var
  Buf314: array[1..2] of byte;
  Num89: word absolute Buf314;
  Buf315: array[1..2] of byte;
  Idx17: integer absolute Buf315;
  Buf299: array[1..4] of byte;
  Total61: longint absolute Buf299;
  Buf330: array[1..16] of byte;
  Val94: byte absolute Buf330;
  Total62: longint absolute Buf330;
begin
  with PFields54(Arg)^ do begin
    with PFields55(Addr2)^ do begin
      if (Arg2<1) or (Arg2>Num34) then begin
        ApFaxReadBlock7 := 65535;
      end else begin
        Total61 := Total23;
        seek(Temp12, Total61);
        Num89 := ioresult;
        if (Num89<>0) or (Arg2=1) then begin
        end else begin
          for Idx17 := 1 to integer(Arg2) - 1 do begin
            blockread(Temp12, Val94, 16);
            Num89 := ioresult;
            if Num89<>0 then begin
              break;
            end;
            inc(Total61, Total62 + 16);
            seek(Temp12, Total61);
            Num89 := ioresult;
            if Num89<>0 then begin
              break;
            end;
          end;
        end;
        ApFaxReadBlock7 := Num89;
      end;
    end;
  end;
end;
{ Write the buffered data. }
function ApFaxWriteBlock3(Arg: pointer; Arg2: word; var Arg3): word;
var
  Buf314: array[1..2] of byte;
  Num89: word absolute Buf314;
  Buf315: array[1..2] of byte;
  Num90: word absolute Buf315;
  Buf299: array[1..4] of byte;
  Total61: longint absolute Buf299; label Branch2;
begin
  with PFields56(Arg)^ do begin
    with PFields57(Addr2)^ do begin
      Total61 := filepos(Temp12);
      Num89 := ioresult;
      if Num89<>0 then begin
        goto Branch2;
      end;
      Num89 := ApFaxReadBlock7(Arg, Arg2);
      if Num89<>0 then begin
        goto Branch2;
      end;
      blockwrite(Temp12, Arg3, 16, Num90);
      Num89 := ioresult;
      if (Num89=0) and (Num90<>16) then begin
        Num89 := 160;
      end;
      if Num89<>0 then begin
        goto Branch2;
      end;
      seek(Temp12, Total61);
      Num89 := ioresult;
      Branch2: ;
      ApFaxWriteBlock3 := Num89;
    end;
  end;
end;
{ Set the fax scan line. }
procedure SetApFax9(Arg: pointer; Arg2: word; Arg3: word);
var
  Buf314: array[1..4] of byte;
  Total63: longint absolute Buf314;
  Arg8: array[1..4] of byte;
begin
  with PFields58(PPointerAt0(longint(Arg))^)^ do begin
    Total63 := PLongAt0(longint(Arg))^;
    asm
      les di,Total63
      mov ax,Arg2
      xor dx,dx
      mov cx,word ptr es:[di+$A]
      mov si,cx
      jcxz @StepB
    @ShiftLeftA: shl ax,1
      rcl dx,1
      loop @ShiftLeftA
    @StepB: mov bx,word ptr es:[di+8]
      add si,Arg3
      mov cx,si
      shr cx,1
      shr cx,1
      shr cx,1
      add word ptr es:[di+8],cx
      and si,7
      mov word ptr es:[di+$A],si
      les di,dword ptr es:[di+$1E]
      add di,bx
      or word ptr es:[di],ax
      or byte ptr es:[di+2],dl
    end;
  end;
end;
{ Call the fax scan line. }
procedure RunApFax7(Arg: longint; Arg2: word; Arg3: byte);
begin
  asm
    mov al,Arg3
    mov bx,Arg2
    cmp bx,$40
    jb @TestBitsB
    or al,al
    je @ShiftRightA
    shr bx,1
    shr bx,1
    shr bx,1
    shr bx,1
    shr bx,1
    shr bx,1
    dec bx
    mov si,$4DE
    call @ShiftLeftE
    mov bx,Arg2
    and bx,$3F
    mov si,$3DE
    jmp @InvokeD
  @ShiftRightA: shr bx,1
    shr bx,1
    shr bx,1
    shr bx,1
    shr bx,1
    shr bx,1
    dec bx
    mov si,$64A
    call @ShiftLeftE
    mov bx,Arg2
    and bx,$3F
    mov si,$54A
    jmp @InvokeD
  @TestBitsB: or al,al
    je @StepC
    mov si,$3DE
    jmp @InvokeD
  @StepC: mov si,$54A
  @InvokeD: call @ShiftLeftE
    jmp @DoneF
  @ShiftLeftE: shl bx,1
    shl bx,1
    les di,Arg
    push es
    push di
    push word ptr [bx+si]
    push word ptr [bx+si+2]
    call SetApFax9
    retn
  @DoneF:
  end;
end;
{ Install the service routine. }
procedure ApFaxClearBuffer4(Arg: pointer; var Arg2);
var
  Buf294: array[1..2] of byte;
  Num71: word absolute Buf294;
  Buf314: array[1..2] of byte;
  Num89: word absolute Buf314;
  Buf315: array[1..2] of byte;
  Num90: word absolute Buf315;
  Buf298: array[1..2] of byte;
  Total58: longint absolute Buf298;
  Addr21: pointer absolute Buf298;
  Num96: word absolute Buf298;
  Val89: byte;
  Val90: byte absolute Val89;
  Buf299: byte;
  Val85: byte absolute Buf299;
  Num77: word absolute Buf299;
  Val95: byte;
  Val96: byte absolute Val95;
  Buf300: byte;
  Val97: byte absolute Buf300;
  Buf301: array[1..2] of byte;
  Num79: word absolute Buf301;
  Buf302: array[1..2] of byte;
  Num80: word absolute Buf302;
  Buf303: array[1..2] of byte;
  Num81: word absolute Buf303;
begin
  with PFields59(Arg)^ do begin
    with PFields60(Addr2)^ do begin
      fillchar(Addr10^, Num35 + 1, 0);
      Num35 := 0;
      Num36 := 0;
      SetApFax9(Arg, FaxFlag3Word, FaxNum9);
      Val97 := Val46;
      Addr21 := @Arg2;
      Num89 := Num37;
      asm
        les di,Total58
        xor al,al
        mov cx,Num89
        shr cx,1
        shr cx,1
        shr cx,1
        cld
        repe scasb
        mov Val85,1
        je @DoneA
        mov Val85,0
      @DoneA:
      end;
      if Val85<>0 then begin
        RunApFax7(longint(Arg), Num89, 1);
      end else begin
        Num80 := 1728;
        Num81 := Num38;
        if Num81<>0 then begin
          RunApFax7(longint(Arg), Num38, 1);
          RunApFax7(longint(Arg), 0, 0);
          dec(Num80, Num81);
        end;
        Num79 := 0;
        Val90 := POctetAt03(Total58)^;
        Val96 := byte((Val90 and 128)=0);
        if Val96<>0 then begin
          Val85 := 1;
        end else begin
          RunApFax7(longint(Arg), 0, 1);
          Val85 := 0;
        end;
        Num71 := 1;
        asm
          mov dl,Val90
          mov dh,$40
          mov bh,Val96
          mov cx,Num89
          sub cx,Num81
        @StepA: mov bl,1
          test dl,dh
          je @StepB
          dec bl
        @StepB: mov al,dh
          shr al,1
          jne @StepC
          inc Num96
          les di,Total58
          mov dl,byte ptr es:[di]
          mov al,$80
        @StepC: mov dh,al
          cmp bh,bl
          jne @SaveD
          cmp cx,1
          jne @AdvanceF
          test Val97,1
          je @SaveD
          mov ax,Num80
          sub ax,Num79
          mov Num71,ax
          shr Num71,1
        @SaveD: push bx
          push cx
          push dx
          test Val97,1
          je @StepE
          shl Num71,1
        @StepE: mov ax,Num79
          add ax,Num71
          mov Num79,ax
          les di,Arg
          push es
          push di
          push Num71
          push Num77
          call RunApFax7
          pop dx
          pop cx
          pop bx
          xor Val85,1
          mov Num71,0
          mov bh,bl
        @AdvanceF: inc Num71
          loop @StepA
        end;
      end;
    end;
    Total58 := Total14;
  end;
  asm
    les di,Total58
    mov ax,word ptr es:[di+8]
    add ax,2
    mov word ptr es:[di+8],ax
  end;
end;
{ Call the fax scan line. }
procedure RunApFax8(var Arg; var Arg2);
begin
  asm
    les di,Arg2
    add di,FaxNum10
    mov cx,FaxNum11
    mov dx,FaxNum12
    cld
    push ds
    lds si,Arg
  @NextCharA: lodsb
    xor ah,ah
    ror ax,cl
    or word ptr es:[di],ax
    mov ax,dx
    cmp ax,8
    jb @StepB
    inc di
    sub dx,8
    jne @NextCharA
    jmp @RestoreC
  @StepB: sub dx,ax
    add cx,ax
    mov ax,cx
    shr ax,1
    shr ax,1
    shr ax,1
    add di,ax
    and cx,7
    or dx,dx
    jne @NextCharA
  @RestoreC: pop ds
    mov si,word ptr Arg2
    sub di,si
    mov FaxNum10,di
    mov FaxNum11,cx
  end;
end;
{ Call the fax scan line. }
procedure RunApFax9(Arg: pointer; Arg2: string; Arg3: byte; var Arg4; var Arg5; Arg6: byte);
var
  Buf297: array[1..2] of byte;
  Val98: byte absolute Buf297;
  Idx18: integer absolute Buf297;
  Buf331: array[1..2] of byte;
  Idx19: integer absolute Buf331;
  Buf295: array[1..4] of byte;
  Num72: word absolute Buf295;
  Buf332: array[1..2] of byte;
  Idx20: integer absolute Buf332;
  Buf333: array[1..2] of byte;
  Num100: word absolute Buf333;
  Buf334: array[1..2] of byte;
  Num101: word absolute Buf334;
  Buf335: array[1..2] of byte;
  Num102: word absolute Buf335;
  { Copy the data to the destination. }
  procedure ApFaxCopyData3;
  var
    Buf336: array[1..256] of byte;
    Buf337: array[0..1] of byte absolute Buf336;
    Val99: byte absolute Buf336;
    Temp37: string absolute Buf336;
    Buf338: array[1..2] of byte;
    Num103: word absolute Buf338;
  begin
    fillchar(Val99, 256, 32);
    Val99 := 1;
    for Num103 := 1 to TOctetView5(Arg2).v do begin
      if (TOctetView4(Arg2).v[Num103])=9 then begin
        repeat
          inc(Val99);
        until (Val99 mod FaxNum4)=1;
      end else begin
        Buf337[Val99] := TOctetView4(Arg2).v[Num103];
        inc(Val99);
      end;
    end;
    dec(Val99);
    Arg2 := Temp37;
  end;
begin
  with PFields62(Arg)^ do begin
    with PFields63(Addr2)^ do begin
      word(Arg5) := 0;
      if Val15=0 then begin
        exit;
      end;
      with PFields64(@Val14)^ do begin
        Num101 := Val17;
        Num100 := Val18;
        Num102 := Val16;
        FaxNum12 := Val49;
      end;
      TOctetView5(Arg2).v := TOctetView5(Arg2).v;
      if (TOctetView5(Arg2).v)=0 then begin
        fillchar(Val47, 256, 0);
        ApFaxClearBuffer4(Arg, Val47);
        if Arg6<>0 then begin
          TOctetAt0(Arg4)[word(Arg5)] := Val48;
          TOctetAt0(Arg4)[word(Arg5) + 1] := Num35 shr 8;
          inc(word(Arg5), 2);
        end;
        move(Addr10^, TOctetAt0(Arg4)[word(Arg5)], Num35);
        inc(word(Arg5), Num35);
      end else begin
        ApFaxCopyData3;
        Idx20 := Num38 div FaxNum12;
        Idx18 := (Num37 div FaxNum12) - Idx20;
        if (TOctetView5(Arg2).v)>Idx18 then begin
          TOctetView5(Arg2).v := Val98;
        end;
        Num72 := (word(Arg3) - 1) * Num100;
        fillchar(Val47, 256, 0);
        FaxNum10 := 0;
        FaxNum11 := 0;
        for Idx19 := 1 to TOctetView5(Arg2).v do begin
          RunApFax8(POctetAt02(Total17)^[((TOctetView4(Arg2).v[Idx19]) * Num102) + Num72], Val47);
        end;
        ApFaxClearBuffer4(Arg, Val47);
        if Arg6<>0 then begin
          TOctetAt0(Arg4)[word(Arg5)] := Val48;
          TOctetAt0(Arg4)[word(Arg5) + 1] := Num35 shr 8;
          inc(word(Arg5), 2);
        end;
        if (word(Arg5) + Num35)<=2048 then begin
          move(Addr10^, TOctetAt0(Arg4)[word(Arg5)], Num35);
          inc(word(Arg5), Num35);
        end;
      end;
    end;
  end;
end;
{ Copy the data to the destination. }
procedure ApFaxCopyData4(Arg: pointer; var Arg2; var Arg3);
var
  Buf294: array[1..2] of byte;
  Num71: word absolute Buf294;
begin
  with PFields65(Arg)^ do begin
    with PFields66(Addr2)^ do begin
      ApFaxClearBuffer(Addr2);
      for Num71 := 1 to 6 do begin
        SetApFax9(Arg, FaxNum7, FaxNum8);
      end;
      move(Addr10^, Arg2, Num35);
      word(Arg3) := Num35;
    end;
  end;
end;
{ Write the buffered data. }
function ApFaxWriteBlock4(Arg: pointer; var Arg2; Arg3: word; Arg4: byte): byte;
var
  Buf314: array[1..3] of byte;
  Num89: word absolute Buf314;
begin
  with PFields67(Arg)^ do begin
    with PFields68(Addr2)^ do begin
      blockwrite(Temp12, Arg2, Arg3, Num89);
      ApFaxWriteBlock4 := byte((ioresult=0) and (Num89=Arg3));
      if Arg4<>0 then begin
        inc(Total25, Arg3);
      end;
    end;
  end;
end;
{ Return the fax scan line. }
function GetApFax7(Arg: pointer; var Arg2; Arg3: word): byte;
var
  Arg8: array[1..4] of byte;
begin
  with PFields69(PPointerAt0(longint(Arg))^)^ do begin
    GetApFax7 := byte((ApFaxWriteBlock4(Arg, Arg3, 2, 1)<>0) and (ApFaxWriteBlock4(Arg, Arg2, Arg3, 1)<>0));
  end;
end;
{ Copy the data to the destination. }
function ApFaxCopyData5(Arg: pointer; Arg2: word): byte;
var
  Buf314: array[1..3] of byte;
  Num89: word absolute Buf314;
  Buf315: array[1..2] of byte;
  Val93: byte absolute Buf315;
  Num90: word absolute Buf315;
begin
  with PFields70(Arg)^ do begin
    with PFields71(Addr2)^ do begin
      ApFaxClearBuffer(Addr2);
      Num90 := 4;
      for Num89 := 1 to Arg2 do begin
        move(Val93, POctetAt02(Total26)^[Num35], 2);
        inc(Num35, 2);
        SetApFax9(Arg, FaxNum7, FaxNum8);
        RunApFax7(longint(Arg), Num37, 1);
        inc(Num35);
        Num36 := 0;
      end;
      ApFaxCopyData5 := ApFaxWriteBlock4(Arg, Addr10^, Arg2 * 6, 1);
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApFaxSetStatus3(var Arg);
begin
  if TryGetMem(Arg, 264)=0 then begin
    SetPortStatus(8);
  end else begin
    with PFields72(pointer(Arg))^ do begin
      Total27 := 0;
      ApFaxSetStatus(Val13);
      if Total14=0 then begin
        SetPortStatus(8);
        FreeApFax3(Arg);
      end else begin
        if TryGetMem(Val50, 8192)=0 then begin
          SetPortStatus(8);
          FreeApFax3(Arg);
        end else begin
          SetPortStatus(0);
        end;
      end;
    end;
  end;
end;
{ Free ap fax. }
procedure FreeApFax3(var Arg);
begin
  with PFields73(pointer(Arg))^ do begin
    FreeApFax(Val13);
    ReleaseMem(Val50, 8192);
  end;
  ReleaseMem(Arg, 264);
end;
{ Check the file operation. }
function ApFaxAssignFile(Arg: pointer): word;
begin
  with PFields74(Arg)^ do begin
    with PFields75(Addr2)^ do begin
      assign(Temp16, Temp17);
    end;
    settextbuf(Temp16, Addr11^, 8192);
    reset(Temp16);
  end;
  ApFaxAssignFile := ioresult;
end;
{ Check the result of the port operation. }
procedure ApFaxRemoveFile(Arg: pointer; Arg2: TStr79);
var
  Buf339: array[1..2] of byte;
  Idx21: integer absolute Buf339;
  Buf326: array[1..2] of byte;
  Val100: byte absolute Buf326;
  Idx22: integer absolute Buf326;
  Val101: byte;
  Val102: byte absolute Val101;
  Buf328: array[1..3] of byte;
  Val103: byte absolute Buf328;
  Num99: word absolute Buf328;
  Buf324: array[1..254] of byte;
  Val104: byte;
  Val105: byte absolute Val104;
  Val106: byte;
  Val107: byte absolute Val106;
  Temp38: string absolute Val106; label Branch3;
begin
  with PFields76(Arg)^ do begin
    with PFields77(Addr2)^ do begin
      ApFaxCopyData2(Arg);
      Num16 := 0;
      Temp18 := UpperText(Arg2);
      if (Val15=0) and (ApFaxReadBlock(Arg, 48, Val51)=0) then begin
        SetPortStatus(9803);
      end else begin
        SetPortStatus(0);
        if GetApFax5(Arg, 1, 0)<>0 then begin
          SetPortStatus(2926);
        end else begin
          SetPortStatus(ApFaxAssignFile(Arg));
          if PortStatus<>0 then begin
            if GetApFax5(Arg, 0, 1)<>0 then begin
            end;
          end else begin
            SetPortStatus(ApFaxWriteBlock(Arg, Arg2));
            if PortStatus=0 then begin
              while true do begin
                inc(Num16);
                Total15 := 1;
                fillchar(Val43, 16, 0);
                with PFields78(@Val43)^ do begin
                  Num42 := 4;
                  if Val51<>0 then begin
                    Num42 := Num42 or 1;
                  end;
                end;
                if ApFaxWriteBlock4(Arg, Val43, 16, 0)=0 then begin
                  SetPortStatus(160);
                  break;
                end;
                Val102 := 0;
                Idx21 := 0;
                if (Num40<>0) and (ApFaxCopyData5(Arg, Num40)=0) then begin
                  SetPortStatus(160);
                  break;
                end;
                while ((byte(eof(Temp16)))=0) and (Val102=0) do begin
                  readln(Temp16, Temp38);
                  if ioresult<>0 then begin
                    SetPortStatus(161);
                    goto Branch3;
                  end;
                  if (Val107<>0) and (Val105=12) then begin
                    Val102 := 1;
                  end else begin
                    for Idx22 := 1 to Val52 do begin
                      RunApFax9(Arg, Temp38, Val100, Addr12^, Val103, 1);
                      if ApFaxWriteBlock4(Arg, Addr12^, Num99, 1)=0 then begin
                        SetPortStatus(160);
                        goto Branch3;
                      end;
                    end;
                    inc(Total15, 1);
                    inc(Idx21);
                    if (Idx11>0) and (Idx21>=Idx11) then begin
                      Val102 := 1;
                    end;
                    if GetApFax5(Arg, 0, 0)<>0 then begin
                      SetPortStatus(2926);
                      goto Branch3;
                    end;
                  end;
                end;
                if ((byte(eof(Temp16)))<>0) and (Idx11>0) and (Idx21<Idx11) and ((ApFaxCopyData5(Arg, (Num41 - word(
Idx21)) + 1))=0) then begin
                  SetPortStatus(160);
                  break;
                end;
                ApFaxCopyData4(Arg, Addr12^, Val103);
                if GetApFax7(Arg, Addr12^, Num99)=0 then begin
                  SetPortStatus(160);
                  break;
                end;
                if GetApFax5(Arg, 0, 0)<>0 then begin
                  SetPortStatus(2926);
                  break;
                end;
                inc(Num34);
                if ApFaxWriteBlock3(Arg, Num34, Val43)<>0 then begin
                  SetPortStatus(160);
                  break;
                end;
                if (byte(eof(Temp16)))<>0 then begin
                  if ApFaxWriteBlock2(Arg)<>0 then begin
                    SetPortStatus(160);
                    break;
                  end;
                  close(Temp12);
                  if ioresult=0 then begin
                  end;
                  close(Temp16);
                  if ioresult=0 then begin
                  end;
                  SetPortStatus(0);
                  if GetApFax5(Arg, 0, 1)<>0 then begin
                  end;
                  exit;
                end;
              end;
            end;
            Branch3: ;
            erase(Temp12);
            if ioresult=0 then begin
            end;
            close(Temp16);
            if ioresult=0 then begin
            end;
            if GetApFax5(Arg, 0, 1)<>0 then begin
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApFaxSetStatus4(var Arg);
begin
  longint(Arg) := 0;
  if TryGetMem(Arg, 270)=0 then begin
    SetPortStatus(8);
  end else begin
    with PFields79(pointer(Arg))^ do begin
      Total28 := 0;
      if TryGetMem(Val53, 8192)=0 then begin
        FreeApFax4(Arg);
      end else begin
        fillchar(Val54, 128, 0);
        SetPortStatus(0);
      end;
    end;
  end;
end;
{ Free ap fax. }
procedure FreeApFax4(var Arg);
var
  Arg8: array[1..4] of byte;
begin
  ReleaseMem(POctetAt6(longint(Arg))^.v, 8192);
  ReleaseMem(Arg, 270);
end;
{ Return the fax scan line. }
function GetApFax8(Arg: pointer): byte;
begin
  with PFields80(Arg)^ do begin
    with PFields81(Addr2)^ do begin
      with PFields82(Addr11)^ do begin
        GetApFax8 := 0;
        with PFields83(@Val55)^ do begin
          if (Val34<>10) or (Val56<>1) then begin
          end else begin
            if Val57<>1 then begin
              exit;
            end;
            if (Num43 - Num44)>Num37 then begin
              exit;
            end;
            GetApFax8 := 1;
          end;
        end;
      end;
    end;
  end;
end;
{ Read the next block. }
procedure ApFaxReadBlock8(Arg: pointer; var Arg2);
var
  Buf294: array[1..2] of byte;
  Idx13: integer absolute Buf294;
  Val108: byte;
  Val109: byte absolute Val108;
  Buf314: byte;
  Val110: byte absolute Buf314;
  Val91: byte;
  Val92: byte absolute Val91;
  Buf315: byte;
  Val93: byte absolute Buf315;
begin
  with PFields84(Arg)^ do begin
    with PFields85(Addr2)^ do begin
      with PFields86(Addr11)^ do begin
        SetPortStatus(0);
        Val92 := 0;
        Idx13 := 0;
        while (Total29>0) and (Idx13<Num45) do begin
          if Num46>=Num47 then begin
            blockread(Temp19, Addr13^, 8192, Num47);
            SetPortStatus(ioresult);
            if PortStatus<>0 then begin
              exit;
            end;
            if Num47>Total29 then begin
              Num47 := Num48;
            end;
            Num46 := 0;
          end;
          Val109 := POctetAt02(Total24)^[Num46];
          inc(Num46);
          if Val92<>0 then begin
            Val109 := not Val109;
            if (Val110 + Idx13)<2048 then begin
              if Val59<=3 then begin
                Val93 := byte((Val110 + Idx13)<=Num42);
              end else begin
                Val93 := 1;
              end;
              if Val93<>0 then begin
                fillchar(TOctetAt0(Arg2)[Idx13], Val110, Val109);
              end;
            end;
            inc(Idx13, Val110);
            Val92 := 0;
          end else begin
            if (Val109 and 192)=192 then begin
              Val110 := Val109 and 63;
              Val92 := 1;
            end else begin
              if Idx13<2048 then begin
                TOctetAt0(Arg2)[Idx13] := not Val109;
              end;
              inc(Idx13);
            end;
          end;
          dec(Total29, 1);
        end;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApFaxSetStatus5(Arg: pointer);
var
  Buf294: array[1..2] of byte;
  Idx13: integer absolute Buf294;
  Buf314: array[1..2] of byte;
  Num89: word absolute Buf314;
  Buf315: array[1..2] of byte;
  Num90: word absolute Buf315;
  Buf298: array[1..2] of byte;
  Num96: word absolute Buf298;
begin
  with PFields87(Arg)^ do begin
    with PFields88(Addr2)^ do begin
      with PFields89(Addr11)^ do begin
        if GetApFax8(Arg)=0 then begin
          SetPortStatus(9973);
        end else begin
          with PFields90(@Val55)^ do begin
            Num89 := (Num43 - Num44) + 1;
          end;
          if FlagIsSet(Num49, 1)<>0 then begin
            Val46 := byte((Val51=0) and ((Num89 shl 1)<=(Num37 - Num38)));
          end;
          Num90 := 0;
          if (FlagIsSet(Num49, 2)<>0) and ((Num37 - Num89)>=16) then begin
            if Val46<>0 then begin
              Num90 := (Num37 - (Num89 shl 1)) div 32;
            end else begin
              Num90 := (Num37 - Num89) div 16;
            end;
          end;
          fillchar(Val43, 16, 0);
          with PFields91(@Val43)^ do begin
            Num50 := 4;
            if Val51<>0 then begin
              Num50 := Num50 or 1;
            end;
          end;
          if ApFaxWriteBlock4(Arg, Val43, 16, 0)=0 then begin
            SetPortStatus(160);
          end else begin
            if (Num40<>0) and (ApFaxCopyData5(Arg, Num40)=0) then begin
              SetPortStatus(160);
            end else begin
              Idx13 := 0;
              Total31 := -65535;
              while (Total29>0) and (PortStatus=0) and (Num47<>0) do begin
                fillchar(Addr12^, 2048, 0);
                ApFaxReadBlock8(Arg, Addr12^);
                if Num47<>0 then begin
                  Num96 := Num89 div 8;
                  if (Num90<>0) and ((Num90 + Num96)<2048) then begin
                    move(Addr12^, POctetAt02(Total30)^[Num90], Num89 div 8);
                    fillchar(Addr12^, Num90, 0);
                  end;
                  ApFaxClearBuffer4(Arg, Addr12^);
                  if GetApFax7(Arg, Addr10^, Num35)=0 then begin
                    SetPortStatus(160);
                    exit;
                  end;
                  inc(Idx13);
                  if Idx13>=FaxNum then begin
                    inc(Total15, 1);
                    Idx13 := 0;
                    if GetApFax5(Arg, 0, 0)<>0 then begin
                      SetPortStatus(2926);
                      exit;
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Read the next block. }
function ApFaxReadBlock9(Arg: pointer): word;
var
  Buf314: array[1..2] of byte;
  Num89: word absolute Buf314;
begin
  with PFields92(Arg)^ do begin
    with PFields93(Addr2)^ do begin
      with PFields94(Addr11)^ do begin
        assign(Temp19, Temp17);
        reset(Temp19, 1);
        Num89 := ioresult;
        if Num89=0 then begin
          blockread(Temp19, Val55, 128);
          Num89 := ioresult;
        end;
        if Num89=0 then begin
          Total29 := filesize(Temp19) - 128;
        end;
        with PFields95(@Val55)^ do begin
          Num42 := ((Num51 - Num52) + 1) div 8;
        end;
      end;
    end;
  end;
  ApFaxReadBlock9 := Num89;
end;
{ Check the result of the port operation. }
procedure ApFaxSetStatus6(var Arg);
begin
  if TryGetMem(Arg, 8)=0 then begin
    SetPortStatus(8);
  end else begin
    with PFields96(pointer(Arg))^ do begin
      Total27 := 0;
      Total14 := 0;
      ApFaxSetStatus4(Val50);
      if PortStatus<>0 then begin
        FreeApFax5(Arg);
      end else begin
        ApFaxSetStatus(Val13);
        if Total14=0 then begin
          FreeApFax5(Arg);
          SetPortStatus(8);
        end else begin
          SetPortStatus(0);
        end;
      end;
    end;
  end;
end;
{ Free ap fax. }
procedure FreeApFax5(var Arg);
begin
  with PFields97(pointer(Arg))^ do begin
    FreeApFax4(Val50);
    FreeApFax(Val13);
  end;
  ReleaseMem(Arg, 8);
end;
{ Check the result of the port operation. }
procedure ApFaxRemoveFile2(Arg: pointer; Arg2: TStr79);
var
  Buf339: array[1..2] of byte;
  Val111: byte absolute Buf339;
  Num104: word absolute Buf339;
begin
  with PFields98(Arg)^ do begin
    with PFields99(Addr2)^ do begin
      with PFields100(Addr11)^ do begin
        ApFaxCopyData2(Arg);
        Num16 := 1;
        Temp18 := UpperText(Arg2);
        Temp18 := GetStrCase2(Temp17, 'PCX');
        SetPortStatus(0);
        if GetApFax5(Arg, 1, 0)<>0 then begin
          SetPortStatus(2926);
        end else begin
          SetPortStatus(ApFaxReadBlock9(Arg));
          if PortStatus<>0 then begin
            if GetApFax5(Arg, 0, 1)<>0 then begin
            end;
          end else begin
            SetPortStatus(ApFaxWriteBlock(Arg, Arg2));
            if PortStatus=0 then begin
              ApFaxSetStatus5(Arg);
              if PortStatus=0 then begin
                ApFaxCopyData4(Arg, Addr12^, Val111);
                if GetApFax7(Arg, Addr12^, Num104)=0 then begin
                  SetPortStatus(160);
                end else begin
                  inc(Num34);
                  if ApFaxWriteBlock3(Arg, Num34, Val43)<>0 then begin
                    SetPortStatus(160);
                  end else begin
                    if ApFaxWriteBlock2(Arg)<>0 then begin
                      SetPortStatus(160);
                    end else begin
                      if GetApFax5(Arg, 0, 0)<>0 then begin
                        SetPortStatus(2926);
                      end else begin
                        SetPortStatus(0);
                        close(Temp19);
                        if ioresult=0 then begin
                        end;
                        close(Temp12);
                        if ioresult=0 then begin
                        end;
                        Val46 := 0;
                        exit;
                      end;
                    end;
                  end;
                end;
              end;
            end;
            close(Temp12);
            erase(Temp12);
            if ioresult=0 then begin
            end;
            close(Temp19);
            if ioresult=0 then begin
            end;
            if GetApFax5(Arg, 0, 1)<>0 then begin
            end;
            Val46 := 0;
          end;
        end;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApFaxSetStatus7(var Arg);
begin
  if TryGetMem(Arg, 8206)=0 then begin
    SetPortStatus(8);
  end else begin
    with PFields101(pointer(Arg))^ do begin
      Total27 := 0;
      Total14 := 0;
      ApFaxSetStatus4(Val50);
      if PortStatus<>0 then begin
        FreeApFax6(Arg);
      end else begin
        ApFaxSetStatus(Val13);
        if Total14=0 then begin
          FreeApFax5(Arg);
          SetPortStatus(8);
        end else begin
          SetPortStatus(0);
        end;
      end;
    end;
  end;
end;
{ Free ap fax. }
procedure FreeApFax6(var Arg);
begin
  with PFields102(pointer(Arg))^ do begin
    FreeApFax4(Val50);
    FreeApFax(Val13);
  end;
  ReleaseMem(Arg, 8206);
end;
{ Read the next block. }
function ApFaxReadBlock10(Arg: pointer): word;
var
  Buf314: array[1..2] of byte;
  Num89: word absolute Buf314;
  Buf315: array[1..2] of byte;
  Num90: word absolute Buf315;
  Buf298: array[1..2] of byte;
  Num96: word absolute Buf298;
  Buf299: array[1..2] of byte;
  Num77: word absolute Buf299;
  Buf300: array[1..2] of byte;
  Num78: word absolute Buf300;
  Buf302: array[1..4] of byte;
  Total64: longint absolute Buf302;
  Buf304: array[1..4] of byte;
  Total65: longint absolute Buf304;
begin
  with PFields103(Arg)^ do begin
    with PFields104(Addr2)^ do begin
      with PFields105(Addr11)^ do begin
        assign(Temp19, Temp17);
        reset(Temp19, 1);
        Num89 := ioresult;
        if Num89=0 then begin
          blockread(Temp19, Val61, 4100, Num90);
          Total65 := filesize(Temp19);
          Num89 := ioresult;
          if Num89=0 then begin
            Num53 := 1;
            while Buf286[Num53]<>0 do begin
              inc(Num53);
            end;
            dec(Num53);
            move(Val62, Val63, Num53 * 4);
            if Num53>1 then begin
              repeat
                Total64 := Total32;
                for Num77 := 2 to Num53 do begin
                  Num78 := Num77 - 1;
                  if Buf287[Num78]>Buf287[Num77] then begin
                    Total64 := Buf287[Num78];
                    Buf287[Num78] := Buf287[Num77];
                    Buf287[Num77] := Total64;
                  end;
                end;
              until Total64=Total32;
              for Num96 := 1 to Num53 - 1 do begin
                Buf287[Num96] := (Buf287[Num96 + 1]) - Buf287[Num96];
              end;
              Buf287[Num53] := Total65 - Buf287[Num53];
            end else begin
              Total32 := (filesize(Temp19) - Total33) + 1;
            end;
          end;
        end;
      end;
    end;
  end;
  ApFaxReadBlock10 := Num89;
end;
{ Read the next block. }
procedure ApFaxReadBlock11(Arg: pointer; Arg2: TStr79);
var
  Buf339: array[1..2] of byte;
  Val111: byte absolute Buf339;
  Num104: word absolute Buf339; label Branch4;
begin
  with PFields106(Arg)^ do begin
    with PFields107(Addr2)^ do begin
      with PFields108(Addr11)^ do begin
        ApFaxCopyData2(Arg);
        Temp18 := UpperText(Arg2);
        Temp18 := GetStrCase2(Temp17, 'DCX');
        SetPortStatus(0);
        if GetApFax5(Arg, 1, 0)<>0 then begin
          SetPortStatus(2926);
        end else begin
          SetPortStatus(ApFaxReadBlock10(Arg));
          if PortStatus<>0 then begin
            if GetApFax5(Arg, 0, 1)<>0 then begin
            end;
          end else begin
            if Total34<>987654321 then begin
              SetPortStatus(9973);
            end else begin
              SetPortStatus(ApFaxWriteBlock(Arg, Arg2));
              if PortStatus=0 then begin
                Num16 := 1;
                while Buf286[Num16]<>0 do begin
                  Total15 := 1;
                  if GetApFax5(Arg, 0, 0)<>0 then begin
                    SetPortStatus(2926);
                    goto Branch4;
                  end;
                  seek(Temp19, Buf286[Num16]);
                  blockread(Temp19, Val55, 128);                        { Read the next block. }
                  SetPortStatus(ioresult);
                  if PortStatus<>0 then begin
                    goto Branch4;
                  end;
                  Total29 := Buf287[Num16] - 128;
                  ApFaxSetStatus5(Arg);
                  if PortStatus<>0 then begin
                    goto Branch4;
                  end;
                  ApFaxCopyData4(Arg, Addr12^, Val111);
                  if GetApFax7(Arg, Addr12^, Num104)=0 then begin
                    SetPortStatus(160);
                    goto Branch4;
                  end;
                  inc(Num34);
                  if ApFaxWriteBlock3(Arg, Num34, Val43)<>0 then begin
                    SetPortStatus(160);
                    goto Branch4;
                  end;
                  inc(Num16);
                end;
                dec(Num16);
                SetPortStatus(ApFaxWriteBlock2(Arg));
                if PortStatus<>0 then begin
                  goto Branch4;
                end;
                close(Temp19);
                if ioresult=0 then begin
                end;
                close(Temp12);
                if ioresult=0 then begin
                end;
                SetPortStatus(0);
                Val46 := 0;
                if GetApFax5(Arg, 0, 1)<>0 then begin
                end;
                exit;
              end;
              Branch4: ;
              close(Temp19);
              if ioresult=0 then begin
              end;
              close(Temp12);
              if ioresult=0 then begin
              end;
              erase(Temp12);
              if ioresult=0 then begin
              end;
              Val46 := 0;
              if GetApFax5(Arg, 0, 1)<>0 then begin
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApFaxSetStatus8(var Arg);
begin
  if TryGetMem(Arg, 180)=0 then begin
    SetPortStatus(8);
  end else begin
    with PFields109(pointer(Arg))^ do begin
      Total35 := 0;
      ApFaxSetStatus(Val13);
      if Total14=0 then begin
        FreeApFax7(Arg);
        SetPortStatus(8);
      end else begin
        if TryGetMem(Val64, 8192)=0 then begin
          SetPortStatus(8);
          FreeApFax7(Arg);
        end else begin
          Num13 := 0;
          Num54 := 0;
          Num55 := 0;
          Num14 := 0;
          Num15 := 1;
          Num10 := 0;
          Total36 := 0;
          Total37 := 0;
          Total38 := 0;
          Total39 := 0;
          SetPortStatus(0);
        end;
      end;
    end;
  end;
end;
{ Free ap fax. }
procedure FreeApFax7(var Arg);
begin
  with PFields110(pointer(Arg))^ do begin
    FreeApFax(Val13);
    ReleaseMem(Val64, 8192);
  end;
  ReleaseMem(Arg, 180);
end;
{ Check the file operation. }
function ApFaxAssignFile2(Arg: pointer): word;
var
  Buf314: array[1..2] of byte;
  Num89: word absolute Buf314;
begin
  with PFields111(Arg)^ do begin
    with PFields112(Addr2)^ do begin
      Num12 := 0;
      Num8 := 65535;
      assign(Temp20, Temp17);
    end;
    reset(Temp20, 1);
  end;
  Num89 := ioresult;
  ApFaxAssignFile2 := Num89;
end;
{ Check the result of the port operation. }
function ApFaxSeekFile(Arg: pointer; Arg2: longint): byte;
begin
  with PFields113(Arg)^ do begin
    with PFields114(Addr2)^ do begin
      seek(Temp20, Arg2);
      SetPortStatus(ioresult);
      ApFaxSeekFile := byte(PortStatus=0);
      Num12 := 0;
      Num8 := 999;
    end;
  end;
end;
{ Read the next block. }
function ApFaxReadBlock12(Arg: pointer): byte;
begin
  with PFields115(Arg)^ do begin
    with PFields116(Addr2)^ do begin
      SetPortStatus(0);
      if Num8>=Num12 then begin
        blockread(Temp20, Addr14^, 8192, Num12);
        SetPortStatus(ioresult);
        Num8 := 0;
      end;
      ApFaxReadBlock12 := POctetAt02(Total35)^[Num8];
      inc(Num8);
    end;
  end;
end;
{ Return the fax scan line. }
function GetApFax9(Arg: pointer): word;
begin
  with PFields117(Arg)^ do begin
    with PFields118(Addr2)^ do begin
      if Val50<>0 then begin
        GetApFax9 := (ApFaxReadBlock12(Arg) shl 8) + ApFaxReadBlock12(Arg);
      end else begin
        GetApFax9 := ApFaxReadBlock12(Arg) + (ApFaxReadBlock12(Arg) shl 8);
      end;
    end;
  end;
end;
{ Return the fax scan line. }
function GetApFax10(Arg: pointer): longint;
begin
  with PFields119(Arg)^ do begin
    with PFields120(Addr2)^ do begin
      if Val50<>0 then begin
        GetApFax10 := ((((longint(ApFaxReadBlock12(Arg))) shl 24) + ((longint(ApFaxReadBlock12(Arg))) shl 16)) + ((
  longint(ApFaxReadBlock12(
Arg))) shl 8)) + ApFaxReadBlock12(Arg);
      end else begin
        GetApFax10 := ((ApFaxReadBlock12(Arg) + ((longint(ApFaxReadBlock12(Arg))) shl 8)) + ((longint(ApFaxReadBlock12(
  Arg))) shl 16)) + ((
longint(ApFaxReadBlock12(Arg))) shl 24);
      end;
    end;
  end;
end;
{ Return the fax scan line. }
function GetApFax11(Arg: pointer): byte;
var
  Buf294: byte;
  Val112: byte absolute Buf294;
  Val108: byte;
  Val109: byte absolute Val108;
  Buf298: array[1..5] of byte;
  Total58: longint absolute Buf298;
begin
  with PFields121(Arg)^ do begin
    with PFields122(Addr2)^ do begin
      GetApFax11 := 0;
      Val112 := ApFaxReadBlock12(Arg);
      Val109 := ApFaxReadBlock12(Arg);
      if (Val112=73) and (Val109=73) then begin
        Val50 := 1;
      end else begin
        if (Val112=77) and (Val109=77) then begin
          Val50 := 0;
        end else begin
          exit;
        end;
      end;
      Num9 := GetApFax9(Arg);
      if Num9<>42 then begin
        exit;
      end;
    end;
  end;
  Total58 := GetApFax10(Arg);
  if (Total58>0) and (ApFaxSeekFile(Arg, Total58)<>0) then begin
    GetApFax11 := 1;
  end;
end;
{ Call the fax scan line. }
function RunApFax10(Arg: pointer): longint;
var
  Buf315: array[1..2] of byte;
  Num90: word absolute Buf315;
  Buf298: array[1..2] of byte;
  Num96: word absolute Buf298;
  Buf300: array[1..4] of byte;
  Total66: longint absolute Buf300;
  Buf302: array[1..4] of byte;
  Total64: longint absolute Buf302;
  Num80: word absolute Buf302;
  { Check the result of the port operation. }
  function ApFaxSetStatus9(Num73: word): word;
  var
    Arg8: array[1..4] of byte;
  begin
    with PFields123(PPointerAt0(longint(Arg))^)^ do begin
      if (Num73 and 7)<>0 then begin
        ApFaxSetStatus9 := (Num73 shr 3) + 1;
      end else begin
        ApFaxSetStatus9 := Num73 shr 3;
      end;
    end;
  end;
begin
  with PFields124(Arg)^ do begin
    with PFields125(Addr15)^ do begin
      if PortStatus=0 then begin
        Num90 := GetApFax9(Arg);
        Num96 := GetApFax9(Arg);
        case Num96 of
          3: begin
            Total66 := GetApFax9(Arg);
            if GetApFax9(Arg)=0 then begin
            end;
            Total64 := GetApFax9(Arg);
            if GetApFax9(Arg)=0 then begin
            end;
          end;
          4: begin
            Total66 := GetApFax10(Arg);
            Total64 := GetApFax10(Arg);
          end;
          else begin
            Total66 := GetApFax10(Arg);
            Total64 := GetApFax10(Arg);
          end;
        end;
        case Num90 of
          255: begin
            Num37 := Num80;
          end;
          256: begin
            Num17 := Num80;
            Num23 := ApFaxSetStatus9(Num17) - 1;
            Val65 := FaxLeftMaskBuffer[Num17 mod 8];
          end;
          257: begin
            Num38 := Num80;
          end;
          278: begin
            if Num96=4 then begin
              Total40 := Total64;
            end else begin
              Total40 := Total64 and 65535;
            end;
          end;
          273: begin
            if Num96=4 then begin
              Total41 := Total64;
              Total42 := Total66;
            end else begin
              Total41 := Total64 and 65535;
              Total42 := Total66 and 65535;
            end;
          end;
          259: begin
            Num40 := Num80;
            if (Num40<>1) and (Num40<>32773) then begin
              SetPortStatus(9973);
            end;
          end;
          262: begin
            Num16 := Num80;
          end;
          258: begin
            if Total64<>1 then begin
              SetPortStatus(9973);
            end;
          end;
          279: begin
            Total43 := Total64;
          end;
          else begin
          end;
        end;
        RunApFax10 := Total66;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
function ApFaxCheckStatus(Arg: pointer): byte;
var
  Buf314: array[1..3] of byte;
  Num89: word absolute Buf314;
  Buf315: array[1..2] of byte;
  Num90: word absolute Buf315;
begin
  with PFields126(Arg)^ do begin
    with PFields127(Addr2)^ do begin
      ApFaxCheckStatus := 0;
      Num89 := GetApFax9(Arg);
      for Num90 := 1 to Num89 do begin
        if RunApFax10(Arg)=0 then begin
        end;
        if PortStatus<>0 then begin
          exit;
        end;
      end;
      if (Num54=0) or (Num14=0) or (Total37=0) then begin
      end else begin
        ApFaxCheckStatus := 1;
      end;
    end;
  end;
end;
{ Initialise the work area. }
procedure ApFaxClearBuffer5(Arg: pointer; var Arg2);
var
  Buf294: array[1..2] of byte;
  Num71: word absolute Buf294;
  Val108: byte;
  Val109: byte absolute Val108;
  Buf314: byte;
  Val110: byte absolute Buf314;
begin
  with PFields128(Arg)^ do begin
    with PFields129(Addr2)^ do begin
      if Num15=1 then begin
        for Num71 := 0 to Num55 do begin
          TOctetAt0(Arg2)[Num71] := ApFaxReadBlock12(Arg);
        end;
      end else begin
        if Num15=32773 then begin
          Num71 := 0;
          while Num71<Num55 do begin
            Val109 := ApFaxReadBlock12(Arg);
            if Val109>128 then begin
              Val109 := (not Val109) + 2;
              Val110 := ApFaxReadBlock12(Arg);
              if (Val109 + Num71)<2048 then begin
                fillchar(TOctetAt0(Arg2)[Num71], Val109, Val110);
              end;
              inc(Num71, Val109);
            end else begin
              Val109 := Val109 + 1;
              while Val109>0 do begin
                if Num71<2048 then begin
                  TOctetAt0(Arg2)[Num71] := ApFaxReadBlock12(Arg);
                end;
                inc(Num71);
                dec(Val109);
              end;
            end;
          end;
        end;
      end;
      if Num10>0 then begin
        for Num71 := 0 to Num55 do begin
          TOctetAt0(Arg2)[Num71] := not (TOctetAt0(Arg2)[Num71]);
          if Num71=Num55 then begin
            TOctetAt0(Arg2)[Num71] := (TOctetAt0(Arg2)[Num71]) and Val66;
          end;
        end;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApFaxSetStatus10(Arg: pointer);
var
  Buf294: array[1..2] of byte;
  Num71: word absolute Buf294;
  Buf314: array[1..2] of byte;
  Num89: word absolute Buf314;
begin
  with PFields130(Arg)^ do begin
    with PFields131(Addr2)^ do begin
      Num71 := Total38 * 8;
      if TryGetMem(Val67, Num71)=0 then begin
        SetPortStatus(8);
      end else begin
        if ApFaxSeekFile(Arg, Total44)<>0 then begin
          Num89 := 1;
          while (Num89<=Total38) and (PortStatus=0) do begin
            PField7(Total45)^.v[Num89].v := GetApFax10(Arg);
            inc(Num89);
          end;
          if PortStatus<>0 then begin
            exit;
          end;
          if ApFaxSeekFile(Arg, Total37)=0 then begin
            exit;
          end;
          Num89 := 1;
          while (Num89<=Total38) and (PortStatus=0) do begin
            PField3(Total45)^[Num89].v := GetApFax10(Arg);
            inc(Num89);
          end;
        end;
      end;
    end;
  end;
end;
{ Call the fax scan line. }
procedure RunApFax11(Arg: pointer; Arg2: TStr79);
var
  Buf339: array[1..2] of byte;
  Idx21: integer absolute Buf339;
  Buf327: array[1..4] of byte;
  Val113: byte absolute Buf327;
  Num98: word absolute Buf327;
  Buf340: array[1..4] of byte;
  Idx23: integer absolute Buf340;
  Total67: longint absolute Buf340;
  Buf341: array[1..6] of byte;
  Num105: word absolute Buf341;
  Buf342: array[1..2] of byte;
  Num106: word absolute Buf342;
  Buf343: array[1..2] of byte;
  Num107: word absolute Buf343; label Branch5;
  { Check the result of the port operation. }
  procedure ApFaxRemoveFile3;
  var
    Buf322: array[1..2] of byte;
    Num95: word absolute Buf322;
  begin
    with PFields132(Arg)^ do begin
      with PFields133(Addr2)^ do begin
        Idx21 := 0;
        for Num95 := 0 to Num14 - 1 do begin
          fillchar(Addr12^, 2048, 0);
          ApFaxClearBuffer5(Arg, Addr12^);
          Num106 := Num54 div 8;
          if (Num105<>0) and ((Num105 + Num106)<2048) then begin
            move(Addr12^, POctetAt02(Total30)^[Num105], Num54 div 8);
            fillchar(Addr12^, Num105, 0);
          end;
          ApFaxClearBuffer4(Arg, Addr12^);
          if GetApFax7(Arg, Addr10^, Num35)=0 then begin
            SetPortStatus(160);
            exit;
          end;
          inc(Idx21);
          if Idx21>=FaxNum then begin
            inc(Total15, 1);
            Idx21 := 0;
            if GetApFax5(Arg, 0, 0)<>0 then begin
              SetPortStatus(2926);
              exit;
            end;
          end;
        end;
      end;
    end;
  end;
begin
  with PFields134(Arg)^ do begin
    with PFields135(Addr5)^ do begin
      ApFaxCopyData2(Arg);
      Num57 := 1;
      Temp22 := UpperText(Arg2);
      Temp22 := GetStrCase2(Temp23, 'TIF');
      SetPortStatus(0);
      if GetApFax5(Arg, 1, 0)<>0 then begin
        SetPortStatus(2926);
      end else begin
        SetPortStatus(ApFaxAssignFile2(Arg));
        if PortStatus<>0 then begin
          if GetApFax5(Arg, 0, 1)<>0 then begin
          end;
        end else begin
          if (GetApFax11(Arg)=0) or (ApFaxCheckStatus(Arg)=0) then begin
            SetPortStatus(9973);
          end else begin
            if Total46>1 then begin
              ApFaxSetStatus10(Arg);
              if PortStatus<>0 then begin
                goto Branch5;
              end;
            end;
            SetPortStatus(ApFaxWriteBlock(Arg, Arg2));
            if PortStatus=0 then begin
              fillchar(Val69, 16, 0);
              with PFields136(@Val69)^ do begin
                Num50 := 4;
                if Val57<>0 then begin
                  Num50 := Num50 or 1;
                end;
              end;
              if ApFaxWriteBlock4(Arg, Val69, 16, 0)=0 then begin
                SetPortStatus(160);
              end else begin
                if (Num58<>0) and (ApFaxCopyData5(Arg, Num58)=0) then begin
                  SetPortStatus(160);
                end else begin
                  if FlagIsSet(Num59, 1)<>0 then begin
                    Val56 := byte((Val57=0) and ((Num52 shl 1)<=(Num60 - Num61)));
                  end;
                  Num105 := 0;
                  if (FlagIsSet(Num59, 2)<>0) and ((Num60 - Num52)>=16) then begin
                    if Val56<>0 then begin
                      Num105 := (Num60 - (Num52 shl 1)) div 32;
                    end else begin
                      Num105 := (Num60 - Num52) div 16;
                    end;
                  end;
                  Idx21 := 0;
                  if Total46=1 then begin
                    if ApFaxSeekFile(Arg, Total47 + Total48)=0 then begin
                      goto Branch5;
                    end;
                    ApFaxRemoveFile3;
                    if PortStatus<>0 then begin
                      goto Branch5;
                    end;
                  end else begin
                    for Total67 := 1 to Total46 do begin
                      if (ApFaxSeekFile(Arg, PField3(Total49)^[Idx23].v))=0 then begin
                        goto Branch5;
                      end;
                      Num51 := (PField7(Total49)^.v[Idx23].v) div Num56;
                      if ((PField7(Total49)^.v[Idx23].v) mod Num56)<>0 then begin
                        inc(Num51);
                      end;
                      ApFaxRemoveFile3;
                      if PortStatus<>0 then begin
                        goto Branch5;
                      end;
                    end;
                    Num107 := Total46 * 8;
                    ReleaseMem(Val68, Num107);
                  end;
                  ApFaxCopyData4(Arg, Addr16^, Val113);
                  if GetApFax7(Arg, Addr16^, Num98)=0 then begin
                    SetPortStatus(160);
                  end else begin
                    inc(Num62);
                    if ApFaxWriteBlock3(Arg, Num62, Val69)<>0 then begin
                      SetPortStatus(160);
                    end else begin
                      if ApFaxWriteBlock2(Arg)<>0 then begin
                        SetPortStatus(160);
                      end else begin
                        if GetApFax5(Arg, 0, 0)<>0 then begin
                          SetPortStatus(2926);
                        end else begin
                          SetPortStatus(0);
                        end;
                      end;
                    end;
                  end;
                end;
              end;
            end;
          end;
          Branch5: ;
          if PortStatus<>0 then begin
            erase(Temp24);
          end else begin
            close(Temp24);
          end;
          if ioresult=0 then begin
          end;
          close(Temp21);
          if ioresult=0 then begin
          end;
          if GetApFax5(Arg, 0, 1)<>0 then begin
          end;
        end;
      end;
    end;
  end;
end;
{ Set the fax scan line. }
procedure SetApFax10(Arg: pointer; Arg2: pointer; Arg3: word);
begin
  with PFields137(Arg)^ do begin
    inc(Num55);
    if Idx12>306 then begin
      exit;
    end;
    with PFields138(@PField2(longint(Arg2))^[Num54])^ do begin
      if Arg3=1 then begin
        Num7 := Num55;
      end else begin
        Num63 := Num55;
      end;
    end;
  end;
end;
{ Set the fax scan line. }
procedure SetApFax11(Arg: pointer; Arg2: pointer; Arg3: word; Arg4: word);
var
  Arg8: array[1..4] of byte;
begin
  with TFields141(PField2(longint(Arg2))^[PWordAt16(longint(Arg))^.v]) do begin
    Num64 := Arg3;
    Num6 := Arg4;
  end;
end;
{ Return the fax scan line. }
function GetApFax12(Arg: pointer; var Arg2; var Arg3): word;
var
  Buf314: array[1..2] of byte;
  Num89: word absolute Buf314;
  Buf315: array[1..2] of byte;
  Val93: byte absolute Buf315;
  Num90: word absolute Buf315;
begin
  with PFields139(Arg)^ do begin
    Num90 := Num64;
    RunApFax(Val93, Num6);
    for Num89 := 0 to 63 do begin
      with PFields140(@TBlock02(Arg2)[Num89])^ do begin
        if (Num90=Num63) and (Num6=Num7) then begin
          GetApFax12 := Num89;
          exit;
        end;
      end;
    end;
    for Num89 := 0 to 26 do begin
      with PFields141(@TBlock02(Arg3)[Num89])^ do begin
        if (Num90=Num47) and (Num6=Num46) then begin
          GetApFax12 := (Num89 + 1) * 64;
          exit;
        end;
      end;
    end;
    if (Num90=FaxNum7) and (Num6=FaxNum8) then begin
      GetApFax12 := 65534;
    end else begin
      GetApFax12 := 65535;
    end;
  end;
end;
{ Dispatch the fax scan line. }
procedure DispatchApFax(Arg: pointer; Arg2: longint; var Arg3; var Arg4);
var
  Buf294: array[1..2] of byte;
  Num71: word absolute Buf294;
begin
  with PFields142(Arg)^ do begin
    if Num6<13 then begin
      SetApFax10(Arg, pointer(Arg2), 0);
      inc(Num6);
      Num64 := Num64 shl 1;
      Num14 := GetApFax12(Arg, Arg3, Arg4);
      case Num14 of
        65534: begin
          SetApFax11(Arg, pointer(Arg2), 65534, 0);
        end;
        65535: begin
          Num71 := Num54;
          Num54 := Num55;
          DispatchApFax(Arg, Arg2, Arg3, Arg4);
          Num54 := Num71;
        end;
        else begin
          SetApFax11(Arg, pointer(Arg2), 65535, Num14);
        end;
      end;
      SetApFax10(Arg, pointer(Arg2), 1);
      Num64 := Num64 or 1;
      Num14 := GetApFax12(Arg, Arg3, Arg4);
      case Num14 of
        65534: begin
          SetApFax11(Arg, pointer(Arg2), 65534, 0);
        end;
        65535: begin
          Num71 := Num54;
          Num54 := Num55;
          DispatchApFax(Arg, Arg2, Arg3, Arg4);
          Num54 := Num71;
        end;
        else begin
          SetApFax11(Arg, pointer(Arg2), 65535, Num14);
        end;
      end;
      Num64 := Num64 shr 1;
      dec(Num6);
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApFaxSetStatus11(Arg: longint; var Arg2);
begin
  with PFields143(pointer(Arg))^ do begin
    if TryGetMem(Arg2, 1228)<>0 then begin
      fillchar(pointer(Arg2)^, 1228, 0);
      Num54 := 0;
      Num55 := 0;
      Num64 := 0;
      Num6 := 0;
      SetPortStatus(0);
    end else begin
      SetPortStatus(8);
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApFaxCheckStatus2(Arg: pointer);
begin
  with PFields144(Arg)^ do begin
    ApFaxSetStatus11(longint(Arg), Val70);
    if PortStatus<>0 then begin
      exit;
    end;
    DispatchApFax(Arg, Total50, FaxWhiteTerm, FaxWhiteMakeup);
    PField5(Total50)^.v := 11;
    ApFaxSetStatus11(longint(Arg), Val71);
    if PortStatus<>0 then begin
      exit;
    end;
    DispatchApFax(Arg, Total36, FaxBlackTerm, FaxBlackMakeup);
    PField5(Total36)^.v := 11;
  end;
end;
{ Free ap fax. }
procedure FreeApFax8(Arg: pointer);
begin
  with PFields145(Arg)^ do begin
    ReleaseMem(Val70, 1228);
    ReleaseMem(Val71, 1228);
  end;
end;
{ Check the result of the port operation. }
procedure ApFaxSetStatus12(var Arg);
begin
  if TryGetMem(Arg, 126)=0 then begin
    SetPortStatus(8);
  end else begin
    with PFields146(pointer(Arg))^ do begin
      Total37 := 0;
      Total38 := 0;
      Total50 := 0;
      Total36 := 0;
      if (TryGetMem(Val72, 512)=0) or (TryGetMem(Val73, 2048)=0) then begin
        FreeApFax9(Arg);
      end else begin
        ApFaxCheckStatus2(pointer(Arg));
        if PortStatus<>0 then begin
          FreeApFax9(Arg);
        end else begin
          Total51 := 0;
          SetPortStatus(0);
          Num9 := FaxFlag2Word;
        end;
      end;
    end;
  end;
end;
{ Free ap fax. }
procedure FreeApFax9(var Arg);
begin
  with PFields147(pointer(Arg))^ do begin
    FreeApFax8(pointer(Arg));
    ReleaseMem(Val73, 2048);
    ReleaseMem(Val72, 512);
  end;
  ReleaseMem(Arg, 126);
end;
{ Set the fax scan line. }
procedure SetApFax12(Arg: pointer; Arg2: word);
begin
  with PFields148(Arg)^ do begin
    Num9 := (Arg2 and 65535) or Num9;
  end;
end;
{ Read the next block. }
procedure ApFaxReadBlock13(Arg: longint; Arg2: TStr79; var Arg3);
var
  Buf344: array[1..128] of byte;
  Temp39: file absolute Buf344; label Branch6;
begin
  with PFields149(pointer(Arg))^ do begin
    SetPortStatus(0);
    assign(Temp39, Arg2);
    reset(Temp39, 1);
    SetPortStatus(ioresult);
    if PortStatus<>0 then begin
      exit;
    end;
    blockread(Temp39, Arg3, 64);
    SetPortStatus(ioresult);
    if PortStatus<>0 then begin
      goto Branch6;
    end;
    if GetApFax2(Arg3)=0 then begin
      SetPortStatus(9970);
    end;
    Branch6: ;
    close(Temp39);
    if ioresult<>0 then begin
    end;
  end;
end;
{ Set the fax scan line. }
procedure SetApFax13(Arg: pointer; Arg2: pointer);
begin
  with PFields150(Arg)^ do begin
    Total51 := longint(Arg2);
  end;
end;
{ Set the fax scan line. }
procedure SetApFax14(Arg: pointer; Arg2: byte; Arg3: integer);
begin
  with PFields151(Arg)^ do begin
    if Val74<>0 then begin
      if odd(TFieldRec(Arg3).v) then begin
        Arg3 := Arg3 shr 1;
        if Val75<>0 then begin
          inc(Arg3);
        end;
        Val75 := byte(Val75=0);
      end else begin
        Arg3 := Arg3 shr 1;
      end;
    end;
  end;
  if Arg3>0 then begin
    if Arg2<>0 then begin
      asm
        les di,Arg
        mov bx,word ptr es:[di+6]
        add bx,Arg3
        mov ax,bx
        shr ax,1
        shr ax,1
        shr ax,1
        add word ptr es:[di+4],ax
        and bx,7
        mov word ptr es:[di+6],bx
      end;
    end else begin
      asm
        mov cx,Arg3
        les di,Arg
        mov bx,word ptr es:[di+6]
        mov ax,word ptr es:[di+4]
        les di,dword ptr es:[di+$1C]
        add di,ax
        cmp bx,0
        je @CompareC
        mov dx,cx
        mov al,$80
        mov cl,bl
        shr al,cl
        mov cx,dx
      @TestBitsA: or byte ptr es:[di],al
        inc bx
        shr al,1
        dec cx
        cmp bx,8
        jae @StepB
        jcxz @StepB
        jmp @TestBitsA
      @StepB: mov ax,bx
        shr ax,1
        shr ax,1
        shr ax,1
        add di,ax
        and bx,7
      @CompareC: cmp cx,8
        jb @StepD
        mov dx,cx
        shr cx,1
        shr cx,1
        shr cx,1
        cld
        mov al,$FF
        rep stosb
        and dx,7
        mov cx,dx
      @StepD: jcxz @StepF
        mov dx,cx
        mov al,$80
        mov cl,bl
        shr al,cl
        mov cx,dx
      @TestBitsE: or byte ptr es:[di],al
        inc bx
        shr al,1
        loop @TestBitsE
      @StepF: mov ax,di
        les di,Arg
        sub ax,word ptr es:[di+$1C]
        mov word ptr es:[di+4],ax
        mov word ptr es:[di+6],bx
      end;
    end;
  end;
end;
{ Return the fax scan line. }
function GetApFax13(Arg: pointer; Arg2: word): byte;
var
  Arg8: array[1..4] of byte;
begin
  if (PField8(longint(Arg))^.v)<>0 then begin
    GetApFax13 := byte((Arg2=108) or (Arg2=128));
  end else begin
    GetApFax13 := byte((Arg2=216) or (Arg2=256));
  end;
end;
{ Check the result of the port operation. }
function ApFaxSetStatus13(Arg: longint): byte;
begin
  with PFields152(pointer(Arg))^ do begin
    SetPortStatus(0);
    if Total51<>0 then begin
      ApFaxSetStatus13 := Temp25(Arg, Total37, Num65, @Val76);
    end else begin
      runerror(211);
    end;
  end;
end;
{ Call the fax scan line. }
procedure RunApFax12(Arg: pointer; Arg2: TStr79; Arg3: word);
var
  Val114: byte;
  Val115: byte absolute Val114;
  Buf339: byte;
  Val111: byte absolute Buf339;
  Buf326: array[1..2] of byte;
  Num97: word absolute Buf326;
  Buf327: array[1..2] of byte;
  Num98: word absolute Buf327;
  Buf328: array[1..2] of byte;
  Num99: word absolute Buf328;
  Buf340: array[1..2] of byte;
  Num108: word absolute Buf340;
  Buf345: array[1..2] of byte;
  Idx24: integer absolute Buf345;
  Buf341: array[1..4] of byte;
  Total68: longint absolute Buf341;
  Val116: byte;
  Val117: byte absolute Val116;
  Buf346: array[1..129] of byte;
  Temp40: file absolute Buf346;
  Val118: byte;
  Val119: byte absolute Val118;
  Buf347: array[1..3] of byte;
  Num109: word absolute Buf347;
  Buf348: array[1..4] of byte;
  Total69: longint absolute Buf348;
  Buf349: array[1..4] of byte;
  Total70: longint absolute Buf349;
  Val120: byte;
  Val121: byte absolute Val120;
  Buf350: array[1..3] of byte;
  Num110: word absolute Buf350; label Branch7, Branch8;
  { Read the next block. }
  function ApFaxReadBlock14: word;
  var
    Buf320: array[1..2] of byte;
    Val122: byte absolute Buf320;
    Num93: word absolute Buf320;
  begin
    with PFields153(Arg)^ do begin
      blockread(Temp40, Val122, 2, Num98);
      if Num98<>2 then begin
        ApFaxReadBlock14 := 100;
      end else begin
        if Num93>2048 then begin
          Num93 := 2048;
        end;
        blockread(Temp40, Addr17^, Num93, Num98);
        if Num98=Num93 then begin
          ApFaxReadBlock14 := 0;
        end else begin
          ApFaxReadBlock14 := 100;
        end;
      end;
    end;
  end;
begin
  with PFields154(Arg)^ do begin
    Num37 := 0;
    Val119 := 1;
    assign(Temp40, Arg2);
    reset(Temp40, 1);
    SetPortStatus(ioresult);
    if PortStatus=0 then begin
      Num35 := Arg3;
      blockread(Temp40, Val77, 64);                                     { Read the next block. }
      SetPortStatus(ioresult);
      if PortStatus=0 then begin
        if GetApFax2(Val77)=0 then begin
          SetPortStatus(9970);
        end else begin
          if Arg3>Num66 then begin
            SetPortStatus(9970);
          end else begin
            seek(Temp40, Total52);
            SetPortStatus(ioresult);
            if PortStatus=0 then begin
              blockread(Temp40, Val78, 16);
              Val121 := FlagIsSet(Num67, 4);
              SetPortStatus(ioresult);
              if PortStatus=0 then begin
                Total69 := filepos(Temp40);
                if Arg3>1 then begin
                  for Num109 := 1 to Arg3 - 1 do begin
                    inc(Total69, Total53);
                    seek(Temp40, Total69);
                    SetPortStatus(ioresult);
                    if PortStatus<>0 then begin
                      goto Branch8;
                    end;
                    blockread(Temp40, Val78, 16);
                    Val121 := FlagIsSet(Num67, 4);
                    SetPortStatus(ioresult);
                    if PortStatus<>0 then begin
                      goto Branch8;
                    end;
                    Total69 := filepos(Temp40);
                  end;
                end;
                fillchar(Addr18^, 512, 0);
                Val117 := 1;
                Total68 := Total54;
                Num108 := 0;
                Num68 := 0;
                Num49 := 0;
                Num99 := 0;
                Num97 := 0;
                Num98 := 0;
                Total70 := 0;
                Val79 := FlagIsSet(Num36, 1);
                while Num99<3 do begin
                  if Num97>=Num98 then begin
                    if Val121<>0 then begin
                      Num110 := ApFaxReadBlock14;
                      if Num110<>0 then begin
                        SetPortStatus(Num110);
                        break;
                      end;
                    end else begin
                      Branch7: ;
                      if (Total70>=Total53) and (Total70>0) then begin
                        break;
                      end;
                      blockread(Temp40, Addr19^, 2048, Num98);          { Read the next block. }
                      SetPortStatus(ioresult);
                      if PortStatus<>0 then begin
                        break;
                      end;
                      if Num98=0 then begin
                        SetPortStatus(9970);
                        break;
                      end;
                    end;
                    inc(Total70, Num98);
                    Num97 := 0;
                  end;
                  if Val119<>0 then begin
                    while (Num97<Num98) and ((POctetAt02(Total42)^[Num97])<>0) do begin
                      inc(Num97);
                    end;
                    if Num97>=Num98 then begin
                      goto Branch7;
                    end else begin
                      Val119 := 0;
                    end;
                  end;
                  Val115 := POctetAt02(Total42)^[Num97];
                  inc(Num97);
                  Val111 := 1;
                  while Val111<>0 do begin
                    if (Val115 and Val111)<>0 then begin
                      Num108 := PField6(Total68)^.v[Num108].v;
                    end else begin
                      Num108 := PField(Total68)^[Num108].v;
                    end;
                    case PField(Total68)^[Num108].v of
                      65535: begin
                        Idx24 := PField6(Total68)^.v[Num108].v;
                        if (Num68 + (Idx24 shr 3))<512 then begin
                          SetApFax14(Arg, Val117, Idx24);
                          if Idx24<64 then begin
                            Val117 := byte(Val117=0);
                            if Val117<>0 then begin
                              Total68 := Total54;
                            end else begin
                              Total68 := Total40;
                            end;
                          end;
                        end;
                        Num108 := 0;
                        Num99 := 0;
                      end;
                      65534: begin
                        if (Num68>0) or (Num49>0) then begin
                          if (GetApFax13(Arg, Num68)<>0) and ((ApFaxSetStatus13(longint(Arg)))<>0) then begin
                            SetPortStatus(2926);
                            goto Branch8;
                          end;
                          fillchar(Addr18^, Num68, 0);
                          Num68 := 0;
                          Num49 := 0;
                          Val117 := 1;
                          Total68 := Total54;
                        end;
                        Num108 := 0;
                        inc(Num99);
                      end;
                      0: begin
                        Num108 := 0;
                        inc(Num37);
                      end;
                    end;
                    Val111 := Val111 shl 1;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
      Branch8: ;
      close(Temp40);
      if ioresult=0 then begin
      end;
    end;
  end;
end;
{ Read the next block. }
procedure ApFaxReadBlock15(Arg: longint; Arg2: TStr79);
var
  Buf339: array[1..2] of byte;
  Num104: word absolute Buf339;
  Buf351: array[1..128] of byte;
  Temp41: file absolute Buf351;
  Buf352: array[1..2] of byte;
  Num111: word absolute Buf352;
begin
  with PFields155(pointer(Arg))^ do begin
    assign(Temp41, Arg2);
    reset(Temp41, 1);
    SetPortStatus(ioresult);
    if PortStatus=0 then begin
      blockread(Temp41, Val67, 64);
      SetPortStatus(ioresult);
      if PortStatus<>0 then begin
        close(Temp41);
        if ioresult<>0 then begin
        end;
      end else begin
        Num111 := Num69;
        close(Temp41);
        if ioresult<>0 then begin
        end;
        for Num104 := 1 to Num111 do begin
          RunApFax12(pointer(Arg), Arg2, Num104);
          if PortStatus<>0 then begin
            exit;
          end;
        end;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApFaxSetStatus14(var Arg);
begin
  if TryGetMem(Arg, 728)=0 then begin
    SetPortStatus(8);
    exit;
  end;
end;
{ Free ap fax. }
procedure FreeApFax10(var Arg);
begin
  ReleaseMem(Arg, 4);
end;
{ Check the result of the port operation. }
procedure ApFaxSetStatus15(var Arg);
begin
  if TryGetMem(Arg, 12)=0 then begin
    SetPortStatus(8);
  end else begin
    with PFields156(pointer(Arg))^ do begin
      Total14 := 0;
      Total27 := 0;
      ApFaxSetStatus14(Val13);
      if PortStatus<>0 then begin
        FreeApFax11(Arg);
      end else begin
        ApFaxSetStatus12(Val50);
        if PortStatus<>0 then begin
          FreeApFax11(Arg);
          SetPortStatus(8);
        end else begin
          PLongAt122(Total27)^.v := longint(Arg);
        end;
      end;
    end;
  end;
end;
{ Free ap fax. }
procedure FreeApFax11(var Arg);
begin
  FreeApFax10(pointer(Arg)^);
  FreeApFax9(POctetAt4(longint(Arg))^.v);
  ReleaseMem(Arg, 12);
end;
{ Write the buffered data. }
procedure ApFaxWriteBlock5(Arg: pointer);
var
  Buf353: array[1..60] of byte;
  Num112: word absolute Buf353;
  Buf354: array[1..2] of byte;
  Num113: word absolute Buf354;
  Val123: byte;
  Val124: byte absolute Val123;
  Buf355: array[1..55] of byte;
  Num114: word absolute Buf355;
  Buf356: array[1..2] of byte;
  Num115: word absolute Buf356;
  Buf324: array[1..4] of byte;
  Val125: byte;
  Val126: byte absolute Val125;
  Val127: byte;
  Val128: byte absolute Val127;
  Val129: byte;
  Val130: byte absolute Val129;
  Val131: byte;
  Val132: byte absolute Val131;
  Val133: byte;
  Val134: byte absolute Val133;
  Temp42: shortint absolute Val133;
begin
  with PFields157(Arg)^ do begin
    with PFields158(Addr2)^ do begin
      with PFields159(Addr11)^ do begin
        Val134 := FlagIsSet(Num70, 1);
      end;
      fillchar(Val132, 128, 0);
      Val132 := 10;
      Val130 := 2;
      Val128 := 1;
      Val126 := 1;
      Num115 := FaxPageWidthBuffer[Temp42];
      Num114 := 0;
      Val124 := 1;
      Num113 := FaxPageHeightBuffer[Temp42];
      Num112 := 0;
      blockwrite(Temp26, Val132, 128);                                  { Write the buffered data. }
    end;
  end;
  SetPortStatus(ioresult);
end;
{ Write the buffered data. }
procedure ApFaxWriteBlock6(Arg: pointer);
begin
  with PFields160(Arg)^ do begin
    with PFields161(Addr2)^ do begin
      with PFields162(Addr11)^ do begin
        seek(Temp26, Total55 + 10);
        dec(Num63, 2);
        if ioresult=0 then begin
          blockwrite(Temp26, Val80, 2);
        end;
      end;
    end;
  end;
  if ioresult=0 then begin
  end;
end;
{ Write the buffered data. }
procedure ApFaxWriteBlock7(Arg: pointer; Arg2: byte);
begin
  with PFields163(Arg)^ do begin
    with PFields164(Addr2)^ do begin
      with PFields165(Addr11)^ do begin
        if (Arg2<>0) or (Num7>500) then begin
          blockwrite(Temp26, Val81, Num7);
          SetPortStatus(ioresult);
          Num7 := 0;
        end;
      end;
    end;
  end;
end;
{ Return the fax scan line. }
function GetApFax14(var Arg; Arg2: word; Arg3: word; Arg4: word; Arg5: TByteArray16): byte;
var
  Buf304: array[1..2] of byte;
  Val135: byte absolute Buf304;
  Idx25: integer absolute Buf304;
  Buf305: array[1..2] of byte;
  Idx26: integer absolute Buf305;
  Buf330: array[1..4] of byte;
  Total62: longint absolute Buf330;
  Addr22: pointer absolute Buf330;
begin
  Total62 := TLongAt122(Arg).v;
  with PFields166(Addr22)^ do begin
    with PFields167(Addr11)^ do begin
      with PFields168(Addr2)^ do begin
        inc(Num47);
        Idx26 := 0;
        while Idx26<Num68 do begin
          Idx25 := 0;
          while ((POctetAt02(Total41)^[Idx26 + Idx25])=(POctetAt02(Total41)^[(Idx26 + Idx25) + 1])) and ((Idx26 +
Idx25)<Num68) and (Idx25<63) do begin
            inc(Idx25);
          end;
          if Idx25>0 then begin
            Buf293[Num46] := Val135 or 192;
            Buf293[Num46 + 1] := not (POctetAt02(Total41)^[Idx26]);
            inc(Num46, 2);
            ApFaxWriteBlock7(Addr22, 0);
            inc(Idx26, Idx25);
          end else begin
            if ((not (POctetAt02(Total41)^[Idx26])) and 192)=192 then begin
              Buf293[Num46] := 193;
              inc(Num46);
            end;
            Buf293[Num46] := not (POctetAt02(Total41)^[Idx26]);
            inc(Num46);
            ApFaxWriteBlock7(Addr22, 0);
            inc(Idx26);
          end;
        end;
      end;
      if Total34<>0 then begin
        GetApFax14 := Temp27(Total27, Total41, Num68 + 1, @Val78);
      end else begin
        GetApFax14 := 0;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApFaxAssignFile3(Arg: pointer; Arg2: TStr79; Arg3: TStr79);
begin
  with PFields169(Arg)^ do begin
    with PFields170(Addr11)^ do begin
      with PFields171(Addr2)^ do begin
        SetPortStatus(0);
        Total34 := Total56;
        Addr20 := @GetApFax14;
        Temp28 := Arg3;
        assign(Temp29, Temp30);
        rewrite(Temp29, 1);
        SetPortStatus(ioresult);
        if PortStatus=0 then begin
          Total57 := 0;
          ApFaxWriteBlock5(Arg);
          if PortStatus<>0 then begin
            close(Temp29);
            if ioresult<>0 then begin
            end;
          end else begin
            Num47 := 0;
            Num46 := 0;
            ApFaxReadBlock15(Total27, Arg2);
            if PortStatus<>0 then begin
              close(Temp29);
              if ioresult<>0 then begin
              end;
            end else begin
              ApFaxWriteBlock7(Arg, 1);
              ApFaxWriteBlock6(Arg);
              close(Temp29);
              SetPortStatus(ioresult);
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Call the fax scan line. }
procedure RunApFax13(var Arg);
begin
  ApFaxSetStatus15(Arg);
end;
{ Call the fax scan line. }
procedure RunApFax14(var Arg);
begin
  FreeApFax11(Arg);
end;
{ Write the buffered data. }
procedure ApFaxWriteBlock8(Arg: pointer; Arg2: TStr79; Arg3: TStr79);
var
  Buf357: array[1..4100] of byte;
  Buf358: array[0..1] of longint absolute Buf357;
  Val136: byte absolute Buf357;
  Total71: longint absolute Buf357;
  Buf359: array[1..2] of byte;
  Num116: word absolute Buf359; label Branch9;
begin
  with PFields172(Arg)^ do begin
    with PFields173(Addr11)^ do begin
      with PFields174(Addr2)^ do begin
        SetPortStatus(0);
        Total34 := Total56;
        Addr20 := @GetApFax14;
        Temp28 := Arg3;
        assign(Temp29, Temp30);
        rewrite(Temp29, 1);
        SetPortStatus(ioresult);
        if PortStatus=0 then begin
          fillchar(Val136, 4100, 0);
          Total71 := 987654321;
          blockwrite(Temp29, Val136, 4100);
          SetPortStatus(ioresult);
          if PortStatus=0 then begin
            ApFaxReadBlock13(Total27, Arg2, Val77);
            if PortStatus=0 then begin
              for Num116 := 1 to Num66 do begin
                Total57 := filesize(Temp29);
                Buf358[Num116] := Total57;
                seek(Temp29, Total57);
                ApFaxWriteBlock5(Arg);
                if PortStatus<>0 then begin
                  goto Branch9;
                end;
                Num47 := 0;
                Num46 := 0;
                RunApFax12(Addr11, Arg2, Num116);
                if PortStatus<>0 then begin
                  goto Branch9;
                end;
                ApFaxWriteBlock7(Arg, 1);
                ApFaxWriteBlock6(Arg);
              end;
              seek(Temp29, 0);
              blockwrite(Temp29, Val136, 4100);                         { Write the buffered data. }
              SetPortStatus(ioresult);
              if PortStatus<>0 then begin
                goto Branch9;
              end;
              close(Temp29);
              exit;
            end;
          end;
          Branch9: ;
          close(Temp29);
          if ioresult=0 then begin
          end;
          erase(Temp29);
          if ioresult=0 then begin
          end;
        end;
      end;
    end;
  end;
end;
begin
  RunApFax2;
end.
