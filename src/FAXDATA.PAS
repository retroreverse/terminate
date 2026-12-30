{ Modem/fax data primitives. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FaxData;
interface
uses TTypes;
procedure FaxDataSetStatus(var Arg; Arg2: TStr20);
procedure FreeFaxData(var Arg);
procedure SetFaxData(Arg: pointer; Arg2: word);
procedure RunFaxData(Arg: pointer; Arg2: byte; Arg3: byte);
procedure SetFaxData2(Arg: pointer; Arg2: pointer);
procedure SetFaxData3(Arg: pointer; Arg2: string);
procedure SetFaxData4(Arg: pointer; Arg2: string);
procedure SetFaxData5(Arg: pointer; Arg2: string);
procedure SetFaxData6(Arg: pointer; Arg2: TStr79);
procedure SetFaxData7(Arg: pointer; Arg2: pointer);
procedure SetFaxData8(Arg: pointer; Arg2: pointer);
procedure SetFaxData9(Arg: pointer; Arg2: pointer);
function GetFaxData(Arg: pointer; var Arg2; Arg3: word; var Arg4; var Arg5): byte;
procedure RunFaxData2(Arg: pointer; Arg2: string; Arg3: TStr79; Arg4: byte);
function GetFaxData2(Arg: pointer): TStr79;
function GetFaxData3(Arg: pointer; Arg2: TStr20): byte;
function FaxDataCopyText(Arg: pointer; Arg2: string): string;
procedure FaxDataSetStatus2(Arg: pointer; Arg2: string; Arg3: TStr79; Arg4: TStr79);
function GetFaxData4(Arg: pointer): TStr79;
function GetFaxData5(Arg: pointer): word;
function GetFaxData6(var Arg; var Arg2: openstring; var Arg3; var Arg4): byte;
function RunFaxData3(var Arg): TStr79;
implementation
uses Dos, Overlay, TermCnst, TermVars, ApFax, FileAttr, ApMisc, HeapUtil, StrCase;
type
  TDataFields=record case byte of 0: (p: array[0..185] of byte; v: string) end; PField=^TDataFields;
  TDataFields2=record case byte of 0: (p: array[0..200] of byte; v: longint) end; PField2=^TDataFields2;
  TDataFields3=record case byte of 0: (p: array[0..11] of byte; v: word) end; PField3=^TDataFields3;
  THandler=function(Arg6: longint; Arg: pointer; Arg2: word; Arg3: pointer; Arg4: pointer): byte;
  THandler2=procedure(Arg6: longint; Arg: pointer; Arg2: pointer; Arg3: byte);
  THandler3=function(Arg6: longint): string;
  TFields=record case byte of 0: (Buf190: array[0..42] of byte; Temp: TStr20); 1: (Buf191: array[0..394] of byte;
Val: byte); 2: (Buf192: array[0..265] of byte; Val2: byte); 3: (Buf193: array[0..650] of byte; Val3: byte); 4: (
  Buf194: array[0..105] of byte; Val4: byte); 5: (Buf195: array[0..906] of byte; Val5: byte); 6: (Buf196: array[0..15] of
  byte;
Num6: word); 7: (Buf197: array[0..17] of byte; Num7: word); 8: (Buf198: array[0..19] of byte; Num8: word); 9: (
  Buf199: array[0..41] of byte; Val6: byte); 10: (Buf200: array[0..1] of byte; Num9: word); 11: (Buf201: array[0..7] of
  byte;
Num10: word); 12: (Buf202: array[0..1162] of byte; Total8: longint); 13: (Buf203: array[0..1166] of byte; Addr: pointer);
14: (Buf204: array[0..1174] of byte; Addr2: pointer); 15: (Buf205: array[0..1170] of byte; Total9: longint); 16: (
  Buf206: array[0..1178] of byte; Total10: longint); 17: (Buf207: array[0..29] of byte; Total11: longint); 18: (
  Buf208: array[0..33] of byte; Total12: longint); 19: (Buf209: array[0..37] of byte; Total13: longint); 20: (Buf210:
  array[0..13]
of byte; Num11: word); 21: (Buf211: array[0..63] of byte; Val7: byte) end; PFields=^TFields;
  TFields2=record case byte of 0: (Buf190: array[0..13] of byte; Num11: word); 1: (Buf191: array[0..29] of byte;
Total11: longint) end; PFields2=^TFields2;
  TFields3=record case byte of 0: (Buf190: array[0..7] of byte; Num10: word) end; PFields3=^TFields3;
  TFields4=record case byte of 0: (Buf190: array[0..1162] of byte; Total8: longint); 1: (Buf191: array[0..1162] of byte;
Temp2: TCallBack10) end; PFields4=^TFields4;
  TFields5=record case byte of 0: (Buf190: array[0..1162] of byte; Total8: longint) end; PFields5=^TFields5;
  TFields6=record case byte of 0: (Addr3: pointer) end; PFields6=^TFields6;
  TFields7=record case byte of 0: (Buf212: array[0..394] of byte; Temp3: string) end; PFields7=^TFields7;
  TFields8=record case byte of 0: (Addr3: pointer) end; PFields8=^TFields8;
  TFields9=record case byte of 0: (Buf212: array[0..650] of byte; Temp4: string) end; PFields9=^TFields9;
  TFields10=record case byte of 0: (Addr3: pointer) end; PFields10=^TFields10;
  TFields11=record case byte of 0: (Buf212: array[0..906] of byte; Temp5: string) end; PFields11=^TFields11;
  TFields12=record case byte of 0: (Addr3: pointer) end; PFields12=^TFields12;
  TFields13=record case byte of 0: (Buf212: array[0..105] of byte; Temp6: TStr79) end; PFields13=^TFields13;
  TFields14=record case byte of 0: (Buf190: array[0..1170] of byte; Total9: longint) end; PFields14=^TFields14;
  TFields15=record case byte of 0: (Buf190: array[0..1174] of byte; Total14: longint) end; PFields15=^TFields15;
  TFields16=record case byte of 0: (Buf190: array[0..1178] of byte; Total10: longint) end; PFields16=^TFields16;
  TFields17=record case byte of 0: (Addr3: pointer) end; PFields17=^TFields17;
  TFields18=record case byte of 0: (Buf212: array[0..1166] of byte; Total15: longint); 1: (Buf213: array[0..1166] of byte;
Temp7: THandler) end; PFields18=^TFields18;
  TFields19=record case byte of 0: (Addr3: pointer) end; PFields19=^TFields19;
  TFields20=record case byte of 0: (Buf212: array[0..1170] of byte; Total16: longint); 1: (Buf213: array[0..1170] of byte;
Temp8: THandler2) end; PFields20=^TFields20;
  TFields21=record case byte of 0: (Buf190: array[0..1174] of byte; Total14: longint); 1: (Buf191: array[0..1174] of byte;
Temp9: THandler3) end; PFields21=^TFields21;
  TFields22=record case byte of 0: (Addr3: pointer) end; PFields22=^TFields22;
  TFields23=record case byte of 0: (Buf212: array[0..1178] of byte; Total17: longint); 1: (Buf213: array[0..1178] of byte;
Temp10: TCallBack11) end; PFields23=^TFields23;
  TFields24=record case byte of 0: (Addr3: pointer) end; PFields24=^TFields24;
  TFields25=record case byte of 0: (Buf212: array[0..42] of byte; Temp11: string); 1: (Buf213: array[0..394] of byte;
Temp3: string); 2: (Buf214: array[0..19] of byte; Idx: integer); 3: (Buf215: array[0..0] of byte; Val8: byte); 4: (
  Buf216: array[0..15] of byte; Idx2: integer); 5: (Buf217: array[0..17] of byte; Idx3: integer); 6: (Buf218:
  array[0..906] of
byte; Temp5: string); 7: (Buf219: array[0..650] of byte; Temp4: string) end; PFields25=^TFields25;
  TFields26=record case byte of 0: (Addr3: pointer) end; PFields26=^TFields26;
  TFields27=record case byte of 0: (Buf212: array[0..29] of byte; Total18: longint); 1: (Buf213: array[0..33] of byte;
Total19: longint); 2: (Buf214: array[0..37] of byte; Total20: longint); 3: (Buf215: array[0..13] of byte; Num12: word)
  end;
  PFields27=^TFields27;
  TFields28=record case byte of 0: (Temp12: TStr40); 1: (Buf220: array[0..40] of byte; Temp13: TStr79); 2: (Buf221:
  array[0..120]
of byte; Temp14: TStr79); 3: (Buf222: array[0..200] of byte; Total21: longint) end; PFields28=^TFields28;
  TFields29=record case byte of 0: (Addr3: pointer) end; PFields29=^TFields29;
  TFields30=record case byte of 0: (Buf212: array[0..37] of byte; Total20: longint); 1: (Buf213: array[0..37] of byte;
Addr4: pointer) end; PFields30=^TFields30;
  TFields31=record case byte of 0: (Temp15: string); 1: (Buf220: array[0..40] of byte; Temp16: string); 2: (
  Buf221: array[0..120] of byte; Temp17: string); 3: (Buf222: array[0..200] of byte; Total21: longint) end;
  PFields31=^TFields31;
  TFields32=record case byte of 0: (Addr3: pointer) end; PFields32=^TFields32;
  TFields33=record case byte of 0: (Buf212: array[0..105] of byte; Val9: byte); 1: (Buf213: array[0..105] of byte;
Temp18: string) end; PFields33=^TFields33;
  TFields34=record case byte of 0: (Val10: byte) end; PFields34=^TFields34;
{ Check the result of the port operation. }
procedure FaxDataSetStatus(var Arg; Arg2: TStr20);
begin
  if TryGetMem(Arg, 1183)=0 then begin
    SetPortStatus(8);
  end else begin
    with PFields(pointer(Arg))^ do begin
      Temp := Arg2;
      Val := 0;
      Val2 := 0;
      Val3 := 0;
      Val4 := 0;
      Val5 := 0;
      Num6 := 0;
      Num7 := 0;
      Num8 := 0;
      Val6 := 0;
      Num9 := FaxDNum2;
      Num10 := FaxDNum3;
      Total8 := 0;
      Addr := @GetFaxData6;
      Addr2 := @RunFaxData3;
      Total9 := 0;
      Total10 := 0;
      Total11 := 0;
      Total12 := 0;
      Total13 := 0;
      Num11 := 0;
      Val7 := 0;
    end;
  end;
end;
{ Free fax data. }
procedure FreeFaxData(var Arg);
var
  Total22: array[1..4] of byte;
  Val11: byte absolute Total22;
  Total23: longint absolute Total22;
  Buf223: array[1..4] of byte;
  Total24: longint absolute Buf223;
begin
  with PFields2(pointer(Arg))^ do begin
    if Num11<>0 then begin
      Total23 := Total11;
      while Total23<>0 do begin
        Total24 := PField2(Total23)^.v;
        ReleaseMem(Val11, 205);
        Total23 := Total24;
      end;
    end;
  end;
  ReleaseMem(Arg, 1183);
end;
{ Set the fax data. }
procedure SetFaxData(Arg: pointer; Arg2: word);
var
  Arg7: array[1..4] of byte;
begin
  with PFields3(PPointerAt0(longint(Arg))^)^ do begin
    Num10 := (Arg2 and 65535) or Num10;
  end;
end;
{ Call the fax data. }
procedure RunFaxData(Arg: pointer; Arg2: byte; Arg3: byte);
var
  Arg7: array[1..4] of byte;
begin
  with PFields4(PPointerAt0(longint(Arg))^)^ do begin
    if Total8<>0 then begin
      Temp2(longint(Arg), Arg2, Arg3);
    end;
  end;
end;
{ Set the fax data. }
procedure SetFaxData2(Arg: pointer; Arg2: pointer);
var
  Arg7: array[1..4] of byte;
begin
  with PFields5(PPointerAt0(longint(Arg))^)^ do begin
    Total8 := longint(Arg2);
  end;
end;
{ Set the fax data. }
procedure SetFaxData3(Arg: pointer; Arg2: string);
begin
  with PFields6(Arg)^ do begin
    with PFields7(Addr3)^ do begin
      Temp3 := Arg2;
    end;
  end;
end;
{ Set the fax data. }
procedure SetFaxData4(Arg: pointer; Arg2: string);
begin
  with PFields8(Arg)^ do begin
    with PFields9(Addr3)^ do begin
      Temp4 := Arg2;
    end;
  end;
end;
{ Set the fax data. }
procedure SetFaxData5(Arg: pointer; Arg2: string);
begin
  with PFields10(Arg)^ do begin
    with PFields11(Addr3)^ do begin
      Temp5 := Arg2;
    end;
  end;
end;
{ Set the fax data. }
procedure SetFaxData6(Arg: pointer; Arg2: TStr79);
begin
  with PFields12(Arg)^ do begin
    with PFields13(Addr3)^ do begin
      Temp6 := UpperText(Arg2);
    end;
  end;
end;
{ Set the fax data. }
procedure SetFaxData7(Arg: pointer; Arg2: pointer);
var
  Arg7: array[1..4] of byte;
begin
  with PFields14(PPointerAt0(longint(Arg))^)^ do begin
    Total9 := longint(Arg2);
  end;
end;
{ Set the fax data. }
procedure SetFaxData8(Arg: pointer; Arg2: pointer);
var
  Arg7: array[1..4] of byte;
begin
  with PFields15(PPointerAt0(longint(Arg))^)^ do begin
    Total14 := longint(Arg2);
  end;
end;
{ Set the fax data. }
procedure SetFaxData9(Arg: pointer; Arg2: pointer);
var
  Arg7: array[1..4] of byte;
begin
  with PFields16(PPointerAt0(longint(Arg))^)^ do begin
    Total10 := longint(Arg2);
  end;
end;
{ Return the fax data. }
function GetFaxData(Arg: pointer; var Arg2; Arg3: word; var Arg4; var Arg5): byte;
begin
  with PFields17(Arg)^ do begin
    with PFields18(Addr3)^ do begin
      if Total15<>0 then begin
        GetFaxData := Temp7(longint(Arg), @Arg2, Arg3, @Arg4, @Arg5);
        TStr79(Arg4) := UpperText(string(Arg4));
        TStr79(Arg5) := UpperText(string(Arg5));
      end else begin
        GetFaxData := 0;
      end;
    end;
  end;
end;
{ Call the fax data. }
procedure RunFaxData2(Arg: pointer; Arg2: string; Arg3: TStr79; Arg4: byte);
begin
  with PFields19(Arg)^ do begin
    with PFields20(Addr3)^ do begin
      if Total16<>0 then begin
        Temp8(longint(Arg), @Arg2, @Arg3, Arg4);
      end;
    end;
  end;
end;
{ Return the fax data. }
function GetFaxData2(Arg: pointer): TStr79;
var
  Total22: longint;
begin
  with PFields21(PPointerAt0(longint(Arg))^)^ do begin
    if Total14<>0 then begin
      GetFaxData2 := Temp9(longint(Arg));
    end else begin
      GetFaxData2 := 'NONAME.APF';
    end;
  end;
end;
{ Return the fax data. }
function GetFaxData3(Arg: pointer; Arg2: TStr20): byte;
begin
  with PFields22(Arg)^ do begin
    with PFields23(Addr3)^ do begin
      if Total17<>0 then begin
        GetFaxData3 := Temp10(longint(Arg), @Arg2);
      end else begin
        GetFaxData3 := 1;
      end;
    end;
  end;
end;
{ Convert the number to text. }
function FaxDataCopyText(Arg: pointer; Arg2: string): string;
var
  Buf224: array[1..2] of byte;
  Idx4: integer absolute Buf224;
  Buf225: array[1..2] of byte;
  Idx5: integer absolute Buf225;
  Buf226: array[1..254] of byte;
  Val12: byte absolute Buf226;
  Buf227: array[1..2] of byte;
  Val13: byte absolute Buf227;
  Temp19: string absolute Buf227;
begin
  with PFields24(Arg)^ do begin
    with PFields25(Addr3)^ do begin
      Idx4 := pos('$', Arg2);
      while Idx4>0 do begin
        Idx5 := Idx4;
        while ((TOctetView5(Arg2).v)>=Idx5) and ((TOctetView4(Arg2).v[Idx5])<>32) do begin
          inc(Idx5);
        end;
        dec(Idx5, Idx4);
        Temp19 := copy(Arg2, Idx4, Idx5);
        delete(Arg2, Idx4, Idx5);
        case CountryUpper(Val12) of
          68: begin
            Temp19 := GetApFax3;
          end;
          84: begin
            Temp19 := GetApFax4;
          end;
          73: begin
            Temp19 := Temp11;
          end;
          83: begin
            Temp19 := Temp3;
          end;
          80: begin
            if Idx>0 then begin
              if Val8<>0 then begin
                Temp19 := '1';
              end else begin
                str(Idx2 + 1, Temp19);
              end;
            end else begin
              str(Idx2, Temp19);
            end;
          end;
          78: begin
            str(Idx3 + Idx, Temp19);
          end;
          70: begin
            Temp19 := Temp5;
          end;
          82: begin
            Temp19 := Temp4;
          end;
          else begin
            Val13 := 0;
          end;
        end;
        insert(Temp19, Arg2, Idx4);
        Idx4 := pos('$', Arg2);
      end;
      FaxDataCopyText := Arg2;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure FaxDataSetStatus2(Arg: pointer; Arg2: string; Arg3: TStr79; Arg4: TStr79);
var
  Buf228: array[1..4] of byte;
  Val14: byte absolute Buf228;
  Total25: longint absolute Buf228;
  Addr5: pointer absolute Buf228;
begin
  with PFields26(Arg)^ do begin
    with PFields27(Addr3)^ do begin
      if TryGetMem(Val14, 205)<>0 then begin
        SetPortStatus(0);
        with PFields28(Addr5)^ do begin
          Temp12 := Arg2;
          Temp13 := Arg3;
          Temp14 := Arg4;
          Total21 := 0;
          if Total18=0 then begin
            Total18 := Total25;
            Total19 := Total25;
            Total20 := Total25;
            Num12 := 1;
          end else begin
            PField2(Total19)^.v := Total25;
            Total19 := Total25;
            inc(Num12);
          end;
        end;
      end else begin
        SetPortStatus(8);
      end;
    end;
  end;
end;
{ Return the fax data. }
function GetFaxData4(Arg: pointer): TStr79;
var
  Arg7: array[1..8] of byte;
begin
  GetFaxData4 := PField(PLongAt0(longint(Arg))^)^.v;
end;
{ Return the fax data. }
function GetFaxData5(Arg: pointer): word;
var
  Arg7: array[1..8] of byte;
begin
  GetFaxData5 := PField3(PLongAt0(longint(Arg))^)^.v;
end;
{ Return the fax data. }
function GetFaxData6(var Arg; var Arg2: openstring; var Arg3; var Arg4): byte;
var
  Arg7: array[1..4] of byte;
begin
  with TFields29(Arg) do begin
    with PFields30(Addr3)^ do begin
      if Total20<>0 then begin
        GetFaxData6 := 1;
        with PFields31(Addr4)^ do begin
          Arg2 := Temp15;
          TStr79(Arg3) := Temp16;
          TStr79(Arg4) := Temp17;
          Total20 := Total21;
        end;
      end else begin
        GetFaxData6 := 0;
      end;
    end;
  end;
end;
{ Call the fax data. }
function RunFaxData3(var Arg): TStr79;
var
  Buf229: array[1..2] of byte;
  Num13: word absolute Buf229;
  Buf230: array[1..4] of byte;
  Temp20: TStr2 absolute Buf230;
  Buf231: array[1..4] of byte;
  Temp21: TStr2 absolute Buf231;
  Buf232: array[1..6] of byte;
  Buf233: array[0..1] of byte absolute Buf232;
  Temp22: TStr4 absolute Buf232;
  Buf234: array[1..256] of byte;
  Temp23: string absolute Buf234;
  Buf235: array[1..2] of byte;
  Num14: word absolute Buf235;
  Buf236: array[1..2] of byte;
  Temp24: word absolute Buf236;
  Buf237: array[1..2] of byte;
  Temp25: word absolute Buf237;
  Buf238: array[1..2] of byte;
  Num15: word absolute Buf238;
  Arg7: array[1..4] of byte;
  { Read the system date. }
  procedure FaxDataReadDate(Temp26: word);
  var
    Buf239: array[1..6] of byte;
    Buf240: array[0..1] of byte absolute Buf239;
    Temp27: TStr4 absolute Buf239;
    Buf241: array[1..2] of byte;
    Num16: word absolute Buf241;
  begin
    str(Temp26: 4, Temp27);
    for Num16 := 1 to 4 do begin
      if Buf240[Num16]=32 then begin
        Buf240[Num16] := 48;
      end;
    end;
    Temp23 := Temp22+Temp27+'.'+FaxRArea;
    with TFields32(Arg) do begin
      with PFields33(Addr3)^ do begin
        if Val9<>0 then begin
          Temp23 := GetStrCase(Temp18)+Temp23;
        end;
      end;
    end;
  end;
begin
  with PFields34(pointer(Arg))^ do begin
    getdate(Num14, Temp24, Temp25, Num15);                              { Read the system date. }
    str(Temp24: 2, Temp20);
    str(Temp25: 2, Temp21);
    Temp22 := Temp20+Temp21;
    for Num13 := 1 to 4 do begin
      if Buf233[Num13]=32 then begin
        Buf233[Num13] := 48;
      end;
    end;
    Num13 := 0;
    repeat
      inc(Num13);
      FaxDataReadDate(Num13);
    until (GetFileAttr4(Temp23)=0) or (Num13=10000);
    if Num13<10000 then begin
      FaxDataReadDate(Num13);
      RunFaxData3 := Temp23;
    end else begin
      SetPortStatus(4);
      RunFaxData3 := 'NONAME.APF';
    end;
  end;
end;
end.
