{ Registration form. }
{$G+,A+}
unit InfoText;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti32, SetupIntl, TermScr, AsynPr10, Startup, TermKeys, DosUti20, ConnStri,
  DosUti26, ColoSele, DosUti28, WritRese, DosUti27, TimeSlic, MousAsse, StriMess, StriHelp, OpCrt;
type
  TItems = array[0..64999] of Byte;
  TItem = record v: Byte; x: array[1..79] of Byte end;
  TItems2 = array[0..811] of TItem;
  TItems3 = array[0..79] of Byte;
  TItems4 = array[0..811] of TItems3;
  TItems5 = array[0..811] of TStr79;
  TItem2 = record v: Byte; x: array[1..22] of Byte end;
  TFields = record x: array[1..6] of Byte; v: Word end;
  TFields2 = record x: array[1..4] of Byte; v: Word end;
  TFields3 = record x: array[1..16] of Byte; v: Word end;
  TFields4 = record x: array[1..2] of Byte; v: Word end;
  TFields5 = record x: array[1..2] of Byte; v: Longint end;
  TFields6 = record x: array[1..1] of Byte; v: Longint end;
  TFields7 = record x: array[1..79] of Byte; v: Byte end;
  TFields8 = record x: array[1..79] of Byte; v: String end;
  TFields9 = record x: array[1..85] of Byte; v: String end;
  TFields10 = record x: array[1..23] of Byte; v: String end;
  TFields11 = record x: array[1..153] of Byte; v: String end;
  TItems6 = array[0..2819] of TItem2;
  TFields12 = record x: array[1..135] of Byte; v: TItems6 end;
  TItems7 = array[0..2819] of TStr22;
  TFields13 = record x: array[1..135] of Byte; v: TItems7 end;
var
  WritArea38Count: Longint absolute WritArea38;
  WritArea38Value: Byte absolute WritArea38;
  DownArea6Value: Byte absolute DownArea6;
  ClosArea146View: TStr79 absolute ClosArea146;
  SetuArea9Index: Integer absolute SetuArea9;
  DownArea21Word: Word absolute DownArea21;
  WritArea38Index: Integer absolute WritArea38;
  DownArea21Value: Byte absolute DownArea21;
  LogCArea2Text: String absolute LogCArea2;
  PhonArea15Word: Word absolute PhonArea15;
  SetuArea110Value: Byte absolute SetuArea110;
  InfoArea4Index: Integer absolute InfoArea4;
  InfoArea3Index: Integer absolute InfoArea3;
  InfoArea4Word: Word absolute InfoArea4;
  DownArea21Index: Integer absolute DownArea21;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  InfoArea2View: TStr54 absolute InfoArea2;
  InfoArea5Value: Byte absolute InfoArea5;
  InfoArea2Value: Byte absolute InfoArea2;
  WritArea120Value: Byte absolute WritArea120;
  WritArea121Value: Byte absolute WritArea121;
  SetuArea87Text: String absolute SetuArea87;
  PbSeArea401Value: Byte absolute PbSeArea401;
  BusySpinnerValue: Byte absolute BusySpinner;
  WritArea47Value: Byte absolute WritArea47;
  DialArea25Text: String absolute DialArea25;
  InfoArea19View: TItems2 absolute InfoArea19;
  InfoArea19View3: TItems4 absolute InfoArea19;
  InfoArea19View2: TItems5 absolute InfoArea19;
  WritArea120View: TItems absolute WritArea120;
  WritArea121View: TItems absolute WritArea121;
  StarArea15View: TItems absolute StarArea15;
function InfoTextGetInfoText(Arg: Byte): Word;
function InfoTextGetInfoText2(Arg: Word): Byte;
function InfoTextGetInfoText3(Arg: Word): TStr30;
function InfoTextGetInfoText4: Byte;
function InfoTextGetInfoText5(Arg: Byte): TStr50;
procedure ScanInfoText;
procedure InfoTextUpdateInfoText7;
procedure InfoTextUpdateInfoText8(Arg: Byte);
procedure DispatchInfoText2(Arg: Byte);
procedure InfoTextUpdateInfoText10;
procedure InfoTextReadMenu;
procedure WriteSend(Arg: String);
procedure OpenTime;
implementation

{$F+}
function InfoTextGetInfoText(Arg: Byte): Word;
begin
  case Arg of
    1:
      begin
        InfoTextGetInfoText := 0;
      end;
    2:
      begin
        InfoTextGetInfoText := 437;
      end;
    3:
      begin
        InfoTextGetInfoText := 850;
      end;
    4:
      begin
        InfoTextGetInfoText := 857;
      end;
    5:
      begin
        InfoTextGetInfoText := 860;
      end;
    6:
      begin
        InfoTextGetInfoText := 863;
      end;
    7:
      begin
        InfoTextGetInfoText := 865;
      end;
  end;
end;

{$F+}
function InfoTextGetInfoText2(Arg: Word): Byte;
var
  Temp: Byte;
begin
  InfoTextGetInfoText2 := 0;
  for Temp := 1 to 7 do
  begin
    if InfoTextGetInfoText(Temp) = Arg then
    begin
      InfoTextGetInfoText2 := Temp;
    end;
  end;
end;

{$F+}
function InfoTextGetInfoText3(Arg: Word): TStr30;
var
  Temp: Word;
begin
  if InfoTextGetInfoText2(PbSeArea4) <= 1 then
  begin
    Temp := 850;
  end
  else
  begin
    Temp := InfoTextGetInfoText(InfoTextGetInfoText2(PbSeArea4));
  end;
  case Arg of
    0:
      begin
        InfoTextGetInfoText3 := StriMessGetStriMess(Temp, 3)+' Auto-detection';
      end;
    437:
      begin
        InfoTextGetInfoText3 := '437 United States';
      end;
    850:
      begin
        InfoTextGetInfoText3 := '850 Multilingual - Latin I';
      end;
    857:
      begin
        InfoTextGetInfoText3 := '857 Turkish';
      end;
    860:
      begin
        InfoTextGetInfoText3 := '860 Portuguese';
      end;
    863:
      begin
        InfoTextGetInfoText3 := '863 Canadian-French';
      end;
    865:
      begin
        InfoTextGetInfoText3 := '865 Nordic';
      end;
  end;
end;

{$F+}
function InfoTextGetInfoText4: Byte;
var
  Temp: Byte;
begin
  case PbSeArea53 of
    44, 353:
      begin
        Temp := 2;
      end;
    2, 33:
      begin
        Temp := 4;
      end;
    45:
      begin
        Temp := 5;
      end;
    358:
      begin
        Temp := 6;
      end;
    37, 49:
      begin
        Temp := 7;
      end;
    31:
      begin
        Temp := 8;
      end;
    39:
      begin
        Temp := 9;
      end;
    46:
      begin
        Temp := 12;
      end;
    47:
      begin
        Temp := 13;
      end;
    0:
      begin
        Temp := 14;
      end;
    34:
      begin
        Temp := 15;
      end;
  else
    Temp := 1;
  end;
  InfoTextGetInfoText4 := Temp;
end;

{$F+}
function InfoTextGetInfoText5(Arg: Byte): TStr50;
begin
  case Arg of
    0:
      begin
        InfoTextGetInfoText5 := 'Auto-detection '+InfoTextGetInfoText5(InfoTextGetInfoText4);
      end;
    1:
      begin
        InfoTextGetInfoText5 := 'US';
      end;
    2:
      begin
        InfoTextGetInfoText5 := 'British';
      end;
    3:
      begin
        InfoTextGetInfoText5 := 'Flemish';
      end;
    4:
      begin
        InfoTextGetInfoText5 := 'French-Canadian';
      end;
    5:
      begin
        InfoTextGetInfoText5 := 'Danish';
      end;
    6:
      begin
        InfoTextGetInfoText5 := 'Finnish';
      end;
    7:
      begin
        InfoTextGetInfoText5 := 'German';
      end;
    8:
      begin
        InfoTextGetInfoText5 := 'Dutch';
      end;
    9:
      begin
        InfoTextGetInfoText5 := 'Italian';
      end;
    10:
      begin
        InfoTextGetInfoText5 := 'Swiss French';
      end;
    11:
      begin
        InfoTextGetInfoText5 := 'Swiss German';
      end;
    12:
      begin
        InfoTextGetInfoText5 := 'Swedish';
      end;
    13:
      begin
        InfoTextGetInfoText5 := 'Norwegian';
      end;
    14:
      begin
        InfoTextGetInfoText5 := 'French Belgian';
      end;
    15:
      begin
        InfoTextGetInfoText5 := 'Spanish';
      end;
  end;
end;

{$F+}
procedure ScanInfoText;
begin
  WritArea38Count := 131074;
  if ColoArea36 <> 0 then
  begin
    while WritArea38 < 41 do
    begin
      ColoSeleUpdateColoSele12(CentreCol - WritArea38, (ScreenRows - 1) shr 1 - SetuArea9, CentreCol + WritArea38, (
  ScreenRows - 1) shr 1 + SetuArea9 + 1, Random(16), 219);
      Inc(WritArea38, 2);
      Inc(SetuArea9);
      if (ScreenRows - 1) shr 1 < SetuArea9 then                      { Allow for the current screen height. }
      begin
        SetuArea9 := (ScreenRows - 1) shr 1;
      end;
      WaitMillis(1);
    end;
  end;
end;

{$F+}
procedure InfoTextUpdateInfoText7;
var
  Temp: TByteArray2;
  Value: Byte;
  Total: Byte;
  Value2: Byte absolute Temp;
  Temp2: TItems absolute Total;
