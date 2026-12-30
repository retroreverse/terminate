{ File and text file helpers. }
{$G+,A-}
unit FileText;
interface
uses TTypes, TermVars, Dos, TermCnst, StriHelp;
type
  TView = record case Byte of 0: (FieldWord: Word);
    1: (Filler: array[1..2] of Byte; FieldWord2: Word) end;
  TFields = record x: array[1..2] of Byte; v: Word end;
  PByte = ^Byte;
  TView2 = record case Byte of 0: (FieldWord: Word);
    1: (Filler: array[1..2] of Byte; FieldWord2: Word);
    2: (Filler2: array[1..4] of Byte; FieldPtr: Pointer);
    3: (Filler3: array[1..4] of Byte; FieldWord3: Word);
    4: (Filler4: array[1..6] of Byte; FieldWord4: Word) end;
  TFields2 = record x: array[1..4] of Byte; v: Longint end;
  TFields3 = record x: array[1..4] of Byte; v: Pointer end;
  TItems = array[0..64999] of Byte;
  PFields = ^TItems;
  TFields4 = record x: array[1..1] of Byte; v: Byte end;
  TView3 = record case Byte of 0: (FieldWord: Word);
    1: (Filler: array[1..2] of Byte; FieldWord2: Word);
    2: (Filler2: array[1..8] of Byte; FieldWord5: Word);
    3: (Filler3: array[1..10] of Byte; FieldWord6: Word) end;
  TFields5 = record x: array[1..2] of Byte; v: Byte end;
var
  FileArea106Word: Word absolute FileArea106;
  FileArea103View: TByteArray20 absolute FileArea103;
  FileArea108Value: Byte absolute FileArea108;
  FileArea107Word: Word absolute FileArea107;
  DosStatus: Word absolute DosError;                              { DOS result code }
procedure ClearFileText(var Arg);
function GetFileText(Arg: Byte): Word;
function FileTextGetFileText(Arg2: Word; Arg: Word): Byte;
procedure UpdateFileText(Arg3: Word; var Arg);
procedure FileTextUpdateFileText(var Arg);
procedure FileTextUpdateFileText2(Arg4: Word; Arg3: Word; var Arg);
procedure FileTextUpdateFileText3(var Arg);
procedure FileTextClearFileText(var Arg2; Arg: Word);
procedure FileTextUpdateFileText4(var Arg);
procedure FileTextUpdateFileText5(Arg: TByteArray8);
procedure FileTextClearFileText2(Arg3: TByteArray8; Arg: TByteArray8);
procedure FileTextUpdateFileText6(Arg3: Pointer; var Arg);
function FileTextGetFileText2(Arg: Pointer): Word;
function FileTextGetFileText3(Arg3: Pointer; var Arg): Word;
function FileTextClearFileText3(Arg5: TByteArray8; Arg3: String; Arg: String): Byte;
function FileTextGetFileText4(Arg3: TByteArray8; Arg: String): Byte;
function FileTextGetFileText5(var Arg3; Arg: Longint): Byte;
function FileTextGetFileText6(var Arg): Longint;
function FileTextGetFileText7(var Arg): Longint;
function FileTextGetFileText8(Arg: String): Byte;
function ChangeFileText(Arg: String): Byte;
function SetFileText(Arg5: String; Arg3: String; var Arg): Byte;
function FileTextGetFileText9(Arg: Byte): Byte;
procedure LinkFileText;
implementation
{$L FileText.OBJ}
{$F-} procedure FileTextUpdateFileText7; forward;

{$F+}
procedure ClearFileText(var Arg);
begin
  FillChar(Byte(Arg), 8, 0);                                          { Initialise the work area. }
end;

{$F+}
function GetFileText(Arg: Byte): Word;
var
  Num: Word;
  Num2: Word;
  Num3: Word;
  Value: Byte absolute Num3;
begin
  Num := 0;
  asm
    mov ah,$52
    int $21
    mov ax,word ptr es:[bx-2]
    mov word ptr Value,ax
  end;
  repeat
    Num2 := MemW[Num3: 1];
    if (MemW[Num2: 22] = Num2) and (Num3 + 1 = Num2) then
    begin
      if Arg <> 0 then
      begin
        GetFileText := Num2;
        Exit;
      end
      else
      begin
        Num := Num2;
      end;
    end;
    Inc(Num3, MemW[Num3: 3] + 1);
  until Mem[Num3: 0] = 90;
  GetFileText := Num;
