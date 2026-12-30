{ Help / manual menus. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit TermHelp;
interface
uses TTypes;
procedure ShowContextHelp;
implementation
uses Dos, Overlay, TermCnst, TermVars, Dialogs, TermUtil, WinPick, KeyInput, Windows, MenuFmt, StrUtil, OpCrt;
type
  TBlock0=array[1..2] of record v: byte; f: array[1..4] of byte end; PField=^TBlock0;
  TBlock1=record case byte of 0: (p: array[0..0] of byte; v: array[1..2] of record v: longint; f: array[1..1] of byte end)
end; PField2=^TBlock1;
  TBlock12=record case byte of 0: (p: array[0..0] of byte; v: array[1..2] of record v: pointer; f: array[1..1] of byte
  end)
end; PField3=^TBlock12;
var
  AllCharsView: ZSet absolute AllChars;
  HelpArea2Value: byte absolute HelpArea2;
  HelpFlagView: TStr40 absolute HelpFlag;
  HelpPosnCount: longint absolute HelpPosn;
  HelpPosn2Value: byte absolute HelpPosn2;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  HelpAddrCount: longint absolute HelpAddr;
  HelpBufCount: longint absolute HelpBuf;
  HelpBufPtr: pointer absolute HelpBuf;
  ConfFlag4Buffer: array[0..1] of byte absolute ConfFlag4;
  HelpFlag4View: TStr46 absolute HelpFlag4;
  FileNum19Value: byte absolute FileNum19;
  ImpoFlag7Text: string absolute ImpoFlag7;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  ProgFlagView: TStr80 absolute ProgFlag;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Show context help. }
