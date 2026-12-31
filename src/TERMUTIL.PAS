{ Common UI, log, capture. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit TermUtil;
interface
uses TTypes;
function ReportTermUtilPassword(Arg: byte): byte;
function FormatTermUtil5(Arg: byte): string;
procedure FormatTermUtil4;
procedure SetTermUtil10;
function GetTermUtil8: string;
procedure SetTermUtil11;
procedure TermUtilReadDate2;
procedure TermUtilAssignFile5(var Arg);
procedure TermUtilAssignFile6(var Arg);
procedure TermUtilUpdate2;
procedure TermUtilAssignFile7;
function TermUtilFindText4(Arg: string; var Arg2): byte;
function TermUtilFindFile2(Arg: byte): string;
function FormatTermUtil2(var Arg: openstring; Arg2: word): byte;
function FormatTermUtil3(Arg: TByteArray8): string;
procedure TermUtilClearBuffer2(Arg: TStr20; var Arg2);
procedure FormatTermUtilHost(Arg: byte);
function GetTermUtil5: byte;
function GetTermUtil6(Arg: TByteArray8): byte;
function GetTermUtil10(Arg: string; Arg2: TByteArray8): byte;
function TermUtilFindFile(Arg: string): byte;
function TermUtilGet(Arg: string): byte;
function TermUtilAssignFile(Arg: string): byte;
function TermUtilAssignFile2(Arg: string; Arg2: byte): byte;
procedure PadTermUtilTime(Arg: byte; Arg2: longint);
procedure ShowTermUtil(Arg: string);
procedure ShowErrorMessage(MessageText: string; Mode: byte);
procedure TimeTermUtil4(Arg: string; Arg2: word; Arg3: byte);
procedure TermUtilFindText2(var Arg; Arg2: word; var Arg3; var Arg4);
function FormatTermUtil6(Arg: string): string;
function GetTermUtil4(Arg: TStr30): TStr30;
function TimeTermUtil2: word;
procedure PositionTermUtil5;
procedure ProcessTermUtil3;
procedure TermUtilAssignFile3(Arg: byte);
function TermUtilCreateFileCapture(var Arg; Arg2: TStr79): byte;
procedure TermUtilAssignFileCapture(Arg: byte);
function ShowTermUtil2(var Arg; Arg2: TStr80; Arg3: byte; Arg4: ZSet): word;
function ShowTermUtil3(var Arg; Arg2: TStr80; Arg3: byte): byte;
procedure TermUtilAssignFile4(Arg: TStr8);
procedure TermUtilAllocBuffer;
procedure ShowTermUtilTransfer(Arg: byte);
function TermUtilFindText(Arg: string): string;
function GetTermUtil2(Arg: string): string;
procedure ReportTermUtil(Arg: byte);
procedure ShowTermUtil4;
procedure CloseTermUtil;
procedure ReportTermUtilCall(Arg: string);
procedure ShowTermUtilKey;
function GetTermUtil11(Arg: byte): TStr5;
function FormatTermUtilLine(Arg: word): TStr30;
procedure TermUtilUpdate3;
procedure TermUtilUpdate4;
function GetTermUtil9: TStr20;
procedure TermUtilUpdate;
function TermUtilCreateFile2(var Arg): byte;
function TermUtilGet2(Arg: TStr79): byte;
implementation
uses Dos, Overlay, TermCnst, TermVars, Dialogs, RegInfo, Startup, PhoneIO, FidoMail, HostMode, FaxRecv, PhoneBk, TermEng,
  TermEmul, SoundQ, CpuProbe, FileUtil, ApCom, WinPick, KeyInput, TaskEnv, Windows, MouseDrv, MenuFmt, StrUtil, StrCase,
  OpCrt;
type
  TBlock0=file; PField=^TBlock0;
TBlock02=FByte; PField2=^TBlock02;
TBlock03=text; PField3=^TBlock03;
  TDataFields=record case byte of 0: (z: array[1..9] of byte); 1: (v: byte) end;
var
  UtilFlag2Text: string absolute UtilFlag2;
  ConfBuf2View: ZSet absolute ConfBuf2;
  UtilBufView: ZSet absolute UtilBuf;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  Slot65: longint absolute RandSeed;
  Slot28: byte absolute FileMode;
  ReleaseInfoBuffer: array[0..1] of byte absolute ReleaseInfo;
  UtilBuf2Buffer: array[0..1] of byte absolute UtilBuf2;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  EngStreamValue: byte absolute EngStream;
  UtilArea7Value: byte absolute UtilArea7;
  UtilArea8Value: byte absolute UtilArea8;
  InfoFlag13View: TStr20 absolute InfoFlag13;
  InfoArea8View: FByte absolute InfoArea8;
  UtilFlag12Count: longint absolute UtilFlag12;
  UtilBuf3Count: longint absolute UtilBuf3;
  Slot104: array[0..1] of record v: byte; f: array[1..16] of byte end absolute UserFlag7;
  UserFlag7Buffer: array[0..1] of TStr16 absolute UserFlag7;
  Slot9: array[0..1] of record v: word; f: array[1..2] of byte end absolute TranFlag13;
  Slot31: array[0..1] of record v: byte; f: array[1..3] of byte end absolute TranFlag15;
  InfoBuf4View: TStr20 absolute InfoBuf4;
  ExtPBufBuffer: array[0..1] of TStr46 absolute ExtPBuf;
  UtilFlag13View: TStr46 absolute UtilFlag13;
  InfoFlag32View: TStr20 absolute InfoFlag32;
  Slot20: array[0..1] of record v: byte; f: array[1..28] of byte end absolute ConfFlag35;
  Slot105: array[0..1] of record v: byte; f: array[1..28] of byte end absolute UtilFlag16;
  Slot106: array[0..1] of record v: byte; f: array[1..28] of byte end absolute UtilFlag17;
  Slot107: array[0..1] of record v: byte; f: array[1..28] of byte end absolute UtilFlag18;
  Slot108: array[0..1] of record v: byte; f: array[1..28] of byte end absolute UtilFlag19;
  Slot109: array[0..1] of record v: byte; f: array[1..28] of byte end absolute UtilFlag20;
  Slot110: array[0..1] of record v: byte; f: array[1..28] of byte end absolute ProtFlag32;
  Slot21: array[0..1] of record v: byte; f: array[1..28] of byte end absolute ProtFlag33;
  Slot111: array[0..1] of record v: byte; f: array[1..28] of byte end absolute UserFlag10;
  InfoBuf11View: TStr40 absolute InfoBuf11;
  Slot44: array[0..1] of record v: word; f: array[1..188] of byte end absolute ImpoFlag5;
  Slot45: array[0..1] of record v: word; f: array[1..188] of byte end absolute KeysFlag17;
  FidoBuf3View: TStr30 absolute FidoBuf3;
  Slot112: array[0..1] of record v: byte; f: array[1..55] of byte end absolute UserBuf12;
  Slot96: array[0..1] of record v: byte; f: array[1..55] of byte end absolute UserFlag32;
  NodeArea2Buffer: array[0..1] of TStr45 absolute NodeArea2;
  UserBuf14Buffer: array[0..1] of TStr25 absolute UserBuf14;
  StarAreaView: FByte absolute StarArea;
  UtilStreamValue: byte absolute UtilStream;
  EmsiFlag6Word: word absolute EmsiFlag6;
  ImpoFlag8Buffer: array[0..1] of byte absolute ImpoFlag8;
  ImpoFlag8Text: string absolute ImpoFlag8;
  UIFlag41Text: string absolute UIFlag41;
  FileFlag34View: TStr79 absolute FileFlag34;
  FidoArea5Value: byte absolute FidoArea5;
  NodeFlag10View: TStr79 absolute NodeFlag10;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  ProgFlagView: TStr80 absolute ProgFlag;
  FidoFlag30Word: word absolute FidoFlag30;
  UIAddr3View: TCallBack3 absolute UIAddr3;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Include one character in the running CRC. }
function UpdateCrc32(CurByte: byte; CurCrc: longint): longint; inline($5B/$5A/$59/$52/$53/$31/$CB/$30/$FF/$D1/$E3/$D1/$E3/
$03/$1E/>RegINum/$8B/$07/$8B/$4F/$02/$5B/$5A/$51/$B9/$08/$00/$D1/$EA/$D1/$DB/$E2/$FA/$81/$E2/$FF/$00/$59/$31/$D8/$89/
$CB/$31/$DA);
{ Report term util password. }
function ReportTermUtilPassword(Arg: byte): byte;
var
  Buf194: array[1..17] of byte;
  Temp: TStr16 absolute Buf194;
begin
  ReportTermUtilPassword := 1;
  if (Slot104[Arg].v=0) or (StarFlag17<>7) then begin
  end else begin
    Temp := ShowDialogsPassword(' Access password ');
    if Temp<>GetStrUtil13(UserFlag7Buffer[Arg], 542323) then begin
      ShowErrorMessage('Contact your Administrator/Supervisor', 1);
      ReportTermUtilPassword := 0;
    end;
    LastKey := 0;
  end;
end;
{ Return the terminal settings. }
function GetTermUtil8: string;
begin
  if (StarFlag17=7) and (UtilFlag22=2) then begin
    randomize;
    CallNum := random(2);
    if CallNum=0 then begin
      GetTermUtil8 := '';
    end else begin
      GetTermUtil8 := '.';
    end;
  end else begin
    GetTermUtil8 := '';
  end;