end;

{$F+}
function FileTextGetFileText(Arg2: Word; Arg: Word): Byte;
begin
  FileTextGetFileText := Ord((Mem[Arg2: 0] = 77) and (MemW[Arg2: 1] = Arg));
end;

{$F+}
procedure UpdateFileText(Arg3: Word; var Arg);
var
  Temp: Word;
  Num: Word;
begin
  with TView(Arg) do
  begin
    ClearFileText(Byte(Arg));
    Temp := Arg3 - 1;
    if FileTextGetFileText(Temp, Arg3) = 0 then
    begin
      Exit;
    end;
    Num := MemW[Arg3: 44];
    if Num = 0 then
    begin
      Temp := MemW[Temp: 3] + Arg3;
      if FileTextGetFileText(Temp, Arg3) = 0 then
      begin
        Exit;
      end;
      Num := Temp + 1;
    end
    else
    begin
      Temp := Num - 1;
    end;
    FieldWord := Num;
    FieldWord2 := MemW[Temp: 3] shl 4;
  end;
end;

{$F+}
procedure FileTextUpdateFileText(var Arg);
begin
  UpdateFileText(GetFileText(1), Byte(Arg));
end;

{$F+}
procedure FileTextUpdateFileText2(Arg4: Word; Arg3: Word; var Arg);
begin
  if Arg3 = 0 then
  begin
    FileTextUpdateFileText(Byte(Arg));
  end
  else
  begin
    Word(Arg) := Arg3;
    TFields(Arg).v := MemW[Arg4: 3] shl 4;
  end;
end;

{$F+}
procedure FileTextUpdateFileText3(var Arg);
var
  Temp: Word;
  Num: Word;
begin
  ClearFileText(Byte(Arg));
  Temp := MemW[PrefixSeg: 44];
  Num := Temp - 1;
  if FileTextGetFileText(Num, PrefixSeg) <> 0 then
  begin
    FileTextUpdateFileText2(Num, Temp, Byte(Arg));
  end;
end;

{$F+}
procedure FileTextClearFileText(var Arg2; Arg: Word);
var
  Temp: Word;
begin
  with TView2(Arg2) do
  begin
    if Arg + 31>MaxAvail then                                         { Check the largest free heap block. }
    begin
      ClearFileText(Byte(Arg2));
    end
    else
    begin
      GetMem(FieldPtr, Arg + 31);
      FieldWord := FieldWord4 + 1;
      if FieldWord3 <> 0 then
      begin
        Inc(FieldWord);
      end;
      FieldWord2 := Arg;
      FillChar(PByte(FieldPtr)^, Arg + 31, 0);                        { Initialise the work area. }
      Temp := FieldWord - 1;
      Mem[Temp: 0] := 77;
      MemW[Temp: 1] := PrefixSeg;
      MemW[Temp: 3] := (Arg + 15) shr 4;
    end;
  end;
end;

{$F+}
procedure FileTextUpdateFileText4(var Arg);
var
  Num: TByteArray4;
begin
  if TFields2(Arg).v<>0 then
  begin
    FreeMem(TFields3(Arg).v, TFields(Arg).v + 31);                    { Return the work area to the heap. }
    ClearFileText(Byte(Arg));
  end;
end;

{$F+}
procedure FileTextUpdateFileText5(Arg: TByteArray8);
var
  Num4: Word absolute Arg;
begin
  if Num4 <> 0 then
  begin
    MemW[PrefixSeg: 44] := Num4;
  end;
end;

{$F+}
procedure FileTextClearFileText2(Arg3: TByteArray8; Arg: TByteArray8);
var
  Num5: Word;
  Addr: Pointer;
  Addr2: Pointer;
  Num6: Word absolute Arg3;
  Num4: Word absolute Arg;
  Temp2: TFields absolute Arg;
  Temp3: TFields absolute Arg3;
begin
  if (Num6 = 0) or (Num4 = 0) then
  begin
    Exit;
  end;
  if Temp3.v <= Temp2.v then
  begin
    Num5 := Temp3.v;
  end
  else
  begin
    Num5 := Temp2.v - 2;
  end;
  Addr := Ptr(Num6, 0);
  Addr2 := Ptr(Num4, 0);
  Move(PByte(Addr)^, PByte(Addr2)^, Num5);                            { Copy the data to the destination. }
  FillChar(PFields(Addr2)^[Num5], Temp2.v - Num5, 0);
