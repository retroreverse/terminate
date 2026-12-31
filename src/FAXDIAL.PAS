{ Fax transmit/receive status. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FaxDial;
interface
uses Imports;
procedure DrawFaxDial(Arg4: string);
function GetFaxDial(Arg4: byte): string;
procedure DrawFaxDial2;
procedure ShowFaxDialPage(Arg4: byte);
procedure RunFaxDialError(Arg2: word; Arg3: word; Arg4: pointer);
function FaxDialGetFaxDial3: byte;
procedure DrawFaxDialPage(Arg3: pointer; Arg5: byte; Arg4: byte);
procedure FaxDialCheckStatus(Arg11: pointer; Arg2: string; Arg5: TStr79; Arg4: byte);
function RunFaxDial2(Arg13: TStr79; Arg14: TStr30; Arg7: TStr24; Arg9: TStr30; Arg11: TStr30; Arg2: TStr40; Arg5: TStr12;
  Arg4: byte): byte;
implementation

{ Call WriteColourAt and UpdateOpCrt5. }
procedure DrawFaxDial(Arg4: string);

begin
  { Display the text with its screen attribute. }
  WriteColourAt(13, 23, SetuArea17, PadRight(copy(Arg4, 1, 60), 60));
  UpdateOpCrt5(13, 23);
end;


{ Dispatch on Arg4. }
function GetFaxDial(Arg4: byte): string;

begin
  case Arg4 of
    1: begin
      GetFaxDial := 'Detect ';
    end;
    2: begin
      GetFaxDial := 'Class 1';
    end;
    3: begin
      GetFaxDial := 'Class 2';
    end;
    4: begin
      GetFaxDial := 'CAS    ';
    end;
  else
    GetFaxDial := 'Unknown';
  end;
end;


{ Call WriteAt. }
procedure DrawFaxDial2;

begin
  UserArea76 := SetuArea17;
  WriteAt(16, 1, DeviDialGetError(ord(ExtPArea30)));
  WriteAt(16, 3, GetFaxDial(FaxRArea21));
  WriteAt(16, 6, FaxRArea22);
  if FaxRArea8<>nil then begin
    WriteAt(16, 2, copy(PFields(FaxRArea8)^.f, 1, 39));
    WriteAt(16, 4, copy(PFields2(FaxRArea8)^.f, 1, 39));
    WriteAt(16, 5, copy(PFields3(FaxRArea8)^.f, 1, 39));
  end;
end;


{ Call OpenWindow and RunWindows4. }
procedure ShowFaxDialPage(Arg4: byte);
var
  Temp: TByteArray1;  { temp }
  Value: TStr20;

begin
  if Arg4<>0 then begin
    Value := ' Fax send ';
  end else begin
    Value := ' Fax receive ';
  end;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), UserArea26, UserArea28, 3, 0, UserArea27, Value);
  RunWindows4;
  UserArea76 := UserArea26;
  WriteAt(0, 7, '√'+RepeatChar(196, 78)+'¥');
  WriteAt(0, 14, '√'+RepeatChar(196, 78)+'¥');
  WriteAt(0, 18, '√'+RepeatChar(196, 78)+'¥');
  WriteAt(0, 22, '√'+RepeatChar(196, 78)+'¥');
  ProcessWindows(14, 1, 14, 6, 179);
  WriteAt(14, 0, ModeArea2);
  WriteAt(14, 7, '¡');
  ProcessWindows(56, 1, 56, 6, 179);
  WriteAt(56, 0, ModeArea2);
  WriteAt(56, 7, '¡');
  ProcessWindows(19, 8, 19, 13, 179);
  WriteAt(19, 7, '¬');
  WriteAt(19, 14, '¡');
  ProcessWindows(48, 8, 48, 13, 179);
  WriteAt(48, 7, '¬');
  WriteAt(48, 14, '¡');
  ProcessWindows(66, 8, 66, 13, 179);
  WriteAt(66, 7, '¬');
  WriteAt(66, 14, '¡');
  ProcessWindows(54, 15, 54, 17, 179);
  WriteAt(54, 14, '¬');
  WriteAt(54, 18, '¡');
  ProcessWindows(11, 15, 11, 17, 179);
  WriteAt(11, 14, '¬');
  WriteAt(11, 18, '≈');
  ProcessWindows(11, 19, 11, 23, 179);
  WriteAt(11, 22, '≈');
  WriteAt(11, 24, ModeArea3);
  UserArea76 := UserArea28;
  WriteAt(2, 1, 'Device');
  WriteAt(2, 2, 'Chip');
  WriteAt(2, 3, 'Class');
  WriteAt(2, 4, 'Model');
  WriteAt(2, 5, 'Revision');
  WriteAt(2, 6, 'Station ID');
  WriteAt(2, 8, 'Connection speed');
  WriteAt(2, 9, 'Remote ID');
  WriteAt(2, 10, 'Error correction');
  WriteAt(2, 11, 'High resolution');
  WriteAt(2, 12, 'Faxes received');
  WriteAt(2, 13, 'File name');
  WriteAt(50, 8, 'Page');
  if Arg4<>0 then begin
    WriteAt(50, 9, 'Bytes sent');
  end else begin
    WriteAt(50, 9, 'Bytes received');
  end;
  WriteAt(50, 10, 'CPS rate');
  WriteAt(50, 11, 'Online');
  if Arg4<>0 then begin
    UserArea76 := UserArea28;
    WriteAt(58, 5, '∞∞∞∞∞∞∞∞∞∞∞∞∞∞∞∞∞∞∞∞');
    WriteAt(58, 6, '0%      50%     100%');
    WriteAt(50, 12, 'Progress');
    WriteAt(50, 13, 'Costs'+StrUtilCopyData(CallArea17, 5));
  end;
  WriteAt(2, 15, 'Fax path');
  WriteAt(2, 16, 'Printer');
  WriteAt(2, 17, 'Log');
  if Arg4<>0 then begin
    WriteAt(2, 19, 'From');
    WriteAt(2, 20, 'To');
    WriteAt(2, 21, 'Subject');
  end else begin
    WriteAt(56, 15, 'To print');
    WriteAt(56, 16, 'Printing');
    WriteAt(56, 17, 'Page     of');
    WindowsCopyText(13, 21, '^'+LongStr(word(ord(ModeArea37)))+'T^'+LongStr(word(ord(UserArea28)))+'oggle printing');
  end;
  WriteAt(2, 23, 'Status');
