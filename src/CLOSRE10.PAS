{ File and resource handling. }
{$G+,A+}
unit ClosRe10;
interface
uses TTypes, TermVars, Dos, TermCnst, StriMess;
type
  TFields = record x: array[1..1] of Byte; v: Byte end;
  TItems = array[0..64999] of Byte;
  TFields2 = record x: array[1..14] of Byte; v: Word end;
  TFields3 = record x: array[1..10] of Byte; v: Word end;
  TFields4 = record x: array[1..16] of Byte; v: Word end;
  TFields5 = record x: array[1..12] of Byte; v: Word end;
  TFields6 = record x: array[1..18] of Byte; v: Word end;
  TFields7 = record x: array[1..6] of Byte; v: Byte end;
  TFields8 = record x: array[1..6] of Byte; v: Word end;
  TFields9 = record x: array[1..4] of Byte; v: Word end;
  TFields10 = record x: array[1..2] of Byte; v: Word end;
var
  DosStatus: Word absolute DosError;                              { DOS result code }
function FindClosRe10(Arg: String): Byte;
function ClosRe10SetReset(Arg: String): Longint;
function GetClosRe10(var Arg: OpenString): Byte;
function ChangeClosRe10(Arg: String): Byte;
function ClosRe10GetClosRe10(Arg: String): String;
function ClosRe10GetClosRe102(Arg: String): String;
function ClosRe10GetClosRe103(Arg: Byte): Longint;
function ClosRe10GetClosRe104(Arg: Byte): Longint;
function ClosRe10GetClosRe105(Arg: TStr79): Byte;
function SetClosRe10(Arg: String): Byte;
function ClosRe10CloseClose(Arg2: TStr79; Arg: TStr79): Byte;
implementation

{$F+}
function FindClosRe10(Arg: String): Byte;
var
  Temp: TByteArray44;
  Temp2: TByteArray43 absolute Temp;
begin
  FindFirst(Arg, 32, SearchRec(Temp2));                               { Start the directory search. }
  if DosStatus = 0 then
  begin
    FindClosRe10 := 1;
  end
  else
  begin
    FindClosRe10 := 0;
  end;
end;

{$F+}
function ClosRe10SetReset(Arg: String): Longint;
var
  Temp3: TFile;
begin
  Assign(Temp3, Arg);                                                 { Associate the file with its DOS name. }
  Reset(Temp3, 1);
  if IOResult <> 0 then
  begin
    ClosRe10SetReset := -1;
  end
  else
  begin
    {$I+}ClosRe10SetReset := FileSize(Temp3);
    Close(Temp3);
  end;
end;

{$F+}
function GetClosRe10(var Arg: OpenString): Byte;
var
  Value: Byte;
  Temp4: TByteArray20;
  Temp5: TFields2 absolute Temp4;
  Temp6: TFields3 absolute Temp4;
  Temp7: TFields4 absolute Temp4;
  Temp8: TFields5 absolute Temp4;
  Temp9: TFields absolute Temp4;
  Temp10: TFields6 absolute Temp4;
  Value2: Byte absolute Arg;
  Temp11: TFields absolute Arg;
  Temp12: TItems absolute Arg;
begin
  GetClosRe10 := 0;
  Arg := Arg+#0;
  Temp5.v := Seg(Value2);
  Temp6.v := Ofs(Temp11.v);
  Temp7.v := Seg(Value2);
  Temp8.v := Ofs(Temp11.v);
  Temp9.v := 96;
  Intr(33, Registers(Temp4));                                         { Call the DOS services. }
  if Temp10.v and 1 = 1 then
  begin
    Exit;
  end;
  GetClosRe10 := 1;
  Value := 0;
  while (Temp12[Value + 1] <> 0) and (Value < 128) do
  begin
    Inc(Value);
  end;
  Value2 := Value;
end;

{$F+}
function ChangeClosRe10(Arg: String): Byte;
begin
  {$I-}ChDir(StriMessGetStriMess24(StriMessGetStriMess38(Arg)));
  ChangeClosRe10 := Ord(IOResult = 0);                                { Check the file operation. }
end;

{$F+}
function ClosRe10GetClosRe10(Arg: String): String;
var
  Value3: Byte;
  Temp13: TByteArray1;
  Value4: Byte absolute Arg;
  Temp14: TItems absolute Arg;
begin
  Value3 := Value4;
  while (Value3 > 1) and not (Temp14[Value3 - 1] in [58, 92]) do
  begin
    Dec(Value3);
  end;
  ClosRe10GetClosRe10 := Copy(Arg, Value3, 255);                      { Extract the required part of the string. }
