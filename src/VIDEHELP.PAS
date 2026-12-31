{ Video helper. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit VideHelp;
interface
uses Imports;
function GetVideHelp(Arg: byte): char;
function VideHelpGetVideHelp(Arg: longint): string;
function VideHelpGetVideHelp2(Arg: word): string;
function VideHelpGetVideHelp3(Arg: byte): string;
function UppercaseVideHelp(Arg: string): longint;
function VideHelpGetVideHelp4(Arg2: longint; Arg: byte): string;
function VideHelpGetVideHelp5(Arg: string): longint;
implementation

{ Set the result to char(Arg+48) or char(Arg+55). }
function GetVideHelp(Arg: byte): char;

begin
  if Arg<10 then begin
    GetVideHelp := char(Arg+48);
  end else begin
    GetVideHelp := char(Arg+55);
  end;
end;


{ Call GetVideHelp and compute the return value. }
function VideHelpGetVideHelp(Arg: longint): string;
var
  ArgView: TFields absolute Arg;
  ArgView2: TFields2 absolute Arg;
  ArgView3: TFields3 absolute Arg;
  ArgView4: byte absolute Arg;

begin
  VideHelpGetVideHelp := GetVideHelp(ArgView.f shr 4)+GetVideHelp(ArgView.f and 15)+GetVideHelp(ArgView2.f shr 4)+
  GetVideHelp(ArgView2.f and
    15)+GetVideHelp(ArgView3.f shr 4)+GetVideHelp(ArgView3.f and 15)+GetVideHelp(ArgView4 shr 4)+GetVideHelp(ArgView4 and
  15);
end;


{ Call GetVideHelp and compute the return value. }
function VideHelpGetVideHelp2(Arg: word): string;
var
  ArgView: TFields3 absolute Arg;
  ArgView2: byte absolute Arg;

begin
  VideHelpGetVideHelp2 := GetVideHelp(ArgView.f shr 4)+GetVideHelp(ArgView.f and 15)+GetVideHelp(ArgView2 shr 4)+
  GetVideHelp(ArgView2 and 15);
end;


{ Return GetVideHelp(Arg shr 4)+GetVideHelp(Arg and 15). }
function VideHelpGetVideHelp3(Arg: byte): string;

begin
  VideHelpGetVideHelp3 := GetVideHelp(Arg shr 4)+GetVideHelp(Arg and 15);
end;


{ Update Total2, Total3, Total. }
function UppercaseVideHelp(Arg: string): longint;
var
  Total: longint;
  Total2: longint;  { total2 }
  Total3: longint;  { total3 }
  Value: byte;
  ArgView: byte absolute Arg;
  Num: word absolute Total;
  ArgView3: TCharArray256 absolute Arg;

begin
  Value := 0;
  Total2 := 0;
  Total3 := 1;
  for Total := word(ArgView) downto 1 do begin
    if ArgView3[Num] in ['0'..'9'] then begin
      Total2 := (ord(ArgView3[Num])-48)*Total3+Total2;
    end else if upcase(ArgView3[Num]) in ['A'..'F'] then begin
      Total2 := (ord(upcase(ArgView3[Num]))-55)*Total3+Total2;        { Convert the character to upper case. }
    end else begin
      Value := 1;
    end;
    Total3 := Total3 shl 4;
  end;
  if Value<>0 then begin
    UppercaseVideHelp := 0;
  end else begin
    UppercaseVideHelp := Total2;
  end;
end;


{ Update Total4, Temp3. }
function VideHelpGetVideHelp4(Arg2: longint; Arg: byte): string;
var
  Value2: byte;
  Temp: TByteArray1;  { temp }
  Total4: longint;  { total4 }
  Temp2: TByteArray1;  { temp2 }
  Temp3: TStr32;  { temp3 }
  Value3: byte absolute Temp3;

begin
  Total4 := 1;
  Value3 := 0;
  for Value2 := 1 to Arg do begin
    if Arg2 and Total4>0 then begin
      Temp3 := '1'+Temp3;
    end else begin
      Temp3 := '0'+Temp3;
    end;
    Total4 := Total4 shl 1;
  end;
  VideHelpGetVideHelp4 := Temp3;
end;


{ Update Total5, Total6. }
function VideHelpGetVideHelp5(Arg: string): longint;
var
  Value4: byte;
  Temp4: TByteArray1;  { temp4 }
  Total5: longint;  { total5 }
  Total6: longint;  { total6 }
  ArgView: byte absolute Arg;
  ArgView2: TByteArray256 absolute Arg;

begin
  Total5 := 1;
  Total6 := 0;
  for Value4 := ArgView downto 1 do begin
    if ArgView2[Value4]<>48 then begin
      Total6 := Total6+Total5;
    end;
    Total5 := Total5 shl 1;
  end;
  VideHelpGetVideHelp5 := Total6;
end;

end.
