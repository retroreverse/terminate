{ DOS utilities. }
{$G+,A+}
unit DosUti20;
interface
uses TTypes, TermVars, Dos, TermCnst, ColoSele, StriMess;
type
  TFields = record x: array[1..1] of Byte; v: Byte end;
procedure UpdateDosUti20(Arg: Word);
procedure DosUti20UpdateDosUti20(Arg2: Word; Arg: Word);
procedure DosUti20UpdateDosUti202;
implementation

{$F+}
procedure UpdateDosUti20(Arg: Word);
var
  Temp: TByteArray162;
  Num: Word;
  Num2: Word;
  Temp2: TStr160 absolute Temp;
  Temp3: TFields absolute Temp;
begin
  Num := CentreCol - 40;
  Dec(Arg);
  Num2 := ScreenCols shl 1 * Arg + Num shl 1;                         { Allow for the width of the current screen. }
  if OpCrArea13 <> 0 then
  begin
    ColoSeleUpdateColoSele7;
  end;
  Temp2 := (#220#7#220#7#220#7#220#7#220#7#220#7#220#7#220#7#220#7#220+
#7#220#7#220#7#220#7#220#7#220#7#220#7#220#7#220#7#220#7#220+
#7#220#7#220#8' '#8' '#8' '#8#220#7#220#7#220#7#220#7#220+#7#220#7#220#7#220#7#220#7#220#7#220#8' '#8' '#8' '#8' '+
#8#220#7#220#7#220#7#220#8' '#8#220#7#220#7#220#7#220#7+#220#7#220#8' '#8' '#8' '#8' '#8#220#7#220#7#220#7#220#7+
#220#7#220#8' '#8' '#8#220#7#220#7#220#7#220#7#220#7#220#7+
#220#7#220#7#220#7#220#7#220#7#220#7#220#7#220#7#220#7#220#8);
  Move(Mem[SSeg: Ofs(Temp3.v)], Mem[VideoSeg: Num2], 158);            { Copy the data to the destination. }
  Temp2 := (#176'x '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '+
#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '+
#15' '#15' '#15#223#8#220#8' '#8#176'x '#15' '#15' '#15' '+
#15' '#15' '#15' '#15' '#15' '#15' '#15#223#8#220#8' '#8' '+#8#176'x '#15' '#15#219#8' '#8#176'x '#15' '#15' '#15+
' '#15' '#15#223#8#220#8' '#8' '#8#176'x '#15' '#15' '#15+' '#15' '#15#223#8#220#8#176'x '#15' '#15' '#15' '#15' '#15+
' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15#219#8);
  Move(Mem[SSeg: Ofs(Temp3.v)], Mem[VideoSeg: ScreenCols shl 1 + Num2], 158);
  Temp2 := (#223#8#223#8#223#8#219#7' '#7' '#7#219#8#223#8#223'x'#223+
'x'#223'x'#223'x'#223'x'#219#8#223#8#223#8#223#8#223#8#223#8#223+
#8#223#8#220#7' '#7' '#7#178#8#223'x'#223'x'#223'x'#219#8#223+#8#219#7' '#7' '#7#219#8#223#8#220#7' '#7' '#7#219#8' '+
#8#223'x'#223'x'#223'x'#219#8' '#8#223'x'#223'x'#223'x'#219#8+
#223#8#220#7' '#7' '#7#219#8' '#8#223'x'#223'x'#223'x'#219#8+#223#8#219#7' '#7' '#7#219#8' '#8#219#7' '#7' '#7#219#8+
#223#8#223'x'#223'x'#223'x'#223'x'#223'x'#219#8#223#8#223#8#223#8);
  { Copy the data to the destination. }
  Move(Mem[SSeg: Ofs(Temp3.v)], Mem[VideoSeg: ScreenCols shl 1 shl 1 + Num2], 158);
  Temp2 := (' '#8' '#8' '#8#176'x '#15' '#15#219#8' '#8#176'x '+
#15' '#15' '#15' '#15#178#8' '#8' '#8#176'x'#223#7#223#7#223+
#7#223#7#223#7' '#7#220#8#223#8#176'x '#15' '#15#219#8' '+#8#176'x '#15' '#15#219#8' '#8#176'x '#15' '#15#219#8' '+
#8#176'x '#15' '#15#219#8' '#8#176'x '#15' '#15#219#8+' '#8#176'x '#15' '#15#219#8' '#8#176'x '#15' '#15#219#8+
#220#7#176'x '#15' '#15#219#8' '#8#176'x '#15' '#15#219#8+' '#8#176'x '#15' '#15' '#15' '#15#178#8' '#15' '#15' '#15);
  Move(Mem[SSeg: Ofs(Temp3.v)], Mem[VideoSeg: ScreenCols shl 1 * 3 + Num2], 158);
  Temp2 := (' '#8' '#8' '#8#176'x '#15' '#15#219#8' '#8#176'x '+
#15' '#15#219#8#223#8#223#8' '#8' '#8#176'x '#15' '#15' '+#15' '#15#220#8#223#8' '#8' '#8#176'x '#15' '#15#219#8' '+
#8#176'x '#15' '#15#219#8' '#8#176'x '#15' '#15#219#8' '+#8#177'x '#15' '#15#219#8' '#8#177'x '#15' '#15#219#8+
' '#8#177'x '#15' '#15#219#8' '#8#177'x '#15' '#15#219#8+' '#8' '#8' '#8' '#8#219#8' '#8#176'x '#15' '#15#219#8+
' '#8#177'x '#15' '#15#219#8#223#8#223#8' '#15' '#15' '#15);
  { Copy the data to the destination. }
  Move(Mem[SSeg: Ofs(Temp3.v)], Mem[VideoSeg: ScreenCols shl 1 shl 2 + Num2], 158);
  Temp2 := (' '#8' '#8' '#8#177'x '#15' '#15#219#8' '#8#177'x '+
#15' '#15#223'x'#220#7#220#7#220#8' '#8#177'x '#15' '#15#220+
'x'#220#7' '#7#223#8#220#8' '#8#177'x '#15' '#15#219#8' '+#8#177'x '#15' '#15#219#8' '#8#177'x '#15' '#15#219#8' '+
#8#177'x '#15' '#15#219#8' '#8#177'x '#15' '#15#219#8+' '#8#177'x '#15' '#15#219#8' '#8#177'x '#15' '#15#219#8+
#223#8#177'x '#15' '#15#219#8' '#8#177'x '#15' '#15#219#8+
' '#8#177'x '#15' '#15#223'x'#220#7#220#7#220#7#220#7#220#8);
  Move(Mem[SSeg: Ofs(Temp3.v)], Mem[VideoSeg: ScreenCols shl 1 * 5 + Num2], 158);
  Temp2 := (' '#8' '#8' '#8#178'x '#15' '#15#219#8' '#8#178'x '+
#15' '#15' '#15' '#15' '#15#178#8' '#8#178'x '#15' '#15#178+#8' '#8#219#7' '#7#178#8' '#8#178'x '#15' '#15#219#8' '+
#8#178'x '#15' '#15#219#8' '#8#178'x '#15' '#15#219#8' '+#8#178'x '#15' '#15#219#8' '#8#178'x '#15' '#15#219#8+
' '#8#178'x '#15' '#15#219#8' '#8#178'x '#15' '#15#219#8+' '#8#178'x '#15' '#15#219#8' '#8#178'x '#15' '#15#219#8+
' '#8#178'x '#15' '#15' '#15' '#15' '#15' '#15' '#15#178#8);
  { Copy the data to the destination. }
  Move(Mem[SSeg: Ofs(Temp3.v)], Mem[VideoSeg: ScreenCols shl 1 shl 1 * 3 + Num2], 158);
  Temp2 := (' '#8' '#8' '#8#223#8#223#8#223#8#223#8' '#8#223#8#223+
#8#223#8#223#8#223#8#223#8#223#8' '#8#223#8#223#8#223#8#223+#8' '#8#223#8#223#8#223#8' '#8#223#8#223#8#223#8#223#8' '+
#8#223#8#223#8#223#8#223#8' '#8#223#8#223#8#223#8#223#8' '+#8#223#8#223#8#223#8#223#8' '#8#223#8#223#8#223#8#223#8+
' '#8#223#8#223#8#223#8#223#8' '#8#223#8#223#8#223#8#223#8+' '#8#223#8#223#8#223#8#223#8' '#8#223#8#223#8#223#8#223#8+
' '#8#223#8#223#8#223#8#223#8#223#8#223#8#223#8#223#8#223#8);
  Move(Mem[SSeg: Ofs(Temp3.v)], Mem[VideoSeg: ScreenCols shl 1 * 7 + Num2], 158);
  if ErroArea8 = 0 then
  begin
    ColoSeleUpdateColoSele10(CentreCol - 39, Arg + 1, CentreCol + 39, Arg + 8, 7);
  end;
end;

{$F+}
procedure DosUti20UpdateDosUti20(Arg2: Word; Arg: Word);
var
  Temp4: TByteArray34;
  Dispatch8: Word;
  Temp5: TStr32 absolute Temp4;
  Temp6: TFields absolute Temp4;
  Value: Byte absolute Arg;
  Value2: Byte absolute Arg2;
begin
  Dec(Value);
  Dispatch8 := Value * (ScreenCols shl 1) + Value2 shl 1;             { Allow for the width of the current screen. }
  if OpCrArea13 <> 0 then
  begin
    ColoSeleUpdateColoSele7;
  end;
  Temp5 := (' '#15' '#15' '#15' '#15' '#15#220#7#220#15#220#15+#220#15#220#15#220#15' '#15' '#15' '#15' '#15' '#15);
  Move(Mem[SSeg: Ofs(Temp6.v)], Mem[VideoSeg: Dispatch8], 32);
  Temp5 := (' '#15' '#15#220#7#220#127#220#127#219'O'#220'O'#223'O'+
#219'O'#219'O'#219'O'#219'O'#219'O'#220#15' '#15' '#15);
  Move(Mem[SSeg: Ofs(Temp6.v)], Mem[VideoSeg: ScreenCols shl 1 + Dispatch8], 32);
  Temp5 := (' '#15' '#127#223'O'#219'O'#220'O'#219'O'#223#31#223#31+
#223#31#223#31#219'O'#223'O'#220'O'#219'O'#219#15' '#15);
  { Copy the data to the destination. }
  Move(Mem[SSeg: Ofs(Temp6.v)], Mem[VideoSeg: ScreenCols shl 1 shl 1 + Dispatch8], 32);
  Temp5 := (' '#127#219'O'#219'O'#220'O'#223#31#219#1#223#25#223#1+
#223#9#220#25#219#1#223#31#223'O'#220'O'#223'O'#219#15);
  Move(Mem[SSeg: Ofs(Temp6.v)], Mem[VideoSeg: ScreenCols shl 1 * 3 + Dispatch8], 32);
  Temp5 := (' '#127#219'O'#223'O'#219'O'#220#25#223#25' '#15' '#15+
#223#15' '#15#223#25#220#25#219'O'#223'O'#219'O'#219#15);
  Move(Mem[SSeg: Ofs(Temp6.v)], Mem[VideoSeg: ScreenCols shl 1 shl 2 + Dispatch8], 32);
  Temp5 := (' '#127#219'O'#220'O'#219'O'#220#31#220#25#223#25#220#1+
#220#9#223#25#219#1#220#31#219'O'#220'O'#223'O'#219#15);
  Move(Mem[SSeg: Ofs(Temp6.v)], Mem[VideoSeg: ScreenCols shl 1 * 5 + Dispatch8], 32);
  Temp5 := (' '#15' '#127#219'O'#219'O'#219'O'#223'O'#220#31#220#31+
#220#31#220#31#219'O'#220'O'#223'O'#223'O'#219#15' '#15);
  { Copy the data to the destination. }
  Move(Mem[SSeg: Ofs(Temp6.v)], Mem[VideoSeg: ScreenCols shl 1 shl 1 * 3 + Dispatch8], 32);
  Temp5 := (' '#15' '#15#223#7#223#127#223#127#219'O'#219'O'#220'O'+
#223'O'#219'O'#223'O'#219'O'#219'O'#223#15' '#15' '#15);
  Move(Mem[SSeg: Ofs(Temp6.v)], Mem[VideoSeg: ScreenCols shl 1 * 7 + Dispatch8], 32);
  Temp5 := (' '#15' '#15' '#15' '#15' '#15#223#7#223#15#223#15+#223#15#223#15#223#15' '#15' '#15' '#15' '#15' '#15);
  Move(Mem[SSeg: Ofs(Temp6.v)], Mem[VideoSeg: ScreenCols shl 1 shl 3 + Dispatch8], 32);
end;

{$F+}
procedure DosUti20UpdateDosUti202;
var
  Dispatch15: TStr63;
  Num3: Word;
  Dispatch16: Word;
  Idx: Integer;
  Dispatch17: Word;
  Temp7: TStr62 absolute Dispatch15;
  Value3: Byte absolute Num3;
  Num4: Word absolute Idx;
  Temp8: TFields absolute Dispatch15;
begin
  Num3 := ScreenCols - 41;                                            { Allow for the width of the current screen. }
  Dispatch16 := 6;
  CostArea99 := 8;
  Temp7 := ClearStriMess(32, 39);
  for Idx := 0 to 10 do
  begin
    ColoSeleUpdateColoSele14(Value3, Num4 + Dispatch16, Dispatch15);
  end;
  ColoSeleUpdateColoSele16(Num3 + 2, Dispatch16 + 10, 14, '-'#250'- T-Fax The Final Fax Manager -'#250'-');
  Inc(Num3, 3);
  Inc(Dispatch16);
  Dec(Dispatch16);
  Dispatch17 := ScreenCols shl 1 * Dispatch16 + Num3 shl 1;           { Allow for the width of the current screen. }
  if OpCrArea13 <> 0 then
  begin
    ColoSeleUpdateColoSele7;
  end;
  Temp7 := (#220#7#220#7#220#7#220#7#220#7#220#7#220#7#220+#7#220#7' '#7#220#7#220#7#220#7#220#7#220#7#220+
#8' '#8' '#8' '#8' '#8#220#7#220#7#220#7+#220#7' '#7' '#7' '#7#220#7#220#7#220#7#220#8);
  Move(Mem[SSeg: Ofs(Temp8.v)], Mem[VideoSeg: Dispatch17], 62);
  Temp7 := (#176'x '#15' '#15' '#15' '#15' '#15' '#15' '+#15#219#8' '#8#176'x '#15' '#15' '#15' '#15' '+
#15#223#8#220#8' '#8' '#8#176'x '#15' '#15+' '#15#219#8' '#8#176'x '#15' '#15' '#15#219#8);
  { Copy the data to the destination. }
  Move(Mem[SSeg: Ofs(Temp8.v)], Mem[VideoSeg: ScreenCols shl 1 + Dispatch17], 62);
  Temp7 := (#223'x'#223'x'#223'x'#223'x'#223'x'#219#8#223#8#223+#8#223#8' '#8#223'x'#223'x'#223'x'#219#8#223#8#219+
#7' '#7' '#7#219#8' '#8' '#8#176'x '#15+' '#15' '#15#219#8' '#8' '#8' '#8#178#8' '#15);
  Move(Mem[SSeg: Ofs(Temp8.v)], Mem[VideoSeg: ScreenCols shl 1 shl 1 + Dispatch17], 62);
  Temp7 := (#176'x '#15' '#15' '#15' '#15#178#8' '#8' '+#8' '#8' '#8#176'x '#15' '#15#219#8#220#7#176+
'x '#15' '#15#219#8' '#8' '#8' '#8#176'x'+' '#15' '#15#223#7' '#7' '#7#219#8' '#15' '#15);
  Move(Mem[SSeg: Ofs(Temp8.v)], Mem[VideoSeg: ScreenCols shl 1 * 3 + Dispatch17], 62);
  Temp7 := (#176'x '#15' '#15#219#8#223#8#223#8' '#8' '+#8' '#8' '#8#177'x '#15' '#15#219#8' '#8' '+
#8' '#8' '#8#219#8' '#8' '#8' '#8#176'x'+' '#15' '#15' '#15' '#15' '#15#219#8' '#15' '#15);
  Move(Mem[SSeg: Ofs(Temp8.v)], Mem[VideoSeg: ScreenCols shl 1 shl 2 + Dispatch17], 62);
  Temp7 := (#177'x '#15' '#15#219#8' '#15' '#15' '#15' '+#15' '#15' '#15#177'x '#15' '#15#219#8#223#8#177+
'x '#15' '#15#219#8' '#8' '#8#177'x '#15+' '#15' '#15#177'x '#15' '#15' '#15#178#8' '#15);
  { Copy the data to the destination. }
  Move(Mem[SSeg: Ofs(Temp8.v)], Mem[VideoSeg: ScreenCols shl 1 * 5 + Dispatch17], 62);
  Temp7 := (#178'x '#15' '#15#178#8' '#15' '#15' '#15' '+#15' '#15' '#15#178'x '#15' '#15#219#8' '#8#178+
'x '#15' '#15#219#8' '#8#178'x '#15' '#15+' '#15#219#8' '#8#178'x '#15' '#15' '#15#219#8);
  Move(Mem[SSeg: Ofs(Temp8.v)], Mem[VideoSeg: ScreenCols shl 1 shl 1 * 3 + Dispatch17], 62);
  Temp7 := (#223#8#223#8#223#8#223#8' '#15' '#15' '#15' '+#15' '#15' '#15#223#8#223#8#223#8#223#8' '#8#223+
#8#223#8#223#8#223#8' '#8#223#8#223#8#223#8+#223#8' '#8' '#8' '#8#223#8#223#8#223#8#223#8);
  Move(Mem[SSeg: Ofs(Temp8.v)], Mem[VideoSeg: ScreenCols shl 1 * 7 + Dispatch17], 62);
end;

end.
