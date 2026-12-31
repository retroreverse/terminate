{ Modem list, texts. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit ModeList;
interface
uses TTypes;
procedure ModeListUpdate;
implementation
uses Dos, Overlay, TermCnst, TermVars, Dialogs, PhoneIO, TermUtil, TermEng, ApCom, ApTimer, WinPick, KeyInput, Windows,
  MenuFmt, StrUtil, Country, StrCase, OpCrt;
type
  TDataFields=record case byte of 0: (z: array[1..1001] of byte); 1: (p: array[1..75] of byte; v: word) end;
  TDataFields2=record case byte of 0: (z: array[1..1001] of byte); 1: (p: array[1..77] of byte; v: word) end;
  TDataFields3=record case byte of 0: (z: array[1..1001] of byte); 1: (p: array[1..79] of byte; v: byte) end;
  TDataFields4=record case byte of 0: (z: array[1..1001] of byte); 1: (p: array[1..80] of byte; v: byte) end;
  TDataFields5=record case byte of 0: (z: array[1..1001] of byte); 1: (p: array[1..874] of byte; v: word) end;
  TDataFields6=record case byte of 0: (z: array[1..1001] of byte); 1: (p: array[1..876] of byte; v: TStr16) end;
  TDataFields7=record case byte of 0: (z: array[1..1001] of byte); 1: (p: array[1..893] of byte; v: TStr4) end;
  TDataFields8=record case byte of 0: (z: array[1..1001] of byte); 1: (p: array[1..898] of byte; v: TStr50) end;
  TDataFields9=record case byte of 0: (z: array[1..1001] of byte); 1: (p: array[1..949] of byte; v: TStr30) end;
  TDataFields10=record case byte of 0: (z: array[1..1001] of byte); 1: (p: array[1..980] of byte; v: word) end;
  TDataFields11=record case byte of 0: (z: array[1..1001] of byte); 1: (p: array[1..982] of byte; v: word) end;
  TDataFields12=record case byte of 0: (z: array[1..1001] of byte); 1: (p: array[1..985] of byte; v: word) end;
  TDataFields13=record case byte of 0: (z: array[1..1001] of byte); 1: (p: array[1..987] of byte; v: word) end;
  TDataFields14=record case byte of 0: (z: array[1..1001] of byte); 1: (p: array[1..989] of byte; v: longint) end;
  TDataFields15=record case byte of 0: (z: array[1..1001] of byte); 1: (p: array[1..992] of byte; v: byte) end;
  TDataFields16=record case byte of 0: (z: array[1..1001] of byte); 1: (p: array[1..993] of byte; v: longint) end;
  TDataFields17=record case byte of 0: (z: array[1..1001] of byte); 1: (p: array[1..996] of byte; v: byte) end;
  TDataFields18=record case byte of 0: (z: array[1..1001] of byte); 1: (p: array[1..997] of byte; v: byte) end;
  TDataFields19=record case byte of 0: (z: array[1..1001] of byte); 1: (p: array[1..997] of byte; v: longint) end;
var
  ConfBuf2View: ZSet absolute ConfBuf2;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  Slot65: longint absolute RandSeed;
  EngTotalPtr: pointer absolute EngTotal;
  KeysFlag10Text: string absolute KeysFlag10;
  ImpoFlag3View: TStr30 absolute ImpoFlag3;
  Slot115: array[0..1] of record v: byte; f: array[1..20] of byte end absolute FidoBuf2;
  FidoBuf2Buffer: array[0..1] of TStr20 absolute FidoBuf2;
  Slot27: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf5;
  UserBuf5Buffer: array[0..1] of TStr189 absolute UserBuf5;
  InfoBuf11View: TStr40 absolute InfoBuf11;
  InfoFlag70View: TStr40 absolute InfoFlag70;
  Slot22: array[0..1] of record v: TByteArray8; f: array[1..182] of byte end absolute ImpoBuf;
  FidoBuf3View: TStr30 absolute FidoBuf3;
  FidoArea2File: text absolute FidoArea2;
  CallNumValue: byte absolute CallNum;
  SetuNum4Value: byte absolute SetuNum4;
  EmsiNum2View: TByteArray12 absolute EmsiNum2;
  ImpoFlag8Text: string absolute ImpoFlag8;
  UIFlag41Text: string absolute UIFlag41;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  ProgFlagView: TStr80 absolute ProgFlag;
  InfoAddrView: TCallBack absolute InfoAddr;
  UIAddr2View: TCallBack2 absolute UIAddr2;
  UIAddr3View: TCallBack3 absolute UIAddr3;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Include one character in the running CRC. }
