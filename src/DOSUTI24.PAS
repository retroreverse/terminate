{ DOS utilities. }
{$G+,A-}
unit DosUti24;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti32, AsynPro9, AsynPro7, AsynPr11;
type
  TFields = record x: array[1..121] of Byte; v: TCallBack34 end;
  PFields = ^TFields;
  TView = record case Byte of 0: (Filler: array[1..96] of Byte; FieldValue: Byte);
    1: (Filler2: array[1..97] of Byte; FieldValue2: Byte);
    2: (Filler3: array[1..98] of Byte; FieldValue3: Byte) end;
  PFields2 = ^TView;
  TView2 = record case Byte of 0: (Filler: array[1..97] of Byte; FieldValue2: Byte);
    1: (Filler2: array[1..98] of Byte; FieldValue3: Byte) end;
  PFields3 = ^TView2;
  TView3 = record case Byte of 0: (Filler: array[1..96] of Byte; FieldValue: Byte);
    1: (Filler2: array[1..98] of Byte; FieldValue3: Byte) end;
  PFields4 = ^TView3;
  TView4 = record case Byte of 0: (Filler: array[1..96] of Byte; FieldValue: Byte);
    1: (Filler2: array[1..97] of Byte; FieldValue2: Byte) end;
  PFields5 = ^TView4;
  TView5 = record case Byte of 0: (Filler: array[1..4] of Byte; FieldWord: Word);
    1: (Filler2: array[1..6] of Byte; FieldWord2: Word);
    2: (Filler3: array[1..26] of Byte; FieldCount: Longint);
    3: (Filler4: array[1..30] of Byte; FieldCount2: Longint);
    4: (Filler5: array[1..34] of Byte; FieldCount3: Longint);
    5: (Filler6: array[1..38] of Byte; FieldCount4: Longint);
    6: (Filler7: array[1..38] of Byte; FieldWord3: Word) end;
  PFields6 = ^TView5;
  TView6 = record case Byte of 0: (Filler: array[1..8] of Byte; FieldWord4: Word);
    1: (Filler2: array[1..10] of Byte; FieldWord5: Word);
    2: (Filler3: array[1..42] of Byte; FieldCount5: Longint);
    3: (Filler4: array[1..46] of Byte; FieldCount6: Longint);
    4: (Filler5: array[1..50] of Byte; FieldCount7: Longint);
    5: (Filler6: array[1..54] of Byte; FieldCount8: Longint);
    6: (Filler7: array[1..54] of Byte; FieldWord6: Word) end;
  PFields7 = ^TView6;
  TView7 = record case Byte of 0: (Filler: array[1..4] of Byte; FieldWord: Word);
    1: (Filler2: array[1..58] of Byte; FieldCount9: Longint);
    2: (Filler3: array[1..62] of Byte; FieldCount10: Longint);
    3: (Filler4: array[1..66] of Byte; FieldCount11: Longint);
    4: (Filler5: array[1..70] of Byte; FieldCount12: Longint);
    5: (Filler6: array[1..70] of Byte; FieldWord7: Word) end;
  PFields8 = ^TView7;
  TView8 = record case Byte of 0: (Filler: array[1..4] of Byte; FieldWord: Word);
    1: (Filler2: array[1..8] of Byte; FieldWord4: Word);
    2: (Filler3: array[1..26] of Byte; FieldValue4: Byte);
    3: (Filler4: array[1..42] of Byte; FieldValue5: Byte);
    4: (Filler5: array[1..58] of Byte; FieldValue6: Byte);
    5: (Filler6: array[1..93] of Byte; FieldValue7: Byte);
    6: (Filler7: array[1..94] of Byte; FieldValue8: Byte) end;
  PFields9 = ^TView8;
  TFields2 = record x: array[1..2] of Byte; v: Word end;
  PFields10 = ^TFields2;
  TItems = array[0..64999] of Byte;
  TFields3 = record x: array[1..74] of Byte; v: Shortint end;
  PFields11 = ^TFields3;
  TFields4 = record x: array[1..93] of Byte; v: Byte end;
  PFields12 = ^TFields4;
  PByte = ^Byte;
  TView9 = record case Byte of 0: (Filler: array[1..10] of Byte; FieldWord5: Word);
    1: (Filler2: array[1..42] of Byte; FieldCount5: Longint);
    2: (Filler3: array[1..42] of Byte; FieldPtr: Pointer);
    3: (Filler4: array[1..46] of Byte; FieldCount6: Longint);
    4: (Filler5: array[1..46] of Byte; FieldPtr2: Pointer);
    5: (Filler6: array[1..46] of Byte; FieldWord8: Word);
    6: (Filler7: array[1..50] of Byte; FieldWord9: Word);
    7: (Filler8: array[1..54] of Byte; FieldCount8: Longint);
    8: (Filler9: array[1..54] of Byte; FieldWord6: Word) end;
  PFields13 = ^TView9;
  TFields5 = record x: array[1..10] of Byte; v: Word end;
  PFields14 = ^TFields5;
  TView10 = record case Byte of 0: (Filler: array[1..81] of Byte; FieldValue9: Byte) end;
  PFields15 = ^TView10;
  TFields6 = record x: array[1..80] of Byte; v: Byte end;
  PFields16 = ^TFields6;
  TView11 = record case Byte of 0: (Filler: array[1..80] of Byte; FieldValue10: Byte) end;
  PFields17 = ^TView11;
  PWord = ^Word;
  TView12 = record case Byte of 0: (Filler: array[1..113] of Byte; FieldCount13: Longint);
    1: (Filler2: array[1..117] of Byte; FieldCount14: Longint) end;
  PFields18 = ^TView12;
  TFields7 = record x: array[1..121] of Byte; v: Longint end;
  PFields19 = ^TFields7;
  TFields8 = record x: array[1..107] of Byte; v: Byte end;
  PFields20 = ^TFields8;
