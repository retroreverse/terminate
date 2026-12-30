{ Redial / call window. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit DialLog;
interface
uses TTypes;
procedure RunDialLog4;
procedure RunDialLog3;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermHelp, Dialogs, TermUtil, TermEng, SoundQ, ApCom, WinPick, KeyInput, Windows,
  MenuFmt, StrUtil, OpCrt;
var
  AllCharsView: ZSet absolute AllChars;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  HelpBufPtr: pointer absolute HelpBuf;
  UtilFlag6View: TStr46 absolute UtilFlag6;
  DialArea33Value: byte absolute DialArea33;
  DialFlag16Word: word absolute DialFlag16;
  FidoArea2File: text absolute FidoArea2;
  ImpoFlag7Text: string absolute ImpoFlag7;
  UIAddr3View: TCallBack3 absolute UIAddr3;
{ Run dial log. }
procedure RunDialLog4;
  { Dial log write text. }
  procedure DialLogWriteText(Temp: string);
  var
    Val: byte;
    Val2: byte absolute Val;
  begin
    for Val2 := 1 to TOctetView5(Temp).v do begin
      write(output, chr(TOctetView4(Temp).v[Val2]));
      RunTermEng4;
    end;
  end;
  { Save the screen for the dialogue. }
  procedure ShowDialLogSystem(var Temp: openstring; Val3: byte);
  begin
    byte(Temp[0]) := 0;
    repeat
      ImpoFlag6 := ReadKeyChar;
      RunTermEng4;
      if (byte(Temp[0])>0) and (ImpoFlag6=8) then begin
        delete(Temp, byte(Temp[0]), 1);
        write(output, #8' '#8);
      end else begin
        if (byte(Temp[0])<Val3) and (ImpoFlag6>31) then begin
          write(output, chr(ImpoFlag6));
          Temp := Temp+chr(ImpoFlag6);
        end;
      end;
    until ImpoFlag6 in [13, 27];
  end;
begin
  OpenWindow(1, 1, ScreenCols, ScreenRows, 7, 7, 0, 0, 7, '');
  UserFlag51 := 7;
  ClearWindow;
  RunWindows5;
  DialLogWriteText('              '#13#10);
  DialLogWriteText('              '#13#10);
  repeat
    DialLogWriteText(GetStrUtil13(#28'q4B≥QZo∞W', 43021));
    ShowDialLogSystem(ImpoFlag7Text, 20);
    writeln(output, chr(10));
    if ImpoFlag6=27 then begin
      CloseWindow;
      exit;
    end;
    ImpoFlag7Text := UpperString(ImpoFlag7Text);
    if ((pos(GetStrUtil13('a'#3'™a§˘l5¨ó', 5386), ImpoFlag7Text))<>0) or (ImpoFlag7Text=GetStrUtil13('j•'#5'<', 49817))
  then begin
      DialLogWriteText(GetStrUtil14('”•˚Ω'#255'm<”lKÙ”î9'#18'Ü'#16'r', 39069, -1161952599));
    end else begin
      if (pos(GetStrUtil13('XOﬂŸ‹WVâ'#18'W', 50116), ImpoFlag7Text))<>0 then begin
        DialLogWriteText(GetStrUtil13('BÁÈTÃ‹Ä≥åÑg'#24'äe¢', 42328));
        DialLogWriteText(GetStrUtil13('›V´ç«—ºTòÆt'#24, 30622));
        DialLogWriteText(GetStrUtil13(',_Ø¸∫nØIw∑Œ', 8430));
        DialLogWriteText(GetStrUtil13('√Ë√ÜÏŸ|X', 33716));
        DialLogWriteText(GetStrUtil13('¸$Ñ≤k‘ÿf', 78274));
        DialLogWriteText(GetStrUtil13('Û'#3#17'å'#28'8˙P¸*', 84856));
        DialLogWriteText(GetStrUtil14('B£ò’ì'#26'ë', 64303, -1161944627));
        DialLogWriteText(GetStrUtil13('2ënkrqp', 10864));
        DialLogWriteText(GetStrUtil13('nêƒÊ∑∑ØÁﬁÿæOUq¶'#27, 92566));
        DialLogWriteText(GetStrUtil13('îµ'#23#6#8'‚õÕñƒ“g&Í⁄ÍóSÑ‡TX', 32522));
        DialLogWriteText(GetStrUtil13('“¯wk…c'#30'Q~myF∑/r'#24, 41774));
        DialLogWriteText(GetStrUtil13('Â*∞Æ≠˚™ùU7√]:pi'#16'‹weΩ'#6'W'#5, 58400));
        DialLogWriteText(GetStrUtil13('Í'#3']6%1^¸/ÍV6¸ÿ #Ôç◊ÕÆgî≠'#9'{¶r¯', 84527));
        DialLogWriteText(GetStrUtil13('´''ΩÔ@π'#19'ﬂ|˚&≠âπ..∞”T(Á–À˜'#19'=µøµBM◊w'#6#26'mÚvŒ⁄—zF∞', 62920));
        WaitTicks(200);
        DialLogWriteText(GetStrUtil13('F'#8'¨ò:ﬁók›$Z∫’'#19'qp∏Är?T≤Á—Èﬁ', 47348));
      end else begin
        if (pos(GetStrUtil13('„ø OÕ', 95707), ImpoFlag7Text))<>0 then begin
          DialLogWriteText(GetStrUtil13(
'#GG9'#6'∏Í;XhÍ]¨˘£\^Úø{˜8ÓI'#20'(ÇTƒ˙Q…Db‹Ñç≠π†dz'#31#27'è¨ùÍ4≤⁄Œ1π'#2'æêw¨'#28'Ωµ‰'#29'Ó.ë'#30'}', 64574));
          DialLogWriteText(GetStrUtil13('è£”$Ô⁄>'#26'Fmá'#24'{N¡Êecl^ôeM'#21'b'#2'ÿ=', 27982));
        end else begin
          if ((pos(GetStrUtil13(#14'/yæ', 49611), ImpoFlag7Text))<>0) or ((pos(GetStrUtil13('.'#8'#', 98226),
  ImpoFlag7Text))<>0)
or ((pos(GetStrUtil13('U'#0'I', 47138), ImpoFlag7Text))<>0) or ((pos(GetStrUtil13('úÃ©Ã', 806), ImpoFlag7Text))<>0) then
  begin
            DialLogWriteText(GetStrUtil13('“t∑ì2Œ˚µ√'#31'†€‰8¥IòX#›tÔ§M'#22'~x∞¿'#15'Ãz¢Q'#18'.@»)tjƒùÍf', 39037));
            for FileNum19 := 1 to 25 do begin
              DialLogWriteText('.');
              WaitTicks(10);
            end;
            for SetuNum5 := 1 to 3 do begin
              for FileNum19 := 800 to 1500 do begin
                RunSoundQ3(FileNum19);
                WaitMillis(2);
                RunSoundQ3(1500 - FileNum19);
                WaitMillis(2);
              end;
            end;
            RunSoundQ6;
            WaitTicks(250);
            DialLogWriteText(#13#10+GetStrUtil13('_≈ ﬂÓ0‘D'#18'W'#24'Ø'#29'`£[√jU9‘≈è#»', 56440)+#13#10);
            StopTone;
            WaitTicks(100);
            CloseWindow;
            exit;
          end else begin
            if ImpoFlag7Text<>GetStrUtil13('ÌÂ\1ú´', 15682) then begin
              DialLogWriteText('IDENTIFICATION NOT RECOGNIZED BY SYSTEM'#13#10);
              DialLogWriteText(GetStrUtil13('_≈ ﬂÓ0‘D'#18'W'#24'Ø'#29'`£[√jU9‘≈è#»', 56440)+#13#10);
              WaitTicks(100);
              CloseWindow;
              exit;
            end;
          end;
        end;
      end;
    end;
  until ImpoFlag7Text=GetStrUtil13('ÌÂ\1ú´', 15682);
  DialLogWriteText(GetStrUtil13('∂∏„ùë}o'#1'„…O^Ÿ¸Î+'#20'ä’è'#17'—“áñZä·Ûe•', 19382));
  DialLogWriteText(GetStrUtil13('˝∫…,u¬I÷'#3'Ω∑†ŸõdË«0Å'#28'wdá¥<]'#3'yOû', 76319));
  ShowDialLogSystem(ImpoFlag7Text, 79);
  writeln(output, chr(10));
  if ImpoFlag6=27 then begin
    CloseWindow;
  end else begin
    DialLogWriteText(GetStrUtil13('ó@q>≥˛≈x’'#30'¶Ø÷˘†¬6'#26'dóF4.˚Ë^€ÛŒ“F'#30'˜§ˆC¿*P¶ZléìÈ‹ ''^Ú1'#15'PÆ™+•Ä¸ÉÏu'#17,
58255));
    DialLogWriteText(GetStrUtil13('Ï…‘tm≥‰1Ç=hIz'#22'hU\õ¿Q†Ã‰'#31'ç'#9'∂â^JŒ.óYG`cã›úqb', 82660));
    ShowDialLogSystem(ImpoFlag7Text, 79);
    writeln(output, chr(10));
    if ImpoFlag6=27 then begin
      CloseWindow;
    end else begin
      DialLogWriteText(GetStrUtil13('7∂'#20'Ö'#8'πÎ√πlËΩÊ', 48443));
      WaitTicks(100);
      DialLogWriteText(GetStrUtil13('œj¡”2b'#10'Ø∂√M[uVªA/„≈3-Ûjx', 40993));
      ShowDialLogSystem(ImpoFlag7Text, 79);
      writeln(output, chr(10));
      if ImpoFlag6=27 then begin
        CloseWindow;
      end else begin
        DialLogWriteText(GetStrUtil13('ÂëOPˆ¯Äµ¶õ˜‹,'#31'µ'#28#0'G™hˆ¯L§±'#30'$·†@/3'#28#9'‡3ﬂ–˛ı€Zy', 36847));
        ShowDialLogSystem(ImpoFlag7Text, 79);
        writeln(output, chr(10));
        DialLogWriteText(GetStrUtil13('À.‚©¿Å', 24878));
        WaitTicks(100);
        CloseWindow;
      end;
    end;
  end;
end;
{ Run dial log. }
procedure RunDialLog3;
var
  Val4: byte;
  Val5: byte absolute Val4;
  Buf190: array[1..21] of byte;
  Val6: byte absolute Buf190;
  Temp2: string absolute Buf190;
  Buf191: array[1..22] of byte;
  Temp3: TStr20 absolute Buf191;
  Buf192: array[1..22] of byte;
  Temp4: TStr20 absolute Buf192;
  Buf193: array[1..4] of byte;
  Total8: longint absolute Buf193;
  Buf194: array[1..4] of byte;
  Total9: longint absolute Buf194;
  Val7: byte;
  Val8: byte absolute Val7;
  { Run dial log. }
  procedure RunDialLog2;
    { Alt-M settings and help. }
    procedure DialLogAssignFileTime;
    begin
      writeln(FidoArea2File, #13#10+MenuFmtReadTime3+' Calling        '+Temp4);
      StartClock(8);
      UserFlag51 := FileFlag16;
      inc(Total9, 1);
      WriteAt(30, 11, NumberField(Total9, 6));
      WriteAt(30, 12, NumberField(Total8, 6));
      WriteAt(39, 12, NumberField((Total8 * 100) div Total9, 3));
      WriteAt(30, 9, Temp4);
      UpperTermEngDial(DialArea34+Temp4+#13, 0);
      while (DialNum9>ElapsedSecs(8)) and (KeyReady=0) and (DialFlag7=0) do begin
        UserFlag51 := SetuFlag34;
        WriteAt(55, 12, NumberField(DialNum9 - ElapsedSecs(8), 3));
        WriteAt(61, 7, MenuFmtReadTime3);
        WriteAt(61, 9, GetMenuFmt(7));
        while UIAddr3View(EngTotal)<>0 do begin
          while TermEngCopyData(HostFlag6)<>0 do begin
            write(output, chr(HostFlag6));
            write(FidoArea2File, chr(HostFlag6));
          end;
          WaitTicks(20);
        end;
        if GetApCom3(EngTotal)<>0 then begin
          DialFlag7 := 1;
          inc(Total8, 1);
          UserFlag51 := FileFlag16;
          WriteAt(30, 10, PadRight('Connected at site', 40));
          WriteAt(30, 12, NumberField(Total8, 6));
          writeln(FidoArea2File, MenuFmtReadTime3+' Got connection');
          UpperTermEngDial('~~~~'#13#13#13#27#20#27#13#13#13#27#27#27, 0);
          StartClock(6);                                                { Mark the start of the interval. }
          if DialFlag16Word>0 then begin
            writeln(FidoArea2File, #13#10+RepeatChar(236, 33)+' MONITORING '+RepeatChar(236, 33)+#13#10);
            while (DialFlag16Word>ElapsedSecs(6)) and (KeyReady=0) do begin
              UserFlag51 := SetuFlag34;
              WriteAt(55, 12, NumberField(DialFlag16Word - ElapsedSecs(6), 3));
              while UIAddr3View(EngTotal)<>0 do begin
                while TermEngCopyData(HostFlag6)<>0 do begin
                  write(output, chr(HostFlag6));
                  write(FidoArea2File, chr(HostFlag6));
                end;
                WaitTicks(20);
              end;
              UpperTermEngDial('~~'#1#2#3#5#6#7#8#9#10#11#12#13#14#15#16#17#18#19#20#21#22#23#24#25#26#27#28#29#30#31, 0);
            end;
            writeln(FidoArea2File, #13#10+RepeatChar(236, 78));
          end else begin
            while TermEngCopyData(HostFlag6)<>0 do begin
              write(output, chr(HostFlag6));
            end;
          end;
          ReportDialogsCarrier2(1);
        end;
      end;
      if DialNum9<=ElapsedSecs(8) then begin
        writeln(FidoArea2File, MenuFmtReadTime3+' Time elapsed without connection');
      end;
      ReportDialogsCarrier2(1);
      if KeyReady<>0 then begin
        LastKey := ReadKeyCode;
      end;
      UserFlag51 := SetuFlag34;
      StartClock(6);                                                    { Mark the start of the interval. }
      while (FidoNum>ElapsedSecs(6)) and (LastKey<>27) do begin
        WriteAt(55, 12, NumberField(FidoNum - ElapsedSecs(6), 3));
      end;
      if GetApCom3(EngTotal)<>0 then begin
        DialFlag7 := 1;
      end else begin
        DialFlag7 := 0;
      end;
      if DialFlag7<>0 then begin
        WriteAt(30, 10, PadRight('Could not hangup, please change hardware', 40));
      end;
    end;
  begin
    SetWindow(CentreCol - 37, 18, CentreCol + 38, ScreenRows - 3);
    assign(FidoArea2File, UtilFlag6View+DialArea33);
    append(FidoArea2File);
    FidoNum3 := ioresult;
    if FidoNum3<>0 then begin
      rewrite(FidoArea2File);
      FidoNum3 := ioresult;
    end;
    if FidoNum3=0 then begin
      if Val5=0 then begin
        assign(FidoStream, UtilFlag6View+DialArea32);
        reset(FidoStream);
        if ioresult<>0 then begin
          WriteAt(30, 10, copy(PadRight(UtilFlag6View+DialArea32+' not found', 40), 1, 40));
          exit;
        end;
      end;
      {$I+}writeln(FidoArea2File, #13#10#13#10+CentreText('Started system searcher at '+MenuFmtReadTime3, 40)); {$I-}
      {$I+}writeln(FidoArea2File, RepeatChar(196, 79)); {$I-}
      StartClock(7);                                                    { Mark the start of the interval. }
      Total8 := 0;
      Total9 := 0;
      {$I+}while ((byte(eof(FidoStream)))=0) and (LastKey<>27) do begin{$I-}
        {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
        if (ImpoFlag7<>0) and (FidoFlag24<>37) and (FidoFlag24<>59) then begin
          if (pos('MONITORTIME', UpperString(ImpoFlag7Text)))<>0 then begin
            DialFlag16Word := LeadingNumber(WordAt(ImpoFlag7Text, 2));
            WriteAt(29, 3, LongStr(DialFlag16Word)+'    ');
          end else begin
            Temp4 := WordAt(ImpoFlag7Text, 1);
            DialLogAssignFileTime;
          end;
        end;
      end;
      while TermEngCopyData(HostFlag6)<>0 do begin
        {$I+}write(output, chr(HostFlag6)); {$I-}
      end;
      {$I+}writeln(FidoArea2File, #13#10#13#10+RepeatChar(196, 79)); {$I-}
      {$I+}writeln(FidoArea2File, CentreText('Searcher file closed at '+MenuFmtReadTime3+', Elapsed time '+GetMenuFmt(7),
  40)); {$I-}
      {$I+}close(FidoArea2File); {$I-}
    end else begin
      WriteAt(30, 10, copy(PadRight('Could not write to '+UtilFlag6View+DialArea33+' not found', 40), 1, 40));
    end;
    ReportDialogsCarrier2(1);
    LastKey := 0;
  end;
begin
  if ReportTermUtilPassword(6)<>0 then begin
    Val6 := 0;
    Temp3 := Temp2;
    Temp4 := Temp2;
    Val5 := 0;
    SetTermEng(0);
    Val8 := EngFlag34;
    EngFlag34 := 0;
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, ScreenRows - 1, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32,
  ' System searcher ');
    UserFlag51 := SetuFlag33;
    WriteAt(10, 2, 'Start searching');
    WriteAt(10, 3, 'Monitor time     :');
    WriteAt(10, 4, 'Input file       :');
    WriteAt(10, 5, 'Output file      :');
    WriteAt(10, 6, 'Dial Prefix      :');
    WriteAt(10, 9, 'Calling number   :');
    WriteAt(10, 10, 'Last attempt     :');
    WriteAt(10, 11, 'Numbers called   :');
    WriteAt(10, 12, 'Total connects   :         (   %)  Timeout: ');
    WriteAt(60, 4, 'COM settings');
    WriteAt(60, 6, 'Current time');
    WriteAt(60, 8, 'Elapsed time');
    DrawWindows(1, 16, 78, ScreenRows - 3, SetuFlag31, 1, 1);
    WriteAt(57, 16, '¥ Raw incoming data √');
    UserFlag51 := SetuFlag34;
    WriteAt(29, 3, LongStr(DialFlag16Word));
    WriteAt(29, 4, DialArea32);
    WriteAt(29, 5, DialArea33);
    WriteAt(60, 5, PadRight('COM'+LongStr(ConfFlag33)+','+LongStr(ConfTotal5)+','+LongStr(ConfFlag34)+chr(ConfFlag36)+
LongStr(ConfFlag35), 19));
    WriteAt(29, 6, DialArea34);
    ProtFlag40 := 1;
    repeat
      SetHelpTopic('TERMINAT.HLP', '^hAlt-M^n');                        { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      SetWindow(2, 2, ScreenCols - 1, ScreenRows - 1);
      HelpAddr := @RunTermEng6;
      LastKey := PickItem(2, 5, ProtFlag40, SetuFlag36, 9, 26, 0);
      HelpAddr := @GetWinPick11;
      if LastKey<>27 then begin
        case ProtFlag40 of
          1: begin
            RunDialLog2;
          end;
          2: begin
            SetuNum5 := DrawWinPick4(29, 3, SetuFlag34, SetuFlag35, 4, 600, DialFlag16);
          end;
          3: begin
            UserFlag := 1;
            SetuNum5 := GetTermEng3(29, 4, 12, DialArea32);
            UserFlag := 0;
            if (SetuNum5<>27) and (ConfirmChoice('Edit file', 0, 1)<>0) and (ReportDialogsEditor(UtilFlag6View+
  DialArea32)<>0) then begin
            end;
          end;
          4: begin
            UserFlag := 1;
            repeat
              SetuNum5 := GetTermEng3(29, 5, 12, DialArea33);
              if DialArea33Value=0 then begin
                ShowErrorMessage('You must specify filename', 1);
              end;
            until DialArea33Value<>0;
            UserFlag := 0;
            if (SetuNum5<>27) and (ConfirmChoice('Edit file', 0, 1)<>0) and (ReportDialogsEditor(UtilFlag6View+
  DialArea33)<>0) then begin
            end;
          end;
          5: begin
            SetuNum5 := RunWinPick4(29, 6, SetuFlag34, SetuFlag35, 30, DialArea34, AllCharsView);
          end;
        end;
      end;
    until LastKey=27;
    CloseWindow;
    SetTermEng(1);
    RunWindows3;
    EngFlag34 := Val8;
  end;
end;
end.
