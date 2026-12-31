{ Window manager. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit Windows;
interface
uses TTypes;
procedure SetWindows2(Arg: word);
procedure WindowsCallDos6(Arg: byte);
procedure SetWindows3;
procedure PositionWindows;
procedure PositionWindows2;
procedure WindowsCallDos;
procedure RunWindows8;
procedure ProcessWindows4;
procedure RunWindows9;
function CellOffset(Col: byte; Row: byte): word;
procedure WaitRetrace;
function ReadCellChar(Col: byte; Row: byte): byte;
function ReadCellAttr(Col: byte; Row: byte): byte;
procedure PutCellChar(Col: byte; Row: byte; Ch: byte);
procedure PutCellAttr(Col: byte; Row: byte; Attr: byte);
function GetWindows(Arg: byte): byte;
procedure ColourRect(Left: byte; Top: byte; Right: byte; Bottom: byte; Attr: byte);
procedure ProcessWindows(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte);
procedure ProcessWindows2(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte);
procedure ProcessWindows3(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte);
procedure WriteAt(Col: byte; Row: byte; S: string);
procedure WriteColourAt(Col: byte; Row: byte; Attr: byte; S: string);
procedure WindowsCopyText(Arg: byte; Arg2: byte; Arg3: string);
procedure WriteNumberAt(Arg: byte; Arg2: byte; Arg3: longint);
procedure SetCursorPos(Col: byte; Row: byte);
procedure WindowsCallDos2(var Arg; var Arg2);
procedure RunWindows3;
procedure RunWindows4;
procedure RunWindows5;
procedure ToggleOnOff(Arg: byte; Arg2: byte; var Arg3);
procedure ToggleYesNo(Arg: byte; Arg2: byte; var Arg3);
procedure DrawWindows(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte; Arg7: byte);
procedure OpenWindow(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte; Arg7: byte; Arg8: byte; Arg9:
  byte; Arg10: string);
procedure CloseWindow;
procedure CloseWindows2;
function RunWindows6(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; var Arg6): word;
function ShowWindows(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte; var Arg7; Arg8: byte): word;
procedure DispatchWindows(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte; Arg7: byte);
procedure DispatchWindows2(Arg: word);
procedure RunWindows10(Arg: byte; Arg2: byte);
procedure PollWindows(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte; Arg7: byte);
procedure RunWindows7(Arg: word; Arg2: word; Arg3: word);
procedure WindowsCallDos3;
procedure WindowsCallDos4;
procedure WindowsCallDos5;
implementation
uses Dos, Overlay, TermCnst, TermVars, KeyInput, MouseDrv, StrUtil, HexTools, OpCrt;
var
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  WindFlag5Buffer: array[0..1] of TStr8 absolute WindFlag5;
  Slot153: array[0..1] of record v: byte; f: array[1..8] of byte end absolute WindFlag6;
  Slot154: array[0..1] of record v: byte; f: array[1..8] of byte end absolute WindFlag7;
  Slot155: array[0..1] of record v: byte; f: array[1..8] of byte end absolute WindFlag8;
  Slot156: array[0..1] of record v: byte; f: array[1..8] of byte end absolute WindFlag9;
  Slot157: array[0..1] of record v: byte; f: array[1..8] of byte end absolute WindFlag10;
  Slot158: array[0..1] of record v: byte; f: array[1..8] of byte end absolute WindFlag11;
  Slot159: array[0..1] of record v: byte; f: array[1..8] of byte end absolute WindFlag12;
  Slot160: array[0..1] of record v: byte; f: array[1..8] of byte end absolute FrameBlanks;
  Frames437Buffer: array[0..1] of TStr8 absolute Frames437;
  Frames850Buffer: array[0..1] of TStr8 absolute Frames850;
  Slot133: array[0..1] of record v: byte; f: array[1..21] of byte end absolute WindFlag15;
  Slot134: array[0..1] of record v: byte; f: array[1..21] of byte end absolute StarFlag10;
  Slot66: array[0..1] of record v: byte; f: array[1..21] of byte end absolute ModeFlag2;
  Slot161: array[0..1] of record v: byte; f: array[1..21] of byte end absolute WindFlag16;
  Slot67: array[0..1] of record v: byte; f: array[1..21] of byte end absolute ModeFlag3;
  Slot162: array[0..1] of record v: byte; f: array[1..21] of byte end absolute WindFlag17;
  Slot135: array[0..1] of record v: byte; f: array[1..21] of byte end absolute EngFlag3;
  Slot136: array[0..1] of record v: byte; f: array[1..21] of byte end absolute EngFlag4;
  Slot137: array[0..1] of record v: byte; f: array[1..21] of byte end absolute EngFlag5;
  Slot163: array[0..1] of record v: byte; f: array[1..21] of byte end absolute WindFlag18;
  WindFlag18Buffer: array[0..1] of TByteArray22 absolute WindFlag18;
  Slot164: array[0..1] of record v: byte; f: array[1..21] of byte end absolute WindFlag19;
  WindFlag19Buffer: array[0..1] of TByteArray22 absolute WindFlag19;
  Slot138: array[0..1] of record v: word; f: array[1..20] of byte end absolute EngBuf2;
  Slot139: array[0..1] of record v: word; f: array[1..20] of byte end absolute UINum2;
  Slot165: array[0..1] of record v: byte; f: array[1..21] of byte end absolute WindFlag20;
  Slot166: array[0..1] of record v: byte; f: array[1..21] of byte end absolute WindFlag21;
  Slot152: array[0..1] of record v: byte; f: array[1..21] of byte end absolute WinPFlag14;
  Slot167: array[0..1] of record v: longint; f: array[1..18] of byte end absolute WindBuf4;
  Slot168: array[0..1] of record v: pointer; f: array[1..18] of byte end absolute WindBuf4;
  StarFlag25Word: word absolute StarFlag25;
  WindFlag34Word: word absolute WindFlag34;
Val: byte absolute $0040: $0084;
{ Set the window state. }
procedure SetWindows3;
begin
  WindFlag31 := CursorCol;
  WindFlag32 := CursorRow;
  WindFlag33 := UserFlag51;
  WindNum := StarFlag25Word;
  WindNum2 := WindFlag34Word;
end;
{ Position the cursor in the window. }
procedure PositionWindows;
begin
  MoveCursor(WindFlag31, WindFlag32);
  UserFlag51 := WindFlag33;
  StarFlag25Word := WindNum;
  WindFlag34Word := WindNum2;
end;
{ Allow for the width of the current screen. }
procedure PositionWindows2;
begin
  ProcessWindows2(1, 1, ScreenCols, ScreenRows, UserFlag51, 32);
  MoveCursor(1, 1);
end;
{ Allow for the width of the current screen. }
procedure WindowsCallDos;
var
  Buf190: array[1..16] of byte;
  Val2: byte;
  Val3: byte absolute Val2;
  Val4: byte;
  Val5: byte;
  Val6: byte absolute Val5;
  Buf191: byte;
  Num6: word absolute Buf191;
  Temp: TByteArray20 absolute Buf191;
begin
  Num6 := 3840;
  intr(16, Registers(Temp));
  if WindFlag28>0 then begin
    ScreenCols := WindFlag28;
  end else begin
    ScreenCols := Val6;
  end;
  CentreCol := ScreenCols shr 1;
  WindFlag26 := Val3;
  if WindFlag27>0 then begin
    ScreenRows := WindFlag27;
  end else begin
    if WindFlag13<=1 then begin
      ScreenRows := 25;
    end else begin
      ScreenRows := Val + 1;
    end;
  end;
  if ScreenRows<25 then begin
    ScreenRows := 25;
  end else begin
    if ScreenRows>100 then begin
      ScreenRows := 100;
    end;
  end;
  if ScreenCols<80 then begin
    ScreenCols := 80;
  end else begin
    if ScreenCols>200 then begin
      ScreenCols := 200;
    end;
  end;
  StarFlag25Word := 0;
  WindFlag34Word := ((ScreenRows shl 8) + ScreenCols) - 1;
  InitVideo;
end;
{ Call the window state. }
procedure RunWindows8;
begin
  SetTextMode(3);
  WindowsCallDos;
end;
{ Process the window state. }
procedure ProcessWindows4;
var
  Buf192: array[1..4] of byte;
  Total8: longint absolute Buf192;
  Buf193: array[1..4] of byte;
  Total9: longint absolute Buf193;
  Buf194: array[1..4] of byte;
  Total10: longint absolute Buf194;
  Buf195: array[1..4] of byte;
  Total11: longint absolute Buf195;
  Val7: array[1..2] of byte;
  Buf196: array[0..1] of word absolute Val7;
  Num7: word absolute Val7;
  Val5: byte;
  Val6: byte absolute Val5;
  Buf191: byte;
  Val8: byte absolute Buf191;
begin
  if WindFlag13=4 then begin
    SetTextMode(3);
    Total11 := 218500113;
    Total10 := -368034297;
    Total9 := -552432623;
    Total8 := 102164245;
    memw[64: 76] := 8192;
    mem[64: 132] := 29;
    Num7 := memw[64: 99];
    asm
      cli
    end;
    for Val6 := 1 to 8 do begin
      portw[Num7] := Buf196[Val6];
    end;
    Val8 := port[972];
    Val8 := Val8 and 51;
    Val8 := Val8 or 196;
    port[962] := Val8;
    asm
      sti
      mov ah,$12
      mov bl,$20
      int $10
    end;
    WindowsCallDos;
  end;
end;
{ Call the window state. }
procedure RunWindows9;
begin
  SetTextMode(259);
  WindowsCallDos;
end;
{ Locate the character and attribute pair in video memory. }
function CellOffset(Col: byte; Row: byte): word;
begin
  if WindFlag24<>0 then begin
    inc(Col, WindFlag29);
    inc(Row, WindFlag30);
  end;
  CellOffset := (((ScreenCols * (Row - 1)) + Col) - 1) shl 1;
end;
{ Wait for the display retrace. }
procedure WaitRetrace;
begin
  asm
    mov dx,$3DA
  @ReadPortA: in al,dx
    test al,1
    jne @ReadPortA
    cli
    in al,dx
    test al,1
    jne @ReadPortA
    sti
  end;
end;
{ Access the text display directly. }
function ReadCellChar(Col: byte; Row: byte): byte;
var
  Buf197: byte;
  Val9: byte absolute Buf197;
begin
  if DirectVideo<>0 then begin
    ReadCellChar := mem[VideoSeg: CellOffset(Col, Row)];
  end else begin
    if WindFlag24<>0 then begin
      inc(Col, WindFlag29);
      inc(Row, WindFlag30);
    end;
    asm
      mov ah,2
      mov dl,Col
      mov dh,Row
      dec dl
      dec dh
      mov bh,0
      int $10
      mov ah,8
      mov bh,0
      int $10
      mov Val9,al
    end;
    ReadCellChar := Val9;
  end;
end;
{ Access the text display directly. }
function ReadCellAttr(Col: byte; Row: byte): byte;
var
  Buf197: byte;
  Val9: byte absolute Buf197;
begin
  if DirectVideo<>0 then begin
    ReadCellAttr := mem[VideoSeg: CellOffset(Col, Row) + 1];
  end else begin
    if WindFlag24<>0 then begin
      inc(Col, WindFlag29);
      inc(Row, WindFlag30);
    end;
    asm
      mov ah,2
      mov dl,Col
      mov dh,Row
      dec dl
      dec dh
      mov bh,0
      int $10
      mov ah,8
      mov bh,0
      int $10
      mov Val9,ah
    end;
    ReadCellAttr := Val9;
  end;
end;
{ Access the text display directly. }
procedure PutCellChar(Col: byte; Row: byte; Ch: byte);
var
  Val10: byte;
  Val11: byte absolute Val10;
begin
  if WindFlag23<>0 then begin
    if DirectVideo<>0 then begin
      if CheckSnow<>0 then begin
        WaitRetrace;
      end;
      mem[VideoSeg: CellOffset(Col, Row)] := Ch;
    end else begin
      if WindFlag24<>0 then begin
        inc(Col, WindFlag29);
        inc(Row, WindFlag30);
      end;
      Val11 := Ch;
      asm
        mov ah,2
        mov dl,Col
        mov dh,Row
        dec dl
        dec dh
        mov bh,0
        int $10
        mov ah,9
        mov al,Val11
        mov bh,0
        mov bl,UserFlag51
        mov cx,1
        int $10
      end;
    end;
  end;
end;
{ Access the text display directly. }
procedure PutCellAttr(Col: byte; Row: byte; Attr: byte);
var
  Val10: byte;
  Val11: byte absolute Val10;
begin
  if WindFlag23<>0 then begin
    if DirectVideo<>0 then begin
      if CheckSnow<>0 then begin
        WaitRetrace;
      end;
      mem[VideoSeg: CellOffset(Col, Row) + 1] := Attr;
    end else begin
      Val11 := ReadCellChar(Col, Row);
      if WindFlag24<>0 then begin
        inc(Col, WindFlag29);
        inc(Row, WindFlag30);
      end;
      asm
        mov ah,2
        mov dl,Col
        mov dh,Row
        dec dl
        dec dh
        mov bh,0
        int $10
        mov ah,9
        mov al,Val11
        mov bh,0
        mov bl,Attr
        mov cx,1
        int $10
      end;
    end;
  end;
end;
{ Return the window state. }
function GetWindows(Arg: byte): byte;
var
  Buf197: byte;
  Val9: byte absolute Buf197;
begin
  Val9 := Arg and 136;
  Val9 := (Val9 or ((Arg and 7) shl 4)) or ((Arg and 112) shr 4);
  GetWindows := Val9;
end;
{ Change the attributes without disturbing the characters. }
procedure ColourRect(Left: byte; Top: byte; Right: byte; Bottom: byte; Attr: byte);
var
  Val10: byte;
  Val11: byte absolute Val10;
  Buf197: byte;
  Val9: byte absolute Buf197;
begin
  if WindFlag23<>0 then begin
    for Val11 := Left to Right do begin
      for Val9 := Top to Bottom do begin
        PutCellAttr(Val11, Val9, Attr);
      end;
    end;
  end;
end;
{ Process the window state. }
procedure ProcessWindows(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte);
var
  Val10: byte;
  Val11: byte absolute Val10;
begin
  if WindFlag23<>0 then begin
    for Val11 := Arg2 to Arg4 do begin
      ProcessWindows3(Arg, Val11, Arg5, (Arg3 - Arg) + 1);
    end;
  end;
end;
{ Process the window state. }
procedure ProcessWindows2(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte);
var
  Val10: byte;
  Val11: byte absolute Val10;
begin
  UserFlag51 := Arg5;
  if WindFlag23<>0 then begin
    if Arg>Arg3 then begin
      Arg := Arg3;
    end;
    if Arg2>Arg4 then begin
      Arg2 := Arg4;
    end;
    for Val11 := Arg2 to Arg4 do begin
      ProcessWindows3(Arg, Val11, Arg6, (Arg3 - Arg) + 1);
    end;
  end;
end;
{ Access the text display directly. }
procedure ProcessWindows3(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte);
var
  Val10: byte;
  Val11: byte absolute Val10;
  Buf192: array[1..3] of byte;
  Num8: word absolute Buf192;
begin
  if (WindFlag23<>0) and (Arg4>0) then begin
    if DirectVideo<>0 then begin
      Num8 := CellOffset(Arg, Arg2);
      if CheckSnow<>0 then begin
        WaitRetrace;
      end;
      for Val11 := 0 to pred(Arg4) do begin
        memw[VideoSeg: word(Val11 shl 1) + Num8] := Arg3 + swap(UserFlag51);
      end;
    end else begin
      if WindFlag24<>0 then begin
        inc(Arg, WindFlag29);
        inc(Arg2, WindFlag30);
      end;
      Val11 := Arg3;
      Num8 := Arg4;
      asm
        mov ah,2
        mov dl,Arg
        mov dh,Arg2
        dec dl
        dec dh
        mov bh,0
        int $10
        mov ah,9
        mov al,Val11
        mov bh,0
        mov bl,UserFlag51
        mov cx,Num8
        int $10
      end;
    end;
  end;
end;
{ Write text relative to the current window. }
procedure WriteAt(Col: byte; Row: byte; S: string);
var
  Buf198: array[1..2] of byte;
  Num9: word absolute Buf198;
  Val12: byte;
  Val13: byte absolute Val12;
  Val14: byte;
  Val15: byte absolute Val14;
begin
  if WindFlag23<>0 then begin
    if WindFlag24<>0 then begin
      if (TOctetView5(S).v)>((Slot67[WindFlag14].v + 1) - Col) then begin
        delete(S, (Slot67[WindFlag14].v + 2) - Col, 255);
      end;
    end else begin
      if (TOctetView5(S).v)>((ScreenCols + 1) - Col) then begin
        delete(S, (ScreenCols + 2) - Col, 255);
      end;
    end;
    if DirectVideo<>0 then begin
      Num9 := CellOffset(Col, Row);
      if CheckSnow<>0 then begin
        WaitRetrace;
      end;
      inline(
        $A1/VideoSeg/
        $8E/$C0/
        $8B/$BE/Num9/
        $A0/UserFlag51/
        $8A/$E0/
        $BE/$00/$00/
        $8A/$8E/S/
        $FE/$C1/
        $FE/$C9/
        $74/$09/
        $46/
        $8A/$82/$00/$FF/
        $FC/
        $AB/
        $EB/$F3)  ;
    end else begin
      if WindFlag24<>0 then begin
        inc(Col, WindFlag29);
        inc(Row, WindFlag30);
      end;
      dec(Col);
      dec(Row);
      for Val13 := 1 to TOctetView5(S).v do begin
        Val15 := TOctetView4(S).v[Val13];
        asm
          mov ah,2
          mov dl,Col
          add dl,Val13
          dec dl
          mov dh,Row
          mov bh,0
          int $10
          mov ah,9
          mov al,Val15
          mov bh,0
          mov bl,UserFlag51
          mov cx,1
          int $10
        end;
      end;
    end;
  end;
end;
{ Select the attribute for this line of text. }
procedure WriteColourAt(Col: byte; Row: byte; Attr: byte; S: string);
begin
  UserFlag51 := Attr;
  WriteAt(Col, Row, S);
end;
{ Extract the required part of the string. }
procedure WindowsCopyText(Arg: byte; Arg2: byte; Arg3: string);
var
  Val16: byte;
  Val17: byte absolute Val16;
  Buf198: byte;
  Val18: byte absolute Buf198;
begin
  if (TOctetView5(Arg3).v)<>0 then begin
    Val18 := 1;
    Val17 := Arg;
    while Val18<=(TOctetView5(Arg3).v) do begin
      if ((TOctetView4(Arg3).v[Val18])=94) and ((TOctetView4(Arg3).v[Val18 + 1]) in [48..57]) then begin
        Arg := Val18 + 1;
        while ((TOctetView4(Arg3).v[Arg + 1]) in [48..57]) and (Arg<(Val18 + 3)) do begin
          inc(Arg);
        end;
        UserFlag51 := word(LeadingNumber(copy(Arg3, Val18 + 1, Arg - Val18)));
        delete(Arg3, Val18, (Arg - Val18) + 1);
      end else begin
        PutCellAttr(Val17, Arg2, UserFlag51);
        PutCellChar(Val17, Arg2, TOctetView4(Arg3).v[Val18]);
        inc(Val17);
        inc(Val18);
      end;
    end;
  end;
end;
{ Write the text in the active window. }
procedure WriteNumberAt(Arg: byte; Arg2: byte; Arg3: longint);
begin
  WriteAt(Arg, Arg2, LongStr(Arg3));
end;
{ Call the Video BIOS. }
procedure SetCursorPos(Col: byte; Row: byte);
var
  Buf195: array[1..16] of byte;
  Num10: word absolute Buf195;
  Buf191: array[1..4] of byte;
  Num6: word absolute Buf191;
  Temp: TByteArray20 absolute Buf191;
begin
  Num6 := 256;
  Num10 := (Col shl 8) + Row;
  intr(16, Registers(Temp));
end;
{ Call the Video BIOS. }
procedure WindowsCallDos2(var Arg; var Arg2);
var
  Buf190: array[1..14] of byte;
  Val19: byte;
  Val20: byte absolute Val19;
  Buf195: byte;
  Val21: byte absolute Buf195;
  Buf191: array[1..4] of byte;
  Num6: word absolute Buf191;
  Temp: TByteArray20 absolute Buf191;
begin
  Num6 := 3840;
  intr(16, Registers(Temp));
  Num6 := 768;
  intr(16, Registers(Temp));
  byte(Arg) := Val20 and 15;
  byte(Arg2) := Val21 and 15;
end;
{ Call the window state. }
procedure RunWindows3;
begin
  if (WindFlag36=0) and (WindFlag13=0) then begin
    SetCursorPos(11, 13);
  end else begin
    SetCursorPos(5, 7);
  end;
end;
{ Call the window state. }
procedure RunWindows4;
begin
  if InfoFlag3=0 then begin
    if (WindFlag36=0) and (WindFlag13=0) then begin
      SetCursorPos(14, 0);
    end else begin
      SetCursorPos(14, 0);
    end;
  end;
end;
{ Call the window state. }
procedure RunWindows5;
begin
  if (WindFlag36=0) and (WindFlag13=0) then begin
    SetCursorPos(0, 13);
  end else begin
    SetCursorPos(0, 7);
  end;
end;
{ Write the text in the active window. }
procedure ToggleOnOff(Arg: byte; Arg2: byte; var Arg3);
begin
  byte(Arg3) := byte(byte(Arg3)=0);
  WriteAt(Arg, Arg2, OnOff(byte(Arg3)));
end;
{ Write the text in the active window. }
procedure ToggleYesNo(Arg: byte; Arg2: byte; var Arg3);
begin
  byte(Arg3) := byte(byte(Arg3)=0);
  WriteAt(Arg, Arg2, YesNo(byte(Arg3)));
end;
{ Write the text in the active window. }
procedure DrawWindows(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte; Arg7: byte);
var
  Buf199: array[1..134] of byte;
  Temp2: TStr132 absolute Buf199;
  Val22: byte;
  Val23: byte absolute Val22;
begin
  UserFlag51 := Arg5;
  Temp2 := chr(Slot153[Arg6].v);
  for Val23 := Arg to byte(Arg3 - 2) do begin
    Temp2 := Temp2+chr(Slot157[Arg6].v);
  end;
  Temp2 := Temp2+chr(Slot154[Arg6].v);
  WriteAt(Arg, Arg2, Temp2);
  if Arg7<>0 then begin
    Temp2 := GetStrUtil10(chr(Slot158[Arg6].v), (Arg3 - Arg) - 1)+chr(Slot158[Arg6].v);
    for Val23 := byte(Arg2 + 1) to Arg4 do begin
      WriteAt(Arg, Val23, Temp2);
    end;
  end else begin
    for Val23 := byte(Arg2 + 1) to Arg4 do begin
      WriteAt(Arg, Val23, chr(Slot158[Arg6].v));
      WriteAt(Arg3, Val23, chr(Slot158[Arg6].v));
    end;
  end;
  Temp2 := chr(Slot155[Arg6].v);
  for Val23 := Arg to byte(Arg3 - 2) do begin
    Temp2 := Temp2+chr(Slot157[Arg6].v);
  end;
  Temp2 := Temp2+chr(Slot156[Arg6].v);
  WriteAt(Arg, Arg4, Temp2);
end;
{ Poll the window state. }
procedure PollWindows(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte; Arg7: byte);
var
  Buf197: array[1..2] of byte;
  Val9: byte absolute Buf197;
  Idx: integer absolute Buf197;
  Buf192: array[1..2] of byte;
  Val24: byte absolute Buf192;
  Idx2: integer absolute Buf192;
  Buf200: array[1..2] of byte;
  Val25: byte absolute Buf200;
  Idx3: integer absolute Buf200;
  Buf193: array[1..2] of byte;
  Val26: byte absolute Buf193;
  Idx4: integer absolute Buf193;
begin
  Idx3 := (((Arg3 - Arg) shr 1) + Arg) + 2;
  Idx := Idx3 - 3;
  Idx4 := (((Arg4 - Arg2) shr 1) + Arg2) + 2;
  Idx2 := Idx4 - 3;
  if (Arg3 - Arg)<3 then begin
    Idx3 := Arg3;
    Idx := Arg;
  end;
  if (Arg4 - Arg2)<3 then begin
    Idx4 := Arg4;
    Idx2 := Arg2;
  end;
  repeat
    DrawWindows(Val9, Val24, Val25, Val26, Arg5, Arg6, Arg7);
    Idx := Idx - 8;
    Idx3 := Idx3 + 8;
    if Arg>Idx then begin
      Idx := Arg;
    end;
    if Arg3<Idx3 then begin
      Idx3 := Arg3;
    end;
    Idx2 := Idx2 - 4;
    Idx4 := Idx4 + 4;
    if Arg2>Idx2 then begin
      Idx2 := Arg2;
    end;
    if Arg4<Idx4 then begin
      Idx4 := Arg4;
    end;
    WaitMillis(SetuNum * 5);
  until (Arg=Idx) and (Arg2=Idx2) and (Arg3=Idx3) and (Arg4=Idx4);
  DrawWindows(Val9, Val24, Val25, Val26, Arg5, Arg6, Arg7);
end;
{ Save the screen and draw the window and title. }
procedure OpenWindow(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte; Arg7: byte; Arg8: byte; Arg9:
  byte; Arg10: string);
var
  Buf198: array[1..2] of byte;
  Val18: byte absolute Buf198;
  Num9: word absolute Buf198;
begin
  if (Arg8<>0) and (Arg3<ScreenCols) and (Arg4<ScreenRows) then begin
    inc(Arg3);
    inc(Arg4);
  end;
  inc(WindFlag14);
  Slot133[WindFlag14].v := CursorCol;
  Slot134[WindFlag14].v := CursorRow;
  Slot137[WindFlag14].v := UserFlag51;
  Slot66[WindFlag14].v := Arg;
  Slot161[WindFlag14].v := Arg2;
  Slot67[WindFlag14].v := Arg3;
  Slot162[WindFlag14].v := Arg4;
  Slot135[WindFlag14].v := WindFlag29;
  Slot136[WindFlag14].v := WindFlag30;
  Slot138[WindFlag14].v := StarFlag25Word;
  Slot139[WindFlag14].v := WindFlag34Word;
  Slot165[WindFlag14].v := WindFlag24;
  WindFlag24 := 0;
  Slot166[WindFlag14].v := MousFlag5;
  WindowsCallDos2(WindFlag18Buffer[WindFlag14], WindFlag19Buffer[WindFlag14]);
  RunWindows4;
  RunMouseDrv16;
  if (((((Arg3 - Arg) + 1) shl 1) * ((Arg4 - Arg2) + 1)) + 2048)>memavail then begin
    PositionWindows2;
    writeln(output, 'Not enough memory for window : ', WindFlag14);
    halt(255);
  end;
  getmem(Slot168[WindFlag14].v, (((Arg3 - Arg) + 1) shl 1) * ((Arg4 - Arg2) + 1));
  for Num9 := word(Arg2) - 1 to word(Arg4) - 1 do begin
    move(mem[VideoSeg: ((word(Arg) - 1) shl 1) + ((ScreenCols * Num9) shl 1)], POctetAt02(Slot167[WindFlag14].v)^[(((word(
Arg3) - Arg) + 1) shl 1) * (Num9 - (word(Arg2) - 1))], ((Arg3 - Arg) + 1) shl 1);
  end;
  if Arg8<>0 then begin
    Slot152[WindFlag14].v := 1;
    dec(Arg3);
    dec(Arg4);
  end else begin
    Slot152[WindFlag14].v := 0;
  end;
  if EngFlag6<>0 then begin
    Num9 := 800;
    while Num9<1400 do begin
      StartTone(Num9);
      inc(Num9, random(10) + 10);
      WaitMillis(1);
    end;
    StopTone;
    Num9 := 1400;
    while Num9>800 do begin
      StartTone(Num9);
      dec(Num9, random(10) + 10);
      WaitMillis(1);
    end;
    StopTone;
  end;
  if DialFlag5<>0 then begin
    PollWindows(Arg, Arg2, Arg3, Arg4, Arg5, Arg7, 1);
  end else begin
    DrawWindows(Arg, Arg2, Arg3, Arg4, Arg5, Arg7, 1);
  end;
  if (TOctetView5(Arg10).v)<>0 then begin
    Arg10 := copy(Arg10, 1, (Arg3 - Arg) - 3);
    UserFlag51 := Arg5;
    WriteAt((Arg3 - (TOctetView5(Arg10).v)) - 2, Arg2, chr(Slot160[Arg7].v));
    WriteAt(Arg3 - 1, Arg2, chr(Slot159[Arg7].v));
    UserFlag51 := Arg9;
    WriteAt((Arg3 - (TOctetView5(Arg10).v)) - 1, Arg2, Arg10);
  end;
  if Arg8<>0 then begin
    for Num9 := word(Arg2) + 1 to Arg4 do begin
      if Arg8=1 then begin
        PutCellAttr(Arg3 + 1, Val18, 8);
      end else begin
        if Arg8=2 then begin
          PutCellAttr(Arg3 + 1, Val18, ReadCellAttr(Arg3 + 1, Val18) and 135);
        end;
      end;
    end;
    for Num9 := word(Arg) + 1 to word(Arg3) + 1 do begin
      if Arg8=1 then begin
        PutCellAttr(Val18, Arg4 + 1, 8);
      end else begin
        if Arg8=2 then begin
          PutCellAttr(Val18, Arg4 + 1, ReadCellAttr(Val18, Arg4 + 1) and 135);
        end;
      end;
    end;
  end;
  ColourRect(Arg + 1, Arg2 + 1, Arg3 - 1, Arg4 - 1, Arg6);
  UserFlag51 := Arg6;
  if Arg7=0 then begin
    SetWindow(Arg, Arg2, Arg3, Arg4);
    WindFlag29 := Arg - 1;
    WindFlag30 := Arg2 - 1;
  end else begin
    if (Arg7=6) or (Arg7=7) then begin
      SetWindow(Arg, Arg2 + 1, Arg3, Arg4 - 1);
      WindFlag29 := Arg - 1;
      WindFlag30 := Arg2;
    end else begin
      SetWindow(Arg + 1, Arg2 + 1, Arg3 - 1, Arg4 - 1);
      WindFlag29 := Arg;
      WindFlag30 := Arg2;
    end;
  end;
  MoveCursor(1, 1);
  SetCursorPos(Slot163[WindFlag14].v, Slot164[WindFlag14].v);
  WindFlag24 := 1;
end;
{ Put back the screen under the top window. }
procedure CloseWindow;
var
  Buf197: array[1..2] of byte;
  Num11: word absolute Buf197;
begin
  if WindFlag14<>0 then begin
    RunMouseDrv16;
    if EngFlag6<>0 then begin
      Num11 := 1400;
      while Num11>800 do begin
        StartTone(Num11);
        dec(Num11, random(10) + 10);
        WaitMillis(1);
      end;
      StopTone;
      Num11 := 800;
      while Num11<1400 do begin
        StartTone(Num11);
        inc(Num11, random(10) + 10);
        WaitMillis(1);
      end;
      StopTone;
    end;
    for Num11 := word(Slot161[WindFlag14].v) - 1 to word(Slot162[WindFlag14].v) - 1 do begin
      move(POctetAt02(Slot167[WindFlag14].v)^[(((word(Slot67[WindFlag14].v) - Slot66[WindFlag14].v) + 1) shl 1) * (
Num11 - (word(Slot161[WindFlag14].v) - 1))], mem[VideoSeg: ((word(Slot66[WindFlag14].v) - 1) shl 1) + ((ScreenCols *
Num11) shl 1)], ((Slot67[WindFlag14].v - Slot66[WindFlag14].v) + 1) shl 1);
    end;
    freemem(Slot168[WindFlag14].v, (((Slot67[WindFlag14].v - Slot66[WindFlag14].v) + 1) shl 1) * ((
Slot162[WindFlag14].v - Slot161[WindFlag14].v) + 1));
    UserFlag51 := Slot137[WindFlag14].v;
    WindFlag29 := Slot135[WindFlag14].v;
    WindFlag30 := Slot136[WindFlag14].v;
    StarFlag25Word := Slot138[WindFlag14].v;
    WindFlag34Word := Slot139[WindFlag14].v;
    WindFlag24 := Slot165[WindFlag14].v;
    MoveCursor(Slot133[WindFlag14].v, Slot134[WindFlag14].v);
    SetCursorPos(Slot163[WindFlag14].v, Slot164[WindFlag14].v);
    RunMouseDrv3(Slot166[WindFlag14].v);
    dec(WindFlag14);
  end;
end;
{ Close windows. }
procedure CloseWindows2;
begin
  while WindFlag14>0 do begin
    CloseWindow;
  end;
end;
{ Call the window state. }
function RunWindows6(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; var Arg6): word;
var
  Val27: byte;
  Val28: byte absolute Val27;
  Buf192: byte;
  Val24: byte absolute Buf192;
  Val29: byte;
  Val30: byte absolute Val29;
  Buf200: byte;
  Val25: byte absolute Buf200;
  Val31: byte;
  Val32: byte absolute Val31;
  { Window for Select color. }
  procedure ShowWindows2;
  var
    Val33: byte;
    Val34: byte absolute Val33;
    Val35: byte;
    Val36: byte absolute Val35;
  begin
    if Val32<>0 then begin
      Val25 := 128;
    end else begin
      Val25 := 0;
    end;
    for Val36 := 0 to 7 do begin
      for Val34 := 0 to 15 do begin
        WriteColourAt(Val34 + 3, Val36 + 4, ((Val36 * 16) + Val34) + Val25, 'þ');
      end;
    end;
  end;
begin
  if (byte(Arg6) and 128)=128 then begin
    Val32 := 1;
  end else begin
    Val32 := 0;
  end;
  byte(Arg6) := byte(Arg6) and 127;
  OpenWindow(Arg, Arg2, Arg + 21, Arg2 + 16, Arg3, Arg4, 3, 1, 30, ' Select color ');
  RunWindows4;
  WriteColourAt(1, 13, Arg4, ' B-Blink/Intensity ');
  ShowWindows2;
  Val28 := byte(Arg6) mod 16;
  Val24 := (word(byte(Arg6))) div 16;
  repeat
    WriteColourAt(Val28 + 3, Val24 + 4, ((Val24 * 16) + Val28) + Val25, #15);
    UserFlag51 := ((Val24 * 16) + Val28) + Val25;
    WriteAt(1, 2, '    Sample color    ');
    Val30 := UserFlag51;
    UserFlag51 := Arg4;
    WriteAt(3, 14, GetStrUtil11(Val30)+','+HexOctet(Val30)+'h,'+NumberField(Val30, 3));
    WriteAt(3, 3, '                ');
    WriteAt(Val28 + 3, 3, #25);
    WriteAt(3, 12, '                ');
    WriteAt(Val28 + 3, 12, #24);
    for Val30 := 0 to 7 do begin
      WriteAt(2, Val30 + 4, ' ');
      WriteAt(19, Val30 + 4, ' ');
    end;
    WriteAt(2, Val24 + 4, #26);
    WriteAt(19, Val24 + 4, #27);
    MoveCursor(Val28 + 3, Val24 + 4);
    LastKey := ReadKeyCode;
    UserFlag51 := ((Val24 * 16) + Val28) + Val25;
    WriteAt(Val28 + 3, Val24 + 4, 'þ');
    case LastKey of
      327: begin
        Val24 := 0;
        Val28 := 0;
      end;
      328: begin
        if Val24=0 then begin
          Val24 := 7;
        end else begin
          dec(Val24);
        end;
      end;
      336: begin
        if Val24=7 then begin
          Val24 := 0;
        end else begin
          inc(Val24);
        end;
      end;
      333: begin
        if Val28=15 then begin
          Val28 := 0;
        end else begin
          inc(Val28);
        end;
      end;
      331: begin
        if Val28=0 then begin
          Val28 := 15;
        end else begin
          dec(Val28);
        end;
      end;
      66, 98: begin
        Val32 := byte(Val32=0);
        ShowWindows2;
      end;
    end;
  until (LastKey=13) or (LastKey=27) or (LastKey=32);
  if LastKey<>27 then begin
    if Val32<>0 then begin
      byte(Arg6) := ((Val24 * 16) + Val28) or 128;
    end else begin
      byte(Arg6) := (Val24 * 16) + Val28;
    end;
  end;
  RunWindows6 := LastKey;
  LastKey := 0;
  CloseWindow;
end;
{ Window for Ascii chart. }
function ShowWindows(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte; var Arg7; Arg8: byte): word;
var
  Val27: byte;
  Val28: byte absolute Val27;
  Buf192: byte;
  Val24: byte absolute Buf192;
  Val29: byte;
  Val30: byte absolute Val29;
begin
  if XferFlag8<>0 then begin
    OpenWindow(1, 1, ScreenCols, ScreenRows, 0, 0, 0, 0, 0, '');
  end;
  if Arg8<>0 then begin
    OpenWindow(Arg, Arg2, Arg + 37, Arg2 + 21, Arg4, Arg5, 3, 1, Arg6, ' Ascii chart ');
  end else begin
    OpenWindow(Arg, Arg2, Arg + 38, Arg2 + 21, Arg4, Arg5, 3, 1, Arg6, ' Select character ');
  end;
  RunWindows4;
  UserFlag51 := Arg5;
  for Val24 := 0 to 15 do begin
    for Val28 := 0 to 15 do begin
      WriteAt((Val28 shl 1) + 4, Val24 + 4, chr((Val24 * 16) + Val28));
    end;
  end;
  if Arg8<>0 then begin
    while KeyReady=0 do begin
    end;
    LastKey := ReadKeyCode;
  end else begin
    UserFlag51 := Arg5;
    WriteAt(3, 2, '   ASCII     HEX dd BIN ');
    UserFlag51 := Arg4;
    Val28 := byte(Arg7) mod 16;
    Val24 := (word(byte(Arg7))) div 16;
    repeat
      PutCellAttr((Val28 shl 1) + 4, Val24 + 4, Arg3);
      WriteAt(4, 2, chr((Val24 * 16) + Val28));
      WriteAt(12, 2, NumberField(word(lo((Val24 * 16) + Val28)), 3));
      WriteAt(20, 2, HexOctet((Val24 * 16) + Val28));
      WriteAt(27, 2, BinaryString(word(lo((Val24 * 16) + Val28)), 8));
      WriteAt(3, 3, '                                ');
      WriteAt((Val28 shl 1) + 4, 3, #25);
      WriteAt(3, 20, '                                ');
      WriteAt((Val28 shl 1) + 4, 20, #24);
      for Val30 := 0 to 15 do begin
        WriteAt(2, Val30 + 4, ' ');
        WriteAt(35, Val30 + 4, ' ');
      end;
      WriteAt(2, Val24 + 4, #26);
      WriteAt(35, Val24 + 4, #27);
      MoveCursor(4, 2);
      LastKey := ReadKeyCode;
      PutCellAttr((Val28 shl 1) + 4, Val24 + 4, Arg5);
      case LastKey of
        327: begin
          Val24 := 0;
          Val28 := 0;
        end;
        328: begin
          if Val24=0 then begin
            Val24 := 15;
          end else begin
            dec(Val24);
          end;
        end;
        336: begin
          if Val24=15 then begin
            Val24 := 0;
          end else begin
            inc(Val24);
          end;
        end;
        333: begin
          if Val28=15 then begin
            Val28 := 0;
          end else begin
            inc(Val28);
          end;
        end;
        331: begin
          if Val28=0 then begin
            Val28 := 15;
          end else begin
            dec(Val28);
          end;
        end;
      end;
    until (LastKey=13) or (LastKey=27) or (LastKey=32);
    if LastKey<>27 then begin
      byte(Arg7) := (Val24 * 16) + Val28;
    end;
    ShowWindows := LastKey;
    LastKey := 0;
  end;
  CloseWindow;
  if XferFlag8<>0 then begin
    CloseWindow;
  end;
end;
{ Access the text display directly. }
procedure RunWindows7(Arg: word; Arg2: word; Arg3: word);
begin
  asm
    mov dx,ds
    mov cx,VideoSeg
    mov ds,cx
    mov es,cx
    mov si,Arg
    mov di,Arg2
    mov cx,Arg3
    cld
    cmp si,di
    jae @StepA
    mov bx,cx
    shl bx,1
    dec bx
    dec bx
    add si,bx
    add di,bx
    std
  @StepA: rep movsw
    mov ds,dx
  end;
end;
{ Dispatch the window state. }
procedure DispatchWindows(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte; Arg7: byte);
var
  Val10: byte;
  Val11: byte absolute Val10;
begin
  if Arg2>Arg4 then begin
    Arg2 := Arg4;
  end;
  if Arg3>Arg5 then begin
    Arg3 := Arg5;
  end;
  if Arg6=0 then begin
    ProcessWindows2(Arg2, Arg3, Arg4, Arg5, Arg7, 32);
  end else begin
    case Arg of
      1: begin
        if Arg6>((Arg5 - Arg3) + 1) then begin
          Arg6 := (Arg5 - Arg3) + 1;
        end;
        if DirectVideo<>0 then begin
          for Val11 := byte(Arg3 + Arg6) to Arg5 do begin
            RunWindows7(CellOffset(Arg2, Val11), CellOffset(Arg2, Val11 - Arg6), (Arg4 - Arg2) + 1);
          end;
        end else begin
          if WindFlag24<>0 then begin
            inc(Arg2, WindFlag29);
            inc(Arg3, WindFlag30);
            inc(Arg4, WindFlag29);
            inc(Arg5, WindFlag30);
          end;
          asm
            mov ah,6
            mov al,Arg6
            mov bh,UserFlag51
            mov cl,Arg2
            mov ch,Arg3
            mov dl,Arg4
            mov dh,Arg5
            dec cl
            dec ch
            dec dl
            dec dh
            int $10
          end;
          if WindFlag24<>0 then begin
            dec(Arg2, WindFlag29);
            dec(Arg3, WindFlag30);
            dec(Arg4, WindFlag29);
            dec(Arg5, WindFlag30);
          end;
        end;
        ProcessWindows2(Arg2, (Arg5 - Arg6) + 1, Arg4, Arg5, Arg7, 32);
      end;
      2: begin
        if Arg6>((Arg5 - Arg3) + 1) then begin
          Arg6 := (Arg5 - Arg3) + 1;
        end;
        if DirectVideo<>0 then begin
          for Val11 := byte(Arg5 - Arg6) downto Arg3 do begin
            RunWindows7(CellOffset(Arg2, Val11), CellOffset(Arg2, Val11 + Arg6), (Arg4 - Arg2) + 1);
          end;
        end else begin
          if WindFlag24<>0 then begin
            inc(Arg2, WindFlag29);
            inc(Arg3, WindFlag30);
            inc(Arg4, WindFlag29);
            inc(Arg5, WindFlag30);
          end;
          asm
            mov ah,7
            mov al,Arg6
            mov bh,UserFlag51
            mov cl,Arg2
            mov ch,Arg3
            mov dl,Arg4
            mov dh,Arg5
            dec cl
            dec ch
            dec dl
            dec dh
            int $10
          end;
          if WindFlag24<>0 then begin
            dec(Arg2, WindFlag29);
            dec(Arg3, WindFlag30);
            dec(Arg4, WindFlag29);
            dec(Arg5, WindFlag30);
          end;
        end;
        ProcessWindows2(Arg2, Arg3, Arg4, (Arg3 + Arg6) - 1, Arg7, 32);
      end;
      3: begin
        if Arg6>((Arg4 - Arg2) + 1) then begin
          Arg6 := (Arg4 - Arg2) + 1;
        end;
        for Val11 := Arg3 to Arg5 do begin
          RunWindows7(CellOffset(Arg2 + Arg6, Val11), CellOffset(Arg2, Val11), (Arg4 - (Arg2 + Arg6)) + 1);
        end;
        ProcessWindows2((Arg4 - Arg6) + 1, Arg3, Arg4, Arg5, Arg7, 32);
      end;
      4: begin
        if Arg6>((Arg4 - Arg2) + 1) then begin
          Arg6 := (Arg4 - Arg2) + 1;
        end;
        for Val11 := Arg3 to Arg5 do begin
          RunWindows7(CellOffset(Arg2, Val11), CellOffset(Arg2 + Arg6, Val11), (Arg4 - (Arg2 + Arg6)) + 1);
        end;
        ProcessWindows2(Arg2, Arg3, (Arg2 + Arg6) - 1, Arg5, Arg7, 32);
      end;
    end;
  end;
end;
{ Call the window state. }
procedure RunWindows10(Arg: byte; Arg2: byte);
begin
  asm
    mov ah,2
    mov dl,Arg
    dec dl
    mov dh,Arg2
    dec dh
    mov bh,0
    int $10
  end;
end;
{ Call the Video BIOS. }
procedure WindowsCallDos3;
var
  Buf195: array[1..16] of byte;
  Num10: word absolute Buf195;
  Val2: byte;
  Val3: byte absolute Val2;
  Val7: byte;
  Val37: byte absolute Val7;
  Buf191: array[1..2] of byte;
  Val8: byte absolute Buf191;
  Total12: longint absolute Buf191;
  Num6: word absolute Buf191;
  Temp: TByteArray20 absolute Buf191;
begin
  WindFlag13 := 4;
  Num6 := 7168;
  Num10 := 65535;
  intr(16, Registers(Temp));
  if Val8<>28 then begin
    WindFlag13 := 3;
    Num6 := 4608;
    Val37 := 50;
    intr(16, Registers(Temp));
    if Val8=18 then begin
      exit;
    end;
    Num6 := 4609;
    Val37 := 50;
    intr(16, Registers(Temp));
    WindFlag13 := 2;
    Total12 := -15724032;
    Num10 := 65535;
    intr(16, Registers(Temp));
    if (Num10<>65535) and (Val3<=1) then begin
      if (Val3=0) and (WindFlag25<>7) then begin
        exit;
      end else begin
        if (Val3=1) and (WindFlag25=7) then begin
          exit;
        end;
      end;
    end;
    WindFlag13 := 1;
    if WindFlag25<>7 then begin
      exit;
    end;
    WindFlag13 := 0;
  end;
end;
{ Allow for the width of the current screen. }
procedure SetWindows2(Arg: word);
begin
  if Arg=65535 then begin
    WindowsCallDos3;
  end else begin
    if Arg=0 then begin
      VideoSeg := 45056;
    end else begin
      VideoSeg := 47104;
    end;
    WindFlag22 := byte(VideoSeg=47104);
  end;
  WindowsCallDos;
  StarFlag14 := ScreenRows;
  StarFlag15 := ScreenCols;
  if WindFlag13=1 then begin
    CheckSnow := 1;
  end else begin
    CheckSnow := 0;
  end;
end;
{ Initialise the work area. }
procedure WindowsCallDos4;
var
  Buf197: array[1..2] of byte;
  Num11: word absolute Buf197;
  Buf192: array[1..2] of byte;
  Val24: byte absolute Buf192;
  Buf200: array[1..2] of byte;
  Num12: word absolute Buf200;
  Buf201: array[1..4] of byte;
  Num13: word absolute Buf201;
  Val7: array[1..8] of byte;
  Num7: word absolute Val7;
  Val5: byte;
  Val6: byte absolute Val5;
  Buf191: byte;
  Val8: byte absolute Buf191;
  Buf202: array[1..4] of byte;
  Val38: byte absolute Buf202;
  Num14: word absolute Buf202;
  Temp3: TByteArray20 absolute Buf202;
begin
  fillchar(Val38, 20, 0);
  Num14 := 17420;
  Val6 := 3;
  Val8 := 106;
  Num13 := sseg;
  Num7 := ofs(Val24);
  intr(33, Registers(Temp3));
  if (Num12 and 1)=0 then begin
    InfoNum3 := Num11;
  end;
end;
{ Dispatch the window state. }
procedure DispatchWindows2(Arg: word);
var
  Val10: byte;
  Val11: byte absolute Val10;
begin
  case Arg of
    865: begin
      for Val11 := 0 to 7 do begin
        WindFlag5Buffer[Val11] := Frames437Buffer[Val11];
      end;
      UserFlag3 := 209;
      UserFlag4 := 207;
      HelpFlag2 := 198;
      HelpFlag3 := 181;
      UIFlag12 := 198;
      UIFlag13 := 181;
      PhonFlag4 := 221;
      PhonFlag5 := 222;
      PhonFlag6 := 205;
      WindFlag := 213;
      WindFlag2 := 184;
      WindFlag3 := 212;
      WindFlag4 := 190;
    end;
    else begin
      for Val11 := 0 to 7 do begin
        WindFlag5Buffer[Val11] := Frames850Buffer[Val11];
      end;
      UserFlag3 := 194;
      UserFlag4 := 193;
      HelpFlag2 := 195;
      HelpFlag3 := 180;
      UIFlag12 := 204;
      UIFlag13 := 185;
      PhonFlag4 := 219;
      PhonFlag5 := 219;
      PhonFlag6 := 196;
      WindFlag := 218;
      WindFlag2 := 191;
      WindFlag3 := 192;
      WindFlag4 := 217;
    end;
  end;
end;
{ Call the Video BIOS. }
procedure WindowsCallDos6(Arg: byte);
var
  Buf190: array[1..16] of byte;
  Val2: byte;
  Val3: byte absolute Val2;
  Val7: byte;
  Val37: byte absolute Val7;
  Buf191: array[1..2] of byte;
  Num6: word absolute Buf191;
  Temp: TByteArray20 absolute Buf191;
begin
  if not (WindFlag13 in [2..4]) then begin
  end else begin
    Num6 := 4099;
    Val3 := 0;
    Val37 := byte(Arg=0);
    intr(16, Registers(Temp));
  end;
end;
{ Access the text display directly. }
procedure WindowsCallDos5;
var
  Buf191: array[1..20] of byte;
  Val8: byte absolute Buf191;
  Num6: word absolute Buf191;
  Temp: TByteArray20 absolute Buf191;
begin
  WindowsCallDos4;
  if (InfoNum3<>865) and (InfoNum3<>863) and (InfoNum3<>860) and (InfoNum3<>437) and (InfoNum3<>0) then begin
    DispatchWindows2(850);
  end else begin
    DispatchWindows2(865);
  end;
  WindFlag27 := 0;
  WindFlag28 := 0;
  WindFlag14 := 0;
  fillchar(WindFlag15, 726, 0);
  Slot66[WindFlag14].v := 1;
  Slot161[WindFlag14].v := 1;
  Slot67[WindFlag14].v := WindFlag34 + 1;
  Slot162[WindFlag14].v := WindFlag35 + 1;
  Slot138[WindFlag14].v := StarFlag25Word;
  Slot139[WindFlag14].v := WindFlag34Word;
  Slot133[WindFlag14].v := CursorCol;
  Slot134[WindFlag14].v := CursorRow;
  StarFlag13 := UserFlag51;
  Num6 := 3840;
  intr(16, Registers(Temp));
  if Val8=7 then begin
    VideoSeg := 45056;
  end else begin
    VideoSeg := 47104;
  end;
  WindFlag25 := Val8;
  WindFlag22 := byte(VideoSeg=47104);
  WindowsCallDos2(StarFlag11, StarFlag12);
  WindFlag24 := 0;
  EngFlag6 := 0;
  WindFlag23 := 1;
  WindFlag29 := 0;
  WindFlag30 := 0;
  SetuNum := 1;
  DialFlag5 := 0;
  SetuFlag12 := 7;
  SetuFlag13 := 3;
  SetuFlag14 := 14;
  SetuFlag15 := 11;
  SetuFlag16 := 30;
  SetuFlag17 := 113;
end;
begin
  WindowsCallDos5;
end.
