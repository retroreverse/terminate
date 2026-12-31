{ Multi-fax. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FaxCover;
interface
uses Imports;
procedure FaxCoverAssignFile;
procedure FaxCoverAssignFileError(Arg: string);
procedure RunFaxCover;
procedure ShowFaxCoverFile;
implementation

{ Associate a path with Temp13. }
procedure FaxCoverAssignFile;
var
  Temp: TStr79;  { argument to RunFaxConv }
  Temp2: TByteArray256;  { temp2 }
  Temp3: TByteArray256;  { temp3 }
  Value: byte;
  Value2: byte;
  Temp4: TByteArray1;  { temp4 }
  Temp5: TStr128;  { argument to readln }
  Value3: byte;
  Temp6: TStr12;  { WordAt result }
  Temp7: TByteArray1;  { temp7 }
  Temp8: TStr40;  { StrUtilCopyText6 result }
  Temp9: TByteArray1;  { temp9 }
  Temp10: TStr40;  { StrUtilCopyText6 result }
  Temp11: TByteArray1;  { temp11 }
  Temp12: TStr40;  { StrUtilCopyText6 result }
  Value4: byte absolute Temp10;
  Value5: byte absolute Temp12;
  Temp13: text absolute Temp2;  { file used by FaxCoverAssignFile }
  Temp14: text absolute Temp3;  { file used by FaxCoverAssignFile }
  Value6: byte absolute Temp5;
  Temp15: TFields absolute Temp5;
  Temp16: TFields2 absolute Temp5;
  Temp17: TFields3 absolute Temp2;
  Temp18: TFields3 absolute Temp3;

begin
  Temp8 := FaxRArea36;
  Value4 := 0;
  Value5 := 0;
  Temp6 := FaxCArea26;
  Value2 := 0;
  Temp := FaxCArea28+FaxCArea25;
  if not RunFaxConv(Temp) then begin
    if not RunFaxConv2(Temp, 0, Temp, 1) then begin
      exit;
    end;
    Value2 := 1;
  end;
  Value := 0;
  repeat
    Value3 := 0;
    assign(Temp13, FaxCArea28+FaxCArea24);                            { Associate the file with its DOS name. }
    assign(Temp14, FaxCArea28+'MULTI.TMP');
    reset(Temp13);
    if ioresult<>0 then begin
      TermKeysUpdateTermKeys19('Could not open '+FaxCArea24, 1);
      exit;
    end;
    rewrite(Temp14);
    if ioresult<>0 then begin
      close(Temp13);
      exit;
    end;
    Value := 0;
    LastKey := 0;                                                     { Check the keyboard input. }
    {$I+}while not eof(Temp13) do begin{$I-}
      {$I+}readln(Temp13, Temp5); {$I-}
      ImpoArea3 := 0;
      if (Value6<>0) and ((Temp15.f<>37) and ((Value<>2) and (LastKey<>27))) then begin
        if UpdateApmiApmo4(WordAt(Temp5, 1))='TOUSER' then begin
          Temp10 := StrUtilCopyText6(Temp5, 7);
        end else if UpdateApmiApmo4(WordAt(Temp5, 1))='FROMUSER' then begin
          Temp8 := StrUtilCopyText6(Temp5, 9);
        end else if UpdateApmiApmo4(WordAt(Temp5, 1))='SUBJECT' then begin
          Temp12 := StrUtilCopyText6(Temp5, 8);
        end else if UpdateApmiApmo4(WordAt(Temp5, 1))='COVER' then begin
          Temp6 := WordAt(Temp5, 2);
        end else if (copy(Temp5, 1, 3)=':5:') or ((copy(Temp5, 1, 3)=':2:') or (Temp15.f<>58)) then begin
          if (Temp15.f=58) and (Temp16.f=58) then begin
            delete(Temp5, 1, 3);                                      { Remove characters from the string. }
          end;
          Value := RunFaxDial2(Temp, FaxVArea14, copy(Temp5, 1, 24), Temp8, Temp10, Temp12, Temp6, 1);
          if Value<>0 then begin
            Value3 := 1;
          end;
          ImpoArea3Text := ':'+LongStr(word(Value))+':';
        end;
      end;
      {$I+}writeln(Temp14, ImpoArea3Text+Temp5); {$I-}
    end;
    close(Temp13);                                                    { Release the file handle. }
    close(Temp14);
    erase(Temp17);
    rename(Temp18, FaxCArea28+FaxCArea24);
  until (Value3=0) or ((Value=2) or (LastKey=27));
  if Value2<>0 then begin
    SetFaxTabl(Temp);
  end;
  if LastKey=27 then begin
    TermKeysUpdateTermKeys19('User abort', 1);
  end else if Value<>0 then begin
    TermKeysUpdateTermKeys19('Done', 1);
  end;
end;


{ Associate a path with Temp23. }
procedure FaxCoverAssignFileError(Arg: string);
var
  Temp19: TByteArray256;  { temp19 }
  Temp20: TByteArray256;  { temp20 }
  Temp21: TByteArray1;  { temp21 }
  Temp22: TStr128;  { argument to readln }
  Temp23: text absolute Temp19;  { file used by FaxCoverAssignFileError }
  Temp24: text absolute Temp20;  { file used by FaxCoverAssignFileError }
  Value7: byte absolute Temp22;
  Temp25: TFields absolute Temp22;
  Temp26: TFields2 absolute Temp22;
  Temp27: TFields3 absolute Temp19;
  Temp28: TFields3 absolute Temp20;

begin
  assign(Temp23, FaxCArea28+Arg);                                     { Associate the file with its DOS name. }
  assign(Temp24, FaxCArea28+'MULTI.TMP');
  reset(Temp23);
  if ioresult<>0 then begin
    TermKeysUpdateTermKeys19('Error opening '+FaxCArea28+FaxCArea24, 1);
  end else begin
    rewrite(Temp24);
    if ioresult<>0 then begin
      {$I+}close(Temp23); {$I-}
    end else begin
      while not eof(Temp23) do begin                                  { Check for the end of the file. }
        readln(Temp23, Temp22);
        if (Value7<>0) and ((Temp25.f<>37) and ((Temp25.f=58) and (Temp26.f=58))) then begin
          delete(Temp22, 1, 3);
        end;
        writeln(Temp24, Temp22);
      end;
      close(Temp23);
      close(Temp24);
      erase(Temp27);
      rename(Temp28, FaxCArea28+Arg);                                 { Change the DOS filename. }
      TermKeysUpdateTermKeys19('Done', 1);
    end;
  end;
end;


{ Associate a path with Temp35. }
procedure RunFaxCover;
var
  Temp29: TByteArray256;  { temp29 }
  Temp30: TByteArray1;  { temp30 }
  Temp31: TStr128;  { temp31 }
  Temp32: TByteArray1;  { temp32 }
  Temp33: TStr128;  { temp33 }
  Value8: byte;
  Temp34: TByteArray1;  { temp34 }
  Total: longint;  { total }
  Total2: longint;  { total2 }
  Temp35: text absolute Temp29;
  Value9: byte absolute Temp31;
  Temp36: TFields absolute Temp31;
  Temp37: TFields2 absolute Temp31;

  { Associate a path with Temp35. }
  procedure FaxCoverAssignFileError2;

  begin
    { Display the text with its screen attribute. }
    WriteColourAt(63, 23, ModeArea37, PadRight(CallArea17, 6)+StrUtilDeleteText4(Total2));
  end;


begin
  Temp33 := LongStr(FaxCArea27);
  LastKey := TermKeysGetTermKeys30(Temp33, 'Average seconds per fax', 30, WinPArea);
  if LastKey=13 then begin
    FaxCArea27 := LeadingNumber(Temp33);
    Value8 := FaxCArea22;
    FaxCArea22 := 0;
    assign(Temp35, FaxCArea28+FaxCArea24);                            { Associate the file with its DOS name. }
    reset(Temp35);
    if ioresult<>0 then begin
      TermKeysUpdateTermKeys19('Error opening '+FaxCArea28+FaxCArea24, 1);
    end else begin
      OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), UserArea26, UserArea28, 3, 0, UserArea27,
  ' Cost estimate ');
      WriteColourAt(0, 22, UserArea26, 'Ã'+RepeatChar(196, 78)+'´');
      UpdateOpCrt9(CentreCol-37, 2, CentreCol+38, 22);
      WriteColourAt(2, 23, UserArea28, 'Total estimate ('+LongStr(FaxCArea27)+' secs)');
      Total2 := 0;
      {$I+}while not eof(Temp35) do begin{$I-}
        {$I+}readln(Temp35, Temp31); {$I-}
        if (Value9<>0) and (Temp36.f<>37) then begin
          Temp33 := UpdateApmiApmo4(WordAt(Temp31, 1));
          if (Temp33<>'TOUSER') and ((Temp33<>'FROMUSER') and ((Temp33<>'SUBJECT') and (Temp33<>'COVER'))) then begin
            if (Temp36.f=58) and (Temp37.f=58) then begin
              delete(Temp31, 1, 3);                                   { Remove characters from the string. }
            end;
            DialerReadDateFile(Temp31, 0);
            Total := TermEngGetTermEng10(pointer(longint(FaxCArea27)));
            inc(Total2, Total);
            UserArea76 := SetuArea17;
            {$I+}writeln(StdOutput, ' '+PadRight(Temp31, 24)+' '+PadRight(CallArea17, 6)+StrUtilDeleteText4(Total)); {$I-}
            FaxCoverAssignFileError2;
          end;
        end;
      end;
      close(Temp35);                                                  { Release the file handle. }
      FaxCoverAssignFileError2;
      FaxCArea22 := Value8;
      LastKey := ScreSaveGetScreSave;
      CloseWindow;
    end;
  end;
