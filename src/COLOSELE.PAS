{ Screen colours and display modes. }
{$G+,A+}
unit ColoSele;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti29, DosUti27, MousAsse, StriMess, OpCrt;
type
  TFields = record x: array[1..1] of Byte; v: Byte end;
  TFields2 = record x: array[1..3] of Byte; v: Byte end;
  TItems = array[0..32499] of Word;
  TItem = record v: Byte; x: array[1..21] of Byte end;
  TItems2 = array[0..2953] of TItem;
  TItems3 = array[0..64999] of Byte;
  TFields3 = record x: array[1..4] of Byte; v: Word end;
  TFields4 = record x: array[1..5] of Byte; v: Byte end;
  TFields5 = record x: array[1..4] of Byte; v: Byte end;
  TItem2 = record v: Byte; x: array[1..9] of Byte end;
  TItems4 = array[0..6499] of TItem2;
  TItem3 = record v: Word; x: array[1..20] of Byte end;
  TItems5 = array[0..2953] of TItem3;
  TItem4 = record v: Pointer; x: array[1..18] of Byte end;
  TItems6 = array[0..2953] of TItem4;
  PFields = ^TItems3;
  TFields6 = record x: array[1..2] of Byte; v: Byte end;
  TFields7 = record x: array[1..14] of Byte; v: Word end;
  TFields8 = record x: array[1..6] of Byte; v: Word end;
  TFields9 = record x: array[1..18] of Byte; v: Word end;
  TItems7 = array[0..9] of Byte;
  TItems8 = array[0..6499] of TItems7;
  TFields10 = record x: array[1..2] of Byte; v: Boolean end;
var
  ColoArea8Value: Byte absolute ColoArea8;
  OpCrArea14Word: Word absolute OpCrArea14;
  OpCrArea16Word: Word absolute OpCrArea16;
  WritArea10Value: Byte absolute WritArea10;
  VideoSegValue: Byte absolute VideoSeg;
  ColoArea37Value: Byte absolute ColoArea37;
  MousArea10Value: Byte absolute MousArea10;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  ErroArea8Flag: Boolean absolute ErroArea8;
  DosUArea37View: TItems2 absolute DosUArea37;
  ColoArea20View: TItems4 absolute ColoArea20;
  ColoArea24View: TItems4 absolute ColoArea24;
  ColoArea21View: TItems4 absolute ColoArea21;
  ColoArea25View: TItems4 absolute ColoArea25;
  ColoArea22View: TItems4 absolute ColoArea22;
  ColoArea23View: TItems4 absolute ColoArea23;
  ColoArea28View: TItems2 absolute ColoArea28;
  PhonArea33View: TItems2 absolute PhonArea33;
  WritArea88View: TItems2 absolute WritArea88;
  DosUArea36View: TItems2 absolute DosUArea36;
  ColoArea29View: TItems2 absolute ColoArea29;
  ColoArea30View: TItems2 absolute ColoArea30;
  WritArea86View: TItems2 absolute WritArea86;
  WritArea87View: TItems2 absolute WritArea87;
  WritArea89View: TItems5 absolute WritArea89;
  WritArea90View: TItems5 absolute WritArea90;
  ColoArea33View: TItems2 absolute ColoArea33;
  ColoArea34View: TItems2 absolute ColoArea34;
  ColoArea31View: TItems2 absolute ColoArea31;
  ColoArea32View: TItems2 absolute ColoArea32;
  ColoArea35View: TItems6 absolute ColoArea35;
  DosUArea38View: TItems2 absolute DosUArea38;
  ColorSpacesView: TItems4 absolute ColorSpaces;
  ColoArea26View: TItems4 absolute ColoArea26;
  ColoArea19View: TItems8 absolute ColoArea19;
var
  Value: Byte absolute $40: $84;
procedure UpdateColoSele;
procedure ColoSeleUpdateColoSele;
procedure ColoSeleUpdateColoSele2;
procedure ColoSeleUpdateColoSele3;
procedure ColoSeleUpdateColoSele4;
procedure ColoSeleUpdateColoSele5;
procedure ColoSeleUpdateColoSele6;
function GetColoSele(Arg: Byte; Arg2: Byte): Word;
procedure ColoSeleUpdateColoSele7;
function ColoSeleGetColoSele(Arg: Byte; Arg2: Byte): Byte;
function ColoSeleGetColoSele2(Arg: Byte; Arg2: Byte): Byte;
procedure ColoSeleUpdateColoSele8(Arg3: Byte; Arg: Byte; Arg2: Byte);
procedure ColoSeleUpdateColoSele9(Arg3: Byte; Arg: Byte; Arg2: Byte);
function ColoSeleGetColoSele3(Arg2: Byte): Byte;
procedure ColoSeleUpdateColoSele10(Arg4: Byte; Arg5: Byte; Arg3: Byte; Arg: Byte; Arg2: Byte);
procedure ColoSeleUpdateColoSele11(Arg4: Word; Arg5: Word; Arg3: Byte; Arg: Byte; Arg2: Byte);
procedure ColoSeleUpdateColoSele12(Arg6: Byte; Arg4: Byte; Arg5: Byte; Arg3: Byte; Arg: Byte; Arg2: Byte);
procedure ColoSeleUpdateColoSele13(Arg5: Byte; Arg3: Byte; Arg: Byte; Arg2: Byte);
procedure ColoSeleUpdateColoSele14(Arg5: Byte; Arg3: Byte; Arg2: String);
procedure ColoSeleUpdateColoSele15(Arg5: Byte; Arg3: Byte; Arg2: String);
procedure ColoSeleUpdateColoSele16(Arg4: Byte; Arg5: Byte; Arg3: Byte; Arg2: String);
procedure ColoSeleUpdateColoSele17(Arg5: Byte; Arg3: Byte; Arg2: String);
procedure ColoSeleUpdateColoSele18(Arg5: Byte; Arg3: Word; Arg2: Longint);
procedure ColoSeleUpdateColoSele19(Arg: Byte; Arg2: Byte);
procedure ColoSeleUpdateColoSele20(var Arg3; var Arg2);
procedure ColoSeleUpdateColoSele21;
procedure ColoSeleUpdateColoSele22;
procedure ColoSeleUpdateColoSele23;
procedure ColoSeleUpdateColoSele24(Arg5: Byte; Arg3: Byte; var Arg2);
procedure ColoSeleUpdateColoSele25(Arg5: Byte; Arg3: Byte; var Arg2);
procedure ColoSeleUpdateColoSele26(Arg7: Byte; Arg6: Byte; Arg4: Byte; Arg5: Byte; Arg3: Byte; Arg: Byte; Arg2: Byte);
procedure ColoSeleUpdateColoSele27(Arg7: Byte; Arg6: Byte; Arg4: Byte; Arg5: Byte; Arg3: Byte; Arg: Byte; Arg2: Byte);
procedure WriteMemory(Arg8: Byte; Arg9: Byte; Arg10: Byte; Arg11: Byte; Arg7: Byte; Arg6: Byte; Arg4: Byte; Arg5: Byte;
  Arg3: Byte; Arg2: String);
procedure ColoSeleUpdateColoSele28;
procedure ColoSeleUpdateColoSele29;
procedure ColoSeleUpdateColoSele30;
procedure ColoSeleUpdateColoSele31;
function ColoSeleGetColoSele4(Arg7: Word; Arg6: Byte; Arg4: Byte; Arg5: Byte; Arg3: Byte; var Arg2): Word;
function GetAscii(Arg10: Byte; Arg11: Byte; Arg7: Byte; Arg6: Byte; Arg4: Byte; Arg5: Byte; var Arg; Arg2: Byte): Word;
procedure ColoSeleUpdateColoSele32(Arg3: Word; Arg: Word; Arg2: Word);
procedure ColoSeleUpdateColoSele33(Arg7: Byte; Arg6: Byte; Arg4: Byte; Arg5: Byte; Arg3: Byte; Arg: Byte; Arg2: Byte);
procedure ColoSeleUpdateColoSele34(Arg: Byte; Arg2: Byte);
procedure ColoSeleUpdateColoSele35;
procedure ColoSeleUpdateColoSele36(Arg2: Word);
procedure ColoSeleUpdateColoSele37;
procedure ColoSeleUpdateColoSele38(Arg2: Word);
procedure ColoSeleUpdateColoSele39(Arg2: Byte);
procedure ColoSeleUpdateColoSele40;
procedure ClearColoSele;
procedure ColoSeleUpdateColoSele41;
implementation

