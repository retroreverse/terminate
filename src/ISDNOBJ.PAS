{ ISDN object. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit IsdnObj;
interface
uses Imports;
type
  TObjectView = object
    Fields: record case byte of  { fields }
      255: (x: array[0..1019] of byte);  { raw bytes of TObjectView }
      0: (DataValue: byte);  { data value }
    end;
    constructor InitIsdnObj;
  end;
procedure ClearIsdnObj(var Arg);
procedure UpdateIsdnObj(Arg2: byte; Arg3: byte; Arg4: byte; var Arg);
function GetIsdnObj(Arg3: byte; Arg4: byte; var Arg): byte;
procedure IsdnObjClearIsdnObj(Arg5: byte; Arg2: byte; Arg3: byte; Arg4: byte; var Arg);
procedure IsdnObjUpdateIsdnObj(Arg5: byte; Arg2: byte; Arg3: byte; Arg4: byte; var Arg);
implementation

{ Initialize the TObjectView instance. }
constructor TObjectView.InitIsdnObj;

begin
  ClearIsdnObj(Fields.DataValue);
end;


{ Call fillchar. }
procedure ClearIsdnObj(var Arg);

begin
  fillchar(byte(Arg), 1020, 0);                                       { Initialise the work area. }
end;


{ Call TFields. }
procedure UpdateIsdnObj(Arg2: byte; Arg3: byte; Arg4: byte; var Arg);
var
  Value: byte;
  Value2: byte;

begin
  if (Arg2<1) or ((Arg2>136) or ((Arg3<1) or (Arg3>60))) then begin
    exit;
  end;
  dec(Arg2);
  Value := Arg2 shr 3;
  Value2 := 1 shl (Arg2-Value shl 3);
  inc(Value);
  if Arg4<>0 then begin
    TFields(Arg).f[Arg3][Value] := TFields(Arg).f[Arg3][Value] or Value2;
  end else begin
    TFields(Arg).f[Arg3][Value] := TFields(Arg).f[Arg3][Value] and not Value2;
  end;
end;


{ Apply dec to Arg3. }
function GetIsdnObj(Arg3: byte; Arg4: byte; var Arg): byte;
var
  Value2: byte;
  Value3: byte;

begin
  GetIsdnObj := 0;
  if (Arg3<1) or ((Arg3>136) or ((Arg4<1) or (Arg4>60))) then begin
    exit;
  end;
  dec(Arg3);
  Value2 := Arg3 shr 3;
  Value3 := Arg3-Value2 shl 3;
  Value3 := 1 shl Value3;
  GetIsdnObj := TFields(Arg).f[Arg4][Value2+1] and Value3;
end;


{ Dispatch on Arg4 and call TItems2, fillchar. }
procedure IsdnObjClearIsdnObj(Arg5: byte; Arg2: byte; Arg3: byte; Arg4: byte; var Arg);
var
  Value: byte;

begin
  if (Arg5<1) or ((Arg5>Arg2) or ((Arg2<1) or (Arg2>60))) then begin
    exit;
  end;
  if Arg3+Arg5>Arg2 then begin
    Arg3 := Arg2-Arg5;
  end;
  case Arg4 of
    1: begin
      for Value := Arg5 to Arg2-Arg3 do begin
        TItems2(Arg)[Value] := TItems2(Arg)[Value+Arg3];
      end;
      fillchar(TItems3(Arg)[Arg2-Arg3+1], Arg3*17, 0);                { Initialise the work area. }
    end;
    2: begin
      for Value := Arg2 downto Arg5+Arg3 do begin
        TItems2(Arg)[Value] := TItems2(Arg)[Value-Arg3];
      end;
      fillchar(TItems3(Arg)[Arg5], Arg3*17, 0);
    end;
  end;
end;


{ Dispatch on Arg4 and call UpdateIsdnObj. }
procedure IsdnObjUpdateIsdnObj(Arg5: byte; Arg2: byte; Arg3: byte; Arg4: byte; var Arg);
var
  Value: byte;

begin
  if (Arg5<1) or ((Arg5>136) or ((Arg2<1) or (Arg2>60))) then begin
    exit;
  end;
  if Arg3+Arg5>136 then begin
    Arg3 := 136-Arg5;
  end;
  case Arg4 of
    3: begin
      for Value := Arg5 to 136 do begin
        UpdateIsdnObj(Value, Arg2, GetIsdnObj(Value+Arg3, Arg2, byte(Arg)), byte(Arg));
      end;
      for Value := 136-Arg3+1 to 136 do begin
        UpdateIsdnObj(Value, Arg2, 0, byte(Arg));
      end;
    end;
    4: begin
      for Value := 136 downto Arg5+Arg3 do begin
        UpdateIsdnObj(Value, Arg2, GetIsdnObj(Value-Arg3, Arg2, byte(Arg)), byte(Arg));
      end;
      for Value := Arg5 to Arg5+Arg3-1 do begin
        UpdateIsdnObj(Value, Arg2, 0, byte(Arg));
      end;
    end;
  end;
end;

end.
