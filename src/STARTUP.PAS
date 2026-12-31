{ Start-up. }
{$G+,A+}
unit Startup;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti32, TermScr, DosUti29, PhoneUI, TermKeys, ClosRe10, ColoSele, DosUti28,
  TimeSlic, StriMess, OpCrt;
type
  PByte = ^Byte;
  TFields = record x: array[1..349] of Byte; v: Byte end;
  PFields = ^TFields;
  TFields2 = record x: array[1..11] of Byte; v: Byte end;
  PFields2 = ^TFields2;
  TFields3 = record x: array[1..27] of Byte; v: Byte end;
  PFields3 = ^TFields3;
  TFields4 = record x: array[1..20] of Byte; v: Byte end;
  PFields4 = ^TFields4;
  TFields5 = record x: array[1..1] of Byte; v: Byte end;
  PFields5 = ^TFields5;
  TFields6 = record x: array[1..2] of Byte; v: Byte end;
  PFields6 = ^TFields6;
  TFields7 = record x: array[1..3] of Byte; v: Byte end;
  PFields7 = ^TFields7;
  TFields8 = record x: array[1..4] of Byte; v: Byte end;
  PFields8 = ^TFields8;
  TFields9 = record x: array[1..350] of Byte; v: Longint end;
  PFields9 = ^TFields9;
  TFields10 = record x: array[1..300] of Byte; v: Byte end;
  PFields10 = ^TFields10;
  TFields11 = record x: array[1..301] of Byte; v: Byte end;
  PFields11 = ^TFields11;
  TFields12 = record x: array[1..302] of Byte; v: Byte end;
  PFields12 = ^TFields12;
  TFields13 = record x: array[1..303] of Byte; v: Byte end;
  PFields13 = ^TFields13;
  TFields14 = record x: array[1..304] of Byte; v: Byte end;
  PFields14 = ^TFields14;
  TFields15 = record x: array[1..346] of Byte; v: Byte end;
  PFields15 = ^TFields15;
  TFields16 = record x: array[1..347] of Byte; v: Byte end;
  PFields16 = ^TFields16;
  TFields17 = record x: array[1..348] of Byte; v: Byte end;
  PFields17 = ^TFields17;
  TFields18 = record x: array[1..91] of Byte; v: Byte end;
  PFields18 = ^TFields18;
  TFields19 = record x: array[1..353] of Byte; v: Byte end;
  PFields19 = ^TFields19;
  TFields20 = record x: array[1..122] of Byte; v: String end;
  PFields20 = ^TFields20;
  TFields21 = record x: array[1..224] of Byte; v: String end;
  PFields21 = ^TFields21;
  TFields22 = record x: array[1..342] of Byte; v: Longint end;
  PFields22 = ^TFields22;
  TFields23 = record x: array[1..118] of Byte; v: Byte end;
  PFields23 = ^TFields23;
  TFields24 = record x: array[1..114] of Byte; v: Longint end;
  PFields24 = ^TFields24;
  TFields25 = record x: array[1..334] of Byte; v: Longint end;
  PFields25 = ^TFields25;
  TFields26 = record x: array[1..122] of Byte; v: TStr50 end;
  PFields26 = ^TFields26;
  TFields27 = record x: array[1..173] of Byte; v: TStr50 end;
  PFields27 = ^TFields27;
  TFields28 = record x: array[1..173] of Byte; v: String end;
  PFields28 = ^TFields28;
  TFields29 = record x: array[1..224] of Byte; v: TStr50 end;
  PFields29 = ^TFields29;
  TFields30 = record x: array[1..275] of Byte; v: TStr50 end;
  PFields30 = ^TFields30;
  TFields31 = record x: array[1..275] of Byte; v: String end;
  PFields31 = ^TFields31;
  TItems = array[0..64877] of Byte;
  TFields32 = record x: array[1..122] of Byte; v: TItems end;
  PFields32 = ^TFields32;
  TItems2 = array[0..64826] of Byte;
  TFields33 = record x: array[1..173] of Byte; v: TItems2 end;
  PFields33 = ^TFields33;
  TItems3 = array[0..64775] of Byte;
  TFields34 = record x: array[1..224] of Byte; v: TItems3 end;
  PFields34 = ^TFields34;
  TItems4 = array[0..64724] of Byte;
  TFields35 = record x: array[1..275] of Byte; v: TItems4 end;
  PFields35 = ^TFields35;
  TFields36 = record x: array[1..122] of Byte; v: Byte end;
  PFields36 = ^TFields36;
  TItems5 = array[0..64999] of Byte;
