{ File input. }
{$G+,A+}
unit ReadRese;
interface
uses TTypes, TermVars, Dos, TermCnst, SetupIntl, DosUti29, FileText, TermKeys, ClosList, DosUti26, ColoSele, DosUti28,
  DosUti27, StriMess, StriHelp, OpCrt;
type
  TItems = array[0..64999] of Byte;
  TItems2 = array[0..64999] of Char;
  TItems3 = array[0..16249] of Longint;
var
  LogCArea2Text: String absolute LogCArea2;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  AllCharsView: TSet32 absolute AllChars;
function ReadReseGetReadRese2(Arg: String; Arg2: Byte; Arg3: Byte; Arg4: Longint): Byte;
implementation

{$F+}
function ReadReseGetReadRese2(Arg: String; Arg2: Byte; Arg3: Byte; Arg4: Longint): Byte;
var
  Temp: Text;
  Value: Byte;
  Value2: Byte;
  Value3: Byte;
  Temp2: TByteArray129;
  Num: Word;
  Temp3: TByteArray258;
  Value4: Byte;
  Temp4: TByteArray3;
  Value5: Byte;
  Temp5: TByteArray237;
  Total: Longint;
  Value6: Byte;
  Temp6: TByteArray3;
  Temp7: TByteArray2;
  Total2: Longint;
  Total3: Longint;
  Total4: Longint;
  Total5: Longint;
  Temp8: TStr21;
  Num2: Word;
  Temp9: Boolean absolute Value;
  Num3: Word absolute Temp4;
  Addr: Pointer absolute Total5;
  Value7: Byte absolute Temp8;
  Value8: Byte absolute Temp;
  Total6: Longint absolute Temp7;
  Temp10: Boolean absolute Value3;
  Temp11: TStr20 absolute Temp8;
  Total7: Longint absolute Temp5;
  Temp12: TItems3 absolute Temp6;
  TextBuf: String absolute Temp3;
  Addr2: Pointer absolute Total3;
  Value9: Byte absolute Temp2;
  Temp13: TItems2 absolute Temp2;
  Temp14: TItems absolute Temp2;
  Addr3: Pointer absolute Total2;
  Value10: Byte absolute Total;
  Value11: Byte absolute Num;
  Value12: Byte absolute Arg;
  {$F+}
  function GetReadRese(InnerArg: Byte): Byte;
  var
    Temp15: TByteArray1;
  begin
    case InnerArg of
      0:
        begin
          GetReadRese := 92;
        end;
      1:
        begin
          GetReadRese := 124;
        end;
      2:
        begin
          GetReadRese := 47;
        end;
      3:
        begin
          GetReadRese := 45;
        end;
    end;
  end;

  {$F+}
  procedure UpdateReadRese(InnerArg2: Byte; InnerArg: String);
  var
    Temp16: TStr81;
    Value13: Byte;
    Temp17: TByteArray1;
    Temp18: TStr80 absolute Temp16;
    Temp19: TItems absolute InnerArg;
  begin
    if Value3 <> 0 then
    begin
      { Extract the required part of the string. }
      Temp18 := Copy(DosUti29GetDosUti29(FileTextGetFileText7(Value8) - 16), 3, 6)+'    ';
      for Value13 := 1 to 8 do
      begin
        Temp18 := Temp16+DosUti29GetDosUti293(Temp19[Value13])+' ';
      end;
      Temp18 := Temp16+'- ';
      for Value13 := 9 to 16 do
      begin
        Temp18 := Temp16+DosUti29GetDosUti293(Temp19[Value13])+' ';
      end;
      Temp18 := Temp16+'    '+InnerArg;
      ColoSeleUpdateColoSele16(1, InnerArg2, CostArea21, Temp16);
      ColoSeleUpdateColoSele10(1, InnerArg2, 6, InnerArg2, CostArea22);
      ColoSeleUpdateColoSele10(64, InnerArg2, 80, InnerArg2, ModeArea44);
    end
    else
    begin
      ColoSeleUpdateColoSele16(1, InnerArg2, CostArea21, StriMessClearStriMess(Copy(InnerArg, Num3, ScreenCols),
  ScreenCols));
    end;
  end;

  {$F+}
  function ReadReseGetReadRese: Byte;
  var
    Temp15: TByteArray1;
  begin
    ReadReseGetReadRese := Ord(FileTextGetFileText7(Value8)>=Total4);
  end;

  {$F+}
  procedure ReadReseReadRead(var InnerArg: OpenString);
  var
    Temp15: Word;
    Value14: Byte;
    Temp20: TByteArray1;
    Idx: Integer absolute Temp15;
    Temp21: Char absolute Value14;
    Value15: Byte absolute InnerArg;
    Temp22: TItems2 absolute InnerArg;
  begin
    if Value3 <> 0 then
    begin
      FillChar(Value15, 17, 0);                                       { Initialise the work area. }
      Value15 := 16;
      for Idx := 1 to 16 do
      begin
        Read(Temp, Temp22[Temp15]);
        if IOResult <> 0 then
        begin
          Break;
        end;
        if ReadReseGetReadRese <> 0 then
        begin
          Break;
        end;
      end;
    end
    else if Value <> 0 then
    begin
      FillChar(Value15, 81, 0);                                       { Initialise the work area. }
      Value15 := 80;
      for Idx := 1 to 80 do
      begin
        Read(Temp, Temp22[Temp15]);
        if IOResult <> 0 then
        begin
          Break;
        end;
        if ReadReseGetReadRese <> 0 then
        begin
          Break;
        end;
      end;
    end
    else
    begin
      if Value2 <> 0 then
      begin
        Value15 := 0;
        Temp15 := 1;
        repeat
          Read(Temp, Temp21);
          if Value14 <> 10 then
          begin
            InnerArg := InnerArg+Chr(Value14);
          end;
          Inc(Temp15);
        until (Value14 = 10) or (Value15 > 250) or (ReadReseGetReadRese <> 0) or (Temp15 > 250);
        if IOResult <> 0 then                                         { Check the file operation. }
        begin
        end;
      end
      else
      begin
        ReadLn(Temp, InnerArg);
        KeysArea22 := IOResult;
      end;
      while Pos(#9, InnerArg) <> 0 do
      begin
        Temp15 := Pos(#9, InnerArg);                                  { Locate the text in the string. }
        Delete(InnerArg, Temp15, 1);
        Insert(ClearStriMess(32, 8 - (Temp15 - 1) mod 8), InnerArg, Temp15);
      end;
    end;
  end;

  {$F+}
  procedure ReadReseReadRead2;
  var
    Value16: Byte;
    Temp15: Byte;
    Temp23: TByteArray4;
    Idx2: Integer absolute Temp23;
    Num4: Word absolute Temp23;
    Temp24: Char absolute Value16;
  begin
    Value5 := 0;
    if Value3 <> 0 then
    begin
      Total3 := FileTextGetFileText7(Value8) - 16;
      if Total3<0 then
      begin
        Addr2 := nil;
      end;
      FileTextGetFileText5(Value8, Total3);
    end
    else if Value <> 0 then
    begin
      Total3 := FileTextGetFileText7(Value8) - 80;
      if Total3<0 then
      begin
        Addr2 := nil;
      end;
      FileTextGetFileText5(Value8, Total3);
    end
    else
    begin
      Total2 := FileTextGetFileText7(Value8) - 2;
      if Total2<=0 then
      begin
        FileTextGetFileText5(Value8, 0);
      end
      else
      begin
        Value16 := 0;
        if Total2>128 then
        begin
          Total3 := Total2 - 128;
          FillChar(Value9, 128, 0);                                   { Initialise the work area. }
          FileTextGetFileText5(Value8, Total3);
          for Idx2 := 0 to 127 do
          begin
            {$I+}Read(Temp, Temp13[Num4]);
          end;
          Num4 := 128;
          repeat
            Dec(Num4);
            Value16 := Temp14[Num4];
          until (Value16 in [10, 13]) or (Num4 <= 1);
          if Num4 <= 1 then
          begin
            Value16 := 0;
            FileTextGetFileText5(Value8, Total2);
          end
          else
          begin
            if Value16 = 10 then
            begin
              Total2 := Num4 + Total3 + 1;
            end
            else
            begin
              Total2 := Num4 + Total3;
            end;
            FileTextGetFileText5(Value8, Total2);
          end;
        end;
        if Value16 = 0 then
        begin
          repeat
            Dec(Total2, 2);
            Temp15 := FileTextGetFileText5(Value8, Total2);
            Read(Temp, Temp24);
          until (Value16 in [10, 13]) or (Total2<=0);
          if Total2<=0 then
          begin
            Addr3 := nil;
            FileTextGetFileText5(Value8, Total2);
          end
          else if Value16 = 13 then
          begin
            Read(Temp, Temp24);
            if Value16 <> 10 then
            begin
              FileTextGetFileText5(Value8, Total2 + 1);
            end;
          end;
        end;
      end;
    end;
    if IOResult = 0 then                                              { Check the file operation. }
    begin
    end;
  end;

  {$F+}
  procedure ClearReadRese(InnerArg: Byte);
  var
    Value16: Byte;
  begin
    FillChar(Value10, 240, 0);                                        { Initialise the work area. }
    if InnerArg <> 0 then
    begin
      FileTextGetFileText5(Value8, 0);
    end;
    for Value16 := 1 to Value4 do
    begin
      Temp12[Value16] := FileTextGetFileText7(Value8);
      ReadReseReadRead(TextBuf);
      UpdateReadRese(Value16, TextBuf);
      if ReadReseGetReadRese <> 0 then
      begin
        if Value16 < Value4 then
        begin
          ColoSeleUpdateColoSele11(1, Value16 + 1, ScreenCols, Value4, 32);
        end;
        Break;
      end;
    end;
    Value5 := ReadReseGetReadRese;
  end;

  {$F+}
  procedure ReadReseUpdateReadRese;
  var
    Value16: Byte;
  begin
    FileTextGetFileText5(Value8, Total4 + 1);
    for Value16 := 1 to Value4 do
    begin
      ReadReseReadRead2;
    end;
    ClearReadRese(0);
  end;

  {$F+}
  procedure ReadReadRese;
  var
    Value16: Byte;
    Temp15: TByteArray1;
  begin
    FileTextGetFileText5(Value8, Total5);
    Value16 := 0;
    while (Value16 = 0) and (ReadReseGetReadRese = 0) and (KeyReady = 0) do
    begin
      ReadReseReadRead(TextBuf);
      if Pos(Temp8, StriHelpGetStriHelp12(TextBuf)) <> 0 then         { Locate the text in the string. }
      begin
        Value16 := 1;
      end;
      Inc(Num2);
      if Num2 mod 1000 = 0 then
      begin
        Num := Num2 div 1000;
        if Num = 3 then
        begin
          Num2 := 0;
        end;
        ColoSeleUpdateColoSele16(ScreenCols - 13, ScreenRows, WritArea97, Chr(GetReadRese(Value11)));
      end;
    end;
    ColoSeleUpdateColoSele16(ScreenCols - 13, ScreenRows, WritArea97, ' ');
    Value5 := Byte(Eof(Temp));                                        { Check for the end of the file. }
    if Value16 <> 0 then
    begin
      ReadReseReadRead2;
      Total := FileTextGetFileText7(Value8);
      Total5 := Total;
      FileTextGetFileText5(Value8, Total5);
      ClearReadRese(0);
    end
    else
    begin
      ColoSeleUpdateColoSele16(ScreenCols - 13, ScreenRows, WritArea97 or 128, '?');
    end;
    FileTextGetFileText5(Value8, Total5);
    {$I-}ReadLn(Temp, TextBuf);
    Total5 := FileTextGetFileText7(Value8);
    KeysArea22 := IOResult;                                           { Check the file operation. }
    FileTextGetFileText5(Value8, Total);
    ClearReadRese(0);
    if Value16 <> 0 then
    begin
      ColoSeleUpdateColoSele10(1, 1, ScreenCols, 1, CostArea23);
    end;
    DosUti26UpdateDosUti2610;
  end;

  {$F+}
  procedure ReadReseUpdateReadRese2;
  var
    Value16: Byte;
    Temp15: TByteArray1;
  begin
    FileTextGetFileText5(Value8, Total5);
    Value16 := 0;
    while (Value16 = 0) and (KeyReady = 0) do
    begin
      ReadReseReadRead2;
      ReadReseReadRead2;
      if FileTextGetFileText7(Value8)=0 then
      begin
        ColoSeleUpdateColoSele16(ScreenCols - 13, ScreenRows, WritArea97 or 128, '?');
        Break;
      end;
      ReadReseReadRead(TextBuf);
      if Pos(Temp8, StriHelpGetStriHelp12(TextBuf)) <> 0 then         { Locate the text in the string. }
      begin
        Value16 := 1;
      end;
      Inc(Num2);
      if Num2 mod 250 = 0 then
      begin
        Num := Num2 div 250;
        if Num = 3 then
        begin
          Num2 := 0;
        end;
        ColoSeleUpdateColoSele16(ScreenCols - 13, ScreenRows, WritArea97, Chr(GetReadRese(Value11)));
      end;
    end;
    ColoSeleUpdateColoSele16(ScreenCols - 13, ScreenRows, WritArea97, ' ');
    if Value16 <> 0 then
    begin
      ReadReseReadRead2;
      Total := FileTextGetFileText7(Value8);
      Total5 := Total;
      FileTextGetFileText5(Value8, Total5);
      ClearReadRese(0);
      ColoSeleUpdateColoSele10(1, 1, ScreenCols, 1, CostArea23);
    end;
    FileTextGetFileText5(Value8, Total5);
    ReadReseReadRead(TextBuf);
    Total5 := FileTextGetFileText7(Value8);
    DosUti26UpdateDosUti2610;
  end;

  {$F+}
  procedure ReadReseUpdateReadRese3;
  begin
    if Value3 <> 0 then
    begin
      ColoSeleUpdateColoSele16(42, ScreenRows, WritArea97, 'Txt');
      ColoSeleUpdateColoSele14(ScreenCols - 10, ScreenRows, '    ');
    end
    else
    begin
      ColoSeleUpdateColoSele16(42, ScreenRows, WritArea97, 'Hex');
    end;
  end;

  {$F+}
  function ReadReseSetReset(InnerArg: String): Byte;
  var
    Temp25: TByteArray254;
    Value17: Byte;
    Value18: Byte;
    Num5: Word;
    Num6: Word;
    Num7: Word;
    Num8: Word;
    Temp26: TFile;
    Temp27: TItems absolute Value18;
    TextBuf2: String absolute Value18;
  begin
    Value2 := 0;
    ReadReseSetReset := 1;
    Assign(Temp26, InnerArg);                                         { Associate the file with its DOS name. }
    Reset(Temp26, 1);
    if IOResult = 0 then
    begin
      FillChar(Value18, 256, 0);
      Value18 := 255;
      BlockRead(Temp26, Value17, 255, Num6);
      Close(Temp26);
      if IOResult = 0 then
      begin
        Num7 := 0;
        for Num5 := 1 to Num6 do
        begin
          if Temp27[Num5] in [0, 14..26, 28..31] then
          begin
            Inc(Num7);
          end;
        end;
        Num8 := 0;
        while Pos(#13#10, TextBuf2) <> 0 do                           { Locate the text in the string. }
        begin
          Inc(Num8);
          Delete(TextBuf2, Pos(#13#10, TextBuf2), 2);
        end;
        if Num7 >= 5 then
        begin
          ReadReseSetReset := 0;
        end
        else if Num8 = 0 then
        begin
          while Pos(#10, TextBuf2) <> 0 do                            { Locate the text in the string. }
          begin
            Inc(Num8);
            Delete(TextBuf2, Pos(#10, TextBuf2), 1);
          end;
          if Num8 = 0 then
          begin
            ReadReseSetReset := 0;
          end
          else
          begin
            Value2 := 1;
          end;
        end;
      end;
    end;
  end;

begin
  TermKeysCloseClose;
  ReadReseGetReadRese2 := 0;
  if Value12 <> 0 then
  begin
    Value6 := FileMode;
    FileMode := 192;
    Temp9 := ReadReseSetReset(Arg) = 0;
    Value3 := Arg3;
    Assign(Temp, Arg);                                                { Associate the file with its DOS name. }
    Reset(Temp);
    if IOResult <> 0 then
    begin
      TermKeysUpdateError;
    end
    else
    begin
      ReadReseGetReadRese2 := 1;
      WriteMemory(1, 1, ScreenCols, ScreenRows, CostArea21, CostArea21, 0, 0, 0, '');
      ColoSeleUpdateColoSele22;
      ColoArea12 := 1;
      ColoSeleUpdateColoSele16(1, ScreenRows, WritArea97, StriMessClearStriMess(' T-List '+Chr(CostArea5)+
  ' F=Find F3=Next F9=Prev T=Tag H=Hex '+Chr(CostArea5),
ScreenCols));
      ColoSeleUpdateColoSele16(48, ScreenRows, InfoArea9, StriHelpGetStriHelp5(Arg));
      Value4 := ScreenRows - 1;                                       { Allow for the current screen height. }
      if Value4 > 60 then
      begin
        Value4 := 60;
      end;
      Num3 := 1;
      Addr := nil;
      Value7 := 0;
      Num2 := 0;
      Total4 := FileTextGetFileText6(Value8);
      ReadReseUpdateReadRese3;
      if Arg4>0 then
      begin
        ClearReadRese(1);
        if Value4<Arg4 then
        begin
          TermKeysUpdateTermKeys7('Relocating position');
          Dec(Arg4, Value4 + 3);
          while Arg4>0 do
          begin
            Dec(Arg4);
            ReadReseReadRead(LogCArea2Text);
          end;
          ColoSeleUpdateColoSele28;
          ClearReadRese(0);
          if Value5 <> 0 then
          begin
            ReadReseUpdateReadRese;
          end;
        end;
      end
      else if Arg2 <> 0 then
      begin
        ReadReseUpdateReadRese;
      end
      else
      begin
        ClearReadRese(1);
      end;
      DosUti26UpdateDosUti2611('FILEPATH.HLP', '^hThe internal lister^n');
      repeat
        if (Value5 <> 0) or (Total4=0) then
        begin
          Total6 := 100;
        end
        else
        begin
          Total6 := FileTextGetFileText7(Value8) * 100 div Total4;
        end;
        ColoSeleUpdateColoSele16(ScreenCols - 4, ScreenRows, WritArea97, StriMessGetStriMess(Total6, 3)+'%');
        if Value3 = 0 then
        begin
          ColoSeleUpdateColoSele14(ScreenCols - 10, ScreenRows, '+'+StriMessGetStriMess3(Num3 - 1, 3));
        end;
        LastKey := DosUti26GetDosUti2619(GetDosUti27);                { Check the keyboard input. }
        DosUti28ReadTimeDosUti28(6);
        case LastKey of
          315:
            begin
              SetupIntlUpdateSetupIntl9;
            end;
          293:
            begin
              DosUti26UpdateDosUti268;
            end;
          72, 291:
            begin
              Temp10 := Value3 = 0;
              ReadReseUpdateReadRese3;
              FileTextGetFileText5(Value8, Total);
              ClearReadRese(0);
            end;
          47, 92, 70:
            begin
              CostArea := 1;
              { Allow for the current screen height. }
              LastKey := DosUti26GetDosUti2611(48, ScreenRows, WritArea97, InfoArea9, 20, Temp11, AllCharsView);
              CostArea := 0;
              if LastKey = 13 then
              begin
                Total5 := Total7;
                ReadReadRese;
              end;
              LastKey := 0;
            end;
          317:
            begin
              Total5 := Total7;
              ReadReadRese;
            end;
          323:
            begin
              ReadReseUpdateReadRese2;
            end;
          333:
            begin
              if (Value3 = 0) and (Num3 < 256) then
              begin
                Inc(Num3, 10);
                FileTextGetFileText5(Value8, Total);
                ClearReadRese(0);
              end;
            end;
          331:
            begin
              if (Value3 = 0) and (Num3 >= 11) then
              begin
                Dec(Num3, 10);
                FileTextGetFileText5(Value8, Total);
                ClearReadRese(0);
              end;
            end;
          327:
            begin
              ClearReadRese(1);
            end;
          335:
            begin
              ReadReseUpdateReadRese;
            end;
          84, 364:
            begin
              ClearSize;
            end;
          336:
            begin
              if Value5 = 0 then
              begin
                for Num := 2 to Value4 do
                begin
                  Temp12[Num - 1] := Temp12[Num];
                end;
                FileTextGetFileText5(Value8, Temp12[Value4]);
                ReadReseReadRead(TextBuf);
                Temp12[Value4] := FileTextGetFileText7(Value8);
                ReadReseReadRead(TextBuf);
                ColoSeleUpdateColoSele33(1, 1, 1, ScreenCols, ScreenRows - 1, 1, CostArea21);
                UpdateReadRese(Value4, TextBuf);
                {$I+}Value5 := Byte(Eof(Temp));                       { Check for the end of the file. }
              end;
            end;
          328:
            begin
              if Total>0 then
              begin
                if Value5 <> 0 then
                begin
                  ReadReseUpdateReadRese;
                end;
                FileTextGetFileText5(Value8, Total);
                for Num := Value4 downto 2 do
                begin
                  Temp12[Num] := Temp12[Num - 1];
                end;
                ReadReseReadRead2;
                Total := FileTextGetFileText7(Value8);
                ReadReseReadRead(TextBuf);
                ColoSeleUpdateColoSele33(2, 1, 1, ScreenCols, ScreenRows - 1, 1, CostArea21);
                UpdateReadRese(1, TextBuf);
              end;
            end;
          337:
            begin
              if Value5 = 0 then
              begin
                FileTextGetFileText5(Value8, Temp12[Value4]);
                ReadReseReadRead(TextBuf);
                ClearReadRese(0);
                if Value5 <> 0 then
                begin
                  ReadReseUpdateReadRese;
                end;
              end;
            end;
          329:
            begin
              if Total>0 then
              begin
                FileTextGetFileText5(Value8, Total);
                for Num := 1 to Value4 do
                begin
                  ReadReseReadRead2;
                end;
                ClearReadRese(0);
              end;
            end;
        end;
      until (LastKey = 27) or (LastKey = 301);                        { Check the keyboard input. }
      {$I-}Close(Temp);
      KeysArea22 := IOResult;
      ColoSeleUpdateColoSele28;
      FileMode := Value6;
      LastKey := 0;
      TermKeysUpdateError;
    end;
  end;
end;

end.
