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
procedure UpdateWindows;
procedure UpdateWindows2;
function GetWindows3(Arg7: byte; Arg6: byte; Arg5: byte; Arg4: char; Arg3: byte; var Arg2): word;
function GetWindows2(Arg10: byte; Arg11: byte; Arg7: byte; Arg6: char; Arg5: char; Arg4: byte; var Arg; Arg2: byte): word;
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
procedure UpdateWindows3;
implementation

procedure WindowsUpdateWindows40;

begin
  WindArea5 := UpdateOpCrt6;
  WindArea6 := UpdateOpCrt7;
  WindArea7 := UserArea95;
  WindArea8 := OpCrArea13;
  WindArea9 := OpCrArea15;
end;


procedure PositionWindows;

begin
  UpdateOpCrt5(ord(WindArea5), WindArea6);
  UserArea95 := WindArea7;
  OpCrArea13 := WindArea8;
  OpCrArea15 := WindArea9;
end;


procedure PositionWindows2;

begin
  WindowsUpdateWindows43(char(1), char(1), ScreenCols, ScreenRows, UserArea95, 32);
  UpdateOpCrt5(1, 1);
end;


procedure WindowsCallDos;
var
  Temp: TByteArray16;
  Value: byte;
  Temp2: TByteArray1;
  Num: word;
  Value2: TFields absolute Num;

begin
  Num := 3840;
  Intr(16, Num);                                                      { Call the Video BIOS. }
  if StarArea6>#0 then begin
    ScreenCols := StarArea6;
  end else begin
    ScreenCols := Value2.f;
  end;
  CentreCol := ord(ScreenCols) shr 1;
  DgroArea133 := Value;
  if StarArea5>#0 then begin
    ScreenRows := StarArea5;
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
  OpCrArea13 := 0;
  OpCrArea15 := ord(ScreenRows) shl 8+ord(ScreenCols)-1;
  UpdateOpCrt4;
end;


procedure WindowsUpdateWindows41;

begin
  UpdateOpCrt8(3);
  WindowsCallDos;
end;


procedure ProcessWindows4;
var
  Temp3: longint;
  Temp4: longint;
  Total: longint;
  Temp: longint;
  Temp2: word;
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
      mov dx,$3C2
      out dx,al
      sti
      mov ah,$12
      mov bl,$20
      int $10
    end;
    WindowsCallDos;
  end;
end;


procedure WindowsUpdateWindows42;

begin
  UpdateOpCrt8(259);
  WindowsCallDos;
end;


function WindowsGetWindows4(Arg: byte; Arg2: byte): word; assembler;

  asm
    mov dh,byte ptr Arg
    mov dl,byte ptr Arg2
    cmp byte ptr WinPArea14,0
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


function ReadCellChar(Col: byte; Row: byte): char;
var
  Num2: char;

begin
  if OpCrArea11<>0 then begin
    { Access display memory directly. }
    ReadCellChar := char(mem[VideoSeg: WindowsGetWindows4(Col, Row)]);
  end else begin
    if WinPArea14Flag then begin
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


function ReadCellAttr(Col: byte; Row: byte): char;
var
  Num2: char;

begin
  if OpCrArea11<>0 then begin
    { Access display memory directly. }
    ReadCellAttr := char(mem[VideoSeg: WindowsGetWindows4(Col, Row)+1]);
  end else begin
    if WinPArea14Flag then begin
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


procedure PutCellChar(Col: byte; Row: byte; Ch: char);
var
  Temp6: char;

begin
  if WindArea12<>0 then begin
    if OpCrArea11<>0 then begin
      if OpCrArea12 then begin
        WaitRetrace;
      end;
      char(mem[VideoSeg: WindowsGetWindows4(Col, Row)]) := Ch;        { Access display memory directly. }
    end else begin
      if WinPArea14Flag then begin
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
        mov bl,byte ptr UserArea95
        mov cx,1
        int $10
      end;
    end;
  end;
end;


procedure PutCellAttr(Col: byte; Row: byte; Attr: char);
var
  Temp6: char;

begin
  if WindArea12<>0 then begin
    if OpCrArea11<>0 then begin
      if OpCrArea12 then begin
        WaitRetrace;
      end;
      { Access display memory directly. }
      char(mem[VideoSeg: WindowsGetWindows4(Col, Row)+1]) := Attr;
    end else begin
      Temp6 := ReadCellChar(Col, Row);
      if WinPArea14Flag then begin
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
  Temp6: byte;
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


