{ Distribution and registration information. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit RegInfo;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure InitRegInfo;
procedure WaitForIdle(Arg: integer);
procedure ReadUserRecords;
function RegistrationLine(LineNo: byte; UseDefault: byte): string;
function MissingUserInfo: boolean;
procedure UpdateDistributionFile(Arg: byte);
implementation
uses LoginMac, TermUI, TaskEnv, Windows, MenuFmt, StrUtil, HexTools, OpCrt;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (Filler: array[1..91] of byte; Val: byte);
    1: (Filler2: array[1..122] of byte; Temp: string);
    2: (Filler3: array[1..122] of byte; Temp2: TStr50);
    3: (Filler4: array[1..122] of byte; Buf2: array[0..64877] of byte);
    4: (Filler5: array[1..122] of byte; Val2: byte);
    5: (Filler6: array[1..173] of byte; Temp3: TStr50);
    6: (Filler7: array[1..173] of byte; Temp4: string);
    7: (Filler8: array[1..173] of byte; Buf3: array[0..64826] of byte);
    8: (Filler9: array[1..224] of byte; Temp5: TStr50);
    9: (Filler10: array[1..224] of byte; Temp6: string);
    10: (Filler11: array[1..224] of byte; Buf4: array[0..64775] of byte);
    11: (Filler12: array[1..275] of byte; Temp7: TStr50);
    12: (Filler13: array[1..275] of byte; Temp8: string);
    13: (Filler14: array[1..275] of byte; Buf5: array[0..64724] of byte);
    14: (Filler15: array[1..349] of byte; Val3: byte);
    15: (Filler16: array[1..350] of byte; Total: longint);
    16: (Filler17: array[1..353] of byte; Val4: byte) end;
  TVariantFieldRec=record case word of 0: (Total2: longint);
    1: (Idx: integer);
    2: (Buf6: array[1..4] of byte);
    3: (Filler18: array[1..2] of byte; Idx2: integer) end;
  POctet=^byte;
  PDataView=^TDataView;
var
  ReleaseLineOneBuffer: array[0..65519] of byte absolute ReleaseLineOne;
  ReleaseLineTwoBuffer: array[0..65519] of byte absolute ReleaseLineTwo;
  ReleaseLineThreeBuffer: array[0..65519] of byte absolute ReleaseLineThree;
  ReleaseLineFourBuffer: array[0..65519] of byte absolute ReleaseLineFour;
  UIFlag40Buffer: array[0..65519] of byte absolute UIFlag40;
  StarNum2Value: byte absolute StarNum2;
  RegIFlagValue: byte absolute RegIFlag;
  RegIFlag2Value: byte absolute RegIFlag2;
  RegINumValue: byte absolute RegINum;
  ScreenRowsValue: byte absolute ScreenRows;
  UIFlag28Value: byte absolute UIFlag28;
  DialFlag15Value: byte absolute DialFlag15;
  HelpBuf8Value: byte absolute HelpBuf8;
  RegIBufValue: byte absolute RegIBuf;
  ConfFlag48Value: byte absolute ConfFlag48;
  MainFlag18Value: byte absolute MainFlag18;
  ConfBuf10View: file absolute ConfBuf10;
  Idx3: integer absolute RandSeed;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UILong4Index: integer absolute UILong4;
  UINum17Index: integer absolute UINum17;
  DosStatus: integer absolute DosError;                           { DOS result code }
  RegILongCount: longint absolute RegILong;
  Branch: longint absolute RandSeed;
  HostNum2Count: longint absolute HostNum2;
  HelpLong2Count: longint absolute HelpLong2;
  StarLongPtr: pointer absolute StarLong;
  ReleaseInfoText: string absolute ReleaseInfo;
  ReleaseLineOneText: string absolute ReleaseLineOne;
  ReleaseLineTwoText: string absolute ReleaseLineTwo;
  ReleaseLineThreeText: string absolute ReleaseLineThree;
  ReleaseLineFourText: string absolute ReleaseLineFour;
  ReleaseIdText: string absolute ReleaseId;
  ProgBufText: string absolute ProgBuf;
  StarNum5Word: word absolute StarNum5;
  ConfNum7Word: word absolute ConfNum7;
  ConfBuf11View: TByteArray43 absolute ConfBuf11;
  vRandSeed: record case byte of
    0: (Buf7: array[1..2] of byte; Idx4: integer);
  end absolute RandSeed;
{$F+}
{ Include one character in the running CRC. }
function UpdateCrc32(b: byte; c: longint): longint;
inline($5B/$5A/$59/$52/$53/$31/$CB/$30/$FF/$D1/$E3/$D1/$E3/$03/$1E/>StarNum5Word/$8B/$07/
$8B/$4F/$02/$5B/$5A/$51/$B9/$08/$00/$D1/$EA/$D1/$DB/$E2/$FA/$81/$E2/$FF/$00/
$59/$31/$D8/$89/$CB/$31/$DA);
{ Init reg info. }
procedure InitRegInfo;
var Temp9: file;
  Val5: byte absolute Temp9;
  Temp10: TDataFile absolute Temp9;
  Val6: byte;
  Temp11: file;
  Temp12: TDataFile absolute Temp11;
  Addr: pointer;
  Temp13: TVariantFieldRec;
  { Start the directory search. }
  procedure ReadDistributionData;
  begin
    RegIFlag2Value := 1;
    findfirst(ProgBufText+GetStrUtil13('Iõâ', 1928), 32, SearchRec(ConfBuf11View));
    if (DosStatus=0) then
      RegILongCount := HelpLong2Count;
    assign(Temp11, ProgBufText+GetStrUtil13('Iõâ', 1928));
    setfattr(Temp11, 32);
    UINum17Index := ioresult;
    reset(Temp11, 354);
    UINum17Index := ioresult;
    if (UINum17Index=0) then
    begin
      getmem(Addr, 354);
      Temp13.Total2 := (-1);
      for ConfNum8Index := 1 to 11 do
      begin
        fillchar(POctet(Addr)^, 354, 0);
        read(Temp12, POctet(Addr)^);
        UILong4Index := ioresult;
        for ConfNum7Word := ofs(POctet(Addr)^) to ofs(PDataView(Addr)^.Val3) do
          Temp13.Total2 := UpdateCrc32(mem[seg(Addr^): ConfNum7Index], Temp13.Total2);
        if (ConfNum8Index=1) then
        begin
          if ((mem[seg(Addr^): ofs(Addr^)+11]=70) and ((mem[seg(Addr^): ofs(Addr^)+27]=47) and (mem[seg(Addr^): ofs(
  Addr^)+20]=46))) then
            LoginMacAssignFile2;
        end
        else
        begin
          if (ConfNum8Index=2) then
          begin
            ConfFlag48Value := mem[seg(Addr^): ofs(Addr^)];
            if ((mem[seg(Addr^): ofs(Addr^)+1]=ConfFlag48Value) and ((mem[seg(Addr^): ofs(Addr^)+2]=ConfFlag48Value) and (
  (mem[seg(
  Addr^): ofs(Addr^)+3]=ConfFlag48Value) and (mem[seg(Addr^): ofs(Addr^)+4]=ConfFlag48Value)))) then
              inc(Temp13.Total2, 804);
          end
          else
          begin
            if (ConfNum8Index=11) then
            begin
              ConfFlag48Value := mem[seg(Addr^): ofs(Addr^)+300];
              if ((mem[seg(Addr^): ofs(Addr^)+301]=ConfFlag48Value) and ((mem[seg(Addr^): ofs(Addr^)+302]=
  ConfFlag48Value) and ((mem[seg(
  Addr^): ofs(Addr^)+303]=ConfFlag48Value) and (mem[seg(Addr^): ofs(Addr^)+304]=ConfFlag48Value)))) then
                inc(Temp13.Total2, 402);
              if ((mem[seg(Addr^): ofs(Addr^)+346]=220) and ((mem[seg(Addr^): ofs(Addr^)+347]=100) and ((mem[seg(
  Addr^): ofs(Addr^)+348]=217) and (mem[seg(Addr^): ofs(Addr^)+349]=233)))) then
                LoginMacAssignFile2;
            end;
          end;
        end;
      end;
      if ((Temp13.Total2<>PDataView(Addr)^.Total) or (UILong4Index<>0)) then
      begin
        erase(Temp11);
        if (ioresult<>0) then;
        exit;
      end;
      {$I+}close(Temp11); {$I-}
      {$I+}reset(Temp11, 354); {$I-}
      for ConfNum7Index := 1 to 4 do
      begin
        {$I+}read(Temp12, POctet(Addr)^); {$I-}
      end;
      {$I+}close(Temp11); {$I-}
      for ConfNum7Word := ofs(PDataView(Addr)^.Val) to ofs(PDataView(Addr)^.Val4) do
        mem[seg(Addr^): ConfNum7Index] := (mem[seg(Addr^): ConfNum7Index] xor 255);
      Branch := 7;
      for ConfNum7Word := ofs(PDataView(Addr)^.Val) to ofs(PDataView(Addr)^.Val4) do
        mem[seg(Addr^): ConfNum7Index] := (mem[seg(Addr^): ConfNum7Index] xor RunStrUtil(256));
      Branch := 12892;
      for ConfNum7Word := ofs(PDataView(Addr)^.Val) to ofs(PDataView(Addr)^.Val4) do
        mem[seg(Addr^): ConfNum7Index] := (mem[seg(Addr^): ConfNum7Index] xor RunStrUtil(256));
      Idx3 := 2308;
      vRandSeed.Idx4 := 13294;
      for ConfNum7Word := ofs(PDataView(Addr)^.Val) to ofs(PDataView(Addr)^.Val4) do
        mem[seg(Addr^): ConfNum7Index] := (mem[seg(Addr^): ConfNum7Index] xor RunStrUtil(256));
      Temp13.Total2 := (-1);
      for ConfNum7Word := ofs(PDataView(Addr)^.Val) to ofs(PDataView(Addr)^.Val3) do
        Temp13.Total2 := UpdateCrc32(mem[seg(Addr^): ConfNum7Index], Temp13.Total2);
      if (PDataView(Addr)^.Total<>Temp13.Total2) then exit;
      LoginMacAssignFile(Val5);
      if (ConfFlag48Value<>0) then exit;
      if (PDataView(Addr)^.Temp=GetStrUtil13('˝æzoΩÕ|qÒ*J€N', 10001)) then exit;
      if (PDataView(Addr)^.Temp=GetStrUtil13('Êj·D'#2'@Ö‹'#14'á]»ÃÍbœ\/', 7777)) then exit;
      if (PDataView(Addr)^.Temp=GetStrUtil14('’'#27'K\Ä}¶Ÿ.¥', 57975, (-1161950315))) then exit;
      if (PDataView(Addr)^.Temp=GetStrUtil14('~Ù'#6, 80993, (-1161941218))) then exit;
      PDataView(Addr)^.Temp2 := GetStrUtil13(PadRight(PDataView(Addr)^.Temp, 50), 10401);
      PDataView(Addr)^.Temp3 := GetStrUtil13(PadRight(PDataView(Addr)^.Temp4, 50), 20302);
      PDataView(Addr)^.Temp5 := GetStrUtil13(PadRight(PDataView(Addr)^.Temp6, 50), 30203);
      PDataView(Addr)^.Temp7 := GetStrUtil13(PadRight(PDataView(Addr)^.Temp8, 50), 40104);
      Temp13.Total2 := (-1);
      for ConfNum7Index := 0 to 50 do
      begin
        Temp13.Total2 := UpdateCrc32(PDataView(Addr)^.Buf2[ConfNum7Index], Temp13.Total2);
        Temp13.Total2 := UpdateCrc32(PDataView(Addr)^.Buf3[ConfNum7Index], Temp13.Total2);
        Temp13.Total2 := UpdateCrc32(PDataView(Addr)^.Buf4[ConfNum7Index], Temp13.Total2);
        Temp13.Total2 := UpdateCrc32(PDataView(Addr)^.Buf5[ConfNum7Index], Temp13.Total2);
      end;
      {$I+}seek(Temp9, (HostNum2Count + 6)); {$I-}
      Val6 := 8;
      {$I+}write(Temp10, Val6); {$I-}
      for ConfNum7Index := 0 to 50 do
      begin
        Val6 := PDataView(Addr)^.Buf2[ConfNum7Index];
        {$I+}write(Temp10, Val6); {$I-}
      end;
      for ConfNum7Index := 0 to 50 do
      begin
        Val6 := PDataView(Addr)^.Buf3[ConfNum7Index];
        {$I+}write(Temp10, Val6); {$I-}
      end;
      for ConfNum7Index := 0 to 50 do
      begin
        Val6 := PDataView(Addr)^.Buf4[ConfNum7Index];
        {$I+}write(Temp10, Val6); {$I-}
      end;
      for ConfNum7Index := 0 to 50 do
      begin
        Val6 := PDataView(Addr)^.Buf5[ConfNum7Index];
        {$I+}write(Temp10, Val6); {$I-}
      end;
      PDataView(Addr)^.Temp2 := HexLong(Temp13.Idx2, Temp13.Idx);
      for ConfNum7Index := 0 to 8 do
      begin
        Val6 := PDataView(Addr)^.Buf2[ConfNum7Index];
        {$I+}write(Temp10, Val6); {$I-}
      end;
      PDataView(Addr)^.Val2 := 0;
      for ConfNum7Index := 1 to 9 do
        PDataView(Addr)^.Temp2 := PDataView(Addr)^.Temp+char(mem[61440: (word(ConfNum7Index) + 65525)]);
      for ConfNum7Index := 0 to 9 do
      begin
        Val6 := PDataView(Addr)^.Buf2[ConfNum7Index];
        {$I+}write(Temp10, Val6); {$I-}
      end;
      {$I+}close(Temp9); {$I-}
      CloseWindows;
      UpdateDistributionFile(1);
      freemem(Addr, 354);                                               { Return the work area to the heap. }
      ShowTermUI;
      RunWindows3;
      halt(0);
    end
    else
      StarNum2Value := 0;
  end;
begin
  if (RegIFlagValue=0) then
  begin
    if (ReleaseInfoText=#0#2#0#4#6#8) then
    begin
      Temp13.Total2 := (-1);
      for ConfNum7Index := 0 to 50 do
      begin
        Temp13.Total2 := UpdateCrc32(ReleaseLineOneBuffer[ConfNum7Index], Temp13.Total2);
        Temp13.Total2 := UpdateCrc32(ReleaseLineTwoBuffer[ConfNum7Index], Temp13.Total2);
        Temp13.Total2 := UpdateCrc32(ReleaseLineThreeBuffer[ConfNum7Index], Temp13.Total2);
        Temp13.Total2 := UpdateCrc32(ReleaseLineFourBuffer[ConfNum7Index], Temp13.Total2);
      end;
      if (HexLong(Temp13.Idx2, Temp13.Idx)=ReleaseIdText) then
      begin
        DialFlag15Value := 7;
        getmem(StarLongPtr, 3905);
        fillchar(POctet(StarLongPtr)^, 3905, 0);
        findfirst(ProgBufText+GetStrUtil13('Iõâ', 1928), 32, SearchRec(ConfBuf11View));
        if (DosStatus=0) then
          RegILongCount := HelpLong2Count;
        assign(ConfBuf10View, ProgBufText+GetStrUtil13('Iõâ', 1928));
        reset(ConfBuf10View, 1);
        if (ioresult=0) then
        begin
          blockread(ConfBuf10View, POctet(StarLongPtr)^, 3905);         { Read the next block. }
          close(ConfBuf10View);
          UINum17Index := ioresult;
        end
        else
        begin
          MainFlag18Value := UIFlag28Value;
          PositionWindows2;
          WriteAt(1, ScreenRowsValue, PadRight('', 80));
          MoveCursor(1, 1);
          MainFlag18Value := 140;
          {$I+}writeln(GetStrUtil13(
  #27'ÅtΩHKàq∑'#20'ÿ'#3'@†2'#127#4#14'ÇˆD_'#0'È'#6' ¬æ!'#19'≈ﬁGz1"Ú''ñö'#24#28'u¥KÉéÈbË÷J\', 786945)); {$I-}
          {$I+}writeln(GetStrUtil13('∑≈b ¸å+“'#10'˙π2∑ö÷∞&Ík‹W±y…?', 234423)); {$I-}
          WaitTicks(2000);
          RunWindows3;
          halt(0);
        end;
      end
      else
        DialFlag15Value := 3;
      StarNum2Value := 0;
    end
    else
    begin
      if (RegIFlag2Value=0) then
        ReadDistributionData;
    end;
  end;
end;
{ Give other tasks time to run. }
procedure WaitForIdle(Arg: integer);
begin
  for ConfNum7Index := 1 to 100 do
    RunTaskEnv2;
  WaitTicks(476);
  LoginMacReadDate;
end;
{ Read the user records from disk. }
procedure ReadUserRecords;
var Temp9: file;
  Temp10: TDataFile absolute Temp9;
  Addr2: pointer;
  Total3: longint;
begin
  assign(Temp9, ProgBufText+GetStrUtil13('Iõâ', 1928));
  setfattr(Temp9, 32);
  reset(Temp9, 354);
  if (ioresult=0) then
  begin
    getmem(Addr2, 354);
    Total3 := (-1);
    for ConfNum8Index := 1 to 9 do
    begin
      read(Temp10, POctet(Addr2)^);
      UILong4Index := ioresult;
      if ((ConfNum8Index=7) and ((PDataView(Addr2)^.Total xor 255)<>Total3)) then
      begin
        randomize;
        WaitForIdle((RunStrUtil(40) + 10));
      end;
      for ConfNum7Word := ofs(POctet(Addr2)^) to ofs(PDataView(Addr2)^.Val3) do
        Total3 := UpdateCrc32(mem[seg(Addr2^): ConfNum7Index], Total3);
    end;
    {$I+}close(Temp9); {$I-}
    freemem(Addr2, 354);                                                { Return the work area to the heap. }
  end
  else
  begin
    MainFlag18Value := UIFlag28Value;
    PositionWindows2;
    WriteAt(1, ScreenRowsValue, PadRight('', 80));
    MoveCursor(1, 1);
    MainFlag18Value := 140;
    {$I+}writeln(GetStrUtil13(#27'ÅtΩHKàq∑'#20'ÿ'#3'@†2'#127#4#14'ÇˆD_'#0'È'#6' ¬æ!'#19'≈ﬁGz1"Ú''ñö'#24#28'u¥KÉéÈbË÷J\',
  786945)); {$I-}
    {$I+}writeln(GetStrUtil13('∑≈b ¸å+“'#10'˙π2∑ö÷∞&Ík‹W±y…?', 234423)); {$I-}
    WaitTicks(1000);
    RunWindows3;
    halt(0);
  end;
end;
{ Select a line for the registration display. }
function RegistrationLine(LineNo: byte; UseDefault: byte): string;
var Temp14: TStr50;
  Temp15: string absolute Temp14;
begin
  case LineNo of
    1:
      Temp14 := GetStrUtil13(ReleaseLineOneText, 10401);
    2:
      Temp14 := GetStrUtil13(ReleaseLineTwoText, 20302);
    3:
      Temp14 := GetStrUtil13(ReleaseLineThreeText, 30203);
    4:
      Temp14 := GetStrUtil13(ReleaseLineFourText, 40104);
  end;
  if (UseDefault<>0) then
  begin
    if (length(TrimChars(Temp15, [32, 128..255]))>1) then
      RegistrationLine := Temp15
    else
      RegistrationLine := GetStrUtil14(#255'a'#16'='#20'˛'#17'Ä'#14'é'#2'±', 35615, (-1161952696));
  end
  else
    RegistrationLine := Temp15;
end;
{ Missing user info. }
function MissingUserInfo: boolean;
begin
  MissingUserInfo := false;
  if ((DialFlag15Value<>3) and ((length(TrimChars(RegistrationLine(1, 0), [32, 128..255]))<=1) or ((length(TrimChars(
  RegistrationLine(2, 0), [32,
  128..255]))<=1) or ((length(TrimChars(RegistrationLine(3, 0), [32, 128..255]))<=1) or (length(TrimChars(
  RegistrationLine(4, 0), [32,
  128..255]))<=1))))) then
    MissingUserInfo := true;
end;
{ Read the next block. }
procedure UpdateDistributionFile(Arg: byte);
var Val7: byte;
begin
  randomize;
  assign(ConfBuf10View, ProgBufText+GetStrUtil13('X'#6#24, 1929));
  reset(ConfBuf10View, 1);
  if (ioresult=0) then
    blockread(ConfBuf10View, HelpBuf8Value, 1001)
  else
  begin
    PositionWindows2;
    {$I+}writeln(GetStrUtil13('∫ MqQï'#22'Î[+n'#11'+%¡ìûN2"0‡ÏÊÈ'#9'!0dò™Ro®'#20'§_ñû', 3425)); {$I-}
    RunWindows3;
    halt(0);
  end;
  if (ioresult=0) then
  begin
    {$I+}close(ConfBuf10View); {$I-}
  end;
  if ((RunStrUtil(5)=0) or (Arg<>0)) then
  begin
    if (RegIBufValue=0) then
      Val7 := 1
    else
      Val7 := 0;
    rewrite(ConfBuf10View, 1);
    for ConfNum7Index := 1 to 1024 do
      UIFlag40Buffer[ConfNum7Index] := RunStrUtil(256);
    blockwrite(ConfBuf10View, HelpBuf8Value, 1001);                     { Write the buffered data. }
    if (ioresult=0) then
    begin
      {$I+}close(ConfBuf10View); {$I-}
    end;
  end;
end;
begin
  RegIFlagValue := 0;
  RegIFlag2Value := 0;
  RegINumValue := 0;
end.
