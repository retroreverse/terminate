{ Title screen artwork. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit TermLogo;
interface
uses TTypes;
procedure DrawLogo(Row: word);
procedure TermLogoCopyData(Arg: word; Arg2: word);
procedure DrawTermLogoFax;
implementation
uses Dos, Overlay, TermCnst, TermVars, Windows, StrUtil;
{ Centre the title on the text screen. }
procedure DrawLogo(Row: word);
var
  Buf190: array[1..160] of byte;
  Val: byte;
  Val2: byte absolute Val;
  Val3: byte;
  Temp: TStr160 absolute Val3;
  Buf191: array[1..2] of byte;
  Num6: word absolute Buf191;
  Buf192: array[1..2] of byte;
  Num7: word absolute Buf192;
begin
  Num6 := CentreCol - 40;
  dec(Row);
  Num7 := (word(ScreenCols shl 1) * Row) + (Num6 shl 1);
  if CheckSnow<>0 then begin
    WaitRetrace;
  end;
  Temp := '‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'+
#7'‹'#8' '#8' '#8' '#8'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#8' '#8' '#8' '#8' '#8'‹'#7'‹'#7'‹'#7'‹'+
#8' '#8'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#8' '#8' '#8' '#8' '#8'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#8' '#8' '#8'‹'#7'‹'#7'‹'#7'‹'+
#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#8;
  move(mem[sseg: ofs(Val2)], mem[VideoSeg: Num7], 158);
  Temp := '∞x '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '+
#15' '#15' '#15' '#15' '#15'ﬂ'#8'‹'#8' '#8'∞x '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15'ﬂ'#8'‹'#8' '+
#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15' '#15' '#15' '#15'ﬂ'#8'‹'#8' '#8' '#8'∞x '#15' '#15' '#15' '#15' '+
#15'ﬂ'#8'‹'#8'∞x '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15'€'#8;
  move(mem[sseg: ofs(Val2)], mem[VideoSeg: word(ScreenCols shl 1) + Num7], 158);
  Temp := 'ﬂ'#8'ﬂ'#8'ﬂ'#8'€'#7' '#7' '#7'€'#8'ﬂ'#8'ﬂxﬂxﬂxﬂxﬂx€'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'‹'#7' '#7' '+
#7'≤'#8'ﬂxﬂxﬂx€'#8'ﬂ'#8'€'#7' '#7' '#7'€'#8'ﬂ'#8'‹'#7' '#7' '#7'€'#8' '#8'ﬂxﬂxﬂx€'#8' '#8'ﬂxﬂxﬂx€'#8'ﬂ'#8'‹'#7' '+
#7' '#7'€'#8' '#8'ﬂxﬂxﬂx€'#8'ﬂ'#8'€'#7' '#7' '#7'€'#8' '#8'€'#7' '#7' '#7'€'#8'ﬂ'#8'ﬂxﬂxﬂxﬂxﬂx€'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8;
  move(mem[sseg: ofs(Val2)], mem[VideoSeg: (word(ScreenCols) * 4) + Num7], 158);
  Temp := ' '#8' '#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15' '#15' '#15'≤'#8' '#8' '#8'∞xﬂ'#7'ﬂ'#7'ﬂ'#7'ﬂ'+
#7'ﬂ'#7' '#7'‹'#8'ﬂ'#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15'€'#8' '+
#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15'€'#8'‹'#7'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15'€'+
#8' '#8'∞x '#15' '#15' '#15' '#15'≤'#8' '#15' '#15' '#15;
  move(mem[sseg: ofs(Val2)], mem[VideoSeg: (word(ScreenCols) * 6) + Num7], 158);
  Temp := ' '#8' '#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15'€'#8'ﬂ'#8'ﬂ'#8' '#8' '#8'∞x '#15' '#15' '#15' '+
#15'‹'#8'ﬂ'#8' '#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8' '+
#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8' '#8' '#8' '#8' '#8'€'#8' '#8'∞x '#15' '#15'€'+
#8' '#8'±x '#15' '#15'€'#8'ﬂ'#8'ﬂ'#8' '#15' '#15' '#15;
  move(mem[sseg: ofs(Val2)], mem[VideoSeg: ((word(ScreenCols) * 2) * 4) + Num7], 158);
  Temp := ' '#8' '#8' '#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'ﬂx‹'#7'‹'#7'‹'#8' '#8'±x '#15' '#15'‹x‹'#7' '#7'ﬂ'+
#8'‹'#8' '#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8' '#8'±x '+
#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8'ﬂ'#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8' '+
#8'±x '#15' '#15'ﬂx‹'#7'‹'#7'‹'#7'‹'#7'‹'#8;
  move(mem[sseg: ofs(Val2)], mem[VideoSeg: ((word(ScreenCols) * 2) * 5) + Num7], 158);
  Temp := ' '#8' '#8' '#8'≤x '#15' '#15'€'#8' '#8'≤x '#15' '#15' '#15' '#15' '#15'≤'#8' '#8'≤x '#15' '#15'≤'#8' '+
#8'€'#7' '#7'≤'#8' '#8'≤x '#15' '#15'€'#8' '#8'≤x '#15' '#15'€'#8' '#8'≤x '#15' '#15'€'#8' '#8'≤x '#15' '#15'€'#8' '+
#8'≤x '#15' '#15'€'#8' '#8'≤x '#15' '#15'€'#8' '#8'≤x '#15' '#15'€'#8' '#8'≤x '#15' '#15'€'#8' '#8'≤x '#15' '#15'€'+
#8' '#8'≤x '#15' '#15' '#15' '#15' '#15' '#15' '#15'≤'#8;
  move(mem[sseg: ofs(Val2)], mem[VideoSeg: ((word(ScreenCols) * 2) * 6) + Num7], 158);
  Temp := ' '#8' '#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '+
#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'+
#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'+
#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8;
  move(mem[sseg: ofs(Val2)], mem[VideoSeg: (word(ScreenCols shl 1) * 7) + Num7], 158);
end;
{ Allow for the width of the current screen. }
procedure TermLogoCopyData(Arg: word; Arg2: word);
var
  Buf190: array[1..32] of byte;
  Val4: byte;
  Val5: byte absolute Val4;
  Val6: byte;
  Temp2: TStr32 absolute Val6;
  Buf193: array[1..2] of byte;
  Num8: word absolute Buf193;
begin
  dec(TFieldRec(Arg2).v);
  Num8 := ((TFieldRec(Arg2).v) * (ScreenCols shl 1)) + ((TFieldRec(Arg).v) shl 1);
  if CheckSnow<>0 then begin
    WaitRetrace;
  end;
  Temp2 := ' '#15' '#15' '#15' '#15' '#15'‹'#7'‹'#15'‹'#15'‹'#15'‹'#15'‹'#15' '#15' '#15' '#15' '#15' '#15;
  move(mem[sseg: ofs(Val5)], mem[VideoSeg: Num8], 32);
  Temp2 := ' '#15' '#15'‹'#7'‹'#127'‹'#127'€O‹OﬂO€O€O€O€O€O‹'#15' '#15' '#15;
  move(mem[sseg: ofs(Val5)], mem[VideoSeg: word(ScreenCols shl 1) + Num8], 32);
  Temp2 := ' '#15' '#127'ﬂO€O‹O€Oﬂ'#31'ﬂ'#31'ﬂ'#31'ﬂ'#31'€OﬂO‹O€O€'#15' '#15;
  move(mem[sseg: ofs(Val5)], mem[VideoSeg: (word(ScreenCols) * 4) + Num8], 32);
  Temp2 := ' '#127'€O€O‹Oﬂ'#31'€'#1'ﬂ'#25'ﬂ'#1'ﬂ'#9'‹'#25'€'#1'ﬂ'#31'ﬂO‹OﬂO€'#15;
  move(mem[sseg: ofs(Val5)], mem[VideoSeg: (word(ScreenCols) * 6) + Num8], 32);
  Temp2 := ' '#127'€OﬂO€O‹'#25'ﬂ'#25' '#15' '#15'ﬂ'#15' '#15'ﬂ'#25'‹'#25'€OﬂO€O€'#15;
  move(mem[sseg: ofs(Val5)], mem[VideoSeg: ((word(ScreenCols) * 2) * 4) + Num8], 32);
  Temp2 := ' '#127'€O‹O€O‹'#31'‹'#25'ﬂ'#25'‹'#1'‹'#9'ﬂ'#25'€'#1'‹'#31'€O‹OﬂO€'#15;
  move(mem[sseg: ofs(Val5)], mem[VideoSeg: ((word(ScreenCols) * 2) * 5) + Num8], 32);
  Temp2 := ' '#15' '#127'€O€O€OﬂO‹'#31'‹'#31'‹'#31'‹'#31'€O‹OﬂOﬂO€'#15' '#15;
  move(mem[sseg: ofs(Val5)], mem[VideoSeg: ((word(ScreenCols) * 2) * 6) + Num8], 32);
  Temp2 := ' '#15' '#15'ﬂ'#7'ﬂ'#127'ﬂ'#127'€O€O‹OﬂO€OﬂO€O€Oﬂ'#15' '#15' '#15;
  move(mem[sseg: ofs(Val5)], mem[VideoSeg: (word(ScreenCols shl 1) * 7) + Num8], 32);
  Temp2 := ' '#15' '#15' '#15' '#15' '#15'ﬂ'#7'ﬂ'#15'ﬂ'#15'ﬂ'#15'ﬂ'#15'ﬂ'#15' '#15' '#15' '#15' '#15' '#15;
  move(mem[sseg: ofs(Val5)], mem[VideoSeg: (word(ScreenCols shl 1) * 8) + Num8], 32);
end;
{ Allow for the width of the current screen. }
procedure DrawTermLogoFax;
var
  Buf190: array[1..62] of byte;
  Val7: byte;
  Val8: byte absolute Val7;
  Val9: byte;
  Temp3: TStr62 absolute Val9;
  Buf194: array[1..2] of byte;
  Val10: byte absolute Buf194;
  Num9: word absolute Buf194;
  Buf195: array[1..2] of byte;
  Num10: word absolute Buf195;
  Buf196: array[1..2] of byte;
  Num11: word absolute Buf196;
  Buf197: array[1..2] of byte;
  Num12: word absolute Buf197;
begin
  Num9 := ScreenCols - 41;
  Num10 := 6;
  UserFlag51 := 8;
  Temp3 := RepeatChar(32, 39);
  for Num11 := 0 to 10 do begin
    WriteAt(Val10, Num11 + Num10, Temp3);
  end;
  WriteColourAt(Num9 + 2, Num10 + 10, 14, '-˙- T-Fax The Final Fax Manager -˙-');
  inc(Num9, 3);
  inc(Num10);
  dec(Num10);
  Num12 := (word(ScreenCols shl 1) * Num10) + (Num9 shl 1);
  if CheckSnow<>0 then begin
    WaitRetrace;
  end;
  Temp3 := '‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7' '#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#8' '#8' '#8' '#8' '#8'‹'+
#7'‹'#7'‹'#7'‹'#7' '#7' '#7' '#7'‹'#7'‹'#7'‹'#7'‹'#8;
  move(mem[sseg: ofs(Val8)], mem[VideoSeg: Num12], 62);
  Temp3 := '∞x '#15' '#15' '#15' '#15' '#15' '#15' '#15'€'#8' '#8'∞x '#15' '#15' '#15' '#15' '#15'ﬂ'#8'‹'#8' '#8' '+
#8'∞x '#15' '#15' '#15'€'#8' '#8'∞x '#15' '#15' '#15'€'#8;
  move(mem[sseg: ofs(Val8)], mem[VideoSeg: word(ScreenCols shl 1) + Num12], 62);
  Temp3 := 'ﬂxﬂxﬂxﬂxﬂx€'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂxﬂxﬂx€'#8'ﬂ'#8'€'#7' '#7' '#7'€'#8' '#8' '#8'∞x '#15' '#15' '#15'€'+
#8' '#8' '#8' '#8'≤'#8' '#15;
  move(mem[sseg: ofs(Val8)], mem[VideoSeg: (word(ScreenCols) * 4) + Num12], 62);
  Temp3 := '∞x '#15' '#15' '#15' '#15'≤'#8' '#8' '#8' '#8' '#8'∞x '#15' '#15'€'#8'‹'#7'∞x '#15' '#15'€'#8' '#8' '+
#8' '#8'∞x '#15' '#15'ﬂ'#7' '#7' '#7'€'#8' '#15' '#15;
  move(mem[sseg: ofs(Val8)], mem[VideoSeg: (word(ScreenCols) * 6) + Num12], 62);
  Temp3 := '∞x '#15' '#15'€'#8'ﬂ'#8'ﬂ'#8' '#8' '#8' '#8' '#8'±x '#15' '#15'€'#8' '#8' '#8' '#8' '#8'€'#8' '#8' '+
#8' '#8'∞x '#15' '#15' '#15' '#15' '#15'€'#8' '#15' '#15;
  move(mem[sseg: ofs(Val8)], mem[VideoSeg: ((word(ScreenCols) * 2) * 4) + Num12], 62);
  Temp3 := '±x '#15' '#15'€'#8' '#15' '#15' '#15' '#15' '#15' '#15'±x '#15' '#15'€'#8'ﬂ'#8'±x '#15' '#15'€'#8' '+
#8' '#8'±x '#15' '#15' '#15'±x '#15' '#15' '#15'≤'#8' '#15;
  move(mem[sseg: ofs(Val8)], mem[VideoSeg: ((word(ScreenCols) * 2) * 5) + Num12], 62);
  Temp3 := '≤x '#15' '#15'≤'#8' '#15' '#15' '#15' '#15' '#15' '#15'≤x '#15' '#15'€'#8' '#8'≤x '#15' '#15'€'#8' '+
#8'≤x '#15' '#15' '#15'€'#8' '#8'≤x '#15' '#15' '#15'€'#8;
  move(mem[sseg: ofs(Val8)], mem[VideoSeg: ((word(ScreenCols) * 2) * 6) + Num12], 62);
  Temp3 := 'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#15' '#15' '#15' '#15' '#15' '#15'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '+
#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8' '#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8;
  move(mem[sseg: ofs(Val8)], mem[VideoSeg: (word(ScreenCols shl 1) * 7) + Num12], 62);
end;
end.
