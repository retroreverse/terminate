{ Common file transfer state and callbacks. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A-,D-,L-,N-,E-,P-,T-}
unit ApAbsPcl;
interface
uses TTypes;
procedure ApAbsPclSetStatus(var Arg; Arg2: longint; Arg3: word);
procedure FreeApAbsPcl4(var Arg);
procedure SetShowStatusProc(Arg: pointer; Arg2: pointer);
procedure SetNextFileFunc(Arg: pointer; Arg2: pointer);
procedure SetFileMask(Arg: pointer; Arg2: TStr79);
procedure SetFileList(Arg: pointer; Arg2: longint);
procedure ApAbsPclSetStatus2(Arg: pointer; var Arg2; Arg3: word);
procedure FreeApAbsPcl5(Arg: longint; var Arg2; Arg3: word);
procedure ApAbsPclSetStatus3(Arg: pointer; Arg2: pointer; Arg3: TStr79);
procedure SetDestinationDirectory(Arg: pointer; Arg2: TStr67);
procedure SetApAbsPcl5(Arg: pointer; Arg2: TStr79);
procedure SetLogFileProc(Arg: pointer; Arg2: pointer);
procedure SetAcceptFileFunc(Arg: pointer; Arg2: pointer);
procedure SetBackgroundProc(Arg: pointer; Arg2: pointer);
procedure SetHandshakeWait(Arg: pointer; Arg2: word; Arg3: word);
procedure SetOverwriteOption(Arg: pointer; Arg2: byte);
procedure SetActualBPS(Arg: pointer; Arg2: longint);
function GetFilename(Arg: pointer): TStr79;
function GetPathname(Arg: pointer): TStr79;
function GetFileSize(Arg: pointer): longint;
function GetBytesRemaining(Arg: pointer): longint;
function GetApAbsPcl(Arg: pointer): longint;
function GetElapsedTics(Arg: pointer): longint;
function GetTotalErrors(Arg: pointer): word;
function GetProtocol(Arg: pointer): byte;
function GetBlockSize(Arg: pointer): word;
function GetBlockNum(Arg: pointer): word;
function SupportsBatch(Arg: pointer): byte;
function GetCheckType(Arg: pointer): byte;
function GetInitialFilePos(Arg: pointer): longint;
function EstimateTransferSecs(Arg: pointer; Arg2: longint): longint;
procedure ShowFirstStatus(Arg: pointer);
procedure ShowLastStatus(Arg: pointer);
procedure ResetStatus(Arg: pointer);
function ApAbsPclReadBlock(Arg: pointer; Arg2: TStr79; Arg3: longint): longint;
procedure RunApAbsPcl5(Arg: word; Arg2: word; Arg3: word; Arg4: word);
procedure RunApAbsPcl6(Arg: word; Arg2: word; Arg3: word);
function NoAcceptFile(Arg: word; Arg2: word): byte;
procedure RunApAbsPcl7(Arg: word; Arg2: word);
function ApAbsPclFindFile(var Arg; var Arg2): byte;
function ApAbsPclSetStatus4(Arg: pointer; var Arg2): byte;
procedure ApAbsPclAssignFile4(Arg: pointer);
procedure ApAbsPclCloseFile(Arg: pointer);
function ApAbsPclReadBlock2(Arg: pointer; var Arg2; var Arg3): byte;
function ApAbsPclAssignFile2(var Arg): byte;
procedure ApAbsPclAssignFile5(Arg: pointer);
procedure ApAbsPclWriteBlock(Arg: pointer);
function RunApAbsPcl4(Arg: pointer; var Arg2; Arg3: word): byte;
procedure ApAbsPclSetStatus5(Arg: pointer; Arg2: byte; Arg3: byte);
function TrimZeros(Arg: string): string;
function OctalStr(Arg: longint): string;
function OctalStr2Long(Arg: string): longint;
function ApAbsPclUnpackDate(Arg: longint): longint;
function ApAbsPclPackDate(Arg: longint): longint;
function CurrentTimeStamp: longint;
implementation
uses Dos, Overlay, TermCnst, TermVars, ApCom, ApMisc, DateCalc, HeapUtil, StrCase;
type
  TBlock100=record case byte of 0: (p: array[0..255] of byte; v: word) end; PField=^TBlock100;
  TBlock102=record case byte of 0: (p: array[0..257] of byte; v: TStr67) end; PField2=^TBlock102;
  TBlock11=record case byte of 0: (p: array[0..16] of byte; v: byte) end; PField3=^TBlock11;
  TBlock146=record case byte of 0: (p: array[0..325] of byte; v: longint) end; PField4=^TBlock146;
  TDataFields=record case byte of 0: (p: array[0..329] of byte; v: longint) end; PField5=^TDataFields;
  TDataFields2=record case byte of 0: (p: array[0..347] of byte; v: word) end; PField6=^TDataFields2;
  TBlock166=record case byte of 0: (p: array[0..357] of byte; v: longint) end; PField7=^TBlock166;
  TDataFields3=record case byte of 0: (p: array[0..363] of byte; v: word) end; PField8=^TDataFields3;
  TBlock16=record case byte of 0: (p: array[0..21] of byte; v: byte) end; PField9=^TBlock16;
  TBlock215=record case byte of 0: (p: array[0..532] of byte; v: byte) end; PField10=^TBlock215;
  TDataFields4=record case byte of 0: (p: array[0..557] of byte; v: byte) end; PField11=^TDataFields4;
  TBlock26=record case byte of 0: (p: array[0..37] of byte; v: longint) end; PField12=^TBlock26;
  TDataFields5=record case byte of 0: (p: array[0..41] of byte; v: string) end; PField13=^TDataFields5;
  TDataFields6=record case byte of 0: (p: array[0..168] of byte; v: TStr79) end; PField14=^TDataFields6;
  TDataFields7=record case byte of 0: (p: array[0..12] of byte; v: longint) end; PField15=^TDataFields7;
  TDataFields8=record case byte of 0: (p: array[0..249] of byte; v: longint) end; PField16=^TDataFields8;
  TFields=record case byte of 0: (Buf190: array[0..532] of byte; Val2: byte); 1: (Total8: longint); 2: (
  Buf191: array[0..12] of byte; Addr: pointer); 3: (Buf192: array[0..22] of byte; Total9: longint); 4: (Buf193:
  array[0..28] of
byte; Num6: word); 5: (Buf194: array[0..41] of byte; Val3: byte); 6: (Buf195: array[0..4] of byte; Total10: longint); 7: (
  Buf196: array[0..8] of byte; Total11: longint); 8: (Buf197: array[0..357] of byte; Total12: longint); 9: (Buf198:
  array[0..337] of
byte; Total13: longint); 10: (Buf199: array[0..341] of byte; Total14: longint); 11: (Buf200: array[0..361] of byte;
Val4: byte); 12: (Buf201: array[0..362] of byte; Val5: byte); 13: (Buf202: array[0..16] of byte; Val6: byte); 14: (
  Buf203: array[0..557] of byte; Val7: byte); 15: (Buf204: array[0..558] of byte; Val8: byte); 16: (Buf205: array[0..121]
of byte; Addr2: pointer); 17: (Buf206: array[0..168] of byte; Val9: byte); 18: (Buf207: array[0..32] of byte; Num7: word);
 19: (Buf208: array[0..325] of byte; Addr3: pointer); 20: (Buf209: array[0..329] of byte; Addr4: pointer); 21: (
  Buf210: array[0..333] of byte; Addr5: pointer); 22: (Buf211: array[0..257] of byte; Val10: byte); 23: (Buf212:
  array[0..21]
of byte; Val11: byte); 24: (Buf213: array[0..363] of byte; Num8: word); 25: (Buf214: array[0..378] of byte; Num9: word);
 26: (Buf215: array[0..365] of byte; Num10: word); 27: (Buf216: array[0..367] of byte; Num11: word); 28: (
  Buf217: array[0..37] of byte; Total15: longint); 29: (Buf218: array[0..34] of byte; Num12: word); 30: (Buf219:
  array[0..380] of
byte; Addr6: pointer); 31: (Buf220: array[0..384] of byte; Addr7: pointer); 32: (Buf221: array[0..388] of byte;
Addr8: pointer); 33: (Buf222: array[0..392] of byte; Addr9: pointer); 34: (Buf223: array[0..396] of byte;
Addr10: pointer); 35: (Buf224: array[0..400] of byte; Addr11: pointer) end; PFields=^TFields;
  TFields2=record case byte of 0: (Buf190: array[0..255] of byte; Num13: word); 1: (Total8: longint) end;
  PFields2=^TFields2;
  TFields3=record case byte of 0: (Addr12: pointer) end; PFields3=^TFields3;
  TFields4=record case byte of 0: (Buf225: array[0..257] of byte; Val12: byte); 1: (Buf226: array[0..41] of byte;
Temp: TStr79); 2: (Buf227: array[0..257] of byte; Temp2: string) end; PFields4=^TFields4;
  TFields5=record case byte of 0: (Buf190: array[0..22] of byte; Num14: word); 1: (Buf228: array[0..24] of byte;
Num15: word) end; PFields5=^TFields5;
  TFields6=record case byte of 0: (Buf190: array[0..41] of byte; Temp3: string) end; PFields6=^TFields6;
  TFields7=record case byte of 0: (Buf190: array[0..4] of byte; Total10: longint) end; PFields7=^TFields7;
  TFields8=record case byte of 0: (Buf190: array[0..28] of byte; Num6: word); 1: (Buf228: array[0..365] of byte;
Num10: word); 2: (Buf191: array[0..341] of byte; Total14: longint) end; PFields8=^TFields8;
  TFields9=record case byte of 0: (Buf190: array[0..28] of byte; Num6: word) end; PFields9=^TFields9;
  TFields10=record case byte of 0: (Buf190: array[0..28] of byte; Num6: word); 1: (Buf228: array[0..365] of byte;
Num10: word); 2: (Buf191: array[0..367] of byte; Num11: word); 3: (Buf192: array[0..363] of byte; Num8: word) end;
  PFields10=^TFields10;
  TFields11=record case byte of 0: (Buf190: array[0..361] of byte; Val4: byte) end; PFields11=^TFields11;
  TFields12=record case byte of 0: (Buf190: array[0..361] of byte; Val4: byte) end; PFields12=^TFields12;
  TFields13=record case byte of 0: (Buf190: array[0..361] of byte; Val4: byte); 1: (Buf228: array[0..4] of byte;
Total10: longint); 2: (Buf191: array[0..337] of byte; Total13: longint); 3: (Buf192: array[0..341] of byte; Total14:
  longint); 4: (
  Buf193: array[0..357] of byte; Total12: longint); 5: (Buf194: array[0..345] of byte; Num16: word); 6: (Buf195:
  array[0..347] of
byte; Num17: word); 7: (Buf196: array[0..30] of byte; Num18: word) end; PFields13=^TFields13;
  TFields14=record case byte of 0: (Buf190: array[0..168] of byte; Val9: byte); 1: (Total8: longint); 2: (
  Buf191: array[0..248] of byte; Val13: byte); 3: (Buf192: array[0..168] of byte; Temp4: string); 4: (Buf193:
  array[0..125] of
byte; Temp5: TByteArray43); 5: (Buf194: array[0..155] of byte; Temp6: string) end; PFields14=^TFields14;
  TFields15=record case byte of 0: (Buf190: array[0..253] of byte; Num19: word); 1: (Buf228: array[0..249] of byte;
Total16: longint); 2: (Total8: longint) end; PFields15=^TFields15;
  TFields16=record case byte of 0: (Addr12: pointer) end; PFields16=^TFields16;
  TFields17=record case byte of 0: (Buf225: array[0..558] of byte; Val14: byte); 1: (Buf226: array[0..41] of byte;
Val15: byte); 2: (Total17: longint); 3: (Buf229: array[0..404] of byte; Temp7: file); 4: (Buf230: array[0..41] of byte;
Temp8: string); 5: (Buf231: array[0..4] of byte; Total18: longint); 6: (Buf232: array[0..337] of byte; Total19: longint);
  7: (
  Buf233: array[0..404] of byte; Val16: byte); 8: (Buf234: array[0..8] of byte; Total20: longint); 9: (Buf235:
  array[0..536] of byte;
 Total21: longint); 10: (Buf236: array[0..540] of byte; Total22: longint); 11: (Buf237: array[0..544] of byte;
Total23: longint); 12: (Buf238: array[0..556] of byte; Val17: byte) end; PFields17=^TFields17;
  TFields18=record case byte of 0: (Buf190: array[0..558] of byte; Val8: byte); 1: (Buf228: array[0..404] of byte;
Temp9: file) end; PFields18=^TFields18;
  TFields19=record case byte of 0: (Buf190: array[0..548] of byte; Total24: longint); 1: (Buf228: array[0..540] of byte;
Total25: longint); 2: (Buf191: array[0..544] of byte; Total26: longint); 3: (Buf192: array[0..536] of byte; Total27:
  longint);
