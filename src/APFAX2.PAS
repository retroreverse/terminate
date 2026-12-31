{ Fax encoder / scan-line tables. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ApFax2;
interface
uses Imports;
function ApFaxReadBlock9(Arg: pointer): word;
implementation

{ Read a block from f. }
function ApFaxReadBlock9(Arg: pointer): word;
type
  { id, version, encoding, bits, layout padding, rest }
  pcxhead = record id, version, encoding, bits: byte; Filler, Filler2, Filler3, Filler4: word; rest: array[12..127] of
  byte end;
  { layout padding, width, head, size, image member f }
  image = record Filler5: longint; width: word; Filler6: longint; head: pcxhead; size: longint; f: file end;
  fax = record Filler5: array[0..$3C0] of byte; name: string[83]; mode: byte end;  { layout padding, name, mode }
  job = record a: ^fax; b: ^image end;
  pjob = ^job;
var
  Num: word;

begin
  with pjob(Arg)^ do with a^, b^ do begin
    mode := FaxArea12;
    FaxArea12 := $40;
    assign(f, name);                                                  { Associate the file with its DOS name. }
    reset(f, 1);
    FaxArea12 := mode;
    Num := ioresult;
    if Num=0 then begin
      blockread(f, head, 128);
      Num := ioresult;
    end;
    if Num=0 then size := filesize(f)-128;
    with head do width := (head.Filler3-head.Filler+1) div 8;
  end;
  ApFaxReadBlock9 := Num;
end;

end.