end;

{$F+}
procedure FileTextUpdateFileText6(Arg3: Pointer; var Arg);
begin
  while PFields(Arg3)^[Word(Arg)] <> 0 do
  begin
    Inc(Word(Arg));
  end;
end;

{$F+}
function FileTextGetFileText2(Arg: Pointer): Word;
var
  Num: Word;
  Value2: Byte absolute Num;
begin
  Num := 0;
  if Longint(Arg)<>0 then
  begin
    while PFields(Arg)^[Num] <> 0 do
    begin
      FileTextUpdateFileText6(Arg, Value2);
      Inc(Num);
    end;
  end;
  FileTextGetFileText2 := Num;
end;

{$F+}
function FileTextGetFileText3(Arg3: Pointer; var Arg): Word;
var
  Num: Word;
  Num2: Word;
  Num3: Word;
  Value3: Byte;
  Temp4: Boolean absolute Value3;
  Value2: Byte absolute Num;
begin
  String(Arg) := StriHelpGetStriHelp12(String(Arg));
  if TItems(Arg)[Byte(Arg)] <> 61 then
  begin
    Inc(Byte(Arg));
    TItems(Arg)[Byte(Arg)] := 61;
  end;
  Num := 0;
  while PFields(Arg3)^[Num] <> 0 do
  begin
    Num3 := 1;
    Num2 := Num;
    repeat
      Temp4 := PFields(Arg3)^[Num] = TItems(Arg)[Num3];
      if Value3 <> 0 then
      begin
        Inc(Num);
        Inc(Num3);
      end;
    until (Value3 = 0) or (Byte(Arg) < Num3);
    if Value3 <> 0 then
    begin
      FileTextGetFileText3 := Num2;
      Exit;
    end;
    FileTextUpdateFileText6(Arg3, Value2);
    Inc(Num);
  end;
  FileTextGetFileText3 := 65535;
end;

{$F+}
function FileTextClearFileText3(Arg5: TByteArray8; Arg3: String; Arg: String): Byte;
var
  Addr3: Pointer;
  Num7: Word;
  Num8: Word;
  Num9: Word;
  Num10: Word;
  Num11: Word;
  Num12: Word;
  Value4: Byte absolute Num9;
  Num13: Word absolute Arg5;
  Value5: Byte absolute Arg3;
  Value6: Byte absolute Arg;
  Temp5: TFields absolute Arg5;
  Temp6: TFields4 absolute Arg3;
  Temp7: TFields4 absolute Arg;
begin
  FileTextClearFileText3 := 0;
  if (Num13 = 0) or (Value5 = 0) then
  begin
    Exit;
  end;
  Addr3 := Ptr(Num13, 0);
  Num8 := FileTextGetFileText3(Addr3, Value5);
  Num7 := FileTextGetFileText2(Addr3);
  Num11 := Value5 + Value6;
  if Num8 <> 65535 then
  begin
    Num9 := Value5 + Num8;
    FileTextUpdateFileText6(Addr3, Value4);
    Num10 := Num9 - Num8;
    Num12 := 0;
  end
  else
  begin
    Num10 := 0;
    Num12 := 1;
  end;
  if (Value6 = 0) or (Num7 + Num11 + Num12 < Temp5.v + Num10) then
  begin
    if Num10 <> 0 then
    begin
      { Copy the data to the destination. }
      Move(PFields(Addr3)^[Num9 + 1], PFields(Addr3)^[Num8], Num7 - Num9 - 1);
      Dec(Num7, Num10 + 1);
    end;
    if Value6 <> 0 then
    begin
      Move(Temp6.v, PFields(Addr3)^[Num7], Value5);
      Inc(Num7, Value5);
      Move(Temp7.v, PFields(Addr3)^[Num7], Value6);
      Inc(Num7, Value6);
    end;
    FillChar(PFields(Addr3)^[Num7], Temp5.v - Num7, 0);               { Initialise the work area. }
    FileTextClearFileText3 := 1;
  end;
end;

{$F+}
function FileTextGetFileText4(Arg3: TByteArray8; Arg: String): Byte;
var
  Num14: Word;
  Num15: Word;
  Addr4: Pointer;
  Value7: Byte absolute Num15;
  Num6: Word absolute Arg3;
  Temp3: TFields absolute Arg3;
  Value6: Byte absolute Arg;
  Temp7: TFields4 absolute Arg;