var
  StarArea3Value: Byte absolute StarArea3;
  ModeArea76View: TByteArray43 absolute ModeArea76;
  DosStatus: Word absolute DosError;                              { DOS result code }
  SetuArea9Index: Integer absolute SetuArea9;
  DownArea21Word: Word absolute DownArea21;
  WritArea38Index: Integer absolute WritArea38;
  StarAreaValue: Byte absolute StarArea;
  StarArea2Value: Byte absolute StarArea2;
  StarArea14Value: Byte absolute StarArea14;
  PhonAreaPtr: Pointer absolute PhonArea;
  CostArea11Value: Byte absolute CostArea11;
  LogCArea2Text: String absolute LogCArea2;
  SetuArea110Value: Byte absolute SetuArea110;
  StarArea16Value: Byte absolute StarArea16;
  StarArea9View: TItems5 absolute StarArea9;
  StarArea10View: TItems5 absolute StarArea10;
  StarArea11View: TItems5 absolute StarArea11;
  StarArea12View: TItems5 absolute StarArea12;
  StarArea15View: TItems5 absolute StarArea15;
procedure StartupUpdateStartup5;
procedure StartupUpdateStartup6(Arg: Word);
procedure WriteReset;
function StartupGetStartup2(Arg2: Byte; Arg: Byte): String;
function StartupGetStartup3: Byte;
procedure StartupCloseClose(Arg: Byte);
implementation

