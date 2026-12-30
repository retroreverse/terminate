{ Host mode setup. }
{$G+,A+}
unit HostCfg;
interface
uses TTypes, TermVars, Dos, TermCnst, SetupIntl, Dialogs, DosUti29, KeyTables, PhoneUI, TermKeys, InfoText, LineTime,
  DosUti26, ColoSele, TermMain, WritRese, StriMess;
type
  TItems = array[0..64999] of Byte;
  TItems2 = array[0..3094] of TStr20;
  TItems3 = array[0..32499] of Word;
  TItem = record v: Byte; x: array[1..5] of Byte end;
  TItems4 = array[1..10833] of TItem;
  TItem2 = record v: Byte; x: array[1..12] of Byte end;
  TItems5 = array[0..4999] of TItem2;
  TItems6 = array[0..4999] of TStr12;
  TFields = record x: array[1..1] of Byte; v: Byte end;
  TFields2 = record x: array[1..1] of Byte; v: TItems4 end;
var
  FrameBlanksValue: Byte absolute FrameBlanks;
  HostSpacesValue: Byte absolute HostSpaces;
  WritArea38Index: Integer absolute WritArea38;
  WritArea38Value: Byte absolute WritArea38;
  SetuArea13Ptr: Pointer absolute SetuArea13;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  HostArea45Value: Byte absolute HostArea45;
  DownArea6Value: Byte absolute DownArea6;
  WritArea65View: TStr4 absolute WritArea65;
  HostArea7Value: Byte absolute HostArea7;
  KeysArea30Text: String absolute KeysArea30;
  ModeArea76View: TByteArray43 absolute ModeArea76;
  DosStatus: Word absolute DosError;                              { DOS result code }
  PhonArea18Text: String absolute PhonArea18;
  LogCArea20View: TFile absolute LogCArea20;
  ScrArea18View: Shortint absolute ScrArea18;
  SetuArea9Index: Integer absolute SetuArea9;
  HostIndentValue: Byte absolute HostIndent;
  LogCArea2Text: String absolute LogCArea2;
  DialArea3Flag: Boolean absolute DialArea3;
  ScrArea18Value: Byte absolute ScrArea18;
  WritArea98Value: Byte absolute WritArea98;
  ScrArea31View: TStr25 absolute ScrArea31;
  DownArea21Word: Word absolute DownArea21;
  ProtocolCharsView: TSet32 absolute ProtocolChars;
  HostArea37Count: Longint absolute HostArea37;
  HostArea38Count: Longint absolute HostArea38;
  HostArea40Word: Word absolute HostArea40;
  HostArea36Value: Byte absolute HostArea36;
  HostArea37Value: Byte absolute HostArea37;
  ConnArea28Value: Byte absolute ConnArea28;
  PbSeArea371Value: Byte absolute PbSeArea371;
  HostArea31View: TStr12 absolute HostArea31;
  StriArea4Value: Byte absolute StriArea4;
  LogCArea20Value: Byte absolute LogCArea20;
  WritArea113Value: Byte absolute WritArea113;
  HostArea35Value: Byte absolute HostArea35;
  ConfigCharsView: TSet32 absolute ConfigChars;
  ModeArea26View: TItems absolute ModeArea26;
  ScrArea32View: TItems2 absolute ScrArea32;
  DialArea10View: TItems3 absolute DialArea10;
  HostArea29View2: TItems5 absolute HostArea29;
  HostArea29View: TItems6 absolute HostArea29;
procedure HostCfgUpdateHostCfg(var Arg; var Arg2);
procedure HostCfgUpdateHostCfg2;
implementation