{$F+}
procedure UpdateColoSele;
begin
  ColoArea6 := CursorCol;
  ColoArea7 := OpCrtGetOpCrt10;
  ColoArea8Value := CostArea99;
  ColoArea9 := OpCrArea14Word;
  ColoArea10 := OpCrArea16Word;
end;

{$F+}
procedure ColoSeleUpdateColoSele;
begin
  MoveCursor(ColoArea6, ColoArea7);                                   { Position the cursor in the window. }
  CostArea99 := ColoArea8Value;
  OpCrArea14Word := ColoArea9;
  OpCrArea16Word := ColoArea10;
end;

{$F+}
procedure ColoSeleUpdateColoSele2;
begin
  ColoSeleUpdateColoSele12(1, 1, ScreenCols, ScreenRows, CostArea99, 32);
  MoveCursor(1, 1);                                                   { Position the cursor in the window. }
end;

{$F+}
procedure ColoSeleUpdateColoSele3;
var
  Dispatch4: TByteArray20;
  Num: Word absolute Dispatch4;
  Temp: TFields absolute Dispatch4;
  Temp2: TFields2 absolute Dispatch4;
begin
  Num := 3840;
  Intr(16, Registers(Dispatch4));                                     { Call the Video BIOS. }
  if PhonArea10 > 0 then
  begin
    ScreenCols := PhonArea10;
  end
  else
  begin
    ScreenCols := Temp.v;
  end;
  CentreCol := ScreenCols shr 1;
  ColoArea3 := Temp2.v;
  if PhonArea9 > 0 then
  begin
    ScreenRows := PhonArea9;                                          { Allow for the current screen height. }
  end
  else if ColoArea <= 1 then
  begin
    ScreenRows := 25;
  end
  else
  begin
    ScreenRows := Value + 1;
  end;
  if ScreenRows < 25 then                                             { Allow for the current screen height. }
  begin
    ScreenRows := 25;
  end
  else if ScreenRows > 100 then
  begin
    ScreenRows := 100;
  end;
  if ScreenCols < 80 then
  begin
    ScreenCols := 80;                                                 { Allow for the width of the current screen. }
  end
  else if ScreenCols > 200 then
  begin
    ScreenCols := 200;
  end;
  OpCrArea14Word := 0;
  OpCrArea16Word := ScreenRows shl 8 + ScreenCols - 1;
  OpCrtUpdateOpCrt28;
end;

{$F+}
procedure ColoSeleUpdateColoSele4;
begin
  SetTextMode(3);
  ColoSeleUpdateColoSele3;
end;

{$F+}
procedure ColoSeleUpdateColoSele5;
var
  Temp3: Longint;
  Num2: Longint;
  Total: Longint;
  Dispatch3: Longint;
  Num3: Word;
  Value2: Byte;
  Dispatch4: Byte;
  Temp4: TItems absolute Num3;
begin
  if ColoArea = 4 then
  begin
    SetTextMode(3);
    Dispatch3 := 218500113;
    Total := -368034297;
    Num2 := -552432623;
    Temp3 := 102164245;
    MemW[64: 76] := 8192;
    Mem[64: 132] := 29;
    Num3 := MemW[64: 99];
    inline($FA);
    for Value2 := 1 to 8 do
    begin
      PortW[Num3] := Temp4[Value2];                                   { Access the hardware port. }
    end;
    Dispatch4 := Port[972];
    Dispatch4 := Dispatch4 and 51;
    Dispatch4 := Dispatch4 or 196;
    Port[962] := Dispatch4;
    inline($FB);
    asm
      mov ah,$12
      mov bl,$20
      int $10
    end;
    ColoSeleUpdateColoSele3;
  end;
end;

{$F+}
procedure ColoSeleUpdateColoSele6;
begin
  SetTextMode(259);
  ColoSeleUpdateColoSele3;
end;

{$F+}
function GetColoSele(Arg: Byte; Arg2: Byte): Word; assembler;
asm
  mov dh,byte ptr Arg
  mov dl,byte ptr Arg2
  cmp byte ptr ColoArea12,0
  je @@Temp5
  add dh,byte ptr ColoArea11
  add dl,byte ptr WritArea10Value
@@Temp5:
  dec dh
  dec dl
  xor ax,ax
  mov al,byte ptr ScreenCols
  mul dl
  xor cx,cx
  mov cl,dh
  add ax,cx
  shl ax,1
end;

{$F+}
procedure ColoSeleUpdateColoSele7;
begin
  asm
    mov dx,$3DA
  @@Temp6:
    in al,dx
    test al,1
    jne @@Temp6
    cli
    in al,dx
    test al,1
    jne @@Temp6
  end;
  inline($FB);
end;

{$F+}
function ColoSeleGetColoSele(Arg: Byte; Arg2: Byte): Byte;
var
  Num4: Byte;
begin
  if ColoArea36 <> 0 then
  begin
    ColoSeleGetColoSele := Mem[VideoSeg: GetColoSele(Arg, Arg2)];     { Access display memory directly. }
  end
  else
  begin
    if ColoArea12 <> 0 then
    begin
      Inc(Arg, ColoArea11);
      Inc(Arg2, WritArea10Value);
    end;
    asm
      mov ah,2
      mov dl,byte ptr Arg
      mov dh,byte ptr Arg2
      dec dl
      dec dh
      mov bh,0
      int $10
      mov ah,8
      mov bh,0
      int $10
      mov byte ptr Num4,al
    end;
    ColoSeleGetColoSele := Num4;
  end;
end;

{$F+}
function ColoSeleGetColoSele2(Arg: Byte; Arg2: Byte): Byte;
var
  Num4: Byte;
begin
  if ColoArea36 <> 0 then
  begin
    { Access display memory directly. }
    ColoSeleGetColoSele2 := Mem[VideoSeg: GetColoSele(Arg, Arg2) + 1];
  end
  else
  begin
    if ColoArea12 <> 0 then
    begin
      Inc(Arg, ColoArea11);
      Inc(Arg2, WritArea10Value);
    end;
    asm
      mov ah,2
      mov dl,byte ptr Arg
      mov dh,byte ptr Arg2
      dec dl
      dec dh
      mov bh,0
      int $10
      mov ah,8
      mov bh,0
      int $10
      mov byte ptr Num4,ah
    end;
    ColoSeleGetColoSele2 := Num4;
  end;
end;

{$F+}
procedure ColoSeleUpdateColoSele8(Arg3: Byte; Arg: Byte; Arg2: Byte);
var
  Value3: Byte;
  Num4: TByteArray1;
begin
  if ColoArea13 <> 0 then
  begin
    if ColoArea36 <> 0 then
    begin
      if OpCrArea13 <> 0 then
      begin
        ColoSeleUpdateColoSele7;
      end;
      Mem[VideoSeg: GetColoSele(Arg3, Arg)] := Arg2;                  { Access display memory directly. }
    end
    else
    begin
      if ColoArea12 <> 0 then
      begin
        Inc(Arg3, ColoArea11);
        Inc(Arg, WritArea10Value);
      end;
      Value3 := Arg2;
      asm
        mov ah,2
        mov dl,byte ptr Arg3
        mov dh,byte ptr Arg
        dec dl
        dec dh
        mov bh,0
        int $10
        mov ah,9
        mov al,byte ptr Value3
        mov bh,0
        mov bl,byte ptr CostArea99
        mov cx,1
        int $10
      end;
    end;
  end;
end;

{$F+}
procedure ColoSeleUpdateColoSele9(Arg3: Byte; Arg: Byte; Arg2: Byte);
var
  Value3: Byte;
  Num4: TByteArray1;
begin
  if ColoArea13 <> 0 then
  begin
    if ColoArea36 <> 0 then
    begin
      if OpCrArea13 <> 0 then
      begin
        ColoSeleUpdateColoSele7;
      end;
      Mem[VideoSeg: GetColoSele(Arg3, Arg) + 1] := Arg2;              { Access display memory directly. }
    end
    else
    begin
      Value3 := ColoSeleGetColoSele(Arg3, Arg);
      if ColoArea12 <> 0 then
      begin
        Inc(Arg3, ColoArea11);
        Inc(Arg, WritArea10Value);
      end;
      asm
        mov ah,2
        mov dl,byte ptr Arg3
        mov dh,byte ptr Arg
        dec dl
        dec dh
        mov bh,0
        int $10
        mov ah,9
        mov al,byte ptr Value3
        mov bh,0
        mov bl,byte ptr Arg2
        mov cx,1
        int $10
      end;
    end;
  end;
