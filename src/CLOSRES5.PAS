{ File and resource handling. }
{$G+,A+}
unit ClosRes5;
interface
uses TTypes, TermVars, Dos, TermCnst, SetupIntl, Dialogs, TermKeys, FileWrit, ErroStat, ConnStar, ClosRes9, ClosRe10,
  DosUti26, ColoSele, WritRese, DosUti27, StriMess, StriHelp, OpCrt;
type
  TFields = record x: array[1..1] of Byte; v: Byte end;
  TFields2 = record x: array[1..3] of Byte; v: Byte end;
var
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  DownArea23Text: String absolute DownArea23;
  ConfigCharsView: TSet32 absolute ConfigChars;
  SetuArea13Ptr: Pointer absolute SetuArea13;
  ClosArea133Value: Byte absolute ClosArea133;
  LogCArea2Text: String absolute LogCArea2;
  ClosArea135Value: Byte absolute ClosArea135;
procedure ClosRes5CloseClose;
procedure ClosRes5CloseClose2(Arg: String);
procedure UpdateClosRes5;
procedure OpenFile;
implementation

{$F+}
procedure ClosRes5CloseClose;
var
  Dispatch19: TStr79;
  Temp: Text;
  Temp2: Text;
  Value: Byte;
  Value2: Byte;
  Temp3: TStr129;
  Value3: Byte;
  Temp4: TStr12;
  Temp5: TStr41;
  Temp6: TStr41;
  Temp7: TStr41;
  Temp8: TStr40 absolute Temp5;
  Value4: Byte absolute Temp6;
  Value5: Byte absolute Temp7;
  Value6: Byte absolute Dispatch19;
  Temp9: TStr128 absolute Temp3;
  Value7: Byte absolute Temp3;
  Temp10: TFields absolute Temp3;
  Temp11: TStr40 absolute Temp6;
  Temp12: TStr40 absolute Temp7;
  Temp13: TFields2 absolute Temp3;
  Temp14: TFile absolute Temp;
  Temp15: TFile absolute Temp2;
begin
  Temp8 := FileArea96;
  Value4 := 0;
  Value5 := 0;
  Temp4 := ClosArea135;
  Value2 := 0;
  Dispatch19 := FileArea83+ClosArea134;
  if GetFileWrit(Dispatch19) = 0 then
  begin
    if FileWritGetFileWrit3(Dispatch19, 0, Value6, 1) = 0 then
    begin
      Exit;
    end;
    Value2 := 1;
  end;
  Value := 0;
  repeat
    Value3 := 0;
    Assign(Temp, FileArea83+ClosArea133);                             { Associate the file with its DOS name. }
    Assign(Temp2, FileArea83+'MULTI.TMP');
    Reset(Temp);
    if IOResult <> 0 then
    begin
      TermKeysUpdateTermKeys8('Could not open '+ClosArea133, 1);
      Exit;
    end;
    Rewrite(Temp2);
    if IOResult <> 0 then
    begin
      Close(Temp);                                                    { Release the file handle. }
      Exit;
    end;
    Value := 0;
    LastKey := 0;
    {$I+}while Byte(Eof(Temp)) = 0 do
    begin
      ReadLn(Temp, Temp9);
      DownArea23 := 0;
      if (Value7 <> 0) and (Temp10.v <> 37) and (Value <> 2) and (LastKey <> 27) then
      begin
        if StriHelpGetStriHelp12(StriMessGetStriMess29(Temp3, 1))='TOUSER' then
        begin
          Temp11 := StriMessGetStriMess33(Temp3, 7);
        end
        else if StriHelpGetStriHelp12(StriMessGetStriMess29(Temp3, 1))='FROMUSER' then
        begin
          Temp8 := StriMessGetStriMess33(Temp3, 9);
        end
        else if StriHelpGetStriHelp12(StriMessGetStriMess29(Temp3, 1))='SUBJECT' then
        begin
          Temp12 := StriMessGetStriMess33(Temp3, 8);
        end
        else if StriHelpGetStriHelp12(StriMessGetStriMess29(Temp3, 1))='COVER' then
        begin
          Temp4 := StriMessGetStriMess29(Temp3, 2);
        end
        else if (Copy(Temp3, 1, 3)=':5:') or (Copy(Temp3, 1, 3)=':2:') or (Temp10.v <> 58) then
        begin
          if (Temp10.v = 58) and (Temp13.v = 58) then
          begin
            Delete(Temp3, 1, 3);                                      { Remove characters from the string. }
          end;
          Value := ErroStatGetErroStat2(Dispatch19, PathArea15, Copy(Temp3, 1, 24), Temp5, Temp6, Temp7, Temp4, 1);
          if Value <> 0 then
          begin
            Value3 := 1;
          end;
          DownArea23Text := ':'+StriMessGetStriMess2(Value)+':';
        end;
      end;
      WriteLn(Temp2, DownArea23Text+Temp3);                           { Finish the output line. }
    end;
    {$I-}Close(Temp);
    Close(Temp2);
    Erase(Temp14);
    Rename(Temp15, FileArea83+ClosArea133);
  until (Value3 = 0) or (Value = 2) or (LastKey = 27);
  if Value2 <> 0 then
  begin
    SetClosRe10(Dispatch19);
  end;
  if LastKey = 27 then                                                { Check the keyboard input. }
  begin
    TermKeysUpdateTermKeys8('User abort', 1);
  end
  else if Value <> 0 then
  begin
    TermKeysUpdateTermKeys8('Done', 1);
  end;