begin
  FileTextGetFileText4 := 0;
  if Num6 <> 0 then
  begin
    Addr4 := Ptr(Num6, 0);
    Num14 := FileTextGetFileText2(Addr4);
    if Value6 + Num14 + 4 <= Temp3.v then
    begin
      Inc(Num14);
      Num15 := 1;
      Move(Value7, PFields(Addr4)^[Num14], 2);                        { Copy the data to the destination. }
      Inc(Num14, 2);
      Arg := StriHelpGetStriHelp12(Arg);
      Move(Temp7.v, PFields(Addr4)^[Num14], Value6);
      Inc(Num14, Value6);
      PFields(Addr4)^[Num14] := 0;
      FileTextGetFileText4 := 1;
    end;
  end;
end;

{$F+}
function FileTextGetFileText5(var Arg3; Arg: Longint): Byte;
var
  Num16: Word;
  Num17: Word;
  Total: Longint absolute Num17;
  Temp2: TFields absolute Arg;
  Num4: Word absolute Arg;
begin
  with TView3(Arg3) do
  begin
    FileTextGetFileText5 := 0;
    if FieldWord2 <> 55217 then
    begin
      Exit;
    end;
    FileArea103 := 16897;
    FileArea104 := FieldWord;
    FileArea105 := 0;
    FileArea106Word := 0;
    MsDos(Registers(FileArea103View));
    if not Odd(FileArea108Value) then
    begin
      Num16 := FileArea106Word;
      Num17 := FileArea103;
      Dec(Total, FieldWord6);
      Total := Arg - Total;
      if (Total>=0) and (FieldWord6>Total) then
      begin
        FieldWord5 := Num17;
      end
      else
      begin
        FileArea103 := 16896;
        FileArea104 := FieldWord;
        FileArea105 := Temp2.v;
        FileArea106Word := Num4;
        MsDos(Registers(FileArea103View));
        if Odd(FileArea108Value) then
        begin
          Exit;
        end;
        FieldWord6 := 0;
        FieldWord5 := 0;
      end;
      FileTextGetFileText5 := 1;
    end;
  end;
end;

{$F+}
function FileTextGetFileText6(var Arg): Longint;
var
  Num2: Word;
  Num3: Word;
begin
  with TView(Arg) do
  begin
    if FieldWord2 = 55216 then
    begin
      FileTextGetFileText6 := -1;
    end
    else
    begin
      FileArea103 := 16897;
      FileArea104 := FieldWord;
      FileArea105 := 0;
      FileArea106Word := 0;
      MsDos(Registers(FileArea103View));
      if Odd(FileArea108Value) then
      begin
        FileTextGetFileText6 := -1;
      end
      else
      begin
        Num2 := FileArea106Word;
        Num3 := FileArea103;
        FileArea103 := 16898;
        FileArea104 := FieldWord;
        FileArea105 := 0;
        FileArea106Word := 0;
        MsDos(Registers(FileArea103View));
        if Odd(FileArea108Value) then
        begin
          FileTextGetFileText6 := -1;
        end
        else
        begin
          FileTextGetFileText6 := FileArea103 + Longint(FileArea106Word) shl 16;
          FileArea103 := 16896;
          FileArea104 := FieldWord;
          FileArea105 := Num2;
          FileArea106Word := Num3;
          MsDos(Registers(FileArea103View));
          if Odd(FileArea108Value) then
          begin
            FileTextGetFileText6 := -1;
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
function FileTextGetFileText7(var Arg): Longint;
var
  Num2: Word;
  Num3: Word;
  Total2: Longint absolute Num3;
begin
  with TView3(Arg) do
  begin
    if FieldWord2 = 55216 then
    begin
      FileTextGetFileText7 := -1;
    end
    else
    begin
      FileArea103 := 16897;
      FileArea104 := FieldWord;
      FileArea105 := 0;
      FileArea106Word := 0;
      MsDos(Registers(FileArea103View));
      if Odd(FileArea108Value) then
      begin
        FileTextGetFileText7 := -1;
      end
      else
      begin
        Num2 := FileArea106Word;
        Num3 := FileArea103;
        if FieldWord2 = 55218 then
        begin
          Inc(Total2, FieldWord5);
        end
        else if FieldWord6 <> 0 then
        begin
          Dec(Total2, FieldWord6 - FieldWord5);
        end;
        FileTextGetFileText7 := Total2;
      end;
    end;
  end;
