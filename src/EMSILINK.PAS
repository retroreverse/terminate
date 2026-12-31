{ EMSI mailer handshake. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit EmsiLink;
interface
uses TTypes;
procedure EmsiLinkWriteLine(Arg: string);
function RunEmsiLink(var Arg; var Arg2; var Arg3; var Arg4; var Arg5; var Arg6; Arg7: byte; var Arg8): byte;
function GetEmsiLink(Arg: byte): string;
procedure ScanEmsiLink;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermUtil, Iemsi, FileTime, TermEng, ApCom, Windows, MenuFmt, StrUtil, HexTools,
  ApMisc;
type
  TBlock1=record case byte of 0: (p: array[0..0] of byte; v: TStr25) end; PField=^TBlock1;
  TFields=record case byte of 0: (Val: byte); 1: (Buf190: array[0..0] of byte; Buf191: array[1..2] of record v: byte;
 f: array[1..25] of byte end); 2: (Buf192: array[0..0] of byte; Buf193: array[1..2] of TStr25) end;
  PFields=^TFields;
  TFields2=record case byte of 0: (Total8: longint); 1: (Buf190: array[0..3] of byte; Num6: word); 2: (Buf192:
  array[0..5] of
byte; Num7: word); 3: (Buf194: array[0..7] of byte; Num8: word); 4: (Buf195: array[0..8] of byte; Buf196: array[0..1] of
byte); 5: (Buf197: array[0..68] of byte; Buf198: array[0..1] of byte); 6: (Buf199: array[0..89] of byte; Num9: word); 7: (
  Buf200: array[0..91] of byte; Num10: word); 8: (Buf201: array[0..93] of byte; Num11: word); 9: (Buf202: array[0..95] of
  byte;
Num12: word); 10: (Buf203: array[0..96] of byte; Buf204: array[0..1] of byte); 11: (Buf205: array[0..113] of byte;
Num13: word) end; PFields2=^TFields2;
var
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  MonthAbbrevBuffer: array[0..1] of TStr3 absolute MonthAbbrev;
  EmsiTotalPtr: pointer absolute EmsiTotal;
  IemsTotalPtr: pointer absolute IemsTotal;
  EmsiAreaValue: byte absolute EmsiArea;
  EngTotalPtr: pointer absolute EngTotal;
  DialFlag11View: TStr1 absolute DialFlag11;
  ZoneFlagView: TStr1 absolute ZoneFlag;
  Slot26: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf5;
  UserBuf5Buffer: array[0..1] of TStr189 absolute UserBuf5;
  InfoBuf11View: TStr40 absolute InfoBuf11;
  InfoFlag78View: TStr40 absolute InfoFlag78;
  Slot130: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf9;
  UserBuf9Buffer: array[0..1] of TStr189 absolute UserBuf9;
  Slot44: array[0..1] of record v: word; f: array[1..188] of byte end absolute ImpoBuf;
  Slot21: array[0..1] of record v: TByteArray8; f: array[1..182] of byte end absolute ImpoBuf;
  Slot45: array[0..1] of record v: word; f: array[1..188] of byte end absolute ImpoFlag5;
  Slot46: array[0..1] of record v: word; f: array[1..188] of byte end absolute KeysFlag18;
  Slot47: array[0..1] of record v: word; f: array[1..188] of byte end absolute FidoBuf3;
  Slot95: array[0..1] of record v: byte; f: array[1..55] of byte end absolute UserFlag32;
  EmsiFlag5Word: word absolute EmsiFlag5;
  EmsiNum2View: TByteArray12 absolute EmsiNum2;
  ImpoFlag7Buffer: array[0..1] of byte absolute ImpoFlag7;
  ImpoFlag7Text: string absolute ImpoFlag7;
  UIFlag45Text: string absolute UIFlag45;
  InfoArea191Value: byte absolute InfoArea191;
  UIAddr2View: TCallBack2 absolute UIAddr2;
  UIAddr3View: TCallBack3 absolute UIAddr3;
{ Write a line of text. }
procedure EmsiLinkWriteLine(Arg: string);
begin
  if (TOctetView5(Arg).v)<>0 then begin
    UserFlag51 := SetuFlag33;
    Arg := ReplaceChars(Arg, [95], 32);
    RunTermEng3(Arg);
    writeln(output, #13+MenuFmtReadDate+' '+MenuFmtReadTime2+' '+Arg);
    UserFlag51 := SetuFlag34;
  end;
end;
{ Get emsi link. }
function GetEmsiLink(Arg: byte): string;
var
  Buf206: array[1..256] of byte;
  Val2: byte absolute Buf206;
  Temp: string absolute Buf206;
begin
  Val2 := 0;
  inc(FileNum19);
  while ((POctetAt0(IemsTotal)^[FileNum19])<>Arg) and ((POctetAt0(IemsTotal)^[FileNum19])<>0) do begin
    if Val2<255 then begin
      Temp := Temp+chr(POctetAt0(IemsTotal)^[FileNum19]);
    end;
    inc(FileNum19);
  end;
  inc(FileNum19);
  GetEmsiLink := GetStrUtil15(Temp);
end;
{ Scan emsi link. }
procedure ScanEmsiLink;
var
  Buf206: array[1..256] of byte;
  Val2: byte absolute Buf206;
begin
  Val2 := 0;
  inc(FileNum19);
  while not ((POctetAt0(IemsTotal)^[FileNum19]) in [0, 125]) do begin
    with PFields(EmsiTotalPtr)^ do begin
      if Val<20 then begin
        inc(Val);
        while not ((POctetAt0(IemsTotal)^[FileNum19]) in [0, 32, 64, 125]) do begin
          if Buf191[Val].v<25 then begin
            Buf193[Val] := Buf193[Val]+chr(POctetAt0(IemsTotal)^[FileNum19]);
          end;
          inc(FileNum19);
        end;
        if (POctetAt0(IemsTotal)^[FileNum19])=64 then begin
          while not ((POctetAt0(IemsTotal)^[FileNum19]) in [0, 32, 125]) do begin
            inc(FileNum19);
          end;
        end;
      end;
    end;
    if (POctetAt0(IemsTotal)^[FileNum19])<>125 then begin
      inc(FileNum19);
    end;
  end;
  inc(FileNum19);
end;
{ Run emsi link. }
function RunEmsiLink(var Arg; var Arg2; var Arg3; var Arg4; var Arg5; var Arg6; Arg7: byte; var Arg8): byte;
var
  Val3: byte;
  Val4: byte;
  Val5: byte absolute Val4;
  Val6: byte;
  Val7: byte absolute Val6;
  Num14: word absolute Val6;
  Buf207: array[1..2] of byte;
  Num15: word absolute Buf207;
  Buf208: array[1..2] of byte;
  Num16: word absolute Buf208;
  Buf209: array[1..2] of byte;
  Num17: word absolute Buf209;
  Buf210: array[1..2] of byte;
  Num18: word absolute Buf210;
  Buf211: array[1..2] of byte;
  Num19: word absolute Buf211;
  Buf212: array[1..14] of byte;
  Num20: word absolute Buf212;
  Buf213: array[1..18] of byte;
  Num21: word absolute Buf213;
  Buf214: array[1..2] of byte;
  Num22: word absolute Buf214;
  Buf215: array[1..2] of byte;
  Num23: word absolute Buf215;
  Buf216: array[1..2] of byte;
  Num24: word absolute Buf216;
  Buf217: array[1..20] of byte;
  Temp2: TCharArray20 absolute Buf217;
  Buf218: array[1..60] of byte;
  Temp3: TCharArray60 absolute Buf218;
  Buf219: array[1..2] of byte;
  Num25: word absolute Buf219;
  Buf220: array[1..2] of byte;
  Num26: word absolute Buf220;
  Buf221: array[1..2] of byte;
  Val8: byte absolute Buf221;
  Buf222: array[1..4] of byte;
  Val9: byte absolute Buf222; label Branch, Branch2, Branch3, Branch4, Branch5, Branch6, Branch7, Branch8;
  { Mark the start of the interval. }
  procedure EmsiLinkReadDateError;
  begin
    fillchar(Val9, 130, 0);
    with PFields2(@Val9)^ do begin
      Total8 := 65647;
      if EmsiFlag3<>0 then begin
        Num6 := 105;
        Num7 := 0;
        Num8 := 61;
      end else begin
        Num6 := 255;
        Num7 := LeadingNumber(copy(UtilArea, 1, 2));
        Num8 := LeadingNumber(copy(UtilArea, pos('.', UtilArea) + 1, 2));
      end;
      ImpoFlag7Text := GetStrUtil13('KÛ'#26'í„'#3'éü'#15'¡˚â,'#20'“', 5445);
      for FileNum19 := 1 to ImpoFlag7 do begin
        Buf196[FileNum19] := ImpoFlag7Buffer[FileNum19];
      end;
      ImpoFlag7Text := UserBuf5Buffer[FidoFlag13];
      delete(ImpoFlag7Text, 20, 255);
      for FileNum19 := 1 to ImpoFlag7 do begin
        Buf198[FileNum19] := ImpoFlag7Buffer[FileNum19];
      end;
      Num9 := Slot44[FidoFlag13].v;
      Num10 := Slot45[FidoFlag13].v;
      Num11 := Slot46[FidoFlag13].v;
      Num12 := Slot47[FidoFlag13].v;
      for FileNum19 := 1 to byte(Arg6) do begin
        Buf204[FileNum19] := TOctetAt0(Arg6)[FileNum19];
      end;
      if (EmsiFlag4<>0) and (DialTotal5>2400) then begin
        Num13 := 8;
        byte(Arg4) := 10;
      end else begin
        Num13 := 4;
        byte(Arg4) := 6;
      end;
      Num14 := 0;
      UIAddr2View(EngTotal, 31);
      for FileNum19 := 0 to 127 do begin
        Num14 := UpdateCrc(mem[seg(Val5): ofs(Val9) + FileNum19], Num14);
        UIAddr2View(EngTotal, mem[sseg: ofs(Val9) + FileNum19]);
      end;
      Num14 := UpdateCrc(0, Num14);
      Num14 := UpdateCrc(0, Num14);
      UIAddr2View(EngTotal, Val5);
      UIAddr2View(EngTotal, Val7);
    end;
  end;
begin
  RunEmsiLink := 0;
  byte(Arg) := 0;
  byte(Arg2) := 0;
  longint(Arg8) := 0;
  StartClock(8);                                                        { Mark the start of the interval. }
  while (UIAddr3View(EngTotal)=0) and (GetApCom3(EngTotal)<>0) and (ElapsedSecs(8)<5) do begin
    UIAddr2View(EngTotal, 13);
    WaitTicks(25);
  end;
  FidoFlag23 := IemsiReadKey(EmsiArea, 4);
  if GetApCom3(EngTotal)<>0 then begin
    if ((copy(EmsiArea, 1, 2)<>'**') and (UserFlag38=0)) or (UserFlag38=2) then begin
      UIAddr2View(EngTotal, 241);
      StartClock(8);
      ImpoFlag6 := 0;
      repeat
        TermEngCopyData(ImpoFlag6);
      until (GetApCom3(EngTotal)=0) or (ElapsedSecs(8)>=5) or (ImpoFlag6=5);
      if (ElapsedSecs(8)>=5) or (GetApCom3(EngTotal)=0) then begin
        EmsiLinkWriteLine('No response, aborting');
        exit;
      end;
      if ImpoFlag6<>5 then begin
        EmsiLinkWriteLine('Bad response, aborting');
        exit;
      end;
      EmsiFlag2 := 0;
      ImpoFlag6 := 0;
      repeat
        EmsiLinkWriteLine('Yoohoo');
        EmsiLinkReadDateError;
        StartClock(8);                                                  { Mark the start of the interval. }
        while (UIAddr3View(EngTotal)=0) and (GetApCom3(EngTotal)<>0) and (ElapsedSecs(8)<5) do begin
        end;
        inc(EmsiFlag2);
        TermEngCopyData(ImpoFlag6);
      until (EmsiFlag2>3) or (GetApCom3(EngTotal)=0) or (ImpoFlag6=6);
      if EmsiFlag2>3 then begin
        exit;
      end;
      StartClock(8);
      repeat
        TermEngCopyData(ImpoFlag6);
      until (GetApCom3(EngTotal)=0) or (ElapsedSecs(8)>5) or (ImpoFlag6=241);
      if ImpoFlag6<>241 then begin
        exit;
      end;
      UIAddr2View(EngTotal, 5);
      EmsiFlag2 := 0;
      while true do begin
        StartClock(8);
        repeat
          TermEngCopyData(ImpoFlag6);
        until (GetApCom3(EngTotal)=0) or (ElapsedSecs(8)>5) or (ImpoFlag6=31);
        if ImpoFlag6<>31 then begin
          exit;
        end;
        EmsiLinkWriteLine('2U2');
        StartClock(8);                                                  { Mark the start of the interval. }
        for FileNum19 := 0 to 129 do begin
          while (TermEngCopyData(ImpoFlag6)=0) and (GetApCom3(EngTotal)<>0) and (ElapsedSecs(8)<10) do begin
          end;
          mem[sseg: ofs(Val9) + FileNum19] := ImpoFlag6;
          if (GetApCom3(EngTotal)=0) or (ElapsedSecs(8)>10) then begin
            FileNum19 := 127;
          end;
        end;
        Num14 := 0;
        for FileNum19 := 0 to 127 do begin
          Num14 := UpdateCrc(mem[sseg: ofs(Val9) + FileNum19], Num14);
        end;
        Num14 := UpdateCrc(0, Num14);
        Num14 := UpdateCrc(0, Num14);
        if swap(Num19)=Num14 then begin
          UIAddr2View(EngTotal, 6);
          POctetAt03(EmsiTotal)^ := 1;
          PField(EmsiTotal)^.v := LongStr(Num24)+':'+LongStr(Num23)+'/'+LongStr(Num22);
          if Num21<>0 then begin
            PField(EmsiTotal)^.v := PText255At1(EmsiTotal)^.v+'.'+LongStr(Num21);
          end;
          if (Num20 and 32768)<>32768 then begin
            byte(Arg2) := 1;
            EmsiLinkWriteLine('Remote requested to hold filerequests');
          end;
          EmsiLinkWriteLine('Productcode: '+HexOctet(Val8)+', Version: '+LongStr(Num26)+'.'+LongStr(Num25));
          ImpoFlag7Text := Temp3;
          delete(ImpoFlag7Text, pos(#0, ImpoFlag7Text), 255);
          EmsiLinkWriteLine('System: '+ImpoFlag7Text);
          ImpoFlag7Text := Temp2;
          delete(ImpoFlag7Text, pos(#0, ImpoFlag7Text), 255);
          EmsiLinkWriteLine('Sysop: '+ImpoFlag7Text);
          RunEmsiLink := 1;
          break;
        end;
        EmsiLinkWriteLine('Bad CRC, retrying');
        UIAddr2View(EngTotal, 63);
        inc(EmsiFlag2);
        if EmsiFlag2>4 then begin
          exit;
          break;
        end;
      end;
    end else begin
      if UserFlag38<>2 then begin
        if EmsiArea<>'**EMSI_REQ' then begin
          repeat
            FidoFlag23 := IemsiReadKey(EmsiArea, 20);
          until (FidoFlag23=0) or (EmsiArea='**EMSI_REQ');
        end;
        if EmsiArea='**EMSI_REQ' then begin
          PutString(EngTotalPtr, '**EMSI_INQC816'#13);
          EmsiFlag2 := 0;
          StartClock(7);                                                { Mark the start of the interval. }
            Branch: ;
            EmsiLinkWriteLine('Transmitting EMSI Handshake');
            EmsiNum := 0;
            fillchar(IemsTotalPtr^, 2048, 0);
            ProcessIemsi(GetStrUtil13('ÓP%H*Ùqw∏P'#24'è–uW'#1'™h[ó', 444));
            if FidoFlag20<>0 then begin
              FileNum19 := FidoFlag13;
              ProcessIemsi(FormatTermUtil3(Slot21[FileNum19].v)+' ');
              for SetuNum5 := 1 to 10 do begin
                if (SetuNum5<>FileNum19) and (GetTermUtil6(Slot21[SetuNum5].v)=0) then begin
                  ProcessIemsi(FormatTermUtil3(Slot21[SetuNum5].v)+' ');
                end;
              end;
              dec(EmsiNum);
            end else begin
              ProcessIemsi(FormatTermUtil3(Slot21[FidoFlag13].v));
            end;
            ProcessIemsi('}{'+string(Arg6));
            FormatTermUtil4;
            if FidoFlag19<>0 then begin
              UIFlag45Text := ',PUA';
            end else begin
              UIFlag45Text := ',NPU';
            end;
            if EmsiFlag4<>0 then begin
              InfoArea191 := 'ZAP,';
            end else begin
              InfoArea191Value := 0;
            end;
            if EmsiFlag3<>0 then begin
              if EmsiFlag4<>0 then begin
                InfoArea191 := 'ZAP';
              end else begin
                InfoArea191 := 'ZMO';
              end;
              ProcessIemsi('}{8N1'+UIFlag45Text+'}{'+InfoArea191+'}{69}{Portal of Power}{0.61}');
            end else begin
              ProcessIemsi('}{8N1'+UIFlag45Text+'}{'+InfoArea191+'ZMO,ARC,XMA,FNC}{FF}{'+GetStrUtil14('÷ªn'#127'ÎçdÚî',
  50189,
-1161939681)+'}{'+StrUtilCopyText7(UtilArea)+'}');
            end;
            if EmsiFlag3<>0 then begin
              ProcessIemsi('{}{IDENT}{');
            end else begin
              ProcessIemsi('{'+ImpoFlag7Text+'}{IDENT}{');
            end;
            if Slot130[FidoFlag13].v<>0 then begin
              ProcessIemsi('['+StrUtilCopyText7(UserBuf9Buffer[FidoFlag13])+']');
            end else begin
              if EmsiFlag3<>0 then begin
                ProcessIemsi('['+StrUtilCopyText7(UserBuf5Buffer[FidoFlag13])+']');
              end else begin
                ProcessIemsi('['+GetStrUtil13('KÛ'#26'í„'#3'éü'#15'¡˚â,'#20'“', 5445)+']');
              end;
            end;
            if Slot26[FidoFlag13].v=0 then begin
              FileNum19 := 1;
            end else begin
              FileNum19 := FidoFlag13;
            end;
            ProcessIemsi('['+StrUtilCopyText7(InfoBuf11View)+']'+'['+StrUtilCopyText7(UserBuf5Buffer[FileNum19])+']'+'['+
  StrUtilCopyText7(
InfoFlag78View)+']'+'['+LongStr(ConfTotal5)+']'+'[XA]}');
            if EmsiFlag3=0 then begin
              getdate(EmsiNum2, HostNum, EmsiNum3, FileNum19);          { Read the system date. }
              gettime(EmsiNum4, EmsiNum5, EmsiNum6, FileNum19);
              packtime(DateTime(EmsiNum2View), CallTotal3);
              ProcessIemsi('{TRX#}{['+EncodeFileTime(CallTotal3)+']}');
            end;
            ImpoFlag7Text := HexWord(EmsiNum - 14);
            for PhonFlag40 := 1 to 4 do begin
              POctetAt0(IemsTotal)^[PhonFlag40 + 10] := ImpoFlag7Buffer[PhonFlag40];
            end;
            Num14 := 0;
            for EmsiFlag5Word := 3 to EmsiNum do begin
              Num14 := UpdateCrc(POctetAt0(IemsTotal)^[EmsiFlag5Word], Num14);
            end;
            Num14 := UpdateCrc(0, Num14);
            Num14 := UpdateCrc(0, Num14);
            ProcessIemsi(HexWord(Num14)+#13);
            for EmsiFlag5Word := 1 to EmsiNum do begin
              UIAddr2View(EngTotal, POctetAt0(IemsTotal)^[EmsiFlag5Word]);
            end;
            inc(EmsiFlag2);
            if EmsiFlag2>6 then begin
              EmsiLinkWriteLine('To many retries, terminating');
              exit;
            end;
            StartClock(8);
            Branch2: ;
              EmsiFlag5Word := 20 - ElapsedSecs(7);
              if EmsiFlag5Word>(60 - ElapsedSecs(8)) then begin
                EmsiFlag5Word := 60 - ElapsedSecs(8);
              end;
              if IemsiReadKey(EmsiArea, EmsiFlag5Word)<>0 then begin
                if EmsiArea='**EMSI_REQ' then goto Branch2 else
                if EmsiArea='**EMSI_ACK' then goto Branch3 else goto Branch;
              end;
            if LastKey=27 then begin
              EmsiLinkWriteLine('Aborted');
              exit;
            end;
            if GetApCom3(EngTotal)=0 then begin
              EmsiLinkWriteLine('Carrier lost, possible password error');
              exit;
            end;
            if ElapsedSecs(7)>60 then begin
              EmsiLinkWriteLine('Timeout, terminating');
              exit;
            end;
            if ElapsedSecs(8)>20 then goto Branch;
          Branch3: ;
          EmsiFlag2 := 0;
          StartClock(7);                                                { Mark the start of the interval. }
          StartClock(8);
            Branch4: ;
            inc(EmsiFlag2);
            if EmsiFlag2>6 then begin
              EmsiLinkWriteLine('To many retries, terminating');
              exit;
            end;
            if EmsiFlag2>1 then begin
              EmsiLinkWriteLine('Retrying');
              PutString(EngTotalPtr, '**EMSI_NAKEEC3'#13);
            end else begin
              goto Branch6;
            end;
              Branch5: ;
              StartClock(7);
              Branch6: ;
              EmsiFlag5Word := 20 - ElapsedSecs(7);
              if EmsiFlag5Word>(60 - ElapsedSecs(8)) then begin
                EmsiFlag5Word := 60 - ElapsedSecs(8);
              end;
              if IemsiReadKey(EmsiArea, EmsiFlag5Word)<>0 then begin
                if EmsiArea='**EMSI_HBT' then begin
                  EmsiLinkWriteLine('Server requested more time');
                  goto Branch5;
                end else if EmsiArea='**EMSI_DAT' then goto Branch7;
              end;
              if LastKey=27 then begin
                EmsiLinkWriteLine('Aborted');
                exit;
              end;
              if GetApCom3(EngTotal)=0 then begin
                EmsiLinkWriteLine('Carrier lost, possible password error');
                exit;
              end;
              if ElapsedSecs(8)>60 then begin
                EmsiLinkWriteLine('Timeout, terminating');
                exit;
              end;
              if ElapsedSecs(7)>20 then goto Branch4;
              goto Branch6;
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
            EmsiFlag5Word := HexToLong(EmsiArea) + 4;
            ProcessIemsi(EmsiArea);
            for FileNum19 := 1 to EmsiFlag5Word do begin
              while (TermEngCopyData(ImpoFlag6)=0) and (GetApCom3(EngTotal)<>0) and (ElapsedSecs(7)<20) do begin
              end;
              inc(EmsiNum);
              POctetAt0(IemsTotal)^[EmsiNum] := ImpoFlag6;
              if (GetApCom3(EngTotal)=0) or (ElapsedSecs(7)>20) or (EmsiNum>=2048) then begin
                FileNum19 := EmsiFlag5Word;
              end;
            end;
            ImpoFlag7 := 0;
            for FileNum19 := EmsiNum - 3 to EmsiNum do begin
              ImpoFlag7Text := ImpoFlag7Text+chr(POctetAt0(IemsTotal)^[FileNum19]);
            end;
            Num14 := 0;
            for EmsiFlag5Word := 1 to EmsiNum - 4 do begin
              Num14 := UpdateCrc(POctetAt0(IemsTotal)^[EmsiFlag5Word], Num14);
            end;
            Num14 := UpdateCrc(0, Num14);
            Num14 := UpdateCrc(0, Num14);
            if Num14=HexToLong(ImpoFlag7Text) then begin
              PutString(EngTotalPtr, '**EMSI_ACKA490'#13);
              PutString(EngTotalPtr, '**EMSI_ACKA490'#13);
              goto Branch8;
            end else begin
              EmsiLinkWriteLine('CRC-error');
            end;
            goto Branch4;
          Branch8: ;
          assign(FidoStream, 'DEBUG.TXT');
          append(FidoStream);
          if ioresult<>0 then begin
            {$I+}rewrite(FidoStream); {$I-}
          end;
          {$I+}writeln(FidoStream, '---- '+MenuFmtReadDate+' '+MenuFmtReadTime3+' ----'); {$I-}
          for FileNum19 := 1 to EmsiNum do begin
            {$I+}write(FidoStream, chr(POctetAt0(IemsTotal)^[FileNum19])); {$I-}
          end;
          {$I+}writeln(FidoStream, #13#10'------------------------------------'); {$I-}
          {$I+}close(FidoStream); {$I-}
          FileNum19 := 13;
          while FileNum19<EmsiNum do begin
            ImpoFlag7Text := GetEmsiLink(125);
            if ImpoFlag7Text='EMSI' then begin
              ScanEmsiLink;
              for PhonNum3 := 1 to POctetAt03(EmsiTotal)^ do begin
                EmsiLinkWriteLine(PText25At1(EmsiTotal)^.v[PhonNum3]);
              end;
              ImpoFlag7Text := GetEmsiLink(125);
              ImpoFlag7Text := GetEmsiLink(125)+','+GetEmsiLink(125);
              EmsiLinkWriteLine(ImpoFlag7Text);
              ImpoFlag7Text := ImpoFlag7Text+',';
              if pos('JAN,', ImpoFlag7Text)<>0 then begin
                EmsiLinkWriteLine('Woouw, the other end is able of doing JANUS');
              end;
              if pos('HYD,', ImpoFlag7Text)<>0 then begin
                EmsiLinkWriteLine('Terminate will soon also support HydraCom');
              end;
              if pos('ZAP,', ImpoFlag7Text)<>0 then begin
                byte(Arg4) := 10;
              end else begin
                if pos('ZMO,', ImpoFlag7Text)<>0 then begin
                  byte(Arg4) := 6;
                end else begin
                  EmsiLinkWriteLine('Remote does not support ZedZap or Zmodem');
                  PositionWindows;
                  exit;
                end;
              end;
              if pos('HAT,', ImpoFlag7Text)<>0 then begin
                byte(Arg) := 1;
                byte(Arg2) := 1;
                EmsiLinkWriteLine('Remote requested to hold all traffic');
              end;
              if pos('HXT,', ImpoFlag7Text)<>0 then begin
                byte(Arg) := 1;
                EmsiLinkWriteLine('Remote requested to hold compressed mail');
              end;
              if pos('HRQ,', ImpoFlag7Text)<>0 then begin
                byte(Arg2) := 1;
                EmsiLinkWriteLine('Remote requested to hold filerequests');
              end;
              if pos('NRQ,', ImpoFlag7Text)<>0 then begin
                byte(Arg2) := 1;
                EmsiLinkWriteLine('Remote says no requests in this event');
              end;
              EmsiLinkWriteLine('('+GetEmsiLink(125)+') '+GetEmsiLink(125)+' '+GetEmsiLink(125)+' '+GetEmsiLink(125));
            end else begin
              if ImpoFlag7Text='IDENT' then begin
                inc(FileNum19);
                EmsiLinkWriteLine(GetEmsiLink(93));
                EmsiLinkWriteLine(GetEmsiLink(93));
                EmsiLinkWriteLine('Sysop: '+GetEmsiLink(93));
                EmsiLinkWriteLine('Phone: '+GetEmsiLink(93));
                EmsiLinkWriteLine('Baud : '+GetEmsiLink(93));
                EmsiLinkWriteLine('Flags: '+GetEmsiLink(93));
                inc(FileNum19);
                ImpoFlag7Text := UpperString(GetEmsiLink(125));
                if ImpoFlag7Text='TRX#' then begin
                  inc(FileNum19);
                  ImpoFlag7Text := GetEmsiLink(93);
                  unpacktime(DecodeFileTime(ImpoFlag7Text), DateTime(EmsiNum2View));
                  EmsiLinkWriteLine('Transaction time: '+ZeroPad(EmsiNum3, 2)+DialFlag11View+MonthAbbrevBuffer[HostNum]+
  DialFlag11View+
LongStr(EmsiNum2)+' '+ZeroPad(EmsiNum4, 2)+ZoneFlagView+ZeroPad(EmsiNum5, 2)+ZoneFlagView+ZeroPad(EmsiNum6, 2));
                  if (byte(Arg3)<>0) and ((Slot95[word(Arg5)].v)<>0) then begin
                    gettime(Num15, Num16, Num17, Num18);                { Read the system clock. }
                    getdate(CallNum, CallNum2, StarNum2, PhonNum4);
                    if (EmsiNum2<>CallNum) or (HostNum<>CallNum2) or (EmsiNum3<>StarNum2) or (EmsiNum4<>Num15) or (
EmsiNum5<>Num16) or (EmsiNum6<>Num17) then begin
                      longint(Arg8) := ElapsedSecs(1);
                      setdate(EmsiNum2, HostNum, EmsiNum3);
                      settime(EmsiNum4, EmsiNum5, EmsiNum6, 0);
                      if ElapsedSecs(1)<longint(Arg8) then begin
                        longint(Arg8) := (ElapsedSecs(1) * (-1)) + longint(Arg8);
                      end else begin
                        longint(Arg8) := (ElapsedSecs(1) - longint(Arg8)) * (-1);
                      end;
                      EmsiLinkWriteLine('Time syncronized with Boss');
                    end;
                  end;
                end else begin
                  EmsiLinkWriteLine('No transaction number presented');
                end;
              end;
            end;
          end;
          RunEmsiLink := 1;
        end;
      end;
    end;
  end;
end;
end.
