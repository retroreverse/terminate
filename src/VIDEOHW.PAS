{ Display adapter and video memory access. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit VideoHW;
interface
uses TTypes;
procedure SetVideoHW;
function RunVideoHW: byte;
function VideoHWCallDos: byte;
implementation
uses Dos, Overlay, TermCnst, TermVars;
var
  VideFlag3Word: word absolute VideFlag3;
  VideFlag3View: TByteArray20 absolute VideFlag3;
  VideFlag5Count: longint absolute VideFlag5;
{$L VideoA}
{ Set video h w. }
procedure SetVideoHW;
begin
  if VideoHWCallDos=7 then begin
    VideNum3 := VideNum2;
  end else begin
    VideNum3 := VideNum;
  end;
  VideFlag := byte(RunVideoHW=1);
end;
function RunVideoHW: byte; external;
function VideoHWCallDos: byte; external;
begin
  VideFlag7 := POctetAt03(ptr(TimeNum, 132))^;
  SetVideoHW;
  VideFlag4 := 15;
  intr(16, Registers(VideFlag3View));
  VideNum4 := VideFlag4;
  VideFlag2 := VideFlag3;
  VideNum5 := 25;
  VideFlag3Word := 6656;
  intr(16, Registers(VideFlag3View));
  if VideFlag3=26 then begin
    VideNum5 := VideFlag7 + 1;
  end else begin
    VideFlag5Count := -240;
    VideFlag3Word := 4608;
    if (VideNum7<>65535) and (VideFlag6 in [0..1]) then begin
      VideNum5 := VideFlag7 + 1;
    end;
  end;
  if VideFlag2=7 then begin
    VideNum6 := VideNum2;
  end else begin
    VideNum6 := VideNum;
  end;
end.
