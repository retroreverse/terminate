{ Fax table builder. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FaxTabl;
interface
uses Imports;
function GetFaxTabl(Arg3: TStr128): boolean;
function FaxTablSetReset(Arg3: TStr128): longint;
function FaxTablGetFaxTabl(var Arg3): boolean;
function ChangeFaxTabl(Arg3: TStr128): boolean;
function FaxTablGetFaxTabl2(Arg3: TStr128): TStr128;
function FaxTablGetFaxTabl3(Arg3: TStr128): TStr128;
function FaxTablGetFaxTabl4(Arg3: byte): longint;
function FaxTablGetFaxTabl5(Arg3: byte): longint;
function FaxTablGetFaxTabl6(Arg3: TStr79): boolean;
function SetFaxTabl(Arg3: string): boolean;
function FaxTablCloseClose(Arg2: TStr79; Arg3: TStr79): boolean;
implementation

{ Call FindFirst and compute the return value. }
function GetFaxTabl(Arg3: TStr128): boolean;
var
  Temp: TByteArray44;  { argument to FindFirst }

begin
  FindFirst(Arg3, 32, Temp);                                          { Start the directory search. }
  if DosStatus=0 then begin
    GetFaxTabl := true;
  end else begin
    GetFaxTabl := false;
  end;
end;


{ Associate a path with Temp3. }
function FaxTablSetReset(Arg3: TStr128): longint;
var
  Temp2: TByteArray128;  { temp2 }
  Temp3: TFields absolute Temp2;  { file used by FaxTablSetReset }

begin
  assign(Temp3, Arg3);                                                { Associate the file with its DOS name. }
  reset(Temp3, 1);
  if ioresult<>0 then begin
    FaxTablSetReset := -1;
  end else begin
    {$I+}FaxTablSetReset := filesize(Temp3); {$I-}
    {$I+}close(Temp3); {$I-}
  end;
end;


{ Call TStr128 and Intr and compute the return value. }
function FaxTablGetFaxTabl(var Arg3): boolean;
var
  Value: byte;
  Num: word;
  Num2: word;
  Num3: word;
  Num4: word;
  Num5: word;
  Num6: TByteArray10;
  Temp4: TFields2 absolute Num6;

begin
  FaxTablGetFaxTabl := false;
  TStr128(Arg3) := TStr128(Arg3)+#0;
  Num3 := seg(TStr128(Arg3));
  Num5 := ofs(TFields2(Arg3).f);
  Num2 := seg(TStr128(Arg3));
  Num4 := ofs(TFields2(Arg3).f);
  Temp4.f := 96;
  Intr(33, Num6);                                                     { Call the DOS services. }
  if Num and 1=1 then begin
    exit;
  end;
  FaxTablGetFaxTabl := true;
  Value := 0;
  while (TByteArray2(Arg3)[Value+1]<>0) and (Value<128) do begin
    inc(Value);
  end;
  byte(Arg3) := Value;
end;


{ Return ioresult=0. }
function ChangeFaxTabl(Arg3: TStr128): boolean;

begin
  chdir(StripBackslash(ExpandEnv(Arg3)));                             { Change working directory. }
  ChangeFaxTabl := ioresult=0;
end;


{ Return copy(Arg3, Value2, 255). }
function FaxTablGetFaxTabl2(Arg3: TStr128): TStr128;
var
  Value2: byte;
  ArgView: byte absolute Arg3;
  ArgView2: TByteArray129 absolute Arg3;

begin
  Value2 := ArgView;
  while (Value2>1) and not (ArgView2[Value2-1] in [58, 92]) do begin
    dec(Value2);
  end;
  FaxTablGetFaxTabl2 := copy(Arg3, Value2, 255);                      { Extract the required part of the string. }
end;


{ Return copy(Arg3, 1, Value2-1). }
function FaxTablGetFaxTabl3(Arg3: TStr128): TStr128;
var
  Value2: byte;
  ArgView: byte absolute Arg3;
  ArgView2: TByteArray129 absolute Arg3;

begin
  Value2 := ArgView;
  while (Value2>1) and not (ArgView2[Value2-1] in [58, 92]) do begin
    dec(Value2);
  end;
  FaxTablGetFaxTabl3 := copy(Arg3, 1, Value2-1);                      { Extract the required part of the string. }
end;


{ Call Intr and compute the return value. }
function FaxTablGetFaxTabl4(Arg3: byte): longint;
var
  Temp5: TByteArray12;  { temp5 }
  Value3: word;
  Num7: word;
  Num6: TByteArray2;
  Num8: word;
  Temp6: TFields2 absolute Num8;
  Value4: byte absolute Value3;

begin
  Temp6.f := 54;
  Value4 := Arg3;
  Intr(33, Num8);                                                     { Call the DOS services. }
  if Num8=65535 then begin
    FaxTablGetFaxTabl4 := -1;
  end else if (Value3=65535) or (Value3*(longint(Num8)*Num7)=1073725440) then begin
    FaxTablGetFaxTabl4 := 1;
  end else begin
    FaxTablGetFaxTabl4 := Value3*(longint(Num8)*Num7);
  end;
end;


{ Call Intr and compute the return value. }
function FaxTablGetFaxTabl5(Arg3: byte): longint;
var
  Temp5: TByteArray12;  { temp5 }
  Value5: byte;
  Value3: byte;
  Num7: word;
  Num6: word;
  Num8: word;
  Temp6: TFields2 absolute Num8;

begin
  Temp6.f := 54;
  Value3 := Arg3;
  Intr(33, Num8);                                                     { Call the DOS services. }
  if Num8=65535 then begin
    FaxTablGetFaxTabl5 := -1;
  end else if (Num6=65535) or (Num7*(longint(Num8)*Num6)=1073725440) then begin
    FaxTablGetFaxTabl5 := 1;
  end else begin
    FaxTablGetFaxTabl5 := Num7*(longint(Num8)*Num6);
  end;
end;


{ Call mkdir and compute the return value. }
function FaxTablGetFaxTabl6(Arg3: TStr79): boolean;
var
  Value6: byte;
  Temp7: TByteArray1;  { temp7 }
  Num9: word;
  ArgView: byte absolute Arg3;
  ArgView2: TByteArray80 absolute Arg3;

begin
  Arg3 := AddBackslash(Arg3);
  for Value6 := 2 to ArgView do begin
    if ArgView2[Value6]=92 then begin
      mkdir(copy(Arg3, 1, Value6-1));
      Num9 := ioresult;                                               { Check the file operation. }
    end;
  end;
  FaxTablGetFaxTabl6 := Num9=0;
end;


{ Return ioresult=0. }
function SetFaxTabl(Arg3: string): boolean;
var
  Temp8: TByteArray128;  { temp8 }
  Temp9: TFields absolute Temp8;  { file used by SetFaxTabl }

begin
  assign(Temp9, Arg3);                                                { Associate the file with its DOS name. }
  erase(Temp9);
  SetFaxTabl := ioresult=0;
end;


{ Read a block from Temp13. }
function FaxTablCloseClose(Arg2: TStr79; Arg3: TStr79): boolean;
var
  Temp10: TByteArray128;  { temp10 }
  Temp11: TByteArray128;  { temp11 }
  Num10: word;
  Num11: word;
  Temp12: TByteArray1024;  { argument to blockread }
  Temp13: TFields absolute Temp10;  { file used by FaxTablCloseClose }
  Temp14: TFields absolute Temp11;  { file used by FaxTablCloseClose }

begin
  FaxTablCloseClose := false;
  assign(Temp13, Arg2);                                               { Associate the file with its DOS name. }
  reset(Temp13, 1);
  if ioresult=0 then begin
    assign(Temp14, Arg3);
    rewrite(Temp14, 1);
    if ioresult<>0 then begin
      close(Temp13);
      if ioresult=0 then begin
      end;
    end else begin
      repeat
        blockread(Temp13, Temp12, 1024, Num10);                       { Read the next block. }
        blockwrite(Temp14, Temp12, Num10, Num11);
      until (Num10=0) or (Num11<>Num10);
      close(Temp13);
      close(Temp14);
      if ioresult=0 then begin
        FaxTablCloseClose := true;
      end;
    end;
  end;
end;

end.
