{ File and resource handling. }
{$G+,A+}
unit ClosRes9;
interface
uses TTypes, TermVars, Dos, TermCnst, SetupIntl, Dialogs, TermScr, DosUti29, FileText, TermKeys, SizeFile, ReadRese,
  DosUti22, ClosRe10, AsynPro6, DosUti26, ColoSele, DosUti28, TermMain, WritRese, DosUti27, TimeSlic, StriMess, StriHelp,
  OpCrt;
type
  TItems = array[0..64999] of Byte;
  TItem = record v: Byte; x: array[1..22] of Byte end;
  TItems2 = array[1..2826] of TItem;
  PFields = ^TItems2;
  TItems3 = array[1..2825] of TStr22;
  TFields = record x: array[1..10] of Byte; v: TItems3 end;
  PFields2 = ^TFields;
  TFields2 = record x: array[1..1] of Byte; v: Byte end;
  TFields3 = record x: array[1..2] of Byte; v: Byte end;
  TItems4 = array[0..4641] of TByteArray14;
  TItems5 = array[1..2826] of TByteArray23;
  PFields3 = ^TItems5;
  TItem2 = record v: Longint; x: array[1..19] of Byte end;
  TItems6 = array[1..2826] of TItem2;
  TFields4 = record x: array[1..2] of Byte; v: TItems6 end;
  PFields4 = ^TFields4;
  TItems7 = array[1..2825] of TItem2;
  TFields5 = record x: array[1..6] of Byte; v: TItems7 end;
  PFields5 = ^TFields5;
  TFields6 = record x: array[1..1] of Byte; v: TItems2 end;
  PFields6 = ^TFields6;
  TItems8 = array[1..1000] of TStr64;
  PFields7 = ^TItems8;
  TItems9 = array[0..16249] of TStr3;
  TFields7 = record x: array[1..2] of Byte; v: Word end;
  TFields8 = record x: array[1..4] of Byte; v: Word end;
  TFields9 = record x: array[1..6] of Byte; v: Word end;
  TFields10 = record x: array[1..8] of Byte; v: Word end;
  TItem3 = record v: TStr12; x: array[1..10] of Byte end;
  TItems10 = array[1..2825] of TItem3;
  TFields11 = record x: array[1..10] of Byte; v: TItems10 end;
  PFields8 = ^TFields11;
  TItems11 = array[0..6499] of TStr9;
  TItem4 = record v: TStr3; x: array[1..61] of Byte end;
  TItems12 = array[1..1000] of TItem4;
  PFields9 = ^TItems12;
  TItem5 = record v: TStr60; x: array[1..4] of Byte end;
  TItems13 = array[1..999] of TItem5;
  TFields12 = record x: array[1..4] of Byte; v: TItems13 end;
  PFields10 = ^TFields12;
  TItems14 = array[1..999] of TStr64;
  TFields13 = record x: array[1..4] of Byte; v: TItems14 end;
  PFields11 = ^TFields13;
  TItems15 = array[1..2825] of TItem;
  TFields14 = record x: array[1..11] of Byte; v: TItems15 end;
  PFields12 = ^TFields14;
  TItems16 = array[0..4641] of TStr13;
  TItem6 = record v: Byte; x: array[1..13] of Byte end;
  TItems17 = array[0..4641] of TItem6;
  TItem7 = record v: TStr12; x: array[1..1] of Byte end;
  TItems18 = array[0..4641] of TItem7;
  TItem8 = record v: Boolean; x: array[1..22] of Byte end;
  TItems19 = array[1..2826] of TItem8;
  PFields13 = ^TItems19;
  TItem9 = record v: Byte; x: array[1..262] of Byte end;
  TItems20 = array[0..246] of TItem9;
  TItem10 = record v: Byte; x: array[1..65] of Byte end;
  TItems21 = array[0..983] of TItem10;
  TItems22 = array[0..983] of TStr65;
  TItems23 = array[0..1063] of TStr60;
  TFields15 = record x: array[1..67] of Byte; v: TItems23 end;
  TFields16 = record x: array[1..3] of Byte; v: TCharArray3 end;
var
  PhonArea18Text: String absolute PhonArea18;
  ClosArea127Text: String absolute ClosArea127;
  ClosArea130Text: String absolute ClosArea130;
  LogCArea2Text: String absolute LogCArea2;
  ShellDirectory: TStr60 absolute ClosArea127;                    { Working directory for DOS }
  ClosArea130View: TStr60 absolute ClosArea130;
  ClosArea45View: TStr12 absolute ClosArea45;
  ClosArea46View: TStr12 absolute ClosArea46;
  WritArea41Word: Word absolute WritArea41;
  ClosArea44Value: Byte absolute ClosArea44;
  WritArea38Value: Byte absolute WritArea38;
  WritArea38Index: Integer absolute WritArea38;
  ClosArea51Ptr: Pointer absolute ClosArea51;
  DownAreaPtr: Pointer absolute DownArea;
  DownAreaValue: Byte absolute DownArea;
  DownArea21Word: Word absolute DownArea21;
  DownArea23Text: String absolute DownArea23;
  ClosArea49Value: Byte absolute ClosArea49;
  ClosArea47Index: Integer absolute ClosArea47;
  ClosArea49Index: Integer absolute ClosArea49;
  SizeAreaValue: Byte absolute SizeArea;
  StarArea6Value: Byte absolute StarArea6;
  ClosArea129Value: Byte absolute ClosArea129;
  ModeArea76View: TByteArray43 absolute ModeArea76;
  DosStatus: Word absolute DosError;                              { DOS result code }
  ClosArea143Text: String absolute ClosArea143;
  ClosArea144Value: Byte absolute ClosArea144;
  ProtocolCharsView: TSet32 absolute ProtocolChars;
  ClosArea125Flag: Boolean absolute ClosArea125;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  MainArea6Value: Byte absolute MainArea6;
  ClosArea104Value: Byte absolute ClosArea104;
  SetuArea83Text: String absolute SetuArea83;
  WritArea41Value: Byte absolute WritArea41;
  ClosArea149View: TStr79 absolute ClosArea149;
  DownArea8View: TStr80 absolute DownArea8;
  ClosArea132Flag: Boolean absolute ClosArea132;
  ClosArea43View: Shortint absolute ClosArea43;
  DownArea6Value: Byte absolute DownArea6;
  ClosArea148Value: Byte absolute ClosArea148;
  ClosArea76Value: Byte absolute ClosArea76;
  KeyTAreaValue: Byte absolute KeyTArea;
  TimeArea14View: TByteArray12 absolute TimeArea14;
  DownArea21Value: Byte absolute DownArea21;
  LogCAreaValue: Byte absolute LogCArea;
  ClosArea126Flag: Boolean absolute ClosArea126;
  KeysArea32Value: Byte absolute KeysArea32;
  KeysArea30Text: String absolute KeysArea30;
  AllCharsView: TSet32 absolute AllChars;
  WritArea39Word: Word absolute WritArea39;
  PhonArea17Value: Byte absolute PhonArea17;
  ClosArea96View: TItems4 absolute ClosArea96;
  ClosArea94View: TItems4 absolute ClosArea94;
  MonthAbbrevView: TItems9 absolute MonthAbbrev;
  WeekdayNamesView: TItems11 absolute WeekdayNames;
  ClosArea127View: TItems absolute ClosArea127;
  LetterScansView: TItems absolute LetterScans;
  ClosArea95View: TItems16 absolute ClosArea95;
  ClosArea94View2: TItems17 absolute ClosArea94;
  ClosArea95View2: TItems17 absolute ClosArea95;
  ClosArea95View3: TItems18 absolute ClosArea95;
  DialArea26View: TItems20 absolute DialArea26;
  DownArea38View2: TItems21 absolute DownArea38;
  DownArea38View: TItems22 absolute DownArea38;
procedure ClosRes9UpdateClosRes919(Arg: Byte);
procedure ChangeClosRes9(Arg: Byte);
implementation

