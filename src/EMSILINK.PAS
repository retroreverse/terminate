{ EMSI mailer handshake. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit EmsiLink;
interface
uses Imports;
procedure EmsiLinkWriteLine(Arg5: string);
function EmsiLinkGetEmsiLink2(Arg5: char): string;
procedure ScanEmsiLink;
function EmsiLinkGetEmsiLink3(var Arg9; var Arg10; var Arg11; var Arg12; var Arg13; var Arg3; Arg7: byte; var Arg5):
  boolean;
implementation

procedure EmsiLinkWriteLine(Arg5: string);
var
  ArgView: byte absolute Arg5;

begin
  if ArgView<>0 then begin
    UserArea95 := UserArea32;
    Arg5 := ReplaceChars(Arg5, [95], 32);
    RunTermEng3(Arg5);
    { Finish the output line. }
    writeln(StdOutput, #13+MenuFmtGetMenuFmt6+' '+MenuFmtReadTime2+' '+Arg5);
    UserArea95 := UserArea33;
  end;
end;


function EmsiLinkGetEmsiLink2(Arg5: char): string;
var
  Value: string;
  Value2: byte absolute Value;

begin
  Value2 := 0;
  inc(CallArea4);
  while (PItems(IemsArea3)^[CallArea4]<>Arg5) and (CallArea4<=EmsiArea2) do begin
    if Value2<255 then begin
      Value := Value+PItems(IemsArea3)^[CallArea4];
    end;
    inc(CallArea4);
    if (PItems(IemsArea3)^[CallArea4]=Arg5) and (PItems(IemsArea3)^[CallArea4+1]=Arg5) then begin
      if Value2<255 then begin
        Value := Value+Arg5;
      end;
      inc(CallArea4, 2);
    end;
  end;
  inc(CallArea4);
  EmsiLinkGetEmsiLink2 := GetStrUtil15(Value);
end;


procedure ScanEmsiLink;
var
  Temp: TByteArray254;
  Value3: byte;
  Value: byte;

begin
  Value := 0;
  inc(CallArea4);
  while not (PItems(IemsArea3)^[CallArea4] in [#0, '}']) do begin
    with PView(EmsiArea)^ do begin
      if FieldValue<20 then begin
        inc(FieldValue);
        while not (PItems(IemsArea3)^[CallArea4] in [#0, #32, '@', '}']) do begin
          if FieldData[FieldValue].a<25 then begin
            FieldData2[FieldValue] := FieldData2[FieldValue]+PItems(IemsArea3)^[CallArea4];
          end;
          inc(CallArea4);
        end;
        if PItems(IemsArea3)^[CallArea4]='@' then begin
          while not (PItems(IemsArea3)^[CallArea4] in [#0, #32, '}']) do begin
            inc(CallArea4);
          end;
        end;
      end;
    end;
    if PItems(IemsArea3)^[CallArea4]<>'}' then begin
      inc(CallArea4);
    end;
  end;
  inc(CallArea4);
end;


function EmsiLinkGetEmsiLink3(var Arg9; var Arg10; var Arg11; var Arg12; var Arg13; var Arg3; Arg7: byte; var Arg5):
  boolean;
label Branch, Branch2, Branch3, Branch4, Branch5, Branch6, Branch7;
var
  Value4: byte;
  Temp2: TByteArray1;
  Temp3: TStr10;
  Temp4: TByteArray1;
  Temp5: TStr80;
  Num: word;
  Num2: word;
  Num3: word;
  Num4: word;
  Num5: word;
  Temp6: TByteArray2;
  Value5: byte;
  Temp7: TByteArray1;
  Num6: word;
  Temp8: TByteArray12;
  Num7: word;
  Temp9: TByteArray16;
  Num8: word;
  Num9: word;
  Num10: word;
  Num11: word;
  Temp10: TByteArray20;
  Temp11: TByteArray60;
  Num12: word;
  Num13: word;
  Num14: word;
  Temp12: TByteArray4;
  Temp13: TFields3 absolute Num2;
  Value6: byte absolute Num2;
  Value7: byte absolute Num14;
  Temp14: TItems4 absolute Temp11;
  Temp15: TItems5 absolute Temp10;
  Value8: byte absolute Temp3;
  Value9: byte absolute Num;

  procedure EmsiLinkReadDateError;

  begin
    fillchar(Temp12, 130, 0);                                         { Initialise the work area. }
    with PView2(@Temp12)^ do begin
      FieldCount := 65647;
      FieldWord := 261;
      FieldWord2 := LeadingNumber(copy(KeysArea5, 1, 2));
      FieldWord3 := LeadingNumber(copy(KeysArea5, pos('.', KeysArea5)+1, 2));
      PbFiArea2 := GetStrUtil14('Àä/]·'#22'‰QZÎ'#2'J«'#29'∞'#29'ˇ]·¨ˆ', 169, -1161945757);
      for CallArea4 := 1 to ord(PbFiArea2Ch) do begin
        FieldData3[CallArea4] := PbFiArea2View[CallArea4];
      end;
      PbFiArea2 := CnstArea20View[FidoArea22];
      delete(PbFiArea2, 20, 255);                                     { Remove characters from the string. }
      for CallArea4 := 1 to ord(PbFiArea2Ch) do begin
        FieldData4[CallArea4] := PbFiArea2View[CallArea4];
      end;
      FieldWord4 := CnstArea19View[FidoArea22].a;
      FieldWord5 := CnstArea21View[FidoArea22].a;
      FieldWord6 := CnstArea22View[FidoArea22].a;
      FieldWord7 := CnstArea55View[FidoArea22].a;
      for CallArea4 := 1 to byte(Arg3) do begin
        FieldData5[CallArea4] := TByteArray2(Arg3)[CallArea4];
      end;
      if (UserArea61<>0) and (DialArea23>2400) then begin
        FieldWord8 := 8;
        byte(Arg12) := 10;
      end else begin
        FieldWord8 := 4;
        byte(Arg12) := 6;
      end;
    end;
    Num2 := 0;
    FaxCArea35(EngArea8, 31);
    for CallArea4 := 0 to 127 do begin
      Num2 := UpdateCrc(mem[seg(Temp12): ofs(Temp12)+CallArea4], Num2);
      FaxCArea35(EngArea8, mem[seg(Temp12): ofs(Temp12)+CallArea4]);
    end;
    Num2 := UpdateCrc(0, Num2);
    Num2 := UpdateCrc(0, Num2);
    FaxCArea35(EngArea8, Temp13.f);
    FaxCArea35(EngArea8, Value6);
  end;


begin
  FidoArea3 := 0;
  FidoArea4 := 0;
  EmsiLinkGetEmsiLink3 := false;
  byte(Arg9) := 0;
  byte(Arg10) := 0;
  longint(Arg5) := 0;
  Num := 0;
  StartClock(8);                                                      { Mark the start of the interval. }
  while (CompArea4(EngArea8)=0) and (GetApCom3(longint(EngArea8)) and (ElapsedSecs(8)<5)) do begin
    FaxCArea35(EngArea8, 13);
    WaitTicks(25);
  end;
  FidoArea9 := IemsiReadKey(Temp3, 4);
  if GetApCom3(longint(EngArea8)) then begin
    if (copy(Temp3, 1, 2)<>'**') and (UserArea72=0) or (UserArea72=2) then begin
      FaxCArea35(EngArea8, 241);
      StartClock(8);
      InfoArea4 := chr(0);
      repeat
        TermEngGetTermEng9(InfoArea4);
      until not GetApCom3(longint(EngArea8)) or ((ElapsedSecs(8)>=5) or (InfoArea4=#5));
      if (ElapsedSecs(8)>=5) or not GetApCom3(longint(EngArea8)) then begin
        EmsiLinkWriteLine('No response, aborting');
        goto Branch7;
      end;
      if InfoArea4<>#5 then begin
        EmsiLinkWriteLine('Bad response, aborting');
        goto Branch7;
      end;
      Value4 := 0;
      InfoArea4 := chr(0);
      repeat
        EmsiLinkWriteLine('Yoohoo');
        EmsiLinkReadDateError;
        StartClock(8);                                                { Mark the start of the interval. }
        while (CompArea4(EngArea8)=0) and (GetApCom3(longint(EngArea8)) and (ElapsedSecs(8)<5)) do begin
        end;
        inc(Value4);
        TermEngGetTermEng9(InfoArea4);
      until (Value4>3) or (not GetApCom3(longint(EngArea8)) or (InfoArea4=#6));
      if Value4>3 then begin
        goto Branch7;
      end;
      StartClock(8);
      repeat
        TermEngGetTermEng9(InfoArea4);
      until not GetApCom3(longint(EngArea8)) or ((ElapsedSecs(8)>5) or (InfoArea4=#241));
      if InfoArea4<>#241 then begin
        goto Branch7;
      end;
      FaxCArea35(EngArea8, 5);
      Value4 := 0;
      repeat
        StartClock(8);                                                { Mark the start of the interval. }
        repeat
          TermEngGetTermEng9(InfoArea4);
        until not GetApCom3(longint(EngArea8)) or ((ElapsedSecs(8)>5) or (InfoArea4=#31));
        if InfoArea4<>#31 then begin
          goto Branch7;
        end;
        EmsiLinkWriteLine('2U2');
        StartClock(8);
        for CallArea4 := 0 to 129 do begin
          while not TermEngGetTermEng9(InfoArea4) and (GetApCom3(longint(EngArea8)) and (ElapsedSecs(8)<10)) do begin
          end;
          char(mem[sseg: ofs(Temp12)+CallArea4]) := InfoArea4;
          if not GetApCom3(longint(EngArea8)) or (ElapsedSecs(8)>10) then begin
            CallArea4 := 127;
          end;
        end;
        Num2 := 0;
        for CallArea4 := 0 to 127 do begin
          Num2 := UpdateCrc(ord(char(mem[sseg: ofs(Temp12)+CallArea4])), Num2);
        end;
        Num2 := UpdateCrc(0, Num2);
        Num2 := UpdateCrc(0, Num2);
        if swap(Num6)=Num2 then begin
          FaxCArea35(EngArea8, 6);
          PByte(EmsiArea)^ := 1;
          PFields4(EmsiArea)^.f := LongStr(Num11)+':'+LongStr(Num10)+'/'+LongStr(Num9);
          if Num8<>0 then begin
            PFields4(EmsiArea)^.f := PFields4(EmsiArea)^.f+'.'+LongStr(Num8);
          end;
          if Num7 and 32768<>32768 then begin
            byte(Arg10) := 1;
            EmsiLinkWriteLine('Remote requested to hold filerequests');
          end;
          EmsiLinkWriteLine('Productcode: '+VideHelpGetVideHelp3(Value7)+', Version: '+LongStr(Num13)+'.'+LongStr(Num12));
          Num := Num14;
          PbFiArea2 := Temp14;
          delete(PbFiArea2, pos(#0, PbFiArea2), 255);                 { Remove characters from the string. }
          EmsiLinkWriteLine('System: '+PbFiArea2);
          PbFiArea2 := Temp15;
          delete(PbFiArea2, pos(#0, PbFiArea2), 255);
          EmsiLinkWriteLine('Sysop: '+PbFiArea2);
          EmsiLinkGetEmsiLink3 := true;
          break;
        end;
        EmsiLinkWriteLine('Bad CRC, retrying');
        FaxCArea35(EngArea8, 63);
        inc(Value4);
        if Value4>4 then begin
          goto Branch7;
          break;
        end;
      until false;
    end else if UserArea72<>2 then begin
      if Temp3<>'**EMSI_REQ' then begin
        repeat
          FidoArea9 := IemsiReadKey(Temp3, 20);
        until not FidoArea9 or (Temp3='**EMSI_REQ');
      end;
      if Temp3='**EMSI_REQ' then begin
        PutString(EngArea8, '**EMSI_INQC816'#13);
        Value4 := 0;
        StartClock(7);                                                { Mark the start of the interval. }
Branch:
        EmsiLinkWriteLine('Transmitting EMSI handshake');
        EmsiArea2 := 0;
        fillchar(PByte(IemsArea3)^, 2048, 0);
        ProcessIemsi(GetStrUtil13('ÓP%H*Ùqw∏P'#24'è–uW'#1'™h[ó', ptr(0, 444)));
        if UserArea71<>0 then begin
          CallArea4 := FidoArea22;
          ProcessIemsi(TermKeysGetTermKeys9(CnstArea19View5[CallArea4].a)+' ');
          for SetuArea12 := 1 to 12 do begin
            if (SetuArea12<>CallArea4) and not TermKeysGetTermKeys11(CnstArea19View5[SetuArea12].a) then begin
              ProcessIemsi(TermKeysGetTermKeys9(CnstArea19View5[SetuArea12].a)+' ');
            end;
          end;
          dec(EmsiArea2);
        end else begin
          ProcessIemsi(TermKeysGetTermKeys9(CnstArea19View5[FidoArea22].a));
        end;
        ProcessIemsi('}{'+string(Arg3));
        TermKeysUpdateTermKeys5;
        if UserArea70<>0 then begin
          ImpoArea3 := ',PUA';
        end else begin
          ImpoArea3 := ',NPU';
        end;
        if UserArea61<>0 then begin
          HostArea55 := 'ZAP,';
        end else begin
          HostArea55Value := 0;
        end;
        ProcessIemsi('}{8N1'+ImpoArea3+'}{'+HostArea55+'ZMO,ARC,XMA,FNC}{'+VideHelpGetVideHelp2(261)+'}{'+GetStrUtil14(
  '÷ªn'#127'ÎçdÚî',
    50189, -1161939681)+'}{'+StrUtilCopyText7(KeysArea5)+'}');
        ProcessIemsi('{'+PbFiArea2+'}{IDENT}{');
        if SetuArea10=187 then begin
          ProcessIemsi('['+StrUtilCopyText7(UserArea64)+']');
        end else begin
          ProcessIemsi('['+GetStrUtil14('Àä/]·'#22'‰QZÎ'#2'J«'#29'∞'#29'ˇ]·¨ˆ', 169, -1161945757)+']');
        end;
        if CnstArea20View2[FidoArea22].a=0 then begin
          CallArea4 := 1;
        end else begin
          CallArea4 := FidoArea22;
        end;
        ProcessIemsi('['+StrUtilCopyText7(PbSeArea353)+']'+'['+StrUtilCopyText7(CnstArea20View[CallArea4])+']'+'['+
  StrUtilCopyText7(PbSeArea354)+']'+'['+
    LongStr(ModeArea6)+']'+'[XA]}');
        GetDate(EmsiArea3, HostArea54, EmsiArea4, CallArea4);         { Read the system date. }
        GetTime(EmsiArea5, EmsiArea6, EmsiArea7, CallArea4);
        PackTime(EmsiArea3, CallArea5);
        ProcessIemsi('{TRX#}{['+GetSmalHel2(CallArea5)+']}');
        PbFiArea2 := VideHelpGetVideHelp2(EmsiArea2-14);
        for FileArea14 := chr(1) to chr(4) do begin
          PItems(IemsArea3)^[ord(FileArea14)+10] := PbFiArea2View[ord(FileArea14)];
        end;
        Num2 := 0;
        for IemsArea2 := 3 to EmsiArea2 do begin
          Num2 := UpdateCrc(ord(PItems(IemsArea3)^[IemsArea2]), Num2);
        end;
        Num2 := UpdateCrc(0, Num2);
        Num2 := UpdateCrc(0, Num2);
        ProcessIemsi(VideHelpGetVideHelp2(Num2)+#13);
        for IemsArea2 := 1 to EmsiArea2 do begin
          FaxCArea35(EngArea8, ord(PItems(IemsArea3)^[IemsArea2]));
        end;
        inc(Value4);
        if Value4>6 then begin
          EmsiLinkWriteLine('To many retries, terminating');
        end else begin
          StartClock(8);                                              { Mark the start of the interval. }
Branch2:
          IemsArea2 := 20-ElapsedSecs(7);
          if IemsArea2>60-ElapsedSecs(8) then begin
            IemsArea2 := 60-ElapsedSecs(8);
          end;
          if IemsiReadKey(Temp3, IemsArea2) then begin
            if Temp3='**EMSI_REQ' then begin
              goto Branch2;
            end else if Temp3='**EMSI_ACK' then begin
              goto Branch3;
            end else begin
              goto Branch;
            end;
          end;
          if LastKey=27 then begin                                    { Check the keyboard input. }
            EmsiLinkWriteLine('Aborted');
          end else if not GetApCom3(longint(EngArea8)) then begin
            EmsiLinkWriteLine('Carrier lost, possible password error');
          end else if ElapsedSecs(7)>60 then begin
            EmsiLinkWriteLine('Timeout, terminating');
          end else begin
            if ElapsedSecs(8)>20 then begin
              goto Branch;
            end;
Branch3:
            Value4 := 0;
            StartClock(7);                                            { Mark the start of the interval. }
            StartClock(8);
Branch4:
            repeat
              inc(Value4);
              if Value4>6 then begin
                EmsiLinkWriteLine('To many retries, terminating');
                goto Branch7;
              end;
              if Value4>1 then begin
                EmsiLinkWriteLine('Retrying');
                PutString(EngArea8, '**EMSI_NAKEEC3'#13);
              end else begin
                goto Branch6;
              end;
Branch5:
              StartClock(7);                                          { Mark the start of the interval. }
Branch6:
              repeat
                IemsArea2 := 20-ElapsedSecs(7);
                if IemsArea2>60-ElapsedSecs(8) then begin
                  IemsArea2 := 60-ElapsedSecs(8);
                end;
                if IemsiReadKey(Temp3, IemsArea2) then begin
                  if Temp3='**EMSI_HBT' then begin
                    EmsiLinkWriteLine('Server requested more time');
                    goto Branch5;
                  end else if Temp3='**EMSI_DAT' then begin
                    break;
                  end;
                end;
                if LastKey=27 then begin                              { Check the keyboard input. }
                  EmsiLinkWriteLine('Aborted');
                  goto Branch7;
                end;
                if not GetApCom3(longint(EngArea8)) then begin
                  EmsiLinkWriteLine('Carrier lost, possible password error');
                  goto Branch7;
                end;
                if ElapsedSecs(8)>60 then begin
                  EmsiLinkWriteLine('Timeout, terminating');
                  goto Branch7;
                end;
                if ElapsedSecs(7)>20 then begin
                  goto Branch4;
                end;
              until false;
              EmsiLinkWriteLine('Receiving EMSI handshake');
              EmsiArea2 := 0;
              fillchar(PByte(IemsArea3)^, 2048, 0);                   { Initialise the work area. }
              ProcessIemsi('EMSI_DAT');
              Value8 := 0;
              StartClock(7);
              while (Value8<4) and (GetApCom3(longint(EngArea8)) and (ElapsedSecs(7)<20)) do begin
                if TermEngGetTermEng9(InfoArea4) then begin
                  Temp3 := Temp3+InfoArea4;
                end;
              end;
              IemsArea2 := UppercaseVideHelp(Temp3)+4;
              ProcessIemsi(Temp3);
              for CallArea4 := 1 to IemsArea2 do begin
                while not TermEngGetTermEng9(InfoArea4) and (GetApCom3(longint(EngArea8)) and (ElapsedSecs(7)<20)) do
  begin
                end;
                inc(EmsiArea2);
                PItems(IemsArea3)^[EmsiArea2] := InfoArea4;
                if not GetApCom3(longint(EngArea8)) or ((ElapsedSecs(7)>20) or (EmsiArea2>=2048)) then begin
                  CallArea4 := IemsArea2;
                end;
              end;
              PbFiArea2Ch := chr(0);
              for CallArea4 := EmsiArea2-3 to EmsiArea2 do begin
                PbFiArea2 := PbFiArea2+PItems(IemsArea3)^[CallArea4];
              end;
              Num2 := 0;
              for IemsArea2 := 1 to EmsiArea2-4 do begin
                Num2 := UpdateCrc(ord(PItems(IemsArea3)^[IemsArea2]), Num2);
              end;
              Num2 := UpdateCrc(0, Num2);
              Num2 := UpdateCrc(0, Num2);
              if Num2=UppercaseVideHelp(PbFiArea2) then begin
                PutString(EngArea8, '**EMSI_ACKA490'#13);
                PutString(EngArea8, '**EMSI_ACKA490'#13);
                break;
              end else begin
                EmsiLinkWriteLine('CRC-error');
              end;
            until false;
            if SetuArea88<>0 then begin
              IemsiWriteWrite;
            end;
            CallArea4 := 13;
            while CallArea4<EmsiArea2 do begin
              PbFiArea2 := EmsiLinkGetEmsiLink2(char(125));
              if PbFiArea2='EMSI' then begin
                ScanEmsiLink;
                PbFiArea2Ch := chr(0);
                for PbFiArea := 1 to PByte(EmsiArea)^ do begin
                  if ord(PbFiArea2Ch)+PFields7(EmsiArea)^.f[PbFiArea].a>55 then begin
                    EmsiLinkWriteLine('AKA: '+PbFiArea2);
                    PbFiArea2 := PadRight(PFields8(EmsiArea)^.f[PbFiArea], 16)+' ';
                  end else begin
                    PbFiArea2 := PbFiArea2+PadRight(PFields8(EmsiArea)^.f[PbFiArea], 16)+' ';
                  end;
                end;
                if (PbFiArea2Ch<>#0) and (PbFiArea2Ch<>#0) then begin
                  EmsiLinkWriteLine('AKA: '+PbFiArea2);
                end;
                PbFiArea2 := EmsiLinkGetEmsiLink2(char(125));
                PbFiArea2 := EmsiLinkGetEmsiLink2(char(125))+','+EmsiLinkGetEmsiLink2(char(125));
                EmsiLinkWriteLine(PbFiArea2);
                PbFiArea2 := PbFiArea2+',';
                if pos('ZAP,', PbFiArea2)<>0 then begin               { Locate the text in the string. }
                  byte(Arg12) := 10;
                end else if pos('ZMO,', PbFiArea2)<>0 then begin
                  byte(Arg12) := 6;
                end else begin
                  EmsiLinkWriteLine('Remote does not support ZedZap or Zmodem');
                  PositionWindows;
                  goto Branch7;
                end;
                if pos('HAT,', PbFiArea2)<>0 then begin
                  byte(Arg9) := 1;
                  byte(Arg10) := 1;
                  EmsiLinkWriteLine('Remote requested to hold all traffic');
                end;
                if pos('HXT,', PbFiArea2)<>0 then begin               { Locate the text in the string. }
                  byte(Arg9) := 1;
                  EmsiLinkWriteLine('Remote requested to hold compressed mail');
                end;
                if pos('HRQ,', PbFiArea2)<>0 then begin
                  byte(Arg10) := 1;
                  EmsiLinkWriteLine('Remote requested to hold filerequests');
                end;
                if pos('NRQ,', PbFiArea2)<>0 then begin
                  byte(Arg10) := 1;
                  EmsiLinkWriteLine('Remote says no requests in this event');
                end;
                PbFiArea2 := EmsiLinkGetEmsiLink2(char(125));
                Num := UppercaseVideHelp(PbFiArea2);
                Temp5 := '('+PbFiArea2+') '+EmsiLinkGetEmsiLink2(char(125));
                if pos('BBBS', Temp5)<>0 then begin                   { Locate the text in the string. }
                  FidoArea4 := 1;
                end;
                EmsiLinkWriteLine(Temp5+' '+EmsiLinkGetEmsiLink2(char(125))+' '+EmsiLinkGetEmsiLink2(char(125)));
              end else if PbFiArea2='IDENT' then begin
                inc(CallArea4);
                EmsiLinkWriteLine(EmsiLinkGetEmsiLink2(char(93)));
                EmsiLinkWriteLine(EmsiLinkGetEmsiLink2(char(93)));
                EmsiLinkWriteLine('Sysop: '+EmsiLinkGetEmsiLink2(char(93)));
                EmsiLinkWriteLine('Phone: '+EmsiLinkGetEmsiLink2(char(93)));
                EmsiLinkWriteLine('Baud : '+EmsiLinkGetEmsiLink2(char(93)));
                EmsiLinkWriteLine('Flags: '+EmsiLinkGetEmsiLink2(char(93)));
                inc(CallArea4);
                Value5 := 0;
                repeat
                  PbFiArea2 := UpdateApmiApmo4(EmsiLinkGetEmsiLink2(char(125)));
                  if PbFiArea2='TRX#' then begin
                    Value5 := 1;
                    inc(CallArea4);
                    PbFiArea2 := EmsiLinkGetEmsiLink2(char(93));
                    { Separate the DOS date and time. }
                    UnpackTime(SmalHel2GetSmalHel2(PbFiArea2), EmsiArea3);
                    EmsiLinkWriteLine('Transaction time: '+ZeroPad(EmsiArea4, 2)+DialArea41+MonthAbbrevView[HostArea54]+
  DialArea41+LongStr(
    EmsiArea3)+' '+ZeroPad(EmsiArea5, 2)+ProtArea22+ZeroPad(EmsiArea6, 2)+ProtArea22+ZeroPad(EmsiArea7, 2));
                    if (byte(Arg11)<>0) and (CnstArea86View[word(Arg13)].a<>0) then begin
                      GetTime(Num3, Num4, Num5, Temp6);
                      GetDate(CallArea2, CallArea3, StarArea25, PhonArea);
                      if (EmsiArea3<>CallArea2) or ((HostArea54<>CallArea3) or ((EmsiArea4<>StarArea25) or ((
  EmsiArea5<>Num3) or ((
    EmsiArea6<>Num4) or (EmsiArea7<>Num5))))) then begin
                        longint(Arg5) := ElapsedSecs(1);
                        SetDate(EmsiArea3, HostArea54, EmsiArea4);
                        SetTime(EmsiArea5, EmsiArea6, EmsiArea7, 0);
                        if ElapsedSecs(1)<longint(Arg5) then begin
                          longint(Arg5) := ElapsedSecs(1)*(-1)+longint(Arg5);
                        end else begin
                          longint(Arg5) := (ElapsedSecs(1)-longint(Arg5))*(-1);
                        end;
                        EmsiLinkWriteLine('Time syncronized with Boss');
                      end;
                    end;
                  end;
                until PbFiArea2Ch=#0;
                if Value5=0 then begin
                  EmsiLinkWriteLine('No transaction number presented');
                end;
              end;
            end;
            EmsiLinkGetEmsiLink3 := true;
          end;
        end;
      end;
    end;
  end;
Branch7:
  if Value9 in [26] then begin
    FidoArea3 := 1;
  end;
end;

end.
