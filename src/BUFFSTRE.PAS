{ Buffered-stream object. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit BuffStre;
interface
uses Imports;
type
  TObjectView = object
    Fields: record case byte of  { fields }
      255: (x: array[0..11] of byte);  { raw bytes of TObjectView }
      0: (DataView: TFields);  { data view }
      1: (DataWord: word);  { data word }
    end;
    constructor InitBuffStre(Arg3: word);
  end;
  TObjectView2 = object
    Fields: record case byte of  { fields }
      255: (x: array[0..11] of byte);  { raw bytes of TObjectView2 }
      0: (DataView: TFields);  { data view }
      1: (DataWord: word);  { data word }
    end;
    destructor UpdateBuffStre2;
  end;
function GetBuffStre(Arg4: byte; var Arg2): boolean;
function BuffStreGetBuffStre(Arg4: string; var Arg2): boolean;
function BuffStreGetBuffStre2(var Arg3; Arg4: word; var Arg2): word;
function BuffStreGetBuffStre3(var Arg4; var Arg2): boolean;
function BuffStreGetBuffStre4(var Arg3; Arg4: word; var Arg2): word;
procedure UpdateBuffStre(var Arg2);
implementation

{ Initialize the TObjectView instance. }
constructor TObjectView.InitBuffStre(Arg3: word);

begin
  Fields.DataView.f := nil;
  if Arg3>0 then begin
    if Arg3>65000 then begin
      Arg3 := 65000;
    end;
    GetSmalHel3(Fields.DataView.f, Arg3);
    if Fields.DataView.f<>nil then begin
      Fields.DataWord := Arg3;
      UpdateBuffStre(Fields.DataWord);
    end;
  end;
end;


{ Run cleanup for the TObjectView2 instance. }
destructor TObjectView2.UpdateBuffStre2;

begin
  if Fields.DataView.f<>nil then begin
    freemem(Fields.DataView.f, Fields.DataWord);                      { Return the work area to the heap. }
    Fields.DataView.f := nil;
  end;
end;


{ Call PByteArray2 and TFields3 and compute the return value. }
function GetBuffStre(Arg4: byte; var Arg2): boolean;

begin
  if (TFields(Arg2).f<>nil) and (TFields2(Arg2).f<word(Arg2)) then begin
    PByteArray2(TFields(Arg2).f)^[TFields3(Arg2).f] := Arg4;
    inc(TFields3(Arg2).f);
    if TFields3(Arg2).f=word(Arg2) then begin
      TFields3(Arg2).f := 0;
    end;
    inc(TFields2(Arg2).f);
    GetBuffStre := true;
  end else begin
    GetBuffStre := false;
  end;
end;


{ Set the result to false or true. }
function BuffStreGetBuffStre(Arg4: string; var Arg2): boolean;
var
  Value: byte;
  ArgView: byte absolute Arg4;
  ArgView2: TByteArray256 absolute Arg4;

begin
  BuffStreGetBuffStre := false;
  if ArgView>word(Arg2)-TFields2(Arg2).f then begin
    exit;
  end;
  for Value := 1 to ArgView do begin
    if not GetBuffStre(ArgView2[Value], word(Arg2)) then begin
      exit;
    end;
  end;
  BuffStreGetBuffStre := true;
end;


{ Call PByteArray2 and TFields3 and compute the return value. }
function BuffStreGetBuffStre2(var Arg3; Arg4: word; var Arg2): word;
var
  Num: pointer;
  Num2: word;
  Num3: word absolute Num;

begin
  Num2 := 0;
  if TFields(Arg2).f<>nil then begin
    if Arg4>65000 then begin
      Arg4 := 65000;
    end;
    Num := @byte(Arg3);
    while (Num2<Arg4) and (TFields2(Arg2).f<word(Arg2)) do begin
      PByteArray2(TFields(Arg2).f)^[TFields3(Arg2).f] := PByte(Num)^;
      inc(Num3);
      inc(TFields3(Arg2).f);
      if TFields3(Arg2).f=word(Arg2) then begin
        TFields3(Arg2).f := 0;
      end;
      inc(TFields2(Arg2).f);
      inc(Num2);
    end;
  end;
  BuffStreGetBuffStre2 := Num2;
end;


{ Call TFields4 and compute the return value. }
function BuffStreGetBuffStre3(var Arg4; var Arg2): boolean;

begin
  if (TFields(Arg2).f<>nil) and (TFields2(Arg2).f>0) then begin
    byte(Arg4) := PByteArray2(TFields(Arg2).f)^[TFields4(Arg2).f];
    inc(TFields4(Arg2).f);
    if TFields4(Arg2).f=word(Arg2) then begin
      TFields4(Arg2).f := 0;
    end;
    dec(TFields2(Arg2).f);
    BuffStreGetBuffStre3 := true;
  end else begin
    BuffStreGetBuffStre3 := false;
  end;
end;


{ Call move and TFields4 and compute the return value. }
function BuffStreGetBuffStre4(var Arg3; Arg4: word; var Arg2): word;
var
  Temp: TByteArray2;  { temp }
  Num: word;

begin
  if Arg4>TFields2(Arg2).f then begin
    BuffStreGetBuffStre4 := 0;
  end else begin
    if word(Arg2)-TFields4(Arg2).f<Arg4 then begin
      Num := word(Arg2)-TFields4(Arg2).f;
      { Copy the data to the destination. }
      move(PByteArray2(TFields(Arg2).f)^[TFields4(Arg2).f], byte(Arg3), Num);
      move(PByte(TFields(Arg2).f)^, TItems(Arg3)[Num+1], Arg4-Num);
      TFields4(Arg2).f := Arg4-Num;
    end else begin
      move(PByteArray2(TFields(Arg2).f)^[TFields4(Arg2).f], byte(Arg3), Arg4);
      TFields4(Arg2).f := TFields4(Arg2).f+Arg4;
      if Arg4=Num then begin
        TFields3(Arg2).f := TFields4(Arg2).f;
      end;
    end;
    TFields2(Arg2).f := TFields2(Arg2).f-Arg4;
    BuffStreGetBuffStre4 := Arg4;
  end;
end;


{ Call TFields4 and TFields3. }
procedure UpdateBuffStre(var Arg2);

begin
  if TFields(Arg2).f<>nil then begin
    TFields4(Arg2).f := 0;
    TFields3(Arg2).f := 0;
    TFields2(Arg2).f := 0;
  end;
end;

end.