end;

{$F+}
procedure ClosRes5CloseClose2(Arg: String);
var
  Temp16: Text;
  Temp17: Text;
  Temp18: TStr129;
  Temp19: TStr128 absolute Temp18;
  Value8: Byte absolute Temp18;
  Temp20: TFields absolute Temp18;
  Temp21: TFields2 absolute Temp18;
  Temp22: TFile absolute Temp16;
  Temp23: TFile absolute Temp17;
begin
  Assign(Temp16, FileArea83+Arg);                                     { Associate the file with its DOS name. }
  Assign(Temp17, FileArea83+'MULTI.TMP');
  Reset(Temp16);
  if IOResult <> 0 then
  begin
    TermKeysUpdateTermKeys8('Error opening '+FileArea83+ClosArea133, 1);
  end
  else
  begin
    Rewrite(Temp17);
    if IOResult <> 0 then                                             { Check the file operation. }
    begin
      {$I+}Close(Temp16);
    end
    else
    begin
      {$I-}while Byte(Eof(Temp16)) = 0 do
      begin
        ReadLn(Temp16, Temp19);
        if (Value8 <> 0) and (Temp20.v <> 37) and (Temp20.v = 58) and (Temp21.v = 58) then
        begin
          Delete(Temp18, 1, 3);                                       { Remove characters from the string. }
        end;
        WriteLn(Temp17, Temp18);
      end;
      Close(Temp16);
      Close(Temp17);
      Erase(Temp22);
      Rename(Temp23, FileArea83+Arg);
      TermKeysUpdateTermKeys8('Done', 1);
    end;
  end;
end;

{$F+}
procedure UpdateClosRes5;
var
  Temp24: Text;
  Temp25: TStr129;
  Temp26: TStr129;
  Value9: Byte;
  Temp27: TByteArray5;
  Total: Longint;
  Temp28: TStr128 absolute Temp26;
  Value10: Byte absolute Temp26;
  Addr: Pointer absolute Total;
  Temp29: TStr128 absolute Temp25;
  Value11: Byte absolute Temp25;
  Temp30: TFields absolute Temp25;
  Temp31: TFields2 absolute Temp25;
  Total2: Longint absolute Temp27;
  {$F+}
  procedure SetError;
  begin
    ColoSeleUpdateColoSele16(63, 23, ModeArea44, StriMessClearStriMess(WritArea112, 6)+StriMessGetStriMess43(Total));
  end;

