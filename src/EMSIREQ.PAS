{ IEMSI / EMSI request. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit EmsiReq;
interface
uses TTypes;
procedure ReportEmsiReqPassword;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermUtil, TermEng, Windows, MenuFmt, StrUtil, OpCrt;
var
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  KeysFlag11Text: string absolute KeysFlag11;
  Slot107: array[0..1] of record v: byte; f: array[1..40] of byte end absolute EmsiBuf;
  EmsiBufBuffer: array[0..1] of TStr40 absolute EmsiBuf;
  Slot108: array[0..1] of record v: byte; f: array[1..40] of byte end absolute EmsiBuf2;
  EmsiBuf2Buffer: array[0..1] of TStr40 absolute EmsiBuf2;
  EmsiBuf3Buffer2: array[0..1] of array[0..40] of byte absolute EmsiBuf3;
  Slot109: array[0..1] of record v: byte; f: array[1..40] of byte end absolute EmsiBuf3;
  EmsiBuf3Buffer: array[0..1] of TStr40 absolute EmsiBuf3;
  UserBuf5Buffer: array[0..1] of TStr189 absolute UserBuf5;
  Slot105: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf7;
  UserBuf7Buffer: array[0..1] of TStr189 absolute UserBuf7;
  EmsiFlag5Word: word absolute EmsiFlag5;
  ImpoFlag7Text: string absolute ImpoFlag7;
  UIAddr3View: TCallBack3 absolute UIAddr3;
{ Mark the start of the interval. }
procedure ReportEmsiReqPassword;
var
  Val: byte;
  Val2: byte absolute Val;
  Buf190: array[1..3] of byte;
  Temp: TStr1 absolute Buf190;
begin
  if ElapsedSecs(6)<1 then begin
  end else begin
    StartClock(6);
    Val2 := Slot109[EmsiFlag7].v;
    if (UserFlag14<ElapsedSecs(1)) or (Val2=0) or (KeysPosn=(-1)) then begin
      EmsiFlag7 := 0;
    end else begin
      if (EmsiFlag=0) and ((pos('**EMSI_REQA77E'#13, UpperString(KeysFlag11Text)))<>0) then begin
        UpperTermEngDial(#27#27, 0);
        TermEngClearBuffer;
        EmsiFlag := 1;
        ShowTermUtil('EMSI request sending 2 escapes');
        WaitTicks(75);
        CloseWindow;
      end;
      if (UserFlag13 * 10)>ElapsedTicks(1) then begin
      end else begin
        if (pos('!I', UpperString(EmsiBuf3Buffer[EmsiFlag7])))<>0 then begin
          KeysFlag24 := 0;
        end;
        while EmsiFlag6<=(Val2 - 1) do begin
          WaitTicks(2);
          if (UIAddr3View(EngTotal)<>0) or (KeyReady<>0) then begin
            exit;
          end;
          if ((EmsiBuf3Buffer2[EmsiFlag7][EmsiFlag6 + 1])=33) and (EmsiFlag6<(Val2 - 1)) then begin
            case byte(upcase(chr(EmsiBuf3Buffer2[EmsiFlag7][EmsiFlag6 + 2]))) of
              33: begin
                UpperTermEngDial('!', 0);
                inc(EmsiFlag6, 2);
              end;
              69: begin
                if EmsiFlag=0 then begin
                  EmsiFlag := 1;
                  ShowTermUtil('Escaping');
                  UpperTermEngDial(#13#13#27'~'#27'~'#27'~', 0);
                  TermEngClearBuffer;
                  CloseWindow;
                  repeat
                    UpperTermEngDial(#27'~'#27'~', 0);
                  until (UIAddr3View(EngTotal)<>0) or (KeyReady<>0) or (((UserFlag13 * 10) + 50)<ElapsedTicks(1));
                  inc(EmsiFlag6, 2);
                end else begin
                  inc(EmsiFlag6, 2);
                end;
              end;
              68: begin
                SetuNum5 := EmsiFlag6 + 3;
                FileNum19 := 0;
                while (EmsiBuf3Buffer2[EmsiFlag7][SetuNum5] in [48..57]) and (Val2>SetuNum5) and (FileNum19<2) do begin
                  inc(SetuNum5);
                  inc(FileNum19);
                end;
                if FileNum19=0 then begin
                  EmsiFlag5Word := 1;
                end else begin
                  EmsiFlag5Word := LeadingNumber(copy(EmsiBuf3Buffer[EmsiFlag7], EmsiFlag6 + 3, FileNum19));
                end;
                inc(EmsiFlag6, byte(FileNum19 + 2));
                ScanMenuFmt(100 * EmsiFlag5Word);
              end;
              87: begin
                ImpoFlag7Text := UpperString(KeysFlag11Text);
                FidoFlag23 := 0;
                for FileNum19 := 1 to 20 do begin
                  if (Slot107[FileNum19].v<>0) and (pos(EmsiBufBuffer[FileNum19], ImpoFlag7Text)<>0) then begin
                    FidoFlag23 := 1;
                  end;
                end;
                if FidoFlag23<>0 then begin
                  inc(EmsiFlag6, 2);
                  TermEngClearBuffer;
                end else begin
                  exit;
                end;
              end;
              78: begin
                Temp := GetTermUtil8;
                WaitTicks(10);
                UpperTermEngDial(UserBuf5Buffer[KeysFlag17]+Temp+#13, 1);
                inc(EmsiFlag6, 2);
              end;
              70: begin
                FileNum19 := pos(' ', UserBuf5Buffer[KeysFlag17]);
                WaitTicks(10);
                UpperTermEngDial(copy(UserBuf5Buffer[KeysFlag17], 1, FileNum19 - 1)+#13, 1);
                inc(EmsiFlag6, 2);
              end;
              76: begin
                FileNum19 := pos(' ', UserBuf5Buffer[KeysFlag17]);
                WaitTicks(10);
                UpperTermEngDial(copy(UserBuf5Buffer[KeysFlag17], FileNum19 + 1, 255)+#13, 1);
                inc(EmsiFlag6, 2);
              end;
              80: begin
                FidoFlag23 := 0;
                ImpoFlag7Text := UpperString(KeysFlag11Text);
                for FileNum19 := 1 to 20 do begin
                  if (Slot108[FileNum19].v<>0) and (pos(EmsiBuf2Buffer[FileNum19], ImpoFlag7Text)<>0) then begin
                    FidoFlag23 := 1;
                  end;
                end;
                if FidoFlag23<>0 then begin
                  TermEngClearBuffer;
                  WaitTicks(10);
                  if (POctetAt78(DialTotalBuffer[KeysPosn])^.v)<>0 then begin
                    UpperTermEngDial(PText255At78(DialTotalBuffer[KeysPosn])^.v+#13, 1);
                  end else begin
                    if Slot105[KeysFlag17].v<>0 then begin
                      UpperTermEngDial(UserBuf7Buffer[KeysFlag17]+#13, 1);
                    end else begin
                      ShowErrorMessage('No default password defined', 1);
                    end;
                  end;
                  inc(EmsiFlag6, 2);
                end else begin
                  exit;
                end;
              end;
              73: begin
                inc(EmsiFlag6, 2);
              end;
              48..57: begin
                SetuNum5 := EmsiFlag6 + 2;
                FileNum19 := 1;
                while ((EmsiBuf3Buffer2[EmsiFlag7][SetuNum5 + 1]) in [48..57]) and (Val2>SetuNum5) and (FileNum19<3) do
begin
                  inc(SetuNum5);
                  inc(FileNum19);
                end;
                EmsiFlag5Word := LeadingNumber(copy(EmsiBuf3Buffer[EmsiFlag7], EmsiFlag6 + 2, FileNum19));
                inc(EmsiFlag6, byte(FileNum19 + 1));
                if EmsiFlag5Word<256 then begin
                  UpperTermEngDial(chr(EmsiFlag5), 1);
                end;
              end;
            end;
          end else begin
            UpperTermEngDial(chr(EmsiBuf3Buffer2[EmsiFlag7][EmsiFlag6 + 1]), 1);
            inc(EmsiFlag6);
          end;
        end;
        if EmsiFlag6>=Val2 then begin
          EmsiFlag7 := 0;
        end;
      end;
    end;
  end;
end;
end.
