{ Fax Class 1/2 command layer. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FaxClass;
interface
uses TTypes;
procedure SetFaxClass(Arg: pointer; Arg2: string);
function GetFaxClass(Arg: pointer; Arg2: byte): byte;
procedure SetFaxClass2(Arg: pointer; Arg2: longint; Arg3: longint);
function FaxClassFindText4(Arg: pointer; var Arg2; var Arg3; Arg4: byte): byte;
function FaxClassCopyText2(Arg: pointer; var Arg2; var Arg3: openstring; var Arg4: openstring; var Arg5: openstring;
  Arg6: byte): byte;
procedure DispatchFaxClass(Arg: pointer; var Arg2; var Arg3);
procedure SetFaxClass4(Arg: pointer; Arg2: longint; Arg3: byte);
function GetFaxClass3(Arg: pointer): TStr20;
procedure SetFaxClass6(Arg: pointer; var Arg2; var Arg3; var Arg4);
function GetFaxClass4(Arg: pointer): word;
procedure SetFaxClass5(Arg: pointer; var Arg2; var Arg3; var Arg4; var Arg5);
procedure FaxClassSetStatus7(var Arg; Arg2: TStr20; Arg3: longint);
procedure FreeFaxClass2(var Arg);
procedure SetFaxClass9(Arg: pointer; Arg2: string);
procedure SetFaxClass8(Arg: longint; Arg2: string);
procedure PollFaxClass2(Arg: longint);
procedure FaxClassSetStatus9(var Arg; Arg2: TStr20; Arg3: longint);
procedure FreeFaxClass3(var Arg);
function GetFaxClass6(Arg: pointer): byte;
procedure SetFaxClass10(Arg: pointer; Arg2: word);
procedure SetFaxClass11(Arg: pointer; Arg2: byte);
procedure SetFaxClass12(Arg: pointer; Arg2: byte);
procedure FaxClassSetStatus12(Arg: pointer);
function RunFaxClass12(Arg: pointer): byte;
function FaxClassSetStatus4(Arg: pointer; Arg2: string): byte;
function RunFaxClass(Arg: byte): byte;
procedure FaxClassSetStatus(var Arg; Arg2: longint);
procedure FreeFaxClass(var Arg);
function FaxClassSetStatus2(Arg: pointer): byte;
function FaxClassReadBlock(Arg: pointer; Arg2: word): word;
function FaxClassFindText(Arg: pointer): byte;
function FaxClassFindText2(Arg: pointer): byte;
function FaxClassFindTextCarrier(Arg: pointer): byte;
function FaxClassFindTextError(Arg: pointer): byte;
function FaxClassFindText3(Arg: pointer): byte;
function FaxClassCopyText(Arg: pointer): word;
function FaxClassSetStatus3(Arg: pointer; var Arg2; Arg3: word): byte;
procedure FaxClassStartTimer(Arg: pointer);
procedure ProcessFaxClass(Arg: pointer; Arg2: string);
procedure RunFaxClass2(Arg: pointer; Arg2: string);
procedure RunFaxClass3(Arg: pointer; Arg2: string);
procedure RunFaxClass4(Arg: pointer);
procedure RunFaxClass5(Arg: pointer);
procedure RunFaxClass6(Arg: pointer);
procedure SetFaxClass3(Arg: pointer; Arg2: byte);
function GetFaxClass2(Arg: pointer): byte;
procedure SetFaxClass7(Arg: pointer);
procedure FaxClassClearBuffer(Arg: pointer; Arg2: byte; Arg3: byte; Arg4: byte);
procedure DispatchFaxClass2(Arg: pointer; Arg2: string);
function GetFaxClass5(Arg: pointer): byte;
procedure FaxClassSetStatus5(Arg: pointer; Arg2: byte);
procedure RunFaxClass7(Arg: pointer; Arg2: byte);
procedure RunFaxClass8(Arg: pointer);
procedure RunFaxClass9(Arg: pointer; Arg2: byte);
procedure ProcessFaxClass2(Arg: pointer);
procedure DispatchFaxClass3(Arg: pointer; Arg2: byte);
procedure ProcessFaxClass3(Arg: pointer);
procedure ProcessFaxClass4(Arg: pointer);
function FaxClassSetStatus6(Arg: pointer; var Arg2): byte;
procedure ProcessFaxClass5(Arg: pointer; Arg2: word);
procedure ProcessFaxClass6(Arg: pointer; var Arg2; Arg3: word);
procedure PollFaxClass(Arg: pointer; var Arg2; Arg3: word);
function FaxClassReadBlock2(Arg: pointer; Arg2: TStr79): word;
function FaxClassReadBlock3(Arg: pointer): byte;
function RunFaxClass10(Arg: pointer): byte;
procedure FaxClassSetStatus8(Arg: pointer);
procedure FaxClassWriteBlock(Arg: pointer);
function RunFaxClass11(Arg: pointer): byte;
function FaxClassWriteBlock2(Arg: pointer): word;
function FaxClassWriteBlock3(Arg: pointer; Arg2: word; var Arg3): word;
implementation
uses Dos, Overlay, TermCnst, TermVars, FaxData, ApFax, ApCom, ApTimer, ApPort, ApMisc, HeapUtil, StrCase;
type
  TBlock185=record case byte of 0: (p: array[0..388] of byte; v: byte) end; PField=^TBlock185;
  TDataFields=record case byte of 0: (p: array[0..25] of byte; v: word) end; PField2=^TDataFields;
  TBlock20=record case byte of 0: (p: array[0..31] of byte; v: word) end; PField3=^TBlock20;
  TDataFields2=record case byte of 0: (p: array[0..59] of byte; v: byte) end; PField4=^TDataFields2;
  TBlock40=record case byte of 0: (p: array[0..63] of byte; v: string) end; PField5=^TBlock40;
  THandler=procedure(Arg7: longint; Arg: pointer; Arg2: pointer; Arg3: pointer; Arg4: pointer; Arg5: byte);
  TFields=record case byte of 0: (Buf190: array[0..59] of byte; Val2: byte); 1: (Buf191: array[0..63] of byte;
Total8: longint); 2: (Buf192: array[0..5] of byte; Val3: byte); 3: (Buf193: array[0..615] of byte; Val4: byte); 4: (
  Buf194: array[0..656] of byte; Val5: byte); 5: (Buf195: array[0..41] of byte; Num6: word); 6: (Buf196: array[0..25] of
  byte;
Num7: word); 7: (Buf197: array[0..12] of byte; Val6: byte); 8: (Buf198: array[0..43] of byte; Num8: word); 9: (
  Buf199: array[0..33] of byte; Num9: word); 10: (Buf200: array[0..19] of byte; Num10: word); 11: (Buf201: array[0..21]
  of byte;
 Num11: word); 12: (Buf202: array[0..23] of byte; Num12: word); 13: (Buf203: array[0..0] of byte; Val7: byte); 14: (
  Buf204: array[0..14] of byte; Val8: byte); 15: (Buf205: array[0..47] of byte; Total9: longint); 16: (Buf206:
  array[0..15] of
byte; Val9: byte); 17: (Buf207: array[0..2] of byte; Val10: byte); 18: (Buf208: array[0..3] of byte; Val11: byte); 19: (
  Buf209: array[0..10] of byte; Val12: byte); 20: (Buf210: array[0..11] of byte; Val13: byte); 21: (Buf211: array[0..55]
  of byte;
Total10: longint) end; PFields=^TFields;
  TFields2=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer) end; PFields2=^TFields2;
  TFields3=record case byte of 0: (Buf212: array[0..615] of byte; Temp: TStr40); 1: (Buf213: array[0..615] of byte;
Val14: byte); 2: (Buf214: array[0..616] of byte; Val15: byte); 3: (Buf215: array[0..615] of byte; Temp2: string) end;
  PFields3=^TFields3;
  TFields4=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields4=^TFields4;
  TFields5=record case byte of 0: (Val16: byte) end; PFields5=^TFields5;
  TFields6=record case byte of 0: (Buf216: array[0..41] of byte; Val17: byte) end; PFields6=^TFields6;
  TFields7=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields7=^TFields7;
  TFields8=record case byte of 0: (Buf212: array[0..55] of byte; Total11: longint); 1: (Buf213: array[0..63] of byte;
Total12: longint); 2: (Buf214: array[0..51] of byte; Val18: byte); 3: (Buf215: array[0..51] of byte; Total13: longint)
  end;
  PFields8=^TFields8;
  TFields9=record case byte of 0: (Val19: byte) end; PFields9=^TFields9;
  TFields10=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields10=^TFields10;
  TFields11=record case byte of 0: (Buf212: array[0..63] of byte; Total12: longint) end; PFields11=^TFields11;
  TFields12=record case byte of 0: (Val19: byte) end; PFields12=^TFields12;
  TFields13=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields13=^TFields13;
  TFields14=record case byte of 0: (Buf212: array[0..487] of byte; Num13: word); 1: (Buf213: array[0..67] of byte;
Temp3: file); 2: (Buf214: array[0..489] of byte; Total14: longint) end; PFields14=^TFields14;
  TFields15=record case byte of 0: (Val19: byte) end; PFields15=^TFields15;
  TFields16=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer) end; PFields16=^TFields16;
  TFields17=record case byte of 0: (Buf212: array[0..195] of byte; Temp4: string) end; PFields17=^TFields17;
  TFields18=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer) end; PFields18=^TFields18;
  TFields19=record case byte of 0: (Buf212: array[0..195] of byte; Temp4: string) end; PFields19=^TFields19;
  TFields20=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer) end; PFields20=^TFields20;
  TFields21=record case byte of 0: (Buf212: array[0..195] of byte; Temp4: string) end; PFields21=^TFields21;
  TFields22=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer) end; PFields22=^TFields22;
  TFields23=record case byte of 0: (Buf212: array[0..195] of byte; Temp4: string) end; PFields23=^TFields23;
  TFields24=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer) end; PFields24=^TFields24;
  TFields25=record case byte of 0: (Buf212: array[0..195] of byte; Temp4: string) end; PFields25=^TFields25;
  TFields26=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer) end; PFields26=^TFields26;
  TFields27=record case byte of 0: (Buf212: array[0..195] of byte; Temp4: string) end; PFields27=^TFields27;
  TFields28=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields28=^TFields28;
  TFields29=record case byte of 0: (Buf212: array[0..63] of byte; Total12: longint) end; PFields29=^TFields29;
  TFields30=record case byte of 0: (Val19: byte) end; PFields30=^TFields30;
  TFields31=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields31=^TFields31;
  TFields32=record case byte of 0: (Buf212: array[0..195] of byte; Val20: byte); 1: (Buf213: array[0..17] of byte;
Val21: byte); 2: (Buf214: array[0..18] of byte; Val22: byte); 3: (Buf215: array[0..8] of byte; Val23: byte); 4: (
  Buf217: array[0..697] of byte; Val24: byte); 5: (Buf218: array[0..19] of byte; Num14: word) end;
  PFields32=^TFields32;
  TFields33=record case byte of 0: (Val19: byte) end; PFields33=^TFields33;
  TFields34=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields34=^TFields34;
  TFields35=record case byte of 0: (Buf212: array[0..63] of byte; Total12: longint) end; PFields35=^TFields35;
  TFields36=record case byte of 0: (Val19: byte) end; PFields36=^TFields36;
  TFields37=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields37=^TFields37;
  TFields38=record case byte of 0: (Val16: byte) end; PFields38=^TFields38;
  TFields39=record case byte of 0: (Val19: byte) end; PFields39=^TFields39;
  TFields40=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields40=^TFields40;
  TFields41=record case byte of 0: (Val16: byte) end; PFields41=^TFields41;
  TFields42=record case byte of 0: (Val19: byte) end; PFields42=^TFields42;
  TFields43=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields43=^TFields43;
  TFields44=record case byte of 0: (Val16: byte) end; PFields44=^TFields44;
  TFields45=record case byte of 0: (Val19: byte) end; PFields45=^TFields45;
  TFields46=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields46=^TFields46;
  TFields47=record case byte of 0: (Val16: byte) end; PFields47=^TFields47;
  TFields48=record case byte of 0: (Val19: byte) end; PFields48=^TFields48;
  TFields49=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields49=^TFields49;
  TFields50=record case byte of 0: (Buf212: array[0..195] of byte; Val20: byte); 1: (Buf213: array[0..63] of byte;
Addr3: pointer); 2: (Buf214: array[0..697] of byte; Temp5: TByteArray8); 3: (Buf215: array[0..195] of byte; Temp4:
  string) end;
  PFields50=^TFields50;
  TFields51=record case byte of 0: (Val19: byte) end; PFields51=^TFields51;
  TFields52=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields52=^TFields52;
  TFields53=record case byte of 0: (Buf212: array[0..63] of byte; Total12: longint) end; PFields53=^TFields53;
  TFields54=record case byte of 0: (Val19: byte) end; PFields54=^TFields54;
  TFields55=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields55=^TFields55;
  TFields56=record case byte of 0: (Buf212: array[0..55] of byte; Total11: longint); 1: (Buf213: array[0..11] of byte;
Val25: byte); 2: (Buf214: array[0..63] of byte; Addr3: pointer); 3: (Buf215: array[0..51] of byte; Total13: longint) end;
  PFields56=^TFields56;
  TFields57=record case byte of 0: (Val19: byte) end; PFields57=^TFields57;
  TFields58=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer) end; PFields58=^TFields58;
  TFields59=record case byte of 0: (Buf212: array[0..195] of byte; Temp4: string) end; PFields59=^TFields59;
  TFields60=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer) end; PFields60=^TFields60;
  TFields61=record case byte of 0: (Buf212: array[0..615] of byte; Val14: byte); 1: (Buf213: array[0..615] of byte;
Temp2: string); 2: (Buf214: array[0..10] of byte; Val26: byte); 3: (Buf215: array[0..195] of byte; Temp4: string) end;
  PFields61=^TFields61;
  TFields62=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields62=^TFields62;
  TFields63=record case byte of 0: (Val16: byte) end; PFields63=^TFields63;
  TFields64=record case byte of 0: (Buf216: array[0..41] of byte; Val17: byte) end; PFields64=^TFields64;
  TFields65=record case byte of 0: (Buf190: array[0..25] of byte; Num7: word); 1: (Buf191: array[0..12] of byte;
Val6: byte) end; PFields65=^TFields65;
  TFields66=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields66=^TFields66;
  TFields67=record case byte of 0: (Buf212: array[0..487] of byte; Num13: word); 1: (Buf213: array[0..63] of byte;
Total12: longint) end; PFields67=^TFields67;
  TFields68=record case byte of 0: (Val27: byte); 1: (Buf219: array[0..0] of byte; Val28: byte); 2: (Buf220: array[0..15]
  of
byte; Num15: word); 3: (Buf221: array[0..21] of byte; Total15: longint); 4: (Buf222: array[0..25] of byte; Total16:
  longint) end;
  PFields68=^TFields68;
  TFields69=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Total17: longint) end;
  PFields69=^TFields69;
  TFields70=record case byte of 0: (Val16: byte) end; PFields70=^TFields70;
  TFields71=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer) end; PFields71=^TFields71;
  TFields72=record case byte of 0: (Buf212: array[0..47] of byte; Total18: longint); 1: (Buf213: array[0..2] of byte;
Val29: byte); 2: (Buf214: array[0..3] of byte; Val30: byte) end; PFields72=^TFields72;
  TFields73=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields73=^TFields73;
  TFields74=record case byte of 0: (Buf212: array[0..29] of byte; Num16: word); 1: (Buf213: array[0..15] of byte;
Val31: byte); 2: (Buf214: array[0..2] of byte; Temp6: shortint); 3: (Buf215: array[0..47] of byte; Total18: longint) end;
  PFields74=^TFields74;
  TFields75=record case byte of 0: (Val19: byte) end; PFields75=^TFields75;
  TFields76=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer) end; PFields76=^TFields76;
  TFields77=record case byte of 0: (Buf212: array[0..711] of byte; Val32: byte); 1: (Buf213: array[0..712] of byte;
Val33: byte); 2: (Buf214: array[0..716] of byte; Val34: byte); 3: (Buf215: array[0..715] of byte; Val35: byte); 4: (
  Buf217: array[0..714] of byte; Val36: byte); 5: (Buf218: array[0..713] of byte; Val37: byte); 6: (Buf223: array[0..27]
  of byte;
 Num17: word); 7: (Buf224: array[0..704] of byte; Buf225: array[0..1] of byte); 8: (Buf226: array[0..710] of byte;
  Buf227: array[0..1] of byte); 9: (Buf228: array[0..25] of byte; Num18: word); 10: (Buf229: array[0..47] of byte;
Total18: longint); 11: (Buf230: array[0..2] of byte; Val29: byte); 12: (Buf231: array[0..13] of byte; Val38: byte); 13: (
  Buf232: array[0..3] of byte; Val30: byte); 14: (Buf233: array[0..15] of byte; Val31: byte) end; PFields77=^TFields77;
  TFields78=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer) end; PFields78=^TFields78;
  TFields79=record case byte of 0: (Buf212: array[0..47] of byte; Total18: longint); 1: (Buf213: array[0..2] of byte;
Val29: byte); 2: (Buf214: array[0..206] of byte; Val39: byte); 3: (Buf215: array[0..3] of byte; Val30: byte); 4: (
  Buf217: array[0..15] of byte; Val31: byte); 5: (Buf218: array[0..210] of byte; Val40: byte) end; PFields79=^TFields79;
  TFields80=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields80=^TFields80;
  TFields81=record case byte of 0: (Buf212: array[0..27] of byte; Num17: word); 1: (Buf213: array[0..704] of byte;
  Buf225: array[0..1] of byte); 2: (Buf214: array[0..710] of byte; Buf227: array[0..1] of byte) end;
  PFields81=^TFields81;
  TFields82=record case byte of 0: (Val19: byte) end; PFields82=^TFields82;
  TFields83=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields83=^TFields83;
  TFields84=record case byte of 0: (Buf212: array[0..705] of byte; Val41: byte); 1: (Buf213: array[0..706] of byte;
Val42: byte); 2: (Buf214: array[0..697] of byte; Val24: byte); 3: (Buf215: array[0..19] of byte; Num14: word); 4: (
  Buf217: array[0..195] of byte; Val20: byte); 5: (Buf218: array[0..63] of byte; Addr3: pointer); 6: (Buf223:
  array[0..697] of
byte; Temp5: TByteArray8); 7: (Buf224: array[0..195] of byte; Temp4: string); 8: (Buf226: array[0..704] of byte;
  Buf225: array[0..1] of byte); 9: (Buf228: array[0..27] of byte; Num17: word) end; PFields84=^TFields84;
  TFields85=record case byte of 0: (Val19: byte) end; PFields85=^TFields85;
  TFields86=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields86=^TFields86;
  TFields87=record case byte of 0: (Buf212: array[0..63] of byte; Total12: longint) end; PFields87=^TFields87;
  TFields88=record case byte of 0: (Val19: byte) end; PFields88=^TFields88;
  TFields89=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields89=^TFields89;
  TFields90=record case byte of 0: (Buf212: array[0..63] of byte; Total12: longint) end; PFields90=^TFields90;
  TFields91=record case byte of 0: (Val19: byte) end; PFields91=^TFields91;
  TFields92=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields92=^TFields92;
  TFields93=record case byte of 0: (Buf212: array[0..63] of byte; Total12: longint) end; PFields93=^TFields93;
  TFields94=record case byte of 0: (Val19: byte) end; PFields94=^TFields94;
  TFields95=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields95=^TFields95;
  TFields96=record case byte of 0: (Buf212: array[0..63] of byte; Total12: longint) end; PFields96=^TFields96;
  TFields97=record case byte of 0: (Buf216: array[0..42] of byte; Val43: byte); 1: (Buf219: array[0..42] of byte;
  Buf234: array[0..1] of byte) end; PFields97=^TFields97;
  TFields98=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields98=^TFields98;
  TFields99=record case byte of 0: (Buf212: array[0..63] of byte; Total12: longint); 1: (Buf213: array[0..13] of byte;
Val38: byte); 2: (Buf214: array[0..27] of byte; Num17: word); 3: (Buf215: array[0..451] of byte; Temp7: TStr3); 4: (
  Buf217: array[0..15] of byte; Val31: byte); 5: (Buf218: array[0..2] of byte; Temp6: shortint) end;
  PFields99=^TFields99;
  TFields100=record case byte of 0: (Val19: byte) end; PFields100=^TFields100;
  TFields101=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields101=^TFields101;
  TFields102=record case byte of 0: (Buf212: array[0..63] of byte; Total12: longint) end; PFields102=^TFields102;
  TFields103=record case byte of 0: (Buf216: array[0..42] of byte; Val43: byte); 1: (Buf219: array[0..42] of byte;
  Buf234: array[0..1] of byte) end; PFields103=^TFields103;
  TFields104=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields104=^TFields104;
  TFields105=record case byte of 0: (Buf212: array[0..25] of byte; Num18: word); 1: (Buf213: array[0..63] of byte;
Total12: longint) end; PFields105=^TFields105;
  TFields106=record case byte of 0: (Val19: byte) end; PFields106=^TFields106;
  TFields107=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields107=^TFields107;
  TFields108=record case byte of 0: (Buf212: array[0..196] of byte; Val44: byte); 1: (Buf213: array[0..195] of byte;
Val20: byte); 2: (Buf214: array[0..195] of byte; Temp4: string); 3: (Buf215: array[0..197] of byte; Val45: byte); 4: (
  Buf217: array[0..16] of byte; Val46: byte); 5: (Buf218: array[0..198] of byte; Val47: byte); 6: (Buf223: array[0..195]
  of byte;
  Buf235: array[0..1] of byte); 7: (Val48: byte); 8: (Buf226: array[0..200] of byte; Val49: byte); 9: (Buf228:
  array[0..201] of
byte; Val50: byte); 10: (Buf229: array[0..451] of byte; Temp7: TStr3); 11: (Buf230: array[0..27] of byte; Num17: word)
  end;
  PFields108=^TFields108;
  TFields109=record case byte of 0: (Buf216: array[0..63] of byte; Buf236: array[0..1] of byte); 1: (Buf219: array[0..63]
of byte; Val51: byte); 2: (Buf220: array[0..11] of byte; Num19: word) end; PFields109=^TFields109;
  TFields110=record case byte of 0: (Buf190: array[0..12] of byte; Total19: longint); 1: (Buf191: array[0..3] of byte;
Val11: byte); 2: (Buf192: array[0..3] of byte; Total20: longint); 3: (Val52: byte); 4: (Total17: longint) end;
  PFields110=^TFields110;
  TFields111=record case byte of 0: (Buf212: array[0..3] of byte; Addr4: pointer); 1: (Addr5: pointer); 2: (Buf214:
  array[0..12]
of byte; Val53: byte); 3: (Buf215: array[0..12] of byte; Total21: longint); 4: (Buf217: array[0..17] of byte; Val21:
  byte); 5: (
  Buf218: array[0..10] of byte; Num20: word) end; PFields111=^TFields111;
  TFields112=record case byte of 0: (Buf216: array[0..535] of byte; Val54: byte) end; PFields112=^TFields112;
  TFields113=record case byte of 0: (Buf237: array[0..63] of byte; Val55: byte); 1: (Buf238: array[0..394] of byte;
Val56: byte); 2: (Buf239: array[0..906] of byte; Val57: byte); 3: (Buf240: array[0..650] of byte; Val58: byte); 4: (
  Buf241: array[0..21] of byte; Total22: longint); 5: (Buf242: array[0..25] of byte; Total23: longint); 6: (Val59: byte)
  end;
  PFields113=^TFields113;
  TFields114=record case byte of 0: (Val52: byte); 1: (Buf191: array[0..12] of byte; Total19: longint); 2: (Buf192:
  array[0..12]
of byte; Val6: byte); 3: (Buf193: array[0..3] of byte; Val11: byte) end; PFields114=^TFields114;
  TFields115=record case byte of 0: (Buf190: array[0..17] of byte; Temp8: string) end; PFields115=^TFields115;
  TFields116=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer) end; PFields116=^TFields116;
  TFields117=record case byte of 0: (Buf212: array[0..656] of byte; Temp9: TStr40) end; PFields117=^TFields117;
  TFields118=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields118=^TFields118;
  TFields119=record case byte of 0: (Buf212: array[0..63] of byte; Addr3: pointer); 1: (Buf213: array[0..29] of byte;
Num16: word); 2: (Buf214: array[0..63] of byte; Total12: longint) end; PFields119=^TFields119;
  TFields120=record case byte of 0: (Val19: byte) end; PFields120=^TFields120;
  TFields121=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields121=^TFields121;
  TFields122=record case byte of 0: (Buf212: array[0..63] of byte; Total12: longint) end; PFields122=^TFields122;
  TFields123=record case byte of 0: (Val19: byte) end; PFields123=^TFields123;
  TFields124=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields124=^TFields124;
  TFields125=record case byte of 0: (Buf212: array[0..63] of byte; Total12: longint); 1: (Buf213: array[0..29] of byte;
Num16: word) end; PFields125=^TFields125;
  TFields126=record case byte of 0: (Buf216: array[0..21] of byte; Total15: longint) end; PFields126=^TFields126;
  TFields127=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields127=^TFields127;
  TFields128=record case byte of 0: (Buf212: array[0..535] of byte; Temp10: TStr79); 1: (Buf213: array[0..67] of byte;
Temp3: file); 2: (Buf214: array[0..535] of byte; Temp11: string); 3: (Buf215: array[0..455] of byte; Val60: byte) end;
  PFields128=^TFields128;
  TFields129=record case byte of 0: (Val19: byte) end; PFields129=^TFields129;
  TFields130=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer); 2: (
  Buf192: array[0..273] of byte; Temp12: text) end; PFields130=^TFields130;
  TFields131=record case byte of 0: (Buf212: array[0..9] of byte; Val61: byte); 1: (Buf213: array[0..67] of byte; Temp3:
  file);
 2: (Buf214: array[0..535] of byte; Temp11: string); 3: (Buf215: array[0..63] of byte; Total12: longint); 4: (
  Buf217: array[0..519] of byte; Val62: byte); 5: (Buf218: array[0..7] of byte; Val63: byte); 6: (Buf223: array[0..523]
  of byte;
Num21: word); 7: (Buf224: array[0..13] of byte; Val38: byte) end; PFields131=^TFields131;
  TFields132=record case byte of 0: (Buf216: array[0..0] of byte; Val28: byte); 1: (Buf219: array[0..265] of byte;
Val64: byte); 2: (Buf220: array[0..15] of byte; Num15: word); 3: (Buf221: array[0..21] of byte; Total15: longint) end;
  PFields132=^TFields132;
  TFields133=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer); 2: (Buf192:
  array[0..16]
of byte; Val65: byte) end; PFields133=^TFields133;
  TFields134=record case byte of 0: (Buf243: array[0..3] of byte; Addr6: pointer); 1: (Addr7: pointer); 2: (
  Buf244: array[0..16] of byte; Temp13: shortint); 3: (Buf245: array[0..16] of byte; Val66: byte); 4: (Buf246:
  array[0..8] of
byte; Num22: word); 5: (Buf247: array[0..12] of byte; Addr8: pointer); 6: (Buf248: array[0..17] of byte; Val67: byte); 7:
  (
  Buf249: array[0..17] of byte; Temp14: string); 8: (Buf250: array[0..12] of byte; Total24: longint); 9: (
  Buf251: array[0..273] of byte; Temp15: text); 10: (Buf252: array[0..7] of byte; Val68: byte); 11: (Buf253: array[0..8]
  of
byte; Idx: integer); 12: (Buf254: array[0..10] of byte; Idx2: integer) end; PFields134=^TFields134;
  TFields135=record case byte of 0: (Buf255: array[0..63] of byte; Total25: longint); 1: (Buf256: array[0..63] of byte;
Addr9: pointer); 2: (Val69: byte); 3: (Buf257: array[0..23] of byte; Num23: word); 4: (Buf258: array[0..697] of byte;
Temp16: TByteArray8); 5: (Buf259: array[0..9] of byte; Val70: byte); 6: (Buf260: array[0..31] of byte; Num24: word); 7: (
  Buf261: array[0..455] of byte; Val71: byte); 8: (Buf262: array[0..487] of byte; Num25: word); 9: (Buf263: array[0..67]
  of
byte; Temp17: file); 10: (Buf264: array[0..519] of byte; Val72: byte); 11: (Buf265: array[0..7] of byte; Val73: byte);
12: (Buf266: array[0..523] of byte; Num26: word); 13: (Buf267: array[0..13] of byte; Val74: byte); 14: (
  Buf268: array[0..12] of byte; Val75: byte); 15: (Buf269: array[0..656] of byte; Temp18: string); 16: (
  Buf270: array[0..697] of byte; Val76: byte); 17: (Buf271: array[0..41] of byte; Idx3: integer); 18: (
  Buf272: array[0..4] of byte; Val77: byte); 19: (Buf273: array[0..195] of byte; Temp19: string); 20: (
  Buf274: array[0..451] of byte; Temp20: string); 21: (Buf275: array[0..19] of byte; Num27: word); 22: (
  Buf276: array[0..195] of byte; Val78: byte); 23: (Buf277: array[0..21] of byte; Num28: word); 24: (Buf278: array[0..59]
of byte; Addr10: pointer); 25: (Buf279: array[0..35] of byte; Val79: byte); 26: (Buf280: array[0..35] of byte;
Num29: word); 27: (Buf281: array[0..29] of byte; Num30: word); 28: (Buf282: array[0..519] of byte; Total26: longint);
29: (Buf283: array[0..39] of byte; Num31: word); 30: (Buf284: array[0..16] of byte; Val80: byte); 31: (
  Buf285: array[0..196] of byte; Val81: byte) end; PFields135=^TFields135;
  TFields136=record case byte of 0: (Buf286: array[0..9] of byte; Num32: word); 1: (Buf287: array[0..41] of byte;
Val82: byte); 2: (Buf288: array[0..386] of byte; Temp21: TByteArray8); 3: (Buf289: array[0..386] of byte; Val83: byte);
  4: (
  Buf290: array[0..345] of byte; Val84: byte); 5: (Buf291: array[0..185] of byte; Val85: byte); 6: (Buf292: array[0..265]
  of
byte; Val86: byte); 7: (Buf293: array[0..345] of byte; Temp22: string); 8: (Buf294: array[0..185] of byte;
Temp23: string); 9: (Buf295: array[0..3] of byte; Num33: word); 10: (Buf296: array[0..0] of byte; Val87: byte); 11: (
  Buf297: array[0..17] of byte; Num34: word); 12: (Buf298: array[0..19] of byte; Num35: word); 13: (Buf299: array[0..15]
of byte; Num36: word); 14: (Buf300: array[0..11] of byte; Num37: word); 15: (Buf301: array[0..7] of byte; Num38: word);
16: (Buf302: array[0..42] of byte; Temp24: TStr20); 17: (Buf303: array[0..42] of byte; Temp25: string); 18: (
  Buf304: array[0..1] of byte; Num39: word); 19: (Buf305: array[0..5] of byte; Num40: word); 20: (Buf306: array[0..63] of
byte; Temp26: TStr20); 21: (Buf307: array[0..265] of byte; Temp27: string); 22: (Buf308: array[0..21] of byte;
Total27: longint); 23: (Buf309: array[0..25] of byte; Total28: longint); 24: (Buf310: array[0..15] of byte;
Idx4: integer) end; PFields136=^TFields136;
  TFields137=record case byte of 0: (Buf212: array[0..63] of byte; Total12: longint); 1: (Buf213: array[0..195] of byte;
Temp4: string); 2: (Buf214: array[0..17] of byte; Val21: byte); 3: (Buf215: array[0..195] of byte; Val20: byte); 4: (
  Buf217: array[0..31] of byte; Num41: word); 5: (Buf218: array[0..18] of byte; Val22: byte); 6: (Buf223: array[0..4] of
  byte;
Val88: byte) end; PFields137=^TFields137;
  TFields138=record case byte of 0: (Val19: byte) end; PFields138=^TFields138;
  TFields139=record case byte of 0: (Buf237: array[0..3] of byte; Addr11: pointer); 1: (Addr12: pointer) end;
  PFields139=^TFields139;
  TFields140=record case byte of 0: (Buf311: array[0..67] of byte; Temp28: file); 1: (Buf312: array[0..35] of byte;
Num42: word); 2: (Buf313: array[0..59] of byte; Addr13: pointer); 3: (Buf314: array[0..29] of byte; Num43: word); 4: (
  Buf315: array[0..59] of byte; Total29: longint) end; PFields140=^TFields140;
  TFields141=record case byte of 0: (Buf316: array[0..21] of byte; Total30: longint) end; PFields141=^TFields141;
  TFields142=record case byte of 0: (Buf317: array[0..3] of byte; Addr14: pointer); 1: (Addr15: pointer) end;
  PFields142=^TFields142;
  TFields143=record case byte of 0: (Buf318: array[0..63] of byte; Total31: longint); 1: (Buf319: array[0..63] of byte;
Addr16: pointer) end; PFields143=^TFields143;
  TFields144=record case byte of 0: (Val89: byte) end; PFields144=^TFields144;
  TFields145=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer); 2: (Buf192:
  array[0..16]
of byte; Val65: byte) end; PFields145=^TFields145;
  TFields146=record case byte of 0: (Buf212: array[0..63] of byte; Total12: longint); 1: (Buf213: array[0..455] of byte;
Val60: byte); 2: (Buf214: array[0..10] of byte; Val26: byte); 3: (Buf215: array[0..615] of byte; Val14: byte); 4: (
  Buf217: array[0..615] of byte; Temp2: string) end; PFields146=^TFields146;
  TFields147=record case byte of 0: (Buf216: array[0..9] of byte; Num44: word); 1: (Buf219: array[0..11] of byte; Num19:
  word);