procedure ProcessWindows(Arg5: byte; Arg4: byte; Arg3: byte; Arg: byte; Arg2: byte);
var
  Temp6: byte;

begin
  if WindArea12<>0 then begin
    for Temp6 := Arg4 to Arg do begin
      ProcessWindows3(Arg5, Temp6, Arg2, Arg3-Arg5+1);
    end;
  end;
end;


procedure WindowsUpdateWindows43(Arg6: char; Arg5: char; Arg4: char; Arg3: char; Arg: char; Arg2: byte);
var
  Temp6: byte;

begin
  UserArea95 := Arg;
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


procedure ProcessWindows3(Arg4: byte; Arg3: byte; Arg: byte; Arg2: byte);
var
  Temp6: byte;
  Num2: TByteArray1;
  Temp3: word;

begin
  if (WindArea12<>0) and (Arg2>0) then begin
    if OpCrArea11<>0 then begin
      Temp3 := WindowsGetWindows4(Arg4, Arg3);
      if OpCrArea12 then begin
        WaitRetrace;
      end;
      for Temp6 := 0 to pred(Arg2) do begin
        { Access display memory directly. }
        memw[VideoSeg: word(Temp6 shl 1)+Temp3] := Arg+swap(ord(UserArea95));
      end;
    end else begin
      if WinPArea14Flag then begin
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
        mov bl,byte ptr UserArea95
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
    if WinPArea14Flag then begin
      if ArgView>ord(CnstArea123View[WindArea3].a)+1-Col then begin
        { Remove characters from the string. }
        delete(S, ord(CnstArea123View[WindArea3].a)+1+1-Col, 255);
      end;
    end else if ArgView>ord(ScreenCols)+1-Col then begin
      delete(S, ord(ScreenCols)+1+1-Col, 255);
    end;
    if OpCrArea11<>0 then begin
      Num3 := WindowsGetWindows4(Col, Row);
      if OpCrArea12 then begin
        WaitRetrace;
      end;
      inline(
        $A1/>VideoSeg/
        $8E/$C0/
        $8B/$BE/>Num3/
        $A0/>UserArea95/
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
      if WinPArea14Flag then begin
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
          mov bl,byte ptr UserArea95
          mov cx,1
          int $10
        end;
      end;
    end;
  end;
end;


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
  UserArea95 := Attr;
  WriteAt(Col, Row, S);
end;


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
        UserArea95 := char(LeadingNumber(copy(Arg2, Num3+1, Arg4-Num3)));
        delete(Arg2, Num3, Arg4-Num3+1);
      end else begin
        PutCellAttr(Value6, Arg3, UserArea95);
        PutCellChar(Value6, Arg3, char(ArgView2[Num3]));
        inc(Value6);
        inc(Num3);
      end;
    end;
  end;
end;


procedure WriteNumberAt(Arg4: byte; Arg3: byte; Arg2: longint);

begin
  WriteAt(Arg4, Arg3, LongStr(Arg2));
end;


procedure SetCursorPos(Col: byte; Row: byte);
var
  Temp7: TByteArray14;
  Temp: word;
  Temp2: TByteArray2;
  Num: word;

begin
  Num := 256;
  Temp := Col shl 8+Row;
  Intr(16, Num);                                                      { Call the Video BIOS. }
end;


procedure WindowsCallDos2(var Arg3; var Arg2);
var
  Temp7: TByteArray14;
  Value7: byte;
  Temp: byte;
  Temp2: TByteArray2;
  Num: word;

begin
  Num := 3840;
  Intr(16, Num);                                                      { Call the Video BIOS. }
  Num := 768;
  Intr(16, Num);
  byte(Arg3) := Value7 and 15;
  byte(Arg2) := Temp and 15;
end;


procedure RunWindows3;

begin
  if (WindArea18=0) and (WindArea=0) then begin
    SetCursorPos(11, 13);
  end else begin
    SetCursorPos(5, 7);
  end;
end;


procedure RunWindows4;

begin
  if DgroArea137=0 then begin
    if (WindArea18=0) and (WindArea=0) then begin
      SetCursorPos(14, 0);
    end else begin
      SetCursorPos(14, 0);
    end;
  end;
end;


procedure RunWindows5;

begin
  if (WindArea18=0) and (WindArea=0) then begin
    SetCursorPos(0, 13);
  end else begin
    SetCursorPos(0, 7);
  end;
end;


procedure ToggleOnOff(Arg4: byte; Arg3: byte; var Arg2);

begin
  boolean(Arg2) := not boolean(Arg2);
  WriteAt(Arg4, Arg3, OnOff(boolean(Arg2)));
end;


procedure ToggleYesNo(Arg4: byte; Arg3: byte; var Arg2);

begin
  boolean(Arg2) := not boolean(Arg2);
  WriteAt(Arg4, Arg3, YesNo(boolean(Arg2)));
end;


procedure DrawWindows(Arg7: byte; Arg6: byte; Arg5: byte; Arg4: byte; Arg3: char; Arg: byte; Arg2: byte);
var
  Temp6: TByteArray1;
  Temp8: TStr132;
  Value8: byte;

begin
  UserArea95 := Arg3;
  Temp8 := CnstArea125View[Arg].a;
  for Value8 := Arg7 to Arg5-1-1 do begin
    Temp8 := Temp8+CnstArea126View[Arg].a;
  end;
  Temp8 := Temp8+CnstArea127View[Arg].a;
  WriteAt(Arg7, Arg6, Temp8);
  if Arg>7 then begin
    Arg := 0;
  end;
  if Arg2<>0 then begin
    Temp8 := StrUtilGetStrUtil48(CnstArea128View[Arg].a, Arg5-Arg7-1)+CnstArea128View[Arg].a;
    for Value8 := Arg6+1 to Arg4 do begin
      WriteAt(Arg7, Value8, Temp8);
    end;
  end else begin
    for Value8 := Arg6+1 to Arg4 do begin
      WriteAt(Arg7, Value8, CnstArea128View[Arg].a);
      WriteAt(Arg5, Value8, CnstArea128View[Arg].a);
    end;
  end;
  Temp8 := CnstArea129View[Arg].a;
  for Value8 := Arg7 to Arg5-1-1 do begin
    Temp8 := Temp8+CnstArea126View[Arg].a;
  end;
  Temp8 := Temp8+CnstArea130View[Arg].a;
  WriteAt(Arg7, Arg4, Temp8);
end;


procedure PollWindows(Arg7: byte; Arg6: byte; Arg5: byte; Arg4: byte; Arg3: byte; Arg: byte; Arg2: byte);
var
  Num2: integer;
  Temp3: integer;
  Num4: integer;
  Temp4: integer;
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
    UpdateOpCrt11(HostArea3*5);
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
    StarArea34View[WindArea3].a := UpdateOpCrt6;
    StarArea35View[WindArea3].a := UpdateOpCrt7;
    CnstArea131View[WindArea3].a := UserArea95;
    CnstArea124View[WindArea3].a := Arg8;
    CnstArea132View[WindArea3].a := Arg9;
    CnstArea123View[WindArea3].a := Arg10;
    CnstArea133View[WindArea3].a := Arg11;
    CnstArea134View[WindArea3].a := WindArea10;
    CnstArea135View[WindArea3].a := WindArea11;
    CnstArea136View[WindArea3].a := OpCrArea13;
    ScrArea12View[WindArea3].a := OpCrArea15;
    CnstArea137View[WindArea3].a := WinPArea14Flag;
    WinPArea14Flag := false;
    CnstArea138View[WindArea3].a := MousArea8;
    WindowsCallDos2(CnstArea139View[WindArea3].a, CnstArea140View[WindArea3].a);
    RunWindows4;
    UpdateMouseDrv2;
    { Check available heap space. }
    if (ord(Arg10)-Arg8+1) shl 1*(ord(Arg11)-Arg9+1)+2048>memavail then begin
      PositionWindows2;
      writeln(StdOutput, 'Not enough memory for window : ', word(WindArea3));
      halt(255);
    end;
    getmem(CnstArea141View[WindArea3].a, (ord(Arg10)-Arg8+1) shl 1*(ord(Arg11)-Arg9+1));
    for Num3 := Arg9-1 to ord(Arg11)-1 do begin
      move(memw[VideoSeg: word((Arg8-1) shl 1)+ord(ScreenCols)*Num3 shl 1], PByteArray2(
  CnstArea141View[WindArea3].a)^[word((ord(Arg10)-Arg8+
    1) shl 1)*(Num3-word(Arg9-1))], (ord(Arg10)-Arg8+1) shl 1);
    end;
    if Arg4<>0 then begin
      CnstArea122View[WindArea3].a := 1;
      dec(Arg10);
      dec(Arg11);
    end else begin
      CnstArea122View[WindArea3].a := 0;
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
    if DialArea4 then begin
      PollWindows(Arg8, Arg9, ord(Arg10), ord(Arg11), ord(Arg7), Arg5, 1);
    end else begin
      DrawWindows(Arg8, Arg9, ord(Arg10), ord(Arg11), Arg7, Arg5, 1);
    end;
    if ArgView<>0 then begin
      Arg2 := copy(Arg2, 1, ord(Arg10)-Arg8-3);                       { Extract the required part of the string. }
      UserArea95 := Arg7;
      WriteAt(ord(Arg10)-ArgView-1-1, Arg9, CnstArea142View[Arg5].a);
      WriteAt(ord(Arg10)-1, Arg9, CnstArea143View[Arg5].a);
      UserArea95 := Arg3;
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
    UserArea95 := Arg6;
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
    SetCursorPos(CnstArea139View[WindArea3].a, CnstArea140View[WindArea3].a);
    WinPArea14Flag := true;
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
  UpdateMouseDrv2;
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
  for Num2 := CnstArea132View[WindArea3].a-1 to ord(CnstArea133View[WindArea3].a)-1 do begin
    { Copy the data to the destination. }
    move(PByteArray2(CnstArea141View[WindArea3].a)^[word((ord(CnstArea123View[WindArea3].a)-CnstArea124View[WindArea3].a+
  1) shl 1)*(Num2-word(
    CnstArea132View[WindArea3].a-1))], memw[VideoSeg: word((CnstArea124View[WindArea3].a-1) shl 1)+ord(ScreenCols)*Num2
  shl 1], (ord(
    CnstArea123View[WindArea3].a)-CnstArea124View[WindArea3].a+1) shl 1);
  end;
  freemem(CnstArea141View[WindArea3].a, (ord(CnstArea123View[WindArea3].a)-CnstArea124View[WindArea3].a+1) shl 1*(ord(
    CnstArea133View[WindArea3].a)-CnstArea132View[WindArea3].a+1));
  UserArea95 := CnstArea131View[WindArea3].a;
  WindArea10 := CnstArea134View[WindArea3].a;
  WindArea11 := CnstArea135View[WindArea3].a;
  OpCrArea13 := CnstArea136View[WindArea3].a;
  OpCrArea15 := ScrArea12View[WindArea3].a;
  WinPArea14Flag := CnstArea137View[WindArea3].a;
  UpdateOpCrt5(ord(StarArea34View[WindArea3].a), StarArea35View[WindArea3].a);
  SetCursorPos(CnstArea139View[WindArea3].a, CnstArea140View[WindArea3].a);
  RunMouseDrv3(ord(CnstArea138View[WindArea3].a));
  dec(WindArea3);
end;


procedure WindowsUpdateWindows45;
var
  Temp6: byte;

begin
  Temp6 := WindArea4;
  WindArea4 := 0;
  while WindArea3>WindArea4 do begin
    CloseWindow;
  end;
  WindArea4 := Temp6;
end;


procedure UpdateWindows;

begin
  if ExtPArea23<>0 then begin
    { Save the screen for the dialogue. }
    OpenWindow(1, 1, ScreenCols, ScreenRows, char(0), char(0), 0, 0, char(0), '');
  end;
end;


procedure UpdateWindows2;

begin
  if ExtPArea23<>0 then begin
    CloseWindow;
  end;
end;


function GetWindows3(Arg7: byte; Arg6: byte; Arg5: byte; Arg4: char; Arg3: byte; var Arg2): word;
var
  Value14: byte;
  Temp3: byte;
  Value15: char;
  Num4: byte;
  Flag: boolean;

  procedure UpdateWindows4;
  var
    Value16: byte;
    Value17: byte;

  begin
    if Flag then begin
      Num4 := 128;
    end else begin
      Num4 := 0;
    end;
    for Value17 := 0 to 7 do begin
      for Value16 := 0 to 15 do begin
        { Display the text with its screen attribute. }
        WriteColourAt(Value16+3, Value17+4, char(Value17*16+Value16+Num4), 'þ');
      end;
    end;
  end;


begin
  if byte(Arg2) and 128=128 then begin
    Flag := true;
  end else begin
    Flag := false;
  end;
  byte(Arg2) := byte(Arg2) and 127;
  { Save the screen for the dialogue. }
  OpenWindow(Arg7, Arg6, char(Arg7+21), char(Arg6+16), char(Arg5), Arg4, 3, 1, char(30), ' Select color ');
  RunWindows4;
  WriteColourAt(1, 13, Arg4, ' B-Blink/Intensity ');
  UpdateWindows4;
  Value14 := byte(Arg2) mod 16;
  Temp3 := byte(Arg2) div 16;
  repeat
    WriteColourAt(Value14+3, Temp3+4, char(Temp3*16+Value14+Num4), #15);
    UserArea95 := char(Temp3*16+Value14+Num4);
    WriteAt(1, 2, '    Sample color    ');
    Value15 := UserArea95;
    UserArea95 := Arg4;
    WriteAt(3, 14, GetStrUtil11(ord(Value15))+','+VideHelpGetVideHelp3(ord(Value15))+'h,'+NumberField(word(ord(Value15)),
  3));
    WriteAt(3, 3, '                ');
    WriteAt(Value14+3, 3, #25);
    WriteAt(3, 12, '                ');
    WriteAt(Value14+3, 12, #24);
    for Value15 := chr(0) to chr(7) do begin
      WriteAt(2, ord(Value15)+4, ' ');
      WriteAt(19, ord(Value15)+4, ' ');
    end;
    WriteAt(2, Temp3+4, #26);
    WriteAt(19, Temp3+4, #27);
    UpdateOpCrt5(Value14+3, Temp3+4);
    if DialArea2<>0 then begin
      UpdateMouseDrv;
      SetMouseWindow(Arg7+1, Arg6+1, Arg7+20, Arg6+15);
    end;
    while not GetMouseDrv3 and not GetScreSave do begin
    end;
    { Display the text with its screen attribute. }
    WriteColourAt(Value14+3, Temp3+4, char(Temp3*16+Value14+Num4), 'þ');
    if GetScreSave then begin
      LastKey := ScreSaveGetScreSave;
    end else if GetMouseDrv then begin
      LastKey := GetMouseDrv2;
      if LastKey=60928 then begin
        LastKey := 27;
      end else if (LastKey=61184) and ((SetuArea19>=#3) and ((UserArea22>=#4) and ((SetuArea19<=#18) and (UserArea22<=
  #11)))) then begin
        Value14 := ord(SetuArea19)-3;
        Temp3 := ord(UserArea22)-4;
        LastKey := 13;                                                { Check the keyboard input. }
      end;
    end;
    if DialArea2<>0 then begin
      UpdateMouseDrv2;
      RunMouseDrv4;
    end;
    case LastKey of
      327: begin
        Temp3 := 0;
        Value14 := 0;
      end;
      328: begin
        if Temp3=0 then begin
          Temp3 := 7;
        end else begin
          dec(Temp3);
        end;
      end;
      336: begin
        if Temp3=7 then begin
          Temp3 := 0;
        end else begin
          inc(Temp3);
        end;
      end;
      333: begin
        if Value14=15 then begin
          Value14 := 0;
        end else begin
          inc(Value14);
        end;
      end;
      331: begin
        if Value14=0 then begin
          Value14 := 15;
        end else begin
          dec(Value14);
        end;
      end;
      66, 98: begin
        Flag := not Flag;
        UpdateWindows4;
      end;
    end;
  until (LastKey=13) or ((LastKey=27) or (LastKey=32));               { Check the keyboard input. }
  if LastKey<>27 then begin
    if Flag then begin
      byte(Arg2) := Temp3*16+Value14 or 128;
    end else begin
      byte(Arg2) := Temp3*16+Value14;
    end;
  end;
  GetWindows3 := LastKey;
  LastKey := 0;
  CloseWindow;
end;


function GetWindows2(Arg10: byte; Arg11: byte; Arg7: byte; Arg6: char; Arg5: char; Arg4: byte; var Arg; Arg2: byte): word;
var
  Value14: byte;
  Temp3: byte;
  Value15: byte;

begin
  if ExtPArea23<>0 then begin
    { Save the screen for the dialogue. }
    OpenWindow(1, 1, ScreenCols, ScreenRows, char(0), char(0), 0, 0, char(0), '');
  end;
  if Arg2<>0 then begin
    OpenWindow(Arg10, Arg11, char(Arg10+37), char(Arg11+23), Arg6, Arg5, 3, 1, char(Arg4), ' Ascii chart ');
  end else begin
    OpenWindow(Arg10, Arg11, char(Arg10+38), char(Arg11+23), Arg6, Arg5, 3, 1, char(Arg4), ' Select character ');
  end;
  RunWindows4;
  UserArea95 := Arg5;
  for Temp3 := 0 to 15 do begin
    for Value14 := 0 to 15 do begin
      WriteAt(Value14 shl 1+4, Temp3+4, chr(Temp3*16+Value14));
    end;
  end;
  if Arg2<>0 then begin
    while not GetScreSave do begin
    end;
    LastKey := ScreSaveGetScreSave;                                   { Check the keyboard input. }
  end else begin
    WriteAt(6, 21, 'Alt-num keypad to position');
    UserArea95 := Arg5;
    WriteAt(3, 2, '   ASCII     HEX dd BIN ');
    UserArea95 := Arg6;
    Value14 := byte(Arg) mod 16;
    Temp3 := byte(Arg) div 16;
    repeat
      PutCellAttr(Value14 shl 1+4, Temp3+4, char(Arg7));
      WriteAt(4, 2, chr(Temp3*16+Value14));
      WriteAt(12, 2, NumberField(word(lo(Temp3*16+Value14)), 3));
      WriteAt(20, 2, VideHelpGetVideHelp3(Temp3*16+Value14));
      WriteAt(27, 2, VideHelpGetVideHelp4(word(lo(Temp3*16+Value14)), 8));
      WriteAt(3, 3, '                                ');
      WriteAt(Value14 shl 1+4, 3, #25);
      WriteAt(3, 20, '                                ');
      WriteAt(Value14 shl 1+4, 20, #24);
      for Value15 := 0 to 15 do begin
        WriteAt(2, Value15+4, ' ');
        WriteAt(35, Value15+4, ' ');
      end;
      WriteAt(2, Temp3+4, #26);
      WriteAt(35, Temp3+4, #27);
      UpdateOpCrt5(4, 2);
      if DialArea2<>0 then begin
        UpdateMouseDrv;
        SetMouseWindow(Arg10+1, Arg11+1, Arg10+36, Arg11+21);
      end;
      while not GetMouseDrv3 and not GetScreSave do begin
      end;
      PutCellAttr(Value14 shl 1+4, Temp3+4, Arg5);
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;                               { Check the keyboard input. }
      end else if GetMouseDrv then begin
        LastKey := GetMouseDrv2;
        if LastKey=60928 then begin
          LastKey := 27;
        end else if (LastKey=61184) and ((SetuArea19>=#4) and ((UserArea22>=#4) and ((SetuArea19<='"') and (UserArea22<=
  #19)))) then
    begin
          Value14 := (ord(SetuArea19)-4) shr 1;
          Temp3 := ord(UserArea22)-4;
          LastKey := 13;
        end;
      end;
      if DialArea2<>0 then begin
        UpdateMouseDrv2;
        RunMouseDrv4;
      end;
      case LastKey of                                                 { Check the keyboard input. }
        0..12, 14..26, 28..255: begin
          Temp3 := LastKey div 16;
          Value14 := LastKey mod 16;
        end;
        327: begin
          Temp3 := 0;
          Value14 := 0;
        end;
        328: begin
          if Temp3=0 then begin
            Temp3 := 15;
          end else begin
            dec(Temp3);
          end;
        end;
        336: begin
          if Temp3=15 then begin
            Temp3 := 0;
          end else begin
            inc(Temp3);
          end;
        end;
        333: begin
          if Value14=15 then begin
            Value14 := 0;
          end else begin
            inc(Value14);
          end;
        end;
        331: begin
          if Value14=0 then begin
            Value14 := 15;
          end else begin
            dec(Value14);
          end;
        end;
      end;
    until (LastKey=13) or ((LastKey=27) or (LastKey=32));             { Check the keyboard input. }
    if LastKey<>27 then begin
      byte(Arg) := Temp3*16+Value14;
    end;
    GetWindows2 := LastKey;
    LastKey := 0;
  end;
  CloseWindow;
  if ExtPArea23<>0 then begin
    CloseWindow;
  end;
end;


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


procedure DispatchWindows(Arg7: byte; Arg6: byte; Arg5: byte; Arg4: byte; Arg3: byte; Arg: byte; Arg2: byte);
var
  Temp6: byte;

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
        if OpCrArea11<>0 then begin
          for Temp6 := Arg5+Arg to Arg3 do begin
            RunWindows7(WindowsGetWindows4(Arg6, Temp6), WindowsGetWindows4(Arg6, Temp6-Arg), Arg4-Arg6+1);
          end;
        end else begin
          if WinPArea14Flag then begin
            inc(Arg6, WindArea10);
            inc(Arg5, WindArea11);
            inc(Arg4, WindArea10);
            inc(Arg3, WindArea11);
          end;
          asm
            mov ah,6
            mov al,byte ptr Arg
            mov bh,byte ptr UserArea95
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
          if WinPArea14Flag then begin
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
        if OpCrArea11<>0 then begin
          for Temp6 := Arg3-Arg downto Arg5 do begin
            RunWindows7(WindowsGetWindows4(Arg6, Temp6), WindowsGetWindows4(Arg6, Temp6+Arg), Arg4-Arg6+1);
          end;
        end else begin
          if WinPArea14Flag then begin
            inc(Arg6, WindArea10);
            inc(Arg5, WindArea11);
            inc(Arg4, WindArea10);
            inc(Arg3, WindArea11);
          end;
          asm
            mov ah,7
            mov al,byte ptr Arg
            mov bh,byte ptr UserArea95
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
          if WinPArea14Flag then begin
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


procedure WindowsCallDos3;
var
  Temp7: TByteArray14;
  Temp: word;
  Num: longint;
  Value2: word absolute Num;
  Value18: byte absolute Num;
  Temp9: TFields8 absolute Num;
  Temp10: TFields9 absolute Num;

begin
  WindArea := 4;
  Value2 := 7168;
  Temp := 65535;
  Intr(16, Value2);                                                   { Call the Video BIOS. }
  if Value18<>28 then begin
    WindArea := 3;
    Value2 := 4608;
    Temp9.f := 50;
    Intr(16, Value2);
    if Value18=18 then begin
      exit;
    end;
    Value2 := 4609;
    Temp9.f := 50;
    Intr(16, Value2);                                                 { Call the Video BIOS. }
    WindArea := 2;
    Num := -15724032;
    Temp := 65535;
    Intr(16, Value2);
    if (Temp<>65535) and (Temp10.f<=1) then begin
      if (Temp10.f=0) and (WindArea2<>7) then begin
        exit;
      end else if (Temp10.f=1) and (WindArea2=7) then begin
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
  StarArea8 := ScreenRows;
  DgroArea135 := ScreenCols;
  if WindArea=1 then begin
    OpCrArea12 := true;
  end else begin
    OpCrArea12 := false;
  end;
end;


procedure WindowsUpdateWindows46;
var
  Num2: word;
  Temp3: TByteArray2;
  Num4: word;
  Temp4: TByteArray2;
  Num5: word;
  Temp: TByteArray6;
  Temp2: word;
  Value3: byte;
  Num: byte;
  Temp11: TByteArray2;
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


procedure WindowsUpdateWindows47(Arg2: word);
var
  Temp6: TByteArray1;
  Temp12: TStr72;
  Temp13: TByteArray1;
  Temp14: TStr72;
  Temp15: TByteArray1;
  Temp16: TStr72;
  Value19: byte;
  Value20: byte;
  Temp17: TByteArray73 absolute Temp16;
  Temp18: TByteArray73 absolute Temp12;
  Temp19: TByteArray73 absolute Temp14;

begin
  Temp12 := '         Ú¿ÀÙÄ³Ã´ÅÉ»È¼ÍºÌ¹ÎÕ¸Ô¾Í³ÆµØÖ·Ó½ÄºÇ¶×****-|||*ÄÄÄÄÄ Ã´ÅÍÍÍÍÍ ÆµØ';
  Temp14 := '         Ú¿ÀÙÄ³Ã´ÅÉ»È¼ÍºÌ¹ÎÚ¿ÀÙÄ³Ã´ØÉ»È¼ÍºÌ¹×****-|||*ÄÄÄÄÄ Ã´ÅÍÍÍÍÍ Ì¹Î';
  Temp16 := '         ++++-|+++++++-|+++++++-|+++++++-|+++****-|||+----- +++===== +++';
  case Arg2 of
    100: begin
      for Value19 := 0 to 7 do begin
        for Value20 := 1 to 9 do begin
          VtBlankRowView[Value19][Value20] := Temp17[Value19*9+Value20];
        end;
      end;
      UserArea8 := chr(43);
      UserArea9 := chr(43);
      ModeArea2 := chr(43);
      ModeArea3 := chr(43);
      ScrArea4 := chr(43);
      ScrArea5 := chr(43);
      UserArea10 := chr(124);
      UserArea11 := chr(124);
      WindArea13 := 61;
      WindArea14 := chr(43);
      WindArea15 := chr(43);
      WindArea16 := chr(43);
      WindArea17 := chr(43);
      ProtArea := chr(45);
      UserArea12 := chr(124);
    end;
    437, 865: begin
      for Value19 := 0 to 7 do begin
        for Value20 := 1 to 9 do begin
          VtBlankRowView[Value19][Value20] := Temp18[Value19*9+Value20];
        end;
      end;
      UserArea8 := chr(209);
      UserArea9 := chr(207);
      ModeArea2 := chr(198);
      ModeArea3 := chr(181);
      ScrArea4 := chr(198);
      ScrArea5 := chr(181);
      UserArea10 := chr(221);
      UserArea11 := chr(222);
      WindArea13 := 205;
      WindArea14 := chr(213);
      WindArea15 := chr(184);
      WindArea16 := chr(212);
      WindArea17 := chr(190);
      ProtArea := chr(196);
      UserArea12 := chr(179);
    end;
  else
    for Value19 := 0 to 7 do begin
      for Value20 := 1 to 9 do begin
        VtBlankRowView[Value19][Value20] := Temp19[Value19*9+Value20];
      end;
    end;
    UserArea8 := chr(194);
    UserArea9 := chr(193);
    ModeArea2 := chr(195);
    ModeArea3 := chr(180);
    ScrArea4 := chr(204);
    ScrArea5 := chr(185);
    UserArea10 := chr(219);
    UserArea11 := chr(219);
    WindArea13 := 196;
    WindArea14 := chr(218);
    WindArea15 := chr(191);
    WindArea16 := chr(192);
    WindArea17 := chr(217);
    ProtArea := chr(196);
    UserArea12 := chr(179);
  end;
end;


procedure WindowsCallDos6(Arg2: byte);
var
  Temp: TByteArray16;
  Value: byte;
  Temp2: boolean;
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


procedure WindowsUpdateWindows48;

begin
  if (PbSeArea5<>865) and ((PbSeArea5<>863) and ((PbSeArea5<>860) and ((PbSeArea5<>437) and (PbSeArea5<>0)))) then begin
    WindowsUpdateWindows47(850);
  end else begin
    WindowsUpdateWindows47(865);
  end;
end;


procedure WindowsClearWindows2;
var
  Temp2: TByteArray18;
  Num: word;
  Value2: byte absolute Num;

begin
  WindowsUpdateWindows46;
  WindowsUpdateWindows48;
  fillchar(StarArea34, 1430, 0);                                      { Initialise the work area. }
  CnstArea124View[WindArea3].a := 1;
  CnstArea132View[WindArea3].a := 1;
  CnstArea123View[WindArea3].a := char(OpCrArea15Value+1);
  CnstArea133View[WindArea3].a := char(OpCrArea16+1);
  CnstArea136View[WindArea3].a := OpCrArea13;
  ScrArea12View[WindArea3].a := OpCrArea15;
  StarArea34View[WindArea3].a := UpdateOpCrt6;
  StarArea35View[WindArea3].a := UpdateOpCrt7;
  StarArea7 := UserArea95;
  Num := 3840;
  Intr(16, Num);                                                      { Call the Video BIOS. }
  if Value2=7 then begin
    VideoSeg := 45056;
  end else begin
    VideoSeg := 47104;
  end;
  WindArea2 := Value2;
  ErrTArea := VideoSeg=47104;
  WindowsCallDos2(StarArea3, StarArea4);
end;


procedure UpdateWindows3;

begin
  WindowsClearWindows2;
end;

end.