function UpdateCrc32(CurByte: byte; CurCrc: longint): longint; inline($5B/$5A/$59/$52/$53/$31/$CB/$30/$FF/$D1/$E3/$D1/$E3/
$03/$1E/>RegINum/$8B/$07/$8B/$4F/$02/$5B/$5A/$51/$B9/$08/$00/$D1/$EA/$D1/$DB/$E2/$FA/$81/$E2/$FF/$00/$59/$31/$D8/$89/
$CB/$31/$DA);
{ Mode list update. }
procedure ModeListUpdate;
var
  Buf194: array[1..4] of byte;
  Val: byte;
  Val2: byte absolute Val;
  Total8: longint absolute Val;
  Val3: byte;
  Val4: byte absolute Val3;
  Buf195: array[1..2] of byte;
  Val5: byte;
  Total9: longint absolute Val5;
  Val6: byte;
  Val7: byte absolute Val6;
  Buf196: array[1..168] of byte;
  Val8: byte;
  Buf197: array[0..1] of byte absolute Val8;
  Val9: byte absolute Val8;
  Temp: string absolute Val8;
  Temp2: TStr50 absolute Val8;
  Buf198: array[1..51] of byte;
  Val10: byte absolute Buf198;
  Temp3: string absolute Buf198;
  Temp4: TStr50 absolute Buf198;
  Buf199: array[1..50] of byte;
  Val11: byte;
  Val12: byte absolute Val11;
  Temp5: string absolute Val11;
  Temp6: TStr50 absolute Val11;
  Buf200: array[1..51] of byte;
  Val13: byte absolute Buf200;
  Temp7: string absolute Buf200;
  Temp8: TStr50 absolute Buf200;
  Buf201: array[1..50] of byte;
  Val14: byte;
  Val15: byte absolute Val14;
  Temp9: string absolute Val14;
  Temp10: TStr50 absolute Val14;
  Buf202: array[1..533] of byte;
  Val16: byte absolute Buf202;
  Buf203: array[1..6] of byte;
  Val17: byte absolute Buf203;
  Buf204: array[1..80] of byte;
  Val18: byte absolute Buf204;
  Temp11: TByteArray1001 absolute Buf204;
  Buf205: array[1..128] of byte;
  Temp12: file absolute Buf205;
  Temp13: FByte absolute Buf205;
  Buf206: array[1..4] of byte;
  Val19: byte;
  Temp14: string absolute Val19;
  Temp15: TStr4 absolute Val19;
  Buf207: array[1..5] of byte;
  Temp16: string absolute Buf207;
  Temp17: TStr4 absolute Buf207;
  Buf208: array[1..4] of byte;
  Val20: byte;
  Temp18: string absolute Val20;
  Temp19: TStr4 absolute Val20;
  Val21: byte;
  Buf209: array[1..2] of byte;
  Val22: byte;
  Val23: byte absolute Val22;
  Val24: byte;
  Val25: byte absolute Val24;
  Temp20: string absolute Val24;
  Temp21: TStr4 absolute Val24;
  Buf210: array[1..2] of byte;
  Val26: byte;
  Val27: byte absolute Val26;
  Temp22: TStr2 absolute Val26;
  Buf211: array[1..3] of byte;
  Val28: byte absolute Buf211;
  Temp23: TStr2 absolute Buf211;
  Buf212: array[1..52] of byte;
  Val29: byte absolute Buf212;
  Temp24: string absolute Buf212;
  Temp25: TStr50 absolute Buf212;
  Buf213: array[1..46] of byte;
  Temp26: TStr45 absolute Buf213;
  Buf214: array[1..6] of byte;
  Val30: byte absolute Buf214;
  Temp27: TStr5 absolute Buf214;
  Buf215: array[1..4] of byte;
  Temp28: TStr2 absolute Buf215;
  Buf216: array[1..80] of byte;
  Temp29: TStr79 absolute Buf216;
  Val31: byte;
  Val32: byte absolute Val31;
  Val33: byte;
  Val34: byte absolute Val33;
  Val35: byte;
  Val36: byte absolute Val35;
  { Report mode list. }
  procedure ReportModeList;
  begin
    ShowErrorMessage('This space still available for your favourite program!', 1);
  end;
  { Window for Coming soon. }
  procedure ShowModeList;
  begin
    OpenWindow(CentreCol - 37, 10, CentreCol + 37, 14, TranFlag4, TranFlag4, 3, 1, TranFlag4 or 128, ' Coming soon ');
    UserFlag50 := TranFlag5;
    WriteAt(2, 2, 'Negotiations have not yet been completed with this author...');
    ReadKeyCode;
    CloseWindow;
    LastKey := 0;
  end;
  { Allocate the work area. }
  procedure ModeListWriteBlockError;
  var
    Buf217: array[1..4] of byte;
    Total10: longint absolute Buf217;
    Addr: pointer absolute Buf217;
    Val37: byte;
    Val38: byte absolute Val37;
    Buf218: array[1..129] of byte;
    Temp30: file absolute Buf218;
    Val39: byte;
    Val40: byte absolute Val39;
    Val41: byte;
    Val42: byte absolute Val41;
    Buf219: array[1..4] of byte;
    Total11: longint absolute Buf219;
    Buf220: array[1..4] of byte;
    Total12: longint absolute Buf220;
    Buf221: array[1..2] of byte;
    Val43: byte absolute Buf221;
    Num6: word absolute Buf221;
    Buf222: array[1..4] of byte;
    Total13: longint absolute Buf222;
    Buf223: array[1..4] of byte;
    Val44: byte absolute Buf223;
    Total14: longint absolute Buf223;
    Buf224: array[1..516] of byte;
    Buf225: array[1..2] of byte absolute Buf224;
    Val45: byte absolute Buf224;
    Buf226: array[1..2] of byte;
    Num7: word absolute Buf226;
    Buf227: array[1..2] of byte;
    Num8: word absolute Buf227;
    Buf228: array[1..2] of byte;
    Num9: word absolute Buf228;
    Buf229: array[1..4] of byte;
    Val46: byte absolute Buf229;
    Total15: longint absolute Buf229; label Branch, Branch2, Branch3;
  begin
    WriteColourAt(13, 25, 15, '    ');
    UserFlag50 := 112;
    write(output, #13' Receiving PROFESSIONAL keyfile'#13#10' ');
    getmem(Addr, 8192);                                                 { Allocate the work area. }
    fillchar(Addr^, 8192, 0);
    Val38 := 0;
    Val42 := 0;
    Branch: ;
    Num7 := 0;
    StartClock(2);
    fillchar(Val43, 6, 0);
    repeat
      if UIAddr3View(EngTotal)<>0 then begin
        InfoAddrView(EngTotal, @Val40);
        mem[sseg: ofs(Val43) + Num7] := Val40;
        inc(Num7);
      end;
    until (Num7=6) or (ElapsedSecs(2)>15) or (GetApCom3(EngTotal)=0);
    Total11 := -1;
    for Num7 := 0 to 1 do begin
      Total11 := UpdateCrc32(mem[sseg: ofs(Val43) + Num7], Total11);
    end;
    if Total11<>Total12 then begin
      if Val42>5 then begin
        inc(Val42);
        writeln(output, ' Too many retries');
        goto Branch3;
      end;
      write(output, #13#10' CRC error in header, retrying'#13#10' ');
      UIAddr2View(EngTotal, 83);
      WaitTicks(100);
      FlushInBuffer(EngTotal);
      goto Branch;
    end;
    UIAddr2View(EngTotal, 81);
    Val38 := 0;
    Branch2: ;
    StartClock(2);                                                      { Mark the start of the interval. }
    fillchar(Val45, 516, 0);
    Num8 := (Val38 * 512) + 1;
    Num9 := 512;
    if (Num8 + Num9)>Num6 then begin
      Num9 := (Num6 - Num8) + 1;
    end;
    write(output, chr(219));
    Num7 := 0;
    repeat
      if UIAddr3View(EngTotal)<>0 then begin
        InfoAddrView(EngTotal, @Val40);
        inc(Num7);
        Buf225[Num7] := Val40;
      end;
    until ((Num9 + 4)=Num7) or (ElapsedSecs(2)>30) or (GetApCom3(EngTotal)=0);
    if ElapsedSecs(2)>30 then begin
      UIAddr2View(EngTotal, 126);
      goto Branch2;
    end;
    if GetApCom3(EngTotal)=0 then begin
      writeln(output, #13#10#10' Carrier lost, check modem config. and disable diskcaches before retrying!');
      writeln(output, ' Your card will not be debited.');
    end else begin
      Total11 := -1;
      for Num7 := 1 to Num9 do begin
        Total11 := UpdateCrc32(Buf225[Num7], Total11);
      end;
      move(Buf225[Num9 + 1], Val46, 4);
      if Total11<>Total15 then begin
        write(output, #13#10' Error in block, retrying...'#13#10' ');
        UIAddr2View(EngTotal, 126);
        WaitTicks(100);
        FlushInBuffer(EngTotal);
        goto Branch2;
      end;
      move(Val45, POctetAt0(Total10)^[(Val38 * 512) + 1], Num9);
      inc(Val38);
      UIAddr2View(EngTotal, 88);
      if Val38<=(Num6 div 512) then begin
        goto Branch2;
      end;
      Val42 := 0;
      Num7 := 0;
      StartClock(2);                                                    { Mark the start of the interval. }
      fillchar(Val44, 8, 0);
      repeat
        if UIAddr3View(EngTotal)<>0 then begin
          InfoAddrView(EngTotal, @Val40);
          mem[sseg: ofs(Val44) + Num7] := Val40;
          inc(Num7);
        end;
      until (Num7=8) or (ElapsedSecs(2)>10) or (GetApCom3(EngTotal)=0);
      Total11 := -1;
      for Num7 := 0 to 3 do begin
        Total11 := UpdateCrc32(mem[sseg: ofs(Val44) + Num7], Total11);
      end;
      if Total11<>Total13 then begin
        inc(Val42);
        if Val42>7 then begin
          writeln(output, ' Error receiving, aborting');
          goto Branch3;
        end;
        UIAddr2View(EngTotal, 89);
        WaitTicks(50);
        goto Branch;
      end;
      UIAddr2View(EngTotal, 69);
      Slot65 := Total14;
      for Num7 := 1 to Num6 do begin
        POctetAt0(Total10)^[Num7] := (POctetAt0(Total10)^[Num7]) xor random(256);
      end;
      writeln(output, #13#10' Received keyfile succesfully');
      Val32 := 1;
      assign(Temp30, ModeArea13+GetStrUtil14('4Á;≈'#22'Kdπò'#26#14'ê', 24542, -1161939065));
      rewrite(Temp30, 1);
      blockwrite(Temp30, Addr^, Num6, Num7);                            { Write the buffered data. }
      close(Temp30);
      FidoNum3 := ioresult;
      assign(Temp30, ProgFlagView+GetStrUtil14('4Á;≈'#22'Kdπò'#26#14'ê', 24542, -1161939065));
      rewrite(Temp30, 1);
      blockwrite(Temp30, Addr^, Num6, Num7);
      close(Temp30);
      FidoNum3 := ioresult;
    end;
    Branch3: ;
    freemem(Addr, 8192);
  end;
  { Allocate the work area. }
  procedure ModeListReadBlockKey;
  var
    Buf217: array[1..4] of byte;
    Addr: pointer absolute Buf217;
    Buf230: array[1..128] of byte;
    Temp31: file absolute Buf230;
    Buf218: array[1..2] of byte;
    Num10: word absolute Buf218;
  begin
    getmem(Addr, 8192);
    assign(Temp31, ProgFlagView+GetStrUtil14('4Á;≈'#22'Kdπò'#26#14'ê', 24542, -1161939065));
    reset(Temp31, 1);
    blockread(Temp31, Addr^, 8192, Num10);
    close(Temp31);
    FidoNum3 := ioresult;
    CallNum := ShowDialogs2('Insert a blank formatted floppy for backup purposes', 'Copy TERMINAT.KEY to A:',
'Copy TERMINAT.KEY to B:', 'Make backup of TERMINAT.KEY later', 3, 1);
    if CallNum<>3 then begin
      if CallNum=1 then begin
        ImpoFlag8Text := 'A';
      end else begin
        ImpoFlag8Text := 'B';
      end;
      assign(Temp31, ImpoFlag8Text+':\TERMINAT.KEY');
      FidoFlag25 := 0;
      repeat
        rewrite(Temp31, 1);
        blockwrite(Temp31, Addr^, Num10, CallNum);                      { Write the buffered data. }
        close(Temp31);
        findfirst(ImpoFlag8Text+':\TERMINAT.KEY', 32, SearchRec(ConfBuf9View));
        if (ioresult<>0) or (DosStatus<>0) or (CallNum<>NodeTotal2) then begin
          FidoFlag25 := byte(ConfirmChoice('Disk error, try again ?', 1, 1)=0);
        end else begin
          FidoFlag25 := 1;
        end;
      until FidoFlag25<>0;
    end else begin
      TimeTermUtil4('PLEASE REMEMBER TO MAKE THE BACKUP AT ONCE', 50, 1);
      while ConfirmChoice('WILL YOU MAKE THE BACKUP OF TERMINAT.KEY NOW ?', 0, 0)=0 do begin
        ShowErrorMessage('PLEASE YOU MUST REALLY SAVE YOUR INVESTMENT!', 1);
      end;
    end;
    freemem(Addr, 8192);
  end;
  { Start the directory search. }
  procedure ModeListFindFile;
  var
    Buf231: array[1..256] of byte;
    Temp32: text absolute Buf231;
    Buf232: array[1..2] of byte;
    Num11: word absolute Buf232;
    Buf233: array[1..14] of byte;
    Temp33: string absolute Buf233;
    Buf234: array[1..30] of byte;
    Temp34: TByteArray43 absolute Buf234;
    Buf235: array[1..256] of byte;
    Buf236: array[0..1] of byte absolute Buf235;
    Val47: byte absolute Buf235;
    Temp35: string absolute Buf235;
    Val48: byte;
    Val49: byte absolute Val48;
  begin
    ModeTotal := 0;
    assign(Temp32, GetStrUtil14(#31'áEIÕN˚–ú'#16'`¢à', 17026, -1161939454));
    reset(Temp32);
    Num11 := ioresult;
    if Num11<>0 then begin
      findfirst(GetStrUtil14('’(Z”$N'#31'v≥&‘', 25811, -1161937659), 32, SearchRec(Temp34));
      if DosStatus=0 then begin
        assign(Temp32, 'C:\'+Temp33);
        reset(Temp32);
        Num11 := ioresult;
      end;
      if Num11<>0 then begin
        assign(Temp32, GetStrUtil14('™øÒGVÁÛ∞Õö™'#29#17'∑R', 55943, -1161950770));
        reset(Temp32);
        Num11 := ioresult;
      end;
    end;
    if Num11=0 then begin
      ModeTotal := -1;
      while (byte(eof(Temp32)))=0 do begin
        readln(Temp32, Temp35);
        for Val49 := 1 to Val47 do begin
          ModeTotal := UpdateCrc32(Buf236[Val49], ModeTotal);
        end;
      end;
      close(Temp32);
      Num11 := ioresult;
    end;
  end;
  { Run mode list. }
  procedure RunModeList(Temp36: TByteArray1001);
  var
    Val50: byte;
    Val51: byte absolute Val50;
    Buf237: array[1..3] of byte;
    Num12: word absolute Buf237;
    Val52: byte;
    Val53: byte absolute Val52;
    { Mark the start of the interval. }
    procedure ShowModeListDial;
    label Branch4, Branch5, Branch6, Branch7;
    begin
      UserFlag50 := 112;
      StartClock(2);
      while ElapsedSecs(2)<3 do begin
        if TermEngCopyData(ImpoFlag6)<>0 then begin
          write(output, chr(ImpoFlag6));
        end;
      end;
      StartClock(2);
      TermEngClearBuffer;
      while (pos(#12'*RRI*'#13, KeysFlag10Text)=0) and (ElapsedSecs(2)<15) and (LastKey<>27) and (GetApCom3(EngTotal)<>0)
do begin
        if KeyReady<>0 then begin
          LastKey := ReadKeyCode;
        end;
        if TermEngCopyData(ImpoFlag6)<>0 then begin
          write(output, chr(ImpoFlag6));
        end else begin
          UIAddr2View(EngTotal, 42);
          WaitTicks(50);
        end;
        if ElapsedSecs(2)>2 then begin
          WriteColourAt(13, 25, 15, NumberField(15 - ElapsedSecs(2), 4));
        end;
        UserFlag50 := 112;
      end;
      if pos(#12'*RRI*'#13, KeysFlag10Text)=0 then begin
        writeln(output, ' An error occured in the transfer, you were not charged for anything');
      end else begin
        TDataFields10(Temp36).v := InfoNum7;
        TDataFields8(Temp36).v := Temp24;
        TDataFields6(Temp36).v := Temp20+Temp18+Temp16+Temp14;
        TDataFields7(Temp36).v := Temp23+Temp22;
        TDataFields11(Temp36).v := StarFlag5;
        TDataFields9(Temp36).v := FidoBuf3View;
        TDataFields13(Temp36).v := dosversion;
        TDataFields12(Temp36).v := InfoNum4;
        TDataFields14(Temp36).v := ModeTotal;
        TDataFields3(Temp36).v := CpuPPosn + 1;
        if (TDataFields3(Temp36).v)>25 then begin
          TDataFields3(Temp36).v := 0;
        end;
        TDataFields5(Temp36).v := StarNum;
        TDataFields2(Temp36).v := MenuFmtReadTime4;
        TDataFields(Temp36).v := IemsNum;
        randomize;
        TDataFields19(Temp36).v := random(30000);
        TDataFields16(Temp36).v := -1;
        for CallNum := ofs(TDataFields4(Temp36).v) to ofs(TDataFields15(Temp36).v) do begin
          TDataFields16(Temp36).v := UpdateCrc32(mem[seg(TDataFields18(Temp36).v): CallNum], TDataFields16(Temp36).v);
        end;
        Slot65 := TDataFields19(Temp36).v;
        for CallNum := ofs(TDataFields4(Temp36).v) to ofs(TDataFields17(Temp36).v) do begin
          mem[seg(TDataFields18(Temp36).v): CallNum] := (mem[seg(TDataFields18(Temp36).v): CallNum]) xor random(256);
        end;
        Slot65 := 578345345;
        for CallNum := 0 to 1000 do begin
          mem[seg(TDataFields18(Temp36).v): ofs(Temp36) + CallNum] := (mem[seg(TDataFields18(Temp36).v): ofs(Temp36) +
  CallNum]) xor
RunStrUtil(256);
        end;
        Branch4: ;
        writeln(output, ' Sending information');
        WaitTicks(50);
        UIAddr2View(EngTotal, 33);
        for CallNum := 0 to 1000 do begin
          UIAddr2View(EngTotal, mem[seg(TDataFields18(Temp36).v): ofs(Temp36) + CallNum]);
          Delay(1);
        end;
        StartClock(2);                                                  { Mark the start of the interval. }
        TermEngClearBuffer;
        repeat
          if TermEngCopyData(ImpoFlag6)<>0 then begin
            if pos(#12'*WCA*'#13, KeysFlag10Text)<>0 then begin
              goto Branch5;
            end else begin
              if pos(#12'*RRI*'#13, KeysFlag10Text)<>0 then begin
                writeln(output, ' Resending information');
                goto Branch4;
              end;
            end;
          end;
          WriteColourAt(13, 25, 15, NumberField(30 - ElapsedSecs(2), 4));
          UserFlag50 := 112;
        until (ElapsedSecs(2)>30) or (LastKey=27) or (GetApCom3(EngTotal)=0);
        if LastKey=27 then begin
          writeln(output, ' ESC was pressed, aborting');
        end else begin
          if ElapsedSecs(2)>30 then begin
            writeln(output, ' Timeout, aborting');
          end else begin
            if GetApCom3(EngTotal)=0 then begin
              writeln(output, ' Carrier lost');
            end;
          end;
        end;
        goto Branch7;
        Branch5: ;
        WriteColourAt(13, 25, 15, '    ');
        UserFlag50 := 112;
        StartClock(2);                                                  { Mark the start of the interval. }
        TermEngClearBuffer;
        RunWindows3;
        ImpoFlag6 := 0;
        repeat
          if (TermEngCopyData(ImpoFlag6)<>0) and (ImpoFlag6<>250) then begin
            if pos(#12'*TKF*'#13, KeysFlag10Text)<>0 then begin
              goto Branch6;
            end else begin
              if pos(#12'*GUI*'#13, KeysFlag10Text)<>0 then begin
                TermEngClearBuffer;
                for CallNum := 1 to 10 do begin
                  if Slot27[CallNum].v<>0 then begin
                    PutString(EngTotalPtr, PadRight(UserBuf5Buffer[CallNum], 31)+FormatTermUtil3(Slot22[CallNum].v)+
#13#10);
                  end;
                end;
                PutString(EngTotalPtr, InfoFlag70View+#13#10);
                PutString(EngTotalPtr, InfoBuf11View+#13#10);
                PutString(EngTotalPtr, LongStr(InfoNum7)+', '+GetCountry5(InfoNum7)+#13#10);
              end else begin
                write(output, chr(ImpoFlag6));
              end;
            end;
          end;
          if KeyReady<>0 then begin
            LastKey := ReadKeyCode;
            PutString(EngTotalPtr, chr(WinPFlag9));
          end;
          WriteColourAt(13, 25, 15, NumberField(480 - ElapsedSecs(2), 4));
          UserFlag50 := 112;
        until (ElapsedSecs(2)>480) or (GetApCom3(EngTotal)=0) or (ImpoFlag6=250);
        WriteColourAt(13, 25, 15, '    ');
        UserFlag50 := 112;
        RunWindows4;
        if LastKey=27 then begin
          writeln(output, #13#10' ESC was pressed, aborting');
        end else begin
          if ElapsedSecs(2)>300 then begin
            writeln(output, #13#10' Timeout, aborting');
          end else begin
            if GetApCom3(EngTotal)=0 then begin
              writeln(output, #13#10' Carrier lost');
            end;
          end;
        end;
        goto Branch7;
        Branch6: ;
        FlushInBuffer(EngTotal);
        ModeListWriteBlockError;
        StartClock(2);                                                  { Mark the start of the interval. }
        repeat
          while (TermEngCopyData(ImpoFlag6)<>0) and (ImpoFlag6<>250) do begin
            write(output, chr(ImpoFlag6));
          end;
        until (ElapsedSecs(2)>3) or (ImpoFlag6=250);
      end;
      Branch7: ;
      Slot65 := 578345345;
      for CallNum := 0 to 1000 do begin
        mem[seg(TDataFields18(Temp36).v): ofs(Temp36) + CallNum] := (mem[seg(TDataFields18(Temp36).v): ofs(Temp36) +
  CallNum]) xor RunStrUtil(
256);
      end;
      Slot65 := TDataFields19(Temp36).v;
      for CallNum := ofs(TDataFields4(Temp36).v) to ofs(TDataFields17(Temp36).v) do begin
        mem[seg(TDataFields18(Temp36).v): CallNum] := (mem[seg(TDataFields18(Temp36).v): CallNum]) xor random(256);
      end;
      StartClock(2);
      repeat
        if KeyReady<>0 then begin
          LastKey := ReadKeyCode;
        end;
        while (ImpoFlag6<>250) and (TermEngCopyData(ImpoFlag6)<>0) do begin
          write(output, chr(ImpoFlag6));
          StartClock(2);
        end;
      until (ElapsedSecs(2)>2) or (LastKey=27) or (ImpoFlag6=250);
      ReportDialogsCarrier2(1);
      if Val32<>0 then begin
        ModeListReadBlockKey;
        HostFlag7 := 1;
      end;
    end;
  begin
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, ConfFlag30, UserFlag9, 3, 0, 7, '');
    WriteAt(2, 2, 'You are about to dial the Electronic Regsite so make sure this string is');
    WriteAt(2, 3, 'correct:                                                        171-394 1220');
    WriteAt(2, 4, '                          '#24'                              '#24'    '#24'       '#24);
    WriteAt(2, 5, 'Any special prefix ƒƒƒƒƒƒƒŸ                              ≥    ≥       ≥');
    WriteAt(2, 6, '(eg 9, for outside line)                                 ≥    ≥       ≥');
    WriteAt(2, 7, '                                                         ≥    ≥       ≥');
    WriteAt(2, 8, ' The numbers you need to call internationally: ƒƒƒƒƒƒƒƒƒƒŸ    ≥       ≥');
    WriteAt(2, 9, ' (eg: 011 in N.America, 00 in Germany, 00 in Denmark)         ≥       ≥');
    WriteAt(2, 10, ' If you are already in Britain, blank this entry...           ≥       ≥');
    WriteAt(2, 11, '                                                              ≥       ≥');
    WriteAt(2, 12, '  The country code for Great Britain - always 44              ≥       ≥');
    WriteAt(2, 13, '  (- unless you''re in Britain, when you should substitute 0)  Ÿ       ≥');
    WriteAt(2, 14, '                                                                      ≥');
    WriteAt(2, 15, '            The Electronic Regsite (T-Regs) data number: 171-394 1220 Ÿ');
    WriteAt(2, 18, 'Current dial string');
    WriteColourAt(10, 21, SetuFlag10, '(British ringing tone is strange! So use X1 in dialstring)');
    CallNum := ShowDialogs2('Select dial prefix', 'ATX1M1L3DT', 'ATX1M1L3DP', 'ATX1DT', 1, 1);
    case CallNum of
      1: begin
        Temp26 := 'ATX1M1L3DT';
      end;
      2: begin
        Temp26 := 'ATX1M1L3DP';
      end;
      3: begin
        Temp26 := ImpoFlag3View;
      end;
    end;
    if pos('X1', Temp26)=0 then begin
      ShowErrorMessage('Remember to use X1 if you get a busy response', 1);
    end;
    if InfoNum7=44 then begin
      Val30 := 0;
      Temp28 := '0';
    end else begin
      Temp27 := GetCountry6(InfoNum7);
      Temp28 := '44';
    end;
    UserFlag50 := SetuFlag10;
    WriteAt(11, 3, PadRight(Temp26, 44));
    WriteAt(57, 3, PadRight(Temp27, 4));
    WriteAt(63, 3, PadRight(Temp28, 2));
    LastKey := 0;
    ModeFlag := 1;
    Val51 := 0;
    repeat
      case Val51 of
        1: begin
          LastKey := GetTermEng3(11, 3, 45, Temp26);
        end;
        2: begin
          LastKey := GetTermEng3(57, 3, 5, Temp27);
        end;
        3: begin
          LastKey := GetTermEng3(63, 3, 2, Temp28);
        end;
      end;
      if pos('4114', Temp26)<>0 then begin
        Temp26 := 'ATDT';
      end;
      if LastKey=315 then begin
        ReportDialogsList('REGISTER\ELECTRON.REG', 0);
        LastKey := 0;
      end;
      Temp29 := Temp26+Temp27+Temp28+GetStrUtil14('å|w'#9'æ'#11'‚¨_q', 40095, -1161937996)+ModeArea;
      UserFlag50 := FileFlag14;
      WriteAt(2, 19, PadRight(copy(Temp29, 1, 77), 77));
      UserFlag50 := SetuFlag10;
      if Val51=0 then begin
        Val51 := 1;
      end else begin
        if (Val51=3) and (LastKey=13) then begin
          if ConfirmChoice('Is the dial string correct ?', 0, 1)<>0 then begin
            LastKey := 65535;
          end else begin
            if LastKey<>27 then begin
              LastKey := 0;
            end;
          end;
        end;
        if (LastKey=328) or (LastKey=271) then begin
          dec(Val51);
        end else begin
          if (LastKey=336) or (LastKey=9) or (LastKey=13) then begin
            inc(Val51);
          end;
        end;
        if Val51>3 then begin
          Val51 := 1;
        end else begin
          if Val51<1 then begin
            Val51 := 3;
          end;
        end;
      end;
      if (LastKey=65535) and (GetApCom3(EngTotal)<>0) then begin
        ShowErrorMessage('Carrier was high, hanging up', 1);
        ReportDialogsCarrier2(0);
      end;
      if (LastKey=65535) and (GetApCom3(EngTotal)=0) and (ConfirmChoice(
'Continue and unlock the PROFESSIONAL features of Terminate ?', 0, 1)<>0) then begin
        OpenWindow(1, 1, 80, 25, 112, 112, 0, 0, 112, '');              { Save the screen for the dialogue. }
        SetWindow(1, 1, 80, 24);
        UserFlag50 := 7;
        WriteAt(1, 25, PadRight(' Timeout in', 80));
        UserFlag50 := 112;
        writeln(output, ' Dialing T-Regs');
        TermEngClearBuffer;
        FlushInBuffer(EngTotal);
        WaitTicks(50);
        Val32 := 0;
        writeln(output, ' ƒ Modem ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ');
        write(output, chr(32));
        ImpoFlag8Text := Temp29;
        repeat
          CallNum := pos(GetStrUtil14('£v'#24, 48297, -1161941420), ImpoFlag8Text);
          if CallNum<>0 then begin
            delete(ImpoFlag8Text, CallNum, 3);
          end;
        until CallNum=0;
        UpperTermEngDial(ImpoFlag8Text, 0);
        WaitTicks(50);
        Num12 := 60;
        Val53 := 0;
        StartClock(8);
        while (Num12>ElapsedSecs(8)) and (Val53=0) and (LastKey<>27) and (GetApCom3(EngTotal)=0) do begin
          if KeyReady<>0 then begin
            LastKey := GetWinPick10(ReadKeyCode);
            case LastKey of
              65, 97: begin
                if Num12<300 then begin
                  inc(Num12, 15);
                end;
                LastKey := 0;
              end;
            end;
          end;
          WriteColourAt(13, 25, 15, NumberField(Num12 - ElapsedSecs(8), 4));
          UserFlag50 := 112;
          if (GetApCom3(EngTotal)=0) and (UIAddr3View(EngTotal)<>0) then begin
            UserFlag50 := 112;
            StartClock(7);                                              { Mark the start of the interval. }
            while (UIAddr3View(EngTotal)<>0) and (ElapsedSecs(7)<2) and (KeyReady=0) do begin
              UserFlag50 := 112;
              while TermEngCopyData(HostFlag39)<>0 do begin
                if HostFlag39<>10 then begin
                  write(output, chr(HostFlag39));
                end else begin
                  write(output, #10' ');
                end;
              end;
              WaitTicks(1);
            end;
            for CallNum := 1 to 4 do begin
              if (Slot115[CallNum].v<>0) and ((pos(FidoBuf2Buffer[CallNum], UpperText(KeysFlag10Text)))<>0) then begin
                Val53 := CallNumValue;
                ShowErrorMessage(FidoBuf2Buffer[Val53], 1);
                LastKey := 4095;
              end;
            end;
          end;
        end;
        writeln(output);
        writeln(output, ' ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ');
        WriteColourAt(13, 25, 15, '    ');
        UserFlag50 := 112;
        if GetApCom3(EngTotal)=0 then begin
          ReportDialogsCarrier2(0);
          writeln(output, #10' The connection could not be established, please try later.');
          writeln(output, ' (Remember that most phonecompanies do not charge for BUSY calls)'#10);
          writeln(output, ' If your modem does not connect, try to lock the baudrate to 2400 baud.');
          writeln(output, #10' Dial prefix examples (look in your manual): '#10);
          writeln(output, ' USRobotics Sportster : AT&N3DT');
          writeln(output, ' ZyXEL E+             : AT&N14DT'#10);
          writeln(output, ' If you still cannot connect, contact your local registration site.'#10);
          writeln(output, ' You can be absolutely sure that nothing was charged to your card');
          writeln(output, ' if the keyfile transfer failed.');
        end else begin
          WriteColourAt(55, 25, 15, 'Connection established');
          UserFlag50 := 112;
          ShowModeListDial;
        end;
        writeln(output, #13#10' Press any key');
        WriteColourAt(1, 25, 15, RepeatChar(32, 80));
        UserFlag50 := 112;
        ReadKeyCode;
        LastKey := 0;
        CloseWindow;
      end;
    until (LastKey=27) or (LastKey>=65534) or (HostFlag7<>0);
    ModeFlag := 0;
    CloseWindow;
    if LastKey<>65534 then begin
      LastKey := 0;
    end;
  end;
  { Mode list update. }
  procedure ModeListUpdate2;
  var
    Val54: byte;
    Val55: byte absolute Val54;
    Val56: byte;
    Val57: byte absolute Val56;
    Buf238: array[1..6] of byte;
    Num13: word absolute Buf238;
    Buf239: array[1..2] of byte;
    Num14: word absolute Buf239;
    Buf240: array[1..2] of byte;
    Num15: word absolute Buf240;
    Buf241: array[1..2] of byte;
    Num16: word absolute Buf241;
    { Mode list update. }
    procedure ModeListUpdate3;
    begin
      Val55 := 6;
      TimeTermUtil4('Please enter the card number exactly as it appears on your card', 30, 1);
    end;
    { Read the system date. }
    procedure ModeListWriteBlockNumber;
    var
      Buf242: array[1..2] of byte;
      Num17: word absolute Buf242;
      Buf243: array[1..4] of byte;
      Temp37: TStr2 absolute Buf243;
    begin
      if (Val28=0) or (Val27=0) then begin
        exit;
      end;
      Num17 := LeadingNumber(Temp23);
      if (Num17<1) or (Num17>12) then begin
        TimeTermUtil4('Date of expiry must be in form MM/YY !', 40, 1);
        Val28 := 0;
        WriteAt(68, 18, '  ');
        exit;
      end else begin
        Temp23 := ZeroPad(Num17, 2);
        WriteAt(68, 18, Temp23);
      end;
      getdate(Num16, Num15, Num14, Num13);
      if LeadingNumber(Temp22)<10 then begin
        Temp37 := '20';
      end else begin
        Temp37 := '19';
      end;
      Num17 := LeadingNumber(Temp37+Temp22);
      if (Num17<1994) or (Num17>2002) then begin
        TimeTermUtil4('Invalid expiry date', 40, 1);
        Val27 := 0;
        WriteAt(71, 18, '  ');
        exit;
      end else begin
        Temp22 := copy(ZeroPad(Num17, 4), 3, 2);
        WriteAt(71, 18, Temp22);
      end;
      if (Num16>=LeadingNumber(Temp37+Temp22)) and (Num15>LeadingNumber(Temp23)) then begin
        TimeTermUtil4('Your card has expired, please contact your bank', 40, 1);
        Val28 := 0;
        WriteAt(68, 18, '  ');
        Val27 := 0;
        WriteAt(71, 18, '  ');
        exit;
      end;
    end;
  begin
    if (maxavail<16384) and (FidoFlag27<>0) then begin
      PhoneIOWriteBlockPhonebook(0);
    end;
    if maxavail<16384 then begin
      ShowErrorMessage('Need more memory', 1);
      exit;
    end;
    Val57 := 0;
    assign(ImpoArea5, ModeArea13+'WRITETST.TER');
    rewrite(ImpoArea5, 1);
    if ioresult=0 then begin
      blockwrite(ImpoArea5, mem[0: 0], 10000, CallNum);                 { Write the buffered data. }
      if (CallNum=10000) and (ioresult=0) then begin
        Val57 := 1;
      end else begin
        ShowErrorMessage('Need more diskspace in '+ModeArea13, 1);
      end;
      close(ImpoArea5);
      erase(ImpoArea5);
      FidoNum3 := ioresult;
    end else begin
      ShowErrorMessage('Could not write in '+ModeArea13, 1);
    end;
    if Val57<>0 then begin
      OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, 112, 112, 3, 0, 7, '');
      WriteAt(8, 2, '-=>   T E R M I N A T E    R E G I S T R A T I O N   F O R M   <=-');
      WriteAt(2, 4, 'If you like Terminate, you will like the PROFESSIONAL version even better.');
      WriteAt(2, 5, 'Please make sure all the following information is EXACTLY correct and');
      WriteAt(2, 6, 'COMPLETE:');
      WriteAt(26, 8, #24' Users Name (this MUST be the card holders name)');
      WriteAt(26, 10, #24' Address known to Card Company');
      WriteAt(26, 12, #24' City and ZIP (or POST TOWN)');
      WriteAt(26, 14, #24' Country (or county POSTCODE)');
      WriteAt(26, 16, #24' VOICE, FAX Phone Numbers, daytime and evening');
      WriteAt(2, 18, 'Please debit my Credit Card Number:');
      ColourRect(38, 18, 41, 18, 7);
      ColourRect(43, 18, 46, 18, 7);
      ColourRect(48, 18, 51, 18, 7);
      ColourRect(53, 18, 56, 18, 7);
      WriteAt(59, 18, 'Expires:   /');
      ColourRect(68, 18, 72, 18, 7);
      WriteAt(2, 19, 'the amount of twenty nine pounds sterling (ú29)');
      WriteAt(15, 21, 'Signature:');
      ColourRect(26, 21, 75, 21, 7);
      WriteAt(15, 22, 'Hitting ENTER after signing will start the transaction...');
      WriteAt(50, 24, ' F1 to view ELECTRON.REG ');
      assign(Temp12, GetStrUtil14('X¿H‰Õ”I0J´Ö˘', 79760, -1161949895));
      reset(Temp12, 1001);
      read(Temp13, Val18);
      close(Temp12);
      if ioresult<>0 then begin
        fillchar(Val18, 1001, 0);
      end else begin
        Slot65 := Total8;
        for CallNum := ofs(Val17) to ofs(Val4) do begin
          mem[seg(Val2): CallNum] := (mem[seg(Val2): CallNum]) xor random(256);
        end;
        CallTotal3 := -1;
        for CallNum := ofs(Val17) to ofs(Val7) do begin
          CallTotal3 := UpdateCrc32(mem[seg(Val2): CallNum], CallTotal3);
        end;
        if (CallTotal3<>Total9) or (Val16<>0) then begin
          fillchar(Val18, 1001, 0);
          ShowErrorMessage('Error in TERMINAT.DAT', 1);
          CloseWindow;
          exit;
        end;
      end;
      ColourRect(26, 7, 75, 7, 7);
      ColourRect(26, 9, 75, 9, 7);
      ColourRect(26, 11, 75, 11, 7);
      ColourRect(26, 13, 75, 13, 7);
      ColourRect(26, 15, 75, 15, 7);
      UserFlag50 := 7;
      WriteAt(26, 7, PadRight(Temp9, 50));
      WriteAt(26, 9, PadRight(Temp7, 50));
      WriteAt(26, 11, PadRight(Temp5, 50));
      WriteAt(26, 13, PadRight(Temp3, 50));
      WriteAt(26, 15, PadRight(Temp, 50));
      fillchar(Val25, 20, 0);
      fillchar(Temp23, 6, 0);
      Val29 := 0;
      LastKey := 0;
      Val55 := 1;
      repeat
        ModeFlag := 1;
        case Val55 of
          1: begin
            LastKey := RunWinPick4(26, 7, 7, 112, 50, Temp10, ConfBuf2View);
          end;
          2: begin
            LastKey := RunWinPick4(26, 9, 7, 112, 50, Temp8, ConfBuf2View);
          end;
          3: begin
            LastKey := RunWinPick4(26, 11, 7, 112, 50, Temp6, ConfBuf2View);
          end;
          4: begin
            LastKey := RunWinPick4(26, 13, 7, 112, 50, Temp4, ConfBuf2View);
          end;
          5: begin
            LastKey := RunWinPick4(26, 15, 7, 112, 50, Temp2, ConfBuf2View);
            CallNum := 0;
            for SetuNum4 := 1 to Val9 do begin
              if Buf197[SetuNum4] in [48..57] then begin
                inc(CallNum);
              end;
            end;
            if CallNum<7 then begin
              ShowTermUtil('Please, we need your complete phonenumber for voice verification!');
              WaitTicks(500);
              CloseWindow;
              Val9 := 0;
              Val55 := 5;
              ScanWinPick2;
            end;
          end;
          6: begin
            LastKey := RunWinPick4(38, 18, 7, 112, 4, Temp21, [48..57]);
            if (Val25<>0) and ((not (Val23 in [52..53])) or (Val25<>4)) then begin
              ShowTermUtil('Only VISA, MasterCard, Eurocard or Access accepted!');
              WaitTicks(500);
              CloseWindow;
              Val25 := 0;
              WriteAt(38, 18, '    ');
              Val55 := 6;
              ScanWinPick2;
            end;
          end;
          7: begin
            LastKey := RunWinPick4(43, 18, 7, 112, 4, Temp19, [48..57]);
          end;
          8: begin
            LastKey := RunWinPick4(48, 18, 7, 112, 4, Temp17, [48..57]);
          end;
          9: begin
            LastKey := RunWinPick4(53, 18, 7, 112, 4, Temp15, [48..57]);
          end;
          10: begin
            LastKey := RunWinPick4(68, 18, 7, 112, 2, Temp23, [48..57]);
            ModeListWriteBlockNumber;
          end;
          11: begin
            LastKey := RunWinPick4(71, 18, 7, 112, 2, Temp22, [48..57]);
            ModeListWriteBlockNumber;
          end;
          12: begin
            LastKey := RunWinPick4(26, 21, 7, 112, 50, Temp25, [0..255]);
          end;
        end;
        if LastKey=315 then begin
          ReportDialogsList('REGISTER\ELECTRON.REG', 0);
          LastKey := 0;
        end;
        CallNum := length(Temp20+Temp18+Temp16+Temp14);
        if (Val55=12) and (Val29<>0) and (LastKey=13) then begin
          if (Val15=0) or (Val13=0) or (Val12=0) or (Val10=0) or (Val9=0) or (Val28=0) or (Val27=0) or (
Val29=0) then begin
            ShowErrorMessage('All fields MUST be completed correctly', 1);
          end else begin
            if (CallNum<>13) and (CallNum<>16) then begin
              ModeListUpdate3;
            end else begin
              if (Temp20='5') and (CallNum<>16) then begin
                ModeListUpdate3;
              end else begin
                if ConfirmChoice('Is this REALLY correct ?', 0, 0)<>0 then begin
                  LastKey := 65535;
                end else begin
                  if LastKey<>27 then begin
                    LastKey := 0;
                  end;
                end;
              end;
            end;
          end;
        end;
        if (LastKey=328) or (LastKey=271) then begin
          dec(Val55);
        end else begin
          if (LastKey=336) or (LastKey=9) or (LastKey=13) then begin
            inc(Val55);
          end;
        end;
        if Val55>12 then begin
          Val55 := 1;
        end else begin
          if Val55<1 then begin
            Val55 := 12;
          end;
        end;
        if LastKey=65535 then begin
          RunModeList(Temp11);
        end;
      until (LastKey=27) or (LastKey>=65534) or (HostFlag7<>0);
      randomize;
      Total8 := random(30000);
      Total9 := -1;
      for CallNum := ofs(Val17) to ofs(Val7) do begin
        Total9 := UpdateCrc32(mem[seg(Val2): CallNum], Total9);
      end;
      Slot65 := Total8;
      for CallNum := ofs(Val17) to ofs(Val4) do begin
        mem[seg(Val2): CallNum] := (mem[seg(Val2): CallNum]) xor random(256);
      end;
      rewrite(Temp12, 1001);
      write(Temp13, Val18);
      close(Temp12);
      FidoNum3 := ioresult;
      ModeFlag := 0;
      CloseWindow;
      if (LastKey<>65534) and (LastKey<>27) then begin
        LastKey := 0;
      end;
    end;
  end;
  { Window for Site licence deals. }
  procedure ModeListUpdate4;
  begin
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, ConfFlag30, UserFlag9, 3, 0, HostFlag27, ' Site licence deals ');
    UserFlag50 := SetuFlag10;
    WriteAt(2, 2, 'You could profit from a TERMINATE PROFESSIONAL site licence deal if you');
    ColourRect(26, 2, 47, 2, FileFlag14);
    WriteAt(2, 3, 'order for a company, school, governmental organization, foundation or for');
    WriteAt(2, 4, 'any kind of juridical person and you need to order a large amount of');
    WriteAt(2, 5, 'TERMINATE PROFESSIONAL copies.');
    WriteAt(2, 7, 'The licence deals will save you percentages depending on how many copies');
    ColourRect(25, 7, 44, 7, FileFlag14);
    WriteAt(2, 8, 'you purchase. Please call a local registration site and discuss the price');
    WriteAt(2, 9, 'and they will help with your order and getting special site licence support.');
    WriteAt(2, 11, '                        ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±');
    WriteAt(2, 12, '                        ±±⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥ Registered to √ø±±');
    WriteAt(2, 13, 'Company name ƒƒƒƒƒƒƒƒƒ> ±±≥                DAN BBS ApS                   ≥±±');
    WriteAt(2, 14, 'Address / contact ƒƒƒƒ> ±±≥ Kastanie Alle 14, 2620 Albertslund, Danmark  ≥±±');
    WriteAt(2, 15, 'Address / contact ƒƒƒƒ> ±±≥        Bo Bendtsen, Fax: +45-43627178        ≥±±');
    WriteAt(2, 16, ' ⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ> ±±≥     <=- Site licenced for 100 copies -=>     ≥±±');
    WriteAt(2, 17, ' ≥                      ±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±');
    WriteAt(2, 18, ' ≥                      ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±');
    WriteAt(2, 19, ' ≥');
    UserFlag50 := UserFlag9;
    WriteAt(2, 20, ' Number of licenced copies for your site. This line must look exactly as');
    WriteAt(2, 21, ' shown above. If you are a site licence owner and this line does not look');
    WriteAt(2, 22, ' the same way, please contact your dealer to recieve a replacement key.');
    ColourRect(2, 13, 14, 15, UserFlag9);
    ColourRect(15, 14, 18, 15, UserFlag9);
    ColourRect(26, 11, 77, 18, 7);
    ColourRect(28, 12, 75, 17, ConfFlag30);
    ColourRect(59, 12, 73, 12, HostFlag27);
    ColourRect(29, 13, 74, 16, UserFlag9);
    LastKey := ReadKeyCode;
    LastKey := 0;
    CloseWindow;
  end;
  { Window for TERMINATE. }
  procedure ModeListFindFileSystem;
  var
    Val54: byte;
    Val55: byte absolute Val54;
    Arg: array[1..12] of byte;
  begin
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, ConfFlag30, UserFlag9, 3, 0, HostFlag27, ' TERMINATE ');
    WriteColourAt(0, 13, ConfFlag30, chr(SmarFlag3)+RepeatChar(TranFlag, 78)+chr(SmarFlag4));
    WriteAt(45, 18, '⁄'+RepeatChar(TranFlag, 33)+chr(SmarFlag4));
    ProcessWindows(45, 19, 45, 23, DialFlag4);
    WriteAt(45, 24, chr(UserFlag4));
    WriteColourAt(2, 2, SetuFlag10, 'When you register we will prepare your very own personalised individual');
    WriteAt(2, 3, 'keyfile which will unlock the PROFESSIONAL features in this version of');
    WriteAt(2, 4, 'Terminate.');
    WriteAt(2, 6, 'This keyfile system is highly intelligent so that it will also activate');
    WriteAt(2, 7, 'future versions of Terminate you may acquire - from BBS''s for example.');
    WriteAt(2, 9, 'We have a worldwide network of local Registration Sites waiting to take');
    WriteAt(2, 10, 'your order(s). All of them accept cheques and cash and many of them also');
    WriteAt(2, 11, 'take credit cards and company purchase orders. For details, select L.');
    PutCellAttr(69, 11, FileFlag14);
    WriteAt(2, 14, 'From 1 september 1994, if you have a VISA, Access, Eurocard or MasterCard,');
    WriteAt(2, 15, 'you can register electronically on-line and have your PROFESSIONAL Key');
    WriteAt(2, 16, 'uploaded to you. The whole automated transaction, start to finish, takes');
    WriteAt(2, 17, '118 seconds including the time taken to authorise your credit card!');
    WriteAt(2, 19, 'So, if you want the instant gratification');
    WriteAt(2, 20, 'of switching on ALL the power features of');
    WriteAt(2, 21, 'Terminate '#17'PROFESSIONAL'#16'  for twenty nine');
    WriteAt(2, 22, 'pounds sterling (ú29), select E now:');
    PutCellAttr(32, 22, FileFlag14);
    WriteColourAt(47, 19, UserFlag9, 'Electronic registration NOW ...');
    WriteAt(47, 20, 'Local registration information');
    WriteAt(47, 21, 'View the README.REG file');
    WriteAt(47, 22, 'Site licence deals');
    WriteAt(47, 23, 'Exit');
    ColourRect(47, 19, 47, 22, FileFlag14);
    PutCellAttr(48, 23, FileFlag14);
    KeysFlag19 := 1;
    repeat
      ConfFlag16 := 69;
      ConfFlag17 := 76;
      ConfFlag18 := 86;
      ConfFlag19 := 83;
      ConfFlag20 := 88;
      LastKey := PickItem(19, 5, KeysFlag19, ConfFlag31, 46, 78, 0);
      if (LastKey<>27) and (KeysFlag19<5) then begin
        if KeysFlag19=1 then begin
          LastKey := 0;
          if StarFlag17=7 then begin
            TimeTermUtil4('Already using the PROFESSIONAL version! Contact a registration site!', 30, 1);
          end else begin
            ModeListUpdate2;
          end;
          LastKey := 0;
        end else begin
          if KeysFlag19=3 then begin
            ReportDialogsList('REGISTER\README.REG', 0);
          end else begin
            if KeysFlag19=4 then begin
              ModeListUpdate4;
            end else begin
              if KeysFlag19=2 then begin
                OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, 112, 112, 3, 0, 112,
' AUTHORISED TERMINATE PROFESSIONAL REGISTRATION SITES ');
                UserFlag50 := 112;
                WriteAt(3, 1, 'Country                                                      Form to use');
                WriteAt(3, 2, RepeatChar(TranFlag, 73));
                WriteAt(3, 3, 'South Africa, Africa                                         AFRICA.REG');
                WriteAt(3, 4, 'Australia                                                    AUSTRALI.REG');
                WriteAt(3, 5, 'Belgium, Luxemburg                                           BELGIUM.REG');
                WriteAt(3, 6, 'Canada                                                       CANADA.REG');
                WriteAt(3, 7, 'Canada franáais / Quebec                                     QUEBEC.REG');
                WriteAt(3, 8, 'Danmark, Grõnland, Fërõerne                                  DANMARK.REG');
                WriteAt(3, 9, 'Eire, UK, British Dependent Territories                      BRITAIN.REG');
                WriteAt(3, 10, 'Finland                                                      FINLAND.REG');
                WriteAt(3, 11, 'France, Monaco, Andorra                                      FRANCE.REG');
                WriteAt(3, 12, 'Germany, Austria                                             GERMANY.REG');
                WriteAt(3, 13, 'Israel                                                       ISRAEL.REG');
                WriteAt(3, 14, 'Italia                                                       ITALIA.REG');
                WriteAt(3, 15, 'New Zealand, The Pacific Islands                             N-ZEALAN.REG');
                WriteAt(3, 16, 'Norge                                                        NORGE.REG');
                WriteAt(3, 17, 'Portugal                                                     PORTUGAL.REG');
                WriteAt(3, 18, 'Switzerland, Austria, Liechtenstein                          HELVETIA.REG');
                WriteAt(3, 19, 'Sverige                                                      SVERIGE.REG');
                WriteAt(3, 20, 'The Netherlands / Holland                                    HOLLAND.REG');
                WriteAt(3, 21, 'Turkiye                                                      TURKEY.REG');
                WriteAt(3, 22, 'United States of America                                     USA.REG');
                WriteAt(3, 23, 'Other country                                                WORLD.REG');
                findfirst('REGISTER\*.REG', 32, SearchRec(ConfBuf9View));
                if DosStatus<>0 then begin
                  ShowTermUtil('Registration forms not found, please reinstall, any key');
                  ReadKeyCode;
                  CloseWindow;
                end else begin
                  case InfoNum7 of
                    250, 252, 27: begin
                      ModeFlag10 := 1;
                    end;
                    61: begin
                      ModeFlag10 := 2;
                    end;
                    32: begin
                      ModeFlag10 := 3;
                    end;
                    2: begin
                      ModeFlag10 := 5;
                    end;
                    45: begin
                      ModeFlag10 := 6;
                    end;
                    44: begin
                      ModeFlag10 := 7;
                    end;
                    358: begin
                      ModeFlag10 := 8;
                    end;
                    33: begin
                      ModeFlag10 := 9;
                    end;
                    37, 43, 49: begin
                      ModeFlag10 := 10;
                    end;
                    972: begin
                      ModeFlag10 := 11;
                    end;
                    39: begin
                      ModeFlag10 := 12;
                    end;
                    64: begin
                      ModeFlag10 := 13;
                    end;
                    47: begin
                      ModeFlag10 := 14;
                    end;
                    351: begin
                      ModeFlag10 := 15;
                    end;
                    41: begin
                      ModeFlag10 := 16;
                    end;
                    46: begin
                      ModeFlag10 := 17;
                    end;
                    31, 352: begin
                      ModeFlag10 := 18;
                    end;
                    90: begin
                      ModeFlag10 := 19;
                    end;
                    1: begin
                      ModeFlag10 := 20;
                    end;
                    else begin
                      ModeFlag10 := 21;
                    end;
                  end;
                  repeat
                    ConfFlag2 := 0;
                    LastKey := PickItem(3, 21, ModeFlag10, 7, 3, 75, 0);
                    if LastKey=13 then begin
                      case ModeFlag10 of
                        1: begin
                          ImpoFlag8Text := 'AFRICA.REG';
                        end;
                        2: begin
                          ImpoFlag8Text := 'AUSTRALI.REG';
                        end;
                        3: begin
                          ImpoFlag8Text := 'BELGIUM.REG';
                        end;
                        4: begin
                          ImpoFlag8Text := 'CANADA.REG';
                        end;
                        5: begin
                          ImpoFlag8Text := 'QUEBEC.REG';
                        end;
                        6: begin
                          ImpoFlag8Text := 'DANMARK.REG';
                        end;
                        7: begin
                          ImpoFlag8Text := 'BRITAIN.REG';
                        end;
                        8: begin
                          ImpoFlag8Text := 'FINLAND.REG';
                        end;
                        9: begin
                          ImpoFlag8Text := 'FRANCE.REG';
                        end;
                        10: begin
                          ImpoFlag8Text := 'GERMANY.REG';
                        end;
                        11: begin
                          ImpoFlag8Text := 'ISRAEL.REG';
                        end;
                        12: begin
                          ImpoFlag8Text := 'ITALIA.REG';
                        end;
                        13: begin
                          ImpoFlag8Text := 'N-ZEALAN.REG';
                        end;
                        14: begin
                          ImpoFlag8Text := 'NORGE.REG';
                        end;
                        15: begin
                          ImpoFlag8Text := 'PORTUGAL.REG';
                        end;
                        16: begin
                          ImpoFlag8Text := 'HELVETIA.REG';
                        end;
                        17: begin
                          ImpoFlag8Text := 'SVERIGE.REG';
                        end;
                        18: begin
                          ImpoFlag8Text := 'HOLLAND.REG';
                        end;
                        19: begin
                          ImpoFlag8Text := 'TURKEY.REG';
                        end;
                        20: begin
                          ImpoFlag8Text := 'USA.REG';
                        end;
                        21: begin
                          ImpoFlag8Text := 'WORLD.REG';
                        end;
                      end;
                      ImpoFlag8Text := 'REGISTER\'+ImpoFlag8Text;
                      findfirst(ImpoFlag8Text, 32, SearchRec(ConfBuf9View));
                      if (DosStatus<>0) or (NodeTotal2=0) then begin
                        ShowErrorMessage(ImpoFlag8Text+' is missing, please reinstall', 1);
                      end else begin
                        if ReportDialogsEditor(ImpoFlag8Text)<>0 then begin
                          Val55 := ConfirmChoice('Replace characters above 127 with stars ''*'' (If printer trouble)', 0,
0);
                          InfoArea198 := 'PRN';
                          LastKey := ShowTermUtil2(InfoArea198, 'Print form, press ESC to abort', 70, ConfBuf2View);
                          if LastKey=13 then begin
                            assign(PhonStream, ImpoFlag8Text);
                            assign(FidoArea2File, InfoArea198);
                            reset(PhonStream);
                            if ioresult=0 then begin
                              rewrite(FidoArea2File);
                              if ioresult=0 then begin
                                FidoNum3 := 0;
                                FidoFlag25 := 0;
                                ImpoFlag7 := 0;
                                {$I+}while ((byte(eof(PhonStream)))=0) and (FidoFlag25=0) do begin{$I-}
                                  {$I+}if ImpoFlag7<>0 then begin{$I-}
                                    readln(PhonStream, UIFlag41Text);
                                    if Val55<>0 then begin
                                      UIFlag41Text := ReplaceChars(UIFlag41Text, [128..255], 42);
                                    end;
                                    writeln(FidoArea2File, UIFlag41Text);
                                  end else begin
                                    UIFlag41Text := 'Product information: ';
                                    case StarFlag5 of
                                      0: begin
                                        if StarFlag17=7 then begin
                                          UIFlag41Text := UIFlag41Text+'PROFESSIONAL';
                                        end else begin
                                          UIFlag41Text := UIFlag41Text+'SHAREWARE';
                                        end;
                                      end;
                                      1: begin
                                        UIFlag41Text := UIFlag41Text+'LITE';
                                      end;
                                      2: begin
                                        UIFlag41Text := UIFlag41Text+'PLUS';
                                      end;
                                    end;
                                    UIFlag41Text := UIFlag41Text+' '+UtilArea+' '+MenuFmtReadDate;
                                    writeln(FidoArea2File, UIFlag41Text);
                                    ImpoFlag7 := 1;
                                  end;
                                  FidoNum3 := ioresult;
                                  if FidoNum3<>0 then begin
                                    FidoFlag25 := 1;
                                    if FidoNum3=162 then begin
                                      ShowErrorMessage('Printer not ready', 1);
                                    end else begin
                                      ShowErrorMessage(FormatDialogsError(FidoNum3), 1);
                                    end;
                                  end;
                                end;
                                close(FidoArea2File);
                                if FidoNum3=0 then begin
                                  ShowErrorMessage('Thank you for registering', 1);
                                end;
                              end;
                              close(PhonStream);
                              FidoNum3 := ioresult;
                            end else begin
                              ShowErrorMessage('Could not open '+ImpoFlag8Text, 1);
                            end;
                          end;
                        end else begin
                          ShowErrorMessage('Error calling external editor', 1);
                        end;
                      end;
                      LastKey := 0;
                    end;
                  until (LastKey=27) or (LastKey=301);
                end;
                LastKey := 0;
                CloseWindow;
              end;
            end;
          end;
        end;
      end;
    until (LastKey=27) or (KeysFlag19=5) or (HostFlag7<>0);
    CloseWindow;
    LastKey := 0;
  end;
begin
  UIAddr := @RunWinPick6;
  OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, TranFlag13, TranFlag12, 0, 0, 0, '');
  ProcessWindows(32, 1, 32, 25, DialFlag4);
  ProcessWindows(40, 1, 40, 25, 219);
  ProcessWindows(72, 1, 72, 25, DialFlag4);
  ProcessWindows(80, 1, 80, 25, 219);
  WriteAt(1, 3, RepeatChar(TranFlag, 31)+'≈ƒƒƒƒƒƒƒ€'+RepeatChar(196, 31)+'≈ƒƒƒƒƒƒƒ€');
  ImpoFlag8Text := 'Select program to register...';
  WriteAt(2, 2, ImpoFlag8Text);
  WriteAt(42, 2, ImpoFlag8Text);
  WriteAt(34, 1, 'DATE');
  WriteAt(34, 2, 'REG''D');
  WriteAt(74, 1, 'DATE');
  WriteAt(74, 2, 'REG''D');
  for CallNum := 1 to 22 do begin
    if (CallNum mod 2)=0 then begin
      WriteAt(36, CallNum + 2, '/');
      WriteAt(76, CallNum + 2, '/');
    end;
  end;
  WriteColourAt(2, 4, TranFlag13, 'Terminate PROFESSIONAL');
  WriteColourAt(2, 5, TranFlag12, ' Strathrory Systems Limited');
  WriteColourAt(2, 6, TranFlag13, 'The RAR Archiver');
  WriteColourAt(2, 7, TranFlag12, ' Eugene Roshal');
  WriteColourAt(2, 8, TranFlag13, 'RoboMail');
  WriteColourAt(2, 9, TranFlag12, ' Dan Parsons');
  WriteColourAt(2, 10, TranFlag13, 'Doorway');
  WriteColourAt(2, 11, TranFlag12, ' Marshall Dudley');
  UserFlag50 := TranFlag12;
  if StarFlag17=7 then begin
    findfirst(GetStrUtil14('£üg6ûë@u—∂óR', 70040, -1161949625), 32, SearchRec(ConfBuf9View));
    if DosStatus=0 then begin
      unpacktime(DialTotal5, DateTime(EmsiNum2View));
      WriteAt(34, 4, ZeroPad(HostNum2, 2));
      WriteAt(37, 4, ZeroPad(EmsiNum2 - 1900, 2));
    end;
  end;
  Val34 := 1;
  Val36 := 1;
  if ModeTotal=(-1) then begin
    ModeListFindFile;
  end;
  repeat
    if Val34<>0 then begin
      SetuNum4 := 1;
    end else begin
      SetuNum4 := 41;
    end;
    ColourRect(SetuNum4Value, (Val36 shl 1) + 2, SetuNum4 + 30, (Val36 shl 1) + 2, ConfFlag31);
    MoveCursor(SetuNum4Value, (Val36 shl 1) + 2);
    LastKey := ReadKeyCode;
    ColourRect(SetuNum4Value, (Val36 shl 1) + 2, SetuNum4 + 30, (Val36 shl 1) + 2, TranFlag13);
    if LastKey=13 then begin
      if Val34<>0 then begin
        case Val36 of
          1: begin
            ModeListFindFileSystem;
          end;
          2, 3, 4: begin
            ShowModeList;
          end;
          else begin
            ReportModeList;
          end;
        end;
      end else begin
        if Val36 in [1] then begin
          ReportModeList;
        end else begin
          ReportModeList;
        end;
      end;
    end else begin
      if LastKey=328 then begin
        dec(Val36);
      end else begin
        if LastKey=336 then begin
          inc(Val36);
        end else begin
          if (LastKey=331) or (LastKey=333) or (LastKey=9) or (LastKey=271) then begin
            Val34 := byte(Val34=0);
          end;
        end;
      end;
    end;
    if Val36<1 then begin
      Val36 := 11;
      Val34 := byte(Val34=0);
    end else begin
      if Val36>11 then begin
        Val36 := 1;
        Val34 := byte(Val34=0);
      end;
    end;
  until (LastKey=27) or (LastKey=301) or (HostFlag7<>0);
  CloseWindow;
  TermEngClearBuffer;
  FlushInBuffer(EngTotal);
  UIAddr := @RunTermEng8;
end;
end.
