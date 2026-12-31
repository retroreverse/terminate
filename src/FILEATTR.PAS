{ File positions and attributes. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit FileAttr;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function FileAttrAssignFile2(Arg: string; Arg2: string; var Arg3): boolean;
implementation
uses NumFmt;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  PDataView=^TDataView;
var
  DosStatus: integer absolute DosError;                           { DOS result code }
{$F+}
{ Check the DOS return code. }
function FileAttrAssignFile2(Arg: string; Arg2: string; var Arg3): boolean;
var Temp: file;
  Temp2: file;
  Num7: word;
  Idx: integer absolute Num7;
  Num8: word;
  Idx2: integer absolute Num8;
  Idx3: integer;
  Num9: word absolute Idx3;
begin
  FileAttrAssignFile2 := false;
  integer(Arg3) := 0;
  assign(Temp, Arg);
  assign(Temp2, Arg2);
  getfattr(Temp, Num7);
  if (DosStatus<>0) then
    integer(Arg3) := 1
  else
  begin
    getfattr(Temp2, Num8);
    if (DosStatus<>0) then
    begin
      if (DosStatus<>2) then
        integer(Arg3) := 2;
    end
    else
    begin
      if (Idx=Idx2) then
      begin
        if ((Idx and 32)=0) then
          Idx3 := (Idx or 32)
        else
          Num9 := (word(Idx) and 65503);
        setfattr(Temp, Idx3);
        if (DosStatus<>0) then
          integer(Arg3) := 3
        else
        begin
          getfattr(Temp2, Num8);
          if (DosStatus<>0) then
            integer(Arg3) := 3;
          FileAttrAssignFile2 := (Idx2=Idx3);
          setfattr(Temp, Idx);
          if (DosStatus<>0) then
            integer(Arg3) := 3;
        end;
      end;
    end;
  end;
end;
begin
end.