var
  MainArea12View: TCallBack4 absolute MainArea12;
  SpeakerHzValue: Byte absolute SpeakerHz;
  AsynArea89View: TCallBack63 absolute AsynArea89;
  AsynArea99View: TCallBack64 absolute AsynArea99;
  AsynArea98View: TCallBack65 absolute AsynArea98;
  AsynArea95View: TCallBack66 absolute AsynArea95;
  AsynArea96View: TCallBack67 absolute AsynArea96;
  AsynArea93View: TCallBack68 absolute AsynArea93;
  AsynArea94View: TCallBack69 absolute AsynArea94;
  AsynArea92View: TCallBack70 absolute AsynArea92;
  ParityOptionsValue: Byte absolute ParityOptions;
function GetDosUti24(Arg: Pointer; Arg2: TByteArray8): Byte;
procedure UpdateDosUti24(Arg: Pointer; Arg2: Longint);
procedure DosUti24UpdateDosUti24(Arg3: Pointer; Arg2: Byte);
procedure DosUti24UpdateDosUti242(Arg3: Pointer; Arg2: Byte);
procedure DosUti24UpdateDosUti243(Arg3: Pointer; Arg2: Byte);
procedure DosUti24UpdateDosUti247(Arg: Pointer; Arg3: Word; Arg2: Word);
procedure DosUti24UpdateDosUti248(Arg4: Longint; var Arg3; Arg2: Word);
procedure DosUti24UpdateDosUti249(Arg: Pointer; Arg2: String);
procedure DosUti24UpdateDosUti2410(Arg5: Pointer; var Arg4; Arg: Word; var Arg2);
procedure DosUti24UpdateDosUti2411(Arg5: Pointer; var Arg4; Arg: Word; var Arg2);
procedure DosUti24UpdateDosUti2412(Arg2: Longint);
procedure DosUti24UpdateDosUti2413(Arg2: Longint);
function DosUti24GetDosUti24(Arg2: Longint): Word;
function DosUti24GetDosUti242(Arg2: Longint): Word;
function DosUti24GetDosUti243(Arg2: Longint): Word;
procedure DosUti24UpdateDosUti2414(Arg3: Pointer; Arg2: Word);
procedure DosUti24UpdateDosUti2415(Arg: Longint; Arg3: Word; Arg2: Word);
procedure DosUti24UpdateDosUti2416(Arg4: Longint; Arg: Word; Arg3: Word; Arg2: Byte);
procedure DosUti24UpdateDosUti2417(Arg2: Longint);
function DosUti24GetDosUti244(Arg2: Longint): Byte;
procedure DosUti24UpdateDosUti2418(Arg4: Longint; Arg: Word; Arg3: Word; Arg2: Word);
procedure DosUti24UpdateDosUti2419(Arg2: Longint);
function DosUti24GetDosUti245(Arg2: Longint): Byte;
procedure DosUti24UpdateDosUti2420(Arg3: Pointer; Arg2: Byte);
procedure DosUti24UpdateDosUti2421(Arg3: Pointer; Arg2: Byte);
function DosUti24GetDosUti246(Arg3: Pointer; Arg2: Byte): Byte;
function DosUti24GetDosUti247(Arg2: Longint): Byte;
function DosUti24GetDosUti248(Arg2: Longint): Byte;
function DosUti24GetDosUti249(Arg2: Longint): Byte;
function DosUti24GetDosUti2410(Arg2: Longint): Byte;
function DosUti24GetDosUti2411(Arg2: Pointer): Word;
procedure DosUti24UpdateDosUti2422(Arg: Pointer; Arg2: Pointer);
procedure DosUti24UpdateDosUti2423(Arg: Pointer; Arg2: Pointer);
function DosUti24GetDosUti2412(Arg2: Pointer): Byte;
procedure DosUti24UpdateDosUti2424(Arg: Word; Arg3: Word; Arg2: Word);
procedure DosUti24UpdateDosUti2425;
implementation

