{ File and resource handling. }
{$G+,A+}
unit Clos;
interface
uses TTypes, TermVars, Dos, TermCnst, AsynPro9, ApFax, AsynPr11, StriHelp;
type
  PByte = ^Byte;
  TView = record case Byte of 0: (Filler: array[1..128] of Byte; FieldData: TStr79);
    1: (Filler2: array[1..302] of Byte; FieldWord: Word);
    2: (Filler3: array[1..304] of Byte; FieldValue: Byte);
    3: (Filler4: array[1..304] of Byte; FieldPtr: Pointer);
    4: (Filler5: array[1..308] of Byte; FieldValue2: Byte);
    5: (Filler6: array[1..308] of Byte; FieldPtr2: Pointer);
    6: (Filler7: array[1..312] of Byte; FieldPtr3: Pointer);
    7: (Filler8: array[1..316] of Byte; FieldPtr4: Pointer);
    8: (Filler9: array[1..320] of Byte; FieldPtr5: Pointer);
    9: (Filler10: array[1..324] of Byte; FieldValue3: Byte);
    10: (Filler11: array[1..324] of Byte; FieldPtr6: Pointer) end;
  PFields = ^TView;
  TView2 = record case Byte of 0: (Filler: array[1..304] of Byte; FieldValue: Byte);
    1: (Filler2: array[1..308] of Byte; FieldValue2: Byte);
    2: (Filler3: array[1..324] of Byte; FieldValue3: Byte) end;
  PFields2 = ^TView2;
  TView3 = record case Byte of 0: (Filler: array[1..302] of Byte; FieldWord: Word) end;
  PFields3 = ^TView3;
  TFields = record x: array[1..302] of Byte; v: Word end;
  PFields4 = ^TFields;
  TFields2 = record x: array[1..312] of Byte; v: Longint end;
  PFields5 = ^TFields2;
  TFields3 = record x: array[1..316] of Byte; v: Longint end;
  PFields6 = ^TFields3;
  TFields4 = record x: array[1..320] of Byte; v: Longint end;
  PFields7 = ^TFields4;
  TView4 = record case Byte of 0: (Filler: array[1..316] of Byte; FieldCount: Longint);
    1: (Filler2: array[1..316] of Byte; FieldData2: TCallBack29) end;
  PFields8 = ^TView4;
  TView5 = record case Byte of 0: (Filler: array[1..312] of Byte; FieldCount2: Longint);
    1: (Filler2: array[1..312] of Byte; FieldData3: TCallBack30) end;
  PFields9 = ^TView5;
  TView6 = record case Byte of 0: (Filler: array[1..320] of Byte; FieldCount3: Longint);
    1: (Filler2: array[1..320] of Byte; FieldData4: TCallBack31) end;
  PFields10 = ^TView6;
  TView7 = record case Byte of 0: (FieldValue4: Byte);
    1: (FieldData5: TFile);
    2: (Filler3: array[1..128] of Byte; FieldText: String);
    3: (Filler4: array[1..208] of Byte; FieldWord2: Word) end;
  PFields11 = ^TView7;
  TView8 = record case Byte of 0: (FieldData5: TFile);
    1: (Filler2: array[1..208] of Byte; FieldWord2: Word);
    2: (Filler3: array[1..308] of Byte; FieldPtr2: Pointer) end;
  PFields12 = ^TView8;
  TView9 = record case Byte of 0: (FieldData5: TFile);
    1: (Filler2: array[1..208] of Byte; FieldWord2: Word) end;
  PFields13 = ^TView9;
  TItems = array[0..64999] of Byte;
  PFields14 = ^TItems;
  TView10 = record case Byte of 0: (Filler: array[1..208] of Byte; FieldWord2: Word);
    1: (Filler2: array[1..308] of Byte; FieldPtr2: Pointer) end;
  PFields15 = ^TView10;
  TFields5 = record x: array[1..1] of Byte; v: Byte end;
  TView11 = record case Byte of 0: (Filler: array[1..214] of Byte; FieldWord3: Word);
    1: (Filler2: array[1..220] of Byte; FieldText2: String) end;
  PFields16 = ^TView11;
  TView12 = record case Byte of 0: (Filler: array[1..210] of Byte; FieldWord4: Word);
    1: (Filler2: array[1..214] of Byte; FieldWord3: Word);
    2: (Filler3: array[1..304] of Byte; FieldPtr: Pointer);
    3: (Filler4: array[1..330] of Byte; FieldValue5: Byte);
    4: (Filler5: array[1..331] of Byte; FieldValue6: Byte) end;
  PFields17 = ^TView12;
  TView13 = record case Byte of 0: (Filler: array[1..304] of Byte; FieldPtr: Pointer);
    1: (Filler2: array[1..330] of Byte; FieldValue5: Byte) end;
  PFields18 = ^TView13;
  TItems2 = array[0..1] of Byte;
  TItems3 = array[0..32499] of TItems2;
  TFields6 = record x: array[1..4] of Byte; v: Word end;
  TView14 = record case Byte of 0: (Filler: array[1..210] of Byte; FieldWord4: Word);
    1: (Filler2: array[1..304] of Byte; FieldPtr: Pointer);
    2: (Filler3: array[1..330] of Byte; FieldValue5: Byte);
    3: (Filler4: array[1..331] of Byte; FieldValue6: Byte) end;
  PFields19 = ^TView14;
  TItem = record v: Byte; x: array[1..2] of Byte end;
  TItems4 = array[0..21665] of TItem;
  PFields20 = ^TItems4;
  TView15 = record case Byte of 0: (Filler: array[1..210] of Byte; FieldWord4: Word);
    1: (Filler2: array[1..214] of Byte; FieldWord3: Word);
    2: (Filler3: array[1..218] of Byte; FieldWord5: Word);
    3: (Filler4: array[1..304] of Byte; FieldPtr: Pointer);
    4: (Filler5: array[1..330] of Byte; FieldValue5: Byte) end;
  PFields21 = ^TView15;
  TFields7 = record x: array[1..218] of Byte; v: Word end;
  PFields22 = ^TFields7;
  TFields8 = record x: array[1..324] of Byte; v: Pointer end;
  PFields23 = ^TFields8;
  TFields9 = record x: array[1..218] of Byte; v: Byte end;
  PFields24 = ^TFields9;
  TView16 = record case Byte of 0: (Filler: array[1..218] of Byte; FieldWord5: Word);
    1: (Filler2: array[1..304] of Byte; FieldPtr: Pointer);
    2: (Filler3: array[1..330] of Byte; FieldValue5: Byte) end;
  PFields25 = ^TView16;
  TView17 = record case Byte of 0: (Filler: array[1..210] of Byte; FieldWord4: Word) end;
  PFields26 = ^TView17;
  TView18 = record case Byte of 0: (Filler: array[1..210] of Byte; FieldWord4: Word);
    1: (Filler2: array[1..300] of Byte; FieldWord6: Word);
    2: (Filler3: array[1..328] of Byte; FieldIndex: Integer);
    3: (Filler4: array[1..328] of Byte; FieldWord7: Word) end;
  PFields27 = ^TView18;
  TView19 = record case Byte of 0: (Filler: array[1..210] of Byte; FieldWord4: Word);
    1: (Filler2: array[1..214] of Byte; FieldWord3: Word);
    2: (Filler3: array[1..218] of Byte; FieldWord5: Word);
    3: (Filler4: array[1..304] of Byte; FieldPtr: Pointer);
    4: (Filler5: array[1..328] of Byte; FieldWord7: Word) end;
  PFields28 = ^TView19;
  TView20 = record case Byte of 0: (Filler: array[1..210] of Byte; FieldWord4: Word);
    1: (Filler2: array[1..212] of Byte; FieldWord8: Word);
    2: (Filler3: array[1..214] of Byte; FieldWord3: Word);
    3: (Filler4: array[1..216] of Byte; FieldWord9: Word);
    4: (Filler5: array[1..218] of Byte; FieldValue7: Byte);
    5: (Filler6: array[1..218] of Byte; FieldWord5: Word);
    6: (Filler7: array[1..304] of Byte; FieldPtr: Pointer);
    7: (Filler8: array[1..324] of Byte; FieldPtr6: Pointer);
    8: (Filler9: array[1..328] of Byte; FieldWord7: Word) end;
  PFields29 = ^TView20;
  TView21 = record case Byte of 0: (Filler: array[1..128] of Byte; FieldData: TStr79);
    1: (Filler2: array[1..212] of Byte; FieldWord8: Word);
    2: (Filler3: array[1..214] of Byte; FieldWord3: Word);
    3: (Filler4: array[1..220] of Byte; FieldData6: TStr79);
    4: (Filler5: array[1..300] of Byte; FieldWord6: Word) end;
  PFields30 = ^TView21;
  TFields10 = record x: array[1..216] of Byte; v: Word end;
  PFields31 = ^TFields10;
  TView22 = record case Byte of 0: (Filler: array[1..214] of Byte; FieldWord3: Word);
    1: (Filler2: array[1..216] of Byte; FieldWord9: Word) end;
  PFields32 = ^TView22;
