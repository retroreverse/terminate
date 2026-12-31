{ String and conversion library. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit StrUtil;
interface
uses Imports;
procedure StrUtilCopyText(var Arg2: openstring; Arg3: string; Arg: byte);
function StrUtilGetStrUtil42(Arg: string): string;
function NumberField(Number: longint; Width: byte): string;
function LongStr(Number: longint): string;
function ZeroPad(Number: longint; Width: byte): string;
function FormatStrUtil(Arg: pointer): string;
function LeadingNumber(S: string): longint;
function StrUtilGetStrUtil43(Arg: string): byte;
function StrUtilGetStrUtil44(Arg: string): real;
function FormatReal(Arg4: longint; Arg5: word; Arg3: byte; Arg: byte): string;
function CentreText(S: string; Centre: byte): string;
function GetStrUtil6(Arg3: string; Arg: byte): string;
function StrUtilCopyText3(Arg3: longint; Arg: byte): string;
function TrimChars(Arg5: string; Arg: TCharSet): string;
function ReplaceChars(Arg4: string; Arg3: TCharSet; Arg: byte): string;
function StrUtilGetStrUtil45(Arg2: string; Arg5: TCharSet; Arg: TStr1): string;
function GetStrUtil8(Arg5: TCharSet; Arg: string): boolean;
function TrimLeft(S: string): string;
function TrimRight(S: string): string;
function StrUtilGetStrUtil46(Arg5: string; Arg: TCharSet): string;
function StrUtilGetStrUtil47(Arg5: string; Arg: TCharSet): string;
function RepeatChar(Code: byte; Width: byte): string;
function PadRight(S: string; Width: byte): string;
function StrUtilCopyData(Arg3: string; Arg: byte): string;
function StrUtilGetStrUtil48(Arg3: string; Arg: byte): string;
function StrUtilGetStrUtil49(Arg3: string; Arg: byte): string;
function StrUtilGetStrUtil50(Arg3: string; Arg: byte): string;
function AddBackslash(Path: string): string;
function StripBackslash(Path: string): string;
function GetStrUtil11(Arg: word): string;
function StrUtilGetStrUtil51(Arg: string): byte;
function OnOff(Enabled: boolean): string;
function YesNo(Enabled: boolean): string;
function WordAt(S: string; Which: byte): TStr80;
function SkipWord(S: string; Which: byte): string;
function StrUtilGetStrUtil52(Arg3: string; Arg: byte): string;
function StrUtilCopyText5(Arg3: string; Arg: byte): string;
function StrUtilCopyText6(Arg3: string; Arg: integer): string;
function GetStrUtil12(Arg5: string; Arg: string): byte;
function GetStrUtil13(Arg5: string; Arg: pointer): string;
function StrUtilGetStrUtil53(Arg6: string; Arg2: real; Arg3: real; Arg: byte): string;
function GetStrUtil14(Arg2: string; Arg5: longint; Arg: longint): string;
function ExpandEnv(S: string): string;
function StrUtilCopyText7(Arg: string): string;
function GetStrUtil15(Arg: string): string;
function RunStrUtil(Arg: word): word;
function RunStrUtil2(Arg5: string; Arg: string): boolean;
function StrUtilDeleteText4(Arg: longint): string;
procedure StrUtilCopyData2(Arg2: longint; var Arg5; var Arg);
function GetStrUtil16(Arg: byte): byte;
function StrUtilGetStrUtil54(Arg5: string; Arg: string): string;
function StrUtilGetStrUtil55(Arg2: longint; Arg4: word; Arg3: longint; Arg: word): real;
function StrUtilGetStrUtil56(Arg4: real; Arg: real): real;
implementation

{ Update Arg2. }
procedure StrUtilCopyText(var Arg2: openstring; Arg3: string; Arg: byte);

begin
  Arg2 := copy(Arg3, 1, Arg);                                         { Extract the required part of the string. }
end;


{ Update Arg, Temp, ArgView2.f. }
function StrUtilGetStrUtil42(Arg: string): string;
var
  Temp: integer;
  ArgView: byte absolute Arg;
  ArgView2: TFields absolute Arg;
  ArgView3: TCharArray256 absolute Arg;

begin
  Arg := UpdateApmiApmo3(Arg);
  for Temp := 1 to ArgView do begin
    if Temp=1 then begin
      ArgView2.f := UpdateApmiApmo2(ord(ArgView2.f));
    end else if ArgView3[Temp-1]=' ' then begin
      ArgView3[Temp] := UpdateApmiApmo2(ord(ArgView3[Temp]));
    end else if (ArgView3[Temp-1] in [#32..'@']) and (ArgView3[Temp-1]<>#39) then begin
      ArgView3[Temp] := UpdateApmiApmo2(ord(ArgView3[Temp]));
    end;
  end;
  StrUtilGetStrUtil42 := Arg;
end;


{ Mark overflow with a question mark. }
function NumberField(Number: longint; Width: byte): string;
var
  Temp2: TByteArray1;  { temp2 }
  Num: TStr20;
  Value: byte absolute Num;

begin
  str(Number: Width, Num);
  if Value>Width then begin
    Num := '?'+copy(Num, Value-Width+1+1, Value);
  end;
  NumberField := Num;
end;


{ Convert the number to decimal without leading blanks. }
function LongStr(Number: longint): string;
var
  Temp3: TStr11;  { argument to str }

begin
  str(Number, Temp3);
  LongStr := Temp3;
end;


{ Fill the field with leading zeroes. }
function ZeroPad(Number: longint; Width: byte): string;
var
  Temp3: TStr11;  { argument to str }
  Value2: byte absolute Temp3;

begin
  str(Number, Temp3);
  while Value2<Width do begin
    Temp3 := '0'+Temp3;
  end;
  if Value2>Width then begin
    Temp3 := '?'+copy(Temp3, Value2-Width+1+1, 10);                   { Extract the required part of the string. }
  end;
  ZeroPad := Temp3;
end;


{ Compute the result using LongStr. }
function FormatStrUtil(Arg: pointer): string;

begin
  if Arg=nil then begin
    FormatStrUtil := '';
  end else begin
    FormatStrUtil := LongStr(longint(Arg));
  end;
end;


{ Call delete and compute the return value. }
function LeadingNumber(S: string): longint;
var
  Temp4: word;  { argument to val }
  Total: longint;  { argument to val }
  Temp5: real;  { argument to val }
  ArgView: byte absolute S;
  Num2: word absolute Total;
  ArgView3: TByteArray256 absolute S;

begin
  if ArgView=0 then begin
    LeadingNumber := 0;
  end else begin
    Total := 1;
    while ArgView3[Num2] in [45, 48..57] do begin
      inc(Total, 1);
    end;
    delete(S, Num2, 255);                                             { Remove characters from the string. }
    if ArgView=0 then begin
      LeadingNumber := 0;
    end else begin
      val(S, Total, Temp4);
      if Temp4=0 then begin
        LeadingNumber := Total;
      end else begin
        val(S, Temp5, Temp4);
        if (Temp4=0) and (Temp5<2147483647.0) then begin
          LeadingNumber := trunc(Temp5);
        end else begin
          LeadingNumber := 0;
        end;
      end;
    end;
  end;
end;


{ Set the result to 0 or ArgView2.f. }
function StrUtilGetStrUtil43(Arg: string): byte;
var
  ArgView: byte absolute Arg;
  ArgView2: TFields2 absolute Arg;

begin
  if ArgView=0 then begin
    StrUtilGetStrUtil43 := 0;
  end else begin
    StrUtilGetStrUtil43 := ArgView2.f;
  end;
end;


{ Call insert and delete and compute the return value. }
function StrUtilGetStrUtil44(Arg: string): real;
var
  Num3: word;
  Temp6: real;  { argument to val }
  ArgView: byte absolute Arg;
  ArgView2: TByteArray256 absolute Arg;

begin
  if ArgView=0 then begin
    StrUtilGetStrUtil44 := 0.0;
  end else begin
    if copy(Arg, 1, 1)='.' then begin                                 { Extract the required part of the string. }
      Arg := '0'+Arg;
    end;
    if (copy(Arg, 1, 1)='-') and (copy(Arg, 2, 1)='.') then begin
      insert('0', Arg, 2);
    end;
    if ArgView2[ArgView]=46 then begin
      delete(Arg, ArgView, 1);
    end;
    val(Arg, Temp6, Num3);
    if Num3=0 then begin
      StrUtilGetStrUtil44 := Temp6;
    end else begin
      StrUtilGetStrUtil44 := 0.0;
    end;
  end;
end;


{ Set the result to Num. }
function FormatReal(Arg4: longint; Arg5: word; Arg3: byte; Arg: byte): string;
var
  Temp2: TByteArray1;  { temp2 }
  Num: TStr20;
  ArgView4: real absolute Arg5;
  Value3: byte absolute Num;

begin
  str(ArgView4: Arg3: Arg, Num);                                      { Convert the number to text. }
  if Value3>Arg3 then begin
    Num := '?'+copy(Num, Value3-Arg3+1+1, Value3);
  end;
  FormatReal := Num;
end;


{ Return S. }
function CentreText(S: string; Centre: byte): string;
var
  Value4: byte;
  ArgView5: byte absolute S;

begin
  Value4 := word(ArgView5)+(word(Centre)-round(word(ArgView5)/2.0)-1);
  while ArgView5<Value4 do begin
    S := ' '+S;
  end;
  CentreText := S;
end;


{ Return Arg3. }
function GetStrUtil6(Arg3: string; Arg: byte): string;
var
  ArgView5: byte absolute Arg3;

begin
  while ArgView5<Arg do begin
    Arg3 := ' '+Arg3;
  end;
  GetStrUtil6 := Arg3;
end;


{ Return GetStrUtil6(Num, Arg). }
function StrUtilCopyText3(Arg3: longint; Arg: byte): string;
var
  Temp2: TByteArray1;  { temp2 }
  Num: TStr20;
  Value: byte absolute Num;

begin
  Num := NumberField(Arg3, 11);
  while pos(' ', Num)<>0 do begin                                     { Locate the text in the string. }
    delete(Num, pos(' ', Num), 1);
  end;
  if Value>3 then begin
    insert(StrUArea, Num, Value-1-1);
  end;
  if Value>7 then begin
    insert(StrUArea, Num, Value-6);
  end;
  if Value>11 then begin
    insert(StrUArea, Num, Value-10);                                  { Insert the text at the requested position. }
  end;
  if Value>15 then begin
    insert(StrUArea, Num, Value-14);
  end;
  if Value>Arg then begin
    Num := '?'+copy(Num, Value-Arg+1+1, Value);
  end;
  StrUtilCopyText3 := GetStrUtil6(Num, Arg);
end;


{ Call delete and compute the return value. }
function TrimChars(Arg5: string; Arg: TCharSet): string;
var
  Value5: byte;
  ArgView4: byte absolute Arg5;
  ArgView6: TByteArray256 absolute Arg5;

begin
  Value5 := ArgView4;
  while Value5>0 do begin
    if ArgView6[Value5] in Arg then begin
      delete(Arg5, Value5, 1);                                        { Remove characters from the string. }
    end;
    dec(Value5);
  end;
  TrimChars := Arg5;
end;


{ Return Arg4. }
function ReplaceChars(Arg4: string; Arg3: TCharSet; Arg: byte): string;
var
  Value5: byte;
  ArgView7: byte absolute Arg4;
  ArgView8: TByteArray256 absolute Arg4;

begin
  for Value5 := 1 to ArgView7 do begin
    if ArgView8[Value5] in Arg3 then begin
      ArgView8[Value5] := Arg;
    end;
  end;
  ReplaceChars := Arg4;
end;


{ Call insert and compute the return value. }
function StrUtilGetStrUtil45(Arg2: string; Arg5: TCharSet; Arg: TStr1): string;
var
  Value6: byte;
  ArgView9: byte absolute Arg2;
  ArgView10: TByteArray256 absolute Arg2;

begin
  for Value6 := ArgView9 downto 1 do begin
    if ArgView10[Value6] in Arg5 then begin
      insert(Arg, Arg2, Value6);                                      { Insert the text at the requested position. }
    end;
  end;
  StrUtilGetStrUtil45 := Arg2;
end;


{ Set the result to false or true. }
function GetStrUtil8(Arg5: TCharSet; Arg: string): boolean;
var
  Value6: byte;
  ArgView: byte absolute Arg;
  ArgView2: TByteArray256 absolute Arg;

begin
  GetStrUtil8 := false;
  for Value6 := 1 to ArgView do begin
    if ArgView2[Value6] in Arg5 then begin
      GetStrUtil8 := true;
      exit;
    end;
  end;
end;


{ Remove leading spaces. }
function TrimLeft(S: string): string;
var
  ArgView: byte absolute S;
  ArgView2: TFields2 absolute S;

begin
  while (ArgView>0) and (ArgView2.f=32) do begin
    delete(S, 1, 1);
  end;
  TrimLeft := S;
end;


{ Remove trailing spaces. }
function TrimRight(S: string): string;
var
  ArgView: byte absolute S;
  ArgView2: TByteArray256 absolute S;

begin
  while ArgView2[ArgView]=32 do begin
    ArgView := ArgView-1;
  end;
  TrimRight := S;
end;


{ Call delete and compute the return value. }
function StrUtilGetStrUtil46(Arg5: string; Arg: TCharSet): string;
var
  ArgView4: byte absolute Arg5;
  ArgView6: TFields2 absolute Arg5;

begin
  while (ArgView4>0) and (ArgView6.f in Arg) do begin
    delete(Arg5, 1, 1);                                               { Remove characters from the string. }
  end;
  StrUtilGetStrUtil46 := Arg5;
end;


{ Return Arg5. }
function StrUtilGetStrUtil47(Arg5: string; Arg: TCharSet): string;
var
  ArgView4: byte absolute Arg5;
  ArgView6: TByteArray256 absolute Arg5;

begin
  while ArgView6[ArgView4] in Arg do begin
    ArgView4 := ArgView4-1;
  end;
  StrUtilGetStrUtil47 := Arg5;
end;


{ Build a row of up to 132 characters. }
function RepeatChar(Code: byte; Width: byte): string;
var
  Temp7: string;  { temp7 }
  Temp8: TFields2 absolute Temp7;
  Value7: byte absolute Temp7;

begin
  if Width>132 then begin
    Width := 132;
  end;
  fillchar(Temp8.f, Width, Code);                                     { Initialise the work area. }
  Value7 := Width;
  RepeatChar := Temp7;
end;


{ Copy data from ArgView11.f to Temp10.f. }
function PadRight(S: string; Width: byte): string;
var
  Temp9: string;  { temp9 }
  ArgView5: byte absolute S;
  Value8: byte absolute Temp9;
  ArgView11: TFields2 absolute S;
  Temp10: TFields2 absolute Temp9;
  Temp11: TByteArray256 absolute Temp9;

begin
  if ArgView5>=Width then begin
    PadRight := S;
  end else begin
    Value8 := Width;
    move(ArgView11.f, Temp10.f, ArgView5);                            { Copy the data to the destination. }
    if ArgView5<255 then begin
      fillchar(Temp11[byte(succ(ArgView5))], Width-ArgView5, 32);
    end;
    PadRight := Temp9;
  end;
end;


{ Fill the buffer at Temp11.f. }
function StrUtilCopyData(Arg3: string; Arg: byte): string;
var
  Temp9: string;  { temp9 }
  ArgView5: byte absolute Arg3;
  Value8: byte absolute Temp9;
  ArgView11: TFields2 absolute Arg3;
  Temp10: TByteArray256 absolute Temp9;
  Temp11: TFields2 absolute Temp9;

begin
  if ArgView5>=Arg then begin
    StrUtilCopyData := Arg3;
  end else if ArgView5<255 then begin
    Value8 := Arg;
    move(ArgView11.f, Temp10[Arg+1-ArgView5], ArgView5);              { Copy the data to the destination. }
    fillchar(Temp11.f, Arg-ArgView5, 32);
    StrUtilCopyData := Temp9;
  end;
end;


{ Return Arg3. }
function StrUtilGetStrUtil48(Arg3: string; Arg: byte): string;
var
  Value4: byte;

begin
  for Value4 := 1 to Arg do begin
    Arg3 := Arg3+' ';
  end;
  StrUtilGetStrUtil48 := Arg3;
end;


{ Return Arg3. }
function StrUtilGetStrUtil49(Arg3: string; Arg: byte): string;
var
  Value4: byte;

begin
  for Value4 := 1 to Arg do begin
    Arg3 := ' '+Arg3;
  end;
  StrUtilGetStrUtil49 := Arg3;
end;


{ Call delete and compute the return value. }
function StrUtilGetStrUtil50(Arg3: string; Arg: byte): string;
var
  ArgView5: byte absolute Arg3;

begin
  if ArgView5<=Arg then begin
    StrUtilGetStrUtil50 := Arg3;
  end else begin
    delete(Arg3, Arg, 255);                                           { Remove characters from the string. }
    StrUtilGetStrUtil50 := Arg3+DgroArea283;
  end;
end;


{ Update Path. }
function AddBackslash(Path: string): string;
var
  ArgView: byte absolute Path;
  ArgView2: TByteArray256 absolute Path;

begin
  Path := TrimChars(Path, [32]);
  if (ArgView2[ArgView]<>92) and ((ArgView2[ArgView]<>58) and (ArgView<>0)) then begin
    Path := Path+'\';
  end;
  AddBackslash := Path;
end;


{ Keep the slash on a root directory. }
function StripBackslash(Path: string): string;
var
  ArgView: byte absolute Path;
  ArgView2: TByteArray256 absolute Path;
  ArgView3: TFields3 absolute Path;
  ArgView12: TFields4 absolute Path;

begin
  if (ArgView<>0) and ((ArgView2[ArgView]=92) and ((ArgView<>3) or ((ArgView3.f<>58) or (ArgView12.f<>92)))) then begin
    ArgView := ArgView-1;
  end;
  StripBackslash := Path;
end;


{ Update Temp12, Idx, Temp13. }
function GetStrUtil11(Arg: word): string;
var
  Temp2: TByteArray1;  { temp2 }
  Temp12: TStr16;  { RepeatChar result }
  Idx: word;
  Num: word;
  Temp13: TByteArray17 absolute Temp12;

begin
  if Arg<256 then begin
    Temp12 := '00000000';
    for Idx := 0 to 7 do begin
      Num := 1 shl Idx;
      if Arg and Num=Num then begin
        Temp13[8-Idx] := 49;
      end;
    end;
  end else begin
    Temp12 := RepeatChar(48, 16);
    for Idx := 0 to 15 do begin
      Num := 1 shl Idx;
      if Arg and Num=Num then begin
        Temp13[16-Idx] := 49;
      end;
    end;
  end;
  GetStrUtil11 := Temp12;
end;


{ Set the result to 0 or ArgView2.f. }
function StrUtilGetStrUtil51(Arg: string): byte;
var
  ArgView: byte absolute Arg;
  ArgView2: TFields2 absolute Arg;

begin
  if ArgView=0 then begin
    StrUtilGetStrUtil51 := 0;
  end else begin
    StrUtilGetStrUtil51 := ArgView2.f;
  end;
end;


{ Test ArgView<>0 before continuing. }
function OnOff(Enabled: boolean): string;
var
  ArgView: byte absolute Enabled;

begin
  if ArgView<>0 then begin
    OnOff := 'On ';
  end else begin
    OnOff := 'Off';
  end;
end;


{ Test ArgView<>0 before continuing. }
function YesNo(Enabled: boolean): string;
var
  ArgView: byte absolute Enabled;

begin
  if ArgView<>0 then begin
    YesNo := 'Yes';
  end else begin
    YesNo := 'No ';
  end;
end;


{ Skip white space between command arguments. }
function WordAt(S: string; Which: byte): TStr80;
var
  Value4: byte;
  Temp: byte;  { argument to copy }
  Value9: TByteArray1;
  Temp14: TStr80;  { copy result }
  Value10: byte absolute Temp14;
  ArgView13: TByteArray256 absolute S;
  ArgView11: byte absolute S;

begin
  Value10 := 0;
  Value4 := 1;
  Temp := 1;
  while Which>0 do begin
    while (ArgView13[Value4]=32) or (ArgView13[Value4]=9) do begin
      inc(Value4);
    end;
    Temp := Value4;
    while (ArgView13[Temp]<>32) and ((Temp<=ArgView11) and (Temp<255)) do begin
      inc(Temp);
    end;
    Temp14 := copy(S, Value4, Temp-Value4);                           { Extract the required part of the string. }
    Value4 := Temp;
    dec(Which);
  end;
  WordAt := Temp14;
end;


{ Call delete and compute the return value. }
function SkipWord(S: string; Which: byte): string;
var
  Value4: byte;
  Temp: byte;  { temp }
  Value9: byte;
  ArgView5: TByteArray256 absolute S;
  ArgView13: byte absolute S;

begin
  Value4 := 1;
  Temp := 1;
  while Which>0 do begin
    while (ArgView5[Value4]=32) or (ArgView5[Value4]=9) do begin
      inc(Value4);
    end;
    Value9 := Value4;
    Temp := Value4;
    while (ArgView5[Temp]<>32) and ((Temp<=ArgView13) and (Temp<255)) do begin
      inc(Temp);
    end;
    Value4 := Temp;
    dec(Which);
  end;
  delete(S, Value9, Value4-Value9);                                   { Remove characters from the string. }
  SkipWord := S;
end;


{ Update Arg3, Temp, Arg. }
function StrUtilGetStrUtil52(Arg3: string; Arg: byte): string;
var
  Temp: word;  { temp }
  ArgView5: byte absolute Arg3;
  ArgView13: TByteArray256 absolute Arg3;
  Value11: byte absolute Temp;

begin
  StrUtilGetStrUtil52 := '';
  if (Arg>0) and (ArgView5<>0) then begin
    Arg3 := Arg3+',';
    Temp := 1;
    dec(Arg);
    while (Arg>0) and (ArgView5>Temp) do begin
      if ArgView13[Temp]=44 then begin
        dec(Arg);
      end;
      inc(Temp);
    end;
    Arg := Value11;
    while (ArgView13[Arg]<>44) and (Arg<ArgView5) do begin
      inc(Arg);
    end;
    StrUtilGetStrUtil52 := copy(Arg3, Temp, Arg-Temp);                { Extract the required part of the string. }
  end;
end;


{ Update Temp, Arg. }
function StrUtilCopyText5(Arg3: string; Arg: byte): string;
var
  Temp: word;  { temp }
  ArgView5: byte absolute Arg3;
  ArgView13: TByteArray256 absolute Arg3;
  Value11: byte absolute Temp;

begin
  StrUtilCopyText5 := '';
  if (Arg>0) and (ArgView5<>0) then begin
    Temp := 1;
    Arg := Arg shl 1-1;
    while (Arg>0) and (ArgView5>Temp) do begin
      if ArgView13[Temp]=34 then begin
        dec(Arg);
      end;
      inc(Temp);
    end;
    Arg := Value11;
    while (ArgView13[Arg]<>34) and (Arg<=ArgView5) do begin
      inc(Arg);
    end;
    StrUtilCopyText5 := copy(Arg3, Temp, Arg-Temp);                   { Extract the required part of the string. }
  end;
end;


{ Return TrimRight(copy(Arg3, Arg, 255)). }
function StrUtilCopyText6(Arg3: string; Arg: integer): string;
var
  ArgView5: TByteArray256 absolute Arg3;
  ArgView13: byte absolute Arg3;

begin
  while (ArgView5[Arg]=32) and (ArgView13>Arg) do begin
    inc(Arg);
  end;
  StrUtilCopyText6 := TrimRight(copy(Arg3, Arg, 255));                { Extract the required part of the string. }
end;


{ Update Temp15. }
function GetStrUtil12(Arg5: string; Arg: string): byte;
var
  Value12: byte;
  Temp15: byte;  { temp15 }
  Value13: byte;
  ArgView: byte absolute Arg;
  ArgView6: byte absolute Arg5;
  ArgView3: TByteArray256 absolute Arg;
  ArgView14: TByteArray256 absolute Arg5;

begin
  GetStrUtil12 := 0;
  Temp15 := ArgView-ArgView6+1;
  while Temp15>=1 do begin
    Value12 := 1;
    for Value13 := Temp15 to Temp15+ArgView6-1 do begin
      if ArgView3[Value13]<>ArgView14[Value13-Temp15+1] then begin
        Value12 := 0;
      end;
    end;
    if Value12<>0 then begin
      GetStrUtil12 := Temp15;
      exit;
    end;
    dec(Temp15);
  end;
end;


{ Return Arg5. }
function GetStrUtil13(Arg5: string; Arg: pointer): string;
var
  Value4: byte;
  ArgView: longint absolute Arg;
  ArgView6: byte absolute Arg5;
  ArgView15: TByteArray256 absolute Arg5;

begin
  StrUArea2 := ArgView;
  for Value4 := 1 to ArgView6 do begin
    ArgView15[Value4] := ArgView15[Value4] xor RunStrUtil(256);
  end;
  GetStrUtil13 := Arg5;
end;


{ Allocate storage for Temp16. }
function StrUtilGetStrUtil53(Arg6: string; Arg2: real; Arg3: real; Arg: byte): string;
var
  Temp16: pointer;  { argument to getmem }
  Value14: byte;
  Temp4: TByteArray1;  { temp4 }
  Temp17: string;  { PString result }
  Num4: word;
  Temp18: TByteArray256 absolute Temp17;
  ArgView16: byte absolute Arg6;

begin
  randomize;
  Num4 := random(4)+237;
  getmem(Temp16, Num4);                                               { Allocate the work area. }
  StrUArea2 := random(20000);
  for Value14 := 1 to 237 do begin
    Temp18[Value14] := random(256);
  end;
  Temp17 := Arg6;
  PString(Temp16)^ := Arg6;
  Arg6 := Temp17;
  if Arg<>0 then begin
    StrUArea2 := trunc(Arg2);
  end else begin
    StrUArea2 := round(Arg3);
  end;
  for Value14 := 1 to ArgView16 do begin
    PByteArray2(Temp16)^[Value14] := PByteArray2(Temp16)^[Value14] xor random(256);
  end;
  for Value14 := 1 to ArgView16 do begin
    PByteArray2(Temp16)^[Value14] := PByteArray2(Temp16)^[Value14] xor 255;
  end;
  if Arg<>0 then begin
    StrUArea2 := round(Arg3);
  end else begin
    StrUArea2 := trunc(Arg2);
  end;
  for Value14 := 1 to ArgView16 do begin
    PByteArray2(Temp16)^[Value14] := PByteArray2(Temp16)^[Value14] xor random(256);
  end;
  Temp17 := PString(Temp16)^;
  Temp17 := Arg6;
  StrUtilGetStrUtil53 := PString(Temp16)^;
  freemem(Temp16, Num4);                                              { Return the work area to the heap. }
end;


{ Update Arg2, Temp16, StarArea10. }
function GetStrUtil14(Arg2: string; Arg5: longint; Arg: longint): string;
var
  Temp16: longint;  { temp16 }
  Value14: byte;
  ArgView9: byte absolute Arg2;
  ArgView10: TByteArray256 absolute Arg2;

begin
  Arg2 := GetStrUtil13(Arg2, pointer(Arg5));
  Temp16 := 0;
  for Value14 := 1 to ArgView9 do begin
    if Value14 mod 3=0 then begin
      Temp16 := ArgView10[Value14]*13+Temp16;
    end else if Value14 mod 2=0 then begin
      Temp16 := ArgView10[Value14]*11+Temp16;
    end else begin
      Temp16 := word(ArgView10[Value14])+Temp16;
    end;
  end;
  if Temp16 xor (-1161942338)<>Arg then begin
    StarArea10 := 1;
  end;
  GetStrUtil14 := Arg2;
end;


{ Update Temp, Temp15 and call delete. }
function ExpandEnv(S: string): string;
var
  Value4: byte;
  Temp: byte;  { temp }
  Value9: byte;
  Temp16: TByteArray1;  { temp16 }
  Temp15: string;  { GetEnv result }
  ArgView: byte absolute S;
  ArgView2: TByteArray256 absolute S;
  Value15: byte absolute Temp15;

begin
  if (pos('%', S)<>0) and (ArgView>3) then begin                      { Locate the text in the string. }
    Value9 := 1;
    while Value9<ArgView do begin
      Value4 := Value9;
      while (ArgView2[Value4]<>37) and (Value4<=ArgView) do begin
        inc(Value4);
      end;
      Temp := Value4+1;
      while not (ArgView2[Temp] in [32, 37]) and (Temp<ArgView) do begin
        inc(Temp);
      end;
      if ArgView2[Temp]=32 then begin
        Value9 := Temp+1;
      end else if (Temp<=ArgView) and (ArgView2[Temp]<>37) then begin
        Value9 := 255;
      end else begin
        { Extract the required part of the string. }
        Temp15 := GetEnv(UpdateApmiApmo4(copy(S, Value4+1, Temp-Value4-1)));
        delete(S, Value4, Temp-Value4+1);
        insert(Temp15, S, Value4);
        Value9 := Value4+Value15;
      end;
    end;
  end;
  ExpandEnv := S;
end;


{ Return copy(Temp19, 1, 256). }
function StrUtilCopyText7(Arg: string): string;
var
  Value4: byte;
  Temp: TByteArray1;  { temp }
  Temp19: string;  { argument to copy }
  Value16: byte absolute Temp19;
  ArgView2: byte absolute Arg;
  ArgView3: TCharArray256 absolute Arg;

begin
  Value16 := 0;
  for Value4 := 1 to ArgView2 do begin
    if (ArgView3[Value4]<#128) and not (ArgView3[Value4] in [#0..#31, '"', '*'..'+', '/', ':'..'?', '['..']', '{', '}'])
  then begin
      Temp19 := Temp19+ArgView3[Value4];
    end else if ArgView3[Value4]='\' then begin
      Temp19 := Temp19+'\\';
    end else begin
      Temp19 := Temp19+'\'+VideHelpGetVideHelp3(ord(ArgView3[Value4]));
    end;
  end;
  StrUtilCopyText7 := copy(Temp19, 1, 256);                           { Extract the required part of the string. }
end;


{ Update Temp19. }
function GetStrUtil15(Arg: string): string;
var
  Value4: byte;
  Temp: TByteArray1;  { temp }
  Temp19: string;  { temp19 }
  Value16: byte absolute Temp19;
  ArgView2: byte absolute Arg;
  ArgView3: TCharArray256 absolute Arg;

begin
  Value16 := 0;
  Value4 := 1;
  while Value4<=ArgView2 do begin
    if ArgView3[Value4]<>'\' then begin
      Temp19 := Temp19+ArgView3[Value4];
    end else if (ArgView3[Value4]='\') and (ArgView3[Value4+1]='\') then begin
      Temp19 := Temp19+'\';
      inc(Value4);
    end else begin
      Temp19 := Temp19+chr(UppercaseVideHelp(ArgView3[Value4+1]+ArgView3[Value4+1+1]));
      inc(Value4, 2);
    end;
    inc(Value4);
  end;
  GetStrUtil15 := Temp19;
end;


{ Combine the two state words with shifts and multiplication. }
function RunStrUtil(Arg: word): word; assembler;

  asm
    mov ax,word ptr StrUArea2
    mov bx,word ptr StrUArea3
    mov cx,ax
    mul word ptr DgroArea284
    shl cx,1
    shl cx,1
    shl cx,1
    add ch,cl
    add dx,cx
    add dx,bx
    shl bx,1
    shl bx,1
    add dx,bx
    add dh,bl
    mov cl,5
    shl bx,cl
    add dh,bl
    add ax,1
    adc dx,0
    mov word ptr StrUArea2,ax
    mov word ptr StrUArea3,dx
    xor ax,ax
    mov bx,word ptr Arg
    or bx,bx
    je @Branch1
    xchg dx,ax
    div bx
    xchg dx,ax
  @Branch1:
  end;


{ Update Arg5, Arg and call insert. }
function RunStrUtil2(Arg5: string; Arg: string): boolean;
var
  Value12: byte;
  ArgView4: byte absolute Arg5;
  ArgView2: byte absolute Arg;
  ArgView3: TFields2 absolute Arg;
  ArgView12: TFields3 absolute Arg;
  ArgView17: TByteArray256 absolute Arg5;
  ArgView18: TByteArray256 absolute Arg;

  { Update Temp21, Arg7, RunStrUtil2 and call StrUtilCopyText. }
  procedure PadStrUtil(var Arg7: openstring);
  var
    Temp20: TStr9;  { argument to pos }
    Temp21: TStr3;  { argument to StrUtilCopyText }
    Temp22: TStr8 absolute Temp20;

  begin
    Temp21 := '   ';
    Value12 := pos('.', Arg7);                                        { Locate the text in the string. }
    if Value12<>0 then begin
      StrUtilCopyText(Temp21, PadRight(copy(Arg7, Value12+1, 255), 3), 3);
    end else begin
      Value12 := byte(Arg7[0])+1;
    end;
    if pos('*', Temp21)<>0 then begin
      StrUtilCopyText(Temp21, copy(Temp21, 1, pos('*', Temp21))+ReplaceChars(copy(Temp21, pos('*', Temp21)+1, 255),
  [0..255], 42), 3);
    end;
    StrUtilCopyText(Temp22, PadRight(copy(Arg7, 1, Value12-1), 8), 8);
    if pos('*', Temp20)<>0 then begin                                 { Locate the text in the string. }
      StrUtilCopyText(Temp22, copy(Temp20, 1, pos('*', Temp20))+ReplaceChars(copy(Temp20, pos('*', Temp20)+1, 255),
  [0..255], 42), 8);
    end;
    Arg7 := Temp20+Temp21;
  end;


begin
  RunStrUtil2 := false;
  if (ArgView4=0) or ((ArgView2=0) or ((Arg='.') or ((ArgView4>12) or ((ArgView2>12) or (pos('*', Arg)=0) and ((pos('?',
    Arg)=0) and (Arg5<>Arg)))))) then begin
    exit;
  end;
  if ArgView3.f=46 then begin
    insert('*', Arg, 1);                                              { Insert the text at the requested position. }
  end;
  if (Arg='*.*') or (Arg='*') then begin
    RunStrUtil2 := true;
  end else begin
    Arg5 := UpdateApmiApmo4(Arg5);
    Arg := UpdateApmiApmo4(Arg);
    if (ArgView3.f=42) and (ArgView12.f<>46) then begin
      if pos(copy(Arg, 2, 255), Arg5)<>0 then begin
        RunStrUtil2 := true;
      end;
    end else begin
      PadStrUtil(Arg5);
      PadStrUtil(Arg);
      Value12 := 1;
      while ((ArgView17[Value12]=ArgView18[Value12]) or ((ArgView18[Value12]=42) or (ArgView18[Value12]=63) and (
  ArgView17[Value12]<>32)))
    and (Value12<12) do begin
        inc(Value12);
      end;
      if Value12=12 then begin
        RunStrUtil2 := true;
      end;
    end;
  end;
end;


{ Update Temp12, Idx, Temp13 and call delete. }
function StrUtilDeleteText4(Arg: longint): string;
var
  Temp2: TByteArray1;  { temp2 }
  Temp12: TStr16;  { NumberField result }
  Idx: word;
  Num: word;
  Num5: word;
  Temp13: TByteArray17 absolute Temp12;

begin
  Temp12 := NumberField(Arg, 8);
  if WinPArea21<>0 then begin
    Num := 1;
    for Num5 := 1 to WinPArea21 do begin
      Num := 10*Num;
    end;
    if Num<=Arg then begin
      delete(Temp12, 1, 1);                                           { Remove characters from the string. }
      insert(WinPArea19, Temp12, 8-WinPArea21);
    end else begin
      delete(Temp12, 1, 2);
      insert('0'+WinPArea19, Temp12, 7-WinPArea21);
      for Idx := 5 to 8 do begin
        if Temp13[Idx]=32 then begin
          Temp13[Idx] := 48;
        end;
      end;
    end;
  end;
  if WinPArea19Value=0 then begin
    Temp12 := Temp12+' ';
  end;
  StrUtilDeleteText4 := Temp12;
end;


{ Copy data from Arg2 to Total2. }
procedure StrUtilCopyData2(Arg2: longint; var Arg5; var Arg);
var
  Total2: longint;  { argument to move }

begin
  move(Arg2, Total2, 4);                                              { Copy the data to the destination. }
  word(Arg) := Total2 and 65535;
  word(Arg5) := Total2 shr 16 and 65535;
end;


{ Return byte(Arg and 240) shr 4*10+byte(Arg and 15). }
function GetStrUtil16(Arg: byte): byte;

begin
  GetStrUtil16 := byte(Arg and 240) shr 4*10+byte(Arg and 15);
end;


{ Call delete and compute the return value. }
function StrUtilGetStrUtil54(Arg5: string; Arg: string): string;
var
  Value17: byte;
  ArgView4: byte absolute Arg5;

begin
  repeat
    Value17 := pos(Arg5, Arg);                                        { Locate the text in the string. }
    if Value17<>0 then begin
      delete(Arg, Value17, ArgView4);
    end;
  until Value17=0;
  StrUtilGetStrUtil54 := Arg;
end;


{ Update Temp12, Temp3, Idx. }
function StrUtilGetStrUtil55(Arg2: longint; Arg4: word; Arg3: longint; Arg: word): real;
var
  Temp3: real;  { copied from 1.0 }
  Temp12: real;  { copied from 1.0 }
  Idx: integer;
  ArgView: real absolute Arg;
  ArgView8: real absolute Arg4;
  Total3: longint absolute Temp12;
  Temp23: TFields5 absolute Temp12;

begin
  if ArgView=0.0 then begin
    Temp12 := 1.0;
  end else if ArgView8=0.0 then begin
    Temp12 := 0.0;
  end else if ArgView=1.0 then begin
    Temp12 := ArgView8;
  end else if int(ArgView)=ArgView then begin
    if ArgView>0.0 then begin
      Temp3 := 1.0;
      for Idx := 1 to trunc(ArgView) do begin
        Temp3 := Temp3*ArgView8;
      end;
      Temp12 := Temp3;
    end else begin
      Temp3 := 1.0;
      for Idx := 1 to trunc(abs(ArgView)) do begin
        Temp3 := Temp3*ArgView8;
      end;
      Temp12 := 1.0/Temp3;
    end;
  end else if ArgView8<0.0 then begin
    Total3 := 129;
    Temp23.f := 32768;
  end else if ArgView<0.0 then begin
    Temp3 := abs(ArgView);
    Temp12 := exp(ln(ArgView8)*Temp3);
    Temp12 := 1.0/Temp12;
  end else begin
    Temp12 := exp(ln(ArgView8)*ArgView);
  end;
  StrUtilGetStrUtil55 := Temp12;
end;


{ Return Arg-trunc(Arg/Arg4)*Arg4. }
function StrUtilGetStrUtil56(Arg4: real; Arg: real): real;

begin
  StrUtilGetStrUtil56 := Arg-trunc(Arg/Arg4)*Arg4;
end;

end.
