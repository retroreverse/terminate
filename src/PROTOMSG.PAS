{ Command-line help screens, status-line control. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A-,D-,L-,N-,E-,P-,T-}
unit ProtoMsg;
interface
uses TTypes;
procedure RunProtoMsg6(var Arg; Arg2: longint);
procedure FreeProtoMsg(var Arg);
procedure SetProtoMsg6(Arg: pointer);
procedure ProtoMsgStartTimer3(Arg: pointer; var Arg2; var Arg3);
procedure ProtoMsgCheckStatus3(Arg: pointer);
procedure ProtoMsgCheckStatus4(Arg: pointer);
procedure RunProtoMsg7(Arg: word; Arg2: word);
procedure ProtoMsgReadBlock(Arg: pointer);
function ProtoMsgFormatNumber(Arg: longint): string;
function GetProtoMsg(Arg: integer): word;
procedure RunProtoMsg(Arg: pointer; Arg2: byte);
function GetProtoMsg2(Arg: pointer; Arg2: word): word;
procedure RunProtoMsg2(Arg: pointer; Arg2: byte);
procedure RunProtoMsg3(Arg: pointer; Arg2: byte);
procedure RunProtoMsg4(Arg: longint);
procedure RunProtoMsg5(Arg: longint);
procedure ProcessProtoMsg(Arg: pointer; Arg2: word);
procedure SetProtoMsg(Arg: pointer; Arg2: byte; Arg3: word);
procedure ProtoMsgCopyData(Arg: pointer; Arg2: string);
procedure SetProtoMsg2(Arg: pointer; var Arg2);
function ProtoMsgStartTimer(Arg: pointer): byte;
function ProtoMsgStartTimer2(Arg: pointer): byte;
function ProtoMsgCheckStatus(Arg: pointer; Arg2: byte): byte;
function ProtoMsgCheckStatus2(Arg: pointer): byte;
procedure ProtoMsgSetStatus(var Arg; Arg2: longint; Arg3: word);
procedure ProcessProtoMsg2(Arg: longint; Arg2: TByteArray8);
procedure SetProtoMsg3(Arg: pointer);
procedure ProtoMsgClearBuffer(Arg: pointer);
procedure ProtoMsgCopyData2(Arg: pointer);
procedure ProtoMsgCopyData3(Arg: pointer);
procedure SetProtoMsg4(Arg: pointer);
procedure ProtoMsgSetStatusUser(Arg: pointer);
procedure SetProtoMsg5(Arg: pointer);
procedure ProtoMsgSetStatus2(Arg: pointer);
function GetProtoMsg4(Arg: pointer): byte;
procedure ProtoMsgAssignFile(Arg: pointer);
procedure ProtoMsgSetStatus3(Arg: pointer);
function ProtoMsgSetStatusUser2(Arg: pointer): byte;
procedure ProtoMsgSetStatus4(Arg: pointer);
function ProtoMsgSetStatusPacket(Arg: pointer): byte;
implementation
uses Dos, Overlay, TermCnst, TermVars, ApAbsPcl, ApCom, ApTimer, ApMisc, HeapUtil, StrCase;
type
  TFields=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..342] of byte; Total8: longint) end;
  PFields=^TFields;
  TFields2=record case byte of 0: (Total9: longint) end; PFields2=^TFields2;
  TFields3=record case byte of 0: (Buf191: array[0..328] of byte; Num6: word) end; PFields3=^TFields3;
  TFields4=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..260] of byte; Num7: word) end;
  PFields4=^TFields4;
  TFields5=record case byte of 0: (Buf192: array[0..21] of byte; Val2: byte) end; PFields5=^TFields5;
  TFields6=record case byte of 0: (Buf191: array[0..4] of byte; Buf193: array[0..1] of byte) end;
  PFields6=^TFields6;
  TFields7=record case byte of 0: (Buf191: array[0..322] of byte; Num8: word) end; PFields7=^TFields7;
  TFields8=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..295] of byte; Buf194: array[0..1] of TByteArray9);
  2: (
  Buf195: array[0..297] of byte; Val3: byte); 3: (Buf196: array[0..260] of byte; Num7: word); 4: (Buf197: array[0..261] of
byte; Val4: byte); 5: (Buf198: array[0..260] of byte; Val5: byte) end; PFields8=^TFields8;
  TFields9=record case byte of 0: (Buf192: array[0..21] of byte; Val2: byte) end; PFields9=^TFields9;
  TFields10=record case byte of 0: (Num9: word); 1: (Buf199: array[0..3] of byte; Val6: byte); 2: (Buf200: array[0..1] of
byte; Idx: integer); 3: (Buf201: array[0..4] of byte; Total10: longint) end; PFields10=^TFields10;
  TFields11=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..322] of byte; Num8: word); 2: (
  Buf195: array[0..322] of byte; Idx2: integer); 3: (Buf196: array[0..326] of byte; Num10: word); 4: (Buf197:
  array[0..295] of
byte; Buf194: array[0..1] of TByteArray9); 5: (Buf198: array[0..330] of byte; Num11: word); 6: (Buf202: array[0..346] of
  byte;
Total11: longint) end; PFields11=^TFields11;
  TFields12=record case byte of 0: (Val7: byte) end; PFields12=^TFields12;
  TFields13=record case byte of 0: (Num9: word); 1: (Buf199: array[0..1] of byte; Num12: word); 2: (Buf200: array[0..3] of
byte; Val6: byte) end; PFields13=^TFields13;
  TFields14=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..324] of byte; Total12: longint); 2: (
  Buf195: array[0..330] of byte; Num11: word); 3: (Buf196: array[0..296] of byte; Val8: byte); 4: (Buf197: array[0..304]
  of
byte; Val9: byte) end; PFields14=^TFields14;
  TFields15=record case byte of 0: (Val7: byte) end; PFields15=^TFields15;
  TFields16=record case byte of 0: (Buf203: array[0..4] of byte; Addr2: pointer) end; PFields16=^TFields16;
  TFields17=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..3] of byte; Val10: byte); 2: (Buf195:
  array[0..361]
of byte; Val11: byte) end; PFields17=^TFields17;
  TFields18=record case byte of 0: (Total9: longint) end; PFields18=^TFields18;
  TFields19=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..353] of byte; Val12: byte); 2: (
  Buf195: array[0..353] of byte; Temp: TByteArray8); 3: (Buf196: array[0..351] of byte; Val13: byte); 4: (Buf197:
  array[0..295] of byte;
 Val14: byte); 5: (Buf198: array[0..334] of byte; Total13: longint); 6: (Buf202: array[0..260] of byte; Num7: word); 7: (
  Buf204: array[0..370] of byte; Num13: word); 8: (Buf205: array[0..361] of byte; Val11: byte); 9: (Buf206: array[0..363]
  of
byte; Val15: byte); 10: (Buf207: array[0..372] of byte; Num14: word); 11: (Buf208: array[0..3] of byte; Val10: byte); 12:
  (
  Buf209: array[0..300] of byte; Total14: longint); 13: (Buf210: array[0..382] of byte; Num15: word); 14: (
  Buf211: array[0..322] of byte; Num8: word); 15: (Buf212: array[0..364] of byte; Num16: word); 16: (Buf213: array[0..364]
of byte; Idx3: integer); 17: (Buf214: array[0..366] of byte; Val16: byte); 18: (Buf215: array[0..297] of byte;
Val3: byte); 19: (Buf216: array[0..296] of byte; Val8: byte); 20: (Buf217: array[0..298] of byte; Num17: word); 21: (
  Buf218: array[0..338] of byte; Total15: longint) end; PFields19=^TFields19;
  TFields20=record case byte of 0: (Total9: longint); 1: (Buf219: array[0..22] of byte; Num18: word); 2: (Buf220:
  array[0..349]
of byte; Val17: byte); 3: (Buf221: array[0..21] of byte; Val2: byte); 4: (Buf222: array[0..377] of byte; Val18: byte); 5:
  (
  Buf223: array[0..347] of byte; Num19: word); 6: (Buf224: array[0..345] of byte; Num20: word) end;
  PFields20=^TFields20;
  TFields21=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..296] of byte; Val8: byte); 2: (
  Buf195: array[0..353] of byte; Val12: byte); 3: (Buf196: array[0..353] of byte; Temp: TByteArray8); 4: (Buf197:
  array[0..352] of byte;
 Val19: byte); 5: (Buf198: array[0..362] of byte; Val20: byte); 6: (Buf202: array[0..350] of byte; Val21: byte); 7: (
  Buf204: array[0..351] of byte; Val13: byte); 8: (Buf205: array[0..361] of byte; Val11: byte); 9: (Buf206: array[0..370]
  of
byte; Num13: word); 10: (Buf207: array[0..324] of byte; Num21: word); 11: (Buf208: array[0..295] of byte;
  Buf225: array[0..1] of record v: word; f: array[1..7] of byte end); 12: (Buf209: array[0..370] of byte;
Idx4: integer); 13: (Buf210: array[0..330] of byte; Num11: word); 14: (Buf211: array[0..332] of byte; Idx5: integer);
15: (Buf212: array[0..332] of byte; Num22: word); 16: (Buf213: array[0..381] of byte; Val22: byte); 17: (
  Buf214: array[0..328] of byte; Num6: word) end; PFields21=^TFields21;
  TFields22=record case byte of 0: (Total9: longint); 1: (Buf219: array[0..22] of byte; Num18: word); 2: (Buf220:
  array[0..377]
of byte; Val18: byte); 3: (Buf221: array[0..345] of byte; Num20: word); 4: (Buf222: array[0..21] of byte; Val2: byte); 5:
  (
  Buf223: array[0..347] of byte; Num19: word) end; PFields22=^TFields22;
  TFields23=record case byte of 0: (Buf191: array[0..351] of byte; Val13: byte) end; PFields23=^TFields23;
  TFields24=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..295] of byte; Val14: byte); 2: (
  Buf195: array[0..384] of byte; Temp2: TCallBack6); 3: (Buf196: array[0..326] of byte; Num10: word); 4: (Buf197:
  array[0..295]
of byte; Buf194: array[0..1] of TByteArray9); 5: (Buf198: array[0..260] of byte; Num7: word) end;
  PFields24=^TFields24;
  TFields25=record case byte of 0: (Buf192: array[0..558] of byte; Val23: byte); 1: (Buf219: array[0..257] of byte;
Val24: byte); 2: (Buf220: array[0..41] of byte; Temp3: string); 3: (Buf221: array[0..41] of byte; Temp4: TStr79); 4: (
  Buf222: array[0..257] of byte; Temp5: string); 5: (Buf223: array[0..404] of byte; Temp6: file); 6: (Total9: longint);
  7: (
  Buf226: array[0..557] of byte; Val25: byte); 8: (Buf227: array[0..548] of byte; Total16: longint); 9: (Buf228:
  array[0..341] of
byte; Total17: longint); 10: (Buf229: array[0..37] of byte; Total18: longint); 11: (Buf230: array[0..536] of byte;
Total19: longint); 12: (Buf231: array[0..544] of byte; Total20: longint); 13: (Buf232: array[0..540] of byte;
Total21: longint); 14: (Buf233: array[0..337] of byte; Total22: longint) end; PFields25=^TFields25;
  TFields26=record case byte of 0: (Buf203: array[0..4] of byte; Addr2: pointer); 1: (Buf199: array[0..4] of byte;
Total10: longint) end; PFields26=^TFields26;
  TFields27=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..334] of byte; Total13: longint); 2: (
  Buf195: array[0..338] of byte; Total15: longint); 3: (Buf196: array[0..342] of byte; Total8: longint); 4: (Buf197:
  array[0..346]
of byte; Total11: longint); 5: (Buf198: array[0..376] of byte; Num23: word); 6: (Buf202: array[0..384] of byte;
Addr3: pointer); 7: (Buf204: array[0..361] of byte; Val11: byte); 8: (Buf205: array[0..381] of byte; Val22: byte); 9: (
  Buf206: array[0..369] of byte; Val26: byte); 10: (Buf207: array[0..300] of byte; Val27: byte); 11: (Buf208:
  array[0..300] of
byte; Buf234: array[0..1] of TByteArray9) end; PFields27=^TFields27;
  TFields28=record case byte of 0: (Buf192: array[0..3] of byte; Val28: byte); 1: (Buf219: array[0..21] of byte; Val2:
  byte);
 2: (Buf220: array[0..363] of byte; Num24: word); 3: (Buf221: array[0..22] of byte; Num18: word); 4: (Buf222:
  array[0..367] of
byte; Num25: word); 5: (Buf223: array[0..365] of byte; Num26: word); 6: (Buf224: array[0..392] of byte; Addr4: pointer)
end; PFields28=^TFields28;
  TFields29=record case byte of 0: (Buf191: array[0..300] of byte; Buf234: array[0..1] of TByteArray9); 1: (Buf190:
  array[0..300]
of byte; Val27: byte) end; PFields29=^TFields29;
  TFields30=record case byte of 0: (Buf191: array[0..4] of byte; Buf193: array[0..1] of byte) end;
  PFields30=^TFields30;
  TFields31=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..324] of byte; Total12: longint); 2: (
  Buf195: array[0..330] of byte; Num11: word); 3: (Buf196: array[0..328] of byte; Num6: word); 4: (Buf197: array[0..293]
  of
byte; Num27: word); 5: (Buf198: array[0..338] of byte; Total15: longint); 6: (Buf202: array[0..334] of byte; Total13:
  longint);
 7: (Buf204: array[0..346] of byte; Total11: longint); 8: (Buf205: array[0..342] of byte; Total8: longint); 9: (
  Buf206: array[0..295] of byte; Val14: byte) end; PFields31=^TFields31;
  TFields32=record case byte of 0: (Buf192: array[0..347] of byte; Num19: word) end; PFields32=^TFields32;
  TFields33=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..322] of byte; Num8: word); 2: (
  Buf195: array[0..328] of byte; Num6: word); 3: (Buf196: array[0..332] of byte; Num22: word); 4: (Buf197: array[0..293]
  of
byte; Num27: word); 5: (Buf198: array[0..297] of byte; Val3: byte); 6: (Buf202: array[0..4] of byte; Val29: byte); 7: (
  Buf204: array[0..278] of byte; Val30: byte); 8: (Buf205: array[0..280] of byte; Val31: byte); 9: (Buf206: array[0..282]
  of
byte; Temp7: TByteArray8) end; PFields33=^TFields33;
  TFields34=record case byte of 0: (Buf192: array[0..28] of byte; Num28: word); 1: (Buf219: array[0..21] of byte;
Val2: byte) end; PFields34=^TFields34;
  TFields35=record case byte of 0: (Buf191: array[0..326] of byte; Num10: word); 1: (Buf190: array[0..295] of byte;
  Buf194: array[0..1] of TByteArray9); 2: (Buf195: array[0..282] of byte; Val32: byte) end; PFields35=^TFields35;
  TFields36=record case byte of 0: (Buf192: array[0..4] of byte; Total23: longint) end; PFields36=^TFields36;
  TFields37=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..282] of byte; Temp7: TByteArray8); 2: (
  Buf195: array[0..298] of byte; Num17: word); 3: (Buf196: array[0..300] of byte; Total14: longint); 4: (Buf197:
  array[0..300] of
byte; Addr5: pointer); 5: (Buf198: array[0..263] of byte; Val33: byte); 6: (Buf202: array[0..267] of byte; Val34: byte);
7: (Buf204: array[0..298] of byte; Idx6: integer); 8: (Buf205: array[0..278] of byte; Val30: byte); 9: (Buf206:
  array[0..328]
of byte; Num6: word); 10: (Buf207: array[0..264] of byte; Val35: byte); 11: (Buf208: array[0..279] of byte;
Val36: byte); 12: (Buf209: array[0..265] of byte; Val37: byte); 13: (Buf210: array[0..280] of byte; Val31: byte); 14: (
  Buf211: array[0..266] of byte; Val38: byte); 15: (Buf212: array[0..281] of byte; Val39: byte); 16: (Buf213:
  array[0..275]
of byte; Val40: byte); 17: (Buf214: array[0..290] of byte; Val41: byte); 18: (Buf215: array[0..276] of byte;
Val42: byte); 19: (Buf216: array[0..291] of byte; Val43: byte); 20: (Buf217: array[0..277] of byte; Val44: byte); 21: (
  Buf218: array[0..292] of byte; Val45: byte); 22: (Buf235: array[0..4] of byte; Val29: byte); 23: (Buf236: array[0..267]
  of
byte; Temp8: TByteArray8); 24: (Buf237: array[0..297] of byte; Val3: byte) end; PFields37=^TFields37;
  TFields38=record case byte of 0: (Buf192: array[0..28] of byte; Num28: word); 1: (Buf219: array[0..21] of byte;
Val2: byte); 2: (Buf220: array[0..3] of byte; Val28: byte) end; PFields38=^TFields38;
  TFields39=record case byte of 0: (Buf191: array[0..364] of byte; Num16: word); 1: (Buf190: array[0..322] of byte;
Idx2: integer); 2: (Buf195: array[0..372] of byte; Num14: word) end; PFields39=^TFields39;
  TFields40=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..300] of byte; Total14: longint); 2: (
  Buf195: array[0..262] of byte; Val46: byte); 3: (Buf196: array[0..298] of byte; Idx6: integer) end;
  PFields40=^TFields40;
  TFields41=record case byte of 0: (Total9: longint); 1: (Buf219: array[0..349] of byte; Val17: byte); 2: (
  Buf220: array[0..41] of byte; Val47: byte); 3: (Buf221: array[0..41] of byte; Temp4: TStr79); 4: (Buf222: array[0..41]
  of byte;
Temp3: string); 5: (Buf223: array[0..325] of byte; Temp9: TCallBack2); 6: (Buf224: array[0..380] of byte;
Temp10: TCallBack6); 7: (Buf226: array[0..548] of byte; Total16: longint); 8: (Buf227: array[0..329] of byte;
Temp11: TCallBack3); 9: (Buf228: array[0..377] of byte; Val18: byte); 10: (Buf229: array[0..392] of byte;
Temp12: TCallBack6) end; PFields41=^TFields41;
  TFields42=record case byte of 0: (Buf191: array[0..364] of byte; Num16: word); 1: (Buf190: array[0..322] of byte;
Idx2: integer); 2: (Buf195: array[0..372] of byte; Num14: word) end; PFields42=^TFields42;
  TFields43=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..296] of byte; Val8: byte) end;
  PFields43=^TFields43;
  TFields44=record case byte of 0: (Addr6: pointer) end; PFields44=^TFields44;
  TFields45=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..353] of byte; Val12: byte); 2: (
  Buf195: array[0..353] of byte; Temp: TByteArray8); 3: (Buf196: array[0..260] of byte; Num7: word); 4: (Buf197:
  array[0..370] of byte;
 Num13: word); 5: (Buf198: array[0..262] of byte; Val46: byte) end; PFields45=^TFields45;
  TFields46=record case byte of 0: (Total9: longint); 1: (Buf219: array[0..22] of byte; Num18: word); 2: (Buf220:
  array[0..21]
of byte; Val2: byte) end; PFields46=^TFields46;
  TFields47=record case byte of 0: (Addr: pointer) end; PFields47=^TFields47;
  TFields48=record case byte of 0: (Total9: longint) end; PFields48=^TFields48;
  TFields49=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..295] of byte; Val14: byte); 2: (
  Buf195: array[0..338] of byte; Total15: longint); 3: (Buf196: array[0..346] of byte; Total11: longint) end;
  PFields49=^TFields49;
  TFields50=record case byte of 0: (Buf192: array[0..404] of byte; Temp6: file); 1: (Buf219: array[0..557] of byte;
Val25: byte); 2: (Buf220: array[0..41] of byte; Temp3: string); 3: (Buf221: array[0..41] of byte; Temp4: TStr79); 4: (
Total9: longint); 5: (Buf223: array[0..558] of byte; Val23: byte); 6: (Buf224: array[0..341] of byte; Total17: longint);
  7: (
  Buf226: array[0..349] of byte; Val17: byte); 8: (Buf227: array[0..548] of byte; Total16: longint); 9: (Buf228:
  array[0..37] of
byte; Total18: longint) end; PFields50=^TFields50;
  TFields51=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..350] of byte; Val21: byte); 2: (
  Buf195: array[0..367] of byte; Num29: word); 3: (Buf196: array[0..374] of byte; Num30: word) end;
  PFields51=^TFields51;
  TFields52=record case byte of 0: (Buf192: array[0..248] of byte; Val48: byte); 1: (Buf219: array[0..253] of byte;
Num31: word); 2: (Total9: longint) end; PFields52=^TFields52;
  TFields53=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..367] of byte; Num29: word); 2: (
  Buf195: array[0..350] of byte; Val21: byte); 3: (Buf196: array[0..374] of byte; Num30: word); 4: (Buf197: array[0..353]
  of
byte; Val12: byte); 5: (Buf198: array[0..378] of byte; Val49: byte); 6: (Buf202: array[0..326] of byte; Num10: word); 7: (
  Buf204: array[0..295] of byte; Buf194: array[0..1] of TByteArray9); 8: (Buf205: array[0..353] of byte; Temp:
  TByteArray8); 9: (
  Buf206: array[0..379] of byte; Num32: word); 10: (Buf207: array[0..330] of byte; Num11: word); 11: (Buf208:
  array[0..352] of
byte; Val19: byte); 12: (Buf209: array[0..330] of byte; Idx7: integer); 13: (Buf210: array[0..328] of byte;
Idx8: integer); 14: (Buf211: array[0..376] of byte; Num23: word) end; PFields53=^TFields53;
  TFields54=record case byte of 0: (Buf192: array[0..377] of byte; Val18: byte); 1: (Buf219: array[0..369] of byte;
Temp13: TByteArray8); 2: (Buf220: array[0..357] of byte; Total24: longint); 3: (Buf221: array[0..349] of byte; Temp14:
  TByteArray8); 4: (
  Buf222: array[0..369] of byte; Val50: byte); 5: (Buf223: array[0..378] of byte; Num33: word); 6: (Buf224: array[0..22]
  of byte;
 Num18: word); 7: (Total9: longint); 8: (Buf227: array[0..32] of byte; Num34: word); 9: (Buf228: array[0..28] of byte;
Num28: word); 10: (Buf229: array[0..384] of byte; Temp15: TCallBack16); 11: (Buf230: array[0..548] of byte; Total16:
  longint);
 12: (Buf231: array[0..34] of byte; Num35: word); 13: (Buf232: array[0..341] of byte; Total17: longint); 14: (
  Buf233: array[0..337] of byte; Total22: longint); 15: (Buf238: array[0..388] of byte; Temp16: TCallBack6); 16: (
  Buf239: array[0..325] of byte; Temp9: TCallBack2) end; PFields54=^TFields54;
  TFields55=record case byte of 0: (Buf203: array[0..1] of byte; Num12: word); 1: (Buf199: array[0..4] of byte;
Addr2: pointer); 2: (Buf200: array[0..1] of byte; Val51: byte) end; PFields55=^TFields55;
  TFields56=record case byte of 0: (Buf240: array[0..1] of byte; Num36: word) end; PFields56=^TFields56;
  TFields57=record case byte of 0: (Buf241: array[0..1] of byte; Num37: word) end; PFields57=^TFields57;
  TFields58=record case byte of 0: (Temp17: TByteArray9); 99: (Buf242: array[1..9] of byte) end;
  TFields59=record case byte of 0: (Addr: pointer) end; PFields58=^TFields59;
  TFields60=record case byte of 0: (Buf192: array[0..333] of byte; Temp18: TCallBack6); 1: (Total9: longint) end;
  PFields59=^TFields60;
  TFields61=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..350] of byte; Val21: byte); 2: (
  Buf195: array[0..367] of byte; Num29: word); 3: (Buf196: array[0..374] of byte; Num30: word) end;
  PFields60=^TFields61;
  TFields62=record case byte of 0: (Total9: longint); 1: (Buf219: array[0..36] of byte; Val52: byte) end;
  PFields61=^TFields62;
  TFields63=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..367] of byte; Num29: word); 2: (
  Buf195: array[0..350] of byte; Val21: byte); 3: (Buf196: array[0..374] of byte; Num30: word); 4: (Buf197: array[0..353]
  of
byte; Val12: byte); 5: (Buf198: array[0..353] of byte; Temp: TByteArray8); 6: (Buf202: array[0..366] of byte; Val16:
  byte); 7: (
  Buf204: array[0..364] of byte; Num16: word); 8: (Buf205: array[0..322] of byte; Idx2: integer); 9: (Buf206:
  array[0..351] of
byte; Val13: byte); 10: (Buf207: array[0..363] of byte; Val15: byte); 11: (Buf208: array[0..369] of byte; Val26: byte);
12: (Buf209: array[0..300] of byte; Addr5: pointer); 13: (Buf210: array[0..298] of byte; Num17: word); 14: (
  Buf211: array[0..298] of byte; Idx6: integer); 15: (Buf212: array[0..300] of byte; Total14: longint); 16: (
  Buf213: array[0..338] of byte; Total15: longint); 17: (Buf214: array[0..346] of byte; Total11: longint); 18: (
  Buf215: array[0..352] of byte; Val19: byte); 19: (Buf216: array[0..376] of byte; Num23: word) end;
  PFields62=^TFields63;
  TFields64=record case byte of 0: (Buf192: array[0..377] of byte; Val18: byte); 1: (Buf219: array[0..369] of byte;
Temp13: TByteArray8); 2: (Buf220: array[0..369] of byte; Val50: byte); 3: (Buf221: array[0..378] of byte; Num33: word);
  4: (
  Buf222: array[0..22] of byte; Num18: word); 5: (Total9: longint); 6: (Buf224: array[0..345] of byte; Num20: word); 7: (
  Buf226: array[0..396] of byte; Temp19: TCallBack17); 8: (Buf227: array[0..548] of byte; Total16: longint); 9: (
  Buf228: array[0..337] of byte; Total22: longint); 10: (Buf229: array[0..341] of byte; Total17: longint); 11: (
  Buf230: array[0..357] of byte; Total24: longint); 12: (Buf231: array[0..349] of byte; Temp14: TByteArray8); 13: (
  Buf232: array[0..400]
of byte; Temp20: TCallBack6); 14: (Buf233: array[0..4] of byte; Total23: longint); 15: (Buf238: array[0..347] of byte;
Num19: word); 16: (Buf239: array[0..325] of byte; Temp9: TCallBack2) end; PFields63=^TFields64;
  TFields65=record case byte of 0: (Addr: pointer) end; PFields64=^TFields65;
  TFields66=record case byte of 0: (Buf192: array[0..333] of byte; Temp18: TCallBack6) end; PFields65=^TFields66;
  TDataFields=record case byte of 0: (z: array[1..8] of byte); 1: (v: array[0..1] of byte) end;
