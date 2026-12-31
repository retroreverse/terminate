{ Async Professional. }
{$G+,A+}
unit AsynPr10;
interface
uses TTypes, TermVars, Dos, TermCnst;
type
  TFields = record x: array[1..2] of Byte; v: Word end;
  TFields2 = record x: array[1..2] of Byte; v: Integer end;
  TFields3 = record x: array[1..4] of Byte; v: Longint end;
  TFields4 = record x: array[1..2] of Byte; v: Longint end;
  TFields5 = record x: array[1..6] of Byte; v: Byte end;
  TFields6 = record x: array[1..8] of Byte; v: Byte end;
  TFields7 = record x: array[1..10] of Byte; v: Byte end;
  TFields8 = record x: array[1..4] of Byte; v: Word end;
  TFields9 = record x: array[1..6] of Byte; v: Word end;
  TFields10 = record x: array[1..8] of Byte; v: Word end;
  TFields11 = record x: array[1..10] of Byte; v: Word end;
var
  PortLimitsIndex: Integer absolute PortLimits;
  AsynArea107Value: Byte absolute AsynArea107;
function GetAsynPr10(Arg: Word): Byte;
function AsynPr10GetAsynPr10(Arg: Longint): Word;
function AsynPr10GetAsynPr102(Arg2: Longint; Arg: Word): Byte;
function AsynPr10GetAsynPr103(Arg2: Longint; Arg: Word): Longint;
procedure UpdateAsynPr10(Arg3: Longint; var Arg4; var Arg5; var Arg);
procedure AsynPr10UpdateAsynPr10(Arg3: Longint; var Arg4; var Arg5; var Arg);
function AsynPr10GetAsynPr104(Arg5: Byte; Arg2: Byte; Arg: Byte): Longint;
procedure AsynPr10UpdateAsynPr102(Arg3: TByteArray8; Arg4: TByteArray8; var Arg5; var Arg);
procedure AsynPr10UpdateAsynPr103(var Arg6; var Arg7; Arg5: Word; Arg: Longint);
procedure AsynPr10UpdateAsynPr104(var Arg5; var Arg);
procedure ClearAsynPr10(var Arg5; var Arg);
procedure ReadDateAsynPr10;
procedure AsynPr10UpdateAsynPr105;
implementation

{$F+}
function GetAsynPr10(Arg: Word): Byte;
var
  Num: TByteArray1;
  Idx: Integer absolute Arg;
begin
  GetAsynPr10 := Ord((Idx mod 4 = 0) and (Idx mod 4000 <> 0) and ((Idx mod 100 <> 0) or (
Idx mod 400 = 0)));
end;

{$F+}
function AsynPr10GetAsynPr10(Arg: Longint): Word;
var
  Num2: Word absolute Arg;
  Idx: Integer absolute Arg;
  Temp: TFields absolute Arg;
begin
  if Num2 < 100 then
  begin
    Inc(Num2, 1900);
    if Idx < PortLimitsIndex then
    begin
      Inc(Num2, 100);
    end;
  end;
  case Temp.v of
    1, 3, 5, 7, 8, 10, 12:
      begin
        AsynPr10GetAsynPr10 := 31;
      end;
    4, 6, 9, 11:
      begin
        AsynPr10GetAsynPr10 := 30;
      end;
    2:
      begin
        AsynPr10GetAsynPr10 := Shortint(GetAsynPr10(Num2)) + 28;
      end;
  else
    AsynPr10GetAsynPr10 := 0;
  end;
end;

{$F+}
function AsynPr10GetAsynPr102(Arg2: Longint; Arg: Word): Byte;
var
  Num: TByteArray1;
  Idx: Integer absolute Arg;
  Temp2: TFields2 absolute Arg2;
  Idx2: Integer absolute Arg2;
  Total: Longint absolute Arg;
begin
  if Arg < 100 then
  begin
    Inc(Arg, 1900);
    if Idx < PortLimitsIndex then
    begin
      Inc(Arg, 100);
    end;
  end;
  if (Temp2.v < 1) or (Idx < 1600) or (Idx > 3999) then
  begin
    AsynPr10GetAsynPr102 := 0;
  end
  else
  begin
    case Idx2 of
      1..12:
        begin
          AsynPr10GetAsynPr102 := Ord(Integer(AsynPr10GetAsynPr10(Total)) >= Temp2.v);
        end;
    else
      AsynPr10GetAsynPr102 := 0;
    end;
  end;
