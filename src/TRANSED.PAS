{ Translation table editor and file converter. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit TransEd;
interface
uses TTypes;
procedure TransEdUpdate;
procedure TransEdUpdate2;
procedure TransEdUpdate3(Arg: byte);
procedure TransEdUpdate4(Arg: byte);
procedure TransEdUpdate5;
procedure TransEdUpdate9;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermHelp, TermUI, RegInfo, TermUtil, TermLogo, TermEng, WinPick, KeyInput, TaskEnv,
  Windows, MenuFmt, StrUtil, StrCase, OpCrt;
var
  TranBufBuffer: array[0..1] of byte absolute TranBuf;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  Slot65: longint absolute RandSeed;
  TranFlag2Buffer: array[0..1] of byte absolute TranFlag2;
  TranFlag3Buffer: array[0..1] of byte absolute TranFlag3;
  HelpFlag4View: TStr46 absolute HelpFlag4;
  RegIFlag5Buffer: array[0..1] of byte absolute RegIFlag5;
  CallNumValue: byte absolute CallNum;
  CallNumCount: longint absolute CallNum;
  PhonNum3Value: byte absolute PhonNum3;
  ImpoFlag8Text: string absolute ImpoFlag8;
  HostBuf3Buffer: array[0..1] of TStr79 absolute HostBuf3;
  HostFlag41Buffer: array[0..1] of byte absolute HostFlag41;
  HostFlag41View: TStr79 absolute HostFlag41;
{ Include one character in the running CRC. }
function UpdateCrc32(CurByte: byte; CurCrc: longint): longint; inline($5B/$5A/$59/$52/$53/$31/$CB/$30/$FF/$D1/$E3/$D1/$E3/
$03/$1E/>RegINum/$8B/$07/$8B/$4F/$02/$5B/$5A/$51/$B9/$08/$00/$D1/$EA/$D1/$DB/$E2/$FA/$81/$E2/$FF/$00/$59/$31/$D8/$89/
$CB/$31/$DA);
{ Allow for the current screen height. }
procedure TransEdUpdate;
begin
  CallNumCount := 131074;
  if DirectVideo<>0 then begin
    while CallNum<41 do begin
      ProcessWindows2(CentreCol - CallNum, ((word(ScreenRows) - 1) shr 1) - SetuNum4, CentreCol + CallNum, (((word(
  ScreenRows) - 1) shr
1) + SetuNum4) + 1, random(16), 219);
      inc(CallNum, 2);
      inc(SetuNum4);
      if ((word(ScreenRows) - 1) shr 1)<SetuNum4 then begin
        SetuNum4 := (ScreenRows - 1) shr 1;
      end;
      WaitMillis(1);
    end;
  end;
end;
{ Allow for the width of the current screen. }
procedure TransEdUpdate2;
begin
  RunWindows4;
  TransEdUpdate;
  UserFlag50 := 14;
  PositionWindows2;
  Slot65 := 100;
  for CallNum := 1 to (word(ScreenRows) - 1) * 8 do begin
    SetuNum4 := RunStrUtil(3);
    if SetuNum4<2 then begin
      UserFlag50 := 7;
    end else begin
      UserFlag50 := 15;
    end;
    WriteAt(RunStrUtil(ScreenCols) + 1, RunStrUtil(ScreenRows) + 1, chr(TranBufBuffer[RunStrUtil(3)]));
  end;
  DrawLogo(ScreenRows - 7);
  if WindFlag13=0 then begin
    ColourRect(1, 1, ScreenCols, ScreenRows, 7);
  end;
  DrawWindows(CentreCol - 20, 4, CentreCol + 19, 12, TranFlag4, 3, 1);
  UserFlag50 := TranFlag5;
  WriteAt(CentreCol - 13, 6, GetStrUtil14('oVí◊¯7@√ü£wπ'#9'”~[em;⁄ò!óÄz', 98190, -1161921180));
  WriteAt(CentreCol - 4, 8, GetStrUtil14('üWÇîö*F', 85010, -1161940970));
  WriteAt(CentreCol - 15, 10, GetStrUtil14('€ˆƒÓe'#11'!H∞q>ﬁ±õ^Ñ='#0'@ Gyˆ'#6'G $ùÿµ', 42705, -1161922881));
  WaitTicks(100);
  UserFlag50 := 7;
  PositionWindows2;
end;
{ Trans ed update. }
procedure TransEdUpdate3(Arg: byte);
var
  Buf194: array[1..4] of byte; Total8: longint absolute Buf194; Val: byte; Val2: byte absolute Val; Buf195: array[1..3]
  of byte; Total9: longint absolute Buf195; Val3: byte; Val4: byte absolute Val3; Buf196: array[1..185] of byte; Buf197:
  array[1..2] of record v: byte; f: array[1..22] of byte end absolute Buf196; Buf198: array[1..2] of TStr22 absolute
  Buf196; Buf199: array[1..2] of byte; Num6: word absolute Buf199; Buf200: array[1..6] of byte; Val5: byte; Val6: byte
  absolute Val5; Buf201: array[1..149] of byte; Val7: byte absolute Buf201; Buf202: array[1..128] of byte; Temp: file
  absolute Buf202; Temp2: FByte absolute Buf202; Buf203: array[1..4] of byte; Total10: longint absolute Buf203; Buf204:
  array[1..4] of byte; Val8: byte; Total11: longint absolute Val8; Val9: byte; Val10: byte absolute Val9; Buf205:
  array[1..2] of byte; Val11: byte; Total12: longint absolute Val11; Val12: byte; Val13: byte absolute Val12; Buf206:
  array[1..8] of byte; Val14: byte absolute Buf206; Buf207: array[1..466] of byte; Val15: byte; Temp3: string absolute
  Val15; Buf208: array[1..153] of byte; Temp4: string absolute Buf208; Buf209: array[1..102] of byte; Temp5: string
  absolute Buf209; Buf210: array[1..152] of byte; Val16: byte; Temp6: string absolute Val16; Buf211: array[1..23] of byte;
  Val17: byte absolute Buf211; Buf212: array[1..6] of byte; Val18: byte absolute Buf212; Buf213: array[1..80] of byte;
  Val19: byte absolute Buf213; Buf214: array[1..128] of byte; Temp7: file absolute Buf214; Temp8: FByte absolute Buf214;
  Buf215: array[1..4] of byte; Total13: longint absolute Buf215; Val20: byte; Val21: byte absolute Val20; Buf216:
  array[1..3] of byte; Total14: longint absolute Buf216; Val22: byte; Val23: byte absolute Val22; Val24: byte; Buf217:
  array[1..160] of byte; Val25: byte; Temp9: string absolute Val25; Val26: byte; Buf218: array[1..4] of byte; Val27: byte;
  Val28: byte absolute Val27; Temp10: string absolute Val27; Buf219: array[1..79] of byte; Val29: byte absolute Buf219;
  Buf220: array[1..128] of byte; Temp11: file absolute Buf220; Temp12: FByte absolute Buf220; Buf221: array[1..52] of
  byte; Buf222: array[0..1] of byte absolute Buf221; Val30: byte absolute Buf221; Temp13: TStr50 absolute Buf221; Buf223:
  array[1..52] of byte; Temp14: TStr50 absolute Buf223; Buf224: array[1..52] of byte; Val31: byte absolute Buf224;
  Temp15: TStr50 absolute Buf224; Val32: byte; Val33: byte absolute Val32;
  { Allow for the width of the current screen. }
  function TransEdGet(Temp16: string): string;
  begin
    TransEdGet := StrUtilGet(Temp16, 11 - (((TOctetView5(Temp16).v) + 1) shr 1));
  end;
begin
  if TranFlag8=1 then begin
    FileFlag32 := 113;
  end else begin
    FileFlag32 := 112;
  end;
  UserFlag50 := 7;
  PositionWindows2;
  ProcessWindows2(1, 5, ScreenCols, ScreenRows - 2, 7, TranFlag16);
  if (Arg<>0) and (StarFlag17=7) then begin
    CallNum := ScreenCols - 48;
    DrawWindows(CallNumValue, 6, ScreenCols - 1, 11, ConfFlag30, 3, 1);
    WriteColourAt(CallNum + 30, 6, HostFlag27, chr(HelpFlag3)+' Registered to '+chr(HelpFlag2));
    PutCellAttr(CallNum + 30, 6, ConfFlag30);
    PutCellAttr(CallNum + 46, 6, ConfFlag30);
    if SetuFlag63<>0 then begin
      UserFlag50 := UserFlag9;
    end else begin
      UserFlag50 := 8;
    end;
    WriteAt(CallNum + 1, 7, ' '+PadRight(CentreText(TrimRight(copy(RegistrationLine(1, 0), 1, 44)), 22), 45));
    WriteAt(CallNum + 1, 8, ' '+PadRight(CentreText(TrimRight(copy(RegistrationLine(2, 0), 1, 44)), 22), 45));
    WriteAt(CallNum + 1, 9, ' '+PadRight(CentreText(TrimRight(copy(RegistrationLine(3, 0), 1, 44)), 22), 45));
    WriteAt(CallNum + 1, 10, ' '+PadRight(CentreText(TrimRight(copy(RegistrationLine(4, 0), 1, 44)), 22), 45));
  end;
  UserFlag50 := 7;
  if StarFlag5=0 then begin
    InfoArea198 := '€€€∞    €€€€€∞';
    HostFlag41View := ' €€∞    €€∞';
    InfoArea199 := ' €€∞    €€€€€∞';
    InfoArea200 := ' €€∞       €€∞';
    FidoArea3 := ' €€∞ €∞ €€€€€∞';
    CallTotal3 := 0;
    for CallNum := 1 to HostFlag41 do begin
      CallTotal3 := HostFlag41Buffer[CallNum] + CallTotal3;
    end;
    if CallTotal3<>1388 then begin
      TermUtilReadDate2;
    end;
    if StarFlag17=7 then begin
      PhonNum3 := ScreenCols - 26;
    end else begin
      PhonNum3 := ScreenCols - 16;
    end;
    for CallNum := 1 to 5 do begin
      WriteAt(PhonNum3Value, (word(ScreenRows) - 8) + CallNum, ReplaceChars(HostBuf3Buffer[CallNum], [32], TranFlag16));
    end;
    if StarFlag17=7 then begin
      InfoArea198 := '€€€€€€∞';
      HostFlag41View := '€€∞ €€∞';
      InfoArea199 := '€€€€€€∞';
      InfoArea200 := '€€∞';
      FidoArea3 := '€€∞';
      for CallNum := 1 to 5 do begin
        WriteAt(ScreenCols - 8, (word(ScreenRows) - 8) + CallNum, ReplaceChars(HostBuf3Buffer[CallNum], [32],
  TranFlag16));
      end;
    end else begin
      if Arg<>0 then begin
        assign(Temp7, UtilArea11+GetStrUtil14('∂Ÿæ', 15300, -1161944563));
        reset(Temp7, 1001);
        read(Temp8, Val19);
        close(Temp7);
        Slot65 := Total11;
        for CallNum := ofs(Val18) to ofs(Val10) do begin
          mem[sseg: CallNum] := (mem[sseg: CallNum]) xor random(256);
        end;
        Total10 := -1;
        for CallNum := ofs(Val18) to ofs(Val13) do begin
          Total10 := UpdateCrc32(mem[sseg: CallNum], Total10);
        end;
        if (ioresult=0) and (Val17=0) and (Val14=0) and (Total10=Total12) then begin
          assign(Temp11, UtilArea11+GetStrUtil14('‹j'#31, 21005, -1161944160));
          reset(Temp11, 256);
          read(Temp12, Val29);
          close(Temp11);
          FidoNum3 := ioresult;
          if FidoNum3=0 then begin
            Slot65 := Total13;
            for CallNum := ofs(Val28) to ofs(Val21) do begin
              mem[sseg: CallNum] := (mem[sseg: CallNum]) xor random(256);
            end;
            Total10 := -1;
            for CallNum := ofs(Val28) to ofs(Val23) do begin
              Total10 := UpdateCrc32(mem[sseg: CallNum], Total10);
            end;
            if (Total10<>Total14) or (UtilArea<>Temp10) then begin
              FidoNum3 := 1;
            end;
          end;
          if FidoNum3=0 then begin
            ProcessWindows2(2, ScreenRows - 19, 25, ScreenRows - 3, 112, 32);
            ImpoFlag8Text := RepeatChar(TranFlag, 22);
            WriteAt(3, ScreenRows - 19, ImpoFlag8Text);
            WriteAt(3, ScreenRows - 13, ImpoFlag8Text);
            WriteAt(5, ScreenRows - 17, 'Local distributor:');
            WriteAt(3, ScreenRows - 15, TransEdGet(Temp9));
          end else begin
            ProcessWindows2(2, ScreenRows - 11, 25, ScreenRows - 3, 112, 32);
          end;
          WriteAt(3, ScreenRows - 11, 'Our distribution team:');
          Val31 := 0;
          Temp13 := Temp6;
          if Val30>22 then begin
            Val33 := 22;
            while (Val33>1) and (Buf222[Val33]<>32) do begin
              dec(Val33);
            end;
            Temp14 := copy(Temp13, Val33 + 1, 22);
            delete(Temp13, Val33, 50);
            Temp15 := Temp5;
          end else begin
            Temp14 := Temp5;
          end;
          WriteAt(3, ScreenRows - 9, TransEdGet(Temp13));
          WriteAt(3, ScreenRows - 8, TransEdGet(Temp14));
          WriteAt(3, ScreenRows - 7, TransEdGet(Temp15));
          Val31 := 0;
          Temp13 := Temp4;
          if Val30>22 then begin
            Val33 := 22;
            while (Val33>1) and (Buf222[Val33]<>32) do begin
              dec(Val33);
            end;
            Temp14 := copy(Temp13, Val33 + 1, 22);
            delete(Temp13, Val33, 50);
            Temp15 := Temp3;
          end else begin
            Temp14 := Temp3;
          end;
          WriteAt(3, ScreenRows - 5, TransEdGet(Temp13));
          WriteAt(3, ScreenRows - 4, TransEdGet(Temp14));
          WriteAt(3, ScreenRows - 3, TransEdGet(Temp15));
        end;
      end;
    end;
  end else begin
    if StarFlag5=1 then begin
      InfoArea198 := '€€∞   €€∞ €€€€€€∞ €€€€∞';
      HostFlag41View := '€€∞   €€∞   €€∞   €€∞';
      InfoArea199 := '€€∞   €€∞   €€∞   €€€∞';
      InfoArea200 := '€€∞   €€∞   €€∞   €€∞';
      FidoArea3 := '€€€€∞ €€∞   €€∞   €€€€∞';
      for CallNum := 1 to 5 do begin
        WriteAt(ScreenCols - 23, (word(ScreenRows) - 8) + CallNum, ReplaceChars(HostBuf3Buffer[CallNum], [32],
  TranFlag16));
      end;
      ProcessWindows2(2, ScreenRows - 11, 25, ScreenRows - 3, 112, 32);
      WriteAt(7, ScreenRows - 11, GetStrUtil14('ú'#12'·Í'#127'≠â„ßôÌ!2A', 32703, -1161951712));
      assign(Temp, UtilArea11+GetStrUtil14('ÿ{Y', 41383, -1161942008));
      reset(Temp, 352);
      FidoNum3 := ioresult;
      if FidoNum3=0 then begin
        read(Temp2, Val7);
        read(Temp2, Val7);
        close(Temp);
        FidoNum3 := ioresult;
        if FidoNum3=0 then begin
          Slot65 := Total8;
          for CallNum := ofs(Val6) to ofs(Val2) do begin
            mem[sseg: CallNum] := (mem[sseg: CallNum]) xor RunStrUtil(256);
          end;
          Total10 := -1;
          for CallNum := ofs(Val6) to ofs(Val4) do begin
            Total10 := UpdateCrc32(mem[sseg: CallNum], Total10);
          end;
          if (Total10<>Total9) or (StarNum<>Num6) then begin
            FidoNum3 := 1;
          end else begin
            for CallNum := 1 to 7 do begin
              WriteAt((11 - ((Buf197[CallNum].v + 1) shr 1)) + 3, (word(ScreenRows) - 10) + CallNum,
Buf198[CallNum]);
            end;
          end;
        end;
      end;
      if FidoNum3<>0 then begin
        UserFlag50 := 7;
        ClearWindow;
        {$I+}writeln(output, GetStrUtil14(
'ÖÙA'#28'}'#24'Ktﬂ\–^°<4VÅ'#0'‡Ç'#9'ú+˚Ût÷=]'#1'¡HiÔıbò-‚5Mgã∫\π“/'#15'øÚF≠8¯'#3'Nà$≈', 92674, -1161913349)); {$I-}
        RunWindows3;
        halt;
      end;
      UserFlag50 := 7;
    end else begin
      if StarFlag5=2 then begin
        InfoArea198 := '€€€€∞ €∞  €∞€∞ €€€∞';
        HostFlag41View := '€€∞€∞ €∞  €∞€∞ €∞  ';
        InfoArea199 := '€€€€∞ €∞  €∞€∞ €€€∞';
        InfoArea200 := '€€∞   €∞  €∞€∞   €∞';
        FidoArea3 := '€€∞   €€∞ €€€∞ €€€∞';
        for CallNum := 1 to 5 do begin
          WriteAt(ScreenCols - 19, (word(ScreenRows) - 8) + CallNum, ReplaceChars(HostBuf3Buffer[CallNum], [32],
  TranFlag16));
        end;
      end else begin
        halt;
      end;
    end;
  end;
  UserFlag50 := TranFlag8;
  ProcessWindows3(1, ScreenRows - 1, TranFlag, ScreenCols);
  if TranFlag8<6 then begin
    WindowsCopyText(1, ScreenRows - 1, '^'+LongStr(TranFlag8 + 10)+chr(TranFlag)+'^'+LongStr(TranFlag8 + 2)+chr(TranFlag)+
  '^'+
LongStr(TranFlag8 + 8)+chr(TranFlag));
    WindowsCopyText(ScreenCols - 2, ScreenRows - 1, '^'+LongStr(TranFlag8 + 8)+chr(TranFlag)+'^'+LongStr(TranFlag8 + 2)+
  chr(
TranFlag)+'^'+LongStr(TranFlag8 + 10)+chr(TranFlag));
  end;
  DrawWindows(1, 1, ScreenCols, 4, FileFlag32, 6, 1);
  UserFlag50 := FileFlag32;
  if StarFlag17=7 then begin
    ImpoFlag8Text := GetStrUtil14('s4∞¨∂>Ê[ƒ'#9'V'#16, 43985, -1161939719)+' ';
  end else begin
    if StarFlag5=1 then begin
      ImpoFlag8Text := GetStrUtil14('í'#11'>'#11, 95323, -1161945068)+' ';
    end else begin
      if StarFlag5=2 then begin
        ImpoFlag8Text := GetStrUtil14(#8'wx'#16'°', 82110, -1161944792);
      end else begin
        ImpoFlag8 := 0;
      end;
    end;
  end;
  ImpoFlag8Text := 'TERMINATE '+ImpoFlag8Text+'˙ The final terminal program ˙ version '+UtilArea;
  WriteAt((CentreCol - (ImpoFlag8 shr 1)) + 1, 2, ImpoFlag8Text);
  WriteAt(CentreCol - 37, 3, GetStrUtil14(
'∂“S'#20#24#14'M•Mˆ—Ñ∏π˙Éy]˝åü‹'#6'¯øWF—S1◊/ÒNbY~ŒQeB≤LX^«€pyÈ¿öï_f—©s◊j÷¸ﬂ'#3'pÆ¡ÃbÌçúÄíΩ', 6402, -1161889439));
end;
{ Trans ed update. }
procedure TransEdUpdate4(Arg: byte);
var
  Val34: byte;
  Val35: byte absolute Val34;
begin
  Val35 := 0;
  SetuFlag9 := 3;
  case Arg of
    1: begin
      TranFlag4 := 25;
      TranFlag5 := 30;
      TranFlag6 := 23;
      TranFlag7 := 31;
      ConfFlag30 := 11;
      TranFlag8 := 1;
      HostFlag27 := 30;
      UserFlag9 := 7;
      SetuFlag10 := 3;
      FileFlag14 := 14;
      SetuFlag11 := 11;
      ConfFlag31 := 113;
      TranFlag9 := 23;
      TranFlag10 := 7;
      TranFlag11 := 79;
      TranFlag12 := 48;
      TranFlag13 := 59;
      TranFlag14 := 113;
      TranFlag15 := 112;
    end;
    2: begin
      TranFlag4 := 48;
      TranFlag5 := 59;
      TranFlag6 := 48;
      TranFlag7 := 62;
      ConfFlag30 := 10;
      TranFlag8 := 4;
      HostFlag27 := 30;
      UserFlag9 := 7;
      SetuFlag10 := 3;
      FileFlag14 := 14;
      SetuFlag11 := 11;
      ConfFlag31 := 112;
      TranFlag9 := 3;
      TranFlag10 := 48;
      TranFlag11 := 32;
      TranFlag12 := 48;
      TranFlag13 := 59;
      TranFlag14 := 112;
      TranFlag15 := 48;
    end;
    3: begin
      SetuFlag9 := 48;
      TranFlag4 := 59;
      TranFlag5 := 62;
      TranFlag6 := 112;
      TranFlag7 := 127;
      ConfFlag30 := 48;
      TranFlag8 := 59;
      HostFlag27 := 62;
      UserFlag9 := 63;
      SetuFlag10 := 59;
      FileFlag14 := 62;
      SetuFlag11 := 14;
      ConfFlag31 := 112;
      TranFlag9 := 27;
      TranFlag10 := 7;
      TranFlag11 := 112;
      TranFlag12 := 27;
      TranFlag13 := 30;
      TranFlag14 := 14;
      TranFlag15 := 2;
    end;
    4: begin
      TranFlag4 := 25;
      TranFlag5 := 30;
      TranFlag6 := 23;
      TranFlag7 := 31;
      ConfFlag30 := 30;
      TranFlag8 := 27;
      HostFlag27 := 30;
      UserFlag9 := 31;
      SetuFlag10 := 31;
      FileFlag14 := 30;
      SetuFlag11 := 31;
      ConfFlag31 := 113;
      TranFlag9 := 7;
      TranFlag10 := 112;
      TranFlag11 := 48;
      TranFlag12 := 48;
      TranFlag13 := 62;
      TranFlag14 := 79;
      TranFlag15 := 23;
    end;
    5: begin
      TranFlag4 := 25;
      TranFlag5 := 30;
      TranFlag6 := 78;
      TranFlag7 := 79;
      ConfFlag30 := 31;
      TranFlag8 := 27;
      HostFlag27 := 31;
      UserFlag9 := 30;
      SetuFlag10 := 31;
      FileFlag14 := 31;
      SetuFlag11 := 31;
      ConfFlag31 := 79;
      TranFlag9 := 31;
      TranFlag10 := 30;
      TranFlag11 := 79;
      TranFlag12 := 30;
      TranFlag13 := 31;
      TranFlag14 := 79;
      TranFlag15 := 23;
    end;
    6: begin
      SetuFlag9 := 23;
      TranFlag4 := 112;
      TranFlag5 := 127;
      TranFlag6 := 48;
      TranFlag7 := 79;
      ConfFlag30 := 112;
      TranFlag8 := 123;
      HostFlag27 := 15;
      UserFlag9 := 112;
      SetuFlag10 := 127;
      FileFlag14 := 116;
      SetuFlag11 := 15;
      ConfFlag31 := 15;
      TranFlag9 := 23;
      TranFlag10 := 30;
      TranFlag11 := 15;
      TranFlag12 := 112;
      TranFlag13 := 113;
      TranFlag14 := 79;
      TranFlag15 := 23;
    end;
    7: begin
      SetuFlag9 := 7;
      TranFlag4 := 7;
      TranFlag5 := 15;
      TranFlag6 := 112;
      TranFlag7 := 15;
      ConfFlag30 := 15;
      TranFlag8 := 7;
      HostFlag27 := 112;
      UserFlag9 := 7;
      SetuFlag10 := 15;
      FileFlag14 := 112;
      SetuFlag11 := 112;
      ConfFlag31 := 112;
      TranFlag9 := 7;
      TranFlag10 := 15;
      TranFlag11 := 112;
      TranFlag12 := 112;
      TranFlag13 := 15;
      TranFlag14 := 15;
      TranFlag15 := 112;
    end;
    8: begin
      SetuFlag9 := 7;
      TranFlag4 := 112;
      TranFlag5 := 127;
      TranFlag6 := 112;
      TranFlag7 := 127;
      ConfFlag30 := 112;
      TranFlag8 := 112;
      HostFlag27 := 15;
      UserFlag9 := 112;
      SetuFlag10 := 127;
      FileFlag14 := 127;
      SetuFlag11 := 112;
      ConfFlag31 := 15;
      TranFlag9 := 7;
      TranFlag10 := 15;
      TranFlag11 := 112;
      TranFlag12 := 112;
      TranFlag13 := 127;
      TranFlag14 := 15;
      TranFlag15 := 112;
    end;
    9: begin
      TranFlag4 := 93;
      TranFlag5 := 94;
      TranFlag6 := 76;
      TranFlag7 := 78;
      ConfFlag30 := 42;
      TranFlag8 := 8;
      HostFlag27 := 47;
      UserFlag9 := 32;
      SetuFlag10 := 42;
      FileFlag14 := 46;
      SetuFlag11 := 11;
      ConfFlag31 := 79;
      TranFlag9 := 112;
      TranFlag10 := 7;
      TranFlag11 := 48;
      TranFlag12 := 19;
      TranFlag13 := 27;
      TranFlag14 := 46;
      TranFlag15 := 71;
    end;
    10: begin
      TranFlag4 := 80;
      TranFlag5 := 93;
      TranFlag6 := 93;
      TranFlag7 := 94;
      ConfFlag30 := 87;
      TranFlag8 := 8;
      HostFlag27 := 92;
      UserFlag9 := 80;
      SetuFlag10 := 94;
      FileFlag14 := 92;
      SetuFlag11 := 80;
      ConfFlag31 := 71;
      TranFlag9 := 87;
      TranFlag10 := 80;
      TranFlag11 := 71;
      TranFlag12 := 93;
      TranFlag13 := 92;
      TranFlag14 := 92;
      TranFlag15 := 93;
    end;
    11: begin
      Val35 := 1;
      TranFlag4 := 176;
      TranFlag5 := 185;
      TranFlag6 := 159;
      TranFlag7 := 155;
      ConfFlag30 := 155;
      TranFlag8 := 1;
      HostFlag27 := 155;
      UserFlag9 := 159;
      SetuFlag10 := 155;
      FileFlag14 := 158;
      SetuFlag11 := 11;
      ConfFlag31 := 207;
      TranFlag9 := 159;
      TranFlag10 := 240;
      TranFlag11 := 224;
      TranFlag12 := 135;
      TranFlag13 := 142;
      TranFlag14 := 113;
      TranFlag15 := 112;
    end;
    12: begin
      Val35 := 1;
      TranFlag4 := 241;
      TranFlag5 := 240;
      TranFlag6 := 159;
      TranFlag7 := 155;
      ConfFlag30 := 185;
      TranFlag8 := 1;
      HostFlag27 := 185;
      UserFlag9 := 176;
      SetuFlag10 := 188;
      FileFlag14 := 185;
      SetuFlag11 := 11;
      ConfFlag31 := 159;
      TranFlag9 := 159;
      TranFlag10 := 240;
      TranFlag11 := 224;
      TranFlag12 := 135;
      TranFlag13 := 142;
      TranFlag14 := 135;
      TranFlag15 := 143;
    end;
    13: begin
      Val35 := 1;
      TranFlag4 := 241;
      TranFlag5 := 240;
      TranFlag6 := 241;
      TranFlag7 := 252;
      ConfFlag30 := 135;
      TranFlag8 := 1;
      HostFlag27 := 142;
      UserFlag9 := 135;
      SetuFlag10 := 143;
      FileFlag14 := 142;
      SetuFlag11 := 11;
      ConfFlag31 := 159;
      TranFlag9 := 139;
      TranFlag10 := 240;
      TranFlag11 := 159;
      TranFlag12 := 135;
      TranFlag13 := 142;
      TranFlag14 := 159;
      TranFlag15 := 176;
    end;
    14: begin
      SetuFlag9 := 7;
      TranFlag4 := 7;
      TranFlag5 := 7;
      TranFlag6 := 112;
      TranFlag7 := 112;
      ConfFlag30 := 7;
      TranFlag8 := 7;
      HostFlag27 := 112;
      UserFlag9 := 7;
      SetuFlag10 := 7;
      FileFlag14 := 7;
      SetuFlag11 := 112;
      ConfFlag31 := 7;
      TranFlag9 := 7;
      TranFlag10 := 15;
      TranFlag11 := 112;
      TranFlag12 := 112;
      TranFlag13 := 112;
      TranFlag14 := 15;
      TranFlag15 := 7;
    end;
  end;
  HostFlag26 := Val35;
end;
{ Trans ed update. }
procedure TransEdUpdate5;
var
  Buf225: array[1..80] of byte;
  Temp17: TStr79 absolute Buf225;
  Buf226: array[1..80] of byte;
  Temp18: TStr79 absolute Buf226;
  Val36: byte;
  Val37: byte absolute Val36;
  Val38: byte;
  Val39: byte absolute Val38;
  { Write the text in the active window. }
  procedure TransEdUpdate6;
  begin
    if Val39<>0 then begin
      if ((SetuNum4 * 16) + CallNum)=(TranFlag2Buffer[(SetuNum4 * 16) + CallNum]) then begin
        UserFlag50 := SetuFlag10;
      end else begin
        UserFlag50 := UserFlag9;
      end;
      if Val37<>0 then begin
        WriteAt((CallNum * 4) + 2, SetuNum4 + 4, ' '+chr(TranFlag2Buffer[(SetuNum4 * 16) + CallNum])+' ');
      end else begin
        WriteAt((CallNum * 4) + 2, SetuNum4 + 4, NumberField(TranFlag2Buffer[(SetuNum4 * 16) + CallNum], 3)+' ');
      end;
    end else begin
      if ((SetuNum4 * 16) + CallNum)=(TranFlag3Buffer[(SetuNum4 * 16) + CallNum]) then begin
        UserFlag50 := SetuFlag10;
      end else begin
        UserFlag50 := UserFlag9;
      end;
      if Val37<>0 then begin
        WriteAt((CallNum * 4) + 2, SetuNum4 + 4, ' '+chr(TranFlag3Buffer[(SetuNum4 * 16) + CallNum])+' ');
      end else begin
        WriteAt((CallNum * 4) + 2, SetuNum4 + 4, NumberField(TranFlag3Buffer[(SetuNum4 * 16) + CallNum], 3)+' ');
      end;
    end;
  end;
  { Write the text in the active window. }
  procedure TransEdUpdate7;
  begin
    UserFlag50 := SetuFlag10;
    WriteAt(13, 1, PadRight(TranArea2, 8));
    UserFlag50 := SetuFlag10;
    WriteAt(13, 1, PadRight(TranArea2, 8));
    WriteAt(13, 2, PadRight(TranArea, 53));
    UserFlag50 := FileFlag14;
    if Val39<>0 then begin
      WriteAt(47, 3, '( Incoming table )');
    end else begin
      WriteAt(47, 3, '( Outgoing table )');
    end;
    for SetuNum4 := 0 to 15 do begin
      for CallNum := 0 to 15 do begin
        TransEdUpdate6;
      end;
    end;
  end;
  { Alt-W settings and help. }
  procedure TransEdUpdate8;
  var
    Buf227: array[1..2] of byte;
    Num7: word absolute Buf227;
    Buf228: array[1..2] of byte;
    Num8: word absolute Buf228;
  begin
    if (ShowTermUtil3(Temp17, ' File to convert ', 0)<>0) and (RunTermUI5(Temp17, 46, 1, 1)<>0) and (ShowTermUtil3(Temp18,
' Output to which file ', 0)<>0) then begin
      assign(ImpoArea5, Temp17);
      reset(ImpoArea5, 1);
      if ioresult=0 then begin
        assign(FileArea7, Temp18);
        rewrite(FileArea7, 1);
        if ioresult=0 then begin
          repeat
            blockread(ImpoArea5, PhonFlag33, 4096, Num7);
            if Val39<>0 then begin
              for CallNum := 1 to Num7 do begin
                RegIFlag5Buffer[CallNum] := TranFlag2Buffer[RegIFlag5Buffer[CallNum]];
              end;
            end else begin
              for CallNum := 1 to Num7 do begin
                RegIFlag5Buffer[CallNum] := TranFlag3Buffer[RegIFlag5Buffer[CallNum]];
              end;
            end;
            blockwrite(FileArea7, PhonFlag33, Num7, Num8);              { Write the buffered data. }
          until (Num7=0) or (Num8<>Num7);
          close(FileArea7);
          ShowErrorMessage('Done', 1);
        end else begin
          ShowErrorMessage('Could not write to file', 1);
        end;
        close(ImpoArea5);
      end else begin
        ShowErrorMessage('Could not open file', 1);
      end;
    end;
  end;
begin
  Val39 := 1;
  Val37 := 1;
  Temp17 := ModeArea13;
  Temp18 := 'XLATE.TXT';
  OpenWindow(CentreCol - 33, 1, CentreCol + 34, 24, ConfFlag30, UserFlag9, 3, 0, HostFlag27, ' Translation editor ');
  RunWindows4;
  TransEdUpdate7;
  UserFlag50 := UserFlag9;
  WriteAt(2, 1, 'Filename :');
  WriteAt(2, 2, 'Comment  :');
  WriteAt(21, 1, '.XLT');
  PutCellAttr(2, 2, FileFlag14);
  WriteAt(4, 21, 'R Reset  L Load  S Save  T Incoming/outgoing  U ASCII/Value');
  PutCellAttr(4, 21, FileFlag14);
  PutCellAttr(13, 21, FileFlag14);
  PutCellAttr(21, 21, FileFlag14);
  PutCellAttr(29, 21, FileFlag14);
  PutCellAttr(50, 21, FileFlag14);
  WriteAt(17, 22, 'X Translate a file using this table');
  PutCellAttr(17, 22, FileFlag14);
  SetHelpTopic('TERMINAT.HLP', '^hAlt-W^n');                            { Select help for this screen. }
  repeat
    UserFlag50 := FileFlag14;
    if Val37<>0 then begin
      WriteAt(2, 3, '('+NumberField((TranPosn2 * 16) + TranPosn, 3)+')');
    end else begin
      WriteAt(2, 3, '( '+chr((TranPosn2 * 16) + TranPosn)+' )');
    end;
    for PhonNum3 := 0 to 2 do begin
      PutCellAttr(word(((TranPosn * 4) + 2) + PhonNum3), TranPosn2 + 4, ConfFlag31);
    end;
    MoveCursor((TranPosn * 4) + 2, TranPosn2 + 4);
    LastKey := ReadKeyCode;
    if LastKey<>27 then begin
      CallNum := TranPosn;
      SetuNum4 := TranPosn2;
      TransEdUpdate6;
      case LastKey of
        315: begin
          ShowContextHelp;
        end;
        13, 32: begin
          if TranPosn>=8 then begin
            PhonNum3 := 2;
          end else begin
            PhonNum3 := 40;
          end;
          if Val39<>0 then begin
            SetuNum4 := ShowWindows(PhonNum3Value, 2, ConfFlag31, ConfFlag30, SetuFlag10, HostFlag27, TranFlag2Buffer[(
  TranPosn2 * 16) + TranPosn], 0);
          end else begin
            SetuNum4 := ShowWindows(PhonNum3Value, 2, ConfFlag31, ConfFlag30, UserFlag9, HostFlag27, TranFlag3Buffer[(
  TranPosn2 * 16) + TranPosn], 0);
          end;
          CallNum := TranPosn;
          SetuNum4 := TranPosn2;
          TransEdUpdate6;
        end;
        67, 99: begin
          SetuNum4 := GetTermEng3(13, 2, 53, TranArea);
        end;
        76, 108: begin
          TermUIWriteBlock(TranArea2);
          TermEngReadBlock3;
          TransEdUpdate7;
        end;
        82, 114: begin
          if Val39<>0 then begin
            for CallNum := 0 to 255 do begin
              TranFlag2Buffer[CallNum] := CallNumValue;
            end;
          end else begin
            for CallNum := 0 to 255 do begin
              TranFlag3Buffer[CallNum] := CallNumValue;
            end;
          end;
          TransEdUpdate7;
        end;
        83, 115: begin
          if ShowTermUtil3(TranArea2, 'Filename', 2)<>0 then begin
            UserFlag50 := SetuFlag10;
            WriteAt(13, 1, PadRight(TranArea2, 8));
            assign(ImpoArea5, ExpandEnv(PhonArea2+TranArea2)+'.XLT');
            rewrite(ImpoArea5, 1);
            if ioresult=0 then begin
              {$I+}blockwrite(ImpoArea5, TranArea, 55); {$I-}
              {$I+}blockwrite(ImpoArea5, TranFlag2, 256); {$I-}
              {$I+}blockwrite(ImpoArea5, TranFlag3, 256); {$I-}
              ImpoFlag8Text := PadRight('', 33);
              {$I+}blockwrite(ImpoArea5, ImpoFlag8Text, 33); {$I-}
              close(ImpoArea5);
              FidoNum3 := ioresult;
              ShowErrorMessage('Tables has been saved', 1);
            end else begin
              ShowErrorMessage('Could not create default tables', 1);
            end;
          end;
        end;
        84, 116: begin
          Val39 := byte(Val39=0);
          TransEdUpdate7;
        end;
        85, 117: begin
          Val37 := byte(Val37=0);
          TransEdUpdate7;
        end;
        88, 120: begin
          TransEdUpdate8;
        end;
        328: begin
          if TranPosn2=0 then begin
            TranPosn2 := 15;
          end else begin
            dec(TranPosn2);
          end;
        end;
        336: begin
          if TranPosn2=15 then begin
            TranPosn2 := 0;
          end else begin
            inc(TranPosn2);
          end;
        end;
        327: begin
          if TranPosn2=0 then begin
            TranPosn := 0;
          end else begin
            TranPosn2 := 0;
          end;
        end;
        335: begin
          if TranPosn2=15 then begin
            TranPosn := 15;
          end else begin
            TranPosn2 := 15;
          end;
        end;
        329: begin
          dec(TranPosn2, 4);
          if TranPosn2<0 then begin
            TranPosn2 := 0;
          end;
        end;
        337: begin
          inc(TranPosn2, 4);
          if TranPosn2>15 then begin
            TranPosn2 := 15;
          end;
        end;
        271: begin
          dec(TranPosn, 4);
          if TranPosn<0 then begin
            TranPosn := 0;
          end;
        end;
        9: begin
          inc(TranPosn, 4);
          if TranPosn>15 then begin
            TranPosn := 15;
          end;
        end;
        331: begin
          dec(TranPosn);
          if TranPosn<0 then begin
            TranPosn := 15;
          end;
        end;
        333: begin
          inc(TranPosn);
          if TranPosn>15 then begin
            TranPosn := 0;
          end;
        end;
      end;
      LastKey := 0;
    end;
  until LastKey=27;
  CloseWindow;
end;
{ Save the screen for the dialogue. }
procedure TransEdUpdate9;
var
  Buf229: array[1..4096] of byte;
  Val40: byte absolute Buf229;
  Buf230: array[1..256] of byte;
  Temp19: text absolute Buf230;
  Buf231: array[1..102] of byte;
  Temp20: TStr100 absolute Buf231;
  Val41: byte;
  Val42: byte absolute Val41;
  Val43: byte;
  Val44: byte absolute Val43;
  Val45: byte;
  Val46: byte absolute Val45;
  Val47: byte;
  Val48: byte absolute Val47;
begin
  FileFlag32 := TranFlag13;
  assign(Temp19, HelpFlag4View+'ALT-Z.HLP');
  {$I+}settextbuf(Temp19, Val40, 4096); {$I-}
  reset(Temp19);
  if ioresult=0 then begin
    Val44 := 1;
    Val46 := 0;
    Val48 := 4;
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, TranFlag13, TranFlag12, 0, 0, 0, '');
    RunWindows4;
    while (byte(eof(Temp19)))=0 do begin
      readln(Temp19, Temp20);
      if UpperText(WordAt(Temp20, 1))='HELPSTART' then begin
        Val42 := 0;
        while ((byte(eof(Temp19)))=0) and (Val42<25) and (UpperText(WordAt(Temp20, 1))<>'HELPEND') do begin
          inc(Val42);
          readln(Temp19, Temp20);
          if UpperText(WordAt(Temp20, 1))<>'HELPEND' then begin
            WriteAt(1, Val42, copy(Temp20, 1, 80));
          end;
        end;
      end else begin
        if UpperText(WordAt(Temp20, 1))='HIGHLIGHT' then begin
          ColourRect(word(LeadingNumber(WordAt(Temp20, 2))), word(LeadingNumber(WordAt(Temp20, 3))), word(
LeadingNumber(WordAt(Temp20, 4))), word(LeadingNumber(WordAt(Temp20, 5))), TranFlag13);
        end;
      end;
    end;
    close(Temp19);
  end else begin
    Val44 := 0;
    Val46 := 1;
    Val48 := 3;
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, TranFlag13, TranFlag12, 3, 0, 0, '');
    RunWindows4;
    UserFlag50 := TranFlag12;
    WriteAt(1, 1, 'Alt-A SmartNote           Alt-=  Load keymap       Alt-1  Sound        on/off');
    WriteAt(1, 2, 'Alt-B Scrollback buffer   Ct-End Send BREAK        Alt-2  ANSI music   on/off');
    WriteAt(1, 3, 'Alt-C Clear screen        ScrLck Doorway mode      Alt-3  Statusline   on/off');
    WriteAt(1, 4, 'Alt-D Dialing directory   Pg-Dn  Download          Alt-4  Usage log    on/off');
    WriteAt(1, 5, 'Alt-E Local echo          Pg-Up  Upload            Alt-5  Add linefeed on/off');
    WriteAt(1, 6, 'Alt-F File manager                                 Alt-6  IEMSI        on/off');
    WriteAt(1, 7, 'Alt-G Run script          Alt-O  Configuration     Alt-7  Change Ctrl  on/off');
    WriteAt(1, 8, 'Alt-H Hang-up phone       Alt-P  Comm Parameters   Alt-8  Change Alt   on/off');
    WriteAt(1, 9, 'Alt-I Screen Image                                 Alt-9  Change Sh+Ct on/off');
    WriteAt(1, 10, 'Alt-J Jump to DOS shell   Alt-X  Terminate         Alt-0  Auto capture on/off');
    WriteAt(1, 11, 'Alt-K String grabber');
    WriteAt(1, 12, 'Alt-L Capture on/off                               Alt-F1 Statusline left');
    WriteAt(1, 13, 'Alt-M Init/Screen/Host                             Alt-F2 Statusline right');
    WriteAt(1, 14, 'Alt-N Send username           Ctrl-Shift-F1        Alt-F3 Pause');
    WriteAt(1, 15, 'Alt-Q Quit autologin          Online manual        Alt-F4 IEMSI server');
    WriteAt(1, 16, 'Alt-R Download path                                Alt-F5 File tagger');
    WriteAt(1, 17, 'Alt-S Send password                                Alt-F6 Tag menu');
    WriteAt(1, 18, 'Alt-T Terminal emulation   Press F1 in any menu    Alt-F7 Point system');
    WriteAt(1, 19, 'Alt-U System information    to get online help     Alt-F8 Hostmode');
    WriteAt(1, 20, 'Alt-V VISIBLE FAST (tm)                            Alt-F9 History strings');
    WriteAt(1, 21, 'Alt-W Translate editor                             AltF10 CD audio player');
    WriteAt(1, 22, 'Alt-Y Chat Mode                                    AltF11 Run editor');
    WriteAt(1, 23, 'Alt-Z Help menu           Sh-Esc Runtime info      AltF12 Fax manager');
    UserFlag50 := TranFlag13;
    WriteAt(25, 0, chr(UserFlag3));
    WriteAt(25, 24, chr(UserFlag4));
    WriteAt(50, 0, chr(UserFlag3));
    WriteAt(50, 24, chr(UserFlag4));
    ProcessWindows(25, 1, 25, 23, DialFlag4);
    ProcessWindows(50, 1, 50, 23, DialFlag4);
    ColourRect(1, 1, 5, 23, FileFlag32);
    ColourRect(27, 1, 32, 10, FileFlag32);
    ColourRect(52, 1, 57, 23, FileFlag32);
    ColourRect(27, 23, 32, 23, FileFlag32);
    ColourRect(34, 18, 35, 18, FileFlag32);
    ColourRect(31, 14, 43, 14, FileFlag32);
    DrawWindows(29, 13, 45, 16, TranFlag12, 1, 0);
  end;
  ColourRect(((Val44 + 71) + Val46) + ((shortint(byte(EngFlag23=0))) * Val48), Val44 + 1, (Val44 + 73) + ((
shortint(byte(EngFlag23=0))) * 4), Val44 + 1, FileFlag32);
  ColourRect(((Val44 + 71) + Val46) + ((shortint(byte(KeysFlag2=0))) * Val48), Val44 + 2, (Val44 + 73) + ((
shortint(byte(KeysFlag2=0))) * 4), Val44 + 2, FileFlag32);
  ColourRect(((Val44 + 71) + Val46) + ((shortint(byte(KeysFlag24=0))) * Val48), Val44 + 3, (Val44 + 73) + ((
shortint(byte(KeysFlag24=0))) * 4), Val44 + 3, FileFlag32);
  ColourRect(((Val44 + 71) + Val46) + ((shortint(byte(EngFlag32=0))) * Val48), Val44 + 4, (Val44 + 73) + ((
shortint(byte(EngFlag32=0))) * 4), Val44 + 4, FileFlag32);
  ColourRect(((Val44 + 71) + Val46) + ((shortint(byte(KeysFlag25=0))) * Val48), Val44 + 5, (Val44 + 73) + ((
shortint(byte(KeysFlag25=0))) * 4), Val44 + 5, FileFlag32);
  ColourRect(((Val44 + 71) + Val46) + ((shortint(byte(KeysFlag17=0))) * Val48), Val44 + 6, (Val44 + 73) + ((
shortint(byte(KeysFlag17=0))) * 4), Val44 + 6, FileFlag32);
  ColourRect(((Val44 + 71) + Val46) + ((shortint(byte(SetuFlag46=0))) * Val48), Val44 + 7, (Val44 + 73) + ((
shortint(byte(SetuFlag46=0))) * 4), Val44 + 7, FileFlag32);
  ColourRect(((Val44 + 71) + Val46) + ((shortint(byte(SetuFlag47=0))) * Val48), Val44 + 8, (Val44 + 73) + ((
shortint(byte(SetuFlag47=0))) * 4), Val44 + 8, FileFlag32);
  ColourRect(((Val44 + 71) + Val46) + ((shortint(byte(SetuFlag48=0))) * Val48), Val44 + 9, (Val44 + 73) + ((
shortint(byte(SetuFlag48=0))) * 4), Val44 + 9, FileFlag32);
  ColourRect(((Val44 + 71) + Val46) + ((shortint(byte(KeysFlag22=0))) * Val48), Val44 + 10, (Val44 + 73) + ((
shortint(byte(KeysFlag22=0))) * 4), Val44 + 10, FileFlag32);
  while KeyReady=0 do begin
    RunTaskEnv2;
  end;
  KeysNum := ReadKeyCode;
  if KeysNum<256 then begin
    KeysNum := 0;
  end;
  LastKey := 0;
  CloseWindow;
end;
end.