begin
  Total := 250;
  Value := 250;
  Value2 := 46;
  ColoSeleUpdateColoSele22;
  ScanInfoText;
  CostArea99 := 14;
  ColoSeleUpdateColoSele2;
  RandSeed := 100;
  for WritArea38 := 1 to (ScreenRows - 1) shl 3 do                    { Allow for the current screen height. }
  begin
    SetuArea9 := StriMessGetStriMess41(3);
    if SetuArea9 < 2 then
    begin
      CostArea99 := 7;
    end
    else
    begin
      CostArea99 := 15;
    end;
    ColoSeleUpdateColoSele14(StriMessGetStriMess41(ScreenCols) + 1, StriMessGetStriMess41(ScreenRows) + 1, Chr(
  Temp2[StriMessGetStriMess41(3)]));
  end;
  UpdateDosUti20(ScreenRows - 7);
  if ColoArea = 0 then
  begin
    ColoSeleUpdateColoSele10(1, 1, ScreenCols, ScreenRows, 7);
  end;
  ColoSeleUpdateColoSele26(CentreCol - 20, 4, CentreCol + 19, 12, InfoArea7, 3, 1);
  CostArea99 := InfoArea8;
  ColoSeleUpdateColoSele14(CentreCol - 13, 6, StriMessGetStriMess37(('oV'#146#215#248'7@'#195#159#163'w'#185#9+
#211'~[em'#240';'#218#152'!'#151#128'z'), 98190, -1161921180));
  ColoSeleUpdateColoSele14(CentreCol - 4, 8, StriMessGetStriMess37(#159'W'#130#148#154'*F'#240, 85010, -1161940970));
  ColoSeleUpdateColoSele14(CentreCol - 15, 10, StriMessGetStriMess37((#219#246#196#238'e'#11'!H'#176'q>'#222#177#155'^'+
#132'='#0'@ Gy'#246#6'G $'#157#216#181), 42705, -1161922881));
  UpdateDosUti28(100);
  CostArea99 := 7;
  ColoSeleUpdateColoSele2;
end;

{$F+}
procedure InfoTextUpdateInfoText8(Arg: Byte);
var
  Total: Longint;
  Value3: Byte;
  Temp3: TByteArray3;
  Value4: Byte;
  Temp4: TByteArray187;
  Temp5: TByteArray6;
  Value5: Byte;
  Temp6: TByteArray149;
  Temp7: TFile;
  Total2: Longint;
  Temp8: TByteArray6;
  Temp9: TByteArray4;
  Temp10: TByteArray8;
  Temp11: TByteArray620;
  Temp12: TStr101;
  Temp13: TByteArray176;
  Temp14: TByteArray6;
  Temp15: TByteArray80;
  Temp16: TFile;
  Total3: Longint;
  Value6: Byte;
  Temp17: TByteArray3;
  Value7: Byte;
  Temp18: TByteArray247;
  Temp19: TFile;
  Temp20: TStr51;
  Temp21: TStr51;
  Temp22: TStr51;
  Value8: Byte;
  Temp23: TFileB absolute Temp16;
  Value9: Byte absolute Temp15;
  Temp24: TFields6 absolute Temp8;
  Value10: Byte absolute Temp14;
  Value11: Byte absolute Temp8;
  Value12: Byte absolute Temp9;
  Value13: Byte absolute Temp13;
  Value14: Byte absolute Temp10;
  Temp25: TFields6 absolute Temp9;
  Temp26: TFileB absolute Temp19;
  Value15: Byte absolute Temp18;
  Temp27: TFields7 absolute Temp18;
  Total4: Longint absolute Temp17;
  Temp28: TFields8 absolute Temp18;
  Temp29: TFields9 absolute Temp18;
  Value16: Byte absolute Temp22;
  Temp30: TStr50 absolute Temp20;
  Temp31: TFields10 absolute Temp13;
  Value17: Byte absolute Temp20;
  Temp32: TItems absolute Temp20;
  Temp33: TStr50 absolute Temp21;
  Temp34: TStr50 absolute Temp22;
  TextBuf: String absolute Temp11;
  Temp35: TFields11 absolute Temp11;
  Temp36: TFileB absolute Temp7;
  Value18: Byte absolute Temp6;
  Total5: Longint absolute Temp3;
  Num: Word absolute Temp4;
  Temp37: TFields12 absolute Temp6;
  Temp38: TFields13 absolute Temp6;
  {$F+}
  function InfoTextSetReset(InnerArg: String): String;
  var
    Value19: Byte absolute InnerArg;
  begin
    InfoTextSetReset := StriMessGetStriMess21(InnerArg, 11 - (Value19 + 1) shr 1);
  end;

begin
  if InfoArea10 = 1 then
  begin
    ClosArea71 := 113;
  end
  else
  begin
    ClosArea71 := 112;
  end;
  CostArea99 := 7;
  ColoSeleUpdateColoSele2;
  ColoSeleUpdateColoSele12(1, 5, ScreenCols, ScreenRows - 2, 7, InfoArea18);
  if (Arg <> 0) and (SetuArea7 = 187) then
  begin
    WritArea38 := ScreenCols - 48;                                    { Allow for the width of the current screen. }
    ColoSeleUpdateColoSele26(WritArea38Value, 6, ScreenCols - 1, 11, CostArea20, 3, 1);
    if InfoArea6<>'y' then
    begin
      ColoSeleUpdateColoSele16(WritArea38 + 31, 6, HostArea15, Chr(ModeArea6)+StriMessGetStriMess37(
  #9']'#131#178#151']+'#25#199#29'Y'#205'%/', 13623,
-1161949350)+Chr(ModeArea5));
      ColoSeleUpdateColoSele9(WritArea38 + 31, 6, CostArea20);
      ColoSeleUpdateColoSele9(WritArea38 + 46, 6, CostArea20);
    end
    else
    begin
      ColoSeleUpdateColoSele16(WritArea38 + 25, 6, HostArea15, Chr(ModeArea6)+StriMessGetStriMess37(
#235#135#189#145#180#247#175#240#25#135#221#190'~Ao'#198'Q3'#193'n', 33453, -1161946011)+Chr(ModeArea5));
      ColoSeleUpdateColoSele9(WritArea38 + 25, 6, CostArea20);
      ColoSeleUpdateColoSele9(WritArea38 + 46, 6, CostArea20);
    end;
    if SetuArea75 <> 0 then
    begin
      CostArea99 := CostArea21;
    end
    else
    begin
      CostArea99 := 8;
    end;
    ColoSeleUpdateColoSele14(WritArea38 + 1, 7, ' '+StriMessClearStriMess(StriMessGetStriMess9(StriMessGetStriMess17(Copy(
  StartupGetStartup2(1, 0), 1, 44)), 22), 45));
    ColoSeleUpdateColoSele14(WritArea38 + 1, 8, ' '+StriMessClearStriMess(StriMessGetStriMess9(StriMessGetStriMess17(Copy(
  StartupGetStartup2(2, 0), 1, 44)), 22), 45));
    ColoSeleUpdateColoSele14(WritArea38 + 1, 9, ' '+StriMessClearStriMess(StriMessGetStriMess9(StriMessGetStriMess17(Copy(
  StartupGetStartup2(3, 0), 1, 44)), 22), 45));
    ColoSeleUpdateColoSele14(WritArea38 + 1, 10, ' '+StriMessClearStriMess(StriMessGetStriMess9(StriMessGetStriMess17(
  Copy(StartupGetStartup2(4, 0), 1, 44)), 22), 45));
  end;
  CostArea99 := 7;
  if DownArea6Value = 0 then
  begin
    DownArea51 := #219#219#219#219#176;
    ClosArea146View := '   '#219#176;
    PbSeArea412 := ' '#219#219#219#176;
    PbSeArea413 := '   '#219#176;
    PbSeArea414 := #219#219#219#219#176;
    WritArea41 := 99;
    for SetuArea9Index := 1 to 5 do
    begin
      for WritArea38 := 1 to InfoArea19View[SetuArea9].v do
      begin
        WritArea41 := InfoArea19View3[SetuArea9][WritArea38] + WritArea41;
      end;
    end;
    if WritArea41<>4050 then
    begin
      ReadTimeTermKeys;
    end;
    if SetuArea7 = 187 then
    begin
      DownArea21Word := ScreenCols - 11;                              { Allow for the width of the current screen. }
    end
    else
    begin
      DownArea21Word := ScreenCols - 6;
    end;
    for WritArea38Index := 1 to 5 do
    begin
      ColoSeleUpdateColoSele14(DownArea21Value, ScreenRows - 8 + WritArea38, StriMessGetStriMess13(
  InfoArea19View2[WritArea38], [32], InfoArea18));
    end;
    if SetuArea7 = 187 then
    begin
      DownArea51 := #219#219#219#219#176;
      ClosArea146View := #219#176' '#219#176;
      PbSeArea412 := #219#219#219#219#176;
      PbSeArea413 := #219#176;
      PbSeArea414 := #219#176;
      WritArea41 := 1265;
      for SetuArea9Index := 1 to 5 do
      begin
        for WritArea38 := 1 to InfoArea19View[SetuArea9].v do
        begin
          WritArea41 := InfoArea19View3[SetuArea9][WritArea38] + WritArea41;
        end;
      end;
      if WritArea41<>4981 then
      begin
        ReadTimeTermKeys;
      end;
      for WritArea38Index := 1 to 5 do
      begin
        ColoSeleUpdateColoSele14(ScreenCols - 5, ScreenRows - 8 + WritArea38, StriMessGetStriMess13(
  InfoArea19View2[WritArea38], [32], InfoArea18));
      end;
    end
    else if Arg <> 0 then
    begin
      { Associate the file with its DOS name. }
      Assign(Temp16, PhonArea17+StriMessGetStriMess37(#182#217#190, 15300, -1161944563));
      Reset(Temp16, 1001);
      Read(Temp23, Value9);
      Close(Temp16);
      RandSeed := Temp24.v;
      for WritArea38 := Ofs(Value10) to Ofs(Value11) do
      begin
        Mem[SSeg: WritArea38] := Mem[SSeg: WritArea38] xor Random(256);
      end;
      Total2 := -1;
      for WritArea38 := Ofs(Value10) to Ofs(Value12) do
      begin
        Total2 := UpdateCrc32(Mem[SSeg: WritArea38], Total2);
      end;
      { Check the file operation. }
      if (IOResult = 0) and (Value13 = 0) and (Value14 = 0) and (Total2=Temp25.v) then
      begin
        Assign(Temp19, PhonArea17+StriMessGetStriMess37(#220'j'#31, 21005, -1161944160));
        Reset(Temp19, 256);
        Read(Temp26, Value15);
        Close(Temp19);
        KeysArea22 := IOResult;
        if KeysArea22 = 0 then
        begin
          RandSeed := Total3;
          for WritArea38 := Ofs(Temp27.v) to Ofs(Value6) do
          begin
            Mem[SSeg: WritArea38] := Mem[SSeg: WritArea38] xor Random(256);
          end;
          Total2 := -1;
          for WritArea38 := Ofs(Temp27.v) to Ofs(Value7) do
          begin
            Total2 := UpdateCrc32(Mem[SSeg: WritArea38], Total2);
          end;
          { Locate the text in the string. }
          if (Total2<>Total4) or (Pos(StriMessGetStriMess17(Temp28.v), KeysArea4) = 0) then
          begin
            KeysArea22 := 1;
          end;
        end;
        if KeysArea22 = 0 then
        begin
          ColoSeleUpdateColoSele12(2, ScreenRows - 19, 25, ScreenRows - 3, 112, 32);
          LogCArea2Text := ClearStriMess(InfoArea, 22);
          ColoSeleUpdateColoSele14(3, ScreenRows - 19, LogCArea2Text);
          ColoSeleUpdateColoSele14(3, ScreenRows - 13, LogCArea2Text);
          ColoSeleUpdateColoSele14(7, ScreenRows - 17, StriMessGetStriMess37(
  #225#146#149#27#138')Y'#191#147#21#19#23'z'#13, 92250, -1161951712));
          ColoSeleUpdateColoSele14(3, ScreenRows - 15, InfoTextSetReset(Temp29.v));
        end
        else
        begin
          ColoSeleUpdateColoSele12(2, ScreenRows - 11, 25, ScreenRows - 3, 112, 32);
        end;
        ColoSeleUpdateColoSele14(3, ScreenRows - 11, StriMessGetStriMess37((#188'e'#182'['#144#162#181'l'#226'0'#181+
#239#190#211#240#171#141'~'#2#15#238#143), 34089, -1161928567));
        Value16 := 0;
        Temp30 := Temp31.v;
        if Value17 > 22 then
        begin
          Value8 := 22;
          while (Value8 > 1) and (Temp32[Value8] <> 32) do
          begin
            Dec(Value8);
          end;
          Temp33 := Copy(Temp20, Value8 + 1, 22);                     { Extract the required part of the string. }
          Delete(Temp20, Value8, 50);
          Temp34 := Temp12;
        end
        else
        begin
          Temp33 := Temp12;
        end;
        ColoSeleUpdateColoSele14(3, ScreenRows - 9, InfoTextSetReset(Temp20));
        ColoSeleUpdateColoSele14(3, ScreenRows - 8, InfoTextSetReset(Temp21));
        ColoSeleUpdateColoSele14(3, ScreenRows - 7, InfoTextSetReset(Temp22));
        Value16 := 0;
        Temp30 := TextBuf;
        if Value17 > 22 then
        begin
          Value8 := 22;
          while (Value8 > 1) and (Temp32[Value8] <> 32) do
          begin
            Dec(Value8);
          end;
          Temp33 := Copy(Temp20, Value8 + 1, 22);                     { Extract the required part of the string. }
          Delete(Temp20, Value8, 50);
          Temp34 := Temp35.v;
        end
        else
        begin
          Temp33 := Temp35.v;
        end;
        ColoSeleUpdateColoSele14(3, ScreenRows - 5, InfoTextSetReset(Temp20));
        ColoSeleUpdateColoSele14(3, ScreenRows - 4, InfoTextSetReset(Temp21));
        ColoSeleUpdateColoSele14(3, ScreenRows - 3, InfoTextSetReset(Temp22));
      end;
    end;
  end
  else if DownArea6Value = 1 then
  begin
    DownArea51 := (#219#219#176'   '#219#219#176' '#219+#219#219#219#219#219#176' '#219#219#219#219#176);
    ClosArea146View := #219#219#176'   '#219#219#176'   '#219#219#176'   '#219#219#176;
    PbSeArea412 := #219#219#176'   '#219#219#176'   '#219#219#176'   '#219#219#219#176;
    PbSeArea413 := #219#219#176'   '#219#219#176'   '#219#219#176'   '#219#219#176;
    PbSeArea414 := (#219#219#219#219#176' '#219#219#176'  '+' '#219#219#176'   '#219#219#219#219#176);
    WritArea41 := 9494;
    for SetuArea9Index := 1 to 5 do
    begin
      for WritArea38 := 1 to InfoArea19View[SetuArea9].v do
      begin
        WritArea41 := InfoArea19View3[SetuArea9][WritArea38] + WritArea41;
      end;
    end;
    if WritArea41<>25431 then
    begin
      ReadTimeTermKeys;
    end;
    for WritArea38Index := 1 to 5 do
    begin
      ColoSeleUpdateColoSele14(ScreenCols - 23, ScreenRows - 8 + WritArea38, StriMessGetStriMess13(
  InfoArea19View2[WritArea38], [32], InfoArea18));
    end;
    ColoSeleUpdateColoSele12(2, ScreenRows - 11, 25, ScreenRows - 3, 112, 32);
    ColoSeleUpdateColoSele14(7, ScreenRows - 11, StriMessGetStriMess37(#156#12#225#234#127#173#137#227#167#153#237'!2A',
  32703, -1161951712));
    { Associate the file with its DOS name. }
    Assign(Temp7, PhonArea17+StriMessGetStriMess37(#216'{Y', 41383, -1161942008));
    Reset(Temp7, 352);
    KeysArea22 := IOResult;
    if KeysArea22 = 0 then
    begin
      Read(Temp36, Value18);
      Read(Temp36, Value18);
      Close(Temp7);
      KeysArea22 := IOResult;
      if KeysArea22 = 0 then
      begin
        RandSeed := Total;
        for WritArea38 := Ofs(Value5) to Ofs(Value3) do
        begin
          Mem[SSeg: WritArea38] := Mem[SSeg: WritArea38] xor StriMessGetStriMess41(256);
        end;
        Total2 := -1;
        for WritArea38 := Ofs(Value5) to Ofs(Value4) do
        begin
          Total2 := UpdateCrc32(Mem[SSeg: WritArea38], Total2);
        end;
        if (Total2<>Total5) or (PhonArea15Word <> Num) then
        begin
          KeysArea22 := 1;
        end
        else
        begin
          for WritArea38Index := 1 to 7 do
          begin
            ColoSeleUpdateColoSele14(11 - (Temp37.v[WritArea38].v + 1) shr 1 + 3, ScreenRows - 10 + WritArea38,
Temp38.v[WritArea38]);
          end;
        end;
      end;
    end;
    if KeysArea22 <> 0 then
    begin
      CostArea99 := 7;
      ClearWindow;
      {$I+}WriteLn(StriMessGetStriMess37((#133#244'A'#28'}'#24'Kt'#223'\'#208'^'#161'<4'+
'V'#129#0#224#130#9#156'+'#251#243't'#214'=]'#1+#193'Hi'#239#245'b'#152'-'#226'5Mg'#139#186'\'+
#185#210'/'#15#191#242'F'#240#173'8'#248#3'N'#136'$'#197), 92674, -1161913349));
      ColoSeleUpdateColoSele21;
      Halt;
    end;
    CostArea99 := 7;
  end
  else if DownArea6Value = 2 then
  begin
    DownArea51 := #219#219#219#219#176' '#219#176'  '#219#176#219#176' '#219#219#219#176;
    ClosArea146View := #219#219#176#219#176' '#219#176'  '#219#176#219#176' '#219#176'  ';
    PbSeArea412 := #219#219#219#219#176' '#219#176'  '#219#176#219#176' '#219#219#219#176;
    PbSeArea413 := #219#219#176'   '#219#176'  '#219#176#219#176'   '#219#176;
    PbSeArea414 := #219#219#176'   '#219#219#176' '#219#219#219#176' '#219#219#219#176;
    WritArea41 := 3476;
    for SetuArea9Index := 1 to 5 do
    begin
      for WritArea38 := 1 to InfoArea19View[SetuArea9].v do
      begin
        WritArea41 := InfoArea19View3[SetuArea9][WritArea38] + WritArea41;
      end;
    end;
    if WritArea41<>18157 then
    begin
      ReadTimeTermKeys;
    end;
    for WritArea38Index := 1 to 5 do
    begin
      ColoSeleUpdateColoSele14(ScreenCols - 19, ScreenRows - 8 + WritArea38, StriMessGetStriMess13(
  InfoArea19View2[WritArea38], [32], InfoArea18));
    end;
  end
  else
  begin
    Halt;
  end;
  CostArea99 := InfoArea10;
  ColoSeleUpdateColoSele13(1, ScreenRows - 1, InfoArea, ScreenCols);
  if InfoArea10 < 6 then
  begin
    ColoSeleUpdateColoSele17(1, ScreenRows - 1, '^'+StriMessGetStriMess2(InfoArea10 + 10)+Chr(InfoArea)+'^'+
  StriMessGetStriMess2(InfoArea10 + 2)+Chr(InfoArea)+'^'+StriMessGetStriMess2(
InfoArea10 + 8)+Chr(InfoArea));
    ColoSeleUpdateColoSele17(ScreenCols - 2, ScreenRows - 1, '^'+StriMessGetStriMess2(InfoArea10 + 8)+Chr(InfoArea)+'^'+
  StriMessGetStriMess2(InfoArea10 + 2)+Chr(InfoArea)+'^'+
StriMessGetStriMess2(InfoArea10 + 10)+Chr(InfoArea));
  end;
  ColoSeleUpdateColoSele26(1, 1, ScreenCols, 4, ClosArea71, 6, 1);
  CostArea99 := ClosArea71;
  if SetuArea7 = 187 then
  begin
    LogCArea2Text := StriMessGetStriMess37('s4'#176#172#182'>'#230'['#196#9'V'#16, 43985, -1161939719)+' ';
  end
  else if DownArea6Value = 1 then
  begin
    LogCArea2Text := StriMessGetStriMess37(#146#11'>'#11, 95323, -1161945068)+' ';
  end
  else if DownArea6Value = 2 then
  begin
    LogCArea2Text := StriMessGetStriMess37(#8'wx'#16#161, 82110, -1161944792)+' ';
  end
  else
  begin
    LogCArea2 := 0;
  end;
  LogCArea2Text := StriMessGetStriMess37('s'#16#166'8]'#163#196'@'#156#203, 80030, -1161937537)+LogCArea2Text+
  StriMessGetStriMess37((
#196#206#146'<'#1#213'Br'#212#199'2'#248'6P'#21'm'#199'"'#227+
#254'M8'#29#153#159#193#179'u}'#249#197#176'l'#225#19'.'#180#142#134), 40952, -1161931107)+PhonArea14;
  ColoSeleUpdateColoSele14(CentreCol - LogCArea2 shr 1 + 1, 2, LogCArea2Text);
  ColoSeleUpdateColoSele14(CentreCol - 35, 3, StriMessGetStriMess37((
  #16#27#184'e'#179#167'&'#175'/'#197#201#243'w>'#167#234'<'#224+
' '#172#224#232'v'#228#8#162'&'#167#152#16'D'#147#128#232#137#223+#253#146'5k>'''#165'c"WWs'#201'GL'#247#231#222+
#181'6'#30'5'#215#30#177'@'#23#139#8'g'#214#132#169#252'w'#250), 49492, -1161889263));
end;

{$F+}
procedure DispatchInfoText2(Arg: Byte);
var
  Value20: Byte;
  Temp: TByteArray1;
begin
  Value20 := 0;
  case Arg of
    1:
      begin
        InfoArea7 := 25;
        InfoArea8 := 23;
        ScrArea30 := 30;
        WritArea97 := 23;
        InfoArea9 := 31;
        CostArea20 := 11;
        InfoArea10 := 1;
        HostArea15 := 30;
        CostArea21 := 7;
        CostArea22 := 3;
        ModeArea44 := 14;
        SetuArea17 := 11;
        CostArea23 := 113;
        InfoArea11 := 23;
        InfoArea12 := 7;
        InfoArea13 := 79;
        InfoArea14 := 48;
        InfoArea15 := 59;
        InfoArea16 := 113;
        InfoArea17 := 112;
      end;
    2:
      begin
        InfoArea7 := 48;
        InfoArea8 := 59;
        ScrArea30 := 62;
        WritArea97 := 48;
        InfoArea9 := 62;
        CostArea20 := 10;
        InfoArea10 := 4;
        HostArea15 := 30;
        CostArea21 := 7;
        CostArea22 := 3;
        ModeArea44 := 14;
        SetuArea17 := 11;
        CostArea23 := 112;
        InfoArea11 := 3;
        InfoArea12 := 48;
        InfoArea13 := 32;
        InfoArea14 := 48;
        InfoArea15 := 59;
        InfoArea16 := 112;
        InfoArea17 := 48;
      end;
    3:
      begin
        InfoArea7 := 59;
        InfoArea8 := 62;
        ScrArea30 := 63;
        WritArea97 := 112;
        InfoArea9 := 127;
        CostArea20 := 48;
        InfoArea10 := 59;
        HostArea15 := 62;
        CostArea21 := 63;
        CostArea22 := 59;
        ModeArea44 := 62;
        SetuArea17 := 14;
        CostArea23 := 112;
        InfoArea11 := 27;
        InfoArea12 := 7;
        InfoArea13 := 112;
        InfoArea14 := 27;
        InfoArea15 := 30;
        InfoArea16 := 14;
        InfoArea17 := 2;
      end;
    4:
      begin
        InfoArea7 := 25;
        InfoArea8 := 30;
        ScrArea30 := 31;
        WritArea97 := 23;
        InfoArea9 := 31;
        CostArea20 := 30;
        InfoArea10 := 27;
        HostArea15 := 30;
        CostArea21 := 31;
        CostArea22 := 27;
        ModeArea44 := 30;
        SetuArea17 := 31;
        CostArea23 := 113;
        InfoArea11 := 7;
        InfoArea12 := 112;
        InfoArea13 := 48;
        InfoArea14 := 48;
        InfoArea15 := 62;
        InfoArea16 := 79;
        InfoArea17 := 23;
      end;
    5:
      begin
        InfoArea7 := 25;
        InfoArea8 := 30;
        ScrArea30 := 23;
        WritArea97 := 78;
        InfoArea9 := 79;
        CostArea20 := 31;
        InfoArea10 := 27;
        HostArea15 := 31;
        CostArea21 := 30;
        CostArea22 := 31;
        ModeArea44 := 31;
        SetuArea17 := 31;
        CostArea23 := 79;
        InfoArea11 := 31;
        InfoArea12 := 30;
        InfoArea13 := 79;
        InfoArea14 := 30;
        InfoArea15 := 31;
        InfoArea16 := 79;
        InfoArea17 := 23;
      end;
    6:
      begin
        InfoArea7 := 112;
        InfoArea8 := 127;
        ScrArea30 := 116;
        WritArea97 := 48;
        InfoArea9 := 79;
        CostArea20 := 112;
        InfoArea10 := 123;
        HostArea15 := 15;
        CostArea21 := 112;
        CostArea22 := 127;
        ModeArea44 := 116;
        SetuArea17 := 15;
        CostArea23 := 15;
        InfoArea11 := 23;
        InfoArea12 := 30;
        InfoArea13 := 15;
        InfoArea14 := 112;
        InfoArea15 := 113;
        InfoArea16 := 79;
        InfoArea17 := 23;
      end;
    7:
      begin
        InfoArea7 := 7;
        InfoArea8 := 15;
        ScrArea30 := 7;
        WritArea97 := 112;
        InfoArea9 := 15;
        CostArea20 := 15;
        InfoArea10 := 7;
        HostArea15 := 112;
        CostArea21 := 7;
        CostArea22 := 15;
        ModeArea44 := 112;
        SetuArea17 := 112;
        CostArea23 := 112;
        InfoArea11 := 7;
        InfoArea12 := 15;
        InfoArea13 := 112;
        InfoArea14 := 112;
        InfoArea15 := 15;
        InfoArea16 := 15;
        InfoArea17 := 112;
      end;
    8:
      begin
        InfoArea7 := 112;
        InfoArea8 := 127;
        ScrArea30 := 112;
        WritArea97 := 112;
        InfoArea9 := 127;
        CostArea20 := 112;
        InfoArea10 := 112;
        HostArea15 := 15;
        CostArea21 := 112;
        CostArea22 := 127;
        ModeArea44 := 127;
        SetuArea17 := 112;
        CostArea23 := 15;
        InfoArea11 := 7;
        InfoArea12 := 15;
        InfoArea13 := 112;
        InfoArea14 := 112;
        InfoArea15 := 127;
        InfoArea16 := 15;
        InfoArea17 := 112;
      end;
    9:
      begin
        InfoArea7 := 93;
        InfoArea8 := 94;
        ScrArea30 := 95;
        WritArea97 := 76;
        InfoArea9 := 78;
        CostArea20 := 42;
        InfoArea10 := 8;
        HostArea15 := 47;
        CostArea21 := 32;
        CostArea22 := 42;
        ModeArea44 := 46;
        SetuArea17 := 11;
        CostArea23 := 79;
        InfoArea11 := 112;
        InfoArea12 := 7;
        InfoArea13 := 48;
        InfoArea14 := 19;
        InfoArea15 := 27;
        InfoArea16 := 46;
        InfoArea17 := 71;
      end;
    10:
      begin
        InfoArea7 := 80;
        InfoArea8 := 93;
        ScrArea30 := 95;
        WritArea97 := 93;
        InfoArea9 := 94;
        CostArea20 := 87;
        InfoArea10 := 8;
        HostArea15 := 92;
        CostArea21 := 80;
        CostArea22 := 94;
        ModeArea44 := 92;
        SetuArea17 := 80;
        CostArea23 := 71;
        InfoArea11 := 87;
        InfoArea12 := 80;
        InfoArea13 := 71;
        InfoArea14 := 93;
        InfoArea15 := 92;
        InfoArea16 := 92;
        InfoArea17 := 93;
      end;
    11:
      begin
        Value20 := 1;
        InfoArea7 := 176;
        InfoArea8 := 185;
        ScrArea30 := 177;
        WritArea97 := 159;
        InfoArea9 := 155;
        CostArea20 := 155;
        InfoArea10 := 1;
        HostArea15 := 155;
        CostArea21 := 159;
        CostArea22 := 155;
        ModeArea44 := 158;
        SetuArea17 := 11;
        CostArea23 := 207;
        InfoArea11 := 159;
        InfoArea12 := 240;
        InfoArea13 := 224;
        InfoArea14 := 135;
        InfoArea15 := 142;
        InfoArea16 := 113;
        InfoArea17 := 112;
      end;
    12:
      begin
        Value20 := 1;
        InfoArea7 := 241;
        InfoArea8 := 240;
        ScrArea30 := 252;
        WritArea97 := 159;
        InfoArea9 := 155;
        CostArea20 := 185;
        InfoArea10 := 1;
        HostArea15 := 185;
        CostArea21 := 176;
        CostArea22 := 188;
        ModeArea44 := 185;
        SetuArea17 := 11;
        CostArea23 := 159;
        InfoArea11 := 159;
        InfoArea12 := 240;
        InfoArea13 := 224;
        InfoArea14 := 135;
        InfoArea15 := 142;
        InfoArea16 := 135;
        InfoArea17 := 143;
      end;
    13:
      begin
        Value20 := 1;
        InfoArea7 := 241;
        InfoArea8 := 240;
        ScrArea30 := 252;
        WritArea97 := 241;
        InfoArea9 := 252;
        CostArea20 := 135;
        InfoArea10 := 1;
        HostArea15 := 142;
        CostArea21 := 135;
        CostArea22 := 143;
        ModeArea44 := 142;
        SetuArea17 := 11;
        CostArea23 := 159;
        InfoArea11 := 139;
        InfoArea12 := 240;
        InfoArea13 := 159;
        InfoArea14 := 135;
        InfoArea15 := 142;
        InfoArea16 := 159;
        InfoArea17 := 176;
      end;
    14:
      begin
        InfoArea7 := 7;
        InfoArea8 := 7;
        ScrArea30 := 15;
        WritArea97 := 112;
        InfoArea9 := 112;
        CostArea20 := 7;
        InfoArea10 := 7;
        HostArea15 := 112;
        CostArea21 := 7;
        CostArea22 := 7;
        ModeArea44 := 7;
        SetuArea17 := 112;
        CostArea23 := 15;
        InfoArea11 := 7;
        InfoArea12 := 15;
        InfoArea13 := 112;
        InfoArea14 := 112;
        InfoArea15 := 112;
        InfoArea16 := 15;
        InfoArea17 := 7;
      end;
  end;
  HostArea27 := Value20;
end;

{$F+}
procedure InfoTextUpdateInfoText10;
var
  Dispatch19: TStr79;
  Temp39: TStr79;
  Value21: Byte;
  Value22: Byte;
  Temp40: Boolean absolute Value22;
  Temp41: Boolean absolute Value21;
  Value23: Byte absolute Dispatch19;
  Value24: Byte absolute Temp39;
  {$F+}
  procedure InfoTextUpdateInfoText9;
  begin
    if Value22 <> 0 then
    begin
      if SetuArea9 shl 4 + WritArea38 = WritArea120View[SetuArea9 shl 4 + WritArea38] then
      begin
        CostArea99 := CostArea22;
      end
      else
      begin
        CostArea99 := CostArea21;
      end;
      if Value21 <> 0 then
      begin
        ColoSeleUpdateColoSele14(WritArea38 shl 2 + 2, SetuArea9 + 4, ' '+Chr(WritArea120View[SetuArea9 shl 4 +
  WritArea38])+' ');
      end
      else
      begin
        ColoSeleUpdateColoSele14(WritArea38 shl 2 + 2, SetuArea9 + 4, StriMessGetStriMess(WritArea120View[SetuArea9 shl 4
  + WritArea38], 3)+' ');
      end;
    end
    else
    begin
      if SetuArea9 shl 4 + WritArea38 = WritArea121View[SetuArea9 shl 4 + WritArea38] then
      begin
        CostArea99 := CostArea22;
      end
      else
      begin
        CostArea99 := CostArea21;
      end;
      if Value21 <> 0 then
      begin
        ColoSeleUpdateColoSele14(WritArea38 shl 2 + 2, SetuArea9 + 4, ' '+Chr(WritArea121View[SetuArea9 shl 4 +
  WritArea38])+' ');
      end
      else
      begin
        ColoSeleUpdateColoSele14(WritArea38 shl 2 + 2, SetuArea9 + 4, StriMessGetStriMess(WritArea121View[SetuArea9 shl 4
  + WritArea38], 3)+' ');
      end;
    end;
  end;

  {$F+}
  procedure UpdateTable;
  begin
    CostArea99 := CostArea22;
    ColoSeleUpdateColoSele14(13, 1, StriMessClearStriMess(InfoArea5, 8));
    CostArea99 := CostArea22;
    ColoSeleUpdateColoSele14(13, 1, StriMessClearStriMess(InfoArea5, 8));
    ColoSeleUpdateColoSele14(13, 2, StriMessClearStriMess(InfoArea2, 53));
    CostArea99 := ModeArea44;
    if Value22 <> 0 then
    begin
      ColoSeleUpdateColoSele14(47, 3, '( Incoming table )');
    end
    else
    begin
      ColoSeleUpdateColoSele14(47, 3, '( Outgoing table )');
    end;
    for SetuArea9Index := 0 to 15 do
    begin
      for WritArea38Index := 0 to 15 do
      begin
        InfoTextUpdateInfoText9;
      end;
    end;
  end;

  {$F+}
  procedure InfoTextWriteFile;
  var
    Num2: Word;
    Num3: Word;
  begin
    if (TermKeysGetTermKeys18(Value23, ' File to convert ', 0) <> 0) and (TermScrGetTermScr(Value23, 46, 1, 1) <> 0) and (
  TermKeysGetTermKeys18(Value24,
' Output to which file ', 0) <> 0) then
    begin
      Assign(ImpoArea17, Dispatch19);                                 { Associate the file with its DOS name. }
      {$I-}Reset(ImpoArea17, 1);
      if IOResult = 0 then
      begin
        Assign(ClosArea145, Temp39);
        Rewrite(ClosArea145, 1);
        if IOResult = 0 then
        begin
          repeat
            BlockRead(ImpoArea17, SetuArea110Value, 4096, Num2);
            if Value22 <> 0 then
            begin
              for WritArea38 := 1 to Num2 do
              begin
                StarArea15View[WritArea38] := WritArea120View[StarArea15View[WritArea38]];
              end;
            end
            else
            begin
              for WritArea38 := 1 to Num2 do
              begin
                StarArea15View[WritArea38] := WritArea121View[StarArea15View[WritArea38]];
              end;
            end;
            { Write the buffered data. }
            BlockWrite(ClosArea145, SetuArea110Value, Num2, Num3);
          until (Num2 = 0) or (Num3 <> Num2);
          Close(ClosArea145);
          TermKeysUpdateTermKeys8('Done', 1);
        end
        else
        begin
          TermKeysUpdateTermKeys8('Could not write to file', 1);
        end;
        Close(ImpoArea17);
      end
      else
      begin
        TermKeysUpdateTermKeys8('Could not open file', 1);
      end;
    end;
  end;

begin
  Value22 := 1;
  Value21 := 1;
  Dispatch19 := FidoArea6;
  Temp39 := 'XLATE.TXT';
  WriteMemory(CentreCol - 33, 1, CentreCol + 34, 24, CostArea20, CostArea21, 3, 0, HostArea15, ' Translation editor ');
  ColoSeleUpdateColoSele22;
  UpdateTable;
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 1, 'Filename :');
  ColoSeleUpdateColoSele14(2, 2, 'Comment  :');
  ColoSeleUpdateColoSele14(21, 1, '.XLT');
  ColoSeleUpdateColoSele9(2, 2, ModeArea44);
  ColoSeleUpdateColoSele14(4, 21, 'R Reset  L Load  S Save  T Incoming/outgoing  U ASCII/Value');
  ColoSeleUpdateColoSele9(4, 21, ModeArea44);
  ColoSeleUpdateColoSele9(13, 21, ModeArea44);
  ColoSeleUpdateColoSele9(21, 21, ModeArea44);
  ColoSeleUpdateColoSele9(29, 21, ModeArea44);
  ColoSeleUpdateColoSele9(50, 21, ModeArea44);
  ColoSeleUpdateColoSele14(17, 22, 'X Translate a file using this table');
  ColoSeleUpdateColoSele9(17, 22, ModeArea44);
  DosUti26UpdateDosUti2611('TERMINAT.HLP', '^hAlt-W^n');
  repeat
    CostArea99 := ModeArea44;
    if Value21 <> 0 then
    begin
      ColoSeleUpdateColoSele14(2, 3, '('+StriMessGetStriMess(InfoArea4Index shl 4 + InfoArea3Index, 3)+')');
    end
    else
    begin
      ColoSeleUpdateColoSele14(2, 3, '( '+Chr(InfoArea4Word shl 4 + InfoArea3)+' )');
    end;
    for DownArea21Index := 0 to 2 do
    begin
      ColoSeleUpdateColoSele9(Word(Longint(InfoArea3Index shl 2 + 2) + DownArea21Word), InfoArea4Word + 4, CostArea23);
    end;
    MoveCursor(InfoArea3 shl 2 + 2, InfoArea4Word + 4);               { Position the cursor in the window. }
    if ConnArea <> 0 then
    begin
      MousAsseUpdateMousAsse15(CentreCol - 32, 2, CentreCol + 33, 23);
      UpdateMousAsse;
    end;
    while MousAsseGetMousAsse2 = 0 do
    begin
      if (WritArea98 > 0) and (WritArea98<DosUti28GetDosUti28(6)) then
      begin
        TermScrUpdateTermScr7(1, 1);
      end;
      TimeSlicUpdateTimeSlic;
    end;
    for DownArea21Index := 0 to 2 do
    begin
      ColoSeleUpdateColoSele9(Word(Longint(InfoArea3Index shl 2 + 2) + DownArea21Word), InfoArea4Word + 4, CostArea21);
    end;
    if KeyReady <> 0 then
    begin
      LastKey := GetDosUti27;                                         { Check the keyboard input. }
    end
    else if GetMousAsse <> 0 then
    begin
      LastKey := MousAsseGetMousAsse;
      if LastKey = 60928 then
      begin
        LastKey := 27;
      end
      else if LastKey = 61184 then
      begin
        if (SetuArea16 >= 2) and (EntrArea10 >= 4) and (SetuArea16 <= 64) and (EntrArea10 <= 19) then
        begin
          InfoArea3 := (SetuArea16 - 2) shr 2;
          InfoArea4Word := EntrArea10 - 4;
          LastKey := 13;                                              { Check the keyboard input. }
        end
        else
        begin
          LastKey := StriHelpGetStriHelp10(ColoSeleGetColoSele(SetuArea16, EntrArea10));
          if LastKey = 32 then
          begin
            LastKey := 0;
          end;
        end;
      end;
    end;
    if ConnArea <> 0 then
    begin
      MousAsseUpdateMousAsse;
      MousAsseUpdateMousAsse3;
    end;
    if LastKey <> 27 then                                             { Check the keyboard input. }
    begin
      WritArea38 := InfoArea3;
      SetuArea9 := InfoArea4Word;
      InfoTextUpdateInfoText9;
      case LastKey of
        315:
          begin
            SetupIntlUpdateSetupIntl9;
          end;
        13, 32:
          begin
            if InfoArea3Index >= 8 then
            begin
              DownArea21Word := 2;
            end
            else
            begin
              DownArea21Word := 40;
            end;
            if Value22 <> 0 then
            begin
              SetuArea9 := GetAscii(DownArea21Value, 2, CostArea23, CostArea20, CostArea22, HostArea15,
  WritArea120View[InfoArea4Word shl 4 + InfoArea3], 0);
            end
            else
            begin
              SetuArea9 := GetAscii(DownArea21Value, 2, CostArea23, CostArea20, CostArea21, HostArea15,
  WritArea121View[InfoArea4Word shl 4 + InfoArea3], 0);
            end;
            WritArea38 := InfoArea3;
            SetuArea9 := InfoArea4Word;
            InfoTextUpdateInfoText9;
          end;
        67, 99:
          begin
            SetuArea9 := WritReseGetWritRese2(13, 2, 53, InfoArea2View);
          end;
        76, 108:
          begin
            TermScrWriteClose(InfoArea5Value);
            WritReseReadRead;
            UpdateTable;
          end;
        82, 114:
          begin
            if Value22 <> 0 then
            begin
              for WritArea38Index := 0 to 255 do
              begin
                WritArea120View[WritArea38] := WritArea38Value;
              end;
            end
            else
            begin
              for WritArea38Index := 0 to 255 do
              begin
                WritArea121View[WritArea38] := WritArea38Value;
              end;
            end;
            UpdateTable;
          end;
        83, 115:
          begin
            if TermKeysGetTermKeys18(InfoArea5Value, 'Filename', 2) <> 0 then
            begin
              CostArea99 := CostArea22;
              ColoSeleUpdateColoSele14(13, 1, StriMessClearStriMess(InfoArea5, 8));
              { Associate the file with its DOS name. }
              Assign(ImpoArea17, StriMessGetStriMess38(PbFiArea19+InfoArea5)+'.XLT');
              Rewrite(ImpoArea17, 1);
              if IOResult = 0 then
              begin
                {$I+}BlockWrite(ImpoArea17, InfoArea2Value, 55);
                BlockWrite(ImpoArea17, WritArea120Value, 256);
                BlockWrite(ImpoArea17, WritArea121Value, 256);
                LogCArea2Text := StriMessClearStriMess('', 33);
                BlockWrite(ImpoArea17, LogCArea2, 33);
                {$I-}Close(ImpoArea17);
                KeysArea22 := IOResult;                               { Check the file operation. }
                TermKeysUpdateTermKeys8('Tables has been saved', 1);
              end
              else
              begin
                TermKeysUpdateTermKeys8('Could not create default tables', 1);
              end;
            end;
          end;
        84, 116:
          begin
            Temp40 := Value22 = 0;
            UpdateTable;
          end;
        85, 117:
          begin
            Temp41 := Value21 = 0;
            UpdateTable;
          end;
        88, 120:
          begin
            InfoTextWriteFile;
          end;
        328:
          begin
            if InfoArea4Word = 0 then
            begin
              InfoArea4Word := 15;
            end
            else
            begin
              Dec(InfoArea4Word);
            end;
          end;
        336:
          begin
            if InfoArea4Word = 15 then
            begin
              InfoArea4Word := 0;
            end
            else
            begin
              Inc(InfoArea4Word);
            end;
          end;
        327:
          begin
            if InfoArea4Word = 0 then
            begin
              InfoArea3 := 0;
            end
            else
            begin
              InfoArea4Word := 0;
            end;
          end;
        335:
          begin
            if InfoArea4Word = 15 then
            begin
              InfoArea3 := 15;
            end
            else
            begin
              InfoArea4Word := 15;
            end;
          end;
        329:
          begin
            Dec(InfoArea4Word, 4);
            if InfoArea4Index < 0 then
            begin
              InfoArea4Word := 0;
            end;
          end;
        337:
          begin
            Inc(InfoArea4Word, 4);
            if InfoArea4Index > 15 then
            begin
              InfoArea4Word := 15;
            end;
          end;
        271:
          begin
            Dec(InfoArea3, 4);
            if InfoArea3Index < 0 then
            begin
              InfoArea3 := 0;
            end;
          end;
        9:
          begin
            Inc(InfoArea3, 4);
            if InfoArea3Index > 15 then
            begin
              InfoArea3 := 15;
            end;
          end;
        331:
          begin
            Dec(InfoArea3);
            if InfoArea3Index < 0 then
            begin
              InfoArea3 := 15;
            end;
          end;
        333:
          begin
            Inc(InfoArea3);
            if InfoArea3Index > 15 then
            begin
              InfoArea3 := 0;
            end;
          end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey = 27;
  ColoSeleUpdateColoSele28;
end;

{$F+}
procedure InfoTextReadMenu;
var
  Temp42: TByteArray4096;
  Temp43: Text;
  Temp44: TStr101;
  Value25: Byte;
  Value26: Byte;
  Value27: Byte;
  Value28: Byte;
  Value29: Byte absolute Temp42;
  Temp45: TStr100 absolute Temp44;
begin
  ClosArea71 := InfoArea15;
  Assign(Temp43, SetuArea87Text+'ALT-Z.HLP');                         { Associate the file with its DOS name. }
  {$I+}SetTextBuf(Temp43, Value29, 4096);
  {$I-}Reset(Temp43);
  if IOResult = 0 then
  begin
    Value26 := 1;
    Value27 := 0;
    Value28 := 4;
    WriteMemory(CentreCol - 39, 1, CentreCol + 40, 25, InfoArea15, InfoArea14, 0, 0, 0, '');
    ColoSeleUpdateColoSele22;
    while Byte(Eof(Temp43)) = 0 do                                    { Check for the end of the file. }
    begin
      ReadLn(Temp43, Temp45);
      if StriHelpGetStriHelp12(StriMessGetStriMess29(Temp44, 1))='HELPSTART' then
      begin
        Value25 := 0;
        while (Byte(Eof(Temp43)) = 0) and (Value25 < 25) and (StriHelpGetStriHelp12(StriMessGetStriMess29(Temp44,
  1))<>'HELPEND') do
        begin
          Inc(Value25);
          ReadLn(Temp43, Temp45);
          if StriHelpGetStriHelp12(StriMessGetStriMess29(Temp44, 1))<>'HELPEND' then
          begin
            ColoSeleUpdateColoSele14(1, Value25, Copy(Temp44, 1, 80));
          end;
        end;
      end
      else if StriHelpGetStriHelp12(StriMessGetStriMess29(Temp44, 1))='HIGHLIGHT' then
      begin
        ColoSeleUpdateColoSele10(Word(StriMessGetStriMess5(StriMessGetStriMess29(Temp44, 2))), Word(StriMessGetStriMess5(
  StriMessGetStriMess29(Temp44, 3))), Word(StriMessGetStriMess5(
StriMessGetStriMess29(Temp44, 4))), Word(StriMessGetStriMess5(StriMessGetStriMess29(Temp44, 5))), InfoArea15);
      end;
    end;
    Close(Temp43);                                                    { Release the file handle. }
  end
  else
  begin
    Value26 := 0;
    Value27 := 1;
    Value28 := 3;
    WriteMemory(CentreCol - 39, 1, CentreCol + 40, 25, InfoArea15, InfoArea14, 3, 0, 0, '');
    ColoSeleUpdateColoSele22;
    CostArea99 := InfoArea14;
    ColoSeleUpdateColoSele14(1, 1, ('Alt-A SmartNote           Alt-=  Edit/'+'load keybd   Alt-1  Sound        on/off'));
    ColoSeleUpdateColoSele14(1, 2, ('Alt-B Scrollback buffer   Ct-End Send '+'BREAK        Alt-2  ANSI music   on/off'));
    ColoSeleUpdateColoSele14(1, 3, ('Alt-C Clear screen        ScrLck Doorw'+'ay mode      Alt-3  Statusline   on/off'));
    ColoSeleUpdateColoSele14(1, 4, ('Alt-D Dialing directory   Pg-Dn  Downl'+'oad          Alt-4  Usage log    on/off'));
    ColoSeleUpdateColoSele14(1, 5, ('Alt-E Local echo          Pg-Up  Uploa'+'d            Alt-5  Add linefeed on/off'));
    ColoSeleUpdateColoSele14(1, 6, ('Alt-F File manager                    '+'             Alt-6  IEMSI        on/off'));
    ColoSeleUpdateColoSele14(1, 7, ('Alt-G Run script          Alt-O  Confi'+'guration     Alt-7  Change Ctrl  on/off'));
    ColoSeleUpdateColoSele14(1, 8, ('Alt-H Hang-up phone       Alt-P  Comm '+'Parameters   Alt-8  Change Alt   on/off'));
    ColoSeleUpdateColoSele14(1, 9, ('Alt-I Screen Image                    '+'             Alt-9  Change Sh+Ct on/off'));
    ColoSeleUpdateColoSele14(1, 10, ('Alt-J Jump to DOS shell   Alt-X  Termi'+'nate         Alt-0  Auto capture on/off'));
    ColoSeleUpdateColoSele14(1, 11, 'Alt-K String grabber');
    ColoSeleUpdateColoSele14(1, 12, ('Alt-L Capture on/off                '+'               Alt-F1 Statusline left'));
    ColoSeleUpdateColoSele14(1, 13, ('Alt-M Init/Screen/Host               '+'              Alt-F2 Statusline right'));
    ColoSeleUpdateColoSele14(1, 14, 'Alt-N Send username           Ctrl-Shift-F1        Alt-F3 Pause');
    ColoSeleUpdateColoSele14(1, 15, ('Alt-Q Quit autologin          Onlin'+'e manual        Alt-F4 IEMSI server'));
    ColoSeleUpdateColoSele14(1, 16, ('Alt-R Download path               '+'                 Alt-F5 File tagger'));
    ColoSeleUpdateColoSele14(1, 17, 'Alt-S Send password                                Alt-F6 Tag menu');
    ColoSeleUpdateColoSele14(1, 18, ('Alt-T Terminal emulation   Press F1'+' in any menu    Alt-F7 Point system'));
    ColoSeleUpdateColoSele14(1, 19, 'Alt-U System information    to get online help     Alt-F8 Hostmode');
    ColoSeleUpdateColoSele14(1, 20, ('Alt-V VISIBLE FAST (tm)             '+'               Alt-F9 History strings'));
    ColoSeleUpdateColoSele14(1, 21, ('Alt-W Translate editor              '+'               AltF10 CD audio player'));
    ColoSeleUpdateColoSele14(1, 22, ('Alt-Y Chat Mode                   '+'                 AltF11 Mail editor'));
    ColoSeleUpdateColoSele14(1, 23, ('Alt-Z Help menu           Sh-Esc R'+'untime info      AltF12 Fax manager'));
    CostArea99 := InfoArea15;
    ColoSeleUpdateColoSele14(25, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(25, 24, Chr(CostArea4));
    ColoSeleUpdateColoSele14(50, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(50, 24, Chr(CostArea4));
    ColoSeleUpdateColoSele11(25, 1, 25, 23, CostArea5);
    ColoSeleUpdateColoSele11(50, 1, 50, 23, CostArea5);
    ColoSeleUpdateColoSele10(1, 1, 5, 23, ClosArea71);
    ColoSeleUpdateColoSele10(27, 1, 32, 10, ClosArea71);
    ColoSeleUpdateColoSele10(52, 1, 57, 23, ClosArea71);
    ColoSeleUpdateColoSele10(27, 23, 32, 23, ClosArea71);
    ColoSeleUpdateColoSele10(34, 18, 35, 18, ClosArea71);
    ColoSeleUpdateColoSele10(31, 14, 43, 14, ClosArea71);
    ColoSeleUpdateColoSele26(29, 13, 45, 16, InfoArea14, 1, 0);
  end;
  ColoSeleUpdateColoSele10(Value26 + 71 + Value27 + Ord(WritArea105 = 0) * Value28, Value26 + 1, Value26 + 73 + Ord(
  WritArea105 = 0) shl 2, Value26 + 1, ClosArea71);
  ColoSeleUpdateColoSele10(Value26 + 71 + Value27 + Ord(WritArea8 = 0) * Value28, Value26 + 2, Value26 + 73 + Ord(
  WritArea8 = 0) shl 2, Value26 + 2, ClosArea71);
  ColoSeleUpdateColoSele10(Value26 + 71 + Value27 + Ord(DownArea26 = 0) * Value28, Value26 + 3, Value26 + 73 + Ord(
  DownArea26 = 0) shl 2, Value26 + 3, ClosArea71);
  ColoSeleUpdateColoSele10(Value26 + 71 + Value27 + Ord(WritArea58 = 0) * Value28, Value26 + 4, Value26 + 73 + Ord(
  WritArea58 = 0) shl 2, Value26 + 4, ClosArea71);
  ColoSeleUpdateColoSele10(Value26 + 71 + Value27 + Ord(DownArea27 = 0) * Value28, Value26 + 5, Value26 + 73 + Ord(
  DownArea27 = 0) shl 2, Value26 + 5, ClosArea71);
  ColoSeleUpdateColoSele10(Value26 + 71 + Value27 + Ord(DownArea49 = 0) * Value28, Value26 + 6, Value26 + 73 + Ord(
  DownArea49 = 0) shl 2, Value26 + 6, ClosArea71);
  ColoSeleUpdateColoSele10(Value26 + 71 + Value27 + Ord(SetuArea67 = 0) * Value28, Value26 + 7, Value26 + 73 + Ord(
  SetuArea67 = 0) shl 2, Value26 + 7, ClosArea71);
  ColoSeleUpdateColoSele10(Value26 + 71 + Value27 + Ord(SetuArea68 = 0) * Value28, Value26 + 8, Value26 + 73 + Ord(
  SetuArea68 = 0) shl 2, Value26 + 8, ClosArea71);
  ColoSeleUpdateColoSele10(Value26 + 71 + Value27 + Ord(SetuArea69 = 0) * Value28, Value26 + 9, Value26 + 73 + Ord(
  SetuArea69 = 0) shl 2, Value26 + 9, ClosArea71);
  ColoSeleUpdateColoSele10(Value26 + 71 + Value27 + Ord(DownArea24 = 0) * Value28, Value26 + 10, Value26 + 73 + Ord(
  DownArea24 = 0) shl 2, Value26 + 10,
ClosArea71);
  while KeyReady = 0 do
  begin
    TimeSlicUpdateTimeSlic;
  end;
  DownArea9 := GetDosUti27;
  if DownArea9 < 256 then
  begin
    DownArea9 := 0;
  end;
  LastKey := 0;                                                       { Check the keyboard input. }
  ColoSeleUpdateColoSele28;
end;

{$F+}
procedure WriteSend(Arg: String);
var
  Temp46: TByteArray1;
begin
  ClearWindow;
  if Pos('/FAX', Arg) <> 0 then                                       { Locate the text in the string. }
  begin
    {$I+}WriteLn('Fax command line switches:'#10);
    WriteLn('/Fax Start in fax menu');
    WriteLn(('/Fax /Send filename(TXT,PCX,TIFF,APF) nu'+'mber-to-dial to-user(blanks=underscores)'));
    WriteLn('/Fax /Send C:\AUTOEXEC.BAT 4264xxxx');
    WriteLn('/Fax /Send C:\AUTOEXEC.BAT 4264xxxx Bo_Bendtsen'#10);
    WriteLn('/Fax /Receive (Go into faxreceive mode)'#10);
    WriteLn('/Fax /Multi filename file-with-numbers /Reset (to reset file)');
    WriteLn('/Fax /Multi MULTIFAX.TXT MULTI.LST /Reset');
    WriteLn('/Fax /Multi INFO1094.TXT MULTI.LST'#10);                 { Finish the output line. }
    WriteLn('/Convert filename [From APF to PCX only: /Half /DCX]');
    WriteLn(('/Convert C:\AUTOEXEC.BAT  (TXT,PCX'+',TIFF. Will create C:\AUTOEXEC.APF)'));
    WriteLn('/Convert C:\AUTOEXEC.APF  (Will create C:\AUTOEXEC.PCX)'#10);
    WriteLn('/Convert C:\AUTOEXEC.APF  (Will create C:\AUTOEXEC.PCX)'#10);
    WriteLn('/Convert C:\AUTOEXEC.APF /DCX /HALF (Will create C:\AUTOEXEC.DCX)'#10);
    WriteLn('/Print filename (Will convert/print file if not APF)'#10);
  end
  else if Pos('/EXAMPLES', Arg) <> 0 then
  begin
    WriteLn('Example command lines:'#10);                             { Finish the output line. }
    WriteLn(('Use other configuration, overlay on di'+'sk, increase overlay buffer, mono-mode.'));
    WriteLn('TERMINAT /C:TERM1.CFG /Disk /Buf:64 /Mode:0'#10);
    WriteLn(('Human caller at mailer. Start host mode'+' and exit back to mailer from batchfile.'));
    WriteLn('TERMINAT /Host /Login /Port:%1 /Baud:%2'#10);
    WriteLn('Call mailboss, send and recieve mail/files automatic.');
    WriteLn('TERMINAT /Boss'#10);
    WriteLn('Edit a configuration without initialising any devices.');
    WriteLn('TERMINAT /Config /C:TEST.CFG'#10);
    WriteLn('Send a command to modem after initstring has been sent.');
    WriteLn('TERMINAT /Init:"AT&V^M"'#10);                            { Finish the output line. }
    WriteLn('Dial a certain entry in the phonebook at startup using COM2.');
    WriteLn('TERMINAT /Dial:5 /Port:2'#10);
    WriteLn(('Using two Terminate''s on two differ'+'ent computers in the same directory'));
    WriteLn('AUTOEXEC.BAT: Computer 1 : SET NET=1 & Computer 2 : SET NET=2');
    WriteLn('Both computers can now be started with: TERMINAT /C:TERM%NET%.CFG');
    WriteLn('and will use TERM1.CFG and TERM2.CFG as configuration file.');
  end
  else
  begin
    { Finish the output line. }
    WriteLn(('/F /Point /V     Startup directly in f'+'ilemanager / pointsystem / VISIBLE FAST'));
    WriteLn(('/Host /Login     Start hostmode, /LOGIN'+' will log in at once and exit afterwards'));
    WriteLn('/Config          Only configure then exit');
    WriteLn(('/C:filename.ext  Use alternate configur'+'ation file (Network:/C:TERMINA%NET%.CFG)'));
    WriteLn(('/NoCard /YesCard Do not test or use a'+'ny soundcards / Force test on old XT''s'));
    WriteLn(('/Skip /Compile   Skip systeminfo tes'+'ts,PS/2 test / Force compile nodelist'));
    WriteLn(('/Disk  /Buf:nnn  Do not load overlays /'+' Increase overlay buffer with 16-128 kb'));
    WriteLn('/NoXMS           Do not use XMS for overlays, try EMS first');
    WriteLn('/Dial:nnn        After startup dial this number from phonebook');
    WriteLn(('/Boss[:n]        Call Boss x and send'+'/receive mail/files, /BOSS = Autodial'));
    { Finish the output line. }
    WriteLn('/Call:node/name  Call Nodenumber or search nodelist for string');
    WriteLn('/Fix             Search/Update BIOS data area for serial ports');
    WriteLn('/ScrLen:nn       Force screen length used with custom video');
    WriteLn('/ScrCol:nnn      Force screen columns used with custom video');
    WriteLn('/Device:nn       Force device 1-10 to be used at startup');
    WriteLn('/Port:n          Force COM-port 1-8 to be used at startup');
    WriteLn(('/Task:n          Force multitasker 1=O'+'S/2,2=WIN,3=DV,4=TV,5=TP,6=DD,7=Virtual'));
    WriteLn('/Mode:n          Force videomode 0=Mono,1=CGA,2=EGA,3=MCGA,4=VGA');
    WriteLn('/Baud:nnnnnn     Force baudrate at startup');
    WriteLn('/Init:string     Send this string to modem after initstring');
    { Finish the output line. }
    WriteLn(('/NoImport        If you do not want t'+'o autoimport from other configurations'));
    WriteLn('/Fax ?           Help and examples on fax command lines');
    WriteLn('/Examples ?      Show example command lines');
    ColoSeleUpdateColoSele10(1, 1, 17, 23, CostArea99 xor 8);
  end;
  Halt;
end;

{$F+}
procedure OpenTime;
var
  Temp3: TByteArray8;
  Total6: Longint;
  Temp47: TByteArray2;
  Temp48: TByteArray20;
  Dispatch8: Word;
  Num4: Word;
  Total7: Longint;
  Temp49: TByteArray8;
  Temp50: TByteArray8;
  Dispatch14: Word;
  Num5: Word;
  Dispatch15: Word;
  Num6: Word;
  Dispatch16: Word;
  Num7: Word;
  Dispatch17: Word;
  Num8: Word;
  Dispatch18: Word;
  Num9: Word;
  Dispatch19: Word;
  Num10: Word;
  Dispatch20: Word;
  vEb: Byte absolute Temp47;
  Num11: Word absolute Temp48;
  Temp51: TFields absolute Temp48;
  Temp52: TFields2 absolute Temp48;
  Temp53: TFields3 absolute Temp48;
  Temp54: TFields4 absolute Temp48;
  Value30: Byte absolute Temp3;
  Temp55: TFields6 absolute Temp3;
  Value31: Byte absolute Num4;
  Value32: Byte absolute Dispatch8;
  Temp56: TFields5 absolute Temp48;
  Value33: Byte absolute Num7;
  Value34: Byte absolute Temp49;
  Value35: Byte absolute Temp50;
  Value36: Byte absolute Num10;
begin
  WriteMemory(1, 2, 80, 11, CostArea20, CostArea21, 3, 0, HostArea15, ' ISDN Fossil Menu (cFos) ');
  ColoSeleUpdateColoSele22;
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele11(26, 1, 26, 8, CostArea5);
  ColoSeleUpdateColoSele14(26, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(26, 9, Chr(CostArea4));
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 1, 'B-channels in use '#24#25);
  ColoSeleUpdateColoSele14(2, 2, 'B2 Control flow');
  ColoSeleUpdateColoSele14(2, 3, 'B2 Error correction');
  ColoSeleUpdateColoSele14(2, 4, 'Caller number/ID');
  ColoSeleUpdateColoSele14(2, 5, 'Total charges');
  ColoSeleUpdateColoSele14(2, 6, 'Our time / ISDN time');
  ColoSeleUpdateColoSele14(2, 7, 'Statusline control');
  ColoSeleUpdateColoSele14(2, 8, 'Reset driver');
  ColoSeleUpdateColoSele16(28, 7, CostArea22, StriMessGetStriMess28(PbSeArea401Value));
  UpdateConnStri(1);
  if DownArea19 <> 0 then
  begin
    ColoSeleUpdateColoSele10(20, 1, 21, 1, ModeArea44);
    ColoSeleUpdateColoSele9(7, 6, ModeArea44);
    ColoSeleUpdateColoSele9(2, 7, ModeArea44);
    ColoSeleUpdateColoSele9(2, 8, ModeArea44);
    FillChar(vEb, 13, 0);                                             { Initialise the work area. }
    repeat
      DosUti28UpdateDosUti28(25);
      if BusySpinnerValue >= 2 then
      begin
        Num11 := 36866;
        Temp51.v := WritArea47Value - 1;
        Temp52.v := 13;
        Temp53.v := SSeg;
        Temp54.v := Ofs(vEb);
        Intr(20, Registers(Temp48));                                  { Call the Serial BIOS. }
        if (Num11 = 0) and (Temp52.v = 13) then
        begin
          ColoSeleUpdateColoSele16(28, 1, CostArea22, StriMessGetStriMess2(Value30));
          ColoSeleUpdateColoSele14(28, 2, StriMessGetStriMess28(Ord(Temp55.v and 1=1)));
          ColoSeleUpdateColoSele14(28, 3, StriMessGetStriMess28(Ord(Temp55.v and 2=2)));
          StriMessUpdateStriMess2(Total6, Value31, Value32);
          Dispatch20 := 0;
          FillChar(LogCArea2, 256, 0);
          while Dispatch20 < 20 do
          begin
            LogCArea2Text := LogCArea2Text+Chr(Mem[Dispatch8: Num4 + Dispatch20]);
            Inc(Dispatch20);
          end;
          Delete(LogCArea2Text, Pos(#0, LogCArea2Text), 255);         { Remove characters from the string. }
          ColoSeleUpdateColoSele14(28, 4, StriMessClearStriMess(LogCArea2Text, 20));
        end;
      end;
      if BusySpinnerValue >= 3 then
      begin
        Num11 := 36867;
        Temp51.v := WritArea47Value - 1;
        Temp54.v := 65535;
        Intr(20, Registers(Temp48));
        if Num11 = 0 then
        begin
          if Temp54.v = 0 then
          begin
            Num11 := 36867;
            Temp51.v := WritArea47Value - 1;
            Temp54.v := 0;
            Intr(20, Registers(Temp48));                              { Call the Serial BIOS. }
          end;
          if Num11 = 0 then
          begin
            ColoSeleUpdateColoSele16(28, 5, CostArea22, StriMessGetStriMess(Temp54.v, 5)+'  '+StriMessGetStriMess(
  Temp52.v, 5));
          end;
        end;
      end;
      DosUti28UpdateDosUti28(25);
      if BusySpinnerValue >= 5 then
      begin
        Num11 := 36869;
        Temp54.v := 0;
        Intr(20, Registers(Temp48));                                  { Call the Serial BIOS. }
        if Num11 = 0 then
        begin
          Total7 := LongId(Temp56.v);
          GetDate(Num7, Dispatch16, Num6, Dispatch20);
          GetTime(Dispatch15, Num5, Dispatch14, Dispatch20);
          AsynPr10UpdateAsynPr104(Value33, Value34);
          ColoSeleUpdateColoSele14(28, 6, StriMessGetStriMess3(Dispatch15, 2)+DialArea25Text+StriMessGetStriMess3(Num5,
  2)+DialArea25Text+StriMessGetStriMess3(Dispatch14, 2));
          AsynPr10UpdateAsynPr103(Value34, Value35, 0, Total7);
          ClearAsynPr10(Value35, Value36);
          ColoSeleUpdateColoSele14(41, 6, StriMessGetStriMess3(Dispatch18, 2)+DialArea25Text+StriMessGetStriMess3(Num8,
  2)+DialArea25Text+StriMessGetStriMess3(Dispatch17, 2));
          ColoSeleUpdateColoSele14(55, 6, StriMessGetStriMess2(Total7)+' seconds   ');
        end;
      end;
      if KeyReady <> 0 then
      begin
        LastKey := DosUti26GetDosUti2619(GetDosUti27);                { Check the keyboard input. }
        if LastKey = 315 then
        begin
          SetupIntlUpdateSetupIntl9;
        end
        else if (LastKey = 84) and (BusySpinnerValue >= 5) then
        begin
          SetTime(Dispatch18, Num8, Dispatch17, 0);
          SetDate(Num10, Dispatch19, Num9);
          TermKeysUpdateTermKeys8('Date and time was syncronised with ISDN time', 1);
        end
        else if LastKey = 82 then
        begin
          Num11 := 36865;
          Intr(20, Registers(Temp48));                                { Call the Serial BIOS. }
          if Num11 = 0 then
          begin
            TermKeysUpdateTermKeys8('Driver was reset', 1);
          end
          else
          begin
            TermKeysUpdateTermKeys8('Unable to reset driver', 1);
          end;
        end
        else if LastKey = 83 then
        begin
          ColoSeleUpdateColoSele25(28, 7, PbSeArea401Value);
        end
        else if (LastKey = 328) or (LastKey = 336) then
        begin
          if BusySpinnerValue < 4 then
          begin
            TermKeysUpdateTermKeys8('Function not supported by fossil', 1);
          end
          else if (LastKey = 336) and (Value30 = 1) then
          begin
            TermKeysUpdateTermKeys8('No B-channels to remove', 1);
          end
          else
          begin
            Num11 := 36868;
            Temp51.v := WritArea47Value - 1;
            if LastKey = 328 then                                     { Check the keyboard input. }
            begin
              Temp54.v := 1;
            end
            else
            begin
              Temp54.v := 2;
            end;
            Intr(20, Registers(Temp48));
            if Num11 = 2 then
            begin
              TermKeysUpdateTermKeys8('Connection/disconnection already in progress', 1);
            end
            else if Num11 <> 0 then
            begin
              TermKeysUpdateTermKeys8('Not available right now', 1);
            end;
          end;
        end;
      end;
    until LastKey = 27;                                               { Check the keyboard input. }
  end
  else
  begin
    TermKeysUpdateTermKeys8('No ISDN fossil driver detected', 1);
    LastKey := GetDosUti27;
    if LastKey = 315 then
    begin
      SetupIntlUpdateSetupIntl9;
    end;
  end;
  UpdateConnStri(0);
  ColoSeleUpdateColoSele28;
  LastKey := 0;                                                       { Check the keyboard input. }
end;

end.
