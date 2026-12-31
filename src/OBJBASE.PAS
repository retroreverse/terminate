{ Object base methods. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ObjBase;
interface
uses Imports;
type
  TObjectView = object
    Fields: record case byte of  { fields }
      255: (x: array[0..23] of byte);  { raw bytes of TObjectView }
      0: (DataValue: byte);  { data value }
      1: (DataView: TFields);  { data view }
      2: (DataView2: TFields2);  { data view2 }
    end;
    constructor InitObjBase;
  end;
function GetObjBase(Arg: char; var Arg2): boolean;
function ObjBaseGetObjBase(Arg: byte; var Arg2): byte;
function ObjBaseGetObjBase2(var Arg2): byte;
implementation

{ Initialize the TObjectView instance. }
constructor TObjectView.InitObjBase;
var
  Temp: TByteArray2;  { temp }

begin
  Fields.DataValue := 0;
  Fields.DataView.f := 0;
  Fields.DataView2.f := 0;
end;


{ Call TFields3 and TFields4 and compute the return value. }
function GetObjBase(Arg: char; var Arg2): boolean;
var
  Temp: TByteArray1;  { temp }
  Idx: integer;
  Num: word;
  Value: byte absolute Idx;

begin
  if Arg in ['0'..'9'] then begin
    TFields3(Arg2).f := TFields3(Arg2).f+Arg;
    TFields4(Arg2).f := Arg;
    GetObjBase := true;
  end else begin
    if (TFields(Arg2).f>0) or ((Arg=';') or (TFields4(Arg2).f=';')) then begin
      if TFields(Arg2).f>0 then begin
        val(TFields3(Arg2).f, Idx, Num);                              { Read the number and return the error position. }
        if Num<>0 then begin
          Idx := 0;
        end;
        if Idx<0 then begin
          Idx := 0;
        end else if Idx>255 then begin
          Idx := 255;
        end;
        TFields(Arg2).f := 0;
      end else begin
        Idx := 0;
      end;
      if byte(Arg2)<16 then begin
        TFields5(Arg2).f[byte(Arg2)] := Value;
        inc(byte(Arg2));
      end;
    end;
    TFields4(Arg2).f := Arg;
    GetObjBase := Arg=';';
  end;
end;


{ Set the result to TFields5(Arg2).f[Arg-1] or 0. }
function ObjBaseGetObjBase(Arg: byte; var Arg2): byte;

begin
  if (Arg>=1) and (Arg<=byte(Arg2)) then begin
    ObjBaseGetObjBase := TFields5(Arg2).f[Arg-1];
  end else begin
    ObjBaseGetObjBase := 0;
  end;
end;


{ Return byte(Arg2). }
function ObjBaseGetObjBase2(var Arg2): byte;

begin
  ObjBaseGetObjBase2 := byte(Arg2);
end;

end.