end;


{ Call DrawFaxDial. }
procedure RunFaxDialError(Arg2: word; Arg3: word; Arg4: pointer);

begin
  DrawFaxDial('Error: '+RunApMisc(PWord(Arg4)^ mod 10000));
end;


{ Call TermKeysUpdateTermKeys19 and compute the return value. }
function FaxDialGetFaxDial3: byte;

begin
  FaxDialGetFaxDial3 := 0;
  if GetScreSave then begin
    LastKey := ScreSaveGetScreSave;                                   { Check the keyboard input. }
    if LastKey=27 then begin
      FaxDialGetFaxDial3 := 1;
    end;
  end;
  if (FaxRArea23>0) and (word(FaxRArea23)<ElapsedSecs(8)) then begin
    FaxDialGetFaxDial3 := 1;
    TermKeysUpdateTermKeys19('Forced timeout, aborting', 1);
    LastKey := 61442;
  end;
end;


{ Dispatch on Num3 and call StartClock, DrawFaxDial. }
procedure DrawFaxDialPage(Arg3: pointer; Arg5: byte; Arg4: byte);
var
  Total: longint;  { trunc result }
  Num: word;
  Num2: word;
  Total2: longint;  { argument to SetFaxQueue2 }
  Temp2: TByteArray4;  { argument to SetFaxQueue2 }
  Total3: longint;  { argument to SetFaxClass6 }
  Value2: byte;
  Value: byte;
  Num3: word;
  Total4: longint;  { total4 }
  Value3: byte absolute Total4;

