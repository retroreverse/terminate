{ Modem/fax data primitives. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FaxData;
interface
uses Imports;
procedure FaxDataSetStatus(var Arg10; Arg7: TStr20);
procedure FreeFaxData(var Arg7);
procedure FaxDataUpdateFaxData26(Arg6: pointer; Arg7: word);
procedure RunFaxData(Arg10: pointer; Arg6: byte; Arg7: byte);
procedure SetFaxData2(Arg10: pointer; Arg7: pointer);
procedure SetFaxData3(Arg10: pointer; Arg7: string);
procedure SetFaxData4(Arg10: pointer; Arg7: string);
procedure SetFaxData5(Arg10: pointer; Arg7: string);
procedure SetFaxData6(Arg10: pointer; Arg7: TStr79);
procedure SetFaxData7(Arg10: pointer; Arg7: pointer);
procedure SetFaxData8(Arg10: pointer; Arg7: pointer);
procedure SetFaxData9(Arg10: pointer; Arg7: pointer);
function GetFaxData(Arg11: pointer; var Arg12; Arg9: word; var Arg10; var Arg7): byte;
procedure RunFaxData2(Arg12: pointer; Arg13: string; Arg6: TStr79; Arg7: byte);
function GetFaxData2(Arg7: longint): TStr79;
function GetFaxData3(Arg10: pointer; Arg7: TStr20): byte;
function FaxDataCopyText(Arg10: pointer; Arg7: string): string;
procedure FaxDataSetStatus2(Arg8: pointer; Arg9: string; Arg10: TStr79; Arg7: TStr79);
function GetFaxData4(Arg7: pointer): TStr79;
function FaxDataGetFaxData15(Arg7: pointer): word;
function GetFaxData6(Arg11: pointer; var Arg12: openstring; Arg10: longint; Arg7: longint): byte;
function RunFaxData3(Arg7: pointer): TStr79;
implementation

{ Update FieldData, FieldValue, FieldValue2 and call ApMiscUpdateApMisc. }
procedure FaxDataSetStatus(var Arg10; Arg7: TStr20);

begin
  if not GetSmalHel3(pointer(Arg10), 1186) then begin
    ApMiscUpdateApMisc(8);
  end else begin
    with PView(pointer(Arg10))^ do begin
      FieldData := Arg7;
      FieldValue := 0;
      FieldValue2 := 0;
      FieldValue3 := 0;
      FieldValue4 := 0;
      FieldValue5 := 0;
      FieldWord := 0;
      FieldWord2 := 0;
      FieldWord3 := 0;
      FieldValue6 := 0;
      FieldWord4 := DgroArea72;
      FieldWord5 := DgroArea84;
      FieldCount := 0;
      FieldCount2 := longint(@GetFaxData6);
      FieldCount3 := longint(@RunFaxData3);
      FieldCount4 := 0;
      FieldCount5 := 0;
      FieldCount6 := 0;
      FieldCount7 := 0;
      FieldCount8 := 0;
      FieldWord6 := 0;
      FieldValue7 := 0;
    end;
  end;
end;


{ Update Temp, Temp2 and call UpdateSmalHel3. }
procedure FreeFaxData(var Arg7);
var
  Temp: pointer;  { argument to PFields }
  Temp2: pointer;  { PFields result }

begin
  with PView2(pointer(Arg7))^ do begin
    if FieldWord7<>0 then begin
      Temp := FieldPtr;
      while Temp<>nil do begin
        Temp2 := PFields(Temp)^.f;
        UpdateSmalHel3(Temp, 205);
        Temp := Temp2;
      end;
    end;
  end;
  UpdateSmalHel3(pointer(Arg7), 1186);
end;


{ Update FieldWord8. }
procedure FaxDataUpdateFaxData26(Arg6: pointer; Arg7: word);
var
  Temp: TByteArray4;  { temp }

begin
  with PView3(PPointer(Arg6)^)^ do begin
    FieldWord8 := Arg7 and 65535 or FieldWord8;
  end;
end;


{ Call FieldData2. }
procedure RunFaxData(Arg10: pointer; Arg6: byte; Arg7: byte);
var
  Temp: TByteArray4;  { temp }

begin
  with PView4(PPointer(Arg10)^)^ do begin
    if FieldPtr2<>nil then begin
      FieldData2(Arg10, Arg6, Arg7);
    end;
  end;
end;


{ Update FieldCount9. }
procedure SetFaxData2(Arg10: pointer; Arg7: pointer);
var
  Temp: TByteArray4;  { temp }
  ArgView: longint absolute Arg7;

begin
  with PView5(PPointer(Arg10)^)^ do begin
    FieldCount9 := ArgView;
  end;
end;


{ Update FieldText. }
procedure SetFaxData3(Arg10: pointer; Arg7: string);
var
  Idx: TByteArray4;

begin
  with PView6(PPointer(Arg10)^)^ do begin
    FieldText := Arg7;
  end;
end;


{ Update FieldText2. }
procedure SetFaxData4(Arg10: pointer; Arg7: string);
var
  Idx: TByteArray4;

begin
  with PView7(PPointer(Arg10)^)^ do begin
    FieldText2 := Arg7;
  end;
end;


{ Update FieldText3. }
procedure SetFaxData5(Arg10: pointer; Arg7: string);
var
  Idx: TByteArray4;

begin
  with PView8(PPointer(Arg10)^)^ do begin
    FieldText3 := Arg7;
  end;
end;


{ Update FieldData3. }
procedure SetFaxData6(Arg10: pointer; Arg7: TStr79);
var
  Temp3: TByteArray4;  { temp3 }

begin
  with PView9(PPointer(Arg10)^)^ do begin
    FieldData3 := UpdateApmiApmo4(Arg7);
  end;
end;


{ Update FieldCount10. }
procedure SetFaxData7(Arg10: pointer; Arg7: pointer);
var
  Temp: TByteArray4;  { temp }
  ArgView: longint absolute Arg7;

begin
  with PView10(PPointer(Arg10)^)^ do begin
    FieldCount10 := ArgView;
  end;
end;


{ Update FieldCount11. }
procedure SetFaxData8(Arg10: pointer; Arg7: pointer);
var
  Temp: TByteArray4;  { temp }
  ArgView: longint absolute Arg7;

begin
  with PView11(PPointer(Arg10)^)^ do begin
    FieldCount11 := ArgView;
  end;
end;


{ Update FieldCount12. }
procedure SetFaxData9(Arg10: pointer; Arg7: pointer);
var
  Temp: TByteArray4;  { temp }
  ArgView: longint absolute Arg7;

begin
  with PView12(PPointer(Arg10)^)^ do begin
    FieldCount12 := ArgView;
  end;
end;


{ Call TStr79 and compute the return value. }
function GetFaxData(Arg11: pointer; var Arg12; Arg9: word; var Arg10; var Arg7): byte;
var
  Temp4: TByteArray5;  { temp4 }

begin
  with PView13(PPointer(Arg11)^)^ do begin
    if FieldPtr3<>nil then begin
      GetFaxData := lo(FieldData4(Arg11, byte(Arg12), Arg9, TStr79(Arg10), TStr79(Arg7)));
      TStr79(Arg10) := UpdateApmiApmo4(TStr79(Arg10));
      TStr79(Arg7) := UpdateApmiApmo4(TStr79(Arg7));
    end else begin
      GetFaxData := 0;
    end;
  end;
end;


{ Call FieldData5. }
procedure RunFaxData2(Arg12: pointer; Arg13: string; Arg6: TStr79; Arg7: byte);
var
  Temp5: TByteArray4;  { temp5 }

begin
  with PView14(PPointer(Arg12)^)^ do begin
    if FieldPtr4<>nil then begin
      FieldData5(Arg12, Arg13, Arg6, Arg7);
    end;
  end;
end;


{ Compute the result using pjob. }
function GetFaxData2(Arg7: longint): TStr79;
type
  name = string[79];
  getname = function(p: pointer): name;
  prot = record Filler23: array[0..$498] of byte; f: getname end;  { layout padding, prot member f }
  job = record o: ^prot end;
  pjob = ^job;

begin
  with pjob(Arg7)^ do with o^ do
    if @f<>nil then GetFaxData2 := f(pointer(Arg7))
    else GetFaxData2 := 'NONAME.APF';
end;


{ Set the result to lo(FieldData6(Arg10, Arg7)) or 1. }
function GetFaxData3(Arg10: pointer; Arg7: TStr20): byte;
var
  Temp6: TByteArray4;  { temp6 }

begin
  with PView15(PPointer(Arg10)^)^ do begin
    if FieldPtr5<>nil then begin
      GetFaxData3 := lo(FieldData6(Arg10, Arg7));
    end else begin
      GetFaxData3 := 1;
    end;
  end;
end;


{ Update Idx2, Idx, Temp7 and call delete. }
function FaxDataCopyText(Arg10: pointer; Arg7: string): string;
var
  Idx2: integer;
  Idx: integer;
  Temp7: string;  { copy result }
  Temp8: TByteArray4;  { temp8 }
  ArgView: byte absolute Arg7;
  ArgView2: TByteArray256 absolute Arg7;
  Temp9: TFields2 absolute Temp7;
  Value: byte absolute Temp7;

begin
  with PView16(PPointer(Arg10)^)^ do begin
    Idx2 := pos('$', Arg7);                                           { Locate the text in the string. }
    while Idx2>0 do begin
      Idx := Idx2;
      while (ArgView>=Idx) and (ArgView2[Idx]<>32) do begin
        inc(Idx);
      end;
      dec(Idx, Idx2);
      Temp7 := copy(Arg7, Idx2, Idx);
      delete(Arg7, Idx2, Idx);
      case UpdateApmiApmo2(Temp9.f) of
        #68: begin
          Temp7 := GetApFax3;
        end;
        #84: begin
          Temp7 := GetApFax4;
        end;
        #73: begin
          Temp7 := FieldText4;
        end;
        #83: begin
          Temp7 := FieldText5;
        end;
        #80: begin
          if FieldIndex>0 then begin
            if FieldValue8<>0 then begin
              Temp7 := '1';
            end else begin
              str(FieldIndex2+1, Temp7);                              { Convert the number to text. }
            end;
          end else begin
            str(FieldIndex2, Temp7);
          end;
        end;
        #78: begin
          str(FieldIndex3+FieldIndex, Temp7);
        end;
        #70: begin
          Temp7 := FieldText6;
        end;
        #82: begin
          Temp7 := FieldText7;
        end;
      else
        Value := 0;
      end;
      insert(Temp7, Arg7, Idx2);                                      { Insert the text at the requested position. }
      Idx2 := pos('$', Arg7);
    end;
  end;
  FaxDataCopyText := Arg7;
end;


{ Update FieldData7, FieldData8, FieldData9 and call ApMiscUpdateApMisc. }
procedure FaxDataSetStatus2(Arg8: pointer; Arg9: string; Arg10: TStr79; Arg7: TStr79);
var
  Addr: pointer;  { argument to GetSmalHel3 }
  Temp10: TByteArray4;  { temp10 }

begin
  with PView18(PPointer(Arg8)^)^ do begin
    if GetSmalHel3(Addr, 205) then begin
      ApMiscUpdateApMisc(0);
      with PView17(Addr)^ do begin
        FieldData7 := Arg9;
        FieldData8 := Arg10;
        FieldData9 := Arg7;
        FieldCount13 := 0;
      end;
      if FieldPtr6=nil then begin
        FieldPtr6 := Addr;
        FieldPtr7 := Addr;
        FieldPtr8 := Addr;
        FieldWord9 := 1;
      end else begin
        PFields(FieldPtr7)^.f := Addr;
        FieldPtr7 := Addr;
        inc(FieldWord9);
      end;
    end else begin
      ApMiscUpdateApMisc(8);
    end;
  end;
end;


{ Set the result to PFields3(PLongint(Arg7)^)^.f. }
function GetFaxData4(Arg7: pointer): TStr79;
var
  Temp2: TByteArray8;  { temp2 }

begin
  GetFaxData4 := PFields3(PLongint(Arg7)^)^.f;
end;


{ Set the result to PFields4(PPointer(Arg7)^)^.f. }
function FaxDataGetFaxData15(Arg7: pointer): word;
var
  Temp11: TByteArray8;  { temp11 }

begin
  FaxDataGetFaxData15 := PFields4(PPointer(Arg7)^)^.f;
end;


{ Update Arg12, FieldPtr10 and call PStr79. }
function GetFaxData6(Arg11: pointer; var Arg12: openstring; Arg10: longint; Arg7: longint): byte;
var
  Temp11: TByteArray9;  { temp11 }

begin
  with PView20(PPointer(Arg11)^)^ do begin
    if FieldPtr10<>nil then begin
      GetFaxData6 := 1;
      with PView19(FieldPtr10)^ do begin
        Arg12 := FieldText8;
        PStr79(Arg10)^ := FieldText9;
        PStr79(Arg7)^ := FieldText10;
        FieldPtr10 := FieldPtr9;
      end;
    end else begin
      GetFaxData6 := 0;
    end;
  end;
end;


{ Update Temp15, Temp22 and call GetDate. }
function RunFaxData3(Arg7: pointer): TStr79;
var
  Num: word;
  Temp12: TByteArray1;  { temp12 }
  Temp4: TStr2;  { temp4 }
  Temp13: TByteArray1;  { temp13 }
  Temp11: TStr2;  { temp11 }
  Temp14: TByteArray1;  { temp14 }
  Temp15: TStr4;  { temp15 }
  Temp16: string;  { temp16 }
  Temp17: TByteArray2;  { temp17 }
  Temp18: word;  { temp18 }
  Temp19: word;  { temp19 }
  Temp20: TByteArray2;  { temp20 }
  Temp21: TByteArray8;  { temp21 }
  Temp22: TByteArray5 absolute Temp15;

  { Update Temp16, Temp15, Temp22 and call GetDate. }
  procedure FaxDataReadDate(Arg14: word);
  type
    num = string[4];
    obj = record Filler23: array[0..$6B] of byte; dir: string[79] end;  { layout padding, dir }
    job = record o: ^obj end;
    pjob = ^job;
  var
    Temp23: num;  { argument to str }
    Num2: word;

  begin
    str(Arg14: 4, Temp23);                                            { Convert the number to text. }
    for Num2 := 1 to 4 do if Temp23[Num2]=' ' then Temp23[Num2] := '0';
    Temp16 := Temp15+Temp23+'.'+FaxRArea10;
    with pjob(Arg7)^ do with o^ do
      if dir[0]<>#0 then Temp16 := ApmiApmoGetApmiApmo9(dir)+Temp16;
  end;


begin
  with PView21(PPointer(Arg7)^)^ do begin
  end;
  GetDate(Temp17, Temp18, Temp19, Temp20);                            { Read the system date. }
  str(Temp18: 2, Temp4);
  str(Temp19: 2, Temp11);
  Temp15 := Temp4+Temp11;
  for Num := 1 to 4 do begin
    if Temp22[Num]=32 then begin
      Temp22[Num] := 48;
    end;
  end;
  Num := 0;
  repeat
    inc(Num);
    FaxDataReadDate(Num);
  until not CostCompGetCostComp8(Temp16) or (Num=10000);
  if Num<10000 then begin
    FaxDataReadDate(Num);
    RunFaxData3 := Temp16;
  end else begin
    ApMiscUpdateApMisc(4);
    RunFaxData3 := 'NONAME.APF';
  end;
end;

end.
