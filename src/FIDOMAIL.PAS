{ FTS file requests / mailer sessions. }
{$G+,A+}
unit FidoMail;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti32, Dialogs, CounCode, PbFiles, TermKeys, DosUti24, AsynPro7, DosUti26,
  ColoSele, DosUti28, WritRese, DosUti27, StriMess, StriHelp, OpCrt;
type
  PByte = ^Byte;
  TItems = array[1..65000] of Byte;
  PFields = ^TItems;
  TItems2 = array[0..64999] of Byte;
  TFields = record x: array[1..30] of Byte; v: String end;
  TFields2 = record x: array[1..980] of Byte; v: Word end;
  TFields3 = record x: array[1..898] of Byte; v: TStr44 end;
  TFields4 = record x: array[1..876] of Byte; v: TStr16 end;
  TFields5 = record x: array[1..893] of Byte; v: TStr4 end;
  TFields6 = record x: array[1..982] of Byte; v: Word end;
  TFields7 = record x: array[1..949] of Byte; v: TStr30 end;
  TFields8 = record x: array[1..987] of Byte; v: Word end;
  TFields9 = record x: array[1..80] of Byte; v: TStr5 end;
  TFields10 = record x: array[1..985] of Byte; v: Word end;
  TFields11 = record x: array[1..989] of Byte; v: Longint end;
  TFields12 = record x: array[1..67] of Byte; v: Longint end;
  TFields13 = record x: array[1..71] of Byte; v: Longint end;
  TFields14 = record x: array[1..79] of Byte; v: Byte end;
  TFields15 = record x: array[1..943] of Byte; v: Byte end;
  TFields16 = record x: array[1..944] of Byte; v: Byte end;
  TFields17 = record x: array[1..874] of Byte; v: Word end;
  TFields18 = record x: array[1..77] of Byte; v: Word end;
  TFields19 = record x: array[1..75] of Byte; v: Word end;
  TFields20 = record x: array[1..997] of Byte; v: Longint end;
  TFields21 = record x: array[1..993] of Byte; v: Longint end;
  TFields22 = record x: array[1..80] of Byte; v: Byte end;
  TFields23 = record x: array[1..992] of Byte; v: Byte end;
  TFields24 = record x: array[1..996] of Byte; v: Byte end;
  TItem = record v: Byte; x: array[1..220] of Byte end;
  TItems3 = array[0..293] of TItem;
  TItems4 = array[0..293] of TStr220;
  TItem2 = record v: TByteArray8; x: array[1..213] of Byte end;
  TItems5 = array[0..293] of TItem2;
  TItem3 = record v: Byte; x: array[1..20] of Byte end;
  TItems6 = array[0..3094] of TItem3;
  TItems7 = array[0..3094] of TStr20;
  TFields25 = record x: array[1..86] of Byte; v: Byte end;
  TFields26 = record x: array[1..619] of Byte; v: String end;
  TFields27 = record x: array[1..670] of Byte; v: String end;
  TFields28 = record x: array[1..721] of Byte; v: String end;
  TFields29 = record x: array[1..772] of Byte; v: String end;
  TFields30 = record x: array[1..823] of Byte; v: String end;
  TFields31 = record x: array[1..619] of Byte; v: TStr50 end;
  TFields32 = record x: array[1..670] of Byte; v: TStr50 end;
  TFields33 = record x: array[1..721] of Byte; v: TStr50 end;
  TFields34 = record x: array[1..772] of Byte; v: TStr50 end;
  TFields35 = record x: array[1..823] of Byte; v: TStr50 end;
  TFields36 = record x: array[1..823] of Byte; v: Byte end;
  TItems8 = array[0..64176] of Byte;
  TFields37 = record x: array[1..823] of Byte; v: TItems8 end;
  TFields38 = record x: array[1..1] of Byte; v: Byte end;
  TFields39 = record x: array[1..619] of Byte; v: Byte end;
  TFields40 = record x: array[1..670] of Byte; v: Byte end;
  TFields41 = record x: array[1..721] of Byte; v: Byte end;
  TFields42 = record x: array[1..772] of Byte; v: Byte end;
  TFields43 = record x: array[1..3] of Byte; v: String end;
  TFields44 = record x: array[1..3] of Byte; v: Byte end;
  TFields45 = record x: array[1..3] of Byte; v: TStr2 end;
var
  ScrArea18View: Shortint absolute ScrArea18;
  PhonArea18Text: String absolute PhonArea18;
  LogCArea2Text: String absolute LogCArea2;
  ModeArea76View: TByteArray43 absolute ModeArea76;
  DosStatus: Word absolute DosError;                              { DOS result code }
  ClosArea72Flag: Boolean absolute ClosArea72;
  MailDefaultsPtr: Pointer absolute MailDefaults;
  MailDefaultsCount: Longint absolute MailDefaults;
  DownArea7Text: String absolute DownArea7;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  DownArea6Value: Byte absolute DownArea6;
  PbSeArea349Count: Longint absolute PbSeArea349;
  PbSeArea350Count: Longint absolute PbSeArea350;
  CpuPAreaWord: Word absolute CpuPArea;
  ScrArea18Value: Byte absolute ScrArea18;
  PhonArea15Word: Word absolute PhonArea15;
  CostArea53Word: Word absolute CostArea53;
  WritArea38Index: Integer absolute WritArea38;
  WritArea15Ptr: Pointer absolute WritArea15;
  ImpoArea9Text: String absolute ImpoArea9;
  WritArea38Value: Byte absolute WritArea38;
  AllCharsView: TSet32 absolute AllChars;
  FidoArea3Value: Byte absolute FidoArea3;
  WritArea39Word: Word absolute WritArea39;
  DownArea51Value: Byte absolute DownArea51;
  PbSeArea403File: Text absolute PbSeArea403;
  DownArea23Text: String absolute DownArea23;
  TimeArea14View: TByteArray12 absolute TimeArea14;
  SetuArea9Value: Byte absolute SetuArea9;
  CostArea46View2: TItems3 absolute CostArea46;
  CostArea46View: TItems4 absolute CostArea46;
  ModeArea71View: TItems5 absolute ModeArea71;
  FidoArea5View2: TItems6 absolute FidoArea5;
  FidoArea5View: TItems7 absolute FidoArea5;
procedure FidoMailUpdateFidoMail11;
implementation

