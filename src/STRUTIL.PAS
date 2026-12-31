{ String and conversion library. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit StrUtil;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure StrUtilCopyText(var Arg: openstring; Arg2: string; Arg3: byte);
function UpperCode(Code: byte): byte;
function UpperString(S: string): string;
function LowerCode(Code: byte): byte;
function LowerString(S: string): string;
function GetStrUtil4(Arg3: string): string;
function NumberField(Number: longint; Width: byte): string;
function LongStr(Number: longint): string;
function ZeroPad(Number: longint; Width: byte): string;
function FormatStrUtil(Arg3: longint): string;
function StrUtilParseNumber(Arg3: string): longint;
function FormatReal(Arg4: real; Arg2: byte; Arg3: byte): string;
function CentreText(S: string; Centre: byte): string;
function GetStrUtil6(Arg2: string; Arg3: byte): string;
function StrUtilCopyText3(Arg2: longint; Arg3: byte): string;
function TrimChars(Arg4: string; Arg3: TSB): string;
function ReplaceChars(Arg: string; Arg2: TSB; Arg3: byte): string;
function GetStrUtil8(Arg4: TSB; Arg3: string): boolean;
function TrimLeft(S: string): string;
function TrimRight(S: string): string;
function RepeatChar(Code: byte; Width: byte): string;
function PadRight(S: string; Width: byte): string;
function StrUtilCopyData(Arg2: string; Arg3: byte): string;
function GetStrUtil10(Arg2: string; Arg3: integer): string;
function AddBackslash(Path: string): string;
function StripBackslash(Path: string): string;
function GetStrUtil11(Arg3: integer): string;
function OnOff(Enabled: byte): string;
function YesNo(Enabled: byte): string;
function WordAt(S: string; Which: byte): string;
function SkipWord(S: string; Which: byte): string;
function StrUtilCopyText4(Arg2: string; Arg3: byte): string;
function StrUtilCopyText5(Arg2: string; Arg3: byte): string;
function StrUtilCopyText6(Arg2: string; Arg3: integer): string;
function GetStrUtil12(Arg4: string; Arg3: string): byte;
function GetStrUtil13(Arg4: string; Arg3: longint): string;
function GetStrUtil14(Arg5: string; Arg4: longint; Arg3: longint): string;
function ExpandEnv(S: string): string;
function StrUtilCopyText7(Arg3: string): string;
function GetStrUtil15(Arg3: string): string;
function RunStrUtil(Arg3: integer): integer;
function RunStrUtil2(Arg4: string; Arg3: string): boolean;
function StrUtilDeleteText4(Arg3: longint): string;
procedure StrUtilCopyData2(Arg5: longint; var Arg4; var Arg3);
function GetStrUtil16(Arg3: byte): byte;
function StrUtilFindText(Arg4: string; Arg3: string): string;
implementation
uses HexTools;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (Val2: byte);
    1: (Buf2: array[0..254] of byte);
    2: (Buf3: array[0..254] of char);
    3: (Filler: array[1..1] of byte; Val3: byte);
    4: (Filler2: array[1..2] of byte; Val4: byte);
    5: (Filler3: array[1..3] of byte; Val5: byte) end;
  TVariantFieldRec=record case word of 0: (Val6: byte);
    1: (Temp: string);
    2: (Buf4: array[1..256] of byte);
    3: (Filler4: array[1..1] of byte; Val7: byte) end;
  TVariantFieldRec2=record case word of 0: (Val8: byte);
    1: (Temp2: string);
    2: (Buf5: array[1..256] of byte);
    3: (Buf6: array[0..255] of byte);
    4: (Filler5: array[1..1] of byte; Val9: byte) end;
  TVariantFieldRec3=record case word of 0: (Val8: byte);
    1: (Temp2: string);
    2: (Buf7: array[1..256] of byte);
    3: (Buf6: array[0..255] of byte);
    4: (Filler6: array[1..1] of byte; Val9: byte) end;
  PDataView=^TDataView;
var
  StarNum3Value: byte absolute StarNum3;
  StrUFlagValue: byte absolute StrUFlag;
  UserNumValue: byte absolute UserNum;
  Branch: longint absolute RandSeed;
  StrUNumView: TStr1 absolute StrUNum;
  StrUFlagView: TStr1 absolute StrUFlag;
  StrUNumText: string absolute StrUNum;
  StrUFlagText: string absolute StrUFlag;
  CountryNumbersWord: word absolute CountryNumbers;
  Num7: word absolute RandSeed;
  vRandSeed: record case byte of
    0: (Buf8: array[1..2] of byte; Num8: word);
  end absolute RandSeed;
{$F+}
{ Extract the required part of the string. }
procedure StrUtilCopyText(var Arg: openstring; Arg2: string; Arg3: byte);
begin
  Arg := copy(Arg2, 1, Arg3);
end;
{ Fold accented letters as well as plain ASCII. }
function UpperCode(Code: byte): byte;
begin
  case Code of
    97..122:
      Code := (Code - 32);
  else
    if (Code>90) then
    begin
      if (Code=145) then
        Code := 146
      else
      begin
        if (Code=155) then
          Code := 157
        else
        begin
          if (Code=134) then
            Code := 143
          else
          begin
            if (Code=132) then
              Code := 142
            else
            begin
              if (Code=135) then
                Code := 128
              else
              begin
                if (Code=130) then
                  Code := 144
                else
                begin
                  if (Code=148) then
                    Code := 153
                  else
                  begin
                    if (Code=164) then
                      Code := 165
                    else
                    begin
                      if (Code=129) then
                        Code := 154;
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
  UpperCode := Code;
end;
{ Convert each character using the upper case table. }
function UpperString(S: string): string;
var Idx: integer;
  Temp3: TDataView absolute S;
begin
  for Idx := 1 to Temp3.Val2 do
    Temp3.Buf2[Idx] := UpperCode(Temp3.Buf2[Idx]);
  UpperString := S;
end;
{ Convert upper case characters to lower case. }
function LowerCode(Code: byte): byte;
begin
  case Code of
    65..90:
      Code := (Code + 32);
  else
    if (Code>122) then
    begin
      if (Code=146) then
        Code := 145
      else
      begin
        if (Code=157) then
          Code := 155
        else
        begin
          if (Code=143) then
            Code := 134
          else
          begin
            if (Code=142) then
              Code := 132
            else
            begin
              if (Code=128) then
                Code := 135
              else
              begin
                if (Code=144) then
                  Code := 130
                else
                begin
                  if (Code=153) then
                    Code := 148
                  else
                  begin
                    if (Code=165) then
                      Code := 164
                    else
                    begin
                      if (Code=154) then
                        Code := 129;
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
  LowerCode := Code;
end;
{ Lower string. }
function LowerString(S: string): string;
var Idx: integer;
  Temp3: TDataView absolute S;
begin
  for Idx := 1 to Temp3.Val2 do
    Temp3.Buf2[Idx] := LowerCode(Temp3.Buf2[Idx]);
  LowerString := S;
end;
{ Return the string value. }
function GetStrUtil4(Arg3: string): string;
var Idx: integer;
  Temp3: TDataView absolute Arg3;
begin
  Arg3 := LowerString(Arg3);
  for Idx := 1 to Temp3.Val2 do
  begin
    if (Idx=1) then
      Temp3.Val3 := UpperCode(Temp3.Val3)
    else
    begin
      if (Temp3.Buf2[(Idx - 1)]=32) then
        Temp3.Buf2[Idx] := UpperCode(Temp3.Buf2[Idx])
      else
      begin
        case Temp3.Buf2[(Idx - 1)] of
          32..64:
          begin
            if (Temp3.Buf2[(Idx - 1)]<>39) then
              Temp3.Buf2[Idx] := UpperCode(Temp3.Buf2[Idx]);
          end;
        end;
      end;
    end;
  end;
  GetStrUtil4 := Arg3;
end;
{ Mark overflow with a question mark. }
function NumberField(Number: longint; Width: byte): string;
var Temp4: TStr20;
  Temp5: string absolute Temp4;
  Val10: byte absolute Temp4;
begin
  str(Number: Width, Temp4);
  if (Val10>Width) then
    Temp4 := '?'+copy(Temp5, ((Val10 - Width) + 2), Val10);
  NumberField := Temp5;
end;
{ Convert the number to decimal without leading blanks. }
function LongStr(Number: longint): string;
var Temp6: TStr11;
  Temp7: string absolute Temp6;
begin
  str(Number, Temp6);
  LongStr := Temp7;
end;
{ Fill the field with leading zeroes. }
function ZeroPad(Number: longint; Width: byte): string;
var Temp6: TStr11;
  Temp7: string absolute Temp6;
  Val11: byte absolute Temp6;
begin
  str(Number, Temp6);
  while (Val11<Width) do
    Temp6 := '0'+Temp7;
  if (Val11>Width) then
    Temp6 := '?'+copy(Temp7, ((Val11 - Width) + 2), 10);
  ZeroPad := Temp7;
end;
{ Format str util. }
function FormatStrUtil(Arg3: longint): string;
begin
  if (Arg3=0) then
    FormatStrUtil[0] := chr(0)
  else
    FormatStrUtil := LongStr(Arg3);
end;
{ Convert the text to a number. }
function StrUtilParseNumber(Arg3: string): longint;
var Idx2: integer;
  Total: longint;
  Temp3: TDataView absolute Arg3;
begin
  Arg3 := TrimChars(Arg3, [0..47, 58..255]);
  if (Temp3.Val2=0) then
    StrUtilParseNumber := 0
  else
  begin
    val(Arg3, Total, Idx2);
    if (Idx2=0) then
      StrUtilParseNumber := Total
    else
      StrUtilParseNumber := 0;
  end;
end;
{ Convert the number to text. }
function FormatReal(Arg4: real; Arg2: byte; Arg3: byte): string;
var Temp4: TStr20;
  Temp5: string absolute Temp4;
  Val10: byte absolute Temp4;
begin
  str(Arg4: Arg2: Arg3, Temp4);
  if (Val10>Arg2) then
    Temp4 := '?'+copy(Temp5, ((Val10 - Arg2) + 2), Val10);
  FormatReal := Temp5;
end;
{ Centre text. }
function CentreText(S: string; Centre: byte): string;
var Val12: byte;
  Temp8: TDataView absolute S;
begin
  Val12 := (Temp8.Val2 + ((Centre - round((Temp8.Val2/2.0))) - 1));
  while (Temp8.Val2<Val12) do
    S := ' '+S;
  CentreText := S;
end;
{ Return the string value. }
function GetStrUtil6(Arg2: string; Arg3: byte): string;
var Temp8: TDataView absolute Arg2;
begin
  while (Temp8.Val2<Arg3) do
    Arg2 := ' '+Arg2;
  GetStrUtil6 := Arg2;
end;
{ Locate the text in the string. }
function StrUtilCopyText3(Arg2: longint; Arg3: byte): string;
var Temp4: TStr20;
  Temp5: string absolute Temp4;
  Val10: byte absolute Temp4;
begin
  Temp4 := NumberField(Arg2, 11);
  while (pos(' ', Temp5)<>0) do
    delete(Temp5, pos(' ', Temp5), 1);
  if (Val10>3) then
    insert(StrUNumText, Temp4, (Val10 - 2));
  if (Val10>7) then
    insert(StrUNumText, Temp4, (Val10 - 6));
  if (Val10>11) then
    insert(StrUNumText, Temp4, (Val10 - 10));
  if (Val10>15) then
    insert(StrUNumText, Temp4, (Val10 - 14));
  if (Val10>Arg3) then
    Temp4 := '?'+copy(Temp5, ((Val10 - Arg3) + 2), Val10);
  StrUtilCopyText3 := GetStrUtil6(Temp5, Arg3);
end;
{ Remove characters from the string. }
function TrimChars(Arg4: string; Arg3: TSB): string;
var Val13: byte;
  ParamView: TDataView absolute Arg4;
begin
  Val13 := ParamView.Val2;
  while (Val13>0) do
  begin
    if (ParamView.Buf2[Val13] in Arg3) then
      delete(Arg4, Val13, 1);
    dec(Val13);
  end;
  TrimChars := Arg4;
end;
{ Replace chars. }
function ReplaceChars(Arg: string; Arg2: TSB; Arg3: byte): string;
var Val13: byte;
  ParamView2: TDataView absolute Arg;
begin
  for Val13 := 1 to ParamView2.Val2 do
  begin
    if (ParamView2.Buf2[Val13] in Arg2) then
      ParamView2.Buf2[Val13] := Arg3;
  end;
  ReplaceChars := Arg;
end;
{ Return the string value. }
function GetStrUtil8(Arg4: TSB; Arg3: string): boolean;
var Val14: byte;
  Temp3: TDataView absolute Arg3;
begin
  GetStrUtil8 := false;
  for Val14 := 1 to Temp3.Val2 do
  begin
    if (Temp3.Buf2[Val14] in Arg4) then
    begin
      GetStrUtil8 := true;
      exit;
    end;
  end;
end;
{ Remove leading spaces. }
function TrimLeft(S: string): string;
var Temp3: TDataView absolute S;
begin
  while ((Temp3.Val2>0) and (Temp3.Val3=32)) do
    delete(S, 1, 1);
  TrimLeft := S;
end;
{ Remove trailing spaces. }
function TrimRight(S: string): string;
var Temp3: TDataView absolute S;
begin
  while (Temp3.Buf2[Temp3.Val2]=32) do
    Temp3.Val2 := (Temp3.Val2 - 1);
  TrimRight := S;
end;
{ Build a row of up to 132 characters. }
function RepeatChar(Code: byte; Width: byte): string;
var Temp9: TVariantFieldRec;
begin
  if (Width>132) then
    Width := 132;
  fillchar(Temp9.Val7, Width, Code);
  Temp9.Val6 := Width;
  RepeatChar := Temp9.Temp;
end;
{ Copy the data to the destination. }
function PadRight(S: string; Width: byte): string;
var Temp10: TVariantFieldRec2;
  Temp8: TDataView absolute S;
begin
  if (Temp8.Val2>=Width) then
    PadRight := S
  else
  begin
    Temp10.Val8 := Width;
    move(Temp8.Val3, Temp10.Val9, Temp8.Val2);
    if (Temp8.Val2<255) then
      fillchar(Temp10.Buf6[succ(Temp8.Val2)], (Width - Temp8.Val2), 32);
    PadRight := Temp10.Temp2;
  end;
end;
{ Copy the data to the destination. }
function StrUtilCopyData(Arg2: string; Arg3: byte): string;
var Temp10: TVariantFieldRec3;
  Temp8: TDataView absolute Arg2;
begin
  if (Temp8.Val2>=Arg3) then
    StrUtilCopyData := Arg2
  else
  begin
    if (Temp8.Val2<255) then
    begin
      Temp10.Val8 := Arg3;
      move(Temp8.Val3, Temp10.Buf6[((Arg3 + 1) - Temp8.Val2)], Temp8.Val2);
      fillchar(Temp10.Val9, (Arg3 - Temp8.Val2), 32);
      StrUtilCopyData := Temp10.Temp2;
    end;
  end;
end;
{ Return the string value. }
function GetStrUtil10(Arg2: string; Arg3: integer): string;
var Val12: byte;
  Val15: byte absolute Arg3;
begin
  for Val12 := 1 to Val15 do
    Arg2 := Arg2+' ';
  GetStrUtil10 := Arg2;
end;
{ Add backslash. }
function AddBackslash(Path: string): string;
var Temp3: TDataView absolute Path;
begin
  Path := TrimChars(Path, [32]);
  if ((Temp3.Buf2[Temp3.Val2]<>92) and ((Temp3.Buf2[Temp3.Val2]<>58) and (Temp3.Val2<>0))) then
    Path := Path+'\';
  AddBackslash := Path;
end;
{ Keep the slash on a root directory. }
function StripBackslash(Path: string): string;
var Temp3: TDataView absolute Path;
begin
  if ((Temp3.Val2<>0) and ((Temp3.Buf2[Temp3.Val2]=92) and ((Temp3.Val2<>3) or ((Temp3.Val4<>58) or (Temp3.Val5<>92)))))
  then
    Temp3.Val2 := (Temp3.Val2 - 1);
  StripBackslash := Path;
end;
{ Return the string value. }
function GetStrUtil11(Arg3: integer): string;
var Temp11: TStr16;
  Temp12: string absolute Temp11;
  Idx3: integer;
  Idx4: integer;
  Buf9: array[0..32759] of byte absolute Temp11;
  Num9: word absolute Arg3;
begin
  if (Num9<256) then
  begin
    Temp11 := '00000000';
    for Idx3 := 0 to 7 do
    begin
      Idx4 := (1 shl Idx3);
      if ((Arg3 and Idx4)=Idx4) then
        Buf9[(8 - Idx3)] := 49;
    end;
  end
  else
  begin
    Temp11 := RepeatChar(48, 16);
    for Idx3 := 0 to 15 do
    begin
      Idx4 := (1 shl Idx3);
      if ((Arg3 and Idx4)=Idx4) then
        Buf9[(16 - Idx3)] := 49;
    end;
  end;
  GetStrUtil11 := Temp12;
end;
{ On off. }
function OnOff(Enabled: byte): string;
begin
  if (Enabled<>0) then
    OnOff := 'On '
  else
    OnOff := 'Off';
end;
{ Yes no. }
function YesNo(Enabled: byte): string;
begin
  if (Enabled<>0) then
    YesNo := 'Yes'
  else
    YesNo := 'No ';
end;
{ Skip white space between command arguments. }
function WordAt(S: string; Which: byte): string;
var Val12: byte;
  Val16: byte;
  Temp13: TStr80;
  Val17: byte absolute Temp13;
  Temp14: string absolute Temp13;
  Temp8: TDataView absolute S;
begin
  Val17 := 0;
  Val12 := 1;
  Val16 := 1;
  while (Which>0) do
  begin
    while ((Temp8.Buf2[Val12]=32) or (Temp8.Buf2[Val12]=9)) do
      inc(Val12);
    Val16 := Val12;
    while ((Temp8.Buf2[Val16]<>32) and (Val16<=Temp8.Val2)) do
      inc(Val16);
    Temp13 := copy(S, Val12, (Val16 - Val12));
    Val12 := Val16;
    dec(Which);
  end;
  WordAt := Temp14;
end;
{ Remove characters from the string. }
function SkipWord(S: string; Which: byte): string;
var Val12: byte;
  Val16: byte;
  Val18: byte;
  Temp8: TDataView absolute S;
begin
  Val12 := 1;
  Val16 := 1;
  while (Which>0) do
  begin
    while ((Temp8.Buf2[Val12]=32) or (Temp8.Buf2[Val12]=9)) do
      inc(Val12);
    Val18 := Val12;
    Val16 := Val12;
    while ((Temp8.Buf2[Val16]<>32) and (Val16<=Temp8.Val2)) do
      inc(Val16);
    Val12 := Val16;
    dec(Which);
  end;
  delete(S, Val18, (Val12 - Val18));
  SkipWord := S;
end;
{ Extract the required part of the string. }
function StrUtilCopyText4(Arg2: string; Arg3: byte): string;
var Val12: byte;
  Temp8: TDataView absolute Arg2;
begin
  StrUtilCopyText4[0] := chr(0);
  if ((Arg3>0) and (Temp8.Val2<>0)) then
  begin
    Arg2 := Arg2+',';
    Val12 := 1;
    dec(Arg3);
    while ((Arg3>0) and (Val12<Temp8.Val2)) do
    begin
      if (Temp8.Buf2[Val12]=44) then
        dec(Arg3);
      inc(Val12);
    end;
    Arg3 := Val12;
    while ((Temp8.Buf2[Arg3]<>44) and (Arg3<=Temp8.Val2)) do
      inc(Arg3);
    StrUtilCopyText4 := copy(Arg2, Val12, (Arg3 - Val12));
  end;
end;
{ Extract the required part of the string. }
function StrUtilCopyText5(Arg2: string; Arg3: byte): string;
var Val12: byte;
  Temp8: TDataView absolute Arg2;
begin
  StrUtilCopyText5[0] := chr(0);
  if ((Arg3>0) and (Temp8.Val2<>0)) then
  begin
    Val12 := 1;
    Arg3 := ((Arg3*2) - 1);
    while ((Arg3>0) and (Val12<Temp8.Val2)) do
    begin
      if (Temp8.Buf2[Val12]=34) then
        dec(Arg3);
      inc(Val12);
    end;
    Arg3 := Val12;
    while ((Temp8.Buf2[Arg3]<>34) and (Arg3<=Temp8.Val2)) do
      inc(Arg3);
    StrUtilCopyText5 := copy(Arg2, Val12, (Arg3 - Val12));
  end;
end;
{ Extract the required part of the string. }
function StrUtilCopyText6(Arg2: string; Arg3: integer): string;
var Temp8: TDataView absolute Arg2;
begin
  while ((Temp8.Buf2[Arg3]=32) and (Temp8.Val2>Arg3)) do
    inc(Arg3);
  StrUtilCopyText6 := TrimRight(copy(Arg2, Arg3, 255));
end;
{ Return the string value. }
function GetStrUtil12(Arg4: string; Arg3: string): byte;
var Val19: byte;
  Val20: byte;
  Val21: byte;
  Temp3: TDataView absolute Arg3;
  ParamView: TDataView absolute Arg4;
begin
  GetStrUtil12 := 0;
  Val20 := ((Temp3.Val2 - ParamView.Val2) + 1);
  while (Val20>=1) do
  begin
    Val19 := 1;
    for Val21 := Val20 to ((Val20 + ParamView.Val2) - 1) do
    begin
      if (Temp3.Buf2[Val21]<>ParamView.Buf2[((Val21 - Val20) + 1)]) then
        Val19 := 0;
    end;
    if (Val19<>0) then
    begin
      GetStrUtil12 := Val20;
      exit;
    end;
    dec(Val20);
  end;
end;
{ Return the string value. }
function GetStrUtil13(Arg4: string; Arg3: longint): string;
var Val12: byte;
  ParamView: TDataView absolute Arg4;
begin
  Branch := Arg3;
  for Val12 := 1 to ParamView.Val2 do
    ParamView.Buf2[Val12] := (ParamView.Buf2[Val12] xor RunStrUtil(256));
  GetStrUtil13 := Arg4;
end;
{ Return the string value. }
function GetStrUtil14(Arg5: string; Arg4: longint; Arg3: longint): string;
var Total2: longint;
  Val22: byte;
  ParamView3: TDataView absolute Arg5;
begin
  Arg5 := GetStrUtil13(Arg5, Arg4);
  Total2 := 0;
  for Val22 := 1 to ParamView3.Val2 do
  begin
    if ((Val22 mod 3)=0) then
      Total2 := ((ParamView3.Buf2[Val22] * 13) + Total2)
    else
    begin
      if ((Val22 mod 2)=0) then
        Total2 := ((ParamView3.Buf2[Val22] * 11) + Total2)
      else
        Total2 := (ParamView3.Buf2[Val22] + Total2);
    end;
  end;
  if ((Total2 xor (-1161942338))<>Arg3) then
    StarNum3Value := 1;
  GetStrUtil14 := Arg5;
end;
{ Fold the text to upper case. }
function ExpandEnv(S: string): string;
var Val12: byte;
  Val16: byte;
  Val18: byte;
  Temp15: string;
  Val20: byte absolute Temp15;
  Temp3: TDataView absolute S;
begin
  if ((pos('%', S)<>0) and (Temp3.Val2>3)) then
  begin
    Val18 := 1;
    while (Val18<Temp3.Val2) do
    begin
      Val12 := Val18;
      while ((Temp3.Buf2[Val12]<>37) and (Val12<=Temp3.Val2)) do
        inc(Val12);
      Val16 := (Val12 + 1);
      while ((not (Temp3.Buf2[Val16] in [32, 37])) and (Val16<Temp3.Val2)) do
        inc(Val16);
      if (Temp3.Buf2[Val16]=32) then
        Val18 := (Val16 + 1)
      else
      begin
        if ((Val16<=Temp3.Val2) and (Temp3.Buf2[Val16]<>37)) then
          Val18 := 255
        else
        begin
          Temp15 := getenv(UpperString(copy(S, (Val12 + 1), ((Val16 - Val12) - 1))));
          delete(S, Val12, ((Val16 - Val12) + 1));
          insert(Temp15, S, Val12);
          Val18 := (Val12 + Val20);
        end;
      end;
    end;
  end;
  ExpandEnv := S;
end;
{ Extract the required part of the string. }
function StrUtilCopyText7(Arg3: string): string;
var Val12: byte;
  Temp16: string;
  Val23: byte absolute Temp16;
  Temp3: TDataView absolute Arg3;
begin
  Val23 := 0;
  for Val12 := 1 to Temp3.Val2 do
  begin
    if ((Temp3.Buf2[Val12]<128) and (not (Temp3.Buf2[Val12] in [0..31, 34, 42..43, 47, 58..63, 91..93, 123, 125]))) then
      Temp16 := Temp16+Temp3.Buf3[Val12]
    else
    begin
      if (Temp3.Buf2[Val12]=92) then
        Temp16 := Temp16+'\\'
      else
        Temp16 := Temp16+'\'+HexOctet(Temp3.Buf2[Val12]);
    end;
  end;
  StrUtilCopyText7 := copy(Temp16, 1, 256);
end;
{ Return the string value. }
function GetStrUtil15(Arg3: string): string;
var Val12: byte;
  Temp16: string;
  Val23: byte absolute Temp16;
  Temp3: TDataView absolute Arg3;
begin
  Val23 := 0;
  Val12 := 1;
  while (Val12<=Temp3.Val2) do
  begin
    if (Temp3.Buf2[Val12]<>92) then
      Temp16 := Temp16+Temp3.Buf3[Val12]
    else
    begin
      if ((Temp3.Buf2[Val12]=92) and (Temp3.Buf2[(Val12 + 1)]=92)) then
      begin
        Temp16 := Temp16+'\';
        inc(Val12);
      end
      else
      begin
        Temp16 := Temp16+chr(word(HexToLong(Temp3.Buf3[(Val12 + 1)]+Temp3.Buf3[(Val12 + 2)])));
        inc(Val12, 2);
      end;
    end;
    inc(Val12);
  end;
  GetStrUtil15 := Temp16;
end;
{ Call the string value. }
function RunStrUtil(Arg3: integer): integer;
assembler;
asm
    mov ax,Num7
    mov bx,vRandSeed.Num8
    mov cx,ax
    mul CountryNumbersWord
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
    mov Num7,ax
    mov vRandSeed.Num8,dx
    xor ax,ax
    mov bx,Arg3
    or bx,bx
    je @1
    xchg ax,dx
    div bx
    xchg ax,dx
@1:
end;
{ Call the string value. }
function RunStrUtil2(Arg4: string; Arg3: string): boolean;
var Val19: byte;
  Temp3: TDataView absolute Arg3;
  ParamView: TDataView absolute Arg4;
  { Fold the text to upper case. }
  procedure PadStrUtil(var Temp17: openstring);
  var Temp18: TStr8;
    Temp19: string absolute Temp18;
    Temp20: TStr3;
    Temp21: string absolute Temp20;
  begin
    Temp20 := '   ';
    Val19 := pos('.', Temp17);
    if (Val19<>0) then
      StrUtilCopyText(Temp20, PadRight(copy(Temp17, (Val19 + 1), 255), 3), 3)
    else
      Val19 := (byte(Temp17[0]) + 1);
    if (pos('*', Temp21)<>0) then
      StrUtilCopyText(Temp20, copy(Temp21, 1, pos('*', Temp21))+ReplaceChars(copy(Temp21, (pos('*', Temp21) + 1), 255),
  [0..255], 42), 3);
    StrUtilCopyText(Temp18, PadRight(copy(Temp17, 1, (Val19 - 1)), 8), 8);
    if (pos('*', Temp19)<>0) then
      StrUtilCopyText(Temp18, copy(Temp19, 1, pos('*', Temp19))+ReplaceChars(copy(Temp19, (pos('*', Temp19) + 1), 255),
  [0..255], 42), 8);
    Temp17 := Temp19+Temp21;
  end;
begin
  RunStrUtil2 := false;
  if ((ParamView.Val2=0) or ((Temp3.Val2=0) or ((Arg3='.') or ((ParamView.Val2>12) or ((Temp3.Val2>12) or ((pos('*',
  Arg3)=0) and ((pos('?', Arg3)=
  0) and (Arg4<>Arg3)))))))) then exit;
  if (Temp3.Val3=46) then
    insert('*', Arg3, 1);
  if ((Arg3='*.*') or (Arg3='*')) then
    RunStrUtil2 := true
  else
  begin
    Arg4 := UpperString(Arg4);
    Arg3 := UpperString(Arg3);
    if ((Temp3.Val3=42) and (Temp3.Val4<>46)) then
    begin
      if (pos(copy(Arg3, 2, 255), Arg4)<>0) then
        RunStrUtil2 := true;
    end
    else
    begin
      PadStrUtil(Arg4);
      PadStrUtil(Arg3);
      Val19 := 1;
      while (((ParamView.Buf2[Val19]=Temp3.Buf2[Val19]) or ((Temp3.Buf2[Val19]=42) or ((Temp3.Buf2[Val19]=63) and (
  ParamView.Buf2[Val19]<>32)))) and (Val19<12)) do
        inc(Val19);
      if (Val19=12) then
        RunStrUtil2 := true;
    end;
  end;
end;
{ Remove characters from the string. }
function StrUtilDeleteText4(Arg3: longint): string;
var Temp11: TStr16;
  Temp12: string absolute Temp11;
  Idx3: integer;
  Idx4: integer;
  Num10: word absolute Idx4;
  Num11: word;
  Buf9: array[0..32759] of byte absolute Temp11;
begin
  Temp11 := NumberField(Arg3, 8);
  if (UserNumValue<>0) then
  begin
    Idx4 := 1;
    for Num11 := 1 to UserNumValue do
      Idx4 := (Idx4 * 10);
    if (Num10<=Arg3) then
    begin
      delete(Temp12, 1, 1);
      insert(StrUFlagText, Temp11, (8 - UserNumValue));
    end
    else
    begin
      delete(Temp12, 1, 2);
      insert('0'+StrUFlagText, Temp11, (7 - UserNumValue));
      for Idx3 := 6 to 8 do
      begin
        if (Buf9[Idx3]=32) then
          Buf9[Idx3] := 48;
      end;
    end;
  end;
  if (StrUFlagValue=0) then
    Temp11 := Temp12+' ';
  StrUtilDeleteText4 := Temp12;
end;
{ Copy the data to the destination. }
procedure StrUtilCopyData2(Arg5: longint; var Arg4; var Arg3);
var Total3: longint;
  Val24: byte absolute Total3;
  ParamView4: byte absolute Arg5;
begin
  move(ParamView4, Val24, 4);
  integer(Arg3) := (Total3 and 65535);
  integer(Arg4) := ((Total3 shr 16) and 65535);
end;
{ Return the string value. }
function GetStrUtil16(Arg3: byte): byte;
begin
  GetStrUtil16 := ((((Arg3 and 240) shr 4) * 10) + (Arg3 and 15));
end;
{ Locate the text in the string. }
function StrUtilFindText(Arg4: string; Arg3: string): string;
var Val25: byte;
  ParamView: TDataView absolute Arg4;
begin
  repeat
    Val25 := pos(Arg4, Arg3);
    if (Val25<>0) then
      delete(Arg3, Val25, ParamView.Val2);
  until (Val25=0);
  StrUtilFindText := Arg3;
end;
begin
  StrUNumView := '.';
  StrUFlagView := ',';
  UserNumValue := 2;
end.
