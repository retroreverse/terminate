{ Internal lister. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FileView;
interface
uses Imports;
function FileViewGetFileView3(Arg2: string; Arg3: byte; Arg4: boolean; Arg: longint): byte;
implementation

{ Associate a path with Temp9. }
function FileViewGetFileView3(Arg2: string; Arg3: byte; Arg4: boolean; Arg: longint): byte;
var
  Temp: TByteArray256;  { temp }
  Flag: boolean;  { boolean for FileViewGetFileView3 }
  Value: byte;
  Flag2: boolean;  { boolean for FileViewGetFileView3 }
  Temp2: TByteArray129;  { temp2 }
  Num: word;
  Temp3: TByteArray2;  { temp3 }
  Temp4: string;  { temp4 }
  Value2: byte;
  Temp5: TByteArray1;  { temp5 }
  Num2: word;
  Flag3: boolean;  { boolean for FileViewGetFileView3 }
  Temp6: TByteArray233;  { temp6 }
  Total: longint;  { total }
  Total2: longint;  { total2 }
  Letter: char;  { letter }
  Temp7: TByteArray1;  { temp7 }
  Total3: longint;  { total3 }
  Total4: longint;  { total4 }
  Total5: longint;  { total5 }
  Total6: longint;  { total6 }
  Total7: longint;  { total7 }
  Temp8: TStr21;  { temp8 }
  Num3: word;
  Temp9: text absolute Temp;
  Temp10: TCharArray129 absolute Temp2;
  Temp11: TFields absolute Total3;
  Value3: byte absolute Num;
  ArgView: byte absolute Arg2;
  Value4: byte absolute Temp8;
  Temp12: TStr20 absolute Temp8;

  { Dispatch on Arg12. }
  function GetFileView(Arg12: byte): char;

  begin
    case Arg12 of
      0: begin
        GetFileView := chr(92);
      end;
      1: begin
        GetFileView := chr(124);
      end;
      2: begin
        GetFileView := chr(47);
      end;
      3: begin
        GetFileView := chr(45);
      end;
    end;
  end;


  { Call WriteColourAt and ColourRect. }
  procedure DrawFileView(Arg13: byte; Arg12: string);
  var
    Temp13: TByteArray1;  { temp13 }
    Temp14: TStr80;  { copy result }
    Value5: byte;
    ArgView2: TByteArray256 absolute Arg12;

  begin
    if Flag2 then begin
      { Extract the required part of the string. }
      Temp14 := copy(VideHelpGetVideHelp(CostCompGetCostComp7(Temp)-16), 3, 6)+'    ';
      for Value5 := 1 to 8 do begin
        Temp14 := Temp14+VideHelpGetVideHelp3(ArgView2[Value5])+' ';
      end;
      Temp14 := Temp14+'- ';
      for Value5 := 9 to 16 do begin
        Temp14 := Temp14+VideHelpGetVideHelp3(ArgView2[Value5])+' ';
      end;
      Temp14 := Temp14+'    '+Arg12;
      WriteColourAt(1, Arg13, UserArea28, Temp14);
      ColourRect(1, Arg13, 6, Arg13, ord(SetuArea17));
      ColourRect(64, Arg13, 80, Arg13, ord(ModeArea37));
    end else begin
      { Display the text with its screen attribute. }
      WriteColourAt(1, Arg13, UserArea28, PadRight(copy(Arg12, Num2, ord(ScreenCols)), ord(ScreenCols)));
    end;
  end;


  { Return CostCompGetCostComp7(Temp)>=Total6. }
  function GetFileView2: boolean;

  begin
    GetFileView2 := CostCompGetCostComp7(Temp)>=Total6;
  end;


  { Update Arg14, NodeArea8 and call fillchar. }
  procedure FileViewClearBuffer(var Arg14: openstring);
  var
    Value6: word;
    Letter2: char;  { argument to read }

  begin
    if Flag2 then begin
      fillchar(byte(Arg14[0]), 17, 0);                                { Initialise the work area. }
      byte(Arg14[0]) := 16;
      for Value6 := 1 to 16 do begin
        read(Temp9, Arg14[Value6]);
        if ioresult<>0 then begin
          break;
        end;
        if GetFileView2 then begin
          break;
        end;
      end;
    end else if Flag then begin
      fillchar(byte(Arg14[0]), 81, 0);                                { Initialise the work area. }
      byte(Arg14[0]) := 80;
      for Value6 := 1 to 80 do begin
        read(Temp9, Arg14[Value6]);
        if ioresult<>0 then begin
          break;
        end;
        if GetFileView2 then begin
          break;
        end;
      end;
    end else begin
      if Value<>0 then begin
        byte(Arg14[0]) := 0;
        Value6 := 1;
        repeat
          read(Temp9, Letter2);
          if Letter2<>#10 then begin
            Arg14 := Arg14+Letter2;
          end;
          inc(Value6);
        until (Letter2=#10) or ((byte(Arg14[0])>250) or (GetFileView2 or (Value6>250)));
        if ioresult<>0 then begin                                     { Check the file operation. }
        end;
      end else begin
        readln(Temp9, Arg14);
        NodeArea8 := ioresult;
      end;
      while pos(#9, Arg14)<>0 do begin
        Value6 := pos(#9, Arg14);
        delete(Arg14, Value6, 1);
        insert(RepeatChar(32, 8-(Value6-1) mod 8), Arg14, Value6);
      end;
    end;
  end;


  { Fill the buffer at Temp2. }
  procedure FileViewClearBuffer2;
  var
    Value7: byte;
    Value6: byte;
    Temp15: TByteArray2;  { temp15 }
    Num4: word;
    Letter3: char absolute Value7;

  begin
    Flag3 := false;
    if Flag2 then begin
      Total5 := CostCompGetCostComp7(Temp)-16;
      if Total5<0 then begin
        Total5 := 0;
      end;
      CostCompGetCostComp5(Temp, Total5);
    end else if Flag then begin
      Total5 := CostCompGetCostComp7(Temp)-80;
      if Total5<0 then begin
        Total5 := 0;
      end;
      CostCompGetCostComp5(Temp, Total5);
    end else begin
      Total4 := CostCompGetCostComp7(Temp)-2;
      if Total4<=0 then begin
        CostCompGetCostComp5(Temp, 0);
      end else begin
        Value7 := 0;
        if Total4>128 then begin
          Total5 := Total4-128;
          fillchar(Temp2, 128, 0);                                    { Initialise the work area. }
          CostCompGetCostComp5(Temp, Total5);
          for Num4 := 0 to 127 do begin
            {$I+}read(Temp9, Temp10[Num4]); {$I-}
          end;
          Num4 := 128;
          repeat
            dec(Num4);
            Value7 := Temp2[Num4];
          until (Value7 in [10, 13]) or (Num4<=1);
          if Num4<=1 then begin
            Value7 := 0;
            CostCompGetCostComp5(Temp, Total4);
          end else begin
            if Value7=10 then begin
              Total4 := Num4+Total5+1;
            end else begin
              Total4 := Num4+Total5;
            end;
            CostCompGetCostComp5(Temp, Total4);
          end;
        end;
        if Value7=0 then begin
          repeat
            dec(Total4, 2);
            Value6 := CostCompGetCostComp5(Temp, Total4);
            {$I+}read(Temp9, Letter3); {$I-}
          until (Value7 in [10, 13]) or (Total4<=0);
          if Total4<=0 then begin
            Total4 := 0;
            CostCompGetCostComp5(Temp, Total4);
          end else if Value7=13 then begin
            {$I+}read(Temp9, Letter3); {$I-}
            if Value7<>10 then begin
              CostCompGetCostComp5(Temp, Total4+1);
            end;
          end;
        end;
      end;
    end;
    if ioresult=0 then begin                                          { Check the file operation. }
    end;
  end;


  { Fill the buffer at Total2. }
  procedure FileViewClearBuffer3(Arg12: byte);
  var
    Value7: byte;

  begin
    fillchar(Total2, 240, 0);                                         { Initialise the work area. }
    if Arg12<>0 then begin
      CostCompGetCostComp5(Temp, 0);
    end;
    for Value7 := 1 to Value2 do begin
      Temp11.f[Value7] := CostCompGetCostComp7(Temp);
      FileViewClearBuffer(Temp4);
      DrawFileView(Value7, Temp4);
      if GetFileView2 then begin
        if Value7<Value2 then begin
          ProcessWindows(1, Value7+1, ord(ScreenCols), Value2, 32);
        end;
        break;
      end;
    end;
    Flag3 := GetFileView2;
  end;


  { Call CostCompGetCostComp5 and FileViewClearBuffer2. }
  procedure ProcessFileView;
  var
    Value7: byte;

  begin
    CostCompGetCostComp5(Temp, Total6+1);
    for Value7 := 1 to Value2 do begin
      FileViewClearBuffer2;
    end;
    FileViewClearBuffer3(0);
  end;


  { Update Total2, Total7, NodeArea8 and call CostCompGetCostComp5. }
  procedure DrawFileView2;
  var
    Value7: byte;

  begin
    CostCompGetCostComp5(Temp, Total7);
    Value7 := 0;
    while (Value7=0) and (not GetFileView2 and not GetScreSave) do begin
      FileViewClearBuffer(Temp4);
      if pos(Temp8, UpdateApmiApmo4(Temp4))<>0 then begin             { Locate the text in the string. }
        Value7 := 1;
      end;
      inc(Num3);
      if Num3 mod 1000=0 then begin
        Num := Num3 div 1000;
        if Num=3 then begin
          Num3 := 0;
        end;
        WriteColourAt(ord(ScreenCols)-13, ord(ScreenRows), EngArea50, GetFileView(Value3));
      end;
    end;
    { Display the text with its screen attribute. }
    WriteColourAt(ord(ScreenCols)-13, ord(ScreenRows), EngArea50, ' ');
    {$I+}Flag3 := eof(Temp9); {$I-}
    if Value7<>0 then begin
      FileViewClearBuffer2;
      Total2 := CostCompGetCostComp7(Temp);
      Total7 := Total2;
      CostCompGetCostComp5(Temp, Total7);
      FileViewClearBuffer3(0);
    end else begin
      WriteColourAt(ord(ScreenCols)-13, ord(ScreenRows), char(ord(EngArea50) or 128), '?');
    end;
    CostCompGetCostComp5(Temp, Total7);
    readln(Temp9, Temp4);                                             { Read through the end of the line. }
    Total7 := CostCompGetCostComp7(Temp);
    NodeArea8 := ioresult;
    CostCompGetCostComp5(Temp, Total2);
    FileViewClearBuffer3(0);
    if Value7<>0 then begin
      ColourRect(1, 1, ord(ScreenCols), 1, ord(ModeArea38));
    end;
    WinPickUpdateWinPick20;
  end;


  { Update Total2, Total7 and call CostCompGetCostComp5. }
  procedure DrawFileView3;
  var
    Value7: byte;

  begin
    CostCompGetCostComp5(Temp, Total7);
    Value7 := 0;
    while (Value7=0) and not GetScreSave do begin
      FileViewClearBuffer2;
      FileViewClearBuffer2;
      if CostCompGetCostComp7(Temp)=0 then begin
        { Display the text with its screen attribute. }
        WriteColourAt(ord(ScreenCols)-13, ord(ScreenRows), char(ord(EngArea50) or 128), '?');
        break;
      end;
      FileViewClearBuffer(Temp4);
      if pos(Temp8, UpdateApmiApmo4(Temp4))<>0 then begin
        Value7 := 1;
      end;
      inc(Num3);
      if Num3 mod 250=0 then begin
        Num := Num3 div 250;
        if Num=3 then begin
          Num3 := 0;
        end;
        { Display the text with its screen attribute. }
        WriteColourAt(ord(ScreenCols)-13, ord(ScreenRows), EngArea50, GetFileView(Value3));
      end;
    end;
    WriteColourAt(ord(ScreenCols)-13, ord(ScreenRows), EngArea50, ' ');
    if Value7<>0 then begin
      FileViewClearBuffer2;
      Total2 := CostCompGetCostComp7(Temp);
      Total7 := Total2;
      CostCompGetCostComp5(Temp, Total7);
      FileViewClearBuffer3(0);
      ColourRect(1, 1, ord(ScreenCols), 1, ord(ModeArea38));
    end;
    CostCompGetCostComp5(Temp, Total7);
    FileViewClearBuffer(Temp4);
    Total7 := CostCompGetCostComp7(Temp);
    WinPickUpdateWinPick20;
  end;


  { Call WriteColourAt and WriteAt. }
  procedure DrawFileView4;

  begin
    if Flag2 then begin
      WriteColourAt(42, ord(ScreenRows), EngArea50, 'Txt');           { Display the text with its screen attribute. }
      WriteAt(ord(ScreenCols)-10, ord(ScreenRows), '    ');
    end else begin
      WriteColourAt(42, ord(ScreenRows), EngArea50, 'Hex');
    end;
  end;


  { Read a block from Temp18. }
  function FileViewReadBlockList(Arg12: string): boolean;
  var
    Temp16: string;  { argument to pos }
    Num5: word;
    Num6: word;
    Num7: word;
    Num8: word;
    Temp17: TByteArray128;  { temp17 }
    Temp18: TFields3 absolute Temp17;  { file used by FileViewReadBlockList }
    Value8: byte absolute Temp16;
    Temp19: TFields2 absolute Temp16;
    Temp20: TByteArray256 absolute Temp16;

  begin
    Value := 0;
    FileViewReadBlockList := true;
    assign(Temp18, Arg12);                                            { Associate the file with its DOS name. }
    reset(Temp18, 1);
    if ioresult=0 then begin
      fillchar(Value8, 256, 0);
      Value8 := 255;
      blockread(Temp18, Temp19.f, 255, Num6);
      close(Temp18);
      if ioresult=0 then begin
        Num7 := 0;
        for Num5 := 1 to Num6 do begin
          if Temp20[Num5] in [0, 14..26, 28..31] then begin
            inc(Num7);
          end;
        end;
        Num8 := 0;
        while pos(#13#10, Temp16)<>0 do begin                         { Locate the text in the string. }
          inc(Num8);
          delete(Temp16, pos(#13#10, Temp16), 2);
        end;
        if Num7>=5 then begin
          FileViewReadBlockList := false;
        end else if Num8=0 then begin
          while pos(#10, Temp16)<>0 do begin
            inc(Num8);
            delete(Temp16, pos(#10, Temp16), 1);
          end;
          if Num8=0 then begin
            FileViewReadBlockList := false;
          end else begin
            Value := 1;
          end;
        end;
      end;
    end;
  end;


begin
  TermKeysCloseClose;
  FileViewGetFileView3 := 0;
  if ArgView<>0 then begin
    Letter := FaxArea12;
    FaxArea12 := chr(192);
    Flag := not FileViewReadBlockList(Arg2);
    Flag2 := Arg4;
    assign(Temp9, Arg2);                                              { Associate the file with its DOS name. }
    reset(Temp9);
    if ioresult<>0 then begin
      TermKeysUpdateError;
    end else begin
      FileViewGetFileView3 := 1;
      OpenWindow(1, 1, ScreenCols, ScreenRows, UserArea28, UserArea28, 0, 0, char(0), '');
      RunWindows4;
      WinPArea18 := true;
      WriteColourAt(1, ord(ScreenRows), EngArea50, PadRight(' T-List '+DialArea4+' F=Find F3=Next F9=Prev T=Tag H=Hex '+
  DialArea4, ord(
    ScreenCols)));
      { Display the text with its screen attribute. }
      WriteColourAt(48, ord(ScreenRows), char(ProtArea11), ApmiApmoGetApmiApmo6(Arg2));
      Value2 := ord(ScreenRows)-1;
      if Value2>60 then begin
        Value2 := 60;
      end;
      Num2 := 1;
      Total7 := 0;
      Value4 := 0;
      Num3 := 0;
      Total6 := CostCompGetCostComp6(Temp);
      DrawFileView4;
      if Arg>0 then begin
        FileViewClearBuffer3(1);
        if word(Value2)<Arg then begin
          TermKeysUpdateTermKeys18('Relocating position');
          dec(Arg, Value2+3);
          while Arg>0 do begin
            dec(Arg, 1);
            FileViewClearBuffer(PbFiArea2);
          end;
          CloseWindow;
          FileViewClearBuffer3(0);
          if Flag3 then begin
            ProcessFileView;
          end;
        end;
      end else if Arg3<>0 then begin
        ProcessFileView;
      end else begin
        FileViewClearBuffer3(1);
      end;
      SetHelpTopic('FILEPATH.HLP', '^hThe internal lister^n');        { Select help for this screen. }
      repeat
        UpdateOpCrt5(1, 1);
        if Flag3 or (pointer(Total6)=nil) then begin
          Total3 := 100;
        end else begin
          Total3 := CostCompGetCostComp7(Temp)*100 div Total6;
        end;
        WriteColourAt(ord(ScreenCols)-4, ord(ScreenRows), EngArea50, NumberField(Total3, 3)+'%');
        if not Flag2 then begin
          WriteAt(ord(ScreenCols)-10, ord(ScreenRows), '+'+ZeroPad(Num2-1, 3));
        end;
        if WinPArea8<>0 then begin
          MouseDrvUpdateMouseDrv16;
        end;
        while not GetMouseDrv3 and not GetScreSave do begin
          ScrArea15;
          TaskEnvUpdateTaskEnv5;
        end;
        if GetScreSave then begin
          LastKey := GetWinPick10(ScreSaveGetScreSave);               { Check the keyboard input. }
        end else if GetMouseDrv then begin
          LastKey := GetMouseDrv2;
        end;
        if LastKey=60928 then begin
          LastKey := 27;
        end else if LastKey=61184 then begin
          if ord(FileArea28)<=ord(ScreenRows) shr 1 then begin
            LastKey := 329;
          end else if FileArea28<ScreenRows then begin
            LastKey := 337;                                           { Check the keyboard input. }
          end else if FileArea27<=#17 then begin
            LastKey := 70;
          end else if FileArea27<=#25 then begin
            LastKey := 317;
          end else if FileArea27<='"' then begin
            LastKey := 323;
          end else if FileArea27<='-' then begin
            LastKey := 72;
          end;
        end;
        if WinPArea8<>0 then begin
          MouseDrvUpdateMouseDrv17;
        end;
        StartClock(6);                                                { Mark the start of the interval. }
        case LastKey of
          315: begin
            SetupIntlUpdateSetupIntl15;
          end;
          293: begin
            RunWinPick3;
          end;
          72, 291: begin
            Flag2 := not Flag2;
            DrawFileView4;
            CostCompGetCostComp5(Temp, Total2);
            FileViewClearBuffer3(0);
          end;
          47, 92, 70: begin
            SetuArea8 := 1;
            { Allow for the current screen height. }
            LastKey := WinPickGetWinPick22(48, ord(ScreenRows), EngArea50, char(ProtArea11), 20, Temp12, SetuArea);
            SetuArea8 := 0;
            if LastKey=13 then begin
              Total7 := Total;
              DrawFileView2;
            end;
            LastKey := 0;
          end;
          317: begin
            Total7 := Total;
            DrawFileView2;
          end;
          323: begin
            DrawFileView3;
          end;
          333: begin
            if not Flag2 and (Num2<256) then begin
              inc(Num2, 10);
              CostCompGetCostComp5(Temp, Total2);
              FileViewClearBuffer3(0);
            end;
          end;
          331: begin
            if not Flag2 and (Num2>=11) then begin
              dec(Num2, 10);
              CostCompGetCostComp5(Temp, Total2);
              FileViewClearBuffer3(0);
            end;
          end;
          327: begin
            FileViewClearBuffer3(1);
          end;
          335: begin
            ProcessFileView;
          end;
          84, 364: begin
            ShowFileTagsScreen;
          end;
          336: begin
            if not Flag3 then begin
              for Num := 2 to Value2 do begin
                Temp11.f[Num-1] := Temp11.f[Num];
              end;
              CostCompGetCostComp5(Temp, Temp11.f[Value2]);
              FileViewClearBuffer(Temp4);
              Temp11.f[Value2] := CostCompGetCostComp7(Temp);
              FileViewClearBuffer(Temp4);
              DispatchWindows(1, 1, 1, ord(ScreenCols), ord(ScreenRows)-1, 1, ord(UserArea28));
              DrawFileView(Value2, Temp4);
              {$I+}Flag3 := eof(Temp9); {$I-}                         { Check for the end of the file. }
            end;
          end;
          328: begin
            if Total2>0 then begin
              if Flag3 then begin
                ProcessFileView;
              end;
              CostCompGetCostComp5(Temp, Total2);
              for Num := Value2 downto 2 do begin
                Temp11.f[Num] := Temp11.f[Num-1];
              end;
              FileViewClearBuffer2;
              Total2 := CostCompGetCostComp7(Temp);
              FileViewClearBuffer(Temp4);
              DispatchWindows(2, 1, 1, ord(ScreenCols), ord(ScreenRows)-1, 1, ord(UserArea28));
              DrawFileView(1, Temp4);
            end;
          end;
          337: begin
            if not Flag3 then begin
              CostCompGetCostComp5(Temp, Temp11.f[Value2]);
              FileViewClearBuffer(Temp4);
              FileViewClearBuffer3(0);
              if Flag3 then begin
                ProcessFileView;
              end;
            end;
          end;
          329: begin
            if Total2>0 then begin
              CostCompGetCostComp5(Temp, Total2);
              for Num := 1 to Value2 do begin
                FileViewClearBuffer2;
              end;
              FileViewClearBuffer3(0);
            end;
          end;
        end;
      until (LastKey=27) or (LastKey=301);                            { Check the keyboard input. }
      close(Temp9);
      NodeArea8 := ioresult;
      CloseWindow;
      FaxArea12 := Letter;
      LastKey := 0;
      TermKeysUpdateError;
    end;
  end;
end;

end.
