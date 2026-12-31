{ EMSI mailer handshake. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit EmsiLink;
interface
uses TTypes;
procedure EmsiLinkWriteLine(Arg: string);
function EmsiLinkGet(var Arg; var Arg2; var Arg3; var Arg4; var Arg5; var Arg6; Arg7: byte; var Arg8): byte;
function GetEmsiLink(Arg: byte): string;
procedure ScanEmsiLink;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermUtil, Iemsi, FileTime, TermEng, ApCom, Windows, MenuFmt, StrUtil, HexTools,
  ApMisc;
type
  TBlock1=record case byte of 0: (p: array[0..0] of byte; v: TStr25) end; PField=^TBlock1;
  TFields=record case byte of 0: (Val: byte); 1: (Buf194: array[0..0] of byte; Buf195: array[1..2] of record v: byte;
 f: array[1..25] of byte end); 2: (Buf196: array[0..0] of byte; Buf197: array[1..2] of TStr25) end;
  PFields=^TFields;
  TFields2=record case byte of 0: (Total8: longint); 1: (Buf194: array[0..3] of byte; Num6: word); 2: (Buf196:
  array[0..5] of
byte; Num7: word); 3: (Buf198: array[0..7] of byte; Num8: word); 4: (Buf199: array[0..8] of byte; Buf200: array[0..1] of
byte); 5: (Buf201: array[0..68] of byte; Buf202: array[0..1] of byte); 6: (Buf203: array[0..89] of byte; Num9: word); 7: (
  Buf204: array[0..91] of byte; Num10: word); 8: (Buf205: array[0..93] of byte; Num11: word); 9: (Buf206: array[0..95] of
  byte;
Num12: word); 10: (Buf207: array[0..96] of byte; Buf208: array[0..1] of byte); 11: (Buf209: array[0..113] of byte;
Num13: word) end; PFields2=^TFields2;
var
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  MonthAbbrevBuffer: array[0..1] of TStr3 absolute MonthAbbrev;
  EmsiTotalPtr: pointer absolute EmsiTotal;
  IemsTotalPtr: pointer absolute IemsTotal;
  EmsiAreaValue: byte absolute EmsiArea;
  EngTotalPtr: pointer absolute EngTotal;
  DialFlag12View: TStr1 absolute DialFlag12;
  ZoneFlagView: TStr1 absolute ZoneFlag;
  Slot27: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf5;
  UserBuf5Buffer: array[0..1] of TStr189 absolute UserBuf5;
  InfoBuf11View: TStr40 absolute InfoBuf11;
  InfoFlag70View: TStr40 absolute InfoFlag70;
  Slot43: array[0..1] of record v: word; f: array[1..188] of byte end absolute ImpoBuf;
  Slot22: array[0..1] of record v: TByteArray8; f: array[1..182] of byte end absolute ImpoBuf;
  Slot44: array[0..1] of record v: word; f: array[1..188] of byte end absolute ImpoFlag5;
  Slot45: array[0..1] of record v: word; f: array[1..188] of byte end absolute KeysFlag17;
  Slot46: array[0..1] of record v: word; f: array[1..188] of byte end absolute FidoBuf3;
  Slot95: array[0..1] of record v: byte; f: array[1..55] of byte end absolute UserFlag31;
  EmsiFlag6Word: word absolute EmsiFlag6;
  EmsiNum2View: TByteArray12 absolute EmsiNum2;
  ImpoFlag8Buffer: array[0..1] of byte absolute ImpoFlag8;
  ImpoFlag8Text: string absolute ImpoFlag8;
  UIFlag41Text: string absolute UIFlag41;
  InfoArea198Value: byte absolute InfoArea198;
  UIAddr2View: TCallBack2 absolute UIAddr2;
  UIAddr3View: TCallBack3 absolute UIAddr3;
{ Write a line of text. }
procedure EmsiLinkWriteLine(Arg: string);
begin
  if (TOctetView5(Arg).v)<>0 then begin
    UserFlag50 := UserFlag9;
    Arg := ReplaceChars(Arg, [95], 32);
    RunTermEng3(Arg);
    writeln(output, #13+MenuFmtReadDate+' '+MenuFmtReadTime2+' '+Arg);
    UserFlag50 := SetuFlag10;
  end;
end;
{ Get emsi link. }
function GetEmsiLink(Arg: byte): string;
var
  Buf210: array[1..256] of byte;
  Val2: byte absolute Buf210;
  Temp: string absolute Buf210;
begin
  Val2 := 0;
  inc(CallNum);
  while ((POctetAt0(IemsTotal)^[CallNum])<>Arg) and ((POctetAt0(IemsTotal)^[CallNum])<>0) do begin
    if Val2<255 then begin
      Temp := Temp+chr(POctetAt0(IemsTotal)^[CallNum]);
    end;
    inc(CallNum);
    if ((POctetAt0(IemsTotal)^[CallNum])=Arg) and ((POctetAt0(IemsTotal)^[CallNum + 1])=Arg) then begin
      if Val2<255 then begin
        Temp := Temp+chr(Arg);
      end;
      inc(CallNum, 2);
    end;
  end;
  inc(CallNum);
  GetEmsiLink := GetStrUtil15(Temp);
end;
{ Scan emsi link. }
procedure ScanEmsiLink;
var
  Buf210: array[1..256] of byte;
  Val2: byte absolute Buf210;
begin
  Val2 := 0;
  inc(CallNum);
  while not ((POctetAt0(IemsTotal)^[CallNum]) in [0, 125]) do begin
    with PFields(EmsiTotalPtr)^ do begin
      if Val<20 then begin
        inc(Val);
        while not ((POctetAt0(IemsTotal)^[CallNum]) in [0, 32, 64, 125]) do begin
          if Buf195[Val].v<25 then begin
            Buf197[Val] := Buf197[Val]+chr(POctetAt0(IemsTotal)^[CallNum]);
          end;
          inc(CallNum);
        end;
        if (POctetAt0(IemsTotal)^[CallNum])=64 then begin
          while not ((POctetAt0(IemsTotal)^[CallNum]) in [0, 32, 125]) do begin
            inc(CallNum);
          end;
        end;
      end;
    end;
    if (POctetAt0(IemsTotal)^[CallNum])<>125 then begin
      inc(CallNum);
    end;
  end;
  inc(CallNum);
end;
{ Emsi link get. }
function EmsiLinkGet(var Arg; var Arg2; var Arg3; var Arg4; var Arg5; var Arg6; Arg7: byte; var Arg8): byte;
var
  Buf211: array[1..81] of byte;
  Val3: byte absolute Buf211;
  Temp2: TStr80 absolute Buf211;
  Buf212: array[1..2] of byte;
  Val4: byte absolute Buf212;
  Num14: word absolute Buf212;
  Val5: byte;
  Val6: byte absolute Val5;
  Val7: byte;
  Val8: byte absolute Val7;
  Num15: word absolute Val7;
  Buf213: array[1..2] of byte;
  Num16: word absolute Buf213;
  Buf214: array[1..2] of byte;
  Num17: word absolute Buf214;
  Buf215: array[1..2] of byte;
  Num18: word absolute Buf215;
  Buf216: array[1..2] of byte;
  Num19: word absolute Buf216;
  Val9: byte;
  Val10: byte absolute Val9;
  Buf217: array[1..3] of byte;
  Num20: word absolute Buf217;
  Buf218: array[1..14] of byte;
  Num21: word absolute Buf218;
  Buf219: array[1..18] of byte;
  Num22: word absolute Buf219;
  Buf220: array[1..2] of byte;
  Num23: word absolute Buf220;
  Buf221: array[1..2] of byte;
  Num24: word absolute Buf221;
  Buf222: array[1..2] of byte;
  Num25: word absolute Buf222;
  Buf223: array[1..20] of byte;
  Temp3: TCharArray20 absolute Buf223;
  Buf224: array[1..60] of byte;
  Temp4: TCharArray60 absolute Buf224;
  Buf225: array[1..2] of byte;
  Num26: word absolute Buf225;
  Buf226: array[1..2] of byte;
  Num27: word absolute Buf226;
  Buf227: array[1..2] of byte;
  Val11: byte absolute Buf227;
  Num28: word absolute Buf227;
  Buf228: array[1..4] of byte;
  Val12: byte absolute Buf228; label Branch, Branch2, Branch3, Branch4, Branch5, Branch6, Branch7, Branch8;
  { Mark the start of the interval. }
  procedure EmsiLinkReadDateError;
  begin
    fillchar(Val12, 130, 0);
    with PFields2(@Val12)^ do begin
      Total8 := 65647;
      if EmsiFlag4<>0 then begin
        Num6 := 105;
        Num7 := 0;
        Num8 := 61;
      end else begin
        Num6 := 255;
        Num7 := LeadingNumber(copy(UtilArea, 1, 2));
        Num8 := LeadingNumber(copy(UtilArea, pos('.', UtilArea) + 1, 2));
      end;
      ImpoFlag8Text := GetStrUtil13('KÛ'#26'í„'#3'éü'#15'¡˚â,'#20'“', 5445);
      for CallNum := 1 to ImpoFlag8 do begin
        Buf200[CallNum] := ImpoFlag8Buffer[CallNum];
      end;
      ImpoFlag8Text := UserBuf5Buffer[FidoFlag15];
      delete(ImpoFlag8Text, 20, 255);
      for CallNum := 1 to ImpoFlag8 do begin
        Buf202[CallNum] := ImpoFlag8Buffer[CallNum];
      end;
      Num9 := Slot43[FidoFlag15].v;
      Num10 := Slot44[FidoFlag15].v;
      Num11 := Slot45[FidoFlag15].v;
      Num12 := Slot46[FidoFlag15].v;
      for CallNum := 1 to byte(Arg6) do begin
        Buf208[CallNum] := TOctetAt0(Arg6)[CallNum];
      end;
      if (EmsiFlag5<>0) and (DialTotal6>2400) then begin
        Num13 := 8;
        byte(Arg4) := 10;
      end else begin
        Num13 := 4;
        byte(Arg4) := 6;
      end;
      Num15 := 0;
      UIAddr2View(EngTotal, 31);
      for CallNum := 0 to 127 do begin
        Num15 := UpdateCrc(mem[seg(Val3): ofs(Val12) + CallNum], Num15);
        UIAddr2View(EngTotal, mem[sseg: ofs(Val12) + CallNum]);
      end;
      Num15 := UpdateCrc(0, Num15);
      Num15 := UpdateCrc(0, Num15);
      UIAddr2View(EngTotal, Val6);
      UIAddr2View(EngTotal, Val8);
    end;
  end;
begin
  FidoFlag5 := 0;
  EmsiFlag2 := 0;
  EmsiLinkGet := 0;
  byte(Arg) := 0;
  byte(Arg2) := 0;
  longint(Arg8) := 0;
  Num14 := 0;
  StartClock(8);                                                        { Mark the start of the interval. }
  while (UIAddr3View(EngTotal)=0) and (GetApCom3(EngTotal)<>0) and (ElapsedSecs(8)<5) do begin
    UIAddr2View(EngTotal, 13);
    WaitTicks(25);
  end;
  FidoFlag25 := IemsiReadKey(EmsiArea, 4);
  if GetApCom3(EngTotal)<>0 then begin
    if ((copy(EmsiArea, 1, 2)<>'**') and (UserFlag37=0)) or (UserFlag37=2) then begin
      UIAddr2View(EngTotal, 241);
      StartClock(8);
      ImpoFlag6 := 0;
      repeat
        TermEngCopyData(ImpoFlag6);
      until (GetApCom3(EngTotal)=0) or (ElapsedSecs(8)>=5) or (ImpoFlag6=5);
      if (ElapsedSecs(8)>=5) or (GetApCom3(EngTotal)=0) then begin
        EmsiLinkWriteLine('No response, aborting');
        goto Branch8;
      end;
      if ImpoFlag6<>5 then begin
        EmsiLinkWriteLine('Bad response, aborting');
        goto Branch8;
      end;
      EmsiFlag3 := 0;
      ImpoFlag6 := 0;
      repeat
        EmsiLinkWriteLine('Yoohoo');
        EmsiLinkReadDateError;
        StartClock(8);                                                  { Mark the start of the interval. }
        while (UIAddr3View(EngTotal)=0) and (GetApCom3(EngTotal)<>0) and (ElapsedSecs(8)<5) do begin
        end;
        inc(EmsiFlag3);
        TermEngCopyData(ImpoFlag6);
      until (EmsiFlag3>3) or (GetApCom3(EngTotal)=0) or (ImpoFlag6=6);
      if EmsiFlag3>3 then begin
        goto Branch8;
      end;
      StartClock(8);
      repeat
        TermEngCopyData(ImpoFlag6);
      until (GetApCom3(EngTotal)=0) or (ElapsedSecs(8)>5) or (ImpoFlag6=241);
      if ImpoFlag6<>241 then begin
        goto Branch8;
      end;
      UIAddr2View(EngTotal, 5);
      EmsiFlag3 := 0;
      while true do begin
        StartClock(8);
        repeat
          TermEngCopyData(ImpoFlag6);
        until (GetApCom3(EngTotal)=0) or (ElapsedSecs(8)>5) or (ImpoFlag6=31);
        if ImpoFlag6<>31 then begin
          goto Branch8;
        end;
        EmsiLinkWriteLine('2U2');
        StartClock(8);                                                  { Mark the start of the interval. }
        for CallNum := 0 to 129 do begin
          while (TermEngCopyData(ImpoFlag6)=0) and (GetApCom3(EngTotal)<>0) and (ElapsedSecs(8)<10) do begin
          end;
          mem[sseg: ofs(Val12) + CallNum] := ImpoFlag6;
          if (GetApCom3(EngTotal)=0) or (ElapsedSecs(8)>10) then begin
            CallNum := 127;
          end;
        end;
        Num15 := 0;
        for CallNum := 0 to 127 do begin
          Num15 := UpdateCrc(mem[sseg: ofs(Val12) + CallNum], Num15);
        end;
        Num15 := UpdateCrc(0, Num15);
        Num15 := UpdateCrc(0, Num15);
        if swap(Num20)=Num15 then begin
          UIAddr2View(EngTotal, 6);
          POctetAt03(EmsiTotal)^ := 1;
          PField(EmsiTotal)^.v := LongStr(Num25)+':'+LongStr(Num24)+'/'+LongStr(Num23);
          if Num22<>0 then begin
            PField(EmsiTotal)^.v := PText255At1(EmsiTotal)^.v+'.'+LongStr(Num22);
          end;
          if (Num21 and 32768)<>32768 then begin
            byte(Arg2) := 1;
            EmsiLinkWriteLine('Remote requested to hold filerequests');
          end;
          EmsiLinkWriteLine('Productcode: '+HexOctet(Val11)+', Version: '+LongStr(Num27)+'.'+LongStr(Num26));
          Num14 := Num28;
          ImpoFlag8Text := Temp4;
          delete(ImpoFlag8Text, pos(#0, ImpoFlag8Text), 255);
          EmsiLinkWriteLine('System: '+ImpoFlag8Text);
          ImpoFlag8Text := Temp3;
          delete(ImpoFlag8Text, pos(#0, ImpoFlag8Text), 255);
          EmsiLinkWriteLine('Sysop: '+ImpoFlag8Text);
          EmsiLinkGet := 1;
          break;
        end;
        EmsiLinkWriteLine('Bad CRC, retrying');
        UIAddr2View(EngTotal, 63);
        inc(EmsiFlag3);
        if EmsiFlag3>4 then begin
          goto Branch8;
          break;
        end;
      end;
    end else begin
      if UserFlag37<>2 then begin
        if EmsiArea<>'**EMSI_REQ' then begin
          repeat
            FidoFlag25 := IemsiReadKey(EmsiArea, 20);
          until (FidoFlag25=0) or (EmsiArea='**EMSI_REQ');
        end;
        if EmsiArea='**EMSI_REQ' then begin
          PutString(EngTotalPtr, '**EMSI_INQC816'#13);
          EmsiFlag3 := 0;
          StartClock(7);                                                { Mark the start of the interval. }
          Branch: ;
            EmsiLinkWriteLine('Transmitting EMSI Handshake');
            EmsiNum := 0;
            fillchar(IemsTotalPtr^, 2048, 0);
            ProcessIemsi(GetStrUtil13('ÓP%H*Ùqw∏P'#24'è–uW'#1'™h[ó', 444));
            if FidoFlag22<>0 then begin
              CallNum := FidoFlag15;
              ProcessIemsi(FormatTermUtil3(Slot22[CallNum].v)+' ');
              for SetuNum4 := 1 to 10 do begin
                if (SetuNum4<>CallNum) and (GetTermUtil6(Slot22[SetuNum4].v)=0) then begin
                  ProcessIemsi(FormatTermUtil3(Slot22[SetuNum4].v)+' ');
                end;
              end;
              dec(EmsiNum);
            end else begin
              ProcessIemsi(FormatTermUtil3(Slot22[FidoFlag15].v));
            end;
            ProcessIemsi('}{'+string(Arg6));
            FormatTermUtil4;
            if FidoFlag21<>0 then begin
              UIFlag41Text := ',PUA';
            end else begin
              UIFlag41Text := ',NPU';
            end;
            if EmsiFlag5<>0 then begin
              InfoArea198 := 'ZAP,';
            end else begin
              InfoArea198Value := 0;
            end;
            if EmsiFlag4<>0 then begin
              if EmsiFlag5<>0 then begin
                InfoArea198 := 'ZAP';
              end else begin
                InfoArea198 := 'ZMO';
              end;
              ProcessIemsi('}{8N1'+UIFlag41Text+'}{'+InfoArea198+'}{69}{Portal of Power}{0.63\E0/AT}');
            end else begin
              ProcessIemsi('}{8N1'+UIFlag41Text+'}{'+InfoArea198+'ZMO,ARC,XMA,FNC}{FF}{'+GetStrUtil14('÷ªn'#127'ÎçdÚî',
  50189,
-1161939681)+'}{'+StrUtilCopyText7(UtilArea)+'}');
            end;
            if EmsiFlag4<>0 then begin
              ProcessIemsi('{}{IDENT}{');
            end else begin
              ProcessIemsi('{'+ImpoFlag8Text+'}{IDENT}{');
            end;
            if EmsiFlag4<>0 then begin
              ProcessIemsi('['+StrUtilCopyText7(UserBuf5Buffer[FidoFlag15])+']');
            end else begin
              ProcessIemsi('['+GetStrUtil14('Àä/]·'#22'‰QZÎ'#2'J«'#29'∞'#29#255']·¨ˆ', 169, -1161945757)+']');
            end;
            if Slot27[FidoFlag15].v=0 then begin
              CallNum := 1;
            end else begin
              CallNum := FidoFlag15;
            end;
            ProcessIemsi('['+StrUtilCopyText7(InfoBuf11View)+']'+'['+StrUtilCopyText7(UserBuf5Buffer[CallNum])+']'+'['+
  StrUtilCopyText7(
InfoFlag70View)+']'+'['+LongStr(ConfTotal5)+']'+'[XA]}');
            getdate(EmsiNum2, HostNum2, EmsiNum3, CallNum);             { Read the system date. }
            gettime(EmsiNum4, EmsiNum5, EmsiNum6, CallNum);
            packtime(DateTime(EmsiNum2View), CallTotal3);
            ProcessIemsi('{TRX#}{['+EncodeFileTime(CallTotal3)+']}');
            ImpoFlag8Text := HexWord(EmsiNum - 14);
            for FileFlag32 := 1 to 4 do begin
              POctetAt0(IemsTotal)^[FileFlag32 + 10] := ImpoFlag8Buffer[FileFlag32];
            end;
            Num15 := 0;
            for EmsiFlag6Word := 3 to EmsiNum do begin
              Num15 := UpdateCrc(POctetAt0(IemsTotal)^[EmsiFlag6Word], Num15);
            end;
            Num15 := UpdateCrc(0, Num15);
            Num15 := UpdateCrc(0, Num15);
            ProcessIemsi(HexWord(Num15)+#13);
            for EmsiFlag6Word := 1 to EmsiNum do begin
              UIAddr2View(EngTotal, POctetAt0(IemsTotal)^[EmsiFlag6Word]);
            end;
            inc(EmsiFlag3);
            if EmsiFlag3>6 then begin
              EmsiLinkWriteLine('To many retries, terminating');
              goto Branch8;
            end;
            StartClock(8);
            Branch2: ;
            EmsiFlag6Word := 20 - ElapsedSecs(7);
            if EmsiFlag6Word>(60 - ElapsedSecs(8)) then begin
              EmsiFlag6Word := 60 - ElapsedSecs(8);
            end;
            if IemsiReadKey(EmsiArea, EmsiFlag6Word)<>0 then begin
              if EmsiArea='**EMSI_REQ' then goto Branch2 else
              if EmsiArea='**EMSI_ACK' then goto Branch3 else goto Branch;
            end;
            if LastKey=27 then begin
              EmsiLinkWriteLine('Aborted');
              goto Branch8;
            end;
            if GetApCom3(EngTotal)=0 then begin
              EmsiLinkWriteLine('Carrier lost, possible password error');
              goto Branch8;
            end;
            if ElapsedSecs(7)>60 then begin
              EmsiLinkWriteLine('Timeout, terminating');
              goto Branch8;
            end;
            if ElapsedSecs(8)>20 then goto Branch;
          Branch3: ;
          EmsiFlag3 := 0;
          StartClock(7);                                                { Mark the start of the interval. }
          StartClock(8);
          while true do begin
            Branch4: ;
            inc(EmsiFlag3);
            if EmsiFlag3>6 then begin
              EmsiLinkWriteLine('To many retries, terminating');
              goto Branch8;
            end;
            if EmsiFlag3>1 then begin
              EmsiLinkWriteLine('Retrying');
              PutString(EngTotalPtr, '**EMSI_NAKEEC3'#13);
            end else begin
              goto Branch5;
            end;
            Branch6: ;
            StartClock(7);
            Branch5: ;
            EmsiFlag6Word := 20 - ElapsedSecs(7);
            if EmsiFlag6Word>(60 - ElapsedSecs(8)) then begin
              EmsiFlag6Word := 60 - ElapsedSecs(8);
            end;
            if IemsiReadKey(EmsiArea, EmsiFlag6Word)<>0 then begin
              if EmsiArea='**EMSI_HBT' then begin
                EmsiLinkWriteLine('Server requested more time');
                goto Branch6;
              end else if EmsiArea='**EMSI_DAT' then goto Branch7;
            end;
            if LastKey=27 then begin
              EmsiLinkWriteLine('Aborted');
              goto Branch8;
            end;
            if GetApCom3(EngTotal)=0 then begin
              EmsiLinkWriteLine('Carrier lost, possible password error');
              goto Branch8;
            end;
            if ElapsedSecs(8)>60 then begin
              EmsiLinkWriteLine('Timeout, terminating');
              goto Branch8;
            end;
            if ElapsedSecs(7)>20 then goto Branch4;
            goto Branch5;
            Branch7: ;
            EmsiLinkWriteLine('Receiving EMSI handshake');
            EmsiNum := 0;
            fillchar(IemsTotalPtr^, 2048, 0);
            ProcessIemsi('EMSI_DAT');
            EmsiAreaValue := 0;
            StartClock(7);                                              { Mark the start of the interval. }
            while (EmsiAreaValue<4) and (GetApCom3(EngTotal)<>0) and (ElapsedSecs(7)<20) do begin
              if TermEngCopyData(ImpoFlag6)<>0 then begin
                EmsiArea := EmsiArea+chr(ImpoFlag6);
              end;
            end;
            EmsiFlag6Word := HexToLong(EmsiArea) + 4;
            ProcessIemsi(EmsiArea);
            for CallNum := 1 to EmsiFlag6Word do begin
              while (TermEngCopyData(ImpoFlag6)=0) and (GetApCom3(EngTotal)<>0) and (ElapsedSecs(7)<20) do begin
              end;
              inc(EmsiNum);
              POctetAt0(IemsTotal)^[EmsiNum] := ImpoFlag6;
              if (GetApCom3(EngTotal)=0) or (ElapsedSecs(7)>20) or (EmsiNum>=2048) then begin
                CallNum := EmsiFlag6Word;
              end;
            end;
            ImpoFlag8 := 0;
            for CallNum := EmsiNum - 3 to EmsiNum do begin
              ImpoFlag8Text := ImpoFlag8Text+chr(POctetAt0(IemsTotal)^[CallNum]);
            end;
            Num15 := 0;
            for EmsiFlag6Word := 1 to EmsiNum - 4 do begin
              Num15 := UpdateCrc(POctetAt0(IemsTotal)^[EmsiFlag6Word], Num15);
            end;
            Num15 := UpdateCrc(0, Num15);
            Num15 := UpdateCrc(0, Num15);
            if Num15=HexToLong(ImpoFlag8Text) then begin
              PutString(EngTotalPtr, '**EMSI_ACKA490'#13);
              PutString(EngTotalPtr, '**EMSI_ACKA490'#13);
              break;
            end else begin
              EmsiLinkWriteLine('CRC-error');
            end;
          end;
          if SetuFlag75<>0 then begin
            IemsiUpdate;
          end;
          CallNum := 13;
          while CallNum<EmsiNum do begin
            ImpoFlag8Text := GetEmsiLink(125);
            if ImpoFlag8Text='EMSI' then begin
              ScanEmsiLink;
              for PhonNum3 := 1 to POctetAt03(EmsiTotal)^ do begin
                EmsiLinkWriteLine(PText25At1(EmsiTotal)^.v[PhonNum3]);
              end;
              ImpoFlag8Text := GetEmsiLink(125);
              ImpoFlag8Text := GetEmsiLink(125)+','+GetEmsiLink(125);
              EmsiLinkWriteLine(ImpoFlag8Text);
              ImpoFlag8Text := ImpoFlag8Text+',';
              if pos('ZAP,', ImpoFlag8Text)<>0 then begin
                byte(Arg4) := 10;
              end else begin
                if pos('ZMO,', ImpoFlag8Text)<>0 then begin
                  byte(Arg4) := 6;
                end else begin
                  EmsiLinkWriteLine('Remote does not support ZedZap or Zmodem');
                  PositionWindows;
                  goto Branch8;
                end;
              end;
              if pos('HAT,', ImpoFlag8Text)<>0 then begin
                byte(Arg) := 1;
                byte(Arg2) := 1;
                EmsiLinkWriteLine('Remote requested to hold all traffic');
              end;
              if pos('HXT,', ImpoFlag8Text)<>0 then begin
                byte(Arg) := 1;
                EmsiLinkWriteLine('Remote requested to hold compressed mail');
              end;
              if pos('HRQ,', ImpoFlag8Text)<>0 then begin
                byte(Arg2) := 1;
                EmsiLinkWriteLine('Remote requested to hold filerequests');
              end;
              if pos('NRQ,', ImpoFlag8Text)<>0 then begin
                byte(Arg2) := 1;
                EmsiLinkWriteLine('Remote says no requests in this event');
              end;
              ImpoFlag8Text := GetEmsiLink(125);
              Num14 := HexToLong(ImpoFlag8Text);
              Temp2 := '('+ImpoFlag8Text+') '+GetEmsiLink(125);
              if pos('BBBS', Temp2)<>0 then begin
                EmsiFlag2 := 1;
              end;
              EmsiLinkWriteLine(Temp2+' '+GetEmsiLink(125)+' '+GetEmsiLink(125));
            end else begin
              if ImpoFlag8Text='IDENT' then begin
                inc(CallNum);
                EmsiLinkWriteLine(GetEmsiLink(93));
                EmsiLinkWriteLine(GetEmsiLink(93));
                EmsiLinkWriteLine('Sysop: '+GetEmsiLink(93));
                EmsiLinkWriteLine('Phone: '+GetEmsiLink(93));
                EmsiLinkWriteLine('Baud : '+GetEmsiLink(93));
                EmsiLinkWriteLine('Flags: '+GetEmsiLink(93));
                inc(CallNum);
                Val10 := 0;
                repeat
                  ImpoFlag8Text := UpperString(GetEmsiLink(125));
                  if ImpoFlag8Text='TRX#' then begin
                    Val10 := 1;
                    inc(CallNum);
                    ImpoFlag8Text := GetEmsiLink(93);
                    unpacktime(DecodeFileTime(ImpoFlag8Text), DateTime(EmsiNum2View));
                    EmsiLinkWriteLine('Transaction time: '+ZeroPad(EmsiNum3, 2)+DialFlag12View+
  MonthAbbrevBuffer[HostNum2]+DialFlag12View+
LongStr(EmsiNum2)+' '+ZeroPad(EmsiNum4, 2)+ZoneFlagView+ZeroPad(EmsiNum5, 2)+ZoneFlagView+ZeroPad(EmsiNum6, 2));
                    if (byte(Arg3)<>0) and ((Slot95[word(Arg5)].v)<>0) then begin
                      gettime(Num16, Num17, Num18, Num19);              { Read the system clock. }
                      getdate(CallNum2, CallNum3, StarNum3, PhonNum4);
                      if (EmsiNum2<>CallNum2) or (HostNum2<>CallNum3) or (EmsiNum3<>StarNum3) or (EmsiNum4<>Num16) or (
EmsiNum5<>Num17) or (EmsiNum6<>Num18) then begin
                        longint(Arg8) := ElapsedSecs(1);
                        setdate(EmsiNum2, HostNum2, EmsiNum3);
                        settime(EmsiNum4, EmsiNum5, EmsiNum6, 0);
                        if ElapsedSecs(1)<longint(Arg8) then begin
                          longint(Arg8) := (ElapsedSecs(1) * (-1)) + longint(Arg8);
                        end else begin
                          longint(Arg8) := (ElapsedSecs(1) - longint(Arg8)) * (-1);
                        end;
                        EmsiLinkWriteLine('Time syncronized with Boss');
                      end;
                    end;
                  end;
                until ImpoFlag8=0;
                if Val10=0 then begin
                  EmsiLinkWriteLine('No transaction number presented');
                end;
              end;
            end;
          end;
          EmsiLinkGet := 1;
        end;
      end;
    end;
  end;
  Branch8: ;
  if Val4 in [26] then begin
    FidoFlag5 := 1;
  end;
end;
end.
