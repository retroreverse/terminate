{ File manager. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FileMgr;
interface
uses Imports;
procedure RunFileMgr7(Arg2: byte);
procedure ChangeFileMgr(Arg2: byte);
implementation

procedure RunFileMgr7(Arg2: byte);
var
  Temp: TByteArray14;
  Num: word;
  Num2: word;
  Total: longint;
  Total2: longint;
  Temp2: TByteArray1;
  Temp3: TStr12;
  Temp4: TByteArray1;
  Temp5: TStr12;
  Addr: pointer;
  Addr2: pointer;
  Temp6: TByteArray24;
  Total3: longint;
  Total4: longint;
  Total5: longint;
  Total6: longint;
  Num3: word;
  Num4: word;
  Addr3: pointer;
  Value: byte;
  Temp7: TByteArray1;
  Value2: byte;
  Value3: byte;
  Num5: word;
  Num6: word;
  Temp8: TByteArray6;
  Num7: word;
  Value4: byte;
  Temp9: TStr26;
  Letter: char;
  Temp10: TByteArray549;
  Value5: byte;
  Temp11: TStr60;
  Temp12: TByteArray60;
  Value6: byte;
  Temp13: TByteArray67;
  Temp14: TByteArray14 absolute Temp;
  Temp15: TByteArray23 absolute Temp6;
  Value7: byte absolute Temp3;
  Temp16: TByteArray1 absolute Letter;
  Temp17: TItems11 absolute Value6;
  Value8: byte absolute Temp9;
  Temp18: TFields absolute Temp9;
  Temp19: TFields23 absolute Temp13;
  Temp20: TStr60 absolute Temp11;
  Temp21: TFields24 absolute Temp13;
  Temp22: TItems10 absolute Temp8;
  Temp23: TFields19 absolute Temp8;
  Temp24: TByteArray26 absolute Temp9;

  function FileMgrWriteWrite(Arg12: string): string;
  var
    Temp25: TByteArray256;
    Num8: word;
    Num9: word;
    Temp26: TStr79;
    ArgView: byte absolute Arg12;
    ArgView2: TByteArray256 absolute Arg12;
    Value9: byte absolute Temp26;
    Temp27: TFields absolute Temp26;
    Temp28: TFields2 absolute Temp26;
    Temp29: text absolute Temp25;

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
      if Value9<>0 then begin
        if (Temp27.f<>92) and (Temp28.f<>58) then begin
          Temp26 := StarArea15+Temp26;
          insert(StarArea15, Arg12, Num8);                            { Insert the text at the requested position. }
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
                writeln(Temp29, FileArea36+PFields7(Addr2)^.f[Num8]);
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


  procedure FileMgrUpdateFileMgr24;
  var
    Value10: pointer;

  begin
    FileArea14 := FileArea30;
    FileArea30 := FileArea31;
    FileArea31 := FileArea14;
    PbFiArea2 := ShellDirectory;
    ShellDirectory := FileArea36;
    FileArea36 := PbFiArea2;
    PbFiArea2 := FileArea3;
    FileArea3 := FileArea4;
    FileArea4 := PbFiArea2;
    PbFiArea2 := Temp3;
    Temp3 := Temp5;
    Temp5 := PbFiArea2;
    ProtArea5 := FileArea5;
    FileArea5 := FileArea6;
    FileArea6 := ProtArea5;
    ProtArea5 := FileArea7;
    FileArea7 := FileArea8;
    FileArea8 := ProtArea5;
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
    Value10 := Addr2;
    Addr2 := Addr;
    Addr := Value10;
    CallArea4 := shortint(FileArea2);
    FileArea2 := char(FileArea);
    FileArea := byte(CallArea4Ch);
    for CallArea4 := 1 to 8 do begin
      Temp14 := CnstArea108View[CallArea4];
      CnstArea108View[CallArea4] := CnstArea109View[CallArea4];
      CnstArea109View[CallArea4] := Temp14;
    end;
  end;


  procedure RunFileMgr;
  var
    Temp30: word;

    procedure FileMgrAssignFileFiles(Arg13: TStr79);
    var
      Temp31: TStr79;
      Temp32: TByteArray256;
      Temp33: text absolute Temp32;

    begin
      ApAbsPclSetStatus3(ExtPArea, XferArea, Arg13);
      if (Temp30=0) and ((FidoArea17<>0) and (Num+Num2<=16)) then begin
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
          FidoArea9 := false;
          repeat
            {$I+}readln(Temp33, PbFiArea2); {$I-}
            { Locate the text in the string. }
            if pos(Temp31, UpdateApmiApmo4(PbFiArea2))=1 then begin
              FidoArea9 := true;
              WinPickCopyText(copy(PbFiArea2, 1, ord(ScreenCols)));
            end;
          {$I+}until FidoArea9 or eof(Temp33); {$I-}
          close(Temp33);
          Temp30 := ioresult;
        end;
      end;
    end;


  begin
    Temp30 := 0;
    HostArea := (Num+Num2)*60;
    if memavail-HostArea<40000 then begin                             { Check available heap space. }
      TermKeysUpdateTermKeys19('Not enough memory', 1);
    end else begin
      if HostArea=0 then begin
        HostArea := 79;
      end;
      ApAbsPclSetStatus2(ExtPArea, XferArea, HostArea);
      if (Num+Num2=0) or not GetDialogs2(XferArea2) then begin
        FileMgrAssignFileFiles(ShellDirectory+PFields6(Addr)^.f[FileArea5].a);
      end else begin
        for CallArea4 := 1 to Num3 do begin
          if PItems(Addr)^[CallArea4].a then begin
            FileMgrAssignFileFiles(ShellDirectory+PFields6(Addr)^.f[CallArea4].a);
          end;
        end;
        for CallArea4 := 1 to Num4 do begin
          if PItems2(Addr2)^[CallArea4].a<>0 then begin
            FileMgrAssignFileFiles(FileArea36+PFields7(Addr2)^.f[CallArea4]);
          end;
        end;
      end;
    end;
  end;


  function FileMgrReadBlock(Arg12: string): boolean;

  begin
    FileMgrReadBlock := false;
    assign(ImpoArea12, Arg12);                                        { Associate the file with its DOS name. }
    reset(ImpoArea12, 1);
    if ioresult=0 then begin
      blockread(ImpoArea12, Temp8, 13);
      if ioresult=0 then begin
        close(ImpoArea12);
        NodeArea7 := ioresult;
        Num7 := 1 shl (byte(Value3 and 7)+1);
        if (Num5<10000) and (Num6<10000) then begin
          FileMgrReadBlock := true;
        end;
      end;
    end;
  end;


  procedure RunFileMgr2(Arg14: integer; Arg15: integer; Arg12: word);
  var
    Value11: byte;
    Temp30: byte;
    Flag: TStr3;
    Num10: TStr3;
    Num11: integer;
    Num12: integer;
    Num13: integer;
    Num14: word;
    ArgView3: longint absolute Arg15;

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
              Flag := '   ';
              Num10 := '   ';
              { Locate the text in the string. }
              Value11 := pos('.', PFields6(Addr)^.f[Num13+Arg14-1].a);
              Temp30 := pos('.', PFields6(Addr)^.f[Num14+word(Arg14)-1].a);
              if Value11<>0 then begin
                Flag := PadRight(copy(PFields6(Addr)^.f[Num13+Arg14-1].a, Value11+1, 3), 3);
              end;
              if Temp30<>0 then begin
                Num10 := PadRight(copy(PFields6(Addr)^.f[Num14+word(Arg14)-1].a, Temp30+1, 3), 3);
              end;
              if Flag+copy(PFields6(Addr)^.f[Num13+Arg14-1].a, 1, Value11-1)<Num10+copy(PFields6(Addr)^.f[Num14+word(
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


  procedure ScanFileMgr;

  begin
    PbFiArea := 0;
    while ord(PFields12(Addr)^.f[PbFiArea+1].a) and 16=16 do begin
      inc(PbFiArea);
    end;
    if FileArea30=#3 then begin
      RunFileMgr2(1, PbFiArea, 3);
    end else begin
      RunFileMgr2(1, PbFiArea, 1);
    end;
    if FileArea30<>#5 then begin
      RunFileMgr2(PbFiArea+1, Num3, ord(FileArea30));
    end;
  end;


  procedure FileMgrUnpackDate(Arg15: word; Arg12: word);
  var
    Temp30: TByteArray2;
    Value10: word;
    Flag: word;
    Num15: word;
    Num10: word;
    Num11: word;
    Num12: word;
    Num13: word;

  begin
    if ord(PFields12(Addr)^.f[Arg12].a) and 16=16 then begin
      UserArea95 := UserArea33;
    end else begin
      UserArea95 := UserArea32;
    end;
    if FileArea32 then begin
      SetuArea12 := 26;
    end else begin
      SetuArea12 := 0;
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
        PbFiArea2 := FileArea22;
      end else begin
        PbFiArea2 := ' ';
      end;
      PbFiArea2 := PbFiArea2+PadRight(PFields6(Addr)^.f[Arg12].a, 13);
      if FileArea33 then begin
        if ord(PFields12(Addr)^.f[Arg12].a) and 16=16 then begin
          PbFiArea2 := PbFiArea2+'   <DIR>  ';
        end else begin
          PbFiArea2 := PbFiArea2+NumberField(PFields10(Addr)^.f[Arg12].a, 9)+ImpoArea3;
        end;
        WriteAt(SetuArea12+29, Arg15+5, PbFiArea2);
        if PItems(Addr)^[Arg12].a then begin
          PutCellAttr(SetuArea12+29, Arg15+5, ModeArea39);
        end;
      end else begin
        PbFiArea2 := PbFiArea2+' ';
        if (Num10>=1) and (Num10<=12) then begin
          { Extract the required part of the string. }
          PbFiArea2 := PbFiArea2+NumberField(Num15, 2)+'-'+MonthAbbrevView[Num10]+'-'+copy(LongStr(Num11), 3, 2)+' '+
  NumberField(Flag, 2)+
    ':'+ZeroPad(Value10, 2);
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
        if (ord(PFields12(Addr)^.f[Arg12].a) and 16<>16) and (FileArea16=0) then begin
          FileArea16 := 1;
        end;
        PbFiArea2 := PbFiArea2+NumberField(PFields10(Addr)^.f[Arg12].a div FileArea16 div 60, 2)+':'+ZeroPad(PFields10(
  Addr)^.f[Arg12].a div
    FileArea16 mod 60, 2)+ImpoArea3;
        WriteAt(29, Arg15+5, PadRight(PbFiArea2, 50));
        if PItems(Addr)^[Arg12].a then begin
          PutCellAttr(29, Arg15+5, ModeArea39);
        end;
      end;
    end else if FileArea33 then begin
      WriteAt(SetuArea12+29, Arg15+5, RepeatChar(32, 24));
    end else begin
      WriteAt(29, Arg15+5, RepeatChar(32, 50));
    end;
  end;


  procedure PositionFileMgr(Arg12: byte);
  var
    Value11: byte;

  begin
    if Arg12=0 then begin
      FileMgrUnpackDate(FileArea7, FileArea5);
    end else begin
      if Num3=0 then begin
        Value11 := 1;
      end else begin
        Value11 := FileArea7Value;
      end;
      if FileArea33 then begin
        if not FileArea32 then begin
          ColourRect(29, Value11+5, 52, Value11+5, ord(UserArea34));
          UpdateOpCrt5(30, Value11+5);
        end else begin
          ColourRect(55, Value11+5, 78, Value11+5, ord(UserArea34));
          UpdateOpCrt5(56, Value11+5);
        end;
      end else begin
        ColourRect(29, Value11+5, 78, Value11+5, ord(UserArea34));
        UpdateOpCrt5(30, Value11+5);
      end;
    end;
  end;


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
    UserArea95 := UserArea33;
    if FileArea40 then begin
      WriteAt(13, 6, StrUtilCopyText3(Num, 14));
      WriteAt(13, 7, StrUtilCopyText3(Total, 14));
      if FileArea16=0 then begin
        FileArea16 := 1;
      end;
      CallArea5 := Total div FileArea16;
      WriteAt(18, 8, PadTermEng(CallArea5));
      WriteAt(22, 14, NumberField(FileArea16, 5));
    end;
    WriteAt(8, 2, PadRight(FileArea3, 12));
    WriteAt(27, 2, PadRight(copy(ShellDirectory, 1, 51), 51));
  end;


  procedure DrawFileMgr3;
  var
    Value11: byte;
    Temp30: TByteArray1;
    Value10: word;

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
    end else if Value4<FileArea7 then begin
      FileArea7 := Value4;
    end;
    if FileArea7<1 then begin
      FileArea7 := 1;
    end;
    DrawFileMgr;
    if FileArea32 then begin
      Value11 := 26;
    end else begin
      Value11 := 0;
    end;
    for Value10 := 1 to Value4 do begin
      if Num3>=FileArea5-FileArea7+Value10 then begin
        FileMgrUnpackDate(Value10, FileArea5-FileArea7+Value10);
      end else if not FileArea33 then begin
        WindowsUpdateWindows43(char(29), char(Value10+5), char(78), char(Value10+5), UserArea33, 32);
      end else begin
        WindowsUpdateWindows43(char(Value11+29), char(Value10+5), char(Value11+52), char(Value10+5), UserArea33, 32);
      end;
    end;
    if not FileArea33 then begin
      { Display the text with its screen attribute. }
      WriteColourAt(30, ord(ScreenRows)-1-1, UserArea31, RepeatChar(196, 48));
      if Value7<>0 then begin
        WriteColourAt(76-Value7, ord(ScreenRows)-1-1, ModeArea39, ' '+Temp3+' ');
      end;
    end;
    PositionFileMgr(1);
  end;


  procedure DrawFileMgr4;

  begin
    UserArea95 := UserArea32;
    for CallArea4 := 1 to 26 do begin
      if not NumFmtGetNumFmt20(ord(CallArea4Ch)) then begin
        if (SetuArea42=0) or (SetuArea42<>0) and (Temp16[CallArea4]<>0) then begin
          WriteAt(CallArea4 shl 1+22, 1, ' '+chr(CallArea4+64)+' ');
        end;
      end else begin
        WriteAt(CallArea4 shl 1+22, 1, ' '+chr(CallArea4+96)+' ');
      end;
    end;
    for CallArea4 := 1 to 26 do begin
      if Temp16[CallArea4]<>0 then begin
        PutCellAttr(CallArea4 shl 1+23, 1, UserArea33);
      end;
    end;
    Letter := chr(0);
    { Locate the text in the string. }
    if (pos(':', ShellDirectory)=2) and (FileArea34 in ['A'..'Z']) then begin
      PutCellAttr((ord(FileArea34)-65) shl 1+25, 1, ModeArea39);
      Letter := FileArea34;
    end;
    if (pos(':', FileArea36)=2) and (FileArea37 in ['A'..'Z']) then begin
      UserArea95 := ModeArea39;
      WriteAt((ord(FileArea37)-65) shl 1+24, 1, 'ú');
      WriteAt((ord(FileArea37)-65) shl 1+26, 1, 'ú');
    end;
  end;


  procedure DrawFileMgr5;
  var
    Value10: TStr3;
    Value12: byte absolute Value10;
    Temp34: TFields absolute Value10;

  begin
    if not NumFmtGetNumFmt20(ord(Letter)-64) then begin
      Total3 := FaxTablGetFaxTabl4(ord(Letter)-64);
      Total5 := FaxTablGetFaxTabl5(ord(Letter)-64);
      if Total3<>(-1) then begin
        UserArea95 := UserArea33;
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
      UserArea95 := UserArea33;
      NumFArea := ord(Letter)-65;
      SetNumFmt(NumFmtCallDos6, Value12);
      CallArea5 := (word(Temp34.f)+longint(word(Value12))*60)*75*NumFmtCallDos5(0);
      WriteAt(13, 4, ' App.  '+NumberField(CallArea5 div 1000000, 4)+' MB');
      WriteAt(13, 5, '        CD-ROM');
    end;
  end;


  function FileMgrFindFileFiles(Arg12: byte): boolean;
  var
    Temp30: char;

  begin
    FileMgrFindFileFiles := false;
    if (ShellDirectoryValue>1) and not (FileArea35 in [58, 92]) or (ShellDirectoryValue=0) then begin
      if FileArea34='\' then begin
        delete(ShellDirectory, 1, 1);                                 { Remove characters from the string. }
      end;
      if Letter<>#0 then begin
        ShellDirectory := Letter+':\'+ShellDirectory;
      end else begin
        ShellDirectory := copy(StarArea14, 1, 3)+ShellDirectory;
      end;
    end else if (ShellDirectoryValue=2) and (FileArea35=58) then begin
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
    UserArea95 := UserArea32;
    WriteAt(45, 3, ' Reading/Sorting ');
    for CallArea4 := 1 to 1024 do begin
      fillchar(PItems(Addr)^[CallArea4].a, 23, 0);                    { Initialise the work area. }
    end;
    Num3 := 0;
    FindFirst(ShellDirectory+'*.*', 8, PbSeArea409);
    if DosStatus=0 then begin
      Temp3 := TrimChars(HostArea53, [46]);
    end else begin
      Value7 := 0;
    end;
    FindFirst(ShellDirectory+'*.*', 55, PbSeArea409);
    if (DosStatus=0) or (DosStatus=18) then begin                     { Check the DOS return code. }
      while (DosStatus=0) and (Num3<1024) do begin
        if (FileArea44<>46) and (ord(FileArea43) and 16=16) then begin
          inc(Num3);
          PFields12(Addr)^.f[Num3].a := FileArea43;
          PFields9(Addr)^.f[Num3].a := HostArea52;
          PFields10(Addr)^.f[Num3].a := NodeArea13;
          PFields6(Addr)^.f[Num3].a := HostArea53;
        end;
        FindNext(PbSeArea409);
      end;
      FindFirst(ShellDirectory+FileArea3, 39, PbSeArea409);           { Start the directory search. }
      while (DosStatus=0) and (Num3<1024) do begin
        inc(Num3);
        PFields12(Addr)^.f[Num3].a := FileArea43;
        PFields9(Addr)^.f[Num3].a := HostArea52;
        PFields10(Addr)^.f[Num3].a := NodeArea13;
        PFields6(Addr)^.f[Num3].a := HostArea53;
        FindNext(PbSeArea409);
      end;
      if Num3=1024 then begin
        TermKeysUpdateTermKeys19('Maximum '+LongStr(1024)+' files was reached', 1);
      end;
      ScanFileMgr;
      WriteColourAt(45, 3, UserArea31, RepeatChar(196, 17));          { Display the text with its screen attribute. }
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


  procedure SetFileMgr(Arg12: byte);

  begin
    if not FileMgrFindFileFiles(Arg12) then begin
      ShellDirectory := AddBackslash(FileArea12);
      if not FileMgrFindFileFiles(Arg12) then begin
      end;
    end;
    DrawFileMgr4;
  end;


  procedure RunFileMgr8;
  var
    Value11: byte;
    Temp30: byte;
    Value13: byte;
    Value10: byte;
    Value14: byte;
    Flag: boolean;
    Num15: word;
    Num10: word;
    Num11: word;
    Num12: word;
    Temp35: TByteArray1;
    Temp36: TStr12;
    Temp37: TStr79;
    Value15: byte absolute Temp36;
    Temp38: TByteArray13 absolute Temp36;
    Temp39: TByteArray8 absolute Num12;

    procedure DrawFileMgr6;

    begin
      { Display the text with its screen attribute. }
      WriteColourAt(Value11, ord(ScreenRows)-1-1, UserArea31, RepeatChar(196, 23));
    end;


  begin
    if FileArea33 and FileArea32 then begin
      Value11 := 56;
    end else begin
      Value11 := 30;
    end;
    Value10 := 0;
    Temp36 := PFields6(Addr)^.f[FileArea5].a;
    if Value15<>12 then begin
      DrawFileMgr6;
    end else begin
      if RunStrUtil2(Temp36, '*.?LO') or (RunStrUtil2(Temp36, '*.?UT') or (RunStrUtil2(Temp36, '*.PNT') or (RunStrUtil2(
  Temp36,
    '*.REQ') or RunStrUtil2(Temp36, '*.RSP')))) then begin
        Value10 := 1;
      end;
      Value13 := 0;
      if Value10=0 then begin
        if not (Temp38[Value15] in FileArea9) then begin
          DrawFileMgr6;
          exit;
        end;
        Temp37 := copy(Temp36, Value15-1-1, 2);                       { Extract the required part of the string. }
        for Temp30 := 0 to 6 do begin
          if Temp37=UpdateApmiApmo4(copy(WeekdayNamesView[Temp30], 1, 2)) then begin
            Value10 := 1;
            Value13 := 1;
            Temp30 := 6;
          end;
        end;
      end;
      if Value10=0 then begin
        DrawFileMgr6;
      end else begin
        for Temp30 := 1 to 8 do begin
          if not (Temp38[Temp30] in FileArea9) then begin
            DrawFileMgr6;
            exit;
          end;
        end;
        fillchar(Num12, 8, 0);                                        { Initialise the work area. }
        Flag := pos('.PNT', ShellDirectory)<>0;
        Temp30 := pos('.', ShellDirectory);
        if (Temp30<>0) and ((ShellDirectoryView[Temp30+1] in FileArea9) and ((ShellDirectoryView[Temp30+1+1] in
  FileArea9) and (ShellDirectoryView[Temp30+3]
    in FileArea9))) then begin
          Value14 := 0;
          Num12 := UppercaseVideHelp(copy(ShellDirectory, Temp30+1, 3));
        end else begin
          Value14 := 1;
          Num12 := FidoArea19;
        end;
        if Flag then begin
          Temp37 := StripBackslash(ShellDirectory);
          { Extract the required part of the string. }
          Num11 := UppercaseVideHelp(copy(Temp37, GetStrUtil12('\', Temp37)+1, 4));
          Num10 := UppercaseVideHelp(copy(Temp37, GetStrUtil12('\', Temp37)+5, 4));
          Num15 := UppercaseVideHelp(copy(Temp36, 1, 8));
        end else begin
          if Value13<>0 then begin
            Temp37 := Temp36;
            Temp36 := VideHelpGetVideHelp2(PbSeArea358+(65536-UppercaseVideHelp(copy(Temp37, 1, 4))))+
  VideHelpGetVideHelp2(FileArea28+(65536-UppercaseVideHelp(copy(Temp37,
    5, 4))));
          end;
          Num11 := UppercaseVideHelp(copy(Temp36, 1, 4));
          Num10 := UppercaseVideHelp(copy(Temp36, 5, 4));             { Extract the required part of the string. }
        end;
        WriteColourAt(Value11, ord(ScreenRows)-1-1, UserArea33, ' '+PadRight(copy(TermKeysGetTermKeys9(Temp39), 1, 22),
  22));
      end;
    end;
  end;


  procedure RunFileMgr3;

  begin
    if FileArea7>1 then begin
      FileMgrUnpackDate(FileArea7, FileArea5);
      dec(FileArea7);
      dec(FileArea5);
      PositionFileMgr(1);
    end else if FileArea5>1 then begin
      FileMgrUnpackDate(FileArea7, FileArea5);
      if FileArea33 then begin
        if not FileArea32 then begin
          DispatchWindows(2, 29, 6, 52, Value4+5, 1, ord(UserArea32));
        end else begin
          DispatchWindows(2, 55, 6, 78, Value4+5, 1, ord(UserArea32));
        end;
      end else begin
        DispatchWindows(2, 29, 6, 78, Value4+5, 1, ord(UserArea32));
      end;
      dec(FileArea5);
      FileMgrUnpackDate(FileArea7, FileArea5);
      PositionFileMgr(1);
    end;
  end;


  procedure RunFileMgr4;

  begin
    if FileArea5<Num3 then begin
      if Value4>FileArea7 then begin
        FileMgrUnpackDate(FileArea7, FileArea5);
        inc(FileArea7);
        inc(FileArea5);
        PositionFileMgr(1);
      end else begin
        FileMgrUnpackDate(FileArea7, FileArea5);
        if FileArea33 then begin
          if not FileArea32 then begin
            DispatchWindows(1, 29, 6, 52, Value4+5, 1, ord(UserArea32));
          end else begin
            DispatchWindows(1, 55, 6, 78, Value4+5, 1, ord(UserArea32));
          end;
        end else begin
          DispatchWindows(1, 29, 6, 78, Value4+5, 1, ord(UserArea32));
        end;
        inc(FileArea5);
        FileMgrUnpackDate(FileArea7, FileArea5);
        PositionFileMgr(1);
      end;
    end;
  end;


  procedure FileMgrSetFileMgr(Arg12: word);
  var
    Temp30: TByteArray2;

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


  procedure FileMgrAllocBuffer;

  begin
    Value := 0;
    if TermKeysSetReset3('TERMINAT.EXT') then begin
      {$I+}while not eof(PbFiArea18) and (Value<100) do begin{$I-}
        {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
        if (PbFiArea2Ch<>#0) and ((UserArea16<>'%') and (DgroArea187=58)) then begin
          inc(Value);
          { Extract the required part of the string. }
          PItems8(Addr3)^[Value].a := UpdateApmiApmo4(TrimRight(copy(PbFiArea2, 1, 3)));
          PFields15(Addr3)^.f[Value].a := StrUtilCopyText6(PbFiArea2, 5);
          PbFiArea2 := WordAt(PFields15(Addr3)^.f[Value].a, 1);
          if (PbFiArea2Ch<>#0) and ((UserArea16<>'\') and ((ImpoArea2<>':') and (pos('\', PbFiArea2)<>0))) then begin
            PFields15(Addr3)^.f[Value].a := StarArea15+PFields15(Addr3)^.f[Value].a;
          end;
        end;
      end;
      close(PbFiArea18);
      NodeArea7 := ioresult;
    end;
  end;


  procedure DrawFileMgrName;

  begin
    UserArea95 := UserArea31;
    if FileArea33 then begin
      WriteAt(28, 5, 'Ã´ Ã'+RepeatChar(196, 21)+'ÂÂ'+RepeatChar(196, 21)+'´ Ã´');
      for CallArea4 := 6 to ord(ScreenRows)-3 do begin                { Allow for the current screen height. }
        WriteAt(53, ord(CallArea4Ch), '³³');
      end;
      WriteAt(30, ord(ScreenRows)-1-1, RepeatChar(196, 48));
      WriteAt(53, ord(ScreenRows)-1-1, 'ÁÁ');
      PutCellAttr(30, 5, UserArea33);
      PutCellAttr(77, 5, UserArea33);
      WriteColourAt(30, 4, UserArea32, 'Name              Size    Name              Size');
    end else begin
      WriteAt(28, 5, 'Ã'+RepeatChar(196, 50)+'´');
      WriteAt(76, 5, '´ Ã');
      WriteAt(53, ord(ScreenRows)-1-1, 'ÄÄ');
      { Display the text with its screen attribute. }
      WriteColourAt(30, 4, UserArea32, 'Name          Date      Time     Size Attr  -=> ');
    end;
    FileManaUpdateFileMana;
  end;


  procedure SetFileMgr2;

  begin
    if FileArea33 then begin
      FileArea32 := not FileArea32;
      FileMgrUpdateFileMgr24;
      SetFileMgr(1);
      PositionFileMgr(0);
      FileArea32 := not FileArea32;
      FileMgrUpdateFileMgr24;
      SetFileMgr(1);
    end else begin
      FileMgrUpdateFileMgr24;
      SetFileMgr(0);
      FileMgrUpdateFileMgr24;
      SetFileMgr(1);
    end;
  end;


  function PadFileMgr2(Arg12: string): byte;
  var
    Value16: byte;
    Value17: byte;
    Temp40: TStr3;
    Temp41: TStr3;
    Temp42: TByteArray4 absolute Temp40;
    Temp43: TByteArray4 absolute Temp41;

  begin
    PadFileMgr2 := 0;
    Arg12 := Arg12+'  ';
    Arg12 := copy(Arg12, 1, 3);                                       { Extract the required part of the string. }
    for Value16 := 1 to Value do begin
      Temp40 := PadRight(PItems8(Addr3)^[Value16].a, 3);
      Temp41 := Arg12;
      for Value17 := 1 to 3 do begin
        if Temp42[Value17]=63 then begin
          Temp43[Value17] := 63;
        end;
      end;
      if Temp41=Temp40 then begin
        PadFileMgr2 := Value16;
        exit;
      end;
    end;
  end;


  procedure FileMgrUpdateFileMgr25;

    procedure ScanFileMgr2;

    begin
      SetuArea12 := FileArea5+1;
      while (PFields16(Addr)^.f[SetuArea12].a<>InfoArea4) and (SetuArea12<=Num3) do begin
        inc(SetuArea12);
      end;
      if SetuArea12>Num3 then begin
        SetuArea12 := 1;
        while (PFields16(Addr)^.f[SetuArea12].a<>InfoArea4) and (SetuArea12<=Num3) do begin
          inc(SetuArea12);
        end;
      end;
      if Num3+1<>SetuArea12 then begin
        FileArea5 := SetuArea12;
        DrawFileMgr3;
      end else if ExtPArea23<>0 then begin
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


  procedure FileMgrUpdateFileMgr26;

  begin
    if FileArea33 then begin
      FileMgrUpdateFileMgr24;
      FileArea32 := not FileArea32;
      DrawFileMgr3;
      PositionFileMgr(0);
      FileMgrUpdateFileMgr24;
      FileArea32 := not FileArea32;
    end;
    DrawFileMgr3;
  end;


  procedure FileMgrSetClose;
  var
    Value11: byte;

  begin
    UpdateWindows;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-38, 5, char(CentreCol+39), char(16), ProtArea11, ProtArea11, 3, 1, ProtArea12,
  ' Favourite paths ');
    for Value11 := 1 to 10 do begin
      WriteColourAt(2, Value11, ProtArea12, copy(NumberField(word(Value11), 2), 2, 1));
      WriteAt(5, Value11, Temp17[Value11]);
    end;
    LastKey := ScreSaveGetScreSave;
    if LastKey=27 then begin
      LastKey := 0;
    end;
    CloseWindow;
    UpdateWindows2;
  end;


begin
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
  Value4 := ord(ScreenRows)-8;                                        { Allow for the current screen height. }
  FileArea16 := FileArea39;
  getmem(Addr3, 6500);
  FileMgrAllocBuffer;
  if StarArea22<>0 then begin
    ShellDirectory := AddBackslash(FileArea12);
  end;
  if Arg2=0 then begin
    if FileArea32 then begin
      FileMgrUpdateFileMgr24;
    end;
    FileArea32 := false;
    if SetuArea91=0 then begin
      ShellDirectory := AddBackslash(FileArea12);
    end else if (FileArea24<>92) and (FileArea25<>58) then begin
      ShellDirectory := StarArea15+SetuArea91View;
    end else begin
      ShellDirectory := SetuArea91View;
    end;
  end;
  fillchar(Value8, 26, 0);                                            { Initialise the work area. }
  Value8 := 1;
  Temp18.f := 1;
  SetFileMgr2;
  for CallArea5 := 3 to 26 do begin
    CallArea6 := longint(1) shl CallArea5;
    if PbSeArea58 and CallArea6<>0 then begin
      if FaxTablGetFaxTabl4(CallArea5Value)<>(-1) then begin
        Temp16[CallArea5Word] := 1;
      end else begin
        Temp16[CallArea5Word] := 0;
      end;
    end;
  end;
  DrawFileMgr4;
  assign(Temp19, StarArea14+'FAV');                                   { Associate the file with its DOS name. }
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
    if SetuArea42<>0 then begin
      WriteColourAt(30, ord(ScreenRows)-1-1, ModeArea39, 'Q = Quiet');
    end else begin
      RunFileMgr8;
    end;
    StartClock(6);
    UserArea6 := 1;
    LastKey := 0;
    repeat
      if (ExtPArea23<>0) and (WinPickGetWinPick20 and WinPickGetWinPick21) or (ExtPArea23=0) and GetWinPick4 then begin
        FileMgrSetClose;
      end;
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;                               { Check the keyboard input. }
      end;
      TaskEnvUpdateTaskEnv5;
    until LastKey<>0;
    if (LastKey>=48) and (LastKey<=57) then begin
      if LastKey=48 then begin
        inc(LastKey, 10);
      end;
      ShellDirectory := Temp17[LastKey-48];
      FileArea := 0;
      FileArea5 := 1;
      FileArea7 := 1;
      SetFileMgr(1);
      LastKey := 0;                                                   { Check the keyboard input. }
    end else if (LastKey>=1) and ((LastKey<=26) and WinPickGetWinPick19) then begin
      getdir(ord(LastKeyCh), ShellDirectory);
      ShellDirectory := AddBackslash(ShellDirectory);
      FileArea := 0;
      FileArea5 := 1;
      FileArea7 := 1;
      SetFileMgr(1);
      LastKey := 0;
    end else if (Arg2=0) and ((LastKey=13) and (ord(PFields12(Addr)^.f[FileArea5].a) and 16=16)) then begin
      CallArea4 := 0;
      for SetuArea12 := 1 to Num3 do begin
        if PItems(Addr)^[SetuArea12].a then begin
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
        SetuArea12 := PadFileMgr2(PbFiArea2);
        if SetuArea12<>0 then begin
          PbFiArea2 := PFields15(Addr3)^.f[SetuArea12].a;
          { Locate the text in the string. }
          if pos('@LIST', UpdateApmiApmo4(PbFiArea2))<>0 then begin
            FileViewGetFileView3(ShellDirectory+PFields6(Addr)^.f[FileArea5].a, 0, false, 0);
          end else if pos('@PKTVIEW', UpdateApmiApmo4(PbFiArea2))<>0 then begin
            PktViewUpdatePktView2(ShellDirectory+PFields6(Addr)^.f[FileArea5].a);
          end else begin
            FileArea46 := PFields7(Addr2)^.f[FileArea6];
            FileArea47 := PFields6(Addr)^.f[FileArea5].a;
            NodeArea15 := StripBackslash(FileArea36);
            NodeArea17 := StripBackslash(ShellDirectory);
            FileArea11 := ShellDirectory+PFields6(Addr)^.f[FileArea5].a;
            ChangeFaxTabl(ShellDirectory);
            if RunExternalProgram('', FileMgrWriteWrite(PFields15(Addr3)^.f[SetuArea12].a), 0, 0, 0) then begin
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
          if SetuArea42<>0 then begin
            FileArea40 := not FileArea40;
            if FileArea40 then begin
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
            dec(FileArea5, Value4);
            if FileArea5<1 then begin
              FileArea5 := 1;
            end;
            FileArea7 := 1;
            DrawFileMgr3;
          end;
        end;
        337: begin
          if FileArea5<Num3 then begin
            inc(FileArea5, Value4);
            if FileArea5>Num3 then begin
              FileArea5 := Num3;
            end;
            if Value4<Num3 then begin
              FileArea7 := Value4;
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
            if Value4<Num3 then begin
              FileArea7 := Value4;
            end else begin
              FileArea7 := Num3;
            end;
            FileArea5 := Num3;
            DrawFileMgr3;
          end;
        end;
        331: begin
          if (ShellDirectoryValue>3) or (ShellDirectoryValue<>0) and (FileArea35<>58) then begin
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
                  if CnstArea110View[CallArea4].a=PbFiArea2 then begin
                    FileArea7 := CnstArea109View2[CallArea4].a;
                    CnstArea110View2[CallArea4].a := 0;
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
            CnstArea110View[FileArea].a := PFields6(Addr)^.f[FileArea5].a;
            CnstArea109View2[FileArea].a := FileArea7Value;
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
          PositionFileMgr(0);
          FileArea32 := not FileArea32;
          FileMgrUpdateFileMgr24;
          DrawFileMgrName;
          UpdateFileMana;
          DrawFileMgr4;
          DrawFileMgr5;
          if FileArea33 then begin
            DrawFileMgr;
            if FileArea34 in ['A'..'B'] then begin
              SetFileMgr(1);
            end else begin
              PositionFileMgr(1);
            end;
          end else if FileArea34 in ['A'..'B'] then begin
            SetFileMgr(1);
          end else begin
            DrawFileMgr3;
          end;
          ChangeFaxTabl(ShellDirectory);
        end;
        338, 32: begin
          if StarArea11=1 then begin
            ShowDialogsConfiguration;
          end else if (Num3>0) and (GetDialogs2(XferArea2) and (Arg2=0) or (Arg2=1)) then begin
            if ord(PFields12(Addr)^.f[FileArea5].a) and 16<>16 then begin
              PItems(Addr)^[FileArea5].a := not PItems(Addr)^[FileArea5].a;
              DrawFileMgr;
              FileMgrUnpackDate(FileArea7, FileArea5);
              PositionFileMgr(1);
            end;
            { Locate the text in the string. }
            if PItems(Addr)^[FileArea5].a and (pos('.GIF', PFields6(Addr)^.f[FileArea5].a)<>0) then begin
              FileArea46 := PFields6(Addr)^.f[FileArea5].a;
            end else begin
              FileArea46Value := 0;
            end;
            if FileArea23<>0 then begin
              RunFileMgr4;
            end;
            if not GetScreSave and ((FileArea46Value<>0) and FileMgrReadBlock(FileArea46)) then begin
              if FileArea33 and FileArea32 then begin
                CallArea4 := 56;
              end else begin
                CallArea4 := 30;
              end;
              { Display the text with its screen attribute. }
              WriteColourAt(ord(CallArea4Ch), ord(ScreenRows)-1-1, UserArea33, ' '+Temp22+Temp23.f+' '+LongStr(Num6)+'x'+
    LongStr(Num5)+'x'+LongStr(Num7)+' ');
              while not GetScreSave do begin
                TaskEnvUpdateTaskEnv5;
              end;
              WriteColourAt(ord(CallArea4Ch), ord(ScreenRows)-1-1, UserArea31, RepeatChar(196, 23));
            end;
          end;
        end;
        83, 115: begin
          inc(FileArea30);
          if FileArea30>#5 then begin
            FileArea30 := chr(1);
          end;
          UpdateFileMana;
          if FileArea30=#5 then begin
            SetFileMgr(1);
          end else begin
            ScanFileMgr;
            DrawFileMgr3;
          end;
        end;
        84, 116: begin
          SetuArea12 := DrawWinPick4(22, 14, ord(UserArea33), SetuArea20, 5, 65535, FileArea16);
          if FileArea16<1 then begin
            FileArea16 := 1;
          end;
          FileArea39 := FileArea16;
          WriteAt(22, 14, NumberField(FileArea16, 5));
          DrawFileMgr3;
        end;
        75, 107: begin
          PbFiArea2 := FileArea3;
          SetuArea12 := GetTermEng3(8, 2, 12, PbFiArea2);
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
            WinPArea8 := 0;
            SetuArea12 := GetTermEng3(27, 2, 51, PbFiArea2);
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
            OpenWindow(CentreCol-18, 6, char(CentreCol+18), char(13), UserArea31, UserArea32, 3, 1, HostArea11, ' '+
  PFields6(Addr)^.f[FileArea5].a+' ');
            UserArea95 := UserArea32;
            WriteAt(2, 1, 'Read only');
            WriteAt(2, 2, 'Hidden');
            WriteAt(2, 3, 'System');
            WriteAt(2, 4, 'Archive');
            WriteAt(2, 5, 'Time');
            WriteAt(2, 6, 'Date');
            UserArea95 := UserArea31;
            ProcessWindows(12, 1, 12, 6, ord(UserArea12));
            WriteAt(12, 0, UserArea8);
            WriteAt(12, 7, UserArea9);
            UserArea95 := UserArea33;
            FileArea14 := PFields12(Addr)^.f[FileArea5].a;
            if ord(FileArea14) and 16=16 then begin
              SessArea9 := chr(4);
            end else begin
              SessArea9 := chr(6);
            end;
            CallArea5 := PFields9(Addr)^.f[FileArea5].a;
            ProtArea3 := 1;
            repeat
              WriteAt(14, 1, OnOff(ord(FileArea14) and 1=1));
              WriteAt(14, 2, OnOff(ord(FileArea14) and 2=2));
              WriteAt(14, 3, OnOff(ord(FileArea14) and 4=4));
              WriteAt(14, 4, OnOff(ord(FileArea14) and 32=32));
              { Separate the DOS date and time. }
              UnpackTime(PFields9(Addr)^.f[FileArea5].a, EmsiArea3);
              PbFiArea2 := ZeroPad(EmsiArea5, 2)+MenuArea3+ZeroPad(EmsiArea6, 2)+MenuArea3+ZeroPad(EmsiArea7, 2);
              WriteAt(14, 5, PbFiArea2);
              ImpoArea3 := ZeroPad(EmsiArea3, 4)+NodeArea6+ZeroPad(HostArea54, 2)+NodeArea6+ZeroPad(EmsiArea4, 2);
              WriteAt(14, 6, ImpoArea3);
              LastKey := PickItem(1, ord(SessArea9), ProtArea3, ord(UserArea34), 1, 11, 0);
              if LastKey<>27 then begin
                case ProtArea3 of
                  1: begin
                    if ord(FileArea14) and 1=1 then begin
                      FileArea14 := char(ord(FileArea14) and 254);
                    end else begin
                      FileArea14 := char(ord(FileArea14) or 1);
                    end;
                  end;
                  2: begin
                    if ord(FileArea14) and 2=2 then begin
                      FileArea14 := char(ord(FileArea14) and 253);
                    end else begin
                      FileArea14 := char(ord(FileArea14) or 2);
                    end;
                  end;
                  3: begin
                    if ord(FileArea14) and 4=4 then begin
                      FileArea14 := char(ord(FileArea14) and 251);
                    end else begin
                      FileArea14 := char(ord(FileArea14) or 4);
                    end;
                  end;
                  4: begin
                    if ord(FileArea14) and 32=32 then begin
                      FileArea14 := char(ord(FileArea14) and 223);
                    end else begin
                      FileArea14 := char(ord(FileArea14) or 32);
                    end;
                  end;
                  5, 6: begin
                    if ProtArea3=5 then begin
                      { Check the keyboard input. }
                      LastKey := GetTermEng3(14, 5, 8, PbFiArea2);
                    end else begin
                      LastKey := GetTermEng3(14, 6, 10, ImpoArea3);
                    end;
                    if LastKey=13 then begin
                      if ProtArea3=5 then begin
                        EmsiArea5 := LeadingNumber(copy(PbFiArea2, 1, 2));
                        EmsiArea6 := LeadingNumber(copy(PbFiArea2, 4, 2));
                        EmsiArea7 := LeadingNumber(copy(PbFiArea2, 7, 2));
                      end else begin
                        { Extract the required part of the string. }
                        EmsiArea3 := LeadingNumber(copy(ImpoArea3, 1, 4));
                        HostArea54 := LeadingNumber(copy(ImpoArea3, 6, 2));
                        EmsiArea4 := LeadingNumber(copy(ImpoArea3, 9, 2));
                      end;
                      PackTime(EmsiArea3, PFields9(Addr)^.f[FileArea5].a);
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
            if (PFields12(Addr)^.f[FileArea5].a<>FileArea14) or (PFields9(Addr)^.f[FileArea5].a<>CallArea5) then begin
              assign(ImpoArea12, ShellDirectory+PFields6(Addr)^.f[FileArea5].a);
              SetFAttr(ImpoArea12Value, byte(ord(FileArea14) and 239));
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
              PbFiArea2 := FileArea36+PFields6(Addr)^.f[FileArea5].a;
              if TermKeysGetTermKeys31(PbFiArea2, ' Enter filename or path to copy file to (PRN) ', 0) then begin
                FileArea13 := 0;
                DialArea7 := false;
                if ChangeCostComp(PbFiArea2) then begin
                  PbFiArea2 := AddBackslash(PbFiArea2)+PFields6(Addr)^.f[FileArea5].a;
                end;
                { Check the DOS return code. }
                if ImpoArea and (((DosStatus=0) or ((DosStatus=18) or (DosStatus=3))) and (not SetCostComp(ShellDirectory+
  PFields6(
    Addr)^.f[FileArea5].a, PbFiArea2, PbFiArea) and (FileArea34=copy(FExpand(PbFiArea2), 1, 1)))) then begin
                  assign(ImpoArea12, ShellDirectory+PFields6(Addr)^.f[FileArea5].a);
                  FindFirst(PbFiArea2, 32, PbSeArea409);
                  if DosStatus=0 then begin
                    if ConfirmChoice('Overwrite: '+PbFiArea2, 0, 1) then begin
                      assign(FileArea45, PbFiArea2);
                      erase(FileArea45);
                      rename(ImpoArea12, PbFiArea2);
                    end;
                  end else begin
                    rename(ImpoArea12, PbFiArea2);                    { Change the DOS filename. }
                  end;
                  NodeArea7 := ioresult;
                  if NodeArea7<>0 then begin
                    TermKeysUpdateTermKeys19(FormatDialogsError(NodeArea7), 1);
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
              PbFiArea2 := FileArea36;
              PbFiArea := LastKey;                                    { Check the keyboard input. }
              if TermKeysGetTermKeys31(PbFiArea2, ' Enter path to copy/move tagged files to ', 0) then begin
                PbFiArea2 := AddBackslash(FExpand(PbFiArea2));
                CallArea4 := Num3;
                LastKey := 0;
                FileArea13 := 0;
                DialArea7 := false;
                HostArea6 := 1;
                while (LastKey<>27) and (CallArea4>=1) do begin
                  if PItems(Addr)^[CallArea4].a then begin
                    if ImpoArea and ((ShellDirectory<>PbFiArea2) and (not SetCostComp(ShellDirectory+PFields6(
  Addr)^.f[CallArea4].a, PbFiArea2+PFields6(
    Addr)^.f[CallArea4].a, IemsArea2) and (FileArea34=copy(FExpand(PbFiArea2), 1, 1)))) then begin
                      { Associate the file with its DOS name. }
                      assign(ImpoArea12, ShellDirectory+PFields6(Addr)^.f[CallArea4].a);
                      rename(ImpoArea12, PbFiArea2+PFields6(Addr)^.f[CallArea4].a);
                      NodeArea7 := ioresult;
                      if NodeArea7<>0 then begin
                        assign(FileArea45, PbFiArea2+PFields6(Addr)^.f[CallArea4].a);
                        if FileArea13<>0 then begin
                          erase(FileArea45);
                          rename(ImpoArea12, PbFiArea2+PFields6(Addr)^.f[CallArea4].a);
                          NodeArea7 := ioresult;
                        end else begin
                          NodeArea7 := 0;
                          UserArea18 := 79;
                          ModeArea24 := 65;
                          UserArea19 := 83;
                          FileArea14 := ShowDialogs2(PbFiArea2+PFields6(Addr)^.f[CallArea4].a+' exists', 'Overwrite',
  'Overwrite all',
    'Skip', 0, 1);
                          case FileArea14 of
                            #0: begin
                              LastKey := 27;                          { Check the keyboard input. }
                            end;
                            #1: begin
                              erase(FileArea45);
                              rename(ImpoArea12, PbFiArea2+PFields6(Addr)^.f[CallArea4].a);
                              NodeArea7 := ioresult;
                            end;
                            #2: begin
                              FileArea13 := 1;
                              erase(FileArea45);
                              { Change the DOS filename. }
                              rename(ImpoArea12, PbFiArea2+PFields6(Addr)^.f[CallArea4].a);
                              NodeArea7 := ioresult;
                            end;
                            #3: begin
                              LastKey := 0;
                            end;
                          end;
                        end;
                      end;
                      if NodeArea7<>0 then begin
                        TermKeysUpdateTermKeys19(FormatDialogsError(NodeArea7), 1);
                      end;
                    end else begin
                      FidoArea9 := RunDialogs(ShellDirectory+PFields6(Addr)^.f[CallArea4].a, PbFiArea2+PFields6(
  Addr)^.f[CallArea4].a, pointer(PFields10(
    Addr)^.f[CallArea4].a), HostArea6);
                      HostArea6 := 0;
                      { Check the keyboard input. }
                      if FidoArea9 and ((LastKey<>27) and (ImpoArea and ((PbFiArea=77) or (PbFiArea=109)))) then begin
                        FileMgrSetFileMgr(CallArea4);
                      end;
                    end;
                  end;
                  dec(CallArea4);
                end;
                if HostArea6=0 then begin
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
          FileArea33 := not FileArea33;
          DrawFileMgrName;
          FileMgrUpdateFileMgr26;
        end;
        339, 68, 100: begin
          if Num3>0 then begin
            if Num=0 then begin
              if ord(PFields12(Addr)^.f[FileArea5].a) and 16<>16 then begin
                if ConfirmChoice('Delete '+PFields6(Addr)^.f[FileArea5].a, 0, 1) then begin
                  FileMgrSetFileMgr(FileArea5);
                  if ShellDirectory=FileArea36 then begin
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
              if ShellDirectory=FileArea36 then begin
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
            if KeysArea36<>58 then begin
              PbFiArea2 := StarArea15;
            end;
            if ReportDialogsEditor(PbFiArea2+SetuArea96+'TERMINAT.EXT') then begin
            end;
          end else if ReportDialogsEditor(StarArea14+'EXT') then begin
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
              HostArea55 := copy(ShellDirectory, CallArea4, 255);     { Extract the required part of the string. }
              delete(ShellDirectory, CallArea4, 255);
              ShellDirectory := AddBackslash(ShellDirectory);
              FileArea7 := 1;
              FileArea5 := 1;
              SetFileMgr(1);
              for CallArea4 := 1 to Num3 do begin
                if HostArea55=PFields6(Addr)^.f[CallArea4].a then begin
                  if Arg2<>0 then begin
                    PItems(Addr)^[CallArea4].a := true;
                  end else if (Arg2=0) and (CnstArea36View[XferArea2].a<>0) then begin
                    PItems(Addr)^[CallArea4].a := true;
                  end;
                  FileArea5 := CallArea4;
                  if Value4>=Num3 then begin
                    FileArea7 := FileArea5;
                  end else if word(Value4)<=Num3-FileArea5 then begin
                    FileArea7 := 1;
                  end else begin
                    FileArea7 := word(Value4)-(Num3-FileArea5);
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
          if StarArea22=0 then begin
            TermKeysUpdateTermKeys18('Sending '+PFields6(Addr)^.f[FileArea5].a+'+Space');
            TermEngWriteWrite10(PFields6(Addr)^.f[FileArea5].a+' ', 0);
            WaitTicks(15);
            CloseWindow;
          end;
        end;
        79, 111, 303: begin
          PbFiArea2 := PFields6(Addr)^.f[FileArea5].a;
          UserArea6 := 0;
          if TermKeysGetTermKeys30(PbFiArea2, ' DOS command, !M=Swap,!F,!F2=File,!D,!D2=Dir ', 73, SetuArea)=13 then begin
            FileArea46 := PFields7(Addr2)^.f[FileArea6];
            FileArea47 := PFields6(Addr)^.f[FileArea5].a;
            NodeArea15 := StripBackslash(FileArea36);
            NodeArea17 := StripBackslash(ShellDirectory);
            FileArea11 := ShellDirectory+PFields6(Addr)^.f[FileArea5].a;
            if RunExternalProgram('', FileMgrWriteWrite(PbFiArea2), 0, 1, 0) then begin
              getdir(0, ShellDirectory);                              { Save the current directory. }
              ShellDirectory := AddBackslash(ShellDirectory);
              SetFileMgr2;
            end;
          end;
          UserArea6 := 1;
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
              FileArea46 := PFields7(Addr2)^.f[FileArea6];
              FileArea47 := PFields6(Addr)^.f[FileArea5].a;
              NodeArea15 := StripBackslash(FileArea36);
              NodeArea17 := StripBackslash(ShellDirectory);
              FileArea11 := ShellDirectory+PFields6(Addr)^.f[FileArea5].a;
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
                  for SetuArea12 := 1 to Num4 do begin
                    if PFields6(Addr)^.f[CallArea4].a=PFields7(Addr2)^.f[SetuArea12] then begin
                      PItems(Addr)^[CallArea4].a := false;
                    end;
                  end;
                end;
              end;
              for CallArea4 := 1 to Num4 do begin
                if PItems2(Addr2)^[CallArea4].a<>0 then begin
                  for SetuArea12 := 1 to Num3 do begin
                    if PFields7(Addr2)^.f[CallArea4]=PFields6(Addr)^.f[SetuArea12].a then begin
                      PItems2(Addr2)^[CallArea4].a := 0;
                    end;
                  end;
                end;
              end;
            end else begin
              for CallArea4 := 1 to Num3 do begin
                if ord(PFields12(Addr)^.f[CallArea4].a) and 16<>16 then begin
                  for SetuArea12 := 1 to Num4 do begin
                    if PFields6(Addr)^.f[CallArea4].a=PFields7(Addr2)^.f[SetuArea12] then begin
                      PItems(Addr)^[CallArea4].a := true;
                    end;
                  end;
                end;
              end;
              for CallArea4 := 1 to Num4 do begin
                if PFields22(Addr2)^.f[CallArea4].a and 16<>16 then begin
                  for SetuArea12 := 1 to Num3 do begin
                    if PFields7(Addr2)^.f[CallArea4]=PFields6(Addr)^.f[SetuArea12].a then begin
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
          ShellDirectory := FileArea36;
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
  UserArea6 := 0;
  rewrite(Temp19, 610);
  if ioresult=0 then begin                                            { Check the file operation. }
    {$I+}write(Temp21, Temp20); {$I-}
    {$I+}close(Temp19); {$I-}
  end;
end;


procedure ChangeFileMgr(Arg2: byte);
var
  Flag2: boolean;

begin
  Flag2 := EngArea31;
  EngArea31 := false;
  if not TermKeysGetTermKeys22(4) then begin
    exit;
  end;
  FileArea10 := 0;
  RunFileMgr7(Arg2);
  if StarArea22=0 then begin
    chdir(copy(StarArea14, 1, StarArea14Value-10));                   { Change working directory. }
    NodeArea7 := ioresult;
  end else if not ChangeFaxTabl(ShellDirectory) then begin
    ChangeFaxTabl(FileArea36);
  end;
  FileArea10 := 1;
  EngArea31 := Flag2;
end;

end.
