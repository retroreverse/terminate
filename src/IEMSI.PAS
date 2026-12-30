{ IEMSI server. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit Iemsi;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure ProcessIemsi(Arg: string);
function IemsiReadKey(var Arg2; Arg: longint): boolean;
procedure IemsiAllocBufferServer;
procedure IemsiUnpackDateSession(Arg: byte);
implementation
uses FileTime, TermUtil, LoginMac, ApCom, SoundQ, WinPick, KeyInput, Windows, MenuFmt, StrUtil, HexTools, OpCrt;
type
  TWriteProc=procedure(Arg3: longint; Arg4: byte);
  TVariantFieldRec=record case word of 0: (Filler: array[1..113] of byte; ItemValue: byte);
    1: (Filler2: array[1..114] of byte; ItemValue2: byte);
    2: (Filler3: array[1..115] of byte; ItemValue3: byte);
    3: (Filler4: array[1..116] of byte; ItemValue4: byte);
    4: (Filler5: array[1..117] of byte; ItemValue5: byte);
    5: (Filler6: array[1..118] of byte; ItemValue6: byte);
    6: (Filler7: array[1..119] of byte; ItemValue7: byte);
    7: (Filler8: array[1..120] of byte; ItemValue8: byte) end;
  TBlock190=record case byte of 0: (f: TVariantFieldRec); 1: (x: array[1..190] of byte) end;
  TBlock1902=record case byte of 0: (f: byte); 1: (x: array[1..190] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Val: byte);
    1: (Buf2: array[1..65000] of byte);
    2: (Buf3: array[0..254] of byte);
    3: (Buf4: array[1..65000] of char);
    4: (Filler9: array[1..8] of byte; Temp: char);
    5: (Filler10: array[1..9] of byte; Temp2: char);
    6: (Filler11: array[1..10] of byte; Val2: byte);
    7: (Filler12: array[1..10] of byte; Temp3: char);
    8: (Filler13: array[1..11] of byte; Temp4: char);
    9: (Filler14: array[1..78] of byte; Temp5: string);
    10: (Filler15: array[1..78] of byte; Val3: byte) end;
  POctet=^byte;
  PString=^string;
  PDataView=^TDataView;
var
  UILongView: TWriteProc absolute UILong;
  UserBuf24Buffer5: array[0..343] of TBlock190 absolute UserBuf24;
  UserBuf24Buffer: array[0..343] of TBlock1902 absolute UserBuf24;
  UserBuf25Buffer: array[0..343] of TBlock1902 absolute UserBuf25;
  UserBuf26Buffer: array[0..343] of TBlock1902 absolute UserBuf26;
  UserFlag4Buffer: array[0..343] of TBlock1902 absolute UserFlag4;
  UIFlag35Buffer: array[0..343] of TBlock1902 absolute UIFlag35;
  IemsBuf9Buffer: array[0..65519] of byte absolute IemsBuf9;
  FileFlag15Buffer: array[0..65519] of byte absolute FileFlag15;
  PhonBuf9Buffer: array[0..16379] of pointer absolute PhonBuf9;
  WhiteRunBaseValue: byte absolute WhiteRunBase;
  DialFlag2Value: byte absolute DialFlag2;
  DialFlag3Value: byte absolute DialFlag3;
  EmsiBufValue: byte absolute EmsiBuf;
  EmsiNum2Value: byte absolute EmsiNum2;
  IemsBuf2Value: byte absolute IemsBuf2;
  IemsBuf3Value: byte absolute IemsBuf3;
  IemsBuf4Value: byte absolute IemsBuf4;
  IemsBuf5Value: byte absolute IemsBuf5;
  IemsBuf6Value: byte absolute IemsBuf6;
  IemsBuf7Value: byte absolute IemsBuf7;
  IemsBuf8Value: byte absolute IemsBuf8;
  IemsBuf9Value: byte absolute IemsBuf9;
  CentreColValue: byte absolute CentreCol;
  HelpFlag2Value: byte absolute HelpFlag2;
  HelpFlag3Value: byte absolute HelpFlag3;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  UIFlag36Value: byte absolute UIFlag36;
  InfoFlag102Value: byte absolute InfoFlag102;
  ConfFlag48Value: byte absolute ConfFlag48;
  DialFlag34Value: byte absolute DialFlag34;
  RegFFlag2Value: byte absolute RegFFlag2;
  FileFlag15Value: byte absolute FileFlag15;
  FileFlag16Value: byte absolute FileFlag16;
  InfoBuf213Value: byte absolute InfoBuf213;
  IemsFlagValue: byte absolute IemsFlag;
  ConfFlag51Value: byte absolute ConfFlag51;
  DialFlag43Value: byte absolute DialFlag43;
  DialFlag44Value: byte absolute DialFlag44;
  StarFlag21Value: byte absolute StarFlag21;
  MainFlag18Value: byte absolute MainFlag18;
  ConfFlag4Ch: char absolute ConfFlag4;
  DialFlag34Ch: char absolute DialFlag34;
  RegFFlag2Ch: char absolute RegFFlag2;
  LastKeyIndex: integer absolute LastKey;
  EmsiNumIndex: integer absolute EmsiNum;
  IemsNumIndex: integer absolute IemsNum;
  IemsLongIndex: integer absolute IemsLong;
  SwapBytesIndex: integer absolute SwapBytes;
  DialNum3Index: integer absolute DialNum3;
  ConfNum7Index: integer absolute ConfNum7;
  EmsiFlagIndex: integer absolute EmsiFlag;
  FidoNum7Index: integer absolute FidoNum7;
  StarFlag25Index: integer absolute StarFlag25;
  IemsNumCount: longint absolute IemsNum;
  SwapBytesCount: longint absolute SwapBytes;
  HostNum2Count: longint absolute HostNum2;
  FidoLong2Ptr: pointer absolute FidoLong2;
  SwapBytesPtr: pointer absolute SwapBytes;
  IemsBuf8View: TStr20 absolute IemsBuf8;
  EmsiBufText: string absolute EmsiBuf;
  IemsBuf2Text: string absolute IemsBuf2;
  IemsBuf3Text: string absolute IemsBuf3;
  IemsBuf4Text: string absolute IemsBuf4;
  IemsBuf5Text: string absolute IemsBuf5;
  IemsBuf6Text: string absolute IemsBuf6;
  IemsBuf7Text: string absolute IemsBuf7;
  IemsBuf8Text: string absolute IemsBuf8;
  IemsBuf9Text: string absolute IemsBuf9;
  IemsBuf2View: TStr60 absolute IemsBuf2;
  IemsBuf3View: TStr60 absolute IemsBuf3;
  IemsBuf4View: TStr60 absolute IemsBuf4;
  IemsBuf5View: TStr60 absolute IemsBuf5;
  IemsBuf7View: TStr60 absolute IemsBuf7;
  InfoFlag29Text: string absolute InfoFlag29;
  InfoBuf213View: TStr79 absolute InfoBuf213;
  IemsBuf9View: TStr80 absolute IemsBuf9;
  IemsBuf6View: TStr8 absolute IemsBuf6;
  InfoBuf184Text: string absolute InfoBuf184;
  UserBuf28Text: string absolute UserBuf28;
  InfoBuf185Text: string absolute InfoBuf185;
  FileFlag15Text: string absolute FileFlag15;
  FileFlag16Text: string absolute FileFlag16;
  InfoBuf213Text: string absolute InfoBuf213;
  EmsiNumWord: word absolute EmsiNum;
  StarNum5Word: word absolute StarNum5;
  ConfNum7Word: word absolute ConfNum7;
  EmsiFlagWord: word absolute EmsiFlag;
  EmsiNum5Word: word absolute EmsiNum5;
  EmsiNum6Word: word absolute EmsiNum6;
  EmsiNum3View: TByteArray12 absolute EmsiNum3;
{$F+}
function GetIemsi(Arg: string): integer; forward;
function IemsiReadKey2: boolean; forward;
procedure UpperIemsi; forward;
function FormatIemsiMail: boolean; forward;
{ Include one character in the running CRC. }
function UpdateCrc32(b: byte; c: longint): longint;
inline($5B/$5A/$59/$52/$53/$31/$CB/$30/$FF/$D1/$E3/$D1/$E3/$03/$1E/>StarNum5Word/$8B/$07/
$8B/$4F/$02/$5B/$5A/$51/$B9/$08/$00/$D1/$EA/$D1/$DB/$E2/$FA/$81/$E2/$FF/$00/
$59/$31/$D8/$89/$CB/$31/$DA);
{ Process iemsi. }
procedure ProcessIemsi(Arg: string);
var Temp6: TDataView absolute Arg;
begin
  if ((Temp6.Val + EmsiNumWord)>2048) then exit;
  for ConfFlag48Value := 1 to Temp6.Val do
    PDataView(FidoLong2Ptr)^.Buf2[(ConfFlag48Value + EmsiNumIndex)] := Temp6.Buf3[ConfFlag48Value];
  inc(EmsiNumIndex, Temp6.Val);
end;
{ Get iemsi. }
function GetIemsi(Arg: string): integer;
var Val4: byte;
  Val5: byte;
  Idx: integer;
  Num7: word absolute Idx;
  Temp6: TDataView absolute Arg;
begin
  Val4 := 0;
  EmsiFlagIndex := 1;
  while (((Temp6.Val + EmsiFlagWord)<=EmsiNumWord) and (Val4=0)) do
  begin
    Val5 := 1;
    Idx := 1;
    while ((Temp6.Val>Num7) and (Val5<>0)) do
    begin
      if (PDataView(FidoLong2Ptr)^.Buf2[((Idx + EmsiFlagIndex) - 1)]<>Temp6.Buf3[Idx]) then
        Val5 := 0;
      inc(Idx);
    end;
    if (Val5<>0) then
      Val4 := 1
    else
      inc(EmsiFlagIndex);
  end;
  if (Val4=0) then
    GetIemsi := 0
  else
    GetIemsi := EmsiFlagIndex;
end;
{ Mark the start of the interval. }
function IemsiReadKey(var Arg2; Arg: longint): boolean;
begin
  IemsiReadKey := false;
  TStr10(Arg2) := '          ';
  StartClock(6);
  repeat
    if TermUtilCopyData(DialFlag34Value) then
      TStr10(Arg2) := copy(string(Arg2), 2, 9)+DialFlag34Ch;
    if (UpperString(copy(string(Arg2), 3, 8))='**EMSI_*') then
      TStr10(Arg2) := '         *';
    if (((copy(string(Arg2), 1, 9)='         ') and (TDataView(Arg2).Val2<>42)) or ((UpperString(copy(string(Arg2), 3,
  7))='**EMSI_') and (
  pos(TDataView(Arg2).Temp3, 'RIANCTHD')=0))) then
      TStr10(Arg2) := '          ';
    if (KeyReady<>0) then
    begin
      LastKeyIndex := ReadKeyCode;
      if (LastKeyIndex=27) then exit;
      LastKeyIndex := 0;
    end;
    if ((not GetApCom3(DialNum3Index, SwapBytesIndex)) or (ElapsedSecs(6)>Arg)) then exit;
  until (UpperString(copy(string(Arg2), 1, 7))='**EMSI_');
  IemsiReadKey := true;
end;
{ Mark the start of the interval. }
function IemsiReadKey2: boolean;
begin
  IemsiReadKey2 := false;
  LastKeyIndex := 0;
  EmsiNumIndex := 0;
  fillchar(POctet(FidoLong2Ptr)^, 2048, 0);
  ProcessIemsi('EMSI_ISI');
  StartClock(4);
  ConfNum7Index := 0;
  repeat
    if TermUtilCopyData(RegFFlag2Value) then
    begin
      ProcessIemsi(RegFFlag2Ch);
      inc(ConfNum7Index);
    end;
    if (KeyReady<>0) then
      LastKeyIndex := ReadKeyCode;
    if ((ElapsedSecs(4)>5) or (LastKeyIndex=27)) then exit;
  until (ConfNum7Word>=4);
  HostNum2Count := HexToLong(PDataView(FidoLong2Ptr)^.Temp+PDataView(FidoLong2Ptr)^.Temp2+PDataView(FidoLong2Ptr)^.Temp3+
  PDataView(FidoLong2Ptr)^.Temp4);
  StartClock(4);
  ConfNum7Index := 0;
  repeat
    if TermUtilCopyData(RegFFlag2Value) then
    begin
      ProcessIemsi(RegFFlag2Ch);
      inc(ConfNum7Index);
    end;
    if (KeyReady<>0) then
      LastKeyIndex := ReadKeyCode;
    if ((ElapsedSecs(4)>12) or (LastKeyIndex=27)) then exit;
  until (ConfNum7Word>=(HostNum2Count + 8));
  if (LastKeyIndex<>27) then
  begin
    IemsNumCount := (-1);
    for EmsiFlagWord := 1 to word((HostNum2Count + 12)) do
      IemsNumCount := UpdateCrc32(PDataView(FidoLong2Ptr)^.Buf2[EmsiFlagIndex], IemsNumCount);
    FileFlag15Value := 0;
    for ConfFlag48Value := 1 to 8 do
      FileFlag15Text := FileFlag15Text+PDataView(FidoLong2Ptr)^.Buf4[word(((HostNum2Count + 12) + ConfFlag48Value))];
    if (HexToLong(FileFlag15Text)=IemsNumCount) then
      IemsiReadKey2 := true;
  end;
end;
{ Fold the text to upper case. }
procedure UpperIemsi;
var Idx2: integer;
begin
  DialFlag44Value := 1;
  Idx2 := GetIemsi('EMSI_ISI');
  fillchar(IemsBuf2Value, 336, 0);
  EmsiFlagIndex := (Idx2 + 13);
  while (PDataView(FidoLong2Ptr)^.Buf2[EmsiFlagIndex]<>125) do
  begin
    if (IemsBuf2Value<60) then
      IemsBuf2View := IemsBuf2Text+PDataView(FidoLong2Ptr)^.Buf4[EmsiFlagIndex];
    inc(EmsiFlagIndex);
  end;
  IemsBuf2View := GetStrUtil15(IemsBuf2Text);
  inc(EmsiFlagIndex, 2);
  while (PDataView(FidoLong2Ptr)^.Buf2[EmsiFlagIndex]<>125) do
  begin
    if (IemsBuf3Value<60) then
      IemsBuf3View := IemsBuf3Text+PDataView(FidoLong2Ptr)^.Buf4[EmsiFlagIndex];
    inc(EmsiFlagIndex);
  end;
  if (IemsBuf3Text='DAN BBS') then
  begin
    ShowTermUtilTransfer(0);
    DialFlag43Value := 1;
  end;
  IemsBuf3View := GetStrUtil15(IemsBuf3Text);
  inc(EmsiFlagIndex, 2);
  while (PDataView(FidoLong2Ptr)^.Buf2[EmsiFlagIndex]<>125) do
  begin
    if (IemsBuf4Value<60) then
      IemsBuf4View := IemsBuf4Text+PDataView(FidoLong2Ptr)^.Buf4[EmsiFlagIndex];
    inc(EmsiFlagIndex);
  end;
  IemsBuf4View := GetStrUtil15(IemsBuf4Text);
  inc(EmsiFlagIndex, 2);
  while (PDataView(FidoLong2Ptr)^.Buf2[EmsiFlagIndex]<>125) do
  begin
    if (IemsBuf5Value<60) then
      IemsBuf5View := IemsBuf5Text+PDataView(FidoLong2Ptr)^.Buf4[EmsiFlagIndex];
    inc(EmsiFlagIndex);
  end;
  IemsBuf5View := GetStrUtil15(IemsBuf5Text);
  inc(EmsiFlagIndex, 2);
  while (PDataView(FidoLong2Ptr)^.Buf2[EmsiFlagIndex]<>125) do
  begin
    if (IemsBuf6Value<8) then
      IemsBuf6View := IemsBuf6Text+PDataView(FidoLong2Ptr)^.Buf4[EmsiFlagIndex];
    inc(EmsiFlagIndex);
  end;
  IemsBuf6View := GetStrUtil15(IemsBuf6Text);
  inc(EmsiFlagIndex, 2);
  while (PDataView(FidoLong2Ptr)^.Buf2[EmsiFlagIndex]<>125) do
  begin
    if (IemsBuf7Value<60) then
      IemsBuf7View := IemsBuf7Text+PDataView(FidoLong2Ptr)^.Buf4[EmsiFlagIndex];
    inc(EmsiFlagIndex);
  end;
  IemsBuf7View := GetStrUtil15(IemsBuf7Text);
  inc(EmsiFlagIndex, 2);
  while (PDataView(FidoLong2Ptr)^.Buf2[EmsiFlagIndex]<>125) do
    inc(EmsiFlagIndex);
  inc(EmsiFlagIndex, 2);
  while (PDataView(FidoLong2Ptr)^.Buf2[EmsiFlagIndex]<>125) do
  begin
    if (IemsBuf8Value<20) then
      IemsBuf8View := IemsBuf8Text+PDataView(FidoLong2Ptr)^.Buf4[EmsiFlagIndex];
    inc(EmsiFlagIndex);
  end;
  IemsBuf8View := GetStrUtil15(IemsBuf8Text);
  if ((UserFlag4Buffer[UIFlag36Value].f<>0) and ((pos('ZAP', UpperString(IemsBuf8Text))<>0) or (pos('cess,2.',
  IemsBuf2Text)<>0))) then
    ConfFlag51Value := 1;
end;
{ Window for IEMSI Server. }
procedure IemsiUnpackDateSession(Arg: byte);
begin
  OpenWindow((CentreColValue - 38), 4, (CentreColValue + 38), 14, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value,
  ' IEMSI Server ');
  RunWindows4;
  MainFlag18Value := ConfFlag33Value;
  WriteAt(0, 2, 'Ã'+RepeatChar(196, 75)+'´');
  ProcessWindows(13, 3, 13, 9, 179);
  WriteAt(13, 2, 'Â');
  WriteAt(13, 10, ConfFlag4Ch);
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 3, 'Id');
  WriteAt(2, 4, 'Name');
  WriteAt(2, 5, 'Location');
  WriteAt(2, 6, 'Operator');
  WriteAt(2, 7, 'Notice');
  WriteAt(2, 8, 'Local time');
  WriteAt(2, 9, 'Capabil.');
  MainFlag18Value := ConfFlag36Value;
  if (DialFlag44Value<>0) then
    WriteAt(2, 1, 'You have reached')
  else
  begin
    if (WhiteRunBaseValue=0) then
      WriteAt(2, 1, 'No IEMSI connection has been made in this session')
    else
      WriteAt(2, 1, 'Last IEMSI session');
  end;
  WriteAt(15, 3, IemsBuf2Text);
  WriteAt(15, 4, IemsBuf3Text);
  WriteAt(15, 5, IemsBuf4Text);
  WriteAt(15, 6, IemsBuf5Text);
  WriteAt(15, 7, IemsBuf7Text);
  WriteAt(15, 9, IemsBuf8Text);
  if (IemsBuf6Value<>0) then
  begin
    unpacktime(DecodeFileTime(IemsBuf6Text), DateTime(EmsiNum3View));
    WriteAt(15, 8, ZeroPad(EmsiNum5Word, 2)+InfoFlag29Text+ZeroPad(EmsiNum6Word, 2));
  end;
  if (Arg<>0) then
  begin
    StartClock(2);                                                      { Mark the start of the interval. }
    while (((InfoFlag102Value * 10)>ElapsedTicks(2)) and (KeyReady=0)) do
    begin
    end;
  end
  else
    LastKeyIndex := ReadKeyCode;
  ScanWinPick;
  CloseWindow;
  RunWindows3;
