{ DOS utilities. }
{$G+,A+}
unit DosUti19;
interface
uses TTypes, TermVars, Dos, TermCnst, StriMess;
var
  DosUAreaValue: Byte absolute DosUArea;
function DosUti19GetDosUti19(Arg: Byte): String;
implementation

{$F+}
function DosUti19GetDosUti19(Arg: Byte): String;
var
  TextBuf: String;
  Value: Byte;
  Temp: TByteArray1;
  {$F+}
  function GetDosUti19(InnerArg: Byte): Byte;
  var
    Temp2: TByteArray1;
  begin
    if InnerArg = 1 then
    begin
      InnerArg := 4;
    end
    else if InnerArg = 3 then
    begin
      InnerArg := 6;
    end
    else if InnerArg = 4 then
    begin
      InnerArg := 1;
    end
    else if InnerArg = 6 then
    begin
      InnerArg := 3;
    end;
    GetDosUti19 := InnerArg;
  end;

begin
  TextBuf := #27'[0;';
  if Arg and 8 = 8 then
  begin
    TextBuf := TextBuf+'1;';
  end;
  if Arg and 128 = 128 then
  begin
    TextBuf := TextBuf+'5;';
  end;
  Value := 0;
  if Arg and 1 = 1 then
  begin
    Value := Value + 1;
  end;
  if Arg and 2 = 2 then
  begin
    Value := Value + 2;
  end;
  if Arg and 4 = 4 then
  begin
    Value := Value + 4;
  end;
  Value := GetDosUti19(Value);
  Value := Value + 30;
  TextBuf := TextBuf+StriMessGetStriMess2(Value);
  Value := 0;
  if Arg and 16 = 16 then
  begin
    Value := Value + 1;
  end;
  if Arg and 32 = 32 then
  begin
    Value := Value + 2;
  end;
  if Arg and 64 = 64 then
  begin
    Value := Value + 4;
  end;
  if (DosUAreaValue = 0) and (Value = 0) then
  begin
    TextBuf := TextBuf+'m';
  end
  else
  begin
    Value := GetDosUti19(Value);
    Value := Value + 40;
    TextBuf := TextBuf+';'+StriMessGetStriMess2(Value)+'m';
  end;
  DosUti19GetDosUti19 := TextBuf;
end;

end.
