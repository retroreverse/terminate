{ File and resource handling. }
{$G+,A+}
unit ClosFile;
interface
uses TTypes, TermVars, Dos, TermCnst, SetupIntl, Dialogs, PhoneUI, TermKeys, ClosRes9, DosUti26, ColoSele, WritRese,
  StriMess, StriHelp;
type
  PByte = ^Byte;
  TItems = array[1..65000] of Byte;
  PFields = ^TItems;
var
  SetuArea13Ptr: Pointer absolute SetuArea13;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  ClosArea137Value: Byte absolute ClosArea137;
  LogCArea2Text: String absolute LogCArea2;
function ClosFileSetReset(Arg: TStr79): Byte;
procedure ClosFileWriteClose(Arg: TStr79);
procedure ClosFileSetClose(Arg: TStr79);
procedure ClosFileUpdateFile;
implementation

{$F+}
function ClosFileSetReset(Arg: TStr79): Byte;
var
  Dispatch23: TStr13;
  Temp: TFile;
  Temp2: TFileB absolute Temp;
  Value: Byte absolute Dispatch23;
begin
  ClosFileSetReset := 2;
  Assign(Temp, Arg);                                                  { Associate the file with its DOS name. }
  Reset(Temp, 14);
  if IOResult <> 0 then
  begin
    ClosFileSetReset := 2;
  end
  else
  begin
    Read(Temp2, Value);
    Close(Temp);
    if IOResult <> 0 then                                             { Check the file operation. }
    begin
      Exit;
    end;
    if Dispatch23='TCODE'#254 then
    begin
      ClosFileSetReset := 1;
    end
    else
    begin
      ClosFileSetReset := 0;
    end;
  end;
end;

{$F+}
procedure ClosFileWriteClose(Arg: TStr79);
var
  Num: Word;
  Total: Longint;
  Value2: Byte;
  Temp3: TStr6;
  Temp4: TFile;
  Temp5: TFile;
  Addr: Pointer;
  Num2: Word;
  Num3: Word;
  Num4: Word;
  Value3: Byte absolute Temp3;