var
  DosErrorb: Byte absolute DosError;
  ClosArea78Value: Byte absolute ClosArea78;
  ClosArea78Count: Longint absolute ClosArea78;
  ClosArea79Value: Byte absolute ClosArea79;
  ClosArea80Value: Byte absolute ClosArea80;
  FaxModeBitsView: TItems3 absolute FaxModeBits;
procedure UpdateClos(var Arg; Arg2: Word);
procedure ClosUpdateClos(var Arg3; var Arg; Arg2: Word);
function GetClos(var Arg; Arg2: Word): Word;
procedure ClosUpdateClos2(var Arg; Arg2: Byte);
function ClosGetClos(Arg2: Longint): String;
procedure ClosUpdateClos3(var Arg4; Arg5: Word; var Arg6; var Arg2);
procedure ClosUpdateClos4(var Arg2);
procedure ClosUpdateClos5(var Arg2);
procedure ClosUpdateClos6(var Arg; Arg2: Word);
procedure ClosUpdateClos7(var Arg; Arg2: Word);
function ClosGetClos2(var Arg; Arg2: Word): Byte;
procedure ClosUpdateClos8(var Arg6; Arg2: Pointer);
procedure ClosUpdateClos9(var Arg6; Arg2: Pointer);
procedure ClosUpdateClos10(var Arg6; Arg2: Pointer);
function ClosGetClos3(Arg2: Word): Byte;
function ClosGetClos4(Arg: Word; Arg2: Word): Byte;
function ClosGetClos5(Arg: Word; Arg2: Word): Byte;
procedure ClosUpdateClos11(var Arg; Arg2: Byte);
procedure ClosUpdateClos12(var Arg; Arg2: Byte);
procedure ClosUpdateClos13(var Arg; Arg2: Byte);
procedure ClosUpdateClos14(var Arg; Arg2: Byte);
procedure SetClos;
procedure WriteClos;
procedure ClosCloseClose;
procedure ClosUpdateClos15(var Arg; Arg2: Word);
procedure ClosUpdateClos16(Arg2: String);
function ClosGetClos6: String;
procedure ClosUpdateClos17(var Arg6; Arg: Word; Arg2: Byte);
procedure ClearClos;
procedure ClosUpdateClos18;
procedure ClosUpdateClos19;
function ClosGetClos7(Arg7: Word; Arg4: Word; var Arg3; Arg6: Word; Arg2: TByteArray16): Byte;
procedure ClosUpdateClos20(var Arg6; Arg: Word; Arg2: Byte);
procedure ClosUpdateClos21;
procedure ClosUpdateClos22;
procedure ClosUpdateClos23;
function ClosGetClos8(Arg7: Word; Arg4: Word; var Arg3; Arg6: Word; Arg2: TByteArray16): Byte;
procedure ClosUpdateClos24(var Arg4; Arg5: Word; var Arg6; var Arg2);
procedure ClosUpdateClos25(var Arg4; Arg5: Word; var Arg6; var Arg2);
procedure ClosUpdateClos26(var Arg4; Arg5: Word; var Arg6; var Arg2);
procedure ClosUpdateClos27(var Arg; Arg2: Word);
procedure ClosUpdateClos28(Arg2: String);
function ClosGetClos9: String;
procedure ClosClearClos;
procedure ClosUpdateClos29;
procedure ClosUpdateClos30;
function ClosGetClos10(Arg7: Word; Arg4: Word; var Arg3; Arg6: Word; Arg2: TByteArray16): Byte;
procedure ClosClearClos2;
procedure ClosUpdateClos31;
procedure ClosUpdateClos32;
function ClosGetClos11(Arg7: Word; Arg4: Word; var Arg3; Arg6: Word; Arg2: TByteArray16): Byte;
procedure ClosUpdateClos33(Arg4: Longint; Arg5: Byte; Arg6: TStr79; Arg2: TStr79);
implementation

{$F+}
procedure UpdateClos(var Arg; Arg2: Word);
begin
  asm
    xor ax,ax
    les di,dword ptr Arg
    cld
    mov cx,word ptr Arg2
    shr cx,1
    rep stosw
    adc cx,cx
    rep stosb
  end;
end;

{$F+}
procedure ClosUpdateClos(var Arg3; var Arg; Arg2: Word);
begin
  asm
    push ds
    mov cx,word ptr Arg2
    lds si,dword ptr Arg3
    les di,dword ptr Arg
    cld
    shr cx,1
    rep movsw
    adc cx,cx
    rep movsb
    pop ds
  end;
end;

{$F+}
function GetClos(var Arg; Arg2: Word): Word; assembler;
asm
  mov cx,word ptr Arg2
  jcxz @@Temp
  les di,dword ptr Arg
  add di,cx
  dec di
  std
  xor al,al
  repe scasb
  cld
  jne @@Temp2
  mov cx,$FFFF
@@Temp2:
  inc cx
@@Temp:
  mov ax,cx
end;