{$F+}
procedure ClosRes9UpdateClosRes919(Arg: Byte);
var
  Temp: TByteArray14;
  Dispatch3: Word;
  Num: Word;
  Total: Longint;
  Total2: Longint;
  Dispatch9: TStr13;
  Temp2: TStr13;
  Addr: Pointer;
  Addr2: Pointer;
  Temp3: TByteArray24;
  Total3: Longint;
  Total4: Longint;
  Total5: Longint;
  Total6: Longint;
  Dispatch25: Word;
  Num2: Word;
  Addr3: Pointer;
  Value: Byte;
  Temp4: TByteArray3;
  Dispatch28: Word;
  Num3: Word;
  Dispatch30: TByteArray6;
  Num4: Word;
  Value2: Byte;
  Temp5: TByteArray27;
  Value3: Byte;
  Temp6: TByteArray611;
  Temp7: TFile;
  Addr4: Pointer absolute Total;
  Addr5: Pointer absolute Total3;
  Addr6: Pointer absolute Total5;
  Addr7: Pointer absolute Total2;
  Addr8: Pointer absolute Total4;
  Addr9: Pointer absolute Total6;
  Value4: Byte absolute Temp5;
  Temp8: TFields2 absolute Temp5;
  Temp9: TItems absolute Value3;
  Temp10: TFileB absolute Temp7;
  Value5: Byte absolute Temp6;
  Temp11: TFields15 absolute Temp7;
  Temp12: TCharArray3 absolute Dispatch30;
  Temp13: TFields16 absolute Dispatch30;
  Temp14: TByteArray26 absolute Temp5;
  Temp15: TStr12 absolute Dispatch9;
  Temp16: TStr12 absolute Temp2;
  Total7: Longint absolute Addr2;
  Total8: Longint absolute Addr;
  Value6: Byte absolute Dispatch30;
  Value7: Byte absolute Temp4;
  Temp17: TByteArray23 absolute Temp3;
  Value8: Byte absolute Dispatch9;
  Temp18: TStr60 absolute Temp6;
  {$F+}
  function ClosRes9WriteWrite(InnerArg: String): String;
  var
    Temp19: Text;
    Num5: Word;
    Num6: Word;
    Temp20: TStr79;
    Value9: Byte absolute Temp20;
    Temp21: TFields2 absolute Temp20;
    Temp22: TFields3 absolute Temp20;
    Value10: Byte absolute InnerArg;
    Temp23: TItems absolute InnerArg;
  begin
    ClosRes9WriteWrite := InnerArg;
    Num5 := Pos('!@', InnerArg);                                      { Locate the text in the string. }
    if Num5 <> 0 then
    begin
      Delete(InnerArg, Num5, 2);
      Num6 := 0;
      while (Num5 + Num6 <= Value10) and (Temp23[Num5 + Num6] <> 32) do
      begin
        Inc(Num6);
      end;
      Temp20 := Copy(InnerArg, Num5, Num6);
      if Value9 <> 0 then
      begin
        if (Temp21.v <> 92) and (Temp22.v <> 58) then
        begin
          Temp20 := PhonArea18Text+Temp20;
          Insert(PhonArea18Text, InnerArg, Num5);                     { Insert the text at the requested position. }
        end;
        ClosRes9WriteWrite := InnerArg;
        Assign(Temp19, Temp20);
        Rewrite(Temp19);
        if IOResult = 0 then
        begin
          Num6 := 0;
          for Num5 := 1 to Dispatch25 do
          begin
            if PFields(Addr)^[Num5].v <> 0 then
            begin
              Inc(Num6);
            end;
          end;
          for Num5 := 1 to Num2 do
          begin
            if PFields(Addr2)^[Num5].v <> 0 then
            begin
              Inc(Num6);
            end;
          end;
          if Num6 = 0 then
          begin
            WriteLn(Temp19, '');                                      { Finish the output line. }
          end
          else
          begin
            for Num5 := 1 to Dispatch25 do
            begin
              if PFields(Addr)^[Num5].v <> 0 then
              begin
                WriteLn(Temp19, ClosArea127Text+PFields2(Addr)^.v[Num5]);
              end;
            end;
            for Num5 := 1 to Num2 do
            begin
              if PFields(Addr2)^[Num5].v <> 0 then
              begin
                { Finish the output line. }
                WriteLn(Temp19, ClosArea130Text+PFields2(Addr2)^.v[Num5]);
              end;
            end;
          end;
          Close(Temp19);
          if IOResult = 0 then
          begin
          end;
        end
        else
        begin
          TermKeysUpdateTermKeys8('Could not write to listfile: '+Temp20, 1);
        end;
      end;
    end;
  end;

  {$F+}
  procedure UpdateClosRes9;
  var
    Value11: Longint;
  begin
    ClosArea71 := ClosArea123;
    ClosArea123 := ClosArea124;
    ClosArea124 := ClosArea71;
    LogCArea2Text := ClosArea127Text;
    ShellDirectory := ClosArea130Text;
    ClosArea130View := LogCArea2Text;
    LogCArea2Text := ClosArea45;
    ClosArea45View := ClosArea46;
    ClosArea46View := LogCArea2Text;
    LogCArea2Text := Dispatch9;
    Temp15 := Temp2;
    Temp16 := LogCArea2Text;
    InfoArea3 := ClosArea47;
    ClosArea47 := ClosArea48;
    ClosArea48 := InfoArea3;
    InfoArea3 := ClosArea49;
    ClosArea49 := ClosArea50;
    ClosArea50 := InfoArea3;
    WritArea41 := Total3;
    Total3 := Total4;
    Total4 := WritArea41;
    WritArea41 := Total5;
    Total5 := Total6;
    Total6 := WritArea41;
    WritArea41 := Dispatch3;
    Dispatch3 := Num;
    Num := WritArea41Word;
    WritArea41 := Total;
    Total := Total2;
    Total2 := WritArea41;
    WritArea38 := Dispatch25;
    Dispatch25 := Num2;
    Num2 := WritArea38;
    if Num2 >= Dispatch25 then
    begin
      WritArea38 := Num2;
    end
    else
    begin
      WritArea38 := Dispatch25;
    end;
    Value11 := Total7;
    Total7 := Total8;
    Total8 := Value11;
    WritArea38 := ClosArea44;
    ClosArea44Value := ClosArea43;
    ClosArea43 := WritArea38Value;
    for WritArea38Index := 1 to 8 do
    begin
      Temp := ClosArea96View[WritArea38];
      ClosArea96View[WritArea38] := ClosArea94View[WritArea38];
      ClosArea94View[WritArea38] := Temp;
    end;
  end;

  {$F+}
  procedure ClosRes9UpdateClosRes9;
  var
    Temp24: Word;
    {$F+}
    procedure ClosRes9SetReset(Num7: TStr79);
    var
      Temp25: TStr79;
      Temp26: Text;
    begin
      AsynPro6UpdateAsynPro67(ClosArea51Ptr, DownAreaPtr, Num7);
      if (Temp24 = 0) and (ClosArea100 <> 0) and (Dispatch3 + Num <= 16) then
      begin
        { Associate the file with its DOS name. }
        Assign(Temp26, StriMessGetStriMess23(StriHelpGetStriHelp7(Num7))+'FILES.BBS');
        Reset(Temp26);
        Temp24 := IOResult;
        if Temp24 <> 0 then
        begin
          Assign(Temp26, StriMessGetStriMess23(StriHelpGetStriHelp7(Num7))+'DESCRIPT.ION');
          Reset(Temp26);
          Temp24 := IOResult;
        end;
        if Temp24 = 0 then
        begin
          Temp25 := StriHelpGetStriHelp5(Num7);
          ClosArea72 := 0;
          repeat
            {$I+}ReadLn(Temp26, LogCArea2Text);
            { Locate the text in the string. }
            if Pos(Temp25, StriHelpGetStriHelp12(LogCArea2Text)) = 1 then
            begin
              ClosArea72 := 1;
              DosUti26UpdateDosUti265(Copy(LogCArea2Text, 1, ScreenCols));
            end;
          until (ClosArea72 <> 0) or (Byte(Eof(Temp26)) <> 0);
          {$I-}Close(Temp26);
          Temp24 := IOResult;
        end;
      end;
    end;

  begin
    Temp24 := 0;
    FileArea11 := (Dispatch3 + Num) * 60;
    if MemAvail - FileArea11<40000 then                               { Check available heap space. }
    begin
      TermKeysUpdateTermKeys8('Not enough memory', 1);
    end
    else
    begin
      if FileArea11 = 0 then
      begin
        FileArea11 := 79;
      end;
      ClearAsynPro6(ClosArea51Ptr, DownAreaValue, FileArea11);
      if (Dispatch3 + Num = 0) or (DialogsGetDialogs21(DownArea28) = 0) then
      begin
        ClosRes9SetReset(ClosArea127Text+PFields2(Addr)^.v[ClosArea47]);
      end
      else
      begin
        for WritArea38 := 1 to Dispatch25 do
        begin
          if PFields(Addr)^[WritArea38].v <> 0 then
          begin
            ClosRes9SetReset(ClosArea127Text+PFields2(Addr)^.v[WritArea38]);
          end;
        end;
        for WritArea38 := 1 to Num2 do
        begin
          if PFields(Addr2)^[WritArea38].v <> 0 then
          begin
            ClosRes9SetReset(ClosArea130Text+PFields2(Addr2)^.v[WritArea38]);
          end;
        end;
      end;
    end;
  end;

  {$F+}
  function ClosRes9SetReset2(InnerArg: String): Byte;
  begin
    ClosRes9SetReset2 := 0;
    Assign(ImpoArea17, InnerArg);                                     { Associate the file with its DOS name. }
    Reset(ImpoArea17, 1);
    if IOResult = 0 then
    begin
      BlockRead(ImpoArea17, Value6, 13);
      if IOResult = 0 then
      begin
        Close(ImpoArea17);
        KeysArea22 := IOResult;
        Num4 := 1 shl (Value7 and 7 + 1);
        if (Dispatch28 < 10000) and (Num3 < 10000) then
        begin
          ClosRes9SetReset2 := 1;
        end;
      end;
    end;
  end;

  {$F+}
  procedure ClosRes9UpdateClosRes93(InnerArg2: Word; InnerArg3: Word; InnerArg: Word);
  var
    Value12: Byte;
    Temp24: Byte;
    Temp27: TStr3;
    Temp28: TStr3;
    Temp29: Word;
    Temp30: Integer;
    Num8: Word;
    Num9: Word;
    uCi: Integer absolute Temp29;
    uEw: Word absolute Temp30;
    Idx: Integer absolute Num8;
    Total9: Longint absolute InnerArg3;
    Idx2: Integer absolute InnerArg3;
    Idx3: Integer absolute InnerArg2;
    {$F+}
    procedure ClosRes9UpdateClosRes92(cA: Word; Num7: Word);
    begin
      Temp17 := PFields3(Addr)^[cA];
      PFields3(Addr)^[cA] := PFields3(Addr)^[Num7];
      PFields3(Addr)^[Num7] := Temp17;
    end;

  begin
    if Total9=65538 then
    begin
      Temp29 := 1;
    end
    else
    begin
      Temp29 := (Idx2 - Idx3) div 2;
    end;
    InnerArg3 := InnerArg3 - InnerArg2 + 1;
    while uCi > 0 do
    begin
      for Temp30 := uCi + 1 to Idx2 do
      begin
        Num8 := uEw - Temp29;
        while Idx > 0 do
        begin
          Num9 := Num8 + Temp29;
          case InnerArg of
            1:
              begin
                if PFields2(Addr)^.v[Num8 + InnerArg2 - 1]<=PFields2(Addr)^.v[Num9 + InnerArg2 - 1] then
                begin
                  Num8 := 0;
                end
                else
                begin
                  ClosRes9UpdateClosRes92(Num8 + InnerArg2 - 1, Num9 + InnerArg2 - 1);
                  Num8 := Num8 - Temp29;
                end;
              end;
            2:
              begin
                Temp27 := '   ';
                Temp28 := '   ';
                { Locate the text in the string. }
                Value12 := Pos('.', PFields2(Addr)^.v[Num8 + InnerArg2 - 1]);
                Temp24 := Pos('.', PFields2(Addr)^.v[Num9 + InnerArg2 - 1]);
                if Value12 <> 0 then
                begin
                  Temp27 := StriMessClearStriMess(Copy(PFields2(Addr)^.v[Num8 + InnerArg2 - 1], Value12 + 1, 3), 3);
                end;
                if Temp24 <> 0 then
                begin
                  Temp28 := StriMessClearStriMess(Copy(PFields2(Addr)^.v[Num9 + InnerArg2 - 1], Temp24 + 1, 3), 3);
                end;
                { Extract the required part of the string. }
                if Temp27+Copy(PFields2(Addr)^.v[Num8 + InnerArg2 - 1], 1, Value12 - 1)<Temp28+Copy(PFields2(
Addr)^.v[Num9 + InnerArg2 - 1], 1, Temp24 - 1) then
                begin
                  Num8 := 0;
                end
                else
                begin
                  ClosRes9UpdateClosRes92(Num8 + InnerArg2 - 1, Num9 + InnerArg2 - 1);
                  Num8 := Num8 - Temp29;
                end;
              end;
            3:
              begin
                if PFields4(Addr)^.v[Num8 + InnerArg2 - 1].v>=PFields4(Addr)^.v[Num9 +
InnerArg2 - 1].v then
                begin
                  Num8 := 0;
                end
                else
                begin
                  ClosRes9UpdateClosRes92(Num8 + InnerArg2 - 1, Num9 + InnerArg2 - 1);
                  Num8 := Num8 - Temp29;
                end;
              end;
            4:
              begin
                if PFields5(Addr)^.v[Num8 + InnerArg2 - 1].v>=PFields5(Addr)^.v[Num9 +
InnerArg2 - 1].v then
                begin
                  Num8 := 0;
                end
                else
                begin
                  ClosRes9UpdateClosRes92(Num8 + InnerArg2 - 1, Num9 + InnerArg2 - 1);
                  Num8 := Num8 - Temp29;
                end;
              end;
          end;
        end;
      end;
      Temp29 := uCi div 2;
    end;
  end;

  {$F+}
  procedure ClosRes9UpdateClosRes94;
  begin
    DownArea21Word := 0;
    while PFields6(Addr)^.v[DownArea21Word + 1].v and 16 = 16 do
    begin
      Inc(DownArea21Word);
    end;
    if ClosArea123 = 3 then
    begin
      ClosRes9UpdateClosRes93(1, DownArea21Word, 3);
    end
    else
    begin
      ClosRes9UpdateClosRes93(1, DownArea21Word, 1);
    end;
    if ClosArea123 <> 5 then
    begin
      ClosRes9UpdateClosRes93(DownArea21Word + 1, Dispatch25, ClosArea123);
    end;
  end;

  {$F+}
  procedure ClosRes9UpdateClosRes95(InnerArg3: Word; InnerArg: Word);
  var
    Temp29: TByteArray12;
    Temp30: Word;
    Num8: Word;
    Temp31: TFields7 absolute Temp29;
    Temp32: TFields8 absolute Temp29;
    uCw: Word absolute Temp29;
    Temp33: TFields9 absolute Temp29;
    Temp34: TFields10 absolute Temp29;
  begin
    if PFields6(Addr)^.v[InnerArg].v and 16 = 16 then
    begin
      CostArea99 := CostArea22;
    end
    else
    begin
      CostArea99 := CostArea21;
    end;
    if ClosArea125 <> 0 then
    begin
      SetuArea9 := 26;
    end
    else
    begin
      SetuArea9 := 0;
    end;
    if Dispatch25 > 0 then
    begin
      Num8 := Pos('.', PFields2(Addr)^.v[InnerArg]);                  { Locate the text in the string. }
      if Num8 <> 0 then
      begin
        Num8 := 0;
        LogCArea2Text := Copy(PFields2(Addr)^.v[InnerArg], Pos('.', PFields2(Addr)^.v[InnerArg]) + 1, 12);
        for Temp30 := 1 to Value do
        begin
          if LogCArea2Text=PFields7(Addr3)^[Temp30] then
          begin
            Num8 := Temp30;
            Temp30 := Value;
          end;
        end;
      end;
      if Num8 <> 0 then
      begin
        DownArea23Text := #250;
      end
      else
      begin
        DownArea23Text := ' ';
      end;
      { Separate the DOS date and time. }
      UnpackTime(PFields4(Addr)^.v[InnerArg].v, DateTime(Temp29));
      if PFields(Addr)^[InnerArg].v <> 0 then
      begin
        LogCArea2Text := Chr(ClosArea99);
      end
      else
      begin
        LogCArea2Text := ' ';
      end;
      LogCArea2Text := LogCArea2Text+StriMessClearStriMess(PFields2(Addr)^.v[InnerArg], 13);
      if ClosArea126 <> 0 then
      begin
        if PFields6(Addr)^.v[InnerArg].v and 16 = 16 then
        begin
          LogCArea2Text := LogCArea2Text+'   <DIR>  ';
        end
        else
        begin
          LogCArea2Text := LogCArea2Text+StriMessGetStriMess(PFields5(Addr)^.v[InnerArg].v, 9)+DownArea23Text;
        end;
        ColoSeleUpdateColoSele14(SetuArea9 + 29, InnerArg3 + 5, LogCArea2Text);
        if PFields(Addr)^[InnerArg].v <> 0 then
        begin
          ColoSeleUpdateColoSele9(SetuArea9 + 29, InnerArg3 + 5, ModeArea44);
        end;
      end
      else
      begin
        LogCArea2Text := LogCArea2Text+' ';
        if (Temp31.v >= 1) and (Temp31.v <= 12) then
        begin
          { Extract the required part of the string. }
          LogCArea2Text := LogCArea2Text+StriMessGetStriMess(Temp32.v, 2)+'-'+MonthAbbrevView[Temp31.v]+'-'+Copy(
StriMessGetStriMess2(uCw), 3, 2)+' '+StriMessGetStriMess(Temp33.v, 2)+':'+StriMessGetStriMess3(Temp34.v, 2);
        end
        else
        begin
          LogCArea2Text := LogCArea2Text+'               ';
        end;
        if PFields6(Addr)^.v[InnerArg].v and 16 = 16 then
        begin
          LogCArea2Text := LogCArea2Text+'  <DIR>  ';
        end
        else
        begin
          LogCArea2Text := LogCArea2Text+StriMessGetStriMess(PFields5(Addr)^.v[InnerArg].v, 8)+' ';
        end;
        if PFields6(Addr)^.v[InnerArg].v and 1 = 1 then
        begin
          LogCArea2Text := LogCArea2Text+'R';
        end
        else
        begin
          LogCArea2Text := LogCArea2Text+'-';
        end;
        if PFields6(Addr)^.v[InnerArg].v and 2 = 2 then
        begin
          LogCArea2Text := LogCArea2Text+'H';
        end
        else
        begin
          LogCArea2Text := LogCArea2Text+'-';
        end;
        if PFields6(Addr)^.v[InnerArg].v and 4 = 4 then
        begin
          LogCArea2Text := LogCArea2Text+'S';
        end
        else
        begin
          LogCArea2Text := LogCArea2Text+'-';
        end;
        if PFields6(Addr)^.v[InnerArg].v and 32 = 32 then
        begin
          LogCArea2Text := LogCArea2Text+'A ';
        end
        else
        begin
          LogCArea2Text := LogCArea2Text+'- ';
        end;
        if (PFields6(Addr)^.v[InnerArg].v and 16 <> 16) and (ClosArea76 = 0) then
        begin
          ClosArea76 := 1;
        end;
        LogCArea2Text := LogCArea2Text+StriMessGetStriMess(PFields5(Addr)^.v[InnerArg].v div ClosArea76 div 60, 2)+':'+
  StriMessGetStriMess3(
PFields5(Addr)^.v[InnerArg].v div ClosArea76 mod 60, 2)+DownArea23Text;
        ColoSeleUpdateColoSele14(29, InnerArg3 + 5, StriMessClearStriMess(LogCArea2Text, 50));
        if PFields(Addr)^[InnerArg].v <> 0 then
        begin
          ColoSeleUpdateColoSele9(29, InnerArg3 + 5, ModeArea44);
        end;
      end;
    end
    else if ClosArea126 <> 0 then
    begin
      ColoSeleUpdateColoSele14(SetuArea9 + 29, InnerArg3 + 5, ClearStriMess(32, 24));
    end
    else
    begin
      ColoSeleUpdateColoSele14(29, InnerArg3 + 5, ClearStriMess(32, 50));
    end;
  end;

  {$F+}
  procedure ClosRes9UpdateClosRes96(InnerArg: Byte);
  var
    Value12: Byte;
    Temp24: TByteArray1;
  begin
    if InnerArg = 0 then
    begin
      ClosRes9UpdateClosRes95(ClosArea49, ClosArea47);
    end
    else
    begin
      if Dispatch25 = 0 then
      begin
        Value12 := 1;
      end
      else
      begin
        Value12 := ClosArea49Value;
      end;
      if ClosArea126 <> 0 then
      begin
        if ClosArea125 = 0 then
        begin
          ColoSeleUpdateColoSele10(29, Value12 + 5, 52, Value12 + 5, CostArea23);
          MoveCursor(30, Value12 + 5);                                { Position the cursor in the window. }
        end
        else
        begin
          ColoSeleUpdateColoSele10(55, Value12 + 5, 78, Value12 + 5, CostArea23);
          MoveCursor(56, Value12 + 5);
        end;
      end
      else
      begin
        ColoSeleUpdateColoSele10(29, Value12 + 5, 78, Value12 + 5, CostArea23);
        MoveCursor(30, Value12 + 5);                                  { Position the cursor in the window. }
      end;
    end;
  end;

  {$F+}
  procedure ClosRes9UpdateClosRes97;
  begin
    Dispatch3 := 0;
    Addr4 := nil;
    for WritArea38 := 1 to Dispatch25 do
    begin
      if PFields(Addr)^[WritArea38].v <> 0 then
      begin
        Inc(Dispatch3);
        Inc(Total, PFields5(Addr)^.v[WritArea38].v);
      end;
    end;
    if Arg = 0 then
    begin
      for WritArea38 := 1 to Num2 do
      begin
        if PFields(Addr2)^[WritArea38].v <> 0 then
        begin
          Inc(Dispatch3);
          Inc(Total, PFields5(Addr2)^.v[WritArea38].v);
        end;
      end;
    end;
    CostArea99 := CostArea22;
    if ClosArea132 <> 0 then
    begin
      ColoSeleUpdateColoSele14(13, 6, StriMessGetStriMess11(Dispatch3, 14));
      ColoSeleUpdateColoSele14(13, 7, StriMessGetStriMess11(Total, 14));
      if ClosArea76 = 0 then
      begin
        ClosArea76 := 1;
      end;
      WritArea41 := Total div ClosArea76;
      ColoSeleUpdateColoSele14(18, 8, WritReseGetWritRese(WritArea41));
      ColoSeleUpdateColoSele14(22, 14, StriMessGetStriMess(ClosArea76, 5));
    end;
    ColoSeleUpdateColoSele14(8, 2, StriMessClearStriMess(ClosArea45, 12));
    ColoSeleUpdateColoSele14(27, 2, StriMessClearStriMess(Copy(ClosArea127Text, 1, 51), 51));
  end;

  {$F+}
  procedure ClosRes9UpdateClosRes98;
  var
    Value12: Byte;
    Value11: TByteArray3;
    Num10: Word absolute Value11;
  begin
    SizeFileUpdateSizeFile;
    if Longint(ClosArea47Index)>Dispatch25 then
    begin
      ClosArea47 := Dispatch25;
    end;
    if ClosArea47Index < 1 then
    begin
      ClosArea47 := 1;
    end;
    if ClosArea49Index > ClosArea47Index then
    begin
      ClosArea49 := ClosArea47;
    end
    else if Value2 < ClosArea49Index then
    begin
      ClosArea49 := Value2;
    end;
    if ClosArea49Index < 1 then
    begin
      ClosArea49 := 1;
    end;
    ClosRes9UpdateClosRes97;
    if ClosArea125 <> 0 then
    begin
      Value12 := 26;
    end
    else
    begin
      Value12 := 0;
    end;
    for Num10 := 1 to Value2 do
    begin
      if Dispatch25>=Longint(ClosArea47Index - ClosArea49Index) + Num10 then
      begin
        ClosRes9UpdateClosRes95(Num10, Word(Longint(ClosArea47Index - ClosArea49Index) + Num10));
      end
      else if ClosArea126 = 0 then
      begin
        ColoSeleUpdateColoSele12(29, Num10 + 5, 78, Num10 + 5, CostArea22, 32);
      end
      else
      begin
        ColoSeleUpdateColoSele12(Value12 + 29, Num10 + 5, Value12 + 52, Num10 + 5, CostArea22, 32);
      end;
    end;
    if ClosArea126 = 0 then
    begin
      ColoSeleUpdateColoSele16(30, ScreenRows - 2, CostArea20, ClearStriMess(196, 48));
      if Value8 <> 0 then
      begin
        ColoSeleUpdateColoSele16(76 - Value8, ScreenRows - 2, ModeArea44, ' '+Dispatch9+' ');
      end;
    end;
    ClosRes9UpdateClosRes96(1);
  end;

  {$F+}
  procedure ClosRes9UpdateClosRes99;
  begin
    CostArea99 := CostArea21;
    for WritArea38Index := 1 to 26 do
    begin
      if DosUti22GetDosUti224(WritArea38Value) = 0 then
      begin
        if (SetuArea35 = 0) or (SetuArea35 <> 0) and (Temp9[WritArea38] <> 0) then
        begin
          ColoSeleUpdateColoSele14(WritArea38 shl 1 + 22, 1, ' '+Chr(WritArea38 + 64)+' ');
        end;
      end
      else
      begin
        ColoSeleUpdateColoSele14(WritArea38 shl 1 + 22, 1, ' '+Chr(WritArea38 + 96)+' ');
      end;
    end;
    for WritArea38Index := 1 to 26 do
    begin
      if Temp9[WritArea38] <> 0 then
      begin
        ColoSeleUpdateColoSele9(WritArea38 shl 1 + 23, 1, CostArea22);
      end;
    end;
    Value3 := 0;
    { Locate the text in the string. }
    if (Pos(':', ClosArea127Text) = 2) and (ClosArea128 in [65..90]) then
    begin
      ColoSeleUpdateColoSele9((ClosArea128 - 65) shl 1 + 25, 1, ModeArea44);
      Value3 := ClosArea128;
    end;
    if (Pos(':', ClosArea130Text) = 2) and (SizeAreaValue in [65..90]) then
    begin
      CostArea99 := ModeArea44;
      ColoSeleUpdateColoSele14((SizeAreaValue - 65) shl 1 + 24, 1, #250);
      ColoSeleUpdateColoSele14((SizeAreaValue - 65) shl 1 + 26, 1, #250);
    end;
  end;

  {$F+}
  procedure ClosRes9UpdateClosRes910;
  var
    Temp24: TByteArray2;
    Value13: Byte;
    Value11: Byte;
  begin
    if DosUti22GetDosUti224(Value3 - 64) = 0 then
    begin
      Total3 := ClosRe10GetClosRe103(Value3 - 64);
      Total5 := ClosRe10GetClosRe104(Value3 - 64);
      if Total3<>-1 then
      begin
        CostArea99 := CostArea22;
        if Total3<>1 then
        begin
          ColoSeleUpdateColoSele14(13, 4, StriMessGetStriMess11(Total3, 14));
        end
        else
        begin
          ColoSeleUpdateColoSele14(13, 4, '      > 1 Giga');
        end;
        if Total5<>1 then
        begin
          ColoSeleUpdateColoSele14(13, 5, StriMessGetStriMess11(Total5, 14));
        end
        else
        begin
          ColoSeleUpdateColoSele14(13, 5, '      > 1 Giga');
        end;
      end;
    end
    else
    begin
      CostArea99 := CostArea22;
      StarArea6Value := Value3 - 65;
      UpdateDosUti22(DosUti22ClearDosUti223, Value11);
      WritArea41 := (Value13 + Longint(Value11) * 60) * 75 * DosUti22ClearDosUti222(0);
      ColoSeleUpdateColoSele14(13, 4, ' App.  '+StriMessGetStriMess(WritArea41 div 1000000, 4)+' MB');
      ColoSeleUpdateColoSele14(13, 5, '        CD-ROM');
    end;
  end;

  {$F+}
  function FindClosRes9(InnerArg: Byte): Byte;
  var
    Temp24: Byte;
  begin
    FindClosRes9 := 0;
    if (ClosArea127 > 1) and not (ClosArea129Value in [58, 92]) or (ClosArea127 = 0) then
    begin
      if ClosArea128 = 92 then
      begin
        Delete(ClosArea127Text, 1, 1);                                { Remove characters from the string. }
      end;
      if Value3 <> 0 then
      begin
        ShellDirectory := Chr(Value3)+':\'+ClosArea127Text;
      end
      else
      begin
        ShellDirectory := Copy(PhonArea17, 1, 3)+ClosArea127Text;
      end;
    end
    else if (ClosArea127 = 2) and (ClosArea129Value = 58) then
    begin
      ShellDirectory := ClosArea127Text+'\';
    end;
    ShellDirectory := FExpand(ClosArea127Text);
    if ChangeClosRe10(ClosArea127Text) <> 0 then
    begin
    end;
    Temp24 := 0;
    for WritArea38Index := 1 to 10 do
    begin
      if Temp11.v[WritArea38]=ClosArea127Text then
      begin
        Temp24 := WritArea38Value;
        Break;
      end;
    end;
    if Temp24 = 0 then
    begin
      for WritArea38Index := 10 downto 2 do
      begin
        Temp11.v[WritArea38] := Temp11.v[WritArea38 - 1];
      end;
      Temp18 := ClosArea127Text;
    end;
    CostArea99 := CostArea21;
    ColoSeleUpdateColoSele14(45, 3, ' Reading/Sorting ');
    for WritArea38Index := 1 to 1024 do
    begin
      FillChar(PFields(Addr)^[WritArea38].v, 23, 0);                  { Initialise the work area. }
    end;
    Dispatch25 := 0;
    FindFirst(ClosArea127Text+'*.*', 8, SearchRec(ModeArea76View));
    if DosStatus = 0 then
    begin
      Temp15 := StriMessGetStriMess12(ClosArea143Text, [46]);
    end
    else
    begin
      Value8 := 0;
    end;
    { Start the directory search. }
    FindFirst(ClosArea127Text+'*.*', 55, SearchRec(ModeArea76View));
    if (DosStatus = 0) or (DosStatus = 18) then
    begin
      while (DosStatus = 0) and (Dispatch25 < 1024) do
      begin
        if (ClosArea144Value <> 46) and (SizeArea3 and 16 = 16) then
        begin
          Inc(Dispatch25);
          PFields6(Addr)^.v[Dispatch25].v := SizeArea3;
          PFields4(Addr)^.v[Dispatch25].v := ClosArea142;
          PFields5(Addr)^.v[Dispatch25].v := FileArea101;
          PFields8(Addr)^.v[Dispatch25].v := ClosArea143Text;
        end;
        FindNext(SearchRec(ModeArea76View));                          { Continue the directory search. }
      end;
      FindFirst(ClosArea127Text+ClosArea45, 39, SearchRec(ModeArea76View));
      while (DosStatus = 0) and (Dispatch25 < 1024) do
      begin
        Inc(Dispatch25);
        PFields6(Addr)^.v[Dispatch25].v := SizeArea3;
        PFields4(Addr)^.v[Dispatch25].v := ClosArea142;
        PFields5(Addr)^.v[Dispatch25].v := FileArea101;
        PFields8(Addr)^.v[Dispatch25].v := ClosArea143Text;
        FindNext(SearchRec(ModeArea76View));                          { Continue the directory search. }
      end;
      if Dispatch25 = 1024 then
      begin
        TermKeysUpdateTermKeys8('Maximum '+StriMessGetStriMess2(1024)+' files was reached', 1);
      end;
      ClosRes9UpdateClosRes94;
      ColoSeleUpdateColoSele16(45, 3, CostArea20, ClearStriMess(196, 17));
      if InnerArg <> 0 then
      begin
        ClosRes9UpdateClosRes99;
        ClosRes9UpdateClosRes910;
        ClosRes9UpdateClosRes98;
      end;
      FindClosRes9 := 1;
    end
    else if DosStatus <> 18 then
    begin
      TermKeysUpdateTermKeys8(FormatDialogsError(DosStatus), 1);
    end;
  end;

  {$F+}
  procedure ClosRes9UpdateClosRes911(InnerArg: Byte);
  begin
    if FindClosRes9(InnerArg) = 0 then
    begin
      ShellDirectory := StriMessGetStriMess23(ClosArea64);
      if FindClosRes9(InnerArg) = 0 then
      begin
      end;
    end;
    ClosRes9UpdateClosRes99;
  end;

  {$F+}
  procedure ClosRes9UpdateClosRes912;
  var
    Value12: Byte;
    Temp24: Byte;
    Value13: Byte;
    Value11: Byte;
    Value14: Byte;
    Temp27: Boolean;
    Temp30: TByteArray8;
    Temp35: TStr13;
    Temp36: TStr79;
    Temp37: TStr12 absolute Temp35;
    Value15: Byte absolute Temp35;
    Temp38: TItems absolute Temp35;
    uEb: Byte absolute Temp30;
    uEw: Word absolute Temp30;
    Value16: Byte absolute Temp27;
    Temp39: TFields7 absolute Temp30;
    Temp40: TFields8 absolute Temp30;
    Temp41: TFields9 absolute Temp30;
    {$F+}
    procedure ClearClosRes9;
    begin
      ColoSeleUpdateColoSele16(Value12, ScreenRows - 2, CostArea20, ClearStriMess(196, 23));
    end;

  begin
    if (ClosArea126 <> 0) and (ClosArea125 <> 0) then
    begin
      Value12 := 56;
    end
    else
    begin
      Value12 := 30;
    end;
    Value11 := 0;
    Temp37 := PFields2(Addr)^.v[ClosArea47];
    if Value15 <> 12 then
    begin
      ClearClosRes9;
    end
    else
    begin
      if (StriMessGetStriMess42(Temp35, '*.?LO') <> 0) or (StriMessGetStriMess42(Temp35, '*.?UT') <> 0) or (
  StriMessGetStriMess42(Temp35, '*.PNT') <> 0) or (
StriMessGetStriMess42(Temp35, '*.REQ') <> 0) or (StriMessGetStriMess42(Temp35, '*.RSP') <> 0) then
      begin
        Value11 := 1;
      end;
      Value13 := 0;
      if Value11 = 0 then
      begin
        if not (Temp38[Value15] in ProtocolCharsView) then
        begin
          ClearClosRes9;
          Exit;
        end;
        Temp36 := Copy(Temp35, Value15 - 2, 2);                       { Extract the required part of the string. }
        for Temp24 := 0 to 6 do
        begin
          if Temp36=StriHelpGetStriHelp12(Copy(WeekdayNamesView[Temp24], 1, 2)) then
          begin
            Value11 := 1;
            Value13 := 1;
            Temp24 := 6;
          end;
        end;
      end;
      if Value11 = 0 then
      begin
        ClearClosRes9;
      end
      else
      begin
        for Temp24 := 1 to 8 do
        begin
          if not (Temp38[Temp24] in ProtocolCharsView) then
          begin
            ClearClosRes9;
            Exit;
          end;
        end;
        FillChar(uEb, 8, 0);                                          { Initialise the work area. }
        Temp27 := Pos('.PNT', ClosArea127Text) <> 0;
        Temp24 := Pos('.', ClosArea127Text);
        if (Temp24 <> 0) and (ClosArea127View[Temp24 + 1] in ProtocolCharsView) and (ClosArea127View[Temp24 + 2] in
ProtocolCharsView) and (ClosArea127View[Temp24 + 3] in ProtocolCharsView) then
        begin
          Value14 := 0;
          uEw := Word(UppercaseDosUti29(Copy(ClosArea127Text, Temp24 + 1, 3)));
        end
        else
        begin
          Value14 := 1;
          uEw := ClosArea107;
        end;
        if Value16 <> 0 then
        begin
          Temp36 := StriMessGetStriMess24(ClosArea127Text);
          { Extract the required part of the string. }
          Temp39.v := Word(UppercaseDosUti29(Copy(Temp36, StriMessGetStriMess34('\', Temp36) + 1, 4)));
          Temp40.v := Word(UppercaseDosUti29(Copy(Temp36, StriMessGetStriMess34('\', Temp36) + 5, 4)));
          Temp41.v := Word(UppercaseDosUti29(Copy(Temp35, 1, 8)));
        end
        else
        begin
          if Value13 <> 0 then
          begin
            Temp36 := Temp35;
            Temp37 := DosUti29GetDosUti292(Word(PbSeArea353 + (65536 - UppercaseDosUti29(Copy(Temp36, 1, 4)))))+
  DosUti29GetDosUti292(Word(ClosArea108 + (65536 -
UppercaseDosUti29(Copy(Temp36, 5, 4)))));
          end;
          { Extract the required part of the string. }
          Temp39.v := Word(UppercaseDosUti29(Copy(Temp35, 1, 4)));
          Temp40.v := Word(UppercaseDosUti29(Copy(Temp35, 5, 4)));
        end;
        ColoSeleUpdateColoSele16(Value12, ScreenRows - 2, CostArea22, ' '+StriMessClearStriMess(Copy(TermKeysGetTermKeys9(
  Temp30), 1, 22), 22));
      end;
    end;
  end;

  {$F+}
  procedure ClosRes9UpdateClosRes913;
  begin
    if ClosArea49Index > 1 then
    begin
      ClosRes9UpdateClosRes95(ClosArea49, ClosArea47);
      Dec(ClosArea49);
      Dec(ClosArea47);
      ClosRes9UpdateClosRes96(1);
    end
    else if ClosArea47Index > 1 then
    begin
      ClosRes9UpdateClosRes95(ClosArea49, ClosArea47);
      if ClosArea126 <> 0 then
      begin
        if ClosArea125 = 0 then
        begin
          ColoSeleUpdateColoSele33(2, 29, 6, 52, Value2 + 5, 1, CostArea21);
        end
        else
        begin
          ColoSeleUpdateColoSele33(2, 55, 6, 78, Value2 + 5, 1, CostArea21);
        end;
      end
      else
      begin
        ColoSeleUpdateColoSele33(2, 29, 6, 78, Value2 + 5, 1, CostArea21);
      end;
      Dec(ClosArea47);
      ClosRes9UpdateClosRes95(ClosArea49, ClosArea47);
      ClosRes9UpdateClosRes96(1);
    end;
  end;

  {$F+}
  procedure ClosRes9UpdateClosRes914;
  begin
    if Longint(ClosArea47Index)<Dispatch25 then
    begin
      if Value2 > ClosArea49Index then
      begin
        ClosRes9UpdateClosRes95(ClosArea49, ClosArea47);
        Inc(ClosArea49);
        Inc(ClosArea47);
        ClosRes9UpdateClosRes96(1);
      end
      else
      begin
        ClosRes9UpdateClosRes95(ClosArea49, ClosArea47);
        if ClosArea126 <> 0 then
        begin
          if ClosArea125 = 0 then
          begin
            ColoSeleUpdateColoSele33(1, 29, 6, 52, Value2 + 5, 1, CostArea21);
          end
          else
          begin
            ColoSeleUpdateColoSele33(1, 55, 6, 78, Value2 + 5, 1, CostArea21);
          end;
        end
        else
        begin
          ColoSeleUpdateColoSele33(1, 29, 6, 78, Value2 + 5, 1, CostArea21);
        end;
        Inc(ClosArea47);
        ClosRes9UpdateClosRes95(ClosArea49, ClosArea47);
        ClosRes9UpdateClosRes96(1);
      end;
    end;
  end;

  {$F+}
  procedure SetClosRes9(InnerArg: Word);
  var
    Temp24: TByteArray2;
  begin
    { Associate the file with its DOS name. }
    Assign(ImpoArea17, ClosArea127Text+PFields2(Addr)^.v[InnerArg]);
    Erase(ImpoArea17);
    if IOResult <> 0 then
    begin
      TermKeysUpdateTermKeys8('Could not delete: '+PFields2(Addr)^.v[InnerArg], 1);
    end;
    if Longint(ClosArea47Index)>Dispatch25 then
    begin
      ClosArea47 := Dispatch25;
    end;
    if Longint(ClosArea49Index)>Dispatch25 then
    begin
      ClosArea49 := Dispatch25;
    end;
    if ClosArea49 = 0 then
    begin
      ClosArea49 := 1;
    end;
    if ClosArea47 = 0 then
    begin
      ClosArea47 := 1;
    end;
  end;

  {$F+}
  procedure ClosRes9ReadClose;
  var
    Value12: TByteArray1;
  begin
    Value := 0;
    if TermKeysSetReset3('TERMINAT.EXT') <> 0 then
    begin
      {$I+}while (Byte(Eof(LogCArea20)) = 0) and (Value < 100) do
      begin
        ReadLn(LogCArea20, LogCArea2Text);                            { Read through the end of the line. }
        if (LogCArea2 <> 0) and (CostArea8 <> 37) and (ClosArea73 = 58) then
        begin
          Inc(Value);
          PFields9(Addr3)^[Value].v := StriHelpGetStriHelp12(StriMessGetStriMess17(Copy(LogCArea2Text, 1, 3)));
          PFields10(Addr3)^.v[Value].v := StriMessGetStriMess33(LogCArea2Text, 5);
          LogCArea2Text := StriMessGetStriMess29(PFields11(Addr3)^.v[Value], 1);
          if (LogCArea2 <> 0) and (CostArea8 <> 92) and (ImpoArea2 <> 58) and (Pos('\', LogCArea2Text) <> 0) then
          begin
            PFields10(Addr3)^.v[Value].v := PhonArea18Text+PFields11(Addr3)^.v[Value];
          end;
        end;
      end;
      {$I-}Close(LogCArea20);
      KeysArea22 := IOResult;                                         { Check the file operation. }
    end;
  end;

  {$F+}
  procedure UpdateName;
  begin
    CostArea99 := CostArea20;
    if ClosArea126 <> 0 then
    begin
      ColoSeleUpdateColoSele14(28, 5, #195#180' '#195+ClearStriMess(196, 21)+#194#194+ClearStriMess(196, 21)+
  #180' '#195#180);
      for WritArea38 := 6 to ScreenRows - 3 do                        { Allow for the current screen height. }
      begin
        ColoSeleUpdateColoSele14(53, WritArea38Value, #179#179);
      end;
      ColoSeleUpdateColoSele14(30, ScreenRows - 2, ClearStriMess(196, 48));
      ColoSeleUpdateColoSele14(53, ScreenRows - 2, #193#193);
      ColoSeleUpdateColoSele9(30, 5, CostArea22);
      ColoSeleUpdateColoSele9(77, 5, CostArea22);
      ColoSeleUpdateColoSele16(30, 4, CostArea21, 'Name              Size    Name              Size');
    end
    else
    begin
      ColoSeleUpdateColoSele14(28, 5, #195+ClearStriMess(196, 50)+#180);
      ColoSeleUpdateColoSele14(76, 5, #180' '#195);
      ColoSeleUpdateColoSele14(53, ScreenRows - 2, #196#196);
      ColoSeleUpdateColoSele16(30, 4, CostArea21, 'Name          Date      Time     Size Attr  -=> ');
    end;
    SizeFileUpdateSizeFile;
  end;

  {$F+}
  procedure ClosRes9UpdateClosRes915;
  begin
    if ClosArea126 <> 0 then
    begin
      ClosArea125Flag := ClosArea125 = 0;
      UpdateClosRes9;
      ClosRes9UpdateClosRes911(1);
      ClosRes9UpdateClosRes96(0);
      ClosArea125Flag := ClosArea125 = 0;
      UpdateClosRes9;
      ClosRes9UpdateClosRes911(1);
    end
    else
    begin
      UpdateClosRes9;
      ClosRes9UpdateClosRes911(0);
      UpdateClosRes9;
      ClosRes9UpdateClosRes911(1);
    end;
  end;

  {$F+}
  function GetClosRes9(InnerArg: String): Byte;
  var
    Value17: Byte;
    Value18: Byte;
    Temp42: TStr3;
    Temp43: TStr3;
    Temp44: TItems absolute Temp42;
    Temp45: TItems absolute Temp43;
  begin
    GetClosRes9 := 0;
    InnerArg := InnerArg+'  ';
    InnerArg := Copy(InnerArg, 1, 3);                                 { Extract the required part of the string. }
    for Value17 := 1 to Value do
    begin
      Temp42 := StriMessClearStriMess(PFields7(Addr3)^[Value17], 3);
      Temp43 := InnerArg;
      for Value18 := 1 to 3 do
      begin
        if Temp44[Value18] = 63 then
        begin
          Temp45[Value18] := 63;
        end;
      end;
      if Temp43=Temp42 then
      begin
        GetClosRes9 := Value17;
        Break;
      end;
    end;
  end;

  {$F+}
  procedure ClosRes9UpdateClosRes917;
    {$F+}
    procedure ClosRes9UpdateClosRes916;
    begin
      SetuArea9 := ClosArea47 + 1;
      while (PFields12(Addr)^.v[SetuArea9].v <> FidoArea4) and (SetuArea9 <= Dispatch25) do
      begin
        Inc(SetuArea9);
      end;
      if SetuArea9 > Dispatch25 then
      begin
        SetuArea9 := 1;
        while (PFields12(Addr)^.v[SetuArea9].v <> FidoArea4) and (SetuArea9 <= Dispatch25) do
        begin
          Inc(SetuArea9);
        end;
      end;
      if Dispatch25 + 1 <> SetuArea9 then
      begin
        ClosArea47 := SetuArea9;
        ClosRes9UpdateClosRes98;
      end
      else if FileArea45 <> 0 then
      begin
        WritReseUpdateWritRese12;
      end;
    end;

  begin
    if (LastKey = 293) and (DosUti26GetDosUti266 <> 0) then           { Check the keyboard input. }
    begin
      DosUti26UpdateDosUti268;
      ClosArea62 := 0;
    end
    else
    begin
      for WritArea38Index := 1 to 26 do
      begin
        if LetterScansView[WritArea38] = LastKey - 256 then
        begin
          FidoArea4 := WritArea38 + 64;
          ClosRes9UpdateClosRes916;
          WritArea38 := 27;
          LastKey := 0;                                               { Check the keyboard input. }
          Exit;
        end;
      end;
      if (LastKey >= 376) and (LastKey <= 385) then
      begin
        if LastKey = 385 then
        begin
          LastKey := 375;
        end;
        FidoArea4 := LastKey - 327;                                   { Check the keyboard input. }
        ClosRes9UpdateClosRes916;
        LastKey := 0;
      end
      else
      begin
      end;
    end;
  end;

  {$F+}
  procedure ClosRes9UpdateClosRes918;
  begin
    if ClosArea126 <> 0 then
    begin
      UpdateClosRes9;
      ClosArea125Flag := ClosArea125 = 0;
      ClosRes9UpdateClosRes98;
      ClosRes9UpdateClosRes96(0);
      UpdateClosRes9;
      ClosArea125Flag := ClosArea125 = 0;
    end;
    ClosRes9UpdateClosRes98;
  end;

  {$F+}
  procedure ClosRes9SetClose;
  var
    Value12: Byte;
    Temp24: TByteArray1;
  begin
    WriteMemory(CentreCol - 38, 5, CentreCol + 39, 16, InfoArea7, InfoArea7, 3, 1, InfoArea8, ' Favourite paths ');
    for Value12 := 1 to 10 do
    begin
      ColoSeleUpdateColoSele16(2, Value12, InfoArea8, Copy(StriMessGetStriMess(Value12, 2), 2, 1));
      ColoSeleUpdateColoSele14(5, Value12, Temp11.v[Value12]);
    end;
    LastKey := GetDosUti27;                                           { Check the keyboard input. }
    if LastKey = 27 then
    begin
      LastKey := 0;
    end;
    ColoSeleUpdateColoSele28;
  end;

begin
  Dispatch3 := 0;
  Addr4 := nil;
  Addr5 := nil;
  Addr6 := nil;
  Dispatch25 := 0;
  Num := 0;
  Addr7 := nil;
  Addr8 := nil;
  Addr9 := nil;
  Num2 := 0;
  LastKey := 0;                                                       { Check the keyboard input. }
  if MaxAvail>63488 then
  begin
    GetMem(Addr, 23552);
    GetMem(Addr2, 23552);
  end
  else
  begin
    TermKeysUpdateTermKeys8('Need more memory for filemanager', 1);
    Exit;
  end;
  SizeFileUpdateFile(Arg);
  UpdateName;
  Value2 := ScreenRows - 8;                                           { Allow for the current screen height. }
  ClosArea76 := ClosArea131;
  GetMem(Addr3, 6500);
  ClosRes9ReadClose;
  if MainArea6Value <> 0 then
  begin
    ShellDirectory := StriMessGetStriMess23(ClosArea64);
  end;
  if Arg = 0 then
  begin
    if ClosArea125 <> 0 then
    begin
      UpdateClosRes9;
    end;
    ClosArea125 := 0;
    if SetuArea83 = 0 then
    begin
      ShellDirectory := StriMessGetStriMess23(ClosArea64);
    end
    else if (ClosArea103 <> 92) and (ClosArea104Value <> 58) then
    begin
      ShellDirectory := PhonArea18Text+SetuArea83Text;
    end
    else
    begin
      ShellDirectory := SetuArea83Text;
    end;
  end;
  FillChar(Value4, 26, 0);                                            { Initialise the work area. }
  Value4 := 1;
  Temp8.v := 1;
  ClosRes9UpdateClosRes915;
  for WritArea41 := 3 to 26 do
  begin
    WritArea42 := Longint(1) shl WritArea41;
    if PbSeArea55 and WritArea42<>0 then
    begin
      if ClosRe10GetClosRe103(WritArea41Value)<>-1 then
      begin
        Temp9[WritArea41Word] := 1;
      end
      else
      begin
        Temp9[WritArea41Word] := 0;
      end;
    end;
  end;
  ClosRes9UpdateClosRes99;
  Assign(Temp7, PhonArea17+'FAV');                                    { Associate the file with its DOS name. }
  Reset(Temp7, 610);
  if IOResult = 0 then
  begin
    Read(Temp10, Value5);
    if IOResult = 0 then
    begin
    end;
    {$I+}Close(Temp7);
  end
  else
  begin
    FillChar(Value5, 610, 0);                                         { Initialise the work area. }
  end;
  repeat
    DosUti26UpdateDosUti2611('FILEMANA.HLP', '');
    if SetuArea35 <> 0 then
    begin
      ColoSeleUpdateColoSele16(30, ScreenRows - 2, ModeArea44, 'Q = Quiet');
    end
    else
    begin
      ClosRes9UpdateClosRes912;
    end;
    DosUti28ReadTimeDosUti28(6);
    CostArea := 1;
    LastKey := 0;                                                     { Check the keyboard input. }
    repeat
      if DosUti26GetDosUti266 <> 0 then
      begin
        ClosRes9SetClose;
      end;
      if KeyReady <> 0 then
      begin
        LastKey := GetDosUti27;
      end;
      TimeSlicUpdateTimeSlic;
    until LastKey <> 0;                                               { Check the keyboard input. }
    if (LastKey >= 48) and (LastKey <= 57) then
    begin
      if LastKey = 48 then
      begin
        Inc(LastKey, 10);
      end;
      ShellDirectory := Temp11.v[LastKey - 48];
      ClosArea43 := 0;
      ClosArea47 := 1;
      ClosArea49 := 1;
      ClosRes9UpdateClosRes911(1);
      LastKey := 0;                                                   { Check the keyboard input. }
    end
    else if (LastKey >= 1) and (LastKey <= 26) and (DosUti26GetDosUti263 <> 0) then
    begin
      {$I-}GetDir(DosUArea15, ShellDirectory);
      ShellDirectory := StriMessGetStriMess23(ClosArea127Text);
      ClosArea43 := 0;
      ClosArea47 := 1;
      ClosArea49 := 1;
      ClosRes9UpdateClosRes911(1);
      LastKey := 0;                                                   { Check the keyboard input. }
    end
    else if (Arg = 0) and (LastKey = 13) and (PFields6(Addr)^.v[ClosArea47].v and 16 = 16) then
    begin
      WritArea38 := 0;
      for SetuArea9 := 1 to Dispatch25 do
      begin
        if PFields(Addr)^[SetuArea9].v <> 0 then
        begin
          Inc(WritArea38);
        end;
      end;
      if WritArea38 = 0 then
      begin
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    end
    else if (Arg = 2) and (LastKey = 13) then
    begin
      if PFields6(Addr)^.v[ClosArea47].v and 16 = 16 then
      begin
        LastKey := 0;
      end;
    end
    else if (Value > 0) and not (Arg in [0, 2]) and (LastKey = 13) and (PFields6(Addr)^.v[ClosArea47].v and 16
<> 16) then
    begin
      WritArea38 := Pos('.', PFields2(Addr)^.v[ClosArea47]);          { Locate the text in the string. }
      if WritArea38 <> 0 then
      begin
        LogCArea2Text := Copy(PFields2(Addr)^.v[ClosArea47], WritArea38 + 1, 3);
        SetuArea9 := GetClosRes9(LogCArea2Text);
        if SetuArea9 <> 0 then
        begin
          LogCArea2Text := PFields11(Addr3)^.v[SetuArea9];
          if Pos('@LIST', StriHelpGetStriHelp12(LogCArea2Text)) <> 0 then
          begin
            ReadReseGetReadRese2(ClosArea127Text+PFields2(Addr)^.v[ClosArea47], 0, 0, 0);
          end
          else
          begin
            ClosArea148 := PFields2(Addr2)^.v[ClosArea48];
            KeysArea40 := PFields2(Addr)^.v[ClosArea47];
            ClosArea149View := StriMessGetStriMess24(ClosArea130Text);
            ClosArea151 := StriMessGetStriMess24(ClosArea127Text);
            DownArea8View := ClosArea127Text+PFields2(Addr)^.v[ClosArea47];
            ChangeClosRe10(ClosArea127Text);
            if RunExternalProgram('', ClosRes9WriteWrite(PFields11(Addr3)^.v[SetuArea9]), 0, 0, 0) <> 0 then
            begin
            end;
            GetDir(0, ShellDirectory);                                { Save the current directory. }
            ShellDirectory := StriMessGetStriMess23(ClosArea127Text);
            ClosRes9UpdateClosRes915;
          end;
        end;
      end;
    end
    else if (LastKey <> 27) and (LastKey <> 13) then
    begin
      if (Dispatch25 > 0) and (LastKey > 256) then
      begin
        ClosRes9UpdateClosRes917;
      end;
      case LastKey of                                                 { Check the keyboard input. }
        81, 113:
          begin
            if SetuArea35 <> 0 then
            begin
              ClosArea132Flag := ClosArea132 = 0;
              if ClosArea132 <> 0 then
              begin
                SizeFileUpdateFile2(Arg);
              end
              else
              begin
                ColoSeleUpdateColoSele11(1, 6, 27, 8, 32);
                ColoSeleUpdateColoSele11(1, 10, 27, 23, 32);
              end;
              ClosRes9UpdateClosRes97;
            end;
          end;
        328:
          begin
            ClosRes9UpdateClosRes913;
          end;
        336:
          begin
            ClosRes9UpdateClosRes914;
          end;
        329:
          begin
            if ClosArea47Index > 1 then
            begin
              Dec(ClosArea47, Value2);
              if ClosArea47Index < 1 then
              begin
                ClosArea47 := 1;
              end;
              ClosArea49 := 1;
              ClosRes9UpdateClosRes98;
            end;
          end;
        337:
          begin
            if Longint(ClosArea47Index)<Dispatch25 then
            begin
              Inc(ClosArea47, Value2);
              if Longint(ClosArea47Index)>Dispatch25 then
              begin
                ClosArea47 := Dispatch25;
              end;
              if Value2 < Dispatch25 then
              begin
                ClosArea49 := Value2;
              end
              else
              begin
                ClosArea49 := Dispatch25;
              end;
              ClosRes9UpdateClosRes98;
            end;
          end;
        327:
          begin
            if ClosArea47Index > 1 then
            begin
              ClosArea47 := 1;
              ClosArea49 := 1;
              ClosRes9UpdateClosRes98;
            end;
          end;
        335:
          begin
            if Longint(ClosArea47Index)<Dispatch25 then
            begin
              if Value2 < Dispatch25 then
              begin
                ClosArea49 := Value2;
              end
              else
              begin
                ClosArea49 := Dispatch25;
              end;
              ClosArea47 := Dispatch25;
              ClosRes9UpdateClosRes98;
            end;
          end;
        331:
          begin
            if (ClosArea127 > 3) or (ClosArea127 <> 0) and (ClosArea129Value <> 58) then
            begin
              WritArea38 := ClosArea127 - 1;
              while (WritArea38 > 1) and not (ClosArea127View[WritArea38 - 1] in [58, 92]) do
              begin
                Dec(WritArea38);
              end;
              { Extract the required part of the string. }
              LogCArea2Text := StriMessGetStriMess24(Copy(ClosArea127Text, WritArea38, 255));
              Delete(ClosArea127Text, WritArea38, 255);
              ShellDirectory := StriMessGetStriMess23(ClosArea127Text);
              ClosArea47 := 1;
              ClosArea49 := 1;
              ClosRes9UpdateClosRes911(0);
              for WritArea38 := 1 to Dispatch25 do
              begin
                if PFields2(Addr)^.v[WritArea38]=LogCArea2Text then
                begin
                  ClosArea47 := WritArea38;
                  for WritArea38Index := 1 to 8 do
                  begin
                    if ClosArea95View[WritArea38]=LogCArea2Text then
                    begin
                      ClosArea49 := ClosArea94View2[WritArea38].v;
                      ClosArea95View2[WritArea38].v := 0;
                    end;
                  end;
                  WritArea38 := Dispatch25;
                end;
              end;
              ClosRes9UpdateClosRes98;
            end;
          end;
        333:
          begin
            if PFields6(Addr)^.v[ClosArea47].v and 16 = 16 then
            begin
              ShellDirectory := ClosArea127Text+PFields2(Addr)^.v[ClosArea47]+'\';
              Inc(ClosArea43);
              if ClosArea43View > 8 then
              begin
                ClosArea43 := 1;
              end;
              ClosArea95View3[ClosArea43View].v := PFields2(Addr)^.v[ClosArea47];
              ClosArea94View2[ClosArea43View].v := ClosArea49Value;
              ClosArea47 := 1;
              ClosArea49 := 1;
              ClosRes9UpdateClosRes911(1);
            end;
          end;
        92:
          begin
            ClosArea43 := 0;
            ShellDirectory := Copy(ClosArea127Text, 1, 2)+'\';        { Extract the required part of the string. }
            ClosRes9UpdateClosRes911(1);
          end;
        42:
          begin
            if Dispatch25 > 0 then
            begin
              for WritArea38 := 1 to Dispatch25 do
              begin
                if PFields6(Addr)^.v[WritArea38].v and 16 <> 16 then
                begin
                  PFields13(Addr)^[WritArea38].v := PFields(Addr)^[WritArea38].v = 0;
                end;
              end;
              ClosRes9UpdateClosRes98;
            end;
          end;
        43:
          begin
            if Dispatch25 > 0 then
            begin
              for WritArea38 := 1 to Dispatch25 do
              begin
                if PFields6(Addr)^.v[WritArea38].v and 16 <> 16 then
                begin
                  PFields(Addr)^[WritArea38].v := 1;
                end;
              end;
              ClosRes9UpdateClosRes98;
            end;
          end;
        45:
          begin
            if Dispatch25 > 0 then
            begin
              for WritArea38 := 1 to Dispatch25 do
              begin
                if PFields6(Addr)^.v[WritArea38].v and 16 <> 16 then
                begin
                  PFields(Addr)^[WritArea38].v := 0;
                end;
              end;
              ClosRes9UpdateClosRes98;
            end;
          end;
        271, 9:
          begin
            ClosRes9UpdateClosRes96(0);
            ClosArea125Flag := ClosArea125 = 0;
            UpdateClosRes9;
            UpdateName;
            UpdateSizeFile;
            ClosRes9UpdateClosRes99;
            ClosRes9UpdateClosRes910;
            if ClosArea126 <> 0 then
            begin
              ClosRes9UpdateClosRes97;
              if ClosArea128 in [65..66] then
              begin
                ClosRes9UpdateClosRes911(1);
              end
              else
              begin
                ClosRes9UpdateClosRes96(1);
              end;
            end
            else if ClosArea128 in [65..66] then
            begin
              ClosRes9UpdateClosRes911(1);
            end
            else
            begin
              ClosRes9UpdateClosRes98;
            end;
            ChangeClosRe10(ClosArea127Text);
          end;
        338, 32:
          begin
            if DownArea6Value = 1 then
            begin
              DialogsUpdateMenu;
            end
            else if (Dispatch25 > 0) and ((DialogsGetDialogs21(DownArea28) <> 0) and (Arg = 0) or (Arg = 1)) then
            begin
              if PFields6(Addr)^.v[ClosArea47].v and 16 <> 16 then
              begin
                PFields13(Addr)^[ClosArea47].v := PFields(Addr)^[ClosArea47].v = 0;
                ClosRes9UpdateClosRes97;
                ClosRes9UpdateClosRes95(ClosArea49, ClosArea47);
                ClosRes9UpdateClosRes96(1);
              end;
              { Locate the text in the string. }
              if (PFields(Addr)^[ClosArea47].v <> 0) and (Pos('.GIF', PFields2(
Addr)^.v[ClosArea47]) <> 0) then
              begin
                ClosArea148 := PFields2(Addr)^.v[ClosArea47];
              end
              else
              begin
                ClosArea148Value := 0;
              end;
              if ClosArea101 <> 0 then
              begin
                ClosRes9UpdateClosRes914;
              end;
              if (KeyReady = 0) and (ClosArea148Value <> 0) and (ClosRes9SetReset2(ClosArea148) <> 0) then
              begin
                if (ClosArea126 <> 0) and (ClosArea125 <> 0) then
                begin
                  WritArea38 := 56;
                end
                else
                begin
                  WritArea38 := 30;
                end;
                ColoSeleUpdateColoSele16(WritArea38Value, ScreenRows - 2, CostArea22, ' '+Temp12+Temp13.v+' '+
  StriMessGetStriMess2(Num3)+'x'+StriMessGetStriMess2(Dispatch28)+
'x'+StriMessGetStriMess2(Num4)+' ');
                while KeyReady = 0 do
                begin
                  TimeSlicUpdateTimeSlic;
                end;
                ColoSeleUpdateColoSele16(WritArea38Value, ScreenRows - 2, CostArea20, ClearStriMess(196, 23));
              end;
            end;
          end;
        83, 115:
          begin
            Inc(ClosArea123);
            if ClosArea123 > 5 then
            begin
              ClosArea123 := 1;
            end;
            UpdateSizeFile;
            if ClosArea123 = 5 then
            begin
              ClosRes9UpdateClosRes911(1);
            end
            else
            begin
              ClosRes9UpdateClosRes94;
              ClosRes9UpdateClosRes98;
            end;
          end;
        84, 116:
          begin
            SetuArea9 := DosUti26GetDosUti2614(22, 14, CostArea22, SetuArea17, 5, 65535, ClosArea76Value);
            if ClosArea76 < 1 then
            begin
              ClosArea76 := 1;
            end;
            ClosArea131 := ClosArea76;
            ColoSeleUpdateColoSele14(22, 14, StriMessGetStriMess(ClosArea76, 5));
            ClosRes9UpdateClosRes98;
          end;
        75, 107:
          begin
            LogCArea2Text := ClosArea45;
            SetuArea9 := WritReseGetWritRese2(8, 2, 12, LogCArea2Text);
            if ClosArea45<>LogCArea2Text then
            begin
              ClosArea45View := LogCArea2Text;
              ClosArea49 := 1;
              ClosArea47 := 1;
              ClosRes9UpdateClosRes911(1);
            end;
            ClosRes9UpdateClosRes96(1);
          end;
        80, 112:
          begin
            repeat
              LogCArea2Text := ClosArea127Text;
              KeyTAreaValue := 0;
              SetuArea9 := WritReseGetWritRese2(27, 2, 51, LogCArea2Text);
            until TermScrFindDirectory(StriMessGetStriMess23(FExpand(LogCArea2Text))) <> 0;
            if ClosArea127Text<>LogCArea2Text then
            begin
              ClosArea43 := 0;
              ShellDirectory := StriMessGetStriMess23(FExpand(LogCArea2Text));
              ClosArea49 := 1;
              ClosArea47 := 1;
              ClosRes9UpdateClosRes915;
            end;
            ClosRes9UpdateClosRes96(1);
          end;
        65, 97:
          begin
            if Dispatch25 > 0 then
            begin
              WriteMemory(CentreCol - 13, 6, CentreCol + 13, 13, CostArea20, CostArea21, 3, 1, HostArea15, ' '+PFields2(
  Addr)^.v[ClosArea47]+
' ');
              CostArea99 := CostArea21;
              ColoSeleUpdateColoSele14(2, 1, 'Read only');
              ColoSeleUpdateColoSele14(2, 2, 'Hidden');
              ColoSeleUpdateColoSele14(2, 3, 'System');
              ColoSeleUpdateColoSele14(2, 4, 'Archive');
              ColoSeleUpdateColoSele14(2, 5, 'Time');
              ColoSeleUpdateColoSele14(2, 6, 'Date');
              CostArea99 := CostArea20;
              ColoSeleUpdateColoSele11(12, 1, 12, 6, CostArea5);
              ColoSeleUpdateColoSele14(12, 0, Chr(CostArea3));
              ColoSeleUpdateColoSele14(12, 7, Chr(CostArea4));
              CostArea99 := CostArea22;
              ClosArea71 := PFields6(Addr)^.v[ClosArea47].v;
              if ClosArea71 and 16 = 16 then
              begin
                DownArea22 := 4;
              end
              else
              begin
                DownArea22 := 6;
              end;
              WritArea41 := PFields4(Addr)^.v[ClosArea47].v;
              ProtArea3 := 1;
              repeat
                ColoSeleUpdateColoSele14(14, 1, StriMessGetStriMess27(Ord(ClosArea71 and 1 = 1)));
                ColoSeleUpdateColoSele14(14, 2, StriMessGetStriMess27(Ord(ClosArea71 and 2 = 2)));
                ColoSeleUpdateColoSele14(14, 3, StriMessGetStriMess27(Ord(ClosArea71 and 4 = 4)));
                ColoSeleUpdateColoSele14(14, 4, StriMessGetStriMess27(Ord(ClosArea71 and 32 = 32)));
                { Separate the DOS date and time. }
                UnpackTime(PFields4(Addr)^.v[ClosArea47].v, DateTime(TimeArea14View));
                LogCArea2Text := StriMessGetStriMess3(TimeArea16, 2)+DosUArea26+StriMessGetStriMess3(TimeArea17, 2)+
  DosUArea26+StriMessGetStriMess3(TimeArea18, 2);
                ColoSeleUpdateColoSele14(14, 5, LogCArea2Text);
                DownArea23Text := StriMessGetStriMess3(TimeArea14, 4)+ClosArea63+StriMessGetStriMess3(FileArea102, 2)+
  ClosArea63+StriMessGetStriMess3(TimeArea15, 2);
                ColoSeleUpdateColoSele14(14, 6, DownArea23Text);
                LastKey := DosUti26ClearDosUti26(1, DownArea22, ProtArea3, CostArea23, 1, 11, 0);
                if LastKey <> 27 then
                begin
                  case ProtArea3 of
                    1:
                      begin
                        if ClosArea71 and 1 = 1 then
                        begin
                          ClosArea71 := ClosArea71 and 254;
                        end
                        else
                        begin
                          ClosArea71 := ClosArea71 or 1;
                        end;
                      end;
                    2:
                      begin
                        if ClosArea71 and 2 = 2 then
                        begin
                          ClosArea71 := ClosArea71 and 253;
                        end
                        else
                        begin
                          ClosArea71 := ClosArea71 or 2;
                        end;
                      end;
                    3:
                      begin
                        if ClosArea71 and 4 = 4 then
                        begin
                          ClosArea71 := ClosArea71 and 251;
                        end
                        else
                        begin
                          ClosArea71 := ClosArea71 or 4;
                        end;
                      end;
                    4:
                      begin
                        if ClosArea71 and 32 = 32 then
                        begin
                          ClosArea71 := ClosArea71 and 223;
                        end
                        else
                        begin
                          ClosArea71 := ClosArea71 or 32;
                        end;
                      end;
                    5, 6:
                      begin
                        if ProtArea3 = 5 then
                        begin
                          { Check the keyboard input. }
                          LastKey := WritReseGetWritRese2(14, 5, 8, LogCArea2Text);
                        end
                        else
                        begin
                          LastKey := WritReseGetWritRese2(14, 6, 10, DownArea23Text);
                        end;
                        if LastKey = 13 then
                        begin
                          if ProtArea3 = 5 then
                          begin
                            { Extract the required part of the string. }
                            TimeArea16 := Word(StriMessGetStriMess5(Copy(LogCArea2Text, 1, 2)));
                            TimeArea17 := Word(StriMessGetStriMess5(Copy(LogCArea2Text, 4, 2)));
                            TimeArea18 := Word(StriMessGetStriMess5(Copy(LogCArea2Text, 7, 2)));
                          end
                          else
                          begin
                            TimeArea14 := Word(StriMessGetStriMess5(Copy(DownArea23Text, 1, 4)));
                            FileArea102 := Word(StriMessGetStriMess5(Copy(DownArea23Text, 6, 2)));
                            TimeArea15 := Word(StriMessGetStriMess5(Copy(DownArea23Text, 9, 2)));
                          end;
                          { Pack the date and time for DOS. }
                          PackTime(DateTime(TimeArea14View), PFields4(Addr)^.v[ClosArea47].v);
                          Assign(ImpoArea17, ClosArea127Text+PFields2(Addr)^.v[ClosArea47]);
                          Reset(ImpoArea17, 128);
                          if IOResult = 0 then
                          begin
                            SetFTime(ImpoArea17, PFields4(Addr)^.v[ClosArea47].v);
                            Close(ImpoArea17);
                            Reset(ImpoArea17, 128);
                            GetFTime(ImpoArea17, PFields4(Addr)^.v[ClosArea47].v);
                            Close(ImpoArea17);
                            if IOResult = 0 then                      { Check the file operation. }
                            begin
                            end;
                          end;
                        end;
                        LastKey := 0;
                      end;
                  end;
                end;
              until LastKey = 27;
              ColoSeleUpdateColoSele28;
              if (PFields6(Addr)^.v[ClosArea47].v <> ClosArea71) or (PFields4(
Addr)^.v[ClosArea47].v<>WritArea41) then
              begin
                { Associate the file with its DOS name. }
                Assign(ImpoArea17, ClosArea127Text+PFields2(Addr)^.v[ClosArea47]);
                SetFAttr(ImpoArea17, ClosArea71 and 239);
                ClosRes9UpdateClosRes911(1);
              end;
            end;
          end;
        67, 99, 77, 109:
          begin
            if (Dispatch25 > 0) and (PFields6(Addr)^.v[ClosArea47].v and 16 <> 16) or (Dispatch3 > 0) then
            begin
              DownArea21Word := LastKey;                              { Check the keyboard input. }
              if (DownArea21Word = 77) or (DownArea21Word = 109) then
              begin
                ImpoArea := 1;
              end
              else
              begin
                ImpoArea := 0;
              end;
              if Dispatch3 = 0 then
              begin
                LogCArea2Text := ClosArea130Text+PFields2(Addr)^.v[ClosArea47];
                if TermKeysGetTermKeys18(LogCArea2, ' Enter filename or path to copy file to (PRN) ', 0) <> 0 then
                begin
                  ClosArea66 := 0;
                  DialArea6 := 0;
                  if ChangeFileText(LogCArea2Text) <> 0 then
                  begin
                    LogCArea2Text := StriMessGetStriMess23(LogCArea2Text)+PFields2(Addr)^.v[ClosArea47];
                  end;
                  { Check the DOS return code. }
                  if (ImpoArea <> 0) and ((DosStatus = 0) or (DosStatus = 18) or (DosStatus = 3)) and (SetFileText(
ClosArea127Text+PFields2(Addr)^.v[ClosArea47], LogCArea2Text, DownArea21Value) = 0) and (Chr(ClosArea128)=Copy(FExpand(
  LogCArea2Text), 1, 1))
then
                  begin
                    Assign(ImpoArea17, ClosArea127Text+PFields2(Addr)^.v[ClosArea47]);
                    FindFirst(LogCArea2Text, 32, SearchRec(ModeArea76View));
                    if DosStatus = 0 then
                    begin
                      if DialogsGetDialogs11('Overwrite: '+LogCArea2Text, 0, 1) <> 0 then
                      begin
                        Assign(ClosArea145, LogCArea2Text);           { Associate the file with its DOS name. }
                        Erase(ClosArea145);
                        Rename(ImpoArea17, LogCArea2Text);
                      end;
                    end
                    else
                    begin
                      Rename(ImpoArea17, LogCArea2Text);
                    end;
                    KeysArea22 := IOResult;
                    if KeysArea22 <> 0 then
                    begin
                      TermKeysUpdateTermKeys8(FormatDialogsError(KeysArea22), 1);
                    end;
                  end
                  else
                  begin
                    if (DialogsGetDialogs22(ClosArea127Text+PFields2(Addr)^.v[ClosArea47], LogCArea2Text,
PFields5(Addr)^.v[ClosArea47].v, 1) <> 0) and (ImpoArea <> 0) then
                    begin
                      SetClosRes9(ClosArea47);
                    end;
                    ColoSeleUpdateColoSele28;
                  end;
                  ClosRes9UpdateClosRes915;
                end;
              end
              else
              begin
                LogCArea2Text := ClosArea130Text;
                DownArea21Word := LastKey;                            { Check the keyboard input. }
                if TermKeysGetTermKeys18(LogCArea2, ' Enter path to copy/move tagged files to ', 0) <> 0 then
                begin
                  LogCArea2Text := StriMessGetStriMess23(FExpand(LogCArea2Text));
                  WritArea38 := Dispatch25;
                  LastKey := 0;
                  ClosArea66 := 0;
                  DialArea6 := 0;
                  LogCAreaValue := 1;
                  while (LastKey <> 27) and (WritArea38 >= 1) do
                  begin
                    if PFields(Addr)^[WritArea38].v <> 0 then
                    begin
                      if (ImpoArea <> 0) and (ClosArea127Text<>LogCArea2Text) and (SetFileText(ClosArea127Text+PFields2(
Addr)^.v[WritArea38], LogCArea2Text+PFields2(Addr)^.v[WritArea38], WritArea39) = 0) and (Chr(ClosArea128)=Copy(FExpand(
  LogCArea2Text), 1,
1)) then
                      begin
                        { Associate the file with its DOS name. }
                        Assign(ImpoArea17, ClosArea127Text+PFields2(Addr)^.v[WritArea38]);
                        Rename(ImpoArea17, LogCArea2Text+PFields2(Addr)^.v[WritArea38]);
                        KeysArea22 := IOResult;
                        if KeysArea22 <> 0 then
                        begin
                          Assign(ClosArea145, LogCArea2Text+PFields2(Addr)^.v[WritArea38]);
                          if ClosArea66 <> 0 then
                          begin
                            Erase(ClosArea145);
                            Rename(ImpoArea17, LogCArea2Text+PFields2(Addr)^.v[WritArea38]);
                            KeysArea22 := IOResult;                   { Check the file operation. }
                          end
                          else
                          begin
                            KeysArea22 := 0;
                            ClosArea71 := DialogsGetDialogs13(LogCArea2Text+PFields2(Addr)^.v[WritArea38]+' exists',
  'Overwrite',
'Overwrite all', 'Skip', 0, 1);
                            case ClosArea71 of
                              0:
                                begin
                                  LastKey := 27;                      { Check the keyboard input. }
                                end;
                              1:
                                begin
                                  Erase(ClosArea145);
                                  Rename(ImpoArea17, LogCArea2Text+PFields2(Addr)^.v[WritArea38]);
                                  KeysArea22 := IOResult;
                                end;
                              2:
                                begin
                                  ClosArea66 := 1;
                                  Erase(ClosArea145);                 { Remove the file from disk. }
                                  Rename(ImpoArea17, LogCArea2Text+PFields2(Addr)^.v[WritArea38]);
                                  KeysArea22 := IOResult;
                                end;
                              3:
                                begin
                                  LastKey := 0;
                                end;
                            end;
                          end;
                        end;
                        if KeysArea22 <> 0 then
                        begin
                          TermKeysUpdateTermKeys8(FormatDialogsError(KeysArea22), 1);
                        end;
                      end
                      else
                      begin
                        ClosArea72 := DialogsGetDialogs22(ClosArea127Text+PFields2(Addr)^.v[WritArea38], LogCArea2Text+
PFields2(Addr)^.v[WritArea38], PFields5(Addr)^.v[WritArea38].v, LogCAreaValue);
                        LogCAreaValue := 0;
                        { Check the keyboard input. }
                        if (ClosArea72 <> 0) and (LastKey <> 27) and (ImpoArea <> 0) and ((DownArea21Word = 77) or (
  DownArea21Word = 109)) then
                        begin
                          SetClosRes9(WritArea38);
                        end;
                      end;
                    end;
                    Dec(WritArea38);
                  end;
                  if LogCAreaValue = 0 then
                  begin
                    ColoSeleUpdateColoSele28;
                  end;
                  ClosRes9UpdateClosRes915;
                end;
              end;
            end;
          end;
        82, 114:
          begin
            if Dispatch25 > 0 then
            begin
              LogCArea2Text := PFields2(Addr)^.v[ClosArea47];
              if (TermKeysGetTermKeys18(LogCArea2, 'Rename', 1) <> 0) and (LogCArea2Text<>PFields2(Addr)^.v[ClosArea47])
  then
              begin
                { Associate the file with its DOS name. }
                Assign(ImpoArea17, ClosArea127Text+PFields2(Addr)^.v[ClosArea47]);
                Rename(ImpoArea17, ClosArea127Text+LogCArea2Text);
                if IOResult <> 0 then
                begin
                  TermKeysUpdateTermKeys8('Could not rename', 1);
                end;
                ClosRes9UpdateClosRes911(1);
              end;
            end;
          end;
        87, 119:
          begin
            ClosRes9UpdateClosRes96(0);
            ClosArea126Flag := ClosArea126 = 0;
            UpdateName;
            ClosRes9UpdateClosRes918;
          end;
        339, 68, 100:
          begin
            if Dispatch25 > 0 then
            begin
              if Dispatch3 = 0 then
              begin
                if PFields6(Addr)^.v[ClosArea47].v and 16 <> 16 then
                begin
                  if DialogsGetDialogs11('Delete '+PFields2(Addr)^.v[ClosArea47], 0, 1) <> 0 then
                  begin
                    SetClosRes9(ClosArea47);
                    if ClosArea127Text=ClosArea130Text then
                    begin
                      ClosRes9UpdateClosRes915;
                    end
                    else
                    begin
                      ClosRes9UpdateClosRes911(1);
                    end;
                  end;
                end
                else
                begin
                  SizeFileUpdateSizeFile3(ClosArea127Text+PFields2(Addr)^.v[ClosArea47]);
                  ClosRes9UpdateClosRes915;
                end;
              end
              else if (DialogsGetDialogs11('Do you want to delete all '+StriMessGetStriMess2(Dispatch3)+' files', 0, 0)
  <> 0) and (DialogsGetDialogs11(
'Are you sure', 0, 1) <> 0) then
              begin
                WritArea38 := Dispatch25;
                LastKey := 0;                                         { Check the keyboard input. }
                while (LastKey <> 27) and (WritArea38 >= 1) do
                begin
                  if PFields(Addr)^[WritArea38].v <> 0 then
                  begin
                    SetClosRes9(WritArea38);
                  end;
                  Dec(WritArea38);
                end;
                if ClosArea127Text=ClosArea130Text then
                begin
                  ClosRes9UpdateClosRes915;
                end
                else
                begin
                  ClosRes9UpdateClosRes911(1);
                end;
              end;
            end;
          end;
        86, 118:
          begin
            if (Dispatch25 > 0) and (PFields6(Addr)^.v[ClosArea47].v and 16 <> 16) and (ReportDialogsList(
  StriMessGetStriMess13(
ClosArea127Text+PFields2(Addr)^.v[ClosArea47], [33], 1), 0) <> 0) then
            begin
              ClosRes9UpdateClosRes911(1);
            end;
          end;
        69, 101:
          begin
            if (Dispatch25 > 0) and (PFields6(Addr)^.v[ClosArea47].v and 16 <> 16) and (ReportDialogsEditor(
  StriMessGetStriMess13(
ClosArea127Text+PFields2(Addr)^.v[ClosArea47], [33], 1)) <> 0) then
            begin
              ClosRes9UpdateClosRes915;
            end;
          end;
        88, 120:
          begin
            if TermKeysFindTermKeys('TERMINAT.EXT') <> 0 then
            begin
              LogCArea2 := 0;
              if KeysArea32Value <> 58 then
              begin
                LogCArea2Text := PhonArea18Text;
              end;
              if ReportDialogsEditor(LogCArea2Text+KeysArea30Text+'TERMINAT.EXT') <> 0 then
              begin
              end;
            end
            else if ReportDialogsEditor(PhonArea17+'EXT') <> 0 then
            begin
            end;
            ClosRes9ReadClose;
            ClosRes9UpdateClosRes915;
          end;
        70, 102:
          begin
            LogCArea2 := 0;
            if TermKeysGetTermKeys18(LogCArea2, ' Enter filename or wildcard (Q.*, D:*.GIF, C:\AUTOEXEC.*) ', 0) <> 0 then
            begin
              if (LogCArea2 > 1) and (ImpoArea2 <> 58) then
              begin
                LogCArea2Text := ClosArea127Text+LogCArea2Text;
              end;
              if TermScrGetTermScr(LogCArea2, 61, 0, 1) <> 0 then
              begin
                ShellDirectory := LogCArea2Text;
                WritArea38 := ClosArea127;
                while (WritArea38 > 1) and not (ClosArea127View[WritArea38 - 1] in [58, 92]) do
                begin
                  Dec(WritArea38);
                end;
                { Extract the required part of the string. }
                DownArea51 := Copy(ClosArea127Text, WritArea38, 255);
                Delete(ClosArea127Text, WritArea38, 255);
                ShellDirectory := StriMessGetStriMess23(ClosArea127Text);
                ClosArea49 := 1;
                ClosArea47 := 1;
                ClosRes9UpdateClosRes911(1);
                for WritArea38 := 1 to Dispatch25 do
                begin
                  if DownArea51=PFields2(Addr)^.v[WritArea38] then
                  begin
                    if Arg <> 0 then
                    begin
                      PFields(Addr)^[WritArea38].v := 1;
                    end
                    else if (Arg = 0) and (DialArea26View[DownArea28].v <> 0) then
                    begin
                      PFields(Addr)^[WritArea38].v := 1;
                    end;
                    ClosArea47 := WritArea38;
                    if Value2 >= Dispatch25 then
                    begin
                      ClosArea49 := ClosArea47;
                    end
                    else if Value2<=Longint(Dispatch25) - ClosArea47Index then
                    begin
                      ClosArea49 := 1;
                    end
                    else
                    begin
                      ClosArea49 := Word(Value2 - (Longint(Dispatch25) - ClosArea47Index));
                    end;
                    ClosRes9UpdateClosRes98;
                    WritArea38 := Dispatch25;
                    ClosArea43 := 0;
                  end;
                end;
              end;
            end;
            LastKey := 0;                                             { Check the keyboard input. }
          end;
        73, 105:
          begin
            SizeFileUpdateDelay(Temp14);
          end;
        292, 74, 106:
          begin
            TermKeysUpdateDirectory(ClosArea127Text, SwapMode);
            ClosRes9UpdateClosRes915;
          end;
        78, 110:
          begin
            if MainArea6Value = 0 then
            begin
              TermKeysUpdateTermKeys7('Sending '+PFields2(Addr)^.v[ClosArea47]+'+Space');
              WritReseUpdateDial(PFields2(Addr)^.v[ClosArea47]+' ', 0);
              UpdateDosUti28(15);
              ColoSeleUpdateColoSele28;
            end;
          end;
        79, 111, 303:
          begin
            LogCArea2Text := PFields2(Addr)^.v[ClosArea47];
            CostArea := 0;
            if TermKeysGetTermKeys17(LogCArea2, ' DOS command, !M=Swap,!F,!F2=File,!D,!D2=Dir ', 73, AllCharsView) = 13
  then
            begin
              ClosArea148 := PFields2(Addr2)^.v[ClosArea48];
              KeysArea40 := PFields2(Addr)^.v[ClosArea47];
              ClosArea149View := StriMessGetStriMess24(ClosArea130Text);
              ClosArea151 := StriMessGetStriMess24(ClosArea127Text);
              DownArea8View := ClosArea127Text+PFields2(Addr)^.v[ClosArea47];
              if RunExternalProgram('', ClosRes9WriteWrite(LogCArea2Text), 0, 1, 0) <> 0 then
              begin
                GetDir(0, ShellDirectory);                            { Save the current directory. }
                ShellDirectory := StriMessGetStriMess23(ClosArea127Text);
                ClosRes9UpdateClosRes915;
              end;
            end;
            CostArea := 1;
          end;
        315..324, 350..359, 389..390, 393..394:
          begin
            if LastKey <= 324 then
            begin
              Inc(LastKey, 35);
            end
            else if LastKey >= 393 then
            begin
              Dec(LastKey, 33);
            end
            else if LastKey >= 389 then
            begin
              Dec(LastKey, 29);
            end;
            if DownArea38View2[LastKey - 349].v <> 0 then             { Check the keyboard input. }
            begin
              if StriHelpGetStriHelp12(DownArea38View[LastKey - 349])='@HELP' then
              begin
                SetupIntlUpdateSetupIntl9;
              end
              else
              begin
                ClosArea148 := PFields2(Addr2)^.v[ClosArea48];
                KeysArea40 := PFields2(Addr)^.v[ClosArea47];
                ClosArea149View := StriMessGetStriMess24(ClosArea130Text);
                ClosArea151 := StriMessGetStriMess24(ClosArea127Text);
                DownArea8View := ClosArea127Text+PFields2(Addr)^.v[ClosArea47];
                if ChangeClosRe10(ClosArea127Text) = 0 then
                begin
                  TermKeysUpdateTermKeys8('Could not change to directory', 1);
                end;
                { Check the keyboard input. }
                if RunExternalProgram('', ClosRes9WriteWrite(DownArea38View[LastKey - 349]), 0, 0, 0) <> 0 then
                begin
                end;
                GetDir(0, ShellDirectory);
                ShellDirectory := StriMessGetStriMess23(ClosArea127Text);
                ClosRes9UpdateClosRes915;
              end;
            end;
          end;
        46:
          begin
            for WritArea38Index := 3 to 26 do
            begin
              if ClosRe10GetClosRe103(WritArea38Value)<>-1 then
              begin
                Temp9[WritArea38] := 1;
              end
              else
              begin
                Temp9[WritArea38] := 0;
              end;
            end;
            ClosRes9UpdateClosRes99;
            ClosRes9UpdateClosRes915;
          end;
        85, 117:
          begin
            WritArea39Word := DialogsGetDialogs12('How to compare the windows', 'Tag files in other window',
'Tag files not in other window', 3, 1);
            if WritArea39Word <> 3 then
            begin
              for WritArea38 := 1 to Dispatch25 do
              begin
                PFields(Addr)^[WritArea38].v := 0;
              end;
              for WritArea38 := 1 to Num2 do
              begin
                PFields(Addr2)^[WritArea38].v := 0;
              end;
              if WritArea39Word = 2 then
              begin
                for WritArea38 := 1 to Dispatch25 do
                begin
                  if PFields6(Addr)^.v[WritArea38].v and 16 <> 16 then
                  begin
                    PFields(Addr)^[WritArea38].v := 1;
                  end;
                end;
                for WritArea38 := 1 to Num2 do
                begin
                  if PFields6(Addr2)^.v[WritArea38].v and 16 <> 16 then
                  begin
                    PFields(Addr2)^[WritArea38].v := 1;
                  end;
                end;
                for WritArea38 := 1 to Dispatch25 do
                begin
                  if PFields(Addr)^[WritArea38].v <> 0 then
                  begin
                    for SetuArea9 := 1 to Num2 do
                    begin
                      if PFields2(Addr)^.v[WritArea38]=PFields2(Addr2)^.v[SetuArea9] then
                      begin
                        PFields(Addr)^[WritArea38].v := 0;
                      end;
                    end;
                  end;
                end;
                for WritArea38 := 1 to Num2 do
                begin
                  if PFields(Addr2)^[WritArea38].v <> 0 then
                  begin
                    for SetuArea9 := 1 to Dispatch25 do
                    begin
                      if PFields2(Addr2)^.v[WritArea38]=PFields2(Addr)^.v[SetuArea9] then
                      begin
                        PFields(Addr2)^[WritArea38].v := 0;
                      end;
                    end;
                  end;
                end;
              end
              else
              begin
                for WritArea38 := 1 to Dispatch25 do
                begin
                  if PFields6(Addr)^.v[WritArea38].v and 16 <> 16 then
                  begin
                    for SetuArea9 := 1 to Num2 do
                    begin
                      if PFields2(Addr)^.v[WritArea38]=PFields2(Addr2)^.v[SetuArea9] then
                      begin
                        PFields(Addr)^[WritArea38].v := 1;
                      end;
                    end;
                  end;
                end;
                for WritArea38 := 1 to Num2 do
                begin
                  if PFields6(Addr2)^.v[WritArea38].v and 16 <> 16 then
                  begin
                    for SetuArea9 := 1 to Dispatch25 do
                    begin
                      if PFields2(Addr2)^.v[WritArea38]=PFields2(Addr)^.v[SetuArea9] then
                      begin
                        PFields(Addr2)^[WritArea38].v := 1;
                      end;
                    end;
                  end;
                end;
              end;
              ClosRes9UpdateClosRes918;
            end;
          end;
        66, 98:
          begin
            ShellDirectory := ClosArea130Text;
            ClosRes9UpdateClosRes915;
          end;
        90, 122:
          begin
            SizeFileUpdateSizeFile2;
          end;
      end;
      { Check the keyboard input. }
      if (LastKey <> 301) and (LastKey <> 272) and (LastKey <> 32) then
      begin
        DosUti26UpdateDosUti2610;
      end;
    end;
  until (LastKey = 13) and (Arg in [0, 2]) or (LastKey = 27) or (LastKey = 301) or (LastKey = 272);
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele28;
  if (LastKey <> 27) and (LastKey <> 301) and (LastKey <> 272) and (Arg = 0) then
  begin
    ClosRes9UpdateClosRes9;
  end;
  if LastKey = 13 then                                                { Check the keyboard input. }
  begin
    LogCArea2Text := ClosArea127Text+PFields2(Addr)^.v[ClosArea47];
  end
  else
  begin
    LogCArea2 := 0;
  end;
  FreeMem(Addr3, 6500);
  FreeMem(Addr, 23552);
  FreeMem(Addr2, 23552);                                              { Return the work area to the heap. }
  CostArea := 0;
  Rewrite(Temp7, 610);
  if IOResult = 0 then
  begin
    {$I+}Write(Temp10, Value5);
    Close(Temp7);
  end;
end;

{$F+}
procedure ChangeClosRes9(Arg: Byte);
var
  Value19: Byte;
  Temp46: TByteArray1;
begin
  Value19 := WritArea59;
  WritArea59 := 0;
  if TermKeysGetTermKeys2(4) = 0 then
  begin
    Exit;
  end;
  ClosArea62 := 0;
  ClosRes9UpdateClosRes919(Arg);
  if MainArea6Value = 0 then
  begin
    {$I-}ChDir(Copy(PhonArea17, 1, PhonArea17Value - 10));
    KeysArea22 := IOResult;                                           { Check the file operation. }
  end
  else if ChangeClosRe10(ClosArea127Text) = 0 then
  begin
    ChangeClosRe10(ClosArea130Text);
  end;
  ClosArea62 := 1;
  WritArea59 := Value19;
end;

end.
