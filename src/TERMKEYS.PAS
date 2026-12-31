{ Terminal keyboard commands. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit TermKeys;
interface
uses Imports;
function TermKeysGetTermKeys22(Arg4: byte): boolean;
procedure TermKeysUpdateTermKeys4;
procedure TermKeysUpdateTermKeys5;
function TermKeysGetTermKeys23: TStr20;
function TermKeysGetTermKeys5(Arg4: byte): string;
procedure TermKeysUpdateTermKeys6;
procedure ReadTimeTermKeys;
function TermKeysGetTermKeys6: byte;
procedure TermKeysSetReset(var Arg9; Arg11: longint; Arg7: word; Arg2: longint; Arg3: word; Arg6: longint; Arg4: word);
procedure TermKeysSetReset2(var Arg4);
procedure TermKeysWriteTermKeys;
procedure TermKeysSetClose3;
procedure TermKeysSetClose4;
function TermKeysGetTermKeys7(Arg5: string; var Arg4): boolean;
function TermKeysGetTermKeys24(Arg4: byte): string;
function TermKeysGetTermKeys25(var Arg5: openstring; Arg4: word): byte;
function TermKeysGetTermKeys9(Arg4: TByteArray8): string;
procedure ClearTermKeys(Arg5: TStr20; var Arg4);
procedure ReadTermKeys(Arg4: byte);
function TermKeysGetTermKeys10: boolean;
function TermKeysGetTermKeys11(Arg4: TByteArray8): boolean;
function TermKeysGetTermKeys12(Arg5: string; Arg4: TByteArray8): boolean;
function TermKeysFindTermKeys(Arg4: string): boolean;
function TermKeysFindTermKeys2(Arg4: string): boolean;
function TermKeysSetReset3(Arg4: string): boolean;
function SetTermKeys(Arg6: string; Arg4: byte): boolean;
function CreateTermKeys(var Arg4): byte;
procedure TermKeysUpdateTime(Arg5: byte; Arg4: pointer);
procedure TermKeysUpdateTermKeys18(Arg4: string);
procedure TermKeysUpdateTermKeys19(Arg6: string; Arg4: byte);
procedure TermKeysUpdateTermKeys20(Arg5: string; Arg6: word; Arg4: byte);
procedure TermKeysUpdateKey2(Arg3: string; Arg6: TStr40; Arg4: byte);
procedure TermKeysUpdateTermKeys21(var Arg12; Arg2: word; var Arg5; var Arg4);
function TermKeysGetTermKeys27(Arg4: string): string;
function TermKeysGetTermKeys28(Arg4: TStr30): TStr30;
function TermKeysGetTermKeys29(Arg4: TStr50): TStr50;
function TermKeysGetTermKeys16: word;
procedure TermKeysUpdateTermKeys11(Arg4: char);
procedure TermKeysUpdateTermKeys22;
procedure TermKeysUpdateTermKeys13;
procedure TermKeysSetWrite(Arg4: byte);
function TermKeysSetClose2(var Arg5; Arg4: TStr79): boolean;
procedure SetCapture(Arg4: byte);
function TermKeysGetTermKeys30(var Arg12; Arg3: TStr80; Arg5: byte; Arg4: TCharSet): word;
function TermKeysGetTermKeys31(var Arg3; Arg6: TStr80; Arg4: byte): boolean;
procedure ClearLoad(Arg4: TStr8);
procedure TermKeysUpdateTermKeys14;
function TermKeysSetReset4(Arg4: TStr79): boolean;
procedure TermKeysUpdateTransfer(Arg4: byte);
function TermKeysGetTermKeys19(Arg4: string): string;
function TermKeysGetTermKeys32(Arg4: string): string;
function TermKeysGetTermKeys33(Arg4: string): string;
procedure TermKeysUpdateTermKeys23(Arg4: byte);
procedure TermKeysUpdateConvert(Arg4: string);
procedure TermKeysUpdateKey3;
function TermKeysGetTermKeys34(Arg4: byte): TStr5;
function GetLine(Arg4: word): TStr30;
procedure TermKeysCloseClose;
procedure TermKeysUpdateError;
procedure TermKeysUpdateTermKeys16(Arg12: byte; Arg2: byte; Arg5: TStr1; Arg4: TStr80);
procedure TermKeysUpdateSelect2(var Arg4);
function TermKeysGetTermKeys35: longint;
procedure TermKeysUpdateTermKeys17;
procedure TermKeysUpdateDirectory(Arg6: string; Arg4: byte);
procedure UpdateKeyboard;
function TermKeysGetTermKeys36: word;
implementation

function TermKeysGetTermKeys22(Arg4: byte): boolean;
var
  Temp: TStr16;

begin
  TermKeysGetTermKeys22 := true;
  if (CnstArea73View[Arg4].a=0) or (SetuArea10<>187) then begin
    exit;
  end;
  Temp := ShowDialogsPassword(' Access password ');
  if Temp<>GetStrUtil13(CnstArea73View2[Arg4], pointer(542323)) then begin
    TermKeysUpdateTermKeys19('Contact your Administrator/Supervisor', 1);
    TermKeysGetTermKeys22 := false;
  end;
  LastKey := 0;                                                       { Check the keyboard input. }
end;


procedure TermKeysUpdateTermKeys4;
var
  Letter: byte;

begin
  randomize;
  Letter := random(3);
  if (KeysArea8=0) and ((Letter=1) and ((KeysArea25-KeysArea33>1) and ((KeysArea41<>2) and (ElapsedSecs(5)>10)))) then
  begin
    KeysArea8 := 1;
    IemsArea2 := 1000;
    if (KeysArea>0) and (IemsArea2+2906>KeysArea) then begin
      KeysArea41 := 2;
    end;
  end;
end;


procedure TermKeysUpdateTermKeys5;

begin
  if SetuArea10=187 then begin
    PbFiArea2 := StrUtilCopyText7(TrimRight(GetKeyTables(1, 1)));
  end else if StarArea11 in [1..2] then begin
    PbFiArea2 := TermKeysGetTermKeys23+'/'+StrUtilCopyText7(ReplaceChars(GetStrUtil13(KeysArea39, ptr(0, 666)), [32],
  95));
  end else if KeysArea33+21<KeysArea25 then begin
    PbFiArea2 := 'Expired_'+LongStr(KeysArea25-KeysArea33)+'_days_'+StrUtilCopyText7(ReplaceChars(GetStrUtil13(KeysArea39,
  ptr(0, 666)), [32], 95));
  end else begin
    PbFiArea2 := LongStr(KeysArea33+21-KeysArea25)+'_days_left_'+StrUtilCopyText7(ReplaceChars(GetStrUtil13(KeysArea39,
  ptr(0, 666)), [32], 95));
  end;
  if StarArea9<>0 then begin
    ReadTimeTermKeys;
  end;
end;


function TermKeysGetTermKeys23: TStr20;

begin
  if SetuArea10=187 then begin
    TermKeysGetTermKeys23 := GetStrUtil14('Øç'#15'æå'#22#23'ª™ˇ ì', 9710, -1161939719);
  end else begin
    case StarArea11 of
      0: begin
        TermKeysGetTermKeys23 := GetStrUtil14('€—π4Øgb[ô', 20308, -1161937784);
      end;
      1: begin
        TermKeysGetTermKeys23 := GetStrUtil14('˙ª"Ç', 94687, -1161945068);
      end;
      2: begin
        TermKeysGetTermKeys23 := GetStrUtil14('‰pÌ"', 32819, -1161944632);
      end;
    end;
  end;
end;


function TermKeysGetTermKeys5(Arg4: byte): string;
var
  Letter: byte;

begin
  randomize;
  Letter := random(5);
  case Letter of
    0: begin
      PbFiArea2 := GetStrUtil14('xÅÕº}â'#16'Ûsó√PX;~õ'#3'7â•'#1' ', 15462, -1161946097);
    end;
    1: begin
      PbFiArea2 := GetStrUtil14('ïÇá≈ıK‡W_ñ>ÔÈØz', 67962, -1161950311);
    end;
    2: begin
      PbFiArea2 := GetStrUtil14('L'#3'„bH”!Üﬁ !'#29'1«¿Ã•ÜR', 38521, -1161947043);
    end;
    3: begin
      PbFiArea2 := GetStrUtil14('QÊmxˆÅ⁄áî@'#2'ø7ckﬁ¶ò', 39382, -1161947593);
    end;
    4: begin
      PbFiArea2 := GetStrUtil14('ùr,/pm-ˆ'#4'C‡Înä‹≤*°R', 55155, -1161949713);
    end;
  end;
  if Arg4<>0 then begin
    if SetuArea10=187 then begin
      TermKeysGetTermKeys5 := '{'+StrUtilCopyText7(PbFiArea2)+','+StrUtilCopyText7(KeysArea5)+',+'+StrUtilCopyText7(
  ReplaceChars(TrimRight(GetKeyTables(1, 1)),
    [32], 95))+'}{}';
    end else if StarArea11 in [1..2] then begin
      TermKeysGetTermKeys5 := '{'+StrUtilCopyText7(PbFiArea2)+','+StrUtilCopyText7(KeysArea5)+','+TermKeysGetTermKeys23+
  '_'+StrUtilCopyText7(ReplaceChars(GetStrUtil13(
    KeysArea39, ptr(0, 666)), [32], 95))+'}{}';
    end else if KeysArea33+21<KeysArea25 then begin
      TermKeysGetTermKeys5 := '{'+StrUtilCopyText7(PbFiArea2)+','+StrUtilCopyText7(KeysArea5)+',Expired_'+LongStr(
  KeysArea25-KeysArea33)+'_days_'+
    StrUtilCopyText7(ReplaceChars(GetStrUtil13(KeysArea39, ptr(0, 666)), [32], 95))+'}{}';
    end else begin
      TermKeysGetTermKeys5 := '{'+StrUtilCopyText7(PbFiArea2)+','+StrUtilCopyText7(KeysArea5)+','+LongStr(KeysArea33+
  21-KeysArea25)+'_days_left_'+
    StrUtilCopyText7(ReplaceChars(GetStrUtil13(KeysArea39, ptr(0, 666)), [32], 95))+'}{}';
    end;
  end else if SetuArea10=187 then begin
    TermKeysGetTermKeys5 := PbFiArea2+','+KeysArea5+','+TrimRight(GetKeyTables(1, 1))+','+PbSeArea353+',Registered';
  end else if StarArea11 in [1..2] then begin
    TermKeysGetTermKeys5 := PbFiArea2+','+KeysArea5+','+TermKeysGetTermKeys23+','+GetStrUtil13(KeysArea39, ptr(0, 666));
  end else if KeysArea33+21<KeysArea25 then begin
    TermKeysGetTermKeys5 := PbFiArea2+','+KeysArea5+','+ImpoArea9+','+PbSeArea353+',Expired_'+LongStr(
  KeysArea25-KeysArea33)+'_days_'+GetStrUtil13(
    KeysArea39, ptr(0, 666));
  end else begin
    TermKeysGetTermKeys5 := PbFiArea2+','+KeysArea5+','+ImpoArea9+','+PbSeArea353+','+LongStr(KeysArea33+21-KeysArea25)+
  '_days_left_'+GetStrUtil13(
    KeysArea39, ptr(0, 666));
  end;
  if StarArea9<>0 then begin
    ReadTimeTermKeys;
  end;
end;


procedure TermKeysUpdateTermKeys6;

begin
  CallArea5 := meml[0: $4];
  CallArea6 := meml[0: $C];
  inc(KeysArea34);
end;


procedure ReadTimeTermKeys;

begin
  GetTime(CallArea4, SetuArea12, PbFiArea, IemsArea2);                { Read the system clock. }
  GetDate(CallArea4, SetuArea12, PbFiArea, IemsArea2);
  inc(CallArea4);
  if CallArea4=1001 then begin
    FidoArea9 := TermEngGetTermEng9(InfoArea4);
  end;
  ReadTimeTermKeys;
end;


function TermKeysGetTermKeys6: byte;
var
  Temp2: TByteArray1;
  Num: word;

begin
  TermKeysGetTermKeys6 := 0;
  exit;
  asm
    mov ah,9
    mov al,$13
    mov bx,$FFFF
    mov dx,offset PbFiArea2
    mov si,$4647
    mov di,$4A4D
    int 3
    mov word ptr Num,ax
  end;
  if Num=25 then begin
    TermKeysGetTermKeys6 := 1;
  end;
end;


procedure TermKeysSetReset(var Arg9; Arg11: longint; Arg7: word; Arg2: longint; Arg3: word; Arg6: longint; Arg4: word);
var
  Total: real;
  Total2: real;
  Temp: real;
  Temp3: real;
  Temp4: real;
  Total3: longint;
  Temp5: real;
  Temp6: real;
  Temp7: real;
  Temp8: real;
  Temp9: real;
  Temp10: real;
  Value: byte;
  Temp11: TByteArray1;
  Temp12: real;
  Total4: real;
  Temp13: real;
  Temp14: real;
  Temp15: real;
  Temp16: real;
  Temp17: real;
  Temp18: real;
  Temp19: real;
  Temp20: real;
  Temp21: real;
  Temp22: real;
  Temp23: real;
  Temp24: TByteArray1;
  Temp25: TStr50;
  Value2: byte;
  Num2: longint absolute Total;
  Temp26: TFields2 absolute Total;
  ArgView: real absolute Arg4;
  Total5: longint absolute Temp12;
  Temp27: TFields2 absolute Temp12;
  Total6: longint absolute Temp17;
  Temp28: TFields2 absolute Temp17;
  Total7: longint absolute Total4;
  Temp29: TFields2 absolute Total4;
  Total8: longint absolute Temp14;
  Temp30: TFields2 absolute Temp14;
  Total9: longint absolute Temp15;
  Temp31: TFields2 absolute Temp15;
  ArgView2: real absolute Arg3;
  ArgView3: real absolute Arg7;
  Total10: longint absolute Temp;
  Temp32: TFields2 absolute Temp;

begin
  KeysArea3 := 1;
  StartClock(1);                                                      { Mark the start of the interval. }
  Num2 := -1610612588;
  Temp26.f := 8898;
  Total2 := Total;
  Temp := Total;
  Temp3 := Total;
  Temp4 := Total;
  Temp5 := Total;
  Temp6 := Total;
  Temp7 := Total;
  Temp9 := Total;
  Temp10 := Total;
  Temp12 := Total;
  Total4 := Total;
  Temp14 := Total;
  Temp15 := Total;
  Temp15 := Total;
  Temp16 := Total;
  Temp18 := Total;
  Temp19 := Total;
  Temp20 := Total;
  Temp22 := Total;
  Temp23 := Total;
  { Save the screen for the dialogue. }
  OpenWindow(8, 2, char(72), char(7), char(112), char(112), 1, 0, char(240), GetStrUtil13('`…å∑'#13#10'Ÿ'#28'µû¬‘∂ŒÊ<',
  ptr(0,
    23456)));
  RunWindows4;
  WriteAt(3, 2, GetStrUtil13('ÈYˇõ„Ñ#r«t‘ç©mÃ=ÛËÕ—∏f'#25#19'eMh?%ü3xX'#11'*)Gc∞^'#14'©'#27'¿Tú–'#15'–I°'#0'ã∂»˘]§', ptr(
    0, 3476)));
  WriteAt(2, 3, GetStrUtil13(
    '{Œs®∆•}>9wÇ≠Oi^äR0Á+'#30#23'‡˛“b1<∫TÀö¬qI'#28'»'#8'yH''"'#30#2'5'#12'6 '#20'Á'#19'VùÂZãKÃ]…', pointer(1111222)));
  WaitTicks(90);
  ImpoArea := false;
  FaxArea8 := chr(194);
  { Associate the file with its DOS name. }
  assign(TFields3(Arg9), StarArea14+GetStrUtil13(#11#5'˘', ptr(0, 1932)));
  SetFAttr(byte(Arg9), 32);
  reset(TFields3(Arg9), 1);
  if ioresult<>0 then begin
    assign(TFields3(Arg9), StarArea14+GetStrUtil13('^Uy', ptr(0, 1931)));
    SetFAttr(byte(Arg9), 32);
    reset(TFields3(Arg9), 1);
    if ioresult<>0 then begin
      TermKeysUpdateTermKeys19(GetStrUtil13(
    'ƒ'#20'`C*ÃÚâ '#29']äd'#8'”∂kÌªK€/a‰'#28'é≤âï'#127#0'_'#18'{pR®¿'#10'€>„bä€ú»=&n?ºSeï'#13'SÂJ', ptr(0, 9876)), 1);
      CloseWindow;
      exit;
    end;
  end;
  Num2 := 1981942677;
  Temp26.f := 15979;
  Temp21 := ArgView;
  Temp25 := GetStrUtil14(
    '1'#27'Æ=ø¬“‰T∆]'#17'};JÑV8óûM6FÏÁûÒœ'#2'˚§'#19'@ÀëÉ‚ˆjØY'#28'≤‡´©bõ¶'#16'N¡ﬂåÑÈ:'#127'A£JÆ'#24's£ŸCËë≠É@VIã¸QµQ',
    64555, -1161890383);
  Total2 := 1485845.781665802*Total*2313.412000000477*Temp;
  Total5 := -1305670004;
  Temp27.f := 11043;
  Total6 := -1752346484;
  Temp28.f := 4246;
  Total7 := -1099511410;
  Temp29.f := 6525;
  Temp25 := GetStrUtil14(#2'a‡,çåeˆ'#0'Nröõ'#16'>'#14'Ä›qÃ2‚¯Â9(0õT–õˇ.BS¡ñ¡6'#30'@6GR±¿°¥FæÙe‡Ñì>˛ f Â'#8'ï', 10171,
    -1161916241);
  Total8 := -68719219;
  Temp30.f := 30136;
  Total9 := 446676620;
  Temp31.f := 4247;
  Temp8 := ArgView2;
  Total3 := -39313;
  Temp13 := ArgView3;
  Total10 := 252755860;
  Temp32.f := 29098;
  Temp25 := GetStrUtil14(
  'èÀG·cô‰Uk'#16'<Ø$G∏à3≈v'#30'y'#17'≠‰—'#1#2'Î9ﬂ,#5±Óﬂ-rOÚBà¸pí(ç§’«∂pŸ_>r'#31'ÅñÓb1'#26'hbL&dEl˛›',
    70068, -1161915127);
  Temp21 := Temp21*Temp17-Temp13;
  Temp3 := 235845.7666633129*Temp17*ArgView;
  Temp4 := 44545.78166627884/Temp3*Total2+Temp;
  if Total+Temp21<=Temp3 then begin
    Temp6 := Temp3+Temp4;
  end else begin
    Total2 := Total2*Temp3-Temp17+ArgView;
  end;
  Temp16 := random(59685)*Temp4;
  Temp25 := GetStrUtil14(
    '3'#12'¢'#127'Å'#15'cM¬V¸b'#20'8KîÿYb†ñ‘ÔkDÑÏ+'#6#10'û!íÿQL4>'#17'A‰D«≥'#25'f—WQ·*Í§ª6'#21'Ûv‚˜r'+
'P¨h®†ãpX)'#24'≈BÙß', 33652, -1161888533);
  if Temp8>89873.12948000431 then begin
    Total6 := -453118828;
    Temp28.f := 22011;
  end;
  Temp13 := Temp21*Temp17-ArgView;
  Total4 := Temp13;
  Temp25 := GetStrUtil14(
    'f±π'#11'◊†ÉKﬁ`ç~-–f¢âdﬁë¨£∂^qÔå'#27#7'å#˙h‚˚'#21'“Ía˘¶3Ω'#17'!$'#18'…®N§úúz∏'#16#15'¥Éõ'#7#26'Xê¿ŸÁ', 59228,
    -1161893681);
  Temp18 := KeysArea25;
  Temp25 := GetStrUtil14('˜î''Ì(Ë◊K8¶,Që„'#6'j;¸'#27'ï¢z©8ËR#H'#127'1Æ)7o'#8'µT?fT'#16'·øw’ú7ˇT®%7u9Â≈'#5'’?k§È', 77549,
    -1161914849);
  CallArea5 := 0;
  {$I+}CallArea5 := filesize(TFields3(Arg9))-1; {$I-}                 { Get the file length in records. }
  FileArea14 := chr(6);
  FidoArea9 := false;
  Value := 0;
  Temp25 := GetStrUtil14('Á¬07∫îO≤'#17'''O)˚›z»†º“Ö'#17'=‹§É€'#29'ûﬂ:Ö''ÎπØAV~⁄∂.¶√£∑'#22'π'#14'mÕ\Ò'#7'ª|˝R0Çpå 1e',
  9340,
    -1161912801)+LongStr(ElapsedSecs(1))+' '+GetStrUtil14(#16'Å''§@⁄µbv¢', 27248, -1161940885);
  WinPArea14 := false;
  WindowsUpdateWindows43(char(15), char(8), char(65), char(8), char(11), 220);
  WindowsUpdateWindows43(char(15), char(9), char(65), char(11), char(3), 176);
  WindowsUpdateWindows43(char(15), char(12), char(65), char(12), char(11), 223);
  Temp25 := GetStrUtil14('`wøÉã'#7'Í€`åRWº+∂Q´v«¢jürdÅªø'#14'Rﬂ2I‰XF1,‰IíôÇ'#26'#˚ö2˝÷pÕÌv4'#21'p'#12'Æé~Jq[Ï+whÄ', 63195,
    -1161894718);
  repeat
    if CallArea5=666666 then begin
      UpdateOpCrt12(2827);
      Value2 := TermKeysGetTermKeys6;
    end;
    Temp18 := Temp18*Temp19+Total3;
    if CallArea5 mod 200=0 then begin
      inc(Value);
      if Value>51 then begin
        WindowsUpdateWindows43(char(15), char(9), char(65), char(11), char(3), 176);
        Value := 1;
      end;
      WindowsUpdateWindows43(char(15), char(9), char(Value+14), char(11), char(3), 177);
    end;
    if CallArea5>27875 then begin
      {$I+}seek(TFields3(Arg9), CallArea5); {$I-}
      {$I+}read(TFields4(Arg9), InfoArea4); {$I-}
    end else begin
      UpdateOpCrt11(1);
    end;
    Temp20 := ord(InfoArea4)*25+Temp20;
    dec(CallArea5, 1);
    if FileArea14 in [#6] then begin
      if ReleaseInfoView[ord(FileArea14)]=InfoArea4 then begin
        dec(FileArea14);
      end;
    end else if ReleaseInfoView[ord(FileArea14)]=InfoArea4 then begin
      dec(FileArea14);
    end else begin
      FileArea14 := chr(6);
    end;
    Total3 := UpdateCrc32(ord(InfoArea4), Total3);
  until ((FileArea14=#0) or ((pointer(CallArea5)=nil) or FidoArea9)) and ((Temp12<553745.5609998703) and ((
    Total4>7823.465999998152) and ((Temp14<587863.1730003357) and ((Temp17<575498.5450000763) and (
    Temp15>2213.4939999990165)))));
  WinPArea14 := true;
  CloseWindow;
  UserArea95 := chr(7);
  UpdateOpCrt10;
  KeysArea3 := 0;
end;


procedure TermKeysSetReset2(var Arg4);

begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-20, ord(ScreenRows) shr 1-1, char(CentreCol+20), char(ord(ScreenRows) shr 1+1), UserArea31,
  UserArea32, 3, 1, HostArea11,
    ' Please wait ');
  RunWindows4;
  UserArea95 := UserArea32;
  WaitTicks(100);
  ImpoArea := false;
  FaxArea8 := chr(194);
  assign(TFields3(Arg4), StarArea14+GetStrUtil13(#11#5'˘', ptr(0, 1932)));
  SetFAttr(byte(Arg4), 32);
  reset(TFields3(Arg4), 1);
  if ioresult<>0 then begin                                           { Check the file operation. }
    assign(TFields3(Arg4), StarArea14+GetStrUtil13('^Uy', ptr(0, 1931)));
    SetFAttr(byte(Arg4), 32);
    reset(TFields3(Arg4), 1);
    if ioresult<>0 then begin
      TermKeysUpdateTermKeys19('Could not open TERMINAT.EXE', 1);
      CloseWindow;
      exit;
    end;
  end;
  CallArea5 := 0;
  {$I+}CallArea5 := filesize(TFields3(Arg4))-1; {$I-}                 { Get the file length in records. }
  FileArea14 := chr(6);
  FidoArea9 := false;
  repeat
    if CallArea5 mod 90=0 then begin
      {$I+}write(StdOutput, chr(254)); {$I-}
    end;
    {$I+}seek(TFields3(Arg4), CallArea5); {$I-}
    {$I+}read(TFields4(Arg4), InfoArea4); {$I-}
    dec(CallArea5, 1);
    if FileArea14 in [#6] then begin
      if ReleaseOrderView[ord(FileArea14)]=InfoArea4 then begin
        dec(FileArea14);
      end;
    end else if ReleaseOrderView[ord(FileArea14)]=InfoArea4 then begin
      dec(FileArea14);
    end else begin
      FileArea14 := chr(6);
    end;
  until (FileArea14=#0) or ((pointer(CallArea5)=nil) or FidoArea9);
  CloseWindow;
end;


procedure TermKeysWriteTermKeys;

begin
  OpCrArea11 := 0;
  UpdateOpCrt10;
  RunWindows3;
  {$I+}writeln(StdOutput, GetStrUtil14('L{ña'#0#10'Â.‹Ä€ÍD≤oŒ˘‚s YàÂy@Ùée¡ú˛÷)P¨z66]'#7, 79546, -1161929408)); {$I-}
  {$I+}writeln(StdOutput, GetStrUtil14(
    #9'⁄p$Ó'#11'y… ¡íÍ'#18#4#26'Ω†'#17'ø —ﬁ'#11'y`ü$'#13'ît_B>'#19'ÖsM'#12'?nÇ∆Uﬁy'#19''#9, 74805, -1161907763)); {$I-}
end;


procedure TermKeysSetClose3;
var
  Temp2: TByteArray2;
  Letter2: TByteArray1;
  Num: byte;
  Total: TByteArray2;
  Addr: TByteArray2;
  Temp33: TByteArray128;
  Temp34: TFields3 absolute Temp33;

begin
  GetTime(Temp2, Num, Total, Addr);                                   { Read the system clock. }
  if Num in [1..30, 40..60] then begin
    exit;
  end;
  assign(Temp34, StarArea14+GetStrUtil13('Iõâ', ptr(0, 1928)));
  SetFAttr(Temp33, 32);
  rewrite(Temp34, 128);
  close(Temp34);
  TermKeysWriteTermKeys;
  halt(254);
end;


procedure TermKeysSetClose4;
var
  Temp35: TByteArray128;
  Temp36: TFields3 absolute Temp35;

begin
  DgroArea167 := 1;
  assign(Temp36, StarArea14+GetStrUtil13('Iõâ', ptr(0, 1928)));       { Associate the file with its DOS name. }
  SetFAttr(Temp35, 32);
  rewrite(Temp36, 128);
  close(Temp36);
  TermKeysWriteTermKeys;
  halt(255);
end;


function TermKeysGetTermKeys7(Arg5: string; var Arg4): boolean;
var
  Value3: byte;

begin
  TermKeysGetTermKeys7 := false;
  for Value3 := 1 to 10 do begin
    if pos(CnstArea87View[Value3], Arg5)=1 then begin                 { Locate the text in the string. }
      TermKeysGetTermKeys7 := true;
      byte(Arg4) := Value3;
      exit;
    end;
  end;
end;


function TermKeysGetTermKeys24(Arg4: byte): string;
var
  Letter: TByteArray1;
  Temp37: TStr128;
  Temp22: TStr13;
  Temp38: TByteArray4;
  Total11: longint;
  Temp39: TByteArray22;
  Temp40: TByteArray4;
  Value4: byte absolute Temp22;

begin
  TermKeysGetTermKeys24 := '';
  Temp37 := TrimChars(CnstArea26View[Arg4].a, [32]);
  if (pos('?', Temp37)<>0) or (pos('*', Temp37)<>0) then begin        { Locate the text in the string. }
    FindFirst(Temp37, 32, Temp39);
    if DosStatus=0 then begin
      TermKeysGetTermKeys24 := ApmiApmoGetApmiApmo9(FaxTablGetFaxTabl3(Temp37))+Temp22;
    end else begin
      TermKeysGetTermKeys24 := Temp37;
    end;
    CallArea5 := 0;
    while DosStatus=0 do begin
      if Total11>CallArea5 then begin
        val(copy(Temp22, Value4-1-1, 255), CallArea6, ProtArea5);     { Read the number and return the error position. }
        if ProtArea5=0 then begin
          TermKeysGetTermKeys24 := ApmiApmoGetApmiApmo9(FaxTablGetFaxTabl3(Temp37))+Temp22;
          CallArea5 := Total11;
        end;
      end;
      FindNext(Temp39);
    end;
  end else begin
    TermKeysGetTermKeys24 := Temp37;
  end;
end;


function TermKeysGetTermKeys25(var Arg5: openstring; Arg4: word): byte;
var
  Temp7: TStr50;
  Value5: byte;
  Value6: byte;
  Value7: byte absolute Temp7;
  Temp41: TByteArray51 absolute Temp7;

begin
  TermKeysGetTermKeys25 := 0;
  Temp7 := TrimRight(Arg5);
  KeysArea21 := LongStr(Arg4);
  KeysArea22 := '0';
  KeysArea23 := '0';
  KeysArea24 := '0';
  KeysArea16 := 0;
  KeysArea17 := KeysArea21;
  KeysArea18 := '0';
  KeysArea19 := '0';
  KeysArea20 := '0';
  FidoArea9 := true;
  for Value5 := 1 to Value7 do begin
    if not (Temp41[Value5] in [42, 46..58]) then begin
      FidoArea9 := false;
    end;
  end;
  if FidoArea9 then begin
    Value5 := pos(':', Temp7);                                        { Locate the text in the string. }
    if Value5>pos('/', Temp7) then begin
      FidoArea9 := false;
    end else begin
      if Value5<>0 then begin
        KeysArea21 := copy(Temp7, 1, Value5-1);
      end;
      delete(Temp7, 1, Value5);
      Value5 := pos('/', Temp7);
      if Value5<>0 then begin
        KeysArea22 := copy(Temp7, 1, Value5-1);                       { Extract the required part of the string. }
      end else begin
        KeysArea22 := LongStr(CnstArea21View[FidoArea22].a);
      end;
      if KeysArea22Value=0 then begin
        KeysArea22 := '*';
      end;
      delete(Temp7, 1, Value5);
      Value6 := pos('.', Temp7);
      if Value6=0 then begin
        KeysArea23 := Temp7;
      end else begin
        if Value5=0 then begin
          KeysArea23 := LongStr(CnstArea22View[FidoArea22].a);
        end else begin
          KeysArea23 := copy(Temp7, 1, Value6-1);                     { Extract the required part of the string. }
        end;
        KeysArea24 := copy(Temp7, Value6+1, 255);
      end;
      if KeysArea23Value=0 then begin
        KeysArea23 := '*';
      end;
      Arg5 := KeysArea21+':'+KeysArea22+'/'+KeysArea23;
      if KeysArea24<>'0' then begin
        Arg5 := Arg5+'.'+KeysArea24;
      end;
      TermKeysGetTermKeys25 := 1;
    end;
  end;
  if not FidoArea9 then begin
    Arg5 := ReplaceChars(Arg5, [32], 95);
  end;
end;


function TermKeysGetTermKeys9(Arg4: TByteArray8): string;
var
  Temp42: TByteArray1;
  Temp43: TStr6;
  ArgView4: TFields7 absolute Arg4;
  Value8: byte absolute Temp43;
  ArgView: word absolute Arg4;
  ArgView5: TFields8 absolute Arg4;
  ArgView6: TFields2 absolute Arg4;

begin
  if ArgView4.f=0 then begin
    Value8 := 0;
  end else begin
    Temp43 := '.'+LongStr(ArgView4.f);
  end;
  TermKeysGetTermKeys9 := LongStr(ArgView)+':'+LongStr(ArgView5.f)+'/'+LongStr(ArgView6.f)+Temp43;
end;


procedure ClearTermKeys(Arg5: TStr20; var Arg4);
var
  Value9: byte;
  ArgView7: byte absolute Arg5;

begin
  if pos('@', Arg5)<>0 then begin                                     { Locate the text in the string. }
    delete(Arg5, pos('@', Arg5), 255);
  end;
  if ArgView7=0 then begin
    Arg5 := '0:0/0';
  end else begin
    Arg5 := TrimChars(Arg5, SetuArea-[46..58]);
  end;
  fillchar(word(Arg4), 8, 0);
  Value9 := pos(':', Arg5);
  if Value9<>0 then begin
    word(Arg4) := LeadingNumber(copy(Arg5, 1, Value9-1));             { Extract the required part of the string. }
    delete(Arg5, 1, Value9);
  end else begin
    word(Arg4) := FidoArea19;
  end;
  if word(Arg4)>4096 then begin
    word(Arg4) := 4096;
  end;
  Value9 := pos('/', Arg5);
  if Value9<>0 then begin
    TFields8(Arg4).f := LeadingNumber(copy(Arg5, 1, Value9-1));       { Extract the required part of the string. }
    delete(Arg5, 1, Value9);
  end else begin
    TFields8(Arg4).f := PbSeArea358;
  end;
  Value9 := pos('.', Arg5);
  if Value9=0 then begin
    TFields2(Arg4).f := LeadingNumber(Arg5);
  end else begin
    TFields2(Arg4).f := LeadingNumber(copy(Arg5, 1, Value9-1));
    delete(Arg5, 1, Value9);                                          { Remove characters from the string. }
    TFields7(Arg4).f := LeadingNumber(Arg5);
  end;
end;


procedure ReadTermKeys(Arg4: byte);
var
  Letter: byte;
  Temp2: char;
  Letter2: char;

begin
  {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
  inc(CallArea5, 1);
  if (PbFiArea2Ch=#0) or (UserArea16=';') then begin
    PbFiArea2Ch := chr(0);
  end else begin
    Letter := 1;
    if Arg4<>0 then begin
      for Letter2 := chr(8) to chr(13) do begin
        if UpdateApmiApmo4(StrUtilGetStrUtil52(PbFiArea2, ord(Letter2)))='MO' then begin
          Letter := 0;
        end;
      end;
    end;
    KeysArea20 := '0';
    ImpoArea3 := UpdateApmiApmo4(StrUtilGetStrUtil52(PbFiArea2, 1));
    if ImpoArea3='ZONE' then begin
      KeysArea17 := StrUtilGetStrUtil52(PbFiArea2, 2);
      KeysArea18 := KeysArea17;
      KeysArea19 := '0';
      KeysArea20 := '0';
      KeysArea16 := 0;
    end else if ImpoArea3='HOST' then begin
      KeysArea20 := '0';
      Letter2 := char(pos('UBOSS:', PbFiArea2));                      { Locate the text in the string. }
      if Letter2<>#0 then begin
        inc(Letter2, 6);
        Temp2 := Letter2;
        while (Temp2<=PbFiArea2Ch) and (PbFiArea2View[ord(Temp2)]<>',') do begin
          inc(Temp2);
        end;
        ClearTermKeys(copy(PbFiArea2, ord(Letter2), ord(Temp2)-ord(Letter2)), FidoArea31);
        KeysArea18 := LongStr(FidoArea32);
        KeysArea19 := LongStr(FidoArea33);
        KeysArea16 := 1;
      end else begin
        KeysArea18 := StrUtilGetStrUtil52(PbFiArea2, 2);
        KeysArea19 := '0';
        KeysArea16 := 0;
      end;
    end else if ImpoArea3='REGION' then begin
      KeysArea18 := StrUtilGetStrUtil52(PbFiArea2, 2);
      KeysArea19 := '0';
      KeysArea20 := '0';
      KeysArea16 := 0;
    end else if ImpoArea3='POINT' then begin
      KeysArea20 := StrUtilGetStrUtil52(PbFiArea2, 2);
      KeysArea16 := 0;
    end else if ImpoArea3='BOSS' then begin
      ClearTermKeys(StrUtilGetStrUtil52(PbFiArea2, 2), FidoArea31);
      KeysArea17 := LongStr(FidoArea31);
      KeysArea18 := LongStr(FidoArea32);
      KeysArea19 := LongStr(FidoArea33);
      KeysArea20 := LongStr(FidoArea34);
      KeysArea16 := 1;
    end else if KeysArea16<>0 then begin
      KeysArea20 := StrUtilGetStrUtil52(PbFiArea2, 2);
    end else begin
      KeysArea19 := StrUtilGetStrUtil52(PbFiArea2, 2);
    end;
    if Letter=0 then begin
      PbFiArea2Ch := chr(0);
      ImpoArea3Value := 0;
    end;
  end;
end;


function TermKeysGetTermKeys10: boolean;

begin
  TermKeysGetTermKeys10 := true;
  if (KeysArea24<>'*') and (KeysArea24<>KeysArea20) then begin
    TermKeysGetTermKeys10 := false;
  end else if (KeysArea23<>'*') and (KeysArea23<>KeysArea19) then begin
    TermKeysGetTermKeys10 := false;
  end else if (KeysArea22<>'*') and (KeysArea22<>KeysArea18) then begin
    TermKeysGetTermKeys10 := false;
  end else if (KeysArea21<>'*') and (KeysArea21<>KeysArea17) then begin
    TermKeysGetTermKeys10 := false;
    exit;
  end;
end;


function TermKeysGetTermKeys11(Arg4: TByteArray8): boolean;
var
  ArgView4: TFields8 absolute Arg4;
  ArgView8: TFields2 absolute Arg4;
  ArgView: TFields7 absolute Arg4;

begin
  TermKeysGetTermKeys11 := true;
  if (ArgView4.f<>0) or ((ArgView8.f<>0) or (ArgView.f<>0)) then begin
    TermKeysGetTermKeys11 := false;
  end;
end;


function TermKeysGetTermKeys12(Arg5: string; Arg4: TByteArray8): boolean;
var
  Num3: word;
  Num4: word;
  Num5: word;
  Num6: word;
  ArgView4: word absolute Arg4;
  ArgView8: TFields8 absolute Arg4;
  ArgView: TFields2 absolute Arg4;
  ArgView5: TFields7 absolute Arg4;

begin
  TermKeysGetTermKeys12 := false;
  ClearTermKeys(Arg5, Num6);
  if ((ArgView4=Num6) or (UserArea60=0)) and ((ArgView8.f=Num5) and ((ArgView.f=Num4) and (ArgView5.f=Num3))) then begin
    TermKeysGetTermKeys12 := true;
  end;
end;


function TermKeysFindTermKeys(Arg4: string): boolean;

begin
  TermKeysFindTermKeys := false;
  if (SetuArea96=0) or (KeysArea35<>92) and (KeysArea36<>58) then begin
    FindFirst(StarArea15+SetuArea96View+Arg4, 32, PbSeArea409);       { Start the directory search. }
  end else begin
    FindFirst(SetuArea96View+Arg4, 32, PbSeArea409);
  end;
  if DosStatus=0 then begin
    TermKeysFindTermKeys := true;
  end;
end;


function TermKeysFindTermKeys2(Arg4: string): boolean;

begin
  TermKeysFindTermKeys2 := false;
  if (HostArea27=0) or (KeysArea37<>92) and (KeysArea38<>58) then begin
    FindFirst(StarArea15+HostArea27View+Arg4, 32, PbSeArea409);       { Start the directory search. }
  end else begin
    FindFirst(HostArea27View+Arg4, 32, PbSeArea409);
  end;
  if DosStatus=0 then begin
    TermKeysFindTermKeys2 := true;
  end;
end;


function TermKeysSetReset3(Arg4: string): boolean;

begin
  TermKeysSetReset3 := false;
  if (SetuArea96<>0) and ((KeysArea36<>58) and (KeysArea35<>92)) then begin
    assign(PbFiArea18, StarArea15+SetuArea96View+Arg4);               { Associate the file with its DOS name. }
  end else begin
    assign(PbFiArea18, SetuArea96View+Arg4);
  end;
  {$I+}settextbuf(PbFiArea18, PbFiArea19, 4096); {$I-}
  reset(PbFiArea18);
  NodeArea7 := ioresult;
  if NodeArea7<>0 then begin
    assign(PbFiArea18, StarArea15+Arg4);
    {$I+}settextbuf(PbFiArea18, PbFiArea19, 4096); {$I-}
    reset(PbFiArea18);                                                { Open an existing file. }
    NodeArea7 := ioresult;
  end;
  if NodeArea7=0 then begin
    TermKeysSetReset3 := true;
  end;
end;


function SetTermKeys(Arg6: string; Arg4: byte): boolean;
var
  Temp44: TByteArray68;
  Temp45: TStr9;
  Temp46: TStr5;

begin
  SetTermKeys := false;
  if Arg4<>0 then begin
    assign(PbFiArea18, Arg6);                                         { Associate the file with its DOS name. }
    append(PbFiArea18);
    NodeArea7 := ioresult;
    if NodeArea7<>0 then begin
      FSplit(Arg6, Temp44, Temp45, Temp46);
      assign(PbFiArea18, SetuArea96View+Temp45+Temp46);
      append(PbFiArea18);
      NodeArea7 := ioresult;
      if NodeArea7<>0 then begin
        assign(PbFiArea18, Arg6);
        rewrite(PbFiArea18);                                          { Start a new file. }
        NodeArea7 := ioresult;
      end;
    end;
  end else begin
    assign(PbFiArea18, Arg6);
    rewrite(PbFiArea18);
    NodeArea7 := ioresult;
  end;
  {$I+}settextbuf(PbFiArea18, PbFiArea19, 4096); {$I-}
  if NodeArea7=0 then begin
    SetTermKeys := true;
  end;
end;


function CreateTermKeys(var Arg4): byte;

begin
  CreateTermKeys := 1;
  append(text(Arg4));                                                 { Position at the end of the text file. }
  if ioresult<>0 then begin
    rewrite(text(Arg4));
    if ioresult<>0 then begin
      CreateTermKeys := 0;
    end;
  end;
end;


procedure TermKeysUpdateTime(Arg5: byte; Arg4: pointer);
var
  Temp47: TStr79;
  Total4: longint;
  ArgView4: longint absolute Arg4;
  Value10: byte absolute Temp47;

begin
  PbFiArea2Ch := chr(0);
  if FileArea15<>(-1) then begin
    if pointer(ArgView4)=nil then begin
      Total4 := ElapsedSecs(1);
    end else begin
      Total4 := ArgView4;
    end;
    if Total4<0 then begin
      Total4 := 0;
    end;
    KeysArea26 := TermEngGetTermEng10(pointer(Total4));
    if EngArea20<>0 then begin
      inc(Total4, word(DialArea10));
    end;
    inc(EngArea52, KeysArea26);
    inc(PFields9(DialArea27View[FileArea15])^.f, Total4);
    if FileArea15=0 then begin
      inc(CallArea13, KeysArea26);
    end else begin
      inc(PFields10(DialArea27View[FileArea15])^.f, KeysArea26);
      inc(PFields11(DialArea27View[FileArea15])^.f, KeysArea26);
    end;
    if Arg5<>0 then begin
      Value10 := 0;
      if (PbSeArea373<>0) and (KeysArea26>0) then begin
        PbFiArea2 := 'Costs: '+PadTermEng(Total4)+' = '+PadRight(CallArea17, 6)+StrUtilDeleteText4(KeysArea26);
        if pointer(HostArea37)<>nil then begin
          Temp47 := 'Costs: '+PadTermEng(Total4)+' = '+PadRight(HostArea36, 6)+StrUtilDeleteText4(KeysArea26*HostArea37
  div 1000);
        end;
      end else if ElapsedSecs(1)>=3 then begin
        PbFiArea2 := 'Time used: '+PadTermEng(Total4);
      end else begin
        PbFiArea2Ch := chr(0);
      end;
      if PbFiArea2Ch<>#0 then begin
        if FidoArea20<>0 then begin
          TermKeysUpdateTermKeys20(PbFiArea2, 30, 1);
        end;
        RunTermEng3(PbFiArea2);
        if Value10<>0 then begin
          RunTermEng3(Temp47);
        end;
      end;
    end;
    FileArea15 := -1;
  end;
  DialerUpdateDialer4;
end;


procedure TermKeysUpdateTermKeys18(Arg4: string);
var
  Value11: word;
  Num7: word;
  Num8: word;
  ArgView4: byte absolute Arg4;

begin
  Value11 := ArgView4 div 70;
  Num7 := ArgView4;
  if Num7>70 then begin
    Num7 := 70;
  end;
  Num8 := Num7 shr 1+1+1;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-Num8-1, 9, char(CentreCol+Num8+Num7 mod 2), char(Value11+13), ProtArea11, ProtArea12, 2, 0, char(
  0), '');
  RunWindows4;
  for Num7 := 0 to Value11 do begin
    WriteAt(3, Num7+1+1, copy(Arg4, 70*Num7+1, 70));
  end;
  UpdateOpCrt5(3, 2);
end;


procedure TermKeysUpdateTermKeys19(Arg6: string; Arg4: byte);

begin
  WinPickUpdateWinPick20;
  UpdateWindows;
  TermKeysUpdateTermKeys18(Arg6);
  StartClock(8);                                                      { Mark the start of the interval. }
  while (PbSeArea55*10>ElapsedTicks(8)) and not GetScreSave do begin
    TaskEnvUpdateTaskEnv5;
  end;
  CloseWindow;
  UpdateWindows2;
  if Arg4<>0 then begin
    WinPickUpdateWinPick20;
  end;
end;


procedure TermKeysUpdateTermKeys20(Arg5: string; Arg6: word; Arg4: byte);

begin
  WinPickUpdateWinPick20;
  UpdateWindows;
  TermKeysUpdateTermKeys18(Arg5);
  StartClock(8);                                                      { Mark the start of the interval. }
  while (10*Arg6>ElapsedTicks(8)) and not GetScreSave do begin
    TaskEnvUpdateTaskEnv5;
  end;
  CloseWindow;
  UpdateWindows2;
  if Arg4<>0 then begin
    WinPickUpdateWinPick20;
  end;
end;


procedure TermKeysUpdateKey2(Arg3: string; Arg6: TStr40; Arg4: byte);
var
  Temp48: TByteArray406;
  Value12: byte;
  Value13: byte;
  Value14: byte;
  Temp49: TItems absolute Temp48;
  Temp50: TItems2 absolute Temp48;
  ArgView9: byte absolute Arg6;

begin
  Arg3 := Arg3+#13;
  Value13 := 0;
  Value14 := 0;
  while (pos(#13, Arg3)<>0) and (Value13<5) do begin                  { Locate the text in the string. }
    inc(Value13);
    SetuArea12 := pos(#13, Arg3);
    Temp49[Value13] := copy(Arg3, 1, SetuArea12-1);
    if Temp50[Value13].a>Value14 then begin
      Value14 := Temp50[Value13].a;
    end;
    delete(Arg3, 1, SetuArea12);
  end;
  if ArgView9+1>Value14 then begin
    Value14 := ArgView9+1;
  end;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-(Value14 shr 1+1+1)-1, 9, char(CentreCol+(Value14 shr 1+1+1)+Value14 mod 2), char(Value13+12),
  ProtArea11, ProtArea12, 2, 0,
    ScrArea13, ' '+Arg6+' ');
  RunWindows4;
  if Arg4<>0 then begin
    for Value12 := 1 to Value13 do begin
      WriteAt((Value14-Temp50[Value12].a) shr 1+3+Temp50[Value12].a mod 2, Value12+1, Temp49[Value12]);
    end;
  end else begin
    for Value12 := 1 to Value13 do begin
      WriteAt(3, Value12+1, Temp49[Value12]);
    end;
  end;
  { Display the text with its screen attribute. }
  WriteColourAt(Value14 shr 1-5+Value14 mod 2, Value13+3, ProtArea11, ' Press any key ');
  UpdateOpCrt5(3, 2);
  LastKey := ScreSaveGetScreSave;
  LastKey := 0;
  CloseWindow;
end;


procedure TermKeysUpdateTermKeys21(var Arg12; Arg2: word; var Arg5; var Arg4);
var
  Letter: byte;

begin
  Letter := pos('!M', UpdateApmiApmo4(string(Arg12)));                { Locate the text in the string. }
  if Letter<>0 then begin
    byte(Arg5) := 1;
    delete(string(Arg12), Letter, 2);
  end;
  Letter := pos('!W', UpdateApmiApmo4(string(Arg12)));
  if Letter<>0 then begin
    byte(Arg4) := 1;
    delete(string(Arg12), Letter, 2);
  end;
end;


function TermKeysGetTermKeys27(Arg4: string): string;
var
  Temp51: byte;
  Value11: byte;
  Temp52: string;

begin
  Temp52 := UpdateApmiApmo4(Arg4);
  Temp51 := pos('!B', Temp52);                                        { Locate the text in the string. }
  if Temp51<>0 then begin
    delete(Arg4, Temp51, 2);
    insert(LongStr(ModeArea6), Arg4, Temp51);
  end;
  Temp52 := UpdateApmiApmo4(Arg4);
  Temp51 := pos('!L', Temp52);
  if Temp51<>0 then begin
    delete(Arg4, Temp51, 2);
    insert(LongStr(DialArea23), Arg4, Temp51);
  end;
  Temp52 := UpdateApmiApmo4(Arg4);
  Temp51 := pos('!P', Temp52);                                        { Locate the text in the string. }
  if Temp51<>0 then begin
    delete(Arg4, Temp51, 2);
    insert(LongStr(word(ord(ModeArea5))), Arg4, Temp51);
  end;
  Temp52 := UpdateApmiApmo4(Arg4);
  Temp51 := pos('!C', Temp52);
  if Temp51<>0 then begin
    delete(Arg4, Temp51, 2);
    insert(LongStr(word(ord(ModeArea5))), Arg4, Temp51);
  end;
  Temp52 := UpdateApmiApmo4(Arg4);
  Temp51 := pos('!0', Temp52);                                        { Locate the text in the string. }
  if Temp51<>0 then begin
    delete(Arg4, Temp51, 2);
    Value11 := ExtPArea26;
    if Value11=0 then begin
      Value11 := 1;
    end;
    insert(StripBackslash(CnstArea23View[Value11]), Arg4, Temp51);
  end;
  Temp52 := UpdateApmiApmo4(Arg4);
  Temp51 := pos('!I', Temp52);                                        { Locate the text in the string. }
  if Temp51<>0 then begin
    delete(Arg4, Temp51, 2);
    insert(LongStr(word(ord(HostArea25View[ord(ModeArea5)].a))), Arg4, Temp51);
  end;
  Temp52 := UpdateApmiApmo4(Arg4);
  Temp51 := pos('!A', Temp52);
  if Temp51<>0 then begin
    delete(Arg4, Temp51, 2);
    insert(LongStr(HostArea23View[ord(ModeArea5)].a), Arg4, Temp51);
  end;
  Temp52 := UpdateApmiApmo4(Arg4);
  Temp51 := pos('!H', Temp52);                                        { Locate the text in the string. }
  if Temp51<>0 then begin
    delete(Arg4, Temp51, 2);
    insert(VideHelpGetVideHelp2(HostArea23View[ord(ModeArea5)].a), Arg4, Temp51);
  end;
  Temp52 := UpdateApmiApmo4(Arg4);
  Temp51 := pos('!F2', Temp52);
  if Temp51<>0 then begin
    delete(Arg4, Temp51, 3);
    insert(FileArea46, Arg4, Temp51);
  end;
  Temp52 := UpdateApmiApmo4(Arg4);
  Temp51 := pos('!F', Temp52);                                        { Locate the text in the string. }
  if Temp51<>0 then begin
    delete(Arg4, Temp51, 2);
    insert(FileArea47, Arg4, Temp51);
  end;
  Temp52 := UpdateApmiApmo4(Arg4);
  Temp51 := pos('!D2', Temp52);
  if Temp51<>0 then begin
    delete(Arg4, Temp51, 3);
    insert(StripBackslash(NodeArea15), Arg4, Temp51);
  end;
  Temp52 := UpdateApmiApmo4(Arg4);
  Temp51 := pos('!D', Temp52);                                        { Locate the text in the string. }
  if Temp51<>0 then begin
    delete(Arg4, Temp51, 2);
    insert(StripBackslash(NodeArea17), Arg4, Temp51);
  end;
  TermKeysGetTermKeys27 := Arg4;
end;


function TermKeysGetTermKeys28(Arg4: TStr30): TStr30;
var
  ArgView4: byte absolute Arg4;

begin
  if PbSeArea81<>0 then begin
    TermKeysGetTermKeys28 := RepeatChar(46, ArgView4);
  end else begin
    TermKeysGetTermKeys28 := Arg4;
  end;
end;


function TermKeysGetTermKeys29(Arg4: TStr50): TStr50;
var
  ArgView4: byte absolute Arg4;

begin
  if SetuArea58<>0 then begin
    TermKeysGetTermKeys29 := RepeatChar(46, ArgView4);
  end else begin
    TermKeysGetTermKeys29 := Arg4;
  end;
end;


function TermKeysGetTermKeys16: word;

begin
  StartClock(6);                                                      { Mark the start of the interval. }
  CallArea5 := 0;
  CallArea6 := 1;
  while (ElapsedTicks(6)<100) and not GetScreSave do begin
    CallArea7 := 1;
    for CallArea6 := 1 to 100 do begin
      CallArea7 := CallArea7*2;
    end;
    inc(CallArea5, 1);
  end;
  if ScrArea3<7 then begin
    TermKeysGetTermKeys16 := CallArea5 div 5;
  end else begin
    TermKeysGetTermKeys16 := CallArea5*10 div 32;
  end;
end;


procedure TermKeysUpdateTermKeys11(Arg4: char);

begin
  UserArea95 := Arg4;
  case KeysArea29 of
    1..9, 12: begin
      SetTermEmul11(ord(Arg4));
    end;
    10, 11: begin
      PFields15(KeysArea2)^.f := Arg4;
      PFields16(KeysArea2)^.f := Arg4;
    end;
    13, 14: begin
      UserArea95 := Arg4;
    end;
  end;
end;


procedure TermKeysUpdateTermKeys22;

begin
  TermKeysUpdateTermKeys11(KeysArea11);
  if SessArea12 then begin
    WindowsUpdateWindows43(char(1), char(1), ScreenCols, char(ord(ScreenRows)-1), KeysArea11, 32);
  end else begin
    WindowsUpdateWindows43(char(1), char(1), ScreenCols, ScreenRows, KeysArea11, 32);
  end;
  UpdateOpCrt5(1, 1);
  if KeysArea29 in [1..9, 12] then begin
    RunTermEmul11(1, 1);
  end;
end;


procedure TermKeysUpdateTermKeys13;

begin
  StrUArea2 := KeysArea32+6789;
  for IemsArea2 := 14 to 21481 do begin
    mem[dseg: ofs(KeysArea31)+IemsArea2] := mem[dseg: ofs(KeysArea31)+IemsArea2] xor RunStrUtil(256);
  end;
end;


procedure TermKeysSetWrite(Arg4: byte);
var
  Temp47: TStr79;
  Temp53: TStr79;
  Num9: word;

begin
  if SetuArea61<>0 then begin
    if SetuArea62<>0 then begin
      if pos('.', KeysArea9)=0 then begin                             { Locate the text in the string. }
        Temp47 := KeysArea9+'.2CB';
      end else begin
        Temp47 := copy(KeysArea9, 1, pos('.', KeysArea9))+'2CB';
      end;
      assign(ImpoArea12, Temp47);
      erase(ImpoArea12);
      NodeArea7 := ioresult;
      if pos('.', KeysArea9)=0 then begin
        Temp53 := KeysArea9+'.CBK';
      end else begin
        Temp53 := copy(KeysArea9, 1, pos('.', KeysArea9))+'CBK';      { Locate the text in the string. }
      end;
      assign(ImpoArea12, Temp53);
      rename(ImpoArea12, Temp47);
      NodeArea7 := ioresult;
    end;
    if pos('.', KeysArea9)=0 then begin
      Temp47 := KeysArea9+'.CBK';
    end else begin
      Temp47 := copy(KeysArea9, 1, pos('.', KeysArea9))+'CBK';
    end;
    assign(ImpoArea12, Temp47);                                       { Associate the file with its DOS name. }
    erase(ImpoArea12);
    NodeArea7 := ioresult;
    assign(ImpoArea12, KeysArea9);
    rename(ImpoArea12, Temp47);
    NodeArea7 := ioresult;
  end;
  StarArea38 := KeysArea25;
  StarArea37 := KeysArea5;
  erase(StarArea44);
  NodeArea7 := ioresult;                                              { Check the file operation. }
  rewrite(StarArea44, 21482);
  if ioresult=0 then begin
    StarArea36 := SetuArea73;
    randomize;
    KeysArea32 := RunStrUtil(40000);
    if StarArea36<>0 then begin
      TermKeysUpdateTermKeys13;
    end;
    KeysArea31 := -1;
    for Num9 := 4 to 21481 do begin
      KeysArea31 := UpdateCrc32(mem[dseg: ofs(KeysArea31)+Num9], KeysArea31);
    end;
    {$I+}write(StarArea44View, KeysArea31); {$I-}
    if StarArea36<>0 then begin
      TermKeysUpdateTermKeys13;
    end;
    close(StarArea44);                                                { Release the file handle. }
    NodeArea7 := ioresult;
  end;
  if Arg4<>0 then begin
    TermKeysUpdateTermKeys19('Done', 1);
  end;
  if SetuArea82<>0 then begin
    CpuProbeUpdateCpuProbe19;
  end;
end;


function TermKeysSetClose2(var Arg5; Arg4: TStr79): boolean;
var
  Temp54: TByteArray128;
  Temp55: TStr79;
  Temp56: TFields3 absolute Temp54;

begin
  TermKeysSetClose2 := false;
  reset(text(Arg5));                                                  { Open an existing file. }
  NodeArea7 := ioresult;
  if NodeArea7<>0 then begin
    rewrite(text(Arg5));
    NodeArea7 := ioresult;
  end else begin
    NodeArea7 := 99;
    FileArea14 := ShowDialogs2('Capture file exists', 'Append', 'Overwrite', 'Cancel', 3, 1);
    if FileArea14=#3 then begin
      close(text(Arg5));
      NodeArea7 := ioresult;                                          { Check the file operation. }
      LastKey := 27;
      exit;
    end else begin
      if FileArea14=#1 then begin
        append(text(Arg5));
      end else begin
        Temp55 := ApmiApmoGetApmiApmo4(Arg4, 'BAK');
        assign(Temp56, Temp55);
        erase(Temp56);
        NodeArea7 := ioresult;                                        { Check the file operation. }
        assign(Temp56, Arg4);
        rename(Temp56, Temp55);
        NodeArea7 := ioresult;
        close(text(Arg5));
        NodeArea7 := ioresult;
        assign(text(Arg5), Arg4);
        rewrite(text(Arg5));
      end;
      NodeArea7 := ioresult;
    end;
  end;
  if NodeArea7=0 then begin
    TermKeysSetClose2 := true;
  end else if NodeArea7<>99 then begin
    TermKeysUpdateTermKeys19(FormatDialogsError(NodeArea7), 1);
  end;
end;


procedure SetCapture(Arg4: byte);
var
  Temp47: TStr79;
  Temp53: TStr79;
  Temp57: TByteArray256;
  Temp58: text absolute Temp57;
  Temp59: TFields3 absolute Temp57;

begin
  if EngArea14=0 then begin
    if (Arg4=0) or (Arg4<>0) and TermKeysGetTermKeys31(KeysArea10, 'Capture(PRN)', 2) then begin
      FidoArea9 := false;
      { Locate the text in the string. }
      if (KeysArea10='PRN') or (pos('LPT', KeysArea10)=1) then begin
        Temp47 := KeysArea10;
        assign(ScrArea25, Temp47);
        {$I+}settextbuf(ScrArea25, KeysArea42, 1024); {$I-}
        rewrite(ScrArea25);
        if ioresult=0 then begin
          FidoArea9 := true;
        end;
      end else begin
        Temp47 := FExpand(ExpandEnv(SetuArea93+KeysArea10)+'.CAP');
        assign(ScrArea25, Temp47);                                    { Associate the file with its DOS name. }
        {$I+}settextbuf(ScrArea25, KeysArea42, 1024); {$I-}
        if SetuArea68<>0 then begin
          Temp53 := ApmiApmoGetApmiApmo4(Temp47, 'BAK');
          assign(Temp58, Temp53);
          erase(Temp59);
          NodeArea7 := ioresult;
          assign(Temp58, Temp47);
          rename(Temp59, Temp53);
          NodeArea7 := ioresult;
          rewrite(ScrArea25);                                         { Start a new file. }
          if ioresult=0 then begin
            FidoArea9 := true;
          end;
        end else if SetuArea69<>0 then begin
          append(ScrArea25);
          if ioresult=0 then begin
            FidoArea9 := true;
          end else begin
            rewrite(ScrArea25);
            if ioresult=0 then begin                                  { Check the file operation. }
              FidoArea9 := true;
            end;
          end;
        end else begin
          FidoArea9 := TermKeysSetClose2(ScrArea25Value, Temp47);
        end;
      end;
      if FidoArea9 then begin
        writeln(ScrArea25, CentreText('Capture file opened '+MenuFmtGetMenuFmt6+' '+MenuFmtReadTime2, 40));
        { Finish the output line. }
        writeln(ScrArea25, RepeatChar(ord(CallArea16), 79)+#13#10);
        if ioresult=0 then begin
          EngArea14 := 1;
        end;
      end;
    end;
  end else begin
    writeln(ScrArea25, #13#10+RepeatChar(ord(CallArea16), 79)+#13#10);
    NodeArea7 := ioresult;
    close(ScrArea25);
    NodeArea7 := ioresult;                                            { Check the file operation. }
    EngArea14 := 0;
    TermKeysUpdateTermKeys19('Capture file closed', 1);
  end;
end;


function TermKeysGetTermKeys30(var Arg12; Arg3: TStr80; Arg5: byte; Arg4: TCharSet): word;
var
  Value15: byte;

begin
  if byte(Arg12)>75 then begin
    delete(string(Arg12), 76, 255);                                   { Remove characters from the string. }
  end;
  if Arg5 mod 2=0 then begin
    Value15 := 1;
  end else begin
    Value15 := 0;
  end;
  UpdateWindows;
  OpenWindow(CentreCol-1-1-Arg5 shr 1, ord(ScreenRows) shr 1-1, char(CentreCol+1+1+Arg5 shr 1-Value15), char(ord(
  ScreenRows) shr 1+1),
    UserArea31, UserArea32, 3, 1, HostArea11, ' '+Arg3+' ');
  { Check the keyboard input. }
  LastKey := WinPickGetWinPick22(2, 1, UserArea33, char(SetuArea20), Arg5, TStr80(Arg12), Arg4);
  if byte(Arg12)=0 then begin
    LastKey := 65535;
  end;
  TermKeysGetTermKeys30 := LastKey;
  LastKey := 0;
  CloseWindow;
  UpdateWindows2;
end;


function TermKeysGetTermKeys31(var Arg3; Arg6: TStr80; Arg4: byte): boolean;

begin
  UpdateWindows;
  if Arg4=0 then begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-30, ord(ScreenRows) shr 1-1, char(CentreCol+30), char(ord(ScreenRows) shr 1+1), UserArea31,
  UserArea32, 3, 1, HostArea11, Arg6);
  end else begin
    OpenWindow(CentreCol-8, ord(ScreenRows) shr 1-1, char(CentreCol+7), char(ord(ScreenRows) shr 1+1), UserArea31,
  UserArea32, 3, 1, HostArea11, Arg6);
  end;
  UserArea6 := 1;
  if Arg4=0 then begin
    SetuArea12 := GetTermEng3(2, 1, 57, TStr80(Arg3));
  end else if Arg4=1 then begin
    SetuArea12 := GetTermEng3(2, 1, 12, TStr80(Arg3));
  end else if Arg4=2 then begin
    SetuArea12 := WinPickGetWinPick22(4, 1, UserArea33, char(SetuArea20), 8, TStr80(Arg3), SetuArea-DgroArea121);
  end;
  UserArea6 := 0;
  CloseWindow;
  UpdateWindows2;
  if (SetuArea12=27) or (byte(Arg3)=0) then begin
    TermKeysGetTermKeys31 := false;
  end else begin
    TermKeysGetTermKeys31 := true;
  end;
  LastKey := 0;                                                       { Check the keyboard input. }
end;


procedure ClearLoad(Arg4: TStr8);
var
  ArgView4: byte absolute Arg4;

begin
  fillchar(PbSeArea410, 2000, 0);
  if ArgView4<>0 then begin
    KeysArea27 := Arg4;
    assign(PbSeArea417, PhonArea17+Arg4+'.KBD');                      { Associate the file with its DOS name. }
    reset(PbSeArea417, 2000);
    if ioresult=0 then begin
      read(PbSeArea417View2, PbSeArea410View);
      NodeArea7 := ioresult;
      close(PbSeArea417);
      NodeArea7 := ioresult;
    end else begin
      TermKeysUpdateTermKeys19('Could not load '+Arg4+'.KBD', 1);
      SetDialogs;
    end;
  end;
end;


procedure TermKeysUpdateTermKeys14;
var
  Temp2: TByteArray2;
  Num: word;
  Addr: pointer;
  Total2: longint;
  Num10: word absolute Temp2;

begin
  if KeysArea7=149 then begin
    StrUtilCopyData2(longint(StarArea), Temp2, Num);
    getmem(Addr, 354);                                                { Allocate the work area. }
    Total2 := -1;
    for SetuArea12 := 1 to 9 do begin
      CallArea4 := 350;
      move(mem[Num10: (SetuArea12-1)*(CallArea4+4)+Num], PByte(Addr)^, CallArea4+4);
      if (SetuArea12=1) and ((mem[seg(PByte(Addr)^): ofs(PFields17(Addr)^.f)]=84) and ((mem[seg(PByte(Addr)^): ofs(
  PFields18(Addr)^.f)]=75) and
    (mem[seg(PByte(Addr)^): ofs(PFields19(Addr)^.f)]=46))) then begin
        KeysArea7 := 133;
      end;
      if SetuArea12=8 then begin
        if PFields20(Addr)^.f xor 255<>Total2 then begin
          randomize;
          if KeysArea6=1 then begin
            KeysArea7 := 133;
          end;
        end else begin
          KeysArea7 := 150;
          KeysArea41 := 1;
        end;
      end;
      for CallArea4 := ofs(PByte(Addr)^) to ofs(PFields21(Addr)^.f) do begin
        Total2 := UpdateCrc32(mem[seg(PByte(Addr)^): CallArea4], Total2);
      end;
    end;
    freemem(Addr, 354);                                               { Return the work area to the heap. }
    if pos(GetStrUtil13('C«ËŒT˜m∑Æ≤Ä5', ptr(0, 123)), GetKeyTables(1, 0))<>0 then begin
      KeysArea7 := 133;
    end;
  end;
end;


function TermKeysSetReset4(Arg4: TStr79): boolean;
var
  Temp60: TByteArray256;
  Temp61: TByteArray1;
  Temp62: TStr80;
  Temp63: text absolute Temp60;

begin
  TermKeysSetReset4 := false;
  if HostArea21<>0 then begin
    if TermKeysFindTermKeys(Arg4) then begin
      assign(Temp63, SetuArea96View+Arg4);                            { Associate the file with its DOS name. }
    end else begin
      assign(Temp63, Arg4);
    end;
    reset(Temp63);
    if ioresult=0 then begin
      while not eof(Temp63) and not GetScreSave do begin
        readln(Temp63, Temp62);
        if pos('TONE', UpdateApmiApmo4(Temp62))=1 then begin
          ScanSoundQ(LeadingNumber(WordAt(Temp62, 2)), LeadingNumber(WordAt(Temp62, 3)) div 5);
        end else if pos('WAIT', UpdateApmiApmo4(Temp62))=1 then begin
          ScanSoundQ(32767, LeadingNumber(WordAt(Temp62, 2)) div 5);
        end;
      end;
      close(Temp63);                                                  { Release the file handle. }
      NodeArea7 := ioresult;
      WinPickUpdateWinPick20;
      TermKeysSetReset4 := true;
    end;
  end;
end;


procedure TermKeysUpdateTransfer(Arg4: byte);
var
  Letter: byte;
  Temp2: TByteArray1;
  Num: word;
  Value16: byte;

begin
  if SetuArea43<>0 then begin
    { Save the screen for the dialogue. }
    OpenWindow(1, 1, ScreenCols, ScreenRows, char(15), char(15), 0, 0, char(15), '');
    WindowsUpdateWindows43(char(1), char(1), ScreenCols, ScreenRows, char(15), 219);
    WriteAt(CentreCol-6, ord(ScreenRows) shr 1, ' S O U N D ');
    ScanMenuFmt(45);
    CloseWindow;
  end;
  if EngArea50 then begin
    case Arg4 of
      0: begin
        for Letter := 1 to 10 do begin
          ScanSoundQ(Letter*10+1000, 1);
        end;
        SoundQUpdateSoundQ19;
        SoundQUpdateSoundQ20;
      end;
      1: begin
        if not TermKeysSetReset4('CONNECT.SND') then begin
          for Letter := 1 to 10 do begin
            ScanSoundQ(Letter*20+1200, 1);
          end;
        end;
        SoundQUpdateSoundQ19;
        SoundQUpdateSoundQ20;
      end;
      2: begin
        Value16 := 0;
        if SetuArea45<>0 then begin
          TermKeysUpdateTermKeys18('Transfer complete, press any key');
        end else begin
          TermKeysUpdateTermKeys18('Transfer complete');
          Value16 := 1;
        end;
        StartClock(6);                                                { Mark the start of the interval. }
        repeat
          if not TermKeysSetReset4('TRANSFER.SND') then begin
            Num := 20;
            while Num>1 do begin
              RunSoundQ3(1200);
              UpdateOpCrt11(Num+10);
              SoundQUpdateSoundQ20;
              RunSoundQ3(1400);
              UpdateOpCrt11(Num+10);
              SoundQUpdateSoundQ20;
              RunSoundQ3(1000);
              UpdateOpCrt11(Num+10);
              SoundQUpdateSoundQ20;
              Num := Num-1;
            end;
          end;
        until (Value16<>0) or (GetScreSave or (ElapsedSecs(6)>60));
        WinPickUpdateWinPick20;
        SoundQUpdateSoundQ20;
        StartClock(6);                                                { Mark the start of the interval. }
        CloseWindow;
      end;
      3: begin
        if not TermKeysSetReset4('ABORT.SND') then begin
          RunSoundQ3(800);
          WaitTicks(30);
          RunSoundQ3(600);
          WaitTicks(30);
          SoundQUpdateSoundQ20;
        end;
      end;
      4: begin
        for Num := 1 to 12 do begin
          RunSoundQ3(1000);
          UpdateOpCrt11(40);
          RunSoundQ3(800);
          UpdateOpCrt11(40);
        end;
        SoundQUpdateSoundQ20;
      end;
    end;
  end;
end;


function TermKeysGetTermKeys19(Arg4: string): string;
var
  Temp51: byte;
  ArgView4: byte absolute Arg4;
  ArgView8: TByteArray256 absolute Arg4;

begin
  while pos('^', Arg4)<>0 do begin                                    { Locate the text in the string. }
    Temp51 := pos('^', Arg4);
    delete(Arg4, Temp51, 1);
    if (Temp51<=ArgView4) and (ArgView8[Temp51]>64) then begin
      ArgView8[Temp51] := ArgView8[Temp51]-64;
    end;
  end;
  TermKeysGetTermKeys19 := Arg4;
end;


function TermKeysGetTermKeys32(Arg4: string): string;
var
  Temp51: byte;
  Value11: TByteArray1;
  Temp52: string;
  ArgView4: byte absolute Arg4;
  Value17: byte absolute Temp52;
  Temp64: TByteArray256 absolute Temp52;

begin
  Temp51 := ArgView4;
  Temp52 := Arg4;
  while (Temp51>=1) and (Value17<255) do begin
    if Temp64[Temp51]<=31 then begin
      insert(chr(Temp64[Temp51]+64), Temp52, Temp51);                 { Insert the text at the requested position. }
      insert('^', Temp52, Temp51);
      delete(Temp52, Temp51+1+1, 1);
    end;
    dec(Temp51);
  end;
  TermKeysGetTermKeys32 := Temp52;
end;


function TermKeysGetTermKeys33(Arg4: string): string;
var
  Temp51: byte;
  Value11: TByteArray1;
  Temp52: string;
  Value18: byte absolute Temp52;
  ArgView8: byte absolute Arg4;
  ArgView: TCharArray256 absolute Arg4;

begin
  Value18 := 0;
  Temp51 := 1;
  while Temp51<=ArgView8 do begin
    if ArgView[Temp51]<>'^' then begin
      Temp52 := Temp52+ArgView[Temp51];
    end else begin
      Temp52 := Temp52+chr(ord(ArgView[Temp51+1])-64);
      inc(Temp51);
    end;
    inc(Temp51);
  end;
  TermKeysGetTermKeys33 := Temp52;
end;


procedure TermKeysUpdateTermKeys23(Arg4: byte);
var
  Letter: byte;
  Temp2: TByteArray1;
  Num: word;
  Value16: byte;

begin
  if KeysArea2<>nil then begin
    freemem(KeysArea2, 2004);                                         { Return the work area to the heap. }
    KeysArea2 := nil;
  end;
  if EmulArea2<>nil then begin
    freemem(EmulArea2, 2560);
    EmulArea2 := nil;
  end;
  AvtPrefix := 0;
  KeysArea30 := 0;
  with PView(@CnstArea9View[Arg4].a)^ do begin
    KeysArea29 := FieldValue;
    KeysArea11 := FieldCh;
    if EngArea13<>0 then begin
      SessArea12 := false;
    end else begin
      SessArea12 := FieldFlag;
    end;
    if UserArea75View[Arg4].a=1 then begin
      SetWinPick2(1);
    end else if UserArea75View[Arg4].a=2 then begin
      SetWinPick2(0);
    end;
    case KeysArea29 of
      1..9, 12: begin
        getmem(EmulArea2, 2560);                                      { Allocate the work area. }
        ProcessTermEmul2(ord(EmulArea21), ord(EmulArea20));
        KeysArea30 := UserArea74View[Arg4].a;
        case KeysArea29 of
          1: begin
            SetTermEmul10(0);
            SetTermEmul9;
            KeysArea4 := 1;
          end;
          2: begin
            SetTermEmul10(0);
            SetTermEmul9;
            KeysArea4 := 0;
          end;
          3: begin
            SetTermEmul10(1);
            KeysArea4 := 1;
            AvtPrefixView := 'AVT1, Terminate, (C) 1992,96 by Strathrory';
            AvtReply := 48;
          end;
          4: begin
            SetTermEmul10(0);
            KeysArea4 := 1;
            AvtPrefixView := 'AVT1, Terminate, (C) 1992,96 by Strathrory';
          end;
          5: begin
            SetTermEmul10(0);
            KeysArea4 := 0;
            AvtPrefixView := 'AVT1, Terminate, (C) 1992,96 by Strathrory';
          end;
          6: begin
            SetTermEmul10(1);
            KeysArea4 := 0;
            AvtPrefixView := 'AVT1, Terminate, (C) 1992,96 by Strathrory';
            AvtReply := 48;
          end;
          7: begin
            SetTermEmul10(1);
            EmulArea25 := 0;
            AvtPrefixView := 'AVT1, Terminate, (C) 1992,96 by Strathrory';
            AvtReply := 48;
          end;
          8: begin
            SetTermEmul10(0);
            EmulArea25 := 0;
            AvtPrefixView := 'AVT1, Terminate, (C) 1992,96 by Strathrory';
          end;
          9: begin
            DispatchTermEmul3(4);
            SetTermEmul9;
            EmulArea22 := true;
            EmulArea23 := 1;
            EmulArea24 := 0;
            DialArea := false;
          end;
          12: begin
            DispatchTermEmul3(0);
          end;
        end;
        SetTermEmul11(ord(KeysArea11));
        EmulArea24 := FieldValue2;
        EmulArea := FieldValue3;
        EngArea31 := FieldFlag2;
        EngArea32 := FieldFlag3;
        KeysArea28 := 255;
        if CnstArea95View[Arg4].a<>0 then begin
          KeysArea28 := 127;
        end;
        EmulArea23 := FieldValue4;
        DialArea := FieldFlag4;
      end;
      10, 11: begin
        EngArea32 := FieldFlag3;
        if FieldWord=0 then begin
          Num := PbSeArea5;
        end else begin
          Num := FieldWord;
        end;
        Value16 := ProtoMsgGetProtoMsg11(Num);
        if Value16<=1 then begin
          Letter := 1;
        end else begin
          Letter := Value16-1-1;
        end;
        case KeysArea29 of
          10: begin
            KeysArea2 := new(PObjectView, InitCommObj(0, Letter));
          end;
          11: begin
            KeysArea2 := new(PObjectView, InitCommObj(1, Letter));
          end;
        end;
        PFields15(KeysArea2)^.f := KeysArea11;
        PFields16(KeysArea2)^.f := KeysArea11;
        PFields25(KeysArea2)^.f := FieldValue5;
        PFields26(KeysArea2)^.f := FieldValue2;
        PFields17(KeysArea2)^.f := FieldValue3;
        PFields27(KeysArea2)^.f := FieldValue6;
        PFields28(KeysArea2)^.f := FieldValue7;
        PFields29(KeysArea2)^.f := FieldValue8;
        if FieldValue9=0 then begin
          PFields30(KeysArea2)^.f := ProtoMsgGetProtoMsg13;
        end else begin
          PFields30(KeysArea2)^.f := FieldValue9;
        end;
      end;
      13, 14: begin
        UserArea95 := KeysArea11;
      end;
    end;
  end;
  UpdateTermEng;
  DialogsUpdateDialogs17;
end;


procedure TermKeysUpdateConvert(Arg4: string);
var
  Temp51: byte;
  Value11: byte;
  ArgView4: byte absolute Arg4;
  ArgView8: TCharArray256 absolute Arg4;

begin
  StartupClearStart;
  randomize;
  if (random(4)=2) and ((KeysArea41=2) and (SetuArea10=187)) then begin
    DgroArea166 := 1;
  end;
  CallArea4 := 7;
  if CallArea4+6<ElapsedSecs(1) then begin
    StarArea16 := 0;
    KeysArea6 := random(3)+7;
  end;
  if pos('/HOST', Arg4)<>0 then begin                                 { Locate the text in the string. }
    ArgView4 := 0;
    UpdateHostMail2;
  end else if pos('/SCRIPT', Arg4)<>0 then begin
    Temp51 := pos('/SCRIPT', Arg4);
    delete(Arg4, 1, Temp51+7);
    ScriptUIGetRun(WordAt(Arg4, 1), TrimLeft(SkipWord(Arg4, 1)));
    ArgView4 := 0;
  end else if pos('/POINT', Arg4)<>0 then begin
    WaitTicks(200);
    FlushInBuffer(longint(EngArea8));
    ArgView4 := 0;
    FidoMailUpdateFidoMail18(0, '', 0);
    LastKey := 65535;                                                 { Check the keyboard input. }
  end else if pos('/BOSS', Arg4)<>0 then begin
    CallArea4 := pos('/BOSS', Arg4)+5;
    SetuArea12 := 0;
    if (ArgView8[CallArea4]=':') and (ArgView8[CallArea4+1] in ['0'..'8']) then begin
      SetuArea12 := LeadingNumber(ArgView8[CallArea4+1]);
      if (SetuArea12<0) or (SetuArea12>8) then begin
        SetuArea12 := 1;
      end;
    end;
    if SetuArea12=0 then begin
      CallArea4 := 0;
      for CallArea4 := 1 to 8 do begin
        if (PbSeArea375View[CallArea4].a<>0) and HostArea42View[CallArea4].a then begin
          inc(CallArea4);
        end;
      end;
      if (CallArea4=0) or (CallArea4=1) and (KeysArea40<>0) then begin
        SetuArea12 := 1;
      end;
    end;
    ArgView4 := 0;
    WaitTicks(200);
    FlushInBuffer(longint(EngArea8));
    FidoMailUpdateFidoMail18(1, '', SetuArea12);
    LastKey := 65535;                                                 { Check the keyboard input. }
  end else if pos('/CALL:', Arg4)<>0 then begin
    FidoMailUpdateFidoMail18(1, ReplaceChars(TrimRight(copy(Arg4, pos('/CALL:', Arg4)+6, 255)), [32], 95), 0);
    ArgView4 := 0;
    LastKey := 65535;
  end else if pos('/COMPILE ', Arg4)<>0 then begin
    NodeListUpdateNodeList3(1);
    ArgView4 := 0;
    LastKey := 65535;
  end else if pos('/DIAL:', Arg4)<>0 then begin
    PhoneUISetSize;
    if FidoArea8<>0 then begin
      Temp51 := pos('/DIAL:', Arg4);                                  { Locate the text in the string. }
      Value11 := pos('/', copy(Arg4, Temp51+6, 255))-1;
      if Value11=0 then begin
        Value11 := 255;
      end;
      UserProfUpdateUserProf4(copy(Arg4, Temp51+6, Value11));
      UserProfUpdateUserProf15(1);
    end;
  end else if (pos('/FAX', Arg4)<>0) or ((pos('/CONVERT', Arg4)<>0) or (pos('/PRINT', Arg4)<>0)) then begin
    FaxRecvAllocBufferReceive(Arg4);
    LastKey := 65535;                                                 { Check the keyboard input. }
  end else begin
    if not SessArea12 then begin
      TermKeysUpdateTermKeys19('Press Alt-Z for help', 0);
    end;
    if SetuArea50<>0 then begin
      UserProfUpdateUserProf15(-1);
    end;
  end;
end;


procedure TermKeysUpdateKey3;

begin
  KeysArea13 := 0;
  LastKey := 0;                                                       { Check the keyboard input. }
  repeat
    while TermEngGetTermEng9(HostArea7) do begin
      EngArea47(ord(HostArea7));
    end;
    while (CompArea4(EngArea8)=0) and (not GetMouseDrv3 and not GetScreSave) do begin
      StartClock(2);
      OpenWindow(1, ord(ScreenRows), ScreenCols, ScreenRows, char(0), char(0), 0, 0, char(0), '');
      RunWindows4;
      while (CompArea4(EngArea8)=0) and (not GetScreSave and (word(SetuArea24)>=ElapsedSecs(2))) do begin
        UserArea95 := EngArea48;
        WriteAt(1, 1, PadRight('Pause: sending '''+SetuArea25+''' in '+NumberField(word(SetuArea24)-ElapsedSecs(2), 3)+
    ' seconds, press any key to abort', ord(ScreenCols)));
        WaitTicks(100);
      end;
      CloseWindow;
      if not GetScreSave and (CompArea4(EngArea8)=0) then begin
        TermEngWriteWrite10(SetuArea25, 0);
      end;
    end;
  until GetScreSave;
  LastKey := ScreSaveGetScreSave;                                     { Check the keyboard input. }
  LastKey := 0;
  KeysArea13 := 0;
  StartClock(6);
end;


function TermKeysGetTermKeys34(Arg4: byte): TStr5;

begin
  case Arg4 of
    1: begin
      TermKeysGetTermKeys34 := 'Yes';
    end;
    2: begin
      TermKeysGetTermKeys34 := 'Ask';
    end;
  else
    TermKeysGetTermKeys34 := 'No ';
  end;
end;


function GetLine(Arg4: word): TStr30;
var
  Temp65: TStr25;
  Value19: byte;

begin
  Temp65 := TrimRight(' '+PbSeArea131);
  Value19 := pos('@LINE', UpdateApmiApmo4(Temp65));                   { Locate the text in the string. }
  if Value19<>0 then begin
    delete(Temp65, Value19, 5);
    if Arg4<>0 then begin
      insert(LongStr(Arg4), Temp65, Value19);
    end;
  end;
  GetLine := Temp65;
end;


procedure TermKeysCloseClose;

begin
  if EngArea14<>0 then begin
    close(ScrArea25);                                                 { Release the file handle. }
    NodeArea7 := ioresult;
    KeysArea14 := 1;
  end else begin
    KeysArea14 := 0;
  end;
  if KeysArea12<>0 then begin
    close(EngArea53);
    NodeArea7 := ioresult;
    KeysArea15 := 1;
  end else begin
    KeysArea15 := 0;
  end;
end;


procedure TermKeysUpdateError;

begin
  if KeysArea14<>0 then begin
    EngArea14 := CreateTermKeys(ScrArea25Value);
    if EngArea14=0 then begin
      TermKeysUpdateTermKeys19('Error reopening capture file', 1);
    end;
  end;
  if KeysArea15<>0 then begin
    KeysArea12 := CreateTermKeys(EngArea53Value);
    if KeysArea12=0 then begin
      TermKeysUpdateTermKeys19('Error reopening log file', 1);
    end;
  end;
end;


procedure TermKeysUpdateTermKeys16(Arg12: byte; Arg2: byte; Arg5: TStr1; Arg4: TStr80);
var
  Value20: byte;
  Letter3: char;

begin
  Letter3 := UserArea95;
  WriteColourAt(Arg12, Arg2, UserArea32, Arg4);                       { Display the text with its screen attribute. }
  Value20 := pos(UpdateApmiApmo4(Arg5), UpdateApmiApmo4(Arg4));
  if Value20>0 then begin
    PutCellAttr(Arg12+Value20-1, Arg2, ModeArea39);
  end;
  UserArea95 := Letter3;
end;


procedure TermKeysUpdateSelect2(var Arg4);
var
  Letter: char;
  Temp2: TByteArray1;
  Temp66: TByteArray102;
  Temp67: TByteArray102;
  Temp68: TStr50 absolute Temp67;
  Temp69: TFields33 absolute Temp67;
  Temp70: TStr50 absolute Temp66;
  Temp71: TFields33 absolute Temp66;
  Temp72: TItems3 absolute Temp67;

begin
  Temp68 := StrUtilGetStrUtil42(TStr50(Arg4));
  Temp69.f := TStr50(Arg4);
  Temp70 := UpdateApmiApmo4(TStr50(Arg4));
  Temp71.f := UpdateApmiApmo3(TStr50(Arg4));
  Letter := ShowDialogs5('Select name style, ESC to edit                  ', Temp68, Temp69.f, Temp70, Temp71.f, 0, 1);
  if Letter>#0 then begin
    TStr50(Arg4) := Temp72[ord(Letter)];
  end else begin
    byte(Arg4) := 0;
  end;
end;


function TermKeysGetTermKeys35: longint;

begin
  if SetuArea10<>187 then begin
    TermKeysGetTermKeys35 := 0;
  end else begin
    TermKeysGetTermKeys35 := StartupGetStartup5(VideHelpGetVideHelp(KeysArea)+VideHelpGetVideHelp(EngArea)+GetKeyTables(1,
  1)+GetKeyTables(2, 1)+GetKeyTables(3, 1)+GetKeyTables(4,
    1));
  end;
end;


procedure TermKeysUpdateTermKeys17;
var
  Total12: TStr9;
  Temp43: TByteArray6;

begin
  if SetuArea10=187 then begin
    Total12 := '+'+VideHelpGetVideHelp(TermKeysGetTermKeys35);
  end else begin
    Total12 := '-';
  end;
  PutString(EngArea8, 'T001;'+ZeroPad(word(StarArea11), 2)+';'+Total12+';'+KeysArea5);
  TermEngClearBuffer;
end;


procedure TermKeysUpdateDirectory(Arg6: string; Arg4: byte);
var
  Temp51: TByteArray1;
  Temp73: TStr6;
  Temp74: TByteArray1;
  Temp75: TStr128;
  Num11: word;
  Idx: integer;
  Temp76: TByteArray4;
  Num12: word;
  Num13: word;
  Temp77: TByteArray6;
  Num14: word;
  Temp78: string;
  ArgView10: byte absolute Arg6;
  Value21: byte absolute Temp78;
  Value22: byte absolute Temp75;
  Temp79: TByteArray8 absolute Num13;
  Temp80: TByteArray8 absolute Num14;

begin
  Temp73 := 'PROMPT';
  if ArgView10<>0 then begin
    if not ChangeFaxTabl(Arg6) then begin
      TermKeysUpdateTermKeys19('Could not change to directory', 1);
    end;
  end else begin
    ChangeFaxTabl(FileArea12);
  end;
  CostCompUpdateCostComp3(Num13);
  if Num13<>0 then begin
    Temp78 := GetEnv(Temp73);
    Temp75 := Temp78+'[TE] ';
    Num11 := Num12;
    if Value21<Value22 then begin
      inc(Num11, Value22-Value21);
    end;
    CostCompClearCostComp(Num14, Num11);
    if Num14<>0 then begin
      CostCompClearCostComp2(Temp79, Temp80);
      Temp78 := paramstr(0);
      if not CostCompClearCostComp3(Temp80, Temp73, Temp75) then begin
        exit;
      end;
      if not CostCompGetCostComp4(Temp80, Temp78) then begin
      end;
      CostCompUpdateCostComp5(Temp80);
      if RunExternalProgram('', '', Arg4, 0, 1) then begin
      end;
      CostCompUpdateCostComp5(Temp79);
      if Idx>=0 then begin
        CostCompUpdateCostComp4(Num14);
      end;
    end;
  end;
end;


procedure UpdateKeyboard;

begin
  CallArea4 := ShowDialogs('Select keyboard action               ', 'Edit current keyboard ('+KeysArea27+'.KBD)',
    'Load new keyboard', 0, 1);
  if CallArea4=1 then begin
    UpdateTextEdit(KeysArea27, 0, 0);
  end else if CallArea4=2 then begin
    TermScrUpdateTermScr9;
  end;
end;


function TermKeysGetTermKeys36: word;
var
  Total: longint;
  Total12: longint;
  Num2: word absolute Total;

begin
  Total := KeysArea25;
  Total12 := KeysArea33;
  Total := Total-Total12;
  if Total<0 then begin
    Total := 22;
  end;
  TermKeysGetTermKeys36 := Num2;
end;

end.
