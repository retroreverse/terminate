{ Script interpreter object. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ScriInte;
interface
uses Imports;
function GetScriInte(Arg: string): string;
function ScriInteGetScriInte(Arg2: string; Arg: byte): string;
function ScriInteGetScriInte2(Arg3: string; Arg2: word; Arg: byte): boolean;
function ScriInteGetScriInte3(Arg2: string; Arg: byte): byte;
function ScriInteGetScriInte4(Arg: string): string;
function ScriInteGetScriInte5(Arg2: string; Arg: byte): byte;
implementation

{ Return copy(Arg, 1, Value-1). }
function GetScriInte(Arg: string): string;
var
  Value: byte;
  Value2: byte;
  ArgView: TByteArray256 absolute Arg;
  ArgView2: byte absolute Arg;

begin
  delete(Arg, 1, pos('(', Arg));                                      { Remove characters from the string. }
  Value := 1;
  Value2 := 1;
  repeat
    if ArgView[Value]=40 then begin
      inc(Value2);
    end else if ArgView[Value]=41 then begin
      dec(Value2);
    end;
    inc(Value);
  until (Value>=ArgView2) or (Value2=0);
  GetScriInte := copy(Arg, 1, Value-1);                               { Extract the required part of the string. }
end;


{ Update Arg2, Temp. }
function ScriInteGetScriInte(Arg2: string; Arg: byte): string;
var
  Value: byte;
  Value2: byte;
  Value3: byte;
  Num: TByteArray1;
  Temp: string;  { argument to TrimLeft }
  ArgView3: byte absolute Arg2;
  Value4: byte absolute Temp;
  ArgView4: TCharArray256 absolute Arg2;

begin
  Value3 := 0;
  inc(Arg);
  ScriInteGetScriInte := '';
  if ArgView3<>0 then begin
    Arg2 := ' '+Arg2;
    Value := 1;
    Value2 := 0;
    Value4 := 0;
    while (Value<=ArgView3) and (Arg>0) do begin
      if ArgView4[Value]='(' then begin
        inc(Value3);
      end else if ArgView4[Value]=')' then begin
        dec(Value3);
      end else begin
        if ArgView4[Value]='"' then begin
          Value2 := (Value2+1) mod 2;
        end;
        if (ArgView4[Value]=' ') and ((Value2=0) and (Value3=0)) then begin
          dec(Arg);
        end;
      end;
      if Arg=1 then begin
        Temp := Temp+ArgView4[Value];
      end;
      inc(Value);
    end;
    ScriInteGetScriInte := TrimLeft(Temp);
  end;
end;


{ Update Idx. }
function ScriInteGetScriInte2(Arg3: string; Arg2: word; Arg: byte): boolean;
var
  Num: integer;
  Idx: integer;
  Num2: integer;
  Num3: word;
  ArgView5: byte absolute Arg3;
  ArgView6: TByteArray256 absolute Arg3;

begin
  ScriInteGetScriInte2 := false;
  if (Arg2=0) and (ArgView5=0) or (Arg2=65281) then begin
    ScriInteGetScriInte2 := true;
  end else if ArgView5<>0 then begin
    Num := 1;
    Idx := 0;
    Num2 := 1;
    Num3 := 0;
    while ArgView5>=Num do begin
      if ArgView6[Num]=40 then begin
        inc(Num3);
      end;
      if ArgView6[Num]=41 then begin
        dec(Num3);
      end;
      if ArgView6[Num]=34 then begin
        Idx := (Idx+1) mod 2;
      end;
      if (Idx=0) and ((Num3=0) and (ArgView6[Num]=Arg)) then begin
        inc(Num2);
      end;
      inc(Num);
    end;
    if (Num2=integer(Arg2)) or ((Arg2=65535) and (Num2>=1) or ((Arg2=65534) and (Num2>=2) or ((Arg2=65533) and (
    Num2>=3) or (Arg2=65532) and (Num2>=4)))) then begin
      ScriInteGetScriInte2 := true;
    end;
  end;
end;


{ Update Idx. }
function ScriInteGetScriInte3(Arg2: string; Arg: byte): byte;
var
  Num: integer;
  Idx: integer;
  Num2: word;
  Num3: word;
  ArgView3: byte absolute Arg2;
  ArgView7: TByteArray256 absolute Arg2;
  Value5: byte absolute Num2;

begin
  ScriInteGetScriInte3 := 0;
  if ArgView3<>0 then begin
    Num := 1;
    Idx := 0;
    Num2 := 1;
    Num3 := 0;
    while ArgView3>=Num do begin
      if ArgView7[Num]=40 then begin
        inc(Num3);
      end;
      if ArgView7[Num]=41 then begin
        dec(Num3);
      end;
      if ArgView7[Num]=34 then begin
        Idx := (Idx+1) mod 2;
      end;
      if (Idx=0) and ((Num3=0) and (ArgView7[Num]=Arg)) then begin
        inc(Num2);
      end;
      inc(Num);
    end;
    ScriInteGetScriInte3 := Value5;
  end;
end;


{ Call delete and compute the return value. }
function ScriInteGetScriInte4(Arg: string): string;
var
  Num: TByteArray4;
  ArgView: byte absolute Arg;
  ArgView2: TFields absolute Arg;
  ArgView8: TByteArray256 absolute Arg;

begin
  ScriInteGetScriInte4 := Arg;
  if ArgView=0 then begin
    exit;
  end;
  if ArgView2.f=34 then begin
    delete(Arg, 1, 1);                                                { Remove characters from the string. }
  end;
  if ArgView8[ArgView]=34 then begin
    delete(Arg, ArgView, 1);
  end;
  ScriInteGetScriInte4 := Arg;
end;


{ Set the result to Arg or 0. }
function ScriInteGetScriInte5(Arg2: string; Arg: byte): byte;
var
  Num: word;
  ArgView3: byte absolute Arg2;
  ArgView7: TByteArray256 absolute Arg2;

begin
  Num := 0;
  while Arg<=ArgView3 do begin
    if ArgView7[Arg]=40 then begin
      inc(Num);
    end;
    if ArgView7[Arg]=41 then begin
      dec(Num);
      if Num=0 then begin
        break;
      end;
    end;
    inc(Arg);
  end;
  if Num=0 then begin
    ScriInteGetScriInte5 := Arg;
  end else begin
    ScriInteGetScriInte5 := 0;
  end;
end;

end.