{$F+}
procedure ClosUpdateClos2(var Arg; Arg2: Byte);
begin
  asm
    les di,dword ptr Arg
    mov bx,word ptr es:[di]
    mov ax,$4400
    int $21
    jb @@Temp3
    xor ax,ax
    test dl,$80
    je @@Temp3
    and dx,$AF
    or dl,$20
    cmp byte ptr Arg2,0
    jne @@Temp4
    and dl,$DF
  @@Temp4:
    mov ax,$4401
    int $21
    jb @@Temp3
    xor ax,ax
  @@Temp3:
    mov word ptr DosErrorb,ax
  end;
end;

{$F+}
function ClosGetClos(Arg2: Longint): String;
var
  TextBuf: String;
begin
  Str(Arg2, TextBuf);                                                 { Convert the number to text. }
  ClosGetClos := TextBuf;
end;

{$F+}
procedure ClosUpdateClos3(var Arg4; Arg5: Word; var Arg6; var Arg2);
begin
  asm
    push ds
    lds si,dword ptr Arg4
    mov ax,word ptr Arg5
    les di,dword ptr Arg6
    push di
    cld
    xor dx,dx
    mov cx,3
    div cx
    mov cx,ax
    cmp cx,$200
    jbe @@Temp5
    mov cx,$200
  @@Temp5:
    push cx
    lodsw
    xchg al,ah
    mov bx,ax
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl cx,1
    shl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    or cx,dx
    xchg cl,ch
    mov word ptr es:[di],cx
    inc di
    inc di
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl cx,1
    shl ax,1
    rcl cx,1
    shl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl dx,1
    shl bx,1
    rcl dx,1
    lodsb
    mov bl,al
    shl al,1
    rcl cx,1
    shl al,1
    rcl cx,1
    shl cx,1
    shl al,1
    rcl cx,1
    shl al,1
    rcl cx,1
    shl al,1
    rcl cx,1
    shl cx,1
    shl al,1
    rcl cx,1
    shl al,1
    rcl cx,1
    shl al,1
    rcl cx,1
    shl cx,1
    shl bl,1
    rcl dx,1
    shl bl,1
    rcl dx,1
    shl dx,1
    shl bl,1
    rcl dx,1
    shl bl,1
    rcl dx,1
    shl bl,1
    rcl dx,1
    shl dx,1
    shl bl,1
    rcl dx,1
    shl bl,1
    rcl dx,1
    shl bl,1
    rcl dx,1
    or cx,dx
    xchg cl,ch
    mov word ptr es:[di],cx
    inc di
    inc di
    pop cx
    dec cx
    jcxz @@Temp6
    jmp @@Temp5
  @@Temp6:
    pop bx
    sub di,bx
    mov bx,di
    les di,dword ptr Arg2
    mov word ptr es:[di],bx
    pop ds
  end;
end;

{$F+}
procedure ClosUpdateClos4(var Arg2);
begin
  UpdateAsynPro9(0);
  if GetAsynPr11(Byte(Arg2), 332) = 0 then
  begin
    UpdateAsynPro9(8);
  end
  else
  begin
    UpdateClos(PByte(Pointer(Arg2))^, 332);
    with PFields(Pointer(Arg2))^ do
    begin
      FieldData := 'PRN';
      FieldWord := ClosArea4;
      if GetAsynPr11(FieldValue2, 2048) <> 0 then
      begin
        UpdateClos(PByte(FieldPtr2)^, 2048);
        if GetAsynPr11(FieldValue, 9216) = 0 then
        begin
        end
        else
        begin
          UpdateClos(PByte(FieldPtr)^, 9216);
          if GetAsynPr11(FieldValue3, 2048) = 0 then
          begin
          end
          else
          begin
            UpdateClos(PByte(FieldPtr6)^, 2048);
            FieldPtr3 := nil;
            FieldPtr4 := nil;
            FieldPtr5 := nil;
            Exit;
          end;
        end;
      end;
    end;
    UpdateAsynPro9(8);
    with PFields2(Pointer(Arg2))^ do
    begin
      UpdateAsynPr11(FieldValue3, 2048);
      UpdateAsynPr11(FieldValue, 9216);
      UpdateAsynPr11(FieldValue2, 2048);
    end;
    UpdateAsynPr11(Byte(Arg2), 332);
  end;
end;

{$F+}
procedure ClosUpdateClos5(var Arg2);
begin
  with PFields2(Pointer(Arg2))^ do
  begin
    UpdateAsynPr11(FieldValue3, 2048);
    UpdateAsynPr11(FieldValue, 9216);
    UpdateAsynPr11(FieldValue2, 2048);
  end;
  UpdateAsynPr11(Byte(Arg2), 332);
end;

{$F+}
procedure ClosUpdateClos6(var Arg; Arg2: Word);
begin
  with PFields3(Pointer(Arg))^ do
  begin
    FieldWord := not ClosArea5 and Arg2 or FieldWord;
  end;
end;

{$F+}
procedure ClosUpdateClos7(var Arg; Arg2: Word);
begin
  with PFields3(Pointer(Arg))^ do
  begin
    FieldWord := not (not ClosArea5 and Arg2) and FieldWord;
  end;
end;

{$F+}
function ClosGetClos2(var Arg; Arg2: Word): Byte;
var
  Temp7: TByteArray5;
begin
  ClosGetClos2 := Ord(PFields4(Pointer(Arg))^.v and Arg2 = Arg2);
end;

{$F+}
procedure ClosUpdateClos8(var Arg6; Arg2: Pointer);
begin
  PFields5(Pointer(Arg6))^.v := Longint(Arg2);
end;

{$F+}
procedure ClosUpdateClos9(var Arg6; Arg2: Pointer);
begin
  PFields6(Pointer(Arg6))^.v := Longint(Arg2);
end;

{$F+}
procedure ClosUpdateClos10(var Arg6; Arg2: Pointer);
begin
  PFields7(Pointer(Arg6))^.v := Longint(Arg2);
end;

{$F+}
function ClosGetClos3(Arg2: Word): Byte;
var
  Idx: TByteArray1;
begin
  with PFields8(ClosArea78)^ do
  begin
    if FieldCount<>0 then
    begin
      ClosGetClos3 := FieldData2(Arg2);
    end
    else
    begin
      ClosGetClos3 := 0;
    end;
  end;
  UpdateAsynPro9(0);
end;

{$F+}
function ClosGetClos4(Arg: Word; Arg2: Word): Byte;
var
  Idx: TByteArray1;
  Total: Longint absolute Arg2;
begin
  with PFields9(ClosArea78)^ do
  begin
    if FieldCount2<>0 then
    begin
      ClosGetClos4 := FieldData3(Total);
    end
    else
    begin
      ClosGetClos4 := 0;
    end;
  end;
  UpdateAsynPro9(0);
end;

{$F+}
function ClosGetClos5(Arg: Word; Arg2: Word): Byte;
var
  Idx: TByteArray1;
  Total: Longint absolute Arg2;
begin
  with PFields10(ClosArea78)^ do
  begin
    if FieldCount3<>0 then
    begin
      ClosGetClos5 := FieldData4(Total);
    end
    else
    begin
      ClosGetClos5 := 0;
    end;
  end;
  UpdateAsynPro9(0);