{$F+}
function GetDosUti24(Arg: Pointer; Arg2: TByteArray8): Byte;
begin
  GetDosUti24 := 1;
  if AsynPro7GetAsynPro72(Arg2) <> 0 then
  begin
    PortResult := 2923;
  end
  else if PFields(Arg)^.v <> 0 then
  begin
    PortResult := 2926;
  end
  else
  begin
    GetDosUti24 := 0;
  end;
end;

{$F+}
procedure UpdateDosUti24(Arg: Pointer; Arg2: Longint);
begin
  with PFields2(Arg)^ do
  begin
    DosUArea46(Longint(Arg), Arg2, FieldValue, FieldValue2, FieldValue3);
  end;
end;

{$F+}
procedure DosUti24UpdateDosUti24(Arg3: Pointer; Arg2: Byte);
begin
  with PFields3(Arg3)^ do
  begin
    DosUArea46(Longint(Arg3), 0, Arg2, FieldValue2, FieldValue3);
  end;
end;

{$F+}
procedure DosUti24UpdateDosUti242(Arg3: Pointer; Arg2: Byte);
begin
  with PFields4(Arg3)^ do
  begin
    DosUArea46(Longint(Arg3), 0, FieldValue, Arg2, FieldValue3);
  end;
end;

{$F+}
procedure DosUti24UpdateDosUti243(Arg3: Pointer; Arg2: Byte);
begin
  with PFields5(Arg3)^ do
  begin
    DosUArea46(Longint(Arg3), 0, FieldValue, FieldValue2, Arg2);
  end;
end;

{$F+}
procedure DosUti24UpdateDosUti247(Arg: Pointer; Arg3: Word; Arg2: Word);
label Branch, Branch2, Branch3;
var
  Num: Word;
  {$F+}
  procedure DosUti24UpdateDosUti244(InnerArg: Word);
  begin
    with PFields6(Arg)^ do
    begin
      FieldWord := InnerArg;
      FieldWord2 := 0;
      FieldCount2 := FieldCount;
      FieldCount3 := FieldCount;
      FieldCount4 := FieldCount;
      Inc(FieldWord3, FieldWord);
    end;
  end;

  {$F+}
  procedure DosUti24UpdateDosUti245(InnerArg: Word);
  begin
    with PFields7(Arg)^ do
    begin
      FieldWord4 := InnerArg;
      FieldWord5 := 0;
      FieldCount6 := FieldCount5;
      FieldCount7 := FieldCount5;
      FieldCount8 := FieldCount5;
      Inc(FieldWord6, FieldWord4);
    end;
  end;

  {$F+}
  procedure DosUti24UpdateDosUti246;
  begin
    with PFields8(Arg)^ do
    begin
      FieldCount10 := FieldCount9;
      FieldCount11 := FieldCount9;
      FieldCount12 := FieldCount9;
      Inc(FieldWord7, FieldWord);
    end;
  end;

