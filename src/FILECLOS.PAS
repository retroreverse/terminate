{ File handling. }
{$G+,A+}
unit FileClos;
interface
uses TTypes, TermVars, Dos, TermCnst, SetupIntl, Dialogs, TermScr, DosUti31, Startup, TermKeys, TwoObje, ClosRes4,
  DosUti19, ReceAnsw, TermEmul, CpuProbe, ClosRes9, DosUti22, FileTran, ClosRe10, DosUti23, AsynPro6, DosUti24, DosUti26,
  ColoSele, DosUti28, TermMain, WritRese, DosUti27, TimeSlic, StriMess, StriHelp, OpCrt;
type
  TItems = array[0..64999] of Byte;
  TItems2 = array[0..1202] of TStr53;
  TFields = record x: array[1..30] of Byte; v: String end;
  TFields2 = record x: array[1..21] of Byte; v: Byte end;
  TItems3 = array[0..1249] of TStr51;
  TItem = record v: Byte; x: array[1..1] of Byte end;
  TItems4 = array[0..32499] of TItem;
  TFields3 = record x: array[1..1] of Byte; v: Byte end;
  TItems5 = array[3..65002] of Byte;
  PByte = ^Byte;
  TItems6 = array[0..811] of TStr79;
  TItem2 = record v: Byte; x: array[1..79] of Byte end;
  TItems7 = array[0..811] of TItem2;
  TItems8 = array[0..16249] of TStr3;
  TItem3 = record v: Byte; x: array[1..53] of Byte end;
  TItems9 = array[0..1202] of TItem3;
  TFields4 = record x: array[1..249] of Byte; v: Byte end;
  PPointer = ^Pointer;
  PFields = ^TFields4;
  TFields5 = record x: array[1..254] of Byte; v: Word end;
  PFields2 = ^TFields5;
  TItems10 = array[0..6499] of TStr9;
  TFields6 = record x: array[1..27] of Byte; v: Word end;
  TFields7 = record x: array[1..1] of Byte; v: String end;
  TFields8 = record x: array[1..51] of Byte; v: String end;
  TFields9 = record x: array[1..51] of Byte; v: TStr24 end;
  TFields10 = record x: array[1..51] of Byte; v: Byte end;
var
  DownArea7Text: String absolute DownArea7;
  CostArea27Text: String absolute CostArea27;
  WritArea15Ptr: Pointer absolute WritArea15;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  AllCharsView: TSet32 absolute AllChars;
  UtilityCharsView: TSet32 absolute UtilityChars;
  DownArea23Text: String absolute DownArea23;
  ModeArea76View: TByteArray43 absolute ModeArea76;
  DosStatus: Word absolute DosError;                              { DOS result code }
  ClosArea143Text: String absolute ClosArea143;
  LogCArea2Text: String absolute LogCArea2;
  WritArea38Index: Integer absolute WritArea38;
  WritArea38Value: Byte absolute WritArea38;
  SetuArea110Value: Byte absolute SetuArea110;
  ClosArea51Ptr: Pointer absolute ClosArea51;
  DownAreaValue: Byte absolute DownArea;
  WritArea41Ptr: Pointer absolute WritArea41;
  DownAreaPtr: Pointer absolute DownArea;
  ClosArea51Count: Longint absolute ClosArea51;
  WritArea41Value: Byte absolute WritArea41;
  WritArea41Word: Word absolute WritArea41;
  LogCAreaValue: Byte absolute LogCArea;
  StarArea6Value: Byte absolute StarArea6;
  WritArea42Ptr: Pointer absolute WritArea42;
  SetuArea9Index: Integer absolute SetuArea9;
  SetuArea9Value: Byte absolute SetuArea9;
  ClosArea74Value: Byte absolute ClosArea74;
  CostArea42Value: Byte absolute CostArea42;
  DownArea6Value: Byte absolute DownArea6;
  DownArea51Value: Byte absolute DownArea51;
  ClosArea151Value: Byte absolute ClosArea151;
  ClosArea146View: TStr79 absolute ClosArea146;
  PbSeArea412Value: Byte absolute PbSeArea412;
  PbSeArea413Value: Byte absolute PbSeArea413;
  PbSeArea414Value: Byte absolute PbSeArea414;
  TimeArea14View: TByteArray12 absolute TimeArea14;
  DialArea25Text: String absolute DialArea25;
  ClosArea146Text: String absolute ClosArea146;
  FileArea14Value: Byte absolute FileArea14;
  CostArea31Value: Byte absolute CostArea31;
  LogCArea20View: TFile absolute LogCArea20;
  ClosArea51Value: Byte absolute ClosArea51;
  ScrArea18View: Shortint absolute ScrArea18;
  CpuPAreaValue: Byte absolute CpuPArea;
  WritArea47Value: Byte absolute WritArea47;
  FileArea75Flag: Boolean absolute FileArea75;
  CostArea37View2: TItems2 absolute CostArea37;
  BusySpinnerView: TItems absolute BusySpinner;
  ModeArea52View: TItems3 absolute ModeArea52;
  ModeArea55View: TItems3 absolute ModeArea55;
  ProtArea34View: TItems4 absolute ProtArea34;
  ProtArea35View: TItems4 absolute ProtArea35;
  InfoArea19View2: TItems6 absolute InfoArea19;
  InfoArea19View: TItems7 absolute InfoArea19;
  MonthAbbrevView: TItems8 absolute MonthAbbrev;
  LogCArea2View: TItems absolute LogCArea2;
  CostArea43View3: TItems9 absolute CostArea43;
  CostArea43View: TItems2 absolute CostArea43;
  WeekdayNamesView: TItems10 absolute WeekdayNames;
function GetFileClos(Arg: Byte): Byte;
procedure FileClosUpdateFileClos11;
implementation

{$F+}
function GetFileClos(Arg: Byte): Byte;
var
  Temp: TByteArray1;
begin
  GetFileClos := 0;
  { Locate the text in the string. }
  if (Arg <> 0) and ((Pos(TermKeysGetTermKeys19(CostArea34), StriHelpGetStriHelp12(DownArea7Text)) <> 0) or (Pos('+FCON',
  DownArea7Text) <> 0) or (Pos('FAX',
DownArea7Text) <> 0) or (Pos('CED', DownArea7Text) <> 0)) then
  begin
    WritReseClearWritRese;
    if CostArea35 <> 0 then
    begin
      ReceAnswUpdateReceAnsw;
    end
    else
    begin
      RunExternalProgram('', CostArea36, 0, 0, 1);
    end;
    GetFileClos := 1;
  end;
end;

