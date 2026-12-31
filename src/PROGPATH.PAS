{ Start-up: program path, file-name check. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit ProgPath;
interface
uses TTypes;
implementation
uses Dos, Overlay, TermCnst, TermVars;
var
  TranAreaValue: byte absolute TranArea;
  TranFlag2Buffer: array[0..1] of byte absolute TranFlag2;
  TranFlag2View: TByteArray256 absolute TranFlag2;
  TranFlag3View: TByteArray256 absolute TranFlag3;
  CallNumValue: byte absolute CallNum;
  UtilArea11Buffer: array[0..1] of byte absolute UtilArea11;
  UtilArea11Value: byte absolute UtilArea11;
  ImpoFlag8Buffer: array[0..1] of byte absolute ImpoFlag8;
  ImpoFlag8Text: string absolute ImpoFlag8;
  TranArea2Value: byte absolute TranArea2;
  ProgFlagBuffer: array[0..1] of byte absolute ProgFlag;
  ProgFlagView: TStr80 absolute ProgFlag;
begin
  ProgFlagView := copy(paramstr(0), 1, (length(paramstr(0))) - 12);
  if ProgFlag=0 then begin
    ProgFlagView := fexpand('.\');
  end;
  UtilArea11 := copy(paramstr(0), 1, (length(paramstr(0))) - 3);
  if pos('\', UtilArea11)=0 then begin
    UtilArea11 := ProgFlagView+'TERMINAT.';
  end;
  for CallNum := 1 to ProgFlag do begin
    ProgFlagBuffer[CallNum] := byte(upcase(chr(ProgFlagBuffer[CallNum])));
  end;
  for CallNum := 1 to UtilArea11Value do begin
    UtilArea11Buffer[CallNum] := byte(upcase(chr(UtilArea11Buffer[CallNum])));
  end;
  ImpoFlag8Text := paramstr(0);
  for CallNum := 1 to ImpoFlag8 do begin
    ImpoFlag8Buffer[CallNum] := byte(upcase(chr(ImpoFlag8Buffer[CallNum])));
  end;
  if pos('TERMINAT.EXE', ImpoFlag8Text)=0 then begin
    writeln(output, 'You must NOT rename TERMINAT.EXE, please rename back.');
    halt(255);
  end;
  FidoFlag29 := 0;
  StarFlag17 := 3;
  StarFlag5 := 0;
  EngFlag35 := 0;
  EngFlag36 := 0;
  KeysNum := 0;
  fillchar(InfoArea198, 800, 0);
  KeysPosn := -1;
  KeysFlag21 := 0;
  KeysFlag26 := 0;
  KeysFlag27 := 0;
  UtilFlag27 := 0;
  SetuFlag87 := 0;
  EngFlag37 := 0;
  EngFlag38 := 0;
  EngFlag28 := 0;
  DialNum := 0;
  EngFlag10 := 0;
  UtilFlag10 := 0;
  EngFlag11 := 0;
  for CallNum := 0 to 255 do begin
    TranFlag2Buffer[CallNum] := CallNumValue;
  end;
  TranFlag3View := TranFlag2View;
  TranAreaValue := 0;
  TranArea2Value := 0;
  KeysFlag13 := 0;
end.
