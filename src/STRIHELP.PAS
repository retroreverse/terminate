{ String helpers. }
{$G+,A-,O-}
unit StriHelp;
interface
uses TTypes, TermVars, Dos, TermCnst;
type
  TFields = record x: array[1..1] of Byte; v: Byte end;
  TItems = array[0..64999] of Byte;
var
  CaseFlagsView: TSet32 absolute CaseFlags;
  DosUpperView: TByteArray38 absolute DosUpper;
  StriArea9Value: Byte absolute StriArea9;
  StriArea9Ptr: Pointer absolute StriArea9;
  StriArea9Count: Longint absolute StriArea9;
  FaxCArea26View: TItems absolute FaxCArea26;
function GetStriHelp(Arg: Longint): String;
function ClearStriHelp(Arg2: String; Arg3: Byte; Arg: Byte): String;
function StriHelpGetStriHelp2(Arg2: String; Arg: TStr4): String;
function StriHelpGetStriHelp3(Arg2: String; Arg: TStr4): String;
function StriHelpGetStriHelp4(Arg: String): TStr4;
function StriHelpGetStriHelp5(Arg: String): String;
function StriHelpGetStriHelp6(Arg: String): String;
function StriHelpGetStriHelp7(Arg: String): String;
function StriHelpGetStriHelp8(Arg: String): String;
procedure UpdateStriHelp;
procedure StriHelpUpdateStriHelp;
procedure StriHelpUpdateStriHelp2;
procedure StriHelpUpdateStriHelp4;
function StriHelpGetStriHelp10(Arg: Byte): Byte;
function StriHelpGetStriHelp11(const Arg: String): String;
function StriHelpGetStriHelp12(const Arg: String): String;
procedure StriHelpUpdateStriHelp5(var Arg4; var Arg3; Arg: Word);
procedure LinkStriHelp;
implementation
{$L StriHelp.OBJ}
{$F-} function StriHelpGetStriHelp(Arg3: String; var Arg5): Byte; forward;
{$F-} function StriHelpGetStriHelp9(Arg5: Byte): Byte; forward;
{$F-} procedure StriHelpUpdateStriHelp3; forward;

{$F+}
function GetStriHelp(Arg: Longint): String;
var
  TextBuf: String;
begin
  Str(Arg, TextBuf);                                                  { Convert the number to text. }
  GetStriHelp := TextBuf;
end;

{$F+}
function ClearStriHelp(Arg2: String; Arg3: Byte; Arg: Byte): String;
var
  Temp: TByteArray255;
  Value: Byte;
  Value2: Byte absolute Temp;
  Temp2: TItems absolute Value;
  TextBuf2: String absolute Value;
  Value3: Byte absolute Arg2;
  Temp3: TFields absolute Arg2;
begin
  if Value3 >= Arg then
  begin
    ClearStriHelp := Arg2;
  end
  else
  begin
    Value := Arg;
    StriHelpUpdateStriHelp5(Temp3.v, Value2, Value3);
    if Value3 < 255 then
    begin
      FillChar(Temp2[Succ(Value3)], Arg - Value3, Arg3);              { Initialise the work area. }
    end;
    ClearStriHelp := TextBuf2;
  end;
end;

{$F-}
function StriHelpGetStriHelp(Arg3: String; var Arg5): Byte;
var
  Num: Word;
  Value4: Byte absolute Arg3;
  Temp4: TItems absolute Arg3;