4: (Buf193: array[0..532] of byte; Total28: longint); 5: (Buf194: array[0..532] of byte; Addr13: pointer); 6: (
  Buf195: array[0..404] of byte; Temp9: file); 7: (Total8: longint); 8: (Buf197: array[0..552] of byte; Total29: longint);
  9: (
  Buf198: array[0..552] of byte; Num20: word); 10: (Buf199: array[0..556] of byte; Val18: byte) end;
  PFields19=^TFields19;
  TFields20=record case byte of 0: (Buf190: array[0..404] of byte; Temp9: file); 1: (Buf228: array[0..41] of byte;
Temp3: string); 2: (Total8: longint); 3: (Buf192: array[0..557] of byte; Val7: byte); 4: (Buf193: array[0..41] of byte;
Temp10: TStr79); 5: (Buf194: array[0..536] of byte; Total27: longint); 6: (Buf195: array[0..544] of byte; Total26:
  longint); 7: (
  Buf196: array[0..540] of byte; Total25: longint); 8: (Buf197: array[0..558] of byte; Val8: byte) end;
  PFields20=^TFields20;
  TFields21=record case byte of 0: (Buf190: array[0..558] of byte; Val8: byte); 1: (Buf228: array[0..548] of byte;
Total24: longint); 2: (Buf191: array[0..536] of byte; Total27: longint); 3: (Buf192: array[0..404] of byte; Temp9: file);
  4: (
  Buf193: array[0..532] of byte; Addr13: pointer); 5: (Total8: longint) end; PFields21=^TFields21;
  TFields22=record case byte of 0: (Addr12: pointer) end; PFields22=^TFields22;
  TFields23=record case byte of 0: (Buf225: array[0..32] of byte; Num21: word); 1: (Total17: longint); 2: (Addr14:
  pointer); 3: (
  Buf229: array[0..404] of byte; Temp7: file); 4: (Buf230: array[0..532] of byte; Addr15: pointer) end;
  PFields23=^TFields23;
  TFields24=record case byte of 0: (Buf239: array[0..558] of byte; Val19: byte); 1: (Total30: longint); 2: (
  Buf240: array[0..548] of byte; Total31: longint); 3: (Buf241: array[0..544] of byte; Total32: longint); 4: (Buf242:
  array[0..536]
of byte; Total33: longint); 5: (Buf243: array[0..404] of byte; Temp11: file); 6: (Buf244: array[0..540] of byte;
Total34: longint); 7: (Buf245: array[0..532] of byte; Total35: longint) end; PFields24=^TFields24;
  TFields25=record case byte of 0: (Buf190: array[0..12] of byte; Temp12: TCallBack8) end; PFields25=^TFields25;