begin
  if PortStatus=0 then begin
    if FaxDArea2+PFields4(PPointer(Arg3)^)^.f<>FaxRArea9 then begin
      StartClock(8);                                                  { Mark the start of the interval. }
      FaxRArea9 := FaxDArea2+PFields4(PPointer(Arg3)^)^.f;
    end;
    Num3 := FaxDataGetFaxData15(Arg3);
    if Num3<>FaxDArea4 then begin
      FaxDArea3 := 1;
      if (FaxDArea4=3) or (FaxDArea4=4) then begin
        FaxDArea4 := Num3;
      end;
    end else begin
      FaxDArea3 := 0;
    end;
    if Arg5<>0 then begin
      DrawFaxDial('Fax transmission beginning');
      FaxDArea4 := 65535;
    end else if Arg4<>0 then begin
      DrawFaxDial('Fax transmission ended');
    end else begin
      if FaxDArea3=0 then begin
        case Num3 of
          4, 3: begin
          end;
        else
          exit;
        end;
      end;
      case Num3 of
        20: begin
          DrawFaxDial('Waiting to process CAS send event');
        end;
        1: begin
          DrawFaxDial('Initializing fax modem');
        end;
        2: begin
          { Display the text with its screen attribute. }
          WriteColourAt(21, 13, SetuArea17, PadRight(ApmiApmoGetApmiApmo6(GetFaxData4(Arg3)), 12));
          DrawFaxDial('Dialing/waiting for connection: '+PFields6(PFields5(FaxRArea7)^.f)^.f+FaxRArea38);
        end;
        41: begin
          DrawFaxDial('Got called-station ID');
          WriteColourAt(21, 9, SetuArea17, PadRight(copy(TrimLeft(GetFaxClass3(Arg3)), 1, 26), 26));
          RunTermEng3('Station ID: '+TrimLeft(GetFaxClass3(Arg3)));
          StartClock(1);
          StartClock(6);
        end;
        40: begin
          SetFaxClass6(Arg3, Total3, Value2, Value);
          WriteColourAt(21, 8, SetuArea17, LongStr(Total3)+'  ');     { Display the text with its screen attribute. }
          WriteAt(21, 10, OnOff(boolean(Value)));
          WriteAt(21, 11, OnOff(boolean(Value2)));
        end;
        4: begin
          EngArea20 := 1;
          if FaxRArea21=5 then begin
            SetFaxQueue2(Arg3, Num, Num2, Total2, Temp2);
          end else begin
            SetFaxClass5(Arg3, Num, Num2, Total2, Temp2);
          end;
          if ElapsedSecs(6)>0 then begin
            WriteAt(69, 10, NumberField(Total2 div ElapsedSecs(6), 9));
          end;
          if Num2=0 then begin
            WriteColourAt(69, 8, SetuArea17, 'Coverpage');            { Display the text with its screen attribute. }
          end else begin
            Total2 := FaxDArea2+PFields4(PPointer(Arg3)^)^.f;
            WriteColourAt(69, 8, SetuArea17, NumberField(Num2, 9));
            if pointer(FaxDArea)<>nil then begin
              Total := trunc(Total2*1.0/FaxDArea*100.0);
            end else begin
              Total := 0;
            end;
            if (Num2=Num) and (Total>=90) then begin
              Total := 100;
            end;
            WriteAt(69, 12, NumberField(Total, 8)+'%');
            UpdateOpCrt5(69, 12);
            Total4 := Total div 5;
            if Total4>20 then begin
              Total4 := 20;
            end;
            WriteAt(58, 5, RepeatChar(219, Value3));
          end;
          DrawFaxDial('Sending page');
          WriteAt(69, 9, NumberField(Total2, 9));
          WriteAt(73, 11, copy(GetMenuFmt(1), 4, 5));
          WriteAt(70, 13, StrUtilDeleteText4(TermEngGetTermEng10(pointer(ElapsedSecs(1)))));
        end;
        5: begin
          if FaxRArea21=5 then begin
            SetFaxQueue2(Arg3, Num, Num2, Total2, Temp2);
          end else begin
            SetFaxClass5(Arg3, Num, Num2, Total2, Temp2);
          end;
          if Num2<>0 then begin
            inc(FaxDArea2, PFields4(PPointer(Arg3)^)^.f);
            PFields4(PPointer(Arg3)^)^.f := 0;
          end else begin
            FaxDArea2 := 0;
            PFields4(PPointer(Arg3)^)^.f := 0;
          end;
          DrawFaxDial('Sending end-of-page');
        end;
        7: begin
          DrawFaxDial('Page accepted');
          StartClock(6);                                              { Mark the start of the interval. }
        end;
      end;
    end;
  end;
end;


