{ Start-up: program path, file-name check. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit ProgPath;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;

implementation
uses Calendar;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  PDataView=^TDataView;
var
  ProgBufBuffer: array[0..65519] of byte absolute ProgBuf;
  FileFlag15Buffer: array[0..65519] of byte absolute FileFlag15;
  ProgBuf2Buffer: array[0..65519] of byte absolute ProgBuf2;
  ProgBufBuffer2: array[0..65519] of char absolute ProgBuf;
  FileFlag15Buffer2: array[0..65519] of char absolute FileFlag15;
  ProgBuf2Buffer2: array[0..65519] of char absolute ProgBuf2;
  DialFlag15Value: byte absolute DialFlag15;
  InfoFlag6Value: byte absolute InfoFlag6;
  ProgBufValue: byte absolute ProgBuf;
  FileFlag15Value: byte absolute FileFlag15;
  InfoBuf213Value: byte absolute InfoBuf213;
  KeysFlag14Value: byte absolute KeysFlag14;
  UIFlag45Value: byte absolute UIFlag45;
  ConfFlag50Value: byte absolute ConfFlag50;
  UtilFlag27Value: byte absolute UtilFlag27;
  UtilFlag28Value: byte absolute UtilFlag28;
  DialFlag41Value: byte absolute DialFlag41;
  DialFlag42Value: byte absolute DialFlag42;
  ConfFlag51Value: byte absolute ConfFlag51;
  DialFlag44Value: byte absolute DialFlag44;
  KeysFlag23Value: byte absolute KeysFlag23;
  ProgBuf2Value: byte absolute ProgBuf2;
  KeysBuf3Value: byte absolute KeysBuf3;
  KeysNum3Index: integer absolute KeysNum3;
  ConfNum7Index: integer absolute ConfNum7;
  ProgBufView: TStr79 absolute ProgBuf;
  ProgBuf2View: TStr80 absolute ProgBuf2;
  ProgBufText: string absolute ProgBuf;
  FileFlag15Text: string absolute FileFlag15;
  ProgBuf2Text: string absolute ProgBuf2;
  ConfNum7Word: word absolute ConfNum7;
  FidoNum7Word: word absolute FidoNum7;
{$F+}
begin
  ProgBuf2View := copy(paramstr(0), 1, (length(paramstr(0)) - 12));
  if (ProgBuf2Value=0) then
    ProgBuf2View := fexpand('.\');
  ProgBufView := copy(paramstr(0), 1, (length(paramstr(0)) - 3));
  if (pos('\', ProgBufText)=0) then
    ProgBufView := ProgBuf2Text+'TERMINAT.';
  for ConfNum7Word := 1 to ProgBuf2Value do
    ProgBuf2Buffer2[ConfNum7Index] := upcase(ProgBuf2Buffer2[ConfNum7Index]);
  for ConfNum7Word := 1 to ProgBufValue do
    ProgBufBuffer2[ConfNum7Index] := upcase(ProgBufBuffer2[ConfNum7Index]);
  FileFlag15Text := paramstr(0);
  for ConfNum7Word := 1 to FileFlag15Value do
    FileFlag15Buffer2[ConfNum7Index] := upcase(FileFlag15Buffer2[ConfNum7Index]);
  if (pos('TERMINAT.EXE', FileFlag15Text)=0) then
  begin
    writeln('You must NOT rename TERMINAT.EXE, please rename back.');
    halt(0);
  end;
  KeysBuf3Value := 0;
  DialFlag15Value := 3;
  InfoFlag6Value := 0;
  UtilFlag27Value := 0;
  UtilFlag28Value := 0;
  KeysNum3Index := 0;
  fillchar(InfoBuf213Value, 800, 0);
  FidoNum7Word := 65535;
  UIFlag45Value := 0;
  ConfFlag51Value := 0;
  DialFlag44Value := 0;
  KeysFlag23Value := 0;
  ConfFlag50Value := 0;
  DialFlag41Value := 0;
  DialFlag42Value := 0;
  KeysFlag14Value := 0;
end.
