{ Window manager. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit Windows;
interface
uses Imports;
procedure WindowsUpdateWindows40;
procedure PositionWindows;
procedure PositionWindows2;
procedure WindowsCallDos;
procedure WindowsUpdateWindows41;
procedure ProcessWindows4;
procedure WindowsUpdateWindows42;
function WindowsGetWindows4(Arg: byte; Arg2: byte): word;
procedure WaitRetrace;
function ReadCellChar(Col: byte; Row: byte): char;
function ReadCellAttr(Col: byte; Row: byte): char;
procedure PutCellChar(Col: byte; Row: byte; Ch: char);
procedure PutCellAttr(Col: byte; Row: byte; Attr: char);
function GetWindows(Arg2: byte): char;
procedure ColourRect(Left: byte; Top: byte; Right: byte; Bottom: byte; Attr: byte);
procedure ProcessWindows(Arg5: byte; Arg4: byte; Arg3: byte; Arg: byte; Arg2: byte);
procedure WindowsUpdateWindows43(Arg6: char; Arg5: char; Arg4: char; Arg3: char; Arg: char; Arg2: byte);
procedure ProcessWindows3(Arg4: byte; Arg3: byte; Arg: byte; Arg2: byte);
procedure WriteAt(Col: byte; Row: byte; S: string);
procedure WindowsUpdateWindows44(Arg4: byte; Arg3: byte; Arg2: string);
procedure WriteColourAt(Col: byte; Row: byte; Attr: char; S: string);
procedure WindowsCopyText(Arg4: byte; Arg3: byte; Arg2: string);
procedure WriteNumberAt(Arg4: byte; Arg3: byte; Arg2: longint);
procedure SetCursorPos(Col: byte; Row: byte);
procedure WindowsCallDos2(var Arg3; var Arg2);
procedure RunWindows3;
procedure RunWindows4;
procedure RunWindows5;
procedure ToggleOnOff(Arg4: byte; Arg3: byte; var Arg2);
procedure ToggleYesNo(Arg4: byte; Arg3: byte; var Arg2);
procedure DrawWindows(Arg7: byte; Arg6: byte; Arg5: byte; Arg4: byte; Arg3: char; Arg: byte; Arg2: byte);
procedure PollWindows(Arg7: byte; Arg6: byte; Arg5: byte; Arg4: byte; Arg3: byte; Arg: byte; Arg2: byte);
procedure OpenWindow(Arg8: byte; Arg9: byte; Arg10: char; Arg11: char; Arg7: char; Arg6: char; Arg5: byte; Arg4: byte;
    Arg3: char; Arg2: string);
procedure CloseWindow;
procedure WindowsUpdateWindows45;
procedure RunWindows7(Arg3: word; Arg: word; Arg2: word);
procedure DispatchWindows(Arg7: byte; Arg6: byte; Arg5: byte; Arg4: byte; Arg3: byte; Arg: byte; Arg2: byte);
procedure RunWindows10(Arg: byte; Arg2: byte);
procedure WindowsCallDos3;
procedure SetWindows2(Arg2: word);
procedure WindowsUpdateWindows46;
procedure WindowsUpdateWindows47(Arg2: word);
procedure WindowsCallDos6(Arg2: byte);
procedure WindowsUpdateWindows48;
procedure WindowsClearWindows2;
procedure WindowsUpdateWindows49;
implementation

{ Update WindArea5, WindArea6, WindArea7. }
procedure WindowsUpdateWindows40;

begin
  WindArea5 := UpdateOpCrt6;
  WindArea6 := UpdateOpCrt7;
  WindArea7 := UserArea76;
  WindArea8 := OpCrArea14;
  WindArea9 := OpCrArea16;
end;


{ Update UserArea76, OpCrArea14, OpCrArea16 and call UpdateOpCrt5. }
procedure PositionWindows;

begin
  UpdateOpCrt5(ord(WindArea5), WindArea6);
  UserArea76 := WindArea7;
  OpCrArea14 := WindArea8;
  OpCrArea16 := WindArea9;
end;


{ Call WindowsUpdateWindows43 and UpdateOpCrt5. }
procedure PositionWindows2;

begin
  WindowsUpdateWindows43(char(1), char(1), ScreenCols, ScreenRows, UserArea76, 32);
  UpdateOpCrt5(1, 1);
end;


{ Update ScreenCols, CentreCol, DgroArea258 and call Intr. }
procedure WindowsCallDos;
var
  Temp: TByteArray16;  { temp }
  Value: byte;
  Temp2: TByteArray1;  { temp2 }
  Num: word;
  Value2: TFields absolute Num;

begin
  Num := 3840;
  Intr(16, Num);                                                      { Call the Video BIOS. }
  if StarArea7>#0 then begin
    ScreenCols := StarArea7;
  end else begin
    ScreenCols := Value2.f;
  end;
  CentreCol := ord(ScreenCols) shr 1;
  DgroArea258 := Value;
  if StarArea6>#0 then begin
    ScreenRows := StarArea6;
  end else if WindArea<=1 then begin
    ScreenRows := chr(25);                                            { Allow for the current screen height. }
  end else begin
    ScreenRows := char(BiosLastRow+1);
  end;
  if ScreenRows<#25 then begin
    ScreenRows := chr(25);
  end else if ScreenRows>'d' then begin
    ScreenRows := chr(100);
  end;
  if ScreenCols<'P' then begin
    ScreenCols := chr(80);                                            { Allow for the width of the current screen. }
  end else if ScreenCols>#200 then begin
    ScreenCols := chr(200);
  end;
  OpCrArea14 := 0;
  OpCrArea16 := ord(ScreenRows) shl 8+ord(ScreenCols)-1;
  UpdateOpCrt4;
end;


{ Call UpdateOpCrt8 and WindowsCallDos. }
procedure WindowsUpdateWindows41;

begin
  UpdateOpCrt8(3);
  WindowsCallDos;
end;


{ Update Temp, Total, Temp4 and call UpdateOpCrt8. }
procedure ProcessWindows4;
var
  Temp3: longint;  { temp3 }
  Temp4: longint;  { temp4 }
  Total: longint;  { total }
  Temp: longint;  { temp }
  Temp2: word;  { temp2 }
  Value3: byte;
  Num: byte;
  Temp5: TWordArray1 absolute Temp2;

begin
  if WindArea=4 then begin
    UpdateOpCrt8(3);
    Temp := 218500113;
    Total := -368034297;
    Temp4 := -552432623;
    Temp3 := 102164245;
    memw[64: $4C] := 8192;
    mem[64: $84] := 29;
    Temp2 := memw[64: $63];
    asm
      cli
    end;
    for Value3 := 1 to 8 do begin
      portw[Temp2] := Temp5[Value3];                                  { Access the hardware port. }
    end;
    Num := port[972];
    Num := Num and 51;
    Num := Num or 196;
    asm
      mov al,byte ptr Num
      mov dx,offset FaxCArea3
      out dx,al
      sti
      mov ah,$12
      mov bl,$20
      int $10
    end;
    WindowsCallDos;
  end;
end;


{ Call UpdateOpCrt8 and WindowsCallDos. }
procedure WindowsUpdateWindows42;

begin
  UpdateOpCrt8(259);
  WindowsCallDos;
end;


{ Load the row and column before testing the active display mode. }
function WindowsGetWindows4(Arg: byte; Arg2: byte): word; assembler;

  asm
    mov dh,byte ptr Arg
    mov dl,byte ptr Arg2
    cmp byte ptr WinPArea18,0
    je @Branch1
    add dh,byte ptr WindArea10
    add dl,byte ptr WindArea11
  @Branch1:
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


{ Wait for the display retrace. }
procedure WaitRetrace;

begin
  asm
    mov dx,$3DA
  @Branch2:
    in al,dx
    test al,1
    jne @Branch2
    cli
    in al,dx
    test al,1
    jne @Branch2
    sti
  end;
end;


{ Apply inc to Col. }
function ReadCellChar(Col: byte; Row: byte): char;
var
  Num2: char;

begin
  if OpCrArea12<>0 then begin
    { Access display memory directly. }
    ReadCellChar := char(mem[VideoSeg: WindowsGetWindows4(Col, Row)]);
  end else begin
    if WinPArea18Flag then begin
      inc(Col, WindArea10);
      inc(Row, WindArea11);
    end;
    asm
      mov ah,2
      mov dl,byte ptr Col
      mov dh,byte ptr Row
      dec dl
      dec dh
      mov bh,0
      int $10
      mov ah,8
      mov bh,0
      int $10
      mov byte ptr Num2,al
    end;
    ReadCellChar := Num2;
  end;
end;


{ Apply inc to Col. }
function ReadCellAttr(Col: byte; Row: byte): char;
var
  Num2: char;

begin
  if OpCrArea12<>0 then begin
    { Access display memory directly. }
    ReadCellAttr := char(mem[VideoSeg: WindowsGetWindows4(Col, Row)+1]);
  end else begin
    if WinPArea18Flag then begin
      inc(Col, WindArea10);
      inc(Row, WindArea11);
    end;
    asm
      mov ah,2
      mov dl,byte ptr Col
      mov dh,byte ptr Row
      dec dl
      dec dh
      mov bh,0
      int $10
      mov ah,8
      mov bh,0
      int $10
      mov byte ptr Num2,ah
    end;
    ReadCellAttr := Num2;
  end;
end;


{ Call WaitRetrace. }
procedure PutCellChar(Col: byte; Row: byte; Ch: char);
var
  Temp6: char;  { temp6 }

begin
  if WindArea12<>0 then begin
    if OpCrArea12<>0 then begin
      if OpCrArea13 then begin
        WaitRetrace;
      end;
      char(mem[VideoSeg: WindowsGetWindows4(Col, Row)]) := Ch;        { Access display memory directly. }
    end else begin
      if WinPArea18Flag then begin
        inc(Col, WindArea10);
        inc(Row, WindArea11);
      end;
      Temp6 := Ch;
      asm
        mov ah,2
        mov dl,byte ptr Col
        mov dh,byte ptr Row
        dec dl
        dec dh
        mov bh,0
        int $10
        mov ah,9
        mov al,byte ptr Temp6
        mov bh,0
        mov bl,byte ptr UserArea76
        mov cx,1
        int $10
      end;
    end;
  end;
end;


{ Call WaitRetrace. }
procedure PutCellAttr(Col: byte; Row: byte; Attr: char);
var
  Temp6: char;  { ReadCellChar result }

begin
  if WindArea12<>0 then begin
    if OpCrArea12<>0 then begin
      if OpCrArea13 then begin
        WaitRetrace;
      end;
      { Access display memory directly. }
      char(mem[VideoSeg: WindowsGetWindows4(Col, Row)+1]) := Attr;
    end else begin
      Temp6 := ReadCellChar(Col, Row);
      if WinPArea18Flag then begin
        inc(Col, WindArea10);
        inc(Row, WindArea11);
      end;
      asm
        mov ah,2
        mov dl,byte ptr Col
        mov dh,byte ptr Row
        dec dl
        dec dh
        mov bh,0
        int $10
        mov ah,9
        mov al,byte ptr Temp6
        mov bh,0
        mov bl,byte ptr Attr
        mov cx,1
        int $10
      end;
    end;
  end;
end;


{ Return char(Num2). }
function GetWindows(Arg2: byte): char;
var
  Num2: byte;

begin
  Num2 := Arg2 and 136;
  Num2 := Num2 or byte(Arg2 and 7) shl 4 or byte(Arg2 and 112) shr 4;
  GetWindows := char(Num2);
end;


{ Change the attributes without disturbing the characters. }
procedure ColourRect(Left: byte; Top: byte; Right: byte; Bottom: byte; Attr: byte);
var
  Temp6: byte;  { argument to PutCellAttr }
  Num2: byte;

begin
  if WindArea12<>0 then begin
    for Temp6 := Left to Right do begin
      for Num2 := Top to Bottom do begin
        PutCellAttr(Temp6, Num2, char(Attr));
      end;
    end;
  end;
end;


{ Update Temp6 and call ProcessWindows3. }
procedure ProcessWindows(Arg5: byte; Arg4: byte; Arg3: byte; Arg: byte; Arg2: byte);
var
  Temp6: byte;  { argument to ProcessWindows3 }

begin
  if WindArea12<>0 then begin
    for Temp6 := Arg4 to Arg do begin
      ProcessWindows3(Arg5, Temp6, Arg2, Arg3-Arg5+1);
    end;
  end;
end;


{ Update UserArea76, Arg6, Arg5 and call ProcessWindows3. }
procedure WindowsUpdateWindows43(Arg6: char; Arg5: char; Arg4: char; Arg3: char; Arg: char; Arg2: byte);
var
  Temp6: byte;

begin
  UserArea76 := Arg;
  if WindArea12<>0 then begin
    if Arg6>Arg4 then begin
      Arg6 := Arg4;
    end;
    if Arg6<#1 then begin
      Arg6 := chr(1);
    end;
    if Arg6>ScreenCols then begin                                     { Allow for the width of the current screen. }
      Arg6 := ScreenCols;
    end;
    if Arg5>Arg3 then begin
      Arg5 := Arg3;
    end;
    if Arg5<#1 then begin
      Arg5 := chr(1);
    end;
    if Arg5>ScreenRows then begin
      Arg5 := ScreenRows;                                             { Allow for the current screen height. }
    end;
    if Arg4<#1 then begin
      Arg6 := chr(1);
    end;
    if Arg4>ScreenCols then begin
      Arg6 := ScreenCols;
    end;
    if Arg3<#1 then begin
      Arg3 := chr(1);
    end;
    if Arg3>ScreenRows then begin                                     { Allow for the current screen height. }
      Arg3 := ScreenRows;
    end;
    for Temp6 := byte(Arg5) to byte(Arg3) do begin
      ProcessWindows3(ord(Arg6), Temp6, Arg2, ord(Arg4)-ord(Arg6)+1);
    end;
  end;
end;


{ Update Temp3, Temp6, memw and call WaitRetrace. }
procedure ProcessWindows3(Arg4: byte; Arg3: byte; Arg: byte; Arg2: byte);
var
  Temp6: byte;
  Num2: TByteArray1;
  Temp3: word;  { WindowsGetWindows4 result }

begin
  if (WindArea12<>0) and (Arg2>0) then begin
    if OpCrArea12<>0 then begin
      Temp3 := WindowsGetWindows4(Arg4, Arg3);
      if OpCrArea13 then begin
        WaitRetrace;
      end;
      for Temp6 := 0 to pred(Arg2) do begin
        { Access display memory directly. }
        memw[VideoSeg: word(Temp6 shl 1)+Temp3] := Arg+swap(ord(UserArea76));
      end;
    end else begin
      if WinPArea18Flag then begin
        inc(Arg4, WindArea10);
        inc(Arg3, WindArea11);
      end;
      Temp6 := Arg;
      Temp3 := Arg2;
      asm
        mov ah,2
        mov dl,byte ptr Arg4
        mov dh,byte ptr Arg3
        dec dl
        dec dh
        mov bh,0
        int $10
        mov ah,9
        mov al,byte ptr Temp6
        mov bh,0
        mov bl,byte ptr UserArea76
        mov cx,word ptr Temp3
        int $10
      end;
    end;
  end;
end;


{ Write text relative to the current window. }
procedure WriteAt(Col: byte; Row: byte; S: string);
var
  Num3: word;
  Value4: byte;
  Value5: byte;
  ArgView: byte absolute S;
  ArgView2: TByteArray256 absolute S;

begin
  if WindArea12<>0 then begin
    if WinPArea18Flag then begin
      if ArgView>ord(CnstArea125View[WindArea3].a)+1-Col then begin
        { Remove characters from the string. }
        delete(S, ord(CnstArea125View[WindArea3].a)+1+1-Col, 255);
      end;
    end else if ArgView>ord(ScreenCols)+1-Col then begin
      delete(S, ord(ScreenCols)+1+1-Col, 255);
    end;
    if OpCrArea12<>0 then begin
      Num3 := WindowsGetWindows4(Col, Row);
      if OpCrArea13 then begin
        WaitRetrace;
      end;
      inline(
        $A1/>VideoSeg/
        $8E/$C0/
        $8B/$BE/>Num3/
        $A0/>UserArea76/
        $8A/$E0/
        $BE/$00/$00/
        $8A/$8E/>S/
        $FE/$C1/
        $FE/$C9/
        $74/$09/
        $46/
        $8A/$82/>S/
        $FC/
        $AB/
        $EB/$F3);
    end else begin
      if WinPArea18Flag then begin
        inc(Col, WindArea10);
        inc(Row, WindArea11);
      end;
      dec(Col);
      dec(Row);
      for Value4 := 1 to ArgView do begin
        Value5 := ArgView2[Value4];
        asm
          mov ah,2
          mov dl,byte ptr Col
          add dl,byte ptr Value4
          dec dl
          mov dh,byte ptr Row
          mov bh,0
          int $10
          mov ah,9
          mov al,byte ptr Value5
          mov bh,0
          mov bl,byte ptr UserArea76
          mov cx,1
          int $10
        end;
      end;
    end;
  end;
end;


{ Call WriteAt. }
procedure WindowsUpdateWindows44(Arg4: byte; Arg3: byte; Arg2: string);
var
  Value6: byte;
  ArgView: byte absolute Arg2;
  ArgView2: TCharArray256 absolute Arg2;

begin
  for Value6 := 1 to ArgView do begin
    WriteAt(Arg4, Arg3+Value6-1, ArgView2[Value6]);
  end;
end;


{ Select the attribute for this line of text. }
procedure WriteColourAt(Col: byte; Row: byte; Attr: char; S: string);

begin
  UserArea76 := Attr;
  WriteAt(Col, Row, S);
end;


{ Update Arg4, UserArea76 and call delete. }
procedure WindowsCopyText(Arg4: byte; Arg3: byte; Arg2: string);
var
  Value6: byte;
  Num3: byte;
  ArgView: byte absolute Arg2;
  ArgView2: TByteArray256 absolute Arg2;

begin
  if ArgView<>0 then begin
    Num3 := 1;
    Value6 := Arg4;
    while Num3<=ArgView do begin
      if (ArgView2[Num3]=94) and (ArgView2[Num3+1] in [48..57]) then begin
        Arg4 := Num3+1;
        while (ArgView2[Arg4+1] in [48..57]) and (Arg4<Num3+3) do begin
          inc(Arg4);
        end;
        { Extract the required part of the string. }
        UserArea76 := char(LeadingNumber(copy(Arg2, Num3+1, Arg4-Num3)));
        delete(Arg2, Num3, Arg4-Num3+1);
      end else begin
        PutCellAttr(Value6, Arg3, UserArea76);
        PutCellChar(Value6, Arg3, char(ArgView2[Num3]));
        inc(Value6);
        inc(Num3);
      end;
    end;
  end;
end;


{ Call WriteAt. }
procedure WriteNumberAt(Arg4: byte; Arg3: byte; Arg2: longint);

begin
  WriteAt(Arg4, Arg3, LongStr(Arg2));
end;


{ Update Temp and call Intr. }
procedure SetCursorPos(Col: byte; Row: byte);
var
  Temp7: TByteArray14;  { temp7 }
  Temp: word;  { temp }
  Temp2: TByteArray2;  { temp2 }
  Num: word;

begin
  Num := 256;
  Temp := Col shl 8+Row;
  Intr(16, Num);                                                      { Call the Video BIOS. }
end;


{ Call Intr. }
procedure WindowsCallDos2(var Arg3; var Arg2);
var
  Temp7: TByteArray14;  { temp7 }
  Value7: byte;
  Temp: byte;  { temp }
  Temp2: TByteArray2;  { temp2 }
  Num: word;

begin
  Num := 3840;
  Intr(16, Num);                                                      { Call the Video BIOS. }
  Num := 768;
  Intr(16, Num);
  byte(Arg3) := Value7 and 15;
  byte(Arg2) := Temp and 15;
end;


{ Call SetCursorPos. }
procedure RunWindows3;

begin
  if (WindArea18=0) and (WindArea=0) then begin
    SetCursorPos(11, 13);
  end else begin
    SetCursorPos(5, 7);
  end;
end;


{ Call SetCursorPos. }
procedure RunWindows4;

begin
  if DgroArea262=0 then begin
    if (WindArea18=0) and (WindArea=0) then begin
      SetCursorPos(14, 0);
    end else begin
      SetCursorPos(14, 0);
    end;
  end;
end;


{ Call SetCursorPos. }
procedure RunWindows5;

begin
  if (WindArea18=0) and (WindArea=0) then begin
    SetCursorPos(0, 13);
  end else begin
    SetCursorPos(0, 7);
  end;
end;


{ Call WriteAt. }
procedure ToggleOnOff(Arg4: byte; Arg3: byte; var Arg2);

begin
  boolean(Arg2) := not boolean(Arg2);
  WriteAt(Arg4, Arg3, OnOff(boolean(Arg2)));
end;


{ Call WriteAt. }
procedure ToggleYesNo(Arg4: byte; Arg3: byte; var Arg2);

begin
  boolean(Arg2) := not boolean(Arg2);
  WriteAt(Arg4, Arg3, YesNo(boolean(Arg2)));
end;


{ Update UserArea76, Temp8, Arg and call WriteAt. }
procedure DrawWindows(Arg7: byte; Arg6: byte; Arg5: byte; Arg4: byte; Arg3: char; Arg: byte; Arg2: byte);
var
  Temp6: TByteArray1;  { temp6 }
  Temp8: TStr132;  { StrUtilGetStrUtil48 result }
  Value8: byte;

begin
  UserArea76 := Arg3;
  Temp8 := CnstArea127View[Arg].a;
  for Value8 := Arg7 to Arg5-1-1 do begin
    Temp8 := Temp8+CnstArea128View[Arg].a;
  end;
  Temp8 := Temp8+CnstArea129View[Arg].a;
  WriteAt(Arg7, Arg6, Temp8);
  if Arg>7 then begin
    Arg := 0;
  end;
  if Arg2<>0 then begin
    Temp8 := StrUtilGetStrUtil48(CnstArea130View[Arg].a, Arg5-Arg7-1)+CnstArea130View[Arg].a;
    for Value8 := Arg6+1 to Arg4 do begin
      WriteAt(Arg7, Value8, Temp8);
    end;
  end else begin
    for Value8 := Arg6+1 to Arg4 do begin
      WriteAt(Arg7, Value8, CnstArea130View[Arg].a);
      WriteAt(Arg5, Value8, CnstArea130View[Arg].a);
    end;
  end;
  Temp8 := CnstArea131View[Arg].a;
  for Value8 := Arg7 to Arg5-1-1 do begin
    Temp8 := Temp8+CnstArea128View[Arg].a;
  end;
  Temp8 := Temp8+CnstArea132View[Arg].a;
  WriteAt(Arg7, Arg4, Temp8);
end;


{ Update Temp4, Temp3 and call DrawWindows. }
procedure PollWindows(Arg7: byte; Arg6: byte; Arg5: byte; Arg4: byte; Arg3: byte; Arg: byte; Arg2: byte);
var
  Num2: integer;
  Temp3: integer;  { temp3 }
  Num4: integer;
  Temp4: integer;  { temp4 }
  Value9: byte absolute Num2;
  Value10: byte absolute Temp3;
  Value11: byte absolute Num4;
  Value12: byte absolute Temp4;

begin
  Num4 := (Arg5-Arg7) shr 1+Arg7+1+1;
  Num2 := Num4-3;
  Temp4 := (Arg4-Arg6) shr 1+Arg6+1+1;
  Temp3 := Temp4-3;
  if Arg5-Arg7<3 then begin
    Num4 := Arg5;
    Num2 := Arg7;
  end;
  if Arg4-Arg6<3 then begin
    Temp4 := Arg4;
    Temp3 := Arg6;
  end;
  repeat
    DrawWindows(Value9, Value10, Value11, Value12, char(Arg3), Arg, Arg2);
    Num2 := Num2-8;
    Num4 := Num4+8;
    if Arg7>Num2 then begin
      Num2 := Arg7;
    end;
    if Arg5<Num4 then begin
      Num4 := Arg5;
    end;
    Temp3 := Temp3-4;
    Temp4 := Temp4+4;
    if Arg6>Temp3 then begin
      Temp3 := Arg6;
    end;
    if Arg4<Temp4 then begin
      Temp4 := Arg4;
    end;
    UpdateOpCrt11(UserArea7*5);
  until (Arg7=Num2) and ((Arg6=Temp3) and ((Arg5=Num4) and (Arg4=Temp4)));
  DrawWindows(Value9, Value10, Value11, Value12, char(Arg3), Arg, Arg2);
end;


{ Save the screen and draw the window and title. }
procedure OpenWindow(Arg8: byte; Arg9: byte; Arg10: char; Arg11: char; Arg7: char; Arg6: char; Arg5: byte; Arg4: byte;
    Arg3: char; Arg2: string);
var
  Num3: word;
  ArgView: byte absolute Arg2;
  Value13: byte absolute Num3;

begin
  if WindArea3<>64 then begin
    if (Arg4<>0) and ((Arg10<ScreenCols) and (Arg11<ScreenRows)) then begin
      inc(Arg10);
      inc(Arg11);
    end;
    inc(WindArea3);
    StarArea37View[WindArea3].a := UpdateOpCrt6;
    StarArea38View[WindArea3].a := UpdateOpCrt7;
    CnstArea133View[WindArea3].a := UserArea76;
    CnstArea126View[WindArea3].a := Arg8;
    CnstArea134View[WindArea3].a := Arg9;
    CnstArea125View[WindArea3].a := Arg10;
    CnstArea135View[WindArea3].a := Arg11;
    CnstArea136View[WindArea3].a := WindArea10;
    CnstArea137View[WindArea3].a := WindArea11;
    CnstArea138View[WindArea3].a := OpCrArea14;
    ScrArea16View[WindArea3].a := OpCrArea16;
    CnstArea139View[WindArea3].a := WinPArea18Flag;
    WinPArea18Flag := false;
    CnstArea140View[WindArea3].a := MousArea8;
    WindowsCallDos2(CnstArea141View[WindArea3].a, CnstArea142View[WindArea3].a);
    RunWindows4;
    MouseDrvUpdateMouseDrv17;
    { Check available heap space. }
    if (ord(Arg10)-Arg8+1) shl 1*(ord(Arg11)-Arg9+1)+2048>memavail then begin
      PositionWindows2;
      writeln(StdOutput, 'Not enough memory for window : ', word(WindArea3));
      halt(255);
    end;
    getmem(CnstArea143View[WindArea3].a, (ord(Arg10)-Arg8+1) shl 1*(ord(Arg11)-Arg9+1));
    for Num3 := Arg9-1 to ord(Arg11)-1 do begin
      move(memw[VideoSeg: word((Arg8-1) shl 1)+ord(ScreenCols)*Num3 shl 1], PByteArray2(
  CnstArea143View[WindArea3].a)^[word((ord(Arg10)-Arg8+
    1) shl 1)*(Num3-word(Arg9-1))], (ord(Arg10)-Arg8+1) shl 1);
    end;
    if Arg4<>0 then begin
      CnstArea124View[WindArea3].a := 1;
      dec(Arg10);
      dec(Arg11);
    end else begin
      CnstArea124View[WindArea3].a := 0;
    end;
    if EngArea4 then begin
      Num3 := 800;
      while Num3<1400 do begin
        UpdateOpCrt12(Num3);
        inc(Num3, random(10)+10);
        UpdateOpCrt11(1);
      end;
      UpdateOpCrt13;
      Num3 := 1400;
      while Num3>800 do begin
        UpdateOpCrt12(Num3);
        dec(Num3, random(10)+10);
        UpdateOpCrt11(1);
      end;
      UpdateOpCrt13;
    end;
    if Arg5>7 then begin
      Arg5 := 0;
    end;
    if DialArea3 then begin
      PollWindows(Arg8, Arg9, ord(Arg10), ord(Arg11), ord(Arg7), Arg5, 1);
    end else begin
      DrawWindows(Arg8, Arg9, ord(Arg10), ord(Arg11), Arg7, Arg5, 1);
    end;
    if ArgView<>0 then begin
      Arg2 := copy(Arg2, 1, ord(Arg10)-Arg8-3);                       { Extract the required part of the string. }
      UserArea76 := Arg7;
      WriteAt(ord(Arg10)-ArgView-1-1, Arg9, CnstArea144View[Arg5].a);
      WriteAt(ord(Arg10)-1, Arg9, CnstArea145View[Arg5].a);
      UserArea76 := Arg3;
      WriteAt(ord(Arg10)-ArgView-1, Arg9, Arg2);
    end;
    if Arg4<>0 then begin
      for Num3 := Arg9+1 to ord(Arg11) do begin
        if Arg4=1 then begin
          PutCellAttr(ord(Arg10)+1, Value13, char(8));
        end else if Arg4=2 then begin
          PutCellAttr(ord(Arg10)+1, Value13, char(ord(ReadCellAttr(ord(Arg10)+1, Value13)) and 135));
        end;
      end;
      for Num3 := Arg8+1 to ord(Arg10)+1 do begin
        if Arg4=1 then begin
          PutCellAttr(Value13, ord(Arg11)+1, char(8));
        end else if Arg4=2 then begin
          PutCellAttr(Value13, ord(Arg11)+1, char(ord(ReadCellAttr(Value13, ord(Arg11)+1)) and 135));
        end;
      end;
    end;
    ColourRect(Arg8+1, Arg9+1, ord(Arg10)-1, ord(Arg11)-1, ord(Arg6));
    UserArea76 := Arg6;
    if Arg5=0 then begin
      UpdateOpCrt9(Arg8, Arg9, ord(Arg10), ord(Arg11));
      WindArea10 := Arg8-1;
      WindArea11 := Arg9-1;
    end else if (Arg5=6) or (Arg5=7) then begin
      UpdateOpCrt9(Arg8, Arg9+1, ord(Arg10), ord(Arg11)-1);
      WindArea10 := Arg8-1;
      WindArea11 := Arg9;
    end else begin
      UpdateOpCrt9(Arg8+1, Arg9+1, ord(Arg10)-1, ord(Arg11)-1);
      WindArea10 := Arg8;
      WindArea11 := Arg9;
    end;
    UpdateOpCrt5(1, 1);
    SetCursorPos(CnstArea141View[WindArea3].a, CnstArea142View[WindArea3].a);
    WinPArea18Flag := true;
  end;
end;


{ Put back the screen under the top window. }
procedure CloseWindow;
var
  Num2: word;

begin
  if (WindArea3=0) or (WindArea3<=WindArea4) then begin
    exit;
  end;
  MouseDrvUpdateMouseDrv17;
  if EngArea4 then begin
    Num2 := 1400;
    while Num2>800 do begin
      UpdateOpCrt12(Num2);
      dec(Num2, random(10)+10);
      UpdateOpCrt11(1);
    end;
    UpdateOpCrt13;
    Num2 := 800;
    while Num2<1400 do begin
      UpdateOpCrt12(Num2);
      inc(Num2, random(10)+10);
      UpdateOpCrt11(1);
    end;
    UpdateOpCrt13;
  end;
  for Num2 := CnstArea134View[WindArea3].a-1 to ord(CnstArea135View[WindArea3].a)-1 do begin
    { Copy the data to the destination. }
    move(PByteArray2(CnstArea143View[WindArea3].a)^[word((ord(CnstArea125View[WindArea3].a)-CnstArea126View[WindArea3].a+
  1) shl 1)*(Num2-word(
    CnstArea134View[WindArea3].a-1))], memw[VideoSeg: word((CnstArea126View[WindArea3].a-1) shl 1)+ord(ScreenCols)*Num2
  shl 1], (ord(
    CnstArea125View[WindArea3].a)-CnstArea126View[WindArea3].a+1) shl 1);
  end;
  freemem(CnstArea143View[WindArea3].a, (ord(CnstArea125View[WindArea3].a)-CnstArea126View[WindArea3].a+1) shl 1*(ord(
    CnstArea135View[WindArea3].a)-CnstArea134View[WindArea3].a+1));
  UserArea76 := CnstArea133View[WindArea3].a;
  WindArea10 := CnstArea136View[WindArea3].a;
  WindArea11 := CnstArea137View[WindArea3].a;
  OpCrArea14 := CnstArea138View[WindArea3].a;
  OpCrArea16 := ScrArea16View[WindArea3].a;
  WinPArea18Flag := CnstArea139View[WindArea3].a;
  UpdateOpCrt5(ord(StarArea37View[WindArea3].a), StarArea38View[WindArea3].a);
  SetCursorPos(CnstArea141View[WindArea3].a, CnstArea142View[WindArea3].a);
  RunMouseDrv3(ord(CnstArea140View[WindArea3].a));
  dec(WindArea3);
end;


{ Update Temp6, WindArea4 and call CloseWindow. }
procedure WindowsUpdateWindows45;
var
  Temp6: byte;  { temp6 }

begin
  Temp6 := WindArea4;
  WindArea4 := 0;
  while WindArea3>WindArea4 do begin
    CloseWindow;
  end;
  WindArea4 := Temp6;
end;


{ Copy words from the source to the destination buffer. }
procedure RunWindows7(Arg3: word; Arg: word; Arg2: word); assembler;

  asm
    mov dx,ds
    mov cx,word ptr VideoSeg
    mov ds,cx
    mov es,cx
    mov si,word ptr Arg3
    mov di,word ptr Arg
    mov cx,word ptr Arg2
    cld
    cmp si,di
    jae @Branch3
    mov bx,cx
    shl bx,1
    dec bx
    dec bx
    add si,bx
    add di,bx
    std
  @Branch3:
    rep movsw
    mov ds,dx
  end;


{ Dispatch on Arg7 and call WindowsUpdateWindows43, RunWindows7. }
procedure DispatchWindows(Arg7: byte; Arg6: byte; Arg5: byte; Arg4: byte; Arg3: byte; Arg: byte; Arg2: byte);
var
  Temp6: byte;  { temp6 }

begin
  if Arg6>Arg4 then begin
    Arg6 := Arg4;
  end;
  if Arg5>Arg3 then begin
    Arg5 := Arg3;
  end;
  if Arg=0 then begin
    WindowsUpdateWindows43(char(Arg6), char(Arg5), char(Arg4), char(Arg3), char(Arg2), 32);
  end else begin
    case Arg7 of
      1: begin
        if Arg>Arg3-Arg5+1 then begin
          Arg := Arg3-Arg5+1;
        end;
        if OpCrArea12<>0 then begin
          for Temp6 := Arg5+Arg to Arg3 do begin
            RunWindows7(WindowsGetWindows4(Arg6, Temp6), WindowsGetWindows4(Arg6, Temp6-Arg), Arg4-Arg6+1);
          end;
        end else begin
          if WinPArea18Flag then begin
            inc(Arg6, WindArea10);
            inc(Arg5, WindArea11);
            inc(Arg4, WindArea10);
            inc(Arg3, WindArea11);
          end;
          asm
            mov ah,6
            mov al,byte ptr Arg
            mov bh,byte ptr UserArea76
            mov cl,byte ptr Arg6
            mov ch,byte ptr Arg5
            mov dl,byte ptr Arg4
            mov dh,byte ptr Arg3
            dec cl
            dec ch
            dec dl
            dec dh
            int $10
          end;
          if WinPArea18Flag then begin
            dec(Arg6, WindArea10);
            dec(Arg5, WindArea11);
            dec(Arg4, WindArea10);
            dec(Arg3, WindArea11);
          end;
        end;
        WindowsUpdateWindows43(char(Arg6), char(Arg3-Arg+1), char(Arg4), char(Arg3), char(Arg2), 32);
      end;
      2: begin
        if Arg>Arg3-Arg5+1 then begin
          Arg := Arg3-Arg5+1;
        end;
        if OpCrArea12<>0 then begin
          for Temp6 := Arg3-Arg downto Arg5 do begin
            RunWindows7(WindowsGetWindows4(Arg6, Temp6), WindowsGetWindows4(Arg6, Temp6+Arg), Arg4-Arg6+1);
          end;
        end else begin
          if WinPArea18Flag then begin
            inc(Arg6, WindArea10);
            inc(Arg5, WindArea11);
            inc(Arg4, WindArea10);
            inc(Arg3, WindArea11);
          end;
          asm
            mov ah,7
            mov al,byte ptr Arg
            mov bh,byte ptr UserArea76
            mov cl,byte ptr Arg6
            mov ch,byte ptr Arg5
            mov dl,byte ptr Arg4
            mov dh,byte ptr Arg3
            dec cl
            dec ch
            dec dl
            dec dh
            int $10
          end;
          if WinPArea18Flag then begin
            dec(Arg6, WindArea10);
            dec(Arg5, WindArea11);
            dec(Arg4, WindArea10);
            dec(Arg3, WindArea11);
          end;
        end;
        WindowsUpdateWindows43(char(Arg6), char(Arg5), char(Arg4), char(Arg5+Arg-1), char(Arg2), 32);
      end;
      3: begin
        if Arg>Arg4-Arg6+1 then begin
          Arg := Arg4-Arg6+1;
        end;
        for Temp6 := Arg5 to Arg3 do begin
          RunWindows7(WindowsGetWindows4(Arg6+Arg, Temp6), WindowsGetWindows4(Arg6, Temp6), Arg4-(Arg6+Arg)+1);
        end;
        WindowsUpdateWindows43(char(Arg4-Arg+1), char(Arg5), char(Arg4), char(Arg3), char(Arg2), 32);
      end;
      4: begin
        if Arg>Arg4-Arg6+1 then begin
          Arg := Arg4-Arg6+1;
        end;
        for Temp6 := Arg5 to Arg3 do begin
          RunWindows7(WindowsGetWindows4(Arg6, Temp6), WindowsGetWindows4(Arg6+Arg, Temp6), Arg4-(Arg6+Arg)+1);
        end;
        WindowsUpdateWindows43(char(Arg6), char(Arg5), char(Arg6+Arg-1), char(Arg3), char(Arg2), 32);
      end;
    end;
  end;
end;


{ Convert one-based coordinates to the BIOS cursor position on page zero. }
procedure RunWindows10(Arg: byte; Arg2: byte); assembler;

  asm
    mov ah,2
    mov dl,byte ptr Arg
    dec dl
    mov dh,byte ptr Arg2
    dec dh
    mov bh,0
    int $10
  end;


{ Update WindArea, Temp, Temp10.f and call Intr. }
procedure WindowsCallDos3;
var
  Temp7: TByteArray14;  { temp7 }
  Temp: word;  { temp }
  Num: longint;
  Value2: word absolute Num;
  Value14: byte absolute Num;
  Temp10: TFields8 absolute Num;
  Temp11: TFields9 absolute Num;

begin
  WindArea := 4;
  Value2 := 7168;
  Temp := 65535;
  Intr(16, Value2);                                                   { Call the Video BIOS. }
  if Value14<>28 then begin
    WindArea := 3;
    Value2 := 4608;
    Temp10.f := 50;
    Intr(16, Value2);
    if Value14=18 then begin
      exit;
    end;
    Value2 := 4609;
    Temp10.f := 50;
    Intr(16, Value2);                                                 { Call the Video BIOS. }
    WindArea := 2;
    Num := -15724032;
    Temp := 65535;
    Intr(16, Value2);
    if (Temp<>65535) and (Temp11.f<=1) then begin
      if (Temp11.f=0) and (WindArea2<>7) then begin
        exit;
      end else if (Temp11.f=1) and (WindArea2=7) then begin
        exit;
      end;
    end;
    WindArea := 1;
    if WindArea2<>7 then begin
      exit;
    end;
    WindArea := 0;
  end;
end;


{ Update VideoSeg, ErrTArea, StarArea9 and call WindowsCallDos3. }
procedure SetWindows2(Arg2: word);

begin
  if Arg2=65535 then begin
    WindowsCallDos3;
  end else begin
    if Arg2=0 then begin
      VideoSeg := 45056;                                              { Access display memory directly. }
    end else begin
      VideoSeg := 47104;
    end;
    ErrTArea := VideoSeg=47104;
  end;
  WindowsCallDos;
  StarArea9 := ScreenRows;
  DgroArea260 := ScreenCols;
  if WindArea=1 then begin
    OpCrArea13 := true;
  end else begin
    OpCrArea13 := false;
  end;
end;


{ Update Temp2, PbSeArea5 and call Intr. }
procedure WindowsUpdateWindows46;
var
  Num2: word;
  Temp3: TByteArray2;  { argument to ofs }
  Num4: word;
  Temp4: TByteArray2;  { temp4 }
  Num5: word;
  Temp: TByteArray6;  { temp }
  Temp2: word;  { ofs result }
  Value3: byte;
  Num: byte;
  Temp12: TByteArray2;  { temp12 }
  Num6: word;

begin
  Num6 := 17420;
  Value3 := 3;
  Num := 106;
  Num5 := sseg;
  Temp2 := ofs(Temp3);
  Intr(33, Num6);                                                     { Call the DOS services. }
  if Num4 and 1=0 then begin
    PbSeArea5 := Num2;
  end;
end;


{ Dispatch on Arg2. }
procedure WindowsUpdateWindows47(Arg2: word);
var
  Temp6: TByteArray1;  { temp6 }
  Temp13: TStr72;  { temp13 }
  Temp14: TByteArray1;  { temp14 }
  Temp15: TStr72;  { temp15 }
  Temp16: TByteArray1;  { temp16 }
  Temp17: TStr72;  { temp17 }
  Value15: byte;
  Value16: byte;
  Temp18: TByteArray73 absolute Temp17;
  Temp19: TByteArray73 absolute Temp13;
  Temp20: TByteArray73 absolute Temp15;

begin
  Temp13 := '         Ú¿ÀÙÄ³Ã´ÅÉ»È¼ÍºÌ¹ÎÕ¸Ô¾Í³ÆµØÖ·Ó½ÄºÇ¶×****-|||*ÄÄÄÄÄ Ã´ÅÍÍÍÍÍ ÆµØ';
  Temp15 := '         Ú¿ÀÙÄ³Ã´ÅÉ»È¼ÍºÌ¹ÎÚ¿ÀÙÄ³Ã´ØÉ»È¼ÍºÌ¹×****-|||*ÄÄÄÄÄ Ã´ÅÍÍÍÍÍ Ì¹Î';
  Temp17 := '         ++++-|+++++++-|+++++++-|+++++++-|+++****-|||+----- +++===== +++';
  case Arg2 of
    100: begin
      for Value15 := 0 to 7 do begin
        for Value16 := 1 to 9 do begin
          VtBlankRowView[Value15][Value16] := Temp18[Value15*9+Value16];
        end;
      end;
      ModeArea2 := chr(43);
      ModeArea3 := chr(43);
      HostArea3 := chr(43);
      HostArea4 := chr(43);
      ScrArea6 := chr(43);
      ScrArea7 := chr(43);
      UserArea8 := chr(124);
      UserArea9 := chr(124);
      WindArea13 := 61;
      WindArea14 := chr(43);
      WindArea15 := chr(43);
      WindArea16 := chr(43);
      WindArea17 := chr(43);
      UserArea10 := chr(45);
      DialArea4 := chr(124);
    end;
    437, 865: begin
      for Value15 := 0 to 7 do begin
        for Value16 := 1 to 9 do begin
          VtBlankRowView[Value15][Value16] := Temp19[Value15*9+Value16];
        end;
      end;
      ModeArea2 := chr(209);
      ModeArea3 := chr(207);
      HostArea3 := chr(198);
      HostArea4 := chr(181);
      ScrArea6 := chr(198);
      ScrArea7 := chr(181);
      UserArea8 := chr(221);
      UserArea9 := chr(222);
      WindArea13 := 205;
      WindArea14 := chr(213);
      WindArea15 := chr(184);
      WindArea16 := chr(212);
      WindArea17 := chr(190);
      UserArea10 := chr(196);
      DialArea4 := chr(179);
    end;
  else
    for Value15 := 0 to 7 do begin
      for Value16 := 1 to 9 do begin
        VtBlankRowView[Value15][Value16] := Temp20[Value15*9+Value16];
      end;
    end;
    ModeArea2 := chr(194);
    ModeArea3 := chr(193);
    HostArea3 := chr(195);
    HostArea4 := chr(180);
    ScrArea6 := chr(204);
    ScrArea7 := chr(185);
    UserArea8 := chr(219);
    UserArea9 := chr(219);
    WindArea13 := 196;
    WindArea14 := chr(218);
    WindArea15 := chr(191);
    WindArea16 := chr(192);
    WindArea17 := chr(217);
    UserArea10 := chr(196);
    DialArea4 := chr(179);
  end;
end;


{ Update Temp2 and call Intr. }
procedure WindowsCallDos6(Arg2: byte);
var
  Temp: TByteArray16;  { temp }
  Value: byte;
  Temp2: boolean;  { temp2 }
  Num: word;

begin
  if not (WindArea in [2..4]) then begin
    exit;
  end;
  Num := 4099;
  Value := 0;
  Temp2 := Arg2=0;
  Intr(16, Num);                                                      { Call the Video BIOS. }
end;


{ Call WindowsUpdateWindows47. }
procedure WindowsUpdateWindows48;

begin
  if (PbSeArea5<>865) and ((PbSeArea5<>863) and ((PbSeArea5<>860) and ((PbSeArea5<>437) and (PbSeArea5<>0)))) then begin
    WindowsUpdateWindows47(850);
  end else begin
    WindowsUpdateWindows47(865);
  end;
end;


{ Fill the buffer at StarArea37. }
procedure WindowsClearWindows2;
var
  Temp2: TByteArray18;  { temp2 }
  Num: word;
  Value2: byte absolute Num;

begin
  WindowsUpdateWindows46;
  WindowsUpdateWindows48;
  fillchar(StarArea37, 1430, 0);                                      { Initialise the work area. }
  CnstArea126View[WindArea3].a := 1;
  CnstArea134View[WindArea3].a := 1;
  CnstArea125View[WindArea3].a := char(OpCrArea16Value+1);
  CnstArea135View[WindArea3].a := char(OpCrArea17+1);
  CnstArea138View[WindArea3].a := OpCrArea14;
  ScrArea16View[WindArea3].a := OpCrArea16;
  StarArea37View[WindArea3].a := UpdateOpCrt6;
  StarArea38View[WindArea3].a := UpdateOpCrt7;
  StarArea8 := UserArea76;
  Num := 3840;
  Intr(16, Num);                                                      { Call the Video BIOS. }
  if Value2=7 then begin
    VideoSeg := 45056;
  end else begin
    VideoSeg := 47104;
  end;
  WindArea2 := Value2;
  ErrTArea := VideoSeg=47104;
  WindowsCallDos2(StarArea4, StarArea5);
end;


{ Call WindowsClearWindows2. }
procedure WindowsUpdateWindows49;

begin
  WindowsClearWindows2;
end;

end.