var
  OctalDigitsBuffer: array[0..1] of byte absolute OctalDigits;
  OctalWeightsBuffer: array[0..1] of longint absolute OctalWeights;
  AbsPBuf3View: TCharSet3 absolute AbsPBuf3;
  AbsPFlag2Count: longint absolute AbsPFlag2;
  AbsPFlag2View: TByteArray8 absolute AbsPFlag2;
  EngAddr11View: TCallBack13 absolute EngAddr11;
  FaxCAddr3View: TCallBack9 absolute FaxCAddr3;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Flag is set. }
function FlagIsSet(Flags, FlagMask: word): byte; inline($5A/$58/$21/$D0/$74/$02/$B0/$01);
{ Include one character in the running CRC. }
function UpdateCrc32(CurByte: byte; CurCrc: longint): longint; inline($5B/$5A/$59/$52/$53/$31/$CB/$30/$FF/$D1/$E3/$D1/$E3/
$03/$1E/>RegINum/$8B/$07/$8B/$4F/$02/$5B/$5A/$51/$B9/$08/$00/$D1/$EA/$D1/$DB/$E2/$FA/$81/$E2/$FF/$00/$59/$31/$D8/$89/
$CB/$31/$DA);
{ Check the result of the port operation. }
procedure ApAbsPclSetStatus(var Arg; Arg2: longint; Arg3: word);
begin
  SetPortStatus(0);
  if TryGetMem(Arg, 560)=0 then begin
    FaxCAddr3View(Arg2, 8);
  end else begin
    with PFields(pointer(Arg))^ do begin
      if TryGetMem(Val2, 8192)=0 then begin
        ReleaseMem(Arg, 560);
        FaxCAddr3View(Total8, 8);
      end else begin
        Total8 := Arg2;
        Addr := @RunApAbsPcl5;
        Total9 := 655542;
        Num6 := 128;
        Val3 := 0;
        Total10 := 0;
        Total11 := 0;
        Total12 := 0;
        Total13 := 0;
        Total14 := 0;
        Val4 := 0;
        Val5 := 1;
        Val6 := 0;
        Val7 := 0;
        Val8 := 0;
        Addr2 := @ApAbsPclFindFile;
        Val9 := 0;
        Num7 := Arg3;
        Addr3 := @RunApAbsPcl6;
        Addr4 := @NoAcceptFile;
        Addr5 := @RunApAbsPcl7;
        Val10 := 0;
        Val11 := 0;
        Num8 := (PLongAt22(Total8)^.v) div 10;
        Num9 := 91;
        Num10 := 0;
        Num11 := 0;
        Total15 := 0;
        Num12 := 1092;
        Addr6 := @ApAbsPclAssignFile4;
        Addr7 := @ApAbsPclReadBlock2;
        Addr8 := @ApAbsPclCloseFile;
        Addr9 := @ApAbsPclAssignFile5;
        Addr10 := @RunApAbsPcl4;
        Addr11 := @ApAbsPclWriteBlock;
      end;
    end;
  end;
end;
{ Free ap abs pcl. }
procedure FreeApAbsPcl4(var Arg);
begin
  ReleaseMem(PField10(longint(Arg))^.v, 8192);
  ReleaseMem(Arg, 560);
end;
{ Set show status proc. }
procedure SetShowStatusProc(Arg: pointer; Arg2: pointer);
begin
  PField15(PLongAt0(longint(Arg))^)^.v := longint(Arg2);
end;
{ Set next file func. }
procedure SetNextFileFunc(Arg: pointer; Arg2: pointer);
begin
  PLongAt122(PLongAt0(longint(Arg))^)^.v := longint(Arg2);
end;
{ Set file mask. }
procedure SetFileMask(Arg: pointer; Arg2: TStr79);
begin
  PField14(PLongAt0(longint(Arg))^)^.v := Arg2;
end;
{ Set file list. }
procedure SetFileList(Arg: pointer; Arg2: longint);
begin
  PField16(PLongAt0(longint(Arg))^)^.v := Arg2;
end;
{ Check the result of the port operation. }
procedure ApAbsPclSetStatus2(Arg: pointer; var Arg2; Arg3: word);
begin
  SetPortStatus(0);
  if TryGetMem(Arg2, Arg3)<>0 then begin
    fillchar(pointer(Arg2)^, Arg3, 0);
    PField(PLongAt0(longint(Arg))^)^.v := Arg3;
  end else begin
    FaxCAddr3View(PLongAt0(PLongAt0(longint(Arg))^)^, 8);
  end;
