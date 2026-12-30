{ File and resource handling. }
{$G+,A+}
unit ClosRes4;
interface
uses TTypes, TermVars, Dos, TermCnst, TermKeys, DosUti19, ClosRe10, ColoSele, DosUti28, StriMess;
type
  TItems = array[0..64999] of Byte;
var
  CostArea27Text: String absolute CostArea27;
  ModeArea76View: TByteArray43 absolute ModeArea76;
  DosStatus: Word absolute DosError;                              { DOS result code }
procedure UpdateClosRes4;
procedure FindClosRes4;
implementation

{$F+}
procedure UpdateClosRes4;
var
  Temp: Text;
  Temp2: Text;
  Temp3: Text;
  TextBuf: String;
  TextBuf2: String;
  TextBuf3: String;
  TextBuf4: String;
  TextBuf5: String;
  Num: Word;
  Value: Byte absolute TextBuf;
  Value2: Byte absolute TextBuf2;
  Value3: Byte absolute TextBuf3;
  Value4: Byte absolute TextBuf4;
  Value5: Byte absolute TextBuf5;
  Value6: Byte absolute Num;
  Temp4: TFile absolute Temp3;
  Temp5: TFile absolute Temp2;
  {$F+}
  function ClosRes4WriteClose(InnerArg: String; InnerArg2: Byte): String;
  var
    Value7: Byte;
    Temp6: TByteArray1;
    Value8: Byte absolute InnerArg;
    Temp7: TItems absolute InnerArg;
  begin
    Num := 1;
    while Value8 > Num do
    begin
      if (Temp7[Num] = 37) and (Temp7[Num + 1] in [48..57]) then
      begin
        { Extract the required part of the string. }
        Value7 := Word(StriMessGetStriMess5(Copy(InnerArg, Num + 1, 3)));
        Delete(InnerArg, Num, 4);
        if InnerArg2 <> 0 then
        begin
          Insert(DosUti19GetDosUti19(Value7), InnerArg, Num);
        end;
      end;
      Inc(Num);
    end;
    ClosRes4WriteClose := InnerArg;
  end;