2: (Buf220: array[0..37] of byte; Total32: longint); 3: (Buf221: array[0..29] of byte; Total33: longint); 4: (Buf222:
  array[0..41] of
byte; Val17: byte) end; PFields147=^TFields147;
  TFields148=record case byte of 0: (Buf190: array[0..3] of byte; Val11: byte); 1: (Buf191: array[0..3] of byte;
Total20: longint); 2: (Val52: byte); 3: (Total17: longint) end; PFields148=^TFields148;
  TFields149=record case byte of 0: (Buf212: array[0..3] of byte; Addr4: pointer); 1: (Addr5: pointer); 2: (Buf214:
  array[0..9]
of byte; Val61: byte); 3: (Buf215: array[0..11] of byte; Val25: byte); 4: (Buf217: array[0..7] of byte; Val63: byte); 5: (
  Buf218: array[0..8] of byte; Val23: byte); 6: (Buf223: array[0..12] of byte; Val53: byte) end; PFields149=^TFields149;
  TFields150=record case byte of 0: (Buf216: array[0..455] of byte; Val90: byte); 1: (Buf219: array[0..519] of byte;
Val91: byte); 2: (Buf220: array[0..33] of byte; Num45: word) end; PFields150=^TFields150;
  TFields151=record case byte of 0: (Buf237: array[0..15] of byte; Num46: word); 1: (Val59: byte) end;
  PFields151=^TFields151;
  TFields152=record case byte of 0: (Val52: byte); 1: (Buf191: array[0..3] of byte; Val11: byte) end;
  PFields152=^TFields152;
  TFields153=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields153=^TFields153;
  TFields154=record case byte of 0: (Buf212: array[0..615] of byte; Val14: byte); 1: (Buf213: array[0..615] of byte;
Temp2: string); 2: (Buf214: array[0..10] of byte; Val26: byte); 3: (Buf215: array[0..63] of byte; Total12: longint); 4: (
  Buf217: array[0..14] of byte; Val92: byte) end; PFields154=^TFields154;
  TFields155=record case byte of 0: (Buf216: array[0..41] of byte; Val17: byte); 1: (Buf219: array[0..42] of byte;
Temp29: string) end; PFields155=^TFields155;
  TFields156=record case byte of 0: (Buf190: array[0..43] of byte; Num8: word) end; PFields156=^TFields156;
  TFields157=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer) end; PFields157=^TFields157;
  TFields158=record case byte of 0: (Buf212: array[0..14] of byte; Val92: byte) end; PFields158=^TFields158;
  TFields159=record case byte of 0: (Buf190: array[0..7] of byte; Val93: byte) end; PFields159=^TFields159;
  TFields160=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields160=^TFields160;
  TFields161=record case byte of 0: (Buf212: array[0..67] of byte; Temp3: file); 1: (Buf213: array[0..59] of byte;
Addr17: pointer); 2: (Buf214: array[0..33] of byte; Num47: word); 3: (Buf215: array[0..63] of byte; Total12: longint) end;
  PFields161=^TFields161;
  TFields162=record case byte of 0: (Val19: byte) end; PFields162=^TFields162;
  TFields163=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields163=^TFields163;
  TFields164=record case byte of 0: (Buf212: array[0..33] of byte; Num47: word); 1: (Buf213: array[0..59] of byte;
Total34: longint) end; PFields164=^TFields164;
  TFields165=record case byte of 0: (Buf216: array[0..41] of byte; Val17: byte) end; PFields165=^TFields165;
  TFields166=record case byte of 0: (Buf237: array[0..3] of byte; Addr11: pointer); 1: (Addr12: pointer); 2: (Buf239:
  array[0..9]
of byte; Val94: byte) end; PFields166=^TFields166;
  TFields167=record case byte of 0: (Buf311: array[0..63] of byte; Total35: longint); 1: (Buf312: array[0..697] of byte;
Val95: byte); 2: (Buf313: array[0..19] of byte; Num48: word); 3: (Buf314: array[0..697] of byte; Temp30: TByteArray8) end;
  PFields167=^TFields167;
  TFields168=record case byte of 0: (Buf316: array[0..21] of byte; Total30: longint) end; PFields168=^TFields168;
  TFields169=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields169=^TFields169;
  TFields170=record case byte of 0: (Buf212: array[0..455] of byte; Val60: byte); 1: (Buf213: array[0..67] of byte;
Temp3: file) end; PFields170=^TFields170;
  TFields171=record case byte of 0: (Buf216: array[0..42] of byte; Temp29: string) end; PFields171=^TFields171;
  TFields172=record case byte of 0: (Buf237: array[0..9] of byte; Temp31: TStr20); 1: (Buf238: array[0..5] of byte;
Total36: longint) end; PFields172=^TFields172;
  TFields173=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer) end;
  PFields173=^TFields173;
  TFields174=record case byte of 0: (Buf212: array[0..67] of byte; Temp3: file) end; PFields174=^TFields174;
  TFields175=record case byte of 0: (Val19: byte) end; PFields175=^TFields175;
  TFields176=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer); 2: (Buf192:
  array[0..11]
of byte; Val13: byte) end; PFields176=^TFields176;
  TFields177=record case byte of 0: (Buf243: array[0..3] of byte; Addr6: pointer); 1: (Addr7: pointer); 2: (
  Buf244: array[0..11] of byte; Temp32: shortint); 3: (Buf245: array[0..11] of byte; Val96: byte); 4: (Buf246:
  array[0..8] of
byte; Val97: byte); 5: (Buf247: array[0..9] of byte; Val98: byte); 6: (Buf248: array[0..10] of byte; Val99: byte); 7: (
  Buf249: array[0..7] of byte; Val68: byte) end; PFields177=^TFields177;
  TFields178=record case byte of 0: (Buf255: array[0..63] of byte; Addr9: pointer); 1: (Val69: byte); 2: (
  Buf320: array[0..23] of byte; Num23: word); 3: (Buf257: array[0..697] of byte; Val76: byte); 4: (Buf258: array[0..19] of
byte; Num27: word); 5: (Buf259: array[0..697] of byte; Temp16: TByteArray8); 6: (Buf260: array[0..63] of byte; Total25:
  longint);
