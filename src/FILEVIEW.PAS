{ Internal lister. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FileView;
interface
uses TTypes;
function RunFileView(Arg: string; Arg2: byte; Arg3: byte; Arg4: longint): byte;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermHelp, TermUtil, FileTags, FileAttr, WinPick, KeyInput, Windows, MenuFmt,
  StrUtil, HexTools, OpCrt;
var
  ConfBuf2View: ZSet absolute ConfBuf2;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  Slot28: byte absolute FileMode;
  ImpoFlag8Text: string absolute ImpoFlag8;
{ Call the displayed file. }
function RunFileView(Arg: string; Arg2: byte; Arg3: byte; Arg4: longint): byte;
var
  Buf194: array[1..256] of byte;
  Val: byte absolute Buf194;
  Temp: text absolute Buf194;
  Val2: byte;
  Val3: byte absolute Val2;
  Val4: byte;
  Val5: byte absolute Val4;
  Val6: byte;
  Val7: byte absolute Val6;
  Buf195: array[1..129] of byte;
  Buf196: array[0..1] of byte absolute Buf195;
  Buf197: array[0..1] of char absolute Buf195;
  Val8: byte absolute Buf195;
  Buf198: array[1..2] of byte;
  Val9: byte absolute Buf198;
  Num6: word absolute Buf198;
  Buf199: array[1..258] of byte;
  Temp2: string absolute Buf199;
  Val10: byte;
  Val11: byte absolute Val10;
  Buf200: array[1..3] of byte;
  Num7: word absolute Buf200;
  Val12: byte;
  Val13: byte absolute Val12;
  Buf201: array[1..237] of byte;
  Total8: longint absolute Buf201;
  Buf202: array[1..4] of byte;
  Buf203: array[1..2] of longint absolute Buf202;
  Val14: byte absolute Buf202;
  Total9: longint absolute Buf202;
  Val15: byte;
  Val16: byte absolute Val15;
  Buf204: array[1..5] of byte;
  Total10: longint absolute Buf204;
  Buf205: array[1..4] of byte;
  Total11: longint absolute Buf205;
  Buf206: array[1..4] of byte;
  Total12: longint absolute Buf206;
  Buf207: array[1..4] of byte;
  Total13: longint absolute Buf207;
  Buf208: array[1..4] of byte;
  Total14: longint absolute Buf208;
  Buf209: array[1..22] of byte;
  Val17: byte absolute Buf209;
  Temp3: TStr20 absolute Buf209;
  Temp4: string absolute Buf209;
  Buf210: array[1..2] of byte;
  Num8: word absolute Buf210;
  { Return the displayed file. }
  function GetFileView(Temp5: byte): byte;
  begin
    case Temp5 of
      0: begin
        GetFileView := 92;
      end;
      1: begin
        GetFileView := 124;
      end;
      2: begin
        GetFileView := 47;
      end;
      3: begin
        GetFileView := 45;
      end;
    end;
  end;
  { Allow for the width of the current screen. }
  procedure DrawFileView(Temp5: byte; Temp6: string);
  var
    Buf211: array[1..82] of byte;
    Temp7: TStr80 absolute Buf211;
    Val18: byte;
    Val19: byte absolute Val18;
  begin
    if Val7<>0 then begin
      Temp7 := copy(HexLong(GetFileAttr3(Val) - 16), 3, 6)+'    ';
      for Val19 := 1 to 8 do begin
        Temp7 := Temp7+HexOctet(TOctetView4(Temp6).v[Val19])+' ';
      end;
      Temp7 := Temp7+'- ';
      for Val19 := 9 to 16 do begin
        Temp7 := Temp7+HexOctet(TOctetView4(Temp6).v[Val19])+' ';
      end;
      Temp7 := Temp7+'    '+Temp6;
      WriteColourAt(1, Temp5, UserFlag9, Temp7);
      ColourRect(1, Temp5, 6, Temp5, SetuFlag10);
      ColourRect(64, Temp5, 80, Temp5, FileFlag14);
    end else begin
      WriteColourAt(1, Temp5, UserFlag9, PadRight(copy(Temp6, Num7, ScreenCols), ScreenCols));
    end;
  end;
  { Return the displayed file. }
  function GetFileView2: byte;
  begin
    GetFileView2 := byte(GetFileAttr3(Val)>=Total13);
  end;
  { Initialise the work area. }
  procedure FileViewClearBuffer(var Temp5: openstring);
  var
    Val20: array[1..2] of byte;
    Num9: word absolute Val20;
    Val21: byte;
    Val22: byte absolute Val21;
    Temp8: char absolute Val21;
  begin
    if Val7<>0 then begin
      fillchar(Temp5, 17, 0);
      byte(Temp5[0]) := 16;
      for Num9 := 1 to 16 do begin
        read(Temp, Temp5[Num9]);
        if ioresult<>0 then begin
          break;
        end;
        if GetFileView2<>0 then begin
          break;
        end;
      end;
    end else begin
      if Val3<>0 then begin
        fillchar(Temp5, 81, 0);
        byte(Temp5[0]) := 80;
        for Num9 := 1 to 80 do begin
          read(Temp, Temp5[Num9]);
          if ioresult<>0 then begin
            break;
          end;
          if GetFileView2<>0 then begin
            break;
          end;
        end;
      end else begin
        if Val5<>0 then begin
          byte(Temp5[0]) := 0;
          Num9 := 1;
          repeat
            read(Temp, Temp8);
            if Val22<>10 then begin
              Temp5 := Temp5+chr(Val22);
            end;
            inc(Num9);
          until (Val22=10) or (byte(Temp5[0])>250) or (GetFileView2<>0) or (Num9>250);
          if ioresult<>0 then begin
          end;
        end else begin
          readln(Temp, Temp5);
          FidoNum3 := ioresult;
        end;
        while pos(#9, Temp5)<>0 do begin
          Num9 := pos(#9, Temp5);
          delete(Temp5, Num9, 1);
          insert(RepeatChar(32, 8 - ((Num9 - 1) mod 8)), Temp5, Num9);
        end;
      end;
    end;
  end;
  { Initialise the work area. }
  procedure FileViewClearBuffer2;
  var
    Val23: byte;
    Val24: byte absolute Val23;
    Temp9: char absolute Val23;
    Val20: byte;
    Val25: byte absolute Val20;
    Buf212: array[1..4] of byte;
    Num10: word absolute Buf212;
  begin
    Val13 := 0;
    if Val7<>0 then begin
      Total12 := GetFileAttr3(Val) - 16;
      if Total12<0 then begin
        Total12 := 0;
      end;
      GetFileAttr(Val, Total12);
    end else begin
      if Val3<>0 then begin
        Total12 := GetFileAttr3(Val) - 80;
        if Total12<0 then begin
          Total12 := 0;
        end;
        GetFileAttr(Val, Total12);
      end else begin
        Total11 := GetFileAttr3(Val) - 2;
        if Total11<=0 then begin
          GetFileAttr(Val, 0);
        end else begin
          Val24 := 0;
          if Total11>128 then begin
            Total12 := Total11 - 128;
            fillchar(Val8, 128, 0);
            GetFileAttr(Val, Total12);
            for Num10 := 0 to 127 do begin
              {$I+}read(Temp, Buf197[Num10]); {$I-}
            end;
            Num10 := 128;
            repeat
              dec(Num10);
              Val24 := Buf196[Num10];
            until (Val24 in [10, 13]) or (Num10<=1);
            if Num10<=1 then begin
              Val24 := 0;
              GetFileAttr(Val, Total11);
            end else begin
              if Val24=10 then begin
                Total11 := (Num10 + Total12) + 1;
              end else begin
                Total11 := Num10 + Total12;
              end;
              GetFileAttr(Val, Total11);
            end;
          end;
          if Val24=0 then begin
            repeat
              dec(Total11, 2);
              Val25 := GetFileAttr(Val, Total11);
              {$I+}read(Temp, Temp9); {$I-}
            until (Val24 in [10, 13]) or (Total11<=0);
            if Total11<=0 then begin
              Total11 := 0;
              GetFileAttr(Val, Total11);
            end else begin
              if Val24=13 then begin
                {$I+}read(Temp, Temp9); {$I-}
                if Val24<>10 then begin
                  GetFileAttr(Val, Total11 + 1);
                end;
              end;
            end;
          end;
        end;
      end;
    end;
    if ioresult=0 then begin
    end;
  end;
  { Allow for the width of the current screen. }
  procedure FileViewClearBuffer3(Temp5: byte);
  var
    Val23: byte;
    Val24: byte absolute Val23;
  begin
    fillchar(Val14, 240, 0);
    if Temp5<>0 then begin
      GetFileAttr(Val, 0);
    end;
    for Val24 := 1 to Val11 do begin
      Buf203[Val24] := GetFileAttr3(Val);
      FileViewClearBuffer(Temp2);
      DrawFileView(Val24, Temp2);
      if GetFileView2<>0 then begin
        if Val24<Val11 then begin
          ProcessWindows(1, Val24 + 1, ScreenCols, Val11, 32);
        end;
        break;
      end;
    end;
    Val13 := GetFileView2;
  end;
  { Process the displayed file. }
  procedure ProcessFileView;
  var
    Val23: byte;
    Val24: byte absolute Val23;
  begin
    GetFileAttr(Val, Total13 + 1);
    for Val24 := 1 to Val11 do begin
      FileViewClearBuffer2;
    end;
    FileViewClearBuffer3(0);
  end;
  { Allow for the width of the current screen. }
  procedure DrawFileView2;
  var
    Val23: byte;
    Val24: byte absolute Val23;
  begin
    GetFileAttr(Val, Total14);
    Val24 := 0;
    while (Val24=0) and (GetFileView2=0) and (KeyReady=0) do begin
      FileViewClearBuffer(Temp2);
      if (pos(Temp4, UpperString(Temp2)))<>0 then begin
        Val24 := 1;
      end;
      inc(Num8);
      if (Num8 mod 1000)=0 then begin
        Num6 := Num8 div 1000;
        if Num6=3 then begin
          Num8 := 0;
        end;
        WriteColourAt(ScreenCols - 13, ScreenRows, TranFlag6, chr(GetFileView(Val9)));
      end;
    end;
    WriteColourAt(ScreenCols - 13, ScreenRows, TranFlag6, ' ');
    {$I+}Val13 := byte(eof(Temp)); {$I-}
    if Val24<>0 then begin
      FileViewClearBuffer2;
      Total9 := GetFileAttr3(Val);
      Total14 := Total9;
      GetFileAttr(Val, Total14);
      FileViewClearBuffer3(0);
    end else begin
      WriteColourAt(ScreenCols - 13, ScreenRows, TranFlag6 or 128, '?');
    end;
    GetFileAttr(Val, Total14);
    readln(Temp, Temp2);
    Total14 := GetFileAttr3(Val);
    FidoNum3 := ioresult;
    GetFileAttr(Val, Total9);
    FileViewClearBuffer3(0);
    if Val24<>0 then begin
      ColourRect(1, 1, ScreenCols, 1, ConfFlag31);
    end;
    ScanWinPick2;
  end;
  { Allow for the width of the current screen. }
  procedure DrawFileView3;
  var
    Val23: byte;
    Val24: byte absolute Val23;
  begin
    GetFileAttr(Val, Total14);
    Val24 := 0;
    while (Val24=0) and (KeyReady=0) do begin
      FileViewClearBuffer2;
      FileViewClearBuffer2;
      if GetFileAttr3(Val)=0 then begin
        WriteColourAt(ScreenCols - 13, ScreenRows, TranFlag6 or 128, '?');
        break;
      end;
      FileViewClearBuffer(Temp2);
      if (pos(Temp4, UpperString(Temp2)))<>0 then begin
        Val24 := 1;
      end;
      inc(Num8);
      if (Num8 mod 250)=0 then begin
        Num6 := Num8 div 250;
        if Num6=3 then begin
          Num8 := 0;
        end;
        WriteColourAt(ScreenCols - 13, ScreenRows, TranFlag6, chr(GetFileView(Val9)));
      end;
    end;
    WriteColourAt(ScreenCols - 13, ScreenRows, TranFlag6, ' ');
    if Val24<>0 then begin
      FileViewClearBuffer2;
      Total9 := GetFileAttr3(Val);
      Total14 := Total9;
      GetFileAttr(Val, Total14);
      FileViewClearBuffer3(0);
      ColourRect(1, 1, ScreenCols, 1, ConfFlag31);
    end;
    GetFileAttr(Val, Total14);
    FileViewClearBuffer(Temp2);
    Total14 := GetFileAttr3(Val);
    ScanWinPick2;
  end;
  { Allow for the width of the current screen. }
  procedure DrawFileView4;
  begin
    if Val7<>0 then begin
      WriteColourAt(42, ScreenRows, TranFlag6, 'Txt');
      WriteAt(ScreenCols - 10, ScreenRows, '    ');
    end else begin
      WriteColourAt(42, ScreenRows, TranFlag6, 'Hex');
    end;
  end;
  { The internal lister settings and help. }
  function FileViewReadBlockList(Temp5: string): byte;
  var
    Buf213: array[1..254] of byte;
    Val26: byte;
    Buf214: array[1..2] of byte absolute Val26;
    Val27: byte absolute Val26;
    Val28: byte;
    Val29: byte absolute Val28;
    Temp10: string absolute Val28;
    Buf215: array[1..2] of byte;
    Num11: word absolute Buf215;
    Buf216: array[1..2] of byte;
    Num12: word absolute Buf216;
    Buf217: array[1..2] of byte;
    Num13: word absolute Buf217;
    Buf218: array[1..2] of byte;
    Num14: word absolute Buf218;
    Buf219: array[1..128] of byte;
    Temp11: file absolute Buf219;
  begin
    Val5 := 0;
    FileViewReadBlockList := 1;
    assign(Temp11, Temp5);
    reset(Temp11, 1);
    if ioresult=0 then begin
      fillchar(Val29, 256, 0);
      Val29 := 255;
      blockread(Temp11, Val27, 255, Num12);                             { Read the next block. }
      close(Temp11);
      if ioresult=0 then begin
        Num13 := 0;
        for Num11 := 1 to Num12 do begin
          if Buf214[Num11] in [0, 14..26, 28..31] then begin
            inc(Num13);
          end;
        end;
        Num14 := 0;
        while pos(#13#10, Temp10)<>0 do begin
          inc(Num14);
          delete(Temp10, pos(#13#10, Temp10), 2);
        end;
        if Num13>=5 then begin
          FileViewReadBlockList := 0;
        end else begin
          if Num14=0 then begin
            while pos(#10, Temp10)<>0 do begin
              inc(Num14);
              delete(Temp10, pos(#10, Temp10), 1);
            end;
            if Num14=0 then begin
              FileViewReadBlockList := 0;
            end else begin
              Val5 := 1;
            end;
          end;
        end;
      end;
    end;
  end;
begin
  TermUtilUpdate3;
  RunFileView := 0;
  if (TOctetView5(Arg).v)<>0 then begin
    Val16 := Slot28;
    Slot28 := 192;
    Val3 := byte(FileViewReadBlockList(Arg)=0);
    Val7 := Arg3;
    assign(Temp, Arg);
    reset(Temp);
    if ioresult<>0 then begin
      TermUtilUpdate4;
    end else begin
      RunFileView := 1;
      OpenWindow(1, 1, ScreenCols, ScreenRows, UserFlag9, UserFlag9, 0, 0, 0, '');
      RunWindows4;
      WindFlag24 := 1;
      WriteColourAt(1, ScreenRows, TranFlag6, PadRight(' T-List '+chr(DialFlag4)+' F=Find F3=Next F9=Prev T=Tag H=Hex '+
  chr(
DialFlag4), ScreenCols));
      Val11 := ScreenRows - 1;
      if Val11>60 then begin
        Val11 := 60;
      end;
      Num7 := 1;
      Total14 := 0;
      Val17 := 0;
      Num8 := 0;
      Total13 := GetFileAttr2(Val);
      DrawFileView4;
      if Arg4>0 then begin
        FileViewClearBuffer3(1);
        if Val11<Arg4 then begin
          ShowTermUtil('Relocating position');
          dec(Arg4, Val11 + 3);
          while Arg4>0 do begin
            dec(Arg4, 1);
            FileViewClearBuffer(ImpoFlag8Text);
          end;
          CloseWindow;
          FileViewClearBuffer3(0);
          if Val13<>0 then begin
            ProcessFileView;
          end;
        end;
      end else begin
        if Arg2<>0 then begin
          ProcessFileView;
        end else begin
          FileViewClearBuffer3(1);
        end;
      end;
      SetHelpTopic('FILEPATH.HLP', '^hThe internal lister^n');          { Select help for this screen. }
      repeat
        if (Val13<>0) or (Total13=0) then begin
          Total10 := 100;
        end else begin
          Total10 := (GetFileAttr3(Val) * 100) div Total13;
        end;
        WriteColourAt(ScreenCols - 4, ScreenRows, TranFlag6, NumberField(Total10, 3)+'%');
        if Val7=0 then begin
          WriteAt(ScreenCols - 10, ScreenRows, '+'+ZeroPad(Num7 - 1, 3));
        end;
        LastKey := GetWinPick10(ReadKeyCode);
        StartClock(6);
        case LastKey of
          315: begin
            ShowContextHelp;
          end;
          293: begin
            RunWinPick3;
          end;
          72, 291: begin
            Val7 := byte(Val7=0);
            DrawFileView4;
            GetFileAttr(Val, Total9);
            FileViewClearBuffer3(0);
          end;
          47, 92, 70: begin
            UserFlag := 1;
            LastKey := RunWinPick4(48, ScreenRows, TranFlag6, TranFlag7, 20, Temp3, ConfBuf2View);
            UserFlag := 0;
            if LastKey=13 then begin
              Total14 := Total8;
              DrawFileView2;
            end;
            LastKey := 0;
          end;
          317: begin
            Total14 := Total8;
            DrawFileView2;
          end;
          323: begin
            DrawFileView3;
          end;
          333: begin
            if (Val7=0) and (Num7<256) then begin
              inc(Num7, 10);
              GetFileAttr(Val, Total9);
              FileViewClearBuffer3(0);
            end;
          end;
          331: begin
            if (Val7=0) and (Num7>=11) then begin
              dec(Num7, 10);
              GetFileAttr(Val, Total9);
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
            if Val13=0 then begin
              for Num6 := 2 to Val11 do begin
                Buf203[Num6 - 1] := Buf203[Num6];
              end;
              GetFileAttr(Val, Buf203[Val11]);
              FileViewClearBuffer(Temp2);
              Buf203[Val11] := GetFileAttr3(Val);
              FileViewClearBuffer(Temp2);
              DispatchWindows(1, 1, 1, ScreenCols, ScreenRows - 1, 1, UserFlag9);
              DrawFileView(Val11, Temp2);
              {$I+}Val13 := byte(eof(Temp)); {$I-}
            end;
          end;
          328: begin
            if Total9>0 then begin
              if Val13<>0 then begin
                ProcessFileView;
              end;
              GetFileAttr(Val, Total9);
              for Num6 := Val11 downto 2 do begin
                Buf203[Num6] := Buf203[Num6 - 1];
              end;
              FileViewClearBuffer2;
              Total9 := GetFileAttr3(Val);
              FileViewClearBuffer(Temp2);
              DispatchWindows(2, 1, 1, ScreenCols, ScreenRows - 1, 1, UserFlag9);
              DrawFileView(1, Temp2);
            end;
          end;
          337: begin
            if Val13=0 then begin
              GetFileAttr(Val, Buf203[Val11]);
              FileViewClearBuffer(Temp2);
              FileViewClearBuffer3(0);
              if Val13<>0 then begin
                ProcessFileView;
              end;
            end;
          end;
          329: begin
            if Total9>0 then begin
              GetFileAttr(Val, Total9);
              for Num6 := 1 to Val11 do begin
                FileViewClearBuffer2;
              end;
              FileViewClearBuffer3(0);
            end;
          end;
        end;
      until (LastKey=27) or (LastKey=301);
      close(Temp);
      FidoNum3 := ioresult;
      CloseWindow;
      Slot28 := Val16;
      LastKey := 0;
      TermUtilUpdate4;
    end;
  end;
end;
end.