{$F+}
procedure FidoMailUpdateFidoMail11;
var
  Temp: TByteArray1002;
  Temp2: TFile;
  Temp3: TStr21;
  Temp4: TStr5;
  Temp5: TStr51;
  Temp6: TStr45;
  Temp7: TStr5;
  Temp8: TStr3;
  Temp9: TStr79;
  Value: Byte;
  Value2: Byte;
  Value3: Byte;
  Temp10: Boolean absolute Value2;
  Temp11: TFields43 absolute Temp4;
  Value4: Byte absolute Temp7;
  Temp12: TStr2 absolute Temp8;
  Value5: Byte absolute Temp4;
  Temp13: TFields44 absolute Temp4;
  Temp14: TStr2 absolute Temp4;
  Temp15: TFields45 absolute Temp4;
  Temp16: TFileB absolute Temp2;
  Value6: Byte absolute Temp;
  Temp17: TFields20 absolute Temp;
  Temp18: TFields22 absolute Temp;
  Temp19: TFields24 absolute Temp;
  Temp20: TFields23 absolute Temp;
  Temp21: TFields21 absolute Temp;
  Temp22: TFields25 absolute Temp;
  Temp23: TFields26 absolute Temp;
  Temp24: TFields27 absolute Temp;
  Temp25: TFields28 absolute Temp;
  Temp26: TFields29 absolute Temp;
  Temp27: TFields30 absolute Temp;
  Value7: Byte absolute Temp3;
  Value8: Byte absolute Temp5;
  Temp28: TFields31 absolute Temp;
  Temp29: TFields32 absolute Temp;
  Temp30: TFields33 absolute Temp;
  Temp31: TFields34 absolute Temp;
  Temp32: TFields35 absolute Temp;
  Temp33: TFields36 absolute Temp;
  Temp34: TFields37 absolute Temp;
  Temp35: TStr20 absolute Temp3;
  Temp36: TFields38 absolute Temp3;
  Temp37: TStr50 absolute Temp5;
  Temp38: TFields39 absolute Temp;
  Temp39: TFields40 absolute Temp;
  Temp40: TFields41 absolute Temp;
  Temp41: TFields42 absolute Temp;
  Temp42: TByteArray1001 absolute Temp;
  {$F+}
  procedure FidoMailWriteWrite3;
  label Branch, Branch2, Branch3;
  var
    Addr: Pointer;
    Value9: Byte;
    Num: TByteArray129;
    Value10: Byte;
    Value11: Byte;
    Total: Longint;
    Total2: Longint;
    Num2: Word;
    Total3: Longint;
    Total4: Longint;
    Temp43: TByteArray516;
    Temp44: TByteArray1;
    Temp45: TByteArray1;
    Num3: Word;
    Num4: Word;
    Total5: Longint;
    Num5: Word absolute Temp45;
    Value12: Byte absolute Num2;
    Idx: Integer absolute Temp45;
    Value13: Byte absolute Temp43;
    Temp46: TItems2 absolute Temp44;
    Value14: Byte absolute Total5;
    Value15: Byte absolute Total4;
    Temp47: TFile absolute Num;
  begin
    ColoSeleUpdateColoSele16(13, 25, 15, '    ');
    CostArea99 := 112;
    Write(#13' Receiving PROFESSIONAL keyfile'#13#10' ');             { Send the next part of the output. }
    GetMem(Addr, 8192);
    FillChar(PByte(Addr)^, 8192, 0);
    Value9 := 0;
    Value11 := 0;
    Branch:
    while True do
    begin
      Num5 := 0;
      DosUti28ReadTimeDosUti28(2);
      FillChar(Value12, 6, 0);                                        { Initialise the work area. }
      repeat
        if ClosArea157(WritArea15) <> 0 then
        begin
          ClosArea156(WritArea15, Value10);
          Mem[SSeg: Ofs(Value12) + Num5] := Value10;
          Inc(Num5);
        end;
      until (Num5 = 6) or (DosUti28GetDosUti28(2)>15) or (DosUti24GetDosUti249(WritArea15) = 0);
      Total := -1;
      for Idx := 0 to 1 do
      begin
        Total := UpdateCrc32(Mem[SSeg: Ofs(Value12) + Num5], Total);
      end;
      if Total=Total2 then
      begin
        Break;
      end;
      if Value11 > 5 then
      begin
        Inc(Value11);
        WriteLn(' Too many retries');                                 { Finish the output line. }
        goto Branch3;
      end;
      Write(#13#10' CRC error in header, retrying'#13#10' ');
      if ScrArea18View >= 2 then
      begin
        Write('Exit multitasker and retry'#13#10' ');
      end;
      FaxCArea26(WritArea15, 83);
      UpdateDosUti28(100);
      DosUti24UpdateDosUti2412(WritArea15);
    end;
    FaxCArea26(WritArea15, 81);
    Value9 := 0;
    Branch2:
    repeat
      DosUti28ReadTimeDosUti28(2);
      FillChar(Value13, 516, 0);                                      { Initialise the work area. }
      Num3 := Value9 shl 9 + 1;
      Num4 := 512;
      if Num3 + Num4 > Num2 then
      begin
        Num4 := Num2 - Num3 + 1;
      end;
      Write(#219);
      Num5 := 0;
      repeat
        if ClosArea157(WritArea15) <> 0 then
        begin
          ClosArea156(WritArea15, Value10);
          Inc(Num5);
          Temp46[Num5] := Value10;
        end;
      until (Num4 + 4 = Num5) or (DosUti28GetDosUti28(2)>30) or (DosUti24GetDosUti249(WritArea15) = 0);
      if DosUti28GetDosUti28(2)>30 then
      begin
        FaxCArea26(WritArea15, 126);
        goto Branch2;
      end;
      if DosUti24GetDosUti249(WritArea15) = 0 then
      begin
        { Finish the output line. }
        WriteLn((#13#10#10' Carrier lost, check modem config. '+'and disable diskcaches before retrying!'));
        WriteLn(' Your card will not be debited.');
        goto Branch3;
      end;
      Total := -1;
      for Num5 := 1 to Num4 do
      begin
        Total := UpdateCrc32(Temp46[Num5], Total);
      end;
      Move(Temp46[Num4 + 1], Value14, 4);
      if Total<>Total5 then
      begin
        Write(#13#10' Error in block, retrying...'#13#10' ');         { Send the next part of the output. }
        if ScrArea18View >= 2 then
        begin
          Write('Exit multitasker and retry'#13#10' ');
        end;
        FaxCArea26(WritArea15, 126);
        UpdateDosUti28(100);
        DosUti24UpdateDosUti2412(WritArea15);
        goto Branch2;
      end;
      Move(Value13, PFields(Addr)^[Value9 shl 9 + 1], Num4);          { Copy the data to the destination. }
      Inc(Value9);
      FaxCArea26(WritArea15, 88);
    until Value9 > Num2 shr 9;
    Value11 := 0;
    Num5 := 0;
    DosUti28ReadTimeDosUti28(2);
    FillChar(Value15, 8, 0);
    repeat
      if ClosArea157(WritArea15) <> 0 then
      begin
        ClosArea156(WritArea15, Value10);
        Mem[SSeg: Ofs(Value15) + Num5] := Value10;
        Inc(Num5);
      end;
    until (Num5 = 8) or (DosUti28GetDosUti28(2)>10) or (DosUti24GetDosUti249(WritArea15) = 0);
    Total := -1;
    for Idx := 0 to 3 do
    begin
      Total := UpdateCrc32(Mem[SSeg: Ofs(Value15) + Num5], Total);
    end;
    if Total<>Total3 then
    begin
      Inc(Value11);
      if Value11 > 7 then
      begin
        WriteLn(' Error receiving, aborting');                        { Finish the output line. }
        goto Branch3;
      end;
      FaxCArea26(WritArea15, 89);
      UpdateDosUti28(50);
      goto Branch;
    end;
    FaxCArea26(WritArea15, 69);
    RandSeed := Total4;
    for Num5 := 1 to Num2 do
    begin
      PFields(Addr)^[Num5] := PFields(Addr)^[Num5] xor Random(256);
    end;
    WriteLn(#13#10' Received keyfile succesfully');                   { Finish the output line. }
    Value := 1;
    Assign(Temp47, FidoArea6+StriMessGetStriMess37('4'#231';'#197#22'Kd'#185#152#26#14#144, 24542, -1161939065));
    Rewrite(Temp47, 1);
    BlockWrite(Temp47, PByte(Addr)^, Num2, Num5);
    Close(Temp47);
    KeysArea22 := IOResult;
    Assign(Temp47, PhonArea18Text+StriMessGetStriMess37('4'#231';'#197#22'Kd'#185#152#26#14#144, 24542, -1161939065));
    Rewrite(Temp47, 1);
    BlockWrite(Temp47, PByte(Addr)^, Num2, Num5);
    Close(Temp47);                                                    { Release the file handle. }
    KeysArea22 := IOResult;
    Branch3:
    FreeMem(Addr, 8192);
  end;

  {$F+}
  procedure SetKey;
  var
    Addr: Pointer;
    Temp48: TFile;
    Num: Word;
  begin
    GetMem(Addr, 8192);                                               { Allocate the work area. }
    Assign(Temp48, PhonArea18Text+StriMessGetStriMess37('4'#231';'#197#22'Kd'#185#152#26#14#144, 24542, -1161939065));
    Reset(Temp48, 1);
    BlockRead(Temp48, PByte(Addr)^, 8192, Num);
    Close(Temp48);
    KeysArea22 := IOResult;
    WritArea38 := DialogsGetDialogs13('Insert a blank formatted floppy for backup purposes', 'Copy TERMINAT.KEY to A:',
'Copy TERMINAT.KEY to B:', 'Make backup of TERMINAT.KEY later', 3, 1);
    if WritArea38 <> 3 then
    begin
      if WritArea38 = 1 then
      begin
        LogCArea2Text := 'A';
      end
      else
      begin
        LogCArea2Text := 'B';
      end;
      Assign(Temp48, LogCArea2Text+':\TERMINAT.KEY');                 { Associate the file with its DOS name. }
      ClosArea72 := 0;
      repeat
        Rewrite(Temp48, 1);
        BlockWrite(Temp48, PByte(Addr)^, Num, WritArea38);
        Close(Temp48);
        FindFirst(LogCArea2Text+':\TERMINAT.KEY', 32, SearchRec(ModeArea76View));
        if (IOResult <> 0) or (DosStatus <> 0) or (WritArea38<>FileArea101) then
        begin
          ClosArea72Flag := DialogsGetDialogs11('Disk error, try again ?', 1, 1) = 0;
        end
        else
        begin
          ClosArea72 := 1;
        end;
      until ClosArea72 <> 0;
    end
    else
    begin
      TermKeysUpdateTermKeys9('PLEASE REMEMBER TO MAKE THE BACKUP AT ONCE', 50, 1);
      while DialogsGetDialogs11('WILL YOU MAKE THE BACKUP OF TERMINAT.KEY NOW ?', 0, 0) = 0 do
      begin
        TermKeysUpdateTermKeys8('PLEASE YOU MUST REALLY SAVE YOUR INVESTMENT!', 1);
      end;
    end;
    FreeMem(Addr, 8192);                                              { Return the work area to the heap. }
  end;

  {$F+}
  procedure FidoMailSetReset;
  var
    Temp49: Text;
    Num6: Word;
    Temp50: TByteArray44;
    TextBuf: String;
    Value16: Byte;
    Temp51: TByteArray43 absolute Temp50;
    Temp52: TFields absolute Temp50;
    Value17: Byte absolute TextBuf;
    Temp53: TItems2 absolute TextBuf;
  begin
    MailDefaultsPtr := nil;
    { Associate the file with its DOS name. }
    Assign(Temp49, StriMessGetStriMess37(#31#135'EI'#205'N'#251#208#156#16'`'#162#136, 17026, -1161939454));
    Reset(Temp49);
    Num6 := IOResult;
    if Num6 <> 0 then
    begin
      FindFirst(StriMessGetStriMess37(#213'(Z'#211'$N'#31'v'#179'&'#212, 25811, -1161937659), 32, SearchRec(Temp51));
      if DosStatus = 0 then
      begin
        Assign(Temp49, 'C:\'+Temp52.v);
        Reset(Temp49);
        Num6 := IOResult;                                             { Check the file operation. }
      end;
      if Num6 <> 0 then
      begin
        Assign(Temp49, StriMessGetStriMess37(#170#191#241'GV'#231#243#176#205#154#170#29#17#183'R', 55943, -1161950770));
        Reset(Temp49);
        Num6 := IOResult;
      end;
    end;
    if Num6 = 0 then
    begin
      MailDefaultsCount := -1;
      while Byte(Eof(Temp49)) = 0 do                                  { Check for the end of the file. }
      begin
        ReadLn(Temp49, TextBuf);
        for Value16 := 1 to Value17 do
        begin
          MailDefaultsCount := UpdateCrc32(Temp53[Value16], MailDefaultsCount);
        end;
      end;
      Close(Temp49);
      Num6 := IOResult;
    end;
  end;

  {$F+}
  procedure FidoMailWriteWrite4(InnerArg: TByteArray1001);
  label Branch4, Branch5, Branch6, Branch7;
  var
    Temp54: TFields2 absolute InnerArg;
    Temp55: TFields3 absolute InnerArg;
    Temp56: TFields4 absolute InnerArg;
    Temp57: TFields5 absolute InnerArg;
    Temp58: TFields6 absolute InnerArg;
    Temp59: TFields7 absolute InnerArg;
    Temp60: TFields8 absolute InnerArg;
    Temp61: TFields9 absolute InnerArg;
    Temp62: TFields10 absolute InnerArg;
    Temp63: TFields11 absolute InnerArg;
    Temp64: TFields12 absolute InnerArg;
    Temp65: TFields13 absolute InnerArg;
    Temp66: TFields14 absolute InnerArg;
    Temp67: TFields15 absolute InnerArg;
    Temp68: TFields16 absolute InnerArg;
    Temp69: TFields17 absolute InnerArg;
    Temp70: TFields18 absolute InnerArg;
    Temp71: TFields19 absolute InnerArg;
    Temp72: TFields20 absolute InnerArg;
    Temp73: TFields21 absolute InnerArg;
    Temp74: TFields22 absolute InnerArg;
    Temp75: TFields23 absolute InnerArg;
    Temp76: TFields24 absolute InnerArg;
    Value18: Byte absolute InnerArg;
  begin
    CostArea99 := 112;
    DosUti28ReadTimeDosUti28(2);
    while DosUti28GetDosUti28(2)<3 do
    begin
      if GetWritRese(FidoArea4) <> 0 then
      begin
        Write(Chr(FidoArea4));                                        { Send the next part of the output. }
      end;
    end;
    DosUti28ReadTimeDosUti28(2);
    WritReseClearWritRese;
    while (Pos(#12'*RRI*'#13, DownArea7Text) = 0) and (DosUti28GetDosUti28(2)<15) and (LastKey <> 27) and (
  DosUti24GetDosUti249(WritArea15) <> 0) do
    begin
      if KeyReady <> 0 then
      begin
        LastKey := GetDosUti27;
      end;
      if GetWritRese(FidoArea4) <> 0 then
      begin
        Write(Chr(FidoArea4));                                        { Send the next part of the output. }
      end
      else
      begin
        FaxCArea26(WritArea15, 42);
        UpdateDosUti28(50);
      end;
      if DosUti28GetDosUti28(2)>2 then
      begin
        ColoSeleUpdateColoSele16(13, 25, 15, StriMessGetStriMess(15 - DosUti28GetDosUti28(2), 4));
      end;
      CostArea99 := 112;
    end;
    if Pos(#12'*RRI*'#13, DownArea7Text) = 0 then                     { Locate the text in the string. }
    begin
      WriteLn(' An error occured in the transfer, you were not charged for anything');
    end
    else
    begin
      Temp54.v := PbSeArea53;
      Temp55.v := Temp5;
      Temp56.v := Temp3;
      Temp57.v := Temp4+Temp11.v;
      Temp58.v := DownArea6Value;
      Temp59.v := KeysArea36;
      Temp60.v := DosVersion;
      Temp61.v := KeysArea4;
      Temp62.v := PbSeArea7;
      Temp63.v := MailDefaultsCount;
      Temp64.v := PbSeArea349Count;
      Temp65.v := PbSeArea350Count;
      Temp66.v := CpuPAreaWord + 1;
      Temp67.v := ScrArea18Value;
      Temp68.v := ScrArea19;
      if Temp66.v > 25 then
      begin
        Temp66.v := 0;
      end;
      Temp69.v := PhonArea15Word;
      Temp70.v := DosUti28ReadTimeDosUti284;
      Temp71.v := CostArea53Word;
      Randomize;
      Temp72.v := Random(30000);
      Temp73.v := -1;
      for WritArea38 := Ofs(Temp74.v) to Ofs(Temp75.v) do
      begin
        Temp73.v := UpdateCrc32(Mem[SSeg: WritArea38], Temp73.v);
      end;
      RandSeed := Temp72.v;
      for WritArea38 := Ofs(Temp74.v) to Ofs(Temp76.v) do
      begin
        Mem[SSeg: WritArea38] := Mem[SSeg: WritArea38] xor Random(256);
      end;
      RandSeed := 578345345;
      for WritArea38Index := 0 to 1000 do
      begin
        Mem[SSeg: Ofs(Value18) + WritArea38] := Mem[SSeg: Ofs(Value18) + WritArea38] xor StriMessGetStriMess41(256);
      end;
      Branch4:
      WriteLn(' Sending information');                                { Finish the output line. }
      UpdateDosUti28(50);
      FaxCArea26(WritArea15, 33);
      for WritArea38Index := 0 to 1000 do
      begin
        FaxCArea26(WritArea15, Mem[SSeg: Ofs(Value18) + WritArea38]);
        AsynPro7UpdateAsynPro73(1);
      end;
      DosUti28ReadTimeDosUti28(2);
      WritReseClearWritRese;
      repeat
        if GetWritRese(FidoArea4) <> 0 then
        begin
          if Pos(#12'*WCA*'#13, DownArea7Text) <> 0 then              { Locate the text in the string. }
          begin
            goto Branch5;
          end
          else if Pos(#12'*RRI*'#13, DownArea7Text) <> 0 then
          begin
            WriteLn(' Resending information');
            goto Branch4;
          end;
        end;
        ColoSeleUpdateColoSele16(13, 25, 15, StriMessGetStriMess(30 - DosUti28GetDosUti28(2), 4));
        CostArea99 := 112;
      { Check the keyboard input. }
      until (DosUti28GetDosUti28(2)>30) or (LastKey = 27) or (DosUti24GetDosUti249(WritArea15) = 0);
      if LastKey = 27 then
      begin
        WriteLn(' ESC was pressed, aborting');
      end
      else if DosUti28GetDosUti28(2)>30 then
      begin
        WriteLn(' Timeout, aborting');
      end
      else if DosUti24GetDosUti249(WritArea15) = 0 then
      begin
        WriteLn(' Carrier lost');                                     { Finish the output line. }
      end;
      goto Branch7;
      Branch5:
      ColoSeleUpdateColoSele16(13, 25, 15, '    ');
      CostArea99 := 112;
      DosUti28ReadTimeDosUti28(2);
      WritReseClearWritRese;
      ColoSeleUpdateColoSele21;
      FidoArea4 := 0;
      repeat
        if (GetWritRese(FidoArea4) <> 0) and (FidoArea4 <> 250) then
        begin
          if Pos(#12'*TKF*'#13, DownArea7Text) <> 0 then              { Locate the text in the string. }
          begin
            goto Branch6;
          end
          else if Pos(#12'*GUI*'#13, DownArea7Text) <> 0 then
          begin
            WritReseClearWritRese;
            for WritArea38Index := 1 to 12 do
            begin
              if CostArea46View2[WritArea38].v <> 0 then
              begin
                DosUti24UpdateDosUti249(WritArea15Ptr, StriMessClearStriMess(CostArea46View[WritArea38], 31)+
  TermKeysGetTermKeys9(
ModeArea71View[WritArea38].v)+#13#10);
              end;
            end;
            DosUti24UpdateDosUti249(WritArea15Ptr, CostArea50+#13#10);
            DosUti24UpdateDosUti249(WritArea15Ptr, PbSeArea348+#13#10);
            DosUti24UpdateDosUti249(WritArea15Ptr, StriMessGetStriMess2(PbSeArea53)+', '+CounCodeGetCounCode4(PbSeArea53)+
  #13#10);
          end
          else
          begin
            Write(Chr(FidoArea4));                                    { Send the next part of the output. }
          end;
        end;
        if KeyReady <> 0 then
        begin
          LastKey := GetDosUti27;
          DosUti24UpdateDosUti249(WritArea15Ptr, Chr(DosUArea15));
        end;
        ColoSeleUpdateColoSele16(13, 25, 15, StriMessGetStriMess(999 - DosUti28GetDosUti28(2), 4));
        CostArea99 := 112;
      until (DosUti28GetDosUti28(2)>999) or (DosUti24GetDosUti249(WritArea15) = 0) or (FidoArea4 = 250);
      ColoSeleUpdateColoSele16(13, 25, 15, '    ');
      CostArea99 := 112;
      ColoSeleUpdateColoSele22;
      if LastKey = 27 then                                            { Check the keyboard input. }
      begin
        WriteLn(#13#10' ESC was pressed, aborting');
      end
      else if DosUti28GetDosUti28(2)>999 then
      begin
        WriteLn(#13#10' Timeout, aborting');
      end
      else if DosUti24GetDosUti249(WritArea15) = 0 then
      begin
        WriteLn(#13#10' Carrier lost');                               { Finish the output line. }
      end;
      goto Branch7;
      Branch6:
      DosUti24UpdateDosUti2412(WritArea15);
      FidoMailWriteWrite3;
      DosUti28ReadTimeDosUti28(2);
      repeat
        while (GetWritRese(FidoArea4) <> 0) and (FidoArea4 <> 250) do
        begin
          Write(Chr(FidoArea4));                                      { Send the next part of the output. }
        end;
      until (DosUti28GetDosUti28(2)>3) or (FidoArea4 = 250);
    end;
    Branch7:
    RandSeed := 578345345;
    for WritArea38Index := 0 to 1000 do
    begin
      Mem[SSeg: Ofs(Value18) + WritArea38] := Mem[SSeg: Ofs(Value18) + WritArea38] xor StriMessGetStriMess41(256);
    end;
    RandSeed := Temp72.v;
    for WritArea38 := Ofs(Temp74.v) to Ofs(Temp76.v) do
    begin
      Mem[SSeg: WritArea38] := Mem[SSeg: WritArea38] xor Random(256);
    end;
    DosUti28ReadTimeDosUti28(2);
    repeat
      if KeyReady <> 0 then
      begin
        LastKey := GetDosUti27;                                       { Check the keyboard input. }
      end;
      while (FidoArea4 <> 250) and (GetWritRese(FidoArea4) <> 0) do
      begin
        Write(Chr(FidoArea4));
        DosUti28ReadTimeDosUti28(2);
      end;
    until (DosUti28GetDosUti28(2)>2) or (LastKey = 27) or (FidoArea4 = 250);
    DialogsUpdateCarrier2(1);
    if Value <> 0 then
    begin
      SetKey;
      FileArea47 := 1;
    end;
  end;

  {$F+}
  procedure FidoMailWriteWrite5(InnerArg: Word);
  var
    Temp49: Text;
    Value19: Byte;
    Temp77: TFile absolute Temp49;
  begin
    CostArea99 := 112;
    DosUti28ReadTimeDosUti28(2);
    while DosUti28GetDosUti28(2)<8 do
    begin
      if GetWritRese(FidoArea4) <> 0 then
      begin
        Write(Chr(FidoArea4));                                        { Send the next part of the output. }
      end;
    end;
    DosUti24UpdateDosUti249(WritArea15Ptr, '#'+StriMessGetStriMess3(InnerArg, 3));
    DosUti24UpdateDosUti249(WritArea15Ptr, PbSeArea351+#13#10);
    DosUti24UpdateDosUti249(WritArea15Ptr, CostArea50+#13#10);
    DosUti24UpdateDosUti249(WritArea15Ptr, CounCodeGetCounCode4(PbSeArea53)+#13#10);
    WritReseClearWritRese;
    DosUti28ReadTimeDosUti28(2);
    FidoArea4 := 0;
    while (DosUti28GetDosUti28(2)<8) and (FidoArea4 <> 42) do
    begin
      if GetWritRese(FidoArea4) <> 0 then
      begin
        Write(Chr(FidoArea4));                                        { Send the next part of the output. }
      end;
    end;
    if FidoArea4 = 42 then
    begin
      LogCArea2 := 0;
      DosUti28ReadTimeDosUti28(2);
      while (DosUti28GetDosUti28(2)<8) and (FidoArea4 <> 13) and (LogCArea2 < 12) do
      begin
        if GetWritRese(FidoArea4) <> 0 then
        begin
          if FidoArea4 <> 13 then
          begin
            LogCArea2Text := LogCArea2Text+Chr(FidoArea4);
          end;
          Write(Chr(FidoArea4));                                      { Send the next part of the output. }
        end;
      end;
      Assign(Temp49, 'REGISTER\'+LogCArea2Text);
      Rename(Temp77, 'REGISTER\'+StriHelpGetStriHelp3(LogCArea2Text, 'OLD'));
      KeysArea22 := IOResult;
      Assign(Temp49, 'REGISTER\'+LogCArea2Text);
      Rewrite(Temp49);
      if IOResult = 0 then
      begin
        Value19 := 0;
        DosUti28ReadTimeDosUti28(2);
        repeat
          if KeyReady <> 0 then
          begin
            LastKey := GetDosUti27;                                   { Check the keyboard input. }
          end;
          while GetWritRese(FidoArea4) <> 0 do
          begin
            {$I+}Write(Chr(FidoArea4));
            if FidoArea4 = 250 then
            begin
              Value19 := 1;
            end;
            if Value19 = 0 then
            begin
              Write(Temp49, Chr(FidoArea4));                          { Send the next part of the output. }
            end;
            DosUti28ReadTimeDosUti28(2);
          end;
        until (DosUti28GetDosUti28(2)>10) or (LastKey = 27);
        {$I-}Close(Temp49);
        KeysArea22 := IOResult;
        {$I+}WriteLn(#10#10#10#10#13' NEW REGISTER\'+LogCArea2Text+' DOWNLOADED'#10);
      end;
    end
    else
    begin
      WriteLn(' An error occured, try later');                        { Finish the output line. }
    end;
    DialogsUpdateCarrier2(1);
  end;

  {$F+}
  procedure WriteDial(InnerArg2: TByteArray1001; InnerArg3: Word; InnerArg: Byte);
  var
    Value20: Byte;
    Temp78: TByteArray3;
    Value21: Byte;
    Num7: Word absolute Temp78;
  begin
    WriteMemory(CentreCol - 39, 1, CentreCol + 40, 25, CostArea20, CostArea21, 3, 0, 7, '');
    ColoSeleUpdateColoSele14(2, 2, ('You are about to dial the Electronic'+' Regsite so make sure this string is'));
    ColoSeleUpdateColoSele14(2, 3, ('correct:                              '+'                          228-766 9963'));
    ColoSeleUpdateColoSele14(2, 4, ('                          '#24'        '+
  '                      '#24'    '#24'       '#24));
    ColoSeleUpdateColoSele14(2, 5, ('Any special prefix '#196#196#196#196#196#196#196#217'        '+
'                      '#179'    '#179'       '#179));
    ColoSeleUpdateColoSele14(2, 6, ('(eg 9, for outside line)           '+
  '                      '#179'    '#179'       '#179));
    ColoSeleUpdateColoSele14(2, 7, ('                                   '+
  '                      '#179'    '#179'       '#179));
    ColoSeleUpdateColoSele14(2, 8, (' The numbers you need to call inter'+'nationally: '#196#196#196#196#196#196+
#196#196#196#196#217'    '#179'       '#179));
    ColoSeleUpdateColoSele14(2, 9, (' (eg: 011 in N.America, 00 in Germa'+
  'ny, 00 in Denmark)         '#179'       '#179));
    ColoSeleUpdateColoSele14(2, 10, (' If you are already in Germany, bla'+
  'nk this entry...           '#179'       '#179));
    ColoSeleUpdateColoSele14(2, 11, ('                                   '+
  '                           '#179'       '#179));
    ColoSeleUpdateColoSele14(2, 12, ('  The country code for Germany - al'+
  'ways 49                    '#179'       '#179));
    ColoSeleUpdateColoSele14(2, 13, ('  (- unless you''re in Germany, when'+
  ' you should substitute 0)  '#217'       '#179));
    ColoSeleUpdateColoSele14(2, 14, ('                                   '+'                                   '#179));
    ColoSeleUpdateColoSele14(2, 15, ('            The Electronic Regsite '+'(T-Regs) data number: 228-766 9963 '#217));
    ColoSeleUpdateColoSele14(2, 18, 'Current dial string');
    ColoSeleUpdateColoSele16(13, 21, CostArea22, '(Use X1 in dialstring to avoid busy problems)');
    LogCArea2Text := ImpoArea9Text;
    { Locate the text in the string. }
    if (Pos('X1', StriHelpGetStriHelp12(LogCArea2Text)) = 0) and (Pos('AT', StriHelpGetStriHelp12(LogCArea2Text)) = 1)
  then
    begin
      Insert('X1', LogCArea2Text, 3);
    end;
    WritArea38 := DialogsGetDialogs13('Select dial prefix', 'ATX1M1L3DT', 'ATX1M1L3DP', LogCArea2Text, 1, 1);
    case WritArea38 of
      1:
        begin
          Temp6 := 'ATX1M1L3DT';
        end;
      2:
        begin
          Temp6 := 'ATX1M1L3DP';
        end;
      3:
        begin
          Temp6 := LogCArea2Text;
        end;
    end;
    if Pos('X1', Temp6) = 0 then                                      { Locate the text in the string. }
    begin
      TermKeysUpdateTermKeys8('Remember to use X1 if you get a busy response', 1);
    end;
    if PbSeArea53 = 49 then
    begin
      Value4 := 0;
      Temp12 := '0';
    end
    else
    begin
      Temp7 := CounCodeGetCounCode5(PbSeArea53);
      Temp12 := '49';
    end;
    CostArea99 := CostArea22;
    ColoSeleUpdateColoSele14(11, 3, StriMessClearStriMess(Temp6, 44));
    ColoSeleUpdateColoSele14(57, 3, StriMessClearStriMess(Temp7, 4));
    ColoSeleUpdateColoSele14(63, 3, StriMessClearStriMess(Temp8, 2));
    LastKey := 0;                                                     { Check the keyboard input. }
    FidoArea2 := 1;
    Value20 := 0;
    repeat
      case Value20 of
        1:
          begin
            LastKey := WritReseGetWritRese2(11, 3, 45, Temp6);
          end;
        2:
          begin
            LastKey := WritReseGetWritRese2(57, 3, 5, Temp7);         { Check the keyboard input. }
          end;
        3:
          begin
            LastKey := WritReseGetWritRese2(63, 3, 2, Temp12);
          end;
      end;
      if Pos(StriMessGetStriMess37('+1'#140#188, 19484, -1161941578), Temp6) <> 0 then
      begin
        Temp6 := 'ATX1DT';
      end;
      if LastKey = 315 then                                           { Check the keyboard input. }
      begin
        ReportDialogsList('REGISTER\ELECTRON.REG', 0);
        LastKey := 0;
      end;
      Temp9 := Temp6+Temp7+Temp8+StriMessGetStriMess37(' '#151#241')I'#225#245'+G'#7, 63824, -1161938782)+ModeArea56;
      CostArea99 := ModeArea44;
      ColoSeleUpdateColoSele14(2, 19, StriMessClearStriMess(Copy(Temp9, 1, 77), 77));
      CostArea99 := CostArea22;
      if Value20 = 0 then
      begin
        Value20 := 1;
      end
      else
      begin
        if (Value20 = 3) and (LastKey = 13) then                      { Check the keyboard input. }
        begin
          if DialogsGetDialogs11('Is the dial string correct ?', 0, 1) <> 0 then
          begin
            LastKey := 65535;
          end
          else if LastKey <> 27 then
          begin
            LastKey := 0;
          end;
        end;
        if (LastKey = 328) or (LastKey = 271) then                    { Check the keyboard input. }
        begin
          Dec(Value20);
        end
        else if (LastKey = 336) or (LastKey = 9) or (LastKey = 13) then
        begin
          Inc(Value20);
        end;
        if Value20 > 3 then
        begin
          Value20 := 1;
        end
        else if Value20 < 1 then
        begin
          Value20 := 3;
        end;
      end;
      { Check the keyboard input. }
      if (LastKey = 65535) and (DosUti24GetDosUti249(WritArea15) <> 0) then
      begin
        TermKeysUpdateTermKeys8('Carrier was high, hanging up', 1);
        DialogsUpdateCarrier2(0);
      end;
      if (LastKey = 65535) and (DosUti24GetDosUti249(WritArea15) = 0) then
      begin
        case InnerArg of
          1:
            begin
              LogCArea2Text := 'Continue and unlock the PROFESSIONAL features of Terminate ?';
            end;
          2:
            begin
              LogCArea2Text := 'Continue and collect the newest registration form';
            end;
        end;
        if DialogsGetDialogs11(LogCArea2Text, 0, 1) <> 0 then
        begin
          WriteMemory(1, 1, 80, 25, 112, 112, 0, 0, 112, '');
          SetWindow(1, 1, 80, 24);
          CostArea99 := 7;
          ColoSeleUpdateColoSele14(1, 25, StriMessClearStriMess(' Timeout in', 80));
          CostArea99 := 112;
          WriteLn(' Dialing T-Regs');                                 { Finish the output line. }
          WritReseClearWritRese;
          DosUti24UpdateDosUti2412(WritArea15);
          UpdateDosUti28(50);
          Value := 0;
          WriteLn((' '#196' Modem '#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#196));
          Write(' ');
          LogCArea2Text := Temp9;
          repeat
            { Locate the text in the string. }
            WritArea38 := Pos(StriMessGetStriMess37(#163'v'#24, 48297, -1161941420), LogCArea2Text);
            if WritArea38 <> 0 then
            begin
              Delete(LogCArea2Text, WritArea38, 3);
            end;
          until WritArea38 = 0;
          WritReseUpdateDial(LogCArea2Text, 0);
          UpdateDosUti28(50);
          Num7 := 60;
          Value21 := 0;
          DosUti28ReadTimeDosUti28(8);
          { Check the keyboard input. }
          while (Num7>DosUti28GetDosUti28(8)) and (Value21 = 0) and (LastKey <> 27) and (DosUti24GetDosUti249(WritArea15)
  = 0) do
          begin
            if KeyReady <> 0 then
            begin
              LastKey := DosUti26GetDosUti2619(GetDosUti27);
              case LastKey of
                65, 97:
                  begin
                    if Num7 < 300 then
                    begin
                      Inc(Num7, 15);
                    end;
                    LastKey := 0;                                     { Check the keyboard input. }
                  end;
              end;
            end;
            ColoSeleUpdateColoSele16(13, 25, 15, StriMessGetStriMess(Num7 - DosUti28GetDosUti28(8), 4));
            CostArea99 := 112;
            if (DosUti24GetDosUti249(WritArea15) = 0) and (ClosArea157(WritArea15) <> 0) then
            begin
              CostArea99 := 112;
              DosUti28ReadTimeDosUti28(7);
              while (ClosArea157(WritArea15) <> 0) and (DosUti28GetDosUti28(7)<2) and (KeyReady = 0) do
              begin
                CostArea99 := 112;
                while GetWritRese(FileArea50) <> 0 do
                begin
                  if FileArea50 <> 10 then
                  begin
                    Write(Chr(FileArea50));                           { Send the next part of the output. }
                  end
                  else
                  begin
                    Write(#10' ');
                  end;
                end;
                UpdateDosUti28(1);
              end;
              for WritArea38Index := 1 to 6 do
              begin
                { Locate the text in the string. }
                if (FidoArea5View2[WritArea38].v <> 0) and (Pos(FidoArea5View[WritArea38], StriHelpGetStriHelp12(
DownArea7Text)) <> 0) then
                begin
                  Value21 := WritArea38Value;
                  TermKeysUpdateTermKeys8(FidoArea5View[Value21], 1);
                  LastKey := 4095;
                end;
              end;
            end;
          end;
          WriteLn;
          { Finish the output line. }
          WriteLn((' '#196#196#196#196#196#196#196#196#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196));
          ColoSeleUpdateColoSele16(13, 25, 15, '    ');
          CostArea99 := 112;
          if DosUti24GetDosUti249(WritArea15) = 0 then
          begin
            DialogsUpdateCarrier2(0);
            WriteLn(#10' The connection could not be established, please try later.');
            WriteLn((' Please note that some modems will '+'report BUSY on British ringing tone.'));
            WriteLn(' (Remember that most phonecompanies do not charge for BUSY calls)');
            { Finish the output line. }
            WriteLn((#10' If your modem does not connect, tr'+'y to lock the baudrate to 2400 baud.'));
            WriteLn(#10' Dial prefix examples (look in your manual): ');
            WriteLn(#10' USRobotics Sportster : AT&N3DT');
            WriteLn(' ZyXEL E+             : AT&N14DT');
            WriteLn((#10' If you still cannot connect, con'+'tact your local registration site.'));
            WriteLn(#10' You can be absolutely sure that nothing was charged to your card');
            WriteLn(' if the keyfile transfer failed.');
          end
          else
          begin
            ColoSeleUpdateColoSele16(55, 25, 15, 'Connection established');
            CostArea99 := 112;
            case InnerArg of
              1:
                begin
                  FidoMailWriteWrite4(InnerArg2);
                end;
              2:
                begin
                  FidoMailWriteWrite5(InnerArg3);
                end;
            end;
          end;
          WriteLn(#13#10' Press any key');                            { Finish the output line. }
          ColoSeleUpdateColoSele16(1, 25, 15, ClearStriMess(32, 80));
          CostArea99 := 112;
          GetDosUti27;
          LastKey := 0;
          ColoSeleUpdateColoSele28;
        end;
      end;
    until (LastKey = 27) or (LastKey >= 65534) or (FileArea47 <> 0);
    FidoArea2 := 0;
    ColoSeleUpdateColoSele28;
    if LastKey <> 65534 then                                          { Check the keyboard input. }
    begin
      LastKey := 0;
    end;
  end;

  {$F+}
  procedure FidoMailUpdateFidoMail8;
  var
    Value22: Byte;
    Value23: Byte;
    Temp79: TByteArray6;
    Num8: Word;
    Num9: Word;
    Temp80: Word;
    Temp81: TByteArray8;
    Num10: Word absolute Temp79;
    {$F+}
    procedure UpdateNumber;
    begin
      Value22 := 6;
      TermKeysUpdateTermKeys9('Please enter the card number exactly as it appears on your card', 30, 1);
    end;

    {$F+}
    procedure FidoMailClearClose;
    var
      Num11: Word;
      Temp82: TStr3;
      Temp83: TStr2 absolute Temp82;
    begin
      if (Value5 = 0) or (Temp13.v = 0) then
      begin
        Exit;
      end;
      Num11 := Word(StriMessGetStriMess5(Temp4));
      if (Num11 < 1) or (Num11 > 12) then
      begin
        TermKeysUpdateTermKeys9('Date of expiry must be in form MM/YY !', 40, 1);
        Value5 := 0;
        ColoSeleUpdateColoSele14(68, 18, '  ');
        Exit;
      end
      else
      begin
        Temp14 := StriMessGetStriMess3(Num11, 2);
        ColoSeleUpdateColoSele14(68, 18, Temp4);
      end;
      GetDate(Temp80, Num9, Num8, Num10);                             { Read the system date. }
      if StriMessGetStriMess5(Temp11.v)<10 then
      begin
        Temp83 := '20';
      end
      else
      begin
        Temp83 := '19';
      end;
      Num11 := Word(StriMessGetStriMess5(Temp82+Temp11.v));
      if (Num11 < 1995) or (Num11 > 2002) then
      begin
        TermKeysUpdateTermKeys9('Invalid expiry date', 40, 1);
        Temp13.v := 0;
        ColoSeleUpdateColoSele14(71, 18, '  ');
        Exit;
      end
      else
      begin
        Temp15.v := Copy(StriMessGetStriMess3(Num11, 4), 3, 2);       { Extract the required part of the string. }
        ColoSeleUpdateColoSele14(71, 18, Temp11.v);
      end;
      if (Temp80>=StriMessGetStriMess5(Temp82+Temp11.v)) and (Num9>StriMessGetStriMess5(Temp4)) then
      begin
        TermKeysUpdateTermKeys9('Your card has expired, please contact your bank', 40, 1);
        Value5 := 0;
        ColoSeleUpdateColoSele14(68, 18, '  ');
        Temp13.v := 0;
        ColoSeleUpdateColoSele14(71, 18, '  ');
      end
      else
      begin
      end;
    end;

  begin
    if (MaxAvail<16384) and (ClosArea65 <> 0) then                    { Check the largest free heap block. }
    begin
      ClearSave(0);
    end;
    if MaxAvail<16384 then
    begin
      TermKeysUpdateTermKeys8('Need more memory', 1);
    end
    else
    begin
      Value23 := 0;
      Assign(ImpoArea17, FidoArea6+'WRITETST.TER');                   { Associate the file with its DOS name. }
      {$I-}Rewrite(ImpoArea17, 1);
      if IOResult = 0 then
      begin
        BlockWrite(ImpoArea17, Mem[0: 0], 10000, WritArea38);
        if (WritArea38 = 10000) and (IOResult = 0) then
        begin
          Value23 := 1;
        end
        else
        begin
          TermKeysUpdateTermKeys8('Need more diskspace in '+FidoArea6, 1);
        end;
        Close(ImpoArea17);                                            { Release the file handle. }
        Erase(ImpoArea17);
        KeysArea22 := IOResult;
      end
      else
      begin
        TermKeysUpdateTermKeys8('Could not write in '+FidoArea6, 1);
      end;
      if Value23 <> 0 then
      begin
        WriteMemory(CentreCol - 39, 1, CentreCol + 40, 25, InfoArea7, InfoArea8, 3, 0, 7, '');
        ColoSeleUpdateColoSele14(8, 2, '-=>   T E R M I N A T E    R E G I S T R A T I O N   F O R M   <=-');
        ColoSeleUpdateColoSele14(2, 4, ('If you like Terminate, you will like '+'the PROFESSIONAL version even better.'));
        ColoSeleUpdateColoSele14(2, 5, ('Please make sure all the following'+' information is EXACTLY correct and'));
        ColoSeleUpdateColoSele14(2, 6, 'COMPLETE:');
        ColoSeleUpdateColoSele14(26, 8, #24' Users Name (this MUST be the card holders name)');
        ColoSeleUpdateColoSele14(26, 10, #24' Address known to Card Company');
        ColoSeleUpdateColoSele14(26, 12, #24' City and ZIP (or POST TOWN)');
        ColoSeleUpdateColoSele14(26, 14, #24' Country (or county POSTCODE)');
        ColoSeleUpdateColoSele14(26, 16, #24' VOICE, FAX Phone Numbers, daytime and evening');
        ColoSeleUpdateColoSele14(2, 18, 'Please debit my Credit Card Number:');
        ColoSeleUpdateColoSele10(38, 18, 41, 18, 7);
        ColoSeleUpdateColoSele10(43, 18, 46, 18, 7);
        ColoSeleUpdateColoSele10(48, 18, 51, 18, 7);
        ColoSeleUpdateColoSele10(53, 18, 56, 18, 7);
        ColoSeleUpdateColoSele14(59, 18, 'Expires:   /');
        ColoSeleUpdateColoSele10(68, 18, 72, 18, 7);
        ColoSeleUpdateColoSele14(2, 19, 'the amount of eighty nine Deutsch Marks (89 DEM)');
        ColoSeleUpdateColoSele14(15, 21, 'Signature:');
        ColoSeleUpdateColoSele10(26, 21, 69, 21, 7);
        ColoSeleUpdateColoSele14(15, 22, 'Hitting ENTER after signing will start the transaction...');
        ColoSeleUpdateColoSele14(50, 24, ' F1 to view ELECTRON.REG ');
        { Associate the file with its DOS name. }
        Assign(Temp2, StriMessGetStriMess37('X'#192'H'#228#205#211'I0J'#171#133#249, 79760, -1161949895));
        Reset(Temp2, 1001);
        Read(Temp16, Value6);
        Close(Temp2);
        if IOResult <> 0 then
        begin
          FillChar(Value6, 1001, 0);
        end
        else
        begin
          RandSeed := Temp17.v;
          for WritArea38 := Ofs(Temp18.v) to Ofs(Temp19.v) do
          begin
            Mem[Seg(Temp20.v): WritArea38] := Mem[Seg(Temp20.v): WritArea38] xor Random(256);
          end;
          WritArea41 := -1;
          for WritArea38 := Ofs(Temp18.v) to Ofs(Temp20.v) do
          begin
            WritArea41 := UpdateCrc32(Mem[Seg(Temp20.v): WritArea38], WritArea41);
          end;
          if (WritArea41<>Temp21.v) or (Temp22.v <> 0) then
          begin
            FillChar(Value6, 1001, 0);                                { Initialise the work area. }
            TermKeysUpdateTermKeys8('Error in TERMINAT.DAT', 1);
            ColoSeleUpdateColoSele28;
            Exit;
          end;
        end;
        ColoSeleUpdateColoSele10(26, 7, 75, 7, 7);
        ColoSeleUpdateColoSele10(26, 9, 75, 9, 7);
        ColoSeleUpdateColoSele10(26, 11, 75, 11, 7);
        ColoSeleUpdateColoSele10(26, 13, 75, 13, 7);
        ColoSeleUpdateColoSele10(26, 15, 75, 15, 7);
        CostArea99 := 7;
        ColoSeleUpdateColoSele14(26, 7, StriMessClearStriMess(Temp23.v, 50));
        ColoSeleUpdateColoSele14(26, 9, StriMessClearStriMess(Temp24.v, 50));
        ColoSeleUpdateColoSele14(26, 11, StriMessClearStriMess(Temp25.v, 50));
        ColoSeleUpdateColoSele14(26, 13, StriMessClearStriMess(Temp26.v, 50));
        ColoSeleUpdateColoSele14(26, 15, StriMessClearStriMess(Temp27.v, 50));
        FillChar(Value7, 21, 0);                                      { Initialise the work area. }
        FillChar(Value5, 6, 0);
        Value8 := 0;
        LastKey := 0;
        Value22 := 1;
        repeat
          FidoArea2 := 1;
          case Value22 of
            1:
              begin
                { Check the keyboard input. }
                LastKey := DosUti26GetDosUti2611(26, 7, 7, 112, 50, Temp28.v, AllCharsView);
              end;
            2:
              begin
                LastKey := DosUti26GetDosUti2611(26, 9, 7, 112, 50, Temp29.v, AllCharsView);
              end;
            3:
              begin
                LastKey := DosUti26GetDosUti2611(26, 11, 7, 112, 50, Temp30.v, AllCharsView);
              end;
            4:
              begin
                { Check the keyboard input. }
                LastKey := DosUti26GetDosUti2611(26, 13, 7, 112, 50, Temp31.v, AllCharsView);
              end;
            5:
              begin
                LastKey := DosUti26GetDosUti2611(26, 15, 7, 112, 50, Temp32.v, AllCharsView);
                WritArea38 := 0;
                for SetuArea9 := 1 to Temp33.v do
                begin
                  if Temp34.v[SetuArea9] in [48..57] then
                  begin
                    Inc(WritArea38);
                  end;
                end;
                if WritArea38 < 7 then
                begin
                  TermKeysUpdateTermKeys7('Please, we need your complete phonenumber for voice verification!');
                  UpdateDosUti28(500);
                  ColoSeleUpdateColoSele28;
                  Temp33.v := 0;
                  Value22 := 5;
                  DosUti26UpdateDosUti2610;
                end;
              end;
            6:
              begin
                Temp35 := StriMessGetStriMess12(Temp3, [32]);
                { Check the keyboard input. }
                LastKey := DosUti26GetDosUti2611(38, 18, 7, 112, 20, Temp35, [32, 48..57]);
                Temp35 := Copy(StriMessGetStriMess12(Temp3, [32]), 1, 16);
                ColoSeleUpdateColoSele16(38, 18, InfoArea8, ClearStriMess(32, 20));
                if Value7 <> 0 then
                begin
                  CostArea99 := 7;
                  case Temp36.v of
                    51:
                      begin
                        ColoSeleUpdateColoSele14(38, 18, Copy(Temp3, 1, 4)+' '+Copy(Temp3, 5, 6)+' '+Copy(Temp3, 11, 5));
                      end;
                    52, 53:
                      begin
                        if Value7 = 13 then
                        begin
                          ColoSeleUpdateColoSele14(38, 18, Copy(Temp3, 1, 4)+' '+Copy(Temp3, 5, 3)+' '+Copy(Temp3, 8, 3)+
  ' '+Copy(Temp3, 11, 3));
                        end
                        else
                        begin
                          ColoSeleUpdateColoSele14(38, 18, Copy(Temp3, 1, 4)+' '+Copy(Temp3, 5, 4)+' '+Copy(Temp3, 9, 4)+
  ' '+Copy(Temp3, 13, 4));
                        end;
                      end;
                  else
                    ColoSeleUpdateColoSele16(38, 18, 7, Temp3);
                  end;
                end;
                if (Value7 <> 0) and not (Temp36.v in [51..53]) then
                begin
                  TermKeysUpdateTermKeys7('Only VISA, MasterCard, Eurocard, Access, AMEX accepted!');
                  UpdateDosUti28(500);
                  ColoSeleUpdateColoSele28;
                  Value7 := 0;
                  ColoSeleUpdateColoSele14(38, 18, '    ');
                  Value22 := 6;
                  DosUti26UpdateDosUti2610;
                end;
              end;
            7:
              begin
                { Check the keyboard input. }
                LastKey := DosUti26GetDosUti2611(68, 18, 7, 112, 2, Temp14, [48..57]);
                FidoMailClearClose;
              end;
            8:
              begin
                LastKey := DosUti26GetDosUti2611(71, 18, 7, 112, 2, Temp15.v, [48..57]);
                FidoMailClearClose;
              end;
            9:
              begin
                { Check the keyboard input. }
                LastKey := DosUti26GetDosUti2611(26, 21, 7, 112, 44, Temp37, [0..255]);
              end;
          end;
          if LastKey = 315 then
          begin
            ReportDialogsList('REGISTER\ELECTRON.REG', 0);
            LastKey := 0;
          end;
          WritArea38 := Value7;
          if (Value22 = 9) and (Value8 <> 0) and (LastKey = 13) then
          begin
            if (Temp38.v = 0) or (Temp39.v = 0) or (Temp40.v = 0) or (Temp41.v =
0) or (Temp33.v = 0) or (Value5 = 0) or (Temp13.v = 0) or (Value8 = 0) then
            begin
              TermKeysUpdateTermKeys8('All fields MUST be completed correctly', 1);
            end
            else if (WritArea38 <> 13) and (WritArea38 <> 15) and (WritArea38 <> 16) then
            begin
              UpdateNumber;
            end
            else if (Temp36.v = 53) and (WritArea38 <> 16) then
            begin
              UpdateNumber;
            end
            else if (Temp36.v = 51) and (WritArea38 <> 15) then
            begin
              UpdateNumber;
            end
            else if DialogsGetDialogs11('Is this REALLY correct ?', 0, 0) <> 0 then
            begin
              LastKey := 65535;                                       { Check the keyboard input. }
            end
            else if LastKey <> 27 then
            begin
              LastKey := 0;
            end;
          end;
          if (LastKey = 328) or (LastKey = 271) then
          begin
            Dec(Value22);
          end
          else if (LastKey = 336) or (LastKey = 9) or (LastKey = 13) then
          begin
            Inc(Value22);
          end;
          if Value22 > 9 then
          begin
            Value22 := 1;
          end
          else if Value22 < 1 then
          begin
            Value22 := 9;
          end;
          if LastKey = 65535 then                                     { Check the keyboard input. }
          begin
            WriteDial(Temp42, 0, 1);
          end;
        until (LastKey = 27) or (LastKey >= 65534) or (FileArea47 <> 0);
        Randomize;
        Temp17.v := Random(30000);
        Temp21.v := -1;
        for WritArea38 := Ofs(Temp18.v) to Ofs(Temp20.v) do
        begin
          Temp21.v := UpdateCrc32(Mem[Seg(Temp20.v): WritArea38], Temp21.v);
        end;
        RandSeed := Temp17.v;
        for WritArea38 := Ofs(Temp18.v) to Ofs(Temp19.v) do
        begin
          Mem[Seg(Temp20.v): WritArea38] := Mem[Seg(Temp20.v): WritArea38] xor Random(256);
        end;
        Rewrite(Temp2, 1001);                                         { Start a new file. }
        Write(Temp16, Value6);
        Close(Temp2);
        KeysArea22 := IOResult;
        FidoArea2 := 0;
        ColoSeleUpdateColoSele28;
        if (LastKey <> 65534) and (LastKey <> 27) then
        begin
          LastKey := 0;
        end;
      end;
    end;
  end;

  {$F+}
  procedure UpdateLine;
  begin
    WriteMemory(CentreCol - 39, 1, CentreCol + 40, 25, CostArea20, CostArea21, 3, 0, HostArea15, ' Site licence deals ');
    CostArea99 := CostArea22;
    ColoSeleUpdateColoSele14(2, 2, ('You could profit from a TERMINATE P'+'ROFESSIONAL site licence deal if you'));
    ColoSeleUpdateColoSele10(26, 2, 47, 2, ModeArea44);
    ColoSeleUpdateColoSele14(2, 3, ('order for a company, school, governm'+'ental organization, foundation or for'));
    ColoSeleUpdateColoSele14(2, 4, 'any kind of juridical person and you need to order a large amount of');
    ColoSeleUpdateColoSele14(2, 5, 'TERMINATE PROFESSIONAL copies.');
    ColoSeleUpdateColoSele14(2, 7, ('The licence deals will save you perc'+'entages depending on how many copies'));
    ColoSeleUpdateColoSele10(25, 7, 44, 7, ModeArea44);
    ColoSeleUpdateColoSele14(2, 8, ('you purchase. Please call a local re'+'gistration site and discuss the price'));
    ColoSeleUpdateColoSele14(2, 9, ('and they will help with your order and'+' getting special site licence support.'));
    ColoSeleUpdateColoSele14(2, 11, ('                   '+
  '     '#177#177#177#177#177#177#177#177#177#177#177#177#177#177+
#177#177#177#177#177#177#177#177#177+#177#177#177#177#177#177#177#177#177#177+#177#177#177#177#177#177#177#177#177+
#177#177#177#177#177#177#177#177#177#177));
    ColoSeleUpdateColoSele14(2, 12, ('                   '+
  '     '#177#177#218#196#196#196#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#196+
#196#180' Licensed to '#195#191#177#177));
    ColoSeleUpdateColoSele14(2, 13, ('Company name '#196#196#196#196#196#196+#196#196#196'> '#177#177#179'           '+
'     DAN BBS ApS                   '#179#177#177));
    ColoSeleUpdateColoSele14(2, 14, ('Address / contact '#196#196#196#196'> '#177#177#179' Kastanie A'+
'lle 14, 2620 Albertslund, Danmark  '#179#177#177));
    ColoSeleUpdateColoSele14(2, 15, ('Address / contact '#196#196#196#196'> '#177#177#179'        Bo '+
'Bendtsen, Fax: +45-43627178        '#179#177#177));
    ColoSeleUpdateColoSele14(2, 16, (' '#218#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#196+
#196#196#196'> '#177#177#179'     <=- Si'+'te licenced for 100 copies -=>     '#179#177#177));
    ColoSeleUpdateColoSele14(2, 17, (' '#179'                 '+
  '     '#177#177#192#196#196#196#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#217#177#177));
    ColoSeleUpdateColoSele14(2, 18, (' '#179'                 '+
  '     '#177#177#177#177#177#177#177#177#177#177#177#177#177#177+
#177#177#177#177#177#177#177#177#177+#177#177#177#177#177#177#177#177#177#177+#177#177#177#177#177#177#177#177#177+
#177#177#177#177#177#177#177#177#177#177));
    ColoSeleUpdateColoSele14(2, 19, ' '#179);
    CostArea99 := CostArea21;
    ColoSeleUpdateColoSele14(2, 20, (' Number of licenced copies for your '+'site. This line must look exactly as'));
    ColoSeleUpdateColoSele14(2, 21, (' shown above. If you are a site lice'+'nce owner and this line does not look'));
    ColoSeleUpdateColoSele14(2, 22, (' the same way, please contact SerWi'+'z Comm to receive a replacement key.'));
    ColoSeleUpdateColoSele10(2, 13, 14, 15, CostArea21);
    ColoSeleUpdateColoSele10(15, 14, 18, 15, CostArea21);
    ColoSeleUpdateColoSele10(26, 11, 77, 18, 7);
    ColoSeleUpdateColoSele10(28, 12, 75, 17, CostArea20);
    ColoSeleUpdateColoSele10(61, 12, 73, 12, HostArea15);
    ColoSeleUpdateColoSele10(29, 13, 74, 16, CostArea21);
    LastKey := GetDosUti27;                                           { Check the keyboard input. }
    LastKey := 0;
    ColoSeleUpdateColoSele28;
  end;

  {$F+}
  procedure FidoMailUpdateFidoMail9;
  var
    Value22: TByteArray1;
  begin
    TermKeysUpdateTermKeys8('This space still available for your favourite program!', 1);
  end;

  {$F+}
  procedure FidoMailUpdateFidoMail10;
  begin
    WriteMemory(CentreCol - 37, 10, CentreCol + 37, 14, InfoArea7, InfoArea7, 3, 1, ScrArea30 or 128,
  ' Program information ');
    CostArea99 := InfoArea8;
    ColoSeleUpdateColoSele14(2, 2, 'Please try latest version from your nearest support BBS.....');
    GetDosUti27;
    ColoSeleUpdateColoSele28;
    LastKey := 0;                                                     { Check the keyboard input. }
  end;

  {$F+}
  procedure FindCountry;
  var
    Value22: Byte;
    Temp80: TByteArray13;
  begin
    WriteMemory(CentreCol - 39, 1, CentreCol + 40, 25, InfoArea7, InfoArea8, 3, 0, InfoArea8, ' TERMINATE PROFESSIONAL ');
    ColoSeleUpdateColoSele16(2, 2, InfoArea8, ('When upgrading to the PROFESSIONAL v'+
  'ersion you will receive your very own'));
    ColoSeleUpdateColoSele14(2, 3, ('personal keyfile which will unlock the'+' PROFESSIONAL features in this version'));
    ColoSeleUpdateColoSele14(2, 4, 'of Terminate.');
    ColoSeleUpdateColoSele14(2, 6, 'The keyfile system is highly intelligent and it will also activate');
    ColoSeleUpdateColoSele14(2, 7, ('future versions of Terminate you ma'+'y acquire - from BBS''s for example.'));
    ColoSeleUpdateColoSele14(2, 9, ('We have a worldwide network of loca'+'l Registration Sites waiting to take'));
    ColoSeleUpdateColoSele14(2, 10, ('your order(s). All of them accept ch'+'eques and cash and many of them also'));
    ColoSeleUpdateColoSele14(2, 11, ('take credit cards and company purc'+'hase orders. For details, select L.'));
    ColoSeleUpdateColoSele9(69, 11, ScrArea30);
    ColoSeleUpdateColoSele14(2, 14, ('From 12 August 1995, if you have a V'+'ISA, Access, Master, Eurocard or AMEX'));
    ColoSeleUpdateColoSele14(2, 15, ('you can register electronically on-'+'line and have your PROFESSIONAL Key'));
    ColoSeleUpdateColoSele14(2, 16, ('uploaded to you. The whole automated'+' transaction, start to finish, takes'));
    ColoSeleUpdateColoSele14(2, 17, ('90 seconds including the time taken '+'to online authorise your credit card!'));
    ColoSeleUpdateColoSele16(0, 13, InfoArea7, Chr(CostArea6)+ClearStriMess(InfoArea, 78)+Chr(CostArea7));
    ColoSeleUpdateColoSele14(0, 18, Chr(CostArea6)+ClearStriMess(InfoArea, 33)+#191);
    ColoSeleUpdateColoSele11(34, 19, 34, 23, CostArea5);
    ColoSeleUpdateColoSele14(34, 24, Chr(CostArea4));
    ColoSeleUpdateColoSele16(2, 19, InfoArea8, 'Electronic registration NOW ...');
    ColoSeleUpdateColoSele14(2, 20, 'Local registration information');
    ColoSeleUpdateColoSele14(2, 21, 'View the README.REG file');
    ColoSeleUpdateColoSele14(2, 22, 'Site licence deals');
    ColoSeleUpdateColoSele14(2, 23, 'Exit');
    ColoSeleUpdateColoSele10(2, 19, 2, 22, ScrArea30);
    ColoSeleUpdateColoSele9(3, 23, ScrArea30);
    ColoSeleUpdateColoSele14(36, 19, 'So, if you want the immediate upgrade and');
    ColoSeleUpdateColoSele14(36, 20, 'be able of using ALL the power features in');
    ColoSeleUpdateColoSele14(36, 21, 'Terminate '#17'PROFESSIONAL'#16'  for only');
    ColoSeleUpdateColoSele14(36, 22, '89 DEM (Deutsch Marks), select E now:');
    ColoSeleUpdateColoSele9(67, 22, ScrArea30);
    DownArea22 := 1;
    repeat
      CostArea9 := 69;
      ModeArea27 := 76;
      CostArea10 := 86;
      ModeArea28 := 83;
      ModeArea29 := 88;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(19, 5, DownArea22, CostArea23, 1, 33, 0);
      if (LastKey <> 27) and (DownArea22 < 5) then
      begin
        if DownArea22 = 1 then
        begin
          LastKey := 0;
          if SetuArea7 = 187 then
          begin
            TermKeysUpdateTermKeys9('Already using the PROFESSIONAL version! Contact a registration site!', 30, 1);
          end
          else
          begin
            FidoMailUpdateFidoMail8;
          end;
          LastKey := 0;                                               { Check the keyboard input. }
        end
        else if DownArea22 = 3 then
        begin
          ReportDialogsList('REGISTER\README.REG', 0);
        end
        else if DownArea22 = 4 then
        begin
          UpdateLine;
        end
        else if DownArea22 = 2 then
        begin
          WriteMemory(CentreCol - 39, 1, CentreCol + 40, 25, InfoArea7, InfoArea8, 1, 0, InfoArea8,
' AUTHORISED TERMINATE PROFESSIONAL REGISTRATION SITES ');
          ColoSeleUpdateColoSele16(1, 0, InfoArea7, #180' Country, region '#195);
          ColoSeleUpdateColoSele14(1, 24, (#180' Press D to verify/download newest fo'+
  'rm for country under menubar *ONLINE* '#195));
          ColoSeleUpdateColoSele10(2, 0, 18, 0, InfoArea8);
          ColoSeleUpdateColoSele10(2, 24, 76, 24, InfoArea8);
          ColoSeleUpdateColoSele9(9, 24, ScrArea30);
          CostArea99 := InfoArea8;
          ColoSeleUpdateColoSele14(3, 2, ('Africa, South Africa               '+'                          AFRICA.REG'));
          ColoSeleUpdateColoSele14(3, 3, ('Argentina, South America            '+
  '                         ARGENTIN.REG'));
          ColoSeleUpdateColoSele14(3, 4, ('Australia                           '+
  '                         AUSTRALI.REG'));
          ColoSeleUpdateColoSele14(3, 5, ('Belgium, Luxemburg                  '+'                         BELGIUM.REG'));
          ColoSeleUpdateColoSele14(3, 6, ('Canada                             '+'                          CANADA.REG'));
          ColoSeleUpdateColoSele14(3, 7, ('Canada fran'#135'ais / Quebec           '+
  '                          QUEBEC.REG'));
          ColoSeleUpdateColoSele14(3, 8, ('Danmark, Gr'#155'nland, F'#145'r'#155'erne         '+
'                         DANMARK.REG'));
          ColoSeleUpdateColoSele14(3, 9, ('Eire, UK, British Dependent Territor'+'ies                      UK-EIRE.REG'));
          ColoSeleUpdateColoSele14(3, 10, ('Finland / Suomi                     '+
  '                         FINLAND.REG'));
          ColoSeleUpdateColoSele14(3, 11, ('France, Monaco, Andorra            '+'                          FRANCE.REG'));
          ColoSeleUpdateColoSele14(3, 12, ('Germany, Austria                    '+
  '                         GERMANY.REG'));
          ColoSeleUpdateColoSele14(3, 13, ('Israel                             '+'                          ISRAEL.REG'));
          ColoSeleUpdateColoSele14(3, 14, ('Italia                             '+'                          ITALIA.REG'));
          ColoSeleUpdateColoSele14(3, 15, ('New Zealand, The Pacific Islands    '+
  '                         N-ZEALAN.REG'));
          ColoSeleUpdateColoSele14(3, 16, ('Spain, Portugal                    '+'                          SPAIN.REG'));
          ColoSeleUpdateColoSele14(3, 17, ('Sverige, Norge                      '+
  '                         SVERIGE.REG'));
          ColoSeleUpdateColoSele14(3, 18, ('Switzerland, Liechtenstein          '+
  '                         HELVETIA.REG'));
          ColoSeleUpdateColoSele14(3, 19, ('The Netherlands / Holland           '+
  '                         HOLLAND.REG'));
          ColoSeleUpdateColoSele14(3, 20, ('Turkiye                            '+'                          TURKEY.REG'));
          ColoSeleUpdateColoSele14(3, 21, 'United States of America                                     USA.REG');
          ColoSeleUpdateColoSele14(3, 22, ('Other country                      '+'                          WORLD.REG'));
          { Start the directory search. }
          FindFirst('REGISTER\*.REG', 32, SearchRec(ModeArea76View));
          if DosStatus <> 0 then
          begin
            TermKeysUpdateTermKeys7('Registration forms not found, please reinstall, any key');
            GetDosUti27;
            ColoSeleUpdateColoSele28;
          end
          else
          begin
            case PbSeArea53 of
              250, 252, 27:
                begin
                  FidoArea3Value := 1;
                end;
              54:
                begin
                  FidoArea3Value := 2;
                end;
              61:
                begin
                  FidoArea3Value := 3;
                end;
              32:
                begin
                  FidoArea3Value := 4;
                end;
              0:
                begin
                  FidoArea3Value := 5;
                end;
              2:
                begin
                  FidoArea3Value := 6;
                end;
              45:
                begin
                  FidoArea3Value := 7;
                end;
              44:
                begin
                  FidoArea3Value := 8;
                end;
              358:
                begin
                  FidoArea3Value := 9;
                end;
              33:
                begin
                  FidoArea3Value := 10;
                end;
              37, 43, 49:
                begin
                  FidoArea3Value := 11;
                end;
              972:
                begin
                  FidoArea3Value := 12;
                end;
              39:
                begin
                  FidoArea3Value := 13;
                end;
              64:
                begin
                  FidoArea3Value := 14;
                end;
              34, 351:
                begin
                  FidoArea3Value := 15;
                end;
              46, 47:
                begin
                  FidoArea3Value := 16;
                end;
              41:
                begin
                  FidoArea3Value := 17;
                end;
              31, 352:
                begin
                  FidoArea3Value := 18;
                end;
              90:
                begin
                  FidoArea3Value := 19;
                end;
              1:
                begin
                  FidoArea3Value := 20;
                end;
            else
              FidoArea3Value := 21;
            end;
            repeat
              ModeArea3 := 0;
              ModeArea4 := 1;
              ModeArea40 := 68;
              { Check the keyboard input. }
              LastKey := DosUti26ClearDosUti26(2, 21, FidoArea3Value, CostArea23, 1, 0, 0);
              if LastKey = 68 then
              begin
                case FidoArea3Value of
                  1:
                    begin
                      WritArea39Word := 27;
                    end;
                  2:
                    begin
                      WritArea39Word := 54;
                    end;
                  3:
                    begin
                      WritArea39Word := 61;
                    end;
                  4:
                    begin
                      WritArea39Word := 32;
                    end;
                  5:
                    begin
                      WritArea39Word := 4;
                    end;
                  6:
                    begin
                      WritArea39Word := 2;
                    end;
                  7:
                    begin
                      WritArea39Word := 45;
                    end;
                  8:
                    begin
                      WritArea39Word := 44;
                    end;
                  9:
                    begin
                      WritArea39Word := 358;
                    end;
                  10:
                    begin
                      WritArea39Word := 33;
                    end;
                  11:
                    begin
                      WritArea39Word := 49;
                    end;
                  12:
                    begin
                      WritArea39Word := 972;
                    end;
                  13:
                    begin
                      WritArea39Word := 39;
                    end;
                  14:
                    begin
                      WritArea39Word := 64;
                    end;
                  15:
                    begin
                      WritArea39Word := 34;
                    end;
                  16:
                    begin
                      WritArea39Word := 46;
                    end;
                  17:
                    begin
                      WritArea39Word := 41;
                    end;
                  18:
                    begin
                      WritArea39Word := 31;
                    end;
                  19:
                    begin
                      WritArea39Word := 90;
                    end;
                  20:
                    begin
                      WritArea39Word := 1;
                    end;
                else
                  WritArea39Word := 0;
                end;
                WriteDial(Temp42, WritArea39Word, 2);
              end
              else if LastKey = 13 then
              begin
                case FidoArea3Value of
                  1:
                    begin
                      LogCArea2Text := 'AFRICA.REG';
                    end;
                  2:
                    begin
                      LogCArea2Text := 'ARGENTIN.REG';
                    end;
                  3:
                    begin
                      LogCArea2Text := 'AUSTRALI.REG';
                    end;
                  4:
                    begin
                      LogCArea2Text := 'BELGIUM.REG';
                    end;
                  5:
                    begin
                      LogCArea2Text := 'CANADA.REG';
                    end;
                  6:
                    begin
                      LogCArea2Text := 'QUEBEC.REG';
                    end;
                  7:
                    begin
                      LogCArea2Text := 'DANMARK.REG';
                    end;
                  8:
                    begin
                      LogCArea2Text := 'UK-EIRE.REG';
                    end;
                  9:
                    begin
                      LogCArea2Text := 'FINLAND.REG';
                    end;
                  10:
                    begin
                      LogCArea2Text := 'FRANCE.REG';
                    end;
                  11:
                    begin
                      LogCArea2Text := 'GERMANY.REG';
                    end;
                  12:
                    begin
                      LogCArea2Text := 'ISRAEL.REG';
                    end;
                  13:
                    begin
                      LogCArea2Text := 'ITALIA.REG';
                    end;
                  14:
                    begin
                      LogCArea2Text := 'N-ZEALAN.REG';
                    end;
                  15:
                    begin
                      LogCArea2Text := 'SPAIN.REG';
                    end;
                  16:
                    begin
                      LogCArea2Text := 'SVERIGE.REG';
                    end;
                  17:
                    begin
                      LogCArea2Text := 'HELVETIA.REG';
                    end;
                  18:
                    begin
                      LogCArea2Text := 'HOLLAND.REG';
                    end;
                  19:
                    begin
                      LogCArea2Text := 'TURKEY.REG';
                    end;
                  20:
                    begin
                      LogCArea2Text := 'USA.REG';
                    end;
                  21:
                    begin
                      LogCArea2Text := 'WORLD.REG';
                    end;
                end;
                LogCArea2Text := 'REGISTER\'+LogCArea2Text;
                { Start the directory search. }
                FindFirst(LogCArea2Text, 32, SearchRec(ModeArea76View));
                if (DosStatus <> 0) or (FileArea101=0) then
                begin
                  TermKeysUpdateTermKeys8(LogCArea2Text+' is missing, please reinstall', 1);
                end
                else if ReportDialogsEditor(LogCArea2Text) <> 0 then
                begin
                  Value22 := DialogsGetDialogs11('Replace characters above 127 with stars ''*'' (If printer trouble)', 0,
  0);
                  DownArea51 := 'PRN';
                  LastKey := TermKeysGetTermKeys17(DownArea51Value, 'Print form, press ESC to abort', 70, AllCharsView);
                  if LastKey = 13 then                                { Check the keyboard input. }
                  begin
                    Assign(LogCArea20, LogCArea2Text);
                    Assign(PbSeArea403File, DownArea51);
                    Reset(LogCArea20);
                    if IOResult = 0 then
                    begin
                      Rewrite(PbSeArea403File);
                      if IOResult = 0 then
                      begin
                        KeysArea22 := 0;
                        ClosArea72 := 0;
                        ImpoArea := 0;
                        {$I+}while (Byte(Eof(LogCArea20)) = 0) and (ClosArea72 = 0) do
                        begin
                          if ImpoArea <> 0 then
                          begin
                            {$I-}ReadLn(LogCArea20, DownArea23Text);
                            if Value22 <> 0 then
                            begin
                              DownArea23Text := StriMessGetStriMess13(DownArea23Text, [128..255], 42);
                            end;
                            { Finish the output line. }
                            WriteLn(PbSeArea403File, DownArea23Text);
                          end
                          else
                          begin
                            DownArea23Text := 'Product information: ';
                            case DownArea6Value of
                              0:
                                begin
                                  if SetuArea7 = 187 then
                                  begin
                                    DownArea23Text := DownArea23Text+'PROFESSIONAL';
                                  end
                                  else
                                  begin
                                    DownArea23Text := DownArea23Text+'SHAREWARE';
                                  end;
                                end;
                              1:
                                begin
                                  DownArea23Text := DownArea23Text+'LITE';
                                end;
                              2:
                                begin
                                  DownArea23Text := DownArea23Text+'PLUS';
                                end;
                            end;
                            DownArea23Text := DownArea23Text+' '+KeysArea4+' '+ReadDateDosUti28;
                            { Finish the output line. }
                            WriteLn(PbSeArea403File, DownArea23Text);
                            ImpoArea := 1;
                          end;
                          KeysArea22 := IOResult;
                          if KeysArea22 <> 0 then
                          begin
                            ClosArea72 := 1;
                            if KeysArea22 = 162 then
                            begin
                              TermKeysUpdateTermKeys8('Printer not ready', 1);
                            end
                            else
                            begin
                              TermKeysUpdateTermKeys8(FormatDialogsError(KeysArea22), 1);
                            end;
                          end;
                        end;
                        Close(PbSeArea403File);                       { Release the file handle. }
                        if KeysArea22 = 0 then
                        begin
                          TermKeysUpdateTermKeys8('Thank you for registering', 1);
                        end;
                      end;
                      Close(LogCArea20);
                      KeysArea22 := IOResult;
                    end
                    else
                    begin
                      TermKeysUpdateTermKeys8('Could not open '+LogCArea2Text, 1);
                    end;
                  end;
                end
                else
                begin
                  TermKeysUpdateTermKeys8('Error calling external editor', 1);
                end;
                LastKey := 0;                                         { Check the keyboard input. }
              end;
            until (LastKey = 27) or (LastKey = 301);
          end;
          LastKey := 0;
          ColoSeleUpdateColoSele28;
        end;
      end;
    until (LastKey = 27) or (DownArea22 = 5) or (FileArea47 <> 0);
    ColoSeleUpdateColoSele28;
    LastKey := 0;                                                     { Check the keyboard input. }
  end;

begin
  ScrArea29 := @DosUti26UpdateDosUti26;
  WriteMemory(CentreCol - 39, 1, CentreCol + 40, 25, InfoArea15, InfoArea14, 0, 0, 0, '');
  ColoSeleUpdateColoSele11(32, 1, 32, 25, CostArea5);
  ColoSeleUpdateColoSele11(40, 1, 40, 25, 219);
  ColoSeleUpdateColoSele11(72, 1, 72, 25, CostArea5);
  ColoSeleUpdateColoSele11(80, 1, 80, 25, 219);
  ColoSeleUpdateColoSele14(1, 3, ClearStriMess(InfoArea, 31)+#197#196#196#196#196#196#196#196#219+ClearStriMess(196, 31)+
#197#196#196#196#196#196#196#196#219);
  LogCArea2Text := 'Select program...';
  ColoSeleUpdateColoSele14(2, 2, LogCArea2Text);
  ColoSeleUpdateColoSele14(42, 2, LogCArea2Text);
  ColoSeleUpdateColoSele14(34, 1, 'DATE');
  ColoSeleUpdateColoSele14(34, 2, 'REG''D');
  ColoSeleUpdateColoSele14(74, 1, 'DATE');
  ColoSeleUpdateColoSele14(74, 2, 'REG''D');
  for WritArea38Index := 1 to 22 do
  begin
    if WritArea38 mod 2 = 0 then
    begin
      ColoSeleUpdateColoSele14(36, WritArea38 + 2, '/');
      ColoSeleUpdateColoSele14(76, WritArea38 + 2, '/');
    end;
  end;
  ColoSeleUpdateColoSele16(2, 4, InfoArea15, 'Terminate PROFESSIONAL');
  ColoSeleUpdateColoSele16(2, 5, InfoArea14, ' Strathrory Systems Limited');
  ColoSeleUpdateColoSele16(2, 8, InfoArea15, 'Doorway remote control');
  ColoSeleUpdateColoSele16(2, 9, InfoArea14, ' Marshall Dudley');
  ColoSeleUpdateColoSele16(2, 10, InfoArea15, 'cFos ISDN fossil driver');
  ColoSeleUpdateColoSele16(2, 11, InfoArea14, ' C. Lueders, M. Winkler');
  ColoSeleUpdateColoSele16(2, 12, InfoArea15, 'SIO  OS/2 serial driver');
  ColoSeleUpdateColoSele16(2, 13, InfoArea14, ' Raymond L. Gwinn');
  ColoSeleUpdateColoSele16(2, 14, InfoArea15, 'X00  DOS  fossil driver');
  ColoSeleUpdateColoSele16(2, 15, InfoArea14, ' Raymond L. Gwinn');
  CostArea99 := InfoArea14;
  if SetuArea7 = 187 then
  begin
    { Start the directory search. }
    FindFirst(StriMessGetStriMess37(#163#159'g6'#158#145'@u'#209#182#151'R', 70040, -1161949625), 32, SearchRec(
  ModeArea76View));
    if DosStatus = 0 then
    begin
      UnpackTime(ClosArea142, DateTime(TimeArea14View));
      ColoSeleUpdateColoSele14(34, 4, StriMessGetStriMess3(FileArea102, 2));
      ColoSeleUpdateColoSele14(37, 4, StriMessGetStriMess3(TimeArea14 - 1900, 2));
    end;
  end;
  Value2 := 1;
  Value3 := 1;
  if MailDefaultsCount=-1 then
  begin
    FidoMailSetReset;
  end;
  repeat
    if Value2 <> 0 then
    begin
      SetuArea9 := 1;
    end
    else
    begin
      SetuArea9 := 41;
    end;
    ColoSeleUpdateColoSele10(SetuArea9Value, Value3 shl 1 + 2, SetuArea9 + 30, Value3 shl 1 + 2, CostArea23);
    MoveCursor(SetuArea9Value, Value3 shl 1 + 2);                     { Position the cursor in the window. }
    LastKey := GetDosUti27;
    ColoSeleUpdateColoSele10(SetuArea9Value, Value3 shl 1 + 2, SetuArea9 + 30, Value3 shl 1 + 2, InfoArea15);
    if LastKey = 13 then
    begin
      if Value2 <> 0 then
      begin
        case Value3 of
          1:
            begin
              FindCountry;
            end;
          3:
            begin
              ReportDialogsList('HOST\DOORWAY.REG', 0);
            end;
          4, 5, 6:
            begin
              FidoMailUpdateFidoMail10;
            end;
        else
          FidoMailUpdateFidoMail9;
        end;
      end
      else
      begin
        case Value3 of
          1:
            begin
              FidoMailUpdateFidoMail9;
            end;
        else
          FidoMailUpdateFidoMail9;
        end;
      end;
    end
    else if LastKey = 328 then
    begin
      Dec(Value3);
    end
    else if LastKey = 336 then
    begin
      Inc(Value3);
    end
    else if (LastKey = 331) or (LastKey = 333) or (LastKey = 9) or (LastKey = 271) then
    begin
      Temp10 := Value2 = 0;
    end;
    if Value3 < 1 then
    begin
      Value3 := 11;
      Temp10 := Value2 = 0;
    end
    else if Value3 > 11 then
    begin
      Value3 := 1;
      Temp10 := Value2 = 0;
    end;
  until (LastKey = 27) or (LastKey = 301) or (FileArea47 <> 0);       { Check the keyboard input. }
  ColoSeleUpdateColoSele28;
  WritReseClearWritRese;
  DosUti24UpdateDosUti2412(WritArea15);
  ScrArea29 := @WritReseUpdateWritRese23;
end;

end.
