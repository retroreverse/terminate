{ File encryption/hiding. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FileLock;
interface
uses TTypes;
function InitFileLock(Arg: TStr79): byte;
procedure ReadLockInfo(Arg: TStr79);
procedure SetFileLock(Arg: TStr79);
procedure FileLockMenu;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermHelp, Dialogs, Startup, TermUtil, TermEng, FileMgr, WinPick, Windows, StrUtil,
  StrCase;
var
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  Slot29: longint absolute RandSeed;
  HelpBufPtr: pointer absolute HelpBuf;
  ImpoFlag7Text: string absolute ImpoFlag7;
{ Check the file operation. }
function InitFileLock(Arg: TStr79): byte;
var
  Buf190: array[1..14] of byte;
  Val: byte absolute Buf190;
  Temp: string absolute Buf190;
  Buf191: array[1..128] of byte;
  Temp2: file absolute Buf191;
  Temp3: FByte absolute Buf191;
begin
  InitFileLock := 2;
  assign(Temp2, Arg);
  reset(Temp2, 14);
  if ioresult<>0 then begin
    InitFileLock := 2;
  end else begin
    read(Temp3, Val);
    close(Temp2);
    if ioresult<>0 then begin
      exit;
    end;
    if Temp='TCODEþ' then begin
      InitFileLock := 1;
    end else begin
      InitFileLock := 0;
    end;
  end;
end;
{ Save the screen for the dialogue. }
procedure ReadLockInfo(Arg: TStr79);
var
  Buf192: array[1..2] of byte;
  Num6: word absolute Buf192;
  Buf193: array[1..4] of byte;
  Total8: longint absolute Buf193;
  Val2: byte;
  Val3: byte absolute Val2;
  Buf194: array[1..7] of byte;
  Temp4: TStr6 absolute Buf194;
  Buf195: array[1..128] of byte;
  Temp5: file absolute Buf195;
  Buf196: array[1..128] of byte;
  Temp6: file absolute Buf196;
  Buf197: array[1..4] of byte;
  Total9: longint absolute Buf197;
  Addr: pointer absolute Buf197;
  Buf198: array[1..2] of byte;
  Num7: word absolute Buf198;
  Buf199: array[1..2] of byte;
  Num8: word absolute Buf199;
  Buf200: array[1..2] of byte;
  Num9: word absolute Buf200;
begin
  case InitFileLock(Arg) of
    0: begin
      OpenWindow(CentreCol - 20, (ScreenRows shr 1) - 1, CentreCol + 20, (ScreenRows shr 1) + 1, SetuFlag31, SetuFlag33,
  3, 1, SetuFlag32,
' Encrypting '+StrCaseCopyText3(Arg)+' ');
      randomize;
      Val3 := random(256);
      Num6 := random(65535);
      Slot29 := GetStartup2(FileArea6);
      Temp4 := 'TCODEþ';
      Total8 := Slot29 - 1234;
      assign(Temp5, Arg);
      assign(Temp6, GetStrCase(StrCaseCopyText5(Arg))+'$TEMP.TER');
      reset(Temp5, 1);
      rewrite(Temp6, 1);
      CallTotal3 := filesize(Temp5);
      blockwrite(Temp6, Temp4, 14);                                     { Write the buffered data. }
      getmem(Addr, 2048);
      repeat
        write(output, chr(254));
        blockread(Temp5, Addr^, 2048, Num7);
        for Num9 := 1 to Num7 do begin
          POctetAt0(Total9)^[Num9] := (POctetAt0(Total9)^[Num9]) xor random(256);
        end;
        blockwrite(Temp6, Addr^, Num7, Num8);
      until (Num7=0) or (Num8<>Num7);
      close(Temp5);
      close(Temp6);
      rewrite(Temp5, 1);
      fillchar(Addr^, 2048, 0);
      for CallTotal4 := 1 to (CallTotal3 div 2048) + 1 do begin
        write(output, chr(250));
        blockwrite(Temp5, Addr^, 2048);
      end;
      close(Temp5);
      erase(Temp5);
      rename(Temp6, Arg);
      freemem(Addr, 2048);
      FidoNum3 := ioresult;
      CloseWindow;
    end;
    1: begin
      ShowErrorMessage('File was allready encrypted', 1);
    end;
    2: begin
      ShowErrorMessage('Could not open '+Arg, 1);
    end;
  end;
end;
{ Save the screen for the dialogue. }
procedure SetFileLock(Arg: TStr79);
var
  Buf201: array[1..128] of byte;
  Temp7: file absolute Buf201;
  Temp8: FByte absolute Buf201;
  Buf202: array[1..6] of byte;
  Total10: longint absolute Buf202;
  Buf195: array[1..8] of byte;
  Val4: byte absolute Buf195;
  Buf196: array[1..128] of byte;
  Temp6: file absolute Buf196;
  Buf203: array[1..128] of byte;
  Temp9: file absolute Buf203;
  Buf204: array[1..4] of byte;
  Total11: longint absolute Buf204;
  Addr2: pointer absolute Buf204;
  Buf205: array[1..2] of byte;
  Num10: word absolute Buf205;
  Buf206: array[1..2] of byte;
  Num11: word absolute Buf206;
  Buf207: array[1..2] of byte;
  Num12: word absolute Buf207;
begin
  case InitFileLock(Arg) of
    0: begin
      ShowErrorMessage('This file is not encrypted', 1);
    end;
    1: begin
      OpenWindow(CentreCol - 20, (ScreenRows shr 1) - 1, CentreCol + 20, (ScreenRows shr 1) + 1, SetuFlag31, SetuFlag33,
  3, 1, SetuFlag32,
' Decrypting '+StrCaseCopyText3(Arg)+' ');
      assign(Temp7, Arg);
      reset(Temp7, 14);
      read(Temp8, Val4);
      close(Temp7);
      Slot29 := GetStartup2(FileArea6);
      if (Total10 + 1234)<>Slot29 then begin
        CloseWindow;
        ShowErrorMessage('Password did not match', 1);
        exit;
      end;
      assign(Temp6, Arg);
      assign(Temp9, GetStrCase(StrCaseCopyText5(Arg))+'$TEMP.TER');
      reset(Temp6, 1);
      rewrite(Temp9, 1);
      CallTotal3 := filesize(Temp6);
      blockread(Temp6, Val4, 14);                                       { Read the next block. }
      getmem(Addr2, 2048);
      repeat
        write(output, chr(254));
        blockread(Temp6, Addr2^, 2048, Num10);
        for Num12 := 1 to Num10 do begin
          POctetAt0(Total11)^[Num12] := (POctetAt0(Total11)^[Num12]) xor random(256);
        end;
        blockwrite(Temp9, Addr2^, Num10, Num11);
      until (Num10=0) or (Num11<>Num10);
      close(Temp6);
      close(Temp9);
      erase(Temp6);
      rename(Temp9, Arg);
      freemem(Addr2, 2048);
      FidoNum3 := ioresult;
      CloseWindow;
    end;
    2: begin
      ShowErrorMessage('Could not open '+Arg, 1);
    end;
  end;
end;
{ Window for Encrypt menu. }
procedure FileLockMenu;
begin
  OpenWindow(CentreCol - 37, 7, CentreCol + 20, 12, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Encrypt menu ');
  UserFlag51 := SetuFlag31;
  ProcessWindows(21, 1, 21, 4, 179);
  WriteAt(21, 0, chr(UserFlag3));
  WriteAt(21, 5, chr(UserFlag4));
  UserFlag51 := SetuFlag33;
  WriteAt(2, 1, 'Password');
  WriteAt(2, 2, 'Auto encrypt');
  WriteAt(2, 3, 'Encrypt any file');
  WriteAt(2, 4, 'Decrypt any file');
  UserFlag51 := SetuFlag34;
  WriteAt(23, 1, GetTermUtil4(GetStrUtil13(FileArea6, 121314)));
  WriteAt(23, 2, OnOff(FileFlag31));
  repeat
    HelpArea3 := 'Which password should be used for encryption';
    HelpArea4 := 'Encrypt all incoming faxes at once';
    HelpArea5 := 'Hide any file on your system';
    HelpArea6 := 'Decrypt any file on your system';
    UserFlag := 1;
    SetHelpTopic('FAXMANAG.HLP', '');
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, 4, FileFlag32, SetuFlag36, 1, 20, 1);
    if (LastKey=13) and (StarFlag16=3) then begin
      ShowDialogsConfiguration;
    end else begin
      if LastKey=13 then begin
        case FileFlag32 of
          1: begin
            UserFlag2 := 0;
            FileArea6 := GetStrUtil13(FileArea6, 121314);
            repeat
              SetuNum5 := GetTermEng3(23, 1, 12, FileArea6);
            until (SetuNum5=27) or (DialogsAllocBufferPassword(FileArea6, 12)<>0);
            WriteAt(23, 1, PadRight(GetTermUtil4(FileArea6), 12));
            FileArea6 := GetStrUtil13(FileArea6, 121314);
            UserFlag2 := 1;
          end;
          2: begin
            ToggleOnOff(23, 2, FileFlag31);
          end;
          3: begin
            FileMgrClearBuffer(2);
            if ImpoFlag7<>0 then begin
              ReadLockInfo(ImpoFlag7Text);
            end;
          end;
          4: begin
            FileMgrClearBuffer(2);
            if ImpoFlag7<>0 then begin
              SetFileLock(ImpoFlag7Text);
            end;
          end;
        end;
        LastKey := 0;
      end;
    end;
  until LastKey=27;
  CloseWindow;
end;
end.
