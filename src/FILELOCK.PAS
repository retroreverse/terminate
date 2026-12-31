{ File encryption/hiding. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FileLock;
interface
uses Imports;
function GetFileLock(Arg10: TStr79): byte;
procedure UpdateFileLock(Arg10: TStr79);
procedure UpdateFileLock3(Arg10: TStr79);
procedure UpdateFileLock2;
implementation

{ Associate a path with Temp3. }
function GetFileLock(Arg10: TStr79): byte;
var
  Temp: TStr13;  { temp }
  Temp2: TByteArray128;  { temp2 }
  Temp3: TFields absolute Temp2;  { file used by GetFileLock }
  Temp4: TStr13 absolute Temp;
  Temp5: TFields2 absolute Temp2;

begin
  GetFileLock := 2;
  assign(Temp3, Arg10);                                               { Associate the file with its DOS name. }
  reset(Temp3, 14);
  if ioresult<>0 then begin
    GetFileLock := 2;
  end else begin
    read(Temp5, Temp4);
    close(Temp3);
    if ioresult<>0 then begin
      exit;
    end;
    if Temp='TCODEþ' then begin
      GetFileLock := 1;
    end else begin
      GetFileLock := 0;
    end;
  end;
end;


{ Read a block from Temp9. }
procedure UpdateFileLock(Arg10: TStr79);
var
  Num: word;
  Total: longint;  { total }
  Value: byte;
  Temp6: TStr6;  { argument to blockwrite }
  Temp7: TByteArray128;  { temp7 }
  Temp8: TByteArray128;  { temp8 }
  Addr: pointer;  { argument to getmem }
  Num2: word;
  Num3: word;
  Num4: word;
  Temp9: TFields absolute Temp7;  { file used by UpdateFileLock }
  Temp10: TFields absolute Temp8;  { file used by UpdateFileLock }

begin
  case GetFileLock(Arg10) of
    0: begin
      { Save the screen for the dialogue. }
      OpenWindow(CentreCol-20, ord(ScreenRows) shr 1-1, char(CentreCol+20), char(ord(ScreenRows) shr 1+1), UserArea26,
  UserArea28, 3, 1, UserArea27,
    ' Encrypting '+ApmiApmoGetApmiApmo6(Arg10)+' ');
      randomize;
      Value := random(256);
      Num := random(65535);
      StrUArea2 := StartupGetStartup5(FileArea48);
      Temp6 := 'TCODEþ';
      Total := StrUArea2-1234;
      assign(Temp9, Arg10);
      assign(Temp10, ApmiApmoGetApmiApmo9(ApmiApmoGetApmiApmo8(Arg10))+'$TEMP.TER');
      reset(Temp9, 1);                                                { Open an existing file. }
      rewrite(Temp10, 1);
      CallArea5 := filesize(Temp9);
      blockwrite(Temp10, Temp6, 14);
      getmem(Addr, 2048);
      repeat
        write(StdOutput, chr(254));
        blockread(Temp9, PByte(Addr)^, 2048, Num2);
        for Num4 := 1 to Num2 do begin
          PItems(Addr)^[Num4] := PItems(Addr)^[Num4] xor random(256);
        end;
        blockwrite(Temp10, PByte(Addr)^, Num2, Num3);                 { Write the buffered data. }
      until (Num2=0) or (Num3<>Num2);
      close(Temp9);
      close(Temp10);
      rewrite(Temp9, 1);
      fillchar(PByte(Addr)^, 2048, 0);
      for CallArea6 := 1 to CallArea5 div 2048+1 do begin
        write(StdOutput, chr(250));
        blockwrite(Temp9, PByte(Addr)^, 2048);
      end;
      close(Temp9);                                                   { Release the file handle. }
      erase(Temp9);
      rename(Temp10, Arg10);
      freemem(Addr, 2048);
      NodeArea8 := ioresult;
      CloseWindow;
    end;
    1: begin
      TermKeysUpdateTermKeys19('File was already encrypted', 1);
    end;
    2: begin
      TermKeysUpdateTermKeys19('Could not open '+Arg10, 1);
    end;
  end;
end;


{ Read a block from Temp17. }
procedure UpdateFileLock3(Arg10: TStr79);
var
  Temp11: TByteArray128;  { temp11 }
  Temp12: TByteArray2;  { temp12 }
  Total2: longint;  { total2 }
  Temp7: TByteArray8;  { argument to blockread }
  Temp8: TByteArray128;  { temp8 }
  Temp13: TByteArray128;  { temp13 }
  Addr2: pointer;  { argument to getmem }
  Num5: word;
  Num6: word;
  Num7: word;
  Temp14: TFields absolute Temp11;  { file used by UpdateFileLock3 }
  Temp15: TByteArray8 absolute Temp7;
  Temp16: TFields3 absolute Temp11;
  Temp17: TFields absolute Temp8;  { file used by UpdateFileLock3 }
  Temp18: TFields absolute Temp13;  { file used by UpdateFileLock3 }

begin
  case GetFileLock(Arg10) of
    0: begin
      TermKeysUpdateTermKeys19('This file is not encrypted', 1);
    end;
    1: begin
      { Save the screen for the dialogue. }
      OpenWindow(CentreCol-20, ord(ScreenRows) shr 1-1, char(CentreCol+20), char(ord(ScreenRows) shr 1+1), UserArea26,
  UserArea28, 3, 1, UserArea27,
    ' Decrypting '+ApmiApmoGetApmiApmo6(Arg10)+' ');
      assign(Temp14, Arg10);
      reset(Temp14, 14);
      read(Temp16, Temp15);
      close(Temp14);
      StrUArea2 := StartupGetStartup5(FileArea48);
      if Total2+1234<>StrUArea2 then begin
        CloseWindow;
        TermKeysUpdateTermKeys19('Password did not match', 1);
        exit;
      end;
      assign(Temp17, Arg10);                                          { Associate the file with its DOS name. }
      assign(Temp18, ApmiApmoGetApmiApmo9(ApmiApmoGetApmiApmo8(Arg10))+'$TEMP.TER');
      reset(Temp17, 1);
      rewrite(Temp18, 1);
      CallArea5 := filesize(Temp17);
      blockread(Temp17, Temp7, 14);
      getmem(Addr2, 2048);
      repeat
        write(StdOutput, chr(254));
        blockread(Temp17, PByte(Addr2)^, 2048, Num5);
        for Num7 := 1 to Num5 do begin
          PItems(Addr2)^[Num7] := PItems(Addr2)^[Num7] xor random(256);
        end;
        blockwrite(Temp18, PByte(Addr2)^, Num5, Num6);                { Write the buffered data. }
      until (Num5=0) or (Num6<>Num5);
      close(Temp17);
      close(Temp18);
      erase(Temp17);
      rename(Temp18, Arg10);
      freemem(Addr2, 2048);
      NodeArea8 := ioresult;
      CloseWindow;
    end;
    2: begin
      TermKeysUpdateTermKeys19('Could not open '+Arg10, 1);
    end;
  end;
end;


{ Dispatch on FileArea49 and call OpenWindow, ProcessWindows. }
procedure UpdateFileLock2;

begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-37, 7, char(CentreCol+20), char(12), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Encryption menu ');
  UserArea76 := UserArea26;
  ProcessWindows(21, 1, 21, 4, ord(DialArea4));
  WriteAt(21, 0, ModeArea2);
  WriteAt(21, 5, ModeArea3);
  UserArea76 := UserArea28;
  WriteAt(2, 1, 'Password');
  WriteAt(2, 2, 'Auto encrypt');
  WriteAt(2, 3, 'Encrypt any file');
  WriteAt(2, 4, 'Decrypt any file');
  UserArea76 := SetuArea17;
  WriteAt(23, 1, TermKeysGetTermKeys28(GetStrUtil13(FileArea48, pointer(121314))));
  WriteAt(23, 2, OnOff(boolean(FaxRArea25)));
  repeat
    HelpArea := 'Which password should be used for encryption';
    HelpArea2 := 'Encrypt all incoming faxes at once';
    HelpArea3 := 'Hide any file on your system';
    HelpArea4 := 'Decrypt any file on your system';
    SetuArea8 := 1;
    SetHelpTopic('FAXMANAG.HLP', '');                                 { Select help for this screen. }
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(1, 4, FileArea49, ord(ModeArea38), 1, 20, 1);
    if (LastKey=13) and (SetuArea10=139) then begin
      ShowDialogsConfiguration;
    end else if LastKey=13 then begin
      case FileArea49 of
        1: begin
          UserArea6 := 0;
          FileArea48 := GetStrUtil13(FileArea48, pointer(121314));
          repeat
            UserArea12 := GetTermEng3(23, 1, 12, FileArea48);
          until (UserArea12=27) or DialogsAllocBufferPassword(FileArea48Value, 12, 1);
          WriteAt(23, 1, PadRight(TermKeysGetTermKeys28(FileArea48), 12));
          FileArea48 := GetStrUtil13(FileArea48, pointer(121314));
          UserArea6 := 1;
        end;
        2: begin
          ToggleOnOff(23, 2, FaxRArea25);
        end;
        3: begin
          ChangeFileMgr(2);
          if PbFiArea2<>#0 then begin
            UpdateFileLock(PbFiArea2Text);
          end;
        end;
        4: begin
          ChangeFileMgr(2);
          if PbFiArea2<>#0 then begin
            UpdateFileLock3(PbFiArea2Text);
          end;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  CloseWindow;
end;

end.