7: (Buf261: array[0..33] of byte; Num49: word); 8: (Buf262: array[0..195] of byte; Val78: byte); 9: (Buf263: array[0..45]
  of
byte; Num50: word); 10: (Buf264: array[0..535] of byte; Val100: byte); 11: (Buf265: array[0..6] of byte; Val101: byte);
12: (Buf266: array[0..12] of byte; Val75: byte); 13: (Buf267: array[0..195] of byte; Temp19: string); 14: (
  Buf268: array[0..45] of byte; Idx5: integer); 15: (Buf269: array[0..43] of byte; Idx6: integer); 16: (
  Buf270: array[0..0] of byte; Val102: byte); 17: (Buf271: array[0..4] of byte; Val77: byte); 18: (Buf272: array[0..451]
  of
byte; Temp20: string); 19: (Buf273: array[0..37] of byte; Num51: word); 20: (Buf274: array[0..519] of byte;
Val72: byte); 21: (Buf275: array[0..2] of byte; Val103: byte); 22: (Buf276: array[0..523] of byte; Num26: word); 23: (
  Buf277: array[0..67] of byte; Temp17: file); 24: (Buf278: array[0..1] of byte; Val104: byte); 25: (Buf279: array[0..16]
  of
byte; Val80: byte); 26: (Buf280: array[0..196] of byte; Val81: byte); 27: (Buf281: array[0..31] of byte; Num24: word)
end; PFields178=^TFields178;
  TFields179=record case byte of 0: (Buf286: array[0..9] of byte; Num32: word); 1: (Buf287: array[0..41] of byte;
Val82: byte); 2: (Buf288: array[0..386] of byte; Temp21: TByteArray8); 3: (Buf289: array[0..386] of byte; Val83: byte);
  4: (
  Buf290: array[0..15] of byte; Num36: word); 5: (Buf291: array[0..21] of byte; Total27: longint); 6: (Buf292:
  array[0..63] of
byte; Val105: byte); 7: (Buf293: array[0..345] of byte; Val84: byte); 8: (Buf294: array[0..185] of byte; Val85: byte);
9: (Buf295: array[0..7] of byte; Num38: word); 10: (Buf296: array[0..11] of byte; Num37: word); 11: (Buf297: array[0..63]
  of
byte; Temp33: string); 12: (Buf298: array[0..185] of byte; Temp23: string); 13: (Buf299: array[0..63] of byte;
Temp26: TStr20) end; PFields179=^TFields179;
  TFields180=record case byte of 0: (Buf321: array[0..3] of byte; Num52: word) end; PFields180=^TFields180;
  TFields181=record case byte of 0: (Buf322: array[0..3] of byte; Num53: word) end; PFields181=^TFields181;
  TFields182=record case byte of 0: (Buf323: array[0..3] of byte; Num54: word) end; PFields182=^TFields182;
  TFields183=record case byte of 0: (Buf212: array[0..63] of byte; Total12: longint); 1: (Buf213: array[0..195] of byte;
Temp4: string); 2: (Buf214: array[0..17] of byte; Val21: byte); 3: (Buf215: array[0..195] of byte; Val20: byte); 4: (
  Buf217: array[0..31] of byte; Num41: word); 5: (Buf218: array[0..18] of byte; Val22: byte); 6: (Buf223: array[0..4] of
  byte;
Val88: byte) end; PFields183=^TFields183;
  TFields184=record case byte of 0: (Val19: byte) end; PFields184=^TFields184;
  TFields185=record case byte of 0: (Buf237: array[0..3] of byte; Addr11: pointer); 1: (Addr12: pointer) end;
  PFields185=^TFields185;
  TFields186=record case byte of 0: (Buf311: array[0..455] of byte; Val106: byte); 1: (Buf312: array[0..461] of byte;
Total37: longint); 2: (Buf313: array[0..465] of byte; Temp34: TStr20); 3: (Buf314: array[0..487] of byte; Num55: word);
  4: (
  Buf315: array[0..489] of byte; Total38: longint); 5: (Buf324: array[0..67] of byte; Temp28: file) end;
  PFields186=^TFields186;
  TFields187=record case byte of 0: (Buf316: array[0..15] of byte; Num56: word); 1: (Buf325: array[0..63] of byte;
Temp35: string); 2: (Buf326: array[0..185] of byte; Temp36: TStr79); 3: (Buf327: array[0..185] of byte; Temp37: string)
  end;
 PFields187=^TFields187;
  TFields188=record case byte of 0: (Buf317: array[0..3] of byte; Addr14: pointer); 1: (Addr15: pointer) end;
  PFields188=^TFields188;
  TFields189=record case byte of 0: (Buf318: array[0..487] of byte; Num57: word); 1: (Buf319: array[0..519] of byte;
Total39: longint); 2: (Buf328: array[0..519] of byte; Val107: byte) end; PFields189=^TFields189;
  TFields190=record case byte of 0: (Buf329: array[0..21] of byte; Total40: longint); 1: (Buf330: array[0..15] of byte;
Num58: word) end; PFields190=^TFields190;
  TFields191=record case byte of 0: (Buf190: array[0..3] of byte; Addr: pointer); 1: (Addr2: pointer); 2: (Buf192:
  array[0..11]
of byte; Val13: byte); 3: (Buf193: array[0..12] of byte; Val6: byte) end; PFields191=^TFields191;
  TFields192=record case byte of 0: (Buf212: array[0..63] of byte; Total12: longint); 1: (Buf213: array[0..10] of byte;
Val26: byte); 2: (Buf214: array[0..615] of byte; Val14: byte); 3: (Buf215: array[0..615] of byte; Temp2: string); 4: (
  Buf217: array[0..14] of byte; Val92: byte); 5: (Buf218: array[0..27] of byte; Num17: word); 6: (Buf223: array[0..25] of
  byte;
Num18: word) end; PFields192=^TFields192;
  TFields193=record case byte of 0: (Buf216: array[0..9] of byte; Num44: word); 1: (Buf219: array[0..41] of byte; Val17:
  byte);
 2: (Buf220: array[0..42] of byte; Temp29: string) end; PFields193=^TFields193;
var
  FaxScanTimesBuffer: array[0..1] of array[0..1] of byte absolute FaxScanTimes;
  FaxScanCodesBuffer: array[0..1] of array[0..1] of byte absolute FaxScanCodes;
  FaxRateTextBuffer: array[0..1] of TStr3 absolute FaxRateText;
  FaxRateTailBuffer: array[0..1] of word absolute FaxRateTail;
  FaxOptionsText: string absolute FaxOptions;
  FaxSignatureView: TCharArray6 absolute FaxSignature;
  FaxCAddrView: THandler absolute FaxCAddr;
  FaxCAddr2View: TCallBack8 absolute FaxCAddr2;
  InfoAddrView: TCallBack absolute InfoAddr;
  UIAddr2View: TCallBack2 absolute UIAddr2;
  UIAddr3View: TCallBack3 absolute UIAddr3;
  FaxCAddr3View: TCallBack9 absolute FaxCAddr3;
{ Flag is set. }
function FlagIsSet(Flags, FlagMask: word): byte; inline($5A/$58/$21/$D0/$74/$02/$B0/$01);
{ Call the fax modem. }
function RunFaxClass(Arg: byte): byte; assembler;
asm
    mov dl,Arg
    xor ax,ax
    mov cx,8
  @ShiftRightA: shr dl,1
    rcl al,1
    loop @ShiftRightA
end;
{ Check the result of the port operation. }
procedure FaxClassSetStatus(var Arg; Arg2: longint);
begin
  if TryGetMem(Arg, 718)=0 then begin
    SetPortStatus(8);
  end else begin
    with PFields(pointer(Arg))^ do begin
      if TryGetMem(Val2, 4096)=0 then begin
        SetPortStatus(8);
        FreeFaxClass(Arg);
      end else begin
        Total8 := Arg2;
        Val3 := 1;
        Val4 := 0;
        Val5 := 0;
        Num6 := FaxCNum5;
        Num7 := 9600;
        Val6 := 48;
        Num8 := 1;
        Num9 := 0;
        Num10 := FaxSNum;
        Num11 := FaxCNum6;
        Num12 := FaxQNum4;
        Val7 := 0;
        Val8 := 48;
        Total9 := 0;
        Val9 := 0;
        Val10 := 0;
        Val11 := 0;
        Val12 := 0;
        Val13 := 0;
        Total10 := 0;
      end;
    end;
  end;
end;
{ Free fax class. }
procedure FreeFaxClass(var Arg);
var
  Arg8: array[1..4] of byte;
begin
  ReleaseMem(PField4(longint(Arg))^.v, 4096);
  ReleaseMem(Arg, 718);
end;
{ Set the fax modem. }
procedure SetFaxClass(Arg: pointer; Arg2: string);
begin
  with PFields2(Arg)^ do begin
    with PFields3(Addr)^ do begin
      Temp := UpperText(Arg2);
      if (Val14<>0) and (Val15<>65) then begin
        Temp := 'AT'+Temp2;
      end;
    end;
  end;
end;
{ Return the fax modem. }
function GetFaxClass(Arg: pointer; Arg2: byte): byte;
var
  Val108: byte;
  Val109: byte absolute Val108;
  Val110: byte;
  Val111: byte absolute Val110;
begin
  with PFields4(Arg)^ do begin
    with PFields5(Addr)^ do begin
      with PFields6(Addr2)^ do begin
        if Arg2=1 then begin
          if FaxClassFindText4(Arg, Val109, Val111, 0)<>0 then begin
            if Val111<>0 then begin
              Val17 := 3;
            end else begin
              if Val109<>0 then begin
                Val17 := 2;
              end else begin
                Val17 := 0;
              end;
            end;
          end else begin
            Val17 := 0;
          end;
        end else begin
          Val17 := Arg2;
        end;
        GetFaxClass := Val17;
      end;
    end;
  end;
end;
{ Set the fax modem. }
procedure SetFaxClass2(Arg: pointer; Arg2: longint; Arg3: longint);
var
  Val112: byte;
  Val113: byte absolute Val112;
  Val108: byte;
  Val109: byte absolute Val108;
  Val110: byte;
  Val111: byte absolute Val110;
begin
  with PFields7(Arg)^ do begin
    with PFields8(Addr)^ do begin
      with PFields9(Addr2)^ do begin
        Total11 := Arg2;
        if Arg3=0 then begin
          FaxCAddrView(Total12, @Val18, @Val113, @Val109, @Val111, 0);
        end else begin
          Total13 := Arg3;
        end;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
function FaxClassSetStatus2(Arg: pointer): byte;
begin
  with PFields10(Arg)^ do begin
    with PFields11(Addr)^ do begin
      with PFields12(Addr2)^ do begin
        if (PFieldAt121(Total12)^.v)<>0 then begin
          SetPortStatus(2926);
          FaxClassSetStatus2 := 1;
        end else begin
          FaxClassSetStatus2 := 0;
        end;
      end;
    end;
  end;
end;
{ Read the next block. }
function FaxClassReadBlock(Arg: pointer; Arg2: word): word;
var
  Buf331: array[1..2] of byte;
  Num59: word absolute Buf331;
  Val114: array[1..4] of byte;
  Total41: longint absolute Val114;
  Buf332: array[1..2] of byte;
  Num60: word absolute Buf332;
  Buf333: array[1..16] of byte;
  Val115: byte absolute Buf333;
  Total42: longint absolute Buf333;
begin
  with PFields13(Arg)^ do begin
    with PFields14(Addr)^ do begin
      with PFields15(Addr2)^ do begin
        FaxClassReadBlock := 65535;
        if (Arg2=0) or (Arg2>Num13) then begin
        end else begin
          seek(Temp3, Total14);
          Num60 := ioresult;
          if Num60<>0 then begin
            FaxClassReadBlock := Num60;
          end else begin
            if Arg2>1 then begin
              for Num59 := 1 to Arg2 - 1 do begin
                blockread(Temp3, Val115, 16);                           { Read the next block. }
                Num60 := ioresult;
                if Num60<>0 then begin
                  FaxClassReadBlock := Num60;
                  exit;
                end;
                Total41 := filepos(Temp3);
                inc(Total41, Total42);
                seek(Temp3, Total41);
                Num60 := ioresult;
              end;
            end;
            FaxClassReadBlock := Num60;
          end;
        end;
      end;
    end;
  end;
end;
{ Locate the text in the string. }
function FaxClassFindText(Arg: pointer): byte;
begin
  with PFields16(Arg)^ do begin
    with PFields17(Addr)^ do begin
      FaxClassFindText := byte(pos('OK', Temp4)>0);
    end;
  end;
end;
{ Locate the text in the string. }
function FaxClassFindText2(Arg: pointer): byte;
begin
  with PFields18(Arg)^ do begin
    with PFields19(Addr)^ do begin
      FaxClassFindText2 := byte(pos('CONNECT', Temp4)>0);
    end;
  end;
end;
{ Locate the text in the string. }
function FaxClassFindTextCarrier(Arg: pointer): byte;
begin
  with PFields20(Arg)^ do begin
    with PFields21(Addr)^ do begin
      FaxClassFindTextCarrier := byte(pos('CARRIER', Temp4)>0);
    end;
  end;
end;
{ Locate the text in the string. }
function FaxClassFindTextError(Arg: pointer): byte;
begin
  with PFields22(Arg)^ do begin
    with PFields23(Addr)^ do begin
      FaxClassFindTextError := byte(pos('ERROR', Temp4)>0);
    end;
  end;
end;
{ Locate the text in the string. }
function FaxClassFindText3(Arg: pointer): byte;
begin
  with PFields24(Arg)^ do begin
    with PFields25(Addr)^ do begin
      FaxClassFindText3 := byte(pos('FHNG', Temp4)>0);
    end;
  end;
end;
{ Convert the text to a number. }
function FaxClassCopyText(Arg: pointer): word;
var
  Buf334: array[1..22] of byte;
  Temp38: TStr20 absolute Buf334;
  Buf333: array[1..2] of byte;
  Num61: word absolute Buf333;
  Val116: byte;
  Val117: byte absolute Val116;
  Buf335: array[1..3] of byte;
  Idx7: integer absolute Buf335;
begin
  with PFields26(Arg)^ do begin
    with PFields27(Addr)^ do begin
      Val117 := pos(':', Temp4);
      if Val117<>0 then begin
        Temp38 := copy(Temp4, Val117 + 1, 3);
        Temp38 := ApFaxDeleteText(Temp38);
        Num61 := 0;
        val(Temp38, Num61, Idx7);
        FaxClassCopyText := Num61;
      end else begin
        FaxClassCopyText := 0;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
function FaxClassSetStatus3(Arg: pointer; var Arg2; Arg3: word): byte;
var
  Val108: byte;
  Val109: byte absolute Val108;
begin
  with PFields28(Arg)^ do begin
    with PFields29(Addr)^ do begin
      with PFields30(Addr2)^ do begin
        FaxClassSetStatus3 := 0;
        SetPortStatus(0);
        while UIAddr3View(Total12)<>0 do begin
          InfoAddrView(Total12, @Val109);
          if Val109=13 then begin
            if byte(Arg2)<>0 then begin
              FaxClassSetStatus3 := 1;
              exit;
            end;
          end else begin
            if Val109>=32 then begin
              ApFaxCopyData(Arg2, Arg3, Val109);
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Start the timeout. }
procedure FaxClassStartTimer(Arg: pointer);
begin
  with PFields31(Arg)^ do begin
    with PFields32(Addr)^ do begin
      with PFields33(Addr2)^ do begin
        Val20 := 0;
        Val21 := 0;
        Val22 := 0;
        Val23 := 1;
        NewTimer(Val24, Num14);
      end;
    end;
  end;
end;
{ Process the fax modem. }
procedure ProcessFaxClass(Arg: pointer; Arg2: string);
var
  Buf336: array[1..2] of byte;
  Num62: word absolute Buf336;
begin
  with PFields34(Arg)^ do begin
    with PFields35(Addr)^ do begin
      with PFields36(Addr2)^ do begin
        for Num62 := 1 to TOctetView5(Arg2).v do begin
          Delay(FaxCNum16);
          UIAddr2View(Total12, TOctetView4(Arg2).v[Num62]);
        end;
      end;
    end;
  end;
end;
{ Call the fax modem. }
procedure RunFaxClass2(Arg: pointer; Arg2: string);
var
  Arg8: array[1..2] of byte;
