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
function TermUtilAssignFile(Arg: string): byte;
function TermUtilAssignFile2(Arg: string; Arg2: byte): byte;
function TermUtilCreateFile2(var Arg): byte;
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
function TermUtilCreateFileCapture(var Arg): byte;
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
function GetTermUtil9: TStr20;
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
  AllCharsView: ZSet absolute AllChars;
  UtilityCharsView: ZSet absolute UtilityChars;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  Slot29: longint absolute RandSeed;
  Slot27: byte absolute FileMode;
  ReleaseInfoBuffer: array[0..1] of byte absolute ReleaseInfo;
  UtilBuf2Buffer: array[0..1] of byte absolute UtilBuf2;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  UtilArea7Value: byte absolute UtilArea7;
  UtilArea8Value: byte absolute UtilArea8;
  InfoFlag13View: TStr20 absolute InfoFlag13;
  InfoArea8View: FByte absolute InfoArea8;
  UtilFlag5Count: longint absolute UtilFlag5;
  UtilBuf3Count: longint absolute UtilBuf3;
  Slot113: array[0..1] of record v: byte; f: array[1..16] of byte end absolute UserFlag7;
  UserFlag7Buffer: array[0..1] of TStr16 absolute UserFlag7;
  Slot31: array[0..1] of record v: word; f: array[1..2] of byte end absolute UIFlag33;
  Slot32: array[0..1] of record v: byte; f: array[1..3] of byte end absolute InfoFlag24;
  InfoBuf5View: TStr20 absolute InfoBuf5;
  ExtPBufBuffer: array[0..1] of TStr46 absolute ExtPBuf;
  UtilFlag6View: TStr46 absolute UtilFlag6;
  InfoFlag45View: TStr20 absolute InfoFlag45;
  Slot19: array[0..1] of record v: byte; f: array[1..28] of byte end absolute ConfFlag32;
  Slot114: array[0..1] of record v: byte; f: array[1..28] of byte end absolute UtilFlag9;
  Slot115: array[0..1] of record v: byte; f: array[1..28] of byte end absolute UtilFlag10;
  Slot116: array[0..1] of record v: byte; f: array[1..28] of byte end absolute UtilFlag11;
  Slot117: array[0..1] of record v: byte; f: array[1..28] of byte end absolute UtilFlag12;
  Slot118: array[0..1] of record v: byte; f: array[1..28] of byte end absolute UtilFlag13;
  Slot119: array[0..1] of record v: byte; f: array[1..28] of byte end absolute ProtFlag32;
  Slot20: array[0..1] of record v: byte; f: array[1..28] of byte end absolute ProtFlag33;
  Slot120: array[0..1] of record v: byte; f: array[1..28] of byte end absolute UserFlag9;
  InfoBuf11View: TStr40 absolute InfoBuf11;
  Slot45: array[0..1] of record v: word; f: array[1..188] of byte end absolute ImpoFlag5;
  Slot46: array[0..1] of record v: word; f: array[1..188] of byte end absolute KeysFlag18;
  FidoBuf3View: TStr30 absolute FidoBuf3;
  Slot121: array[0..1] of record v: byte; f: array[1..55] of byte end absolute UserBuf13;
  Slot96: array[0..1] of record v: byte; f: array[1..55] of byte end absolute UserFlag33;
  NodeAreaBuffer: array[0..1] of TStr45 absolute NodeArea;
  UserBuf15Buffer: array[0..1] of TStr25 absolute UserBuf15;
  StarArea2View: FByte absolute StarArea2;
  UIStreamValue: byte absolute UIStream;
  EmsiFlag5Word: word absolute EmsiFlag5;
  FileNum20Index: integer absolute FileNum20;
  ImpoFlag7Buffer: array[0..1] of byte absolute ImpoFlag7;
  ImpoFlag7Text: string absolute ImpoFlag7;
  UIFlag45Text: string absolute UIFlag45;
  FileFlag36View: TStr79 absolute FileFlag36;
  FidoArea5Value: byte absolute FidoArea5;
  NodeFlag11View: TStr79 absolute NodeFlag11;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  ProgFlagView: TStr80 absolute ProgFlag;
  FidoFlag28Word: word absolute FidoFlag28;
  UIAddr3View: TCallBack3 absolute UIAddr3;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Include one character in the running CRC. }
function UpdateCrc32(CurByte: byte; CurCrc: longint): longint; inline($5B/$5A/$59/$52/$53/$31/$CB/$30/$FF/$D1/$E3/$D1/$E3/
$03/$1E/>RegINum/$8B/$07/$8B/$4F/$02/$5B/$5A/$51/$B9/$08/$00/$D1/$EA/$D1/$DB/$E2/$FA/$81/$E2/$FF/$00/$59/$31/$D8/$89/
$CB/$31/$DA);
{ Report term util password. }
function ReportTermUtilPassword(Arg: byte): byte;
var
  Buf190: array[1..17] of byte;
  Temp: TStr16 absolute Buf190;
begin
  ReportTermUtilPassword := 1;
  if (Slot113[Arg].v=0) or (StarFlag16<>7) then begin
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
  if (StarFlag16=7) and (UtilFlag15=2) then begin
    randomize;
    FileNum19 := random(2);
    if FileNum19=0 then begin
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
  if (UtilFlag=0) and (Val3=1) and ((UtilNum3 - UtilNum)>1) and (UtilFlag15<>2) and (ElapsedSecs(5)>10) then begin
    UtilFlag := 1;
    EmsiFlag5Word := 1000;
    if (RegITotal2>0) and ((EmsiFlag5Word + 2906)>RegITotal2) then begin
      UtilFlag15 := 2;
    end;
  end;