begin
  PortResult := 0;
  if (Arg3 <> 0) or (Arg2 <> 0) then
  begin
    if (Arg3 <> 0) and (AsynPro9GetAsynPro94(Arg3, 10, 65521) = 0) then
    begin
      FaxCArea27(Longint(Arg), 18904);
    end
    else if (Arg2 <> 0) and (AsynPro9GetAsynPro94(Arg2, 10, 65521) = 0) then
    begin
      FaxCArea27(Longint(Arg), 18904);
    end
    else
    begin
      with PFields9(Arg)^ do
      begin
        if FieldValue7 = 0 then
        begin
          FaxCArea27(Longint(Arg), 18910);
        end
        else
        begin
          MainArea12View(Longint(Arg), 0);
          Num := FieldWord;
          if Arg3 <> 0 then
          begin
            UpdateAsynPr11(FieldValue4, FieldWord);
            if GetAsynPr11(FieldValue4, Arg3) = 0 then
            begin
              if GetAsynPr11(FieldValue4, FieldWord) <> 0 then
              begin
              end;
              DosUti24UpdateDosUti244(FieldWord);
              goto Branch3;
            end;
            if FieldValue8 <> 0 then
            begin
              UpdateAsynPr11(FieldValue6, FieldWord);
              if GetAsynPr11(FieldValue6, Arg3) = 0 then
              begin
                if GetAsynPr11(FieldValue6, FieldWord) <> 0 then
                begin
                end;
                FieldWord := Num;
                DosUti24UpdateDosUti246;
                goto Branch2;
              end;
            end;
          end;
          if Arg2 <> 0 then
          begin
            UpdateAsynPr11(FieldValue5, FieldWord4);
            if GetAsynPr11(FieldValue5, Arg2) = 0 then
            begin
              if GetAsynPr11(FieldValue5, FieldWord4) <> 0 then
              begin
              end;
              DosUti24UpdateDosUti245(FieldWord4);
              goto Branch;
            end;
          end;
          if Arg3 <> 0 then
          begin
            DosUti24UpdateDosUti244(Arg3);
            if FieldValue8 <> 0 then
            begin
              DosUti24UpdateDosUti246;
            end;
          end;
          if Arg2 <> 0 then
          begin
            DosUti24UpdateDosUti245(Arg2);
          end;
          MainArea12View(Longint(Arg), 0);
          Exit;
          Branch:
          if (Arg3 <> 0) and (FieldValue8 <> 0) then
          begin
            UpdateAsynPr11(FieldValue6, Arg3);
            if GetAsynPr11(FieldValue6, FieldWord) <> 0 then
            begin
            end;
            DosUti24UpdateDosUti246;
          end;
          Branch2:
          if Arg3 <> 0 then
          begin
            UpdateAsynPr11(FieldValue4, Arg3);
            if GetAsynPr11(FieldValue4, FieldWord) <> 0 then
            begin
            end;
            DosUti24UpdateDosUti244(FieldWord);
          end;
          Branch3:
          MainArea12View(Longint(Arg), 0);
          FaxCArea27(Longint(Arg), 10008);
        end;
      end;
    end;
  end;
end;

{$F+}
procedure DosUti24UpdateDosUti248(Arg4: Longint; var Arg3; Arg2: Word);
var
  Temp: TByteArray8;
  Value: Byte absolute Temp;
begin
  PortResult := 0;
  Byte(Arg3) := 255;
  if ClosArea157(Arg4) <> 0 then
  begin
    ClosArea156(Arg4, Byte(Arg3));
  end
  else
  begin
    UpdateAsynPro7(Value, Arg2);
    repeat
    until (ClosArea157(Arg4) <> 0) or (GetDosUti24(Pointer(Arg4), Temp) <> 0);
    if (PortResult = 2923) or (PortResult = 2926) then
    begin
      FaxCArea27(Arg4, PortResult + 10000);
    end
    else
    begin
      ClosArea156(Arg4, Byte(Arg3));
    end;
  end;
