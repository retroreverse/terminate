{ FTS file requests / mailer sessions. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FidoMail;
interface
uses TTypes;
procedure RunFidoMail6(Arg: byte; Arg2: string; Arg3: integer);
implementation
uses Dos, Overlay, TermCnst, TermVars, TermMain, Config, TermHelp, Dialogs, RegInfo, PhoneIO, TermUtil, HostMode,
  EmsiLink, FileTime, NodeList, Dialer, TermEng, FileTags, FileMgr, XferWin, FileUtil, ApAscii, ApZmodem, ApAbsPcl, ApCom,
  WinPick, KeyInput, TaskEnv, Windows, MenuFmt, StrUtil, HexTools, Country, StrCase, OpCrt;
type
  TBlock1=record case byte of 0: (p: array[0..0] of byte; v: array[1..2] of record v: byte; f: array[1..25] of byte end)
end; PField=^TBlock1;
var
  FidoBufText: string absolute FidoBuf;
  ConfFlagCount: longint absolute ConfFlag;
  ConfBuf2View: ZSet absolute ConfBuf2;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  MonthAbbrevBuffer: array[0..1] of TStr3 absolute MonthAbbrev;
  EmsiTotalPtr: pointer absolute EmsiTotal;
  IemsTotalPtr: pointer absolute IemsTotal;
  NodeTotalPtr: pointer absolute NodeTotal;
  FidoFlag7View: TStr8 absolute FidoFlag7;
  FileBufBuffer: array[0..1] of TStr15 absolute FileBuf;
  Slot113: array[0..1] of record v: byte; f: array[1..15] of byte end absolute FidoFlag9;
  XferAddrValue: byte absolute XferAddr;
  XferAddrCount: longint absolute XferAddr;
  HelpBufPtr: pointer absolute HelpBuf;
  ConfFlag5Buffer: array[0..1] of byte absolute ConfFlag5;
  ConfBuf5Buffer: array[0..1] of word absolute ConfBuf5;
  ConfNumCount: longint absolute ConfNum;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  EngTotalPtr: pointer absolute EngTotal;
  KeysFlag10Text: string absolute KeysFlag10;
  Slot114: array[0..1] of record v: byte; f: array[1..65] of byte end absolute SetuBuf2;
  SetuBuf2Buffer: array[0..1] of TStr65 absolute SetuBuf2;
  DialArea29Buffer: array[0..1] of TStr30 absolute DialArea29;
  Slot115: array[0..1] of record v: byte; f: array[1..20] of byte end absolute FidoBuf2;
  FidoBuf2Buffer: array[0..1] of TStr20 absolute FidoBuf2;
  DialBuf2View: TStr20 absolute DialBuf2;
  UtilFlag13View: TStr46 absolute UtilFlag13;
  Slot27: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf5;
  UserBuf5Buffer: array[0..1] of TStr189 absolute UserBuf5;
  InfoBuf11View: TStr40 absolute InfoBuf11;
  InfoFlag70View: TStr40 absolute InfoFlag70;
  Slot43: array[0..1] of record v: word; f: array[1..188] of byte end absolute ImpoBuf;
  Slot22: array[0..1] of record v: TByteArray8; f: array[1..182] of byte end absolute ImpoBuf;
  Slot44: array[0..1] of record v: word; f: array[1..188] of byte end absolute ImpoFlag5;
  Slot45: array[0..1] of record v: word; f: array[1..188] of byte end absolute KeysFlag17;
  Slot46: array[0..1] of record v: word; f: array[1..188] of byte end absolute FidoBuf3;
  FidoBuf3View: TStr30 absolute FidoBuf3;
  UserBuf11Buffer2: array[0..1] of TStr55 absolute UserBuf11;
  Slot112: array[0..1] of record v: byte; f: array[1..55] of byte end absolute UserBuf12;
  UserBuf12Buffer: array[0..1] of TStr55 absolute UserBuf12;
  Slot92: array[0..1] of record v: byte; f: array[1..55] of byte end absolute UserFlag29;
  Slot93: array[0..1] of record v: byte; f: array[1..55] of byte end absolute UserFlag30;
  UserBuf13Buffer: array[0..1] of TStr55 absolute UserBuf13;
  Slot96: array[0..1] of record v: byte; f: array[1..55] of byte end absolute UserFlag32;
  InfoArea186Value: byte absolute InfoArea186;
  FidoFlag17Text: string absolute FidoFlag17;
  Slot38: array[0..1] of record v: byte; f: array[1..27] of byte end absolute FidoFlag18;
  FidoFlag18Buffer: array[0..1] of TByteArray28 absolute FidoFlag18;
  Slot39: array[0..1] of record v: byte; f: array[1..27] of byte end absolute FidoFlag19;
  FidoFlag19Buffer: array[0..1] of TByteArray28 absolute FidoFlag19;
  Slot116: array[0..1] of record v: byte; f: array[1..27] of byte end absolute FidoFlag20;
  Slot117: array[0..1] of record v: TStr25; f: array[1..2] of byte end absolute FidoFlag20;
  FidoFlag20Buffer: array[0..1] of TStr27 absolute FidoFlag20;
  Slot118: array[0..1] of record v: byte; f: array[1..27] of byte end absolute FidoBuf4;
  PhonStreamView: file absolute PhonStream;
  FidoArea2File: text absolute FidoArea2;
  CallNumValue: byte absolute CallNum;
  ImpoFlag8Text: string absolute ImpoFlag8;
  UIFlag41Text: string absolute UIFlag41;
  InfoArea198Value: byte absolute InfoArea198;
  HostFlag41View: TStr79 absolute HostFlag41;
  InfoArea199Value: byte absolute InfoArea199;
  FidoArea3Value: byte absolute FidoArea3;
  FidoArea4View: TStr67 absolute FidoArea4;
  FileFlag34View2: TStr8 absolute FileFlag34;
  FidoArea5Value: byte absolute FidoArea5;
  FidoArea5View: TStr4 absolute FidoArea5;
  NodeFlag10View: TStr79 absolute NodeFlag10;
  NodeArea3Value: byte absolute NodeArea3;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  FidoFlag28Text: string absolute FidoFlag28;
  ProgFlagView: TStr80 absolute ProgFlag;
  FidoFlag30Word: word absolute FidoFlag30;
  FidoFlag30View: TByteArray8 absolute FidoFlag30;
  ConfTotal5Word: word absolute ConfTotal5;
  UIAddr3View: TCallBack3 absolute UIAddr3;
  StarFlag29Word: word absolute StarFlag29;
  WindFlag34Word: word absolute WindFlag34;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Run fido mail. }
procedure RunFidoMail6(Arg: byte; Arg2: string; Arg3: integer);
var
  Val: byte;
  Val2: byte absolute Val;
  Val3: byte;
  Val4: byte absolute Val3;
  Val5: byte;
  Val6: byte absolute Val5;
  Val7: byte;
  Val8: byte absolute Val7;
  Val9: byte;
  Val10: byte absolute Val9;
  { Fido mail update. }
  procedure FidoMailUpdate;
  var
    Val11: byte;
    Val12: byte absolute Val11;
    Buf194: byte;
    Val13: byte absolute Buf194;
    Val14: array[1..8] of byte;
    Num6: word absolute Val14;
    Val15: array[1..2] of byte;
    Num7: word absolute Val15;
    Buf195: array[1..2] of byte;
    Num8: word absolute Buf195;
    Buf196: array[1..2] of byte;
    Num9: word absolute Buf196;
    Val16: byte;
    Val17: byte absolute Val16;
    Buf197: array[1..3] of byte;
    Num10: word absolute Buf197;
    Buf198: array[1..4] of byte;
    Num11: word absolute Buf198;
    Buf199: array[1..2] of byte;
    Num12: word absolute Buf199;
    Buf200: array[1..8] of byte;
    Val18: byte;
    Val19: byte absolute Val18;
    Buf201: byte;
    Val20: byte absolute Buf201;
    Buf202: array[1..4] of byte;
    Num13: word absolute Buf202;
    Buf203: array[1..2] of byte;
    Num14: word absolute Buf203;
    Buf204: array[1..18] of byte;
    Val21: byte absolute Buf204;
    Num15: word absolute Buf204;
    Buf205: array[1..14] of byte;
    Temp: TStr12 absolute Buf205;
    { Start the directory search. }
    function FidoMailFindFile(TCharArray1: TStr79): byte;
    var
      Buf206: array[1..18] of byte;
      Total8: longint absolute Buf206;
      Buf207: array[1..26] of byte;
      Temp2: TByteArray43 absolute Buf207;
    begin
      FidoMailFindFile := 0;
      findfirst(TCharArray1, 32, SearchRec(Temp2));
      if (DosStatus<>0) or (Total8=0) then begin
      end else begin
        SetNextFileFunc(XferAddr, @ApAbsPclFindFile);
        SetFileMask(XferAddr, TCharArray1);
        ApZmodemCheckStatus4(XferAddr);
        if PortResult=0 then begin
          FidoMailFindFile := 1;
          Val13 := 1;
        end;
      end;
    end;
  begin
    Val13 := 0;
    StartClock(8);
    ImpoFlag8Text := '      ';
    LastKey := 0;
    if EmsiFlag2<>0 then begin
      ImpoFlag8Text := FidoBufText;
    end else begin
      while (FidoFlag2>=ElapsedSecs(8)) and (GetApCom3(EngTotal)<>0) and (FidoBufText<>ImpoFlag8Text) and (LastKey<>27) do
