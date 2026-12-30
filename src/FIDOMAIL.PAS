{ FTS file requests / mailer sessions. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FidoMail;
interface
uses TTypes;
procedure RunFidoMail6(Arg: byte; Arg2: string; Arg3: integer);
implementation
uses Dos, Overlay, TermCnst, TermVars, TermMain, Config, TermHelp, Dialogs, RegInfo, PhoneIO, TermUtil, FileTags,
  HostMode, EmsiLink, FileTime, NodeList, Dialer, TermEng, FileMgr, XferWin, FileUtil, ApAscii, ApZmodem, ApAbsPcl, ApCom,
  WinPick, KeyInput, TaskEnv, Windows, MenuFmt, StrUtil, HexTools, Country, StrCase, OpCrt;
type
  TBlock1=record case byte of 0: (p: array[0..0] of byte; v: array[1..2] of record v: byte; f: array[1..25] of byte end)
end; PField=^TBlock1;
  TBlock9=record case byte of 0: (p: array[0..8] of byte; v: array[1..2] of record v: byte; f: array[1..20] of byte end)
end; PField2=^TBlock9;
  TDataFields=record case byte of 0: (p: array[0..9] of byte; v: array[1..2] of record v: byte; f: array[1..20] of byte
  end)
end; PField3=^TDataFields;
var
  ZmodemRequestBuffer: array[0..1] of TStr15 absolute ZmodemRequest;
  ZmodemInitText: string absolute ZmodemInit;
  ConfFlagCount: longint absolute ConfFlag;
  AllCharsView: ZSet absolute AllChars;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  MonthAbbrevBuffer: array[0..1] of TStr3 absolute MonthAbbrev;
  FileBufBuffer: array[0..1] of TStr15 absolute FileBuf;
  Slot122: array[0..1] of record v: byte; f: array[1..15] of byte end absolute FidoFlag6;
  EmsiTotalPtr: pointer absolute EmsiTotal;
  IemsTotalPtr: pointer absolute IemsTotal;
  FidoTotalPtr: pointer absolute FidoTotal;
  FidoFlag8View: TStr8 absolute FidoFlag8;
  XferAddrValue: byte absolute XferAddr;
  XferAddrCount: longint absolute XferAddr;
  HelpBufPtr: pointer absolute HelpBuf;
  ConfFlag4Buffer: array[0..1] of byte absolute ConfFlag4;
  ConfBuf5Buffer: array[0..1] of word absolute ConfBuf5;
  ConfNumCount: longint absolute ConfNum;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  EngTotalPtr: pointer absolute EngTotal;
  KeysFlag11Text: string absolute KeysFlag11;
  Slot104: array[0..1] of record v: byte; f: array[1..65] of byte end absolute SetuBuf6;
  SetuBuf6Buffer: array[0..1] of TStr65 absolute SetuBuf6;
  DialArea29Buffer: array[0..1] of TStr30 absolute DialArea29;
  Slot103: array[0..1] of record v: byte; f: array[1..20] of byte end absolute ModeBuf2;
  ModeBuf2Buffer: array[0..1] of TStr20 absolute ModeBuf2;
  DialBuf3View: TStr20 absolute DialBuf3;
  UtilFlag6View: TStr46 absolute UtilFlag6;
  Slot26: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf5;
  UserBuf5Buffer: array[0..1] of TStr189 absolute UserBuf5;
  InfoBuf11View: TStr40 absolute InfoBuf11;
  InfoFlag78View: TStr40 absolute InfoFlag78;
  Slot44: array[0..1] of record v: word; f: array[1..188] of byte end absolute ImpoBuf;
  Slot21: array[0..1] of record v: TByteArray8; f: array[1..182] of byte end absolute ImpoBuf;
  Slot45: array[0..1] of record v: word; f: array[1..188] of byte end absolute ImpoFlag5;
  Slot46: array[0..1] of record v: word; f: array[1..188] of byte end absolute KeysFlag18;
  Slot47: array[0..1] of record v: word; f: array[1..188] of byte end absolute FidoBuf3;
  FidoBuf3View: TStr30 absolute FidoBuf3;
  UserBuf12Buffer2: array[0..1] of TStr55 absolute UserBuf12;
  Slot121: array[0..1] of record v: byte; f: array[1..55] of byte end absolute UserBuf13;
  UserBuf13Buffer: array[0..1] of TStr55 absolute UserBuf13;
  Slot92: array[0..1] of record v: byte; f: array[1..55] of byte end absolute UserFlag30;
  Slot93: array[0..1] of record v: byte; f: array[1..55] of byte end absolute UserFlag31;
  UserBuf14Buffer: array[0..1] of TStr55 absolute UserBuf14;
  Slot96: array[0..1] of record v: byte; f: array[1..55] of byte end absolute UserFlag33;
  InfoArea182Value: byte absolute InfoArea182;
  FidoFlag15Text: string absolute FidoFlag15;
  Slot39: array[0..1] of record v: byte; f: array[1..27] of byte end absolute FidoFlag16;
  FidoFlag16Buffer: array[0..1] of TByteArray28 absolute FidoFlag16;
  Slot40: array[0..1] of record v: byte; f: array[1..27] of byte end absolute FidoFlag17;
  FidoFlag17Buffer: array[0..1] of TByteArray28 absolute FidoFlag17;
  Slot123: array[0..1] of record v: byte; f: array[1..27] of byte end absolute FidoFlag18;
  Slot124: array[0..1] of record v: TStr25; f: array[1..2] of byte end absolute FidoFlag18;
  FidoFlag18Buffer: array[0..1] of TStr27 absolute FidoFlag18;
  Slot125: array[0..1] of record v: byte; f: array[1..27] of byte end absolute FidoBuf4;
  FidoStreamView: file absolute FidoStream;
  FidoArea2File: text absolute FidoArea2;
  FileNum19Value: byte absolute FileNum19;
  ImpoFlag7Text: string absolute ImpoFlag7;
  UIFlag45Text: string absolute UIFlag45;
  InfoArea191Value: byte absolute InfoArea191;
  InfoFlag90View: TStr79 absolute InfoFlag90;
  InfoArea192Value: byte absolute InfoArea192;
  FidoArea3Value: byte absolute FidoArea3;
  FidoArea4View: TStr67 absolute FidoArea4;
  FileFlag36View2: TStr8 absolute FileFlag36;
  FidoArea5Value: byte absolute FidoArea5;
  FidoArea5View: TStr4 absolute FidoArea5;
  NodeFlag11View: TStr79 absolute NodeFlag11;
  NodeArea2Buffer: array[0..1] of byte absolute NodeArea2;
  NodeArea2Value: byte absolute NodeArea2;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  FidoFlag27Text: string absolute FidoFlag27;
  ProgFlagView: TStr80 absolute ProgFlag;
  FidoFlag28Word: word absolute FidoFlag28;
  FidoFlag28View: TByteArray8 absolute FidoFlag28;
  ConfTotal5Word: word absolute ConfTotal5;
  UIAddr3View: TCallBack3 absolute UIAddr3;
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
  { Run fido mail. }
  procedure RunFidoMail;
  var
    Val11: byte;
    Val12: byte absolute Val11;
    { Start the directory search. }
    function FidoMailFindFile(TCharArray1: TStr79): byte;
    var
      Buf190: array[1..18] of byte;
      Total8: longint absolute Buf190;
      Buf191: array[1..26] of byte;
      Temp: TByteArray43 absolute Buf191;
    begin
      FidoMailFindFile := 0;
      findfirst(TCharArray1, 32, SearchRec(Temp));
      if (DosStatus<>0) or (Total8=0) then begin
      end else begin
        SetNextFileFunc(XferAddr, @ApAbsPclFindFile);
        SetFileMask(XferAddr, TCharArray1);
        ApZmodemCheckStatus4(XferAddr);
        if PortResult=0 then begin
          FidoMailFindFile := 1;
        end;
      end;
    end;
  begin
    StartClock(8);
    ImpoFlag7Text := '      ';
    LastKey := 0;
    while (FidoFlag2>=ElapsedSecs(8)) and (GetApCom3(EngTotal)<>0) and (ZmodemInitText<>ImpoFlag7Text) and (LastKey<>27) do
begin
      if TermEngCopyData(ImpoFlag6)<>0 then begin
        ImpoFlag7Text := copy(ImpoFlag7Text, 2, 5)+chr(ImpoFlag6);
      end;
      if KeyReady<>0 then begin
        LastKey := ReadKeyCode;
      end;
    end;
    if ZmodemInitText=ImpoFlag7Text then begin
      FidoFlag23 := 0;
      for FileNum19 := 1 to NodeFlag7 do begin
        if Val4<>0 then begin
          FidoFlag28Word := FidoNum2;
          if (POctetAt20(FidoTotal)^.v[FileNum19].v)<>0 then begin
            FidoFlag23 := 1;
          end;
        end;
        if FidoFlag23=0 then begin
          FidoFlag28View := PFieldAt0(FidoTotal)^[FileNum19].v;
          SetuNum5 := 1;
          while (SetuNum5<=20) and ((PField(EmsiTotal)^.v[SetuNum5].v)<>0) and (FidoFlag23=0) do begin
            if (GetTermUtil10(PText25At1(EmsiTotal)^.v[SetuNum5], FidoFlag28View))<>0 then begin
              FidoFlag23 := 1;
              FileNum19 := NodeFlag7;
            end;
            inc(SetuNum5);
          end;
        end;
      end;
      Val12 := 0;
      if StarFlag16=7 then begin
        Val12 := MissingUserInfo;
      end;
      if (FidoFlag23<>0) or (Val12<>0) then begin
        XferFlag7 := 0;
        if (FidoFlag=10) and (EngFlag40=1) then begin
          ChangeBufferSizes(EngTotalPtr, 0, 16484);
        end;
        RunXferWin4(EngTotal, 0, FidoFlag, 1, '');
        ZmodFlag5 := SetuFlag51;
        XferFlag2 := 0;
        RunXferWin(XferAddr, 1, 0);
        XferFlag2 := 1;
        randomize;
        if (Val12<>0) and (random(3)=1) then begin
          UIFlag45Text := GetStrUtil14(#25#0'-¬', 81361, -1161944678)+ZeroPad(RunStrUtil(10000), 4)+GetStrUtil14(
  'D='#10'Ô',
3620, -1161943387);
          assign(FidoStream, UIFlag45Text);
          rewrite(FidoStream);
          writeln(FidoStream, GetStrUtil14(
'6∂Ö∂πd¨'#24'N[$'#0#28'A“"hØO'#28'©PsO'#23#18'Bï'#9' q,¶”¯éŸº'#3#1'ÈÙ'#25'`›úi¢˝m!J«rE˛'#5'÷$ú'#5'ÖL', 77966,
-1161915883));
          writeln(FidoStream, GetStrUtil14(
'óhy≈Ñ£˝m'#20'∑ÏÀ…'#9'ú±Ê'#12'èE92);Q¯B'#13'ı¢ØÜü GÉZ^•I'#22'Ï‹®kåö†Å?’∞vÕqƒ◊}êbu]', 26808, -1161912756)+#13#10);
          writeln(FidoStream, FormatTermUtil5(0));
          writeln(FidoStream, GetStrUtil13(FidoBuf3View, 666));
          for FileNum19 := 1 to 10 do begin
            if Slot26[FileNum19].v<>0 then begin
              writeln(FidoStream, PadRight(UserBuf5Buffer[FileNum19], 31)+FormatTermUtil3(Slot21[FileNum19].v));
            end;
          end;
          writeln(FidoStream, InfoFlag78View);
          writeln(FidoStream, InfoBuf11View);
          writeln(FidoStream, LongStr(InfoNum7)+', '+GetCountry5(InfoNum7));
          close(FidoStream);
          FidoMailFindFile(UIFlag45Text);
          rewrite(FidoStream);
          writeln(FidoStream, GetStrUtil14('jj™∂m', 3371, -1161943664));
          close(FidoStream);
          erase(FidoStreamView);
          FidoNum3 := ioresult;
        end;
        for PhonNum3 := 1 to NodeFlag7 do begin
          FidoFlag23 := 0;
          if Val4<>0 then begin
            if (POctetAt20(FidoTotal)^.v[PhonNum3].v)<>0 then begin
              FidoFlag23 := 1;
            end;
            FidoFlag28Word := FidoNum2;
          end;
          if FidoFlag23=0 then begin
            FidoFlag28View := PFieldAt0(FidoTotal)^[PhonNum3].v;
            SetuNum5 := 1;
            while (SetuNum5<=20) and ((PField(EmsiTotal)^.v[SetuNum5].v)<>0) and (FidoFlag23=0) do begin
              if (GetTermUtil10(PText25At1(EmsiTotal)^.v[SetuNum5], FidoFlag28View))<>0 then begin
                FidoFlag23 := 1;
              end;
              inc(SetuNum5);
            end;
          end;
          if FidoFlag23<>0 then begin
            case POctetAt19(FidoTotal)^.v[PhonNum3].v of
              0: begin
                PortResult := 5000;
                DrawXferWinFile2(15, 13, 45);
                findfirst(NodeListExpandPath2(PFieldAt0(FidoTotal)^[PhonNum3].v)+PText20At8(FidoTotal)^.v[PhonNum3], 32,
  SearchRec(
ConfBuf9View));
                ImpoFlag7Text := EncodeFileTime(DialTotal4)+'.PKT';
                assign(ImpoArea5, NodeListExpandPath2(PFieldAt0(FidoTotal)^[PhonNum3].v)+PText20At8(
  FidoTotal)^.v[PhonNum3]);
                rename(ImpoArea5, NodeListExpandPath(PWordAt0(FidoTotal)^[PhonNum3].v)+ImpoFlag7Text);
                FidoNum3 := ioresult;
                if FidoNum3=0 then begin
                  if (FidoMailFindFile(NodeListExpandPath(PWordAt0(FidoTotal)^[PhonNum3].v)+ImpoFlag7Text))<>0 then begin
                    assign(ImpoArea5, NodeListExpandPath(PWordAt0(FidoTotal)^[PhonNum3].v)+ImpoFlag7Text);
                    erase(ImpoArea5);
                    FidoNum3 := ioresult;
                  end else begin
                    rename(ImpoArea5, NodeListExpandPath2(PFieldAt0(FidoTotal)^[PhonNum3].v)+PText20At8(
  FidoTotal)^.v[PhonNum3]);
                    FidoNum3 := ioresult;
                  end;
                end;
              end;
              2: begin
                if FidoFlag4=0 then begin
                  PortResult := 5002;
                  DrawXferWinFile2(15, 13, 45);
                  if Val4<>0 then begin
                    TermUtilClearBuffer2(PText255At1(EmsiTotal)^.v, FidoFlag28);
                    ImpoFlag7Text := HexWord(FidoNum4)+HexWord(FidoNum5)+'.REQ';
                    assign(ImpoArea5, NodeListExpandPath(FidoNum2)+'MANUMAIL.REQ');
                    rename(ImpoArea5, NodeListExpandPath(FidoNum2)+ImpoFlag7Text);
                    FidoNum3 := ioresult;
                    if (FidoMailFindFile(NodeListExpandPath(FidoNum2)+ImpoFlag7Text))<>0 then begin
                      assign(ImpoArea5, NodeListExpandPath(FidoNum2)+ImpoFlag7Text);
                      erase(ImpoArea5);
                      FidoNum3 := ioresult;
                    end else begin
                      rename(ImpoArea5, NodeListExpandPath(FidoNum2)+'MANUMAIL.REQ');
                    end;
                    FidoNum3 := ioresult;
                  end else begin
                    if (FidoMailFindFile(NodeListExpandPath2(PFieldAt0(FidoTotal)^[PhonNum3].v)+PText20At8(
  FidoTotal)^.v[PhonNum3]))<>0
then begin
                      assign(ImpoArea5, NodeListExpandPath2(PFieldAt0(FidoTotal)^[PhonNum3].v)+PText20At8(
  FidoTotal)^.v[PhonNum3]);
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
                  assign(FidoStream, NodeListExpandPath2(PFieldAt0(FidoTotal)^[PhonNum3].v)+PText20At8(
  FidoTotal)^.v[PhonNum3]);
                  UIFlag45Text := NodeListExpandPath2(PFieldAt0(FidoTotal)^[PhonNum3].v)+'TMP';
                  assign(FidoArea2File, UIFlag45Text);
                  reset(FidoStream);
                  FidoNum3 := ioresult;
                  rewrite(FidoArea2File);
                  if (ioresult=0) and (FidoNum3=0) then begin
                    FidoFlag23 := 0;
                    {$I+}while ((byte(eof(FidoStream)))=0) and (FidoFlag23=0) do begin{$I-}
                      {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
                      if (ImpoFlag7<>0) and (not (FidoFlag24 in [37, 59])) then begin
                        SetuNum5 := 0;
                        if FidoFlag24=35 then begin
                          SetuNum5 := 1;
                        end else begin
                          if FidoFlag24=94 then begin
                            SetuNum5 := 2;
                          end;
                        end;
                        if SetuNum5>0 then begin
                          delete(ImpoFlag7Text, 1, 1);
                        end;
                        fsplit(ImpoFlag7Text, FidoArea4View, FileFlag36View2, FidoArea5View);
                        findfirst(ImpoFlag7Text, 32, SearchRec(ConfBuf9View));
                        if DosStatus<>0 then begin
                          PortResult := 5004;
                          DrawXferWinFile2(15, 13, 45);
                        end;
                        while DosStatus=0 do begin
                          if HostTotal=0 then begin
                            PortResult := 5005;
                            DrawXferWinFile2(15, 13, 45);
                          end else begin
                            if FidoFlag27<>0 then begin
                              if FidoMailFindFile(FidoArea4+FidoFlag27Text)<>0 then begin
                                if SetuNum5=1 then begin
                                  PortResult := 5006;
                                  DrawXferWinFile2(15, 13, 45);
                                  assign(ImpoArea5, ImpoFlag7Text);
                                  rewrite(ImpoArea5, 1);
                                  close(ImpoArea5);
                                  FidoNum3 := ioresult;
                                end else begin
                                  if SetuNum5=2 then begin
                                    PortResult := 5007;
                                    DrawXferWinFile2(15, 13, 45);
                                    assign(ImpoArea5, ImpoFlag7Text);
                                    erase(ImpoArea5);
                                    FidoNum3 := ioresult;
                                  end;
                                end;
                              end else begin
                                {$I+}writeln(FidoArea2File, FidoArea4+FidoFlag27Text); {$I-}
                              end;
                            end;
                          end;
                          findnext(SearchRec(ConfBuf9View));
                        end;
                      end;
                    end;
                    close(FidoStream);
                    close(FidoArea2File);
                    erase(FidoStreamView);
                    rename(FidoArea2, NodeListExpandPath2(PFieldAt0(FidoTotal)^[PhonNum3].v)+PText20At8(
  FidoTotal)^.v[PhonNum3]);
                    FidoNum3 := ioresult;
                    findfirst(NodeListExpandPath2(PFieldAt0(FidoTotal)^[PhonNum3].v)+PText20At8(FidoTotal)^.v[PhonNum3],
  32,
SearchRec(ConfBuf9View));
                    if (DosStatus=0) and (HostTotal=0) then begin
                      erase(FidoArea2);
                      FidoNum3 := ioresult;
                    end;
                  end;
                end;
              end;
            end;
          end;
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
    Buf192: array[1..22] of byte;
    Temp2: TStr21 absolute Buf192;
    Val13: byte;
    Val14: byte absolute Val13;
    Buf193: array[1..3] of byte;
    Num6: word absolute Buf193;
    Buf194: array[1..6] of byte;
    Val15: byte absolute Buf194;
  begin
    Val15 := 0;
    StartClock(6);
    StartClock(8);
    Temp2 := '     ';
    while (ElapsedSecs(8)<45) and (ElapsedSecs(6)<5) and (GetApCom3(EngTotal)<>0) and (Temp2<>'**'#24'B0') and (
Temp2<>'   '#13#10) and (Num6<>27) do begin
      if TermEngCopyData(Val14)<>0 then begin
        StartClock(6);
        Temp2 := copy(Temp2, 2, 4)+chr(Val14);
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
  { Allocate the work area. }
  function FidoMailAllocBufferDevice(Val16: TStr80; Temp3: TStr80; Temp4: TStr30; Val17: byte; Val18: byte; Val19: byte):
  byte;
  var
    Buf195: array[1..2] of byte;
    Num7: word absolute Buf195;
    Val20: byte;
    Val21: byte absolute Val20;
    Val22: byte;
    Val23: byte absolute Val22;
    Val24: byte;
    Val25: byte absolute Val24;
    Val26: byte;
    Val27: byte absolute Val26;
    Buf196: array[1..4] of byte;
    Val28: byte absolute Buf196;
    Total9: longint absolute Buf196;
  begin
    FidoFlag5 := 0;
    Total9 := 0;
    Val4 := Val17;
    FidoMailAllocBufferDevice := 0;
    if GetTermUtil6(Slot21[FidoFlag13].v)<>0 then begin
      TimeTermUtil4('You must define address Zone:Net/Node.Point', 50, 1);
    end else begin
      Val23 := EngFlag34;
      EngFlag34 := 0;
      getmem(IemsTotalPtr, 2048);                                       { Allocate the work area. }
      if GetApCom3(EngTotal)=0 then begin
        Val25 := 0;
        Val27 := XferFlag22;
        if (UserFlag36<>0) and (Val19=0) then begin
          ShowConfigDevice(ScreenCols - 31, Val27);
        end;
        repeat
          inc(Val25);
          LastKey := 0;
          if (Val25>1) and (DialNum10<>0) then begin
            FlushInBuffer(EngTotal);
            UpperTermEngDial(DialArea30, 0);
            TermEngClearBuffer;
            WriteColourAt(ScreenCols - 30, ScreenRows - 2, InfoFlag16, '             Pausing in     ');
            StartClock(8);
            while (DialNum10>ElapsedSecs(8)) and (KeyReady=0) do begin
              WriteColourAt(ScreenCols - 6, ScreenRows - 2, InfoFlag17, NumberField(DialNum10 - ElapsedSecs(8), 3));
              RunTermEng6(DialFlag17, DialFlag18);
            end;
            WriteColourAt(ScreenCols - 30, ScreenRows - 2, InfoFlag16, ' (A)dd time, Timeout in     ');
            PutCellAttr(ScreenCols - 28, ScreenRows - 2, InfoFlag17);
            UserFlag51 := FileFlag16;
            if KeyReady<>0 then begin
              LastKey := ReadKeyCode;
            end;
          end;
          if LastKey<>27 then begin
            if Val19<>0 then begin
              if Slot92[Arg3].v<>255 then begin
                if Slot92[Arg3].v=0 then begin
                  Val27 := ImpoFlag;
                end else begin
                  Val27 := Slot92[Arg3].v;
                end;
                if XferFlag22<>Val27 then begin
                  ShowTermUtil('Changing device');
                  RunTermEng7;
                  SetTermEng9(Val27);
                  ReportTermEngAddress(1);
                  ReportDialogsCarrier3(0, ModeFlag9);
                  WaitTicks(150);
                  TermEngClearBuffer;
                  CloseWindow;
                end else begin
                  SetTermEng9(Val27);
                  ReportTermEngAddress(1);
                end;
                DialTotal5 := ConfTotal5;
              end;
            end else begin
              if XferFlag22<>Val27 then begin
                ShowTermUtil('Changing device');
                RunTermEng7;
                SetTermEng9(Val27);
                ReportTermEngAddress(1);
                ReportDialogsCarrier3(0, ModeFlag9);
                WaitTicks(150);
                TermEngClearBuffer;
                CloseWindow;
              end else begin
                ReportTermEngAddress(1);
              end;
            end;
            WaitTicks(50);
            if (TOctetView17(Val16).v)<>0 then begin
              EmsiLinkWriteLine('Sending '+Val16);
              UpperTermEngDial(Val16, 0);
              WaitTicks(50);
            end;
            FlushInBuffer(EngTotal);
            EmsiLinkWriteLine('Dialing '+Temp3);
            UpperTermEngDial(Temp3+ModeArea, 0);
            if (pos('42643827', Temp3)<>0) or (pos('43623990', Temp3)<>0) or (StarFlag16<>7) then begin
              EmsiFlag3 := 0;
            end;
            if EmsiFlag3<>0 then begin
              EmsiLinkWriteLine('Portal of Power simulation');
            end;
            if (TOctetView9(Temp4).v)<>0 then begin
              EmsiLinkWriteLine('Password protected session ('+GetTermUtil4(Temp4)+')');
            end;
            StartClock(8);                                              { Mark the start of the interval. }
            while (KeyReady=0) and (ElapsedSecs(8)<2) do begin
              RunTaskEnv2;
            end;
            FlushInBuffer(EngTotal);
            TermEngClearBuffer;
            if (InfoFlag83<>0) and (FidoFlag26<>0) then begin
              Val2 := FidoFlag11;
              FidoFlag11 := 0;
              DialerReadDateFile(DialArea29Buffer[POctetAt77(DialTotal)^.v], PText255At33(DialTotal)^.v);
              FidoFlag11 := Val2;
              EmsiLinkWriteLine(UIFlag45Text);
            end else begin
              {$I+}writeln(output); {$I-}
            end;
            StartClock(1);
            StartClock(8);
            Num7 := DialNum9;
            Val21 := 0;
            while (Num7>ElapsedSecs(8)) and (GetApCom3(EngTotal)=0) and (Val21=0) and (LastKey=0) do begin
              if KeyReady<>0 then begin
                LastKey := ReadKeyCode;
                case LastKey of
                  65, 97: begin
                    if Num7<300 then begin
                      inc(Num7, 15);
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
              WriteColourAt(ScreenCols - 6, ScreenRows - 2, InfoFlag17, NumberField(Num7 - ElapsedSecs(8), 3));
              UserFlag51 := FileFlag16;
              StartClock(7);                                            { Mark the start of the interval. }
              while (UIAddr3View(EngTotal)<>0) and (ElapsedSecs(7)<2) and (KeyReady=0) do begin
                while TermEngCopyData(HostFlag6)<>0 do begin
                  {$I+}write(output, chr(HostFlag6)); {$I-}
                end;
                WaitTicks(1);
              end;
              if ((pos(DialArea29, UpperString(KeysFlag11Text)))<>0) and (GetApCom3(EngTotal)<>0) then begin
                WaitTicks(25);
              end;
              if GetApCom3(EngTotal)=0 then begin
                for FileNum19 := 1 to 4 do begin
                  if (Slot103[FileNum19].v<>0) and ((pos(ModeBuf2Buffer[FileNum19], UpperString(KeysFlag11Text)))<>0) then
begin
                    Val21 := FileNum19Value;
                    ShowErrorMessage(ModeBuf2Buffer[FileNum19], 1);
                    RunTermEng3(ModeBuf2Buffer[FileNum19]);
                  end;
                end;
              end;
              RunTermEng6(DialFlag17, DialFlag18);
            end;
            {$I+}writeln(output); {$I-}
          end;
        until (GetApCom3(EngTotal)<>0) or (LastKey=27) or ((Val25>=FidoFlag14) and (FidoFlag14<>0));
      end else begin
        EmsiLinkWriteLine('Carrier high, handshake at once');
      end;
      if UserFlag29=0 then begin
        StartClock(1);                                                  { Mark the start of the interval. }
      end;
      if GetApCom3(EngTotal)=0 then begin
        PadTermUtilTime(0, 0);
      end else begin
        if (LastKey<>27) and (GetApCom3(EngTotal)<>0) then begin
          TimeDialer(0);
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
          if RunEmsiLink(FidoFlag3, FidoFlag4, Val19, FidoFlag, Arg3, Temp4, 1, Val28)<>0 then begin
            XferFlag := 0;
            ShowTermUtil4;
            RunFidoMail;
            TimeFidoMail;
            CloseTermUtil;
            ZmodFlag5 := 0;
            TermEngClearBuffer;
            FidoMailAllocBufferDevice := 1;
            ReportDialogsCarrier2(1);
            if Val18<>0 then begin
              RunNodeList2(Val18);
            end;
          end else begin
            if LastKey<>27 then begin
              EmsiLinkWriteLine('Timeout, terminating');
            end;
          end;
          freemem(EmsiTotalPtr, 521);                                   { Return the work area to the heap. }
        end;
      end;
      Val2 := FidoFlag12;
      FidoFlag12 := 0;
      if FidoFlag26<>0 then begin
        KeysPosn := 0;
        ReportDialogsCarrier2(1);
        ReportDialogsCarrier(ElapsedSecs(1) + Total9);
        UserFlag51 := SetuFlag33;
        if ImpoFlag7<>0 then begin
          {$I+}writeln(output, #13+MenuFmtReadDate+' '+MenuFmtReadTime2+' '+ImpoFlag7Text); {$I-}
        end;
      end else begin
        KeysPosn := -1;
        ReportDialogsCarrier2(1);
        ReportDialogsCarrier(ElapsedSecs(1) + Total9);
      end;
      FidoFlag12 := Val2;
      freemem(IemsTotalPtr, 2048);
      EngFlag34 := Val23;
      if (FidoFlag5<>0) and (FidoFlag15<>0) and (RunExternalProgram('', FidoFlag15Text, 0, 0, 1)=0) then begin
        ShowErrorMessage('Error running incoming mail program', 1);
      end;
    end;
  end;
  { Run fido mail. }
  procedure RunFidoMail2;
  begin
    if RunNodeList3(FidoArea5, ImpoFlag7Text, InfoArea191, InfoArea192, FidoArea3, 1, '', Slot44[FidoFlag13].v)<>0 then
  begin
      FidoMailAllocBufferDevice(FidoArea5, ImpoFlag7Text, InfoArea191, FidoFlag7, 1, 0);
    end;
  end;
  { Confirm Delete files after sending. }
  procedure FidoMailFindFileFiles;
  var
    Buf197: array[1..62] of byte;
    Val29: byte absolute Buf197;
    Temp5: string absolute Buf197;
    Buf198: array[1..26] of byte;
    Val30: byte absolute Buf198;
    Temp6: string absolute Buf198;
    Buf199: array[1..26] of byte;
    Val31: byte absolute Buf199;
    Temp7: string absolute Buf199;
    Buf200: array[1..256] of byte;
    Temp8: text absolute Buf200;
    Buf201: array[1..512] of byte;
    Val32: byte absolute Buf201;
    Buf202: array[1..32] of byte;
    Temp9: TStr30 absolute Buf202;
    Val33: byte;
    Val34: byte absolute Val33;
    Val35: byte;
    Val36: byte absolute Val35;
    Val37: byte;
    Val38: byte absolute Val37;
    Buf203: array[1..3] of byte;
    Val39: byte absolute Buf203;
    Temp10: TStr1 absolute Buf203;
  begin
    Val31 := 0;
    Val29 := 0;
    FidoFlag23 := RunNodeList3(FidoArea5, Val29, Val30, Val31, FidoArea3, 0, '', Slot44[FidoFlag13].v);
    TermUtilClearBuffer2(Temp7, FidoFlag28);
    if (FidoFlag23=0) and (Val31<>0) then begin
      FidoFlag23 := ConfirmChoice('Address not found, send to '+FormatTermUtil3(FidoFlag28View)+' anyway ?', 0, 0);
    end;
    if FidoFlag23<>0 then begin
      Val34 := FidoFlag10;
      FidoFlag10 := 0;
      FileMgrClearBuffer(0);
      FidoFlag10 := Val34;
      if (ConfFlagCount<>0) and (LastKey=27) then begin
        FreeApAbsPcl5(XferAddrCount, ConfFlag, FileNum2);
      end else begin
        if (ConfFlagCount<>0) and (LastKey<>27) then begin
          TermUtilClearBuffer2(Temp7, FidoFlag28);
          if ConfirmChoice('Delete files after sending', 0, 0)<>0 then begin
            Temp10 := '^';
          end else begin
            Val39 := 0;
          end;
          if FidoFlag7<>0 then begin
            Temp9 := 'MANUMAIL';
            FidoFlag28Word := FidoNum2;
            findfirst(NodeListExpandPath(FidoFlag28Word)+'*.*', 32, SearchRec(ConfBuf9View));
            if DosStatus=3 then begin
              MakeDirectories(NodeListExpandPath(FidoFlag28Word));
            end;
          end else begin
            Temp9 := HexWord(FidoNum4)+HexWord(FidoNum5);
            if FidoNum6<>0 then begin
              Temp9 := Temp9+'.PNT\0000'+HexWord(FidoNum6);
            end;
            findfirst(NodeListExpandPath2(FidoFlag28View)+'*.*', 32, SearchRec(ConfBuf9View));
            if DosStatus=3 then begin
              MakeDirectories(NodeListExpandPath3(FidoFlag28View));
            end;
          end;
          if (TermUtilAssignFile2(NodeListExpandPath(FidoFlag28Word)+Temp9+'.CLO', 1))<>0 then begin
            {$I+}settextbuf(FidoStream, Val32, 512); {$I-}
            FidoFlag23 := UserFlag37;
            if FidoFlag23<>0 then begin
              assign(FidoArea2File, NodeListExpandPath(FidoFlag28Word)+Temp9+'.BBS');
              append(FidoArea2File);
              if ioresult<>0 then begin
                rewrite(FidoArea2File);
                if ioresult<>0 then begin
                  FidoFlag23 := 0;
                end;
              end;
            end;
            InitAscii(XferAddrValue, EngTotal);
            SetFileList(XferAddr, ConfFlagCount);
            SetNextFileFunc(XferAddr, @ApAbsPclSetStatus4);
            POctetAt249(PLongAt0(XferAddrCount)^)^.v := 1;
            PWordAt254(PLongAt0(XferAddrCount)^)^.v := 0;
            Val38 := 0;
            while ApAbsPclSetStatus4(XferAddr, ImpoFlag7Text)<>0 do begin
              {$I+}writeln(FidoStream, Temp10+ImpoFlag7Text); {$I-}
              if FidoFlag23<>0 then begin
                Val36 := 0;
                assign(Temp8, AddBackslash(StrCaseCopyText5(ImpoFlag7Text))+'FILES.BBS');
                {$I+}settextbuf(Temp8, UIFlag40, 4096); {$I-}
                reset(Temp8);
                FidoNum3 := ioresult;
                if FidoNum3=0 then begin
                  Val36 := 2;
                end else begin
                  assign(Temp8, AddBackslash(StrCaseCopyText5(ImpoFlag7Text))+'DESCRIPT.ION');
                  {$I+}settextbuf(Temp8, UIFlag40, 4096); {$I-}
                  reset(Temp8);
                  FidoNum3 := ioresult;
                  if FidoNum3=0 then begin
                    Val36 := 1;
                  end;
                end;
                if Val36<>0 then begin
                  InfoArea191 := StrCaseCopyText3(ImpoFlag7Text);
                  if Val38=0 then begin
                    Val38 := 1;
                    {$I+}writeln(FidoArea2File); {$I-}
                    {$I+}writeln(FidoArea2File, '- Files from '+UserBuf5Buffer[FidoFlag13]+' '+FormatTermUtil3(
Slot21[FidoFlag13].v)); {$I-}
                    {$I+}writeln(FidoArea2File, '- Via '+GetStrUtil14('cx'#9'°p¶∫‰G', 23455, -1161939681)+' '+UtilArea+
  ' '+
MenuFmtReadDate+' '+MenuFmtReadTime2); {$I-}
                    {$I+}writeln(FidoArea2File); {$I-}
                  end;
                  FileFlag33 := 0;
                  {$I+}while ((byte(eof(Temp8)))=0) and (FileFlag33=0) do begin{$I-}
                    {$I+}readln(Temp8, UIFlag45Text); {$I-}
                    if UpperString(WordAt(UIFlag45Text, 1))=InfoArea191 then begin
                      FileFlag33 := 1;
                      if Val36=1 then begin
                        FileNum19 := pos(' ', UIFlag45Text);
                        if FileNum19<>0 then begin
                          {$I+}writeln(FidoArea2File, PadRight(copy(UIFlag45Text, 1, FileNum19), 13)+copy(UIFlag45Text,
  FileNum19 + 1,
255)); {$I-}
                        end;
                      end else begin
                        if Val36=2 then begin
                          {$I+}writeln(FidoArea2File, UIFlag45Text); {$I-}
                          UIFlag45Text := ' ';
                          {$I+}while (UIFlag45<>0) and (FidoFlag25=32) and ((byte(eof(Temp8)))=0) do begin{$I-}
                            {$I+}readln(Temp8, UIFlag45Text); {$I-}
                            if (UIFlag45<>0) and (FidoFlag25=32) then begin
                              {$I+}writeln(FidoArea2File, UIFlag45Text); {$I-}
                            end;
                          end;
                        end;
                      end;
                    end;
                  end;
                  if FileFlag33=0 then begin
                    {$I+}writeln(FidoArea2File, PadRight(InfoArea191, 13)+'No description'); {$I-}
                  end;
                  close(Temp8);
                  FidoNum3 := ioresult;
                end;
              end;
            end;
            close(FidoStream);
            FidoNum3 := ioresult;
            if FidoFlag23<>0 then begin
              close(FidoArea2File);
              FidoNum3 := ioresult;
            end;
            FreeApAscii2(XferAddrValue);
            FreeApAbsPcl5(XferAddrCount, ConfFlag, FileNum2);
            if (FidoFlag23<>0) and (Val36<>0) then begin
              reset(FidoStream);
              assign(FidoArea2File, NodeListExpandPath(FidoFlag28Word)+Temp9+'.TMP');
              rewrite(FidoArea2File);
              while (byte(eof(FidoStream)))=0 do begin
                readln(FidoStream, UIFlag45Text);
                if UIFlag45Text<>'^'+NodeListExpandPath(FidoFlag28Word)+Temp9+'.BBS' then begin
                  writeln(FidoArea2File, UIFlag45Text);
                end;
              end;
              writeln(FidoArea2File, '^'+NodeListExpandPath(FidoFlag28Word)+Temp9+'.BBS');
              close(FidoStream);
              close(FidoArea2File);
              erase(FidoStreamView);
              rename(FidoArea2, NodeListExpandPath(FidoFlag28Word)+Temp9+'.CLO');
              FidoNum3 := ioresult;
            end else begin
              if FidoFlag23<>0 then begin
                erase(FidoArea2);
              end;
            end;
            RunNodeList2(1);
            if (Val29<>0) and (FidoFlag7=0) and (ConfirmChoice('Call system now ?', 0, 1)<>0) then begin
              FidoMailAllocBufferDevice(FidoArea5, Temp5, Temp6, FidoFlag7, 1, 0);
            end;
          end;
        end;
      end;
    end;
  end;
  { Start the directory search. }
  procedure FidoMailFindFileAddress;
  var
    Buf197: array[1..62] of byte;
    Val29: byte absolute Buf197;
    Temp5: string absolute Buf197;
    Buf198: array[1..26] of byte;
    Val30: byte absolute Buf198;
    Temp6: string absolute Buf198;
    Buf199: array[1..26] of byte;
    Val31: byte absolute Buf199;
    Temp7: string absolute Buf199;
  begin
    Val31 := 0;
    Val29 := 0;
    FidoFlag23 := RunNodeList3(FidoArea5, Val29, Val30, Val31, FidoArea3, 0, '', Slot44[FidoFlag13].v);
    TermUtilClearBuffer2(Temp7, FidoFlag28);
    if (FidoFlag23=0) and (Val31<>0) then begin
      FidoFlag23 := ConfirmChoice('Address not found, send to '+FormatTermUtil3(FidoFlag28View)+' anyway ?', 0, 0);
    end;
    if FidoFlag23<>0 then begin
      RunFileTags5(1);
      SetuNum5 := 0;
      for FileNum19 := 1 to FileFlag2 do begin
        if Slot122[FileNum19].v<>0 then begin
          inc(SetuNum5);
        end;
      end;
      if (SetuNum5<>0) and (LastKey<>27) then begin
        if FidoFlag7<>0 then begin
          ImpoFlag7Text := 'MANUMAIL';
          FidoFlag28Word := FidoNum2;
          findfirst(NodeListExpandPath(FidoFlag28Word)+'*.*', 32, SearchRec(ConfBuf9View));
          if DosStatus=3 then begin
            MakeDirectories(NodeListExpandPath(FidoFlag28Word));
          end;
        end else begin
          ImpoFlag7Text := HexWord(FidoNum4)+HexWord(FidoNum5);
          if FidoNum6<>0 then begin
            ImpoFlag7Text := ImpoFlag7Text+'.PNT\0000'+HexWord(FidoNum6);
          end;
          findfirst(NodeListExpandPath2(FidoFlag28View)+'*.*', 32, SearchRec(ConfBuf9View));
          if DosStatus=3 then begin
            MakeDirectories(NodeListExpandPath3(FidoFlag28View));
          end;
        end;
        if (TermUtilAssignFile2(NodeListExpandPath(FidoFlag28Word)+ImpoFlag7Text+'.REQ', 1))<>0 then begin
          for FileNum19 := 1 to FileFlag2 do begin
            if Slot122[FileNum19].v<>0 then begin
              writeln(FidoStream, FileBufBuffer[FileNum19]);
              if ioresult<>0 then begin
                FileNum19 := FileFlag2;
              end;
            end;
          end;
          close(FidoStream);
          FidoNum3 := ioresult;
          RunNodeList2(1);
          if (Val29<>0) and (FidoFlag7=0) and (ConfirmChoice('Call system now ?', 0, 1)<>0) then begin
            FidoMailAllocBufferDevice(FidoArea5, Temp5, Temp6, FidoFlag7, 1, 0);
          end;
        end;
      end;
    end;
  end;
  { Confirm Are you sure you want to kill entry. }
  procedure FidoMailAssignFileEntry;
  var
    Val11: byte;
    Val12: byte absolute Val11;
    Val40: byte;
    Val41: byte absolute Val40;
  begin
    if NodeFlag7>0 then begin
      Val12 := 1;
      ConfFlag3 := 1;
      ConfNum := 339;
      Val12 := ShowNodeList;
      if Val12=0 then begin
        exit;
      end;
      if (POctetAt20(FidoTotal)^.v[Val12].v)<>0 then begin
        ImpoFlag7Text := 'MANUAL';
      end else begin
        ImpoFlag7Text := FormatTermUtil3(PFieldAt0(FidoTotal)^[Val12].v);
      end;
      if ConfirmChoice('Are you sure you want to kill entry '+ImpoFlag7Text, 0, 1)<>0 then begin
        if (POctetAt20(FidoTotal)^.v[Val12].v)<>0 then begin
          assign(ImpoArea5, NodeArea+'MANUMAIL.'+PText20At8(FidoTotal)^.v[Val12]);
          erase(ImpoArea5);
          FidoNum3 := ioresult;
        end else begin
          if (POctetAt19(FidoTotal)^.v[Val12].v)=2 then begin
            assign(ImpoArea5, NodeListExpandPath2(PFieldAt0(FidoTotal)^[Val12].v)+PText20At8(FidoTotal)^.v[Val12]);
            erase(ImpoArea5);
            FidoNum3 := ioresult;
          end else begin
            assign(FidoStream, NodeListExpandPath2(PFieldAt0(FidoTotal)^[Val12].v)+PText20At8(FidoTotal)^.v[Val12]);
            reset(FidoStream);
            if ioresult=0 then begin
              while (byte(eof(FidoStream)))=0 do begin
                readln(FidoStream, ImpoFlag7Text);
                if (ImpoFlag7<>0) and (FidoFlag24 in [35, 94]) then begin
                  Val41 := byte(FidoFlag24=94);
                  delete(ImpoFlag7Text, 1, 1);
                  if (pos('\', ImpoFlag7Text)<>0) or (pos(':', ImpoFlag7Text)<>0) then begin
                    assign(ImpoArea5, ImpoFlag7Text);
                  end else begin
                    assign(ImpoArea5, NodeListExpandPath(PWordAt0(FidoTotal)^[Val12].v)+ImpoFlag7Text);
                  end;
                  if Val41=0 then begin
                    if ConfirmChoice('Truncate '+ImpoFlag7Text, 0, 1)<>0 then begin
                      rewrite(ImpoArea5, 1);
                      close(ImpoArea5);
                      FidoNum3 := ioresult;
                    end;
                  end else begin
                    if ConfirmChoice('Delete '+ImpoFlag7Text, 0, 1)<>0 then begin
                      erase(ImpoArea5);
                      FidoNum3 := ioresult;
                    end;
                  end;
                end;
              end;
              close(FidoStream);
              assign(ImpoArea5, NodeListExpandPath2(PFieldAt0(FidoTotal)^[Val12].v)+PText20At8(FidoTotal)^.v[Val12]);
              erase(ImpoArea5);
              FidoNum3 := ioresult;
            end else begin
              ShowErrorMessage('Could not open file', 1);
            end;
          end;
        end;
      end;
    end else begin
      ShowErrorMessage('Nothing in outbound', 1);
    end;
  end;
  { Run fido mail. }
  procedure RunFidoMail3;
  var
    Val40: array[1..2] of byte;
    Num8: word absolute Val40;
    Val42: byte;
    Val43: byte absolute Val42;
    Val44: byte;
    Val45: byte absolute Val44;
    Buf204: array[1..2] of byte;
    Idx: integer absolute Buf204;
    Val46: byte;
    Val47: byte absolute Val46;
    { Start the directory search. }
    procedure FidoMailFindFileDirectory(TCharArray1: byte);
    begin
      Val47 := XferFlag20;
      XferFlag20 := 1;
      SetWindows3;
      SetWindow(3, 18, ScreenCols - 2, ScreenRows - 2);
      MoveCursor(1, 1);
      ClearWindow;
      MoveCursor(1, 1);
      RunWindows3;
      repeat
        WriteColourAt(27, TCharArray1 + 1, FileFlag16, #26);
        Idx := 0;
        assign(FidoStream, NodeArea+'MANUMAIL.REQ');
        rewrite(FidoStream);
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
        SetuNum5 := 0;
        FidoFlag23 := 1;
        for FileNum19 := 1 to FileFlag2 do begin
          if Slot122[FileNum19].v<>0 then begin
            findfirst(UserArea15+FileBufBuffer[FileNum19], 32, SearchRec(ConfBuf9View));
            if DosStatus<>0 then begin
              if FidoFlag23<>0 then begin
                {$I+}writeln(FidoStream, FileBufBuffer[FileNum19]); {$I-}
                inc(SetuNum5);
                if Slot40[TCharArray1].v<=SetuNum5 then begin
                  FidoFlag23 := 0;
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
        close(FidoStream);
        FidoNum3 := ioresult;
        RunNodeList2(0);
        inc(Num8);
        UserFlag51 := SetuFlag34;
        WriteAt(14, 5, NumberField(Num8, 4));
        WriteAt(14, 6, NumberField(Idx, 4));
        FidoArea5Value := 0;
        ImpoFlag7Text := DialArea29Buffer[Slot39[TCharArray1].v]+FidoFlag18Buffer[TCharArray1];
        InfoArea191Value := 0;
        InfoArea192Value := 0;
        FidoArea3Value := 0;
        FidoFlag7 := 1;
        FidoMailAllocBufferDevice(FidoArea5, ImpoFlag7Text, InfoArea191, FidoFlag7, 0, 0);
        ScanWinPick2;
        StartClock(8);                                                  { Mark the start of the interval. }
        while ((FidoNum + 2)>ElapsedSecs(8)) and (LastKey<>27) and (LastKey<>32) do begin
          if KeyReady<>0 then begin
            LastKey := ReadKeyCode;
          end;
          WriteColourAt(ScreenCols - 6, ScreenRows - 2, InfoFlag17, NumberField((FidoNum + 2) - ElapsedSecs(8), 3));
          RunTaskEnv2;
        end;
        WriteColourAt(27, TCharArray1 + 1, SetuFlag33, ' ');
        inc(TCharArray1);
        while (TCharArray1<11) and (Slot123[TCharArray1].v=0) do begin
          inc(TCharArray1);
        end;
        if TCharArray1>10 then begin
          TCharArray1 := 1;
        end;
      until (Idx=0) or (LastKey=27);
      RunWindows4;
      PositionWindows;
      if Idx<=0 then begin
        ShowErrorMessage('No more files to request', 1);
      end;
      assign(FidoStream, NodeArea+'MANUMAIL.REQ');
      erase(FidoStreamView);
      FidoNum3 := ioresult;
      XferFlag20 := Val47;
    end;
    { Auto request settings and help. }
    procedure ShowFidoMailFiles;
    begin
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(2, 10, Val45, SetuFlag36, 28, 30, 0);
      if LastKey<>27 then begin
        ShowConfigDial(FidoFlag16Buffer[Val45]);
        if LastKey<>65535 then begin
          WriteColourAt(36, Val45 + 1, SetuFlag34, LongStr(Slot39[Val45].v));
          if DrawWinPick3(41, Val45 + 1, SetuFlag34, SetuFlag35, 3, 100, FidoFlag17Buffer[Val45])<>27 then begin
            WriteColourAt(41, Val45 + 1, SetuFlag34, NumberField(Slot40[Val45].v, 3));
            if GetTermEng3(45, Val45 + 1, 25, Slot124[Val45].v)<>27 then begin
              if (Slot123[Val45].v<>0) and (Slot123[Val45].v<5) and (Slot125[Val45].v in [80, 112])
then begin
                FileNum19 := LeadingNumber(copy(FidoFlag18Buffer[Val45], 2, 255));
                Slot123[Val45].v := 0;
                if FileNum19<>0 then begin
                  if FidoFlag26=0 then begin
                    PhoneIOReadBlockPhonebook;
                  end;
                  if FileNum19<=PhonPosn then begin
                    Slot124[Val45].v := PText255At33(DialTotalBuffer[FileNum19])^.v;
                  end;
                end;
                WriteAt(45, Val45 + 1, PadRight(FidoFlag18Buffer[Val45], 25));
              end else begin
                if (Slot123[Val45].v<6) or (TrimChars(FidoFlag18Buffer[Val45], [48..57])<>'') then begin
                  FidoArea5Value := 0;
                  if (RunNodeList3(FidoArea5, InfoFlag90View, InfoArea192, InfoArea193, FidoArea3, 0, #255+UpperString(
FidoFlag18Buffer[Val45]), Slot44[FidoFlag13].v))<>0 then begin
                    Slot124[Val45].v := copy(InfoFlag90View, 1, 25);
                    WriteAt(45, Val45 + 1, PadRight(FidoFlag18Buffer[Val45], 25));
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  begin
    OpenWindow(1, 1, ScreenCols, 17, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, ' Auto request ');
    UserFlag51 := SetuFlag31;
    WriteAt(0, 16, '√'+RepeatChar(196, ScreenCols - 2)+'¥');
    DrawWindows(21, 1, 25, 11, SetuFlag31, 1, 0);
    PutCellChar(23, 1, 26);
    PutCellChar(23, 11, 27);
    PutCellChar(21, 3, 24);
    PutCellChar(21, 8, 24);
    PutCellChar(25, 4, 25);
    PutCellChar(25, 9, 25);
    ProcessWindows(19, 1, 19, 15, 179);
    WriteAt(19, 0, chr(UserFlag3));
    WriteAt(19, 16, '¡');
    WriteAt(0, 4, '√'+RepeatChar(196, 18)+'¥');
    UserFlag51 := SetuFlag33;
    WriteAt(2, 1, 'Make autorequest');
    WriteAt(2, 2, 'Select files');
    WriteAt(2, 3, 'Edit numbers');
    WriteAt(2, 5, 'Calls      :');
    WriteAt(2, 6, 'Files left :');
    WriteAt(28, 1, ' # Prefix MaxReq Phone/node/searchstring/Pxxx (P12)');
    WriteAt(2, 9, 'Space = Next');
    WriteAt(2, 10, 'Esc   = Abort');
    UserFlag51 := SetuFlag34;
    for FileNum19 := 1 to 10 do begin
      WriteAt(28, FileNum19 + 1, NumberField(FileNum19, 2)+'      '+LongStr(Slot39[FileNum19].v)+'    '+NumberField(
Slot40[FileNum19].v, 3)+' '+FidoFlag18Buffer[FileNum19]);
    end;
    Num8 := 0;
    Idx := 0;
    ProtFlag40 := 1;
    Val45 := 1;
    repeat
      SetHelpTopic('POINTSYS.HLP', '^hAuto request^n');                 { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(1, 3, ProtFlag40, SetuFlag36, 1, 18, 0);
      if LastKey<>27 then begin
        case ProtFlag40 of
          1: begin
            if FileFlag2<>0 then begin
              if StarFlag16=7 then begin
                Val43 := 1;
                LastKey := PickItem(2, 10, Val43, SetuFlag36, 28, 30, 0);
                if LastKey<>27 then begin
                  FidoMailFindFileDirectory(Val43);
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
  { Run fido mail. }
  procedure RunFidoMail4;
  var
    Val11: byte;
    Val12: byte absolute Val11;
    Val40: byte;
    Val41: byte absolute Val40;
    Buf205: array[1..256] of byte;
    Temp11: string absolute Buf205;
    { Window for Point system. }
    procedure FidoMailFindFilePassword;
    begin
      if Val41>(ScreenRows - 11) then begin
        Val41 := 0;
        UserFlag51 := FileFlag16;
        {$I+}write(output, '   More (Y/n) '); {$I-}
        LastKey := GetWinPick10(ReadKeyCode);
        UserFlag51 := SetuFlag34;
        {$I+}write(output, #13'              '#13); {$I-}
        if (LastKey=78) or (LastKey=27) then begin
          LastKey := 27;
        end else begin
          LastKey := 0;
        end;
      end;
    end;
  begin
    if NodeFlag7>0 then begin
      Val12 := ShowNodeList;
      if Val12<>0 then begin
        OpenWindow(1, 1, ScreenCols, ScreenRows - 1, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, ' Point system ');
        UserFlag51 := SetuFlag34;
        if (POctetAt20(FidoTotal)^.v[Val12].v)<>0 then begin
          {$I+}writeln(output, ' Manual'); {$I-}
        end else begin
          {$I+}write(output, ' '+FormatTermUtil3(PFieldAt0(FidoTotal)^[Val12].v)); {$I-}
          FidoArea5Value := 0;
          if (RunNodeList3(FidoArea5, InfoFlag90View, InfoArea192, InfoArea193, FidoArea3, 0, LongStr(PWordAt2(
FidoTotal)^.v[Val12].v)+'/'+LongStr(PWordAt4(FidoTotal)^.v[Val12].v), PWordAt0(FidoTotal)^[Val12].v))<>0 then begin
            {$I+}writeln(output, ', '+NodeFlag11View+', '+FidoArea3); {$I-}
            {$I+}writeln(output, ' Number: '''+NodeArea2+''', Password: '''+InfoArea192+''''); {$I-}
            {$I+}write(output, ' Dial: '''+FidoArea5+''' + '''+InfoFlag90View+''' + '''+ModeArea+''''); {$I-}
          end;
          {$I+}writeln(output); {$I-}
          {$I+}write(output, ' Country guess: '); {$I-}
          FileNum19 := 1;
          while (NodeArea2Value>FileNum19) and (NodeArea2Buffer[FileNum19]<>45) do begin
            inc(FileNum19);
          end;
          if ((POctetAt77(DialTotal)^.v)=6) and (FileNum19<5) then begin
            {$I+}writeln(output, GetCountry5(word(LeadingNumber(copy(NodeArea2, 1, FileNum19 - 1))))); {$I-}
          end else begin
            {$I+}writeln(output, GetCountry5(InfoNum7)); {$I-}
          end;
        end;
        WriteColourAt(9, 6, FileFlag16, 'Size  Filename');
        SetWindow(2, 8, ScreenCols - 1, ScreenRows - 2);
        MoveCursor(1, 1);
        if copy(PText20At8(FidoTotal)^.v[Val12], 2, 2)='UT' then begin
          UserFlag51 := SetuFlag33;
          findfirst(NodeListExpandPath2(PFieldAt0(FidoTotal)^[Val12].v)+PText20At8(FidoTotal)^.v[Val12], 32, SearchRec(
ConfBuf9View));
          {$I+}writeln(output, StrUtilCopyText3(HostTotal, 12)+'  '+NodeListExpandPath2(PFieldAt0(FidoTotal)^[Val12].v)+
  PText20At8(
FidoTotal)^.v[Val12]); {$I-}
          FileNum19 := ShowDialogs2('Inspect file', 'PKTVIEW', 'External viewer', 'Countries', 0, 1);
          if FileNum19=1 then begin
            if TermUtilFindFile('PKTVIEW.EXE')<>0 then begin
              ImpoFlag7Text := UtilFlag6View;
            end else begin
              ImpoFlag7Text := ProgFlagView;
            end;
            if (WindFlag13=0) or ((SetuFlag31=15) and (SetuFlag32=112)) then begin
              UIFlag45Text := ' M';
            end else begin
              UIFlag45 := 0;
            end;
            RunExternalProgram(ImpoFlag7Text+'PKTVIEW.EXE', NodeListExpandPath2(PFieldAt0(FidoTotal)^[Val12].v)+
  PText20At8(
FidoTotal)^.v[Val12]+UIFlag45Text, 1, 0, 0);
          end else begin
            if FileNum19=2 then begin
              if (ReportDialogsList(NodeListExpandPath2(PFieldAt0(FidoTotal)^[Val12].v)+PText20At8(
  FidoTotal)^.v[Val12]))<>0 then
begin
              end;
            end else begin
              if FileNum19=3 then begin
                RunDialogs2;
              end;
            end;
          end;
        end else begin
          UserFlag51 := SetuFlag33;
          if (POctetAt20(FidoTotal)^.v[Val12].v)<>0 then begin
            UIFlag45Text := NodeListExpandPath(FidoNum2)+'MANUMAIL.'+PText20At8(FidoTotal)^.v[Val12];
          end else begin
            UIFlag45Text := NodeListExpandPath2(PFieldAt0(FidoTotal)^[Val12].v)+PText20At8(FidoTotal)^.v[Val12];
          end;
          findfirst(UIFlag45Text, 32, SearchRec(ConfBuf9View));         { Start the directory search. }
          {$I+}writeln(output, StrUtilCopyText3(HostTotal, 12)+'  '+UIFlag45Text); {$I-}
          UserFlag51 := SetuFlag34;
          assign(FidoStream, UIFlag45Text);
          reset(FidoStream);
          if ioresult=0 then begin
            LastKey := 0;
            Val41 := 0;
            while ((byte(eof(FidoStream)))=0) and (LastKey=0) do begin
              readln(FidoStream, ImpoFlag7Text);
              if (POctetAt19(FidoTotal)^.v[Val12].v)=2 then begin
                writeln(output, '              '+ImpoFlag7Text);
                inc(Val41);
                FidoMailFindFilePassword;
              end else begin
                SetuNum5 := 0;
                if FidoFlag24=35 then begin
                  SetuNum5 := 1;
                end else begin
                  if FidoFlag24=94 then begin
                    SetuNum5 := 2;
                  end;
                end;
                if SetuNum5>0 then begin
                  delete(ImpoFlag7Text, 1, 1);
                end;
                findfirst(ImpoFlag7Text, 32, SearchRec(ConfBuf9View));  { Start the directory search. }
                while DosStatus=0 do begin
                  write(output, StrUtilCopyText3(HostTotal, 12)+'  '+AddBackslash(StrCaseCopyText5(ImpoFlag7Text))+
  FidoFlag27Text+' ');
                  if SetuNum5=1 then begin
                    writeln(output, '(Truncate)');
                  end else begin
                    if SetuNum5=2 then begin
                      writeln(output, '(Delete)');
                    end else begin
                      writeln(output);
                    end;
                  end;
                  findnext(SearchRec(ConfBuf9View));
                  inc(Val41);
                  FidoMailFindFilePassword;
                end;
              end;
            end;
            close(FidoStream);
            FidoNum3 := ioresult;
            if (POctetAt19(FidoTotal)^.v[Val12].v)<>2 then begin
              UserFlag51 := FileFlag16;
              {$I+}writeln(output, StrUtilCopyText3(PLongAt14(FidoTotal)^.v[Val12].v, 12)+'  Total'); {$I-}
            end;
            LastKey := ReadKeyCode;
            FileNum19 := ShowDialogs2('Inspect file', 'Edit file', 'Countries', 'Exit', 0, 1);
            if FileNum19=2 then begin
              RunDialogs2;
            end else begin
              if FileNum19=1 then begin
                assign(FidoStream, UIFlag45Text);
                assign(FidoArea2File, copy(UIFlag45Text, 1, UIFlag45 - 1)+'$');
                reset(FidoStream);
                rewrite(FidoArea2File);
                writeln(FidoArea2File, '% Terminate notes');
                if (POctetAt19(FidoTotal)^.v[Val12].v)=2 then begin
                  writeln(FidoArea2File, '% If the file requires a password: SECRET.ARJ !password');
                end else begin
                  writeln(FidoArea2File,
'% A ''^''/''#'' before the filename means delete/zero file after it has been sent');
                end;
                writeln(FidoArea2File, '% All blank lines and lines starting with a ''%'' is removed');
                writeln(FidoArea2File, chr(37));
                while (byte(eof(FidoStream)))=0 do begin
                  readln(FidoStream, Temp11);
                  writeln(FidoArea2File, Temp11);
                end;
                close(FidoStream);
                close(FidoArea2File);
                erase(FidoStreamView);
                rename(FidoArea2, UIFlag45Text);
                FidoNum3 := ioresult;
                if ReportDialogsEditor(UIFlag45Text)<>0 then begin
                end;
                DialogsAssignFile(UIFlag45Text, 37);
              end;
            end;
          end else begin
            UserFlag51 := FileFlag16 or 128;
            {$I+}writeln(output, ' Could not open file'); {$I-}
            LastKey := ReadKeyCode;
          end;
        end;
        ScanWinPick2;
        CloseWindow;
        RunNodeList2(1);
      end;
    end else begin
      ShowErrorMessage('Nothing in outbound', 1);
    end;
  end;
  { Allocate the work area. }
  procedure FidoMailReadBlockMessage;
  var
    Buf206: array[1..128] of byte;
    Temp12: file absolute Buf206;
    Buf207: array[1..4] of byte;
    Addr: pointer absolute Buf207;
    Buf208: array[1..2] of byte;
    Num9: word absolute Buf208;
    Buf209: array[1..2] of byte;
    Num10: word absolute Buf209;
    Buf210: array[1..2] of byte;
    Num11: word absolute Buf210;
    Buf211: array[1..2] of byte;
    Num12: word absolute Buf211;
    Buf212: array[1..6] of byte;
    Num13: word absolute Buf212;
    Buf213: array[1..2] of byte;
    Num14: word absolute Buf213;
    Buf214: array[1..2] of byte;
    Num15: word absolute Buf214;
    Buf215: array[1..2] of byte;
    Num16: word absolute Buf215;
    Buf216: array[1..2] of byte;
    Num17: word absolute Buf216;
    Val48: byte;
    Val49: byte absolute Val48;
    Buf217: array[1..3] of byte;
    Num18: word absolute Buf217;
    Buf218: array[1..4] of byte;
    Num19: word absolute Buf218;
    Buf219: array[1..2] of byte;
    Num20: word absolute Buf219;
    Buf220: array[1..8] of byte;
    Val50: byte absolute Buf220;
    Val51: byte;
    Val52: byte absolute Val51;
    Val53: byte;
    Val54: byte absolute Val53;
    Buf221: array[1..2] of byte;
    Num21: word absolute Buf221;
    Buf222: array[1..2] of byte;
    Num22: word absolute Buf222;
    Buf223: array[1..2] of byte;
    Num23: word absolute Buf223;
    Buf224: array[1..2] of byte;
    Num24: word absolute Buf224;
    Buf225: array[1..2] of byte;
    Num25: word absolute Buf225;
    Buf226: array[1..2] of byte;
    Num26: word absolute Buf226;
    Buf227: array[1..2] of byte;
    Num27: word absolute Buf227;
    Buf228: array[1..2] of byte;
    Num28: word absolute Buf228;
    Buf229: array[1..2] of byte;
    Num29: word absolute Buf229;
    Buf230: array[1..2] of byte;
    Num30: word absolute Buf230;
    Buf231: array[1..2] of byte;
    Num31: word absolute Buf231;
    Buf195: array[1..2] of byte;
    Val55: byte absolute Buf195;
    Num7: word absolute Buf195;
    Buf232: array[1..20] of byte;
    Val56: byte absolute Buf232;
    Buf233: array[1..4] of byte;
    Num32: word absolute Buf233;
    Buf234: array[1..2] of byte;
    Num33: word absolute Buf234;
    Buf235: array[1..2] of byte;
    Num34: word absolute Buf235;
    Buf236: array[1..2] of byte;
    Num35: word absolute Buf236;
    Buf237: array[1..2] of byte;
    Num36: word absolute Buf237;
    Buf238: array[1..2] of byte;
    Val57: byte absolute Buf238;
    Num37: word absolute Buf238;
    Buf239: array[1..254] of byte;
    Val58: byte;
    Val59: byte absolute Val58;
    Val60: byte;
    Val61: byte absolute Val60;
    Temp13: string absolute Val60;
    Buf240: array[1..2] of byte;
    Val62: byte absolute Buf240;
    Buf241: array[1..4] of byte;
    Temp14: TStr5 absolute Buf241;
    Buf242: array[1..2] of byte;
    Num38: word absolute Buf242;
    Buf243: array[1..6] of byte;
    Temp15: TByteArray8 absolute Buf243;
    Buf244: array[1..62] of byte;
    Val63: byte absolute Buf244;
  begin
    if memavail<32000 then begin
      ShowErrorMessage('Need more memory', 1);
    end else begin
      Val63 := 0;
      UserFlag := 1;
      SetuNum5 := ShowTermUtil2(FidoArea, 'Node or searchstring', 25, AllCharsView);
      ImpoFlag7Text := FidoArea;
      UserFlag := 0;
      FidoArea3Value := 0;
      if (SetuNum5<>27) and (ImpoFlag7<>0) and ((RunNodeList3(FidoArea5, InfoFlag90View, InfoArea192, InfoArea193,
  FidoArea3, 0,
ImpoFlag7Text, Slot44[FidoFlag13].v)<>0) or (ConfirmChoice('System not found, continue anyway', 0, 0)<>0)) then begin
        TermUtilClearBuffer2(InfoArea193, FidoFlag28);
        if FidoArea3Value=0 then begin
          FidoArea3 := 'Sysop';
        end;
        SetuNum5 := ShowTermUtil2(FidoArea3, 'To: ('+NodeFlag11View+', '+FormatTermUtil3(FidoFlag28View)+')', 70,
  AllCharsView);
        FidoArea3 := copy(FidoArea3, 1, 35);
        if (SetuNum5=27) or (FidoArea3Value=0) then begin
        end else begin
          ImpoFlag7 := 0;
          if FidoFlag8=0 then begin
            UIFlag45Text := 'Subject: (No pkt password)';
          end else begin
            UIFlag45Text := 'Subject: (Pkt password: '+FidoFlag8View+')';
          end;
          SetuNum5 := ShowTermUtil2(ImpoFlag7Text, UIFlag45Text, 70, AllCharsView);
          if (SetuNum5=27) or (ImpoFlag7=0) then begin
          end else begin
            assign(FidoStream, 'TERMINAT.MSG');
            rewrite(FidoStream);
            {$I+}writeln(FidoStream, 'Hi '+WordAt(FidoArea3, 1)); {$I-}
            {$I+}writeln(FidoStream, #13#10#13#10#13#10+UserBuf5Buffer[FidoFlag13]); {$I-}
            close(FidoStream);
            assign(Temp12, 'TERMINAT.MSG');
            reset(Temp12, 1);
            CallTotal3 := filesize(Temp12);
            close(Temp12);
            FidoNum3 := ioresult;
            if ReportDialogsEditor('TERMINAT.MSG')=0 then begin
              exit;
            end;
            reset(Temp12, 1);
            Num11 := filesize(Temp12);
            FidoNum3 := ioresult;
            if Num11=CallTotal3 then begin
              close(Temp12);
              FidoNum3 := ioresult;
            end else begin
              if Num11>16384 then begin
                Num11 := 16384;
                ShowErrorMessage('Message was bigger than 16k, cutting of the rest', 1);
              end;
              getmem(Addr, Num11);                                      { Allocate the work area. }
              {$I+}blockread(Temp12, Addr^, Num11, Num12); {$I-}
              close(Temp12);
              FidoNum3 := ioresult;
              fillchar(Temp13, 256, 0);
              fillchar(Val55, 58, 0);
              gettime(Num27, Num26, Num25, Num10);
              getdate(Num30, Num29, Num28, Num9);
              assign(Temp12, NodeListExpandPath2(FidoFlag28View)+'CUT');
              Temp15 := FidoFlag28View;
              if FidoNum6<>0 then begin
                Num38 := 0;
                if (ShowDialogs('Where do you want the message routed to        ', 'His/hers Boss : '+FormatTermUtil3(
Temp15), 'Directly to   : '+FormatTermUtil3(FidoFlag28View), 1, 1))=1 then begin
                  assign(Temp12, NodeListExpandPath2(Temp15)+'CUT');
                end else begin
                  Temp15 := FidoFlag28View;
                end;
              end;
              findfirst(NodeListExpandPath3(FidoFlag28View)+'*.*', 32, SearchRec(ConfBuf9View));
              if DosStatus=3 then begin
                MakeDirectories(NodeListExpandPath3(FidoFlag28View));
              end;
              reset(Temp12, 1);
              if ioresult<>0 then begin
                rewrite(Temp12, 1);
                if ioresult<>0 then begin
                  ShowErrorMessage('Could not write message in outbound', 1);
                  freemem(Addr, Num11);                                 { Return the work area to the heap. }
                  exit;
                end;
                Num7 := Slot46[FidoFlag13].v;
                Num31 := FidoNum5;
                if ConfTotal5<65535 then begin
                  Num24 := ConfTotal5Word;
                end;
                Num23 := 2;
                Num22 := Slot45[FidoFlag13].v;
                Num21 := FidoNum4;
                Val54 := 255;
                Val52 := word(LeadingNumber(copy(UtilArea, 1, 1)));
                Num20 := Slot44[FidoFlag13].v;
                Num19 := FidoFlag28Word;
                Val49 := word(LeadingNumber(copy(UtilArea, 3, 2)));
                Num18 := 256;
                Num17 := 1;
                Num16 := Num20;
                Num15 := Num19;
                Num14 := Slot47[FidoFlag13].v;
                Num13 := FidoNum6;
                if FidoFlag8<>0 then begin
                  move(FidoFlag9, Val50, FidoFlag8);
                end;
                {$I+}blockwrite(Temp12, Val55, 58, Num12); {$I-}
              end else begin
                if (FileLength(NodeListExpandPath2(Temp15)+'CUT'))>58 then begin
                  {$I+}seek(Temp12, filesize(Temp12) - 2); {$I-}
                end else begin
                  {$I+}seek(Temp12, filesize(Temp12)); {$I-}
                end;
              end;
              Num37 := 2;
              Num36 := Slot46[FidoFlag13].v;
              Num35 := FidoNum5;
              Num34 := Slot45[FidoFlag13].v;
              Num33 := FidoNum4;
              Temp13 := ZeroPad(Num28, 2)+' '+MonthAbbrevBuffer[Num29]+' '+LongStr(Num30 mod 100)+'  '+ZeroPad(
Num27, 2)+':'+ZeroPad(Num26, 2)+':'+ZeroPad(Num25, 2)+#0;
              move(Val59, Val56, 20);
              Num32 := 4;
              {$I+}blockwrite(Temp12, Val57, 34, Num12); {$I-}
              Temp13 := FidoArea3+#0;
              {$I+}blockwrite(Temp12, Val59, Val61, Num12); {$I-}
              Temp13 := UserBuf5Buffer[FidoFlag13]+#0;
              {$I+}blockwrite(Temp12, Val59, Val61, Num12); {$I-}
              Temp13 := ImpoFlag7Text+#0;
              {$I+}blockwrite(Temp12, Val59, Val61, Num12); {$I-}
              FileNum19 := FidoNum6;
              FidoNum6 := 0;
              ImpoFlag7Text := FormatTermUtil3(FidoFlag28View);
              FidoFlag28View := Slot21[FidoFlag13].v;
              FidoNum6 := 0;
              ImpoFlag7Text := ImpoFlag7Text+' '+FormatTermUtil3(FidoFlag28View);
              Temp13 := #1'INTL '+ImpoFlag7Text+#13#10;
              FidoNum6 := FileNum19;
              {$I+}blockwrite(Temp12, Val59, Val61, Num12); {$I-}
              if Slot47[FidoFlag13].v<>0 then begin
                Temp13 := #1'FMPT '+LongStr(Slot47[FidoFlag13].v)+#13#10;
                {$I+}blockwrite(Temp12, Val59, Val61, Num12); {$I-}
              end;
              if FidoNum6<>0 then begin
                Temp13 := #1'TOPT '+LongStr(FidoNum6)+#13#10;
                {$I+}blockwrite(Temp12, Val59, Val61, Num12); {$I-}
              end;
              Temp14 := copy(UtilArea, 1, 4);
              if copy(Temp14, 3, 2)='00' then begin
                delete(Temp14, 2, 3);
              end else begin
                if Val62=48 then begin
                  delete(Temp14, 4, 1);
                end;
              end;
              Temp13 := #1'PID TER '+Temp14;
              if StarFlag16=7 then begin
                Temp13 := Temp13+' +'+TrimRight(RegistrationLine(1, 1))+#13#10;
              end else begin
                Temp13 := Temp13+' -'+GetStrUtil13(FidoBuf3View, 666)+#13#10;
              end;
              {$I+}blockwrite(Temp12, Val59, Val61, Num12); {$I-}
              {$I+}blockwrite(Temp12, Addr^, Num11, Num12); {$I-}
              Temp13 := #13#10+GetStrUtil14('Ωoöî'#22#6'('#255'‘%NâÄ', 25690, -1161950294)+' '+UtilArea+#0;
              {$I+}blockwrite(Temp12, Val59, Val61, Num12); {$I-}
              Temp13 := #0#0;
              {$I+}blockwrite(Temp12, Val59, Val61, Num12); {$I-}
              {$I+}close(Temp12); {$I-}
              freemem(Addr, Num11);                                     { Return the work area to the heap. }
              RunNodeList2(1);
              if (Val63<>0) and (FidoFlag7=0) and (ConfirmChoice('Call system now ?', 0, 1)<>0) then begin
                FidoMailAllocBufferDevice(FidoArea5, InfoFlag90View, InfoArea192, 0, 1, 0);
              end;
            end;
          end;
        end;
      end;
    end;
  end;
  { Run fido mail. }
  procedure RunFidoMail5;
  var
    Val11: byte;
    Val12: byte absolute Val11;
    Val40: byte;
    Val41: byte absolute Val40;
    Buf205: array[1..256] of byte;
    Temp11: string absolute Buf205;
    Arg4: array[1..10] of byte;
    { Confirm Change destination for. }
    function FidoMailReadBlockStatus(TCharArray1: TStr79; Temp16: TStr79): byte;
    var
      Buf245: array[1..128] of byte;
      Temp17: file absolute Buf245;
      Buf246: array[1..128] of byte;
      Temp18: file absolute Buf246;
      Buf247: array[1..4] of byte;
      Num39: word absolute Buf247;
    begin
      FidoMailReadBlockStatus := 0;
      findfirst(Temp16, 32, SearchRec(ConfBuf9View));
      if DosStatus=0 then begin
        FidoMailReadBlockStatus := 1;
        if copy(Temp16, (TOctetView15(Temp16).v) - 1, 2)='UT' then begin
          if ConfirmChoice('Merge bundles ?', 0, 1)<>0 then begin
            assign(Temp17, Temp16);
            assign(Temp18, TCharArray1);
            reset(Temp17, 1);
            reset(Temp18, 1);
            seek(Temp17, filesize(Temp17) - 2);
            seek(Temp18, 58);
            repeat
              blockread(Temp18, UIFlag40, 4096, Num39);
              blockwrite(Temp17, UIFlag40, Num39);
            until Num39<>4096;
            close(Temp17);
            close(Temp18);
            erase(Temp18);
            FidoNum3 := ioresult;
          end;
        end else begin
          if ConfirmChoice('Mail allready exist for this node, append to end of that ?', 0, 1)<>0 then begin
            assign(FidoStream, Temp16);
            append(FidoStream);
            FidoNum3 := ioresult;
            if FidoNum3=0 then begin
              assign(FidoArea2File, TCharArray1);
              reset(FidoArea2File);
              if ioresult=0 then begin
                while (byte(eof(FidoArea2File)))=0 do begin
                  readln(FidoArea2File, Temp11);
                  writeln(FidoStream, Temp11);
                end;
                close(FidoArea2File);
                erase(FidoArea2);
              end;
              close(FidoStream);
              FidoNum3 := ioresult;
            end else begin
              ShowErrorMessage('Could not append : '+FormatDialogsError(FidoNum3), 1);
            end;
          end;
        end;
      end;
    end;
  begin
    if NodeFlag7<>0 then begin
      Val12 := ShowNodeList;
      if Val12<>0 then begin
        Val41 := 0;
        if (POctetAt19(FidoTotal)^.v[Val12].v)=2 then begin
          Val41 := 2;
        end else begin
          Val41 := ShowDialogs('Change outbound mail for '+FormatTermUtil3(PFieldAt0(FidoTotal)^[Val12].v),
  'Change status',
'Change destination', 0, 1);
        end;
        if Val41<>0 then begin
          case Val41 of
            1: begin
              if (PField3(FidoTotal)^.v[Val12].v)=85 then begin
                UIFlag45Text := 'UT';
              end else begin
                UIFlag45Text := 'LO';
              end;
              if (PField2(FidoTotal)^.v[Val12].v)=67 then begin
                FileNum19 := 2;
              end else begin
                FileNum19 := 1;
              end;
              FileNum19 := ShowDialogs('Change status to what ?            ', 'Crash (.C'+UIFlag45Text+
  ' = Send mail/files)',
'Hold  (.H'+UIFlag45Text+' = Do not send mail/files)', 0, FileNum19Value);
              if FileNum19<>0 then begin
                ImpoFlag7Text := NodeListExpandPath2(PFieldAt0(FidoTotal)^[Val12].v);
                if FileNum19=1 then begin
                  ImpoFlag7Text := ImpoFlag7Text+'C'+UIFlag45Text;
                end else begin
                  ImpoFlag7Text := ImpoFlag7Text+'H'+UIFlag45Text;
                end;
                if (FidoMailReadBlockStatus(NodeListExpandPath2(PFieldAt0(FidoTotal)^[Val12].v)+PText20At8(
  FidoTotal)^.v[Val12],
ImpoFlag7Text))=0 then begin
                  assign(FidoStream, NodeListExpandPath2(PFieldAt0(FidoTotal)^[Val12].v)+PText20At8(FidoTotal)^.v[Val12]);
                  rename(FidoStreamView, ImpoFlag7Text);
                  FidoNum3 := ioresult;
                  if FidoNum3<>0 then begin
                    ShowErrorMessage(FormatDialogsError(FidoNum3), 1);
                  end;
                end;
              end;
            end;
            2: begin
              if ((POctetAt19(FidoTotal)^.v[Val12].v)=2) and ((ConfirmChoice('Change destination for '+FormatTermUtil3(
PFieldAt0(FidoTotal)^[Val12].v), 0, 1))=0) then begin
                exit;
              end;
              FidoArea5Value := 0;
              FidoFlag23 := RunNodeList3(FidoArea5, InfoFlag90View, InfoArea192, InfoArea193, FidoArea3, 0, '',
  Slot44[FidoFlag13].v);
              TermUtilClearBuffer2(WordAt(InfoArea193, 1), FidoFlag28);
              if ((PWordAt0(FidoTotal)^[Val12].v)<>FidoFlag28Word) or ((PWordAt2(FidoTotal)^.v[Val12].v)<>FidoNum4) or ((
PWordAt4(FidoTotal)^.v[Val12].v)<>FidoNum5) or ((PWordAt6(FidoTotal)^.v[Val12].v)<>FidoNum6) or (FidoFlag7<>0) then begin
                if (FidoFlag23=0) and (GetTermUtil6(FidoFlag28View)=0) then begin
                  FidoFlag23 := ConfirmChoice('Change anyway to '+FormatTermUtil3(FidoFlag28View)+' ?', 0, 0);
                end;
                if FidoFlag23<>0 then begin
                  if FidoFlag7<>0 then begin
                    ImpoFlag7Text := 'MANUMAIL.'+PText20At8(FidoTotal)^.v[Val12];
                    FidoFlag28Word := FidoNum2;
                  end else begin
                    ImpoFlag7Text := HexWord(FidoNum4)+HexWord(FidoNum5)+'.'+PText20At8(FidoTotal)^.v[Val12];
                  end;
                  if (FidoMailReadBlockStatus(NodeListExpandPath2(PFieldAt0(FidoTotal)^[Val12].v)+PText20At8(
  FidoTotal)^.v[Val12],
NodeListExpandPath3(FidoFlag28View)+ImpoFlag7Text))=0 then begin
                    findfirst(NodeListExpandPath(FidoFlag28Word)+'*.*', 32, SearchRec(ConfBuf9View));
                    if DosStatus=3 then begin
                      MakeDirectories(NodeListExpandPath(FidoFlag28Word));
                    end;
                    assign(ImpoArea5, NodeListExpandPath2(PFieldAt0(FidoTotal)^[Val12].v)+PText20At8(
  FidoTotal)^.v[Val12]);
                    rename(ImpoArea5, NodeListExpandPath(FidoFlag28Word)+ImpoFlag7Text);
                    FidoNum3 := ioresult;
                    if FidoNum3<>0 then begin
                      ShowErrorMessage(FormatDialogsError(FidoNum3), 1);
                    end;
                  end;
                end;
              end;
            end;
          end;
          RunNodeList2(1);
        end;
      end;
    end;
  end;
  { Write the text in the active window. }
  procedure DrawFidoMail;
  begin
    UserFlag51 := SetuFlag31;
    WriteAt(23, 0, RepeatChar(PhonFlag6, 40));
    ImpoFlag7Text := FormatTermUtil3(Slot21[FidoFlag13].v);
    WriteAt(23, 0, chr(HelpFlag3)+' Outbound '+ImpoFlag7Text+' '+chr(HelpFlag2));
    ColourRect(24, 0, ImpoFlag7 + 34, 0, FileFlag16);
  end;
  { Mark the start of the interval. }
  procedure DrawFidoMailDial(Val16: byte);
  var
    Buf239: array[1..8] of byte;
    Val64: byte;
    Buf248: array[0..1] of byte absolute Val64;
    Val65: byte absolute Val64;
    Val66: byte;
    Val67: byte absolute Val66;
    Val68: byte;
    Val69: byte absolute Val68;
    Val70: byte;
    Val71: byte absolute Val70;
    Val72: byte;
    Val73: byte absolute Val72;
    Buf249: array[1..3] of byte;
    Num40: word absolute Buf249;
    Val74: byte;
    Val75: byte absolute Val74;
  begin
    Val73 := 0;
    for FileNum19 := 1 to 8 do begin
      if Slot121[FileNum19].v<>0 then begin
        Buf248[FileNum19] := Slot96[FileNum19].v;
      end else begin
        Buf248[FileNum19] := 0;
      end;
    end;
    Val75 := 8;
    while (Buf248[Val75]=0) and (Val75>1) do begin
      dec(Val75);
    end;
    Val65 := 0;
    Val67 := FidoFlag14;
    FidoFlag14 := 1;
    Val69 := 0;
    repeat
      if (Val65>0) and (Val71<>0) and (((Val69 + 1)<Val67) or (Val67=0)) then begin
        if Val65=Val75 then begin
          Num40 := DialNum10;
        end else begin
          Num40 := FidoNum;
        end;
        ShowTermUtil('Dial next system in    ');
        StartClock(8);                                                  { Mark the start of the interval. }
        while (Num40>ElapsedSecs(8)) and (KeyReady=0) do begin
          WriteAt(23, 2, NumberField(Num40 - ElapsedSecs(8), 3));
        end;
        if KeyReady<>0 then begin
          LastKey := ReadKeyCode;
        end;
        CloseWindow;
      end;
      inc(Val65);
      while (Val65<9) and ((Slot96[Val65].v=0) or (Slot121[Val65].v=0)) do begin
        inc(Val65);
      end;
      if Val65=9 then begin
        Val65 := 1;
        while (Val65<9) and ((Slot96[Val65].v=0) or (Slot121[Val65].v=0)) do begin
          inc(Val65);
        end;
        inc(Val69);
      end;
      if (Val65<9) and ((Val69<Val67) or (Val67=0)) and (LastKey<>27) and (Buf248[Val65]<>0) then begin
        FidoArea5Value := 0;
        Arg3 := Val65;
        if FidoFlag26<>0 then begin
          PText24At33(DialTotal)^.v := UserBuf13Buffer[Val65];
          POctetAt77(DialTotal)^.v := Slot93[Val65].v;
        end;
        if FidoMailAllocBufferDevice(FidoArea5, DialArea29Buffer[Slot93[Val65].v]+UserBuf13Buffer[Val65],
  UserBuf14Buffer[Val65], 0, 1,
1)<>0 then begin
          Buf248[Val65] := 0;
          Val73 := 1;
        end;
        ScanWinPick2;
      end;
      Val71 := 0;
      for FileNum19 := 1 to 8 do begin
        if Buf248[FileNum19]<>0 then begin
          Val71 := 1;
        end;
      end;
    until (Val71=0) or (LastKey=27) or ((Val69>=Val67) and (Val67<>0)) or ((Val16=1) and (Val73<>0));
    FidoFlag14 := Val67;
  end;
  { Call Boss settings and help. }
  procedure ShowFidoMailDial;
  begin
    FidoFlag23 := 0;
    for FileNum19 := 2 to 8 do begin
      if Slot121[FileNum19].v<>0 then begin
        FidoFlag23 := 1;
      end;
    end;
    if FidoFlag23=0 then begin
      if InfoArea182Value=0 then begin
        ShowErrorMessage('No primary Boss defined', 1);
        exit;
      end;
      Arg3 := 1;
      if FidoFlag26<>0 then begin
        PText24At33(DialTotal)^.v := InfoArea182;
        POctetAt77(DialTotal)^.v := InfoFlag84;
      end;
      FidoArea5Value := 0;
      FidoMailAllocBufferDevice(FidoArea5, DialArea29Buffer[Slot93[Arg3].v]+UserBuf13Buffer[Arg3], UserBuf14Buffer[Arg3],
  0, 1, 1);
    end else begin
      OpenWindow(10, 2, 63, 13, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Call Boss ');
      UserFlag51 := SetuFlag33;
      WriteAt(2, 1, 'Auto Dial Connect    One Boss with several numbers ');
      WriteAt(2, 2, 'Auto Dial All        Connect to different Boss''s');
      for FileNum19 := 1 to 8 do begin
        if Slot121[FileNum19].v<>0 then begin
          WriteColourAt(2, FileNum19 + 2, SetuFlag34, PadRight(UserBuf12Buffer2[FileNum19], 21)+
  UserBuf13Buffer[FileNum19]);
          if Slot96[FileNum19].v<>0 then begin
            WriteColourAt(1, FileNum19 + 2, FileFlag16, chr(FileFlag17));
          end;
        end;
      end;
      UserFlag51 := SetuFlag31;
      ProcessWindows(21, 1, 21, 10, 179);
      WriteAt(21, 0, chr(UserFlag3));
      WriteAt(21, 11, chr(UserFlag4));
      WriteColourAt(2, 11, SetuFlag32, ' '+chr(FileFlag17)+' = Auto Dial ');
      WriteColourAt(25, 11, SetuFlag32, ' SPACE to toggle autodial ');
      repeat
        SetHelpTopic('POINTSYS.HLP', '^hCall Boss^n');                  { Select help for this screen. }
        HelpBufPtr := @ShowContextHelp;
        ConfFlag2 := 0;
        SetuNum5 := 0;
        for FileNum19 := 1 to 8 do begin
          if (Slot96[FileNum19].v<>0) and (Slot121[FileNum19].v<>0) then begin
            inc(SetuNum5);
          end;
        end;
        if SetuNum5=0 then begin
          ConfFlag5 := 0;
          ConfFlag6 := 0;
        end;
        for FileNum19 := 1 to 8 do begin
          if Slot121[FileNum19].v=0 then begin
            ConfFlag4Buffer[FileNum19 + 2] := 0;
          end;
        end;
        ConfFlag3 := 1;
        ConfNum := 32;
        LastKey := PickItem(1, 10, FidoFlag22, SetuFlag36, 1, 20, 0);
        if (LastKey=32) and (FidoFlag22>2) then begin
          Slot96[FidoFlag22 - 2].v := byte((Slot96[FidoFlag22 - 2].v)=0);
          if (Slot96[FidoFlag22 - 2].v)<>0 then begin
            WriteColourAt(1, FidoFlag22, FileFlag16, chr(FileFlag17));
          end else begin
            WriteColourAt(1, FidoFlag22, SetuFlag33, ' ');
          end;
        end;
      until (LastKey=27) or (LastKey=13);
      CloseWindow;
      if LastKey<>27 then begin
        Arg3 := FidoFlag22 - 2;
        if Arg3<=0 then begin
          DrawFidoMailDial(FidoFlag22);
        end else begin
          if FidoFlag26<>0 then begin
            PText24At33(DialTotal)^.v := UserBuf13Buffer[Arg3];
            POctetAt77(DialTotal)^.v := Slot93[Arg3].v;
          end;
          FidoArea5Value := 0;
          FidoMailAllocBufferDevice(FidoArea5, DialArea29Buffer[Slot93[Arg3].v]+UserBuf13Buffer[Arg3],
  UserBuf14Buffer[Arg3], 0, 1, 1);
        end;
      end;
    end;
  end;
  { Alt-F7 settings and help. }
  procedure FidoMailAllocBufferSystem;
  var
    Val11: byte;
    Val12: byte absolute Val11;
    Buf194: array[1..31] of byte;
    Val15: byte absolute Buf194;
    Buf250: array[1..4] of byte;
    Val76: byte absolute Buf250;
  begin
    Val4 := 0;
    if ImpoFlag7<>0 then begin
      EmsiLinkWriteLine('CallerID: '+ImpoFlag7Text);
    end;
    WaitTicks(50);
    UpperTermEngDial(DialBuf3View, 0);
    StartClock(6);
    LastKey := 0;
    repeat
      if KeyReady<>0 then begin
        LastKey := ReadKeyCode;
      end;
    until (GetApCom3(EngTotal)<>0) or (ElapsedSecs(6)>60) or (LastKey=27);
    if (ElapsedSecs(6)<=60) and (LastKey<>27) then begin
      Val15 := 0;
      Val12 := 0;
      getmem(EmsiTotalPtr, 521);                                        { Allocate the work area. }
      fillchar(EmsiTotalPtr^, 521, 0);
      if (UpperHostModeFax=0) and (GetApCom3(EngTotal)<>0) and (RunEmsiLink(FidoFlag3, FidoFlag4, Val12, FidoFlag, Arg3,
  Val15, 0,
Val76)<>0) then begin
        XferFlag := 0;
        TimeFidoMail;
        RunFidoMail;
        ZmodFlag5 := 0;
        TermEngClearBuffer;
        ReportDialogsCarrier2(1);
        if (FidoFlag5<>0) and (FidoFlag15<>0) and (RunExternalProgram('', FidoFlag15Text, 0, 0, 1)=0) then begin
          ShowErrorMessage('Error running incoming mail program', 1);
        end;
      end;
      freemem(EmsiTotalPtr, 521);
    end;
  end;
begin
  if ReportTermUtilPassword(3)<>0 then begin
    if FidoFlag26=0 then begin
      PhoneIOReadBlockPhonebook;
    end;
    if (InfoFlag83<>0) and (FidoFlag26=0) then begin
      ShowErrorMessage('The cost-manager requires a phonebook that can be loaded', 1);
    end else begin
      if maxavail<30250 then begin
        ShowErrorMessage('Need more memory for point system', 1);
      end else begin
        getmem(FidoTotalPtr, 5250);                                     { Allocate the work area. }
        Val6 := EngFlag32;
        Val8 := EngFlag31;
        Val10 := EngFlag30;
        OpenWindow(1, 1, ScreenCols, ScreenRows - 1, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, ' Point system ');
        UserFlag51 := SetuFlag31;
        WriteAt(0, 16, '√'+RepeatChar(196, ScreenCols - 2)+'¥');
        for FileNum19 := 1 to 15 do begin
          WriteAt(16, FileNum19Value, '≥');
        end;
        WriteAt(16, 0, chr(UserFlag3));
        WriteAt(16, 16, '¡');
        for FileNum19 := 1 to 15 do begin
          WriteAt(22, FileNum19Value, '≥');
        end;
        WriteAt(22, 0, chr(UserFlag3));
        WriteAt(22, 16, '¡');
        DrawFidoMail;
        WriteAt(1, ScreenRows - 2, PadRight(chr(HelpFlag3)+' V Log Passw F1-F12  Alt-F', ScreenCols - 2));
        WriteAt(ScreenCols - 50, ScreenRows - 2, ' Space abort/redial  (A)dd time, Timeout in     '+chr(HelpFlag2));
        ColourRect(2, ScreenRows - 2, ScreenCols - 3, ScreenRows - 2, InfoFlag16);
        PutCellAttr(3, ScreenRows - 2, InfoFlag17);
        PutCellAttr(13, ScreenRows - 2, InfoFlag17);
        ColourRect(15, ScreenRows - 2, 21, ScreenRows - 2, InfoFlag17);
        ColourRect(23, ScreenRows - 2, 27, ScreenRows - 2, InfoFlag17);
        ColourRect(ScreenCols - 49, ScreenRows - 2, ScreenCols - 45, ScreenRows - 2, InfoFlag17);
        PutCellAttr(ScreenCols - 28, ScreenRows - 2, InfoFlag17);
        UserFlag51 := SetuFlag33;
        WriteAt(24, 1, 'Node                     Files        Size     Flags');
        for FileNum19 := 1 to 15 do begin
          WriteAt(2, FileNum19Value, ZmodemRequestBuffer[FileNum19]);
        end;
        PutCellAttr(2, 1, FileFlag16);
        PutCellAttr(12, 2, FileFlag16);
        PutCellAttr(2, 3, FileFlag16);
        PutCellAttr(7, 4, FileFlag16);
        PutCellAttr(2, 5, FileFlag16);
        PutCellAttr(4, 6, FileFlag16);
        PutCellAttr(2, 7, FileFlag16);
        PutCellAttr(7, 8, FileFlag16);
        PutCellAttr(2, 9, FileFlag16);
        PutCellAttr(11, 10, FileFlag16);
        PutCellAttr(4, 11, FileFlag16);
        PutCellAttr(3, 12, FileFlag16);
        PutCellAttr(5, 13, FileFlag16);
        PutCellAttr(2, 14, FileFlag16);
        PutCellAttr(3, 15, FileFlag16);
        UserFlag51 := SetuFlag34;
        WriteAt(18, 7, YesNo(FidoFlag19));
        WriteAt(18, 8, YesNo(FidoFlag20));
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
              if FidoFlag22=2 then begin
                DrawFidoMailDial(2);
              end else begin
                DrawFidoMailDial(1);
              end;
            end else begin
              FidoMailAllocBufferDevice(FidoArea5, DialArea29Buffer[Slot93[Arg3].v]+UserBuf13Buffer[Arg3],
  UserBuf14Buffer[Arg3], 0, 1, 1);
            end;
          end else begin
            if RunNodeList3(FidoArea5, InfoFlag90View, InfoArea192, InfoArea193, FidoArea3, 0, Arg2,
  Slot44[FidoFlag13].v)<>0 then
begin
              FidoMailAllocBufferDevice(FidoArea5, InfoFlag90View, InfoArea192, 0, 0, 0);
            end;
          end;
        end else begin
          repeat
            EngFlag32 := 1;
            EngFlag31 := 0;
            EngFlag30 := 0;
            ConfFlag15 := 67;
            ConfFlag16 := 77;
            ConfFlag17 := 83;
            ConfFlag18 := 82;
            ConfFlag19 := 75;
            ConfFlag20 := 84;
            ConfFlag21 := 80;
            UIFlag21 := 65;
            ConfFlag22 := 90;
            SetuFlag11 := 69;
            UIFlag22 := 78;
            UIFlag23 := 72;
            ConfFlag23 := 76;
            ConfFlag24 := 73;
            ConfFlag25 := 88;
            SetHelpTopic('POINTSYS.HLP', '^hAlt-F7^n');                 { Select help for this screen. }
            HelpBufPtr := @ShowContextHelp;
            HelpAddr := @TimeTermEng;
            RunTermEng6(DialFlag17, DialFlag18);
            ConfFlag3 := 1;
            ConfNumCount := 19726675;
            SetuTotal := 19136598;
            ConfTotal3 := 25559429;
            ConfTotal4 := 5701921;
            for FileNum19 := 0 to 9 do begin
              ConfBuf5Buffer[FileNum19 + 10] := FileNum19 + 315;
            end;
            for FileNum19 := 0 to 9 do begin
              ConfBuf5Buffer[FileNum19 + 20] := FileNum19 + 350;
            end;
            FidoTotal2 := 25821577;
            LastKey := PickItem(1, 15, FidoFlag21, SetuFlag36, 1, 15, 0);
            HelpAddr := @GetWinPick11;
            UserFlag51 := SetuFlag34;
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
                        if TermUtilFindFile(UserArea16)<>0 then begin
                          ImpoFlag7Text := UtilFlag6View+UserArea16;
                        end else begin
                          ImpoFlag7Text := ProgFlagView+UserArea16;
                        end;
                        ReportDialogsEditor(ImpoFlag7Text);
                      end;
                      289: begin
                        FileMgrClearBuffer(1);
                      end;
                      339: begin
                        FidoMailAssignFileEntry;
                      end;
                      86: begin
                        ReportDialogsList(DialArea31);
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
                        if (Slot104[LastKey - 349].v)<>0 then begin
                          if UpperString(SetuBuf6Buffer[LastKey - 349])='@HELP' then begin
                            ShowContextHelp;
                          end else begin
                            FileFlag36 := 0;
                            FidoArea5Value := 0;
                            NodeFlag11 := 0;
                            NodeArea2Value := 0;
                            KeysFlag30 := 0;
                            if RunExternalProgram('', SetuBuf6Buffer[LastKey - 349], 0, 0, 1)<>0 then begin
                            end;
                          end;
                        end;
                      end;
                    end;
                    RunNodeList2(1);
                    LastKey := 0;
                  end else begin
                    case FidoFlag21 of
                      1: begin
                        ShowFidoMailDial;
                      end;
                      2: begin
                        RunFidoMail2;
                      end;
                      3: begin
                        FidoMailFindFileFiles;
                      end;
                      4: begin
                        FidoMailFindFileAddress;
                      end;
                      5: begin
                        FidoMailAssignFileEntry;
                        RunNodeList2(1);
                      end;
                      6: begin
                        RunFidoMail3;
                      end;
                      7: begin
                        ToggleYesNo(18, 7, FidoFlag19);
                      end;
                      8: begin
                        ToggleYesNo(18, 8, FidoFlag20);
                      end;
                      9: begin
                        RunFidoMail4;
                      end;
                      10: begin
                        ShowConfigUser(FidoFlag13);
                        DrawFidoMail;
                        RunNodeList2(1);
                      end;
                      11: begin
                        FidoMailReadBlockMessage;
                      end;
                      12: begin
                        RunFidoMail5;
                      end;
                      13: begin
                        ImpoFlag7 := 0;
                        if XferFlag8<>0 then begin
                          ImpoFlag7Text := '/BLIND';
                        end;
                        RunExternalProgram('', UserArea17+ImpoFlag7Text, 0, 0, 1);
                        ScanWinPick2;
                        RunNodeList2(1);
                      end;
                      14: begin
                        RunExternalProgram('', UserArea18, 0, 0, 1);
                        ScanWinPick2;
                        RunNodeList2(1);
                      end;
                      15: begin
                        RunExternalProgram('', UserArea19, 0, 0, 1);
                        ScanWinPick2;
                        RunNodeList2(1);
                      end;
                    end;
                    LastKey := 0;
                  end;
                end;
              end;
            end;
          until (LastKey=27) or (LastKey=65535) or (LastKey=301);
        end;
        EmsiFlag3 := 0;
        CloseWindow;
        TermEngClearBuffer;
        FlushInBuffer(EngTotal);
        freemem(FidoTotalPtr, 5250);                                    { Return the work area to the heap. }
        EngFlag32 := Val6;
        EngFlag31 := Val8;
        EngFlag30 := Val10;
      end;
    end;
  end;
end;
end.