end;

{$F+}
procedure DosUti24UpdateDosUti249(Arg: Pointer; Arg2: String);
var
  Idx: Integer;
  Num2: Word absolute Idx;
  Value2: Byte absolute Arg2;
  Temp2: TItems absolute Arg2;
begin
  PortResult := 0;
  { Test the selected bits. }
  if (FlagIsSet(PFields10(Arg)^.v, 4) = 0) and (Value2 > DosUti24GetDosUti243(Longint(Arg))) then
  begin
    FaxCArea27(Longint(Arg), 12921);
  end
  else
  begin
    for Idx := 1 to Value2 do
    begin
      FaxCArea26(Longint(Arg), Temp2[Num2]);
      if PortResult <> 0 then
      begin
        Break;
      end;
    end;
  end;
end;

{$F+}
procedure DosUti24UpdateDosUti2410(Arg5: Pointer; var Arg4; Arg: Word; var Arg2);
var
  Num: Word;
begin
  PortResult := 0;
  Word(Arg2) := 0;
  if Arg = 0 then
  begin
    FaxCArea27(Longint(Arg5), 18904);
  end
  else if (FlagIsSet(PFields10(Arg5)^.v, 4) = 0) and (DosUti24GetDosUti243(Longint(Arg5)) < Arg) then
  begin
    FaxCArea27(Longint(Arg5), 12921);
  end
  else
  begin
    Num := 0;
    repeat
      FaxCArea26(Longint(Arg5), TItems(Arg4)[Num]);
      if PortResult = 0 then
      begin
        Inc(Num);
      end;
    until (PortResult <> 0) or (Num = Arg);
    Word(Arg2) := Num;
  end;
end;

{$F+}
procedure DosUti24UpdateDosUti2411(Arg5: Pointer; var Arg4; Arg: Word; var Arg2);
var
  Num: Word;
  Temp3: Word;
  Num3: Word;
  Temp: Word;
  Temp4: Word;
  Temp5: TByteArray8;
  Value3: Byte absolute Temp5;
  Value4: Byte absolute Temp3;
  Value: Byte absolute Temp;
  Value5: Byte absolute Num3;
  vAb: Byte absolute Temp4;
begin
  PortResult := 0;
  Word(Arg2) := 0;
  if Arg = 0 then
  begin
    FaxCArea27(Longint(Arg5), 18904);
  end
  else if SpeakerHzValue <> 0 then
  begin
    AsynPro7UpdateAsynPro7(Value3, 10);
    Temp3 := 0;
    Temp := Arg;
    repeat
      Num3 := PFields11(Arg5)^.v;
      IntOff;
      asm
        les di,dword ptr Arg4
        add di,word ptr Value4
        mov ah,$19
        mov cx,word ptr Value
        mov dx,word ptr Value5
        int $14
        mov word ptr vAb,ax
      end;
      IntOn;
      Word(Arg2) := Temp4;
      Inc(Temp3, Temp4);
      Dec(Temp, Temp4);
    until (Temp3 >= Arg) or (AsynPro7GetAsynPro72(Temp5) <> 0);
    Word(Arg2) := Arg;
  end
  else if PFields12(Arg5)^.v = 0 then
  begin
    DosUti24UpdateDosUti2410(Arg5, Byte(Arg4), Arg, Byte(Arg2));
  end
  else if (FlagIsSet(PFields10(Arg5)^.v, 4) = 0) and (DosUti24GetDosUti243(Longint(Arg5)) < Arg) then
  begin
    FaxCArea27(Longint(Arg5), 12921);
  end
  else
  begin
    if DosUti24GetDosUti243(Longint(Arg5)) < Arg then
    begin
      Arg := DosUti24GetDosUti243(Longint(Arg5));
    end;
    with PFields13(Arg5)^ do
    begin
      IntOff;
      if FieldWord8 >= FieldWord9 then
      begin
        Num := FieldWord6 - FieldWord8;
        if Num >= Arg then
        begin
          Move(Byte(Arg4), PByte(FieldPtr2)^, Arg);                   { Copy the data to the destination. }
          Inc(FieldWord8, Arg);
        end
        else
        begin
          Move(Byte(Arg4), PByte(FieldPtr2)^, Num);
          Move(TItems(Arg4)[Num], PByte(FieldPtr)^, Arg - Num);
          FieldCount6 := FieldCount5;
          Inc(FieldWord8, Arg - Num);
        end;
      end
      else
      begin
        Move(Byte(Arg4), PByte(FieldPtr2)^, Arg);                     { Copy the data to the destination. }
        Inc(FieldWord8, Arg);
      end;
      Inc(FieldWord5, Arg);
      if FieldCount6=FieldCount8 then
      begin
        FieldCount6 := FieldCount5;
      end;
    end;
    AsynArea89View(Longint(Arg5));
    IntOn;
    Word(Arg2) := Arg;
  end;
