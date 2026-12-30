{ Distribution string tables. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit ReleaseU;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;

implementation
uses PhoneIO;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  PDataView=^TDataView;
var
  ReleaseLineOneView: TStr50 absolute ReleaseLineOne;
  ReleaseLineTwoView: TStr50 absolute ReleaseLineTwo;
  ReleaseLineThreeView: TStr50 absolute ReleaseLineThree;
  ReleaseLineFourView: TStr50 absolute ReleaseLineFour;
  ReleaseInfoView: TStr6 absolute ReleaseInfo;
  ReleaseIdView: TStr8 absolute ReleaseId;
  ReleaseDateView: TStr9 absolute ReleaseDate;
{$F+}
procedure InitReleaseTables; forward;
{ Set up the distribution strings. }
procedure InitReleaseTables;
begin
  ReleaseInfoView := #0#2#0#4#6#9;
  ReleaseLineOneView := #108#70#216#193#122#237#195#106#214#216#163#235#196#63#55#111#69#34#53#250#156#185+
    #105#244#4#34#15#248#176#71#111#220#5#14#184#1#20#198#31#221#92#206#57#199+
    #191#136#150#4#194#127;
  ReleaseLineTwoView := #160#17#10#213#180#48#21#240#127#54#54#102#156#148#212#39#108#165#228#234#54#56+
    #166#219#129#94#157#131#175#118#210#249#219#120#74#72#245#127#198#33#29#155#187#195+
    #62#214#146#40#236#133;
  ReleaseLineThreeView := #34#114#128#209#108#150#114#135#151#72#248#29#44#39#222#7#148#43#166#57#207#77+
    #225#254#119#117#205#249#247#170#48#121#5#118#117#2#103#152#6#26#228#238#235#82+
    #137#163#161#150#31#150;
  ReleaseLineFourView := #61#183#233#11#195#55#164#150#193#85#186#69#48#90#198#14#141#35#78#121#52#240+
    #189#143#254#108#160#3#29#254#35#160#52#80#204#244#187#31#119#60#146#67#147#145+
    #229#255#157#81#65#139;
  ReleaseIdView := #69#50#69#52#68#55#68#54;
  ReleaseDateView := #18#118#254#18#118#101#23#118#152;
end;
begin
  InitReleaseTables;
end.