{$F+}
procedure FileClosUpdateFileClos11;
var
  Temp2: TByteArray86;
  Value: Byte;
  Dispatch28: TByteArray29;
  Value2: Byte;
  Value3: Byte;
  Dispatch29: Word;
  Num: Word;
  Dispatch30: Word;
  Num2: Word;
  Dispatch31: Word;
  Temp3: TStr25;
  Temp4: TStr25;
  Temp5: TStr101;
  Temp6: TStr101;
  Temp7: TByteArray52;
  Temp8: TStr75;
  Total: Longint;
  Value4: Byte;
  Temp9: TByteArray3;
  Value5: Byte;
  Value6: Byte;
  Value7: Byte;
  Value8: Byte;
  Value9: Byte;
  Value10: Byte;
  Value11: Byte;
  Temp10: TStr46;
  Temp11: TStr47;
  Value12: Byte;
  Value13: Byte;
  Value14: Byte;
  Value15: Byte;
  Num3: Word absolute Temp9;
  Temp12: TFields6 absolute Dispatch28;
  Value16: Byte absolute Temp8;
  Value17: Byte absolute Temp7;
  Temp13: TFields7 absolute Dispatch28;
  Value18: Byte absolute Dispatch28;
  Temp14: TFields8 absolute Temp8;
  Temp15: TFields9 absolute Temp8;
  Temp16: TFields3 absolute Temp7;
  Value19: Byte absolute Temp6;
  Temp17: TFields10 absolute Temp6;
  Value20: Byte absolute Temp5;
  Value21: Byte absolute Temp4;
  Value22: Byte absolute Temp3;
  Temp18: TFields10 absolute Temp8;
  Temp19: TStr50 absolute Temp8;
  Temp20: TStr46 absolute Temp11;
  Temp21: Boolean absolute Value14;
  Temp22: TFields3 absolute Temp10;
  Temp23: TFields7 absolute Temp7;
  Temp24: TFields8 absolute Temp6;
  Temp25: TFields8 absolute Temp5;
  {$F+}
  procedure FileClosWriteWrite(InnerArg: TStr50; InnerArg2: Byte);
  var
    Temp26: TStr51;
    Num4: Word;
    Num5: Word;
    Temp27: TFile;
    Value23: Byte;
    Temp28: TByteArray1;
    Value24: Byte absolute Num5;
    uECY: TFileB absolute Temp27;
    Temp29: TStr50 absolute Temp26;
  begin
    FillChar(Value24, 55, 0);                                         { Initialise the work area. }
    Assign(Temp27, CostArea27Text+'T-LAST.BBS');
    Reset(Temp27, 55);
    if IOResult <> 0 then
    begin
      Rewrite(Temp27, 55);
      if IOResult <> 0 then
      begin
        Exit;
      end;
      for Value23 := 1 to 8 do
      begin
        Write(uECY, Value24);                                         { Send the next part of the output. }
      end;
      Reset(Temp27, 55);
      if IOResult <> 0 then
      begin
        Exit;
      end;
    end;
    if InnerArg2 <> 0 then
    begin
      for Value23 := 1 to 8 do
      begin
        Read(uECY, Value24);
        ColoSeleUpdateColoSele16(ScreenCols - 40, Value23 + 13, CostArea21, DosUti28GetDosUti285(Num4)+' '+
  StriMessClearStriMess(StriMessGetStriMess22(Temp26, 31), 31));
      end;
    end
    else
    begin
      for Value23 := 1 to 7 do
      begin
        Seek(Temp27, Value23);                                        { Position the file before the next transfer. }
        Read(uECY, Value24);
        Seek(Temp27, Value23 - 1);
        Write(uECY, Value24);
      end;
      FillChar(Value24, 55, 0);
      Temp29 := InnerArg;
      Num4 := DosUti28ReadTimeDosUti284;
      Num5 := ReadDateDosUti31;
      Seek(Temp27, 7);
      Write(uECY, Value24);                                           { Send the next part of the output. }
    end;
    Close(Temp27);
    KeysArea22 := IOResult;
  end;

  {$F+}
  procedure UpdateFileClos;
  begin
    if Value10 <> 0 then
    begin
      if Value14 <> 0 then
      begin
        DosUti24UpdateDosUti249(WritArea15Ptr, #27'[2J');
      end
      else
      begin
        DosUti24UpdateDosUti249(WritArea15Ptr, #12);
      end;
    end;
    ClearWindow;
    RunTermEmul11(1, 1);
    Value6 := 0;
    ClosArea72 := 0;
  end;

  {$F+}
  procedure FileClosUpdateFileClos;
  begin
    DosUti26UpdateDosUti2610;
    if Value10 <> 0 then
    begin
      while GetWritRese(FileArea50) <> 0 do
      begin
      end;
      WritReseClearWritRese;
    end;
  end;

  {$F+}
  function FileClosGetFileClos(InnerArg2: String): String;
  var
    Temp30: TStr79;
    Value25: Byte absolute Temp30;
  begin
    Value25 := 0;
    if Value14 <> 0 then
    begin
      if TermKeysFindTermKeys2(InnerArg2+'.ANS') <> 0 then
      begin
        Temp30 := CostArea27Text+InnerArg2+'.ANS';
      end
      else if FindClosRe10(InnerArg2+'.ANS') <> 0 then
      begin
        Temp30 := InnerArg2+'.ANS';
      end;
    end;
    if (Value14 = 0) or (Value25 = 0) then
    begin
      if TermKeysFindTermKeys2(InnerArg2+'.ASC') <> 0 then
      begin
        Temp30 := CostArea27Text+InnerArg2+'.ASC';
      end
      else if FindClosRe10(InnerArg2+'.ASC') <> 0 then
      begin
        Temp30 := InnerArg2+'.ASC';
      end;
    end;
    if Value25 = 0 then
    begin
      if TermKeysFindTermKeys2(InnerArg2+'.TXT') <> 0 then
      begin
        Temp30 := CostArea27Text+InnerArg2+'.TXT';
      end
      else if FindClosRe10(InnerArg2+'.TXT') <> 0 then
      begin
        Temp30 := InnerArg2+'.TXT';
      end;
    end;
    FileClosGetFileClos := Temp30;
  end;

  {$F+}
  function FileClosGetFileClos2: Byte;
  var
    Temp31: TByteArray1;
  begin
    FileClosGetFileClos2 := Ord((KeyReady <> 0) or (ClosArea157(WritArea15) <> 0));
  end;

  {$F+}
  procedure UpdateHangup;
  var
    Value26: Byte;
    Temp31: TByteArray1;
  begin
    Value26 := CostArea99;
    ColoArea12 := 0;
    ColoSeleUpdateColoSele16(1, ScreenRows, WritArea97, StriMessClearStriMess(
  'Alt-H Hangup, Alt-Y Chat, Alt-J DOS, Alt-E Edit: '+StriMessGetStriMess22(Temp8, 30),
ScreenCols));
    ColoArea12 := 1;
    CostArea99 := Value26;
  end;

  {$F+}
  procedure FileClosUpdateFileClos2(InnerArg2: String);
  var
    Value27: Byte;
    Value28: Byte absolute InnerArg2;
    Temp32: TItems absolute InnerArg2;
  begin
    if LastKey = 291 then                                             { Check the keyboard input. }
    begin
      Exit;
    end;
    for Value27 := 1 to Value28 do
    begin
      WritArea79(Temp32[Value27]);
    end;
    if Value10 <> 0 then
    begin
      DosUti24UpdateDosUti249(WritArea15Ptr, InnerArg2);
    end;
  end;

  {$F+}
  function GetTime(InnerArg2: Byte): Word;
  begin
    if LastKey = 291 then                                             { Check the keyboard input. }
    begin
      GetTime := 291;
    end
    else
    begin
      LastKey := 0;
      while LastKey = 0 do
      begin
        if (KeyReady = 0) and (Value10 <> 0) and (DosUti24GetDosUti249(WritArea15) = 0) then
        begin
          if FileArea76 <> 0 then
          begin
            UpdateTransfer(3);
          end;
          DialogsUpdateCarrier2(0);
          LastKey := 291;                                             { Check the keyboard input. }
        end;
        if LastKey <> 291 then
        begin
          if (Dispatch29 > 0) and (Value5 <> 0) then
          begin
            if DosUti28ReadTimeDosUti284 < Num3 then
            begin
              Num3 := DosUti28ReadTimeDosUti284;
              Temp12.v := 0;
            end;
            if DosUti28ReadTimeDosUti284 - Num3 + Temp12.v >= Dispatch29 then
            begin
              if Value14 <> 0 then
              begin
                FileClosUpdateFileClos2(DosUti19GetDosUti19(14));
              end;
              FileClosUpdateFileClos2(#13#10#10'Sorry your time up for today, call back tomorrow'#13#10);
              Inc(Temp12.v, DosUti28ReadTimeDosUti284 - Num3);
              UpdateDosUti28(200);
              DialogsUpdateCarrier2(0);
              LastKey := 291;                                         { Check the keyboard input. }
            end;
          end;
          if KeyReady <> 0 then
          begin
            LastKey := GetDosUti27;
            if LastKey = 292 then
            begin
              TermKeysUpdateDirectory(SetuArea85, SwapMode);
            end
            else if LastKey = 274 then
            begin
              if Total>=0 then
              begin
                TwoObjeGetTwoObje(Value16, Total + 1);
                Value4 := Value17;
                UpdateHangup;
              end;
            end
            else if LastKey = 277 then
            begin
              ColoSeleUpdateColoSele16(ScreenCols - 10, ScreenRows - 2, ModeArea44, '         ');
              CostArea99 := CostArea21;
              UpdateFileClos;
              TermScrUpdateAbort(1);
              LastKey := 0;                                           { Check the keyboard input. }
              while (LastKey <> 277) and ((DosUti24GetDosUti249(WritArea15) <> 0) or (Value10 <> 0)) do
              begin
                while KeyReady <> 0 do
                begin
                  LastKey := GetDosUti27;
                  if LastKey <> 277 then
                  begin
                    WritReseWriteWrite(DosUArea15);
                  end;
                end;
                while GetWritRese(FileArea50) <> 0 do
                begin
                  WritArea79(FileArea50);
                end;
              end;
              DosUti24UpdateDosUti249(WritArea15Ptr, '**EMSI_TCH3C60'#13);
              TermScrUpdateAbort(0);
              CostArea99 := CostArea21;
              UpdateFileClos;
              UpdateDosUti28(50);
              WritReseClearWritRese;
              FileClosUpdateFileClos;
              LastKey := 13;                                          { Check the keyboard input. }
            end;
          end
          else if ClosArea157(WritArea15) <> 0 then
          begin
            ClosArea156(WritArea15, FileArea50);
            LastKey := FileArea50;
          end
          else
          begin
            TimeSlicUpdateTimeSlic;
          end;
        end;
      end;
      if InnerArg2 <> 0 then
      begin
        LastKey := DosUti26GetDosUti2619(LastKey);                    { Check the keyboard input. }
      end;
      GetTime := LastKey;
    end;
  end;

  {$F+}
  procedure FileClosUpdateFileClos3;
  begin
    if Value6 > 20 then
    begin
      if Value6 = 255 then
      begin
        Exit;
      end;
      Value6 := 0;
      if Value14 <> 0 then
      begin
        FileClosUpdateFileClos2(DosUti19GetDosUti19(7));
      end;
      FileClosUpdateFileClos2(#13'More (Y/n/=)');
      LastKey := GetTime(1);                                          { Check the keyboard input. }
      FileClosUpdateFileClos2(#13'            '#13);
      case LastKey of
        78:
          begin
            ClosArea72 := 1;
          end;
        61:
          begin
            Value6 := 255;
          end;
      end;
      FileClosUpdateFileClos2(#13);
    end
    else
    begin
      Inc(Value6);
    end;
    if LastKey <> 291 then                                            { Check the keyboard input. }
    begin
      LastKey := 0;
    end;
  end;

  {$F+}
  procedure FileClosUpdateFileClos4(InnerArg: String; InnerArg2: Byte);
  var
    Temp33: TFile;
    Value29: Byte;
    Temp34: TByteArray3;
    Num6: Word;
    Temp35: TByteArray512;
    Value30: Byte;
    Value31: Byte;
    TextBuf: String;
    Num7: Word absolute Temp34;
    Value32: Byte absolute TextBuf;
    Value33: Byte absolute Temp35;
    Temp36: TItems absolute Value30;
    {$F+}
    function ReadMenu: Byte;
    var
      Temp37: TByteArray1;
    begin
      if Num6 > Num7 then
      begin
        BlockRead(Temp33, Value33, 512, Num7);                        { Read the next block. }
        Num6 := 1;
      end;
      Value30 := Temp36[Num6];
      ReadMenu := Ord(Num6 <= Num7);
      Inc(Num6);
    end;

  begin
    Num6 := 513;
    Num7 := 0;
    Value31 := 0;
    ClosArea72 := 0;
    Value6 := 0;
    TextBuf := FileClosGetFileClos(InnerArg);
    if Value32 <> 0 then
    begin
      Assign(Temp33, TextBuf);                                        { Associate the file with its DOS name. }
      Reset(Temp33, 1);
      if IOResult = 0 then
      begin
        Value32 := 0;
        while (ClosArea72 = 0) and (LastKey <> 291) do
        begin
          if FileClosGetFileClos2 <> 0 then
          begin
            LastKey := GetTime(0);
          end;
          if ReadMenu <> 0 then
          begin
            if Value31 <> 0 then
            begin
              if Value30 = 80 then
              begin
                TextBuf := TextBuf+Temp10;
              end
              else if Value30 = 88 then
              begin
                if ReadMenu <> 0 then
                begin
                  if Value30 in [49..54] then
                  begin
                    TextBuf := TextBuf+StriMessClearStriMess(CostArea37View2[Value30 - 48], 15);
                  end
                  else
                  begin
                    TextBuf := TextBuf+'$X'+Chr(Value30);
                  end;
                end
                else
                begin
                  TextBuf := TextBuf+'$X';
                end;
              end
              else
              begin
                TextBuf := TextBuf+'$'+Chr(Value30);
              end;
              Value31 := 0;
            end
            else if Value30 = 36 then
            begin
              Value31 := 1;
            end
            else
            begin
              TextBuf := TextBuf+Chr(Value30);
            end;
            if Value32 > 128 then
            begin
              if InnerArg2 <> 0 then
              begin
                while Pos(#13#10, TextBuf) <> 0 do                    { Locate the text in the string. }
                begin
                  Value29 := Pos(#13#10, TextBuf);
                  FileClosUpdateFileClos2(Copy(TextBuf, 1, Value29 + 1));
                  Delete(TextBuf, 1, Value29 + 1);
                  FileClosUpdateFileClos3;
                  if ClosArea72 <> 0 then
                  begin
                    Value32 := 0;
                  end;
                end;
                FileClosUpdateFileClos2(TextBuf);
              end
              else
              begin
                FileClosUpdateFileClos2(TextBuf);
              end;
              Value32 := 0;
            end;
          end
          else
          begin
            ClosArea72 := 1;
          end;
        end;
        if Value32 <> 0 then
        begin
          FileClosUpdateFileClos2(TextBuf);
        end;
        Close(Temp33);                                                { Release the file handle. }
        KeysArea22 := IOResult;
      end;
    end
    else if InnerArg2 = 0 then
    begin
      FileClosUpdateFileClos2(InnerArg+' menu not found'+#13#10);
    end;
  end;

  {$F+}
  procedure FileClosUpdateFileClos5;
  begin
    Value6 := 0;
    if Value14 <> 0 then
    begin
      FileClosUpdateFileClos2(DosUti19GetDosUti19(7));
    end;
    FileClosUpdateFileClos2(#13#10'Press ENTER to continue.');
    LastKey := GetTime(0);                                            { Check the keyboard input. }
    FileClosUpdateFileClos2(#13#10);
  end;

  {$F+}
  function FileClosGetFileClos3(var InnerArg3: OpenString; InnerArg: Byte; InnerArg2: Byte): Word;
  var
    Value34: Byte;
    Total2: TByteArray1;
    Value35: Byte absolute InnerArg3;
    Temp38: TItems absolute InnerArg3;
  begin
    if LastKey <> 291 then                                            { Check the keyboard input. }
    begin
      Value34 := 0;
      FileClosUpdateFileClos2(InnerArg3);
      if InnerArg < Value35 then
      begin
        InnerArg := Value35;
      end;
      repeat
        LastKey := GetTime(0);
        if LastKey <> 291 then                                        { Check the keyboard input. }
        begin
          Value34 := DosUArea15;
          if Value7 <> 0 then
          begin
            Value34 := StriHelpGetStriHelp10(Value34);
          end;
          if (Value34 = 8) and (Value35 > 0) then
          begin
            Delete(InnerArg3, Value35, 1);
            if DownArea16 <> 0 then
            begin
              FileClosUpdateFileClos2(#8);
            end
            else
            begin
              FileClosUpdateFileClos2(#8' '#8);
            end;
          end;
          if Value34 = 0 then
          begin
            Value34 := OpCrtGetOpCrt9;
            Value34 := 0;
          end;
          if (Value34 in [32..255]) and (Value35 < InnerArg) and ((InnerArg2 = 0) or (InnerArg2 = 2) or (InnerArg2 = 3)
  and (Value34 in [48..57]) or (InnerArg2 =
1) and ((Value34 = 46) and (Temp38[Value35] <> 46) or (Value34 <> 46)) and (Value34 in (AllCharsView-UtilityCharsView+[32,
  42, 63])))
then
          begin
            InnerArg3 := InnerArg3+Chr(Value34);
            if InnerArg2 = 2 then
            begin
              FileClosUpdateFileClos2('.');
            end
            else
            begin
              FileClosUpdateFileClos2(Chr(Value34));
            end;
          end;
        end;
      { Check the keyboard input. }
      until (Value35 >= InnerArg) or (Value34 = 13) or (LastKey = 291);
    end;
  end;

  {$F+}
  procedure FileClosUpdateFileClos6(InnerArg4: TStr80; var InnerArg5; InnerArg3: Byte; InnerArg: Byte; InnerArg2: Byte);
  begin
    if LastKey <> 291 then
    begin
      if Value14 <> 0 then
      begin
        FileClosUpdateFileClos2(DosUti19GetDosUti19(InnerArg));
      end;
      FileClosUpdateFileClos2(#13+InnerArg4);
      if Value14 <> 0 then
      begin
        FileClosUpdateFileClos2(DosUti19GetDosUti19(InnerArg + 8));
      end;
      FileClosGetFileClos3(TStr80(InnerArg5), InnerArg3, InnerArg2);
      FileClosUpdateFileClos2(#13#10);
    end;
  end;

  {$F+}
  procedure FindDirectory(InnerArg2: TStr79);
  var
    Temp39: TByteArray44;
    Temp40: TByteArray43 absolute Temp39;
    Temp41: TFields absolute Temp39;
    Temp42: TFields2 absolute Temp39;
  begin
    Inc(WritArea38);
    if WritArea38 > 4 then
    begin
      WritArea38 := 1;
    end;
    if Value14 <> 0 then
    begin
      FileClosUpdateFileClos2(DosUti19GetDosUti19(13));
    end;
    FileClosUpdateFileClos2(#13+Chr(BusySpinnerView[WritArea38]));
    { Start the directory search. }
    FindFirst(InnerArg2+'\'+DownArea23Text, 63, SearchRec(ModeArea76View));
    while (DosStatus = 0) and (ClosArea72 = 0) do
    begin
      if SizeArea3 and 16 = 16 then
      begin
        if Value14 <> 0 then
        begin
          FileClosUpdateFileClos2(DosUti19GetDosUti19(10));
        end;
        FileClosUpdateFileClos2(#13'     DIRECTORY  '+InnerArg2+'\'+ClosArea143Text+#13#10);
      end
      else
      begin
        if Value14 <> 0 then
        begin
          FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
        end;
        FileClosUpdateFileClos2(#13+StriMessGetStriMess11(FileArea101, 14)+'  ');
        if Value14 <> 0 then
        begin
          FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
        end;
        FileClosUpdateFileClos2(InnerArg2+'\'+ClosArea143Text+#13#10);
      end;
      FileClosUpdateFileClos3;
      FindNext(SearchRec(ModeArea76View));                            { Continue the directory search. }
    end;
    FindFirst(InnerArg2+'\*.*', 63, SearchRec(Temp40));
    while (DosStatus = 0) and (FileClosGetFileClos2 = 0) do
    begin
      if (Temp41.v<>'.') and (Temp41.v<>'..') and (Temp42.v and 16 = 16) then
      begin
        FindDirectory(InnerArg2+'\'+Temp41.v);
      end;
      FindNext(SearchRec(Temp40));
    end;
  end;

  {$F+}
  procedure FileClosUpdateFileClos7(InnerArg2: String);
  begin
    ColoSeleUpdateColoSele16(4, 6, CostArea21, StriMessClearStriMess(Copy(InnerArg2, 1, 27), 27));
  end;

  {$F+}
  function FileClosWriteWrite2(InnerArg2: Byte): Byte;
  var
    Temp31: Byte;
    Value34: Byte;
  begin
    DosUti28ReadTimeDosUti28(6);
    while (GetWritRese(FileArea50) <> 0) and (DosUti28GetDosUti28(6)<5) do
    begin
    end;
    ClearWindow;
    WritReseClearWritRese;
    FileClosWriteWrite2 := 0;
    Temp31 := 0;
    Value34 := 0;
    if InnerArg2 <> 0 then
    begin
      FileClosUpdateFileClos7('Initialising modem');
    end;
    while (Value34 < 5) and (Temp31 = 0) and (KeyReady = 0) do
    begin
      Inc(Value34);
      if (Value34 > 1) and (InnerArg2 <> 0) then
      begin
        FileClosUpdateFileClos7('Initialise try (#'+StriMessGetStriMess2(Value34 - 1)+')');
      end;
      WritReseClearWritRese;
      WritReseUpdateDial(CostArea28, 0);
      {$I+}Write(#13);
      DosUti28ReadTimeDosUti28(6);
      while (DosUti28GetDosUti28(6)<5) and (Temp31 = 0) and (KeyReady = 0) do
      begin
        while (GetWritRese(FileArea50) <> 0) and (DosUti28GetDosUti28(6)<4) do
        begin
          Write(Chr(FileArea50));                                     { Send the next part of the output. }
        end;
        if Pos(TermKeysGetTermKeys20(ModeArea62), StriHelpGetStriHelp12(DownArea7Text)) <> 0 then
        begin
          FileClosWriteWrite2 := 1;
          Temp31 := 1;
        end;
      end;
    end;
    ReceAnswWriteReceive(FileArea78, 1);
  end;

  {$F+}
  function FileClosWriteWrite3: Byte;
  var
    Temp43: TStr26;
    Value36: Byte absolute Temp43;
    Temp44: TStr25 absolute Temp43;
  begin
    FileClosWriteWrite3 := 0;
    Value36 := 0;
    if Value3 = 1 then
    begin
      Temp44 := Temp13.v;
    end
    else
    begin
      FileClosUpdateFileClos2(#13#10#10'Number to call: (Press RETURN to enter hostmode now): ');
      WritReseClearWritRese;
      FileClosGetFileClos3(Temp44, 25, 0);
      FileClosUpdateFileClos2(#13#10);
      if Value36 = 0 then
      begin
        FileClosWriteWrite3 := 1;
        Exit;
      end;
    end;
    if Value36 = 0 then
    begin
      LogCArea2Text := 'No number defined, hanging up';
      WritReseUpdateWritRese(LogCArea2Text);
      UpdateFileClos;
      FileClosUpdateFileClos2(LogCArea2Text+#13#10);
      UpdateDosUti28(200);
      DialogsUpdateCarrier2(0);
    end
    else
    begin
      WritReseUpdateWritRese('Callback in progress, calling '+Temp43);
      UpdateFileClos;
      FileClosUpdateFileClos2('Call back in progress, be ready to pick up the phone'#13#10);
      UpdateDosUti28(200);
      DialogsUpdateCarrier2(0);
      WritReseUpdateDial(ConnArea25, 0);
      UpdateDosUti28(100);
      if FileArea77 = 0 then
      begin
        WriteLn('No security wait, calling back at once');            { Finish the output line. }
      end
      else
      begin
        WriteLn('Security wait in progress! Esc to abort, SPACE to skip');
        DosUti28ReadTimeDosUti28(8);
        Write('Starting in ');
        LastKey := 0;
        while (FileArea77>DosUti28GetDosUti28(8)) and (LastKey <> 27) and (LastKey <> 32) do
        begin
          MoveCursor(14, OpCrtGetOpCrt10);                            { Position the cursor in the window. }
          Write(StriMessGetStriMess(FileArea77 - DosUti28GetDosUti28(8), 3));
          DosUti28UpdateDosUti28(100);
          if KeyReady <> 0 then
          begin
            LastKey := GetDosUti27;
          end;
        end;
        if LastKey = 27 then
        begin
          Exit;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
      WriteLn;
      DialogsUpdateCarrier3(0, ModeArea67, 1);
      UpdateDosUti28(100);
      if DosUti24GetDosUti249(WritArea15) <> 0 then
      begin
        TermKeysUpdateTermKeys8('The carrier is still high or could not initialize modem', 1);
        WritReseUpdateWritRese('Aborted');
      end
      else
      begin
        DosUti24UpdateDosUti2412(WritArea15);
        UpdateDosUti28(200);
        DosUti28ReadTimeDosUti28(8);
        WritReseUpdateDial(ModeArea52View[Value2]+Temp43+ModeArea55View[Value18], 0);
        Write('Aborting in ');                                        { Send the next part of the output. }
        while (ConnArea26>DosUti28GetDosUti28(8)) and (DosUti24GetDosUti249(WritArea15) = 0) and (LastKey <> 27) do
        begin
          MoveCursor(14, OpCrtGetOpCrt10);
          Write(StriMessGetStriMess(ConnArea26 - DosUti28GetDosUti28(8), 3));
          DosUti28UpdateDosUti28(100);
          if KeyReady <> 0 then
          begin
            LastKey := GetDosUti27;
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
        if DosUti24GetDosUti249(WritArea15) <> 0 then
        begin
          WritReseUpdateWritRese('Got carrier');
          UpdateDosUti28(200);
          WritReseClearWritRese;
          DosUti24UpdateDosUti2412(WritArea15);
          UpdateFileClos;
          FileClosUpdateFileClos2('Terminate callback procedure in progress'#13#10#10);
          FileClosUpdateFileClos2('Password: ');
          LogCArea2 := 0;
          WritReseClearWritRese;
          FileClosGetFileClos3(LogCArea2Text, 30, 2);
          if StriHelpGetStriHelp12(LogCArea2Text)=StriHelpGetStriHelp12(Temp14.v) then
          begin
            FileClosWriteWrite3 := 1;
          end
          else
          begin
            WritReseUpdateWritRese('Wrong password, disconnecting');
            FileClosUpdateFileClos2(#13#10#10'Sorry wrong password, try again, aborting callback'#13#10);
            UpdateDosUti28(200);
            DialogsUpdateCarrier2(0);
            Exit;
          end;
          WritReseUpdateWritRese('Password matched');
        end
        else
        begin
          WritReseUpdateWritRese('No connection, aborting');
        end;
      end;
    end;
  end;

  {$F+}
  function FileClosGetProtocol(var InnerArg2): Byte;
  var
    Temp31: Byte;
    TextBuf2: String;
  begin
    FileClosGetProtocol := 0;
    Byte(InnerArg2) := 255;
    UpdateFileClos;
    if Value14 <> 0 then
    begin
      FileClosUpdateFileClos2(DosUti19GetDosUti19(14));
    end;
    FileClosUpdateFileClos2(#13#10#10+ClearStriMess(32, 19)+'Choose protocol'#13#10);
    if Value14 <> 0 then
    begin
      TextBuf2 := #27'[36m'#196#27'[0;36m'#196#27'[1;34m'#196#27'[0;34m'+ClearStriMess(196, 47)+
#27'[1m'#196#27'[0;36m'#196#27'[1m'#196#27'[0;37m'#13#10;
    end
    else
    begin
      TextBuf2 := ClearStriMess(196, 53)+#13#10;
    end;
    FileClosUpdateFileClos2(TextBuf2);
    for WritArea38Index := 1 to 9 do
    begin
      if (ProtArea34View[WritArea38].v <> 0) or (WritArea38 = 1) then
      begin
        if Value14 <> 0 then
        begin
          FileClosUpdateFileClos2(DosUti19GetDosUti19(7));
        end;
        FileClosUpdateFileClos2('(');
        if Value14 <> 0 then
        begin
          FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
        end;
        FileClosUpdateFileClos2(Chr(ProtArea35View[WritArea38].v));
        if Value14 <> 0 then
        begin
          FileClosUpdateFileClos2(DosUti19GetDosUti19(7));
        end;
        FileClosUpdateFileClos2(') '+GetDialogsProtocol(WritArea38Value)+#13#10);
      end;
    end;
    FileClosUpdateFileClos2(TextBuf2);
    LastKey := DosUti26GetDosUti2619(GetTime(1));                     { Check the keyboard input. }
    if LastKey = 13 then
    begin
      Exit;
    end;
    Temp31 := DosUArea15;
    for WritArea38Index := 1 to 9 do
    begin
      if ((ProtArea34View[WritArea38].v <> 0) or (WritArea38 = 1)) and (Temp31 = ProtArea35View[WritArea38].v)
then
      begin
        Byte(InnerArg2) := WritArea38Value;
        WritArea38 := 9;
      end;
    end;
    if Byte(InnerArg2) <> 255 then
    begin
      FileClosGetProtocol := 1;
    end;
  end;

  {$F+}
  function FileClosOpenFile: Byte;
  var
    Temp31: TByteArray1;
  begin
    FileClosOpenFile := 0;
    SetTextBuf(LogCArea20, SetuArea110Value, 4096);
    {$I-}Reset(LogCArea20);
    if IOResult = 0 then                                              { Check the file operation. }
    begin
      FileClosOpenFile := 1;
      WritReseUpdateWritRese('Typed file : '+Temp10+LogCArea2Text);
      Value6 := 0;
      ClosArea72 := 0;
      {$I+}while (Byte(Eof(LogCArea20)) = 0) and (ClosArea72 = 0) and (GetWritRese(FileArea50) = 0) and (KeyReady = 0) do
      begin
        ReadLn(LogCArea20, LogCArea2Text);
        FileClosUpdateFileClos2(LogCArea2Text+#13#10);
        FileClosUpdateFileClos3;
      end;
      {$I-}Close(LogCArea20);
      KeysArea22 := IOResult;                                         { Check the file operation. }
    end
    else
    begin
      FileClosUpdateFileClos2(#13#10'Could not find file'#13#10);
      UpdateDosUti28(150);
    end;
  end;

  {$F+}
  procedure FindStart(InnerArg3: String; InnerArg2: String);
  var
    Value28: Byte absolute InnerArg2;
  begin
    if Value28 <> 0 then
    begin
      FileArea11 := 5000;
      ClearAsynPro6(ClosArea51Ptr, DownAreaValue, FileArea11);
      WritArea38 := 1;
      WritArea41Ptr := nil;
      while Length(StriMessGetStriMess29(InnerArg2, WritArea38Value)) <> 0 do
      begin
        { Start the directory search. }
        FindFirst(InnerArg3+StriMessGetStriMess29(InnerArg2, WritArea38Value), 32, SearchRec(ModeArea76View));
        while DosStatus = 0 do
        begin
          AsynPro6UpdateAsynPro67(ClosArea51Ptr, DownAreaPtr, InnerArg3+ClosArea143Text);
          Inc(WritArea41, FileArea101);
          FileClosUpdateFileClos2(StriMessGetStriMess11(FileArea101, 14)+' '+ClosArea143Text+#13#10);
          FindNext(SearchRec(ModeArea76View));
        end;
        Inc(WritArea38);
      end;
      if (DownArea<>0) and (WritArea41>0) then
      begin
        FileClosUpdateFileClos2(#10'Total size : '+StriMessGetStriMess11(WritArea41, 14)+#13#10);
        FileClosUpdateFileClos2(#10'RETURN to start, (G)oodbye after transfer, (A)bort'#13#10#10);
        LastKey := 0;                                                 { Check the keyboard input. }
        while (LastKey <> 13) and (LastKey <> 65) and (LastKey <> 71) and (LastKey <> 291) do
        begin
          LastKey := GetTime(1);
        end;
        Value11 := 0;
        if LastKey = 71 then
        begin
          LastKey := 13;
          Value11 := 1;
        end;
        if LastKey = 13 then                                          { Check the keyboard input. }
        begin
          FileClosUpdateFileClos2('Protocol: '+GetDialogsProtocol(Value15)+#13#10);
          case Value15 of
            1:
              begin
                ClosArea71 := 6;
              end;
            2:
              begin
                ClosArea71 := 10;
                DosUti24UpdateDosUti249(WritArea15Ptr, 'ZAP');
              end;
            3:
              begin
                ClosArea71 := 8;
              end;
            4:
              begin
                ClosArea71 := 0;
              end;
            5:
              begin
                ClosArea71 := 2;
              end;
            6:
              begin
                ClosArea71 := 3;
              end;
            7:
              begin
                ClosArea71 := 4;
              end;
            8:
              begin
                ClosArea71 := 5;
              end;
            9:
              begin
                ClosArea71 := 7;
              end;
          end;
          FileClosUpdateFileClos2('Start receiving file(s), hold down CTRL-X to abort'#13#10);
          FileTranUpdateFileTran8(WritArea15, 0, ClosArea71, 0, '');
          UpdateHangup;
          WritReseClearWritRese;
          if Value11 <> 0 then
          begin
            if Value10 <> 0 then
            begin
              DialogsUpdateCarrier2(0);
            end;
            LastKey := 291;                                           { Check the keyboard input. }
          end;
        end;
      end;
      AsynPro6UpdateAsynPro66(ClosArea51Count, DownAreaValue, FileArea11);
    end;
  end;

  {$F+}
  procedure FileClosSetFile(InnerArg2: String);
  var
    Temp45: Text;
    Temp46: Text;
    TextBuf3: String;
    Temp47: Boolean;
    Temp48: TStr80;
    Temp49: TFile;
    Temp50: TStr79 absolute Temp48;
    Value37: Byte absolute Temp48;
    Temp51: TFields3 absolute TextBuf3;
    Value38: Byte absolute Temp47;
    Temp52: TFile absolute Temp45;
    Temp53: TFile absolute Temp46;
  begin
    Assign(Temp45, CostArea27Text+'T-HOLD.BBS');                      { Associate the file with its DOS name. }
    Assign(Temp46, CostArea27Text+'T-HOLD.TMP');
    Reset(Temp45);
    if IOResult = 0 then
    begin
      Rewrite(Temp46);
      if IOResult = 0 then
      begin
        InnerArg2 := StriHelpGetStriHelp12(InnerArg2);
        {$I+}while (Byte(Eof(Temp45)) = 0) and (LastKey <> 291) do
        begin
          ReadLn(Temp45, TextBuf3);                                   { Read through the end of the line. }
          if (LastKey <> 291) and (StriHelpGetStriHelp12(StriMessGetStriMess16(StriMessGetStriMess17(
  StriMessGetStriMess30(TextBuf3, 1))))=InnerArg2) then
          begin
            Temp50 := StriMessGetStriMess12(StriMessGetStriMess29(TextBuf3, 1), [94]);
            if (Value37 <> 0) and (FindClosRe10(Temp48) <> 0) and (ClosRe10SetReset(Temp48)>0) then
            begin
              Temp47 := Temp51.v = 94;
              if Value14 <> 0 then
              begin
                FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
              end;
              FileClosUpdateFileClos2(#13#10#10'Waiting file: ');
              if Value14 <> 0 then
              begin
                FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
              end;
              FileClosUpdateFileClos2(ClosRe10GetClosRe10(Temp48)+#13#10);
              if Value14 <> 0 then
              begin
                FileClosUpdateFileClos2(DosUti19GetDosUti19(15));
              end;
              FileClosUpdateFileClos2(#13#10'Do you want to download the waiting file (Y/n) ');
              repeat
                LastKey := GetTime(1);                                { Check the keyboard input. }
              until (LastKey = 291) or (LastKey = 78) or (LastKey = 89) or (LastKey = 13);
              FileClosUpdateFileClos2(#13#10);
              if (Value10 <> 0) and (LastKey = 89) and (SetuArea7 <> 187) then
              begin
                if Value14 <> 0 then
                begin
                  FileClosUpdateFileClos2(DosUti19GetDosUti19(14));
                end;
                FileClosUpdateFileClos2(#13#10'This function is only available in Terminate PROFESSIONAL');
                FileClosUpdateFileClos2(#13#10'Please ask your sysop to upgrade'#13#10#10);
                FileClosUpdateFileClos5;
                LastKey := 0;                                         { Check the keyboard input. }
              end;
              if (LastKey = 89) or (LastKey = 13) then
              begin
                repeat
                  repeat
                  until (FileClosGetProtocol(Value15) <> 0) or (LastKey = 291);
                  FindStart(StriHelpGetStriHelp8(ClosRe10GetClosRe102(Temp48)), ClosRe10GetClosRe10(Temp48));
                  if Value14 <> 0 then
                  begin
                    FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
                  end;
                  FileClosUpdateFileClos2(#13#10#10'Was the file transfered correctly (Y/N) ');
                  repeat
                    LastKey := GetTime(1);                            { Check the keyboard input. }
                  until (LastKey = 291) or (LastKey = 78) or (LastKey = 89);
                  FileClosUpdateFileClos2(#13#10);
                  if LastKey = 78 then
                  begin
                    if Value14 <> 0 then
                    begin
                      FileClosUpdateFileClos2(DosUti19GetDosUti19(7));
                    end;
                    FileClosUpdateFileClos2(#13#10'Do you want to try again (Y/N) or (R)emove file from queue ');
                    repeat
                      LastKey := GetTime(1);                          { Check the keyboard input. }
                    until (LastKey = 291) or (LastKey = 78) or (LastKey = 89) or (LastKey = 82);
                    FileClosUpdateFileClos2(#13#10);
                    if (LastKey = 78) or (LastKey = 291) then
                    begin
                      WriteLn(Temp46, TextBuf3);
                    end;
                  end
                  else if LastKey = 89 then
                  begin
                    if Value38 <> 0 then
                    begin
                      Assign(Temp49, Temp48);                         { Associate the file with its DOS name. }
                      {$I-}Erase(Temp49);
                      KeysArea22 := IOResult;
                    end;
                    LastKey := 78;
                  end;
                until (LastKey = 291) or (LastKey = 78) or (LastKey = 82);
              end
              else
              begin
                {$I+}WriteLn(Temp46, TextBuf3);
              end;
            end;
          end
          else
          begin
            WriteLn(Temp46, TextBuf3);                                { Finish the output line. }
          end;
        end;
        {$I-}Close(Temp45);
        KeysArea22 := IOResult;
        Close(Temp46);
        KeysArea22 := IOResult;
        Erase(Temp52);
        KeysArea22 := IOResult;
        Rename(Temp53, CostArea27Text+'T-HOLD.BBS');
        KeysArea22 := IOResult;                                       { Check the file operation. }
        FindFirst(CostArea27Text+'T-HOLD.BBS', 32, SearchRec(ModeArea76View));
        if (DosStatus = 0) and (FileArea101=0) then
        begin
          Erase(Temp53);
        end;
        KeysArea22 := IOResult;
        KeysArea22 := IOResult;
      end;
    end;
  end;

  {$F+}
  procedure FileClosSetDownload;
  var
    Temp31: Word;
    Addr: TStr5;
    Value39: Byte absolute Addr;
  begin
    repeat
      FileClosUpdateFileClos4('BULLETIN', 0);
      Value39 := 0;
      if Value14 <> 0 then
      begin
        FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
      end;
      FileClosUpdateFileClos2(#13#10'Enter bulletin number (Return to exit) : ');
      if Value14 <> 0 then
      begin
        FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
      end;
      FileClosGetFileClos3(Addr, 3, 3);
      FileClosUpdateFileClos2(#13#10);
      if Value39 <> 0 then
      begin
        { Associate the file with its DOS name. }
        Assign(LogCArea20, CostArea27Text+'BULLE'+StriMessGetStriMess3(StriMessGetStriMess5(Addr), 3)+'.TXT');
        if FileClosOpenFile <> 0 then
        begin
          FileClosUpdateFileClos2(#13#10'Download file (y/N) A=All bulletins :');
          Temp31 := GetTime(1);
          if ((Temp31 = 89) or (Temp31 = 65)) and (FileClosGetProtocol(Value15) <> 0) then
          begin
            UpdateFileClos;
            if Temp31 = 89 then
            begin
              FindStart(CostArea27Text, 'BULLE'+StriMessGetStriMess3(StriMessGetStriMess5(Addr), 3)+'.TXT');
            end
            else if Temp31 = 65 then
            begin
              FindStart(CostArea27Text, 'BULLETIN.ASC BULLE???.TXT');
            end;
          end;
        end;
        Addr := ' ';
        Temp31 := 0;
      end;
    until (Value39 = 0) or (Temp31 = 291);
  end;

  {$F+}
  procedure FileClosUpdateSize;
  var
    Temp31: TByteArray2;
    Value34: Byte;
    Total2: Byte;
    Temp43: TByteArray24;
    Temp54: TItems5 absolute Temp43;
  begin
    for WritArea41 := 3 to 26 do
    begin
      WritArea42 := Longint(1) shl WritArea41;
      if PbSeArea55 and WritArea42<>0 then
      begin
        if ClosRe10GetClosRe103(WritArea41Value)<>-1 then
        begin
          Temp54[WritArea41Word] := 1;
        end
        else
        begin
          Temp54[WritArea41Word] := 0;
        end;
      end;
    end;
    UpdateFileClos;
    FileClosUpdateFileClos2('Drive  Size          Free  Current dir'#13#10#10);
    ClosArea72 := 0;
    ImpoArea := 0;
    LogCAreaValue := 0;
    for WritArea38Index := 3 to 26 do
    begin
      if DosUti22GetDosUti224(WritArea38Value) <> 0 then
      begin
        StarArea6Value := WritArea38 - 1;
        UpdateDosUti22(DosUti22ClearDosUti223, Total2);
        WritArea41 := (Value34 + Longint(Total2) * 60) * 75 * DosUti22ClearDosUti222(0);
        GetDir(WritArea38Value, LogCArea2Text);                       { Save the current directory. }
        FileClosUpdateFileClos2(StriMessClearStriMess('  '+Chr(WritArea38 + 64)+'  CD-ROM  App. '+StriMessGetStriMess(
  WritArea41 div 1000000, 4)+' MB', 27)+
LogCArea2Text+#13#10);
      end
      else if (Temp54[WritArea38] <> 0) and (ClosRe10GetClosRe103(WritArea38Value)<>-1) then
      begin
        LogCArea2Text := '  '+Chr(WritArea38 + 64)+' ';
        if ClosRe10GetClosRe103(WritArea38Value)=1 then
        begin
          LogCArea2Text := LogCArea2Text+'>1 Giga';
          ImpoArea := 1;
        end
        else
        begin
          LogCArea2Text := LogCArea2Text+'  '+StriMessGetStriMess(ClosRe10GetClosRe103(WritArea38Value) div 1000000, 4)+
  'M';
        end;
        if ClosRe10GetClosRe104(WritArea38Value)=1 then
        begin
          LogCArea2Text := LogCArea2Text+'       >1 Giga';
          LogCAreaValue := 1;
        end
        else
        begin
          LogCArea2Text := LogCArea2Text+StriMessGetStriMess11(ClosRe10GetClosRe104(WritArea38Value), 14);
        end;
        GetDir(WritArea38Value, DownArea51);                          { Save the current directory. }
        DownArea23Text := StriHelpGetStriHelp8(DownArea51)+'.';
        if GetClosRe10(DownArea23Text) <> 0 then
        begin
          DownArea51 := DownArea23Text;
        end;
        LogCArea2Text := LogCArea2Text+'  '+DownArea51;
        FileClosUpdateFileClos2(LogCArea2Text+#13#10);
      end;
    end;
    WritArea41Ptr := nil;
    WritArea42Ptr := nil;
    for WritArea38Index := 3 to 26 do
    begin
      if Temp54[WritArea38] <> 0 then
      begin
        WritArea43 := ClosRe10GetClosRe103(WritArea38Value);
        WritArea44 := ClosRe10GetClosRe104(WritArea38Value);
        Inc(WritArea41, WritArea43);
        Inc(WritArea42, WritArea44);
        Temp54[WritArea38] := 0;
        for SetuArea9Index := 3 to 26 do
        begin
          if (Temp54[SetuArea9] <> 0) and (ClosRe10GetClosRe104(SetuArea9Value)=WritArea44) then
          begin
            Temp54[SetuArea9] := 0;
          end;
        end;
      end;
    end;
    LogCArea2Text := 'Total:  ';
    if ImpoArea <> 0 then
    begin
      LogCArea2Text := LogCArea2Text+'>1 Giga   ';
    end
    else
    begin
      LogCArea2Text := LogCArea2Text+StriMessGetStriMess(WritArea41 div 1000000, 5)+'M';
    end;
    LogCArea2Text := LogCArea2Text+'   Free:  ';
    if LogCAreaValue <> 0 then
    begin
      LogCArea2Text := LogCArea2Text+'>1 Giga';
    end
    else
    begin
      LogCArea2Text := LogCArea2Text+StriMessGetStriMess11(WritArea42, 14);
    end;
    FileClosUpdateFileClos2(#10+LogCArea2Text+#13#10);
    if (ImpoArea <> 0) or (LogCAreaValue <> 0) then
    begin
      FileClosUpdateFileClos2('(OS fails to report larger than 1 Giga)'#13#10);
    end;
    FileClosUpdateFileClos5;
  end;

  {$F+}
  function FileClosGetFileClos4(InnerArg2: Byte): Byte;
  var
    Temp31: TByteArray1;
  begin
    FileClosGetFileClos4 := Ord((InnerArg2 = 78) or (InnerArg2 = 80) and (Value4 in [67, 80, 83]) or (InnerArg2 = 67) and
  (Value4 in [67, 83]) or (InnerArg2 = 83)
and (Value4 in [83]));
  end;

  {$F+}
  procedure FileClosSetReset;
  var
    Temp55: Text;
    Temp56: TByteArray44;
    Temp57: TStr201;
    Total3: Longint;
    TextBuf4: String;
    Temp58: TStr200 absolute Temp57;
    Temp59: TByteArray43 absolute Temp56;
  begin
    LastKey := 0;                                                     { Check the keyboard input. }
    Value6 := 0;
    if Value14 <> 0 then
    begin
      Temp58 := #27'[36m'#196#27'[0;36m'#196#27'[1;34m'#196#27'[0;34m'+ClearStriMess(196, 70)+
#27'[1m'#196#27'[0;36m'#196#27'[1m'#196#27'[0;37m'#13#10;
    end
    else
    begin
      Temp58 := ClearStriMess(196, 76)+#13#10;
    end;
    if TermKeysFindTermKeys2('T-FILES.BBS') <> 0 then
    begin
      Assign(Temp55, CostArea27Text+'T-FILES.BBS');                   { Associate the file with its DOS name. }
    end
    else
    begin
      Assign(Temp55, 'T-FILES.BBS');
    end;
    Reset(Temp55);
    if IOResult = 0 then
    begin
      if Value14 <> 0 then
      begin
        FileClosUpdateFileClos2(#27'[2J');
      end
      else
      begin
        FileClosUpdateFileClos2(#12);
      end;
      if Value14 <> 0 then
      begin
        FileClosUpdateFileClos2(DosUti19GetDosUti19(14));
      end;
      FileClosUpdateFileClos2(' Area   Description'#13#10);
      FileClosUpdateFileClos2(Temp57);
      ClosArea72 := 0;
      {$I+}while (Byte(Eof(Temp55)) = 0) and (ClosArea72 = 0) do
      begin
        ReadLn(Temp55, LogCArea2Text);                                { Read through the end of the line. }
        DownArea23Text := StriHelpGetStriHelp12(StriMessGetStriMess29(LogCArea2Text, 1));
        FindFirst(StriHelpGetStriHelp8(StriMessGetStriMess29(LogCArea2Text, 3))+'*.*', 32, SearchRec(Temp59));
        if (DosStatus <> 3) and (LogCArea2 <> 0) and (CostArea8 <> 37) and (FileClosGetFileClos4(ClosArea74Value) <> 0)
  then
        begin
          if Value14 <> 0 then
          begin
            FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
          end;
          FileClosUpdateFileClos2(StriMessGetStriMess(StriMessGetStriMess5(StriMessGetStriMess29(LogCArea2Text, 2)), 5)+
  '   ');
          if Value14 <> 0 then
          begin
            FileClosUpdateFileClos2(DosUti19GetDosUti19(7));
          end;
          LogCArea2Text := StriMessGetStriMess16(StriMessGetStriMess30(StriMessGetStriMess30(StriMessGetStriMess30(
  LogCArea2Text, 1), 1), 1));
          FileClosUpdateFileClos2(LogCArea2Text+#13#10);
          FileClosUpdateFileClos3;
        end;
      end;
      {$I-}Close(Temp55);
      KeysArea22 := IOResult;                                         { Check the file operation. }
      FileClosUpdateFileClos2(Temp57);
      if Value14 <> 0 then
      begin
        FileClosUpdateFileClos2(DosUti19GetDosUti19(7));
      end;
      FileClosUpdateFileClos2(#13#10'Select area : ');
      LogCArea2 := 0;
      Value7 := 1;
      FileClosGetFileClos3(LogCArea2Text, 6, 3);
      Value7 := 0;
      FileClosUpdateFileClos2(#13#10);
      if LogCArea2 <> 0 then
      begin
        Total3 := StriMessGetStriMess5(LogCArea2Text);
        Reset(Temp55);                                                { Open an existing file. }
        if IOResult = 0 then
        begin
          ClosArea72 := 0;
          {$I+}while (Byte(Eof(Temp55)) = 0) and (ClosArea72 = 0) do
          begin
            ReadLn(Temp55, LogCArea2Text);
            DownArea23Text := StriHelpGetStriHelp12(StriMessGetStriMess29(LogCArea2Text, 1));
            TextBuf4 := StriHelpGetStriHelp8(StriMessGetStriMess29(LogCArea2Text, 3));
            FindFirst(TextBuf4+'*.*', 32, SearchRec(Temp59));
            { Check the DOS return code. }
            if (DosStatus <> 3) and (LogCArea2 <> 0) and (CostArea8 <> 37) and (FileClosGetFileClos4(ClosArea74Value) <>
  0) and (StriMessGetStriMess5(
StriMessGetStriMess29(LogCArea2Text, 2))=Total3) then
            begin
              ClosArea72 := 1;
            end;
          end;
          {$I-}Close(Temp55);
          KeysArea22 := IOResult;
          if ClosArea72 <> 0 then
          begin
            Temp10 := TextBuf4;
          end
          else
          begin
            if Value14 <> 0 then
            begin
              FileClosUpdateFileClos2(DosUti19GetDosUti19(14));
            end;
            FileClosUpdateFileClos2(#13#10'Area not available'#13#10);
            FileClosUpdateFileClos5;
          end;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  end;

  {$F+}
  procedure FileClosUpdateFileClos8;
  var
    Temp60: TStr25;
    Value40: Byte absolute Temp60;
  begin
    repeat
      Value40 := 0;
      repeat
        LogCArea2 := 0;
        FileClosUpdateFileClos6('Password        : ', LogCArea2, 24, 3, 2);
        if LogCArea2 < 4 then
        begin
          FileClosUpdateFileClos2('Passwords must be 4 characters or longer, please try again'#13#10);
        end
        else if DialogsAllocBufferPassword(LogCArea2, 255, 0) = 0 then
        begin
          FileClosUpdateFileClos2('Bad password detected, please try again'#13#10);
          LogCArea2 := 0;
        end;
      until (LogCArea2 >= 4) or (LastKey = 291);                      { Check the keyboard input. }
      FileClosUpdateFileClos6('Retype password : ', Value40, 24, 3, 2);
      if (LastKey <> 291) and (LogCArea2Text<>Temp60) then
      begin
        FileClosUpdateFileClos2('Passwords did not match, please try again'#13#10);
      end;
    until (Temp60=LogCArea2Text) or (LastKey = 291);
    if LastKey <> 291 then
    begin
      Temp15.v := LogCArea2Text;
    end;
  end;

  {$F+}
  procedure UpdateAddress;
  begin
    repeat
      FileClosUpdateFileClos2(#13#10);
      FileClosUpdateFileClos6('Organisation ...: ', Temp16.v, 50, 7, 0);
      FileClosUpdateFileClos6('Address 1/3 ....: ', Value19, 50, 7, 0);
      FileClosUpdateFileClos6('Address 2/3 ....: ', Temp17.v, 50, 7, 0);
      FileClosUpdateFileClos6('Address 3/3 ....: ', Value20, 50, 7, 0);
      FileClosUpdateFileClos6('Data phone .....: ', Value21, 25, 7, 0);
      FileClosUpdateFileClos6('Voice phone ....: ', Value22, 25, 7, 0);
      if Value14 <> 0 then
      begin
        FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
      end;
      FileClosUpdateFileClos2(#10#13'Are your answers correct (Y/N): ');
      if Value14 <> 0 then
      begin
        FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
      end;
      repeat
        LastKey := GetTime(1);                                        { Check the keyboard input. }
      until (LastKey = 291) or (LastKey = 78) or (LastKey = 89);
      if LastKey <> 291 then
      begin
        FileClosUpdateFileClos2(Chr(DosUArea15)+#13#10);
      end;
    until (LastKey = 89) or (LastKey = 291);
  end;

  {$F+}
  procedure FileClosUpdateFileClos9;
  var
    Total2: Longint;
    Addr: Longint;
    Temp61: Byte;
    Temp62: TStr52;
    Addr2: Pointer;
    Temp63: TStr25;
    Total4: Longint absolute Addr2;
    Value41: Byte absolute Temp62;
    Temp64: TStr50 absolute Temp62;
    Value42: Byte absolute Temp63;
    Temp65: TStr24 absolute Temp63;
    Temp66: PTwoObjeObject absolute Addr2;
    {$F+}
    procedure FileClosSetFile2;
    begin
      ColoSeleUpdateColoSele28;
      Temp12.v := DosUti28ReadTimeDosUti284 - Num3 + Temp12.v;
      if Total>=0 then
      begin
        TwoObjeSeekWrite(Value16, Total, PByte(Addr2)^);
      end;
      Dispose(Temp66, DoneTwoObje);                                   { Release the heap storage. }
      if (CostArea42Value <> 0) and (RunExternalProgram('', CostArea42, 0, 0, 1) = 0) then
      begin
        TermKeysUpdateTermKeys8('Error running after user program', 1);
      end;
    end;

  begin
    Addr2 := nil;
    Total4 := Longint(New(PTwoObjeObject, InitTwoObje(CostArea27Text+'T-USERS.BBS')));
    if Total4<>0 then
    begin
      FillChar(Value16, 512, 0);                                      { Initialise the work area. }
      Value2 := 1;
      Value18 := 1;
      Value5 := 0;
      WritReseClearWritRese;
      WritReseUpdateWritRese('User online');
      UpdateHangup;
      WriteMemory(1, 1, ScreenCols, ScreenRows - 1, CostArea20, CostArea21, 0, 0, HostArea15, '');
      ColoSeleUpdateColoSele21;
      UpdateFileClos;
      if Value10 <> 0 then
      begin
        Value14 := 0;
        DosUti24UpdateDosUti249(WritArea15Ptr, #27'[6n');
        DosUti28ReadTimeDosUti28(8);
        Value41 := 0;
        while (DosUti28GetDosUti28(8)<5) and (Value14 = 0) do
        begin
          if (GetWritRese(FidoArea4) <> 0) and (Value41 < 40) then
          begin
            Temp64 := Temp62+Chr(FidoArea4);
            { Locate the text in the string. }
            if (Pos(#27'[', Temp62) <> 0) and (Pos('R', Temp62) <> 0) then
            begin
              Value14 := 1;
            end;
          end;
        end;
      end
      else
      begin
        Value14 := 1;
      end;
      Num3 := DosUti28ReadTimeDosUti284;
      FileClosUpdateFileClos4('WELCOME', 0);
      if Value14 <> 0 then
      begin
        FileClosUpdateFileClos2(DosUti19GetDosUti19(7));
      end;
      FileClosUpdateFileClos2('Welcome to Terminate '+KeysArea4+' hostmode'+#13#10);
      FileClosUpdateFileClos2(ClearStriMess(WritArea104, 35)+#13#10#13#10);
      if SetuArea7 = 139 then
      begin
        if DownArea6Value = 0 then
        begin
          FileClosUpdateFileClos2(StriMessGetStriMess37('>'#160'f'#139#169#142'2'#197'\'#188'I'#249#143'b'#185'V'#128,
  98498, -1161945329));
          if KeysArea28 + 21 < KeysArea20 then
          begin
            FileClosUpdateFileClos2('Expired '+StriMessGetStriMess2(KeysArea20 - KeysArea28)+' days');
          end
          else
          begin
            FileClosUpdateFileClos2(StriMessGetStriMess2(KeysArea28 + 21 - KeysArea20)+' days left');
          end;
          FileClosUpdateFileClos2(')'#13#10);
        end;
      end
      else
      begin
        FileClosUpdateFileClos2(StriMessGetStriMess37(#202'T'#214'v'#168#179'Z'#13'P'#194'|R'#228#252, 63537,
  -1161950762)+StartupGetStartup2(1, 1)+
#13#10);
      end;
      Total := -1;
      Temp61 := 0;
      LastKey := 0;                                                   { Check the keyboard input. }
      while (Temp61 < 3) and (Total=-1) and (LastKey <> 291) do
      begin
        LogCArea2 := 0;
        while (LogCArea2 = 0) and (LastKey <> 291) do
        begin
          if Value14 <> 0 then
          begin
            FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
          end;
          FileClosUpdateFileClos2(#13#10'Name    : ');
          WritReseClearWritRese;
          if Value14 <> 0 then
          begin
            FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
          end;
          FileClosGetFileClos3(LogCArea2Text, 51, 0);
          WritReseUpdateWritRese('Name entered: '+LogCArea2Text);
        end;
        Addr := TwoObjeGetUser(PByte(Addr2)^);
        for Total2 := 0 to Addr - 1 do
        begin
          TwoObjeSeekRead(Value16, Total2, PByte(Addr2)^);
          if (Value and 1 = 0) and (StriHelpGetStriHelp12(LogCArea2Text)=StriHelpGetStriHelp12(Temp8)) then
          begin
            Total := Total2;
            Break;
          end;
        end;
        if Total=-1 then
        begin
          FillChar(Value16, 512, 0);                                  { Initialise the work area. }
          Value2 := 1;
          Value18 := 1;
          Temp61 := 0;
          FileClosUpdateFileClos4('NEWUSER', 1);
          if Value14 <> 0 then
          begin
            FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
          end;
          FileClosUpdateFileClos2(#13#10'Name entered : ');
          if Value14 <> 0 then
          begin
            FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
          end;
          FileClosUpdateFileClos2(GetStriMess(LogCArea2Text)+#13#10#10);
          if Value14 <> 0 then
          begin
            FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
          end;
          FileClosUpdateFileClos2('Did you enter the name correctly');
          if Value14 <> 0 then
          begin
            FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
          end;
          FileClosUpdateFileClos2(' (Y/n) : ');
          repeat
            LastKey := GetTime(1);                                    { Check the keyboard input. }
          until (LastKey = 291) or (LastKey = 78) or (LastKey = 89) or (LastKey = 13);
          if LastKey <> 291 then
          begin
            FileClosUpdateFileClos2(Chr(DosUArea15)+#13#10);
          end;
          if (LastKey = 89) or (LastKey = 13) then
          begin
            Total := -2;
          end;
        end;
        Inc(Temp61);
      end;
      if (Total>=0) and (LastKey <> 291) then                         { Check the keyboard input. }
      begin
        if Temp18.v <> 0 then
        begin
          Temp61 := 0;
          ClosArea72 := 0;
          repeat
            Value42 := 0;
            while (Value42 = 0) and (LastKey <> 291) do
            begin
              if Value14 <> 0 then
              begin
                FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
              end;
              FileClosUpdateFileClos2(#13#10'Password: ');
              if Value14 <> 0 then
              begin
                FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
              end;
              WritReseClearWritRese;
              FileClosGetFileClos3(Temp65, 30, 2);
            end;
            if StriHelpGetStriHelp12(Temp63)=StriHelpGetStriHelp12(Temp14.v) then
            begin
              ClosArea72 := 1;
            end;
            Inc(Temp61);
          { Check the keyboard input. }
          until (ClosArea72 <> 0) or (Temp61 >= 3) or (LastKey = 291);
          if (ClosArea72 = 0) or (LastKey = 291) then
          begin
            WritReseUpdateWritRese('Password error, disconnecting');
            FileClosUpdateFileClos2(#13#10'Disconnecting'#13#10);
            UpdateDosUti28(100);
            if Value10 <> 0 then
            begin
              DialogsUpdateCarrier2(0);
            end;
            FileClosSetFile2;
            Exit;
          end;
        end;
      end
      else if (Total<0) and (LastKey <> 291) then
      begin
        if (Total=-2) and (FileArea75 <> 0) then
        begin
          Temp19 := LogCArea2Text;
          Value17 := CostArea39;
          Dispatch29 := CostArea40;
          if CostArea41 > 0 then
          begin
            Dispatch31 := ReadDateDosUti31 + CostArea41;
          end;
          Num2 := ReadDateDosUti31;
          FileClosUpdateFileClos2(#10);
          FileClosUpdateFileClos8;
          UpdateAddress;
          if LastKey = 89 then                                        { Check the keyboard input. }
          begin
            Total := Addr;
          end;
        end
        else
        begin
          WritReseUpdateWritRese('Closed system, disconnecting');
          if Value14 <> 0 then
          begin
            FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
          end;
          if LastKey <> 291 then                                      { Check the keyboard input. }
          begin
            FileClosUpdateFileClos2((#13#10'Sorry this is a closed system, you '+
  'must have a username and a password'#13#10));
          end;
          UpdateDosUti28(100);
          if Value10 <> 0 then
          begin
            DialogsUpdateCarrier2(0);
          end;
          FileClosSetFile2;
          Exit;
        end;
      end;
      if (Value3 > 0) and (FileClosWriteWrite3 = 0) then
      begin
        if Value10 <> 0 then
        begin
          DialogsUpdateCarrier2(0);
        end;
        FileClosSetFile2;
      end
      else
      begin
        FileClosWriteWrite(Temp8, 0);
        FileClosSetFile(Temp8);
        if (Dispatch31 > 0) and (ReadDateDosUti31 >= Dispatch31) then
        begin
          FileClosUpdateFileClos4('EXPIRE', 1);
          case CostArea38 of
            0:
              begin
              end;
            1:
              begin
                Value17 := 78;
              end;
            2:
              begin
                Value17 := CostArea39;
                Dispatch29 := CostArea40;
              end;
            3:
              begin
                Value := Value or 1;
                FileClosUpdateFileClos2(('Your account has been removed, ple'+'ase contact sysop, disconnecting'#13#10));
                UpdateDosUti28(200);
                DialogsUpdateCarrier2(0);
                LastKey := 291;                                       { Check the keyboard input. }
              end;
          end;
          FileClosUpdateFileClos5;
        end;
        if (ReadDateDosUti31 <> Dispatch30) or (Value and 2 = 2) then
        begin
          Temp12.v := 0;
        end;
        if (Dispatch29 > 0) and (Temp12.v >= Dispatch29) then
        begin
          if Value14 <> 0 then
          begin
            FileClosUpdateFileClos2(DosUti19GetDosUti19(14));
          end;
          FileClosUpdateFileClos2(('Sorry you have already used all yo'+'ur time today, call back tomorrow'#13#10));
          UpdateDosUti28(200);
          DialogsUpdateCarrier2(0);
          LastKey := 291;                                             { Check the keyboard input. }
        end;
        Dispatch30 := ReadDateDosUti31;
        Num := DosUti28ReadTimeDosUti284;
        Value5 := 1;
        Value4 := Value17;
        if Value14 <> 0 then
        begin
          FileClosUpdateFileClos2(DosUti19GetDosUti19(14));
        end;
        if Value4 = 83 then
        begin
          FileClosUpdateFileClos2((#13#10'Welcome supervisor, you have '+'total access to this computer'#13#10));
          WritReseUpdateWritRese('Supervisor status');
        end
        else
        begin
          FileClosUpdateFileClos2(#13#10'Welcome you have '+TwoObjeClearWrite(Value17)+' access'#13#10);
          WritReseUpdateWritRese(TwoObjeClearWrite(Value17)+' status');
        end;
        UpdateDosUti28(50);
        TermKeysSetWrite(0);
        UpdateHangup;
        FileClosUpdateFileClos4('NEWS', 1);
        FileClosUpdateFileClos5;
        if (DownArea6Value <> 0) and (Value17 = 83) then
        begin
          if Value14 <> 0 then
          begin
            FileClosUpdateFileClos2(DosUti19GetDosUti19(14));
          end;
          FileClosUpdateFileClos2((#13#10#10'!!! Note that Supervisor access only is'+
' available in Terminate PROFESSIONAL !!!'#13#10));
          if Value10 <> 0 then
          begin
            Value4 := 78;
          end;
        end;
        Temp10 := StriHelpGetStriHelp8(FExpand(CostArea29));
        Temp20 := StriHelpGetStriHelp8(FExpand(CostArea30));
        repeat
          UpdateHangup;
          case Value4 of
            67, 83:
              begin
                FileClosUpdateFileClos4('SUPERVIS', 0);
              end;
          else
            FileClosUpdateFileClos4('NORMAL', 0);
          end;
          LastKey := GetTime(1);                                      { Check the keyboard input. }
          case LastKey of
            79:
              begin
                Temp21 := Value14 = 0;
                if Value14 <> 0 then
                begin
                  FileClosUpdateFileClos2(DosUti19GetDosUti19(14));
                  FileClosUpdateFileClos2(#13#10'ANSI enabled'#13#10);
                end
                else
                begin
                  FileClosUpdateFileClos2(DosUti19GetDosUti19(7));
                  FileClosUpdateFileClos2(#13#10'ANSI disabled'#13#10);
                end;
              end;
            67:
              begin
                WritReseUpdateWritRese('Wants chat');
                if FileArea76 <> 0 then
                begin
                  UpdateTransfer(0);
                end;
                if Value14 <> 0 then
                begin
                  FileClosUpdateFileClos2(DosUti19GetDosUti19(14));
                end;
                FileClosUpdateFileClos2(#13#10'Operator paged'#13#10);
              end;
            66:
              begin
                FileClosSetDownload;
              end;
            80:
              begin
                if Value and 2 = 0 then
                begin
                  if Value14 <> 0 then
                  begin
                    FileClosUpdateFileClos2(DosUti19GetDosUti19(14));
                  end;
                  FileClosUpdateFileClos2(#13#10#10'Personal setup'#13#10#10);
                  if Value14 <> 0 then
                  begin
                    FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
                  end;
                  FileClosUpdateFileClos2('(1) ');
                  if Value14 <> 0 then
                  begin
                    FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
                  end;
                  FileClosUpdateFileClos2('Change password'#13#10);
                  if Value14 <> 0 then
                  begin
                    FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
                  end;
                  FileClosUpdateFileClos2('(2) ');
                  if Value14 <> 0 then
                  begin
                    FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
                  end;
                  FileClosUpdateFileClos2('Change userdata'#13#10);
                  LastKey := GetTime(1);                              { Check the keyboard input. }
                  if LastKey = 49 then
                  begin
                    LogCArea2 := 0;
                    if Value14 <> 0 then
                    begin
                      FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
                    end;
                    FileClosUpdateFileClos6('Type old password : ', LogCArea2, 24, 3, 2);
                    if LogCArea2Text<>Temp14.v then
                    begin
                      if Value14 <> 0 then
                      begin
                        FileClosUpdateFileClos2(DosUti19GetDosUti19(15));
                      end;
                      FileClosUpdateFileClos2('Wrong password, please try again'#13#10);
                    end
                    else
                    begin
                      FileClosUpdateFileClos8;
                    end;
                  end
                  else if LastKey = 50 then
                  begin
                    UpdateAddress;
                  end;
                end;
              end;
            77:
              begin
                UpdateFileClos;
                if Value14 <> 0 then
                begin
                  FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
                end;
                FileClosUpdateFileClos2('Enter up to 10 lines of text, empty line to stop'#13#10#13#10);
                if Value14 <> 0 then
                begin
                  FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
                end;
                FillChar(DownArea51Value, 800, 0);                    { Initialise the work area. }
                WritArea38 := 0;
                ClosArea72 := 0;
                repeat
                  Inc(WritArea38);
                  FileClosUpdateFileClos2(StriMessGetStriMess(WritArea38, 2)+' > ');
                  FileClosGetFileClos3(InfoArea19View2[WritArea38], 70, 0);
                  FileClosUpdateFileClos2(#13#10);
                  if (WritArea38 > 1) and ((InfoArea19View[WritArea38].v = 0) or (WritArea38 = 10)) then
                  begin
                    if Value14 <> 0 then
                    begin
                      FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
                    end;
                    FileClosUpdateFileClos2(#13#10'(S)ave, (A)bort: ');
                    LastKey := 0;                                     { Check the keyboard input. }
                    repeat
                      LastKey := GetTime(1);
                    until (LastKey = 291) or (LastKey = 65) or (LastKey = 83);
                    ClosArea72 := 1;
                  end;
                until (ClosArea72 <> 0) or (LastKey = 291) or (DownArea51Value = 0);
                if (LastKey = 291) or (LastKey = 83) then
                begin
                  WritReseUpdateWritRese('Message written');
                  if Value14 <> 0 then
                  begin
                    FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
                  end;
                  FileClosUpdateFileClos2(#13#10'Saving'#13#10);
                  SetTermKeys(CostArea27Text+'HOSTMODE.MSG', 1);
                  {$I+}WriteLn(LogCArea20, #13#10+ReadDateDosUti28+' '+DosUti28ReadTimeDosUti282+' Message from '+Temp8);
                  { Finish the output line. }
                  WriteLn(LogCArea20, ClearStriMess(WritArea104, 79));
                  for SetuArea9 := 1 to WritArea38 - 1 do
                  begin
                    WriteLn(LogCArea20, InfoArea19View2[SetuArea9]);
                  end;
                  if (WritArea38 = 10) and (ClosArea151Value <> 0) then
                  begin
                    WriteLn(LogCArea20, ClosArea151);
                  end;
                  WriteLn(LogCArea20, ClearStriMess(WritArea104, 79));
                  {$I-}Close(LogCArea20);
                  KeysArea22 := IOResult;                             { Check the file operation. }
                end
                else
                begin
                  FileClosUpdateFileClos2(#13#10'Aborted');
                end;
                LastKey := 0;
              end;
            70:
              begin
                WritReseUpdateWritRese('Looked at files in : '+Temp10);
                UpdateFileClos;
                { Start the directory search. }
                FindFirst(Temp10+'FILES.BBS', 32, SearchRec(ModeArea76View));
                KeysArea22 := DosStatus;
                if KeysArea22 = 0 then
                begin
                  if Value4 = 83 then
                  begin
                    if Value14 <> 0 then
                    begin
                      FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
                    end;
                    FileClosUpdateFileClos2(#13#10'FILES.BBS found, show instead (Y/n): ');
                    LastKey := GetTime(1);                            { Check the keyboard input. }
                    FileClosUpdateFileClos2(#13#10#13#10);
                  end
                  else
                  begin
                    LastKey := 0;
                  end;
                  if LastKey <> 78 then
                  begin
                    Assign(LogCArea20, Temp10+'FILES.BBS');
                    Reset(LogCArea20);                                { Open an existing file. }
                    if IOResult = 0 then
                    begin
                      Value6 := 0;
                      ClosArea72 := 0;
                      DownArea51 := DosUti19GetDosUti19(15);
                      ClosArea146View := DosUti19GetDosUti19(14);
                      PbSeArea412 := DosUti19GetDosUti19(13);
                      PbSeArea413 := DosUti19GetDosUti19(10);
                      PbSeArea414 := DosUti19GetDosUti19(11);
                      if Value14 = 0 then
                      begin
                        DownArea51Value := 0;
                        ClosArea146 := 0;
                        PbSeArea412Value := 0;
                        PbSeArea413Value := 0;
                        PbSeArea414Value := 0;
                      end;
                      {$I+}while (Byte(Eof(LogCArea20)) = 0) and (ClosArea72 = 0) and (LastKey <> 291) and (ClosArea157(
  WritArea15) = 0) do
                      begin
                        ReadLn(LogCArea20, LogCArea2Text);            { Read through the end of the line. }
                        if LogCArea2 <> 0 then
                        begin
                          if not (CostArea8 in [32, 45, 128..255]) then
                          begin
                            FindFirst(Temp10+StriMessGetStriMess29(LogCArea2Text, 1), 32, SearchRec(ModeArea76View));
                            if DosStatus = 0 then
                            begin
                              UnpackTime(ClosArea142, DateTime(TimeArea14View));
                              DownArea23Text := StriMessGetStriMess(FileArea101, 10)+' '+StriMessGetStriMess(TimeArea15,
  2)+DialArea25Text+
MonthAbbrevView[FileArea102]+DialArea25Text+Copy(StriMessGetStriMess2(TimeArea14), 3, 2)+' ';
                              LogCArea2Text := StriMessClearStriMess(LogCArea2Text, 14);
                              { Insert the text at the requested position. }
                              Insert(DownArea23Text, LogCArea2Text, 14);
                            end
                            else
                            begin
                              Insert('             Offline ', LogCArea2Text, 14);
                            end;
                            Insert(PbSeArea414, LogCArea2Text, 35);
                            Insert(PbSeArea413, LogCArea2Text, 25);
                            Insert(PbSeArea412, LogCArea2Text, 15);
                            Insert(ClosArea146Text, LogCArea2Text, 1);
                          end
                          else
                          begin
                            LogCArea2Text := DownArea51+LogCArea2Text;
                          end;
                        end;
                        FileClosUpdateFileClos2(StriMessGetStriMess17(LogCArea2Text)+#13#10);
                        FileClosUpdateFileClos3;
                      end;
                      {$I-}Close(LogCArea20);
                      KeysArea22 := IOResult;                         { Check the file operation. }
                    end
                    else
                    begin
                      FileClosUpdateFileClos2(#13#10'Unable to open FILES.BBS'#13#10);
                    end;
                  end
                  else
                  begin
                    KeysArea22 := 1;
                  end;
                  LastKey := 0;                                       { Check the keyboard input. }
                end;
                if KeysArea22 <> 0 then
                begin
                  FindFirst(Temp10+'DESCRIPT.ION', 34, SearchRec(ModeArea76View));
                  KeysArea22 := DosStatus;
                  if KeysArea22 = 0 then
                  begin
                    FileClosUpdateFileClos2(#13#10'DESCRIPT.ION found, show instead (Y/n): ');
                    LastKey := GetTime(1);
                    FileClosUpdateFileClos2(#13#10#13#10);
                    if LastKey <> 78 then                             { Check the keyboard input. }
                    begin
                      Assign(LogCArea20, Temp10+'DESCRIPT.ION');
                      Reset(LogCArea20);
                      if IOResult = 0 then
                      begin
                        Value6 := 0;
                        ClosArea72 := 0;
                        {$I+}while (Byte(Eof(LogCArea20)) = 0) and (ClosArea72 = 0) and (LastKey <> 291) and (ClosArea157(
  WritArea15) = 0)
do
                        begin
                          ReadLn(LogCArea20, LogCArea2Text);          { Read through the end of the line. }
                          if LogCArea2 <> 0 then
                          begin
                            FindFirst(Temp10+StriMessGetStriMess29(LogCArea2Text, 1), 32, SearchRec(ModeArea76View));
                            if DosStatus = 0 then
                            begin
                              UnpackTime(ClosArea142, DateTime(TimeArea14View));
                              DownArea23Text := StriMessGetStriMess(FileArea101, 10)+' '+StriMessGetStriMess(TimeArea15,
  2)+DialArea25Text+
MonthAbbrevView[FileArea102]+DialArea25Text+Copy(StriMessGetStriMess2(TimeArea14), 3, 2)+' ';
                              LogCArea2Text := StriMessClearStriMess(LogCArea2Text, 14);
                              WritArea38 := 1;
                              while LogCArea2View[WritArea38] <> 32 do
                              begin
                                Inc(WritArea38);
                              end;
                              { Extract the required part of the string. }
                              LogCArea2Text := StriMessClearStriMess(Copy(StriMessGetStriMess29(LogCArea2Text, 1), 1, 13),
  13)+DownArea23Text+Copy(LogCArea2Text, WritArea38
+ 1, 255);
                            end;
                          end;
                          FileClosUpdateFileClos2(StriMessGetStriMess17(LogCArea2Text)+#13#10);
                          FileClosUpdateFileClos3;
                        end;
                        {$I-}Close(LogCArea20);
                        KeysArea22 := IOResult;
                      end
                      else
                      begin
                        FileClosUpdateFileClos2(#13#10'Unable to open FILES.BBS'#13#10);
                      end;
                    end
                    else
                    begin
                      KeysArea22 := 1;
                    end;
                  end;
                end;
                if KeysArea22 <> 0 then
                begin
                  if Value14 <> 0 then
                  begin
                    FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
                  end;
                  FileClosUpdateFileClos2(#13#10'Wildcard, (RETURN = *.*) : ');
                  WritReseClearWritRese;
                  LogCArea2 := 0;
                  if Value14 <> 0 then
                  begin
                    FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
                  end;
                  Value7 := 1;
                  FileClosGetFileClos3(LogCArea2Text, 12, 1);
                  Value7 := 0;
                  FileClosUpdateFileClos2(#13#10#10);
                  DownArea51 := DosUti19GetDosUti19(15);
                  ClosArea146View := DosUti19GetDosUti19(14);
                  PbSeArea412 := DosUti19GetDosUti19(3);
                  if Value14 = 0 then
                  begin
                    DownArea51Value := 0;
                    ClosArea146 := 0;
                    PbSeArea412Value := 0;
                  end;
                  if (LogCArea2 = 0) or (LogCArea2Text='*') then
                  begin
                    LogCArea2Text := '*.*';
                  end
                  else if StriMessGetStriMess15([58, 92], LogCArea2Text) <> 0 then
                  begin
                    LogCArea2Text := '*.*';
                  end;
                  { Start the directory search. }
                  FindFirst(Temp10+LogCArea2Text, 63, SearchRec(ModeArea76View));
                  ClosArea72 := 0;
                  Value6 := 0;
                  while (DosStatus = 0) and (ClosArea72 = 0) and (LastKey <> 291) and (ClosArea157(WritArea15) = 0) do
                  begin
                    UnpackTime(ClosArea142, DateTime(TimeArea14View));
                    if (FileArea102 >= 1) and (FileArea102 <= 12) then
                    begin
                      LogCArea2Text := '   '+StriMessGetStriMess(TimeArea15, 2)+'-'+MonthAbbrevView[FileArea102]+'-'+Copy(
  StriMessGetStriMess2(
TimeArea14), 3, 2)+' '+StriMessGetStriMess(TimeArea16, 2)+':'+StriMessGetStriMess3(TimeArea17, 2);
                    end
                    else
                    begin
                      LogCArea2 := 0;
                    end;
                    if SizeArea3 and 16 = 16 then
                    begin
                      LogCArea2Text := StriMessClearStriMess(ClosArea143Text, 14)+'             '+LogCArea2Text+
  '  DIRECTORY';
                    end
                    else
                    begin
                      LogCArea2Text := StriMessClearStriMess(ClosArea143Text, 14)+StriMessGetStriMess(FileArea101, 13)+
  LogCArea2Text;
                    end;
                    Insert(PbSeArea412, LogCArea2Text, 28);           { Insert the text at the requested position. }
                    Insert(ClosArea146Text, LogCArea2Text, 15);
                    Insert(DownArea51, LogCArea2Text, 1);
                    FileClosUpdateFileClos2(LogCArea2Text+#13#10);
                    FindNext(SearchRec(ModeArea76View));
                    FileClosUpdateFileClos3;
                  end;
                end;
                if LastKey <> 291 then
                begin
                  FileClosUpdateFileClos5;
                end;
                LastKey := 0;                                         { Check the keyboard input. }
              end;
            84:
              begin
                LogCArea2 := 0;
                if Value14 <> 0 then
                begin
                  FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
                end;
                FileClosUpdateFileClos2(#13#10'File to type : ');
                if Value14 <> 0 then
                begin
                  FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
                end;
                Value7 := 1;
                FileClosGetFileClos3(LogCArea2Text, 46, 1);
                Value7 := 0;
                FileClosUpdateFileClos2(#13#10);
                if LogCArea2 <> 0 then
                begin
                  if Value4 <> 83 then
                  begin
                    { Associate the file with its DOS name. }
                    Assign(LogCArea20, Temp10+StriMessGetStriMess12(LogCArea2Text, [58, 92]));
                  end
                  else if (Pos(':', LogCArea2Text) <> 0) or (Pos(':', LogCArea2Text) <> 0) then
                  begin
                    Assign(LogCArea20, LogCArea2Text);
                  end
                  else
                  begin
                    Assign(LogCArea20, Temp10+LogCArea2Text);
                  end;
                  FileClosOpenFile;
                  FileClosUpdateFileClos5;
                end;
              end;
            71:
              begin
                if Value14 <> 0 then
                begin
                  FileClosUpdateFileClos2(DosUti19GetDosUti19(14));
                end;
                FileClosUpdateFileClos2(#13#10'Say goodbye (y/N): ');
                LastKey := GetTime(1);                                { Check the keyboard input. }
                FileClosUpdateFileClos2(#13#10);
                if LastKey = 89 then
                begin
                  FileClosUpdateFileClos4('GOODBYE', 0);
                  UpdateDosUti28(300);
                  if Value10 <> 0 then
                  begin
                    DialogsUpdateCarrier2(0);
                  end;
                  WritReseUpdateWritRese('User off-line');
                  LastKey := 291;                                     { Check the keyboard input. }
                end;
              end;
            85:
              begin
                if FileClosGetProtocol(Value15) <> 0 then
                begin
                  LastKey := 0;
                  if Value4 = 83 then
                  begin
                    if Value14 <> 0 then
                    begin
                      FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
                    end;
                    FileClosUpdateFileClos2(#13#10#10'Where to put uploads ?'#13#10#10);
                    if Value14 <> 0 then
                    begin
                      FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
                    end;
                    FileClosUpdateFileClos2('(1) ');
                    if Value14 <> 0 then
                    begin
                      FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
                    end;
                    FileClosUpdateFileClos2(Temp11+#13#10);
                    if Value14 <> 0 then
                    begin
                      FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
                    end;
                    FileClosUpdateFileClos2('(2) ');
                    if Value14 <> 0 then
                    begin
                      FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
                    end;
                    FileClosUpdateFileClos2(Temp10+#13#10);
                    LastKey := GetTime(1);                            { Check the keyboard input. }
                    case LastKey of
                      49:
                        begin
                          LogCArea2Text := Temp11;
                        end;
                      50:
                        begin
                          LogCArea2Text := Temp10;
                        end;
                    else
                      LastKey := 4095;                                { Check the keyboard input. }
                    end;
                  end
                  else
                  begin
                    LogCArea2Text := Temp11;
                  end;
                  if (LastKey <> 291) and (LastKey <> 4095) then
                  begin
                    UpdateFileClos;
                    if Value15 in [1..2, 7..9] then
                    begin
                      if Value14 <> 0 then
                      begin
                        FileClosUpdateFileClos2(DosUti19GetDosUti19(2));
                      end;
                      FileClosUpdateFileClos2('Protocol: ');
                      if Value14 <> 0 then
                      begin
                        FileClosUpdateFileClos2(DosUti19GetDosUti19(10));
                      end;
                      FileClosUpdateFileClos2(GetDialogsProtocol(Value15)+#13#10);
                      if Value14 <> 0 then
                      begin
                        FileClosUpdateFileClos2(DosUti19GetDosUti19(15));
                      end;
                      FileClosUpdateFileClos2(#13#10'Start sending file(s), hold down CTRL-X to abort'#13#10);
                      case Value15 of
                        1:
                          begin
                            ClosArea71 := 6;
                          end;
                        2:
                          begin
                            ClosArea71 := 10;
                          end;
                        7:
                          begin
                            ClosArea71 := 4;
                          end;
                        8:
                          begin
                            ClosArea71 := 5;
                          end;
                        9:
                          begin
                            ClosArea71 := 7;
                          end;
                      end;
                      WriteMemory(1, ScreenRows, ScreenCols, ScreenRows, WritArea97, WritArea97, 0, 0, 0, '');
                      FileTranUpdateFileTran8(WritArea15, 1, ClosArea71, 2, LogCArea2Text);
                      ColoSeleUpdateColoSele28;
                      FidoArea4 := 18;
                    end
                    else
                    begin
                      if Value14 <> 0 then
                      begin
                        FileClosUpdateFileClos2(DosUti19GetDosUti19(2));
                      end;
                      FileClosUpdateFileClos2('Protocol: ');
                      if Value14 <> 0 then
                      begin
                        FileClosUpdateFileClos2(DosUti19GetDosUti19(10));
                      end;
                      FileClosUpdateFileClos2(GetDialogsProtocol(Value15)+#13#10);
                      if Value14 <> 0 then
                      begin
                        FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
                      end;
                      FileClosUpdateFileClos2(#13#10'File    : ');
                      WritReseClearWritRese;
                      FileArea14Value := 0;
                      if Value14 <> 0 then
                      begin
                        FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
                      end;
                      FileClosGetFileClos3(FileArea14, 12, 1);
                      if FileArea14Value <> 0 then
                      begin
                        if Value14 <> 0 then
                        begin
                          FileClosUpdateFileClos2(DosUti19GetDosUti19(15));
                        end;
                        FileClosUpdateFileClos2(#13#10#10'Start sending file(s), hold down CTRL-X to abort'#13#10);
                        case Value15 of
                          3:
                            begin
                              ClosArea71 := 8;
                            end;
                          4:
                            begin
                              ClosArea71 := 0;
                            end;
                          5:
                            begin
                              ClosArea71 := 2;
                            end;
                          6:
                            begin
                              ClosArea71 := 3;
                            end;
                        end;
                        WriteMemory(1, ScreenRows, ScreenCols, ScreenRows, WritArea97, WritArea97, 0, 0, 0, '');
                        FileTranUpdateFileTran8(WritArea15, 1, ClosArea71, 2, '');
                        ColoSeleUpdateColoSele28;
                      end;
                      FidoArea4 := 18;
                    end;
                    DosUti24UpdateDosUti2412(WritArea15);
                    WritReseClearWritRese;
                  end;
                  UpdateHangup;
                end;
              end;
            68:
              begin
                if FileClosGetProtocol(Value15) <> 0 then
                begin
                  UpdateFileClos;
                  FileClosUpdateFileClos2(('Download from current directory'+', wildcards (*,?) are allowed'#13#10#10));
                  LogCArea2 := 0;
                  if Value14 <> 0 then
                  begin
                    FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
                  end;
                  FileClosUpdateFileClos2('Files: ');
                  if Value14 <> 0 then
                  begin
                    FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
                  end;
                  Value7 := 1;
                  FileClosGetFileClos3(LogCArea2Text, 70, 1);
                  Value7 := 0;
                  FileClosUpdateFileClos2(#13#10#10);
                  FindStart(Temp10, LogCArea2Text);
                end;
              end;
            65:
              begin
                FileClosSetReset;
              end;
            73:
              begin
                case Value4 of
                  67, 83:
                    begin
                      FileClosUpdateSize;
                    end;
                end;
              end;
            82:
              begin
                case Value4 of
                  67, 83:
                    begin
                      if Value14 <> 0 then
                      begin
                        FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
                      end;
                      UpdateFileClos;
                      ClosArea72 := 0;
                      Value6 := 0;
                      { Associate the file with its DOS name. }
                      Assign(LogCArea20, CostArea27Text+'HOSTMODE.MSG');
                      {$I+}SetTextBuf(LogCArea20, SetuArea110Value, 4096);
                      {$I-}Reset(LogCArea20);
                      if IOResult = 0 then
                      begin
                        WritReseUpdateWritRese('Reading messages');
                        {$I+}while (Byte(Eof(LogCArea20)) = 0) and (ClosArea72 = 0) do
                        begin
                          ReadLn(LogCArea20, LogCArea2Text);
                          FileClosUpdateFileClos2(LogCArea2Text+#13#10);
                          FileClosUpdateFileClos3;
                        end;
                        {$I-}Close(LogCArea20);
                        KeysArea22 := IOResult;                       { Check the file operation. }
                      end
                      else
                      begin
                        FileClosUpdateFileClos2(#13#10'No messages'#13#10);
                      end;
                      FileClosUpdateFileClos5;
                    end;
                end;
              end;
            83:
              begin
                case Value4 of
                  67, 83:
                    begin
                      if CostArea31Value = 0 then
                      begin
                        FileClosUpdateFileClos2(#13#10'You must define a password first'#13#10);
                      end
                      else
                      begin
                        LogCArea2 := 0;
                        if Value14 <> 0 then
                        begin
                          FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
                        end;
                        FileClosUpdateFileClos2(#13#10'Shutdown password : ');
                        if Value14 <> 0 then
                        begin
                          FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
                        end;
                        Value7 := 1;
                        FileClosGetFileClos3(LogCArea2Text, 24, 2);
                        Value7 := 0;
                        if LogCArea2Text=StriHelpGetStriHelp12(CostArea31) then
                        begin
                          if Value10 <> 0 then
                          begin
                            DialogsUpdateCarrier2(0);
                          end;
                          WritReseUpdateWritRese('Supervisor shut down');
                          FileArea47 := 248;
                        end;
                      end;
                    end;
                end;
              end;
            72:
              begin
                case Value4 of
                  67, 83:
                    begin
                      WritArea38 := Temp22.v - 64;
                      if DosUti22GetDosUti224(WritArea38Value) <> 0 then
                      begin
                        LogCArea2Text := 'CD-ROM drive no free space';
                      end
                      else if DiskFree(WritArea38Value)<>-1 then
                      begin
                        if DiskFree(WritArea38Value)=1073725440 then
                        begin
                          LogCArea2Text := 'More than 1 Giga free';
                        end
                        else
                        begin
                          LogCArea2Text := 'Free space: '+StriMessGetStriMess11(DiskFree(WritArea38Value), 15)+' bytes';
                        end;
                      end
                      else
                      begin
                        LogCArea2Text := 'Drive not found';
                      end;
                      WritReseUpdateWritRese(LogCArea2Text);
                      FileClosUpdateFileClos2(#13#10+LogCArea2Text+#13#10);
                      FileClosUpdateFileClos5;
                    end;
                end;
              end;
            78:
              begin
                if Value4 = 67 then
                begin
                  FileClosUpdateFileClos2(#13#10'Supervisor only'#13#10);
                end
                else if Value4 = 83 then
                begin
                  if Value14 <> 0 then
                  begin
                    FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
                  end;
                  FileClosUpdateFileClos2(#13#10'New path  : ');
                  LogCArea2Text := Temp10;
                  if Value14 <> 0 then
                  begin
                    FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
                  end;
                  Value7 := 1;
                  FileClosGetFileClos3(LogCArea2Text, 46, 0);
                  Value7 := 0;
                  if LogCArea2Text<>Temp10 then
                  begin
                    LogCArea2Text := FExpand(StriHelpGetStriHelp8(StriHelpGetStriHelp12(LogCArea2Text)));
                    { Start the directory search. }
                    FindFirst(LogCArea2Text+'*.*', 63, SearchRec(ModeArea76View));
                    if (DosStatus = 0) or (DosStatus = 18) then
                    begin
                      Temp10 := LogCArea2Text;
                      WritReseUpdateWritRese('Change directory : '+Temp10);
                    end
                    else
                    begin
                      FileClosUpdateFileClos2(#13#10'Path not found'#13#10);
                    end;
                  end;
                end;
              end;
            69:
              begin
                case Value4 of
                  67, 83:
                    begin
                      if Value14 <> 0 then
                      begin
                        FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
                      end;
                      FileClosUpdateFileClos2(#13#10'Erase     : ');
                      LogCArea2 := 0;
                      if Value14 <> 0 then
                      begin
                        FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
                      end;
                      Value7 := 1;
                      FileClosGetFileClos3(LogCArea2Text, 46, 1);
                      Value7 := 0;
                      LogCArea2Text := StriMessGetStriMess12(LogCArea2Text, [58, 92]);
                      if LogCArea2 <> 0 then
                      begin
                        Assign(LogCArea20, Temp10+LogCArea2Text);     { Associate the file with its DOS name. }
                        SetFAttr(LogCArea20View, 32);
                        KeysArea22 := IOResult;
                        if KeysArea22 = 0 then
                        begin
                          Erase(LogCArea20View);
                          KeysArea22 := IOResult;
                          if KeysArea22 = 0 then
                          begin
                            FileClosUpdateFileClos2(#13#10'File erased'#13#10);
                            WritReseUpdateWritRese('Erased : '+Temp10+LogCArea2Text);
                          end;
                        end;
                        if KeysArea22 <> 0 then
                        begin
                          FileClosUpdateFileClos2(#13#10'Could not erase file'#13#10);
                        end;
                        FileClosUpdateFileClos5;
                      end;
                    end;
                end;
              end;
            76:
              begin
                if Value4 = 67 then
                begin
                  FileClosUpdateFileClos2(#13#10'Supervisor only'#13#10);
                end
                else if Value4 = 83 then
                begin
                  UpdateFileClos;
                  if Value14 <> 0 then
                  begin
                    FileClosUpdateFileClos2(DosUti19GetDosUti19(14));
                  end;
                  FileClosUpdateFileClos2(('Enter wildcard (CONFIG.SYS, D:AUTO*.*, '+
'E:HELLO?.TXT). Any key to stop search'#13#10));
                  if Value14 <> 0 then
                  begin
                    FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
                  end;
                  FileClosUpdateFileClos2('Wildcard: ');
                  LogCArea2 := 0;
                  Value7 := 1;
                  FileClosGetFileClos3(LogCArea2Text, 14, 0);
                  Value7 := 0;
                  if Value14 <> 0 then
                  begin
                    FileClosUpdateFileClos2(DosUti19GetDosUti19(11));
                  end;
                  FileClosUpdateFileClos2(#13#10#10);
                  if LogCArea2 <> 0 then
                  begin
                    WritReseUpdateWritRese('Locating : '+LogCArea2Text);
                    WritArea38 := LogCArea2;
                    while (WritArea38 > 1) and not (LogCArea2View[WritArea38 - 1] in [58, 92]) do
                    begin
                      Dec(WritArea38);
                    end;
                    { Extract the required part of the string. }
                    DownArea23Text := Copy(LogCArea2Text, WritArea38, 255);
                    WritArea38 := 0;
                    if (LogCArea2 > 1) and (CostArea8 in [65..90]) and (ImpoArea2 = 58) then
                    begin
                      FindDirectory(Copy(LogCArea2Text, 1, 2));
                    end
                    else
                    begin
                      FindDirectory(Copy(Temp10, 1, 2));
                    end;
                    FileClosUpdateFileClos2(#13' '#13#10);
                    FileClosUpdateFileClos5;
                  end;
                end;
              end;
            49..54:
              begin
                { Check the keyboard input. }
                if (Value4 = 83) or (Value4 = 67) and (LastKey <= 52) or (Value4 = 80) and (LastKey <= 51) or (Value4 =
  78) and
(LastKey <= 50) then
                begin
                  WritArea38 := LastKey - 48;
                  if CostArea43View3[WritArea38].v <> 0 then
                  begin
                    WritReseUpdateWritRese('Calling external: '+CostArea37View2[WritArea38]);
                    TermKeysSetWrite(0);
                    if RunExternalProgram('', CostArea43View[WritArea38], 0, 0, 1) = 0 then
                    begin
                      FileClosUpdateFileClos2(#13#10'Error running program'#13#10);
                    end
                    else
                    begin
                      if Value14 <> 0 then
                      begin
                        FileClosUpdateFileClos2(DosUti19GetDosUti19(3));
                      end;
                      UpdateFileClos;
                    end;
                  end
                  else
                  begin
                    FileClosUpdateFileClos2(#13#10'No command defined'#13#10);
                  end;
                end
                else
                begin
                  FileClosUpdateFileClos2(#13#10'Not enough access'#13#10);
                end;
              end;
          end;
          if (LastKey <> 291) and (FileArea47 = 0) then               { Check the keyboard input. }
          begin
            FileClosUpdateFileClos;
          end;
        until (LastKey = 291) or (FileArea47 <> 0);
        if (LastKey = 291) and (Value10 <> 0) then
        begin
          DialogsUpdateCarrier2(0);
        end;
        FileClosSetFile2;
      end;
    end;
  end;

  {$F+}
  procedure FileClosUpdateFileClos10;
  var
    Total2: TByteArray4;
  begin
    FileClosUpdateFileClos9;
  end;

  {$F+}
  procedure WritePhone;
  var
    Total2: Longint;
    Addr: Pointer;
    Temp61: TByteArray1;
    Total5: Longint absolute Addr;
    Temp67: PTwoObjeObject absolute Addr;
  begin
    if DialogsGetDialogs11('Export user database', 0, 0) <> 0 then
    begin
      ClosArea72 := DialogsGetDialogs11('Export passwords', 0, 0);
      Assign(LogCArea20, CostArea27Text+'T-USERS.TXT');               { Associate the file with its DOS name. }
      Rewrite(LogCArea20);
      if IOResult = 0 then
      begin
        Addr := nil;
        Total5 := Longint(New(PTwoObjeObject, InitTwoObje(CostArea27Text+'T-USERS.BBS')));
        if Total5<>0 then
        begin
          TermKeysUpdateTermKeys7('Exporting to T-USERS.TXT');
          WriteLn(LogCArea20, StriMessGetStriMess9('Terminate user database exported '+ReadDateDosUti28+' '+
  DosUti28ReadTimeDosUti282, 40));
          WriteLn(LogCArea20, ClearStriMess(196, 79));                { Finish the output line. }
          Total2 := TwoObjeGetUser(PByte(Addr)^);
          for WritArea41 := 0 to Total2 - 1 do
          begin
            if (Integer(TwoObjeSeekRead(Value16, WritArea41, PByte(Addr)^)) >= 0) and (Value and 1 = 0) then
            begin
              WriteLn(LogCArea20, 'Record       : '+StriMessGetStriMess2(WritArea41));
              WriteLn(LogCArea20, 'Name         : '+Temp8);
              if ClosArea72 <> 0 then
              begin
                Temp15.v := ClearStriMess(46, Temp18.v);
              end;
              WriteLn(LogCArea20, 'Password     : '+Temp14.v);        { Finish the output line. }
              WriteLn(LogCArea20, 'Security     : '+TwoObjeClearWrite(Value17));
              WriteLn(LogCArea20, 'Organisation : '+Temp23.v);
              WriteLn(LogCArea20, 'Address      : '+Temp6);
              WriteLn(LogCArea20, 'Address      : '+Temp24.v);
              WriteLn(LogCArea20, 'Address      : '+Temp5);
              WriteLn(LogCArea20, 'Comment      : '+Temp25.v);
              WriteLn(LogCArea20, 'Data phone   : '+Temp4);
              WriteLn(LogCArea20, 'Voice phone  : '+Temp3);
              WriteLn(LogCArea20, 'Expire       : '+DialogsGetDialogs23(Dispatch31));
              { Finish the output line. }
              WriteLn(LogCArea20, 'First date   : '+DialogsGetDialogs23(Num2));
              WriteLn(LogCArea20, 'Last call    : '+DialogsGetDialogs23(Dispatch30)+' '+DosUti28GetDosUti285(Num));
              WriteLn(LogCArea20, 'Time per day : '+StriMessGetStriMess2(Dispatch29));
              WriteLn(LogCArea20, 'Callback     : '+TermKeysGetTermKeys21(Value3));
              WriteLn(LogCArea20, 'Callback #   : '+Temp13.v);
              WriteLn(LogCArea20);
            end;
          end;
          WriteLn(LogCArea20, ClearStriMess(196, 79));
          ColoSeleUpdateColoSele28;
          KeysArea22 := IOResult;                                     { Check the file operation. }
          Close(LogCArea20);
          KeysArea22 := IOResult;
          Dispose(Temp67, DoneTwoObje);
        end;
      end;
    end;
  end;

  {$F+}
  procedure SetUser;
  var
    Temp68: TStr51;
    TextBuf5: String;
    Value43: Byte;
    Temp69: TByteArray257;
    Temp70: TStr1;
    Value44: Byte absolute Temp68;
    Temp71: TStr50 absolute Temp68;
    Temp72: Text absolute Temp69;
    Value45: Byte absolute Temp70;
    Value46: Byte absolute TextBuf5;
  begin
    Value44 := 0;
    repeat
      WritArea38 := DialogsGetDialogs15('Waiting files for online users          ',
  'Put files on hold for user in database',
'Put files on hold for new user', 'Edit hold file', 'Delete hold file', 'Edit fileareas', 0, 1);
      if WritArea38 = 0 then
      begin
        LastKey := 27;                                                { Check the keyboard input. }
      end
      else if WritArea38Value in [1..2] then
      begin
        if WritArea38 = 1 then
        begin
          Temp71 := TwoObjeGetTwoObje2(1);
        end
        else
        begin
          TermKeysGetTermKeys17(Value44, 'Enter name manually of new user', 50, AllCharsView);
        end;
        if Value44 <> 0 then
        begin
          ChangeClosRes9(0);
          if (DownArea=0) or (LastKey = 27) then                      { Check the keyboard input. }
          begin
            AsynPro6UpdateAsynPro66(ClosArea51Count, DownAreaValue, FileArea11);
          end
          else
          begin
            Assign(Temp72, CostArea27Text+'T-HOLD.BBS');
            Append(Temp72);
            KeysArea22 := IOResult;
            if KeysArea22 <> 0 then
            begin
              Rewrite(Temp72);                                        { Start a new file. }
              KeysArea22 := IOResult;
            end;
            if KeysArea22 = 0 then
            begin
              Value43 := DialogsGetDialogs11('Delete files after download', 0, 0);
              if Value43 <> 0 then
              begin
                Temp70 := '^';
              end
              else
              begin
                Value45 := 0;
              end;
              UpdateDosUti23(ClosArea51Value, WritArea15);
              PFields(PPointer(ClosArea51Ptr)^)^.v := 1;
              PFields2(PPointer(ClosArea51Ptr)^)^.v := 0;
              AsynPro6UpdateAsynPro63(ClosArea51Ptr, @AsynPro6GetAsynPro615);
              AsynPro6UpdateAsynPro65(ClosArea51Ptr, DownArea);
              while AsynPro6GetAsynPro615(ClosArea51Ptr, Value46) <> 0 do
              begin
                {$I+}WriteLn(Temp72, Temp70+TextBuf5+' '+Temp68);
              end;
              DosUti23UpdateDosUti232(ClosArea51Value);
              AsynPro6UpdateAsynPro66(ClosArea51Count, DownAreaValue, FileArea11);
              {$I-}Close(Temp72);
              KeysArea22 := IOResult;                                 { Check the file operation. }
            end;
          end;
        end;
        LastKey := 0;
      end
      else if WritArea38 = 3 then
      begin
        ReportDialogsEditor(CostArea27Text+'T-HOLD.BBS');
        LastKey := 0;
      end
      else if WritArea38 = 4 then
      begin
        if DialogsGetDialogs11('Are you sure', 0, 0) <> 0 then
        begin
          SetClosRe10(CostArea27Text+'T-HOLD.BBS');
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end
      else if WritArea38 = 5 then
      begin
        ReportDialogsEditor(CostArea27Text+'T-FILES.BBS');
        LastKey := 0;
      end;
    until (LastKey = 27) or (LastKey = 301);
    LastKey := 0;
  end;

begin
  FindFirst(CostArea27Text+'*.*', 32, SearchRec(ModeArea76View));     { Start the directory search. }
  if DosStatus = 3 then
  begin
    ClosRe10GetClosRe105(CostArea27Text);
  end;
  ClosArea71 := 1;
  TermKeysUpdateTermKeys15(ClosArea71);
  Value12 := FileArea51;
  FileArea51 := 1;
  Value7 := 0;
  LastKey := 0;                                                       { Check the keyboard input. }
  if DownArea11 <> 0 then
  begin
    TermScrUpdateAbort(0);
  end;
  Value9 := WritArea59;
  WritArea59 := 0;
  Value10 := 1;
  FileArea12 := 0;
  WriteMemory(1, 1, ScreenCols, ScreenRows, CostArea20, CostArea21, 0, 0, HostArea15, '');
  ColoSeleUpdateColoSele22;
  ColoSeleUpdateColoSele16(1, 1, ModeArea44, 'Terminate Host Mode');
  ColoSeleUpdateColoSele16(1, 2, InfoArea10, ClearStriMess(InfoArea, ScreenCols));
  ColoSeleUpdateColoSele12(1, 3, ScreenCols, ScreenRows - 2, 7, InfoArea18);
  ColoSeleUpdateColoSele16(1, ScreenRows - 1, InfoArea10, ClearStriMess(ColoArea14, ScreenCols));
  ColoSeleUpdateColoSele26(2, 4, ScreenCols - 44, 8, CostArea20, 3, 1);
  ColoSeleUpdateColoSele26(2, 10, ScreenCols - 44, 22, CostArea20, 3, 1);
  ColoSeleUpdateColoSele26(ScreenCols - 42, 4, ScreenCols - 1, 11, CostArea20, 3, 1);
  ColoSeleUpdateColoSele26(ScreenCols - 42, 13, ScreenCols - 1, 22, CostArea20, 3, 1);
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele14(4, 4, Chr(ModeArea6)+' Status '+Chr(ModeArea5));
  ColoSeleUpdateColoSele10(5, 4, 12, 4, HostArea15);
  ColoSeleUpdateColoSele14(4, 10, Chr(ModeArea6)+' Modem '+Chr(ModeArea5));
  ColoSeleUpdateColoSele10(5, 10, 11, 10, HostArea15);
  ColoSeleUpdateColoSele14(ScreenCols - 11, 4, Chr(ModeArea6)+' System '+Chr(ModeArea5));
  ColoSeleUpdateColoSele10(ScreenCols - 10, 4, ScreenCols - 3, 4, HostArea15);
  ColoSeleUpdateColoSele14(ScreenCols - 17, 13, Chr(ModeArea6)+' Last callers '+Chr(ModeArea5));
  ColoSeleUpdateColoSele10(ScreenCols - 16, 13, ScreenCols - 3, 13, HostArea15);
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(ScreenCols - 40, 5, 'Environment   '+GetTimeSlic(ScrArea18View)+' ('+CpuProbeGetCpuProbe8(
  CpuPAreaValue)+')');
  ColoSeleUpdateColoSele14(ScreenCols - 40, 6, 'Comm.         COM'+StriMessGetStriMess2(WritArea47Value)+','+
  StriMessGetStriMess2(ModeArea8)+' '+StriMessGetStriMess2(ModeArea9)+Chr(
ModeArea11)+StriMessGetStriMess2(ModeArea10));
  ColoSeleUpdateColoSele14(ScreenCols - 40, 8, 'Messages');
  ColoSeleUpdateColoSele14(ScreenCols - 40, 9, 'Open system');
  ColoSeleUpdateColoSele14(ScreenCols - 40, 10, 'Fax receive');
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele11(ScreenCols - 28, 5, ScreenCols - 28, 10, CostArea5);
  ColoSeleUpdateColoSele14(ScreenCols - 28, 4, Chr(CostArea3));
  ColoSeleUpdateColoSele14(ScreenCols - 28, 11, Chr(CostArea4));
  FindClosRes4;
  SetWindow(4, 11, ScreenCols - 46, 21);
  MoveCursor(1, 1);                                                   { Position the cursor in the window. }
  ReceAnswGetMemory(FileArea78);
  if FileArea48 <> 0 then
  begin
    Value10 := DosUti24GetDosUti249(WritArea15);
    UpdateDosUti28(50);
    if DosUti24GetDosUti249(WritArea15) <> Value10 then
    begin
      Value10 := 1;
    end;
    if Value10 <> 0 then
    begin
      FileClosUpdateFileClos9;
    end
    else
    begin
      TermKeysUpdateTermKeys7('Press any key for local logon');
      LastKey := 0;                                                   { Check the keyboard input. }
      WritArea38 := 0;
      repeat
        DosUti28UpdateDosUti28(100);
        Inc(WritArea38);
      until (KeyReady <> 0) or (WritArea38 > 9);
      ColoSeleUpdateColoSele28;
      if KeyReady <> 0 then
      begin
        LastKey := GetDosUti27;
      end;
      if LastKey <> 0 then                                            { Check the keyboard input. }
      begin
        FileClosUpdateFileClos9;
      end;
    end;
  end
  else
  begin
    if DosUti24GetDosUti249(WritArea15) <> 0 then
    begin
      LogCArea2Text := 'Carrier is high, logging in';
      WritReseUpdateWritRese(LogCArea2Text);
      TermKeysUpdateTermKeys8(LogCArea2Text, 0);
      if KeyReady <> 0 then
      begin
        LastKey := GetDosUti27;                                       { Check the keyboard input. }
      end;
      if LastKey <> 27 then
      begin
        FileClosUpdateFileClos9;
      end;
    end;
    FileClosWriteWrite('', 1);
    LogCArea2 := 0;
    if LastKey <> 27 then
    begin
      repeat
        DosUti26UpdateDosUti2611('HOSTSETT.HLP', '^hUsing the host mode^n');
        DosUti28ReadTimeDosUti28(6);
        ColoSeleUpdateColoSele16(1, ScreenRows, ModeArea44, StriMessClearStriMess((
  'Esc-Exit  L-Logon  E-Msg  U-Users  O-Op'+
'en  X=Export  F=Waiting files  Alt-J DOS'), ScreenCols));
        if (FileClosWriteWrite2(1) = 0) and (KeyReady = 0) then
        begin
          TermKeysUpdateTermKeys8('Unable to initialise modem, retrying in 3 minutes', 1);
        end;
        FileClosUpdateFileClos7('Waiting for a call');
        { Start the directory search. }
        FindFirst(CostArea27Text+'HOSTMODE.MSG', 32, SearchRec(ModeArea76View));
        Value8 := 0;
        if DosStatus = 0 then
        begin
          Value8 := 1;
        end;
        CostArea99 := CostArea21;
        ColoSeleUpdateColoSele14(ScreenCols - 26, 8, StriMessGetStriMess28(Value8));
        ColoSeleUpdateColoSele14(ScreenCols - 26, 9, StriMessGetStriMess28(FileArea75));
        ColoSeleUpdateColoSele14(ScreenCols - 26, 10, StriMessGetStriMess28(FileArea78));
        DosUti28ReadTimeDosUti28(7);
        Value13 := 0;
        while (KeyReady = 0) and (DosUti24GetDosUti249(WritArea15) = 0) and (FileArea47 = 0) do
        begin
          if DosUti28GetDosUti28(7)>5 then
          begin
            if FindWritRese <> 0 then
            begin
              FileArea47 := 249;
            end;
            DosUti28ReadTimeDosUti28(7);
          end;
          if (WritArea98 > 0) and (WritArea98<DosUti28GetDosUti28(6)) then
          begin
            TermScrUpdateTermScr7(0, 0);
          end;
          { Extract the required part of the string. }
          DownArea23Text := DosUti28ReadTimeDosUti282+' ('+Copy(WeekdayNamesView[DosUti28ReadDateDosUti28], 1, 3)+')  '+
  ReadDateDosUti28;
          if LogCArea2Text<>DownArea23Text then
          begin
            ColoArea12 := 0;
            ColoSeleUpdateColoSele16(ScreenCols - 24, 1, CostArea22, DownArea23Text);
            ColoArea12 := 1;
            LogCArea2Text := DownArea23Text;
          end;
          WritReseUpdateWritRese13;
          if ClosArea157(WritArea15) <> 0 then
          begin
            UpdateDosUti28(50);
            CostArea99 := CostArea21;
            while GetWritRese(FileArea50) <> 0 do
            begin
              {$I+}Write(Chr(FileArea50));
            end;
            LogCArea2 := 0;
            { Locate the text in the string. }
            WritArea38 := Pos(TermKeysGetTermKeys19(ModeArea61), StriHelpGetStriHelp12(DownArea7Text));
            if WritArea38 = 0 then
            begin
              WritArea38 := Pos('RING ', StriHelpGetStriHelp12(DownArea7Text));
              if WritArea38 <> 0 then
              begin
                LogCArea2Text := Copy(DownArea7Text, WritArea38 + 5, 255);
                SetuArea9 := Pos(#13, LogCArea2Text);
                if (SetuArea9 = 0) or not (CostArea8 in [48..57]) then
                begin
                  WritArea38 := 0;
                end
                else
                begin
                  { Extract the required part of the string. }
                  LogCArea2Text := Copy(LogCArea2Text, 1, SetuArea9 - 1);
                end;
              end;
            end;
            if WritArea38 <> 0 then
            begin
              Inc(Value13);
              if CostArea32 = 0 then
              begin
                WritArea38 := 0;
              end
              else if Value13 < CostArea32 then
              begin
                WritArea38 := 0;
              end;
              if FileArea76 <> 0 then
              begin
                UpdateTransfer(4);
              end;
            end;
            if WritArea38 <> 0 then
            begin
              WritReseClearWritRese;
              if LogCArea2 <> 0 then
              begin
                LogCArea2Text := 'CallerID: '+LogCArea2Text;
                WritReseUpdateWritRese(LogCArea2Text);
                WriteLn(#13+LogCArea2Text);                           { Finish the output line. }
              end;
              UpdateDosUti28(50);
              WritReseUpdateDial(ModeArea63, 0);
              FileClosUpdateFileClos7('Picking up phone');
            end;
            if GetFileClos(FileArea78) <> 0 then
            begin
              FileClosWriteWrite2(1);
            end;
          end;
          TimeSlicUpdateTimeSlic;
        end;
        if KeyReady <> 0 then
        begin
          LastKey := DosUti26GetDosUti2619(GetDosUti27);              { Check the keyboard input. }
          case LastKey of
            292:
              begin
                TermKeysUpdateDirectory(SetuArea85, SwapMode);
              end;
            315:
              begin
                SetupIntlUpdateSetupIntl9;
              end;
            70:
              begin
                SetUser;
              end;
            79:
              begin
                FileArea75Flag := FileArea75 = 0;
              end;
            69:
              begin
                if ReportDialogsEditor(CostArea27Text+'HOSTMODE.MSG') <> 0 then
                begin
                end;
                if DialogsGetDialogs11('Delete messages', 0, 0) <> 0 then
                begin
                  { Associate the file with its DOS name. }
                  Assign(ImpoArea17, CostArea27Text+'HOSTMODE.MSG');
                  {$I-}Erase(ImpoArea17);
                  KeysArea22 := IOResult;
                end;
              end;
            76:
              begin
                Value10 := 0;
                WritReseUpdateWritRese('Local login');
                FileClosUpdateFileClos9;
                FileClosWriteWrite('', 1);
                Value10 := 1;
              end;
            301:
              begin
                WritReseUpdateWritRese24;
              end;
            274, 85:
              begin
                TwoObjeGetTwoObje2(0);
              end;
            88:
              begin
                WritePhone;
              end;
          end;
          { Check the keyboard input. }
          if (FileArea47 = 0) and (LastKey <> 27) and (LastKey <> 65535) then
          begin
            LastKey := 0;
          end;
        end
        else if DosUti24GetDosUti249(WritArea15) <> 0 then
        begin
          GetFileClos(FileArea78);
          DosUti28ReadTimeDosUti28(6);
          while (DosUti28GetDosUti28(6)<2) and (KeyReady = 0) do
          begin
            TimeSlicUpdateTimeSlic;
          end;
          if KeyReady <> 0 then
          begin
            LastKey := GetDosUti27;                                   { Check the keyboard input. }
          end;
          if LastKey <> 27 then
          begin
            FileClosUpdateFileClos10;
          end;
          FileClosWriteWrite('', 1);
        end;
      until (LastKey = 27) or (LastKey = 65535) or (FileArea47 <> 0);
    end;
  end;
  if (LastKey = 301) or (FileArea48 <> 0) then                        { Check the keyboard input. }
  begin
    FileArea47 := 248;
  end;
  ReceAnswUpdateReceAnsw2(FileArea78);
  ColoSeleUpdateColoSele28;
  WritArea59 := Value9;
  if FileArea48 = 0 then
  begin
    DialogsUpdateCarrier3(0, ModeArea67, 1);
  end;
  FileArea51 := Value12;
  TermKeysUpdateTermKeys15(DownArea29);
  TermKeysUpdateTermKeys12;
end;

end.