end;
{ Free ap abs pcl. }
procedure FreeApAbsPcl5(Arg: longint; var Arg2; Arg3: word);
begin
  ReleaseMem(Arg2, Arg3);
end;
{ Check the result of the port operation. }
procedure ApAbsPclSetStatus3(Arg: pointer; Arg2: pointer; Arg3: TStr79);
var
  Buf246: array[1..2] of byte;
  Num22: word absolute Buf246;
begin
  SetPortStatus(0);
  with PFields2(PPointerAt0(longint(Arg))^)^ do begin
    for Num22 := 0 to Num13 - 1 do begin
      if (POctetAt02(longint(Arg2))^[Num22])=0 then begin
        if Num13<=((longint(Num22) + (TOctetView15(Arg3).v)) + 1) then begin
          FaxCAddr3View(Total8, 10008);
          exit;
        end else begin
          if Num22<>0 then begin
            POctetAt02(longint(Arg2))^[Num22] := 59;
            inc(Num22);
          end;
          move(TOctetView16(Arg3).v, POctetAt02(longint(Arg2))^[Num22], TOctetView15(Arg3).v);
          POctetAt02(longint(Arg2))^[(TOctetView15(Arg3).v) + Num22] := 0;
          exit;
        end;
      end;
    end;
  end;
  FaxCAddr3View(PLongAt0(PLongAt0(longint(Arg))^)^, 9921);
end;
{ Set destination directory. }
procedure SetDestinationDirectory(Arg: pointer; Arg2: TStr67);
begin
  PField2(PLongAt0(longint(Arg))^)^.v := UpperText(Arg2);
end;
{ Set the transfer control record. }
procedure SetApAbsPcl5(Arg: pointer; Arg2: TStr79);
begin
  with PFields3(Arg)^ do begin
    with PFields4(Addr12)^ do begin
      if (Val12<>0) and (StrCaseCopyText5(Arg2)='') then begin
        Temp := GetStrCase(Temp2)+Arg2;
      end else begin
        Temp := Arg2;
      end;
    end;
  end;
end;
{ Set log file proc. }
procedure SetLogFileProc(Arg: pointer; Arg2: pointer);
begin
  PField4(PLongAt0(longint(Arg))^)^.v := longint(Arg2);
end;
{ Set accept file func. }
procedure SetAcceptFileFunc(Arg: pointer; Arg2: pointer);
begin
  PField5(PLongAt0(longint(Arg))^)^.v := longint(Arg2);
end;
{ Set background proc. }
procedure SetBackgroundProc(Arg: pointer; Arg2: pointer);
begin
  PLongAt334(PLongAt0(longint(Arg))^)^.v := longint(Arg2);
end;
{ Set handshake wait. }
procedure SetHandshakeWait(Arg: pointer; Arg2: word; Arg3: word);
begin
  with PFields5(PPointerAt0(longint(Arg))^)^ do begin
    if Arg2<>0 then begin
      Num14 := Arg2;
    end;
    if Arg3<>0 then begin
      Num15 := Arg3;
    end;
  end;
end;
{ Set overwrite option. }
procedure SetOverwriteOption(Arg: pointer; Arg2: byte);
begin
  PField11(PLongAt0(longint(Arg))^)^.v := Arg2;
end;
{ Set actual b p s. }
procedure SetActualBPS(Arg: pointer; Arg2: longint);
begin
  PField8(PLongAt0(longint(Arg))^)^.v := Arg2 div 10;
end;
{ Get filename. }
function GetFilename(Arg: pointer): TStr79;
begin
  with PFields6(PPointerAt0(longint(Arg))^)^ do begin
    GetFilename := StrCaseCopyText3(Temp3);
  end;
end;
{ Get pathname. }
function GetPathname(Arg: pointer): TStr79;
var
  Arg5: array[1..4] of byte;
begin
  GetPathname := PField13(PLongAt0(longint(Arg))^)^.v;
end;
{ Get file size. }
function GetFileSize(Arg: pointer): longint;
var
  Arg5: array[1..4] of byte;
begin
  GetFileSize := PLongAt5(PLongAt0(longint(Arg))^)^.v;
end;
{ Get bytes remaining. }
function GetBytesRemaining(Arg: pointer): longint;
var
  Buf247: array[1..4] of byte;
  Total36: longint absolute Buf247;
begin
  with PFields7(PPointerAt0(longint(Arg))^)^ do begin
    Total36 := Total10 - GetApAbsPcl(Arg);
  end;
  if Total36<0 then begin
    Total36 := 0;
  end;
  GetBytesRemaining := Total36;
end;
{ Return the transfer control record. }
function GetApAbsPcl(Arg: pointer): longint;
var
  Buf248: array[1..2] of byte;
  Num23: word absolute Buf248;
  Buf247: array[1..2] of byte;
  Num24: word absolute Buf247;
  Buf249: array[1..4] of byte;
  Total37: longint absolute Buf249;
begin
  with PFields8(PPointerAt0(longint(Arg))^)^ do begin
    Num24 := OutBuffUsed(PLongAt0(PLongAt0(longint(Arg))^)^);
    if Num24>=Num6 then begin
      if Num6<>0 then begin
        Num23 := (Num24 div Num6) * Num10;
      end else begin
        Num23 := Num10;
      end;
      Total37 := Total14 - (Num24 - Num23);
      if Total37>0 then begin
        GetApAbsPcl := Total37;
      end else begin
        GetApAbsPcl := 0;
      end;
    end else begin
      GetApAbsPcl := Total14;
    end;
  end;
end;
{ Get elapsed tics. }
function GetElapsedTics(Arg: pointer): longint;
var
  Arg5: array[1..4] of byte;
begin
  GetElapsedTics := PField7(PLongAt0(longint(Arg))^)^.v;
end;
{ Get total errors. }
function GetTotalErrors(Arg: pointer): word;
var
  Arg5: array[1..4] of byte;
begin
  GetTotalErrors := PField6(PLongAt0(longint(Arg))^)^.v;
end;
{ Get protocol. }
function GetProtocol(Arg: pointer): byte;
var
  Arg5: array[1..4] of byte;
begin
  GetProtocol := POctetAt4(PLongAt0(longint(Arg))^)^.v;
end;
{ Get block size. }
function GetBlockSize(Arg: pointer): word;
var
  Arg5: array[1..4] of byte;
begin
  GetBlockSize := PWordAt29(PLongAt0(longint(Arg))^)^.v;
