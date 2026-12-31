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
function TermKeysGetTermKeys26(Arg5: TByteArray8; Arg4: TByteArray8): boolean;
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
procedure TermKeysUpdateTermKeys24(var Arg4);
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

{ Write "Access password". }
function TermKeysGetTermKeys22(Arg4: byte): boolean;
var
  Temp: TStr16;  { ShowDialogsPassword result }

begin
  TermKeysGetTermKeys22 := true;
  if (CnstArea71View[Arg4].a=0) or (SetuArea10<>187) then begin
    exit;
  end;
  Temp := ShowDialogsPassword(' Access password ');
  if Temp<>GetStrUtil13(CnstArea71View2[Arg4], pointer(542323)) then begin
    TermKeysUpdateTermKeys19('Contact your Administrator/Supervisor', 1);
    TermKeysGetTermKeys22 := false;
  end;
  LastKey := 0;                                                       { Check the keyboard input. }
end;


{ Update Letter, KeysArea7, IemsArea2 and call randomize. }
procedure TermKeysUpdateTermKeys4;
var
  Letter: byte;  { random result }

begin
  randomize;
  Letter := random(3);
  if (KeysArea7=0) and ((Letter=1) and ((KeysArea23-KeysArea31>1) and ((KeysArea39<>2) and (ElapsedSecs(5)>10)))) then
  begin
    KeysArea7 := 1;
    IemsArea2 := 1000;
    if (KeysArea>0) and (IemsArea2+2906>KeysArea) then begin
      KeysArea39 := 2;
    end;
  end;
end;


{ Call ReadTimeTermKeys. }
procedure TermKeysUpdateTermKeys5;

begin
  if SetuArea10=187 then begin
    PbFiArea2 := StrUtilCopyText7(TrimRight(GetKeyTables(1, 1)));
  end else if StarArea12 in [1..2] then begin
    PbFiArea2 := TermKeysGetTermKeys23+'/'+StrUtilCopyText7(ReplaceChars(GetStrUtil13(KeysArea37, ptr(0, 666)), [32],
  95));
  end else if KeysArea31+21<KeysArea23 then begin
    PbFiArea2 := 'Expired_'+LongStr(KeysArea23-KeysArea31)+'_days_'+StrUtilCopyText7(ReplaceChars(GetStrUtil13(KeysArea37,
  ptr(0, 666)), [32], 95));
  end else begin
    PbFiArea2 := LongStr(KeysArea31+21-KeysArea23)+'_days_left_'+StrUtilCopyText7(ReplaceChars(GetStrUtil13(KeysArea37,
  ptr(0, 666)), [32], 95));
  end;
  if StarArea10<>0 then begin
    ReadTimeTermKeys;
  end;
end;


{ Dispatch on StarArea12. }
function TermKeysGetTermKeys23: TStr20;