end;
{ Set the terminal settings. }
procedure SetTermUtil10;
var
  Val2: byte;
  Val3: byte absolute Val2;
begin
  randomize;
  Val3 := random(3);
  if (UtilFlag=0) and (Val3=1) and ((UtilNum3 - UtilNum)>1) and (UtilFlag22<>2) and (ElapsedSecs(5)>10) then begin
    UtilFlag := 1;
    EmsiFlag6Word := 1000;
    if (RegITotal>0) and ((EmsiFlag6Word + 2906)>RegITotal) then begin
      UtilFlag22 := 2;
    end;
  end;
end;
{ Format term util. }
procedure FormatTermUtil4;
begin
  if StarFlag17=7 then begin
    ImpoFlag8Text := StrUtilCopyText7(TrimRight(RegistrationLine(1, 1)));
  end else begin
    if StarFlag5 in [1..2] then begin
      ImpoFlag8Text := GetTermUtil9+'/'+StrUtilCopyText7(ReplaceChars(GetStrUtil13(FidoBuf3View, 666), [32], 95));
    end else begin
      if (UtilNum + 21)<UtilNum3 then begin
        ImpoFlag8Text := 'Expired_'+LongStr(UtilNum3 - UtilNum)+'_days_'+StrUtilCopyText7(ReplaceChars(GetStrUtil13(
  FidoBuf3View, 666),
[32], 95));
      end else begin
        ImpoFlag8Text := LongStr((UtilNum + 21) - UtilNum3)+'_days_left_'+StrUtilCopyText7(ReplaceChars(GetStrUtil13(
  FidoBuf3View,
666), [32], 95))+'}{}';
      end;
    end;
  end;
  if StarFlag4<>0 then begin
    TermUtilReadDate2;
  end;