end;

{$F+}
function AsynPr10GetAsynPr103(Arg2: Longint; Arg: Word): Longint;
var
  Idx: Integer absolute Arg;
  Idx2: Integer absolute Arg2;
  Num3: Word absolute Arg2;
  Temp2: TFields2 absolute Arg2;
begin
  if Arg < 100 then
  begin
    Inc(Arg, 1900);
    if Idx < PortLimitsIndex then
    begin
      Inc(Arg, 100);
    end;
  end;
  if AsynPr10GetAsynPr102(Arg2, Arg) = 0 then
  begin
    AsynPr10GetAsynPr103 := -1;
  end
  else if (Arg = 1600) and (Idx2 < 3) then
  begin
    if Num3 = 1 then
    begin
      AsynPr10GetAsynPr103 := Temp2.v - 1;
    end
    else
    begin
      AsynPr10GetAsynPr103 := Temp2.v + 30;
    end;
  end
  else
  begin
    if Idx2 > 2 then
    begin
      Dec(Num3, 3);
    end
    else
    begin
      Inc(Num3, 9);
      Dec(Arg);
    end;
    Dec(Arg, 1600);
    AsynPr10GetAsynPr103 := Temp2.v + ((Idx2 * 153 + 2) div 5 + (Longint(Idx div 100) * 146097 div 4
+ Longint(Idx mod 100) * 1461 div 4)) + 59;
  end;
end;

{$F+}
procedure UpdateAsynPr10(Arg3: Longint; var Arg4; var Arg5; var Arg);
var
  Num4: Longint;
  Value: Longint;
begin
  if Arg3=-1 then
  begin
    Word(Arg4) := 0;
    Word(Arg5) := 0;
    Word(Arg) := 0;
  end
  else if Arg3<=59 then
  begin
    Word(Arg) := 1600;
    if Arg3<=30 then
    begin
      Word(Arg5) := 1;
      Word(Arg4) := Word(Arg3 + 1);
    end
    else
    begin
      Word(Arg5) := 2;
      Word(Arg4) := Word(Arg3 - 30);
    end;
  end
  else
  begin
    Num4 := (Arg3 - 59) * 4 - 1;
    Value := Num4 mod 146097 div 4 * 4 + 3;
    Word(Arg) := Word(Num4 div 146097 * 100 + Value div 1461);
    Num4 := (Value mod 1461 + 4) div 4 * 5 - 3;
    Word(Arg5) := Word(Num4 div 153);
    Word(Arg4) := Word((Num4 mod 153 + 5) div 5);
    if Integer(Arg5) < 10 then
    begin
      Inc(Word(Arg5), 3);
    end
    else
    begin
      Dec(Word(Arg5), 9);
      Inc(Word(Arg));
    end;
    Inc(Word(Arg), 1600);
  end;
end;

{$F+}
procedure AsynPr10UpdateAsynPr10(Arg3: Longint; var Arg4; var Arg5; var Arg);
var
  Value2: Byte absolute Arg3;
begin
  if Arg3=-1 then
  begin
    Byte(Arg4) := 0;
    Byte(Arg5) := 0;
    Byte(Arg) := 0;
  end
  else
  begin
    Byte(Arg4) := Word(Arg3 div 3600);
    Dec(Arg3, Longint(Byte(Arg4)) * 3600);
    Byte(Arg5) := Word(Arg3 div 60);
    Dec(Arg3, Longint(Byte(Arg5)) * 60);
    Byte(Arg) := Value2;
  end;
end;

{$F+}
function AsynPr10GetAsynPr104(Arg5: Byte; Arg2: Byte; Arg: Byte): Longint;
var
  Value: Longint;
begin
  Arg5 := Arg5 mod 24;
  Value := Arg + (Longint(Arg5) * 3600 + Longint(Arg2) * 60);
  AsynPr10GetAsynPr104 := Value mod 86400;
