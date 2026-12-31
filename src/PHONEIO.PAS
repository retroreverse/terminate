{ Phonebook file. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit PhoneIO;
interface
uses TTypes;
procedure PhoneIOReadDate;
procedure PhoneIOReadBlockPhonebook;
function PhoneIOWriteBlockPhonebook(Arg: byte): byte;
procedure ProcessPhoneIO;
procedure PhoneIOReadBlock(Arg: longint);
implementation
uses Dos, Overlay, TermCnst, TermVars, Dialogs, TermUI, PhoneImp, TermUtil, CpuProbe, WinPick, KeyInput, Windows, MenuFmt,
  StrUtil, OpCrt;
type
  TFields=record case byte of 0: (Temp: string); 1: (Val: byte); 2: (Temp2: TStr30); 3: (Buf194: array[0..30] of byte;
Temp3: string); 4: (Buf195: array[0..30] of byte; Val2: byte); 5: (Buf196: array[0..30] of byte; Temp4: TStr24); 6: (
  Buf197: array[0..63] of byte; Temp5: string); 7: (Buf198: array[0..63] of byte; Val3: byte); 8: (Buf199: array[0..63] of
byte; Temp6: TStr8); 9: (Buf200: array[0..75] of byte; Temp7: string); 10: (Buf201: array[0..75] of byte; Val4: byte);
  11: (
  Buf202: array[0..75] of byte; Temp8: TStr24); 12: (Buf203: array[0..105] of byte; Temp9: string); 13: (
  Buf204: array[0..105] of byte; Val5: byte); 14: (Buf205: array[0..105] of byte; Temp10: TStr40); 15: (Buf206:
  array[0..146] of
byte; Temp11: string); 16: (Buf207: array[0..146] of byte; Val6: byte); 17: (Buf208: array[0..146] of byte;
Temp12: TStr40); 18: (Buf209: array[0..189] of byte; Temp13: string); 19: (Buf210: array[0..189] of byte; Val7: byte);
  20: (
  Buf211: array[0..189] of byte; Temp14: TStr8); 21: (Buf212: array[0..198] of byte; Temp15: string); 22: (Buf213:
  array[0..198]
of byte; Val8: byte); 23: (Buf214: array[0..198] of byte; Temp16: TStr8); 24: (Buf215: array[0..207] of byte;
Temp17: string); 25: (Buf216: array[0..207] of byte; Val9: byte); 26: (Buf217: array[0..207] of byte; Temp18: TStr8) end;
  PFields=^TFields;
var
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  Slot65: longint absolute RandSeed;
  PhonFlag12View: TStr30 absolute PhonFlag12;
  CallFlag2Buffer: array[0..1] of longint absolute CallFlag2;
  CallPosnCount: longint absolute CallPosn;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  DialTotalBuffer2: array[0..1] of pointer absolute DialTotal;
  DialTotalValue: byte absolute DialTotal;
  DialTotalPtr: pointer absolute DialTotal;
  CallTotal3Word: word absolute CallTotal3;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  CallNum3Value: byte absolute CallNum3;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Read the system date. }
procedure PhoneIOReadDate;
begin
  fillchar(PhonFlag11, 101, 0);
  fillchar(DialTotalValue, 2004, 0);
  PhonFlag15 := 1;
  PhonFlag14 := 1;
  PhonPosn2 := 1;
  CallPosnCount := 65537;
  getdate(CallNum2, CallNum3, StarNum3, PhonNum4);
  PhonFlag13 := CallNum3Value;
end;
{ Process phone i o. }
procedure ProcessPhoneIO;
var
  Buf218: array[1..2] of byte;
  Num6: word absolute Buf218;
  Buf219: array[1..2] of byte;
  Num7: word absolute Buf219;
begin
  Slot65 := PhonTotal2 + 3456;
  for Num6 := 1 to PhonPosn do begin
    for Num7 := 0 to 246 do begin
      mem[seg(DialTotalBuffer2[Num6]^): (ofs(POctetAt2(DialTotalBuffer[Num6])^.v)) + Num7] := (mem[seg(
  DialTotalBuffer2[Num6]^): (ofs(
POctetAt2(DialTotalBuffer[Num6])^.v)) + Num7]) xor RunStrUtil(256);
    end;
  end;