begin
  Word(Arg5) := 0;
  for Num := Value4 downto 1 do
  begin
    if (Temp4[Num] = 46) and (Word(Arg5) = 0) then
    begin
      Word(Arg5) := Num;
    end;
  end;
  { Locate the text in the string. }
  StriHelpGetStriHelp := Ord((Word(Arg5) > 0) and (Pos('\', Copy(Arg3, Word(Arg5) + 1, 64)) = 0));
end;

{$F+}
function StriHelpGetStriHelp2(Arg2: String; Arg: TStr4): String;
var
  Num2: TByteArray2;
  Value5: Byte absolute Num2;
  Value3: Byte absolute Arg2;
begin
  if StriHelpGetStriHelp(Arg2, Value5) <> 0 then
  begin
    StriHelpGetStriHelp2 := Arg2;
  end
  else if Value3 = 0 then
  begin
    StriHelpGetStriHelp2 := '';
  end
  else
  begin
    StriHelpGetStriHelp2 := Arg2+'.'+Arg;
  end;
end;

{$F+}
function StriHelpGetStriHelp3(Arg2: String; Arg: TStr4): String;
var
  Num2: Word;
  Value5: Byte absolute Num2;
  Value3: Byte absolute Arg2;
begin
  if StriHelpGetStriHelp(Arg2, Value5) <> 0 then
  begin
    StriHelpGetStriHelp3 := Copy(Arg2, 1, Num2)+Arg;                  { Extract the required part of the string. }
  end
  else if Value3 = 0 then
  begin
    StriHelpGetStriHelp3 := '';
  end
  else
  begin
    StriHelpGetStriHelp3 := Arg2+'.'+Arg;
  end;
end;

{$F+}
function StriHelpGetStriHelp4(Arg: String): TStr4;
var
  Num3: Word;
  Value6: Byte absolute Num3;
begin
  if StriHelpGetStriHelp(Arg, Value6) <> 0 then
  begin
    StriHelpGetStriHelp4 := Copy(Arg, Num3 + 1, 3);                   { Extract the required part of the string. }
  end
  else
  begin
    StriHelpGetStriHelp4 := '';
  end;
end;

{$F+}
function StriHelpGetStriHelp5(Arg: String): String;
var
  Num3: Word;
  Value7: Byte absolute Arg;
  Temp5: TItems absolute Arg;
begin
  Num3 := Value7 + 1;
  repeat
    Dec(Num3);
  until (Temp5[Num3] in CaseFlagsView) or (Num3 = 0);
  StriHelpGetStriHelp5 := Copy(Arg, Num3 + 1, 64);                    { Extract the required part of the string. }
end;

{$F+}
function StriHelpGetStriHelp6(Arg: String): String;
var
  Value8: Byte;
begin
  Arg := StriHelpGetStriHelp5(Arg);
  Value8 := Pos('.', Arg);
  if Value8 > 0 then
  begin
    Arg := Copy(Arg, 1, Value8 - 1);                                  { Extract the required part of the string. }
  end;
  StriHelpGetStriHelp6 := Arg;
end;

{$F+}
function StriHelpGetStriHelp7(Arg: String): String;
var
  Num3: Word;
  Value7: Byte absolute Arg;
  Temp5: TItems absolute Arg;
  Temp6: TFields absolute Arg;
begin
  Num3 := Value7 + 1;
  repeat
    Dec(Num3);
  until (Temp5[Num3] in CaseFlagsView) or (Num3 = 0);
  if Num3 = 0 then
  begin
    StriHelpGetStriHelp7 := '';
  end
  else if Num3 = 1 then
  begin
    StriHelpGetStriHelp7 := Chr(Temp6.v);
  end
  else if Temp5[Num3] = 92 then
  begin
    if Temp5[Num3 - 1] = 58 then
    begin
      StriHelpGetStriHelp7 := Copy(Arg, 1, Num3);                     { Extract the required part of the string. }
    end
    else
    begin
      StriHelpGetStriHelp7 := Copy(Arg, 1, Num3 - 1);
    end;
  end
  else
  begin
    StriHelpGetStriHelp7 := Copy(Arg, 1, Num3);
  end;
end;

{$F+}
function StriHelpGetStriHelp8(Arg: String): String;
var
  Temp5: TItems absolute Arg;
  Value7: Byte absolute Arg;
begin
  if Temp5[Value7] in CaseFlagsView then
  begin
    StriHelpGetStriHelp8 := Arg;
  end
  else
  begin
    StriHelpGetStriHelp8 := Arg+'\';
  end;
end;

{$F+}
procedure UpdateStriHelp;
begin
  StriArea8 := DosUpperView;
end;

{$F-}
function StriHelpGetStriHelp9(Arg5: Byte): Byte;
begin
  asm
    mov al,byte ptr Arg5
    call dword ptr StriArea9Value
    mov byte ptr @Result,al
  end;
end;

{$F+}
procedure StriHelpUpdateStriHelp;
var
  Value9: Byte;
begin
  UpdateStriHelp;
  StriArea9Ptr := nil;
  StriHelpUpdateStriHelp3;
  if StriArea9Count<>0 then
  begin
    for Value9 := 128 to 165 do
    begin
      FaxCArea26View[Value9] := StriHelpGetStriHelp9(Value9);
    end;
  end;
end;

{$F+}
procedure StriHelpUpdateStriHelp2;
begin
  StriHelpUpdateStriHelp;
end;

{$F-}
procedure StriHelpUpdateStriHelp3; external;

{$F+}
procedure StriHelpUpdateStriHelp4; external;

{$F+}
function StriHelpGetStriHelp10(Arg: Byte): Byte; external;

{$F+}
function StriHelpGetStriHelp11(const Arg: String): String; external;

{$F+}
function StriHelpGetStriHelp12(const Arg: String): String; external;

{$F+}
procedure StriHelpUpdateStriHelp5(var Arg4; var Arg3; Arg: Word); external;

procedure LinkStriHelp; begin
ErrorAddr := @StriHelpGetStriHelp;                                    { Keep the procedure addresses together. }
ErrorAddr := @StriHelpGetStriHelp9;
ErrorAddr := @StriHelpUpdateStriHelp3;
end;
end.