var
  BPlusMaskView: TByteArray8 absolute BPlusMask;
  BPlusDefaultsView: TByteArray8 absolute BPlusDefaults;
  BlockProtocolsBuffer: array[0..1] of TStr10 absolute BlockProtocols;
  Crc16TableBuffer: array[0..1] of word absolute Crc16Table;
  InfoAddrView: TCallBack absolute InfoAddr;
  UIAddr2View: TCallBack2 absolute UIAddr2;
  UIAddr3View: TCallBack3 absolute UIAddr3;
  FaxCAddr3View: TCallBack9 absolute FaxCAddr3;
{ Flag is set. }
function FlagIsSet(Flags, FlagMask: word): byte; inline($5A/$58/$21/$D0/$74/$02/$B0/$01);
{ Convert the number to text. }
function ProtoMsgFormatNumber(Arg: longint): string;
var
  Buf243: array[1..256] of byte;
  Temp21: string absolute Buf243;
begin
  str(Arg, Temp21);
  ProtoMsgFormatNumber := Temp21;
end;
{ Get proto msg. }
function GetProtoMsg(Arg: integer): word;
begin
  GetProtoMsg := (Arg + 1) mod 10;
end;
{ Run proto msg. }
procedure RunProtoMsg(Arg: pointer; Arg2: byte);
begin
  with PFields(Arg)^ do begin
    with PFields2(Addr)^ do begin
      UIAddr2View(Total9, Arg2);
    end;
    inc(Total8, 1);
  end;
