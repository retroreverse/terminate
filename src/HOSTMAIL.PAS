{ Host mail/files. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit HostMail;
interface
uses Imports;
procedure UpdateHostMail3(Arg6: TStr50; Arg5: byte);
procedure UpdateHostMail4(Arg5: string);
function GetHostMail2(Arg5: byte): boolean;
function GetReceive(Arg5: byte): boolean;
function GetHostMail: boolean;
procedure UpdateHostMail5;
procedure UpdateHostMail2;
implementation

procedure UpdateHostMail3(Arg6: TStr50; Arg5: byte);
var
  Temp: TByteArray1;
  Temp2: TStr50;
  Num: word;
  Num2: word;
  Temp3: TByteArray128;
  Value: byte;
  Temp4: TFields absolute Temp3;
  Temp5: TFields2 absolute Temp3;

begin
  fillchar(Num2, 55, 0);                                              { Initialise the work area. }
  assign(Temp4, HostArea27+'T-LAST.BBS');
  reset(Temp4, 55);
  if ioresult<>0 then begin
    rewrite(Temp4, 55);
    if ioresult<>0 then begin
      exit;
    end;
    for Value := 1 to 8 do begin
      write(Temp5, Num2);
    end;
    close(Temp4);                                                     { Release the file handle. }
    reset(Temp4, 55);
    if ioresult<>0 then begin
      exit;
    end;
  end;
  if Arg5<>0 then begin
    for Value := 1 to 8 do begin
      read(Temp5, Num2);
      WriteColourAt(ord(ScreenCols)-40, Value+13, UserArea32, MenuFmtGetMenuFmt10(Num)+' '+PadRight(StrUtilGetStrUtil50(
  Temp2, 31), 31));
    end;
  end else begin
    for Value := 1 to 7 do begin
      seek(Temp4, word(Value));                                       { Position the file before the next transfer. }
      read(Temp5, Num2);
      seek(Temp4, Value-1);
      write(Temp5, Num2);
    end;
    fillchar(Num2, 55, 0);
    Temp2 := Arg6;
    Num := MenuFmtGetMenuFmt7;
    Num2 := DosUtil8GetDosUtil85;
    seek(Temp4, 7);
    write(Temp5, Num2);                                               { Send the next part of the output. }
  end;
  close(Temp4);
  NodeArea7 := ioresult;
end;


procedure UpdateHostMail4(Arg5: string);

begin
  { Display the text with its screen attribute. }
  WriteColourAt(4, 6, UserArea32, PadRight(copy(Arg5, 1, 27), 27));
end;


function GetHostMail2(Arg5: byte): boolean;
var
  Value2: byte;
  Value3: byte;

begin
  StartClock(6);                                                      { Mark the start of the interval. }
  while TermEngGetTermEng9(HostArea7) and (ElapsedSecs(6)<5) do begin
  end;
  UpdateOpCrt10;
  TermEngClearBuffer;
  GetHostMail2 := false;
  Value2 := 0;
  Value3 := 0;
  if Arg5<>0 then begin
    UpdateHostMail4('Initialising modem');
  end;
  while (Value3<5) and ((Value2=0) and not GetScreSave) do begin
    inc(Value3);
    if (Value3>1) and (Arg5<>0) then begin
      UpdateHostMail4('Initialise try (#'+LongStr(Value3-1)+')');
    end;
    TermEngClearBuffer;
    TermEngWriteWrite10(UserArea41, 0);
    {$I+}write(StdOutput, chr(13)); {$I-}
    StartClock(6);                                                    { Mark the start of the interval. }
    while (ElapsedSecs(6)<5) and ((Value2=0) and not GetScreSave) do begin
      while TermEngGetTermEng9(HostArea7) and (ElapsedSecs(6)<4) do begin
        {$I+}write(StdOutput, HostArea7); {$I-}
      end;
      if pos(TermKeysGetTermKeys33(ModeArea46), UpdateApmiApmo4(HostLine))<>0 then begin
        GetHostMail2 := true;
        Value2 := 1;
      end;
    end;
  end;
  WriteReceive(HostArea30, 1);
  if EngArea24=#5 then begin
    PFields3(DigiArea7)^.f := 1;
  end;
end;


function GetReceive(Arg5: byte): boolean;

begin
  GetReceive := false;
  { Locate the text in the string. }
  if (Arg5<>0) and ((pos(TermKeysGetTermKeys19(UserArea47), UpdateApmiApmo4(HostLine))<>0) or ((pos('+FCON',
  HostLine)<>0) or ((pos('FAX',
    HostLine)<>0) or (pos('CED', HostLine)<>0)))) then begin
    TermEngClearBuffer;
    if UserArea48<>0 then begin
      FaxPickUpdateFaxPick;
    end else begin
      RunExternalProgram('', UserArea49, 0, 0, 1);
    end;
    UpdateHostMail3('Received fax', 0);
    GetReceive := true;
    WaitTicks(100);
    ReportDialogsCarrier2(1);
    WaitTicks(100);
    if GetApCom3(longint(EngArea8)) then begin
      TermEngWriteWrite10(ModeArea44, 0);
      WaitTicks(100);
    end;
    GetHostMail2(1);
  end;
end;


function GetHostMail: boolean;

begin
  GetHostMail := GetScreSave or (CompArea4(EngArea8)<>0);
end;


procedure UpdateHostMail5;
var
  Temp6: TStr85;
  Value4: byte;
  Temp7: TByteArray29;
  Value5: byte;
  Value6: byte;
  Num3: word;
  Num4: word;
  Num5: word;
  Num6: word;
  Num7: word;
  Temp8: TStr25;
  Temp9: TStr25;
  Temp10: TByteArray102;
  Temp11: TByteArray102;
  Temp12: TByteArray52;
  Temp13: TByteArray76;
  Total: longint;
  Value7: byte;
  Temp14: TByteArray1;
  Num8: word;
  Value8: byte;
  Value9: byte;
  Value10: byte;
  Value11: byte;
  Flag: boolean;
  Flag2: boolean;
  Value12: byte;
  Temp15: TStr46;
  Temp16: TByteArray1;
  Temp17: TStr46;
  Value13: byte;
  Value14: byte;
  Flag3: boolean;
  Value15: byte;
  Flag4: boolean;
  Value16: byte;
  Temp18: TStr50 absolute Temp13;
  Temp19: TFields4 absolute Temp7;
  Value17: byte absolute Temp12;
  Temp20: TFields6 absolute Temp7;
  Value18: byte absolute Temp7;
  Temp21: TFields8 absolute Temp13;
  Temp22: TFields11 absolute Temp12;
  Temp23: TFields6 absolute Temp12;
  Value19: byte absolute Temp10;
  Temp24: TStr101 absolute Temp10;
  Temp25: TFields15 absolute Temp11;
  Temp26: TFields16 absolute Temp11;
  Temp27: TStr101 absolute Temp11;
  Temp28: TFields16 absolute Temp10;
  Value20: byte absolute Temp6;
  Temp29: TFields15 absolute Temp13;

  function GetKeyboard: word;
  var
    Letter: TByteArray1;
    Temp30: TStr8;
    Num9: word;

  begin
    GetKeyboard := 0;
    Num9 := ScreSaveGetScreSave;
    if Flag4 then begin
      Temp30 := ShowDialogsPassword(' Keyboard locked ');
      if Temp30<>GetStrUtil13(UserArea76, pointer(656511)) then begin
        TermKeysUpdateTermKeys19('Contact your Administrator/Supervisor', 1);
      end else begin
        Flag4 := false;
        TermKeysUpdateTermKeys19('Keyboard unlocked', 1);
      end;
    end;
    if not Flag4 then begin
      GetKeyboard := Num9;
    end;
    LastKey := 0;                                                     { Check the keyboard input. }
  end;


  procedure UpdateHostMail6;

  begin
    if UserArea76Value=0 then begin
      TermKeysUpdateTermKeys19('No password defined in security menu', 1);
    end else begin
      Flag4 := true;
      TermKeysUpdateTermKeys19('System has been secured', 1);
    end;
    LastKey := 0;                                                     { Check the keyboard input. }
  end;


  procedure UpdateHostMail;

  begin
    if Flag2 then begin
      if Flag3 then begin
        PutString(EngArea8, #27'[2J');
      end else begin
        PutString(EngArea8, #12);
      end;
    end;
    UpdateOpCrt10;
    RunTermEmul11(1, 1);
    Value9 := 0;
    FidoArea9 := false;
  end;


  procedure HostMailUpdateHostMail;

  begin
    WinPickUpdateWinPick20;
    if Flag2 then begin
      while TermEngGetTermEng9(HostArea7) do begin
      end;
      TermEngClearBuffer;
    end;
  end;


  function HostMailGetHostMail(Arg16: string): string;
  var
    Temp31: TStr79;
    Value21: byte absolute Temp31;

  begin
    Value21 := 0;
    if Flag3 then begin
      if TermKeysFindTermKeys2(Arg16+'.ANS') then begin
        Temp31 := HostArea27+Arg16+'.ANS';
      end else if GetFaxTabl(Arg16+'.ANS') then begin
        Temp31 := Arg16+'.ANS';
      end;
    end;
    if not Flag3 or (Value21=0) then begin
      if TermKeysFindTermKeys2(Arg16+'.ASC') then begin
        Temp31 := HostArea27+Arg16+'.ASC';
      end else if GetFaxTabl(Arg16+'.ASC') then begin
        Temp31 := Arg16+'.ASC';
      end;
    end;
    if Value21=0 then begin
      if TermKeysFindTermKeys2(Arg16+'.TXT') then begin
        Temp31 := HostArea27+Arg16+'.TXT';
      end else if GetFaxTabl(Arg16+'.TXT') then begin
        Temp31 := Arg16+'.TXT';
      end;
    end;
    HostMailGetHostMail := Temp31;
  end;


  procedure UpdateHostMail7;
  var
    Temp32: char;

  begin
    Temp32 := UserArea95;
    WinPArea14 := false;
    { Display the text with its screen attribute. }
    WriteColourAt(1, ord(ScreenRows), EngArea48, PadRight('Alt: H-Hangup  Y-Chat  J-DOS  E-Edit  P-Lock: '+
  StrUtilGetStrUtil50(Temp18,
    30), ord(ScreenCols)));
    WinPArea14 := true;
    UserArea95 := Temp32;
  end;


  procedure UpdateHostMail8(Arg16: string);
  var
    Value22: byte;
    ArgView: byte absolute Arg16;
    ArgView2: TByteArray256 absolute Arg16;

  begin
    if LastKey=291 then begin                                         { Check the keyboard input. }
      exit;
    end;
    for Value22 := 1 to ArgView do begin
      EngArea47(ArgView2[Value22]);
    end;
    if Flag2 then begin
      PutString(EngArea8, Arg16);
      if EngArea24=#5 then begin
        if ApDigi14GetApDigi1412(EngArea8) then begin
        end;
      end;
    end;
  end;


  function HostMailWriteWrite(Arg16: byte): word;

  begin
    if LastKey=291 then begin                                         { Check the keyboard input. }
      HostMailWriteWrite := 291;
    end else begin
      LastKey := 0;
      while LastKey=0 do begin
        if not GetScreSave and (Flag2 and not GetApCom3(longint(EngArea8))) then begin
          if HostArea28<>0 then begin
            TermKeysUpdateTransfer(3);
          end;
          ReportDialogsCarrier2(0);
          LastKey := 291;                                             { Check the keyboard input. }
        end;
        if LastKey<>291 then begin
          if (Num3>0) and (Value8<>0) then begin
            if MenuFmtGetMenuFmt7<Num8 then begin
              Num8 := MenuFmtGetMenuFmt7;
              Temp19.f := 0;
            end;
            if MenuFmtGetMenuFmt7-Num8+Temp19.f>=Num3 then begin
              if Flag3 then begin
                UpdateHostMail8(FormCounGetFormCoun(14));
              end;
              UpdateHostMail8(#13#10#10'Sorry your time up for today, call back tomorrow'#13#10);
              inc(Temp19.f, MenuFmtGetMenuFmt7-Num8);
              WaitTicks(200);
              ReportDialogsCarrier2(0);
              LastKey := 291;                                         { Check the keyboard input. }
            end;
          end;
          if GetScreSave then begin
            LastKey := GetKeyboard;
            if LastKey=292 then begin
              TermKeysUpdateDirectory(SetuArea94, SwapMode);
            end else if LastKey=281 then begin
              UpdateHostMail6;
            end else if LastKey=274 then begin
              if Total>=0 then begin
                HostUserGetHostUser2(Temp18, Total+1);
                Value7 := Value17;
                UpdateHostMail7;
              end;
            end else if LastKey=277 then begin
              { Display the text with its screen attribute. }
              WriteColourAt(ord(ScreenCols)-10, ord(ScreenRows)-1-1, ModeArea39, '         ');
              UserArea95 := UserArea32;
              UpdateHostMail;
              TermScrUpdateAbort(1);
              LastKey := 0;
              while (LastKey<>277) and (GetApCom3(longint(EngArea8)) or Flag2) do begin
                while GetScreSave do begin
                  LastKey := GetKeyboard;
                  if LastKey<>277 then begin
                    PositionTermEng3(LastKeyCh);
                  end;
                end;
                while TermEngGetTermEng9(HostArea7) do begin
                  EngArea47(ord(HostArea7));
                end;
              end;
              PutString(EngArea8, '**EMSI_TCH3C60'#13);
              TermScrUpdateAbort(0);
              UserArea95 := UserArea32;
              UpdateHostMail;
              WaitTicks(50);
              TermEngClearBuffer;
              HostMailUpdateHostMail;
              LastKey := 13;                                          { Check the keyboard input. }
            end;
          end else if CompArea4(EngArea8)<>0 then begin
            TermEngGetTermEng9(HostArea7);
            LastKey := ord(HostArea7);
          end else begin
            TaskEnvUpdateTaskEnv5;
          end;
        end;
      end;
      if Arg16<>0 then begin
        LastKey := GetWinPick10(LastKey);                             { Check the keyboard input. }
      end;
      HostMailWriteWrite := LastKey;
    end;
  end;


  procedure UpdateHostMail9;

  begin
    if Value9>20 then begin
      if Value9=255 then begin
        exit;
      end;
      Value9 := 0;
      if Flag3 then begin
        UpdateHostMail8(FormCounGetFormCoun(7));
      end;
      UpdateHostMail8(#13'More (Y/n/=)');
      LastKey := HostMailWriteWrite(1);                               { Check the keyboard input. }
      UpdateHostMail8(#13'            '#13);
      case LastKey of
        78: begin
          FidoArea9 := true;
        end;
        61: begin
          Value9 := 255;
        end;
      end;
      UpdateHostMail8(#13);
    end else begin
      inc(Value9);
    end;
    if LastKey<>291 then begin                                        { Check the keyboard input. }
      LastKey := 0;
    end;
  end;


  procedure HostMailUpdateHostMail5(Arg17: string; Arg16: byte);
  var
    Temp33: TByteArray128;
    Value23: byte;
    Temp34: TByteArray1;
    Num10: word;
    Num11: word;
    Temp35: TByteArray512;
    Letter2: char;
    Value24: byte;
    Temp36: string;
    Temp37: TFields absolute Temp33;
    Temp38: TCharArray1 absolute Letter2;
    Value25: byte absolute Temp36;

    function HostMailReadMenu: boolean;

    begin
      if Num11>Num10 then begin
        blockread(Temp37, Temp35, 512, Num10);                        { Read the next block. }
        Num11 := 1;
      end;
      Letter2 := Temp38[Num11];
      HostMailReadMenu := Num11<=Num10;
      inc(Num11);
    end;


  begin
    Num11 := 513;
    Num10 := 0;
    Value24 := 0;
    FidoArea9 := false;
    Value9 := 0;
    Temp36 := HostMailGetHostMail(Arg17);
    if Value25<>0 then begin
      assign(Temp37, Temp36);                                         { Associate the file with its DOS name. }
      reset(Temp37, 1);
      if ioresult=0 then begin
        Value25 := 0;
        while not FidoArea9 and (LastKey<>291) do begin
          if GetHostMail then begin
            LastKey := HostMailWriteWrite(0);
          end;
          if HostMailReadMenu then begin
            if Value24<>0 then begin
              if Letter2='P' then begin
                Temp36 := Temp36+Temp15;
              end else if Letter2='X' then begin
                if HostMailReadMenu then begin
                  if Letter2 in ['1'..'6'] then begin
                    Temp36 := Temp36+PadRight(CnstArea48View[ord(Letter2)-48].a, 15);
                  end else begin
                    Temp36 := Temp36+'$X'+Letter2;
                  end;
                end else begin
                  Temp36 := Temp36+'$X';
                end;
              end else begin
                Temp36 := Temp36+'$'+Letter2;
              end;
              Value24 := 0;
            end else if Letter2='$' then begin
              Value24 := 1;
            end else begin
              Temp36 := Temp36+Letter2;
            end;
            if Value25>128 then begin
              if Arg16<>0 then begin
                while pos(#13#10, Temp36)<>0 do begin                 { Locate the text in the string. }
                  Value23 := pos(#13#10, Temp36);
                  UpdateHostMail8(copy(Temp36, 1, Value23+1));
                  delete(Temp36, 1, Value23+1);
                  UpdateHostMail9;
                  if FidoArea9 then begin
                    Value25 := 0;
                  end;
                end;
                UpdateHostMail8(Temp36);
              end else begin
                UpdateHostMail8(Temp36);
              end;
              Value25 := 0;
            end;
          end else begin
            FidoArea9 := true;
          end;
        end;
        if Value25<>0 then begin
          UpdateHostMail8(Temp36);
        end;
        close(Temp37);                                                { Release the file handle. }
        NodeArea7 := ioresult;
      end;
    end else if Arg16=0 then begin
      UpdateHostMail8(Arg17+' menu not found'+#13#10);
    end;
  end;


  procedure UpdateHostMail10;

  begin
    Value9 := 0;
    if Flag3 then begin
      UpdateHostMail8(FormCounGetFormCoun(7));
    end;
    UpdateHostMail8(#13#10'Press ENTER to continue.');
    LastKey := HostMailWriteWrite(0);                                 { Check the keyboard input. }
    UpdateHostMail8(#13#10);
  end;


  function GetHostMail3(var Arg18: openstring; Arg17: byte; Arg16: byte): word;
  var
    Letter: char;

  begin
    if LastKey<>291 then begin                                        { Check the keyboard input. }
      Letter := chr(0);
      UpdateHostMail8(Arg18);
      if Arg17<byte(Arg18[0]) then begin
        Arg17 := byte(Arg18[0]);
      end;
      repeat
        LastKey := HostMailWriteWrite(0);
        if LastKey<>291 then begin
          Letter := LastKeyCh;
          if Value10<>0 then begin
            Letter := UpdateApmiApmo2(ord(Letter));
          end;
          if (Letter=#8) and (byte(Arg18[0])>0) then begin
            delete(Arg18, byte(Arg18[0]), 1);                         { Remove characters from the string. }
            if ScrArea6<>0 then begin
              UpdateHostMail8(#8);
            end else begin
              UpdateHostMail8(#8' '#8);
            end;
          end;
          if Letter=#0 then begin
            Letter := char(lo(UpdateOpCrt3));
            Letter := chr(0);
          end;
          if (Letter in [#32..#255]) and ((byte(Arg18[0])<Arg17) and ((Arg16=0) or ((Arg16=2) or ((Arg16=3) and (Letter in
    ['0'..'9']) or (Arg16=1) and (((Letter='.') and (byte(Arg18[byte(Arg18[0])])<>46) or (Letter<>'.')) and (ord(Letter)
  in
    SetuArea-DgroArea121+[32, 42, 63])))))) then begin
            Arg18 := Arg18+Letter;
            if Arg16=2 then begin
              UpdateHostMail8('.');
            end else begin
              UpdateHostMail8(Letter);
            end;
          end;
        end;
      { Check the keyboard input. }
      until (byte(Arg18[0])>=Arg17) or ((Letter=#13) or (LastKey=291));
    end;
  end;


  procedure UpdateHostMail11(Arg19: TStr80; var Arg18; Arg20: byte; Arg17: byte; Arg16: byte);

  begin
    if LastKey<>291 then begin
      if Flag3 then begin
        UpdateHostMail8(FormCounGetFormCoun(Arg17));
      end;
      UpdateHostMail8(#13+Arg19);
      if Flag3 then begin
        UpdateHostMail8(FormCounGetFormCoun(Arg17+8));
      end;
      GetHostMail3(TStr80(Arg18), Arg20, Arg16);
      UpdateHostMail8(#13#10);
    end;
  end;


  procedure UpdateHostMail12(Arg16: TStr79);
  var
    Temp39: TStr13;
    Temp40: TByteArray8;
    Value26: byte;
    Temp41: TByteArray21;

  begin
    inc(CallArea4);
    if CallArea4>4 then begin
      CallArea4 := 1;
    end;
    if Flag3 then begin
      UpdateHostMail8(FormCounGetFormCoun(13));
    end;
    UpdateHostMail8(#13+ProtArea4View[CallArea4]);
    FindFirst(Arg16+'\'+ImpoArea3, 63, PbSeArea409);                  { Start the directory search. }
    while (DosStatus=0) and not FidoArea9 do begin
      if ord(FileArea43) and 16=16 then begin
        if Flag3 then begin
          UpdateHostMail8(FormCounGetFormCoun(10));
        end;
        UpdateHostMail8(#13'     DIRECTORY  '+Arg16+'\'+HostArea53+#13#10);
      end else begin
        if Flag3 then begin
          UpdateHostMail8(FormCounGetFormCoun(3));
        end;
        UpdateHostMail8(#13+StrUtilCopyText3(NodeArea13, 14)+'  ');
        if Flag3 then begin
          UpdateHostMail8(FormCounGetFormCoun(11));
        end;
        UpdateHostMail8(Arg16+'\'+HostArea53+#13#10);
      end;
      UpdateHostMail9;
      FindNext(PbSeArea409);                                          { Continue the directory search. }
    end;
    FindFirst(Arg16+'\*.*', 63, Temp41);
    while (DosStatus=0) and not GetHostMail do begin
      if (Temp39<>'.') and ((Temp39<>'..') and (Value26 and 16=16)) then begin
        UpdateHostMail12(Arg16+'\'+Temp39);
      end;
      FindNext(Temp41);
    end;
  end;


  function GetHostMail4: boolean;
  var
    Num12: TByteArray1;
    Temp42: TStr25;
    Temp43: byte absolute Temp42;

  begin
    GetHostMail4 := false;
    Temp43 := 0;
    if Value6=1 then begin
      Temp42 := Temp20.f;
    end else begin
      UpdateHostMail8(#13#10#10'Number to call: (Press RETURN to enter hostmode now): ');
      TermEngClearBuffer;
      GetHostMail3(Temp42, 25, 0);
      UpdateHostMail8(#13#10);
      if Temp43=0 then begin
        GetHostMail4 := true;
        exit;
      end;
    end;
    if Temp43=0 then begin
      PbFiArea2 := 'No number defined, hanging up';
      RunTermEng3(PbFiArea2);
      UpdateHostMail;
      UpdateHostMail8(PbFiArea2+#13#10);
      WaitTicks(200);
      ReportDialogsCarrier2(0);
    end else begin
      RunTermEng3('Callback in progress, calling '+Temp42);
      UpdateHostMail;
      UpdateHostMail8('Call back in progress, be ready to pick up the phone'#13#10);
      WaitTicks(200);
      ReportDialogsCarrier2(0);
      TermEngWriteWrite10(DialArea45, 0);
      WaitTicks(100);
      if HostArea29=0 then begin
        {$I+}writeln(StdOutput, 'No security wait, calling back at once'); {$I-}
      end else begin
        {$I+}writeln(StdOutput, 'Security wait in progress! Esc to abort, SPACE to skip'); {$I-}
        StartClock(8);                                                { Mark the start of the interval. }
        {$I+}write(StdOutput, 'Starting in '); {$I-}
        LastKey := 0;
        while (word(HostArea29)>ElapsedSecs(8)) and ((LastKey<>27) and (LastKey<>32)) do begin
          UpdateOpCrt5(14, UpdateOpCrt7);
          {$I+}write(StdOutput, NumberField(word(HostArea29)-ElapsedSecs(8), 3)); {$I-}
          ScanMenuFmt(100);
          if GetScreSave then begin
            LastKey := GetKeyboard;
          end;
        end;
        if LastKey=27 then begin                                      { Check the keyboard input. }
          exit;
        end;
        LastKey := 0;
      end;
      {$I+}writeln(StdOutput); {$I-}
      ReportDialogsCarrier3(0, ModeArea51, 1);
      WaitTicks(100);
      if GetApCom3(longint(EngArea8)) then begin
        TermKeysUpdateTermKeys19('The carrier is still high or could not initialize modem', 1);
        RunTermEng3('Aborted');
      end else begin
        FlushInBuffer(longint(EngArea8));
        WaitTicks(200);
        StartClock(8);                                                { Mark the start of the interval. }
        TermEngWriteWrite10(CnstArea12View[Value5].a+Temp42+PbSeArea104View[Value18].a, 0);
        {$I+}write(StdOutput, 'Aborting in '); {$I-}
        while (DialArea46>ElapsedSecs(8)) and (not GetApCom3(longint(EngArea8)) and (LastKey<>27)) do begin
          UpdateOpCrt5(14, UpdateOpCrt7);
          {$I+}write(StdOutput, NumberField(DialArea46-ElapsedSecs(8), 3)); {$I-}
          ScanMenuFmt(100);
          if GetScreSave then begin
            LastKey := GetKeyboard;
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
        if GetApCom3(longint(EngArea8)) then begin
          RunTermEng3('Got carrier');
          WaitTicks(200);
          TermEngClearBuffer;
          FlushInBuffer(longint(EngArea8));
          UpdateHostMail;
          UpdateHostMail8('Terminate callback procedure in progress'#13#10#10);
          UpdateHostMail8('Password: ');
          PbFiArea2Ch := chr(0);
          TermEngClearBuffer;
          GetHostMail3(PbFiArea2, 30, 2);
          if UpdateApmiApmo4(PbFiArea2)=UpdateApmiApmo4(Temp21.f) then begin
            GetHostMail4 := true;
          end else begin
            RunTermEng3('Wrong password, disconnecting');
            UpdateHostMail8(#13#10#10'Sorry wrong password, try again, aborting callback'#13#10);
            WaitTicks(200);
            ReportDialogsCarrier2(0);
            exit;
          end;
          RunTermEng3('Password matched');
        end else begin
          RunTermEng3('No connection, aborting');
        end;
      end;
    end;
  end;


  function GetHostMail5(var Arg16): boolean;
  var
    Num12: char;
    Temp44: string;
    Letter3: byte;
    Value27: byte;
    Value28: byte;

  begin
    GetHostMail5 := false;
    byte(Arg16) := 255;
    UpdateHostMail;
    Letter3 := 0;
    Value27 := 0;
    for Value28 := 1 to 9 do begin
      if ProtArea43View[Value28].a then begin
        inc(Letter3);
        Value27 := Value28;
      end;
    end;
    if Letter3=1 then begin
      GetHostMail5 := true;
      byte(Arg16) := Value27;
    end else begin
      if Flag3 then begin
        UpdateHostMail8(FormCounGetFormCoun(14));
      end;
      UpdateHostMail8(#13#10#10+RepeatChar(32, 19)+'Choose protocol'#13#10);
      if Flag3 then begin
        Temp44 := #27'[36mƒ'#27'[0;36mƒ'#27'[1;34mƒ'#27'[0;34m'+RepeatChar(196, 47)+
    #27'[1mƒ'#27'[0;36mƒ'#27'[1mƒ'#27'[0;37m'#13#10;
      end else begin
        Temp44 := RepeatChar(196, 53)+#13#10;
      end;
      UpdateHostMail8(Temp44);
      for Value28 := 1 to 9 do begin
        if ProtArea43View[Value28].a or (Value28=1) then begin
          if Flag3 then begin
            UpdateHostMail8(FormCounGetFormCoun(7));
          end;
          UpdateHostMail8('(');
          if Flag3 then begin
            UpdateHostMail8(FormCounGetFormCoun(3));
          end;
          UpdateHostMail8(XferArea7View[Value28].a);
          if Flag3 then begin
            UpdateHostMail8(FormCounGetFormCoun(7));
          end;
          UpdateHostMail8(') '+GetDialogsProtocol(Value28)+#13#10);
        end;
      end;
      UpdateHostMail8(Temp44);
      LastKey := GetWinPick10(HostMailWriteWrite(1));                 { Check the keyboard input. }
      if LastKey=13 then begin
        exit;
      end;
      Num12 := LastKeyCh;
      for Value28 := 1 to 9 do begin
        if (ProtArea43View[Value28].a or (Value28=1)) and (XferArea7View[Value28].a=Num12) then begin
          byte(Arg16) := Value28;
          Value28 := 9;
        end;
      end;
      if byte(Arg16)<>255 then begin
        GetHostMail5 := true;
      end;
    end;
  end;


  function GetHostMail6: boolean;

  begin
    GetHostMail6 := false;
    {$I+}settextbuf(PbFiArea18, PbFiArea19, 4096); {$I-}
    reset(PbFiArea18);                                                { Open an existing file. }
    if ioresult=0 then begin
      GetHostMail6 := true;
      RunTermEng3('Typed file : '+Temp15+PbFiArea2);
      Value9 := 0;
      FidoArea9 := false;
      {$I+}while not eof(PbFiArea18) and (not FidoArea9 and (not TermEngGetTermEng9(HostArea7) and not GetScreSave)) do
  begin{$I-}
        {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
        UpdateHostMail8(PbFiArea2+#13#10);
        UpdateHostMail9;
      end;
      close(PbFiArea18);                                              { Release the file handle. }
      NodeArea7 := ioresult;
    end else begin
      UpdateHostMail8(#13#10'Could not find file'#13#10);
      WaitTicks(150);
    end;
  end;


  procedure UpdateHostMail13(Arg20: string; Arg16: string);
  var
    ArgView: byte absolute Arg16;

  begin
    if ArgView<>0 then begin
      HostArea := 5000;
      ApAbsPclSetStatus2(ExtPArea, XferArea, HostArea);
      CallArea4 := 1;
      CallArea5 := 0;
      while length(WordAt(Arg16, ord(CallArea4Ch)))<>0 do begin
        { Start the directory search. }
        FindFirst(Arg20+WordAt(Arg16, ord(CallArea4Ch)), 32, PbSeArea409);
        while DosStatus=0 do begin
          ApAbsPclSetStatus3(ExtPArea, XferArea, Arg20+HostArea53);
          inc(CallArea5, NodeArea13);
          UpdateHostMail8(StrUtilCopyText3(NodeArea13, 14)+' '+HostArea53+#13#10);
          FindNext(PbSeArea409);
        end;
        inc(CallArea4);
      end;
      if (XferArea<>nil) and (CallArea5>0) then begin
        UpdateHostMail8(#10'Total size : '+StrUtilCopyText3(CallArea5, 14)+#13#10);
        UpdateHostMail8(#10'RETURN to start, (G)oodbye after transfer, (A)bort'#13#10#10);
        LastKey := 0;                                                 { Check the keyboard input. }
        while (LastKey<>13) and ((LastKey<>65) and ((LastKey<>71) and (LastKey<>291))) do begin
          LastKey := HostMailWriteWrite(1);
        end;
        Value12 := 0;
        if LastKey=71 then begin
          LastKey := 13;
          Value12 := 1;
        end;
        if LastKey=13 then begin
          UpdateHostMail;
          UpdateHostMail8('Protocol: '+GetDialogsProtocol(Value15)+#13#10);
          UpdateHostMail8('Start receiving file(s), hold down CTRL-X to abort'#13#10);
          case Value15 of
            1: begin
              FileArea14 := chr(6);
            end;
            2: begin
              FileArea14 := chr(10);
              PutString(EngArea8, 'ZAP');
            end;
            3: begin
              FileArea14 := chr(8);
            end;
            4: begin
              FileArea14 := chr(0);
            end;
            5: begin
              FileArea14 := chr(2);
            end;
            6: begin
              FileArea14 := chr(3);
            end;
            7: begin
              FileArea14 := chr(4);
            end;
            8: begin
              FileArea14 := chr(5);
            end;
            9: begin
              FileArea14 := chr(7);
            end;
          end;
          ExtProtoUpdateExtProto10(longint(EngArea8), 0, ord(FileArea14), 0, '');
          UpdateHostMail7;
          TermEngClearBuffer;
          if Value12<>0 then begin
            HostMailUpdateHostMail5('GOODBYE', 0);
            ApComUpdateApCom13(EngArea8, Secs2Tics(5));
            WaitTicks(300);
            if Flag2 then begin
              ReportDialogsCarrier2(0);
            end;
            RunTermEng3('User off-line');
            LastKey := 291;                                           { Check the keyboard input. }
          end;
        end;
      end else begin
        UpdateHostMail8('File(s) was not found'#13#10);
        WaitTicks(100);
      end;
      ApAbsPclUpdateApAbsPcl18(longint(ExtPArea), XferArea, HostArea);
    end;
  end;


  procedure UpdateHostMail14(Arg16: string);
  var
    Temp45: TByteArray256;
    Temp46: TByteArray256;
    Temp47: string;
    Flag5: boolean;
    Temp48: TByteArray1;
    Temp49: TStr79;
    Temp50: TByteArray128;
    Temp51: text absolute Temp45;
    Temp52: text absolute Temp46;
    Value29: byte absolute Temp49;
    Temp53: TFields11 absolute Temp47;
    Temp54: TFields absolute Temp50;
    Temp55: TFields absolute Temp45;
    Temp56: TFields absolute Temp46;

  begin
    assign(Temp51, HostArea27+'T-HOLD.BBS');                          { Associate the file with its DOS name. }
    assign(Temp52, HostArea27+'T-HOLD.TMP');
    reset(Temp51);
    if ioresult=0 then begin
      rewrite(Temp52);
      if ioresult=0 then begin
        Arg16 := UpdateApmiApmo4(Arg16);
        {$I+}while not eof(Temp51) do begin{$I-}
          {$I+}readln(Temp51, Temp47); {$I-}
          if (LastKey<>291) and (UpdateApmiApmo4(TrimLeft(TrimRight(SkipWord(Temp47, 1))))=Arg16) then begin
            Temp49 := TrimChars(WordAt(Temp47, 1), [94]);
            if (Value29<>0) and (GetFaxTabl(Temp49) and (FaxTablSetReset(Temp49)>0)) then begin
              Flag5 := Temp53.f=94;
              if Flag3 then begin
                UpdateHostMail8(FormCounGetFormCoun(3));
              end;
              UpdateHostMail8(#13#10#10'Waiting file: ');
              if Flag3 then begin
                UpdateHostMail8(FormCounGetFormCoun(11));
              end;
              UpdateHostMail8(FaxTablGetFaxTabl2(Temp49)+#13#10);
              if Flag3 then begin
                UpdateHostMail8(FormCounGetFormCoun(15));
              end;
              UpdateHostMail8(#13#10'Do you want to download the waiting file (Y/n) ');
              repeat
                LastKey := HostMailWriteWrite(1);                     { Check the keyboard input. }
              until (LastKey=291) or ((LastKey=78) or ((LastKey=89) or (LastKey=13)));
              UpdateHostMail8(#13#10);
              if Flag2 and ((LastKey=89) and (SetuArea10<>187)) then begin
                if Flag3 then begin
                  UpdateHostMail8(FormCounGetFormCoun(14));
                end;
                UpdateHostMail8(#13#10'This function is only available in Terminate PROFESSIONAL');
                UpdateHostMail8(#13#10'Please ask your sysop to upgrade'#13#10#10);
                UpdateHostMail10;
                LastKey := 0;                                         { Check the keyboard input. }
              end;
              if (LastKey=89) or (LastKey=13) then begin
                repeat
                  repeat
                  until GetHostMail5(Value15) or (LastKey=291);
                  UpdateHostMail13(ApmiApmoGetApmiApmo9(FaxTablGetFaxTabl3(Temp49)), FaxTablGetFaxTabl2(Temp49));
                  if Flag3 then begin
                    UpdateHostMail8(FormCounGetFormCoun(3));
                  end;
                  UpdateHostMail8(#13#10#10'Was the file transfered correctly (Y/N) ');
                  repeat
                    LastKey := HostMailWriteWrite(1);                 { Check the keyboard input. }
                  until (LastKey=291) or ((LastKey=78) or (LastKey=89));
                  UpdateHostMail8(#13#10);
                  if LastKey=78 then begin
                    if Flag3 then begin
                      UpdateHostMail8(FormCounGetFormCoun(7));
                    end;
                    UpdateHostMail8(#13#10'Do you want to try again (Y/N) or (R)emove file from queue ');
                    repeat
                      LastKey := HostMailWriteWrite(1);
                    { Check the keyboard input. }
                    until (LastKey=291) or ((LastKey=78) or ((LastKey=89) or (LastKey=82)));
                    UpdateHostMail8(#13#10);
                    if (LastKey=78) or (LastKey=291) then begin
                      {$I+}writeln(Temp52, Temp47); {$I-}
                    end;
                  end else if LastKey=89 then begin
                    if Flag5 then begin
                      assign(Temp54, Temp49);
                      erase(Temp54);
                      NodeArea7 := ioresult;
                    end;
                    LastKey := 78;                                    { Check the keyboard input. }
                  end;
                until (LastKey=291) or ((LastKey=78) or (LastKey=82));
              end else begin
                {$I+}writeln(Temp52, Temp47); {$I-}
              end;
            end;
          end else begin
            {$I+}writeln(Temp52, Temp47); {$I-}
          end;
        end;
        close(Temp51);                                                { Release the file handle. }
        NodeArea7 := ioresult;
        close(Temp52);
        NodeArea7 := ioresult;
        erase(Temp55);
        NodeArea7 := ioresult;
        rename(Temp56, HostArea27+'T-HOLD.BBS');
        NodeArea7 := ioresult;
        FindFirst(HostArea27+'T-HOLD.BBS', 32, PbSeArea409);
        if (DosStatus=0) and (pointer(NodeArea13)=nil) then begin
          erase(Temp56);                                              { Remove the file from disk. }
        end;
        NodeArea7 := ioresult;
        NodeArea7 := ioresult;
      end;
    end;
  end;


  procedure UpdateHostMail15;
  var
    Num12: word;
    Total2: TStr5;
    Value30: byte absolute Total2;

  begin
    repeat
      HostMailUpdateHostMail5('BULLETIN', 0);
      Value30 := 0;
      if Flag3 then begin
        UpdateHostMail8(FormCounGetFormCoun(3));
      end;
      UpdateHostMail8(#13#10'Enter bulletin number (Return to exit) : ');
      if Flag3 then begin
        UpdateHostMail8(FormCounGetFormCoun(11));
      end;
      GetHostMail3(Total2, 3, 3);
      UpdateHostMail8(#13#10);
      if Value30<>0 then begin
        { Associate the file with its DOS name. }
        assign(PbFiArea18, HostArea27+'BULLE'+ZeroPad(LeadingNumber(Total2), 3)+'.TXT');
        if GetHostMail6 then begin
          UpdateHostMail8(#13#10'Download file (y/N) A=All bulletins :');
          Num12 := HostMailWriteWrite(1);
          if ((Num12=89) or (Num12=65)) and GetHostMail5(Value15) then begin
            UpdateHostMail;
            if Num12=89 then begin
              UpdateHostMail13(HostArea27, 'BULLE'+ZeroPad(LeadingNumber(Total2), 3)+'.TXT');
            end else if Num12=65 then begin
              UpdateHostMail13(HostArea27, 'BULLETIN.ASC BULLE???.TXT');
            end;
          end;
        end;
        Total2 := ' ';
        Num12 := 0;
      end;
    until (Value30=0) or (Num12=291);
  end;


  procedure HostMailUpdateUser;

  begin
    if Flag3 then begin
      UpdateHostMail8(FormCounGetFormCoun(14));
    end;
    UpdateHostMail8(#13#10'Say goodbye (y/N): ');
    LastKey := HostMailWriteWrite(1);                                 { Check the keyboard input. }
    UpdateHostMail8(#13#10);
    if LastKey=89 then begin
      HostMailUpdateHostMail5('GOODBYE', 0);
      ApComUpdateApCom13(EngArea8, Secs2Tics(5));
      WaitTicks(300);
      if Flag2 then begin
        ReportDialogsCarrier2(0);
      end;
      RunTermEng3('User off-line');
      LastKey := 291;                                                 { Check the keyboard input. }
    end;
  end;


  procedure UpdateHostMail16;
  var
    Num12: word;
    Temp44: TByteArray256;
    Letter3: char;
    Value27: byte;
    Temp57: TByteArray1050;
    Temp58: text absolute Temp44;
    Temp59: TItems2 absolute Temp57;
    Temp60: TFields14 absolute Temp57;
    Value31: byte absolute Num12;

  begin
    assign(Temp58, HostArea27+'T-PUBLIC.BBS');                        { Associate the file with its DOS name. }
    reset(Temp58);
    if ioresult=0 then begin
      Value27 := 0;
      fillchar(Temp57, 1050, 0);
      {$I+}while (Value27<25) and not eof(Temp58) do begin{$I-}
        readln(Temp58, PbFiArea2);
        PbFiArea2 := TrimLeft(PbFiArea2);
        if (PbFiArea2Ch<>#0) and (UserArea16<>'%') then begin
          inc(Value27);
          Temp59[Value27].a := StrUtilGetStrUtil43(WordAt(PbFiArea2, 1));
          { Extract the required part of the string. }
          Temp60.f[Value27].a := copy(WordAt(PbFiArea2, 2), 1, 40);
        end;
      end;
      close(Temp58);
      if ioresult=0 then begin
        repeat
          HostMailUpdateHostMail5('PUBLIC', 0);
          if Flag3 then begin
            UpdateHostMail8(FormCounGetFormCoun(3));
          end;
          UpdateHostMail8(#13#10'Enter command (Return to exit) : ');
          if Flag3 then begin
            UpdateHostMail8(FormCounGetFormCoun(11));
          end;
          Num12 := HostMailWriteWrite(1);
          if (Num12=71) or (Num12=13) and ((UserArea73=2) and (Value7=78)) then begin
            HostMailUpdateUser;
            if Num12<>291 then begin
              Num12 := 0;
            end;
          end else begin
            Letter3 := chr(0);
            for CallArea4 := 1 to Value27 do begin
              if Temp59[CallArea4].a=Value31 then begin
                Letter3 := CallArea4Ch;
              end;
            end;
            if Letter3<>#0 then begin
              UpdateHostMail;
              if GetHostMail5(Value15) then begin
                UpdateHostMail;
                UpdateHostMail13(FaxTablGetFaxTabl3(Temp60.f[ord(Letter3)].a), FaxTablGetFaxTabl2(Temp60.f[ord(
  Letter3)].a));
              end;
            end;
          end;
        until (Num12=291) or (Num12=13);
      end;
    end;
  end;


  procedure UpdateHostMail17;
  var
    Temp61: TByteArray256;
    Temp45: TByteArray256;
    Num13: word;
    Num14: word;
    Num15: word;
    Total3: longint;
    Temp51: text absolute Temp45;
    Temp62: text absolute Temp61;
    Temp63: TFields absolute Temp45;
    Temp64: TFields absolute Temp61;

  begin
    assign(Temp51, StarArea15+'DORINFO1.DEF');                        { Associate the file with its DOS name. }
    assign(Temp62, StarArea15+'DOOR.SYS');
    erase(Temp63);
    if ioresult=0 then begin
    end;
    erase(Temp64);
    if ioresult=0 then begin
    end;
    if UserArea75<>0 then begin
      rewrite(Temp51);
      if ioresult=0 then begin                                        { Check the file operation. }
        {$I+}writeln(Temp51, UserArea64); {$I-}
        {$I+}writeln(Temp51, WordAt(ImpoArea9, 1)); {$I-}
        {$I+}writeln(Temp51, TrimLeft(SkipWord(ImpoArea9, 1))); {$I-}
        if Flag2 then begin
          {$I+}writeln(Temp51, 'COM'+LongStr(word(ord(ModeArea5)))); {$I-}
        end else begin
          {$I+}writeln(Temp51, 'COM0'); {$I-}
        end;
        if Flag2 then begin
          {$I+}write(Temp51, LongStr(ModeArea6)); {$I-}
        end else begin
          {$I+}write(Temp51, chr(48)); {$I-}
        end;
        {$I+}writeln(Temp51, ' BAUD-R,'+ModeArea9+','+LongStr(word(ModeArea7))+','+LongStr(word(ord(ModeArea8)))); {$I-}
        {$I+}writeln(Temp51, chr(48)); {$I-}
        {$I+}writeln(Temp51, WordAt(Temp18, 1)); {$I-}
        {$I+}writeln(Temp51, TrimLeft(SkipWord(Temp18, 1))); {$I-}
        if Temp22.f<>0 then begin
          {$I+}writeln(Temp51, Temp23.f); {$I-}
        end else if Value19<>0 then begin
          {$I+}writeln(Temp51, Temp24); {$I-}
        end else if Temp25.f<>0 then begin
          {$I+}writeln(Temp51, Temp26.f); {$I-}
        end else begin
          {$I+}writeln(Temp51, Temp27); {$I-}
        end;
        if Flag3 then begin
          {$I+}writeln(Temp51, chr(49)); {$I-}
        end else begin
          {$I+}writeln(Temp51, chr(48)); {$I-}
        end;
        if Value17=83 then begin
          {$I+}writeln(Temp51, chr(52)); {$I-}
        end else if Value17=67 then begin
          {$I+}writeln(Temp51, chr(51)); {$I-}
        end else if Value17=80 then begin
          {$I+}writeln(Temp51, chr(50)); {$I-}
        end else begin
          {$I+}writeln(Temp51, chr(49)); {$I-}
        end;
        if Num3=0 then begin
          {$I+}writeln(Temp51, '1440'); {$I-}
        end else begin
          {$I+}writeln(Temp51, LongStr(Num3-(MenuFmtGetMenuFmt7-Num8+Temp19.f))); {$I-}
        end;
        close(Temp51);                                                { Release the file handle. }
      end;
      rewrite(Temp62);
      if ioresult=0 then begin
        if Flag2 then begin
          {$I+}writeln(Temp62, 'COM'+LongStr(word(ord(ModeArea5)))+':'); {$I-}
        end else begin
          {$I+}writeln(Temp62, 'COM0:'); {$I-}
        end;
        if Flag2 then begin
          {$I+}writeln(Temp62, LongStr(ModeArea6)); {$I-}
        end else begin
          {$I+}writeln(Temp62, chr(48)); {$I-}
        end;
        {$I+}writeln(Temp62, LongStr(word(ModeArea7))); {$I-}
        {$I+}writeln(Temp62, LongStr(word(ord(ModeArea8)))); {$I-}
        if Flag2 then begin
          {$I+}writeln(Temp62, LongStr(DialArea23)); {$I-}
        end else begin
          {$I+}writeln(Temp62, chr(48)); {$I-}
        end;
        {$I+}writeln(Temp62, chr(89)); {$I-}
        {$I+}writeln(Temp62, chr(78)); {$I-}
        {$I+}writeln(Temp62, copy(YesNo(boolean(HostArea28)), 1, 1)); {$I-}
        {$I+}writeln(Temp62, copy(YesNo(boolean(HostArea28)), 1, 1)); {$I-}
        {$I+}writeln(Temp62, Temp18); {$I-}
        if Temp22.f<>0 then begin
          {$I+}writeln(Temp62, Temp23.f); {$I-}
        end else if Value19<>0 then begin
          {$I+}writeln(Temp62, Temp24); {$I-}
        end else if Temp25.f<>0 then begin
          {$I+}writeln(Temp62, Temp26.f); {$I-}
        end else begin
          {$I+}writeln(Temp62, Temp27); {$I-}
        end;
        {$I+}writeln(Temp62, Temp8); {$I-}
        {$I+}writeln(Temp62, Temp9); {$I-}
        {$I+}writeln(Temp62, Temp21.f); {$I-}
        if Value17=83 then begin
          {$I+}writeln(Temp62, chr(52)); {$I-}
        end else if Value17=67 then begin
          {$I+}writeln(Temp62, chr(51)); {$I-}
        end else if Value17=80 then begin
          {$I+}writeln(Temp62, chr(50)); {$I-}
        end else begin
          {$I+}writeln(Temp62, chr(49)); {$I-}
        end;
        {$I+}writeln(Temp62, chr(48)); {$I-}
        DaysToDate(Num5, Num15);
        {$I+}writeln(Temp62, ZeroPad(Num14, 2)+'-'+ZeroPad(Num13, 2)+'-'+ZeroPad(Num15, 2)); {$I-}
        Total3 := Num3-(MenuFmtGetMenuFmt7-Num8+Temp19.f);
        {$I+}writeln(Temp62, LongStr(Total3*60)); {$I-}
        {$I+}writeln(Temp62, LongStr(Total3)); {$I-}
        if Flag3 then begin
          {$I+}writeln(Temp62, 'GR'); {$I-}
        end else begin
          {$I+}writeln(Temp62, 'NG'); {$I-}
        end;
        {$I+}writeln(Temp62, '24'); {$I-}
        {$I+}writeln(Temp62, chr(78)); {$I-}
        {$I+}writeln(Temp62); {$I-}
        {$I+}writeln(Temp62); {$I-}
        DaysToDate(Num7, Num15);
        {$I+}writeln(Temp62, ZeroPad(Num14, 2)+'-'+ZeroPad(Num13, 2)+'-'+ZeroPad(Num15, 2)); {$I-}
        {$I+}writeln(Temp62, chr(48)); {$I-}
        {$I+}writeln(Temp62, chr(90)); {$I-}
        {$I+}writeln(Temp62, chr(48)); {$I-}
        {$I+}writeln(Temp62, chr(48)); {$I-}
        {$I+}writeln(Temp62, chr(48)); {$I-}
        {$I+}writeln(Temp62, '32000'); {$I-}
        {$I+}writeln(Temp62, '01-01-80'); {$I-}
        {$I+}writeln(Temp62, HostArea27); {$I-}
        {$I+}writeln(Temp62, HostArea27); {$I-}
        {$I+}writeln(Temp62, ImpoArea9); {$I-}
        {$I+}writeln(Temp62); {$I-}
        {$I+}writeln(Temp62); {$I-}
        {$I+}writeln(Temp62, chr(89)); {$I-}
        {$I+}writeln(Temp62, chr(78)); {$I-}
        {$I+}writeln(Temp62, chr(89)); {$I-}
        {$I+}writeln(Temp62, chr(55)); {$I-}
        {$I+}writeln(Temp62, chr(48)); {$I-}
        DaysToDate(Num5, Num15);
        {$I+}writeln(Temp62, ZeroPad(Num14, 2)+'-'+ZeroPad(Num13, 2)+'-'+ZeroPad(Num15, 2)); {$I-}
        {$I+}writeln(Temp62, ZeroPad(MenuFmtGetMenuFmt7 div 60, 2)+'-'+ZeroPad(MenuFmtGetMenuFmt7 mod 60, 2)); {$I-}
        {$I+}writeln(Temp62, ZeroPad(Num4 div 60, 2)+'-'+ZeroPad(Num4 mod 60, 2)); {$I-}
        {$I+}writeln(Temp62, '32768'); {$I-}
        {$I+}writeln(Temp62, chr(48)); {$I-}
        {$I+}writeln(Temp62, chr(48)); {$I-}
        {$I+}writeln(Temp62, chr(48)); {$I-}
        {$I+}writeln(Temp62, Temp28.f); {$I-}
        {$I+}writeln(Temp62, chr(48)); {$I-}
        {$I+}writeln(Temp62, chr(48)); {$I-}
        close(Temp62);                                                { Release the file handle. }
      end;
    end;
  end;


  procedure UpdateHostMail18;
  var
    Temp65: TStr3;
    Temp42: TByteArray24;
    Temp43: TItems3 absolute Temp42;
    Value32: byte absolute Temp65;
    Temp66: TFields11 absolute Temp65;

  begin
    for CallArea5 := 3 to 26 do begin
      CallArea6 := longint(1) shl CallArea5;
      if PbSeArea58 and CallArea6<>0 then begin
        if FaxTablGetFaxTabl4(CallArea5Value)<>(-1) then begin
          Temp43[CallArea5Word] := 1;
        end else begin
          Temp43[CallArea5Word] := 0;
        end;
      end;
    end;
    UpdateHostMail;
    UpdateHostMail8('Drive  Size          Free  Current dir'#13#10#10);
    FidoArea9 := false;
    ImpoArea := false;
    HostArea6 := 0;
    for CallArea4 := 3 to 26 do begin
      if NumFmtGetNumFmt20(ord(CallArea4Ch)) then begin
        NumFArea := CallArea4-1;
        SetNumFmt(NumFmtCallDos6, Value32);
        CallArea5 := (word(Temp66.f)+longint(word(Value32))*60)*75*NumFmtCallDos5(0);
        getdir(ord(CallArea4Ch), PbFiArea2);                          { Save the current directory. }
        UpdateHostMail8(PadRight('  '+chr(CallArea4+64)+'  CD-ROM  App. '+NumberField(CallArea5 div 1000000, 4)+' MB',
  27)+PbFiArea2+
    #13#10);
      end else if (Temp43[CallArea4]<>0) and (FaxTablGetFaxTabl4(ord(CallArea4Ch))<>(-1)) then begin
        PbFiArea2 := '  '+chr(CallArea4+64)+' ';
        if FaxTablGetFaxTabl4(ord(CallArea4Ch))=1 then begin
          PbFiArea2 := PbFiArea2+'>1 Giga';
          ImpoArea := true;
        end else begin
          PbFiArea2 := PbFiArea2+'  '+NumberField(FaxTablGetFaxTabl4(ord(CallArea4Ch)) div 1000000, 4)+'M';
        end;
        if FaxTablGetFaxTabl5(ord(CallArea4Ch))=1 then begin
          PbFiArea2 := PbFiArea2+'       >1 Giga';
          HostArea6 := 1;
        end else begin
          PbFiArea2 := PbFiArea2+StrUtilCopyText3(FaxTablGetFaxTabl5(ord(CallArea4Ch)), 14);
        end;
        getdir(ord(CallArea4Ch), HostArea55);                         { Save the current directory. }
        ImpoArea3 := ApmiApmoGetApmiApmo9(HostArea55)+'.';
        if FaxTablGetFaxTabl(ImpoArea3) then begin
          HostArea55 := ImpoArea3;
        end;
        PbFiArea2 := PbFiArea2+'  '+HostArea55;
        UpdateHostMail8(PbFiArea2+#13#10);
      end;
    end;
    CallArea5 := 0;
    CallArea6 := 0;
    for CallArea4 := 3 to 26 do begin
      if Temp43[CallArea4]<>0 then begin
        CallArea7 := FaxTablGetFaxTabl4(ord(CallArea4Ch));
        CallArea8 := FaxTablGetFaxTabl5(ord(CallArea4Ch));
        inc(CallArea5, CallArea7 div 1000000);
        inc(CallArea6, CallArea8 div 1000000);
        Temp43[CallArea4] := 0;
        for SetuArea12 := 3 to 26 do begin
          if (Temp43[SetuArea12]<>0) and (FaxTablGetFaxTabl5(SetuArea12Value)=CallArea8) then begin
            Temp43[SetuArea12] := 0;
          end;
        end;
      end;
    end;
    PbFiArea2 := #10'Total: ';
    if ImpoArea then begin
      PbFiArea2 := PbFiArea2+'>1 Giga   ';
    end else begin
      PbFiArea2 := PbFiArea2+LongStr(CallArea5)+'M';
    end;
    PbFiArea2 := PbFiArea2+'  Free: ';
    if HostArea6<>0 then begin
      PbFiArea2 := PbFiArea2+'>1 Giga';
    end else begin
      PbFiArea2 := PbFiArea2+LongStr(CallArea6)+'M';
    end;
    UpdateHostMail8(PbFiArea2+#13#10);
    if ImpoArea or (HostArea6<>0) then begin
      UpdateHostMail8('(OS fails to report larger than 1 Giga)'#13#10);
    end;
    UpdateHostMail10;
  end;


  function GetHostMail7(Arg16: byte): boolean;

  begin
    GetHostMail7 := (Arg16=78) or ((Arg16=80) and (Value7 in [67, 80, 83]) or ((Arg16=67) and (Value7 in [67, 83]) or (
  Arg16=83)
    and (Value7 in [83])));
  end;


  procedure UpdateHostMail19;
  var
    Temp61: TByteArray256;
    Temp67: TByteArray44;
    Temp68: TByteArray1;
    Temp69: TStr200;
    Total4: longint;
    Temp70: string;
    Temp71: text absolute Temp61;

  begin
    LastKey := 0;                                                     { Check the keyboard input. }
    Value9 := 0;
    if Flag3 then begin
      Temp69 := #27'[36mƒ'#27'[0;36mƒ'#27'[1;34mƒ'#27'[0;34m'+RepeatChar(196, 70)+
    #27'[1mƒ'#27'[0;36mƒ'#27'[1mƒ'#27'[0;37m'#13#10;
    end else begin
      Temp69 := RepeatChar(196, 76)+#13#10;
    end;
    if TermKeysFindTermKeys2('T-FILES.BBS') then begin
      assign(Temp71, HostArea27+'T-FILES.BBS');
    end else begin
      assign(Temp71, 'T-FILES.BBS');                                  { Associate the file with its DOS name. }
    end;
    reset(Temp71);
    if ioresult=0 then begin
      if Flag3 then begin
        UpdateHostMail8(#27'[2J');
      end else begin
        UpdateHostMail8(#12);
      end;
      if Flag3 then begin
        UpdateHostMail8(FormCounGetFormCoun(14));
      end;
      UpdateHostMail8(' Area   Description'#13#10);
      UpdateHostMail8(Temp69);
      FidoArea9 := false;
      if Value20<>0 then begin
        if Flag3 then begin
          UpdateHostMail8(FormCounGetFormCoun(11));
        end;
        UpdateHostMail8(NumberField(0, 5)+'   ');
        if Flag3 then begin
          UpdateHostMail8(FormCounGetFormCoun(7));
        end;
        UpdateHostMail8('Your private area'#13#10);
      end;
      {$I+}while not eof(Temp71) and not FidoArea9 do begin{$I-}
        {$I+}readln(Temp71, PbFiArea2); {$I-}
        ImpoArea3 := UpdateApmiApmo4(WordAt(PbFiArea2, 1));
        { Start the directory search. }
        FindFirst(ApmiApmoGetApmiApmo9(WordAt(PbFiArea2, 3))+'*.*', 32, Temp67);
        if (DosStatus<>3) and ((PbFiArea2Ch<>#0) and ((UserArea16<>'%') and GetHostMail7(MailHeader))) then begin
          if Flag3 then begin
            UpdateHostMail8(FormCounGetFormCoun(11));
          end;
          UpdateHostMail8(NumberField(LeadingNumber(WordAt(PbFiArea2, 2)), 5)+'   ');
          if Flag3 then begin
            UpdateHostMail8(FormCounGetFormCoun(7));
          end;
          PbFiArea2 := TrimLeft(SkipWord(SkipWord(SkipWord(PbFiArea2, 1), 1), 1));
          UpdateHostMail8(PbFiArea2+#13#10);
          UpdateHostMail9;
        end;
      end;
      close(Temp71);                                                  { Release the file handle. }
      NodeArea7 := ioresult;
      UpdateHostMail8(Temp69);
      if Flag3 then begin
        UpdateHostMail8(FormCounGetFormCoun(7));
      end;
      UpdateHostMail8(#13#10'Select area : ');
      PbFiArea2Ch := chr(0);
      Value10 := 1;
      GetHostMail3(PbFiArea2, 6, 3);
      Value10 := 0;
      UpdateHostMail8(#13#10);
      if PbFiArea2Ch<>#0 then begin
        Total4 := LeadingNumber(PbFiArea2);
        if (pointer(Total4)=nil) and (Value20<>0) then begin
          Temp15 := ApmiApmoGetApmiApmo9(FExpand(Temp6));
        end else begin
          reset(Temp71);                                              { Open an existing file. }
          if ioresult=0 then begin
            FidoArea9 := false;
            {$I+}while not eof(Temp71) and not FidoArea9 do begin{$I-}
              {$I+}readln(Temp71, PbFiArea2); {$I-}
              ImpoArea3 := UpdateApmiApmo4(WordAt(PbFiArea2, 1));
              Temp70 := ApmiApmoGetApmiApmo9(WordAt(PbFiArea2, 3));
              FindFirst(Temp70+'*.*', 32, Temp67);
              if (DosStatus<>3) and ((PbFiArea2Ch<>#0) and ((UserArea16<>'%') and (GetHostMail7(MailHeader) and (
  LeadingNumber(
    WordAt(PbFiArea2, 2))=Total4)))) then begin
                FidoArea9 := true;
              end;
            end;
            close(Temp71);                                            { Release the file handle. }
            NodeArea7 := ioresult;
            if FidoArea9 then begin
              Temp15 := Temp70;
            end else begin
              if Flag3 then begin
                UpdateHostMail8(FormCounGetFormCoun(14));
              end;
              UpdateHostMail8(#13#10'Area not available'#13#10);
              UpdateHostMail10;
            end;
          end;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  end;


  procedure UpdateHostMail20;
  var
    Temp72: TStr25;
    Value33: byte absolute Temp72;

  begin
    repeat
      Value33 := 0;
      repeat
        PbFiArea2Ch := chr(0);
        UpdateHostMail11('Password        : ', PbFiArea2, 24, 3, 2);
        if PbFiArea2Ch<#4 then begin
          UpdateHostMail8('Passwords must be 4 characters or longer, please try again'#13#10);
        end else if not DialogsAllocBufferPassword(PbFiArea2, 255, 0) then begin
          UpdateHostMail8('Illegal password detected, please select another'#13#10);
          PbFiArea2Ch := chr(0);
        end;
      until (PbFiArea2Ch>=#4) or (LastKey=291);                       { Check the keyboard input. }
      UpdateHostMail11('Retype password : ', Value33, 24, 3, 2);
      if (LastKey<>291) and (UpdateApmiApmo4(PbFiArea2)<>UpdateApmiApmo4(Temp72)) then begin
        UpdateHostMail8('Passwords did not match, please try again'#13#10);
        WaitTicks(100);
      end;
    until (Temp72=PbFiArea2) or (LastKey=291);
    if LastKey<>291 then begin
      Temp21.f := PbFiArea2;
    end;
  end;


  procedure UpdateHostMail21;

  begin
    repeat
      UpdateHostMail8(#13#10);
      UpdateHostMail11('Organisation ...: ', Temp22.f, 50, 7, 0);
      UpdateHostMail11('Address 1/3 ....: ', Temp27, 50, 7, 0);
      UpdateHostMail11('Address 2/3 ....: ', Temp25.f, 50, 7, 0);
      UpdateHostMail11('Address 3/3 ....: ', Value19, 50, 7, 0);
      UpdateHostMail11('Data phone .....: ', Temp9, 25, 7, 0);
      UpdateHostMail11('Voice phone ....: ', Temp8, 25, 7, 0);
      if Flag3 then begin
        UpdateHostMail8(FormCounGetFormCoun(11));
      end;
      UpdateHostMail8(#10#13'Are your answers correct (Y/N): ');
      if Flag3 then begin
        UpdateHostMail8(FormCounGetFormCoun(3));
      end;
      repeat
        LastKey := HostMailWriteWrite(1);                             { Check the keyboard input. }
      until (LastKey=291) or ((LastKey=78) or (LastKey=89));
      if LastKey<>291 then begin
        UpdateHostMail8(LastKeyCh+#13#10);
      end;
    until (LastKey=89) or (LastKey=291);
  end;


  procedure UpdateHostMail22;
  var
    Temp65: longint;
    Total2: longint;
    Value34: byte;
    Temp73: TByteArray1;
    Value35: byte;
    Temp74: TStr50;
    Addr: pointer;
    Temp75: TStr25;
    Value36: byte absolute Temp74;
    Value37: byte absolute Temp75;
    Temp76: TStr24 absolute Temp75;

    procedure UpdateHostMail23;

    begin
      CloseWindow;
      Temp19.f := MenuFmtGetMenuFmt7-Num8+Temp19.f;
      if Total>=0 then begin
        SeekWrite(Temp18, Total, PByte(Addr)^);
      end;
      UpdateHostUser(1, PByte(Addr)^);
      if UserArea54<>0 then begin
        Value16 := HostArea44;
        HostArea44 := 0;
        if not RunExternalProgram('', UserArea54Text, 0, 0, 1) then begin
          TermKeysUpdateTermKeys19('Error running after user program', 1);
        end;
        HostArea44 := Value16;
      end;
    end;


  begin
    HostNewsSetReset;
    Addr := nil;
    Addr := new(PObjectView, InitHostUser(HostArea27+'T-USERS.BBS'));
    if Addr<>nil then begin
      fillchar(Temp18, 512, 0);                                       { Initialise the work area. }
      Value5 := 1;
      Value18 := 1;
      Value8 := 0;
      TermEngClearBuffer;
      RunTermEng3('User online');
      UpdateHostMail7;
      OpenWindow(1, 1, ScreenCols, char(ord(ScreenRows)-1), UserArea31, UserArea32, 0, 0, HostArea11, '');
      RunWindows3;
      UpdateHostMail;
      if Flag2 then begin
        Flag3 := false;
        PutString(EngArea8, #27'[6n');
        StartClock(8);                                                { Mark the start of the interval. }
        Value36 := 0;
        while (ElapsedSecs(8)<7) and not Flag3 do begin
          if TermEngGetTermEng9(InfoArea4) and (Value36<40) then begin
            Temp74 := Temp74+InfoArea4;
            if (pos(#27'[', Temp74)<>0) and (pos('R', Temp74)<>0) then begin
              Flag3 := true;
            end;
          end;
        end;
      end else begin
        Flag3 := true;
      end;
      if Flag2 then begin
        PutString(EngArea8, #13#13#13'TQ'#8#8);
      end;
      StartClock(8);                                                  { Mark the start of the interval. }
      Num8 := MenuFmtGetMenuFmt7;
      HostMailUpdateHostMail5('WELCOME', 0);
      if Flag3 then begin
        UpdateHostMail8(FormCounGetFormCoun(7));
      end;
      UpdateHostMail8(GetStrUtil14('PP{Ï'#28'Sœ?'#5'å'',˛Ê˜√û€Ô›'#13, 48431, -1161925908)+KeysArea5+GetStrUtil14(
  '-wC€*ƒ<·ë', 33130,
    -1161939525)+#13#10);
      UpdateHostMail8(RepeatChar(ord(CallArea16), 35)+#13#10#13#10);
      if Flag2 then begin
        while ElapsedSecs(8)<2 do begin
        end;
        while CompArea4(EngArea8)<>0 do begin
          TermEngGetTermEng9(HostArea7);
        end;
        CallArea4 := pos('T001', HostLine);                           { Locate the text in the string. }
        if CallArea4<>0 then begin
          Temp74 := copy(HostLine, CallArea4, 50);
          Temp74 := copy(Temp74, pos(';+', Temp74)+1+1, 8);
          if VideHelpGetVideHelp(TermKeysGetTermKeys35)=Temp74 then begin
            UpdateHostMail;
            UpdateHostMail8(GetStrUtil14('Ùú.'#29'í'#9'ÑpJ#/='#6'“ƒ{´˛#'#12'f–±l:1'#15#11'˝'#10#9'»„('#8#1'9·', 10608,
    -1161922394)+#13#10#10);
            UpdateHostMail8(GetStrUtil14(
    'ïö@q—c¢†ÛÄ'#11'Zo%RU⁄≈ÏŸ'#27'€Yüdæì'#15'èY'#5'2óX«Oñ'#15'E'#20'qX'#15'%Í'#25#5#5#4'øFŒ®A', 87322, -1161905979)+
    #13#10#10);
            UpdateHostMail8(GetStrUtil14(']#9"HE¬R«*È Ø–ddØ/Xq1«yp6jIÔˆÓc¶¶ıo∑N†ü€∞5$eRFsˆÒ?ú°+®', 5262, -1161918372)+
  #13#10);
            UpdateHostMail8(GetStrUtil14('`Pìdßc©©Ñ'#2'} å2 Ø'#6'ÿºN¶''kqÁ….'#21#14'¬í–#Ú'#7'iï(ªﬂ—^æ‘©'#10'mø', 75191,
    -1161907596)+#13#10#10);
            WaitTicks(300);
            UpdateHostMail8(GetStrUtil14('NÖ&Ü;!Ãîƒ'#7'Ë„Û»jı•'#7'‡ÿÖóW'#0#7'[≈ó'#26'AÅ7éG˘≤ï'#1'ù'#15'»:fø7œé˝¯œfó6',
  56488,
    -1161904311)+#13#10#10);
            CallArea4 := 30;
            repeat
              UpdateHostMail8(#13+NumberField(CallArea4, 2));
              WaitTicks(100);
              dec(CallArea4);
            until CallArea4=0;
            UpdateHostMail8(#13#10);
          end;
        end;
      end;
      if SetuArea10=139 then begin
        if StarArea11=0 then begin
          UpdateHostMail8(GetStrUtil14('>†fã©é2≈\ºI˘èbπVÄ', 98498, -1161945329));
          if KeysArea33+21<KeysArea25 then begin
            UpdateHostMail8('Expired '+LongStr(KeysArea25-KeysArea33)+' days');
          end else begin
            UpdateHostMail8(LongStr(KeysArea33+21-KeysArea25)+' days left');
          end;
          UpdateHostMail8(')'#13#10);
        end;
      end else begin
        PbFiArea2 := GetKeyTables(1, 1);
        if pos('/', PbFiArea2)<>0 then begin                          { Locate the text in the string. }
          delete(PbFiArea2, 1, pos('/', PbFiArea2));
        end;
        PbFiArea2 := TrimLeft(PbFiArea2);
        UpdateHostMail8(GetStrUtil14(' T÷v®≥Z'#13'P¬|R‰¸', 63537, -1161950762)+PbFiArea2+#13#10);
      end;
      Total := -1;
      Value34 := 0;
      LastKey := 0;
      Num3 := 15;
      { Check the keyboard input. }
      while (Value34<3) and ((Total=(-1)) and (LastKey<>291)) do begin
        PbFiArea2Ch := chr(0);
        while (PbFiArea2Ch=#0) and (LastKey<>291) do begin
          if Flag3 then begin
            UpdateHostMail8(FormCounGetFormCoun(3));
          end;
          UpdateHostMail8(#13#10'Name    : ');
          TermEngClearBuffer;
          if Flag3 then begin
            UpdateHostMail8(FormCounGetFormCoun(11));
          end;
          GetHostMail3(PbFiArea2, 51, 0);
          PbFiArea2 := TrimLeft(TrimRight(PbFiArea2));
          if PbFiArea2Ch<>#0 then begin
            RunTermEng3('Name entered: '+PbFiArea2);
          end;
        end;
        Total2 := GetCopy(PByte(Addr)^);
        for Temp65 := 0 to Total2-1 do begin
          SeekRead(Temp18, Temp65, PByte(Addr)^);
          if (Value4 and 1=0) and (UpdateApmiApmo4(PbFiArea2)=UpdateApmiApmo4(Temp18)) then begin
            Total := Temp65;
            break;
          end;
        end;
        if Total=(-1) then begin
          fillchar(Temp18, 512, 0);                                   { Initialise the work area. }
          Value5 := 1;
          Value18 := 1;
          Value34 := 0;
          HostMailUpdateHostMail5('NEWUSER', 1);
          if Flag3 then begin
            UpdateHostMail8(FormCounGetFormCoun(3));
          end;
          UpdateHostMail8(#13#10'Name entered : ');
          if Flag3 then begin
            UpdateHostMail8(FormCounGetFormCoun(11));
          end;
          UpdateHostMail8(StrUtilGetStrUtil42(PbFiArea2)+#13#10#10);
          if Flag3 then begin
            UpdateHostMail8(FormCounGetFormCoun(3));
          end;
          UpdateHostMail8('Did you enter the name correctly');
          if Flag3 then begin
            UpdateHostMail8(FormCounGetFormCoun(11));
          end;
          UpdateHostMail8(' (Y/n) : ');
          repeat
            LastKey := HostMailWriteWrite(1);                         { Check the keyboard input. }
          until (LastKey=291) or ((LastKey=78) or ((LastKey=89) or (LastKey=13)));
          if LastKey<>291 then begin
            UpdateHostMail8(LastKeyCh+#13#10);
          end;
          if (LastKey=89) or (LastKey=13) then begin
            Total := -2;
          end;
        end;
        inc(Value34);
      end;
      if (Total>=0) and (LastKey<>291) then begin                     { Check the keyboard input. }
        if Temp29.f<>0 then begin
          Value34 := 0;
          FidoArea9 := false;
          repeat
            Value37 := 0;
            while (Value37=0) and (LastKey<>291) do begin
              if Flag3 then begin
                UpdateHostMail8(FormCounGetFormCoun(3));
              end;
              UpdateHostMail8(#13#10'Password: ');
              if Flag3 then begin
                UpdateHostMail8(FormCounGetFormCoun(11));
              end;
              TermEngClearBuffer;
              GetHostMail3(Temp76, 30, 2);
            end;
            if UpdateApmiApmo4(Temp75)=UpdateApmiApmo4(Temp21.f) then begin
              FidoArea9 := true;
            end;
            inc(Value34);
          until FidoArea9 or ((Value34>=3) or (LastKey=291));         { Check the keyboard input. }
          if not FidoArea9 or (LastKey=291) then begin
            RunTermEng3('Password error, disconnecting');
            UpdateHostMail8(#13#10'Disconnecting'#13#10);
            WaitTicks(100);
            if Flag2 then begin
              ReportDialogsCarrier2(0);
            end;
            UpdateHostMail23;
            exit;
          end;
        end;
      end else if (Total<0) and (LastKey<>291) then begin
        if (Total=(-2)) and HostArea26 then begin
          if (SetuArea10<>187) and ((StarArea11=0) and (TermKeysGetTermKeys36>21)) then begin
            if Flag3 then begin
              UpdateHostMail8(FormCounGetFormCoun(11));
            end;
            UpdateHostMail8(#13#10'No more new users allowed by using Terminate evaluation copy'#13#10);
            RunTermEng4;
            WaitTicks(100);
            RunTermEng4;
            if Flag2 then begin
              ReportDialogsCarrier2(0);
            end;
            UpdateHostMail23;
            exit;
          end;
          Temp18 := PbFiArea2;
          Value17 := UserArea51;
          Num3 := UserArea52;
          if UserArea53>0 then begin
            Num7 := DosUtil8GetDosUtil85+UserArea53;
          end;
          Num6 := DosUtil8GetDosUtil85;
          UpdateHostMail8(#10);
          UpdateHostMail20;
          UpdateHostMail21;
          if LastKey=89 then begin                                    { Check the keyboard input. }
            Total := Total2;
          end;
        end else begin
          RunTermEng3('Closed system, disconnecting');
          if Flag3 then begin
            UpdateHostMail8(FormCounGetFormCoun(11));
          end;
          if LastKey<>291 then begin
            UpdateHostMail8(#13#10'Sorry this is a closed system, you must have a username and a password'#13#10);
          end;
          WaitTicks(100);
          if Flag2 then begin
            ReportDialogsCarrier2(0);
          end;
          UpdateHostMail23;
          exit;
        end;
      end;
      if (Value6>0) and not GetHostMail4 then begin
        if Flag2 then begin
          ReportDialogsCarrier2(0);
        end;
        UpdateHostMail23;
      end else begin
        UpdateHostMail3(Temp18, 0);
        UpdateHostMail14(Temp18);
        if (Num7>0) and (DosUtil8GetDosUtil85>=Num7) then begin
          HostMailUpdateHostMail5('EXPIRE', 1);
          case UserArea50 of
            0: begin
            end;
            1: begin
              Value17 := 78;
            end;
            2: begin
              Value17 := UserArea51;
              Num3 := UserArea52;
            end;
            3: begin
              Value4 := Value4 or 1;
              UpdateHostMail8('Your account has been removed, please contact sysop, disconnecting'#13#10);
              WaitTicks(200);
              ReportDialogsCarrier2(0);
              LastKey := 291;                                         { Check the keyboard input. }
            end;
          end;
          UpdateHostMail10;
        end;
        if (DosUtil8GetDosUtil85<>Num5) or (Value4 and 2=2) then begin
          Temp19.f := 0;
        end;
        if (Num3>0) and (Temp19.f>=Num3) then begin
          if Flag3 then begin
            UpdateHostMail8(FormCounGetFormCoun(14));
          end;
          UpdateHostMail8('Sorry you have already used all your time today, call back tomorrow'#13#10);
          WaitTicks(200);
          ReportDialogsCarrier2(0);
          LastKey := 291;                                             { Check the keyboard input. }
        end;
        Num5 := DosUtil8GetDosUtil85;
        Num4 := MenuFmtGetMenuFmt7;
        Value8 := 1;
        Value7 := Value17;
        if Flag3 then begin
          UpdateHostMail8(FormCounGetFormCoun(14));
        end;
        if Value7=83 then begin
          UpdateHostMail8(#13#10'Welcome supervisor, you have total access to this computer'#13#10);
          RunTermEng3('Supervisor status');
        end else begin
          UpdateHostMail8(#13#10'Welcome you have '+ClearWrite(Value17)+' access'#13#10);
          RunTermEng3(ClearWrite(Value17)+' status');
        end;
        WaitTicks(50);
        if SetuArea59<>0 then begin
          TermKeysSetWrite(0);
        end;
        UpdateHostMail7;
        HostMailUpdateHostMail5('NEWS', 1);
        UpdateHostMail10;
        if (StarArea11<>0) and (Value17=83) then begin
          if Flag3 then begin
            UpdateHostMail8(FormCounGetFormCoun(14));
          end;
          UpdateHostMail8(
  #13#10#10'!!! Note that Supervisor access only is available in Terminate PROFESSIONAL !!!'#13#10);
          if Flag2 then begin
            Value7 := 78;
          end;
        end;
        if Value20=0 then begin
          Temp15 := ApmiApmoGetApmiApmo9(FExpand(UserArea42));
          Temp17 := ApmiApmoGetApmiApmo9(FExpand(UserArea43));
        end else begin
          Temp15 := ApmiApmoGetApmiApmo9(FExpand(Temp6));
          Temp17 := Temp15;
        end;
        if UserArea73>0 then begin
          UpdateHostMail16;
        end;
        repeat
          UpdateHostMail7;
          case Value7 of
            83: begin
              HostMailUpdateHostMail5('SUPERVIS', 0);
            end;
            67: begin
              HostMailUpdateHostMail5('COSYSOP', 0);
            end;
            80: begin
              HostMailUpdateHostMail5('PRIV', 0);
            end;
          else
            HostMailUpdateHostMail5('NORMAL', 0);
          end;
          LastKey := HostMailWriteWrite(1);                           { Check the keyboard input. }
          case LastKey of
            79: begin
              Flag3 := not Flag3;
              if Flag3 then begin
                UpdateHostMail8(FormCounGetFormCoun(14));
                UpdateHostMail8(#13#10'ANSI enabled'#13#10);
                WaitTicks(100);
              end else begin
                UpdateHostMail8(FormCounGetFormCoun(7));
                UpdateHostMail8(#13#10'ANSI disabled'#13#10);
                WaitTicks(100);
              end;
            end;
            67: begin
              RunTermEng3('Wants chat');
              if HostArea28<>0 then begin
                TermKeysUpdateTransfer(0);
              end;
              if Flag3 then begin
                UpdateHostMail8(FormCounGetFormCoun(14));
              end;
              UpdateHostMail8(#13#10'Operator paged'#13#10);
              WaitTicks(100);
            end;
            66: begin
              UpdateHostMail15;
            end;
            80: begin
              UpdateHostMail16;
            end;
            83: begin
              if Value4 and 2=0 then begin
                if Flag3 then begin
                  UpdateHostMail8(FormCounGetFormCoun(14));
                end;
                UpdateHostMail8(#13#10#10'Personal setup'#13#10#10);
                if Flag3 then begin
                  UpdateHostMail8(FormCounGetFormCoun(11));
                end;
                UpdateHostMail8('(1) ');
                if Flag3 then begin
                  UpdateHostMail8(FormCounGetFormCoun(3));
                end;
                UpdateHostMail8('Change password'#13#10);
                if Flag3 then begin
                  UpdateHostMail8(FormCounGetFormCoun(11));
                end;
                UpdateHostMail8('(2) ');
                if Flag3 then begin
                  UpdateHostMail8(FormCounGetFormCoun(3));
                end;
                UpdateHostMail8('Change userdata'#13#10);
                LastKey := HostMailWriteWrite(1);                     { Check the keyboard input. }
                if LastKey=49 then begin
                  PbFiArea2Ch := chr(0);
                  if Flag3 then begin
                    UpdateHostMail8(FormCounGetFormCoun(3));
                  end;
                  UpdateHostMail11('Type old password : ', PbFiArea2, 24, 3, 2);
                  if PbFiArea2<>Temp21.f then begin
                    if Flag3 then begin
                      UpdateHostMail8(FormCounGetFormCoun(15));
                    end;
                    UpdateHostMail8('Wrong password, please try again'#13#10);
                    WaitTicks(100);
                  end else begin
                    UpdateHostMail20;
                  end;
                end else if LastKey=50 then begin
                  UpdateHostMail21;
                end;
              end;
            end;
            77: begin
              UpdateHostMail;
              if Flag3 then begin
                UpdateHostMail8(FormCounGetFormCoun(3));
              end;
              UpdateHostMail8('Enter up to 10 lines of text, empty line to stop'#13#10#13#10);
              if Flag3 then begin
                UpdateHostMail8(FormCounGetFormCoun(11));
              end;
              fillchar(HostArea55, 800, 0);                           { Initialise the work area. }
              CallArea4 := 0;
              FidoArea9 := false;
              repeat
                inc(CallArea4);
                UpdateHostMail8(NumberField(CallArea4, 2)+' > ');
                GetHostMail3(CnstArea54View[CallArea4], 70, 0);
                UpdateHostMail8(#13#10);
                if (CallArea4>1) and ((CnstArea54View4[CallArea4].a=0) or (CallArea4=10)) then begin
                  if Flag3 then begin
                    UpdateHostMail8(FormCounGetFormCoun(3));
                  end;
                  UpdateHostMail8(#13#10'(S)ave, (A)bort: ');
                  LastKey := 0;                                       { Check the keyboard input. }
                  repeat
                    LastKey := HostMailWriteWrite(1);
                  until (LastKey=291) or ((LastKey=65) or (LastKey=83));
                  FidoArea9 := true;
                end;
              until FidoArea9 or ((LastKey=291) or (HostArea55Value=0));
              if (LastKey=291) or (LastKey=83) then begin
                RunTermEng3('Message written');
                if Flag3 then begin
                  UpdateHostMail8(FormCounGetFormCoun(11));
                end;
                UpdateHostMail8(#13#10'Saving'#13#10);
                SetTermKeys(HostArea27+'HOSTMODE.MSG', 1);
                {$I+}writeln(PbFiArea18, #13#10+MenuFmtGetMenuFmt6+' '+MenuFmtReadTime2+' Message from '+Temp18); {$I-}
                {$I+}writeln(PbFiArea18, RepeatChar(ord(CallArea16), 79)); {$I-}
                for SetuArea12 := 1 to CallArea4-1 do begin
                  {$I+}writeln(PbFiArea18, CnstArea54View[SetuArea12]); {$I-}
                end;
                if (CallArea4=10) and (NodeArea17<>0) then begin
                  {$I+}writeln(PbFiArea18, NodeArea17View); {$I-}
                end;
                {$I+}writeln(PbFiArea18, RepeatChar(ord(CallArea16), 79)); {$I-}
                close(PbFiArea18);                                    { Release the file handle. }
                NodeArea7 := ioresult;
              end else begin
                UpdateHostMail8(#13#10'Aborted');
              end;
              LastKey := 0;
            end;
            70: begin
              RunTermEng3('Looked at files in : '+Temp15);
              UpdateHostMail;
              FindFirst(Temp15+'FILES.BBS', 32, PbSeArea409);         { Start the directory search. }
              NodeArea7 := DosStatus;
              if NodeArea7=0 then begin
                if Value7=83 then begin
                  if Flag3 then begin
                    UpdateHostMail8(FormCounGetFormCoun(3));
                  end;
                  UpdateHostMail8(#13#10'FILES.BBS found, show instead (Y/n): ');
                  LastKey := HostMailWriteWrite(1);
                  UpdateHostMail8(#13#10#13#10);
                end else begin
                  LastKey := 0;                                       { Check the keyboard input. }
                end;
                if LastKey<>78 then begin
                  assign(PbFiArea18, Temp15+'FILES.BBS');
                  reset(PbFiArea18);
                  if ioresult=0 then begin
                    Value9 := 0;
                    FidoArea9 := false;
                    HostArea55 := FormCounGetFormCoun(15);
                    NodeArea14 := FormCounGetFormCoun(14);
                    PbSeArea418 := FormCounGetFormCoun(13);
                    ProtArea53 := FormCounGetFormCoun(10);
                    FidoArea29 := FormCounGetFormCoun(11);
                    if not Flag3 then begin
                      HostArea55Value := 0;
                      NodeArea14Value := 0;
                      PbSeArea418Value := 0;
                      ProtArea53Value := 0;
                      FidoArea29Value := 0;
                    end;
                    {$I+}while not eof(PbFiArea18) and (not FidoArea9 and ((LastKey<>291) and (CompArea4(EngArea8)=0)))
  do begin{$I-}
                      {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
                      if PbFiArea2Ch<>#0 then begin
                        if not (UserArea16 in [#32, '-', #128..#255]) then begin
                          { Start the directory search. }
                          FindFirst(Temp15+WordAt(PbFiArea2, 1), 32, PbSeArea409);
                          if DosStatus=0 then begin
                            UnpackTime(HostArea52, EmsiArea3);
                            ImpoArea3 := NumberField(NodeArea13, 10)+' '+NumberField(EmsiArea4, 2)+DialArea41+
  MonthAbbrevView[HostArea54]+DialArea41+
    copy(LongStr(EmsiArea3), 3, 2)+' ';
                            PbFiArea2 := PadRight(PbFiArea2, 14);
                            insert(ImpoArea3, PbFiArea2, 14);
                          end else begin
                            insert('             Offline ', PbFiArea2, 14);
                          end;
                          insert(FidoArea29, PbFiArea2, 35);          { Insert the text at the requested position. }
                          insert(ProtArea53, PbFiArea2, 25);
                          insert(PbSeArea418, PbFiArea2, 15);
                          insert(NodeArea14, PbFiArea2, 1);
                        end else begin
                          PbFiArea2 := HostArea55+PbFiArea2;
                        end;
                      end;
                      UpdateHostMail8(TrimRight(PbFiArea2)+#13#10);
                      UpdateHostMail9;
                    end;
                    close(PbFiArea18);                                { Release the file handle. }
                    NodeArea7 := ioresult;
                  end else begin
                    UpdateHostMail8(#13#10'Unable to open FILES.BBS'#13#10);
                    WaitTicks(100);
                  end;
                end else begin
                  NodeArea7 := 1;
                end;
                LastKey := 0;
              end;
              if NodeArea7<>0 then begin
                { Start the directory search. }
                FindFirst(Temp15+'DESCRIPT.ION', 34, PbSeArea409);
                NodeArea7 := DosStatus;
                if NodeArea7=0 then begin
                  UpdateHostMail8(#13#10'DESCRIPT.ION found, show instead (Y/n): ');
                  LastKey := HostMailWriteWrite(1);
                  UpdateHostMail8(#13#10#13#10);
                  if LastKey<>78 then begin
                    assign(PbFiArea18, Temp15+'DESCRIPT.ION');
                    reset(PbFiArea18);
                    if ioresult=0 then begin
                      Value9 := 0;
                      FidoArea9 := false;
                      {$I+}while not eof(PbFiArea18) and (not FidoArea9 and ((LastKey<>291) and (CompArea4(EngArea8)=0)))
  do
    begin{$I-}
                        {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
                        if PbFiArea2Ch<>#0 then begin
                          { Start the directory search. }
                          FindFirst(Temp15+WordAt(PbFiArea2, 1), 32, PbSeArea409);
                          if DosStatus=0 then begin
                            UnpackTime(HostArea52, EmsiArea3);
                            ImpoArea3 := NumberField(NodeArea13, 10)+' '+NumberField(EmsiArea4, 2)+DialArea41+
  MonthAbbrevView[HostArea54]+DialArea41+
    copy(LongStr(EmsiArea3), 3, 2)+' ';
                            PbFiArea2 := PadRight(PbFiArea2, 14);
                            CallArea4 := 1;
                            while PbFiArea2View[CallArea4]<>' ' do begin
                              inc(CallArea4);
                            end;
                            { Extract the required part of the string. }
                            PbFiArea2 := PadRight(copy(WordAt(PbFiArea2, 1), 1, 13), 13)+ImpoArea3+copy(PbFiArea2,
  CallArea4+1, 255);
                          end;
                        end;
                        UpdateHostMail8(TrimRight(PbFiArea2)+#13#10);
                        UpdateHostMail9;
                      end;
                      close(PbFiArea18);
                      NodeArea7 := ioresult;
                    end else begin
                      UpdateHostMail8(#13#10'Unable to open FILES.BBS'#13#10);
                    end;
                  end else begin
                    NodeArea7 := 1;
                  end;
                end;
              end;
              if NodeArea7<>0 then begin
                if Flag3 then begin
                  UpdateHostMail8(FormCounGetFormCoun(3));
                end;
                UpdateHostMail8(#13#10'Wildcard, (RETURN = *.*) : ');
                TermEngClearBuffer;
                PbFiArea2Ch := chr(0);
                if Flag3 then begin
                  UpdateHostMail8(FormCounGetFormCoun(11));
                end;
                Value10 := 1;
                GetHostMail3(PbFiArea2, 12, 1);
                Value10 := 0;
                UpdateHostMail8(#13#10#10);
                HostArea55 := FormCounGetFormCoun(15);
                NodeArea14 := FormCounGetFormCoun(14);
                PbSeArea418 := FormCounGetFormCoun(3);
                if not Flag3 then begin
                  HostArea55Value := 0;
                  NodeArea14Value := 0;
                  PbSeArea418Value := 0;
                end;
                if (PbFiArea2Ch=#0) or (PbFiArea2='*') then begin
                  PbFiArea2 := '*.*';
                end else if GetStrUtil8([58, 92], PbFiArea2) then begin
                  PbFiArea2 := '*.*';
                end;
                if Value7=83 then begin
                  FindFirst(Temp15+PbFiArea2, 63, PbSeArea409);       { Start the directory search. }
                end else begin
                  FindFirst(Temp15+PbFiArea2, 32, PbSeArea409);
                end;
                if DosStatus<>0 then begin
                  UpdateHostMail8('No files in area'#13#10);
                  WaitTicks(100);
                end;
                FidoArea9 := false;
                Value9 := 0;
                { Check the DOS return code. }
                while (DosStatus=0) and (not FidoArea9 and ((LastKey<>291) and (CompArea4(EngArea8)=0))) do begin
                  UnpackTime(HostArea52, EmsiArea3);
                  if (HostArea54>=1) and (HostArea54<=12) then begin
                    PbFiArea2 := '   '+NumberField(EmsiArea4, 2)+'-'+MonthAbbrevView[HostArea54]+'-'+copy(LongStr(
  EmsiArea3), 3, 2)+' '+
    NumberField(EmsiArea5, 2)+':'+ZeroPad(EmsiArea6, 2);
                  end else begin
                    PbFiArea2Ch := chr(0);
                  end;
                  if ord(FileArea43) and 16=16 then begin
                    PbFiArea2 := PadRight(HostArea53, 14)+'             '+PbFiArea2+'  DIRECTORY';
                  end else begin
                    PbFiArea2 := PadRight(HostArea53, 14)+NumberField(NodeArea13, 13)+PbFiArea2;
                  end;
                  insert(PbSeArea418, PbFiArea2, 28);                 { Insert the text at the requested position. }
                  insert(NodeArea14, PbFiArea2, 15);
                  insert(HostArea55, PbFiArea2, 1);
                  UpdateHostMail8(PbFiArea2+#13#10);
                  FindNext(PbSeArea409);
                  UpdateHostMail9;
                end;
              end;
              if LastKey<>291 then begin
                UpdateHostMail10;
              end;
              LastKey := 0;                                           { Check the keyboard input. }
            end;
            84: begin
              PbFiArea2Ch := chr(0);
              if Flag3 then begin
                UpdateHostMail8(FormCounGetFormCoun(3));
              end;
              UpdateHostMail8(#13#10'File to type : ');
              if Flag3 then begin
                UpdateHostMail8(FormCounGetFormCoun(11));
              end;
              Value10 := 1;
              GetHostMail3(PbFiArea2, 46, 1);
              Value10 := 0;
              UpdateHostMail8(#13#10);
              if PbFiArea2Ch<>#0 then begin
                if Value7<>83 then begin
                  { Associate the file with its DOS name. }
                  assign(PbFiArea18, Temp15+TrimChars(PbFiArea2, [58, 92]));
                end else if (pos(':', PbFiArea2)<>0) or (pos(':', PbFiArea2)<>0) then begin
                  assign(PbFiArea18, PbFiArea2);
                end else begin
                  assign(PbFiArea18, Temp15+PbFiArea2);
                end;
                GetHostMail6;
                WaitTicks(100);
              end;
            end;
            71: begin
              HostMailUpdateUser;
            end;
            85: begin
              if GetHostMail5(Value15) then begin
                UpdateHostMail;
                LastKey := 0;                                         { Check the keyboard input. }
                if Value7=83 then begin
                  if Flag3 then begin
                    UpdateHostMail8(FormCounGetFormCoun(3));
                  end;
                  UpdateHostMail8(#13#10#10'Where to put uploads ?'#13#10#10);
                  if Flag3 then begin
                    UpdateHostMail8(FormCounGetFormCoun(11));
                  end;
                  UpdateHostMail8('(1) ');
                  if Flag3 then begin
                    UpdateHostMail8(FormCounGetFormCoun(3));
                  end;
                  UpdateHostMail8(Temp17+#13#10);
                  if Flag3 then begin
                    UpdateHostMail8(FormCounGetFormCoun(11));
                  end;
                  UpdateHostMail8('(2) ');
                  if Flag3 then begin
                    UpdateHostMail8(FormCounGetFormCoun(3));
                  end;
                  UpdateHostMail8(Temp15+#13#10);
                  LastKey := HostMailWriteWrite(1);                   { Check the keyboard input. }
                  case LastKey of
                    49: begin
                      PbFiArea2 := Temp17;
                    end;
                    50: begin
                      PbFiArea2 := Temp15;
                    end;
                  else
                    LastKey := 4095;
                  end;
                end else begin
                  PbFiArea2 := Temp17;
                  if Value20<>0 then begin
                    UpdateHostMail8('Uploading to private path'#13#10);
                  end;
                end;
                if (LastKey<>291) and (LastKey<>4095) then begin      { Check the keyboard input. }
                  if Value15 in [1..2, 7..9] then begin
                    if Flag3 then begin
                      UpdateHostMail8(FormCounGetFormCoun(2));
                    end;
                    UpdateHostMail8('Protocol: ');
                    if Flag3 then begin
                      UpdateHostMail8(FormCounGetFormCoun(10));
                    end;
                    UpdateHostMail8(GetDialogsProtocol(Value15)+#13#10);
                    if Flag3 then begin
                      UpdateHostMail8(FormCounGetFormCoun(15));
                    end;
                    UpdateHostMail8(#13#10'Start sending file(s), hold down CTRL-X to abort'#13#10);
                    case Value15 of
                      1: begin
                        FileArea14 := chr(6);
                      end;
                      2: begin
                        FileArea14 := chr(10);
                      end;
                      7: begin
                        FileArea14 := chr(4);
                      end;
                      8: begin
                        FileArea14 := chr(5);
                      end;
                      9: begin
                        FileArea14 := chr(7);
                      end;
                    end;
                    { Save the screen for the dialogue. }
                    OpenWindow(1, ord(ScreenRows), ScreenCols, ScreenRows, EngArea48, EngArea48, 0, 0, char(0), '');
                    ExtProtoUpdateExtProto10(longint(EngArea8), 1, ord(FileArea14), 2, PbFiArea2);
                    CloseWindow;
                    InfoArea4 := chr(18);
                  end else begin
                    if Flag3 then begin
                      UpdateHostMail8(FormCounGetFormCoun(2));
                    end;
                    UpdateHostMail8('Protocol: ');
                    if Flag3 then begin
                      UpdateHostMail8(FormCounGetFormCoun(10));
                    end;
                    UpdateHostMail8(GetDialogsProtocol(Value15)+#13#10);
                    if Flag3 then begin
                      UpdateHostMail8(FormCounGetFormCoun(3));
                    end;
                    UpdateHostMail8(#13#10'File    : ');
                    TermEngClearBuffer;
                    HostArea2 := 0;
                    if Flag3 then begin
                      UpdateHostMail8(FormCounGetFormCoun(11));
                    end;
                    GetHostMail3(HostArea2View, 12, 1);
                    if HostArea2<>0 then begin
                      if Flag3 then begin
                        UpdateHostMail8(FormCounGetFormCoun(15));
                      end;
                      UpdateHostMail8(#13#10#10'Start sending file(s), hold down CTRL-X to abort'#13#10);
                      case Value15 of
                        3: begin
                          FileArea14 := chr(8);
                        end;
                        4: begin
                          FileArea14 := chr(0);
                        end;
                        5: begin
                          FileArea14 := chr(2);
                        end;
                        6: begin
                          FileArea14 := chr(3);
                        end;
                      end;
                      { Save the screen for the dialogue. }
                      OpenWindow(1, ord(ScreenRows), ScreenCols, ScreenRows, EngArea48, EngArea48, 0, 0, char(0), '');
                      ExtProtoUpdateExtProto10(longint(EngArea8), 1, ord(FileArea14), 2, '');
                      CloseWindow;
                    end;
                    InfoArea4 := chr(18);
                  end;
                  FlushInBuffer(longint(EngArea8));
                  TermEngClearBuffer;
                end;
                UpdateHostMail7;
              end;
            end;
            68: begin
              if GetHostMail5(Value15) then begin
                UpdateHostMail;
                UpdateHostMail8('Download from current directory, wildcards (*,?) are allowed'#13#10#10);
                PbFiArea2Ch := chr(0);
                if Flag3 then begin
                  UpdateHostMail8(FormCounGetFormCoun(3));
                end;
                UpdateHostMail8('Files: ');
                if Flag3 then begin
                  UpdateHostMail8(FormCounGetFormCoun(11));
                end;
                Value10 := 1;
                GetHostMail3(PbFiArea2, 70, 1);
                Value10 := 0;
                UpdateHostMail8(#13#10#10);
                UpdateHostMail13(Temp15, PbFiArea2);
              end;
            end;
            65: begin
              UpdateHostMail19;
            end;
            73: begin
              if Value7 in [67, 83] then begin
                UpdateHostMail18;
              end;
            end;
            82: begin
              if Value7 in [67, 83] then begin
                if Flag3 then begin
                  UpdateHostMail8(FormCounGetFormCoun(3));
                end;
                UpdateHostMail;
                FidoArea9 := false;
                Value9 := 0;
                assign(PbFiArea18, HostArea27+'HOSTMODE.MSG');        { Associate the file with its DOS name. }
                {$I+}settextbuf(PbFiArea18, PbFiArea19, 4096); {$I-}
                reset(PbFiArea18);
                if ioresult=0 then begin
                  RunTermEng3('Reading messages');
                  {$I+}while not eof(PbFiArea18) and not FidoArea9 do begin{$I-}
                    {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
                    UpdateHostMail8(PbFiArea2+#13#10);
                    UpdateHostMail9;
                  end;
                  close(PbFiArea18);                                  { Release the file handle. }
                  NodeArea7 := ioresult;
                end else begin
                  UpdateHostMail8(#13#10'No messages'#13#10);
                end;
                UpdateHostMail10;
              end;
            end;
            75: begin
              if Value7 in [67, 83] then begin
                if UserArea44=0 then begin
                  UpdateHostMail8(#13#10'You must define a password first'#13#10);
                end else begin
                  PbFiArea2Ch := chr(0);
                  if Flag3 then begin
                    UpdateHostMail8(FormCounGetFormCoun(3));
                  end;
                  UpdateHostMail8(#13#10'Shutdown password : ');
                  if Flag3 then begin
                    UpdateHostMail8(FormCounGetFormCoun(11));
                  end;
                  Value10 := 1;
                  GetHostMail3(PbFiArea2, 24, 2);
                  Value10 := 0;
                  if PbFiArea2=UpdateApmiApmo4(UserArea44View) then begin
                    if Flag2 then begin
                      ReportDialogsCarrier2(0);
                    end;
                    RunTermEng3('Supervisor shut down');
                    HostArea4 := 248;
                  end;
                end;
              end;
            end;
            72: begin
              if Value7 in [67, 83] then begin
                CallArea4 := StrUtilGetStrUtil43(FExpand(Temp15))-64;
                if NumFmtGetNumFmt20(ord(CallArea4Ch)) then begin
                  PbFiArea2 := 'CD-ROM drive no free space';
                end else if DiskFree(ord(CallArea4Ch))<>(-1) then begin
                  if DiskFree(ord(CallArea4Ch))=1073725440 then begin
                    PbFiArea2 := 'More than 1 Giga free';
                  end else begin
                    PbFiArea2 := 'Free space: '+StrUtilCopyText3(DiskFree(ord(CallArea4Ch)), 15)+' bytes';
                  end;
                end else begin
                  PbFiArea2 := 'Drive not found';
                end;
                RunTermEng3(PbFiArea2);
                UpdateHostMail8(#13#10+PbFiArea2+#13#10);
                UpdateHostMail10;
              end;
            end;
            78: begin
              if Value7=67 then begin
                UpdateHostMail8(#13#10'Supervisor only'#13#10);
              end else if Value7=83 then begin
                if Flag3 then begin
                  UpdateHostMail8(FormCounGetFormCoun(3));
                end;
                UpdateHostMail8(#13#10'New path  : ');
                PbFiArea2 := Temp15;
                if Flag3 then begin
                  UpdateHostMail8(FormCounGetFormCoun(11));
                end;
                Value10 := 1;
                GetHostMail3(PbFiArea2, 46, 0);
                Value10 := 0;
                if PbFiArea2<>Temp15 then begin
                  PbFiArea2 := FExpand(ApmiApmoGetApmiApmo9(UpdateApmiApmo4(PbFiArea2)));
                  FindFirst(PbFiArea2+'*.*', 63, PbSeArea409);        { Start the directory search. }
                  if (DosStatus=0) or (DosStatus=18) then begin
                    Temp15 := PbFiArea2;
                    RunTermEng3('Change directory : '+Temp15);
                  end else begin
                    UpdateHostMail8(#13#10'Path not found'#13#10);
                  end;
                end;
              end;
            end;
            69: begin
              if Value7 in [67, 83] then begin
                if Flag3 then begin
                  UpdateHostMail8(FormCounGetFormCoun(3));
                end;
                UpdateHostMail8(#13#10'Erase     : ');
                PbFiArea2Ch := chr(0);
                if Flag3 then begin
                  UpdateHostMail8(FormCounGetFormCoun(11));
                end;
                Value10 := 1;
                GetHostMail3(PbFiArea2, 46, 1);
                Value10 := 0;
                PbFiArea2 := TrimChars(PbFiArea2, [58, 92]);
                if PbFiArea2Ch<>#0 then begin
                  assign(PbFiArea18, Temp15+PbFiArea2);               { Associate the file with its DOS name. }
                  SetFAttr(PbFiArea18Value, 32);
                  NodeArea7 := ioresult;
                  if NodeArea7=0 then begin
                    erase(PbFiArea18View);
                    NodeArea7 := ioresult;
                    if NodeArea7=0 then begin
                      UpdateHostMail8(#13#10+Temp15+PbFiArea2+' was erased'#13#10);
                      RunTermEng3('Erased : '+Temp15+PbFiArea2);
                      WaitTicks(100);
                    end;
                  end;
                  if NodeArea7<>0 then begin
                    if NodeArea7=2 then begin
                      UpdateHostMail8(#13#10'File not found'#13#10);
                    end else begin
                      UpdateHostMail8(#13#10'Error erasing file'#13#10);
                    end;
                    WaitTicks(100);
                  end;
                end;
              end;
            end;
            76: begin
              if Value7=67 then begin
                UpdateHostMail8(#13#10'Supervisor only'#13#10);
              end else if Value7=83 then begin
                UpdateHostMail;
                if Flag3 then begin
                  UpdateHostMail8(FormCounGetFormCoun(14));
                end;
                UpdateHostMail8('Enter wildcard (CONFIG.SYS, D:AUTO*.*, E:HELLO?.TXT). Any key to stop search'#13#10);
                if Flag3 then begin
                  UpdateHostMail8(FormCounGetFormCoun(3));
                end;
                UpdateHostMail8('Wildcard: ');
                PbFiArea2Ch := chr(0);
                Value10 := 1;
                GetHostMail3(PbFiArea2, 14, 0);
                Value10 := 0;
                if Flag3 then begin
                  UpdateHostMail8(FormCounGetFormCoun(11));
                end;
                UpdateHostMail8(#13#10#10);
                if PbFiArea2Ch<>#0 then begin
                  RunTermEng3('Locating : '+PbFiArea2);
                  CallArea4 := ord(PbFiArea2Ch);
                  while (CallArea4>1) and not (PbFiArea2View[CallArea4-1] in [':', '\']) do begin
                    dec(CallArea4);
                  end;
                  ImpoArea3 := copy(PbFiArea2, CallArea4, 255);       { Extract the required part of the string. }
                  CallArea4 := 0;
                  if (PbFiArea2Ch>#1) and (UserArea16 in ['A'..'Z']) and (ImpoArea2=':') then begin
                    UpdateHostMail12(copy(PbFiArea2, 1, 2));
                  end else begin
                    UpdateHostMail12(copy(Temp15, 1, 2));
                  end;
                  UpdateHostMail8(#13' '#13#10);
                  UpdateHostMail10;
                end;
              end;
            end;
            49..54: begin
              { Check the keyboard input. }
              if (Value7=83) or ((Value7=67) and (LastKey<=52) or ((Value7=80) and (LastKey<=51) or (Value7=78) and (
    LastKey<=50))) then begin
                CallArea4 := LastKey-48;
                if CnstArea68View[CallArea4].a<>0 then begin
                  RunTermEng3('Calling external: '+CnstArea48View[CallArea4].a);
                  if SetuArea59<>0 then begin
                    TermKeysSetWrite(0);
                  end;
                  UpdateHostMail17;
                  Value16 := HostArea44;
                  HostArea44 := 0;
                  if not RunExternalProgram('', CnstArea68View3[CallArea4], 0, 0, 1) then begin
                    UpdateHostMail8(#13#10'Error running program'#13#10);
                  end else begin
                    if Flag3 then begin
                      UpdateHostMail8(FormCounGetFormCoun(3));
                    end;
                    UpdateHostMail;
                  end;
                  HostArea44 := Value16;
                end else begin
                  UpdateHostMail8(#13#10'No command defined'#13#10);
                end;
              end else begin
                UpdateHostMail8(#13#10'Not enough access'#13#10);
              end;
            end;
          end;
          if (LastKey<>291) and (HostArea4=0) then begin              { Check the keyboard input. }
            HostMailUpdateHostMail;
          end;
        until (LastKey=291) or (HostArea4<>0);
        if (LastKey=291) and Flag2 then begin
          ReportDialogsCarrier2(0);
        end;
        UpdateHostMail23;
      end;
    end;
  end;


  procedure UpdateHostMail24;
  var
    Temp65: TByteArray4;

  begin
    UpdateHostMail22;
  end;


  procedure UpdateHostMail25;
  var
    Temp32: TByteArray1;
    Temp77: TStr50;
    Temp78: string;
    Flag6: boolean;
    Temp79: TByteArray257;
    Temp80: TStr1;
    Value38: byte absolute Temp77;
    Temp81: text absolute Temp79;
    Value39: byte absolute Temp80;

  begin
    Value38 := 0;
    repeat
      CallArea4 := DialogsGetDialogs26('Waiting files for online users          ',
  'Put files on hold for user in database',
    'Put files on hold for new user', 'Edit hold file', 'Delete hold file', 'Edit fileareas', 'Edit public control file',
    'Edit news file', 0, 1);
      if CallArea4=0 then begin
        LastKey := 27;                                                { Check the keyboard input. }
      end else if CallArea4Ch in [#1..#2] then begin
        if CallArea4=1 then begin
          Temp77 := GetHostUser2(1);
        end else begin
          TermKeysGetTermKeys30(Value38, 'Enter name manually of new user', 50, SetuArea);
        end;
        if Value38<>0 then begin
          ChangeFileMgr(0);
          if (XferArea=nil) or (LastKey=27) then begin
            ApAbsPclUpdateApAbsPcl18(longint(ExtPArea), XferArea, HostArea);
          end else begin
            assign(Temp81, HostArea27+'T-HOLD.BBS');                  { Associate the file with its DOS name. }
            append(Temp81);
            NodeArea7 := ioresult;
            if NodeArea7<>0 then begin
              rewrite(Temp81);
              NodeArea7 := ioresult;
            end;
            if NodeArea7=0 then begin
              Flag6 := ConfirmChoice('Delete files after download', 0, 0);
              if Flag6 then begin
                Temp80 := '^';
              end else begin
                Value39 := 0;
              end;
              UpdateProtHelp(ExtPArea, longint(EngArea8));
              PFields19(PPointer(ExtPArea)^)^.f := 1;
              PFields20(PPointer(ExtPArea)^)^.f := 0;
              SetNextFileFunc(ExtPArea, @ApAbsPclSetStatus4);
              SetFileList(ExtPArea, longint(XferArea));
              while ApAbsPclSetStatus4(ExtPArea, Temp78) do begin
                {$I+}writeln(Temp81, Temp80+Temp78+' '+Temp77); {$I-}
              end;
              ProtHelpUpdateProtHelp2(ExtPArea);
              ApAbsPclUpdateApAbsPcl18(longint(ExtPArea), XferArea, HostArea);
              close(Temp81);                                          { Release the file handle. }
              NodeArea7 := ioresult;
            end;
          end;
        end;
        LastKey := 0;
      end else if CallArea4=3 then begin
        ReportDialogsEditor(HostArea27+'T-HOLD.BBS');
        LastKey := 0;
      end else if CallArea4=4 then begin
        if ConfirmChoice('Are you sure', 0, 0) then begin
          SetFaxTabl(HostArea27+'T-HOLD.BBS');
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end else if CallArea4=5 then begin
        ReportDialogsEditor(HostArea27+'T-FILES.BBS');
        LastKey := 0;
      end else if CallArea4=6 then begin
        ReportDialogsEditor(HostArea27+'T-PUBLIC.BBS');
        LastKey := 0;
      end else if CallArea4=7 then begin
        ReportDialogsEditor(HostArea27+'NEWS.TXT');
        HostNewsSetReset;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until (LastKey=27) or (LastKey=301);
    LastKey := 0;
  end;


begin
  Flag4 := UserArea76Value<>0;
  FindFirst(HostArea27+'*.*', 32, PbSeArea409);
  if DosStatus=3 then begin                                           { Check the DOS return code. }
    FaxTablGetFaxTabl6(HostArea27);
  end;
  FileArea14 := chr(1);
  TermKeysUpdateTermKeys23(ord(FileArea14));
  Value13 := ExtPArea26;
  ExtPArea26 := 1;
  Value10 := 0;
  LastKey := 0;
  if SessArea6 then begin
    TermScrUpdateAbort(0);
  end;
  Flag := EngArea31;
  EngArea31 := false;
  Flag2 := true;
  ExtPArea2 := false;
  { Save the screen for the dialogue. }
  OpenWindow(1, 1, ScreenCols, ScreenRows, UserArea31, UserArea32, 0, 0, HostArea11, '');
  RunWindows4;
  WriteColourAt(1, 1, ModeArea39, 'Terminate Host Mode');
  WriteColourAt(1, 2, ProtArea14, RepeatChar(ord(ProtArea), ord(ScreenCols)));
  WindowsUpdateWindows43(char(1), char(3), ScreenCols, char(ord(ScreenRows)-1-1), char(7), ord(ProtArea23));
  WriteColourAt(1, ord(ScreenRows)-1, ProtArea14, RepeatChar(WindArea13, ord(ScreenCols)));
  DrawWindows(2, 4, ord(ScreenCols)-44, 8, UserArea31, 3, 1);
  DrawWindows(2, 10, ord(ScreenCols)-44, 22, UserArea31, 3, 1);
  DrawWindows(ord(ScreenCols)-42, 4, ord(ScreenCols)-1, 11, UserArea31, 3, 1);
  DrawWindows(ord(ScreenCols)-42, 13, ord(ScreenCols)-1, 22, UserArea31, 3, 1);
  UserArea95 := UserArea31;
  WriteAt(4, 4, ModeArea3+' Status '+ModeArea2);
  ColourRect(5, 4, 12, 4, ord(HostArea11));
  WriteAt(4, 10, ModeArea3+' Modem '+ModeArea2);
  ColourRect(5, 10, 11, 10, ord(HostArea11));
  WriteAt(ord(ScreenCols)-11, 4, ModeArea3+' System '+ModeArea2);
  ColourRect(ord(ScreenCols)-10, 4, ord(ScreenCols)-3, 4, ord(HostArea11));
  WriteAt(ord(ScreenCols)-17, 13, ModeArea3+' Last callers '+ModeArea2);
  ColourRect(ord(ScreenCols)-16, 13, ord(ScreenCols)-3, 13, ord(HostArea11));
  UserArea95 := UserArea32;
  WriteAt(ord(ScreenCols)-40, 5, 'Environment   '+GetTaskEnv(TaskArea)+' ('+GetCpuProbe(ScrArea3)+')');
  WriteAt(ord(ScreenCols)-40, 6, 'Comm.         COM'+LongStr(word(ord(ModeArea5)))+','+LongStr(ModeArea6)+' '+LongStr(
    word(ModeArea7))+ModeArea9+LongStr(word(ord(ModeArea8))));
  WriteAt(ord(ScreenCols)-40, 7, 'Device        '+DeviDialGetError(UserArea74));
  WriteAt(ord(ScreenCols)-40, 8, 'Messages');
  WriteAt(ord(ScreenCols)-40, 9, 'Open system');
  WriteAt(ord(ScreenCols)-40, 10, 'Fax receive');
  UserArea95 := UserArea31;
  ProcessWindows(ord(ScreenCols)-28, 5, ord(ScreenCols)-28, 10, ord(UserArea12));
  WriteAt(ord(ScreenCols)-28, 4, UserArea8);
  WriteAt(ord(ScreenCols)-28, 11, UserArea9);
  UpdateOpCrt9(4, 11, ord(ScreenCols)-46, 21);
  UpdateOpCrt5(1, 1);
  GetMemory(HostArea30);
  if HostArea5 then begin
    Flag2 := GetApCom3(longint(EngArea8));
    WaitTicks(50);
    if GetApCom3(longint(EngArea8))<>Flag2 then begin
      Flag2 := true;
    end;
    if Flag2 then begin
      UpdateHostMail22;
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
        UpdateHostMail22;
      end;
    end;
  end else begin
    if GetApCom3(longint(EngArea8)) then begin
      PbFiArea2 := 'Carrier is high, logging in';
      RunTermEng3(PbFiArea2);
      TermKeysUpdateTermKeys19(PbFiArea2, 0);
      if GetScreSave then begin
        LastKey := GetKeyboard;                                       { Check the keyboard input. }
      end;
      if LastKey<>27 then begin
        UpdateHostMail22;
      end;
    end;
    UpdateHostMail3('', 1);
    PbFiArea2Ch := chr(0);
    if LastKey<>27 then begin
      repeat
        SetHelpTopic('HOSTSETT.HLP', '^hUsing the host mode^n');      { Select help for this screen. }
        StartClock(6);
        WriteColourAt(1, ord(ScreenRows), ModeArea39, PadRight(
    ' Esc-Exit L-Logon E-Msg U-Users O-Open F-Files H-HostCfg P-Lock Alt:J-DOS O-Cfg', ord(ScreenCols)));
        if not GetHostMail2(1) and not GetScreSave then begin
          TermKeysUpdateTermKeys19('Unable to initialise modem, retrying in 3 minutes', 1);
        end;
        UpdateHostMail4('Waiting for a call');
        FindFirst(HostArea27+'HOSTMODE.MSG', 32, PbSeArea409);
        Value11 := 0;
        if DosStatus=0 then begin                                     { Check the DOS return code. }
          Value11 := 1;
        end;
        UserArea95 := UserArea32;
        WriteAt(ord(ScreenCols)-26, 8, YesNo(boolean(Value11)));
        WriteAt(ord(ScreenCols)-26, 9, YesNo(HostArea26));
        WriteAt(ord(ScreenCols)-26, 10, YesNo(boolean(HostArea30)));
        StartClock(7);
        Value14 := 0;
        while not GetScreSave and (not GetApCom3(longint(EngArea8)) and (HostArea4=0)) do begin
          if ElapsedSecs(7)>5 then begin
            if GetTermEng then begin
              HostArea4 := 249;
            end;
            StartClock(7);                                            { Mark the start of the interval. }
          end;
          if (EngArea49>0) and (EngArea49<ElapsedSecs(6)) then begin
            TermScrUpdateTermScr15(0, 0, 0);
          end;
          ImpoArea3 := MenuFmtReadTime2+' ('+copy(WeekdayNamesView[ord(MenuFmtGetMenuFmt8)], 1, 3)+')  '+
  MenuFmtGetMenuFmt6;
          if PbFiArea2<>ImpoArea3 then begin
            WinPArea14 := false;
            WriteColourAt(ord(ScreenCols)-24, 1, UserArea33, ImpoArea3);
            WinPArea14 := true;
            PbFiArea2 := ImpoArea3;
          end;
          SetTermEng6;
          if CompArea4(EngArea8)<>0 then begin
            WaitTicks(50);
            UserArea95 := UserArea32;
            while TermEngGetTermEng9(HostArea7) do begin
              {$I+}write(StdOutput, HostArea7); {$I-}
            end;
            PbFiArea2Ch := chr(0);
            { Locate the text in the string. }
            CallArea4 := pos(TermKeysGetTermKeys19(ModeArea45), UpdateApmiApmo4(HostLine));
            if CallArea4=0 then begin
              CallArea4 := pos('RING ', UpdateApmiApmo4(HostLine));
              if CallArea4<>0 then begin
                PbFiArea2 := copy(HostLine, CallArea4+5, 255);
                SetuArea12 := pos(#13, PbFiArea2);
                if (SetuArea12=0) or not (UserArea16 in ['0'..'9']) then begin
                  CallArea4 := 0;
                end else begin
                  PbFiArea2 := copy(PbFiArea2, 1, SetuArea12-1);
                end;
              end;
            end;
            if CallArea4<>0 then begin
              inc(Value14);
              if UserArea45=0 then begin
                CallArea4 := 0;
              end else if Value14<UserArea45 then begin
                CallArea4 := 0;
              end;
              if HostArea28<>0 then begin
                TermKeysUpdateTransfer(4);
              end;
            end;
            if CallArea4<>0 then begin
              TermEngClearBuffer;
              if PbFiArea2Ch<>#0 then begin
                PbFiArea2 := 'CallerID: '+PbFiArea2;
                RunTermEng3(PbFiArea2);
                {$I+}writeln(StdOutput, #13+PbFiArea2); {$I-}
              end;
              WaitTicks(50);
              TermEngWriteWrite10(ModeArea47, 0);
              UpdateHostMail4('Picking up phone');
            end;
            if GetReceive(HostArea30) then begin
              GetHostMail2(1);
              UpdateHostMail4('Waiting for a call');
              UpdateHostMail3('', 1);
            end;
          end;
          TaskEnvUpdateTaskEnv5;
        end;
        if GetScreSave then begin
          LastKey := GetWinPick10(GetKeyboard);                       { Check the keyboard input. }
          case LastKey of
            292: begin
              TermKeysUpdateDirectory(SetuArea94, SwapMode);
            end;
            315: begin
              SetupIntlUpdateSetupIntl15;
            end;
            70: begin
              UpdateHostMail25;
            end;
            79: begin
              HostArea26 := not HostArea26;
            end;
            69: begin
              if ReportDialogsEditor(HostArea27+'HOSTMODE.MSG') then begin
              end;
              if ConfirmChoice('Delete messages', 0, 0) then begin
                assign(ImpoArea12, HostArea27+'HOSTMODE.MSG');        { Associate the file with its DOS name. }
                erase(ImpoArea12);
                NodeArea7 := ioresult;
              end;
            end;
            76: begin
              Flag2 := false;
              RunTermEng3('Local login');
              UpdateHostMail22;
              UpdateHostMail3('', 1);
              Flag2 := true;
            end;
            80: begin
              UpdateHostMail6;
            end;
            301: begin
              ConfirmTermEng;
            end;
            274, 85: begin
              GetHostUser2(0);
            end;
            72: begin
              if TermKeysGetTermKeys22(1) then begin
                UpdateUserCfg2;
              end;
            end;
            280: begin
              SetupGenUpdateSetupGen23;
              Flag4 := UserArea76Value<>0;
            end;
          end;
          { Check the keyboard input. }
          if (HostArea4=0) and ((LastKey<>27) and (LastKey<>65535)) then begin
            LastKey := 0;
          end;
        end else if GetApCom3(longint(EngArea8)) then begin
          GetReceive(HostArea30);
          StartClock(6);
          while (ElapsedSecs(6)<2) and not GetScreSave do begin
            TaskEnvUpdateTaskEnv5;
          end;
          if GetScreSave then begin
            LastKey := GetKeyboard;                                   { Check the keyboard input. }
          end;
          if LastKey<>27 then begin
            UpdateHostMail24;
          end;
          UpdateHostMail3('', 1);
        end;
      until (LastKey=27) or ((LastKey=65535) or (HostArea4<>0));
    end;
  end;
  if (LastKey=301) or HostArea5 then begin                            { Check the keyboard input. }
    HostArea4 := 248;
  end;
  FaxPickUpdateFaxPick2(HostArea30);
  CloseWindow;
  EngArea31 := Flag;
  if not HostArea5 then begin
    ReportDialogsCarrier3(0, ModeArea51, 1);
  end;
  ExtPArea26 := Value13;
  TermKeysUpdateTermKeys23(ord(StarArea27));
  TermKeysUpdateTermKeys22;
end;


procedure UpdateHostMail2;
var
  Letter4: char;

begin
  Letter4 := ExtPArea27;
  SetDialer(char(UserArea74), 1);
  UpdateHostMail5;
  SetDialer(Letter4, 1);
end;

end.
