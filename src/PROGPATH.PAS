{ Start-up: program path, file-name check. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit ProgPath;
interface
uses TTypes;
implementation
uses Dos, Overlay, TermCnst, TermVars;
var
  UIAreaValue: byte absolute UIArea;
  UIFlag30Buffer: array[0..1] of byte absolute UIFlag30;
  UIFlag30View: TByteArray256 absolute UIFlag30;
  UIFlag31View: TByteArray256 absolute UIFlag31;
  FileNum19Value: byte absolute FileNum19;
  UtilArea11Buffer: array[0..1] of byte absolute UtilArea11;
  UtilArea11Value: byte absolute UtilArea11;
  ImpoFlag7Buffer: array[0..1] of byte absolute ImpoFlag7;
  ImpoFlag7Text: string absolute ImpoFlag7;
  UIArea3Value: byte absolute UIArea3;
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
  for FileNum19 := 1 to ProgFlag do begin
    ProgFlagBuffer[FileNum19] := byte(upcase(chr(ProgFlagBuffer[FileNum19])));
  end;
  for FileNum19 := 1 to UtilArea11Value do begin
    UtilArea11Buffer[FileNum19] := byte(upcase(chr(UtilArea11Buffer[FileNum19])));
  end;
  ImpoFlag7Text := paramstr(0);
  for FileNum19 := 1 to ImpoFlag7 do begin
    ImpoFlag7Buffer[FileNum19] := byte(upcase(chr(ImpoFlag7Buffer[FileNum19])));
  end;
  if pos('TERMINAT.EXE', ImpoFlag7Text)=0 then begin
    writeln(output, 'You must NOT rename TERMINAT.EXE, please rename back.');
    halt(255);
  end;
  KeysFlag30 := 0;
  StarFlag16 := 3;
  SetuFlag3 := 0;
  EngFlag35 := 0;
  EngFlag36 := 0;
  KeysNum := 0;
  fillchar(InfoArea191, 800, 0);
  KeysPosn := -1;
  KeysFlag22 := 0;
  KeysFlag27 := 0;
  KeysFlag28 := 0;
  KeysFlag29 := 0;
  SetuFlag110 := 0;
  EngFlag37 := 0;
  EngFlag38 := 0;
  EngFlag29 := 0;
  DialNum := 0;
  EngFlag10 := 0;
  MainFlag5 := 0;
  EngFlag11 := 0;
  for FileNum19 := 0 to 255 do begin
    UIFlag30Buffer[FileNum19] := FileNum19Value;
  end;
  UIFlag31View := UIFlag30View;
  UIAreaValue := 0;
  UIArea3Value := 0;
  KeysFlag14 := 0;
end.
