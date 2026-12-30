{ Protocol setup. }
{$G+,A+}
unit ProtoCfg;
interface
uses TTypes, TermVars, Dos, TermCnst, ModemEd, SetupIntl, Dialogs, TermScr, DosUti29, TermKeys, LineTime, DosUti26,
  ColoSele, WritRese, StriMess;
type
  TItem = record v: String; x: array[1..7] of Byte end;
  TItems = array[0..246] of TItem;
  TItem2 = record v: Byte; x: array[1..1] of Byte end;
  TItems2 = array[0..32499] of TItem2;
  TItem3 = record v: Byte; x: array[1..262] of Byte end;
  TItems3 = array[0..246] of TItem3;
  TFields = record x: array[1..1] of Byte; v: Byte end;
  TItems4 = array[0..10832] of TStr5;
  TItems5 = array[0..64999] of Byte;
  TItem4 = record v: Boolean; x: array[1..1] of Byte end;
  TItems6 = array[0..32499] of TItem4;
  TItems7 = array[0..262] of Byte;
  TItems8 = array[0..246] of TItems7;
  TItem5 = record v: Boolean; x: array[1..262] of Byte end;
  TItems9 = array[0..246] of TItem5;
  TItem6 = record v: TStr20; x: array[1..242] of Byte end;
  TItems10 = array[0..246] of TItem6;
  TItem7 = record v: TStr40; x: array[1..222] of Byte end;
  TItems11 = array[0..246] of TItem7;
  TItem8 = record v: TStr50; x: array[1..212] of Byte end;
  TItems12 = array[0..246] of TItem8;
  TItem9 = record v: TStr60; x: array[1..202] of Byte end;
  TItems13 = array[0..246] of TItem9;
var
  DownArea21Index: Integer absolute DownArea21;
  DownArea21Word: Word absolute DownArea21;
  DownArea23Text: String absolute DownArea23;
  LogCArea2Text: String absolute LogCArea2;
  SetuArea13Ptr: Pointer absolute SetuArea13;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  WritArea38Index: Integer absolute WritArea38;
  WritArea38Value: Byte absolute WritArea38;
  ProtocolCharsView: TSet32 absolute ProtocolChars;
  ProtArea8View: TItems absolute ProtArea8;
  ProtArea34View: TItems2 absolute ProtArea34;
  ProtArea11View: TItems3 absolute ProtArea11;
  ProtArea35View: TItems2 absolute ProtArea35;
  ModeArea60View: TItems3 absolute ModeArea60;
  NewlineModesView: TItems4 absolute NewlineModes;
  ModeArea26View: TItems5 absolute ModeArea26;
  ProtArea34View2: TItems6 absolute ProtArea34;
  ProtArea15View2: TItems absolute ProtArea15;
  ProtArea15View3: TItems8 absolute ProtArea15;
  ProtArea11View2: TItems9 absolute ProtArea11;
  ProtArea9View: TItems absolute ProtArea9;
  ProtArea10View: TItems absolute ProtArea10;
  ProtArea12View: TItems3 absolute ProtArea12;
  PbSeArea111View: TItems3 absolute PbSeArea111;
  PbSeArea112View: TItems3 absolute PbSeArea112;
  DialArea26View: TItems3 absolute DialArea26;
  ProtArea13View: TItems absolute ProtArea13;
  ProtArea14View: TItems absolute ProtArea14;
  DownArea41View: TItems3 absolute DownArea41;
  ProtArea8View2: TItems10 absolute ProtArea8;
  ProtArea9View2: TItems11 absolute ProtArea9;
  ProtArea10View2: TItems12 absolute ProtArea10;
  ProtArea13View2: TItems13 absolute ProtArea13;
  ProtArea14View2: TItems13 absolute ProtArea14;
  ProtArea15View: TItems3 absolute ProtArea15;
  ProtArea15View4: TItems10 absolute ProtArea15;
procedure ProtoCfgUpdateProtoCfg7;
implementation