end;
{ Initialise the work area. }
function FormatIemsiMail: boolean;
begin
  FormatIemsiMail := true;
  EmsiNumIndex := 0;
  fillchar(POctet(FidoLong2Ptr)^, 2048, 0);
  ProcessIemsi('**EMSI_ICI0000');
  FileFlag15Text := GetLoginMac;
  FileFlag16Text := PString(@UserBuf24Buffer[UIFlag36Value].f)^;
  if (FileFlag16Value=0) then
    FileFlag16Text := InfoBuf185Text;
  if (FileFlag16Value=0) then
  begin
    FormatIemsiMail := false;
    PutString(SwapBytesPtr, '**EMSI_IIR61E2'#13);
  end
  else
  begin
    ProcessIemsi('{'+FileFlag16Text+FileFlag15Text+'}{'+StrUtilCopyText7(PString(@UserBuf25Buffer[UIFlag36Value].f)^)+
  FileFlag15Text+'}'+'{'+StrUtilCopyText7(InfoBuf184Text)+'}{'+
  StrUtilCopyText7(UserBuf28Text)+'}{}');
    if ((word(FidoNum7Index)<>65535) and ((StarFlag21Value<>0) and (PDataView(PhonBuf9Buffer[FidoNum7Index])^.Val3<>0)))
  then
      ProcessIemsi('{'+StrUtilCopyText7(PDataView(PhonBuf9Buffer[FidoNum7Index])^.Temp5)+'}')
    else
      ProcessIemsi('{'+StrUtilCopyText7(PString(@UserBuf26Buffer[UIFlag36Value].f)^)+'}');
    if (IemsFlagValue<6) then
      FileFlag15Text := 'AVT0'
    else
    begin
      if (IemsFlagValue<8) then
        FileFlag15Text := 'ANSI'
      else
      begin
        if (IemsFlagValue<9) then
          FileFlag15Text := 'VT52'
        else
        begin
          if (IemsFlagValue<10) then
            FileFlag15Text := 'VT100'
          else
          begin
            if (IemsFlagValue<11) then
              FileFlag15Text := 'VT102'
            else
            begin
              if (IemsFlagValue<12) then
                FileFlag15Text := 'VT220'
              else
                FileFlag15Text := 'TTY';
            end;
          end;
        end;
      end;
    end;
    if (UIFlag35Buffer[UIFlag36Value].f<>0) then
      InfoBuf213View := 'CHT,'
    else
      InfoBuf213Value := 0;
    if (UserFlag4Buffer[UIFlag36Value].f<>0) then
      FileFlag16Text := 'ZAP,'
    else
      FileFlag16Value := 0;
    ProcessIemsi('{}{'+FileFlag15Text+','+LongStr(DialFlag2Value)+','+LongStr(DialFlag3Value)+',0}'+'{'+FileFlag16Text+
  'ZMO,KER}{'+InfoBuf213Text+'TAB,ASCII8}');
    IemsBuf9View := '{';
    with UserBuf24Buffer5[UIFlag36Value].f do
    begin
      if (ItemValue<>0) then
        IemsBuf9View := IemsBuf9Text+'HOT,';
      if (ItemValue2<>0) then
        IemsBuf9View := IemsBuf9Text+'HUSH,';
      if (ItemValue3<>0) then
        IemsBuf9View := IemsBuf9Text+'MORE,';
      if (ItemValue4<>0) then
        IemsBuf9View := IemsBuf9Text+'FSED,';
      if (ItemValue5<>0) then
        IemsBuf9View := IemsBuf9Text+'NEWS,';
      if (ItemValue6<>0) then
        IemsBuf9View := IemsBuf9Text+'MAIL,';
      if (ItemValue7<>0) then
        IemsBuf9View := IemsBuf9Text+'FILE,';
      if (ItemValue8<>0) then
        IemsBuf9View := IemsBuf9Text+'CLR,';
      if (IemsBuf9Buffer[IemsBuf9Value]=44) then
        IemsBuf9Value := (IemsBuf9Value - 1);
      IemsBuf9View := IemsBuf9Text+'}';
    end;
    ProcessIemsi(IemsBuf9Text);
    ProcessIemsi(FormatLoginMac2(1));
    FileFlag15Text := HexWord((EmsiNumIndex - 14));
    for ConfFlag48Value := 1 to 4 do
      PDataView(FidoLong2Ptr)^.Buf2[(ConfFlag48Value + 10)] := FileFlag15Buffer[ConfFlag48Value];
    IemsNumCount := (-1);
    for EmsiFlagWord := 3 to EmsiNumWord do
      IemsNumCount := UpdateCrc32(PDataView(FidoLong2Ptr)^.Buf2[EmsiFlagIndex], IemsNumCount);
    ProcessIemsi(HexLong(IemsLongIndex, IemsNumIndex)+#13);
    for EmsiFlagWord := 1 to EmsiNumWord do
    begin
      UILongView(SwapBytesCount, PDataView(FidoLong2Ptr)^.Buf2[EmsiFlagIndex]);
      WaitMillis(1);
    end;
  end;
end;
{ Window for Negotiating IEMSI. }
procedure IemsiAllocBufferServer;
label Branch, Branch2;
begin
  OpenWindow((CentreColValue + 6), 4, (CentreColValue + 38), 10, HelpFlag2Value, HelpFlag3Value, 3, 1, HelpFlag3Value,
  ' Negotiating IEMSI ');
  MainFlag18Value := HelpFlag3Value;
  inc(StarFlag25Index);
  MoveCursor(1, 1);
  writeln('Recieved IEMSI request');
  if (GetSoundQ<>0) then
  begin
    writeln('Nice tune');
    ScanSoundQ2;
  end;
  getmem(FidoLong2Ptr, 2048);
  LastKeyIndex := 0;
  StartClock(3);
  EmsiNum2Value := 0;
Branch:
  writeln('Sending Client package');
  WaitTicks(20);
  if FormatIemsiMail then
  begin
    while true do
    begin
      StartClock(2);
      inc(EmsiNum2Value);
      while true do
      begin
        if ((EmsiNum2Value>3) or ((ElapsedSecs(3)>60) or (not GetApCom3(DialNum3Index, SwapBytesIndex)))) then goto
  Branch2;
        if (ElapsedSecs(2)>20) then goto Branch;
        if (not ((not IemsiReadKey(EmsiBufValue, 10)) or (UpperString(EmsiBufText)<>'**EMSI_ISI'))) then break;
        if (UpperString(EmsiBufText)='**EMSI_IIR') then
        begin
          writeln('Interrupted');
          goto Branch2;
        end;
        if (UpperString(EmsiBufText)='**EMSI_NAK') then
        begin
          writeln('Got NAK');
          goto Branch;
        end;
        if (LastKeyIndex=27) then
        begin
          PutString(SwapBytesPtr, '**EMSI_IIR61E2'#13);
          goto Branch2;
        end;
        inc(EmsiNum2Value);
        writeln('No Server package ?');
      end;
      writeln('Received Server package');
      if IemsiReadKey2 then
      begin
        UpperIemsi;
        writeln('Sending ACK twice');
        PutString(SwapBytesPtr, '**EMSI_ACKA490'#13);
        PutString(SwapBytesPtr, '**EMSI_ACKA490'#13);
        break;
        break;
      end;
      writeln('CRC-error, sending NAK');
      PutString(SwapBytesPtr, '**EMSI_NAKEEC3'#13);
    end;
  end;
Branch2:
  freemem(FidoLong2Ptr, 2048);                                          { Return the work area to the heap. }
  CloseWindow;
  if (DialFlag44Value<>0) then
  begin
    WhiteRunBaseValue := 1;
    if (InfoFlag102Value>0) then
      IemsiUnpackDateSession(1);
    RunTermUtil2('----------- IEMSI information -');
    RunTermUtil2('Software : '+IemsBuf2Text);
    RunTermUtil2('Name     : '+IemsBuf3Text);
    RunTermUtil2('Location : '+IemsBuf4Text);
    RunTermUtil2('Sysop    : '+IemsBuf5Text);
    RunTermUtil2('Notice   : '+IemsBuf7Text);
    if (IemsBuf6Value<>0) then
    begin
      unpacktime(DecodeFileTime(IemsBuf6Text), DateTime(EmsiNum3View));
      RunTermUtil2('Time     : '+ZeroPad(EmsiNum5Word, 2)+InfoFlag29Text+ZeroPad(EmsiNum6Word, 2));
    end;
    if (IemsBuf8Value<>0) then
      RunTermUtil2('Capabil. : '+IemsBuf8Text);
    RunTermUtil2('-------------------------------');
  end
  else
  begin
    ShowErrorMessage('IEMSI aborted', 1);
    TermUtilClearBuffer;
    FlushOutBuffer(DialNum3Index, SwapBytesIndex);
  end;
end;
begin
  fillchar(IemsBuf2Value, 336, 0);
end.
