{ Formatted counters. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FormCoun;
interface
uses Imports;
function FormCounGetFormCoun(Arg: byte): string;
implementation

{ Update Temp. }
function FormCounGetFormCoun(Arg: byte): string;
var
  Temp: string;  { temp }
  Value: byte;

  { Update Arg2, Temp, FormCounGetFormCoun. }
  function GetFormCoun(Arg2: byte): byte;

  begin
    if Arg2=1 then begin
      Arg2 := 4;
    end else if Arg2=3 then begin
      Arg2 := 6;
    end else if Arg2=4 then begin
      Arg2 := 1;
    end else if Arg2=6 then begin
      Arg2 := 3;
    end;
    GetFormCoun := Arg2;
  end;


begin
  Temp := #27'[0;';
  if Arg and 8=8 then begin
    Temp := Temp+'1;';
  end;
  if Arg and 128=128 then begin
    Temp := Temp+'5;';
  end;
  Value := 0;
  if Arg and 1=1 then begin
    Value := Value+1;
  end;
  if Arg and 2=2 then begin
    Value := Value+1+1;
  end;
  if Arg and 4=4 then begin
    Value := Value+4;
  end;
  Value := GetFormCoun(Value);
  Value := Value+30;
  Temp := Temp+LongStr(word(Value));
  Value := 0;
  if Arg and 16=16 then begin
    Value := Value+1;
  end;
  if Arg and 32=32 then begin
    Value := Value+1+1;
  end;
  if Arg and 64=64 then begin
    Value := Value+4;
  end;
  if (DgroArea47=0) and (Value=0) then begin
    Temp := Temp+'m';
  end else begin
    Value := GetFormCoun(Value);
    Value := Value+40;
    Temp := Temp+';'+LongStr(word(Value))+'m';
  end;
  FormCounGetFormCoun := Temp;
end;

end.
