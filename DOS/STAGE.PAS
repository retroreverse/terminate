{ Use DOS unit names in the compiler's working directory. }
program Stage;
var
  Source, Dest: text;  { input file, DOS compiler input }
  Line, Name: string;  { current source line, identifier to check for shortening }
  I, Start: integer;  { scan position, start of the identifier }
  Quoted: boolean;  { inside a string literal }
begin
  Assign(Source, ParamStr(1));
  Reset(Source);
  Assign(Dest, ParamStr(2));
  Rewrite(Dest);
  while not Eof(Source) do
  begin
    ReadLn(Source, Line);
    I := 1;
    Quoted := False;
    while I <= Length(Line) do
      if not Quoted and (Line[I] in ['A'..'Z','a'..'z','_']) then
      begin
        Start := I;
        repeat
          Inc(I)
        until (I > Length(Line)) or
          not (Line[I] in ['A'..'Z','a'..'z','0'..'9','_']);
        Name := Copy(Line, Start, I - Start);
        if (Name = 'SetupIntl') or (Name = 'KeyTables') then
        begin
          Dec(I);
          Delete(Line, I, 1)
        end
      end
      else
      begin
        if Line[I] = #39 then Quoted := not Quoted;
        Inc(I)
      end;
    WriteLn(Dest, Line)
  end;
  Close(Source);
  Close(Dest)
end.