begin
  case ClosFileSetReset(Arg) of
    0:
      begin
        WriteMemory(CentreCol - 20, ScreenRows shr 1 - 1, CentreCol + 20, ScreenRows shr 1 + 1, CostArea20, CostArea21, 3,
  1, HostArea15, ' Encrypting '+
StriHelpGetStriHelp5(Arg)+' ');
        Randomize;
        Value2 := Random(256);
        Num := Random(65535);
        RandSeed := GetPhoneUI(ClosArea137);
        Temp3 := 'TCODE'#254;
        Total := RandSeed - 1234;
        Assign(Temp4, Arg);                                           { Associate the file with its DOS name. }
        Assign(Temp5, StriHelpGetStriHelp8(StriHelpGetStriHelp7(Arg))+'$TEMP.TER');
        Reset(Temp4, 1);
        Rewrite(Temp5, 1);
        WritArea41 := FileSize(Temp4);
        BlockWrite(Temp5, Value3, 14);
        GetMem(Addr, 2048);
        repeat
          Write(#254);
          BlockRead(Temp4, PByte(Addr)^, 2048, Num2);
          for Num4 := 1 to Num2 do
          begin
            PFields(Addr)^[Num4] := PFields(Addr)^[Num4] xor Random(256);
          end;
          BlockWrite(Temp5, PByte(Addr)^, Num2, Num3);                { Write the buffered data. }
        until (Num2 = 0) or (Num3 <> Num2);
        Close(Temp4);
        Close(Temp5);
        Rewrite(Temp4, 1);
        FillChar(PByte(Addr)^, 2048, 0);
        for WritArea42 := 1 to WritArea41 div 2048 + 1 do
        begin
          Write(#250);
          BlockWrite(Temp4, PByte(Addr)^, 2048);
        end;
        Close(Temp4);                                                 { Release the file handle. }
        Erase(Temp4);
        Rename(Temp5, Arg);
        FreeMem(Addr, 2048);
        KeysArea22 := IOResult;
        ColoSeleUpdateColoSele28;
      end;
    1:
      begin
        TermKeysUpdateTermKeys8('File was allready encrypted', 1);
      end;
    2:
      begin
        TermKeysUpdateTermKeys8('Could not open '+Arg, 1);
      end;
  end;
end;

{$F+}
procedure ClosFileSetClose(Arg: TStr79);
var
  Temp6: TFile;
  Temp7: TByteArray6;
  Temp4: TByteArray8;
  Temp5: TFile;
  Temp8: TFile;
  Addr2: Pointer;
  Num5: Word;
  Num6: Word;
  Num7: Word;
  Temp9: TFileB absolute Temp6;
  vDEb: Byte absolute Temp4;
  Total2: Longint absolute Temp7;
begin
  case ClosFileSetReset(Arg) of
    0:
      begin
        TermKeysUpdateTermKeys8('This file is not encrypted', 1);
      end;
    1:
      begin
        WriteMemory(CentreCol - 20, ScreenRows shr 1 - 1, CentreCol + 20, ScreenRows shr 1 + 1, CostArea20, CostArea21, 3,
  1, HostArea15, ' Decrypting '+
StriHelpGetStriHelp5(Arg)+' ');
        Assign(Temp6, Arg);                                           { Associate the file with its DOS name. }
        Reset(Temp6, 14);
        Read(Temp9, vDEb);
        Close(Temp6);
        RandSeed := GetPhoneUI(ClosArea137);
        if Total2 + 1234<>RandSeed then
        begin
          ColoSeleUpdateColoSele28;
          TermKeysUpdateTermKeys8('Password did not match', 1);
          Exit;
        end;
        Assign(Temp5, Arg);                                           { Associate the file with its DOS name. }
        Assign(Temp8, StriHelpGetStriHelp8(StriHelpGetStriHelp7(Arg))+'$TEMP.TER');
        Reset(Temp5, 1);
        Rewrite(Temp8, 1);
        WritArea41 := FileSize(Temp5);
        BlockRead(Temp5, vDEb, 14);
        GetMem(Addr2, 2048);
        repeat
          Write(#254);
          BlockRead(Temp5, PByte(Addr2)^, 2048, Num5);
          for Num7 := 1 to Num5 do
          begin
            PFields(Addr2)^[Num7] := PFields(Addr2)^[Num7] xor Random(256);
          end;
          BlockWrite(Temp8, PByte(Addr2)^, Num5, Num6);               { Write the buffered data. }
        until (Num5 = 0) or (Num6 <> Num5);
        Close(Temp5);
        Close(Temp8);
        Erase(Temp5);
        Rename(Temp8, Arg);
        FreeMem(Addr2, 2048);
        KeysArea22 := IOResult;
        ColoSeleUpdateColoSele28;
      end;
    2:
      begin
        TermKeysUpdateTermKeys8('Could not open '+Arg, 1);
      end;
  end;
end;

{$F+}
procedure ClosFileUpdateFile;
begin
  WriteMemory(CentreCol - 37, 7, CentreCol + 20, 12, CostArea20, CostArea21, 3, 1, HostArea15, ' Encryption menu ');
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele11(21, 1, 21, 4, CostArea5);
  ColoSeleUpdateColoSele14(21, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(21, 5, Chr(CostArea4));
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 1, 'Password');
  ColoSeleUpdateColoSele14(2, 2, 'Auto encrypt');
  ColoSeleUpdateColoSele14(2, 3, 'Encrypt any file');
  ColoSeleUpdateColoSele14(2, 4, 'Decrypt any file');
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(23, 1, TermKeysGetTermKeys14(StriMessGetStriMess35(ClosArea137, 121314)));
  ColoSeleUpdateColoSele14(23, 2, StriMessGetStriMess27(FileArea82));
  repeat
    LineArea := 'Which password should be used for encryption';
    LineArea2 := 'Encrypt all incoming faxes at once';
    LineArea3 := 'Hide any file on your system';
    LineArea4 := 'Decrypt any file on your system';
    CostArea := 1;
    DosUti26UpdateDosUti2611('FAXMANAG.HLP', '');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, 4, ClosArea141, CostArea23, 1, 20, 1);
    if (LastKey = 13) and (SetuArea7 = 139) then
    begin
      DialogsUpdateMenu;
    end
    else if LastKey = 13 then
    begin
      case ClosArea141 of
        1:
          begin
            CostArea2 := 0;
            ClosArea137 := StriMessGetStriMess35(ClosArea137, 121314);
            repeat
              SetuArea9 := WritReseGetWritRese2(23, 1, 12, ClosArea137);
            until (SetuArea9 = 27) or (DialogsAllocBufferPassword(ClosArea137Value, 12, 1) <> 0);
            ColoSeleUpdateColoSele14(23, 1, StriMessClearStriMess(TermKeysGetTermKeys14(ClosArea137), 12));
            ClosArea137 := StriMessGetStriMess35(ClosArea137, 121314);
            CostArea2 := 1;
          end;
        2:
          begin
            ColoSeleUpdateColoSele24(23, 2, FileArea82);
          end;
        3:
          begin
            ChangeClosRes9(2);
            if LogCArea2 <> 0 then
            begin
              ClosFileWriteClose(LogCArea2Text);
            end;
          end;
        4:
          begin
            ChangeClosRes9(2);
            if LogCArea2 <> 0 then
            begin
              ClosFileSetClose(LogCArea2Text);
            end;
          end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey = 27;
  ColoSeleUpdateColoSele28;
end;

end.
