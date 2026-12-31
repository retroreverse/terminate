{ Multi-fax. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FaxCover;
interface
uses TTypes;
procedure FaxCoverAssignFile;
procedure FaxCoverAssignFileError(Arg: string);
procedure ShowFaxCoverFile;
procedure RunFaxCover;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermHelp, Dialogs, TermUtil, FaxConv, FaxDial, Dialer, TermEng, FileMgr, FileUtil,
  WinPick, KeyInput, Windows, StrUtil, OpCrt;
var
  ConfigCharsView: ZSet absolute ConfigChars;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  HelpBufPtr: pointer absolute HelpBuf;
  FaxCArea2Value: byte absolute FaxCArea2;
  FaxCArea4Value: byte absolute FaxCArea4;
  ImpoFlag7Text: string absolute ImpoFlag7;
  UIFlag45Text: string absolute UIFlag45;
{ Fold the text to upper case. }
procedure FaxCoverAssignFile;
var
  Buf190: array[1..80] of byte;
  Temp: TStr79 absolute Buf190;
  Buf191: array[1..256] of byte;
  Temp2: file absolute Buf191;
  Temp3: text absolute Buf191;
  Buf192: array[1..256] of byte;
  Temp4: file absolute Buf192;
  Temp5: text absolute Buf192;
  Val: byte;
  Val2: byte absolute Val;
  Val3: byte;
  Val4: byte absolute Val3;
  Buf193: array[1..126] of byte;
  Val5: byte;
  Val6: byte absolute Val5;
  Val7: byte;
  Val8: byte;
  Val9: byte absolute Val8;
  Val10: byte;
  Val11: byte absolute Val10;
  Temp6: TStr128 absolute Val10;
  Val12: byte;
  Val13: byte absolute Val12;
  Buf194: array[1..13] of byte;
  Temp7: TStr12 absolute Buf194;
  Buf195: array[1..42] of byte;
  Temp8: TStr40 absolute Buf195;
  Buf196: array[1..42] of byte;
  Val14: byte absolute Buf196;
  Temp9: TStr40 absolute Buf196;
  Buf197: array[1..42] of byte;
  Val15: byte absolute Buf197;
  Temp10: TStr40 absolute Buf197;
begin
  Temp8 := FaxRArea8;
  Val14 := 0;
  Val15 := 0;
  Temp7 := FaxCArea4;
  Val4 := 0;
  Temp := FaxCArea5+FaxCArea3;
  if RunFaxConv(Temp)=0 then begin
    if RunFaxConv2(Temp, 0, Temp, 1)=0 then begin
      exit;
    end;
    Val4 := 1;
  end;
  Val2 := 0;
  repeat
    Val13 := 0;
    assign(Temp3, FaxCArea5+FaxCArea2);
    assign(Temp5, FaxCArea5+'MULTI.TMP');
    reset(Temp3);
    if ioresult<>0 then begin
      ShowErrorMessage('Could not open '+FaxCArea2, 1);
      exit;
    end;
    rewrite(Temp5);
    if ioresult<>0 then begin
      close(Temp3);
      exit;
    end;
    {$I+}while (byte(eof(Temp3)))=0 do begin{$I-}
      {$I+}readln(Temp3, Temp6); {$I-}
      UIFlag45 := 0;
      if (Val11<>0) and (Val9<>37) and (Val2<>2) then begin
        if UpperString(WordAt(Temp6, 1))='TOUSER' then begin
          Temp9 := StrUtilCopyText6(Temp6, 7);
        end else begin
          if UpperString(WordAt(Temp6, 1))='FROMUSER' then begin
            Temp8 := StrUtilCopyText6(Temp6, 9);
          end else begin
            if UpperString(WordAt(Temp6, 1))='SUBJECT' then begin
              Temp10 := StrUtilCopyText6(Temp6, 8);
            end else begin
              if UpperString(WordAt(Temp6, 1))='COVER' then begin
                Temp7 := WordAt(Temp6, 2);
              end else begin
                if (copy(Temp6, 1, 3)=':5:') or (copy(Temp6, 1, 3)=':2:') or (Val9<>58) then begin
                  if (Val9=58) and (Val6=58) then begin
                    delete(Temp6, 1, 3);
                  end;
                  Val2 := RunFaxDial2(Temp, FaxSArea2, copy(Temp6, 1, 24), Temp8, Temp9, Temp10, Temp7, 1);
                  if Val2<>0 then begin
                    Val13 := 1;
                  end;
                  UIFlag45Text := ':'+LongStr(Val2)+':';
                end;
              end;
            end;
          end;
        end;
      end;
      {$I+}writeln(Temp5, UIFlag45Text+Temp6); {$I-}
    end;
    close(Temp3);
    close(Temp5);
    erase(Temp2);
    rename(Temp4, FaxCArea5+FaxCArea2);
  until (Val13=0) or (Val2=2);
  if Val4<>0 then begin
    EraseFile(Temp);
  end;
  if Val2<>0 then begin
    ShowErrorMessage('Done', 1);
  end;
end;
{ Check the file operation. }
procedure FaxCoverAssignFileError(Arg: string);
var
  Buf198: array[1..256] of byte;
  Temp11: file absolute Buf198;
  Temp12: text absolute Buf198;
  Buf199: array[1..256] of byte;
  Temp13: file absolute Buf199;
  Temp14: text absolute Buf199;
  Buf193: array[1..126] of byte;
  Val16: byte;
  Val17: byte absolute Val16;
  Val7: byte;
  Val18: byte;
  Val19: byte absolute Val18;
  Val20: byte;
  Val21: byte absolute Val20;
  Temp15: TStr128 absolute Val20;
begin
  assign(Temp12, FaxCArea5+Arg);
  assign(Temp14, FaxCArea5+'MULTI.TMP');
  reset(Temp12);
  if ioresult<>0 then begin
    ShowErrorMessage('Error opening '+FaxCArea5+FaxCArea2, 1);
  end else begin
    rewrite(Temp14);
    if ioresult<>0 then begin
      {$I+}close(Temp12); {$I-}
    end else begin
      while (byte(eof(Temp12)))=0 do begin
        readln(Temp12, Temp15);
        if (Val21<>0) and (Val19<>37) and (Val19=58) and (Val17=58) then begin
          delete(Temp15, 1, 3);
        end;
        writeln(Temp14, Temp15);
      end;
      close(Temp12);
      close(Temp14);
      erase(Temp11);
      rename(Temp13, FaxCArea5+Arg);
      ShowErrorMessage('Done', 1);
    end;
  end;
end;
{ Run fax cover. }
procedure RunFaxCover;
var
  Buf200: array[1..256] of byte;
  Temp16: text absolute Buf200;
  Buf193: array[1..126] of byte;
  Val22: byte;
  Val23: byte absolute Val22;
  Val7: byte;
  Val24: byte;
  Val25: byte absolute Val24;
  Val26: byte;
  Val27: byte absolute Val26;
  Temp17: TStr128 absolute Val26;
  Buf201: array[1..130] of byte;
  Temp18: TStr128 absolute Buf201;
  Val28: byte;
  Val29: byte absolute Val28;
  Buf202: array[1..5] of byte;
  Total8: longint absolute Buf202;
  Buf203: array[1..4] of byte;
  Total9: longint absolute Buf203;
  { Window for Cost estimate. }
  procedure FaxCoverAssignFileError2;
  begin
    WriteColourAt(63, 23, FileFlag16, PadRight(CallArea, 6)+StrUtilDeleteText4(Total9));
  end;
begin
  Temp18 := LongStr(FaxCNum18);
  LastKey := ShowTermUtil2(Temp18, 'Average seconds per fax', 30, ConfigCharsView);
  if LastKey=13 then begin
    FaxCNum18 := LeadingNumber(Temp18);
    Val29 := FidoFlag11;
    FidoFlag11 := 0;
    assign(Temp16, FaxCArea5+FaxCArea2);
    reset(Temp16);
    if ioresult<>0 then begin
      ShowErrorMessage('Error opening '+FaxCArea5+FaxCArea2, 1);
    end else begin
      OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, ' Cost estimate ');
      WriteColourAt(0, 22, SetuFlag31, 'Ã'+RepeatChar(196, 78)+'´');
      SetWindow(CentreCol - 37, 2, CentreCol + 38, 22);
      WriteColourAt(2, 23, SetuFlag33, 'Total estimate ('+LongStr(FaxCNum18)+' secs)');
      Total9 := 0;
      {$I+}while (byte(eof(Temp16)))=0 do begin{$I-}
        {$I+}readln(Temp16, Temp17); {$I-}
        if (Val27<>0) and (Val25<>37) then begin
          Temp18 := UpperString(WordAt(Temp17, 1));
          if (Temp18<>'TOUSER') and (Temp18<>'FROMUSER') and (Temp18<>'SUBJECT') and (Temp18<>'COVER')
