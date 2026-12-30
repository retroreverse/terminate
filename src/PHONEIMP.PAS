{ Phonebook import / export. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit PhoneImp;
interface
uses TTypes;
procedure PhoneImpClearBuffer(var Arg);
procedure RunPhoneImp;
implementation
uses Dos, Overlay, TermCnst, TermVars, Config, TermHelp, Dialogs, TermUI, TermUtil, TermEng, WinPick, KeyInput, Windows,
  StrUtil, Calendar, OpCrt;
type
  TBlock39=record case byte of 0: (p: array[0..56] of byte; v: longint) end; PField=^TBlock39;
  TDataFields=record case byte of 0: (p: array[0..60] of byte; v: byte) end; PField2=^TDataFields;
  TDataFields2=record case byte of 0: (p: array[0..61] of byte; v: byte) end; PField3=^TDataFields2;
  TDataFields3=record case byte of 0: (p: array[0..62] of byte; v: byte) end; PField4=^TDataFields3;
  TBlock40=record case byte of 0: (p: array[0..63] of byte; v: byte) end; PField5=^TBlock40;
  TBlock41=record case byte of 0: (p: array[0..64] of byte; v: byte) end; PField6=^TBlock41;
  TBlock49=record case byte of 0: (p: array[0..72] of byte; v: byte) end; PField7=^TBlock49;
  TBlock65=record case byte of 0: (p: array[0..100] of byte; v: word) end; PField8=^TBlock65;
  TDataFields4=record case byte of 0: (p: array[0..187] of byte; v: byte) end; PField9=^TDataFields4;
  TDataFields5=record case byte of 0: (p: array[0..188] of byte; v: byte) end; PField10=^TDataFields5;
  TDataFields6=record case byte of 0: (p: array[0..209] of byte; v: TStr8) end; PField11=^TDataFields6;
  TFields=record case byte of 0: (Temp: TStr30); 1: (Buf190: array[0..30] of byte; Temp2: TStr24); 2: (Buf191:
  array[0..75]
of byte; Temp3: TStr24); 3: (Buf192: array[0..56] of byte; Total8: longint); 4: (Buf193: array[0..61] of byte; Val: byte);
  5: (
  Buf194: array[0..62] of byte; Val2: byte); 6: (Buf195: array[0..73] of byte; Val3: byte); 7: (Buf196: array[0..74] of
  byte;
Val4: byte); 8: (Buf197: array[0..104] of byte; Val5: byte) end; PFields=^TFields;
  TFields2=record case byte of 0: (Temp4: TStr30); 1: (Buf198: array[0..30] of byte; Temp5: TStr24); 2: (Buf199:
  array[0..56]
of byte; Total9: longint); 3: (Buf200: array[0..75] of byte; Temp6: TStr24); 4: (Buf201: array[0..60] of byte; Val6:
  byte); 5: (
  Buf202: array[0..61] of byte; Val7: byte); 6: (Buf203: array[0..62] of byte; Val8: byte) end; PFields2=^TFields2;
  TFields3=record case byte of 0: (Temp7: TStr30); 1: (Buf204: array[0..74] of byte; Val9: byte); 2: (Buf205:
  array[0..30] of
byte; Temp8: TStr24); 3: (Buf206: array[0..56] of byte; Total10: longint); 4: (Buf207: array[0..56] of byte; Val10: byte);
  5: (
  Buf208: array[0..105] of byte; Temp9: TStr40); 6: (Buf209: array[0..146] of byte; Temp10: TStr40) end;
  PFields3=^TFields3;
var
  ConfigCharsView: ZSet absolute ConfigChars;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  BaudRatesBuffer: array[0..1] of longint absolute BaudRates;
  HelpBufPtr: pointer absolute HelpBuf;
  PhonFlag18View: TStr30 absolute PhonFlag18;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  DialTotalBuffer2: array[0..1] of pointer absolute DialTotal;
  Slot26: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf5;
  UserBuf5Buffer: array[0..1] of TStr189 absolute UserBuf5;
  Slot43: array[0..1] of record v: TStr30; f: array[1..159] of byte end absolute UserBuf5;
  Slot71: array[0..1] of record v: TStr30; f: array[1..159] of byte end absolute UserBuf6;
  UserBuf7Buffer: array[0..1] of TStr189 absolute UserBuf7;
  Slot72: array[0..1] of record v: TStr24; f: array[1..165] of byte end absolute UserBuf7;
  InfoBuf11View: TStr40 absolute InfoBuf11;
  UserBuf8Buffer: array[0..1] of TStr189 absolute UserBuf8;
  Slot76: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag16;
  Slot77: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag17;
  Slot78: array[0..1] of record v: byte; f: array[1..189] of byte end absolute InfoFlag78;
  InfoFlag78View: TStr40 absolute InfoFlag78;
  Slot79: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag18;
  Slot80: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag19;
  Slot81: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag20;
  Slot82: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag21;
  Slot83: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag22;
  UserBuf9Buffer: array[0..1] of TStr189 absolute UserBuf9;
  Slot44: array[0..1] of record v: word; f: array[1..188] of byte end absolute ImpoBuf;
  Slot21: array[0..1] of record v: TByteArray8; f: array[1..182] of byte end absolute ImpoBuf;
  UserBuf10Buffer: array[0..1] of TStr189 absolute UserBuf10;
  Slot110: array[0..1] of record v: byte; f: array[1..25] of byte end absolute UserBuf15;
  UserArea16Buffer: array[0..1] of TStr25 absolute UserArea16;
  Slot111: array[0..1] of record v: byte; f: array[1..1] of byte end absolute DialFlag16;
  DialFlag16Buffer: array[0..1] of TByteArray2 absolute DialFlag16;
  Slot112: array[0..1] of record v: byte; f: array[1..1] of byte end absolute PhonFlag23;
  PhonFlag23Buffer: array[0..1] of TByteArray2 absolute PhonFlag23;
  ImpoFlag7Text: string absolute ImpoFlag7;
  UIFlag45Text: string absolute UIFlag45;
  PhonNum5View: TByteArray6 absolute PhonNum5;
{ Initialise the work area. }
procedure PhoneImpClearBuffer(var Arg);
begin
  fillchar(Arg, 247, 0);
  TBlock39(Arg).v := ConfTotal5;
  TDataFields(Arg).v := ConfFlag36;
  TDataFields2(Arg).v := ConfFlag34;
  TDataFields3(Arg).v := ConfFlag35;
  TOctetAt75(Arg).v := 1;
  TOctetAt74(Arg).v := 1;
  TBlock49(Arg).v := 1;
  TOctetAt105(Arg).v := KeysFlag17;
  TOctetAt220(Arg).v := InfoFlag20;
  TDataFields4(Arg).v := 1;
  TDataFields5(Arg).v := 1;
  TOctetAt219(Arg).v := 1;
  TBlock65(Arg).v := 0;
  TWordAt103(Arg).v := 1440;
  TDataFields5(Arg).v := 1;
end;
{ Run phone imp. }
procedure RunPhoneImp;
var
  Buf210: array[1..38] of byte;
  Val11: byte;
  Val12: byte absolute Val11;
  Val13: byte;
  Val14: byte absolute Val13;
  Val15: array[1..112] of byte;
  Val16: byte;
  Val17: byte absolute Val16;
  Buf211: byte;
  Buf212: array[1..46] of byte;
  Val18: byte;
  Val19: byte absolute Val18;
  Val20: byte;
  Val21: byte absolute Val20;
  Val22: byte;
  Val23: byte absolute Val22;
  Buf213: array[1..3] of byte;
  Val24: byte absolute Buf213;
  Buf214: array[1..14] of byte;
  Val25: byte;
  Val26: byte absolute Val25;
  Val27: byte;
  Val28: byte absolute Val27;
  Val29: byte;
  Val30: byte absolute Val29;
  Val31: byte;
  Val32: byte absolute Val31;
  Val33: byte;
  Val34: byte absolute Val33;
  Val35: byte;
  Val36: byte absolute Val35;
  Val37: byte;
  Val38: byte absolute Val37;
  Val39: byte;
  Val40: byte absolute Val39;
  Val41: byte;
  Val42: byte absolute Val41;
  Buf215: array[1..5] of byte;
  Val43: byte absolute Buf215;
  Val44: byte;
  Val45: byte absolute Val44;
  Val46: byte;
  Buf216: array[1..6] of byte;
  Val47: byte;
  Val48: byte absolute Val47;
  Val49: byte;
  Val50: byte absolute Val49;
  Val51: byte;
  Val52: byte absolute Val51;
  Val53: byte;
  Val54: byte absolute Val53;
  Val55: byte;
  Val56: byte absolute Val55;
  Val57: byte;
  Val58: byte absolute Val57;
  Val59: byte;
  Val60: byte absolute Val59;
  Val61: byte;
  Val62: byte absolute Val61;
  Val63: byte;
  Val64: byte absolute Val63;
  Val65: byte;
  Val66: byte absolute Val65;
  Val67: byte;
  Val68: byte absolute Val67;
  Val69: byte;
  Val70: byte absolute Val69;
  Val71: byte;
  Val72: byte absolute Val71;
  Val73: byte;
  Val74: byte absolute Val73;
  Buf217: array[1..2] of byte;
  Val75: byte absolute Buf217;
  Buf218: array[1..2] of byte;
  Val76: byte absolute Buf218;
  Val77: byte;
  Val78: byte absolute Val77;
  Val79: byte;
  Val80: byte absolute Val79;
  Val81: byte;
  Val82: byte absolute Val81;
  Val83: byte;
  Val84: byte absolute Val83;
  Val85: byte;
  Val86: byte absolute Val85;
  Val87: byte;
  Val88: byte absolute Val87;
  Val89: byte;
  Val90: byte absolute Val89;
  Val91: byte;
  Val92: byte absolute Val91;
  Val93: byte;
  Val94: byte absolute Val93;
  Val95: byte;
  Val96: byte absolute Val95;
  Val97: byte;
  Val98: byte absolute Val97;
  Val99: byte;
  Val100: byte absolute Val99;
  Val101: byte;
  Val102: byte absolute Val101;
  Val103: byte;
  Val104: byte absolute Val103;
  Buf219: array[1..8] of byte;
  Val105: byte;
  Val106: byte absolute Val105;
  Val107: byte;
  Val108: byte absolute Val107;
  Buf220: array[1..2] of byte;
  Val109: byte absolute Buf220;
  Buf221: array[1..20] of byte;
  Val110: byte;
  Val111: byte absolute Val110;
  Val112: byte;
  Val113: byte absolute Val112;
  Buf222: array[1..6] of byte;
  Buf223: array[0..1] of byte absolute Buf222;
  Val114: byte absolute Buf222;
  Buf224: array[1..2] of byte;
  Num6: word absolute Buf224;
  { Read the next block. }
  procedure PhoneImpReadBlockDirectory;
  begin
    ImpoFlag7Text := 'TELIX.FON';
    if (ShowTermUtil3(ImpoFlag7Text, ' Enter Telix phone directory filename ', 0)<>0) and (RunTermUI5(ImpoFlag7Text, 80,
  1, 1)<>0)
then begin
      assign(ImpoArea5, ImpoFlag7Text);
      reset(ImpoArea5, 1);
      if ioresult=0 then begin
        blockread(ImpoArea5, Val114, 64);
        Num6 := (Val111 * 256) + Val113;
        if Num6>(500 - PhonPosn) then begin
          Num6 := 500 - PhonPosn;
          ShowErrorMessage('Phonebook is full, not all will be imported', 1);
        end;
        for SetuNum5 := 1 to Num6 do begin
          inc(PhonPosn);
          getmem(DialTotalBuffer2[PhonPosn], 249);
          PWordAt02(DialTotalBuffer[PhonPosn])^ := 0;
          PhoneImpClearBuffer(POctetAt2(DialTotalBuffer[PhonPosn])^.v);
          blockread(ImpoArea5, Val114, 86);
          if ioresult=0 then begin
            FileNum19 := 0;
            ImpoFlag7 := 0;
            while (Buf223[FileNum19]<>0) and (FileNum19<25) do begin
              ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
              inc(FileNum19);
            end;
            PText30At2(DialTotalBuffer[PhonPosn])^.v := ImpoFlag7Text;
            FileNum19 := 25;
            ImpoFlag7 := 0;
            while (Buf223[FileNum19]<>0) and (FileNum19<42) do begin
              ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
              inc(FileNum19);
            end;
            PText24At33(DialTotalBuffer[PhonPosn])^.v := ImpoFlag7Text;
            FileNum19 := 72;
            ImpoFlag7 := 0;
            while (FileNum19<86) and (Buf223[FileNum19]<>0) do begin
              ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
              inc(FileNum19);
            end;
            PText24At78(DialTotalBuffer[PhonPosn])^.v := TrimRight(ImpoFlag7Text);
            POctetAt77(DialTotalBuffer[PhonPosn])^.v := Val48;
            PField5(DialTotalBuffer[PhonPosn])^.v := Val96;
            PField6(DialTotalBuffer[PhonPosn])^.v := Val94;
            if Val74 in [48..57] then begin
              PhonFlag40 := word(LeadingNumber(chr(Val74)+chr(Val72)));
              KeysFlag20 := word(LeadingNumber(chr(Val70)+chr(Val68)));
              PhonNum7 := KeysFlag20;
              PhonNum6 := PhonFlag40;
              PhonNum5 := LeadingNumber(chr(Val66)+chr(Val64));
              if PhonFlag40>90 then begin
                PhonNum7 := PhonNum5;
                PhonNum5 := LeadingNumber(chr(Val74)+chr(Val72));
                PhonNum6 := KeysFlag20;
              end else begin
                if PhonFlag40>12 then begin
                  PhonNum7 := PhonFlag40;
                  PhonNum6 := KeysFlag20;
                end else begin
                  if KeysFlag20>12 then begin
                    PhonNum7 := KeysFlag20;
                    PhonNum6 := PhonFlag40;
                  end;
                end;
              end;
              PWordAt223(DialTotalBuffer[PhonPosn])^.v := DateToDays(PhonNum5View);
              if (PWordAt223(DialTotalBuffer[PhonPosn])^.v)>=UtilNum3 then begin
                PWordAt223(DialTotalBuffer[PhonPosn])^.v := 0;
              end;
            end;
            PWordAt227(DialTotalBuffer[PhonPosn])^.v := Val62 + (Val60 * 256);
            if Val98=0 then begin
              PField4(DialTotalBuffer[PhonPosn])^.v := 78;
            end else begin
              if Val98=1 then begin
                PField4(DialTotalBuffer[PhonPosn])^.v := 69;
              end else begin
                if Val98=2 then begin
                  PField4(DialTotalBuffer[PhonPosn])^.v := 79;
                end;
              end;
            end;
            case Val100 of
              0: begin
                PLongAt59(DialTotalBuffer[PhonPosn])^.v := 300;
              end;
              1: begin
                PLongAt59(DialTotalBuffer[PhonPosn])^.v := 1200;
              end;
              2: begin
                PLongAt59(DialTotalBuffer[PhonPosn])^.v := 2400;
              end;
              3: begin
                PLongAt59(DialTotalBuffer[PhonPosn])^.v := 4800;
              end;
              4: begin
                PLongAt59(DialTotalBuffer[PhonPosn])^.v := 9600;
              end;
              5: begin
                PLongAt59(DialTotalBuffer[PhonPosn])^.v := 19200;
              end;
              6: begin
                PLongAt59(DialTotalBuffer[PhonPosn])^.v := 38400;
              end;
              7: begin
                PLongAt59(DialTotalBuffer[PhonPosn])^.v := 57600;
              end;
              8: begin
                PLongAt59(DialTotalBuffer[PhonPosn])^.v := 115200;
              end;
            end;
          end;
        end;
        close(ImpoArea5);
        FidoNum3 := ioresult;
        ShowErrorMessage('Imported '+LongStr(Num6)+' entries', 1);
        TimeTermUtil4('Remember Telix has a bug with the date-format', 40, 1);
      end else begin
        ShowErrorMessage('File not found', 1);
      end;
    end;
  end;
  { Read the next block. }
  procedure PhoneImpReadBlockDirectory2;
  begin
    ImpoFlag7Text := 'QMODEM.FON';
    if (ShowTermUtil3(ImpoFlag7Text, ' Enter Qmodem 4.3x phone directory filename ', 0)<>0) and (RunTermUI5(ImpoFlag7Text,
  80, 1,
1)<>0) then begin
      assign(ImpoArea5, ImpoFlag7Text);
      reset(ImpoArea5, 1);
      if ioresult=0 then begin
        Num6 := 200;
        if Num6>(500 - PhonPosn) then begin
          Num6 := 500 - PhonPosn;
        end;
        PhonNum3 := 0;
        for SetuNum5 := 1 to Num6 do begin
          blockread(ImpoArea5, Val114, 118);
          if (Val114<>0) or (Val108<>0) then begin
            inc(PhonPosn);
            getmem(DialTotalBuffer2[PhonPosn], 249);
            PWordAt02(DialTotalBuffer[PhonPosn])^ := 0;
            PhoneImpClearBuffer(POctetAt2(DialTotalBuffer[PhonPosn])^.v);
            inc(PhonNum3);
            for FileNum19 := 1 to Val114 do begin
              PText30At2(DialTotalBuffer[PhonPosn])^.v := PText255At2(DialTotalBuffer[PhonPosn])^.v+chr(
  Buf223[FileNum19]);
            end;
            for FileNum19 := 31 to word(Val108) + 30 do begin
              PText24At33(DialTotalBuffer[PhonPosn])^.v := PText255At33(DialTotalBuffer[PhonPosn])^.v+chr(
  Buf223[FileNum19]);
            end;
            PField5(DialTotalBuffer[PhonPosn])^.v := Val80;
            PField6(DialTotalBuffer[PhonPosn])^.v := Val76;
            if Val75 in [77, 83] then begin
              PField4(DialTotalBuffer[PhonPosn])^.v := 78;
            end else begin
              PField4(DialTotalBuffer[PhonPosn])^.v := Val75;
            end;
            for FileNum19 := 88 to word(Val38) + 87 do begin
              PText24At78(DialTotalBuffer[PhonPosn])^.v := PText255At78(DialTotalBuffer[PhonPosn])^.v+chr(
  Buf223[FileNum19]);
            end;
            PWordAt227(DialTotalBuffer[PhonPosn])^.v := Val45 + (Val43 * 256);
            CallTotal3 := Val21;
            CallTotal3 := CallTotal3 * 256;
            CallTotal3 := (Val19 * 65536) + CallTotal3;
            PLongAt59(DialTotalBuffer[PhonPosn])^.v := Val23 + CallTotal3;
          end;
        end;
        close(ImpoArea5);
        FidoNum3 := ioresult;
        ShowErrorMessage('Imported '+LongStr(PhonNum3)+' entries', 1);
      end else begin
        ShowErrorMessage('File not found', 1);
      end;
    end;
  end;
  { Read the next block. }
  procedure PhoneImpReadBlockDirectory3;
  begin
    ImpoFlag7Text := 'QMODEM.FON';
    if (ShowTermUtil3(ImpoFlag7Text, ' Enter Qmodem 5.0x phone directory filename ', 0)<>0) and (RunTermUI5(ImpoFlag7Text,
  80, 1,
1)<>0) then begin
      assign(ImpoArea5, ImpoFlag7Text);
      reset(ImpoArea5, 1);
      if ioresult=0 then begin
        Num6 := 200;
        if Num6>(500 - PhonPosn) then begin
          Num6 := 500 - PhonPosn;
        end;
        PhonNum3 := 0;
        for SetuNum5 := 1 to Num6 do begin
          blockread(ImpoArea5, Val114, 119);
          if (Val114<>0) or (Val109<>0) then begin
            inc(PhonPosn);
            getmem(DialTotalBuffer2[PhonPosn], 249);
            PWordAt02(DialTotalBuffer[PhonPosn])^ := 0;
            PhoneImpClearBuffer(POctetAt2(DialTotalBuffer[PhonPosn])^.v);
            inc(PhonNum3);
            for FileNum19 := 1 to Val114 do begin
              PText30At2(DialTotalBuffer[PhonPosn])^.v := PText255At2(DialTotalBuffer[PhonPosn])^.v+chr(
  Buf223[FileNum19]);
            end;
            for FileNum19 := 29 to word(Val109) + 28 do begin
              PText24At33(DialTotalBuffer[PhonPosn])^.v := PText255At33(DialTotalBuffer[PhonPosn])^.v+chr(
  Buf223[FileNum19]);
            end;
            PField5(DialTotalBuffer[PhonPosn])^.v := Val56;
            PField6(DialTotalBuffer[PhonPosn])^.v := Val54;
            if Val52 in [77, 83] then begin
              PField4(DialTotalBuffer[PhonPosn])^.v := 78;
            end else begin
              PField4(DialTotalBuffer[PhonPosn])^.v := Val52;
            end;
            for FileNum19 := 49 to word(Val88) + 48 do begin
              PText24At78(DialTotalBuffer[PhonPosn])^.v := PText255At78(DialTotalBuffer[PhonPosn])^.v+chr(
  Buf223[FileNum19]);
            end;
            PWordAt227(DialTotalBuffer[PhonPosn])^.v := Val30 + (Val28 * 256);
            CallTotal3 := Val62;
            CallTotal3 := CallTotal3 * 256;
            CallTotal3 := (Val60 * 65536) + CallTotal3;
            PLongAt59(DialTotalBuffer[PhonPosn])^.v := Val64 + CallTotal3;
          end;
        end;
        close(ImpoArea5);
        FidoNum3 := ioresult;
        ShowErrorMessage('Imported '+LongStr(PhonNum3)+' entries', 1);
      end else begin
        ShowErrorMessage('File not found', 1);
      end;
    end;
  end;
  { Read the next block. }
  procedure PhoneImpReadBlockDirectory4;
  begin
    ImpoFlag7Text := 'QMPRO.FON';
    if (ShowTermUtil3(ImpoFlag7Text, ' Enter Qmodem Pro phone directory filename ', 0)<>0) and (RunTermUI5(ImpoFlag7Text,
  80, 1,
1)<>0) then begin
      assign(ImpoArea5, ImpoFlag7Text);
      reset(ImpoArea5, 1);
      if ioresult=0 then begin
        {$I+}Num6 := filesize(ImpoArea5) div 314; {$I-}
        if Num6>(500 - PhonPosn) then begin
          Num6 := 500 - PhonPosn;
          ShowErrorMessage('Phonebook is full, not all will be imported', 1);
        end;
        PhonNum3 := 0;
        for SetuNum5 := 1 to Num6 do begin
          blockread(ImpoArea5, Val114, 314);
          if SetuNum5>1 then begin
            inc(PhonPosn);
            getmem(DialTotalBuffer2[PhonPosn], 249);
            PWordAt02(DialTotalBuffer[PhonPosn])^ := 0;
            PhoneImpClearBuffer(POctetAt2(DialTotalBuffer[PhonPosn])^.v);
            inc(PhonNum3);
            for FileNum19 := 1 to Val114 do begin
              PText30At2(DialTotalBuffer[PhonPosn])^.v := PText255At2(DialTotalBuffer[PhonPosn])^.v+chr(
  Buf223[FileNum19]);
            end;
            for FileNum19 := 29 to word(Val109) + 28 do begin
              PText24At33(DialTotalBuffer[PhonPosn])^.v := PText255At33(DialTotalBuffer[PhonPosn])^.v+chr(
  Buf223[FileNum19]);
            end;
            ImpoFlag7 := 0;
            for FileNum19 := 49 to word(Val88) + 48 do begin
              ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
            end;
            ImpoFlag7Text := ImpoFlag7Text+' ';
            for FileNum19 := 69 to word(Val54) + 68 do begin
              ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
            end;
            PText40At108(DialTotalBuffer[PhonPosn])^.v := copy(ImpoFlag7Text, 1, 41);
            ImpoFlag7 := 0;
            for FileNum19 := 89 to word(Val36) + 88 do begin
              ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
            end;
            ImpoFlag7Text := ImpoFlag7Text+' ';
            for FileNum19 := 109 to word(Val24) + 108 do begin
              ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
            end;
            PText40At149(DialTotalBuffer[PhonPosn])^.v := copy(ImpoFlag7Text, 1, 41);
            for FileNum19 := 162 to word(Val17) + 161 do begin
              PText24At78(DialTotalBuffer[PhonPosn])^.v := PText255At78(DialTotalBuffer[PhonPosn])^.v+chr(
  Buf223[FileNum19]);
            end;
            PWordAt227(DialTotalBuffer[PhonPosn])^.v := (Val12 * 256) + Val14;
          end;
        end;
        close(ImpoArea5);
        FidoNum3 := ioresult;
        ShowErrorMessage('Imported '+LongStr(PhonNum3)+' entries', 1);
      end else begin
        ShowErrorMessage('File not found', 1);
      end;
    end;
  end;
  { Read the next block. }
  procedure PhoneImpReadBlockDirectory5;
  begin
    ImpoFlag7Text := 'TM.FON';
    if (ShowTermUtil3(ImpoFlag7Text, ' Enter Telemate phone directory filename ', 0)<>0) and (RunTermUI5(ImpoFlag7Text,
  80, 1,
1)<>0) then begin
      assign(ImpoArea5, ImpoFlag7Text);
      reset(ImpoArea5, 1);
      if ioresult=0 then begin
        {$I+}Num6 := filesize(ImpoArea5) div 131; {$I-}
        if Num6>(500 - PhonPosn) then begin
          Num6 := 500 - PhonPosn;
          ShowErrorMessage('Phonebook is full, not all will be imported', 1);
        end;
        PhonNum3 := 0;
        for SetuNum5 := 1 to Num6 do begin
          blockread(ImpoArea5, Val114, 131);
          ImpoFlag7 := 0;
          for FileNum19 := 0 to 29 do begin
            ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
          end;
          ImpoFlag7Text := TrimRight(ImpoFlag7Text);
          if ImpoFlag7Text<>'-' then begin
            inc(PhonPosn);
            getmem(DialTotalBuffer2[PhonPosn], 249);
            PWordAt02(DialTotalBuffer[PhonPosn])^ := 0;
            PhoneImpClearBuffer(POctetAt2(DialTotalBuffer[PhonPosn])^.v);
            inc(PhonNum3);
            PText30At2(DialTotalBuffer[PhonPosn])^.v := ImpoFlag7Text;
            ImpoFlag7 := 0;
            for FileNum19 := 30 to 44 do begin
              ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
            end;
            ImpoFlag7Text := TrimRight(ImpoFlag7Text);
            PText24At78(DialTotalBuffer[PhonPosn])^.v := ImpoFlag7Text;
            ImpoFlag7 := 0;
            for FileNum19 := 64 to 83 do begin
              ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
            end;
            ImpoFlag7Text := TrimRight(ImpoFlag7Text);
            PText24At33(DialTotalBuffer[PhonPosn])^.v := ImpoFlag7Text;
            if Val30 in [77, 83] then begin
              PField4(DialTotalBuffer[PhonPosn])^.v := 78;
            end else begin
              PField4(DialTotalBuffer[PhonPosn])^.v := Val30;
            end;
            PField5(DialTotalBuffer[PhonPosn])^.v := Val28 - 48;
            PField6(DialTotalBuffer[PhonPosn])^.v := Val26 - 48;
            PLongAt59(DialTotalBuffer[PhonPosn])^.v := LeadingNumber(chr(Val42)+chr(Val40)+chr(Val38)+chr(Val36)+chr(
  Val34)+chr(
Val32));
            if (PLongAt59(DialTotalBuffer[PhonPosn])^.v)=0 then begin
              PLongAt59(DialTotalBuffer[PhonPosn])^.v := ConfTotal5;
            end;
          end;
        end;
        close(ImpoArea5);
        FidoNum3 := ioresult;
        ShowErrorMessage('Imported '+LongStr(PhonNum3)+' entries', 1);
      end else begin
        ShowErrorMessage('File not found', 1);
      end;
    end;
  end;
  { Read the next block. }
  procedure PhoneImpReadBlockUser;
  begin
    ImpoFlag7Text := 'TERMPROF.FD';
    if (ShowTermUtil3(ImpoFlag7Text, ' Enter Frontdoor user-profile filename ', 0)<>0) and (RunTermUI5(ImpoFlag7Text, 80,
  1, 1)<>0)
then begin
      assign(ImpoArea5, ImpoFlag7Text);
      reset(ImpoArea5, 1);
      if ioresult=0 then begin
        PhonNum3 := 11;
        while ((Slot26[PhonNum3 - 1].v)=0) and (PhonNum3>2) do begin
          dec(PhonNum3);
        end;
        {$I+}Num6 := (PhonNum3 + (filesize(ImpoArea5) div 94)) - 1; {$I-}
        if Num6>10 then begin
          Num6 := 10;
          ShowErrorMessage('Not all profiles will be imported', 1);
        end;
        for SetuNum5 := PhonNum3 to Num6 do begin
          blockread(ImpoArea5, Val114, 94);
          ImpoFlag7 := 0;
          for FileNum19 := 0 to 28 do begin
            ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
          end;
          ImpoFlag7Text := TrimChars(ImpoFlag7Text, [0]);
          Slot43[SetuNum5].v := ImpoFlag7Text;
          ImpoFlag7 := 0;
          for FileNum19 := 30 to 48 do begin
            ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
          end;
          ImpoFlag7Text := TrimChars(ImpoFlag7Text, [0]);
          Slot71[SetuNum5].v := ImpoFlag7Text;
          ImpoFlag7 := 0;
          for FileNum19 := 50 to 68 do begin
            ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
          end;
          ImpoFlag7Text := TrimChars(ImpoFlag7Text, [0]);
          Slot72[SetuNum5].v := ImpoFlag7Text;
          Slot76[SetuNum5].v := byte((Val50 and 1)=1);
          Slot77[SetuNum5].v := byte((Val50 and 2)=2);
          Slot78[SetuNum5].v := byte((Val50 and 4)=4);
          Slot79[SetuNum5].v := byte((Val50 and 8)=8);
          Slot80[SetuNum5].v := byte((Val50 and 16)=16);
          Slot81[SetuNum5].v := byte((Val50 and 32)=32);
          Slot82[SetuNum5].v := byte((Val50 and 64)=64);
          Slot83[SetuNum5].v := byte((Val50 and 128)=128);
        end;
        close(ImpoArea5);
        FidoNum3 := ioresult;
        ShowErrorMessage('Imported '+LongStr((Num6 - PhonNum3) + 1)+' user-profiles', 1);
      end else begin
        ShowErrorMessage('File not found', 1);
      end;
    end;
  end;
  { Read the next block. }
  procedure PhoneImpReadBlockDirectory6;
  var
    Val115: byte;
    Val116: byte absolute Val115;
    Buf225: byte;
    Val117: byte absolute Buf225;
  begin
    ImpoFlag7Text := 'TERMPHON.FD';
    if (ShowTermUtil3(ImpoFlag7Text, ' Enter Frontdoor phone directory filename ', 0)<>0) and (RunTermUI5(ImpoFlag7Text,
  80, 1,
1)<>0) then begin
      if ConfirmChoice('Version 2.11 or higher ?', 0, 1)<>0 then begin
        Val116 := 2;
      end else begin
        Val116 := 1;
      end;
      if Val116=1 then begin
        Val117 := 90;
      end else begin
        Val117 := 107;
      end;
      assign(ImpoArea5, ImpoFlag7Text);
      reset(ImpoArea5, 1);
      if ioresult=0 then begin
        {$I+}Num6 := filesize(ImpoArea5) div Val117; {$I-}
        if Num6>(500 - PhonPosn) then begin
          Num6 := 500 - PhonPosn;
          ShowErrorMessage('Phonebook is full, not all will be imported', 1);
        end;
        PhonNum3 := 0;
        for SetuNum5 := 1 to Num6 do begin
          blockread(ImpoArea5, Val114, Val117);                         { Read the next block. }
          inc(PhonPosn);
          getmem(DialTotalBuffer2[PhonPosn], 249);
          PWordAt02(DialTotalBuffer[PhonPosn])^ := 0;
          PhoneImpClearBuffer(POctetAt2(DialTotalBuffer[PhonPosn])^.v);
          inc(PhonNum3);
          ImpoFlag7 := 0;
          for FileNum19 := 1 to word(Val114) + 0 do begin
            ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
          end;
          PText30At2(DialTotalBuffer[PhonPosn])^.v := ImpoFlag7Text;
          ImpoFlag7 := 0;
          for FileNum19 := 32 to word(Val106) + 31 do begin
            ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
          end;
          PText24At33(DialTotalBuffer[PhonPosn])^.v := copy(ImpoFlag7Text, 1, 24);
          if Val116=2 then begin
            ImpoFlag7 := 0;
            for FileNum19 := 67 to word(Val58) + 66 do begin
              ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
            end;
            PText24At78(DialTotalBuffer[PhonPosn])^.v := ImpoFlag7Text;
          end;
        end;
        close(ImpoArea5);
        FidoNum3 := ioresult;
        ShowErrorMessage('Imported '+LongStr(PhonNum3)+' entries', 1);
      end else begin
        ShowErrorMessage('File not found', 1);
      end;
    end;
  end;
  { Read the next block. }
  procedure PhoneImpReadBlockDirectory7;
  begin
    ImpoFlag7Text := 'PROCOMM.DIR';
    if (ShowTermUtil3(ImpoFlag7Text, ' Enter Procomm phone directory filename ', 0)<>0) and (RunTermUI5(ImpoFlag7Text, 80,
  1,
1)<>0) then begin
      assign(ImpoArea5, ImpoFlag7Text);
      reset(ImpoArea5, 1);
      if ioresult=0 then begin
        blockread(ImpoArea5, Val114, 150);
        Num6 := 100;
        if Num6>(500 - PhonPosn) then begin
          Num6 := 500 - PhonPosn;
        end;
        PhonNum3 := 0;
        for SetuNum5 := 1 to Num6 do begin
          blockread(ImpoArea5, Val114, 60);
          if Val114<>46 then begin
            inc(PhonPosn);
            getmem(DialTotalBuffer2[PhonPosn], 249);
            PWordAt02(DialTotalBuffer[PhonPosn])^ := 0;
            PhoneImpClearBuffer(POctetAt2(DialTotalBuffer[PhonPosn])^.v);
            inc(PhonNum3);
            FileNum19 := 0;
            ImpoFlag7 := 0;
            while (Buf223[FileNum19]<>0) and (FileNum19<24) do begin
              ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
              inc(FileNum19);
            end;
            PText30At2(DialTotalBuffer[PhonPosn])^.v := ImpoFlag7Text;
            FileNum19 := 25;
            ImpoFlag7 := 0;
            while (Buf223[FileNum19]<>0) and (FileNum19<39) do begin
              ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
              inc(FileNum19);
            end;
            PText24At33(DialTotalBuffer[PhonPosn])^.v := ImpoFlag7Text;
            PField5(DialTotalBuffer[PhonPosn])^.v := Val90 - 48;
            PField6(DialTotalBuffer[PhonPosn])^.v := Val88 - 48;
            PField4(DialTotalBuffer[PhonPosn])^.v := Val92;
            PLongAt59(DialTotalBuffer[PhonPosn])^.v := LeadingNumber(chr(Val104)+chr(Val102)+chr(Val100)+chr(Val98));
          end;
        end;
        close(ImpoArea5);
        FidoNum3 := ioresult;
        ShowErrorMessage('Imported '+LongStr(PhonNum3)+' entries', 1);
      end else begin
        ShowErrorMessage('File not found', 1);
      end;
    end;
  end;
  { Read the next block. }
  procedure PhoneImpReadBlockDirectory8;
  begin
    ImpoFlag7Text := 'PCPLUS.DIR';
    if (ShowTermUtil3(ImpoFlag7Text, ' Enter PCPLUS phone directory filename ', 0)<>0) and (RunTermUI5(ImpoFlag7Text, 80,
  1, 1)<>0)
then begin
      assign(ImpoArea5, ImpoFlag7Text);
      reset(ImpoArea5, 1);
      if ioresult=0 then begin
        blockread(ImpoArea5, Val114, 250);
        Num6 := 200;
        if Num6>(500 - PhonPosn) then begin
          Num6 := 500 - PhonPosn;
          ShowErrorMessage('Phonebook is full, not all will be imported', 1);
        end;
        PhonNum3 := 0;
        for SetuNum5 := 1 to Num6 do begin
          blockread(ImpoArea5, Val114, 74);
          FileNum19 := 0;
          ImpoFlag7 := 0;
          while (Buf223[FileNum19]<>0) and (FileNum19<24) do begin
            ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
            inc(FileNum19);
          end;
          ImpoFlag7Text := TrimRight(ImpoFlag7Text);
          if ImpoFlag7<>0 then begin
            inc(PhonNum3);
            inc(PhonPosn);
            getmem(DialTotalBuffer2[PhonPosn], 249);                    { Allocate the work area. }
            PWordAt02(DialTotalBuffer[PhonPosn])^ := 0;
            PhoneImpClearBuffer(POctetAt2(DialTotalBuffer[PhonPosn])^.v);
            PText30At2(DialTotalBuffer[PhonPosn])^.v := ImpoFlag7Text;
            FileNum19 := 25;
            ImpoFlag7 := 0;
            while (Buf223[FileNum19]<>0) and (FileNum19<45) do begin
              ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
              inc(FileNum19);
            end;
            PText24At33(DialTotalBuffer[PhonPosn])^.v := ImpoFlag7Text;
            PLongAt59(DialTotalBuffer[PhonPosn])^.v := Val92 + (Val90 * 256);
            PField5(DialTotalBuffer[PhonPosn])^.v := Val86;
            PField6(DialTotalBuffer[PhonPosn])^.v := Val84;
            if Val88=0 then begin
              PField4(DialTotalBuffer[PhonPosn])^.v := 78;
            end else begin
              if Val88=1 then begin
                PField4(DialTotalBuffer[PhonPosn])^.v := 69;
              end else begin
                if Val88=2 then begin
                  PField4(DialTotalBuffer[PhonPosn])^.v := 79;
                end else begin
                  if Val88=3 then begin
                    PField4(DialTotalBuffer[PhonPosn])^.v := 77;
                  end else begin
                    if Val88=4 then begin
                      PField4(DialTotalBuffer[PhonPosn])^.v := 83;
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
        close(ImpoArea5);
        FidoNum3 := ioresult;
        ShowErrorMessage('Imported '+LongStr(PhonNum3)+' entries', 1);
      end else begin
        ShowErrorMessage('File not found', 1);
      end;
    end;
  end;
  { Read the next block. }
  procedure PhoneImpReadBlockDirectory9;
  begin
    ImpoFlag7Text := 'PCPLUS.DIR';
    if (ShowTermUtil3(ImpoFlag7Text, ' Enter PCPLUS 2.0x phone directory filename ', 0)<>0) and (RunTermUI5(ImpoFlag7Text,
  80, 1,
1)<>0) then begin
      assign(ImpoArea5, ImpoFlag7Text);
      reset(ImpoArea5, 1);
      if ioresult=0 then begin
        blockread(ImpoArea5, Val114, 250);
        Num6 := 200;
        if Num6>(500 - PhonPosn) then begin
          Num6 := 500 - PhonPosn;
          ShowErrorMessage('Phonebook is full, not all will be imported', 1);
        end;
        PhonNum3 := 0;
        for SetuNum5 := 1 to Num6 do begin
          blockread(ImpoArea5, Val114, 114);
          FileNum19 := 0;
          ImpoFlag7 := 0;
          while (Buf223[FileNum19]<>0) and (FileNum19<24) do begin
            ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
            inc(FileNum19);
          end;
          ImpoFlag7Text := TrimRight(ImpoFlag7Text);
          if ImpoFlag7<>0 then begin
            inc(PhonNum3);
            inc(PhonPosn);
            getmem(DialTotalBuffer2[PhonPosn], 249);                    { Allocate the work area. }
            PWordAt02(DialTotalBuffer[PhonPosn])^ := 0;
            PhoneImpClearBuffer(POctetAt2(DialTotalBuffer[PhonPosn])^.v);
            PText30At2(DialTotalBuffer[PhonPosn])^.v := ImpoFlag7Text;
            FileNum19 := 25;
            ImpoFlag7 := 0;
            while (Buf223[FileNum19]<>0) and (FileNum19<45) do begin
              ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
              inc(FileNum19);
            end;
            PText24At33(DialTotalBuffer[PhonPosn])^.v := ImpoFlag7Text;
            FileNum19 := 75;
            ImpoFlag7 := 0;
            while (Buf223[FileNum19]<>0) and (FileNum19<85) do begin
              ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
              inc(FileNum19);
            end;
            PText24At78(DialTotalBuffer[PhonPosn])^.v := ImpoFlag7Text;
            FileNum19 := 105;
            ImpoFlag7 := 0;
            while (Buf223[FileNum19]<>0) and (FileNum19<113) do begin
              ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
              inc(FileNum19);
            end;
            PField11(DialTotalBuffer[PhonPosn])^.v := ImpoFlag7Text;
            case Val92 of
              0: begin
                PLongAt59(DialTotalBuffer[PhonPosn])^.v := 300;
              end;
              1: begin
                PLongAt59(DialTotalBuffer[PhonPosn])^.v := 1200;
              end;
              2: begin
                PLongAt59(DialTotalBuffer[PhonPosn])^.v := 2400;
              end;
              3: begin
                PLongAt59(DialTotalBuffer[PhonPosn])^.v := 4800;
              end;
              4: begin
                PLongAt59(DialTotalBuffer[PhonPosn])^.v := 9600;
              end;
              5: begin
                PLongAt59(DialTotalBuffer[PhonPosn])^.v := 19200;
              end;
              6: begin
                PLongAt59(DialTotalBuffer[PhonPosn])^.v := 38400;
              end;
              7: begin
                PLongAt59(DialTotalBuffer[PhonPosn])^.v := 57600;
              end;
              8: begin
                PLongAt59(DialTotalBuffer[PhonPosn])^.v := 115200;
              end;
            end;
            PField5(DialTotalBuffer[PhonPosn])^.v := Val86;
            PField6(DialTotalBuffer[PhonPosn])^.v := Val84;
            if Val88=0 then begin
              PField4(DialTotalBuffer[PhonPosn])^.v := 78;
            end else begin
              if Val88=1 then begin
                PField4(DialTotalBuffer[PhonPosn])^.v := 69;
              end else begin
                if Val88=2 then begin
                  PField4(DialTotalBuffer[PhonPosn])^.v := 79;
                end else begin
                  if Val88=3 then begin
                    PField4(DialTotalBuffer[PhonPosn])^.v := 77;
                  end else begin
                    if Val88=4 then begin
                      PField4(DialTotalBuffer[PhonPosn])^.v := 83;
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
        close(ImpoArea5);
        FidoNum3 := ioresult;
        ShowErrorMessage('Imported '+LongStr(PhonNum3)+' entries', 1);
        TimeTermUtil4('Remember your notes from PCPLUS could be copied to phone directory', 40, 1);
      end else begin
        ShowErrorMessage('File not found', 1);
      end;
    end;
  end;
  { Allocate the work area. }
  procedure PhoneImpAllocBufferDirectory;
  var
    Buf226: array[1..50] of byte;
    Val118: byte absolute Buf226;
    Buf210: array[1..2] of byte;
    Val119: byte;
    Val120: byte absolute Val119;
    Val121: byte;
    Val122: byte absolute Val121;
    Buf227: array[1..2] of byte;
    Val123: byte absolute Buf227;
    Val124: byte;
    Val125: byte absolute Val124;
    Val15: byte;
    Buf211: array[1..2] of byte;
    Val126: byte;
    Total11: longint absolute Val126;
    Buf228: array[1..21] of byte;
    Temp11: string absolute Buf228;
    Buf212: array[1..20] of byte;
    Val127: byte;
    Temp12: string absolute Val127;
    Buf229: array[1..31] of byte;
    Val128: byte absolute Buf229;
    Temp13: string absolute Buf229;
    Buf230: array[1..128] of byte;
    Temp14: file absolute Buf230;
    Temp15: FByte absolute Buf230; label Branch;
  begin
    ImpoFlag7Text := 'PHONE.CPF';
    if (ShowTermUtil3(ImpoFlag7Text, ' Enter Communiqu‚ 2.00 phone directory filename ', 0)<>0) and (RunTermUI5(
  ImpoFlag7Text, 80,
1, 1)<>0) then begin
      assign(Temp14, ImpoFlag7Text);
      reset(Temp14, 134);
      if ioresult=0 then begin
        PhonNum3 := 0;
        Branch: ;
        {$I+}if ((byte(eof(Temp14)))=0) and (PhonPosn<500) then begin{$I-}
          read(Temp15, Val128);
          FidoNum3 := ioresult;
          if Val128<>0 then begin
            inc(PhonNum3);
            inc(PhonPosn);
            getmem(DialTotalBuffer2[PhonPosn], 249);                    { Allocate the work area. }
            PWordAt02(DialTotalBuffer[PhonPosn])^ := 0;
            PhoneImpClearBuffer(POctetAt2(DialTotalBuffer[PhonPosn])^.v);
            with PFields(@POctetAt2(DialTotalBuffer[PhonPosn])^.v)^ do begin
              Temp := Temp13;
              Temp2 := Temp12;
              Temp3 := Temp11;
              Total8 := Total11;
              Val := Val125;
              Val2 := Val123;
              Val3 := Val122;
              Val4 := Val120;
              Val5 := Val118 + 1;
            end;
          end;
          goto Branch;
        end;
        close(Temp14);
        FidoNum3 := ioresult;
        ShowErrorMessage('Imported '+LongStr(PhonNum3)+' entries', 1);
      end else begin
        ShowErrorMessage('File not found', 1);
      end;
    end;
  end;
  { Read the next block. }
  procedure PhoneImpReadBlockDirectory10;
  var
    Buf225: array[1..2] of byte;
    Num7: word absolute Buf225;
  begin
    ImpoFlag7Text := 'RC.DBF';
    if (ShowTermUtil3(ImpoFlag7Text, ' Enter RenCom Pro 2.00 phone directory filename ', 0)<>0) and (RunTermUI5(
  ImpoFlag7Text, 80,
1, 1)<>0) then begin
      PhonNum3 := 0;
      assign(ImpoArea5, ImpoFlag7Text);
      reset(ImpoArea5, 1);
      seek(ImpoArea5, 674);
      Num7 := 1;
      while (Num7<>0) and (PhonPosn<500) do begin
        blockread(ImpoArea5, Val114, 155, Num7);
        if Num7<>0 then begin
          FileNum19 := 0;
          ImpoFlag7 := 0;
          while FileNum19<24 do begin
            ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19]);
            inc(FileNum19);
          end;
          ImpoFlag7Text := TrimRight(ImpoFlag7Text);
          if ImpoFlag7<>0 then begin
            inc(PhonNum3);
            inc(PhonPosn);
            getmem(DialTotalBuffer2[PhonPosn], 249);                    { Allocate the work area. }
            PWordAt02(DialTotalBuffer[PhonPosn])^ := 0;
            PhoneImpClearBuffer(POctetAt2(DialTotalBuffer[PhonPosn])^.v);
            with PFields2(@POctetAt2(DialTotalBuffer[PhonPosn])^.v)^ do begin
              Temp4 := ImpoFlag7Text;
              FileNum19 := 0;
              ImpoFlag7 := 0;
              while FileNum19<20 do begin
                ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19 + 25]);
                inc(FileNum19);
              end;
              Temp5 := TrimRight(ImpoFlag7Text);
              FileNum19 := 0;
              ImpoFlag7 := 0;
              while FileNum19<6 do begin
                ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19 + 44]);
                inc(FileNum19);
              end;
              Total9 := LeadingNumber(ImpoFlag7Text);
              FileNum19 := 0;
              ImpoFlag7 := 0;
              while FileNum19<20 do begin
                ImpoFlag7Text := ImpoFlag7Text+chr(Buf223[FileNum19 + 99]);
                inc(FileNum19);
              end;
              Temp6 := TrimRight(ImpoFlag7Text);
              Val6 := Val82;
              Val7 := word(LeadingNumber(chr(Val80)));
              Val8 := word(LeadingNumber(chr(Val78)));
            end;
          end;
        end;
      end;
      close(ImpoArea5);
      ShowErrorMessage('Imported '+LongStr(PhonNum3)+' entries', 1);
    end;
  end;
  { BBSlist settings and help. }
  procedure PhoneImpAllocBufferName;
  begin
    OpenWindow(CentreCol - 36, 7, CentreCol + 36, 19, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32,
  ' Import from definable BBSlist ');
    UserFlag51 := SetuFlag31;
    WriteAt(0, 9, 'Ã'+RepeatChar(196, 71)+'´');
    ProcessWindows(22, 1, 22, 8, 179);
    PutCellChar(22, 0, 209);
    PutCellChar(22, 9, 193);
    UserFlag51 := SetuFlag33;
    WriteAt(2, 1, 'Start converting');
    WriteAt(2, 2, 'Filename');
    WriteAt(2, 3, 'Name     start/stop');
    WriteAt(2, 4, 'Number   start/stop');
    WriteAt(2, 5, 'Baud     start/stop');
    WriteAt(2, 6, 'Comment1 start/stop');
    WriteAt(2, 7, 'Comment2 start/stop');
    WriteAt(2, 8, 'Password start/stop');
    WriteAt(2, 10, 'If start or stop is 0 field will be skipped');
    WriteAt(2, 11, 'A line starts at 1 and ends at 255, both positions will be included');
    ProtFlag40 := 1;
    UIFlag45Text := 'DK-BBS.TXT';
    WriteColourAt(24, 2, SetuFlag34, UIFlag45Text);
    repeat
      UserFlag51 := SetuFlag34;
      for SetuNum5 := 1 to 6 do begin
        WriteAt(26, SetuNum5 + 2, NumberField(Slot111[SetuNum5].v, 3));
        WriteAt(34, SetuNum5 + 2, NumberField(Slot112[SetuNum5].v, 3));
      end;
      SetHelpTopic('PHONEBOO.HLP', '^hBBSlist^n');                      { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(1, 8, ProtFlag40, SetuFlag36, 1, 21, 0);
      if LastKey<>27 then begin
        case ProtFlag40 of
          1: begin
            FileNum19 := 0;
            assign(FidoStream, UIFlag45Text);
            {$I+}settextbuf(FidoStream, UIFlag40, 4096); {$I-}
            reset(FidoStream);
            if ioresult=0 then begin
              {$I+}while ((byte(eof(FidoStream)))=0) and (PhonPosn<500) and (maxavail>8192) do begin{$I-}
                {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
                if ImpoFlag7<>0 then begin
                  inc(FileNum19);
                  inc(PhonPosn);
                  getmem(DialTotalBuffer2[PhonPosn], 249);
                  PWordAt02(DialTotalBuffer[PhonPosn])^ := 0;
                  PhoneImpClearBuffer(POctetAt2(DialTotalBuffer[PhonPosn])^.v);
                  if (PhonFlag24<>0) and (PhonFlag24<>0) then begin
                    PText30At2(DialTotalBuffer[PhonPosn])^.v := TrimRight(copy(ImpoFlag7Text, PhonFlag24, (PhonFlag25 -
  PhonFlag24) + 1));
                  end;
                  if (PhonFlag26<>0) and (PhonFlag26<>0) then begin
                    PText24At33(DialTotalBuffer[PhonPosn])^.v := TrimRight(copy(ImpoFlag7Text, PhonFlag26, (PhonFlag27 -
  PhonFlag26) + 1));
                  end;
                  if (PhonFlag30<>0) and (PhonFlag30<>0) then begin
                    PText40At108(DialTotalBuffer[PhonPosn])^.v := TrimRight(copy(ImpoFlag7Text, PhonFlag30, (PhonFlag31 -
  PhonFlag30) + 1));
                  end;
                  if (PhonFlag32<>0) and (PhonFlag32<>0) then begin
                    PText40At149(DialTotalBuffer[PhonPosn])^.v := TrimRight(copy(ImpoFlag7Text, PhonFlag32, (PhonFlag33 -
  PhonFlag32) + 1));
                  end;
                  if (PhonFlag34<>0) and (PhonFlag34<>0) then begin
                    PText24At78(DialTotalBuffer[PhonPosn])^.v := TrimRight(copy(ImpoFlag7Text, PhonFlag34, (PhonFlag35 -
  PhonFlag34) + 1));
                  end;
                  if (PhonFlag28<>0) and (PhonFlag28<>0) then begin
                    ImpoFlag7Text := copy(ImpoFlag7Text, PhonFlag28, (PhonFlag29 - PhonFlag28) + 1);
                    if pos('12', ImpoFlag7Text)<>0 then begin
                      PLongAt59(DialTotalBuffer[PhonPosn])^.v := 1200;
                    end else begin
                      if pos('24', ImpoFlag7Text)<>0 then begin
                        PLongAt59(DialTotalBuffer[PhonPosn])^.v := 2400;
                      end else begin
                        if pos('48', ImpoFlag7Text)<>0 then begin
                          PLongAt59(DialTotalBuffer[PhonPosn])^.v := 4800;
                        end else begin
                          if pos('96', ImpoFlag7Text)<>0 then begin
                            PLongAt59(DialTotalBuffer[PhonPosn])^.v := 9600;
                          end else begin
                            if pos('14', ImpoFlag7Text)<>0 then begin
                              PLongAt59(DialTotalBuffer[PhonPosn])^.v := 14400;
                            end else begin
                              if pos('16', ImpoFlag7Text)<>0 then begin
                                PLongAt59(DialTotalBuffer[PhonPosn])^.v := 16800;
                              end else begin
                                if pos('19', ImpoFlag7Text)<>0 then begin
                                  PLongAt59(DialTotalBuffer[PhonPosn])^.v := 19200;
                                end;
                              end;
                            end;
                          end;
                        end;
                      end;
                    end;
                    if (PLongAt59(DialTotalBuffer[PhonPosn])^.v)=0 then begin
                      PLongAt59(DialTotalBuffer[PhonPosn])^.v := ConfTotal5;
                    end;
                  end;
                end;
              end;
              close(FidoStream);
              FidoNum3 := ioresult;
              if PhonPosn>=500 then begin
                ShowErrorMessage('Phonebook is full, not all imported', 1);
              end else begin
                ShowErrorMessage('Imported '+LongStr(FileNum19)+' entries', 1);
              end;
              LastKey := 27;
            end else begin
              ShowErrorMessage('File not found', 1);
              LastKey := 0;
            end;
          end;
          2: begin
            UserFlag := 1;
            SetuNum5 := GetTermEng3(24, 2, 46, UIFlag45Text);
            UserFlag := 0;
            if RunTermUI5(UIFlag45Text, 46, 1, 1)<>0 then begin
            end;
            WriteAt(24, 2, PadRight(UIFlag45Text, 46));
          end;
          3..8: begin
            SetuNum5 := DrawWinPick3(26, ProtFlag40, SetuFlag34, SetuFlag35, 3, 255, DialFlag16Buffer[ProtFlag40 - 2]);
            SetuNum5 := DrawWinPick3(34, ProtFlag40, SetuFlag34, SetuFlag35, 3, 255, PhonFlag23Buffer[ProtFlag40 - 2]);
            for SetuNum5 := 1 to 5 do begin
              if Slot111[SetuNum5].v>Slot112[SetuNum5].v then begin
                Slot112[SetuNum5].v := Slot111[SetuNum5].v;
              end;
            end;
            if (PhonFlag25 - PhonFlag24)>29 then begin
              PhonFlag25 := (PhonFlag24 + 31) - 2;
            end;
            if (PhonFlag27 - PhonFlag26)>23 then begin
              PhonFlag27 := (PhonFlag26 + 25) - 2;
            end;
            if (PhonFlag29 - PhonFlag28)>11 then begin
              PhonFlag29 := PhonFlag28 + 10;
            end;
            if (PhonFlag31 - PhonFlag30)>39 then begin
              PhonFlag31 := (PhonFlag30 + 41) - 2;
            end;
            if (PhonFlag33 - PhonFlag32)>39 then begin
              PhonFlag33 := (PhonFlag32 + 41) - 2;
            end;
          end;
        end;
        if ProtFlag40<>1 then begin
          LastKey := 0;
        end;
      end;
    until LastKey=27;
    CloseWindow;
  end;
  { Allocate the work area. }
  procedure PhoneImpAllocBuffer;
  var
    Val115: byte;
    Val116: byte absolute Val115;
    Buf228: array[1..81] of byte;
    Temp16: TStr80 absolute Buf228;
    Buf231: array[1..26] of byte;
    Val129: byte absolute Buf231;
    Temp17: TStr25 absolute Buf231;
  begin
    if PhonPosn<>500 then begin
      inc(PhonPosn);
      getmem(DialTotalBuffer2[PhonPosn], 249);
      PWordAt02(DialTotalBuffer[PhonPosn])^ := 0;
      PhoneImpClearBuffer(POctetAt2(DialTotalBuffer[PhonPosn])^.v);
      with PFields3(@POctetAt2(DialTotalBuffer[PhonPosn])^.v)^ do begin
        Temp7 := copy(ReplaceChars(StrUtilCopyText4(ImpoFlag7Text, 3), [95], 32), 1, 30);
        Temp16 := copy(ReplaceChars(StrUtilCopyText4(ImpoFlag7Text, 6), [95], 32), 1, 25);
        if TermUtilFindText4(Temp16, Val116)<>0 then begin
          delete(Temp16, 1, Slot110[Val116].v);
          Temp16 := UserArea16Buffer[Val116]+Temp16;
        end else begin
          Val9 := 4;
        end;
        Temp8 := copy(Temp16, 1, 25);
        Total10 := LeadingNumber(StrUtilCopyText4(ImpoFlag7Text, 7));
        DispatchConfig(EngFlag40, Val10);
        Temp17 := UtilArea2+':'+UtilArea3+'/'+UtilArea4;
        if UtilArea5<>'0' then begin
          Temp17 := Temp17+'.'+UtilArea5;
        end;
        Temp17 := PadRight(Temp17, 16);
        if Val129>16 then begin
          Temp17 := copy(Temp17, Val129 - 15, 10);
        end;
        UIFlag45Text := Temp17+ReplaceChars(StrUtilCopyText4(ImpoFlag7Text, 5), [95], 32);
        Temp9 := TrimRight(copy(UIFlag45Text, 1, 41));
        UIFlag45Text := ReplaceChars(StrUtilCopyText4(ImpoFlag7Text, 4), [95], 32)+', '+StrUtilCopyText4(ImpoFlag7Text,
  8)+' '+StrUtilCopyText4(
ImpoFlag7Text, 9)+' '+StrUtilCopyText4(ImpoFlag7Text, 10)+' '+StrUtilCopyText4(ImpoFlag7Text, 11)+' '+StrUtilCopyText4(
  ImpoFlag7Text, 12);
        Temp10 := TrimRight(copy(UIFlag45Text, 1, 41));
      end;
    end;
  end;
  { Window for Nodelist import. }
  procedure ShowPhoneImpPhonebook(Temp18: byte);
  begin
    reset(FidoStream);
    OpenWindow(CentreCol - 38, 7, CentreCol + 38, 15, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Nodelist import ');
    UtilArea2 := LongStr(FidoNum2);
    UtilArea3 := '0';
    UtilArea4 := '0';
    UserFlag51 := SetuFlag33;
    PhonNum3 := 0;
    {$I+}while ((byte(eof(FidoStream)))=0) and (PhonPosn<500) and (maxavail>8192) do begin{$I-}
      {$I+}FormatTermUtilHost(Temp18); {$I-}
      if ImpoFlag7<>0 then begin
        inc(PhonNum3);
        PhoneImpAllocBuffer;
        {$I+}writeln(output, copy(ReplaceChars(StrUtilCopyText4(ImpoFlag7Text, 3), [95], 32), 1, 30)); {$I-}
      end;
    end;
    if PhonPosn>=500 then begin
      ShowErrorMessage('Phonebook is full, not all imported', 1);
    end else begin
      ShowErrorMessage('Imported '+LongStr(PhonNum3)+' entries', 1);
    end;
    close(FidoStream);
    FidoNum3 := ioresult;
    CloseWindow;
  end;
  { Save the screen for the dialogue. }
  procedure ShowPhoneImpKey(Temp18: TStr128; Val130: byte; Val131: byte);
  begin
    reset(FidoStream);
    OpenWindow(CentreCol - 38, 7, CentreCol + 38, 10, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32,
  ' Searching, any key to abort ');
    UserFlag51 := SetuFlag33;
    FileFlag34 := FormatTermUtil2(Temp18, Slot44[FidoFlag13].v);
    WriteAt(2, 1, 'Searching for: '+Temp18);
    WriteAt(2, 2, 'Reading line :         Found :');
    FidoFlag23 := 0;
    CallTotal3 := 0;
    LastKey := 0;
    PhonNum3 := 0;
    {$I+}while ((byte(eof(FidoStream)))=0) and ((FidoFlag23=0) or (Val130<>0)) and (LastKey=0) and (PhonPosn<500) and (
maxavail>8192) do begin{$I-}
      {$I+}if (CallTotal3 mod 100)=0 then begin{$I-}
        WriteAt(16, 2, NumberField(CallTotal3, 7));
        WriteAt(32, 2, NumberField(PhonNum3, 5));
        if KeyReady<>0 then begin
          LastKey := ReadKeyCode;
        end;
      end;
      FormatTermUtilHost(Val131);
      if FileFlag34<>0 then begin
        if GetTermUtil5<>0 then begin
          inc(PhonNum3);
          FidoFlag23 := 1;
          PhoneImpAllocBuffer;
        end;
      end else begin
        if (ImpoFlag7<>0) and ((pos(Temp18, UpperString(ImpoFlag7Text)))<>0) then begin
          inc(PhonNum3);
          FidoFlag23 := 1;
          PhoneImpAllocBuffer;
        end;
      end;
    end;
    close(FidoStream);
    FidoNum3 := ioresult;
    if FidoFlag23<>0 then begin
      if Val130=0 then begin
        ShowErrorMessage('Found '+copy(ReplaceChars(StrUtilCopyText4(ImpoFlag7Text, 3), [95], 32), 1, 30), 1);
      end else begin
        ShowErrorMessage('Imported '+LongStr(PhonNum3)+' entries', 1);
      end;
    end else begin
      ShowErrorMessage('Could not find anything', 1);
    end;
    CloseWindow;
  end;
  { Check the file operation. }
  procedure PhoneImpAssignFilePrinter;
  begin
    ImpoFlag7Text := 'PROFILES.TXT';
    if ShowTermUtil3(ImpoFlag7Text, ' Export to file or PRN for printer ', 0)<>0 then begin
      assign(FidoStream, ImpoFlag7Text);
      rewrite(FidoStream);
      if ioresult=0 then begin
        ShowTermUtil('Exporting');
        {$I+}writeln(FidoStream, CentreText(' This list has been exported from Terminate version '+UtilArea, 40)); {$I-}
        {$I+}writeln(FidoStream, RepeatChar(CallFlag2, 79)+#13#10); {$I-}
        {$I+}writeln(FidoStream, 'Location  : '+InfoBuf11View); {$I-}
        {$I+}writeln(FidoStream, 'Phone #   : '+InfoFlag78View+#13#10); {$I-}
        {$I+}writeln(FidoStream, RepeatChar(CallFlag2, 79)+#13#10); {$I-}
        for FileNum19 := 1 to 10 do begin
          {$I+}writeln(FidoStream, 'Profile   : ', FileNum19, #13#10); {$I-}
          {$I+}writeln(FidoStream, 'Name      : '+UserBuf5Buffer[FileNum19]); {$I-}
          {$I+}writeln(FidoStream, 'Password  : '+UserBuf7Buffer[FileNum19]); {$I-}
          {$I+}writeln(FidoStream, 'Prg.Pwd   : '+UserBuf8Buffer[FileNum19]); {$I-}
          {$I+}writeln(FidoStream, 'Address   : '+FormatTermUtil3(Slot21[FileNum19].v)); {$I-}
          {$I+}writeln(FidoStream, 'Comment   : '+UserBuf9Buffer[FileNum19]); {$I-}
          {$I+}writeln(FidoStream, 'Callback  : '+UserBuf10Buffer[FileNum19]+#13#10); {$I-}
          {$I+}writeln(FidoStream, RepeatChar(CallFlag2, 79)+#13#10); {$I-}
        end;
        {$I+}writeln(FidoStream); {$I-}
        close(FidoStream);
        FidoNum3 := ioresult;
        CloseWindow;
      end;
    end;
  end;
  { Allocate the work area. }
  procedure PhoneImpAllocBufferName2;
  begin
    ImpoFlag7Text := PhonArea4+'.TXT';
    if (ShowTermUtil3(ImpoFlag7Text, ' Enter name of Terminate commafile ', 0)<>0) and (RunTermUI5(ImpoFlag7Text, 80, 1,
  1)<>0)
then begin
      assign(FidoStream, ImpoFlag7Text);
      reset(FidoStream);
      if ioresult=0 then begin
        {$I+}while ((byte(eof(FidoStream)))=0) and (PhonPosn<500) and (maxavail>8192) do begin{$I-}
          {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
          if (ImpoFlag7<>0) and (not (FidoFlag24 in [37, 59])) then begin
            inc(PhonPosn);
            getmem(DialTotalBuffer2[PhonPosn], 249);
            PWordAt02(DialTotalBuffer[PhonPosn])^ := 0;
            PhoneImpClearBuffer(POctetAt2(DialTotalBuffer[PhonPosn])^.v);
            StrUtilCopyText(PText30At2(DialTotalBuffer[PhonPosn])^.v, StrUtilCopyText5(ImpoFlag7Text, 1), 30);
            StrUtilCopyText(PText24At33(DialTotalBuffer[PhonPosn])^.v, StrUtilCopyText5(ImpoFlag7Text, 2), 25);
            StrUtilCopyText(PText24At78(DialTotalBuffer[PhonPosn])^.v, StrUtilCopyText5(ImpoFlag7Text, 5), 24);
            StrUtilCopyText(PText40At108(DialTotalBuffer[PhonPosn])^.v, StrUtilCopyText5(ImpoFlag7Text, 6), 40);
            StrUtilCopyText(PText40At149(DialTotalBuffer[PhonPosn])^.v, StrUtilCopyText5(ImpoFlag7Text, 7), 40);
            PLongAt59(DialTotalBuffer[PhonPosn])^.v := LeadingNumber(StrUtilCopyText5(ImpoFlag7Text, 3));
            FidoFlag23 := 1;
            for FileNum19 := 1 to 16 do begin
              if (PLongAt59(DialTotalBuffer[PhonPosn])^.v)=BaudRatesBuffer[FileNum19] then begin
                FidoFlag23 := 0;
              end;
            end;
            if FidoFlag23<>0 then begin
              PLongAt59(DialTotalBuffer[PhonPosn])^.v := ConfTotal5;
            end;
            UIFlag45Text := StrUtilCopyText5(ImpoFlag7Text, 4);
            PField5(DialTotalBuffer[PhonPosn])^.v := word(LeadingNumber(chr(FidoFlag25)));
            if not ((PField5(DialTotalBuffer[PhonPosn])^.v) in [5..8]) then begin
              PField5(DialTotalBuffer[PhonPosn])^.v := ConfFlag34;
            end;
            PField4(DialTotalBuffer[PhonPosn])^.v := PhonFlag41;
            if not ((PField4(DialTotalBuffer[PhonPosn])^.v) in [69, 77..79, 83]) then begin
              PField4(DialTotalBuffer[PhonPosn])^.v := ConfFlag36;
            end;
            PField6(DialTotalBuffer[PhonPosn])^.v := word(LeadingNumber(chr(PhonFlag42)));
            if not ((PField6(DialTotalBuffer[PhonPosn])^.v) in [1..2]) then begin
              PField6(DialTotalBuffer[PhonPosn])^.v := ConfFlag35;
            end;
          end;
        end;
        close(FidoStream);
        FidoNum3 := ioresult;
      end;
    end;
  end;
  { Check the file operation. }
  procedure PhoneImpAssignFilePrinter2;
  begin
    ImpoFlag7Text := PhonArea4+'.TXT';
    if ShowTermUtil3(ImpoFlag7Text, ' Export to file or PRN for printer ', 0)<>0 then begin
      assign(FidoStream, ImpoFlag7Text);
      rewrite(FidoStream);
      if ioresult=0 then begin
        ShowTermUtil('Exporting');
        {$I+}writeln(FidoStream, '; Commafile exported by Terminate'); {$I-}
        {$I+}writeln(FidoStream, '; Format: "Name","Number","Baud","COM","Password","Comment 1",Comment 2"'#13#10); {$I-}
        for FileNum19 := 1 to PhonPosn do begin
          {$I+}writeln(FidoStream, '"'+PText255At2(DialTotalBuffer[FileNum19])^.v+'","'+PText255At33(
  DialTotalBuffer[FileNum19])^.v+'","'+
LongStr(PLongAt59(DialTotalBuffer[FileNum19])^.v)+'","'+LongStr(PField5(DialTotalBuffer[FileNum19])^.v)+chr(PField4(
DialTotalBuffer[FileNum19])^.v)+LongStr(PField6(DialTotalBuffer[FileNum19])^.v)+'","'+PText255At78(
  DialTotalBuffer[FileNum19])^.v+'","'+
PText255At108(DialTotalBuffer[FileNum19])^.v+'","'+PText255At149(DialTotalBuffer[FileNum19])^.v+'"'); {$I-}
        end;
        {$I+}writeln(FidoStream); {$I-}
        close(FidoStream);
        FidoNum3 := ioresult;
        CloseWindow;
      end;
    end;
  end;
  { Window for Import/Export menu. }
  procedure PhoneImpAssignFilePhonebook;
  var
    Buf225: array[1..2] of byte;
    Num7: word absolute Buf225;
    Buf232: array[1..2] of byte;
    Num8: word absolute Buf232;
    Val132: byte;
    Val133: byte absolute Val132;
  begin
    ImpoFlag7Text := '1';
    if ShowTermUtil2(ImpoFlag7Text, 'First entry', 12, ConfigCharsView)<>13 then begin
      exit;
    end;
    Num7 := LeadingNumber(ImpoFlag7Text);
    ImpoFlag7Text := LongStr(PhonPosn);
    if ShowTermUtil2(ImpoFlag7Text, 'Last entry', 12, ConfigCharsView)<>13 then begin
      exit;
    end;
    Num8 := LeadingNumber(ImpoFlag7Text);
    Val133 := ConfirmChoice('Only tagged entries ?', 0, 0);
    FileNum19 := ShowDialogs('Export phonebook', 'Textfile', 'Printer (PRN)', 3, 1);
    if FileNum19<3 then begin
      if FileNum19=1 then begin
        ImpoFlag7Text := PhonArea4+'.LST';
      end else begin
        ImpoFlag7Text := 'PRN';
      end;
      if (FileNum19=2) or ((FileNum19=1) and (ShowTermUtil3(ImpoFlag7Text, ' Export to file or PRN for printer ', 0)<>0))
  then
begin
        SetuNum5 := ShowDialogs('Limit export', 'All information', 'Max 80 chars', 3, 1);
        if SetuNum5<>3 then begin
          assign(FidoStream, ImpoFlag7Text);
          rewrite(FidoStream);
          if ioresult=0 then begin
            if FileNum19=1 then begin
              ShowTermUtil('Exporting');
            end else begin
              ShowTermUtil('Printing');
            end;
            writeln(FidoStream, CentreText(' This list has been exported from Terminate version '+UtilArea, 40));
            writeln(FidoStream, #13#10+CentreText(PhonFlag18View, 40)+#13#10);
            for FileNum19 := Num7 to Num8 do begin
              if (Val133=0) or ((Val133<>0) and ((PWordAt02(DialTotalBuffer[FileNum19])^)<>0)) then begin
                if SetuNum5=1 then begin
                  writeln(FidoStream, TrimRight(PadRight(PText255At2(DialTotalBuffer[FileNum19])^.v, 31)+' '+PadRight(
  PText255At33(
DialTotalBuffer[FileNum19])^.v, 25)+' '+PadRight(LongStr(PLongAt59(DialTotalBuffer[FileNum19])^.v), 7)+' '+PadRight(
  PText255At108(
DialTotalBuffer[FileNum19])^.v, 41)+' '+PadRight(PText255At149(DialTotalBuffer[FileNum19])^.v, 41)+PText255At78(
  DialTotalBuffer[FileNum19])^.v));
                end else begin
                  writeln(FidoStream, TrimRight(PadRight(copy(PText255At2(DialTotalBuffer[FileNum19])^.v, 1, 20), 21)+
  PadRight(
PText255At33(DialTotalBuffer[FileNum19])^.v, 26)+PadRight(LongStr(PLongAt59(DialTotalBuffer[FileNum19])^.v), 7)+' '+
  PText255At78(
DialTotalBuffer[FileNum19])^.v));
                end;
              end;
            end;
            writeln(FidoStream);
            writeln(FidoStream, CentreText('Exported '+LongStr(PhonPosn)+' entries', 40));
            close(FidoStream);
            FidoNum3 := ioresult;
            CloseWindow;
            if FidoNum3<>0 then begin
              ShowErrorMessage(FormatDialogsError(FidoNum3), 1);
            end;
          end;
        end;
      end;
    end;
  end;
begin
  OpenWindow(ScreenCols - 45, 2, ScreenCols - 2, 23, SetuFlag31, SetuFlag33, 3, 2, SetuFlag32, ' Import/Export menu ');
  UserFlag51 := SetuFlag33;
  WriteAt(2, 1, 'Import ³ Telix phonebook       3.1x/3.2x');
  WriteAt(2, 2, 'Import ³ Qmodem phonebook           4.3x');
  WriteAt(2, 3, 'Import ³ Qmodem phonebook           5.0x');
  WriteAt(2, 4, 'Import ³ Qmodem Pro phonebook  1.00/1.5x');
  WriteAt(2, 5, 'Import ³ TeleMate phonebook    3.10/4.00');
  WriteAt(2, 6, 'Import ³ FrontDoor user-profiles    2.xx');
  WriteAt(2, 7, 'Import ³ FrontDoor phonebook        2.xx');
  WriteAt(2, 8, 'Import ³ Procomm phonebook         2.4.x');
  WriteAt(2, 9, 'Import ³ PCPLUS phonebook           1.00');
  WriteAt(2, 10, 'Import ³ PCPLUS phonebook           2.0x');
  WriteAt(2, 11, 'Import ³ Procomm+ for Windows       1.00');
  WriteAt(2, 12, 'Import ³ Communiqu‚                 2.10');
  WriteAt(2, 13, 'Import ³ RenCom Pro                 2.00');
  WriteAt(2, 14, 'Import ³ Definable BBSlist');
  WriteAt(2, 15, 'Import ³ Nodelist segment');
  WriteAt(2, 16, 'Import ³ Find/import nodes from nodelist');
  WriteAt(2, 17, 'Import ³ Commafile');
  WriteAt(2, 18, 'Export ³ Commafile');
  WriteAt(2, 19, 'Export ³ Phonebook to printer/textfile');
  WriteAt(2, 20, 'Export ³ Userprofiles to textfile');
  WriteAt(9, 0, chr(UserFlag3));
  WriteAt(9, 21, chr(UserFlag4));
  ColourRect(9, 0, 9, 21, SetuFlag31);
  SetHelpTopic('PHONEBOO.HLP', '^bI^n');                                { Select help for this screen. }
  repeat
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, 20, PhonFlag38, SetuFlag36, 1, 8, 0);
    if LastKey<>27 then begin
      if (PhonFlag38<=10) and (PhonPosn>=500) then begin
        ShowErrorMessage('Phonebook is full', 1);
      end else begin
        case PhonFlag38 of
          1: begin
            PhoneImpReadBlockDirectory;
          end;
          2: begin
            PhoneImpReadBlockDirectory2;
          end;
          3: begin
            PhoneImpReadBlockDirectory3;
          end;
          4: begin
            PhoneImpReadBlockDirectory4;
          end;
          5: begin
            PhoneImpReadBlockDirectory5;
          end;
          6: begin
            PhoneImpReadBlockUser;
          end;
          7: begin
            PhoneImpReadBlockDirectory6;
          end;
          8: begin
            PhoneImpReadBlockDirectory7;
          end;
          9: begin
            PhoneImpReadBlockDirectory8;
          end;
          10: begin
            PhoneImpReadBlockDirectory9;
          end;
          11: begin
            OpenWindow(CentreCol - 36, 7, CentreCol + 36, 19, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32,
  ' Procomm Plus for Windows 1.00 ');
            WriteAt(2, 2, 'In Windows 3.1 you must install Generic / Text Only as a printer.');
            WriteAt(2, 3, 'Start Procomm+ for Windows. Open the phonebook.');
            WriteAt(2, 4, 'Choose File / Print (Ctrl-L).');
            WriteAt(2, 5, 'Choose Print to file, Choose Generic / Text only as printer (Setup).');
            WriteAt(2, 6, 'Press OK, Enter a filename (EXPORT.DIR).');
            WriteAt(2, 7, 'Start Terminate and press Alt-D,I,Import defineable BBS-list');
            WriteAt(2, 8, 'Enter values, Name 1,26  Number 27,51  Baud 53,58');
            WriteAt(2, 9, 'The passwords are not exported by Procomm. Sorry but it would take');
            WriteAt(2, 10, 'to long guessing the structure. Please send any sourcecodes you have.');
            LastKey := ReadKeyCode;
            ScanWinPick2;
            CloseWindow;
          end;
          12: begin
            PhoneImpAllocBufferDirectory;
          end;
          13: begin
            PhoneImpReadBlockDirectory10;
          end;
          14: begin
            PhoneImpAllocBufferName;
          end;
          15: begin
            ImpoFlag7Text := TermUtilFindFile2(1);
            WinPickCopyText(TermUtilFindFile2(3));
            WinPickCopyText(TermUtilFindFile2(2));
            if ((ShowTermUtil3(ImpoFlag7Text, ' Enter filename of nodelist segment ('#24') ', 0))<>0) and (RunTermUI5(
ImpoFlag7Text, 45, 1, 1)<>0) then begin
              assign(FidoStream, ImpoFlag7Text);
              {$I+}settextbuf(FidoStream, UIFlag40, 4096); {$I-}
              reset(FidoStream);
              if ioresult=0 then begin
                close(FidoStream);
                FidoNum3 := ioresult;
                ShowPhoneImpPhonebook(ConfirmChoice('Skip mailonly systems ?', 0, 0));
              end;
            end;
            LastKey := 0;
          end;
          16: begin
            ImpoFlag7Text := TermUtilFindFile2(1);
            WinPickCopyText(TermUtilFindFile2(3));
            WinPickCopyText(TermUtilFindFile2(2));
            if ((ShowTermUtil3(ImpoFlag7Text, ' Enter filename of nodelist ('#24') ', 0))<>0) and (RunTermUI5(
  ImpoFlag7Text, 45, 1,
1)<>0) then begin
              assign(FidoStream, ImpoFlag7Text);
              {$I+}settextbuf(FidoStream, UIFlag40, 4096); {$I-}
              reset(FidoStream);
              if ioresult=0 then begin
                close(FidoStream);
                FidoNum3 := ioresult;
                ImpoFlag7 := 0;
                if (ShowTermUtil3(ImpoFlag7Text, ' Search for ? (String or nodenumber) ', 0))<>0 then begin
                  ShowPhoneImpKey(ImpoFlag7Text, byte(ConfirmChoice('Only import first found ?', 0, 0)=0), ConfirmChoice(
'Skip mailonly systems ?', 0, 0));
                end;
              end;
            end;
            LastKey := 0;
          end;
          17: begin
            PhoneImpAllocBufferName2;
          end;
          18: begin
            PhoneImpAssignFilePrinter2;
          end;
          19: begin
            PhoneImpAssignFilePhonebook;
          end;
          20: begin
            PhoneImpAssignFilePrinter;
          end;
        end;
      end;
      PhonPosn4 := PhonPosn;
      ScanWinPick2;
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
end;
end.