end;

{$F+}
procedure ClosUpdateClos11(var Arg; Arg2: Byte);
begin
  if Arg2 <> 0 then
  begin
    ClosUpdateClos6(Byte(Arg), 1);
  end
  else
  begin
    ClosUpdateClos7(Byte(Arg), 1);
  end;
end;

{$F+}
procedure ClosUpdateClos12(var Arg; Arg2: Byte);
begin
  if Arg2 <> 0 then
  begin
    ClosUpdateClos6(Byte(Arg), 2);
  end
  else
  begin
    ClosUpdateClos7(Byte(Arg), 2);
  end;
end;

{$F+}
procedure ClosUpdateClos13(var Arg; Arg2: Byte);
begin
  if Arg2 <> 0 then
  begin
    ClosUpdateClos6(Byte(Arg), 4);
  end
  else
  begin
    ClosUpdateClos7(Byte(Arg), 4);
  end;
end;

{$F+}
procedure ClosUpdateClos14(var Arg; Arg2: Byte);
begin
  if Arg2 <> 0 then
  begin
    ClosUpdateClos6(Byte(Arg), 8);
  end
  else
  begin
    ClosUpdateClos7(Byte(Arg), 8);
  end;
end;

{$F+}
procedure SetClos;
begin
  with PFields11(ClosArea78)^ do
  begin
    Assign(FieldData5, FieldText);                                    { Associate the file with its DOS name. }
    Rewrite(FieldData5, 1);
    UpdateAsynPro9(IOResult);
    if AsynPro9GetAsynPro95 <> 0 then
    begin
      Exit;
    end;
    ClosUpdateClos2(FieldValue4, 1);
    FieldWord2 := 0;
  end;
end;

{$F+}
procedure WriteClos;
begin
  if AsynPro9GetAsynPro95 <> 0 then
  begin
    Exit;
  end;
  with PFields12(ClosArea78)^ do
  begin
    BlockWrite(FieldData5, PByte(FieldPtr2)^, FieldWord2);            { Write the buffered data. }
    UpdateAsynPro9(IOResult);
    if AsynPro9GetAsynPro95 <> 0 then
    begin
      Exit;
    end;
    FieldWord2 := 0;
    if ClosGetClos3(FieldWord2) <> 0 then
    begin
      UpdateAsynPro9(2926);
    end;
  end;
end;

{$F+}
procedure ClosCloseClose;
begin
  with PFields13(ClosArea78)^ do
  begin
    if FieldWord2 > 0 then
    begin
      WriteClos;
    end;
    Close(FieldData5);                                                { Release the file handle. }
  end;
  if IOResult <> 0 then
  begin
  end;
end;

{$F+}
procedure ClosUpdateClos15(var Arg; Arg2: Word);
var
  Idx: Word;
  Num: Word;
begin
  with PFields15(ClosArea78)^ do
  begin
    Num := 0;
    repeat
      if Arg2 > 2048 then
      begin
        Idx := 2048;
      end
      else
      begin
        Idx := Arg2;
      end;
      if FieldWord2 + Idx > 2048 then
      begin
        WriteClos;
      end;
      ClosUpdateClos(TItems(Arg)[Num], PFields14(FieldPtr2)^[FieldWord2], Idx);
      Inc(FieldWord2, Idx);
      Inc(Num, Idx);
      Dec(Arg2, Idx);
    until Arg2 = 0;
  end;
end;

{$F+}
procedure ClosUpdateClos16(Arg2: String);
var
  Temp8: TFields5 absolute Arg2;
  Value: Byte absolute Arg2;
begin
  ClosUpdateClos15(Temp8.v, Value);
end;

{$F+}
function ClosGetClos6: String;
var
  Temp9: TStr101;
  Temp10: TStr100 absolute Temp9;
begin
  with PFields16(ClosArea78)^ do
  begin
    Temp10 := 'Filename: '+StriHelpGetStriHelp12(StriHelpGetStriHelp5(FieldText2))+' Printed: '+ApFaxGetApFax27+'  '+
  ApFaxGetApFax26+
'                     Page '+ClosGetClos(FieldWord3);
  end;
  ClosGetClos6 := #13#10+Temp9;
end;

{$F+}
procedure ClosUpdateClos17(var Arg6; Arg: Word; Arg2: Byte);
var
  Value2: Byte;
  Idx: Byte;