begin
  if SetuArea10=187 then begin
    TermKeysGetTermKeys23 := GetStrUtil14('Øç'#15'æå'#22#23'ª™ˇ ì', 9710, -1161939719);
  end else begin
    case StarArea12 of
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


{ Dispatch on Letter and call randomize, ReplaceChars. }
function TermKeysGetTermKeys5(Arg4: byte): string;
var
  Letter: byte;  { random result }
  Total: TStr10;  { TrimChars result }

begin
  Total := TrimChars(FidoArea15, [32]);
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
      TermKeysGetTermKeys5 := '{'+StrUtilCopyText7(PbFiArea2)+','+StrUtilCopyText7(Total)+',+'+StrUtilCopyText7(
  ReplaceChars(TrimRight(GetKeyTables(1, 1)),
    [32], 95))+'}{}';
    end else if StarArea12 in [1..2] then begin
      TermKeysGetTermKeys5 := '{'+StrUtilCopyText7(PbFiArea2)+','+StrUtilCopyText7(Total)+','+TermKeysGetTermKeys23+'_'+
  StrUtilCopyText7(ReplaceChars(GetStrUtil13(KeysArea37,
    ptr(0, 666)), [32], 95))+'}{}';
    end else if KeysArea31+21<KeysArea23 then begin
      TermKeysGetTermKeys5 := '{'+StrUtilCopyText7(PbFiArea2)+','+StrUtilCopyText7(Total)+',Expired_'+LongStr(
  KeysArea23-KeysArea31)+'_days_'+StrUtilCopyText7(
    ReplaceChars(GetStrUtil13(KeysArea37, ptr(0, 666)), [32], 95))+'}{}';
    end else begin
      TermKeysGetTermKeys5 := '{'+StrUtilCopyText7(PbFiArea2)+','+StrUtilCopyText7(Total)+','+LongStr(KeysArea31+
  21-KeysArea23)+'_days_left_'+StrUtilCopyText7(
    ReplaceChars(GetStrUtil13(KeysArea37, ptr(0, 666)), [32], 95))+'}{}';
    end;
  end else if SetuArea10=187 then begin
    TermKeysGetTermKeys5 := PbFiArea2+','+Total+','+TrimRight(GetKeyTables(1, 1))+','+PbSeArea353+',Registered';
  end else if StarArea12 in [1..2] then begin
    TermKeysGetTermKeys5 := PbFiArea2+','+Total+','+TermKeysGetTermKeys23+','+GetStrUtil13(KeysArea37, ptr(0, 666));
  end else if KeysArea31+21<KeysArea23 then begin
    TermKeysGetTermKeys5 := PbFiArea2+','+Total+','+ImpoArea9+','+PbSeArea353+',Expired_'+LongStr(KeysArea23-KeysArea31)+
  '_days_'+GetStrUtil13(KeysArea37,
    ptr(0, 666));
  end else begin
    TermKeysGetTermKeys5 := PbFiArea2+','+Total+','+ImpoArea9+','+PbSeArea353+','+LongStr(KeysArea31+21-KeysArea23)+
  '_days_left_'+GetStrUtil13(KeysArea37,
    ptr(0, 666));
  end;
  if StarArea10<>0 then begin
    ReadTimeTermKeys;
  end;
end;


{ Update CallArea5, CallArea6. }
procedure TermKeysUpdateTermKeys6;

begin
  CallArea5 := meml[0: $4];
  CallArea6 := meml[0: $C];
  inc(KeysArea32);
end;


{ Call GetTime and GetDate. }
procedure ReadTimeTermKeys;

begin
  GetTime(CallArea4, UserArea12, PbFiArea, IemsArea2);                { Read the system clock. }
  GetDate(CallArea4, UserArea12, PbFiArea, IemsArea2);
  inc(CallArea4);
  if CallArea4=1001 then begin
    FidoArea18 := TermEngGetTermEng9(InfoArea4);
  end;
  ReadTimeTermKeys;
end;


{ Use interrupt 03h. }
function TermKeysGetTermKeys6: byte;
var
  Temp2: TByteArray1;  { temp2 }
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


{ Update ScrArea3, Temp26.f, Total and call StartClock. }
procedure TermKeysSetReset(var Arg9; Arg11: longint; Arg7: word; Arg2: longint; Arg3: word; Arg6: longint; Arg4: word);
var
  Total2: real;  { total2 }
  Total: real;  { copied from 1485845.781665802 }
  Temp: real;  { temp }
  Temp3: real;  { copied from 235845.7666633129 }
  Temp4: real;  { copied from 44545.78166627884 }
  Total3: longint;  { UpdateCrc32 result }
  Temp5: real;  { temp5 }
  Temp6: real;  { temp6 }
  Temp7: real;  { temp7 }
  Temp8: real;  { temp8 }
  Temp9: real;  { temp9 }
  Temp10: real;  { temp10 }
  Value: byte;
  Temp11: TByteArray1;  { temp11 }
  Temp12: real;  { temp12 }
  Total4: real;  { total4 }
  Temp13: real;  { temp13 }
  Temp14: real;  { temp14 }
  Temp15: real;  { temp15 }
  Temp16: real;  { random result }
  Temp17: real;  { temp17 }
  Temp18: real;  { temp18 }
  Temp19: real;  { temp19 }
  Temp20: real;  { temp20 }
  Temp21: real;  { temp21 }
  Temp22: real;  { temp22 }
  Temp23: real;  { temp23 }
  Temp24: TByteArray1;  { temp24 }
  Temp25: TStr50;  { GetStrUtil14 result }
  Value2: byte;
  Num2: longint absolute Total2;
  Temp26: TFields2 absolute Total2;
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
  ScrArea3 := 1;
  StartClock(1);                                                      { Mark the start of the interval. }
  Num2 := -1610612588;
  Temp26.f := 8898;
  Total := Total2;
  Temp := Total2;
  Temp3 := Total2;
  Temp4 := Total2;
  Temp5 := Total2;
  Temp6 := Total2;
  Temp7 := Total2;
  Temp9 := Total2;
  Temp10 := Total2;
  Temp12 := Total2;
  Total4 := Total2;
  Temp14 := Total2;
  Temp15 := Total2;
  Temp15 := Total2;
  Temp16 := Total2;
  Temp18 := Total2;
  Temp19 := Total2;
  Temp20 := Total2;
  Temp22 := Total2;
  Temp23 := Total2;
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
  FaxArea12 := chr(194);
  { Associate the file with its DOS name. }
  assign(TFields3(Arg9), StarArea18+GetStrUtil13(#11#5'˘', ptr(0, 1932)));
  SetFAttr(byte(Arg9), 32);
  reset(TFields3(Arg9), 1);
  if ioresult<>0 then begin
    assign(TFields3(Arg9), StarArea18+GetStrUtil13('^Uy', ptr(0, 1931)));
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
  Total := 1485845.781665802*Total2*2313.412000000477*Temp;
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
  Temp4 := 44545.78166627884/Temp3*Total+Temp;
  if Total2+Temp21<=Temp3 then begin
    Temp6 := Temp3+Temp4;
  end else begin
    Total := Total*Temp3-Temp17+ArgView;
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
  Temp18 := KeysArea23;
  Temp25 := GetStrUtil14('˜î''Ì(Ë◊K8¶,Që„'#6'j;¸'#27'ï¢z©8ËR#H'#127'1Æ)7o'#8'µT?fT'#16'·øw’ú7ˇT®%7u9Â≈'#5'’?k§È', 77549,
    -1161914849);
  CallArea5 := 0;
  {$I+}CallArea5 := filesize(TFields3(Arg9))-1; {$I-}                 { Get the file length in records. }
  FileArea19 := chr(6);
  FidoArea18 := false;
  Value := 0;
  Temp25 := GetStrUtil14('Á¬07∫îO≤'#17'''O)˚›z»†º“Ö'#17'=‹§É€'#29'ûﬂ:Ö''ÎπØAV~⁄∂.¶√£∑'#22'π'#14'mÕ\Ò'#7'ª|˝R0Çpå 1e',
  9340,
    -1161912801)+LongStr(ElapsedSecs(1))+' '+GetStrUtil14(#16'Å''§@⁄µbv¢', 27248, -1161940885);
  WinPArea18 := false;
  WindowsUpdateWindows43(char(15), char(8), char(65), char(8), char(13), 220);
  WindowsUpdateWindows43(char(15), char(9), char(65), char(11), char(5), 176);
  WindowsUpdateWindows43(char(15), char(12), char(65), char(12), char(13), 223);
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
        WindowsUpdateWindows43(char(15), char(9), char(65), char(11), char(5), 176);
        Value := 1;
      end;
      WindowsUpdateWindows43(char(15), char(9), char(Value+14), char(11), char(5), 177);
    end;
    if CallArea5>27875 then begin
      {$I+}seek(TFields3(Arg9), CallArea5); {$I-}
      {$I+}read(TFields4(Arg9), InfoArea4); {$I-}
    end else begin
      UpdateOpCrt11(1);
    end;
    Temp20 := ord(InfoArea4)*25+Temp20;
    dec(CallArea5, 1);
    if FileArea19 in [#6] then begin
      if ReleaseInfoView[ord(FileArea19)]=InfoArea4 then begin
        dec(FileArea19);
      end;
    end else if ReleaseInfoView[ord(FileArea19)]=InfoArea4 then begin
      dec(FileArea19);
    end else begin
      FileArea19 := chr(6);
    end;
    Total3 := UpdateCrc32(ord(InfoArea4), Total3);
  until ((FileArea19=#0) or ((pointer(CallArea5)=nil) or FidoArea18)) and ((Temp12<553745.5609998703) and ((
    Total4>7823.465999998152) and ((Temp14<587863.1730003357) and ((Temp17<575498.5450000763) and (
    Temp15>2213.4939999990165)))));
  WinPArea18 := true;
  CloseWindow;
  UserArea76 := chr(7);
  UpdateOpCrt10;
  ScrArea3 := 0;
end;


{ Update UserArea76, ImpoArea, FaxArea12 and call OpenWindow. }
procedure TermKeysSetReset2(var Arg4);

begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-20, ord(ScreenRows) shr 1-1, char(CentreCol+20), char(ord(ScreenRows) shr 1+1), UserArea26,
  UserArea28, 3, 1, UserArea27,
    ' Please wait ');
  RunWindows4;
  UserArea76 := UserArea28;
  WaitTicks(100);
  ImpoArea := false;
  FaxArea12 := chr(194);
  assign(TFields3(Arg4), StarArea18+GetStrUtil13(#11#5'˘', ptr(0, 1932)));
  SetFAttr(byte(Arg4), 32);
  reset(TFields3(Arg4), 1);
  if ioresult<>0 then begin                                           { Check the file operation. }
    assign(TFields3(Arg4), StarArea18+GetStrUtil13('^Uy', ptr(0, 1931)));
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
  FileArea19 := chr(6);
  FidoArea18 := false;
  repeat
    if CallArea5 mod 90=0 then begin
      {$I+}write(StdOutput, chr(254)); {$I-}
    end;
    {$I+}seek(TFields3(Arg4), CallArea5); {$I-}
    {$I+}read(TFields4(Arg4), InfoArea4); {$I-}
    dec(CallArea5, 1);
    if FileArea19 in [#6] then begin
      if ReleaseOrderView[ord(FileArea19)]=InfoArea4 then begin
        dec(FileArea19);
      end;
    end else if ReleaseOrderView[ord(FileArea19)]=InfoArea4 then begin
      dec(FileArea19);
    end else begin
      FileArea19 := chr(6);
    end;
  until (FileArea19=#0) or ((pointer(CallArea5)=nil) or FidoArea18);
  CloseWindow;
end;


{ Call UpdateOpCrt10 and RunWindows3. }
procedure TermKeysWriteTermKeys;

begin
  OpCrArea12 := 0;
  UpdateOpCrt10;
  RunWindows3;
  {$I+}writeln(StdOutput, GetStrUtil14('L{ña'#0#10'Â.‹Ä€ÍD≤oŒ˘‚s YàÂy@Ùée¡ú˛÷)P¨z66]'#7, 79546, -1161929408)); {$I-}
  {$I+}writeln(StdOutput, GetStrUtil14(
    #9'⁄p$Ó'#11'y… ¡íÍ'#18#4#26'Ω†'#17'ø —ﬁ'#11'y`ü$'#13'ît_B>'#19'ÖsM'#12'?nÇ∆Uﬁy'#19''#9, 74805, -1161907763)); {$I-}
end;


{ Associate a path with Temp34. }
procedure TermKeysSetClose3;
var
  Temp2: TByteArray2;  { argument to GetTime }
  Letter2: TByteArray1;  { letter2 }
  Num: byte;
  Total2: TByteArray2;  { total2 }
  Addr: TByteArray2;  { argument to GetTime }
  Temp33: TByteArray128;  { argument to SetFAttr }
  Temp34: TFields3 absolute Temp33;  { file used by TermKeysSetClose3 }

begin
  GetTime(Temp2, Num, Total2, Addr);                                  { Read the system clock. }
  if Num in [1..30, 40..60] then begin
    exit;
  end;
  assign(Temp34, StarArea18+GetStrUtil13('Iõâ', ptr(0, 1928)));
  SetFAttr(Temp33, 32);
  rewrite(Temp34, 128);
  close(Temp34);
  TermKeysWriteTermKeys;
  halt(254);
end;


{ Associate a path with Temp36. }
procedure TermKeysSetClose4;
var
  Temp35: TByteArray128;  { argument to SetFAttr }
  Temp36: TFields3 absolute Temp35;  { file used by TermKeysSetClose4 }

begin
  DgroArea297 := 1;
  assign(Temp36, StarArea18+GetStrUtil13('Iõâ', ptr(0, 1928)));       { Associate the file with its DOS name. }
  SetFAttr(Temp35, 32);
  rewrite(Temp36, 128);
  close(Temp36);
  TermKeysWriteTermKeys;
  halt(255);
end;


{ Set the result to false or true. }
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


{ Update Temp37, CallArea5 and call FindFirst. }
function TermKeysGetTermKeys24(Arg4: byte): string;
var
  Letter: TByteArray1;  { letter }
  Temp37: TStr128;  { TrimChars result }
  Temp22: TStr13;  { argument to copy }
  Temp38: TByteArray4;  { temp38 }
  Total11: longint;  { total11 }
  Temp39: TByteArray22;  { argument to FindFirst }
  Temp40: TByteArray4;  { temp40 }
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
        val(copy(Temp22, Value4-1-1, 255), CallArea6, ProtArea4);     { Read the number and return the error position. }
        if ProtArea4=0 then begin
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


{ Update Temp7, KeysArea19, KeysArea20 and call delete. }
function TermKeysGetTermKeys25(var Arg5: openstring; Arg4: word): byte;
var
  Temp7: TStr50;  { TrimRight result }
  Value5: byte;
  Value6: byte;
  Value7: byte absolute Temp7;
  Temp41: TByteArray51 absolute Temp7;

begin
  TermKeysGetTermKeys25 := 0;
  Temp7 := TrimRight(Arg5);
  KeysArea19 := LongStr(Arg4);
  KeysArea20 := '0';
  KeysArea21 := '0';
  KeysArea22 := '0';
  KeysArea14 := 0;
  KeysArea15 := KeysArea19;
  KeysArea16 := '0';
  KeysArea17 := '0';
  KeysArea18 := '0';
  FidoArea18 := true;
  for Value5 := 1 to Value7 do begin
    if not (Temp41[Value5] in [42, 46..58]) then begin
      FidoArea18 := false;
    end;
  end;
  if FidoArea18 then begin
    Value5 := pos(':', Temp7);                                        { Locate the text in the string. }
    if Value5>pos('/', Temp7) then begin
      FidoArea18 := false;
    end else begin
      if Value5<>0 then begin
        KeysArea19 := copy(Temp7, 1, Value5-1);
      end;
      delete(Temp7, 1, Value5);
      Value5 := pos('/', Temp7);
      if Value5<>0 then begin
        KeysArea20 := copy(Temp7, 1, Value5-1);                       { Extract the required part of the string. }
      end else begin
        KeysArea20 := LongStr(CnstArea21View[FidoArea37].a);
      end;
      if KeysArea20Value=0 then begin
        KeysArea20 := '*';
      end;
      delete(Temp7, 1, Value5);
      Value6 := pos('.', Temp7);
      if Value6=0 then begin
        KeysArea21 := Temp7;
      end else begin
        if Value5=0 then begin
          KeysArea21 := LongStr(CnstArea22View[FidoArea37].a);
        end else begin
          KeysArea21 := copy(Temp7, 1, Value6-1);                     { Extract the required part of the string. }
        end;
        KeysArea22 := copy(Temp7, Value6+1, 255);
      end;
      if KeysArea21Value=0 then begin
        KeysArea21 := '*';
      end;
      Arg5 := KeysArea19+':'+KeysArea20+'/'+KeysArea21;
      if KeysArea22<>'0' then begin
        Arg5 := Arg5+'.'+KeysArea22;
      end;
      TermKeysGetTermKeys25 := 1;
    end;
  end;
  if not FidoArea18 then begin
    Arg5 := ReplaceChars(Arg5, [32], 95);
  end;
end;


{ Update Temp43. }
function TermKeysGetTermKeys9(Arg4: TByteArray8): string;
var
  Temp42: TByteArray1;  { temp42 }
  Temp43: TStr6;  { temp43 }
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


{ Call delete and fillchar. }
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
    word(Arg4) := NodeArea12;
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


{ Update PbFiArea2Ch, Letter, Letter2 and call ClearTermKeys. }
procedure ReadTermKeys(Arg4: byte);
var
  Letter: byte;  { letter }
  Temp2: char;  { temp2 }
  Letter2: char;

begin
  {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
  inc(CallArea5, 1);
  if (PbFiArea2Ch=#0) or (HostArea11=';') then begin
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
    KeysArea18 := '0';
    ImpoArea3 := UpdateApmiApmo4(StrUtilGetStrUtil52(PbFiArea2, 1));
    if ImpoArea3='ZONE' then begin
      KeysArea15 := StrUtilGetStrUtil52(PbFiArea2, 2);
      KeysArea16 := KeysArea15;
      KeysArea17 := '0';
      KeysArea18 := '0';
      KeysArea14 := 0;
    end else if ImpoArea3='HOST' then begin
      KeysArea18 := '0';
      Letter2 := char(pos('UBOSS:', PbFiArea2));                      { Locate the text in the string. }
      if Letter2<>#0 then begin
        inc(Letter2, 6);
        Temp2 := Letter2;
        while (Temp2<=PbFiArea2Ch) and (PbFiArea2View[ord(Temp2)]<>',') do begin
          inc(Temp2);
        end;
        ClearTermKeys(copy(PbFiArea2, ord(Letter2), ord(Temp2)-ord(Letter2)), FidoArea46);
        KeysArea16 := LongStr(FidoArea47);
        KeysArea17 := LongStr(FidoArea48);
        KeysArea14 := 1;
      end else begin
        KeysArea16 := StrUtilGetStrUtil52(PbFiArea2, 2);
        KeysArea17 := '0';
        KeysArea14 := 0;
      end;
    end else if ImpoArea3='REGION' then begin
      KeysArea16 := StrUtilGetStrUtil52(PbFiArea2, 2);
      KeysArea17 := '0';
      KeysArea18 := '0';
      KeysArea14 := 0;
    end else if ImpoArea3='POINT' then begin
      KeysArea18 := StrUtilGetStrUtil52(PbFiArea2, 2);
      KeysArea14 := 0;
    end else if ImpoArea3='BOSS' then begin
      ClearTermKeys(StrUtilGetStrUtil52(PbFiArea2, 2), FidoArea46);
      KeysArea15 := LongStr(FidoArea46);
      KeysArea16 := LongStr(FidoArea47);
      KeysArea17 := LongStr(FidoArea48);
      KeysArea18 := LongStr(FidoArea49);
      KeysArea14 := 1;
    end else if KeysArea14<>0 then begin
      KeysArea18 := StrUtilGetStrUtil52(PbFiArea2, 2);
    end else begin
      KeysArea17 := StrUtilGetStrUtil52(PbFiArea2, 2);
    end;
    if Letter=0 then begin
      PbFiArea2Ch := chr(0);
      ImpoArea3Value := 0;
    end;
  end;
end;


{ Set the result to true or false. }
function TermKeysGetTermKeys10: boolean;

begin
  TermKeysGetTermKeys10 := true;
  if (KeysArea22<>'*') and (KeysArea22<>KeysArea18) then begin
    TermKeysGetTermKeys10 := false;
  end else if (KeysArea21<>'*') and (KeysArea21<>KeysArea17) then begin
    TermKeysGetTermKeys10 := false;
  end else if (KeysArea20<>'*') and (KeysArea20<>KeysArea16) then begin
    TermKeysGetTermKeys10 := false;
  end else if (KeysArea19<>'*') and (KeysArea19<>KeysArea15) then begin
    TermKeysGetTermKeys10 := false;
    exit;
  end;
end;


{ Set the result to true or false. }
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


{ Set the result to false or true. }
function TermKeysGetTermKeys26(Arg5: TByteArray8; Arg4: TByteArray8): boolean;
var
  ArgView7: word absolute Arg5;
  ArgView8: word absolute Arg4;
  ArgView9: TFields8 absolute Arg5;
  ArgView5: TFields8 absolute Arg4;
  ArgView10: TFields2 absolute Arg5;
  ArgView11: TFields2 absolute Arg4;
  ArgView12: TFields7 absolute Arg5;
  ArgView13: TFields7 absolute Arg4;

begin
  TermKeysGetTermKeys26 := false;
  if ((ArgView7=ArgView8) or (HostArea48=0)) and ((ArgView9.f=ArgView5.f) and ((ArgView10.f=ArgView11.f) and (ArgView12.f=
  ArgView13.f)))
    then begin
    TermKeysGetTermKeys26 := true;
  end;
end;


{ Call ClearTermKeys and compute the return value. }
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
  if ((ArgView4=Num6) or (HostArea48=0)) and ((ArgView8.f=Num5) and ((ArgView.f=Num4) and (ArgView5.f=Num3))) then begin
    TermKeysGetTermKeys12 := true;
  end;
end;


{ Call FindFirst and compute the return value. }
function TermKeysFindTermKeys(Arg4: string): boolean;

begin
  TermKeysFindTermKeys := false;
  if (SetuArea94=0) or (KeysArea33<>92) and (KeysArea34<>58) then begin
    FindFirst(StarArea19+SetuArea94View+Arg4, 32, PbSeArea408);       { Start the directory search. }
  end else begin
    FindFirst(SetuArea94View+Arg4, 32, PbSeArea408);
  end;
  if DosStatus=0 then begin
    TermKeysFindTermKeys := true;
  end;
end;


{ Call FindFirst and compute the return value. }
function TermKeysFindTermKeys2(Arg4: string): boolean;

begin
  TermKeysFindTermKeys2 := false;
  if (HostArea29=0) or (KeysArea35<>92) and (KeysArea36<>58) then begin
    FindFirst(StarArea19+HostArea29View+Arg4, 32, PbSeArea408);       { Start the directory search. }
  end else begin
    FindFirst(HostArea29View+Arg4, 32, PbSeArea408);
  end;
  if DosStatus=0 then begin
    TermKeysFindTermKeys2 := true;
  end;
end;


{ Associate a path with PbFiArea18. }
function TermKeysSetReset3(Arg4: string): boolean;

begin
  TermKeysSetReset3 := false;
  if (SetuArea94<>0) and ((KeysArea34<>58) and (KeysArea33<>92)) then begin
    assign(PbFiArea18, StarArea19+SetuArea94View+Arg4);               { Associate the file with its DOS name. }
  end else begin
    assign(PbFiArea18, SetuArea94View+Arg4);
  end;
  {$I+}settextbuf(PbFiArea18, FidoArea43, 4096); {$I-}
  reset(PbFiArea18);
  NodeArea8 := ioresult;
  if NodeArea8<>0 then begin
    assign(PbFiArea18, StarArea19+Arg4);
    {$I+}settextbuf(PbFiArea18, FidoArea43, 4096); {$I-}
    reset(PbFiArea18);                                                { Open an existing file. }
    NodeArea8 := ioresult;
  end;
  if NodeArea8=0 then begin
    TermKeysSetReset3 := true;
  end;
end;


{ Associate a path with PbFiArea18. }
function SetTermKeys(Arg6: string; Arg4: byte): boolean;
var
  Temp44: TByteArray68;  { argument to FSplit }
  Temp45: TStr9;  { argument to FSplit }
  Temp46: TStr5;  { argument to FSplit }

begin
  SetTermKeys := false;
  if Arg4<>0 then begin
    assign(PbFiArea18, Arg6);                                         { Associate the file with its DOS name. }
    append(PbFiArea18);
    NodeArea8 := ioresult;
    if NodeArea8<>0 then begin
      FSplit(Arg6, Temp44, Temp45, Temp46);
      assign(PbFiArea18, SetuArea94View+Temp45+Temp46);
      append(PbFiArea18);
      NodeArea8 := ioresult;
      if NodeArea8<>0 then begin
        assign(PbFiArea18, Arg6);
        rewrite(PbFiArea18);                                          { Start a new file. }
        NodeArea8 := ioresult;
      end;
    end;
  end else begin
    assign(PbFiArea18, Arg6);
    rewrite(PbFiArea18);
    NodeArea8 := ioresult;
  end;
  {$I+}settextbuf(PbFiArea18, FidoArea43, 4096); {$I-}
  if NodeArea8=0 then begin
    SetTermKeys := true;
  end;
end;


{ Call append and rewrite and compute the return value. }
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


{ Update PbFiArea2Ch, Total4, KeysArea24 and call TermKeysUpdateTermKeys20. }
procedure TermKeysUpdateTime(Arg5: byte; Arg4: pointer);
var
  Temp47: TStr79;  { argument to RunTermEng3 }
  Total4: longint;  { ElapsedSecs result }
  ArgView4: longint absolute Arg4;
  Value10: byte absolute Temp47;

begin
  PbFiArea2Ch := chr(0);
  if FileArea20<>(-1) then begin
    if pointer(ArgView4)=nil then begin
      Total4 := ElapsedSecs(1);
    end else begin
      Total4 := ArgView4;
    end;
    if Total4<0 then begin
      Total4 := 0;
    end;
    KeysArea24 := TermEngGetTermEng10(pointer(Total4));
    if EngArea20<>0 then begin
      inc(Total4, word(DialArea10));
    end;
    inc(EngArea54, KeysArea24);
    inc(PFields9(FidoArea32View[FileArea20])^.f, Total4);
    if FileArea20=0 then begin
      inc(CallArea13, KeysArea24);
    end else begin
      inc(PFields10(FidoArea32View[FileArea20])^.f, KeysArea24);
      inc(PFields11(FidoArea32View[FileArea20])^.f, KeysArea24);
    end;
    if Arg5<>0 then begin
      Value10 := 0;
      if (PbSeArea373<>0) and (KeysArea24>0) then begin
        PbFiArea2 := 'Costs: '+PadTermEng(Total4)+' = '+PadRight(CallArea17, 6)+StrUtilDeleteText4(KeysArea24);
        if pointer(UserArea55)<>nil then begin
          Temp47 := 'Costs: '+PadTermEng(Total4)+' = '+PadRight(UserArea54, 6)+StrUtilDeleteText4(KeysArea24*UserArea55
  div 1000);
        end;
      end else if ElapsedSecs(1)>=3 then begin
        PbFiArea2 := 'Time used: '+PadTermEng(Total4);
      end else begin
        PbFiArea2Ch := chr(0);
      end;
      if PbFiArea2Ch<>#0 then begin
        if FidoArea35<>0 then begin
          TermKeysUpdateTermKeys20(PbFiArea2, 30, 1);
        end;
        RunTermEng3(PbFiArea2);
        if Value10<>0 then begin
          RunTermEng3(Temp47);
        end;
      end;
    end;
    FileArea20 := -1;
  end;
  DialerUpdateDialer4;
end;


{ Call OpenWindow and RunWindows4. }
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
  OpenWindow(CentreCol-Num8-1, 9, char(CentreCol+Num8+Num7 mod 2), char(Value11+13), ProtArea10, NodeArea11, 2, 0, char(
  0), '');
  RunWindows4;
  for Num7 := 0 to Value11 do begin
    WriteAt(3, Num7+1+1, copy(Arg4, 70*Num7+1, 70));
  end;
  UpdateOpCrt5(3, 2);
end;


{ Call WinPickUpdateWinPick20 and WinPickUpdateWinPick17. }
procedure TermKeysUpdateTermKeys19(Arg6: string; Arg4: byte);

begin
  WinPickUpdateWinPick20;
  WinPickUpdateWinPick17;
  TermKeysUpdateTermKeys18(Arg6);
  StartClock(8);                                                      { Mark the start of the interval. }
  while (PbSeArea56*10>ElapsedTicks(8)) and not GetScreSave do begin
    TaskEnvUpdateTaskEnv5;
  end;
  CloseWindow;
  WinPickUpdateWinPick18;
  if Arg4<>0 then begin
    WinPickUpdateWinPick20;
  end;
end;


{ Call WinPickUpdateWinPick20 and WinPickUpdateWinPick17. }
procedure TermKeysUpdateTermKeys20(Arg5: string; Arg6: word; Arg4: byte);

begin
  WinPickUpdateWinPick20;
  WinPickUpdateWinPick17;
  TermKeysUpdateTermKeys18(Arg5);
  StartClock(8);                                                      { Mark the start of the interval. }
  while (10*Arg6>ElapsedTicks(8)) and not GetScreSave do begin
    TaskEnvUpdateTaskEnv5;
  end;
  CloseWindow;
  WinPickUpdateWinPick18;
  if Arg4<>0 then begin
    WinPickUpdateWinPick20;
  end;
end;


{ Update Arg3, UserArea12, Temp49 and call delete. }
procedure TermKeysUpdateKey2(Arg3: string; Arg6: TStr40; Arg4: byte);
var
  Temp48: TByteArray406;  { temp48 }
  Value12: byte;
  Value13: byte;
  Value14: byte;
  Temp49: TItems absolute Temp48;
  Temp50: TItems2 absolute Temp48;
  ArgView14: byte absolute Arg6;

begin
  Arg3 := Arg3+#13;
  Value13 := 0;
  Value14 := 0;
  while (pos(#13, Arg3)<>0) and (Value13<5) do begin                  { Locate the text in the string. }
    inc(Value13);
    UserArea12 := pos(#13, Arg3);
    Temp49[Value13] := copy(Arg3, 1, UserArea12-1);
    if Temp50[Value13].a>Value14 then begin
      Value14 := Temp50[Value13].a;
    end;
    delete(Arg3, 1, UserArea12);
  end;
  if ArgView14+1>Value14 then begin
    Value14 := ArgView14+1;
  end;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-(Value14 shr 1+1+1)-1, 9, char(CentreCol+(Value14 shr 1+1+1)+Value14 mod 2), char(Value13+12),
  ProtArea10, NodeArea11, 2, 0,
    ScrArea17, ' '+Arg6+' ');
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
  WriteColourAt(Value14 shr 1-5+Value14 mod 2, Value13+3, ProtArea10, ' Press any key ');
  UpdateOpCrt5(3, 2);
  LastKey := ScreSaveGetScreSave;
  LastKey := 0;
  CloseWindow;
end;


{ Call delete. }
procedure TermKeysUpdateTermKeys21(var Arg12; Arg2: word; var Arg5; var Arg4);
var
  Letter: byte;  { pos result }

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


{ Update Temp52, Temp51 and call delete. }
function TermKeysGetTermKeys27(Arg4: string): string;
var
  Temp51: byte;  { pos result }
  Value11: byte;
  Temp52: string;  { UpdateApmiApmo4 result }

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
    insert(LongStr(DialArea21), Arg4, Temp51);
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
    Value11 := ExtPArea29;
    if Value11=0 then begin
      Value11 := 1;
    end;
    if Value11=255 then begin
      insert(StripBackslash(PbFiArea2), Arg4, Temp51);
    end else begin
      { Insert the text at the requested position. }
      insert(StripBackslash(CnstArea23View[Value11]), Arg4, Temp51);
    end;
  end;
  Temp52 := UpdateApmiApmo4(Arg4);
  Temp51 := pos('!I', Temp52);
  if Temp51<>0 then begin
    delete(Arg4, Temp51, 2);
    insert(LongStr(word(ord(UserArea43View[ord(ModeArea5)].a))), Arg4, Temp51);
  end;
  Temp52 := UpdateApmiApmo4(Arg4);
  Temp51 := pos('!A', Temp52);                                        { Locate the text in the string. }
  if Temp51<>0 then begin
    delete(Arg4, Temp51, 2);
    insert(LongStr(UserArea41View[ord(ModeArea5)].a), Arg4, Temp51);
  end;
  Temp52 := UpdateApmiApmo4(Arg4);
  Temp51 := pos('!H', Temp52);
  if Temp51<>0 then begin
    delete(Arg4, Temp51, 2);
    insert(VideHelpGetVideHelp2(UserArea41View[ord(ModeArea5)].a), Arg4, Temp51);
  end;
  Temp52 := UpdateApmiApmo4(Arg4);
  Temp51 := pos('!F2', Temp52);                                       { Locate the text in the string. }
  if Temp51<>0 then begin
    delete(Arg4, Temp51, 3);
    insert(FileArea54, Arg4, Temp51);
  end;
  Temp52 := UpdateApmiApmo4(Arg4);
  Temp51 := pos('!F', Temp52);
  if Temp51<>0 then begin
    delete(Arg4, Temp51, 2);
    insert(FileArea55, Arg4, Temp51);
  end;
  Temp52 := UpdateApmiApmo4(Arg4);
  Temp51 := pos('!D2', Temp52);                                       { Locate the text in the string. }
  if Temp51<>0 then begin
    delete(Arg4, Temp51, 3);
    insert(StripBackslash(NodeArea18), Arg4, Temp51);
  end;
  Temp52 := UpdateApmiApmo4(Arg4);
  Temp51 := pos('!D', Temp52);
  if Temp51<>0 then begin
    delete(Arg4, Temp51, 2);
    insert(StripBackslash(NodeArea20), Arg4, Temp51);
  end;
  Temp52 := UpdateApmiApmo4(Arg4);
  Temp51 := pos('!G', Temp52);                                        { Locate the text in the string. }
  if Temp51<>0 then begin
    delete(Arg4, Temp51, 2);
    insert(LongStr(shortint(HostArea8)), Arg4, Temp51);
  end;
  Temp52 := UpdateApmiApmo4(Arg4);
  Temp51 := pos('!U', Temp52);
  if Temp51<>0 then begin
    delete(Arg4, Temp51, 2);
    insert(StripBackslash(ImpoArea3), Arg4, Temp51);
  end;
  TermKeysGetTermKeys27 := Arg4;
end;


{ Set the result to RepeatChar(46, ArgView4) or Arg4. }
function TermKeysGetTermKeys28(Arg4: TStr30): TStr30;
var
  ArgView4: byte absolute Arg4;

begin
  if PbSeArea82<>0 then begin
    TermKeysGetTermKeys28 := RepeatChar(46, ArgView4);
  end else begin
    TermKeysGetTermKeys28 := Arg4;
  end;
end;


{ Set the result to RepeatChar(46, ArgView4) or Arg4. }
function TermKeysGetTermKeys29(Arg4: TStr50): TStr50;
var
  ArgView4: byte absolute Arg4;

begin
  if SetuArea56<>0 then begin
    TermKeysGetTermKeys29 := RepeatChar(46, ArgView4);
  end else begin
    TermKeysGetTermKeys29 := Arg4;
  end;
end;


{ Update CallArea5, CallArea6, CallArea7 and call StartClock. }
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
  if ScrArea5<7 then begin
    TermKeysGetTermKeys16 := CallArea5 div 5;
  end else begin
    TermKeysGetTermKeys16 := CallArea5*10 div 32;
  end;
end;


{ Dispatch on KeysArea27 and call SetTermEmul11, PFields15. }
procedure TermKeysUpdateTermKeys11(Arg4: char);

begin
  UserArea76 := Arg4;
  case KeysArea27 of
    1..9, 12: begin
      SetTermEmul11(ord(Arg4));
    end;
    10, 11: begin
      PFields15(KeysArea2)^.f := Arg4;
      PFields16(KeysArea2)^.f := Arg4;
    end;
    13, 14: begin
      UserArea76 := Arg4;
    end;
  end;
end;


{ Call TermKeysUpdateTermKeys11 and WindowsUpdateWindows43. }
procedure TermKeysUpdateTermKeys22;

begin
  TermKeysUpdateTermKeys11(KeysArea9);
  if SessArea13 then begin
    WindowsUpdateWindows43(char(1), char(1), ScreenCols, char(ord(ScreenRows)-1), KeysArea9, 32);
  end else begin
    WindowsUpdateWindows43(char(1), char(1), ScreenCols, ScreenRows, KeysArea9, 32);
  end;
  UpdateOpCrt5(1, 1);
  if KeysArea27 in [1..9, 12] then begin
    RunTermEmul11(1, 1);
  end;
end;


{ Update StrUArea2, IemsArea2, mem. }
procedure TermKeysUpdateTermKeys13;

begin
  StrUArea2 := KeysArea30+6789;
  for IemsArea2 := 14 to 21999 do begin
    mem[dseg: ofs(KeysArea29)+IemsArea2] := mem[dseg: ofs(KeysArea29)+IemsArea2] xor RunStrUtil(256);
  end;
end;


{ Associate a path with ImpoArea12. }
procedure TermKeysSetWrite(Arg4: byte);
var
  Temp47: TStr79;  { copy result }
  Temp53: TStr79;  { copy result }
  Num9: word;

begin
  if SetuArea59<>0 then begin
    if SetuArea60<>0 then begin
      if pos('.', StarArea17)=0 then begin                            { Locate the text in the string. }
        Temp47 := StarArea17+'.2CB';
      end else begin
        Temp47 := copy(StarArea17, 1, pos('.', StarArea17))+'2CB';
      end;
      assign(ImpoArea12, Temp47);
      erase(ImpoArea12);
      NodeArea8 := ioresult;
      if pos('.', StarArea17)=0 then begin
        Temp53 := StarArea17+'.CBK';
      end else begin
        { Locate the text in the string. }
        Temp53 := copy(StarArea17, 1, pos('.', StarArea17))+'CBK';
      end;
      assign(ImpoArea12, Temp53);
      rename(ImpoArea12, Temp47);
      NodeArea8 := ioresult;
    end;
    if pos('.', StarArea17)=0 then begin
      Temp47 := StarArea17+'.CBK';
    end else begin
      Temp47 := copy(StarArea17, 1, pos('.', StarArea17))+'CBK';
    end;
    assign(ImpoArea12, Temp47);                                       { Associate the file with its DOS name. }
    erase(ImpoArea12);
    NodeArea8 := ioresult;
    assign(ImpoArea12, StarArea17);
    rename(ImpoArea12, Temp47);
    NodeArea8 := ioresult;
  end;
  PbSeArea14 := KeysArea23;
  StarArea40 := FidoArea15;
  erase(StarArea46);
  NodeArea8 := ioresult;                                              { Check the file operation. }
  rewrite(StarArea46, 22000);
  if ioresult=0 then begin
    StarArea39 := SetuArea71;
    randomize;
    KeysArea30 := RunStrUtil(40000);
    if StarArea39<>0 then begin
      TermKeysUpdateTermKeys13;
    end;
    KeysArea29 := -1;
    for Num9 := 4 to 21999 do begin
      KeysArea29 := UpdateCrc32(mem[dseg: ofs(KeysArea29)+Num9], KeysArea29);
    end;
    {$I+}write(StarArea46View, KeysArea29); {$I-}
    if StarArea39<>0 then begin
      TermKeysUpdateTermKeys13;
    end;
    close(StarArea46);                                                { Release the file handle. }
    NodeArea8 := ioresult;
  end;
  if Arg4<>0 then begin
    TermKeysUpdateTermKeys19('Done', 1);
  end;
  if SetuArea80<>0 then begin
    CpuProbeUpdateCpuProbe19;
  end;
end;


{ Write "Capture file exists". }
function TermKeysSetClose2(var Arg5; Arg4: TStr79): boolean;
var
  Temp54: TByteArray128;  { temp54 }
  Temp55: TStr79;  { ApmiApmoGetApmiApmo4 result }
  Temp56: TFields3 absolute Temp54;  { file used by TermKeysSetClose2 }

begin
  TermKeysSetClose2 := false;
  reset(text(Arg5));                                                  { Open an existing file. }
  NodeArea8 := ioresult;
  if NodeArea8<>0 then begin
    rewrite(text(Arg5));
    NodeArea8 := ioresult;
  end else begin
    NodeArea8 := 99;
    FileArea19 := ShowDialogs2('Capture file exists', 'Append', 'Overwrite', 'Cancel', 3, 1);
    if FileArea19=#3 then begin
      close(text(Arg5));
      NodeArea8 := ioresult;                                          { Check the file operation. }
      LastKey := 27;
      exit;
    end else begin
      if FileArea19=#1 then begin
        append(text(Arg5));
      end else begin
        Temp55 := ApmiApmoGetApmiApmo4(Arg4, 'BAK');
        assign(Temp56, Temp55);
        erase(Temp56);
        NodeArea8 := ioresult;                                        { Check the file operation. }
        assign(Temp56, Arg4);
        rename(Temp56, Temp55);
        NodeArea8 := ioresult;
        close(text(Arg5));
        NodeArea8 := ioresult;
        assign(text(Arg5), Arg4);
        rewrite(text(Arg5));
      end;
      NodeArea8 := ioresult;
    end;
  end;
  if NodeArea8=0 then begin
    TermKeysSetClose2 := true;
  end else if NodeArea8<>99 then begin
    TermKeysUpdateTermKeys19(FormatDialogsError(NodeArea8), 1);
  end;
end;


{ Write "Capture file opened". }
procedure SetCapture(Arg4: byte);
var
  Temp47: TStr79;  { argument to assign }
  Temp53: TStr79;  { ApmiApmoGetApmiApmo4 result }
  Temp57: TByteArray256;  { temp57 }
  Value15: byte;
  Temp58: text absolute Temp57;  { file used by SetCapture }
  Temp59: TFields3 absolute Temp57;

begin
  if EngArea14=0 then begin
    if (Arg4=0) or (Arg4<>0) and TermKeysGetTermKeys31(KeysArea8, 'Capture(PRN)', 2) then begin
      Value15 := 0;
      FidoArea18 := false;
      { Locate the text in the string. }
      if (KeysArea8='PRN') or (pos('LPT', KeysArea8)=1) then begin
        Temp47 := KeysArea8;
        assign(EngArea55, Temp47);
        {$I+}settextbuf(EngArea55, KeysArea40, 1024); {$I-}
        rewrite(EngArea55);
        if ioresult=0 then begin
          FidoArea18 := true;
          EngArea14 := 1;
        end else begin
          TermKeysUpdateTermKeys19('Could not open printer', 1);
        end;
        Value15 := 1;
      end else begin
        Temp47 := FExpand(ExpandEnv(SetuArea91+KeysArea8)+'.CAP');
        assign(EngArea55, Temp47);                                    { Associate the file with its DOS name. }
        {$I+}settextbuf(EngArea55, KeysArea40, 1024); {$I-}
        if SetuArea66<>0 then begin
          Temp53 := ApmiApmoGetApmiApmo4(Temp47, 'BAK');
          assign(Temp58, Temp53);
          erase(Temp59);
          NodeArea8 := ioresult;
          assign(Temp58, Temp47);
          rename(Temp59, Temp53);
          NodeArea8 := ioresult;
          rewrite(EngArea55);                                         { Start a new file. }
          if ioresult=0 then begin
            FidoArea18 := true;
          end;
        end else if SetuArea67<>0 then begin
          append(EngArea55);
          if ioresult=0 then begin
            FidoArea18 := true;
          end else begin
            rewrite(EngArea55);
            if ioresult=0 then begin                                  { Check the file operation. }
              FidoArea18 := true;
            end;
          end;
        end else begin
          FidoArea18 := TermKeysSetClose2(EngArea55Value, Temp47);
        end;
      end;
      if FidoArea18 and (Value15=0) then begin
        writeln(EngArea55, CentreText('Capture file opened '+MenuFmtGetMenuFmt6+' '+MenuFmtReadTime2, 40));
        { Finish the output line. }
        writeln(EngArea55, RepeatChar(ord(CallArea16), 79)+#13#10);
        if ioresult=0 then begin
          EngArea14 := 1;
        end;
      end;
    end;
  end else begin
    close(EngArea55);
    NodeArea8 := ioresult;
    EngArea14 := 0;
    TermKeysUpdateTermKeys19('Capture file closed', 1);
  end;
end;


{ Call delete and WinPickUpdateWinPick17 and compute the return value. }
function TermKeysGetTermKeys30(var Arg12; Arg3: TStr80; Arg5: byte; Arg4: TCharSet): word;
var
  Value16: byte;

begin
  if byte(Arg12)>75 then begin
    delete(string(Arg12), 76, 255);                                   { Remove characters from the string. }
  end;
  if Arg5 mod 2=0 then begin
    Value16 := 1;
  end else begin
    Value16 := 0;
  end;
  WinPickUpdateWinPick17;
  OpenWindow(CentreCol-1-1-Arg5 shr 1, ord(ScreenRows) shr 1-1, char(CentreCol+1+1+Arg5 shr 1-Value16), char(ord(
  ScreenRows) shr 1+1),
    UserArea26, UserArea28, 3, 1, UserArea27, ' '+Arg3+' ');
  { Check the keyboard input. }
  LastKey := WinPickGetWinPick22(2, 1, SetuArea17, char(SetuArea18), Arg5, TStr80(Arg12), Arg4);
  if byte(Arg12)=0 then begin
    LastKey := 65535;
  end;
  TermKeysGetTermKeys30 := LastKey;
  LastKey := 0;
  CloseWindow;
  WinPickUpdateWinPick18;
end;


{ Update SetuArea8, UserArea12, LastKey and call WinPickUpdateWinPick17. }
function TermKeysGetTermKeys31(var Arg3; Arg6: TStr80; Arg4: byte): boolean;

begin
  WinPickUpdateWinPick17;
  if Arg4=0 then begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-30, ord(ScreenRows) shr 1-1, char(CentreCol+30), char(ord(ScreenRows) shr 1+1), UserArea26,
  UserArea28, 3, 1, UserArea27, Arg6);
  end else begin
    OpenWindow(CentreCol-8, ord(ScreenRows) shr 1-1, char(CentreCol+7), char(ord(ScreenRows) shr 1+1), UserArea26,
  UserArea28, 3, 1, UserArea27, Arg6);
  end;
  SetuArea8 := 1;
  if Arg4=0 then begin
    UserArea12 := GetTermEng3(2, 1, 57, TStr80(Arg3));
  end else if Arg4=1 then begin
    UserArea12 := GetTermEng3(2, 1, 12, TStr80(Arg3));
  end else if Arg4=2 then begin
    UserArea12 := WinPickGetWinPick22(4, 1, SetuArea17, char(SetuArea18), 8, TStr80(Arg3), SetuArea-DgroArea247);
  end;
  SetuArea8 := 0;
  CloseWindow;
  WinPickUpdateWinPick18;
  if (UserArea12=27) or (byte(Arg3)=0) then begin
    TermKeysGetTermKeys31 := false;
  end else begin
    TermKeysGetTermKeys31 := true;
  end;
  LastKey := 0;                                                       { Check the keyboard input. }
end;


{ Associate a path with PbSeArea416. }
procedure ClearLoad(Arg4: TStr8);
var
  ArgView4: byte absolute Arg4;

begin
  fillchar(PbSeArea409, 2000, 0);
  if ArgView4<>0 then begin
    KeysArea25 := Arg4;
    assign(PbSeArea416, PhonArea16+Arg4+'.KBD');                      { Associate the file with its DOS name. }
    reset(PbSeArea416, 2000);
    if ioresult=0 then begin
      read(PbSeArea416View2, PbSeArea409View);
      NodeArea8 := ioresult;
      close(PbSeArea416);
      NodeArea8 := ioresult;
    end else begin
      TermKeysUpdateTermKeys19('Could not load '+Arg4+'.KBD', 1);
      SetDialogs;
    end;
  end;
end;


{ Allocate storage for Addr. }
procedure TermKeysUpdateTermKeys14;
var
  Temp2: TByteArray2;  { temp2 }
  Num: word;
  Addr: pointer;  { argument to getmem }
  Total: longint;  { total }
  Num10: word absolute Temp2;

begin
  if KeysArea6=149 then begin
    StrUtilCopyData2(longint(StarArea), Temp2, Num);
    getmem(Addr, 354);                                                { Allocate the work area. }
    Total := -1;
    for UserArea12 := 1 to 9 do begin
      CallArea4 := 350;
      move(mem[Num10: (UserArea12-1)*(CallArea4+4)+Num], PByte(Addr)^, CallArea4+4);
      if (UserArea12=1) and ((mem[seg(PByte(Addr)^): ofs(PFields17(Addr)^.f)]=84) and ((mem[seg(PByte(Addr)^): ofs(
  PFields18(Addr)^.f)]=75) and
    (mem[seg(PByte(Addr)^): ofs(PFields19(Addr)^.f)]=46))) then begin
        KeysArea6 := 133;
      end;
      if UserArea12=8 then begin
        if PFields20(Addr)^.f xor 255<>Total then begin
          randomize;
          if KeysArea5=1 then begin
            KeysArea6 := 133;
          end;
        end else begin
          KeysArea6 := 150;
          KeysArea39 := 1;
        end;
      end;
      for CallArea4 := ofs(PByte(Addr)^) to ofs(PFields21(Addr)^.f) do begin
        Total := UpdateCrc32(mem[seg(PByte(Addr)^): CallArea4], Total);
      end;
    end;
    freemem(Addr, 354);                                               { Return the work area to the heap. }
    if pos(GetStrUtil13('C«ËŒT˜m∑Æ≤Ä5', ptr(0, 123)), GetKeyTables(1, 0))<>0 then begin
      KeysArea6 := 133;
    end;
  end;
end;


{ Associate a path with Temp63. }
function TermKeysSetReset4(Arg4: TStr79): boolean;
var
  Temp60: TByteArray256;  { temp60 }
  Temp61: TByteArray1;  { temp61 }
  Temp62: TStr80;  { argument to readln }
  Temp63: text absolute Temp60;  { file used by TermKeysSetReset4 }

begin
  TermKeysSetReset4 := false;
  if UserArea38<>0 then begin
    if TermKeysFindTermKeys(Arg4) then begin
      assign(Temp63, SetuArea94View+Arg4);                            { Associate the file with its DOS name. }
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
      NodeArea8 := ioresult;
      WinPickUpdateWinPick20;
      TermKeysSetReset4 := true;
    end;
  end;
end;


{ Dispatch on Arg4 and call OpenWindow, WindowsUpdateWindows43. }
procedure TermKeysUpdateTransfer(Arg4: byte);
var
  Letter: byte;  { letter }
  Temp2: TByteArray1;  { temp2 }
  Num: word;
  Value17: byte;

begin
  if SetuArea41<>0 then begin
    { Save the screen for the dialogue. }
    OpenWindow(1, 1, ScreenCols, ScreenRows, char(15), char(15), 0, 0, char(15), '');
    WindowsUpdateWindows43(char(1), char(1), ScreenCols, ScreenRows, char(15), 219);
    WriteAt(CentreCol-6, ord(ScreenRows) shr 1, ' S O U N D ');
    ScanMenuFmt(45);
    CloseWindow;
  end;
  if EngArea52 then begin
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
        Value17 := 0;
        if SetuArea43<>0 then begin
          TermKeysUpdateTermKeys18('Transfer complete, press any key');
        end else begin
          TermKeysUpdateTermKeys18('Transfer complete');
          Value17 := 1;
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
        until (Value17<>0) or (GetScreSave or (ElapsedSecs(6)>60));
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


{ Update Temp51, ArgView8 and call delete. }
function TermKeysGetTermKeys19(Arg4: string): string;
var
  Temp51: byte;  { temp51 }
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


{ Update Temp51, Temp52 and call insert. }
function TermKeysGetTermKeys32(Arg4: string): string;
var
  Temp51: byte;  { temp51 }
  Value11: TByteArray1;
  Temp52: string;  { temp52 }
  ArgView4: byte absolute Arg4;
  Value18: byte absolute Temp52;
  Temp64: TByteArray256 absolute Temp52;

begin
  Temp51 := ArgView4;
  Temp52 := Arg4;
  while (Temp51>=1) and (Value18<255) do begin
    if Temp64[Temp51]<=31 then begin
      insert(chr(Temp64[Temp51]+64), Temp52, Temp51);                 { Insert the text at the requested position. }
      insert('^', Temp52, Temp51);
      delete(Temp52, Temp51+1+1, 1);
    end;
    dec(Temp51);
  end;
  TermKeysGetTermKeys32 := Temp52;
end;


{ Update Temp51, Temp52. }
function TermKeysGetTermKeys33(Arg4: string): string;
var
  Temp51: byte;  { temp51 }
  Value11: TByteArray1;
  Temp52: string;  { temp52 }
  Value19: byte absolute Temp52;
  ArgView8: byte absolute Arg4;
  ArgView: TCharArray256 absolute Arg4;

begin
  Value19 := 0;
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


{ Allocate storage for EmulArea2. }
procedure TermKeysUpdateTermKeys23(Arg4: byte);
var
  Letter: byte;  { letter }
  Temp2: TByteArray1;  { temp2 }
  Num: word;
  Value17: byte;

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
  KeysArea28 := 0;
  with PView(@CnstArea9View[Arg4].a)^ do begin
    KeysArea27 := FieldValue;
    KeysArea9 := FieldCh;
    if EngArea13<>0 then begin
      SessArea13 := false;
    end else begin
      SessArea13 := FieldFlag;
    end;
    if HostArea63View[Arg4].a=1 then begin
      SetWinPick2(1);
    end else if HostArea63View[Arg4].a=2 then begin
      SetWinPick2(0);
    end;
    case KeysArea27 of
      1..9, 12: begin
        getmem(EmulArea2, 2560);                                      { Allocate the work area. }
        ProcessTermEmul2(ord(EmulArea22), ord(EmulArea21));
        KeysArea28 := HostArea62View[Arg4].a;
        case KeysArea27 of
          1: begin
            SetTermEmul10(0);
            SetTermEmul9;
            KeysArea3 := 1;
          end;
          2: begin
            SetTermEmul10(0);
            SetTermEmul9;
            KeysArea3 := 0;
          end;
          3: begin
            SetTermEmul10(1);
            KeysArea3 := 1;
            AvtPrefixView := 'AVT1, Terminate, (C) 1992,97 by Strathrory';
            AvtReply := 48;
          end;
          4: begin
            SetTermEmul10(0);
            KeysArea3 := 1;
            AvtPrefixView := 'AVT1, Terminate, (C) 1992,97 by Strathrory';
          end;
          5: begin
            SetTermEmul10(0);
            KeysArea3 := 0;
            AvtPrefixView := 'AVT1, Terminate, (C) 1992,97 by Strathrory';
          end;
          6: begin
            SetTermEmul10(1);
            KeysArea3 := 0;
            AvtPrefixView := 'AVT1, Terminate, (C) 1992,97 by Strathrory';
            AvtReply := 48;
          end;
          7: begin
            SetTermEmul10(1);
            EmulArea26 := 0;
            AvtPrefixView := 'AVT1, Terminate, (C) 1992,97 by Strathrory';
            AvtReply := 48;
          end;
          8: begin
            SetTermEmul10(0);
            EmulArea26 := 0;
            AvtPrefixView := 'AVT1, Terminate, (C) 1992,97 by Strathrory';
          end;
          9: begin
            DispatchTermEmul3(4);
            SetTermEmul9;
            EmulArea23 := true;
            EmulArea24 := 1;
            EmulArea25 := 0;
            DialArea := false;
          end;
          12: begin
            DispatchTermEmul3(0);
          end;
        end;
        SetTermEmul11(ord(KeysArea9));
        EmulArea25 := FieldValue2;
        EmulArea := FieldValue3;
        EngArea33 := FieldFlag2;
        EngArea34 := FieldFlag3;
        KeysArea26 := 255;
        if CnstArea95View[Arg4].a<>0 then begin
          KeysArea26 := 127;
        end;
        EmulArea24 := FieldValue4;
        DialArea := FieldFlag4;
      end;
      10, 11: begin
        EngArea34 := FieldFlag3;
        if FieldWord=0 then begin
          Num := PbSeArea5;
        end else begin
          Num := FieldWord;
        end;
        Value17 := ProtoMsgGetProtoMsg11(Num);
        if Value17<=1 then begin
          Letter := 1;
        end else begin
          Letter := Value17-1-1;
        end;
        case KeysArea27 of
          10: begin
            KeysArea2 := new(PObjectView, InitCommObj(0, Letter));
          end;
          11: begin
            KeysArea2 := new(PObjectView, InitCommObj(1, Letter));
          end;
        end;
        PFields15(KeysArea2)^.f := KeysArea9;
        PFields16(KeysArea2)^.f := KeysArea9;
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
        UserArea76 := KeysArea9;
      end;
    end;
  end;
  TermEngUpdateTermEng28;
  DialogsUpdateDialogs17;
end;


{ Update Letter, Temp2, LastKey and call WaitTicks. }
procedure TermKeysUpdateTermKeys24(var Arg4);
var
  Letter: byte;  { letter }
  Temp2: byte;  { LeadingNumber result }

begin
  Letter := pos('/BOSS', string(Arg4))+5;                             { Locate the text in the string. }
  Temp2 := 0;
  if (TCharArray2(Arg4)[Letter]=':') and (TCharArray2(Arg4)[Letter+1] in ['0'..'8']) then begin
    Temp2 := LeadingNumber(TCharArray2(Arg4)[Letter+1]);
    if (Temp2<0) or (Temp2>8) then begin
      Temp2 := 1;
    end;
  end;
  if Temp2=0 then begin
    Letter := 0;
    for Letter := 1 to 8 do begin
      if (PbSeArea375View[Letter].a<>0) and UserArea60View[Letter].a then begin
        inc(Letter);
      end;
    end;
    if (Letter=0) or (Letter=1) and (KeysArea38<>0) then begin
      Temp2 := 1;
    end;
  end;
  byte(Arg4) := 0;
  WaitTicks(200);
  FlushInBuffer(longint(EngArea8));
  FidoMailUpdateFidoMail18(1, '', Temp2);
  LastKey := 65535;                                                   { Check the keyboard input. }
end;


{ Update DgroArea296, CallArea4, StarArea20 and call StartupClearStart. }
procedure TermKeysUpdateConvert(Arg4: string);
var
  Temp51: byte;  { temp51 }
  Value11: byte;
  ArgView4: byte absolute Arg4;

begin
  StartupClearStart;
  randomize;
  if (random(4)=2) and ((KeysArea39=2) and (SetuArea10=187)) then begin
    DgroArea296 := 1;
  end;
  CallArea4 := 7;
  if CallArea4+6<ElapsedSecs(1) then begin
    StarArea20 := 0;
    KeysArea5 := random(3)+7;
  end;
  if pos('/HOST', Arg4)<>0 then begin                                 { Locate the text in the string. }
    ArgView4 := 0;
    HostMailUpdateHostMail15;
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
    TermKeysUpdateTermKeys24(Arg4);
  end else if pos('/CALL:', Arg4)<>0 then begin
    FidoMailUpdateFidoMail18(1, ReplaceChars(TrimRight(copy(Arg4, pos('/CALL:', Arg4)+6, 255)), [32], 95), 0);
    ArgView4 := 0;
    LastKey := 65535;
  end else if pos('/CALLALL', Arg4)<>0 then begin
    FidoMailUpdateFidoMail18(1, '/CALLALL', 0);
    ArgView4 := 0;
    LastKey := 65535;                                                 { Check the keyboard input. }
  end else if pos('/COMPILE ', Arg4)<>0 then begin
    NodeListUpdateNodeList3(1);
    ArgView4 := 0;
    LastKey := 65535;
  end else if pos('/DIAL:', Arg4)<>0 then begin
    PhoneUISetSize;
    if FidoArea16<>0 then begin
      Temp51 := pos('/DIAL:', Arg4);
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
    if not SessArea13 then begin
      TermKeysUpdateTermKeys19('Press Alt-Z for help', 0);
    end;
    if SetuArea48<>0 then begin
      UserProfUpdateUserProf15(-1);
    end;
  end;
end;


{ Update KeysArea11, LastKey, UserArea76 and call EngArea49. }
procedure TermKeysUpdateKey3;

begin
  KeysArea11 := 0;
  LastKey := 0;                                                       { Check the keyboard input. }
  repeat
    while TermEngGetTermEng9(HostArea12) do begin
      EngArea49(ord(HostArea12));
    end;
    while (CompArea5(EngArea8)=0) and (not GetMouseDrv3 and not GetScreSave) do begin
      StartClock(2);
      OpenWindow(1, ord(ScreenRows), ScreenCols, ScreenRows, char(0), char(0), 0, 0, char(0), '');
      RunWindows4;
      while (CompArea5(EngArea8)=0) and (not GetScreSave and (word(SetuArea22)>=ElapsedSecs(2))) do begin
        UserArea76 := EngArea50;
        WriteAt(1, 1, PadRight('Pause: sending '''+SetuArea23+''' in '+NumberField(word(SetuArea22)-ElapsedSecs(2), 3)+
    ' seconds, press any key to abort', ord(ScreenCols)));
        WaitTicks(100);
      end;
      CloseWindow;
      if not GetScreSave and (CompArea5(EngArea8)=0) then begin
        TermEngWriteWrite10(SetuArea23, 0);
      end;
    end;
  until GetScreSave;
  LastKey := ScreSaveGetScreSave;                                     { Check the keyboard input. }
  LastKey := 0;
  KeysArea11 := 0;
  StartClock(6);
end;


{ Dispatch on Arg4. }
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


{ Call delete and insert and compute the return value. }
function GetLine(Arg4: word): TStr30;
var
  Temp65: TStr25;  { TrimRight result }
  Value20: byte;

begin
  Temp65 := TrimRight(' '+SetuArea102);
  Value20 := pos('@LINE', UpdateApmiApmo4(Temp65));                   { Locate the text in the string. }
  if Value20<>0 then begin
    delete(Temp65, Value20, 5);
    if Arg4<>0 then begin
      insert(LongStr(Arg4), Temp65, Value20);
    end;
  end;
  GetLine := Temp65;
end;


{ Update NodeArea8, KeysArea12, KeysArea13 and call close. }
procedure TermKeysCloseClose;

begin
  if EngArea14<>0 then begin
    close(EngArea55);                                                 { Release the file handle. }
    NodeArea8 := ioresult;
    KeysArea12 := 1;
  end else begin
    KeysArea12 := 0;
  end;
  if KeysArea10<>0 then begin
    close(EngArea56);
    NodeArea8 := ioresult;
    KeysArea13 := 1;
  end else begin
    KeysArea13 := 0;
  end;
end;


{ Update EngArea14, KeysArea10 and call TermKeysUpdateTermKeys19. }
procedure TermKeysUpdateError;

begin
  if KeysArea12<>0 then begin
    EngArea14 := CreateTermKeys(EngArea55Value);
    if EngArea14=0 then begin
      TermKeysUpdateTermKeys19('Error reopening capture file', 1);
    end;
  end;
  if KeysArea13<>0 then begin
    KeysArea10 := CreateTermKeys(EngArea56Value);
    if KeysArea10=0 then begin
      TermKeysUpdateTermKeys19('Error reopening log file', 1);
    end;
  end;
end;


{ Update Letter3, UserArea76 and call WriteColourAt. }
procedure TermKeysUpdateTermKeys16(Arg12: byte; Arg2: byte; Arg5: TStr1; Arg4: TStr80);
var
  Value21: byte;
  Letter3: char;  { letter3 }

begin
  Letter3 := UserArea76;
  WriteColourAt(Arg12, Arg2, UserArea28, Arg4);                       { Display the text with its screen attribute. }
  Value21 := pos(UpdateApmiApmo4(Arg5), UpdateApmiApmo4(Arg4));
  if Value21>0 then begin
    PutCellAttr(Arg12+Value21-1, Arg2, ModeArea37);
  end;
  UserArea76 := Letter3;
end;


{ Write "Select name style, ESC to edit". }
procedure TermKeysUpdateSelect2(var Arg4);
var
  Letter: char;  { letter }
  Temp2: TByteArray1;  { temp2 }
  Temp66: TByteArray102;  { temp66 }
  Temp67: TByteArray102;  { temp67 }
  Temp68: TStr50 absolute Temp67;  { StrUtilGetStrUtil42 result }
  Temp69: TFields33 absolute Temp67;
  Temp70: TStr50 absolute Temp66;  { UpdateApmiApmo4 result }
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


{ Compute the result using StartupGetStartup5. }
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


{ Call PutString and TermEngClearBuffer. }
procedure TermKeysUpdateTermKeys17;
var
  Total12: TStr9;  { total12 }
  Temp43: TByteArray6;  { temp43 }

begin
  if SetuArea10=187 then begin
    Total12 := '+'+VideHelpGetVideHelp(TermKeysGetTermKeys35);
  end else begin
    Total12 := '-';
  end;
  PutString(EngArea8, 'T001;'+ZeroPad(word(StarArea12), 2)+';'+Total12+';'+FidoArea15);
  TermEngClearBuffer;
end;


{ Update Temp73, Temp78, Temp75 and call ChangeFaxTabl. }
procedure TermKeysUpdateDirectory(Arg6: string; Arg4: byte);
var
  Temp51: TByteArray1;  { temp51 }
  Temp73: TStr6;  { argument to GetEnv }
  Temp74: TByteArray1;  { temp74 }
  Temp75: TStr128;  { argument to CostCompClearCostComp3 }
  Num11: word;
  Idx: integer;
  Temp76: TByteArray4;  { temp76 }
  Num12: word;
  Num13: word;
  Temp77: TByteArray6;  { temp77 }
  Num14: word;
  Temp78: string;  { GetEnv result }
  ArgView15: byte absolute Arg6;
  Value22: byte absolute Temp78;
  Value23: byte absolute Temp75;
  Temp79: TByteArray8 absolute Num13;
  Temp80: TByteArray8 absolute Num14;

begin
  Temp73 := 'PROMPT';
  if ArgView15<>0 then begin
    if not ChangeFaxTabl(Arg6) then begin
      TermKeysUpdateTermKeys19('Could not change to directory', 1);
    end;
  end else begin
    ChangeFaxTabl(FileArea17);
  end;
  CostCompUpdateCostComp3(Num13);
  if Num13<>0 then begin
    Temp78 := GetEnv(Temp73);
    Temp75 := Temp78+'[TE] ';
    Num11 := Num12;
    if Value22<Value23 then begin
      inc(Num11, Value23-Value22);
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


{ Write "Select keyboard action". }
procedure UpdateKeyboard;

begin
  CallArea4 := ShowDialogs('Select keyboard action               ', 'Edit current keyboard ('+KeysArea25+'.KBD)',
    'Load new keyboard', 0, 1);
  if CallArea4=1 then begin
    UpdateTextEdit(KeysArea25, 0, 0);
  end else if CallArea4=2 then begin
    TermScrUpdateTermScr9;
  end;
end;


{ Return Num2. }
function TermKeysGetTermKeys36: word;
var
  Total2: longint;  { total2 }
  Total12: longint;  { total12 }
  Num2: word absolute Total2;

begin
  Total2 := KeysArea23;
  Total12 := KeysArea31;
  Total2 := Total2-Total12;
  if Total2<0 then begin
    Total2 := 22;
  end;
  TermKeysGetTermKeys36 := Num2;
end;

end.