end;


{ Dispatch on FaxCArea29 and call OpenWindow, ProcessWindows. }
procedure ShowFaxCoverFile;

begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-30, 4, char(CentreCol+30), char(11), UserArea26, UserArea28, 3, 1, UserArea27, ' Multi fax ');
  UserArea76 := UserArea26;
  ProcessWindows(21, 1, 21, 6, ord(DialArea4));
  WriteAt(21, 0, ModeArea2);
  WriteAt(21, 7, ModeArea3);
  UserArea76 := UserArea28;
  WriteAt(2, 1, 'Start multifax');
  WriteAt(2, 2, 'Phonelist');
  WriteAt(2, 3, 'File to fax');
  WriteAt(2, 4, 'Multi cover page');
  WriteAt(2, 5, 'Reset phonelist');
  WriteAt(2, 6, 'Cost estimate');
  UserArea76 := SetuArea17;
  WriteAt(23, 2, FaxCArea24);
  WriteAt(23, 3, FaxCArea25);
  WriteAt(23, 4, FaxCArea26);
  repeat
    SetuArea8 := 1;
    SetHelpTopic('FAXMANAG.HLP', '');                                 { Select help for this screen. }
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(1, 6, FaxCArea29, ord(ModeArea38), 1, 20, 0);
    if LastKey=13 then begin
      case FaxCArea29 of
        1: begin
          FaxCoverAssignFile;
        end;
        2: begin
          UserArea12 := GetTermEng3(23, 2, 12, FaxCArea24);
          if (FaxCArea24Value<>0) and ConfirmChoice('Edit file', 0, 1) then begin
            ReportDialogsEditor(FaxCArea28+FaxCArea24);
          end;
        end;
        3: begin
          ChangeFileMgr(2);
          if PbFiArea2<>#0 then begin
            FaxCArea25 := FaxTablGetFaxTabl2(PbFiArea2Text);
          end;
          WriteAt(23, 3, PadRight(FaxCArea25, 12));
        end;
        4: begin
          UserArea12 := GetTermEng3(23, 4, 12, FaxCArea26);
          if (FaxCArea26Value<>0) and ConfirmChoice('Edit file', 0, 1) then begin
            ReportDialogsEditor(FaxCArea28+FaxCArea26);
          end;
        end;
        5: begin
          FaxCoverAssignFileError(FaxCArea24);
        end;
        6: begin
          RunFaxCover;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  SetuArea8 := 0;
  CloseWindow;
end;

end.
