{ Fax modem init strings. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FaxInit;
interface
uses TTypes;
procedure FaxInitAllocBuffer;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermHelp, TermUtil, WinPick, KeyInput, Windows, StrUtil, OpCrt;
type
  TBlock0=array[1..2] of TStr121; PField=^TBlock0;
  TBlock02=array[1..2] of record v: TStr80; f: array[1..41] of byte end; PField2=^TBlock02;
  TBlock03=array[1..2] of TByteArray122; PField3=^TBlock03;
  TBlock51=record case byte of 0: (p: array[0..80] of byte; v: array[1..2] of TStr121) end;
  PField4=^TBlock51;
  TBlock512=record case byte of 0: (p: array[0..80] of byte; v: array[1..2] of record v: TStr40; f: array[1..81] of byte
end) end; PField5=^TBlock512;
var
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  SetuNum5Value: byte absolute SetuNum5;
{ Window for Fax init strings. }
procedure FaxInitAllocBuffer;
var
  Buf190: array[1..4] of byte;
  Total8: longint absolute Buf190;
  Addr: pointer absolute Buf190;
  Val: byte;
  Val2: byte absolute Val;
  Buf191: array[1..3] of byte;
  Idx: integer absolute Buf191;
  Buf192: array[1..2] of byte;
  Val3: byte absolute Buf192;
  Idx2: integer absolute Buf192;
begin
  if memavail<20000 then begin
  end else begin
    if TermUtilAssignFile('FAX\TERMINAT.FAX')<>0 then begin
      getmem(Addr, 12200);
      for FileNum19 := 1 to 100 do begin
        fillchar(PField3(Total8)^[FileNum19], 122, 0);
      end;
      Val2 := 0;
      while ((byte(eof(FidoStream)))=0) and (Val2<100) do begin
        inc(Val2);
        readln(FidoStream, PField2(Total8)^[Val2].v);
        readln(FidoStream, PField5(Total8)^.v[Val2].v);
      end;
      OpenWindow(ScreenCols - 54, 1, ScreenCols - 1, 22, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, ' Fax init strings ');
      UserFlag51 := SetuFlag31;
      WriteAt(1, 0, chr(HelpFlag3)+' Total modems : '+NumberField(Val2, 3)+' '+chr(HelpFlag2));
      UserFlag51 := SetuFlag33;
      Idx := 1;
      Idx2 := 1;
      repeat
        SetHelpTopic('', '');                                           { Select help for this screen. }
        for SetuNum5 := 1 to 20 do begin
          WriteAt(1, SetuNum5Value, PadRight(copy(' '+PField(Total8)^[word((Idx - Idx2) + SetuNum5)], 1, 51),
51));
        end;
        ColourRect(1, Val3, 51, Val3, SetuFlag36);
        MoveCursor(2, Val3);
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
              if Val2>Idx then begin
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
              Idx := Val2;
              if Val2<20 then begin
                Idx2 := Val2;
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
              if Val2<Idx then begin
                Idx := Val2;
              end;
              if Val2<20 then begin
                Idx2 := Val2;
              end else begin
                Idx2 := 20;
              end;
            end;
            13, 32: begin
              FaxSArea := copy(PField4(Total8)^.v[Idx], 1, 21);
              LastKey := 27;
            end;
          end;
        end;
      until (LastKey=27) or (LastKey=255);
      LastKey := 0;
      CloseWindow;
      freemem(Addr, 12200);                                             { Return the work area to the heap. }
    end else begin
      ShowErrorMessage('Could not open TERMINAT.FAX', 1);
    end;
  end;
end;
end.