end;
{ Get proto msg. }
function GetProtoMsg2(Arg: pointer; Arg2: word): word;
begin
  with PFields3(Arg)^ do begin
    if Arg2=Num6 then begin
      GetProtoMsg2 := 1;
    end else begin
      GetProtoMsg2 := Arg2 + 1;
    end;
  end;
end;
{ Run proto msg. }
procedure RunProtoMsg2(Arg: pointer; Arg2: byte);
  { Get proto msg. }
  function GetProtoMsg3(Val53: byte; Num38: word): word;
  begin
    GetProtoMsg3 := (Crc16TableBuffer[((Num38 shr 8) xor Val53) and 255]) xor (Num38 shl 8);
  end;
begin
  with PFields4(Arg)^ do begin
    with PFields5(Addr)^ do begin
      if Val2=3 then begin
        Num7 := GetProtoMsg3(Arg2, Num7);
      end else begin
        Num7 := Num7 shl 1;
        if Num7>255 then begin
          Num7 := (Num7 and 255) + 1;
        end;
        Num7 := Arg2 + Num7;
        if Num7>255 then begin
          Num7 := (Num7 and 255) + 1;
        end;
      end;
    end;
  end;
end;
{ Run proto msg. }
procedure RunProtoMsg3(Arg: pointer; Arg2: byte);
begin
  with PFields6(Arg)^ do begin
    if Buf193[Arg2]<>0 then begin
      RunProtoMsg(Arg, 16);
      RunProtoMsg(Arg, Buf193[Arg2]);
    end else begin
      RunProtoMsg(Arg, Arg2);
    end;
  end;
end;
{ Run proto msg. }
procedure RunProtoMsg4(Arg: longint);
begin
  with PFields7(pointer(Arg))^ do begin
    RunProtoMsg(pointer(Arg), 16);
    RunProtoMsg(pointer(Arg), Num8 + 48);
  end;
