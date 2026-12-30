{ Phonebook file. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit PhoneIO;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure PhoneIOReadDate;
procedure PhoneIOReadBlockPhonebook;
function PhoneIOWriteBlockPhonebook(Arg: byte): boolean;
implementation
uses PhoneImp, Dialogs, TermUI, TermUtil, CpuProbe, WinPick, KeyInput, Windows, MenuFmt, StrUtil, OpCrt;
type
  TDataFile=file of byte;
  TVariantFieldRec=record case word of 0: (ItemText: string);
    1: (ItemValue: byte);
    2: (ItemField: TStr30);
    3: (Filler: array[1..31] of byte; ItemText2: string);
    4: (Filler2: array[1..31] of byte; ItemValue2: byte);
    5: (Filler3: array[1..31] of byte; ItemField2: TStr24);
    6: (Filler4: array[1..64] of byte; ItemText3: string);
    7: (Filler5: array[1..64] of byte; ItemValue3: byte);
    8: (Filler6: array[1..64] of byte; ItemField3: TStr8);
    9: (Filler7: array[1..76] of byte; ItemText4: string);
    10: (Filler8: array[1..76] of byte; ItemValue4: byte);
    11: (Filler9: array[1..76] of byte; ItemField4: TStr24);
    12: (Filler10: array[1..106] of byte; ItemText5: string);
    13: (Filler11: array[1..106] of byte; ItemValue5: byte);
    14: (Filler12: array[1..106] of byte; ItemField5: TStr40);
    15: (Filler13: array[1..147] of byte; ItemText6: string);
    16: (Filler14: array[1..147] of byte; ItemValue6: byte);
    17: (Filler15: array[1..147] of byte; ItemField6: TStr40);
    18: (Filler16: array[1..190] of byte; ItemText7: string);
    19: (Filler17: array[1..190] of byte; ItemValue7: byte);
    20: (Filler18: array[1..190] of byte; ItemField7: TStr8);
    21: (Filler19: array[1..199] of byte; ItemText8: string);
    22: (Filler20: array[1..199] of byte; ItemValue8: byte);
    23: (Filler21: array[1..199] of byte; ItemField8: TStr8);
    24: (Filler22: array[1..208] of byte; ItemText9: string);
    25: (Filler23: array[1..208] of byte; ItemValue9: byte);
    26: (Filler24: array[1..208] of byte; ItemField9: TStr8) end;
  TDataView=record case word of 0: (Filler25: array[1..2] of byte; Val: byte);
    1: (Filler26: array[1..2] of byte; Temp: TStr30);
    2: (Filler27: array[1..2] of byte; ItemField10: TVariantFieldRec);
    3: (Filler28: array[1..33] of byte; Temp2: string);
    4: (Filler29: array[1..33] of byte; Val2: byte);
    5: (Filler30: array[1..33] of byte; Temp3: TStr24);
    6: (Filler31: array[1..58] of byte; Val3: byte);
    7: (Filler32: array[1..59] of byte; Total: longint);
    8: (Filler33: array[1..75] of byte; Val4: byte);
    9: (Filler34: array[1..76] of byte; Val5: byte);
    10: (Filler35: array[1..77] of byte; Val6: byte);
    11: (Filler36: array[1..108] of byte; Temp4: TStr40);
    12: (Filler37: array[1..149] of byte; Temp5: TStr40);
    13: (Filler38: array[1..245] of byte; Total2: longint) end;
  PInteger=^integer;
  PDataView=^TDataView;
var
  CallFlagBuffer2: array[0..16379] of longint absolute CallFlag;
  PhonBuf9Buffer: array[0..16379] of pointer absolute PhonBuf9;
  PhonFlag12Value: byte absolute PhonFlag12;
  PhonBuf7Value: byte absolute PhonBuf7;
  PhonFlag13Value: byte absolute PhonFlag13;
  PhonFlag14Value: byte absolute PhonFlag14;
  PhonBuf9Value: byte absolute PhonBuf9;
  DialFlag15Value: byte absolute DialFlag15;
  InfoFlag43Value: byte absolute InfoFlag43;
  InfoFlag46Value: byte absolute InfoFlag46;
  MainFlag13Value: byte absolute MainFlag13;
  InfoFlag53Value: byte absolute InfoFlag53;
  InfoFlag103Value: byte absolute InfoFlag103;
  InfoBuf210Value: byte absolute InfoBuf210;
  InfoFlag169Value: byte absolute InfoFlag169;
  StarFlag21Value: byte absolute StarFlag21;
  PhonNum9Value: byte absolute PhonNum9;
  ConfBuf10View: file absolute ConfBuf10;
  PhonBuf14View: file absolute PhonBuf14;
  LastKeyIndex: integer absolute LastKey;
  PhonNum6Index: integer absolute PhonNum6;
  PhonNum7Index: integer absolute PhonNum7;
  PhonNum8Index: integer absolute PhonNum8;
  PhonBuf8Index: integer absolute PhonBuf8;
  SetuNum10Index: integer absolute SetuNum10;
  ConfNum8Index: integer absolute ConfNum8;
  UILong4Index: integer absolute UILong4;
  UINum17Index: integer absolute UINum17;
  HostNum2Index: integer absolute HostNum2;
  PhonNum9Index: integer absolute PhonNum9;
  DosStatus: integer absolute DosError;                           { DOS result code }
  Branch: longint absolute RandSeed;
  PhonLongCount: longint absolute PhonLong;
  CallLongCount: longint absolute CallLong;
  CallLong2Count: longint absolute CallLong2;
  HostNum2Count: longint absolute HostNum2;
  PhonLong17Count: longint absolute PhonLong17;
  DialLongCount: longint absolute DialLong;
  PhonBuf9Ptr: pointer absolute PhonBuf9;
  PhonLong2Ptr: pointer absolute PhonLong2;
  PhonLong3Ptr: pointer absolute PhonLong3;
  PhonLong4Ptr: pointer absolute PhonLong4;
  PhonLong5Ptr: pointer absolute PhonLong5;
  PhonLong6Ptr: pointer absolute PhonLong6;
  PhonLong7Ptr: pointer absolute PhonLong7;
  PhonLong8Ptr: pointer absolute PhonLong8;
  PhonLong9Ptr: pointer absolute PhonLong9;
  PhonLong10Ptr: pointer absolute PhonLong10;
  PhonLong11Ptr: pointer absolute PhonLong11;
  PhonLong12Ptr: pointer absolute PhonLong12;
  PhonLong13Ptr: pointer absolute PhonLong13;
  PhonLong14Ptr: pointer absolute PhonLong14;
  PhonLong15Ptr: pointer absolute PhonLong15;
  PhonLong16Ptr: pointer absolute PhonLong16;
  PhonBuf10Ptr: pointer absolute PhonBuf10;
  BlankFieldText: string absolute BlankField;
  PhonBuf6View: TStr30 absolute PhonBuf6;
  PhonBuf5View: TStr5 absolute PhonBuf5;
  PhonBuf5Text: string absolute PhonBuf5;
  InfoBuf64Text: string absolute InfoBuf64;
  PhonBuf15Text: string absolute PhonBuf15;
  PhonNum6Word: word absolute PhonNum6;
  ConfNum8Word: word absolute ConfNum8;
  InfoNum24Word: word absolute InfoNum24;
  InfoNum25Word: word absolute InfoNum25;
  PhonNum9Word: word absolute PhonNum9;
  InfoNum26Word: word absolute InfoNum26;
  ConfBuf11View: TByteArray43 absolute ConfBuf11;
{$F+}
procedure ProcessPhoneIO; forward;
procedure PhoneIOReadBlock(Arg: longint); forward;
{ Read the system date. }
procedure PhoneIOReadDate;
begin
  fillchar(PhonFlag12Value, 101, 0);
  fillchar(PhonBuf9Value, 2004, 0);
  PhonFlag14Value := 1;
  PhonFlag13Value := 1;
  PhonNum7Index := 1;
  PhonNum8Index := 1;
  PhonBuf8Index := 1;
  getdate(InfoNum24Word, PhonNum9Word, InfoNum25Word, InfoNum26Word);
  PhonBuf7Value := PhonNum9Value;
end;
{ Process phone i o. }
procedure ProcessPhoneIO;
var Num7: word;
  Idx: integer absolute Num7;
  Idx2: integer;
begin
  Branch := (PhonLongCount + 3456);
  for Num7 := 1 to PhonNum6Word do
  begin
    for Idx2 := 0 to 246 do
      mem[seg(PhonBuf9Buffer[Idx]^): (ofs(PDataView(PhonBuf9Buffer[Idx])^.Val) + word(Idx2))] := (mem[seg(
  PhonBuf9Buffer[Idx]^): (ofs(PDataView(
  PhonBuf9Buffer[Idx])^.Val) + word(Idx2))] xor RunStrUtil(256));
  end;
end;
{ Read the next block. }
procedure PhoneIOReadBlock(Arg: longint);
var Temp6: file;
  Temp7: TByteArray247;
  Val7: byte absolute Temp7;
  Buf2: array[1..4] of byte;
  Num8: word absolute Buf2;
  Idx3: integer absolute Buf2;
  padL: array[1..2] of byte;
begin
  assign(Temp6, ExpandEnv(InfoBuf64Text+PhonBuf15Text)+'.BAD');
  erase(Temp6);
  UINum17Index := ioresult;
  assign(Temp6, ExpandEnv(InfoBuf64Text+PhonBuf15Text)+'.REC');
  rewrite(Temp6, 1);
  UINum17Index := ioresult;
  blockread(PhonBuf14View, PhonFlag12Value, 101);
  UINum17Index := ioresult;
  PhonFlag14Value := 1;
  PhonFlag13Value := 1;
  PhonNum7Index := 1;
  PhonNum8Index := 1;
  PhonBuf8Index := 1;
  getdate(InfoNum24Word, PhonNum9Word, InfoNum25Word, InfoNum26Word);
  PhonBuf7Value := PhonNum9Value;
  HostNum2Count := Arg;
  PhonLong17Count := 101;
  HostNum2Count := (HostNum2Count - PhonLong17Count);
  DialLongCount := 247;
  HostNum2Count := (HostNum2Count div DialLongCount);
  PhonNum6Index := HostNum2Index;
  blockwrite(Temp6, PhonFlag12Value, 101);                              { Write the buffered data. }
  UINum17Index := ioresult;
  repeat
    PhoneImpClearBuffer(Val7);
    blockread(PhonBuf14View, Temp7, 247, Num8);
    UINum17Index := ioresult;
    blockwrite(Temp6, Temp7, 247);
    UINum17Index := ioresult;
  until ((Idx3=0) or (Idx3<>247));
  close(Temp6);
  UINum17Index := ioresult;
  close(PhonBuf14View);
  UINum17Index := ioresult;
  rename(PhonBuf14View, ExpandEnv(InfoBuf64Text+PhonBuf15Text)+'.BAD');
  UINum17Index := ioresult;
  rename(Temp6, ExpandEnv(InfoBuf64Text+PhonBuf15Text)+'.FON');
  UINum17Index := ioresult;
  assign(PhonBuf14View, ExpandEnv(InfoBuf64Text+PhonBuf15Text)+'.FON');
  reset(PhonBuf14View, 1);
  UINum17Index := ioresult;
end;
{ Confirm Insert DAN BBS in top. }
procedure PhoneIOReadBlockPhonebook;
var Total3: longint;
  Idx4: integer;
  Num9: word absolute Idx4;
  Val8: byte;
begin
  if (StarFlag21Value<>0) then
    PhoneIOWriteBlockPhonebook(0);
  StarFlag21Value := 0;
  fillchar(PhonFlag12Value, 101, 0);
  assign(PhonBuf14View, ExpandEnv(InfoBuf64Text+PhonBuf15Text)+'.FON');
  reset(PhonBuf14View, 1);
  UINum17Index := ioresult;
  if (UINum17Index<>0) then
  begin
    findfirst(ExpandEnv(InfoBuf64Text+PhonBuf15Text)+'.PBK', 32, SearchRec(ConfBuf11View));
    if ((DosStatus=0) and (ConfirmChoice('Phonebook not found, but backup was found, load instead ?', 0, 1)<>0)) then
    begin
      assign(PhonBuf14View, ExpandEnv(InfoBuf64Text+PhonBuf15Text)+'.PBK');
      reset(PhonBuf14View, 1);
      UINum17Index := ioresult;
    end;
  end;
  if (UINum17Index=0) then
  begin
    Total3 := filesize(PhonBuf14View);
    if (Total3<101) then
    begin
      if (ConfirmChoice('Bad phonebook (Size: '+LongStr(Total3)+'), Delete ?', 0, 1)<>0) then
      begin
        {$I+}erase(PhonBuf14View); {$I-}
        UINum17Index := 2;
      end
      else
      begin
        ShowErrorMessage('You cannot use the phonebook with this header', 1);
        exit;
      end;
    end
    else
    begin
      if (((Total3 - 101) mod 247)<>0) then
      begin
        Idx4 := ShowDialogs2('Phonebook has an incorrect size ?', 'Recover as much as possible', 'Delete and create new',
  'Exit and fix yourself', 3, 1);
        case Idx4 of
          1:
            PhoneIOReadBlock(Total3);
          2:
          begin
            {$I+}erase(PhonBuf14View); {$I-}
            UINum17Index := 1;
          end;
          3:
            exit;
        end;
      end;
    end;
  end;
  if (UINum17Index=0) then
  begin
    blockread(PhonBuf14View, PhonFlag12Value, 101);                     { Read the next block. }
    if (((PhonNum6Index * 247) + 8192)>maxavail) then
    begin
      ShowErrorMessage('Not enough memory to load phonebook', 1);
      PhoneIOReadDate;
      exit;
    end;
    if ((InfoFlag43Value<>0) and (PhonNum6Index<>0)) then
    begin
      PhonFlag13Value := 1;
      PhonNum7Index := 1;
    end;
    if (PhonNum6Index>500) then
      PhonNum6Index := 500;
    Val8 := 0;
    for ConfNum8Word := 0 to PhonNum6Word do
    begin
      getmem(PhonBuf9Buffer[ConfNum8Index], 249);
      PInteger(PhonBuf9Buffer[ConfNum8Index])^ := 0;
      PhoneImpClearBuffer(PDataView(PhonBuf9Buffer[ConfNum8Index])^.Val);
      blockread(PhonBuf14View, PDataView(PhonBuf9Buffer[ConfNum8Index])^.Val, 247);
      if (ioresult<>0) then
      begin
        if (Val8=0) then
          ShowErrorMessage('Error in phonebook adjusting size', 1);
        Val8 := 1;
        freemem(PhonBuf9Buffer[ConfNum8Index], 249);                    { Return the work area to the heap. }
        dec(PhonNum6Index);
      end;
    end;
    close(PhonBuf14View);
    UINum17Index := ioresult;
    assign(PhonBuf14View, ExpandEnv(InfoBuf64Text+PhonBuf15Text)+'.FON');
    StarFlag21Value := 1;
    if (PhonFlag12Value<>0) then
    begin
      ShowTermUtil('Decrypting phone directory');
      ProcessPhoneIO;
      CloseWindow;
    end;
    if ((pos('.9', PhonBuf5Text)=0) and (pos('1.', PhonBuf5Text)=0)) then
    begin
      for ConfNum8Word := 1 to PhonNum6Word do
      begin
        if ((PDataView(PhonBuf9Buffer[ConfNum8Index])^.Val2=25) or ((PDataView(PhonBuf9Buffer[ConfNum8Index])^.Val3>12)
  and (PDataView(PhonBuf9Buffer[ConfNum8Index])^.Val3<255))) then
        begin
          delete(PDataView(PhonBuf9Buffer[ConfNum8Index])^.Temp2, 1, 1);
          PDataView(PhonBuf9Buffer[ConfNum8Index])^.Val3 := 0;
        end;
        if ((PDataView(PhonBuf9Buffer[ConfNum8Index])^.Val5<1) or (PDataView(PhonBuf9Buffer[ConfNum8Index])^.Val5>3)) then
          PDataView(PhonBuf9Buffer[ConfNum8Index])^.Val5 := 1;
        inc(PDataView(PhonBuf9Buffer[ConfNum8Index])^.Val4);
      end;
    end;
    if (pos('1.00', PhonBuf5Text)=1) then
    begin
      for ConfNum8Word := 1 to PhonNum6Word do
      begin
        if (PDataView(PhonBuf9Buffer[ConfNum8Index])^.Val5=4) then
          PDataView(PhonBuf9Buffer[ConfNum8Index])^.Val5 := 6;
      end;
    end;
    getdate(InfoNum24Word, PhonNum9Word, InfoNum25Word, InfoNum26Word); { Read the system date. }
    if ((InfoFlag103Value<>0) and (PhonBuf7Value<>PhonNum9Index)) then
    begin
      LastKeyIndex := 89;
      ShowTermUtil('Update monthly costs ?  Y/n    ');
      StartClock(8);
      while ((KeyReady=0) and (ElapsedSecs(8)<30)) do
        WriteAt(33, 2, NumberField((30 - ElapsedSecs(8)), 2));
      CloseWindow;
      if (KeyReady<>0) then
        LastKeyIndex := ReadKeyCode;
      if ((GetWinPick10(LastKeyIndex)=89) or (LastKeyIndex=13)) then
      begin
        if (PhonBuf7Value>PhonNum9Word) then
          Idx4 := ((PhonNum9Index + 12) - PhonBuf7Value)
        else
          Idx4 := (PhonNum9Index - PhonBuf7Value);
        for ConfNum8Word := 1 to Num9 do
        begin
          for UILong4Index := 2 to 12 do
            CallFlagBuffer2[(UILong4Index - 1)] := CallFlagBuffer2[UILong4Index];
        end;
        HostNum2Count := 0;
        for Num9 := 0 to PhonNum6Word do
        begin
          inc(HostNum2Count, PDataView(PhonBuf9Buffer[Idx4])^.Total2);
          PDataView(PhonBuf9Buffer[Idx4])^.Total2 := 0;
        end;
        inc(CallLongCount, HostNum2Count);
        CallLong2Count := 0;
        PhonBuf7Value := PhonNum9Value;
      end;
      ScanWinPick;
    end;
  end
  else
  begin
    ShowErrorMessage('No phone directory found, creating new', 1);
    PhoneIOReadDate;
    PhonBuf6View := 'Private phonebook';
    getmem(PhonBuf9Ptr, 249);                                           { Allocate the work area. }
    PhoneImpClearBuffer(PDataView(PhonBuf9Ptr)^.Val);
    PInteger(PhonBuf9Ptr)^ := 0;
    PDataView(PhonBuf9Ptr)^.Temp4 := 'Manual dial';
    InfoFlag169Value := 1;
    if (DialFlag15Value<>3) then
      InfoFlag169Value := ConfirmChoice('Insert DAN BBS in top', 0, 0);
    if (InfoFlag169Value<>0) then
    begin
      for ConfNum8Index := 1 to 20 do
      begin
        inc(PhonNum6Index);
        getmem(PhonBuf9Buffer[PhonNum6Index], 249);
        PInteger(PhonBuf9Buffer[PhonNum6Index])^ := 0;
        PhoneImpClearBuffer(PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val);
      end;
      PhonBuf8Index := PhonNum6Index;
      PDataView(PhonLong2Ptr)^.Temp := 'ÄGet newest Terminate hereÄ';
      PDataView(PhonLong2Ptr)^.Temp3 := 'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ';
      PDataView(PhonLong3Ptr)^.Temp := ' ÚÄÄÄÄÄÄÄÄ¿';
      PDataView(PhonLong4Ptr)^.Temp := ' ³        À¿ Line  1';
      PDataView(PhonLong5Ptr)^.Temp := ' ³  ÚÄÄ¿   ³ Line  2';
      PDataView(PhonLong6Ptr)^.Temp := ' ³  ³  À¿  ³ Line  3';
      PDataView(PhonLong7Ptr)^.Temp := ' ³  ³   ³  ³ Line  4';
      PDataView(PhonLong8Ptr)^.Temp := ' ³  ³   ³  ³ Line  5';
      PDataView(PhonLong9Ptr)^.Temp := ' ³  ³   ³  ³ Line  6';
      PDataView(PhonLong10Ptr)^.Temp := ' ³  ³   ³  ³ Line  7';
      PDataView(PhonLong11Ptr)^.Temp := ' ³  ³   ³  ³ Line  8';
      PDataView(PhonLong12Ptr)^.Temp := ' ³  ³  ÚÙ  ³ Line  9';
      PDataView(PhonLong13Ptr)^.Temp := ' ³  ÀÄÄÙ   ³ Line 10';
      PDataView(PhonLong14Ptr)^.Temp := ' ³ AN BBS ÚÙ ISDN  1';
      PDataView(PhonLong15Ptr)^.Temp := ' ÀÄÄÄÄÄÄÄÄÙ';
      PDataView(PhonLong4Ptr)^.Temp3 := '42643827';
      PDataView(PhonLong5Ptr)^.Temp3 := '43628230';
      PDataView(PhonLong6Ptr)^.Temp3 := '43627750';
      PDataView(PhonLong7Ptr)^.Temp3 := '43625880';
      PDataView(PhonLong8Ptr)^.Temp3 := '43625230';
      PDataView(PhonLong9Ptr)^.Temp3 := '43624939';
      PDataView(PhonLong10Ptr)^.Temp3 := '43625572';
      PDataView(PhonLong11Ptr)^.Temp3 := '43625905';
      PDataView(PhonLong12Ptr)^.Temp3 := '43626602';
      PDataView(PhonLong13Ptr)^.Temp3 := '43623990';
      PDataView(PhonLong14Ptr)^.Temp3 := '43661070';
      PDataView(PhonLong4Ptr)^.Total := 19200;
      for Idx4 := 5 to 13 do
        PDataView(PhonBuf9Buffer[Idx4])^.Total := 14400;
      PDataView(PhonLong14Ptr)^.Total := 64000;
      for Idx4 := 4 to 14 do
      begin
        if (SetuNum10Index<>45) then
          PDataView(PhonBuf9Buffer[Idx4])^.Val6 := 6;
      end;
      PDataView(PhonLong4Ptr)^.Temp4 := 'ZyXEL 19200, v32bis, v32 (2200 CPS)';
      PDataView(PhonLong5Ptr)^.Temp4 := 'Hst, v32bis, v32, 2400, Sub-number 8<ÄÄ¿';
      PDataView(PhonLong6Ptr)^.Temp4 := 'ÚÄ>Sub-number 7>ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ';
      PDataView(PhonLong7Ptr)^.Temp4 := 'ÀÄ<Sub-number 6<Ä¿ ³ Sub-number 1-7:';
      PDataView(PhonLong8Ptr)^.Temp4 := 'ÚÄ>Sub-number 5>ÄÙ ³ v32bis, v32, 2400';
      PDataView(PhonLong9Ptr)^.Temp4 := 'ÀÄ<Sub-number 4<Ä¿ ³ (1600-1700 CPS)';
      PDataView(PhonLong10Ptr)^.Temp4 := 'ÚÄ>Sub-number 3>ÄÙ ³';
      PDataView(PhonLong11Ptr)^.Temp4 := 'ÀÄ<Sub-number 2<Ä¿ ³';
      PDataView(PhonLong12Ptr)^.Temp4 := 'ÚÄ>Sub-number 1>ÄÙ ³';
      PDataView(PhonLong13Ptr)^.Temp4 := 'ÀÄ<Star number for registered users';
      if (SetuNum10Index<>45) then
      begin
        PDataView(PhonLong5Ptr)^.Temp5 := 'ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿';
        PDataView(PhonLong6Ptr)^.Temp5 := '³ This is how a ring-down number works ³';
        PDataView(PhonLong7Ptr)^.Temp5 := 'ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´';
        PDataView(PhonLong8Ptr)^.Temp5 := '³ If star number is busy, it will      ³';
        PDataView(PhonLong9Ptr)^.Temp5 := '³ connect you to another free line.    ³';
        PDataView(PhonLong10Ptr)^.Temp5 := '³ It''s handled automatically by the    ³';
        PDataView(PhonLong11Ptr)^.Temp5 := '³ phonecompany, to insure you to always³';
        PDataView(PhonLong12Ptr)^.Temp5 := '³ get through if not all lines are busy³';
        PDataView(PhonLong13Ptr)^.Temp5 := 'ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ';
      end
      else
      begin
        PDataView(PhonLong5Ptr)^.Temp5 := 'ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿';
        PDataView(PhonLong6Ptr)^.Temp5 := '³    S†dan virker et stjerne nummer    ³';
        PDataView(PhonLong7Ptr)^.Temp5 := 'ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´';
        PDataView(PhonLong8Ptr)^.Temp5 := '³ Hvis hovednummeret er optaget vil du ³';
        PDataView(PhonLong9Ptr)^.Temp5 := '³  automatisk blive omstillet til den  ³';
        PDataView(PhonLong10Ptr)^.Temp5 := '³ f›rste frie linie hos DAN BBS, s† du ³';
        PDataView(PhonLong11Ptr)^.Temp5 := '³ altid kan v‘re sikker p† at komme ind³';
        PDataView(PhonLong12Ptr)^.Temp5 := '³   hvis ikke alle linier er optaget   ³';
        PDataView(PhonLong13Ptr)^.Temp5 := 'ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ';
      end;
      PDataView(PhonLong14Ptr)^.Temp4 := 'ISDN data/voice lines = 7500 CPS,500kb/min';
      PDataView(PhonLong16Ptr)^.Temp := 'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ';
      PDataView(PhonLong16Ptr)^.Temp3 := 'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ';
      PDataView(PhonBuf10Ptr)^.Temp := 'Press P for reg./support-sites';
    end;
    PhoneIOWriteBlockPhonebook(1);
    StarFlag21Value := 1;
  end;
end;
{ Write the buffered data. }
function PhoneIOWriteBlockPhonebook(Arg: byte): boolean;
var Temp8: TStr100;
  Temp9: string absolute Temp8;
begin
  PhoneIOWriteBlockPhonebook := false;
  if (InfoFlag53Value<>0) then
  begin
    if (InfoBuf210Value<>0) then
    begin
      assign(ConfBuf10View, ExpandEnv(InfoBuf64Text+PhonBuf15Text)+'.2BK');
      erase(ConfBuf10View);
      UINum17Index := ioresult;
      assign(ConfBuf10View, ExpandEnv(InfoBuf64Text+PhonBuf15Text)+'.PBK');
      rename(ConfBuf10View, ExpandEnv(InfoBuf64Text+PhonBuf15Text)+'.2BK');
    end;
    assign(ConfBuf10View, ExpandEnv(InfoBuf64Text+PhonBuf15Text)+'.PBK');
    erase(ConfBuf10View);
    UINum17Index := ioresult;
    assign(ConfBuf10View, ExpandEnv(InfoBuf64Text+PhonBuf15Text)+'.FON');
    rename(ConfBuf10View, ExpandEnv(InfoBuf64Text+PhonBuf15Text)+'.PBK');
    UINum17Index := ioresult;
  end;
  rewrite(PhonBuf14View, 1);
  if (ioresult=0) then
  begin
    PhonFlag12Value := 0;
    PhonBuf5View := BlankFieldText;
    for ConfNum8Word := 0 to PhonNum6Word do
    begin
      with PDataView(PhonBuf9Buffer[ConfNum8Index])^.ItemField10 do
      begin
        Temp8 := ItemText;
        fillchar(ItemValue, 31, 0);
        ItemField := Temp9;
        Temp8 := ItemText2;
        fillchar(ItemValue2, 25, 0);
        ItemField2 := Temp9;
        Temp8 := ItemText3;
        fillchar(ItemValue3, 9, 0);
        ItemField3 := Temp9;
        Temp8 := ItemText4;
        fillchar(ItemValue4, 25, 0);
        ItemField4 := Temp9;
        Temp8 := ItemText5;
        fillchar(ItemValue5, 41, 0);
        ItemField5 := Temp9;
        Temp8 := ItemText6;
        fillchar(ItemValue6, 41, 0);
        ItemField6 := Temp9;
        Temp8 := ItemText7;
        fillchar(ItemValue7, 9, 0);
        ItemField7 := Temp9;
        Temp8 := ItemText8;
        fillchar(ItemValue8, 9, 0);
        ItemField8 := Temp9;
        Temp8 := ItemText9;
        fillchar(ItemValue9, 9, 0);
        ItemField9 := Temp9;
      end;
    end;
    if (InfoFlag46Value<>0) then
    begin
      PhonFlag12Value := 1;
      randomize;
      PhonLongCount := word(RunStrUtil((-25536)));
      ProcessPhoneIO;
    end;
    blockwrite(PhonBuf14View, PhonFlag12Value, 101);                    { Write the buffered data. }
    if (ioresult<>0) then
      TermUIWriteLine('Error saving phonebook', 1);
    for ConfNum8Word := 0 to PhonNum6Word do
    begin
      blockwrite(PhonBuf14View, PDataView(PhonBuf9Buffer[ConfNum8Index])^.Val, 247);
      if (ioresult<>0) then
        TermUIWriteLine('Error saving phonebook', 1);
      if (Arg=0) then
        freemem(PhonBuf9Buffer[ConfNum8Index], 249);
    end;
    if (InfoFlag46Value<>0) then
      ProcessPhoneIO;
    if (Arg=0) then
    begin
      StarFlag21Value := 0;
      PhonNum6Index := 0;
    end;
    close(PhonBuf14View);
    UINum17Index := ioresult;
    if (MainFlag13Value<>0) then
      CpuProbeCallDos2;
    PhoneIOWriteBlockPhonebook := true;
  end
  else
    ShowErrorMessage('Could not save phonebook', 1);
end;
begin
  StarFlag21Value := 0;
end.