procedure ShowContextHelp;
var
  Buf190: array[1..4] of byte;
  Total8: longint absolute Buf190;
  Addr: pointer absolute Buf190;
  Buf191: array[1..256] of byte;
  Temp: text absolute Buf191;
  Buf192: array[1..2] of byte;
  Idx: integer absolute Buf192;
  Buf193: array[1..2] of byte;
  Val: byte absolute Buf193;
  Idx2: integer absolute Buf193;
  Val2: byte;
  Val3: byte absolute Val2;
  Buf194: array[1..81] of byte;
  Temp2: TStr79 absolute Buf194;
  Val4: byte;
  Val5: byte absolute Val4;
  Val6: byte;
  Val7: byte absolute Val6;
  Val8: byte;
  Val9: byte absolute Val8;
  Val10: byte;
  Val11: byte absolute Val10;
  Val12: byte;
  Val13: byte absolute Val12;
  Val14: byte;
  Val15: byte absolute Val14;
  Val16: byte;
  Val17: byte absolute Val16;
  Buf195: array[1..21] of byte;
  Val18: byte absolute Buf195;
  Temp3: TStr20 absolute Buf195;
  Buf196: array[1..80] of byte;
  Temp4: TStr79 absolute Buf196;
  Buf197: array[1..4] of byte;
  Total9: longint absolute Buf197;
  Buf198: array[1..4] of byte;
  Total10: longint absolute Buf198;
  Buf199: array[1..26] of byte;
  Val19: byte absolute Buf199;
  Arg: array[1..2] of byte;
  { Run term help. }
  procedure RunTermHelp;
  var
    Buf200: array[1..24] of byte;
    Buf201: array[1..2] of byte absolute Buf200;
    Val20: byte absolute Buf200;
    Val21: byte;
    Val22: byte absolute Val21;
    Buf202: array[1..81] of byte;
    Temp5: TStr79 absolute Buf202;
    { Window for Available help files. }
    function TermHelpFindFileText(TCharArray1: byte): string;
    begin
      case TCharArray1 of
        1: begin
          TermHelpFindFileText := 'TERMINAT.HLP';
        end;
        2: begin
          TermHelpFindFileText := 'MAINCONF.HLP';
        end;
        3: begin
          TermHelpFindFileText := 'SCRCOLOR.HLP';
        end;
        4: begin
          TermHelpFindFileText := 'COMMUNIC.HLP';
        end;
        5: begin
          TermHelpFindFileText := 'GENERALM.HLP';
        end;
        6: begin
          TermHelpFindFileText := 'TOGGLESM.HLP';
        end;
        7: begin
          TermHelpFindFileText := 'MODEMDIA.HLP';
        end;
        8: begin
          TermHelpFindFileText := 'FILEPATH.HLP';
        end;
        9: begin
          TermHelpFindFileText := 'PROTOCOL.HLP';
        end;
        10: begin
          TermHelpFindFileText := 'EMULATIO.HLP';
        end;
        11: begin
          TermHelpFindFileText := 'HOSTSETT.HLP';
        end;
        12: begin
          TermHelpFindFileText := 'LOGINSCR.HLP';
        end;
        13: begin
          TermHelpFindFileText := 'USERSSET.HLP';
        end;
        14: begin
          TermHelpFindFileText := 'POINTSYS.HLP';
        end;
        15: begin
          TermHelpFindFileText := 'COSTMANA.HLP';
        end;
        16: begin
          TermHelpFindFileText := 'PHONEBOO.HLP';
        end;
        17: begin
          TermHelpFindFileText := 'FILETAGG.HLP';
        end;
        18: begin
          TermHelpFindFileText := 'FILEMANA.HLP';
        end;
        19: begin
          TermHelpFindFileText := 'CDROMPLA.HLP';
        end;
        20: begin
          TermHelpFindFileText := 'FAXMANAG.HLP';
        end;
        21: begin
          TermHelpFindFileText := 'INTERNAT.HLP';
        end;
        22: begin
          TermHelpFindFileText := 'ENDOFMAN.HLP';
        end;
        23: begin
          TermHelpFindFileText := 'TERMINAT.DOC';
        end;
      end;
    end;
  begin
    if (HelpFlag4=0) or ((HelpFlag5<>92) and (HelpFlag6<>58)) then begin
      Temp5 := ProgFlagView+HelpFlag4View;
    end else begin
      Temp5 := HelpFlag4View;
    end;
    OpenWindow(CentreCol - 30, 1, CentreCol + 30, 25, InfoFlag14, InfoFlag15, 3, 0, InfoFlag15, ' Available help files ');
    fillchar(Val20, 23, 0);
    UserFlag51 := InfoFlag14;
    WriteAt(21, 24, chr(HelpFlag3)+' F1 Color codes '+chr(HelpFlag2));
    WriteAt(1, 0, chr(HelpFlag3)+'Description                Helpfile       Available Size');
    UserFlag51 := InfoFlag15;
    WriteAt(2, 1, 'Terminal mode');
    WriteAt(2, 2, 'Terminate configuration');
    WriteAt(2, 3, 'Screen and Colors');
    WriteAt(2, 4, 'Communications');
    WriteAt(2, 5, 'General options');
    WriteAt(2, 6, 'Toggles');
    WriteAt(2, 7, 'Modem and dialing');
    WriteAt(2, 8, 'Filenames and paths');
    WriteAt(2, 9, 'Protocols');
    WriteAt(2, 10, 'Emulations');
    WriteAt(2, 11, 'Host mode');
    WriteAt(2, 12, 'Auto login');
    WriteAt(2, 13, 'Users / IEMSI setup');
    WriteAt(2, 14, 'The Pointsystem');
    WriteAt(2, 15, 'Cost management');
    WriteAt(2, 16, 'The Phonebook');
    WriteAt(2, 17, 'File tagging and tagmenu');
    WriteAt(2, 18, 'The Filemanager');
    WriteAt(2, 19, 'CD audio player');
    WriteAt(2, 20, 'The Fax Manager');
    WriteAt(2, 21, 'International information');
    WriteAt(2, 22, 'End of manual / Credits');
    WriteAt(2, 23, 'View compiled manual');
    SetuNum5 := 0;
    for FileNum19 := 1 to 23 do begin
      WriteAt(29, FileNum19Value, TermHelpFindFileText(FileNum19Value));
      findfirst(Temp5+TermHelpFindFileText(FileNum19Value), 32, SearchRec(ConfBuf9View));
      WriteAt(44, FileNum19Value, YesNo(byte(DosStatus=0)));
      Buf201[FileNum19] := byte(DosStatus=0);
      if DosStatus=0 then begin
        inc(SetuNum5);
        WriteAt(54, FileNum19Value, NumberField(HostTotal div 1024, 3)+'k');
      end;
    end;
    if SetuNum5=0 then begin
      ShowErrorMessage('No help files available in '+Temp5, 1);
      ReadKeyCode;
      LastKey := 0;
    end else begin
      Val22 := 1;
      while (Val22<23) and (TermHelpFindFileText(Val22)<>HelpArea) and (Buf201[Val22]<>0) do begin
        inc(Val22);
      end;
      if Val22=23 then begin
        Val22 := 1;
      end;
      repeat
        ConfFlag2 := 0;
        for FileNum19 := 1 to 23 do begin
          ConfFlag4Buffer[FileNum19] := Buf201[FileNum19];
        end;
        ConfFlag3 := 1;
        ConfNum := 315;
        LastKey := PickItem(1, 23, Val22, SetuFlag36, 29, 40, 2);
        if LastKey=315 then begin
          OpenWindow(CentreCol - 17, 5, CentreCol + 17, 15, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32,
  ' Color codes in helpfiles ');
          WriteAt(2, 2, '^n   Normal text color');
          ColourRect(7, 2, 32, 2, SetuFlag33);
          WriteAt(2, 3, '^h   Highlighted text color');
          ColourRect(7, 3, 32, 3, SetuFlag34);
          WriteAt(2, 4, '^b   Bold text color');
          ColourRect(7, 4, 32, 4, FileFlag16);
          WriteAt(2, 5, '^r   Menu bar color');
          ColourRect(7, 5, 32, 5, SetuFlag36);
          WriteAt(2, 6, '^m   Menu color');
          ColourRect(7, 6, 32, 6, SetuFlag31);
          WriteAt(2, 7, '^t   Menu head color');
          ColourRect(7, 7, 32, 7, SetuFlag32);
          WriteAt(2, 8, '^f   Toggle flash/blink');
          ColourRect(7, 8, 32, 8, SetuFlag33 or 128);
          ReadKeyCode;
          CloseWindow;
          LastKey := 0;
        end else begin
          if LastKey<>27 then begin
            if Val22=23 then begin
              ReportDialogsList(Temp5+TermHelpFindFileText(Val22));
              LastKey := 0;
            end else begin
              SetHelpTopic(TermHelpFindFileText(Val22), '');            { Select help for this screen. }
              LastKey := 76;
            end;
          end;
        end;
      until ((Val22<>23) or (LastKey=27)) and (LastKey<>0);
      if LastKey<>76 then begin
        LastKey := 0;
      end;
    end;
    CloseWindow;
  end;
  { Allow for the current screen height. }
  procedure DrawTermHelp;
  var
    Buf203: array[1..2] of byte;
    Idx3: integer absolute Buf203;
    Val23: array[1..2] of byte;
    Idx4: integer absolute Val23;
  begin
    ColourRect(1, HelpPosn2Value, 78, HelpPosn2Value, SetuFlag36);
    MoveCursor(1, HelpPosn2Value);
    UserFlag51 := SetuFlag31;
    ProcessWindows(79, 2, 79, Idx2 - 1, 177);
    Idx3 := Idx2 - 2;
    if (Idx div 10)<>0 then begin
      Idx4 := (((10 * HelpPosn) div (Idx div 10)) * Idx3) div 100;
    end else begin
      Idx4 := 1;
    end;
    if (Idx3 - 1)<Idx4 then begin
      Idx4 := Idx3 - 1;
    end;
    PutCellChar(79, Idx4 + 2, 254);
    WriteColourAt(49, ScreenRows - 1, SetuFlag32, NumberField(HelpPosn, 3));
  end;
  { Display the text with its screen attribute. }
  procedure DrawTermHelp2(Val24: word; Num6: word);
  var
    Val25: byte;
    Val26: byte absolute Val25;
    Buf203: byte;
    Val27: byte absolute Buf203;
    Val28: byte;
    Val29: byte absolute Val28;
    Val23: byte;
    Val30: byte absolute Val23;
  begin
    Val3 := PField(Total8)^[Num6].v;
    Val26 := pos('^', PText255At0(PField2(Total8)^.v[Num6].v)^);
    if (Val26=0) or ((Val26<>0) and (not ((POctetAt02(PField2(Total8)^.v[Num6].v)^[Val26 + 1]) in [98, 102, 104, 109..110,
114, 116]))) then begin
      WriteColourAt(1, TFieldRec(Val24).v, Val3, PadRight(copy(PText255At0(PField2(Total8)^.v[Num6].v)^, 1, 78), 78));
    end else begin
      Val27 := 0;
      Val29 := 0;
      Val30 := POctetAt03(PField2(Total8)^.v[Num6].v)^;
      while (Val27<Val30) and (Val29<78) do begin
        inc(Val27);
        if ((POctetAt02(PField2(Total8)^.v[Num6].v)^[Val27])=94) and ((POctetAt02(PField2(Total8)^.v[Num6].v)^[Val27 + 1])
in [98, 102, 104, 109..110, 114, 116]) then begin
          case POctetAt02(PField2(Total8)^.v[Num6].v)^[Val27 + 1] of
            110: begin
              Val3 := SetuFlag33;
            end;
            109: begin
              Val3 := SetuFlag31;
            end;
            104: begin
              Val3 := SetuFlag34;
            end;
            98: begin
              Val3 := FileFlag16;
            end;
            116: begin
              Val3 := SetuFlag32;
            end;
            114: begin
              Val3 := SetuFlag36;
            end;
            102: begin
              Val3 := Val3 xor 128;
            end;
          end;
          inc(Val27);
        end else begin
          inc(Val29);
          WriteColourAt(Val29, TFieldRec(Val24).v, Val3, chr(POctetAt02(PField2(Total8)^.v[Num6].v)^[Val27]));
        end;
      end;
      WriteColourAt(Val29 + 1, TFieldRec(Val24).v, SetuFlag33, RepeatChar(32, 78 - Val29));
    end;
  end;
  { Process term help. }
  procedure ProcessTermHelp(Val24: byte);
  begin
    if Idx<=Idx2 then begin
      for FileNum19 := 1 to Idx do begin
        DrawTermHelp2(FileNum19, FileNum19);
      end;
      for FileNum19 := word(Idx) + 1 to Idx2 do begin
        ProcessWindows2(1, FileNum19Value, 79, FileNum19Value, 3, 32);
      end;
    end else begin
      for FileNum19 := 1 to Idx2 do begin
        if Idx>=((HelpPosn - HelpPosn2) + FileNum19) then begin
          DrawTermHelp2(FileNum19, word((HelpPosn - HelpPosn2) + FileNum19));
        end else begin
          ProcessWindows2(1, FileNum19Value, 79, FileNum19Value, 3, 32);
        end;
      end;
    end;
    if Val24<>0 then begin
      DrawTermHelp;
    end;
  end;
  { Allow for the current screen height. }
  procedure RunTermHelp2;
  var
    Arg: array[1..2] of byte;
  begin
    if HelpPosn2>1 then begin
      DrawTermHelp2(HelpPosn2, HelpPosn);
      dec(HelpPosn2);
      dec(HelpPosn);
      DrawTermHelp;
    end else begin
      if HelpPosn>1 then begin
        DrawTermHelp2(HelpPosn2, HelpPosn);
        DispatchWindows(2, 1, 1, 78, ScreenRows - 2, 1, SetuFlag33);
        dec(HelpPosn);
        DrawTermHelp2(HelpPosn2, HelpPosn);
        DrawTermHelp;
      end;
    end;
  end;
  { Allow for the current screen height. }
  procedure RunTermHelp3;
  var
    Arg: array[1..2] of byte;
  begin
    if HelpPosn<Idx then begin
      if HelpPosn2<Idx2 then begin
        DrawTermHelp2(HelpPosn2, HelpPosn);
        inc(HelpPosn2);
        inc(HelpPosn);
        DrawTermHelp;
      end else begin
        DrawTermHelp2(HelpPosn2, HelpPosn);
        DispatchWindows(1, 1, 1, 78, ScreenRows - 2, 1, SetuFlag33);
        inc(HelpPosn);
        DrawTermHelp2(HelpPosn2, HelpPosn);
        DrawTermHelp;
      end;
    end;
  end;
  { Return the work area to the heap. }
  procedure TermHelpFreeBuffer2;
  var
    Buf203: array[1..2] of byte;
    Num7: word absolute Buf203;
  begin
    for Num7 := 1 to Idx do begin
      freemem(PField3(Total8)^.v[Num7].v, (POctetAt03(PField2(Total8)^.v[Num7].v)^) + 1);
    end;
    Idx := 0;
  end;
  { Get term help. }
  function GetTermHelp(Val24: byte): byte;
  begin
    case Val24 of
      181: begin
        GetTermHelp := 180;
      end;
      182: begin
        GetTermHelp := 180;
      end;
      183: begin
        GetTermHelp := 191;
      end;
      184: begin
        GetTermHelp := 191;
      end;
      185: begin
        GetTermHelp := 180;
      end;
      186: begin
        GetTermHelp := 179;
      end;
      187: begin
        GetTermHelp := 191;
      end;
      188: begin
        GetTermHelp := 217;
      end;
      189: begin
        GetTermHelp := 217;
      end;
      190: begin
        GetTermHelp := 217;
      end;
      198: begin
        GetTermHelp := 195;
      end;
      199: begin
        GetTermHelp := 195;
      end;
      200: begin
        GetTermHelp := 192;
      end;
      201: begin
        GetTermHelp := 218;
      end;
      202: begin
        GetTermHelp := 193;
      end;
      203: begin
        GetTermHelp := 194;
      end;
      204: begin
        GetTermHelp := 195;
      end;
      205: begin
        GetTermHelp := 196;
      end;
      206: begin
        GetTermHelp := 197;
      end;
      207: begin
        GetTermHelp := 193;
      end;
      208: begin
        GetTermHelp := 193;
      end;
      209: begin
        GetTermHelp := 194;
      end;
      210: begin
        GetTermHelp := 194;
      end;
      211: begin
        GetTermHelp := 192;
      end;
      212: begin
        GetTermHelp := 192;
      end;
      213: begin
        GetTermHelp := 218;
      end;
      214: begin
        GetTermHelp := 218;
      end;
      215: begin
        GetTermHelp := 197;
      end;
      216: begin
        GetTermHelp := 197;
      end;
      221: begin
        GetTermHelp := 219;
      end;
      222: begin
        GetTermHelp := 219;
      end;
      249: begin
        GetTermHelp := 250;
      end;
      else begin
        GetTermHelp := Val24;
      end;
    end;
  end;
  { Process term help. }
  procedure ProcessTermHelp2(var Val24; Num6: word);
  var
    Val25: byte;
    Val26: byte absolute Val25;
  begin
    for Val26 := 1 to byte(Val24) do begin
      TOctetAt0(Val24)[Val26] := GetTermHelp(TOctetAt0(Val24)[Val26]);
    end;
  end;
  { Start the directory search. }
  function TermHelpAllocBufferMemory: byte;
  var
    Buf204: array[1..257] of byte;
    Val31: byte absolute Buf204;
    Temp6: string absolute Buf204;
  begin
    TermHelpAllocBufferMemory := 0;
    Idx := 0;
    if (HelpFlag4=0) or ((HelpFlag5<>92) and (HelpFlag6<>58)) then begin
      Temp2 := ProgFlagView+HelpFlag4View+HelpArea;
    end else begin
      Temp2 := HelpFlag4View+HelpArea;
    end;
    findfirst(Temp2, 32, SearchRec(ConfBuf9View));
    if DosStatus<>0 then begin
      Temp2 := ProgFlagView+HelpArea;
    end;
    assign(Temp, Temp2);
    settextbuf(Temp, UIFlag40, 4096);
    reset(Temp);
    if ioresult=0 then begin
      Val3 := SetuFlag33;
      ShowTermUtil('Loading helpfile');
      while ((byte(eof(Temp)))=0) and (Idx<1000) and (maxavail>10000) do begin
        inc(Idx);
        readln(Temp, Temp6);
        if (InfoNum3=850) or (SetuFlag28<>0) then begin
          ProcessTermHelp2(Temp6, 255);
        end;
        getmem(PField3(Total8)^.v[Idx].v, Val31 + 1);                   { Allocate the work area. }
        PText255At0(PField2(Total8)^.v[Idx].v)^ := Temp6;
        FileNum19 := pos(#12, PText255At0(PField2(Total8)^.v[Idx].v)^);
        if FileNum19<>0 then begin
          delete(PText255At0(PField2(Total8)^.v[Idx].v)^, FileNum19, 1);
        end;
        PField(Total8)^[Idx].v := Val3;
        if (pos('^', PText255At0(PField2(Total8)^.v[Idx].v)^))<>0 then begin
          Val5 := GetStrUtil12('^h', PText255At0(PField2(Total8)^.v[Idx].v)^);
          Val7 := GetStrUtil12('^n', PText255At0(PField2(Total8)^.v[Idx].v)^);
          Val9 := GetStrUtil12('^b', PText255At0(PField2(Total8)^.v[Idx].v)^);
          Val11 := GetStrUtil12('^t', PText255At0(PField2(Total8)^.v[Idx].v)^);
          Val13 := GetStrUtil12('^m', PText255At0(PField2(Total8)^.v[Idx].v)^);
          Val15 := GetStrUtil12('^r', PText255At0(PField2(Total8)^.v[Idx].v)^);
          Val17 := GetStrUtil12('^f', PText255At0(PField2(Total8)^.v[Idx].v)^);
          if (Val5>Val9) and (Val5>Val7) and (Val5>Val11) and (Val5>Val13) and (Val5>Val15) and (
Val5>Val17) then begin
            Val3 := SetuFlag34;
          end else begin
            if (Val9>Val5) and (Val9>Val7) and (Val9>Val11) and (Val9>Val13) and (Val9>Val15) and (
Val9>Val17) then begin
              Val3 := FileFlag16;
            end else begin
              if (Val7>Val5) and (Val7>Val9) and (Val7>Val11) and (Val7>Val13) and (Val7>Val15) and (
Val7>Val17) then begin
                Val3 := SetuFlag33;
              end else begin
                if (Val11>Val5) and (Val11>Val9) and (Val11>Val7) and (Val11>Val13) and (Val11>Val15)
and (Val11>Val17) then begin
                  Val3 := SetuFlag32;
                end else begin
                  if (Val13>Val5) and (Val13>Val9) and (Val13>Val11) and (Val13>Val7) and (Val13>Val15)
and (Val13>Val17) then begin
                    Val3 := SetuFlag31;
                  end else begin
                    if (Val15>Val5) and (Val15>Val9) and (Val15>Val11) and (Val15>Val7) and (
Val15>Val13) and (Val15>Val17) then begin
                      Val3 := SetuFlag36;
                    end else begin
                      if (Val17>Val5) and (Val17>Val9) and (Val17>Val11) and (Val17>Val7) and (
Val17>Val13) and (Val17>Val15) then begin
                        Val3 := Val3 xor 128;
                      end;
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
      CloseWindow;
      if maxavail<=10000 then begin
        ShowErrorMessage('Not enough memory, entire help not loaded', 1);
      end else begin
        if (byte(eof(Temp)))=0 then begin
          ShowErrorMessage('Help file to big, max '+LongStr(1000)+' lines', 1);
        end;
      end;
      close(Temp);
      FidoNum3 := ioresult;
      if Idx=0 then begin
        ShowErrorMessage('Empty helpfile : '+HelpArea, 1);
      end else begin
        TermHelpAllocBufferMemory := 1;
      end;
    end else begin
      ShowErrorMessage('Could not open helpfile : '+HelpArea, 1);
    end;
  end;
  { Fold the text to upper case. }
  function UpperTermHelp: byte;
  begin
    UpperTermHelp := 0;
    Temp3 := UpperString(Temp3);
    inc(HelpPosn);
    if HelpPosn>Idx then begin
      HelpPosn := Idx;
    end;
    FidoFlag23 := 0;
    if Val18<>0 then begin
      for FileNum19 := HelpPosn to Idx do begin
        if (pos(Temp3, UpperString(PText255At0(PField2(Total8)^.v[FileNum19].v)^)))<>0 then begin
          HelpPosn := FileNum19;
          FileNum19 := Idx;
          FidoFlag23 := 1;
        end;
      end;
    end;
    if HelpFlag<>0 then begin
      for FileNum19 := word(HelpPosn) + 1 to Idx do begin
        if (pos(HelpFlagView, UpperString(PText255At0(PField2(Total8)^.v[FileNum19].v)^)))<>0 then begin
          HelpPosn := FileNum19;
          FileNum19 := Idx;
          FidoFlag23 := 1;
        end;
      end;
    end;
    if FidoFlag23<>0 then begin
      UpperTermHelp := 1;
      if Idx<=Idx2 then begin
        HelpPosn2 := HelpPosn;
      end else begin
        if (Idx - HelpPosn)>=Idx2 then begin
          HelpPosn2 := 1;
        end else begin
          HelpPosn2 := Idx2 - (Idx - HelpPosn);
        end;
      end;
      ProcessTermHelp(1);
    end else begin
      dec(HelpPosn);
    end;
  end;
  { Allocate the work area. }
  procedure TermHelpAllocBufferMemory2;
  begin
    if memavail<9096 then begin
      ShowErrorMessage('Not enough memory for help', 1);
    end else begin
      getmem(Addr, 5000);
      if TermHelpAllocBufferMemory<>0 then begin
        Idx2 := ScreenRows - 2;
        OpenWindow(CentreCol - 39, 1, CentreCol + 40, ScreenRows, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, '');
        DrawTermHelp;
        UserFlag51 := SetuFlag31;
        Val3 := SetuFlag33;
        PutCellChar(79, 1, 30);
        PutCellChar(79, Val, 31);
        ImpoFlag7Text := chr(HelpFlag3)+' '+HelpArea+' '+chr(HelpFlag2);
        WriteAt(79 - ImpoFlag7, ScreenRows - 1, ImpoFlag7Text);
        WriteAt(2, ScreenRows - 1, chr(HelpFlag3)+' F Find keyword  E Edit  F1,L Load other '+chr(HelpFlag2));
        WriteAt(47, ScreenRows - 1, chr(HelpFlag3)+'     '+chr(HelpFlag2));
        ColourRect(3, ScreenRows - 1, 43, ScreenRows - 1, SetuFlag32);
        ColourRect(48, ScreenRows - 1, 52, ScreenRows - 1, SetuFlag32);
        ColourRect(80 - ImpoFlag7, ScreenRows - 1, 77, ScreenRows - 1, SetuFlag32);
        RunWindows4;
        if (HelpArea2Value<>0) or (HelpFlag<>0) then begin
          HelpPosnCount := 65537;
          Temp3 := HelpArea2;
          if UpperTermHelp=0 then begin
            HelpPosnCount := 65537;
            ProcessTermHelp(1);
            if HelpArea2Value<>0 then begin
              ShowErrorMessage('Could not find keyword: '+HelpArea2, 1);
            end;
          end;
        end else begin
          ProcessTermHelp(0);
          if (HelpPosn=1) and (HelpPosn2=1) then begin
            inc(HelpPosn, Idx2 - 1);
            if HelpPosn>Idx then begin
              HelpPosn := Idx;
            end;
            if Idx2<Idx then begin
              HelpPosn2 := Idx2;
            end else begin
              HelpPosn2 := Idx;
            end;
          end;
          DrawTermHelp;
        end;
        Val18 := 0;
        repeat
          LastKey := GetWinPick10(ReadKeyCode);
          StartClock(6);                                                { Mark the start of the interval. }
          case LastKey of
            76, 315: begin
              RunTermHelp;
            end;
            328: begin
              RunTermHelp2;
            end;
            336: begin
              RunTermHelp3;
            end;
            329: begin
              if HelpPosn>1 then begin
                dec(HelpPosn, Idx2);
                if HelpPosn<1 then begin
                  HelpPosn := 1;
                end;
                HelpPosn2 := 1;
                ProcessTermHelp(1);
              end;
            end;
            337: begin
              if HelpPosn<Idx then begin
                inc(HelpPosn, Idx2);
                if HelpPosn>Idx then begin
                  HelpPosn := Idx;
                end;
                if Idx2<Idx then begin
                  HelpPosn2 := Idx2;
                end else begin
                  HelpPosn2 := Idx;
                end;
                ProcessTermHelp(1);
              end;
            end;
            327: begin
              if HelpPosn>1 then begin
                HelpPosnCount := 65537;
                ProcessTermHelp(1);
              end;
            end;
            335: begin
              if HelpPosn<Idx then begin
                if Idx2<Idx then begin
                  HelpPosn2 := Idx2;
                end else begin
                  HelpPosn2 := Idx;
                end;
                HelpPosn := Idx;
                ProcessTermHelp(1);
              end;
            end;
            70, 102: begin
              UserFlag := 1;
              ImpoFlag7Text := Temp3;
              SetuNum5 := ShowTermUtil2(ImpoFlag7Text, 'Forward search, Enter keyword to find', 39, AllCharsView);
              Temp3 := copy(ImpoFlag7Text, 1, 20);
              UserFlag := 0;
              HelpFlag := 0;
              if (SetuNum5<>27) and (SetuNum5<>65535) then begin
                UpperTermHelp;
              end;
            end;
          end;
        until (LastKey=27) or (LastKey=13) or (LastKey=32) or (LastKey=69) or (LastKey=76) or (LastKey=301);
        CloseWindow;
        TermHelpFreeBuffer2;
      end else begin
        RunTermHelp;
      end;
      freemem(Addr, 5000);                                              { Return the work area to the heap. }
    end;
  end;
begin
  Temp4 := HelpArea;
  Total9 := HelpBufCount;
  HelpBufPtr := @RunWinPick6;
  Total10 := HelpAddrCount;
  HelpAddr := @GetWinPick11;
  move(ConfFlag5, Val19, 25);
  repeat
    TermHelpAllocBufferMemory2;
    if LastKey=69 then begin
      ReportDialogsEditor(Temp2+FormatTermUtilLine(HelpPosn));
      LastKey := 69;
    end else begin
      if LastKey=76 then begin
        LastKey := 69;
      end;
    end;
  until LastKey<>69;
  LastKey := 0;
  HelpBufCount := Total9;
  HelpAddrCount := Total10;
  HelpArea := Temp4;
  move(Val19, ConfFlag5, 25);
end;
end.