end;
{ Format term util. }
procedure FormatTermUtil4;
begin
  if StarFlag16=7 then begin
    ImpoFlag7Text := StrUtilCopyText7(TrimRight(RegistrationLine(1, 1)));
  end else begin
    if SetuFlag3 in [1..2] then begin
      ImpoFlag7Text := GetTermUtil9+'_'+StrUtilCopyText7(ReplaceChars(GetStrUtil13(FidoBuf3View, 666), [32], 95));
    end else begin
      if (UtilNum + 21)<UtilNum3 then begin
        ImpoFlag7Text := 'Expired_'+LongStr(UtilNum3 - UtilNum)+'_days_'+StrUtilCopyText7(ReplaceChars(GetStrUtil13(
  FidoBuf3View, 666),
[32], 95));
      end else begin
        ImpoFlag7Text := LongStr((UtilNum + 21) - UtilNum3)+'_days_left_'+StrUtilCopyText7(ReplaceChars(GetStrUtil13(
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
  if StarFlag16=7 then begin
    GetTermUtil9 := GetStrUtil14('Øç'#15'æå'#22#23'ª™'#255' ì', 9710, -1161939719);
  end else begin
    case SetuFlag3 of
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
      ImpoFlag7Text := GetStrUtil14('xÅÕº}â'#16'Ûsó√PX;~õ'#3'7â•'#1' ', 15462, -1161946097);
    end;
    1: begin
      ImpoFlag7Text := GetStrUtil14('ïÇá≈ıK‡W_ñ>ÔÈØz', 67962, -1161950311);
    end;
    2: begin
      ImpoFlag7Text := GetStrUtil14('L'#3'„bH”!Üﬁ !'#29'1«¿Ã•ÜR', 38521, -1161947043);
    end;
    3: begin
      ImpoFlag7Text := GetStrUtil14('QÊmxˆÅ⁄áî@'#2'ø7ckﬁ¶ò', 39382, -1161947593);
    end;
    4: begin
      ImpoFlag7Text := GetStrUtil14('ùr,/pm-ˆ'#4'C‡Înä‹≤*°R', 55155, -1161949713);
    end;
  end;
  if Arg<>0 then begin
    if StarFlag16=7 then begin
      FormatTermUtil5 := '{'+StrUtilCopyText7(ImpoFlag7Text)+','+StrUtilCopyText7(UtilArea)+',+'+StrUtilCopyText7(
  ReplaceChars(TrimRight(
RegistrationLine(1, 1)), [32], 95))+'}{}';
    end else begin
      if SetuFlag3 in [1..2] then begin
        FormatTermUtil5 := '{'+StrUtilCopyText7(ImpoFlag7Text)+','+StrUtilCopyText7(UtilArea)+','+GetTermUtil9+'_'+
  StrUtilCopyText7(ReplaceChars(
GetStrUtil13(FidoBuf3View, 666), [32], 95))+'}{}';
      end else begin
        if (UtilNum + 21)<UtilNum3 then begin
          FormatTermUtil5 := '{'+StrUtilCopyText7(ImpoFlag7Text)+','+StrUtilCopyText7(UtilArea)+',Expired_'+LongStr(
  UtilNum3 - UtilNum)+
'_days_'+StrUtilCopyText7(ReplaceChars(GetStrUtil13(FidoBuf3View, 666), [32], 95))+'}{}';
        end else begin
          FormatTermUtil5 := '{'+StrUtilCopyText7(ImpoFlag7Text)+','+StrUtilCopyText7(UtilArea)+','+LongStr((UtilNum +
  21) - UtilNum3)+
'_days_left_'+StrUtilCopyText7(ReplaceChars(GetStrUtil13(FidoBuf3View, 666), [32], 95))+'}{}';
        end;
      end;
    end;
  end else begin
    if StarFlag16=7 then begin
      FormatTermUtil5 := ImpoFlag7Text+','+UtilArea+','+TrimRight(RegistrationLine(1, 1))+','+InfoBuf11View+',Registered';
    end else begin
      if SetuFlag3 in [1..2] then begin
        FormatTermUtil5 := ImpoFlag7Text+','+UtilArea+','+GetTermUtil9+','+GetStrUtil13(FidoBuf3View, 666);
      end else begin
        if (UtilNum + 21)<UtilNum3 then begin
          FormatTermUtil5 := ImpoFlag7Text+','+UtilArea+','+InfoArea170+','+InfoBuf11View+',Expired_'+LongStr(UtilNum3 -
  UtilNum)+
'_days_'+GetStrUtil13(FidoBuf3View, 666);
        end else begin
          FormatTermUtil5 := ImpoFlag7Text+','+UtilArea+','+InfoArea170+','+InfoBuf11View+','+LongStr((UtilNum + 21) -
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
  gettime(FileNum19, SetuNum5, PhonNum3, EmsiFlag5Word);
  getdate(FileNum19, SetuNum5, PhonNum3, EmsiFlag5Word);
  inc(FileNum19);
  if FileNum19=1001 then begin
    FidoFlag23 := TermEngCopyData(ImpoFlag6);
  end;
  TermUtilReadDate2;
end;
{ Save the screen for the dialogue. }
procedure TermUtilAssignFile5(var Arg);
begin
  OpenWindow(CentreCol - 38, (ScreenRows shr 1) - 5, CentreCol + 39, (ScreenRows shr 1) + 5, SetuFlag31, SetuFlag33, 3, 0,
  SetuFlag32, GetStrUtil13(
'`…å∑'#13#10'Ÿ'#28'µû¬‘∂ŒÊ<', 23456));
  RunWindows4;
  UserFlag51 := SetuFlag33;
  WriteAt(2, 2, GetStrUtil13(
'ÈY'#255'õ„Ñ#r«t‘ç©mÃ=ÛËÕ—∏f'#25#19'eMh?%ü3xX'#11'*)Gc∞^'#14'©'#27'¿Tú–'#15'–I°'#0'ã∂»˘]§', 3476));
  WriteAt(2, 4, GetStrUtil13('èiùIˆˆ'#3#17#27'q'#17#5'Ï€ﬁq©¬H9öx†çdhJO)@'#20'Ç"xmé˝c®J˘˘'#12'+¿52LpôMJ'#27#22'≥',
343425));
  WriteAt(2, 5, GetStrUtil13('Mê4ZØ&'#13'à'#16'ø˝âQ—'#9'¨#ùU∏≈ó˙Ê∏èÈ˘˙ü'#19'ù^¶≠‡PÖ›', 4545));
  WriteAt(2, 6, GetStrUtil13(
'{Œs®∆•}>9wÇ≠Oi^äR0Á+'#30#23'‡˛“b1<∫TÀö¬qI'#28'»'#8'yH''"'#30#2'5'#12'6 '#20'Á'#19'VùÂZãKÃ]…', 1111222));
  WaitTicks(100);
  FileFlag33 := 0;
  Slot27 := 194;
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
  PhonFlag40 := 6;
  FidoFlag23 := 0;
  repeat
    if (CallTotal3 mod 4500)=0 then begin
      WriteAt(2, 8, PadRight(GetStrUtil13('ùtL‘BL‚≠⁄É[πˆØ⁄˛k4,√ø', 4325), 40));
    end else begin
      if (CallTotal3 mod 3200)=0 then begin
        WriteAt(2, 8, PadRight(GetStrUtil13('G&ÜÓj'#0'lÇ'#12'('#22'ÜË’{Û¨“'#13'≈', 234455), 40));
      end else begin
        if (CallTotal3 mod 2400)=0 then begin
          WriteAt(2, 8, PadRight(GetStrUtil13('::¯3èQÌ»‹©'#25'K∆æ'#0'‘÷e>UR', 345), 40));
        end else begin
          if (CallTotal3 mod 1000)=0 then begin
            WriteAt(2, 8, PadRight(GetStrUtil13('ÆŒ'#255'‡b(!ÊØ©', 9584732), 40));
          end;
        end;
      end;
    end;
    {$I+}seek(file(Arg), CallTotal3); {$I-}
    {$I+}read(FByte(Arg), ImpoFlag6); {$I-}
    dec(CallTotal3, 1);
    if PhonFlag40 in [6] then begin
      if ReleaseInfoBuffer[PhonFlag40]=ImpoFlag6 then begin
        dec(PhonFlag40);
      end;
    end else begin
      if ReleaseInfoBuffer[PhonFlag40]=ImpoFlag6 then begin
        dec(PhonFlag40);
      end else begin
        PhonFlag40 := 6;
      end;
    end;
  until (PhonFlag40=0) or (CallTotal3=0) or (FidoFlag23<>0);
  CloseWindow;
end;
{ Save the screen for the dialogue. }
procedure TermUtilAssignFile6(var Arg);
begin
  OpenWindow(CentreCol - 20, (ScreenRows shr 1) - 1, CentreCol + 20, (ScreenRows shr 1) + 1, SetuFlag31, SetuFlag33, 3, 1,
  SetuFlag32,
' Please wait ');
  RunWindows4;
  UserFlag51 := SetuFlag33;
  WaitTicks(100);
  FileFlag33 := 0;
  Slot27 := 194;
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
  PhonFlag40 := 6;
  FidoFlag23 := 0;
  repeat
    if (CallTotal3 mod 90)=0 then begin
      {$I+}write(output, chr(254)); {$I-}
    end;
    {$I+}seek(file(Arg), CallTotal3); {$I-}
    {$I+}read(FByte(Arg), ImpoFlag6); {$I-}
    dec(CallTotal3, 1);
    if PhonFlag40 in [6] then begin
      if UtilBuf2Buffer[PhonFlag40]=ImpoFlag6 then begin
        dec(PhonFlag40);
      end;
    end else begin
      if UtilBuf2Buffer[PhonFlag40]=ImpoFlag6 then begin
        dec(PhonFlag40);
      end else begin
        PhonFlag40 := 6;
      end;
    end;
  until (PhonFlag40=0) or (CallTotal3=0) or (FidoFlag23<>0);
  CloseWindow;
end;
{ Write a line of text. }
procedure TermUtilAssignFile7;
var
  Buf191: array[1..128] of byte;
  Val4: byte absolute Buf191;
  Temp2: file absolute Buf191;
begin
  KeysFlag7 := 1;
  assign(Temp2, UtilArea11+GetStrUtil13('Iõâ', 1928));
  setfattr(Val4, 32);
  rewrite(Temp2, 128);
  close(Temp2);
  DirectVideo := 0;
  ClearWindow;
  RunWindows3;
  {$I+}write(output, GetStrUtil14('&'#25'¶?·kµW'#8'Wèvî'#18'ÌÏ0}¸oñ"w™'#2'öŒ[ª7Á˘c ÓHìNÄ–', 75227, -1161930713)); {$I-}
  {$I+}readln(input); {$I-}
  {$I+}writeln(output, GetStrUtil14('G'#0#2'µ†x—//ñwÒÑr(JÉÈÅ–9(=o'#15'q~ßœ∂NS(à®l¡'#28'©°≥~=7hw".ô¢Â¬Tt'#10'áa„?', 8570,
-1161912701)); {$I-}
  halt(255);
end;
{ Locate the text in the string. }
function TermUtilFindText4(Arg: string; var Arg2): byte;
var
  Val5: byte;
  Val6: byte absolute Val5;
begin
  TermUtilFindText4 := 0;
  for Val6 := 1 to 5 do begin
    if pos(UserBuf15Buffer[Val6], Arg)=1 then begin
      TermUtilFindText4 := 1;
      byte(Arg2) := Val6;
      exit;
    end;
  end;
end;
{ Start the directory search. }
function TermUtilFindFile2(Arg: byte): string;
var
  Buf192: array[1..130] of byte;
  Temp3: TStr128 absolute Buf192;
  Buf193: array[1..14] of byte;
  Val7: byte absolute Buf193;
  Temp4: string absolute Buf193;
  Buf194: array[1..8] of byte;
  Total8: longint absolute Buf194;
  Buf195: array[1..22] of byte;
  Temp5: TByteArray43 absolute Buf195;
  Arg5: array[1..4] of byte;
begin
  Temp3 := TrimChars(NodeAreaBuffer[Arg], [32]);
  if (pos('?', Temp3)<>0) or (pos('*', Temp3)<>0) then begin
    findfirst(Temp3, 32, SearchRec(Temp5));
    TermUtilFindFile2 := GetStrCase(DirectoryPart(Temp3))+Temp4;
    CallTotal3 := 0;
    while DosStatus=0 do begin
      if Total8>CallTotal3 then begin
        val(copy(Temp4, Val7 - 2, 255), CallTotal4, FileNum20Index);
        if FileNum20=0 then begin
          TermUtilFindFile2 := GetStrCase(DirectoryPart(Temp3))+Temp4;
          CallTotal3 := Total8;
        end;
      end;
      findnext(SearchRec(Temp5));
    end;
  end else begin
    TermUtilFindFile2 := Temp3;
  end;
end;
{ Locate the text in the string. }
function FormatTermUtil2(var Arg: openstring; Arg2: word): byte;
var
  Buf196: array[1..51] of byte;
  Buf197: array[0..1] of byte absolute Buf196;
  Val8: byte absolute Buf196;
  Temp6: TStr50 absolute Buf196;
  Val9: byte;
  Val10: byte absolute Val9;
  Val11: byte;
  Val12: byte absolute Val11;
begin
  FormatTermUtil2 := 0;
  Temp6 := TrimRight(Arg);
  UtilArea6 := LongStr(Arg2);
  UtilArea7 := '0';
  UtilArea8 := '0';
  UtilArea9 := '0';
  UtilFlag4 := 0;
  UtilArea2 := UtilArea6;
  UtilArea3 := '0';
  UtilArea4 := '0';
  UtilArea5 := '0';
  FidoFlag23 := 1;
  for Val10 := 1 to Val8 do begin
    if not (Buf197[Val10] in [42, 46..58]) then begin
      FidoFlag23 := 0;
    end;
  end;
  if FidoFlag23<>0 then begin
    Val10 := pos(':', Temp6);
    if Val10>pos('/', Temp6) then begin
      FidoFlag23 := 0;
    end else begin
      if Val10<>0 then begin
        UtilArea6 := copy(Temp6, 1, Val10 - 1);
      end;
      delete(Temp6, 1, Val10);
      Val10 := pos('/', Temp6);
      if Val10<>0 then begin
        UtilArea7 := copy(Temp6, 1, Val10 - 1);
      end else begin
        UtilArea7 := LongStr(Slot45[UserFlag46].v);
      end;
      if UtilArea7Value=0 then begin
        UtilArea7 := '*';
      end;
      delete(Temp6, 1, Val10);
      Val12 := pos('.', Temp6);
      if Val12=0 then begin
        UtilArea8 := Temp6;
      end else begin
        if Val10=0 then begin
          UtilArea8 := LongStr(Slot46[UserFlag46].v);
        end else begin
          UtilArea8 := copy(Temp6, 1, Val12 - 1);
        end;
        UtilArea9 := copy(Temp6, Val12 + 1, 255);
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
  if FidoFlag23=0 then begin
    Arg := ReplaceChars(Arg, [32], 95);
  end;
end;
{ Format term util. }
function FormatTermUtil3(Arg: TByteArray8): string;
var
  Buf198: array[1..8] of byte;
  Val13: byte absolute Buf198;
  Temp7: TStr6 absolute Buf198;
begin
  if (TWordView6(Arg).v)=0 then begin
    Val13 := 0;
  end else begin
    Temp7 := '.'+LongStr(TWordView6(Arg).v);
  end;
  FormatTermUtil3 := LongStr(TWordView3(Arg).v)+':'+LongStr(TWordView4(Arg).v)+'/'+LongStr(TWordView5(Arg).v)+Temp7;
end;
{ Initialise the work area. }
procedure TermUtilClearBuffer2(Arg: TStr20; var Arg2);
var
  Val14: byte;
  Val15: byte absolute Val14;
begin
  if pos('@', Arg)<>0 then begin
    delete(Arg, pos('@', Arg), 255);
  end;
  if (TOctetView3(Arg).v)=0 then begin
    Arg := '0:0/0';
  end else begin
    Arg := TrimChars(Arg, AllCharsView-[46..58]);
  end;
  fillchar(Arg2, 8, 0);
  Val15 := pos(':', Arg);
  if Val15<>0 then begin
    word(Arg2) := LeadingNumber(copy(Arg, 1, Val15 - 1));
    delete(Arg, 1, Val15);
  end else begin
    word(Arg2) := FidoNum2;
  end;
  if word(Arg2)>4096 then begin
    word(Arg2) := 4096;
  end;
  Val15 := pos('/', Arg);
  if Val15<>0 then begin
    TWordAt22(Arg2).v := LeadingNumber(copy(Arg, 1, Val15 - 1));
    delete(Arg, 1, Val15);
  end else begin
    TWordAt22(Arg2).v := InfoNum8;
  end;
  Val15 := pos('.', Arg);
  if Val15=0 then begin
    TWordAt42(Arg2).v := LeadingNumber(Arg);
  end else begin
    TWordAt42(Arg2).v := LeadingNumber(copy(Arg, 1, Val15 - 1));
    delete(Arg, 1, Val15);
    TWordAt62(Arg2).v := LeadingNumber(Arg);
  end;
end;
{ Locate the text in the string. }
procedure FormatTermUtilHost(Arg: byte);
var
  Val2: byte;
  Val3: byte absolute Val2;
  Buf199: byte;
  Val16: byte absolute Buf199;
  Val17: byte;
  Val18: byte absolute Val17;
begin
  {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
  inc(CallTotal3, 1);
  if (ImpoFlag7=0) or (FidoFlag24=59) then begin
    ImpoFlag7 := 0;
  end else begin
    Val3 := 1;
    if Arg<>0 then begin
      for Val18 := 8 to 13 do begin
        if UpperText(StrUtilCopyText4(ImpoFlag7Text, Val18))='MO' then begin
          Val3 := 0;
        end;
      end;
    end;
    if Val3<>0 then begin
      UtilArea5 := '0';
      UIFlag45Text := UpperText(StrUtilCopyText4(ImpoFlag7Text, 1));
      if UIFlag45Text='ZONE' then begin
        UtilArea2 := StrUtilCopyText4(ImpoFlag7Text, 2);
        UtilArea3 := '1';
        UtilArea4 := '0';
        UtilArea5 := '0';
        UtilFlag4 := 0;
      end else begin
        if UIFlag45Text='HOST' then begin
          UtilArea5 := '0';
          Val18 := pos('UBOSS:', ImpoFlag7Text);
          if Val18<>0 then begin
            inc(Val18, 6);
            Val16 := Val18;
            while (Val16<=ImpoFlag7) and (ImpoFlag7Buffer[Val16]<>44) do begin
              inc(Val16);
            end;
            TermUtilClearBuffer2(copy(ImpoFlag7Text, Val18, Val16 - Val18), FidoFlag28);
            UtilArea3 := LongStr(FidoNum4);
            UtilArea4 := LongStr(FidoNum5);
            UtilFlag4 := 1;
          end else begin
            UtilArea3 := StrUtilCopyText4(ImpoFlag7Text, 2);
            UtilArea4 := '0';
            UtilFlag4 := 0;
          end;
        end else begin
          if UIFlag45Text='REGION' then begin
            UtilArea3 := StrUtilCopyText4(ImpoFlag7Text, 2);
            UtilArea4 := '0';
            UtilArea5 := '0';
            UtilFlag4 := 0;
          end else begin
            if UIFlag45Text='POINT' then begin
              UtilArea5 := StrUtilCopyText4(ImpoFlag7Text, 2);
              UtilFlag4 := 0;
            end else begin
              if UIFlag45Text='BOSS' then begin
                TermUtilClearBuffer2(StrUtilCopyText4(ImpoFlag7Text, 2), FidoFlag28);
                UtilArea2 := LongStr(FidoFlag28Word);
                UtilArea3 := LongStr(FidoNum4);
                UtilArea4 := LongStr(FidoNum5);
                UtilArea5 := LongStr(FidoNum6);
                UtilFlag4 := 1;
              end else begin
                if UtilFlag4<>0 then begin
                  UtilArea5 := StrUtilCopyText4(ImpoFlag7Text, 2);
                end else begin
                  UtilArea4 := StrUtilCopyText4(ImpoFlag7Text, 2);
                end;
              end;
            end;
          end;
        end;
      end;
    end else begin
      ImpoFlag7 := 0;
      UIFlag45 := 0;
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
  Buf200: array[1..2] of byte;
  Num6: word absolute Buf200;
  Buf201: array[1..2] of byte;
  Num7: word absolute Buf201;
  Buf202: array[1..2] of byte;
  Num8: word absolute Buf202;
  Buf203: array[1..2] of byte;
  Val19: byte absolute Buf203;
  Num9: word absolute Buf203;
begin
  GetTermUtil10 := 0;
  TermUtilClearBuffer2(Arg, Val19);
  if (((TWordView3(Arg2).v)=Num9) or (UserFlag35<>0)) and ((TWordView4(Arg2).v)=Num8) and ((TWordView5(Arg2).v)=Num7) and
  ((TWordView6(
Arg2).v)=Num6) then begin
    GetTermUtil10 := 1;
  end;
end;
{ Start the directory search. }
function TermUtilFindFile(Arg: string): byte;
begin
  TermUtilFindFile := 0;
  if (UtilFlag6=0) or ((UtilFlag7<>92) and (UtilFlag8<>58)) then begin
    findfirst(ProgFlagView+UtilFlag6View+Arg, 32, SearchRec(ConfBuf9View));
  end else begin
    findfirst(UtilFlag6View+Arg, 32, SearchRec(ConfBuf9View));
  end;
  if DosStatus=0 then begin
    TermUtilFindFile := 1;
  end;
end;
{ Check the file operation. }
function TermUtilAssignFile(Arg: string): byte;
begin
  TermUtilAssignFile := 0;
  if (UtilFlag6<>0) and (UtilFlag8<>58) and (UtilFlag7<>92) then begin
    assign(FidoStream, ProgFlagView+UtilFlag6View+Arg);
  end else begin
    assign(FidoStream, UtilFlag6View+Arg);
  end;
  {$I+}settextbuf(FidoStream, UIFlag40, 4096); {$I-}
  reset(FidoStream);
  FidoNum3 := ioresult;
  if FidoNum3<>0 then begin
    assign(FidoStream, ProgFlagView+Arg);
    {$I+}settextbuf(FidoStream, UIFlag40, 4096); {$I-}
    reset(FidoStream);
    FidoNum3 := ioresult;
  end;
  if FidoNum3=0 then begin
    TermUtilAssignFile := 1;
  end;
end;
{ Check the file operation. }
function TermUtilAssignFile2(Arg: string; Arg2: byte): byte;
var
  Buf204: array[1..68] of byte;
  Temp8: TStr67 absolute Buf204;
  Buf205: array[1..10] of byte;
  Temp9: string absolute Buf205;
  Temp10: TStr8 absolute Buf205;
  Buf206: array[1..6] of byte;
  Temp11: string absolute Buf206;
  Temp12: TStr4 absolute Buf206;
begin
  TermUtilAssignFile2 := 0;
  if Arg2<>0 then begin
    assign(FidoStream, Arg);
    append(FidoStream);
    FidoNum3 := ioresult;
    if FidoNum3<>0 then begin
      fsplit(Arg, Temp8, Temp10, Temp12);
      assign(FidoStream, UtilFlag6View+Temp9+Temp11);
      append(FidoStream);
      FidoNum3 := ioresult;
      if FidoNum3<>0 then begin
        assign(FidoStream, Arg);
        rewrite(FidoStream);
        FidoNum3 := ioresult;
      end;
    end;
  end else begin
    assign(FidoStream, Arg);
    rewrite(FidoStream);
    FidoNum3 := ioresult;
  end;
  {$I+}settextbuf(FidoStream, UIFlag40, 4096); {$I-}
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
  Buf207: array[1..80] of byte;
  Val20: byte absolute Buf207;
  Temp13: TStr79 absolute Buf207;
  Buf208: array[1..4] of byte;
  Total9: longint absolute Buf208;
begin
  if KeysPosn<>(-1) then begin
    if Arg2=0 then begin
      Total9 := ElapsedSecs(1);
    end else begin
      Total9 := Arg2;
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
      Val20 := 0;
      if (InfoFlag83<>0) and (UtilTotal>0) then begin
        ImpoFlag7Text := 'Costs: '+PadTermEng(Total9)+' = '+PadRight(CallArea, 6)+StrUtilDeleteText4(UtilTotal);
        if UserTotal4<>0 then begin
          Temp13 := 'Costs: '+PadTermEng(Total9)+' = '+PadRight(UserArea14, 6)+StrUtilDeleteText4((UtilTotal *
  UserTotal4) div
1000);
        end;
      end else begin
        if ElapsedSecs(1)>=3 then begin
          ImpoFlag7Text := 'Time used: '+PadTermEng(Total9);
        end else begin
          ImpoFlag7 := 0;
        end;
      end;
      if ImpoFlag7<>0 then begin
        if FidoFlag12<>0 then begin
          TimeTermUtil4(ImpoFlag7Text, 30, 1);
        end;
        RunTermEng3(ImpoFlag7Text);
        if Val20<>0 then begin
          RunTermEng3(Temp13);
        end;
      end;
    end;
    KeysPosn := -1;
  end;
  UtilTotal := 0;
  DialTotal3 := 0;
  DialTotal2 := 0;
end;
{ Save the screen for the dialogue. }
procedure ShowTermUtil(Arg: string);
var
  Val21: array[1..2] of byte;
  Num10: word absolute Val21;
  Buf209: array[1..2] of byte;
  Num11: word absolute Buf209;
  Buf210: array[1..2] of byte;
  Num12: word absolute Buf210;
begin
  Num10 := (TOctetView5(Arg).v) div 70;
  Num11 := TOctetView5(Arg).v;
  if Num11>70 then begin
    Num11 := 70;
  end;
  Num12 := (Num11 shr 1) + 2;
  OpenWindow((CentreCol - Num12) - 1, 9, (CentreCol + Num12) + (Num11 mod 2), Num10 + 13, InfoFlag14, InfoFlag15, 2, 0, 0,
  '');
  RunWindows4;
  for Num11 := 0 to Num10 do begin
    WriteAt(3, Num11 + 2, copy(Arg, (70 * Num11) + 1, 70));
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
  while ((InfoFlag40 * 10)>ElapsedTicks(8)) and (KeyReady=0) do begin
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
  Val22: byte;
  Val23: byte absolute Val22;
  Val21: byte;
  Val24: byte absolute Val21;
  Buf211: array[1..256] of byte;
  Temp14: string absolute Buf211;
begin
  Temp14 := UpperText(Arg);
  Val23 := pos('!B', Temp14);
  if Val23<>0 then begin
    delete(Arg, Val23, 2);
    insert(LongStr(ConfTotal5), Arg, Val23);
  end;
  Val23 := pos('!P', Temp14);
  if Val23<>0 then begin
    delete(Arg, Val23, 2);
    insert(LongStr(ConfFlag33), Arg, Val23);
  end;
  Val23 := pos('!C', Temp14);
  if Val23<>0 then begin
    delete(Arg, Val23, 2);
    insert(LongStr(ConfFlag33), Arg, Val23);
  end;
  Val23 := pos('!0', Temp14);
  if Val23<>0 then begin
    delete(Arg, Val23, 2);
    Val24 := XferFlag20;
    if Val24=0 then begin
      Val24 := 1;
    end;
    insert(StripBackslash(ExtPBufBuffer[Val24]), Arg, Val23);
  end;
  Val23 := pos('!I', Temp14);
  if Val23<>0 then begin
    delete(Arg, Val23, 2);
    insert(LongStr(Slot32[ConfFlag33].v), Arg, Val23);
  end;
  Val23 := pos('!A', Temp14);
  if Val23<>0 then begin
    delete(Arg, Val23, 2);
    insert(LongStr(Slot31[ConfFlag33].v), Arg, Val23);
  end;
  Val23 := pos('!F2', Temp14);
  if Val23<>0 then begin
    delete(Arg, Val23, 3);
    insert(FileFlag36View, Arg, Val23);
  end;
  Val23 := pos('!F', Temp14);
  if Val23<>0 then begin
    delete(Arg, Val23, 2);
    insert(FidoArea5, Arg, Val23);
  end;
  Val23 := pos('!D2', Temp14);
  if Val23<>0 then begin
    delete(Arg, Val23, 3);
    insert(NodeFlag11View, Arg, Val23);
  end;
  Val23 := pos('!D', Temp14);
  if Val23<>0 then begin
    delete(Arg, Val23, 2);
    insert(NodeArea2, Arg, Val23);
  end;
  FormatTermUtil6 := Arg;
end;
{ Return the terminal settings. }
function GetTermUtil4(Arg: TStr30): TStr30;
begin
  if DialFlag12<>0 then begin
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
  SetTermEmul11(SetuFlag30);
  UserFlag51 := SetuFlag30;
  if KeysFlag25<>0 then begin
    ProcessWindows2(1, 1, ScreenCols, ScreenRows - 1, SetuFlag30, 32);
  end else begin
    ProcessWindows2(1, 1, ScreenCols, ScreenRows, SetuFlag30, 32);
  end;
  MoveCursor(1, 1);
  RunTermEmul11(1, 1);
end;
{ Process the terminal settings. }
procedure ProcessTermUtil3;
begin
  Slot29 := UtilBuf3Count + 6789;
  for EmsiFlag5Word := 14 to 16776 do begin
    mem[dseg: ofs(UtilFlag5)+EmsiFlag5Word] := (mem[dseg: ofs(UtilFlag5)+EmsiFlag5Word]) xor RunStrUtil(256);
  end;
end;
{ Check the file operation. }
procedure TermUtilAssignFile3(Arg: byte);
var
  Buf207: array[1..80] of byte;
  Temp13: TStr79 absolute Buf207;
  Buf212: array[1..80] of byte;
  Temp15: TStr79 absolute Buf212;
  Buf213: array[1..2] of byte;
  Num13: word absolute Buf213;
begin
  if SetuFlag70<>0 then begin
    if SetuFlag89<>0 then begin
      if pos('.', UtilArea10)=0 then begin
        Temp13 := UtilArea10+'.2CB';
      end else begin
        Temp13 := copy(UtilArea10, 1, pos('.', UtilArea10))+'2CB';
      end;
      assign(ImpoArea5, Temp13);
      erase(ImpoArea5);
      FidoNum3 := ioresult;
      if pos('.', UtilArea10)=0 then begin
        Temp15 := UtilArea10+'.CBK';
      end else begin
        Temp15 := copy(UtilArea10, 1, pos('.', UtilArea10))+'CBK';
      end;
      assign(ImpoArea5, Temp15);
      rename(ImpoArea5, Temp13);
      FidoNum3 := ioresult;
    end;
    if pos('.', UtilArea10)=0 then begin
      Temp13 := UtilArea10+'.CBK';
    end else begin
      Temp13 := copy(UtilArea10, 1, pos('.', UtilArea10))+'CBK';
    end;
    assign(ImpoArea5, Temp13);
    erase(ImpoArea5);
    FidoNum3 := ioresult;
    assign(ImpoArea5, UtilArea10);
    rename(ImpoArea5, Temp13);
    FidoNum3 := ioresult;
  end;
  StarNum := UtilNum3;
  InfoArea10 := UtilArea;
  erase(StarArea2);
  FidoNum3 := ioresult;
  rewrite(StarArea2, 16777);
  if ioresult=0 then begin
    StarFlag17 := SetuFlag63;
    randomize;
    UtilBuf3Count := RunStrUtil(40000);
    if StarFlag17<>0 then begin
      ProcessTermUtil3;
    end;
    UtilFlag5Count := -1;
    for Num13 := 4 to 16776 do begin
      UtilFlag5Count := UpdateCrc32(mem[dseg: ofs(UtilFlag5)+Num13], UtilFlag5Count);
    end;
    {$I+}write(StarArea2View, UtilFlag5); {$I-}
    if StarFlag17<>0 then begin
      ProcessTermUtil3;
    end;
    close(StarArea2);
    FidoNum3 := ioresult;
  end;
  if Arg<>0 then begin
    if SetuFlag62<>0 then begin
      ShowErrorMessage('Saved. Autosave is enabled, so there is really no need', 1);
    end else begin
      ShowErrorMessage('Saved', 1);
    end;
  end;
  if SetuFlag66<>0 then begin
    CpuProbeCallDos2;
  end;
end;
{ Check the file operation. }
function TermUtilCreateFileCapture(var Arg): byte;
begin
  TermUtilCreateFileCapture := 0;
  reset(text(Arg));
  FidoNum3 := ioresult;
  if FidoNum3<>0 then begin
    rewrite(text(Arg));
    FidoNum3 := ioresult;
  end else begin
    FidoNum3 := 99;
    PhonFlag40 := ShowDialogs2('Capture file exists', 'Append', 'Overwrite', 'Cancel', 3, 1);
    if PhonFlag40<3 then begin
      if PhonFlag40=1 then begin
        append(text(Arg));
      end else begin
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
begin
  if EngFlag24=0 then begin
    if (Arg=0) or ((Arg<>0) and (ShowTermUtil3(UIArea2, ' Capture ', 2)<>0)) then begin
      assign(UIStream, ExpandEnv(SetuArea2+UIArea2)+'.CAP');
      {$I+}settextbuf(UIStream, UIFlag41, 2048); {$I-}
      FidoFlag23 := 0;
      if SetuFlag76<>0 then begin
        rewrite(UIStream);
        if ioresult=0 then begin
          FidoFlag23 := 1;
        end;
      end else begin
        if SetuFlag77<>0 then begin
          append(UIStream);
          if ioresult=0 then begin
            FidoFlag23 := 1;
          end else begin
            rewrite(UIStream);
            if ioresult=0 then begin
              FidoFlag23 := 1;
            end;
          end;
        end else begin
          FidoFlag23 := TermUtilCreateFileCapture(UIStreamValue);
        end;
      end;
      if FidoFlag23<>0 then begin
        {$I+}writeln(UIStream, CentreText('Capture file opened '+MenuFmtReadDate+' '+MenuFmtReadTime2, 40)); {$I-}
        {$I+}writeln(UIStream, RepeatChar(CallFlag2, 79)+#13#10); {$I-}
        EngFlag24 := 1;
      end;
    end;
  end else begin
    {$I+}writeln(UIStream, #13#10+RepeatChar(CallFlag2, 79)+#13#10); {$I-}
    close(UIStream);
    FidoNum3 := ioresult;
    EngFlag24 := 0;
    ShowErrorMessage('Capture file closed', 1);
  end;
end;
{ Save the screen for the dialogue. }
function ShowTermUtil2(var Arg; Arg2: TStr80; Arg3: byte; Arg4: ZSet): word;
begin
  if byte(Arg)>70 then begin
    delete(string(Arg), 71, 255);
  end;
  if (Arg3 mod 2)=0 then begin
    FileNum19 := 1;
  end else begin
    FileNum19 := 0;
  end;
  ShowTermUtil4;
  OpenWindow((CentreCol - 2) - (Arg3 shr 1), (ScreenRows shr 1) - 1, ((word(CentreCol) + 2) + word(Arg3 shr 1)) -
  FileNum19, (ScreenRows
shr 1) + 1, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' '+Arg2+' ');
  LastKey := RunWinPick4(2, 1, SetuFlag34, SetuFlag35, Arg3, TStr80(Arg), Arg4);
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
    OpenWindow(CentreCol - 30, (ScreenRows shr 1) - 1, CentreCol + 30, (ScreenRows shr 1) + 1, SetuFlag31, SetuFlag33, 3,
  1, SetuFlag32, Arg2);
  end else begin
    OpenWindow(CentreCol - 8, (ScreenRows shr 1) - 1, CentreCol + 7, (ScreenRows shr 1) + 1, SetuFlag31, SetuFlag33, 3, 1,
  SetuFlag32, Arg2);
  end;
  UserFlag := 1;
  if Arg3=0 then begin
    SetuNum5 := GetTermEng3(2, 1, 57, TStr80(Arg));
  end else begin
    if Arg3=1 then begin
      SetuNum5 := GetTermEng3(2, 1, 12, TStr80(Arg));
    end else begin
      if Arg3=2 then begin
        SetuNum5 := RunWinPick4(4, 1, SetuFlag34, SetuFlag35, 8, TStr80(Arg), AllCharsView-UtilityCharsView);
      end;
    end;
  end;
  UserFlag := 0;
  CloseWindow;
  CloseTermUtil;
  if (SetuNum5=27) or (byte(Arg)=0) then begin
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
  Buf199: array[1..2] of byte;
  Val16: byte absolute Buf199;
  Num14: word absolute Buf199;
  Buf214: array[1..2] of byte;
  Val25: byte absolute Buf214;
  Num15: word absolute Buf214;
  Buf215: array[1..4] of byte;
  Total10: longint absolute Buf215;
  Addr: pointer absolute Buf215;
  Buf216: array[1..4] of byte;
  Total11: longint absolute Buf216;
begin
  if UtilFlag3=149 then begin
    StrUtilCopyData2(RegITotal, Val16, Val25);
    getmem(Addr, 354);
    Total11 := -1;
    for SetuNum5 := 1 to 9 do begin
      FileNum19 := 350;
      move(mem[Num14: ((SetuNum5 - 1) * (FileNum19 + 4)) + Num15], Addr^, FileNum19 + 4);
      if (SetuNum5=1) and ((mem[seg(Addr^): ofs(POctetAt1(Total10)^.v)])=84) and ((mem[seg(Addr^): ofs(POctetAt15(
Total10)^.v)])=75) and ((mem[seg(Addr^): ofs(POctetAt202(Total10)^.v)])=46) then begin
        UtilFlag3 := 133;
      end;
      if SetuNum5=8 then begin
        if ((PLongAt350(Total10)^.v) xor 255)<>Total11 then begin
          randomize;
          if UtilFlag17=1 then begin
            UtilFlag3 := 133;
          end;
        end else begin
          UtilFlag3 := 150;
          UtilFlag15 := 1;
        end;
      end;
      for FileNum19 := ofs(Addr^) to ofs(POctetAt349(Total10)^.v) do begin
        Total11 := UpdateCrc32(mem[seg(Addr^): FileNum19], Total11);
      end;
    end;
    freemem(Addr, 354);                                                 { Return the work area to the heap. }
    if (pos(GetStrUtil13('C«ËŒT˜m∑Æ≤Ä5', 123), RegistrationLine(1, 0)))<>0 then begin
      UtilFlag3 := 133;
    end;
  end;
end;
{ Save the screen for the dialogue. }
procedure ShowTermUtilTransfer(Arg: byte);
var
  Val2: byte;
  Val3: byte absolute Val2;
  Buf214: array[1..3] of byte;
  Num15: word absolute Buf214;
begin
  if SetuFlag90<>0 then begin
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
      end;
      1: begin
        for Val3 := 1 to 10 do begin
          ScanSoundQ((Val3 * 20) + 1200, 1);
        end;
      end;
      2: begin
        FidoFlag23 := 0;
        if SetuFlag74<>0 then begin
          ShowTermUtil('Transfer complete, press any key');
        end else begin
          ShowTermUtil('Transfer complete');
          FidoFlag23 := 1;
        end;
        StartClock(6);                                                  { Mark the start of the interval. }
        repeat
          Num15 := 20;
          while Num15>1 do begin
            RunSoundQ3(1200);
            WaitMillis(Num15 + 10);
            RunSoundQ6;
            RunSoundQ3(1400);
            WaitMillis(Num15 + 10);
            RunSoundQ6;
            RunSoundQ3(1000);
            WaitMillis(Num15 + 10);
            RunSoundQ6;
            Num15 := Num15 - 1;
          end;
        until (FidoFlag23<>0) or (KeyReady<>0) or (ElapsedSecs(6)>60);
        ScanWinPick2;
        RunSoundQ6;
        StartClock(6);
        CloseWindow;
      end;
      3: begin
        RunSoundQ3(800);
        WaitTicks(30);
        RunSoundQ3(600);
        WaitTicks(30);
        RunSoundQ6;
      end;
    end;
  end;
end;
{ Locate the text in the string. }
function TermUtilFindText(Arg: string): string;
var
  Val22: byte;
  Val23: byte absolute Val22;
begin
  while pos('^', Arg)<>0 do begin
    Val23 := pos('^', Arg);
    delete(Arg, Val23, 1);
    if (Val23<=(TOctetView5(Arg).v)) and ((TOctetView4(Arg).v[Val23])>64) then begin
      TOctetView4(Arg).v[Val23] := (TOctetView4(Arg).v[Val23]) - 64;
    end;
  end;
  TermUtilFindText := Arg;
end;
{ Return the terminal settings. }
function GetTermUtil2(Arg: string): string;
var
  Val22: byte;
  Val23: byte absolute Val22;
begin
  FidoArea5Value := 0;
  Val23 := 1;
  while Val23<(TOctetView5(Arg).v) do begin
    if (TOctetView4(Arg).v[Val23])<>94 then begin
      FidoArea5 := FidoArea5+chr(TOctetView4(Arg).v[Val23]);
    end else begin
      FidoArea5 := FidoArea5+chr((TOctetView4(Arg).v[Val23 + 1]) - 64);
      inc(Val23);
    end;
    inc(Val23);
  end;
  GetTermUtil2 := FidoArea5;
end;
{ Report term util. }
procedure ReportTermUtil(Arg: byte);
begin
  ProcessTermEmul2(EmulFlag16, EmulFlag15);
  IemsFlag4 := Slot19[Arg].v;
  case IemsFlag4 of
    1: begin
      SetTermEmul10(1);
      UtilFlag2 := 1;
    end;
    2: begin
      SetTermEmul10(1);
      UtilFlag2 := 0;
    end;
    3: begin
      SetTermEmul10(1);
      EmulFlag20 := 0;
    end;
    4: begin
      SetTermEmul10(0);
      UtilFlag2 := 1;
    end;
    5: begin
      SetTermEmul10(0);
      UtilFlag2 := 0;
    end;
    6: begin
      SetTermEmul10(0);
      EmulFlag20 := 0;
    end;
    7: begin
      SetTermEmul10(0);
      SetTermEmul9;
      UtilFlag2 := 1;
    end;
    8: begin
      SetTermEmul10(0);
      SetTermEmul9;
      UtilFlag2 := 0;
    end;
    9: begin
      DispatchTermEmul3(4);
    end;
    10: begin
      SetTermEmul10(0);
      SetTermEmul9;
      UtilFlag2 := 0;
    end;
    11: begin
      ShowErrorMessage('This emulation is not ready yet', 1);
    end;
    12: begin
      DispatchTermEmul3(0);
    end;
  end;
  SetTermEmul11(SetuFlag30);
  EmulFlag19 := Slot118[Arg].v;
  EmulFlag3 := Slot114[Arg].v;
  EngFlag34 := Slot115[Arg].v;
  KeysFlag26 := Slot116[Arg].v;
  UtilFlag16 := Slot117[Arg].v;
  EmulFlag18 := Slot119[Arg].v;
  KeysFlag25 := Slot20[Arg].v;
  KeysFlag2 := Slot120[Arg].v;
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
  if (random(4)=2) and (UtilFlag15=2) and (StarFlag16=7) then begin
    StarFlag6 := 1;
  end;
  FileNum19 := 7;
  if (FileNum19 + 6)<ElapsedSecs(1) then begin
    StarNum3 := 0;
    UtilFlag17 := random(3) + 7;
  end;
  if pos('/HOST', Arg)<>0 then begin
    TOctetView5(Arg).v := 0;
    RunHostMode;
  end else begin
    if pos('/POINT', Arg)<>0 then begin
      WaitTicks(200);
      FlushInBuffer(EngTotal);
      TOctetView5(Arg).v := 0;
      RunFidoMail6(0, '', 0);
      LastKey := 65535;
    end else begin
      if pos('/BOSS', Arg)<>0 then begin
        FileNum19 := pos('/BOSS', Arg) + 5;
        SetuNum5 := 0;
        if ((TOctetView4(Arg).v[FileNum19])=58) and ((TOctetView4(Arg).v[FileNum19 + 1]) in [48..56]) then begin
          SetuNum5 := LeadingNumber(chr(TOctetView4(Arg).v[FileNum19 + 1]));
          if (SetuNum5<0) or (SetuNum5>8) then begin
            SetuNum5 := 1;
          end;
        end;
        if SetuNum5=0 then begin
          FileNum19 := 0;
          for FileNum19 := 1 to 8 do begin
            if (Slot121[FileNum19].v<>0) and (Slot96[FileNum19].v<>0) then begin
              inc(FileNum19);
            end;
          end;
          if (FileNum19=0) or ((FileNum19=1) and (UtilFlag14<>0)) then begin
            SetuNum5 := 1;
          end;
        end;
        TOctetView5(Arg).v := 0;
        WaitTicks(200);
        FlushInBuffer(EngTotal);
        RunFidoMail6(1, '', SetuNum5);
        LastKey := 65535;
      end else begin
        if pos('/CALL:', Arg)<>0 then begin
          RunFidoMail6(1, ReplaceChars(TrimRight(copy(Arg, pos('/CALL:', Arg) + 6, 255)), [32], 95), 0);
          TOctetView5(Arg).v := 0;
          LastKey := 65535;
        end else begin
          if pos('/DIAL:', Arg)<>0 then begin
            PhoneIOReadBlockPhonebook;
            if FidoFlag26<>0 then begin
              UpperPhoneBk(copy(Arg, pos('/DIAL:', Arg) + 6, 3));
              ReportPhoneBkMemory(1);
            end;
          end else begin
            if (pos('/FAX', Arg)<>0) or (pos('/CONVERT', Arg)<>0) or (pos('/PRINT', Arg)<>0) then begin
              FaxRecvAllocBufferReceive(Arg);
              LastKey := 65535;
            end else begin
              if KeysFlag25=0 then begin
                ShowErrorMessage('Press Alt-Z for help', 0);
              end;
              if SetuFlag55<>0 then begin
                ReportPhoneBkMemory(-1);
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
  KeysFlag29 := 0;
  LastKey := 0;
  repeat
    while TermEngCopyData(HostFlag6)<>0 do begin
      PositionTermEng4(HostFlag6);
    end;
    while (UIAddr3View(EngTotal)=0) and (GetMouseDrv3=0) do begin
      StartClock(2);
      OpenWindow(1, ScreenRows, ScreenCols, ScreenRows, 0, 0, 0, 0, 0, '');
      RunWindows4;
      while (UIAddr3View(EngTotal)=0) and (KeyReady=0) and (SetuFlag40>=ElapsedSecs(2)) do begin
        UserFlag51 := InfoFlag16;
        WriteAt(1, 1, PadRight('Pause: sending '''+InfoBuf5View+''' in '+NumberField(SetuFlag40 - ElapsedSecs(2), 3)+
' seconds, press any key to abort', ScreenCols));
        WaitTicks(100);
      end;
      CloseWindow;
      if (KeyReady=0) and (UIAddr3View(EngTotal)=0) then begin
        UpperTermEngDial(InfoBuf5View, 0);
      end;
    end;
  until KeyReady<>0;
  LastKey := ReadKeyCode;
  LastKey := 0;
  KeysFlag29 := 0;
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
  Buf217: array[1..26] of byte;
  Temp16: TStr25 absolute Buf217;
  Val26: byte;
  Val27: byte absolute Val26;
begin
  Temp16 := TrimRight(' '+InfoFlag45View);
  Val27 := pos('@LINE', UpperText(Temp16));
  if Val27<>0 then begin
    delete(Temp16, Val27, 5);
    if Arg<>0 then begin
      insert(LongStr(Arg), Temp16, Val27);
    end;
  end;
  FormatTermUtilLine := Temp16;
end;
end.