end;
{ Run proto msg. }
procedure RunProtoMsg5(Arg: longint);
begin
  RunProtoMsg(pointer(Arg), 21);
end;
{ Process proto msg. }
procedure ProcessProtoMsg(Arg: pointer; Arg2: word);
var
  Buf244: array[1..2] of byte;
  Idx9: integer absolute Buf244;
begin
  with PFields8(Arg)^ do begin
    with PFields9(Addr)^ do begin
      with PFields10(@Buf194[Arg2])^ do begin
        if (Val3<>0) and (Val2=3) then begin
          Num7 := 65535;
        end else begin
          Num7 := 0;
        end;
        RunProtoMsg(Arg, 16);
        RunProtoMsg(Arg, 66);
        RunProtoMsg(Arg, Num9 + 48);
        RunProtoMsg2(Arg, Num9 + 48);
        RunProtoMsg(Arg, Val6);
        RunProtoMsg2(Arg, Val6);
        for Idx9 := 1 to Idx do begin
          RunProtoMsg3(Arg, POctetAt0(Total10)^[Idx9]);
          RunProtoMsg2(Arg, POctetAt0(Total10)^[Idx9]);
        end;
      end;
      RunProtoMsg(Arg, 3);
      RunProtoMsg2(Arg, 3);
      if (Val3<>0) and (Val2=3) then begin
        RunProtoMsg3(Arg, Val4);
      end;
    end;
    RunProtoMsg3(Arg, Val5);
  end;
end;
{ Set proto msg. }
procedure SetProtoMsg(Arg: pointer; Arg2: byte; Arg3: word);
begin
  with PFields11(Arg)^ do begin
    with PFields12(Addr)^ do begin
      Num8 := GetProtoMsg(Idx2);
      with PFields13(@Buf194[Num10])^ do begin
        Num9 := Num8;
        Num12 := Arg3;
        Val6 := Arg2;
      end;
      ProcessProtoMsg(Arg, Num10);
      Num10 := GetProtoMsg2(Arg, Num10);
      inc(Num11);
      inc(Total11, 1);
    end;
  end;
end;
{ Copy the data to the destination. }
procedure ProtoMsgCopyData(Arg: pointer; Arg2: string);
begin
  with PFields14(Arg)^ do begin
    with PFields15(Addr)^ do begin
      Total12 := 65537;
      Num11 := 0;
      Val8 := 1;
      with PFields16(@Val9)^ do begin
        move(TOctetView6(Arg2).v, Addr2^, TOctetView5(Arg2).v);
      end;
    end;
  end;
  SetProtoMsg(Arg, 70, TOctetView5(Arg2).v);
end;
{ Set proto msg. }
procedure SetProtoMsg2(Arg: pointer; var Arg2);
label Branch;
begin
  with PFields17(Arg)^ do begin
    with PFields18(Addr)^ do begin
      Val10 := 0;
      if Val11<>0 then begin
        goto Branch;
      end;
      InfoAddrView(Total9, @Arg2);
      if byte(Arg2)<>16 then begin
        exit;
      end;
      Branch: ;
      Val10 := 1;
      if UIAddr3View(Total9)<>0 then begin
        Val11 := 0;
        InfoAddrView(Total9, @Arg2);
        if byte(Arg2)<96 then begin
          byte(Arg2) := byte(Arg2) and 31;
        end else begin
          byte(Arg2) := (byte(Arg2) and 31) or 128;
        end;
      end else begin
        Val11 := 1;
      end;
    end;
  end;
end;
{ Start the timeout. }
function ProtoMsgStartTimer(Arg: pointer): byte;
var
  Buf244: byte;
  Val54: byte absolute Buf244;
begin
  ProtoMsgStartTimer := 0;
  with PFields19(Arg)^ do begin
    with PFields20(Addr)^ do begin
      if UIAddr3View(Total9)<>0 then begin
        NewTimer(Val12, Num18);
      end;
      if TimerExpired(Temp)<>0 then begin
        FaxCAddr3View(Total9, 12923);
        ProtoMsgStartTimer := 1;
      end else begin
        case Val13 of
          0: begin
            if UIAddr3View(Total9)<>0 then begin
              InfoAddrView(Total9, @Val54);
              case Val54 of
                16: begin
                  Val13 := 1;
                end;
                5: begin
                  Val13 := 8;
                end;
              end;
            end;
          end;
          1: begin
            if UIAddr3View(Total9)<>0 then begin
              InfoAddrView(Total9, @Val54);
              case Val54 of
                66: begin
                  Val13 := 2;
                end;
                59: begin
                  Val13 := 0;
                end;
                5: begin
                  Val13 := 8;
                end;
                else begin
                  Val13 := 0;
                end;
              end;
            end;
          end;
          2: begin
            if Val14<>0 then begin
              NewTimer(Val17, 1);                                       { Start the timeout. }
              Total13 := 2;
            end;
            if UIAddr3View(Total9)<>0 then begin
              InfoAddrView(Total9, @Val54);
              if Val54 in [5] then begin
                Val13 := 8;
              end else begin
                if Val2=3 then begin
                  Num7 := 65535;
                end else begin
                  Num7 := 0;
                end;
                RunProtoMsg2(Arg, Val54);
                Num13 := Val54 - 48;
                Val13 := 3;
              end;
            end;
          end;
          3: begin
            if UIAddr3View(Total9)<>0 then begin
              SetProtoMsg2(Arg, Val54);
              if Val11<>0 then begin
                exit;
              end;
              RunProtoMsg2(Arg, Val54);
              Val15 := Val54;
              Num14 := 1;
              Val13 := 4;
            end;
          end;
          4: begin
            while UIAddr3View(Total9)<>0 do begin
              SetProtoMsg2(Arg, Val54);
              if Val11<>0 then begin
                exit;
              end;
              RunProtoMsg2(Arg, Val54);
              if (Val54=3) and (Val10=0) then begin
                Val13 := 5;
                exit;
              end else begin
                POctetAt0(Total14)^[Num14] := Val54;
                inc(Num14);
              end;
            end;
          end;
          5: begin
            if UIAddr3View(Total9)<>0 then begin
              SetProtoMsg2(Arg, Val54);
              if Val11<>0 then begin
                exit;
              end;
              if Val2=3 then begin
                RunProtoMsg2(Arg, Val54);
                Val13 := 6;
              end else begin
                Num15 := Val54;
                Val13 := 7;
              end;
            end;
          end;
          6: begin
            if UIAddr3View(Total9)<>0 then begin
              SetProtoMsg2(Arg, Val54);
              if Val11<>0 then begin
                exit;
              end;
              RunProtoMsg2(Arg, Val54);
              Num15 := 0;
              Val13 := 7;
            end;
          end;
          7: begin
            if Num15<>Num7 then begin
              FaxCAddr3View(Total9, 19915);
              Val18 := 1;
              Val13 := 9;
            end else begin
              if Val15=70 then begin
                Val13 := 10;
              end else begin
                if Num13=Num8 then begin
                  FaxCAddr3View(Total9, 19903);
                  Val18 := 1;
                  Val13 := 8;
                end else begin
                  if Num13<>Num16 then begin
                    if GetProtoMsg(Idx3)<>Num13 then begin
                      FaxCAddr3View(Total9, 19904);
                      Val18 := 1;
                      Val13 := 0;
                    end else begin
                      Val13 := 0;
                    end;
                  end else begin
                    Val13 := 10;
                  end;
                end;
              end;
            end;
          end;
          9: begin
            inc(Num19);
            inc(Num20);
            if Num20>10 then begin
              ProtoMsgStartTimer := 1;
              exit;
            end;
            if (Val16=0) or (Val3=0) then begin
              Val16 := 1;
              RunProtoMsg5(longint(Arg));
            end;
            Val13 := 0;
          end;
          8: begin
            if Val8=0 then begin
              RunProtoMsg4(longint(Arg));
            end;
            Val13 := 0;
          end;
          10: begin
            if Val8=0 then begin
              Num8 := Num13;
            end;
            Val14 := 0;
            Num17 := Num14;
            inc(Total15, 1);
            ProtoMsgStartTimer := 1;
          end;
        end;
      end;
    end;
  end;
end;
{ Start the timeout. }
function ProtoMsgStartTimer2(Arg: pointer): byte;
var
  Val55: byte;
  Val56: byte;
  Num39: word absolute Val56;
  Val57: byte;
  Val58: byte absolute Val57;
  Buf245: array[1..2] of byte;
  Num40: word absolute Buf245;
