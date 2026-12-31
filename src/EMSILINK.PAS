{ EMSI mailer handshake. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit EmsiLink;
interface
uses Imports;
function EmsiLinkSetReset(Arg3: TStr24; Arg4: TStr24): boolean;
procedure EmsiLinkWriteLine(Arg4: string);
function EmsiLinkGetEmsiLink2(Arg4: char): string;
procedure ScanEmsiLink;
function EmsiLinkGetEmsiLink3(var Arg9; var Arg10; var Arg11; var Arg12; var Arg13; var Arg6; Arg3: byte; var Arg4):
  boolean;
function ClearError(var Arg8; var Arg7; var Arg3; var Arg4): boolean;
implementation

{ Associate a path with PbFiArea18. }
function EmsiLinkSetReset(Arg3: TStr24; Arg4: TStr24): boolean;
var
  Temp: TByteArray8;  { argument to ClearTermKeys }
  Temp2: TByteArray1;  { temp2 }
  Temp3: TStr80;  { argument to readln }
  Value: byte absolute Temp3;
  Temp4: TFields absolute Temp3;
  Temp5: TByteArray8 absolute Temp;

begin
  EmsiLinkSetReset := true;
  ClearTermKeys(Arg3, Temp);
  assign(PbFiArea18, HostArea29+HostArea52);                          { Associate the file with its DOS name. }
  settextbuf(PbFiArea18, FidoArea43, 4096);
  reset(PbFiArea18);
  if ioresult=0 then begin
    {$I+}while not eof(PbFiArea18) do begin{$I-}
      {$I+}readln(PbFiArea18, Temp3); {$I-}
      if (Value<>0) and not (Temp4.f in [37, 59]) and TermKeysGetTermKeys12(WordAt(Temp3, 1), Temp5) then begin
        if UpdateApmiApmo4(WordAt(Temp3, 2))<>UpdateApmiApmo4(Arg4) then begin
          EmsiLinkSetReset := false;
        end;
        break;
      end;
    end;
    close(PbFiArea18);                                                { Release the file handle. }
    NodeArea8 := ioresult;
  end;
end;


{ Update UserArea76, Arg4, FidoArea14 and call RunTermEng3. }
procedure EmsiLinkWriteLine(Arg4: string);
var
  Value2: byte;
  ArgView: byte absolute Arg4;

begin
  if ArgView<>0 then begin
    UserArea76 := UserArea28;
    Arg4 := ReplaceChars(Arg4, [95], 32);
    RunTermEng3(Arg4);
    Value2 := FidoArea14;
    FidoArea14 := 1;
    {$I+}writeln(StdOutput, #13+StrUtilGetStrUtil50(MenuFmtGetMenuFmt6+' '+MenuFmtReadTime3+' '+TrimRight(Arg4), 75));
  {$I-}
    FidoArea14 := Value2;
    UserArea76 := SetuArea17;
  end;
end;


{ Return GetStrUtil15(Value3). }
function EmsiLinkGetEmsiLink2(Arg4: char): string;
var
  Value3: string;
  Value4: byte absolute Value3;

begin
  Value4 := 0;
  inc(CallArea4);
  while (PItems(IemsArea3)^[CallArea4]<>Arg4) and (CallArea4<=EmsiArea) do begin
    if Value4<255 then begin
      Value3 := Value3+PItems(IemsArea3)^[CallArea4];
    end;
    inc(CallArea4);
    if (PItems(IemsArea3)^[CallArea4]=Arg4) and (PItems(IemsArea3)^[CallArea4+1]=Arg4) then begin
      if Value4<255 then begin
        Value3 := Value3+Arg4;
      end;
      inc(CallArea4, 2);
    end;
  end;
  inc(CallArea4);
  EmsiLinkGetEmsiLink2 := GetStrUtil15(Value3);
end;


{ Update FieldData2. }
procedure ScanEmsiLink;
var
  Temp6: TByteArray254;  { temp6 }
  Value5: byte;
  Value3: byte;

begin
  Value3 := 0;
  inc(CallArea4);
  while not (PItems(IemsArea3)^[CallArea4] in [#0, '}']) do begin
    with PView(FidoArea5)^ do begin
      if FieldValue<100 then begin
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


{ Update FidoArea6, FidoArea7, Temp8 and call StartClock. }
function EmsiLinkGetEmsiLink3(var Arg9; var Arg10; var Arg11; var Arg12; var Arg13; var Arg6; Arg3: byte; var Arg4):
  boolean;
label Branch, Branch2, Branch3, Branch4, Branch5, Branch6, Branch7, Branch8;
var
  Value6: byte;
  Temp7: TByteArray1;  { temp7 }
  Temp8: TStr10;  { temp8 }
  Temp9: TByteArray1;  { temp9 }
  Temp10: TStr80;  { temp10 }
  Num: word;
  Num2: word;
  Num3: word;
  Num4: word;
  Num5: word;
  Temp11: TByteArray2;  { temp11 }
  Value7: byte;
  Temp12: TByteArray1;  { temp12 }
  Num6: word;
  Temp13: TByteArray12;  { temp13 }
  Num7: word;
  Temp3: TByteArray16;  { temp3 }
  Num8: word;
  Num9: word;
  Num10: word;
  Num11: word;
  Temp14: TByteArray20;  { temp14 }
  Temp15: TByteArray60;  { temp15 }
  Num12: word;
  Num13: word;
  Num14: word;
  Temp16: TByteArray4;  { temp16 }
  Temp17: TFields absolute Num2;
  Value8: byte absolute Num2;
  Value9: byte absolute Num14;
  Temp18: TItems4 absolute Temp15;
  Temp19: TItems5 absolute Temp14;
  Value10: byte absolute Temp8;
  Value11: byte absolute Num;

  { Fill the buffer at Temp16. }
  procedure EmsiLinkReadDateError;

  begin
    fillchar(Temp16, 130, 0);                                         { Initialise the work area. }
    with PView2(@Temp16)^ do begin
      FieldCount := 65647;
      FieldWord := 261;
      FieldWord2 := LeadingNumber(copy(FidoArea15, 1, 2));
      FieldWord3 := LeadingNumber(copy(FidoArea15, pos('.', FidoArea15)+1, 2));
      PbFiArea2 := GetStrUtil14('Àä/]·'#22'‰QZÎ'#2'J«'#29'∞'#29'ˇ]·¨ˆ', 169, -1161945757);
      for CallArea4 := 1 to ord(PbFiArea2Ch) do begin
        FieldData3[CallArea4] := PbFiArea2View[CallArea4];
      end;
      PbFiArea2 := CnstArea20View[FidoArea37];
      delete(PbFiArea2, 20, 255);                                     { Remove characters from the string. }
      for CallArea4 := 1 to ord(PbFiArea2Ch) do begin
        FieldData4[CallArea4] := PbFiArea2View[CallArea4];
      end;
      FieldWord4 := CnstArea19View[FidoArea37].a;
      FieldWord5 := CnstArea21View[FidoArea37].a;
      FieldWord6 := CnstArea22View[FidoArea37].a;
      FieldWord7 := CnstArea55View[FidoArea37].a;
      for CallArea4 := 1 to byte(Arg6) do begin
        FieldData5[CallArea4] := TByteArray2(Arg6)[CallArea4];
      end;
      if (EmsiArea2<>0) and (DialArea21>2400) then begin
        FieldWord8 := 8;
        byte(Arg12) := 10;
      end else begin
        FieldWord8 := 4;
        byte(Arg12) := 6;
      end;
    end;
    Num2 := 0;
    FaxCArea30(EngArea8, 31);
    for CallArea4 := 0 to 127 do begin
      Num2 := UpdateCrc(mem[seg(Temp16): ofs(Temp16)+CallArea4], Num2);
      FaxCArea30(EngArea8, mem[seg(Temp16): ofs(Temp16)+CallArea4]);
    end;
    Num2 := UpdateCrc(0, Num2);
    Num2 := UpdateCrc(0, Num2);
    FaxCArea30(EngArea8, Temp17.f);
    FaxCArea30(EngArea8, Value8);
  end;


begin
  FidoArea6 := 0;
  FidoArea7 := 0;
  EmsiLinkGetEmsiLink3 := false;
  byte(Arg9) := 0;
  byte(Arg10) := 0;
  longint(Arg4) := 0;
  Num := 0;
  StartClock(8);                                                      { Mark the start of the interval. }
  while (CompArea5(EngArea8)=0) and (GetApCom3(longint(EngArea8)) and (ElapsedSecs(8)<5)) do begin
    FaxCArea30(EngArea8, 13);
    WaitTicks(25);
  end;
  Temp8 := '          ';
  if EmsiArea3<>1 then begin
    FidoArea18 := IemsiReadKey(Temp8, 5);
  end;
  if GetApCom3(longint(EngArea8)) then begin
    { Extract the required part of the string. }
    if (copy(Temp8, 1, 2)<>'**') and (EmsiArea3=0) or (EmsiArea3=2) then begin
      FaxCArea30(EngArea8, 241);
      StartClock(8);
      InfoArea4 := chr(0);
      repeat
        if TermEngGetTermEng9(InfoArea4) then begin
          Temp8 := copy(Temp8, 2, 9)+InfoArea4;
        end;
      until not GetApCom3(longint(EngArea8)) or ((ElapsedSecs(8)>=5) or ((InfoArea4=#5) or (EmsiArea3=0) and (Temp8=
  '**EMSI_REQ')));
      if (EmsiArea3=0) and (InfoArea4<>#5) then begin
        goto Branch;
      end;
      if (ElapsedSecs(8)>=5) or not GetApCom3(longint(EngArea8)) then begin
        EmsiLinkWriteLine('No response, aborting');
        goto Branch8;
      end;
      if InfoArea4<>#5 then begin
        EmsiLinkWriteLine('Bad response, aborting');
        goto Branch8;
      end;
      Value6 := 0;
      InfoArea4 := chr(0);
      repeat
        EmsiLinkWriteLine('Yoohoo');
        EmsiLinkReadDateError;
        StartClock(8);                                                { Mark the start of the interval. }
        while (CompArea5(EngArea8)=0) and (GetApCom3(longint(EngArea8)) and (ElapsedSecs(8)<5)) do begin
        end;
        inc(Value6);
        TermEngGetTermEng9(InfoArea4);
      until (Value6>3) or (not GetApCom3(longint(EngArea8)) or (InfoArea4=#6));
      if Value6>3 then begin
        goto Branch8;
      end;
      StartClock(8);
      repeat
        TermEngGetTermEng9(InfoArea4);
      until not GetApCom3(longint(EngArea8)) or ((ElapsedSecs(8)>5) or (InfoArea4=#241));
      if InfoArea4<>#241 then begin
        goto Branch8;
      end;
      FaxCArea30(EngArea8, 5);
      Value6 := 0;
      repeat
        StartClock(8);                                                { Mark the start of the interval. }
        repeat
          TermEngGetTermEng9(InfoArea4);
        until not GetApCom3(longint(EngArea8)) or ((ElapsedSecs(8)>5) or (InfoArea4=#31));
        if InfoArea4<>#31 then begin
          goto Branch8;
        end;
        EmsiLinkWriteLine('2U2');
        StartClock(8);
        for CallArea4 := 0 to 129 do begin
          while not TermEngGetTermEng9(InfoArea4) and (GetApCom3(longint(EngArea8)) and (ElapsedSecs(8)<10)) do begin
          end;
          char(mem[sseg: ofs(Temp16)+CallArea4]) := InfoArea4;
          if not GetApCom3(longint(EngArea8)) or (ElapsedSecs(8)>10) then begin
            CallArea4 := 127;
          end;
        end;
        Num2 := 0;
        for CallArea4 := 0 to 127 do begin
          Num2 := UpdateCrc(ord(char(mem[sseg: ofs(Temp16)+CallArea4])), Num2);
        end;
        Num2 := UpdateCrc(0, Num2);
        Num2 := UpdateCrc(0, Num2);
        if swap(Num6)=Num2 then begin
          FaxCArea30(EngArea8, 6);
          PByte(FidoArea5)^ := 1;
          PFields4(FidoArea5)^.f := LongStr(Num11)+':'+LongStr(Num10)+'/'+LongStr(Num9);
          if Num8<>0 then begin
            PFields4(FidoArea5)^.f := PFields4(FidoArea5)^.f+'.'+LongStr(Num8);
          end;
          if Num7 and 32768<>32768 then begin
            byte(Arg10) := 1;
            EmsiLinkWriteLine('Remote requested to hold filerequests');
          end;
          EmsiLinkWriteLine('Productcode: '+VideHelpGetVideHelp3(Value9)+', Version: '+LongStr(Num13)+'.'+LongStr(Num12));
          Num := Num14;
          PbFiArea2 := Temp18;
          delete(PbFiArea2, pos(#0, PbFiArea2), 255);                 { Remove characters from the string. }
          EmsiLinkWriteLine('System: '+PbFiArea2);
          PbFiArea2 := Temp19;
          delete(PbFiArea2, pos(#0, PbFiArea2), 255);
          EmsiLinkWriteLine('Sysop: '+PbFiArea2);
          EmsiLinkGetEmsiLink3 := true;
          break;
        end;
        EmsiLinkWriteLine('Bad CRC, retrying');
        FaxCArea30(EngArea8, 63);
        inc(Value6);
        if Value6>4 then begin
          goto Branch8;
          break;
        end;
      until false;
    end else if EmsiArea3<>2 then begin
Branch:
      if Temp8<>'**EMSI_REQ' then begin
        repeat
          FidoArea18 := IemsiReadKey(Temp8, 1020);
        until not FidoArea18 or (Temp8='**EMSI_REQ');
      end;
      if Temp8='**EMSI_REQ' then begin
        PutString(EngArea8, '**EMSI_INQC816'#13);
        Value6 := 0;
        StartClock(7);                                                { Mark the start of the interval. }
Branch2:
        EmsiLinkWriteLine('Transmitting EMSI handshake');
        EmsiArea := 0;
        fillchar(PByte(IemsArea3)^, 3072, 0);
        ProcessIemsi(GetStrUtil13('ÓP%H*Ùqw∏P'#24'è–uW'#1'™h[ó', ptr(0, 444)));
        if HostArea59<>0 then begin
          CallArea4 := FidoArea37;
          ProcessIemsi(TermKeysGetTermKeys9(CnstArea19View5[CallArea4].a)+' ');
          for UserArea12 := 1 to 12 do begin
            if (UserArea12<>CallArea4) and not TermKeysGetTermKeys11(CnstArea19View5[UserArea12].a) then begin
              ProcessIemsi(TermKeysGetTermKeys9(CnstArea19View5[UserArea12].a)+' ');
            end;
          end;
          dec(EmsiArea);
        end else begin
          ProcessIemsi(TermKeysGetTermKeys9(CnstArea19View5[FidoArea37].a));
        end;
        ProcessIemsi('}{'+StrUtilCopyText7(string(Arg6)));
        TermKeysUpdateTermKeys5;
        if HostArea58<>0 then begin
          ImpoArea3 := ',PUA';
        end else begin
          ImpoArea3 := ',NPU';
        end;
        if FidoArea8 then begin
          ImpoArea3 := ImpoArea3+',BBS';
        end;
        if EmsiArea2<>0 then begin
          PbSeArea417 := 'ZAP,';
        end else begin
          PbSeArea417Value := 0;
        end;
        ProcessIemsi('}{8N1'+ImpoArea3+'}{'+PbSeArea417+'ZMO,ARC,XMA,FNC}{'+VideHelpGetVideHelp2(261)+'}{'+GetStrUtil14(
  '÷ªn'#127'ÎçdÚî',
    50189, -1161939681)+'}{'+StrUtilCopyText7(FidoArea15)+'}');
        ProcessIemsi('{'+PbFiArea2+'}{IDENT}{');
        if SetuArea10=187 then begin
          ProcessIemsi('['+StrUtilCopyText7(HostArea51)+']');
        end else begin
          ProcessIemsi('['+GetStrUtil14('Àä/]·'#22'‰QZÎ'#2'J«'#29'∞'#29'ˇ]·¨ˆ', 169, -1161945757)+']');
        end;
        if CnstArea20View2[FidoArea37].a=0 then begin
          CallArea4 := 1;
        end else begin
          CallArea4 := FidoArea37;
        end;
        ProcessIemsi('['+StrUtilCopyText7(PbSeArea353)+']'+'['+StrUtilCopyText7(CnstArea20View[CallArea4])+']'+'['+
  StrUtilCopyText7(PbSeArea354)+']'+'['+
    LongStr(ModeArea6)+']'+'[XA]}');
        GetDate(EmsiArea4, EmsiArea5, EmsiArea6, CallArea4);          { Read the system date. }
        GetTime(EmsiArea7, EmsiArea8, EmsiArea9, CallArea4);
        PackTime(EmsiArea4, CallArea5);
        ProcessIemsi('{TRX#}{['+GetSmalHel2(CallArea5)+']}');
        PbFiArea2 := VideHelpGetVideHelp2(EmsiArea-14);
        for FileArea19 := chr(1) to chr(4) do begin
          PItems(IemsArea3)^[ord(FileArea19)+10] := PbFiArea2View[ord(FileArea19)];
        end;
        Num2 := 0;
        for IemsArea2 := 3 to EmsiArea do begin
          Num2 := UpdateCrc(ord(PItems(IemsArea3)^[IemsArea2]), Num2);
        end;
        Num2 := UpdateCrc(0, Num2);
        Num2 := UpdateCrc(0, Num2);
        ProcessIemsi(VideHelpGetVideHelp2(Num2)+#13);
        for IemsArea2 := 1 to EmsiArea do begin
          FaxCArea30(EngArea8, ord(PItems(IemsArea3)^[IemsArea2]));
        end;
        inc(Value6);
        if Value6>6 then begin
          EmsiLinkWriteLine('To many retries, terminating');
        end else begin
          StartClock(8);                                              { Mark the start of the interval. }
Branch3:
          IemsArea2 := 20-ElapsedSecs(7);
          if IemsArea2>60-ElapsedSecs(8) then begin
            IemsArea2 := 60-ElapsedSecs(8);
          end;
          if IemsiReadKey(Temp8, IemsArea2) then begin
            if Temp8='**EMSI_REQ' then begin
              goto Branch3;
            end else if Temp8='**EMSI_ACK' then begin
              goto Branch4;
            end else begin
              goto Branch2;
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
              goto Branch2;
            end;
Branch4:
            Value6 := 0;
            StartClock(7);                                            { Mark the start of the interval. }
            StartClock(8);
Branch5:
            repeat
              inc(Value6);
              if Value6>6 then begin
                EmsiLinkWriteLine('To many retries, terminating');
                goto Branch8;
              end;
              if Value6>1 then begin
                EmsiLinkWriteLine('Retrying');
                PutString(EngArea8, '**EMSI_NAKEEC3'#13);
              end else begin
                goto Branch7;
              end;
Branch6:
              StartClock(7);                                          { Mark the start of the interval. }
Branch7:
              repeat
                IemsArea2 := 20-ElapsedSecs(7);
                if IemsArea2>60-ElapsedSecs(8) then begin
                  IemsArea2 := 60-ElapsedSecs(8);
                end;
                if IemsiReadKey(Temp8, IemsArea2) then begin
                  if Temp8='**EMSI_HBT' then begin
                    EmsiLinkWriteLine('Server requested more time');
                    goto Branch6;
                  end else if Temp8='**EMSI_DAT' then begin
                    break;
                  end;
                end;
                if LastKey=27 then begin                              { Check the keyboard input. }
                  EmsiLinkWriteLine('Aborted');
                  goto Branch8;
                end;
                if not GetApCom3(longint(EngArea8)) then begin
                  EmsiLinkWriteLine('Carrier lost, possible password error');
                  goto Branch8;
                end;
                if ElapsedSecs(8)>60 then begin
                  EmsiLinkWriteLine('Timeout, terminating');
                  goto Branch8;
                end;
                if ElapsedSecs(7)>20 then begin
                  goto Branch5;
                end;
              until false;
              EmsiLinkWriteLine('Receiving EMSI handshake');
              EmsiArea := 0;
              fillchar(PByte(IemsArea3)^, 3072, 0);                   { Initialise the work area. }
              ProcessIemsi('EMSI_DAT');
              Value10 := 0;
              StartClock(7);
              while (Value10<4) and (GetApCom3(longint(EngArea8)) and (ElapsedSecs(7)<20)) do begin
                if TermEngGetTermEng9(InfoArea4) then begin
                  Temp8 := Temp8+InfoArea4;
                end;
              end;
              IemsArea2 := UppercaseVideHelp(Temp8)+4;
              ProcessIemsi(Temp8);
              for CallArea4 := 1 to IemsArea2 do begin
                while not TermEngGetTermEng9(InfoArea4) and (GetApCom3(longint(EngArea8)) and (ElapsedSecs(7)<20)) do
  begin
                end;
                inc(EmsiArea);
                PItems(IemsArea3)^[EmsiArea] := InfoArea4;
                if not GetApCom3(longint(EngArea8)) or ((ElapsedSecs(7)>20) or (EmsiArea>=3072)) then begin
                  CallArea4 := IemsArea2;
                end;
              end;
              PbFiArea2Ch := chr(0);
              for CallArea4 := EmsiArea-3 to EmsiArea do begin
                PbFiArea2 := PbFiArea2+PItems(IemsArea3)^[CallArea4];
              end;
              Num2 := 0;
              for IemsArea2 := 1 to EmsiArea-4 do begin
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
            if IemsArea12<>0 then begin
              IemsiWriteWrite;
            end;
            CallArea4 := 13;
            while CallArea4<EmsiArea do begin
              PbFiArea2 := EmsiLinkGetEmsiLink2(char(125));
              if PbFiArea2='EMSI' then begin
                ScanEmsiLink;
                PbFiArea2Ch := chr(0);
                for PbFiArea := 1 to PByte(FidoArea5)^ do begin
                  if ord(PbFiArea2Ch)+PFields7(FidoArea5)^.f[PbFiArea].a>55 then begin
                    EmsiLinkWriteLine('AKA: '+PbFiArea2);
                    PbFiArea2 := PadRight(PFields8(FidoArea5)^.f[PbFiArea], 16)+' ';
                  end else begin
                    PbFiArea2 := PbFiArea2+PadRight(PFields8(FidoArea5)^.f[PbFiArea], 16)+' ';
                  end;
                end;
                if (PbFiArea2Ch<>#0) and (PbFiArea2Ch<>#0) then begin
                  EmsiLinkWriteLine('AKA: '+PbFiArea2);
                end;
                PbFiArea2 := EmsiLinkGetEmsiLink2(char(125));
                if UpdateApmiApmo4(PbFiArea2)<>UpdateApmiApmo4(string(Arg6)) then begin
                  EmsiLinkWriteLine('Outgoing call, ignore password error');
                end;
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
                  goto Branch8;
                end;
                if FidoArea8 and (pos('BBS,', PbFiArea2)<>0) then begin
                  EmsiLinkWriteLine('Remote accepted BBSnext request');
                end else begin
                  FidoArea8 := false;
                end;
                if pos('HAT,', PbFiArea2)<>0 then begin               { Locate the text in the string. }
                  byte(Arg9) := 1;
                  byte(Arg10) := 1;
                  EmsiLinkWriteLine('Remote requested to hold all traffic');
                end;
                if pos('HXT,', PbFiArea2)<>0 then begin
                  byte(Arg9) := 1;
                  EmsiLinkWriteLine('Remote requested to hold compressed mail');
                end;
                if pos('HRQ,', PbFiArea2)<>0 then begin
                  byte(Arg10) := 1;
                  EmsiLinkWriteLine('Remote requested to hold filerequests');
                end;
                if pos('NRQ,', PbFiArea2)<>0 then begin               { Locate the text in the string. }
                  byte(Arg10) := 1;
                  EmsiLinkWriteLine('Remote says no requests in this event');
                end;
                PbFiArea2 := EmsiLinkGetEmsiLink2(char(125));
                Num := UppercaseVideHelp(PbFiArea2);
                Temp10 := '('+PbFiArea2+') '+EmsiLinkGetEmsiLink2(char(125));
                if pos('BBBS', Temp10)<>0 then begin
                  FidoArea7 := 1;
                end;
                EmsiLinkWriteLine(Temp10+' '+EmsiLinkGetEmsiLink2(char(125))+' '+EmsiLinkGetEmsiLink2(char(125)));
              end else if PbFiArea2='IDENT' then begin
                inc(CallArea4);
                EmsiLinkWriteLine(EmsiLinkGetEmsiLink2(char(93)));
                EmsiLinkWriteLine(EmsiLinkGetEmsiLink2(char(93)));
                EmsiLinkWriteLine('Sysop: '+EmsiLinkGetEmsiLink2(char(93)));
                EmsiLinkWriteLine('Phone: '+EmsiLinkGetEmsiLink2(char(93)));
                EmsiLinkWriteLine('Baud : '+EmsiLinkGetEmsiLink2(char(93)));
                EmsiLinkWriteLine('Flags: '+EmsiLinkGetEmsiLink2(char(93)));
                inc(CallArea4);
                Value7 := 0;
                repeat
                  PbFiArea2 := UpdateApmiApmo4(EmsiLinkGetEmsiLink2(char(125)));
                  if PbFiArea2='TRX#' then begin
                    Value7 := 1;
                    inc(CallArea4);
                    PbFiArea2 := EmsiLinkGetEmsiLink2(char(93));
                    { Separate the DOS date and time. }
                    UnpackTime(SmalHel2GetSmalHel2(PbFiArea2), EmsiArea4);
                    EmsiLinkWriteLine('Transaction time: '+ZeroPad(EmsiArea6, 2)+DialArea38+MonthAbbrevView[EmsiArea5]+
  DialArea38+LongStr(
    EmsiArea4)+' '+ZeroPad(EmsiArea7, 2)+ProtArea20+ZeroPad(EmsiArea8, 2)+ProtArea20+ZeroPad(EmsiArea9, 2));
                    if (byte(Arg11)<>0) and (CnstArea86View[word(Arg13)].a<>0) then begin
                      GetTime(Num3, Num4, Num5, Temp11);
                      GetDate(CallArea2, CallArea3, PhonArea, PhonArea2);
                      if (EmsiArea4<>CallArea2) or ((EmsiArea5<>CallArea3) or ((EmsiArea6<>PhonArea) or ((
  EmsiArea7<>Num3) or ((
    EmsiArea8<>Num4) or (EmsiArea9<>Num5))))) then begin
                        longint(Arg4) := ElapsedSecs(1);
                        SetDate(EmsiArea4, EmsiArea5, EmsiArea6);
                        SetTime(EmsiArea7, EmsiArea8, EmsiArea9, 0);
                        if ElapsedSecs(1)<longint(Arg4) then begin
                          longint(Arg4) := ElapsedSecs(1)*(-1)+longint(Arg4);
                        end else begin
                          longint(Arg4) := (ElapsedSecs(1)-longint(Arg4))*(-1);
                        end;
                        EmsiLinkWriteLine('Time syncronized with Boss');
                      end;
                    end;
                  end;
                until PbFiArea2Ch=#0;
                if Value7=0 then begin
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
Branch8:
  if Value11 in [26] then begin
    FidoArea6 := 1;
  end;
end;


{ Update FidoArea6, FidoArea7, IemsArea2 and call StartClock. }
function ClearError(var Arg8; var Arg7; var Arg3; var Arg4): boolean;
label Branch9, Branch10, Branch11, Branch12, Branch13, Branch14, Branch15;
var
  Value6: byte;
  Temp7: TByteArray1;  { temp7 }
  Temp8: TStr10;  { temp8 }
  Num15: word;
  Temp20: TByteArray8;  { temp20 }
  Value12: byte;
  Temp21: TByteArray1;  { temp21 }
  Num16: word;
  Temp22: TByteArray1;  { temp22 }
  Temp12: TStr80;  { argument to pos }
  Flag: boolean;  { EmsiLinkSetReset result }
  Value13: byte absolute Temp8;
  Value14: byte absolute Num16;

begin
  FidoArea6 := 0;
  FidoArea7 := 0;
  Flag := false;
  ClearError := false;
  byte(Arg7) := 0;
  byte(Arg3) := 0;
  byte(Arg4) := 0;
  Num16 := 0;
  Value6 := 0;
  StartClock(7);                                                      { Mark the start of the interval. }
  StartClock(8);
Branch9:
  repeat
    PutString(EngArea8, '**EMSI_REQA77E'#13);
    inc(Value6);
    if Value6>6 then begin
      EmsiLinkWriteLine('To many retries, terminating');
      goto Branch15;
    end;
    if Value6>1 then begin
      EmsiLinkWriteLine('EMSI request');
      PutString(EngArea8, '**EMSI_NAKEEC3'#13);
    end else begin
      goto Branch11;
    end;
Branch10:
    StartClock(7);                                                    { Mark the start of the interval. }
Branch11:
    repeat
      IemsArea2 := 20-ElapsedSecs(7);
      if IemsArea2>60-ElapsedSecs(8) then begin
        IemsArea2 := 60-ElapsedSecs(8);
      end;
      if IemsiReadKey(Temp8, IemsArea2) then begin
        if Temp8='**EMSI_HBT' then begin
          EmsiLinkWriteLine('Server requested more time');
          goto Branch10;
        end else if Temp8='**EMSI_DAT' then begin
          break;
        end;
      end;
      if LastKey=27 then begin                                        { Check the keyboard input. }
        EmsiLinkWriteLine('Aborted');
        goto Branch15;
      end;
      if not GetApCom3(longint(EngArea8)) then begin
        EmsiLinkWriteLine('Carrier lost, possible password error');
        goto Branch15;
      end;
      if ElapsedSecs(8)>60 then begin
        EmsiLinkWriteLine('Timeout, terminating');
        goto Branch15;
      end;
      if ElapsedSecs(7)>20 then begin
        goto Branch9;
      end;
    until false;
    EmsiLinkWriteLine('Receiving EMSI handshake');
    EmsiArea := 0;
    fillchar(PByte(IemsArea3)^, 3072, 0);                             { Initialise the work area. }
    ProcessIemsi('EMSI_DAT');
    Value13 := 0;
    StartClock(7);
    while (Value13<4) and (GetApCom3(longint(EngArea8)) and (ElapsedSecs(7)<20)) do begin
      if TermEngGetTermEng9(InfoArea4) then begin
        Temp8 := Temp8+InfoArea4;
      end;
    end;
    IemsArea2 := UppercaseVideHelp(Temp8)+4;
    ProcessIemsi(Temp8);
    for CallArea4 := 1 to IemsArea2 do begin
      while not TermEngGetTermEng9(InfoArea4) and (GetApCom3(longint(EngArea8)) and (ElapsedSecs(7)<20)) do begin
      end;
      inc(EmsiArea);
      PItems(IemsArea3)^[EmsiArea] := InfoArea4;
      if not GetApCom3(longint(EngArea8)) or ((ElapsedSecs(7)>20) or (EmsiArea>=3072)) then begin
        CallArea4 := IemsArea2;
      end;
    end;
    PbFiArea2Ch := chr(0);
    for CallArea4 := EmsiArea-3 to EmsiArea do begin
      PbFiArea2 := PbFiArea2+PItems(IemsArea3)^[CallArea4];
    end;
    Num15 := 0;
    for IemsArea2 := 1 to EmsiArea-4 do begin
      Num15 := UpdateCrc(ord(PItems(IemsArea3)^[IemsArea2]), Num15);
    end;
    Num15 := UpdateCrc(0, Num15);
    Num15 := UpdateCrc(0, Num15);
    if Num15=UppercaseVideHelp(PbFiArea2) then begin
      PutString(EngArea8, '**EMSI_ACKA490'#13);
      PutString(EngArea8, '**EMSI_ACKA490'#13);
      break;
    end else begin
      EmsiLinkWriteLine('CRC-error');
    end;
  until false;
  if IemsArea12<>0 then begin
    IemsiWriteWrite;
  end;
  CallArea4 := 13;
  while CallArea4<EmsiArea do begin
    PbFiArea2 := EmsiLinkGetEmsiLink2(char(125));
    if PbFiArea2='EMSI' then begin
      ScanEmsiLink;
      PbFiArea2Ch := chr(0);
      for PbFiArea := 1 to PByte(FidoArea5)^ do begin
        if ord(PbFiArea2Ch)+PFields7(FidoArea5)^.f[PbFiArea].a>55 then begin
          EmsiLinkWriteLine('AKA: '+PbFiArea2);
          PbFiArea2 := PadRight(PFields8(FidoArea5)^.f[PbFiArea], 16)+' ';
        end else begin
          PbFiArea2 := PbFiArea2+PadRight(PFields8(FidoArea5)^.f[PbFiArea], 16)+' ';
        end;
      end;
      if (PbFiArea2Ch<>#0) and (PbFiArea2Ch<>#0) then begin
        EmsiLinkWriteLine('AKA: '+PbFiArea2);
      end;
      TStr24(Arg4) := EmsiLinkGetEmsiLink2(char(125));
      if PByte(FidoArea5)^>0 then begin
        Flag := EmsiLinkSetReset(PFields4(FidoArea5)^.f, TStr24(Arg4));
        if Flag and (byte(Arg4)<>0) then begin
          EmsiLinkWriteLine('Password protected session ('+TermKeysGetTermKeys28(TStr24(Arg4))+')');
          FidoArea4 := 0;
        end;
      end;
      PbFiArea2 := EmsiLinkGetEmsiLink2(char(125))+','+EmsiLinkGetEmsiLink2(char(125));
      EmsiLinkWriteLine(PbFiArea2);
      PbFiArea2 := PbFiArea2+',';
      if pos('ZAP,', PbFiArea2)<>0 then begin                         { Locate the text in the string. }
        byte(Arg8) := 10;
      end else if pos('ZMO,', PbFiArea2)<>0 then begin
        byte(Arg8) := 6;
      end else begin
        EmsiLinkWriteLine('Remote does not support ZedZap or Zmodem');
        PositionWindows;
        goto Branch15;
      end;
      if pos('BBS,', PbFiArea2)<>0 then begin
        FidoArea8 := true;
        EmsiLinkWriteLine('We accepted BBSnext request');
      end;
      if pos('HAT,', PbFiArea2)<>0 then begin                         { Locate the text in the string. }
        byte(Arg7) := 1;
        byte(Arg3) := 1;
        EmsiLinkWriteLine('Remote requested to hold all traffic');
      end;
      if pos('HXT,', PbFiArea2)<>0 then begin
        byte(Arg7) := 1;
        EmsiLinkWriteLine('Remote requested to hold compressed mail');
      end;
      if pos('HRQ,', PbFiArea2)<>0 then begin
        byte(Arg3) := 1;
        EmsiLinkWriteLine('Remote requested to hold filerequests');
      end;
      if pos('NRQ,', PbFiArea2)<>0 then begin                         { Locate the text in the string. }
        byte(Arg3) := 1;
        EmsiLinkWriteLine('Remote says no requests in this event');
      end;
      PbFiArea2 := EmsiLinkGetEmsiLink2(char(125));
      Num16 := UppercaseVideHelp(PbFiArea2);
      Temp12 := '('+PbFiArea2+') '+EmsiLinkGetEmsiLink2(char(125));
      if pos('BBBS', Temp12)<>0 then begin
        FidoArea7 := 1;
      end;
      EmsiLinkWriteLine(Temp12+' '+EmsiLinkGetEmsiLink2(char(125))+' '+EmsiLinkGetEmsiLink2(char(125)));
    end else if PbFiArea2='IDENT' then begin
      inc(CallArea4);
      EmsiLinkWriteLine(EmsiLinkGetEmsiLink2(char(93)));
      EmsiLinkWriteLine(EmsiLinkGetEmsiLink2(char(93)));
      EmsiLinkWriteLine('Sysop: '+EmsiLinkGetEmsiLink2(char(93)));
      EmsiLinkWriteLine('Phone: '+EmsiLinkGetEmsiLink2(char(93)));
      EmsiLinkWriteLine('Baud : '+EmsiLinkGetEmsiLink2(char(93)));
      EmsiLinkWriteLine('Flags: '+EmsiLinkGetEmsiLink2(char(93)));
      inc(CallArea4);
      Value12 := 0;
      repeat
        PbFiArea2 := UpdateApmiApmo4(EmsiLinkGetEmsiLink2(char(125)));
        if PbFiArea2='TRX#' then begin
          Value12 := 1;
          inc(CallArea4);
          PbFiArea2 := EmsiLinkGetEmsiLink2(char(93));
          UnpackTime(SmalHel2GetSmalHel2(PbFiArea2), EmsiArea4);      { Separate the DOS date and time. }
          EmsiLinkWriteLine('Transaction time: '+ZeroPad(EmsiArea6, 2)+DialArea38+MonthAbbrevView[EmsiArea5]+DialArea38+
  LongStr(EmsiArea4)+' '+
    ZeroPad(EmsiArea7, 2)+ProtArea20+ZeroPad(EmsiArea8, 2)+ProtArea20+ZeroPad(EmsiArea9, 2));
        end;
      until PbFiArea2Ch=#0;
      if Value12=0 then begin
        EmsiLinkWriteLine('No transaction number presented');
      end;
    end;
  end;
  Value6 := 0;
  StartClock(7);                                                      { Mark the start of the interval. }
Branch12:
  EmsiLinkWriteLine('Transmitting EMSI handshake');
  EmsiArea := 0;
  fillchar(PByte(IemsArea3)^, 3072, 0);
  ProcessIemsi(GetStrUtil13('ÓP%H*Ùqw∏P'#24'è–uW'#1'™h[ó', ptr(0, 444)));
  if HostArea59<>0 then begin
    CallArea4 := FidoArea37;
    ProcessIemsi(TermKeysGetTermKeys9(CnstArea19View5[CallArea4].a)+' ');
    for UserArea12 := 1 to 12 do begin
      if (UserArea12<>CallArea4) and not TermKeysGetTermKeys11(CnstArea19View5[UserArea12].a) then begin
        ProcessIemsi(TermKeysGetTermKeys9(CnstArea19View5[UserArea12].a)+' ');
      end;
    end;
    dec(EmsiArea);
  end else begin
    ProcessIemsi(TermKeysGetTermKeys9(CnstArea19View5[FidoArea37].a));
  end;
  ProcessIemsi('}{');
  if Flag then begin
    ProcessIemsi(StrUtilCopyText7(TStr24(Arg4)));
  end;
  TermKeysUpdateTermKeys5;
  if HostArea58<>0 then begin
    ImpoArea3 := ',PUA';
  end else begin
    ImpoArea3 := ',NPU';
  end;
  if FidoArea8 then begin
    ImpoArea3 := ImpoArea3+',BBS';
  end;
  if EmsiArea2<>0 then begin
    PbSeArea417 := 'ZAP,';
  end else begin
    PbSeArea417Value := 0;
  end;
  ProcessIemsi('}{8N1'+ImpoArea3+'}{'+PbSeArea417+'ZMO,ARC,XMA,FNC}{'+VideHelpGetVideHelp2(261)+'}{'+GetStrUtil14(
  '÷ªn'#127'ÎçdÚî', 50189,
    -1161939681)+'}{'+StrUtilCopyText7(FidoArea15)+'}');
  ProcessIemsi('{'+PbFiArea2+'}{IDENT}{');
  if Flag then begin
    if SetuArea10=187 then begin
      ProcessIemsi('['+StrUtilCopyText7(HostArea51)+']');
    end else begin
      ProcessIemsi('['+GetStrUtil14('Àä/]·'#22'‰QZÎ'#2'J«'#29'∞'#29'ˇ]·¨ˆ', 169, -1161945757)+']');
    end;
  end else begin
    ProcessIemsi('[*PASSWORD-ERROR*]');
  end;
  if CnstArea20View2[FidoArea37].a=0 then begin
    CallArea4 := 1;
  end else begin
    CallArea4 := FidoArea37;
  end;
  ProcessIemsi('['+StrUtilCopyText7(PbSeArea353)+']'+'['+StrUtilCopyText7(CnstArea20View[CallArea4])+']'+'['+
  StrUtilCopyText7(PbSeArea354)+']'+'['+
    LongStr(ModeArea6)+']'+'[XA]}');
  GetDate(EmsiArea4, EmsiArea5, EmsiArea6, CallArea4);                { Read the system date. }
  GetTime(EmsiArea7, EmsiArea8, EmsiArea9, CallArea4);
  PackTime(EmsiArea4, CallArea5);
  ProcessIemsi('{TRX#}{['+GetSmalHel2(CallArea5)+']}');
  PbFiArea2 := VideHelpGetVideHelp2(EmsiArea-14);
  for FileArea19 := chr(1) to chr(4) do begin
    PItems(IemsArea3)^[ord(FileArea19)+10] := PbFiArea2View[ord(FileArea19)];
  end;
  Num15 := 0;
  for IemsArea2 := 3 to EmsiArea do begin
    Num15 := UpdateCrc(ord(PItems(IemsArea3)^[IemsArea2]), Num15);
  end;
  Num15 := UpdateCrc(0, Num15);
  Num15 := UpdateCrc(0, Num15);
  ProcessIemsi(VideHelpGetVideHelp2(Num15)+#13);
  for IemsArea2 := 1 to EmsiArea do begin
    FaxCArea30(EngArea8, ord(PItems(IemsArea3)^[IemsArea2]));
  end;
  inc(Value6);
  if Value6>6 then begin
    EmsiLinkWriteLine('To many retries, terminating');
  end else begin
    StartClock(8);                                                    { Mark the start of the interval. }
Branch13:
    IemsArea2 := 20-ElapsedSecs(7);
    if IemsArea2>60-ElapsedSecs(8) then begin
      IemsArea2 := 60-ElapsedSecs(8);
    end;
    if IemsiReadKey(Temp8, IemsArea2) then begin
      if Temp8='**EMSI_REQ' then begin
        goto Branch13;
      end else if Temp8='**EMSI_ACK' then begin
        goto Branch14;
      end else begin
        goto Branch12;
      end;
    end;
    if LastKey=27 then begin                                          { Check the keyboard input. }
      EmsiLinkWriteLine('Aborted');
    end else if not GetApCom3(longint(EngArea8)) then begin
      EmsiLinkWriteLine('Carrier lost');
    end else if ElapsedSecs(7)>60 then begin
      EmsiLinkWriteLine('Timeout, terminating');
    end else begin
      if ElapsedSecs(8)>20 then begin
        goto Branch12;
      end;
Branch14:
      if not Flag and GetApCom3(longint(EngArea8)) then begin
        EmsiLinkWriteLine('Password error detected, aborting');
        ClearError := false;
      end else begin
        ClearError := true;
      end;
    end;
  end;
Branch15:
  if Value14 in [26] then begin
    FidoArea6 := 1;
  end;
end;

end.
