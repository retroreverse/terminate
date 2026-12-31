{ Host sessions and remote commands. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit HostMode;
interface
uses Imports;
procedure UpdateStatus;
procedure HostModeSetReset;
procedure ReadFile;
procedure HostModeWriteWrite4(Arg11: TStr50; Arg10: byte);
procedure HostModeUpdateError(Arg10: byte);
procedure HostModeSetFile2;
procedure HostModeUpdateHostMode12;
procedure HostModeUpdateSize2;
function ReportHostModePassword2: boolean;
implementation

{ Dispatch on HostArea83 and call OpenWindow, RunWindows4. }
procedure UpdateStatus;
var
  Temp: TByteArray1;  { temp }
  Temp2: TStr80;  { DeviDialGetError result }
  Letter: char;  { letter }
  Value: byte absolute Temp2;

begin
  { Save the screen for the dialogue. }
  OpenWindow(1, 1, ScreenCols, ScreenRows, UserArea26, UserArea28, 0, 0, UserArea27, '');
  RunWindows4;
  WriteColourAt(1, 1, ModeArea37, 'Terminate Host Mode');
  WriteColourAt(1, 2, ProtArea12, RepeatChar(ord(UserArea10), ord(ScreenCols)));
  WindowsUpdateWindows43(char(1), char(3), ScreenCols, char(ord(ScreenRows)-1-1), char(7), ord(ProtArea21));
  WriteColourAt(1, ord(ScreenRows)-1, ProtArea12, RepeatChar(WindArea13, ord(ScreenCols)));
  DrawWindows(2, 4, 36, 6, UserArea26, 3, 1);
  WriteAt(3, 4, HostArea4+' Status '+HostArea3);
  ColourRect(4, 4, 11, 4, ord(UserArea27));
  DrawWindows(ord(ScreenCols)-42, 4, ord(ScreenCols)-1, 9, UserArea26, 3, 1);
  WriteAt(ord(ScreenCols)-11, 4, HostArea4+' System '+HostArea3);
  ColourRect(ord(ScreenCols)-10, 4, ord(ScreenCols)-3, 4, ord(UserArea27));
  UserArea76 := UserArea28;
  WriteAt(ord(ScreenCols)-40, 5, 'Environment   '+GetTaskEnv(TaskArea)+' ('+GetCpuProbe(ScrArea5)+')');
  WriteAt(ord(ScreenCols)-40, 6, 'Messages');
  WriteAt(ord(ScreenCols)-40, 7, 'Answering');
  WriteAt(ord(ScreenCols)-40, 8, 'Next Event');
  UserArea76 := UserArea26;
  WindowsUpdateWindows44(ord(ScreenCols)-28, 4, ModeArea2+'≥≥≥≥'+ModeArea3);
  DrawWindows(ord(ScreenCols)-42, 11, ord(ScreenCols)-1, 22, UserArea26, 3, 1);
  WriteAt(ord(ScreenCols)-17, 11, HostArea4+' Last callers '+HostArea3);
  ColourRect(ord(ScreenCols)-16, 11, ord(ScreenCols)-3, 11, ord(UserArea27));
  WindowsUpdateWindows44(ord(ScreenCols)-42, 9, HostArea3+'≥'+HostArea3);
  WindowsUpdateWindows44(ord(ScreenCols)-1, 9, HostArea4+'≥'+HostArea4);
  { Display the text with its screen attribute. }
  WriteColourAt(ord(ScreenCols)-41, 10, ModeArea37, RepeatChar(32, 40));
  WriteAt(ord(ScreenCols)-22-HostArea51 shr 1, 10, HostArea51View);
  if (StarArea12=0) and ((SetuArea10<>187) and (TermKeysGetTermKeys36>6)) then begin
    UserArea76 := char(ord(ModeArea37) or 128);
    if TermKeysGetTermKeys36>=21 then begin
      WriteAt(ord(ScreenCols)-35, 10, GetStrUtil14('ÇnmæN'#5'U—QÏ.£'#27'ñˆ…'#2'öƒ|Êd;Å'#9'≤©ï,', 78696, -1161925861));
    end else begin
      WriteAt(ord(ScreenCols)-34, 10, GetStrUtil14('∂'#27'·+´÷'#10'ß!Cì'#6'zí', 62586, -1161952807)+NumberField(
  21-TermKeysGetTermKeys36,
    2)+GetStrUtil14('“'#9'œÏ∞Ï”Œ¡+', 51104, -1161939662));
    end;
  end else begin
    WriteAt(ord(ScreenCols)-22-HostArea51 shr 1, 10, HostArea51View);
  end;
  if HostArea71<>0 then begin
    { Display the text with its screen attribute. }
    WriteColourAt(35, 1, SetuArea17, PadRight(TermKeysGetTermKeys9(CnstArea19View[FidoArea37].a), 25));
  end else begin
    WriteColourAt(35, 1, UserArea28, RepeatChar(32, 25));
  end;
  DrawWindows(2, 8, 36, 14, UserArea26, 3, 1);
  WriteAt(3, 8, HostArea4+' '+CnstAreaView[ord(ExtPArea30)].a+' '+HostArea3);
  ColourRect(4, 8, CnstAreaView3[ord(ExtPArea30)].a+5, 8, ord(UserArea27));
  Temp2 := 'COM'+LongStr(word(ord(ModeArea5)))+': '+LongStr(ModeArea6)+' '+LongStr(word(ModeArea7))+ModeArea9+LongStr(
    word(ord(ModeArea8)));
  WriteAt(3, 14, HostArea4+' '+Temp2+' '+HostArea3);
  ColourRect(4, 14, Value+5, 14, ord(UserArea27));
  DrawWindows(2, 16, 36, 22, UserArea26, 3, 1);
  WindowsUpdateWindows44(2, 6, HostArea3+'≥'+HostArea3);
  WindowsUpdateWindows44(36, 6, HostArea4+'≥'+HostArea4);
  WindowsUpdateWindows44(2, 14, HostArea3+'≥'+HostArea3);
  WindowsUpdateWindows44(36, 14, HostArea4+'≥'+HostArea4);
  WriteColourAt(3, 7, UserArea28, RepeatChar(32, 33));                { Display the text with its screen attribute. }
  WriteColourAt(3, 15, UserArea28, RepeatChar(32, 33));
  if HostArea82<>0 then begin
    Temp2 := DeviDialGetError(ord(HostArea83));
  end else begin
    Temp2 := 'Second device not in use';
  end;
  WriteColourAt(3, 16, UserArea26, HostArea4+' '+Temp2+' '+HostArea3);
  ColourRect(4, 16, Value+5, 16, ord(UserArea27));
  if HostArea82<>0 then begin
    case HostArea83 of
      #255: begin
        Letter := ExtPArea30;
      end;
      #0: begin
        Letter := ImpoArea4;
      end;
      #1..#10: begin
        Letter := HostArea83;
      end;
    end;
    with PView(@CnstArea39View[ord(Letter)].a)^ do begin
      Temp2 := 'COM'+LongStr(word(FieldValue))+': '+LongStr(FieldCount)+' '+LongStr(word(FieldValue2))+FieldCh+LongStr(
    word(FieldValue3));
    end;
    WriteAt(3, 22, HostArea4+' '+Temp2+' '+HostArea3);
    ColourRect(4, 22, Value+5, 22, ord(UserArea27));
  end;
  { Display the text with its screen attribute. }
  WriteColourAt(1, ord(ScreenRows), ModeArea37, PadRight(PFields4(HostArea15)^.f, ord(ScreenCols)));
end;


{ Associate a path with PbFiArea18. }
procedure HostModeSetReset;
var
  Temp: byte;  { LeadingNumber result }

begin
  with PView2(HostArea15)^ do begin
    FieldData := HostCommandKeys;
    FieldData2 := PFields5(HostArea15)^.f;
    FieldData3 := 'YN=';
    FieldValue4 := 89;
    FieldData4 := 'GA';
    FieldData5 := 'YN';
    FieldData6 := 'YN';
    FieldData7 := 'YNR';
    FieldData8 := 'YNA';
    FieldData9 := 'YN';
    FieldData10 := 'YN';
    FieldData11 := 'SA';
    FieldData12 := 'YN';
    FieldData13 := 'YN';
    FieldData14 := 'YN';
    FieldData15 := 'CDR';
    FieldData16 := 'YN';
    FieldData17 := 'CW';
    FieldData18 := 'YN=MD';
    FieldValue5 := FieldValue6;
  end;
  assign(PbFiArea18, HostArea29+'T-HOTKEY.BBS');                      { Associate the file with its DOS name. }
  reset(PbFiArea18);
  if ioresult=0 then begin
    {$I+}while not eof(PbFiArea18) do begin{$I-}
      {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
      PbFiArea2 := TrimLeft(PbFiArea2);
      if (PbFiArea2Ch<>#0) and (HostArea11<>'%') and (HostArea11 in ['0'..'9']) and (ImpoArea2 in ['0'..'9']) then begin
        Temp := LeadingNumber(copy(PbFiArea2, 1, 2));
        case Temp of
          1..26: begin
            PFields6(HostArea15)^.f[Temp] := StrUtilGetStrUtil43(WordAt(PbFiArea2, 2));
            if PFields6(HostArea15)^.f[Temp]=124 then begin
              PFields6(HostArea15)^.f[Temp] := 255;
            end;
          end;
          50: begin
            PFields7(HostArea15)^.f := UpdateApmiApmo4(WordAt(PbFiArea2, 2));
            PFields8(HostArea15)^.f := StrUtilGetStrUtil51(UpdateApmiApmo4(WordAt(PbFiArea2, 2)));
          end;
          51: begin
            PFields9(HostArea15)^.f := UpdateApmiApmo4(WordAt(PbFiArea2, 2));
          end;
          52: begin
            PFields10(HostArea15)^.f := UpdateApmiApmo4(WordAt(PbFiArea2, 2));
          end;
          53: begin
            PFields11(HostArea15)^.f := UpdateApmiApmo4(WordAt(PbFiArea2, 2));
          end;
          54: begin
            PFields12(HostArea15)^.f := UpdateApmiApmo4(WordAt(PbFiArea2, 2));
          end;
          55: begin
            PFields13(HostArea15)^.f := UpdateApmiApmo4(WordAt(PbFiArea2, 2));
          end;
          56: begin
            PFields14(HostArea15)^.f := UpdateApmiApmo4(WordAt(PbFiArea2, 2));
          end;
          57: begin
            PFields15(HostArea15)^.f := UpdateApmiApmo4(WordAt(PbFiArea2, 2));
          end;
          58: begin
            PFields16(HostArea15)^.f := UpdateApmiApmo4(WordAt(PbFiArea2, 2));
          end;
          59: begin
            PFields17(HostArea15)^.f := UpdateApmiApmo4(WordAt(PbFiArea2, 2));
          end;
          60: begin
            PFields18(HostArea15)^.f := UpdateApmiApmo4(WordAt(PbFiArea2, 2));
          end;
          61: begin
            PFields19(HostArea15)^.f := UpdateApmiApmo4(WordAt(PbFiArea2, 2));
          end;
          62: begin
            PFields20(HostArea15)^.f := UpdateApmiApmo4(WordAt(PbFiArea2, 2));
          end;
          63: begin
            PFields21(HostArea15)^.f := UpdateApmiApmo4(WordAt(PbFiArea2, 2));
          end;
          64: begin
            PFields22(HostArea15)^.f := UpdateApmiApmo4(WordAt(PbFiArea2, 2));
          end;
          65: begin
            PFields23(HostArea15)^.f := UpdateApmiApmo4(WordAt(PbFiArea2, 2));
            PFields24(HostArea15)^.f := StrUtilGetStrUtil51(UpdateApmiApmo4(WordAt(PbFiArea2, 2)));
          end;
        end;
      end;
    end;
    close(PbFiArea18);                                                { Release the file handle. }
    if ioresult=0 then begin
    end;
  end;
end;


{ Associate a path with PbFiArea18. }
procedure ReadFile;
var
  Temp3: word;  { LeadingNumber result }

begin
  with PView3(PPointer(HostArea15)^)^ do begin
    FieldData19 := 'Name    : ';
    FieldData20 := 'Name entered : ';
    FieldData21 := 'Did you enter the name correctly (Y/n) : ';
    FieldData22 := 'Password: ';
    FieldData23 := 'More (Y/n/=)';
    FieldData24 := 'Sorry your time up for today, call back tomorrow';
    FieldData25 := 'Press ENTER to continue.';
    FieldData26 := 'Choose protocol';
    FieldData27 := 'Total size : ';
    FieldData28 := 'RETURN to start, (G)oodbye after transfer, (A)bort';
    FieldData29 := 'Start receiving file(s), hold down CTRL-X to abort';
    FieldData30 := 'File(s) was not found';
    FieldData31 := 'Waiting file: ';
    FieldData32 := 'Do you want to download the waiting file (Y/n) ';
    FieldData33 := 'Was the file transfered correctly (Y/N) ';
    FieldData34 := 'Do you want to try again (Y/N) or (R)emove file from queue';
    FieldData35 := 'Enter bulletin number (Return to exit) : ';
    FieldData36 := 'Download file (y/N) A=All bulletins :';
    FieldData37 := 'Say goodbye (y/N): ';
    FieldData38 := 'Enter command (Return to exit) : ';
    FieldData39 := 'Select area : ';
    FieldData40 := 'Password        : ';
    FieldData41 := 'Retype password : ';
    FieldData42 := 'Passwords must be 4 characters or longer, please try again';
    FieldData43 := 'Illegal password detected, please select another';
    FieldData44 := 'Passwords did not match, please try again';
    FieldData45 := 'Organisation ...: ';
    FieldData46 := 'Address 1/3 ....: ';
    FieldData47 := 'Address 2/3 ....: ';
    FieldData48 := 'Address 3/3 ....: ';
    FieldData49 := 'Data phone .....: ';
    FieldData50 := 'Voice phone ....: ';
    FieldData51 := 'Are your answers correct (Y/N): ';
    FieldData52 := 'Written : ';
    FieldData53 := 'From    : ';
    FieldData54 := 'To      : ';
    FieldData55 := 'Subject : ';
    FieldData56 := 'New message (Enter SYSOP to allow both Supervisors and Co-Sysops to reply)';
    FieldData57 := 'Ctrl-Z or /SAVE to save message, 200 lines maximum';
    FieldData58 := '(S)ave, (A)bort: ';
    FieldData59 := 'Do you want to attach a local file (y/N) ';
    FieldData60 := 'Delete file after download (y/N) ';
    FieldData61 := 'Also read messages written by you (y/N) ';
    FieldData62 := '(C)ontinue, (D)elete, (R)eply...';
    FieldData63 := 'No messages found...';
    FieldData64 := 'Disconnecting';
    FieldData65 := 'Sorry this is a closed system, you must have a username and a password';
    FieldData66 := 'Your account has been removed, please contact sysop, disconnecting';
    FieldData67 := 'Sorry you have already used all your time today, call back tomorrow';
    FieldData68 := 'Welcome you have access: ';
    FieldData69 := 'Operator paged';
    FieldData70 := 'Personal setup';
    FieldData71 := 'Change password';
    FieldData72 := 'Change userdata';
    FieldData73 := 'Type old password : ';
    FieldData74 := 'Wrong password, please try again';
    FieldData75 := 'Message options';
    FieldData76 := 'Check mailbox';
    FieldData77 := 'Write message';
    FieldData78 := 'Wildcard, (RETURN = *.*) : ';
    FieldData79 := 'No files in area';
    FieldData80 := 'File to view : ';
    FieldData81 := 'Uploading to private path';
    FieldData82 := 'Start sending file(s), hold down CTRL-X to abort';
    FieldData83 := 'Download from current directory, wildcards (*,?) are allowed';
    FieldData84 := 'Not enough access';
    FieldData85 := 'Mark files for download (wildcards allowed): ';
    FieldData86 := 'More (Y)es, (n)o, (=) no stopping, (M)ark files, (D)ownload: ';
    FieldData87 := 'file(s) was marked. Press ENTER to continue.';
    FieldData88 := 'file(s) are marked. Enter additional files or press ENTER.';
    FieldData89 := 'Users not allowed during event. Please call back later.';
    FieldData90 := 'WARNING You have files marked for download!';
    FieldData91 := 'Skipped file, not enough time left';
    assign(PbFiArea18, HostArea29+'T-TEXT.BBS');                      { Associate the file with its DOS name. }
    reset(PbFiArea18);
    if ioresult=0 then begin
      {$I+}while not eof(PbFiArea18) do begin{$I-}
        {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
        PbFiArea2 := TrimLeft(PbFiArea2);
        if (PbFiArea2Ch<>#0) and (HostArea11<>'%') and (HostArea11 in ['0'..'9']) then begin
          Temp3 := LeadingNumber(copy(PbFiArea2, 1, 3));
          PbFiArea2 := StrUtilCopyText5(SkipWord(PbFiArea2, 1), 1);
          case Temp3 of
            1: begin
              FieldData19 := PbFiArea2;
            end;
            2: begin
              FieldData20 := PbFiArea2;
            end;
            3: begin
              FieldData21 := PbFiArea2;
            end;
            4: begin
              FieldData22 := PbFiArea2;
            end;
            5: begin
              FieldData23 := PbFiArea2;
            end;
            6: begin
              FieldData24 := PbFiArea2;
            end;
            7: begin
              FieldData25 := PbFiArea2;
            end;
            8: begin
              FieldData26 := PbFiArea2;
            end;
            9: begin
              FieldData27 := PbFiArea2;
            end;
            10: begin
              FieldData28 := PbFiArea2;
            end;
            11: begin
              FieldData29 := PbFiArea2;
            end;
            12: begin
              FieldData30 := PbFiArea2;
            end;
            13: begin
              FieldData31 := PbFiArea2;
            end;
            14: begin
              FieldData32 := PbFiArea2;
            end;
            15: begin
              FieldData33 := PbFiArea2;
            end;
            16: begin
              FieldData34 := PbFiArea2;
            end;
            17: begin
              FieldData35 := PbFiArea2;
            end;
            18: begin
              FieldData36 := PbFiArea2;
            end;
            19: begin
              FieldData37 := PbFiArea2;
            end;
            20: begin
              FieldData38 := PbFiArea2;
            end;
            21: begin
              FieldData39 := PbFiArea2;
            end;
            22: begin
              FieldData40 := PbFiArea2;
            end;
            23: begin
              FieldData41 := PbFiArea2;
            end;
            24: begin
              FieldData42 := PbFiArea2;
            end;
            25: begin
              FieldData43 := PbFiArea2;
            end;
            26: begin
              FieldData44 := PbFiArea2;
            end;
            27: begin
              FieldData45 := PbFiArea2;
            end;
            28: begin
              FieldData46 := PbFiArea2;
            end;
            29: begin
              FieldData47 := PbFiArea2;
            end;
            30: begin
              FieldData48 := PbFiArea2;
            end;
            31: begin
              FieldData49 := PbFiArea2;
            end;
            32: begin
              FieldData50 := PbFiArea2;
            end;
            33: begin
              FieldData51 := PbFiArea2;
            end;
            34: begin
              FieldData52 := PbFiArea2;
            end;
            35: begin
              FieldData53 := PbFiArea2;
            end;
            36: begin
              FieldData54 := PbFiArea2;
            end;
            37: begin
              FieldData55 := PbFiArea2;
            end;
            38: begin
              FieldData56 := PbFiArea2;
            end;
            39: begin
              FieldData57 := PbFiArea2;
            end;
            40: begin
              FieldData58 := PbFiArea2;
            end;
            41: begin
              FieldData59 := PbFiArea2;
            end;
            42: begin
              FieldData60 := PbFiArea2;
            end;
            43: begin
              FieldData61 := PbFiArea2;
            end;
            44: begin
              FieldData62 := PbFiArea2;
            end;
            45: begin
              FieldData63 := PbFiArea2;
            end;
            46: begin
              FieldData64 := PbFiArea2;
            end;
            47: begin
              FieldData65 := PbFiArea2;
            end;
            48: begin
              FieldData66 := PbFiArea2;
            end;
            49: begin
              FieldData67 := PbFiArea2;
            end;
            50: begin
              FieldData68 := PbFiArea2;
            end;
            51: begin
              FieldData69 := PbFiArea2;
            end;
            52: begin
              FieldData70 := PbFiArea2;
            end;
            53: begin
              FieldData71 := PbFiArea2;
            end;
            54: begin
              FieldData72 := PbFiArea2;
            end;
            55: begin
              FieldData73 := PbFiArea2;
            end;
            56: begin
              FieldData74 := PbFiArea2;
            end;
            57: begin
              FieldData75 := PbFiArea2;
            end;
            58: begin
              FieldData76 := PbFiArea2;
            end;
            59: begin
              FieldData77 := PbFiArea2;
            end;
            60: begin
              FieldData78 := PbFiArea2;
            end;
            61: begin
              FieldData79 := PbFiArea2;
            end;
            62: begin
              FieldData80 := PbFiArea2;
            end;
            63: begin
              FieldData81 := PbFiArea2;
            end;
            64: begin
              FieldData82 := PbFiArea2;
            end;
            65: begin
              FieldData83 := PbFiArea2;
            end;
            66: begin
              FieldData84 := PbFiArea2;
            end;
            67: begin
              FieldData85 := PbFiArea2;
            end;
            68: begin
              FieldData86 := PbFiArea2;
            end;
            69: begin
              FieldData87 := PbFiArea2;
            end;
            70: begin
              FieldData88 := PbFiArea2;
            end;
            71: begin
              FieldData89 := PbFiArea2;
            end;
            72: begin
              FieldData90 := PbFiArea2;
            end;
            73: begin
              FieldData91 := PbFiArea2;
            end;
          end;
        end;
      end;
      close(PbFiArea18);                                              { Release the file handle. }
      if ioresult=0 then begin
      end;
    end;
  end;
end;


{ Associate a path with Temp10. }
procedure HostModeWriteWrite4(Arg11: TStr50; Arg10: byte);
var
  Temp4: TByteArray1;  { temp4 }
  Temp5: TStr50;  { StrUtilGetStrUtil42 result }
  Temp6: word;  { argument to MenuFmtGetMenuFmt10 }
  Num: word;
  Temp7: TByteArray128;  { temp7 }
  Value2: byte;
  Temp8: TByteArray1;  { temp8 }
  Num2: word;
  Temp9: TByteArray4;  { argument to DaysToDate }
  Temp10: TFields25 absolute Temp7;  { file used by HostModeWriteWrite4 }
  Temp11: TFields26 absolute Temp7;

begin
  fillchar(Num, 55, 0);                                               { Initialise the work area. }
  assign(Temp10, HostArea29+'T-LAST.BBS');
  reset(Temp10, 55);
  if ioresult<>0 then begin
    rewrite(Temp10, 55);
    if ioresult<>0 then begin
      exit;
    end;
    for Value2 := 1 to 10 do begin
      write(Temp11, Num);
    end;
    close(Temp10);                                                    { Release the file handle. }
    reset(Temp10, 55);
    if ioresult<>0 then begin
      exit;
    end;
  end;
  if Arg10<>0 then begin
    UserArea76 := UserArea28;
    for Value2 := 1 to 10 do begin
      read(Temp11, Num);
      DaysToDate(Num, Temp9);
      WriteAt(ord(ScreenCols)-40, Value2+11, ZeroPad(Num2, 2));
      WriteAt(ord(ScreenCols)-37, Value2+11, MenuFmtGetMenuFmt10(Temp6)+' '+PadRight(StrUtilGetStrUtil50(Temp5, 28), 28));
    end;
  end else begin
    for Value2 := 1 to 9 do begin
      seek(Temp10, word(Value2));                                     { Position the file before the next transfer. }
      read(Temp11, Num);
      seek(Temp10, Value2-1);
      write(Temp11, Num);
      if ioresult<>0 then begin
      end;
    end;
    fillchar(Num, 55, 0);
    Temp5 := StrUtilGetStrUtil42(Arg11);
    Temp6 := MenuFmtGetMenuFmt7;
    Num := DosUtil8GetDosUtil85;
    seek(Temp10, 9);                                                  { Position the file before the next transfer. }
    write(Temp11, Num);
  end;
  close(Temp10);
  NodeArea8 := ioresult;
end;


{ Dispatch on FieldValue7 and call RunTermEng3, RunExternalProgram. }
procedure HostModeUpdateError(Arg10: byte);
var
  Temp: byte;  { temp }
  Temp3: byte;  { temp3 }
  Value3: byte;
  Temp12: byte;  { temp12 }
  Flag: boolean;  { boolean for HostModeUpdateError }
  Temp13: TStr80;  { UpdateApmiApmo4 result }

begin
  with PView4(@PFields28(HostArea15)^.f[Arg10].a)^ do begin
    RunTermEng3('Running event: '+FieldText);
    case FieldValue7 of
      0: begin
        RunExternalProgram('', FieldText2, 0, 0, 1);
      end;
      1: begin
        SetDialer(char(FieldValue8), 0);
        ReportDialogsCarrier3(0, ModeArea50, 0);
        { Save the screen for the dialogue. }
        OpenWindow(1, 1, ScreenCols, ScreenRows, char(0), char(0), 0, 0, char(0), '');
        Temp := HostArea;
        HostArea := FieldValue9;
        Temp3 := FidoArea9;
        FidoArea9 := FieldValue10;
        Value3 := HostArea2;
        HostArea2 := FieldValue11;
        Temp12 := HostArea58;
        HostArea58 := FieldValue12;
        Flag := FidoArea10;
        FidoArea10 := FieldValue13=0;
        FidoArea := 1;
        { Locate the text in the string. }
        if pos('/BOSS', UpdateApmiApmo4(FieldText2))<>0 then begin
          Temp13 := UpdateApmiApmo4(FieldText2);
          TermKeysUpdateTermKeys24(Temp13);
        end else begin
          FidoMailUpdateFidoMail18(1, ReplaceChars(TrimRight(FieldText2), [32], 95), 0);
        end;
        FidoArea := 0;
        HostArea := Temp;
        FidoArea9 := Temp3;
        HostArea2 := Value3;
        HostArea58 := Temp12;
        FidoArea10 := Flag;
        CloseWindow;
        LastKey := 0;                                                 { Check the keyboard input. }
        HostModeWriteWrite4('Call: '+FieldText2, 0);
        if HostArea46<>0 then begin
          PFields29(HostArea15)^.f := HostArea60;
          HostArea60 := 0;
          if not RunExternalProgram('', HostArea46Text, 0, 0, 1) then begin
            TermKeysUpdateTermKeys19('Error running after user program', 1);
          end;
          HostArea60 := PFields29(HostArea15)^.f;
        end;
        SetDialer(char(HostArea62), 1);
      end;
      2: begin
        HostArea6 := LeadingNumber(WordAt(FieldText2, 1));
      end;
      3: begin
        PFields30(HostArea15)^.f := FieldValue14;
        PFields31(HostArea15)^.f := FieldValue15;
        DgroArea7 := FieldValue16;
      end;
    end;
  end;
  PFields32(HostArea15)^.f := 1;
end;


{ Associate a path with Temp18. }
procedure HostModeSetFile2;
var
  Temp: TByteArray1;  { temp }
  Temp14: TStr50;  { HostUserGetKeyboard result }
  Temp15: string;  { argument to ApAbsPclSetStatus4 }
  Flag2: boolean;  { ConfirmChoice result }
  Temp16: TByteArray257;  { temp16 }
  Temp17: TStr1;  { argument to writeln }
  Value4: byte absolute Temp14;
  Temp18: text absolute Temp16;  { file used by HostModeSetFile2 }
  Value5: byte absolute Temp17;

begin
  Value4 := 0;
  repeat
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    CallArea4 := DialogsGetDialogs27('Waiting files and editing other files   ', 'Put files on hold for user in database',
    'Put files on hold for new user', 'Edit hold file', 'Delete hold file', 'Edit fileareas', 'Edit public control file',
    'Edit news file', 'Edit language file', 'Edit hotkeys', 'Edit request file', 0, 1);
    if CallArea4=0 then begin
      LastKey := 27;                                                  { Check the keyboard input. }
    end else if CallArea4Ch in [#1..#2] then begin
      if CallArea4=1 then begin
        Temp14 := HostUserGetKeyboard(1);
      end else begin
        TermKeysGetTermKeys30(Value4, 'Enter name manually of new user', 50, SetuArea);
      end;
      if Value4<>0 then begin
        ChangeFileMgr(0);
        if (XferArea=nil) or (LastKey=27) then begin
          ApAbsPclUpdateApAbsPcl18(longint(ExtPArea), XferArea, XferArea2);
        end else begin
          assign(Temp18, HostArea29+'T-HOLD.BBS');                    { Associate the file with its DOS name. }
          append(Temp18);
          NodeArea8 := ioresult;
          if NodeArea8<>0 then begin
            rewrite(Temp18);
            NodeArea8 := ioresult;
          end;
          if NodeArea8=0 then begin
            Flag2 := ConfirmChoice('Delete files after download', 0, 0);
            if Flag2 then begin
              Temp17 := '^';
            end else begin
              Value5 := 0;
            end;
            UpdateProtHelp(ExtPArea, longint(EngArea8));
            PFields33(PPointer(ExtPArea)^)^.f := 1;
            PFields34(PPointer(ExtPArea)^)^.f := 0;
            SetNextFileFunc(ExtPArea, @ApAbsPclSetStatus4);
            SetFileList(ExtPArea, longint(XferArea));
            while ApAbsPclSetStatus4(ExtPArea, Temp15) do begin
              {$I+}writeln(Temp18, Temp17+Temp15+' '+Temp14); {$I-}
            end;
            ProtHelpUpdateProtHelp2(ExtPArea);
            ApAbsPclUpdateApAbsPcl18(longint(ExtPArea), XferArea, XferArea2);
            close(Temp18);                                            { Release the file handle. }
            NodeArea8 := ioresult;
          end;
        end;
      end;
      LastKey := 0;
    end else if CallArea4=3 then begin
      ReportDialogsEditor(HostArea29+'T-HOLD.BBS');
      LastKey := 0;
    end else if CallArea4=4 then begin
      if ConfirmChoice('Are you sure', 0, 0) then begin
        SetFaxTabl(HostArea29+'T-HOLD.BBS');
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end else if CallArea4=5 then begin
      ReportDialogsEditor(HostArea29+'T-FILES.BBS');
      LastKey := 0;
    end else if CallArea4=6 then begin
      ReportDialogsEditor(HostArea29+'T-PUBLIC.BBS');
      LastKey := 0;
    end else if CallArea4=7 then begin
      ReportDialogsEditor(HostArea29+'NEWS.TXT');
      HostNewsSetReset;
      LastKey := 0;                                                   { Check the keyboard input. }
    end else if CallArea4=8 then begin
      ReportDialogsEditor(HostArea29+'T-TEXT.BBS');
      ReadFile;
      LastKey := 0;
    end else if CallArea4=9 then begin
      ReportDialogsEditor(HostArea29+'T-HOTKEY.BBS');
      HostModeSetReset;
      LastKey := 0;
    end else if CallArea4=10 then begin
      ReportDialogsEditor(HostArea29+HostArea72);
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until (LastKey=27) or (LastKey=301);
  LastKey := 0;
end;


{ Dispatch on HostArea91 and call TermKeysUpdateTermKeys19, OpenWindow. }
procedure HostModeUpdateHostMode12;
var
  Temp3: word;  { temp3 }
  Temp12: word;  { temp12 }
  Idx: integer;
  Temp6: TByteArray100;  { temp6 }
  Value6: byte absolute Temp3;
  Temp19: TByteArray99 absolute Temp6;

  { Dispatch on Arg18. }
  function GetRun(Arg18: byte): TStr30;

  begin
    case Arg18 of
      0: begin
        GetRun := 'Run program';
      end;
      1: begin
        GetRun := 'Call system';
      end;
      2: begin
        GetRun := 'Errorlevel ';
      end;
      3: begin
        GetRun := 'System     ';
      end;
    end;
  end;


  { Call WriteColourAt. }
  procedure HostModeUpdateHostMode10(Arg18: byte);
  var
    Temp20: TByteArray1;  { temp20 }
    Temp21: TStr80;  { GetRun result }

  begin
    with PView5(@PFields28(HostArea15)^.f[Arg18].a)^ do begin
      if FieldValue17<>0 then begin
        { Display the text with its screen attribute. }
        WriteColourAt(2, Arg18+1+1, UserArea28, PadRight(FieldText3, 20));
        Temp21 := GetRun(FieldValue18)+' '+FieldText4+' '+ZeroPad(FieldWord div 60, 2)+ProtArea20+ZeroPad(FieldWord mod
  60, 2)+' ';
        if FieldValue18=3 then begin
          Temp21 := Temp21+PadRight(StrUtilGetStrUtil50(GetAnswer(FieldValue19, FieldValue20, FieldValue21), 28), 28);
        end else begin
          Temp21 := Temp21+PadRight(StrUtilGetStrUtil50(FieldText5, 28), 28);
        end;
        WriteColourAt(25, Arg18+1+1, SetuArea17, Temp21);
      end else begin
        WriteColourAt(2, Arg18+1+1, UserArea28, RepeatChar(32, 20));
        { Display the text with its screen attribute. }
        WriteColourAt(25, Arg18+1+1, UserArea28, RepeatChar(32, 54));
      end;
    end;
  end;


  { Dispatch on FieldValue23. }
  procedure HostModeUpdateHostMode11(Arg18: byte);
  var
    Num3: word;

  begin
    with PView6(@PFields28(HostArea15)^.f[Arg18].a)^ do begin
      SetuArea9 := 0;
      if FieldValue22=0 then begin
        for Num3 := 2 to 15 do begin
          CnstArea2View[Num3] := false;
        end;
      end else begin
        case FieldValue23 of
          1: begin
            HostArea23 := 0;
            HostArea24 := 0;
            HostArea25 := 0;
          end;
          0, 2: begin
            for Num3 := 7 to 15 do begin
              CnstArea2View[Num3] := false;
            end;
          end;
          3: begin
            ProtArea8 := 0;
            for Num3 := 10 to 15 do begin
              CnstArea2View[Num3] := false;
            end;
          end;
        end;
      end;
    end;
  end;


  { Dispatch on HostArea91 and call HostModeUpdateHostMode11, WindowsUpdateWindows43. }
  procedure CreateEvent(Arg18: byte);

  begin
    HostModeUpdateHostMode11(Arg18);
    with PView7(@PFields28(HostArea15)^.f[Arg18].a)^ do begin
      WindowsUpdateWindows43(char(23), char(1), char(75), char(15), UserArea28, 32);
      UserArea76 := SetuArea17;
      WriteAt(23, 1, YesNo(boolean(FieldValue24)));
      if HostArea22<>0 then begin
        WriteAt(23, 2, FieldText6);
      end;
      if ModeArea14<>0 then begin
        WriteAt(23, 3, FieldText7);
      end;
      if ModeArea15<>0 then begin
        WriteAt(23, 4, ZeroPad(FieldWord2 div 60, 2)+':'+ZeroPad(FieldWord2 mod 60, 2));
      end;
      if ProtArea7<>0 then begin
        WriteAt(23, 5, GetRun(FieldValue25));
      end;
      if ProtArea8<>0 then begin
        WriteAt(23, 6, FieldText8);
      end;
      if HostArea23<>0 then begin
        WriteAt(23, 7, YesNo(boolean(FieldValue26)));
      end;
      if HostArea24<>0 then begin
        WriteAt(23, 8, YesNo(boolean(FieldValue27)));
      end;
      if HostArea25<>0 then begin
        WriteAt(23, 9, YesNo(boolean(FieldValue28)));
      end;
      if ModeArea16<>0 then begin
        WriteAt(23, 10, DeviDialGetError(FieldValue29));
      end;
      if HostArea26<>0 then begin
        WriteAt(23, 11, YesNo(boolean(FieldValue30)));
      end;
      if ModeArea17<>0 then begin
        WriteAt(23, 12, YesNo(boolean(FieldValue31)));
      end;
      if TextArea<>0 then begin
        WriteAt(23, 13, YesNo(boolean(FieldValue32)));
      end;
      if ModeArea18<>0 then begin
        WriteAt(23, 14, YesNo(boolean(FieldValue33)));
      end;
      if ProtArea9<>0 then begin
        WriteAt(23, 15, YesNo(boolean(FieldValue34)));
      end;
    end;
  end;


begin
  if HostArea95=0 then begin
    TermKeysUpdateTermKeys19('No eventfile defined', 1);
  end else begin
    { Save the screen for the dialogue. }
    OpenWindow(1, ord(ScreenRows), ScreenCols, ScreenRows, char(0), char(0), 0, 0, char(0), '');
    WinPickUpdateWinPick17;
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(24), UserArea26, UserArea28, 3, 0, UserArea27,
  ' Event configuration ');
    UserArea76 := UserArea26;
    ProcessWindows(23, 1, 23, 22, ord(DialArea4));
    WriteAt(23, 0, ModeArea2);
    WriteAt(23, 23, ModeArea3);
    WriteAt(0, 2, '√'+RepeatChar(ord(UserArea10), 78)+'¥');
    WriteAt(23, 2, '≈');
    WriteAt(41, 23, HostArea4+' Alt-S Sort Events  Alt-R Run Event '+HostArea3);
    ColourRect(42, 23, 77, 23, ord(UserArea27));
    UserArea76 := UserArea28;
    TermKeysUpdateTermKeys16(2, 1, 'U', 'Use events');
    UserArea76 := UserArea26;
    WriteAt(25, 2, 'ActionƒƒƒƒƒƒSMTWTFSƒBeginƒParameters');
    UserArea76 := SetuArea17;
    WriteAt(25, 1, YesNo(boolean(HostArea92)));
    for Temp3 := 1 to 20 do begin
      HostModeUpdateHostMode10(Value6);
    end;
    repeat
      PbFiArea2 := 'U';
      move(HostArea11, HostArea27, ord(PbFiArea2Ch));                 { Copy the data to the destination. }
      SetHelpTopic('HOSTSETT.HLP', '^hE Events^n');
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      SetuArea9 := 0;
      HostArea22 := 0;
      ModeArea := 1;
      ModeArea35 := 18809107;
      HelpArea := 'Enable/disable event processing';
      for Temp3 := 3 to 22 do begin
        CnstArea27View[Temp3] := 'Change event '+LongStr(Temp3-1-1)+' settings';
      end;
      { Check the keyboard input. }
      LastKey := PickItem(1, 22, HostArea91, ord(ModeArea38), 1, 22, 1);
      if (LastKey=275) and (HostArea91 in [3..22]) then begin
        LastKey := 65535;
      end else if LastKey=287 then begin
        if ConfirmChoice('Sort event by time ?', 0, 1) then begin
          for Temp12 := 2 to 20 do begin
            for Idx := 20 downto Temp12 do begin
              if PFields36(HostArea15)^.f[Idx-1].a>PFields36(HostArea15)^.f[Idx].a then begin
                Temp19 := PFields37(HostArea15)^.f[Idx];
                PFields37(HostArea15)^.f[Idx] := PFields37(HostArea15)^.f[Idx-1];
                PFields37(HostArea15)^.f[Idx-1] := Temp19;
              end;
            end;
          end;
          for Temp12 := 2 to 20 do begin
            for Idx := 20 downto Temp12 do begin
              if (PFields28(HostArea15)^.f[Idx-1].a=0) and (PFields28(HostArea15)^.f[Idx].a<>0) then begin
                Temp19 := PFields37(HostArea15)^.f[Idx];
                PFields37(HostArea15)^.f[Idx] := PFields37(HostArea15)^.f[Idx-1];
                PFields37(HostArea15)^.f[Idx-1] := Temp19;
              end;
            end;
          end;
          for Temp3 := 1 to 20 do begin
            HostModeUpdateHostMode10(Value6);
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end else if LastKey=13 then begin
        case HostArea91 of
          1: begin
            UserArea76 := SetuArea17;
            ToggleYesNo(25, 1, HostArea92);
          end;
          3..22: begin
            with PView8(@PFields28(HostArea15)^.f[HostArea91-1-1].a)^ do begin
              WinPickUpdateWinPick17;
              { Save the screen for the dialogue. }
              OpenWindow(CentreCol-38, 4, char(CentreCol+39), char(20), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Event '+LongStr(
    HostArea91-1-1)+' ');
              UserArea76 := UserArea26;
              WindowsUpdateWindows44(21, 0, ModeArea2+RepeatChar(ord(DialArea4), 15)+ModeArea3);
              UserArea76 := UserArea28;
              TermKeysUpdateTermKeys16(2, 1, 'E', 'Enabled');
              TermKeysUpdateTermKeys16(2, 2, 'N', 'Name');
              TermKeysUpdateTermKeys16(2, 3, 'A', 'Days');
              TermKeysUpdateTermKeys16(2, 4, 'B', 'Begin');
              TermKeysUpdateTermKeys16(2, 5, 'T', 'Type');
              TermKeysUpdateTermKeys16(2, 6, 'P', 'Parameters');
              TermKeysUpdateTermKeys16(2, 7, 'L', 'Allow host-users');
              TermKeysUpdateTermKeys16(2, 8, 'S', 'Answer calls');
              TermKeysUpdateTermKeys16(2, 9, 'O', 'Allow filerequest');
              TermKeysUpdateTermKeys16(2, 10, 'D', 'Call device');
              TermKeysUpdateTermKeys16(2, 11, 'F', 'Send files on hold');
              TermKeysUpdateTermKeys16(2, 12, 'M', 'Send netmail only');
              TermKeysUpdateTermKeys16(2, 13, 'C', 'Call nonCM Systems');
              TermKeysUpdateTermKeys16(2, 14, 'I', 'Pickup Mail');
              TermKeysUpdateTermKeys16(2, 15, 'R', 'Send requests');
              CreateEvent(HostArea91-1-1);
              SetHelpTopic('HOSTSETT.HLP', '^hE Events^n');           { Select help for this screen. }
              repeat
                PbFiArea2 := 'ENABTPLSODFMCIR';
                move(HostArea11, HostArea27, ord(PbFiArea2Ch));
                ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
                HelpArea := 'Enable this event';
                HelpArea2 := 'Name to show in menu';
                HelpArea3 := 'What days in the week should this event run';
                HelpArea4 := 'What time HH:MM should event begin';
                HelpArea5 := 'Type of event';
                case FieldValue35 of
                  1: begin
                    HelpArea6 := 'Node/keyword nodelist  /BOSS[:n] to call boss  /CALLALL to send all mail';
                  end;
                  0: begin
                    HelpArea6 := 'Program, batchfile or script (@SCRIPT: script.tsl) to run';
                  end;
                  2: begin
                    HelpArea6 := 'Errorlevel to exit with 0-65535';
                  end;
                  3: begin
                    HelpArea6 := 'Set options for incoming calls';
                  end;
                end;
                HelpArea7 := 'Allow host-users during event';
                HelpArea8 := 'Answer incoming calls (RINGs)';
                HelpArea9 := 'Allow incoming filerequests (Mailer must be enabled)';
                HelpArea10 := 'What device to use for outgoing call';
                HelpArea11 := 'Send all mail for addresses or not files/mail on hold';
                HelpArea12 := 'Only send netmails (?UT) files during event';
                HelpArea13 := 'Call system that are not online 24 hours a day';
                HelpArea14 := 'Pick up mail on outgoing calls';
                HelpArea15 := 'Send own file requests on outgoing calls';
                HostModeUpdateHostMode11(HostArea91-1-1);
                { Check the keyboard input. }
                LastKey := PickItem(1, 15, HostArea93, ord(ModeArea38), 1, 20, 1);
                if LastKey=13 then begin
                  case HostArea93 of
                    1: begin
                      ToggleYesNo(23, 1, FieldValue36);
                      CreateEvent(HostArea91-1-1);
                    end;
                    2: begin
                      LastKey := GetTermEng3(23, 2, 20, FieldData92);
                    end;
                    3: begin
                      WinPickUpdateWinPick17;
                      { Save the screen for the dialogue. }
                      OpenWindow(CentreCol-12, 8, char(CentreCol+12), char(16), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Days ');
                      UserArea76 := UserArea26;
                      WindowsUpdateWindows44(15, 0, ModeArea2+RepeatChar(ord(DialArea4), 7)+ModeArea3);
                      UserArea76 := UserArea28;
                      for Temp3 := 1 to 7 do begin
                        TermKeysUpdateTermKeys16(2, Value6, chr(Temp3+48), chr(Temp3+48)+' '+WeekdayNamesView[Temp3-1]);
                      end;
                      if FieldValue37<>7 then begin
                        FieldData93 := PadRight(FieldData93, 7);
                      end;
                      UserArea76 := SetuArea17;
                      WindowsUpdateWindows44(19, 1, FieldData93);
                      repeat
                        PbFiArea2 := '1234567';
                        { Copy the data to the destination. }
                        move(HostArea11, HostArea27, ord(PbFiArea2Ch));
                        ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
                        LastKey := PickItem(1, 7, HostArea94, ord(ModeArea38), 1, 14, 0);
                        if LastKey=13 then begin
                          if FieldData94[HostArea94]=' ' then begin
                            FieldData94[HostArea94] := FileArea29;
                          end else begin
                            FieldData94[HostArea94] := chr(32);
                          end;
                          UserArea76 := SetuArea17;
                          WindowsUpdateWindows44(19, 1, FieldData93);
                          LastKey := 0;                               { Check the keyboard input. }
                        end;
                      until LastKey=27;
                      LastKey := 0;
                      CloseWindow;
                      WinPickUpdateWinPick18;
                      WriteColourAt(23, 3, SetuArea17, FieldData93);
                    end;
                    4: begin
                      PbFiArea2 := ZeroPad(FieldWord3 div 60, 2)+':'+ZeroPad(FieldWord3 mod 60, 2);
                      UserArea12 := WinPickGetWinPick22(23, 4, SetuArea17, char(SetuArea18), 5, PbFiArea2, WinPArea+[58]);
                      TermEngUpdateTermEng29(PbFiArea2, FieldWord3);
                      { Display the text with its screen attribute. }
                      WriteColourAt(23, 4, SetuArea17, ZeroPad(FieldWord3 div 60, 2)+':'+ZeroPad(FieldWord3 mod 60, 2));
                      if FieldWord4=0 then begin
                        FieldWord4 := FieldWord3;
                        WriteColourAt(23, 4, SetuArea17, ZeroPad(FieldWord4 div 60, 2)+':'+ZeroPad(FieldWord4 mod 60, 2));
                      end;
                    end;
                    5: begin
                      inc(FieldValue35);
                      if FieldValue35>3 then begin
                        FieldValue35 := 0;
                      end;
                      CreateEvent(HostArea91-1-1);
                    end;
                    6: begin
                      { Check the keyboard input. }
                      LastKey := GetTermEng3(23, 6, 53, FieldData95);
                    end;
                    7: begin
                      ToggleYesNo(23, 7, FieldValue38);
                    end;
                    8: begin
                      ToggleYesNo(23, 8, FieldValue39);
                    end;
                    9: begin
                      ToggleYesNo(23, 9, FieldValue40);
                    end;
                    10: begin
                      ShowDialogsDevice(50, FieldValue41);
                      { Display the text with its screen attribute. }
                      WriteColourAt(23, 10, SetuArea17, DeviDialGetError(FieldValue41));
                    end;
                    11: begin
                      ToggleYesNo(23, 11, FieldValue42);
                    end;
                    12: begin
                      ToggleYesNo(23, 12, FieldValue43);
                    end;
                    13: begin
                      ToggleYesNo(23, 13, FieldValue44);
                    end;
                    14: begin
                      ToggleYesNo(23, 14, FieldValue45);
                    end;
                    15: begin
                      ToggleYesNo(23, 15, FieldValue46);
                    end;
                  end;
                  LastKey := 0;                                       { Check the keyboard input. }
                end;
              until LastKey=27;
            end;
            LastKey := 0;
            CloseWindow;
            WinPickUpdateWinPick18;
            HostModeUpdateHostMode10(HostArea91-1-1);
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until (LastKey=27) or (LastKey=65535);
    CloseWindow;
    WinPickUpdateWinPick18;
    CloseWindow;
    rewrite(PFields38(HostArea15)^.f, 1980);
    if ioresult=0 then begin
      write(PFields41(HostArea15)^.f, PFields39(HostArea15)^.f);
      close(PFields38(HostArea15)^.f);
      if ioresult=0 then begin                                        { Check the file operation. }
      end;
    end;
    if LastKey=65535 then begin
      HostModeUpdateError(HostArea91-1-1);
    end;
    LastKey := 0;
  end;
end;


{ Update CallArea5, CallArea6, FidoArea18 and call UpdateHostMail. }
procedure HostModeUpdateSize2;
var
  Temp12: TStr3;  { temp12 }
  Temp22: TByteArray24;  { temp22 }
  Value7: TItems4 absolute Temp22;
  Value8: byte absolute Temp12;
  Temp23: TFields42 absolute Temp12;

begin
  for CallArea5 := 3 to 26 do begin
    CallArea6 := longint(1) shl CallArea5;
    if PbSeArea59 and CallArea6<>0 then begin
      if FaxTablGetFaxTabl4(CallArea5Value)<>(-1) then begin
        Value7[CallArea5Word] := 1;
      end else begin
        Value7[CallArea5Word] := 0;
      end;
    end;
  end;
  UpdateHostMail;
  HostMailUpdateHostMail2('Drive  Size          Free  Current dir'#13#10#10);
  FidoArea18 := false;
  ImpoArea := false;
  HostArea10 := 0;
  for CallArea4 := 3 to 26 do begin
    if NumFmtGetNumFmt20(ord(CallArea4Ch)) then begin
      NumFArea := CallArea4-1;
      SetNumFmt(NumFmtCallDos6, Value8);
      CallArea5 := (word(Temp23.f)+longint(word(Value8))*60)*75*NumFmtCallDos5(0);
      getdir(ord(CallArea4Ch), PbFiArea2);                            { Save the current directory. }
      HostMailUpdateHostMail2(PadRight('  '+chr(CallArea4+64)+'  CD-ROM  App. '+NumberField(CallArea5 div 1000000, 4)+
  ' MB', 27)+PbFiArea2+
    #13#10);
    end else if (Value7[CallArea4]<>0) and (FaxTablGetFaxTabl4(ord(CallArea4Ch))<>(-1)) then begin
      PbFiArea2 := '  '+chr(CallArea4+64)+' ';
      if FaxTablGetFaxTabl4(ord(CallArea4Ch))=1 then begin
        PbFiArea2 := PbFiArea2+'>1 Giga';
        ImpoArea := true;
      end else begin
        PbFiArea2 := PbFiArea2+'  '+NumberField(FaxTablGetFaxTabl4(ord(CallArea4Ch)) div 1000000, 4)+'M';
      end;
      if FaxTablGetFaxTabl5(ord(CallArea4Ch))=1 then begin
        PbFiArea2 := PbFiArea2+'       >1 Giga';
        HostArea10 := 1;
      end else begin
        PbFiArea2 := PbFiArea2+StrUtilCopyText3(FaxTablGetFaxTabl5(ord(CallArea4Ch)), 14);
      end;
      getdir(ord(CallArea4Ch), PbSeArea417);                          { Save the current directory. }
      ImpoArea3 := ApmiApmoGetApmiApmo9(PbSeArea417)+'.';
      if FaxTablGetFaxTabl(ImpoArea3) then begin
        PbSeArea417 := ImpoArea3;
      end;
      PbFiArea2 := PbFiArea2+'  '+PbSeArea417;
      HostMailUpdateHostMail2(PbFiArea2+#13#10);
    end;
  end;
  CallArea5 := 0;
  CallArea6 := 0;
  for CallArea4 := 3 to 26 do begin
    if Value7[CallArea4]<>0 then begin
      CallArea7 := FaxTablGetFaxTabl4(ord(CallArea4Ch));
      CallArea8 := FaxTablGetFaxTabl5(ord(CallArea4Ch));
      inc(CallArea5, CallArea7 div 1000000);
      inc(CallArea6, CallArea8 div 1000000);
      Value7[CallArea4] := 0;
      for UserArea12 := 3 to 26 do begin
        if (Value7[UserArea12]<>0) and (FaxTablGetFaxTabl5(ord(UserArea12Ch))=CallArea8) then begin
          Value7[UserArea12] := 0;
        end;
      end;
    end;
  end;
  PbFiArea2 := #10'Total: ';
  if ImpoArea then begin
    PbFiArea2 := PbFiArea2+'>1 Giga   ';
  end else begin
    PbFiArea2 := PbFiArea2+LongStr(CallArea5)+'M';
  end;
  PbFiArea2 := PbFiArea2+'  Free: ';
  if HostArea10<>0 then begin
    PbFiArea2 := PbFiArea2+'>1 Giga';
  end else begin
    PbFiArea2 := PbFiArea2+LongStr(CallArea6)+'M';
  end;
  HostMailUpdateHostMail2(PbFiArea2+#13#10);
  if ImpoArea or (HostArea10<>0) then begin
    HostMailUpdateHostMail2('(OS fails to report larger than 1 Giga)'#13#10);
  end;
  HostMailUpdateHostMail3;
end;


{ Write "No security wait, calling back at once" and other text. }
function ReportHostModePassword2: boolean;
var
  Temp3: TByteArray1;  { temp3 }
  Temp22: TStr25;  { PFields44 result }
  Value7: byte absolute Temp22;

begin
  ReportHostModePassword2 := false;
  Value7 := 0;
  if PFields43(HostArea15)^.f=1 then begin
    Temp22 := PFields44(HostArea15)^.f;
  end else begin
    HostMailUpdateHostMail2(#13#10#10'Number to call: (Press RETURN to enter hostmode now): ');
    TermEngClearBuffer;
    HostMailGetHostMail3(Temp22, 25, 0);
    HostMailUpdateHostMail2(#13#10);
    if Value7=0 then begin
      ReportHostModePassword2 := true;
      exit;
    end;
  end;
  if Value7=0 then begin
    PbFiArea2 := 'No number defined, hanging up';
    RunTermEng3(PbFiArea2);
    UpdateHostMail;
    HostMailUpdateHostMail2(PbFiArea2+#13#10);
    WaitTicks(200);
    ReportDialogsCarrier2(0);
  end else begin
    RunTermEng3('Callback in progress, calling '+Temp22);
    UpdateHostMail;
    HostMailUpdateHostMail2('Call back in progress, be ready to pick up the phone'#13#10);
    WaitTicks(200);
    ReportDialogsCarrier2(0);
    TermEngWriteWrite10(DialArea42, 0);
    WaitTicks(100);
    if HostArea36=0 then begin
      {$I+}writeln(StdOutput, 'No security wait, calling back at once'); {$I-}
    end else begin
      {$I+}writeln(StdOutput, 'Security wait in progress! Esc to abort, SPACE to skip'); {$I-}
      StartClock(8);                                                  { Mark the start of the interval. }
      {$I+}write(StdOutput, 'Starting in '); {$I-}
      LastKey := 0;
      while (word(HostArea36)>ElapsedSecs(8)) and ((LastKey<>27) and (LastKey<>32)) do begin
        UpdateOpCrt5(14, UpdateOpCrt7);
        {$I+}write(StdOutput, NumberField(word(HostArea36)-ElapsedSecs(8), 3)); {$I-}
        ScanMenuFmt(100);
        if GetScreSave then begin
          LastKey := GetKeyboard;
        end;
      end;
      if LastKey=27 then begin                                        { Check the keyboard input. }
        exit;
      end;
      LastKey := 0;
    end;
    {$I+}writeln(StdOutput); {$I-}
    ReportDialogsCarrier3(0, ModeArea50, 1);
    WaitTicks(100);
    if GetApCom3(longint(EngArea8)) then begin
      TermKeysUpdateTermKeys19('The carrier is still high or could not initialize modem', 1);
      RunTermEng3('Aborted');
    end else begin
      FlushInBuffer(longint(EngArea8));
      WaitTicks(200);
      StartClock(8);                                                  { Mark the start of the interval. }
      TermEngWriteWrite10(CnstArea12View[PFields46(HostArea15)^.f].a+Temp22+PbSeArea106View[PFields47(HostArea15)^.f].a,
  0);
      {$I+}write(StdOutput, 'Aborting in '); {$I-}
      while (DialArea43>ElapsedSecs(8)) and (not GetApCom3(longint(EngArea8)) and (LastKey<>27)) do begin
        UpdateOpCrt5(14, UpdateOpCrt7);
        {$I+}write(StdOutput, NumberField(DialArea43-ElapsedSecs(8), 3)); {$I-}
        ScanMenuFmt(100);
        if GetScreSave then begin
          LastKey := GetKeyboard;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
      if GetApCom3(longint(EngArea8)) then begin
        RunTermEng3('Got carrier');
        WaitTicks(200);
        TermEngClearBuffer;
        FlushInBuffer(longint(EngArea8));
        UpdateHostMail;
        HostMailUpdateHostMail2('Terminate callback procedure in progress'#13#10#10);
        HostMailUpdateHostMail2('Password: ');
        PbFiArea2Ch := chr(0);
        TermEngClearBuffer;
        HostMailGetHostMail3(PbFiArea2, 30, 2);
        if UpdateApmiApmo4(PbFiArea2)=UpdateApmiApmo4(PFields48(HostArea15)^.f) then begin
          ReportHostModePassword2 := true;
        end else begin
          RunTermEng3('Wrong password, disconnecting');
          HostMailUpdateHostMail2(#13#10#10'Sorry wrong password, try again, aborting callback'#13#10);
          WaitTicks(200);
          ReportDialogsCarrier2(0);
          exit;
        end;
        RunTermEng3('Password matched');
      end else begin
        RunTermEng3('No connection, aborting');
      end;
    end;
  end;
end;

end.