end;

{$F+}
function ColoSeleGetColoSele3(Arg2: Byte): Byte;
var
  Num4: Byte;
begin
  Num4 := Arg2 and 136;
  Num4 := Num4 or Arg2 and 7 shl 4 or Arg2 and 112 shr 4;
  ColoSeleGetColoSele3 := Num4;
end;

{$F+}
procedure ColoSeleUpdateColoSele10(Arg4: Byte; Arg5: Byte; Arg3: Byte; Arg: Byte; Arg2: Byte);
var
  Value3: Byte;
  Num4: Byte;
begin
  if ColoArea13 <> 0 then
  begin
    for Value3 := Arg4 to Arg3 do
    begin
      for Num4 := Arg5 to Arg do
      begin
        ColoSeleUpdateColoSele9(Value3, Num4, Arg2);
      end;
    end;
  end;
end;

{$F+}
procedure ColoSeleUpdateColoSele11(Arg4: Word; Arg5: Word; Arg3: Byte; Arg: Byte; Arg2: Byte);
var
  Value3: Byte;
  Value4: Byte absolute Arg5;
  Value5: Byte absolute Arg4;
begin
  if ColoArea13 <> 0 then
  begin
    for Value3 := Value4 to Arg do
    begin
      ColoSeleUpdateColoSele13(Value5, Value3, Arg2, Arg3 - Value5 + 1);
    end;
  end;
end;

{$F+}
procedure ColoSeleUpdateColoSele12(Arg6: Byte; Arg4: Byte; Arg5: Byte; Arg3: Byte; Arg: Byte; Arg2: Byte);
var
  Value3: Byte;
begin
  CostArea99 := Arg;
  if ColoArea13 <> 0 then
  begin
    if Arg6 > Arg5 then
    begin
      Arg6 := Arg5;
    end;
    if Arg4 > Arg3 then
    begin
      Arg4 := Arg3;
    end;
    for Value3 := Arg4 to Arg3 do
    begin
      ColoSeleUpdateColoSele13(Arg6, Value3, Arg2, Arg5 - Arg6 + 1);
    end;
  end;
end;

{$F+}
procedure ColoSeleUpdateColoSele13(Arg5: Byte; Arg3: Byte; Arg: Byte; Arg2: Byte);
var
  Value3: Byte;
  Temp3: TByteArray3;
  Num5: Word absolute Temp3;
  Value6: Byte absolute Temp3;
begin
  if (ColoArea13 <> 0) and (Arg2 > 0) then
  begin
    if ColoArea36 <> 0 then
    begin
      Num5 := GetColoSele(Arg5, Arg3);
      if OpCrArea13 <> 0 then
      begin
        ColoSeleUpdateColoSele7;
      end;
      for Value3 := 0 to Pred(Arg2) do
      begin
        { Access display memory directly. }
        MemW[VideoSeg: Value3 shl 1 + Num5] := Arg + Swap(CostArea99);
      end;
    end
    else
    begin
      if ColoArea12 <> 0 then
      begin
        Inc(Arg5, ColoArea11);
        Inc(Arg3, WritArea10Value);
      end;
      Value3 := Arg;
      Num5 := Arg2;
      asm
        mov ah,2
        mov dl,byte ptr Arg5
        mov dh,byte ptr Arg3
        dec dl
        dec dh
        mov bh,0
        int $10
        mov ah,9
        mov al,byte ptr Value3
        mov bh,0
        mov bl,byte ptr CostArea99
        mov cx,word ptr Value6
        int $10
      end;
    end;
  end;
end;

{$F+}
procedure ColoSeleUpdateColoSele14(Arg5: Byte; Arg3: Byte; Arg2: String);
var
  Num6: Word;
  Value7: Byte;
  Value8: Byte;
  Value9: Byte absolute Num6;
  Value10: Byte absolute Arg2;
  Temp7: TItems3 absolute Arg2;
begin
  if ColoArea13 <> 0 then
  begin
    if ColoArea12 <> 0 then
    begin
      if Value10 > DosUArea37View[ColoArea4].v + 1 - Arg5 then
      begin
        { Remove characters from the string. }
        Delete(Arg2, DosUArea37View[ColoArea4].v + 2 - Arg5, 255);
      end;
    end
    else if Value10 > ScreenCols + 1 - Arg5 then
    begin
      Delete(Arg2, ScreenCols + 2 - Arg5, 255);
    end;
    if ColoArea36 <> 0 then
    begin
      Num6 := GetColoSele(Arg5, Arg3);
      if OpCrArea13 <> 0 then
      begin
        ColoSeleUpdateColoSele7;
      end;
      inline(
          $A1/>VideoSegValue/
          $8E/$C0/
          $8B/$BE/>Value9/
          $A0/>CostArea99/
          $8A/$E0/
          $BE/$00/$00/
          $8A/$8E/>Arg2/
          $FE/$C1/
          $FE/$C9/
          $74/$09/
          $46/
          $8A/$82/>Arg2/
          $FC/
          $AB/
          $EB/$F3);
    end
    else
    begin
      if ColoArea12 <> 0 then
      begin
        Inc(Arg5, ColoArea11);
        Inc(Arg3, WritArea10Value);
      end;
      Dec(Arg5);
      Dec(Arg3);
      for Value7 := 1 to Value10 do
      begin
        Value8 := Temp7[Value7];
        asm
          mov ah,2
          mov dl,byte ptr Arg5
          add dl,byte ptr Value7
          dec dl
          mov dh,byte ptr Arg3
          mov bh,0
          int $10
          mov ah,9
          mov al,byte ptr Value8
          mov bh,0
          mov bl,byte ptr CostArea99
          mov cx,1
          int $10
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ColoSeleUpdateColoSele15(Arg5: Byte; Arg3: Byte; Arg2: String);
var
  Value11: Byte;
  Value10: Byte absolute Arg2;
  Temp7: TItems3 absolute Arg2;
begin
  for Value11 := 1 to Value10 do
  begin
    ColoSeleUpdateColoSele14(Arg5, Arg3 + Value11 - 1, Chr(Temp7[Value11]));
  end;
end;

{$F+}
procedure ColoSeleUpdateColoSele16(Arg4: Byte; Arg5: Byte; Arg3: Byte; Arg2: String);
begin
  CostArea99 := Arg3;
  ColoSeleUpdateColoSele14(Arg4, Arg5, Arg2);
end;

{$F+}
procedure ColoSeleUpdateColoSele17(Arg5: Byte; Arg3: Byte; Arg2: String);
var
  Value11: Byte;
  Num6: Byte;
  Value10: Byte absolute Arg2;
  Temp7: TItems3 absolute Arg2;
begin
  if Value10 <> 0 then
  begin
    Num6 := 1;
    Value11 := Arg5;
    while Num6 <= Value10 do
    begin
      if (Temp7[Num6] = 94) and (Temp7[Num6 + 1] in [48..57]) then
      begin
        Arg5 := Num6 + 1;
        while (Temp7[Arg5 + 1] in [48..57]) and (Arg5 < Num6 + 3) do
        begin
          Inc(Arg5);
        end;
        { Extract the required part of the string. }
        CostArea99 := Word(StriMessGetStriMess5(Copy(Arg2, Num6 + 1, Arg5 - Num6)));
        Delete(Arg2, Num6, Arg5 - Num6 + 1);
      end
      else
      begin
        ColoSeleUpdateColoSele9(Value11, Arg3, CostArea99);
        ColoSeleUpdateColoSele8(Value11, Arg3, Temp7[Num6]);
        Inc(Value11);
        Inc(Num6);
      end;
    end;
  end;
end;

{$F+}
procedure ColoSeleUpdateColoSele18(Arg5: Byte; Arg3: Word; Arg2: Longint);
var
  Value12: Byte absolute Arg3;
begin
  ColoSeleUpdateColoSele14(Arg5, Value12, StriMessGetStriMess2(Arg2));
end;

{$F+}
procedure ColoSeleUpdateColoSele19(Arg: Byte; Arg2: Byte);
var
  Dispatch4: TByteArray20;
  Num: Word absolute Dispatch4;
  Temp8: TFields3 absolute Dispatch4;
begin
  Num := 256;
  Temp8.v := Arg shl 8 + Arg2;
  Intr(16, Registers(Dispatch4));                                     { Call the Video BIOS. }
