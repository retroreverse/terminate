{ Registration screens. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit RegForm;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure RunRegForm3;
implementation
uses TermKeys, Dialogs, TermUtil, ApCom, PhoneIO, StrCase, WinPick, KeyInput, Windows, MenuFmt, StrUtil, Country, OpCrt;
type
  NlB=function(Arg: longint): byte;
  TWriteProc=procedure(Arg: longint; Arg2: byte);
  TReadProc=procedure(Arg: longint; var Arg2);
  TBlock21=record case byte of 0: (f: byte); 1: (x: array[1..21] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Buf2: array[1..65000] of byte);
    1: (Val: byte);
    2: (Filler: array[1..80] of byte; Val2: byte);
    3: (Filler2: array[1..876] of byte; Temp: TStr16);
    4: (Filler3: array[1..893] of byte; Temp2: TStr4);
    5: (Filler4: array[1..898] of byte; Temp3: TStr50);
    6: (Filler5: array[1..949] of byte; Temp4: TStr30);
    7: (Filler6: array[1..980] of byte; Idx: integer);
    8: (Filler7: array[1..982] of byte; Idx2: integer);
    9: (Filler8: array[1..992] of byte; Val3: byte);
    10: (Filler9: array[1..993] of byte; Total: longint);
    11: (Filler10: array[1..996] of byte; Val4: byte);
    12: (Filler11: array[1..997] of byte; Total2: longint) end;
  TVariantFieldRec=record case word of 0: (Val5: byte);
    1: (Temp5: TByteArray1001);
    2: (Buf3: array[1..1002] of byte);
    3: (Filler12: array[1..80] of byte; Val6: byte);
    4: (Filler13: array[1..86] of byte; Val7: byte);
    5: (Filler14: array[1..619] of byte; Temp6: string);
    6: (Filler15: array[1..619] of byte; Temp7: TStr50);
    7: (Filler16: array[1..619] of byte; Val8: byte);
    8: (Filler17: array[1..670] of byte; Temp8: string);
    9: (Filler18: array[1..670] of byte; Temp9: TStr50);
    10: (Filler19: array[1..670] of byte; Val9: byte);
    11: (Filler20: array[1..721] of byte; Temp10: string);
    12: (Filler21: array[1..721] of byte; Temp11: TStr50);
    13: (Filler22: array[1..721] of byte; Val10: byte);
    14: (Filler23: array[1..772] of byte; Temp12: TStr229);
    15: (Filler24: array[1..772] of byte; Temp13: TStr50);
    16: (Filler25: array[1..772] of byte; Val11: byte);
    17: (Filler26: array[1..823] of byte; Temp14: TStr178);
    18: (Filler27: array[1..823] of byte; Temp15: TStr50);
    19: (Filler28: array[1..823] of byte; Val12: byte);
    20: (Filler29: array[1..992] of byte; Val13: byte);
    21: (Filler30: array[1..993] of byte; Total3: longint);
    22: (Filler31: array[1..996] of byte; Val14: byte);
    23: (Filler32: array[1..997] of byte; Total4: longint) end;
  TVariantFieldRec2=record case word of 0: (Temp16: TStr19);
    1: (Temp17: TByteArray20);
    2: (Temp18: TStr4);
    3: (Val15: byte);
    4: (Buf4: array[1..20] of byte);
    5: (Filler33: array[1..1] of byte; Val16: byte);
    6: (Filler34: array[1..5] of byte; Temp19: TStr14);
    7: (Filler35: array[1..5] of byte; Temp20: TStr4);
    8: (Filler36: array[1..10] of byte; Temp21: TStr9);
    9: (Filler37: array[1..10] of byte; Temp22: TStr4);
    10: (Filler38: array[1..15] of byte; Temp23: TStr4);
    11: (Filler39: array[1..15] of byte; Temp24: TStr4) end;
  TVariantFieldRec3=record case word of 0: (Temp25: TStr5);
    1: (Temp26: TByteArray6);
    2: (Temp27: TStr2);
    3: (Val17: byte);
    4: (Buf5: array[1..6] of byte);
    5: (Filler40: array[1..3] of byte; Temp28: TStr2);
    6: (Filler41: array[1..3] of byte; Temp29: TStr2);
    7: (Filler42: array[1..3] of byte; Val18: byte) end;
  TVariantFieldRec4=record case word of 0: (Temp30: TByteArray6);
    1: (Val19: byte);
    2: (Idx3: integer);
    3: (Num7: word);
    4: (Buf6: array[1..6] of byte);
    5: (Filler43: array[1..2] of byte; Total5: longint) end;
  TVariantFieldRec5=record case word of 0: (Temp31: TByteArray8);
    1: (Val20: byte);
    2: (Total6: longint);
    3: (Buf7: array[1..8] of byte);
    4: (Filler44: array[1..4] of byte; Total7: longint) end;
  POctet=^byte;
  PString=^string;
  PDataView=^TDataView;
var
  UILong2View: NlB absolute UILong2;
  UILongView: TWriteProc absolute UILong;
  RegFLongView: TReadProc absolute RegFLong;
  ModeBuf21Buffer2: array[0..3119] of TBlock21 absolute ModeBuf21;
  RegFFlagValue: byte absolute RegFFlag;
  ConfFlagValue: byte absolute ConfFlag;
  ConfFlag9Value: byte absolute ConfFlag9;
  EntrFlag2Value: byte absolute EntrFlag2;
  RegFNumValue: byte absolute RegFNum;
  ConfFlag20Value: byte absolute ConfFlag20;
  ConfFlag21Value: byte absolute ConfFlag21;
  ConfFlag22Value: byte absolute ConfFlag22;
  CentreColValue: byte absolute CentreCol;
  DialFlag15Value: byte absolute DialFlag15;
  HelpFlag2Value: byte absolute HelpFlag2;
  HelpFlag3Value: byte absolute HelpFlag3;
  ConfFlag33Value: byte absolute ConfFlag33;
  InfoFlag10Value: byte absolute InfoFlag10;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  ConfFlag38Value: byte absolute ConfFlag38;
  ConfFlag39Value: byte absolute ConfFlag39;
  DialFlag19Value: byte absolute DialFlag19;
  InfoFlag14Value: byte absolute InfoFlag14;
  ConfNum7Value: byte absolute ConfNum7;
  ConfNum8Value: byte absolute ConfNum8;
  ConfFlag49Value: byte absolute ConfFlag49;
  RegFNum2Value: byte absolute RegFNum2;
  DialFlag34Value: byte absolute DialFlag34;
  RegFFlag2Value: byte absolute RegFFlag2;
  InfoFlag169Value: byte absolute InfoFlag169;
  InfoBuf213Value: byte absolute InfoBuf213;
  StarFlag21Value: byte absolute StarFlag21;
  MainFlag18Value: byte absolute MainFlag18;
  LastKeyCh: char absolute LastKey;
  ConfFlag4Ch: char absolute ConfFlag4;
  DialFlag34Ch: char absolute DialFlag34;
  RegFFlag2Ch: char absolute RegFFlag2;
  AllCharsView: TSB absolute AllChars;
  ConfBuf10View: file absolute ConfBuf10;
  LastKeyIndex: integer absolute LastKey;
  SwapBytesIndex: integer absolute SwapBytes;
  DialNum3Index: integer absolute DialNum3;
  SetuNum10Index: integer absolute SetuNum10;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UINum17Index: integer absolute UINum17;
  DosStatus: integer absolute DosError;                           { DOS result code }
  Branch: longint absolute RandSeed;
  SwapBytesCount: longint absolute SwapBytes;
  HostNum2Count: longint absolute HostNum2;
  DialLong2Count: longint absolute DialLong2;
  HelpLong2Count: longint absolute HelpLong2;
  InfoFlag169Flag: boolean absolute InfoFlag169;
  SwapBytesPtr: pointer absolute SwapBytes;
  WinPLong2Ptr: pointer absolute WinPLong2;
  StarFlag6Text: string absolute StarFlag6;
  ImpoFlag2Text: string absolute ImpoFlag2;
  ModeBuf17Text: string absolute ModeBuf17;
  UIBuf8Text: string absolute UIBuf8;
  InfoBuf213View: TStr79 absolute InfoBuf213;
  FidoNum6Text: string absolute FidoNum6;
  FileFlag15Text: string absolute FileFlag15;
  FileFlag16Text: string absolute FileFlag16;
  InfoBuf213Text: string absolute InfoBuf213;
  ProgBuf2Text: string absolute ProgBuf2;
  DialBuf39File: text absolute DialBuf39;
  InfoBuf211File: text absolute InfoBuf211;
  LastKeyWord: word absolute LastKey;
  Num8: word absolute RandSeed;
  StarNum5Word: word absolute StarNum5;
  ConfNum7Word: word absolute ConfNum7;
  EmsiNum3Word: word absolute EmsiNum3;
  HostNum3Word: word absolute HostNum3;
  EmsiNum3View: TByteArray12 absolute EmsiNum3;
  ConfBuf11View: TByteArray43 absolute ConfBuf11;
  vRandSeed: record case byte of
    0: (Buf8: array[1..2] of byte; Idx4: integer);
  end absolute RandSeed;
{$F+}
{ Include one character in the running CRC. }
function UpdateCrc32(b: byte; c: longint): longint;
inline($5B/$5A/$59/$52/$53/$31/$CB/$30/$FF/$D1/$E3/$D1/$E3/$03/$1E/>StarNum5Word/$8B/$07/
$8B/$4F/$02/$5B/$5A/$51/$B9/$08/$00/$D1/$EA/$D1/$DB/$E2/$FA/$81/$E2/$FF/$00/
$59/$31/$D8/$89/$CB/$31/$DA);
{ Run reg form. }
procedure RunRegForm3;
var Temp32: TVariantFieldRec;
  Temp33: file;
  Temp34: TDataFile absolute Temp33;
  Temp35: TVariantFieldRec2;
  Temp36: TVariantFieldRec3;
  Temp37: TStr50;
  Temp38: string absolute Temp37;
  Val21: byte absolute Temp37;
  Temp39: TStr47;
  Temp40: string absolute Temp39;
  Temp41: TStr5;
  Val22: byte absolute Temp41;
  Temp42: string absolute Temp41;
  Temp43: TStr2;
  Temp44: string absolute Temp43;
  Temp45: TStr79;
  Temp46: string absolute Temp45;
  Val23: byte;
  Temp47: boolean absolute Val23;
  Val24: byte;
  { Report reg form. }
  procedure ReportRegForm;
  begin
    ShowErrorMessage('This space still available for your favourite program!', 1);
  end;
  { Window for Coming soon. }
  procedure ShowRegForm;
  begin
    OpenWindow((CentreColValue - 37), 10, (CentreColValue + 37), 14, HelpFlag2Value, HelpFlag2Value, 3, 1, (
  HelpFlag2Value or 128), ' Coming soon ');
    MainFlag18Value := HelpFlag3Value;
    WriteAt(2, 2, 'Negotiations have not yet been completed with this author...');
    ReadKeyCode;
    CloseWindow;
    LastKeyIndex := 0;
  end;
  { Allocate the work area. }
  procedure RegFormWriteBlockKey;
  label Branch2, Branch3, Branch4;
  var Addr: pointer;
    Val25: byte;
    Temp48: file;
    Val26: byte;
    Val27: byte;
    Total8: longint;
    Temp49: TVariantFieldRec4;
    Temp50: TVariantFieldRec5;
    Temp51: TByteArray516;
    Val28: byte absolute Temp51;
    Idx5: integer;
    Num9: word absolute Idx5;
    Idx6: integer;
    Num10: word absolute Idx6;
    Idx7: integer;
    Num11: word absolute Idx7;
    Total9: longint;
    Val29: byte absolute Total9;
    Buf9: array[1..32759] of byte absolute Temp51;
  begin
    writeln(#13'Receiving keyfile');
    getmem(Addr, 8192);
    fillchar(POctet(Addr)^, 8192, 0);
    Val25 := 0;
    Val27 := 0;
  Branch2:
    Idx5 := 0;
    StartClock(2);                                                      { Mark the start of the interval. }
    fillchar(Temp49.Temp30, 6, 0);
    repeat
      if (UILong2View(SwapBytesCount)<>0) then
      begin
        RegFLongView(SwapBytesCount, Val26);
        mem[sseg: (ofs(Temp49.Val19) + word(Idx5))] := Val26;
        inc(Idx5);
      end;
    until ((Idx5=6) or ((ElapsedSecs(2)>10) or (not GetApCom3(DialNum3Index, SwapBytesIndex))));
    Total8 := (-1);
    for Idx5 := 0 to 1 do
      Total8 := UpdateCrc32(mem[sseg: (ofs(Temp49.Val19) + word(Idx5))], Total8);
    if (Total8<>Temp49.Total5) then
    begin
      if (Val27>5) then
      begin
        inc(Val27);
        writeln('Too many retries');
        goto Branch4;
      end;
      UILongView(SwapBytesCount, 83);
      WaitTicks(50);
      goto Branch2;
    end;
    UILongView(SwapBytesCount, 81);
    Val25 := 0;
  Branch3:
    repeat
      StartClock(2);                                                    { Mark the start of the interval. }
      fillchar(Temp51, 516, 0);
      Idx6 := ((Val25 * 512) + 1);
      Idx7 := 512;
      if ((Num10 + Num11)>Temp49.Num7) then
        Idx7 := ((Temp49.Idx3 - Idx6) + 1);
      write(chr(46));
      Idx5 := 0;
      repeat
        if (UILong2View(SwapBytesCount)<>0) then
        begin
          RegFLongView(SwapBytesCount, Val26);
          inc(Idx5);
          Buf9[Idx5] := Val26;
        end;
      until (((Idx7 + 4)=Idx5) or ((ElapsedSecs(2)>30) or (not GetApCom3(DialNum3Index, SwapBytesIndex))));
      if (ElapsedSecs(2)>30) then
      begin
        UILongView(SwapBytesCount, 126);
        goto Branch3;
      end;
      if (not GetApCom3(DialNum3Index, SwapBytesIndex)) then
      begin
        writeln('Carrier lost');
        goto Branch4;
      end;
      Total8 := (-1);
      for Num9 := 1 to Num11 do
        Total8 := UpdateCrc32(Buf9[Idx5], Total8);
      move(Buf9[(Idx7 + 1)], Val29, 4);
      if (Total8<>Total9) then
      begin
        UILongView(SwapBytesCount, 126);
        WaitTicks(50);
        goto Branch3;
      end;
      move(Val28, PDataView(Addr)^.Buf2[((Val25 * 512) + 1)], Idx7);
      inc(Val25);
      UILongView(SwapBytesCount, 88);
    until (Val25>(Temp49.Num7 div 512));
    Val27 := 0;
    Idx5 := 0;
    StartClock(2);                                                      { Mark the start of the interval. }
    fillchar(Temp50.Temp31, 8, 0);
    repeat
      if (UILong2View(SwapBytesCount)<>0) then
      begin
        RegFLongView(SwapBytesCount, Val26);
        mem[sseg: (ofs(Temp50.Val20) + word(Idx5))] := Val26;
        inc(Idx5);
      end;
    until ((Idx5=8) or ((ElapsedSecs(2)>10) or (not GetApCom3(DialNum3Index, SwapBytesIndex))));
    Total8 := (-1);
    for Idx5 := 0 to 3 do
      Total8 := UpdateCrc32(mem[sseg: (ofs(Temp50.Val20) + word(Idx5))], Total8);
    if (Total8<>Temp50.Total7) then
    begin
      inc(Val27);
      if (Val27>5) then goto Branch4;
      UILongView(SwapBytesCount, 89);
      WaitTicks(50);
      goto Branch2;
    end;
    UILongView(SwapBytesCount, 69);
    Branch := Temp50.Total6;
    for Num9 := 1 to Temp49.Num7 do
      PDataView(Addr)^.Buf2[Idx5] := (PDataView(Addr)^.Buf2[Idx5] xor random(256));
    writeln(#13#10'Received keyfile succesfully');
    assign(Temp48, UIBuf8Text+GetStrUtil14('4Á;≈'#22'Kdπò'#26#14'ê', 24542, (-1161939065)));
    rewrite(Temp48, 1);
    blockwrite(Temp48, POctet(Addr)^, Temp49.Idx3, Num9);               { Write the buffered data. }
    close(Temp48);
    UINum17Index := ioresult;
    assign(Temp48, ProgBuf2Text+GetStrUtil14('4Á;≈'#22'Kdπò'#26#14'ê', 24542, (-1161939065)));
    rewrite(Temp48, 1);
    blockwrite(Temp48, POctet(Addr)^, Temp49.Idx3, Num9);
    close(Temp48);
    UINum17Index := ioresult;
    Idx5 := ShowDialogs2('Insert a blank formatted floppy for backup purposes', 'Copy TERMINAT.KEY to A:',
  'Copy TERMINAT.KEY to B:', 'Make backup of TERMINAT.KEY later', 3, 1);
    if (Idx5<>3) then
    begin
      if (Idx5=1) then
        FileFlag15Text := 'A'
      else
        FileFlag15Text := 'B';
      assign(Temp48, FileFlag15Text+':\TERMINAT.KEY');
      InfoFlag169Value := 0;
      repeat
        rewrite(Temp48, 1);
        blockwrite(Temp48, POctet(Addr)^, Temp49.Idx3, Num9);
        close(Temp48);
        findfirst(FileFlag15Text+':\TERMINAT.KEY', 32, SearchRec(ConfBuf11View));
        if ((ioresult<>0) or ((DosStatus<>0) or (Num9<>HelpLong2Count))) then
          InfoFlag169Flag := (ConfirmChoice('Disk error, try again ?', 1, 0)=0)
        else
          InfoFlag169Value := 1;
      until (InfoFlag169Value<>0);
    end;
  Branch4:
    freemem(Addr, 8192);                                                { Return the work area to the heap. }
  end;
  { Run reg form. }
  procedure RunRegForm(Temp52: TByteArray1001);
  var Val30: byte;
    Idx8: integer;
    Num12: word absolute Idx8;
    Val31: byte;
    Temp53: TDataView absolute Temp52;
    { Mark the start of the interval. }
    procedure ShowRegFormDial;
    label Branch5, Branch6, Branch7, Branch8, Branch9;
    begin
      MainFlag18Value := 112;
      StartClock(2);
      while (ElapsedSecs(2)<3) do
      begin
        if TermUtilCopyData(DialFlag34Value) then
        begin
          {$I+}write(DialFlag34Ch); {$I-}
        end;
      end;
      StartClock(2);
      TermUtilClearBuffer;
      while ((pos(#12'*RRI*'#13, StarFlag6Text)=0) and ((ElapsedSecs(2)<15) and ((LastKeyIndex<>27) and GetApCom3(
  DialNum3Index, SwapBytesIndex)))) do
      begin
        if (KeyReady<>0) then
          LastKeyIndex := ReadKeyCode;
        if TermUtilCopyData(DialFlag34Value) then
        begin
          {$I+}write(DialFlag34Ch); {$I-}
        end
        else
        begin
          UILongView(SwapBytesCount, 42);
          WaitTicks(50);
        end;
        MainFlag18Value := 15;
        WriteAt(72, 25, NumberField((15 - ElapsedSecs(2)), 2));
        MainFlag18Value := 112;
      end;
      if (pos(#12'*RRI*'#13, StarFlag6Text)=0) then
      begin
        {$I+}writeln('An error occured in the transfer, you were not charged for anything'); {$I-}
      end
      else
      begin
        Temp53.Idx := SetuNum10Index;
        Temp53.Temp3 := Temp38;
        Temp53.Temp := Temp35.Temp16+Temp35.Temp19+Temp35.Temp21+Temp35.Temp23;
        Temp53.Temp2 := Temp36.Temp25+Temp36.Temp28;
        Temp53.Idx2 := 0;
        Temp53.Temp4 := FidoNum6Text;
        randomize;
        Temp53.Total2 := random(30000);
        Temp53.Total := (-1);
        for ConfNum7Word := ofs(Temp53.Val2) to ofs(Temp53.Val3) do
          Temp53.Total := UpdateCrc32(mem[seg(Val30): ConfNum7Index], Temp53.Total);
        Branch := Temp53.Total2;
        for ConfNum7Word := ofs(Temp53.Val2) to ofs(Temp53.Val4) do
          mem[seg(Val30): ConfNum7Index] := (mem[seg(Val30): ConfNum7Index] xor random(256));
        Num8 := 55681;
        vRandSeed.Idx4 := 8824;
        for ConfNum7Index := 0 to 1000 do
          mem[seg(Val30): (ofs(Temp53.Val) + word(ConfNum7Index))] := (mem[seg(Val30): (ofs(Temp53.Val) + word(
  ConfNum7Index))] xor RunStrUtil(
  256));
    Branch5:
        {$I+}writeln('Sending information'); {$I-}
        WaitTicks(50);
        UILongView(SwapBytesCount, 33);
        for ConfNum7Index := 0 to 1000 do
          UILongView(SwapBytesCount, mem[seg(Val30): (ofs(Temp53.Val) + word(ConfNum7Index))]);
        StartClock(2);                                                  { Mark the start of the interval. }
        TermUtilClearBuffer;
        repeat
          if TermUtilCopyData(DialFlag34Value) then
          begin
            if (pos(#12'*WCA*'#13, StarFlag6Text)<>0) then
              goto Branch6
            else
            begin
              if (pos(#12'*RRI*'#13, StarFlag6Text)<>0) then
              begin
                {$I+}writeln('Resending information'); {$I-}
                goto Branch5;
              end;
            end;
          end;
          MainFlag18Value := 15;
          WriteAt(72, 25, NumberField((30 - ElapsedSecs(2)), 2));
          MainFlag18Value := 112;
        until ((ElapsedSecs(2)>30) or ((LastKeyIndex=27) or (not GetApCom3(DialNum3Index, SwapBytesIndex))));
        if (LastKeyIndex=27) then
        begin
          {$I+}writeln('ESC was pressed, aborting'); {$I-}
        end
        else
        begin
          if (ElapsedSecs(2)>30) then
          begin
            {$I+}writeln('Timeout, aborting'); {$I-}
          end
          else
          begin
            if (not GetApCom3(DialNum3Index, SwapBytesIndex)) then
            begin
              {$I+}writeln('Carrier lost'); {$I-}
            end;
          end;
        end;
        goto Branch9;
    Branch6:
        StartClock(2);                                                  { Mark the start of the interval. }
        TermUtilClearBuffer;
        RunWindows3;
        repeat
          if TermUtilCopyData(DialFlag34Value) then
          begin
            if (pos(#12'*TKF*'#13, StarFlag6Text)<>0) then
              goto Branch7
            else
            begin
              {$I+}write(DialFlag34Ch); {$I-}
            end;
          end;
          if (KeyReady<>0) then
          begin
            LastKeyIndex := ReadKeyCode;
            PutString(SwapBytesPtr, LastKeyCh);
          end;
          MainFlag18Value := 15;
          WriteAt(72, 25, NumberField((300 - ElapsedSecs(2)), 2));
          MainFlag18Value := 112;
        until ((ElapsedSecs(2)>300) or (not GetApCom3(DialNum3Index, SwapBytesIndex)));
        RunWindows4;
        if (LastKeyIndex=27) then
        begin
          {$I+}writeln('ESC was pressed, aborting'); {$I-}
        end
        else
        begin
          if (ElapsedSecs(2)>300) then
          begin
            {$I+}writeln('Timeout, aborting'); {$I-}
          end
          else
          begin
            if (not GetApCom3(DialNum3Index, SwapBytesIndex)) then
            begin
              {$I+}writeln('Carrier lost'); {$I-}
            end;
          end;
        end;
        goto Branch9;
    Branch7:
        FlushInBuffer(DialNum3Index, SwapBytesIndex);
        RegFormWriteBlockKey;
        StartClock(2);                                                  { Mark the start of the interval. }
    Branch8:
        repeat
          if TermUtilCopyData(DialFlag34Value) then
          begin
            {$I+}write(DialFlag34Ch); {$I-}
            goto Branch8;
          end;
        until (ElapsedSecs(2)>3);
      end;
    Branch9:
      Num8 := 55681;
      vRandSeed.Idx4 := 8824;
      for ConfNum7Index := 0 to 1000 do
        mem[seg(Val30): (ofs(Temp53.Val) + word(ConfNum7Index))] := (mem[seg(Val30): (ofs(Temp53.Val) + word(
  ConfNum7Index))] xor RunStrUtil(
  256));
      Branch := Temp53.Total2;
      for ConfNum7Word := ofs(Temp53.Val2) to ofs(Temp53.Val4) do
        mem[seg(Val30): ConfNum7Index] := (mem[seg(Val30): ConfNum7Index] xor random(256));
      StartClock(2);
      repeat
        if (KeyReady<>0) then
          LastKeyIndex := ReadKeyCode;
        while TermUtilCopyData(DialFlag34Value) do
        begin
          {$I+}write(DialFlag34Ch); {$I-}
          StartClock(2);                                                { Mark the start of the interval. }
        end;
      until ((ElapsedSecs(2)>2) or (LastKeyIndex=27));
      ReportDialogsCarrier2(1);
    end;
  begin
    OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 25, ConfFlag33Value, ConfFlag35Value, 3, 0, 7, '');
    WriteAt(2, 2, 'You are about to dial the Electronic Regsite so make sure this string is');
    WriteAt(2, 3, 'correct:                                                         41-248 4114');
    WriteAt(2, 4, '                          '#24'                              '#24'    '#24'       '#24);
    WriteAt(2, 5, 'Any special prefix ƒƒƒƒƒƒƒŸ                              ≥    ≥       ≥');
    WriteAt(2, 6, '(eg 9, for outside line)                                 ≥    ≥       ≥');
    WriteAt(2, 7, '                                                         ≥    ≥       ≥');
    WriteAt(2, 8, ' The numbers you need to call internationally: ƒƒƒƒƒƒƒƒƒƒŸ    ≥       ≥');
    WriteAt(2, 9, ' (eg: 011 in N.America, 00 in Germany, 009 in Denmark)        ≥       ≥');
    WriteAt(2, 10, ' If you are already in Britain, blank this entry...           ≥       ≥');
    WriteAt(2, 11, '                                                              ≥       ≥');
    WriteAt(2, 12, '  The country code for Great Britain - always 44              ≥       ≥');
    WriteAt(2, 13, '  (- unless you''re in Britain, when you should substitute 0)  Ÿ       ≥');
    WriteAt(2, 14, '                                                                      ≥');
    WriteAt(2, 15, '             The Electronic Regsite (T-Regs) data number: 41-248 4114 Ÿ');
    WriteAt(2, 18, 'Current dial string');
    WriteColourAt(10, 21, ConfFlag36Value, '(British ringing tone is strange! So use X1 in dialstring)');
    ConfNum7Index := ShowDialogs2('Select dial prefix', 'ATX1M1L3DT', 'ATX1M1L3DP', 'ATDT', 1, 1);
    case ConfNum7Index of
      1:
        Temp39 := 'ATX1M1L3DT';
      2:
        Temp39 := 'ATX1M1L3DP';
      3:
        Temp39 := ImpoFlag2Text;
    end;
    if (SetuNum10Index=44) then
    begin
      Val22 := 0;
      Temp43 := '0';
    end
    else
    begin
      Temp41 := GetCountry6(SetuNum10Index);
      Temp43 := '44';
    end;
    MainFlag18Value := ConfFlag36Value;
    WriteAt(11, 3, PadRight(Temp40, 46));
    WriteAt(59, 3, PadRight(Temp42, 4));
    WriteAt(64, 3, PadRight(Temp44, 2));
    LastKeyIndex := 0;
    RegFFlagValue := 1;
    Val30 := 0;
    repeat
      case Val30 of
        1:
          LastKeyIndex := GetTermUtil(11, 3, 47, Temp39);
        2:
          LastKeyIndex := GetTermUtil(59, 3, 4, Temp41);
        3:
        begin
          LastKeyIndex := RunWinPick4(64, 3, ConfFlag36Value, ConfFlag38Value, 2, Temp43, [48, 52]);
          if ((Temp44<>'0') and (Temp44<>'44')) then
          begin
            ShowErrorMessage('Always use 44 (or 0 if in Britain)', 1);
            if (SetuNum10Index=44) then
            begin
              Val22 := 0;
              Temp43 := '0';
            end
            else
            begin
              Temp41 := GetCountry6(SetuNum10Index);
              Temp43 := '44';
            end;
            Temp43 := '44';
            WriteAt(59, 3, PadRight(Temp42, 4));
            WriteAt(64, 3, PadRight(Temp44, 2));
            LastKeyIndex := 0;
          end
          else
          begin
            if (Temp44='0') then
              Val22 := 0
            else
              Temp41 := GetCountry6(SetuNum10Index);
            WriteAt(59, 3, PadRight(Temp42, 4));
          end;
        end;
      end;
      if (LastKeyIndex=315) then
      begin
        ReportDialogsList('REGISTER\ELECTRON.REG');
        LastKeyIndex := 0;
      end;
      Temp45 := Temp40+Temp42+Temp44+GetStrUtil14(#9'OùÃ'#12'Ñrá’', 41042, (-1161943969))+ModeBuf17Text;
      MainFlag18Value := ConfFlag37Value;
      WriteAt(2, 19, PadRight(copy(Temp46, 1, 77), 77));
      MainFlag18Value := ConfFlag36Value;
      if (Val30=0) then
        Val30 := 1
      else
      begin
        if ((Val30=3) and (LastKeyIndex=13)) then
        begin
          if (ConfirmChoice('Is the dial string correct ?', 0, 1)<>0) then
            LastKeyWord := 65535
          else
          begin
            if (LastKeyIndex<>27) then
              LastKeyIndex := 0;
          end;
        end;
        if ((LastKeyIndex=328) or (LastKeyIndex=271)) then
          dec(Val30)
        else
        begin
          if ((LastKeyIndex=336) or ((LastKeyIndex=9) or (LastKeyIndex=13))) then
            inc(Val30);
        end;
        if (Val30>3) then
          Val30 := 1
        else
        begin
          if (Val30<1) then
            Val30 := 3;
        end;
      end;
      if ((word(LastKeyIndex)=65535) and GetApCom3(DialNum3Index, SwapBytesIndex)) then
      begin
        ShowErrorMessage('Carrier was high, hanging up', 1);
        ReportDialogsCarrier2(0);
      end;
      if ((word(LastKeyIndex)=65535) and ((not GetApCom3(DialNum3Index, SwapBytesIndex)) and (ConfirmChoice(
  'Continue and unlock the PROFESSIONAL features of Terminate ?', 0, 1)<>0))) then
      begin
        OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 25, 112, 112, 3, 0, 112, '');
        WriteAt((CentreColValue + 22), 24, ' Timeout in     ');
        SetWindow((CentreColValue - 37), 2, (CentreColValue + 38), 24);
        {$I+}writeln('Dialing T-Regs'); {$I-}
        TermUtilClearBuffer;
        FlushInBuffer(DialNum3Index, SwapBytesIndex);
        WaitTicks(50);
        UpperTermUtilDial(Temp46, 0);
        WaitTicks(50);
        Idx8 := 60;
        Val31 := 0;
        StartClock(8);                                                  { Mark the start of the interval. }
        while ((Num12>ElapsedSecs(8)) and ((Val31=0) and ((LastKeyIndex<>27) and (not GetApCom3(DialNum3Index,
  SwapBytesIndex))))) do
        begin
          if (KeyReady<>0) then
          begin
            LastKeyWord := GetWinPick10(ReadKeyCode);
            case LastKeyIndex of
              65, 97:
              begin
                if (Num12<300) then
                  inc(Idx8, 15);
                LastKeyIndex := 0;
              end;
            end;
          end;
          WriteAt((CentreColValue + 34), 24, NumberField((Num12 - ElapsedSecs(8)), 3));
          if ((not GetApCom3(DialNum3Index, SwapBytesIndex)) and (UILong2View(SwapBytesCount)<>0)) then
          begin
            MainFlag18Value := 112;
            StartClock(7);
            while ((UILong2View(SwapBytesCount)<>0) and ((ElapsedSecs(7)<2) and (KeyReady=0))) do
            begin
              MainFlag18Value := 112;
              while TermUtilCopyData(RegFFlag2Value) do
              begin
                {$I+}write(RegFFlag2Ch); {$I-}
              end;
              WaitTicks(1);
            end;
            for ConfNum7Index := 1 to 4 do
            begin
              if ((ModeBuf21Buffer2[ConfNum7Index].f<>0) and (pos(PString(@ModeBuf21Buffer2[ConfNum7Index].f)^, UpperText(
  StarFlag6Text))<>0)) then
              begin
                Val31 := ConfNum7Value;
                ShowErrorMessage(PString(@ModeBuf21Buffer2[Val31].f)^, 1);
                LastKeyIndex := 4095;
              end;
            end;
          end;
        end;
        {$I+}writeln; {$I-}
        if (not GetApCom3(DialNum3Index, SwapBytesIndex)) then
        begin
          ReportDialogsCarrier2(0);
          {$I+}writeln('The connection could not be established, please try later.'); {$I-}
          {$I+}writeln('If your modem does not connect, contact your local registration site.'); {$I-}
          {$I+}writeln('You can be absolutely sure that nothing was charged to your card'); {$I-}
          {$I+}writeln('if the transfer failed.'); {$I-}
        end
        else
        begin
          {$I+}writeln('Connection established'); {$I-}
          ShowRegFormDial;
        end;
        {$I+}writeln(#13#10'Press any key'); {$I-}
        ReadKeyCode;
        LastKeyIndex := 0;
        CloseWindow;
      end;
    until ((LastKeyIndex=27) or (LastKeyWord>=65534));
    RegFFlagValue := 0;
    CloseWindow;
    if (word(LastKeyIndex)<>65534) then
      LastKeyIndex := 0;
  end;
  { Run reg form. }
  procedure RunRegForm2;
  var Val32: byte;
    Val33: byte;
    { Write the buffered data. }
    procedure RegFormWriteBlockNumber;
    begin
      Val32 := 6;
      TimeTermUtil('Please enter the card number exactly as it appears on your card', 30, 1);
    end;
  begin
    if ((maxavail<16384) and (StarFlag21Value<>0)) then
      PhoneIOWriteBlockPhonebook(0);
    if (maxavail<16384) then
      ShowErrorMessage('Need more memory', 1)
    else
    begin
      Val33 := 0;
      assign(ConfBuf10View, UIBuf8Text+'WRITETST.TER');
      rewrite(ConfBuf10View, 1);
      if (ioresult=0) then
      begin
        blockwrite(ConfBuf10View, mem[0: 0], 10000, ConfNum7Word);
        if ((ConfNum7Index=10000) and (ioresult=0)) then
          Val33 := 1
        else
          ShowErrorMessage('Need more diskspace in '+UIBuf8Text, 1);
        close(ConfBuf10View);
        erase(ConfBuf10View);
        UINum17Index := ioresult;
      end
      else
        ShowErrorMessage('Could not write in '+UIBuf8Text, 1);
      if (Val33<>0) then
      begin
        OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 25, 112, 112, 3, 0, 7, '');
        WriteAt(8, 2, '-=>   T E R M I N A T E    R E G I S T R A T I O N   F O R M   <=-');
        WriteAt(2, 4, 'If you like Terminate, you will like the PROFESSIONAL version even better.');
        WriteAt(2, 5, 'Please make sure all the following information is EXACTLY correct and');
        WriteAt(2, 6, 'COMPLETE:');
        WriteAt(26, 8, #24' Users Name (this MUST be the card holders name)');
        WriteAt(26, 10, #24' Address known to Card Company');
        WriteAt(26, 12, #24' City and ZIP (or POST TOWN)');
        WriteAt(26, 14, #24' Country (or county POSTCODE)');
        WriteAt(26, 16, #24' VOICE Phone Numbers, daytime and evening');
        WriteAt(2, 18, 'Please debit my Credit Card Number:');
        ColourRect(38, 18, 41, 18, 7);
        ColourRect(43, 18, 46, 18, 7);
        ColourRect(48, 18, 51, 18, 7);
        ColourRect(53, 18, 56, 18, 7);
        WriteAt(59, 18, 'Expires:   /');
        ColourRect(68, 18, 72, 18, 7);
        WriteAt(2, 19, 'the amount of twenty five pounds sterling (ú25)');
        WriteAt(15, 21, 'Signature:');
        ColourRect(26, 21, 75, 21, 7);
        WriteAt(15, 22, 'Hitting ENTER after signing will start the transaction...');
        assign(Temp33, GetStrUtil14('X¿H‰Õ”I0J´Ö˘', 79760, (-1161949895)));
        reset(Temp33, 1001);
        read(Temp34, Temp32.Val5);
        close(Temp33);
        if (ioresult<>0) then
          fillchar(Temp32.Temp5, 1001, 0)
        else
        begin
          Branch := Temp32.Total4;
          for ConfNum7Word := ofs(Temp32.Val6) to ofs(Temp32.Val14) do
            mem[seg(Val23): ConfNum7Index] := (mem[seg(Val23): ConfNum7Index] xor random(256));
          HostNum2Count := (-1);
          for ConfNum7Word := ofs(Temp32.Val6) to ofs(Temp32.Val13) do
            HostNum2Count := UpdateCrc32(mem[seg(Val23): ConfNum7Index], HostNum2Count);
          if ((HostNum2Count<>Temp32.Total3) or (Temp32.Val7<>0)) then
            fillchar(Temp32.Temp5, 1001, 0);
        end;
        ColourRect(26, 7, 75, 7, 7);
        ColourRect(26, 9, 75, 9, 7);
        ColourRect(26, 11, 75, 11, 7);
        ColourRect(26, 13, 75, 13, 7);
        ColourRect(26, 15, 75, 15, 7);
        MainFlag18Value := 7;
        WriteAt(26, 7, PadRight(Temp32.Temp6, 50));
        WriteAt(26, 9, PadRight(Temp32.Temp8, 50));
        WriteAt(26, 11, PadRight(Temp32.Temp10, 50));
        WriteAt(26, 13, PadRight(Temp32.Temp12, 50));
        WriteAt(26, 15, PadRight(Temp32.Temp14, 50));
        fillchar(Temp35.Temp17, 20, 0);
        fillchar(Temp36.Temp26, 6, 0);
        Val21 := 0;
        LastKeyIndex := 0;
        Val32 := 1;
        repeat
          RegFFlagValue := 1;
          case Val32 of
            1:
              LastKeyIndex := RunWinPick4(26, 7, 7, 112, 50, Temp32.Temp7, [32..127]);
            2:
              LastKeyIndex := RunWinPick4(26, 9, 7, 112, 50, Temp32.Temp9, [32..127]);
            3:
              LastKeyIndex := RunWinPick4(26, 11, 7, 112, 50, Temp32.Temp11, [32..127]);
            4:
              LastKeyIndex := RunWinPick4(26, 13, 7, 112, 50, Temp32.Temp13, [32..127]);
            5:
              LastKeyIndex := RunWinPick4(26, 15, 7, 112, 50, Temp32.Temp15, [32..127]);
            6:
            begin
              LastKeyIndex := RunWinPick4(38, 18, 7, 112, 4, Temp35.Temp18, [48..57]);
              if ((Temp35.Val15<>0) and ((not (Temp35.Val16 in [52..53])) or (Temp35.Val15<>4))) then
              begin
                ShowTermUtil('Only VISA, MasterCard, Eurocard or Access accepted!');
                WaitTicks(500);
                CloseWindow;
                Temp35.Val15 := 0;
                WriteAt(38, 18, '    ');
                Val32 := 6;
                ScanWinPick;
              end;
            end;
            7:
              LastKeyIndex := RunWinPick4(43, 18, 7, 112, 4, Temp35.Temp20, [48..57]);
            8:
              LastKeyIndex := RunWinPick4(48, 18, 7, 112, 4, Temp35.Temp22, [48..57]);
            9:
              LastKeyIndex := RunWinPick4(53, 18, 7, 112, 4, Temp35.Temp24, [48..57]);
            10:
            begin
              LastKeyIndex := RunWinPick4(68, 18, 7, 112, 2, Temp36.Temp27, [48..57]);
              if (Temp36.Val17<>0) then
              begin
                ConfNum7Index := StrUtilParseNumber(Temp36.Temp25);
                if ((ConfNum7Word<1) or (ConfNum7Word>12)) then
                begin
                  ShowErrorMessage('Date of expiry must be in form MM/YY !', 1);
                  Temp36.Val17 := 0;
                  WriteAt(68, 18, '  ');
                end
                else
                begin
                  Temp36.Temp27 := ZeroPad(ConfNum7Word, 2);
                  WriteAt(68, 18, Temp36.Temp25);
                end;
              end;
            end;
            11:
            begin
              LastKeyIndex := RunWinPick4(71, 18, 7, 112, 2, Temp36.Temp29, [48..57]);
              if (Temp36.Val18<>0) then
              begin
                ConfNum7Index := StrUtilParseNumber(Temp36.Temp28);
                if ((ConfNum7Word<94) or (ConfNum7Word>99)) then
                begin
                  TimeTermUtil('Invalid expiry date, phone 081-500 5000 to explain', 40, 1);
                  Temp36.Val18 := 0;
                  WriteAt(71, 18, '  ');
                end
                else
                begin
                  Temp36.Temp29 := ZeroPad(ConfNum7Word, 2);
                  WriteAt(71, 18, Temp36.Temp28);
                end;
              end;
            end;
            12:
              LastKeyIndex := RunWinPick4(26, 21, 7, 112, 50, Temp37, [0..255]);
          end;
          if (LastKeyIndex=315) then
          begin
            ReportDialogsList('REGISTER\ELECTRON.REG');
            LastKeyIndex := 0;
          end;
          ConfNum7Index := length(Temp35.Temp16+Temp35.Temp19+Temp35.Temp21+Temp35.Temp23);
          if ((Val32=12) and ((Val21<>0) and (LastKeyIndex=13))) then
          begin
            if ((Temp32.Val8=0) or ((Temp32.Val9=0) or ((Temp32.Val10=0) or ((Temp32.Val11=0) or ((Temp32.Val12=0)
  or ((Temp36.Val17=0) or ((Temp36.Val18=0) or (Val21=0)))))))) then
              ShowErrorMessage('All fields MUST be completed correctly', 1)
            else
            begin
              if ((ConfNum7Index<>13) and (ConfNum7Index<>16)) then
                RegFormWriteBlockNumber
              else
              begin
                if ((Temp35.Temp16='5') and (ConfNum7Index<>16)) then
                  RegFormWriteBlockNumber
                else
                begin
                  if (ConfirmChoice('Is this REALLY correct ?', 0, 0)<>0) then
                    LastKeyWord := 65535
                  else
                  begin
                    if (LastKeyIndex<>27) then
                      LastKeyIndex := 0;
                  end;
                end;
              end;
            end;
          end;
          if ((LastKeyIndex=328) or (LastKeyIndex=271)) then
            dec(Val32)
          else
          begin
            if ((LastKeyIndex=336) or ((LastKeyIndex=9) or (LastKeyIndex=13))) then
              inc(Val32);
          end;
          if (Val32>12) then
            Val32 := 1
          else
          begin
            if (Val32<1) then
              Val32 := 12;
          end;
          if (word(LastKeyIndex)=65535) then
            RunRegForm(Temp32.Temp5);
        until ((LastKeyIndex=27) or (LastKeyWord>=65534));
        randomize;
        Temp32.Total4 := random(30000);
        Temp32.Total3 := (-1);
        for ConfNum7Word := ofs(Temp32.Val6) to ofs(Temp32.Val13) do
          Temp32.Total3 := UpdateCrc32(mem[seg(Val23): ConfNum7Index], Temp32.Total3);
        Branch := Temp32.Total4;
        for ConfNum7Word := ofs(Temp32.Val6) to ofs(Temp32.Val14) do
          mem[seg(Val23): ConfNum7Index] := (mem[seg(Val23): ConfNum7Index] xor random(256));
        rewrite(Temp33, 1001);
        write(Temp34, Temp32.Val5);
        close(Temp33);
        UINum17Index := ioresult;
        RegFFlagValue := 0;
        CloseWindow;
        if ((word(LastKeyIndex)<>65534) and (LastKeyIndex<>27)) then
          LastKeyIndex := 0;
      end;
    end;
  end;
  { Window for TERMINATE. }
  procedure RegFormFindFileKey;
  var Val32: byte;
  begin
    OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 25, ConfFlag33Value, ConfFlag35Value, 3, 0,
  ConfFlag34Value, ' TERMINATE ');
    WriteColourAt(0, 13, ConfFlag33Value, '√'+RepeatChar(196, 78)+'¥');
    WriteAt(45, 20, '⁄'+RepeatChar(196, 33)+'¥');
    ProcessWindows(45, 21, 45, 23, 179);
    WriteAt(45, 24, ConfFlag4Ch);
    WriteColourAt(2, 2, ConfFlag36Value, 'When you register we will prepare your very own personalised individual');
    WriteAt(2, 3, 'keyfile which will unlock the PROFESSIONAL features in this version of');
    WriteAt(2, 4, 'Terminate.');
    WriteAt(2, 6, 'This keyfile system is highly intelligent so that it will also activate');
    WriteAt(2, 7, 'future versions of Terminate you may acquire - from BBS''s for example.');
    WriteAt(2, 9, 'We have a worldwide network of local Registration Sites waiting to take');
    WriteAt(2, 10, 'your order(s). All of them accept cheques and cash and many of them also');
    WriteAt(2, 11, 'take credit cards and company purchase orders. For details, select L.');
    PutCellAttr(69, 11, ConfFlag37Value);
    WriteAt(2, 14, 'From 8 January 1994, if you have a VISA, Access, Eurocard or MasterCard,');
    WriteAt(2, 15, 'you can register electronically on-line and have your PROFESSIONAL Key');
    WriteAt(2, 16, 'uploaded to you. The whole automated transaction, start to finish, takes');
    WriteAt(2, 17, '118 seconds including the time taken to authorise your credit card!');
    WriteAt(2, 19, 'So, if you want the instant gratification');
    WriteAt(2, 20, 'of switching on ALL the power features of');
    WriteAt(2, 21, 'Terminate '#17'PROFESSIONAL'#16'  for twenty five');
    WriteAt(2, 22, 'pounds sterling (ú25), select E now:');
    PutCellAttr(32, 22, ConfFlag37Value);
    WriteColourAt(47, 21, ConfFlag35Value, 'Electronic registration NOW ...');
    WriteAt(47, 22, 'Local registration information');
    WriteAt(47, 23, 'Exit');
    ColourRect(47, 21, 47, 22, ConfFlag37Value);
    PutCellAttr(48, 23, ConfFlag37Value);
    ConfFlag49Value := 1;
    repeat
      ConfFlag20Value := 69;
      ConfFlag21Value := 76;
      ConfFlag22Value := 88;
      LastKeyIndex := PickItem(21, 3, ConfFlag49Value, ConfFlag39Value, 46, 78, 0);
      if ((LastKeyIndex<>27) and (ConfFlag49Value<3)) then
      begin
        if (ConfFlag49Value=1) then
        begin
          LastKeyIndex := 0;
          if (DialFlag15Value=7) then
            TimeTermUtil('Already using PROFESSIONAL version! Contact a registration site!', 30, 1)
          else
            RunRegForm2;
          LastKeyIndex := 0;
        end
        else
        begin
          OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 25, ConfFlag33Value, ConfFlag35Value, 3, 0,
  ConfFlag34Value, ' TERMINATE ');
          MainFlag18Value := ConfFlag37Value;
          WriteAt(2, 1, 'Country you live in                               Form to edit  Creditcards');
          MainFlag18Value := InfoFlag10Value;
          WriteAt(2, 2, 'ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ                               ƒƒƒƒƒƒƒƒƒƒƒƒ  ƒƒƒƒƒƒƒƒƒƒƒƒ');
          MainFlag18Value := ConfFlag35Value;
          WriteAt(2, 4, 'Australia                                         AUSTRALI.REG       Yes');
          WriteAt(2, 5, 'Belgium, Luxemburg                                BELGIUM.REG        No');
          WriteAt(2, 6, 'Canada franáais / Quebec                          QUEBEC.REG         No');
          WriteAt(2, 7, 'Danmark, Grõnland, Fërõerne                       DANMARK.REG        No');
          WriteAt(2, 8, 'Eire, UK, British Dependent Territories           EIRE-GB.REG        Yes');
          WriteAt(2, 9, 'Finland                                           FINLAND.REG        Yes');
          WriteAt(2, 10, 'France, Monaco, Andorra                           FRANCE.REG         No');
          WriteAt(2, 11, 'Germany, Austria                                  GERMANY.REG        No');
          WriteAt(2, 12, 'Israel                                            ISRAEL.REG         No');
          WriteAt(2, 13, 'Italia                                            ITALIA.REG         No');
          WriteAt(2, 14, 'New Zealand, The Pacific Islands                  N-ZEALAN.REG       Yes');
          WriteAt(2, 15, 'Portugal                                          PORTUGAL.REG       No');
          WriteAt(2, 16, 'Switzerland, Austria, Liechtenstein               HELVETIA.REG       No');
          WriteAt(2, 17, 'Sverige                                           SVERIGE.REG        Yes');
          WriteAt(2, 18, 'United States of America                          USA1.REG           No');
          WriteAt(2, 19, '¿>                                                USA2.REG           Yes');
          WriteAt(2, 22, 'Other country ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ> WORLD.REG          No');
          findfirst('REGISTER\*.REG', 32, SearchRec(ConfBuf11View));    { Start the directory search. }
          if (DosStatus<>0) then
          begin
            ShowTermUtil('Registration forms not found, please reinstall, any key');
            ReadKeyCode;
            CloseWindow;
          end
          else
          begin
            case SetuNum10Index of
              61:
                RegFNum2Value := 2;
              32, 352:
                RegFNum2Value := 3;
              2:
                RegFNum2Value := 4;
              45:
                RegFNum2Value := 5;
              44:
                RegFNum2Value := 6;
              358:
                RegFNum2Value := 7;
              33:
                RegFNum2Value := 8;
              37, 49:
                RegFNum2Value := 9;
              972:
                RegFNum2Value := 10;
              39:
                RegFNum2Value := 11;
              64:
                RegFNum2Value := 12;
              351:
                RegFNum2Value := 13;
              41:
                RegFNum2Value := 14;
              46:
                RegFNum2Value := 15;
              1:
              begin
                randomize;
                RegFNum2Value := random(10);
                if (RegFNum2Value<5) then
                  RegFNum2Value := 16
                else
                  RegFNum2Value := 17;
              end;
              43:
              begin
                randomize;
                RegFNum2Value := random(10);
                if (RegFNum2Value<5) then
                  RegFNum2Value := 14
                else
                  RegFNum2Value := 9;
              end;
              31:
              begin
                randomize;
                RegFNum2Value := random(10);
                if (RegFNum2Value<5) then
                  RegFNum2Value := 3
                else
                  RegFNum2Value := 9;
              end;
            else
              RegFNum2Value := 20;
            end;
            repeat
              ConfFlagValue := 0;
              EntrFlag2Value := 0;
              RegFNumValue := 0;
              ConfFlag9Value := 0;
              LastKeyIndex := PickItem(3, 20, RegFNum2Value, ConfFlag39Value, 52, 63, 0);
              if (LastKeyIndex=13) then
              begin
                case RegFNum2Value of
                  2:
                    FileFlag15Text := 'AUSTRALI.REG';
                  3:
                    FileFlag15Text := 'BELGIUM.REG';
                  4:
                    FileFlag15Text := 'QUEBEC.REG';
                  5:
                    FileFlag15Text := 'DANMARK.REG';
                  6:
                    FileFlag15Text := 'EIRE-GB.REG';
                  7:
                    FileFlag15Text := 'FINLAND.REG';
                  8:
                    FileFlag15Text := 'FRANCE.REG';
                  9:
                    FileFlag15Text := 'GERMANY.REG';
                  10:
                    FileFlag15Text := 'ISRAEL.REG';
                  11:
                    FileFlag15Text := 'ITALIA.REG';
                  12:
                    FileFlag15Text := 'N-ZEALAN.REG';
                  13:
                    FileFlag15Text := 'PORTUGAL.REG';
                  14:
                    FileFlag15Text := 'HELVETIA.REG';
                  15:
                    FileFlag15Text := 'SVERIGE.REG';
                  16:
                    FileFlag15Text := 'USA1.REG';
                  17:
                    FileFlag15Text := 'USA2.REG';
                  20:
                    FileFlag15Text := 'WORLD.REG';
                end;
                FileFlag15Text := 'REGISTER\'+FileFlag15Text;
                if ReportDialogsEditor(FileFlag15Text) then
                begin
                  InfoBuf213View := 'PRN';
                  LastKeyIndex := ShowTermUtil2(InfoBuf213Value, 'Print form, press ESC to skip', 70, AllCharsView);
                  if (LastKeyIndex=13) then
                  begin
                    Val32 := ConfirmChoice('Replace characters above 127 with a star ''*'' (If printer trouble)', 0, 0);
                    assign(DialBuf39File, FileFlag15Text);
                    assign(InfoBuf211File, InfoBuf213Text);
                    reset(DialBuf39File);
                    if (ioresult=0) then
                    begin
                      rewrite(InfoBuf211File);
                      if (ioresult=0) then
                      begin
                        UINum17Index := 0;
                        InfoFlag169Value := 0;
  {$I+}                      while ((not eof(DialBuf39File)) and (InfoFlag169Value=0)) do{$I-}
                        begin
                          readln(DialBuf39File, FileFlag16Text);
                          if (Val32<>0) then
                            FileFlag16Text := ReplaceChars(FileFlag16Text, [128..255], 42);
                          writeln(InfoBuf211File, FileFlag16Text);
                          UINum17Index := ioresult;
                          if (UINum17Index<>0) then
                          begin
                            InfoFlag169Value := 1;
                            if (UINum17Index=162) then
                              ShowErrorMessage('Printer not ready', 1)
                            else
                              ShowErrorMessage(FormatDialogsError(UINum17Index), 1);
                          end;
                        end;
                        close(InfoBuf211File);
                        if (UINum17Index=0) then
                          ShowErrorMessage('Thank you for registering', 1);
                      end;
                      close(DialBuf39File);
                      UINum17Index := ioresult;
                    end
                    else
                      ShowErrorMessage('Could not open '+FileFlag15Text, 1);
                  end;
                end
                else
                  ShowErrorMessage('Error calling external editor', 1);
                LastKeyIndex := 0;
              end;
            until (LastKeyIndex=27);
          end;
          LastKeyIndex := 0;
          CloseWindow;
        end;
      end;
    until ((LastKeyIndex=27) or (ConfFlag49Value=3));
    CloseWindow;
    LastKeyIndex := 0;
  end;
begin
  WinPLong2Ptr := @RunWinPick2;
  OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 25, InfoFlag14Value, DialFlag19Value, 0, 0, 0, '');
  ProcessWindows(32, 1, 32, 25, 179);
  ProcessWindows(40, 1, 40, 25, 219);
  ProcessWindows(72, 1, 72, 25, 179);
  ProcessWindows(80, 1, 80, 25, 219);
  WriteAt(1, 3, RepeatChar(196, 31)+'≈ƒƒƒƒƒƒƒ€'+RepeatChar(196, 31)+'≈ƒƒƒƒƒƒƒ€');
  FileFlag15Text := 'Select program to register...';
  WriteAt(2, 2, FileFlag15Text);
  WriteAt(42, 2, FileFlag15Text);
  WriteAt(34, 1, 'DATE');
  WriteAt(34, 2, 'REG''D');
  WriteAt(74, 1, 'DATE');
  WriteAt(74, 2, 'REG''D');
  for ConfNum7Index := 1 to 22 do
  begin
    if ((ConfNum7Word mod 2)=0) then
    begin
      WriteAt(36, (ConfNum7Index + 2), '/');
      WriteAt(76, (ConfNum7Index + 2), '/');
    end;
  end;
  WriteColourAt(2, 4, InfoFlag14Value, 'Terminate PROFESSIONAL');
  WriteColourAt(2, 5, DialFlag19Value, ' Bo Bendtsen');
  WriteColourAt(2, 6, InfoFlag14Value, 'Doorway');
  WriteColourAt(2, 7, DialFlag19Value, ' Marshall Dudley');
  WriteColourAt(2, 8, InfoFlag14Value, 'RoboMail');
  WriteColourAt(2, 9, DialFlag19Value, ' Dan Parsons');
  MainFlag18Value := DialFlag19Value;
  if (DialFlag15Value=7) then
  begin
    findfirst(GetStrUtil14('£üg6ûë@u—∂óR', 70040, (-1161949625)), 32, SearchRec(ConfBuf11View));
    if (DosStatus=0) then
    begin
      unpacktime(DialLong2Count, DateTime(EmsiNum3View));
      WriteAt(34, 4, ZeroPad(HostNum3Word, 2));
      WriteAt(37, 4, ZeroPad((EmsiNum3Word - 1900), 2));
    end;
  end;
  Val23 := 1;
  Val24 := 1;
  repeat
    if (Val23<>0) then
      ConfNum8Index := 1
    else
      ConfNum8Index := 41;
    ColourRect(ConfNum8Value, ((Val24*2) + 2), (ConfNum8Index + 30), ((Val24*2) + 2), ConfFlag39Value);
    LastKeyIndex := ReadKeyCode;
    ColourRect(ConfNum8Value, ((Val24*2) + 2), (ConfNum8Index + 30), ((Val24*2) + 2), InfoFlag14Value);
    if (LastKeyIndex=13) then
    begin
      if (Val23<>0) then
      begin
        case Val24 of
          1:
            RegFormFindFileKey;
          2, 3:
            ShowRegForm;
        else
          ReportRegForm;
        end;
      end
      else
      begin
        case Val24 of
          1:
            ReportRegForm;
        else
          ReportRegForm;
        end;
      end;
    end
    else
    begin
      if (LastKeyIndex=328) then
        dec(Val24)
      else
      begin
        if (LastKeyIndex=336) then
          inc(Val24)
        else
        begin
          if ((LastKeyIndex=331) or ((LastKeyIndex=333) or ((LastKeyIndex=9) or (LastKeyIndex=271)))) then
            Temp47 := (Val23=0);
        end;
      end;
    end;
    if (Val24<1) then
    begin
      Val24 := 11;
      Temp47 := (Val23=0);
    end
    else
    begin
      if (Val24>11) then
      begin
        Val24 := 1;
        Temp47 := (Val23=0);
      end;
    end;
  until (LastKeyIndex=27);
  CloseWindow;
  TermUtilClearBuffer;
  FlushInBuffer(DialNum3Index, SwapBytesIndex);
  WinPLong2Ptr := @RunTermUtil7;
end;
end.
