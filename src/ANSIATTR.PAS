{ ANSI foreground and background colours. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit AnsiAttr;
interface
uses TTypes;
function RunAnsiAttr(Arg: byte): string;
implementation
uses Dos, Overlay, TermCnst, TermVars, StrUtil;
{ Run ansi attr. }
function RunAnsiAttr(Arg: byte): string;
  { Format ansi attr. }
  function FormatAnsiAttr(Val: byte): byte;
  begin
    if Val=1 then begin
      Val := 4;
    end else begin
      if Val=3 then begin
        Val := 6;
      end else begin
        if Val=4 then begin
          Val := 1;
        end else begin
          if Val=6 then begin
            Val := 3;
          end;
        end;
      end;
    end;
    FormatAnsiAttr := Val;
  end;
begin
  AnsiText := #27'[0;';
  if (Arg and 8)=8 then begin
    AnsiText := AnsiText+'1;';
  end;
  if (Arg and 128)=128 then begin
    AnsiText := AnsiText+'5;';
  end;
  AnsiFlag2 := 0;
  if (Arg and 1)=1 then begin
    AnsiFlag2 := AnsiFlag2 + 1;
  end;
  if (Arg and 2)=2 then begin
    AnsiFlag2 := AnsiFlag2 + 2;
  end;
  if (Arg and 4)=4 then begin
    AnsiFlag2 := AnsiFlag2 + 4;
  end;
  AnsiFlag2 := FormatAnsiAttr(AnsiFlag2);
  AnsiFlag2 := AnsiFlag2 + 30;
  AnsiText := AnsiText+LongStr(AnsiFlag2);
  AnsiFlag2 := 0;
  if (Arg and 16)=16 then begin
    AnsiFlag2 := AnsiFlag2 + 1;
  end;
  if (Arg and 32)=32 then begin
    AnsiFlag2 := AnsiFlag2 + 2;
  end;
  if (Arg and 64)=64 then begin
    AnsiFlag2 := AnsiFlag2 + 4;
  end;
  if (AnsiFlag=0) and (AnsiFlag2=0) then begin
    AnsiText := AnsiText+'m';
  end else begin
    AnsiFlag2 := FormatAnsiAttr(AnsiFlag2);
    AnsiFlag2 := AnsiFlag2 + 40;
    AnsiText := AnsiText+';'+LongStr(AnsiFlag2)+'m';
  end;
  RunAnsiAttr := AnsiText;
end;
begin
  AnsiFlag := 0;
end.
