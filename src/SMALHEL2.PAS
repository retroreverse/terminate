{ Small helper. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit SmalHel2;
interface
uses Imports;
procedure UpdateSmalHel2(Arg3: integer; Arg4: integer; Arg: integer; var Arg2);
procedure SmalHel2UpdateSmalHel2(Arg5: longint; var Arg3; var Arg; var Arg2);
function GetSmalHel2(Arg2: longint): string;
function SmalHel2GetSmalHel2(Arg2: string): longint;
implementation

{ Update Arg3, Arg4. }
procedure UpdateSmalHel2(Arg3: integer; Arg4: integer; Arg: integer; var Arg2);
var
  Num: longint;
  Num2: longint;

begin
  if Arg4<=2 then begin
    Arg3 := Arg3-1;
    Arg4 := Arg4+12;
  end;
  Arg4 := Arg4-3;
  Num := Arg3 div 100;
  Num2 := Arg3 mod 100;
  Num := Num*146097 shr 2;
  Num2 := Num2*1461 shr 2;
  longint(Arg2) := (153*Arg4+1+1) div 5+Arg+1721119+Num2+Num;
end;


{ Update Arg5, Idx. }
procedure SmalHel2UpdateSmalHel2(Arg5: longint; var Arg3; var Arg; var Arg2);
var
  Num: longint;
  Num2: longint;
  Num3: integer;
  Num4: integer;
  Idx: integer;

begin
  Num := (Arg5-1721119) shl 2-1;
  Num2 := Num mod 146097 or 3;
  Arg5 := Num div 146097;
  Num3 := Num2 div 1461;
  Num := (Num2 mod 1461+4) shr 2*5-3;
  Num4 := Num div 153;
  if Num4>=10 then begin
    Num3 := Num3+1;
    Num4 := Num4-12;
  end;
  Num4 := Num4+3;
  Idx := Num mod 153;
  Idx := (Idx+5) div 5;
  word(Arg3) := Num3+Arg5*100;
  integer(Arg) := Num4;
  integer(Arg2) := Idx;
end;


{ Return VideHelpGetVideHelp(Total). }
function GetSmalHel2(Arg2: longint): string;
var
  Num5: word;
  Num: word;
  Num6: word;
  Num2: word;
  Num3: word;
  Num4: word;
  Total: longint;  { argument to VideHelpGetVideHelp }
  Total2: longint;  { argument to UpdateSmalHel2 }
  Total3: longint;  { total3 }

begin
  UnpackTime(Arg2, Num4);                                             { Separate the DOS date and time. }
  UpdateSmalHel2(Num4, Num3, Num2, Total2);
  Total3 := Total2-2440588;
  Total := Total3*86400;
  Total := Num5+(60*Num+(longint(Num6)*3600+Total));
  GetSmalHel2 := VideHelpGetVideHelp(Total);
end;


{ Update Total4, Total5 and call SmalHel2UpdateSmalHel2. }
function SmalHel2GetSmalHel2(Arg2: string): longint;
var
  Num7: word;
  Num8: word;
  Num9: word;
  Temp: TByteArray2;  { argument to SmalHel2UpdateSmalHel2 }
  Temp2: TByteArray2;  { argument to SmalHel2UpdateSmalHel2 }
  Temp3: TByteArray2;  { argument to SmalHel2UpdateSmalHel2 }
  Total4: longint;  { UppercaseVideHelp result }
  Total5: longint;  { argument to SmalHel2UpdateSmalHel2 }

begin
  Total4 := UppercaseVideHelp(Arg2);
  Total5 := Total4 div 86400+2440588;
  SmalHel2UpdateSmalHel2(Total5, Temp3, Temp2, Temp);
  Total4 := Total4 mod 86400;
  Num9 := Total4 div 3600;
  Total4 := Total4 mod 3600;
  Num8 := Total4 div 60;
  Num7 := Total4 mod 60;
  PackTime(Temp3, Total4);                                            { Pack the date and time for DOS. }
  SmalHel2GetSmalHel2 := Total4;
end;

end.