end;

{$F+}
procedure AsynPr10UpdateAsynPr102(Arg3: TByteArray8; Arg4: TByteArray8; var Arg5; var Arg);
var
  Total2: Longint absolute Arg3;
  Total3: Longint absolute Arg4;
  Temp3: TFields3 absolute Arg3;
  Temp4: TFields3 absolute Arg4;
begin
  if (Total2>Total3) or (Total2=Total3) and (Temp3.v>Temp4.v) then
  begin
    asm
      lea di,Arg3
      push ss
      push di
      lea di,Arg4
      push ss
      push di
      push 8
      cld
      mov dx,ds
      pop cx
      pop si
      pop ds
      pop di
      pop es
      shr cx,1
      jcxz @@Temp5
      pushf
    @@Temp6:
      mov bx,si
      mov ax,word ptr es:[di]
      movsw
      mov word ptr [bx],ax
      loop @@Temp6
      popf
    @@Temp5:
      jae @@Temp7
      mov al,byte ptr [si]
      xchg byte ptr es:[di],al
      mov byte ptr [si],al
    @@Temp7:
      mov ds,dx
    end;
  end;
  Word(Arg5) := Word(Total3 - Total2);
  if Temp4.v<Temp3.v then
  begin
    Dec(Word(Arg5));
    Inc(Temp4.v, 86400);
  end;
  Longint(Arg) := Temp4.v - Temp3.v;
end;

{$F+}
procedure AsynPr10UpdateAsynPr103(var Arg6; var Arg7; Arg5: Word; Arg: Longint);
var
  Idx3: Integer absolute Arg5;
begin
  TByteArray8(Arg7) := TByteArray8(Arg6);
  Inc(Longint(Arg7), Idx3);
  if Arg<0 then
  begin
    Arg := -Arg;
    Dec(Longint(Arg7), Arg div 86400);
    Arg := Arg mod 86400;
    if Arg>TFields3(Arg7).v then
    begin
      Dec(Longint(Arg7));
      Inc(TFields3(Arg7).v, 86400);
    end;
    Dec(TFields3(Arg7).v, Arg);
  end
  else
  begin
    Inc(TFields3(Arg7).v, Arg);
    Inc(Longint(Arg7), TFields3(Arg7).v div 86400);
    TFields3(Arg7).v := TFields3(Arg7).v mod 86400;
  end;
end;

{$F+}
procedure AsynPr10UpdateAsynPr104(var Arg5; var Arg);
begin
  Longint(Arg) := AsynPr10GetAsynPr103(TFields4(Arg5).v, Word(Arg5));
  TFields3(Arg).v := AsynPr10GetAsynPr104(TFields5(Arg5).v, TFields6(Arg5).v, TFields7(Arg5).v);
end;

{$F+}
procedure ClearAsynPr10(var Arg5; var Arg);
var
  Num: Word;
  Num4: Word;
  Num5: Word;
  Value3: Byte;
  Value: Byte;
  Value4: Byte;
  Temp8: TByteArray1;
  Value5: Byte absolute Num;
  Value6: Byte absolute Num4;
  Value7: Byte absolute Num5;
begin
  FillChar(Byte(Arg), 12, 0);                                         { Initialise the work area. }
  UpdateAsynPr10(Longint(Arg5), Value5, Value6, Value7);
  TFields8(Arg).v := Num;
  TFields(Arg).v := Num4;
  Word(Arg) := Num5;
  AsynPr10UpdateAsynPr10(TFields3(Arg5).v, Value3, Value, Value4);
  TFields9(Arg).v := Value3;
  TFields10(Arg).v := Value;
  TFields11(Arg).v := Value4;
end;

{$F+}
procedure ReadDateAsynPr10;
var
  Num: Word;
  Num4: Word;
  Num5: Word;
  Value5: Byte absolute Num;
begin
  GetDate(AsynArea106, Num, Num4, Num5);                              { Read the system date. }
  AsynArea107Value := Value5;
end;

{$F+}
procedure AsynPr10UpdateAsynPr105;
begin
  ReadDateAsynPr10;
end;

end.
