{ T-Fax cover-page/print engine. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit TFax;
interface
uses Imports;
procedure UpdateTFax(Arg5: word);
procedure TFaxUpdateTFax(Arg4: byte; Arg5: byte);
procedure TFaxUpdateTFax2;
implementation

{ Call WaitRetrace and move. }
procedure UpdateTFax(Arg5: word);
var
  Temp: TByteArray1;  { temp }
  Temp2: TStr160;  { temp2 }
  Num: word;
  Num2: word;
  Temp3: TFields absolute Temp2;

begin
  Num := CentreCol-40;
  dec(Arg5);
  Num2 := word(ord(ScreenCols) shl 1)*Arg5+Num shl 1;                 { Allow for the width of the current screen. }
  if OpCrArea13 then begin
    WaitRetrace;
  end;
  Temp2 := '‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'+
#8' '#8' '#8' '#8'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#8' '#8' '#8' '#8' '#8'‹'#7'‹'#7'‹'#7'‹'#8' '+
#8'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#8' '#8' '#8' '#8' '#8'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#8' '#8' '#8'‹'#7'‹'#7'‹'#7'‹'#7'‹'+
#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#8;
  move(char(mem[sseg: ofs(Temp3.f)]), memw[VideoSeg: Num2], 158);
  Temp2 := '∞x '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '+
#15' '#15' '#15' '#15'ﬂ'#8'‹'#8' '#8'∞x '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15'ﬂ'#8'‹'#8' '#8' '+
#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15' '#15' '#15' '#15'ﬂ'#8'‹'#8' '#8' '#8'∞x'+
' '#15' '#15' '#15' '#15' '#15'ﬂ'#8'‹'#8'∞x'+
' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15'€'#8;
  { Copy the data to the destination. }
  move(char(mem[sseg: ofs(Temp3.f)]), memw[VideoSeg: word(ord(ScreenCols) shl 1)+Num2], 158);
  Temp2 := 'ﬂ'#8'ﬂ'#8'ﬂ'#8'€'#7' '#7' '#7'€'#8'ﬂ'#8'ﬂxﬂxﬂxﬂxﬂx'+
'€'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'‹'#7' '#7' '#7'≤'#8'ﬂxﬂxﬂx'+
'€'#8'ﬂ'#8'€'#7' '#7' '#7'€'#8'ﬂ'#8'‹'#7' '#7' '#7'€'#8' '#8'ﬂxﬂxﬂx€'#8' '#8'ﬂxﬂxﬂx'+
'€'#8'ﬂ'#8'‹'#7' '#7' '#7'€'#8' '#8'ﬂxﬂxﬂx'+
'€'#8'ﬂ'#8'€'#7' '#7' '#7'€'#8' '#8'€'#7' '#7' '#7'€'#8'ﬂ'#8'ﬂxﬂxﬂxﬂxﬂx€'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8;
  move(char(mem[sseg: ofs(Temp3.f)]), memw[VideoSeg: word(ord(ScreenCols)*4)+Num2], 158);
  Temp2 := ' '#8' '#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15' '#15' '#15'≤'#8' '#8' '#8'∞x'+
'ﬂ'#7'ﬂ'#7'ﬂ'#7'ﬂ'#7'ﬂ'#7' '#7'‹'#8'ﬂ'#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x'+
' '#15' '#15'€'#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x'+
' '#15' '#15'€'#8'‹'#7'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15' '#15' '#15'≤'#8' '#15' '#15' '#15;
  { Copy the data to the destination. }
  move(char(mem[sseg: ofs(Temp3.f)]), memw[VideoSeg: word(ord(ScreenCols)*6)+Num2], 158);
  Temp2 := ' '#8' '#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15'€'#8'ﬂ'#8'ﬂ'#8' '#8' '#8'∞x'+
' '#15' '#15' '#15' '#15'‹'#8'ﬂ'#8' '#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x'+
' '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8' '#8'±x'+
' '#15' '#15'€'#8' '#8' '#8' '#8' '#8'€'#8' '#8'∞x '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8'ﬂ'#8'ﬂ'#8' '#15' '#15' '#15;
  move(char(mem[sseg: ofs(Temp3.f)]), memw[VideoSeg: ord(ScreenCols)*2*4+Num2], 158);
  Temp2 := ' '#8' '#8' '#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'ﬂx‹'#7'‹'#7'‹'#8' '#8'±x '#15' '#15'‹x'+
'‹'#7' '#7'ﬂ'#8'‹'#8' '#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8' '#8'±x'+
' '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8'ﬂ'#8'±x'+
' '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'ﬂx‹'#7'‹'#7'‹'#7'‹'#7'‹'#8;
  { Copy the data to the destination. }
  move(char(mem[sseg: ofs(Temp3.f)]), memw[VideoSeg: ord(ScreenCols)*2*5+Num2], 158);
  Temp2 := ' '#8' '#8' '#8'≤x '#15' '#15'€'#8' '#8'≤x '#15' '#15' '#15' '#15' '#15'≤'#8' '#8'≤x'+
' '#15' '#15'≤'#8' '#8'€'#7' '#7'≤'#8' '#8'≤x '#15' '#15'€'#8' '#8'≤x '#15' '#15'€'#8' '#8'≤x'+
' '#15' '#15'€'#8' '#8'≤x '#15' '#15'€'#8' '#8'≤x '#15' '#15'€'#8' '#8'≤x '#15' '#15'€'#8' '#8'≤x'+
' '#15' '#15'€'#8' '#8'≤x '#15' '#15'€'#8' '#8'≤x '#15' '#15'€'#8' '#8'≤x '#15' '#15' '#15' '#15' '#15' '#15' '#15'≤'#8;
  move(char(mem[sseg: ofs(Temp3.f)]), memw[VideoSeg: ord(ScreenCols)*2*6+Num2], 158);
  Temp2 := ' '#8' '#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'+
#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '+
#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'+
#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8;
  { Copy the data to the destination. }
  move(char(mem[sseg: ofs(Temp3.f)]), memw[VideoSeg: word(ord(ScreenCols) shl 1*7)+Num2], 158);
  if not ErrTArea then begin
    ColourRect(CentreCol-39, Arg5+1, CentreCol+39, Arg5+8, 7);
  end;
end;


{ Call WaitRetrace and move. }
procedure TFaxUpdateTFax(Arg4: byte; Arg5: byte);
var
  Temp: TByteArray1;  { temp }
  Temp4: TStr32;  { temp4 }
  Num3: word;
  Temp5: TFields absolute Temp4;

begin
  dec(Arg5);
  Num3 := Arg5*(ord(ScreenCols) shl 1)+Arg4 shl 1;                    { Allow for the width of the current screen. }
  if OpCrArea13 then begin
    WaitRetrace;
  end;
  Temp4 := ' '#15' '#15' '#15' '#15' '#15'‹'#7'‹'#15'‹'#15'‹'#15'‹'#15'‹'#15' '#15' '#15' '#15' '#15' '#15;
  move(char(mem[sseg: ofs(Temp5.f)]), memw[VideoSeg: Num3], 32);
  Temp4 := ' '#15' '#15'‹'#7'‹'#127'‹'#127'€O‹OﬂO€O€O€O€O€O‹'#15' '#15' '#15;
  move(char(mem[sseg: ofs(Temp5.f)]), memw[VideoSeg: word(ord(ScreenCols) shl 1)+Num3], 32);
  Temp4 := ' '#15' '#127'ﬂO€O‹O€Oﬂ'#31'ﬂ'#31'ﬂ'#31'ﬂ'#31'€OﬂO‹O€O€'#15' '#15;
  move(char(mem[sseg: ofs(Temp5.f)]), memw[VideoSeg: word(ord(ScreenCols)*4)+Num3], 32);
  Temp4 := ' '#127'€O€O‹Oﬂ'#31'€'#1'ﬂ'#25'ﬂ'#1'ﬂ'#9'‹'#25'€'#1'ﬂ'#31'ﬂO‹OﬂO€'#15;
  { Copy the data to the destination. }
  move(char(mem[sseg: ofs(Temp5.f)]), memw[VideoSeg: word(ord(ScreenCols)*6)+Num3], 32);
  Temp4 := ' '#127'€OﬂO€O‹'#25'ﬂ'#25' '#15' '#15'ﬂ'#15' '#15'ﬂ'#25'‹'#25'€OﬂO€O€'#15;
  move(char(mem[sseg: ofs(Temp5.f)]), memw[VideoSeg: ord(ScreenCols)*2*4+Num3], 32);
  Temp4 := ' '#127'€O‹O€O‹'#31'‹'#25'ﬂ'#25'‹'#1'‹'#9'ﬂ'#25'€'#1'‹'#31'€O‹OﬂO€'#15;
  move(char(mem[sseg: ofs(Temp5.f)]), memw[VideoSeg: ord(ScreenCols)*2*5+Num3], 32);
  Temp4 := ' '#15' '#127'€O€O€OﬂO‹'#31'‹'#31'‹'#31'‹'#31'€O‹OﬂOﬂO€'#15' '#15;
  move(char(mem[sseg: ofs(Temp5.f)]), memw[VideoSeg: ord(ScreenCols)*2*6+Num3], 32);
  Temp4 := ' '#15' '#15'ﬂ'#7'ﬂ'#127'ﬂ'#127'€O€O‹OﬂO€OﬂO€O€Oﬂ'#15' '#15' '#15;
  move(char(mem[sseg: ofs(Temp5.f)]), memw[VideoSeg: word(ord(ScreenCols) shl 1*7)+Num3], 32);
  Temp4 := ' '#15' '#15' '#15' '#15' '#15'ﬂ'#7'ﬂ'#15'ﬂ'#15'ﬂ'#15'ﬂ'#15'ﬂ'#15' '#15' '#15' '#15' '#15' '#15;
  { Copy the data to the destination. }
  move(char(mem[sseg: ofs(Temp5.f)]), memw[VideoSeg: word(ord(ScreenCols) shl 1*8)+Num3], 32);
end;


{ Update UserArea76, Temp6 and call WriteAt. }
procedure TFaxUpdateTFax2;
var
  Temp: TByteArray1;  { temp }
  Temp6: TStr62;  { RepeatChar result }
  Num4: word;
  Num5: word;
  Num6: word;
  Num7: word;
  Value: byte absolute Num4;
  Temp7: TFields absolute Temp6;

begin
  Num4 := ord(ScreenCols)-41;                                         { Allow for the width of the current screen. }
  Num5 := 6;
  UserArea76 := chr(8);
  Temp6 := RepeatChar(32, 39);
  for Num6 := 0 to 10 do begin
    WriteAt(Value, Num6+Num5, Temp6);
  end;
  WriteColourAt(Num4+1+1, Num5+10, char(14), '-˙- T-Fax The Final Fax Manager -˙-');
  inc(Num4, 3);
  inc(Num5);
  dec(Num5);
  Num7 := word(ord(ScreenCols) shl 1)*Num5+Num4 shl 1;                { Allow for the width of the current screen. }
  if OpCrArea13 then begin
    WaitRetrace;
  end;
  Temp6 := '‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7' '#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#8' '#8' '#8' '#8' '#8'‹'#7'‹'+
#7'‹'#7'‹'#7' '#7' '#7' '#7'‹'#7'‹'#7'‹'#7'‹'#8;
  move(char(mem[sseg: ofs(Temp7.f)]), memw[VideoSeg: Num7], 62);
  Temp6 := '∞x '#15' '#15' '#15' '#15' '#15' '#15' '#15'€'#8' '#8'∞x'+
' '#15' '#15' '#15' '#15' '#15'ﬂ'#8'‹'#8' '#8' '#8'∞x '#15' '#15' '#15'€'#8' '#8'∞x '#15' '#15' '#15'€'#8;
  move(char(mem[sseg: ofs(Temp7.f)]), memw[VideoSeg: word(ord(ScreenCols) shl 1)+Num7], 62);
  Temp6 := 'ﬂxﬂxﬂxﬂxﬂx€'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂxﬂxﬂx€'#8'ﬂ'#8'€'#7' '#7' '#7'€'#8' '#8' '#8'∞x'+
' '#15' '#15' '#15'€'#8' '#8' '#8' '#8'≤'#8' '#15;
  { Copy the data to the destination. }
  move(char(mem[sseg: ofs(Temp7.f)]), memw[VideoSeg: word(ord(ScreenCols)*4)+Num7], 62);
  Temp6 := '∞x '#15' '#15' '#15' '#15'≤'#8' '#8' '#8' '#8' '#8'∞x '#15' '#15'€'#8'‹'#7'∞x'+
' '#15' '#15'€'#8' '#8' '#8' '#8'∞x '#15' '#15'ﬂ'#7' '#7' '#7'€'#8' '#15' '#15;
  move(char(mem[sseg: ofs(Temp7.f)]), memw[VideoSeg: word(ord(ScreenCols)*6)+Num7], 62);
  Temp6 := '∞x '#15' '#15'€'#8'ﬂ'#8'ﬂ'#8' '#8' '#8' '#8' '#8'±x'+
' '#15' '#15'€'#8' '#8' '#8' '#8' '#8'€'#8' '#8' '#8' '#8'∞x '#15' '#15' '#15' '#15' '#15'€'#8' '#15' '#15;
  move(char(mem[sseg: ofs(Temp7.f)]), memw[VideoSeg: ord(ScreenCols)*2*4+Num7], 62);
  Temp6 := '±x '#15' '#15'€'#8' '#15' '#15' '#15' '#15' '#15' '#15'±x '#15' '#15'€'#8'ﬂ'#8'±x'+
' '#15' '#15'€'#8' '#8' '#8'±x '#15' '#15' '#15'±x '#15' '#15' '#15'≤'#8' '#15;
  move(char(mem[sseg: ofs(Temp7.f)]), memw[VideoSeg: ord(ScreenCols)*2*5+Num7], 62);
  Temp6 := '≤x '#15' '#15'≤'#8' '#15' '#15' '#15' '#15' '#15' '#15'≤x '#15' '#15'€'#8' '#8'≤x'+
' '#15' '#15'€'#8' '#8'≤x '#15' '#15' '#15'€'#8' '#8'≤x '#15' '#15' '#15'€'#8;
  { Copy the data to the destination. }
  move(char(mem[sseg: ofs(Temp7.f)]), memw[VideoSeg: ord(ScreenCols)*2*6+Num7], 62);
  Temp6 := 'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#15' '#15' '#15' '#15' '#15' '#15'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'+
#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8' '#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8;
  move(char(mem[sseg: ofs(Temp7.f)]), memw[VideoSeg: word(ord(ScreenCols) shl 1*7)+Num7], 62);
end;

end.