begin
        if TermEngCopyData(ImpoFlag6)<>0 then begin
          ImpoFlag8Text := copy(ImpoFlag8Text, 2, 5)+chr(ImpoFlag6);
        end;
        if KeyReady<>0 then begin
          LastKey := ReadKeyCode;
        end;
      end;
    end;
    if FidoBufText=ImpoFlag8Text then begin
      FidoFlag25 := 0;
      for CallNum := 1 to NodeFlag7 do begin
        if Val2<>0 then begin
          FidoFlag30Word := FidoNum2;
          if (POctetAt20(NodeTotal)^.v[CallNum].v)<>0 then begin
            FidoFlag25 := 1;
          end;
        end;
        if FidoFlag25=0 then begin
          FidoFlag30View := PFieldAt0(NodeTotal)^[CallNum].v;
          SetuNum4 := 1;
          while (SetuNum4<=20) and ((PField(EmsiTotal)^.v[SetuNum4].v)<>0) and (FidoFlag25=0) do begin
            if (GetTermUtil10(PText25At1(EmsiTotal)^.v[SetuNum4], FidoFlag30View))<>0 then begin
              FidoFlag25 := 1;
              CallNum := NodeFlag7;
            end;
            inc(SetuNum4);
          end;
        end;
      end;
      Val12 := 0;
      if StarFlag17=7 then begin
        Val12 := MissingUserInfo;
      end;
      if (FidoFlag25<>0) or (Val12<>0) or (FidoFlag5<>0) then begin
        XferFlag7 := 0;
        if (FidoFlag=10) and (EngFlag40=1) then begin
          ChangeBufferSizes(EngTotalPtr, 0, 16484);
        end;
        RunXferWin4(EngTotal, 0, FidoFlag, 1, '');
        ZmodFlag4 := SetuFlag26;
        XferFlag2 := 0;
        RunXferWin(XferAddr, 1, 0);
        XferFlag2 := 1;
        randomize;
        if (Val12<>0) and (random(3)=1) then begin
          UIFlag41Text := GetStrUtil14(#25#0'-¬', 81361, -1161944678)+ZeroPad(RunStrUtil(10000), 4)+GetStrUtil14(
  'D='#10'Ô',
3620, -1161943387);
          assign(PhonStream, UIFlag41Text);
          rewrite(PhonStream);
          writeln(PhonStream, GetStrUtil14(
'_œœÄ„'#3'¡—∂ùJGQ'#13'¬∏Ò,'#13'Ræﬁƒh'#7'Ê¸¥Úúc%'#26'8º÷'#7'Å§TÀDŸ◊ù?•]õUÈ¿·'#21'°ÀÂÖ'#13'Å>Àπ'#24'hÔÇóÅ'#28'Ë?W',
72783, -1161889957));
          writeln(PhonStream, GetStrUtil14(
'ÏêNêã'#12'ÁG§Lø”r∏ø'#24#2'í⁄”ΩÃ§:πñ'#9#4'0'#255'2¶ô]°®ä°È{Ù~©ÿ≈¡'#29'OÄÿH'#127'ON'#9'?„=Ò»·¥I,Nù', 22779,
-1161894014));
          writeln(PhonStream, GetStrUtil14('#y,Áhèä*'#18'Y'#17'{—›Ïîí‚Í∏«˘¸÷Q'#2'/f', 61216, -1161921533));
          writeln(PhonStream, FormatTermUtil5(0));
          writeln(PhonStream, GetStrUtil13(FidoBuf3View, 666));
          for CallNum := 1 to 10 do begin
            if Slot27[CallNum].v<>0 then begin
              writeln(PhonStream, PadRight(UserBuf5Buffer[CallNum], 31)+FormatTermUtil3(Slot22[CallNum].v));
            end;
          end;
          writeln(PhonStream, InfoFlag70View);
          writeln(PhonStream, InfoBuf11View);
          writeln(PhonStream, LongStr(InfoNum7)+', '+GetCountry5(InfoNum7));
          close(PhonStream);
          FidoMailFindFile(UIFlag41Text);
          rewrite(PhonStream);
          writeln(PhonStream, GetStrUtil14('jj™∂m', 3371, -1161943664));
          close(PhonStream);
          erase(PhonStreamView);
          FidoNum3 := ioresult;
        end;
        for PhonNum3 := 1 to NodeFlag7 do begin
          FidoFlag25 := 0;
          if Val2<>0 then begin
            if (POctetAt20(NodeTotal)^.v[PhonNum3].v)<>0 then begin
              FidoFlag25 := 1;
            end;
            FidoFlag30Word := FidoNum2;
          end;
          if FidoFlag25=0 then begin
            FidoFlag30View := PFieldAt0(NodeTotal)^[PhonNum3].v;
            SetuNum4 := 1;
            while (SetuNum4<=20) and ((PField(EmsiTotal)^.v[SetuNum4].v)<>0) and (FidoFlag25=0) do begin
              if (GetTermUtil10(PText25At1(EmsiTotal)^.v[SetuNum4], FidoFlag30View))<>0 then begin
                FidoFlag25 := 1;
              end;
              inc(SetuNum4);
            end;
          end;
          if FidoFlag25<>0 then begin
            case POctetAt19(NodeTotal)^.v[PhonNum3].v of
              0: begin
                PortResult := 5000;
                DrawXferWinFile2(15, 13, 45);
                findfirst(NodeListExpandPath2(PFieldAt0(NodeTotal)^[PhonNum3].v)+PText20At8(NodeTotal)^.v[PhonNum3], 32,
  SearchRec(
ConfBuf9View));
                ImpoFlag8Text := EncodeFileTime(DialTotal5)+'.PKT';
                assign(ImpoArea5, NodeListExpandPath2(PFieldAt0(NodeTotal)^[PhonNum3].v)+PText20At8(
  NodeTotal)^.v[PhonNum3]);
                rename(ImpoArea5, NodeListExpandPath(PWordAt0(NodeTotal)^[PhonNum3].v)+ImpoFlag8Text);
                FidoNum3 := ioresult;
                if FidoNum3=0 then begin
                  if (FidoMailFindFile(NodeListExpandPath(PWordAt0(NodeTotal)^[PhonNum3].v)+ImpoFlag8Text))<>0 then begin
                    assign(ImpoArea5, NodeListExpandPath(PWordAt0(NodeTotal)^[PhonNum3].v)+ImpoFlag8Text);
                    erase(ImpoArea5);
                    FidoNum3 := ioresult;
                  end else begin
                    rename(ImpoArea5, NodeListExpandPath2(PFieldAt0(NodeTotal)^[PhonNum3].v)+PText20At8(
  NodeTotal)^.v[PhonNum3]);
                    FidoNum3 := ioresult;
                  end;
                end;
              end;
              2: begin
                if FidoFlag4=0 then begin
                  PortResult := 5002;
                  DrawXferWinFile2(15, 13, 45);
                  if Val2<>0 then begin
                    TermUtilClearBuffer2(PText255At1(EmsiTotal)^.v, FidoFlag30);
                    ImpoFlag8Text := HexWord(FidoNum4)+HexWord(FidoNum5)+'.REQ';
                    assign(ImpoArea5, NodeListExpandPath(FidoNum2)+'MANUMAIL.REQ');
                    rename(ImpoArea5, NodeListExpandPath(FidoNum2)+ImpoFlag8Text);
                    FidoNum3 := ioresult;
                    if (FidoMailFindFile(NodeListExpandPath(FidoNum2)+ImpoFlag8Text))<>0 then begin
                      assign(ImpoArea5, NodeListExpandPath(FidoNum2)+ImpoFlag8Text);
                      erase(ImpoArea5);
                      FidoNum3 := ioresult;
                    end else begin
                      rename(ImpoArea5, NodeListExpandPath(FidoNum2)+'MANUMAIL.REQ');
                    end;
                    FidoNum3 := ioresult;
                  end else begin
                    if (FidoMailFindFile(NodeListExpandPath2(PFieldAt0(NodeTotal)^[PhonNum3].v)+PText20At8(
  NodeTotal)^.v[PhonNum3]))<>0
then begin
                      assign(ImpoArea5, NodeListExpandPath2(PFieldAt0(NodeTotal)^[PhonNum3].v)+PText20At8(
  NodeTotal)^.v[PhonNum3]);
                      erase(ImpoArea5);
                      FidoNum3 := ioresult;
                    end;
                  end;
                end;
              end;
              1: begin
                if FidoFlag3=0 then begin
                  PortResult := 5003;
                  DrawXferWinFile2(15, 13, 45);
                  assign(PhonStream, NodeListExpandPath2(PFieldAt0(NodeTotal)^[PhonNum3].v)+PText20At8(
  NodeTotal)^.v[PhonNum3]);
                  UIFlag41Text := NodeListExpandPath2(PFieldAt0(NodeTotal)^[PhonNum3].v)+'TMP';
                  assign(FidoArea2File, UIFlag41Text);
                  reset(PhonStream);
                  FidoNum3 := ioresult;
                  rewrite(FidoArea2File);
                  if (ioresult=0) and (FidoNum3=0) then begin
                    FidoFlag25 := 0;
                    {$I+}while ((byte(eof(PhonStream)))=0) and (FidoFlag25=0) do begin{$I-}
                      {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
                      if (ImpoFlag8<>0) and (not (ImpoFlag9 in [37, 59])) then begin
                        SetuNum4 := 0;
                        if ImpoFlag9=35 then begin
                          SetuNum4 := 1;
                        end else begin
                          if ImpoFlag9=94 then begin
                            SetuNum4 := 2;
                          end;
                        end;
                        if SetuNum4>0 then begin
                          delete(ImpoFlag8Text, 1, 1);
                        end;
                        fsplit(ImpoFlag8Text, FidoArea4View, FileFlag34View2, FidoArea5View);
                        findfirst(ImpoFlag8Text, 32, SearchRec(ConfBuf9View));
                        if DosStatus<>0 then begin
                          PortResult := 5004;
                          DrawXferWinFile2(15, 13, 45);
                        end;
                        while DosStatus=0 do begin
                          if NodeTotal2=0 then begin
                            PortResult := 5005;
                            DrawXferWinFile2(15, 13, 45);
                          end else begin
                            if FidoFlag28<>0 then begin
                              if FidoMailFindFile(FidoArea4+FidoFlag28Text)<>0 then begin
                                if SetuNum4=1 then begin
                                  PortResult := 5006;
                                  DrawXferWinFile2(15, 13, 45);
                                  assign(ImpoArea5, ImpoFlag8Text);
                                  rewrite(ImpoArea5, 1);
                                  close(ImpoArea5);
                                  FidoNum3 := ioresult;
                                end else begin
                                  if SetuNum4=2 then begin
                                    PortResult := 5007;
                                    DrawXferWinFile2(15, 13, 45);
                                    assign(ImpoArea5, ImpoFlag8Text);
                                    erase(ImpoArea5);
                                    FidoNum3 := ioresult;
                                  end;
                                end;
                              end else begin
                                {$I+}writeln(FidoArea2File, FidoArea4+FidoFlag28Text); {$I-}
                              end;
                            end;
                          end;
                          findnext(SearchRec(ConfBuf9View));
                        end;
                      end;
                    end;
                    close(PhonStream);
                    close(FidoArea2File);
                    erase(PhonStreamView);
                    rename(FidoArea2, NodeListExpandPath2(PFieldAt0(NodeTotal)^[PhonNum3].v)+PText20At8(
  NodeTotal)^.v[PhonNum3]);
                    FidoNum3 := ioresult;
                    findfirst(NodeListExpandPath2(PFieldAt0(NodeTotal)^[PhonNum3].v)+PText20At8(NodeTotal)^.v[PhonNum3],
  32,
SearchRec(ConfBuf9View));
                    if (DosStatus=0) and (NodeTotal2=0) then begin
                      erase(FidoArea2);
                      FidoNum3 := ioresult;
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
        if (Val13=0) and (FidoFlag5<>0) then begin
          Temp := EncodeFileTime(MenuFmtGet)+'.PKT';
          assign(ImpoArea5, Temp);
          rewrite(ImpoArea5, 1);
          fillchar(Val21, 58, 0);
          Num15 := Slot45[FidoFlag15].v;
          Num14 := 2;
          Num13 := Slot44[FidoFlag15].v;
          Val20 := 255;
          Val19 := word(LeadingNumber(copy(UtilArea, 1, 1)));
          Num12 := Slot43[FidoFlag15].v;
          Val17 := word(LeadingNumber(copy(UtilArea, 3, 2)));
          Num10 := 256;
          Num9 := 1;
          Num8 := Num12;
          Num7 := Num11;
          Num6 := Slot46[FidoFlag15].v;
          blockwrite(ImpoArea5, Val21, 58);                             { Write the buffered data. }
          close(ImpoArea5);
          FidoNum3 := ioresult;
          if FidoMailFindFile(Temp)=0 then begin
          end;
          erase(ImpoArea5);
          FidoNum3 := ioresult;
        end;
        XferFlag7 := 1;
        RunXferWin(XferAddr, 0, 1);
        FreeApZmodem2(XferAddrValue);
        if (FidoFlag=10) and (EngFlag40=1) then begin
          ChangeBufferSizes(EngTotalPtr, 0, FidoNum7 + 100);
        end;
      end;
      if FidoFlag=10 then begin
        XferNum3 := XferNum3 and 32767;
      end;
      InitZmodem(XferAddrValue, EngTotal);
      if PortResult=0 then begin
        SetNextFileFunc(XferAddr, @ApAbsPclFindFile);
        SetFileMask(XferAddr, 'asdx1asd');
        ApZmodemCheckStatus4(XferAddr);
        FreeApZmodem2(XferAddrValue);
      end;
    end else begin
      if LastKey<>27 then begin
        EmsiLinkWriteLine('Other end could not recieve');
      end;
    end;
  end;
  { Mark the start of the interval. }
  procedure TimeFidoMail;
  var
    Buf208: array[1..22] of byte;
    Temp3: TStr21 absolute Buf208;
    Val22: byte;
    Val23: byte absolute Val22;
    Buf199: array[1..3] of byte;
    Num12: word absolute Buf199;
    Buf209: array[1..6] of byte;
    Val24: byte absolute Buf209;
  begin
    Val24 := 0;
    StartClock(6);
    StartClock(8);
    Temp3 := '     ';
    while (ElapsedSecs(8)<75) and (ElapsedSecs(6)<5) and (GetApCom3(EngTotal)<>0) and (Temp3<>'**'#24'B0') and (
Temp3<>'   '#13#10) and (Num12<>27) do begin
      if TermEngCopyData(Val23)<>0 then begin
        StartClock(6);
        Temp3 := copy(Temp3, 2, 4)+chr(Val23);
      end;
    end;
    WaitTicks(50);
    if GetApCom3(EngTotal)<>0 then begin
      if (FidoFlag=10) and (EngFlag40=1) then begin
        ChangeBufferSizes(EngTotalPtr, 0, 16484);
      end;
      RunXferWin4(EngTotal, 1, FidoFlag, 1, '');
      if (FidoFlag=10) and (EngFlag40=1) then begin
        ChangeBufferSizes(EngTotalPtr, 0, FidoNum7 + 100);
      end;
    end;
  end;
  { Mark the start of the interval. }
  function FidoMailAllocBufferDevice(Val25: TStr80; Temp4: TStr80; Temp5: TStr30; Val26: byte; Val27: byte; Val28: byte):
  byte;
  var
    Buf210: array[1..2] of byte;
    Num16: word absolute Buf210;
    Val29: byte;
    Val30: byte absolute Val29;
    Val31: byte;
    Val32: byte absolute Val31;
    Val33: byte;
    Val34: byte absolute Val33;
    Val35: byte;
    Val36: byte absolute Val35;
    Buf211: array[1..4] of byte;
    Val37: byte absolute Buf211;
    Total9: longint absolute Buf211;
  begin
    StartClock(1);
    FidoFlag10 := 0;
    Total9 := 0;
    Val2 := Val26;
    FidoMailAllocBufferDevice := 0;
    if GetTermUtil6(Slot22[FidoFlag15].v)<>0 then begin
      TimeTermUtil4('You must define address Zone:Net/Node.Point', 50, 1);
    end else begin
      Val32 := EngFlag33;
      EngFlag33 := 0;
      getmem(IemsTotalPtr, 2048);                                       { Allocate the work area. }
      if GetApCom3(EngTotal)=0 then begin
        Val34 := 0;
        Val36 := XferFlag22;
        if (UserFlag35<>0) and (Val28=0) then begin
          ShowConfigDevice(ScreenCols - 31, Val36);
        end;
        repeat
          inc(Val34);
          LastKey := 0;
          if Val34>1 then begin
            FlushInBuffer(EngTotal);
            UpperTermEngDial(DialArea30, 0);
            ReportDialogsCarrier2(1);
            TermEngClearBuffer;
            WaitTicks(50);
            if DialNum10<>0 then begin
              WriteColourAt(ScreenCols - 30, ScreenRows - 2, TranFlag6, '            Pausing for     ');
              StartClock(8);
              while (DialNum10>ElapsedSecs(8)) and (KeyReady=0) do begin
                WriteColourAt(ScreenCols - 6, ScreenRows - 2, TranFlag7, NumberField(DialNum10 - ElapsedSecs(8), 3));
                RunTermEng6(DialFlag17, DialFlag18);
              end;
              WriteColourAt(ScreenCols - 30, ScreenRows - 2, TranFlag6, ' (A)dd time, Timeout in     ');
              PutCellAttr(ScreenCols - 28, ScreenRows - 2, TranFlag7);
              UserFlag50 := FileFlag14;
              if KeyReady<>0 then begin
                LastKey := ReadKeyCode;
              end;
            end;
          end;
          if LastKey<>27 then begin
            if Val28<>0 then begin
              if Slot92[Arg3].v<>255 then begin
                if Slot92[Arg3].v=0 then begin
                  Val36 := ImpoFlag;
                end else begin
                  Val36 := Slot92[Arg3].v;
                end;
                if XferFlag22<>Val36 then begin
                  ShowTermUtil('Changing device');
                  RunTermEng7;
                  SetTermEng9(Val36);
                  ReportTermEngAddress(1);
                  ReportDialogsCarrier3(0, ModeFlag8);
                  WaitTicks(150);
                  TermEngClearBuffer;
                  CloseWindow;
                end else begin
                  SetTermEng9(Val36);
                  ReportTermEngAddress(1);
                end;
                DialTotal6 := ConfTotal5;
              end;
            end else begin
              if XferFlag22<>Val36 then begin
                ShowTermUtil('Changing device');
                RunTermEng7;
                SetTermEng9(Val36);
                ReportTermEngAddress(1);
                ReportDialogsCarrier3(0, ModeFlag8);
                WaitTicks(150);
                TermEngClearBuffer;
                CloseWindow;
              end else begin
                ReportTermEngAddress(1);
              end;
            end;
            WaitTicks(50);
            if (TOctetView17(Val25).v)<>0 then begin
              EmsiLinkWriteLine('Sending '+Val25);
              UpperTermEngDial(Val25, 0);
              WaitTicks(50);
            end;
            FlushInBuffer(EngTotal);
            EmsiLinkWriteLine('Dialing '+Temp4);
            UpperTermEngDial(Temp4+ModeArea, 0);
            if EmsiFlag4<>0 then begin
              EmsiLinkWriteLine('Portal of Power simulation');
            end;
            if (TOctetView9(Temp5).v)<>0 then begin
              EmsiLinkWriteLine('Password protected session ('+GetTermUtil4(Temp5)+')');
            end;
            StartClock(8);                                              { Mark the start of the interval. }
            while (KeyReady=0) and (ElapsedSecs(8)<2) do begin
              RunTaskEnv2;
            end;
            FlushInBuffer(EngTotal);
            TermEngClearBuffer;
            if (FidoFlag12<>0) and (FidoFlag27<>0) then begin
              Val4 := FidoFlag13;
              FidoFlag13 := 0;
              DialerReadDateFile(DialArea29Buffer[POctetAt77(DialTotal)^.v], PText255At33(DialTotal)^.v);
              FidoFlag13 := Val4;
              EmsiLinkWriteLine(UIFlag41Text);
            end else begin
              {$I+}writeln(output); {$I-}
            end;
            StartClock(1);
            StartClock(8);
            Num16 := DialNum9;
            Val30 := 0;
            while (Num16>ElapsedSecs(8)) and (GetApCom3(EngTotal)=0) and (Val30=0) and (LastKey=0) do begin
              if KeyReady<>0 then begin
                LastKey := ReadKeyCode;
                case LastKey of
                  65, 97: begin
                    if Num16<300 then begin
                      inc(Num16, 15);
                    end;
                    LastKey := 0;
                  end;
                  32: begin
                  end;
                  else begin
                    if LastKey<>27 then begin
                      LastKey := 0;
                    end;
                  end;
                end;
              end;
              WriteColourAt(ScreenCols - 6, ScreenRows - 2, TranFlag7, NumberField(Num16 - ElapsedSecs(8), 3));
              UserFlag50 := FileFlag14;
              StartClock(7);                                            { Mark the start of the interval. }
              while (UIAddr3View(EngTotal)<>0) and (ElapsedSecs(7)<2) and (KeyReady=0) do begin
                while TermEngCopyData(HostFlag39)<>0 do begin
                  {$I+}write(output, chr(HostFlag39)); {$I-}
                end;
                WaitTicks(1);
              end;
              if ((pos(DialArea29, UpperString(KeysFlag10Text)))<>0) and (GetApCom3(EngTotal)<>0) then begin
                WaitTicks(25);
              end;
              if GetApCom3(EngTotal)=0 then begin
                for CallNum := 1 to 4 do begin
                  if (Slot115[CallNum].v<>0) and ((pos(FidoBuf2Buffer[CallNum], UpperString(KeysFlag10Text)))<>0) then
begin
                    Val30 := CallNumValue;
                    ShowErrorMessage(FidoBuf2Buffer[CallNum], 1);
                    RunTermEng3(FidoBuf2Buffer[CallNum]);
                  end;
                end;
              end;
              RunTermEng6(DialFlag17, DialFlag18);
            end;
            {$I+}writeln(output); {$I-}
          end;
        until (GetApCom3(EngTotal)<>0) or (LastKey=27) or ((Val34>=FidoFlag16) and (FidoFlag16<>0));
      end else begin
        EmsiLinkWriteLine('Carrier high, handshake at once');
      end;
      if (GetApCom3(EngTotal)=0) and (HostFlag32<>0) then begin
        KeysPosn := 0;
        PadTermUtilTime(0, 0);
      end else begin
        if (LastKey<>27) and (GetApCom3(EngTotal)<>0) then begin
          if HostFlag32=0 then begin
            StartClock(1);                                              { Mark the start of the interval. }
          end;
          TimeDialer(0);
          if FidoFlag12<>0 then begin
            inc(DialTotal2, DialTotal3);
            DialTotal3 := 0;
          end;
          inc(PWordAt227(DialTotal)^.v);
          EmsiLinkWriteLine('Carrier detect');
          StartClock(8);
          while (UIAddr3View(EngTotal)<>0) and (GetApCom3(EngTotal)<>0) and (ElapsedSecs(8)<2) do begin
            if TermEngCopyData(ImpoFlag6)<>0 then begin
              {$I+}write(output, chr(ImpoFlag6)); {$I-}
            end;
          end;
          StartClock(8);
          getmem(EmsiTotalPtr, 521);
          fillchar(EmsiTotalPtr^, 521, 0);
          if EmsiLinkGet(FidoFlag3, FidoFlag4, Val28, FidoFlag, Arg3, Temp5, 1, Val37)<>0 then begin
            XferFlag := 0;
            ShowTermUtil4;
            FidoMailUpdate;
            TimeFidoMail;
            CloseTermUtil;
            ZmodFlag4 := 0;
            TermEngClearBuffer;
            FidoMailAllocBufferDevice := 1;
            ReportDialogsCarrier2(1);
            if Val27<>0 then begin
              RunNodeList2(Val27);
            end;
          end else begin
            if LastKey<>27 then begin
              EmsiLinkWriteLine('Timeout, terminating');
            end;
          end;
          freemem(EmsiTotalPtr, 521);                                   { Return the work area to the heap. }
        end;
      end;
      Val4 := FidoFlag14;
      FidoFlag14 := 0;
      if FidoFlag27<>0 then begin
        KeysPosn := 0;
        ReportDialogsCarrier2(1);
        ReportDialogsCarrier(ElapsedSecs(1) + Total9);
        UserFlag50 := UserFlag9;
        if ImpoFlag8<>0 then begin
          {$I+}writeln(output, #13+MenuFmtReadDate+' '+MenuFmtReadTime2+' '+ImpoFlag8Text); {$I-}
        end;
      end else begin
        KeysPosn := -1;
        ReportDialogsCarrier2(1);
        ReportDialogsCarrier(ElapsedSecs(1) + Total9);
      end;
      FidoFlag14 := Val4;
      freemem(IemsTotalPtr, 2048);
      EngFlag33 := Val32;
      if (FidoFlag10<>0) and (FidoFlag17<>0) and (RunExternalProgram('', FidoFlag17Text, 0, 0, 1)=0) then begin
        ShowErrorMessage('Error running incoming mail program', 1);
      end;
    end;
  end;
  { Run fido mail. }
  procedure RunFidoMail2;
  begin
    if RunNodeList3(FidoArea5, ImpoFlag8Text, InfoArea198, InfoArea199, FidoArea3, 1, '', Slot43[FidoFlag15].v)<>0 then
  begin
      FidoMailAllocBufferDevice(FidoArea5, ImpoFlag8Text, InfoArea198, FidoFlag6, 1, 0);
    end;
  end;
  { Confirm Delete files after sending. }
  procedure FidoMailFindFileFiles;
  var
    Buf212: array[1..62] of byte;
    Val38: byte absolute Buf212;
    Temp6: string absolute Buf212;
    Buf213: array[1..26] of byte;
    Val39: byte absolute Buf213;
    Temp7: string absolute Buf213;
    Buf214: array[1..26] of byte;
    Val40: byte absolute Buf214;
    Temp8: string absolute Buf214;
    Buf215: array[1..256] of byte;
    Temp9: text absolute Buf215;
    Buf216: array[1..512] of byte;
    Val41: byte absolute Buf216;
    Buf217: array[1..32] of byte;
    Temp10: TStr30 absolute Buf217;
    Val42: byte;
    Val43: byte absolute Val42;
    Val44: byte;
    Val45: byte absolute Val44;
    Val46: byte;
    Val47: byte absolute Val46;
    Buf218: array[1..3] of byte;
    Val48: byte absolute Buf218;
    Temp11: TStr1 absolute Buf218;
  begin
    Val40 := 0;
    Val38 := 0;
    Val39 := 0;
    FidoFlag25 := RunNodeList3(FidoArea5, Val38, Val39, Val40, FidoArea3, 0, '', Slot43[FidoFlag15].v);
    TermUtilClearBuffer2(Temp8, FidoFlag30);
    if (FidoFlag25=0) and (Val40<>0) then begin
      FidoFlag25 := ConfirmChoice('Address not found, send to '+FormatTermUtil3(FidoFlag30View)+' anyway ?', 0, 0);
    end;
    if FidoFlag25<>0 then begin
      Val43 := FidoFlag11;
      FidoFlag11 := 0;
      FileMgrClearBuffer(0);
      FidoFlag11 := Val43;
      if (ConfFlagCount<>0) and (LastKey=27) then begin
        FreeApAbsPcl5(XferAddrCount, ConfFlag, FileNum2);
      end else begin
        if (ConfFlagCount<>0) and (LastKey<>27) then begin
          TermUtilClearBuffer2(Temp8, FidoFlag30);
          if ConfirmChoice('Delete files after sending', 0, 0)<>0 then begin
            Temp11 := '^';
          end else begin
            Val48 := 0;
          end;
          if FidoFlag6<>0 then begin
            Temp10 := 'MANUMAIL';
            FidoFlag30Word := FidoNum2;
            findfirst(NodeListExpandPath(FidoFlag30Word)+'*.*', 32, SearchRec(ConfBuf9View));
            if DosStatus=3 then begin
              MakeDirectories(NodeListExpandPath(FidoFlag30Word));
            end;
          end else begin
            Temp10 := HexWord(FidoNum4)+HexWord(FidoNum5);
            if FidoNum6<>0 then begin
              Temp10 := Temp10+'.PNT\0000'+HexWord(FidoNum6);
            end;
            findfirst(NodeListExpandPath2(FidoFlag30View)+'*.*', 32, SearchRec(ConfBuf9View));
            if DosStatus=3 then begin
              MakeDirectories(NodeListExpandPath3(FidoFlag30View));
            end;
          end;
          if (TermUtilAssignFile2(NodeListExpandPath(FidoFlag30Word)+Temp10+'.CLO', 1))<>0 then begin
            {$I+}settextbuf(PhonStream, Val41, 512); {$I-}
            FidoFlag25 := UserFlag36;
            if FidoFlag25<>0 then begin
              assign(FidoArea2File, NodeListExpandPath(FidoFlag30Word)+Temp10+'.BBS');
              append(FidoArea2File);
              if ioresult<>0 then begin
                rewrite(FidoArea2File);
                if ioresult<>0 then begin
                  FidoFlag25 := 0;
                end;
              end;
            end;
            InitAscii(XferAddrValue, EngTotal);
            SetFileList(XferAddr, ConfFlagCount);
            SetNextFileFunc(XferAddr, @ApAbsPclSetStatus4);
            POctetAt249(PLongAt0(XferAddrCount)^)^.v := 1;
            PWordAt254(PLongAt0(XferAddrCount)^)^.v := 0;
            Val47 := 0;
            while ApAbsPclSetStatus4(XferAddr, ImpoFlag8Text)<>0 do begin
              {$I+}writeln(PhonStream, Temp11+ImpoFlag8Text); {$I-}
              if FidoFlag25<>0 then begin
                Val45 := 0;
                assign(Temp9, AddBackslash(StrCaseCopyText5(ImpoFlag8Text))+'FILES.BBS');
                {$I+}settextbuf(Temp9, PhonFlag33, 4096); {$I-}
                reset(Temp9);
                FidoNum3 := ioresult;
                if FidoNum3=0 then begin
                  Val45 := 2;
                end else begin
                  assign(Temp9, AddBackslash(StrCaseCopyText5(ImpoFlag8Text))+'DESCRIPT.ION');
                  {$I+}settextbuf(Temp9, PhonFlag33, 4096); {$I-}
                  reset(Temp9);
                  FidoNum3 := ioresult;
                  if FidoNum3=0 then begin
                    Val45 := 1;
                  end;
                end;
                if Val45<>0 then begin
                  InfoArea198 := StrCaseCopyText3(ImpoFlag8Text);
                  if Val47=0 then begin
                    Val47 := 1;
                    {$I+}writeln(FidoArea2File); {$I-}
                    {$I+}writeln(FidoArea2File, '- Files from '+UserBuf5Buffer[FidoFlag15]+' '+FormatTermUtil3(
Slot22[FidoFlag15].v)); {$I-}
                    {$I+}writeln(FidoArea2File, '- Via '+GetStrUtil14('cx'#9'°p¶∫‰G', 23455, -1161939681)+' '+UtilArea+
  ' '+
MenuFmtReadDate+' '+MenuFmtReadTime2); {$I-}
                    {$I+}writeln(FidoArea2File); {$I-}
                  end;
                  ImpoFlag7 := 0;
                  {$I+}while ((byte(eof(Temp9)))=0) and (ImpoFlag7=0) do begin{$I-}
                    {$I+}readln(Temp9, UIFlag41Text); {$I-}
                    if UpperString(WordAt(UIFlag41Text, 1))=InfoArea198 then begin
                      ImpoFlag7 := 1;
                      if Val45=1 then begin
                        CallNum := pos(' ', UIFlag41Text);
                        if CallNum<>0 then begin
                          {$I+}writeln(FidoArea2File, PadRight(copy(UIFlag41Text, 1, CallNum), 13)+copy(UIFlag41Text,
  CallNum + 1,
255)); {$I-}
                        end;
                      end else begin
                        if Val45=2 then begin
                          {$I+}writeln(FidoArea2File, UIFlag41Text); {$I-}
                          UIFlag41Text := ' ';
                          {$I+}while (UIFlag41<>0) and (FidoFlag26=32) and ((byte(eof(Temp9)))=0) do begin{$I-}
                            {$I+}readln(Temp9, UIFlag41Text); {$I-}
                            if (UIFlag41<>0) and (FidoFlag26=32) then begin
                              {$I+}writeln(FidoArea2File, UIFlag41Text); {$I-}
                            end;
                          end;
                        end;
                      end;
                    end;
                  end;
                  if ImpoFlag7=0 then begin
                    {$I+}writeln(FidoArea2File, PadRight(InfoArea198, 13)+'No description'); {$I-}
                  end;
                  close(Temp9);
                  FidoNum3 := ioresult;
                end;
              end;
            end;
            close(PhonStream);
            FidoNum3 := ioresult;
            if FidoFlag25<>0 then begin
              close(FidoArea2File);
              FidoNum3 := ioresult;
            end;
            FreeApAscii2(XferAddrValue);
            FreeApAbsPcl5(XferAddrCount, ConfFlag, FileNum2);
            if (FidoFlag25<>0) and (Val45<>0) then begin
              reset(PhonStream);
              assign(FidoArea2File, NodeListExpandPath(FidoFlag30Word)+Temp10+'.TMP');
              rewrite(FidoArea2File);
              while (byte(eof(PhonStream)))=0 do begin
                readln(PhonStream, UIFlag41Text);
                if UIFlag41Text<>'^'+NodeListExpandPath(FidoFlag30Word)+Temp10+'.BBS' then begin
                  writeln(FidoArea2File, UIFlag41Text);
                end;
              end;
              writeln(FidoArea2File, '^'+NodeListExpandPath(FidoFlag30Word)+Temp10+'.BBS');
              close(PhonStream);
              close(FidoArea2File);
              erase(PhonStreamView);
              rename(FidoArea2, NodeListExpandPath(FidoFlag30Word)+Temp10+'.CLO');
              FidoNum3 := ioresult;
            end else begin
              if FidoFlag25<>0 then begin
                erase(FidoArea2);
              end;
            end;
            RunNodeList2(1);
            if (Val38<>0) and (FidoFlag6=0) and (ConfirmChoice('Call system now ?', 0, 1)<>0) then begin
              FidoMailAllocBufferDevice(FidoArea5, Temp6, Temp7, FidoFlag6, 1, 0);
            end;
          end;
        end;
      end;
    end;
  end;
  { Start the directory search. }
  procedure FidoMailFindFileAddress;
  var
    Buf212: array[1..62] of byte;
    Val38: byte absolute Buf212;
    Temp6: string absolute Buf212;
    Buf213: array[1..26] of byte;
    Val39: byte absolute Buf213;
    Temp7: string absolute Buf213;
    Buf214: array[1..26] of byte;
    Val40: byte absolute Buf214;
    Temp8: string absolute Buf214;
  begin
    Val40 := 0;
    Val38 := 0;
    Val39 := 0;
    FidoFlag25 := RunNodeList3(FidoArea5, Val38, Val39, Val40, FidoArea3, 0, '', Slot43[FidoFlag15].v);
    TermUtilClearBuffer2(Temp8, FidoFlag30);
    if (FidoFlag25=0) and (Val40<>0) then begin
      FidoFlag25 := ConfirmChoice('Address not found, send to '+FormatTermUtil3(FidoFlag30View)+' anyway ?', 0, 0);
    end;
    if FidoFlag25<>0 then begin
      RunFileTags5(1);
      SetuNum4 := 0;
      for CallNum := 1 to FileFlag do begin
        if Slot113[CallNum].v<>0 then begin
          inc(SetuNum4);
        end;
      end;
      if (SetuNum4<>0) and (LastKey<>27) then begin
        if FidoFlag6<>0 then begin
          ImpoFlag8Text := 'MANUMAIL';
          FidoFlag30Word := FidoNum2;
          findfirst(NodeListExpandPath(FidoFlag30Word)+'*.*', 32, SearchRec(ConfBuf9View));
          if DosStatus=3 then begin
            MakeDirectories(NodeListExpandPath(FidoFlag30Word));
          end;
        end else begin
          ImpoFlag8Text := HexWord(FidoNum4)+HexWord(FidoNum5);
          if FidoNum6<>0 then begin
            ImpoFlag8Text := ImpoFlag8Text+'.PNT\0000'+HexWord(FidoNum6);
          end;
          findfirst(NodeListExpandPath2(FidoFlag30View)+'*.*', 32, SearchRec(ConfBuf9View));
          if DosStatus=3 then begin
            MakeDirectories(NodeListExpandPath3(FidoFlag30View));
          end;
        end;
        if (TermUtilAssignFile2(NodeListExpandPath(FidoFlag30Word)+ImpoFlag8Text+'.REQ', 1))<>0 then begin
          for CallNum := 1 to FileFlag do begin
            if Slot113[CallNum].v<>0 then begin
              writeln(PhonStream, FileBufBuffer[CallNum]);
              if ioresult<>0 then begin
                CallNum := FileFlag;
              end;
            end;
          end;
          close(PhonStream);
          FidoNum3 := ioresult;
          RunNodeList2(1);
          if (Val38<>0) and (FidoFlag6=0) and (ConfirmChoice('Call system now ?', 0, 1)<>0) then begin
            FidoMailAllocBufferDevice(FidoArea5, Temp6, Temp7, FidoFlag6, 1, 0);
          end;
        end;
      end;
    end;
  end;
  { Run fido mail. }
  procedure RunFidoMail3;
  var
    Buf194: array[1..2] of byte;
    Num17: word absolute Buf194;
    Val49: byte;
    Val50: byte absolute Val49;
    Val51: byte;
    Val52: byte absolute Val51;
    Buf219: array[1..2] of byte;
    Idx: integer absolute Buf219;
    Val53: byte;
    Val54: byte absolute Val53;
    { Start the directory search. }
    procedure FidoMailFindFileDirectory(TCharArray1: byte);
    var
      Buf220: array[1..2] of byte;
      Num18: word absolute Buf220;
      Buf221: array[1..2] of byte;
      Num19: word absolute Buf221;
    begin
      Val54 := XferFlag21;
      XferFlag21 := 1;
      Num18 := StarFlag29Word;
      Num19 := WindFlag34Word;
      SetWindow(3, 18, ScreenCols - 2, ScreenRows - 2);
      MoveCursor(1, 1);
      ClearWindow;
      MoveCursor(1, 1);
      RunWindows3;
      repeat
        WriteColourAt(27, TCharArray1 + 1, FileFlag14, #26);
        Idx := 0;
        assign(PhonStream, NodeArea2+'MANUMAIL.REQ');
        rewrite(PhonStream);
        FidoNum3 := ioresult;
        if FidoNum3<>0 then begin
          if FidoNum3=3 then begin
            ShowErrorMessage('Outbound directory not found', 1);
          end else begin
            ShowErrorMessage(FormatDialogsError(FidoNum3), 1);
          end;
          exit;
        end;
        Idx := 0;
        SetuNum4 := 0;
        FidoFlag25 := 1;
        for CallNum := 1 to FileFlag do begin
          if Slot113[CallNum].v<>0 then begin
            findfirst(UserArea11+FileBufBuffer[CallNum], 32, SearchRec(ConfBuf9View));
            if DosStatus<>0 then begin
              if FidoFlag25<>0 then begin
                {$I+}writeln(PhonStream, FileBufBuffer[CallNum]); {$I-}
                inc(SetuNum4);
                if Slot39[TCharArray1].v<=SetuNum4 then begin
                  FidoFlag25 := 0;
                end;
              end;
              inc(Idx);
            end;
          end else begin
            dec(Idx);
          end;
        end;
        if Idx<=0 then begin
          Idx := 0;
        end;
        close(PhonStream);
        FidoNum3 := ioresult;
        RunNodeList2(0);
        inc(Num17);
        UserFlag50 := SetuFlag10;
        WriteAt(14, 5, NumberField(Num17, 4));
        WriteAt(14, 6, NumberField(Idx, 4));
        FidoArea5Value := 0;
        ImpoFlag8Text := DialArea29Buffer[Slot38[TCharArray1].v]+FidoFlag20Buffer[TCharArray1];
        InfoArea198Value := 0;
        InfoArea199Value := 0;
        FidoArea3Value := 0;
        FidoFlag6 := 1;
        FidoMailAllocBufferDevice(FidoArea5, ImpoFlag8Text, InfoArea198, FidoFlag6, 0, 0);
        ScanWinPick2;
        StartClock(8);                                                  { Mark the start of the interval. }
        while ((FidoNum + 2)>ElapsedSecs(8)) and (LastKey<>27) and (LastKey<>32) do begin
          if KeyReady<>0 then begin
            LastKey := ReadKeyCode;
          end;
          WriteColourAt(ScreenCols - 6, ScreenRows - 2, TranFlag7, NumberField((FidoNum + 2) - ElapsedSecs(8), 3));
          RunTaskEnv2;
        end;
        WriteColourAt(27, TCharArray1 + 1, UserFlag9, ' ');
        inc(TCharArray1);
        while (TCharArray1<11) and (Slot116[TCharArray1].v=0) do begin
          inc(TCharArray1);
        end;
        if TCharArray1>10 then begin
          TCharArray1 := 1;
        end;
      until (Idx=0) or (LastKey=27);
      RunWindows4;
      StarFlag29Word := Num18;
      WindFlag34Word := Num19;
      if Idx<=0 then begin
        ShowErrorMessage('No more files to request', 1);
      end;
      assign(PhonStream, NodeArea2+'MANUMAIL.REQ');
      erase(PhonStreamView);
      FidoNum3 := ioresult;
      XferFlag21 := Val54;
    end;
    { Auto request settings and help. }
    procedure ShowFidoMailFiles;
    begin
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(2, 10, Val52, ConfFlag31, 28, 30, 0);
      if LastKey<>27 then begin
        ShowConfigDial(FidoFlag18Buffer[Val52]);
        if LastKey<>65535 then begin
          WriteColourAt(36, Val52 + 1, SetuFlag10, LongStr(Slot38[Val52].v));
          if DrawWinPick3(41, Val52 + 1, SetuFlag10, SetuFlag11, 3, 100, FidoFlag19Buffer[Val52])<>27 then begin
            WriteColourAt(41, Val52 + 1, SetuFlag10, NumberField(Slot39[Val52].v, 3));
            if GetTermEng3(45, Val52 + 1, 25, Slot117[Val52].v)<>27 then begin
              if (Slot116[Val52].v<>0) and (Slot116[Val52].v<5) and (Slot118[Val52].v in [80, 112])
then begin
                CallNum := LeadingNumber(copy(FidoFlag20Buffer[Val52], 2, 255));
                Slot116[Val52].v := 0;
                if CallNum<>0 then begin
                  if FidoFlag27=0 then begin
                    PhoneIOReadBlockPhonebook;
                  end;
                  if CallNum<=PhonPosn then begin
                    Slot117[Val52].v := PText255At33(DialTotalBuffer[CallNum])^.v;
                  end;
                end;
                WriteAt(45, Val52 + 1, PadRight(FidoFlag20Buffer[Val52], 25));
              end else begin
                if (Slot116[Val52].v<6) or (TrimChars(FidoFlag20Buffer[Val52], [45, 48..57])<>'') then begin
                  FidoArea5Value := 0;
                  if (RunNodeList3(FidoArea5, HostFlag41View, InfoArea199, InfoArea200, FidoArea3, 0, #255+UpperString(
FidoFlag20Buffer[Val52]), Slot43[FidoFlag15].v))<>0 then begin
                    Slot117[Val52].v := copy(HostFlag41View, 1, 25);
                    WriteAt(45, Val52 + 1, PadRight(FidoFlag20Buffer[Val52], 25));
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  begin
    OpenWindow(1, 1, ScreenCols, 17, ConfFlag30, UserFlag9, 3, 0, HostFlag27, ' Auto request ');
    UserFlag50 := ConfFlag30;
    WriteAt(0, 16, chr(SmarFlag3)+RepeatChar(TranFlag, ScreenCols - 2)+chr(SmarFlag4));
    DrawWindows(21, 1, 25, 11, ConfFlag30, 1, 0);
    PutCellChar(23, 1, 26);
    PutCellChar(23, 11, 27);
    PutCellChar(21, 3, 24);
    PutCellChar(21, 8, 24);
    PutCellChar(25, 4, 25);
    PutCellChar(25, 9, 25);
    ProcessWindows(19, 1, 19, 15, DialFlag4);
    WriteAt(19, 0, chr(UserFlag3));
    WriteAt(19, 16, '¡');
    WriteAt(0, 4, chr(SmarFlag3)+RepeatChar(TranFlag, 18)+chr(SmarFlag4));
    UserFlag50 := UserFlag9;
    WriteAt(2, 1, 'Make autorequest');
    WriteAt(2, 2, 'Select files');
    WriteAt(2, 3, 'Edit numbers');
    WriteAt(2, 5, 'Calls      :');
    WriteAt(2, 6, 'Files left :');
    WriteAt(28, 1, ' # Prefix MaxReq Phone/node/searchstring/Pxxx (P12)');
    WriteAt(2, 9, 'Space = Next');
    WriteAt(2, 10, 'Esc   = Abort');
    UserFlag50 := SetuFlag10;
    for CallNum := 1 to 10 do begin
      WriteAt(28, CallNum + 1, NumberField(CallNum, 2)+'      '+LongStr(Slot38[CallNum].v)+'    '+NumberField(
Slot39[CallNum].v, 3)+' '+FidoFlag20Buffer[CallNum]);
    end;
    Num17 := 0;
    Idx := 0;
    ProtFlag40 := 1;
    Val52 := 1;
    repeat
      SetHelpTopic('POINTSYS.HLP', '^hAuto request^n');                 { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(1, 3, ProtFlag40, ConfFlag31, 1, 18, 0);
      if LastKey<>27 then begin
        case ProtFlag40 of
          1: begin
            if FileFlag<>0 then begin
              if StarFlag17=7 then begin
                Val50 := 1;
                LastKey := PickItem(2, 10, Val50, ConfFlag31, 28, 30, 0);
                if LastKey<>27 then begin
                  FidoMailFindFileDirectory(Val50);
                end;
              end else begin
                ShowDialogsConfiguration;
              end;
            end else begin
              ShowErrorMessage('Select files to request first', 1);
            end;
            ScanWinPick2;
          end;
          2: begin
            RunFileTags5(1);
          end;
          3: begin
            ShowFidoMailFiles;
          end;
        end;
        LastKey := 0;
      end;
    until LastKey=27;
    CloseWindow;
  end;
  { Allocate the work area. }
  procedure FidoMailReadBlockMessage;
  var
    Buf222: array[1..128] of byte;
    Temp12: file absolute Buf222;
    Buf223: array[1..4] of byte;
    Addr: pointer absolute Buf223;
    Buf224: array[1..2] of byte;
    Num20: word absolute Buf224;
    Buf225: array[1..2] of byte;
    Num21: word absolute Buf225;
    Buf226: array[1..2] of byte;
    Num22: word absolute Buf226;
    Buf227: array[1..2] of byte;
    Num23: word absolute Buf227;
    Buf228: array[1..6] of byte;
    Num24: word absolute Buf228;
    Buf229: array[1..2] of byte;
    Num25: word absolute Buf229;
    Buf230: array[1..2] of byte;
    Num26: word absolute Buf230;
    Buf231: array[1..2] of byte;
    Num27: word absolute Buf231;
    Buf232: array[1..2] of byte;
    Num28: word absolute Buf232;
    Val55: byte;
    Val56: byte absolute Val55;
    Buf233: array[1..3] of byte;
    Num29: word absolute Buf233;
    Buf234: array[1..4] of byte;
    Num30: word absolute Buf234;
    Buf235: array[1..2] of byte;
    Num31: word absolute Buf235;
    Buf236: array[1..8] of byte;
    Val57: byte absolute Buf236;
    Val58: byte;
    Val59: byte absolute Val58;
    Val60: byte;
    Val61: byte absolute Val60;
    Buf237: array[1..2] of byte;
    Num32: word absolute Buf237;
    Buf238: array[1..2] of byte;
    Num33: word absolute Buf238;
    Buf239: array[1..2] of byte;
    Num34: word absolute Buf239;
    Buf240: array[1..2] of byte;
    Num35: word absolute Buf240;
    Buf241: array[1..2] of byte;
    Num36: word absolute Buf241;
    Buf242: array[1..2] of byte;
    Num37: word absolute Buf242;
    Buf243: array[1..2] of byte;
    Num38: word absolute Buf243;
    Buf244: array[1..2] of byte;
    Num39: word absolute Buf244;
    Buf245: array[1..2] of byte;
    Num40: word absolute Buf245;
    Buf246: array[1..2] of byte;
    Num41: word absolute Buf246;
    Buf247: array[1..2] of byte;
    Num42: word absolute Buf247;
    Buf210: array[1..2] of byte;
    Val62: byte absolute Buf210;
    Num16: word absolute Buf210;
    Buf248: array[1..20] of byte;
    Val63: byte absolute Buf248;
    Buf249: array[1..4] of byte;
    Num43: word absolute Buf249;
    Buf250: array[1..2] of byte;
    Num44: word absolute Buf250;
    Buf251: array[1..2] of byte;
    Num45: word absolute Buf251;
    Buf252: array[1..2] of byte;
    Num46: word absolute Buf252;
    Buf253: array[1..2] of byte;
    Num47: word absolute Buf253;
    Buf254: array[1..2] of byte;
    Val64: byte absolute Buf254;
    Num48: word absolute Buf254;
    Buf200: array[1..254] of byte;
    Val65: byte;
    Val66: byte absolute Val65;
    Val67: byte;
    Val68: byte absolute Val67;
    Temp13: string absolute Val67;
    Buf255: array[1..2] of byte;
    Val69: byte absolute Buf255;
    Buf256: array[1..4] of byte;
    Temp14: TStr5 absolute Buf256;
    Buf257: array[1..2] of byte;
    Num49: word absolute Buf257;
    Buf258: array[1..6] of byte;
    Temp15: TByteArray8 absolute Buf258;
    Buf259: array[1..62] of byte;
    Val70: byte absolute Buf259;
  begin
    if memavail<32000 then begin
      ShowErrorMessage('Need more memory', 1);
    end else begin
      Val70 := 0;
      UserFlag := 1;
      SetuNum4 := ShowTermUtil2(FidoArea, 'Node or searchstring', 25, ConfBuf2View);
      ImpoFlag8Text := FidoArea;
      UserFlag := 0;
      FidoArea3Value := 0;
      if (SetuNum4<>27) and (ImpoFlag8<>0) and ((RunNodeList3(FidoArea5, HostFlag41View, InfoArea199, InfoArea200,
  FidoArea3, 0,
ImpoFlag8Text, Slot43[FidoFlag15].v)<>0) or (ConfirmChoice('System not found, continue anyway', 0, 0)<>0)) then begin
        TermUtilClearBuffer2(InfoArea200, FidoFlag30);
        if FidoArea3Value=0 then begin
          FidoArea3 := 'Sysop';
        end;
        SetuNum4 := ShowTermUtil2(FidoArea3, 'To: ('+NodeFlag10View+', '+FormatTermUtil3(FidoFlag30View)+')', 70,
  ConfBuf2View);
        FidoArea3 := copy(FidoArea3, 1, 35);
        if (SetuNum4=27) or (FidoArea3Value=0) then begin
        end else begin
          ImpoFlag8 := 0;
          if FidoFlag7=0 then begin
            UIFlag41Text := 'Subject: (No pkt password)';
          end else begin
            UIFlag41Text := 'Subject: (Pkt password: '+FidoFlag7View+')';
          end;
          SetuNum4 := ShowTermUtil2(ImpoFlag8Text, UIFlag41Text, 70, ConfBuf2View);
          if (SetuNum4=27) or (ImpoFlag8=0) then begin
          end else begin
            assign(PhonStream, 'TERMINAT.MSG');
            rewrite(PhonStream);
            {$I+}writeln(PhonStream, 'Hi '+WordAt(FidoArea3, 1)); {$I-}
            {$I+}writeln(PhonStream, #13#10#13#10#13#10+UserBuf5Buffer[FidoFlag15]); {$I-}
            close(PhonStream);
            assign(Temp12, 'TERMINAT.MSG');
            reset(Temp12, 1);
            CallTotal3 := filesize(Temp12);
            close(Temp12);
            FidoNum3 := ioresult;
            if ReportDialogsEditor('TERMINAT.MSG')=0 then begin
              exit;
            end;
            reset(Temp12, 1);
            Num22 := filesize(Temp12);
            FidoNum3 := ioresult;
            if Num22=CallTotal3 then begin
              close(Temp12);
              FidoNum3 := ioresult;
            end else begin
              if Num22>16384 then begin
                Num22 := 16384;
                ShowErrorMessage('Message was bigger than 16k, cutting of the rest', 1);
              end;
              getmem(Addr, Num22);                                      { Allocate the work area. }
              {$I+}blockread(Temp12, Addr^, Num22, Num23); {$I-}
              close(Temp12);
              FidoNum3 := ioresult;
              fillchar(Temp13, 256, 0);
              fillchar(Val62, 58, 0);
              gettime(Num38, Num37, Num36, Num21);
              getdate(Num41, Num40, Num39, Num20);
              assign(Temp12, NodeListExpandPath2(FidoFlag30View)+'CUT');
              Temp15 := FidoFlag30View;
              if FidoNum6<>0 then begin
                Num49 := 0;
                if (ShowDialogs('Where do you want the message routed to        ', 'His/hers Boss : '+FormatTermUtil3(
Temp15), 'Directly to   : '+FormatTermUtil3(FidoFlag30View), 1, 1))=1 then begin
                  assign(Temp12, NodeListExpandPath2(Temp15)+'CUT');
                end else begin
                  Temp15 := FidoFlag30View;
                end;
              end;
              findfirst(NodeListExpandPath3(FidoFlag30View)+'*.*', 32, SearchRec(ConfBuf9View));
              if DosStatus=3 then begin
                MakeDirectories(NodeListExpandPath3(FidoFlag30View));
              end;
              reset(Temp12, 1);
              if ioresult<>0 then begin
                rewrite(Temp12, 1);
                if ioresult<>0 then begin
                  ShowErrorMessage('Could not write message in outbound', 1);
                  freemem(Addr, Num22);                                 { Return the work area to the heap. }
                  exit;
                end;
                Num16 := Slot45[FidoFlag15].v;
                Num42 := FidoNum5;
                if ConfTotal5<65535 then begin
                  Num35 := ConfTotal5Word;
                end;
                Num34 := 2;
                Num33 := Slot44[FidoFlag15].v;
                Num32 := FidoNum4;
                Val61 := 255;
                Val59 := word(LeadingNumber(copy(UtilArea, 1, 1)));
                Num31 := Slot43[FidoFlag15].v;
                Num30 := FidoFlag30Word;
                Val56 := word(LeadingNumber(copy(UtilArea, 3, 2)));
                Num29 := 256;
                Num28 := 1;
                Num27 := Num31;
                Num26 := Num30;
                Num25 := Slot46[FidoFlag15].v;
                Num24 := FidoNum6;
                if FidoFlag7<>0 then begin
                  move(FidoFlag8, Val57, FidoFlag7);
                end;
                {$I+}blockwrite(Temp12, Val62, 58, Num23); {$I-}
              end else begin
                if (FileLength(NodeListExpandPath2(Temp15)+'CUT'))>58 then begin
                  {$I+}seek(Temp12, filesize(Temp12) - 2); {$I-}
                end else begin
                  {$I+}seek(Temp12, filesize(Temp12)); {$I-}
                end;
              end;
              Num48 := 2;
              Num47 := Slot45[FidoFlag15].v;
              Num46 := FidoNum5;
              Num45 := Slot44[FidoFlag15].v;
              Num44 := FidoNum4;
              Temp13 := ZeroPad(Num39, 2)+' '+MonthAbbrevBuffer[Num40]+' '+LongStr(Num41 mod 100)+'  '+ZeroPad(
Num38, 2)+':'+ZeroPad(Num37, 2)+':'+ZeroPad(Num36, 2)+#0;
              move(Val66, Val63, 20);
              Num43 := 4;
              {$I+}blockwrite(Temp12, Val64, 34, Num23); {$I-}
              Temp13 := FidoArea3+#0;
              {$I+}blockwrite(Temp12, Val66, Val68, Num23); {$I-}
              Temp13 := UserBuf5Buffer[FidoFlag15]+#0;
              {$I+}blockwrite(Temp12, Val66, Val68, Num23); {$I-}
              Temp13 := ImpoFlag8Text+#0;
              {$I+}blockwrite(Temp12, Val66, Val68, Num23); {$I-}
              CallNum := FidoNum6;
              FidoNum6 := 0;
              ImpoFlag8Text := FormatTermUtil3(FidoFlag30View);
              FidoFlag30View := Slot22[FidoFlag15].v;
              FidoNum6 := 0;
              ImpoFlag8Text := ImpoFlag8Text+' '+FormatTermUtil3(FidoFlag30View);
              Temp13 := #1'INTL '+ImpoFlag8Text+#13#10;
              FidoNum6 := CallNum;
              {$I+}blockwrite(Temp12, Val66, Val68, Num23); {$I-}
              if Slot46[FidoFlag15].v<>0 then begin
                Temp13 := #1'FMPT '+LongStr(Slot46[FidoFlag15].v)+#13#10;
                {$I+}blockwrite(Temp12, Val66, Val68, Num23); {$I-}
              end;
              if FidoNum6<>0 then begin
                Temp13 := #1'TOPT '+LongStr(FidoNum6)+#13#10;
                {$I+}blockwrite(Temp12, Val66, Val68, Num23); {$I-}
              end;
              Temp14 := copy(UtilArea, 1, 4);
              if copy(Temp14, 3, 2)='00' then begin
                delete(Temp14, 2, 3);
              end else begin
                if Val69=48 then begin
                  delete(Temp14, 4, 1);
                end;
              end;
              Temp13 := #1'PID TER '+Temp14;
              if StarFlag17=7 then begin
                Temp13 := Temp13+' +'+TrimRight(RegistrationLine(1, 1))+#13#10;
              end else begin
                Temp13 := Temp13+' -'+GetStrUtil13(FidoBuf3View, 666)+#13#10;
              end;
              {$I+}blockwrite(Temp12, Val66, Val68, Num23); {$I-}
              {$I+}blockwrite(Temp12, Addr^, Num22, Num23); {$I-}
              Temp13 := #13#10+GetStrUtil14('Ωoöî'#22#6'('#255'‘%NâÄ', 25690, -1161950294)+' '+UtilArea+#0;
              {$I+}blockwrite(Temp12, Val66, Val68, Num23); {$I-}
              Temp13 := #0#0;
              {$I+}blockwrite(Temp12, Val66, Val68, Num23); {$I-}
              {$I+}close(Temp12); {$I-}
              freemem(Addr, Num22);                                     { Return the work area to the heap. }
              RunNodeList2(1);
              if (Val70<>0) and (FidoFlag6=0) and (ConfirmChoice('Call system now ?', 0, 1)<>0) then begin
                FidoMailAllocBufferDevice(FidoArea5, HostFlag41View, InfoArea199, 0, 1, 0);
              end;
            end;
          end;
        end;
      end;
    end;
  end;
  { Write the text in the active window. }
  procedure DrawFidoMail;
  begin
    UserFlag50 := ConfFlag30;
    WriteAt(23, 0, RepeatChar(WindFlag, 40));
    ImpoFlag8Text := FormatTermUtil3(Slot22[FidoFlag15].v);
    WriteAt(23, 0, chr(HelpFlag3)+' Outbound '+ImpoFlag8Text+' '+chr(HelpFlag2));
    ColourRect(24, 0, ImpoFlag8 + 34, 0, FileFlag14);
  end;
  { Mark the start of the interval. }
  procedure DrawFidoMailDial(Val25: byte);
  var
    Buf200: array[1..8] of byte;
    Val71: byte;
    Buf260: array[0..1] of byte absolute Val71;
    Val72: byte absolute Val71;
    Val14: byte;
    Val73: byte absolute Val14;
    Val74: byte;
    Val75: byte absolute Val74;
    Val15: byte;
    Val76: byte absolute Val15;
    Val77: byte;
    Val78: byte absolute Val77;
    Buf196: array[1..3] of byte;
    Num9: word absolute Buf196;
    Val16: byte;
    Val17: byte absolute Val16;
  begin
    Val78 := 0;
    for CallNum := 1 to 8 do begin
      if Slot112[CallNum].v<>0 then begin
        Buf260[CallNum] := Slot96[CallNum].v;
      end else begin
        Buf260[CallNum] := 0;
      end;
    end;
    Val17 := 8;
    while (Buf260[Val17]=0) and (Val17>1) do begin
      dec(Val17);
    end;
    Val72 := 0;
    Val73 := FidoFlag16;
    FidoFlag16 := 1;
    Val75 := 0;
    repeat
      if (Val72>0) and (Val76<>0) and (((Val75 + 1)<Val73) or (Val73=0)) then begin
        if Val72=Val17 then begin
          Num9 := DialNum10;
        end else begin
          Num9 := FidoNum;
        end;
        ShowTermUtil('Dial next system in    ');
        StartClock(8);                                                  { Mark the start of the interval. }
        while (Num9>ElapsedSecs(8)) and (KeyReady=0) do begin
          WriteAt(23, 2, NumberField(Num9 - ElapsedSecs(8), 3));
        end;
        if KeyReady<>0 then begin
          LastKey := ReadKeyCode;
        end;
        CloseWindow;
      end;
      inc(Val72);
      while (Val72<9) and ((Slot96[Val72].v=0) or (Slot112[Val72].v=0)) do begin
        inc(Val72);
      end;
      if Val72=9 then begin
        Val72 := 1;
        while (Val72<9) and ((Slot96[Val72].v=0) or (Slot112[Val72].v=0)) do begin
          inc(Val72);
        end;
        inc(Val75);
      end;
      if (Val72<9) and ((Val75<Val73) or (Val73=0)) and (LastKey<>27) and (Buf260[Val72]<>0) then begin
        FidoArea5Value := 0;
        Arg3 := Val72;
        if FidoFlag27<>0 then begin
          PText24At33(DialTotal)^.v := UserBuf12Buffer[Val72];
          POctetAt77(DialTotal)^.v := Slot93[Val72].v;
        end;
        EmsiLinkWriteLine('Calling '+UserBuf11Buffer2[Val72]);
        if FidoMailAllocBufferDevice(FidoArea5, DialArea29Buffer[Slot93[Val72].v]+UserBuf12Buffer[Val72],
  UserBuf13Buffer[Val72], 0, 1,
1)<>0 then begin
          Buf260[Val72] := 0;
          Val78 := 1;
        end;
        ScanWinPick2;
      end;
      Val76 := 0;
      for CallNum := 1 to 8 do begin
        if Buf260[CallNum]<>0 then begin
          Val76 := 1;
        end;
      end;
    until (Val76=0) or (LastKey=27) or ((Val75>=Val73) and (Val73<>0)) or ((Val25=1) and (Val78<>0));
    FidoFlag16 := Val73;
  end;
  { Call Boss settings and help. }
  procedure ShowFidoMailDial;
  begin
    FidoFlag25 := 0;
    for CallNum := 2 to 8 do begin
      if Slot112[CallNum].v<>0 then begin
        FidoFlag25 := 1;
      end;
    end;
    if FidoFlag25=0 then begin
      if InfoArea186Value=0 then begin
        ShowErrorMessage('No primary Boss defined', 1);
        exit;
      end;
      Arg3 := 1;
      if FidoFlag27<>0 then begin
        PText24At33(DialTotal)^.v := InfoArea186;
        POctetAt77(DialTotal)^.v := InfoFlag75;
      end;
      FidoArea5Value := 0;
      FidoMailAllocBufferDevice(FidoArea5, DialArea29Buffer[Slot93[Arg3].v]+UserBuf12Buffer[Arg3], UserBuf13Buffer[Arg3],
  0, 1, 1);
    end else begin
      ShowTermUtil4;
      OpenWindow(10, 2, 63, 13, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Call Boss ');
      UserFlag50 := UserFlag9;
      WriteAt(2, 1, 'Auto Dial Connect    One Boss with several numbers ');
      WriteAt(2, 2, 'Auto Dial All        Connect to different Boss''s');
      for CallNum := 1 to 8 do begin
        if Slot112[CallNum].v<>0 then begin
          WriteColourAt(2, CallNum + 2, SetuFlag10, PadRight(UserBuf11Buffer2[CallNum], 21)+UserBuf12Buffer[CallNum]);
          if Slot96[CallNum].v<>0 then begin
            WriteColourAt(1, CallNum + 2, FileFlag14, chr(FileFlag15));
          end;
        end;
      end;
      UserFlag50 := ConfFlag30;
      ProcessWindows(21, 1, 21, 10, DialFlag4);
      WriteAt(21, 0, chr(UserFlag3));
      WriteAt(21, 11, chr(UserFlag4));
      WriteColourAt(2, 11, HostFlag27, ' '+chr(FileFlag15)+' = Auto Dial ');
      WriteColourAt(25, 11, HostFlag27, ' SPACE to toggle autodial ');
      repeat
        SetHelpTopic('POINTSYS.HLP', '^hCall Boss^n');                  { Select help for this screen. }
        HelpBufPtr := @ShowContextHelp;
        ConfFlag2 := 0;
        SetuNum4 := 0;
        for CallNum := 1 to 8 do begin
          if (Slot96[CallNum].v<>0) and (Slot112[CallNum].v<>0) then begin
            inc(SetuNum4);
          end;
        end;
        if SetuNum4=0 then begin
          ConfFlag6 := 0;
          ConfFlag7 := 0;
        end;
        for CallNum := 1 to 8 do begin
          if Slot112[CallNum].v=0 then begin
            ConfFlag5Buffer[CallNum + 2] := 0;
          end;
        end;
        ConfFlag3 := 1;
        ConfNum := 32;
        LastKey := PickItem(1, 10, FidoFlag24, ConfFlag31, 1, 20, 0);
        if (LastKey=32) and (FidoFlag24>2) then begin
          Slot96[FidoFlag24 - 2].v := byte((Slot96[FidoFlag24 - 2].v)=0);
          if (Slot96[FidoFlag24 - 2].v)<>0 then begin
            WriteColourAt(1, FidoFlag24, FileFlag14, chr(FileFlag15));
          end else begin
            WriteColourAt(1, FidoFlag24, UserFlag9, ' ');
          end;
        end;
      until (LastKey=27) or (LastKey=13);
      CloseWindow;
      CloseTermUtil;
      if LastKey<>27 then begin
        Arg3 := FidoFlag24 - 2;
        if Arg3<=0 then begin
          DrawFidoMailDial(FidoFlag24);
        end else begin
          if FidoFlag27<>0 then begin
            PText24At33(DialTotal)^.v := UserBuf12Buffer[Arg3];
            POctetAt77(DialTotal)^.v := Slot93[Arg3].v;
          end;
          FidoArea5Value := 0;
          FidoMailAllocBufferDevice(FidoArea5, DialArea29Buffer[Slot93[Arg3].v]+UserBuf12Buffer[Arg3],
  UserBuf13Buffer[Arg3], 0, 1, 1);
        end;
      end;
    end;
  end;
  { Alt-F7 settings and help. }
  procedure FidoMailAllocBufferSystem;
  var
    Val11: byte;
    Val12: byte absolute Val11;
    Buf209: array[1..31] of byte;
    Val24: byte absolute Buf209;
    Buf201: array[1..4] of byte;
    Val20: byte absolute Buf201;
  begin
    Val2 := 0;
    if ImpoFlag8<>0 then begin
      EmsiLinkWriteLine('CallerID: '+ImpoFlag8Text);
    end;
    WaitTicks(50);
    UpperTermEngDial(DialBuf2View, 0);
    StartClock(6);
    LastKey := 0;
    repeat
      if KeyReady<>0 then begin
        LastKey := ReadKeyCode;
      end;
    until (GetApCom3(EngTotal)<>0) or (ElapsedSecs(6)>60) or (LastKey=27);
    if (ElapsedSecs(6)<=60) and (LastKey<>27) then begin
      Val24 := 0;
      Val12 := 0;
      getmem(EmsiTotalPtr, 521);                                        { Allocate the work area. }
      fillchar(EmsiTotalPtr^, 521, 0);
      if (UpperHostModeFax(0)=0) and (GetApCom3(EngTotal)<>0) and (EmsiLinkGet(FidoFlag3, FidoFlag4, Val12, FidoFlag,
  Arg3, Val24, 0,
Val20)<>0) then begin
        XferFlag := 0;
        TimeFidoMail;
        FidoMailUpdate;
        ZmodFlag4 := 0;
        TermEngClearBuffer;
        ReportDialogsCarrier2(1);
        if (FidoFlag10<>0) and (FidoFlag17<>0) and (RunExternalProgram('', FidoFlag17Text, 0, 0, 1)=0) then begin
          ShowErrorMessage('Error running incoming mail program', 1);
        end;
      end;
      freemem(EmsiTotalPtr, 521);
    end;
  end;
begin
  if ReportTermUtilPassword(3)<>0 then begin
    if FidoFlag27=0 then begin
      PhoneIOReadBlockPhonebook;
    end;
    if (FidoFlag12<>0) and (FidoFlag27=0) then begin
      ShowErrorMessage('The cost-manager requires a phonebook that can be loaded', 1);
    end else begin
      if maxavail<30250 then begin
        ShowErrorMessage('Need more memory for point system', 1);
      end else begin
        getmem(NodeTotalPtr, 5250);                                     { Allocate the work area. }
        Val6 := EngFlag31;
        Val8 := EngFlag30;
        Val10 := EngFlag29;
        OpenWindow(1, 1, ScreenCols, ScreenRows - 1, ConfFlag30, UserFlag9, 3, 0, HostFlag27, ' Point system ');
        UserFlag50 := ConfFlag30;
        WriteAt(0, 16, chr(SmarFlag3)+RepeatChar(TranFlag, ScreenCols - 2)+chr(SmarFlag4));
        ProcessWindows(16, 1, 16, 15, DialFlag4);
        WriteAt(16, 0, chr(UserFlag3));
        WriteAt(16, 16, '¡');
        ProcessWindows(22, 1, 22, 15, DialFlag4);
        WriteAt(22, 0, chr(UserFlag3));
        WriteAt(22, 16, '¡');
        DrawFidoMail;
        WriteAt(1, ScreenRows - 2, PadRight(chr(HelpFlag3)+' V Log Passw F1-F12  Alt-F', ScreenCols - 2));
        WriteAt(ScreenCols - 50, ScreenRows - 2, ' Space abort/redial  (A)dd time, Timeout in     '+chr(HelpFlag2));
        ColourRect(2, ScreenRows - 2, ScreenCols - 3, ScreenRows - 2, TranFlag6);
        PutCellAttr(3, ScreenRows - 2, TranFlag7);
        PutCellAttr(13, ScreenRows - 2, TranFlag7);
        ColourRect(15, ScreenRows - 2, 21, ScreenRows - 2, TranFlag7);
        ColourRect(23, ScreenRows - 2, 27, ScreenRows - 2, TranFlag7);
        ColourRect(ScreenCols - 49, ScreenRows - 2, ScreenCols - 45, ScreenRows - 2, TranFlag7);
        PutCellAttr(ScreenCols - 28, ScreenRows - 2, TranFlag7);
        UserFlag50 := UserFlag9;
        WriteAt(24, 1, 'Node                     Files        Size     Flags');
        WriteAt(2, 1, 'Call Boss');
        WriteAt(2, 2, 'Call system');
        WriteAt(2, 3, 'Send files');
        WriteAt(2, 4, 'File requests');
        WriteAt(2, 5, 'Kill mail');
        WriteAt(2, 6, 'Auto request');
        WriteAt(2, 7, 'Pick up mail');
        WriteAt(2, 8, 'Send AKA''s');
        WriteAt(2, 9, 'Zoom mail');
        WriteAt(2, 10, 'Main address');
        WriteAt(2, 11, 'Send message');
        WriteAt(2, 12, 'Change mail');
        WriteAt(2, 13, 'Mail editor');
        WriteAt(2, 14, 'Import');
        WriteAt(2, 15, 'Export');
        PutCellAttr(2, 1, FileFlag14);
        PutCellAttr(12, 2, FileFlag14);
        PutCellAttr(2, 3, FileFlag14);
        PutCellAttr(7, 4, FileFlag14);
        PutCellAttr(2, 5, FileFlag14);
        PutCellAttr(4, 6, FileFlag14);
        PutCellAttr(2, 7, FileFlag14);
        PutCellAttr(7, 8, FileFlag14);
        PutCellAttr(2, 9, FileFlag14);
        PutCellAttr(11, 10, FileFlag14);
        PutCellAttr(4, 11, FileFlag14);
        PutCellAttr(3, 12, FileFlag14);
        PutCellAttr(5, 13, FileFlag14);
        PutCellAttr(2, 14, FileFlag14);
        PutCellAttr(3, 15, FileFlag14);
        UserFlag50 := SetuFlag10;
        WriteAt(18, 7, YesNo(FidoFlag21));
        WriteAt(18, 8, YesNo(FidoFlag22));
        SetWindow(3, 18, ScreenCols - 2, ScreenRows - 2);
        ClearWindow;
        RunNodeList2(1);
        if Arg<>0 then begin
          WaitTicks(100);
          FlushInBuffer(EngTotal);
          TermEngClearBuffer;
          FidoArea5Value := 0;
          if (TOctetView5(Arg2).v)=0 then begin
            if Arg3=0 then begin
              if UserFlag38<>0 then begin
                DrawFidoMailDial(2);
              end else begin
                DrawFidoMailDial(1);
              end;
            end else begin
              FidoMailAllocBufferDevice(FidoArea5, DialArea29Buffer[Slot93[Arg3].v]+UserBuf12Buffer[Arg3],
  UserBuf13Buffer[Arg3], 0, 1, 1);
            end;
          end else begin
            if RunNodeList3(FidoArea5, HostFlag41View, InfoArea199, InfoArea200, FidoArea3, 0, Arg2,
  Slot43[FidoFlag15].v)<>0 then
begin
              FidoMailAllocBufferDevice(FidoArea5, HostFlag41View, InfoArea199, 0, 0, 0);
            end;
          end;
        end else begin
          repeat
            EngFlag31 := 1;
            EngFlag30 := 0;
            EngFlag29 := 0;
            ConfFlag16 := 67;
            ConfFlag17 := 77;
            ConfFlag18 := 83;
            ConfFlag19 := 82;
            ConfFlag20 := 75;
            ConfFlag21 := 84;
            ConfFlag22 := 80;
            UIFlag20 := 65;
            ConfFlag23 := 90;
            SetuFlag8 := 69;
            UIFlag21 := 78;
            UIFlag22 := 72;
            ConfFlag24 := 76;
            ConfFlag25 := 73;
            ConfFlag26 := 88;
            SetHelpTopic('POINTSYS.HLP', '^hAlt-F7^n');                 { Select help for this screen. }
            HelpBufPtr := @ShowContextHelp;
            HelpAddr := @TimeTermEng;
            RunTermEng6(DialFlag17, DialFlag18);
            ConfFlag3 := 1;
            ConfNumCount := 19726675;
            SetuTotal := 19136598;
            ConfTotal3 := 25559429;
            ConfTotal4 := 5701921;
            for CallNum := 0 to 9 do begin
              ConfBuf5Buffer[CallNum + 10] := CallNum + 315;
            end;
            for CallNum := 0 to 9 do begin
              ConfBuf5Buffer[CallNum + 20] := CallNum + 350;
            end;
            FidoTotal := 25821577;
            LastKey := PickItem(1, 15, FidoFlag23, ConfFlag31, 1, 15, 0);
            HelpAddr := @GetWinPick11;
            UserFlag50 := SetuFlag10;
            if LastKey=65535 then begin
              FidoMailAllocBufferSystem;
            end else begin
              if LastKey<>27 then begin
                if LastKey=301 then begin
                  ConfirmTermEng;
                end else begin
                  if LastKey<>13 then begin
                    case GetWinPick10(LastKey) of
                      87: begin
                        if TermUtilFindFile(UserArea12)<>0 then begin
                          ImpoFlag8Text := UtilFlag13View+UserArea12;
                        end else begin
                          ImpoFlag8Text := ProgFlagView+UserArea12;
                        end;
                        ReportDialogsEditor(ImpoFlag8Text);
                      end;
                      289: begin
                        FileMgrClearBuffer(1);
                      end;
                      339: begin
                        NodeListUpdate;
                      end;
                      86: begin
                        ReportDialogsList(DialArea31, 1);
                        LastKey := 0;
                      end;
                      292: begin
                        ShellInDirectory(SetuArea3);
                      end;
                      350..359, 393..394, 315..324, 389..390: begin
                        if LastKey<=324 then begin
                          inc(LastKey, 35);
                        end else begin
                          if LastKey>=393 then begin
                            dec(LastKey, 33);
                          end else begin
                            if LastKey>=389 then begin
                              dec(LastKey, 29);
                            end;
                          end;
                        end;
                        if (Slot114[LastKey - 349].v)<>0 then begin
                          if UpperString(SetuBuf2Buffer[LastKey - 349])='@HELP' then begin
                            ShowContextHelp;
                          end else begin
                            FileFlag34 := 0;
                            FidoArea5Value := 0;
                            NodeFlag10 := 0;
                            NodeArea3Value := 0;
                            FidoFlag29 := 0;
                            if RunExternalProgram('', SetuBuf2Buffer[LastKey - 349], 0, 0, 1)<>0 then begin
                            end;
                          end;
                        end;
                      end;
                    end;
                    RunNodeList2(1);
                    LastKey := 0;
                  end else begin
                    case FidoFlag23 of
                      1: begin
                        if StarFlag5=1 then begin
                          ShowDialogsConfiguration;
                        end else begin
                          ShowFidoMailDial;
                        end;
                      end;
                      2: begin
                        if StarFlag5=1 then begin
                          ShowDialogsConfiguration;
                        end else begin
                          RunFidoMail2;
                        end;
                      end;
                      3: begin
                        FidoMailFindFileFiles;
                      end;
                      4: begin
                        FidoMailFindFileAddress;
                      end;
                      5: begin
                        NodeListUpdate;
                        RunNodeList2(1);
                      end;
                      6: begin
                        RunFidoMail3;
                        RunNodeList2(1);
                      end;
                      7: begin
                        ToggleYesNo(18, 7, FidoFlag21);
                      end;
                      8: begin
                        ToggleYesNo(18, 8, FidoFlag22);
                      end;
                      9: begin
                        NodeListUpdate2;
                      end;
                      10: begin
                        ShowConfigUser(FidoFlag15);
                        DrawFidoMail;
                        RunNodeList2(1);
                      end;
                      11: begin
                        FidoMailReadBlockMessage;
                      end;
                      12: begin
                        NodeListUpdate4;
                      end;
                      13: begin
                        if StarFlag5=1 then begin
                          ShowDialogsConfiguration;
                        end else begin
                          ImpoFlag8 := 0;
                          if XferFlag8<>0 then begin
                            ImpoFlag8Text := '/BLIND';
                          end;
                          RunExternalProgram('', UserArea13+ImpoFlag8Text, 0, 0, 1);
                          ScanWinPick2;
                          RunNodeList2(1);
                        end;
                      end;
                      14: begin
                        if StarFlag5=1 then begin
                          ShowDialogsConfiguration;
                        end else begin
                          RunExternalProgram('', UserArea14, 0, 0, 1);
                          ScanWinPick2;
                          RunNodeList2(1);
                        end;
                      end;
                      15: begin
                        if StarFlag5=1 then begin
                          ShowDialogsConfiguration;
                        end else begin
                          RunExternalProgram('', UserArea15, 0, 0, 1);
                          ScanWinPick2;
                          RunNodeList2(1);
                        end;
                      end;
                    end;
                    LastKey := 0;
                  end;
                end;
              end;
            end;
          until (LastKey=27) or (LastKey=65535) or (LastKey=301);
        end;
        EmsiFlag4 := 0;
        CloseWindow;
        TermEngClearBuffer;
        FlushInBuffer(EngTotal);
        freemem(NodeTotalPtr, 5250);                                    { Return the work area to the heap. }
        EngFlag31 := Val6;
        EngFlag30 := Val8;
        EngFlag29 := Val10;
      end;
    end;
  end;
end;
end.
