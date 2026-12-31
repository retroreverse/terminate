{ International settings and keyboard options. }
{$G+,A+}
unit SetupIntl;
interface
uses TTypes, TermVars, Dos, TermCnst, Dialogs, TermKeys, DosUti26, ColoSele, DosUti28, DosUti27, StriMess, StriHelp,
  OpCrt;
type
  TItems = array[0..64999] of Byte;
  TItems2 = array[0..64999] of Boolean;
  TItem = record v: Byte; x: array[1..4] of Byte end;
  TItems3 = array[1..13000] of TItem;
  PFields = ^TItems3;
  TItem2 = record v: Pointer; x: array[1..1] of Byte end;
  TItems4 = array[1..12999] of TItem2;
  TFields = record x: array[1..1] of Byte; v: TItems4 end;
  PFields2 = ^TFields;
  PString = ^String;
  PFields3 = ^TItems;
  PByte = ^Byte;
var
  SetuArea89Value: Byte absolute SetuArea89;
  PhonArea18Text: String absolute PhonArea18;
  SetuArea87Text: String absolute SetuArea87;
  WritArea38Index: Integer absolute WritArea38;
  WritArea38Value: Byte absolute WritArea38;
  ModeArea76View: TByteArray43 absolute ModeArea76;
  DosStatus: Word absolute DosError;                              { DOS result code }
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  SetuArea4Value: Byte absolute SetuArea4;
  SetuArea3Index: Integer absolute SetuArea3;
  SetuArea4Index: Integer absolute SetuArea4;
  SetuArea110Value: Byte absolute SetuArea110;
  SetuArea8View: TStr20 absolute SetuArea8;
  SetuArea8Value: Byte absolute SetuArea8;
  ClosArea61Value: Byte absolute ClosArea61;
  AllCharsView: TSet32 absolute AllChars;
  LogCArea2Text: String absolute LogCArea2;
  SetuArea2Value: Byte absolute SetuArea2;
  SetuArea3Count: Longint absolute SetuArea3;
  SetuArea13Count: Longint absolute SetuArea13;
  SetuArea13Ptr: Pointer absolute SetuArea13;
  SetuArea12Count: Longint absolute SetuArea12;
  ModeArea16View: TItems absolute ModeArea16;
procedure SetupIntlUpdateSetupIntl9;
implementation

