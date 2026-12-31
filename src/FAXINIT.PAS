{ Fax modem init strings. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FaxInit;
interface
uses TTypes;
procedure FaxInitUpdate;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermHelp, TermUtil, WinPick, KeyInput, Windows, StrUtil, OpCrt;
type
  TBlock0=array[1..2] of record v: byte; f: array[1..75] of byte end; PField=^TBlock0;
  TBlock02=array[1..2] of record v: TStr70; f: array[1..5] of byte end; PField2=^TBlock02;
  TBlock03=array[1..2] of TStr75; PField3=^TBlock03;
  TBlock47=record case byte of 0: (p: array[0..70] of byte; v: array[1..2] of record v: byte; f: array[1..75] of byte end)
end; PField4=^TBlock47;
  TBlock48=record case byte of 0: (p: array[0..71] of byte; v: array[1..2] of record v: longint; f: array[1..72] of byte
end) end; PField5=^TBlock48;
  TBlock482=record case byte of 0: (p: array[0..71] of byte; v: array[1..2] of record v: pointer; f: array[1..72] of byte
end) end; PField6=^TBlock482;
var
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  FaxSFlag5View: TStr38 absolute FaxSFlag5;
  ImpoFlag8Text: string absolute ImpoFlag8;
  HostBuf3Buffer: array[0..1] of TStr79 absolute HostBuf3;
{ Fax init update. }
procedure FaxInitUpdate;
var
  Buf194: array[1..4] of byte;
  Total8: longint absolute Buf194;
  Addr: pointer absolute Buf194;
  Buf195: array[1..2] of byte;
  Num6: word absolute Buf195;
  Buf196: array[1..2] of byte;
  Idx: integer absolute Buf196;
  Buf197: array[1..2] of byte;
  Val: byte absolute Buf197;
  Idx2: integer absolute Buf197;
  Buf198: array[1..2] of byte;
  Val2: byte absolute Buf198;
  Num7: word absolute Buf198;
  { Fax init get. }
  function FaxInitGet(Temp: word): string;
  begin
    if (PField4(Total8)^.v[Temp].v)=0 then begin
      FaxInitGet := PText255At0(PField5(Total8)^.v[Temp].v)^;
    end else begin
      FaxInitGet := HostBuf3Buffer[PField4(Total8)^.v[Temp].v];
    end;
  end;
  { Initstring settings and help. }
  procedure FaxInitUpdate2(var Temp: openstring);
  var
    Buf199: array[1..2] of byte;
    Num8: word absolute Buf199;
  begin
    Temp := GetStrUtil15(Temp);
    Num8 := 1;
    repeat
      if (Num8 mod 2)=0 then begin
        byte(Temp[Num8]) := byte(Temp[Num8]) xor 128;
      end else begin
        byte(Temp[Num8]) := byte(Temp[Num8]) xor 255;
      end;
      inc(Num8);
    until byte(Temp[0])<Num8;
  end;
begin
  if memavail<20000 then begin
  end else begin
    if TermUtilAssignFile('FAX\TERMINAT.FAX')<>0 then begin
      getmem(Addr, 22800);
      for CallNum := 1 to 300 do begin
        PField(Total8)^[CallNum].v := 0;
        PField4(Total8)^.v[CallNum].v := 0;
        PField5(Total8)^.v[CallNum].v := 0;
      end;
      Num6 := 0;
      for CallNum := 1 to 7 do begin
        readln(PhonStream);
      end;
      for CallNum := 1 to 8 do begin
        readln(PhonStream, ImpoFlag8Text);
        HostBuf3Buffer[CallNum] := copy(ImpoFlag8Text, 7, 80);
      end;
      readln(PhonStream);
      while ((byte(eof(PhonStream)))=0) and (Num6<300) do begin
        inc(Num6);
        readln(PhonStream, ImpoFlag8Text);
        FaxInitUpdate2(ImpoFlag8Text);
        PField2(Total8)^[Num6].v := copy(ImpoFlag8Text, 1, 70);
        readln(PhonStream, ImpoFlag8Text);
        FaxInitUpdate2(ImpoFlag8Text);
        if (ImpoFlag8<>0) and (copy(ImpoFlag8Text, 1, 4)='@DEF') then begin
          PField4(Total8)^.v[Num6].v := word(LeadingNumber(chr(FaxIFlag)));
          if not ((PField4(Total8)^.v[Num6].v) in [1..8]) then begin
            PField4(Total8)^.v[Num6].v := 1;
          end;
        end else begin
          getmem(PField6(Total8)^.v[Num6].v, 41);                       { Allocate the work area. }
          PText40At0(PField5(Total8)^.v[Num6].v)^ := copy(ImpoFlag8Text, 1, 40);
        end;
      end;
      OpenWindow(ScreenCols - 70, 1, ScreenCols - 1, 22, ConfFlag30, UserFlag9, 3, 0, HostFlag27, ' Fax init strings ');
      UserFlag50 := ConfFlag30;
      WriteAt(1, 0, chr(HelpFlag3)+' Total faxmodems : '+NumberField(Num6, 3)+' '+chr(HelpFlag2));
      Idx := 1;
      Idx2 := 1;
      repeat
        SetHelpTopic('FAXMANAG.HLP', '^hInitstring^n');
        UserFlag50 := UserFlag9;
        for Num7 := 1 to 20 do begin
          WriteAt(1, Val2, PadRight(copy(' '+PField3(Total8)^[word((Idx - Idx2) + Num7)], 1, 68), 68));
        end;
        WindFlag24 := 0;
        WriteColourAt(1, ScreenRows, 7, PadRight('Init: '+FaxInitGet(Idx), ScreenCols));
        WindFlag24 := 1;
        ColourRect(1, Val, 68, Val, ConfFlag31);
        MoveCursor(2, Val);
        LastKey := ReadKeyCode;
        if LastKey<>27 then begin
          case LastKey of
            315: begin
              ShowContextHelp;
            end;
            328: begin
              if Idx>1 then begin
                dec(Idx);
              end;
              if Idx2>1 then begin
                dec(Idx2);
              end;
            end;
            336: begin
              if Idx<Num6 then begin
                inc(Idx);
                if Idx2<20 then begin
                  inc(Idx2);
                end;
              end;
            end;
            327: begin
              Idx := 1;
              Idx2 := 1;
            end;
            335: begin
              Idx := Num6;
              if Num6<20 then begin
                Idx2 := Num6;
              end else begin
                Idx2 := 20;
              end;
            end;
            329: begin
              dec(Idx, 10);
              dec(Idx2, 10);
              if Idx<1 then begin
                Idx := 1;
              end;
              if Idx2<1 then begin
                Idx2 := 1;
              end;
            end;
            337: begin
              inc(Idx, 20);
              if Idx>Num6 then begin
                Idx := Num6;
              end;
              if Num6<20 then begin
                Idx2 := Num6;
              end else begin
                Idx2 := 20;
              end;
            end;
            13, 32: begin
              FaxSFlag5View := copy(FaxInitGet(Idx), 1, 39);
              LastKey := 27;
            end;
          end;
        end;
      until (LastKey=27) or (LastKey=255);
      LastKey := 0;
      CloseWindow;
      for CallNum := 1 to Num6 do begin
        if (PField4(Total8)^.v[CallNum].v)=0 then begin
          freemem(PField6(Total8)^.v[CallNum].v, 41);                   { Return the work area to the heap. }
        end;
      end;
      freemem(Addr, 22800);
    end else begin
      ShowErrorMessage('Could not open FAX\TERMINAT.FAX', 1);
    end;
  end;
end;
end.