end;
{ Read the next block. }
procedure PhoneIOReadBlock(Arg: longint);
var
  Buf220: array[1..128] of byte;
  Temp19: file absolute Buf220;
  Buf221: array[1..248] of byte;
  Val10: byte absolute Buf221;
  Buf222: array[1..4] of byte;
  Num8: word absolute Buf222;
  Arg2: array[1..2] of byte;
begin
  assign(Temp19, ExpandEnv(PhonArea2+PhonArea4)+'.BAD');
  erase(Temp19);
  FidoNum3 := ioresult;
  assign(Temp19, ExpandEnv(PhonArea2+PhonArea4)+'.REC');
  rewrite(Temp19, 1);
  FidoNum3 := ioresult;
  blockread(PhonArea3, PhonFlag11, 101);
  FidoNum3 := ioresult;
  PhonFlag15 := 1;
  PhonFlag14 := 1;
  PhonPosn2 := 1;
  CallPosnCount := 65537;
  getdate(CallNum2, CallNum3, StarNum3, PhonNum4);
  PhonFlag13 := CallNum3Value;
  CallTotal3 := Arg;
  CallTotal4 := 101;
  CallTotal3 := CallTotal3 - CallTotal4;
  CallTotal5 := 247;
  CallTotal3 := CallTotal3 div CallTotal5;
  PhonPosn := CallTotal3Word;
  blockwrite(Temp19, PhonFlag11, 101);                                  { Write the buffered data. }
  FidoNum3 := ioresult;
  repeat
    PhoneImpClearBuffer(Val10);
    blockread(PhonArea3, Val10, 247, Num8);
    FidoNum3 := ioresult;
    blockwrite(Temp19, Val10, 247);
    FidoNum3 := ioresult;
  until (Num8=0) or (Num8<>247);
  close(Temp19);
  FidoNum3 := ioresult;
  close(PhonArea3);
  FidoNum3 := ioresult;
  rename(PhonArea3, ExpandEnv(PhonArea2+PhonArea4)+'.BAD');
  FidoNum3 := ioresult;
  rename(Temp19, ExpandEnv(PhonArea2+PhonArea4)+'.FON');
  FidoNum3 := ioresult;
  assign(PhonArea3, ExpandEnv(PhonArea2+PhonArea4)+'.FON');
  reset(PhonArea3, 1);
  FidoNum3 := ioresult;
end;
{ Confirm Insert DAN BBS in top. }
procedure PhoneIOReadBlockPhonebook;
var
  Buf219: array[1..4] of byte;
  Total8: longint absolute Buf219;
  Buf223: array[1..2] of byte;
  Num9: word absolute Buf223;
  Val11: byte;
  Val12: byte absolute Val11;