begin
  DosUti28ReadTimeDosUti28(6);
  TermKeysUpdateTermKeys7('Compiling news file');
  Assign(Temp, CostArea27Text+'NEWS.TXT');                            { Associate the file with its DOS name. }
  Reset(Temp);
  if IOResult = 0 then
  begin
    Assign(Temp3, CostArea27Text+'NEWS.ANS');
    Rewrite(Temp3);
    if IOResult = 0 then
    begin
      Assign(Temp2, CostArea27Text+'NEWS.ASC');
      Rewrite(Temp2);
      if IOResult = 0 then                                            { Check the file operation. }
      begin
        WriteLn(Temp3, (#27'[40m'#27'[2J'#27'[0m  '#220#220#220#220#220#220#220#220#220+
#220#220#220#220#220#220#220#220#220#220#220#220+#220#220#220#220#220#220#220#220#220#220#220#220+
#220#220#220#220#220#220#220#220#220#220#220#220+#220#220#220#220#220#220#220#220#220#220#220#220+
#220#220#220#220#220#220#220#220#220#220#220#220+#220#220#220#220#27'[1;30m'#220));
        WriteLn(Temp3, (#27'[0m  '#219#27'[1m'#219#219#219#219#219#219#219#219#219#219#219+
#219#219#219#219#219#219#219#219#219#219#219+#219#219#219#219#219#219#219#219#219#219#219+
#219#219#219#219#219#219#219#219#219#219#219+#219#219#219#219#219#219#219#219#219#219#219+
#219#219#219#219#219#219#219#219#219#219#219+#219#219#219#219#219#219#27'[30m'#219));
        { Finish the output line. }
        WriteLn(Temp3, (#27'[0m  '#219#27'[1m'#219#219#219+#219#219#219#219#219#219#219#219#219#27'[47m'+
'  '#27'[0;30;47m       The Termin'+'ate News Generator          '+#27'[1;37;40m'#219#219#219#219+
#219#219#219#219#219#219#219#219#219#27'[30m'#219));
        WriteLn(Temp3, (#27'[0m  '#219#27'[1m'#219#219#219#219#219#219#219#219#219#219#219+
#219#219#219#219#219#219#219#219#219#219#219+#219#219#219#219#219#219#219#219#219#219#219+
#219#219#219#219#219#219#219#219#219#219#219+#219#219#219#219#219#219#219#219#219#219#219+
#219#219#219#219#219#219#219#219#219#219#219+#219#219#219#219#219#219#27'[30m'#219));
        WriteLn(Temp3, ('  '#223#223#223#223#223#223#223+#223#223#223#223#223#223#223#223#223#223+
#223#223#223#223#223#223#223#223#223+#223#223#223#223#223#223#223#223#223#223+#223#223#223#223#223#223#223#223#223+
#223#223#223#223#223#223#223#223#223#223+#223#223#223#223#223#223#223#223#223+
#223#223#223#223#223#223#223#223#223#223));
        WriteLn(Temp3, #27'[29C'#27'[0;1;33mHeadLine News');          { Finish the output line. }
        WriteLn(Temp3, (#27'[29C'#27'[36m'#196#27'[0;36m'#196#27'[1;34m'#196#27'['+
'0;34m'#196#196#196#196#196#196#196#27'[1'+'m'#196#27'[0;36m'#196#27'[1m'#196));
        WriteLn(Temp2, (#12#13#10'  '#220'                                 '+
'                                       '#220));
        WriteLn(Temp2, ('  '#219#219#219#219#219#219#219+#219#219#219#219#219#219#219#219#219#219+
#219#219#219#219#219#219#219#219#219+#219#219#219#219#219#219#219#219#219#219+#219#219#219#219#219#219#219#219#219+
#219#219#219#219#219#219#219#219#219#219+#219#219#219#219#219#219#219#219#219+
#219#219#219#219#219#219#219#219#219#219));
        WriteLn(Temp2, ('  '#219#219'  '#219#219#219#219#219#219#219#219'     '+'     The Terminate '+
'News Generator     '+'       '#219#219#219#219#219#219#219#219'  '#219#219));
        { Finish the output line. }
        WriteLn(Temp2, ('  '#219#219#219#219#219#219#219+#219#219#219#219#219#219#219#219#219#219+
#219#219#219#219#219#219#219#219#219+#219#219#219#219#219#219#219#219#219#219+#219#219#219#219#219#219#219#219#219+
#219#219#219#219#219#219#219#219#219#219+#219#219#219#219#219#219#219#219#219+
#219#219#219#219#219#219#219#219#219#219));
        WriteLn(Temp2, ('  '#223'                                   '+
'                                     '#223));
        WriteLn(Temp2, '                              HeadLine News');
        WriteLn(Temp2, ('                     '+'         '#196#196#196#196#196#196#196#196#196#196#196#196#196));
        while Byte(Eof(Temp)) = 0 do
        begin
          Value := 0;
          Value2 := 0;
          Value3 := 0;
          Value4 := 0;
          Value5 := 0;
          ReadLn(Temp, TextBuf2);                                     { Read through the end of the line. }
          ReadLn(Temp, TextBuf3);
          if (Value2 <> 0) and (Value3 <> 0) then
          begin
            TextBuf2 := StriMessClearStriMess(TextBuf2, 6);
            while (Byte(Eof(Temp)) = 0) and (Pos('/***/', TextBuf) = 0) do
            begin
              ReadLn(Temp, TextBuf);
            end;
            if Byte(Eof(Temp)) = 0 then
            begin
              ReadLn(Temp, TextBuf4);                                 { Read through the end of the line. }
              ReadLn(Temp, TextBuf5);
            end;
            Value := 0;
            while (Byte(Eof(Temp)) = 0) and (Pos('/***/', TextBuf) = 0) do
            begin
              ReadLn(Temp, TextBuf);
            end;
            if Value4 = 0 then
            begin
              TextBuf := TextBuf2+' - '+TextBuf3;
            end
            else
            begin
              TextBuf := StriMessClearStriMess(TextBuf2+' - '+TextBuf3, 38)+' '+TextBuf4+' - '+TextBuf5;
            end;
            WriteLn(Temp2, TextBuf);                                  { Finish the output line. }
            if Value4 <> 0 then
            begin
              Insert(#27'[0;36m', TextBuf, 46);
              Insert(#27'[0;1;36m', TextBuf, 39);
            end;
            Insert(#27'[0;36m', TextBuf, 7);
            Insert(#27'[0;1;36m', TextBuf, 1);
            WriteLn(Temp3, TextBuf);
          end;
        end;
        WriteLn(Temp2, #13#10#13#10#13#10#13#10);                     { Finish the output line. }
        WriteLn(Temp3, #13#10#13#10#13#10#13#10);
        Reset(Temp);
        while Byte(Eof(Temp)) = 0 do
        begin
          Value := 0;
          Value2 := 0;
          Value3 := 0;
          ReadLn(Temp, TextBuf2);
          ReadLn(Temp, TextBuf3);
          if (Value2 <> 0) and (Value3 <> 0) then
          begin
            TextBuf := TextBuf2+' - '+TextBuf3;
            Num := Value;
            WriteLn(Temp2, TextBuf);                                  { Finish the output line. }
            WriteLn(Temp2, ClearStriMess(196, Value6)+#10);
            Insert(#27'[0;32m', TextBuf, 7);
            Insert(#27'[0;1;32m', TextBuf, 1);
            WriteLn(Temp3, TextBuf);
            WriteLn(Temp3, #27'[36m'#196#27'[0;36m'#196#27'[1;34m'#196#27'[0;34m'+ClearStriMess(196, Num - 6)+
#27'[1m'#196#27'[0;36m'#196#27'[1m'#196#27'[0;37m');
            ReadLn(Temp, TextBuf);
            while (Byte(Eof(Temp)) = 0) and (Pos('/***/', TextBuf) = 0) do
            begin
              WriteLn(Temp2, ClosRes4WriteClose(TextBuf, 0));         { Finish the output line. }
              WriteLn(Temp3, ClosRes4WriteClose(TextBuf, 1));
              ReadLn(Temp, TextBuf);
            end;
          end;
        end;
        Close(Temp);
        FindFirst(CostArea27Text+'NEWS.TXT', 32, SearchRec(ModeArea76View));
        Close(Temp3);
        Reset(Temp3);
        SetFTime(Temp4, ClosArea142);                                 { Set the file date and time. }
        Close(Temp3);
        Close(Temp2);
        Reset(Temp2);
        SetFTime(Temp5, ClosArea142);
        Close(Temp2);
        KeysArea22 := IOResult;
        while DosUti28GetDosUti28(6)<2 do
        begin
        end;
        ColoSeleUpdateColoSele28;
      end;
    end;
  end;
end;

{$F+}
procedure FindClosRes4;
var
  Value9: Byte;
  Temp8: TByteArray5;
  Total: Longint;
  Total2: Longint;
  Total3: Longint absolute Temp8;
begin
  { Start the directory search. }
  FindFirst(CostArea27Text+'NEWS.TXT', 32, SearchRec(ModeArea76View));
  Total3 := ClosArea142;
  if (DosStatus <> 0) or (FileArea101=0) then
  begin
    Exit;
  end;
  Value9 := 0;
  if (FindClosRe10(CostArea27Text+'NEWS.ANS') = 0) or (FindClosRe10(CostArea27Text+'NEWS.ASC') = 0) then
  begin
    Value9 := 1;
  end;
  if Value9 = 0 then
  begin
    { Start the directory search. }
    FindFirst(CostArea27Text+'NEWS.ANS', 32, SearchRec(ModeArea76View));
    Total2 := ClosArea142;
    FindFirst(CostArea27Text+'NEWS.ASC', 32, SearchRec(ModeArea76View));
    Total := ClosArea142;
    if (Total2<>Total3) or (Total<>Total3) then
    begin
      Value9 := 1;
    end;
  end;
  if Value9 <> 0 then
  begin
    UpdateClosRes4;
  end;
end;

end.