begin
  with PFields21(Arg)^ do begin
    with PFields22(Addr)^ do begin
      ProtoMsgStartTimer2 := 0;
      if (UIAddr3View(Total9)<>0) and (Val8=0) then begin
        NewTimer(Val12, Num18);
      end;
      if (TimerExpired(Temp)<>0) and (Val19<>13) then begin
        Val19 := 10;
      end;
      case Val19 of
        0: begin
          if UIAddr3View(Total9)<>0 then begin
            InfoAddrView(Total9, @Val58);
            case Val58 of
              16: begin
                Val19 := 1;
              end;
              21: begin
                Val19 := 13;
              end;
              3: begin
                Val19 := 12;
              end;
            end;
          end;
        end;
        1: begin
          if UIAddr3View(Total9)<>0 then begin
            InfoAddrView(Total9, @Val58);
            Val20 := Val58;
            case Val58 of
              48..57: begin
                Val19 := 2;
              end;
              66: begin
                if Val8<>0 then begin
                  Val19 := 5;
                end else begin
                  Val19 := 3;
                end;
              end;
              21: begin
                Val19 := 13;
              end;
              59: begin
                FaxCAddr3View(Total9, 19986);
                Val18 := 1;
                Val19 := 0;
              end;
              else begin
                Val19 := 0;
              end;
            end;
          end;
        end;
        3: begin
          Val21 := 3;
          Num20 := 0;
          Val13 := 2;
          Val19 := 4;
        end;
        4: begin
          if UIAddr3View(Total9)<>0 then begin
            if ProtoMsgStartTimer(Arg)<>0 then begin
              if PortStatus=0 then begin
                Num20 := 0;
                ProtoMsgStartTimer2 := 1;
              end else begin
                Val19 := 0;
              end;
            end;
          end else begin
            if TimerExpired(Temp)<>0 then begin
              Val19 := 0;
            end;
          end;
        end;
        5: begin
          if UIAddr3View(Total9)<>0 then begin
            InfoAddrView(Total9, @Val58);
            if Val58=3 then begin
              SetProtoMsg2(Arg, Val58);
              if Val11<>0 then begin
                Val19 := 6;
              end else begin
                if Val2=3 then begin
                  Val19 := 7;
                end else begin
                  Val19 := 0;
                end;
              end;
            end;
          end;
        end;
        6: begin
          if UIAddr3View(Total9)<>0 then begin
            SetProtoMsg2(Arg, Val58);
            Val19 := 7;
          end;
        end;
        7: begin
          if UIAddr3View(Total9)<>0 then begin
            SetProtoMsg2(Arg, Val58);
            if Val11<>0 then begin
              Val19 := 8;
            end else begin
              Val19 := 0;
            end;
          end;
        end;
        8: begin
          if UIAddr3View(Total9)<>0 then begin
            SetProtoMsg2(Arg, Val58);
            Val19 := 0;
          end;
        end;
        2: begin
          Num13 := Val20 - 48;
          if Buf225[Num21].v=Idx4 then begin
            Num21 := GetProtoMsg2(Arg, Num21);
            dec(Num11);
            if Idx5>0 then begin
              dec(Num22);
            end;
            ProtoMsgStartTimer2 := 1;
            Val19 := 0;
            exit;
          end else begin
            if (Idx4=(Buf225[GetProtoMsg2(Arg, Num21)].v)) and (Num11=2) then begin
              FaxCAddr3View(Total9, 19904);
              dec(Num11, 2);
              Num21 := GetProtoMsg2(Arg, Num21);
              Num21 := GetProtoMsg2(Arg, Num21);
              if Idx5>0 then begin
                dec(Num22);
              end;
              ProtoMsgStartTimer2 := 1;
              Val19 := 0;
              exit;
            end else begin
              if Buf225[Num21].v=(integer(GetProtoMsg(Idx4))) then begin
                if Val22<>0 then begin
                  Val19 := 18;
                end else begin
                  Val19 := 0;
                end;
              end else begin
                if Val8<>0 then begin
                  Val19 := 0;
                end else begin
                  Val19 := 10;
                end;
              end;
            end;
          end;
          Val22 := 0;
        end;
        10: begin
          FaxCAddr3View(Total9, 12923);
          Val18 := 1;
          Val19 := 13;
          NewTimer(Val12, Num18);                                       { Start the timeout. }
        end;
        12: begin
          inc(Num20);
          inc(Num19);
          if (Num20>10) or (Val8<>0) then begin
            ProtoMsgStartTimer2 := 1;
            exit;
          end;
          RunProtoMsg5(longint(Arg));
          Val19 := 0;
        end;
        14: begin
          if UIAddr3View(Total9)<>0 then begin
            InfoAddrView(Total9, @Val58);
            if Val58=16 then begin
              Val19 := 15;
            end;
          end;
        end;
        15: begin
          if UIAddr3View(Total9)<>0 then begin
            InfoAddrView(Total9, @Val58);
            case Val58 of
              66: begin
                if Val8<>0 then begin
                  Val19 := 5;
                end else begin
                  Val19 := 3;
                end;
              end;
              48..57: begin
                Val19 := 16;
              end;
            end;
          end;
        end;
        16: begin
          if UIAddr3View(Total9)<>0 then begin
            InfoAddrView(Total9, @Val58);
            if Val58=16 then begin
              Val19 := 17;
            end;
          end;
        end;
        17: begin
          if UIAddr3View(Total9)<>0 then begin
            InfoAddrView(Total9, @Val58);
            case Val58 of
              66: begin
                if Val8<>0 then begin
                  Val19 := 5;
                end else begin
                  Val19 := 3;
                end;
              end;
              48..57: begin
                Val19 := 2;
              end;
            end;
          end;
        end;
        13: begin
          inc(Num20);
          inc(Num19);
          if (Num20>10) or (Val8<>0) then begin
            FaxCAddr3View(Total9, 19920);
            ProtoMsgStartTimer2 := 1;
            exit;
          end;
          RunProtoMsg(Arg, 5);
          RunProtoMsg(Arg, 5);
          Val19 := 14;
          Val22 := 1;
        end;
        18: begin
          inc(Num22, 3);
          if Idx5>=12 then begin
            Num6 := 1;
          end;
          Num39 := Num21;
          for Num40 := 1 to Num11 do begin
            ProcessProtoMsg(Arg, Num39);
            Num39 := GetProtoMsg2(Arg, Num39);
          end;
          Val22 := 0;
          Val19 := 0;
        end;
        19: begin
          ProtoMsgStartTimer2 := 1;
          Val19 := 0;
        end;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
function ProtoMsgCheckStatus(Arg: pointer; Arg2: byte): byte;
begin
  with PFields23(Arg)^ do begin
    Val13 := Arg2;
  end;
  while true do begin
    if ProtoMsgStartTimer(Arg)<>0 then begin
      ProtoMsgCheckStatus := byte(PortStatus=0);
      exit;
    end;
  end;
end;
{ Check the result of the port operation. }
function ProtoMsgCheckStatus2(Arg: pointer): byte;
var
  Arg4: array[1..4] of byte;
begin
  POctetAt353(longint(Arg))^.v := 0;
  while true do begin
    if ProtoMsgStartTimer2(Arg)<>0 then begin
      ProtoMsgCheckStatus2 := byte(PortStatus=0);
      exit;
    end;
  end;
end;
{ Start the timeout. }
procedure ProtoMsgReadBlock(Arg: pointer);
var
  Buf246: array[1..68] of byte;
  Temp22: string absolute Buf246;
  Temp23: TStr67 absolute Buf246;
  Buf247: array[1..8] of byte;
  Val59: byte absolute Buf247;
  Val60: byte;
  Temp24: string absolute Val60;
  Temp25: TStr8 absolute Val60;
  Buf248: array[1..5] of byte;
  Temp26: string absolute Buf248;
  Temp27: TStr4 absolute Buf248;
  Buf249: array[1..2] of byte;
  Num41: word absolute Buf249;
  Val61: byte;
  Val62: byte absolute Val61;
  Val55: byte;
  Buf250: array[1..6] of byte;
  Val63: byte;
  Val64: byte absolute Val63;
  Temp28: TByteArray8 absolute Val63;
  Val65: byte;
  Val66: byte;
  Idx10: integer absolute Val66;
  Buf251: array[1..79] of byte;
  Val67: byte absolute Buf251;
  Val68: byte;
  Val69: byte absolute Val68;
  Temp29: TStr79 absolute Val68;
  Val70: byte;
  Val71: array[1..2] of byte;
  Val72: byte;
  Total25: longint absolute Val72; label Branch2;
begin
  with PFields24(Arg)^ do begin
    with PFields25(Addr)^ do begin
      Val14 := 0;
      Val23 := 0;
      Val62 := 0;
      if (Val24<>0) and (StrCaseCopyText5(Temp3)='') then begin
        Temp4 := GetStrCase(Temp5)+StrCaseCopyText3(Temp3);
      end;
      assign(Temp6, Temp3);
      reset(Temp6, 1);
      Num41 := ioresult;
      if (Num41<>0) and (Num41<>2) then begin
        FaxCAddr3View(Total9, Num41 + 0);
      end else begin
        if Num41=0 then begin
          Temp2(longint(Arg));
          case Val25 of
            0: begin
              FaxCAddr3View(Total9, 19911);
              goto Branch2;
            end;
            3: begin
              Val14 := 1;
            end;
            1: begin
              FaxCAddr3View(Total9, 19910);
            end;
            2: begin
              Val62 := 1;
            end;
          end;
        end;
        if Val14<>0 then begin
          FaxCAddr3View(Total9, 19989);
          ApAbsPclSetStatus5(Arg, 0, 0);
          NewTimer(Val64, 1);                                           { Start the timeout. }
          Total25 := filesize(Temp6);
          with PFields26(@Buf194[Num10])^ do begin
            seek(Temp6, 0);
            Num7 := 65535;
            repeat
              blockread(Temp6, Addr2^, 512, Num41);
              for Idx10 := 1 to Num41 do begin
                RunProtoMsg2(Arg, POctetAt0(Total10)^[Idx10]);
              end;
              if RemainingTimeInSecs(Temp28)>=10 then begin
                NewTimer(Val64, 1);
                RunProtoMsg(Arg, 16);
                RunProtoMsg(Arg, 59);
                FaxCAddr3View(Total9, 19989);
                ApAbsPclSetStatus5(Arg, 0, 0);
              end;
            until (Num41=0) or (ioresult<>0);
            fillchar(Addr2^, 2048, 0);
            POctetAt03(Total10)^ := 114;
            Temp29 := ProtoMsgFormatNumber(Total25)+' '+ProtoMsgFormatNumber(Num7)+' ';
            move(Val67, POctetAt1(Total10)^.v, Val69);
            SetProtoMsg(Arg, 84, Val69 + 1);
            if ProtoMsgCheckStatus2(Arg)=0 then begin
            end;
            FaxCAddr3View(Total9, 19990);
            ApAbsPclSetStatus5(Arg, 0, 0);
            Total16 := Total25;
            Total17 := Total25;
            Total18 := Total25;
            Total19 := Total25;
            Total20 := Total25;
            Total21 := Total19 + 8192;
            seek(Temp6, Total25);
            SetPortStatus(ioresult);
            if PortStatus<>0 then begin
              SetPortStatus(PortStatus + 10000);
              goto Branch2;
            end;
            Val23 := 1;
            exit;
          end;
        end else begin
          close(Temp6);
          if ioresult=0 then begin
          end;
          if (Num41=0) and (Val14=0) and (Val62=0) then begin
            fsplit(Temp3, Temp23, Temp25, Temp27);
            Val59 := 36;
            Temp4 := Temp22+Temp24+Temp26;
            FaxCAddr3View(Total9, 19910);
          end;
          ApAbsPclSetStatus5(Arg, 0, 0);
          SetPortStatus(0);
          assign(Temp6, Temp3);
          rewrite(Temp6, 1);
          Num41 := ioresult;
          if Num41<>0 then begin
            FaxCAddr3View(Total9, Num41 + 0);
          end else begin
            RunProtoMsg4(longint(Arg));
            Total17 := 0;
            Total22 := 0;
            Total16 := 0;
            Total19 := 0;
            Total20 := 0;
            Total21 := Total19 + 8192;
            Val23 := 1;
            exit;
          end;
        end;
      end;
      Branch2: ;
      close(Temp6);
      if ioresult<>0 then begin
      end;
    end;
  end;