{$F+}
procedure HostCfgUpdateHostCfg(var Arg; var Arg2);
  {$F+}
  procedure HostCfgUpdateMenu;
  begin
    WriteMemory(CentreCol - 39, 1, CentreCol + 40, 23, CostArea20, CostArea21, 3, 0, HostArea15, ' Colors ');
    CostArea99 := CostArea21;
    ColoSeleUpdateColoSele14(2, 1, 'Choose palette');
    ColoSeleUpdateColoSele14(2, 2, 'Information');
    ColoSeleUpdateColoSele14(2, 3, 'Information Bold');
    ColoSeleUpdateColoSele14(2, 4, 'Information High');
    ColoSeleUpdateColoSele14(2, 5, 'Status line');
    ColoSeleUpdateColoSele14(2, 6, 'Status line high');
    ColoSeleUpdateColoSele14(2, 7, 'Menus');
    ColoSeleUpdateColoSele14(2, 8, 'Menu line');
    ColoSeleUpdateColoSele14(2, 9, 'Menu head');
    ColoSeleUpdateColoSele14(2, 10, 'Menu text');
    ColoSeleUpdateColoSele14(2, 11, 'Menu text high');
    ColoSeleUpdateColoSele14(2, 12, 'Menu text bold');
    ColoSeleUpdateColoSele14(2, 13, 'Edit');
    ColoSeleUpdateColoSele14(2, 14, 'Menu bar');
    ColoSeleUpdateColoSele14(2, 15, 'Phonebook top/bottom');
    ColoSeleUpdateColoSele14(2, 16, 'Phonebook text');
    ColoSeleUpdateColoSele14(2, 17, 'Phone bar');
    ColoSeleUpdateColoSele14(2, 18, 'Help/sysinfo menu');
    ColoSeleUpdateColoSele14(2, 19, 'Help/sysinfo menu high');
    ColoSeleUpdateColoSele14(2, 20, 'Chat remote');
    ColoSeleUpdateColoSele14(2, 21, 'Chat local');
    ColoSeleUpdateColoSele14(31, 2, Chr(HostArea11)+ClearStriMess(FrameBlanksValue, 14)+Chr(HostSpacesValue));
    ColoSeleUpdateColoSele14(31, 3, 'Terminating call');
    ColoSeleUpdateColoSele14(31, 4, 'INFORMATION');
    ColoSeleUpdateColoSele14(31, 5, ' Alt-Z for Help        '+Chr(CostArea5)+' COM1:  2400'#250'8N1 FDX '+Chr(CostArea5));
    ColoSeleUpdateColoSele14(31, 6, 'DSRDTR CD rdsd ctsrtsri'+Chr(CostArea5)+' COM1:  2400'#250'8N1 FDX '+Chr(CostArea5));
    ColoSeleUpdateColoSele14(31, 7, Chr(HostArea8)+ClearStriMess(InfoArea, 20)+Chr(HostArea9));
    ColoSeleUpdateColoSele14(31, 8, ClearStriMess(InfoArea, 28));
    ColoSeleUpdateColoSele14(31, 9, ' Select color ');
    ColoSeleUpdateColoSele14(31, 10, 'Screen and colors');
    ColoSeleUpdateColoSele14(31, 11, 'Direct writes');
    ColoSeleUpdateColoSele14(31, 12, 'Filenames and paths');
    ColoSeleUpdateColoSele14(31, 13, 'SerWiz Comm');
    ColoSeleUpdateColoSele14(31, 14, 'Screen and colors');
    ColoSeleUpdateColoSele14(31, 15, 'Name');
    ColoSeleUpdateColoSele14(31, 16, 'DAN BBS line 1');
    ColoSeleUpdateColoSele14(31, 17, 'DAN BBS line 1');
    ColoSeleUpdateColoSele14(31, 18, 'Send files...PgUp');
    ColoSeleUpdateColoSele14(31, 19, 'Send files...PgUp');
    ColoSeleUpdateColoSele14(31, 20, 'How are you today');
    ColoSeleUpdateColoSele14(31, 21, 'I am fine, thanks');
    for WritArea38Index := 2 to 21 do
    begin
      ColoSeleUpdateColoSele14(26, WritArea38Value, '-=>');
    end;
    repeat
      ColoSeleUpdateColoSele10(31, 2, 46, 2, InfoArea7);
      ColoSeleUpdateColoSele10(31, 3, 46, 3, InfoArea8);
      ColoSeleUpdateColoSele10(31, 4, 41, 4, ScrArea30);
      ColoSeleUpdateColoSele10(31, 5, 76, 6, WritArea97);
      ColoSeleUpdateColoSele10(41, 6, 44, 6, InfoArea9);
      ColoSeleUpdateColoSele10(31, 7, 52, 7, CostArea20);
      ColoSeleUpdateColoSele10(31, 8, 58, 8, InfoArea10);
      ColoSeleUpdateColoSele10(31, 9, 44, 9, HostArea15);
      ColoSeleUpdateColoSele10(31, 10, 47, 10, CostArea21);
      ColoSeleUpdateColoSele10(31, 11, 43, 11, CostArea22);
      ColoSeleUpdateColoSele10(31, 12, 49, 12, CostArea21);
      ColoSeleUpdateColoSele9(31, 12, ModeArea44);
      ColoSeleUpdateColoSele10(31, 13, 43, 13, SetuArea17);
      ColoSeleUpdateColoSele10(31, 14, 47, 14, CostArea23);
      ColoSeleUpdateColoSele10(31, 15, 44, 15, InfoArea11);
      ColoSeleUpdateColoSele10(31, 16, 44, 16, InfoArea12);
      ColoSeleUpdateColoSele10(31, 17, 44, 17, InfoArea13);
      ColoSeleUpdateColoSele10(31, 18, 47, 19, InfoArea14);
      ColoSeleUpdateColoSele10(44, 19, 47, 19, InfoArea15);
      ColoSeleUpdateColoSele10(31, 20, 48, 20, InfoArea16);
      ColoSeleUpdateColoSele10(31, 21, 48, 21, InfoArea17);
      DosUti26UpdateDosUti2611('SCRCOLOR.HLP', '^hColors^n');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      LineTimeOpenLine(2);
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(1, 21, HostArea44, CostArea23, 1, 24, 1);
      if LastKey = 13 then
      begin
        Byte(Arg2) := 0;
        Word(Arg) := 27;
        case HostArea44 of
          1:
            begin
              WriteMemory(CentreCol - 37, 2, CentreCol - 7, 17, CostArea20, CostArea21, 3, 0, HostArea15,
  ' Choose color palette ');
              for ClosArea71 := 1 to 6 do
              begin
                ColoSeleUpdateColoSele16(2, ClosArea71, CostArea21, 'Color '+StriMessGetStriMess2(ClosArea71));
                ColoSeleUpdateColoSele9(8, ClosArea71, ModeArea44);
                ModeArea26View[ClosArea71] := ClosArea71 + 48;
              end;
              CostArea99 := CostArea21;
              ColoSeleUpdateColoSele14(2, 7, 'LCD/composite/black & white');
              ColoSeleUpdateColoSele14(2, 8, 'Monochrome');
              ColoSeleUpdateColoSele14(2, 9, 'Flashy');
              ColoSeleUpdateColoSele14(2, 10, 'Purple');
              ColoSeleUpdateColoSele10(2, 7, 2, 10, ModeArea44);
              ModeArea31 := 76;
              HostArea13 := 77;
              ModeArea32 := 70;
              ModeArea33 := 80;
              for WritArea38Index := 1 to 3 do
              begin
                ColoSeleUpdateColoSele16(2, WritArea38 + 10, CostArea21, 'Intense '+StriMessGetStriMess2(WritArea38));
                ColoSeleUpdateColoSele9(WritArea38 + 1, WritArea38 + 10, ModeArea44);
              end;
              HostArea14 := 73;
              CfgArea4 := 78;
              ModeArea34 := 84;
              ColoSeleUpdateColoSele16(2, 14, CostArea21, 'Blind palette');
              ColoSeleUpdateColoSele9(2, 14, ModeArea44);
              ModeArea35 := 66;
              DosUti26UpdateDosUti2611('SCRCOLOR.HLP', '^hPalette^n');
              SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
              LineTimeOpenLine(3);
              { Check the keyboard input. }
              LastKey := DosUti26ClearDosUti26(1, 14, HostArea45Value, CostArea23, 1, 0, 1);
              if LastKey = 13 then
              begin
                if (DownArea6Value = 1) and (HostArea45Value in [2..6, 9..13]) then
                begin
                  DialogsUpdateMenu;
                end
                else
                begin
                  DispatchInfoText2(HostArea45Value);
                end;
              end;
              ColoSeleUpdateColoSele39(HostArea27);
              ColoSeleUpdateColoSele28;
              if LastKey = 27 then                                    { Check the keyboard input. }
              begin
                LastKey := 0;
              end
              else
              begin
                LastKey := 27;
              end;
              LineTimeOpenLine(2);
            end;
          2:
            begin
              SetuArea9 := ColoSeleGetColoSele4(CentreCol + 15, 4, CostArea20, CostArea21, HostArea15, InfoArea7);
            end;
          3:
            begin
              SetuArea9 := ColoSeleGetColoSele4(CentreCol + 15, 4, CostArea20, CostArea21, HostArea15, InfoArea8);
            end;
          4:
            begin
              SetuArea9 := ColoSeleGetColoSele4(CentreCol + 15, 4, CostArea20, CostArea21, HostArea15, ScrArea30);
            end;
          5:
            begin
              SetuArea9 := ColoSeleGetColoSele4(CentreCol + 15, 4, CostArea20, CostArea21, HostArea15, WritArea97);
            end;
          6:
            begin
              SetuArea9 := ColoSeleGetColoSele4(CentreCol + 15, 4, CostArea20, CostArea21, HostArea15, InfoArea9);
            end;
          7:
            begin
              SetuArea9 := ColoSeleGetColoSele4(CentreCol + 15, 4, CostArea20, CostArea21, HostArea15, CostArea20);
            end;
          8:
            begin
              SetuArea9 := ColoSeleGetColoSele4(CentreCol + 15, 4, CostArea20, CostArea21, HostArea15, InfoArea10);
            end;
          9:
            begin
              SetuArea9 := ColoSeleGetColoSele4(CentreCol + 15, 4, CostArea20, CostArea21, HostArea15, HostArea15);
            end;
          10:
            begin
              SetuArea9 := ColoSeleGetColoSele4(CentreCol + 15, 4, CostArea20, CostArea21, HostArea15, CostArea21);
            end;
          11:
            begin
              SetuArea9 := ColoSeleGetColoSele4(CentreCol + 15, 4, CostArea20, CostArea21, HostArea15, CostArea22);
            end;
          12:
            begin
              SetuArea9 := ColoSeleGetColoSele4(CentreCol + 15, 4, CostArea20, CostArea21, HostArea15, ModeArea44);
            end;
          13:
            begin
              SetuArea9 := ColoSeleGetColoSele4(CentreCol + 15, 4, CostArea20, CostArea21, HostArea15, SetuArea17);
            end;
          14:
            begin
              SetuArea9 := ColoSeleGetColoSele4(CentreCol + 15, 4, CostArea20, CostArea21, HostArea15, CostArea23);
            end;
          15:
            begin
              SetuArea9 := ColoSeleGetColoSele4(CentreCol + 15, 4, CostArea20, CostArea21, HostArea15, InfoArea11);
            end;
          16:
            begin
              SetuArea9 := ColoSeleGetColoSele4(CentreCol + 15, 4, CostArea20, CostArea21, HostArea15, InfoArea12);
            end;
          17:
            begin
              SetuArea9 := ColoSeleGetColoSele4(CentreCol + 15, 4, CostArea20, CostArea21, HostArea15, InfoArea13);
            end;
          18:
            begin
              SetuArea9 := ColoSeleGetColoSele4(CentreCol + 15, 4, CostArea20, CostArea21, HostArea15, InfoArea14);
            end;
          19:
            begin
              SetuArea9 := ColoSeleGetColoSele4(CentreCol + 15, 4, CostArea20, CostArea21, HostArea15, InfoArea15);
            end;
          20:
            begin
              SetuArea9 := ColoSeleGetColoSele4(CentreCol + 15, 4, CostArea20, CostArea21, HostArea15, InfoArea16);
            end;
          21:
            begin
              SetuArea9 := ColoSeleGetColoSele4(CentreCol + 15, 4, CostArea20, CostArea21, HostArea15, InfoArea17);
            end;
        end;
      end;
    until LastKey = 27;                                               { Check the keyboard input. }
    ColoSeleUpdateColoSele28;
    WritArea65View := '^'+StriMessGetStriMess2(InfoArea9);
    WritArea66 := '^'+StriMessGetStriMess2(WritArea97);
    HostArea2 := CostArea21;
    HostArea3 := CostArea22;
    HostArea4 := ModeArea44;
    HostArea5 := CostArea20;
    HostArea6 := HostArea15;
    HostArea7Value := CostArea23;
  end;

  {$F+}
  procedure UpdateHostCfg;
  var
    Temp: TByteArray118;
    Temp2: TByteArray2;
    Value: Byte;
    Value2: Byte absolute Temp2;
    Temp3: TFields absolute Temp2;
    Value3: Byte absolute Temp;
    Temp4: TItems4 absolute Temp2;
    Temp5: TFields2 absolute Temp2;
    Temp6: TItems4 absolute Temp;
    {$F+}
    function HostCfgWriteClose: Byte;
    begin
      HostCfgWriteClose := 0;
      { Start the directory search. }
      FindFirst(KeysArea30Text+'SCANMODE.EXE', 32, SearchRec(ModeArea76View));
      if DosStatus <> 0 then
      begin
        TermKeysUpdateTermKeys8('Need '+KeysArea30Text+'SCANMODE.EXE', 1);
      end
      else
      begin
        Assign(LogCArea20, 'RUNSCAN.BAT');
        Rewrite(LogCArea20);
        WriteLn(LogCArea20, 'SET MODEINFO='+PhonArea18Text);
        WriteLn(LogCArea20, KeysArea30Text+'SCANMODE');               { Finish the output line. }
        WriteLn(LogCArea20, 'SET MODEINFO=');
        Close(LogCArea20);
        if IOResult <> 0 then
        begin
          UpdateTransfer(3);
        end
        else
        begin
          HostCfgWriteClose := RunExternalProgram('', GetEnv('COMSPEC')+'/E:1024 /C RUNSCAN.BAT', 1, 1, 1);
        end;
        Erase(LogCArea20View);                                        { Remove the file from disk. }
        KeysArea22 := IOResult;
      end;
    end;

    {$F+}
    procedure HostCfgFindStart(cE: TStr40; cC: Byte; cA: Byte; Value4: Byte);
    var
      Value5: Byte;
      Temp7: TByteArray1;
    begin
      WriteMemory(52, 2, 70, Value + 3, CostArea20, CostArea21, 3, 1, HostArea15, cE);
      for WritArea38 := 1 to Value do
      begin
        ColoSeleUpdateColoSele14(2, WritArea38Value, 'Mode '+DosUti29GetDosUti293(Temp4[WritArea38].v)+' '+
  StriMessGetStriMess(
Temp5.v[WritArea38].v, 4)+'x'+StriMessGetStriMess2(Temp6[WritArea38].v));
      end;
      Value5 := 1;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(1, Value, Value5, CostArea23, 1, 0, 0);
      if LastKey = 13 then
      begin
        if Value4 <> 0 then
        begin
          ScrArea32View[cC] := 'VGA '+StriMessGetStriMess(Temp5.v[Value5].v, 4)+'x'+StriMessGetStriMess2(
Temp6[Value5].v);
        end;
        DialArea10View[cA] := Temp4[Value5].v;
        DialArea10View[cA + 1] := 0;
        DialArea10View[cA + 2] := 0;
        DialArea10View[cA + 3] := 0;
      end;
      ColoSeleUpdateColoSele28;
    end;

  begin
    TermKeysUpdateTermKeys9('SCANMODE accesses your hardware directly, reboot if needed', 50, 1);
    if (ScrArea18View > 0) and (DialogsGetDialogs11('DANGER, running under multitasker, try anyway ?', 0, 0) = 0) then
    begin
      Exit;
    end;
    FindFirst('MODEINFO.DAT', 32, SearchRec(ModeArea76View));         { Start the directory search. }
    if (DosStatus <> 0) or (FileArea101<=1) then
    begin
      HostCfgWriteClose;
    end
    else if DialogsGetDialogs11('MODEINFO.DAT allready found, run SCANMODE again ?', 0, 0) <> 0 then
    begin
      HostCfgWriteClose;
    end;
    FindFirst('MODEINFO.DAT', 32, SearchRec(ModeArea76View));
    if (DosStatus <> 0) or (FileArea101<=1) then                      { Check the DOS return code. }
    begin
      TermKeysUpdateTermKeys8('No MODEINFO.DAT file', 1);
    end
    else
    begin
      Assign(ImpoArea17, 'MODEINFO.DAT');
      Reset(ImpoArea17, 1);
      Seek(ImpoArea17, 1);
      Value := 1;
      FillChar(Value2, 120, 0);                                       { Initialise the work area. }
      Value2 := 3;
      Temp3.v := 80;
      Value3 := 25;
      while (Byte(Eof(ImpoArea17)) = 0) and (Value < 20) do
      begin
        Inc(Value);
        BlockRead(ImpoArea17, Temp4[Value].v, 6);
      end;
      Close(ImpoArea17);
      HostCfgFindStart(' Start ', 1, 1, 1);
      HostCfgFindStart(' Other ', 2, 5, 1);
      HostCfgFindStart(' Exit ', 3, 9, 1);
      HostCfgFindStart(' 132x25 ', 3, 13, 0);
      for SetuArea9Index := 0 to 3 do
      begin
        ColoSeleUpdateColoSele16(23, SetuArea9 + 12, CostArea22, StriMessClearStriMess(ScrArea32View[SetuArea9 + 1], 20));
        for WritArea38Index := 1 to 4 do
        begin
          if DialArea10View[SetuArea9 shl 2 + WritArea38] <> 0 then
          begin
            ColoSeleUpdateColoSele14(WritArea38 * 5 + 52, SetuArea9 + 12, DosUti29GetDosUti292(DialArea10View[SetuArea9
  shl 2 + WritArea38]));
          end;
        end;
      end;
    end;
  end;

  {$F+}
  function GetHostCfg(InnerArg: Byte): TStr4;
  begin
    case InnerArg of
      0:
        begin
          GetHostCfg := 'Off ';
        end;
      1:
        begin
          GetHostCfg := 'Fast';
        end;
    else
      GetHostCfg := 'Slow';
    end;
  end;

  {$F+}
  function HostCfgGetHostCfg(InnerArg: Byte): TStr6;
  begin
    case InnerArg of
      0:
        begin
          HostCfgGetHostCfg := 'Auto  ';
        end;
      1:
        begin
          HostCfgGetHostCfg := '25    ';
        end;
      2:
        begin
          HostCfgGetHostCfg := '30    ';
        end;
      3:
        begin
          HostCfgGetHostCfg := '43/50 ';
        end;
      4:
        begin
          HostCfgGetHostCfg := 'Custom';
        end;
    end;
  end;

  {$F+}
  function GetScreen(InnerArg: Byte): TStr10;
  begin
    case InnerArg of
      0:
        begin
          GetScreen := 'Yes       ';
        end;
      1:
        begin
          GetScreen := 'Only menus';
        end;
      2:
        begin
          GetScreen := 'No        ';
        end;
    end;
  end;

begin
  WriteMemory(CentreCol - 39, 1, CentreCol + 39, 22, CostArea20, CostArea21, 3, 1, HostArea15, ' Screen and colors ');
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele11(21, 1, 21, 20, CostArea5);
  ColoSeleUpdateColoSele14(21, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(21, 21, Chr(CostArea4));
  CostArea99 := CostArea21;
  TermKeysUpdateTermKeys16(2, 1, 'C', 'Colors');
  TermKeysUpdateTermKeys16(2, 2, 'A', 'Auto palette');
  ColoSeleUpdateColoSele14(23, 2, 'Color      Mono');
  TermKeysUpdateTermKeys16(2, 3, 'W', 'Windows sound');
  TermKeysUpdateTermKeys16(2, 4, 'E', 'Exploding windows');
  TermKeysUpdateTermKeys16(2, 5, 'D', 'Direct writes');
  TermKeysUpdateTermKeys16(2, 6, 'S', 'Snow checking');
  TermKeysUpdateTermKeys16(2, 7, 'K', 'Screen blanker');
  ColoSeleUpdateColoSele14(30, 7, 'External blanker');
  TermKeysUpdateTermKeys16(2, 8, 'H', 'Show snakes');
  TermKeysUpdateTermKeys16(2, 9, 'G', 'VGA Fadeout');
  TermKeysUpdateTermKeys16(2, 10, 'L', 'Use SND files');
  TermKeysUpdateTermKeys16(2, 11, 'R', 'Screen size');
  ColoSeleUpdateColoSele14(58, 11, 'Ax   Bx   Cx   Dx');
  TermKeysUpdateTermKeys16(2, 12, 'M', Chr(CostArea6)+Chr(InfoArea)+'Start  mode');
  TermKeysUpdateTermKeys16(2, 13, 'O', Chr(CostArea6)+Chr(InfoArea)+'Other  mode');
  TermKeysUpdateTermKeys16(2, 14, 'T', Chr(CostArea6)+Chr(InfoArea)+'Exit   mode');
  TermKeysUpdateTermKeys16(2, 15, 'X', Chr(HostIndentValue)+Chr(InfoArea)+'132x25 mode');
  TermKeysUpdateTermKeys16(2, 16, 'B', 'Big phonebook');
  TermKeysUpdateTermKeys16(2, 17, 'F', 'Force CP-850');
  TermKeysUpdateTermKeys16(2, 18, 'I', 'Find textmodes');
  TermKeysUpdateTermKeys16(2, 19, 'U', 'Use intensity');
  TermKeysUpdateTermKeys16(2, 20, 'Y', 'Only low ASCII');
  for WritArea38Index := 0 to 3 do
  begin
    ColoSeleUpdateColoSele14(23, WritArea38 + 12, '                       Registers:');
  end;
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(30, 2, StriMessGetStriMess2(HostArea17));
  ColoSeleUpdateColoSele14(40, 2, StriMessGetStriMess2(HostArea16));
  ColoSeleUpdateColoSele14(23, 3, StriMessGetStriMess27(HostArea18));
  ColoSeleUpdateColoSele14(23, 4, GetHostCfg(HostArea19));
  ColoSeleUpdateColoSele14(23, 5, GetScreen(HostArea20));
  ColoSeleUpdateColoSele14(23, 6, StriMessGetStriMess27(HostArea21));
  ColoSeleUpdateColoSele14(23, 7, StriMessGetStriMess2(WritArea98));
  ColoSeleUpdateColoSele14(50, 7, ScrArea31);
  ColoSeleUpdateColoSele14(23, 8, StriMessGetStriMess27(HostArea22));
  ColoSeleUpdateColoSele14(23, 9, StriMessGetStriMess27(HostArea23));
  ColoSeleUpdateColoSele14(23, 10, StriMessGetStriMess27(HostArea24));
  ColoSeleUpdateColoSele14(23, 11, HostCfgGetHostCfg(HostArea25));
  for SetuArea9Index := 0 to 3 do
  begin
    ColoSeleUpdateColoSele14(23, SetuArea9 + 12, ScrArea32View[SetuArea9 + 1]);
    for WritArea38Index := 1 to 4 do
    begin
      if DialArea10View[SetuArea9 shl 2 + WritArea38] <> 0 then
      begin
        ColoSeleUpdateColoSele14(WritArea38 * 5 + 52, SetuArea9 + 12, DosUti29GetDosUti292(DialArea10View[SetuArea9 shl 2
  + WritArea38]));
      end;
    end;
  end;
  ColoSeleUpdateColoSele14(23, 16, StriMessGetStriMess27(EntrArea14));
  ColoSeleUpdateColoSele14(23, 17, StriMessGetStriMess27(HostArea26));
  ColoSeleUpdateColoSele14(23, 19, StriMessGetStriMess27(HostArea27));
  ColoSeleUpdateColoSele14(23, 20, StriMessGetStriMess27(HostArea28));
  repeat
    LogCArea2Text := 'CAWEDSKHGLRMOTXBFIUY';
    Move(CostArea8, CostArea9, LogCArea2);                            { Copy the data to the destination. }
    DosUti26UpdateDosUti2611('SCRCOLOR.HLP', '');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    LineTimeOpenLine(1);
    LastKey := DosUti26ClearDosUti26(1, 20, HostArea43, CostArea23, 1, 20, 1);
    if LastKey = 13 then
    begin
      case HostArea43 of
        1:
          begin
            HostCfgUpdateMenu;
          end;
        2:
          begin
            if DownArea6Value = 1 then
            begin
              DialogsUpdateMenu;
            end
            else
            begin
              ClosArea72 := DosUArea16;
              DosUArea16 := 0;
              SetuArea9 := DosUti26GetDosUti2612(30, 2, CostArea22, SetuArea17, 2, 14, HostArea17);
              if SetuArea9 = 13 then
              begin
                SetuArea9 := DosUti26GetDosUti2612(40, 2, CostArea22, SetuArea17, 2, 14, HostArea16);
              end;
              DosUArea16 := ClosArea72;
            end;
          end;
        3:
          begin
            if DownArea6Value <> 0 then
            begin
              DialogsUpdateMenu;
            end
            else
            begin
              ColoSeleUpdateColoSele24(23, 3, HostArea18);
              WritArea11 := HostArea18;
            end;
          end;
        4:
          begin
            if DownArea6Value <> 0 then
            begin
              DialogsUpdateMenu;
            end
            else
            begin
              Inc(HostArea19);
              if HostArea19 > 2 then
              begin
                HostArea19 := 0;
              end;
              ColoSeleUpdateColoSele16(23, 4, CostArea22, GetHostCfg(HostArea19));
              DialArea3Flag := HostArea19 <> 0;
              if HostArea19 = 2 then
              begin
                HostArea := 4;
              end
              else
              begin
                HostArea := 1;
              end;
            end;
          end;
        5:
          begin
            Inc(HostArea20);
            if HostArea20 > 2 then
            begin
              HostArea20 := 0;
            end;
            ColoSeleUpdateColoSele14(23, 5, GetScreen(HostArea20));
            UpdatePhoneUI;
          end;
        6:
          begin
            ClosArea72 := 1;
            if (HostArea21 = 0) and (ScrArea18Value = 2) then
            begin
              ClosArea72 := DialogsGetDialogs11('Not advised under OS/2, use anyway', 0, 0);
            end;
            if ClosArea72 <> 0 then
            begin
              ColoSeleUpdateColoSele24(23, 6, HostArea21);
            end;
            OpCrArea13 := HostArea21;
          end;
        7:
          begin
            SetuArea9 := DosUti26GetDosUti2614(23, 7, CostArea22, SetuArea17, 5, 65535, WritArea98Value);
            if SetuArea9 <> 27 then
            begin
              WritReseGetWritRese2(50, 7, 25, ScrArea31View);
            end;
          end;
        8:
          begin
            ColoSeleUpdateColoSele24(23, 8, HostArea22);
          end;
        9:
          begin
            ColoSeleUpdateColoSele24(23, 9, HostArea23);
          end;
        10:
          begin
            ColoSeleUpdateColoSele24(23, 10, HostArea24);
          end;
        11:
          begin
            Inc(HostArea25);
            if HostArea25 > 4 then
            begin
              HostArea25 := 0;
            end;
            ColoSeleUpdateColoSele14(23, 11, HostCfgGetHostCfg(HostArea25));
          end;
        12..15:
          begin
            WritReseGetWritRese2(23, HostArea43, 20, ScrArea32View[HostArea43 - 11]);
            if LastKey = 13 then                                      { Check the keyboard input. }
            begin
              CostArea := 1;
              DosUArea16 := 0;
              LastKey := 13;
              for WritArea38Index := 1 to 4 do
              begin
                if LastKey = 13 then
                begin
                  DownArea21Word := (HostArea43 - 12) shl 2 + WritArea38;
                  LogCArea2Text := DosUti29GetDosUti292(DialArea10View[DownArea21Word]);
                  { Check the keyboard input. }
                  LastKey := DosUti26GetDosUti2611(WritArea38 * 5 + 52, HostArea43, CostArea22, SetuArea17, 4,
  LogCArea2Text, ProtocolCharsView);
                  DialArea10View[DownArea21Word] := Word(UppercaseDosUti29(LogCArea2Text));
                  if DialArea10View[DownArea21Word] = 0 then
                  begin
                    ColoSeleUpdateColoSele14(WritArea38 * 5 + 52, HostArea43, '    ');
                  end
                  else
                  begin
                    ColoSeleUpdateColoSele14(WritArea38 * 5 + 52, HostArea43, DosUti29GetDosUti292(
  DialArea10View[DownArea21Word]));
                  end;
                  CostArea := 0;
                end;
              end;
            end;
            LastKey := 0;                                             { Check the keyboard input. }
          end;
        16:
          begin
            ColoSeleUpdateColoSele24(23, 16, EntrArea14);
          end;
        17:
          begin
            ColoSeleUpdateColoSele24(23, 17, HostArea26);
            if HostArea26 <> 0 then
            begin
              ColoSeleUpdateColoSele38(850);
            end
            else
            begin
              ColoSeleUpdateColoSele38(865);
            end;
          end;
        18:
          begin
            UpdateHostCfg;
          end;
        19:
          begin
            ColoSeleUpdateColoSele24(23, 19, HostArea27);
            ColoSeleUpdateColoSele39(HostArea27);
          end;
        20:
          begin
            ColoSeleUpdateColoSele24(23, 20, HostArea28);
            if HostArea28 <> 0 then
            begin
              InfoArea18 := 32;
              WritArea104 := 45;
              ClosArea99 := 42;
              ColoSeleUpdateColoSele38(100);
            end
            else
            begin
              InfoArea18 := 177;
              WritArea104 := 196;
              ClosArea99 := 254;
              ColoSeleUpdateColoSele40;
              if HostArea26 <> 0 then
              begin
                ColoSeleUpdateColoSele38(850);
              end;
            end;
          end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until (LastKey = 27) or (Byte(Arg2) = 0);
  LastKey := 0;
  ColoSeleUpdateColoSele28;
end;

{$F+}
procedure HostCfgUpdateHostCfg2;
  {$F+}
  procedure SetConnect;
  begin
    ColoSeleUpdateColoSele30;
    WriteMemory(CentreCol - 38, 6, CentreCol + 38, 16, CostArea20, CostArea21, 3, 1, HostArea15, ' Keyword defaults ');
    CostArea99 := CostArea20;
    for WritArea38Index := 1 to 9 do
    begin
      ColoSeleUpdateColoSele14(37, WritArea38Value, Chr(CostArea5));
    end;
    ColoSeleUpdateColoSele14(37, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(37, 10, Chr(CostArea4));
    CostArea99 := CostArea21;
    TermKeysUpdateTermKeys16(2, 1, 'S', 'Start costs       @START');
    TermKeysUpdateTermKeys16(2, 2, 'C', 'Connect costs     @CONNECT');
    TermKeysUpdateTermKeys16(2, 3, 'M', 'Minimum charge    @MINIMUM');
    TermKeysUpdateTermKeys16(2, 4, 'A', 'Maximum           @MAXIMUM');
    TermKeysUpdateTermKeys16(2, 5, 'O', 'Connect seconds   @CONNECTSEC');
    TermKeysUpdateTermKeys16(2, 6, 'H', 'Charge second     @CHARGESECOND');
    TermKeysUpdateTermKeys16(2, 7, 'T', 'Start at once     @STARTATONCE');
    TermKeysUpdateTermKeys16(2, 8, 'P', 'Pay by period     @PAYBYPERIOD');
    TermKeysUpdateTermKeys16(2, 9, 'D', 'Discount rate     @DISCOUNT');
    CostArea99 := CostArea22;
    ColoSeleUpdateColoSele14(39, 1, StriMessGetStriMess43(HostArea36));
    ColoSeleUpdateColoSele14(39, 2, StriMessGetStriMess43(HostArea37Count));
    ColoSeleUpdateColoSele14(39, 3, StriMessGetStriMess43(HostArea38Count));
    ColoSeleUpdateColoSele14(39, 4, StriMessGetStriMess43(ConnArea28));
    ColoSeleUpdateColoSele14(39, 5, StriMessGetStriMess2(HostArea39));
    ColoSeleUpdateColoSele14(39, 6, StriMessGetStriMess2(HostArea40Word));
    ColoSeleUpdateColoSele14(39, 7, StriMessGetStriMess27(HostArea41));
    ColoSeleUpdateColoSele14(39, 8, StriMessGetStriMess2(PbSeArea371));
    ColoSeleUpdateColoSele14(39, 9, StriMessGetStriMess2(HostArea42));
    repeat
      LogCArea2Text := 'SCMAOHTPD';
      Move(CostArea8, CostArea9, LogCArea2);                          { Copy the data to the destination. }
      LineTimeOpenLine(34);
      DosUti26UpdateDosUti2611('COSTMANA.HLP', '');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      LastKey := DosUti26ClearDosUti26(1, 9, HostArea47, CostArea23, 1, 36, 1);
      if LastKey = 13 then
      begin
        case HostArea47 of
          1:
            begin
              SetuArea9 := DosUti26GetDosUti2617(39, 1, CostArea22, SetuArea17, 8, 99999999, HostArea36Value);
            end;
          2:
            begin
              SetuArea9 := DosUti26GetDosUti2617(39, 2, CostArea22, SetuArea17, 8, 99999999, HostArea37Value);
            end;
          3:
            begin
              SetuArea9 := DosUti26GetDosUti2617(39, 3, CostArea22, SetuArea17, 8, 99999999, HostArea38);
            end;
          4:
            begin
              SetuArea9 := DosUti26GetDosUti2617(39, 4, CostArea22, SetuArea17, 8, 99999999, ConnArea28Value);
            end;
          5:
            begin
              SetuArea9 := DosUti26GetDosUti2612(39, 5, CostArea22, SetuArea17, 3, 200, HostArea39);
            end;
          6:
            begin
              SetuArea9 := DosUti26GetDosUti2614(39, 6, CostArea22, SetuArea17, 4, 9999, HostArea40);
            end;
          7:
            begin
              ColoSeleUpdateColoSele24(39, 7, HostArea41);
            end;
          8:
            begin
              SetuArea9 := DosUti26GetDosUti2614(39, 8, CostArea22, SetuArea17, 5, 65535, PbSeArea371Value);
            end;
          9:
            begin
              SetuArea9 := DosUti26GetDosUti2612(39, 9, CostArea22, SetuArea17, 3, 100, HostArea42);
            end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey = 27;
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele31;
  end;

begin
  WriteMemory(CentreCol - 30, 3, CentreCol + 30, 21, CostArea20, CostArea21, 3, 1, HostArea15, ' Cost management ');
  CostArea99 := CostArea20;
  for WritArea38Index := 1 to 17 do
  begin
    ColoSeleUpdateColoSele14(22, WritArea38Value, Chr(CostArea5));
  end;
  ColoSeleUpdateColoSele14(22, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(22, 18, Chr(CostArea4));
  CostArea99 := CostArea21;
  TermKeysUpdateTermKeys16(2, 1, 'C', 'Calculate costs');
  TermKeysUpdateTermKeys16(2, 2, '1', 'Cost file 1');
  TermKeysUpdateTermKeys16(2, 3, '2', 'Cost file 2');
  TermKeysUpdateTermKeys16(2, 4, '3', 'Cost file 3');
  TermKeysUpdateTermKeys16(2, 5, 'U', 'Currency string');
  TermKeysUpdateTermKeys16(2, 6, 'D', 'Decimalpoint');
  TermKeysUpdateTermKeys16(2, 7, 'O', 'Cost editor');
  TermKeysUpdateTermKeys16(2, 8, 'I', 'External editor');
  TermKeysUpdateTermKeys16(2, 9, 'S', 'Show at connect');
  TermKeysUpdateTermKeys16(2, 10, 'H', 'Show costs after');
  TermKeysUpdateTermKeys16(2, 11, 'W', 'Show in pointsystem');
  TermKeysUpdateTermKeys16(2, 12, 'F', 'Show when faxing');
  TermKeysUpdateTermKeys16(2, 13, 'X', 'Max costs per day');
  TermKeysUpdateTermKeys16(2, 14, 'R', '2. currency string');
  TermKeysUpdateTermKeys16(2, 15, 'Y', '2. currency calc.');
  TermKeysUpdateTermKeys16(2, 16, 'L', '2. calculator');
  TermKeysUpdateTermKeys16(2, 17, 'K', 'Keyword defaults');
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(24, 1, StriMessGetStriMess27(PbSeArea368));
  ColoSeleUpdateColoSele14(24, 2, PbSeArea369);
  ColoSeleUpdateColoSele14(24, 3, HostArea30);
  ColoSeleUpdateColoSele14(24, 4, HostArea31);
  ColoSeleUpdateColoSele14(24, 5, WritArea112);
  ColoSeleUpdateColoSele14(24, 6, StriMessGetStriMess2(PbSeArea370));
  ColoSeleUpdateColoSele14(24, 9, StriMessGetStriMess27(ClosArea109));
  ColoSeleUpdateColoSele14(24, 10, StriMessGetStriMess27(ClosArea110));
  ColoSeleUpdateColoSele14(24, 11, StriMessGetStriMess27(HostArea32));
  ColoSeleUpdateColoSele14(24, 12, StriMessGetStriMess27(HostArea33));
  ColoSeleUpdateColoSele14(24, 13, StriMessGetStriMess43(WritArea113));
  ColoSeleUpdateColoSele14(24, 14, HostArea34);
  ColoSeleUpdateColoSele14(24, 15, StriMessGetStriMess2(HostArea35));
  repeat
    LogCArea2Text := 'C123UDOISHWFXRYLK';
    Move(CostArea8, CostArea9, LogCArea2);                            { Copy the data to the destination. }
    LineTimeOpenLine(33);
    DosUti26UpdateDosUti2611('COSTMANA.HLP', '');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    LastKey := DosUti26ClearDosUti26(1, 17, HostArea46, CostArea23, 1, 21, 1);
    if LastKey = 13 then
    begin
      case HostArea46 of
        1:
          begin
            ColoSeleUpdateColoSele24(24, 1, PbSeArea368);
          end;
        2:
          begin
            SetuArea9 := WritReseGetWritRese2(24, 2, 12, PbSeArea369);
          end;
        3:
          begin
            SetuArea9 := WritReseGetWritRese2(24, 3, 12, HostArea30);
          end;
        4:
          begin
            SetuArea9 := WritReseGetWritRese2(24, 4, 12, HostArea31View);
          end;
        5:
          begin
            SetuArea9 := WritReseGetWritRese2(24, 5, 5, WritArea112);
          end;
        6:
          begin
            SetuArea9 := DosUti26GetDosUti2612(24, 6, CostArea22, SetuArea17, 1, 4, PbSeArea370);
            StriArea4Value := PbSeArea370;
          end;
        7, 8:
          begin
            WritArea38 := DialogsGetDialogs13('Select costfile', PbSeArea369, HostArea30, HostArea31, 0, 1);
            if WritArea38 > 0 then
            begin
              if HostArea46 = 7 then
              begin
                if HostArea29View2[WritArea38].v <> 0 then
                begin
                  UpdateKeyTables11(WritArea38Value);
                end
                else
                begin
                  TermKeysUpdateTermKeys8('No costfile defined', 1);
                end;
              end
              else
              begin
                if TermKeysFindTermKeys(HostArea29View[WritArea38]) = 0 then
                begin
                  { Associate the file with its DOS name. }
                  Assign(LogCArea20, KeysArea30Text+HostArea29View[WritArea38]);
                  UpdateKeyTables(LogCArea20Value);
                end;
                if ReportDialogsEditor(KeysArea30Text+HostArea29View[WritArea38]) <> 0 then
                begin
                end;
              end;
            end;
          end;
        9:
          begin
            ColoSeleUpdateColoSele24(24, 9, ClosArea109);
          end;
        10:
          begin
            ColoSeleUpdateColoSele24(24, 10, ClosArea110);
          end;
        11:
          begin
            ColoSeleUpdateColoSele24(24, 11, HostArea32);
          end;
        12:
          begin
            ColoSeleUpdateColoSele24(24, 12, HostArea33);
          end;
        13:
          begin
            SetuArea9 := DosUti26GetDosUti2617(24, 13, CostArea22, SetuArea17, 8, 99999999, WritArea113Value);
          end;
        14:
          begin
            SetuArea9 := WritReseGetWritRese2(24, 14, 5, HostArea34);
          end;
        15:
          begin
            SetuArea9 := DosUti26GetDosUti2616(24, 15, CostArea22, SetuArea17, 6, 999999, HostArea35Value);
          end;
        16:
          begin
            LogCArea2Text := '0';
            { Check the keyboard input. }
            LastKey := TermKeysGetTermKeys17(LogCArea2, 'How much would you pay for 1000 '+HostArea34, 60, ConfigCharsView);
            if LastKey <> 65535 then
            begin
              WritArea41 := StriMessGetStriMess5(LogCArea2Text);
              if WritArea41<>0 then
              begin
                HostArea35 := 1000000 div WritArea41;
                ColoSeleUpdateColoSele14(24, 15, StriMessGetStriMess2(HostArea35)+'     ');
              end;
            end;
          end;
        17:
          begin
            SetConnect;
          end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey = 27;
  LastKey := 0;
  ColoSeleUpdateColoSele28;
end;

end.