begin
  with PFields37(Arg)^ do begin
    with PFields38(Addr)^ do begin
      with PFields39(Addr2)^ do begin
        Delay(FaxCNum12);
        ProcessFaxClass(Arg, Arg2+#13);
      end;
    end;
  end;
  FaxClassStartTimer(Arg);
end;
{ Call the fax modem. }
procedure RunFaxClass3(Arg: pointer; Arg2: string);
begin
  with PFields40(Arg)^ do begin
    with PFields41(Addr)^ do begin
      with PFields42(Addr2)^ do begin
        Delay(FaxCNum13);
        ProcessFaxClass(Arg, Arg2+#13);
      end;
    end;
  end;
  FaxClassStartTimer(Arg);
end;
{ Call the fax modem. }
procedure RunFaxClass4(Arg: pointer);
begin
  with PFields43(Arg)^ do begin
    with PFields44(Addr)^ do begin
      with PFields45(Addr2)^ do begin
        Delay(FaxCNum13);
        ProcessFaxClass(Arg, 'AT+FRH=3'#13);
        FaxClassStartTimer(Arg);
      end;
    end;
  end;
end;
{ Call the fax modem. }
procedure RunFaxClass5(Arg: pointer);
begin
  with PFields46(Arg)^ do begin
    with PFields47(Addr)^ do begin
      with PFields48(Addr2)^ do begin
        Delay(FaxCNum13);
        ProcessFaxClass(Arg, 'AT+FTH=3'#13);
        FaxClassStartTimer(Arg);
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
function FaxClassSetStatus4(Arg: pointer; Arg2: string): byte;
var
  Buf337: array[1..258] of byte;
  Val118: byte absolute Buf337;
  Val119: byte;
  Val120: byte absolute Val119;
begin
  with PFields49(Arg)^ do begin
    with PFields50(Addr)^ do begin
      with PFields51(Addr2)^ do begin
        FaxClassSetStatus4 := 0;
        RunFaxClass2(Arg, Arg2);
        repeat
          Val120 := 0;
          Val20 := 0;
          repeat
            Val120 := FaxClassSetStatus3(Arg, Val20, 255);
          until (Val120<>0) or (ApComCheckTimer(Addr3, Temp5)<>0);
          if PortStatus<>0 then begin
            exit;
          end;
        until Val20<>0;
        if FaxClassFindTextError(Arg)=0 then begin
          if pos('OK', Temp4)=0 then begin
            Val118 := 0;
            Val120 := 0;
            repeat
              Val120 := FaxClassSetStatus3(Arg, Val118, 255);
            until (Val120<>0) or (ApComCheckTimer(Addr3, Temp5)<>0);
            if PortStatus=2926 then begin
              exit;
            end;
          end;
          FaxClassSetStatus4 := 1;
        end else begin
          FaxClassSetStatus4 := 0;
          SetPortStatus(9950);
        end;
      end;
    end;
  end;
end;
{ Call the fax modem. }
procedure RunFaxClass6(Arg: pointer);
begin
  with PFields52(Arg)^ do begin
    with PFields53(Addr)^ do begin
      with PFields54(Addr2)^ do begin
        FlushInBuffer(Total12);
        FlushOutBuffer(Total12);
        FaxCAddr2View(Total12, 0, 0);
        Delay(FaxCNum9);
        FaxCAddr2View(Total12, 1, 1);
      end;
    end;
  end;
  Delay(FaxCNum9);
end;
{ Set the fax modem. }
procedure SetFaxClass3(Arg: pointer; Arg2: byte);
begin
  with PFields55(Arg)^ do begin
    with PFields56(Addr)^ do begin
      with PFields57(Addr2)^ do begin
        if Arg2<>0 then begin
          if (Total11<>0) and (Val25<>0) then begin
            Delay(FaxCNum17);
            ChangeBaud(Addr3, Total13);
            Val25 := 0;
          end;
        end else begin
          if (Total11<>0) and (Val25=0) then begin
            Delay(FaxCNum17);
            ChangeBaud(Addr3, Total11);
            Val25 := 1;
          end;
        end;
      end;
    end;
  end;
end;
{ Locate the text in the string. }
function FaxClassFindText4(Arg: pointer; var Arg2; var Arg3; Arg4: byte): byte;
var
  Buf331: array[1..3] of byte;
  Idx8: integer absolute Buf331;
  Arg8: array[1..24] of byte;
begin
  with PFields58(Arg)^ do begin
    with PFields59(Addr)^ do begin
      FaxClassFindText4 := 0;
      byte(Arg2) := 0;
      byte(Arg3) := 0;
      SetFaxClass3(Arg, 0);
      if Arg4<>0 then begin
        Idx8 := 0;
        repeat
          RunFaxClass6(Arg);
          inc(Idx8);
          if (Idx8>2) or (FaxClassSetStatus4(Arg, FaxOptionsText)=0) then begin
            exit;
          end;
        until FaxClassFindText(Arg)<>0;
      end;
      if FaxClassSetStatus4(Arg, 'AT+FCLASS=?')=0 then begin
        exit;
      end;
      ApFaxFindText(Temp4);
      byte(Arg2) := byte(pos('1', Temp4)>0);
      byte(Arg3) := byte(pos('2', Temp4)>0);
      FaxClassFindText4 := 1;
    end;
  end;
end;
{ Extract the required part of the string. }
function FaxClassCopyText2(Arg: pointer; var Arg2; var Arg3: openstring; var Arg4: openstring; var Arg5: openstring;
  Arg6: byte): byte;
var
  Val108: byte;
  Val109: byte absolute Val108;
  Val110: byte;
  Val111: byte absolute Val110;
begin
  with PFields60(Arg)^ do begin
    with PFields61(Addr)^ do begin
      FaxClassCopyText2 := 0;
      byte(Arg2) := 48;
      byte(Arg3[0]) := 0;
      byte(Arg4[0]) := 0;
      byte(Arg5[0]) := 0;
      SetFaxClass3(Arg, 0);
      if Arg6<>0 then begin
        RunFaxClass6(Arg);
        if (Val14<>0) and (FaxClassSetStatus4(Arg, Temp2)=0) then begin
          exit;
        end;
        if FaxClassSetStatus4(Arg, FaxOptionsText)=0 then begin
          exit;
        end;
      end;
      Val26 := 1;
      if FaxClassFindText4(Arg, Val109, Val111, 0)<>0 then begin
        if Val111<>0 then begin
          byte(Arg2) := 50;
        end else begin
          if Val109<>0 then begin
            byte(Arg2) := 49;
          end else begin
            exit;
          end;
        end;
        if FaxClassSetStatus4(Arg, 'AT+FMDL?')<>0 then begin
          ApFaxFindText(Temp4);
          Arg3 := copy(Temp4, 1, 60);
        end;
        if FaxClassSetStatus4(Arg, 'AT+FMFR?')<>0 then begin
          ApFaxFindText(Temp4);
          Arg4 := copy(Temp4, 1, 60);
        end;
        if FaxClassSetStatus4(Arg, 'AT+FREV?')<>0 then begin
          ApFaxFindText(Temp4);
          Arg5 := copy(Temp4, 1, 60);
        end;
        FaxClassCopyText2 := 1;
      end;
    end;
  end;
end;
{ Dispatch the fax modem. }
procedure DispatchFaxClass(Arg: pointer; var Arg2; var Arg3);
var
  Val112: byte;
  Val113: byte absolute Val112;
  Val108: byte;
  Val109: byte absolute Val108;
  Val110: byte;
  Val111: byte absolute Val110;
  Arg8: array[1..2] of byte;
begin
  with PFields62(Arg)^ do begin
    with PFields63(Addr)^ do begin
      with PFields64(Addr2)^ do begin
        longint(Arg2) := 0;
        byte(Arg3) := 48;
        if Val17=3 then begin
          SetFaxClass3(Arg, 0);
          Val113 := 53;
          Val111 := 0;
          repeat
            if ((FaxClassSetStatus4(Arg, 'AT+FDIS=0,'+chr(Val113)+',0,0,0,0,0,3'))<>0) and (FaxClassFindText(Arg)<>0)
  then begin
              Val109 := Val113;
              Val111 := 1;
            end;
            dec(Val113);
            if (Val113=49) and (Val111=0) then begin
              Val109 := Val113;
              Val111 := 1;
            end;
          until Val111<>0;
          case Val109 of
            48: begin
              longint(Arg2) := 2400;
            end;
            49: begin
              longint(Arg2) := 4800;
            end;
            50: begin
              longint(Arg2) := 7200;
            end;
            51: begin
              longint(Arg2) := 9600;
            end;
            52: begin
              longint(Arg2) := 12000;
            end;
            53: begin
              longint(Arg2) := 14400;
            end;
          end;
          Val111 := 0;
          if (FaxClassSetStatus4(Arg, 'AT+FDIS=0,0,0,0,0,1,0,3')<>0) and (FaxClassFindText(Arg)<>0) then begin
            byte(Arg3) := 49;
          end else begin
            byte(Arg3) := 48;
          end;
        end;
      end;
    end;
  end;
end;
{ Set the fax modem. }
procedure SetFaxClass4(Arg: pointer; Arg2: longint; Arg3: byte);
var
  Arg8: array[1..4] of byte;
begin
  with PFields65(PPointerAt4(longint(Arg))^.v)^ do begin
    Num7 := TWordView(Arg2).v;
    Val6 := Arg3;
  end;
end;
{ Return the fax modem. }
function GetFaxClass2(Arg: pointer): byte;
var
  Arg8: array[1..8] of byte;
begin
  case PField2(PLongAt4(longint(Arg))^.v)^.v of
    2400: begin
      GetFaxClass2 := 48;
    end;
    4800: begin
      GetFaxClass2 := 49;
    end;
    7200: begin
      GetFaxClass2 := 50;
    end;
    12000: begin
      GetFaxClass2 := 52;
    end;
    14400: begin
      GetFaxClass2 := 53;
    end;
    else begin
      GetFaxClass2 := 51;
    end;
  end;
end;
{ Set the fax modem. }
procedure SetFaxClass5(Arg: pointer; var Arg2; var Arg3; var Arg4; var Arg5);
var
  Val108: array[1..2] of byte;
  Num63: word absolute Val108;
begin
  with PFields66(Arg)^ do begin
    with PFields67(Addr)^ do begin
      with PFields68(Addr2)^ do begin
        if Val27<>0 then begin
          word(Arg2) := Num13;
          if Val28<>0 then begin
            word(Arg3) := 0;
          end else begin
            word(Arg3) := Num15;
          end;
          Num63 := OutBuffUsed(Total12);
          if Num63=1 then begin
            Num63 := 0;
          end;
          longint(Arg4) := Total15 - Num63;
          if longint(Arg4)<0 then begin
            longint(Arg4) := 0;
          end;
          longint(Arg5) := Total16;
        end else begin
          word(Arg2) := 0;
          word(Arg3) := Num15;
          longint(Arg4) := Total15;
          longint(Arg5) := 0;
        end;
      end;
    end;
  end;
end;
{ Return the fax modem. }
function GetFaxClass3(Arg: pointer): TStr20;
begin
  with PFields69(Arg)^ do begin
    with PFields70(Addr)^ do begin
      GetFaxClass3 := PField5(Total17)^.v;
    end;
  end;
end;
{ Set the fax modem. }
procedure SetFaxClass6(Arg: pointer; var Arg2; var Arg3; var Arg4);
begin
  with PFields71(Arg)^ do begin
    with PFields72(Addr)^ do begin
      longint(Arg2) := Total18;
      byte(Arg3) := Val29;
      byte(Arg4) := Val30;
    end;
  end;
end;
{ Return the fax modem. }
function GetFaxClass4(Arg: pointer): word;
var
  Arg8: array[1..8] of byte;
begin
  GetFaxClass4 := PField3(PLongAt4(longint(Arg))^.v)^.v;
end;
{ Set the fax modem. }
procedure SetFaxClass7(Arg: pointer);
begin
  with PFields73(Arg)^ do begin
    with PFields74(Addr)^ do begin
      with PFields75(Addr2)^ do begin
        Num16 := (FaxScanTimesBuffer[Val31][Temp6] * Total18) div 8000;
      end;
    end;
  end;
end;
{ Initialise the work area. }
procedure FaxClassClearBuffer(Arg: pointer; Arg2: byte; Arg3: byte; Arg4: byte);
begin
  with PFields76(Arg)^ do begin
    with PFields77(Addr)^ do begin
      fillchar(Val32, 6, 0);
      Val32 := 1;
      Val33 := 1;
      if Arg2<>0 then begin
        Val34 := byte((Arg3 and 32)=32);
        Val35 := byte((Arg3 and 16)=16);
        case Arg3 and 12 of
          4: begin
            Val36 := 1;
          end;
          12: begin
            Val37 := 1;
            Val36 := 1;
          end;
        end;
        Num17 := 7;
        repeat
          dec(Num17);
        until (Buf225[Num17]<>0) and (Buf227[Num17]<>0) and (FaxRateTailBuffer[Num17]<=Num18);
        Total18 := FaxRateTailBuffer[Num17];
      end else begin
        if (Arg3 and 32)=32 then begin
          Num17 := 14400;
        end else begin
          if (Arg3 and 16)=16 then begin
            Num17 := 12000;
          end else begin
            case Arg3 and 12 of
              0: begin
                Num17 := 1;
              end;
              8: begin
                Num17 := 2;
              end;
              4: begin
                Num17 := 4;
              end;
              else begin
                Num17 := 3;
              end;
            end;
          end;
        end;
        Total18 := FaxRateTailBuffer[Num17];
      end;
      if Arg2<>0 then begin
        Val29 := byte(Val38=49);
      end else begin
        Val29 := byte((Arg3 and 64)=64);
      end;
      Val30 := 0;
      case Arg4 and 112 of
        112: begin
          Val31 := 0;
        end;
        16: begin
          Val31 := 1;
        end;
        96: begin
          Val31 := 2;
        end;
        32: begin
          Val31 := 3;
        end;
        48: begin
          Val31 := 4;
        end;
        0: begin
          Val31 := 5;
        end;
        80: begin
          Val31 := 6;
        end;
        64: begin
          Val31 := 7;
        end;
      end;
      SetFaxClass7(Arg);
    end;
  end;
end;
{ Dispatch the fax modem. }
procedure DispatchFaxClass2(Arg: pointer; Arg2: string);
begin
  with PFields78(Arg)^ do begin
    with PFields79(Addr)^ do begin
      case TOctetView7(Arg2).v of
        48: begin
          Total18 := 2400;
        end;
        49: begin
          Total18 := 4800;
        end;
        50: begin
          Total18 := 7200;
        end;
        52: begin
          Total18 := 12000;
        end;
        53: begin
          Total18 := 14400;
        end;
        else begin
          Total18 := 9600;
        end;
      end;
      Val29 := byte((TOctetView6(Arg2).v)=49);
      case Val39 of
        49, 50: begin
          Val30 := 1;
        end;
        else begin
          Val30 := 0;
        end;
      end;
      Val31 := Val40 - 48;
      SetFaxClass7(Arg);
    end;
  end;
end;
{ Return the fax modem. }
function GetFaxClass5(Arg: pointer): byte;
begin
  with PFields80(Arg)^ do begin
    with PFields81(Addr)^ do begin
      with PFields82(Addr2)^ do begin
        repeat
          dec(Num17);
        until (Num17=0) or ((Buf225[Num17]<>0) and (Buf227[Num17]<>0));
        GetFaxClass5 := byte(Num17<>0);
      end;
    end;
  end;
  SetFaxClass7(Arg);
end;
{ Start the timeout. }
procedure FaxClassSetStatus5(Arg: pointer; Arg2: byte);
var
  Val112: byte;
  Val113: byte absolute Val112;
  Buf331: array[1..3] of byte;
  Num59: word absolute Buf331;
begin
  with PFields83(Arg)^ do begin
    with PFields84(Addr)^ do begin
      with PFields85(Addr2)^ do begin
        fillchar(Val41, 6, 0);
        Val41 := 1;
        Val42 := 1;
        if Arg2<>0 then begin
          RunFaxClass2(Arg, 'AT+FTM=?');
        end else begin
          RunFaxClass2(Arg, 'AT+FRM=?');
        end;
        NewTimer(Val24, Num14);
        repeat
          Val113 := 0;
          Val20 := 0;
          repeat
            Val113 := FaxClassSetStatus3(Arg, Val20, 255);
          until (Val113<>0) or (ApComCheckTimer(Addr3, Temp5)<>0);
          if pos('3,', Temp4)<>0 then begin
            for Num59 := 3 to 6 do begin
              Buf225[Num59] := byte(pos(FaxRateTextBuffer[Num59], Temp4)<>0);
            end;
            Num17 := 6;
            while Buf225[Num17]=0 do begin
              dec(Num17);
            end;
          end;
          if PortStatus=2923 then begin
            SetPortStatus(0);
            Val113 := 1;
          end else begin
            NewTimer(Val24, 36);                                        { Start the timeout. }
            Val113 := byte((FaxClassFindText(Arg)<>0) or (FaxClassFindTextError(Arg)<>0));
          end;
        until (Val113<>0) or (ApComCheckTimer(Addr3, Temp5)<>0);
      end;
    end;
  end;
end;
{ Call the fax modem. }
procedure RunFaxClass7(Arg: pointer; Arg2: byte);
begin
  with PFields86(Arg)^ do begin
    with PFields87(Addr)^ do begin
      with PFields88(Addr2)^ do begin
        Delay(FaxCNum10);
        UIAddr2View(Total12, 255);
        if Arg2<>0 then begin
          UIAddr2View(Total12, 19);
        end else begin
          UIAddr2View(Total12, 3);
        end;
      end;
    end;
  end;
end;
{ Call the fax modem. }
procedure RunFaxClass8(Arg: pointer);
begin
  with PFields89(Arg)^ do begin
    with PFields90(Addr)^ do begin
      with PFields91(Addr2)^ do begin
        UIAddr2View(Total12, 16);
        UIAddr2View(Total12, 3);
      end;
    end;
  end;
end;
{ Call the fax modem. }
procedure RunFaxClass9(Arg: pointer; Arg2: byte);
begin
  with PFields92(Arg)^ do begin
    with PFields93(Addr)^ do begin
      with PFields94(Addr2)^ do begin
        RunFaxClass7(Arg, 1);
        UIAddr2View(Total12, Arg2);
      end;
    end;
  end;
  RunFaxClass8(Arg);
end;
{ Process the fax modem. }
procedure ProcessFaxClass2(Arg: pointer);
var
  Val108: array[1..2] of byte;
  Num63: word absolute Val108;
begin
  with PFields95(Arg)^ do begin
    with PFields96(Addr)^ do begin
      with PFields97(Addr2)^ do begin
        RunFaxClass7(Arg, 0);
        UIAddr2View(Total12, 67);
        for Num63 := 19 downto Val43 do begin
          UIAddr2View(Total12, 32);
        end;
        for Num63 := Val43 downto 1 do begin
          UIAddr2View(Total12, Buf234[Num63]);
        end;
      end;
    end;
  end;
  RunFaxClass8(Arg);
end;
{ Dispatch the fax modem. }
procedure DispatchFaxClass3(Arg: pointer; Arg2: byte);
var
  Val112: byte;
  Val113: byte absolute Val112;
begin
  with PFields98(Arg)^ do begin
    with PFields99(Addr)^ do begin
      with PFields100(Addr2)^ do begin
        RunFaxClass7(Arg, 1);
        if Arg2<>0 then begin
          UIAddr2View(Total12, 128);
        end else begin
          UIAddr2View(Total12, 131);
        end;
        UIAddr2View(Total12, 0);
        Val113 := 3;
        if (Arg2<>0) or (Val38=49) then begin
          Val113 := Val113 or 64;
        end;
        if Arg2<>0 then begin
          case Num17 of
            6: begin
              Val113 := (Val113 or 4) or 32;
            end;
            5: begin
              Val113 := (Val113 or 4) or 16;
            end;
            3: begin
              Val113 := Val113 or 12;
            end;
            2: begin
              Val113 := Val113 or 8;
            end;
            1: begin
              Val113 := Val113 or 0;
            end;
            else begin
              Val113 := Val113 or 12;
            end;
          end;
        end else begin
          case Num17 of
            6: begin
              Val113 := Val113 or 32;
            end;
            5: begin
              Val113 := Val113 or 16;
            end;
            3: begin
              Val113 := Val113 or 12;
            end;
            2: begin
              Val113 := Val113 or 8;
            end;
            1: begin
              Val113 := Val113 or 0;
            end;
            else begin
              Val113 := Val113 or 4;
            end;
          end;
        end;
        UIAddr2View(Total12, Val113);
        if Arg2=0 then begin
          Temp7 := FaxRateTextBuffer[Num17];
        end;
        if Arg2<>0 then begin
          Val113 := 248;
        end else begin
          Val113 := FaxScanCodesBuffer[Val31][Temp6] or 136;
        end;
        UIAddr2View(Total12, Val113);
        UIAddr2View(Total12, 0);
      end;
    end;
  end;
  RunFaxClass8(Arg);
end;
{ Process the fax modem. }
procedure ProcessFaxClass3(Arg: pointer);
var
  Val108: array[1..2] of byte;
  Num63: word absolute Val108;
begin
  with PFields101(Arg)^ do begin
    with PFields102(Addr)^ do begin
      with PFields103(Addr2)^ do begin
        RunFaxClass7(Arg, 0);
        UIAddr2View(Total12, 64);
        for Num63 := 19 downto Val43 do begin
          UIAddr2View(Total12, 32);
        end;
        for Num63 := Val43 downto 1 do begin
          UIAddr2View(Total12, Buf234[Num63]);
        end;
      end;
    end;
  end;
  RunFaxClass8(Arg);
end;
{ Process the fax modem. }
procedure ProcessFaxClass4(Arg: pointer);
var
  Val108: array[1..2] of byte;
  Num63: word absolute Val108;
  Buf331: array[1..2] of byte;
  Num59: word absolute Buf331;
begin
  with PFields104(Arg)^ do begin
    with PFields105(Addr)^ do begin
      with PFields106(Addr2)^ do begin
        Num63 := (Num18 div 100) * 17;
        for Num59 := 1 to Num63 do begin
          UIAddr2View(Total12, 0);
        end;
      end;
    end;
  end;
  RunFaxClass8(Arg);
end;
{ Check the result of the port operation. }
function FaxClassSetStatus6(Arg: pointer; var Arg2): byte;
var
  Buf331: array[1..3] of byte;
  Num59: word absolute Buf331;
begin
  with PFields107(Arg)^ do begin
    with PFields108(Addr)^ do begin
      with PFields109(Addr2)^ do begin
        byte(Arg2) := 0;
        while (Val44<>255) and (Val20>1) do begin
          delete(Temp4, 1, 1);
        end;
        FaxClassSetStatus6 := byte((Val45 and 16)=16);
        Val46 := Val47;
        case Val46 and 254 of
          66, 64: begin
            for Num59 := 1 to 20 do begin
              Buf236[Num59] := Buf235[24 - Num59];
            end;
            Val51 := 20;
            Num19 := 41;
            Val48 := 1;
          end;
          128: begin
            FaxClassClearBuffer(Arg, 1, Val49, Val50);
            Num19 := 40;
            Val48 := 1;
          end;
          130: begin
            FaxClassClearBuffer(Arg, 0, Val49, Val50);
            Temp7 := FaxRateTextBuffer[Num17];
            Num19 := 40;
            Val48 := 1;
          end;
          132: begin
          end;
          32: begin
          end;
          76, 68: begin
            byte(Arg2) := 1;
          end;
          250: begin
            SetPortStatus(9902);
          end;
        end;
      end;
    end;
  end;
  FaxClassStartTimer(Arg);
end;
{ Check the result of the port operation. }
procedure FaxClassSetStatus7(var Arg; Arg2: TStr20; Arg3: longint);
begin
  if TryGetMem(Arg, 530)=0 then begin
    SetPortStatus(8);
    exit;
  end;
  with PFields110(pointer(Arg))^ do begin
    Total19 := 0;
    FaxClassSetStatus(Val11, Arg3);
    if Total20=0 then begin
      SetPortStatus(8);
      FreeFaxClass2(Arg);
      exit;
    end;
    FaxDataSetStatus(Val52, Arg2);
    if Total17=0 then begin
      FreeFaxClass2(Arg);
      exit;
    end;
  end;
  with PFields111(pointer(Arg))^ do begin
    with PFields112(Addr4)^ do begin
      with PFields113(Addr5)^ do begin
        ApFaxSetStatus2(Val53);
        if Total21=0 then begin
          SetPortStatus(0);
          FreeFaxClass2(Arg);
          exit;
        end;
        Val55 := 0;
        Val54 := 0;
        Val21 := 0;
        Val56 := 0;
        Val57 := 0;
        Val58 := 0;
        Num20 := FaxCNum4;
        Total22 := 0;
        Total23 := 0;
        Val59 := 1;
      end;
    end;
  end;
end;
{ Free fax class. }
procedure FreeFaxClass2(var Arg);
begin
  with PFields114(pointer(Arg))^ do begin
    FreeFaxData(Val52);
    if Total19<>0 then begin
      FreeApFax2(Val6);
    end;
    FreeFaxClass(Val11);
  end;
  ReleaseMem(Arg, 530);
end;
{ Set the fax modem. }
procedure SetFaxClass8(Arg: longint; Arg2: string);
begin
  with PFields115(pointer(Arg))^ do begin
    Temp8 := Arg2;
  end;
end;
{ Set the fax modem. }
procedure SetFaxClass9(Arg: pointer; Arg2: string);
begin
  with PFields116(Arg)^ do begin
    with PFields117(Addr)^ do begin
      Temp9 := Arg2;
    end;
  end;
end;
{ Process the fax modem. }
procedure ProcessFaxClass5(Arg: pointer; Arg2: word);
var
  Val108: array[1..2] of byte;
  Num63: word absolute Val108;
  Buf331: array[1..2] of byte;
  Num59: word absolute Buf331;
begin
  with PFields118(Arg)^ do begin
    with PFields119(Addr)^ do begin
      with PFields120(Addr2)^ do begin
        for Num63 := 1 to Arg2 do begin
          PutString(Addr3, #0'€²Y'#1#0);
          for Num59 := 6 to Num16 do begin
            UIAddr2View(Total12, 0);
          end;
        end;
      end;
    end;
  end;
end;
{ Process the fax modem. }
procedure ProcessFaxClass6(Arg: pointer; var Arg2; Arg3: word);
var
  Val108: array[1..2] of byte;
  Num63: word absolute Val108;
  Arg8: array[1..2] of byte;
begin
  with PFields121(Arg)^ do begin
    with PFields122(Addr)^ do begin
      with PFields123(Addr2)^ do begin
        for Num63 := 1 to Arg3 do begin
          if (TByteArray2Form2(Arg2)[Num63])=16 then begin
            UIAddr2View(Total12, 16);
          end;
          UIAddr2View(Total12, TByteArray2Form2(Arg2)[Num63]);
        end;
      end;
    end;
  end;
end;
{ Poll the fax modem. }
procedure PollFaxClass(Arg: pointer; var Arg2; Arg3: word);
var
  Val108: array[1..2] of byte;
  Num63: word absolute Val108;
  Buf331: array[1..2] of byte;
  Num59: word absolute Buf331;
  Val121: array[1..2] of byte;
  Num64: word absolute Val121;
begin
  with PFields124(Arg)^ do begin
    with PFields125(Addr)^ do begin
      with PFields126(Addr2)^ do begin
        Num59 := 1;
        repeat
          Num64 := TByteArray2Form2(Arg2)[Num59];
          Num64 := (word((TByteArray2Form2(Arg2)[Num59 + 1]) shl 8)) + Num64;
          inc(Num59, 2);
          for Num63 := Num59 to (Num59 + Num64) - 1 do begin
            if (TByteArray2Form2(Arg2)[Num63])=16 then begin
              UIAddr2View(Total12, 16);
            end;
            UIAddr2View(Total12, TByteArray2Form2(Arg2)[Num63]);
          end;
          if Num64<Num16 then begin
            for Num63 := 1 to Num16 - Num64 do begin
              UIAddr2View(Total12, 0);
            end;
            inc(Total15, Num16);
          end else begin
            inc(Total15, Num64);
          end;
          inc(Num59, Num64);
        until Num59>=Arg3;
      end;
    end;
  end;
end;
{ Read the next block. }
function FaxClassReadBlock2(Arg: pointer; Arg2: TStr79): word;
var
  Buf338: array[1..2] of byte;
  Num65: word absolute Buf338;
  Buf339: array[1..6] of byte;
  Val122: byte;
  Val123: byte absolute Val122;
  Val124: byte;
  Val125: byte absolute Val124;
  Temp39: string absolute Val124;
begin
  with PFields127(Arg)^ do begin
    with PFields128(Addr)^ do begin
      with PFields129(Addr2)^ do begin
        Temp10 := RunApFax3(Arg2, FaxRArea);
        assign(Temp3, Temp11);
        reset(Temp3, 1);
        Num65 := ioresult;
        if Num65<>0 then begin
          FaxClassReadBlock2 := Num65;
        end else begin
          blockread(Temp3, Val60, 64);
          Num65 := ioresult;
          if Num65<>0 then begin
            close(Temp3);
            if ioresult=0 then begin
            end;
            FaxClassReadBlock2 := Num65;
          end else begin
            move(Val60, Val123, 6);
            Val125 := 6;
            if Temp39<>FaxSignatureView then begin
              FaxClassReadBlock2 := 9970;
              close(Temp3);
              if ioresult<>0 then begin
              end;
            end else begin
              FaxClassReadBlock2 := 0;
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Read the next block. }
function FaxClassReadBlock3(Arg: pointer): byte;
var
  Arg8: array[1..2] of byte;
begin
  with PFields130(Arg)^ do begin
    with PFields131(Addr)^ do begin
      with PFields132(Addr2)^ do begin
        FaxClassReadBlock3 := 0;
        if Val28<>0 then begin
          if Val61<>0 then begin
            close(Temp3);
            SetPortStatus(FaxClassReadBlock2(Arg, Temp11));
            if PortStatus<>0 then begin
              FaxCAddr3View(Total12, PortStatus);
              exit;
            end;
          end else begin
            close(Temp12);
            if ioresult<>0 then begin
            end;
          end;
          Val28 := 0;
          Val64 := 0;
        end else begin
          inc(Num15);
          Total15 := 0;
        end;
        if FaxClassReadBlock(Arg, Num15)=0 then begin
          blockread(Temp3, Val62, 16);                                  { Read the next block. }
          Val63 := FlagIsSet(Num21, 4);
          SetPortStatus(ioresult);
          if PortStatus<>0 then begin
            FaxCAddr3View(Total12, PortStatus);
          end else begin
            if (Num21 and 1)<>0 then begin
              Val38 := 49;
            end else begin
              Val38 := 48;
            end;
            FaxClassReadBlock3 := 1;
          end;
        end;
      end;
    end;
  end;
end;
{ Call the fax modem. }
function RunFaxClass10(Arg: pointer): byte;
var
  Val108: byte;
  Val109: byte absolute Val108;
  Val110: byte;
  Val111: byte absolute Val110;
  Buf331: byte;
  Val126: byte absolute Buf331;
  Val127: byte;
  Val128: byte absolute Val127;
  Val114: array[1..3] of byte;
  Num66: word absolute Val114;
  Buf332: array[1..2] of byte;
  Val129: byte absolute Buf332;
  Num60: word absolute Buf332;
  Buf340: array[1..2] of byte;
  Num67: word absolute Buf340;
  Buf339: array[1..254] of byte;
  Val130: byte;
  Val131: byte absolute Val130;
  Val132: byte;
  Val133: byte absolute Val132;
  Temp40: string absolute Val132; label Branch;
  { Check the result of the port operation. }
  procedure FaxClassCheckStatus;
  label Branch2;
  begin
    with PFields133(Arg)^ do begin
      with PFields137(Addr)^ do begin
        with PFields138(Addr2)^ do begin
          Val109 := 0;
          Val111 := 0;
          while (UIAddr3View(Total12)<>0) and (Val109=0) do begin
            InfoAddrView(Total12, @Val128);
            Temp4 := Temp4+chr(Val128);
            if ApPortUpperChar(Val21, Val128, #13#10, 0)<>0 then begin
              Temp4 := ApFaxDeleteText(Temp4);
              if Val20<>0 then begin
                Val109 := 1;
                Val111 := 1;
                if FaxClassFindTextError(Arg)<>0 then begin
                  if Val65 in [29] then begin
                    goto Branch2;
                  end;
                  FaxCAddr3View(Total12, 9940);
                  Val65 := 43;
                  Branch2: ;
                end else begin
                  if (FaxClassFindText3(Arg)<>0) and (Val65<>38) then begin
                    FaxCAddr3View(Total12, 9807);
                    Num41 := FaxClassCopyText(Arg);
                    Val65 := 43;
                  end;
                end;
              end;
            end else begin
              if ApPortUpperChar(Val22, Val128, #16#3, 0)<>0 then begin
                Val88 := FaxClassSetStatus6(Arg, Val126);
                if PortStatus=9902 then begin
                  FaxCAddr3View(Total12, PortStatus);
                  Val65 := 43;
                  Val111 := 1;
                end;
                if Val126<>0 then begin
                  if GetFaxClass5(Arg)<>0 then begin
                    RunFaxClass5(Arg);
                    Val65 := 11;
                  end else begin
                    FaxCAddr3View(Total12, 9806);
                    Val65 := 43;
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
  function FaxClassReadBlock4: word;
  var
    Buf341: array[1..2] of byte;
    Val134: byte absolute Buf341;
    Num68: word absolute Buf341;
    Arg8: array[1..2] of byte;
  begin
    with PFields139(Arg)^ do begin
      with PFields140(Addr11)^ do begin
        with PFields141(Addr12)^ do begin
          blockread(Temp28, Val134, 2, Num42);
          if Num68>4096 then begin
            Num68 := 4096;
          end;
          blockread(Temp28, Addr13^, Num68, Num42);
          FaxClassReadBlock4 := ioresult;
          if Num68<Num43 then begin
            fillchar(POctetAt02(Total29)^[Num68], Num43 - Num42, 0);
            Num42 := Num43;
          end;
          inc(Total30, Num68 + 2);
        end;
      end;
    end;
  end;
  { Check for timeout. }
  procedure FaxClassReadBlock5;
  begin
    with PFields142(Arg)^ do begin
      with PFields143(Addr14)^ do begin
        with PFields144(Addr15)^ do begin
          if GetApCom3(Total31)<>0 then begin
            Delay(FaxCNum11);
            PutString(Addr16, '+++');
            Delay(FaxCNum11);
            RunFaxClass2(Arg, 'ATH0');
            if GetApCom3(Total31)<>0 then begin
              RunFaxClass6(Arg);
            end;
          end else begin
            RunFaxClass2(Arg, 'ATH0');
          end;
        end;
      end;
    end;
  end;
begin
  with PFields134(Arg)^ do begin
    with PFields135(Addr6)^ do begin
      with PFields136(Addr7)^ do begin
        SetPortStatus(Num32);
        if (PortStatus<>2926) and (FaxClassSetStatus2(Arg)<>0) then begin
          FlushOutBuffer(Total25);
          PutString(Addr9, #16#3);
          if (Val82=3) and (Temp13>17) and (Temp13<41) then begin
            PutString(Addr9, 'AT+FK'#13);
          end;
          SetPortStatus(2926);
          Val66 := 43;
        end;
        if (TimerExpired(Temp21)<>0) or (Val69<>0) then begin
          Val69 := 0;
          NewTimer(Val83, Num23);                                       { Start the timeout. }
          RunFaxData(Arg, 0, 0);
        end;
        case Val66 of
          1, 2, 7, 8, 22, 23, 19, 20, 21, 24, 25, 26, 28, 36, 40, 41, 42, 43: begin
          end;
          else begin
            FaxClassCheckStatus;
            if TimerExpired(Temp16)<>0 then begin
              case Val66 of
                32: begin
                  UIAddr2View(Total25, 32);
                  Val66 := 28;
                end;
                35: begin
                  FaxClassReadBlock5;
                  Val66 := 41;
                end;
                else begin
                  FaxCAddr3View(Total25, 2923);
                  Val66 := 43;
                end;
              end;
            end else begin
              if Val111=0 then begin
                goto Branch;
              end;
            end;
          end;
        end;
        case Val66 of
          1: begin
            if GetFaxData(Arg, Val84, 40, Val85, Val86)<>0 then begin
              RunFaxData2(Arg, Temp22, Temp23, 0);
              Num33 := 0;
              Val87 := 0;
              Val70 := 0;
              Num34 := 0;
              Num35 := 0;
              Num36 := 1;
              Num22 := 0;
              Num24 := 0;
              if Val85<>0 then begin
                SetPortStatus(FaxClassReadBlock2(Arg, Temp23));
                if PortStatus<>0 then begin
                  FaxCAddr3View(Total25, PortStatus);
                  Val66 := 43;
                  goto Branch;
                end;
                move(Val71, Val131, 6);
                Val133 := 6;
                if Temp40<>FaxSignatureView then begin
                  FaxCAddr3View(Total25, 9970);
                  Val66 := 43;
                  goto Branch;
                end;
                Num34 := Num25;
              end else begin
                if Val86<>0 then begin
                  Num34 := 0;
                end else begin
                  FaxCAddr3View(Total25, 9917);
                  Val66 := 43;
                  goto Branch;
                end;
              end;
              Val66 := 2;
              Num37 := 1;
              if FlagIsSet(Num38, 16)=0 then begin
                RunApCom(Total25);
              end;
            end else begin
              Val66 := 42;
            end;
          end;
          2: begin
            Temp24 := UpperText(Temp25);
            if Val85<>0 then begin
              SetPortStatus(FaxClassReadBlock(Arg, Num36));
              if PortStatus<>0 then begin
                FaxCAddr3View(Total25, PortStatus);
                Val66 := 43;
                goto Branch;
              end;
              blockread(Temp17, Val72, 16);                             { Read the next block. }
              Val73 := FlagIsSet(Num26, 4);
              SetPortStatus(ioresult);
              if PortStatus<>0 then begin
                FaxCAddr3View(Total25, PortStatus);
                Val66 := 43;
                goto Branch;
              end;
              if (Num26 and 1)<>0 then begin
                Val74 := 49;
              end else begin
                Val74 := 48;
              end;
            end else begin
              Val74 := 48;
            end;
            Num37 := 1;
            Val69 := 1;
            if Val82=2 then begin
              Val66 := 3;
              RunFaxClass2(Arg, 'AT+FCLASS=1');
            end else begin
              RunFaxClass2(Arg, 'AT+FCLASS=2');
              Val66 := 4;
            end;
          end;
          3: begin
            if FaxClassFindText(Arg)<>0 then begin
              Val66 := 7;
            end else begin
              FaxCAddr3View(Total25, 9805);
              Val66 := 43;
            end;
          end;
          4: begin
            if FaxClassFindText(Arg)<>0 then begin
              RunFaxClass2(Arg, 'AT+FLID="'+Temp25+'"');
              Val66 := 5;
            end else begin
              FaxCAddr3View(Total25, 9805);
              Val66 := 43;
            end;
          end;
          5: begin
            if FaxClassFindText(Arg)<>0 then begin
              RunFaxClass2(Arg, 'AT+FDIS='+chr(Val74)+','+chr(GetFaxClass2(Arg))+',0,2,0,'+chr(Val75)+',0,0');
              Val66 := 6;
            end else begin
              FaxCAddr3View(Total25, 9805);
              Val66 := 43;
            end;
          end;
          6: begin
            if FaxClassFindText(Arg)<>0 then begin
              Val66 := 7;
            end else begin
              FaxCAddr3View(Total25, 9805);
              Val66 := 43;
            end;
          end;
          7: begin
            Temp40 := Temp18+Temp22;
            RunFaxClass2(Arg, Temp40);
            NewTimer(Val76, Idx3);                                      { Start the timeout. }
            Num37 := 2;
            Val69 := 1;
            if Val82=2 then begin
              Val66 := 9;
            end else begin
              Val66 := 17;
            end;
          end;
          8: begin
            Num37 := 3;
            if TimerExpired(Temp16)<>0 then begin
              Val66 := 7;
            end;
          end;
          9: begin
            if FaxClassFindText2(Arg)<>0 then begin
              FaxClassStartTimer(Arg);
            end else begin
              if FaxClassFindText(Arg)<>0 then begin
                if Val77<>0 then begin
                  Delay(FaxCNum14);
                  RunFaxClass5(Arg);
                  Val77 := 0;
                  Val66 := 10;
                end else begin
                  RunFaxClass4(Arg);
                end;
              end else begin
                if (pos('BUSY', Temp19)<>0) or (pos('ANSWER', Temp19)<>0) then begin
                  inc(Num33);
                  if (Num33<Num39) or (Num39=0) then begin
                    Num37 := 3;
                    Val69 := 1;
                    Val66 := 8;
                    NewTimer(Val76, Num40);                             { Start the timeout. }
                  end else begin
                    RunFaxData(Arg, 0, 0);
                    if FlagIsSet(Num38, 1)<>0 then begin
                      FaxCAddr3View(Total25, 9802);
                      Val66 := 43;
                    end else begin
                      close(Temp17);
                      if ioresult=0 then begin
                      end;
                      FaxCAddr3View(Total25, 9802);
                      RunFaxData2(Arg, Temp22, Temp23, 2);
                      SetPortStatus(0);
                      Num37 := 1;
                      Val66 := 1;
                    end;
                  end;
                end else begin
                  if pos('VOICE', Temp19)>0 then begin
                    FaxCAddr3View(Total25, 9800);
                    Val66 := 43;
                  end else begin
                    FaxClassStartTimer(Arg);
                  end;
                end;
              end;
            end;
          end;
          10: begin
            if FaxClassFindText2(Arg)<>0 then begin
              ProcessFaxClass2(Arg);
              FaxClassStartTimer(Arg);
              Val66 := 11;
            end else begin
              FaxClassStartTimer(Arg);
            end;
          end;
          11: begin
            if FaxClassFindText2(Arg)<>0 then begin
              DispatchFaxClass3(Arg, 0);
              FaxClassStartTimer(Arg);
              Val66 := 12;
            end else begin
              FaxClassStartTimer(Arg);
            end;
          end;
          12: begin
            if FaxClassFindText(Arg)<>0 then begin
              RunFaxClass3(Arg, 'AT+FTM='+Temp20);
              Val66 := 13;
            end else begin
              FaxClassStartTimer(Arg);
            end;
          end;
          13: begin
            if FaxClassFindText2(Arg)<>0 then begin
              if FlagIsSet(Num38, 16)=0 then begin
                SWFlowEnableOpt(Total25, 0, 0, 2);
              end;
              ProcessFaxClass4(Arg);
              FaxClassStartTimer(Arg);
              Val66 := 14;
            end else begin
              FaxClassStartTimer(Arg);
            end;
          end;
          14: begin
            if FaxClassFindText(Arg)<>0 then begin
              if FlagIsSet(Num38, 16)=0 then begin
                RunApCom(Total25);
              end;
              RunFaxClass4(Arg);
              Val66 := 15;
            end;
          end;
          15: begin
            if FaxClassFindText(Arg)<>0 then begin
              if Val77<>0 then begin
                Delay(FaxCNum14);
                RunFaxClass3(Arg, 'AT+FTM='+Temp20);
                Val77 := 0;
                Val66 := 16;
              end else begin
                RunFaxClass4(Arg);
                FaxClassStartTimer(Arg);
              end;
            end else begin
              FaxClassStartTimer(Arg);
            end;
          end;
          16: begin
            if FaxClassFindText2(Arg)<>0 then begin
              Val66 := 19;
              NewTimer(Val76, 18);                                      { Start the timeout. }
            end else begin
              FaxClassStartTimer(Arg);
            end;
          end;
          17: begin
            if pos('+FCON', Temp19)<>0 then begin
              NewTimer(Val76, Num27);
              Val78 := 0;
              Val66 := 18;
            end else begin
              if (pos('BUSY', Temp19)<>0) or (pos('ANSWER', Temp19)<>0) then begin
                inc(Num33);
                if (Num33<Num39) or (Num39=0) then begin
                  Num37 := 3;
                  Val69 := 1;
                  Val66 := 8;
                  NewTimer(Val76, Num40);
                end else begin
                  RunFaxData(Arg, 0, 0);
                  if FlagIsSet(Num38, 1)<>0 then begin
                    FaxCAddr3View(Total25, 9802);
                    Val69 := 1;
                    Val66 := 43;
                  end else begin
                    close(Temp17);
                    if ioresult=0 then begin
                    end;
                    FaxCAddr3View(Total25, 9802);
                    RunFaxData2(Arg, Temp22, Temp23, 2);
                    SetPortStatus(0);
                    Val66 := 1;
                  end;
                end;
              end else begin
                if pos('VOICE', Temp19)>0 then begin
                  FaxCAddr3View(Total25, 9800);
                  Val66 := 43;
                end else begin
                  FaxClassStartTimer(Arg);
                end;
              end;
            end;
          end;
          18: begin
            if pos('+FDIS', Temp19)<>0 then begin
              ApFaxFindText(Temp19);
              DispatchFaxClass2(Arg, Temp19);
              Num37 := 40;
              Val69 := 1;
              FaxClassStartTimer(Arg);
            end else begin
              if pos('FCSI', Temp19)<>0 then begin
                ApFaxFindText(Temp19);
                Temp26 := GetApFax(Temp19);
                Num37 := 41;
                Val69 := 1;
                FaxClassStartTimer(Arg);
              end else begin
                if pos('+FDCS', Temp19)>0 then begin
                  ApFaxFindText(Temp19);
                  DispatchFaxClass2(Arg, Temp19);
                  Num37 := 40;
                  Val69 := 1;
                  FaxClassStartTimer(Arg);
                end else begin
                  if FaxClassFindText(Arg)<>0 then begin
                    RunFaxClass2(Arg, 'AT+FDT');
                  end else begin
                    if FaxClassFindText2(Arg)<>0 then begin
                      Val66 := 19;
                      NewTimer(Val76, 18);                              { Start the timeout. }
                    end else begin
                      FaxClassStartTimer(Arg);
                    end;
                  end;
                end;
              end;
            end;
          end;
          19: begin
            if UIAddr3View(Total25)<>0 then begin
              InfoAddrView(Total25, @Val128);
            end else begin
              Val128 := 0;
            end;
            if (Val128=17) or (TimerExpired(Temp16)<>0) then begin
              Val66 := 20;
              NewTimer(Val76, Num28);
            end;
          end;
          20: begin
            if FlagIsSet(Num38, 16)=0 then begin
              SWFlowEnableOpt(Total25, 0, 0, 2);
            end;
            Num37 := 4;
            if OutBuffFree(Total25)>=2048 then begin
              Val66 := 21;
            end else begin
              if TimerExpired(Temp16)<>0 then begin
                Val66 := 43;
              end;
            end;
          end;
          21: begin
            if Val86<>0 then begin
              Num35 := 1;
              Val87 := 1;
              Val70 := byte(pos('.'+FaxRArea, Temp27)<>0);
            end;
            if (ApFaxReadBlock(Addr8, 16, byte(Val74=49)))=0 then begin
              FaxCAddr3View(Total25, 9803);
              Val66 := 43;
              goto Branch;
            end;
            if Val67<>0 then begin
              Temp40 := FaxDataCopyText(Arg, Temp14);
              ProcessFaxClass5(Arg, FaxCNum);
              for Num60 := 1 to PField(PLongAt0(Total24)^)^.v do begin
                RunApFax9(Addr8, Temp40, Val129, Addr10^, Val79, 1);
                PollFaxClass(Arg, Addr10^, Num29);
              end;
              Num29 := 1;
            end else begin
              ProcessFaxClass5(Arg, FaxCNum);
            end;
            Num67 := OutBuffUsed(Total25);
            for Num60 := Num67 to FaxCNum3 do begin
              UIAddr2View(Total25, 0);
            end;
            if Val86=0 then begin
              Val66 := 24;
            end else begin
              Val66 := 22;
            end;
          end;
          22: begin
            Total27 := 0;
            if Val70<>0 then begin
              close(Temp17);
              assign(Temp17, Temp27);
              reset(Temp17, 1);
              SetPortStatus(ioresult);
              if PortStatus<>0 then begin
                FaxCAddr3View(Total25, PortStatus);
                Val66 := 43;
                goto Branch;
              end;
              SetPortStatus(FaxClassReadBlock(Arg, Num36));
              if PortStatus<>0 then begin
                FaxCAddr3View(Total25, PortStatus);
                Val66 := 43;
                goto Branch;
              end;
              blockread(Temp17, Val72, 16);                             { Read the next block. }
              Val73 := FlagIsSet(Num26, 4);
              Num66 := ioresult;
              if Num66<>0 then begin
                FaxCAddr3View(Total25, PortStatus);
                Val66 := 43;
                goto Branch;
              end;
              Val66 := 24;
            end else begin
              assign(Temp15, Temp27);
              reset(Temp15);
              SetPortStatus(ioresult);
              if PortStatus<>0 then begin
                FaxCAddr3View(Total25, PortStatus);
                Val66 := 43;
                goto Branch;
              end else begin
                Val66 := 23;
                if (ApFaxReadBlock(Addr8, 48, byte(Val74=49)))=0 then begin
                  FaxCAddr3View(Total25, 9803);
                  Val66 := 43;
                  goto Branch;
                end;
              end;
              NewTimer(Val76, Num28);
              Num37 := 4;
            end;
          end;
          23: begin
            if OutBuffFree(Total25)>=4096 then begin
              if (byte(eof(Temp15)))=0 then begin
                readln(Temp15, Temp40);
                SetPortStatus(ioresult);
                if PortStatus<>0 then begin
                  FaxCAddr3View(Total25, PortStatus);
                  Val66 := 43;
                  goto Branch;
                end;
                Temp40 := FaxDataCopyText(Arg, Temp40);
                for Num60 := 1 to PField(PLongAt0(Total24)^)^.v do begin
                  RunApFax9(Addr8, Temp40, Val129, Addr10^, Val79, 1);
                  PollFaxClass(Arg, Addr10^, Num29);
                end;
              end else begin
                ApFaxCopyData4(Addr8, Addr10^, Val79);
                ProcessFaxClass6(Arg, Addr10^, Num29);
                for Num60 := Num29 to Num30 do begin
                  UIAddr2View(Total25, 0);
                end;
                if Val82=2 then begin
                  RunFaxClass8(Arg);
                  Num37 := 4;
                end;
                Val66 := 26;
              end;
              Num37 := 4;
              Val69 := 1;
              NewTimer(Val76, Num28);                                   { Start the timeout. }
            end else begin
              if TimerExpired(Temp16)<>0 then begin
                FaxCAddr3View(Total25, 2921);
                Val69 := 1;
                Val66 := 43;
                goto Branch;
              end;
            end;
          end;
          24: begin
            Total27 := 0;
            Total28 := Total26;
            Val66 := 25;
            Val69 := 1;
            NewTimer(Val76, Num28);
          end;
          25: begin
            if OutBuffFree(Total25)>=4096 then begin
              Num67 := 0;
              while (Num67<FaxCNum2) and (OutBuffUsed(Total25)<=FaxCNum3) and (OutBuffFree(Total25)>=4096) do begin
                if Total27<Total28 then begin
                  if Val73<>0 then begin
                    SetPortStatus(FaxClassReadBlock4);
                  end else begin
                    blockread(Temp17, Addr10^, 4096, Num29);
                    inc(Total27, Num29);
                    SetPortStatus(ioresult);
                  end;
                  if PortStatus<>0 then begin
                    FaxCAddr3View(Total25, PortStatus);
                    Val66 := 43;
                    goto Branch;
                  end;
                  ProcessFaxClass6(Arg, Addr10^, Num29);
                  NewTimer(Val76, Num28);                               { Start the timeout. }
                end else begin
                  if Val82=2 then begin
                    RunFaxClass8(Arg);
                    Num37 := 4;
                  end;
                  Val66 := 26;
                  NewTimer(Val76, Num28);
                  Num67 := FaxCNum2 + 1;
                end;
              end;
            end else begin
              if TimerExpired(Temp16)<>0 then begin
                FaxCAddr3View(Total25, 2921);
                Val69 := 1;
                Val66 := 43;
                goto Branch;
              end;
            end;
          end;
          26: begin
            if OutBuffUsed(Total25)<=1 then begin
              if FlagIsSet(Num38, 16)=0 then begin
                RunApCom(Total25);
              end;
              if Val82=2 then begin
                Val66 := 27;
              end else begin
                Val66 := 36;
              end;
              Val69 := 1;
              Num37 := 4;
            end else begin
              if TimerExpired(Temp16)<>0 then begin
                FaxCAddr3View(Total25, 2923);
                Val69 := 1;
                Val66 := 43;
              end;
            end;
          end;
          27: begin
            if FaxClassFindText(Arg)<>0 then begin
              Num31 := 0;
              Val66 := 28;
              Num37 := 5;
            end else begin
              FaxClassStartTimer(Arg);
            end;
          end;
          28: begin
            inc(Num31);
            if Num31>3 then begin
              FaxCAddr3View(Total25, 2923);
              Val69 := 1;
              Val66 := 43;
            end else begin
              Delay(FaxCNum15);
              RunFaxClass5(Arg);
              Val66 := 29;
            end;
          end;
          29: begin
            if FaxClassFindText2(Arg)<>0 then begin
              if (Val85<>0) and ((Idx4<Num25) or (Val87<>0)) then begin
                RunFaxClass9(Arg, 79);
              end else begin
                RunFaxClass9(Arg, 47);
              end;
              FaxClassStartTimer(Arg);
              Val66 := 30;
            end else begin
              FaxClassStartTimer(Arg);
            end;
          end;
          30: begin
            if FaxClassFindText(Arg)<>0 then begin
              Delay(FaxCNum14);
              RunFaxClass4(Arg);
              Val66 := 32;
              NewTimer(Val76, 54);                                      { Start the timeout. }
              Val68 := 0;
            end else begin
              FaxClassStartTimer(Arg);
            end;
          end;
          31: begin
            if FaxClassFindText(Arg)<>0 then begin
              Delay(FaxCNum14);
              RunFaxClass4(Arg);
              Val66 := 32;
              NewTimer(Val76, 54);
              Val68 := 0;
            end else begin
              FaxClassStartTimer(Arg);
            end;
          end;
          32: begin
            if FaxClassFindText2(Arg)<>0 then begin
              Val68 := 1;
              FaxClassStartTimer(Arg);
            end else begin
              if FaxClassFindTextError(Arg)<>0 then begin
                Val66 := 28;
              end else begin
                if FaxClassFindText(Arg)<>0 then begin
                  if Val77<>0 then begin
                    Val77 := 0;
                    case Val80 of
                      204: begin
                        if (Idx4<Num25) or (Val87<>0) then begin
                          if FaxClassReadBlock3(Arg)=0 then begin
                            Val66 := 43;
                            goto Branch;
                          end;
                          RunFaxClass5(Arg);
                          Val66 := 11;
                        end else begin
                          RunFaxClass5(Arg);
                          Val66 := 33;
                        end;
                      end;
                      76: begin
                        Val66 := 43;
                      end;
                      140: begin
                        if (Idx4<Num25) or (Val87<>0) then begin
                          if FaxClassReadBlock3(Arg)=0 then begin
                            Val66 := 43;
                            goto Branch;
                          end;
                          RunFaxClass3(Arg, 'AT+FTM='+Temp20);
                          Val66 := 16;
                        end else begin
                          RunFaxClass5(Arg);
                          Val66 := 33;
                        end;
                      end;
                    end;
                  end else begin
                    RunFaxClass4(Arg);
                  end;
                end else begin
                  FaxClassStartTimer(Arg);
                end;
              end;
            end;
          end;
          33: begin
            if FaxClassFindText2(Arg)<>0 then begin
              RunFaxClass9(Arg, 251);
              FaxClassStartTimer(Arg);
              Val66 := 34;
            end else begin
              FaxClassStartTimer(Arg);
            end;
          end;
          34: begin
            if FaxClassFindText(Arg)<>0 then begin
              RunFaxClass2(Arg, 'ATH');
              NewTimer(Val76, 36);                                      { Start the timeout. }
              Val66 := 35;
            end else begin
              FaxClassStartTimer(Arg);
            end;
          end;
          35: begin
            if FaxClassFindText(Arg)<>0 then begin
              Val66 := 41;
            end else begin
              FaxClassStartTimer(Arg);
            end;
          end;
          36: begin
            UIAddr2View(Total25, 16);
            UIAddr2View(Total25, 3);
            Val66 := 37;
            Val78 := 0;
            NewTimer(Val76, Num28);
            Num37 := 5;
            Val69 := 1;
          end;
          37: begin
            if FaxClassFindText(Arg)<>0 then begin
              if (Val87<>0) or (Idx4<Num25) then begin
                Temp40 := 'AT+FET=0';
              end else begin
                Temp40 := 'AT+FET=2';
              end;
              RunFaxClass2(Arg, Temp40);
              Val66 := 38;
              NewTimer(Val76, Num27);                                   { Start the timeout. }
            end else begin
              Val66 := 43;
            end;
          end;
          38: begin
            if FaxClassFindText(Arg)<>0 then begin
              Val66 := 40;
            end else begin
              if FaxClassFindText3(Arg)<>0 then begin
                Num24 := FaxClassCopyText(Arg);
                FaxClassStartTimer(Arg);
              end else begin
                if pos('FPTS', Temp19)<>0 then begin
                  ApFaxFindText(Temp19);
                  case Val81 of
                    49: begin
                      Num37 := 7;
                      Val69 := 1;
                      FaxClassStartTimer(Arg);
                    end;
                    50, 51: begin
                      Num37 := 6;
                      Val66 := 39;
                      Val69 := 1;
                      NewTimer(Val76, Num27);
                    end;
                    52, 53: begin
                      FaxCAddr3View(Total25, 9902);
                      Val69 := 1;
                      Val66 := 43;
                    end;
                    else begin
                      SetPortStatus(9809);
                      Val69 := 1;
                      Val66 := 43;
                    end;
                  end;
                end else begin
                  FaxCAddr3View(Total25, 9809);
                  Val69 := 1;
                  Val66 := 43;
                end;
              end;
            end;
          end;
          39: begin
            if FaxClassFindText(Arg)<>0 then begin
              Num37 := 4;
              inc(Num22);
              if Idx>Idx2 then begin
                PutString(Addr9, 'AT+FK');
                FaxCAddr3View(Total25, 9807);
                Val69 := 1;
                Val66 := 43;
              end else begin
                RunFaxClass2(Arg, 'AT+FDT');
                Val66 := 18;
              end;
            end else begin
              FaxCAddr3View(Total25, 9807);
              Val69 := 1;
              Val66 := 43;
            end;
          end;
          40: begin
            if (Val85<>0) and ((Idx4<Num25) or (Val87<>0)) then begin
              if FaxClassReadBlock3(Arg)=0 then begin
                Val66 := 43;
                goto Branch;
              end;
              RunFaxClass2(Arg, 'AT+FDT');
              Val66 := 18;
            end else begin
              Val66 := 41;
            end;
          end;
          41: begin
            close(Temp15);
            if ioresult=0 then begin
            end;
            close(Temp17);
            if ioresult=0 then begin
            end;
            Num22 := 0;
            Val87 := 0;
            RunFaxData2(Arg, Temp22, Temp23, 1);
            Val66 := 1;
          end;
          43: begin
            close(Temp15);
            if ioresult=0 then begin
            end;
            close(Temp17);
            if ioresult=0 then begin
            end;
            Num32 := PortStatus;
            RunFaxData2(Arg, Temp22, Temp23, 2);
            FaxClassReadBlock5;
            SetPortStatus(Num32);
            if (FlagIsSet(Num38, 4)<>0) or (FlagIsSet(Num38, 1)<>0) or (PortStatus=2926) then begin
              RunFaxData(Arg, 0, 1);
              POctetAt108(Total25)^.v := 0;
              Val66 := 44;
            end else begin
              Val66 := 1;
            end;
          end;
          42: begin
            SetPortStatus(0);
            RunFaxData(Arg, 0, 1);
            Val66 := 44;
            POctetAt108(Total25)^.v := 0;
          end;
        end;
        Branch: ;
        RunFaxClass10 := 1;
        case Val66 of
          9, 10, 11, 12, 13, 14, 15, 16: begin
            RunFaxClass10 := 2;
          end;
          1, 7, 22, 21, 24, 41, 42, 43: begin
            RunFaxClass10 := 0;
          end;
          44: begin
            RunFaxClass10 := 3;
          end;
        end;
        Num32 := PortStatus;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure FaxClassSetStatus8(Arg: pointer);
var
  Arg8: array[1..2] of byte;
begin
  with PFields145(Arg)^ do begin
    with PFields146(Addr)^ do begin
      with PFields147(Addr2)^ do begin
        POctetAt108(Total12)^.v := 1;
        fillchar(Val60, 64, 0);
        RunFaxData(Arg, 1, 0);
        SetPortStatus(0);
        Num44 := 0;
        Val65 := 1;
        Num19 := 1;
        Total32 := Total33;
        if (Val17=1) and (GetFaxClass(Arg, 1)=0) then begin
          SetPortStatus(9940);
        end else begin
          SetFaxClass3(Arg, 0);
          if Val26=0 then begin
            if (Val14<>0) and (FaxClassSetStatus4(Arg, Temp2)=0) then begin
              exit;
            end;
            if FaxClassSetStatus4(Arg, FaxOptionsText)=0 then begin
              exit;
            end;
            Val26 := 1;
          end;
          if Val17=2 then begin
            if FaxClassSetStatus4(Arg, 'AT+FCLASS=1')=0 then begin
              exit;
            end;
          end else begin
            if FaxClassSetStatus4(Arg, 'AT+FCLASS=2')=0 then begin
              exit;
            end;
          end;
          if Val17=2 then begin
            FaxClassSetStatus5(Arg, 1);
          end;
          SetFaxClass3(Arg, 1);
        end;
      end;
    end;
  end;
end;
{ Poll the fax modem. }
procedure PollFaxClass2(Arg: longint);
var
  Arg8: array[1..2] of byte;
begin
  FaxClassSetStatus8(pointer(Arg));
  repeat
  until (RunFaxClass10(pointer(Arg)))=3;
end;
{ Check the result of the port operation. }
procedure FaxClassSetStatus9(var Arg; Arg2: TStr20; Arg3: longint);
begin
  if TryGetMem(Arg, 14)=0 then begin
    SetPortStatus(8);
    exit;
  end;
  with PFields148(pointer(Arg))^ do begin
    FaxClassSetStatus(Val11, Arg3);
    if Total20=0 then begin
      SetPortStatus(8);
      FreeFaxClass3(Arg);
      exit;
    end;
    FaxDataSetStatus(Val52, Arg2);
    if Total17=0 then begin
      FreeFaxClass3(Arg);
      exit;
    end;
  end;
  with PFields149(pointer(Arg))^ do begin
    with PFields150(Addr4)^ do begin
      with PFields151(Addr5)^ do begin
        fillchar(Val90, 64, 0);
        fillchar(Val91, 16, 0);
        Num46 := 1;
        Num45 := 0;
        Val61 := 255;
        Val59 := 0;
      end;
    end;
    Val25 := 1;
    Val63 := 0;
    Val23 := 0;
    Val53 := 1;
  end;
end;
{ Free fax class. }
procedure FreeFaxClass3(var Arg);
begin
  with PFields152(pointer(Arg))^ do begin
    FreeFaxData(Val52);
    FreeFaxClass(Val11);
  end;
  ReleaseMem(Arg, 14);
end;
{ Return the fax modem. }
function GetFaxClass6(Arg: pointer): byte;
var
  Val114: array[1..7] of byte;
  Temp41: TStr3 absolute Val114;
begin
  with PFields153(Arg)^ do begin
    with PFields154(Addr)^ do begin
      with PFields155(Addr2)^ do begin
        GetFaxClass6 := 0;
        RunFaxClass6(Arg);
        SetFaxClass3(Arg, 0);
        if ((Val14=0) or (FaxClassSetStatus4(Arg, Temp2)<>0)) and (FaxClassSetStatus4(Arg, FaxOptionsText)<>0) then begin
          Val26 := 1;
          if Val17=1 then begin
            Val17 := GetFaxClass(Arg, Val17);
          end;
          case Val17 of
            2: begin
              Temp41 := '1';
            end;
            3: begin
              Temp41 := '2';
            end;
            else begin
              FaxCAddr3View(Total12, 9805);
              exit;
            end;
          end;
          if FaxClassSetStatus4(Arg, 'AT+FCLASS='+Temp41)=0 then begin
            exit;
          end;
          if Val17=3 then begin
            if FaxClassSetStatus4(Arg, 'AT+FCR=1')=0 then begin
              exit;
            end;
            if FaxClassSetStatus4(Arg, 'AT+FLID="'+Temp29+'"')=0 then begin
              exit;
            end;
            if (FaxClassSetStatus4(Arg, 'AT+FAA='+chr(Val92)))=0 then begin
              exit;
            end;
            if (FaxClassSetStatus4(Arg, 'AT+FDCC=1,'+chr(GetFaxClass2(Arg))+',0,2,0,0,0,0'))=0 then begin
              exit;
            end;
          end;
          GetFaxClass6 := 1;
        end;
      end;
    end;
  end;
end;
{ Set the fax modem. }
procedure SetFaxClass10(Arg: pointer; Arg2: word);
var
  Arg8: array[1..4] of byte;
begin
  with PFields156(PPointerAt4(longint(Arg))^.v)^ do begin
    Num8 := Arg2;
  end;
end;
{ Set the fax modem. }
procedure SetFaxClass11(Arg: pointer; Arg2: byte);
begin
  with PFields157(Arg)^ do begin
    with PFields158(Addr)^ do begin
      if Arg2<>0 then begin
        Val92 := 49;
      end else begin
        Val92 := 48;
      end;
    end;
  end;
end;
{ Set the fax modem. }
procedure SetFaxClass12(Arg: pointer; Arg2: byte);
begin
  with PFields159(Arg)^ do begin
    Val93 := Arg2;
  end;
end;
{ Write the buffered data. }
procedure FaxClassWriteBlock(Arg: pointer);
var
  Val108: array[1..2] of byte;
  Num63: word absolute Val108;
begin
  with PFields160(Arg)^ do begin
    with PFields161(Addr)^ do begin
      with PFields162(Addr2)^ do begin
        blockwrite(Temp3, Addr17^, Num47, Num63);
        SetPortStatus(ioresult);
        if Num63<>Num47 then begin
          SetPortStatus(160);
        end;
        if PortStatus<>0 then begin
          FaxCAddr3View(Total12, PortStatus);
        end;
        Num47 := 0;
      end;
    end;
  end;
end;
{ Call the fax modem. }
function RunFaxClass11(Arg: pointer): byte;
var
  Val108: byte;
  Val109: byte absolute Val108;
  Buf331: array[1..2] of byte;
  Num59: word absolute Buf331;
  { Start the timeout. }
  function FaxClassSetStatus10(Val135: byte): byte;
  begin
    with PFields163(Arg)^ do begin
      with PFields164(Addr)^ do begin
        with PFields165(Addr2)^ do begin
          FaxClassSetStatus10 := 1;
          if Val17=3 then begin
            POctetAt02(Total34)^[Num47] := RunFaxClass(Val135);
          end else begin
            POctetAt02(Total34)^[Num47] := Val135;
          end;
        end;
        inc(Num47);
        if Num47>=4096 then begin
          FaxClassWriteBlock(Arg);
          if PortStatus<>0 then begin
            FaxClassSetStatus10 := 0;
          end;
        end;
      end;
    end;
  end;
begin
  with PFields166(Arg)^ do begin
    with PFields167(Addr11)^ do begin
      with PFields168(Addr12)^ do begin
        RunFaxClass11 := 0;
        SetPortStatus(0);
        if UIAddr3View(Total35)<>0 then begin
          Num59 := 0;
          while UIAddr3View(Total35)<>0 do begin
            inc(Num59);
            if Num59>FaxCNum7 then begin
              exit;
            end;
            InfoAddrView(Total35, @Val109);
            SetPortStatus(0);
            if (Val109=3) and (Val94=16) then begin
              FaxClassWriteBlock(Arg);
              RunFaxClass11 := 1;
              exit;
            end;
            if (Val109<>16) or ((Val109=16) and (Val94=16)) then begin
              if FaxClassSetStatus10(Val109)<>0 then begin
                inc(Total30, 1);
              end else begin
                RunFaxClass11 := 1;
                exit;
              end;
              if Val94=16 then begin
                Val94 := 255;
              end else begin
                Val94 := Val109;
              end;
            end else begin
              Val94 := Val109;
            end;
          end;
          NewTimer(Val95, Num48);                                       { Start the timeout. }
        end else begin
          if TimerExpired(Temp30)<>0 then begin
            SetPortStatus(2923);
            RunFaxClass11 := 1;
          end;
        end;
      end;
    end;
  end;
end;
{ Write the buffered data. }
function FaxClassWriteBlock2(Arg: pointer): word;
var
  Buf331: array[1..2] of byte;
  Num59: word absolute Buf331;
  Val114: array[1..4] of byte;
  Total41: longint absolute Val114;
  Buf332: array[1..2] of byte;
  Num60: word absolute Buf332;
begin
  with PFields169(Arg)^ do begin
    with PFields170(Addr)^ do begin
      with PFields171(Addr2)^ do begin
        with PFields172(@Val60)^ do begin
          Temp31 := Temp29;
          Total36 := ApFaxReadDate;
        end;
      end;
      Total41 := filepos(Temp3);
      Num59 := ioresult;
      if Num59<>0 then begin
        FaxClassWriteBlock2 := Num59;
      end else begin
        seek(Temp3, 0);
        if Num59<>0 then begin
          FaxClassWriteBlock2 := Num59;
        end else begin
          blockwrite(Temp3, Val60, 64, Num60);                          { Write the buffered data. }
          Num59 := ioresult;
          if (Num59=0) and (Num60<>64) then begin
            Num59 := 160;
          end;
          if Num59<>0 then begin
            FaxClassWriteBlock2 := Num59;
          end else begin
            seek(Temp3, Total41);
            Num59 := ioresult;
            FaxClassWriteBlock2 := Num59;
          end;
        end;
      end;
    end;
  end;
end;
{ Write the buffered data. }
function FaxClassWriteBlock3(Arg: pointer; Arg2: word; var Arg3): word;
var
  Buf331: array[1..2] of byte;
  Num59: word absolute Buf331;
  Val121: array[1..2] of byte;
  Num64: word absolute Val121;
  Buf332: array[1..4] of byte;
  Total43: longint absolute Buf332;
begin
  with PFields173(Arg)^ do begin
    with PFields174(Addr)^ do begin
      with PFields175(Addr2)^ do begin
        Total43 := filepos(Temp3);
        Num59 := ioresult;
        if Num59<>0 then begin
          FaxClassWriteBlock3 := Num59;
        end else begin
          Num59 := FaxClassReadBlock(Arg, Arg2);
          if Num59<>0 then begin
            FaxClassWriteBlock3 := Num59;
          end else begin
            blockwrite(Temp3, Arg3, 16, Num64);
            Num59 := ioresult;
            if (Num59=0) and (Num64<>16) then begin
              Num59 := 160;
            end;
            if Num59<>0 then begin
              FaxClassWriteBlock3 := Num59;
            end else begin
              seek(Temp3, Total43);
              Num59 := ioresult;
              FaxClassWriteBlock3 := Num59;
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Call the fax modem. }
function RunFaxClass12(Arg: pointer): byte;
var
  Buf331: array[1..3] of byte;
  Num59: word absolute Buf331;
  Val127: byte;
  Val128: byte absolute Val127;
  Val121: byte;
  Val136: byte absolute Val121;
  Val137: byte;
  Val138: byte absolute Val137;
  Val114: byte;
  Val139: byte absolute Val114;
  Buf332: array[1..2] of byte;
  Num60: word absolute Buf332; label Branch3;
  { Check the result of the port operation. }
  procedure FaxClassSetStatus11;
  begin
    with PFields176(Arg)^ do begin
      with PFields183(Addr)^ do begin
        with PFields184(Addr2)^ do begin
          Val136 := 0;
          Val138 := 0;
          while (UIAddr3View(Total12)<>0) and (Val136=0) do begin
            InfoAddrView(Total12, @Val128);
            Temp4 := Temp4+chr(Val128);
            if ApPortUpperChar(Val21, Val128, #13#10, 0)<>0 then begin
              Temp4 := ApFaxDeleteText(Temp4);
              if Val20<>0 then begin
                Val136 := 1;
                Val138 := 1;
                if FaxClassFindTextError(Arg)<>0 then begin
                  FaxCAddr3View(Total12, 9940);
                  Val13 := 31;
                end else begin
                  if (FaxClassFindText3(Arg)<>0) and (Val13<>29) then begin
                    FaxCAddr3View(Total12, 9807);
                    Num41 := FaxClassCopyText(Arg);
                    Val13 := 31;
                  end;
                end;
              end;
            end else begin
              if ApPortUpperChar(Val22, Val128, #16#3, 0)<>0 then begin
                Val88 := FaxClassSetStatus6(Arg, Val139);
                if PortStatus=9902 then begin
                  if Val13<>26 then begin
                    FaxCAddr3View(Total12, PortStatus);
                    Val13 := 31;
                    Val138 := 1;
                  end else begin
                    SetPortStatus(0);
                  end;
                end;
                if Val139<>0 then begin
                  Delay(FaxCNum14);
                  RunFaxClass4(Arg);
                  Val13 := 10;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
  { Write the buffered data. }
  function FaxClassWriteBlock4: byte;
  begin
    with PFields185(Arg)^ do begin
      with PFields186(Addr11)^ do begin
        with PFields187(Addr12)^ do begin
          FaxClassWriteBlock4 := 0;
          Num56 := 1;
          fillchar(Val106, 64, 0);
          move(FaxSignature, Val106, 6);
          Total37 := ApFaxReadDate;
          Temp34 := StrCaseClearBuffer(Temp35, 32, 20);
          Num55 := 0;
          Total38 := 64;
          Temp36 := GetFaxData2(Arg);
          assign(Temp28, Temp37);
          rewrite(Temp28, 1);
          SetPortStatus(ioresult);
          if PortStatus=0 then begin
            blockwrite(Temp28, Val106, 64);
            SetPortStatus(ioresult);
            if PortStatus<>0 then begin
              exit;
            end;
          end else begin
            exit;
          end;
          FaxClassWriteBlock4 := 1;
        end;
      end;
    end;
  end;
  { Check for timeout. }
  function FaxClassWriteBlock5: word;
  var
    Buf341: array[1..2] of byte;
    Num68: word absolute Buf341;
  begin
    with PFields188(Arg)^ do begin
      with PFields189(Addr14)^ do begin
        with PFields190(Addr15)^ do begin
          inc(Num57);
          Num68 := FaxClassWriteBlock2(Arg);
          if Num68=0 then begin
            Total39 := Total40;
            Num68 := FaxClassWriteBlock3(Arg, Num58, Val107);
          end;
          FaxClassWriteBlock5 := Num68;
        end;
      end;
    end;
  end;
begin
  with PFields177(Arg)^ do begin
    with PFields178(Addr6)^ do begin
      with PFields179(Addr7)^ do begin
        SetPortStatus(Num32);
        if (PortStatus<>2926) and (FaxClassSetStatus2(Arg)<>0) then begin
          if (Val82=3) and (Temp32>7) then begin
            PutString(Addr9, 'AT+FK'#13);
          end;
          SetPortStatus(2926);
          Val96 := 31;
        end;
        if (Val97<>0) and ((TimerExpired(Temp21)<>0) or (Val69<>0)) then begin
          Val69 := 0;
          NewTimer(Val83, Num23);                                       { Start the timeout. }
          RunFaxData(Arg, 0, 0);
        end;
        case Val96 of
          2, 3, 4, 5, 6, 8, 9, 10, 11, 13, 14, 15, 16, 22, 23, 25, 26, 27, 19, 17, 18, 28, 29: begin
            FaxClassSetStatus11;
            if Val96=6 then begin
              NewTimer(Val76, Num27);
            end;
            if TimerExpired(Temp16)<>0 then begin
              if Val96 in [26] then begin
                Val96 := 30;
              end else begin
                FaxCAddr3View(Total25, 2923);
                Val96 := 31;
              end;
            end else begin
              if Val138=0 then begin
                goto Branch3;
              end;
            end;
          end;
        end;
        case Val96 of
          1: begin
            Num49 := 0;
            Val98 := 255;
            Val78 := 0;
            Val99 := 3;
            Num36 := 0;
            Num50 := 0;
            Total27 := 0;
            Val100 := 0;
            Val105 := 0;
            Val84 := 0;
            Val85 := 0;
            Val101 := 0;
            FaxCAddr2View(Total25, 1, 1);
            if Val82=2 then begin
              Val96 := 2;
              RunFaxClass2(Arg, 'AT+FCLASS=1');
            end else begin
              Val96 := 3;
              RunFaxClass2(Arg, 'AT+FCLASS=2');
            end;
            NewTimer(Val76, Num27);                                     { Start the timeout. }
            FlushInBuffer(Total25);
            if FlagIsSet(Num38, 16)=0 then begin
              RunApCom(Total25);
            end;
          end;
          2: begin
            if FaxClassFindText(Arg)<>0 then begin
              Val96 := 6;
            end else begin
              FaxCAddr3View(Total25, 9805);
              Val96 := 31;
            end;
          end;
          3: begin
            if FaxClassFindText(Arg)<>0 then begin
              RunFaxClass2(Arg, 'AT+FDCC=1,'+chr(GetFaxClass2(Arg))+',0,2,0,'+chr(Val75)+',0,0');
              Val96 := 5;
            end else begin
              FaxCAddr3View(Total25, 9805);
              Val96 := 31;
            end;
          end;
          5: begin
            if FaxClassFindText(Arg)<>0 then begin
              Val96 := 6;
            end else begin
              FaxCAddr3View(Total25, 9805);
              Val96 := 31;
            end;
          end;
          6: begin
            if pos('RING', Temp19)>0 then begin
              inc(Num50);
              if Idx5>=Idx6 then begin
                Val99 := 3;
                Val96 := 7;
                Val97 := 1;
                RunFaxData(Arg, 1, 0);
                NewTimer(Val76, Num27);                                 { Start the timeout. }
              end;
            end else begin
              if pos('NO C', Temp19)>0 then begin
                Num37 := 21;
                Val69 := 1;
              end else begin
                if FaxClassFindText2(Arg)<>0 then begin
                  FaxCAddr3View(Total25, 9801);
                  Val96 := 31;
                end else begin
                  if pos('VOICE', Temp19)>0 then begin
                    FaxCAddr3View(Total25, 9800);
                    Val96 := 31;
                  end else begin
                    FaxClassStartTimer(Arg);
                  end;
                end;
              end;
            end;
          end;
          7: begin
            NewTimerSecs(Val76, Num27);
            RunFaxClass2(Arg, 'ATA');
            Num37 := 22;
            Val69 := 1;
            if Val82=2 then begin
              Val96 := 8;
            end else begin
              Val96 := 17;
            end;
          end;
          8: begin
            if FaxClassFindText2(Arg)<>0 then begin
              ProcessFaxClass3(Arg);
              Val96 := 9;
              FaxClassStartTimer(Arg);
              Val102 := 1;
            end else begin
              FaxClassStartTimer(Arg);
            end;
          end;
          9: begin
            if FaxClassFindText2(Arg)<>0 then begin
              DispatchFaxClass3(Arg, 1);
              FaxClassStartTimer(Arg);
            end else begin
              if FaxClassFindText(Arg)<>0 then begin
                Delay(FaxCNum14);
                RunFaxClass4(Arg);
                Val96 := 10;
              end else begin
                FaxClassStartTimer(Arg);
              end;
            end;
          end;
          10: begin
            if FaxClassFindText2(Arg)<>0 then begin
              FaxClassStartTimer(Arg);
            end else begin
              if FaxClassFindText(Arg)<>0 then begin
                if Val77<>0 then begin
                  RunFaxClass3(Arg, 'AT+FRM='+Temp20);
                  Val96 := 11;
                  if FlagIsSet(Num38, 16)=0 then begin
                    with PFields180(Addr9)^ do begin
                      SWFlowEnableOpt(Total25, Num52 - (Num52 shr 2), Num52 shr 2, 1);
                    end;
                  end;
                end else begin
                  RunFaxClass4(Arg);
                end;
              end else begin
                FaxClassStartTimer(Arg);
              end;
            end;
          end;
          11: begin
            if FaxClassFindText2(Arg)<>0 then begin
              Val96 := 12;
              Total27 := 0;
              Num51 := 0;
              NewTimer(Val76, Num27);                                   { Start the timeout. }
              Num32 := PortStatus;
            end else begin
              FaxClassStartTimer(Arg);
            end;
          end;
          12: begin
            if UIAddr3View(Total25)<>0 then begin
              Num32 := PortStatus;
              while (UIAddr3View(Total25)<>0) and (Val96=12) do begin
                InfoAddrView(Total25, @Val128);
                inc(Total27, 1);
                if Val128<>0 then begin
                  inc(Num51);
                end;
                if Val128=16 then begin
                  Delay(10);
                  InfoAddrView(Total25, @Val128);
                  if Val128=3 then begin
                    Num60 := (longint(Num51) * 100) div Total27;
                    if Num60<FaxCNum8 then begin
                      Val96 := 14;
                      FaxClassStartTimer(Arg);
                    end else begin
                      RunFaxClass5(Arg);
                      Val96 := 13;
                    end;
                  end;
                end;
              end;
              SetPortStatus(Num32);
            end;
          end;
          13: begin
            if FaxClassFindText2(Arg)<>0 then begin
              RunFaxClass9(Arg, 68);
              if Temp20<>'24' then begin
                FaxClassStartTimer(Arg);
              end else begin
                FaxCAddr3View(Total25, 9806);
                Val96 := 31;
              end;
            end else begin
              if FaxClassFindText(Arg)<>0 then begin
                RunFaxClass4(Arg);
                Val96 := 10;
              end else begin
                FaxClassStartTimer(Arg);
              end;
            end;
          end;
          14: begin
            if FaxClassFindTextCarrier(Arg)<>0 then begin
              if FlagIsSet(Num38, 16)=0 then begin
                RunApCom(Total25);
              end;
              RunFaxClass5(Arg);
              Val96 := 15;
            end else begin
              FaxClassStartTimer(Arg);
            end;
          end;
          15: begin
            if FaxClassFindText2(Arg)<>0 then begin
              RunFaxClass9(Arg, 132);
              FaxClassStartTimer(Arg);
              with PFields181(Addr9)^ do begin
                SWFlowEnableOpt(Total25, Num53 - (Num53 shr 2), Num53 shr 2, 1);
              end;
            end else begin
              if FaxClassFindText(Arg)<>0 then begin
                RunFaxClass3(Arg, 'AT+FRM='+Temp20);
                Val96 := 16;
                Val102 := 0;
                if GetFaxData3(Arg, Temp33)=0 then begin
                  FaxCAddr3View(Total25, 19919);
                  Val69 := 1;
                  RunFaxData2(Arg, Temp33, '', 5);
                  Val96 := 30;
                end else begin
                  if FaxClassWriteBlock4<>0 then begin
                    RunFaxData2(Arg, Temp33, Temp23, 3);
                    Val99 := 2;
                    Num36 := 0;
                  end else begin
                    FaxCAddr3View(Total25, PortStatus);
                    Val96 := 31;
                    goto Branch3;
                  end;
                end;
              end else begin
                FaxClassStartTimer(Arg);
              end;
            end;
          end;
          16: begin
            if FaxClassFindText2(Arg)<>0 then begin
              Val96 := 20;
              Num37 := 40;
              Val69 := 1;
            end else begin
              FaxClassStartTimer(Arg);
            end;
          end;
          17: begin
            if pos('+FCON', Temp19)>0 then begin
              NewTimer(Val76, Num27);                                   { Start the timeout. }
              Num37 := 23;
              Val96 := 18;
              Val102 := 1;
            end else begin
              FaxClassStartTimer(Arg);
            end;
          end;
          18: begin
            if pos('+FTSI', Temp19)>0 then begin
              NewTimerSecs(Val76, Num27);
              ApFaxFindText(Temp19);
              Temp26 := GetApFax(Temp19);
              if GetFaxData3(Arg, Temp33)=0 then begin
                PutString(Addr9, 'AT+FKS'#13);
                FaxCAddr3View(Total25, 19919);
                Val69 := 1;
                RunFaxData2(Arg, Temp33, '', 5);
                Val96 := 30;
              end else begin
                Num37 := 41;
                Val69 := 1;
                if FaxClassWriteBlock4<>0 then begin
                  RunFaxData2(Arg, Temp33, Temp23, 3);
                  Val99 := 2;
                  Num36 := 0;
                end else begin
                  FaxCAddr3View(Total25, PortStatus);
                  Val96 := 31;
                  goto Branch3;
                end;
              end;
            end else begin
              if pos('+FDCS', Temp19)>0 then begin
                NewTimerSecs(Val76, Num27);
                ApFaxFindText(Temp19);
                DispatchFaxClass2(Arg, Temp19);
                Num37 := 40;
                Val69 := 1;
              end else begin
                if FaxClassFindText(Arg)<>0 then begin
                  RunFaxClass2(Arg, 'AT+FDR');
                  Val102 := 0;
                  Val69 := 1;
                  Val96 := 19;
                  NewTimerSecs(Val76, Num27);
                end else begin
                  FaxClassStartTimer(Arg);
                end;
              end;
            end;
          end;
          19: begin
            if pos('+FDCS', Temp19)>0 then begin
              NewTimer(Val76, Num27);                                   { Start the timeout. }
              ApFaxFindText(Temp19);
              DispatchFaxClass2(Arg, Temp19);
              Num37 := 40;
              Val69 := 1;
            end else begin
              if FaxClassFindText2(Arg)<>0 then begin
                with PFields182(Addr9)^ do begin
                  SWFlowEnableOpt(Total25, Num54 - (Num54 shr 2), Num54 shr 2, 1);
                  Val96 := 20;
                  Val102 := 1;
                end;
              end else begin
                FaxClassStartTimer(Arg);
              end;
            end;
          end;
          20: begin
            Val102 := 0;
            inc(Num36);
            case Val99 of
              2: begin
                fillchar(Val72, 16, 0);
                if Val103<>0 then begin
                  Num26 := Num26 or 1;
                end;
                blockwrite(Temp17, Val72, 16);                          { Write the buffered data. }
                SetPortStatus(ioresult);
                if PortStatus<>0 then begin
                  FaxCAddr3View(Total25, PortStatus);
                  Val96 := 31;
                  goto Branch3;
                end;
              end;
              3: begin
                close(Temp17);
                if ioresult=0 then begin
                end;
                if FaxClassWriteBlock4<>0 then begin
                  RunFaxData2(Arg, Temp33, Temp23, 3);
                  fillchar(Val72, 16, 0);
                  if Val103<>0 then begin
                    Num26 := Num26 or 1;
                  end;
                  blockwrite(Temp17, Val72, 16);
                  SetPortStatus(ioresult);
                  if PortStatus<>0 then begin
                    FaxCAddr3View(Total25, PortStatus);
                    Val96 := 31;
                    goto Branch3;
                  end;
                end else begin
                  FaxCAddr3View(Total25, PortStatus);
                  Val96 := 31;
                  goto Branch3;
                end;
              end;
            end;
            Num49 := 0;
            Val98 := 255;
            NewTimer(Val76, Num27);                                     { Start the timeout. }
            Total27 := 0;
            if Val82=3 then begin
              UIAddr2View(Total25, 18);
            end;
            Val96 := 21;
            Num37 := 24;
            Val69 := 1;
          end;
          21: begin
            if RunFaxClass11(Arg)<>0 then begin
              if PortStatus=0 then begin
                Val98 := 255;
                Num37 := 24;
                Val69 := 1;
                FaxClassStartTimer(Arg);
                if FlagIsSet(Num38, 16)=0 then begin
                  RunApCom(Total25);
                end;
                if Val82=2 then begin
                  Val96 := 22;
                end else begin
                  Val102 := 1;
                  Val96 := 28;
                end;
              end else begin
                Val96 := 31;
                Val69 := 1;
              end;
            end;
          end;
          22: begin
            if FaxClassFindTextCarrier(Arg)<>0 then begin
              RunFaxClass4(Arg);
              Val96 := 23;
              Val102 := 1;
            end else begin
              FaxClassStartTimer(Arg);
            end;
          end;
          23: begin
            if FaxClassFindText2(Arg)<>0 then begin
              FaxClassStartTimer(Arg);
            end else begin
              if FaxClassFindText(Arg)<>0 then begin
                if Val77<>0 then begin
                  Val77 := 0;
                  Val104 := byte((Val80 and 254)=78);
                  Val96 := 24;
                  Num37 := 25;
                  Val101 := 1;
                  Val69 := 1;
                end else begin
                  RunFaxClass4(Arg);
                end;
              end else begin
                FaxClassStartTimer(Arg);
              end;
            end;
          end;
          24: begin
            Num59 := FaxClassWriteBlock5;
            if Num59<>0 then begin
              Val96 := 31;
              goto Branch3;
            end;
            RunFaxClass5(Arg);
            Val96 := 25;
            Num37 := 26;
            Val101 := 1;
            Val69 := 1;
          end;
          25: begin
            if FaxClassFindText2(Arg)<>0 then begin
              RunFaxClass9(Arg, 140);
              FaxClassStartTimer(Arg);
            end else begin
              if FaxClassFindText(Arg)<>0 then begin
                Val102 := 0;
                if Val104<>0 then begin
                  RunFaxClass3(Arg, 'AT+FRM='+Temp20);
                  Val99 := 2;
                  Val96 := 20;
                end else begin
                  Delay(FaxCNum14);
                  RunFaxClass4(Arg);
                  Val96 := 26;
                  close(Temp17);
                  if ioresult=0 then begin
                  end;
                  RunFaxData2(Arg, Temp33, Temp23, 4);
                  Val85 := 0;
                  Num37 := 27;
                  Val69 := 1;
                end;
              end else begin
                FaxClassStartTimer(Arg);
              end;
            end;
          end;
          26: begin
            if FaxClassFindText2(Arg)<>0 then begin
              FaxClassStartTimer(Arg);
            end else begin
              if FaxClassFindText(Arg)<>0 then begin
                if Val77<>0 then begin
                  RunFaxClass2(Arg, 'ATH0');
                  Val96 := 27;
                end else begin
                  RunFaxClass4(Arg);
                end;
              end else begin
                FaxClassStartTimer(Arg);
              end;
            end;
          end;
          27: begin
            if FaxClassFindText(Arg)<>0 then begin
              Num37 := 28;
              Val69 := 1;
              Val96 := 30;
            end else begin
              FaxClassStartTimer(Arg);
            end;
          end;
          28: begin
            if pos('+FPTS', Temp19)>0 then begin
              Num37 := 25;
              Val69 := 1;
              ApFaxFindText(Temp19);
              if Val81 in [49, 51, 53] then begin
                Val101 := 1;
                SetPortStatus(FaxClassWriteBlock5);
                if PortStatus<>0 then begin
                  FaxCAddr3View(Total25, PortStatus);
                  Val96 := 31;
                  goto Branch3;
                end;
              end else begin
                Val101 := 0;
                if FaxClassReadBlock(Arg, Num36)<>0 then begin
                  Val96 := 31;
                end else begin
                  truncate(Temp17);
                  SetPortStatus(ioresult);
                  if PortStatus<>0 then begin
                    FaxCAddr3View(Total25, PortStatus);
                    Val96 := 31;
                    goto Branch3;
                  end;
                end;
              end;
            end else begin
              if pos('+FET', Temp19)>0 then begin
                Num37 := 26;
                Val69 := 1;
                ApFaxFindText(Temp19);
                case Val81 of
                  48: begin
                    Val99 := 2;
                  end;
                  49: begin
                    Val99 := 3;
                  end;
                  50: begin
                    Val99 := 4;
                  end;
                  51: begin
                    Val99 := 1;
                  end;
                  else begin
                    Val99 := 0;
                  end;
                end;
              end else begin
                if FaxClassFindText(Arg)<>0 then begin
                  Val102 := 0;
                  RunFaxClass2(Arg, 'AT+FDR');
                  if Val99=4 then begin
                    close(Temp17);
                    if ioresult=0 then begin
                    end;
                    RunFaxData2(Arg, Temp33, Temp23, 4);
                    Val85 := 0;
                    Val96 := 29;
                    Num37 := 27;
                    Val69 := 1;
                  end else begin
                    Val96 := 19;
                  end;
                end else begin
                  FaxClassStartTimer(Arg);
                end;
              end;
            end;
          end;
          29: begin
            if FaxClassFindText3(Arg)<>0 then begin
              Num24 := FaxClassCopyText(Arg);
              Num37 := 28;
              Val69 := 1;
              Val78 := 0;
            end else begin
              if pos('+FET', Temp19)>0 then begin
                Num37 := 27;
                Val69 := 1;
                Val78 := 0;
              end else begin
                if FaxClassFindText(Arg)<>0 then begin
                  Val96 := 30;
                end else begin
                  FaxClassStartTimer(Arg);
                end;
              end;
            end;
          end;
          31: begin
            Val102 := 0;
            Num32 := PortStatus;
            if Val85<>0 then begin
              RunFaxData2(Arg, Temp33, Temp23, 6);
            end;
            if GetApCom3(Total25)<>0 then begin
              Delay(FaxCNum11);
              PutString(Addr9, '+++');
              Delay(FaxCNum11);
              RunFaxClass2(Arg, 'ATH');
            end;
            if GetApCom3(Total25)<>0 then begin
              RunFaxClass6(Arg);
            end;
            SetPortStatus(Num32);
            if Val97<>0 then begin
              RunFaxData(Arg, 0, 1);
              Val97 := 0;
            end;
            if (FlagIsSet(Num38, 4)<>0) or (PortStatus=2926) then begin
              Val96 := 32;
              POctetAt108(Total25)^.v := 0;
            end else begin
              Val96 := 1;
            end;
          end;
          30: begin
            RunFaxData(Arg, 0, 1);
            Val97 := 0;
            if Val68<>0 then begin
              Val96 := 32;
              SetPortStatus(0);
              POctetAt108(Total25)^.v := 0;
            end else begin
              Val96 := 1;
            end;
          end;
        end;
        Branch3: ;
        RunFaxClass12 := 2;
        case Val96 of
          2, 3, 4, 5, 6, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 28, 22, 23, 24, 25, 26, 27, 29: begin
            if Val102<>0 then begin
              RunFaxClass12 := 2;
            end else begin
              RunFaxClass12 := 1;
            end;
          end;
          1, 7, 20, 30, 31: begin
            if Val102<>0 then begin
              RunFaxClass12 := 2;
            end else begin
              RunFaxClass12 := 0;
            end;
          end;
          32: begin
            RunFaxClass12 := 3;
          end;
        end;
        Num32 := PortStatus;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure FaxClassSetStatus12(Arg: pointer);
begin
  with PFields191(Arg)^ do begin
    with PFields192(Addr)^ do begin
      with PFields193(Addr2)^ do begin
        Val13 := Val6;
        SetPortStatus(0);
        Num44 := 0;
        POctetAt108(Total12)^.v := 1;
        SetFaxClass3(Arg, 0);
        if (Val17=1) and (GetFaxClass(Arg, 1)=0) then begin
          SetPortStatus(9940);
        end else begin
          if Val26=0 then begin
            if (Val14<>0) and (FaxClassSetStatus4(Arg, Temp2)=0) then begin
              exit;
            end;
            if FaxClassSetStatus4(Arg, FaxOptionsText)=0 then begin
              exit;
            end;
            Val26 := 1;
          end;
          if Val6<>18 then begin
            if Val17=2 then begin
              if FaxClassSetStatus4(Arg, 'AT+FCLASS=1')=0 then begin
                exit;
              end;
            end else begin
              if FaxClassSetStatus4(Arg, 'AT+FCLASS=2')=0 then begin
                exit;
              end;
              if FaxClassSetStatus4(Arg, 'AT+FCR=1')=0 then begin
                exit;
              end;
              if FaxClassSetStatus4(Arg, 'AT+FLID="'+Temp29+'"')=0 then begin
                exit;
              end;
              if (FaxClassSetStatus4(Arg, 'AT+FAA='+chr(Val92)))=0 then begin
                exit;
              end;
            end;
          end;
          if Val17=2 then begin
            FaxClassSetStatus5(Arg, 0);
            inc(Num17);
            repeat
              dec(Num17);
            until FaxRateTailBuffer[Num17]<=Num18;
          end;
          SetFaxClass3(Arg, 1);
        end;
      end;
    end;
  end;
end;
end.