end;

{$F+}
function ClosRe10GetClosRe102(Arg: String): String;
var
  Value3: Byte;
  Temp13: TByteArray1;
  Value4: Byte absolute Arg;
  Temp14: TItems absolute Arg;
begin
  Value3 := Value4;
  while (Value3 > 1) and not (Temp14[Value3 - 1] in [58, 92]) do
  begin
    Dec(Value3);
  end;
  ClosRe10GetClosRe102 := Copy(Arg, 1, Value3 - 1);                   { Extract the required part of the string. }
end;

{$F+}
function ClosRe10GetClosRe103(Arg: Byte): Longint;
var
  Dispatch5: TByteArray20;
  Temp15: TFields absolute Dispatch5;
  Temp16: TFields7 absolute Dispatch5;
  Num: Word absolute Dispatch5;
  Temp17: TFields8 absolute Dispatch5;
  Temp18: TFields9 absolute Dispatch5;
begin
  Temp15.v := 54;
  Temp16.v := Arg;
  Intr(33, Registers(Dispatch5));                                     { Call the DOS services. }
  if Num = 65535 then
  begin
    ClosRe10GetClosRe103 := -1;
  end
  else if (Temp17.v = 65535) or (Temp17.v * (Longint(Num) * Temp18.v)=1073725440) then
  begin
    ClosRe10GetClosRe103 := 1;
  end
  else
  begin
    ClosRe10GetClosRe103 := Temp17.v * (Longint(Num) * Temp18.v);
  end;
end;

{$F+}
function ClosRe10GetClosRe104(Arg: Byte): Longint;
var
  Dispatch5: TByteArray20;
  Temp15: TFields absolute Dispatch5;
  Temp16: TFields7 absolute Dispatch5;
  Num: Word absolute Dispatch5;
  Temp19: TFields10 absolute Dispatch5;
  Temp18: TFields9 absolute Dispatch5;
begin
  Temp15.v := 54;
  Temp16.v := Arg;
  Intr(33, Registers(Dispatch5));                                     { Call the DOS services. }
  if Num = 65535 then
  begin
    ClosRe10GetClosRe104 := -1;
  end
  else if (Temp19.v = 65535) or (Temp18.v * (Longint(Num) * Temp19.v)=1073725440) then
  begin
    ClosRe10GetClosRe104 := 1;
  end
  else
  begin
    ClosRe10GetClosRe104 := Temp18.v * (Longint(Num) * Temp19.v);
  end;
end;

{$F+}
function ClosRe10GetClosRe105(Arg: TStr79): Byte;
var
  Value5: Byte;
  Temp20: TByteArray3;
  Num2: Word absolute Temp20;
  Value4: Byte absolute Arg;
  Temp14: TItems absolute Arg;
begin
  Arg := StriMessGetStriMess23(Arg);
  for Value5 := 2 to Value4 do
  begin
    if Temp14[Value5] = 92 then
    begin
      MkDir(Copy(Arg, 1, Value5 - 1));
      Num2 := IOResult;                                               { Check the file operation. }
    end;
  end;
  ClosRe10GetClosRe105 := Ord(Num2 = 0);
end;

{$F+}
function SetClosRe10(Arg: String): Byte;
var
  Temp21: TFile;
begin
  Assign(Temp21, Arg);                                                { Associate the file with its DOS name. }
  Erase(Temp21);
  SetClosRe10 := Ord(IOResult = 0);
end;

{$F+}
function ClosRe10CloseClose(Arg2: TStr79; Arg: TStr79): Byte;
var
  Temp22: TFile;
  Temp23: TFile;
  Num3: Word;
  Num4: Word;
  Temp24: TByteArray1024;
  Value6: Byte absolute Temp24;
begin
  ClosRe10CloseClose := 0;
  Assign(Temp22, Arg2);                                               { Associate the file with its DOS name. }
  Reset(Temp22, 1);
  if IOResult = 0 then
  begin
    Assign(Temp23, Arg);
    Rewrite(Temp23, 1);
    if IOResult <> 0 then
    begin
      Close(Temp22);
      if IOResult = 0 then
      begin
      end;
    end
    else
    begin
      repeat
        BlockRead(Temp22, Value6, 1024, Num3);                        { Read the next block. }
        BlockWrite(Temp23, Value6, Num3, Num4);
      until (Num3 = 0) or (Num4 <> Num3);
      Close(Temp22);
      Close(Temp23);
      if IOResult = 0 then
      begin
        ClosRe10CloseClose := 1;
      end;
    end;
  end;
end;

end.