end;
{ Get block num. }
function GetBlockNum(Arg: pointer): word;
begin
  with PFields9(PPointerAt0(longint(Arg))^)^ do begin
    GetBlockNum := GetApAbsPcl(Arg) div Num6;
  end;
end;
{ Supports batch. }
function SupportsBatch(Arg: pointer): byte;
var
  Arg5: array[1..4] of byte;
begin
  SupportsBatch := PField3(PLongAt0(longint(Arg))^)^.v;
end;
{ Get check type. }
function GetCheckType(Arg: pointer): byte;
var
  Arg5: array[1..4] of byte;
begin
  GetCheckType := PField9(PLongAt0(longint(Arg))^)^.v;
end;
{ Get initial file pos. }
function GetInitialFilePos(Arg: pointer): longint;
var
  Arg5: array[1..4] of byte;
begin
  GetInitialFilePos := PField12(PLongAt0(longint(Arg))^)^.v;
end;
{ Estimate transfer secs. }
function EstimateTransferSecs(Arg: pointer; Arg2: longint): longint;
var
  Buf247: array[1..4] of byte;
  Total36: longint absolute Buf247;
  Buf249: array[1..4] of byte;
  Total37: longint absolute Buf249;
begin
  with PFields10(PPointerAt0(longint(Arg))^)^ do begin
    if Arg2=0 then begin
      EstimateTransferSecs := 0;
    end else begin
      Total36 := (longint(Num6) * 100) div ((Num6 + Num10) + ((Num11 * Num8) div 1000));
      Total37 := (Num8 * Total36) div 100;
      if Total37>0 then begin
        EstimateTransferSecs := Arg2 div Total37;
      end else begin
        EstimateTransferSecs := 0;
      end;
    end;
  end;
end;
{ Show first status. }
procedure ShowFirstStatus(Arg: pointer);
begin
  with PFields11(PPointerAt0(longint(Arg))^)^ do begin
    ApAbsPclSetStatus5(Arg, byte(Val4=0), 0);
    inc(Val4);
  end;
end;
{ Show last status. }
procedure ShowLastStatus(Arg: pointer);
begin
  with PFields12(PPointerAt0(longint(Arg))^)^ do begin
    if Val4<>0 then begin
      dec(Val4);
      ApAbsPclSetStatus5(Arg, 0, byte(Val4=0));
    end;
  end;
end;
{ Reset status. }
procedure ResetStatus(Arg: pointer);
begin
  with PFields13(PPointerAt0(longint(Arg))^)^ do begin
    if Val4=0 then begin
      Total10 := 0;
      Total13 := 0;
    end;
    Total14 := 0;
    Total12 := 0;
    Num16 := 0;
    Num17 := 0;
    Num18 := 0;
  end;
end;
{ Read the next block. }
function ApAbsPclReadBlock(Arg: pointer; Arg2: TStr79; Arg3: longint): longint;
var
  Buf250: array[1..2] of byte;
  Num25: word absolute Buf250;
  Buf251: array[1..2] of byte;
  Num26: word absolute Buf251;
  Buf252: array[1..2] of byte;
  Num27: word absolute Buf252;
  Buf253: array[1..128] of byte;
  Temp13: file absolute Buf253;
  Buf254: array[1..4] of byte;
  Val20: byte absolute Buf254;
  Total38: longint absolute Buf254;
  Addr16: pointer absolute Buf254;
  Buf255: array[1..4] of byte;
  Total39: longint absolute Buf255;
  Buf256: array[1..4] of byte;
  Total40: longint absolute Buf256;
begin
  SetPortStatus(0);
  if Arg3=0 then begin
    Arg3 := 2147483647;
  end;
  if TryGetMem(Val20, 8192)=0 then begin
    FaxCAddr3View(PLongAt0(PLongAt0(longint(Arg))^)^, 10008);
  end else begin
    assign(Temp13, Arg2);
    reset(Temp13, 1);
    Num27 := ioresult;
    if Num27<>0 then begin
      FaxCAddr3View(PLongAt0(PLongAt0(longint(Arg))^)^, Num27 + 10000);
    end else begin
      Total40 := -1;
      Total39 := 0;
      repeat
        blockread(Temp13, Addr16^, 8192, Num25);                        { Read the next block. }
        Num27 := ioresult;
        if Num27=0 then begin
          if Arg3<>2147483647 then begin
            inc(Total39, Num25);
            if Total39>Arg3 then begin
              Num25 := Num25 - (Total39 - Arg3);
            end;
          end;
          for Num26 := 1 to Num25 do begin
            Total40 := UpdateCrc32(POctetAt0(Total38)^[Num26], Total40);
          end;
        end;
      until (Num25=0) or (Num27<>0) or (Total39>=Arg3);
      close(Temp13);
      if ioresult=0 then begin
      end;
    end;
    ApAbsPclReadBlock := Total40;
    ReleaseMem(Val20, 8192);
  end;
end;
{ Call the transfer control record. }
procedure RunApAbsPcl5(Arg: word; Arg2: word; Arg3: word; Arg4: word);
begin
end;
{ Call the transfer control record. }
procedure RunApAbsPcl6(Arg: word; Arg2: word; Arg3: word);
begin
end;
{ No accept file. }
function NoAcceptFile(Arg: word; Arg2: word): byte;
begin
  NoAcceptFile := 1;
end;
{ Call the transfer control record. }
procedure RunApAbsPcl7(Arg: word; Arg2: word);
begin
end;
{ Start the directory search. }
function ApAbsPclFindFile(var Arg; var Arg2): byte;
begin
  SetPortStatus(0);
  with PFields14(pointer(Arg))^ do begin
    if Val9=0 then begin
      FaxCAddr3View(Total8, 9916);
      SetPortStatus(9916);
      ApAbsPclFindFile := 0;
    end else begin
      if Val13<>0 then begin
        findfirst(Temp4, 39, SearchRec(Temp5));
        if DosStatus=18 then begin
          FaxCAddr3View(Total8, 9906);
          byte(Arg2) := 0;
          ApAbsPclFindFile := 0;
          exit;
        end else begin
          Val13 := 0;
        end;
      end else begin
        findnext(SearchRec(Temp5));
      end;
      if DosStatus<>0 then begin
        case DosStatus of
          3: begin
            FaxCAddr3View(Total8, 9905);
          end;
        end;
        byte(Arg2) := 0;
        ApAbsPclFindFile := 0;
      end else begin
        TStr79(Arg2) := GetStrCase(StrCaseCopyText5(Temp4))+Temp6;
        ApAbsPclFindFile := 1;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
