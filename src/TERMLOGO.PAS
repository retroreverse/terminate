{ Title screen artwork. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit TermLogo;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure DrawLogo(Row: integer);
procedure TermLogoCopyData2;
implementation
uses RegForm, Windows;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  TVariantFieldRec=record case word of 0: (Temp: TStr160);
    1: (Buf2: array[1..162] of byte);
    2: (Filler: array[1..1] of byte; Val: byte) end;
  TVariantFieldRec2=record case word of 0: (Temp2: TStr32);
    1: (Buf3: array[1..34] of byte);
    2: (Filler2: array[1..1] of byte; Val2: byte) end;
  PDataView=^TDataView;
var
  ScreenColsValue: byte absolute ScreenCols;
  CentreColValue: byte absolute CentreCol;
  ScreenRowsValue: byte absolute ScreenRows;
  SetuFlag32Value: byte absolute SetuFlag32;
  VideoSegIndex: integer absolute VideoSeg;
{$F+}
{ Centre the title on the text screen. }
procedure DrawLogo(Row: integer);
var Temp3: TVariantFieldRec;
  Idx: integer;
  Idx2: integer;
begin
  Idx := (CentreColValue - 40);
  dec(Row);
  Idx2 := (((ScreenColsValue*2) * Row) + (Idx*2));
  if (SetuFlag32Value<>0) then
    WaitRetrace;
  Temp3.Temp := '‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7+
  '‹'#7'‹'#7'‹'#7'‹'#8' '#8' '#8' '#8'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#8+
  ' '#8' '#8' '#8' '#8'‹'#7'‹'#7'‹'#7'‹'#8' '#8'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#8' '#8' '#8' '#8+
  ' '#8'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#8' '#8' '#8'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7+
  '‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#7'‹'#8;
  move(mem[sseg: ofs(Temp3.Val)], mem[VideoSegIndex: Idx2], 158);
  Temp3.Temp := '∞x '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '+
  #15' '#15' '#15' '#15' '#15' '#15' '#15'ﬂ'#8'‹'#8' '#8'∞x '#15' '#15' '#15' '#15' '#15' '+
  #15' '#15' '#15' '#15' '#15'ﬂ'#8'‹'#8' '#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15' '+
  #15' '#15' '#15'ﬂ'#8'‹'#8' '#8' '#8'∞x '#15' '#15' '#15' '#15' '#15'ﬂ'#8'‹'#8'∞x '#15' '+
  #15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15' '#15'€'#8;
  move(mem[sseg: ofs(Temp3.Val)], mem[VideoSegIndex: ((ScreenColsValue*2) + Idx2)], 158);
  Temp3.Temp := 'ﬂ'#8'ﬂ'#8'ﬂ'#8'€'#7' '#7' '#7'€'#8'ﬂ'#8'ﬂxﬂxﬂxﬂxﬂx€'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8+
  '‹'#7' '#7' '#7'≤'#8'ﬂxﬂxﬂx€'#8'ﬂ'#8'€'#7' '#7' '#7'€'#8'ﬂ'#8'‹'#7' '#7' '#7'€'#8' '#8'ﬂx'+
  'ﬂxﬂx€'#8' '#8'ﬂxﬂxﬂx€'#8'ﬂ'#8'‹'#7' '#7' '#7'€'#8' '#8'ﬂxﬂxﬂx€'#8'ﬂ'#8'€'#7' '#7' '#7'€'+
  #8' '#8'€'#7' '#7' '#7'€'#8'ﬂ'#8'ﬂxﬂxﬂxﬂxﬂx€'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8;
  move(mem[sseg: ofs(Temp3.Val)], mem[VideoSegIndex: ((ScreenColsValue*4) + Idx2)], 158);
  Temp3.Temp := ' '#8' '#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15' '#15' '#15'≤'#8' '#8' '#8'∞xﬂ'#7'ﬂ'+
  #7'ﬂ'#7'ﬂ'#7'ﬂ'#7' '#7'‹'#8'ﬂ'#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x '#15+
  ' '#15'€'#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15'€'#8' '#8+
  '∞x '#15' '#15'€'#8'‹'#7'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15' '+
  #15' '#15'≤'#8' '#15' '#15' '#15;
  move(mem[sseg: ofs(Temp3.Val)], mem[VideoSegIndex: ((ScreenColsValue*2*3) + Idx2)], 158);
  Temp3.Temp := ' '#8' '#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15'€'#8'ﬂ'#8'ﬂ'#8' '#8' '#8'∞x '#15' '+
  #15' '#15' '#15'‹'#8'ﬂ'#8' '#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x '#15' '#15'€'#8' '#8'∞x '+
  #15' '#15'€'#8' '#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8' '+
  #8'±x '#15' '#15'€'#8' '#8' '#8' '#8' '#8'€'#8' '#8'∞x '#15' '#15'€'#8' '#8'±x '#15' '#15+
  '€'#8'ﬂ'#8'ﬂ'#8' '#15' '#15' '#15;
  move(mem[sseg: ofs(Temp3.Val)], mem[VideoSegIndex: ((ScreenColsValue*4*2) + Idx2)], 158);
  Temp3.Temp := ' '#8' '#8' '#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'ﬂx‹'#7'‹'#7'‹'#8' '#8'±x '#15' '#15+
  '‹x‹'#7' '#7'ﬂ'#8'‹'#8' '#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15+
  '€'#8' '#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8' '#8'±x '#15+
  ' '#15'€'#8'ﬂ'#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'€'#8' '#8'±x '#15' '#15'ﬂx‹'#7'‹'#7+'‹'#7'‹'#7'‹'#8;
  move(mem[sseg: ofs(Temp3.Val)], mem[VideoSegIndex: ((ScreenColsValue*2*5) + Idx2)], 158);
  Temp3.Temp := ' '#8' '#8' '#8'≤x '#15' '#15'€'#8' '#8'≤x '#15' '#15' '#15' '#15' '#15'≤'#8' '#8'≤x '#15+
  ' '#15'≤'#8' '#8'€'#7' '#7'≤'#8' '#8'≤x '#15' '#15'€'#8' '#8'≤x '#15' '#15'€'#8' '#8'≤x '+
  #15' '#15'€'#8' '#8'≤x '#15' '#15'€'#8' '#8'≤x '#15' '#15'€'#8' '#8'≤x '#15' '#15'€'#8' '+
  #8'≤x '#15' '#15'€'#8' '#8'≤x '#15' '#15'€'#8' '#8'≤x '#15' '#15'€'#8' '#8'≤x '#15' '#15+
  ' '#15' '#15' '#15' '#15' '#15'≤'#8;
  move(mem[sseg: ofs(Temp3.Val)], mem[VideoSegIndex: ((ScreenColsValue*2*6) + Idx2)], 158);
  Temp3.Temp := ' '#8' '#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8+
  'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8+
  'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8+
  ' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8' '#8'ﬂ'#8'ﬂ'#8+
  'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8'ﬂ'#8;
  move(mem[sseg: ofs(Temp3.Val)], mem[VideoSegIndex: (((ScreenColsValue*2) * 7) + Idx2)], 158);
end;
{ Allow for the width of the current screen. }
procedure TermLogoCopyData2;
var Temp4: TVariantFieldRec2;
  Idx3: integer;
  Num7: word;
  Idx4: integer absolute Num7;
  Idx5: integer;
begin
  Idx3 := (CentreColValue - 10);
  Num7 := ((word(ScreenRowsValue) div 2) - 5);
  dec(Idx4);
  Idx5 := (((ScreenColsValue*2) * Idx4) + (Idx3*2));
  if (SetuFlag32Value<>0) then
    WaitRetrace;
  Temp4.Temp2 := ' '#15' '#15' '#15' '#15' '#15'‹'#7'‹'#15'‹'#15'‹'#15'‹'#15'‹'#15' '#15' '#15' '#15' '#15' '#15;
  move(mem[sseg: ofs(Temp4.Val2)], mem[VideoSegIndex: Idx5], 32);
  Temp4.Temp2 := ' '#15' '#15'‹'#7'‹'#127'‹'#127'€O‹OﬂO€O€O€O€O€O‹'#15' '#15' '#15;
  move(mem[sseg: ofs(Temp4.Val2)], mem[VideoSegIndex: ((ScreenColsValue*2) + Idx5)], 32);
  Temp4.Temp2 := ' '#15' '#127'ﬂO€O‹O€Oﬂ'#31'ﬂ'#31'ﬂ'#31'ﬂ'#31'€OﬂO‹O€O€'#15' '#15;
  move(mem[sseg: ofs(Temp4.Val2)], mem[VideoSegIndex: ((ScreenColsValue*4) + Idx5)], 32);
  Temp4.Temp2 := ' '#127'€O€O‹Oﬂ'#31'€'#1'ﬂ'#25'ﬂ'#1'ﬂ'#9'‹'#25'€'#1'ﬂ'#31'ﬂO‹OﬂO€'#15;
  move(mem[sseg: ofs(Temp4.Val2)], mem[VideoSegIndex: ((ScreenColsValue*2*3) + Idx5)], 32);
  Temp4.Temp2 := ' '#127'€OﬂO€O‹'#25'ﬂ'#25' '#15' '#15'ﬂ'#15' '#15'ﬂ'#25'‹'#25'€OﬂO€O€'#15;
  move(mem[sseg: ofs(Temp4.Val2)], mem[VideoSegIndex: ((ScreenColsValue*4*2) + Idx5)], 32);
  Temp4.Temp2 := ' '#127'€O‹O€O‹'#31'‹'#25'ﬂ'#25'‹'#1'‹'#9'ﬂ'#25'€'#1'‹'#31'€O‹OﬂO€'#15;
  move(mem[sseg: ofs(Temp4.Val2)], mem[VideoSegIndex: ((ScreenColsValue*2*5) + Idx5)], 32);
  Temp4.Temp2 := ' '#15' '#127'€O€O€OﬂO‹'#31'‹'#31'‹'#31'‹'#31'€O‹OﬂOﬂO€'#15' '#15;
  move(mem[sseg: ofs(Temp4.Val2)], mem[VideoSegIndex: ((ScreenColsValue*2*6) + Idx5)], 32);
  Temp4.Temp2 := ' '#15' '#15'ﬂ'#7'ﬂ'#127'ﬂ'#127'€O€O‹OﬂO€OﬂO€O€Oﬂ'#15' '#15' '#15;
  move(mem[sseg: ofs(Temp4.Val2)], mem[VideoSegIndex: (((ScreenColsValue*2) * 7) + Idx5)], 32);
  Temp4.Temp2 := ' '#15' '#15' '#15' '#15' '#15'ﬂ'#7'ﬂ'#15'ﬂ'#15'ﬂ'#15'ﬂ'#15'ﬂ'#15' '#15' '#15' '#15' '#15' '#15;
  move(mem[sseg: ofs(Temp4.Val2)], mem[VideoSegIndex: (((ScreenColsValue*2) * 8) + Idx5)], 32);
end;
end.