begin
  if Arg > 1920 then
  begin
    Arg := 1920;
  end;
  Arg := GetClos(Byte(Arg6), Arg);
  if Arg > 0 then
  begin
    Value2 := Arg and 255;
    Idx := Arg shr 8;
    ClosUpdateClos16(#27'Z'+Chr(Value2)+Chr(Idx));
    ClosUpdateClos15(Byte(Arg6), Arg);
    UpdateClos(Byte(Arg6), 1920);
  end;
  ClosUpdateClos16(#27'J'+Chr(Arg2)+#13);
end;

{$F+}
procedure ClearClos;
begin
  with PFields17(ClosArea78)^ do
  begin
    if FieldValue5 < 7 then
    begin
      ClosUpdateClos17(PByte(FieldPtr)^, 1920, 24);
    end;
    ClosUpdateClos16(EpsonReset);
    Inc(FieldWord3);
    if ClosGetClos2(ClosArea78Value, 2) <> 0 then
    begin
      ClosUpdateClos16(ClosGetClos6);
      ClosUpdateClos16(#13#10);
      FillChar(PByte(FieldPtr)^, 1920, 128);                          { Initialise the work area. }
      ClosUpdateClos17(PByte(FieldPtr)^, 1920, 8);
    end;
    FieldValue5 := 7;
    FieldValue6 := 0;
    FieldWord4 := 0;
  end;
end;

{$F+}
procedure ClosUpdateClos18;
begin
  SetClos;
  ClearClos;
end;

{$F+}
procedure ClosUpdateClos19;
begin
  with PFields18(ClosArea78)^ do
  begin
    if FieldValue5 < 7 then
    begin
      ClosUpdateClos17(PByte(FieldPtr)^, 1920, 24);
    end;
  end;
  ClosUpdateClos16(FormFeed);
  ClosCloseClose;
end;

{$F+}
function ClosGetClos7(Arg7: Word; Arg4: Word; var Arg3; Arg6: Word; Arg2: TByteArray16): Byte;
var
  Value3: Byte;
  Dispatch4: TByteArray1;
  Temp11: Shortint absolute Value3;
  Temp12: TFields6 absolute Arg2;
begin
  UpdateAsynPro9(0);
  if Arg6 = 0 then
  begin
    ClosGetClos7 := 0;
  end
  else
  begin
    if Arg6 > 240 then
    begin
      Arg6 := 240;
    end;
    asm
      push ds
      les di,dword ptr ClosArea78Value
      mov ch,byte ptr es:[di+$14A]
      les di,dword ptr es:[di+$130]
      lds si,dword ptr Arg3
      mov dx,si
      add dx,word ptr Arg6
      jmp @@Temp13
    @@Temp14:
      mov ah,byte ptr [si]
    @@Temp15:
      mov al,ah
      shr al,cl
      and al,1
      xchg ch,cl
      shl al,cl
      xchg ch,cl
      or byte ptr es:[di],al
      inc di
      or cl,cl
      je @@Temp16
      dec cl
      jmp @@Temp15
    @@Temp16:
      inc si
    @@Temp13:
      mov cl,7
      cmp si,dx
      jb @@Temp14
      pop ds
    end;
    with PFields19(ClosArea78)^ do
    begin
      Value3 := ClosGetClos2(ClosArea78Value, 1);
      if FaxModeBitsView[Ord(Temp12.v and 1 <> 0)][Temp11] <= FieldValue6 then
      begin
        FieldValue6 := 0;
        if FieldValue5 = 0 then
        begin
          FieldValue5 := 7;
          ClosUpdateClos17(PByte(FieldPtr)^, 1920, 24);
          if AsynPro9GetAsynPro95 <> 0 then
          begin
            ClosGetClos7 := 1;
            Exit;
          end;
        end
        else
        begin
          Dec(FieldValue5);
        end;
      end
      else
      begin
        Inc(FieldValue6);
      end;
      Inc(FieldWord4);
      if ClosGetClos4(FieldWord4, Arg6) <> 0 then
      begin
        ClosGetClos7 := 1;
      end
      else
      begin
        ClosGetClos7 := 0;
      end;
    end;
  end;
end;

{$F+}
procedure ClosUpdateClos20(var Arg6; Arg: Word; Arg2: Byte);
var
  Value2: Byte;
  Idx: Byte;
  Num: Word;
begin
  Arg := GetClos(Byte(Arg6), Arg);
  Num := Arg mod 3;
  if Num <> 0 then
  begin
    Inc(Arg, 3 - Num);
  end;
  if Arg > 0 then
  begin
    Num := Arg div 3;
    Value2 := Num and 255;
    Idx := Num shr 8;
    ClosUpdateClos16(#27'*('+Chr(Value2)+Chr(Idx));
    ClosUpdateClos15(Byte(Arg6), Arg);
    UpdateClos(Byte(Arg6), 9216);
  end;
  ClosUpdateClos16(#27'J'+Chr(Arg2)+#13);
end;

{$F+}
procedure ClosUpdateClos21;
var
  Idx: Integer;
  Num2: Word absolute Idx;
begin
  with PFields21(ClosArea78)^ do
  begin
    if FieldValue5 < 23 then
    begin
      ClosUpdateClos20(PByte(FieldPtr)^, 9216, 24);
    end;
    ClosUpdateClos16(EpsonReset);
    Inc(FieldWord3);
    if ClosGetClos2(ClosArea78Value, 2) <> 0 then
    begin
      ClosUpdateClos16(ClosGetClos6);
      ClosUpdateClos16(#13#10);
      UpdateClos(PByte(FieldPtr)^, 9216);
      for Idx := 0 to 3071 do
      begin
        PFields20(FieldPtr)^[Num2].v := 128;
      end;
      ClosUpdateClos20(PByte(FieldPtr)^, 9216, 8);
    end;
    FieldValue5 := 23;
    FieldWord4 := 0;
    FieldWord5 := 0;
  end;
end;

{$F+}
procedure ClosUpdateClos22;
begin
  SetClos;
  ClosUpdateClos21;
end;

{$F+}
procedure ClosUpdateClos23;
begin
  with PFields18(ClosArea78)^ do
  begin
    if FieldValue5 < 23 then
    begin
      ClosUpdateClos20(PByte(FieldPtr)^, 9216, 24);
    end;
  end;
  ClosUpdateClos16(FormFeed);
  ClosCloseClose;
end;

{$F+}
function ClosGetClos8(Arg7: Word; Arg4: Word; var Arg3; Arg6: Word; Arg2: TByteArray16): Byte;
var
  Dispatch4: Word;
  Num3: Word;
  Dispatch5: Word;
  Value4: Byte;
  Num4: Byte;
  Temp17: Boolean absolute Num4;
  Value5: Byte absolute Dispatch4;
  Temp12: TFields6 absolute Arg2;
begin
  UpdateAsynPro9(0);
  if Arg6 = 0 then
  begin
    ClosGetClos8 := 0;
  end
  else
  begin
    Value4 := ClosGetClos2(ClosArea78Value, 1);
    Temp17 := Temp12.v and 1 <> 0;
    Inc(PFields22(ClosArea78)^.v);
    if (Value4 <> 0) and (Arg6 >= 3) then
    begin
      ClosUpdateClos3(Byte(Arg3), Arg6, PByte(PFields23(ClosArea78)^.v)^, Value5);
    end
    else
    begin
      ClosUpdateClos(Byte(Arg3), PByte(PFields23(ClosArea78)^.v)^, Arg6);
      Dispatch4 := Arg6;
    end;
    if (Value4 <> 0) and (Num4 = 0) and Odd(PFields24(ClosArea78)^.v) then
    begin
      Num3 := 2;
    end
    else
    begin
      Num3 := 1;
    end;
    if Dispatch4 > 384 then
    begin
      Dispatch4 := 384;
    end;
    for Dispatch5 := 1 to Num3 do
    begin
      asm
        push ds
        les di,dword ptr ClosArea78Value
        mov ch,byte ptr es:[di+$14A]
        lds si,dword ptr es:[di+$144]
        les di,dword ptr es:[di+$130]
        mov al,ch
        and ch,7
        neg al
        add al,$17
        xor ah,ah
        shr ax,1
        shr ax,1
        shr ax,1
        add di,ax
        mov dx,si
        add dx,word ptr Value5
        jmp @@Temp18
      @@Temp19:
        mov ah,byte ptr [si]
      @@Temp20:
        mov al,ah
        shr al,cl
        and al,1
        xchg ch,cl
        shl al,cl
        xchg ch,cl
        or byte ptr es:[di],al
        add di,3
        or cl,cl
        je @@Temp21
        dec cl
        jmp @@Temp20
      @@Temp21:
        inc si
      @@Temp18:
        mov cl,7
        cmp si,dx
        jb @@Temp19
        pop ds
      end;
      with PFields25(ClosArea78)^ do
      begin
        if (Num4 <> 0) and (FieldWord5 and 3 = 0) then
        begin
        end
        else if FieldValue5 = 0 then
        begin
          FieldValue5 := 23;
          ClosUpdateClos20(PByte(FieldPtr)^, 9216, 24);
          if AsynPro9GetAsynPro95 <> 0 then
          begin
            ClosGetClos8 := 1;
            Exit;
          end;
        end
        else
        begin
          Dec(FieldValue5);
        end;
      end;
    end;
    with PFields26(ClosArea78)^ do
    begin
      Inc(FieldWord4);
      if ClosGetClos4(FieldWord4, Arg6) <> 0 then
      begin
        ClosGetClos8 := 1;
      end
      else
      begin
        ClosGetClos8 := 0;
      end;
    end;
  end;
end;

{$F+}
procedure ClosUpdateClos24(var Arg4; Arg5: Word; var Arg6; var Arg2);
begin
  asm
    push ds
    mov ax,word ptr Arg5
    or ax,ax
    jne @@Temp22
    xor di,di
    jmp @@Temp23
  @@Temp22:
    les di,dword ptr Arg6
    mov dx,di
    mov bx,di
    mov byte ptr es:[bx],0
    lds si,dword ptr Arg4
    cmp ax,1
    ja @@Temp24
    mov al,byte ptr [si]
    mov byte ptr es:[bx+1],al
    mov di,2
    jmp @@Temp23
  @@Temp24:
    cld
    mov cx,si
    add cx,ax
    mov ax,word ptr [si]
    cmp ah,al
    je @@Temp25
    inc di
    mov byte ptr es:[di],al
    inc di
    inc si
  @@Temp25:
    dec si
  @@Temp26:
    inc si
    cmp si,cx
    jae @@Temp27
    mov ax,word ptr [si]
    cmp ah,al
    jne @@Temp28
    mov bx,di
    mov byte ptr es:[bx],0
    mov byte ptr es:[bx+1],al
  @@Temp29:
    inc si
    cmp si,cx
    jae @@Temp30
    cmp byte ptr [si],al
    jne @@Temp30
    cmp byte ptr es:[bx],$81
    je @@Temp30
    dec byte ptr es:[bx]
    jmp @@Temp29
  @@Temp30:
    dec si
    inc di
    inc di
    jmp @@Temp26
  @@Temp28:
    cmp byte ptr es:[bx],$7F
    jb @@Temp31
    mov bx,di
    mov byte ptr es:[bx],0
    inc di
    jmp @@Temp32
  @@Temp31:
    inc byte ptr es:[bx]
  @@Temp32:
    stosb
    jmp @@Temp26
  @@Temp27:
    pop ds
    sub di,dx
  @@Temp23:
    les si,dword ptr Arg2
    mov word ptr es:[si],di
  end;
end;

{$F+}
procedure ClosUpdateClos25(var Arg4; Arg5: Word; var Arg6; var Arg2); assembler;
asm
  push ds
  lds si,dword ptr Arg4
  les di,dword ptr Arg6
  mov cx,word ptr Arg5
  shr cx,1
  cmp cx,$800
  jbe @@Temp33
  mov cx,$800
@@Temp33:
  push cx
  cld
@@Temp34:
  lodsw
  xchg al,ah
  shr ax,1
  rcr bx,1
  shr ax,1
  rcr dx,1
  shr ax,1
  rcr bx,1
  shr ax,1
  rcr dx,1
  shr ax,1
  rcr bx,1
  shr ax,1
  rcr dx,1
  shr ax,1
  rcr bx,1
  shr ax,1
  rcr dx,1
  shr ax,1
  rcr bx,1
  shr ax,1
  rcr dx,1
  shr ax,1
  rcr bx,1
  shr ax,1
  rcr dx,1
  shr ax,1
  rcr bx,1
  shr ax,1
  rcr dx,1
  shr ax,1
  rcr bx,1
  shr ax,1
  rcr dx,1
  or bx,dx
  mov byte ptr es:[di],bh
  inc di
  loop @@Temp34
  pop cx
  les di,dword ptr Arg2
  mov word ptr es:[di],cx
  pop ds
end;

{$F+}
procedure ClosUpdateClos26(var Arg4; Arg5: Word; var Arg6; var Arg2); assembler;
asm
  push ds
  lds si,dword ptr Arg4
  les di,dword ptr Arg6
  push di
  cld
  mov ax,word ptr Arg5
  xor dx,dx
  mov cx,3
  div cx
  mov cx,ax
  cmp cx,$400
  jbe @@Temp35
  mov cx,$400
@@Temp35:
  or cx,cx
  jne @@Temp36
  jmp @@Temp37
@@Temp36:
  lodsb
  shl al,1
  rcl bx,1
  shl al,1
  rcl dl,1
  shl al,1
  rcl dh,1
  or dl,dh
  shr dl,1
  rcl bx,1
  shl al,1
  rcl bx,1
  shl al,1
  rcl dl,1
  shl al,1
  rcl dh,1
  or dl,dh
  shr dl,1
  rcl bx,1
  shl al,1
  rcl bx,1
  shl al,1
  rcl dl,1
  lodsb
  shl al,1
  rcl dh,1
  or dl,dh
  shr dl,1
  rcl bx,1
  shl al,1
  rcl bx,1
  shl al,1
  rcl dl,1
  shl al,1
  rcl dh,1
  or dl,dh
  shr dl,1
  rcl bx,1
  shl al,1
  rcl bx,1
  shl al,1
  rcl dl,1
  shl al,1
  rcl dh,1
  or dl,dh
  shr dl,1
  rcl bx,1
  shl al,1
  rcl bx,1
  lodsb
  shl al,1
  rcl dl,1
  shl al,1
  rcl dh,1
  or dl,dh
  shr dl,1
  rcl bx,1
  shl al,1
  rcl bx,1
  shl al,1
  rcl dl,1
  shl al,1
  rcl dh,1
  or dl,dh
  shr dl,1
  rcl bx,1
  shl al,1
  rcl bx,1
  shl al,1
  rcl dl,1
  shl al,1
  rcl dh,1
  or dl,dh
  shr dl,1
  rcl bx,1
  mov ax,bx
  xchg ah,al
  stosw
  dec cx
  jcxz @@Temp37
  jmp @@Temp36
@@Temp37:
  pop bx
  sub di,bx
  les si,dword ptr Arg2
  mov word ptr es:[si],di
  pop ds
end;

{$F+}
procedure ClosUpdateClos27(var Arg; Arg2: Word);
var
  Num3: TStr21;
  Dispatch5: Integer;
  Temp38: TFields5 absolute Num3;
  Value6: Byte absolute Num3;
begin
  with PFields27(ClosArea78)^ do
  begin
    if FieldWord7 > 0 then
    begin
      if (ClosGetClos2(ClosArea78Value, 8) <> 0) and (FieldWord7 > FieldWord6) then
      begin
        Dec(FieldWord4, FieldWord7 - FieldWord6);
        FieldWord7 := FieldWord6;
      end;
      if ClosGetClos2(ClosArea78Value, 4) <> 0 then
      begin
        Num3 := PclMove+ClosGetClos(FieldWord7)+PclRows;
        ClosUpdateClos15(Temp38.v, Value6);
      end
      else
      begin
        Num3 := PclData+'0'+PclWidth;
        for Dispatch5 := 1 to FieldIndex do
        begin
          ClosUpdateClos15(Temp38.v, Value6);
        end;
      end;
      FieldWord7 := 0;
    end;
  end;
  ClosUpdateClos15(Byte(Arg), Arg2);
end;

{$F+}
procedure ClosUpdateClos28(Arg2: String);
var
  Temp8: TFields5 absolute Arg2;
  Value: Byte absolute Arg2;
begin
  ClosUpdateClos27(Temp8.v, Value);
end;

{$F+}
function ClosGetClos9: String;
var
  Temp9: TStr101;
  Temp10: TStr100 absolute Temp9;
begin
  with PFields16(ClosArea78)^ do
  begin
    Temp10 := 'Filename: '+StriHelpGetStriHelp12(StriHelpGetStriHelp5(FieldText2))+' Printed: '+ApFaxGetApFax27+'  '+
  ApFaxGetApFax26+
'                     Page '+ClosGetClos(FieldWord3);
  end;
  if ClosGetClos2(ClosArea78Value, 4) = 0 then
  begin
    Temp10 := #13#10+Temp9;
  end;
  ClosGetClos9 := Temp9;
end;

{$F+}
procedure ClosClearClos;
begin
  with PFields28(ClosArea78)^ do
  begin
    FieldWord7 := 0;
    ClosUpdateClos28(PclReset);
    ClosUpdateClos28(PclMargin+PclLowRes);
    Inc(FieldWord3);
    if ClosGetClos2(ClosArea78Value, 2) <> 0 then
    begin
      ClosUpdateClos28(ClosGetClos9);
      ClosUpdateClos28(PclRasterOn);
      Inc(FieldWord7, 7);
    end
    else
    begin
      ClosUpdateClos28(PclRasterOn);
    end;
    if ClosGetClos2(ClosArea78Value, 4) <> 0 then
    begin
      ClosUpdateClos28(PclRunLength);
      if ClosGetClos2(ClosArea78Value, 2) <> 0 then
      begin
        ClosUpdateClos28(PclShortLine);
      end;
    end
    else if ClosGetClos2(ClosArea78Value, 2) <> 0 then
    begin
      FillChar(PByte(FieldPtr)^, 150, 255);                           { Initialise the work area. }
      ClosUpdateClos28(#27'*b150W');
      ClosUpdateClos27(PByte(FieldPtr)^, 150);
    end;
    FieldWord5 := 0;
    FieldWord4 := 0;
  end;
end;

{$F+}
procedure ClosUpdateClos29;
begin
  SetClos;
  ClosClearClos;
end;

{$F+}
procedure ClosUpdateClos30;
begin
  ClosUpdateClos28(PclRasterOff+PclReset);
  ClosCloseClose;
end;

{$F+}
function ClosGetClos10(Arg7: Word; Arg4: Word; var Arg3; Arg6: Word; Arg2: TByteArray16): Byte;
var
  Dispatch4: Word;
  Num3: Word;
  Dispatch5: Word;
  Temp39: TStr25;
  Total2: Longint;
  Value5: Byte absolute Dispatch4;
  Value7: Byte absolute Dispatch5;
  Temp12: TFields6 absolute Arg2;
begin
  UpdateAsynPro9(0);
  ClosGetClos10 := 0;
  while Arg6 < 3 do
  begin
    TItems(Arg3)[Arg6] := 0;
    Inc(Arg6);
  end;
  with PFields29(ClosArea78)^ do
  begin
    if FieldWord8 - 30 <= FieldWord4 then
    begin
      Total2 := Longint(FieldWord4) - FieldWord7;
      if (FieldWord8<=Total2) and (GetClos(Byte(Arg3), Arg6) > 0) then
      begin
        ClosClearClos;
        if ClosGetClos5(FieldWord3, FieldWord9) <> 0 then
        begin
          ClosGetClos10 := 1;
          Exit;
        end;
      end;
    end;
    Num3 := 0;
    Inc(FieldWord5);
    if Temp12.v and 1 <> 0 then
    begin
      if FieldWord5 and 3 = 0 then
      begin
        Exit;
      end;
    end
    else if Odd(FieldValue7) then
    begin
      Inc(Num3);
    end;
    if GetClos(Byte(Arg3), Arg6) = 0 then
    begin
      Inc(FieldWord7, Num3 + 1);
      Inc(FieldWord4, Num3 + 1);
    end
    else
    begin
      if ClosGetClos2(ClosArea78Value, 1) <> 0 then
      begin
        ClosUpdateClos26(Byte(Arg3), Arg6, PByte(FieldPtr6)^, Value5);
      end
      else
      begin
        ClosUpdateClos25(Byte(Arg3), Arg6, PByte(FieldPtr6)^, Value5);
      end;
      if ClosGetClos2(ClosArea78Value, 4) <> 0 then
      begin
        ClosUpdateClos24(PByte(FieldPtr6)^, Dispatch4, PByte(FieldPtr)^, Value7);
      end
      else
      begin
        ClosUpdateClos(PByte(FieldPtr6)^, PByte(FieldPtr)^, Dispatch4);
        Dispatch5 := Dispatch4;
      end;
      ClosUpdateClos28(PclData);
      Temp39 := ClosGetClos(Dispatch5)+PclWidth;
      ClosUpdateClos28(Temp39);
      ClosUpdateClos27(PByte(FieldPtr)^, Dispatch5);
      Inc(FieldWord4);
      if Num3 > 0 then
      begin
        if ClosGetClos2(ClosArea78Value, 4) <> 0 then
        begin
          ClosUpdateClos28(PclDelta);
          ClosUpdateClos28(PclSkip);
        end
        else
        begin
          ClosUpdateClos28(PclData);
          ClosUpdateClos28(Temp39);
          ClosUpdateClos27(PByte(FieldPtr)^, Dispatch5);
        end;
        Inc(FieldWord4);
        if ClosGetClos2(ClosArea78Value, 4) <> 0 then
        begin
          ClosUpdateClos28(PclRunLength);
        end;
      end;
      if AsynPro9GetAsynPro95 <> 0 then
      begin
        ClosGetClos10 := 1;
      end;
      if ClosGetClos4(FieldWord4, Arg6) <> 0 then
      begin
        ClosGetClos10 := 1;
      end;
    end;
  end;
end;

{$F+}
procedure ClosClearClos2;
begin
  with PFields28(ClosArea78)^ do
  begin
    FieldWord7 := 0;
    ClosUpdateClos28(PclReset);
    ClosUpdateClos28(PclMargin+PclHighRes);
    Inc(FieldWord3);
    if ClosGetClos2(ClosArea78Value, 2) <> 0 then
    begin
      ClosUpdateClos28(ClosGetClos9);
      ClosUpdateClos28(PclRasterOn);
      Inc(FieldWord7, 14);
    end
    else
    begin
      ClosUpdateClos28(PclRasterOn);
    end;
    if ClosGetClos2(ClosArea78Value, 4) <> 0 then
    begin
      ClosUpdateClos28(PclRunLength);
      if ClosGetClos2(ClosArea78Value, 2) <> 0 then
      begin
        ClosUpdateClos28(PclWideLine);
      end;
    end
    else if ClosGetClos2(ClosArea78Value, 2) <> 0 then
    begin
      FillChar(PByte(FieldPtr)^, 300, 255);                           { Initialise the work area. }
      ClosUpdateClos28(#27'*b300W');
      ClosUpdateClos27(PByte(FieldPtr)^, 300);
    end;
    FieldWord5 := 0;
    FieldWord4 := 0;
    FieldWord7 := 0;
  end;
end;

{$F+}
procedure ClosUpdateClos31;
begin
  SetClos;
  ClosClearClos2;
end;

{$F+}
procedure ClosUpdateClos32;
begin
  ClosUpdateClos30;
end;

{$F+}
function ClosGetClos11(Arg7: Word; Arg4: Word; var Arg3; Arg6: Word; Arg2: TByteArray16): Byte;
var
  Dispatch4: Word;
  Num3: Word;
  Dispatch5: Word;
  Num4: Word;
  Dispatch12: TStr25;
  Dispatch13: Longint;
  Value5: Byte absolute Dispatch4;
  Value8: Byte absolute Num4;
  Temp12: TFields6 absolute Arg2;
begin
  UpdateAsynPro9(0);
  ClosGetClos11 := 0;
  while Arg6 < 3 do
  begin
    TItems(Arg3)[Arg6] := 0;
    Inc(Arg6);
  end;
  with PFields29(ClosArea78)^ do
  begin
    if FieldWord8 - 60 <= FieldWord4 then
    begin
      Dispatch13 := Longint(FieldWord4) - FieldWord7;
      if (FieldWord8<=Dispatch13) and (GetClos(Byte(Arg3), Arg6) > 0) then
      begin
        ClosClearClos2;
        if ClosGetClos5(FieldWord3, FieldWord9) <> 0 then
        begin
          ClosGetClos11 := 1;
          Exit;
        end;
      end;
    end;
    Inc(FieldWord5);
    if Temp12.v and 1 <> 0 then
    begin
      if Odd(FieldValue7) then
      begin
        Dispatch5 := 0;
      end
      else
      begin
        Dispatch5 := 1;
      end;
    end
    else
    begin
      Dispatch5 := 2;
    end;
    if GetClos(Byte(Arg3), Arg6) = 0 then
    begin
      Inc(FieldWord7, Dispatch5 + 1);
      Inc(FieldWord4, Dispatch5 + 1);
    end
    else
    begin
      if ClosGetClos2(ClosArea78Value, 1) <> 0 then
      begin
        ClosUpdateClos3(Byte(Arg3), Arg6, PByte(FieldPtr6)^, Value5);
      end
      else
      begin
        ClosUpdateClos(Byte(Arg3), PByte(FieldPtr6)^, Arg6);
        Dispatch4 := Arg6;
      end;
      if ClosGetClos2(ClosArea78Value, 4) <> 0 then
      begin
        ClosUpdateClos24(PByte(FieldPtr6)^, Dispatch4, PByte(FieldPtr)^, Value8);
      end
      else
      begin
        ClosUpdateClos(PByte(FieldPtr6)^, PByte(FieldPtr)^, Dispatch4);
        Num4 := Dispatch4;
      end;
      ClosUpdateClos28(PclData);
      Dispatch12 := ClosGetClos(Num4)+PclWidth;
      ClosUpdateClos28(Dispatch12);
      ClosUpdateClos27(PByte(FieldPtr)^, Num4);
      Inc(FieldWord4);
      if Dispatch5 > 0 then
      begin
        if ClosGetClos2(ClosArea78Value, 4) <> 0 then
        begin
          ClosUpdateClos28(PclDelta);
          for Num3 := 1 to Dispatch5 do
          begin
            ClosUpdateClos28(PclSkip);
            Inc(FieldWord4);
          end;
        end
        else
        begin
          for Num3 := 1 to Dispatch5 do
          begin
            ClosUpdateClos28(PclData);
            ClosUpdateClos28(Dispatch12);
            ClosUpdateClos27(PByte(FieldPtr)^, Num4);
            Inc(FieldWord4);
          end;
        end;
        if ClosGetClos2(ClosArea78Value, 4) <> 0 then
        begin
          ClosUpdateClos28(PclRunLength);
        end;
      end;
      if AsynPro9GetAsynPro95 <> 0 then
      begin
        ClosGetClos11 := 1;
      end;
      if ClosGetClos4(FieldWord4, Arg6) <> 0 then
      begin
        ClosGetClos11 := 1;
      end;
    end;
  end;
end;

{$F+}
procedure ClosUpdateClos33(Arg4: Longint; Arg5: Byte; Arg6: TStr79; Arg2: TStr79);
var
  Num5: Word;
  Temp40: TByteArray32;
  Temp41: TByteArray32;
  Value9: Byte absolute Temp41;
  Num6: Word absolute Temp40;
begin
  ClosArea78Count := Arg4;
  ApFaxUpdateApFax75(ClosArea79Value);
  if AsynPro9GetAsynPro95 = 0 then
  begin
    ClosArea80Value := Arg5;
    with PFields30(ClosArea78)^ do
    begin
      FieldData := Arg6;
      FieldData6 := Arg2;
      FieldWord3 := 0;
      case ClosArea80Value of
        0, 1:
          begin
            FieldWord8 := 65535;
          end;
        2:
          begin
            FieldWord8 := 1567;
            if ClosGetClos2(ClosArea78Value, 4) = 0 then
            begin
              Dec(FieldWord8, 50);
            end;
            FieldWord6 := ClosArea6 shr 1;
          end;
        3:
          begin
            FieldWord8 := 3135;
            if ClosGetClos2(ClosArea78Value, 4) = 0 then
            begin
              Dec(FieldWord8, 100);
            end;
            FieldWord6 := ClosArea6;
          end;
      end;
    end;
    ApFaxSetReset10(ClosArea79, Arg2, Value9);
    if AsynPro9GetAsynPro95 = 0 then
    begin
      case ClosArea80Value of
        0:
          begin
            ApFaxUpdateApFax78(ClosArea79, @ClosGetClos7);
          end;
        1:
          begin
            ApFaxUpdateApFax78(ClosArea79, @ClosGetClos8);
          end;
        2:
          begin
            ApFaxUpdateApFax78(ClosArea79, @ClosGetClos10);
          end;
        3:
          begin
            ApFaxUpdateApFax78(ClosArea79, @ClosGetClos11);
          end;
      end;
      Num5 := 1;
      PFields31(ClosArea78)^.v := Num6;
      repeat
        case ClosArea80Value of
          0:
            begin
              ClosUpdateClos18;
            end;
          1:
            begin
              ClosUpdateClos22;
            end;
          2:
            begin
              ClosUpdateClos29;
            end;
          3:
            begin
              ClosUpdateClos31;
            end;
        end;
        if AsynPro9GetAsynPro95 = 0 then
        begin
          with PFields32(ClosArea78)^ do
          begin
            if ClosGetClos5(FieldWord3, FieldWord9) <> 0 then
            begin
              UpdateAsynPro9(2926);
            end;
          end;
          if AsynPro9GetAsynPro95 = 0 then
          begin
            RunApFax12(ClosArea79, Arg2, Num5);
          end;
          Inc(Num5);
          case ClosArea80Value of
            0:
              begin
                ClosUpdateClos19;
              end;
            1:
              begin
                ClosUpdateClos23;
              end;
            2:
              begin
                ClosUpdateClos30;
              end;
            3:
              begin
                ClosUpdateClos32;
              end;
          end;
        end;
      until (Num5 > PFields31(ClosArea78)^.v) or (AsynPro9GetAsynPro95 <> 0);
    end;
    ApFaxUpdateApFax76(ClosArea79Value);
  end;
end;

end.
