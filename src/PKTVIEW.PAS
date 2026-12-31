{ PKT viewer. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit PktView;
interface
uses Imports;
procedure PktViewUpdatePktView2(Arg4: string);
implementation

{ Write "packing" and other text. }
procedure PktViewUpdatePktView2(Arg4: string);
var
  Temp: TByteArray14;  { temp }
  Total: longint;  { total }
  Temp2: TByteArray26;  { temp2 }
  Temp3: TByteArray128;  { temp3 }
  Temp4: TByteArray128;  { temp4 }
  Num: word;
  Num2: word;
  Num3: word;
  Temp5: string;  { temp5 }
  Temp6: TByteArray20;  { temp6 }
  Num4: word;
  Num5: word;
  Temp7: TByteArray34;  { temp7 }
  Addr: pointer;  { addr }
  Num6: word;
  Temp8: TStr71;  { temp8 }
  Temp9: TStr35;  { temp9 }
  Temp10: TStr35;  { temp10 }
  Temp11: TByteArray32;  { temp11 }
  Num7: word;
  Num8: word;
  Temp12: TStr3;  { temp12 }
  Value: byte;
  Temp13: TByteArray1;  { temp13 }
  Total2: longint;  { total2 }
  Num9: word;
  Num10: word;
  Num11: word;
  Num12: word;
  Num13: word;
  Num14: word;
  Num15: word;
  Num16: word;
  Total3: longint;  { total3 }
  Addr2: pointer;  { addr2 }
  Flag: boolean;  { boolean for PktViewUpdatePktView2 }
  Flag2: boolean;  { boolean for PktViewUpdatePktView2 }
  Temp14: TFields4 absolute Temp3;
  Value2: byte absolute Temp12;
  Value3: byte absolute Temp5;
  Temp15: TFields4 absolute Temp4;

  { Call WriteColourAt and WriteAt. }
  procedure PktViewUpdateBaud;

  begin
    UserArea76 := chr(0);
    with PView(@Temp7)^ do begin
      { Display the text with its screen attribute. }
      WriteColourAt(1, 1, ProtArea10, RepeatChar(196, ord(ScreenCols)));
      WriteAt(7, 1, 'Â');
      WriteAt(1, 2, ' From ³ '+LongStr(FieldIndex)+':'+LongStr(FieldIndex2)+'/'+LongStr(FieldIndex3)+'.'+LongStr(
    FieldWord));
      WriteAt(1, 3, ' To   ³ '+LongStr(FieldIndex4)+':'+LongStr(FieldIndex5)+'/'+LongStr(FieldIndex6)+'.'+LongStr(
    FieldWord2));
      WriteAt(40, 2, 'Time: '+ZeroPad(Num12, 2)+'-'+MonthAbbrevView[Num13]+'-'+ZeroPad(Num14, 4)+' '+ZeroPad(Num11,
    2)+':'+ZeroPad(Num10, 2)+':'+ZeroPad(Num9, 2));
      WriteAt(40, 3, 'Baud: '+NumberField(FieldWord3, 5)+'    Password: '+FieldData);
      WriteAt(1, 4, RepeatChar(196, ord(ScreenCols)));
      WriteAt(7, 4, 'Å');
    end;
    ColourRect(8, 2, ord(ScreenCols), 3, ord(NodeArea11));
    WriteColourAt(1, ord(ScreenRows), ScrArea17, PadRight(            { Display the text with its screen attribute. }
    ' Esc=Exit   Cur-right/left=Prev/Next  Enter=More  DEL=Toggle delete  H=Hex', ord(ScreenCols)));
  end;


  { Read a block from Temp14. }
  procedure UpdatePktView(Arg12: longint);
  var
    Num17: word;
    Temp16: TByteArray1024;  { temp16 }
    Temp17: TItems3 absolute Temp16;

    { Read a block from Temp14. }
    function PktViewReadReset: char;

    begin
      inc(Num17);
      if Num17>Num2 then begin
        blockread(Temp14, Temp16, 1024, Num2);                        { Read the next block. }
        Num17 := 1;
        if Num2=0 then begin
          PktViewReadReset := chr(0);
        end else begin
          PktViewReadReset := char(Temp17[Num17]);
        end;
      end else begin
        PktViewReadReset := char(Temp17[Num17]);
      end;
    end;


  begin
    reset(Temp14, 1);                                                 { Open an existing file. }
    seek(Temp14, Arg12);
    blockread(Temp14, Num7, 34);
    if ioresult=0 then begin
      if Num7=2 then begin
        Num8 := 0;
        fillchar(PByte(Addr)^, 65000, 0);
        Value2 := 0;
        Num17 := 1024;
        Num2 := 1024;
        repeat
          inc(Num8);
          PItems2(Addr)^[Num8] := PktViewReadReset;
          if (Value2=0) and (PItems2(Addr)^[Num8]=#2) then begin
            Temp12 := #2;
          end else if (Temp12=#2) and (PItems2(Addr)^[Num8]=#0) then begin
            Temp12 := #2#0;
          end;
        until (Num2=0) or ((Temp12=#2#0) or (Num8=65000));
        if Temp12<>#2#0 then begin
          Value2 := 0;
        end;
        Num := 1;
        Value3 := 0;
        while PItems2(Addr)^[Num]<>#0 do begin
          Temp5 := Temp5+PItems2(Addr)^[Num];
          inc(Num);
        end;
        Temp9 := Temp5;
        Value3 := 0;
        inc(Num);
        while PItems2(Addr)^[Num]<>#0 do begin
          Temp5 := Temp5+PItems2(Addr)^[Num];
          inc(Num);
        end;
        Temp10 := Temp5;
        Value3 := 0;
        inc(Num);
        while PItems2(Addr)^[Num]<>#0 do begin
          Temp5 := Temp5+PItems2(Addr)^[Num];
          inc(Num);
        end;
        Temp8 := Temp5;
        inc(Num);
        Num6 := Num8-Num-1;
        move(PItems2(Addr)^[Num], PByte(Addr)^, Num8-Num-1);          { Copy the data to the destination. }
      end;
      close(Temp14);
      if ioresult=0 then begin
      end;
    end;
  end;


  { Update UserArea76, Temp5, Total4 and call WindowsUpdateWindows43. }
  procedure PktViewUpdatePktView;
  var
    Num17: word;
    Num18: word;
    Num19: word;
    Num20: word;
    Num21: word;
    Num22: word;
    Num23: word;
    Num24: word;
    Num25: word;
    Total4: longint;  { total4 }
    Idx: integer;
    Idx2: integer;
    Value4: byte absolute Idx;
    Num26: word absolute Total4;
    Value5: byte absolute Idx2;

    { Update Arg13. }
    function GetPktView(var Arg13: openstring): boolean;

    begin
      GetPktView := false;
      byte(Arg13[0]) := 0;
      while (PItems2(Addr)^[Num25]<>#1) and (Num25<Num6) do begin
        inc(Num25);
      end;
      if PItems2(Addr)^[Num25]=#1 then begin
        inc(Num25);
        while not (PItems2(Addr)^[Num25] in [#10, #13]) and (byte(Arg13[0])<250) do begin
          GetPktView := true;
          Arg13 := Arg13+PItems2(Addr)^[Num25];
          inc(Num25);
        end;
      end;
    end;


    { Write "packing" and other text. }
    procedure PktViewReadClose;
    var
      Num27: word;
      Temp18: TByteArray1;  { temp18 }
      Temp19: TStr80;  { copy result }
      Temp20: TByteArray1;  { temp20 }
      Temp21: TStr80;  { argument to delete }
      Value6: byte absolute Temp21;
      Value7: byte absolute Temp19;

    begin
      { Display the text with its screen attribute. }
      WriteColourAt(ord(ScreenCols)-9, 2, NodeArea11, NumberField(Num15, 4)+'/'+LongStr(Num16));
      WriteAt(1, ord(ScreenRows), ' ');
      WriteAt(38, ord(ScreenRows), ' ');
      WriteAt(49, ord(ScreenRows), ' ');
      WriteAt(ord(ScreenCols), ord(ScreenRows), ' ');
      WindowsUpdateWindows43(char(1), char(9), ScreenCols, char(ord(ScreenRows)-1), UserArea28, 32);
      Idx := 9;
      Idx2 := 1;
      UserArea76 := UserArea28;
      while (Num6>Total4) and (ord(ScreenRows)-1>Idx) do begin
        if Flag2 then begin
          { Extract the required part of the string. }
          Temp19 := copy(VideHelpGetVideHelp(Total4-1), 3, 6)+'    ';
          Value6 := 0;
          for Num27 := 0 to 7 do begin
            Temp19 := Temp19+VideHelpGetVideHelp3(ord(PItems2(Addr)^[Num27+Total4]))+' ';
            Temp21 := Temp21+PItems2(Addr)^[Num27+Total4];
          end;
          Temp19 := Temp19+'- ';
          for Num27 := 8 to 15 do begin
            Temp19 := Temp19+VideHelpGetVideHelp3(ord(PItems2(Addr)^[Num27+Total4]))+' ';
            Temp21 := Temp21+PItems2(Addr)^[Num27+Total4];
          end;
          inc(Total4, 16);
          if Num6<Total4 then begin
            delete(Temp19, word(Value7)-(Total4-Num6)*3, 255);        { Remove characters from the string. }
            delete(Temp21, word(Value6)-(Total4-Num6)+1, 255);
          end;
          WriteColourAt(1, Value4, UserArea28, PadRight(Temp19, 64)+PadRight(Temp21, 16));
          ColourRect(1, Value4, 6, Value4, ord(SetuArea17));
          ColourRect(64, Value4, 80, Value4, ord(ModeArea37));
          inc(Idx);
        end else begin
          if not (PItems2(Addr)^[Num26] in [#10, #13]) then begin
            if PItems2(Addr)^[Num26]=#1 then begin
              UserArea76 := SetuArea17;
            end;
            WriteAt(Value5, Value4, PItems2(Addr)^[Num26]);
            inc(Idx2);
          end else begin
            UserArea76 := UserArea28;
            if PItems2(Addr)^[Num26]=#10 then begin
              inc(Total4, 1);
            end else if PItems2(Addr)^[Num26]=#13 then begin
              if PItems2(Addr)^[Total4+1]=#10 then begin
                inc(Total4, 1);
              end;
              inc(Idx);
              Idx2 := 1;
            end;
          end;
          inc(Total4, 1);
        end;
        if ord(ScreenCols)<Idx2 then begin                            { Allow for the width of the current screen. }
          inc(Idx);
          Idx2 := 1;
        end;
      end;
      if Num6<=Total4 then begin
        WriteColourAt(1, ord(ScreenRows), ScrArea17, #25);
        WriteAt(38, ord(ScreenRows), #25);
        WriteAt(49, ord(ScreenRows), #25);
        WriteAt(ord(ScreenCols), ord(ScreenRows), #25);
      end else if LastKey=13 then begin
        LastKey := 333;                                               { Check the keyboard input. }
      end;
    end;


  begin
    WindowsUpdateWindows43(char(1), char(5), ScreenCols, char(7), ProtArea10, 32);
    UserArea76 := ProtArea10;
    with PView2(@Num7)^ do begin
      WriteAt(1, 5, ' From ³ '+FieldText);
      WriteAt(59, 5, copy(FieldData2, 1, 20));
      WriteAt(1, 6, ' To   ³ '+FieldText2);
      WriteAt(1, 7, ' Subj ³ '+FieldText3);
      WriteAt(1, 8, RepeatChar(196, ord(ScreenCols)));
      WriteAt(7, 8, 'Á');
      ColourRect(8, 5, ord(ScreenCols), 7, ord(NodeArea11));
      Num17 := Num5;
      Num18 := FieldWord4;
      Num19 := FieldWord5;
      Num20 := 0;
      Num21 := Num4;
      Num22 := FieldWord6;
      Num23 := FieldWord7;
      Num24 := 0;
      Num25 := 1;
      while GetPktView(Temp5) do begin
        if pos('FMPT', UpdateApmiApmo4(Temp5))<>0 then begin          { Locate the text in the string. }
          Num20 := LeadingNumber(WordAt(Temp5, 2));
        end else if pos('INTL', UpdateApmiApmo4(Temp5))<>0 then begin
          Num21 := LeadingNumber(copy(WordAt(Temp5, 2), 1, 4));
          Num17 := LeadingNumber(copy(WordAt(Temp5, 3), 1, 4));
        end else if pos('MSGID', UpdateApmiApmo4(Temp5))<>0 then begin
          Temp5 := WordAt(Temp5, 2);
          if pos('.', Temp5)<>0 then begin
            Num20 := LeadingNumber(copy(Temp5, pos('.', Temp5)+1, 5));
          end;
        end else if pos('TOPT', UpdateApmiApmo4(Temp5))<>0 then begin
          Num24 := LeadingNumber(WordAt(Temp5, 2));
        end;
      end;
      { Display the text with its screen attribute. }
      WriteColourAt(40, 5, NodeArea11, LongStr(Num17)+':'+LongStr(Num18)+'/'+LongStr(Num19)+'.'+LongStr(Num20));
      WriteAt(40, 6, LongStr(Num21)+':'+LongStr(Num22)+'/'+LongStr(Num23)+'.'+LongStr(Num24));
    end;
    Total4 := 1;
    PktViewReadClose;
    repeat
      if PFields2(Addr2)^.f[Num15].a then begin
        WriteColourAt(71, 8, char(ord(ScrArea17) or 128), ' DELETED ');
      end else begin
        WriteColourAt(71, 8, ProtArea10, 'ÄÄÄÄÄÄÄÄÄ');
      end;
      LastKey := GetWinPick10(ScreSaveGetScreSave);                   { Check the keyboard input. }
      if (LastKey<>27) and ((LastKey<>333) and ((LastKey<>331) and ((LastKey<>327) and ((LastKey<>335) and (
    LastKey<>315))))) then begin
        if LastKey=339 then begin
          PFields2(Addr2)^.f[Num15].a := not PFields2(Addr2)^.f[Num15].a;
        end else if LastKey=72 then begin
          Flag2 := not Flag2;
          Total4 := 1;
          PktViewReadClose;
        end else begin
          if Num6<=Total4 then begin
            Total4 := 1;
          end;
          PktViewReadClose;
        end;
      end;
    { Check the keyboard input. }
    until (LastKey=27) or ((LastKey=333) or ((LastKey=331) or ((LastKey=327) or ((LastKey=335) or (LastKey=315)))));
  end;


begin
  assign(Temp14, Arg4);
  reset(Temp14, 1);
  if ioresult<>0 then begin
    TermKeysUpdateTermKeys19('Could not open file', 1);
  end else begin
    GetFTime(Temp3, Total2);                                          { Read the packed file time. }
    UnpackTime(Total2, Num14);
    fillchar(Temp7, 58, 0);
    {$I+}blockread(Temp14, Temp7, 58, Num); {$I-}
    {$I+}close(Temp14); {$I-}
    if Num<>58 then begin
      TermKeysUpdateTermKeys19('Error in PKT file', 1);
    end else begin
      OpenWindow(1, 1, ScreenCols, ScreenRows, char(0), UserArea28, 0, 0, char(0), '');
      RunWindows4;
      WriteAt(1, 1, 'Building fast index :');
      FindFirst(Arg4, 32, Temp2);                                     { Start the directory search. }
      if Total<=60 then begin
        PktViewUpdateBaud;
        WriteColourAt(2, 10, ModeArea37, 'Empty PKT file, only header, press any key');
        LastKey := ScreSaveGetScreSave;
        UserArea76 := chr(7);
        UpdateOpCrt10;
        RunWindows3;
      end;
      fillchar(Num7, 184, 0);
      if maxavail<75005 then begin                                    { Check the largest free heap block. }
        exit;
      end;
      getmem(Addr, 65000);
      getmem(Addr2, 10005);
      Flag2 := false;
      Num16 := 0;
      Total3 := 58;
      fillchar(PByte(Addr2)^, 10005, 0);
      reset(Temp14, 1);
      seek(Temp14, 58);                                               { Position the file before the next transfer. }
      Num := ioresult;
      repeat
        {$I+}blockread(Temp14, PByte(Addr)^, 65000, Num2); {$I-}
        for Num := 1 to Num2 do begin
          if (PItems2(Addr)^[Num]=#2) and (PItems2(Addr)^[Num+1]=#0) then begin
            inc(Num16);
            WriteAt(23, 1, NumberField(Num16, 4));
            PItems6(Addr2)^[Num16].a := Num+Total3-1;
          end;
        end;
        inc(Total3, 65000);
      until (Num2<>65000) or (Num16=2000);
      close(Temp14);                                                  { Release the file handle. }
      Num := ioresult;
      Flag := Num16<2000;
      PItems6(Addr2)^[Num16+1].a := Total+2;
      PktViewUpdateBaud;
      Num15 := 1;
      repeat
        LastKey := 0;
        UpdatePktView(PItems6(Addr2)^[Num15].a);
        PktViewUpdatePktView;
        if LastKey<>27 then begin                                     { Check the keyboard input. }
          case LastKey of
            327: begin
              Num15 := 1;
            end;
            335: begin
              Num15 := Num16;
            end;
            331: begin
              dec(Num15);
              if Num15<1 then begin
                Num15 := Num16;
              end;
            end;
            333: begin
              inc(Num15);
              if Num15>Num16 then begin
                Num15 := 1;
              end;
            end;
          end;
          while UpdateOpCrt do begin
            Value := lo(UpdateOpCrt3);
          end;
          LastKey := 0;                                               { Check the keyboard input. }
        end;
      until LastKey=27;
      UserArea76 := chr(7);
      UpdateOpCrt10;
      Num2 := 0;
      for Num := 1 to Num16 do begin
        if PFields2(Addr2)^.f[Num].a then begin
          inc(Num2);
        end;
      end;
      if (Num2>0) and (Flag and ConfirmChoice('Delete marked messages ('+LongStr(Num2)+')', 0, 1)) then begin
        {$I+}write(StdOutput, '      packing'#13); {$I-}
        Num3 := 0;
        if length(ApmiApmoGetApmiApmo8(Arg4))=0 then begin
          assign(Temp15, 'PKTVIEW.$$$');                              { Associate the file with its DOS name. }
        end else begin
          assign(Temp15, ApmiApmoGetApmiApmo9(ApmiApmoGetApmiApmo8(Arg4))+'PKTVIEW.$$$');
        end;
        rewrite(Temp15, 1);
        reset(Temp14, 1);
        blockread(Temp14, PByte(Addr)^, 58);
        blockwrite(Temp15, PByte(Addr)^, 58);
        for Num := 1 to Num16 do begin
          if not PFields2(Addr2)^.f[Num].a then begin
            inc(Num3);
            write(StdOutput, chr(13), Num3);                          { Send the next part of the output. }
            seek(Temp14, PItems6(Addr2)^[Num].a);
            blockread(Temp14, PByte(Addr)^, PItems6(Addr2)^[Num+1].a-PItems6(Addr2)^[Num].a, Num2);
            blockwrite(Temp15, PByte(Addr)^, Num2);
          end else begin
            writeln(StdOutput, #13'Deleted: ', Num3);
          end;
        end;
        close(Temp15);
        close(Temp14);
        erase(Temp14);                                                { Remove the file from disk. }
        rename(Temp15, Arg4);
        if ioresult=0 then begin
        end;
        {$I+}writeln(StdOutput, #13'Done    '); {$I-}
        WaitTicks(100);
      end;
      if ioresult=0 then begin
      end;
      freemem(Addr2, 10005);
      freemem(Addr, 65000);                                           { Return the work area to the heap. }
      CloseWindow;
      LastKey := 0;
    end;
  end;
end;

end.
