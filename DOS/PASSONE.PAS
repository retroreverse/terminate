{ Make interface units for the first compiler pass. }
program PassOne;
var
  Source, Dest: text;
  Line: string;
  I: integer;
begin
  Assign(Source, '..\SRC\' + ParamStr(1) + '.PAS');
  Reset(Source);
  Assign(Dest, ParamStr(1) + '.PAS');
  Rewrite(Dest);
  repeat
    ReadLn(Source, Line);
    WriteLn(Dest, Line)
  until Line = 'implementation';
  Reset(Source);
  repeat
    ReadLn(Source, Line);
    if (Pos('procedure ', Line) = 1) or (Pos('function ', Line) = 1) then
    begin
      I := Pos(' ', Line) + 1;
      while Line[I] in ['A'..'Z','a'..'z','0'..'9','_'] do Inc(I);
      WriteLn(Dest, Copy(Line, 1, I - 1), '; begin end;')
    end
  until Line = 'implementation';
  WriteLn(Dest, 'end.');
  Close(Source);
  Close(Dest)
end.
