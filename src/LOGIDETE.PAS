{ Login detection. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit LogiDete;
interface
uses Imports;
procedure LogiDeteUpdateError;
implementation

{ Update LogiArea3, LogiArea, SessArea12 and call StartClock. }
procedure LogiDeteUpdateError;
var
  Value: byte;
  Temp: TByteArray1;  { temp }
  Num: word;
  Num2: word;
  Num3: word;
  Value2: byte;
  Temp2: TByteArray1;  { temp2 }
  Temp3: string;  { UpdateApmiApmo4 result }
  Value3: byte absolute Temp3;
  Temp4: TFields7 absolute Temp3;
  Letter: char absolute Num3;

begin
  if ElapsedSecs(6)<1 then begin
    exit;
  end;
  StartClock(6);                                                      { Mark the start of the interval. }
  Value := CnstArea70View[LogiArea3].a;
  if (word(UserArea46)<ElapsedSecs(1)) or ((Value=0) or (FileArea20=(-1))) then begin
    LogiArea3 := 0;
  end else begin
    if (LogiArea=0) and (pos('**EMSI_REQA77E'#13, UpdateApmiApmo4(HostLine))<>0) then begin
      TermEngWriteWrite10(#27#27, 0);
      TermEngClearBuffer;
      LogiArea := 1;
      TermKeysUpdateTermKeys18('EMSI request sending 2 escapes');
      WaitTicks(75);
      CloseWindow;
    end;
    if UserArea45*10>ElapsedTicks(1) then begin
      exit;
    end;
    { Locate the text in the string. }
    if SessArea12 and (pos('!I', UpdateApmiApmo4(CnstArea70View2[LogiArea3]))<>0) then begin
      SessArea12 := false;
    end;
    while LogiArea2<=Value-1 do begin
      WaitTicks(2);
      if (CompArea5(EngArea8)<>0) or GetScreSave then begin
        exit;
      end;
      if (CnstArea70View3[LogiArea3][LogiArea2+1]='!') and (LogiArea2<Value-1) then begin
        case UpdateApmiApmo2(ord(CnstArea70View3[LogiArea3][LogiArea2+1+1])) of
          #33: begin
            TermEngWriteWrite10('!', 0);
            inc(LogiArea2, 2);
          end;
          #69: begin
            if LogiArea=0 then begin
              LogiArea := 1;
              TermKeysUpdateTermKeys18('Escaping');
              TermEngWriteWrite10(#13#13#27'~'#27'~'#27'~', 0);
              TermEngClearBuffer;
              CloseWindow;
              repeat
                TermEngWriteWrite10(#27'~'#27'~', 0);
              until (CompArea5(EngArea8)<>0) or (GetScreSave or (UserArea45*10+50<ElapsedTicks(1)));
              inc(LogiArea2, 2);
            end else begin
              inc(LogiArea2, 2);
            end;
          end;
          #68: begin
            Num2 := LogiArea2+3;
            Num := 0;
            while (CnstArea70View3[LogiArea3][Num2] in ['0'..'9']) and (Value>Num2) and (Num<2) do begin
              inc(Num2);
              inc(Num);
            end;
            if Num=0 then begin
              Num3 := 1;
            end else begin
              { Extract the required part of the string. }
              Num3 := LeadingNumber(copy(CnstArea70View2[LogiArea3], LogiArea2+3, Num));
            end;
            inc(LogiArea2, Num+1+1);
            ScanMenuFmt(100*Num3);
          end;
          #87: begin
            Temp3 := UpdateApmiApmo4(HostLine);
            Value2 := 0;
            for Num := 1 to 20 do begin
              if (CnstArea67View[Num].a<>0) and (pos(CnstArea67View2[Num], Temp3)<>0) then begin
                Value2 := 1;
              end;
            end;
            if Value2<>0 then begin
              inc(LogiArea2, 2);
              TermEngClearBuffer;
            end else begin
              exit;
            end;
          end;
          #78: begin
            WaitTicks(10);
            TermEngWriteWrite10(CnstArea32View[ord(IemsArea13)].a+#13, 1);
            inc(LogiArea2, 2);
          end;
          #70: begin
            Num := pos(' ', CnstArea32View[ord(IemsArea13)].a);       { Locate the text in the string. }
            WaitTicks(10);
            TermEngWriteWrite10(copy(CnstArea32View[ord(IemsArea13)].a, 1, Num-1)+#13, 1);
            inc(LogiArea2, 2);
          end;
          #76: begin
            Num := pos(' ', CnstArea32View[ord(IemsArea13)].a);
            WaitTicks(10);
            TermEngWriteWrite10(copy(CnstArea32View[ord(IemsArea13)].a, Num+1, 255)+#13, 1);
            inc(LogiArea2, 2);
          end;
          #80: begin
            Value2 := 0;
            Temp3 := UpdateApmiApmo4(HostLine);
            for Num := 1 to 20 do begin
              { Locate the text in the string. }
              if (CnstArea68View[Num].a<>0) and (pos(CnstArea68View2[Num], Temp3)<>0) then begin
                Value2 := 1;
              end;
            end;
            if Value2<>0 then begin
              TermEngClearBuffer;
              WaitTicks(10);
              if PFields3(FidoArea32View[FileArea20])^.f<>0 then begin
                TermEngWriteWrite10(PFields4(FidoArea32View[FileArea20])^.f+#13, 1);
              end else if CnstArea72View[ord(IemsArea13)].a<>0 then begin
                TermEngWriteWrite10(CnstArea72View2[ord(IemsArea13)].a+#13, 1);
              end else begin
                TermKeysUpdateTermKeys19('No default password defined', 1);
              end;
              inc(LogiArea2, 2);
            end else begin
              exit;
            end;
          end;
          #73: begin
            inc(LogiArea2, 2);
          end;
          #83: begin
            { Extract the required part of the string. }
            Temp3 := copy(CnstArea70View2[LogiArea3], LogiArea2+3, 255);
            Value2 := 1;
            if (Value3<>0) and (Temp4.f=34) then begin
              delete(Temp3, 1, 1);
              if pos('"', Temp3)<>0 then begin
                Temp3 := copy(Temp3, 1, pos('"', Temp3)-1);
                ScriptUIGetRun(WordAt(Temp3, 1), TrimLeft(SkipWord(Temp3, 1)));
                inc(LogiArea2, 2);
              end else begin
                Value2 := 0;
              end;
            end else begin
              Value2 := 0;
            end;
            if Value2=0 then begin
              TermKeysUpdateTermKeys19('Error in !S autologin command', 1);
            end;
            inc(LogiArea2, Value3+1+1);
          end;
          #48..#57: begin
            Num2 := LogiArea2+1+1;
            Num := 1;
            while (CnstArea70View3[LogiArea3][Num2+1] in ['0'..'9']) and (Value>Num2) and (Num<3) do begin
              inc(Num2);
              inc(Num);
            end;
            { Extract the required part of the string. }
            Num3 := LeadingNumber(copy(CnstArea70View2[LogiArea3], LogiArea2+1+1, Num));
            inc(LogiArea2, Num+1);
            if Num3<256 then begin
              TermEngWriteWrite10(Letter, 1);
            end;
          end;
        end;
      end else begin
        TermEngWriteWrite10(CnstArea70View3[LogiArea3][LogiArea2+1], 1);
        inc(LogiArea2);
      end;
    end;
    if LogiArea2>=Value then begin
      LogiArea3 := 0;
    end;
  end;
end;

end.
