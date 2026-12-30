{ Login macros, password sending. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit LoginMac;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function ReportLoginMacPassword(Arg: byte): boolean;
function FormatLoginMac2(Arg: byte): string;
procedure FormatLoginMac;
procedure SetLoginMac;
function GetLoginMac: string;
procedure SetLoginMac2;
procedure LoginMacReadDate;
procedure LoginMacAssignFile(var Arg);
procedure LoginMacAssignFile2;
implementation
uses ApCom, Dialogs, TermUtil, RegInfo, Windows, MenuFmt, StrUtil, OpCrt;
type
  TBlock17=record case byte of 0: (f: byte); 1: (x: array[1..17] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  PString=^string;
  PDataView=^TDataView;
var
  UserFlag2Buffer: array[0..3853] of TBlock17 absolute UserFlag2;
  ReleaseInfoBuffer: array[0..65519] of byte absolute ReleaseInfo;
  KeysFlagValue: byte absolute KeysFlag;
  LogiNumValue: byte absolute LogiNum;
  StarNum3Value: byte absolute StarNum3;
  Val: byte absolute FileMode;
  CentreColValue: byte absolute CentreCol;
  ScreenRowsValue: byte absolute ScreenRows;
  DialFlag15Value: byte absolute DialFlag15;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  InfoFlag142Value: byte absolute InfoFlag142;
  ConfFlag48Value: byte absolute ConfFlag48;
  DialFlag34Value: byte absolute DialFlag34;
  InfoFlag169Value: byte absolute InfoFlag169;
  IrqPFlag2Value: byte absolute IrqPFlag2;
  InfoFlag171Value: byte absolute InfoFlag171;
  MainFlag18Value: byte absolute MainFlag18;
  LogiNum2Index: integer absolute LogiNum2;
  ConfNum7Index: integer absolute ConfNum7;
  EmsiFlagIndex: integer absolute EmsiFlag;
  RegILongCount: longint absolute RegILong;
  HostNum2Count: longint absolute HostNum2;
  PhonLong17Count: longint absolute PhonLong17;
  InfoFlag169Flag: boolean absolute InfoFlag169;
  BlankFieldText: string absolute BlankField;
  InfoBuf184Text: string absolute InfoBuf184;
  FidoNum6Text: string absolute FidoNum6;
  InfoBuf185Text: string absolute InfoBuf185;
  ProgBufText: string absolute ProgBuf;
  FileFlag15Text: string absolute FileFlag15;
  InfoNum5Word: word absolute InfoNum5;
  ConfNum7Word: word absolute ConfNum7;
  ConfNum8Word: word absolute ConfNum8;
  UILong4Word: word absolute UILong4;
  EmsiFlagWord: word absolute EmsiFlag;
  StarNum7Word: word absolute StarNum7;
{$F+}
{ Report login mac password. }
function ReportLoginMacPassword(Arg: byte): boolean;
var Temp: TStr16;
  Temp2: string absolute Temp;
begin
  ReportLoginMacPassword := true;
  if ((UserFlag2Buffer[Arg].f=0) or (DialFlag15Value<>7)) then exit;
  Temp := ShowDialogsPassword(' Access password ');
  if (Temp2<>GetStrUtil13(PString(@UserFlag2Buffer[Arg].f)^, 542323)) then
  begin
    ShowErrorMessage('Contact your Administrator/Supervisor', 1);
    ReportLoginMacPassword := false;
  end;
end;
{ Get login mac. }
function GetLoginMac: string;
begin
  if ((DialFlag15Value=7) and (InfoFlag142Value=2)) then
  begin
    randomize;
    ConfNum7Word := random(3);
    if (ConfNum7Index=0) then
      GetLoginMac[0] := chr(0)
    else
    begin
      if (ConfNum7Index=1) then
        GetLoginMac := #255
      else
        GetLoginMac := '.';
    end;
  end
  else
    GetLoginMac[0] := chr(0);
end;
{ Set login mac. }
procedure SetLoginMac;
var Val2: byte;
begin
  randomize;
  Val2 := random(3);
  if ((LogiNumValue=0) and ((Val2=1) and (((StarNum7Word - InfoNum5Word)>1) and ((InfoFlag142Value<>2) and (ElapsedSecs(
  5)>10))))) then
  begin
    LogiNumValue := 1;
    EmsiFlagIndex := 1000;
    if ((RegILongCount>0) and ((EmsiFlagWord + 2906)>RegILongCount)) then
      InfoFlag142Value := 2;
  end;
end;
{ Format login mac. }
procedure FormatLoginMac;
begin
  if (DialFlag15Value=7) then
    FileFlag15Text := StrUtilCopyText7(TrimRight(RegistrationLine(1, 1)))
  else
  begin
    if ((InfoNum5Word + 21)<StarNum7Word) then
      FileFlag15Text := 'Expired_'+LongStr((StarNum7Word - InfoNum5Word))+'_days_'+StrUtilCopyText7(ReplaceChars(
  GetStrUtil13(FidoNum6Text, 666), [32], 95))
    else
      FileFlag15Text := LongStr(((InfoNum5Word + 21) - StarNum7Word))+'_days_left_'+StrUtilCopyText7(ReplaceChars(
  GetStrUtil13(FidoNum6Text, 666), [32], 95))+
  '}{}';
  end;
  if (StarNum3Value<>0) then
    LoginMacReadDate;
end;
{ Format login mac. }
function FormatLoginMac2(Arg: byte): string;
var Val2: byte;
begin
  randomize;
  Val2 := random(5);
  case Val2 of
    0:
      FileFlag15Text := GetStrUtil14('xÅÕº}â'#16'Ûsó√PX;~õ'#3'7â•'#1' ', 15462, (-1161946097));
    1:
      FileFlag15Text := GetStrUtil14('ïÇá≈ıK‡W_ñ>ÔÈØz', 67962, (-1161950311));
    2:
      FileFlag15Text := GetStrUtil14('VÊ´ﬂQ)æ'#3'Å'#12'©≠Si\Lp‡°', 3775, (-1161927493));
    3:
      FileFlag15Text := GetStrUtil14('QÊmxˆÅ⁄áî@'#2'ø7ckﬁ¶ò', 39382, (-1161947593));
    4:
      FileFlag15Text := GetStrUtil14('8¯Â X'#24' '#19'Äca'#20']M2ÜN—Y', 18481, (-1161928377));
  end;
  if (Arg<>0) then
  begin
    if (DialFlag15Value=7) then
      FormatLoginMac2 := '{'+FileFlag15Text+','+StrUtilCopyText7(BlankFieldText)+',+'+StrUtilCopyText7(ReplaceChars(
  TrimRight(RegistrationLine(1, 1)), [32], 95))+'}{}'
    else
    begin
      if ((InfoNum5Word + 21)<StarNum7Word) then
        FormatLoginMac2 := '{'+FileFlag15Text+','+StrUtilCopyText7(BlankFieldText)+',Expired_'+LongStr((StarNum7Word -
  InfoNum5Word))+'_days_'+StrUtilCopyText7(
  ReplaceChars(GetStrUtil13(FidoNum6Text, 666), [32], 95))+'}{}'
      else
        FormatLoginMac2 := '{'+FileFlag15Text+','+StrUtilCopyText7(BlankFieldText)+','+LongStr(((InfoNum5Word + 21) -
  StarNum7Word))+'_days_left_'+StrUtilCopyText7(
  ReplaceChars(GetStrUtil13(FidoNum6Text, 666), [32], 95))+'}{}';
    end;
  end
  else
  begin
    if (DialFlag15Value=7) then
      FormatLoginMac2 := FileFlag15Text+','+BlankFieldText+','+TrimRight(RegistrationLine(1, 1))+','+InfoBuf184Text+
  ',Registered'
    else
    begin
      if ((InfoNum5Word + 21)<StarNum7Word) then
        FormatLoginMac2 := FileFlag15Text+','+BlankFieldText+','+InfoBuf185Text+','+InfoBuf184Text+',Expired_'+LongStr((
  StarNum7Word - InfoNum5Word))+'_days_'+GetStrUtil13(
  FidoNum6Text, 666)
      else
        FormatLoginMac2 := FileFlag15Text+','+BlankFieldText+','+InfoBuf185Text+','+InfoBuf184Text+','+LongStr(((
  InfoNum5Word + 21) - StarNum7Word))+'_days_left_'+GetStrUtil13(
  FidoNum6Text, 666);
    end;
  end;
  if (StarNum3Value<>0) then
    LoginMacReadDate;
end;
{ Set login mac. }
procedure SetLoginMac2;
begin
  HostNum2Count := meml[0: 4];
  PhonLong17Count := meml[0: 12];
  inc(LogiNum2Index);
end;
{ Read the system clock. }
procedure LoginMacReadDate;
begin
  gettime(ConfNum7Word, ConfNum8Word, UILong4Word, EmsiFlagWord);
  getdate(ConfNum7Word, ConfNum8Word, UILong4Word, EmsiFlagWord);
  inc(ConfNum7Index);
  if (ConfNum7Index=1001) then
    InfoFlag169Flag := TermUtilCopyData(DialFlag34Value);
  LoginMacReadDate;
end;
{ Save the screen for the dialogue. }
procedure LoginMacAssignFile(var Arg);
begin
  OpenWindow((CentreColValue - 38), ((word(ScreenRowsValue) div 2) - 5), (CentreColValue + 39), ((word(ScreenRowsValue)
  div 2) + 5), ConfFlag33Value, ConfFlag35Value, 3, 0, ConfFlag34Value,
  GetStrUtil13('`…å∑'#13#10'Ÿ'#28'µû¬‘∂ŒÊ<', 23456));
  RunWindows4;
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 2, GetStrUtil13('ÈY'#255'õ„Ñ#r«t‘ç©mÃ=ÛËÕ—∏f'#25#19'eMh?%ü3xX'#11'*)Gc∞^'#14'©'#27'¿Tú–'#15'–I°'#0'ã∂»˘]§',
  3476));
  WriteAt(2, 4, GetStrUtil13('èiùIˆˆ'#3#17#27'q'#17#5'Ï€ﬁq©¬H9öx†çdhJO)@'#20'Ç"xmé˝c®J˘˘'#12'+¿52LpôMJ'#27#22'≥',
  343425));
  WriteAt(2, 5, GetStrUtil13('Mê4ZØ&'#13'à'#16'ø˝âQ—'#9'¨#ùU∏≈ó˙Ê∏èÈ˘˙ü'#19'ù^¶≠‡PÖ›', 4545));
  WriteAt(2, 6, GetStrUtil13(
  '{Œs®∆•}>9wÇ≠Oi^äR0Á+'#30#23'‡˛“b1<∫TÀö¬qI'#28'»'#8'yH''"'#30#2'5'#12'6 '#20'Á'#19'VùÂZãKÃ]…', 1111222));
  WaitTicks(100);
  IrqPFlag2Value := 0;
  Val := 194;
  assign(file(Arg), ProgBufText+GetStrUtil13(#11#5'˘', 1932));
  setfattr(file(Arg), 32);
  reset(file(Arg), 1);
  if (ioresult<>0) then
  begin
    assign(file(Arg), ProgBufText+GetStrUtil13('^Uy', 1931));
    setfattr(file(Arg), 32);
    reset(file(Arg), 1);
    if (ioresult<>0) then
    begin
      ShowErrorMessage(GetStrUtil13(
  'ƒ'#20'`C*ÃÚâ '#29']äd'#8'”∂kÌªK€/a‰'#28'é≤âï'#127#0'_'#18'{pR®¿'#10'€>„bä€ú»=&n?ºSeï'#13'SÂJ', 9876), 1);
      CloseWindow;
      exit;
    end;
  end
  else
  begin
    ShowErrorMessage('zex', 1);
    IrqPFlag2Value := 1;
  end;
  HostNum2Count := 0;
  {$I+}HostNum2Count := (filesize(file(Arg)) - 1); {$I-}
  ConfFlag48Value := 6;
  InfoFlag169Value := 0;
  repeat
    if ((HostNum2Count mod 4500)=0) then
      WriteAt(2, 8, PadRight(GetStrUtil13('ùtL‘BL‚≠⁄É[πˆØ⁄˛k4,√ø', 4325), 40))
    else
    begin
      if ((HostNum2Count mod 3200)=0) then
        WriteAt(2, 8, PadRight(GetStrUtil13('G&ÜÓj'#0'lÇ'#12'('#22'ÜË’{Û¨“'#13'≈', 234455), 40))
      else
      begin
        if ((HostNum2Count mod 2400)=0) then
          WriteAt(2, 8, PadRight(GetStrUtil13('::¯3èQÌ»‹©'#25'K∆æ'#0'‘÷e>UR', 345), 40))
        else
        begin
          if ((HostNum2Count mod 1000)=0) then
            WriteAt(2, 8, PadRight(GetStrUtil13('ÆŒ'#255'‡b(!ÊØ©', 9584732), 40));
        end;
      end;
    end;
    {$I+}seek(file(Arg), HostNum2Count); {$I-}
    {$I+}read(TDataFile(Arg), DialFlag34Value); {$I-}
    dec(HostNum2Count, 1);
    case ConfFlag48Value of
      6:
      begin
        if (ReleaseInfoBuffer[ConfFlag48Value]=DialFlag34Value) then
          dec(ConfFlag48Value);
      end;
    else
      if (ReleaseInfoBuffer[ConfFlag48Value]=DialFlag34Value) then
        dec(ConfFlag48Value)
      else
        ConfFlag48Value := 6;
    end;
  until ((ConfFlag48Value=0) or ((HostNum2Count=0) or (InfoFlag169Value<>0)));
  CloseWindow;
end;
{ Write a line of text. }
procedure LoginMacAssignFile2;
var Temp3: file;
begin
  KeysFlagValue := 1;
  assign(Temp3, ProgBufText+GetStrUtil13('Iõâ', 1928));
  setfattr(Temp3, 32);
  rewrite(Temp3, 128);
  close(Temp3);
  InfoFlag171Value := 0;
  ClearWindow;
  RunWindows3;
  {$I+}write(GetStrUtil14('&'#25'¶?·kµW'#8'Wèvî'#18'ÌÏ0}¸oñ"w™'#2'öŒ[ª7Á˘c ÓHìNÄ–', 75227, (-1161930713))); {$I-}
  {$I+}readln; {$I-}
  {$I+}writeln(GetStrUtil14('G'#0#2'µ†x—//ñwÒÑr(JÉÈÅ–9(=o'#15'q~ßœ∂NS(à®l¡'#28'©°≥~=7hw".ô¢Â¬Tt'#10'áa„?', 8570, (
  -1161912701))); {$I-}
  halt(0);
end;
end.
