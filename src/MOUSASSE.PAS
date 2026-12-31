{ Mouse. }
{$G+,A+}
unit MousAsse;
interface
uses TTypes, TermVars, Dos, TermCnst, OpCrt;
type
  TItems = array[0..64999] of Byte;
  TItems2 = array[0..32499] of Word;
var
  MousArea16Value: Byte absolute MousArea16;
  DownArea4Value: Byte absolute DownArea4;
  MouseKeysValue: Byte absolute MouseKeys;
  MousArea10Value: Byte absolute MousArea10;
  OpCrArea21Value: Byte absolute OpCrArea21;
  OpCrArea22Value: Byte absolute OpCrArea22;
  MousAreaPtr: Pointer absolute MousArea;
  ExitAddress: Longint absolute ExitProc;                         { Previous termination routine }
  MouseBitCountView: TItems absolute MouseBitCount;
  MouseKeysView: TItems2 absolute MouseKeys;
function GetMousAsse: Byte;
function MousAsseGetMousAsse: Word;
procedure UpdateMousAsse;
procedure MousAsseUpdateMousAsse;
procedure MousAsseUpdateMousAsse2(Arg: Byte);
procedure MousAsseUpdateMousAsse3;
procedure MousAsseUpdateMousAsse4;
procedure MousAsseUpdateMousAsse5;
function MousAsseGetMousAsse2: Byte;
procedure MousAsseUpdateMousAsse6;
procedure MousAsseUpdateMousAsse7;
procedure MousAsseUpdateMousAsse8;
procedure MousAsseUpdateMousAsse9;
procedure MousAsseUpdateMousAsse10;
procedure MousAsseUpdateMousAsse15(Arg2: Byte; Arg3: Byte; Arg4: Byte; Arg: Byte);
procedure MousAsseUpdateMousAsse16(Arg3: Word; Arg: Pointer);
procedure MousAsseUpdateMousAsse17;
function MousAsseGetMousAsse3: Word;
function MousAsseGetMousAsse4: Word;
procedure MousAsseUpdateMousAsse18(Arg4: Byte; Arg: Byte);
function MousAsseGetMousAsse5(Arg5: Byte; var Arg6; var Arg3; var Arg): Byte;
procedure LinkMousAsse;
implementation
{$L MousAsse.OBJ}
{$F-} procedure MousAsseUpdateMousAsse11; forward;
{$F-} procedure MousAsseUpdateMousAsse12; forward;
{$F-} procedure MousAsseUpdateMousAsse13; forward;
{$F-} procedure MousAsseUpdateMousAsse14; forward;

{$F+}
function GetMousAsse: Byte;
var
  Temp: TByteArray1;
begin
  if (MousArea8 = 0) or (MousArea16Value = 0) then
  begin
    GetMousAsse := 0;
  end
  else
  begin
    GetMousAsse := Ord(MousArea5 <> 0);
  end;
end;

{$F+}
function MousAsseGetMousAsse: Word;
var
  Value: Byte;
  Value2: Byte;
  Value3: Byte;
  Value4: Byte;
  Temp2: Shortint absolute Value;
  Temp3: Shortint absolute Value2;
begin
  if (MousArea8 = 0) or (MousArea16Value = 0) then
  begin
    MousAsseGetMousAsse := 65535;
  end
  else
  begin
    inline($FB);
    Value := MousArea5;
    while Value = 0 do
    begin
      asm
        int $28
      end;
      Value := MousArea5;
    end;
    if DownArea4Value <> 0 then
    begin
      Value3 := MouseBitCountView[Temp2];
      Value2 := MousArea5;
      while Value2 and Value <> 0 do
      begin
        Value4 := MouseBitCountView[Temp3];
        if Value4 > Value3 then
        begin
          Value := Value2;
          Value3 := Value4;
        end;
        asm
          int $28
        end;
        Value2 := MousArea5;
      end;
    end;
    inline($FA);
    MousAsseGetMousAsse := MouseKeysView[Temp2];
    SetuArea16 := DownArea5;
    EntrArea10 := MouseKeysValue;
    inline($FB);
  end;