end;

{$F+}
procedure ColoSeleUpdateColoSele20(var Arg3; var Arg2);
var
  Dispatch4: TByteArray20;
  Num: Word absolute Dispatch4;
  Temp9: TFields4 absolute Dispatch4;
  Temp10: TFields5 absolute Dispatch4;
begin
  Num := 3840;
  Intr(16, Registers(Dispatch4));                                     { Call the Video BIOS. }
  Num := 768;
  Intr(16, Registers(Dispatch4));
  Byte(Arg3) := Temp9.v and 15;
  Byte(Arg2) := Temp10.v and 15;
end;

{$F+}
procedure ColoSeleUpdateColoSele21;
begin
  if (ColoArea37Value = 0) and (ColoArea = 0) then
  begin
    ColoSeleUpdateColoSele19(11, 13);
  end
  else
  begin
    ColoSeleUpdateColoSele19(5, 7);
  end;
end;

{$F+}
procedure ColoSeleUpdateColoSele22;
begin
  if PbSeArea5 = 0 then
  begin
    if (ColoArea37Value = 0) and (ColoArea = 0) then
    begin
      ColoSeleUpdateColoSele19(14, 0);
    end
    else
    begin
      ColoSeleUpdateColoSele19(14, 0);
    end;
  end;
end;

{$F+}
procedure ColoSeleUpdateColoSele23;
begin
  if (ColoArea37Value = 0) and (ColoArea = 0) then
  begin
    ColoSeleUpdateColoSele19(0, 13);
  end
  else
  begin
    ColoSeleUpdateColoSele19(0, 7);
  end;
end;

{$F+}
procedure ColoSeleUpdateColoSele24(Arg5: Byte; Arg3: Byte; var Arg2);
begin
  Boolean(Arg2) := Byte(Arg2) = 0;
  ColoSeleUpdateColoSele14(Arg5, Arg3, StriMessGetStriMess27(Byte(Arg2)));
end;

{$F+}
procedure ColoSeleUpdateColoSele25(Arg5: Byte; Arg3: Byte; var Arg2);
begin
  Boolean(Arg2) := Byte(Arg2) = 0;
  ColoSeleUpdateColoSele14(Arg5, Arg3, StriMessGetStriMess28(Byte(Arg2)));
end;

{$F+}
procedure ColoSeleUpdateColoSele26(Arg7: Byte; Arg6: Byte; Arg4: Byte; Arg5: Byte; Arg3: Byte; Arg: Byte; Arg2: Byte);
var
  Temp11: TStr133;
  Value13: Byte;
  Temp12: TStr132 absolute Temp11;
begin
  CostArea99 := Arg3;
  Temp12 := Chr(ColoArea20View[Arg].v);
  for Value13 := Arg7 to Lo(Arg4 - 2) do
  begin
    Temp12 := Temp11+Chr(ColoArea24View[Arg].v);
  end;
  Temp12 := Temp11+Chr(ColoArea21View[Arg].v);
  ColoSeleUpdateColoSele14(Arg7, Arg6, Temp11);
  if Arg > 7 then
  begin
    Arg := 0;
  end;
  if Arg2 <> 0 then
  begin
    Temp12 := StriMessGetStriMess20(Chr(ColoArea25View[Arg].v), Arg4 - Arg7 - 1)+Chr(ColoArea25View[Arg].v);
    for Value13 := Lo(Arg6 + 1) to Arg5 do
    begin
      ColoSeleUpdateColoSele14(Arg7, Value13, Temp11);
    end;
  end
  else
  begin
    for Value13 := Lo(Arg6 + 1) to Arg5 do
    begin
      ColoSeleUpdateColoSele14(Arg7, Value13, Chr(ColoArea25View[Arg].v));
      ColoSeleUpdateColoSele14(Arg4, Value13, Chr(ColoArea25View[Arg].v));
    end;
  end;
  Temp12 := Chr(ColoArea22View[Arg].v);
  for Value13 := Arg7 to Lo(Arg4 - 2) do
  begin
    Temp12 := Temp11+Chr(ColoArea24View[Arg].v);
  end;
  Temp12 := Temp11+Chr(ColoArea23View[Arg].v);
  ColoSeleUpdateColoSele14(Arg7, Arg5, Temp11);
end;

{$F+}
procedure ColoSeleUpdateColoSele27(Arg7: Byte; Arg6: Byte; Arg4: Byte; Arg5: Byte; Arg3: Byte; Arg: Byte; Arg2: Byte);
var
  Num4: Word;
  Temp3: Word;
  Value14: Word;
  Num2: Word;
  Value15: Byte absolute Num4;
  Value6: Byte absolute Temp3;
  Value16: Byte absolute Value14;
  Value17: Byte absolute Num2;
  Idx: Integer absolute Num4;
  Idx2: Integer absolute Value14;
  Idx3: Integer absolute Temp3;
  Idx4: Integer absolute Num2;
begin
  Value14 := (Arg4 - Arg7) shr 1 + Arg7 + 2;
  Num4 := Value14 - 3;
  Num2 := (Arg5 - Arg6) shr 1 + Arg6 + 2;
  Temp3 := Num2 - 3;
  if Arg4 - Arg7 < 3 then
  begin
    Value14 := Arg4;
    Num4 := Arg7;
  end;
  if Arg5 - Arg6 < 3 then
  begin
    Num2 := Arg5;
    Temp3 := Arg6;
  end;
  repeat
    repeat
      repeat
        repeat
          ColoSeleUpdateColoSele26(Value15, Value6, Value16, Value17, Arg3, Arg, Arg2);
          Num4 := Num4 - 8;
          Value14 := Value14 + 8;
          if Arg7 > Idx then
          begin
            Num4 := Arg7;
          end;
          if Arg4 < Idx2 then
          begin
            Value14 := Arg4;
          end;
          Temp3 := Temp3 - 4;
          Num2 := Num2 + 4;
          if Arg6 > Idx3 then
          begin
            Temp3 := Arg6;
          end;
          if Arg5 < Idx4 then
          begin
            Num2 := Arg5;
          end;
          WaitMillis(HostArea * 5);
        until Arg7 = Num4;
      until Arg6 = Temp3;
    until Arg4 = Value14;
  until Arg5 = Num2;
  ColoSeleUpdateColoSele26(Value15, Value6, Value16, Value17, Arg3, Arg, Arg2);
end;

{$F+}
procedure WriteMemory(Arg8: Byte; Arg9: Byte; Arg10: Byte; Arg11: Byte; Arg7: Byte; Arg6: Byte; Arg4: Byte; Arg5: Byte;
  Arg3: Byte; Arg2: String);
var
  Num6: Word;
  Value9: Byte absolute Num6;
  Value10: Byte absolute Arg2;