{$F+}
procedure StartupUpdateStartup5;
var
  Dispatch31: TFileB;
  Value: Byte;
  Temp: TByteArray129;
  Addr: Pointer;
  Total: Longint;
  Total2: Longint;
  Num: Word;
  Total3: Longint;
  Num2: Word;
  Temp2: TByteArray2;
  Num3: Word;
  Total4: Longint;
  Num4: Word;
  Total5: Longint;
  Num5: Word;
  Addr2: Pointer;
  Temp3: TFile absolute Temp;
  Temp4: TFileB absolute Temp;
  Temp5: Real absolute Total3;
  Temp6: Real absolute Num4;
  Total6: Longint absolute Num3;
  Temp7: Real absolute Num5;
  Temp8: Real absolute Num3;
  Value2: Byte absolute Dispatch31;
  Total7: Longint absolute Temp2;
  Temp9: TFile absolute Dispatch31;
  {$F+}
  procedure StartupWriteWrite;
  var
    Value3: Byte;
    Temp10: Boolean absolute Value3;
  begin
    Value3 := 0;
    CostArea13 := PhonArea17+StriMessGetStriMess37(#154'z=', 31169, -1161941639);
    StarArea3Value := 1;
    FindFirst(CostArea13, 32, SearchRec(ModeArea76View));             { Start the directory search. }
    if DosStatus = 0 then
    begin
      StarArea4 := FileArea101;
      StarArea5 := ClosArea142;
    end;
    Assign(Temp3, CostArea13);
    SetFAttr(Temp3, 32);
    KeysArea22 := IOResult;
    Reset(Temp3, 354);
    KeysArea22 := IOResult;                                           { Check the file operation. }
    if KeysArea22 = 0 then
    begin
      GetMem(Addr, 354);
      Total := -1;
      Addr2 := nil;
      for SetuArea9Index := 1 to 11 do
      begin
        FillChar(PByte(Addr)^, 354, 0);
        Read(Temp4, PByte(Addr)^);
        DownArea21Word := IOResult;                                   { Check the file operation. }
        for WritArea38 := Ofs(PByte(Addr)^) to Ofs(PFields(Addr)^.v) do
        begin
          Total := UpdateCrc32(Mem[Seg(PByte(Addr)^): WritArea38], Total);
        end;
        if SetuArea9 = 1 then
        begin
          if (Mem[Seg(PByte(Addr)^): Ofs(PFields2(Addr)^.v)] = 70) and (Mem[Seg(PByte(Addr)^): Ofs(PFields3(
Addr)^.v)] = 47) and (Mem[Seg(PByte(Addr)^): Ofs(PFields4(Addr)^.v)] = 46) then
          begin
            TermKeysSetClose;
          end;
        end
        else if SetuArea9 = 2 then
        begin
          ClosArea71 := Mem[Seg(PByte(Addr)^): Ofs(PByte(Addr)^)];
          if (Mem[Seg(PByte(Addr)^): Ofs(PFields5(Addr)^.v)] = ClosArea71) and (Mem[Seg(PByte(Addr)^): Ofs(PFields6(
Addr)^.v)] = ClosArea71) and (Mem[Seg(PByte(Addr)^): Ofs(PFields7(Addr)^.v)] = ClosArea71) and (Mem[Seg(PByte(Addr)^):
  Ofs(
PFields8(Addr)^.v)] = ClosArea71) then
          begin
            Inc(Total, 809);
          end;
        end
        else if SetuArea9 = 5 then
        begin
          Temp5 := PFields9(Addr)^.v;
          if Temp5<0 then
          begin
            Temp5 := Temp5 * -1.0;
          end;
          Temp6 := Temp5;
        end
        else if SetuArea9 = 11 then
        begin
          ClosArea71 := Mem[Seg(PByte(Addr)^): Ofs(PFields10(Addr)^.v)];
          if (Mem[Seg(PByte(Addr)^): Ofs(PFields11(Addr)^.v)] = ClosArea71) and (Mem[Seg(PByte(Addr)^): Ofs(PFields12(
Addr)^.v)] = ClosArea71) and (Mem[Seg(PByte(Addr)^): Ofs(PFields13(Addr)^.v)] = ClosArea71) and (Mem[Seg(PByte(Addr)^):
  Ofs(
PFields14(Addr)^.v)] = ClosArea71) then
          begin
            Inc(Total, 402);
          end;
          if (Mem[Seg(PByte(Addr)^): Ofs(PFields15(Addr)^.v)] = 220) and (Mem[Seg(PByte(Addr)^): Ofs(PFields16(
Addr)^.v)] = 100) and (Mem[Seg(PByte(Addr)^): Ofs(PFields17(Addr)^.v)] = 217) and (Mem[Seg(PByte(Addr)^): Ofs(
PFields(Addr)^.v)] = 233) then
          begin
            TermKeysSetClose;
          end;
          Total6 := 987842704;
          Num2 := 24776;
        end;
      end;
      if (Total<>PFields9(Addr)^.v) or (DownArea21Word <> 0) then
      begin
        Exit;
      end;
      {$I+}Close(Temp3);
      Reset(Temp3, 354);                                              { Open an existing file. }
      for WritArea38Index := 1 to 4 do
      begin
        Read(Temp4, PByte(Addr)^);
      end;
      Close(Temp3);
      for WritArea38 := Ofs(PFields18(Addr)^.v) to Ofs(PFields19(Addr)^.v) do
      begin
        Mem[Seg(PByte(Addr)^): WritArea38] := Mem[Seg(PByte(Addr)^): WritArea38] xor 255;
      end;
      RandSeed := 7;
      for WritArea38 := Ofs(PFields18(Addr)^.v) to Ofs(PFields19(Addr)^.v) do
      begin
        Mem[Seg(PByte(Addr)^): WritArea38] := Mem[Seg(PByte(Addr)^): WritArea38] xor StriMessGetStriMess41(256);
      end;
      RandSeed := 12892;
      for WritArea38 := Ofs(PFields18(Addr)^.v) to Ofs(PFields19(Addr)^.v) do
      begin
        Mem[Seg(PByte(Addr)^): WritArea38] := Mem[Seg(PByte(Addr)^): WritArea38] xor StriMessGetStriMess41(256);
      end;
      RandSeed := 871237892;
      for WritArea38 := Ofs(PFields18(Addr)^.v) to Ofs(PFields19(Addr)^.v) do
      begin
        Mem[Seg(PByte(Addr)^): WritArea38] := Mem[Seg(PByte(Addr)^): WritArea38] xor StriMessGetStriMess41(256);
      end;
      Total := -1;
      for WritArea38 := Ofs(PFields18(Addr)^.v) to Ofs(PFields(Addr)^.v) do
      begin
        Total := UpdateCrc32(Mem[Seg(PByte(Addr)^): WritArea38], Total);
      end;
      if PFields9(Addr)^.v<>Total then
      begin
        Exit;
      end
      else
      begin
        Temp5 := Total;
        if Temp5<0 then
        begin
          Temp5 := Temp5 * -1.0;
        end;
        Temp7 := Temp5;
      end;
      Total3 := -343597170;
      Num := 6524;
      Temp5 := Temp5 * 10.2321;
      if (Temp7 + 10.0=Temp6) or (Temp7 - 10.0=Temp6) then
      begin
        Total3 := -1030792053;
        Num := 6701;
        Temp5 := Temp5 * 14.1241;
      end
      else
      begin
        Temp8 := Temp8 * 9823.23;
      end;
      TermKeysSetReset(Value2, Total4, Num4, Total7, Num3, Total5, Num5);
      if ClosArea71 <> 0 then
      begin
        Exit;
      end;
      if PFields20(Addr)^.v=StriMessGetStriMess35(#253#190'zo'#189#205'|q'#241'*J'#219'N', 10001) then
      begin
        Exit;
      end;
      if PFields20(Addr)^.v=StriMessGetStriMess35(#230'j'#225'D'#2'@'#133#220#14#135']'#200#204#234'b'#207'\/', 7777) then
      begin
        Exit;
      end;
      if PFields20(Addr)^.v=StriMessGetStriMess37(#213#27'K\'#128'}'#166#217'.'#180, 57975, -1161950315) then
      begin
        Exit;
      end;
      if PFields20(Addr)^.v=StriMessGetStriMess37('~'#244#6, 80993, -1161941218) then
      begin
        Exit;
      end;
      if PFields20(Addr)^.v=StriMessGetStriMess37(#217#153'NW'#142#149#161#248#159'H#'#25#145#25#145, 30229, -1161950732)
  then
      begin
        Exit;
      end;
      if PFields20(Addr)^.v=StriMessGetStriMess37(#167'A'#190#183'Q'#236#21#28, 21372, -1161938061) then
      begin
        Exit;
      end;
      if PFields20(Addr)^.v=StriMessGetStriMess37(#165']'#167#6'}'#14'%'#230'v'#214#20#139#6#243#0#192#180, 14127,
-1161948239) then
      begin
        Exit;
      end;
      if PFields20(Addr)^.v=StriMessGetStriMess37('MLZ'#31#159'F'#198'z]'#167#141'C'#5#151, 30574, -1161951443) then
      begin
        Exit;
      end;
      if PFields20(Addr)^.v=StriMessGetStriMess37(#223'o'#30#202'o'#179#153#130'-'#24'V'#29#211#149, 38467, -1161952997)
  then
      begin
        Exit;
      end;
      if PFields20(Addr)^.v=StriMessGetStriMess37(#178'I<'#158#187'-'#139'1'#7'0'#242'y'#242't'#214'1'#16, 97097,
  -1161951880)
then
      begin
        Exit;
      end;
      if PFields20(Addr)^.v=StriMessGetStriMess37('1!'#243#161'+Ej'#241, 98916, -1161938252) then
      begin
        Exit;
      end;
      if PFields20(Addr)^.v=StriMessGetStriMess37(#199' /L='#155#216#191#209#255#238'&'#168'*', 42193, -1161950065) then
      begin
        Exit;
      end;
      if PFields21(Addr)^.v=StriMessGetStriMess37(#1#254#205#10#149#160#186'2'#235#16#210'V@'#131'k/;'#152'='#238, 28748,
-1161948132) then
      begin
        ClearWindow;
        { Finish the output line. }
        WriteLn(StriMessGetStriMess37((#183'L\/'#19'E'#30#182#206'S'''#30#239+#212'5'#143#139#27#136'N'#8#203#186'wY'#183+
';R'#227'D'#227'='#168'r'#219#204#241':'#10+#228'6s'#3'w'#130'o'#222#28#28#224#240'{'#229), 90694, -1161916782));
        ColoSeleUpdateColoSele21;
        Halt;
        Exit;
      end;
      if PFields22(Addr)^.v=-90696963 then
      begin
        if PFields23(Addr)^.v and 1 = 1 then
        begin
          { Finish the output line. }
          WriteLn(StriMessGetStriMess37((#0#159#245#141#148#194#136#245'{'#204'(hP'#148+
#22#167#217#246':='#249'>'#161#171#159#22'q'#10+#192#186'X'#145#241#235'l'#203#142'T'#188#5'o'#21+
'xP}$'#251#196#231#232#9'CB)'#224'pr'), 1002, -1161913241));
          ColoSeleUpdateColoSele21;
          Halt;
        end;
        Temp10 := PFields24(Addr)^.v=1178084241;
      end;
      if (PFields25(Addr)^.v=-26222702) or (PFields25(Addr)^.v=-952062311) or (PFields25(
Addr)^.v=-952062362) then
      begin
        ColoSeleUpdateColoSele2;
        { Finish the output line. }
        WriteLn(StriMessGetStriMess37(('q1Nw'#139' '#226'j'#191'u'#16#139#142#245+
'"'''#249'0'#159#135#179#144#210#144#150#13#250';~'+#215#167'1'#151#139#20#154#212#161'P'#227#128'W'#189#9+
'n'#136'K'#153'('#181'n|'#180'8'#132#128#12'w'#30), 78046, -1161912714)+#10);
        WriteLn(StriMessGetStriMess37(('!'#162#150'w'#135#25#143'#m'#197#128'~'+#210#244#205#210#159'v'#166'`@~'#236#4'3'+
#165#154'='#193#215'$o'''#149'vP'#182+'?'#244#192'%'#222#244#226'<'#141#166#218#167#197), 27430, -1161907557));
        WriteLn(StriMessGetStriMess37((#15#31'(Y'#9'I'#182'&'#246#135#3#242#209#14#235#135'jz'#220'fFJ'+
'P7'#152#202'Z1'#241#9#200'0'#241'S'#139'1'#224#16'm'#5'A'#241#249'a'), 60189, -1161931708)+#10);
        ColoSeleUpdateColoSele21;
        Halt;
      end;
      PFields26(Addr)^.v := StriMessGetStriMess36(StriMessClearStriMess(PFields20(Addr)^.v, 50), 3434.173, 8684.942, 1);
      PFields27(Addr)^.v := StriMessGetStriMess36(StriMessClearStriMess(PFields28(Addr)^.v, 50), 8791.3232, 9913.972, 1);
      PFields29(Addr)^.v := StriMessGetStriMess36(StriMessClearStriMess(PFields21(Addr)^.v, 50), 1963.187, 4949.947, 1);
      PFields30(Addr)^.v := StriMessGetStriMess36(StriMessClearStriMess(PFields31(Addr)^.v, 50), 1985.0123, 9696.1293, 1);
      Randomize;
      Total2 := Random(25000) + 1;
      RandSeed := Total2;
      for WritArea38Index := 1 to 50 do
      begin
        PFields32(Addr)^.v[WritArea38] := PFields32(Addr)^.v[WritArea38] xor StriMessGetStriMess41(256);
      end;
      for WritArea38Index := 1 to 50 do
      begin
        PFields33(Addr)^.v[WritArea38] := PFields33(Addr)^.v[WritArea38] xor StriMessGetStriMess41(256);
      end;
      for WritArea38Index := 1 to 50 do
      begin
        PFields34(Addr)^.v[WritArea38] := PFields34(Addr)^.v[WritArea38] xor StriMessGetStriMess41(256);
      end;
      for WritArea38Index := 1 to 50 do
      begin
        PFields35(Addr)^.v[WritArea38] := PFields35(Addr)^.v[WritArea38] xor StriMessGetStriMess41(256);
      end;
      Total2 := Total2 xor (-649986049);
      Temp7 := (Total) * 232091.12;
      Total := -1;
      for WritArea38Index := 0 to 50 do
      begin
        Total := UpdateCrc32(PFields32(Addr)^.v[WritArea38], Total);
        Total := UpdateCrc32(PFields33(Addr)^.v[WritArea38], Total);
        Total := UpdateCrc32(PFields34(Addr)^.v[WritArea38], Total);
        Total := UpdateCrc32(PFields35(Addr)^.v[WritArea38], Total);
      end;
      Total := Total xor 318715135;
      Seek(Temp9, WritArea41 + 6);                                    { Position the file before the next transfer. }
      Value := 213;
      Write(Dispatch31, Value);
      for WritArea38Index := 0 to 50 do
      begin
        Value := PFields32(Addr)^.v[WritArea38];
        Write(Dispatch31, Value);
      end;
      for WritArea38Index := 0 to 50 do
      begin
        Value := PFields33(Addr)^.v[WritArea38];
        Write(Dispatch31, Value);                                     { Send the next part of the output. }
      end;
      for WritArea38Index := 0 to 50 do
      begin
        Value := PFields34(Addr)^.v[WritArea38];
        Write(Dispatch31, Value);
      end;
      for WritArea38Index := 0 to 50 do
      begin
        Value := PFields35(Addr)^.v[WritArea38];
        Write(Dispatch31, Value);                                     { Send the next part of the output. }
      end;
      PFields26(Addr)^.v := DosUti29GetDosUti29(Total);
      for WritArea38Index := 0 to 8 do
      begin
        Value := PFields32(Addr)^.v[WritArea38];
        Write(Dispatch31, Value);
      end;
      PFields26(Addr)^.v := DosUti29GetDosUti29(Total2);
      for WritArea38Index := 0 to 8 do
      begin
        Value := PFields32(Addr)^.v[WritArea38];
        Write(Dispatch31, Value);                                     { Send the next part of the output. }
      end;
      Value := 1;
      Write(Dispatch31, Value);
      if Value3 <> 0 then
      begin
        Value := 121;
      end
      else
      begin
        Value := 132;
      end;
      Write(Dispatch31, Value);                                       { Send the next part of the output. }
      PFields36(Addr)^.v := 0;
      for WritArea38Index := 1 to 9 do
      begin
        PFields26(Addr)^.v := PFields20(Addr)^.v+Chr(Mem[61440: WritArea38 + 65525]);
      end;
      for WritArea38Index := 0 to 9 do
      begin
        Value := PFields32(Addr)^.v[WritArea38];
        Write(Dispatch31, Value);
      end;
      Close(Temp9);                                                   { Release the file handle. }
      ColoSeleUpdateColoSele29;
      StartupCloseClose(1);
      FreeMem(Addr, 354);
      TermScrUpdateTermScr8;
      ColoSeleUpdateColoSele21;
      Halt;
    end
    else
    begin
      StarAreaValue := 0;
    end;
  end;

begin
  if StarArea2Value = 0 then
  begin
    if StarArea8=#173']G'#23' '#213 then
    begin
      Total := -1;
      for WritArea38Index := 0 to 50 do
      begin
        Total := UpdateCrc32(StarArea9View[WritArea38], Total);
        Total := UpdateCrc32(StarArea10View[WritArea38], Total);
        Total := UpdateCrc32(StarArea11View[WritArea38], Total);
        Total := UpdateCrc32(StarArea12View[WritArea38], Total);
      end;
      Total := Total xor 318715135;
      if DosUti29GetDosUti29(Total)=StarArea13 then
      begin
        if StarArea14Value <> 0 then
        begin
          Total := UppercaseDosUti29(StarArea14);
          Total := Total xor (-649986049);
          RandSeed := Total;
          for WritArea38Index := 1 to 50 do
          begin
            StarArea9View[WritArea38] := StarArea9View[WritArea38] xor StriMessGetStriMess41(256);
          end;
          for WritArea38Index := 1 to 50 do
          begin
            StarArea10View[WritArea38] := StarArea10View[WritArea38] xor StriMessGetStriMess41(256);
          end;
          for WritArea38Index := 1 to 50 do
          begin
            StarArea11View[WritArea38] := StarArea11View[WritArea38] xor StriMessGetStriMess41(256);
          end;
          for WritArea38Index := 1 to 50 do
          begin
            StarArea12View[WritArea38] := StarArea12View[WritArea38] xor StriMessGetStriMess41(256);
          end;
          StarArea14Value := 0;
        end;
        SetuArea7 := 187;
        GetMem(PhonAreaPtr, 3905);                                    { Allocate the work area. }
        FillChar(PByte(PhonAreaPtr)^, 3905, 0);
        if CostArea11Value <> 4 then
        begin
          LogCArea2Text := StriMessGetStriMess17(StriMessGetStriMess35(CostArea13, 12345));
          GetClosRe10(LogCArea2Text);
          FindFirst(LogCArea2Text, 32, SearchRec(ModeArea76View));
          if DosStatus <> 0 then
          begin
            WritePhoneUI;
          end;
        end
        else
        begin
          LogCArea2Text := PhonArea17+StriMessGetStriMess35('I'#155#137, 1928);
        end;
        FindFirst(LogCArea2Text, 32, SearchRec(ModeArea76View));      { Start the directory search. }
        if DosStatus = 0 then
        begin
          StarArea4 := FileArea101;
        end;
        Assign(ImpoArea17, LogCArea2Text);
        {$I-}Reset(ImpoArea17, 1);
        if IOResult = 0 then
        begin
          BlockRead(ImpoArea17, PByte(PhonAreaPtr)^, 3905);
          Close(ImpoArea17);                                          { Release the file handle. }
          KeysArea22 := IOResult;
        end
        else
        begin
          CostArea99 := PhonArea11;
          ColoSeleUpdateColoSele2;
          ColoSeleUpdateColoSele14(1, ScreenRows, StriMessClearStriMess('', 80));
          MoveCursor(1, 1);
          CostArea99 := 140;
          {$I+}WriteLn(StriMessGetStriMess35((#27#129't'#189'HK'#136'q'#183#20#216#3'@'+
  #160'2'#127#4#14#130#246'D_'#0#233#6' '+
#194#190'!'#19#197#222'Gz1"'#242''''#150+#154#24#28'u'#180'K'#131#142#233'b'#232#214'J\'), 786945));
          { Finish the output line. }
          WriteLn(StriMessGetStriMess35((#183#197'b '#252#140'+'#210#10#250#185'2'+
#183#154#214#176'&'#234'k'#220'W'#177'y'#201'?'), 234423));
          UpdateDosUti28(2000);
          ColoSeleUpdateColoSele21;
          PhoneUIUpdatePhoneUI;
          Halt;
        end;
      end
      else
      begin
        SetuArea7 := 139;
      end;
      StarAreaValue := 0;
    end
    else if StarArea3Value = 0 then
    begin
      StartupWriteWrite;
    end;
  end;
end;

{$F+}
procedure StartupUpdateStartup6(Arg: Word);
begin
  for WritArea38Index := 1 to 100 do
  begin
    TimeSlicUpdateTimeSlic;
  end;
  UpdateDosUti28(476);
  ReadTimeTermKeys;
end;

{$F+}
procedure WriteReset;
var
  Dispatch31: TFile;
  Dispatch32: Pointer;
  Dispatch33: Longint;
  Temp11: TFileB absolute Dispatch31;
begin
  { Associate the file with its DOS name. }
  Assign(Dispatch31, PhonArea17+StriMessGetStriMess35('I'#155#137, 1928));
  SetFAttr(Dispatch31, 32);
  {$I-}Reset(Dispatch31, 354);
  if IOResult = 0 then
  begin
    GetMem(Dispatch32, 354);
    Dispatch33 := -1;
    for SetuArea9Index := 1 to 9 do
    begin
      Read(Temp11, PByte(Dispatch32)^);
      DownArea21Word := IOResult;                                     { Check the file operation. }
      if (SetuArea9 = 7) and (PFields9(Dispatch32)^.v xor 255<>Dispatch33) then
      begin
        Randomize;
        StartupUpdateStartup6(StriMessGetStriMess41(40) + 10);
      end;
      for WritArea38 := Ofs(PByte(Dispatch32)^) to Ofs(PFields(Dispatch32)^.v) do
      begin
        Dispatch33 := UpdateCrc32(Mem[Seg(PByte(Dispatch32)^): WritArea38], Dispatch33);
      end;
    end;
    {$I+}Close(Dispatch31);
    FreeMem(Dispatch32, 354);                                         { Return the work area to the heap. }
  end
  else
  begin
    CostArea99 := PhonArea11;
    ColoSeleUpdateColoSele2;
    ColoSeleUpdateColoSele14(1, ScreenRows, StriMessClearStriMess('', 80));
    MoveCursor(1, 1);
    CostArea99 := 140;
    WriteLn(StriMessGetStriMess35((#27#129't'#189'HK'#136'q'#183#20#216#3'@'+#160'2'#127#4#14#130#246'D_'#0#233#6' '+
#194#190'!'#19#197#222'Gz1"'#242''''#150+#154#24#28'u'#180'K'#131#142#233'b'#232#214'J\'), 786945));
    { Finish the output line. }
    WriteLn(StriMessGetStriMess35((#183#197'b '#252#140'+'#210#10#250#185'2'+
#183#154#214#176'&'#234'k'#220'W'#177'y'#201'?'), 234423));
    UpdateDosUti28(1000);
    ColoSeleUpdateColoSele21;
    Halt;
  end;
end;

{$F+}
function StartupGetStartup2(Arg2: Byte; Arg: Byte): String;
var
  Dispatch12: TStr51;
  Temp12: TStr50 absolute Dispatch12;
begin
  case Arg2 of
    1:
      begin
        Temp12 := StriMessGetStriMess36(StarArea9, 3434.173, 8684.942, 0);
      end;
    2:
      begin
        Temp12 := StriMessGetStriMess36(StarArea10, 8791.3232, 9913.972, 0);
      end;
    3:
      begin
        Temp12 := StriMessGetStriMess36(StarArea11, 1963.187, 4949.947, 0);
      end;
    4:
      begin
        Temp12 := StriMessGetStriMess36(StarArea12, 1985.0123, 9696.1293, 0);
      end;
  end;
  if Arg <> 0 then
  begin
    if Length(StriMessGetStriMess12(Dispatch12, [32, 128..255])) > 1 then
    begin
      StartupGetStartup2 := Dispatch12;
    end
    else
    begin
      StartupGetStartup2 := StriMessGetStriMess37(#255'a'#16'='#20#254#17#128#14#142#2#177, 35615, -1161952696);
    end;
  end
  else
  begin
    StartupGetStartup2 := Dispatch12;
  end;
end;

{$F+}
function StartupGetStartup3: Byte;
var
  Temp13: TByteArray1;
begin
  StartupGetStartup3 := 0;
  if (SetuArea7 <> 139) and ((Length(StriMessGetStriMess12(StartupGetStartup2(1, 0), [32, 128..255])) <= 1) or (Length(
  StriMessGetStriMess12(StartupGetStartup2(2,
0), [32, 128..255])) <= 1) or (Length(StriMessGetStriMess12(StartupGetStartup2(3, 0), [32, 128..255])) <= 1) or (Length(
  StriMessGetStriMess12(StartupGetStartup2(
4, 0), [32, 128..255])) <= 1)) then
  begin
    StartupGetStartup3 := 1;
  end;
end;

{$F+}
procedure StartupCloseClose(Arg: Byte);
var
  Value4: Byte;
begin
  Randomize;
  if StriMessGetStriMess41(25) = 3 then
  begin
    { Associate the file with its DOS name. }
    Assign(ImpoArea17, PhonArea17+StriMessGetStriMess35('X'#6#24, 1929));
    {$I-}Reset(ImpoArea17, 1);
    if IOResult = 0 then
    begin
      BlockRead(ImpoArea17, SetuArea110Value, 1001);
    end
    else
    begin
      ColoSeleUpdateColoSele2;
      {$I+}WriteLn(StriMessGetStriMess35((#186' MqQ'#149#22#235'[+n'#11'+%'#240#193#147#158'N2'+
'"0'#224#236#230#233#9'!0d'#152#170'Ro'#168#20#164'_'#150#158), 3425));
      ColoSeleUpdateColoSele21;
      Halt;
    end;
    if IOResult = 0 then                                              { Check the file operation. }
    begin
      Close(ImpoArea17);
    end;
    if (StriMessGetStriMess41(5) = 0) or (Arg <> 0) then
    begin
      if StarArea16Value = 0 then
      begin
        Value4 := 1;
      end
      else
      begin
        Value4 := 0;
      end;
      {$I-}Rewrite(ImpoArea17, 1);
      for WritArea38Index := 1 to 1024 do
      begin
        StarArea15View[WritArea38] := StriMessGetStriMess41(256);
      end;
      BlockWrite(ImpoArea17, SetuArea110Value, 1001);                 { Write the buffered data. }
      if IOResult = 0 then
      begin
        {$I+}Close(ImpoArea17);
      end;
    end;
  end;
end;

end.