begin
  if FidoFlag27<>0 then begin
    PhoneIOWriteBlockPhonebook(0);
  end;
  FidoFlag27 := 0;
  fillchar(PhonFlag11, 101, 0);
  assign(PhonArea3, ExpandEnv(PhonArea2+PhonArea4)+'.FON');
  reset(PhonArea3, 1);
  FidoNum3 := ioresult;
  if FidoNum3<>0 then begin
    findfirst(ExpandEnv(PhonArea2+PhonArea4)+'.PBK', 32, SearchRec(ConfBuf9View));
    if (DosStatus=0) and (ConfirmChoice('Phonebook not found, but backup was found, load instead ?', 0, 1)<>0) then begin
      assign(PhonArea3, ExpandEnv(PhonArea2+PhonArea4)+'.PBK');
      reset(PhonArea3, 1);
      FidoNum3 := ioresult;
    end;
  end;
  if FidoNum3=0 then begin
    Total8 := filesize(PhonArea3);
    if Total8<101 then begin
      if (ConfirmChoice('Bad phonebook (Size: '+LongStr(Total8)+'), Delete ?', 0, 1))<>0 then begin
        {$I+}erase(PhonArea3); {$I-}
        FidoNum3 := 2;
      end else begin
        ShowErrorMessage('You cannot use the phonebook with this header', 1);
        exit;
      end;
    end else begin
      if ((Total8 - 101) mod 247)<>0 then begin
        Num9 := ShowDialogs2('Phonebook has an incorrect size ?', 'Recover as much as possible', 'Delete and create new',
'Exit and fix yourself', 3, 1);
        case Num9 of
          1: begin
            PhoneIOReadBlock(Total8);
          end;
          2: begin
            {$I+}erase(PhonArea3); {$I-}
            FidoNum3 := 1;
          end;
          3: begin
            exit;
          end;
        end;
      end;
    end;
  end;
  if FidoNum3=0 then begin
    blockread(PhonArea3, PhonFlag11, 101);                              { Read the next block. }
    if ((247 * PhonPosn) + 8192)>maxavail then begin
      ShowErrorMessage('Not enough memory to load phonebook', 1);
      PhoneIOReadDate;
      exit;
    end;
    if (SetuFlag35<>0) and (PhonPosn<>0) then begin
      PhonFlag14 := 1;
      PhonPosn2 := 1;
    end;
    if PhonPosn>500 then begin
      PhonPosn := 500;
    end;
    Val12 := 0;
    for SetuNum4 := 0 to PhonPosn do begin
      getmem(DialTotalBuffer2[SetuNum4], 249);
      PWordAt02(DialTotalBuffer[SetuNum4])^ := 0;
      PhoneImpClearBuffer(POctetAt2(DialTotalBuffer[SetuNum4])^.v);
      blockread(PhonArea3, POctetAt2(DialTotalBuffer[SetuNum4])^.v, 247);
      if ioresult<>0 then begin
        if Val12=0 then begin
          ShowErrorMessage('Error in phonebook adjusting size', 1);
        end;
        Val12 := 1;
        freemem(DialTotalBuffer2[SetuNum4], 249);
        dec(PhonPosn);
      end;
    end;
    close(PhonArea3);
    FidoNum3 := ioresult;
    assign(PhonArea3, ExpandEnv(PhonArea2+PhonArea4)+'.FON');
    FidoFlag27 := 1;
    if PhonFlag11<>0 then begin
      ShowTermUtil('Decrypting phone directory');
      ProcessPhoneIO;
      CloseWindow;
    end;
    if ((PLongAt229(DialTotal)^.v)>864000) or ((PLongAt229(DialTotal)^.v)<0) then begin
      PLongAt229(DialTotal)^.v := 0;
    end;
    if (pos('.9', PhonArea)=0) and (pos('1.', PhonArea)=0) then begin
      for SetuNum4 := 1 to PhonPosn do begin
        if ((POctetAt33(DialTotalBuffer[SetuNum4])^.v)=25) or (((POctetAt58(DialTotalBuffer[SetuNum4])^.v)>12) and ((
  POctetAt58(
DialTotalBuffer[SetuNum4])^.v)<255)) then begin
          delete(PText255At33(DialTotalBuffer[SetuNum4])^.v, 1, 1);
          POctetAt58(DialTotalBuffer[SetuNum4])^.v := 0;
        end;
        if ((POctetAt76(DialTotalBuffer[SetuNum4])^.v)<1) or ((POctetAt76(DialTotalBuffer[SetuNum4])^.v)>3) then begin
          POctetAt76(DialTotalBuffer[SetuNum4])^.v := 1;
        end;
        inc(POctetAt75(DialTotalBuffer[SetuNum4])^.v);
      end;
    end;
    if pos('1.00', PhonArea)=1 then begin
      for SetuNum4 := 1 to PhonPosn do begin
        if (POctetAt76(DialTotalBuffer[SetuNum4])^.v)=4 then begin
          POctetAt76(DialTotalBuffer[SetuNum4])^.v := 6;
        end;
      end;
    end;
    getdate(CallNum2, CallNum3, StarNum3, PhonNum4);                    { Read the system date. }
    if (FidoFlag12<>0) and (PhonFlag13<>CallNum3) then begin
      LastKey := 89;
      ShowTermUtil('Update monthly costs ?  Y/n    ');
      StartClock(8);
      while (KeyReady=0) and (ElapsedSecs(8)<30) do begin
        WriteAt(33, 2, NumberField(30 - ElapsedSecs(8), 2));
      end;
      CloseWindow;
      if KeyReady<>0 then begin
        LastKey := ReadKeyCode;
      end;
      if (GetWinPick10(LastKey)=89) or (LastKey=13) then begin
        if PhonFlag13>CallNum3 then begin
          Num9 := (CallNum3 + 12) - PhonFlag13;
        end else begin
          Num9 := CallNum3 - PhonFlag13;
        end;
        for SetuNum4 := 1 to Num9 do begin
          for PhonNum3 := 2 to 12 do begin
            CallFlag2Buffer[PhonNum3 - 1] := CallFlag2Buffer[PhonNum3];
          end;
        end;
        CallTotal3 := 0;
        for Num9 := 0 to PhonPosn do begin
          inc(CallTotal3, PLongAt245(DialTotalBuffer[Num9])^.v);
          PLongAt245(DialTotalBuffer[Num9])^.v := 0;
        end;
        inc(CallTotal, CallTotal3);
        CallTotal2 := 0;
        PhonFlag13 := CallNum3Value;
      end;
      ScanWinPick2;
    end;
  end else begin
    ShowErrorMessage('No phone directory found, creating new', 1);
    PhoneIOReadDate;
    PhonFlag12View := 'Private phonebook';
    getmem(DialTotalPtr, 249);                                          { Allocate the work area. }
    PhoneImpClearBuffer(POctetAt2(DialTotal)^.v);
    PWordAt02(DialTotal)^ := 0;
    PText40At108(DialTotal)^.v := 'Manual dial';
    FidoFlag25 := 1;
    if StarFlag17<>3 then begin
      FidoFlag25 := ConfirmChoice('Insert DAN BBS in top', 0, 0);
    end;
    if FidoFlag25<>0 then begin
      for SetuNum4 := 1 to 14 do begin
        inc(PhonPosn);
        getmem(DialTotalBuffer2[PhonPosn], 249);
        PWordAt02(DialTotalBuffer[PhonPosn])^ := 0;
        PhoneImpClearBuffer(POctetAt2(DialTotalBuffer[PhonPosn])^.v);
      end;
      CallPosn2 := PhonPosn;
      PText30At2(PhonTotal3)^.v := 'ÄGet newest Terminate hereÄ';
      PText24At33(PhonTotal3)^.v := 'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ';
      PText30At2(PhonTotal4)^.v := ' ÚÄÄÄÄÄÄÄÄ¿';
      PText30At2(PhonTotal5)^.v := ' ³        À¿     ZyXEL';
      PText30At2(PhonTotal6)^.v := ' ³  ÚÄÄ¿   ³     Hst/v32bis';
      PText30At2(PhonTotal7)^.v := ' ³  ÀÄÄÙ   ³     ISDN';
      PText30At2(PhonTotal8)^.v := ' ³ AN BBS ÚÙ';
      PText30At2(PhonTotal9)^.v := ' ÀÄÄÄÄÄÄÄÄÙ';
      PText30At2(PhonTotal11)^.v := 'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ';
      PText24At33(PhonTotal11)^.v := 'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ';
      PText24At33(PhonTotal5)^.v := '43623990';
      PText24At33(PhonTotal6)^.v := '42643827';
      PText24At33(PhonTotal7)^.v := '43661070';
      PLongAt59(PhonTotal5)^.v := 19200;
      PLongAt59(PhonTotal6)^.v := 14400;
      PLongAt59(PhonTotal7)^.v := 64000;
      if InfoNum7<>45 then begin
        for Num9 := 4 to 6 do begin
          PText24At33(DialTotalBuffer[Num9])^.v := '45 '+PText255At33(DialTotalBuffer[Num9])^.v;
          POctetAt77(DialTotalBuffer[Num9])^.v := 6;
        end;
      end;
      PText40At108(PhonTotal5)^.v := '19 ZyXEL 19200 lines ring-down';
      PText40At108(PhonTotal6)^.v := 'Hst, v32bis, v32';
      PText40At108(PhonTotal7)^.v := 'ISDN data lines = 15000 CPS,1mb/min';
      if InfoNum7<>45 then begin
        PText40At149(PhonTotal3)^.v := 'ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿';
        PText40At149(PhonTotal4)^.v := '³ This is how a ring-down number works ³';
        PText40At149(PhonTotal5)^.v := 'ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´';
        PText40At149(PhonTotal6)^.v := '³ If star number is busy, it will      ³';
        PText40At149(PhonTotal7)^.v := '³ connect you to another free line.    ³';
        PText40At149(PhonTotal8)^.v := '³ It''s handled automatically by the    ³';
        PText40At149(PhonTotal9)^.v := '³ phonecompany, to insure you to always³';
        PText40At149(PhonTotal10)^.v := '³ get through if not all lines are busy³';
        PText40At149(PhonTotal11)^.v := 'ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ';
      end else begin
        PText40At149(PhonTotal3)^.v := 'ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿';
        PText40At149(PhonTotal4)^.v := '³    S†dan virker et stjerne nummer    ³';
        PText40At149(PhonTotal5)^.v := 'ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´';
        PText40At149(PhonTotal6)^.v := '³ Hvis hovednummeret er optaget vil du ³';
        PText40At149(PhonTotal7)^.v := '³  automatisk blive omstillet til den  ³';
        PText40At149(PhonTotal8)^.v := '³ f›rste frie linie hos DAN BBS, s† du ³';
        PText40At149(PhonTotal9)^.v := '³ altid kan v‘re sikker p† at komme ind³';
        PText40At149(PhonTotal10)^.v := '³   hvis ikke alle linier er optaget   ³';
        PText40At149(PhonTotal11)^.v := 'ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ';
      end;
      PText30At2(PhonTotal12)^.v := 'Press P for reg./support-sites';
    end;
    PhoneIOWriteBlockPhonebook(1);
    FidoFlag27 := 1;
  end;
