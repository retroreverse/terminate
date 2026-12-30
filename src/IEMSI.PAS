{ IEMSI server. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit Iemsi;
interface
uses TTypes;
procedure ProcessIemsi(Arg: string);
function IemsiReadKey(var Arg; Arg2: longint): byte;
procedure IemsiAllocBufferServer;
procedure IemsiUnpackDateSession(Arg: byte);
function GetIemsi(Arg: string): word;
function IemsiReadKey2: byte;
procedure UpperIemsi;
function FormatIemsiMail: byte;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermUtil, FileTime, TermEng, SoundQ, ApCom, WinPick, KeyInput, Windows, MenuFmt,
  StrUtil, HexTools, OpCrt;
type
TBlock0=TStr10; PField=^TBlock0;
  TFields=record case byte of 0: (Buf190: array[0..112] of byte; Val: byte); 1: (Buf191: array[0..113] of byte;
Val2: byte); 2: (Buf192: array[0..114] of byte; Val3: byte); 3: (Buf193: array[0..115] of byte; Val4: byte); 4: (
  Buf194: array[0..116] of byte; Val5: byte); 5: (Buf195: array[0..117] of byte; Val6: byte); 6: (Buf196: array[0..118]
  of byte;
Val7: byte); 7: (Buf197: array[0..119] of byte; Val8: byte) end; PFields=^TFields;
var
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  IemsTotalPtr: pointer absolute IemsTotal;
  IemsAreaValue: byte absolute IemsArea;
  IemsArea2Value: byte absolute IemsArea2;
  IemsArea3Value: byte absolute IemsArea3;
  IemsArea4Value: byte absolute IemsArea4;
  IemsFlag2View: TStr8 absolute IemsFlag2;
  IemsArea5Value: byte absolute IemsArea5;
  IemsArea6Value: byte absolute IemsArea6;
  IemsFlag3Buffer: array[0..1] of byte absolute IemsFlag3;
  IemsFlag3View: TStr80 absolute IemsFlag3;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  EngTotalPtr: pointer absolute EngTotal;
  ZoneFlagView: TStr1 absolute ZoneFlag;
  UserBuf5Buffer: array[0..1] of TStr189 absolute UserBuf5;
  UserBuf5Buffer2: array[0..1] of TByteArray190 absolute UserBuf5;
  UserBuf6Buffer: array[0..1] of TStr189 absolute UserBuf6;
  UserBuf7Buffer: array[0..1] of TStr189 absolute UserBuf7;
  InfoBuf11View: TStr40 absolute InfoBuf11;
  Slot75: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag15;
  InfoFlag78View: TStr40 absolute InfoFlag78;
  Slot28: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag23;
  EmsiFlag5Word: word absolute EmsiFlag5;
  EmsiNum2View: TByteArray12 absolute EmsiNum2;
  ImpoFlag7Buffer: array[0..1] of byte absolute ImpoFlag7;
  ImpoFlag7Text: string absolute ImpoFlag7;
  UIFlag45Text: string absolute UIFlag45;
  InfoArea191Value: byte absolute InfoArea191;
  UIAddr2View: TCallBack2 absolute UIAddr2;
  StarFlag25Word: word absolute StarFlag25;
{ Include one character in the running CRC. }
function UpdateCrc32(CurByte: byte; CurCrc: longint): longint; inline($5B/$5A/$59/$52/$53/$31/$CB/$30/$FF/$D1/$E3/$D1/$E3/
$03/$1E/>RegINum/$8B/$07/$8B/$4F/$02/$5B/$5A/$51/$B9/$08/$00/$D1/$EA/$D1/$DB/$E2/$FA/$81/$E2/$FF/$00/$59/$31/$D8/$89/
$CB/$31/$DA);
{ Process iemsi. }
procedure ProcessIemsi(Arg: string);
begin
  if ((TOctetView5(Arg).v) + EmsiNum)>2048 then begin
    exit;
  end;
  for PhonFlag40 := 1 to TOctetView5(Arg).v do begin
    POctetAt0(IemsTotal)^[PhonFlag40 + EmsiNum] := TOctetView4(Arg).v[PhonFlag40];
  end;
  inc(EmsiNum, TOctetView5(Arg).v);
end;
{ Get iemsi. }
function GetIemsi(Arg: string): word;
var
  Val9: byte;
  Val10: byte absolute Val9;
  Val11: byte;
  Val12: byte absolute Val11;
  Buf198: array[1..2] of byte;
  Num6: word absolute Buf198;
begin
  Val10 := 0;
  EmsiFlag5Word := 1;
  while (((TOctetView5(Arg).v) + EmsiFlag5Word)<=EmsiNum) and (Val10=0) do begin
    Val12 := 1;
    Num6 := 1;
    while ((TOctetView5(Arg).v)>Num6) and (Val12<>0) do begin
      if (POctetAt0(IemsTotal)^[(Num6 + EmsiFlag5Word) - 1])<>(TOctetView4(Arg).v[Num6]) then begin
        Val12 := 0;
      end;
      inc(Num6);
    end;
    if Val12<>0 then begin
      Val10 := 1;
    end else begin
      inc(EmsiFlag5Word);
    end;
  end;
  if Val10=0 then begin
    GetIemsi := 0;
  end else begin
    GetIemsi := EmsiFlag5Word;
  end;
end;
{ Mark the start of the interval. }
function IemsiReadKey(var Arg; Arg2: longint): byte;
begin
  IemsiReadKey := 0;
  TStr10(Arg) := '          ';
  StartClock(6);
  repeat
    if TermEngCopyData(ImpoFlag6)<>0 then begin
      TStr10(Arg) := copy(string(Arg), 2, 9)+chr(ImpoFlag6);
    end;
    if UpperString(copy(string(Arg), 3, 8))='**EMSI_*' then begin
      TStr10(Arg) := '         *';
    end;
    if ((copy(string(Arg), 1, 9)='         ') and ((TOctetAt10(Arg).v)<>42)) or ((UpperString(copy(string(Arg), 3, 7))=
  '**EMSI_')
and ((pos(chr(TOctetAt10(Arg).v), 'RIANCTHD'))=0)) then begin
      TStr10(Arg) := '          ';
    end;
    if KeyReady<>0 then begin
      LastKey := ReadKeyCode;
      if LastKey=27 then begin
        exit;
      end;
      LastKey := 0;
    end;
    if (GetApCom3(EngTotal)=0) or (ElapsedSecs(6)>Arg2) then begin
      exit;
    end;
  until UpperString(copy(string(Arg), 1, 7))='**EMSI_';
  IemsiReadKey := 1;
end;
{ Mark the start of the interval. }
function IemsiReadKey2: byte;
begin
  IemsiReadKey2 := 0;
  LastKey := 0;
  EmsiNum := 0;
  fillchar(IemsTotalPtr^, 2048, 0);
  ProcessIemsi('EMSI_ISI');
  StartClock(4);
  FileNum19 := 0;
  repeat
    if TermEngCopyData(HostFlag6)<>0 then begin
      ProcessIemsi(chr(HostFlag6));
      inc(FileNum19);
    end;
    if KeyReady<>0 then begin
      LastKey := ReadKeyCode;
    end;
    if (ElapsedSecs(4)>5) or (LastKey=27) then begin
      exit;
    end;
  until FileNum19>=4;
  CallTotal3 := HexToLong(chr(POctetAt8(IemsTotal)^.v)+chr(POctetAt9(IemsTotal)^.v)+chr(POctetAt10(IemsTotal)^.v)+chr(
  POctetAt11(IemsTotal)^.v));
  StartClock(4);
  FileNum19 := 0;
  repeat
    if TermEngCopyData(HostFlag6)<>0 then begin
      ProcessIemsi(chr(HostFlag6));
      inc(FileNum19);
    end;
    if KeyReady<>0 then begin
      LastKey := ReadKeyCode;
    end;
    if (ElapsedSecs(4)>12) or (LastKey=27) then begin
      exit;
    end;
  until FileNum19>=(CallTotal3 + 8);
  if LastKey<>27 then begin
    IemsTotal2 := -1;
    for EmsiFlag5Word := 1 to word(CallTotal3 + 12) do begin
      IemsTotal2 := UpdateCrc32(POctetAt0(IemsTotal)^[EmsiFlag5Word], IemsTotal2);
    end;
    ImpoFlag7 := 0;
    for PhonFlag40 := 1 to 8 do begin
      ImpoFlag7Text := ImpoFlag7Text+chr(POctetAt0(IemsTotal)^[word((CallTotal3 + 12) + PhonFlag40)]);
    end;
    if HexToLong(ImpoFlag7Text)=IemsTotal2 then begin
      IemsiReadKey2 := 1;
    end;
  end;
end;
{ Fold the text to upper case. }
procedure UpperIemsi;
var
  Buf199: array[1..2] of byte;
  Num7: word absolute Buf199;
begin
  KeysFlag28 := 1;
  Num7 := GetIemsi('EMSI_ISI');
  fillchar(IemsArea, 336, 0);
  EmsiFlag5Word := Num7 + 13;
  while (POctetAt0(IemsTotal)^[EmsiFlag5Word])<>125 do begin
    if IemsAreaValue<60 then begin
      IemsArea := IemsArea+chr(POctetAt0(IemsTotal)^[EmsiFlag5Word]);
    end;
    inc(EmsiFlag5Word);
  end;
  IemsArea := GetStrUtil15(IemsArea);
  inc(EmsiFlag5Word, 2);
  while (POctetAt0(IemsTotal)^[EmsiFlag5Word])<>125 do begin
    if IemsArea2Value<60 then begin
      IemsArea2 := IemsArea2+chr(POctetAt0(IemsTotal)^[EmsiFlag5Word]);
    end;
    inc(EmsiFlag5Word);
  end;
  if IemsArea2='DAN BBS' then begin
    ShowTermUtilTransfer(0);
    DialFlag21 := 1;
  end;
  IemsArea2 := GetStrUtil15(IemsArea2);
  inc(EmsiFlag5Word, 2);
  while (POctetAt0(IemsTotal)^[EmsiFlag5Word])<>125 do begin
    if IemsArea3Value<60 then begin
      IemsArea3 := IemsArea3+chr(POctetAt0(IemsTotal)^[EmsiFlag5Word]);
    end;
    inc(EmsiFlag5Word);
  end;
  IemsArea3 := GetStrUtil15(IemsArea3);
  inc(EmsiFlag5Word, 2);
  while (POctetAt0(IemsTotal)^[EmsiFlag5Word])<>125 do begin
    if IemsArea4Value<60 then begin
      IemsArea4 := IemsArea4+chr(POctetAt0(IemsTotal)^[EmsiFlag5Word]);
    end;
    inc(EmsiFlag5Word);
  end;
  IemsArea4 := GetStrUtil15(IemsArea4);
  inc(EmsiFlag5Word, 2);
  while (POctetAt0(IemsTotal)^[EmsiFlag5Word])<>125 do begin
    if IemsFlag2<8 then begin
      IemsFlag2View := IemsFlag2View+chr(POctetAt0(IemsTotal)^[EmsiFlag5Word]);
    end;
    inc(EmsiFlag5Word);
  end;
  IemsFlag2View := GetStrUtil15(IemsFlag2View);
  inc(EmsiFlag5Word, 2);
  while (POctetAt0(IemsTotal)^[EmsiFlag5Word])<>125 do begin
    if IemsArea5Value<60 then begin
      IemsArea5 := IemsArea5+chr(POctetAt0(IemsTotal)^[EmsiFlag5Word]);
    end;
    inc(EmsiFlag5Word);
  end;
  IemsArea5 := GetStrUtil15(IemsArea5);
  inc(EmsiFlag5Word, 2);
  while (POctetAt0(IemsTotal)^[EmsiFlag5Word])<>125 do begin
    inc(EmsiFlag5Word);
  end;
  inc(EmsiFlag5Word, 2);
  while (POctetAt0(IemsTotal)^[EmsiFlag5Word])<>125 do begin
    if IemsArea6Value<20 then begin
      IemsArea6 := IemsArea6+chr(POctetAt0(IemsTotal)^[EmsiFlag5Word]);
    end;
    inc(EmsiFlag5Word);
  end;
  IemsArea6 := GetStrUtil15(IemsArea6);
  if (Slot75[KeysFlag17].v<>0) and (((pos('ZAP', UpperString(IemsArea6)))<>0) or (pos('cess,2.', IemsArea)<>0)) then
begin
    KeysFlag27 := 1;
  end;
end;
{ Window for IEMSI Server. }
procedure IemsiUnpackDateSession(Arg: byte);
begin
  OpenWindow(CentreCol - 38, 4, CentreCol + 38, 14, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' IEMSI Server ');
  RunWindows4;
  UserFlag51 := SetuFlag31;
  WriteAt(0, 2, 'Ã'+RepeatChar(196, 75)+'´');
  ProcessWindows(13, 3, 13, 9, 179);
  WriteAt(13, 2, 'Â');
  WriteAt(13, 10, chr(UserFlag4));
  UserFlag51 := SetuFlag33;
  WriteAt(2, 3, 'Id');
  WriteAt(2, 4, 'Name');
  WriteAt(2, 5, 'Location');
  WriteAt(2, 6, 'Operator');
  WriteAt(2, 7, 'Notice');
  WriteAt(2, 8, 'Local time');
  WriteAt(2, 9, 'Capabil.');
  UserFlag51 := SetuFlag34;
  if KeysFlag28<>0 then begin
    WriteAt(2, 1, 'You have reached');
  end else begin
    if IemsFlag=0 then begin
      WriteAt(2, 1, 'No IEMSI connection has been made in this session');
    end else begin
      WriteAt(2, 1, 'Last IEMSI session');
    end;
  end;
  WriteAt(15, 3, IemsArea);
  WriteAt(15, 4, IemsArea2);
  WriteAt(15, 5, IemsArea3);
  WriteAt(15, 6, IemsArea4);
  WriteAt(15, 7, IemsArea5);
  WriteAt(15, 9, IemsArea6);
  if IemsFlag2<>0 then begin
    unpacktime(DecodeFileTime(IemsFlag2View), DateTime(EmsiNum2View));
    WriteAt(15, 8, ZeroPad(EmsiNum4, 2)+ZoneFlagView+ZeroPad(EmsiNum5, 2));
  end;
  if Arg<>0 then begin
    StartClock(2);                                                      { Mark the start of the interval. }
    while ((UserFlag24 * 10)>ElapsedTicks(2)) and (KeyReady=0) do begin
    end;
  end else begin
    LastKey := ReadKeyCode;
  end;
  ScanWinPick2;
  CloseWindow;
  RunWindows3;
end;
{ Initialise the work area. }
function FormatIemsiMail: byte;
begin
  FormatIemsiMail := 1;
  EmsiNum := 0;
  fillchar(IemsTotalPtr^, 2048, 0);
  ProcessIemsi('**EMSI_ICI0000');
  ImpoFlag7Text := GetTermUtil8;
  UIFlag45Text := UserBuf5Buffer[KeysFlag17];
  if UIFlag45=0 then begin
    UIFlag45Text := InfoArea170;
  end;
  if UIFlag45=0 then begin
    FormatIemsiMail := 0;
    PutString(EngTotalPtr, '**EMSI_IIR61E2'#13);
  end else begin
    ProcessIemsi('{'+UIFlag45Text+ImpoFlag7Text+'}{'+StrUtilCopyText7(UserBuf6Buffer[KeysFlag17])+ImpoFlag7Text+'}'+'{'+
  StrUtilCopyText7(
InfoBuf11View)+'}{'+StrUtilCopyText7(InfoFlag78View)+'}{}');
    if (KeysPosn<>(-1)) and (FidoFlag26<>0) and ((POctetAt78(DialTotalBuffer[KeysPosn])^.v)<>0) then begin
      ProcessIemsi('{'+StrUtilCopyText7(PText255At78(DialTotalBuffer[KeysPosn])^.v)+'}');
    end else begin
      ProcessIemsi('{'+StrUtilCopyText7(UserBuf7Buffer[KeysFlag17])+'}');
    end;
    if IemsFlag4<6 then begin
      ImpoFlag7Text := 'AVT0';
    end else begin
      if IemsFlag4<8 then begin
        ImpoFlag7Text := 'ANSI';
      end else begin
        if IemsFlag4<9 then begin
          ImpoFlag7Text := 'VT52';
        end else begin
          if IemsFlag4<10 then begin
            ImpoFlag7Text := 'VT100';
          end else begin
            if IemsFlag4<11 then begin
              ImpoFlag7Text := 'VT102';
            end else begin
              if IemsFlag4<12 then begin
                ImpoFlag7Text := 'VT220';
              end else begin
                ImpoFlag7Text := 'TTY';
              end;
            end;
          end;
        end;
      end;
    end;
    if Slot28[KeysFlag17].v<>0 then begin
      InfoArea191 := 'CHT,';
    end else begin
      InfoArea191Value := 0;
    end;
    if Slot75[KeysFlag17].v<>0 then begin
      UIFlag45Text := 'ZAP,';
    end else begin
      UIFlag45 := 0;
    end;
    ProcessIemsi('{}{'+ImpoFlag7Text+','+LongStr(EmulFlag15)+','+LongStr(EmulFlag16)+',0}'+'{'+UIFlag45Text+'ZMO,KER}{'+
InfoArea191+'TAB,ASCII8}');
    IemsFlag3View := '{';
    with PFields(@UserBuf5Buffer2[KeysFlag17])^ do begin
      if Val<>0 then begin
        IemsFlag3View := IemsFlag3View+'HOT,';
      end;
      if Val2<>0 then begin
        IemsFlag3View := IemsFlag3View+'HUSH,';
      end;
      if Val3<>0 then begin
        IemsFlag3View := IemsFlag3View+'MORE,';
      end;
      if Val4<>0 then begin
        IemsFlag3View := IemsFlag3View+'FSED,';
      end;
      if Val5<>0 then begin
        IemsFlag3View := IemsFlag3View+'NEWS,';
      end;
      if Val6<>0 then begin
        IemsFlag3View := IemsFlag3View+'MAIL,';
      end;
      if Val7<>0 then begin
        IemsFlag3View := IemsFlag3View+'FILE,';
      end;
      if Val8<>0 then begin
        IemsFlag3View := IemsFlag3View+'CLR,';
      end;
      if IemsFlag3Buffer[IemsFlag3]=44 then begin
        IemsFlag3 := IemsFlag3 - 1;
      end;
      IemsFlag3View := IemsFlag3View+'}';
    end;
    ProcessIemsi(IemsFlag3View);
    ProcessIemsi(FormatTermUtil5(1));
    ImpoFlag7Text := HexWord(EmsiNum - 14);
    for PhonFlag40 := 1 to 4 do begin
      POctetAt0(IemsTotal)^[PhonFlag40 + 10] := ImpoFlag7Buffer[PhonFlag40];
    end;
    IemsTotal2 := -1;
    for EmsiFlag5Word := 3 to EmsiNum do begin
      IemsTotal2 := UpdateCrc32(POctetAt0(IemsTotal)^[EmsiFlag5Word], IemsTotal2);
    end;
    ProcessIemsi(HexLong(IemsTotal2)+#13);
    for EmsiFlag5Word := 1 to EmsiNum do begin
      UIAddr2View(EngTotal, POctetAt0(IemsTotal)^[EmsiFlag5Word]);
      WaitMillis(1);
    end;
  end;
end;
{ Window for Negotiating IEMSI. }
procedure IemsiAllocBufferServer;
label Branch, Branch2;
begin
  OpenWindow(CentreCol + 6, 4, CentreCol + 38, 10, InfoFlag14, InfoFlag15, 3, 1, InfoFlag15, ' Negotiating IEMSI ');
  UserFlag51 := InfoFlag15;
  inc(StarFlag25Word);
  MoveCursor(1, 1);
  writeln(output, 'Recieved IEMSI request');
  if GetSoundQ<>0 then begin
    writeln(output, 'Nice tune');
    ScanSoundQ3;
  end;
  getmem(IemsTotalPtr, 2048);
  LastKey := 0;
  StartClock(3);
  EmsiFlag2 := 0;
  Branch: ;
  writeln(output, 'Sending Client package');
  WaitTicks(20);
  if FormatIemsiMail<>0 then begin
    while true do begin
      StartClock(2);
      inc(EmsiFlag2);
      while true do begin
        if (EmsiFlag2>3) or (ElapsedSecs(3)>60) or (GetApCom3(EngTotal)=0) then begin
          goto Branch2;
        end;
        if ElapsedSecs(2)>20 then begin
          goto Branch;
        end;
        if (IemsiReadKey(EmsiArea, 10)<>0) and (UpperString(EmsiArea)='**EMSI_ISI') then begin
          break;
        end;
        if UpperString(EmsiArea)='**EMSI_IIR' then begin
          writeln(output, 'Interrupted');
          goto Branch2;
        end;
        if UpperString(EmsiArea)='**EMSI_NAK' then begin
          writeln(output, 'Got NAK');
          goto Branch;
        end;
        if LastKey=27 then begin
          PutString(EngTotalPtr, '**EMSI_IIR61E2'#13);
          goto Branch2;
        end;
        inc(EmsiFlag2);
        writeln(output, 'No Server package ?');
      end;
      writeln(output, 'Received Server package');
      if IemsiReadKey2<>0 then begin
        UpperIemsi;
        writeln(output, 'Sending ACK twice');
        PutString(EngTotalPtr, '**EMSI_ACKA490'#13);
        PutString(EngTotalPtr, '**EMSI_ACKA490'#13);
        break;
        break;
      end;
      writeln(output, 'CRC-error, sending NAK');
      PutString(EngTotalPtr, '**EMSI_NAKEEC3'#13);
    end;
  end;
  Branch2: ;
  freemem(IemsTotalPtr, 2048);                                          { Return the work area to the heap. }
  CloseWindow;
  if KeysFlag28<>0 then begin
    IemsFlag := 1;
    if UserFlag24>0 then begin
      IemsiUnpackDateSession(1);
    end;
    RunTermEng3('----------- IEMSI information -');
    RunTermEng3('Software : '+IemsArea);
    RunTermEng3('Name     : '+IemsArea2);
    RunTermEng3('Location : '+IemsArea3);
    RunTermEng3('Sysop    : '+IemsArea4);
    RunTermEng3('Notice   : '+IemsArea5);
    if IemsFlag2<>0 then begin
      unpacktime(DecodeFileTime(IemsFlag2View), DateTime(EmsiNum2View));
      RunTermEng3('Time     : '+ZeroPad(EmsiNum4, 2)+ZoneFlagView+ZeroPad(EmsiNum5, 2));
    end;
    if IemsArea6Value<>0 then begin
      RunTermEng3('Capabil. : '+IemsArea6);
    end;
    RunTermEng3('-------------------------------');
  end else begin
    ShowErrorMessage('IEMSI aborted', 1);
    TermEngClearBuffer;
    FlushOutBuffer(EngTotal);
  end;
end;
begin
  fillchar(IemsArea, 336, 0);
end.
