{ Registration form. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit InfoText;
interface
uses Imports;
procedure InfoTextUpdateInfoText14;
implementation

{ Dispatch on Value4 and call OpenWindow, ProcessWindows. }
procedure InfoTextUpdateInfoText14;
var
  Temp: TByteArray1;  { temp }
  Temp2: TByteArray9;  { temp2 }
  Temp3: TByteArray220;  { temp3 }
  Temp4: TByteArray102;  { temp4 }
  Temp5: TByteArray582;  { temp5 }
  Value: byte;
  Value2: byte;
  Temp6: TByteArray6;  { temp6 }
  Temp7: TByteArray80;  { temp7 }
  Temp8: TByteArray128;  { temp8 }
  Temp9: TByteArray1;  { temp9 }
  Temp10: TStr20;  { temp10 }
  Temp11: TByteArray6;  { temp11 }
  Temp12: TStr51;  { temp12 }
  Temp13: TStr45;  { temp13 }
  Temp14: TStr5;  { temp14 }
  Temp15: TByteArray1;  { temp15 }
  Temp16: TStr2;  { temp16 }
  Temp17: TStr79;  { temp17 }
  Value3: byte;
  Flag: boolean;  { boolean for InfoTextUpdateInfoText14 }
  Value4: byte;
  Temp18: TStr2 absolute Temp11;
  Temp19: TFields8 absolute Temp11;
  Value5: byte absolute Temp14;
  Value6: byte absolute Temp11;
  Temp20: TFields33 absolute Temp11;
  Temp21: TFields3 absolute Temp8;
  Temp22: TByteArray80 absolute Temp7;
  Temp23: TFields45 absolute Temp8;
  Temp24: TFields34 absolute Temp2;
  Temp25: TFields35 absolute Temp2;
  Temp26: TFields36 absolute Temp2;
  Temp27: TFields37 absolute Temp5;
  Temp28: TStr101 absolute Temp4;
  Temp29: TFields38 absolute Temp4;
  Temp30: TStr219 absolute Temp3;
  Temp31: TFields38 absolute Temp3;
  Value7: byte absolute Temp12;
  Temp32: TFields39 absolute Temp5;
  Temp33: TStr50 absolute Temp4;
  Temp34: TFields40 absolute Temp4;
  Temp35: TStr50 absolute Temp3;
  Temp36: TFields40 absolute Temp3;
  Temp37: TFields41 absolute Temp3;
  Temp38: TFields42 absolute Temp3;
  Value8: byte absolute Temp10;
  Temp39: TFields43 absolute Temp10;
  Temp40: TStr50 absolute Temp12;
  Temp41: TFields44 absolute Temp5;
  Value9: byte absolute Temp4;
  Temp42: TFields41 absolute Temp4;
  Value10: byte absolute Temp3;
  Temp43: TByteArray1001 absolute Temp7;

  { Write "Receiving PROFESSIONAL keyfile" and other text. }
  procedure InfoTextWriteWrite2;
  label Branch, Branch2, Branch3;
  var
    Addr: pointer;  { argument to getmem }
    Value11: byte;
    Temp44: TByteArray131;  { temp44 }
    Total: longint;  { UpdateCrc32 result }
    Total2: longint;  { total2 }
    Num: word;
    Total3: longint;  { total3 }
    Total4: longint;  { argument to fillchar }
    Temp45: TByteArray516;  { argument to fillchar }
    Num2: word;
    Num3: word;
    Num4: word;
    Total5: longint;  { argument to move }
    Value12: byte absolute Temp44;
    Temp46: TFields absolute Temp44;
    Temp47: TFields2 absolute Num2;
    Temp48: TFields4 absolute Temp44;

  begin
    WriteColourAt(13, 25, char(15), '    ');                          { Display the text with its screen attribute. }
    UserArea76 := chr(112);
    write(StdOutput, #13' Receiving PROFESSIONAL keyfile'#13#10' ');
    getmem(Addr, 8192);
    fillchar(PByte(Addr)^, 8192, 0);
    Value11 := 0;
    Value12 := 0;
Branch:
    Num2 := 0;
    StartClock(2);
    fillchar(Num, 6, 0);                                              { Initialise the work area. }
    repeat
      if CompArea5(EngArea8)<>0 then begin
        CompArea4(EngArea8, Temp46.f);
        char(mem[sseg: ofs(Num)+Num2]) := Temp46.f;
        inc(Num2);
      end;
    until (Num2=6) or ((ElapsedSecs(2)>15) or not GetApCom3(longint(EngArea8)));
    Total := -1;
    for Num2 := 0 to 1 do begin
      Total := UpdateCrc32(ord(char(mem[sseg: ofs(Num)+Num2])), Total);
    end;
    if Total<>Total2 then begin
      if Value12>5 then begin
        inc(Value12);
        writeln(StdOutput, ' Too many retries');                      { Finish the output line. }
        goto Branch3;
      end;
      write(StdOutput, #13#10' CRC error in header, retrying'#13#10' ');
      if TaskArea>=2 then begin
        write(StdOutput, 'Exit multitasker and retry'#13#10' ');
      end;
      FaxCArea30(EngArea8, 83);
      WaitTicks(100);
      FlushInBuffer(longint(EngArea8));
      goto Branch;
    end;
    FaxCArea30(EngArea8, 81);
    Value11 := 0;
Branch2:
    repeat
      StartClock(2);                                                  { Mark the start of the interval. }
      fillchar(Temp45, 516, 0);
      Num3 := Value11*512+1;
      Num4 := 512;
      if Num3+Num4>Num then begin
        Num4 := Num-Num3+1;
      end;
      write(StdOutput, chr(219));
      Num2 := 0;
      repeat
        if CompArea5(EngArea8)<>0 then begin
          CompArea4(EngArea8, Temp46.f);
          inc(Num2);
          Temp47.f[Num2] := Temp46.f;
        end;
      until (Num4+4=Num2) or ((ElapsedSecs(2)>30) or not GetApCom3(longint(EngArea8)));
      if ElapsedSecs(2)>30 then begin
        FaxCArea30(EngArea8, 126);
        goto Branch2;
      end;
      if not GetApCom3(longint(EngArea8)) then begin
        { Finish the output line. }
        writeln(StdOutput, #13#10#10' Carrier lost, check modem config. and disable diskcaches before retrying!');
        writeln(StdOutput, ' Your card will not be debited.');
        goto Branch3;
      end;
      Total := -1;
      for Num2 := 1 to Num4 do begin
        Total := UpdateCrc32(ord(Temp47.f[Num2]), Total);
      end;
      move(Temp47.f[Num4+1], Total5, 4);
      if Total<>Total5 then begin
        { Send the next part of the output. }
        write(StdOutput, #13#10' Error in block, retrying...'#13#10' ');
        if TaskArea>=2 then begin
          write(StdOutput, 'Exit multitasker and retry'#13#10' ');
        end;
        FaxCArea30(EngArea8, 126);
        WaitTicks(100);
        FlushInBuffer(longint(EngArea8));
        goto Branch2;
      end;
      move(Temp45, PItems(Addr)^[Value11*512+1], Num4);
      inc(Value11);
      FaxCArea30(EngArea8, 88);
    until Value11>Num div 512;
    Value12 := 0;
    Num2 := 0;
    StartClock(2);                                                    { Mark the start of the interval. }
    fillchar(Total4, 8, 0);
    repeat
      if CompArea5(EngArea8)<>0 then begin
        CompArea4(EngArea8, Temp46.f);
        char(mem[sseg: ofs(Total4)+Num2]) := Temp46.f;
        inc(Num2);
      end;
    until (Num2=8) or ((ElapsedSecs(2)>10) or not GetApCom3(longint(EngArea8)));
    Total := -1;
    for Num2 := 0 to 3 do begin
      Total := UpdateCrc32(ord(char(mem[sseg: ofs(Total4)+Num2])), Total);
    end;
    if Total<>Total3 then begin
      inc(Value12);
      if Value12>7 then begin
        writeln(StdOutput, ' Error receiving, aborting');             { Finish the output line. }
        goto Branch3;
      end;
      FaxCArea30(EngArea8, 89);
      WaitTicks(50);
      goto Branch;
    end;
    FaxCArea30(EngArea8, 69);
    StrUArea2 := Total4;
    for Num2 := 1 to Num do begin
      PItems(Addr)^[Num2] := PItems(Addr)^[Num2] xor random(256);
    end;
    writeln(StdOutput, #13#10' Received keyfile succesfully');        { Finish the output line. }
    Value3 := 1;
    assign(Temp48.f, InfoArea5+GetStrUtil14('4Á;≈'#22'Kdπò'#26#14'ê', 24542, -1161939065));
    rewrite(Temp48.f, 1);
    blockwrite(Temp48.f, PByte(Addr)^, Num, Num2);
    close(Temp48.f);
    NodeArea8 := ioresult;
    assign(Temp48.f, StarArea19+GetStrUtil14('4Á;≈'#22'Kdπò'#26#14'ê', 24542, -1161939065));
    rewrite(Temp48.f, 1);
    blockwrite(Temp48.f, PByte(Addr)^, Num, Num2);
    close(Temp48.f);                                                  { Release the file handle. }
    NodeArea8 := ioresult;
Branch3:
    freemem(Addr, 8192);
  end;


  { Write "Insert a blank formatted floppy for backup purposes". }
  procedure InfoTextSetKey;
  var
    Addr: pointer;  { argument to getmem }
    Temp49: TByteArray128;  { temp49 }
    Num5: word;
    Temp50: TFields3 absolute Temp49;  { file used by InfoTextSetKey }

  begin
    getmem(Addr, 8192);                                               { Allocate the work area. }
    assign(Temp50, StarArea19+GetStrUtil14('4Á;≈'#22'Kdπò'#26#14'ê', 24542, -1161939065));
    reset(Temp50, 1);
    blockread(Temp50, PByte(Addr)^, 8192, Num5);
    close(Temp50);
    NodeArea8 := ioresult;
    CallArea4 := ord(ShowDialogs2('Insert a blank formatted floppy for backup purposes', 'Copy TERMINAT.KEY to A:',
    'Copy TERMINAT.KEY to B:', 'Make backup of TERMINAT.KEY later', 3, 1));
    if CallArea4<>3 then begin
      if CallArea4=1 then begin
        PbFiArea2 := 'A';
      end else begin
        PbFiArea2 := 'B';
      end;
      assign(Temp50, PbFiArea2+':\TERMINAT.KEY');                     { Associate the file with its DOS name. }
      FidoArea18 := false;
      repeat
        rewrite(Temp50, 1);
        blockwrite(Temp50, PByte(Addr)^, Num5, CallArea4);
        close(Temp50);
        FindFirst(PbFiArea2+':\TERMINAT.KEY', 32, PbSeArea408);
        if (ioresult<>0) or ((DosStatus<>0) or (CallArea4<>NodeArea16)) then begin
          FidoArea18 := not ConfirmChoice('Disk error, try again ?', 1, 1);
        end else begin
          FidoArea18 := true;
        end;
      until FidoArea18;
    end else begin
      TermKeysUpdateTermKeys20('PLEASE REMEMBER TO MAKE THE BACKUP AT ONCE', 50, 1);
      while not ConfirmChoice('WILL YOU MAKE THE BACKUP OF TERMINAT.KEY NOW ?', 0, 0) do begin
        TermKeysUpdateTermKeys19('PLEASE YOU MUST REALLY SAVE YOUR INVESTMENT!', 1);
      end;
    end;
    freemem(Addr, 8192);                                              { Return the work area to the heap. }
  end;


  { Associate a path with Temp55. }
  procedure InfoTextSetReset2;
  var
    Temp51: TByteArray256;  { temp51 }
    Num6: word;
    Temp52: TStr13;  { argument to assign }
    Temp53: TByteArray30;  { temp53 }
    Temp54: string;  { argument to readln }
    Value13: byte;
    Temp55: text absolute Temp51;  { file used by InfoTextSetReset2 }
    Value14: byte absolute Temp54;
    Temp56: TByteArray256 absolute Temp54;

  begin
    InfoArea := 0;
    { Associate the file with its DOS name. }
    assign(Temp55, GetStrUtil14(#31'áEIÕN˚–ú'#16'`¢à', 17026, -1161939454));
    reset(Temp55);
    Num6 := ioresult;
    if Num6<>0 then begin
      FindFirst(GetStrUtil14('’(Z”$N'#31'v≥&‘', 25811, -1161937659), 32, Temp53);
      if DosStatus=0 then begin
        assign(Temp55, 'C:\'+Temp52);
        reset(Temp55);
        Num6 := ioresult;
      end;
      if Num6<>0 then begin
        { Associate the file with its DOS name. }
        assign(Temp55, GetStrUtil14('™øÒGVÁÛ∞Õö™'#29#17'∑R', 55943, -1161950770));
        reset(Temp55);
        Num6 := ioresult;
      end;
    end;
    if Num6=0 then begin
      InfoArea := -1;
      while not eof(Temp55) do begin
        readln(Temp55, Temp54);
        for Value13 := 1 to Value14 do begin
          InfoArea := UpdateCrc32(Temp56[Value13], InfoArea);
        end;
      end;
      close(Temp55);                                                  { Release the file handle. }
      Num6 := ioresult;
    end;
  end;


  { Write "Sending information" and other text. }
  procedure InfoTextWriteWrite3(Arg14: TByteArray1001);
  label Branch4, Branch5, Branch6, Branch7;
  var
    ArgView: TFields5 absolute Arg14;
    ArgView2: TFields6 absolute Arg14;
    ArgView3: TFields7 absolute Arg14;
    ArgView4: TFields9 absolute Arg14;
    ArgView5: TFields10 absolute Arg14;
    ArgView6: TFields11 absolute Arg14;
    ArgView7: TFields12 absolute Arg14;
    ArgView8: TFields13 absolute Arg14;
    ArgView9: TFields14 absolute Arg14;
    ArgView10: TFields15 absolute Arg14;
    ArgView11: TFields16 absolute Arg14;
    ArgView12: TFields17 absolute Arg14;
    ArgView13: TFields18 absolute Arg14;
    ArgView14: TFields19 absolute Arg14;
    ArgView15: TFields20 absolute Arg14;
    ArgView16: TFields21 absolute Arg14;
    ArgView17: TFields22 absolute Arg14;
    ArgView18: TFields23 absolute Arg14;
    ArgView19: TFields24 absolute Arg14;
    ArgView20: TFields25 absolute Arg14;
    ArgView21: TFields26 absolute Arg14;
    ArgView22: TFields27 absolute Arg14;

  begin
    UserArea76 := chr(112);
    StartClock(2);                                                    { Mark the start of the interval. }
    while ElapsedSecs(2)<3 do begin
      if TermEngGetTermEng9(InfoArea4) then begin
        write(StdOutput, InfoArea4);
      end;
    end;
    StartClock(2);
    TermEngClearBuffer;
    while (pos(#12'*RRI*'#13, HostLine)=0) and ((ElapsedSecs(2)<15) and ((LastKey<>27) and GetApCom3(longint(
  EngArea8)))) do
    begin
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;                               { Check the keyboard input. }
      end;
      if TermEngGetTermEng9(InfoArea4) then begin
        write(StdOutput, InfoArea4);
      end else begin
        FaxCArea30(EngArea8, 42);
        WaitTicks(50);
      end;
      if ElapsedSecs(2)>2 then begin
        WriteColourAt(13, 25, char(15), NumberField(15-ElapsedSecs(2), 4));
      end;
      UserArea76 := chr(112);
    end;
    if pos(#12'*RRI*'#13, HostLine)=0 then begin                     { Locate the text in the string. }
      writeln(StdOutput, ' An error occured in the transfer, you were not charged for anything');
    end else begin
      ArgView.f := PbSeArea57;
      ArgView2.f := Temp12;
      ArgView3.f := Temp10;
      ArgView4.f := Temp18+Temp19.f;
      ArgView5.f := StarArea12;
      ArgView6.f := KeysArea37;
      ArgView7.f := DosVersion;
      ArgView8.f := FidoArea15;
      ArgView9.f := PbSeArea7;
      ArgView10.f := InfoArea;
      ArgView11.f := PbSeArea355;
      ArgView12.f := PbSeArea356;
      ArgView13.f := ScrArea5+1;
      ArgView14.f := TaskArea;
      ArgView15.f := TaskArea2;
      if ArgView13.f>25 then begin
        ArgView13.f := 0;
      end;
      ArgView16.f := StarArea13;
      ArgView17.f := MenuFmtGetMenuFmt7;
      ArgView18.f := UserArea48;
      randomize;
      ArgView19.f := random(30000);
      ArgView20.f := -1;
      for CallArea4 := ofs(ArgView8.f) to ofs(ArgView21.f) do begin
        ArgView20.f := UpdateCrc32(ord(char(mem[sseg: CallArea4])), ArgView20.f);
      end;
      StrUArea2 := ArgView19.f;
      for CallArea4 := ofs(ArgView8.f) to ofs(ArgView22.f) do begin
        char(mem[sseg: CallArea4]) := char(ord(char(mem[sseg: CallArea4])) xor random(256));
      end;
      StrUArea2 := 578345345;
      for CallArea4 := 0 to 1000 do begin
        char(mem[sseg: ofs(Arg14)+CallArea4]) := char(ord(char(mem[sseg: ofs(Arg14)+CallArea4])) xor RunStrUtil(256));
      end;
Branch4:
      writeln(StdOutput, ' Sending information');                     { Finish the output line. }
      WaitTicks(50);
      FaxCArea30(EngArea8, 33);
      for CallArea4 := 0 to 1000 do begin
        FaxCArea30(EngArea8, ord(char(mem[sseg: ofs(Arg14)+CallArea4])));
        ApTimerUpdateApTimer2(1);
      end;
      StartClock(2);
      TermEngClearBuffer;
      repeat
        if TermEngGetTermEng9(InfoArea4) then begin
          if pos(#12'*WCA*'#13, HostLine)<>0 then begin              { Locate the text in the string. }
            goto Branch5;
          end else if pos(#12'*RRI*'#13, HostLine)<>0 then begin
            writeln(StdOutput, ' Resending information');
            goto Branch4;
          end;
        end;
        WriteColourAt(13, 25, char(15), NumberField(30-ElapsedSecs(2), 4));
        UserArea76 := chr(112);
      until (ElapsedSecs(2)>30) or ((LastKey=27) or not GetApCom3(longint(EngArea8)));
      if LastKey=27 then begin                                        { Check the keyboard input. }
        writeln(StdOutput, ' ESC was pressed, aborting');
      end else if ElapsedSecs(2)>30 then begin
        writeln(StdOutput, ' Timeout, aborting');
      end else if not GetApCom3(longint(EngArea8)) then begin
        writeln(StdOutput, ' Carrier lost');
      end;
      goto Branch7;
Branch5:
      WriteColourAt(13, 25, char(15), '    ');
      UserArea76 := chr(112);
      StartClock(2);                                                  { Mark the start of the interval. }
      TermEngClearBuffer;
      RunWindows3;
      InfoArea4 := chr(0);
      repeat
        if TermEngGetTermEng9(InfoArea4) and (InfoArea4<>#250) then begin
          if pos(#12'*TKF*'#13, HostLine)<>0 then begin
            goto Branch6;
          end else if pos(#12'*GUI*'#13, HostLine)<>0 then begin
            TermEngClearBuffer;
            for CallArea4 := 1 to 12 do begin
              if CnstArea32View[CallArea4].a<>0 then begin
                PutString(EngArea8, PadRight(CnstArea32View2[CallArea4].a, 31)+TermKeysGetTermKeys9(
  CnstArea19View[CallArea4].a)+#13#10);
              end;
            end;
            PutString(EngArea8, PbSeArea354+#13#10);
            PutString(EngArea8, PbSeArea353+#13#10);
            PutString(EngArea8, LongStr(PbSeArea57)+', '+GetCountry5(PbSeArea57)+#13#10);
          end else begin
            write(StdOutput, InfoArea4);                              { Send the next part of the output. }
          end;
        end;
        if GetScreSave then begin
          LastKey := ScreSaveGetScreSave;
          PutString(EngArea8, LastKeyCh);
        end;
        WriteColourAt(13, 25, char(15), NumberField(999-ElapsedSecs(2), 4));
        UserArea76 := chr(112);
      until (ElapsedSecs(2)>999) or (not GetApCom3(longint(EngArea8)) or (InfoArea4=#250));
      WriteColourAt(13, 25, char(15), '    ');                        { Display the text with its screen attribute. }
      UserArea76 := chr(112);
      RunWindows4;
      if LastKey=27 then begin
        writeln(StdOutput, #13#10' ESC was pressed, aborting');
      end else if ElapsedSecs(2)>999 then begin
        writeln(StdOutput, #13#10' Timeout, aborting');
      end else if not GetApCom3(longint(EngArea8)) then begin
        writeln(StdOutput, #13#10' Carrier lost');
      end;
      goto Branch7;
Branch6:
      FlushInBuffer(longint(EngArea8));
      InfoTextWriteWrite2;
      StartClock(2);                                                  { Mark the start of the interval. }
      repeat
        while TermEngGetTermEng9(InfoArea4) and (InfoArea4<>#250) do begin
          write(StdOutput, InfoArea4);
        end;
      until (ElapsedSecs(2)>3) or (InfoArea4=#250);
    end;
Branch7:
    StrUArea2 := 578345345;
    for CallArea4 := 0 to 1000 do begin
      char(mem[sseg: ofs(Arg14)+CallArea4]) := char(ord(char(mem[sseg: ofs(Arg14)+CallArea4])) xor RunStrUtil(256));
    end;
    StrUArea2 := ArgView19.f;
    for CallArea4 := ofs(ArgView8.f) to ofs(ArgView22.f) do begin
      char(mem[sseg: CallArea4]) := char(ord(char(mem[sseg: CallArea4])) xor random(256));
    end;
    StartClock(2);                                                    { Mark the start of the interval. }
    repeat
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;
      end;
      while (InfoArea4<>#250) and TermEngGetTermEng9(InfoArea4) do begin
        write(StdOutput, InfoArea4);
        StartClock(2);
      end;
    until (ElapsedSecs(2)>2) or ((LastKey=27) or (InfoArea4=#250));
    ReportDialogsCarrier2(1);
    if Value3<>0 then begin
      InfoTextSetKey;
      HostArea6 := 1;
    end;
  end;


  { Write "An error occured, try later". }
  procedure InfoTextWriteWrite4(Arg14: word);
  var
    Temp51: TByteArray256;  { temp51 }
    Value15: byte;
    Temp55: text absolute Temp51;  { file used by InfoTextWriteWrite4 }
    Temp57: TFields3 absolute Temp51;

  begin
    UserArea76 := chr(112);
    StartClock(2);                                                    { Mark the start of the interval. }
    while ElapsedSecs(2)<8 do begin
      if TermEngGetTermEng9(InfoArea4) then begin
        write(StdOutput, InfoArea4);
      end;
    end;
    PutString(EngArea8, '#'+ZeroPad(Arg14, 3));
    PutString(EngArea8, ImpoArea9+#13#10);
    PutString(EngArea8, PbSeArea354+#13#10);
    PutString(EngArea8, GetCountry5(PbSeArea57)+#13#10);
    TermEngClearBuffer;
    StartClock(2);                                                    { Mark the start of the interval. }
    InfoArea4 := chr(0);
    while (ElapsedSecs(2)<8) and (InfoArea4<>'*') do begin
      if TermEngGetTermEng9(InfoArea4) then begin
        write(StdOutput, InfoArea4);
      end;
    end;
    if InfoArea4='*' then begin
      PbFiArea2Ch := chr(0);
      StartClock(2);
      while (ElapsedSecs(2)<8) and ((InfoArea4<>#13) and (PbFiArea2Ch<#12)) do begin
        if TermEngGetTermEng9(InfoArea4) then begin
          if InfoArea4<>#13 then begin
            PbFiArea2 := PbFiArea2+InfoArea4;
          end;
          write(StdOutput, InfoArea4);                                { Send the next part of the output. }
        end;
      end;
      assign(Temp55, 'REGISTER\'+PbFiArea2);
      rename(Temp57, 'REGISTER\'+ApmiApmoGetApmiApmo4(PbFiArea2, 'OLD'));
      NodeArea8 := ioresult;
      assign(Temp55, 'REGISTER\'+PbFiArea2);
      rewrite(Temp55);
      if ioresult=0 then begin
        Value15 := 0;
        StartClock(2);                                                { Mark the start of the interval. }
        repeat
          if GetScreSave then begin
            LastKey := ScreSaveGetScreSave;
          end;
          while TermEngGetTermEng9(InfoArea4) do begin
            {$I+}write(StdOutput, InfoArea4); {$I-}
            if InfoArea4=#250 then begin
              Value15 := 1;
            end;
            if Value15=0 then begin
              {$I+}write(Temp55, InfoArea4); {$I-}
            end;
            StartClock(2);                                            { Mark the start of the interval. }
          end;
        until (ElapsedSecs(2)>10) or (LastKey=27);
        close(Temp55);
        NodeArea8 := ioresult;
        {$I+}writeln(StdOutput, #10#10#10#10#13' NEW REGISTER\'+PbFiArea2+' DOWNLOADED'#10); {$I-}
      end;
    end else begin
      {$I+}writeln(StdOutput, ' An error occured, try later'); {$I-}
    end;
    ReportDialogsCarrier2(1);
  end;


  { Write "Select dial prefix" and other text. }
  procedure InfoTextWriteDial(Arg15: TByteArray1001; Arg16: word; Arg14: byte);
  var
    Value16: byte;
    Temp58: TByteArray1;  { temp58 }
    Num7: word;
    Letter: char;  { letter }
    Temp59: TByteArray1;  { temp59 }
    Temp60: TByteArray122;  { temp60 }
    Temp61: TByteArray122;  { temp61 }
    Temp62: TStr60 absolute Temp60;
    Temp63: TStr60 absolute Temp61;
    Temp64: TFields31 absolute Temp61;
    Temp65: TFields31 absolute Temp60;
    Temp66: TItems2 absolute Temp61;
    ArgView23: TByteArray1001 absolute Arg15;

  begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), UserArea26, UserArea28, 3, 0, char(7), '');
    WriteAt(2, 2, 'You are about to dial the Electronic Regsite so make sure this string is');
    WriteAt(2, 3, 'correct:                                                        228-766 9963');
    WriteAt(2, 4, '                          '#24'                              '#24'    '#24'       '#24);
    WriteAt(2, 5, 'Any special prefix ƒƒƒƒƒƒƒŸ                              ≥    ≥       ≥');
    WriteAt(2, 6, '(eg 9, for outside line)                                 ≥    ≥       ≥');
    WriteAt(2, 7, '                                                         ≥    ≥       ≥');
    WriteAt(2, 8, ' The numbers you need to call internationally: ƒƒƒƒƒƒƒƒƒƒŸ    ≥       ≥');
    WriteAt(2, 9, ' (eg: 011 in N.America, 00 in Germany, 00 in Denmark)         ≥       ≥');
    WriteAt(2, 10, ' If you are already in Germany, blank this entry...           ≥       ≥');
    WriteAt(2, 11, '                                                              ≥       ≥');
    WriteAt(2, 12, '  The country code for Germany - always 49                    ≥       ≥');
    WriteAt(2, 13, '  (- unless you''re in Germany, when you should substitute 0)  Ÿ       ≥');
    WriteAt(2, 14, '                                                                      ≥');
    WriteAt(2, 15, '            The Electronic Regsite (T-Regs) data number: 228-766 9963 Ÿ');
    WriteAt(2, 18, 'Current dial string');
    { Display the text with its screen attribute. }
    WriteColourAt(13, 21, SetuArea17, '(Use X1 in dialstring to avoid busy problems)');
    Temp62 := ImpoArea7;
    if (pos('X1', UpdateApmiApmo4(Temp62))=0) and (pos('AT', UpdateApmiApmo4(Temp62))=1) then begin
      insert('X1', Temp62, 3);
    end;
    Temp63 := 'ATX1M1L3DT';
    Temp64.f := 'ATX1M1L3DP';
    Temp65.f := 'ATD';
    CallArea4 := ord(ShowDialogs5('Select dial prefix                                     ', 'Modem tone : '+Temp63,
    'Modem pulse: '+Temp64.f, 'Modem      : '+Temp62, 'ISDN       : '+Temp65.f, 1, 1));
    Temp13 := Temp66[CallArea4];
    { Locate the text in the string. }
    if (CallArea4>=1) and ((CallArea4<=3) and (pos('X1', Temp13)=0)) then begin
      TermKeysUpdateTermKeys19('Remember to use X1 if you get a busy response', 1);
    end;
    if PbSeArea57=49 then begin
      Value5 := 0;
      Temp16 := '0';
    end else begin
      Temp14 := GetCountry6(PbSeArea57);
      Temp16 := '49';
    end;
    UserArea76 := SetuArea17;
    WriteAt(11, 3, PadRight(Temp13, 44));
    WriteAt(57, 3, PadRight(Temp14, 4));
    WriteAt(63, 3, PadRight(Temp16, 2));
    LastKey := 0;                                                     { Check the keyboard input. }
    InfoArea2 := 1;
    Value16 := 0;
    repeat
      case Value16 of
        1: begin
          LastKey := GetTermEng3(11, 3, 45, Temp13);
        end;
        2: begin
          LastKey := GetTermEng3(57, 3, 5, Temp14);
        end;
        3: begin
          LastKey := GetTermEng3(63, 3, 2, Temp16);                   { Check the keyboard input. }
        end;
      end;
      if pos(GetStrUtil14('+1åº', 19484, -1161941578), Temp13)<>0 then begin
        Temp13 := 'ATX1DT';
      end;
      if LastKey=315 then begin
        ReportDialogsList('REGISTER\ELECTRON.REG', 0);
        LastKey := 0;
      end;
      Temp17 := Temp13+Temp14+Temp16+GetStrUtil14(' óÒ)I·ı+G'#7, 63824, -1161938782)+ModeArea40;
      UserArea76 := ModeArea37;
      WriteAt(2, 19, PadRight(copy(Temp17, 1, 77), 77));
      UserArea76 := SetuArea17;
      if Value16=0 then begin
        Value16 := 1;
      end else begin
        if (Value16=3) and (LastKey=13) then begin                    { Check the keyboard input. }
          if ConfirmChoice('Is the dial string correct ?', 0, 1) then begin
            LastKey := 65535;
          end else if LastKey<>27 then begin
            LastKey := 0;
          end;
        end;
        if (LastKey=328) or (LastKey=271) then begin
          dec(Value16);
        end else if (LastKey=336) or ((LastKey=9) or (LastKey=13)) then begin
          inc(Value16);
        end;
        if Value16>3 then begin
          Value16 := 1;
        end else if Value16<1 then begin
          Value16 := 3;
        end;
      end;
      { Check the keyboard input. }
      if (LastKey=65535) and GetApCom3(longint(EngArea8)) then begin
        TermKeysUpdateTermKeys19('Carrier was high, hanging up', 1);
        ReportDialogsCarrier2(0);
      end;
      if (LastKey=65535) and not GetApCom3(longint(EngArea8)) then begin
        case Arg14 of
          1: begin
            PbFiArea2 := 'Continue and unlock the PROFESSIONAL features of Terminate ?';
          end;
          2: begin
            PbFiArea2 := 'Continue and collect the newest registration form';
          end;
        end;
        if ConfirmChoice(PbFiArea2, 0, 1) then begin
          { Save the screen for the dialogue. }
          OpenWindow(1, 1, char(80), char(25), char(112), char(112), 0, 0, char(112), '');
          UpdateOpCrt9(1, 1, 80, 24);
          UserArea76 := chr(7);
          WriteAt(1, 25, PadRight(' Timeout in', 80));
          UserArea76 := chr(112);
          {$I+}writeln(StdOutput, ' Dialing T-Regs'); {$I-}
          TermEngClearBuffer;
          FlushInBuffer(longint(EngArea8));
          WaitTicks(50);
          Value3 := 0;
          {$I+}writeln(StdOutput, ' ƒ Modem ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ'); {$I-}
          {$I+}write(StdOutput, chr(32)); {$I-}
          PbFiArea2 := Temp17;
          repeat
            { Locate the text in the string. }
            CallArea4 := pos(GetStrUtil14('£v'#24, 48297, -1161941420), PbFiArea2);
            if CallArea4<>0 then begin
              delete(PbFiArea2, CallArea4, 3);
            end;
          until CallArea4=0;
          TermEngWriteWrite10(PbFiArea2, 0);
          WaitTicks(50);
          Num7 := 60;
          Letter := chr(0);
          StartClock(8);
          { Check the keyboard input. }
          while (Num7>ElapsedSecs(8)) and ((Letter=#0) and ((LastKey<>27) and not GetApCom3(longint(EngArea8)))) do begin
            if GetScreSave then begin
              LastKey := GetWinPick10(ScreSaveGetScreSave);
              case LastKey of
                65, 97: begin
                  if Num7<300 then begin
                    inc(Num7, 15);
                  end;
                  LastKey := 0;
                end;
              end;
            end;
            { Display the text with its screen attribute. }
            WriteColourAt(13, 25, char(15), NumberField(Num7-ElapsedSecs(8), 4));
            UserArea76 := chr(112);
            if not GetApCom3(longint(EngArea8)) and (CompArea5(EngArea8)<>0) then begin
              UserArea76 := chr(112);
              StartClock(7);
              while (CompArea5(EngArea8)<>0) and ((ElapsedSecs(7)<2) and not GetScreSave) do begin
                UserArea76 := chr(112);
                while TermEngGetTermEng9(HostArea12) do begin
                  if HostArea12<>#10 then begin
                    {$I+}write(StdOutput, HostArea12); {$I-}
                  end else begin
                    {$I+}write(StdOutput, #10' '); {$I-}
                  end;
                end;
                WaitTicks(1);
              end;
              for CallArea4 := 1 to 6 do begin
                { Locate the text in the string. }
                if (CnstArea66View[CallArea4].a<>0) and (pos(CnstArea66View2[CallArea4], UpdateApmiApmo4(HostLine))<>0)
  then begin
                  Letter := CallArea4Ch;
                  TermKeysUpdateTermKeys19(CnstArea66View2[ord(Letter)], 1);
                  LastKey := 4095;
                end;
              end;
            end;
          end;
          {$I+}writeln(StdOutput); {$I-}
          {$I+}writeln(StdOutput, ' ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ'); {$I-}
          WriteColourAt(13, 25, char(15), '    ');                    { Display the text with its screen attribute. }
          UserArea76 := chr(112);
          if not GetApCom3(longint(EngArea8)) then begin
            ReportDialogsCarrier2(0);
            {$I+}writeln(StdOutput, #10' The connection could not be established, please try later.'); {$I-}
            {$I+}writeln(StdOutput, ' Please note that some modems will report BUSY on British ringing tone.'); {$I-}
            {$I+}writeln(StdOutput, ' (Remember that most phonecompanies do not charge for BUSY calls)'); {$I-}
            {$I+}writeln(StdOutput, #10' If your modem does not connect, try to lock the baudrate to 2400 baud.'); {$I-}
            {$I+}writeln(StdOutput, #10' Dial prefix examples (look in your manual): '); {$I-}
            {$I+}writeln(StdOutput, #10' USRobotics Sportster : AT&N3DT'); {$I-}
            {$I+}writeln(StdOutput, ' ZyXEL E+             : AT&N14DT'); {$I-}
            {$I+}writeln(StdOutput, #10' If you still cannot connect, contact your local registration site.'); {$I-}
            {$I+}writeln(StdOutput, #10' You can be absolutely sure that nothing was charged to your card'); {$I-}
            {$I+}writeln(StdOutput, ' if the keyfile transfer failed.'); {$I-}
          end else begin
            { Display the text with its screen attribute. }
            WriteColourAt(55, 25, char(15), 'Connection established');
            UserArea76 := chr(112);
            case Arg14 of
              1: begin
                InfoTextWriteWrite3(ArgView23);
              end;
              2: begin
                InfoTextWriteWrite4(Arg16);
              end;
            end;
          end;
          {$I+}writeln(StdOutput, #13#10' Press any key'); {$I-}
          WriteColourAt(1, 25, char(15), RepeatChar(32, 80));         { Display the text with its screen attribute. }
          UserArea76 := chr(112);
          ScreSaveGetScreSave;
          LastKey := 0;
          CloseWindow;
        end;
      end;
    until (LastKey=27) or ((LastKey>=65534) or (HostArea6<>0));
    InfoArea2 := 0;
    CloseWindow;
    if LastKey<>65534 then begin                                      { Check the keyboard input. }
      LastKey := 0;
    end;
  end;


  { Write a block to ImpoArea12. }
  procedure InfoTextUpdateInfoText11;
  var
    Flag2: byte;  { byte for InfoTextUpdateInfoText11 }
    Value17: byte;
    Temp67: TByteArray6;  { temp67 }
    Temp68: TByteArray2;  { temp68 }
    Num8: word;
    Num9: word;
    Temp69: TByteArray8;  { temp69 }

    { Call TermKeysUpdateTermKeys20. }
    procedure InfoTextUpdateNumber;

    begin
      Flag2 := 6;
      TermKeysUpdateTermKeys20('Please enter the card number exactly as it appears on your card', 30, 1);
    end;


    { Write a block to ImpoArea12. }
    procedure InfoTextClearClose;
    var
      Num10: word;
      Temp70: TByteArray1;  { temp70 }
      Temp71: TStr2;  { argument to LeadingNumber }

    begin
      if (Value6=0) or (Temp20.f=0) then begin
        exit;
      end;
      Num10 := LeadingNumber(Temp18);
      if (Num10<1) or (Num10>12) then begin
        TermKeysUpdateTermKeys20('Date of expiry must be in form MM/YY !', 40, 1);
        Value6 := 0;
        WriteAt(68, 18, '  ');
        exit;
      end else begin
        Temp18 := ZeroPad(Num10, 2);
        WriteAt(68, 18, Temp18);
      end;
      GetDate(Num9, Num8, Temp68, Temp67);                            { Read the system date. }
      if LeadingNumber(Temp19.f)<10 then begin
        Temp71 := '20';
      end else begin
        Temp71 := '19';
      end;
      Num10 := LeadingNumber(Temp71+Temp19.f);
      if (Num10<1995) or (Num10>2002) then begin
        TermKeysUpdateTermKeys20('Invalid expiry date', 40, 1);
        Temp20.f := 0;
        WriteAt(71, 18, '  ');
        exit;
      end else begin
        Temp19.f := copy(ZeroPad(Num10, 4), 3, 2);                    { Extract the required part of the string. }
        WriteAt(71, 18, Temp19.f);
      end;
      if (Num9>=LeadingNumber(Temp71+Temp19.f)) and (Num8>LeadingNumber(Temp18)) then begin
        TermKeysUpdateTermKeys20('Your card has expired, please contact your bank', 40, 1);
        Value6 := 0;
        WriteAt(68, 18, '  ');
        Temp20.f := 0;
        WriteAt(71, 18, '  ');
        exit;
      end;
    end;


  begin
    if (maxavail<16384) and (FidoArea16<>0) then begin                { Check the largest free heap block. }
      PhoneUIClearSave(0);
    end;
    if maxavail<16384 then begin
      TermKeysUpdateTermKeys19('Need more memory', 1);
    end else begin
      Value17 := 0;
      assign(ImpoArea12, InfoArea5+'WRITETST.TER');
      rewrite(ImpoArea12, 1);
      if ioresult=0 then begin
        blockwrite(ImpoArea12, mem[0: $0], 10000, CallArea4);         { Write the buffered data. }
        if (CallArea4=10000) and (ioresult=0) then begin
          Value17 := 1;
        end else begin
          TermKeysUpdateTermKeys19('Need more diskspace in '+InfoArea5, 1);
        end;
        close(ImpoArea12);
        erase(ImpoArea12);
        NodeArea8 := ioresult;
      end else begin
        TermKeysUpdateTermKeys19('Could not write in '+InfoArea5, 1);
      end;
      if Value17<>0 then begin
        { Save the screen for the dialogue. }
        OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), ProtArea10, NodeArea11, 3, 0, char(7), '');
        WriteAt(8, 2, '-=>   T E R M I N A T E    R E G I S T R A T I O N   F O R M   <=-');
        WriteAt(2, 4, 'If you like Terminate, you will like the PROFESSIONAL version even better.');
        WriteAt(2, 5, 'Please make sure all the following information is EXACTLY correct and');
        WriteAt(2, 6, 'COMPLETE:');
        WriteAt(26, 8, #24' Users Name (this MUST be the card holders name)');
        WriteAt(26, 10, #24' Address known to Card Company');
        WriteAt(26, 12, #24' City and ZIP (or POST TOWN)');
        WriteAt(26, 14, #24' Country (or county POSTCODE)');
        WriteAt(26, 16, #24' VOICE, FAX Phone Numbers, daytime and evening');
        WriteAt(2, 18, 'Please debit my Credit Card Number:');
        ColourRect(38, 18, 41, 18, 7);
        ColourRect(43, 18, 46, 18, 7);
        ColourRect(48, 18, 51, 18, 7);
        ColourRect(53, 18, 56, 18, 7);
        WriteAt(59, 18, 'Expires:   /');
        ColourRect(68, 18, 72, 18, 7);
        WriteAt(2, 19, 'the amount of ninty nine Deutsch Marks (99 DEM)');
        WriteAt(15, 21, 'Signature:');
        ColourRect(26, 21, 69, 21, 7);
        WriteAt(15, 22, 'Hitting ENTER after signing will start the transaction...');
        WriteAt(50, 24, ' F1 to view ELECTRON.REG ');
        { Associate the file with its DOS name. }
        assign(Temp21, GetStrUtil14('X¿H‰Õ”I0J´Ö˘', 79760, -1161949895));
        reset(Temp21, 1001);
        read(Temp23, Temp22);
        close(Temp21);
        if ioresult<>0 then begin
          fillchar(Temp7, 1001, 0);
        end else begin
          StrUArea2 := Temp24.f;
          for CallArea4 := ofs(Temp6) to ofs(Temp25.f) do begin
            mem[seg(Value4): CallArea4] := mem[seg(Value4): CallArea4] xor random(256);
          end;
          CallArea5 := -1;
          for CallArea4 := ofs(Temp6) to ofs(Temp2) do begin
            CallArea5 := UpdateCrc32(mem[seg(Value4): CallArea4], CallArea5);
          end;
          if (CallArea5<>Temp26.f) or (Value2<>0) then begin
            fillchar(Temp7, 1001, 0);                                 { Initialise the work area. }
            TermKeysUpdateTermKeys19('Error in TERMINAT.DAT', 1);
            CloseWindow;
            exit;
          end;
        end;
        ColourRect(26, 7, 75, 7, 7);
        ColourRect(26, 9, 75, 9, 7);
        ColourRect(26, 11, 75, 11, 7);
        ColourRect(26, 13, 75, 13, 7);
        ColourRect(26, 15, 75, 15, 7);
        UserArea76 := chr(7);
        WriteAt(26, 7, PadRight(Temp27.f, 50));
        WriteAt(26, 9, PadRight(Temp28, 50));
        WriteAt(26, 11, PadRight(Temp29.f, 50));
        WriteAt(26, 13, PadRight(Temp30, 50));
        WriteAt(26, 15, PadRight(Temp31.f, 50));
        fillchar(Temp10, 21, 0);                                      { Initialise the work area. }
        fillchar(Temp18, 6, 0);
        Value7 := 0;
        LastKey := 0;
        Flag2 := 1;
        repeat
          InfoArea2 := 1;
          case Flag2 of
            1: begin
              LastKey := WinPickGetWinPick22(26, 7, char(7), char(112), 50, Temp32.f, SetuArea);
            end;
            2: begin
              { Check the keyboard input. }
              LastKey := WinPickGetWinPick22(26, 9, char(7), char(112), 50, Temp33, SetuArea);
            end;
            3: begin
              LastKey := WinPickGetWinPick22(26, 11, char(7), char(112), 50, Temp34.f, SetuArea);
            end;
            4: begin
              LastKey := WinPickGetWinPick22(26, 13, char(7), char(112), 50, Temp35, SetuArea);
            end;
            5: begin
              LastKey := WinPickGetWinPick22(26, 15, char(7), char(112), 50, Temp36.f, SetuArea);
              CallArea4 := 0;
              for UserArea12 := 1 to Temp37.f do begin
                if Temp38.f[UserArea12] in [48..57] then begin
                  inc(CallArea4);
                end;
              end;
              if CallArea4<7 then begin
                TermKeysUpdateTermKeys18('Please, we need your complete phonenumber for voice verification!');
                WaitTicks(500);
                CloseWindow;
                Temp37.f := 0;
                Flag2 := 5;
                WinPickUpdateWinPick20;
              end;
            end;
            6: begin
              Temp10 := TrimChars(Temp10, [32]);
              { Check the keyboard input. }
              LastKey := WinPickGetWinPick22(38, 18, char(7), char(112), 20, Temp10, [32, 48..57]);
              Temp10 := copy(TrimChars(Temp10, [32]), 1, 16);
              WriteColourAt(38, 18, NodeArea11, RepeatChar(32, 20));
              if Value8<>0 then begin
                UserArea76 := chr(7);
                case Temp39.f of
                  51: begin
                    WriteAt(38, 18, copy(Temp10, 1, 4)+' '+copy(Temp10, 5, 6)+' '+copy(Temp10, 11, 5));
                  end;
                  52, 53: begin
                    if Value8=13 then begin
                      WriteAt(38, 18, copy(Temp10, 1, 4)+' '+copy(Temp10, 5, 3)+' '+copy(Temp10, 8, 3)+' '+copy(Temp10,
  11, 3));
                    end else begin
                      WriteAt(38, 18, copy(Temp10, 1, 4)+' '+copy(Temp10, 5, 4)+' '+copy(Temp10, 9, 4)+' '+copy(Temp10,
  13, 4));
                    end;
                  end;
                else
                  WriteColourAt(38, 18, char(7), Temp10);             { Display the text with its screen attribute. }
                end;
              end;
              if (Value8<>0) and not (Temp39.f in [51..53]) then begin
                TermKeysUpdateTermKeys18('Only VISA, MasterCard, Eurocard, Access, AMEX accepted!');
                WaitTicks(500);
                CloseWindow;
                Value8 := 0;
                WriteAt(38, 18, '    ');
                Flag2 := 6;
                WinPickUpdateWinPick20;
              end;
            end;
            7: begin
              { Check the keyboard input. }
              LastKey := WinPickGetWinPick22(68, 18, char(7), char(112), 2, Temp18, [48..57]);
              InfoTextClearClose;
            end;
            8: begin
              LastKey := WinPickGetWinPick22(71, 18, char(7), char(112), 2, Temp19.f, [48..57]);
              InfoTextClearClose;
            end;
            9: begin
              LastKey := WinPickGetWinPick22(26, 21, char(7), char(112), 44, Temp40, [0..255]);
            end;
          end;
          if LastKey=315 then begin                                   { Check the keyboard input. }
            ReportDialogsList('REGISTER\ELECTRON.REG', 0);
            LastKey := 0;
          end;
          CallArea4 := Value8;
          if (Flag2=9) and ((Value7<>0) and (LastKey=13)) then begin
            if (Temp41.f=0) or ((Value9=0) or ((Temp42.f=0) or ((Value10=0) or ((Temp37.f=0) or ((
    Value6=0) or ((Temp20.f=0) or (Value7=0))))))) then begin
              TermKeysUpdateTermKeys19('All fields MUST be completed correctly', 1);
            end else if (CallArea4<>13) and ((CallArea4<>15) and (CallArea4<>16)) then begin
              InfoTextUpdateNumber;
            end else if (Temp39.f=53) and (CallArea4<>16) then begin
              InfoTextUpdateNumber;
            end else if (Temp39.f=51) and (CallArea4<>15) then begin
              InfoTextUpdateNumber;
            end else if ConfirmChoice('Is this REALLY correct ?', 0, 0) then begin
              LastKey := 65535;                                       { Check the keyboard input. }
            end else if LastKey<>27 then begin
              LastKey := 0;
            end;
          end;
          if (LastKey=328) or (LastKey=271) then begin
            dec(Flag2);
          end else if (LastKey=336) or ((LastKey=9) or (LastKey=13)) then begin
            inc(Flag2);
          end;
          if Flag2>9 then begin
            Flag2 := 1;
          end else if Flag2<1 then begin
            Flag2 := 9;
          end;
          if LastKey=65535 then begin                                 { Check the keyboard input. }
            InfoTextWriteDial(Temp43, 0, 1);
          end;
        until (LastKey=27) or ((LastKey>=65534) or (HostArea6<>0));
        randomize;
        Temp24.f := random(30000);
        Temp26.f := -1;
        for CallArea4 := ofs(Temp6) to ofs(Temp2) do begin
          Temp26.f := UpdateCrc32(mem[seg(Value4): CallArea4], Temp26.f);
        end;
        StrUArea2 := Temp24.f;
        for CallArea4 := ofs(Temp6) to ofs(Temp25.f) do begin
          mem[seg(Value4): CallArea4] := mem[seg(Value4): CallArea4] xor random(256);
        end;
        rewrite(Temp21, 1001);                                        { Start a new file. }
        write(Temp23, Temp22);
        close(Temp21);
        NodeArea8 := ioresult;
        InfoArea2 := 0;
        CloseWindow;
        if (LastKey<>65534) and (LastKey<>27) then begin
          LastKey := 0;
        end;
      end;
    end;
  end;


  { Update UserArea76, LastKey and call OpenWindow. }
  procedure InfoTextUpdateLine;

  begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), UserArea26, UserArea28, 3, 0, UserArea27,
  ' Site licence deals ');
    UserArea76 := SetuArea17;
    WriteAt(2, 2, 'You could profit from a TERMINATE PROFESSIONAL site licence deal if you');
    ColourRect(26, 2, 47, 2, ord(ModeArea37));
    WriteAt(2, 3, 'order for a company, school, governmental organization, foundation or for');
    WriteAt(2, 4, 'any kind of juridical person and you need to order a large amount of');
    WriteAt(2, 5, 'TERMINATE PROFESSIONAL copies.');
    WriteAt(2, 7, 'The licence deals will save you percentages depending on how many copies');
    ColourRect(25, 7, 44, 7, ord(ModeArea37));
    WriteAt(2, 8, 'you purchase. Please call a local registration site and discuss the price');
    WriteAt(2, 9, 'and they will help with your order and getting special site licence support.');
    WriteAt(2, 11, '                        ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±');
    WriteAt(2, 12, '                        ±±⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥ Licensed to √ø±±');
    WriteAt(2, 13, 'Company name ƒƒƒƒƒƒƒƒƒ> ±±≥                DAN BBS ApS                   ≥±±');
    WriteAt(2, 14, 'Address / contact ƒƒƒƒ> ±±≥  Vaerebrovej 98.1, 2880 Bagsvaerd, Denmark   ≥±±');
    WriteAt(2, 15, 'Address / contact ƒƒƒƒ> ±±≥        Bo Bendtsen, Fax: +45-44449240        ≥±±');
    WriteAt(2, 16, ' ⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ> ±±≥     <=- Site licenced for 100 copies -=>     ≥±±');
    WriteAt(2, 17, ' ≥                      ±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±');
    WriteAt(2, 18, ' ≥                      ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±');
    WriteAt(2, 19, ' ≥');
    UserArea76 := UserArea28;
    WriteAt(2, 20, ' Number of licenced copies for your site. This line must look exactly as');
    WriteAt(2, 21, ' shown above. If you are a site licence owner and this line does not look');
    WriteAt(2, 22, ' the same way, please contact SerWiz Comm to receive a replacement key.');
    ColourRect(2, 13, 14, 15, ord(UserArea28));
    ColourRect(15, 14, 18, 15, ord(UserArea28));
    ColourRect(26, 11, 77, 18, 7);
    ColourRect(28, 12, 75, 17, ord(UserArea26));
    ColourRect(61, 12, 73, 12, ord(UserArea27));
    ColourRect(29, 13, 74, 16, ord(UserArea28));
    LastKey := ScreSaveGetScreSave;                                   { Check the keyboard input. }
    LastKey := 0;
    CloseWindow;
  end;


  { Call TermKeysUpdateTermKeys19. }
  procedure InfoTextUpdateInfoText12;

  begin
    TermKeysUpdateTermKeys19('This space still available for your favourite program!', 1);
  end;


  { Update UserArea76, LastKey and call OpenWindow. }
  procedure InfoTextUpdateInfoText13;

  begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-37, 10, char(CentreCol+37), char(14), ProtArea10, ProtArea10, 3, 1, char(ord(ScrArea17) or 128),
  ' Program information ');
    UserArea76 := NodeArea11;
    WriteAt(2, 2, 'Please try latest version from your nearest support BBS.....');
    ScreSaveGetScreSave;
    CloseWindow;
    LastKey := 0;
  end;


  { Associate a path with PbFiArea18. }
  procedure SetSelect;
  var
    Flag2: boolean;  { boolean for SetSelect }
    Temp72: TByteArray12;  { temp72 }

  begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), ProtArea10, NodeArea11, 3, 0, NodeArea11,
  ' TERMINATE PROFESSIONAL ');
    WriteColourAt(2, 2, NodeArea11, 'When upgrading to the PROFESSIONAL version you will receive your very own');
    WriteAt(2, 3, 'personal keyfile which will unlock the PROFESSIONAL features in this version');
    WriteAt(2, 4, 'of Terminate.');
    WriteAt(2, 6, 'The keyfile system is highly intelligent and it will also activate');
    WriteAt(2, 7, 'future versions of Terminate you may acquire - from BBS''s for example.');
    WriteAt(2, 9, 'We have a worldwide network of local Registration Sites waiting to take');
    WriteAt(2, 10, 'your order(s). All of them accept cheques and cash and many of them also');
    WriteAt(2, 11, 'take credit cards and company purchase orders. For details, select L.');
    PutCellAttr(69, 11, ScrArea17);
    WriteAt(2, 14, 'From 12 August 1995, if you have a VISA, Access, Master, Eurocard or AMEX');
    WriteAt(2, 15, 'you can register electronically on-line and have your PROFESSIONAL Key');
    WriteAt(2, 16, 'uploaded to you. The whole automated transaction, start to finish, takes');
    WriteAt(2, 17, '90 seconds including the time taken to online authorise your credit card!');
    { Display the text with its screen attribute. }
    WriteColourAt(0, 13, ProtArea10, UserArea11+RepeatChar(ord(UserArea10), 78)+SmarArea3);
    WriteAt(0, 18, UserArea11+RepeatChar(ord(UserArea10), 33)+'ø');
    ProcessWindows(34, 19, 34, 23, ord(DialArea4));
    WriteAt(34, 24, ModeArea3);
    WriteColourAt(2, 19, NodeArea11, 'Electronic registration NOW ...');
    WriteAt(2, 20, 'Local registration information');
    WriteAt(2, 21, 'View the README.REG file');
    WriteAt(2, 22, 'Site licence deals');
    WriteAt(2, 23, 'Exit');
    ColourRect(2, 19, 2, 22, ord(ScrArea17));
    PutCellAttr(3, 23, ScrArea17);
    WriteAt(36, 19, 'So, if you want the immediate upgrade and');
    WriteAt(36, 20, 'be able of using ALL the power features in');
    WriteAt(36, 21, 'Terminate '#17'PROFESSIONAL'#16'  for only');
    WriteAt(36, 22, '99 DEM (Deutsch Marks), select E now:');
    PutCellAttr(67, 22, ScrArea17);
    SessArea10 := chr(1);
    repeat
      HostArea27 := 69;
      ModeArea22 := 76;
      ModeArea23 := 86;
      ModeArea24 := 83;
      ModeArea25 := 88;
      { Check the keyboard input. }
      LastKey := PickItem(19, 5, SessArea10, ord(ModeArea38), 1, 33, 0);
      if (LastKey<>27) and (SessArea10<#5) then begin
        if SessArea10=#1 then begin
          LastKey := 0;
          if SetuArea10=187 then begin
            TermKeysUpdateTermKeys20('Already using the PROFESSIONAL version! Contact a registration site!', 30, 1);
          end else begin
            InfoTextUpdateInfoText11;
          end;
          LastKey := 0;
        end else if SessArea10=#3 then begin
          ReportDialogsList('REGISTER\README.REG', 0);
        end else if SessArea10=#4 then begin
          InfoTextUpdateLine;
        end else if SessArea10=#2 then begin
          { Save the screen for the dialogue. }
          OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), ProtArea10, NodeArea11, 1, 0, NodeArea11,
    ' AUTHORISED TERMINATE PROFESSIONAL REGISTRATION SITES ');
          WriteColourAt(1, 0, ProtArea10, '¥ Country, region √');
          WriteAt(1, 24, '¥ Press D to verify/download newest form for country under menubar *ONLINE* √');
          ColourRect(2, 0, 18, 0, ord(NodeArea11));
          ColourRect(2, 24, 76, 24, ord(NodeArea11));
          PutCellAttr(9, 24, ScrArea17);
          UserArea76 := NodeArea11;
          WriteAt(3, 2, 'Argentina, South America                                     ARGENTIN.REG');
          WriteAt(3, 3, 'Australia                                                    AUSTRALI.REG');
          WriteAt(3, 4, 'Belgium, Luxemburg                                           BELGIUM.REG');
          WriteAt(3, 5, 'Brazil                                                       BRAZIL.REG');
          WriteAt(3, 6, 'Canada                                                       CANADA.REG');
          WriteAt(3, 7, 'Danmark, Grõnland, Fërõerne                                  DANMARK.REG');
          WriteAt(3, 8, 'Eire, UK, British Dependent Territories                      UK-EIRE.REG');
          WriteAt(3, 9, 'Finland / Suomi                                              FINLAND.REG');
          WriteAt(3, 10, 'France, Monaco, Andorra                                      FRANCE.REG');
          WriteAt(3, 11, 'Germany, Austria                                             GERMANY.REG');
          WriteAt(3, 12, 'Israel                                                       ISRAEL.REG');
          WriteAt(3, 13, 'Italia                                                       ITALIA.REG');
          WriteAt(3, 14, 'New Zealand, The Pacific Islands                             N-ZEALAN.REG');
          WriteAt(3, 15, 'Norge                                                        NORGE.REG');
          WriteAt(3, 16, 'Spain, Portugal                                              SPAIN.REG');
          WriteAt(3, 17, 'Sverige                                                      SVERIGE.REG');
          WriteAt(3, 18, 'Switzerland, Liechtenstein                                   HELVETIA.REG');
          WriteAt(3, 19, 'The Netherlands / Holland                                    HOLLAND.REG');
          WriteAt(3, 20, 'United States of America                                     USA.REG');
          WriteAt(3, 22, 'Other country                                                WORLD.REG');
          FindFirst('REGISTER\*.REG', 32, PbSeArea408);               { Start the directory search. }
          if DosStatus<>0 then begin
            TermKeysUpdateTermKeys18('Registration forms not found, please reinstall, any key');
            ScreSaveGetScreSave;
            CloseWindow;
          end else begin
            case PbSeArea57 of
              250, 252, 27: begin
                InfoArea3 := 1;
              end;
              54: begin
                InfoArea3 := 2;
              end;
              61: begin
                InfoArea3 := 3;
              end;
              32: begin
                InfoArea3 := 4;
              end;
              55: begin
                InfoArea3 := 5;
              end;
              0: begin
                InfoArea3 := 6;
              end;
              45: begin
                InfoArea3 := 7;
              end;
              44: begin
                InfoArea3 := 8;
              end;
              358: begin
                InfoArea3 := 9;
              end;
              33: begin
                InfoArea3 := 10;
              end;
              37, 43, 49: begin
                InfoArea3 := 11;
              end;
              972: begin
                InfoArea3 := 12;
              end;
              39: begin
                InfoArea3 := 13;
              end;
              64: begin
                InfoArea3 := 14;
              end;
              47: begin
                InfoArea3 := 15;
              end;
              34, 351: begin
                InfoArea3 := 16;
              end;
              46: begin
                InfoArea3 := 17;
              end;
              41: begin
                InfoArea3 := 18;
              end;
              31, 352: begin
                InfoArea3 := 19;
              end;
              1: begin
                InfoArea3 := 20;
              end;
            else
              InfoArea3 := 22;
            end;
            repeat
              SetuArea9 := 0;
              ModeArea13 := 0;
              SetuArea14 := 0;
              ModeArea := 1;
              ModeArea35 := 68;
              { Check the keyboard input. }
              LastKey := PickItem(1, 22, InfoArea3, ord(ModeArea38), 1, 0, 0);
              if LastKey=68 then begin
                case InfoArea3 of
                  1: begin
                    IemsArea2 := 27;
                  end;
                  2: begin
                    IemsArea2 := 54;
                  end;
                  3: begin
                    IemsArea2 := 61;
                  end;
                  4: begin
                    IemsArea2 := 32;
                  end;
                  5: begin
                    IemsArea2 := 55;
                  end;
                  6: begin
                    IemsArea2 := 4;
                  end;
                  7: begin
                    IemsArea2 := 45;
                  end;
                  8: begin
                    IemsArea2 := 44;
                  end;
                  9: begin
                    IemsArea2 := 358;
                  end;
                  10: begin
                    IemsArea2 := 33;
                  end;
                  11: begin
                    IemsArea2 := 49;
                  end;
                  12: begin
                    IemsArea2 := 972;
                  end;
                  13: begin
                    IemsArea2 := 39;
                  end;
                  14: begin
                    IemsArea2 := 64;
                  end;
                  15: begin
                    IemsArea2 := 47;
                  end;
                  16: begin
                    IemsArea2 := 34;
                  end;
                  17: begin
                    IemsArea2 := 46;
                  end;
                  18: begin
                    IemsArea2 := 41;
                  end;
                  19: begin
                    IemsArea2 := 31;
                  end;
                  20: begin
                    IemsArea2 := 1;
                  end;
                else
                  IemsArea2 := 0;
                end;
                InfoTextWriteDial(Temp43, IemsArea2, 2);
              end else if LastKey=13 then begin
                case InfoArea3 of
                  1: begin
                    PbFiArea2 := 'AFRICA.REG';
                  end;
                  2: begin
                    PbFiArea2 := 'ARGENTIN.REG';
                  end;
                  3: begin
                    PbFiArea2 := 'AUSTRALI.REG';
                  end;
                  4: begin
                    PbFiArea2 := 'BELGIUM.REG';
                  end;
                  5: begin
                    PbFiArea2 := 'BRAZIL.REG';
                  end;
                  6: begin
                    PbFiArea2 := 'CANADA.REG';
                  end;
                  7: begin
                    PbFiArea2 := 'DANMARK.REG';
                  end;
                  8: begin
                    PbFiArea2 := 'UK-EIRE.REG';
                  end;
                  9: begin
                    PbFiArea2 := 'FINLAND.REG';
                  end;
                  10: begin
                    PbFiArea2 := 'FRANCE.REG';
                  end;
                  11: begin
                    PbFiArea2 := 'GERMANY.REG';
                  end;
                  12: begin
                    PbFiArea2 := 'ISRAEL.REG';
                  end;
                  13: begin
                    PbFiArea2 := 'ITALIA.REG';
                  end;
                  14: begin
                    PbFiArea2 := 'N-ZEALAN.REG';
                  end;
                  15: begin
                    PbFiArea2 := 'NORGE.REG';
                  end;
                  16: begin
                    PbFiArea2 := 'SPAIN.REG';
                  end;
                  17: begin
                    PbFiArea2 := 'SVERIGE.REG';
                  end;
                  18: begin
                    PbFiArea2 := 'HELVETIA.REG';
                  end;
                  19: begin
                    PbFiArea2 := 'HOLLAND.REG';
                  end;
                  20: begin
                    PbFiArea2 := 'USA.REG';
                  end;
                  22: begin
                    PbFiArea2 := 'WORLD.REG';
                  end;
                end;
                PbFiArea2 := 'REGISTER\'+PbFiArea2;
                FindFirst(PbFiArea2, 32, PbSeArea408);                { Start the directory search. }
                if (DosStatus<>0) or (pointer(NodeArea16)=nil) then begin
                  TermKeysUpdateTermKeys19(PbFiArea2+' is missing, please reinstall', 1);
                end else if ReportDialogsEditor(PbFiArea2) then begin
                  Flag2 := ConfirmChoice('Replace characters above 127 with stars ''*'' (If printer trouble)', 0, 0);
                  PbSeArea417 := 'PRN';
                  LastKey := TermKeysGetTermKeys30(PbSeArea417, 'Print form, press ESC to abort', 70, SetuArea);
                  if LastKey=13 then begin
                    assign(PbFiArea18, PbFiArea2);
                    assign(FidoArea42, PbSeArea417);
                    reset(PbFiArea18);                                { Open an existing file. }
                    if ioresult=0 then begin
                      rewrite(FidoArea42);
                      if ioresult=0 then begin
                        NodeArea8 := 0;
                        FidoArea18 := false;
                        ImpoArea := false;
                        {$I+}while not eof(PbFiArea18) and not FidoArea18 do begin{$I-}
                          if ImpoArea then begin
                            readln(PbFiArea18, ImpoArea3);
                            if Flag2 then begin
                              ImpoArea3 := ReplaceChars(ImpoArea3, [128..255], 42);
                            end;
                            writeln(FidoArea42, ImpoArea3);           { Finish the output line. }
                          end else begin
                            ImpoArea3 := 'Product information: ';
                            case StarArea12 of
                              0: begin
                                if SetuArea10=187 then begin
                                  ImpoArea3 := ImpoArea3+'PROFESSIONAL';
                                end else begin
                                  ImpoArea3 := ImpoArea3+'SHAREWARE';
                                end;
                              end;
                              1: begin
                                ImpoArea3 := ImpoArea3+'LITE';
                              end;
                              2: begin
                                ImpoArea3 := ImpoArea3+'PLUS';
                              end;
                            end;
                            ImpoArea3 := ImpoArea3+' '+FidoArea15+' '+MenuFmtGetMenuFmt6;
                            writeln(FidoArea42, ImpoArea3);           { Finish the output line. }
                            ImpoArea := true;
                          end;
                          NodeArea8 := ioresult;
                          if NodeArea8<>0 then begin
                            FidoArea18 := true;
                            if NodeArea8=162 then begin
                              TermKeysUpdateTermKeys19('Printer not ready', 1);
                            end else begin
                              TermKeysUpdateTermKeys19(FormatDialogsError(NodeArea8), 1);
                            end;
                          end;
                        end;
                        close(FidoArea42);                            { Release the file handle. }
                        if NodeArea8=0 then begin
                          TermKeysUpdateTermKeys19('Thank you for registering', 1);
                        end;
                      end;
                      close(PbFiArea18);
                      NodeArea8 := ioresult;
                    end else begin
                      TermKeysUpdateTermKeys19('Could not open '+PbFiArea2, 1);
                    end;
                  end;
                end else begin
                  TermKeysUpdateTermKeys19('Error calling external editor', 1);
                end;
                LastKey := 0;                                         { Check the keyboard input. }
              end;
            until (LastKey=27) or (LastKey=301);
          end;
          LastKey := 0;
          CloseWindow;
        end;
      end;
    until (LastKey=27) or ((SessArea10=#5) or (HostArea6<>0));
    CloseWindow;
    LastKey := 0;                                                     { Check the keyboard input. }
  end;


begin
  ScrArea15 := longint(@WinPickUpdateWinPick16);
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), ProtArea17, ProtArea16, 0, 0, char(0), '');
  ProcessWindows(32, 1, 32, 25, ord(DialArea4));
  ProcessWindows(40, 1, 40, 25, 219);
  ProcessWindows(72, 1, 72, 25, ord(DialArea4));
  ProcessWindows(80, 1, 80, 25, 219);
  WriteAt(1, 3, RepeatChar(ord(UserArea10), 31)+'≈ƒƒƒƒƒƒƒ€'+RepeatChar(196, 31)+'≈ƒƒƒƒƒƒƒ€');
  PbFiArea2 := 'Select program...';
  WriteAt(2, 2, PbFiArea2);
  WriteAt(42, 2, PbFiArea2);
  WriteAt(34, 1, 'DATE');
  WriteAt(34, 2, 'REG''D');
  WriteAt(74, 1, 'DATE');
  WriteAt(74, 2, 'REG''D');
  for CallArea4 := 1 to 22 do begin
    if CallArea4 mod 2=0 then begin
      WriteAt(36, CallArea4+1+1, '/');
      WriteAt(76, CallArea4+1+1, '/');
    end;
  end;
  WriteColourAt(2, 4, ProtArea17, 'Terminate PROFESSIONAL');          { Display the text with its screen attribute. }
  WriteColourAt(2, 5, ProtArea16, ' Strathrory Systems Limited');
  WriteColourAt(2, 8, ProtArea17, 'Doorway remote control');
  WriteColourAt(2, 9, ProtArea16, ' Marshall Dudley');
  WriteColourAt(2, 10, ProtArea17, 'cFos ISDN fossil driver');
  WriteColourAt(2, 11, ProtArea16, ' C. Lueders, M. Winkler');
  WriteColourAt(2, 12, ProtArea17, 'SIO  OS/2 serial driver');
  WriteColourAt(2, 13, ProtArea16, ' Raymond L. Gwinn');
  WriteColourAt(2, 14, ProtArea17, 'X00  DOS  fossil driver');
  WriteColourAt(2, 15, ProtArea16, ' Raymond L. Gwinn');
  UserArea76 := ProtArea16;
  if SetuArea10=187 then begin
    { Start the directory search. }
    FindFirst(GetStrUtil14('£üg6ûë@u—∂óR', 70040, -1161949625), 32, PbSeArea408);
    if DosStatus=0 then begin
      UnpackTime(HostArea104, EmsiArea4);
      WriteAt(34, 4, ZeroPad(EmsiArea5, 2));
      WriteAt(37, 4, ZeroPad(EmsiArea4-1900, 2));
    end;
  end;
  Flag := true;
  Value4 := 1;
  if InfoArea=(-1) then begin
    InfoTextSetReset2;
  end;
  repeat
    if Flag then begin
      UserArea12 := 1;
    end else begin
      UserArea12 := 41;
    end;
    ColourRect(ord(UserArea12Ch), Value4 shl 1+1+1, UserArea12+30, Value4 shl 1+1+1, ord(ModeArea38));
    UpdateOpCrt5(ord(UserArea12Ch), Value4 shl 1+1+1);
    LastKey := ScreSaveGetScreSave;                                   { Check the keyboard input. }
    ColourRect(ord(UserArea12Ch), Value4 shl 1+1+1, UserArea12+30, Value4 shl 1+1+1, ord(ProtArea17));
    if LastKey=13 then begin
      if Flag then begin
        case Value4 of
          1: begin
            SetSelect;
          end;
          3: begin
            ReportDialogsList('HOST\DOORWAY.REG', 0);
          end;
          4, 5, 6: begin
            InfoTextUpdateInfoText13;
          end;
        else
          InfoTextUpdateInfoText12;
        end;
      end else if Value4 in [1] then begin
        InfoTextUpdateInfoText12;
      end else begin
        InfoTextUpdateInfoText12;
      end;
    end else if LastKey=328 then begin
      dec(Value4);
    end else if LastKey=336 then begin
      inc(Value4);
    end else if (LastKey=331) or ((LastKey=333) or ((LastKey=9) or (LastKey=271))) then begin
      Flag := not Flag;
    end;
    if Value4<1 then begin
      Value4 := 11;
      Flag := not Flag;
    end else if Value4>11 then begin
      Value4 := 1;
      Flag := not Flag;
    end;
  until (LastKey=27) or ((LastKey=301) or (HostArea6<>0));            { Check the keyboard input. }
  CloseWindow;
  TermEngClearBuffer;
  FlushInBuffer(longint(EngArea8));
  ScrArea15 := longint(@RunTermEng8);
end;

end.
