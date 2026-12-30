{ Window manager. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit Windows;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure SetWindows2(Arg: integer);
procedure SetWindows;
procedure PositionWindows;
procedure PositionWindows2;
procedure WindowsCallDos;
procedure RunWindows;
procedure RunWindows2;
function CellOffset(Col: byte; Row: byte): integer;
procedure WaitRetrace;
function ReadCellChar(Col: byte; Row: byte): byte;
function ReadCellAttr(Col: byte; Row: byte): byte;
procedure PutCellChar(Col: byte; Row: byte; Ch: byte);
procedure PutCellAttr(Col: byte; Row: byte; Attr: byte);
function GetWindows(Arg: byte): byte;
procedure ColourRect(Left: byte; Top: byte; Right: byte; Bottom: byte; Attr: byte);
procedure ProcessWindows(Arg4: byte; Arg5: byte; Arg3: byte; Arg2: byte; Arg: byte);
procedure ProcessWindows2(Arg6: byte; Arg4: byte; Arg5: byte; Arg3: byte; Arg2: byte; Arg: byte);
procedure ProcessWindows3(Arg5: byte; Arg3: byte; Arg2: byte; Arg: byte);
procedure WriteAt(Col: byte; Row: byte; S: string);
procedure WriteColourAt(Col: byte; Row: byte; Attr: byte; S: string);
procedure WindowsCopyText(Arg5: byte; Arg3: byte; Arg: string);
procedure WriteNumberAt(Arg5: byte; Arg3: byte; Arg2: integer; Arg: integer);
procedure SetCursorPos(Col: byte; Row: byte);
procedure WindowsCallDos2(var Arg3; var Arg);
procedure RunWindows3;
procedure RunWindows4;
procedure RunWindows5;
procedure ToggleOnOff(Arg5: byte; Arg3: byte; var Arg);
procedure ToggleYesNo(Arg5: byte; Arg3: byte; var Arg);
procedure DrawWindows(Arg7: byte; Arg6: byte; Arg4: byte; Arg5: byte; Arg3: byte; Arg2: byte; Arg: byte);
procedure OpenWindow(Arg8: byte; Arg9: byte; Arg10: byte; Arg11: byte; Arg7: byte; Arg6: byte; Arg4: byte; Arg5: byte;
  Arg3: byte; Arg: string);
procedure CloseWindow;
procedure CloseWindows;
function RunWindows6(Arg7: byte; Arg6: byte; Arg4: byte; Arg5: byte; Arg3: byte; var Arg): integer;
function ShowWindows(Arg10: byte; Arg11: byte; Arg7: byte; Arg6: byte; Arg4: byte; Arg5: byte; var Arg2; Arg: byte):
  integer;
procedure DispatchWindows(Arg7: byte; Arg6: byte; Arg4: byte; Arg5: byte; Arg3: byte; Arg2: byte; Arg: byte);
procedure DispatchWindows2(Arg: integer);
implementation
uses MouseDrv, KeyInput, StrUtil, HexTools, OpCrt;
type
  TBlock22=record case byte of 0: (f: byte); 1: (x: array[1..22] of byte) end;
  TBlock222=record case byte of 0: (f: integer); 1: (x: array[1..22] of byte) end;
  TBlock223=record case byte of 0: (f: pointer); 1: (x: array[1..22] of byte) end;
  TBlock9=record case byte of 0: (f: byte); 1: (x: array[1..9] of byte) end;
  TBlock92=record case byte of 0: (f: char); 1: (x: array[1..9] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Val: byte);
    1: (Buf2: array[0..64999] of byte);
    2: (Total: longint) end;
  TVariantFieldRec=record case word of 0: (Idx: integer);
    1: (Temp: TByteArray20);
    2: (Buf3: array[1..20] of byte);
    3: (Filler: array[1..1] of byte; Val2: byte);
    4: (Filler2: array[1..3] of byte; Val3: byte) end;
  TVariantFieldRec2=record case word of 0: (Idx: integer);
    1: (Temp: TByteArray20);
    2: (Buf4: array[1..20] of byte);
    3: (Filler3: array[1..4] of byte; Idx2: integer) end;
  TVariantFieldRec3=record case word of 0: (Idx: integer);
    1: (Temp: TByteArray20);
    2: (Buf5: array[1..20] of byte);
    3: (Filler4: array[1..4] of byte; Val4: byte);
    4: (Filler5: array[1..5] of byte; Val5: byte) end;
  TVariantFieldRec4=record case word of 0: (Idx: integer);
    1: (Temp: TByteArray20);
    2: (Val6: byte);
    3: (Buf6: array[1..20] of byte);
    4: (Filler6: array[1..2] of byte; Val7: byte);
    5: (Filler7: array[1..2] of byte; Total2: longint);
    6: (Filler8: array[1..3] of byte; Val3: byte);
    7: (Filler9: array[1..4] of byte; Num7: word);
    8: (Filler10: array[1..4] of byte; Idx2: integer) end;
  TVariantFieldRec5=record case word of 0: (Temp2: TByteArray20);
    1: (Idx3: integer);
    2: (Buf7: array[1..20] of byte);
    3: (Filler11: array[1..4] of byte; Val6: byte);
    4: (Filler12: array[1..5] of byte; Val2: byte);
    5: (Filler13: array[1..6] of byte; Num8: word);
    6: (Filler14: array[1..14] of byte; Num9: word);
    7: (Filler15: array[1..18] of byte; Idx4: integer) end;
  PString=^string;
  PDataView=^TDataView;
var
  WindFlag9Buffer: array[0..2977] of TBlock22 absolute WindFlag9;
  StarFlag7Buffer: array[0..2977] of TBlock22 absolute StarFlag7;
  ModeFlagBuffer: array[0..2977] of TBlock22 absolute ModeFlag;
  WindFlag10Buffer: array[0..2977] of TBlock22 absolute WindFlag10;
  ModeFlag2Buffer: array[0..2977] of TBlock22 absolute ModeFlag2;
  WindFlag11Buffer: array[0..2977] of TBlock22 absolute WindFlag11;
  UtilFlag11Buffer: array[0..2977] of TBlock22 absolute UtilFlag11;
  UtilFlag12Buffer: array[0..2977] of TBlock22 absolute UtilFlag12;
  UtilFlag13Buffer: array[0..2977] of TBlock22 absolute UtilFlag13;
  WindFlag12Buffer: array[0..2977] of TBlock22 absolute WindFlag12;
  WindFlag13Buffer: array[0..2977] of TBlock22 absolute WindFlag13;
  WindFlag14Buffer: array[0..2977] of TBlock22 absolute WindFlag14;
  WindFlag15Buffer: array[0..2977] of TBlock22 absolute WindFlag15;
  WinPFlag8Buffer: array[0..2977] of TBlock22 absolute WinPFlag8;
  UtilNum5Buffer: array[0..2977] of TBlock222 absolute UtilNum5;
  UINum15Buffer: array[0..2977] of TBlock222 absolute UINum15;
  WindBuf4Buffer: array[0..2977] of TBlock223 absolute WindBuf4;
  Frames437Buffer: array[0..7279] of TBlock9 absolute Frames437;
  Frames850Buffer: array[0..7279] of TBlock9 absolute Frames850;
  WindFlag2Buffer: array[0..7279] of TBlock92 absolute WindFlag2;
  WindFlag3Buffer: array[0..7279] of TBlock92 absolute WindFlag3;
  WindFlag4Buffer: array[0..7279] of TBlock92 absolute WindFlag4;
  WindFlag5Buffer: array[0..7279] of TBlock92 absolute WindFlag5;
  WindFlag6Buffer: array[0..7279] of TBlock92 absolute WindFlag6;
  WindFlag7Buffer: array[0..7279] of TBlock92 absolute WindFlag7;
  WindFlag8Buffer: array[0..7279] of TBlock92 absolute WindFlag8;
  FrameBlanksBuffer: array[0..7279] of TBlock92 absolute FrameBlanks;
  WindFlagBuffer: array[0..7279] of TStr8 absolute WindFlag;
  SetuNum2Value: byte absolute SetuNum2;
  ConfFlag3Value: byte absolute ConfFlag3;
  ConfFlag4Value: byte absolute ConfFlag4;
  ConfFlag5Value: byte absolute ConfFlag5;
  ConfFlag6Value: byte absolute ConfFlag6;
  UIFlag10Value: byte absolute UIFlag10;
  UIFlag11Value: byte absolute UIFlag11;
  XferFlag6Value: byte absolute XferFlag6;
  XferFlag7Value: byte absolute XferFlag7;
  FidoFlag6Value: byte absolute FidoFlag6;
  PhonFlag6Value: byte absolute PhonFlag6;
  PhonNum2Value: byte absolute PhonNum2;
  DialFlag12Value: byte absolute DialFlag12;
  MainFlag6Value: byte absolute MainFlag6;
  WindFlag9Value: byte absolute WindFlag9;
  DialFlag13Value: byte absolute DialFlag13;
  DialFlag14Value: byte absolute DialFlag14;
  WindFlag16Value: byte absolute WindFlag16;
  UINum16Value: byte absolute UINum16;
  VideoSegValue: byte absolute VideoSeg;
  WindFlag17Value: byte absolute WindFlag17;
  WindFlag18Value: byte absolute WindFlag18;
  ScreenColsValue: byte absolute ScreenCols;
  CentreColValue: byte absolute CentreCol;
  ScreenRowsValue: byte absolute ScreenRows;
  StarFlag9Value: byte absolute StarFlag9;
  StarFlag10Value: byte absolute StarFlag10;
  UtilFlag14Value: byte absolute UtilFlag14;
  UtilNum6Value: byte absolute UtilNum6;
  StarFlag11Value: byte absolute StarFlag11;
  StarBuf4Value: byte absolute StarBuf4;
  WindFlag19Value: byte absolute WindFlag19;
  WindFlag20Value: byte absolute WindFlag20;
  WindNum2Value: byte absolute WindNum2;
  UIFlag28Value: byte absolute UIFlag28;
  StarFlag12Value: byte absolute StarFlag12;
  StarFlag13Value: byte absolute StarFlag13;
  SetuFlag5Value: byte absolute SetuFlag5;
  SetuFlag6Value: byte absolute SetuFlag6;
  SetuFlag7Value: byte absolute SetuFlag7;
  SetuFlag8Value: byte absolute SetuFlag8;
  SetuFlag9Value: byte absolute SetuFlag9;
  SetuNum3Value: byte absolute SetuNum3;
  UtilNum7Value: byte absolute UtilNum7;
  InfoFlag171Value: byte absolute InfoFlag171;
  SetuFlag32Value: byte absolute SetuFlag32;
  MainFlag18Value: byte absolute MainFlag18;
  WindFlag21Value: byte absolute WindFlag21;
  WindFlag22Value: byte absolute WindFlag22;
  WindNum5Value: byte absolute WindNum5;
  LastKeyIndex: integer absolute LastKey;
  UINum6Index: integer absolute UINum6;
  Idx5: integer absolute SegB000;
  Idx6: integer absolute SegB800;
  WindNumIndex: integer absolute WindNum;
  VideoSegIndex: integer absolute VideoSeg;
  WindNum3Index: integer absolute WindNum3;
  WindNum4Index: integer absolute WindNum4;
  StarFlag25Index: integer absolute StarFlag25;
  WindFlag21Index: integer absolute WindFlag21;
  StarFlag8Flag: boolean absolute StarFlag8;
  VideoSegWord: word absolute VideoSeg;
var
  Val8: byte absolute $40: $84;
{$F+}
procedure PollWindows(Arg7: byte; Arg6: byte; Arg4: byte; Arg5: byte; Arg3: byte; Arg2: byte; Arg: byte); forward;
procedure RunWindows7(Arg3: integer; Arg2: integer; Arg: integer); forward;
procedure WindowsCallDos3; forward;
procedure WindowsCallDos4; forward;
procedure WindowsCallDos5; forward;
{ Set the window state. }
procedure SetWindows;
begin
  WindFlag19Value := CursorCol;
  WindFlag20Value := CursorRow;
  WindNum2Value := MainFlag18Value;
  WindNum3Index := StarFlag25Index;
  WindNum4Index := WindFlag21Index;
end;
{ Position the cursor in the window. }
procedure PositionWindows;
begin
  MoveCursor(WindFlag19Value, WindFlag20Value);
  MainFlag18Value := WindNum2Value;
  StarFlag25Index := WindNum3Index;
  WindFlag21Index := WindNum4Index;
end;
{ Allow for the width of the current screen. }
procedure PositionWindows2;
begin
  ProcessWindows2(1, 1, ScreenColsValue, ScreenRowsValue, MainFlag18Value, 32);
  MoveCursor(1, 1);
end;
{ Allow for the width of the current screen. }
procedure WindowsCallDos;
var Temp3: TVariantFieldRec;
begin
  Temp3.Idx := 3840;
  intr(16, Registers(Temp3.Temp));
  if (StarFlag10Value>0) then
    ScreenColsValue := StarFlag10Value
  else
    ScreenColsValue := Temp3.Val2;
  CentreColValue := (word(ScreenColsValue) div 2);
  WindFlag18Value := Temp3.Val3;
  if (StarFlag9Value>0) then
    ScreenRowsValue := StarFlag9Value
  else
  begin
    if (DialFlag12Value<=1) then
      ScreenRowsValue := 25
    else
      ScreenRowsValue := (Val8 + 1);
  end;
  if (ScreenRowsValue<25) then
    ScreenRowsValue := 25
  else
  begin
    if (ScreenRowsValue>100) then
      ScreenRowsValue := 100;
  end;
  if (ScreenColsValue<80) then
    ScreenColsValue := 80
  else
  begin
    if (ScreenColsValue>200) then
      ScreenColsValue := 200;
  end;
  StarFlag25Index := 0;
  WindFlag21Index := (((ScreenRowsValue shl 8) + ScreenColsValue) - 1);
  InitVideo;
end;
{ Call the window state. }
procedure RunWindows;
begin
  SetTextMode(3);
  WindowsCallDos;
end;
{ Call the window state. }
procedure RunWindows2;
begin
  SetTextMode(259);
  WindowsCallDos;
end;
{ Locate the character and attribute pair in video memory. }
function CellOffset(Col: byte; Row: byte): integer;
begin
  if (UINum16Value<>0) then
  begin
    inc(Col, UtilFlag14Value);
    inc(Row, UtilNum6Value);
  end;
  CellOffset := ((((ScreenColsValue * (Row - 1)) + Col) - 1)*2);
end;
{ Wait for the display retrace. }
procedure WaitRetrace;
begin
  asm
    mov dx,986
@1Arg12:
    in al,dx
    test al,1
    jne @1Arg12
    cli
    in al,dx
    test al,1
    jne @1Arg12
    sti
end;
end;
{ Access the text display directly. }
function ReadCellChar(Col: byte; Row: byte): byte;
var Val9: byte;
begin
  if (InfoFlag171Value<>0) then
    ReadCellChar := mem[VideoSegIndex: CellOffset(Col, Row)]
  else
  begin
    if (UINum16Value<>0) then
    begin
      inc(Col, UtilFlag14Value);
      inc(Row, UtilNum6Value);
    end;
    asm
    mov ah,2
    mov dl,byte ptr Col
    mov dh,byte ptr Row
    dec dl
    dec dh
    mov bh,0
    int 16
    mov ah,8
    mov bh,0
    int 16
    mov byte ptr Val9,al
end;
    ReadCellChar := Val9;
  end;
end;
{ Access the text display directly. }
function ReadCellAttr(Col: byte; Row: byte): byte;
var Val9: byte;
begin
  if (InfoFlag171Value<>0) then
    ReadCellAttr := mem[VideoSegIndex: (CellOffset(Col, Row) + 1)]
  else
  begin
    if (UINum16Value<>0) then
    begin
      inc(Col, UtilFlag14Value);
      inc(Row, UtilNum6Value);
    end;
    asm
    mov ah,2
    mov dl,byte ptr Col
    mov dh,byte ptr Row
    dec dl
    dec dh
    mov bh,0
    int 16
    mov ah,8
    mov bh,0
    int 16
    mov byte ptr Val9,ah
end;
    ReadCellAttr := Val9;
  end;
end;
{ Access the text display directly. }
procedure PutCellChar(Col: byte; Row: byte; Ch: byte);
var Val10: byte;
begin
  if (WindFlag16Value<>0) then
  begin
    if (InfoFlag171Value<>0) then
    begin
      if (SetuFlag32Value<>0) then
        WaitRetrace;
      mem[VideoSegIndex: CellOffset(Col, Row)] := Ch;
    end
    else
    begin
      if (UINum16Value<>0) then
      begin
        inc(Col, UtilFlag14Value);
        inc(Row, UtilNum6Value);
      end;
      Val10 := Ch;
      asm
    mov ah,2
    mov dl,byte ptr Col
    mov dh,byte ptr Row
    dec dl
    dec dh
    mov bh,0
    int 16
    mov ah,9
    mov al,byte ptr Val10
    mov bh,0
    mov bl,byte ptr MainFlag18Value
    mov cx,1
    int 16
end;
    end;
  end;
end;
{ Access the text display directly. }
procedure PutCellAttr(Col: byte; Row: byte; Attr: byte);
var Val10: byte;
begin
  if (WindFlag16Value<>0) then
  begin
    if (InfoFlag171Value<>0) then
    begin
      if (SetuFlag32Value<>0) then
        WaitRetrace;
      mem[VideoSegIndex: (CellOffset(Col, Row) + 1)] := Attr;
    end
    else
    begin
      Val10 := ReadCellChar(Col, Row);
      if (UINum16Value<>0) then
      begin
        inc(Col, UtilFlag14Value);
        inc(Row, UtilNum6Value);
      end;
      asm
    mov ah,2
    mov dl,byte ptr Col
    mov dh,byte ptr Row
    dec dl
    dec dh
    mov bh,0
    int 16
    mov ah,9
    mov al,byte ptr Val10
    mov bh,0
    mov bl,byte ptr Attr
    mov cx,1
    int 16
end;
    end;
  end;
end;
{ Return the window state. }
function GetWindows(Arg: byte): byte;
var Val9: byte;
begin
  Val9 := (Arg and 136);
  Val9 := ((Val9 or ((Arg and 7) shl 4)) or ((Arg and 112) shr 4));
  GetWindows := Val9;
end;
{ Change the attributes without disturbing the characters. }
procedure ColourRect(Left: byte; Top: byte; Right: byte; Bottom: byte; Attr: byte);
var Val10: byte;
  Val9: byte;
begin
  if (WindFlag16Value<>0) then
  begin
    for Val10 := Left to Right do
    begin
      for Val9 := Top to Bottom do
        PutCellAttr(Val10, Val9, Attr);
    end;
  end;
end;
{ Process the window state. }
procedure ProcessWindows(Arg4: byte; Arg5: byte; Arg3: byte; Arg2: byte; Arg: byte);
var Val10: byte;
begin
  if (WindFlag16Value<>0) then
  begin
    for Val10 := Arg5 to Arg2 do
      ProcessWindows3(Arg4, Val10, Arg, ((Arg3 - Arg4) + 1));
  end;
end;
{ Process the window state. }
procedure ProcessWindows2(Arg6: byte; Arg4: byte; Arg5: byte; Arg3: byte; Arg2: byte; Arg: byte);
var Val10: byte;
begin
  MainFlag18Value := Arg2;
  if (WindFlag16Value<>0) then
  begin
    if (Arg6>Arg5) then
      Arg6 := Arg5;
    if (Arg4>Arg3) then
      Arg4 := Arg3;
    for Val10 := Arg4 to Arg3 do
      ProcessWindows3(Arg6, Val10, Arg, ((Arg5 - Arg6) + 1));
  end;
end;
{ Access the text display directly. }
procedure ProcessWindows3(Arg5: byte; Arg3: byte; Arg2: byte; Arg: byte);
var Val10: byte;
  Idx7: integer;
  Num10: word absolute Idx7;
begin
  if ((WindFlag16Value<>0) and (Arg>0)) then
  begin
    if (InfoFlag171Value<>0) then
    begin
      Idx7 := CellOffset(Arg5, Arg3);
      if (SetuFlag32Value<>0) then
        WaitRetrace;
      for Val10 := 0 to pred(Arg) do
        memw[VideoSegIndex: ((Val10*2) + Idx7)] := (Arg2 + swap(MainFlag18Value));
    end
    else
    begin
      if (UINum16Value<>0) then
      begin
        inc(Arg5, UtilFlag14Value);
        inc(Arg3, UtilNum6Value);
      end;
      Val10 := Arg2;
      Idx7 := Arg;
      asm
    mov ah,2
    mov dl,byte ptr Arg5
    mov dh,byte ptr Arg3
    dec dl
    dec dh
    mov bh,0
    int 16
    mov ah,9
    mov al,byte ptr Val10
    mov bh,0
    mov bl,byte ptr MainFlag18Value
    mov cx,word ptr Num10
    int 16
end;
    end;
  end;
end;
{ Write text relative to the current window. }
procedure WriteAt(Col: byte; Row: byte; S: string);
var Idx8: integer;
  Num11: word absolute Idx8;
  Val11: byte;
  Val12: byte;
  Temp4: TDataView absolute S;
begin
  if (WindFlag16Value<>0) then
  begin
    if (UINum16Value<>0) then
    begin
      if (Temp4.Val>((ModeFlag2Buffer[MainFlag6Value].f + 1) - Col)) then
        delete(S, ((ModeFlag2Buffer[MainFlag6Value].f + 2) - Col), 255);
    end
    else
    begin
      if (Temp4.Val>((ScreenColsValue + 1) - Col)) then
        delete(S, ((ScreenColsValue + 2) - Col), 255);
    end;
    if (InfoFlag171Value<>0) then
    begin
      Idx8 := CellOffset(Col, Row);
      if (SetuFlag32Value<>0) then
        WaitRetrace;
      asm
    mov ax,word ptr VideoSegValue
    mov es,ax
    mov di,word ptr Num11
    mov al,byte ptr MainFlag18Value
    db 8Ah,0E0h
    mov si,0
    mov cl,byte ptr [bp-256]
    inc cl
@69E:
    dec cl
    je @6AB
    inc si
    mov al,byte ptr [bp+si-256]
    cld
    stosw
    jmp @69E
@6AB:
end;
    end
    else
    begin
      if (UINum16Value<>0) then
      begin
        inc(Col, UtilFlag14Value);
        inc(Row, UtilNum6Value);
      end;
      dec(Col);
      dec(Row);
      for Val11 := 1 to Temp4.Val do
      begin
        Val12 := Temp4.Buf2[Val11];
        asm
    mov ah,2
    mov dl,byte ptr Col
    add dl,byte ptr Val11
    dec dl
    mov dh,byte ptr Row
    mov bh,0
    int 16
    mov ah,9
    mov al,byte ptr Val12
    mov bh,0
    mov bl,byte ptr MainFlag18Value
    mov cx,1
    int 16
end;
      end;
    end;
  end;
end;
{ Select the attribute for this line of text. }
procedure WriteColourAt(Col: byte; Row: byte; Attr: byte; S: string);
begin
  MainFlag18Value := Attr;
  WriteAt(Col, Row, S);
end;
{ Extract the required part of the string. }
procedure WindowsCopyText(Arg5: byte; Arg3: byte; Arg: string);
var Val13: byte;
  Val14: byte;
  Temp4: TDataView absolute Arg;
begin
  if (Temp4.Val<>0) then
  begin
    Val14 := 1;
    Val13 := Arg5;
    while (Val14<=Temp4.Val) do
    begin
      if ((Temp4.Buf2[Val14]=94) and (Temp4.Buf2[(Val14 + 1)] in [48..57])) then
      begin
        Arg5 := (Val14 + 1);
        while ((Temp4.Buf2[(Arg5 + 1)] in [48..57]) and (Arg5<(Val14 + 3))) do
          inc(Arg5);
        MainFlag18Value := StrUtilParseNumber(copy(Arg, (Val14 + 1), (Arg5 - Val14)));
        delete(Arg, Val14, ((Arg5 - Val14) + 1));
      end
      else
      begin
        PutCellAttr(Val13, Arg3, MainFlag18Value);
        PutCellChar(Val13, Arg3, Temp4.Buf2[Val14]);
        inc(Val13);
        inc(Val14);
      end;
    end;
  end;
end;
{ Write the text in the active window. }
procedure WriteNumberAt(Arg5: byte; Arg3: byte; Arg2: integer; Arg: integer);
var Temp4: TDataView absolute Arg;
begin
  WriteAt(Arg5, Arg3, LongStr(Temp4.Total));
end;
{ Call the Video BIOS. }
procedure SetCursorPos(Col: byte; Row: byte);
var Temp3: TVariantFieldRec2;
begin
  Temp3.Idx := 256;
  Temp3.Idx2 := ((Col shl 8) + Row);
  intr(16, Registers(Temp3.Temp));
end;
{ Call the Video BIOS. }
procedure WindowsCallDos2(var Arg3; var Arg);
var Temp3: TVariantFieldRec3;
begin
  Temp3.Idx := 3840;
  intr(16, Registers(Temp3.Temp));
  Temp3.Idx := 768;
  intr(16, Registers(Temp3.Temp));
  byte(Arg3) := (Temp3.Val5 and 15);
  byte(Arg) := (Temp3.Val4 and 15);
end;
{ Call the window state. }
procedure RunWindows3;
begin
  if ((WindNum5Value=0) and (DialFlag12Value=0)) then
    SetCursorPos(11, 13)
  else
    SetCursorPos(5, 7);
end;
{ Call the window state. }
procedure RunWindows4;
begin
  if (SetuNum2Value=0) then
  begin
    if ((WindNum5Value=0) and (DialFlag12Value=0)) then
      SetCursorPos(14, 0)
    else
      SetCursorPos(14, 0);
  end;
end;
{ Call the window state. }
procedure RunWindows5;
begin
  if ((WindNum5Value=0) and (DialFlag12Value=0)) then
    SetCursorPos(0, 13)
  else
    SetCursorPos(0, 7);
end;
{ Write the text in the active window. }
procedure ToggleOnOff(Arg5: byte; Arg3: byte; var Arg);
begin
  boolean(Arg) := (byte(Arg)=0);
  WriteAt(Arg5, Arg3, OnOff(byte(Arg)));
end;
{ Write the text in the active window. }
procedure ToggleYesNo(Arg5: byte; Arg3: byte; var Arg);
begin
  boolean(Arg) := (byte(Arg)=0);
  WriteAt(Arg5, Arg3, YesNo(byte(Arg)));
end;
{ Write the text in the active window. }
procedure DrawWindows(Arg7: byte; Arg6: byte; Arg4: byte; Arg5: byte; Arg3: byte; Arg2: byte; Arg: byte);
var Temp5: TStr132;
  Temp6: string absolute Temp5;
  Val15: byte;
begin
  MainFlag18Value := Arg3;
  Temp5 := WindFlag2Buffer[Arg2].f;
  for Val15 := Arg7 to (Arg4 - 2) do
    Temp5 := Temp6+WindFlag6Buffer[Arg2].f;
  Temp5 := Temp6+WindFlag3Buffer[Arg2].f;
  WriteAt(Arg7, Arg6, Temp6);
  if (Arg<>0) then
  begin
    Temp5 := GetStrUtil10(WindFlag7Buffer[Arg2].f, ((Arg4 - Arg7) - 1))+WindFlag7Buffer[Arg2].f;
    for Val15 := (Arg6 + 1) to Arg5 do
      WriteAt(Arg7, Val15, Temp6);
  end
  else
  begin
    for Val15 := (Arg6 + 1) to Arg5 do
    begin
      WriteAt(Arg7, Val15, WindFlag7Buffer[Arg2].f);
      WriteAt(Arg4, Val15, WindFlag7Buffer[Arg2].f);
    end;
  end;
  Temp5 := WindFlag4Buffer[Arg2].f;
  for Val15 := Arg7 to (Arg4 - 2) do
    Temp5 := Temp6+WindFlag6Buffer[Arg2].f;
  Temp5 := Temp6+WindFlag5Buffer[Arg2].f;
  WriteAt(Arg7, Arg5, Temp6);
end;
{ Poll the window state. }
procedure PollWindows(Arg7: byte; Arg6: byte; Arg4: byte; Arg5: byte; Arg3: byte; Arg2: byte; Arg: byte);
var Idx9: integer;
  Val9: byte absolute Idx9;
  Idx7: integer;
  Val16: byte absolute Idx7;
  Num12: word;
  Idx10: integer absolute Num12;
  Val17: byte absolute Num12;
  Num13: word;
  Idx11: integer absolute Num13;
  Val18: byte absolute Num13;
begin
  Num12 := (((word((Arg4 - Arg7)) div 2) + Arg7) + 2);
  Idx9 := (Idx10 - 3);
  Num13 := (((word((Arg5 - Arg6)) div 2) + Arg6) + 2);
  Idx7 := (Idx11 - 3);
  if ((Arg4 - Arg7)<3) then
  begin
    Idx10 := Arg4;
    Idx9 := Arg7;
  end;
  if ((Arg5 - Arg6)<3) then
  begin
    Idx11 := Arg5;
    Idx7 := Arg6;
  end;
  repeat
    DrawWindows(Val9, Val16, Val17, Val18, Arg3, Arg2, Arg);
    Idx9 := (Idx9 - 8);
    Idx10 := (Idx10 + 8);
    if (Arg7>Idx9) then
      Idx9 := Arg7;
    if (Arg4<Idx10) then
      Idx10 := Arg4;
    Idx7 := (Idx7 - 4);
    Idx11 := (Idx11 + 4);
    if (Arg6>Idx7) then
      Idx7 := Arg6;
    if (Arg5<Idx11) then
      Idx11 := Arg5;
    WaitMillis((WindNumIndex * 5));
  until ((Arg7=Idx9) and ((Arg6=Idx7) and ((Arg4=Idx10) and (Arg5=Idx11))));
  DrawWindows(Val9, Val16, Val17, Val18, Arg3, Arg2, Arg);
end;
{ Save the screen and draw the window and title. }
procedure OpenWindow(Arg8: byte; Arg9: byte; Arg10: byte; Arg11: byte; Arg7: byte; Arg6: byte; Arg4: byte; Arg5: byte;
  Arg3: byte; Arg: string);
var Num11: word;
  Idx8: integer absolute Num11;
  Val14: byte absolute Num11;
  Temp4: TDataView absolute Arg;
begin
  if ((Arg5<>0) and ((Arg10<ScreenColsValue) and (Arg11<ScreenRowsValue))) then
  begin
    inc(Arg10);
    inc(Arg11);
  end;
  inc(MainFlag6Value);
  WindFlag9Buffer[MainFlag6Value].f := CursorCol;
  StarFlag7Buffer[MainFlag6Value].f := CursorRow;
  UtilFlag13Buffer[MainFlag6Value].f := MainFlag18Value;
  ModeFlagBuffer[MainFlag6Value].f := Arg8;
  WindFlag10Buffer[MainFlag6Value].f := Arg9;
  ModeFlag2Buffer[MainFlag6Value].f := Arg10;
  WindFlag11Buffer[MainFlag6Value].f := Arg11;
  UtilFlag11Buffer[MainFlag6Value].f := UtilFlag14Value;
  UtilFlag12Buffer[MainFlag6Value].f := UtilNum6Value;
  UtilNum5Buffer[MainFlag6Value].f := StarFlag25Index;
  UINum15Buffer[MainFlag6Value].f := WindFlag21Index;
  WindFlag14Buffer[MainFlag6Value].f := UINum16Value;
  UINum16Value := 0;
  WindFlag15Buffer[MainFlag6Value].f := UtilNum7Value;
  WindowsCallDos2(WindFlag12Buffer[MainFlag6Value].f, WindFlag13Buffer[MainFlag6Value].f);
  RunWindows4;
  RunMouseDrv2;
  if ((((((Arg10 - Arg8) + 1)*2) * ((Arg11 - Arg9) + 1)) + 2048)>memavail) then
  begin
    PositionWindows2;
    writeln('Not enough memory for window : ', MainFlag6Value);
    halt(0);
  end;
  getmem(WindBuf4Buffer[MainFlag6Value].f, ((((Arg10 - Arg8) + 1)*2) * ((Arg11 - Arg9) + 1)));
  for Num11 := (Arg9 - 1) to (Arg11 - 1) do
    move(mem[VideoSegIndex: (((Arg8 - 1)*2) + ((ScreenColsValue * Idx8)*2))], PDataView(
  WindBuf4Buffer[MainFlag6Value].f)^.Buf2[((((Arg10 - Arg8) + 1)*2) * (Idx8
  - (Arg9 - 1)))], (((Arg10 - Arg8) + 1)*2));
  if (Arg5<>0) then
  begin
    WinPFlag8Buffer[MainFlag6Value].f := 1;
    dec(Arg10);
    dec(Arg11);
  end
  else
    WinPFlag8Buffer[MainFlag6Value].f := 0;
  if (DialFlag13Value<>0) then
  begin
    Idx8 := 800;
    while (Num11<1400) do
    begin
      StartTone(Idx8);
      inc(Idx8, (random(10) + 10));
      WaitMillis(1);
    end;
    StopTone;
    Idx8 := 1400;
    while (Num11>800) do
    begin
      StartTone(Idx8);
      dec(Idx8, (random(10) + 10));
      WaitMillis(1);
    end;
    StopTone;
  end;
  if (DialFlag14Value<>0) then
    PollWindows(Arg8, Arg9, Arg10, Arg11, Arg7, Arg4, 1)
  else
    DrawWindows(Arg8, Arg9, Arg10, Arg11, Arg7, Arg4, 1);
  if (Temp4.Val<>0) then
  begin
    Arg := copy(Arg, 1, ((Arg10 - Arg8) - 3));
    MainFlag18Value := Arg7;
    WriteAt(((Arg10 - Temp4.Val) - 2), Arg9, FrameBlanksBuffer[Arg4].f);
    WriteAt((Arg10 - 1), Arg9, WindFlag8Buffer[Arg4].f);
    MainFlag18Value := Arg3;
    WriteAt(((Arg10 - Temp4.Val) - 1), Arg9, Arg);
  end;
  if (Arg5<>0) then
  begin
    for Num11 := (Arg9 + 1) to Arg11 do
    begin
      if (Arg5=1) then
        PutCellAttr((Arg10 + 1), Val14, 8)
      else
      begin
        if (Arg5=2) then
          PutCellAttr((Arg10 + 1), Val14, (ReadCellAttr((Arg10 + 1), Val14) and 135));
      end;
    end;
    for Num11 := (Arg8 + 1) to (Arg10 + 1) do
    begin
      if (Arg5=1) then
        PutCellAttr(Val14, (Arg11 + 1), 8)
      else
      begin
        if (Arg5=2) then
          PutCellAttr(Val14, (Arg11 + 1), (ReadCellAttr(Val14, (Arg11 + 1)) and 135));
      end;
    end;
  end;
  ColourRect((Arg8 + 1), (Arg9 + 1), (Arg10 - 1), (Arg11 - 1), Arg6);
  MainFlag18Value := Arg6;
  if (Arg4=0) then
  begin
    SetWindow(Arg8, Arg9, Arg10, Arg11);
    UtilFlag14Value := (Arg8 - 1);
    UtilNum6Value := (Arg9 - 1);
  end
  else
  begin
    if ((Arg4=6) or (Arg4=7)) then
    begin
      SetWindow(Arg8, (Arg9 + 1), Arg10, (Arg11 - 1));
      UtilFlag14Value := (Arg8 - 1);
      UtilNum6Value := Arg9;
    end
    else
    begin
      SetWindow((Arg8 + 1), (Arg9 + 1), (Arg10 - 1), (Arg11 - 1));
      UtilFlag14Value := Arg8;
      UtilNum6Value := Arg9;
    end;
  end;
  MoveCursor(1, 1);
  SetCursorPos(WindFlag12Buffer[MainFlag6Value].f, WindFlag13Buffer[MainFlag6Value].f);
  UINum16Value := 1;
end;
{ Put back the screen under the top window. }
procedure CloseWindow;
var Idx9: integer;
  Num14: word absolute Idx9;
begin
  if (MainFlag6Value<>0) then
  begin
    RunMouseDrv2;
    if (DialFlag13Value<>0) then
    begin
      Idx9 := 1400;
      while (Num14>800) do
      begin
        StartTone(Idx9);
        dec(Idx9, (random(10) + 10));
        WaitMillis(1);
      end;
      StopTone;
      Idx9 := 800;
      while (Num14<1400) do
      begin
        StartTone(Idx9);
        inc(Idx9, (random(10) + 10));
        WaitMillis(1);
      end;
      StopTone;
    end;
    for Num14 := (WindFlag10Buffer[MainFlag6Value].f - 1) to (WindFlag11Buffer[MainFlag6Value].f - 1) do
      move(PDataView(WindBuf4Buffer[MainFlag6Value].f)^.Buf2[((((ModeFlag2Buffer[MainFlag6Value].f -
  ModeFlagBuffer[MainFlag6Value].f) + 1)*2) * (Idx9 - (
  WindFlag10Buffer[MainFlag6Value].f - 1)))], mem[VideoSegIndex: (((ModeFlagBuffer[MainFlag6Value].f - 1)*2) + ((
  ScreenColsValue * Idx9)*2))], (((ModeFlag2Buffer[MainFlag6Value].f -
  ModeFlagBuffer[MainFlag6Value].f) + 1)*2));
    freemem(WindBuf4Buffer[MainFlag6Value].f, ((((ModeFlag2Buffer[MainFlag6Value].f - ModeFlagBuffer[MainFlag6Value].f) +
  1)*2) * ((WindFlag11Buffer[MainFlag6Value].f -
  WindFlag10Buffer[MainFlag6Value].f) + 1)));
    MainFlag18Value := UtilFlag13Buffer[MainFlag6Value].f;
    UtilFlag14Value := UtilFlag11Buffer[MainFlag6Value].f;
    UtilNum6Value := UtilFlag12Buffer[MainFlag6Value].f;
    StarFlag25Index := UtilNum5Buffer[MainFlag6Value].f;
    WindFlag21Index := UINum15Buffer[MainFlag6Value].f;
    UINum16Value := WindFlag14Buffer[MainFlag6Value].f;
    MoveCursor(WindFlag9Buffer[MainFlag6Value].f, StarFlag7Buffer[MainFlag6Value].f);
    SetCursorPos(WindFlag12Buffer[MainFlag6Value].f, WindFlag13Buffer[MainFlag6Value].f);
    RunMouseDrv3(WindFlag15Buffer[MainFlag6Value].f);
    dec(MainFlag6Value);
  end;
end;
{ Close windows. }
procedure CloseWindows;
begin
  while (MainFlag6Value>0) do
    CloseWindow;
end;
{ Window for Select color. }
function RunWindows6(Arg7: byte; Arg6: byte; Arg4: byte; Arg5: byte; Arg3: byte; var Arg): integer;
var Val19: byte;
  Val16: byte;
  Val20: byte;
  Val17: byte;
  Temp7: boolean absolute Val17;
begin
  if ((byte(Arg) and 128)=128) then
    Val17 := 1
  else
    Val17 := 0;
  byte(Arg) := (byte(Arg) and 127);
  OpenWindow(Arg7, Arg6, (Arg7 + 21), (Arg6 + 16), Arg4, Arg5, 3, 1, 30, ' Select color ');
  RunWindows4;
  MainFlag18Value := Arg5;
  WriteAt(1, 13, '   B-Toggle Blink   ');
  for Val16 := 0 to 7 do
  begin
    for Val19 := 0 to 15 do
    begin
      MainFlag18Value := ((Val16 * 16) + Val19);
      WriteAt((Val19 + 3), (Val16 + 4), 'þ');
    end;
  end;
  Val19 := (byte(Arg) mod 16);
  Val16 := (word(byte(Arg)) div 16);
  repeat
    MainFlag18Value := ((Val16 * 16) + Val19);
    WriteAt((Val19 + 3), (Val16 + 4), #15);
    if (Val17<>0) then
      MainFlag18Value := (((Val16 * 16) + Val19) or 128)
    else
      MainFlag18Value := ((Val16 * 16) + Val19);
    WriteAt(1, 2, '    Sample color    ');
    Val20 := MainFlag18Value;
    MainFlag18Value := Arg5;
    WriteAt(3, 14, GetStrUtil11(Val20)+','+HexOctet(Val20)+'h,'+NumberField(Val20, 3));
    WriteAt(3, 3, '                ');
    WriteAt((Val19 + 3), 3, #25);
    WriteAt(3, 12, '                ');
    WriteAt((Val19 + 3), 12, #24);
    for Val20 := 0 to 7 do
    begin
      WriteAt(2, (Val20 + 4), ' ');
      WriteAt(19, (Val20 + 4), ' ');
    end;
    WriteAt(2, (Val16 + 4), #26);
    WriteAt(19, (Val16 + 4), #27);
    MoveCursor((Val19 + 3), (Val16 + 4));
    LastKeyIndex := ReadKeyCode;
    MainFlag18Value := ((Val16 * 16) + Val19);
    WriteAt((Val19 + 3), (Val16 + 4), 'þ');
    case LastKeyIndex of
      328:
      begin
        if (Val16=0) then
          Val16 := 7
        else
          dec(Val16);
      end;
      336:
      begin
        if (Val16=7) then
          Val16 := 0
        else
          inc(Val16);
      end;
      333:
      begin
        if (Val19=15) then
          Val19 := 0
        else
          inc(Val19);
      end;
      331:
      begin
        if (Val19=0) then
          Val19 := 15
        else
          dec(Val19);
      end;
      66, 98:
        Temp7 := (Val17=0);
    end;
  until ((LastKeyIndex=13) or ((LastKeyIndex=27) or (LastKeyIndex=32)));
  if (LastKeyIndex<>27) then
  begin
    if (Val17<>0) then
      byte(Arg) := (((Val16 * 16) + Val19) or 128)
    else
      byte(Arg) := ((Val16 * 16) + Val19);
  end;
  RunWindows6 := LastKeyIndex;
  LastKeyIndex := 0;
  CloseWindow;
end;
{ Window for Ascii chart. }
function ShowWindows(Arg10: byte; Arg11: byte; Arg7: byte; Arg6: byte; Arg4: byte; Arg5: byte; var Arg2; Arg: byte):
  integer;
var Val19: byte;
  Val16: byte;
  Val20: byte;
begin
  if (Arg<>0) then
    OpenWindow(Arg10, Arg11, (Arg10 + 37), (Arg11 + 21), Arg6, Arg4, 3, 1, Arg5, ' Ascii chart ')
  else
    OpenWindow(Arg10, Arg11, (Arg10 + 38), (Arg11 + 21), Arg6, Arg4, 3, 1, Arg5, ' Select character ');
  RunWindows4;
  MainFlag18Value := Arg4;
  for Val16 := 0 to 15 do
  begin
    for Val19 := 0 to 15 do
      WriteAt(((Val19*2) + 4), (Val16 + 4), chr(((Val16 * 16) + Val19)));
  end;
  if (Arg<>0) then
  begin
    while (KeyReady=0) do
    begin
    end;
    LastKeyIndex := ReadKeyCode;
  end
  else
  begin
    MainFlag18Value := Arg4;
    WriteAt(3, 2, '   ASCII     HEX dd BIN ');
    MainFlag18Value := Arg6;
    Val19 := (byte(Arg2) mod 16);
    Val16 := (word(byte(Arg2)) div 16);
    repeat
      PutCellAttr(((Val19*2) + 4), (Val16 + 4), Arg7);
      WriteAt(4, 2, chr(((Val16 * 16) + Val19)));
      WriteAt(12, 2, NumberField(lo(((Val16 * 16) + Val19)), 3));
      WriteAt(20, 2, HexOctet(((Val16 * 16) + Val19)));
      WriteAt(27, 2, BinaryString(lo(((Val16 * 16) + Val19)), 8));
      WriteAt(3, 3, '                                ');
      WriteAt(((Val19*2) + 4), 3, #25);
      WriteAt(3, 20, '                                ');
      WriteAt(((Val19*2) + 4), 20, #24);
      for Val20 := 0 to 15 do
      begin
        WriteAt(2, (Val20 + 4), ' ');
        WriteAt(35, (Val20 + 4), ' ');
      end;
      WriteAt(2, (Val16 + 4), #26);
      WriteAt(35, (Val16 + 4), #27);
      MoveCursor(((Val19*2) + 4), (Val16 + 4));
      LastKeyIndex := ReadKeyCode;
      PutCellAttr(((Val19*2) + 4), (Val16 + 4), Arg4);
      case LastKeyIndex of
        328:
        begin
          if (Val16=0) then
            Val16 := 15
          else
            dec(Val16);
        end;
        336:
        begin
          if (Val16=15) then
            Val16 := 0
          else
            inc(Val16);
        end;
        333:
        begin
          if (Val19=15) then
            Val19 := 0
          else
            inc(Val19);
        end;
        331:
        begin
          if (Val19=0) then
            Val19 := 15
          else
            dec(Val19);
        end;
      end;
    until ((LastKeyIndex=13) or ((LastKeyIndex=27) or (LastKeyIndex=32)));
    if (LastKeyIndex<>27) then
      byte(Arg2) := ((Val16 * 16) + Val19);
    ShowWindows := LastKeyIndex;
    LastKeyIndex := 0;
  end;
  CloseWindow;
end;
{ Access the text display directly. }
procedure RunWindows7(Arg3: integer; Arg2: integer; Arg: integer);
assembler;
asm
    mov dx,ds
    mov cx,VideoSegWord
    mov ds,cx
    mov es,cx
    mov si,Arg3
    mov di,Arg2
    mov cx,Arg
    cld
    cmp si,di
    jae @1
    mov bx,cx
    shl bx,1
    dec bx
    dec bx
    add si,bx
    add di,bx
    std
@1: rep movsw
    mov ds,dx
end;
{ Dispatch the window state. }
procedure DispatchWindows(Arg7: byte; Arg6: byte; Arg4: byte; Arg5: byte; Arg3: byte; Arg2: byte; Arg: byte);
var Val10: byte;
begin
  if (Arg6>Arg5) then
    Arg6 := Arg5;
  if (Arg4>Arg3) then
    Arg4 := Arg3;
  if (Arg2=0) then
    ProcessWindows2(Arg6, Arg4, Arg5, Arg3, Arg, 32)
  else
  begin
    case Arg7 of
      1:
      begin
        if (Arg2>((Arg3 - Arg4) + 1)) then
          Arg2 := ((Arg3 - Arg4) + 1);
        if (InfoFlag171Value<>0) then
        begin
          for Val10 := (Arg4 + Arg2) to Arg3 do
            RunWindows7(CellOffset(Arg6, Val10), CellOffset(Arg6, (Val10 - Arg2)), ((Arg5 - Arg6) + 1));
        end
        else
        begin
          if (UINum16Value<>0) then
          begin
            inc(Arg6, UtilFlag14Value);
            inc(Arg4, UtilNum6Value);
            inc(Arg5, UtilFlag14Value);
            inc(Arg3, UtilNum6Value);
          end;
          asm
    mov ah,6
    mov al,byte ptr Arg2
    mov bh,byte ptr MainFlag18Value
    mov cl,byte ptr Arg6
    mov ch,byte ptr Arg4
    mov dl,byte ptr Arg5
    mov dh,byte ptr Arg3
    dec cl
    dec ch
    dec dl
    dec dh
    int 16
end;
          if (UINum16Value<>0) then
          begin
            dec(Arg6, UtilFlag14Value);
            dec(Arg4, UtilNum6Value);
            dec(Arg5, UtilFlag14Value);
            dec(Arg3, UtilNum6Value);
          end;
        end;
        ProcessWindows2(Arg6, ((Arg3 - Arg2) + 1), Arg5, Arg3, Arg, 32);
      end;
      2:
      begin
        if (Arg2>((Arg3 - Arg4) + 1)) then
          Arg2 := ((Arg3 - Arg4) + 1);
        if (InfoFlag171Value<>0) then
        begin
          for Val10 := (Arg3 - Arg2) downto Arg4 do
            RunWindows7(CellOffset(Arg6, Val10), CellOffset(Arg6, (Val10 + Arg2)), ((Arg5 - Arg6) + 1));
        end
        else
        begin
          if (UINum16Value<>0) then
          begin
            inc(Arg6, UtilFlag14Value);
            inc(Arg4, UtilNum6Value);
            inc(Arg5, UtilFlag14Value);
            inc(Arg3, UtilNum6Value);
          end;
          asm
    mov ah,7
    mov al,byte ptr Arg2
    mov bh,byte ptr MainFlag18Value
    mov cl,byte ptr Arg6
    mov ch,byte ptr Arg4
    mov dl,byte ptr Arg5
    mov dh,byte ptr Arg3
    dec cl
    dec ch
    dec dl
    dec dh
    int 16
end;
          if (UINum16Value<>0) then
          begin
            dec(Arg6, UtilFlag14Value);
            dec(Arg4, UtilNum6Value);
            dec(Arg5, UtilFlag14Value);
            dec(Arg3, UtilNum6Value);
          end;
        end;
        ProcessWindows2(Arg6, Arg4, Arg5, ((Arg4 + Arg2) - 1), Arg, 32);
      end;
      3:
      begin
        if (Arg2>((Arg5 - Arg6) + 1)) then
          Arg2 := ((Arg5 - Arg6) + 1);
        for Val10 := Arg4 to Arg3 do
          RunWindows7(CellOffset((Arg6 + Arg2), Val10), CellOffset(Arg6, Val10), ((Arg5 - (Arg6 + Arg2)) + 1));
        ProcessWindows2(((Arg5 - Arg2) + 1), Arg4, Arg5, Arg3, Arg, 32);
      end;
      4:
      begin
        if (Arg2>((Arg5 - Arg6) + 1)) then
          Arg2 := ((Arg5 - Arg6) + 1);
        for Val10 := Arg4 to Arg3 do
          RunWindows7(CellOffset(Arg6, Val10), CellOffset((Arg6 + Arg2), Val10), ((Arg5 - (Arg6 + Arg2)) + 1));
        ProcessWindows2(Arg6, Arg4, ((Arg6 + Arg2) - 1), Arg3, Arg, 32);
      end;
    end;
  end;
end;
{ Call the Video BIOS. }
procedure WindowsCallDos3;
var Temp3: TVariantFieldRec4;
begin
  DialFlag12Value := 4;
  Temp3.Idx := 7168;
  Temp3.Num7 := 65535;
  intr(16, Registers(Temp3.Temp));
  if (Temp3.Val6<>28) then
  begin
    DialFlag12Value := 3;
    Temp3.Idx := 4608;
    Temp3.Val7 := 50;
    intr(16, Registers(Temp3.Temp));
    if (Temp3.Val6=18) then exit;
    Temp3.Idx := 4609;
    Temp3.Val7 := 50;
    intr(16, Registers(Temp3.Temp));
    DialFlag12Value := 2;
    Temp3.Idx := 4608;
    Temp3.Total2 := (-240);
    intr(16, Registers(Temp3.Temp));
    if ((word(Temp3.Idx2)<>65535) and (Temp3.Val3<=1)) then
    begin
      if ((Temp3.Val3=0) and (WindFlag17Value<>7)) then
        exit
      else
      begin
        if (not ((Temp3.Val3<>1) or (WindFlag17Value<>7))) then exit;
      end;
    end;
    DialFlag12Value := 1;
    if (WindFlag17Value<>7) then exit;
    DialFlag12Value := 0;
  end;
end;
{ Allow for the width of the current screen. }
procedure SetWindows2(Arg: integer);
begin
  if (word(Arg)=65535) then
    WindowsCallDos3
  else
  begin
    if (Arg=0) then
      VideoSegWord := 45056
    else
      VideoSegWord := 47104;
    StarFlag8Flag := (word(VideoSegIndex)=47104);
  end;
  WindowsCallDos;
  StarFlag12Value := ScreenRowsValue;
  StarFlag13Value := ScreenColsValue;
  if (DialFlag12Value=1) then
    SetuFlag32Value := 1
  else
    SetuFlag32Value := 0;
end;
{ Initialise the work area. }
procedure WindowsCallDos4;
var Idx9: integer;
  Buf8: array[1..2] of byte;
  Val16: byte absolute Buf8;
  Temp8: TVariantFieldRec5;
begin
  fillchar(Temp8.Temp2, 20, 0);
  Temp8.Idx3 := 17420;
  Temp8.Val2 := 3;
  Temp8.Val6 := 106;
  Temp8.Num9 := sseg;
  Temp8.Num8 := ofs(Val16);
  intr(33, Registers(Temp8.Temp2));
  if ((Temp8.Idx4 and 1)=0) then
    UINum6Index := Idx9;
end;
{ Dispatch the window state. }
procedure DispatchWindows2(Arg: integer);
var Val10: byte;
begin
  case Arg of
    865:
    begin
      for Val10 := 0 to 7 do
        WindFlagBuffer[Val10] := PString(@Frames437Buffer[Val10].f)^;
      ConfFlag3Value := 209;
      ConfFlag4Value := 207;
      ConfFlag5Value := 198;
      ConfFlag6Value := 181;
      UIFlag10Value := 198;
      UIFlag11Value := 181;
      XferFlag6Value := 221;
      XferFlag7Value := 222;
      FidoFlag6Value := 205;
      PhonFlag6Value := 212;
      PhonNum2Value := 190;
    end;
  else
    for Val10 := 0 to 7 do
      WindFlagBuffer[Val10] := PString(@Frames850Buffer[Val10].f)^;
    ConfFlag3Value := 194;
    ConfFlag4Value := 193;
    ConfFlag5Value := 195;
    ConfFlag6Value := 180;
    UIFlag10Value := 204;
    UIFlag11Value := 185;
    XferFlag6Value := 219;
    XferFlag7Value := 219;
    FidoFlag6Value := 196;
    PhonFlag6Value := 192;
    PhonNum2Value := 217;
  end;
end;
{ Access the text display directly. }
procedure WindowsCallDos5;
var Temp9: TByteArray20;
  Idx12: integer absolute Temp9;
  Val21: byte absolute Temp9;
begin
  WindowsCallDos4;
  if ((UINum6Index<>865) and ((UINum6Index<>437) and (UINum6Index<>0))) then
    DispatchWindows2(850)
  else
    DispatchWindows2(865);
  StarFlag9Value := 0;
  StarFlag10Value := 0;
  MainFlag6Value := 0;
  fillchar(WindFlag9Value, 726, 0);
  ModeFlagBuffer[MainFlag6Value].f := 1;
  WindFlag10Buffer[MainFlag6Value].f := 1;
  ModeFlag2Buffer[MainFlag6Value].f := (WindFlag21Value + 1);
  WindFlag11Buffer[MainFlag6Value].f := (WindFlag22Value + 1);
  UtilNum5Buffer[MainFlag6Value].f := StarFlag25Index;
  UINum15Buffer[MainFlag6Value].f := WindFlag21Index;
  WindFlag9Buffer[MainFlag6Value].f := CursorCol;
  StarFlag7Buffer[MainFlag6Value].f := CursorRow;
  UIFlag28Value := MainFlag18Value;
  Idx12 := 3840;
  intr(16, Registers(Temp9));
  if (Val21=7) then
    VideoSegIndex := Idx5
  else
    VideoSegIndex := Idx6;
  WindFlag17Value := Val21;
  StarFlag8Flag := (VideoSegIndex=Idx6);
  WindowsCallDos2(StarFlag11Value, StarBuf4Value);
  UINum16Value := 0;
  DialFlag13Value := 0;
  WindFlag16Value := 1;
  UtilFlag14Value := 0;
  UtilNum6Value := 0;
  WindNumIndex := 1;
  DialFlag14Value := 0;
  SetuFlag5Value := 7;
  SetuFlag6Value := 3;
  SetuFlag7Value := 14;
  SetuFlag8Value := 11;
  SetuFlag9Value := 30;
  SetuNum3Value := 113;
end;
begin
  WindowsCallDos5;
end.