end;
{ Run proto msg. }
procedure RunProtoMsg6(var Arg; Arg2: longint);
begin
  ProtoMsgSetStatus(Arg, Arg2, XferNum3);
end;
{ Check the result of the port operation. }
procedure ProtoMsgSetStatus(var Arg; Arg2: longint; Arg3: word);
var
  Buf244: array[1..2] of byte;
  Num42: word absolute Buf244;
  Buf245: array[1..4] of byte;
  Val73: byte absolute Buf245;
  Total26: longint absolute Buf245;
begin
  SetPortStatus(0);
  ApAbsPclSetStatus(Val73, Arg2, Arg3);
  if PortStatus=0 then begin
    if TryGetMem(Arg, 389)=0 then begin
      FaxCAddr3View(Arg2, 8);
      FreeApAbsPcl4(Val73);
    end else begin
      PLongAt0(longint(Arg))^ := Total26;
      with PFields27(pointer(Arg))^ do begin
        with PFields28(Addr)^ do begin
          Val28 := 9;
          Val2 := 1;
          Total13 := 0;
          Total15 := 0;
          Total8 := 0;
          Total11 := 0;
          case Num24 of
            0..30: begin
              ProtFlag2 := 1;
            end;
            31..120: begin
              ProtFlag2 := 4;
            end;
            else begin
              ProtFlag2 := 16;
            end;
          end;
          Num23 := ProtNum;
          Num18 := 546;
          Addr3 := @RunProtoMsg7;
          Val11 := 0;
          Val22 := 0;
          Num25 := ProtNum2;
          Num26 := ProtNum3;
          Addr4 := @ProtoMsgReadBlock;
        end;
        Val26 := byte(TryGetMem(Val27, 2048)=0);
        Num42 := 1;
        while (Val26=0) and (Num42<=2) do begin
          Val26 := byte(TryGetMem(Buf234[Num42], 2048)=0);
          inc(Num42);
        end;
        if Val26<>0 then begin
          FreeProtoMsg(Arg);
          FaxCAddr3View(Arg2, 8);
        end;
      end;
    end;
  end;
end;
{ Free proto msg. }
procedure FreeProtoMsg(var Arg);
var
  Buf244: array[1..2] of byte;
  Num42: word absolute Buf244;
begin
  FreeApAbsPcl4(pointer(Arg)^);
  with PFields29(pointer(Arg))^ do begin
    for Num42 := 1 to 2 do begin
      ReleaseMem(Buf234[Num42], 2048);
    end;
    ReleaseMem(Val27, 2048);
  end;
  ReleaseMem(Arg, 389);
end;
{ Process proto msg. }
procedure ProcessProtoMsg2(Arg: longint; Arg2: TByteArray8);
var
  Buf252: array[1..2] of byte;
  Num43: word absolute Buf252;
  Buf253: array[1..2] of byte;
  Num44: word absolute Buf253;
  Buf254: array[1..2] of byte;
  Num45: word absolute Buf254;
  Val74: byte;
  Val75: byte absolute Val74;
  Val76: byte;
  Val77: byte absolute Val76;
begin
  with PFields30(pointer(Arg))^ do begin
    Num45 := 0;
    Val77 := 64;
    for Num43 := 0 to 7 do begin
      if Num43=4 then begin
        Num45 := 128;
        Val77 := 96;
      end;
      Val75 := TDataFields(Arg2).v[Num43];
      for Num44 := 0 to 7 do begin
        if (Val75 and 128)<>0 then begin
          Buf193[Num45] := Val77;
        end;
        Val75 := Val75 shl 1;
        inc(Val77);
        inc(Num45);
      end;
    end;
  end;
end;
{ Set proto msg. }
procedure SetProtoMsg3(Arg: pointer);
begin
  with PFields31(Arg)^ do begin
    with PFields32(Addr)^ do begin
      Total12 := 65537;
      Num11 := 0;
      Num6 := 1;
      Num27 := 0;
      Total15 := 0;
      Total13 := 0;
      Total11 := 0;
      Total8 := 0;
      Num19 := 0;
    end;
    Val14 := 0;
  end;
end;
{ Initialise the work area. }
procedure ProtoMsgClearBuffer(Arg: pointer);
begin
  with PFields33(Arg)^ do begin
    with PFields34(Addr)^ do begin
      Num8 := 0;
      Num6 := 1;
      Num22 := 0;
      Num28 := 512;
      Num27 := 0;
      Val3 := 0;
      Val2 := 1;
    end;
    fillchar(Val29, 256, 0);
    fillchar(Val30, 15, 0);
    Val31 := 4;
    Temp7 := BPlusDefaultsView;
  end;
  ProcessProtoMsg2(longint(Arg), BPlusDefaultsView);
end;
{ Copy the data to the destination. }
procedure ProtoMsgCopyData2(Arg: pointer);
begin
  with PFields35(Arg)^ do begin
    with PFields36(@Buf194[Num10])^ do begin
      POctetAt03(Total23)^ := 1;
      POctetAt1(Total23)^.v := 2;
      POctetAt2(Total23)^.v := ProtFlag2;
      POctetAt3(Total23)^.v := 1;
      POctetAt4(Total23)^.v := 1;
      POctetAt5(Total23)^.v := 0;
      move(Val32, POctetAt6(Total23)^.v, 8);
      POctetAt14(Total23)^.v := ProtFlag;
      POctetAt15(Total23)^.v := 0;
      POctetAt16(Total23)^.v := 1;
    end;
  end;
  SetProtoMsg(Arg, 43, 17);
  if ProtoMsgCheckStatus2(Arg)=0 then begin
  end;
end;
{ Copy the data to the destination. }
procedure ProtoMsgCopyData3(Arg: pointer);
var
  Val78: byte;
  Val79: byte absolute Val78;
begin
  with PFields37(Arg)^ do begin
    with PFields38(Addr)^ do begin
      Temp7 := BPlusDefaultsView;
      fillchar(POctetAt0(Total14)^[Num17 + 1], 2048 - Num17, 0);
      move(Addr5^, Val33, 4);
      move(POctetAt6(Total14)^.v, Val34, 11);
      Val79 := byte(Idx6>=14);
      ProcessProtoMsg2(longint(Arg), BPlusMaskView);
      ProtoMsgCopyData2(Arg);
      if Val33<2 then begin
        Val30 := Val33;
      end else begin
        Val30 := 2;
      end;
      if Val30<>0 then begin
        Num6 := 2;
      end;
      if Val35<1 then begin
        Val36 := Val35;
      end else begin
        Val36 := 1;
      end;
      if Val37<ProtFlag2 then begin
        Val31 := Val37;
      end else begin
        Val31 := ProtFlag2;
      end;
      if Val31=0 then begin
        Val31 := 4;
      end;
      Num28 := Val31 * 128;
      if Val38<1 then begin
        Val39 := Val38;
      end else begin
        Val39 := 1;
      end;
      if Val39>0 then begin
        Val2 := 3;
      end;
      if Val40<ProtFlag then begin
        Val41 := Val40;
      end else begin
        Val41 := ProtFlag;
      end;
      if Val42<0 then begin
        Val43 := Val42;
      end else begin
        Val43 := 0;
      end;
      if Val44<1 then begin
        Val45 := Val44;
      end else begin
        Val45 := 1;
      end;
      fillchar(Val29, 256, 0);
      ProcessProtoMsg2(longint(Arg), Temp7);
      if Val79<>0 then begin
        ProcessProtoMsg2(longint(Arg), Temp8);
      end;
      Val3 := 1;
      BlockProtocolsBuffer[Val28] := 'B Plus';
    end;
  end;
end;
{ Set proto msg. }
procedure SetProtoMsg4(Arg: pointer);
begin
  with PFields39(Arg)^ do begin
    Num16 := GetProtoMsg(Idx2);
    Num14 := 1;
  end;
  RunProtoMsg2(Arg, 43);
  if ProtoMsgCheckStatus(Arg, 4)<>0 then begin
    ProtoMsgCopyData3(Arg);
  end;
end;
{ Start the timeout. }
procedure ProtoMsgSetStatusUser(Arg: pointer);
var
  Buf244: array[1..2] of byte;
  Num42: word absolute Buf244;
begin
  with PFields40(Arg)^ do begin
    with PFields41(Addr)^ do begin
      ResetStatus(Arg);
      ShowFirstStatus(Arg);
      case POctetAt03(Total14)^ of
        68: begin
          Val46 := 1;
        end;
        85: begin
          Val46 := 0;
        end;
        else begin
          ProtoMsgCopyData(Arg, 'NUnimplemented Transfer Function');
          FaxCAddr3View(Total9, 19914);
        end;
      end;
      NewTimer(Val17, 1);
      if ((POctetAt1(Total14)^.v)<>65) and ((POctetAt1(Total14)^.v)<>66) then begin
        ProtoMsgCopyData(Arg, 'NUnimplemented File Type');
        FaxCAddr3View(Total9, 19914);
      end;
      Val47 := 0;
      Num42 := 2;
      while ((POctetAt0(Total14)^[Num42])<>0) and (Num42<(Idx6 - 1)) do begin
        inc(Num42);
        Temp4 := Temp3+chr(CountryUpper(POctetAt0(Total14)^[Num42]));
      end;
      case Val46 of
        0: begin
          Temp9(longint(Arg), 4);
          Temp10(longint(Arg));
          if PortStatus<>0 then begin
            ProtoMsgCopyData(Arg, 'AAborted by user');
            if ProtoMsgCheckStatus2(Arg)=0 then begin
            end;
            ShowLastStatus(Arg);
            Temp9(longint(Arg), 2);
            SetPortStatus(19911);
            exit;
          end;
          Total16 := 0;
        end;
        1: begin
          Temp9(longint(Arg), 0);
          if (Temp11(longint(Arg)))=0 then begin
            FaxCAddr3View(Total9, 19919);
            Val18 := 1;
            ProtoMsgCopyData(Arg, 'AFile rejected');
            if ProtoMsgCheckStatus2(Arg)=0 then begin
            end;
            exit;
          end;
          Temp12(longint(Arg));
          if (PortStatus mod 10000)=9911 then begin
            ProtoMsgCopyData(Arg, 'AAborted by user');
            if ProtoMsgCheckStatus2(Arg)=0 then begin
            end;
            ShowLastStatus(Arg);
            Temp9(longint(Arg), 2);
            SetPortStatus(19911);
            exit;
          end;
        end;
      end;
    end;
  end;