end;

{$F+}
function FileTextGetFileText8(Arg: String): Byte;
var
  Value6: Byte absolute Arg;
  Temp8: TFields5 absolute Arg;
  Temp7: TFields4 absolute Arg;
  Temp9: TItems absolute Arg;
begin
  if Value6 = 0 then
  begin
    FileTextGetFileText8 := 0;
  end
  else if (Value6 > 3) and (Temp8.v = 58) and (FileTextGetFileText9(StriHelpGetStriHelp10(Temp7.v)) <> 0) then
  begin
    FileTextGetFileText8 := 0;
  end
  else
  begin
    Inc(Value6);
    Temp9[Value6] := 0;
    FileArea103 := 17152;
    FileArea107Word := SSeg;
    FileArea106Word := Ofs(Temp7.v);
    MsDos(Registers(FileArea103View));
    FileTextGetFileText8 := Ord(not Odd(FileArea108Value) and (FileArea105 and 24 = 0));
  end;
end;

{$F+}
function ChangeFileText(Arg: String): Byte;
var
  Num18: Word;
  Temp10: TStr79;
  Temp11: TStr79;
  Value8: Byte;
  Temp12: TFields4 absolute Temp10;
  Value6: Byte absolute Arg;
  Temp8: TFields5 absolute Arg;
  Temp7: TFields4 absolute Arg;
begin
  GetDir(0, Temp10);                                                  { Save the current directory. }
  if (Value6 >= 2) and (Temp8.v = 58) and (Temp7.v <> Temp12.v) then
  begin
    if FileTextGetFileText9(StriHelpGetStriHelp10(Temp7.v)) <> 0 then
    begin
      ChangeFileText := 0;
      Exit;
    end;
    Value8 := 1;
    ChDir(Chr(Temp7.v)+':');
    if IOResult <> 0 then                                             { Check the file operation. }
    begin
      ChDir(Temp10);
      ChangeFileText := 0;
      Exit;
    end;
    GetDir(0, Temp11);
  end
  else
  begin
    Value8 := 0;
  end;
  ChDir(Arg);                                                         { Change working directory. }
  ChangeFileText := Ord(IOResult = 0);
  if Value8 <> 0 then
  begin
    ChDir(Temp11);
    Num18 := IOResult;
  end;
  ChDir(Temp10);
  Num18 := IOResult;
end;

{$F+}
function SetFileText(Arg5: String; Arg3: String; var Arg): Byte;
var
  Temp13: TFile;
  Temp14: TFile;
  Num19: Word;
  Num20: Word;
  Num21: Word;
begin
  SetFileText := 0;
  Word(Arg) := 0;
  Assign(Temp13, Arg5);                                               { Associate the file with its DOS name. }
  Assign(Temp14, Arg3);
  GetFAttr(Temp13, Num19);
  if DosStatus <> 0 then
  begin
    Word(Arg) := 1;
  end
  else
  begin
    GetFAttr(Temp14, Num20);
    if DosStatus <> 0 then                                            { Check the DOS return code. }
    begin
      if DosStatus <> 2 then
      begin
        Word(Arg) := 2;
      end;
    end
    else if Num19 = Num20 then
    begin
      if Num19 and 32 = 0 then
      begin
        Num21 := Num19 or 32;
      end
      else
      begin
        Num21 := Num19 and 65503;
      end;
      SetFAttr(Temp13, Num21);                                        { Change the file attributes. }
      if DosStatus <> 0 then
      begin
        Word(Arg) := 3;
      end
      else
      begin
        GetFAttr(Temp14, Num20);
        if DosStatus <> 0 then
        begin
          Word(Arg) := 3;
        end;
        SetFileText := Ord(Num20 = Num21);
        SetFAttr(Temp13, Num19);                                      { Change the file attributes. }
        if DosStatus <> 0 then
        begin
          Word(Arg) := 3;
        end;
      end;
    end;
  end;
end;

{$F+}
function FileTextGetFileText9(Arg: Byte): Byte; external;

{$F-}
procedure FileTextUpdateFileText7; external;

procedure LinkFileText; begin
ErrorAddr := @FileTextUpdateFileText7;                                { Keep the procedure addresses together. }
end;
end.