begin
  if ColoArea4 <> 64 then
  begin
    { Allow for the width of the current screen. }
    if (Arg5 <> 0) and (Arg10 < ScreenCols) and (Arg11 < ScreenRows) then
    begin
      Inc(Arg10);
      Inc(Arg11);
    end;
    Inc(ColoArea4);
    ColoArea28View[ColoArea4].v := CursorCol;
    PhonArea33View[ColoArea4].v := OpCrtGetOpCrt10;
    WritArea88View[ColoArea4].v := CostArea99;
    DosUArea36View[ColoArea4].v := Arg8;
    ColoArea29View[ColoArea4].v := Arg9;
    DosUArea37View[ColoArea4].v := Arg10;
    ColoArea30View[ColoArea4].v := Arg11;
    WritArea86View[ColoArea4].v := ColoArea11;
    WritArea87View[ColoArea4].v := WritArea10Value;
    WritArea89View[ColoArea4].v := OpCrArea14Word;
    WritArea90View[ColoArea4].v := OpCrArea16Word;
    ColoArea33View[ColoArea4].v := ColoArea12;
    ColoArea12 := 0;
    ColoArea34View[ColoArea4].v := MousArea10Value;
    ColoSeleUpdateColoSele20(ColoArea31View[ColoArea4].v, ColoArea32View[ColoArea4].v);
    ColoSeleUpdateColoSele22;
    MousAsseUpdateMousAsse;
    { Check available heap space. }
    if (Arg10 - Arg8 + 1) shl 1 * (Arg11 - Arg9 + 1) + 2048>MemAvail then
    begin
      ColoSeleUpdateColoSele2;
      WriteLn('Not enough memory for window : ', ColoArea4);
      Halt(255);
    end;
    GetMem(ColoArea35View[ColoArea4].v, (Arg10 - Arg8 + 1) shl 1 * (Arg11 - Arg9 + 1));
    for Num6 := Arg9 - 1 to Arg11 - 1 do
    begin
      Move(Mem[VideoSeg: (Arg8 - 1) shl 1 + ScreenCols * Num6 shl 1], PFields(
ColoArea35View[ColoArea4].v)^[(Arg10 - Arg8 + 1) shl 1 * (Num6 - (Arg9 - 1))], (Arg10 - Arg8 + 1) shl 1);
    end;
    if Arg5 <> 0 then
    begin
      DosUArea38View[ColoArea4].v := 1;
      Dec(Arg10);
      Dec(Arg11);
    end
    else
    begin
      DosUArea38View[ColoArea4].v := 0;
    end;
    if WritArea11 <> 0 then
    begin
      Num6 := 800;
      while Num6 < 1400 do
      begin
        StartTone(Num6);
        Inc(Num6, Random(10) + 10);
        WaitMillis(1);
      end;
      StopTone;
      Num6 := 1400;
      while Num6 > 800 do
      begin
        StartTone(Num6);
        Dec(Num6, Random(10) + 10);
        WaitMillis(1);
      end;
      StopTone;
    end;
    if Arg4 > 7 then
    begin
      Arg4 := 0;
    end;
    if DialArea3 <> 0 then
    begin
      ColoSeleUpdateColoSele27(Arg8, Arg9, Arg10, Arg11, Arg7, Arg4, 1);
    end
    else
    begin
      ColoSeleUpdateColoSele26(Arg8, Arg9, Arg10, Arg11, Arg7, Arg4, 1);
    end;
    if Value10 <> 0 then
    begin
      Arg2 := Copy(Arg2, 1, Arg10 - Arg8 - 3);                        { Extract the required part of the string. }
      CostArea99 := Arg7;
      ColoSeleUpdateColoSele14(Arg10 - Value10 - 2, Arg9, Chr(ColorSpacesView[Arg4].v));
      ColoSeleUpdateColoSele14(Arg10 - 1, Arg9, Chr(ColoArea26View[Arg4].v));
      CostArea99 := Arg3;
      ColoSeleUpdateColoSele14(Arg10 - Value10 - 1, Arg9, Arg2);
    end;
    if Arg5 <> 0 then
    begin
      for Num6 := Arg9 + 1 to Arg11 do
      begin
        if Arg5 = 1 then
        begin
          ColoSeleUpdateColoSele9(Arg10 + 1, Value9, 8);
        end
        else if Arg5 = 2 then
        begin
          ColoSeleUpdateColoSele9(Arg10 + 1, Value9, ColoSeleGetColoSele2(Arg10 + 1, Value9) and 135);
        end;
      end;
      for Num6 := Arg8 + 1 to Arg10 + 1 do
      begin
        if Arg5 = 1 then
        begin
          ColoSeleUpdateColoSele9(Value9, Arg11 + 1, 8);
        end
        else if Arg5 = 2 then
        begin
          ColoSeleUpdateColoSele9(Value9, Arg11 + 1, ColoSeleGetColoSele2(Value9, Arg11 + 1) and 135);
        end;
      end;
    end;
    ColoSeleUpdateColoSele10(Arg8 + 1, Arg9 + 1, Arg10 - 1, Arg11 - 1, Arg6);
    CostArea99 := Arg6;
    if Arg4 = 0 then
    begin
      SetWindow(Arg8, Arg9, Arg10, Arg11);
      ColoArea11 := Arg8 - 1;
      WritArea10Value := Arg9 - 1;
    end
    else if (Arg4 = 6) or (Arg4 = 7) then
    begin
      SetWindow(Arg8, Arg9 + 1, Arg10, Arg11 - 1);
      ColoArea11 := Arg8 - 1;
      WritArea10Value := Arg9;
    end
    else
    begin
      SetWindow(Arg8 + 1, Arg9 + 1, Arg10 - 1, Arg11 - 1);
      ColoArea11 := Arg8;
      WritArea10Value := Arg9;
    end;
    MoveCursor(1, 1);                                                 { Position the cursor in the window. }
    ColoSeleUpdateColoSele19(ColoArea31View[ColoArea4].v, ColoArea32View[ColoArea4].v);
    ColoArea12 := 1;
  end;
end;

{$F+}
procedure ColoSeleUpdateColoSele28;
var
  Num4: Word;
begin
  if (ColoArea4 = 0) or (ColoArea4 <= ColoArea5) then
  begin
    Exit;
  end;
  MousAsseUpdateMousAsse;
  if WritArea11 <> 0 then
  begin
    Num4 := 1400;
    while Num4 > 800 do
    begin
      StartTone(Num4);
      Dec(Num4, Random(10) + 10);
      WaitMillis(1);
    end;
    StopTone;
    Num4 := 800;
    while Num4 < 1400 do
    begin
      StartTone(Num4);
      Inc(Num4, Random(10) + 10);
      WaitMillis(1);
    end;
    StopTone;
  end;
  for Num4 := ColoArea29View[ColoArea4].v - 1 to ColoArea30View[ColoArea4].v - 1 do
  begin
    { Copy the data to the destination. }
    Move(PFields(ColoArea35View[ColoArea4].v)^[(DosUArea37View[ColoArea4].v -
DosUArea36View[ColoArea4].v + 1) shl 1 * (Num4 - (ColoArea29View[ColoArea4].v - 1))], Mem[VideoSeg: (
DosUArea36View[ColoArea4].v - 1) shl 1 + ScreenCols * Num4 shl 1], (DosUArea37View[ColoArea4].v -
DosUArea36View[ColoArea4].v + 1) shl 1);
  end;
  FreeMem(ColoArea35View[ColoArea4].v, (DosUArea37View[ColoArea4].v -
DosUArea36View[ColoArea4].v + 1) shl 1 * (ColoArea30View[ColoArea4].v -
ColoArea29View[ColoArea4].v + 1));
  CostArea99 := WritArea88View[ColoArea4].v;
  ColoArea11 := WritArea86View[ColoArea4].v;
  WritArea10Value := WritArea87View[ColoArea4].v;
  OpCrArea14Word := WritArea89View[ColoArea4].v;
  OpCrArea16Word := WritArea90View[ColoArea4].v;
  ColoArea12 := ColoArea33View[ColoArea4].v;
  { Position the cursor in the window. }
  MoveCursor(ColoArea28View[ColoArea4].v, PhonArea33View[ColoArea4].v);
  ColoSeleUpdateColoSele19(ColoArea31View[ColoArea4].v, ColoArea32View[ColoArea4].v);
  MousAsseUpdateMousAsse2(ColoArea34View[ColoArea4].v);
  Dec(ColoArea4);
end;

{$F+}
procedure ColoSeleUpdateColoSele29;
var
  Value3: Byte;
  Num4: TByteArray1;
begin
  Value3 := ColoArea5;
  ColoArea5 := 0;
  while ColoArea4 > ColoArea5 do
  begin
    ColoSeleUpdateColoSele28;
  end;
  ColoArea5 := Value3;
end;

{$F+}
procedure ColoSeleUpdateColoSele30;
begin
  if FileArea45 <> 0 then
  begin
    WriteMemory(1, 1, ScreenCols, ScreenRows, 0, 0, 0, 0, 0, '');
  end;
end;

{$F+}
procedure ColoSeleUpdateColoSele31;
begin
  if FileArea45 <> 0 then
  begin
    ColoSeleUpdateColoSele28;
  end;
end;