end;
{ Return the terminal settings. }
function GetTermUtil9: TStr20;
begin
  if StarFlag17=7 then begin
    GetTermUtil9 := GetStrUtil14('Øç'#15'æå'#22#23'ª™'#255' ì', 9710, -1161939719);
  end else begin
    case StarFlag5 of
      0: begin
        GetTermUtil9 := GetStrUtil14('€—π4Øgb[ô', 20308, -1161937784);
      end;
      1: begin
        GetTermUtil9 := GetStrUtil14('˙ª"Ç', 94687, -1161945068);
      end;
      2: begin
        GetTermUtil9 := GetStrUtil14('‰pÌ"', 32819, -1161944632);
      end;
    end;
  end;
end;
{ Format term util. }
function FormatTermUtil5(Arg: byte): string;
var
  Val2: byte;
  Val3: byte absolute Val2;
begin
  randomize;
  Val3 := random(5);
  case Val3 of
    0: begin
      ImpoFlag8Text := GetStrUtil14('xÅÕº}â'#16'Ûsó√PX;~õ'#3'7â•'#1' ', 15462, -1161946097);
    end;
    1: begin
      ImpoFlag8Text := GetStrUtil14('ïÇá≈ıK‡W_ñ>ÔÈØz', 67962, -1161950311);
    end;
    2: begin
      ImpoFlag8Text := GetStrUtil14('L'#3'„bH”!Üﬁ !'#29'1«¿Ã•ÜR', 38521, -1161947043);
    end;
    3: begin
      ImpoFlag8Text := GetStrUtil14('QÊmxˆÅ⁄áî@'#2'ø7ckﬁ¶ò', 39382, -1161947593);
    end;
    4: begin
      ImpoFlag8Text := GetStrUtil14('ùr,/pm-ˆ'#4'C‡Înä‹≤*°R', 55155, -1161949713);
    end;
  end;
  if Arg<>0 then begin
    if StarFlag17=7 then begin
      FormatTermUtil5 := '{'+StrUtilCopyText7(ImpoFlag8Text)+','+StrUtilCopyText7(UtilArea)+',+'+StrUtilCopyText7(
  ReplaceChars(TrimRight(
RegistrationLine(1, 1)), [32], 95))+'}{}';
    end else begin
      if StarFlag5 in [1..2] then begin
        FormatTermUtil5 := '{'+StrUtilCopyText7(ImpoFlag8Text)+','+StrUtilCopyText7(UtilArea)+','+GetTermUtil9+'_'+
  StrUtilCopyText7(ReplaceChars(
GetStrUtil13(FidoBuf3View, 666), [32], 95))+'}{}';
      end else begin
        if (UtilNum + 21)<UtilNum3 then begin
          FormatTermUtil5 := '{'+StrUtilCopyText7(ImpoFlag8Text)+','+StrUtilCopyText7(UtilArea)+',Expired_'+LongStr(
  UtilNum3 - UtilNum)+
'_days_'+StrUtilCopyText7(ReplaceChars(GetStrUtil13(FidoBuf3View, 666), [32], 95))+'}{}';
        end else begin
          FormatTermUtil5 := '{'+StrUtilCopyText7(ImpoFlag8Text)+','+StrUtilCopyText7(UtilArea)+','+LongStr((UtilNum +
  21) - UtilNum3)+
'_days_left_'+StrUtilCopyText7(ReplaceChars(GetStrUtil13(FidoBuf3View, 666), [32], 95))+'}{}';
        end;
      end;
    end;
  end else begin
    if StarFlag17=7 then begin
      FormatTermUtil5 := ImpoFlag8Text+','+UtilArea+','+TrimRight(RegistrationLine(1, 1))+','+InfoBuf11View+',Registered';
    end else begin
      if StarFlag5 in [1..2] then begin
        FormatTermUtil5 := ImpoFlag8Text+','+UtilArea+','+GetTermUtil9+','+GetStrUtil13(FidoBuf3View, 666);
      end else begin
        if (UtilNum + 21)<UtilNum3 then begin
          FormatTermUtil5 := ImpoFlag8Text+','+UtilArea+','+InfoArea174+','+InfoBuf11View+',Expired_'+LongStr(UtilNum3 -
  UtilNum)+
'_days_'+GetStrUtil13(FidoBuf3View, 666);
        end else begin
          FormatTermUtil5 := ImpoFlag8Text+','+UtilArea+','+InfoArea174+','+InfoBuf11View+','+LongStr((UtilNum + 21) -
  UtilNum3)+
'_days_left_'+GetStrUtil13(FidoBuf3View, 666);
        end;
      end;
    end;
  end;
  if StarFlag4<>0 then begin
    TermUtilReadDate2;
  end;
end;
{ Set the terminal settings. }
procedure SetTermUtil11;
begin
  CallTotal3 := meml[0: 4];
  CallTotal4 := meml[0: 12];
  inc(UtilNum2);
end;
{ Read the system clock. }
procedure TermUtilReadDate2;
begin
  gettime(CallNum, SetuNum4, PhonNum3, EmsiFlag6Word);
  getdate(CallNum, SetuNum4, PhonNum3, EmsiFlag6Word);
  inc(CallNum);
  if CallNum=1001 then begin
    FidoFlag25 := TermEngCopyData(ImpoFlag6);
  end;
  TermUtilReadDate2;
end;
{ Save the screen for the dialogue. }
procedure TermUtilAssignFile5(var Arg);
begin
  OpenWindow(CentreCol - 32, 2, CentreCol + 32, 11, 112, 112, 3, 0, 240, GetStrUtil13('`…å∑'#13#10'Ÿ'#28'µû¬‘∂ŒÊ<',
  23456));
  RunWindows4;
  WriteAt(3, 2, GetStrUtil13(
'ÈY'#255'õ„Ñ#r«t‘ç©mÃ=ÛËÕ—∏f'#25#19'eMh?%ü3xX'#11'*)Gc∞^'#14'©'#27'¿Tú–'#15'–I°'#0'ã∂»˘]§', 3476));
  WriteAt(2, 3, GetStrUtil13(
'{Œs®∆•}>9wÇ≠Oi^äR0Á+'#30#23'‡˛“b1<∫TÀö¬qI'#28'»'#8'yH''"'#30#2'5'#12'6 '#20'Á'#19'VùÂZãKÃ]…', 1111222));
  WaitTicks(100);
  ImpoFlag7 := 0;
  Slot28 := 194;
  assign(file(Arg), UtilArea11+GetStrUtil13(#11#5'˘', 1932));
  setfattr(Arg, 32);
  reset(file(Arg), 1);
  if ioresult<>0 then begin
    assign(file(Arg), UtilArea11+GetStrUtil13('^Uy', 1931));
    setfattr(Arg, 32);
    reset(file(Arg), 1);
    if ioresult<>0 then begin
      ShowErrorMessage(GetStrUtil13(
'ƒ'#20'`C*ÃÚâ '#29']äd'#8'”∂kÌªK€/a‰'#28'é≤âï'#127#0'_'#18'{pR®¿'#10'€>„bä€ú»=&n?ºSeï'#13'SÂJ', 9876), 1);
      CloseWindow;
      exit;
    end;
  end;
  CallTotal3 := 0;
  {$I+}CallTotal3 := (filesize(file(Arg))) - 1; {$I-}
  FileFlag32 := 6;
  FidoFlag25 := 0;
  OpenWindow(CentreCol - 10, 7, CentreCol + 10, 9, 27, 28, 3, 1, 0, '');
  repeat
    if (CallTotal3 mod 227)=0 then begin
      {$I+}write(output, chr(219)); {$I-}
    end;
    {$I+}seek(file(Arg), CallTotal3); {$I-}
    {$I+}read(FByte(Arg), ImpoFlag6); {$I-}
    dec(CallTotal3, 1);
    if FileFlag32 in [6] then begin
      if ReleaseInfoBuffer[FileFlag32]=ImpoFlag6 then begin
        dec(FileFlag32);
      end;
    end else begin
      if ReleaseInfoBuffer[FileFlag32]=ImpoFlag6 then begin
        dec(FileFlag32);
      end else begin
        FileFlag32 := 6;
      end;
    end;
  until (FileFlag32=0) or (CallTotal3=0) or (FidoFlag25<>0);
  CloseWindow;
  CloseWindow;
end;
{ Save the screen for the dialogue. }
procedure TermUtilAssignFile6(var Arg);
begin
  OpenWindow(CentreCol - 20, (ScreenRows shr 1) - 1, CentreCol + 20, (ScreenRows shr 1) + 1, ConfFlag30, UserFlag9, 3, 1,
  HostFlag27,
' Please wait ');
  RunWindows4;
  UserFlag50 := UserFlag9;
  WaitTicks(100);
  ImpoFlag7 := 0;
  Slot28 := 194;
  assign(file(Arg), UtilArea11+GetStrUtil13(#11#5'˘', 1932));
  setfattr(Arg, 32);
  reset(file(Arg), 1);
  if ioresult<>0 then begin
    assign(file(Arg), UtilArea11+GetStrUtil13('^Uy', 1931));
    setfattr(Arg, 32);
    reset(file(Arg), 1);
    if ioresult<>0 then begin
      ShowErrorMessage('Could not open TERMINAT.EXE', 1);
      CloseWindow;
      exit;
    end;
  end;
  CallTotal3 := 0;
  {$I+}CallTotal3 := (filesize(file(Arg))) - 1; {$I-}
  FileFlag32 := 6;
  FidoFlag25 := 0;
  repeat
    if (CallTotal3 mod 90)=0 then begin
      {$I+}write(output, chr(254)); {$I-}
    end;
    {$I+}seek(file(Arg), CallTotal3); {$I-}
    {$I+}read(FByte(Arg), ImpoFlag6); {$I-}
    dec(CallTotal3, 1);
    if FileFlag32 in [6] then begin
      if UtilBuf2Buffer[FileFlag32]=ImpoFlag6 then begin
        dec(FileFlag32);
      end;
    end else begin
      if UtilBuf2Buffer[FileFlag32]=ImpoFlag6 then begin
        dec(FileFlag32);
      end else begin
        FileFlag32 := 6;
      end;
    end;
  until (FileFlag32=0) or (CallTotal3=0) or (FidoFlag25<>0);
  CloseWindow;
end;
{ Write a line of text. }
procedure TermUtilUpdate;
begin
  DirectVideo := 0;
  ClearWindow;
  RunWindows3;
  {$I+}writeln(output, GetStrUtil14('L{ña'#0#10'Â.‹Ä€ÍD≤oŒ˘‚s YàÂy@Ùée¡ú˛÷)P¨z66]'#7, 79546, -1161929408)); {$I-}
  {$I+}writeln(output, GetStrUtil14(
#9'⁄p$Ó'#11'y… ¡íÍ'#18#4#26'Ω†'#17'ø —ﬁ'#11'y`ü$'#13'ît_B>'#19'ÖsM'#12'?nÇ∆Uﬁy'#19''#9, 74805, -1161907763)); {$I-}
end;
{ Read the system clock. }
procedure TermUtilUpdate2;
var
  Buf195: array[1..2] of byte;
  Num6: word absolute Buf195;
  Buf196: array[1..2] of byte;
  Val4: byte absolute Buf196;
  Num7: word absolute Buf196;
  Buf197: array[1..2] of byte;
  Num8: word absolute Buf197;
  Buf198: array[1..2] of byte;
  Num9: word absolute Buf198;
  Buf199: array[1..128] of byte;
  Val5: byte absolute Buf199;
  Temp2: file absolute Buf199;
begin
  gettime(Num6, Num7, Num8, Num9);
  if Val4 in [1..30, 40..60] then begin
  end else begin
    assign(Temp2, UtilArea11+GetStrUtil13('Iõâ', 1928));
    setfattr(Val5, 32);
    rewrite(Temp2, 128);
    close(Temp2);
    TermUtilUpdate;
    halt(254);
  end;
end;
{ Term util assign file. }
procedure TermUtilAssignFile7;
var
  Buf200: array[1..128] of byte;
  Val6: byte absolute Buf200;
  Temp3: file absolute Buf200;
begin
  UtilFlag7 := 1;
  assign(Temp3, UtilArea11+GetStrUtil13('Iõâ', 1928));
  setfattr(Val6, 32);
  rewrite(Temp3, 128);
  close(Temp3);
  TermUtilUpdate;
  halt(255);
end;
{ Locate the text in the string. }
function TermUtilFindText4(Arg: string; var Arg2): byte;
var
  Val7: byte;
  Val8: byte absolute Val7;
begin
  TermUtilFindText4 := 0;
  for Val8 := 1 to 5 do begin
    if pos(UserBuf14Buffer[Val8], Arg)=1 then begin
      TermUtilFindText4 := 1;
      byte(Arg2) := Val8;
      exit;
    end;
  end;
end;
{ Start the directory search. }
function TermUtilFindFile2(Arg: byte): string;
var
  Buf201: array[1..130] of byte;
  Temp4: TStr128 absolute Buf201;
  Buf202: array[1..14] of byte;
  Val9: byte absolute Buf202;
  Temp5: string absolute Buf202;
  Buf203: array[1..8] of byte;
  Total8: longint absolute Buf203;
  Buf204: array[1..22] of byte;
  Temp6: TByteArray43 absolute Buf204;
  Arg5: array[1..4] of byte;
begin
  Temp4 := TrimChars(NodeArea2Buffer[Arg], [32]);
  if (pos('?', Temp4)<>0) or (pos('*', Temp4)<>0) then begin
    findfirst(Temp4, 32, SearchRec(Temp6));
    TermUtilFindFile2 := GetStrCase(DirectoryPart(Temp4))+Temp5;
    CallTotal3 := 0;
    while DosStatus=0 do begin
      if Total8>CallTotal3 then begin
        val(copy(Temp5, Val9 - 2, 255), CallTotal4, TranPosn);
        if TranPosn=0 then begin
          TermUtilFindFile2 := GetStrCase(DirectoryPart(Temp4))+Temp5;
          CallTotal3 := Total8;
        end;
      end;
      findnext(SearchRec(Temp6));
    end;
  end else begin
    TermUtilFindFile2 := Temp4;
  end;
end;
{ Locate the text in the string. }
function FormatTermUtil2(var Arg: openstring; Arg2: word): byte;
var
  Buf205: array[1..51] of byte;
  Buf206: array[0..1] of byte absolute Buf205;
  Val10: byte absolute Buf205;
  Temp7: TStr50 absolute Buf205;
  Val11: byte;
  Val12: byte absolute Val11;
  Val13: byte;
  Val14: byte absolute Val13;
begin
  FormatTermUtil2 := 0;
  Temp7 := TrimRight(Arg);
  UtilArea6 := LongStr(Arg2);
  UtilArea7 := '0';
  UtilArea8 := '0';
  UtilArea9 := '0';
  UtilFlag11 := 0;
  UtilArea2 := UtilArea6;
  UtilArea3 := '0';
  UtilArea4 := '0';
  UtilArea5 := '0';
  FidoFlag25 := 1;
  for Val12 := 1 to Val10 do begin
    if not (Buf206[Val12] in [42, 46..58]) then begin
      FidoFlag25 := 0;
    end;
  end;
  if FidoFlag25<>0 then begin
    Val12 := pos(':', Temp7);
    if Val12>pos('/', Temp7) then begin
      FidoFlag25 := 0;
    end else begin
      if Val12<>0 then begin
        UtilArea6 := copy(Temp7, 1, Val12 - 1);
      end;
      delete(Temp7, 1, Val12);
      Val12 := pos('/', Temp7);
      if Val12<>0 then begin
        UtilArea7 := copy(Temp7, 1, Val12 - 1);
      end else begin
        UtilArea7 := LongStr(Slot44[UserFlag46].v);
      end;
      if UtilArea7Value=0 then begin
        UtilArea7 := '*';
      end;
      delete(Temp7, 1, Val12);
      Val14 := pos('.', Temp7);
      if Val14=0 then begin
        UtilArea8 := Temp7;
      end else begin
        if Val12=0 then begin
          UtilArea8 := LongStr(Slot45[UserFlag46].v);
        end else begin
          UtilArea8 := copy(Temp7, 1, Val14 - 1);
        end;
        UtilArea9 := copy(Temp7, Val14 + 1, 255);
      end;
      if UtilArea8Value=0 then begin
        UtilArea8 := '*';
      end;
      Arg := UtilArea6+':'+UtilArea7+'/'+UtilArea8;
      if UtilArea9<>'0' then begin
        Arg := Arg+'.'+UtilArea9;
      end;
      FormatTermUtil2 := 1;
    end;
  end;
  if FidoFlag25=0 then begin
    Arg := ReplaceChars(Arg, [32], 95);
  end;
end;
{ Format term util. }
function FormatTermUtil3(Arg: TByteArray8): string;
var
  Buf207: array[1..8] of byte;
  Val15: byte absolute Buf207;
  Temp8: TStr6 absolute Buf207;
begin
  if (TWordView6(Arg).v)=0 then begin
    Val15 := 0;
  end else begin
    Temp8 := '.'+LongStr(TWordView6(Arg).v);
  end;
  FormatTermUtil3 := LongStr(TWordView3(Arg).v)+':'+LongStr(TWordView4(Arg).v)+'/'+LongStr(TWordView5(Arg).v)+Temp8;
end;
{ Initialise the work area. }
procedure TermUtilClearBuffer2(Arg: TStr20; var Arg2);
var
  Val16: byte;
  Val17: byte absolute Val16;
begin
  if pos('@', Arg)<>0 then begin
    delete(Arg, pos('@', Arg), 255);
  end;
  if (TOctetView3(Arg).v)=0 then begin
    Arg := '0:0/0';
  end else begin
    Arg := TrimChars(Arg, ConfBuf2View-[46..58]);
  end;
  fillchar(Arg2, 8, 0);
  Val17 := pos(':', Arg);
  if Val17<>0 then begin
    word(Arg2) := LeadingNumber(copy(Arg, 1, Val17 - 1));
    delete(Arg, 1, Val17);
  end else begin
    word(Arg2) := FidoNum2;
  end;
  if word(Arg2)>4096 then begin
    word(Arg2) := 4096;
  end;
  Val17 := pos('/', Arg);
  if Val17<>0 then begin
    TWordAt2(Arg2).v := LeadingNumber(copy(Arg, 1, Val17 - 1));
    delete(Arg, 1, Val17);
  end else begin
    TWordAt2(Arg2).v := InfoNum8;
  end;
  Val17 := pos('.', Arg);
  if Val17=0 then begin
    TWordAt4(Arg2).v := LeadingNumber(Arg);
  end else begin
    TWordAt4(Arg2).v := LeadingNumber(copy(Arg, 1, Val17 - 1));
    delete(Arg, 1, Val17);
    TWordAt6(Arg2).v := LeadingNumber(Arg);
  end;
end;
{ Locate the text in the string. }
procedure FormatTermUtilHost(Arg: byte);
var
  Val2: byte;
  Val3: byte absolute Val2;
  Buf195: byte;
  Val18: byte absolute Buf195;
  Val19: byte;
  Val20: byte absolute Val19;
begin
  {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
  inc(CallTotal3, 1);
  if (ImpoFlag8=0) or (ImpoFlag9=59) then begin
    ImpoFlag8 := 0;
  end else begin
    Val3 := 1;
    if Arg<>0 then begin
      for Val20 := 8 to 13 do begin
        if UpperText(StrUtilCopyText4(ImpoFlag8Text, Val20))='MO' then begin
          Val3 := 0;
        end;
      end;
    end;
    UtilArea5 := '0';
    UIFlag41Text := UpperText(StrUtilCopyText4(ImpoFlag8Text, 1));
    if UIFlag41Text='ZONE' then begin
      UtilArea2 := StrUtilCopyText4(ImpoFlag8Text, 2);
      UtilArea3 := '1';
      UtilArea4 := '0';
      UtilArea5 := '0';
      UtilFlag11 := 0;
    end else begin
      if UIFlag41Text='HOST' then begin
        UtilArea5 := '0';
        Val20 := pos('UBOSS:', ImpoFlag8Text);
        if Val20<>0 then begin
          inc(Val20, 6);
          Val18 := Val20;
          while (Val18<=ImpoFlag8) and (ImpoFlag8Buffer[Val18]<>44) do begin
            inc(Val18);
          end;
          TermUtilClearBuffer2(copy(ImpoFlag8Text, Val20, Val18 - Val20), FidoFlag30);
          UtilArea3 := LongStr(FidoNum4);
          UtilArea4 := LongStr(FidoNum5);
          UtilFlag11 := 1;
        end else begin
          UtilArea3 := StrUtilCopyText4(ImpoFlag8Text, 2);
          UtilArea4 := '0';
          UtilFlag11 := 0;
        end;
      end else begin
        if UIFlag41Text='REGION' then begin
          UtilArea3 := StrUtilCopyText4(ImpoFlag8Text, 2);
          UtilArea4 := '0';
          UtilArea5 := '0';
          UtilFlag11 := 0;
        end else begin
          if UIFlag41Text='POINT' then begin
            UtilArea5 := StrUtilCopyText4(ImpoFlag8Text, 2);
            UtilFlag11 := 0;
          end else begin
            if UIFlag41Text='BOSS' then begin
              TermUtilClearBuffer2(StrUtilCopyText4(ImpoFlag8Text, 2), FidoFlag30);
              UtilArea2 := LongStr(FidoFlag30Word);
              UtilArea3 := LongStr(FidoNum4);
              UtilArea4 := LongStr(FidoNum5);
              UtilArea5 := LongStr(FidoNum6);
              UtilFlag11 := 1;
            end else begin
              if UtilFlag11<>0 then begin
                UtilArea5 := StrUtilCopyText4(ImpoFlag8Text, 2);
              end else begin
                UtilArea4 := StrUtilCopyText4(ImpoFlag8Text, 2);
              end;
            end;
          end;
        end;
      end;
    end;
    if Val3=0 then begin
      ImpoFlag8 := 0;
      UIFlag41 := 0;
    end;
  end;
end;
{ Return the terminal settings. }
function GetTermUtil5: byte;
begin
  GetTermUtil5 := 1;
  if (UtilArea9<>'*') and (UtilArea9<>UtilArea5) then begin
    GetTermUtil5 := 0;
    exit;
  end;
  if (UtilArea8<>'*') and (UtilArea8<>UtilArea4) then begin
    GetTermUtil5 := 0;
    exit;
  end;
  if (UtilArea7<>'*') and (UtilArea7<>UtilArea3) then begin
    GetTermUtil5 := 0;
    exit;
  end;
  if (UtilArea6<>'*') and (UtilArea6<>UtilArea2) then begin
    GetTermUtil5 := 0;
    exit;
  end;
end;
{ Return the terminal settings. }
function GetTermUtil6(Arg: TByteArray8): byte;
begin
  GetTermUtil6 := 1;
  if ((TWordView4(Arg).v)<>0) or ((TWordView5(Arg).v)<>0) or ((TWordView6(Arg).v)<>0) then begin
    GetTermUtil6 := 0;
  end;
end;
{ Return the terminal settings. }
function GetTermUtil10(Arg: string; Arg2: TByteArray8): byte;
var
  Buf208: array[1..2] of byte;
  Num10: word absolute Buf208;
  Buf209: array[1..2] of byte;
  Num11: word absolute Buf209;
  Buf210: array[1..2] of byte;
  Num12: word absolute Buf210;
  Buf211: array[1..2] of byte;
  Val21: byte absolute Buf211;
  Num13: word absolute Buf211;
begin
  GetTermUtil10 := 0;
  TermUtilClearBuffer2(Arg, Val21);
  if (((TWordView3(Arg2).v)=Num13) or (UserFlag34=0)) and ((TWordView4(Arg2).v)=Num12) and ((TWordView5(Arg2).v)=Num11)
  and ((TWordView6(
Arg2).v)=Num10) then begin
    GetTermUtil10 := 1;
  end;
end;
{ Start the directory search. }
function TermUtilFindFile(Arg: string): byte;
begin
  TermUtilFindFile := 0;
  if (UtilFlag13=0) or ((UtilFlag14<>92) and (UtilFlag15<>58)) then begin
    findfirst(ProgFlagView+UtilFlag13View+Arg, 32, SearchRec(ConfBuf9View));
  end else begin
    findfirst(UtilFlag13View+Arg, 32, SearchRec(ConfBuf9View));
  end;
  if DosStatus=0 then begin
    TermUtilFindFile := 1;
  end;
end;
{ Start the directory search. }
function TermUtilGet(Arg: string): byte;
begin
  TermUtilGet := 0;
  if (UtilFlag2=0) or ((UtilFlag3<>92) and (UtilFlag4<>58)) then begin
    findfirst(ProgFlagView+UtilFlag2Text+Arg, 32, SearchRec(ConfBuf9View));
  end else begin
    findfirst(UtilFlag2Text+Arg, 32, SearchRec(ConfBuf9View));
  end;
  if DosStatus=0 then begin
    TermUtilGet := 1;
  end;
end;
{ Check the file operation. }
function TermUtilAssignFile(Arg: string): byte;
begin
  TermUtilAssignFile := 0;
  if (UtilFlag13<>0) and (UtilFlag15<>58) and (UtilFlag14<>92) then begin
    assign(PhonStream, ProgFlagView+UtilFlag13View+Arg);
  end else begin
    assign(PhonStream, UtilFlag13View+Arg);
  end;
  {$I+}settextbuf(PhonStream, PhonFlag33, 4096); {$I-}
  reset(PhonStream);
  FidoNum3 := ioresult;
  if FidoNum3<>0 then begin
    assign(PhonStream, ProgFlagView+Arg);
    {$I+}settextbuf(PhonStream, PhonFlag33, 4096); {$I-}
    reset(PhonStream);
    FidoNum3 := ioresult;
  end;
  if FidoNum3=0 then begin
    TermUtilAssignFile := 1;
  end;
end;
{ Check the file operation. }
function TermUtilAssignFile2(Arg: string; Arg2: byte): byte;
var
  Buf212: array[1..68] of byte;
  Temp9: TStr67 absolute Buf212;
  Buf213: array[1..10] of byte;
  Temp10: string absolute Buf213;
  Temp11: TStr8 absolute Buf213;
  Buf214: array[1..6] of byte;
  Temp12: string absolute Buf214;
  Temp13: TStr4 absolute Buf214;
begin
  TermUtilAssignFile2 := 0;
  if Arg2<>0 then begin
    assign(PhonStream, Arg);
    append(PhonStream);
    FidoNum3 := ioresult;
    if FidoNum3<>0 then begin
      fsplit(Arg, Temp9, Temp11, Temp13);
      assign(PhonStream, UtilFlag13View+Temp10+Temp12);
      append(PhonStream);
      FidoNum3 := ioresult;
      if FidoNum3<>0 then begin
        assign(PhonStream, Arg);
        rewrite(PhonStream);
        FidoNum3 := ioresult;
      end;
    end;
  end else begin
    assign(PhonStream, Arg);
    rewrite(PhonStream);
    FidoNum3 := ioresult;
  end;
  {$I+}settextbuf(PhonStream, PhonFlag33, 4096); {$I-}
  if FidoNum3=0 then begin
    TermUtilAssignFile2 := 1;
  end;
end;
{ Check the file operation. }
function TermUtilCreateFile2(var Arg): byte;
begin
  TermUtilCreateFile2 := 1;
  append(text(Arg));
  if ioresult<>0 then begin
    rewrite(text(Arg));
    if ioresult<>0 then begin
      TermUtilCreateFile2 := 0;
    end;
  end;
end;
{ Pad term util time. }
procedure PadTermUtilTime(Arg: byte; Arg2: longint);
var
  Buf215: array[1..80] of byte;
  Val22: byte absolute Buf215;
  Temp14: TStr79 absolute Buf215;
  Buf216: array[1..4] of byte;
  Total9: longint absolute Buf216;
begin
  if KeysPosn<>(-1) then begin
    if Arg2=0 then begin
      Total9 := ElapsedSecs(1);
    end else begin
      Total9 := Arg2;
    end;
    if Total9<0 then begin
      Total9 := 0;
    end;
    UtilTotal := GetTermEng4(Total9) + DialTotal2;
    inc(EngTotal2, UtilTotal);
    inc(PLongAt229(DialTotalBuffer[KeysPosn])^.v, Total9);
    if KeysPosn=0 then begin
      inc(CallTotal2, UtilTotal);
    end else begin
      inc(PLongAt241(DialTotalBuffer[KeysPosn])^.v, UtilTotal);
      inc(PLongAt245(DialTotalBuffer[KeysPosn])^.v, UtilTotal);
    end;
    if Arg<>0 then begin
      Val22 := 0;
      if (FidoFlag12<>0) and (UtilTotal>0) then begin
        ImpoFlag8Text := 'Costs: '+PadTermEng(Total9)+' = '+PadRight(CallArea, 6)+StrUtilDeleteText4(UtilTotal);
        if HostTotal3<>0 then begin
          Temp14 := 'Costs: '+PadTermEng(Total9)+' = '+PadRight(HostArea5, 6)+StrUtilDeleteText4((UtilTotal * HostTotal3)
  div
1000);
        end;
      end else begin
        if ElapsedSecs(1)>=3 then begin
          ImpoFlag8Text := 'Time used: '+PadTermEng(Total9);
        end else begin
          ImpoFlag8 := 0;
        end;
      end;
      if ImpoFlag8<>0 then begin
        if FidoFlag14<>0 then begin
          TimeTermUtil4(ImpoFlag8Text, 30, 1);
        end;
        RunTermEng3(ImpoFlag8Text);
        if Val22<>0 then begin
          RunTermEng3(Temp14);
        end;
      end;
    end;
    KeysPosn := -1;
  end;
  UtilTotal := 0;
  DialTotal4 := 0;
  DialTotal2 := 0;
end;
{ Save the screen for the dialogue. }
procedure ShowTermUtil(Arg: string);
var
  Val23: array[1..2] of byte;
  Num14: word absolute Val23;
  Buf217: array[1..2] of byte;
  Num15: word absolute Buf217;
  Buf218: array[1..2] of byte;
  Num16: word absolute Buf218;
begin
  Num14 := (TOctetView5(Arg).v) div 70;
  Num15 := TOctetView5(Arg).v;
  if Num15>70 then begin
    Num15 := 70;
  end;
  Num16 := (Num15 shr 1) + 2;
  OpenWindow((CentreCol - Num16) - 1, 9, (CentreCol + Num16) + (Num15 mod 2), Num14 + 13, TranFlag4, TranFlag5, 2, 0, 0,
  '');
  RunWindows4;
  for Num15 := 0 to Num14 do begin
    WriteAt(3, Num15 + 2, copy(Arg, (70 * Num15) + 1, 70));
  end;
  MoveCursor(3, 2);
end;
{ Mark the start of the interval. }
procedure ShowErrorMessage(MessageText: string; Mode: byte);
begin
  ScanWinPick2;
  ShowTermUtil4;
  ShowTermUtil(MessageText);
  StartClock(8);
  while ((InfoFlag29 * 10)>ElapsedTicks(8)) and (KeyReady=0) do begin
    RunTaskEnv2;
  end;
  CloseWindow;
  CloseTermUtil;
  if Mode<>0 then begin
    ScanWinPick2;
  end;
end;
{ Mark the start of the interval. }
procedure TimeTermUtil4(Arg: string; Arg2: word; Arg3: byte);
begin
  ScanWinPick2;
  ShowTermUtil4;
  ShowTermUtil(Arg);
  StartClock(8);
  while ((10 * Arg2)>ElapsedTicks(8)) and (KeyReady=0) do begin
    RunTaskEnv2;
  end;
  CloseWindow;
  CloseTermUtil;
  if Arg3<>0 then begin
    ScanWinPick2;
  end;
end;
{ Locate the text in the string. }
procedure TermUtilFindText2(var Arg; Arg2: word; var Arg3; var Arg4);
var
  Val2: byte;
  Val3: byte absolute Val2;
begin
  Val3 := pos('!M', UpperText(string(Arg)));
  if Val3<>0 then begin
    byte(Arg3) := 1;
    delete(string(Arg), Val3, 2);
  end;
  Val3 := pos('!W', UpperText(string(Arg)));
  if Val3<>0 then begin
    byte(Arg4) := 1;
    delete(string(Arg), Val3, 2);
  end;
end;
{ Locate the text in the string. }
function FormatTermUtil6(Arg: string): string;
var
  Val24: byte;
  Val25: byte absolute Val24;
  Val23: byte;
  Val26: byte absolute Val23;
  Buf219: array[1..256] of byte;
  Temp15: string absolute Buf219;
begin
  Temp15 := UpperText(Arg);
  Val25 := pos('!B', Temp15);
  if Val25<>0 then begin
    delete(Arg, Val25, 2);
    insert(LongStr(ConfTotal5), Arg, Val25);
  end;
  Temp15 := UpperText(Arg);
  Val25 := pos('!L', Temp15);
  if Val25<>0 then begin
    delete(Arg, Val25, 2);
    insert(LongStr(DialTotal6), Arg, Val25);
  end;
  Temp15 := UpperText(Arg);
  Val25 := pos('!P', Temp15);
  if Val25<>0 then begin
    delete(Arg, Val25, 2);
    insert(LongStr(ConfFlag36), Arg, Val25);
  end;
  Temp15 := UpperText(Arg);
  Val25 := pos('!C', Temp15);
  if Val25<>0 then begin
    delete(Arg, Val25, 2);
    insert(LongStr(ConfFlag36), Arg, Val25);
  end;
  Temp15 := UpperText(Arg);
  Val25 := pos('!0', Temp15);
  if Val25<>0 then begin
    delete(Arg, Val25, 2);
    Val26 := XferFlag21;
    if Val26=0 then begin
      Val26 := 1;
    end;
    insert(StripBackslash(ExtPBufBuffer[Val26]), Arg, Val25);
  end;
  Temp15 := UpperText(Arg);
  Val25 := pos('!I', Temp15);
  if Val25<>0 then begin
    delete(Arg, Val25, 2);
    insert(LongStr(Slot31[ConfFlag36].v), Arg, Val25);
  end;
  Temp15 := UpperText(Arg);
  Val25 := pos('!A', Temp15);
  if Val25<>0 then begin
    delete(Arg, Val25, 2);
    insert(LongStr(Slot9[ConfFlag36].v), Arg, Val25);
  end;
  Temp15 := UpperText(Arg);
  Val25 := pos('!F2', Temp15);
  if Val25<>0 then begin
    delete(Arg, Val25, 3);
    insert(FileFlag34View, Arg, Val25);
  end;
  Temp15 := UpperText(Arg);
  Val25 := pos('!F', Temp15);
  if Val25<>0 then begin
    delete(Arg, Val25, 2);
    insert(FidoArea5, Arg, Val25);
  end;
  Temp15 := UpperText(Arg);
  Val25 := pos('!D2', Temp15);
  if Val25<>0 then begin
    delete(Arg, Val25, 3);
    insert(NodeFlag10View, Arg, Val25);
  end;
  Temp15 := UpperText(Arg);
  Val25 := pos('!D', Temp15);
  if Val25<>0 then begin
    delete(Arg, Val25, 2);
    insert(NodeArea3, Arg, Val25);
  end;
  FormatTermUtil6 := Arg;
end;
{ Return the terminal settings. }
function GetTermUtil4(Arg: TStr30): TStr30;
begin
  if DialFlag13<>0 then begin
    GetTermUtil4 := RepeatChar(46, TOctetView9(Arg).v);
  end else begin
    GetTermUtil4 := Arg;
  end;
end;
{ Mark the start of the interval. }
function TimeTermUtil2: word;
begin
  StartClock(6);
  CallTotal3 := 0;
  CallTotal4 := 1;
  while (ElapsedTicks(6)<100) and (KeyReady=0) do begin
    CallTotal5 := 1;
    for CallTotal4 := 1 to 100 do begin
      CallTotal5 := CallTotal5 * 2;
    end;
    inc(CallTotal3, 1);
  end;
  if CpuPPosn<7 then begin
    TimeTermUtil2 := CallTotal3 div 5;
  end else begin
    TimeTermUtil2 := (CallTotal3 * 10) div 32;
  end;
end;
{ Allow for the width of the current screen. }
procedure PositionTermUtil5;
begin
  SetTermEmul11(SetuFlag9);
  UserFlag50 := SetuFlag9;
  if KeysFlag24<>0 then begin
    ProcessWindows2(1, 1, ScreenCols, ScreenRows - 1, SetuFlag9, 32);
  end else begin
    ProcessWindows2(1, 1, ScreenCols, ScreenRows, SetuFlag9, 32);
  end;
  MoveCursor(1, 1);
  RunTermEmul11(1, 1);
end;
{ Process the terminal settings. }
procedure ProcessTermUtil3;
begin
  Slot65 := UtilBuf3Count + 6789;
  for EmsiFlag6Word := 14 to 16776 do begin
    mem[dseg: ofs(UtilFlag12)+EmsiFlag6Word] := (mem[dseg: ofs(UtilFlag12)+EmsiFlag6Word]) xor RunStrUtil(256);
  end;
end;
{ Check the file operation. }
procedure TermUtilAssignFile3(Arg: byte);
var
  Buf215: array[1..80] of byte;
  Temp14: TStr79 absolute Buf215;
  Buf220: array[1..80] of byte;
  Temp16: TStr79 absolute Buf220;
  Buf221: array[1..2] of byte;
  Num17: word absolute Buf221;
begin
  if SetuFlag45<>0 then begin
    if SetuFlag65<>0 then begin
      if pos('.', UtilArea10)=0 then begin
        Temp14 := UtilArea10+'.2CB';
      end else begin
        Temp14 := copy(UtilArea10, 1, pos('.', UtilArea10))+'2CB';
      end;
      assign(ImpoArea5, Temp14);
      erase(ImpoArea5);
      FidoNum3 := ioresult;
      if pos('.', UtilArea10)=0 then begin
        Temp16 := UtilArea10+'.CBK';
      end else begin
        Temp16 := copy(UtilArea10, 1, pos('.', UtilArea10))+'CBK';
      end;
      assign(ImpoArea5, Temp16);
      rename(ImpoArea5, Temp14);
      FidoNum3 := ioresult;
    end;
    if pos('.', UtilArea10)=0 then begin
      Temp14 := UtilArea10+'.CBK';
    end else begin
      Temp14 := copy(UtilArea10, 1, pos('.', UtilArea10))+'CBK';
    end;
    assign(ImpoArea5, Temp14);
    erase(ImpoArea5);
    FidoNum3 := ioresult;
    assign(ImpoArea5, UtilArea10);
    rename(ImpoArea5, Temp14);
    FidoNum3 := ioresult;
  end;
  StarNum2 := UtilNum3;
  InfoArea10 := UtilArea;
  erase(StarArea);
  FidoNum3 := ioresult;
  rewrite(StarArea, 16777);
  if ioresult=0 then begin
    StarFlag18 := SetuFlag38;
    randomize;
    UtilBuf3Count := RunStrUtil(40000);
    if StarFlag18<>0 then begin
      ProcessTermUtil3;
    end;
    UtilFlag12Count := -1;
    for Num17 := 4 to 16776 do begin
      UtilFlag12Count := UpdateCrc32(mem[dseg: ofs(UtilFlag12)+Num17], UtilFlag12Count);
    end;
    {$I+}write(StarAreaView, UtilFlag12); {$I-}
    if StarFlag18<>0 then begin
      ProcessTermUtil3;
    end;
    close(StarArea);
    FidoNum3 := ioresult;
  end;
  if Arg<>0 then begin
    if SetuFlag37<>0 then begin
      ShowErrorMessage('Saved. Autosave is enabled, so there is really no need', 1);
    end else begin
      ShowErrorMessage('Saved', 1);
    end;
  end;
  if SetuFlag41<>0 then begin
    CpuProbeCallDos2;
  end;
end;
{ Check the file operation. }
function TermUtilCreateFileCapture(var Arg; Arg2: TStr79): byte;
var
  Buf222: array[1..256] of byte;
  Temp17: file absolute Buf222;
  Temp18: text absolute Buf222;
  Buf223: array[1..80] of byte;
  Temp19: TStr79 absolute Buf223;
begin
  TermUtilCreateFileCapture := 0;
  reset(text(Arg));
  FidoNum3 := ioresult;
  if FidoNum3<>0 then begin
    rewrite(text(Arg));
    FidoNum3 := ioresult;
  end else begin
    FidoNum3 := 99;
    FileFlag32 := ShowDialogs2('Capture file exists', 'Append', 'Overwrite', 'Cancel', 3, 1);
    if FileFlag32<3 then begin
      if FileFlag32=1 then begin
        append(text(Arg));
      end else begin
        Temp19 := copy(Arg2, 1, pos('.', Arg2))+'BAK';
        assign(Temp18, Temp19);
        erase(Temp17);
        FidoNum3 := ioresult;
        assign(Temp18, Arg2);
        rename(Temp17, Temp19);
        FidoNum3 := ioresult;
        rewrite(text(Arg));
      end;
      FidoNum3 := ioresult;
    end;
  end;
  if FidoNum3=0 then begin
    TermUtilCreateFileCapture := 1;
  end else begin
    if FidoNum3<>99 then begin
      ShowErrorMessage('Unable to open file', 1);
    end;
  end;
end;
{ Check the file operation. }
procedure TermUtilAssignFileCapture(Arg: byte);
var
  Buf215: array[1..80] of byte;
  Temp14: TStr79 absolute Buf215;
begin
  if UtilFlag24=0 then begin
    if (Arg=0) or ((Arg<>0) and ((ShowTermUtil3(UtilArea12, 'Capture(PRN)', 2))<>0)) then begin
      FidoFlag25 := 0;
      if (UtilArea12='PRN') or (pos('LPT', UtilArea12)=1) then begin
        Temp14 := UtilArea12;
        assign(UtilStream, Temp14);
        {$I+}settextbuf(UtilStream, UtilFlag23, 2048); {$I-}
        rewrite(UtilStream);
        if ioresult=0 then begin
          FidoFlag25 := 1;
        end;
      end else begin
        Temp14 := ExpandEnv(SetuArea2+UtilArea12)+'.CAP';
        assign(UtilStream, Temp14);
        {$I+}settextbuf(UtilStream, UtilFlag23, 2048); {$I-}
        if SetuFlag51<>0 then begin
          rewrite(UtilStream);
          if ioresult=0 then begin
            FidoFlag25 := 1;
          end;
        end else begin
          if SetuFlag52<>0 then begin
            append(UtilStream);
            if ioresult=0 then begin
              FidoFlag25 := 1;
            end else begin
              rewrite(UtilStream);
              if ioresult=0 then begin
                FidoFlag25 := 1;
              end;
            end;
          end else begin
            FidoFlag25 := TermUtilCreateFileCapture(UtilStreamValue, Temp14);
          end;
        end;
      end;
      if FidoFlag25<>0 then begin
        writeln(UtilStream, CentreText('Capture file opened '+MenuFmtReadDate+' '+MenuFmtReadTime2, 40));
        writeln(UtilStream, RepeatChar(CallFlag3, 79)+#13#10);
        if ioresult=0 then begin
          UtilFlag24 := 1;
        end;
      end;
    end;
  end else begin
    writeln(UtilStream, #13#10+RepeatChar(CallFlag3, 79)+#13#10);
    FidoNum3 := ioresult;
    close(UtilStream);
    FidoNum3 := ioresult;
    UtilFlag24 := 0;
    ShowErrorMessage('Capture file closed', 1);
  end;
end;
{ Save the screen for the dialogue. }
function ShowTermUtil2(var Arg; Arg2: TStr80; Arg3: byte; Arg4: ZSet): word;
var
  Val27: byte;
  Val28: byte absolute Val27;
begin
  if byte(Arg)>70 then begin
    delete(string(Arg), 71, 255);
  end;
  if (Arg3 mod 2)=0 then begin
    Val28 := 1;
  end else begin
    Val28 := 0;
  end;
  ShowTermUtil4;
  OpenWindow((CentreCol - 2) - (Arg3 shr 1), (ScreenRows shr 1) - 1, ((CentreCol + 2) + (Arg3 shr 1)) - Val28, (
  ScreenRows shr 1) + 1,
ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' '+Arg2+' ');
  LastKey := RunWinPick4(2, 1, SetuFlag10, SetuFlag11, Arg3, TStr80(Arg), Arg4);
  if byte(Arg)=0 then begin
    LastKey := 65535;
  end;
  ShowTermUtil2 := LastKey;
  LastKey := 0;
  CloseWindow;
  CloseTermUtil;
end;
{ Save the screen for the dialogue. }
function ShowTermUtil3(var Arg; Arg2: TStr80; Arg3: byte): byte;
begin
  ShowTermUtil4;
  if Arg3=0 then begin
    OpenWindow(CentreCol - 30, (ScreenRows shr 1) - 1, CentreCol + 30, (ScreenRows shr 1) + 1, ConfFlag30, UserFlag9, 3,
  1, HostFlag27, Arg2);
  end else begin
    OpenWindow(CentreCol - 8, (ScreenRows shr 1) - 1, CentreCol + 7, (ScreenRows shr 1) + 1, ConfFlag30, UserFlag9, 3, 1,
  HostFlag27, Arg2);
  end;
  UserFlag := 1;
  if Arg3=0 then begin
    SetuNum4 := GetTermEng3(2, 1, 57, TStr80(Arg));
  end else begin
    if Arg3=1 then begin
      SetuNum4 := GetTermEng3(2, 1, 12, TStr80(Arg));
    end else begin
      if Arg3=2 then begin
        SetuNum4 := RunWinPick4(4, 1, SetuFlag10, SetuFlag11, 8, TStr80(Arg), ConfBuf2View-UtilBufView);
      end;
    end;
  end;
  UserFlag := 0;
  CloseWindow;
  CloseTermUtil;
  if (SetuNum4=27) or (byte(Arg)=0) then begin
    ShowTermUtil3 := 0;
  end else begin
    ShowTermUtil3 := 1;
  end;
  LastKey := 0;
end;
{ Initialise the work area. }
procedure TermUtilAssignFile4(Arg: TStr8);
begin
  fillchar(InfoFlag13View, 2000, 0);
  if (TDataFields(Arg).v)<>0 then begin
    assign(InfoArea8, PhonArea2+Arg+'.KBD');
    reset(InfoArea8, 2000);
    if ioresult=0 then begin
      read(InfoArea8View, InfoFlag13);
      FidoNum3 := ioresult;
      close(InfoArea8);
      FidoNum3 := ioresult;
    end else begin
      ShowErrorMessage('Could not load '+Arg+'.KBD', 1);
      SetDialogs;
    end;
  end;
end;
{ Allocate the work area. }
procedure TermUtilAllocBuffer;
var
  Buf195: array[1..2] of byte;
  Val18: byte absolute Buf195;
  Num6: word absolute Buf195;
  Buf196: array[1..2] of byte;
  Val4: byte absolute Buf196;
  Num7: word absolute Buf196;
  Buf198: array[1..4] of byte;
  Total10: longint absolute Buf198;
  Addr: pointer absolute Buf198;
  Buf224: array[1..4] of byte;
  Total11: longint absolute Buf224;
begin
  if UtilFlag6=149 then begin
    StrUtilCopyData2(StarTotal, Val18, Val4);
    getmem(Addr, 354);
    Total11 := -1;
    for SetuNum4 := 1 to 9 do begin
      CallNum := 350;
      move(mem[Num6: ((SetuNum4 - 1) * (CallNum + 4)) + Num7], Addr^, CallNum + 4);
      if (SetuNum4=1) and ((mem[seg(Addr^): ofs(POctetAt1(Total10)^.v)])=84) and ((mem[seg(Addr^): ofs(POctetAt15(
Total10)^.v)])=75) and ((mem[seg(Addr^): ofs(POctetAt202(Total10)^.v)])=46) then begin
        UtilFlag6 := 133;
      end;
      if SetuNum4=8 then begin
        if ((PLongAt350(Total10)^.v) xor 255)<>Total11 then begin
          randomize;
          if UtilFlag26=1 then begin
            UtilFlag6 := 133;
          end;
        end else begin
          UtilFlag6 := 150;
          UtilFlag22 := 1;
        end;
      end;
      for CallNum := ofs(Addr^) to ofs(POctetAt349(Total10)^.v) do begin
        Total11 := UpdateCrc32(mem[seg(Addr^): CallNum], Total11);
      end;
    end;
    freemem(Addr, 354);                                                 { Return the work area to the heap. }
    if (pos(GetStrUtil13('C«ËŒT˜m∑Æ≤Ä5', 123), RegistrationLine(1, 0)))<>0 then begin
      UtilFlag6 := 133;
    end;
  end;
end;
{ Check the file operation. }
function TermUtilGet2(Arg: TStr79): byte;
var
  Buf222: array[1..256] of byte;
  Temp18: text absolute Buf222;
  Buf225: array[1..82] of byte;
  Temp20: TStr80 absolute Buf225;
begin
  TermUtilGet2 := 0;
  if HostFlag34<>0 then begin
    if TermUtilFindFile(Arg)<>0 then begin
      assign(Temp18, UtilFlag13View+Arg);
    end else begin
      assign(Temp18, Arg);
    end;
    reset(Temp18);
    if ioresult=0 then begin
      while ((byte(eof(Temp18)))=0) and (KeyReady=0) do begin
        readln(Temp18, Temp20);
        if (pos('TONE', UpperText(Temp20)))=1 then begin
          RunSoundQ3(word(LeadingNumber(WordAt(Temp20, 2))));
          WaitMillis(word((LeadingNumber(WordAt(Temp20, 3))) * 10));
          RunSoundQ6;
        end else begin
          if (pos('WAIT', UpperText(Temp20)))=1 then begin
            WaitTicks(LeadingNumber(WordAt(Temp20, 2)));
          end;
        end;
      end;
      close(Temp18);
      FidoNum3 := ioresult;
      ScanWinPick2;
      TermUtilGet2 := 1;
    end;
  end;
end;
{ Save the screen for the dialogue. }
procedure ShowTermUtilTransfer(Arg: byte);
var
  Val2: byte;
  Val3: byte absolute Val2;
  Buf196: array[1..3] of byte;
  Num7: word absolute Buf196;
  Val29: byte;
  Val30: byte absolute Val29;
begin
  if SetuFlag66<>0 then begin
    OpenWindow(1, 1, ScreenCols, ScreenRows, 15, 15, 0, 0, 15, '');
    ProcessWindows2(1, 1, ScreenCols, ScreenRows, 15, 219);
    WriteAt(CentreCol - 6, ScreenRows shr 1, ' S O U N D ');
    WaitTicks(25);
    CloseWindow;
  end;
  if EngFlag23<>0 then begin
    case Arg of
      0: begin
        for Val3 := 1 to 10 do begin
          ScanSoundQ((Val3 * 10) + 1000, 1);
        end;
        ScanSoundQ3;
      end;
      1: begin
        if TermUtilGet2('CONNECT.SND')=0 then begin
          for Val3 := 1 to 10 do begin
            ScanSoundQ((Val3 * 20) + 1200, 1);
          end;
        end;
        ScanSoundQ3;
      end;
      2: begin
        Val30 := 0;
        if SetuFlag49<>0 then begin
          ShowTermUtil('Transfer complete, press any key');
        end else begin
          ShowTermUtil('Transfer complete');
          Val30 := 1;
        end;
        StartClock(6);                                                  { Mark the start of the interval. }
        repeat
          if TermUtilGet2('TRANSFER.SND')=0 then begin
            Num7 := 20;
            while Num7>1 do begin
              RunSoundQ3(1200);
              WaitMillis(Num7 + 10);
              RunSoundQ6;
              RunSoundQ3(1400);
              WaitMillis(Num7 + 10);
              RunSoundQ6;
              RunSoundQ3(1000);
              WaitMillis(Num7 + 10);
              RunSoundQ6;
              Num7 := Num7 - 1;
            end;
          end;
        until (Val30<>0) or (KeyReady<>0) or (ElapsedSecs(6)>60);
        ScanWinPick2;
        RunSoundQ6;
        StartClock(6);
        CloseWindow;
      end;
      3: begin
        if TermUtilGet2('ABORT.SND')=0 then begin
          RunSoundQ3(800);
          WaitTicks(30);
          RunSoundQ3(600);
          WaitTicks(30);
          RunSoundQ6;
        end;
      end;
    end;
  end;
end;
{ Locate the text in the string. }
function TermUtilFindText(Arg: string): string;
var
  Val24: byte;
  Val25: byte absolute Val24;
begin
  while pos('^', Arg)<>0 do begin
    Val25 := pos('^', Arg);
    delete(Arg, Val25, 1);
    if (Val25<=(TOctetView5(Arg).v)) and ((TOctetView4(Arg).v[Val25])>64) then begin
      TOctetView4(Arg).v[Val25] := (TOctetView4(Arg).v[Val25]) - 64;
    end;
  end;
  TermUtilFindText := Arg;
end;
{ Return the terminal settings. }
function GetTermUtil2(Arg: string): string;
var
  Val24: byte;
  Val25: byte absolute Val24;
begin
  FidoArea5Value := 0;
  Val25 := 1;
  while Val25<(TOctetView5(Arg).v) do begin
    if (TOctetView4(Arg).v[Val25])<>94 then begin
      FidoArea5 := FidoArea5+chr(TOctetView4(Arg).v[Val25]);
    end else begin
      FidoArea5 := FidoArea5+chr((TOctetView4(Arg).v[Val25 + 1]) - 64);
      inc(Val25);
    end;
    inc(Val25);
  end;
  GetTermUtil2 := FidoArea5;
end;
{ Report term util. }
procedure ReportTermUtil(Arg: byte);
begin
  ProcessTermEmul2(EmulFlag18, EmulFlag17);
  IemsFlag4 := Slot20[Arg].v;
  case IemsFlag4 of
    1: begin
      SetTermEmul10(1);
      UtilFlag5 := 1;
    end;
    2: begin
      SetTermEmul10(1);
      UtilFlag5 := 0;
    end;
    3: begin
      SetTermEmul10(1);
      EmulFlag22 := 0;
    end;
    4: begin
      SetTermEmul10(0);
      UtilFlag5 := 1;
    end;
    5: begin
      SetTermEmul10(0);
      UtilFlag5 := 0;
    end;
    6: begin
      SetTermEmul10(0);
      EmulFlag22 := 0;
    end;
    7: begin
      SetTermEmul10(0);
      SetTermEmul9;
      UtilFlag5 := 1;
    end;
    8: begin
      SetTermEmul10(0);
      SetTermEmul9;
      UtilFlag5 := 0;
    end;
    9: begin
      DispatchTermEmul3(4);
    end;
    10: begin
      SetTermEmul10(0);
      SetTermEmul9;
      UtilFlag5 := 0;
    end;
    11: begin
      ShowErrorMessage('This emulation is not ready yet', 1);
    end;
    12: begin
      DispatchTermEmul3(0);
    end;
  end;
  SetTermEmul11(SetuFlag9);
  EmulFlag21 := Slot109[Arg].v;
  EmulFlag3 := Slot105[Arg].v;
  EngFlag33 := Slot106[Arg].v;
  KeysFlag25 := Slot107[Arg].v;
  UtilFlag25 := Slot108[Arg].v;
  EmulFlag20 := Slot110[Arg].v;
  KeysFlag24 := Slot21[Arg].v;
  KeysFlag2 := Slot111[Arg].v;
end;
{ Save the screen for the dialogue. }
procedure ShowTermUtil4;
begin
  if XferFlag8<>0 then begin
    OpenWindow(1, 1, ScreenCols, ScreenRows, 0, 0, 0, 0, 0, '');
  end;
end;
{ Close term util. }
procedure CloseTermUtil;
begin
  if XferFlag8<>0 then begin
    CloseWindow;
  end;
end;
{ Locate the text in the string. }
procedure ReportTermUtilCall(Arg: string);
begin
  StartupReadBlockFax;
  randomize;
  if (random(4)=2) and (UtilFlag22=2) and (StarFlag17=7) then begin
    StarFlag7 := 1;
  end;
  CallNum := 7;
  if (CallNum + 6)<ElapsedSecs(1) then begin
    StarNum4 := 0;
    UtilFlag26 := random(3) + 7;
  end;
  if pos('/HOST', Arg)<>0 then begin
    TOctetView5(Arg).v := 0;
    HostModeUpdate;
  end else begin
    if pos('/POINT', Arg)<>0 then begin
      WaitTicks(200);
      FlushInBuffer(EngTotal);
      TOctetView5(Arg).v := 0;
      RunFidoMail6(0, '', 0);
      LastKey := 65535;
    end else begin
      if pos('/BOSS', Arg)<>0 then begin
        CallNum := pos('/BOSS', Arg) + 5;
        SetuNum4 := 0;
        if ((TOctetView4(Arg).v[CallNum])=58) and ((TOctetView4(Arg).v[CallNum + 1]) in [48..56]) then begin
          SetuNum4 := LeadingNumber(chr(TOctetView4(Arg).v[CallNum + 1]));
          if (SetuNum4<0) or (SetuNum4>8) then begin
            SetuNum4 := 1;
          end;
        end;
        if SetuNum4=0 then begin
          CallNum := 0;
          for CallNum := 1 to 8 do begin
            if (Slot112[CallNum].v<>0) and (Slot96[CallNum].v<>0) then begin
              inc(CallNum);
            end;
          end;
          if (CallNum=0) or ((CallNum=1) and (UtilFlag21<>0)) then begin
            SetuNum4 := 1;
          end;
        end;
        TOctetView5(Arg).v := 0;
        WaitTicks(200);
        FlushInBuffer(EngTotal);
        RunFidoMail6(1, '', SetuNum4);
        LastKey := 65535;
      end else begin
        if pos('/CALL:', Arg)<>0 then begin
          RunFidoMail6(1, ReplaceChars(TrimRight(copy(Arg, pos('/CALL:', Arg) + 6, 255)), [32], 95), 0);
          TOctetView5(Arg).v := 0;
          LastKey := 65535;
        end else begin
          if pos('/DIAL:', Arg)<>0 then begin
            PhoneIOReadBlockPhonebook;
            if FidoFlag27<>0 then begin
              UpperPhoneBk(copy(Arg, pos('/DIAL:', Arg) + 6, 3));
              PhoneBkUpdate2(1);
            end;
          end else begin
            if (pos('/FAX', Arg)<>0) or (pos('/CONVERT', Arg)<>0) or (pos('/PRINT', Arg)<>0) then begin
              FaxRecvAllocBufferReceive(Arg);
              LastKey := 65535;
            end else begin
              if KeysFlag24=0 then begin
                ShowErrorMessage('Press Alt-Z for help', 0);
              end;
              if SetuFlag30<>0 then begin
                PhoneBkUpdate2(-1);
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Mark the start of the interval. }
procedure ShowTermUtilKey;
begin
  UtilFlag27 := 0;
  LastKey := 0;
  repeat
    while TermEngCopyData(HostFlag39)<>0 do begin
      PositionTermEng4(HostFlag39);
    end;
    while (UIAddr3View(EngTotal)=0) and (GetMouseDrv3=0) do begin
      StartClock(2);
      OpenWindow(1, ScreenRows, ScreenCols, ScreenRows, 0, 0, 0, 0, 0, '');
      RunWindows4;
      while (UIAddr3View(EngTotal)=0) and (KeyReady=0) and (SetuFlag15>=ElapsedSecs(2)) do begin
        UserFlag50 := TranFlag6;
        WriteAt(1, 1, PadRight('Pause: sending '''+InfoBuf4View+''' in '+NumberField(SetuFlag15 - ElapsedSecs(2), 3)+
' seconds, press any key to abort', ScreenCols));
        WaitTicks(100);
      end;
      CloseWindow;
      if (KeyReady=0) and (UIAddr3View(EngTotal)=0) then begin
        UpperTermEngDial(InfoBuf4View, 0);
      end;
    end;
  until KeyReady<>0;
  LastKey := ReadKeyCode;
  LastKey := 0;
  UtilFlag27 := 0;
  StartClock(6);                                                        { Mark the start of the interval. }
end;
{ Return the terminal settings. }
function GetTermUtil11(Arg: byte): TStr5;
begin
  case Arg of
    1: begin
      GetTermUtil11 := 'Yes';
    end;
    2: begin
      GetTermUtil11 := 'Ask';
    end;
    else begin
      GetTermUtil11 := 'No ';
    end;
  end;
end;
{ Locate the text in the string. }
function FormatTermUtilLine(Arg: word): TStr30;
var
  Buf226: array[1..26] of byte;
  Temp21: TStr25 absolute Buf226;
  Val31: byte;
  Val32: byte absolute Val31;
begin
  Temp21 := TrimRight(' '+InfoFlag32View);
  Val32 := pos('@LINE', UpperText(Temp21));
  if Val32<>0 then begin
    delete(Temp21, Val32, 5);
    if Arg<>0 then begin
      insert(LongStr(Arg), Temp21, Val32);
    end;
  end;
  FormatTermUtilLine := Temp21;
end;
{ Check the file operation. }
procedure TermUtilUpdate3;
begin
  if UtilFlag24<>0 then begin
    close(UtilStream);
    FidoNum3 := ioresult;
    UtilFlag8 := 1;
  end else begin
    UtilFlag8 := 0;
  end;
  if UtilFlag10<>0 then begin
    close(EngStream);
    FidoNum3 := ioresult;
    UtilFlag9 := 1;
  end else begin
    UtilFlag9 := 0;
  end;
end;
{ Term util update. }
procedure TermUtilUpdate4;
begin
  if UtilFlag8<>0 then begin
    UtilFlag24 := TermUtilCreateFile2(UtilStreamValue);
    if UtilFlag24=0 then begin
      ShowErrorMessage('Error reopening capture file', 1);
    end;
  end;
  if UtilFlag9<>0 then begin
    UtilFlag10 := TermUtilCreateFile2(EngStreamValue);
    if UtilFlag10=0 then begin
      ShowErrorMessage('Error reopening log file', 1);
    end;
  end;
end;
end.
