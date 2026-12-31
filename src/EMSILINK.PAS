{ EMSI mailer handshake. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit EmsiLink;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure EmsiLinkWriteLine(Arg: string);
function RunEmsiLink(var Arg2: openstring; var Arg3; var Arg4; var Arg5; var Arg6; var Arg7; var Arg8; Arg: byte):
  boolean;
implementation
uses NodeList, Iemsi, FileTime, TermUtil, LoginMac, ApCom, ApMisc, Windows, MenuFmt, StrUtil, HexTools;
type
  Temp=array[0..65519] of byte;
  NlB=function(Arg9: longint): byte;
  TWriteProc=procedure(Arg9: longint; Arg10: byte);
  TBlock190=record case byte of 0: (f: byte); 1: (x: array[1..190] of byte) end;
  TBlock1902=record case byte of 0: (f: integer); 1: (x: array[1..190] of byte) end;
  TBlock1903=record case byte of 0: (f: TByteArray8); 1: (x: array[1..190] of byte) end;
  TBlock4=record case byte of 0: (f: byte); 1: (x: array[1..4] of byte) end;
  TBlock56=record case byte of 0: (f: byte); 1: (x: array[1..56] of byte) end;
  TDataFile=file of byte;
  Temp2=array[1..20] of char;
  Temp3=array[1..60] of char;
  TDataView=record case word of 0: (Val: byte);
    1: (Buf2: array[1..65000] of char);
    2: (Buf3: array[1..65000] of byte) end;
  TVariantFieldRec=record case word of 0: (ItemCount: longint);
    1: (Filler: array[1..4] of byte; ItemIndex: integer);
    2: (Filler2: array[1..6] of byte; ItemIndex2: integer);
    3: (Filler3: array[1..8] of byte; ItemIndex3: integer);
    4: (Filler4: array[1..9] of byte; ItemBuffer: array[0..120] of byte);
    5: (Filler5: array[1..69] of byte; ItemBuffer2: array[0..60] of byte);
    6: (Filler6: array[1..90] of byte; ItemIndex4: integer);
    7: (Filler7: array[1..92] of byte; ItemIndex5: integer);
    8: (Filler8: array[1..94] of byte; ItemIndex6: integer);
    9: (Filler9: array[1..96] of byte; ItemIndex7: integer);
    10: (Filler10: array[1..97] of byte; ItemBuffer3: array[0..32] of byte);
    11: (Filler11: array[1..114] of byte; ItemIndex8: integer) end;
  TVariantFieldRec2=record case word of 0: (Idx: integer);
    1: (Num7: word);
    2: (Val2: byte);
    3: (Buf4: array[1..3] of byte);
    4: (Filler12: array[1..1] of byte; Val3: byte) end;
  TVariantFieldRec3=record case word of 0: (Temp4: TByteArray130);
    1: (Temp5: TVariantFieldRec);
    2: (Val4: byte);
    3: (Buf5: array[1..130] of byte);
    4: (Filler13: array[1..4] of byte; Val5: byte);
    5: (Filler14: array[1..6] of byte; Num8: word);
    6: (Filler15: array[1..8] of byte; Num9: word);
    7: (Filler16: array[1..10] of byte; Temp6: Temp3);
    8: (Filler17: array[1..70] of byte; Temp7: Temp2);
    9: (Filler18: array[1..90] of byte; Num10: word);
    10: (Filler19: array[1..92] of byte; Num11: word);
    11: (Filler20: array[1..94] of byte; Num12: word);
    12: (Filler21: array[1..96] of byte; Num13: word);
    13: (Filler22: array[1..96] of byte; Idx2: integer);
    14: (Filler23: array[1..114] of byte; Idx3: integer);
    15: (Filler24: array[1..128] of byte; Idx4: integer) end;
  POctet=^byte;
  PString=^string;
  PDataView=^TDataView;
var
  UILong2View: NlB absolute UILong2;
  UILongView: TWriteProc absolute UILong;
  UserBuf24Buffer: array[0..343] of TBlock190 absolute UserBuf24;
  UserBuf27Buffer: array[0..343] of TBlock190 absolute UserBuf27;
  ImpoNumBuffer3: array[0..343] of TBlock1902 absolute ImpoNum;
  ImpoFlag3Buffer: array[0..343] of TBlock1902 absolute ImpoFlag3;
  KeysFlag12Buffer: array[0..343] of TBlock1902 absolute KeysFlag12;
  FidoNum6Buffer: array[0..343] of TBlock1902 absolute FidoNum6;
  ImpoNumBuffer: array[0..343] of TBlock1903 absolute ImpoNum;
  FileFlag15Buffer: array[0..65519] of byte absolute FileFlag15;
  MonthAbbrevBuffer: array[0..16379] of TBlock4 absolute MonthAbbrev;
  UserFlag19Buffer: array[0..1169] of TBlock56 absolute UserFlag19;
  EmsiBufValue: byte absolute EmsiBuf;
  EmsiNum2Value: byte absolute EmsiNum2;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag46Value: byte absolute ConfFlag46;
  UserFlag20Value: byte absolute UserFlag20;
  InfoFlag109Value: byte absolute InfoFlag109;
  InfoFlag114Value: byte absolute InfoFlag114;
  InfoFlag115Value: byte absolute InfoFlag115;
  UserBuf46Value: byte absolute UserBuf46;
  ConfFlag48Value: byte absolute ConfFlag48;
  DialFlag34Value: byte absolute DialFlag34;
  InfoFlag169Value: byte absolute InfoFlag169;
  FileFlag15Value: byte absolute FileFlag15;
  InfoBuf213Value: byte absolute InfoBuf213;
  MainFlag18Value: byte absolute MainFlag18;
  DialFlag34Ch: char absolute DialFlag34;
  LastKeyIndex: integer absolute LastKey;
  EmsiNumIndex: integer absolute EmsiNum;
  SwapBytesIndex: integer absolute SwapBytes;
  DialNum3Index: integer absolute DialNum3;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  EmsiFlagIndex: integer absolute EmsiFlag;
  EmsiNum3Index: integer absolute EmsiNum3;
  HostNum3Index: integer absolute HostNum3;
  EmsiNum4Index: integer absolute EmsiNum4;
  EmsiNum5Index: integer absolute EmsiNum5;
  EmsiNum6Index: integer absolute EmsiNum6;
  EmsiNum7Index: integer absolute EmsiNum7;
  InfoNum24Index: integer absolute InfoNum24;
  InfoNum25Index: integer absolute InfoNum25;
  PhonNum9Index: integer absolute PhonNum9;
  SwapBytesCount: longint absolute SwapBytes;
  HostNum2Count: longint absolute HostNum2;
  ConfLong2Count: longint absolute ConfLong2;
  InfoFlag169Flag: boolean absolute InfoFlag169;
  FidoLong2Ptr: pointer absolute FidoLong2;
  SwapBytesPtr: pointer absolute SwapBytes;
  EmsiBufView: TStr10 absolute EmsiBuf;
  BlankFieldText: string absolute BlankField;
  EmsiBufText: string absolute EmsiBuf;
  DialFlag22Text: string absolute DialFlag22;
  InfoFlag29Text: string absolute InfoFlag29;
  InfoBuf213View: TStr79 absolute InfoBuf213;
  InfoBuf184Text: string absolute InfoBuf184;
  UserBuf28Text: string absolute UserBuf28;
  FileFlag15Text: string absolute FileFlag15;
  FileFlag16Text: string absolute FileFlag16;
  InfoBuf213Text: string absolute InfoBuf213;
  EmsiNumWord: word absolute EmsiNum;
  ConfNum7Word: word absolute ConfNum7;
  EmsiFlagWord: word absolute EmsiFlag;
  EmsiNum3Word: word absolute EmsiNum3;
  HostNum3Word: word absolute HostNum3;
  EmsiNum4Word: word absolute EmsiNum4;
  EmsiNum5Word: word absolute EmsiNum5;
  EmsiNum6Word: word absolute EmsiNum6;
  EmsiNum7Word: word absolute EmsiNum7;
  InfoNum24Word: word absolute InfoNum24;
  InfoNum25Word: word absolute InfoNum25;
  PhonNum9Word: word absolute PhonNum9;
  InfoNum26Word: word absolute InfoNum26;
  EmsiNum3View: TByteArray12 absolute EmsiNum3;
{$F+}
function GetEmsiLink(Arg: byte): string; forward;
{ Write a line of text. }
procedure EmsiLinkWriteLine(Arg: string);
var Temp8: TDataView absolute Arg;
begin
  if (Temp8.Val<>0) then
  begin
    MainFlag18Value := ConfFlag35Value;
    Arg := ReplaceChars(Arg, [95], 32);
    RunTermUtil2(Arg);
    writeln(#13+MenuFmtReadDate+' '+MenuFmtReadTime2+' '+Arg);
    MainFlag18Value := ConfFlag36Value;
  end;
end;
{ Get emsi link. }
function GetEmsiLink(Arg: byte): string;
var Val6: byte;
  Temp9: string;
  Val7: byte absolute Temp9;
begin
  Val7 := 0;
  inc(ConfNum7Index);
  Val6 := 0;
  while ((PDataView(FidoLong2Ptr)^.Buf3[ConfNum7Index]<>Arg) and ((PDataView(FidoLong2Ptr)^.Buf3[ConfNum7Index]<>0) and (
  Val6<254))) do
  begin
    Temp9 := Temp9+PDataView(FidoLong2Ptr)^.Buf2[ConfNum7Index];
    inc(ConfNum7Index);
    inc(Val6);
  end;
  inc(ConfNum7Index);
  GetEmsiLink := GetStrUtil15(Temp9);
end;
{ Run emsi link. }
function RunEmsiLink(var Arg2: openstring; var Arg3; var Arg4; var Arg5; var Arg6; var Arg7; var Arg8; Arg: byte):
  boolean;
label Branch, Branch2, Branch3, Branch4, Branch5, Branch6, Branch7, Branch8;
var Temp10: TVariantFieldRec2;
  Num14: word;
  Idx5: integer absolute Num14;
  Num15: word;
  Idx6: integer absolute Num15;
  Num16: word;
  Idx7: integer absolute Num16;
  Num17: word;
  Temp11: TVariantFieldRec3;
  { Mark the start of the interval. }
  procedure EmsiLinkReadDateError;
  begin
    fillchar(Temp11.Temp4, 130, 0);
    with Temp11.Temp5 do
    begin
      ItemCount := 65647;
      if (UserFlag20Value<>0) then
      begin
        ItemIndex := 105;
        ItemIndex2 := 0;
        ItemIndex3 := 61;
      end
      else
      begin
        ItemIndex := 255;
        ItemIndex2 := StrUtilParseNumber(copy(BlankFieldText, 1, 2));
        ItemIndex3 := StrUtilParseNumber(copy(BlankFieldText, (pos('.', BlankFieldText) + 1), 2));
      end;
      FileFlag15Text := GetStrUtil13('KÛ'#26'í„'#3'éü'#15'¡˚â,'#20'“', 5445);
      for ConfNum7Word := 1 to FileFlag15Value do
        ItemBuffer[ConfNum7Index] := FileFlag15Buffer[ConfNum7Index];
      FileFlag15Text := PString(@UserBuf24Buffer[ConfFlag46Value].f)^;
      delete(FileFlag15Text, 20, 255);
      for ConfNum7Word := 1 to FileFlag15Value do
        ItemBuffer2[ConfNum7Index] := FileFlag15Buffer[ConfNum7Index];
      ItemIndex4 := ImpoNumBuffer3[ConfFlag46Value].f;
      ItemIndex5 := ImpoFlag3Buffer[ConfFlag46Value].f;
      ItemIndex6 := KeysFlag12Buffer[ConfFlag46Value].f;
      ItemIndex7 := FidoNum6Buffer[ConfFlag46Value].f;
      for ConfNum7Word := 1 to byte(Arg8) do
        ItemBuffer3[ConfNum7Index] := Temp(Arg8)[ConfNum7Index];
      if (InfoFlag109Value<>0) then
      begin
        ItemIndex8 := 8;
        byte(Arg6) := 9;
      end
      else
      begin
        ItemIndex8 := 4;
        byte(Arg6) := 6;
      end;
    end;
    Temp10.Idx := 0;
    UILongView(SwapBytesCount, 31);
    for ConfNum7Index := 0 to 127 do
    begin
      Temp10.Idx := UpdateCrc(mem[seg(Temp10.Num7): (ofs(Temp11.Val4) + word(ConfNum7Index))], Temp10.Idx);
      UILongView(SwapBytesCount, mem[sseg: (ofs(Temp11.Val4) + word(ConfNum7Index))]);
    end;
    Temp10.Idx := UpdateCrc(0, Temp10.Idx);
    Temp10.Idx := UpdateCrc(0, Temp10.Idx);
    UILongView(SwapBytesCount, Temp10.Val3);
    UILongView(SwapBytesCount, Temp10.Val2);
  end;
begin
  RunEmsiLink := false;
  byte(Arg3) := 0;
  byte(Arg4) := 0;
  byte(Arg2[0]) := 0;
  StartClock(8);                                                        { Mark the start of the interval. }
  while ((UILong2View(SwapBytesCount)=0) and (GetApCom3(DialNum3Index, SwapBytesIndex) and (ElapsedSecs(8)<5))) do
  begin
    UILongView(SwapBytesCount, 13);
    WaitTicks(25);
  end;
  InfoFlag169Flag := IemsiReadKey(EmsiBufValue, 4);
  if GetApCom3(DialNum3Index, SwapBytesIndex) then
  begin
    if (((copy(EmsiBufText, 1, 2)<>'**') and (UserBuf46Value=0)) or (UserBuf46Value=2)) then
    begin
      UILongView(SwapBytesCount, 241);
      StartClock(8);
      DialFlag34Value := 0;
      repeat
        TermUtilCopyData(DialFlag34Value);
      until ((not GetApCom3(DialNum3Index, SwapBytesIndex)) or ((ElapsedSecs(8)>=5) or (DialFlag34Value=5)));
      if ((ElapsedSecs(8)>=5) or (not GetApCom3(DialNum3Index, SwapBytesIndex))) then
      begin
        EmsiLinkWriteLine('No response, aborting');
        exit;
      end;
      if (DialFlag34Value<>5) then
      begin
        EmsiLinkWriteLine('Bad response, aborting');
        exit;
      end;
      EmsiNum2Value := 0;
      DialFlag34Value := 0;
      repeat
        EmsiLinkWriteLine('Yoohoo');
        EmsiLinkReadDateError;
        StartClock(8);                                                  { Mark the start of the interval. }
        while ((UILong2View(SwapBytesCount)=0) and (GetApCom3(DialNum3Index, SwapBytesIndex) and (ElapsedSecs(8)<5))) do
        begin
        end;
        inc(EmsiNum2Value);
        TermUtilCopyData(DialFlag34Value);
      until ((EmsiNum2Value>3) or ((not GetApCom3(DialNum3Index, SwapBytesIndex)) or (DialFlag34Value=6)));
      if (EmsiNum2Value>3) then exit;
      StartClock(8);
      repeat
        TermUtilCopyData(DialFlag34Value);
      until ((not GetApCom3(DialNum3Index, SwapBytesIndex)) or ((ElapsedSecs(8)>5) or (DialFlag34Value=241)));
      if (DialFlag34Value<>241) then exit;
      UILongView(SwapBytesCount, 5);
      EmsiNum2Value := 0;
      while true do
      begin
        StartClock(8);
        repeat
          TermUtilCopyData(DialFlag34Value);
        until ((not GetApCom3(DialNum3Index, SwapBytesIndex)) or ((ElapsedSecs(8)>5) or (DialFlag34Value=31)));
        if (DialFlag34Value<>31) then exit;
        EmsiLinkWriteLine('2U2');
        StartClock(8);
        for ConfNum7Index := 0 to 129 do
        begin
Branch:
          if ((not TermUtilCopyData(DialFlag34Value)) and (GetApCom3(DialNum3Index, SwapBytesIndex) and (ElapsedSecs(
  8)<10))) then goto Branch;
          mem[sseg: (ofs(Temp11.Val4) + word(ConfNum7Index))] := DialFlag34Value;
          if ((not GetApCom3(DialNum3Index, SwapBytesIndex)) or (ElapsedSecs(8)>10)) then
            ConfNum7Index := 127;
        end;
        Temp10.Idx := 0;
        for ConfNum7Index := 0 to 127 do
          Temp10.Idx := UpdateCrc(mem[sseg: (ofs(Temp11.Val4) + word(ConfNum7Index))], Temp10.Idx);
        Temp10.Idx := UpdateCrc(0, Temp10.Idx);
        Temp10.Idx := UpdateCrc(0, Temp10.Idx);
        if (swap(Temp11.Idx4)=word(Temp10.Idx)) then
        begin
          UILongView(SwapBytesCount, 6);
          Arg2 := LongStr(Temp11.Num10)+':'+LongStr(Temp11.Num11)+'/'+LongStr(Temp11.Num12);
          if (Temp11.Idx2<>0) then
            Arg2 := Arg2+'.'+LongStr(Temp11.Num13);
          if ((word(Temp11.Idx3) and 32768)<>32768) then
          begin
            byte(Arg4) := 1;
            EmsiLinkWriteLine('Remote requested to hold filerequests');
          end;
          EmsiLinkWriteLine('Productcode: '+HexOctet(Temp11.Val5)+', Version: '+LongStr(Temp11.Num8)+'.'+LongStr(
  Temp11.Num9));
          FileFlag15Text := Temp11.Temp6;
          delete(FileFlag15Text, pos(#0, FileFlag15Text), 255);
          EmsiLinkWriteLine('System: '+FileFlag15Text);
          FileFlag15Text := Temp11.Temp7;
          delete(FileFlag15Text, pos(#0, FileFlag15Text), 255);
          EmsiLinkWriteLine('Sysop: '+FileFlag15Text);
          RunEmsiLink := true;
          break;
        end;
        EmsiLinkWriteLine('Bad CRC, retrying');
        UILongView(SwapBytesCount, 63);
        inc(EmsiNum2Value);
        if (EmsiNum2Value>4) then
        begin
          exit;
          break;
        end;
      end;
    end
    else
    begin
      if (UserBuf46Value<>2) then
      begin
        if (EmsiBufText<>'**EMSI_REQ') then
        begin
          repeat
            InfoFlag169Flag := IemsiReadKey(EmsiBufValue, 20);
          until ((InfoFlag169Value=0) or (EmsiBufText='**EMSI_REQ'));
        end;
        if (EmsiBufText='**EMSI_REQ') then
        begin
          PutString(SwapBytesPtr, '**EMSI_INQC816'#13);
          EmsiNum2Value := 0;
          StartClock(7);                                                { Mark the start of the interval. }
Branch2:
          EmsiLinkWriteLine('Transmitting EMSI Handshake');
          EmsiNumIndex := 0;
          fillchar(POctet(FidoLong2Ptr)^, 2048, 0);
          ProcessIemsi(GetStrUtil13('ÓP%H*Ùqw∏P'#24'è–uW'#1'™h[ó', 444));
          if (InfoFlag115Value<>0) then
          begin
            ConfNum7Index := ConfFlag46Value;
            ProcessIemsi(FormatTermUtil3(ImpoNumBuffer[ConfNum7Index].f)+' ');
            for ConfNum8Index := 1 to 10 do
            begin
              if ((ConfNum8Index<>ConfNum7Index) and (not GetTermUtil6(ImpoNumBuffer[ConfNum8Index].f))) then
                ProcessIemsi(FormatTermUtil3(ImpoNumBuffer[ConfNum8Index].f)+' ');
            end;
            dec(EmsiNumIndex);
          end
          else
            ProcessIemsi(FormatTermUtil3(ImpoNumBuffer[ConfFlag46Value].f));
          ProcessIemsi('}{'+string(Arg8));
          FormatLoginMac;
          if (InfoFlag114Value<>0) then
            FileFlag16Text := ',PUA'
          else
            FileFlag16Text := ',NPU';
          if (InfoFlag109Value<>0) then
            InfoBuf213View := 'ZAP,'
          else
            InfoBuf213Value := 0;
          if (UserFlag20Value<>0) then
          begin
            if (InfoFlag109Value<>0) then
              InfoBuf213View := 'ZAP'
            else
              InfoBuf213View := 'ZMO';
            ProcessIemsi('}{8N1'+FileFlag16Text+'}{'+InfoBuf213Text+'}{69}{Portal of Power}{0.61}');
          end
          else
            ProcessIemsi('}{8N1'+FileFlag16Text+'}{'+InfoBuf213Text+'ZMO,ARC,XMA,FNC}{FF}{'+GetStrUtil14('÷ªn'#127'ÎçdÚî',
  50189, (
  -1161939681))+'}{'+StrUtilCopyText7(BlankFieldText)+'}');
          if (UserFlag20Value<>0) then
            ProcessIemsi('{}{IDENT}{')
          else
            ProcessIemsi('{'+FileFlag15Text+'}{IDENT}{');
          if (UserBuf27Buffer[ConfFlag46Value].f<>0) then
            ProcessIemsi('['+StrUtilCopyText7(PString(@UserBuf27Buffer[ConfFlag46Value].f)^)+']')
          else
          begin
            if (UserFlag20Value<>0) then
              ProcessIemsi('['+StrUtilCopyText7(PString(@UserBuf24Buffer[ConfFlag46Value].f)^)+']')
            else
              ProcessIemsi('['+GetStrUtil13('KÛ'#26'í„'#3'éü'#15'¡˚â,'#20'“', 5445)+']');
          end;
          if (UserBuf24Buffer[ConfFlag46Value].f=0) then
            ConfNum7Index := 1
          else
            ConfNum7Index := ConfFlag46Value;
          ProcessIemsi('['+StrUtilCopyText7(InfoBuf184Text)+']'+'['+StrUtilCopyText7(PString(
  @UserBuf24Buffer[ConfNum7Index].f)^)+']'+'['+StrUtilCopyText7(UserBuf28Text)+']'+
  '['+LongStr(ConfLong2Count)+']'+'[XA]}');
          if (UserFlag20Value=0) then
          begin
            getdate(EmsiNum3Word, HostNum3Word, EmsiNum4Word, ConfNum7Word);
            gettime(EmsiNum5Word, EmsiNum6Word, EmsiNum7Word, ConfNum7Word);
            packtime(DateTime(EmsiNum3View), HostNum2Count);
            ProcessIemsi('{TRX#}{['+EncodeFileTime(HostNum2Count)+']}');
          end;
          FileFlag15Text := HexWord((EmsiNumIndex - 14));
          for ConfFlag48Value := 1 to 4 do
            PDataView(FidoLong2Ptr)^.Buf3[(ConfFlag48Value + 10)] := FileFlag15Buffer[ConfFlag48Value];
          Temp10.Idx := 0;
          for EmsiFlagWord := 3 to EmsiNumWord do
            Temp10.Idx := UpdateCrc(PDataView(FidoLong2Ptr)^.Buf3[EmsiFlagIndex], Temp10.Idx);
          Temp10.Idx := UpdateCrc(0, Temp10.Idx);
          Temp10.Idx := UpdateCrc(0, Temp10.Idx);
          ProcessIemsi(HexWord(Temp10.Idx)+#13);
          for EmsiFlagWord := 1 to EmsiNumWord do
            UILongView(SwapBytesCount, PDataView(FidoLong2Ptr)^.Buf3[EmsiFlagIndex]);
          inc(EmsiNum2Value);
          if (EmsiNum2Value>6) then
            EmsiLinkWriteLine('To many retries, terminating')
          else
          begin
            StartClock(8);                                              { Mark the start of the interval. }
Branch3:
            EmsiFlagIndex := (20 - ElapsedSecs(7));
            if (EmsiFlagWord>(60 - ElapsedSecs(8))) then
              EmsiFlagIndex := (60 - ElapsedSecs(8));
            if IemsiReadKey(EmsiBufValue, EmsiFlagWord) then
            begin
              if (EmsiBufText='**EMSI_REQ') then
                goto Branch3
              else
              begin
                if (EmsiBufText='**EMSI_ACK') then
                  goto Branch4
                else
                  goto Branch2;
              end;
            end;
            if (LastKeyIndex=27) then
              EmsiLinkWriteLine('Aborted')
            else
            begin
              if (not GetApCom3(DialNum3Index, SwapBytesIndex)) then
                EmsiLinkWriteLine('Carrier lost, possible password error')
              else
              begin
                if (ElapsedSecs(7)>60) then
                  EmsiLinkWriteLine('Timeout, terminating')
                else
                begin
                  if (ElapsedSecs(8)>20) then goto Branch2;
Branch4:
                  EmsiNum2Value := 0;
                  StartClock(7);                                        { Mark the start of the interval. }
                  StartClock(8);
Branch5:
                  while true do
                  begin
                    inc(EmsiNum2Value);
                    if (EmsiNum2Value>6) then
                    begin
                      EmsiLinkWriteLine('To many retries, terminating');
                      exit;
                    end;
                    if (EmsiNum2Value>1) then
                    begin
                      EmsiLinkWriteLine('Retrying');
                      PutString(SwapBytesPtr, '**EMSI_NAKEEC3'#13);
                    end
                    else
                      goto Branch7;
Branch6:
                    StartClock(7);
Branch7:
                    while true do
                    begin
                      EmsiFlagIndex := (20 - ElapsedSecs(7));
                      if (EmsiFlagWord>(60 - ElapsedSecs(8))) then
                        EmsiFlagIndex := (60 - ElapsedSecs(8));
                      if IemsiReadKey(EmsiBufValue, EmsiFlagWord) then
                      begin
                        if (EmsiBufText='**EMSI_HBT') then
                        begin
                          EmsiLinkWriteLine('Server requested more time');
                          goto Branch6;
                        end
                        else
                        begin
                          if (EmsiBufText='**EMSI_DAT') then break;
                        end;
                      end;
                      if (LastKeyIndex=27) then
                      begin
                        EmsiLinkWriteLine('Aborted');
                        exit;
                      end;
                      if (not GetApCom3(DialNum3Index, SwapBytesIndex)) then
                      begin
                        EmsiLinkWriteLine('Carrier lost, possible password error');
                        exit;
                      end;
                      if (ElapsedSecs(8)>60) then
                      begin
                        EmsiLinkWriteLine('Timeout, terminating');
                        exit;
                      end;
                      if (ElapsedSecs(7)>20) then goto Branch5;
                    end;
                    EmsiLinkWriteLine('Receiving EMSI handshake');
                    EmsiNumIndex := 0;
                    fillchar(POctet(FidoLong2Ptr)^, 2048, 0);
                    ProcessIemsi('EMSI_DAT');
                    EmsiBufValue := 0;
                    StartClock(7);                                      { Mark the start of the interval. }
                    while ((EmsiBufValue<4) and (GetApCom3(DialNum3Index, SwapBytesIndex) and (ElapsedSecs(7)<20))) do
                    begin
                      if TermUtilCopyData(DialFlag34Value) then
                        EmsiBufView := EmsiBufText+DialFlag34Ch;
                    end;
                    EmsiFlagIndex := (HexToLong(EmsiBufText) + 4);
                    ProcessIemsi(EmsiBufText);
                    for ConfNum7Word := 1 to EmsiFlagWord do
                    begin
Branch8:
                      if ((not TermUtilCopyData(DialFlag34Value)) and (GetApCom3(DialNum3Index, SwapBytesIndex) and (
  ElapsedSecs(7)<20))) then goto Branch8;
                      inc(EmsiNumIndex);
                      PDataView(FidoLong2Ptr)^.Buf3[EmsiNumIndex] := DialFlag34Value;
                      if ((not GetApCom3(DialNum3Index, SwapBytesIndex)) or ((ElapsedSecs(7)>20) or (EmsiNumWord>=2048)))
  then
                        ConfNum7Index := EmsiFlagIndex;
                    end;
                    FileFlag15Value := 0;
                    for ConfNum7Word := (EmsiNumWord - 3) to EmsiNumWord do
                      FileFlag15Text := FileFlag15Text+PDataView(FidoLong2Ptr)^.Buf2[ConfNum7Index];
                    Temp10.Idx := 0;
                    for EmsiFlagWord := 1 to (EmsiNumWord - 4) do
                      Temp10.Idx := UpdateCrc(PDataView(FidoLong2Ptr)^.Buf3[EmsiFlagIndex], Temp10.Idx);
                    Temp10.Idx := UpdateCrc(0, Temp10.Idx);
                    Temp10.Idx := UpdateCrc(0, Temp10.Idx);
                    if (Temp10.Num7=HexToLong(FileFlag15Text)) then
                    begin
                      PutString(SwapBytesPtr, '**EMSI_ACKA490'#13);
                      PutString(SwapBytesPtr, '**EMSI_ACKA490'#13);
                      break;
                    end
                    else
                      EmsiLinkWriteLine('CRC-error');
                  end;
                  ConfNum7Index := 13;
                  while (ConfNum7Word<EmsiNumWord) do
                  begin
                    FileFlag15Text := GetEmsiLink(125);
                    if (FileFlag15Text='EMSI') then
                    begin
                      Arg2 := GetEmsiLink(125);
                      EmsiLinkWriteLine(Arg2);
                      FileFlag15Text := GetEmsiLink(125);
                      FileFlag15Text := GetEmsiLink(125)+','+GetEmsiLink(125);
                      EmsiLinkWriteLine(FileFlag15Text);
                      FileFlag15Text := FileFlag15Text+',';
                      if (pos('JAN,', FileFlag15Text)<>0) then
                        EmsiLinkWriteLine('Woouw, the other end is able of doing JANUS');
                      if (pos('HYD,', FileFlag15Text)<>0) then
                        EmsiLinkWriteLine('Terminate will soon also support HydraCom');
                      if (pos('ZAP,', FileFlag15Text)<>0) then
                        byte(Arg6) := 9
                      else
                      begin
                        if (pos('ZMO,', FileFlag15Text)<>0) then
                          byte(Arg6) := 6
                        else
                        begin
                          EmsiLinkWriteLine('Remote does not support ZedZap or Zmodem');
                          PositionWindows;
                          exit;
                        end;
                      end;
                      if (pos('HAT,', FileFlag15Text)<>0) then
                      begin
                        byte(Arg3) := 1;
                        byte(Arg4) := 1;
                        EmsiLinkWriteLine('Remote requested to hold all traffic');
                      end;
                      if (pos('HXT,', FileFlag15Text)<>0) then
                      begin
                        byte(Arg3) := 1;
                        EmsiLinkWriteLine('Remote requested to hold compressed mail');
                      end;
                      if (pos('HRQ,', FileFlag15Text)<>0) then
                      begin
                        byte(Arg4) := 1;
                        EmsiLinkWriteLine('Remote requested to hold filerequests');
                      end;
                      if (pos('NRQ,', FileFlag15Text)<>0) then
                      begin
                        byte(Arg4) := 1;
                        EmsiLinkWriteLine('Remote says no requests in this event');
                      end;
                      EmsiLinkWriteLine('('+GetEmsiLink(125)+') '+GetEmsiLink(125)+' '+GetEmsiLink(125)+' '+GetEmsiLink(
  125));
                    end
                    else
                    begin
                      if (FileFlag15Text='IDENT') then
                      begin
                        inc(ConfNum7Index);
                        EmsiLinkWriteLine(GetEmsiLink(93));
                        EmsiLinkWriteLine(GetEmsiLink(93));
                        EmsiLinkWriteLine('Sysop: '+GetEmsiLink(93));
                        EmsiLinkWriteLine('Phone: '+GetEmsiLink(93));
                        EmsiLinkWriteLine('Baud : '+GetEmsiLink(93));
                        EmsiLinkWriteLine('Flags: '+GetEmsiLink(93));
                        inc(ConfNum7Index);
                        FileFlag15Text := UpperString(GetEmsiLink(125));
                        if (FileFlag15Text='TRX#') then
                        begin
                          inc(ConfNum7Index);
                          FileFlag15Text := GetEmsiLink(93);
                          unpacktime(DecodeFileTime(FileFlag15Text), DateTime(EmsiNum3View));
                          EmsiLinkWriteLine('Transaction time: '+ZeroPad(EmsiNum4Word, 2)+DialFlag22Text+PString(
  @MonthAbbrevBuffer[HostNum3Index].f)^+DialFlag22Text+
  LongStr(EmsiNum3Word)+' '+ZeroPad(EmsiNum5Word, 2)+InfoFlag29Text+ZeroPad(EmsiNum6Word, 2)+InfoFlag29Text+ZeroPad(
  EmsiNum7Word, 2));
                          if ((byte(Arg5)<>0) and (UserFlag19Buffer[integer(Arg7)].f<>0)) then
                          begin
                            gettime(Num14, Num15, Num16, Num17);        { Read the system clock. }
                            getdate(InfoNum24Word, PhonNum9Word, InfoNum25Word, InfoNum26Word);
                            if ((EmsiNum3Index<>InfoNum24Index) or ((HostNum3Index<>PhonNum9Index) or ((
  EmsiNum4Index<>InfoNum25Index) or ((EmsiNum5Index<>Idx5) or ((EmsiNum6Index<>Idx6)
  or (EmsiNum7Index<>Idx7)))))) then
                            begin
                              setdate(EmsiNum3Index, HostNum3Index, EmsiNum4Index);
                              settime(EmsiNum5Index, EmsiNum6Index, EmsiNum7Index, 0);
                              EmsiLinkWriteLine('Time syncronized with Boss');
                            end;
                          end;
                        end
                        else
                          EmsiLinkWriteLine('No transaction number presented');
                      end;
                    end;
                  end;
                  RunEmsiLink := true;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;
end.
