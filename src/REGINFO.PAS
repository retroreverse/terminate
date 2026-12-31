{ Distribution and registration information. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit RegInfo;
interface
uses TTypes;
procedure InitRegInfo;
function RegistrationLine(LineNo: byte; UseDefault: byte): string;
function MissingUserInfo: byte;
procedure ReadUserRecords;
procedure UpdateDistributionFile(Arg: byte);
procedure WaitForIdle(Arg: word);
implementation
uses Dos, Overlay, TermCnst, TermVars, TermUI, Startup, TermUtil, FileUtil, TaskEnv, Windows, MenuFmt, StrUtil, HexTools,
  OpCrt;
type
  TBlock113=record case byte of 0: (p: array[0..274] of byte; v: array[0..1] of byte) end; PField=^TBlock113;
  TBlock1132=record case byte of 0: (p: array[0..274] of byte; v: string) end; PField2=^TBlock1132;
  TBlock1133=record case byte of 0: (p: array[0..274] of byte; v: TStr50) end; PField3=^TBlock1133;
  TDataFields=record case byte of 0: (p: array[0..299] of byte; v: byte) end; PField4=^TDataFields;
  TDataFields2=record case byte of 0: (p: array[0..300] of byte; v: byte) end; PField5=^TDataFields2;
  TDataFields3=record case byte of 0: (p: array[0..301] of byte; v: byte) end; PField6=^TDataFields3;
  TDataFields4=record case byte of 0: (p: array[0..302] of byte; v: byte) end; PField7=^TDataFields4;
  TBlock130=record case byte of 0: (p: array[0..303] of byte; v: byte) end; PField8=^TBlock130;
  TBlock156=record case byte of 0: (p: array[0..341] of byte; v: longint) end; PField9=^TBlock156;
  TDataFields5=record case byte of 0: (p: array[0..345] of byte; v: byte) end; PField10=^TDataFields5;
  TDataFields6=record case byte of 0: (p: array[0..346] of byte; v: byte) end; PField11=^TDataFields6;
  TDataFields7=record case byte of 0: (p: array[0..347] of byte; v: byte) end; PField12=^TDataFields7;
  TDataFields8=record case byte of 0: (p: array[0..90] of byte; v: byte) end; PField13=^TDataFields8;
  TBlock76=record case byte of 0: (p: array[0..117] of byte; v: byte) end; PField14=^TBlock76;
  TDataFields9=record case byte of 0: (p: array[0..121] of byte; v: array[0..1] of byte) end; PField15=^TDataFields9;
  TDataFields10=record case byte of 0: (p: array[0..121] of byte; v: byte) end; PField16=^TDataFields10;
  TDataFields11=record case byte of 0: (p: array[0..121] of byte; v: string) end; PField17=^TDataFields11;
  TDataFields12=record case byte of 0: (p: array[0..121] of byte; v: TStr50) end; PField18=^TDataFields12;
  TDataFields13=record case byte of 0: (p: array[0..172] of byte; v: array[0..1] of byte) end; PField19=^TDataFields13;
  TDataFields14=record case byte of 0: (p: array[0..172] of byte; v: string) end; PField20=^TDataFields14;
  TDataFields15=record case byte of 0: (p: array[0..172] of byte; v: TStr50) end; PField21=^TDataFields15;
  TDataFields16=record case byte of 0: (p: array[0..223] of byte; v: array[0..1] of byte) end; PField22=^TDataFields16;
  TDataFields17=record case byte of 0: (p: array[0..223] of byte; v: string) end; PField23=^TDataFields17;
  TDataFields18=record case byte of 0: (p: array[0..223] of byte; v: TStr50) end; PField24=^TDataFields18;
var
  StarTotalPtr: pointer absolute StarTotal;
  Slot65: longint absolute RandSeed;
  ReleaseLineOneBuffer: array[0..1] of byte absolute ReleaseLineOne;
  ReleaseLineTwoBuffer: array[0..1] of byte absolute ReleaseLineTwo;
  ReleaseLineThreeBuffer: array[0..1] of byte absolute ReleaseLineThree;
  ReleaseLineFourBuffer: array[0..1] of byte absolute ReleaseLineFour;
  RegIFlag5Buffer: array[0..1] of byte absolute RegIFlag5;
  ImpoFlag8Text: string absolute ImpoFlag8;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Include one character in the running CRC. }