then begin
            if (Val25=58) and (Val23=58) then begin
              delete(Temp17, 1, 3);
            end;
            DialerReadDateFile(FaxSArea2, Temp17);
            Total8 := GetTermEng4(FaxCNum18) + DialTotal2;
            inc(Total9, Total8);
            UserFlag51 := SetuFlag34;
            {$I+}writeln(output, ' '+PadRight(Temp17, 24)+' '+PadRight(CallArea, 6)+StrUtilDeleteText4(Total8)); {$I-}
            FaxCoverAssignFileError2;
          end;
        end;
      end;
      close(Temp16);
      FaxCoverAssignFileError2;
      FidoFlag11 := Val29;
      LastKey := ReadKeyCode;
      CloseWindow;
    end;
  end;
end;
{ Window for Multi fax. }
procedure ShowFaxCoverFile;
begin
  OpenWindow(CentreCol - 30, 4, CentreCol + 30, 11, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Multi fax ');
  UserFlag51 := SetuFlag31;
  ProcessWindows(21, 1, 21, 6, 179);
  WriteAt(21, 0, chr(UserFlag3));
  WriteAt(21, 7, chr(UserFlag4));
  UserFlag51 := SetuFlag33;
  WriteAt(2, 1, 'Start multifax');
  WriteAt(2, 2, 'Phonelist');
  WriteAt(2, 3, 'File to fax');
  WriteAt(2, 4, 'Multi cover page');
  WriteAt(2, 5, 'Reset phonelist');
  WriteAt(2, 6, 'Cost estimate');
  UserFlag51 := SetuFlag34;
  WriteAt(23, 2, FaxCArea2);
  WriteAt(23, 3, FaxCArea3);
  WriteAt(23, 4, FaxCArea4);
  repeat
    UserFlag := 1;
    SetHelpTopic('FAXMANAG.HLP', '');
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, 6, FaxCFlag2, SetuFlag36, 1, 20, 0);
    if LastKey=13 then begin
      case FaxCFlag2 of
        1: begin
          FaxCoverAssignFile;
        end;
        2: begin
          SetuNum5 := GetTermEng3(23, 2, 12, FaxCArea2);
          if (FaxCArea2Value<>0) and (ConfirmChoice('Edit file', 0, 1)<>0) then begin
            ReportDialogsEditor(FaxCArea5+FaxCArea2);
          end;
        end;
        3: begin
          FileMgrClearBuffer(2);
          if ImpoFlag7<>0 then begin
            FaxCArea3 := NamePart(ImpoFlag7Text);
          end;
          WriteAt(23, 3, PadRight(FaxCArea3, 12));
        end;
        4: begin
          SetuNum5 := GetTermEng3(23, 4, 12, FaxCArea4);
          if (FaxCArea4Value<>0) and (ConfirmChoice('Edit file', 0, 1)<>0) then begin
            ReportDialogsEditor(FaxCArea5+FaxCArea4);
          end;
        end;
        5: begin
          FaxCoverAssignFileError(FaxCArea2);
        end;
        6: begin
          RunFaxCover;
        end;
      end;
      LastKey := 0;
    end;
  until LastKey=27;
  UserFlag := 0;
  CloseWindow;
end;
end.
