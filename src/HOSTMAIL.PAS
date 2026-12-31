{ Host mail/files. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit HostMail;
interface
uses Imports;
function GetReceive(Arg3: byte): boolean;
function GetHostMail: boolean;
function GetKeyboard: word;
procedure UpdateHostMail;
procedure HostMailUpdateHostMail;
function HostMailGetHostMail(Arg3: string): string;
function HostMailGetHostMail2: longint;
procedure HostMailUpdateHangup;
procedure HostMailUpdateHostMail2(Arg3: string);
function HostMailWriteWrite(Arg3: byte): word;
function HostMailGetHostMail3(var Arg2: openstring; Arg6: byte; Arg3: byte): word;
procedure HostMailUpdateHostMail3;
procedure HostMailUpdateHostMail4;
procedure HostMailUpdateHostMail5(Arg6: string; Arg3: byte);
procedure HostMailUpdateHostMail6(Arg4: TStr80; var Arg2; Arg5: byte; Arg6: byte; Arg3: byte);
procedure HostMailUpdateUser;
function HostMailGetHostMail4(Arg3: char): boolean;
procedure HostMailUpdateHostMail7;
procedure HostMailUpdateHostMail8;
procedure HostMailUpdateHostMail9(var Arg3);
procedure HostMailUpdateHostMail10;
procedure HostMailUpdateHostMail12;
procedure HostMailUpdateCarrier;
procedure HostMailUpdateHostMail13;
procedure HostMailUpdateHostMail14;
procedure SetHost;
procedure HostMailUpdateHostMail15;
implementation

{ Call TermEngClearBuffer and FaxPickUpdateFaxPick and compute the return value. }
function GetReceive(Arg3: byte): boolean;
var
  Temp: TStr20;  { argument to HostModeWriteWrite4 }
  Value: byte absolute Temp;

begin
  GetReceive := false;
  { Locate the text in the string. }
  if (Arg3<>0) and ((PFields(HostArea15)^.f=1) and ((pos(TermKeysGetTermKeys19(HostArea39), UpdateApmiApmo4(
  HostLine))<>0) or ((pos('+FCO', HostLine)<>0)
    or ((pos('FAX', HostLine)<>0) or (pos('CED', HostLine)<>0))))) then begin
    TermEngClearBuffer;
    Value := 0;
    if HostArea40<>0 then begin
      FaxPickUpdateFaxPick(Value);
      WinPickUpdateWinPick20;
    end else begin
      RunExternalProgram('', HostArea41, 0, 0, 1);
    end;
    if Value=0 then begin
      Temp := 'Receive';
    end;
    HostModeWriteWrite4('Fax : '+Temp, 0);
    GetReceive := true;
    WaitTicks(100);
    ReportDialogsCarrier2(1);
    WaitTicks(100);
    if GetApCom3(longint(EngArea8)) then begin
      TermEngWriteWrite10(ModeArea43, 0);
      WaitTicks(100);
    end;
  end;
end;


{ Return GetScreSave or (CompArea5(EngArea8)<>0). }
function GetHostMail: boolean;

begin
  GetHostMail := GetScreSave or (CompArea5(EngArea8)<>0);
end;


{ Write "Keyboard locked". }
function GetKeyboard: word;
var
  Temp2: TByteArray1;  { temp2 }
  Temp3: TStr8;  { ShowDialogsPassword result }
  Num: word;

begin
  GetKeyboard := 0;
  Num := ScreSaveGetScreSave;
  if PFields2(HostArea15)^.f then begin
    Temp3 := ShowDialogsPassword(' Keyboard locked ');
    if Temp3<>GetStrUtil13(UserArea62, pointer(656511)) then begin
      TermKeysUpdateTermKeys19('Contact your Administrator/Supervisor', 1);
    end else begin
      PFields2(HostArea15)^.f := false;
      TermKeysUpdateTermKeys19('Keyboard unlocked', 1);
    end;
  end;
  if not PFields2(HostArea15)^.f then begin
    GetKeyboard := Num;
  end;
  LastKey := 0;                                                       { Check the keyboard input. }
end;


{ Call PutString and UpdateOpCrt10. }
procedure UpdateHostMail;

begin
  if PFields3(HostArea15)^.f then begin
    if HostArea8 then begin
      PutString(EngArea8, #27'[2J');
    end else begin
      PutString(EngArea8, #12);
    end;
  end;
  UpdateOpCrt10;
  RunTermEmul11(1, 1);
  PFields4(HostArea15)^.f := 0;
  FidoArea18 := false;
end;


{ Call WinPickUpdateWinPick20 and TermEngClearBuffer. }
procedure HostMailUpdateHostMail;

begin
  WinPickUpdateWinPick20;
  if PFields3(HostArea15)^.f then begin
    while TermEngGetTermEng9(HostArea12) do begin
    end;
    TermEngClearBuffer;
  end;
end;


{ Update Temp4. }
function HostMailGetHostMail(Arg3: string): string;
var
  Temp4: TStr79;  { temp4 }
  Value2: byte absolute Temp4;

begin
  Value2 := 0;
  if HostArea8 then begin
    if TermKeysFindTermKeys2(Arg3+'.ANS') then begin
      Temp4 := HostArea29+Arg3+'.ANS';
    end else if GetFaxTabl(Arg3+'.ANS') then begin
      Temp4 := Arg3+'.ANS';
    end;
  end;
  if not HostArea8 or (Value2=0) then begin
    if TermKeysFindTermKeys2(Arg3+'.ASC') then begin
      Temp4 := HostArea29+Arg3+'.ASC';
    end else if GetFaxTabl(Arg3+'.ASC') then begin
      Temp4 := Arg3+'.ASC';
    end;
  end;
  if Value2=0 then begin
    if TermKeysFindTermKeys2(Arg3+'.TXT') then begin
      Temp4 := HostArea29+Arg3+'.TXT';
    end else if GetFaxTabl(Arg3+'.TXT') then begin
      Temp4 := Arg3+'.TXT';
    end;
  end;
  HostMailGetHostMail := Temp4;
end;


{ Call PFields5 and PFields6 and compute the return value. }
function HostMailGetHostMail2: longint;
var
  Total: longint;  { PFields7 result }

begin
  if MenuFmtGetMenuFmt7<PFields5(HostArea15)^.f then begin
    PFields5(HostArea15)^.f := MenuFmtGetMenuFmt7;
    PFields6(HostArea15)^.f := 0;
  end;
  if PFields7(HostArea15)^.f=0 then begin
    Total := 1440;
  end else begin
    Total := PFields7(HostArea15)^.f-(MenuFmtGetMenuFmt7-PFields5(HostArea15)^.f+PFields6(HostArea15)^.f);
  end;
  if (PFields8(HostArea15)^.f<Total) and (PFields8(HostArea15)^.f<>0) then begin
    Total := PFields8(HostArea15)^.f-(MenuFmtGetMenuFmt7-PFields5(HostArea15)^.f);
  end;
  HostMailGetHostMail2 := Total;
end;


{ Update Letter, WinPArea18, UserArea76 and call WriteColourAt. }
procedure HostMailUpdateHangup;
var
  Letter: char;  { letter }

begin
  Letter := UserArea76;
  WinPArea18 := false;
  { Display the text with its screen attribute. }
  WriteColourAt(1, ord(ScreenRows), EngArea50, PadRight('Alt:H-Hangup Y-Chat J-DOS E-Edit P-Lock≥'+NumberField(DialArea21,
  6)+'≥'+
    NumberField(HostMailGetHostMail2, 4)+'≥'+StrUtilGetStrUtil50(PFields9(HostArea15)^.f, 28), ord(ScreenCols)));
  WinPArea18 := true;
  UserArea76 := Letter;
end;


{ Call EngArea49 and PutString. }
procedure HostMailUpdateHostMail2(Arg3: string);
var
  Value3: byte;
  ArgView: byte absolute Arg3;
  ArgView2: TByteArray256 absolute Arg3;

begin
  if LastKey<>291 then begin                                          { Check the keyboard input. }
    for Value3 := 1 to ArgView do begin
      EngArea49(ArgView2[Value3]);
    end;
    if PFields3(HostArea15)^.f then begin
      PutString(EngArea8, Arg3);
      if EngArea24=#5 then begin
        if ApDigi14GetApDigi1412(EngArea8) then begin
        end;
      end;
      if OutBuffFree(longint(EngArea8))<80 then begin
        ApComUpdateApCom13(EngArea8, Secs2Tics(2));
      end;
    end;
  end;
end;


{ Dispatch on HostArea12 and call NewTimerSecs, TermKeysUpdateTransfer. }
function HostMailWriteWrite(Arg3: byte): word;
var
  Temp2: byte;  { temp2 }
  Temp3: TByteArray9;  { argument to NewTimerSecs }
  Flag: boolean;  { pos result }
  Temp5: TByteArray8 absolute Temp3;

begin
  if LastKey=291 then begin                                           { Check the keyboard input. }
    HostMailWriteWrite := 291;
  end else begin
    LastKey := 0;
    NewTimerSecs(Temp3, 1);
    while LastKey=0 do begin
      if not GetScreSave and (PFields3(HostArea15)^.f and not GetApCom3(longint(EngArea8))) then begin
        if HostArea34<>0 then begin
          TermKeysUpdateTransfer(3);
        end;
        ReportDialogsCarrier2(0);
        LastKey := 291;                                               { Check the keyboard input. }
      end;
      if LastKey<>291 then begin
        Temp2 := 0;
        if (PFields8(HostArea15)^.f<>0) and (MenuFmtGetMenuFmt7-PFields5(HostArea15)^.f>=PFields8(HostArea15)^.f) then
  begin
          Temp2 := 1;
        end;
        if (PFields10(HostArea15)^.f<>0) and (PFields7(HostArea15)^.f>0) then begin
          if MenuFmtGetMenuFmt7<PFields5(HostArea15)^.f then begin
            PFields5(HostArea15)^.f := MenuFmtGetMenuFmt7;
            PFields6(HostArea15)^.f := 0;
          end;
          if MenuFmtGetMenuFmt7-PFields5(HostArea15)^.f+PFields6(HostArea15)^.f>=PFields7(HostArea15)^.f then begin
            Temp2 := 1;
          end;
        end;
        if Temp2<>0 then begin
          if HostArea8 then begin
            HostMailUpdateHostMail2(FormCounGetFormCoun(14));
          end;
          HostMailUpdateHostMail2(#13#10#10+PFields11(PPointer(HostArea15)^)^.f+#13#10);
          inc(PFields6(HostArea15)^.f, MenuFmtGetMenuFmt7-PFields5(HostArea15)^.f);
          WaitTicks(200);
          ReportDialogsCarrier2(0);
          LastKey := 291;                                             { Check the keyboard input. }
        end;
        if GetScreSave then begin
          LastKey := GetKeyboard;
          if LastKey=292 then begin
            close(PFields12(HostArea14)^);
            if ioresult<>0 then begin
            end;
            TermKeysUpdateDirectory(SetuArea92, SwapMode);
            reset(PFields12(HostArea14)^, 512);
            if ioresult<>0 then begin                                 { Check the file operation. }
            end;
          end else if LastKey=281 then begin
            HostMessUpdateMenu;
          end else if LastKey=274 then begin
            if PFields13(HostArea15)^.f>=0 then begin
              HostUserGetHostUser2(PFields9(HostArea15)^.f, PFields13(HostArea15)^.f+1);
              PFields14(HostArea15)^.f := PFields15(HostArea15)^.f;
              HostMailUpdateHangup;
            end;
          end else if LastKey=277 then begin
            { Display the text with its screen attribute. }
            WriteColourAt(ord(ScreenCols)-10, ord(ScreenRows)-1-1, ModeArea37, '         ');
            UserArea76 := UserArea28;
            UpdateHostMail;
            TermEngClearBuffer;
            TermScrUpdateAbort(1);
            WaitTicks(200);
            StartClock(6);
            while TermEngGetTermEng9(HostArea12) and ((ElapsedSecs(6)<2) and (pos('**EMSI_ACKA490'#13, HostLine)=0)) do
  begin
              TaskEnvUpdateTaskEnv5;
            end;
            Flag := pos('**EMSI_ACKA490'#13, HostLine)<>0;           { Locate the text in the string. }
            if not Flag then begin
              TermKeysUpdateTermKeys19('No chat program detected, only write one at the time', 1);
            end;
            LastKey := 0;
            while (LastKey<>277) and (not PFields3(HostArea15)^.f or PFields3(HostArea15)^.f and GetApCom3(longint(
  EngArea8))) do begin
              while GetScreSave do begin
                LastKey := GetKeyboard;
                if LastKey<>277 then begin
                  PositionTermEng3(LastKeyCh);
                end;
              end;
              while TermEngGetTermEng9(HostArea12) do begin
                EngArea49(ord(HostArea12));
                if not Flag then begin
                  case HostArea12 of
                    #13: begin
                      TermEngWriteWrite10(#13#10, 0);
                    end;
                    #8: begin
                      TermEngWriteWrite10(#8' '#8, 0);
                    end;
                  else
                    SetTermEng8(ord(HostArea12), 1);
                  end;
                end;
              end;
            end;
            PutString(EngArea8, '**EMSI_TCH3C60'#13);
            TermScrUpdateAbort(0);
            UserArea76 := UserArea28;
            UpdateHostMail;
            WaitTicks(50);
            TermEngClearBuffer;
            HostMailUpdateHostMail;
            LastKey := 13;                                            { Check the keyboard input. }
          end;
        end else if CompArea5(EngArea8)<>0 then begin
          TermEngGetTermEng9(HostArea12);
          LastKey := ord(HostArea12);
          if (PFields16(HostArea15)^.f<>0) and (pos('**EMSI_ICI', HostLine)<>0) then begin
            LastKey := 65280;
          end;
        end else begin
          TaskEnvUpdateTaskEnv5;
        end;
      end;
      if TimerExpired(Temp5) then begin                               { Test for timeout. }
        HostMailUpdateHangup;
        NewTimerSecs(Temp3, 1);
      end;
    end;
    if Arg3<>0 then begin
      LastKey := GetWinPick10(LastKey);
    end;
    HostMailWriteWrite := LastKey;
  end;
end;


{ Update Arg6, LastKey, Arg2 and call HostMailUpdateHostMail2. }
function HostMailGetHostMail3(var Arg2: openstring; Arg6: byte; Arg3: byte): word;
var
  Temp2: TByteArray1;  { temp2 }
  Num2: char;
  Value4: byte;

begin
  if LastKey<>291 then begin                                          { Check the keyboard input. }
    Num2 := chr(0);
    HostMailUpdateHostMail2(Arg2);
    if Arg6<byte(Arg2[0]) then begin
      Arg6 := byte(Arg2[0]);
    end;
    Value4 := 1;
    repeat
      LastKey := HostMailWriteWrite(0);
      if PFields16(HostArea15)^.f<>0 then begin
        if LastKey=65280 then begin                                   { Check the keyboard input. }
          PFields16(HostArea15)^.f := 0;
          WriteIrq;
          byte(Arg2[0]) := 0;
          if HostArea9<>0 then begin
            if IemsArea11<>0 then begin
              Arg2 := IemsArea11View;
              HostMailUpdateHostMail2(#13+RepeatChar(32, 20));
              if HostArea8 then begin
                HostMailUpdateHostMail2(FormCounGetFormCoun(3));
              end;
              HostMailUpdateHostMail2(#13#10+PString(PPointer(HostArea15)^)^);
              if HostArea8 then begin
                HostMailUpdateHostMail2(FormCounGetFormCoun(11));
              end;
              HostMailUpdateHostMail2(Arg2);
            end;
            HostArea8 := HostArea20;
            PFields17(HostArea15)^.f := HostArea21-4;
          end;
          Num2 := chr(13);
        end;
        if LastKeyCh='*' then begin
          Value4 := 0;
        end else if LastKeyCh=#8 then begin
          Value4 := 1;
        end;
      end;
      if (LastKey<>291) and (Value4<>0) then begin                    { Check the keyboard input. }
        Num2 := LastKeyCh;
        if PFields18(HostArea15)^.f<>0 then begin
          Num2 := UpdateApmiApmo2(ord(Num2));
        end;
        if (Num2=#8) and (byte(Arg2[0])>0) then begin
          delete(Arg2, byte(Arg2[0]), 1);
          if ScrArea9<>0 then begin
            HostMailUpdateHostMail2(#8);
          end else begin
            HostMailUpdateHostMail2(#8' '#8);
          end;
        end;
        if Num2=#0 then begin
          Num2 := char(lo(UpdateOpCrt3));
          Num2 := chr(0);
        end;
        if (Arg3=4) and (Num2=#26) then begin
          LastKey := 65535;                                           { Check the keyboard input. }
        end else if (Num2 in [#32..#255]) and ((byte(Arg2[0])<Arg6) and ((Arg3=0) or ((Arg3=4) or ((Arg3=2) or ((Arg3=3)
    and (Num2 in ['0'..'9']) or (Arg3=1) and (((Num2='.') and (byte(Arg2[byte(Arg2[0])])<>46) or (Num2<>'.')) and (ord(
    Num2) in SetuArea-DgroArea247+[32, 42, 63]))))))) then begin
          Arg2 := Arg2+Num2;
          if Arg3=2 then begin
            HostMailUpdateHostMail2('.');
          end else begin
            HostMailUpdateHostMail2(Num2);
          end;
        end;
      end;
    { Check the keyboard input. }
    until (byte(Arg2[0])>=Arg6) or ((Num2=#13) or ((LastKey=291) or (LastKey=65535)));
  end;
end;


{ Call PFields4 and HostMailUpdateHostMail2. }
procedure HostMailUpdateHostMail3;

begin
  if LastKey=291 then begin
    exit;
  end;
  PFields4(HostArea15)^.f := 0;
  if HostArea8 then begin
    HostMailUpdateHostMail2(FormCounGetFormCoun(7));
  end;
  HostMailUpdateHostMail2(#13#10+PFields19(PPointer(HostArea15)^)^.f);
  LastKey := HostMailWriteWrite(0);                                   { Check the keyboard input. }
  HostMailUpdateHostMail2(#13#10);
end;


{ Update LastKey, FidoArea18 and call PFields4. }
procedure HostMailUpdateHostMail4;
var
  Value5: TByteArray2;
  Num2: word;
  Temp6: TStr71;  { argument to WordAt }
  Value6: TStr13;
  Temp7: TByteArray30;  { argument to FindNext }
  Value7: byte;
  Temp8: TByteArray1;  { temp8 }
  Num3: word;
  Value8: byte;
  Value9: byte absolute Temp6;
  Temp9: TStr70 absolute Temp6;

begin
  if PFields4(HostArea15)^.f>PFields17(HostArea15)^.f then begin
    if PFields4(HostArea15)^.f=255 then begin
      exit;
    end;
    PFields4(HostArea15)^.f := 0;
    if PFields20(HostArea15)^.f<>0 then begin
      if HostArea8 then begin
        HostMailUpdateHostMail2(FormCounGetFormCoun(7));
      end;
      HostMailUpdateHostMail2(#13+PFields21(PPointer(HostArea15)^)^.f);
      repeat
        LastKey := GetWinPick10(HostMailWriteWrite(1));               { Check the keyboard input. }
        if LastKey=13 then begin
          LastKey := PFields22(HostArea15)^.f;
        end;
        if LastKeyCh=PFields23(HostArea15)^.f then begin
          FidoArea18 := true;
        end else if LastKeyCh=PFields24(HostArea15)^.f then begin
          PFields4(HostArea15)^.f := 255;
        end else if LastKeyCh=PFields25(HostArea15)^.f then begin
          if HostArea8 then begin
            HostMailUpdateHostMail2(FormCounGetFormCoun(7));
          end;
          HostMailUpdateHostMail2(#13+RepeatChar(32, 79)+#13);
          HostMailUpdateHostMail2(#13+PFields26(PPointer(HostArea15)^)^.f);
          if HostArea8 then begin
            HostMailUpdateHostMail2(FormCounGetFormCoun(14));
          end;
          Value9 := 0;
          PFields18(HostArea15)^.f := 1;
          HostMailGetHostMail3(Temp9, 78-PFields27(PPointer(HostArea15)^)^.f, 1);
          PFields18(HostArea15)^.f := 0;
          if Value9<>0 then begin
            Num2 := 0;
            Value7 := 1;
            while (PFields28(HostArea15)^.f<100) and (length(WordAt(Temp6, Value7))<>0) do begin
              { Start the directory search. }
              FindFirst(PFields29(HostArea15)^.f+WordAt(Temp6, Value7), 32, Temp7);
              while (PFields28(HostArea15)^.f<100) and (DosStatus=0) do begin
                Value8 := 0;
                for Num3 := 1 to PFields28(HostArea15)^.f do begin
                  if PItems(PFields30(HostArea15)^.f)^[Num3]=PFields29(HostArea15)^.f+Value6 then begin
                    Value8 := 1;
                  end;
                end;
                if Value8=0 then begin
                  inc(Num2);
                  inc(PFields28(HostArea15)^.f);
                  PItems(PFields30(HostArea15)^.f)^[PFields28(HostArea15)^.f] := PFields29(HostArea15)^.f+Value6;
                end;
                FindNext(Temp7);                                      { Continue the directory search. }
              end;
              inc(Value7);
            end;
            HostMailUpdateHostMail2(#13+RepeatChar(32, 79)+#13);
            if HostArea8 then begin
              HostMailUpdateHostMail2(FormCounGetFormCoun(7));
            end;
            HostMailUpdateHostMail2(#13+LongStr(Num2)+' '+PFields31(PPointer(HostArea15)^)^.f);
            LastKey := HostMailWriteWrite(1);
          end;
          HostMailUpdateHostMail2(#13+RepeatChar(32, 79)+#13);
          if HostArea8 then begin
            HostMailUpdateHostMail2(FormCounGetFormCoun(7));
          end;
          HostMailUpdateHostMail2(#13+PFields21(PPointer(HostArea15)^)^.f);
          if (LastKey<>291) and (LastKey<>4660) then begin            { Check the keyboard input. }
            LastKey := 0;
          end;
        end else if LastKeyCh=PFields32(HostArea15)^.f then begin
          LastKey := 4660;
        end;
      until (pos(LastKeyCh, PFields33(HostArea15)^.f)<>0) or ((LastKey=291) or (LastKey=4660));
      HostMailUpdateHostMail2(#13+RepeatChar(32, 79)+#13);
    end else begin
      if HostArea8 then begin
        HostMailUpdateHostMail2(FormCounGetFormCoun(7));
      end;
      HostMailUpdateHostMail2(#13+PFields34(PPointer(HostArea15)^)^.f);
      repeat
        LastKey := HostMailWriteWrite(1);                             { Check the keyboard input. }
        if LastKey=13 then begin
          LastKey := PFields35(HostArea15)^.f;
        end;
        if LastKeyCh=PFields36(HostArea15)^.f then begin
          FidoArea18 := true;
        end else if LastKeyCh=PFields37(HostArea15)^.f then begin
          PFields4(HostArea15)^.f := 255;
        end;
      until (pos(LastKeyCh, PFields38(HostArea15)^.f)<>0) or (LastKey=291);
      HostMailUpdateHostMail2(#13+RepeatChar(32, PFields39(PPointer(HostArea15)^)^.f)+'        '#13);
    end;
  end else begin
    inc(PFields4(HostArea15)^.f);
  end;
  if (LastKey<>291) and (LastKey<>4660) then begin                    { Check the keyboard input. }
    LastKey := 0;
  end;
end;


{ Associate a path with Temp14. }
procedure HostMailUpdateHostMail5(Arg6: string; Arg3: byte);
var
  Temp10: TByteArray128;  { temp10 }
  Value10: byte;
  Temp11: TByteArray1;  { temp11 }
  Num4: word;
  Num5: word;
  Temp12: TByteArray512;  { temp12 }
  Letter2: char;  { letter2 }
  Value11: byte;
  Temp13: string;  { temp13 }
  Temp14: TFields12 absolute Temp10;
  Temp15: TCharArray1 absolute Letter2;
  Value12: byte absolute Temp13;

  { Read a block from Temp14. }
  function HostMailReadMenu: boolean;

  begin
    if Num5>Num4 then begin
      blockread(Temp14, Temp12, 512, Num4);                           { Read the next block. }
      Num5 := 1;
    end;
    Letter2 := Temp15[Num5];
    HostMailReadMenu := Num5<=Num4;
    inc(Num5);
  end;


begin
  if not PFields3(HostArea15)^.f or GetApCom3(longint(EngArea8)) then begin
    Num5 := 513;
    Num4 := 0;
    Value11 := 0;
    FidoArea18 := false;
    PFields4(HostArea15)^.f := 0;
    Temp13 := HostMailGetHostMail(Arg6);
    if Value12<>0 then begin
      assign(Temp14, Temp13);                                         { Associate the file with its DOS name. }
      reset(Temp14, 1);
      if ioresult=0 then begin
        Value12 := 0;
        while not FidoArea18 and (LastKey<>291) do begin
          if GetHostMail then begin
            LastKey := HostMailWriteWrite(0);
          end;
          if HostMailReadMenu then begin
            if Value11<>0 then begin
              if Letter2='P' then begin
                { Extract the required part of the string. }
                Temp13 := Temp13+PadRight(copy(PFields29(HostArea15)^.f, 1, 50), 50);
                for Value10 := 1 to 48 do begin
                  HostMailReadMenu;
                end;
              end else if Letter2='T' then begin
                Temp13 := Temp13+PadRight(LongStr(HostMailGetHostMail2), 5);
                for Value10 := 1 to 3 do begin
                  HostMailReadMenu;
                end;
              end else if Letter2='X' then begin
                if HostMailReadMenu then begin
                  if Letter2='0' then begin
                    Temp13 := Temp13+PadRight(HostArea99, 8);
                    for Value10 := 1 to 5 do begin
                      HostMailReadMenu;
                    end;
                  end else if Letter2 in ['1'..'6'] then begin
                    Temp13 := Temp13+PadRight(CnstArea48View[ord(Letter2)-48].a, 8);
                    for Value10 := 1 to 5 do begin
                      HostMailReadMenu;
                    end;
                  end else begin
                    Temp13 := Temp13+'$X'+Letter2;
                  end;
                end else begin
                  Temp13 := Temp13+'$X';
                end;
              end else begin
                Temp13 := Temp13+'$'+Letter2;
              end;
              Value11 := 0;
            end else if Letter2='$' then begin
              Value11 := 1;
            end else begin
              Temp13 := Temp13+Letter2;
            end;
            if Value12>128 then begin
              if Arg3<>0 then begin
                while pos(#13#10, Temp13)<>0 do begin                 { Locate the text in the string. }
                  Value10 := pos(#13#10, Temp13);
                  HostMailUpdateHostMail2(copy(Temp13, 1, Value10+1));
                  delete(Temp13, 1, Value10+1);
                  HostMailUpdateHostMail4;
                  if FidoArea18 then begin
                    Value12 := 0;
                  end;
                end;
                HostMailUpdateHostMail2(Temp13);
              end else begin
                HostMailUpdateHostMail2(Temp13);
              end;
              Value12 := 0;
            end;
          end else begin
            FidoArea18 := true;
          end;
        end;
        if Value12<>0 then begin
          HostMailUpdateHostMail2(Temp13);
        end;
        close(Temp14);                                                { Release the file handle. }
        NodeArea8 := ioresult;
      end;
    end else if Arg3=0 then begin
      HostMailUpdateHostMail2(Arg6+' menu not found'+#13#10);
    end;
  end;
end;


{ Call HostMailUpdateHostMail2 and HostMailGetHostMail3. }
procedure HostMailUpdateHostMail6(Arg4: TStr80; var Arg2; Arg5: byte; Arg6: byte; Arg3: byte);

begin
  if LastKey<>291 then begin                                          { Check the keyboard input. }
    if HostArea8 then begin
      HostMailUpdateHostMail2(FormCounGetFormCoun(Arg6));
    end;
    HostMailUpdateHostMail2(#13+Arg4);
    if HostArea8 then begin
      HostMailUpdateHostMail2(FormCounGetFormCoun(Arg6+8));
    end;
    HostMailGetHostMail3(TStr80(Arg2), Arg5, Arg3);
    HostMailUpdateHostMail2(#13#10);
  end;
end;


{ Call HostMailUpdateHostMail2 and HostMailUpdateHostMail5. }
procedure HostMailUpdateUser;

begin
  if PFields28(HostArea15)^.f>0 then begin
    if HostArea8 then begin
      HostMailUpdateHostMail2(FormCounGetFormCoun(12));
    end;
    HostMailUpdateHostMail2(#13#10+PFields41(PPointer(HostArea15)^)^.f);
  end;
  if HostArea8 then begin
    HostMailUpdateHostMail2(FormCounGetFormCoun(14));
  end;
  HostMailUpdateHostMail2(#13#10+PFields42(PPointer(HostArea15)^)^.f);
  LastKey := HostMailWriteWrite(1);                                   { Check the keyboard input. }
  HostMailUpdateHostMail2(#13#10);
  if LastKeyCh=PFields43(HostArea15)^.f then begin
    HostMailUpdateHostMail5('GOODBYE', 0);
    ApComUpdateApCom13(EngArea8, Secs2Tics(5));
    WaitTicks(300);
    if PFields3(HostArea15)^.f then begin
      ReportDialogsCarrier2(0);
    end;
    RunTermEng3('User off-line');
    LastKey := 291;                                                   { Check the keyboard input. }
  end;
end;


{ Return (Value13<>0) and ((Value14<>0) and (Value13>=Value14)). }
function HostMailGetHostMail4(Arg3: char): boolean;
var
  Temp: TStr20;  { argument to pos }
  Value13: byte;
  Value14: byte;

begin
  Temp := 'NP123456789CS';
  Value13 := pos(PFields14(HostArea15)^.f, Temp);                     { Locate the text in the string. }
  Value14 := pos(Arg3, Temp);
  HostMailGetHostMail4 := (Value13<>0) and ((Value14<>0) and (Value13>=Value14));
end;


{ Call HostMailUpdateHostMail6 and HostMailUpdateHostMail2. }
procedure HostMailUpdateHostMail7;
var
  Temp16: TStr25;  { argument to UpdateApmiApmo4 }
  Value15: byte absolute Temp16;

begin
  repeat
    Value15 := 0;
    repeat
      PbFiArea2 := chr(0);
      HostMailUpdateHostMail6(PFields44(PPointer(HostArea15)^)^.f, PbFiArea2Text, 24, 3, 2);
      if PbFiArea2<#4 then begin
        HostMailUpdateHostMail2(PFields45(PPointer(HostArea15)^)^.f+#13#10);
      end else if not DialogsAllocBufferPassword(PbFiArea2Text, 255, 0) then begin
        HostMailUpdateHostMail2(PFields46(PPointer(HostArea15)^)^.f+#13#10);
        PbFiArea2 := chr(0);
      end;
    until (PbFiArea2>=#4) or (LastKey=291);                           { Check the keyboard input. }
    HostMailUpdateHostMail6(PFields47(PPointer(HostArea15)^)^.f, Value15, 24, 3, 2);
    if (LastKey<>291) and (UpdateApmiApmo4(PbFiArea2Text)<>UpdateApmiApmo4(Temp16)) then begin
      HostMailUpdateHostMail2(PFields48(PPointer(HostArea15)^)^.f+#13#10);
      WaitTicks(100);
    end;
  until (Temp16=PbFiArea2Text) or (LastKey=291);
  if LastKey<>291 then begin
    PFields49(HostArea15)^.f := PbFiArea2Text;
  end;
end;


{ Call HostMailUpdateHostMail2 and HostMailUpdateHostMail6. }
procedure HostMailUpdateHostMail8;

begin
  repeat
    HostMailUpdateHostMail2(#13#10);
    HostMailUpdateHostMail6(PFields50(PPointer(HostArea15)^)^.f, PFields51(HostArea15)^.f, 50, 7, 0);
    repeat
      HostMailUpdateHostMail6(PFields52(PPointer(HostArea15)^)^.f, PFields53(HostArea15)^.f, 50, 7, 0);
    until (LastKey=291) or (PFields53(HostArea15)^.f<>0);             { Check the keyboard input. }
    HostMailUpdateHostMail6(PFields54(PPointer(HostArea15)^)^.f, PFields55(HostArea15)^.f, 50, 7, 0);
    HostMailUpdateHostMail6(PFields56(PPointer(HostArea15)^)^.f, PFields57(HostArea15)^.f, 50, 7, 0);
    repeat
      HostMailUpdateHostMail6(PFields58(PPointer(HostArea15)^)^.f, PFields59(HostArea15)^.f, 25, 7, 0);
    until (LastKey=291) or (PFields59(HostArea15)^.f<>0);
    repeat
      HostMailUpdateHostMail6(PFields60(PPointer(HostArea15)^)^.f, PFields61(HostArea15)^.f, 25, 7, 0);
    until (LastKey=291) or (PFields61(HostArea15)^.f<>0);
    if HostArea8 then begin
      HostMailUpdateHostMail2(FormCounGetFormCoun(11));
    end;
    HostMailUpdateHostMail2(#10#13+PFields62(PPointer(HostArea15)^)^.f);
    if HostArea8 then begin
      HostMailUpdateHostMail2(FormCounGetFormCoun(3));
    end;
    repeat
      LastKey := HostMailWriteWrite(1);                               { Check the keyboard input. }
    until (LastKey=291) or ((LastKeyCh=PFields63(HostArea15)^.f) or (LastKeyCh=PFields64(HostArea15)^.f));
    if LastKey<>291 then begin
      HostMailUpdateHostMail2(LastKeyCh+#13#10);
    end;
  until (LastKeyCh=PFields64(HostArea15)^.f) or (LastKey=291);
end;


{ Update Letter. }
procedure HostMailUpdateHostMail9(var Arg3);
var
  Letter: byte;  { pos result }
  Value5: char;

begin
  if TFields65(Arg3).f=0 then begin
    Value5 := char(Arg3);
    Letter := pos(Value5, PFields66(HostArea15)^.f);                  { Locate the text in the string. }
    if Letter<>0 then begin
      word(Arg3) := PFields67(HostArea15)^.f[Letter];
    end else begin
      word(Arg3) := 0;
    end;
    if word(Arg3)=255 then begin
      word(Arg3) := 0;
    end;
  end;
end;


{ Call UpdateHostMail and HostMailUpdateHostMail2. }
procedure HostMailUpdateHostMail10;

begin
  if HostMessGetHostMess(PFields68(HostArea15)^.f) then begin
    UpdateHostMail;
    HostMailUpdateHostMail2(PFields69(PPointer(HostArea15)^)^.f+#13#10);
    if PFields28(HostArea15)^.f>0 then begin
      HostMailUpdateHostMail2(LongStr(word(PFields28(HostArea15)^.f))+' '+PFields70(PPointer(HostArea15)^)^.f+#13#10);
    end;
    HostMailUpdateHostMail2(#10);
    PbFiArea2 := chr(0);
    if HostArea8 then begin
      HostMailUpdateHostMail2(FormCounGetFormCoun(3));
    end;
    HostMailUpdateHostMail2('Files: ');
    if HostArea8 then begin
      HostMailUpdateHostMail2(FormCounGetFormCoun(11));
    end;
    PFields18(HostArea15)^.f := 1;
    HostMailGetHostMail3(PbFiArea2Text, 70, 1);
    PFields18(HostArea15)^.f := 0;
    HostMailUpdateHostMail2(#13#10#10);
    HostMessUpdateHostMess(PFields29(HostArea15)^.f, PbFiArea2Text);
  end;
end;


{ Associate a path with PbFiArea18. }
procedure HostMailUpdateHostMail12;
var
  Num2: longint;
  Total: longint;  { total }
  Value16: byte;
  Temp17: TByteArray1;  { temp17 }
  Value17: byte;
  Temp18: TStr50;  { temp18 }
  Temp19: TByteArray1;  { temp19 }
  Temp20: TStr24;  { temp20 }
  Value18: byte;
  Value6: byte;
  Temp21: TStr21;  { temp21 }
  Value19: byte;
  Value20: byte;
  Value21: byte absolute Temp18;
  Value22: byte absolute Temp20;

  { Call PFields6 and SeekWrite. }
  procedure HostMailUpdateError(Arg13: byte);

  begin
    if Arg13=0 then begin
      PFields6(HostArea15)^.f := MenuFmtGetMenuFmt7-PFields5(HostArea15)^.f+PFields6(HostArea15)^.f;
      if PFields13(HostArea15)^.f>=0 then begin
        SeekWrite(PFields9(HostArea15)^.f, PFields13(HostArea15)^.f, PByte(HostArea14)^);
      end;
      UpdateHostUser(1, PByte(HostArea14)^);
    end;
    CloseWindow;
    if HostArea46<>0 then begin
      PFields71(HostArea15)^.f := HostArea60;
      HostArea60 := 0;
      if not RunExternalProgram('', HostArea46Text, 0, 0, 1) then begin
        TermKeysUpdateTermKeys19('Error running after user program', 1);
      end;
      HostArea60 := PFields71(HostArea15)^.f;
    end;
  end;


  { Call HostMailUpdateHostMail2. }
  procedure HostMailUpdateHostMail11;

  begin
    HostMailUpdateHostMail2(#12#13#13+GetStrUtil14('∂¶$yÊ()‡˙'#27, 30239, -1161950273)+FidoArea15+#13#10+
  '**EMSI_REQA77E'#13+
    '              '#13);
    HostMailUpdateHostMail2(#13#10'Press ESC twice for BBS'#13#10);
  end;


  { Associate a path with PbFiArea18. }
  procedure HostMailSetFile(Arg13: TStr79);
  var
    ArgView3: TFields65 absolute Arg13;

  begin
    if ArgView3.f=38 then begin
      Arg13 := WordAt(Arg13, 1);
      delete(Arg13, 1, 1);                                            { Remove characters from the string. }
      HostMailUpdateHostMail5(Arg13, 1);
      HostMailUpdateHostMail3;
    end else begin
      HostMessWriteWrite2;
      if not RunExternalProgram('', Arg13, 0, 0, 1) then begin
        HostMailUpdateHostMail2(#13#10'Error running program'#13#10);
      end;
    end;
  end;


begin
  if HostArea13<>nil then begin
    DialArea21 := longint(HostArea13);
  end;
  RunTermEng3('Speed: '+LongStr(DialArea21));
  FidoArea8 := false;
  PFields5(HostArea15)^.f := MenuFmtGetMenuFmt7;
  PbFiArea2 := chr(0);
  for CallArea4 := 1 to paramcount do begin
    PbFiArea2Text := PbFiArea2Text+UpdateApmiApmo4(paramstr(CallArea4))+' ';
  end;
  PFields8(HostArea15)^.f := 0;
  if pos('/TIME:', PbFiArea2Text)<>0 then begin                       { Locate the text in the string. }
    PFields8(HostArea15)^.f := LeadingNumber(copy(PbFiArea2Text, pos('/TIME:', PbFiArea2Text)+6, 5));
  end;
  fillchar(PFields9(HostArea15)^.f, 512, 0);
  PFields72(HostArea15)^.f := 1;
  PFields73(HostArea15)^.f := 1;
  HostMailUpdateHangup;
  OpenWindow(1, 1, ScreenCols, char(ord(ScreenRows)-1), UserArea26, UserArea28, 0, 0, UserArea27, '');
  RunWindows3;
  UpdateHostMail;
  PFields17(HostArea15)^.f := 20;
  if PFields3(HostArea15)^.f and (HostArea71<>0) then begin
    HostMailUpdateHostMail11;
    Value20 := 0;
    Value6 := 0;
    Value19 := 2;
    StartClock(1);                                                    { Mark the start of the interval. }
    LastKey := 0;
    while (LastKey<>291) and ((ElapsedSecs(1)<20) and ((Value19>0) and (GetApCom3(longint(EngArea8)) and (Value6=0)))) do
  begin
      LastKey := 0;
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;
        if LastKey=291 then begin
          ReportDialogsCarrier2(0);
        end;
      end else if CompArea5(EngArea8)<>0 then begin
        TermEngGetTermEng9(HostArea12);
        LastKey := ord(HostArea12);                                   { Check the keyboard input. }
        if pos('**EMSI_INQC816', UpdateApmiApmo4(HostLine))<>0 then begin
          Value6 := 1;
        end;
      end;
      if LastKey=27 then begin
        dec(Value19);
      end;
      if (Value20=0) and (ElapsedSecs(1)>12) then begin
        Value20 := 1;
        HostMailUpdateHostMail11;
      end;
    end;
    if Value6<>0 then begin
      RunTermEng3('Incoming mail');
      DrawWindows(1, 1, ord(ScreenCols), 3, ProtArea10, 3, 1);
      { Display the text with its screen attribute. }
      WriteColourAt(CentreCol-14, 2, NodeArea11, 'INCOMING MAILSESSION STARTED');
      UserArea76 := UserArea28;
      UpdateOpCrt9(1, 4, ord(ScreenCols), ord(ScreenRows));
      FidoMailClearError(Temp21);
      HostModeWriteWrite4('Mail: '+Temp21, 0);
      RunTermEng3('Mailsession ends');
      if not FidoArea8 then begin
        HostMailUpdateError(1);
        exit;
      end else begin
        WaitTicks(200);
      end;
    end;
  end;
  if PFields74(HostArea15)^.f=0 then begin
    RunTermEng3('User not allowed in during event');
    HostMailUpdateHostMail2(#13#10+PFields75(PPointer(HostArea15)^)^.f+#13#10);
    WaitTicks(150);
    if PFields3(HostArea15)^.f then begin
      ReportDialogsCarrier2(0);
    end;
    CloseWindow;
  end else begin
    HostNewsSetReset;
    HostArea14 := nil;
    HostArea14 := new(PObjectView, InitHostUser2(HostArea29+'T-USERS.BBS'));
    if HostArea14<>nil then begin
      PFields10(HostArea15)^.f := 0;
      TermEngClearBuffer;
      RunTermEng3('User online');
      if PFields3(HostArea15)^.f then begin
        HostArea8 := false;
        PutString(EngArea8, #27'[6n');
        StartClock(8);                                                { Mark the start of the interval. }
        Value21 := 0;
        while (ElapsedSecs(8)<7) and (not HostArea8 and GetApCom3(longint(EngArea8))) do begin
          if TermEngGetTermEng9(InfoArea4) and (Value21<40) then begin
            Temp18 := Temp18+InfoArea4;
            if (pos(#27'[', Temp18)<>0) and (pos('R', Temp18)<>0) then begin
              HostArea8 := true;
            end;
          end;
        end;
      end else begin
        HostArea8 := true;
      end;
      if PFields3(HostArea15)^.f then begin
        PutString(EngArea8, #13#13#13'TQ'#8#8);
      end;
      StartClock(8);                                                  { Mark the start of the interval. }
      HostMailUpdateHostMail5('WELCOME', 0);
      if HostArea8 then begin
        HostMailUpdateHostMail2(FormCounGetFormCoun(7));
      end;
      HostMailUpdateHostMail2(GetStrUtil14('∂¶$yÊ()‡˙'#27, 30239, -1161950273)+FidoArea15+GetStrUtil14('-wC€*ƒ<·ë', 33130,
  -1161939525)+#13#10);
      HostMailUpdateHostMail2(RepeatChar(ord(CallArea16), 24)+#13#10#13#10);
      if PFields3(HostArea15)^.f then begin
        while ElapsedSecs(8)<2 do begin
        end;
        while CompArea5(EngArea8)<>0 do begin
          TermEngGetTermEng9(HostArea12);
        end;
        CallArea4 := pos('T001', HostLine);                          { Locate the text in the string. }
        if CallArea4<>0 then begin
          Temp18 := copy(HostLine, CallArea4, 50);
          Temp18 := copy(Temp18, pos(';+', Temp18)+1+1, 8);
          if VideHelpGetVideHelp(TermKeysGetTermKeys35)=Temp18 then begin
            UpdateHostMail;
            HostMailUpdateHostMail2(GetStrUtil14('Ùú.'#29'í'#9'ÑpJ#/='#6'“ƒ{´˛#'#12'f–±l:1'#15#11'˝'#10#9'»„('#8#1'9·',
  10608,
    -1161922394)+#13#10#10);
            HostMailUpdateHostMail2(GetStrUtil14(
    'ïö@q—c¢†ÛÄ'#11'Zo%RU⁄≈ÏŸ'#27'€Yüdæì'#15'èY'#5'2óX«Oñ'#15'E'#20'qX'#15'%Í'#25#5#5#4'øFŒ®A', 87322, -1161905979)+
    #13#10#10);
            HostMailUpdateHostMail2(GetStrUtil14(']#9"HE¬R«*È Ø–ddØ/Xq1«yp6jIÔˆÓc¶¶ıo∑N†ü€∞5$eRFsˆÒ?ú°+®', 5262,
  -1161918372)+#13#10);
            HostMailUpdateHostMail2(GetStrUtil14('`Pìdßc©©Ñ'#2'} å2 Ø'#6'ÿºN¶''kqÁ….'#21#14'¬í–#Ú'#7'iï(ªﬂ—^æ‘©'#10'mø',
  75191,
    -1161907596)+#13#10#10);
            WaitTicks(300);
            HostMailUpdateHostMail2(GetStrUtil14(
  'NÖ&Ü;!Ãîƒ'#7'Ë„Û»jı•'#7'‡ÿÖóW'#0#7'[≈ó'#26'AÅ7éG˘≤ï'#1'ù'#15'»:fø7œé˝¯œfó6', 56488,
    -1161904311)+#13#10#10);
            CallArea4 := 30;
            repeat
              HostMailUpdateHostMail2(#13+NumberField(CallArea4, 2));
              WaitTicks(100);
              dec(CallArea4);
            until CallArea4=0;
            HostMailUpdateHostMail2(#13#10);
          end;
        end;
      end;
      if SetuArea10=139 then begin
        if StarArea12=0 then begin
          HostMailUpdateHostMail2(GetStrUtil14('>†fã©é2≈\ºI˘èbπVÄ', 98498, -1161945329));
          if KeysArea31+21<KeysArea23 then begin
            HostMailUpdateHostMail2('Expired '+LongStr(KeysArea23-KeysArea31)+' days');
          end else begin
            HostMailUpdateHostMail2(LongStr(KeysArea31+21-KeysArea23)+' days left');
          end;
          HostMailUpdateHostMail2(')'#13#10);
        end;
      end else begin
        PbFiArea2Text := GetKeyTables(1, 1);
        if pos('/', PbFiArea2Text)<>0 then begin                      { Locate the text in the string. }
          delete(PbFiArea2Text, 1, pos('/', PbFiArea2Text));
        end;
        PbFiArea2Text := TrimLeft(PbFiArea2Text);
        HostMailUpdateHostMail2(GetStrUtil14(' T÷v®≥Z'#13'P¬|R‰¸', 63537, -1161950762)+PbFiArea2Text+#13#10);
      end;
      PFields16(HostArea15)^.f := 0;
      HostArea9 := 0;
      if HostArea97<>0 then begin
        HostMailUpdateHostMail2('**EMSI_IRQ8E08'#13#13'              '#13);
      end;
      PFields13(HostArea15)^.f := -1;
      Value16 := 0;
      LastKey := 0;                                                   { Check the keyboard input. }
      PFields7(HostArea15)^.f := 15;
      while (Value16<3) and ((PFields13(HostArea15)^.f=(-1)) and (LastKey<>291)) do begin
        PbFiArea2 := chr(0);
        while (PbFiArea2=#0) and (LastKey<>291) do begin
          if HostArea8 then begin
            HostMailUpdateHostMail2(FormCounGetFormCoun(3));
          end;
          HostMailUpdateHostMail2(#13#10+PString(PPointer(HostArea15)^)^);
          TermEngClearBuffer;
          if (HostArea97<>0) and PFields3(HostArea15)^.f then begin
            PFields16(HostArea15)^.f := 1;
          end;
          if HostArea8 then begin
            HostMailUpdateHostMail2(FormCounGetFormCoun(11));
          end;
          HostMailGetHostMail3(PbFiArea2Text, 51, 0);
          PFields16(HostArea15)^.f := 0;
          PbFiArea2Text := TrimLeft(TrimRight(PbFiArea2Text));
          if PbFiArea2<>#0 then begin
            RunTermEng3('Name entered: '+PbFiArea2Text);
          end else begin
            PFields9(HostArea15)^.f := 'Disappeared';
          end;
        end;
        if PbFiArea2<>#0 then begin
          Total := GetCopy(PByte(HostArea14)^);
          for Num2 := 0 to Total-1 do begin
            SeekRead(PFields9(HostArea15)^.f, Num2, PByte(HostArea14)^);
            if (PFields76(HostArea15)^.f and 1=0) and (UpdateApmiApmo4(PbFiArea2Text)=UpdateApmiApmo4(PFields9(
  HostArea15)^.f)) then begin
              PFields13(HostArea15)^.f := Num2;
              break;
            end;
          end;
          if PFields13(HostArea15)^.f=(-1) then begin
            ImpoArea3 := 0;
            CallArea4 := 1;
            while length(WordAt(PbFiArea2Text, ord(CallArea4Ch)))<>0 do begin
              if length(WordAt(PbFiArea2Text, ord(CallArea4Ch)))=1 then begin
                PbFiArea2 := chr(0);
                ImpoArea3 := 0;
              end else begin
                ImpoArea3Text := ImpoArea3Text+WordAt(PbFiArea2Text, ord(CallArea4Ch))+' ';
              end;
              inc(CallArea4);
            end;
            PbFiArea2Text := TrimLeft(TrimRight(ImpoArea3Text));
            if (HostArea11='.') or (PbFiArea2View[ord(PbFiArea2)]='.') then begin
              PbFiArea2 := chr(0);
            end;
            { Locate the text in the string. }
            if (pos('@', PbFiArea2Text)<>0) and (pos('.', PbFiArea2Text)>pos('@', PbFiArea2Text)) then begin
            end else if CallArea4<=2 then begin
              PbFiArea2 := chr(0);
            end else begin
              PbFiArea2Text := StrUtilGetStrUtil42(PbFiArea2Text);
            end;
            if PbFiArea2<>#0 then begin
              fillchar(PFields9(HostArea15)^.f, 512, 0);
              PFields72(HostArea15)^.f := 1;
              PFields73(HostArea15)^.f := 1;
              Value16 := 0;
              if HostArea28<>0 then begin
                HostMailUpdateHostMail5('NEWUSER', 1);
              end else begin
                HostMailUpdateHostMail5('CLOSED', 1);
              end;
              if HostArea8 then begin
                HostMailUpdateHostMail2(FormCounGetFormCoun(3));
              end;
              HostMailUpdateHostMail2(#13#10+PFields77(PPointer(HostArea15)^)^.f);
              if HostArea8 then begin
                HostMailUpdateHostMail2(FormCounGetFormCoun(11));
              end;
              HostMailUpdateHostMail2('"'+PbFiArea2Text+'"'+#13#10#10);
              if HostArea8 then begin
                HostMailUpdateHostMail2(FormCounGetFormCoun(3));
              end;
              HostMailUpdateHostMail2(PFields78(PPointer(HostArea15)^)^.f);
              if HostArea8 then begin
                HostMailUpdateHostMail2(FormCounGetFormCoun(11));
              end;
              repeat
                LastKey := HostMailWriteWrite(1);                     { Check the keyboard input. }
              until (LastKey=291) or ((LastKeyCh=PFields79(HostArea15)^.f) or ((LastKeyCh=PFields80(HostArea15)^.f) or (
  LastKey=13)));
              if LastKey<>291 then begin
                HostMailUpdateHostMail2(LastKeyCh+#13#10);
              end;
              if (LastKeyCh=PFields80(HostArea15)^.f) or (LastKey=13) then begin
                PFields13(HostArea15)^.f := -2;
              end;
            end;
          end;
        end;
        inc(Value16);
      end;
      { Check the keyboard input. }
      if (PFields13(HostArea15)^.f>=0) and (LastKey<>291) then begin
        if PFields81(HostArea15)^.f<>0 then begin
          Value16 := 0;
          FidoArea18 := false;
          repeat
            if (HostArea9<>0) and (HostArea19<>0) then begin
              Temp20 := HostArea19View;
              HostArea19 := 0;
            end else begin
              Value22 := 0;
            end;
            while (Value22=0) and (LastKey<>291) do begin             { Check the keyboard input. }
              if HostArea8 then begin
                HostMailUpdateHostMail2(FormCounGetFormCoun(3));
              end;
              HostMailUpdateHostMail2(#13#10+PFields82(PPointer(HostArea15)^)^.f);
              if HostArea8 then begin
                HostMailUpdateHostMail2(FormCounGetFormCoun(11));
              end;
              TermEngClearBuffer;
              HostMailGetHostMail3(Temp20, 30, 2);
            end;
            if UpdateApmiApmo4(Temp20)=UpdateApmiApmo4(PFields49(HostArea15)^.f) then begin
              FidoArea18 := true;
            end;
            inc(Value16);
          until FidoArea18 or ((Value16>=3) or (LastKey=291));        { Check the keyboard input. }
          if not FidoArea18 or (LastKey=291) then begin
            RunTermEng3('Password error, disconnecting');
            HostMailUpdateHostMail2(#13#10+PFields83(PPointer(HostArea15)^)^.f+#13#10);
            WaitTicks(100);
            if PFields3(HostArea15)^.f then begin
              ReportDialogsCarrier2(0);
            end;
            HostMailUpdateError(0);
            exit;
          end;
        end;
      end else if (PFields13(HostArea15)^.f<0) and (LastKey<>291) then begin
        if (PFields13(HostArea15)^.f=(-2)) and (HostArea28<>0) then begin
          if (SetuArea10<>187) and ((StarArea12=0) and (TermKeysGetTermKeys36>21)) then begin
            if HostArea8 then begin
              HostMailUpdateHostMail2(FormCounGetFormCoun(11));
            end;
            HostMailUpdateHostMail2(#13#10'No more new users allowed by using Terminate evaluation copy'#13#10);
            RunTermEng4;
            WaitTicks(100);
            RunTermEng4;
            if PFields3(HostArea15)^.f then begin
              ReportDialogsCarrier2(0);
            end;
            HostMailUpdateError(0);
            exit;
          end;
          PFields9(HostArea15)^.f := PbFiArea2Text;
          PFields15(HostArea15)^.f := HostArea43;
          PFields7(HostArea15)^.f := HostArea44;
          if HostArea45>0 then begin
            PFields84(HostArea15)^.f := DosUtil8GetDosUtil85+HostArea45;
          end;
          PFields85(HostArea15)^.f := DosUtil8GetDosUtil85;
          HostMailUpdateHostMail2(#10);
          if HostArea9<>0 then begin
            PFields55(HostArea15)^.f := HostArea16;
            PFields86(HostArea15)^.f := HostArea17;
            PFields87(HostArea15)^.f := HostArea18;
            HostArea19 := 0;
          end;
          HostMailUpdateHostMail7;
          if HostArea64=0 then begin
            HostMailUpdateHostMail8;
          end;
          if LastKeyCh=PFields64(HostArea15)^.f then begin
            PFields13(HostArea15)^.f := Total;
          end;
        end else begin
          RunTermEng3('Closed system, disconnecting');
          if HostArea8 then begin
            HostMailUpdateHostMail2(FormCounGetFormCoun(11));
          end;
          if LastKey<>291 then begin                                  { Check the keyboard input. }
            HostMailUpdateHostMail2(#13#10+PFields88(PPointer(HostArea15)^)^.f+#13#10);
          end;
          WaitTicks(100);
          if PFields3(HostArea15)^.f then begin
            ReportDialogsCarrier2(0);
          end;
          HostMailUpdateError(0);
          exit;
        end;
      end;
      if (PFields89(HostArea15)^.f>0) and not ReportHostModePassword2 then begin
        if PFields3(HostArea15)^.f then begin
          ReportDialogsCarrier2(0);
        end;
        HostMailUpdateError(0);
      end else begin
        HostModeWriteWrite4('User: '+PFields9(HostArea15)^.f, 0);
        HostMessReadReset(PFields9(HostArea15)^.f, 0);
        HostMessSetClose(PFields9(HostArea15)^.f);
        if (PFields84(HostArea15)^.f>0) and (DosUtil8GetDosUtil85>=PFields84(HostArea15)^.f) then begin
          if HostArea42 in [1..3] then begin
            PFields84(HostArea15)^.f := 0;
          end;
          HostMailUpdateHostMail5('EXPIRE', 1);
          case HostArea42 of
            0: begin
            end;
            1: begin
              PFields15(HostArea15)^.f := chr(78);
            end;
            2: begin
              PFields15(HostArea15)^.f := HostArea43;
              PFields7(HostArea15)^.f := HostArea44;
            end;
            3: begin
              PFields76(HostArea15)^.f := PFields76(HostArea15)^.f or 1;
              HostMailUpdateHostMail2(PFields90(PPointer(HostArea15)^)^.f+#13#10);
              WaitTicks(200);
              ReportDialogsCarrier2(0);
              LastKey := 291;                                         { Check the keyboard input. }
            end;
          end;
          HostMailUpdateHostMail3;
        end;
        if (DosUtil8GetDosUtil85<>PFields91(HostArea15)^.f) or (PFields76(HostArea15)^.f and 2=2) then begin
          PFields6(HostArea15)^.f := 0;
        end;
        if (PFields7(HostArea15)^.f>0) and (PFields6(HostArea15)^.f>=PFields7(HostArea15)^.f) then begin
          if HostArea8 then begin
            HostMailUpdateHostMail2(FormCounGetFormCoun(14));
          end;
          HostMailUpdateHostMail2(PFields92(PPointer(HostArea15)^)^.f+#13#10);
          WaitTicks(200);
          ReportDialogsCarrier2(0);
          LastKey := 291;                                             { Check the keyboard input. }
        end;
        PFields91(HostArea15)^.f := DosUtil8GetDosUtil85;
        PFields93(HostArea15)^.f := MenuFmtGetMenuFmt7;
        PFields10(HostArea15)^.f := 1;
        PFields14(HostArea15)^.f := PFields15(HostArea15)^.f;
        if HostArea8 then begin
          HostMailUpdateHostMail2(FormCounGetFormCoun(14));
        end;
        if PFields14(HostArea15)^.f='S' then begin
          HostMailUpdateHostMail2(#13#10'Welcome supervisor, you have total access to this computer'#13#10);
          RunTermEng3('Supervisor status');
        end else begin
          HostMailUpdateHostMail2(#13#10+PFields94(PPointer(HostArea15)^)^.f);
          if HostArea8 then begin
            HostMailUpdateHostMail2(FormCounGetFormCoun(11));
          end;
          HostMailUpdateHostMail2(ClearWrite(PFields15(HostArea15)^.f)+' access'#13#10);
          RunTermEng3(ClearWrite(PFields15(HostArea15)^.f)+' status');
        end;
        WaitTicks(50);
        if SetuArea57<>0 then begin
          TermKeysSetWrite(0);
        end;
        HostMailUpdateHangup;
        if (LastKey<>291) and (HostArea77<>0) then begin              { Check the keyboard input. }
          HostMailSetFile(HostArea77Text);
        end;
        HostMailUpdateHostMail5('NEWS', 1);
        HostMailUpdateHostMail3;
        if (StarArea12<>0) and (PFields15(HostArea15)^.f='S') then begin
          if HostArea8 then begin
            HostMailUpdateHostMail2(FormCounGetFormCoun(14));
          end;
          HostMailUpdateHostMail2(
  #13#10#10'!!! Note that Supervisor access only is available in Terminate PROFESSIONAL !!!'#13#10);
          if PFields3(HostArea15)^.f then begin
            PFields14(HostArea15)^.f := chr(78);
          end;
        end;
        if PFields95(HostArea15)^.f=0 then begin
          PFields29(HostArea15)^.f := ApmiApmoGetApmiApmo9(FExpand(HostArea31));
          PFields96(HostArea15)^.f := ApmiApmoGetApmiApmo9(FExpand(HostArea32));
        end else begin
          PFields29(HostArea15)^.f := ApmiApmoGetApmiApmo9(FExpand(PFields97(HostArea15)^.f));
          PFields96(HostArea15)^.f := PFields29(HostArea15)^.f;
        end;
        if (LastKey<>291) and (HostArea78<>0) then begin              { Check the keyboard input. }
          HostMailSetFile(HostArea78Text);
        end;
        if HostArea61>0 then begin
          SetMenu(1, '', 1);
        end;
        if (LastKey<>291) and (HostArea79<>0) then begin
          HostMailSetFile(HostArea79Text);
        end;
        repeat
          HostMailUpdateHangup;
          case PFields14(HostArea15)^.f of
            #83: begin
              HostMailUpdateHostMail5('SUPERVIS', 0);
            end;
            #67: begin
              HostMailUpdateHostMail5('COSYSOP', 0);
            end;
            #80, #49..#57: begin
              HostMailUpdateHostMail5('PRIV', 0);
            end;
          else
            HostMailUpdateHostMail5('NORMAL', 0);
          end;
          LastKey := HostMailWriteWrite(1);                           { Check the keyboard input. }
          HostMailUpdateHostMail9(LastKey);
          case LastKey of
            79: begin
              HostArea8 := not HostArea8;
              if HostArea8 then begin
                HostMailUpdateHostMail2(FormCounGetFormCoun(14));
                HostMailUpdateHostMail2(#13#10'ANSI enabled'#13#10);
                WaitTicks(100);
              end else begin
                HostMailUpdateHostMail2(FormCounGetFormCoun(7));
                HostMailUpdateHostMail2(#13#10'ANSI disabled'#13#10);
                WaitTicks(100);
              end;
            end;
            67: begin
              if HostArea8 then begin
                HostMailUpdateHostMail2(FormCounGetFormCoun(14));
              end;
              HostMailUpdateHostMail2(#13#10+PFields98(PPointer(HostArea15)^)^.f+#13#10);
              RunTermEng3('Wants chat');
              if HostArea34<>0 then begin
                TermKeysUpdateTransfer(0);
              end;
              WaitTicks(100);
            end;
            66: begin
              SetHostMess;
            end;
            80: begin
              SetMenu(1, '', 1);
            end;
            83: begin
              if PFields76(HostArea15)^.f and 2=0 then begin
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(14));
                end;
                HostMailUpdateHostMail2(#13#10#10+PFields99(PPointer(HostArea15)^)^.f+#13#10#10);
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(11));
                end;
                HostMailUpdateHostMail2('(1) ');
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(3));
                end;
                HostMailUpdateHostMail2(PFields100(PPointer(HostArea15)^)^.f+#13#10);
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(11));
                end;
                HostMailUpdateHostMail2('(2) ');
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(3));
                end;
                HostMailUpdateHostMail2(PFields101(PPointer(HostArea15)^)^.f+#13#10);
                LastKey := HostMailWriteWrite(1);                     { Check the keyboard input. }
                if LastKey=49 then begin
                  PbFiArea2 := chr(0);
                  if HostArea8 then begin
                    HostMailUpdateHostMail2(FormCounGetFormCoun(3));
                  end;
                  HostMailUpdateHostMail6(PFields102(PPointer(HostArea15)^)^.f, PbFiArea2Text, 24, 3, 2);
                  if PbFiArea2Text<>PFields49(HostArea15)^.f then begin
                    if HostArea8 then begin
                      HostMailUpdateHostMail2(FormCounGetFormCoun(15));
                    end;
                    HostMailUpdateHostMail2(PFields103(PPointer(HostArea15)^)^.f+#13#10);
                    WaitTicks(100);
                  end else begin
                    HostMailUpdateHostMail7;
                  end;
                end else if LastKey=50 then begin
                  HostMailUpdateHostMail8;
                end;
              end;
            end;
            77: begin
              UpdateHostMail;
              if HostArea8 then begin
                HostMailUpdateHostMail2(FormCounGetFormCoun(14));
              end;
              HostMailUpdateHostMail2(#13#10#10+PFields104(PPointer(HostArea15)^)^.f+#13#10#10);
              if HostArea8 then begin
                HostMailUpdateHostMail2(FormCounGetFormCoun(11));
              end;
              HostMailUpdateHostMail2('('+PFields105(HostArea15)^.f+') ');
              if HostArea8 then begin
                HostMailUpdateHostMail2(FormCounGetFormCoun(3));
              end;
              HostMailUpdateHostMail2(PFields106(PPointer(HostArea15)^)^.f+#13#10);
              if HostArea8 then begin
                HostMailUpdateHostMail2(FormCounGetFormCoun(11));
              end;
              HostMailUpdateHostMail2('('+PFields107(HostArea15)^.f+') ');
              if HostArea8 then begin
                HostMailUpdateHostMail2(FormCounGetFormCoun(3));
              end;
              HostMailUpdateHostMail2(PFields108(PPointer(HostArea15)^)^.f+#13#10);
              LastKey := HostMailWriteWrite(1);                       { Check the keyboard input. }
              if LastKeyCh=PFields105(HostArea15)^.f then begin
                HostMessReadReset(PFields9(HostArea15)^.f, 1);
              end else if LastKeyCh=PFields107(HostArea15)^.f then begin
                HostMessWriteClose('', '');
              end;
              LastKey := 0;
            end;
            70: begin
              PFields20(HostArea15)^.f := 1;
              RunTermEng3('Looked at files in : '+PFields29(HostArea15)^.f);
              UpdateHostMail;
              { Start the directory search. }
              FindFirst(PFields29(HostArea15)^.f+'FILES.BBS', 32, PbSeArea408);
              NodeArea8 := DosStatus;
              if NodeArea8=0 then begin
                if PFields14(HostArea15)^.f='S' then begin
                  if HostArea8 then begin
                    HostMailUpdateHostMail2(FormCounGetFormCoun(3));
                  end;
                  HostMailUpdateHostMail2(#13#10'FILES.BBS found, show instead (Y/n): ');
                  LastKey := HostMailWriteWrite(1);
                  HostMailUpdateHostMail2(#13#10#13#10);
                end else begin
                  LastKey := 0;                                       { Check the keyboard input. }
                end;
                if LastKey<>78 then begin
                  assign(PbFiArea18, PFields29(HostArea15)^.f+'FILES.BBS');
                  reset(PbFiArea18);
                  if ioresult=0 then begin
                    PFields4(HostArea15)^.f := 0;
                    FidoArea18 := false;
                    PbSeArea417 := FormCounGetFormCoun(15);
                    NodeArea17 := FormCounGetFormCoun(14);
                    PbSeArea418 := FormCounGetFormCoun(13);
                    FidoArea44 := FormCounGetFormCoun(10);
                    PbSeArea419 := FormCounGetFormCoun(11);
                    if not HostArea8 then begin
                      PbSeArea417Value := 0;
                      NodeArea17Value := 0;
                      PbSeArea418Value := 0;
                      FidoArea44Value := 0;
                      PbSeArea419Value := 0;
                    end;
                    Value18 := 0;
                    {$I+}while not eof(PbFiArea18) and (not FidoArea18 and ((LastKey<>291) and ((LastKey<>4660) and (
  CompArea5(
    EngArea8)=0)))) do begin{$I-}
                      {$I+}readln(PbFiArea18, PbFiArea2Text); {$I-}
                      if PbFiArea2=#0 then begin
                        HostMailUpdateHostMail2(#13#10);
                        HostMailUpdateHostMail4;
                      end else if HostArea11 in [#32, '-', #128..#255] then begin
                        { Extract the required part of the string. }
                        if (Value18<>0) and ((PbFiArea2>'"') and (length(TrimChars(copy(PbFiArea2Text, 1, 34), [32]))=0))
    then begin
                          PbFiArea2Text := PbSeArea419+PbFiArea2Text;
                        end else begin
                          PbFiArea2Text := PbSeArea417+PbFiArea2Text;
                          Value18 := 0;
                        end;
                        HostMailUpdateHostMail2(TrimRight(PbFiArea2Text)+#13#10);
                        HostMailUpdateHostMail4;
                      end else begin
                        Value18 := 1;
                        { Start the directory search. }
                        FindFirst(PFields29(HostArea15)^.f+WordAt(PbFiArea2Text, 1), 32, PbSeArea408);
                        if DosStatus=0 then begin
                          UnpackTime(HostArea104, EmsiArea4);
                          ImpoArea3Text := NumberField(NodeArea16, 10)+' '+NumberField(EmsiArea6, 2)+DialArea38+
  MonthAbbrevView[EmsiArea5]+
    DialArea38+copy(LongStr(EmsiArea4), 3, 2)+' ';
                          PbFiArea2Text := PadRight(PbFiArea2Text, 14);
                          insert(ImpoArea3Text, PbFiArea2Text, 14);
                        end else begin
                          insert('             Offline ', PbFiArea2Text, 14);
                        end;
                        if PbFiArea2<='O' then begin
                          insert(PbSeArea419, PbFiArea2Text, 35);     { Insert the text at the requested position. }
                          insert(FidoArea44, PbFiArea2Text, 25);
                          insert(PbSeArea418, PbFiArea2Text, 15);
                          insert(NodeArea17, PbFiArea2Text, 1);
                          HostMailUpdateHostMail2(TrimRight(PbFiArea2Text)+#13#10);
                          HostMailUpdateHostMail4;
                        end else begin
                          CallArea4 := 79;
                          while (CallArea4>60) and (PbFiArea2View[CallArea4]<>' ') do begin
                            dec(CallArea4);
                          end;
                          { Extract the required part of the string. }
                          ImpoArea3Text := copy(PbFiArea2Text, CallArea4, 255);
                          delete(PbFiArea2Text, CallArea4, 255);
                          insert(PbSeArea419, PbFiArea2Text, 35);
                          insert(FidoArea44, PbFiArea2Text, 25);
                          insert(PbSeArea418, PbFiArea2Text, 15);
                          insert(NodeArea17, PbFiArea2Text, 1);
                          HostMailUpdateHostMail2(TrimRight(PbFiArea2Text)+#13#10);
                          HostMailUpdateHostMail4;
                          while ImpoArea3<>0 do begin
                            if ImpoArea3>=45 then begin
                              CallArea4 := 45;
                              while (CallArea4>30) and (ImpoArea3View[CallArea4]<>32) do begin
                                dec(CallArea4);
                              end;
                            end else begin
                              CallArea4 := ImpoArea3;
                            end;
                            { Extract the required part of the string. }
                            PbFiArea2Text := StrUtilGetStrUtil49(TrimLeft(TrimRight(copy(ImpoArea3Text, 1, CallArea4))),
  34);
                            delete(ImpoArea3Text, 1, CallArea4);
                            insert(PbSeArea419, PbFiArea2Text, 1);
                            HostMailUpdateHostMail2(PbFiArea2Text+#13#10);
                            HostMailUpdateHostMail4;
                          end;
                        end;
                      end;
                    end;
                    close(PbFiArea18);
                    NodeArea8 := ioresult;                            { Check the file operation. }
                  end else begin
                    HostMailUpdateHostMail2(#13#10'Unable to open FILES.BBS'#13#10);
                    WaitTicks(100);
                  end;
                end else begin
                  NodeArea8 := 1;
                end;
                if (LastKey<>291) and (LastKey<>4660) then begin
                  LastKey := 0;
                end;
              end;
              if NodeArea8<>0 then begin
                { Start the directory search. }
                FindFirst(PFields29(HostArea15)^.f+'DESCRIPT.ION', 34, PbSeArea408);
                NodeArea8 := DosStatus;
                if NodeArea8=0 then begin
                  HostMailUpdateHostMail2(#13#10'DESCRIPT.ION found, show instead (Y/n): ');
                  LastKey := HostMailWriteWrite(1);
                  HostMailUpdateHostMail2(#13#10#13#10);
                  if LastKey<>78 then begin
                    assign(PbFiArea18, PFields29(HostArea15)^.f+'DESCRIPT.ION');
                    reset(PbFiArea18);
                    if ioresult=0 then begin
                      PFields4(HostArea15)^.f := 0;
                      FidoArea18 := false;
                      {$I+}while not eof(PbFiArea18) and (not FidoArea18 and ((LastKey<>291) and ((LastKey<>4660) and (
  CompArea5(
    EngArea8)=0)))) do begin{$I-}
                        {$I+}readln(PbFiArea18, PbFiArea2Text); {$I-}
                        if PbFiArea2<>#0 then begin
                          { Start the directory search. }
                          FindFirst(PFields29(HostArea15)^.f+WordAt(PbFiArea2Text, 1), 32, PbSeArea408);
                          if DosStatus=0 then begin
                            UnpackTime(HostArea104, EmsiArea4);
                            ImpoArea3Text := NumberField(NodeArea16, 10)+' '+NumberField(EmsiArea6, 2)+DialArea38+
  MonthAbbrevView[EmsiArea5]+
    DialArea38+copy(LongStr(EmsiArea4), 3, 2)+' ';
                            PbFiArea2Text := PadRight(PbFiArea2Text, 14);
                            CallArea4 := 1;
                            while PbFiArea2View[CallArea4]<>' ' do begin
                              inc(CallArea4);
                            end;
                            { Extract the required part of the string. }
                            PbFiArea2Text := PadRight(copy(WordAt(PbFiArea2Text, 1), 1, 13), 13)+ImpoArea3Text+copy(
    PbFiArea2Text, CallArea4+1, 255);
                          end;
                        end;
                        HostMailUpdateHostMail2(TrimRight(PbFiArea2Text)+#13#10);
                        HostMailUpdateHostMail4;
                      end;
                      close(PbFiArea18);
                      NodeArea8 := ioresult;
                    end else begin
                      HostMailUpdateHostMail2(#13#10'Unable to open FILES.BBS'#13#10);
                    end;
                  end else begin
                    NodeArea8 := 1;
                  end;
                end;
              end;
              if NodeArea8<>0 then begin
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(3));
                end;
                HostMailUpdateHostMail2(#13#10+PFields109(PPointer(HostArea15)^)^.f);
                TermEngClearBuffer;
                PbFiArea2 := chr(0);
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(11));
                end;
                PFields18(HostArea15)^.f := 1;
                HostMailGetHostMail3(PbFiArea2Text, 12, 1);
                PFields18(HostArea15)^.f := 0;
                HostMailUpdateHostMail2(#13#10#10);
                PbSeArea417 := FormCounGetFormCoun(15);
                NodeArea17 := FormCounGetFormCoun(14);
                PbSeArea418 := FormCounGetFormCoun(3);
                if not HostArea8 then begin
                  PbSeArea417Value := 0;
                  NodeArea17Value := 0;
                  PbSeArea418Value := 0;
                end;
                if (PbFiArea2=#0) or (PbFiArea2Text='*') then begin
                  PbFiArea2Text := '*.*';
                end else if GetStrUtil8([58, 92], PbFiArea2Text) then begin
                  PbFiArea2Text := '*.*';
                end;
                if PFields14(HostArea15)^.f='S' then begin
                  { Start the directory search. }
                  FindFirst(PFields29(HostArea15)^.f+PbFiArea2Text, 63, PbSeArea408);
                end else begin
                  FindFirst(PFields29(HostArea15)^.f+PbFiArea2Text, 32, PbSeArea408);
                end;
                if DosStatus<>0 then begin
                  HostMailUpdateHostMail2(PFields110(PPointer(HostArea15)^)^.f+#13#10);
                  WaitTicks(100);
                end;
                FidoArea18 := false;
                PFields4(HostArea15)^.f := 0;
                { Check the DOS return code. }
                while (DosStatus=0) and (not FidoArea18 and ((LastKey<>291) and ((LastKey<>4660) and (CompArea5(EngArea8)=
  0)))) do
    begin
                  UnpackTime(HostArea104, EmsiArea4);
                  if (EmsiArea5>=1) and (EmsiArea5<=12) then begin
                    PbFiArea2Text := '   '+NumberField(EmsiArea6, 2)+'-'+MonthAbbrevView[EmsiArea5]+'-'+copy(LongStr(
  EmsiArea4), 3, 2)+
    ' '+NumberField(EmsiArea7, 2)+':'+ZeroPad(EmsiArea8, 2);
                  end else begin
                    PbFiArea2 := chr(0);
                  end;
                  if ord(FileArea50) and 16=16 then begin
                    PbFiArea2Text := PadRight(FileArea51, 14)+'             '+PbFiArea2Text+'  DIRECTORY';
                  end else begin
                    PbFiArea2Text := PadRight(FileArea51, 14)+NumberField(NodeArea16, 13)+PbFiArea2Text;
                  end;
                  insert(PbSeArea418, PbFiArea2Text, 28);             { Insert the text at the requested position. }
                  insert(NodeArea17, PbFiArea2Text, 15);
                  insert(PbSeArea417, PbFiArea2Text, 1);
                  HostMailUpdateHostMail2(PbFiArea2Text+#13#10);
                  FindNext(PbSeArea408);
                  HostMailUpdateHostMail4;
                end;
              end;
              if (LastKey<>291) and (LastKey<>4660) then begin
                HostMailUpdateHostMail3;
              end;
              PFields20(HostArea15)^.f := 0;
              if LastKey=4660 then begin                              { Check the keyboard input. }
                HostMailUpdateHostMail10;
              end;
              if LastKey<>291 then begin
                LastKey := 0;
              end;
            end;
            84: begin
              PbFiArea2 := chr(0);
              if HostArea8 then begin
                HostMailUpdateHostMail2(FormCounGetFormCoun(3));
              end;
              HostMailUpdateHostMail2(#13#10+PFields111(PPointer(HostArea15)^)^.f);
              if HostArea8 then begin
                HostMailUpdateHostMail2(FormCounGetFormCoun(11));
              end;
              PFields18(HostArea15)^.f := 1;
              HostMailGetHostMail3(PbFiArea2Text, 46, 1);
              PFields18(HostArea15)^.f := 0;
              HostMailUpdateHostMail2(#13#10);
              if PbFiArea2<>#0 then begin
                if PFields14(HostArea15)^.f<>'S' then begin
                  { Associate the file with its DOS name. }
                  assign(PbFiArea18, PFields29(HostArea15)^.f+TrimChars(PbFiArea2Text, [58, 92]));
                end else if (pos(':', PbFiArea2Text)<>0) or (pos(':', PbFiArea2Text)<>0) then begin
                  assign(PbFiArea18, PbFiArea2Text);
                end else begin
                  assign(PbFiArea18, PFields29(HostArea15)^.f+PbFiArea2Text);
                end;
                HostMessOpenFile;
                WaitTicks(100);
              end;
            end;
            71: begin
              HostMailUpdateUser;
            end;
            85: begin
              HostMessUpdateProtocol2;
            end;
            68: begin
              HostMailUpdateHostMail10;
            end;
            65: begin
              HostMessSetReset;
            end;
            73: begin
              if PFields14(HostArea15)^.f in ['C', 'S'] then begin
                HostModeUpdateSize2;
              end;
            end;
            82: begin
              if PFields14(HostArea15)^.f in ['C', 'S'] then begin
                UpdateHostMail;
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(14));
                end;
                HostMailUpdateHostMail2(#13#10#10'Sysop options'#13#10#10);
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(11));
                end;
                HostMailUpdateHostMail2('(1) ');
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(3));
                end;
                HostMailUpdateHostMail2('View raw message file'#13#10);
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(11));
                end;
                HostMailUpdateHostMail2('(2) ');
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(3));
                end;
                HostMailUpdateHostMail2('Delete ALL messages file'#13#10);
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(11));
                end;
                HostMailUpdateHostMail2('(3) ');
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(3));
                end;
                HostMailUpdateHostMail2('View file attaches'#13#10);
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(11));
                end;
                HostMailUpdateHostMail2('(4) ');
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(3));
                end;
                HostMailUpdateHostMail2('Delete ALL file attaches'#13#10);
                LastKey := HostMailWriteWrite(1);                     { Check the keyboard input. }
                case LastKey of
                  49: begin
                    if HostArea8 then begin
                      HostMailUpdateHostMail2(FormCounGetFormCoun(7));
                    end;
                    UpdateHostMail;
                    FidoArea18 := false;
                    PFields4(HostArea15)^.f := 0;
                    assign(PbFiArea18, HostArea29+'T-MSG.BBS');
                    {$I+}settextbuf(PbFiArea18, FidoArea43, 4096); {$I-}
                    reset(PbFiArea18);                                { Open an existing file. }
                    if ioresult=0 then begin
                      {$I+}while not eof(PbFiArea18) and not FidoArea18 do begin{$I-}
                        {$I+}readln(PbFiArea18, PbFiArea2Text); {$I-}
                        HostMailUpdateHostMail2(PbFiArea2Text+#13#10);
                        HostMailUpdateHostMail4;
                      end;
                      close(PbFiArea18);
                      NodeArea8 := ioresult;
                    end else begin
                      HostMailUpdateHostMail2(#13#10'No messages...'#13#10);
                    end;
                    HostMailUpdateHostMail3;
                  end;
                  50: begin
                    HostMailUpdateHostMail2(#13#10'DELETE ALL MESSAGES ? (y/N)');
                    repeat
                      LastKey := HostMailWriteWrite(1);               { Check the keyboard input. }
                    until (LastKey=291) or ((LastKey=78) or ((LastKey=89) or (LastKey=13)));
                    HostMailUpdateHostMail2(#13#10);
                    if LastKey=89 then begin
                      assign(PbFiArea18, HostArea29+'T-MSG.BBS');
                      erase(PbFiArea18View);
                      if ioresult=0 then begin
                      end;
                    end;
                  end;
                  51: begin
                    if HostArea8 then begin
                      HostMailUpdateHostMail2(FormCounGetFormCoun(7));
                    end;
                    UpdateHostMail;
                    FidoArea18 := false;
                    PFields4(HostArea15)^.f := 0;
                    assign(PbFiArea18, HostArea29+'T-HOLD.BBS');      { Associate the file with its DOS name. }
                    {$I+}settextbuf(PbFiArea18, FidoArea43, 4096); {$I-}
                    reset(PbFiArea18);
                    if ioresult=0 then begin
                      {$I+}while not eof(PbFiArea18) and not FidoArea18 do begin{$I-}
                        {$I+}readln(PbFiArea18, PbFiArea2Text); {$I-}
                        HostMailUpdateHostMail2(PbFiArea2Text+#13#10);
                        HostMailUpdateHostMail4;
                      end;
                      close(PbFiArea18);
                      NodeArea8 := ioresult;                          { Check the file operation. }
                    end else begin
                      HostMailUpdateHostMail2(#13#10'No files on hold...'#13#10);
                    end;
                    HostMailUpdateHostMail3;
                  end;
                  52: begin
                    HostMailUpdateHostMail2(#13#10'DELETE ALL FILE ATTACHES ? (y/N)');
                    repeat
                      LastKey := HostMailWriteWrite(1);
                    { Check the keyboard input. }
                    until (LastKey=291) or ((LastKey=78) or ((LastKey=89) or (LastKey=13)));
                    HostMailUpdateHostMail2(#13#10);
                    if LastKey=89 then begin
                      assign(PbFiArea18, HostArea29+'T-HOLD.BBS');
                      erase(PbFiArea18View);
                      if ioresult=0 then begin
                      end;
                    end;
                  end;
                end;
              end;
            end;
            75: begin
              if PFields14(HostArea15)^.f in ['C', 'S'] then begin
                if HostArea33=0 then begin
                  HostMailUpdateHostMail2(#13#10'You must define a password first'#13#10);
                end else begin
                  PbFiArea2 := chr(0);
                  if HostArea8 then begin
                    HostMailUpdateHostMail2(FormCounGetFormCoun(3));
                  end;
                  HostMailUpdateHostMail2(#13#10'Shutdown password : ');
                  if HostArea8 then begin
                    HostMailUpdateHostMail2(FormCounGetFormCoun(11));
                  end;
                  PFields18(HostArea15)^.f := 1;
                  HostMailGetHostMail3(PbFiArea2Text, 24, 2);
                  PFields18(HostArea15)^.f := 0;
                  if PbFiArea2Text=UpdateApmiApmo4(HostArea33View) then begin
                    if PFields3(HostArea15)^.f then begin
                      ReportDialogsCarrier2(0);
                    end;
                    RunTermEng3('Supervisor shut down');
                    HostArea6 := 248;
                  end;
                end;
              end;
            end;
            72: begin
              if PFields14(HostArea15)^.f in ['C', 'S'] then begin
                CallArea4 := StrUtilGetStrUtil43(FExpand(PFields29(HostArea15)^.f))-64;
                if NumFmtGetNumFmt20(ord(CallArea4Ch)) then begin
                  PbFiArea2Text := 'CD-ROM drive no free space';
                end else if DiskFree(ord(CallArea4Ch))<>(-1) then begin
                  if DiskFree(ord(CallArea4Ch))=1073725440 then begin
                    PbFiArea2Text := 'More than 1 Giga free';
                  end else begin
                    PbFiArea2Text := 'Free space: '+StrUtilCopyText3(DiskFree(ord(CallArea4Ch)), 15)+' bytes';
                  end;
                end else begin
                  PbFiArea2Text := 'Drive not found';
                end;
                RunTermEng3(PbFiArea2Text);
                HostMailUpdateHostMail2(#13#10+PbFiArea2Text+#13#10);
                HostMailUpdateHostMail3;
              end;
            end;
            78: begin
              if PFields14(HostArea15)^.f='C' then begin
                HostMailUpdateHostMail2(#13#10'Supervisor only'#13#10);
              end else if PFields14(HostArea15)^.f='S' then begin
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(3));
                end;
                HostMailUpdateHostMail2(#13#10'New path  : ');
                PbFiArea2Text := PFields29(HostArea15)^.f;
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(11));
                end;
                PFields18(HostArea15)^.f := 1;
                HostMailGetHostMail3(PbFiArea2Text, 46, 0);
                PFields18(HostArea15)^.f := 0;
                if PbFiArea2Text<>PFields29(HostArea15)^.f then begin
                  PbFiArea2Text := FExpand(ApmiApmoGetApmiApmo9(UpdateApmiApmo4(PbFiArea2Text)));
                  { Start the directory search. }
                  FindFirst(PbFiArea2Text+'*.*', 63, PbSeArea408);
                  if (DosStatus=0) or (DosStatus=18) then begin
                    PFields29(HostArea15)^.f := PbFiArea2Text;
                    RunTermEng3('Change directory : '+PFields29(HostArea15)^.f);
                  end else begin
                    HostMailUpdateHostMail2(#13#10'Path not found'#13#10);
                  end;
                end;
              end;
            end;
            69: begin
              if PFields14(HostArea15)^.f in ['C', 'S'] then begin
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(3));
                end;
                HostMailUpdateHostMail2(#13#10'Erase     : ');
                PbFiArea2 := chr(0);
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(11));
                end;
                PFields18(HostArea15)^.f := 1;
                HostMailGetHostMail3(PbFiArea2Text, 46, 1);
                PFields18(HostArea15)^.f := 0;
                PbFiArea2Text := TrimChars(PbFiArea2Text, [58, 92]);
                if PbFiArea2<>#0 then begin
                  { Associate the file with its DOS name. }
                  assign(PbFiArea18, PFields29(HostArea15)^.f+PbFiArea2Text);
                  SetFAttr(PbFiArea18Value, 32);
                  NodeArea8 := ioresult;
                  if NodeArea8=0 then begin
                    erase(PbFiArea18View);
                    NodeArea8 := ioresult;
                    if NodeArea8=0 then begin
                      HostMailUpdateHostMail2(#13#10+PFields29(HostArea15)^.f+PbFiArea2Text+' was erased'#13#10);
                      RunTermEng3('Erased : '+PFields29(HostArea15)^.f+PbFiArea2Text);
                      WaitTicks(100);
                    end;
                  end;
                  if NodeArea8<>0 then begin
                    if NodeArea8=2 then begin
                      HostMailUpdateHostMail2(#13#10'File not found'#13#10);
                    end else begin
                      HostMailUpdateHostMail2(#13#10'Error erasing file'#13#10);
                    end;
                    WaitTicks(100);
                  end;
                end;
              end;
            end;
            76: begin
              if PFields14(HostArea15)^.f='C' then begin
                HostMailUpdateHostMail2(#13#10'Supervisor only'#13#10);
              end else if PFields14(HostArea15)^.f='S' then begin
                UpdateHostMail;
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(14));
                end;
                HostMailUpdateHostMail2(
  'Enter wildcard (CONFIG.SYS, D:AUTO*.*, E:HELLO?.TXT). Any key to stop search'#13#10);
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(3));
                end;
                HostMailUpdateHostMail2('Wildcard: ');
                PbFiArea2 := chr(0);
                PFields18(HostArea15)^.f := 1;
                HostMailGetHostMail3(PbFiArea2Text, 14, 0);
                PFields18(HostArea15)^.f := 0;
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(11));
                end;
                HostMailUpdateHostMail2(#13#10#10);
                if PbFiArea2<>#0 then begin
                  RunTermEng3('Locating : '+PbFiArea2Text);
                  CallArea4 := ord(PbFiArea2);
                  while (CallArea4>1) and not (PbFiArea2View[CallArea4-1] in [':', '\']) do begin
                    dec(CallArea4);
                  end;
                  { Extract the required part of the string. }
                  ImpoArea3Text := copy(PbFiArea2Text, CallArea4, 255);
                  CallArea4 := 0;
                  if (PbFiArea2>#1) and (HostArea11 in ['A'..'Z']) and (ImpoArea2=':') then begin
                    UpdateDirectory(copy(PbFiArea2Text, 1, 2));
                  end else begin
                    UpdateDirectory(copy(PFields29(HostArea15)^.f, 1, 2));
                  end;
                  HostMailUpdateHostMail2(#13' '#13#10);
                  HostMailUpdateHostMail3;
                end;
              end;
            end;
            48..54: begin
              { Check the keyboard input. }
              if (PFields14(HostArea15)^.f='S') or ((PFields14(HostArea15)^.f='C') and (LastKey<=52) or ((PFields14(
  HostArea15)^.f in ['1'..'9',
    'P']) and (LastKey<=51) or (PFields14(HostArea15)^.f='N') and (LastKey<=50))) then begin
                CallArea4 := LastKey-48;
                if CallArea4=0 then begin
                  ImpoArea3Text := HostArea99;
                  PbFiArea2Text := HostArea100;
                end else begin
                  ImpoArea3Text := CnstArea48View[CallArea4].a;
                  PbFiArea2Text := CnstArea83View[CallArea4];
                end;
                if ImpoArea3<>0 then begin
                  RunTermEng3('Calling external: '+ImpoArea3Text);
                  if SetuArea57<>0 then begin
                    TermKeysSetWrite(0);
                  end;
                  HostMessWriteWrite2;
                  PFields71(HostArea15)^.f := HostArea60;
                  HostArea60 := 0;
                  SeekWrite(PFields9(HostArea15)^.f, PFields13(HostArea15)^.f, PByte(HostArea14)^);
                  close(PFields12(HostArea14)^);                      { Release the file handle. }
                  if ioresult<>0 then begin
                  end;
                  ImpoArea3Text := PFields29(HostArea15)^.f;
                  if not RunExternalProgram('', PbFiArea2Text, 0, 0, 1) then begin
                    HostMailUpdateHostMail2(#13#10'Error running program'#13#10);
                  end else begin
                    if HostArea8 then begin
                      HostMailUpdateHostMail2(FormCounGetFormCoun(3));
                    end;
                    UpdateHostMail;
                  end;
                  reset(PFields12(HostArea14)^, 512);                 { Open an existing file. }
                  if ioresult<>0 then begin
                  end;
                  SeekRead(PFields9(HostArea15)^.f, PFields13(HostArea15)^.f, PByte(HostArea14)^);
                  HostArea60 := PFields71(HostArea15)^.f;
                end else begin
                  HostMailUpdateHostMail2(#13#10'No command defined'#13#10);
                end;
              end else begin
                HostMailUpdateHostMail2(#13#10+PFields112(PPointer(HostArea15)^)^.f+#13#10);
              end;
            end;
          end;
          if (LastKey<>291) and (HostArea6=0) then begin              { Check the keyboard input. }
            HostMailUpdateHostMail;
          end;
        until (LastKey=291) or (HostArea6<>0);
        if (LastKey=291) and PFields3(HostArea15)^.f then begin
          ReportDialogsCarrier2(0);
        end;
        HostMailUpdateError(0);
      end;
    end;
  end;
end;


{ Call UpdateHostMess. }
procedure HostMailUpdateCarrier;

begin
  if GetApCom3(longint(EngArea8)) then begin
    UpdateHostMess('Carrier detected ('+LongStr(word(PFields(HostArea15)^.f))+')');
  end else begin
    UpdateHostMess('Waiting for a call ('+LongStr(word(PFields(HostArea15)^.f))+')');
  end;
end;


{ Update FieldValue, FieldValue2, Letter. }
procedure HostMailUpdateHostMail13;
var
  Letter: byte;
  Value5: TByteArray1;
  Num2: word;
  Value4: byte;

begin
  with PView(HostArea15)^ do begin
    FieldValue := 0;
    Value4 := ord(MenuFmtGetMenuFmt8)+1;
    Num2 := MenuFmtGetMenuFmt7;
    FieldValue2 := 1;
    for Letter := 1 to 20 do begin
      if (FieldData[Letter].a<>0) and ((FieldData2[Letter].a>Num2) and (((FieldValue3=0) or (FieldValue3<>Letter)) and ((
  FieldValue=0) or (
    FieldData2[Letter].a<FieldData2[FieldValue].a) and (FieldData3[Letter][Value4]<>32)))) then begin
        FieldValue := Letter;
      end;
    end;
    if FieldValue=0 then begin
      for Letter := 1 to 20 do begin
        if (FieldData[Letter].a<>0) and ((FieldData2[Letter].a<=Num2) and ((FieldValue=0) or (
  FieldData2[Letter].a<FieldData2[FieldValue].a)
    and (FieldData3[Letter][Value4]<>32))) then begin
          FieldValue := Letter;
          FieldValue2 := 0;
        end;
      end;
    end;
  end;
end;


{ Call WriteColourAt. }
procedure HostMailUpdateHostMail14;

begin
  { Display the text with its screen attribute. }
  WriteColourAt(ord(ScreenCols)-26, 7, UserArea28, GetAnswer(PFields115(HostArea15)^.f, PFields74(HostArea15)^.f,
  DgroArea7));
end;


{ Associate a path with ImpoArea12. }
procedure SetHost;
var
  Letter: byte;  { letter }

begin
  if maxavail<33338 then begin
    exit;
  end;
  if HostArea82<>0 then begin
    SetDialer(HostArea83, 1);
  end;
  SetDialer(char(HostArea62), 1);
  getmem(HostArea15, 3033);                                           { Allocate the work area. }
  getmem(PPointer(HostArea15)^, 4721);
  getmem(PFields30(HostArea15)^.f, 9200);
  PFields116(HostArea15)^.f := 'L-Logon U-Users E-Events F-Files M-Msg P-Lock H-HostCfg O-Cfg J-DOS W-Pwd V-Log';
  PFields117(HostArea15)^.f := 1;
  PFields118(HostArea15)^.f := 1;
  PFields119(HostArea15)^.f := 1;
  PFields120(HostArea15)^.f := 1;
  PFields(HostArea15)^.f := 1;
  PFields2(HostArea15)^.f := UserArea62Value<>0;
  FindFirst(HostArea29+'*.*', 32, PbSeArea408);                       { Start the directory search. }
  if DosStatus=3 then begin
    FaxTablGetFaxTabl6(HostArea29);
  end;
  FileArea19 := chr(1);
  TermKeysUpdateTermKeys23(ord(FileArea19));
  PFields121(HostArea15)^.f := ExtPArea29;
  ExtPArea29 := 1;
  PFields18(HostArea15)^.f := 0;
  LastKey := 0;
  if SessArea7 then begin
    TermScrUpdateAbort(0);
  end;
  PFields122(HostArea15)^.f := EngArea33;
  EngArea33 := false;
  PFields74(HostArea15)^.f := 1;
  PFields115(HostArea15)^.f := 1;
  PFields3(HostArea15)^.f := true;
  ExtPArea2 := false;
  PFields123(HostArea15)^.f := 0;
  PFields28(HostArea15)^.f := 0;
  PFields20(HostArea15)^.f := 0;
  ReadFile;
  HostModeSetReset;
  UpdateStatus;
  GetMemory(HostArea37);
  if HostArea7 then begin
    PFields3(HostArea15)^.f := GetApCom3(longint(EngArea8));
    WaitTicks(50);
    if GetApCom3(longint(EngArea8))<>PFields3(HostArea15)^.f then begin
      PFields3(HostArea15)^.f := true;
    end;
    if PFields3(HostArea15)^.f then begin
      HostMailUpdateHostMail12;
    end else begin
      TermKeysUpdateTermKeys18('Press any key for local logon');
      LastKey := 0;                                                   { Check the keyboard input. }
      CallArea4 := 0;
      repeat
        ScanMenuFmt(100);
        inc(CallArea4);
      until GetScreSave or (CallArea4>9);
      CloseWindow;
      if GetScreSave then begin
        LastKey := GetKeyboard;
      end;
      if LastKey<>0 then begin                                        { Check the keyboard input. }
        HostMailUpdateHostMail12;
      end;
    end;
  end else begin
    if GetApCom3(longint(EngArea8)) then begin
      PbFiArea2Text := 'Carrier is high, logging in';
      RunTermEng3(PbFiArea2Text);
      TermKeysUpdateTermKeys19(PbFiArea2Text, 0);
      if GetScreSave then begin
        LastKey := GetKeyboard;                                       { Check the keyboard input. }
      end;
      if LastKey<>27 then begin
        HostMailUpdateHostMail12;
      end;
    end;
    assign(PFields124(HostArea15)^.f, HostArea29+ExpandEnv(HostArea95)+'.DAT');
    reset(PFields124(HostArea15)^.f, 1980);
    if ioresult=0 then begin
      {$I+}read(PFields127(HostArea15)^.f, PFields125(HostArea15)^.f); {$I-}
    end else begin
      fillchar(PFields128(HostArea15)^.f, 1980, 0);                   { Initialise the work area. }
      for CallArea4 := 1 to 20 do begin
        with PView2(@PFields129(HostArea15)^.f[CallArea4].a)^ do begin
          FieldData4 := RepeatChar(ord(FileArea29), 7);
          FieldValue4 := 1;
          FieldValue5 := 1;
          FieldValue6 := 1;
          FieldValue7 := 1;
          FieldValue8 := 0;
          FieldValue9 := 1;
          FieldValue10 := 1;
          FieldValue11 := 1;
        end;
      end;
      rewrite(PFields124(HostArea15)^.f, 1980);                       { Start a new file. }
      if ioresult=0 then begin
        {$I+}write(PFields127(HostArea15)^.f, PFields125(HostArea15)^.f); {$I-}
      end;
    end;
    close(PFields124(HostArea15)^.f);
    if ioresult=0 then begin
    end;
    PFields130(HostArea15)^.f := 0;
    PFields131(HostArea15)^.f := 0;
    PbFiArea2 := chr(0);
    if LastKey<>27 then begin                                         { Check the keyboard input. }
      repeat
        HostModeWriteWrite4('', 1);
        PFields132(HostArea15)^.f := 0;
        SetHelpTopic('HOSTSETT.HLP', '^hUsing the host mode^n');
        WriteColourAt(1, ord(ScreenRows), ModeArea37, PadRight(PFields116(HostArea15)^.f, ord(ScreenCols)));
        if HostArea82<>0 then begin
          PFields(HostArea15)^.f := 2;
          SetDialer(HostArea83, 0);
          if not GetHostMess(1) and not GetScreSave then begin
            TermKeysUpdateTermKeys19('Unable to initialise device 2', 1);
          end;
          PFields(HostArea15)^.f := 1;
          if HostArea82<>0 then begin
            SetDialer(char(HostArea62), 0);
          end;
        end;
        if not GetHostMess(1) and not GetScreSave then begin
          TermKeysUpdateTermKeys19('Unable to initialise device 1', 1);
        end;
        PFields(HostArea15)^.f := 1;
        PFields133(HostArea15)^.f := 0;
        FindFirst(HostArea29+'T-MSG.BBS', 32, PbSeArea408);           { Start the directory search. }
        if DosStatus=0 then begin
          PFields133(HostArea15)^.f := 1;
        end;
        WriteColourAt(ord(ScreenCols)-26, 6, UserArea28, YesNo(boolean(PFields133(HostArea15)^.f)));
        HostMailUpdateHostMail14;
        StartClock(1);
        StartClock(4);
        StartClock(6);
        StartClock(7);
        PFields134(HostArea15)^.f := 0;
        PFields135(HostArea15)^.f := 1;
        PFields123(HostArea15)^.f := 0;
        PFields136(HostArea15)^.f := 0;
        while not GetScreSave and ((PFields132(HostArea15)^.f=0) and (not GetApCom3(longint(EngArea8)) and (HostArea6=
  0))) do begin
          if ElapsedSecs(1)>3600 then begin
            PFields132(HostArea15)^.f := 1;
          end;
          if ElapsedSecs(7)>5 then begin
            if TermEngSetReset then begin
              HostArea6 := 249;
            end;
            StartClock(7);                                            { Mark the start of the interval. }
          end;
          if (HostArea82<>0) and ((PFields135(HostArea15)^.f<>0) and (HostArea84<ElapsedTicks(4))) then begin
            if PFields(HostArea15)^.f=1 then begin
              PFields(HostArea15)^.f := 2;
              SetDialer(HostArea83, 0);
            end else if PFields(HostArea15)^.f=2 then begin
              PFields(HostArea15)^.f := 1;
              SetDialer(char(HostArea62), 0);
            end;
            HostMailUpdateCarrier;
            StartClock(4);                                            { Mark the start of the interval. }
          end;
          if (EngArea51>0) and (EngArea51<ElapsedSecs(6)) then begin
            TermScrUpdateTermScr15(0, 0, 0);
          end;
          ImpoArea3Text := MenuFmtReadTime2+' ('+copy(WeekdayNamesView[ord(MenuFmtGetMenuFmt8)], 1, 3)+')  '+
  MenuFmtGetMenuFmt6;
          if PbFiArea2Text<>ImpoArea3Text then begin
            WinPArea18 := false;
            WriteColourAt(ord(ScreenCols)-24, 1, SetuArea17, ImpoArea3Text);
            WinPArea18 := true;
            PbFiArea2Text := ImpoArea3Text;
            if HostArea92<>0 then begin
              if (PFields131(HostArea15)^.f<>0) and ((PFields137(HostArea15)^.f<>0) and (PFields138(
  HostArea15)^.f[PFields131(HostArea15)^.f].a<=MenuFmtGetMenuFmt7)
    or (PFields137(HostArea15)^.f=0) and (PFields138(HostArea15)^.f[PFields131(HostArea15)^.f].a>MenuFmtGetMenuFmt7))
  then begin
                HostModeUpdateError(PFields131(HostArea15)^.f);
                HostModeWriteWrite4('', 1);
              end;
              CallArea4 := PFields131(HostArea15)^.f;
              HostMailUpdateHostMail13;
              if (PFields131(HostArea15)^.f<>0) and (PFields131(HostArea15)^.f<>CallArea4) then begin
                { Display the text with its screen attribute. }
                WriteColourAt(ord(ScreenCols)-26, 8, UserArea28, PadRight(PFields139(HostArea15)^.f[PFields131(
  HostArea15)^.f], 20));
              end;
            end;
          end;
          SetTermEng6;
          if CompArea5(EngArea8)<>0 then begin
            StartClock(4);
            WaitTicks(50);
            UserArea76 := UserArea28;
            while TermEngGetTermEng9(HostArea12) do begin
              HostMessWriteWrite(HostArea12);
            end;
            PbFiArea2 := chr(0);
            if PFields(HostArea15)^.f=1 then begin
              { Locate the text in the string. }
              CallArea4 := pos(TermKeysGetTermKeys19(ModeArea44), UpdateApmiApmo4(HostLine));
            end else begin
              CallArea4 := pos(TermKeysGetTermKeys19(HostArea98), UpdateApmiApmo4(HostLine));
            end;
            if CallArea4=0 then begin
              CallArea4 := pos('RING ', UpdateApmiApmo4(HostLine));
              if CallArea4<>0 then begin
                PbFiArea2Text := copy(HostLine, CallArea4+5, 255);
                UserArea12 := pos(#13, PbFiArea2Text);
                if (UserArea12=0) or not (HostArea11 in ['0'..'9']) then begin
                  CallArea4 := 0;
                end else begin
                  { Extract the required part of the string. }
                  PbFiArea2Text := copy(PbFiArea2Text, 1, UserArea12-1);
                end;
              end;
            end;
            if (CallArea4<>0) and (PFields115(HostArea15)^.f=0) then begin
              UpdateHostMess('Ignoring incoming call ('+LongStr(word(PFields(HostArea15)^.f))+')');
              CallArea4 := 0;
            end;
            if CallArea4<>0 then begin
              PFields135(HostArea15)^.f := 0;
              NewTimerSecs(PFields140(HostArea15)^.f, 30);
              PFields136(HostArea15)^.f := 1;
              inc(PFields134(HostArea15)^.f);
              if PFields(HostArea15)^.f=1 then begin
                if HostArea35=0 then begin
                  CallArea4 := 0;
                end else if PFields134(HostArea15)^.f<HostArea35 then begin
                  CallArea4 := 0;
                end;
              end else if HostArea86=0 then begin
                CallArea4 := 0;
              end else if PFields134(HostArea15)^.f<HostArea86 then begin
                CallArea4 := 0;
              end;
              if HostArea34<>0 then begin
                TermKeysUpdateTransfer(4);
              end;
            end;
            if CallArea4<>0 then begin
              RunTermEng3('Answering call');
              TermEngClearBuffer;
              if PbFiArea2<>#0 then begin
                PbFiArea2Text := 'CallerID: '+PbFiArea2Text;
                RunTermEng3(PbFiArea2Text);
                {$I+}writeln(StdOutput, #13+PbFiArea2Text); {$I-}
              end;
              WaitTicks(50);
              if PFields(HostArea15)^.f=1 then begin
                TermEngWriteWrite10(ModeArea46, 0);
              end else begin
                TermEngWriteWrite10(HostArea96, 0);
              end;
              UpdateHostMess('Picking up phone ('+LongStr(word(PFields(HostArea15)^.f))+')');
              PFields123(HostArea15)^.f := 1;
              if PFields(HostArea15)^.f=1 then begin
                NewTimerSecs(PFields141(HostArea15)^.f, word(HostArea85));
              end else begin
                NewTimerSecs(PFields141(HostArea15)^.f, word(HostArea87));
              end;
            end;
            if (PFields(HostArea15)^.f=1) and GetReceive(HostArea37) then begin
              PFields132(HostArea15)^.f := 1;
            end;
            if PFields123(HostArea15)^.f<>0 then begin
              for CallArea4 := 1 to 6 do begin
                { Locate the text in the string. }
                if (CnstArea66View[CallArea4].a<>0) and (pos(CnstArea66View2[CallArea4], UpdateApmiApmo4(HostLine))<>0)
  then begin
                  RunTermEng3('Result: '+CnstArea66View2[CallArea4]);
                  PFields135(HostArea15)^.f := 1;
                  PFields123(HostArea15)^.f := 0;
                  PFields132(HostArea15)^.f := 1;
                  PFields134(HostArea15)^.f := 0;
                  break;
                end;
              end;
            end;
          end;
          { Test for timeout. }
          if (PFields136(HostArea15)^.f<>0) and TimerExpired(PFields143(HostArea15)^.f) or (PFields123(HostArea15)^.f<>0)
  and TimerExpired(PFields144(
    HostArea15)^.f) then begin
            RunTermEng3('Timed out without connection');
            PFields135(HostArea15)^.f := 1;
            PFields123(HostArea15)^.f := 0;
            PFields136(HostArea15)^.f := 0;
            PFields132(HostArea15)^.f := 1;
            PFields134(HostArea15)^.f := 0;
          end;
          TaskEnvUpdateTaskEnv5;
        end;
        PFields123(HostArea15)^.f := 0;
        PFields136(HostArea15)^.f := 0;
        if GetScreSave then begin
          LastKey := GetWinPick10(GetKeyboard);                       { Check the keyboard input. }
          case LastKey of
            292, 74: begin
              TermKeysUpdateDirectory(SetuArea92, SwapMode);
            end;
            315: begin
              SetupIntlUpdateSetupIntl15;
            end;
            70: begin
              HostModeSetFile2;
            end;
            77: begin
              if ReportDialogsEditor(HostArea29+'T-MSG.BBS') then begin
              end;
              if ConfirmChoice('Delete all messages', 0, 0) and ConfirmChoice('ARE YOU SURE ?', 0, 0) then begin
                assign(ImpoArea12, HostArea29+'T-MSG.BBS');           { Associate the file with its DOS name. }
                erase(ImpoArea12);
                NodeArea8 := ioresult;
              end;
            end;
            69: begin
              HostModeUpdateHostMode12;
            end;
            76: begin
              PFields3(HostArea15)^.f := false;
              RunTermEng3('Local login');
              HostMailUpdateHostMail12;
              PFields3(HostArea15)^.f := true;
            end;
            80: begin
              HostMessUpdateMenu;
            end;
            301: begin
              ConfirmTermEng;
            end;
            274, 85: begin
              HostUserGetKeyboard(0);
            end;
            72: begin
              if TermKeysGetTermKeys22(1) then begin
                FaxPickUpdateFaxPick2(HostArea37);
                HostCfgUpdateHostCfg3;
                SetDialer(char(HostArea62), 0);
                GetMemory(HostArea37);
                PFields131(HostArea15)^.f := 0;
                CloseWindow;
                UpdateStatus;
              end;
            end;
            79, 280: begin
              FaxPickUpdateFaxPick2(HostArea37);
              SetupGenUpdateSetupGen23;
              SetDialer(char(HostArea62), 0);
              GetMemory(HostArea37);
              PFields2(HostArea15)^.f := UserArea62Value<>0;
              PFields131(HostArea15)^.f := 0;
              CloseWindow;
              UpdateStatus;
            end;
            87: begin
              ReportDialogsEditor(HostArea29+HostArea52);
              LastKey := 0;                                           { Check the keyboard input. }
            end;
            86: begin
              ReportDialogsList(DialArea45, 1);
              LastKey := 0;
            end;
          end;
          if (HostArea6=0) and ((LastKey<>27) and (LastKey<>65535)) then begin
            LastKey := 0;
          end;
        end else if GetApCom3(longint(EngArea8)) then begin
          Letter := 0;
          if (HostArea37<>0) and (PFields(HostArea15)^.f=1) then begin
            StartClock(6);                                            { Mark the start of the interval. }
            WaitTicks(50);
            while ((CompArea5(EngArea8)<>0) or (ElapsedSecs(6)<3)) and (Letter=0) do begin
              if CompArea5(EngArea8)<>0 then begin
                TermEngGetTermEng9(HostArea12);
                HostMessWriteWrite(HostArea12);
                if GetReceive(HostArea37) then begin
                  Letter := 1;
                end;
              end;
            end;
          end;
          if Letter=0 then begin
            TimeDialer(-1);
            StartClock(6);                                            { Mark the start of the interval. }
            while (ElapsedSecs(6)<2) and not GetScreSave do begin
              TaskEnvUpdateTaskEnv5;
            end;
            if GetScreSave then begin
              LastKey := GetKeyboard;
            end;
            HostMailUpdateHostMail12;
          end;
        end;
      until (LastKey=27) or ((LastKey=65535) or (HostArea6<>0));      { Check the keyboard input. }
    end;
  end;
  if (LastKey=301) or HostArea7 then begin
    HostArea6 := 248;
  end;
  FaxPickUpdateFaxPick2(HostArea37);
  CloseWindow;
  EngArea33 := PFields122(HostArea15)^.f;
  if not HostArea7 then begin
    ReportDialogsCarrier3(0, ModeArea50, 1);
  end;
  ExtPArea29 := PFields121(HostArea15)^.f;
  TermKeysUpdateTermKeys23(ord(StarArea30));
  TermKeysUpdateTermKeys22;
  freemem(PPointer(HostArea15)^, 4721);                               { Return the work area to the heap. }
  freemem(PFields30(HostArea15)^.f, 9200);
  freemem(HostArea15, 3033);
end;


{ Update MailFlags, FidoArea8, Letter and call PFields145. }
procedure HostMailUpdateHostMail15;
var
  Letter: char;  { letter }
  Value5: byte;

begin
  MailFlags := 0;
  if EngArea24=#5 then begin
    Value5 := PFields145(DigiArea7)^.f;
    PFields145(DigiArea7)^.f := 1;
  end;
  FidoArea8 := false;
  Letter := ExtPArea30;
  SetHost;
  SetDialer(Letter, 1);
  FidoArea8 := false;
  MailFlags := 1;
  if EngArea24=#5 then begin
    PFields145(DigiArea7)^.f := Value5;
  end;
end;

end.