function UpdateCrc32(CurByte: byte; CurCrc: longint): longint; inline($5B/$5A/$59/$52/$53/$31/$CB/$30/$FF/$D1/$E3/$D1/$E3/
$03/$1E/>RegINum/$8B/$07/$8B/$4F/$02/$5B/$5A/$51/$B9/$08/$00/$D1/$EA/$D1/$DB/$E2/$FA/$81/$E2/$FF/$00/$59/$31/$D8/$89/
$CB/$31/$DA);
{ Init reg info. }
procedure InitRegInfo;
var
  Buf194: array[1..128] of byte;
  Val: byte absolute Buf194;
  Temp: file absolute Buf194;
  Temp2: FByte absolute Buf194;
  Val2: byte;
  Val3: byte absolute Val2;
  Buf195: array[1..129] of byte;
  Val4: byte absolute Buf195;
  Temp3: file absolute Buf195;
  Temp4: FByte absolute Buf195;
  Buf196: array[1..4] of byte;
  Total8: longint absolute Buf196;
  Addr: pointer absolute Buf196;
  Buf197: array[1..4] of byte;
  Total9: longint absolute Buf197;
  { Start the directory search. }
  procedure ReadDistributionData;
  begin
    UserArea2 := UtilArea11+GetStrUtil13('Iõâ', 1928);
    RegIFlag3 := 1;
    findfirst(UserArea2, 32, SearchRec(ConfBuf9View));
    if DosStatus=0 then begin
      RegITotal := NodeTotal2;
      RegITotal2 := DialTotal5;
    end;
    assign(Temp3, UserArea2);
    setfattr(Val4, 32);
    FidoNum3 := ioresult;
    reset(Temp3, 354);
    FidoNum3 := ioresult;
    if FidoNum3=0 then begin
      getmem(Addr, 354);
      Total9 := -1;
      for SetuNum4 := 1 to 11 do begin
        fillchar(Addr^, 354, 0);
        read(Temp4, POctetAt03(Total8)^);
        PhonNum3 := ioresult;
        for CallNum := ofs(Addr^) to ofs(POctetAt349(Total8)^.v) do begin
          Total9 := UpdateCrc32(mem[seg(Addr^): CallNum], Total9);
        end;
        if SetuNum4=1 then begin
          if ((mem[seg(Addr^): ofs(POctetAt11(Total8)^.v)])=70) and ((mem[seg(Addr^): ofs(POctetAt27(Total8)^.v)])=47)
  and ((
mem[seg(Addr^): ofs(POctetAt202(Total8)^.v)])=46) then begin
            TermUtilAssignFile7;
          end;
        end else begin
          if SetuNum4=2 then begin
            FileFlag32 := mem[seg(Addr^): ofs(Addr^)];
            if ((mem[seg(Addr^): ofs(POctetAt1(Total8)^.v)])=FileFlag32) and ((mem[seg(Addr^): ofs(POctetAt2(
Total8)^.v)])=FileFlag32) and ((mem[seg(Addr^): ofs(POctetAt3(Total8)^.v)])=FileFlag32) and ((mem[seg(Addr^): ofs(
  POctetAt4(
Total8)^.v)])=FileFlag32) then begin
              inc(Total9, 804);
            end;
          end else begin
            if SetuNum4=11 then begin
              FileFlag32 := mem[seg(Addr^): ofs(PField4(Total8)^.v)];
              if ((mem[seg(Addr^): ofs(PField5(Total8)^.v)])=FileFlag32) and ((mem[seg(Addr^): ofs(PField6(
Total8)^.v)])=FileFlag32) and ((mem[seg(Addr^): ofs(PField7(Total8)^.v)])=FileFlag32) and ((mem[seg(Addr^): ofs(PField8(
Total8)^.v)])=FileFlag32) then begin
                inc(Total9, 402);
              end;
              if ((mem[seg(Addr^): ofs(PField10(Total8)^.v)])=220) and ((mem[seg(Addr^): ofs(PField11(
Total8)^.v)])=100) and ((mem[seg(Addr^): ofs(PField12(Total8)^.v)])=217) and ((mem[seg(Addr^): ofs(POctetAt349(
Total8)^.v)])=233) then begin
                TermUtilAssignFile7;
              end;
            end;
          end;
        end;
      end;
      if (Total9<>(PLongAt350(Total8)^.v)) or (PhonNum3<>0) then begin
        exit;
      end;
      {$I+}close(Temp3); {$I-}
      {$I+}reset(Temp3, 354); {$I-}
      for CallNum := 1 to 4 do begin
        {$I+}read(Temp4, POctetAt03(Total8)^); {$I-}
      end;
      {$I+}close(Temp3); {$I-}
      for CallNum := ofs(PField13(Total8)^.v) to ofs(POctetAt353(Total8)^.v) do begin
        mem[seg(Addr^): CallNum] := (mem[seg(Addr^): CallNum]) xor 255;
      end;
      Slot65 := 7;
      for CallNum := ofs(PField13(Total8)^.v) to ofs(POctetAt353(Total8)^.v) do begin
        mem[seg(Addr^): CallNum] := (mem[seg(Addr^): CallNum]) xor RunStrUtil(256);
      end;
      Slot65 := 12892;
      for CallNum := ofs(PField13(Total8)^.v) to ofs(POctetAt353(Total8)^.v) do begin
        mem[seg(Addr^): CallNum] := (mem[seg(Addr^): CallNum]) xor RunStrUtil(256);
      end;
      Slot65 := 871237892;
      for CallNum := ofs(PField13(Total8)^.v) to ofs(POctetAt353(Total8)^.v) do begin
        mem[seg(Addr^): CallNum] := (mem[seg(Addr^): CallNum]) xor RunStrUtil(256);
      end;
      Total9 := -1;
      for CallNum := ofs(PField13(Total8)^.v) to ofs(POctetAt349(Total8)^.v) do begin
        Total9 := UpdateCrc32(mem[seg(Addr^): CallNum], Total9);
      end;
      if (PLongAt350(Total8)^.v)<>Total9 then begin
        exit;
      end;
      TermUtilAssignFile5(Val);
      if FileFlag32<>0 then begin
        exit;
      end;
      if PField17(Total8)^.v=GetStrUtil13('˝æzoΩÕ|qÒ*J€N', 10001) then begin
        exit;
      end;
      if PField17(Total8)^.v=GetStrUtil13('Êj·D'#2'@Ö‹'#14'á]»ÃÍbœ\/', 7777) then begin
        exit;
      end;
      if PField17(Total8)^.v=GetStrUtil14('’'#27'K\Ä}¶Ÿ.¥', 57975, -1161950315) then begin
        exit;
      end;
      if PField17(Total8)^.v=GetStrUtil14('~Ù'#6, 80993, -1161941218) then begin
        exit;
      end;
      if PField17(Total8)^.v=GetStrUtil14('ŸôNWéï°¯üH#'#25'ë'#25'ë', 30229, -1161950732) then begin
        exit;
      end;
      if PField17(Total8)^.v=GetStrUtil14('ßAæ∑QÏ'#21#28, 21372, -1161938061) then begin
        exit;
      end;
      if PField17(Total8)^.v=GetStrUtil14('•]ß'#6'}'#14'%Êv÷'#20'ã'#6'Û'#0'¿¥', 14127, -1161948239) then begin
        exit;
      end;
      if PField17(Total8)^.v=GetStrUtil14('MLZ'#31'üF∆z]ßçC'#5'ó', 30574, -1161951443) then begin
        exit;
      end;
      if PField23(Total8)^.v=GetStrUtil14(#1'˛Õ'#10'ï†∫2Î'#16'“V@Ék/;ò=Ó', 28748, -1161948132) then begin
        ClearWindow;
        {$I+}writeln(output, GetStrUtil14(
'∑L\/'#19'E'#30'∂ŒS'''#30'Ô‘5èã'#27'àN'#8'À∫wY∑;R„D„=®r€ÃÒ:'#10'‰6s'#3'wÇoﬁ'#28#28'‡{Â', 90694, -1161916782)); {$I-}
        RunWindows3;
        halt;
        exit;
      end;
      if ((PField9(Total8)^.v)=(-90696963)) and (((PField14(Total8)^.v) and 1)=1) then begin
        {$I+}writeln(output, GetStrUtil14(
#0'üıçî¬àı{Ã(hPî'#22'ßŸˆ:=˘>°´ü'#22'q'#10'¿∫XëÒÎlÀéTº'#5'o'#21'xP}$˚ƒÁË'#9'CB)‡pr', 1002, -1161913241)); {$I-}
        RunWindows3;
        halt;
      end;
      if ((PLongAt334(Total8)^.v)=(-26222702)) or ((PLongAt334(Total8)^.v)=(-952062362)) then begin
        PositionWindows2;
        {$I+}writeln(output, GetStrUtil14(
'q1Nwã ‚jøu'#16'ãéı"''˘0üá≥ê“êñ'#13'˙;~◊ß1óã'#20'ö‘°P„ÄWΩ'#9'nàKô(µn|¥8ÑÄ'#12'w'#30, 78046, -1161912714)+#10); {$I-}
        {$I+}writeln(output, GetStrUtil14('!¢ñwá'#25'è#m≈Ä~“ÙÕ“üv¶`@~Ï'#4'3•ö=¡◊$o''ïvP∂?Ù¿%ﬁÙ‚<ç¶⁄ß≈', 27430,
-1161907557)); {$I-}
        {$I+}writeln(output, GetStrUtil14(#15#31'(Y'#9'I∂&ˆá'#3'Ú—'#14'Îájz‹fFJP7ò Z1Ò'#9'»0ÒSã1‡'#16'm'#5'AÒ˘a', 60189,
-1161931708)+#10); {$I-}
        RunWindows3;
        halt;
      end;
      PField18(Total8)^.v := GetStrUtil13(PadRight(PField17(Total8)^.v, 50), 10401);
      PField21(Total8)^.v := GetStrUtil13(PadRight(PField20(Total8)^.v, 50), 20302);
      PField24(Total8)^.v := GetStrUtil13(PadRight(PField23(Total8)^.v, 50), 30203);
      PField3(Total8)^.v := GetStrUtil13(PadRight(PField2(Total8)^.v, 50), 40104);
      Total9 := -1;
      for CallNum := 0 to 50 do begin
        Total9 := UpdateCrc32(PField15(Total8)^.v[CallNum], Total9);
        Total9 := UpdateCrc32(PField19(Total8)^.v[CallNum], Total9);
        Total9 := UpdateCrc32(PField22(Total8)^.v[CallNum], Total9);
        Total9 := UpdateCrc32(PField(Total8)^.v[CallNum], Total9);
      end;
      {$I+}seek(Temp, CallTotal3 + 6); {$I-}
      Val3 := 9;
      {$I+}write(Temp2, Val3); {$I-}
      for CallNum := 0 to 50 do begin
        Val3 := PField15(Total8)^.v[CallNum];
        {$I+}write(Temp2, Val3); {$I-}
      end;
      for CallNum := 0 to 50 do begin
        Val3 := PField19(Total8)^.v[CallNum];
        {$I+}write(Temp2, Val3); {$I-}
      end;
      for CallNum := 0 to 50 do begin
        Val3 := PField22(Total8)^.v[CallNum];
        {$I+}write(Temp2, Val3); {$I-}
      end;
      for CallNum := 0 to 50 do begin
        Val3 := PField(Total8)^.v[CallNum];
        {$I+}write(Temp2, Val3); {$I-}
      end;
      PField18(Total8)^.v := HexLong(Total9);
      for CallNum := 0 to 8 do begin
        Val3 := PField15(Total8)^.v[CallNum];
        {$I+}write(Temp2, Val3); {$I-}
      end;
      PField16(Total8)^.v := 0;
      for CallNum := 1 to 9 do begin
        PField18(Total8)^.v := PField17(Total8)^.v+chr(mem[61440: CallNum + 65525]);
      end;
      for CallNum := 0 to 9 do begin
        Val3 := PField15(Total8)^.v[CallNum];
        {$I+}write(Temp2, Val3); {$I-}
      end;
      {$I+}close(Temp); {$I-}
      CloseWindows2;
      UpdateDistributionFile(1);
      freemem(Addr, 354);                                               { Return the work area to the heap. }
      ShowTermUI;
      RunWindows3;
      halt;
    end else begin
      RegIFlag := 0;
    end;
  end;
begin
  if RegIFlag2=0 then begin
    if ReleaseInfo=#0#2#0#4#6#9 then begin
      Total9 := -1;
      for CallNum := 0 to 50 do begin
        Total9 := UpdateCrc32(ReleaseLineOneBuffer[CallNum], Total9);
        Total9 := UpdateCrc32(ReleaseLineTwoBuffer[CallNum], Total9);
        Total9 := UpdateCrc32(ReleaseLineThreeBuffer[CallNum], Total9);
        Total9 := UpdateCrc32(ReleaseLineFourBuffer[CallNum], Total9);
      end;
      if HexLong(Total9)=ReleaseId then begin
        StarFlag17 := 7;
        getmem(StarTotalPtr, 3905);
        fillchar(StarTotalPtr^, 3905, 0);
        if UserFlag5<>4 then begin
          ImpoFlag8Text := TrimRight(GetStrUtil13(UserArea2, 12345));
          CanonicalPath(ImpoFlag8Text);
          findfirst(ImpoFlag8Text, 32, SearchRec(ConfBuf9View));
          if DosStatus<>0 then begin
            StartupWriteLine;
          end;
        end else begin
          ImpoFlag8Text := UtilArea11+GetStrUtil13('Iõâ', 1928);
        end;
        findfirst(ImpoFlag8Text, 32, SearchRec(ConfBuf9View));          { Start the directory search. }
        if DosStatus=0 then begin
          RegITotal := NodeTotal2;
        end;
        assign(ImpoArea5, ImpoFlag8Text);
        reset(ImpoArea5, 1);
        if ioresult=0 then begin
          blockread(ImpoArea5, StarTotalPtr^, 3905);
          close(ImpoArea5);
          FidoNum3 := ioresult;
        end else begin
          UserFlag50 := StarFlag14;
          PositionWindows2;
          WriteAt(1, ScreenRows, PadRight('', 80));
          MoveCursor(1, 1);
          UserFlag50 := 140;
          {$I+}writeln(output, GetStrUtil13(
#27'ÅtΩHKàq∑'#20'ÿ'#3'@†2'#127#4#14'ÇˆD_'#0'È'#6' ¬æ!'#19'≈ﬁGz1"Ú''ñö'#24#28'u¥KÉéÈbË÷J\', 786945)); {$I-}
          {$I+}writeln(output, GetStrUtil13('∑≈b ¸å+“'#10'˙π2∑ö÷∞&Ík‹W±y…?', 234423)); {$I-}
          WaitTicks(2000);
          RunWindows3;
          halt;
        end;
      end else begin
        StarFlag17 := 3;
      end;
      RegIFlag := 0;
    end else begin
      if RegIFlag3=0 then begin
        ReadDistributionData;
      end;
    end;
  end;
end;
{ Give other tasks time to run. }
procedure WaitForIdle(Arg: word);
begin
  for CallNum := 1 to 100 do begin
    RunTaskEnv2;
  end;
  WaitTicks(476);
  TermUtilReadDate2;
end;
{ Read the user records from disk. }
procedure ReadUserRecords;
var
  Buf194: array[1..128] of byte;
  Val: byte absolute Buf194;
  Temp: file absolute Buf194;
  Temp2: FByte absolute Buf194;
  Buf198: array[1..4] of byte;
  Total10: longint absolute Buf198;
  Addr2: pointer absolute Buf198;
  Buf199: array[1..4] of byte;
  Total11: longint absolute Buf199;
begin
  assign(Temp, UtilArea11+GetStrUtil13('Iõâ', 1928));
  setfattr(Val, 32);
  reset(Temp, 354);
  if ioresult=0 then begin
    getmem(Addr2, 354);
    Total11 := -1;
    for SetuNum4 := 1 to 9 do begin
      read(Temp2, POctetAt03(Total10)^);
      PhonNum3 := ioresult;
      if (SetuNum4=7) and (((PLongAt350(Total10)^.v) xor 255)<>Total11) then begin
        randomize;
        WaitForIdle(RunStrUtil(40) + 10);
      end;
      for CallNum := ofs(Addr2^) to ofs(POctetAt349(Total10)^.v) do begin
        Total11 := UpdateCrc32(mem[seg(Addr2^): CallNum], Total11);
      end;
    end;
    {$I+}close(Temp); {$I-}
    freemem(Addr2, 354);                                                { Return the work area to the heap. }
  end else begin
    UserFlag50 := StarFlag14;
    PositionWindows2;
    WriteAt(1, ScreenRows, PadRight('', 80));
    MoveCursor(1, 1);
    UserFlag50 := 140;
    {$I+}writeln(output, GetStrUtil13(
#27'ÅtΩHKàq∑'#20'ÿ'#3'@†2'#127#4#14'ÇˆD_'#0'È'#6' ¬æ!'#19'≈ﬁGz1"Ú''ñö'#24#28'u¥KÉéÈbË÷J\', 786945)); {$I-}
    {$I+}writeln(output, GetStrUtil13('∑≈b ¸å+“'#10'˙π2∑ö÷∞&Ík‹W±y…?', 234423)); {$I-}
    WaitTicks(1000);
    RunWindows3;
    halt;
  end;
end;
{ Select a line for the registration display. }
function RegistrationLine(LineNo: byte; UseDefault: byte): string;
var
  Buf200: array[1..52] of byte;
  Temp5: TStr50 absolute Buf200;
begin
  case LineNo of
    1: begin
      Temp5 := GetStrUtil13(ReleaseLineOne, 10401);
    end;
    2: begin
      Temp5 := GetStrUtil13(ReleaseLineTwo, 20302);
    end;
    3: begin
      Temp5 := GetStrUtil13(ReleaseLineThree, 30203);
    end;
    4: begin
      Temp5 := GetStrUtil13(ReleaseLineFour, 40104);
    end;
  end;
  if UseDefault<>0 then begin
    if (length(TrimChars(Temp5, [32, 128..255])))>1 then begin
      RegistrationLine := Temp5;
    end else begin
      RegistrationLine := GetStrUtil14(#255'a'#16'='#20'˛'#17'Ä'#14'é'#2'±', 35615, -1161952696);
    end;
  end else begin
    RegistrationLine := Temp5;
  end;
end;
{ Missing user info. }
function MissingUserInfo: byte;
begin
  MissingUserInfo := 0;
  if (StarFlag17<>3) and (((length(TrimChars(RegistrationLine(1, 0), [32, 128..255])))<=1) or ((length(TrimChars(
  RegistrationLine(2,
0), [32, 128..255])))<=1) or ((length(TrimChars(RegistrationLine(3, 0), [32, 128..255])))<=1) or ((length(TrimChars(
  RegistrationLine(
4, 0), [32, 128..255])))<=1)) then begin
    MissingUserInfo := 1;
  end;
end;
{ Read the next block. }
procedure UpdateDistributionFile(Arg: byte);
var
  Val5: byte;
  Val6: byte absolute Val5;
begin
  randomize;
  assign(ImpoArea5, UtilArea11+GetStrUtil13('X'#6#24, 1929));
  reset(ImpoArea5, 1);
  if ioresult=0 then begin
    blockread(ImpoArea5, PhonFlag33, 1001);
  end else begin
    PositionWindows2;
    {$I+}writeln(output, GetStrUtil13('∫ MqQï'#22'Î[+n'#11'+%¡ìûN2"0‡ÏÊÈ'#9'!0dò™Ro®'#20'§_ñû', 3425)); {$I-}
    RunWindows3;
    halt;
  end;
  if ioresult=0 then begin
    {$I+}close(ImpoArea5); {$I-}
  end;
  if (RunStrUtil(5)=0) or (Arg<>0) then begin
    if RegIFlag6=0 then begin
      Val6 := 1;
    end else begin
      Val6 := 0;
    end;
    rewrite(ImpoArea5, 1);
    for CallNum := 1 to 1024 do begin
      RegIFlag5Buffer[CallNum] := RunStrUtil(256);
    end;
    blockwrite(ImpoArea5, PhonFlag33, 1001);                            { Write the buffered data. }
    if ioresult=0 then begin
      {$I+}close(ImpoArea5); {$I-}
    end;
  end;
end;
begin
  RegIFlag2 := 0;
  RegIFlag3 := 0;
  RegIFlag4 := 0;
end.