end;

{$F+}
procedure DosUti24UpdateDosUti2412(Arg2: Longint);
begin
  AsynArea99View(Arg2, 1, 0);
end;

{$F+}
procedure DosUti24UpdateDosUti2413(Arg2: Longint);
begin
  AsynArea99View(Arg2, 0, 1);
end;

{$F+}
function DosUti24GetDosUti24(Arg2: Longint): Word;
var
  Temp3: TByteArray2;
  Num3: TByteArray2;
  Temp: Word;
  Temp4: TByteArray2;
  Value4: Byte absolute Temp3;
  Value5: Byte absolute Num3;
  Value: Byte absolute Temp;
  vAb: Byte absolute Temp4;
begin
  AsynArea98View(Arg2, Value4, Value5, Value, vAb);
  DosUti24GetDosUti24 := Temp;
end;

{$F+}
function DosUti24GetDosUti242(Arg2: Longint): Word;
var
  Temp3: TByteArray2;
  Num3: TByteArray2;
  Temp: TByteArray2;
  Temp4: Word;
  Value4: Byte absolute Temp3;
  Value5: Byte absolute Num3;
  Value: Byte absolute Temp;
  vAb: Byte absolute Temp4;
begin
  AsynArea98View(Arg2, Value4, Value5, Value, vAb);
  DosUti24GetDosUti242 := Temp4;
end;

{$F+}
function DosUti24GetDosUti243(Arg2: Longint): Word;
var
  Temp3: TByteArray2;
  Num3: Word;
  Temp: TByteArray2;
  Temp4: TByteArray2;
  Value4: Byte absolute Temp3;
  Value5: Byte absolute Num3;
  Value: Byte absolute Temp;
  vAb: Byte absolute Temp4;
begin
  AsynArea98View(Arg2, Value4, Value5, Value, vAb);
  DosUti24GetDosUti243 := Num3;
end;

{$F+}
procedure DosUti24UpdateDosUti2414(Arg3: Pointer; Arg2: Word);
var
  Temp: TByteArray8;
  Value: Byte absolute Temp;
begin
  PortResult := 0;
  UpdateAsynPro7(Value, Arg2);
  while (PortResult = 0) and (PFields14(Arg3)^.v <> 0) and (GetDosUti24(Arg3, Temp) = 0) do
  begin
  end;
  if (PortResult mod 10000 = 2923) or (PortResult mod 10000 = 2926) then
  begin
    FaxCArea27(Longint(Arg3), PortResult mod 10000 + 10000);
  end;
end;

{$F+}
procedure DosUti24UpdateDosUti2415(Arg: Longint; Arg3: Word; Arg2: Word);
var
  Total: Longint absolute Arg2;
begin
  AsynArea95View(Arg, 1, Total, 3);
end;

{$F+}
procedure DosUti24UpdateDosUti2416(Arg4: Longint; Arg: Word; Arg3: Word; Arg2: Byte);
var
  Total2: Longint absolute Arg3;
begin
  AsynArea95View(Arg4, 1, Total2, Arg2);
end;

{$F+}
procedure DosUti24UpdateDosUti2417(Arg2: Longint);
begin
  AsynArea95View(Arg2, 0, 0, 0);