function ApAbsPclSetStatus4(Arg: pointer; var Arg2): byte;
var
  Val21: byte;
  Val22: byte;
  Num28: word absolute Val22;
  Val23: byte;
  Val24: byte;
  Num29: word absolute Val24;
  Val25: byte;
  Val26: byte;
  Val27: byte absolute Val26;
  Num30: word absolute Val26;
begin
  SetPortStatus(0);
  with PFields15(PPointerAt0(longint(Arg))^)^ do begin
    if (POctetAt02(Total16)^[Num19])=0 then begin
      ApAbsPclSetStatus4 := 0;
      byte(Arg2) := 0;
    end else begin
      if Num19<>0 then begin
        inc(Num19);
      end;
      if (longint(Num19) + 80)>65535 then begin
        Num28 := 65535;
      end else begin
        Num28 := Num19 + 80;
      end;
      for Num29 := Num19 to Num28 do begin
        if ((POctetAt02(Total16)^[Num29])=59) or ((POctetAt02(Total16)^[Num29])=0) then begin
          Num30 := Num29 - Num19;
          move(POctetAt02(Total16)^[Num19], TOctetAt1(Arg2).v, Num30);
          byte(Arg2) := Val27;
          ApAbsPclSetStatus4 := 1;
          inc(Num19, Num30);
          exit;
        end;
      end;
      FaxCAddr3View(Total8, 9921);
      ApAbsPclSetStatus4 := 0;
      byte(Arg2) := 0;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApAbsPclAssignFile4(Arg: pointer);
var
  Buf257: array[1..2] of byte;
  Num31: word absolute Buf257;
begin
  with PFields16(Arg)^ do begin
    with PFields17(Addr12)^ do begin
      SetPortStatus(0);
      if Val14<>0 then begin
        exit;
      end;
      if Val15=0 then begin
        FaxCAddr3View(Total17, 2);
      end else begin
        assign(Temp7, Temp8);
        reset(Temp7, 1);
        Num31 := ioresult;
        if Num31<>0 then begin
          FaxCAddr3View(Total17, Num31 + 0);
        end else begin
          Total18 := filesize(Temp7);
          Total19 := Total18;
          ApAbsPclSetStatus5(Arg, 0, 0);
          getftime(Val16, Total20);
          Total21 := 0;
          Total22 := 0;
          Total23 := 0;
          Val17 := 0;
          Val14 := 1;
        end;
      end;
    end;
  end;
end;
{ Check the file operation. }
procedure ApAbsPclCloseFile(Arg: pointer);
begin
  with PFields18(PPointerAt0(longint(Arg))^)^ do begin
    if Val8<>0 then begin
      close(Temp9);
      if ioresult<>0 then begin
      end;
      Val8 := 0;
    end;
  end;
end;
{ Read the next block. }
function ApAbsPclReadBlock2(Arg: pointer; var Arg2; var Arg3): byte;
var
  Val21: byte;
  Val22: byte;
  Num28: word absolute Val22;
  Val23: byte;
  Val24: byte;
  Num29: word absolute Val24;
  Val25: byte;
  Val26: byte;
  Num30: word absolute Val26;
  Val28: byte;
  Val29: byte;
  Num32: word absolute Val29;
begin
  SetPortStatus(0);
  with PFields19(PPointerAt0(longint(Arg))^)^ do begin
    if Total24>Total25 then begin
      Total25 := Total24;
    end;
    if Total24<Total26 then begin
      Total25 := Total24;
    end;
    if (word(Arg3) + Total24)>Total25 then begin
      Num29 := Total25 - Total24;
      if Num29>0 then begin
        move(POctetAt02(Total28)^[word(Total24 - Total27)], Addr13^, Num29);
      end;
      Num30 := 8192 - Num29;
      seek(Temp9, Total25);
      blockread(Temp9, POctetAt02(Total28)^[Num29], Num30, Num28);      { Read the next block. }
      Num32 := ioresult;
      if Num32<>0 then begin
        FaxCAddr3View(Total8, Num32 + 0);
        ApAbsPclReadBlock2 := 1;
        word(Arg3) := 0;
        exit;
      end else begin
        Total27 := Total24;
        Total25 := Total24 + 8192;
      end;
      if Num28<Num30 then begin
        Total29 := Num29 + Num28;
        fillchar(POctetAt02(Total28)^[Num20], word(8192 - Total29), AbsPFlag);
        inc(Total29, Total27);
        Val18 := 1;
      end else begin
        Val18 := 0;
      end;
    end;
    move(POctetAt02(Total28)^[word(Total24 - Total27)], Arg2, word(Arg3));
    ApAbsPclReadBlock2 := 0;
    Total26 := Total24;
    if (Val18<>0) and ((word(Arg3) + Total24)>=Total29) then begin
      ApAbsPclReadBlock2 := 1;
      word(Arg3) := Total29 - Total24;
    end;
  end;
end;
{ Check the file operation. }
function ApAbsPclAssignFile2(var Arg): byte;
var
  Val21: byte;
  Val23: array[1..66] of byte;
  Val30: byte;
  Temp14: string absolute Val30;
  Temp15: TStr67 absolute Val30;
  Buf258: array[1..9] of byte;
  Temp16: string absolute Buf258;
  Temp17: TStr8 absolute Buf258;
  Val25: array[1..4] of byte;
  Val31: byte;
  Buf259: array[0..1] of byte absolute Val31;
  Val32: byte absolute Val31;
  Temp18: string absolute Val31;
  Temp19: TStr4 absolute Val31;
  Val28: byte;
  Val33: byte;
  Num33: word absolute Val33;
  Val34: byte;
  Buf260: array[1..126] of byte;
  Val35: byte;
  Temp20: file absolute Val35;
begin
  fsplit(string(Arg), Temp15, Temp17, Temp19);
  Buf259[Val32] := 49;
  repeat
    TStr79(Arg) := Temp14+Temp16+Temp18;
    assign(Temp20, string(Arg));
    reset(Temp20, 1);
    Num33 := ioresult;
    if Num33=0 then begin
      close(Temp20);
      Buf259[Val32] := Buf259[Val32] + 1;
    end;
  until (Num33<>0) or (Buf259[Val32]>57);
  if Num33=0 then begin
    Buf259[Val32] := 65;
    repeat
      TStr79(Arg) := Temp14+Temp16+Temp18;
      assign(Temp20, string(Arg));
      reset(Temp20, 1);
      Num33 := ioresult;
      if Num33=0 then begin
        close(Temp20);
        Buf259[Val32] := Buf259[Val32] + 1;
      end;
    until (Num33<>0) or (Buf259[Val32]>90);
  end;
  ApAbsPclAssignFile2 := byte(Num33<>0);
