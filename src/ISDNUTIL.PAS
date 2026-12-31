{ ISDN/CAPI helper. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit IsdnUtil;
interface
uses Imports;
function GetIsdnUtil: string;
function IsdnUtilGetIsdnUtil(var Arg2): word;
function IsdnUtilGetIsdnUtil2: string;
function IsdnUtilGetIsdnUtil3: string;
function IsdnUtilGetIsdnUtil4: boolean;
function IsdnUtilGetIsdnUtil5(var Arg2): word;
function IsdnUtilGetIsdnUtil6: word;
function IsdnUtilGetIsdnUtil7: word;
function IsdnUtilGetIsdnUtil8(Arg3: byte; Arg4: TByteArray203; Arg2: word): word;
function IsdnUtilGetIsdnUtil9(Arg5: byte; Arg: TByteArray203; Arg4: word; Arg2: word): word;
implementation

{ Return GetIsdnInfo(Temp4). }
function GetIsdnUtil: string;
var
  Temp: TByteArray2;  { temp }
  Temp2: word;  { temp2 }
  Num: TByteArray12;
  Total: word;  { ofs result }
  Value: byte;
  Temp3: TByteArray1;  { argument to Intr }
  Temp4: TByteArray256;  { argument to ofs }

begin
  Value := 240;
  Temp2 := sseg;
  Total := ofs(Temp4);
  Intr(241, Temp3);
  GetIsdnUtil := GetIsdnInfo(Temp4);
end;


{ Request ISDN service 4 for the configured channel. }
function IsdnUtilGetIsdnUtil(var Arg2): word; assembler;

  asm
    mov ah,4
    mov dx,word ptr IsdnArea
    int $F1
    cmp ax,0
    jne @Branch1
    mov dx,es
    les di,dword ptr Arg2
    mov word ptr es:[di],bx
    mov word ptr es:[di+2],dx
  @Branch1:
  end;


{ Return GetIsdnInfo(Temp4). }
function IsdnUtilGetIsdnUtil2: string;
var
  Temp: TByteArray2;  { temp }
  Temp2: word;  { temp2 }
  Num: TByteArray12;
  Total: word;  { ofs result }
  Value: byte;
  Temp3: TByteArray1;  { argument to Intr }
  Temp4: TByteArray256;  { argument to ofs }

begin
  Value := 242;
  Temp2 := sseg;
  Total := ofs(Temp4);
  Intr(241, Temp3);
  IsdnUtilGetIsdnUtil2 := GetIsdnInfo(Temp4);
end;


{ Return GetIsdnInfo(Temp4). }
function IsdnUtilGetIsdnUtil3: string;
var
  Temp: TByteArray2;  { temp }
  Temp2: word;  { temp2 }
  Num: TByteArray12;
  Total: word;  { ofs result }
  Value: byte;
  Temp3: TByteArray1;  { argument to Intr }
  Temp4: TByteArray256;  { argument to ofs }

begin
  Value := 241;
  Temp2 := sseg;
  Total := ofs(Temp4);
  Intr(241, Temp3);
  IsdnUtilGetIsdnUtil3 := GetIsdnInfo(Temp4);
end;


{ Update Addr, Addr2 and call MsDos. }
function IsdnUtilGetIsdnUtil4: boolean;
var
  Temp2: TByteArray3;  { temp2 }
  Num2: word;
  Total: TByteArray12;  { total }
  Temp3: word;  { argument to ptr }
  Value2: byte;
  Num3: byte;
  Addr: pointer;  { argument to PByte }
  Addr2: pointer;  { argument to PWord }

begin
  Value2 := 53;
  Num3 := 241;
  MsDos(Num3);
  Addr := ptr(Num2, Temp3);
  if Addr=nil then begin
    IsdnUtilGetIsdnUtil4 := false;
  end else if PByte(Addr)^=195 then begin
    IsdnUtilGetIsdnUtil4 := false;
  end else begin
    Addr2 := ptr(Num2, Temp3+9);
    IsdnUtilGetIsdnUtil4 := PWord(Addr2)^=DgroArea155;
  end;
end;


{ Pass the caller buffer to ISDN service 3. }
function IsdnUtilGetIsdnUtil5(var Arg2): word; assembler;

  asm
    mov ah,3
    mov dx,word ptr IsdnArea
    les di,dword ptr Arg2
    mov bx,di
    int $F1
  end;


{ Update Temp7.f, Temp3, Total and call Intr. }
function IsdnUtilGetIsdnUtil6: word;
var
  Temp2: TByteArray2;  { temp2 }
  Num2: word;
  Temp5: TByteArray2;  { temp5 }
  Total2: longint;  { total2 }
  Temp6: TByteArray2;  { temp6 }
  Total: longint;  { total }
  Temp3: word;  { ofs result }
  Num3: word;
  Temp7: TFields absolute Num3;

begin
  if IsdnArea<>0 then begin
    IsdnUtilGetIsdnUtil6 := 65535;
  end else begin
    Temp7.f := 1;
    Num2 := seg(PByte(DigiArea6)^);
    Temp3 := ofs(PByte(DigiArea6)^);
    Total := 65556;
    Total2 := 134217730;
    Intr(241, Num3);
    if Num3=0 then begin
      IsdnUtilGetIsdnUtil6 := Temp3;
    end else begin
      IsdnArea := Num3;
      IsdnArea2 := 0;
      IsdnUtilGetIsdnUtil6 := 0;
    end;
  end;
end;


{ Update Temp7.f, IsdnArea and call Intr. }
function IsdnUtilGetIsdnUtil7: word;
var
  Temp6: TByteArray12;  { temp6 }
  Num: word;
  Temp3: TByteArray4;  { temp3 }
  Num3: word;
  Temp7: TFields absolute Num3;

begin
  if IsdnArea=0 then begin
    IsdnUtilGetIsdnUtil7 := 65535;
  end else begin
    Temp7.f := 2;
    Num := IsdnArea;
    Intr(241, Num3);
    IsdnUtilGetIsdnUtil7 := Num3;
    IsdnArea := 0;
  end;
end;


{ Return IsdnUtilGetIsdnUtil5(Num6). }
function IsdnUtilGetIsdnUtil8(Arg3: byte; Arg4: TByteArray203; Arg2: word): word;
var
  Temp8: TByteArray204;  { temp8 }
  Num4: word;
  Value3: byte;
  Value4: byte;
  Num5: word;
  Num6: word;
  Temp9: TByteArray203 absolute Temp8;
  ArgView: TByteArray203 absolute Arg4;

begin
  Num6 := Arg2+8;
  Num5 := IsdnArea;
  Value4 := Arg3;
  Value3 := 0;
  Num4 := IsdnArea2;
  Temp9 := ArgView;
  inc(IsdnArea2);
  if IsdnArea2=32768 then begin
    IsdnArea2 := 0;
  end;
  IsdnUtilGetIsdnUtil8 := IsdnUtilGetIsdnUtil5(Num6);
end;


{ Return IsdnUtilGetIsdnUtil5(Num6). }
function IsdnUtilGetIsdnUtil9(Arg5: byte; Arg: TByteArray203; Arg4: word; Arg2: word): word;
var
  Temp8: TByteArray204;  { temp8 }
  Num4: word;
  Value3: byte;
  Value4: byte;
  Num5: word;
  Num6: word;
  Temp9: TByteArray203 absolute Temp8;
  ArgView2: TByteArray203 absolute Arg;

begin
  Num6 := Arg4+8;
  Num5 := IsdnArea;
  Value4 := Arg5;
  Value3 := 3;
  Num4 := Arg2;
  Temp9 := ArgView2;
  IsdnUtilGetIsdnUtil9 := IsdnUtilGetIsdnUtil5(Num6);
end;

end.
