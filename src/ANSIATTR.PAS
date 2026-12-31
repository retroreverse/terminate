{ ANSI foreground and background colours. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit AnsiAttr;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function RunAnsiAttr2(Arg: byte): string;
implementation
uses EmsiLink, StrUtil;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  PDataView=^TDataView;
var
  AnsiNumValue: byte absolute AnsiNum;
  AnsiNum2Value: byte absolute AnsiNum2;
  AnsiBufText: string absolute AnsiBuf;
{$F+}
{ Run ansi attr. }
function RunAnsiAttr2(Arg: byte): string;
  { Format ansi attr. }
  function FormatAnsiAttr2(Val: byte): byte;
  begin
    if (Val=1) then
      Val := 4
    else
    begin
      if (Val=3) then
        Val := 6
      else
      begin
        if (Val=4) then
          Val := 1
        else
        begin
          if (Val=6) then
            Val := 3;
        end;
      end;
    end;
    FormatAnsiAttr2 := Val;
  end;
begin
  AnsiBufText := #27'[0;';
  if ((Arg and 8)=8) then
    AnsiBufText := AnsiBufText+'1;';
  if ((Arg and 128)=128) then
    AnsiBufText := AnsiBufText+'5;';
  AnsiNum2Value := 0;
  if ((Arg and 1)=1) then
    AnsiNum2Value := (AnsiNum2Value + 1);
  if ((Arg and 2)=2) then
    AnsiNum2Value := (AnsiNum2Value + 2);
  if ((Arg and 4)=4) then
    AnsiNum2Value := (AnsiNum2Value + 4);
  AnsiNum2Value := FormatAnsiAttr2(AnsiNum2Value);
  AnsiNum2Value := (AnsiNum2Value + 30);
  AnsiBufText := AnsiBufText+LongStr(AnsiNum2Value);
  AnsiNum2Value := 0;
  if ((Arg and 16)=16) then
    AnsiNum2Value := (AnsiNum2Value + 1);
  if ((Arg and 32)=32) then
    AnsiNum2Value := (AnsiNum2Value + 2);
  if ((Arg and 64)=64) then
    AnsiNum2Value := (AnsiNum2Value + 4);
  if ((AnsiNumValue=0) and (AnsiNum2Value=0)) then
    AnsiBufText := AnsiBufText+'m'
  else
  begin
    AnsiNum2Value := FormatAnsiAttr2(AnsiNum2Value);
    AnsiNum2Value := (AnsiNum2Value + 40);
    AnsiBufText := AnsiBufText+';'+LongStr(AnsiNum2Value)+'m';
  end;
  RunAnsiAttr2 := AnsiBufText;
end;
begin
  AnsiNumValue := 0;
end.