end;
{ Check the result of the port operation. }
procedure ApAbsPclAssignFile5(Arg: pointer);
var
  Buf261: array[1..68] of byte;
  Temp21: string absolute Buf261;
  Temp22: TStr67 absolute Buf261;
  Buf262: array[1..8] of byte;
  Val36: byte absolute Buf262;
  Val37: byte;
  Temp23: string absolute Val37;
  Temp24: TStr8 absolute Val37;
  Buf246: array[1..5] of byte;
  Temp25: string absolute Buf246;
  Temp26: TStr4 absolute Buf246;
  Buf263: array[1..2] of byte;
  Num34: word absolute Buf263;
begin
  with PFields20(PPointerAt0(longint(Arg))^)^ do begin
    assign(Temp9, Temp3);
    reset(Temp9, 1);
    Num34 := ioresult;
    if (Num34<>0) and (Num34<>2) then begin
      FaxCAddr3View(Total8, Num34 + 0);
    end else begin
      if (Num34=0) and (Val7=0) then begin
        FaxCAddr3View(Total8, 19911);
      end else begin
        close(Temp9);
        if ioresult=0 then begin
        end;
        if (Num34=0) and (Val7=1) then begin
          fsplit(Temp3, Temp22, Temp24, Temp26);
          Val36 := 36;
          Temp10 := Temp21+Temp23+Temp25;
          FaxCAddr3View(Total8, 19910);
        end;
        ApAbsPclSetStatus5(Arg, 0, 0);
        SetPortStatus(0);
        assign(Temp9, Temp3);
        rewrite(Temp9, 1);
        Num34 := ioresult;
        if Num34<>0 then begin
          FaxCAddr3View(Total8, Num34 + 0);
        end else begin
          Total27 := 0;
          Total26 := 0;
          Total25 := Total27 + 8192;
          Val8 := 1;
          SetPortStatus(0);
          exit;
        end;
      end;
    end;
    close(Temp9);
  end;
  if ioresult<>0 then begin
  end;
end;
{ Write the buffered data. }
procedure ApAbsPclWriteBlock(Arg: pointer);
var
  Buf257: array[1..2] of byte;
  Num31: word absolute Buf257;
  Buf264: array[1..2] of byte;
  Num35: word absolute Buf264;
  Buf248: array[1..2] of byte;
  Num23: word absolute Buf248;
begin
  with PFields21(PPointerAt0(longint(Arg))^)^ do begin
    if Val8<>0 then begin
      Num31 := Total24 - Total27;
      blockwrite(Temp9, Addr13^, Num31, Num35);
      Num23 := ioresult;
      if Num23<>0 then begin
        FaxCAddr3View(Total8, Num23 + 0);
      end;
      if Num31<>Num35 then begin
        FaxCAddr3View(Total8, 101);
      end;
      close(Temp9);
      if ioresult<>0 then begin
      end;
      Val8 := 0;
    end;
  end;
end;
{ Call the transfer control record. }
function RunApAbsPcl4(Arg: pointer; var Arg2; Arg3: word): byte;
var
  Val21: byte;
  Val22: byte;
  Num28: word absolute Val22;
  Val23: byte;
  Val24: byte;
  Num29: word absolute Val24;
  Val25: byte;
  Val26: byte;
  Num30: word absolute Val26;
  { Write the buffered data. }
  procedure ApAbsPclWriteBlock3;
  var
    Val38: byte;
    Val39: byte absolute Val38;
    Val40: byte;
    Val41: byte absolute Val40;
    Val42: byte;
    Val43: byte absolute Val42;
    Val44: byte;
    Val45: byte absolute Val44;
  begin
    with PFields22(Arg)^ do begin
      with PFields23(Addr12)^ do begin
        if FlagIsSet(Num21, 4)<>0 then begin
          asm
            pushf
            cli
          end;
          EngAddr11View(Total17, @Val41, @Val43);
          if ((FlagIsSet(POctetAt104(Total17)^.v, 2))<>0) and ((FlagIsSet(POctetAt103(Total17)^.v, 32))<>0) then begin
            Val39 := 1;
            Val45 := byte(Val43=0);
          end else begin
            Val39 := 0;
            Val45 := Val43;
          end;
          if Val45<>0 then begin
            SetRTS(Addr14, Val39);
          end;
          asm
            popf
          end;
        end;
        blockwrite(Temp7, Addr15^, Num29, Num30);                       { Write the buffered data. }
        if (FlagIsSet(Num21, 4)<>0) and (Val45<>0) then begin
          SetRTS(Addr14, byte(Val39=0));
        end;
      end;
    end;
  end;
begin
  SetPortStatus(0);
  RunApAbsPcl4 := 1;
  with PFields24(PPointerAt0(longint(Arg))^)^ do begin
    if Val19=0 then begin
      FaxCAddr3View(Total30, 103);
    end else begin
      if Total31<Total32 then begin
        if Total31>Total33 then begin
          seek(Temp11, Total33);
          Num29 := Total31 - Total33;
          ApAbsPclWriteBlock3;
          Num28 := ioresult;
          if Num28<>0 then begin
            FaxCAddr3View(Total30, Num28 + 0);
            exit;
          end;
          if Num29<>Num30 then begin
            FaxCAddr3View(Total30, 101);
            exit;
          end;
        end else begin
          Total33 := Total31;
          Total34 := Total33 + 8192;
          seek(Temp11, Total31);
          Num28 := ioresult;
          if Num28<>0 then begin
            FaxCAddr3View(Total30, Num28 + 0);
            exit;
          end;
        end;
      end;
      if (Arg3 + Total31)>Total34 then begin
        Num29 := Total31 - Total33;
        ApAbsPclWriteBlock3;
        Num28 := ioresult;
        if Num28<>0 then begin
          FaxCAddr3View(Total30, Num28 + 0);
          exit;
        end;
        if Num29<>Num30 then begin
          FaxCAddr3View(Total30, 101);
          exit;
        end;
        Total33 := Total31;
        Total34 := Total33 + 8192;
        Total32 := Total31;
      end;
      move(Arg2, POctetAt02(Total35)^[word(Total31 - Total33)], Arg3);
      inc(Total32, Arg3);
      RunApAbsPcl4 := 0;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApAbsPclSetStatus5(Arg: pointer; Arg2: byte; Arg3: byte);
var
  Buf257: array[1..2] of byte;
  Num31: word absolute Buf257;
begin
  with PFields25(PPointerAt0(longint(Arg))^)^ do begin
    Num31 := PortStatus;
    if (PortStatus=9938) or (PortStatus=9937) then begin
      SetPortStatus(0);
    end;
    Temp12(longint(Arg), Arg2, Arg3);
  end;
  SetPortStatus(Num31);
