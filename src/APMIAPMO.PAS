{ APMISC/APMODEM resident part. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O-,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ApmiApmo;
interface
uses Imports;
procedure ApmiApmoUpdateApmiApmo4(var Arg; var Arg2; Arg3: word);
function GetApmiApmo(Arg3: longint): string;
function ClearApmiApmo(Arg4: string; Arg2: byte; Arg3: byte): string;
function ApmiApmoGetApmiApmo(Arg3: string): string;
function ApmiApmoGetApmiApmo3(Arg4: string; Arg3: TStr4): string;
function ApmiApmoGetApmiApmo4(Arg4: string; Arg3: TStr4): string;
function ApmiApmoGetApmiApmo5(Arg3: string): TStr4;
function ApmiApmoGetApmiApmo6(Arg3: string): string;
function ApmiApmoGetApmiApmo7(Arg3: string): string;
function ApmiApmoGetApmiApmo8(Arg3: string): string;
function ApmiApmoGetApmiApmo9(Arg3: string): string;
procedure UpdateApmiApmo;
procedure ApmiApmoUpdateApmiApmo;
procedure ApmiApmoUpdateApmiApmo2;
implementation
{ Leave state unchanged; this entry has an empty body. }
procedure ApmiApmoUpdateApmiApmo4(var Arg; var Arg2; Arg3: word);
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure ApmiApmoUpdateApmiApmo3; near;
begin end;
function ApmiApmoGetApmiApmo2(Arg2: string; var Arg5): boolean; near; forward;
function ApmiApmoGetApmiApmo10(Arg5: byte): byte; near; forward;

{ Return Temp. }
function GetApmiApmo(Arg3: longint): string;
var
  Temp: string;  { argument to str }

begin
  str(Arg3, Temp);                                                    { Convert the number to text. }
  GetApmiApmo := Temp;
end;


{ Call ApmiApmoUpdateApmiApmo4 and fillchar and compute the return value. }
function ClearApmiApmo(Arg4: string; Arg2: byte; Arg3: byte): string;
var
  Temp2: string;  { temp2 }
  ArgView: byte absolute Arg4;
  Value: byte absolute Temp2;
  ArgView2: TFields absolute Arg4;
  Temp3: TFields absolute Temp2;
  Temp4: TByteArray256 absolute Temp2;

begin
  if ArgView>=Arg3 then begin
    ClearApmiApmo := Arg4;
  end else begin
    Value := Arg3;
    ApmiApmoUpdateApmiApmo4(ArgView2.f, Temp3.f, ArgView);
    if ArgView<255 then begin
      fillchar(Temp4[byte(succ(ArgView))], Arg3-ArgView, Arg2);       { Initialise the work area. }
    end;
    ClearApmiApmo := Temp2;
  end;
end;


{ Call delete and compute the return value. }
function ApmiApmoGetApmiApmo(Arg3: string): string;
var
  Num: word;
  ArgView3: byte absolute Arg3;
  ArgView4: TByteArray256 absolute Arg3;

begin
  while (ArgView3>0) and (ArgView4[ArgView3]<=32) do begin
    dec(ArgView3);
  end;
  Num := 1;
  while (ArgView3>=Num) and (ArgView4[Num]<=32) do begin
    inc(Num);
  end;
  dec(Num);
  if Num>0 then begin
    delete(Arg3, 1, Num);                                             { Remove characters from the string. }
  end;
  ApmiApmoGetApmiApmo := Arg3;
end;


{ Compute the result using word. }
function ApmiApmoGetApmiApmo2(Arg2: string; var Arg5): boolean;
var
  Num2: word;
  ArgView5: byte absolute Arg2;
  ArgView6: TByteArray256 absolute Arg2;

begin
  word(Arg5) := 0;
  for Num2 := ArgView5 downto 1 do begin
    if (ArgView6[Num2]=46) and (word(Arg5)=0) then begin
      word(Arg5) := Num2;
    end;
  end;
  { Locate the text in the string. }
  ApmiApmoGetApmiApmo2 := (word(Arg5)>0) and (pos('\', copy(Arg2, word(Arg5)+1, 64))=0);
end;


{ Compute the result using ApmiApmoGetApmiApmo2. }
function ApmiApmoGetApmiApmo3(Arg4: string; Arg3: TStr4): string;
var
  Num3: TByteArray2;
  ArgView: byte absolute Arg4;

begin
  if ApmiApmoGetApmiApmo2(Arg4, Num3) then begin
    ApmiApmoGetApmiApmo3 := Arg4;
  end else if ArgView=0 then begin
    ApmiApmoGetApmiApmo3 := '';
  end else begin
    ApmiApmoGetApmiApmo3 := Arg4+'.'+Arg3;
  end;
end;


{ Compute the result using ApmiApmoGetApmiApmo2. }
function ApmiApmoGetApmiApmo4(Arg4: string; Arg3: TStr4): string;
var
  Num3: word;
  ArgView: byte absolute Arg4;

begin
  if ApmiApmoGetApmiApmo2(Arg4, Num3) then begin
    ApmiApmoGetApmiApmo4 := copy(Arg4, 1, Num3)+Arg3;                 { Extract the required part of the string. }
  end else if ArgView=0 then begin
    ApmiApmoGetApmiApmo4 := '';
  end else begin
    ApmiApmoGetApmiApmo4 := Arg4+'.'+Arg3;
  end;
end;


{ Compute the result using ApmiApmoGetApmiApmo2. }
function ApmiApmoGetApmiApmo5(Arg3: string): TStr4;
var
  Num: word;

begin
  if ApmiApmoGetApmiApmo2(Arg3, Num) then begin
    ApmiApmoGetApmiApmo5 := copy(Arg3, Num+1, 3);                     { Extract the required part of the string. }
  end else begin
    ApmiApmoGetApmiApmo5 := '';
  end;
end;


{ Return copy(Arg3, Num+1, 64). }
function ApmiApmoGetApmiApmo6(Arg3: string): string;
var
  Num: word;
  ArgView3: byte absolute Arg3;
  ArgView4: TByteArray256 absolute Arg3;

begin
  Num := ArgView3+1;
  repeat
    dec(Num);
  until (ArgView4[Num] in miApArea2) or (Num=0);
  ApmiApmoGetApmiApmo6 := copy(Arg3, Num+1, 64);                      { Extract the required part of the string. }
end;


{ Update Arg3. }
function ApmiApmoGetApmiApmo7(Arg3: string): string;
var
  Value2: byte;

begin
  Arg3 := ApmiApmoGetApmiApmo6(Arg3);
  Value2 := pos('.', Arg3);                                           { Locate the text in the string. }
  if Value2>0 then begin
    Arg3 := copy(Arg3, 1, Value2-1);
  end;
  ApmiApmoGetApmiApmo7 := Arg3;
end;


{ Apply dec to Num. }
function ApmiApmoGetApmiApmo8(Arg3: string): string;
var
  Num: word;
  ArgView3: byte absolute Arg3;
  ArgView4: TByteArray256 absolute Arg3;
  ArgView7: TFields2 absolute Arg3;

begin
  Num := ArgView3+1;
  repeat
    dec(Num);
  until (ArgView4[Num] in miApArea2) or (Num=0);
  if Num=0 then begin
    ApmiApmoGetApmiApmo8 := '';
  end else if Num=1 then begin
    ApmiApmoGetApmiApmo8 := ArgView7.f;
  end else if ArgView4[Num]=92 then begin
    if ArgView4[Num-1]=58 then begin
      ApmiApmoGetApmiApmo8 := copy(Arg3, 1, Num);                     { Extract the required part of the string. }
    end else begin
      ApmiApmoGetApmiApmo8 := copy(Arg3, 1, Num-1);
    end;
  end else begin
    ApmiApmoGetApmiApmo8 := copy(Arg3, 1, Num);
  end;
end;


{ Set the result to Arg3 or Arg3+. }
function ApmiApmoGetApmiApmo9(Arg3: string): string;
var
  ArgView3: byte absolute Arg3;
  ArgView4: TByteArray256 absolute Arg3;

begin
  if ArgView4[ArgView3] in miApArea2 then begin
    ApmiApmoGetApmiApmo9 := Arg3;
  end else begin
    ApmiApmoGetApmiApmo9 := Arg3+'\';
  end;
end;


{ Update miApArea3. }
procedure UpdateApmiApmo;

begin
  miApArea3 := DosUpper;
end;


{ Return lo(miApArea4). }
function ApmiApmoGetApmiApmo10(Arg5: byte): byte;

begin
  asm
    mov al,byte ptr Arg5
  end;
  ApmiApmoGetApmiApmo10 := lo(miApArea4);
end;


{ Update miApArea4Ptr, FaxCArea30View4 and call UpdateApmiApmo. }
procedure ApmiApmoUpdateApmiApmo;
var
  Value3: byte;

begin
  UpdateApmiApmo;
  miApArea4Ptr := nil;
  ApmiApmoUpdateApmiApmo3;
  if miApArea4Ptr<>nil then begin
    for Value3 := 128 to 165 do begin
      FaxCArea30View4[Value3] := ApmiApmoGetApmiApmo10(Value3);
    end;
  end;
end;


{ Call ApmiApmoUpdateApmiApmo. }
procedure ApmiApmoUpdateApmiApmo2;

begin
  ApmiApmoUpdateApmiApmo;
end;

end.