{$F+}
function ColoSeleGetColoSele4(Arg7: Word; Arg6: Byte; Arg4: Byte; Arg5: Byte; Arg3: Byte; var Arg2): Word;
var
  Value18: Byte;
  Temp3: Byte;
  Value19: Byte;
  Value14: Byte;
  Value20: Byte;
  Temp13: Boolean absolute Value20;
  Value21: Byte absolute Arg7;
  {$F+}
  procedure UpdateColor;
  var
    Value22: Byte;
    Value23: Byte;
  begin
    if Value20 <> 0 then
    begin
      Value14 := 128;
    end
    else
    begin
      Value14 := 0;
    end;
    for Value23 := 0 to 7 do
    begin
      for Value22 := 0 to 15 do
      begin
        ColoSeleUpdateColoSele16(Value22 + 3, Value23 + 4, Value23 shl 4 + Value22 + Value14, #254);
      end;
    end;
  end;

begin
  if Byte(Arg2) and 128 = 128 then
  begin
    Value20 := 1;
  end
  else
  begin
    Value20 := 0;
  end;
  Byte(Arg2) := Byte(Arg2) and 127;
  WriteMemory(Value21, Arg6, Value21 + 21, Arg6 + 16, Arg4, Arg5, 3, 1, 30, ' Select color ');
  ColoSeleUpdateColoSele22;
  ColoSeleUpdateColoSele16(1, 13, Arg5, ' B-Blink/Intensity ');
  UpdateColor;
  Value18 := Byte(Arg2) mod 16;
  Temp3 := Byte(Arg2) shr 4;
  repeat
    ColoSeleUpdateColoSele16(Value18 + 3, Temp3 + 4, Temp3 shl 4 + Value18 + Value14, #15);
    CostArea99 := Temp3 shl 4 + Value18 + Value14;
    ColoSeleUpdateColoSele14(1, 2, '    Sample color    ');
    Value19 := CostArea99;
    CostArea99 := Arg5;
    ColoSeleUpdateColoSele14(3, 14, StriMessGetStriMess25(Value19)+','+DosUti29GetDosUti293(Value19)+'h,'+
  StriMessGetStriMess(Value19, 3));
    ColoSeleUpdateColoSele14(3, 3, '                ');
    ColoSeleUpdateColoSele14(Value18 + 3, 3, #25);
    ColoSeleUpdateColoSele14(3, 12, '                ');
    ColoSeleUpdateColoSele14(Value18 + 3, 12, #24);
    for Value19 := 0 to 7 do
    begin
      ColoSeleUpdateColoSele14(2, Value19 + 4, ' ');
      ColoSeleUpdateColoSele14(19, Value19 + 4, ' ');
    end;
    ColoSeleUpdateColoSele14(2, Temp3 + 4, #26);
    ColoSeleUpdateColoSele14(19, Temp3 + 4, #27);
    MoveCursor(Value18 + 3, Temp3 + 4);                               { Position the cursor in the window. }
    if ConnArea <> 0 then
    begin
      UpdateMousAsse;
      MousAsseUpdateMousAsse15(Value21 + 1, Arg6 + 1, Value21 + 20, Arg6 + 15);
    end;
    while MousAsseGetMousAsse2 = 0 do
    begin
    end;
    ColoSeleUpdateColoSele16(Value18 + 3, Temp3 + 4, Temp3 shl 4 + Value18 + Value14, #254);
    if KeyReady <> 0 then
    begin
      LastKey := GetDosUti27;                                         { Check the keyboard input. }
    end
    else if GetMousAsse <> 0 then
    begin
      LastKey := MousAsseGetMousAsse;
      if LastKey = 60928 then
      begin
        LastKey := 27;
      end
      else if (LastKey = 61184) and (SetuArea16 >= 3) and (EntrArea10 >= 4) and (SetuArea16 <= 18) and (EntrArea10 <= 11)
  then
      begin
        Value18 := SetuArea16 - 3;
        Temp3 := EntrArea10 - 4;
        LastKey := 13;                                                { Check the keyboard input. }
      end;
    end;
    if ConnArea <> 0 then
    begin
      MousAsseUpdateMousAsse;
      MousAsseUpdateMousAsse3;
    end;
    case LastKey of
      327:
        begin
          Temp3 := 0;
          Value18 := 0;
        end;
      328:
        begin
          if Temp3 = 0 then
          begin
            Temp3 := 7;
          end
          else
          begin
            Dec(Temp3);
          end;
        end;
      336:
        begin
          if Temp3 = 7 then
          begin
            Temp3 := 0;
          end
          else
          begin
            Inc(Temp3);
          end;
        end;
      333:
        begin
          if Value18 = 15 then
          begin
            Value18 := 0;
          end
          else
          begin
            Inc(Value18);
          end;
        end;
      331:
        begin
          if Value18 = 0 then
          begin
            Value18 := 15;
          end
          else
          begin
            Dec(Value18);
          end;
        end;
      66, 98:
        begin
          Temp13 := Value20 = 0;
          UpdateColor;
        end;
    end;
  until (LastKey = 13) or (LastKey = 27) or (LastKey = 32);           { Check the keyboard input. }
  if LastKey <> 27 then
  begin
    if Value20 <> 0 then
    begin
      Byte(Arg2) := Temp3 shl 4 + Value18 or 128;
    end
    else
    begin
      Byte(Arg2) := Temp3 shl 4 + Value18;
    end;
  end;
  ColoSeleGetColoSele4 := LastKey;                                    { Check the keyboard input. }
  LastKey := 0;
  ColoSeleUpdateColoSele28;
end;

{$F+}
function GetAscii(Arg10: Byte; Arg11: Byte; Arg7: Byte; Arg6: Byte; Arg4: Byte; Arg5: Byte; var Arg; Arg2: Byte): Word;
var
  Value18: Byte;
  Temp3: Byte;
  Value19: Byte;
begin
  if FileArea45 <> 0 then
  begin
    WriteMemory(1, 1, ScreenCols, ScreenRows, 0, 0, 0, 0, 0, '');
  end;
  if Arg2 <> 0 then
  begin
    WriteMemory(Arg10, Arg11, Arg10 + 37, Arg11 + 23, Arg6, Arg4, 3, 1, Arg5, ' Ascii chart ');
  end
  else
  begin
    WriteMemory(Arg10, Arg11, Arg10 + 38, Arg11 + 23, Arg6, Arg4, 3, 1, Arg5, ' Select character ');
  end;
  ColoSeleUpdateColoSele22;
  CostArea99 := Arg4;
  for Temp3 := 0 to 15 do
  begin
    for Value18 := 0 to 15 do
    begin
      ColoSeleUpdateColoSele14(Value18 shl 1 + 4, Temp3 + 4, Chr(Temp3 shl 4 + Value18));
    end;
  end;
  if Arg2 <> 0 then
  begin
    while KeyReady = 0 do
    begin
    end;
    LastKey := GetDosUti27;                                           { Check the keyboard input. }
  end
  else
  begin
    ColoSeleUpdateColoSele14(6, 21, 'Alt-num keypad to position');
    CostArea99 := Arg4;
    ColoSeleUpdateColoSele14(3, 2, '   ASCII     HEX dd BIN ');
    CostArea99 := Arg6;
    Value18 := Byte(Arg) mod 16;
    Temp3 := Byte(Arg) shr 4;
    repeat
      ColoSeleUpdateColoSele9(Value18 shl 1 + 4, Temp3 + 4, Arg7);
      ColoSeleUpdateColoSele14(4, 2, Chr(Temp3 shl 4 + Value18));
      ColoSeleUpdateColoSele14(12, 2, StriMessGetStriMess(Lo(Temp3 shl 4 + Value18), 3));
      ColoSeleUpdateColoSele14(20, 2, DosUti29GetDosUti293(Temp3 shl 4 + Value18));
      ColoSeleUpdateColoSele14(27, 2, DosUti29GetDosUti294(Lo(Temp3 shl 4 + Value18), 8));
      ColoSeleUpdateColoSele14(3, 3, '                                ');
      ColoSeleUpdateColoSele14(Value18 shl 1 + 4, 3, #25);
      ColoSeleUpdateColoSele14(3, 20, '                                ');
      ColoSeleUpdateColoSele14(Value18 shl 1 + 4, 20, #24);
      for Value19 := 0 to 15 do
      begin
        ColoSeleUpdateColoSele14(2, Value19 + 4, ' ');
        ColoSeleUpdateColoSele14(35, Value19 + 4, ' ');
      end;
      ColoSeleUpdateColoSele14(2, Temp3 + 4, #26);
      ColoSeleUpdateColoSele14(35, Temp3 + 4, #27);
      MoveCursor(4, 2);                                               { Position the cursor in the window. }
      if ConnArea <> 0 then
      begin
        UpdateMousAsse;
        MousAsseUpdateMousAsse15(Arg10 + 1, Arg11 + 1, Arg10 + 36, Arg11 + 21);
      end;
      while MousAsseGetMousAsse2 = 0 do
      begin
      end;
      ColoSeleUpdateColoSele9(Value18 shl 1 + 4, Temp3 + 4, Arg4);
      if KeyReady <> 0 then
      begin
        LastKey := GetDosUti27;                                       { Check the keyboard input. }
      end
      else if GetMousAsse <> 0 then
      begin
        LastKey := MousAsseGetMousAsse;
        if LastKey = 60928 then
        begin
          LastKey := 27;
        end
        else if (LastKey = 61184) and (SetuArea16 >= 4) and (EntrArea10 >= 4) and (SetuArea16 <= 34) and (EntrArea10 <=
  19) then
        begin
          Value18 := (SetuArea16 - 4) shr 1;
          Temp3 := EntrArea10 - 4;
          LastKey := 13;                                              { Check the keyboard input. }
        end;
      end;
      if ConnArea <> 0 then
      begin
        MousAsseUpdateMousAsse;
        MousAsseUpdateMousAsse3;
      end;
      case LastKey of
        0..12, 14..26, 28..255:
          begin
            Temp3 := LastKey shr 4;                                   { Check the keyboard input. }
            Value18 := LastKey mod 16;
          end;
        327:
          begin
            Temp3 := 0;
            Value18 := 0;
          end;
        328:
          begin
            if Temp3 = 0 then
            begin
              Temp3 := 15;
            end
            else
            begin
              Dec(Temp3);
            end;
          end;
        336:
          begin
            if Temp3 = 15 then
            begin
              Temp3 := 0;
            end
            else
            begin
              Inc(Temp3);
            end;
          end;
        333:
          begin
            if Value18 = 15 then
            begin
              Value18 := 0;
            end
            else
            begin
              Inc(Value18);
            end;
          end;
        331:
          begin
            if Value18 = 0 then
            begin
              Value18 := 15;
            end
            else
            begin
              Dec(Value18);
            end;
          end;
      end;
    until (LastKey = 13) or (LastKey = 27) or (LastKey = 32);         { Check the keyboard input. }
    if LastKey <> 27 then
    begin
      Byte(Arg) := Temp3 shl 4 + Value18;
    end;
    GetAscii := LastKey;
    LastKey := 0;
  end;
  ColoSeleUpdateColoSele28;
  if FileArea45 <> 0 then
  begin
    ColoSeleUpdateColoSele28;
  end;
end;

{$F+}
procedure ColoSeleUpdateColoSele32(Arg3: Word; Arg: Word; Arg2: Word);
begin
  asm
    mov dx,ds
    mov cx,word ptr VideoSegValue
    mov ds,cx
    mov es,cx
    mov si,word ptr Arg3
    mov di,word ptr Arg
    mov cx,word ptr Arg2
    cld
    cmp si,di
    jae @@Temp14
    mov bx,cx
    shl bx,1
    dec bx
    dec bx
    add si,bx
    add di,bx
    std
  @@Temp14:
    rep movsw
    mov ds,dx
  end;
end;

{$F+}
procedure ColoSeleUpdateColoSele33(Arg7: Byte; Arg6: Byte; Arg4: Byte; Arg5: Byte; Arg3: Byte; Arg: Byte; Arg2: Byte);
var
  Value3: Byte;
begin
  if Arg6 > Arg5 then
  begin
    Arg6 := Arg5;
  end;
  if Arg4 > Arg3 then
  begin
    Arg4 := Arg3;
  end;
  if Arg = 0 then
  begin
    ColoSeleUpdateColoSele12(Arg6, Arg4, Arg5, Arg3, Arg2, 32);
  end
  else
  begin
    case Arg7 of
      1:
        begin
          if Arg > Arg3 - Arg4 + 1 then
          begin
            Arg := Arg3 - Arg4 + 1;
          end;
          if ColoArea36 <> 0 then
          begin
            for Value3 := Lo(Arg4 + Arg) to Arg3 do
            begin
              ColoSeleUpdateColoSele32(GetColoSele(Arg6, Value3), GetColoSele(Arg6, Value3 - Arg), Arg5 - Arg6 + 1);
            end;
          end
          else
          begin
            if ColoArea12 <> 0 then
            begin
              Inc(Arg6, ColoArea11);
              Inc(Arg4, WritArea10Value);
              Inc(Arg5, ColoArea11);
              Inc(Arg3, WritArea10Value);
            end;
            asm
              mov ah,6
              mov al,byte ptr Arg
              mov bh,byte ptr CostArea99
              mov cl,byte ptr Arg6
              mov ch,byte ptr Arg4
              mov dl,byte ptr Arg5
              mov dh,byte ptr Arg3
              dec cl
              dec ch
              dec dl
              dec dh
              int $10
            end;
            if ColoArea12 <> 0 then
            begin
              Dec(Arg6, ColoArea11);
              Dec(Arg4, WritArea10Value);
              Dec(Arg5, ColoArea11);
              Dec(Arg3, WritArea10Value);
            end;
          end;
          ColoSeleUpdateColoSele12(Arg6, Arg3 - Arg + 1, Arg5, Arg3, Arg2, 32);
        end;
      2:
        begin
          if Arg > Arg3 - Arg4 + 1 then
          begin
            Arg := Arg3 - Arg4 + 1;
          end;
          if ColoArea36 <> 0 then
          begin
            for Value3 := Lo(Arg3 - Arg) downto Arg4 do
            begin
              ColoSeleUpdateColoSele32(GetColoSele(Arg6, Value3), GetColoSele(Arg6, Value3 + Arg), Arg5 - Arg6 + 1);
            end;
          end
          else
          begin
            if ColoArea12 <> 0 then
            begin
              Inc(Arg6, ColoArea11);
              Inc(Arg4, WritArea10Value);
              Inc(Arg5, ColoArea11);
              Inc(Arg3, WritArea10Value);
            end;
            asm
              mov ah,7
              mov al,byte ptr Arg
              mov bh,byte ptr CostArea99
              mov cl,byte ptr Arg6
              mov ch,byte ptr Arg4
              mov dl,byte ptr Arg5
              mov dh,byte ptr Arg3
              dec cl
              dec ch
              dec dl
              dec dh
              int $10
            end;
            if ColoArea12 <> 0 then
            begin
              Dec(Arg6, ColoArea11);
              Dec(Arg4, WritArea10Value);
              Dec(Arg5, ColoArea11);
              Dec(Arg3, WritArea10Value);
            end;
          end;
          ColoSeleUpdateColoSele12(Arg6, Arg4, Arg5, Arg4 + Arg - 1, Arg2, 32);
        end;
      3:
        begin
          if Arg > Arg5 - Arg6 + 1 then
          begin
            Arg := Arg5 - Arg6 + 1;
          end;
          for Value3 := Arg4 to Arg3 do
          begin
            ColoSeleUpdateColoSele32(GetColoSele(Arg6 + Arg, Value3), GetColoSele(Arg6, Value3), Arg5 - (Arg6 + Arg) + 1);
          end;
          ColoSeleUpdateColoSele12(Arg5 - Arg + 1, Arg4, Arg5, Arg3, Arg2, 32);
        end;
      4:
        begin
          if Arg > Arg5 - Arg6 + 1 then
          begin
            Arg := Arg5 - Arg6 + 1;
          end;
          for Value3 := Arg4 to Arg3 do
          begin
            ColoSeleUpdateColoSele32(GetColoSele(Arg6, Value3), GetColoSele(Arg6 + Arg, Value3), Arg5 - (Arg6 + Arg) + 1);
          end;
          ColoSeleUpdateColoSele12(Arg6, Arg4, Arg6 + Arg - 1, Arg3, Arg2, 32);
        end;
    end;
  end;
end;

{$F+}
procedure ColoSeleUpdateColoSele34(Arg: Byte; Arg2: Byte);
begin
  asm
    mov ah,2
    mov dl,byte ptr Arg
    dec dl
    mov dh,byte ptr Arg2
    dec dh
    mov bh,0
    int $10
  end;
end;

{$F+}
procedure ColoSeleUpdateColoSele35;
var
  Dispatch4: TByteArray20;
  Num: Word absolute Dispatch4;
  Temp8: TFields3 absolute Dispatch4;
  Value24: Byte absolute Dispatch4;
  Temp15: TFields6 absolute Dispatch4;
  Total2: Longint absolute Dispatch4;
  Temp2: TFields2 absolute Dispatch4;
begin
  ColoArea := 4;
  Num := 7168;
  Temp8.v := 65535;
  Intr(16, Registers(Dispatch4));                                     { Call the Video BIOS. }
  if Value24 <> 28 then
  begin
    ColoArea := 3;
    Num := 4608;
    Temp15.v := 50;
    Intr(16, Registers(Dispatch4));
    if Value24 = 18 then
    begin
      Exit;
    end;
    Num := 4609;
    Temp15.v := 50;
    Intr(16, Registers(Dispatch4));                                   { Call the Video BIOS. }
    ColoArea := 2;
    Total2 := -15724032;
    Temp8.v := 65535;
    Intr(16, Registers(Dispatch4));
    if (Temp8.v <> 65535) and (Temp2.v <= 1) then
    begin
      if (Temp2.v = 0) and (ColoArea2 <> 7) then
      begin
        Exit;
      end
      else if (Temp2.v = 1) and (ColoArea2 = 7) then
      begin
        Exit;
      end;
    end;
    ColoArea := 1;
    if ColoArea2 <> 7 then
    begin
      Exit;
    end;
    ColoArea := 0;
  end;
end;

{$F+}
procedure ColoSeleUpdateColoSele36(Arg2: Word);
begin
  if Arg2 = 65535 then
  begin
    ColoSeleUpdateColoSele35;
  end
  else
  begin
    if Arg2 = 0 then
    begin
      VideoSeg := 45056;                                              { Access display memory directly. }
    end
    else
    begin
      VideoSeg := 47104;
    end;
    ErroArea8Flag := VideoSeg = 47104;
  end;
  ColoSeleUpdateColoSele3;
  PhonArea12 := ScreenRows;
  PhonArea13 := ScreenCols;                                           { Allow for the width of the current screen. }
  if ColoArea = 1 then
  begin
    OpCrArea13 := 1;
  end
  else
  begin
    OpCrArea13 := 0;
  end;
end;

{$F+}
procedure ColoSeleUpdateColoSele37;
var
  Num4: Word;
  Temp3: TByteArray2;
  Dispatch5: TByteArray20;
  Num7: Word absolute Dispatch5;
  Temp16: TFields4 absolute Dispatch5;
  Temp17: TFields5 absolute Dispatch5;
  Temp18: TFields7 absolute Dispatch5;
  Temp19: TFields8 absolute Dispatch5;
  Value6: Byte absolute Temp3;
  Temp20: TFields9 absolute Dispatch5;
begin
  Num7 := 17420;
  Temp16.v := 3;
  Temp17.v := 106;
  Temp18.v := SSeg;
  Temp19.v := Ofs(Value6);
  Intr(33, Registers(Dispatch5));                                     { Call the DOS services. }
  if Temp20.v and 1 = 0 then
  begin
    PbSeArea4 := Num4;
  end;
end;

{$F+}
procedure ColoSeleUpdateColoSele38(Arg2: Word);
var
  Temp21: TByteArray74;
  Dispatch36: TByteArray74;
  Temp22: TByteArray74;
  Value25: Byte;
  Value26: Byte;
  Temp23: TStr72 absolute Temp21;
  Temp24: TStr72 absolute Dispatch36;
  Temp25: TStr72 absolute Temp22;
  Temp26: TItems3 absolute Temp22;
  Temp27: TItems3 absolute Temp21;
  Temp28: TItems3 absolute Dispatch36;
begin
  Temp23 := ('         '#218#191#192#217#196#179#195#180#197+#201#187#200#188#205#186#204#185#206+
#213#184#212#190#205#179#198#181#216+#214#183#211#189#196#186#199#182#215'****-|||*'+
#196#196#196#196#196' '#195#180#197#205#205#205#205#205' '#198#181#216);
  Temp24 := ('         '#218#191#192#217#196#179#195#180#197+#201#187#200#188#205#186#204#185#206+
#218#191#192#217#196#179#195#180#216+#201#187#200#188#205#186#204#185#215'****-|||*'+
#196#196#196#196#196' '#195#180#197#205#205#205#205#205' '#204#185#206);
  Temp25 := ('         ++++-|+++++++-|+++++++-|+++'+'++++-|+++****-|||+----- +++===== +++');
  case Arg2 of
    100:
      begin
        for Value25 := 0 to 7 do
        begin
          for Value26 := 1 to 9 do
          begin
            ColoArea19View[Value25][Value26] := Temp26[Value25 * 9 + Value26];
          end;
        end;
        CostArea3 := 43;
        CostArea4 := 43;
        ModeArea5 := 43;
        ModeArea6 := 43;
        ScrArea21 := 43;
        ScrArea22 := 43;
        EntrArea6 := 124;
        EntrArea7 := 124;
        ColoArea14 := 61;
        ColoArea15 := 43;
        ColoArea16 := 43;
        ColoArea17 := 43;
        ColoArea18 := 43;
        InfoArea := 45;
        CostArea5 := 124;
      end;
    865:
      begin
        for Value25 := 0 to 7 do
        begin
          for Value26 := 1 to 9 do
          begin
            ColoArea19View[Value25][Value26] := Temp27[Value25 * 9 + Value26];
          end;
        end;
        CostArea3 := 209;
        CostArea4 := 207;
        ModeArea5 := 198;
        ModeArea6 := 181;
        ScrArea21 := 198;
        ScrArea22 := 181;
        EntrArea6 := 221;
        EntrArea7 := 222;
        ColoArea14 := 205;
        ColoArea15 := 213;
        ColoArea16 := 184;
        ColoArea17 := 212;
        ColoArea18 := 190;
        InfoArea := 196;
        CostArea5 := 179;
      end;
  else
    for Value25 := 0 to 7 do
    begin
      for Value26 := 1 to 9 do
      begin
        ColoArea19View[Value25][Value26] := Temp28[Value25 * 9 + Value26];
      end;
    end;
    CostArea3 := 194;
    CostArea4 := 193;
    ModeArea5 := 195;
    ModeArea6 := 180;
    ScrArea21 := 204;
    ScrArea22 := 185;
    EntrArea6 := 219;
    EntrArea7 := 219;
    ColoArea14 := 196;
    ColoArea15 := 218;
    ColoArea16 := 191;
    ColoArea17 := 192;
    ColoArea18 := 217;
    InfoArea := 196;
    CostArea5 := 179;
  end;
end;

{$F+}
procedure ColoSeleUpdateColoSele39(Arg2: Byte);
var
  Dispatch4: TByteArray20;
  Num: Word absolute Dispatch4;
  Temp2: TFields2 absolute Dispatch4;
  Temp29: TFields10 absolute Dispatch4;
begin
  if not (ColoArea in [2..4]) then
  begin
    Exit;
  end;
  Num := 4099;
  Temp2.v := 0;
  Temp29.v := Arg2 = 0;
  Intr(16, Registers(Dispatch4));                                     { Call the Video BIOS. }
end;

{$F+}
procedure ColoSeleUpdateColoSele40;
begin
  if (PbSeArea4 <> 865) and (PbSeArea4 <> 863) and (PbSeArea4 <> 860) and (PbSeArea4 <> 437) and (PbSeArea4 <> 0) then
  begin
    ColoSeleUpdateColoSele38(850);
  end
  else
  begin
    ColoSeleUpdateColoSele38(865);
  end;
end;

{$F+}
procedure ClearColoSele;
var
  Dispatch4: TByteArray20;
  Num: Word absolute Dispatch4;
  Value24: Byte absolute Dispatch4;
begin
  ColoSeleUpdateColoSele37;
  ColoSeleUpdateColoSele40;
  FillChar(ColoArea28, 1430, 0);                                      { Initialise the work area. }
  DosUArea36View[ColoArea4].v := 1;
  ColoArea29View[ColoArea4].v := 1;
  DosUArea37View[ColoArea4].v := OpCrArea16 + 1;
  ColoArea30View[ColoArea4].v := OpCrArea17 + 1;
  WritArea89View[ColoArea4].v := OpCrArea14Word;
  WritArea90View[ColoArea4].v := OpCrArea16Word;
  ColoArea28View[ColoArea4].v := CursorCol;
  PhonArea33View[ColoArea4].v := OpCrtGetOpCrt10;
  PhonArea11 := CostArea99;
  Num := 3840;
  Intr(16, Registers(Dispatch4));                                     { Call the Video BIOS. }
  if Value24 = 7 then
  begin
    VideoSeg := 45056;
  end
  else
  begin
    VideoSeg := 47104;
  end;
  ColoArea2 := Value24;
  ErroArea8Flag := VideoSeg = 47104;                                  { Access display memory directly. }
  ColoSeleUpdateColoSele20(PhonArea7, PhonArea8);
end;

{$F+}
procedure ColoSeleUpdateColoSele41;
begin
  ClearColoSele;
end;

end.
