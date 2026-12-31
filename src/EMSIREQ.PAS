{ IEMSI / EMSI request. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit EmsiReq;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure ReportEmsiReqPassword;
implementation
uses Iemsi, TermUtil, LoginMac, Windows, MenuFmt, StrUtil, OpCrt;
type
  NlB=function(Arg: longint): byte;
  TBlock190=record case byte of 0: (f: byte); 1: (x: array[1..190] of byte) end;
  TBlock41=record case byte of 0: (f: array[0..40] of byte); 1: (x: array[1..41] of byte) end;
  TBlock412=record case byte of 0: (f: array[0..40] of char); 1: (x: array[1..41] of byte) end;
  TBlock413=record case byte of 0: (f: byte); 1: (x: array[1..41] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Filler: array[1..78] of byte; Temp: string);
    1: (Filler2: array[1..78] of byte; Val: byte) end;
  PString=^string;
  PDataView=^TDataView;
var
  UILong2View: NlB absolute UILong2;
  UserBuf24Buffer: array[0..343] of TBlock190 absolute UserBuf24;
  UserBuf26Buffer: array[0..343] of TBlock190 absolute UserBuf26;
  UserBuf21Buffer: array[0..1597] of TBlock413 absolute UserBuf21;
  UserBuf22Buffer: array[0..1597] of TBlock413 absolute UserBuf22;
  EmsiBuf2Buffer: array[0..1597] of TBlock413 absolute EmsiBuf2;
  EmsiBuf2Buffer3: array[0..1597] of TBlock41 absolute EmsiBuf2;
  EmsiBuf2Buffer4: array[0..1597] of TBlock412 absolute EmsiBuf2;
  PhonBuf9Buffer: array[0..16379] of pointer absolute PhonBuf9;
  DialFlagValue: byte absolute DialFlag;
  InfoFlag100Value: byte absolute InfoFlag100;
  InfoFlag101Value: byte absolute InfoFlag101;
  UIFlag36Value: byte absolute UIFlag36;
  InfoFlag169Value: byte absolute InfoFlag169;
  DialFlag37Value: byte absolute DialFlag37;
  DialFlag45Value: byte absolute DialFlag45;
  DialNum15Value: byte absolute DialNum15;
  EmsiFlagCh: char absolute EmsiFlag;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  EmsiFlagIndex: integer absolute EmsiFlag;
  FidoNum7Index: integer absolute FidoNum7;
  SwapBytesCount: longint absolute SwapBytes;
  StarFlag6Text: string absolute StarFlag6;
  FileFlag15Text: string absolute FileFlag15;
  ConfNum7Word: word absolute ConfNum7;
  ConfNum8Word: word absolute ConfNum8;
  EmsiFlagWord: word absolute EmsiFlag;
{$F+}
{ Mark the start of the interval. }
procedure ReportEmsiReqPassword;
var Val2: byte;
  Temp2: TStr1;
  Temp3: string absolute Temp2;
begin
  if (ElapsedSecs(6)<1) then exit;
  StartClock(6);
  Val2 := EmsiBuf2Buffer[DialNum15Value].f;
  if ((InfoFlag101Value<ElapsedSecs(1)) or ((Val2=0) or (word(FidoNum7Index)=65535))) then
    DialNum15Value := 0
  else
  begin
    if ((DialFlagValue=0) and (pos('**EMSI_REQA77E'#13, UpperString(StarFlag6Text))<>0)) then
    begin
      UpperTermUtilDial(#27#27, 0);
      TermUtilClearBuffer;
      DialFlagValue := 1;
      ShowTermUtil('EMSI request sending 2 escapes');
      WaitTicks(75);
      CloseWindow;
    end;
    if ((InfoFlag100Value * 10)>ElapsedTicks(1)) then exit;
    if (pos('!I', UpperString(PString(@EmsiBuf2Buffer[DialNum15Value].f)^))<>0) then
      DialFlag37Value := 0;
    while (DialFlag45Value<=(Val2 - 1)) do
    begin
      WaitTicks(2);
      if ((UILong2View(SwapBytesCount)<>0) or (KeyReady<>0)) then exit;
      if ((EmsiBuf2Buffer3[DialNum15Value].f[(DialFlag45Value + 1)]=33) and (DialFlag45Value<(Val2 - 1))) then
      begin
        case byte(upcase(EmsiBuf2Buffer4[DialNum15Value].f[(DialFlag45Value + 2)])) of
          33:
          begin
            UpperTermUtilDial('!', 0);
            inc(DialFlag45Value, 2);
          end;
          69:
          begin
            if (DialFlagValue=0) then
            begin
              DialFlagValue := 1;
              ShowTermUtil('Escaping');
              UpperTermUtilDial(#13#13#27'~'#27'~'#27'~', 0);
              TermUtilClearBuffer;
              CloseWindow;
              repeat
                UpperTermUtilDial(#27'~'#27'~', 0);
              until ((UILong2View(SwapBytesCount)<>0) or ((KeyReady<>0) or (((InfoFlag100Value * 10) + 50)<ElapsedTicks(
  1))));
              inc(DialFlag45Value, 2);
            end
            else
              inc(DialFlag45Value, 2);
          end;
          68:
          begin
            ConfNum8Index := (DialFlag45Value + 3);
            ConfNum7Index := 0;
            while ((EmsiBuf2Buffer3[DialNum15Value].f[ConfNum8Index] in [48..57]) and ((Val2>ConfNum8Word) and (
  ConfNum7Word<2))) do
            begin
              inc(ConfNum8Index);
              inc(ConfNum7Index);
            end;
            if (ConfNum7Index=0) then
              EmsiFlagIndex := 1
            else
              EmsiFlagIndex := StrUtilParseNumber(copy(PString(@EmsiBuf2Buffer[DialNum15Value].f)^, (DialFlag45Value + 3),
  ConfNum7Index));
            inc(DialFlag45Value, (ConfNum7Index + 2));
            ScanMenuFmt((EmsiFlagWord * 100));
          end;
          87:
          begin
            FileFlag15Text := UpperString(StarFlag6Text);
            InfoFlag169Value := 0;
            for ConfNum7Index := 1 to 20 do
            begin
              if ((UserBuf21Buffer[ConfNum7Index].f<>0) and (pos(PString(@UserBuf21Buffer[ConfNum7Index].f)^,
  FileFlag15Text)<>0)) then
                InfoFlag169Value := 1;
            end;
            if (InfoFlag169Value<>0) then
            begin
              inc(DialFlag45Value, 2);
              TermUtilClearBuffer;
            end
            else
              exit;
          end;
          78:
          begin
            Temp2 := GetLoginMac;
            WaitTicks(10);
            UpperTermUtilDial(PString(@UserBuf24Buffer[UIFlag36Value].f)^+Temp3+#13, 1);
            inc(DialFlag45Value, 2);
          end;
          70:
          begin
            ConfNum7Index := pos(' ', PString(@UserBuf24Buffer[UIFlag36Value].f)^);
            WaitTicks(10);
            UpperTermUtilDial(copy(PString(@UserBuf24Buffer[UIFlag36Value].f)^, 1, (ConfNum7Index - 1))+#13, 1);
            inc(DialFlag45Value, 2);
          end;
          76:
          begin
            ConfNum7Index := pos(' ', PString(@UserBuf24Buffer[UIFlag36Value].f)^);
            WaitTicks(10);
            UpperTermUtilDial(copy(PString(@UserBuf24Buffer[UIFlag36Value].f)^, (ConfNum7Index + 1), 255)+#13, 1);
            inc(DialFlag45Value, 2);
          end;
          80:
          begin
            InfoFlag169Value := 0;
            FileFlag15Text := UpperString(StarFlag6Text);
            for ConfNum7Index := 1 to 20 do
            begin
              if ((UserBuf22Buffer[ConfNum7Index].f<>0) and (pos(PString(@UserBuf22Buffer[ConfNum7Index].f)^,
  FileFlag15Text)<>0)) then
                InfoFlag169Value := 1;
            end;
            if (InfoFlag169Value<>0) then
            begin
              TermUtilClearBuffer;
              WaitTicks(10);
              if (PDataView(PhonBuf9Buffer[FidoNum7Index])^.Val<>0) then
                UpperTermUtilDial(PDataView(PhonBuf9Buffer[FidoNum7Index])^.Temp+#13, 1)
              else
              begin
                if (UserBuf26Buffer[UIFlag36Value].f<>0) then
                  UpperTermUtilDial(PString(@UserBuf26Buffer[UIFlag36Value].f)^+#13, 1)
                else
                  ShowErrorMessage('No default password defined', 1);
              end;
              inc(DialFlag45Value, 2);
            end
            else
              exit;
          end;
          73:
            inc(DialFlag45Value, 2);
          48..57:
          begin
            ConfNum8Index := (DialFlag45Value + 2);
            ConfNum7Index := 1;
            while ((EmsiBuf2Buffer3[DialNum15Value].f[(ConfNum8Index + 1)] in [48..57]) and ((Val2>ConfNum8Word) and (
  ConfNum7Word<3))) do
            begin
              inc(ConfNum8Index);
              inc(ConfNum7Index);
            end;
            EmsiFlagIndex := StrUtilParseNumber(copy(PString(@EmsiBuf2Buffer[DialNum15Value].f)^, (DialFlag45Value + 2),
  ConfNum7Index));
            inc(DialFlag45Value, (ConfNum7Index + 1));
            if (EmsiFlagWord<256) then
              UpperTermUtilDial(EmsiFlagCh, 1);
          end;
        end;
      end
      else
      begin
        UpperTermUtilDial(EmsiBuf2Buffer4[DialNum15Value].f[(DialFlag45Value + 1)], 1);
        inc(DialFlag45Value);
      end;
    end;
    if (DialFlag45Value>=Val2) then
      DialNum15Value := 0;
  end;
end;
end.
