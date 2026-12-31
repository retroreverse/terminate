{ String and conversion library. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit StrUtil;
interface
uses TTypes;
procedure StrUtilCopyText(var Arg: openstring; Arg2: string; Arg3: byte);
function UpperCode(Code: byte): byte;
function UpperString(S: string): string;
function LowerCode(Code: byte): byte;
function LowerString(S: string): string;
function GetStrUtil4(Arg: string): string;
function NumberField(Number: longint; Width: byte): string;
function LongStr(Number: longint): string;
function ZeroPad(Number: longint; Width: byte): string;
function FormatStrUtil(Arg: longint): string;
function LeadingNumber(S: string): longint;
function FormatReal(Arg: real; Arg2: byte; Arg3: byte): string;
function CentreText(S: string; Centre: byte): string;
function GetStrUtil6(Arg: string; Arg2: byte): string;
function StrUtilCopyText3(Arg: longint; Arg2: byte): string;
function TrimChars(Arg: string; Arg2: ZSet): string;
function ReplaceChars(Arg: string; Arg2: ZSet; Arg3: byte): string;
function GetStrUtil8(Arg: ZSet; Arg2: string): byte;
function TrimLeft(S: string): string;
function TrimRight(S: string): string;
function RepeatChar(Code: byte; Width: byte): string;
function PadRight(S: string; Width: byte): string;
function StrUtilCopyData(Arg: string; Arg2: byte): string;
function GetStrUtil10(Arg: string; Arg2: word): string;
function StrUtilGet(Arg: string; Arg2: word): string;
function StrUtilGet2(Arg: string; Arg2: byte): string;
function AddBackslash(Path: string): string;
function StripBackslash(Path: string): string;
function GetStrUtil11(Arg: word): string;
function OnOff(Enabled: byte): string;
function YesNo(Enabled: byte): string;
function WordAt(S: string; Which: byte): string;
function SkipWord(S: string; Which: byte): string;
function StrUtilCopyText4(Arg: string; Arg2: byte): string;
function StrUtilCopyText5(Arg: string; Arg2: byte): string;
function StrUtilCopyText6(Arg: string; Arg2: integer): string;
function GetStrUtil12(Arg: string; Arg2: string): byte;
function GetStrUtil13(Arg: string; Arg2: longint): string;
function GetStrUtil14(Arg: string; Arg2: longint; Arg3: longint): string;
function ExpandEnv(S: string): string;
function StrUtilCopyText7(Arg: string): string;
function GetStrUtil15(Arg: string): string;
function RunStrUtil(Arg: word): word;
function RunStrUtil2(Arg: string; Arg2: string): byte;
function StrUtilDeleteText4(Arg: longint): string;
procedure StrUtilCopyData2(Arg: longint; var Arg2; var Arg3);
function GetStrUtil16(Arg: byte): byte;
function StrUtilFindText(Arg: string; Arg2: string): string;
implementation
uses Dos, Overlay, TermCnst, TermVars, HexTools;
type
  TDataFields=record case byte of 0: (z: array[1..256] of byte); 1: (p: array[1..2] of byte; v: byte) end;
var
  Slot65: longint absolute RandSeed;
  Slot168: word absolute RandSeed;
  StrUFlagView: TStr1 absolute StrUFlag;
{ Extract the required part of the string. }
procedure StrUtilCopyText(var Arg: openstring; Arg2: string; Arg3: byte);
begin
  Arg := copy(Arg2, 1, Arg3);
end;
{ Fold accented letters as well as plain ASCII. }
function UpperCode(Code: byte): byte;
begin
  if Code in [97..122] then begin
    Code := Code - 32;
  end else begin
    if Code>90 then begin
      if Code=145 then begin
        Code := 146;
      end else begin
        if Code=155 then begin
          Code := 157;
        end else begin
          if Code=134 then begin
            Code := 143;
          end else begin
            if Code=132 then begin
              Code := 142;
            end else begin
              if Code=135 then begin
                Code := 128;
              end else begin
                if Code=130 then begin
                  Code := 144;
                end else begin
                  if Code=148 then begin
                    Code := 153;
                  end else begin
                    if Code=164 then begin
                      Code := 165;
                    end else begin
                      if Code=129 then begin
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
  end;
  UpperCode := Code;
end;
{ Convert each character using the upper case table. }
function UpperString(S: string): string;
var
  Val2: array[1..2] of byte;
  Idx: integer absolute Val2;
begin
  for Idx := 1 to TOctetView5(S).v do begin
    TOctetView4(S).v[Idx] := UpperCode(TOctetView4(S).v[Idx]);
  end;
  UpperString := S;
end;
{ Convert upper case characters to lower case. }
function LowerCode(Code: byte): byte;
begin
  if Code in [65..90] then begin
    Code := Code + 32;
  end else begin
    if Code>122 then begin
      if Code=146 then begin
        Code := 145;
      end else begin
        if Code=157 then begin
          Code := 155;
        end else begin
          if Code=143 then begin
            Code := 134;
          end else begin
            if Code=142 then begin
              Code := 132;
            end else begin
              if Code=128 then begin
                Code := 135;
              end else begin
                if Code=144 then begin
                  Code := 130;
                end else begin
                  if Code=153 then begin
                    Code := 148;
                  end else begin
                    if Code=165 then begin
                      Code := 164;
                    end else begin
                      if Code=154 then begin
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
  end;
  LowerCode := Code;
end;
{ Lower string. }
function LowerString(S: string): string;
var
  Val2: array[1..2] of byte;
  Idx: integer absolute Val2;
begin
  for Idx := 1 to TOctetView5(S).v do begin
    TOctetView4(S).v[Idx] := LowerCode(TOctetView4(S).v[Idx]);
  end;
  LowerString := S;
end;
{ Return the string value. }
function GetStrUtil4(Arg: string): string;
var
  Val2: array[1..2] of byte;
  Idx: integer absolute Val2;
begin
  Arg := LowerString(Arg);
  for Idx := 1 to TOctetView5(Arg).v do begin
    if Idx=1 then begin
      TOctetView6(Arg).v := UpperCode(TOctetView6(Arg).v);
    end else begin
      if (TOctetView4(Arg).v[Idx - 1])=32 then begin
        TOctetView4(Arg).v[Idx] := UpperCode(TOctetView4(Arg).v[Idx]);
      end else begin
        if ((TOctetView4(Arg).v[Idx - 1]) in [32..64]) and ((TOctetView4(Arg).v[Idx - 1])<>39) then begin
          TOctetView4(Arg).v[Idx] := UpperCode(TOctetView4(Arg).v[Idx]);
        end;
      end;
    end;
  end;
  GetStrUtil4 := Arg;
end;
{ Mark overflow with a question mark. }
function NumberField(Number: longint; Width: byte): string;
var
  Buf194: array[1..22] of byte;
  Val3: byte absolute Buf194;
  Temp: TStr20 absolute Buf194;
begin
  str(Number: Width, Temp);
  if Val3>Width then begin
    Temp := '?'+copy(Temp, (Val3 - Width) + 2, Val3);
  end;
  NumberField := Temp;
end;
{ Convert the number to decimal without leading blanks. }
function LongStr(Number: longint): string;
var
  Buf195: array[1..12] of byte;
  Temp2: TStr11 absolute Buf195;
begin
  str(Number, Temp2);
  LongStr := Temp2;
end;
{ Fill the field with leading zeroes. }
function ZeroPad(Number: longint; Width: byte): string;
var
  Buf195: array[1..12] of byte;
  Val4: byte absolute Buf195;
  Temp2: TStr11 absolute Buf195;
begin
  str(Number, Temp2);
  while Val4<Width do begin
    Temp2 := '0'+Temp2;
  end;
  if Val4>Width then begin
    Temp2 := '?'+copy(Temp2, (Val4 - Width) + 2, 10);
  end;
  ZeroPad := Temp2;
end;
{ Format str util. }
function FormatStrUtil(Arg: longint): string;
begin
  if Arg=0 then begin
    FormatStrUtil := '';
  end else begin
    FormatStrUtil := LongStr(Arg);
  end;
end;
{ Convert the text to a number. }
function LeadingNumber(S: string): longint;
var
  Buf196: array[1..2] of byte;
  Idx2: integer absolute Buf196;
  Num6: word absolute Buf196;
  Buf197: array[1..4] of byte;
  Total8: longint absolute Buf197;
  Num7: word absolute Buf197;
  Buf198: array[1..6] of byte;
  Temp3: real absolute Buf198;
begin
  if (TOctetView5(S).v)=0 then begin
    LeadingNumber := 0;
  end else begin
    Total8 := 1;
    while (TOctetView4(S).v[Num7]) in [48..57] do begin
      inc(Total8, 1);
    end;
    delete(S, Num7, 255);
    if (TOctetView5(S).v)=0 then begin
      LeadingNumber := 0;
    end else begin
      val(S, Total8, Idx2);
      if Num6=0 then begin
        LeadingNumber := Total8;
      end else begin
        val(S, Temp3, Idx2);
        if (Num6=0) and (Temp3<2147483647.0) then begin
          LeadingNumber := trunc(Temp3);
        end else begin
          LeadingNumber := 0;
        end;
      end;
    end;
  end;
end;
{ Convert the number to text. }
function FormatReal(Arg: real; Arg2: byte; Arg3: byte): string;
var
  Buf194: array[1..22] of byte;
  Val3: byte absolute Buf194;
  Temp: TStr20 absolute Buf194;
begin
  str(Arg: Arg2: Arg3, Temp);
  if Val3>Arg2 then begin
    Temp := '?'+copy(Temp, (Val3 - Arg2) + 2, Val3);
  end;
  FormatReal := Temp;
end;
{ Centre text. }
function CentreText(S: string; Centre: byte): string;
var
  Val5: byte;
  Val6: byte absolute Val5;
begin
  Val6 := word((TOctetView5(S).v) + ((Centre - (round((TOctetView5(S).v)/2.0))) - 1));
  while (TOctetView5(S).v)<Val6 do begin
    S := ' '+S;
  end;
  CentreText := S;
end;
{ Return the string value. }
function GetStrUtil6(Arg: string; Arg2: byte): string;
begin
  while (TOctetView5(Arg).v)<Arg2 do begin
    Arg := ' '+Arg;
  end;
  GetStrUtil6 := Arg;
end;
{ Locate the text in the string. }
function StrUtilCopyText3(Arg: longint; Arg2: byte): string;
var
  Buf194: array[1..22] of byte;
  Val3: byte absolute Buf194;
  Temp: TStr20 absolute Buf194;
begin
  Temp := NumberField(Arg, 11);
  while pos(' ', Temp)<>0 do begin
    delete(Temp, pos(' ', Temp), 1);
  end;
  if Val3>3 then begin
    insert(StrUArea, Temp, Val3 - 2);
  end;
  if Val3>7 then begin
    insert(StrUArea, Temp, Val3 - 6);
  end;
  if Val3>11 then begin
    insert(StrUArea, Temp, Val3 - 10);
  end;
  if Val3>15 then begin
    insert(StrUArea, Temp, Val3 - 14);
  end;
  if Val3>Arg2 then begin
    Temp := '?'+copy(Temp, (Val3 - Arg2) + 2, Val3);
  end;
  StrUtilCopyText3 := GetStrUtil6(Temp, Arg2);
end;
{ Remove characters from the string. }
function TrimChars(Arg: string; Arg2: ZSet): string;
var
  Val7: byte;
  Val8: byte absolute Val7;
begin
  Val8 := TOctetView5(Arg).v;
  while Val8>0 do begin
    if (TOctetView4(Arg).v[Val8]) in Arg2 then begin
      delete(Arg, Val8, 1);
    end;
    dec(Val8);
  end;
  TrimChars := Arg;
end;
{ Replace chars. }
function ReplaceChars(Arg: string; Arg2: ZSet; Arg3: byte): string;
var
  Val7: byte;
  Val8: byte absolute Val7;
begin
  for Val8 := 1 to TOctetView5(Arg).v do begin
    if (TOctetView4(Arg).v[Val8]) in Arg2 then begin
      TOctetView4(Arg).v[Val8] := Arg3;
    end;
  end;
  ReplaceChars := Arg;
end;
{ Return the string value. }
function GetStrUtil8(Arg: ZSet; Arg2: string): byte;
var
  Val9: byte;
  Val10: byte absolute Val9;
begin
  GetStrUtil8 := 0;
  for Val10 := 1 to TOctetView5(Arg2).v do begin
    if (TOctetView4(Arg2).v[Val10]) in Arg then begin
      GetStrUtil8 := 1;
      exit;
    end;
  end;
end;
{ Remove leading spaces. }
function TrimLeft(S: string): string;
begin
  while ((TOctetView5(S).v)>0) and ((TOctetView6(S).v)=32) do begin
    delete(S, 1, 1);
  end;
  TrimLeft := S;
end;
{ Remove trailing spaces. }
function TrimRight(S: string): string;
begin
  while (TOctetView4(S).v[TOctetView5(S).v])=32 do begin
    TOctetView5(S).v := (TOctetView5(S).v) - 1;
  end;
  TrimRight := S;
end;
{ Build a row of up to 132 characters. }
function RepeatChar(Code: byte; Width: byte): string;
var
  Buf199: array[1..254] of byte;
  Val11: byte;
  Val12: byte absolute Val11;
  Val13: byte;
  Val14: byte absolute Val13;
  Temp4: string absolute Val13;
begin
  if Width>132 then begin
    Width := 132;
  end;
  fillchar(Val12, Width, Code);
  Val14 := Width;
  RepeatChar := Temp4;
end;
{ Copy the data to the destination. }
function PadRight(S: string; Width: byte): string;
var
  Buf199: array[1..254] of byte;
  Val15: byte;
  Buf200: array[1..2] of byte absolute Val15;
  Val16: byte absolute Val15;
  Val17: byte;
  Val18: byte absolute Val17;
  Temp5: string absolute Val17;
begin
  if (TOctetView5(S).v)>=Width then begin
    PadRight := S;
  end else begin
    Val18 := Width;
    move(TOctetView6(S).v, Val16, TOctetView5(S).v);
    if (TOctetView5(S).v)<255 then begin
      fillchar(Buf200[succ(TOctetView5(S).v)], Width - (TOctetView5(S).v), 32);
    end;
    PadRight := Temp5;
  end;
end;
{ Copy the data to the destination. }
function StrUtilCopyData(Arg: string; Arg2: byte): string;
var
  Buf199: array[1..254] of byte;
  Val15: byte;
  Buf200: array[1..2] of byte absolute Val15;
  Val16: byte absolute Val15;
  Val17: byte;
  Val18: byte absolute Val17;
  Temp5: string absolute Val17;
begin
  if (TOctetView5(Arg).v)>=Arg2 then begin
    StrUtilCopyData := Arg;
  end else begin
    if (TOctetView5(Arg).v)<255 then begin
      Val18 := Arg2;
      move(TOctetView6(Arg).v, Buf200[(Arg2 + 1) - (TOctetView5(Arg).v)], TOctetView5(Arg).v);
      fillchar(Val16, Arg2 - (TOctetView5(Arg).v), 32);
      StrUtilCopyData := Temp5;
    end;
  end;
end;
{ Return the string value. }
function GetStrUtil10(Arg: string; Arg2: word): string;
var
  Val5: byte;
  Val6: byte absolute Val5;
begin
  for Val6 := 1 to TFieldRec(Arg2).v do begin
    Arg := Arg+' ';
  end;
  GetStrUtil10 := Arg;
end;
{ Str util get. }
function StrUtilGet(Arg: string; Arg2: word): string;
var
  Val5: byte;
  Val6: byte absolute Val5;
begin
  for Val6 := 1 to TFieldRec(Arg2).v do begin
    Arg := ' '+Arg;
  end;
  StrUtilGet := Arg;
end;
{ Remove characters from the string. }
function StrUtilGet2(Arg: string; Arg2: byte): string;
begin
  if (TOctetView5(Arg).v)<=Arg2 then begin
    StrUtilGet2 := Arg;
  end else begin
    delete(Arg, Arg2, 255);
    StrUtilGet2 := Arg+#16;
  end;
end;
{ Add backslash. }
function AddBackslash(Path: string): string;
begin
  Path := TrimChars(Path, [32]);
  if ((TOctetView4(Path).v[TOctetView5(Path).v])<>92) and ((TOctetView4(Path).v[TOctetView5(Path).v])<>58) and ((
  TOctetView5(
Path).v)<>0) then begin
    Path := Path+'\';
  end;
  AddBackslash := Path;
end;
{ Keep the slash on a root directory. }
function StripBackslash(Path: string): string;
begin
  if ((TOctetView5(Path).v)<>0) and ((TOctetView4(Path).v[TOctetView5(Path).v])=92) and (((TOctetView5(Path).v)<>3) or ((
  TDataFields(
Path).v)<>58) or ((TOctetView7(Path).v)<>92)) then begin
    TOctetView5(Path).v := (TOctetView5(Path).v) - 1;
  end;
  StripBackslash := Path;
end;
{ Return the string value. }
function GetStrUtil11(Arg: word): string;
var
  Buf201: array[1..18] of byte;
  Buf202: array[0..1] of byte absolute Buf201;
  Temp6: TStr16 absolute Buf201;
  Buf203: array[1..2] of byte;
  Num8: word absolute Buf203;
  Buf194: array[1..2] of byte;
  Num9: word absolute Buf194;
begin
  if Arg<256 then begin
    Temp6 := '00000000';
    for Num8 := 0 to 7 do begin
      Num9 := 1 shl Num8;
      if (Arg and Num9)=Num9 then begin
        Buf202[8 - Num8] := 49;
      end;
    end;
  end else begin
    Temp6 := RepeatChar(48, 16);
    for Num8 := 0 to 15 do begin
      Num9 := 1 shl Num8;
      if (Arg and Num9)=Num9 then begin
        Buf202[16 - Num8] := 49;
      end;
    end;
  end;
  GetStrUtil11 := Temp6;
end;
{ On off. }
function OnOff(Enabled: byte): string;
begin
  if Enabled<>0 then begin
    OnOff := 'On ';
  end else begin
    OnOff := 'Off';
  end;
end;
{ Yes no. }
function YesNo(Enabled: byte): string;
begin
  if Enabled<>0 then begin
    YesNo := 'Yes';
  end else begin
    YesNo := 'No ';
  end;
end;
{ Skip white space between command arguments. }
function WordAt(S: string; Which: byte): string;
var
  Val5: byte;
  Val6: byte absolute Val5;
  Val2: byte;
  Val19: byte absolute Val2;
  Buf204: array[1..82] of byte;
  Val20: byte absolute Buf204;
  Temp7: TStr80 absolute Buf204;
begin
  Val20 := 0;
  Val6 := 1;
  Val19 := 1;
  while Which>0 do begin
    while ((TOctetView4(S).v[Val6])=32) or ((TOctetView4(S).v[Val6])=9) do begin
      inc(Val6);
    end;
    Val19 := Val6;
    while ((TOctetView4(S).v[Val19])<>32) and (Val19<=(TOctetView5(S).v)) do begin
      inc(Val19);
    end;
    Temp7 := copy(S, Val6, Val19 - Val6);
    Val6 := Val19;
    dec(Which);
  end;
  WordAt := Temp7;
end;
{ Remove characters from the string. }
function SkipWord(S: string; Which: byte): string;
var
  Val5: byte;
  Val6: byte absolute Val5;
  Val2: byte;
  Val19: byte absolute Val2;
  Val21: byte;
  Val22: byte absolute Val21;
begin
  Val6 := 1;
  Val19 := 1;
  while Which>0 do begin
    while ((TOctetView4(S).v[Val6])=32) or ((TOctetView4(S).v[Val6])=9) do begin
      inc(Val6);
    end;
    Val22 := Val6;
    Val19 := Val6;
    while ((TOctetView4(S).v[Val19])<>32) and (Val19<=(TOctetView5(S).v)) do begin
      inc(Val19);
    end;
    Val6 := Val19;
    dec(Which);
  end;
  delete(S, Val22, Val6 - Val22);
  SkipWord := S;
end;
{ Extract the required part of the string. }
function StrUtilCopyText4(Arg: string; Arg2: byte): string;
var
  Val5: byte;
  Val6: byte absolute Val5;
begin
  StrUtilCopyText4 := '';
  if (Arg2>0) and ((TOctetView5(Arg).v)<>0) then begin
    Arg := Arg+',';
    Val6 := 1;
    dec(Arg2);
    while (Arg2>0) and (Val6<(TOctetView5(Arg).v)) do begin
      if (TOctetView4(Arg).v[Val6])=44 then begin
        dec(Arg2);
      end;
      inc(Val6);
    end;
    Arg2 := Val6;
    while ((TOctetView4(Arg).v[Arg2])<>44) and (Arg2<=(TOctetView5(Arg).v)) do begin
      inc(Arg2);
    end;
    StrUtilCopyText4 := copy(Arg, Val6, Arg2 - Val6);
  end;
end;
{ Extract the required part of the string. }
function StrUtilCopyText5(Arg: string; Arg2: byte): string;
var
  Val5: byte;
  Val6: byte absolute Val5;
begin
  StrUtilCopyText5 := '';
  if (Arg2>0) and ((TOctetView5(Arg).v)<>0) then begin
    Val6 := 1;
    Arg2 := (Arg2 shl 1) - 1;
    while (Arg2>0) and (Val6<(TOctetView5(Arg).v)) do begin
      if (TOctetView4(Arg).v[Val6])=34 then begin
        dec(Arg2);
      end;
      inc(Val6);
    end;
    Arg2 := Val6;
    while ((TOctetView4(Arg).v[Arg2])<>34) and (Arg2<=(TOctetView5(Arg).v)) do begin
      inc(Arg2);
    end;
    StrUtilCopyText5 := copy(Arg, Val6, Arg2 - Val6);
  end;
end;
{ Extract the required part of the string. }
function StrUtilCopyText6(Arg: string; Arg2: integer): string;
begin
  while ((TOctetView4(Arg).v[Arg2])=32) and ((TOctetView5(Arg).v)>Arg2) do begin
    inc(Arg2);
  end;
  StrUtilCopyText6 := TrimRight(copy(Arg, Arg2, 255));
end;
{ Return the string value. }
function GetStrUtil12(Arg: string; Arg2: string): byte;
var
  Val23: byte;
  Val24: byte absolute Val23;
  Buf205: byte;
  Val25: byte absolute Buf205;
  Val26: byte;
  Val27: byte absolute Val26;
begin
  GetStrUtil12 := 0;
  Val25 := ((TOctetView5(Arg2).v) - (TOctetView5(Arg).v)) + 1;
  while Val25>=1 do begin
    Val24 := 1;
    for Val27 := Val25 to byte((Val25 + (TOctetView5(Arg).v)) - 1) do begin
      if (TOctetView4(Arg2).v[Val27])<>(TOctetView4(Arg).v[(Val27 - Val25) + 1]) then begin
        Val24 := 0;
      end;
    end;
    if Val24<>0 then begin
      GetStrUtil12 := Val25;
      exit;
    end;
    dec(Val25);
  end;
end;
{ Return the string value. }
function GetStrUtil13(Arg: string; Arg2: longint): string;
var
  Val5: byte;
  Val6: byte absolute Val5;
begin
  Slot65 := Arg2;
  for Val6 := 1 to TOctetView5(Arg).v do begin
    TOctetView4(Arg).v[Val6] := (TOctetView4(Arg).v[Val6]) xor RunStrUtil(256);
  end;
  GetStrUtil13 := Arg;
end;
{ Return the string value. }
function GetStrUtil14(Arg: string; Arg2: longint; Arg3: longint): string;
var
  Buf206: array[1..4] of byte;
  Total9: longint absolute Buf206;
  Val28: byte;
  Val29: byte absolute Val28;
begin
  Arg := GetStrUtil13(Arg, Arg2);
  Total9 := 0;
  for Val29 := 1 to TOctetView5(Arg).v do begin
    if (Val29 mod 3)=0 then begin
      Total9 := ((TOctetView4(Arg).v[Val29]) * 13) + Total9;
    end else begin
      if (Val29 mod 2)=0 then begin
        Total9 := ((TOctetView4(Arg).v[Val29]) * 11) + Total9;
      end else begin
        Total9 := (TOctetView4(Arg).v[Val29]) + Total9;
      end;
    end;
  end;
  if (Total9 xor (-1161942338))<>Arg3 then begin
    StarFlag4 := 1;
  end;
  GetStrUtil14 := Arg;
end;
{ Fold the text to upper case. }
function ExpandEnv(S: string): string;
var
  Val5: byte;
  Val6: byte absolute Val5;
  Val2: byte;
  Val19: byte absolute Val2;
  Val21: byte;
  Val22: byte absolute Val21;
  Buf205: array[1..257] of byte;
  Val25: byte absolute Buf205;
  Temp8: string absolute Buf205;
begin
  if (pos('%', S)<>0) and ((TOctetView5(S).v)>3) then begin
    Val22 := 1;
    while Val22<(TOctetView5(S).v) do begin
      Val6 := Val22;
      while ((TOctetView4(S).v[Val6])<>37) and (Val6<=(TOctetView5(S).v)) do begin
        inc(Val6);
      end;
      Val19 := Val6 + 1;
      while (not ((TOctetView4(S).v[Val19]) in [32, 37])) and (Val19<(TOctetView5(S).v)) do begin
        inc(Val19);
      end;
      if (TOctetView4(S).v[Val19])=32 then begin
        Val22 := Val19 + 1;
      end else begin
        if (Val19<=(TOctetView5(S).v)) and ((TOctetView4(S).v[Val19])<>37) then begin
          Val22 := 255;
        end else begin
          Temp8 := getenv(UpperString(copy(S, Val6 + 1, (Val19 - Val6) - 1)));
          delete(S, Val6, (Val19 - Val6) + 1);
          insert(Temp8, S, Val6);
          Val22 := Val6 + Val25;
        end;
      end;
    end;
  end;
  ExpandEnv := S;
end;
{ Extract the required part of the string. }
function StrUtilCopyText7(Arg: string): string;
var
  Val5: byte;
  Val6: byte absolute Val5;
  Buf207: array[1..257] of byte;
  Val30: byte absolute Buf207;
  Temp9: string absolute Buf207;
begin
  Val30 := 0;
  for Val6 := 1 to TOctetView5(Arg).v do begin
    if ((TOctetView4(Arg).v[Val6])<128) and (not ((TOctetView4(Arg).v[Val6]) in [0..31, 34, 42..43, 47, 58..63, 91..93,
123, 125])) then begin
      Temp9 := Temp9+chr(TOctetView4(Arg).v[Val6]);
    end else begin
      if (TOctetView4(Arg).v[Val6])=92 then begin
        Temp9 := Temp9+'\\';
      end else begin
        Temp9 := Temp9+'\'+HexOctet(TOctetView4(Arg).v[Val6]);
      end;
    end;
  end;
  StrUtilCopyText7 := copy(Temp9, 1, 256);
end;
{ Return the string value. }
function GetStrUtil15(Arg: string): string;
var
  Val5: byte;
  Val6: byte absolute Val5;
  Buf207: array[1..257] of byte;
  Val30: byte absolute Buf207;
  Temp9: string absolute Buf207;
begin
  Val30 := 0;
  Val6 := 1;
  while Val6<=(TOctetView5(Arg).v) do begin
    if (TOctetView4(Arg).v[Val6])<>92 then begin
      Temp9 := Temp9+chr(TOctetView4(Arg).v[Val6]);
    end else begin
      if ((TOctetView4(Arg).v[Val6])=92) and ((TOctetView4(Arg).v[Val6 + 1])=92) then begin
        Temp9 := Temp9+'\';
        inc(Val6);
      end else begin
        Temp9 := Temp9+chr(word(HexToLong(chr(TOctetView4(Arg).v[Val6 + 1])+chr(TOctetView4(Arg).v[Val6 +
2]))));
        inc(Val6, 2);
      end;
    end;
    inc(Val6);
  end;
  GetStrUtil15 := Temp9;
end;
{ Call the string value. }
function RunStrUtil(Arg: word): word; assembler;
asm
    mov ax,Slot168
    mov bx,word ptr Slot65+2
    mov cx,ax
    mul StrUNum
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
    mov Slot168,ax
    mov word ptr Slot65+2,dx
    xor ax,ax
    mov bx,Arg
    or bx,bx
    je @DoneA
    xchg dx,ax
    div bx
    xchg dx,ax
  @DoneA:
end;
{ Call the string value. }
function RunStrUtil2(Arg: string; Arg2: string): byte;
var
  Val23: byte;
  Val24: byte absolute Val23;
  { Fold the text to upper case. }
  procedure PadStrUtil(var Temp10: openstring);
  var
    Buf208: array[1..10] of byte;
    Temp11: string absolute Buf208;
    Temp12: TStr8 absolute Buf208;
    Buf209: array[1..4] of byte;
    Temp13: TStr3 absolute Buf209;
  begin
    Temp13 := '   ';
    Val24 := pos('.', Temp10);
    if Val24<>0 then begin
      StrUtilCopyText(Temp13, PadRight(copy(Temp10, Val24 + 1, 255), 3), 3);
    end else begin
      Val24 := byte(Temp10[0]) + 1;
    end;
    if pos('*', Temp13)<>0 then begin
      StrUtilCopyText(Temp13, copy(Temp13, 1, pos('*', Temp13))+ReplaceChars(copy(Temp13, pos('*', Temp13) + 1, 255),
  [0..255],
42), 3);
    end;
    StrUtilCopyText(Temp12, PadRight(copy(Temp10, 1, Val24 - 1), 8), 8);
    if pos('*', Temp11)<>0 then begin
      StrUtilCopyText(Temp12, copy(Temp11, 1, pos('*', Temp11))+ReplaceChars(copy(Temp11, pos('*', Temp11) + 1, 255),
[0..255], 42), 8);
    end;
    Temp10 := Temp11+Temp13;
  end;
begin
  RunStrUtil2 := 0;
  if ((TOctetView5(Arg).v)=0) or ((TOctetView5(Arg2).v)=0) or (Arg2='.') or ((TOctetView5(Arg).v)>12) or ((TOctetView5(
  Arg2).v)>12) or ((
pos('*', Arg2)=0) and (pos('?', Arg2)=0) and (Arg<>Arg2)) then begin
    exit;
  end;
  if (TOctetView6(Arg2).v)=46 then begin
    insert('*', Arg2, 1);
  end;
  if (Arg2='*.*') or (Arg2='*') then begin
    RunStrUtil2 := 1;
    exit;
  end;
  Arg := UpperString(Arg);
  Arg2 := UpperString(Arg2);
  if ((TOctetView6(Arg2).v)=42) and ((TDataFields(Arg2).v)<>46) then begin
    if (pos(copy(Arg2, 2, 255), Arg))<>0 then begin
      RunStrUtil2 := 1;
    end;
    exit;
  end;
  PadStrUtil(Arg);
  PadStrUtil(Arg2);
  Val24 := 1;
  while (((TOctetView4(Arg).v[Val24])=(TOctetView4(Arg2).v[Val24])) or ((TOctetView4(Arg2).v[Val24])=42) or (((
TOctetView4(Arg2).v[Val24])=63) and ((TOctetView4(Arg).v[Val24])<>32))) and (Val24<12) do begin
    inc(Val24);
  end;
  if Val24=12 then begin
    RunStrUtil2 := 1;
  end;
end;
{ Remove characters from the string. }
function StrUtilDeleteText4(Arg: longint): string;
var
  Buf201: array[1..18] of byte;
  Buf202: array[0..1] of byte absolute Buf201;
  Temp6: TStr16 absolute Buf201;
  Buf203: array[1..2] of byte;
  Num8: word absolute Buf203;
  Buf194: array[1..2] of byte;
  Num9: word absolute Buf194;
  Buf210: array[1..2] of byte;
  Num10: word absolute Buf210;
begin
  Temp6 := NumberField(Arg, 8);
  if WinPFlag17<>0 then begin
    Num9 := 1;
    for Num10 := 1 to WinPFlag17 do begin
      Num9 := 10 * Num9;
    end;
    if Num9<=Arg then begin
      delete(Temp6, 1, 1);
      insert(StrUFlagView, Temp6, 8 - WinPFlag17);
    end else begin
      delete(Temp6, 1, 2);
      insert('0'+StrUFlagView, Temp6, 7 - WinPFlag17);
      for Num8 := 6 to 8 do begin
        if Buf202[Num8]=32 then begin
          Buf202[Num8] := 48;
        end;
      end;
    end;
  end;
  if StrUFlag=0 then begin
    Temp6 := Temp6+' ';
  end;
  StrUtilDeleteText4 := Temp6;
end;
{ Copy the data to the destination. }
procedure StrUtilCopyData2(Arg: longint; var Arg2; var Arg3);
var
  Buf211: array[1..4] of byte;
  Val31: byte absolute Buf211;
  Total10: longint absolute Buf211;
begin
  move(Arg, Val31, 4);
  word(Arg3) := Total10 and 65535;
  word(Arg2) := (Total10 shr 16) and 65535;
end;
{ Return the string value. }
function GetStrUtil16(Arg: byte): byte;
begin
  GetStrUtil16 := (((Arg and 240) shr 4) * 10) + (Arg and 15);
end;
{ Locate the text in the string. }
function StrUtilFindText(Arg: string; Arg2: string): string;
var
  Val32: byte;
  Val33: byte absolute Val32;
begin
  repeat
    Val33 := pos(Arg, Arg2);
    if Val33<>0 then begin
      delete(Arg2, Val33, TOctetView5(Arg).v);
    end;
  until Val33=0;
  StrUtilFindText := Arg2;
end;
begin
  StrUArea := '.';
  StrUFlagView := ',';
  WinPFlag17 := 2;
end.