end;

{$F+}
procedure UpdateMousAsse;
begin
  if MousArea10Value = 0 then
  begin
    MousAsseUpdateMousAsse9;
  end;
end;

{$F+}
procedure MousAsseUpdateMousAsse;
begin
  if MousArea10Value <> 0 then
  begin
    MousAsseUpdateMousAsse10;
  end;
end;

{$F+}
procedure MousAsseUpdateMousAsse2(Arg: Byte);
begin
  if Arg <> 0 then
  begin
    UpdateMousAsse;
  end
  else
  begin
    MousAsseUpdateMousAsse;
  end;
end;

{$F+}
procedure MousAsseUpdateMousAsse3;
begin
  MousAsseUpdateMousAsse15(1, 1, OpCrArea21Value, OpCrArea22Value);
end;

{$F+}
procedure MousAsseUpdateMousAsse4;
begin
  if (MousArea8 <> 0) and (MousArea16Value = 0) then
  begin
    MousAsseUpdateMousAsse16(127, @MousAsseUpdateMousAsse17);
    MousArea16Value := 1;
  end;
end;

{$F+}
procedure MousAsseUpdateMousAsse5;
begin
  if MousArea16Value <> 0 then
  begin
    MousAsseUpdateMousAsse16(0, nil);
    MousArea16Value := 0;
    MousAreaPtr := nil;
    MousArea3 := 0;
    MousArea4 := 0;
    MousArea5 := 0;
  end;
end;

{$F+}
function MousAsseGetMousAsse2: Byte;
var
  Temp: TByteArray1;
begin
  MousAsseGetMousAsse2 := Ord((KeyReady <> 0) or (GetMousAsse <> 0));
end;

{$F+}
procedure MousAsseUpdateMousAsse6;
begin
  ExitAddress := MousArea15;
  MousAsseUpdateMousAsse8;
end;

{$F+}
procedure MousAsseUpdateMousAsse7;
begin
  MousAsseUpdateMousAsse8;
  if MousArea8 <> 0 then
  begin
    MousAsseUpdateMousAsse3;
    MousArea15 := ExitAddress;
    ExitProc := @MousAsseUpdateMousAsse6;                             { Set the DOS exit procedure. }
  end;
end;

{$F+}
procedure MousAsseUpdateMousAsse8; external;

{$F+}
procedure MousAsseUpdateMousAsse9; external;

{$F+}
procedure MousAsseUpdateMousAsse10; external;

{$F-}
procedure MousAsseUpdateMousAsse11; external;

{$F-}
procedure MousAsseUpdateMousAsse12; external;

{$F-}
procedure MousAsseUpdateMousAsse13; external;

{$F-}
procedure MousAsseUpdateMousAsse14; external;

{$F+}
procedure MousAsseUpdateMousAsse15(Arg2: Byte; Arg3: Byte; Arg4: Byte; Arg: Byte); external;

{$F+}
procedure MousAsseUpdateMousAsse16(Arg3: Word; Arg: Pointer); external;

{$F+}
procedure MousAsseUpdateMousAsse17; external;

{$F+}
function MousAsseGetMousAsse3: Word; external;

{$F+}
function MousAsseGetMousAsse4: Word; external;

{$F+}
procedure MousAsseUpdateMousAsse18(Arg4: Byte; Arg: Byte); external;

{$F+}
function MousAsseGetMousAsse5(Arg5: Byte; var Arg6; var Arg3; var Arg): Byte; external;

procedure LinkMousAsse; begin
ErrorAddr := @MousAsseUpdateMousAsse11;                               { Keep the procedure addresses together. }
ErrorAddr := @MousAsseUpdateMousAsse12;
ErrorAddr := @MousAsseUpdateMousAsse13;
ErrorAddr := @MousAsseUpdateMousAsse14;
end;
end.