begin
  Temp28 := StriMessGetStriMess2(ClosArea136);
  { Check the keyboard input. }
  LastKey := TermKeysGetTermKeys17(Value10, 'Average seconds per fax', 30, ConfigCharsView);
  if LastKey = 13 then
  begin
    ClosArea136 := Word(StriMessGetStriMess5(Temp26));
    Value9 := ClosArea109;
    ClosArea109 := 0;
    Assign(Temp24, FileArea83+ClosArea133);
    Reset(Temp24);
    if IOResult <> 0 then
    begin
      TermKeysUpdateTermKeys8('Error opening '+FileArea83+ClosArea133, 1);
    end
    else
    begin
      WriteMemory(CentreCol - 39, 1, CentreCol + 40, 25, CostArea20, CostArea21, 3, 0, HostArea15, ' Cost estimate ');
      ColoSeleUpdateColoSele16(0, 22, CostArea20, #195+ClearStriMess(196, 78)+#180);
      SetWindow(CentreCol - 37, 2, CentreCol + 38, 22);
      ColoSeleUpdateColoSele16(2, 23, CostArea21, 'Total estimate ('+StriMessGetStriMess2(ClosArea136)+' secs)');
      Addr := nil;
      {$I+}while Byte(Eof(Temp24)) = 0 do
      begin
        ReadLn(Temp24, Temp29);                                       { Read through the end of the line. }
        if (Value11 <> 0) and (Temp30.v <> 37) then
        begin
          Temp28 := StriHelpGetStriHelp12(StriMessGetStriMess29(Temp25, 1));
          if (Temp26<>'TOUSER') and (Temp26<>'FROMUSER') and (Temp26<>'SUBJECT') and (Temp26<>'COVER') then
          begin
            if (Temp30.v = 58) and (Temp31.v = 58) then
            begin
              Delete(Temp25, 1, 3);
            end;
            SetStart(Temp25, 0);
            Total2 := WritReseGetWritRese3(ClosArea136);
            Inc(Total, Total2);
            CostArea99 := CostArea22;
            { Finish the output line. }
            WriteLn(' '+StriMessClearStriMess(Temp25, 24)+' '+StriMessClearStriMess(WritArea112, 6)+StriMessGetStriMess43(
  Total2));
            SetError;
          end;
        end;
      end;
      {$I-}Close(Temp24);
      SetError;
      ClosArea109 := Value9;
      LastKey := GetDosUti27;
      ColoSeleUpdateColoSele28;
    end;
  end;
end;

{$F+}
procedure OpenFile;
begin
  WriteMemory(CentreCol - 30, 4, CentreCol + 30, 11, CostArea20, CostArea21, 3, 1, HostArea15, ' Multi fax ');
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele11(21, 1, 21, 6, CostArea5);
  ColoSeleUpdateColoSele14(21, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(21, 7, Chr(CostArea4));
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 1, 'Start multifax');
  ColoSeleUpdateColoSele14(2, 2, 'Phonelist');
  ColoSeleUpdateColoSele14(2, 3, 'File to fax');
  ColoSeleUpdateColoSele14(2, 4, 'Multi cover page');
  ColoSeleUpdateColoSele14(2, 5, 'Reset phonelist');
  ColoSeleUpdateColoSele14(2, 6, 'Cost estimate');
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(23, 2, ClosArea133);
  ColoSeleUpdateColoSele14(23, 3, ClosArea134);
  ColoSeleUpdateColoSele14(23, 4, ClosArea135);
  repeat
    CostArea := 1;
    DosUti26UpdateDosUti2611('FAXMANAG.HLP', '');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, 6, ClosArea140, CostArea23, 1, 20, 0);
    if LastKey = 13 then
    begin
      case ClosArea140 of
        1:
          begin
            ClosRes5CloseClose;
          end;
        2:
          begin
            SetuArea9 := WritReseGetWritRese2(23, 2, 12, ClosArea133);
            if (ClosArea133Value <> 0) and (DialogsGetDialogs11('Edit file', 0, 1) <> 0) then
            begin
              ReportDialogsEditor(FileArea83+ClosArea133);
            end;
          end;
        3:
          begin
            ChangeClosRes9(2);
            if LogCArea2 <> 0 then
            begin
              ClosArea134 := ClosRe10GetClosRe10(LogCArea2Text);
            end;
            ColoSeleUpdateColoSele14(23, 3, StriMessClearStriMess(ClosArea134, 12));
          end;
        4:
          begin
            SetuArea9 := WritReseGetWritRese2(23, 4, 12, ClosArea135);
            if (ClosArea135Value <> 0) and (DialogsGetDialogs11('Edit file', 0, 1) <> 0) then
            begin
              ReportDialogsEditor(FileArea83+ClosArea135);
            end;
          end;
        5:
          begin
            ClosRes5CloseClose2(ClosArea133);
          end;
        6:
          begin
            UpdateClosRes5;
          end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey = 27;
  CostArea := 0;
  ColoSeleUpdateColoSele28;
end;

end.