end;

{$F+}
function DosUti24GetDosUti244(Arg2: Longint): Byte;
begin
  DosUti24GetDosUti244 := AsynArea96View(Arg2);
end;

{$F+}
procedure DosUti24UpdateDosUti2418(Arg4: Longint; Arg: Word; Arg3: Word; Arg2: Word);
var
  Total2: Longint absolute Arg3;
begin
  AsynArea93View(Arg4, 1, Total2, Arg2);
end;

{$F+}
procedure DosUti24UpdateDosUti2419(Arg2: Longint);
begin
  AsynArea93View(Arg2, 0, 0, 0);
end;

{$F+}
function DosUti24GetDosUti245(Arg2: Longint): Byte;
begin
  DosUti24GetDosUti245 := AsynArea94View(Arg2);
end;

{$F+}
procedure DosUti24UpdateDosUti2420(Arg3: Pointer; Arg2: Byte);
begin
  with PFields15(Arg3)^ do
  begin
    FaxCArea25(Longint(Arg3), Arg2, Ord(FieldValue9 and 2 = 2));
  end;
end;

{$F+}
procedure DosUti24UpdateDosUti2421(Arg3: Pointer; Arg2: Byte);
begin
  with PFields15(Arg3)^ do
  begin
    FaxCArea25(Longint(Arg3), Ord(FieldValue9 and 1 = 1), Arg2);
  end;
end;

{$F+}
function DosUti24GetDosUti246(Arg3: Pointer; Arg2: Byte): Byte;
begin
  if Longint(Arg3)=0 then
  begin
    DosUti24GetDosUti246 := 0;
  end
  else
  begin
    with PFields17(Arg3)^ do
    begin
      IntOff;
      PFields16(Arg3)^.v := AsynArea92View(Longint(Arg3));
      IntOn;
      DosUti24GetDosUti246 := FieldValue10;
      IntOff;
      FieldValue10 := FieldValue10 and Arg2;
    end;
    IntOn;
  end;
end;

{$F+}
function DosUti24GetDosUti247(Arg2: Longint): Byte;
begin
  DosUti24GetDosUti247 := Ord(DosUti24GetDosUti246(Pointer(Arg2), 255) and 16 = 16);
end;

{$F+}
function DosUti24GetDosUti248(Arg2: Longint): Byte;
begin
  DosUti24GetDosUti248 := Ord(DosUti24GetDosUti246(Pointer(Arg2), 255) and 32 = 32);
end;

{$F+}
function DosUti24GetDosUti249(Arg2: Longint): Byte;
begin
  DosUti24GetDosUti249 := Ord(DosUti24GetDosUti246(Pointer(Arg2), 255) and ParityOptionsValue = ParityOptionsValue);
end;

{$F+}
function DosUti24GetDosUti2410(Arg2: Longint): Byte;
begin
  DosUti24GetDosUti2410 := Ord(DosUti24GetDosUti246(Pointer(Arg2), 251) and 4 = 4);
end;

{$F+}
function DosUti24GetDosUti2411(Arg2: Pointer): Word;
begin
  DosUti24GetDosUti2411 := PWord(Arg2)^;
end;

{$F+}
procedure DosUti24UpdateDosUti2422(Arg: Pointer; Arg2: Pointer);
begin
  with PFields18(Arg)^ do
  begin
    FieldCount13 := Longint(Arg2);
    FieldCount14 := Longint(Arg);
  end;
end;

{$F+}
procedure DosUti24UpdateDosUti2423(Arg: Pointer; Arg2: Pointer);
begin
  PFields19(Arg)^.v := Longint(Arg2);
end;

{$F+}
function DosUti24GetDosUti2412(Arg2: Pointer): Byte;
begin
  DosUti24GetDosUti2412 := PFields20(Arg2)^.v;
end;

{$F+}
procedure DosUti24UpdateDosUti2424(Arg: Word; Arg3: Word; Arg2: Word);
begin
end;

{$F+}
procedure DosUti24UpdateDosUti2425;
begin
  DosUArea30 := @DosUti24UpdateDosUti2424;
end;

end.