{$F+}
procedure SetupIntlUpdateSetupIntl9;
var
  Addr: Pointer;
  Temp: Text;
  Num: Word;
  Num2: Word;
  Value: Byte;
  Temp2: TStr80;
  Value2: Byte;
  Value3: Byte;
  Value4: Byte;
  Value5: Byte;
  Value6: Byte;
  Value7: Byte;
  Value8: Byte;
  Temp3: TStr80;
  Total: Longint;
  Total2: Longint;
  Temp4: TByteArray26;
  Temp5: TByteArray2;
  Value9: Byte absolute Temp5;
  Temp6: TStr79 absolute Temp3;
  Value10: Byte absolute Temp4;
  Idx: Integer absolute Num;
  Idx2: Integer absolute Num2;
  Temp7: TStr79 absolute Temp2;
  Value11: Byte absolute Num2;
  {$F+}
  procedure UpdateSetupIntl;
  var
    Temp8: TByteArray24;
    Value12: Byte;
    Temp9: TStr80;
    Temp10: TStr79 absolute Temp9;
    Value13: Byte absolute Temp8;
    Temp11: TItems2 absolute Value12;
    Temp12: TItems absolute Value12;
    {$F+}
    function ClearColor(Value14: Byte): String;
    begin
      case Value14 of
        1:
          begin
            ClearColor := 'TERMINAT.HLP';
          end;
        2:
          begin
            ClearColor := 'MAINCONF.HLP';
          end;
        3:
          begin
            ClearColor := 'SCRCOLOR.HLP';
          end;
        4:
          begin
            ClearColor := 'COMMUNIC.HLP';
          end;
        5:
          begin
            ClearColor := 'GENERALM.HLP';
          end;
        6:
          begin
            ClearColor := 'TOGGLESM.HLP';
          end;
        7:
          begin
            ClearColor := 'MODEMDIA.HLP';
          end;
        8:
          begin
            ClearColor := 'FILEPATH.HLP';
          end;
        9:
          begin
            ClearColor := 'PROTOCOL.HLP';
          end;
        10:
          begin
            ClearColor := 'EMULATIO.HLP';
          end;
        11:
          begin
            ClearColor := 'HOSTSETT.HLP';
          end;
        12:
          begin
            ClearColor := 'LOGINSCR.HLP';
          end;
        13:
          begin
            ClearColor := 'USERSSET.HLP';
          end;
        14:
          begin
            ClearColor := 'POINTSYS.HLP';
          end;
        15:
          begin
            ClearColor := 'COSTMANA.HLP';
          end;
        16:
          begin
            ClearColor := 'PHONEBOO.HLP';
          end;
        17:
          begin
            ClearColor := 'FILETAGG.HLP';
          end;
        18:
          begin
            ClearColor := 'FILEMANA.HLP';
          end;
        19:
          begin
            ClearColor := 'CDROMPLA.HLP';
          end;
        20:
          begin
            ClearColor := 'FAXMANAG.HLP';
          end;
        21:
          begin
            ClearColor := 'PRSCRIPT.HLP';
          end;
        22:
          begin
            ClearColor := 'INTERNAT.HLP';
          end;
        23:
          begin
            ClearColor := 'ENDOFMAN.HLP';
          end;
        24:
          begin
            ClearColor := 'TERMINAT.DOC';
          end;
      end;
    end;

  begin
    if (SetuArea87 = 0) or (SetuArea88 <> 92) and (SetuArea89Value <> 58) then
    begin
      Temp10 := PhonArea18Text+SetuArea87Text;
    end
    else
    begin
      Temp10 := SetuArea87Text;
    end;
    WriteMemory(CentreCol - 30, 1, CentreCol + 30, 25, InfoArea7, InfoArea8, 3, 0, 0, '');
    FillChar(Value13, 24, 0);                                         { Initialise the work area. }
    ColoSeleUpdateColoSele16(1, 0, InfoArea7, Chr(ModeArea6)+ClearStriMess(32, 57)+Chr(ModeArea5));
    ColoSeleUpdateColoSele14(1, 24, Chr(ModeArea6)+ClearStriMess(32, 57)+Chr(ModeArea5));
    ColoSeleUpdateColoSele16(2, 0, ScrArea30, ' Description                  Helpfile       Found  Size');
    CostArea99 := InfoArea8;
    ColoSeleUpdateColoSele14(3, 1, 'Terminal mode');
    ColoSeleUpdateColoSele14(3, 2, 'Terminate configuration');
    ColoSeleUpdateColoSele14(3, 3, 'Screen and Colors');
    ColoSeleUpdateColoSele14(3, 4, 'Communications');
    ColoSeleUpdateColoSele14(3, 5, 'General options');
    ColoSeleUpdateColoSele14(3, 6, 'Toggles');
    ColoSeleUpdateColoSele14(3, 7, 'Modem and dialing');
    ColoSeleUpdateColoSele14(3, 8, 'Filenames and paths');
    ColoSeleUpdateColoSele14(3, 9, 'Protocols');
    ColoSeleUpdateColoSele14(3, 10, 'Emulations');
    ColoSeleUpdateColoSele14(3, 11, 'Host mode');
    ColoSeleUpdateColoSele14(3, 12, 'Auto login');
    ColoSeleUpdateColoSele14(3, 13, 'Users / IEMSI setup');
    ColoSeleUpdateColoSele14(3, 14, 'The Pointsystem');
    ColoSeleUpdateColoSele14(3, 15, 'Cost management');
    ColoSeleUpdateColoSele14(3, 16, 'The Phonebook');
    ColoSeleUpdateColoSele14(3, 17, 'File tagging and tagmenu');
    ColoSeleUpdateColoSele14(3, 18, 'The Filemanager');
    ColoSeleUpdateColoSele14(3, 19, 'CD audio player');
    ColoSeleUpdateColoSele14(3, 20, 'The Fax Manager');
    ColoSeleUpdateColoSele14(3, 21, 'PreScription language');
    ColoSeleUpdateColoSele14(3, 22, 'International information');
    ColoSeleUpdateColoSele14(3, 23, 'End of manual / Credits');
    ColoSeleUpdateColoSele14(3, 24, 'View compiled manual');
    SetuArea9 := 0;
    for WritArea38Index := 1 to 24 do
    begin
      ColoSeleUpdateColoSele14(32, WritArea38Value, ClearColor(WritArea38Value));
      { Start the directory search. }
      FindFirst(Temp9+ClearColor(WritArea38Value), 32, SearchRec(ModeArea76View));
      ColoSeleUpdateColoSele14(48, WritArea38Value, StriMessGetStriMess28(Ord(DosStatus = 0)));
      Temp11[WritArea38] := DosStatus = 0;
      if DosStatus = 0 then
      begin
        Inc(SetuArea9);
        ColoSeleUpdateColoSele14(54, WritArea38Value, StriMessGetStriMess(FileArea101 div 1024, 3)+'k');
      end;
    end;
    if SetuArea9 = 0 then
    begin
      TermKeysUpdateTermKeys8('No help files available in '+Temp9, 1);
      GetDosUti27;
      LastKey := 0;                                                   { Check the keyboard input. }
    end
    else
    begin
      Value12 := 1;
      while (Value12 < 24) and (ClearColor(Value12)<>SetuArea) and (Temp12[Value12] <> 0) do
      begin
        Inc(Value12);
      end;
      if Value12 = 24 then
      begin
        Value12 := 1;
      end;
      repeat
        repeat
          ModeArea3 := 0;
          for WritArea38Index := 1 to 24 do
          begin
            ModeArea16View[WritArea38] := Temp12[WritArea38];
          end;
          ModeArea4 := 1;
          ModeArea40 := 315;
          { Check the keyboard input. }
          LastKey := DosUti26ClearDosUti26(1, 24, Value12, CostArea23, 32, 43, 2);
          if LastKey = 315 then
          begin
            WriteMemory(CentreCol - 17, 5, CentreCol + 17, 15, CostArea20, CostArea21, 3, 1, HostArea15,
  ' Color codes in helpfiles ');
            ColoSeleUpdateColoSele14(2, 2, '^n   Normal text color');
            ColoSeleUpdateColoSele10(7, 2, 32, 2, CostArea21);
            ColoSeleUpdateColoSele14(2, 3, '^h   Highlighted text color');
            ColoSeleUpdateColoSele10(7, 3, 32, 3, CostArea22);
            ColoSeleUpdateColoSele14(2, 4, '^b   Bold text color');
            ColoSeleUpdateColoSele10(7, 4, 32, 4, ModeArea44);
            ColoSeleUpdateColoSele14(2, 5, '^r   Menu bar color');
            ColoSeleUpdateColoSele10(7, 5, 32, 5, CostArea23);
            ColoSeleUpdateColoSele14(2, 6, '^m   Menu color');
            ColoSeleUpdateColoSele10(7, 6, 32, 6, CostArea20);
            ColoSeleUpdateColoSele14(2, 7, '^t   Menu head color');
            ColoSeleUpdateColoSele10(7, 7, 32, 7, HostArea15);
            ColoSeleUpdateColoSele14(2, 8, '^f   Toggle flash/blink');
            ColoSeleUpdateColoSele10(7, 8, 32, 8, CostArea21 or 128);
            GetDosUti27;
            ColoSeleUpdateColoSele28;
            LastKey := 0;                                             { Check the keyboard input. }
          end
          else if LastKey <> 27 then
          begin
            if Value12 = 24 then
            begin
              ReportDialogsList(Temp9+ClearColor(Value12), 0);
              LastKey := 0;
            end
            else
            begin
              DosUti26UpdateDosUti2611(ClearColor(Value12), '');
              LastKey := 76;                                          { Check the keyboard input. }
            end;
          end;
        until (Value12 <> 24) or (LastKey = 27);
      until LastKey <> 0;
      if LastKey <> 76 then
      begin
        LastKey := 0;
      end;
    end;
    ColoSeleUpdateColoSele28;
  end;

  {$F+}
  procedure SetupIntlUpdateSetupIntl;
  var
    Num3: Word;
    Value15: Word;
    Idx3: Integer absolute Num3;
    Idx4: Integer absolute Value15;
  begin
    ColoSeleUpdateColoSele10(1, SetuArea4Value, 78, SetuArea4Value, CostArea23);
    MoveCursor(1, SetuArea4Value);                                    { Position the cursor in the window. }
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele11(79, 2, 79, Num2 - 1, 177);
    Num3 := Num2 - 2;
    if Idx div 10 <> 0 then
    begin
      Value15 := SetuArea3Index * 10 div (Idx div 10) * Idx3 div 100;
    end
    else
    begin
      Value15 := 1;
    end;
    if Idx3 - 1 < Idx4 then
    begin
      Value15 := Num3 - 1;
    end;
    ColoSeleUpdateColoSele8(79, Value15 + 2, 254);
    ColoSeleUpdateColoSele16(55, ScreenRows - 1, HostArea15, StriMessGetStriMess(SetuArea3Index, 4));
  end;

  {$F+}
  procedure SetupIntlUpdateSetupIntl2(InnerArg: Word; InnerArg2: Word);
  var
    Value16: Byte;
    Num3: Byte;
    Value17: Byte;
    Value15: Byte;
    Value18: Byte absolute InnerArg;
  begin
    Value := PFields(Addr)^[InnerArg2].v;
    { Locate the text in the string. }
    Value16 := Pos('^', PString(PFields2(Addr)^.v[InnerArg2].v)^);
    if (Value16 = 0) or (Value16 <> 0) and not (PFields3(PFields2(Addr)^.v[InnerArg2].v)^[Value16 + 1] in [98,
102, 104, 109, 110, 114, 116]) then
    begin
      ColoSeleUpdateColoSele16(1, Value18, Value, StriMessClearStriMess(Copy(PString(PFields2(Addr)^.v[InnerArg2].v)^, 1,
  78), 78));
    end
    else
    begin
      Num3 := 0;
      Value17 := 0;
      Value15 := PByte(PFields2(Addr)^.v[InnerArg2].v)^;
      while (Num3 < Value15) and (Value17 < 78) do
      begin
        Inc(Num3);
        if (PFields3(PFields2(Addr)^.v[InnerArg2].v)^[Num3] = 94) and (PFields3(
PFields2(Addr)^.v[InnerArg2].v)^[Num3 + 1] in [98, 102, 104, 109, 110, 114, 116]) then
        begin
          case PFields3(PFields2(Addr)^.v[InnerArg2].v)^[Num3 + 1] of
            110:
              begin
                Value := CostArea21;
              end;
            109:
              begin
                Value := CostArea20;
              end;
            104:
              begin
                Value := CostArea22;
              end;
            98:
              begin
                Value := ModeArea44;
              end;
            116:
              begin
                Value := HostArea15;
              end;
            114:
              begin
                Value := CostArea23;
              end;
            102:
              begin
                Value := Value xor 128;
              end;
          end;
          Inc(Num3);
        end
        else
        begin
          Inc(Value17);
          ColoSeleUpdateColoSele16(Value17, Value18, Value, Chr(PFields3(PFields2(Addr)^.v[InnerArg2].v)^[Num3]));
        end;
      end;
      ColoSeleUpdateColoSele16(Value17 + 1, Value18, CostArea21, ClearStriMess(32, 78 - Value17));
    end;
  end;

  {$F+}
  procedure SetupIntlUpdateSetupIntl3(InnerArg2: Byte);
  begin
    if Idx <= Idx2 then
    begin
      for WritArea38 := 1 to Num do
      begin
        SetupIntlUpdateSetupIntl2(WritArea38, WritArea38);
      end;
      for WritArea38 := Num + 1 to Num2 do
      begin
        ColoSeleUpdateColoSele12(1, WritArea38Value, 79, WritArea38Value, 3, 32);
      end;
    end
    else
    begin
      for WritArea38 := 1 to Num2 do
      begin
        if Idx>=Longint(SetuArea3Index - SetuArea4Index) + WritArea38 then
        begin
          SetupIntlUpdateSetupIntl2(WritArea38, Word(Longint(SetuArea3Index - SetuArea4Index) + WritArea38));
        end
        else
        begin
          ColoSeleUpdateColoSele12(1, WritArea38Value, 79, WritArea38Value, 3, 32);
        end;
      end;
    end;
    if InnerArg2 <> 0 then
    begin
      SetupIntlUpdateSetupIntl;
    end;
  end;

  {$F+}
  procedure SetupIntlUpdateSetupIntl4;
  var
    Num3: TByteArray2;
  begin
    if SetuArea4Index > 1 then
    begin
      SetupIntlUpdateSetupIntl2(SetuArea4, SetuArea3);
      Dec(SetuArea4);
      Dec(SetuArea3);
      SetupIntlUpdateSetupIntl;
    end
    else if SetuArea3Index > 1 then
    begin
      SetupIntlUpdateSetupIntl2(SetuArea4, SetuArea3);
      ColoSeleUpdateColoSele33(2, 1, 1, 78, ScreenRows - 2, 1, CostArea21);
      Dec(SetuArea3);
      SetupIntlUpdateSetupIntl2(SetuArea4, SetuArea3);
      SetupIntlUpdateSetupIntl;
    end;
  end;

  {$F+}
  procedure SetupIntlUpdateSetupIntl5;
  var
    Num3: TByteArray2;
  begin
    if SetuArea3Index < Idx then
    begin
      if SetuArea4Index < Idx2 then
      begin
        SetupIntlUpdateSetupIntl2(SetuArea4, SetuArea3);
        Inc(SetuArea4);
        Inc(SetuArea3);
        SetupIntlUpdateSetupIntl;
      end
      else
      begin
        SetupIntlUpdateSetupIntl2(SetuArea4, SetuArea3);
        ColoSeleUpdateColoSele33(1, 1, 1, 78, ScreenRows - 2, 1, CostArea21);
        Inc(SetuArea3);
        SetupIntlUpdateSetupIntl2(SetuArea4, SetuArea3);
        SetupIntlUpdateSetupIntl;
      end;
    end;
  end;

  {$F+}
  procedure SetupIntlUpdateSetupIntl6;
  var
    Num3: Word;
  begin
    for Num3 := 1 to Num do
    begin
      { Return the work area to the heap. }
      FreeMem(PFields2(Addr)^.v[Num3].v, PByte(PFields2(Addr)^.v[Num3].v)^ + 1);
    end;
    Num := 0;
  end;

  {$F+}
  function GetSetupIntl(InnerArg2: Byte): Byte;
  var
    Num3: TByteArray1;
  begin
    case InnerArg2 of
      181:
        begin
          GetSetupIntl := 180;
        end;
      182:
        begin
          GetSetupIntl := 180;
        end;
      183:
        begin
          GetSetupIntl := 191;
        end;
      184:
        begin
          GetSetupIntl := 191;
        end;
      185:
        begin
          GetSetupIntl := 180;
        end;
      186:
        begin
          GetSetupIntl := 179;
        end;
      187:
        begin
          GetSetupIntl := 191;
        end;
      188:
        begin
          GetSetupIntl := 217;
        end;
      189:
        begin
          GetSetupIntl := 217;
        end;
      190:
        begin
          GetSetupIntl := 217;
        end;
      198:
        begin
          GetSetupIntl := 195;
        end;
      199:
        begin
          GetSetupIntl := 195;
        end;
      200:
        begin
          GetSetupIntl := 192;
        end;
      201:
        begin
          GetSetupIntl := 218;
        end;
      202:
        begin
          GetSetupIntl := 193;
        end;
      203:
        begin
          GetSetupIntl := 194;
        end;
      204:
        begin
          GetSetupIntl := 195;
        end;
      205:
        begin
          GetSetupIntl := 196;
        end;
      206:
        begin
          GetSetupIntl := 197;
        end;
      207:
        begin
          GetSetupIntl := 193;
        end;
      208:
        begin
          GetSetupIntl := 193;
        end;
      209:
        begin
          GetSetupIntl := 194;
        end;
      210:
        begin
          GetSetupIntl := 194;
        end;
      211:
        begin
          GetSetupIntl := 192;
        end;
      212:
        begin
          GetSetupIntl := 192;
        end;
      213:
        begin
          GetSetupIntl := 218;
        end;
      214:
        begin
          GetSetupIntl := 218;
        end;
      215:
        begin
          GetSetupIntl := 197;
        end;
      216:
        begin
          GetSetupIntl := 197;
        end;
      221:
        begin
          GetSetupIntl := 219;
        end;
      222:
        begin
          GetSetupIntl := 219;
        end;
      249:
        begin
          GetSetupIntl := 250;
        end;
    else
      GetSetupIntl := InnerArg2;
    end;
  end;

  {$F+}
  procedure SetupIntlUpdateSetupIntl7(var InnerArg; InnerArg2: Word);
  var
    Value16: Byte;
  begin
    for Value16 := 1 to Byte(InnerArg) do
    begin
      TItems(InnerArg)[Value16] := GetSetupIntl(TItems(InnerArg)[Value16]);
    end;
  end;

  {$F+}
  function SetupIntlSetHelp: Byte;
  var
    Temp13: TByteArray257;
    TextBuf: String absolute Temp13;
    Value19: Byte absolute Temp13;
  begin
    SetupIntlSetHelp := 0;
    Num := 0;
    if (SetuArea87 = 0) or (SetuArea88 <> 92) and (SetuArea89Value <> 58) then
    begin
      Temp7 := PhonArea18Text+SetuArea87Text+SetuArea;
    end
    else
    begin
      Temp7 := SetuArea87Text+SetuArea;
    end;
    FindFirst(Temp2, 32, SearchRec(ModeArea76View));                  { Start the directory search. }
    if DosStatus <> 0 then
    begin
      Temp7 := PhonArea18Text+SetuArea;
    end;
    Assign(Temp, Temp2);
    SetTextBuf(Temp, SetuArea110Value, 4096);
    Reset(Temp);
    if IOResult = 0 then
    begin
      Value := CostArea21;
      TermKeysUpdateTermKeys7('Loading helpfile');
      { Check for the end of the file. }
      while (Byte(Eof(Temp)) = 0) and (Idx < 2000) and (MaxAvail>10000) do
      begin
        Inc(Num);
        ReadLn(Temp, TextBuf);
        if (PbSeArea4 = 850) or (HostArea26 <> 0) then
        begin
          SetupIntlUpdateSetupIntl7(Value19, 255);
        end;
        GetMem(PFields2(Addr)^.v[Num].v, Value19 + 1);
        PString(PFields2(Addr)^.v[Num].v)^ := TextBuf;
        { Locate the text in the string. }
        WritArea38 := Pos(#12, PString(PFields2(Addr)^.v[Num].v)^);
        if WritArea38 <> 0 then
        begin
          Delete(PString(PFields2(Addr)^.v[Num].v)^, WritArea38, 1);
        end;
        PFields(Addr)^[Num].v := Value;
        if Pos('^', PString(PFields2(Addr)^.v[Num].v)^) <> 0 then
        begin
          Value2 := StriMessGetStriMess34('^h', PString(PFields2(Addr)^.v[Num].v)^);
          Value3 := StriMessGetStriMess34('^n', PString(PFields2(Addr)^.v[Num].v)^);
          Value4 := StriMessGetStriMess34('^b', PString(PFields2(Addr)^.v[Num].v)^);
          Value5 := StriMessGetStriMess34('^t', PString(PFields2(Addr)^.v[Num].v)^);
          Value6 := StriMessGetStriMess34('^m', PString(PFields2(Addr)^.v[Num].v)^);
          Value7 := StriMessGetStriMess34('^r', PString(PFields2(Addr)^.v[Num].v)^);
          Value8 := StriMessGetStriMess34('^f', PString(PFields2(Addr)^.v[Num].v)^);
          if (Value2 > Value4) and (Value2 > Value3) and (Value2 > Value5) and (Value2 > Value6) and (Value2 > Value7)
  and (Value2 > Value8)
then
          begin
            Value := CostArea22;
          end
          else if (Value4 > Value2) and (Value4 > Value3) and (Value4 > Value5) and (Value4 > Value6) and (Value4 >
  Value7) and (Value4 >
Value8) then
          begin
            Value := ModeArea44;
          end
          else if (Value3 > Value2) and (Value3 > Value4) and (Value3 > Value5) and (Value3 > Value6) and (Value3 >
  Value7) and (Value3 >
Value8) then
          begin
            Value := CostArea21;
          end
          else if (Value5 > Value2) and (Value5 > Value4) and (Value5 > Value3) and (Value5 > Value6) and (Value5 >
  Value7) and (Value5 >
Value8) then
          begin
            Value := HostArea15;
          end
          else if (Value6 > Value2) and (Value6 > Value4) and (Value6 > Value5) and (Value6 > Value3) and (Value6 >
  Value7) and (Value6 >
Value8) then
          begin
            Value := CostArea20;
          end
          else if (Value7 > Value2) and (Value7 > Value4) and (Value7 > Value5) and (Value7 > Value3) and (Value7 >
  Value6) and (Value7 >
Value8) then
          begin
            Value := CostArea23;
          end
          else if (Value8 > Value2) and (Value8 > Value4) and (Value8 > Value5) and (Value8 > Value3) and (Value8 >
  Value6) and (Value8 >
Value7) then
          begin
            Value := Value xor 128;
          end;
        end;
      end;
      ColoSeleUpdateColoSele28;
      if MaxAvail<=10000 then                                         { Check the largest free heap block. }
      begin
        TermKeysUpdateTermKeys8('Not enough memory, entire help not loaded', 1);
      end
      else if Byte(Eof(Temp)) = 0 then
      begin
        TermKeysUpdateTermKeys8('Help file to big, max '+StriMessGetStriMess2(2000)+' lines', 1);
      end;
      Close(Temp);
      KeysArea22 := IOResult;
      if Num = 0 then
      begin
        TermKeysUpdateTermKeys8('Empty helpfile : '+SetuArea, 1);
      end
      else
      begin
        SetupIntlSetHelp := 1;
      end;
    end
    else
    begin
      TermKeysUpdateTermKeys8('Could not open helpfile : '+SetuArea, 1);
    end;
  end;

  {$F+}
  function SetupIntlGetSetupIntl: Byte;
  var
    Num3: TByteArray1;
  begin
    SetupIntlGetSetupIntl := 0;
    SetuArea8View := StriHelpGetStriHelp12(SetuArea8);
    Inc(SetuArea3);
    if SetuArea3Index > Idx then
    begin
      SetuArea3 := Num;
    end;
    ClosArea72 := 0;
    if SetuArea8Value <> 0 then
    begin
      for WritArea38 := SetuArea3 to Num do
      begin
        { Locate the text in the string. }
        if Pos(SetuArea8, StriHelpGetStriHelp12(PString(PFields2(Addr)^.v[WritArea38].v)^)) <> 0 then
        begin
          SetuArea3 := WritArea38;
          WritArea38 := Num;
          ClosArea72 := 1;
        end;
      end;
    end;
    if ClosArea61Value <> 0 then
    begin
      for WritArea38 := SetuArea3 + 1 to Num do
      begin
        { Locate the text in the string. }
        if Pos(ClosArea61, StriHelpGetStriHelp12(PString(PFields2(Addr)^.v[WritArea38].v)^)) <> 0 then
        begin
          SetuArea3 := WritArea38;
          WritArea38 := Num;
          ClosArea72 := 1;
        end;
      end;
    end;
    if ClosArea72 <> 0 then
    begin
      SetupIntlGetSetupIntl := 1;
      if Idx <= Idx2 then
      begin
        SetuArea4 := SetuArea3;
      end
      else if Idx - SetuArea3Index >= Idx2 then
      begin
        SetuArea4 := 1;
      end
      else
      begin
        SetuArea4 := Num2 - (Num - SetuArea3);
      end;
      SetupIntlUpdateSetupIntl3(1);
    end
    else
    begin
      Dec(SetuArea3);
    end;
  end;

  {$F+}
  procedure SetupIntlUpdateSetupIntl8(var InnerArg; InnerArg2: Word);
  begin
    while Pos('^b', String(InnerArg)) <> 0 do                         { Locate the text in the string. }
    begin
      Delete(String(InnerArg), Pos('^b', String(InnerArg)), 2);
    end;
    while Pos('^n', String(InnerArg)) <> 0 do
    begin
      Delete(String(InnerArg), Pos('^n', String(InnerArg)), 2);
    end;
    while Pos('^h', String(InnerArg)) <> 0 do
    begin
      Delete(String(InnerArg), Pos('^h', String(InnerArg)), 2);       { Remove characters from the string. }
    end;
    while Pos('^t', String(InnerArg)) <> 0 do
    begin
      Delete(String(InnerArg), Pos('^t', String(InnerArg)), 2);
    end;
    while Pos('^m', String(InnerArg)) <> 0 do
    begin
      Delete(String(InnerArg), Pos('^m', String(InnerArg)), 2);
    end;
    while Pos('^r', String(InnerArg)) <> 0 do                         { Locate the text in the string. }
    begin
      Delete(String(InnerArg), Pos('^r', String(InnerArg)), 2);
    end;
    while Pos('^f', String(InnerArg)) <> 0 do
    begin
      Delete(String(InnerArg), Pos('^f', String(InnerArg)), 2);
    end;
    while Pos(#12, String(InnerArg)) <> 0 do
    begin
      Delete(String(InnerArg), Pos(#12, String(InnerArg)), 1);        { Remove characters from the string. }
    end;
  end;

  {$F+}
  function SetupIntlWriteKey(var InnerArg3; InnerArg2: String): Byte;
  begin
    SetupIntlWriteKey := 1;
    WriteLn(Text(InnerArg3), InnerArg2);
    KeysArea22 := IOResult;
    if KeysArea22 = 159 then
    begin
      TermKeysUpdateTermKeys7('OUT OF PAPER, PRESS ANY KEY TO CONTINUE, ESC TO ABORT');
      LastKey := GetDosUti27;                                         { Check the keyboard input. }
      ColoSeleUpdateColoSele28;
      if LastKey = 27 then
      begin
        SetupIntlWriteKey := 0;
      end;
    end;
  end;

  {$F+}
  procedure SetPrint;
  var
    Num3: Word;
    Temp13: Text;
    Temp14: TStr21;
    Num4: Word;
    Num5: Word;
    TextBuf2: String;
    Value20: Byte absolute Num3;
    Temp15: TStr20 absolute Temp14;
    Value21: Byte absolute Temp14;
    Idx5: Integer absolute Num4;
    Value19: Byte absolute Temp13;
    Idx6: Integer absolute Num5;
    Value22: Byte absolute TextBuf2;
  begin
    Num3 := DialogsGetDialogs13('Print help    ', 'Print only page', 'Print help file', 'Exit', 0, 1);
    LastKey := 0;                                                     { Check the keyboard input. }
    if Value20 in [0, 3] then
    begin
      Exit;
    end;
    Temp15 := 'PRN';
    SetuArea9 := TermKeysGetTermKeys17(Value21, 'Printer', 20, AllCharsView);
    if SetuArea9 <> 27 then
    begin
      Assign(Temp13, Temp14);
      LastKey := 0;                                                   { Check the keyboard input. }
      repeat
        Rewrite(Temp13);
        KeysArea22 := IOResult;
        if (KeysArea22 <> 0) and (DialogsGetDialogs11('Printer not online, try again ?', 0, 0) = 0) then
        begin
          Exit;
        end;
      until KeysArea22 = 0;
      if Num3 = 2 then
      begin
        Num4 := 1;
        Num5 := Num;
      end
      else
      begin
        Num4 := SetuArea3 - SetuArea4 + 1;
        if Idx5 < 1 then
        begin
          Num4 := 1;
        end;
        Num5 := Num4 + Num2 - 1;
      end;
      if SetupIntlWriteKey(Value19, 'File: '+SetuArea+', Lines '+StriMessGetStriMess2(Idx5)+'-'+StriMessGetStriMess2(
  Idx6)+#13#10+ClearStriMess(196, 34)+
#13#10) <> 0 then
      begin
        TermKeysUpdateTermKeys7('Printing');
        for Num3 := Num4 to Num5 do
        begin
          TextBuf2 := PString(PFields2(Addr)^.v[Num3].v)^;
          SetupIntlUpdateSetupIntl8(Value22, 255);
          if SetupIntlWriteKey(Value19, TextBuf2) = 0 then
          begin
            Break;
          end;
        end;
        ColoSeleUpdateColoSele28;
        WriteLn(Temp13, #12);                                         { Finish the output line. }
        KeysArea22 := IOResult;
      end;
      Close(Temp13);
      KeysArea22 := IOResult;
    end;
  end;

  {$F+}
  procedure SetupIntlUpdateFind;
  begin
    if MemAvail<14096 then                                            { Check available heap space. }
    begin
      TermKeysUpdateTermKeys8('Not enough memory for help', 1);
    end
    else
    begin
      GetMem(Addr, 10000);
      if SetupIntlSetHelp <> 0 then
      begin
        Num2 := ScreenRows - 2;
        WriteMemory(CentreCol - 39, 1, CentreCol + 40, ScreenRows, CostArea20, CostArea21, 3, 0, HostArea15, '');
        SetupIntlUpdateSetupIntl;
        CostArea99 := CostArea20;
        Value := CostArea21;
        ColoSeleUpdateColoSele8(79, 1, 30);
        ColoSeleUpdateColoSele8(79, Value11, 31);
        LogCArea2Text := Chr(ModeArea6)+' '+SetuArea+' '+Chr(ModeArea5);
        ColoSeleUpdateColoSele14(79 - LogCArea2, ScreenRows - 1, LogCArea2Text);
        ColoSeleUpdateColoSele14(2, ScreenRows - 1, Chr(ModeArea6)+' F=Find   N=Next   E=Edit   F1,L=Load   P=Print '+Chr(
  ModeArea5));
        ColoSeleUpdateColoSele14(53, ScreenRows - 1, Chr(ModeArea6)+'      '+Chr(ModeArea5));
        ColoSeleUpdateColoSele10(3, ScreenRows - 1, 50, ScreenRows - 1, HostArea15);
        ColoSeleUpdateColoSele10(54, ScreenRows - 1, 59, ScreenRows - 1, HostArea15);
        ColoSeleUpdateColoSele10(80 - LogCArea2, ScreenRows - 1, 77, ScreenRows - 1, HostArea15);
        ColoSeleUpdateColoSele22;
        if (SetuArea2Value <> 0) or (ClosArea61Value <> 0) then
        begin
          SetuArea3Count := 65537;
          SetuArea8View := SetuArea2;
          if SetupIntlGetSetupIntl = 0 then
          begin
            SetuArea3Count := 65537;
            SetupIntlUpdateSetupIntl3(1);
            if SetuArea2Value <> 0 then
            begin
              TermKeysUpdateTermKeys8('Could not find keyword: '+SetuArea2, 1);
            end;
          end;
        end
        else
        begin
          SetupIntlUpdateSetupIntl3(0);
          if (SetuArea3 = 1) and (SetuArea4 = 1) then
          begin
            Inc(SetuArea3, Num2 - 1);
            if SetuArea3Index > Idx then
            begin
              SetuArea3 := Num;
            end;
            if Idx2 < Idx then
            begin
              SetuArea4 := Num2;
            end
            else
            begin
              SetuArea4 := Num;
            end;
          end;
          SetupIntlUpdateSetupIntl;
        end;
        repeat
          LastKey := DosUti26GetDosUti2619(GetDosUti27);              { Check the keyboard input. }
          DosUti28ReadTimeDosUti28(6);
          case LastKey of
            76, 315:
              begin
                UpdateSetupIntl;
              end;
            328:
              begin
                SetupIntlUpdateSetupIntl4;
              end;
            336:
              begin
                SetupIntlUpdateSetupIntl5;
              end;
            329:
              begin
                if SetuArea3Index > 1 then
                begin
                  Dec(SetuArea3, Num2);
                  if SetuArea3Index < 1 then
                  begin
                    SetuArea3 := 1;
                  end;
                  SetuArea4 := 1;
                  SetupIntlUpdateSetupIntl3(1);
                end;
              end;
            337:
              begin
                if SetuArea3Index < Idx then
                begin
                  Inc(SetuArea3, Num2);
                  if SetuArea3Index > Idx then
                  begin
                    SetuArea3 := Num;
                  end;
                  if Idx2 < Idx then
                  begin
                    SetuArea4 := Num2;
                  end
                  else
                  begin
                    SetuArea4 := Num;
                  end;
                  SetupIntlUpdateSetupIntl3(1);
                end;
              end;
            327:
              begin
                if SetuArea3Index > 1 then
                begin
                  SetuArea3Count := 65537;
                  SetupIntlUpdateSetupIntl3(1);
                end;
              end;
            335:
              begin
                if SetuArea3Index < Idx then
                begin
                  if Idx2 < Idx then
                  begin
                    SetuArea4 := Num2;
                  end
                  else
                  begin
                    SetuArea4 := Num;
                  end;
                  SetuArea3 := Num;
                  SetupIntlUpdateSetupIntl3(1);
                end;
              end;
            318, 70:
              begin
                CostArea := 1;
                LogCArea2Text := SetuArea8;
                SetuArea9 := TermKeysGetTermKeys17(LogCArea2, 'Forward search, Enter keyword to find', 39, AllCharsView);
                SetuArea8View := Copy(LogCArea2Text, 1, 20);          { Extract the required part of the string. }
                CostArea := 0;
                ClosArea61Value := 0;
                if (SetuArea9 <> 27) and (SetuArea9 <> 65535) then
                begin
                  SetupIntlGetSetupIntl;
                end;
              end;
            78:
              begin
                SetupIntlGetSetupIntl;
              end;
            80:
              begin
                SetPrint;
              end;
          end;
        { Check the keyboard input. }
        until (LastKey = 27) or (LastKey = 13) or (LastKey = 32) or (LastKey = 69) or (LastKey = 76) or (LastKey = 301);
        ColoSeleUpdateColoSele28;
        SetupIntlUpdateSetupIntl6;
      end
      else
      begin
        UpdateSetupIntl;
      end;
      FreeMem(Addr, 10000);
    end;
  end;

begin
  Value9 := CostArea;
  CostArea := 0;
  Temp6 := SetuArea;
  Total := SetuArea13Count;
  SetuArea13Ptr := @DosUti26UpdateDosUti26;
  Total2 := SetuArea12Count;
  SetuArea12 := @GetDosUti26;
  Move(ModeArea17, Value10, 25);                                      { Copy the data to the destination. }
  repeat
    SetupIntlUpdateFind;
    if LastKey = 69 then
    begin
      ReportDialogsEditor(Temp2+GetLine(SetuArea3));
      LastKey := 69;
    end
    else if LastKey = 76 then
    begin
      LastKey := 69;                                                  { Check the keyboard input. }
    end;
  until LastKey <> 69;
  LastKey := 0;
  SetuArea13Count := Total;
  SetuArea12Count := Total2;
  SetuArea := Temp3;
  Move(Value10, ModeArea17, 25);
  CostArea := Value9;
end;

end.