end;
{ Write the buffered data. }
function PhoneIOWriteBlockPhonebook(Arg: byte): byte;
var
  Buf224: array[1..101] of byte;
  Temp20: TStr100 absolute Buf224;
begin
  PhoneIOWriteBlockPhonebook := 0;
  if SetuFlag45<>0 then begin
    if SetuFlag65<>0 then begin
      assign(ImpoArea5, ExpandEnv(PhonArea2+PhonArea4)+'.2BK');
      erase(ImpoArea5);
      FidoNum3 := ioresult;
      assign(ImpoArea5, ExpandEnv(PhonArea2+PhonArea4)+'.PBK');
      rename(ImpoArea5, ExpandEnv(PhonArea2+PhonArea4)+'.2BK');
    end;
    assign(ImpoArea5, ExpandEnv(PhonArea2+PhonArea4)+'.PBK');
    erase(ImpoArea5);
    FidoNum3 := ioresult;
    assign(ImpoArea5, ExpandEnv(PhonArea2+PhonArea4)+'.FON');
    rename(ImpoArea5, ExpandEnv(PhonArea2+PhonArea4)+'.PBK');
    FidoNum3 := ioresult;
  end;
  rewrite(PhonArea3, 1);
  if ioresult=0 then begin
    PhonFlag11 := 0;
    PhonArea := UtilArea;
    for SetuNum4 := 0 to PhonPosn do begin
      with PFields(@POctetAt2(DialTotalBuffer[SetuNum4])^.v)^ do begin
        Temp20 := Temp;
        fillchar(Val, 31, 0);
        Temp2 := Temp20;
        Temp20 := Temp3;
        fillchar(Val2, 25, 0);
        Temp4 := Temp20;
        Temp20 := Temp5;
        fillchar(Val3, 9, 0);
        Temp6 := Temp20;
        Temp20 := Temp7;
        fillchar(Val4, 25, 0);
        Temp8 := Temp20;
        Temp20 := Temp9;
        fillchar(Val5, 41, 0);
        Temp10 := Temp20;
        Temp20 := Temp11;
        fillchar(Val6, 41, 0);
        Temp12 := Temp20;
        Temp20 := Temp13;
        fillchar(Val7, 9, 0);
        Temp14 := Temp20;
        Temp20 := Temp15;
        fillchar(Val8, 9, 0);
        Temp16 := Temp20;
        Temp20 := Temp17;
        fillchar(Val9, 9, 0);
        Temp18 := Temp20;
      end;
    end;
    if SetuFlag38<>0 then begin
      PhonFlag11 := 1;
      randomize;
      PhonTotal2 := RunStrUtil(40000);
      ProcessPhoneIO;
    end;
    blockwrite(PhonArea3, PhonFlag11, 101);                             { Write the buffered data. }
    if ioresult<>0 then begin
      TermUIWriteLine('Error saving phonebook', 1);
    end;
    for SetuNum4 := 0 to PhonPosn do begin
      blockwrite(PhonArea3, POctetAt2(DialTotalBuffer[SetuNum4])^.v, 247);
      if ioresult<>0 then begin
        TermUIWriteLine('Error saving phonebook', 1);
      end;
      if Arg=0 then begin
        freemem(DialTotalBuffer2[SetuNum4], 249);
      end;
    end;
    if SetuFlag38<>0 then begin
      ProcessPhoneIO;
    end;
    if Arg=0 then begin
      FidoFlag27 := 0;
      PhonPosn := 0;
    end;
    close(PhonArea3);
    FidoNum3 := ioresult;
    if SetuFlag41<>0 then begin
      CpuProbeCallDos2;
    end;
    PhoneIOWriteBlockPhonebook := 1;
  end else begin
    ShowErrorMessage('Could not save phonebook', 1);
  end;
end;
begin
  FidoFlag27 := 0;
end.