{$F+}
procedure ProtoCfgUpdateProtoCfg7;
  {$F+}
  function ProtoCfgGetProtoCfg(InnerArg: Byte): String;
  begin
    if InnerArg < 1 then
    begin
      InnerArg := 1;
    end;
    if InnerArg <= 9 then
    begin
      { Extract the required part of the string. }
      ProtoCfgGetProtoCfg := Copy(GetDialogsProtocol(InnerArg), 1, 20);
    end
    else
    begin
      ProtoCfgGetProtoCfg := StriMessClearStriMess(ProtArea8View[InnerArg].v, 20);
    end;
  end;

  {$F+}
  procedure ProtoCfgUpdateProtoCfg4(var InnerArg);
  begin
    if (Byte(InnerArg) <= 9) and (ProtArea34View[Byte(InnerArg)].v <> 0) then
    begin
      Exit;
    end;
    if (Byte(InnerArg) >= 10) and (ProtArea11View[Byte(InnerArg)].v <> 0) then
    begin
      Exit;
    end;
    Byte(InnerArg) := 1;
  end;

  {$F+}
  procedure ProcessProtoCfgKey(InnerArg2: Byte; InnerArg3: Byte; var InnerArg);
  var
    Temp: TStr1;
    Temp2: TFields absolute Temp;
  begin
    Temp := Chr(Byte(InnerArg));
    CostArea := 1;
    SetuArea9 := WritReseGetWritRese2(InnerArg2, InnerArg3, 1, Temp);
    CostArea := 0;
    ClosArea72 := 0;
    if (Temp2.v <> 32) and (Temp2.v <> Byte(InnerArg)) then
    begin
      for DownArea21Index := 1 to 10 do
      begin
        if Temp2.v = ProtArea35View[DownArea21Word].v then
        begin
          ClosArea72 := 1;
        end;
      end;
      for DownArea21Index := 11 to 22 do
      begin
        if Temp2.v = ModeArea60View[DownArea21Word].v then
        begin
          ClosArea72 := 1;
        end;
      end;
    end;
    if ClosArea72 <> 0 then
    begin
      DownArea23 := 0;
      for DownArea21Index := 1 to 10 do
      begin
        if not (ProtArea35View[DownArea21Word].v in [0, 32]) then
        begin
          DownArea23Text := DownArea23Text+Chr(ProtArea35View[DownArea21Word].v);
        end;
      end;
      for DownArea21Index := 11 to 22 do
      begin
        if not (ModeArea60View[DownArea21Word].v in [0, 32]) then
        begin
          DownArea23Text := DownArea23Text+Chr(ModeArea60View[DownArea21Word].v);
        end;
      end;
      TermKeysUpdateTermKeys9('Use space for no key, keys used: '+DownArea23Text, 50, 1);
    end
    else
    begin
      Byte(InnerArg) := Temp2.v;
    end;
    DosUti26UpdateDosUti2610;
  end;

  {$F+}
  procedure ProtoCfgUpdateReceive;
  begin
    ColoSeleUpdateColoSele30;
    WriteMemory(CentreCol - 12, 2, CentreCol + 38, 22, CostArea20, CostArea21, 3, 1, HostArea15, ' ASCII transfer ');
    CostArea99 := CostArea21;
    ColoSeleUpdateColoSele14(2, 1, 'Settings for Receive/view and Send/view');
    TermKeysUpdateTermKeys16(2, 3, 'S', 'Strip high bit');
    TermKeysUpdateTermKeys16(2, 4, 'R', 'Remote abort char');
    ColoSeleUpdateColoSele14(2, 6, '- Send -');
    TermKeysUpdateTermKeys16(2, 8, 'L', 'Local echo');
    TermKeysUpdateTermKeys16(2, 9, 'B', 'Blank line -=> 1 Space');
    TermKeysUpdateTermKeys16(2, 10, 'I', 'Line pacing');
    ColoSeleUpdateColoSele14(31, 10, '(1/10 seconds)');
    TermKeysUpdateTermKeys16(2, 11, 'H', 'Character pacing');
    ColoSeleUpdateColoSele14(31, 11, '(1/10 seconds)');
    TermKeysUpdateTermKeys16(2, 12, 'T', 'CR translation');
    TermKeysUpdateTermKeys16(2, 13, 'F', 'LF translation');
    ColoSeleUpdateColoSele14(2, 15, '- Receive -');
    TermKeysUpdateTermKeys16(2, 17, 'A', 'CR translation');
    TermKeysUpdateTermKeys16(2, 18, 'N', 'LF translation');
    CostArea99 := CostArea22;
    ColoSeleUpdateColoSele14(27, 3, StriMessGetStriMess27(ProtArea16));
    ColoSeleUpdateColoSele14(27, 4, Chr(ProtArea17));
    ColoSeleUpdateColoSele14(27, 8, StriMessGetStriMess27(ProtArea18));
    ColoSeleUpdateColoSele14(27, 9, StriMessGetStriMess27(ProtArea19));
    ColoSeleUpdateColoSele14(27, 10, StriMessGetStriMess2(ProtArea20));
    ColoSeleUpdateColoSele14(27, 11, StriMessGetStriMess2(ProtArea21));
    ColoSeleUpdateColoSele14(27, 12, NewlineModesView[ProtArea22]);
    ColoSeleUpdateColoSele14(27, 13, NewlineModesView[ProtArea23]);
    ColoSeleUpdateColoSele14(27, 17, NewlineModesView[ProtArea24]);
    ColoSeleUpdateColoSele14(27, 18, NewlineModesView[ProtArea25]);
    LineTimeOpenLine(20);
    repeat
      LogCArea2Text := #0#0'SR'#0#0#0'LBIHTF'#0#0#0'AN';
      Move(CostArea8, CostArea9, LogCArea2);                          { Copy the data to the destination. }
      DosUti26UpdateDosUti2611('PROTOCOL.HLP', '^hASCII send/receive^n');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      ModeArea3 := 0;
      ModeArea17 := 0;
      ModeArea18 := 0;
      ProtArea4 := 0;
      ProtArea5 := 0;
      ModeArea21 := 0;
      ScrArea26 := 0;
      ProtArea7 := 0;
      ScrArea27 := 0;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(1, 18, ProtArea41, CostArea23, 1, 24, 1);
      if LastKey <> 27 then
      begin
        case ProtArea41 of
          3:
            begin
              ColoSeleUpdateColoSele24(27, 3, ProtArea16);
            end;
          4:
            begin
              SetuArea9 := GetAscii(40, 2, CostArea23, CostArea20, CostArea22, HostArea15, ProtArea17, 0);
              ColoSeleUpdateColoSele16(27, 4, CostArea22, Chr(ProtArea17));
            end;
          8:
            begin
              ColoSeleUpdateColoSele24(27, 8, ProtArea18);
            end;
          9:
            begin
              ColoSeleUpdateColoSele24(27, 9, ProtArea19);
            end;
          10:
            begin
              SetuArea9 := DosUti26GetDosUti2612(27, 10, CostArea22, SetuArea17, 3, 255, ProtArea20);
            end;
          11:
            begin
              SetuArea9 := DosUti26GetDosUti2612(27, 11, CostArea22, SetuArea17, 3, 255, ProtArea21);
            end;
          12:
            begin
              Inc(ProtArea22);
              if ProtArea22 > 2 then
              begin
                ProtArea22 := 0;
              end;
              ColoSeleUpdateColoSele14(27, 12, StriMessClearStriMess(NewlineModesView[ProtArea22], 15));
            end;
          13:
            begin
              Inc(ProtArea23);
              if ProtArea23 > 2 then
              begin
                ProtArea23 := 0;
              end;
              ColoSeleUpdateColoSele14(27, 13, StriMessClearStriMess(NewlineModesView[ProtArea23], 15));
            end;
          17:
            begin
              Inc(ProtArea24);
              if ProtArea24 > 2 then
              begin
                ProtArea24 := 0;
              end;
              ColoSeleUpdateColoSele14(27, 17, StriMessClearStriMess(NewlineModesView[ProtArea24], 15));
            end;
          18:
            begin
              Inc(ProtArea25);
              if ProtArea25 > 2 then
              begin
                ProtArea25 := 0;
              end;
              ColoSeleUpdateColoSele14(27, 18, StriMessClearStriMess(NewlineModesView[ProtArea25], 15));
            end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey = 27;
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele31;
    LineTimeOpenLine(18);
  end;

  {$F+}
  procedure ProtoCfgUpdateProtoCfg5;
    {$F+}
    procedure ShowProtoCfgProtocol;
    begin
      WriteMemory(CentreCol - 30, 6, CentreCol + 30, 17, CostArea20, CostArea21, 3, 1, HostArea15,
  ' Enable/disable protocols ');
      for WritArea38Index := 1 to 10 do
      begin
        if ProtArea34View[WritArea38].v <> 0 then
        begin
          ColoSeleUpdateColoSele16(2, WritArea38Value, ModeArea44, Chr(ClosArea99));
        end;
        ColoSeleUpdateColoSele16(4, WritArea38Value, CostArea22, Chr(ProtArea35View[WritArea38].v));
        ColoSeleUpdateColoSele16(7, WritArea38Value, CostArea21, GetDialogsProtocol(WritArea38Value));
      end;
      CostArea99 := CostArea20;
      ColoSeleUpdateColoSele11(26, 1, 26, 10, CostArea5);
      ColoSeleUpdateColoSele8(26, 0, CostArea3);
      ColoSeleUpdateColoSele8(26, 11, CostArea4);
      LineTimeOpenLine(19);
      repeat
        for WritArea38Index := 1 to 10 do
        begin
          ModeArea26View[WritArea38] := ProtArea35View[WritArea38].v;
        end;
        DosUti26UpdateDosUti2611('PROTOCOL.HLP', '^hEnable protocols^n');
        SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
        ModeArea4 := 1;
        ModeArea40 := 32;
        { Check the keyboard input. }
        LastKey := DosUti26ClearDosUti26(1, 10, ProtArea40, CostArea23, 4, 4, 1);
        if LastKey <> 27 then
        begin
          if LastKey = 32 then
          begin
            ProtArea34View2[ProtArea40].v := ProtArea34View[ProtArea40].v = 0;
            if ProtArea34View[ProtArea40].v <> 0 then
            begin
              ColoSeleUpdateColoSele16(2, ProtArea40, ModeArea44, Chr(ClosArea99));
            end
            else
            begin
              ColoSeleUpdateColoSele16(2, ProtArea40, ModeArea44, ' ');
            end;
          end
          else
          begin
            ProcessProtoCfgKey(4, ProtArea40, ProtArea35View[ProtArea40].v);
            ColoSeleUpdateColoSele16(4, ProtArea40, CostArea22, Chr(ProtArea35View[ProtArea40].v));
          end;
          LastKey := 0;                                               { Check the keyboard input. }
        end;
      until LastKey = 27;
      ColoSeleUpdateColoSele28;
      LineTimeOpenLine(18);
    end;

  begin
    WriteMemory(CentreCol - 23, 4, CentreCol + 22, 21, CostArea20, CostArea21, 3, 1, HostArea15, ' Internal protocols ');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele11(22, 1, 22, 16, CostArea5);
    ColoSeleUpdateColoSele8(22, 0, CostArea3);
    ColoSeleUpdateColoSele8(22, 17, CostArea4);
    CostArea99 := CostArea21;
    TermKeysUpdateTermKeys16(2, 1, 'E', 'Enable protocols');
    TermKeysUpdateTermKeys16(2, 2, 'C', 'CPS adjust');
    ColoSeleUpdateColoSele14(27, 2, '%');
    TermKeysUpdateTermKeys16(2, 3, 'H', 'Hangup after time');
    TermKeysUpdateTermKeys16(2, 4, 'A', 'Hangup default');
    TermKeysUpdateTermKeys16(2, 7, 'L', 'Allow CRC-32');
    TermKeysUpdateTermKeys16(2, 8, 'O', 'Allow recovery');
    TermKeysUpdateTermKeys16(2, 9, 'K', 'Check file date');
    TermKeysUpdateTermKeys16(2, 10, 'T', 'Touch file');
    TermKeysUpdateTermKeys16(2, 11, 'I', 'Increase filename');
    TermKeysUpdateTermKeys16(2, 12, 'W', 'Always overwrite');
    TermKeysUpdateTermKeys16(2, 13, 'Z', 'Zmodem signature');
    TermKeysUpdateTermKeys16(2, 14, 'U', 'Auto upload');
    TermKeysUpdateTermKeys16(2, 16, 'S', 'ASCII send/receive');
    CostArea99 := CostArea22;
    ColoSeleUpdateColoSele14(2, 6, 'Zmodem/ZedZap:');
    ColoSeleUpdateColoSele14(24, 2, StriMessGetStriMess2(ProtArea33));
    ColoSeleUpdateColoSele14(24, 3, StriMessGetStriMess2(ProtArea34));
    ColoSeleUpdateColoSele14(24, 4, StriMessGetStriMess28(ProtArea35));
    ColoSeleUpdateColoSele14(24, 7, StriMessGetStriMess28(ProtArea26));
    ColoSeleUpdateColoSele14(24, 8, StriMessGetStriMess28(ProtArea27));
    ColoSeleUpdateColoSele14(24, 9, StriMessGetStriMess28(ProtArea30));
    ColoSeleUpdateColoSele14(24, 10, StriMessGetStriMess28(ProtArea28));
    ColoSeleUpdateColoSele14(24, 11, StriMessGetStriMess28(ProtArea29));
    ColoSeleUpdateColoSele14(24, 12, StriMessGetStriMess28(ProtArea31));
    ColoSeleUpdateColoSele14(24, 13, DownArea44);
    ColoSeleUpdateColoSele14(24, 14, StriMessGetStriMess28(ProtArea32));
    repeat
      LogCArea2Text := 'ECHA'#0#0'LOKTIWZU'#0'S';
      Move(CostArea8, CostArea9, LogCArea2);                          { Copy the data to the destination. }
      DosUti26UpdateDosUti2611('PROTOCOL.HLP', '^hInternal protocols^n');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      LineTimeOpenLine(18);
      ModeArea3 := 0;
      ProtArea4 := 0;
      ProtArea5 := 0;
      ProtArea7 := 0;
      LastKey := DosUti26ClearDosUti26(1, 16, ProtArea39, CostArea23, 1, 21, 1);
      if LastKey <> 27 then
      begin
        case ProtArea39 of
          1:
            begin
              ShowProtoCfgProtocol;
            end;
          2:
            begin
              SetuArea9 := DosUti26GetDosUti2612(24, 2, CostArea22, SetuArea17, 3, 100, ProtArea33);
            end;
          3:
            begin
              SetuArea9 := DosUti26GetDosUti2612(24, 3, CostArea22, SetuArea17, 3, 250, ProtArea34);
            end;
          4:
            begin
              ColoSeleUpdateColoSele25(24, 4, ProtArea35);
            end;
          7:
            begin
              ColoSeleUpdateColoSele25(24, 7, ProtArea26);
            end;
          8:
            begin
              ColoSeleUpdateColoSele25(24, 8, ProtArea27);
            end;
          9:
            begin
              ColoSeleUpdateColoSele25(24, 9, ProtArea30);
            end;
          10:
            begin
              ColoSeleUpdateColoSele25(24, 10, ProtArea28);
            end;
          11:
            begin
              ColoSeleUpdateColoSele25(24, 11, ProtArea29);
            end;
          12:
            begin
              ColoSeleUpdateColoSele25(24, 12, ProtArea31);
            end;
          13:
            begin
              SetuArea9 := WritReseGetWritRese2(24, 13, 13, DownArea44);
            end;
          14:
            begin
              ColoSeleUpdateColoSele25(24, 14, ProtArea32);
            end;
          16:
            begin
              ProtoCfgUpdateReceive;
            end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey = 27;
    ColoSeleUpdateColoSele28;
  end;

  {$F+}
  procedure ProtoCfgUpdateProtoCfg6;
    {$F+}
    procedure ShowProtoCfgProtocol2;
    begin
      ColoSeleUpdateColoSele16(22, 14, CostArea22, StriMessClearStriMess(ProtArea15View2[ProtArea3].v, 20));
      for WritArea38Index := 1 to 20 do
      begin
        ColoSeleUpdateColoSele14(WritArea38 shl 1 + 20, 15, DosUti29GetDosUti293(ProtArea15View3[ProtArea3][WritArea38]));
      end;
    end;

  begin
    WriteMemory(CentreCol - 20, 6, CentreCol + 13, 19, CostArea20, CostArea21, 3, 1, HostArea15, ' External protocols ');
    repeat
      DosUti26UpdateDosUti2611('PROTOCOL.HLP', '^hExternal protocols^n');
      for WritArea38Index := 1 to 12 do
      begin
        CostArea99 := ModeArea44;
        if ProtArea11View[WritArea38 + 10].v <> 0 then
        begin
          ColoSeleUpdateColoSele14(2, WritArea38Value, Chr(ClosArea99));
        end
        else
        begin
          ColoSeleUpdateColoSele14(2, WritArea38Value, ' ');
        end;
        CostArea99 := CostArea22;
        ColoSeleUpdateColoSele14(4, WritArea38Value, StriMessClearStriMess(ProtArea8View[WritArea38 + 10].v, 20));
      end;
      LineTimeOpenLine(21);
      ModeArea4 := 1;
      ModeArea40 := 32;
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(1, 12, ProtArea42, CostArea23, 1, 0, 1);
      if LastKey = 32 then
      begin
        ProtArea11View2[ProtArea42 + 10].v := ProtArea11View[ProtArea42 + 10].v = 0;
      end
      else if LastKey <> 27 then
      begin
        ProtArea3 := ProtArea42 + 10;
        if ProtArea3 in [11..22] then
        begin
          WriteMemory(CentreCol - 39, 1, CentreCol + 40, 24, CostArea20, CostArea21, 3, 0, HostArea15,
  ' Change protocol ');
          CostArea99 := CostArea20;
          ColoSeleUpdateColoSele14(0, 16, Chr(CostArea6)+ClearStriMess(InfoArea, 78)+Chr(CostArea7));
          for WritArea38Index := 1 to 15 do
          begin
            ColoSeleUpdateColoSele14(20, WritArea38Value, Chr(CostArea5));
          end;
          ColoSeleUpdateColoSele14(20, 0, Chr(CostArea3));
          ColoSeleUpdateColoSele14(20, 16, #193);
          CostArea99 := CostArea21;
          TermKeysUpdateTermKeys16(2, 1, 'P', 'Protocol name');
          TermKeysUpdateTermKeys16(2, 2, 'I', 'Information');
          TermKeysUpdateTermKeys16(2, 3, 'A', '[Path]+Filename');
          TermKeysUpdateTermKeys16(2, 4, 'S', 'Ask at downloads');
          TermKeysUpdateTermKeys16(2, 5, 'H', 'Change to UL dir');
          TermKeysUpdateTermKeys16(2, 6, 'C', 'Change to DL dir');
          TermKeysUpdateTermKeys16(2, 7, 'B', 'Batch');
          TermKeysUpdateTermKeys16(2, 8, 'O', 'Hotkey');
          TermKeysUpdateTermKeys16(2, 11, 'U', 'Upload parameters');
          TermKeysUpdateTermKeys16(2, 12, 'D', 'Download param.');
          TermKeysUpdateTermKeys16(2, 13, 'T', 'Auto-download');
          ColoSeleUpdateColoSele14(22, 9, '!P=COM1-8 !C=COM0-7 !0=DownPath !E=No Shell !@=listfile');
          ColoSeleUpdateColoSele14(22, 10, '!M=Swap !W=Wait  !B=Baud !L=Link !I=Irq  !A=Addr !H=Hex');
          TermKeysUpdateTermKeys16(2, 14, 'G', 'Signature');
          TermKeysUpdateTermKeys16(2, 15, 'N', 'Signature hex');
          ColoSeleUpdateColoSele14(2, 17, 'If [Path] not is used, protocol path will be used instead.');
          ColoSeleUpdateColoSele14(2, 18, ('A signature is the charaters that the'+
  ' sending protocol is starting to send.'));
          ColoSeleUpdateColoSele14(2, 19, ('Zmodem looks almost like this rz**'+#24'B0000000000, you can monitor a new'));
          ColoSeleUpdateColoSele14(2, 20, ('protocol with the ASCII download (Pg'+
  'Dn,A), and then convert the bytes to'));
          ColoSeleUpdateColoSele14(2, 21, ('hex. Just a small part of the signat'+
  'ure 5-10 chars at the most it depends'));
          ColoSeleUpdateColoSele14(2, 22, 'on how redundant the characters are. All 00 at the end is ignored.');
          CostArea99 := CostArea22;
          ColoSeleUpdateColoSele14(22, 1, ProtArea8View[ProtArea3].v);
          ColoSeleUpdateColoSele14(22, 2, ProtArea9View[ProtArea3].v);
          ColoSeleUpdateColoSele14(22, 3, ProtArea10View[ProtArea3].v);
          ColoSeleUpdateColoSele14(22, 4, StriMessGetStriMess28(ProtArea12View[ProtArea3].v));
          ColoSeleUpdateColoSele14(22, 5, StriMessGetStriMess28(PbSeArea111View[ProtArea3].v));
          ColoSeleUpdateColoSele14(22, 6, StriMessGetStriMess28(PbSeArea112View[ProtArea3].v));
          ColoSeleUpdateColoSele14(22, 7, StriMessGetStriMess28(DialArea26View[ProtArea3].v));
          ColoSeleUpdateColoSele14(22, 8, Chr(ModeArea60View[ProtArea3].v));
          ColoSeleUpdateColoSele14(22, 11, ProtArea13View[ProtArea3].v);
          ColoSeleUpdateColoSele14(22, 12, ProtArea14View[ProtArea3].v);
          ColoSeleUpdateColoSele14(22, 13, StriMessGetStriMess28(DownArea41View[ProtArea3].v));
          ShowProtoCfgProtocol2;
          repeat
            LogCArea2Text := 'PIASHCBO'#0#0'UDTGN';
            Move(CostArea8, CostArea9, LogCArea2);                    { Copy the data to the destination. }
            DosUti26UpdateDosUti2611('PROTOCOL.HLP', '^t Change protocol ^m');
            LineTimeOpenLine(22);
            ModeArea3 := 0;
            ProtArea6 := 0;
            ModeArea23 := 0;
            SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
            SetuArea9 := DosUti26ClearDosUti26(1, 15, ProtArea43, CostArea23, 1, 19, 1);
            if SetuArea9 <> 27 then
            begin
              case ProtArea43 of
                1:
                  begin
                    SetuArea9 := WritReseGetWritRese2(22, 1, 20, ProtArea8View2[ProtArea3].v);
                  end;
                2:
                  begin
                    SetuArea9 := WritReseGetWritRese2(22, 2, 40, ProtArea9View2[ProtArea3].v);
                  end;
                3:
                  begin
                    CostArea := 1;
                    SetuArea9 := WritReseGetWritRese2(22, 3, 50, ProtArea10View2[ProtArea3].v);
                    CostArea := 0;
                    LogCArea2 := 0;
                    { Locate the text in the string. }
                    if (Pos(':', ProtArea10View[ProtArea3].v) = 0) and (Pos('\',
ProtArea10View[ProtArea3].v) = 0) then
                    begin
                      LogCArea2Text := DownArea42;
                    end;
                    LogCArea2Text := LogCArea2Text+ProtArea10View[ProtArea3].v;
                    DownArea23Text := LogCArea2Text;
                    if TermScrGetTermScr(LogCArea2, 50, 1, 1) <> 0 then
                    begin
                    end;
                    if DownArea23Text<>LogCArea2Text then
                    begin
                      ProtArea10View2[ProtArea3].v := LogCArea2Text;
                    end;
                    ColoSeleUpdateColoSele14(22, 3, StriMessClearStriMess(ProtArea10View[ProtArea3].v, 50));
                  end;
                4:
                  begin
                    ColoSeleUpdateColoSele25(22, 4, ProtArea12View[ProtArea3].v);
                  end;
                5:
                  begin
                    ColoSeleUpdateColoSele25(22, 5, PbSeArea111View[ProtArea3].v);
                  end;
                6:
                  begin
                    ColoSeleUpdateColoSele25(22, 6, PbSeArea112View[ProtArea3].v);
                  end;
                7:
                  begin
                    ColoSeleUpdateColoSele25(22, 7, DialArea26View[ProtArea3].v);
                  end;
                8:
                  begin
                    ProcessProtoCfgKey(22, 8, ModeArea60View[ProtArea3].v);
                  end;
                11:
                  begin
                    SetuArea9 := WritReseGetWritRese2(22, 11, 56, ProtArea13View2[ProtArea3].v);
                  end;
                12:
                  begin
                    SetuArea9 := WritReseGetWritRese2(22, 12, 56, ProtArea14View2[ProtArea3].v);
                  end;
                13:
                  begin
                    ColoSeleUpdateColoSele25(22, 13, DownArea41View[ProtArea3].v);
                  end;
                14:
                  begin
                    FillChar(LogCArea2, 256, 0);                      { Initialise the work area. }
                    LogCArea2Text := ProtArea15View2[ProtArea3].v;
                    FillChar(ProtArea15View[ProtArea3].v, 21, 0);
                    SetuArea9 := WritReseGetWritRese2(22, 14, 20, LogCArea2Text);
                    ProtArea15View4[ProtArea3].v := LogCArea2Text;
                    ShowProtoCfgProtocol2;
                  end;
                15:
                  begin
                    DosUArea16 := 0;
                    CostArea := 1;
                    WritArea38 := 1;
                    while (SetuArea9 <> 27) and (WritArea38 < 21) do
                    begin
                      LogCArea2Text := DosUti29GetDosUti293(ProtArea15View3[ProtArea3][WritArea38]);
                      SetuArea9 := DosUti26GetDosUti2611(WritArea38 shl 1 + 20, 15, CostArea22, SetuArea17, 2,
  LogCArea2Text, ProtocolCharsView);
                      ProtArea15View3[ProtArea3][WritArea38] := Word(UppercaseDosUti29(LogCArea2Text));
                      Inc(WritArea38);
                    end;
                    WritArea38 := 20;
                    while (WritArea38 > 0) and (ProtArea15View3[ProtArea3][WritArea38] = 0) do
                    begin
                      Dec(WritArea38);
                    end;
                    ProtArea15View[ProtArea3].v := WritArea38Value;
                    CostArea := 0;
                    DosUArea16 := 1;
                    SetuArea9 := 0;
                    ShowProtoCfgProtocol2;
                  end;
              end;
              SetuArea9 := 0;
            end;
          until SetuArea9 = 27;
          SetuArea9 := 0;
          ColoSeleUpdateColoSele28;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey = 27;
    ColoSeleUpdateColoSele28;
  end;

begin
  WriteMemory(CentreCol - 22, 8, CentreCol + 22, 13, CostArea20, CostArea21, 3, 1, HostArea15, ' Protocol options ');
  CostArea99 := CostArea20;
  for WritArea38Index := 1 to 4 do
  begin
    ColoSeleUpdateColoSele14(17, WritArea38Value, Chr(CostArea5));
  end;
  ColoSeleUpdateColoSele14(17, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(17, 5, Chr(CostArea4));
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 1, 'Internal');
  ColoSeleUpdateColoSele14(2, 2, 'External');
  ColoSeleUpdateColoSele14(2, 3, 'Default');
  ColoSeleUpdateColoSele14(2, 4, 'Allow auto');
  ColoSeleUpdateColoSele10(2, 1, 2, 4, ModeArea44);
  ColoSeleUpdateColoSele16(19, 4, CostArea22, StriMessGetStriMess28(ProtArea37));
  repeat
    LogCArea2Text := 'IEDA';
    Move(CostArea8, CostArea9, LogCArea2);                            { Copy the data to the destination. }
    DosUti26UpdateDosUti2611('PROTOCOL.HLP', '');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    ProtoCfgUpdateProtoCfg4(ProtArea36);
    ColoSeleUpdateColoSele16(19, 3, CostArea22, ProtoCfgGetProtoCfg(ProtArea36));
    LineTimeOpenLine(17);
    ModeArea3 := 0;
    ModeArea25 := 0;
    LastKey := DosUti26ClearDosUti26(1, 4, ProtArea38, CostArea23, 1, 16, 1);
    if LastKey <> 27 then
    begin
      case ProtArea38 of
        1:
          begin
            ProtoCfgUpdateProtoCfg5;
          end;
        2:
          begin
            ProtoCfgUpdateProtoCfg6;
          end;
        3:
          begin
            DosUti26UpdateDosUti2611('PROTOCOL.HLP', '^hDefault^n');
            SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
            SetuArea9 := ModemEdGetModemEd(ProtArea36, ' Select default protocol ', 0);
            DownArea28 := ProtArea36;
          end;
        4:
          begin
            ColoSeleUpdateColoSele25(19, 4, ProtArea37);
          end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey = 27;
  ColoSeleUpdateColoSele28;
end;

end.
