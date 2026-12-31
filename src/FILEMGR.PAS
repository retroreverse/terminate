{ File manager. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FileMgr;
interface
uses Imports;
procedure RunFileMgr7(Arg2: byte);
procedure ChangeFileMgr(Arg2: byte);
implementation

{ Write "exists" and other text. }
procedure RunFileMgr7(Arg2: byte);
var
  Flag: byte;  { byte for RunFileMgr7 }
  Temp: TByteArray15;  { temp }
  Num: word;
  Num2: word;
  Total: longint;  { total }
  Total2: longint;  { total2 }
  Temp2: TByteArray1;  { temp2 }
  Temp3: TStr12;  { temp3 }
  Temp4: TByteArray1;  { temp4 }
  Temp5: TStr12;  { temp5 }
  Addr: pointer;  { addr }
  Addr2: pointer;  { addr2 }
  Temp6: TByteArray24;  { temp6 }
  Total3: longint;  { total3 }
  Total4: longint;  { total4 }
  Total5: longint;  { total5 }
  Total6: longint;  { total6 }
  Num3: word;
  Num4: word;
  Addr3: pointer;  { addr3 }
  Value: byte;
  Temp7: TByteArray1;  { temp7 }
  Value2: byte;
  Value3: byte;
  Num5: word;
  Num6: word;
  Temp8: TByteArray6;  { temp8 }
  Num7: word;
  Letter: char;  { letter }
  Temp9: TStr26;  { temp9 }
  Letter2: char;  { letter2 }
  Temp10: TByteArray549;  { temp10 }
  Value4: byte;
  Temp11: TStr60;  { temp11 }
  Temp12: TByteArray60;  { temp12 }
  Value5: byte;
  Temp13: TByteArray67;  { temp13 }
  Temp14: TByteArray14 absolute Temp;
  Temp15: TByteArray23 absolute Temp6;
  Value6: byte absolute Temp3;
  Temp16: TByteArray1 absolute Letter2;
  Temp17: TItems11 absolute Value5;
  Value7: byte absolute Temp9;
  Temp18: TFields absolute Temp9;
  Temp19: TFields23 absolute Temp13;
  Temp20: TStr60 absolute Temp11;
  Temp21: TFields24 absolute Temp13;
  Temp22: TItems10 absolute Temp8;
  Temp23: TFields19 absolute Temp8;
  Temp24: TByteArray26 absolute Temp9;

  { Associate a path with Temp29. }
  function FileMgrWriteWrite(Arg12: string): string;
  var
    Temp25: TByteArray256;  { temp25 }
    Num8: word;
    Num9: word;
    Temp26: TStr79;  { copy result }
    ArgView: byte absolute Arg12;
    ArgView2: TByteArray256 absolute Arg12;
    Value8: byte absolute Temp26;
    Temp27: TFields absolute Temp26;
    Temp28: TFields2 absolute Temp26;
    Temp29: text absolute Temp25;  { file used by FileMgrWriteWrite }

  begin
    FileMgrWriteWrite := Arg12;
    Num8 := pos('!@', Arg12);                                         { Locate the text in the string. }
    if Num8<>0 then begin
      delete(Arg12, Num8, 2);
      Num9 := 0;
      while (Num8+Num9<=ArgView) and (ArgView2[Num8+Num9]<>32) do begin
        inc(Num9);
      end;
      Temp26 := copy(Arg12, Num8, Num9);
      if Value8<>0 then begin
        if (Temp27.f<>92) and (Temp28.f<>58) then begin
          Temp26 := StarArea19+Temp26;
          insert(StarArea19, Arg12, Num8);                            { Insert the text at the requested position. }
        end;
        FileMgrWriteWrite := Arg12;
        assign(Temp29, Temp26);
        rewrite(Temp29);
        if ioresult=0 then begin
          Num9 := 0;
          for Num8 := 1 to Num3 do begin
            if PItems(Addr)^[Num8].a then begin
              inc(Num9);
            end;
          end;
          for Num8 := 1 to Num4 do begin
            if PItems2(Addr2)^[Num8].a<>0 then begin
              inc(Num9);
            end;
          end;
          if Num9=0 then begin
            writeln(Temp29, '');                                      { Finish the output line. }
          end else begin
            for Num8 := 1 to Num3 do begin
              if PItems(Addr)^[Num8].a then begin
                writeln(Temp29, ShellDirectory+PFields6(Addr)^.f[Num8].a);
              end;
            end;
            for Num8 := 1 to Num4 do begin
              if PItems2(Addr2)^[Num8].a<>0 then begin
                writeln(Temp29, FileArea43+PFields7(Addr2)^.f[Num8]);
              end;
            end;
          end;
          close(Temp29);                                              { Release the file handle. }
          if ioresult=0 then begin
          end;
        end else begin
          TermKeysUpdateTermKeys19('Could not write to listfile: '+Temp26, 1);
        end;
      end;
    end;
  end;


  { Update FileArea19, FileArea37, FileArea38. }
  procedure FileMgrUpdateFileMgr24;
  var
    Value9: pointer;

  begin
    FileArea19 := FileArea37;
    FileArea37 := FileArea38;
    FileArea38 := FileArea19;
    PbFiArea2 := ShellDirectory;
    ShellDirectory := FileArea43;
    FileArea43 := PbFiArea2;
    PbFiArea2 := FileArea3;
    FileArea3 := FileArea4;
    FileArea4 := PbFiArea2;
    PbFiArea2 := Temp3;
    Temp3 := Temp5;
    Temp5 := PbFiArea2;
    ProtArea4 := FileArea5;
    FileArea5 := FileArea6;
    FileArea6 := ProtArea4;
    ProtArea4 := FileArea7;
    FileArea7 := FileArea8;
    FileArea8 := ProtArea4;
    CallArea5 := Total3;
    Total3 := Total4;
    Total4 := CallArea5;
    CallArea5 := Total5;
    Total5 := Total6;
    Total6 := CallArea5;
    CallArea5 := Num;
    Num := Num2;
    Num2 := CallArea5Word;
    CallArea5 := Total;
    Total := Total2;
    Total2 := CallArea5;
    CallArea4 := Num3;
    Num3 := Num4;
    Num4 := CallArea4;
    if Num4>=Num3 then begin
      CallArea4 := Num4;
    end else begin
      CallArea4 := Num3;
    end;
    Value9 := Addr2;
    Addr2 := Addr;
    Addr := Value9;
    CallArea4 := shortint(FileArea2);
    FileArea2 := char(FileArea);
    FileArea := byte(CallArea4Ch);
    for CallArea4 := 1 to 8 do begin
      Temp14 := CnstArea115View[CallArea4];
      CnstArea115View[CallArea4] := CnstArea116View[CallArea4];
      CnstArea116View[CallArea4] := Temp14;
    end;
  end;


  { Update Temp30, XferArea2, CallArea4 and call TermKeysUpdateTermKeys19. }
  procedure RunFileMgr;
  var
    Temp30: word;  { temp30 }

    { Associate a path with Temp33. }
    procedure FileMgrAssignFileFiles(Arg13: TStr79);
    var
      Temp31: TStr79;  { ApmiApmoGetApmiApmo6 result }
      Temp32: TByteArray256;  { temp32 }
      Temp33: text absolute Temp32;  { file used by FileMgrAssignFileFiles }

    begin
      ApAbsPclSetStatus3(ExtPArea, XferArea, Arg13);
      if (Temp30=0) and ((FidoArea33<>0) and (Num+Num2<=16)) then begin
        { Associate the file with its DOS name. }
        assign(Temp33, AddBackslash(ApmiApmoGetApmiApmo8(Arg13))+'FILES.BBS');
        reset(Temp33);
        Temp30 := ioresult;
        if Temp30<>0 then begin
          assign(Temp33, AddBackslash(ApmiApmoGetApmiApmo8(Arg13))+'DESCRIPT.ION');
          reset(Temp33);
          Temp30 := ioresult;
        end;
        if Temp30=0 then begin
          Temp31 := ApmiApmoGetApmiApmo6(Arg13);
          FidoArea18 := false;
          repeat
            {$I+}readln(Temp33, PbFiArea2); {$I-}
            { Locate the text in the string. }
            if pos(Temp31, UpdateApmiApmo4(PbFiArea2))=1 then begin
              FidoArea18 := true;
              WinPickCopyText(copy(PbFiArea2, 1, ord(ScreenCols)));
            end;
          {$I+}until FidoArea18 or eof(Temp33); {$I-}
          close(Temp33);
          Temp30 := ioresult;
        end;
      end;
    end;


  begin
    Temp30 := 0;
    XferArea2 := (Num+Num2)*60;
    if memavail-XferArea2<40000 then begin                            { Check available heap space. }
      TermKeysUpdateTermKeys19('Not enough memory', 1);
    end else begin
      if XferArea2=0 then begin
        XferArea2 := 79;
      end;
      ApAbsPclSetStatus2(ExtPArea, XferArea, XferArea2);
      if (Num+Num2=0) or not GetDialogs2(XferArea4) then begin
        FileMgrAssignFileFiles(ShellDirectory+PFields6(Addr)^.f[FileArea5].a);
      end else begin
        for CallArea4 := 1 to Num3 do begin
          if PItems(Addr)^[CallArea4].a then begin
            FileMgrAssignFileFiles(ShellDirectory+PFields6(Addr)^.f[CallArea4].a);
          end;
        end;
        for CallArea4 := 1 to Num4 do begin
          if PItems2(Addr2)^[CallArea4].a<>0 then begin
            FileMgrAssignFileFiles(FileArea43+PFields7(Addr2)^.f[CallArea4]);
          end;
        end;
      end;
    end;
  end;


  { Read a block from ImpoArea12. }
  function FileMgrReadBlock(Arg12: string): boolean;

  begin
    FileMgrReadBlock := false;
    assign(ImpoArea12, Arg12);                                        { Associate the file with its DOS name. }
    reset(ImpoArea12, 1);
    if ioresult=0 then begin
      blockread(ImpoArea12, Temp8, 13);
      if ioresult=0 then begin
        close(ImpoArea12);
        NodeArea8 := ioresult;
        Num7 := 1 shl (byte(Value3 and 7)+1);
        if (Num5<10000) and (Num6<10000) then begin
          FileMgrReadBlock := true;
        end;
      end;
    end;
  end;


  { Dispatch on Arg12 and call PadFileMgr. }
  procedure RunFileMgr2(Arg14: integer; Arg15: integer; Arg12: word);
  var
    Value10: byte;
    Temp30: byte;  { temp30 }
    Flag2: TStr3;  { TStr3 for RunFileMgr2 }
    Num10: TStr3;
    Num11: integer;
    Num12: integer;
    Num13: integer;
    Num14: word;
    ArgView3: longint absolute Arg15;

    { Dispatch on Arg12 and call PItems5. }
    procedure PadFileMgr(Arg16: word; Arg13: word);

    begin
      Temp15 := PItems5(Addr)^[Arg16];
      PItems5(Addr)^[Arg16] := PItems5(Addr)^[Arg13];
      PItems5(Addr)^[Arg13] := Temp15;
    end;


  begin
    if ArgView3=65538 then begin
      Num11 := 1;
    end else begin
      Num11 := (Arg15-Arg14) div 2;
    end;
    Arg15 := Arg15-Arg14+1;
    while Num11>0 do begin
      for Num12 := Num11+1 to Arg15 do begin
        Num13 := Num12-Num11;
        while Num13>0 do begin
          Num14 := Num13+Num11;
          case Arg12 of
            1: begin
              if PFields6(Addr)^.f[Num13+Arg14-1].a<=PFields6(Addr)^.f[Num14+word(Arg14)-1].a then begin
                Num13 := 0;
              end else begin
                PadFileMgr(Num13+Arg14-1, Num14+word(Arg14)-1);
                Num13 := Num13-Num11;
              end;
            end;
            2: begin
              Flag2 := '   ';
              Num10 := '   ';
              { Locate the text in the string. }
              Value10 := pos('.', PFields6(Addr)^.f[Num13+Arg14-1].a);
              Temp30 := pos('.', PFields6(Addr)^.f[Num14+word(Arg14)-1].a);
              if Value10<>0 then begin
                Flag2 := PadRight(copy(PFields6(Addr)^.f[Num13+Arg14-1].a, Value10+1, 3), 3);
              end;
              if Temp30<>0 then begin
                Num10 := PadRight(copy(PFields6(Addr)^.f[Num14+word(Arg14)-1].a, Temp30+1, 3), 3);
              end;
              if Flag2+copy(PFields6(Addr)^.f[Num13+Arg14-1].a, 1, Value10-1)<Num10+copy(PFields6(Addr)^.f[Num14+word(
  Arg14)-1].a, 1,
    Temp30-1) then begin
                Num13 := 0;
              end else begin
                PadFileMgr(Num13+Arg14-1, Num14+word(Arg14)-1);
                Num13 := Num13-Num11;
              end;
            end;
            3: begin
              if PFields9(Addr)^.f[Num13+Arg14-1].a>=PFields9(Addr)^.f[Num14+word(Arg14)-1].a then begin
                Num13 := 0;
              end else begin
                PadFileMgr(Num13+Arg14-1, Num14+word(Arg14)-1);
                Num13 := Num13-Num11;
              end;
            end;
            4: begin
              if PFields10(Addr)^.f[Num13+Arg14-1].a>=PFields10(Addr)^.f[Num14+word(Arg14)-1].a then begin
                Num13 := 0;
              end else begin
                PadFileMgr(Num13+Arg14-1, Num14+word(Arg14)-1);
                Num13 := Num13-Num11;
              end;
            end;
          end;
        end;
      end;
      Num11 := Num11 div 2;
    end;
  end;


  { Call RunFileMgr2. }
  procedure ScanFileMgr;

  begin
    PbFiArea := 0;
    while ord(PFields12(Addr)^.f[PbFiArea+1].a) and 16=16 do begin
      inc(PbFiArea);
    end;
    if FileArea37=#3 then begin
      RunFileMgr2(1, PbFiArea, 3);
    end else begin
      RunFileMgr2(1, PbFiArea, 1);
    end;
    if FileArea37<>#5 then begin
      RunFileMgr2(PbFiArea+1, Num3, ord(FileArea37));
    end;
  end;


  { Update UserArea76, UserArea12, PbFiArea2 and call UnpackTime. }
  procedure FileMgrUnpackDate(Arg15: word; Arg12: word);
  var
    Temp30: TByteArray2;  { temp30 }
    Value9: word;
    Flag2: word;  { argument to NumberField }
    Num15: word;
    Num10: word;
    Num11: word;
    Num12: word;
    Num13: word;

  begin
    if ord(PFields12(Addr)^.f[Arg12].a) and 16=16 then begin
      UserArea76 := SetuArea17;
    end else begin
      UserArea76 := UserArea28;
    end;
    if FileArea39 then begin
      UserArea12 := 26;
    end else begin
      UserArea12 := 0;
    end;
    if Num3>0 then begin
      Num13 := pos('.', PFields6(Addr)^.f[Arg12].a);                  { Locate the text in the string. }
      if Num13<>0 then begin
        Num13 := 0;
        PbFiArea2 := copy(PFields6(Addr)^.f[Arg12].a, pos('.', PFields6(Addr)^.f[Arg12].a)+1, 12);
        for Num12 := 1 to Value do begin
          if PbFiArea2=PItems8(Addr3)^[Num12].a then begin
            Num13 := Num12;
            Num12 := Value;
          end;
        end;
      end;
      if Num13<>0 then begin
        ImpoArea3 := 'ú';
      end else begin
        ImpoArea3 := ' ';
      end;
      UnpackTime(PFields9(Addr)^.f[Arg12].a, Num11);                  { Separate the DOS date and time. }
      if PItems(Addr)^[Arg12].a then begin
        PbFiArea2 := FileArea29;
      end else begin
        PbFiArea2 := ' ';
      end;
      PbFiArea2 := PbFiArea2+PadRight(PFields6(Addr)^.f[Arg12].a, 13);
      if FileArea40 then begin
        if ord(PFields12(Addr)^.f[Arg12].a) and 16=16 then begin
          PbFiArea2 := PbFiArea2+'   <DIR>  ';
        end else begin
          PbFiArea2 := PbFiArea2+NumberField(PFields10(Addr)^.f[Arg12].a, 9)+ImpoArea3;
        end;
        WriteAt(UserArea12+29, Arg15+5, PbFiArea2);
        if PItems(Addr)^[Arg12].a then begin
          PutCellAttr(UserArea12+29, Arg15+5, ModeArea37);
        end;
      end else begin
        PbFiArea2 := PbFiArea2+' ';
        if (Num10>=1) and (Num10<=12) then begin
          { Extract the required part of the string. }
          PbFiArea2 := PbFiArea2+NumberField(Num15, 2)+'-'+MonthAbbrevView[Num10]+'-'+copy(LongStr(Num11), 3, 2)+' '+
  NumberField(Flag2, 2)+
    ':'+ZeroPad(Value9, 2);
        end else begin
          PbFiArea2 := PbFiArea2+'               ';
        end;
        if ord(PFields12(Addr)^.f[Arg12].a) and 16=16 then begin
          PbFiArea2 := PbFiArea2+'  <DIR>  ';
        end else begin
          PbFiArea2 := PbFiArea2+NumberField(PFields10(Addr)^.f[Arg12].a, 8)+' ';
        end;
        if ord(PFields12(Addr)^.f[Arg12].a) and 1=1 then begin
          PbFiArea2 := PbFiArea2+'R';
        end else begin
          PbFiArea2 := PbFiArea2+'-';
        end;
        if ord(PFields12(Addr)^.f[Arg12].a) and 2=2 then begin
          PbFiArea2 := PbFiArea2+'H';
        end else begin
          PbFiArea2 := PbFiArea2+'-';
        end;
        if ord(PFields12(Addr)^.f[Arg12].a) and 4=4 then begin
          PbFiArea2 := PbFiArea2+'S';
        end else begin
          PbFiArea2 := PbFiArea2+'-';
        end;
        if ord(PFields12(Addr)^.f[Arg12].a) and 32=32 then begin
          PbFiArea2 := PbFiArea2+'A ';
        end else begin
          PbFiArea2 := PbFiArea2+'- ';
        end;
        if (ord(PFields12(Addr)^.f[Arg12].a) and 16<>16) and (FileArea21=0) then begin
          FileArea21 := 1;
        end;
        PbFiArea2 := PbFiArea2+NumberField(PFields10(Addr)^.f[Arg12].a div FileArea21 div 60, 2)+':'+ZeroPad(PFields10(
  Addr)^.f[Arg12].a div
    FileArea21 mod 60, 2)+ImpoArea3;
        WriteAt(29, Arg15+5, PadRight(PbFiArea2, 50));
        if PItems(Addr)^[Arg12].a then begin
          PutCellAttr(29, Arg15+5, ModeArea37);
        end;
      end;
    end else if FileArea40 then begin
      WriteAt(UserArea12+29, Arg15+5, RepeatChar(32, 24));
    end else begin
      WriteAt(29, Arg15+5, RepeatChar(32, 50));
    end;
  end;


  { Call FileMgrUnpackDate and ColourRect. }
  procedure PositionFileMgr(Arg12: byte);
  var
    Value10: byte;

  begin
    if Arg12=0 then begin
      FileMgrUnpackDate(FileArea7, FileArea5);
    end else begin
      if Num3=0 then begin
        Value10 := 1;
      end else begin
        Value10 := FileArea7Value;
      end;
      if FileArea40 then begin
        if not FileArea39 then begin
          ColourRect(29, Value10+5, 52, Value10+5, ord(ModeArea38));
          UpdateOpCrt5(30, Value10+5);
        end else begin
          ColourRect(55, Value10+5, 78, Value10+5, ord(ModeArea38));
          UpdateOpCrt5(56, Value10+5);
        end;
      end else begin
        ColourRect(29, Value10+5, 78, Value10+5, ord(ModeArea38));
        UpdateOpCrt5(30, Value10+5);
      end;
    end;
  end;


  { Update Total, CallArea4, UserArea76 and call WriteAt. }
  procedure DrawFileMgr;

  begin
    Num := 0;
    Total := 0;
    for CallArea4 := 1 to Num3 do begin
      if PItems(Addr)^[CallArea4].a then begin
        inc(Num);
        inc(Total, PFields10(Addr)^.f[CallArea4].a);
      end;
    end;
    if Arg2=0 then begin
      for CallArea4 := 1 to Num4 do begin
        if PItems2(Addr2)^[CallArea4].a<>0 then begin
          inc(Num);
          inc(Total, PFields10(Addr2)^.f[CallArea4].a);
        end;
      end;
    end;
    UserArea76 := SetuArea17;
    if FileArea47 then begin
      WriteAt(13, 6, StrUtilCopyText3(Num, 14));
      WriteAt(13, 7, StrUtilCopyText3(Total, 14));
      if FileArea21=0 then begin
        FileArea21 := 1;
      end;
      CallArea5 := Total div FileArea21;
      WriteAt(18, 8, PadTermEng(CallArea5));
      WriteAt(22, 14, NumberField(FileArea21, 5));
    end;
    WriteAt(8, 2, PadRight(FileArea3, 12));
    WriteAt(27, 2, PadRight(copy(ShellDirectory, 1, 51), 51));
  end;


  { Update FileArea5, FileArea7 and call FileManaUpdateFileMana. }
  procedure DrawFileMgr3;
  var
    Value10: byte;
    Temp30: TByteArray1;  { temp30 }
    Value9: word;

  begin
    FileManaUpdateFileMana;
    if FileArea5>Num3 then begin
      FileArea5 := Num3;
    end;
    if FileArea5<1 then begin
      FileArea5 := 1;
    end;
    if FileArea7>FileArea5 then begin
      FileArea7 := FileArea5;
    end else if ord(Letter)<FileArea7 then begin
      FileArea7 := ord(Letter);
    end;
    if FileArea7<1 then begin
      FileArea7 := 1;
    end;
    DrawFileMgr;
    if FileArea39 then begin
      Value10 := 26;
    end else begin
      Value10 := 0;
    end;
    for Value9 := 1 to ord(Letter) do begin
      if Num3>=FileArea5-FileArea7+Value9 then begin
        FileMgrUnpackDate(Value9, FileArea5-FileArea7+Value9);
      end else if not FileArea40 then begin
        WindowsUpdateWindows43(char(29), char(Value9+5), char(78), char(Value9+5), SetuArea17, 32);
      end else begin
        WindowsUpdateWindows43(char(Value10+29), char(Value9+5), char(Value10+52), char(Value9+5), SetuArea17, 32);
      end;
    end;
    if not FileArea40 then begin
      { Display the text with its screen attribute. }
      WriteColourAt(30, ord(ScreenRows)-1-1, UserArea26, RepeatChar(196, 48));
      if Value6<>0 then begin
        WriteColourAt(76-Value6, ord(ScreenRows)-1-1, ModeArea37, ' '+Temp3+' ');
      end;
    end;
    PositionFileMgr(1);
  end;


  { Update UserArea76, CallArea4, Letter2 and call WriteAt. }
  procedure DrawFileMgr4;

  begin
    UserArea76 := UserArea28;
    for CallArea4 := 1 to 26 do begin
      if not NumFmtGetNumFmt20(ord(CallArea4Ch)) then begin
        if (SetuArea40=0) or (SetuArea40<>0) and (Temp16[CallArea4]<>0) then begin
          WriteAt(CallArea4 shl 1+22, 1, ' '+chr(CallArea4+64)+' ');
        end;
      end else begin
        WriteAt(CallArea4 shl 1+22, 1, ' '+chr(CallArea4+96)+' ');
      end;
    end;
    for CallArea4 := 1 to 26 do begin
      if Temp16[CallArea4]<>0 then begin
        PutCellAttr(CallArea4 shl 1+23, 1, SetuArea17);
      end;
    end;
    Letter2 := chr(0);
    { Locate the text in the string. }
    if (pos(':', ShellDirectory)=2) and (FileArea41 in ['A'..'Z']) then begin
      PutCellAttr((ord(FileArea41)-65) shl 1+25, 1, ModeArea37);
      Letter2 := FileArea41;
    end;
    if (pos(':', FileArea43)=2) and (FileArea44 in ['A'..'Z']) then begin
      UserArea76 := ModeArea37;
      WriteAt((ord(FileArea44)-65) shl 1+24, 1, 'ú');
      WriteAt((ord(FileArea44)-65) shl 1+26, 1, 'ú');
    end;
  end;


  { Update Total3, Total5, UserArea76 and call WriteAt. }
  procedure DrawFileMgr5;
  var
    Value9: TStr3;
    Value11: byte absolute Value9;
    Temp34: TFields absolute Value9;

  begin
    if not NumFmtGetNumFmt20(ord(Letter2)-64) then begin
      Total3 := FaxTablGetFaxTabl4(ord(Letter2)-64);
      Total5 := FaxTablGetFaxTabl5(ord(Letter2)-64);
      if Total3<>(-1) then begin
        UserArea76 := SetuArea17;
        if Total3<>1 then begin
          WriteAt(13, 4, StrUtilCopyText3(Total3, 14));
        end else begin
          WriteAt(13, 4, '      > 1 Giga');
        end;
        if Total5<>1 then begin
          WriteAt(13, 5, StrUtilCopyText3(Total5, 14));
        end else begin
          WriteAt(13, 5, '      > 1 Giga');
        end;
      end;
    end else begin
      UserArea76 := SetuArea17;
      NumFArea := ord(Letter2)-65;
      SetNumFmt(NumFmtCallDos6, Value11);
      CallArea5 := (word(Temp34.f)+longint(word(Value11))*60)*75*NumFmtCallDos5(0);
      WriteAt(13, 4, ' App.  '+NumberField(CallArea5 div 1000000, 4)+' MB');
      WriteAt(13, 5, '        CD-ROM');
    end;
  end;


  { Update ShellDirectory, Temp30, CallArea4 and call delete. }
  function FileMgrFindFileFiles(Arg12: byte): boolean;
  var
    Temp30: char;  { temp30 }

  begin
    FileMgrFindFileFiles := false;
    if (ShellDirectoryValue>1) and not (FileArea42 in [58, 92]) or (ShellDirectoryValue=0) then begin
      if FileArea41='\' then begin
        delete(ShellDirectory, 1, 1);                                 { Remove characters from the string. }
      end;
      if Letter2<>#0 then begin
        ShellDirectory := Letter2+':\'+ShellDirectory;
      end else begin
        ShellDirectory := copy(StarArea18, 1, 3)+ShellDirectory;
      end;
    end else if (ShellDirectoryValue=2) and (FileArea42=58) then begin
      ShellDirectory := ShellDirectory+'\';
    end;
    ShellDirectory := FExpand(ShellDirectory);
    if ChangeFaxTabl(ShellDirectory) then begin
    end;
    Temp30 := chr(0);
    for CallArea4 := 1 to 10 do begin
      if Temp17[CallArea4]=ShellDirectory then begin
        Temp30 := CallArea4Ch;
        break;
      end;
    end;
    if Temp30=#0 then begin
      for CallArea4 := 10 downto 2 do begin
        Temp17[CallArea4] := Temp17[CallArea4-1];
      end;
      Temp11 := ShellDirectory;
    end;
    UserArea76 := UserArea28;
    WriteAt(45, 3, ' Reading/Sorting ');
    for CallArea4 := 1 to 1024 do begin
      fillchar(PItems(Addr)^[CallArea4].a, 23, 0);                    { Initialise the work area. }
    end;
    Num3 := 0;
    FindFirst(ShellDirectory+'*.*', 8, PbSeArea408);
    if DosStatus=0 then begin
      Temp3 := TrimChars(FileArea51, [46]);
    end else begin
      Value6 := 0;
    end;
    FindFirst(ShellDirectory+'*.*', 55, PbSeArea408);
    if (DosStatus=0) or (DosStatus=18) then begin                     { Check the DOS return code. }
      while (DosStatus=0) and (Num3<1024) do begin
        if (FileArea52<>46) and (ord(FileArea50) and 16=16) then begin
          inc(Num3);
          PFields12(Addr)^.f[Num3].a := FileArea50;
          PFields9(Addr)^.f[Num3].a := HostArea104;
          PFields10(Addr)^.f[Num3].a := NodeArea16;
          PFields6(Addr)^.f[Num3].a := FileArea51;
        end;
        FindNext(PbSeArea408);
      end;
      FindFirst(ShellDirectory+FileArea3, 39, PbSeArea408);           { Start the directory search. }
      while (DosStatus=0) and (Num3<1024) do begin
        inc(Num3);
        PFields12(Addr)^.f[Num3].a := FileArea50;
        PFields9(Addr)^.f[Num3].a := HostArea104;
        PFields10(Addr)^.f[Num3].a := NodeArea16;
        PFields6(Addr)^.f[Num3].a := FileArea51;
        FindNext(PbSeArea408);
      end;
      if Num3=1024 then begin
        TermKeysUpdateTermKeys19('Maximum '+LongStr(1024)+' files was reached', 1);
      end;
      ScanFileMgr;
      WriteColourAt(45, 3, UserArea26, RepeatChar(196, 17));          { Display the text with its screen attribute. }
      if Arg12<>0 then begin
        DrawFileMgr4;
        DrawFileMgr5;
        DrawFileMgr3;
      end;
      FileMgrFindFileFiles := true;
    end else if DosStatus<>18 then begin
      TermKeysUpdateTermKeys19(FormatDialogsError(DosStatus), 1);
    end;
  end;


  { Update ShellDirectory and call DrawFileMgr4. }
  procedure SetFileMgr(Arg12: byte);

  begin
    if not FileMgrFindFileFiles(Arg12) then begin
      ShellDirectory := AddBackslash(FileArea17);
      if not FileMgrFindFileFiles(Arg12) then begin
      end;
    end;
    DrawFileMgr4;
  end;


  { Fill the buffer at Num12. }
  procedure RunFileMgr8;
  var
    Value10: byte;
    Temp30: byte;  { temp30 }
    Value12: byte;
    Value9: byte;
    Value13: byte;
    Flag2: boolean;  { boolean for RunFileMgr8 }
    Num15: word;
    Num10: word;
    Num11: word;
    Num12: word;
    Temp35: TByteArray1;  { temp35 }
    Temp36: TStr12;  { temp36 }
    Temp37: TStr79;  { temp37 }
    Value14: byte absolute Temp36;
    Temp38: TByteArray13 absolute Temp36;
    Temp39: TByteArray8 absolute Num12;

    { Fill the buffer at Num12. }
    procedure DrawFileMgr6;

    begin
      { Display the text with its screen attribute. }
      WriteColourAt(Value10, ord(ScreenRows)-1-1, UserArea26, RepeatChar(196, 23));
    end;


  begin
    if FileArea40 and FileArea39 then begin
      Value10 := 56;
    end else begin
      Value10 := 30;
    end;
    Value9 := 0;
    Temp36 := PFields6(Addr)^.f[FileArea5].a;
    if Value14<>12 then begin
      DrawFileMgr6;
    end else begin
      if RunStrUtil2(Temp36, '*.?LO') or (RunStrUtil2(Temp36, '*.?UT') or (RunStrUtil2(Temp36, '*.PNT') or (RunStrUtil2(
  Temp36,
    '*.REQ') or RunStrUtil2(Temp36, '*.RSP')))) then begin
        Value9 := 1;
      end;
      Value12 := 0;
      if Value9=0 then begin
        if not (Temp38[Value14] in FileArea9) then begin
          DrawFileMgr6;
          exit;
        end;
        Temp37 := copy(Temp36, Value14-1-1, 2);                       { Extract the required part of the string. }
        for Temp30 := 0 to 6 do begin
          if Temp37=UpdateApmiApmo4(copy(WeekdayNamesView[Temp30], 1, 2)) then begin
            Value9 := 1;
            Value12 := 1;
            Temp30 := 6;
          end;
        end;
      end;
      if Value9=0 then begin
        DrawFileMgr6;
      end else begin
        for Temp30 := 1 to 8 do begin
          if not (Temp38[Temp30] in FileArea9) then begin
            DrawFileMgr6;
            exit;
          end;
        end;
        fillchar(Num12, 8, 0);                                        { Initialise the work area. }
        Flag2 := pos('.PNT', ShellDirectory)<>0;
        Temp30 := pos('.', ShellDirectory);
        if (Temp30<>0) and ((ShellDirectoryView[Temp30+1] in FileArea9) and ((ShellDirectoryView[Temp30+1+1] in
  FileArea9) and (ShellDirectoryView[Temp30+3]
    in FileArea9))) then begin
          Value13 := 0;
          Num12 := UppercaseVideHelp(copy(ShellDirectory, Temp30+1, 3));
        end else begin
          Value13 := 1;
          Num12 := NodeArea12;
        end;
        if Flag2 then begin
          Temp37 := StripBackslash(ShellDirectory);
          { Extract the required part of the string. }
          Num11 := UppercaseVideHelp(copy(Temp37, GetStrUtil12('\', Temp37)+1, 4));
          Num10 := UppercaseVideHelp(copy(Temp37, GetStrUtil12('\', Temp37)+5, 4));
          Num15 := UppercaseVideHelp(copy(Temp36, 1, 8));
          if Num15>32000 then begin
            Num15 := 65536-Num15;
          end;
        end else begin
          if Value12<>0 then begin
            Temp37 := Temp36;
            Temp36 := VideHelpGetVideHelp2(PbSeArea358+(65536-UppercaseVideHelp(copy(Temp37, 1, 4))))+
  VideHelpGetVideHelp2(FileArea35+(65536-UppercaseVideHelp(copy(Temp37,
    5, 4))));
          end;
          Num11 := UppercaseVideHelp(copy(Temp36, 1, 4));             { Extract the required part of the string. }
          Num10 := UppercaseVideHelp(copy(Temp36, 5, 4));
        end;
        WriteColourAt(Value10, ord(ScreenRows)-1-1, SetuArea17, ' '+PadRight(copy(TermKeysGetTermKeys9(Temp39), 1, 22),
  22));
      end;
    end;
  end;


  { Call FileMgrUnpackDate and PositionFileMgr. }
  procedure RunFileMgr3;

  begin
    if FileArea7>1 then begin
      FileMgrUnpackDate(FileArea7, FileArea5);
      dec(FileArea7);
      dec(FileArea5);
      PositionFileMgr(1);
    end else if FileArea5>1 then begin
      FileMgrUnpackDate(FileArea7, FileArea5);
      if FileArea40 then begin
        if not FileArea39 then begin
          DispatchWindows(2, 29, 6, 52, ord(Letter)+5, 1, ord(UserArea28));
        end else begin
          DispatchWindows(2, 55, 6, 78, ord(Letter)+5, 1, ord(UserArea28));
        end;
      end else begin
        DispatchWindows(2, 29, 6, 78, ord(Letter)+5, 1, ord(UserArea28));
      end;
      dec(FileArea5);
      FileMgrUnpackDate(FileArea7, FileArea5);
      PositionFileMgr(1);
    end;
  end;


  { Call FileMgrUnpackDate and PositionFileMgr. }
  procedure RunFileMgr4;

  begin
    if FileArea5<Num3 then begin
      if ord(Letter)>FileArea7 then begin
        FileMgrUnpackDate(FileArea7, FileArea5);
        inc(FileArea7);
        inc(FileArea5);
        PositionFileMgr(1);
      end else begin
        FileMgrUnpackDate(FileArea7, FileArea5);
        if FileArea40 then begin
          if not FileArea39 then begin
            DispatchWindows(1, 29, 6, 52, ord(Letter)+5, 1, ord(UserArea28));
          end else begin
            DispatchWindows(1, 55, 6, 78, ord(Letter)+5, 1, ord(UserArea28));
          end;
        end else begin
          DispatchWindows(1, 29, 6, 78, ord(Letter)+5, 1, ord(UserArea28));
        end;
        inc(FileArea5);
        FileMgrUnpackDate(FileArea7, FileArea5);
        PositionFileMgr(1);
      end;
    end;
  end;


  { Associate a path with ImpoArea12. }
  procedure FileMgrSetFileMgr(Arg12: word);
  var
    Temp30: TByteArray2;  { temp30 }

  begin
    { Associate the file with its DOS name. }
    assign(ImpoArea12, ShellDirectory+PFields6(Addr)^.f[Arg12].a);
    erase(ImpoArea12);
    if ioresult<>0 then begin
      TermKeysUpdateTermKeys19('Could not delete: '+PFields6(Addr)^.f[Arg12].a, 1);
    end;
    if FileArea5>Num3 then begin
      FileArea5 := Num3;
    end;
    if FileArea7>Num3 then begin
      FileArea7 := Num3;
    end;
    if FileArea7=0 then begin
      FileArea7 := 1;
    end;
    if FileArea5=0 then begin
      FileArea5 := 1;
    end;
  end;


  { Update PbFiArea2, NodeArea8 and call PItems8. }
  procedure FileMgrAllocBuffer;

  begin
    Value := 0;
    if TermKeysSetReset3('TERMINAT.EXT') then begin
      {$I+}while not eof(PbFiArea18) and (Value<100) do begin{$I-}
        {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
        if (PbFiArea2Ch<>#0) and ((HostArea11<>'%') and (DgroArea315=58)) then begin
          inc(Value);
          { Extract the required part of the string. }
          PItems8(Addr3)^[Value].a := UpdateApmiApmo4(TrimRight(copy(PbFiArea2, 1, 3)));
          PFields15(Addr3)^.f[Value].a := StrUtilCopyText6(PbFiArea2, 5);
          PbFiArea2 := WordAt(PFields15(Addr3)^.f[Value].a, 1);
          if (PbFiArea2Ch<>#0) and ((HostArea11<>'\') and ((ImpoArea2<>':') and (pos('\', PbFiArea2)<>0))) then begin
            PFields15(Addr3)^.f[Value].a := StarArea19+PFields15(Addr3)^.f[Value].a;
          end;
        end;
      end;
      close(PbFiArea18);
      NodeArea8 := ioresult;
    end;
  end;


  { Update UserArea76, CallArea4 and call WriteAt. }
  procedure DrawFileMgrName;

  begin
    UserArea76 := UserArea26;
    if FileArea40 then begin
      WriteAt(28, 5, 'Ã´ Ã'+RepeatChar(196, 21)+'ÂÂ'+RepeatChar(196, 21)+'´ Ã´');
      for CallArea4 := 6 to ord(ScreenRows)-3 do begin                { Allow for the current screen height. }
        WriteAt(53, ord(CallArea4Ch), '³³');
      end;
      WriteAt(30, ord(ScreenRows)-1-1, RepeatChar(196, 48));
      WriteAt(53, ord(ScreenRows)-1-1, 'ÁÁ');
      PutCellAttr(30, 5, SetuArea17);
      PutCellAttr(77, 5, SetuArea17);
      WriteColourAt(30, 4, UserArea28, 'Name              Size    Name              Size');
    end else begin
      WriteAt(28, 5, 'Ã'+RepeatChar(196, 50)+'´');
      WriteAt(76, 5, '´ Ã');
      WriteAt(53, ord(ScreenRows)-1-1, 'ÄÄ');
      { Display the text with its screen attribute. }
      WriteColourAt(30, 4, UserArea28, 'Name          Date      Time     Size Attr  -=> ');
    end;
    FileManaUpdateFileMana;
  end;


  { Call FileMgrUpdateFileMgr24 and SetFileMgr. }
  procedure SetFileMgr2;

  begin
    if FileArea40 then begin
      FileArea39 := not FileArea39;
      FileMgrUpdateFileMgr24;
      SetFileMgr(1);
      PositionFileMgr(0);
      FileArea39 := not FileArea39;
      FileMgrUpdateFileMgr24;
      SetFileMgr(1);
    end else begin
      FileMgrUpdateFileMgr24;
      SetFileMgr(0);
      FileMgrUpdateFileMgr24;
      SetFileMgr(1);
    end;
  end;


  { Update Arg12, Temp40, Temp41. }
  function PadFileMgr2(Arg12: string): byte;
  var
    Value15: byte;
    Value16: byte;
    Temp40: TStr3;  { PadRight result }
    Temp41: TStr3;  { temp41 }
    Temp42: TByteArray4 absolute Temp40;
    Temp43: TByteArray4 absolute Temp41;

  begin
    PadFileMgr2 := 0;
    Arg12 := Arg12+'  ';
    Arg12 := copy(Arg12, 1, 3);                                       { Extract the required part of the string. }
    for Value15 := 1 to Value do begin
      Temp40 := PadRight(PItems8(Addr3)^[Value15].a, 3);
      Temp41 := Arg12;
      for Value16 := 1 to 3 do begin
        if Temp42[Value16]=63 then begin
          Temp43[Value16] := 63;
        end;
      end;
      if Temp41=Temp40 then begin
        PadFileMgr2 := Value15;
        exit;
      end;
    end;
  end;


  { Update FileArea10, CallArea4, InfoArea4 and call RunWinPick3. }
  procedure FileMgrUpdateFileMgr25;

    { Update UserArea12, FileArea5, FileArea10 and call DrawFileMgr3. }
    procedure ScanFileMgr2;

    begin
      UserArea12 := FileArea5+1;
      while (PFields16(Addr)^.f[UserArea12].a<>InfoArea4) and (UserArea12<=Num3) do begin
        inc(UserArea12);
      end;
      if UserArea12>Num3 then begin
        UserArea12 := 1;
        while (PFields16(Addr)^.f[UserArea12].a<>InfoArea4) and (UserArea12<=Num3) do begin
          inc(UserArea12);
        end;
      end;
      if Num3+1<>UserArea12 then begin
        FileArea5 := UserArea12;
        DrawFileMgr3;
      end else if ExtPArea26<>0 then begin
        RunTermEng4;
      end;
    end;


  begin
    if (LastKey=293) and GetWinPick4 then begin                       { Check the keyboard input. }
      RunWinPick3;
      FileArea10 := 0;
    end else begin
      for CallArea4 := 1 to 26 do begin
        if LetterScansView[CallArea4]=LastKey-256 then begin
          InfoArea4 := char(CallArea4+64);
          ScanFileMgr2;
          CallArea4 := 27;
          LastKey := 0;
          exit;
        end;
      end;
      if (LastKey>=376) and (LastKey<=385) then begin                 { Check the keyboard input. }
        if LastKey=385 then begin
          LastKey := 375;
        end;
        InfoArea4 := char(LastKey-327);
        ScanFileMgr2;
        LastKey := 0;
        exit;
      end;
    end;
  end;


  { Call FileMgrUpdateFileMgr24 and DrawFileMgr3. }
  procedure FileMgrUpdateFileMgr26;

  begin
    if FileArea40 then begin
      FileMgrUpdateFileMgr24;
      FileArea39 := not FileArea39;
      DrawFileMgr3;
      PositionFileMgr(0);
      FileMgrUpdateFileMgr24;
      FileArea39 := not FileArea39;
    end;
    DrawFileMgr3;
  end;


  { Call WinPickUpdateWinPick17 and OpenWindow. }
  procedure FileMgrUpdateFileMgr27;
  var
    Value10: byte;

  begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-38, 5, char(CentreCol+39), char(16), ProtArea10, ProtArea10, 3, 1, NodeArea11,
  ' Favourite paths ');
    for Value10 := 1 to 10 do begin
      WriteColourAt(2, Value10, NodeArea11, copy(NumberField(word(Value10), 2), 2, 1));
      WriteAt(5, Value10, Temp17[Value10]);
    end;
    SetMouseWindow(FileArea11+4, FileArea12+6, FileArea13+4, ord(FileArea14)+15);
    UpdateMouseDrv(1, 1);
    if WinPArea8<>0 then begin
      MouseDrvUpdateMouseDrv16;
    end;
    while not GetMouseDrv3 and not GetScreSave do begin
      ScrArea15;
      TaskEnvUpdateTaskEnv5;
    end;
    if GetScreSave then begin
      LastKey := GetWinPick10(ScreSaveGetScreSave);                   { Check the keyboard input. }
    end else if GetMouseDrv then begin
      LastKey := GetMouseDrv2;
    end;
    if LastKey=60928 then begin
      LastKey := 0;
    end else if LastKey=61184 then begin
      LastKey := ord(FileArea28)+48;
    end;
    if WinPArea8<>0 then begin
      MouseDrvUpdateMouseDrv17;
    end;
    if (LastKey<48) or (LastKey>57) then begin                        { Check the keyboard input. }
      LastKey := 0;
    end;
    CloseWindow;
    WinPickUpdateWinPick18;
    WinPickUpdateWinPick19;
  end;


  { Write "exists" and other text. }
  procedure FileMgrSetClose;

  begin
    PositionFileMgr(0);
    FileArea39 := not FileArea39;
    FileMgrUpdateFileMgr24;
    DrawFileMgrName;
    UpdateFileMana;
    DrawFileMgr4;
    DrawFileMgr5;
    if FileArea40 then begin
      DrawFileMgr;
      if FileArea41 in ['A'..'B'] then begin
        SetFileMgr(1);
      end else begin
        PositionFileMgr(1);
      end;
    end else if FileArea41 in ['A'..'B'] then begin
      SetFileMgr(1);
    end else begin
      DrawFileMgr3;
    end;
    ChangeFaxTabl(ShellDirectory);
  end;


begin
  Flag := 0;
  Num := 0;
  Total := 0;
  Total3 := 0;
  Total5 := 0;
  Num3 := 0;
  Num2 := 0;
  Total2 := 0;
  Total4 := 0;
  Total6 := 0;
  Num4 := 0;
  LastKey := 0;                                                       { Check the keyboard input. }
  if maxavail>63488 then begin
    getmem(Addr, 23552);
    getmem(Addr2, 23552);
  end else begin
    TermKeysUpdateTermKeys19('Need more memory for filemanager', 1);
    exit;
  end;
  FileManaUpdateFile(Arg2);
  DrawFileMgrName;
  Letter := char(ord(ScreenRows)-8);                                  { Allow for the current screen height. }
  FileArea21 := FileArea46;
  getmem(Addr3, 6500);
  FileMgrAllocBuffer;
  if StarArea26<>0 then begin
    ShellDirectory := AddBackslash(FileArea17);
  end;
  if Arg2=0 then begin
    if FileArea39 then begin
      FileMgrUpdateFileMgr24;
    end;
    FileArea39 := false;
    if SetuArea88=0 then begin
      ShellDirectory := AddBackslash(FileArea17);
    end else if (FileArea31<>92) and (FileArea32<>58) then begin
      ShellDirectory := StarArea19+SetuArea88View;
    end else begin
      ShellDirectory := SetuArea88View;
    end;
  end;
  fillchar(Value7, 26, 0);                                            { Initialise the work area. }
  Value7 := 1;
  Temp18.f := 1;
  SetFileMgr2;
  for CallArea5 := 3 to 26 do begin
    CallArea6 := longint(1) shl CallArea5;
    if PbSeArea59 and CallArea6<>0 then begin
      if FaxTablGetFaxTabl4(CallArea5Value)<>(-1) then begin
        Temp16[CallArea5Word] := 1;
      end else begin
        Temp16[CallArea5Word] := 0;
      end;
    end;
  end;
  DrawFileMgr4;
  assign(Temp19, StarArea18+'FAV');                                   { Associate the file with its DOS name. }
  reset(Temp19, 610);
  if ioresult=0 then begin
    read(Temp21, Temp20);
    if ioresult=0 then begin
    end;
    {$I+}close(Temp19); {$I-}
  end else begin
    fillchar(Temp11, 610, 0);
  end;
  repeat
    SetHelpTopic('FILEMANA.HLP', '');                                 { Select help for this screen. }
    if SetuArea40<>0 then begin
      WriteColourAt(30, ord(ScreenRows)-1-1, ModeArea37, 'Q = Quiet');
    end else begin
      RunFileMgr8;
    end;
    StartClock(6);
    SetuArea8 := 1;
    if WinPArea8<>0 then begin
      MouseDrvUpdateMouseDrv16;
    end;
    LastKey := 0;                                                     { Check the keyboard input. }
    repeat
      if (ExtPArea26<>0) and (WinPickGetWinPick20 and WinPickGetWinPick21) or (ExtPArea26=0) and GetWinPick4 then begin
        FileMgrUpdateFileMgr27;
      end;
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;
      end else if GetMouseDrv then begin
        LastKey := GetMouseDrv2;
      end;
      if LastKey=60672 then begin                                     { Check the keyboard input. }
        FileMgrUpdateFileMgr27;
      end;
      TaskEnvUpdateTaskEnv5;
    until LastKey<>0;
    if WinPArea8<>0 then begin
      MouseDrvUpdateMouseDrv17;
    end;
    if LastKey=60928 then begin
      if FileArea28<=#3 then begin
        LastKey := 331;                                               { Check the keyboard input. }
      end else begin
        LastKey := 27;
      end;
    end else if LastKey=61184 then begin
      if FileArea28=#2 then begin
        if (FileArea27>=#24) and (FileArea27<='M') then begin
          LastKey := (ord(FileArea27)-24) shr 1;
          FileArea15 := 1;
        end;
      end else if FileArea28=#3 then begin
        if FileArea27<=#21 then begin
          LastKey := 75;                                              { Check the keyboard input. }
        end else begin
          LastKey := 80;
        end;
      end else if (FileArea28>=#7) and ((ord(FileArea28)<=ord(ScreenRows)-1-1) and (FileArea27>=#29)) then begin
        if FileArea40 and ((FileArea27<='4') and FileArea39 or (FileArea27>='6') and not FileArea39) then begin
          FileMgrSetClose;
        end;
        PositionFileMgr(0);
        dec(FileArea28, 6);
        if (ord(FileArea28)<=Num3) and (FileArea28<=Letter) then begin
          if ord(FileArea28)<FileArea7 then begin
            dec(FileArea5, FileArea7-ord(FileArea28));
            dec(FileArea7, FileArea7-ord(FileArea28));
          end else if ord(FileArea28)>FileArea7 then begin
            inc(FileArea5, ord(FileArea28)-FileArea7);
            inc(FileArea7, ord(FileArea28)-FileArea7);
          end;
          if ord(PFields12(Addr)^.f[FileArea5].a) and 16=16 then begin
            LastKey := 333;                                           { Check the keyboard input. }
          end else begin
            if Arg2=1 then begin
              LastKey := 32;
            end else begin
              LastKey := 13;
            end;
            Flag := 1;
          end;
        end;
      end else if FileArea28=#11 then begin
        LastKey := 78;                                                { Check the keyboard input. }
      end else if FileArea28=#12 then begin
        case FileArea27 of
          #3: begin
            LastKey := 331;
          end;
          #4: begin
            LastKey := 333;
          end;
          #5: begin
            LastKey := 46;                                            { Check the keyboard input. }
          end;
          #6: begin
            LastKey := 92;
          end;
        end;
      end else if FileArea28=#13 then begin
        case FileArea27 of
          #3: begin
            LastKey := 43;
          end;
          #4: begin
            LastKey := 45;                                            { Check the keyboard input. }
          end;
          #5: begin
            LastKey := 42;
          end;
        else
          LastKey := 32;
        end;
      end else if FileArea28=#14 then begin
        LastKey := 9;
      end else if FileArea28=#15 then begin
        LastKey := 84;                                                { Check the keyboard input. }
      end else if FileArea28=#16 then begin
        LastKey := 83;
      end else if FileArea28=#17 then begin
        if ScreenRows>='"' then begin
          LastKey := 67;
        end else if FileArea27<=#15 then begin
          LastKey := 67;
        end else begin
          LastKey := 90;
        end;
      end else if FileArea28=#18 then begin
        if ScreenRows>='"' then begin                                 { Allow for the current screen height. }
          LastKey := 77;
        end else if FileArea27<=#15 then begin
          LastKey := 77;
        end else begin
          LastKey := 86;
        end;
      end else if FileArea28=#19 then begin
        if ScreenRows>='"' then begin
          LastKey := 82;
        end else if FileArea27<=#15 then begin
          LastKey := 82;                                              { Check the keyboard input. }
        end else begin
          LastKey := 69;
        end;
      end else if FileArea28=#20 then begin
        if ScreenRows>='"' then begin
          LastKey := 68;
        end else if FileArea27<=#15 then begin
          LastKey := 68;
        end else begin
          LastKey := 70;                                              { Check the keyboard input. }
        end;
      end else if FileArea28=#21 then begin
        if ScreenRows>='"' then begin
          LastKey := 65;
        end else if FileArea27<=#15 then begin
          LastKey := 65;
        end else begin
          LastKey := 87;
        end;
      end else if FileArea28=#22 then begin
        if ScreenRows>='"' then begin                                 { Allow for the current screen height. }
          LastKey := 74;
        end else if FileArea27<=#15 then begin
          LastKey := 74;
        end else begin
          LastKey := 73;
        end;
      end else if FileArea28=#23 then begin
        if ScreenRows>='"' then begin
          LastKey := 85;
        end else if FileArea27<=#15 then begin
          LastKey := 85;                                              { Check the keyboard input. }
        end else begin
          LastKey := 88;
        end;
      end else if FileArea28=#24 then begin
        if ScreenRows>='"' then begin
          LastKey := 80;
        end else if FileArea27<=#15 then begin
          LastKey := 80;
        end else begin
          LastKey := 79;                                              { Check the keyboard input. }
        end;
      end else if (ScreenRows>'"') and ((FileArea28>=#25) and (FileArea28<=' ')) then begin
        case FileArea28 of
          #25: begin
            LastKey := 90;
          end;
          #26: begin
            LastKey := 86;
          end;
          #27: begin
            LastKey := 69;                                            { Check the keyboard input. }
          end;
          #28: begin
            LastKey := 70;
          end;
          #29: begin
            LastKey := 87;
          end;
          #30: begin
            LastKey := 73;
          end;
          #31: begin
            LastKey := 88;                                            { Check the keyboard input. }
          end;
          #32: begin
            LastKey := 79;
          end;
        end;
      end else if FileArea28=ScreenRows then begin
        LastKey := word(ord(FileArea27)-1) div 8+1+314;
      end;
    end;
    if (LastKey>=48) and (LastKey<=57) then begin                     { Check the keyboard input. }
      if LastKey=48 then begin
        inc(LastKey, 10);
      end;
      ShellDirectory := Temp17[LastKey-48];
      FileArea := 0;
      FileArea5 := 1;
      FileArea7 := 1;
      SetFileMgr(1);
      LastKey := 0;
    end else if (LastKey>=1) and ((LastKey<=26) and WinPickGetWinPick19) then begin
      FileArea15 := 0;
      getdir(ord(LastKeyCh), ShellDirectory);                         { Save the current directory. }
      ShellDirectory := AddBackslash(ShellDirectory);
      FileArea := 0;
      FileArea5 := 1;
      FileArea7 := 1;
      SetFileMgr(1);
      LastKey := 0;
    end else if (Arg2=0) and ((LastKey=13) and (ord(PFields12(Addr)^.f[FileArea5].a) and 16=16)) then begin
      CallArea4 := 0;
      for UserArea12 := 1 to Num3 do begin
        if PItems(Addr)^[UserArea12].a then begin
          inc(CallArea4);
        end;
      end;
      if CallArea4=0 then begin
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    end else if (Arg2=2) and (LastKey=13) then begin
      if ord(PFields12(Addr)^.f[FileArea5].a) and 16=16 then begin
        LastKey := 0;
      end;
    end else if (Value>0) and not (Arg2 in [0, 2]) and (LastKey=13) and (ord(PFields12(Addr)^.f[FileArea5].a) and 16<>16)
  then begin
      CallArea4 := pos('.', PFields6(Addr)^.f[FileArea5].a);
      if CallArea4<>0 then begin
        PbFiArea2 := copy(PFields6(Addr)^.f[FileArea5].a, CallArea4+1, 3);
        UserArea12 := PadFileMgr2(PbFiArea2);
        if UserArea12<>0 then begin
          PbFiArea2 := PFields15(Addr3)^.f[UserArea12].a;
          { Locate the text in the string. }
          if pos('@LIST', UpdateApmiApmo4(PbFiArea2))<>0 then begin
            FileViewGetFileView3(ShellDirectory+PFields6(Addr)^.f[FileArea5].a, 0, false, 0);
          end else if pos('@PKTVIEW', UpdateApmiApmo4(PbFiArea2))<>0 then begin
            PktViewUpdatePktView2(ShellDirectory+PFields6(Addr)^.f[FileArea5].a);
          end else begin
            FileArea54 := PFields7(Addr2)^.f[FileArea6];
            FileArea55 := PFields6(Addr)^.f[FileArea5].a;
            NodeArea18 := StripBackslash(FileArea43);
            NodeArea20 := StripBackslash(ShellDirectory);
            FileArea16 := ShellDirectory+PFields6(Addr)^.f[FileArea5].a;
            ChangeFaxTabl(ShellDirectory);
            if RunExternalProgram('', FileMgrWriteWrite(PFields15(Addr3)^.f[UserArea12].a), 0, 0, 0) then begin
            end;
            getdir(0, ShellDirectory);                                { Save the current directory. }
            ShellDirectory := AddBackslash(ShellDirectory);
            SetFileMgr2;
          end;
        end;
      end;
    end else if (LastKey<>27) and (LastKey<>13) then begin
      if (Num3>0) and (LastKey>256) then begin
        FileMgrUpdateFileMgr25;
      end;
      case LastKey of                                                 { Check the keyboard input. }
        81, 113: begin
          if SetuArea40<>0 then begin
            FileArea47 := not FileArea47;
            if FileArea47 then begin
              FileManaUpdateFile2(Arg2);
            end else begin
              ProcessWindows(1, 6, 27, 8, 32);
              ProcessWindows(1, 10, 27, 23, 32);
            end;
            DrawFileMgr;
          end;
        end;
        328: begin
          RunFileMgr3;
        end;
        336: begin
          RunFileMgr4;
        end;
        329: begin
          if FileArea5>1 then begin
            dec(FileArea5, ord(Letter));
            if FileArea5<1 then begin
              FileArea5 := 1;
            end;
            FileArea7 := 1;
            DrawFileMgr3;
          end;
        end;
        337: begin
          if FileArea5<Num3 then begin
            inc(FileArea5, ord(Letter));
            if FileArea5>Num3 then begin
              FileArea5 := Num3;
            end;
            if ord(Letter)<Num3 then begin
              FileArea7 := ord(Letter);
            end else begin
              FileArea7 := Num3;
            end;
            DrawFileMgr3;
          end;
        end;
        327: begin
          if FileArea5>1 then begin
            FileArea5 := 1;
            FileArea7 := 1;
            DrawFileMgr3;
          end;
        end;
        335: begin
          if FileArea5<Num3 then begin
            if ord(Letter)<Num3 then begin
              FileArea7 := ord(Letter);
            end else begin
              FileArea7 := Num3;
            end;
            FileArea5 := Num3;
            DrawFileMgr3;
          end;
        end;
        331: begin
          if (ShellDirectoryValue>3) or (ShellDirectoryValue<>0) and (FileArea42<>58) then begin
            CallArea4 := ShellDirectoryValue-1;
            while (CallArea4>1) and not (ShellDirectoryView[CallArea4-1] in [58, 92]) do begin
              dec(CallArea4);
            end;
            { Extract the required part of the string. }
            PbFiArea2 := StripBackslash(copy(ShellDirectory, CallArea4, 255));
            delete(ShellDirectory, CallArea4, 255);
            ShellDirectory := AddBackslash(ShellDirectory);
            FileArea5 := 1;
            FileArea7 := 1;
            SetFileMgr(0);
            for CallArea4 := 1 to Num3 do begin
              if PFields6(Addr)^.f[CallArea4].a=PbFiArea2 then begin
                FileArea5 := CallArea4;
                for CallArea4 := 1 to 8 do begin
                  if CnstArea117View[CallArea4].a=PbFiArea2 then begin
                    FileArea7 := CnstArea116View2[CallArea4].a;
                    CnstArea117View2[CallArea4].a := 0;
                  end;
                end;
                CallArea4 := Num3;
              end;
            end;
            DrawFileMgr3;
          end;
        end;
        333: begin
          if ord(PFields12(Addr)^.f[FileArea5].a) and 16=16 then begin
            ShellDirectory := ShellDirectory+PFields6(Addr)^.f[FileArea5].a+'\';
            inc(FileArea);
            if FileArea>8 then begin
              FileArea := 1;
            end;
            CnstArea117View[FileArea].a := PFields6(Addr)^.f[FileArea5].a;
            CnstArea116View2[FileArea].a := FileArea7Value;
            FileArea5 := 1;
            FileArea7 := 1;
            SetFileMgr(1);
          end;
        end;
        92: begin
          FileArea := 0;
          ShellDirectory := copy(ShellDirectory, 1, 2)+'\';           { Extract the required part of the string. }
          SetFileMgr(1);
        end;
        42: begin
          if Num3>0 then begin
            for CallArea4 := 1 to Num3 do begin
              if ord(PFields12(Addr)^.f[CallArea4].a) and 16<>16 then begin
                PItems(Addr)^[CallArea4].a := not PItems(Addr)^[CallArea4].a;
              end;
            end;
            DrawFileMgr3;
          end;
        end;
        43: begin
          if Num3>0 then begin
            for CallArea4 := 1 to Num3 do begin
              if ord(PFields12(Addr)^.f[CallArea4].a) and 16<>16 then begin
                PItems(Addr)^[CallArea4].a := true;
              end;
            end;
            DrawFileMgr3;
          end;
        end;
        45: begin
          if Num3>0 then begin
            for CallArea4 := 1 to Num3 do begin
              if ord(PFields12(Addr)^.f[CallArea4].a) and 16<>16 then begin
                PItems(Addr)^[CallArea4].a := false;
              end;
            end;
            DrawFileMgr3;
          end;
        end;
        271, 9: begin
          FileMgrSetClose;
        end;
        338, 32: begin
          if StarArea12=1 then begin
            ShowDialogsConfiguration;
          end else if (Num3>0) and (GetDialogs2(XferArea4) and (Arg2=0) or (Arg2=1)) then begin
            if ord(PFields12(Addr)^.f[FileArea5].a) and 16<>16 then begin
              PItems(Addr)^[FileArea5].a := not PItems(Addr)^[FileArea5].a;
              DrawFileMgr;
              FileMgrUnpackDate(FileArea7, FileArea5);
              PositionFileMgr(1);
            end;
            { Locate the text in the string. }
            if PItems(Addr)^[FileArea5].a and (pos('.GIF', PFields6(Addr)^.f[FileArea5].a)<>0) then begin
              FileArea54 := PFields6(Addr)^.f[FileArea5].a;
            end else begin
              FileArea54Value := 0;
            end;
            if (FileArea30<>0) and (Flag=0) then begin
              RunFileMgr4;
            end;
            Flag := 0;
            if not GetScreSave and ((FileArea54Value<>0) and FileMgrReadBlock(FileArea54)) then begin
              if FileArea40 and FileArea39 then begin
                CallArea4 := 56;
              end else begin
                CallArea4 := 30;
              end;
              { Display the text with its screen attribute. }
              WriteColourAt(ord(CallArea4Ch), ord(ScreenRows)-1-1, SetuArea17, ' '+Temp22+Temp23.f+' '+LongStr(Num6)+'x'+
    LongStr(Num5)+'x'+LongStr(Num7)+' ');
              while not GetScreSave do begin
                TaskEnvUpdateTaskEnv5;
              end;
              WriteColourAt(ord(CallArea4Ch), ord(ScreenRows)-1-1, UserArea26, RepeatChar(196, 23));
            end;
          end;
        end;
        83, 115: begin
          inc(FileArea37);
          if FileArea37>#5 then begin
            FileArea37 := chr(1);
          end;
          UpdateFileMana;
          if FileArea37=#5 then begin
            SetFileMgr(1);
          end else begin
            ScanFileMgr;
            DrawFileMgr3;
          end;
        end;
        84, 116: begin
          UserArea12 := DrawWinPick4(22, 14, ord(SetuArea17), SetuArea18, 5, 65535, FileArea21);
          if FileArea21<1 then begin
            FileArea21 := 1;
          end;
          FileArea46 := FileArea21;
          WriteAt(22, 14, NumberField(FileArea21, 5));
          DrawFileMgr3;
        end;
        75, 107: begin
          PbFiArea2 := FileArea3;
          UserArea12 := GetTermEng3(8, 2, 12, PbFiArea2);
          if FileArea3<>PbFiArea2 then begin
            FileArea3 := PbFiArea2;
            FileArea7 := 1;
            FileArea5 := 1;
            SetFileMgr(1);
          end;
          PositionFileMgr(1);
        end;
        80, 112: begin
          repeat
            PbFiArea2 := ShellDirectory;
            WinPArea11 := 0;
            UserArea12 := GetTermEng3(27, 2, 51, PbFiArea2);
          until TermScrFindDirectory(AddBackslash(FExpand(PbFiArea2)));
          if ShellDirectory<>PbFiArea2 then begin
            FileArea := 0;
            ShellDirectory := AddBackslash(FExpand(PbFiArea2));
            FileArea7 := 1;
            FileArea5 := 1;
            SetFileMgr2;
          end;
          PositionFileMgr(1);
        end;
        65, 97: begin
          if Num3>0 then begin
            { Save the screen for the dialogue. }
            OpenWindow(CentreCol-18, 6, char(CentreCol+18), char(13), UserArea26, UserArea28, 3, 1, UserArea27, ' '+
  PFields6(Addr)^.f[FileArea5].a+' ');
            UserArea76 := UserArea28;
            WriteAt(2, 1, 'Read only');
            WriteAt(2, 2, 'Hidden');
            WriteAt(2, 3, 'System');
            WriteAt(2, 4, 'Archive');
            WriteAt(2, 5, 'Time');
            WriteAt(2, 6, 'Date');
            UserArea76 := UserArea26;
            ProcessWindows(12, 1, 12, 6, ord(DialArea4));
            WriteAt(12, 0, ModeArea2);
            WriteAt(12, 7, ModeArea3);
            UserArea76 := SetuArea17;
            FileArea19 := PFields12(Addr)^.f[FileArea5].a;
            if ord(FileArea19) and 16=16 then begin
              SessArea10 := chr(4);
            end else begin
              SessArea10 := chr(6);
            end;
            CallArea5 := PFields9(Addr)^.f[FileArea5].a;
            ProtArea2 := 1;
            repeat
              WriteAt(14, 1, OnOff(ord(FileArea19) and 1=1));
              WriteAt(14, 2, OnOff(ord(FileArea19) and 2=2));
              WriteAt(14, 3, OnOff(ord(FileArea19) and 4=4));
              WriteAt(14, 4, OnOff(ord(FileArea19) and 32=32));
              { Separate the DOS date and time. }
              UnpackTime(PFields9(Addr)^.f[FileArea5].a, EmsiArea4);
              PbFiArea2 := ZeroPad(EmsiArea7, 2)+MenuArea2+ZeroPad(EmsiArea8, 2)+MenuArea2+ZeroPad(EmsiArea9, 2);
              WriteAt(14, 5, PbFiArea2);
              ImpoArea3 := ZeroPad(EmsiArea4, 4)+NodeArea7+ZeroPad(EmsiArea5, 2)+NodeArea7+ZeroPad(EmsiArea6, 2);
              WriteAt(14, 6, ImpoArea3);
              LastKey := PickItem(1, ord(SessArea10), ProtArea2, ord(ModeArea38), 1, 11, 0);
              if LastKey<>27 then begin
                case ProtArea2 of
                  1: begin
                    if ord(FileArea19) and 1=1 then begin
                      FileArea19 := char(ord(FileArea19) and 254);
                    end else begin
                      FileArea19 := char(ord(FileArea19) or 1);
                    end;
                  end;
                  2: begin
                    if ord(FileArea19) and 2=2 then begin
                      FileArea19 := char(ord(FileArea19) and 253);
                    end else begin
                      FileArea19 := char(ord(FileArea19) or 2);
                    end;
                  end;
                  3: begin
                    if ord(FileArea19) and 4=4 then begin
                      FileArea19 := char(ord(FileArea19) and 251);
                    end else begin
                      FileArea19 := char(ord(FileArea19) or 4);
                    end;
                  end;
                  4: begin
                    if ord(FileArea19) and 32=32 then begin
                      FileArea19 := char(ord(FileArea19) and 223);
                    end else begin
                      FileArea19 := char(ord(FileArea19) or 32);
                    end;
                  end;
                  5, 6: begin
                    if ProtArea2=5 then begin
                      { Check the keyboard input. }
                      LastKey := GetTermEng3(14, 5, 8, PbFiArea2);
                    end else begin
                      LastKey := GetTermEng3(14, 6, 10, ImpoArea3);
                    end;
                    if LastKey=13 then begin
                      if ProtArea2=5 then begin
                        EmsiArea7 := LeadingNumber(copy(PbFiArea2, 1, 2));
                        EmsiArea8 := LeadingNumber(copy(PbFiArea2, 4, 2));
                        EmsiArea9 := LeadingNumber(copy(PbFiArea2, 7, 2));
                      end else begin
                        { Extract the required part of the string. }
                        EmsiArea4 := LeadingNumber(copy(ImpoArea3, 1, 4));
                        EmsiArea5 := LeadingNumber(copy(ImpoArea3, 6, 2));
                        EmsiArea6 := LeadingNumber(copy(ImpoArea3, 9, 2));
                      end;
                      PackTime(EmsiArea4, PFields9(Addr)^.f[FileArea5].a);
                      assign(ImpoArea12, ShellDirectory+PFields6(Addr)^.f[FileArea5].a);
                      reset(ImpoArea12, 128);
                      if ioresult=0 then begin
                        SetFTime(ImpoArea12Value, PFields9(Addr)^.f[FileArea5].a);
                        close(ImpoArea12);
                        reset(ImpoArea12, 128);                       { Open an existing file. }
                        GetFTime(ImpoArea12Value, PFields9(Addr)^.f[FileArea5].a);
                        close(ImpoArea12);
                        if ioresult=0 then begin
                        end;
                      end;
                    end;
                    LastKey := 0;
                  end;
                end;
              end;
            until LastKey=27;                                         { Check the keyboard input. }
            CloseWindow;
            if (PFields12(Addr)^.f[FileArea5].a<>FileArea19) or (PFields9(Addr)^.f[FileArea5].a<>CallArea5) then begin
              assign(ImpoArea12, ShellDirectory+PFields6(Addr)^.f[FileArea5].a);
              SetFAttr(ImpoArea12Value, byte(ord(FileArea19) and 239));
              SetFileMgr(1);
            end;
          end;
        end;
        67, 99, 77, 109: begin
          if (Num3>0) and (ord(PFields12(Addr)^.f[FileArea5].a) and 16<>16) or (Num>0) then begin
            PbFiArea := LastKey;                                      { Check the keyboard input. }
            if (PbFiArea=77) or (PbFiArea=109) then begin
              ImpoArea := true;
            end else begin
              ImpoArea := false;
            end;
            if Num=0 then begin
              PbFiArea2 := FileArea43+PFields6(Addr)^.f[FileArea5].a;
              if TermKeysGetTermKeys31(PbFiArea2, ' Enter filename or path to copy file to (PRN) ', 0) then begin
                FileArea18 := 0;
                DialArea7 := false;
                if ChangeCostComp(PbFiArea2) then begin
                  PbFiArea2 := AddBackslash(PbFiArea2)+PFields6(Addr)^.f[FileArea5].a;
                end;
                { Check the DOS return code. }
                if ImpoArea and (((DosStatus=0) or ((DosStatus=18) or (DosStatus=3))) and (not SetCostComp(ShellDirectory+
  PFields6(
    Addr)^.f[FileArea5].a, PbFiArea2, PbFiArea) and (FileArea41=copy(FExpand(PbFiArea2), 1, 1)))) then begin
                  assign(ImpoArea12, ShellDirectory+PFields6(Addr)^.f[FileArea5].a);
                  FindFirst(PbFiArea2, 32, PbSeArea408);
                  if DosStatus=0 then begin
                    if ConfirmChoice('Overwrite: '+PbFiArea2, 0, 1) then begin
                      assign(FileArea53, PbFiArea2);
                      erase(FileArea53);
                      rename(ImpoArea12, PbFiArea2);
                    end;
                  end else begin
                    rename(ImpoArea12, PbFiArea2);                    { Change the DOS filename. }
                  end;
                  NodeArea8 := ioresult;
                  if NodeArea8<>0 then begin
                    TermKeysUpdateTermKeys19(FormatDialogsError(NodeArea8), 1);
                  end;
                end else begin
                  if RunDialogs(ShellDirectory+PFields6(Addr)^.f[FileArea5].a, PbFiArea2, pointer(PFields10(
  Addr)^.f[FileArea5].a), 1) and ImpoArea
    then begin
                    FileMgrSetFileMgr(FileArea5);
                  end;
                  CloseWindow;
                end;
                SetFileMgr2;
              end;
            end else begin
              PbFiArea2 := FileArea43;
              PbFiArea := LastKey;                                    { Check the keyboard input. }
              if TermKeysGetTermKeys31(PbFiArea2, ' Enter path to copy/move tagged files to ', 0) then begin
                PbFiArea2 := AddBackslash(FExpand(PbFiArea2));
                CallArea4 := Num3;
                LastKey := 0;
                FileArea18 := 0;
                DialArea7 := false;
                HostArea10 := 1;
                while (LastKey<>27) and (CallArea4>=1) do begin
                  if PItems(Addr)^[CallArea4].a then begin
                    if ImpoArea and ((ShellDirectory<>PbFiArea2) and (not SetCostComp(ShellDirectory+PFields6(
  Addr)^.f[CallArea4].a, PbFiArea2+PFields6(
    Addr)^.f[CallArea4].a, IemsArea2) and (FileArea41=copy(FExpand(PbFiArea2), 1, 1)))) then begin
                      { Associate the file with its DOS name. }
                      assign(ImpoArea12, ShellDirectory+PFields6(Addr)^.f[CallArea4].a);
                      rename(ImpoArea12, PbFiArea2+PFields6(Addr)^.f[CallArea4].a);
                      NodeArea8 := ioresult;
                      if NodeArea8<>0 then begin
                        assign(FileArea53, PbFiArea2+PFields6(Addr)^.f[CallArea4].a);
                        if FileArea18<>0 then begin
                          erase(FileArea53);
                          rename(ImpoArea12, PbFiArea2+PFields6(Addr)^.f[CallArea4].a);
                          NodeArea8 := ioresult;
                        end else begin
                          NodeArea8 := 0;
                          HostArea27 := 79;
                          ModeArea22 := 65;
                          ModeArea23 := 83;
                          FileArea19 := ShowDialogs2(PbFiArea2+PFields6(Addr)^.f[CallArea4].a+' exists', 'Overwrite',
  'Overwrite all',
    'Skip', 0, 1);
                          case FileArea19 of
                            #0: begin
                              LastKey := 27;                          { Check the keyboard input. }
                            end;
                            #1: begin
                              erase(FileArea53);
                              rename(ImpoArea12, PbFiArea2+PFields6(Addr)^.f[CallArea4].a);
                              NodeArea8 := ioresult;
                            end;
                            #2: begin
                              FileArea18 := 1;
                              erase(FileArea53);
                              { Change the DOS filename. }
                              rename(ImpoArea12, PbFiArea2+PFields6(Addr)^.f[CallArea4].a);
                              NodeArea8 := ioresult;
                            end;
                            #3: begin
                              LastKey := 0;
                            end;
                          end;
                        end;
                      end;
                      if NodeArea8<>0 then begin
                        TermKeysUpdateTermKeys19(FormatDialogsError(NodeArea8), 1);
                      end;
                    end else begin
                      FidoArea18 := RunDialogs(ShellDirectory+PFields6(Addr)^.f[CallArea4].a, PbFiArea2+PFields6(
  Addr)^.f[CallArea4].a, pointer(PFields10(
    Addr)^.f[CallArea4].a), HostArea10);
                      HostArea10 := 0;
                      { Check the keyboard input. }
                      if FidoArea18 and ((LastKey<>27) and (ImpoArea and ((PbFiArea=77) or (PbFiArea=109)))) then begin
                        FileMgrSetFileMgr(CallArea4);
                      end;
                    end;
                  end;
                  dec(CallArea4);
                end;
                if HostArea10=0 then begin
                  CloseWindow;
                end;
                SetFileMgr2;
              end;
            end;
          end;
        end;
        82, 114: begin
          if Num3>0 then begin
            PbFiArea2 := PFields6(Addr)^.f[FileArea5].a;
            if TermKeysGetTermKeys31(PbFiArea2, 'Rename', 1) and (PbFiArea2<>PFields6(Addr)^.f[FileArea5].a) then begin
              { Associate the file with its DOS name. }
              assign(ImpoArea12, ShellDirectory+PFields6(Addr)^.f[FileArea5].a);
              rename(ImpoArea12, ShellDirectory+PbFiArea2);
              if ioresult<>0 then begin
                TermKeysUpdateTermKeys19('Could not rename', 1);
              end;
              SetFileMgr(1);
            end;
          end;
        end;
        87, 119: begin
          PositionFileMgr(0);
          FileArea40 := not FileArea40;
          DrawFileMgrName;
          FileMgrUpdateFileMgr26;
        end;
        339, 68, 100: begin
          if Num3>0 then begin
            if Num=0 then begin
              if ord(PFields12(Addr)^.f[FileArea5].a) and 16<>16 then begin
                if ConfirmChoice('Delete '+PFields6(Addr)^.f[FileArea5].a, 0, 1) then begin
                  FileMgrSetFileMgr(FileArea5);
                  if ShellDirectory=FileArea43 then begin
                    SetFileMgr2;
                  end else begin
                    SetFileMgr(1);
                  end;
                end;
              end else begin
                FileManaUpdateFileMana3(ShellDirectory+PFields6(Addr)^.f[FileArea5].a);
                SetFileMgr2;
              end;
            end else if ConfirmChoice('Do you want to delete all '+LongStr(Num)+' files', 0, 0) and ConfirmChoice(
    'Are you sure', 0, 1) then begin
              CallArea4 := Num3;
              LastKey := 0;                                           { Check the keyboard input. }
              while (LastKey<>27) and (CallArea4>=1) do begin
                if PItems(Addr)^[CallArea4].a then begin
                  FileMgrSetFileMgr(CallArea4);
                end;
                dec(CallArea4);
              end;
              if ShellDirectory=FileArea43 then begin
                SetFileMgr2;
              end else begin
                SetFileMgr(1);
              end;
            end;
          end;
        end;
        86, 118: begin
          if (Num3>0) and ((ord(PFields12(Addr)^.f[FileArea5].a) and 16<>16) and ReportDialogsList(ReplaceChars(
  ShellDirectory+PFields6(
    Addr)^.f[FileArea5].a, [33], 1), 0)) then begin
            SetFileMgr(1);
          end;
        end;
        69, 101: begin
          if (Num3>0) and ((ord(PFields12(Addr)^.f[FileArea5].a) and 16<>16) and ReportDialogsEditor(ReplaceChars(
  ShellDirectory+PFields6(
    Addr)^.f[FileArea5].a, [33], 1))) then begin
            SetFileMgr2;
          end;
        end;
        88, 120: begin
          if TermKeysFindTermKeys('TERMINAT.EXT') then begin
            PbFiArea2Ch := chr(0);
            if KeysArea34<>58 then begin
              PbFiArea2 := StarArea19;
            end;
            if ReportDialogsEditor(PbFiArea2+SetuArea94+'TERMINAT.EXT') then begin
            end;
          end else if ReportDialogsEditor(StarArea18+'EXT') then begin
          end;
          FileMgrAllocBuffer;
          SetFileMgr2;
        end;
        70, 102: begin
          PbFiArea2Ch := chr(0);
          if TermKeysGetTermKeys31(PbFiArea2, ' Enter filename or wildcard (Q.*, D:*.GIF, C:\AUTOEXEC.*) ', 0) then begin
            if (PbFiArea2Ch>#1) and (ImpoArea2<>':') then begin
              PbFiArea2 := ShellDirectory+PbFiArea2;
            end;
            if TermScrGetTermScr3(PbFiArea2, 61, 0, 1) then begin
              ShellDirectory := PbFiArea2;
              CallArea4 := ShellDirectoryValue;
              while (CallArea4>1) and not (ShellDirectoryView[CallArea4-1] in [58, 92]) do begin
                dec(CallArea4);
              end;
              { Extract the required part of the string. }
              PbSeArea417 := copy(ShellDirectory, CallArea4, 255);
              delete(ShellDirectory, CallArea4, 255);
              ShellDirectory := AddBackslash(ShellDirectory);
              FileArea7 := 1;
              FileArea5 := 1;
              SetFileMgr(1);
              for CallArea4 := 1 to Num3 do begin
                if PbSeArea417=PFields6(Addr)^.f[CallArea4].a then begin
                  if Arg2<>0 then begin
                    PItems(Addr)^[CallArea4].a := true;
                  end else if (Arg2=0) and (CnstArea36View[XferArea4].a<>0) then begin
                    PItems(Addr)^[CallArea4].a := true;
                  end;
                  FileArea5 := CallArea4;
                  if ord(Letter)>=Num3 then begin
                    FileArea7 := FileArea5;
                  end else if word(ord(Letter))<=Num3-FileArea5 then begin
                    FileArea7 := 1;
                  end else begin
                    FileArea7 := word(ord(Letter))-(Num3-FileArea5);
                  end;
                  DrawFileMgr3;
                  CallArea4 := Num3;
                  FileArea := 0;
                end;
              end;
            end;
          end;
          LastKey := 0;                                               { Check the keyboard input. }
        end;
        73, 105: begin
          UpdateDelay(Temp24);
        end;
        292, 74, 106: begin
          TermKeysUpdateDirectory(ShellDirectory, SwapMode);
          SetFileMgr2;
        end;
        78, 110: begin
          if StarArea26=0 then begin
            TermKeysUpdateTermKeys18('Sending '+PFields6(Addr)^.f[FileArea5].a+'+Space');
            TermEngWriteWrite10(PFields6(Addr)^.f[FileArea5].a+' ', 0);
            WaitTicks(15);
            CloseWindow;
          end;
        end;
        79, 111, 303: begin
          PbFiArea2 := PFields6(Addr)^.f[FileArea5].a;
          SetuArea8 := 0;
          if TermKeysGetTermKeys30(PbFiArea2, ' DOS command, !M=Swap,!F,!F2=File,!D,!D2=Dir ', 73, SetuArea)=13 then begin
            FileArea54 := PFields7(Addr2)^.f[FileArea6];
            FileArea55 := PFields6(Addr)^.f[FileArea5].a;
            NodeArea18 := StripBackslash(FileArea43);
            NodeArea20 := StripBackslash(ShellDirectory);
            FileArea16 := ShellDirectory+PFields6(Addr)^.f[FileArea5].a;
            if RunExternalProgram('', FileMgrWriteWrite(PbFiArea2), SwapMode, 1, 0) then begin
              getdir(0, ShellDirectory);                              { Save the current directory. }
              ShellDirectory := AddBackslash(ShellDirectory);
              SetFileMgr2;
            end;
          end;
          SetuArea8 := 1;
        end;
        315..324, 350..359, 389..390, 393..394: begin
          if LastKey<=324 then begin
            inc(LastKey, 35);
          end else if LastKey>=393 then begin
            dec(LastKey, 33);
          end else if LastKey>=389 then begin
            dec(LastKey, 29);
          end;
          if CnstArea58View[LastKey-349].a<>0 then begin              { Check the keyboard input. }
            if UpdateApmiApmo4(CnstArea58View3[LastKey-349])='@HELP' then begin
              SetupIntlUpdateSetupIntl15;
            end else begin
              FileArea54 := PFields7(Addr2)^.f[FileArea6];
              FileArea55 := PFields6(Addr)^.f[FileArea5].a;
              NodeArea18 := StripBackslash(FileArea43);
              NodeArea20 := StripBackslash(ShellDirectory);
              FileArea16 := ShellDirectory+PFields6(Addr)^.f[FileArea5].a;
              if not ChangeFaxTabl(ShellDirectory) then begin
                TermKeysUpdateTermKeys19('Could not change to directory', 1);
              end;
              { Check the keyboard input. }
              if RunExternalProgram('', FileMgrWriteWrite(CnstArea58View3[LastKey-349]), 0, 0, 0) then begin
              end;
              getdir(0, ShellDirectory);
              ShellDirectory := AddBackslash(ShellDirectory);
              SetFileMgr2;
            end;
          end;
        end;
        46: begin
          for CallArea4 := 3 to 26 do begin
            if FaxTablGetFaxTabl4(ord(CallArea4Ch))<>(-1) then begin
              Temp16[CallArea4] := 1;
            end else begin
              Temp16[CallArea4] := 0;
            end;
          end;
          DrawFileMgr4;
          SetFileMgr2;
        end;
        85, 117: begin
          IemsArea2 := ShowDialogs('How to compare the windows', 'Tag files in other window',
  'Tag files not in other window',
    3, 1);
          if IemsArea2<>3 then begin
            for CallArea4 := 1 to Num3 do begin
              PItems(Addr)^[CallArea4].a := false;
            end;
            for CallArea4 := 1 to Num4 do begin
              PItems2(Addr2)^[CallArea4].a := 0;
            end;
            if IemsArea2=2 then begin
              for CallArea4 := 1 to Num3 do begin
                if ord(PFields12(Addr)^.f[CallArea4].a) and 16<>16 then begin
                  PItems(Addr)^[CallArea4].a := true;
                end;
              end;
              for CallArea4 := 1 to Num4 do begin
                if PFields22(Addr2)^.f[CallArea4].a and 16<>16 then begin
                  PItems2(Addr2)^[CallArea4].a := 1;
                end;
              end;
              for CallArea4 := 1 to Num3 do begin
                if PItems(Addr)^[CallArea4].a then begin
                  for UserArea12 := 1 to Num4 do begin
                    if PFields6(Addr)^.f[CallArea4].a=PFields7(Addr2)^.f[UserArea12] then begin
                      PItems(Addr)^[CallArea4].a := false;
                    end;
                  end;
                end;
              end;
              for CallArea4 := 1 to Num4 do begin
                if PItems2(Addr2)^[CallArea4].a<>0 then begin
                  for UserArea12 := 1 to Num3 do begin
                    if PFields7(Addr2)^.f[CallArea4]=PFields6(Addr)^.f[UserArea12].a then begin
                      PItems2(Addr2)^[CallArea4].a := 0;
                    end;
                  end;
                end;
              end;
            end else begin
              for CallArea4 := 1 to Num3 do begin
                if ord(PFields12(Addr)^.f[CallArea4].a) and 16<>16 then begin
                  for UserArea12 := 1 to Num4 do begin
                    if PFields6(Addr)^.f[CallArea4].a=PFields7(Addr2)^.f[UserArea12] then begin
                      PItems(Addr)^[CallArea4].a := true;
                    end;
                  end;
                end;
              end;
              for CallArea4 := 1 to Num4 do begin
                if PFields22(Addr2)^.f[CallArea4].a and 16<>16 then begin
                  for UserArea12 := 1 to Num3 do begin
                    if PFields7(Addr2)^.f[CallArea4]=PFields6(Addr)^.f[UserArea12].a then begin
                      PItems2(Addr2)^[CallArea4].a := 1;
                    end;
                  end;
                end;
              end;
            end;
            FileMgrUpdateFileMgr26;
          end;
        end;
        66, 98: begin
          ShellDirectory := FileArea43;
          SetFileMgr2;
        end;
        90, 122: begin
          FileManaUpdateFileMana2;
        end;
      end;
      { Check the keyboard input. }
      if (LastKey<>301) and ((LastKey<>272) and (LastKey<>32)) then begin
        WinPickUpdateWinPick20;
      end;
    end;
  until (LastKey=13) and (Arg2 in [0, 2]) or ((LastKey=27) or ((LastKey=301) or (LastKey=272)));
  CloseWindow;
  CloseWindow;
  if (LastKey<>27) and ((LastKey<>301) and ((LastKey<>272) and (Arg2=0))) then begin
    RunFileMgr;
  end;
  if LastKey=13 then begin                                            { Check the keyboard input. }
    PbFiArea2 := ShellDirectory+PFields6(Addr)^.f[FileArea5].a;
  end else begin
    PbFiArea2Ch := chr(0);
  end;
  freemem(Addr3, 6500);
  freemem(Addr, 23552);
  freemem(Addr2, 23552);
  SetuArea8 := 0;
  rewrite(Temp19, 610);
  if ioresult=0 then begin                                            { Check the file operation. }
    {$I+}write(Temp21, Temp20); {$I-}
    {$I+}close(Temp19); {$I-}
  end;
end;


{ Update EngArea33, FileArea10, NodeArea8 and call RunFileMgr7. }
procedure ChangeFileMgr(Arg2: byte);
var
  Flag: boolean;  { boolean for ChangeFileMgr }

begin
  Flag := EngArea33;
  EngArea33 := false;
  if not TermKeysGetTermKeys22(4) then begin
    exit;
  end;
  FileArea10 := 0;
  RunFileMgr7(Arg2);
  if StarArea26=0 then begin
    chdir(copy(StarArea18, 1, StarArea18Value-10));                   { Change working directory. }
    NodeArea8 := ioresult;
  end else if not ChangeFaxTabl(ShellDirectory) then begin
    ChangeFaxTabl(FileArea43);
  end;
  FileArea10 := 1;
  EngArea33 := Flag;
  FileArea11 := 0;
  FileArea12 := 0;
  FileArea13 := 0;
  FileArea14 := chr(0);
  WinPickUpdateWinPick19;
end;

end.
