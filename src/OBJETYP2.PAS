{ Object methods. }
{$G+,A+}
unit ObjeTyp2;
interface
uses TTypes, TermVars, Dos, TermCnst, ArchHand, LzhRese;
type TObjeTyp2Object=object F: array[1..8] of Byte;
  constructor InitObjeTyp2;
  destructor DoneObjeTyp2;
end; PObjeTyp2Object=^TObjeTyp2Object;
type
  PLongint = ^Longint;
  TFields = record x: array[1..4] of Byte; v: Longint end;
  PFields = ^TFields;
  TFields2 = record x: array[1..4] of Byte; v: PArchHandObject end;
  PFields2 = ^TFields2;
  PDataFields = ^PLzhReseObject;
  PByte = ^Byte;
  TFields3 = record x: array[1..4] of Byte; v: Pointer end;
  TFields4 = record x: array[1..1] of Byte; v: Byte end;
  TFields5 = record x: array[1..3] of Byte; v: Byte end;
  TFields6 = record x: array[1..7] of Byte; v: Byte end;
function ClearObjeTyp2(Arg: String; Arg2: Longint; Arg3: Longint; var Arg4): Longint;
function WriteLine(var Arg3; var Arg4): Longint;
procedure UpdateObjeTyp2(Arg2: TStr30; Arg3: Longint; var Arg4);
implementation

{$F+}
constructor TObjeTyp2Object.InitObjeTyp2;
begin
  PLongint(@Self)^ := Longint(New(PLzhReseObject, InitLzhRese));
  PFields(@Self)^.v := Longint(New(PArchHandObject, InitArchHand));
end;

{$F+}
destructor TObjeTyp2Object.DoneObjeTyp2;
begin
  Dispose(PFields2(@Self)^.v, DoneArchHand);                          { Release the heap storage. }
  Dispose(PDataFields(@Self)^, DoneLzhRese);
end;

{$F+}
function ClearObjeTyp2(Arg: String; Arg2: Longint; Arg3: Longint; var Arg4): Longint;
var
  Temp: TByteArray14;
  Value: Byte;
  Temp2: TByteArray3;
  Value2: Byte;
  Temp3: TByteArray1;
  Value3: Byte;
  Value4: Byte;
  Num: Word;
  Total: Longint;
  Value5: Byte absolute Num;
  TextBuf: String absolute Value4;
  Addr: Pointer absolute Total;
  Value6: Byte absolute Arg3;
  Value7: Byte absolute Arg2;
begin
  Num := GetLzhRese(Arg, -1, PByte(Pointer(Arg4))^);
  Total := LzhReseGetLzhRese2(Num, PByte(Pointer(Arg4))^);
  if Total=-1 then
  begin
    Value4 := 10;
    Move(Value5, Value3, 2);                                          { Copy the data to the destination. }
    Move(Value6, Value2, 4);
    Move(Value7, Value, 4);
    UpdateArchHand(TextBuf, PByte(TFields3(Arg4).v)^);
    FillChar(Value4, 4, 0);
    Addr := nil;
  end;
  ClearObjeTyp2 := Total;
end;

{$F+}
function WriteLine(var Arg3; var Arg4): Longint;
var
  Total2: Longint;
  Total3: Longint;
  Dispatch3: Longint;
  Temp4: TStr21;
  Dispatch9: Word;
  Temp5: TStr20 absolute Temp4;
  Temp6: TFields4 absolute Temp4;
  Value8: Byte absolute Dispatch9;
  Temp7: TFields5 absolute Temp4;
  vCb: Byte absolute Total3;
  Temp8: TFields6 absolute Temp4;
  Value9: Byte absolute Dispatch3;
  Value10: Byte absolute Temp4;
begin
  Total2 := 1;
  Temp5 := GetArchHand(PByte(TFields3(Arg4).v)^);
  while (Temp4<>#0#0#0#0#0'###LISTEMPTY###') and (Total2=1) do
  begin
    Move(Temp6.v, Value8, 2);                                         { Copy the data to the destination. }
    Move(Temp7.v, vCb, 4);
    Dispatch3 := LzhReseGetLzhRese2(Dispatch9, PByte(Pointer(Arg4))^);
    if Dispatch3=-1 then
    begin
      Move(Temp8.v, vCb, 4);
      Total2 := 4;
      WriteLn('Unknown label in line ', Total3);
      LzhReseUpdateLzhRese2(PByte(Pointer(Arg4))^);
    end
    else
    begin
      Seek(TFile(Arg3), Total3);                                      { Position the file before the next transfer. }
      Move(Value9, Value10, 4);
      BlockWrite(TFile(Arg3), Value10, 4);
      Temp5 := ArchHandGetArchHand(PByte(TFields3(Arg4).v)^);
    end;
  end;
  WriteLine := Total2;
end;

{$F+}
procedure UpdateObjeTyp2(Arg2: TStr30; Arg3: Longint; var Arg4);
begin
  GetLzhRese(Arg2, Arg3, PByte(Pointer(Arg4))^);
end;

end.
