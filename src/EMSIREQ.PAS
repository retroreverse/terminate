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
  KeysFlag10Text: string absolute KeysFlag10;
  Slot124: array[0..1] of record v: byte; f: array[1..40] of byte end absolute EmsiBuf;
  EmsiBufBuffer: array[0..1] of TStr40 absolute EmsiBuf;
  Slot125: array[0..1] of record v: byte; f: array[1..40] of byte end absolute EmsiBuf2;
  EmsiBuf2Buffer: array[0..1] of TStr40 absolute EmsiBuf2;
  EmsiBuf3Buffer2: array[0..1] of array[0..40] of byte absolute EmsiBuf3;
  Slot126: array[0..1] of record v: byte; f: array[1..40] of byte end absolute EmsiBuf3;
  EmsiBuf3Buffer: array[0..1] of TStr40 absolute EmsiBuf3;
  UserBuf5Buffer: array[0..1] of TStr189 absolute UserBuf5;
  Slot121: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf7;
  UserBuf7Buffer: array[0..1] of TStr189 absolute UserBuf7;
  EmsiFlag6Word: word absolute EmsiFlag6;
  ImpoFlag8Text: string absolute ImpoFlag8;
  UIAddr3View: TCallBack3 absolute UIAddr3;
{ Mark the start of the interval. }
procedure ReportEmsiReqPassword;
var
  Val: byte;
  Val2: byte absolute Val;
  Buf194: array[1..3] of byte;
  Temp: TStr1 absolute Buf194;
begin
  if ElapsedSecs(6)<1 then begin
  end else begin
    StartClock(6);
    Val2 := Slot126[EmsiFlag8].v;
    if (UserFlag15<ElapsedSecs(1)) or (Val2=0) or (KeysPosn=(-1)) then begin
      EmsiFlag8 := 0;
    end else begin
      if (EmsiFlag=0) and ((pos('**EMSI_REQA77E'#13, UpperString(KeysFlag10Text)))<>0) then begin
        UpperTermEngDial(#27#27, 0);
        TermEngClearBuffer;
        EmsiFlag := 1;
        ShowTermUtil('EMSI request sending 2 escapes');
        WaitTicks(75);
        CloseWindow;
      end;
      if (UserFlag14 * 10)>ElapsedTicks(1) then begin
      end else begin
        if (pos('!I', UpperString(EmsiBuf3Buffer[EmsiFlag8])))<>0 then begin
          KeysFlag23 := 0;
        end;
        while EmsiFlag7<=(Val2 - 1) do begin
          WaitTicks(2);
          if (UIAddr3View(EngTotal)<>0) or (KeyReady<>0) then begin
            exit;
          end;
          if ((EmsiBuf3Buffer2[EmsiFlag8][EmsiFlag7 + 1])=33) and (EmsiFlag7<(Val2 - 1)) then begin
            case byte(upcase(chr(EmsiBuf3Buffer2[EmsiFlag8][EmsiFlag7 + 2]))) of
              33: begin
                UpperTermEngDial('!', 0);
                inc(EmsiFlag7, 2);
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
                  until (UIAddr3View(EngTotal)<>0) or (KeyReady<>0) or (((UserFlag14 * 10) + 50)<ElapsedTicks(1));
                  inc(EmsiFlag7, 2);
                end else begin
                  inc(EmsiFlag7, 2);
                end;
              end;
              68: begin
                SetuNum4 := EmsiFlag7 + 3;
                CallNum := 0;
                while (EmsiBuf3Buffer2[EmsiFlag8][SetuNum4] in [48..57]) and (Val2>SetuNum4) and (CallNum<2) do begin
                  inc(SetuNum4);
                  inc(CallNum);
                end;
                if CallNum=0 then begin
                  EmsiFlag6Word := 1;
                end else begin
                  EmsiFlag6Word := LeadingNumber(copy(EmsiBuf3Buffer[EmsiFlag8], EmsiFlag7 + 3, CallNum));
                end;
                inc(EmsiFlag7, byte(CallNum + 2));
                ScanMenuFmt(100 * EmsiFlag6Word);
              end;
              87: begin
                ImpoFlag8Text := UpperString(KeysFlag10Text);
                FidoFlag25 := 0;
                for CallNum := 1 to 20 do begin
                  if (Slot124[CallNum].v<>0) and (pos(EmsiBufBuffer[CallNum], ImpoFlag8Text)<>0) then begin
                    FidoFlag25 := 1;
                  end;
                end;
                if FidoFlag25<>0 then begin
                  inc(EmsiFlag7, 2);
                  TermEngClearBuffer;
                end else begin
                  exit;
                end;
              end;
              78: begin
                Temp := GetTermUtil8;
                WaitTicks(10);
                UpperTermEngDial(UserBuf5Buffer[KeysFlag16]+Temp+#13, 1);
                inc(EmsiFlag7, 2);
              end;
              70: begin
                CallNum := pos(' ', UserBuf5Buffer[KeysFlag16]);
                WaitTicks(10);
                UpperTermEngDial(copy(UserBuf5Buffer[KeysFlag16], 1, CallNum - 1)+#13, 1);
                inc(EmsiFlag7, 2);
              end;
              76: begin
                CallNum := pos(' ', UserBuf5Buffer[KeysFlag16]);
                WaitTicks(10);
                UpperTermEngDial(copy(UserBuf5Buffer[KeysFlag16], CallNum + 1, 255)+#13, 1);
                inc(EmsiFlag7, 2);
              end;
              80: begin
                FidoFlag25 := 0;
                ImpoFlag8Text := UpperString(KeysFlag10Text);
                for CallNum := 1 to 20 do begin
                  if (Slot125[CallNum].v<>0) and (pos(EmsiBuf2Buffer[CallNum], ImpoFlag8Text)<>0) then begin
                    FidoFlag25 := 1;
                  end;
                end;
                if FidoFlag25<>0 then begin
                  TermEngClearBuffer;
                  WaitTicks(10);
                  if (POctetAt78(DialTotalBuffer[KeysPosn])^.v)<>0 then begin
                    UpperTermEngDial(PText255At78(DialTotalBuffer[KeysPosn])^.v+#13, 1);
                  end else begin
                    if Slot121[KeysFlag16].v<>0 then begin
                      UpperTermEngDial(UserBuf7Buffer[KeysFlag16]+#13, 1);
                    end else begin
                      ShowErrorMessage('No default password defined', 1);
                    end;
                  end;
                  inc(EmsiFlag7, 2);
                end else begin
                  exit;
                end;
              end;
              73: begin
                inc(EmsiFlag7, 2);
              end;
              48..57: begin
                SetuNum4 := EmsiFlag7 + 2;
                CallNum := 1;
                while ((EmsiBuf3Buffer2[EmsiFlag8][SetuNum4 + 1]) in [48..57]) and (Val2>SetuNum4) and (CallNum<3) do
begin
                  inc(SetuNum4);
                  inc(CallNum);
                end;
                EmsiFlag6Word := LeadingNumber(copy(EmsiBuf3Buffer[EmsiFlag8], EmsiFlag7 + 2, CallNum));
                inc(EmsiFlag7, byte(CallNum + 1));
                if EmsiFlag6Word<256 then begin
                  UpperTermEngDial(chr(EmsiFlag6), 1);
                end;
              end;
            end;
          end else begin
            UpperTermEngDial(chr(EmsiBuf3Buffer2[EmsiFlag8][EmsiFlag7 + 1]), 1);
            inc(EmsiFlag7);
          end;
        end;
        if EmsiFlag7>=Val2 then begin
          EmsiFlag8 := 0;
        end;
      end;
    end;
  end;
end;
end.