{ Dispatch on Arg4 and call RunTermEng3. }
procedure FaxDialCheckStatus(Arg11: pointer; Arg2: string; Arg5: TStr79; Arg4: byte);
var
  Temp3: TByteArray4;  { temp3 }

begin
  with PView(Arg11)^ do begin
  end;
  case Arg4 of
    0: begin
      RunTermEng3('StartSend '+Arg5+'  to '+Arg2);
    end;
    1: begin
      RunTermEng3('EndSend ');
    end;
    2: begin
      RunTermEng3('FailSend '+RunApMisc(PortStatus));
    end;
  end;
end;


{ Update DgroArea74, FaxDArea2, FaxDArea and call RunTermEng7. }
function RunFaxDial2(Arg13: TStr79; Arg14: TStr30; Arg7: TStr24; Arg9: TStr30; Arg11: TStr30; Arg2: TStr40; Arg5: TStr12;
  Arg4: byte): byte;
var
  Num4: word;
  Value4: byte;
  Temp4: TByteArray1;  { temp4 }
  Temp5: TStr79;  { temp5 }
  Value5: byte;
  Temp6: TByteArray257;  { temp6 }
  Value6: byte;
  Temp7: TByteArray1;  { temp7 }
  Num5: word;
  Num6: word;
  Value7: byte;
  Value8: byte;
  Value9: byte;
  ArgView: byte absolute Arg5;
  Value10: byte absolute Temp5;
  Temp8: text absolute Temp6;
  Value11: byte absolute Num4;

  { Associate a path with Temp8. }
  procedure FaxDialUpdateFaxDial4;

    { Associate a path with Temp8. }
    procedure FaxDialWriteAbort;

    begin
      StartClock(8);                                                  { Mark the start of the interval. }
      if FaxDArea8<>0 then begin
        StartClock(6);
        repeat
          WriteColourAt(74, 23, ModeArea37, NumberField(FaxDArea8-ElapsedSecs(6), 3));
          ScanMenuFmt(100);
        until (FaxDArea8<=ElapsedSecs(6)) or GetScreSave;
        if GetScreSave then begin
          LastKey := ScreSaveGetScreSave;
          if LastKey=27 then begin
            ApMiscUpdateApMisc(2926);
          end else begin
            dec(Value4);
          end;
        end;
        StartClock(8);                                                { Mark the start of the interval. }
      end;
    end;


  begin
    FaxRArea9 := -1;
    StartClock(8);
    Value4 := 0;
    if ArgView<>0 then begin
      Temp5 := FaxCArea28+Arg5;
    end else begin
      Value10 := 0;
    end;
    if (SetuArea10=139) and (StarArea12=0) then begin
      Temp5 := FaxCArea28+GetStrUtil14('2ú∂>çt#Î©ΩH¥', 21298, -1161939267);
      assign(Temp8, Temp5);                                           { Associate the file with its DOS name. }
      SetFAttr(Temp6, 32);
      NodeArea8 := ioresult;
      rewrite(Temp8);
      if ioresult=0 then begin
        {$I+}writeln(Temp8); {$I-}
        {$I+}writeln(Temp8, '‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹   ‹‹‹‹‹‹‹‹‹‹‹    ‹‹‹‹ ‹‹‹‹‹‹    ‹‹‹‹‹‹  ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹'); {$I-}
        {$I+}writeln(Temp8, '∞                     ﬂ‹ ∞          ﬂ‹  ∞  € ∞     ﬂ‹  ∞     ﬂ‹∞              €'); {$I-}
        {$I+}writeln(Temp8, 'ﬂﬂﬂ€  €ﬂﬂﬂﬂﬂﬂ€ﬂﬂﬂﬂﬂﬂﬂ‹  ≤ﬂﬂﬂ€ﬂ€  €ﬂ‹  € ﬂﬂﬂ€ ﬂﬂﬂ€ﬂ‹  € ﬂﬂﬂ€ﬂ€  € €  €ﬂﬂﬂﬂﬂﬂ€ﬂﬂﬂ'); {$I-}
        {$I+}writeln(Temp8, '   ∞  € ∞    ≤  ∞ﬂﬂﬂﬂﬂ ‹ﬂ∞  € ∞  € ∞  € ∞  € ∞  € ∞  € ∞  €‹∞  € ∞  € ∞    ≤'); {$I-}
        {$I+}writeln(Temp8, '   ∞  € ∞  €ﬂﬂ  ∞    ‹ﬂ  ∞  € ∞  € ∞  € ±  € ±  € ±  € ±  €    € ∞  € ±  €ﬂﬂ'); {$I-}
        {$I+}writeln(Temp8, '   ±  € ±  ﬂ‹‹‹ ±  ‹‹ ﬂ‹ ±  € ±  € ±  € ±  € ±  € ±  € ±  €ﬂ±  € ±  € ±  ﬂ‹‹‹‹‹'); {$I-}
        {$I+}writeln(Temp8, '   ≤  € ≤     ≤ ≤  ≤ € ≤ ≤  € ≤  € ≤  € ≤  € ≤  € ≤  € ≤  € ≤  € ≤  € ≤       ≤'); {$I-}
        {$I+}writeln(Temp8, '   ﬂﬂﬂﬂ ﬂﬂﬂﬂﬂﬂﬂ ﬂﬂﬂﬂ ﬂﬂﬂ ﬂﬂﬂﬂ ﬂﬂﬂﬂ ﬂﬂﬂﬂ ﬂﬂﬂﬂ ﬂﬂﬂﬂ ﬂﬂﬂﬂ ﬂﬂﬂﬂ ﬂﬂﬂﬂ ﬂﬂﬂﬂ ﬂﬂﬂﬂﬂﬂﬂﬂﬂ'); {$I-}
        {$I+}writeln(Temp8, GetStrUtil14(
    'ÖD£'#13'<FÊqñ∫ß£ÆÿüÜ›»s•©À¥V4π◊qäª'#7'H'#13'áââ Oe†'#30'n'#20'”•.:ﬂÖuÚøUˆ˛“Dπ˘÷>ÄŸ'#13'™', 36575, -1161908259));
    {$I-}
        {$I+}writeln(Temp8, GetStrUtil14(
    'Ú«|'#21'Ë;1Ã)©üüCÿ0‰eœ{?Ÿ{©b'#7'D%'#14#10'æ'#3'[8-õ'#5'ÌSÇ3¸»∞gG“Á∂'#26#9'\º›'#31'¥/õy˘'#6'&ﬁìôX‚ºˆa', 56812,
    -1161910277)); {$I-}
        {$I+}writeln(Temp8); {$I-}
        {$I+}writeln(Temp8, GetStrUtil14('5'#14#127'O2ˇ}˜,'#29'{mΩ'#22'è—Ä%'#7#7'¬ˆDº¿f&•ö', 1205, -1161951279)+Arg9);
    {$I-}
        {$I+}writeln(Temp8, GetStrUtil14(#15'KUº '#16'ÇÒpÙÚUÌA—¥‚î÷TÂÇ‚«7J'#25'a', 20057, -1161950865)+' '+PbSeArea354);
  {$I-}
        {$I+}writeln(Temp8, GetStrUtil14('b@Z&˘]ÆÙÉ–3•k 5ÂE•†˜'#2'˘úΩ ›¨Tz', 36413, -1161953138)+Arg11); {$I-}
        {$I+}writeln(Temp8, GetStrUtil14('HjxI^õv,¡D)pö#˙ÜTÇáîLoÅ¯ﬂf”„À', 96181, -1161946338)+Arg7); {$I-}
        {$I+}writeln(Temp8, GetStrUtil14(#11'n!YìßòËΩË'#7'^ôÒ†Ú$'#28#19'K{Ù'#27#24'Ã…ﬂµÀ', 39146, -1161945523)+Arg2);
  {$I-}
        {$I+}writeln(Temp8); {$I-}
        {$I+}close(Temp8); {$I-}
      end;
    end;
    FaxDataSetStatus2(FaxRArea7, Arg7, Arg13, Temp5);
    if FaxRArea21=5 then begin
      PollFaxQueue(longint(FaxRArea7));
    end else begin
      repeat
        inc(Value4);
        FaxClassSetStatus8(FaxRArea7);
        repeat
          Value5 := RunFaxClass10(FaxRArea7);
        until Value5=3;
        if PortStatus=9802 then begin
          if Value4<Arg4 then begin
            DrawFaxDial('Busy, waiting to redial ESC=abort, SPACE=dial');
            FaxDialWriteAbort;
            WriteColourAt(74, 23, UserArea28, '   ');                 { Display the text with its screen attribute. }
          end else begin
            Value4 := 255;
          end;
        end;
      until (PortStatus<>9802) or (Value4=255) and (Arg4<>0);
    end;
  end;


  { Call FaxQueueSetStatus and TermKeysUpdateTermKeys19. }
  procedure ReportFaxDialStatus;

  begin
    FaxQueueSetStatus(FaxRArea7, FaxRArea22);
    if PortStatus<>0 then begin
      TermKeysUpdateTermKeys19('Could not initialize CAS fax record, status = '+LongStr(PortStatus), 1);
    end else begin
      SetFaxQueue(FaxRArea7, @FaxDialGetFaxDial3);
      SetFaxData2(FaxRArea7, @DrawFaxDialPage);
      SetFaxData7(FaxRArea7, @FaxDialCheckStatus);
      SetFaxData5(FaxRArea7, Arg9);
      SetFaxData4(FaxRArea7, Arg11);
      FaxDialUpdateFaxDial4;
      if PortStatus=0 then begin
        RunFaxDial2 := 0;
      end;
      FreeFaxQueue(FaxRArea7);
    end;
  end;


  { Dispatch on PortStatus and call FaxClassSetStatus7, TermKeysUpdateTermKeys19. }
  procedure DrawFaxDialModem;
  var
    Total5: longint;  { argument to DispatchFaxClass }
    Value12: byte;
    Temp9: TStr80;  { argument to pos }
    Value13: byte absolute Temp9;

  begin
    FaxClassSetStatus7(FaxRArea7, FaxRArea22, longint(EngArea8));
    if FaxRArea7=nil then begin
      TermKeysUpdateTermKeys19('Could not start fax, status = '+LongStr(PortStatus), 1);
      Num4 := 6;
    end else begin
      FaxCArea12 := FaxCArea28+PbSeArea401;
      SetApCom6(EngArea8, @FaxDialGetFaxDial3);
      SetApCom3(EngArea8, @RunFaxDialError);
      SetFaxData2(FaxRArea7, @DrawFaxDialPage);
      Temp9 := FaxVArea10;
      CallArea4 := pos('$V', Temp9);                                  { Locate the text in the string. }
      if (Value13<76) and (CallArea4<>0) then begin
        delete(Temp9, CallArea4, 2);
        insert(FidoArea15, Temp9, CallArea4);
      end;
      SetFaxClass8(FaxRArea7, Temp9);
      SetFaxData3(FaxRArea7, Arg2);
      SetFaxData5(FaxRArea7, FaxRArea36);
      SetFaxData4(FaxRArea7, FaxRArea37);
      SetFaxClass(FaxRArea7, '');
      SetFaxClass9(FaxRArea7, Arg14);
      SetFaxData7(FaxRArea7, @FaxDialCheckStatus);
      FaxDataUpdateFaxData26(FaxRArea7, 1);
      FaxDataUpdateFaxData26(FaxRArea7, 4);
      TermEngWriteWrite10(FaxVArea7, 0);
      WaitTicks(100);
      FlushInBuffer(longint(EngArea8));
      FaxRArea21 := FaxVArea4;
      if PByte(FaxRArea8)^=0 then begin
        DrawFaxDial('Retrieving modem information...');
        if FaxClassCopyText2(FaxRArea7, PFields7(FaxRArea8)^.f, PFields8(FaxRArea8)^.f, PFields9(FaxRArea8)^.f, PFields10(
  FaxRArea8)^.f, 1) then begin
          PByte(FaxRArea8)^ := 1;
          FaxClassGetFaxClass22(FaxRArea7, PFields11(FaxRArea8)^.f, PFields12(FaxRArea8)^.f, PFields13(FaxRArea8)^.f, 0);
        end else begin
          FreeFaxClass2(FaxRArea7);
          if PortResult<>2926 then begin
            TermKeysUpdateTermKeys19('Not a faxmodem', 1);
          end;
          Num4 := 6;
          exit;
        end;
      end;
      if PFields7(FaxRArea8)^.f<>50 then begin
        FaxRArea21 := 2;
      end;
      FaxRArea21 := GetFaxClass(FaxRArea7, FaxVArea4);
      DrawFaxDial2;
      WriteAt(13, 15, copy(FaxVArea18, 1, 40));
      if FaxRArea21=3 then begin
        DrawFaxDial('Testing modem features...');
        DispatchFaxClass(FaxRArea7, Total5, Value12);
        DrawFaxDial('Max bits/second: '+LongStr(Total5)+'  Error checking: '+OnOff(Value12=49));
        FaxClassUpdateFaxClass59(FaxRArea7, FaxVArea5, Value12);
      end;
      FaxClassUpdateFaxClass59(FaxRArea7, FaxVArea5, FaxVArea8);
      FaxDialUpdateFaxDial4;
      case PortStatus of
        0: begin
          EngArea20 := 1;
          DrawFaxDial('Fax transmit session complete');
          Num4 := 0;
        end;
        2923, 2926, 9800, 9801, 9802, 9803, 9805, 9806: begin
          DrawFaxDial(RunApMisc(PortStatus));
          Num4 := 6;
        end;
        9807: begin
          DrawFaxDial('Error during session');
          DrawFaxDial('Hangup result was '+LongStr(FaxClassGetFaxClass27(FaxRArea7)));
          Num4 := 6;
        end;
      else
        DrawFaxDial(RunApMisc(PortStatus));
      end;
      case PortStatus of
        0: begin
          Num4 := 0;
          FaxCArea27 := ElapsedSecs(1);
        end;
        2923: begin
          Num4 := 1;
        end;
        2926: begin
          if LastKey=61442 then begin                                 { Check the keyboard input. }
            Num4 := 1;
          end else begin
            Num4 := 2;
          end;
        end;
        9800: begin
          Num4 := 3;
        end;
        9801: begin
          Num4 := 4;
        end;
        9802: begin
          Num4 := 5;
        end;
      else
        Num4 := 6;
      end;
      FreeFaxClass2(FaxRArea7);
    end;
  end;


begin
  DgroArea74 := Secs2Tics(FaxVArea15);
  FaxDArea2 := 0;
  FaxDArea := FaxTablSetReset(Arg13);
  if EngArea24=#1 then begin
    RunTermEng7;
    Num5 := EngArea25;
    Num6 := FidoArea22;
    EngArea25Count := 536872960;
    Value7 := FaxDArea5;
    FaxDArea5 := 1;
    Value8 := FaxDArea6;
    FaxDArea6 := 0;
    Value9 := FaxDArea7;
    FaxDArea7 := 0;
    ReportTermEngAddress(1);
  end;
  if ModeArea6>19200 then begin
    ChangeBaud(EngArea8, 19200);
  end;
  Num4 := 6;
  if EngArea8=nil then begin
    TermKeysUpdateTermKeys19('Could not open port', 1);
  end else begin
    ShowFaxDialPage(1);
    RunTermEng3('Fax started ');
    FaxRArea38 := Arg7;
    FaxRArea37 := Arg11;
    WriteColourAt(13, 19, SetuArea17, Arg9);                          { Display the text with its screen attribute. }
    WriteAt(13, 20, Arg11);
    WriteAt(45, 20, Arg7);
    WriteAt(13, 21, Arg2);
    Value6 := FaxCArea22;
    FaxCArea22 := 0;
    DialerReadDateFile(Arg7, UserArea52);
    FaxCArea22 := Value6;
    StartClock(1);
    StartClock(8);
    if FaxRArea21=5 then begin
      ReportFaxDialStatus;
    end else begin
      DrawFaxDialModem;
    end;
    RunTermEng3('Fax ended');
    ReportDialogsCarrier2(1);
    if ExtPArea26<>0 then begin
      TermKeysUpdateTransfer(2);
    end;
    if (Num4=0) and ((FileArea20<>(-1)) and (ElapsedSecs(1)>15)) then begin
      inc(PFields14(FidoArea32View[FileArea20])^.f);
      TermKeysUpdateTime(1, nil);
    end;
    CloseWindow;
    RunFaxDial2 := Value11;
    if EngArea24=#1 then begin
      ChangeBaud(EngArea8, ModeArea6);
      RunTermEng7;
      EngArea25 := Num5;
      FidoArea22 := Num6;
      FaxDArea5 := Value7;
      FaxDArea6 := Value8;
      FaxDArea7 := Value9;
      ReportTermEngAddress(1);
    end;
  end;
end;

end.