end;
{ Set proto msg. }
procedure SetProtoMsg5(Arg: pointer);
begin
  with PFields42(Arg)^ do begin
    Num16 := GetProtoMsg(Idx2);
    Num14 := 1;
  end;
  RunProtoMsg2(Arg, 84);
  if ProtoMsgCheckStatus(Arg, 4)<>0 then begin
    ProtoMsgSetStatusUser(Arg);
  end;
end;
{ Set proto msg. }
procedure SetProtoMsg6(Arg: pointer);
begin
  with PFields43(Arg)^ do begin
    with PFields44(Addr)^ do begin
      Val8 := 0;
      ProtoMsgClearBuffer(Arg);
      PutString(Addr6, #16'++'#16'0');
    end;
  end;
end;
{ Start the timeout. }
procedure ProtoMsgStartTimer3(Arg: pointer; var Arg2; var Arg3);
var
  Val78: byte;
  Val79: byte absolute Val78;
  Buf244: byte;
  Val54: byte absolute Buf244;
  Val56: byte;
  Val80: byte absolute Val56;
begin
  with PFields45(Arg)^ do begin
    with PFields46(Addr)^ do begin
      byte(Arg2) := 0;
      Val79 := 0;
      POctetAt107(Total9)^.v := 1;
      Val54 := 0;
      repeat
        case Val79 of
          0: begin
            NewTimer(Val12, Num18);
            Val79 := 1;
          end;
          1: begin
            if UIAddr3View(Total9)<>0 then begin
              InfoAddrView(Total9, @Val80);
              if Val80=66 then begin
                NewTimer(Val12, Num18);                                 { Start the timeout. }
                Val79 := 2;
              end else begin
                Val79 := 4;
              end;
            end else begin
              if TimerExpired(Temp)<>0 then begin
                Val79 := 4;
              end;
            end;
          end;
          2: begin
            if UIAddr3View(Total9)<>0 then begin
              InfoAddrView(Total9, @Val80);
              if Val2=3 then begin
                Num7 := 65535;
              end else begin
                Num7 := 0;
              end;
              RunProtoMsg2(Arg, Val80);
              Val79 := 3;
              Num13 := Val80 - 48;
            end else begin
              if TimerExpired(Temp)<>0 then begin
                Val79 := 4;
              end;
            end;
          end;
          3: begin
            if UIAddr3View(Total9)<>0 then begin
              InfoAddrView(Total9, @Val80);
              case Val80 of
                43: begin
                  SetProtoMsg3(Arg);
                  SetProtoMsg4(Arg);
                  Val54 := 1;
                end;
                84: begin
                  SetProtoMsg5(Arg);
                  if PortStatus=0 then begin
                    byte(Arg2) := 1;
                    byte(Arg3) := byte(Val46=0);
                  end;
                  Val54 := 1;
                end;
                else begin
                  Val79 := 4;
                end;
              end;
            end else begin
              if TimerExpired(Temp)<>0 then begin
                Val79 := 4;
              end;
            end;
          end;
          4: begin
            Val54 := 1;
          end;
        end;
      until Val54<>0;
      POctetAt107(Total9)^.v := 0;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ProtoMsgSetStatus2(Arg: pointer);
var
  Buf244: array[1..2] of byte;
  Num42: word absolute Buf244;
begin
  with PFields47(Arg)^ do begin
    with PFields48(Addr)^ do begin
      Num42 := PortStatus;
      FaxCAddr3View(Total9, 9902);
      if Num42<>2926 then begin
        SetPortStatus(Num42);
      end;
    end;
  end;
end;
{ Get proto msg. }
function GetProtoMsg4(Arg: pointer): byte;
var
  Arg4: array[1..8] of byte;
begin
  if (PFieldAt121(PLongAt0(PLongAt0(longint(Arg))^)^)^.v)<>0 then begin
    ProtoMsgSetStatus2(Arg);
    GetProtoMsg4 := 1;
  end else begin
    GetProtoMsg4 := 0;
  end;
end;
{ Start the timeout. }
procedure ProtoMsgAssignFile(Arg: pointer);
var
  Buf246: array[1..68] of byte;
  Temp22: string absolute Buf246;
  Temp23: TStr67 absolute Buf246;
  Buf247: array[1..8] of byte;
  Val59: byte absolute Buf247;
  Val60: byte;
  Temp24: string absolute Val60;
  Temp25: TStr8 absolute Val60;
  Buf248: array[1..5] of byte;
  Temp26: string absolute Buf248;
  Temp27: TStr4 absolute Buf248;
  Buf249: array[1..2] of byte;
  Num41: word absolute Buf249;
begin
  with PFields49(Arg)^ do begin
    with PFields50(Addr)^ do begin
      close(Temp6);
      if Val25=1 then begin
        fsplit(Temp3, Temp23, Temp25, Temp27);
        Val59 := 36;
        Temp4 := Temp22+Temp24+Temp26;
        assign(Temp6, Temp3);
        FaxCAddr3View(Total9, 19910);
      end;
      rewrite(Temp6, 1);
      Num41 := ioresult;
      if Num41<>0 then begin
        Val23 := 0;
        FaxCAddr3View(Total9, Num41 + 10000);
        ApAbsPclSetStatus5(Arg, 0, 0);
        ProtoMsgCopyData(Arg, 'CCannot create file');
      end else begin
        Total17 := 0;
        FaxCAddr3View(Total9, 19992);
        ApAbsPclSetStatus5(Arg, 0, 0);
        Val14 := 0;
        Total15 := 0;
        Total11 := 0;
        RunProtoMsg4(longint(Arg));
        NewTimer(Val17, 1);                                             { Start the timeout. }
        Total16 := 0;
        Total18 := 0;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ProtoMsgSetStatus3(Arg: pointer);
begin
  with PFields51(Arg)^ do begin
    with PFields52(Addr)^ do begin
      Val48 := 1;
      Num31 := 0;
      POctetAt107(Total9)^.v := 1;
    end;
    Val21 := 11;
    SetPortStatus(0);
    Num29 := 0;
    Num30 := 0;
  end;
end;
{ Check for timeout. }
function ProtoMsgSetStatusUser2(Arg: pointer): byte;
begin
  with PFields53(Arg)^ do begin
    with PFields54(Addr)^ do begin
      SetPortStatus(Num29);
      case Num29 of
        9902, 9919: begin
        end;
        else begin
          if GetProtoMsg4(Arg)<>0 then begin
            if Val21=19 then begin
              Val21 := 20;
            end else begin
              ProtoMsgCopyData(Arg, 'AAborted by user');
              SetPortStatus(9902);
              Val21 := 18;
            end;
            Val18 := 1;
          end;
        end;
      end;
      if (Val18<>0) or (TimerExpired(Temp13)<>0) then begin
        if Num30<>0 then begin
          SetPortStatus(Num30);
        end;
        Total24 := ElapsedTime(Temp14);
        ApAbsPclSetStatus5(Arg, 0, 0);
        NewTimer(Val50, Num33);                                         { Start the timeout. }
        Val18 := 0;
      end;
      case Val21 of
        11: begin
          NewTimer(Val12, Num18);
          Val21 := 12;
          Val49 := 0;
        end;
        12: begin
          if Val49<>0 then begin
            Val21 := 16;
          end else begin
            with PFields55(@Buf194[Num10])^ do begin
              if (POctetAt93(Total9)^.v)<>0 then begin
                if ((PWordAt8(Total9)^.v)>4106) and (FlagIsSet(Num34, 256)<>0) then begin
                  Num12 := Num28;
                end else begin
                  Num12 := 1024;
                end;
              end else begin
                Num12 := Num28;
              end;
              Val49 := Temp15(longint(Arg), @Addr2^, @Val51);
              if PortStatus=0 then begin
                inc(Total16, Num12);
                Val21 := 13;
                NewTimer(Val12, Num35);                                 { Start the timeout. }
              end else begin
                Num29 := PortStatus;
                ProtoMsgCopyData(Arg, 'EFile read failure');
                Val21 := 18;
              end;
            end;
          end;
        end;
        13: begin
          with PFields56(@Buf194[Num10])^ do begin
            if ((Num36 shl 1) + 10)<OutBuffFree(Total9) then begin
              Val21 := 14;
            end else begin
              if TimerExpired(Temp)<>0 then begin
                ProtoMsgCopyData(Arg, 'ETimeout waiting for output buffer space');
                Val21 := 18;
              end;
            end;
          end;
        end;
        14: begin
          with PFields57(@Buf194[Num10])^ do begin
            SetProtoMsg(Arg, 78, Num37);
            Num32 := Num37;
          end;
          Val18 := 1;
          if Num11=0 then begin
            NewTimer(Val12, Num18);                                     { Start the timeout. }
            Val19 := 0;
          end;
          Val21 := 15;
        end;
        15: begin
          if Idx7<Idx8 then begin
            Val21 := 12;
          end else begin
            if ProtoMsgStartTimer2(Arg)<>0 then begin
              if PortStatus=0 then begin
                Val21 := 12;
                inc(Total17, Num32);
                dec(Total22, Num32);
              end else begin
                Val18 := 1;
                ProtoMsgCopyData(Arg, 'EToo many errors');
                Val21 := 18;
              end;
            end;
          end;
        end;
        16: begin
          with TFields58(Buf194[Num10]) do begin
            POctetAt03(PLongAt5(@Temp17)^.v)^ := 67;
          end;
          SetProtoMsg(Arg, 84, 1);
          NewTimer(Val12, Num18);                                       { Start the timeout. }
          Val21 := 17;
          if Num11=0 then begin
            NewTimer(Val12, Num18);
            Val19 := 0;
          end;
        end;
        17: begin
          if ProtoMsgStartTimer2(Arg)<>0 then begin
            if PortStatus=0 then begin
              Val21 := 20;
            end else begin
              ProtoMsgCopyData(Arg, 'EToo many errors');
              Val18 := 1;
              Val21 := 18;
            end;
          end;
        end;
        18: begin
          Num30 := PortStatus;
          Val21 := 19;
          Val19 := 0;
          NewTimer(Val12, Num23);
        end;
        19: begin
          if ProtoMsgStartTimer2(Arg)<>0 then begin
            SetPortStatus(Num30);
            Val18 := 1;
            Val21 := 20;
          end;
        end;
        20: begin
          Num29 := PortStatus;
          Temp16(longint(Arg));
          SetPortStatus(Num29);
          if PortStatus=0 then begin
            Temp9(longint(Arg), 5);
          end else begin
            Temp9(longint(Arg), 6);
          end;
          ShowLastStatus(Arg);
          FlushInBuffer(Total9);
          POctetAt107(Total9)^.v := 0;
          Val21 := 21;
        end;
      end;
    end;
    case Val21 of
      13, 15, 17: begin
        ProtoMsgSetStatusUser2 := 1;
      end;
      11, 12, 14, 16, 18, 20: begin
        ProtoMsgSetStatusUser2 := 0;
      end;
      21: begin
        ProtoMsgSetStatusUser2 := 2;
      end;
    end;
    Num29 := PortStatus;
  end;
end;
{ Check the result of the port operation. }
procedure ProtoMsgCheckStatus3(Arg: pointer);
begin
  with PFields58(Arg)^ do begin
    with PFields59(Addr)^ do begin
      ProtoMsgSetStatus3(Arg);
      if PortStatus<>0 then begin
        exit;
      end;
      repeat
        Temp18(longint(Arg));
      until ProtoMsgSetStatusUser2(Arg)=2;
      POctetAt107(Total9)^.v := 0;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ProtoMsgSetStatus4(Arg: pointer);
begin
  with PFields60(Arg)^ do begin
    with PFields61(Addr)^ do begin
      POctetAt107(Total9)^.v := 1;
      Val52 := 0;
    end;
    Val21 := 0;
    SetPortStatus(0);
    Num29 := 0;
    Num30 := 0;
  end;
end;
{ Check for timeout. }
function ProtoMsgSetStatusPacket(Arg: pointer): byte;
var
  Val55: byte;
  Buf250: array[1..2] of byte;
  Val81: byte;
  Val82: byte absolute Val81;
  Val65: byte;
  Val83: byte;
  Num46: word absolute Val83;
  Val70: byte;
  Val84: byte;
  Idx11: integer absolute Val84;
  Num47: word absolute Val84;
  Val71: byte;
  Buf255: array[1..254] of byte;
  Val85: byte;
  Val86: byte absolute Val85;
  Temp30: string absolute Val85;
  Val87: byte;
  Buf256: array[1..2] of byte;
  Val88: byte;
  Total27: longint absolute Val88;
begin
  with PFields62(Arg)^ do begin
    with PFields63(Addr)^ do begin
      SetPortStatus(Num29);
      case Num29 of
        9902, 9919: begin
        end;
        else begin
          if GetProtoMsg4(Arg)<>0 then begin
            if Val21=8 then begin
              Val21 := 9;
            end else begin
              ProtoMsgCopyData(Arg, 'AAborted by user');
              Delay(5000);
              SetPortStatus(9902);
              Val21 := 7;
            end;
            Val18 := 1;
          end;
        end;
      end;
      if (Val18<>0) or (TimerExpired(Temp13)<>0) then begin
        if Num30<>0 then begin
          SetPortStatus(Num30);
        end;
        ApAbsPclSetStatus5(Arg, 0, 0);
        NewTimer(Val50, Num33);                                         { Start the timeout. }
        Val18 := 0;
      end;
      case Val21 of
        0: begin
          NewTimer(Val12, Num18);
          Num30 := 0;
          Val21 := 1;
        end;
        1: begin
          if UIAddr3View(Total9)<>0 then begin
            InfoAddrView(Total9, @Val82);
            if Val82=16 then begin
              Val21 := 2;
            end else begin
              Val21 := 1;
            end;
          end else begin
            if TimerExpired(Temp)<>0 then begin
              Val21 := 6;
            end;
          end;
        end;
        2: begin
          if UIAddr3View(Total9)<>0 then begin
            InfoAddrView(Total9, @Val82);
            if Val82=66 then begin
              Val21 := 3;
              Val16 := 0;
              Num16 := GetProtoMsg(Idx2);
              Num20 := 0;
              Val13 := 2;
            end else begin
              Val21 := 6;
            end;
          end else begin
            if TimerExpired(Temp)<>0 then begin
              Val21 := 6;
            end;
          end;
        end;
        3: begin
          if ProtoMsgStartTimer(Arg)<>0 then begin
            if PortStatus=0 then begin
              Num20 := 0;
              Val21 := 4;
              Val18 := 1;
            end else begin
              Val21 := 6;
              NewTimer(Val12, Num18);                                   { Start the timeout. }
            end;
          end;
        end;
        4: begin
          Val18 := 1;
          case Val15 of
            78: begin
              Val26 := Temp19(longint(Arg), @Addr5^, Num17 - 1);
              if Val26<>0 then begin
                Num46 := PortStatus;
                ProtoMsgCopyData(Arg, 'EWrite failure');
                SetPortStatus(Num46);
                Val18 := 1;
                Val21 := 7;
              end else begin
                inc(Total16, Idx6 - 1);
                dec(Total22, Idx6 - 1);
                inc(Total17, Idx6 - 1);
                Total24 := ElapsedTime(Temp14);
                RunProtoMsg4(longint(Arg));
                Val21 := 1;
                NewTimer(Val12, Num18);
              end;
            end;
            84: begin
              case POctetAt03(Total14)^ of
                67: begin
                  Temp20(longint(Arg));
                  RunProtoMsg4(longint(Arg));
                  Val21 := 9;
                end;
                73: begin
                  RunProtoMsg4(longint(Arg));
                  Num47 := 4;
                  Val86 := 0;
                  while (Num47<=(Idx6 - 1)) and ((POctetAt0(Total14)^[Num47])>=48) and ((POctetAt0(
Total14)^[Num47])<=57) do begin
                    Temp30 := Temp30+chr(POctetAt0(Total14)^[Num47]);
                    inc(Num47);
                  end;
                  val(Temp30, Total22, Idx11);
                  if Num47<>0 then begin
                    Total22 := 0;
                  end;
                  Total23 := Total22;
                  Total15 := 0;
                  Total11 := 0;
                  Val21 := 1;
                end;
                102: begin
                  ProtoMsgAssignFile(Arg);
                  Val21 := 1;
                end;
                else begin
                  FaxCAddr3View(Total9, 19914);
                  ProtoMsgCopyData(Arg, 'NInvalid T Packet');
                  Val21 := 7;
                end;
              end;
            end;
            70: begin
              FaxCAddr3View(Total9, 19988);
              RunProtoMsg4(longint(Arg));
              Val21 := 9;
            end;
            else begin
              FaxCAddr3View(Total9, 19914);
              ProtoMsgCopyData(Arg, 'NUnknown packet type');
              Val21 := 7;
            end;
          end;
        end;
        6: begin
          FaxCAddr3View(Total9, 12923);
          inc(Num20);
          inc(Num19);
          if Num20>10 then begin
            ProtoMsgCopyData(Arg, 'ATimeout');
            Val21 := 7;
          end else begin
            Val21 := 1;
          end;
        end;
        7: begin
          Num30 := PortStatus;
          Val21 := 8;
          Val19 := 0;
          NewTimer(Val12, Num23);                                       { Start the timeout. }
        end;
        8: begin
          if ProtoMsgStartTimer2(Arg)<>0 then begin
            SetPortStatus(Num30);
            Val18 := 1;
            Val21 := 9;
          end;
        end;
        9: begin
          Num29 := PortStatus;
          Total27 := Total23;
          Temp20(longint(Arg));
          SetPortStatus(Num29);
          Total23 := Total27;
          if PortStatus<>0 then begin
            Temp9(longint(Arg), 2);
          end else begin
            Temp9(longint(Arg), 1);
          end;
          ShowLastStatus(Arg);
          FlushInBuffer(Total9);
          POctetAt107(Total9)^.v := 0;
          Val21 := 10;
        end;
      end;
    end;
    case Val21 of
      5, 9, 4, 6, 7: begin
        ProtoMsgSetStatusPacket := 0;
      end;
      0, 1, 2, 8, 3: begin
        ProtoMsgSetStatusPacket := 1;
      end;
      10: begin
        ProtoMsgSetStatusPacket := 2;
      end;
    end;
    Num29 := PortStatus;
  end;
end;
{ Check the result of the port operation. }
procedure ProtoMsgCheckStatus4(Arg: pointer);
var
  Val78: byte;
  Val79: byte absolute Val78;
begin
  with PFields64(Arg)^ do begin
    with PFields65(Addr)^ do begin
      ProtoMsgSetStatus4(Arg);
      if PortStatus<>0 then begin
        exit;
      end;
      repeat
        Val79 := ProtoMsgSetStatusPacket(Arg);
        if Val79=1 then begin
          Temp18(longint(Arg));
        end;
      until Val79=2;
    end;
  end;
end;
{ Run proto msg. }
procedure RunProtoMsg7(Arg: word; Arg2: word);
begin
end;
end.
