{ Script label list object. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ScriLabe;
interface
uses Imports;
type
  TObjectView3 = object
    Fields: record case byte of  { fields }
      255: (x: array[0..7] of byte);  { raw bytes of TObjectView3 }
      0: (DataCount: longint);  { data count }
      1: (DataView: TFields);  { data view }
    end;
    constructor InitScriLabe;
  end;
  TObjectView4 = object
    Fields: record case byte of  { fields }
      255: (x: array[0..7] of byte);  { raw bytes of TObjectView4 }
      0: (DataView2: TFields2);  { data view2 }
      1: (DataPtr: pointer);  { data ptr }
    end;
    destructor UpdateScriLabe2;
  end;
function ClearScriLabe(Arg4: string; Arg3: longint; Arg: longint; var Arg2): longint;
function ScriLabeWriteLine(var Arg; var Arg2): longint;
procedure UpdateScriLabe(Arg3: TStr30; Arg: longint; var Arg2);
implementation

{ Initialize the TObjectView3 instance. }
constructor TObjectView3.InitScriLabe;

begin
  Fields.DataCount := longint(new(PObjectView, InitListBase));
  Fields.DataView.f := longint(new(PObjectView2, InitStriList));
end;


{ Run cleanup for the TObjectView4 instance. }
destructor TObjectView4.UpdateScriLabe2;

begin
  UpdateStriList2(1, PByte(Fields.DataView2.f)^);
  UpdateListBase2(1, PByte(Fields.DataPtr)^);
end;


{ Fill the buffer at Value. }
function ClearScriLabe(Arg4: string; Arg3: longint; Arg: longint; var Arg2): longint;
var
  Temp: TByteArray22;  { temp }
  Num: word;
  Total: longint;  { ListBaseGetListBase2 result }
  Value: byte absolute Temp;
  Temp2: TFields3 absolute Temp;
  Temp3: TFields4 absolute Temp;
  Temp4: TFields5 absolute Temp;
  Temp5: TStr21 absolute Temp;

begin
  Num := GetListBase(Arg4, -1, PByte(pointer(Arg2))^);
  Total := ListBaseGetListBase2(Num, PByte(pointer(Arg2))^);
  if Total=(-1) then begin
    Value := 10;
    move(Num, Temp2.f, 2);                                            { Copy the data to the destination. }
    move(Arg, Temp3.f, 4);
    move(Arg3, Temp4.f, 4);
    UpdateStriList(Temp5, PByte(TFields2(Arg2).f)^);
    fillchar(Value, 4, 0);
    Total := 0;
  end;
  ClearScriLabe := Total;
end;


{ Write "Unknown label in line". }
function ScriLabeWriteLine(var Arg; var Arg2): longint;
var
  Total2: longint;  { total2 }
  Total3: longint;  { argument to move }
  Total4: longint;  { ListBaseGetListBase2 result }
  Temp6: TByteArray1;  { temp6 }
  Temp7: TStr20;  { GetStriList result }
  Num2: word;
  Temp8: TFields3 absolute Temp7;
  Temp9: TFields4 absolute Temp7;
  Temp10: TFields5 absolute Temp7;

begin
  Total2 := 1;
  Temp7 := GetStriList(PByte(TFields2(Arg2).f)^);
  while (Temp7<>#0#0#0#0#0'###LISTEMPTY###') and (Total2=1) do begin
    move(Temp8.f, Num2, 2);                                           { Copy the data to the destination. }
    move(Temp9.f, Total3, 4);
    Total4 := ListBaseGetListBase2(Num2, PByte(pointer(Arg2))^);
    if Total4=(-1) then begin
      move(Temp10.f, Total3, 4);
      Total2 := 4;
      writeln(StdOutput, 'Unknown label in line ', Total3);
      ListBaseUpdateListBase2(PByte(pointer(Arg2))^);
    end else begin
      seek(TFields6(Arg), Total3);
      move(Total4, Temp7, 4);                                         { Copy the data to the destination. }
      blockwrite(TFields6(Arg), Temp7, 4);
      Temp7 := StriListGetStriList(PByte(TFields2(Arg2).f)^);
    end;
  end;
  ScriLabeWriteLine := Total2;
end;


{ Call GetListBase. }
procedure UpdateScriLabe(Arg3: TStr30; Arg: longint; var Arg2);

begin
  GetListBase(Arg3, Arg, PByte(pointer(Arg2))^);
end;

end.