end;
{ Remove characters from the string. }
function TrimZeros(Arg: string): string;
var
  Buf265: array[1..2] of byte;
  Num36: word absolute Buf265;
begin
  while ((TOctetView5(Arg).v)>0) and ((TOctetView4(Arg).v[TOctetView5(Arg).v])<=32) do begin
    dec(TOctetView5(Arg).v);
  end;
  Num36 := 1;
  while ((TOctetView5(Arg).v)>=Num36) and (((TOctetView4(Arg).v[Num36])<=32) or ((TOctetView4(Arg).v[Num36])=48)) do
begin
    inc(Num36);
  end;
  dec(Num36);
  if Num36>0 then begin
    delete(Arg, 1, Num36);
  end;
  TrimZeros := Arg;
end;
{ Octal str. }
function OctalStr(Arg: longint): string;
var
  Buf257: array[1..2] of byte;
  Num31: word absolute Buf257;
begin
  OctalStr[0] := chr(12);
  for Num31 := 0 to 11 do begin
    OctalStr[12 - Num31] := chr(OctalDigitsBuffer[word(Arg and 7)]);
    Arg := Arg shr 3;
  end;
end;
{ Convert the text to a number. }
function OctalStr2Long(Arg: string): longint;
var
  Buf266: array[1..2] of byte;
  Idx: integer absolute Buf266;
  Buf267: array[1..2] of byte;
  Num37: word absolute Buf267;
  Buf268: array[1..4] of byte;
  Total41: longint absolute Buf268;
  Buf269: array[1..4] of byte;
  Total42: longint absolute Buf269;
  Buf270: array[1..2] of byte;
  Idx2: integer absolute Buf270;
begin
  OctalStr2Long := 0;
  Arg := TrimZeros(Arg);
  if (TOctetView5(Arg).v)<=10 then begin
    Total42 := 0;
    Num37 := 1;
    for Idx := TOctetView5(Arg).v downto 1 do begin
      if not ((TOctetView4(Arg).v[Idx]) in AbsPBuf3View) then begin
        exit;
      end;
      val(chr(TOctetView4(Arg).v[Idx]), Total41, Idx2);
      Total42 := (Total41 * OctalWeightsBuffer[Num37]) + Total42;
      inc(Num37);
    end;
    OctalStr2Long := Total42;
  end;
end;
{ Separate the DOS date and time. }
function ApAbsPclUnpackDate(Arg: longint): longint;
var
  Buf248: array[1..2] of byte;
  Val46: byte absolute Buf248;
  Buf247: array[1..2] of byte;
  Val47: byte absolute Buf247;
  Buf271: array[1..2] of byte;
  Val48: byte absolute Buf271;
  Buf249: array[1..2] of byte;
  Num38: word absolute Buf249;
  Buf272: array[1..2] of byte;
  Num39: word absolute Buf272;
  Buf273: array[1..2] of byte;
  Num40: word absolute Buf273;
  Temp27: TByteArray12 absolute Buf273;
  Buf274: array[1..4] of byte;
  Total43: longint absolute Buf274;
  Buf275: array[1..4] of byte;
  Val49: byte absolute Buf275;
  Total44: longint absolute Buf275;
  Temp28: TByteArray8 absolute Buf275;
  Buf276: array[1..2] of byte;
  Val50: byte absolute Buf276;
  Num41: word absolute Buf276;
  Val51: array[1..4] of byte;
  Val52: byte absolute Val51;
  Total45: longint absolute Val51;
begin
  unpacktime(Arg, DateTime(Temp27));
  Total44 := DayNumber(Num38, Num39, Num40);
  Total43 := SecondsSinceMidnight(Val48, Val47, Val46);
  SetDateCalc4(Val49, Val49, 0, -(3600 * AbsPPosn));
  SetDateCalc3(Temp28, AbsPFlag2View, Val50, Val52);
  ApAbsPclUnpackDate := (longint(Num41) * 86400) + Total45;
end;
{ Ap abs pcl pack date. }
function ApAbsPclPackDate(Arg: longint): longint;
var
  Buf248: array[1..2] of byte;
  Num23: word absolute Buf248;
  Buf247: array[1..2] of byte;
  Num24: word absolute Buf247;
  Buf271: array[1..2] of byte;
  Num42: word absolute Buf271;
  Buf249: array[1..2] of byte;
  Val53: byte absolute Buf249;
  Buf272: array[1..2] of byte;
  Val54: byte absolute Buf272;
  Buf273: array[1..2] of byte;
  Val55: byte absolute Buf273;
  Temp27: TByteArray12 absolute Buf273;
  Buf274: array[1..4] of byte;
  Total43: longint absolute Buf274;
  Buf275: array[1..4] of byte;
  Val49: byte absolute Buf275;
  Total44: longint absolute Buf275;
  Buf277: array[1..4] of byte;
  Total46: longint absolute Buf277;
  Val56: byte;
  Val57: byte absolute Val56;
  Val51: byte;
  Val52: byte absolute Val51;
  Val58: byte;
  Val59: byte absolute Val58;
begin
  SetDateCalc4(AbsPFlag2, Val49, 0, Arg);
  SetDateCalc4(Val49, Val49, 0, 3600 * AbsPPosn);
  SetDateCalc(Total44, Val53, Val54, Val55);
  SetDateCalc2(Total43, Val57, Val52, Val59);
  Num42 := Val57;
  Num24 := Val52;
  Num23 := Val59;
  packtime(DateTime(Temp27), Total46);
  ApAbsPclPackDate := Total46;
end;
{ Read the system clock. }
function CurrentTimeStamp: longint;
var
  Buf247: array[1..4] of byte;
  Total36: longint absolute Buf247;
  Buf271: array[1..2] of byte;
  Num42: word absolute Buf271;
  Buf249: array[1..2] of byte;
  Num38: word absolute Buf249;
  Buf272: array[1..2] of byte;
  Num39: word absolute Buf272;
  Buf273: array[1..2] of byte;
  Num40: word absolute Buf273;
  Buf278: array[1..2] of byte;
  Num43: word absolute Buf278;
  Buf274: array[1..2] of byte;
  Num44: word absolute Buf274;
  Temp29: TByteArray12 absolute Buf274;
  Buf279: array[1..2] of byte;
  Num45: word absolute Buf279;
  Buf275: array[1..2] of byte;
  Num46: word absolute Buf275;
begin
  gettime(Num39, Num38, Num42, Num45);
  getdate(Num44, Num43, Num40, Num46);
  packtime(DateTime(Temp29), Total36);
  CurrentTimeStamp := ApAbsPclUnpackDate(Total36);
end;
begin
  AbsPTotal := 0;
  AbsPFlag2Count := DayNumber(1, 1, 1970);
end.
