{ Communications object services. }
{$G+,A+}
unit AnceOf;
interface
uses TTypes, TermVars, Dos, TermCnst, ObjeTyp7;
type TAnceOfObject=object F: array[1..841] of Byte;
  constructor InitAnceOf(Arg: Byte; Arg2: Byte);
  destructor DoneAnceOf;
end; PAnceOfObject=^TAnceOfObject;
type
  TFields = record x: array[1..582] of Byte; v: Byte end;
  PFields = ^TFields;
  PByte = ^Byte;
  TFields2 = record x: array[1..16] of Byte; v: Byte end;
  TItems = array[0..64462] of Byte;
  TFields3 = record x: array[1..537] of Byte; v: TItems end;
  TItems2 = array[0..64464] of Byte;
  TFields4 = record x: array[1..535] of Byte; v: TItems2 end;
  TFields5 = record x: array[1..23] of Byte; v: Byte end;
  TFields6 = record x: array[1..279] of Byte; v: Byte end;
  TFields7 = record x: array[1..583] of Byte; v: Byte end;
  TFields8 = record x: array[1..537] of Byte; v: Word end;
  TFields9 = record x: array[1..535] of Byte; v: Word end;
  TItems3 = array[0..64458] of Byte;
  TFields10 = record x: array[1..541] of Byte; v: TItems3 end;
  TItems4 = array[0..13] of Longint;
  TItems5 = array[0..1159] of TItems4;
  TFields11 = record x: array[1..582] of Byte; v: Shortint end;
  TItems6 = array[0..64999] of Byte;
  TItems7 = array[0..64976] of Byte;
  TFields12 = record x: array[1..23] of Byte; v: TItems7 end;
  PFields2 = ^TItems6;
  TItems8 = array[0..64720] of Byte;
  TFields13 = record x: array[1..279] of Byte; v: TItems8 end;
  TFields14 = record x: array[1..21] of Byte; v: Byte end;
  TFields15 = record x: array[1..22] of Byte; v: Byte end;
  TFields16 = record x: array[1..1] of Byte; v: Byte end;
  TFields17 = record x: array[1..4] of Byte; v: Byte end;
  TFields18 = record x: array[1..5] of Byte; v: Byte end;
  TFields19 = record x: array[1..6] of Byte; v: Byte end;
  TFields20 = record x: array[1..7] of Byte; v: Byte end;
  TFields21 = record x: array[1..8] of Byte; v: Byte end;
  TFields22 = record x: array[1..9] of Byte; v: Byte end;
  TFields23 = record x: array[1..10] of Byte; v: Byte end;
  TFields24 = record x: array[1..11] of Byte; v: Byte end;
  TFields25 = record x: array[1..12] of Byte; v: Byte end;
  TFields26 = record x: array[1..13] of Byte; v: Byte end;
  TFields27 = record x: array[1..14] of Byte; v: Byte end;
  TFields28 = record x: array[1..15] of Byte; v: Byte end;
  TFields29 = record x: array[1..2] of Byte; v: Byte end;
  TFields30 = record x: array[1..3] of Byte; v: Byte end;
  TFields31 = record x: array[1..18] of Byte; v: Byte end;
  TFields32 = record x: array[1..19] of Byte; v: Byte end;
  TFields33 = record x: array[1..17] of Byte; v: Byte end;
  TFields34 = record x: array[1..20] of Byte; v: Byte end;
  TFields35 = record x: array[1..539] of Byte; v: Byte end;
  TFields36 = record x: array[1..540] of Byte; v: Byte end;
  TFields37 = record x: array[1..545] of Byte; v: TObjeTyp7Object end;
  TFields38 = record x: array[1..545] of Byte; v: Byte end;
  TView = record case Byte of 0: (FieldValue: Byte);
    1: (Filler: array[1..1] of Byte; FieldValue2: Byte);
    2: (Filler2: array[1..2] of Byte; FieldValue3: Byte);
    3: (Filler3: array[1..3] of Byte; FieldValue4: Byte);
    4: (Filler4: array[1..4] of Byte; FieldValue5: Byte);
    5: (Filler5: array[1..5] of Byte; FieldValue6: Byte);
    6: (Filler6: array[1..6] of Byte; FieldValue7: Byte);
    7: (Filler7: array[1..7] of Byte; FieldValue8: Byte);
    8: (Filler8: array[1..8] of Byte; FieldValue9: Byte);
    9: (Filler9: array[1..9] of Byte; FieldValue10: Byte);
    10: (Filler10: array[1..10] of Byte; FieldValue11: Byte) end;
  TFields39 = record x: array[1..571] of Byte; v: TView end;
  TFields40 = record x: array[1..584] of Byte; v: Byte end;
  TFields41 = record x: array[1..840] of Byte; v: Byte end;
  TItems9 = array[0..64415] of Byte;
  TFields42 = record x: array[1..584] of Byte; v: TItems9 end;
  TFields43 = record x: array[1..19] of Byte; v: Boolean end;
  TFields44 = record x: array[1..584] of Byte; v: String end;
var
  VtPageTablesView: TItems5 absolute VtPageTables;
  VtHighBitView: TItems6 absolute VtHighBit;
  VtNationalKeysView: TItems6 absolute VtNationalKeys;
procedure UpdateAnceOf(var Arg3; Arg4: Word; Arg5: Byte);
procedure AnceOfUpdateAnceOf(Arg3: Word; Arg4: Word; Arg5: Word);
procedure AnceOfUpdateAnceOf2(Arg6: Word; Arg7: Word; Arg: Word; Arg2: Word; Arg3: Word; Arg4: Word; Arg5: Word);
procedure AnceOfUpdateAnceOf3(Arg8: Word; Arg9: Word; Arg10: Word; Arg11: Word; Arg12: Word; Arg6: Word; Arg7: Word; Arg:
  Word; Arg2: Word; Arg3: Word; Arg4:
Word; Arg5: Word);
procedure AnceOfUpdateAnceOf4(var Arg5);
procedure AnceOfUpdateAnceOf5(Arg3: Byte; var Arg5);
procedure AnceOfUpdateAnceOf6(Arg3: Byte; var Arg5);
procedure AnceOfUpdateAnceOf7(var Arg5);
procedure AnceOfUpdateAnceOf8(Arg2: Byte; Arg3: Byte; var Arg5);
procedure ClearAnceOf(Arg2: Byte; Arg3: Byte; var Arg5);
procedure AnceOfUpdateAnceOf9(Arg3: Byte; var Arg5);
procedure AnceOfUpdateAnceOf10(var Arg5);
procedure AnceOfUpdateAnceOf11(var Arg5);
function GetAnceOf(var Arg5): Byte;
procedure AnceOfUpdateAnceOf12(var Arg5);
procedure AnceOfUpdateAnceOf13(var Arg5);
procedure AnceOfUpdateAnceOf14(var Arg5);
procedure AnceOfUpdateAnceOf15(var Arg5);
procedure AnceOfUpdateAnceOf16(var Arg5);
procedure AnceOfUpdateAnceOf17(var Arg5);
procedure AnceOfUpdateAnceOf18(var Arg5);
procedure AnceOfUpdateAnceOf19(var Arg5);
procedure AnceOfUpdateAnceOf20(var Arg5);
procedure AnceOfUpdateAnceOf21(var Arg5);
procedure AnceOfUpdateAnceOf22(var Arg5);
procedure AnceOfUpdateAnceOf23(var Arg5);
function AnceOfGetAnceOf(Arg3: String; var Arg5): Byte;
procedure AnceOfUpdateAnceOf24(var Arg5);
procedure UppercaseAnceOf(var Arg5);
procedure AnceOfUpdateAnceOf25(var Arg5);
procedure AnceOfUpdateAnceOf26(Arg3: Byte; var Arg5);
implementation

{$F+}
procedure UpdateAnceOf(var Arg3; Arg4: Word; Arg5: Byte);
begin
  asm
    mov cx,word ptr Arg4
    jcxz @@Temp
    les di,dword ptr Arg3
    mov al,byte ptr Arg5
    cld
  @@Temp2:
    stosb
    inc al
    loop @@Temp2
  @@Temp:
  end;
end;

{$F+}
constructor TAnceOfObject.InitAnceOf(Arg: Byte; Arg2: Byte);
begin
  PFields(@Self)^.v := Arg2;
  AnceOfUpdateAnceOf9(Arg, PByte(@Self)^);
end;

{$F+}
destructor TAnceOfObject.DoneAnceOf;
begin
end;

{$F+}
procedure AnceOfUpdateAnceOf(Arg3: Word; Arg4: Word; Arg5: Word);
begin
end;

{$F+}
procedure AnceOfUpdateAnceOf2(Arg6: Word; Arg7: Word; Arg: Word; Arg2: Word; Arg3: Word; Arg4: Word; Arg5: Word);
begin
end;

{$F+}
procedure AnceOfUpdateAnceOf3(Arg8: Word; Arg9: Word; Arg10: Word; Arg11: Word; Arg12: Word; Arg6: Word; Arg7: Word; Arg:
  Word; Arg2: Word; Arg3: Word; Arg4:
Word; Arg5: Word);
begin
end;

{$F+}
procedure AnceOfUpdateAnceOf4(var Arg5);
begin
  case TFields2(Arg5).v of
    0:
      begin
        TCommObject(Arg5).Dispatch(#27'[?1;2c');
      end;
    1:
      begin
        TCommObject(Arg5).Dispatch(#27'[?1;0c');
      end;
    2:
      begin
        TCommObject(Arg5).Dispatch(#27'[?1;6c');
      end;
    3:
      begin
        TCommObject(Arg5).Dispatch(#27'[?62;1;2;6;9;14c');
      end;
  end;
end;

{$F+}
procedure AnceOfUpdateAnceOf5(Arg3: Byte; var Arg5);
var
  Temp3: Shortint absolute Arg3;
begin
  TFields3(Arg5).v[Temp3] := TFields4(Arg5).v[Temp3];
end;

{$F+}
procedure AnceOfUpdateAnceOf6(Arg3: Byte; var Arg5);
var
  Temp3: Shortint absolute Arg3;
begin
  ClearAnceOf(TFields3(Arg5).v[Temp3], Arg3, Byte(Arg5));
end;

{$F+}
procedure AnceOfUpdateAnceOf7(var Arg5);
begin
  UpdateAnceOf(TFields5(Arg5).v, 256, 0);
  UpdateAnceOf(TFields6(Arg5).v, 256, 0);
  AnceOfUpdateAnceOf8(0, 0, Byte(Arg5));
  if TFields7(Arg5).v <> 0 then
  begin
    AnceOfUpdateAnceOf8(1, 2, Byte(Arg5));
  end
  else
  begin
    AnceOfUpdateAnceOf8(1, 1, Byte(Arg5));
  end;
  AnceOfUpdateAnceOf8(2, 1, Byte(Arg5));
  AnceOfUpdateAnceOf8(3, 0, Byte(Arg5));
  ClearAnceOf(0, 0, Byte(Arg5));
  ClearAnceOf(1, 1, Byte(Arg5));
  TFields8(Arg5).v := TFields9(Arg5).v;
end;

{$F+}
procedure AnceOfUpdateAnceOf8(Arg2: Byte; Arg3: Byte; var Arg5);
var
  Temp4: Shortint absolute Arg2;
begin
  TFields10(Arg5).v[Temp4] := Arg3;
end;

{$F+}
procedure ClearAnceOf(Arg2: Byte; Arg3: Byte; var Arg5);
var
  Temp5: Byte;
  Temp6: Byte;
  Temp7: Pointer;
  Value: Byte;
  Value2: TByteArray1;
  Total: Longint absolute Temp7;
  Temp8: Shortint absolute Value;
  Temp4: Shortint absolute Arg2;
  Temp3: Shortint absolute Arg3;
begin
  Value := TFields10(Arg5).v[Temp4];
  Total := VtPageTablesView[TFields11(Arg5).v][Temp8];
  Temp5 := VtHighBitView[Temp3];
  TFields4(Arg5).v[Temp3] := Arg2;
  UpdateAnceOf(TFields12(Arg5).v[Temp5 + 32], 96, 32);
  case Value of
    1:
      begin
        Move(PByte(Temp7)^, TFields12(Arg5).v[Temp5 + 96], 32);       { Copy the data to the destination. }
        TFields12(Arg5).v[Temp5 + 95] := 32;
      end;
    2:
      begin
        Move(PByte(Temp7)^, TFields12(Arg5).v[Temp5 + 32], 96);
      end;
  else
    if Value <> 0 then
    begin
      for Temp6 := 0 to 11 do
      begin
        TFields12(Arg5).v[Temp5 + VtNationalKeysView[Temp6]] := PFields2(Temp7)^[Temp6];
      end;
    end;
  end;
  FillChar(TFields6(Arg5).v, 256, 0);                                 { Initialise the work area. }
  UpdateAnceOf(TFields6(Arg5).v, 33, 0);
  for Temp6 := 33 to 255 do
  begin
    Temp5 := TFields12(Arg5).v[Temp6];
    if (Temp5 in [33..126, 128..254]) and (TFields13(Arg5).v[Temp5] = 0) then
    begin
      TFields13(Arg5).v[Temp5] := Temp6;
    end;
  end;
end;

{$F+}
procedure AnceOfUpdateAnceOf9(Arg3: Byte; var Arg5);
begin
  TFields7(Arg5).v := Arg3;
  TFields14(Arg5).v := 0;
  TFields15(Arg5).v := 0;
  Byte(Arg5) := 0;
  TFields16(Arg5).v := 0;
  TFields17(Arg5).v := 0;
  TFields18(Arg5).v := 0;
  TFields19(Arg5).v := 0;
  TFields20(Arg5).v := 0;
  TFields21(Arg5).v := 1;
  TFields22(Arg5).v := 0;
  TFields23(Arg5).v := 0;
  TFields24(Arg5).v := 0;
  TFields25(Arg5).v := 0;
  TFields26(Arg5).v := 0;
  TFields27(Arg5).v := 0;
  TFields28(Arg5).v := 0;
  TFields29(Arg5).v := 1;
  TFields30(Arg5).v := 24;
  TFields31(Arg5).v := 0;
  TFields32(Arg5).v := 0;
  if Arg3 = 0 then
  begin
    TFields2(Arg5).v := 0;
  end
  else
  begin
    TFields2(Arg5).v := 3;
  end;
  TFields33(Arg5).v := 1;
  TFields34(Arg5).v := 0;
  TFields35(Arg5).v := 0;
  TFields36(Arg5).v := 0;
  TFields37(Arg5).v.InitObjeTyp7;
  AnceOfUpdateAnceOf7(Byte(Arg5));
end;

{$F+}
procedure AnceOfUpdateAnceOf10(var Arg5);
begin
  TCommObject(Arg5).Dispatch29;
  TCommObject(Arg5).Dispatch20(0);
  TCommObject(Arg5).Dispatch8(1, 1);
  TFields29(Arg5).v := 1;
  TFields30(Arg5).v := 24;
end;

{$F+}
procedure AnceOfUpdateAnceOf11(var Arg5);
begin
  if TFields31(Arg5).v = 0 then
  begin
    TFields14(Arg5).v := TFields12(Arg5).v[TFields14(Arg5).v];
  end;
end;

{$F+}
function GetAnceOf(var Arg5): Byte;
var
  Temp6: TByteArray1;
begin
  GetAnceOf := TFields7(Arg5).v;
end;

{$F+}
procedure AnceOfUpdateAnceOf12(var Arg5);
var
  Temp5: Byte;
  Temp6: Byte;
  Value3: Byte;
begin
  Temp6 := ObjeTyp7GetObjeTyp72(TFields38(Arg5).v);
  if Temp6 = 0 then
  begin
    TCommObject(Arg5).Dispatch6(0);
  end
  else
  begin
    case TFields7(Arg5).v of
      0:
        begin
          for Value3 := 1 to Temp6 do
          begin
            Temp5 := ObjeTyp7GetObjeTyp7(Value3, TFields38(Arg5).v);
            if Temp5 in [0, 1, 4, 5, 7] then
            begin
              TCommObject(Arg5).Dispatch6(Temp5);
            end;
          end;
        end;
      1:
        begin
          for Value3 := 1 to Temp6 do
          begin
            Temp5 := ObjeTyp7GetObjeTyp7(Value3, TFields38(Arg5).v);
            if Temp5 in [0, 1, 4, 5, 7, 22, 24, 25, 27] then
            begin
              TCommObject(Arg5).Dispatch6(Temp5);
            end;
          end;
        end;
    end;
  end;
end;

{$F+}
procedure AnceOfUpdateAnceOf13(var Arg5);
begin
  if TFields31(Arg5).v <> 0 then
  begin
    TCommObject(Arg5).Dispatch3(TFields14(Arg5).v);
    TCommObject(Arg5).Dispatch2(TFields14(Arg5).v);
  end
  else if TFields35(Arg5).v = 0 then
  begin
    AnceOfUpdateAnceOf11(Byte(Arg5));
    TCommObject(Arg5).Dispatch3(TFields14(Arg5).v);
    TCommObject(Arg5).Dispatch2(TFields14(Arg5).v);
  end
  else
  begin
    AnceOfUpdateAnceOf5(0, Byte(Arg5));
    if TFields35(Arg5).v = 1 then
    begin
      ClearAnceOf(2, 0, Byte(Arg5));
    end
    else
    begin
      ClearAnceOf(3, 0, Byte(Arg5));
    end;
    AnceOfUpdateAnceOf11(Byte(Arg5));
    TCommObject(Arg5).Dispatch3(TFields14(Arg5).v);
    TCommObject(Arg5).Dispatch2(TFields14(Arg5).v);
    AnceOfUpdateAnceOf6(0, Byte(Arg5));
    TFields35(Arg5).v := 0;
  end;
end;

{$F+}
procedure AnceOfUpdateAnceOf14(var Arg5);
begin
  case TFields14(Arg5).v of
    27:
      begin
        TFields34(Arg5).v := 1;
        TFields37(Arg5).v.InitObjeTyp7;
      end;
    13, 8, 9, 7, 5:
      begin
        TCommObject(Arg5).Dispatch4(TFields14(Arg5).v);
        if TFields14(Arg5).v = 9 then
        begin
          TCommObject(Arg5).Dispatch2(9);
        end;
      end;
    10, 12, 11:
      begin
        if TFields25(Arg5).v <> 0 then
        begin
          TCommObject(Arg5).Dispatch33(TFields14(Arg5).v);
        end;
        if TFields24(Arg5).v <> 0 then
        begin
          TCommObject(Arg5).Dispatch4(13);
        end;
        TCommObject(Arg5).Dispatch4(10);
        TCommObject(Arg5).Dispatch2(10);
      end;
    15:
      begin
        ClearAnceOf(0, 0, Byte(Arg5));
      end;
    14:
      begin
        ClearAnceOf(1, 0, Byte(Arg5));
      end;
    24, 26:
      begin
        TFields34(Arg5).v := 0;
        if TFields14(Arg5).v = 26 then
        begin
          TCommObject(Arg5).Dispatch3(177);
        end;
      end;
  end;
end;

{$F+}
procedure AnceOfUpdateAnceOf15(var Arg5);
begin
  case TFields14(Arg5).v of
    91:
      begin
        TFields34(Arg5).v := 2;
        Exit;
      end;
    68:
      begin
        TCommObject(Arg5).Dispatch7(3, 1, 1);
      end;
    69:
      begin
        TCommObject(Arg5).Dispatch7(0, 255, 0);
        TCommObject(Arg5).Dispatch7(3, 1, 1);
      end;
    72:
      begin
        TCommObject(Arg5).Dispatch12;
      end;
    77:
      begin
        TCommObject(Arg5).Dispatch7(2, 1, 1);
      end;
    78:
      begin
        TFields35(Arg5).v := 1;
      end;
    79:
      begin
        TFields35(Arg5).v := 2;
      end;
    80:
      begin
        if TFields7(Arg5).v = 1 then
        begin
          AnceOfUpdateAnceOf23(Byte(Arg5));
          TFields34(Arg5).v := 10;
          Exit;
        end;
      end;
    92:
      begin
        if TFields7(Arg5).v = 1 then
        begin
          AnceOfUpdateAnceOf24(Byte(Arg5));
        end;
      end;
    61:
      begin
        TFields20(Arg5).v := 1;
      end;
    62:
      begin
        TFields20(Arg5).v := 0;
      end;
    55:
      begin
        with TFields39(Arg5).v do
        begin
          TCommObject(Arg5).Dispatch9(FieldValue, FieldValue2);
          TCommObject(Arg5).Dispatch11(FieldValue7, FieldValue3, FieldValue4, FieldValue5, FieldValue6);
          FieldValue8 := TFields35(Arg5).v;
          FieldValue9 := TFields17(Arg5).v;
          FieldValue10 := TFields18(Arg5).v;
          FieldValue11 := TFields19(Arg5).v;
        end;
      end;
    56:
      begin
        with TFields39(Arg5).v do
        begin
          TCommObject(Arg5).Dispatch8(FieldValue, FieldValue2);
          TCommObject(Arg5).Dispatch10(FieldValue7, FieldValue3, FieldValue4, FieldValue5, FieldValue6);
          TFields35(Arg5).v := FieldValue8;
          TFields17(Arg5).v := FieldValue9;
          TFields18(Arg5).v := FieldValue10;
          TFields19(Arg5).v := FieldValue11;
        end;
      end;
    90:
      begin
        AnceOfUpdateAnceOf4(Byte(Arg5));
      end;
    99:
      begin
        AnceOfUpdateAnceOf9(TFields7(Arg5).v, Byte(Arg5));
      end;
    35:
      begin
        TFields34(Arg5).v := 3;
        Exit;
      end;
    32:
      begin
        if TFields7(Arg5).v = 1 then
        begin
          TFields34(Arg5).v := 4;
          Exit;
        end;
      end;
    40:
      begin
        TFields34(Arg5).v := 9;
        TFields36(Arg5).v := 0;
        Exit;
      end;
    41:
      begin
        TFields34(Arg5).v := 9;
        TFields36(Arg5).v := 1;
        Exit;
      end;
    42:
      begin
        if TFields7(Arg5).v = 1 then
        begin
          TFields34(Arg5).v := 9;
          TFields36(Arg5).v := 2;
          Exit;
        end;
      end;
    43:
      begin
        if TFields7(Arg5).v = 1 then
        begin
          TFields34(Arg5).v := 9;
          TFields36(Arg5).v := 3;
          Exit;
        end;
      end;
    126:
      begin
        if TFields7(Arg5).v = 1 then
        begin
          ClearAnceOf(1, 1, Byte(Arg5));
        end;
      end;
    110:
      begin
        if TFields7(Arg5).v = 1 then
        begin
          ClearAnceOf(2, 0, Byte(Arg5));
        end;
      end;
    125:
      begin
        if TFields7(Arg5).v = 1 then
        begin
          ClearAnceOf(2, 1, Byte(Arg5));
        end;
      end;
    111:
      begin
        if TFields7(Arg5).v = 1 then
        begin
          ClearAnceOf(3, 0, Byte(Arg5));
        end;
      end;
    124:
      begin
        if TFields7(Arg5).v = 1 then
        begin
          ClearAnceOf(3, 1, Byte(Arg5));
        end;
      end;
  end;
  TFields34(Arg5).v := 0;
end;

{$F+}
procedure AnceOfUpdateAnceOf16(var Arg5);
begin
  case TFields14(Arg5).v of
    70:
      begin
        TFields28(Arg5).v := 0;
      end;
    71:
      begin
        TFields28(Arg5).v := 1;
      end;
  end;
  TFields34(Arg5).v := 0;
end;

{$F+}
procedure AnceOfUpdateAnceOf17(var Arg5);
var
  Temp6: Word;
  Num: Word;
  Temp7: TByteArray2;
  Value: Byte;
  Value2: Byte;
  Dispatch4: TStr11;
  Temp9: TStr21;
  Value4: Byte absolute Temp6;
  Value5: Byte absolute Num;
  Temp10: TStr10 absolute Dispatch4;
  Temp11: TStr20 absolute Temp9;
begin
  if GetObjeTyp7(TFields14(Arg5).v, TFields38(Arg5).v) = 0 then
  begin
    case TFields14(Arg5).v of
      109:
        begin
          AnceOfUpdateAnceOf12(Byte(Arg5));
        end;
      63:
        begin
          if TFields38(Arg5).v = 0 then
          begin
            TFields34(Arg5).v := 6;
            Exit;
          end;
        end;
      64:
        begin
          if TFields7(Arg5).v <> 0 then
          begin
            Temp6 := ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v);
            if Temp6 = 0 then
            begin
              Temp6 := 1;
            end;
            TCommObject(Arg5).Dispatch17(Value4);
          end;
        end;
      65:
        begin
          Temp6 := ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v);
          if Temp6 = 0 then
          begin
            Temp6 := 1;
          end;
          TCommObject(Arg5).Dispatch7(2, Value4, 0);
        end;
      66:
        begin
          Temp6 := ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v);
          if Temp6 = 0 then
          begin
            Temp6 := 1;
          end;
          TCommObject(Arg5).Dispatch7(3, Value4, 0);
        end;
      67:
        begin
          Temp6 := ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v);
          if Temp6 = 0 then
          begin
            Temp6 := 1;
          end;
          TCommObject(Arg5).Dispatch7(1, Value4, 0);
        end;
      68:
        begin
          Temp6 := ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v);
          if Temp6 = 0 then
          begin
            Temp6 := 1;
          end;
          TCommObject(Arg5).Dispatch7(0, Value4, 0);
        end;
      72, 102:
        begin
          Temp6 := ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v);
          if Temp6 = 0 then
          begin
            Temp6 := 1;
          end;
          Num := ObjeTyp7GetObjeTyp7(2, TFields38(Arg5).v);
          if Num = 0 then
          begin
            Num := 1;
          end;
          TCommObject(Arg5).Dispatch8(Value5, Value4);
        end;
      74:
        begin
          case ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v) of
            0:
              begin
                TCommObject(Arg5).Dispatch20(2);
              end;
            1:
              begin
                TCommObject(Arg5).Dispatch20(1);
              end;
            2:
              begin
                TCommObject(Arg5).Dispatch20(0);
              end;
          end;
        end;
      75:
        begin
          case ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v) of
            0:
              begin
                TCommObject(Arg5).Dispatch19(2);
              end;
            1:
              begin
                TCommObject(Arg5).Dispatch19(1);
              end;
            2:
              begin
                TCommObject(Arg5).Dispatch19(0);
              end;
          end;
        end;
      76:
        begin
          if TFields7(Arg5).v <> 0 then
          begin
            Temp6 := ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v);
            if Temp6 = 0 then
            begin
              Temp6 := 1;
            end;
            TCommObject(Arg5).Dispatch15(Value4);
          end;
        end;
      77:
        begin
          if TFields7(Arg5).v <> 0 then
          begin
            Temp6 := ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v);
            if Temp6 = 0 then
            begin
              Temp6 := 1;
            end;
            TCommObject(Arg5).Dispatch16(Value4);
          end;
        end;
      80:
        begin
          if TFields7(Arg5).v <> 0 then
          begin
            Temp6 := ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v);
            if Temp6 = 0 then
            begin
              Temp6 := 1;
            end;
            TCommObject(Arg5).Dispatch18(Value4);
          end;
        end;
      88:
        begin
          if TFields7(Arg5).v <> 0 then
          begin
            Temp6 := ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v);
            if Temp6 = 0 then
            begin
              Temp6 := 1;
            end;
            TCommObject(Arg5).Dispatch21(Value4);
          end;
        end;
      114:
        begin
          TCommObject(Arg5).Dispatch14(ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v), ObjeTyp7GetObjeTyp7(2, TFields38(
  Arg5).v));
        end;
      103:
        begin
          case ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v) of
            0:
              begin
                TCommObject(Arg5).Dispatch13(0);
              end;
            3:
              begin
                TCommObject(Arg5).Dispatch13(1);
              end;
          end;
        end;
      104:
        begin
          case ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v) of
            4:
              begin
                if TFields7(Arg5).v = 1 then
                begin
                  TFields22(Arg5).v := 1;
                end;
              end;
            12:
              begin
                if TFields7(Arg5).v = 1 then
                begin
                  TFields23(Arg5).v := 0;
                end;
              end;
            20:
              begin
                TFields24(Arg5).v := 1;
              end;
          end;
        end;
      108:
        begin
          case ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v) of
            4:
              begin
                if TFields7(Arg5).v = 1 then
                begin
                  TFields22(Arg5).v := 0;
                end;
              end;
            12:
              begin
                if TFields7(Arg5).v = 1 then
                begin
                  TFields23(Arg5).v := 1;
                end;
              end;
            20:
              begin
                TFields24(Arg5).v := 0;
              end;
          end;
        end;
      99:
        begin
          if ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v) = 0 then
          begin
            AnceOfUpdateAnceOf4(Byte(Arg5));
          end;
        end;
      105:
        begin
          if TFields7(Arg5).v = 1 then
          begin
            TCommObject(Arg5).Dispatch31;
          end;
        end;
      110:
        begin
          case ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v) of
            5:
              begin
                TCommObject(Arg5).Dispatch(#27'[0n');
              end;
            6:
              begin
                TCommObject(Arg5).Dispatch9(Value, Value2);
                Str(Value2, Temp10);                                  { Convert the number to text. }
                Temp11 := #27'['+Dispatch4;
                Str(Value, Temp10);
                Temp11 := Temp9+';'+Dispatch4+'R';
                TCommObject(Arg5).Dispatch(Temp9);
              end;
            15:
              begin
                if TFields7(Arg5).v = 1 then
                begin
                  if TCommObject(Arg5).Dispatch30 <> 0 then
                  begin
                    TCommObject(Arg5).Dispatch(#27'[?10n');
                  end
                  else
                  begin
                    TCommObject(Arg5).Dispatch(#27'[?11n');
                  end;
                end;
              end;
            25:
              begin
                if TFields7(Arg5).v = 1 then
                begin
                  if TFields32(Arg5).v <> 0 then
                  begin
                    TCommObject(Arg5).Dispatch(#27'[?21n');
                  end
                  else
                  begin
                    TCommObject(Arg5).Dispatch(#27'[?20n');
                  end;
                end;
              end;
            26:
              begin
                if TFields7(Arg5).v = 1 then
                begin
                  case TFields33(Arg5).v of
                    0:
                      begin
                        TCommObject(Arg5).Dispatch(#27'[?27;0n');
                      end;
                    1:
                      begin
                        TCommObject(Arg5).Dispatch(#27'[?27;1n');
                      end;
                    2:
                      begin
                        TCommObject(Arg5).Dispatch(#27'[?27;2n');
                      end;
                    3:
                      begin
                        TCommObject(Arg5).Dispatch(#27'[?27;3n');
                      end;
                    4:
                      begin
                        TCommObject(Arg5).Dispatch(#27'[?27;4n');
                      end;
                    5:
                      begin
                        TCommObject(Arg5).Dispatch(#27'[?27;5n');
                      end;
                    6:
                      begin
                        TCommObject(Arg5).Dispatch(#27'[?27;6n');
                      end;
                    7:
                      begin
                        TCommObject(Arg5).Dispatch(#27'[?27;7n');
                      end;
                    8:
                      begin
                        TCommObject(Arg5).Dispatch(#27'[?27;8n');
                      end;
                    9:
                      begin
                        TCommObject(Arg5).Dispatch(#27'[?27;9n');
                      end;
                    10:
                      begin
                        TCommObject(Arg5).Dispatch(#27'[?27;10n');
                      end;
                    11:
                      begin
                        TCommObject(Arg5).Dispatch(#27'[?27;11n');
                      end;
                    12:
                      begin
                        TCommObject(Arg5).Dispatch(#27'[?27;12n');
                      end;
                    13:
                      begin
                        TCommObject(Arg5).Dispatch(#27'[?27;13n');
                      end;
                    14:
                      begin
                        TCommObject(Arg5).Dispatch(#27'[?27;14n');
                      end;
                    15:
                      begin
                        TCommObject(Arg5).Dispatch(#27'[?27;15n');
                      end;
                  end;
                end;
              end;
          end;
        end;
      120:
        begin
          if TFields7(Arg5).v = 0 then
          begin
            Temp6 := ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v);
            if (Temp6 = 0) or (Temp6 = 1) then
            begin
              TCommObject(Arg5).Dispatch(#27'[3;1;1;64;64;1;0x');
            end;
          end;
        end;
      33:
        begin
          if (TFields7(Arg5).v = 1) and (TFields38(Arg5).v = 0) then
          begin
            TFields34(Arg5).v := 8;
            Exit;
          end;
        end;
      34:
        begin
          TFields34(Arg5).v := 5;
          Exit;
        end;
      62:
        begin
          if TFields7(Arg5).v = 1 then
          begin
            TFields34(Arg5).v := 7;
            Exit;
          end;
        end;
      121:
        begin
          if (TFields7(Arg5).v = 0) and (ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v) = 2) and (ObjeTyp7GetObjeTyp7(2,
  TFields38(Arg5).v) = 0)
then
          begin
            AnceOfUpdateAnceOf9(0, Byte(Arg5));
          end;
        end;
    end;
    TFields34(Arg5).v := 0;
  end;
end;

{$F+}
procedure AnceOfUpdateAnceOf18(var Arg5);
begin
  case TFields14(Arg5).v of
    112:
      begin
        case ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v) of
          61:
            begin
              TFields7(Arg5).v := 0;
              TFields28(Arg5).v := 0;
            end;
          62:
            begin
              case ObjeTyp7GetObjeTyp7(2, TFields38(Arg5).v) of
                0, 2:
                  begin
                    TFields7(Arg5).v := 1;
                    TFields28(Arg5).v := 1;
                  end;
                1:
                  begin
                    TFields7(Arg5).v := 1;
                    TFields28(Arg5).v := 0;
                  end;
              end;
            end;
        end;
      end;
    113:
      begin
        case ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v) of
          0:
            begin
              TCommObject(Arg5).Dispatch29;
            end;
          1:
            begin
              TFields19(Arg5).v := 1;
            end;
          2:
            begin
              TFields19(Arg5).v := 0;
            end;
        end;
      end;
  end;
  TFields34(Arg5).v := 0;
end;

{$F+}
procedure AnceOfUpdateAnceOf19(var Arg5);
var
  Dispatch5: TStr23;
  Temp12: TStr20 absolute Dispatch5;
begin
  if GetObjeTyp7(TFields14(Arg5).v, TFields38(Arg5).v) = 0 then
  begin
    case TFields14(Arg5).v of
      74:
        begin
          if TFields7(Arg5).v = 1 then
          begin
            case ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v) of
              0:
                begin
                  TCommObject(Arg5).Dispatch23(2);
                end;
              1:
                begin
                  TCommObject(Arg5).Dispatch23(1);
                end;
              2:
                begin
                  TCommObject(Arg5).Dispatch23(0);
                end;
            end;
          end;
        end;
      75:
        begin
          if TFields7(Arg5).v = 1 then
          begin
            case ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v) of
              0:
                begin
                  TCommObject(Arg5).Dispatch22(2);
                end;
              1:
                begin
                  TCommObject(Arg5).Dispatch22(1);
                end;
              2:
                begin
                  TCommObject(Arg5).Dispatch22(0);
                end;
            end;
          end;
        end;
      104:
        begin
          case ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v) of
            1:
              begin
                TFields21(Arg5).v := 0;
              end;
            3:
              begin
                TCommObject(Arg5).Dispatch25(132);
                AnceOfUpdateAnceOf10(Byte(Arg5));
              end;
            6:
              begin
                TFields17(Arg5).v := 1;
              end;
            7:
              begin
                TFields18(Arg5).v := 1;
              end;
            18:
              begin
                if TFields7(Arg5).v = 1 then
                begin
                  TFields26(Arg5).v := 1;
                end;
              end;
            19:
              begin
                if TFields7(Arg5).v = 1 then
                begin
                  TFields27(Arg5).v := 0;
                end;
              end;
            25:
              begin
                if TFields7(Arg5).v = 1 then
                begin
                  TCommObject(Arg5).Dispatch26(1);
                end;
              end;
          end;
        end;
      105:
        begin
          if (TFields7(Arg5).v = 1) and (ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v) = 1) then
          begin
            TCommObject(Arg5).Dispatch33(10);
          end;
        end;
      108:
        begin
          case ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v) of
            1:
              begin
                TFields21(Arg5).v := 1;
              end;
            2:
              begin
                TCommObject(Arg5).Dispatch24;
              end;
            3:
              begin
                TCommObject(Arg5).Dispatch25(80);
                AnceOfUpdateAnceOf10(Byte(Arg5));
              end;
            6:
              begin
                TFields17(Arg5).v := 0;
              end;
            7:
              begin
                TFields18(Arg5).v := 0;
              end;
            18:
              begin
                if TFields7(Arg5).v = 1 then
                begin
                  TFields26(Arg5).v := 0;
                end;
              end;
            19:
              begin
                if TFields7(Arg5).v = 1 then
                begin
                  TFields27(Arg5).v := 1;
                end;
              end;
            25:
              begin
                if TFields7(Arg5).v = 1 then
                begin
                  TCommObject(Arg5).Dispatch26(0);
                end;
              end;
          end;
        end;
      110:
        begin
          if TFields7(Arg5).v = 1 then
          begin
            case ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v) of
              15:
                begin
                  TCommObject(Arg5).Dispatch(#27'[?13n');
                end;
              25:
                begin
                  TCommObject(Arg5).Dispatch(#27'[?21n');
                end;
              26:
                begin
                  Str(TFields33(Arg5).v, Temp12);                     { Convert the number to text. }
                  TCommObject(Arg5).Dispatch(#27'[?27;'+Dispatch5+'n');
                end;
            end;
          end;
        end;
    end;
    TFields34(Arg5).v := 0;
  end;
end;

{$F+}
procedure AnceOfUpdateAnceOf20(var Arg5);
var
  Temp5: TByteArray1;
begin
  if GetObjeTyp7(TFields14(Arg5).v, TFields38(Arg5).v) = 0 then
  begin
    if TFields14(Arg5).v = 99 then
    begin
      TCommObject(Arg5).Dispatch(#27'[>1;10;0c');
    end;
    TFields34(Arg5).v := 0;
  end;
end;

{$F+}
procedure AnceOfUpdateAnceOf21(var Arg5);
begin
  case TFields14(Arg5).v of
    66:
      begin
        AnceOfUpdateAnceOf8(TFields36(Arg5).v, 0, Byte(Arg5));
      end;
    60:
      begin
        if TFields7(Arg5).v = 1 then
        begin
          AnceOfUpdateAnceOf8(TFields36(Arg5).v, 2, Byte(Arg5));
        end;
      end;
    48:
      begin
        AnceOfUpdateAnceOf8(TFields36(Arg5).v, 1, Byte(Arg5));
      end;
    65:
      begin
        AnceOfUpdateAnceOf8(TFields36(Arg5).v, 3, Byte(Arg5));
      end;
    52:
      begin
        AnceOfUpdateAnceOf8(TFields36(Arg5).v, 4, Byte(Arg5));
      end;
    53, 67:
      begin
        AnceOfUpdateAnceOf8(TFields36(Arg5).v, 5, Byte(Arg5));
      end;
    82:
      begin
        AnceOfUpdateAnceOf8(TFields36(Arg5).v, 6, Byte(Arg5));
      end;
    81:
      begin
        AnceOfUpdateAnceOf8(TFields36(Arg5).v, 7, Byte(Arg5));
      end;
    75:
      begin
        AnceOfUpdateAnceOf8(TFields36(Arg5).v, 8, Byte(Arg5));
      end;
    89:
      begin
        AnceOfUpdateAnceOf8(TFields36(Arg5).v, 9, Byte(Arg5));
      end;
    69, 54:
      begin
        AnceOfUpdateAnceOf8(TFields36(Arg5).v, 10, Byte(Arg5));
      end;
    90:
      begin
        AnceOfUpdateAnceOf8(TFields36(Arg5).v, 11, Byte(Arg5));
      end;
    72, 55:
      begin
        AnceOfUpdateAnceOf8(TFields36(Arg5).v, 12, Byte(Arg5));
      end;
    61:
      begin
        AnceOfUpdateAnceOf8(TFields36(Arg5).v, 13, Byte(Arg5));
      end;
  end;
  TFields36(Arg5).v := 0;
  TFields34(Arg5).v := 0;
end;

{$F+}
procedure AnceOfUpdateAnceOf22(var Arg5);
begin
  case TFields14(Arg5).v of
    51..54:
      begin
        TCommObject(Arg5).Dispatch28(TFields14(Arg5).v);
      end;
    56:
      begin
        TCommObject(Arg5).Dispatch27(69);
      end;
  end;
  TFields34(Arg5).v := 0;
end;

{$F+}
procedure AnceOfUpdateAnceOf23(var Arg5);
begin
  TFields40(Arg5).v := 0;
  TFields41(Arg5).v := 0;
end;

{$F+}
function AnceOfGetAnceOf(Arg3: String; var Arg5): Byte;
var
  Value6: Byte;
  Temp13: TByteArray1;
  Value7: Byte absolute Arg3;
  Temp14: TFields29 absolute Arg3;
  Temp15: TFields16 absolute Arg3;
begin
  if Value7 <> 2 then
  begin
    Byte(Arg5) := 0;
    AnceOfGetAnceOf := 0;
  end
  else
  begin
    if Temp14.v in [48..57] then
    begin
      Value6 := Temp14.v - 48;
    end
    else
    begin
      Value6 := Temp14.v - 65 + 10;
    end;
    if Temp15.v in [48..57] then
    begin
      Value6 := Value6 or (Temp15.v - 48) shl 4;
    end
    else
    begin
      Value6 := Value6 or (Temp15.v - 65 + 10) shl 4;
    end;
    Byte(Arg5) := Value6;
    AnceOfGetAnceOf := 1;
  end;
end;

{$F+}
procedure AnceOfUpdateAnceOf24(var Arg5);
var
  Temp5: Byte;
  Temp16: TStr128;
  Value8: Byte;
  Temp17: TByteArray257;
  Value9: Byte;
  Temp18: TByteArray3;
  Value10: Byte absolute Temp16;
  Idx: Integer absolute Temp18;
  Num2: Word absolute Temp18;
  Value11: Byte absolute Temp17;
  TextBuf: String absolute Temp17;
begin
  Temp5 := 1;
  Value10 := 0;
  while (Temp5 <= TFields40(Arg5).v) and (TFields42(Arg5).v[Temp5] <> 47) do
  begin
    Temp16 := Temp16+Chr(TFields42(Arg5).v[Temp5]);
    Inc(Temp5);
  end;
  if Value10 <> 0 then
  begin
    Val(Temp16, Value8, Idx);                                         { Read the number and return the error position. }
    if Num2 = 0 then
    begin
      Value10 := 0;
      Value11 := 0;
      while Temp5 < TFields40(Arg5).v do
      begin
        Inc(Temp5);
        Temp16 := Temp16+Chr(TFields42(Arg5).v[Temp5]);
        if Value10 = 2 then
        begin
          if AnceOfGetAnceOf(Temp16, Value9) = 0 then
          begin
            Exit;
          end;
          TextBuf := TextBuf+Chr(Value9);
          Value10 := 0;
        end;
      end;
      TCommObject(Arg5).Dispatch35(Value8, Value11);
    end;
  end;
end;

{$F+}
procedure UppercaseAnceOf(var Arg5);
var
  Temp5: Boolean;
  Temp6: TByteArray1;
  Value12: Byte absolute Temp5;
begin
  if TFields32(Arg5).v <> 0 then
  begin
    Exit;
  end;
  if TFields41(Arg5).v = 0 then
  begin
    if GetObjeTyp7(TFields14(Arg5).v, TFields38(Arg5).v) <> 0 then
    begin
      Exit;
    end;
    if TFields14(Arg5).v = 124 then
    begin
      Temp5 := ObjeTyp7GetObjeTyp7(1, TFields38(Arg5).v) = 0;
      TFields43(Arg5).v := ObjeTyp7GetObjeTyp7(2, TFields38(Arg5).v) = 0;
      if Value12 <> 0 then
      begin
        TCommObject(Arg5).Dispatch34(1);
      end;
      TFields41(Arg5).v := 1;
    end
    else
    begin
      TFields34(Arg5).v := 0;
    end;
  end
  else
  begin
    TFields14(Arg5).v := Byte(UpCase(Char(TFields14(Arg5).v)));       { Convert the character to upper case. }
    if TFields14(Arg5).v in [47..57, 59, 65..70] then
    begin
      if TFields14(Arg5).v = 59 then
      begin
        AnceOfUpdateAnceOf24(Byte(Arg5));
        TFields40(Arg5).v := 0;
      end
      else
      begin
        TFields44(Arg5).v := TFields44(Arg5).v+Chr(TFields14(Arg5).v);
      end;
    end
    else
    begin
      TFields34(Arg5).v := 0;
    end;
  end;
end;

{$F+}
procedure AnceOfUpdateAnceOf25(var Arg5);
begin
  if TFields14(Arg5).v = 112 then
  begin
    TFields22(Arg5).v := 0;
    TFields18(Arg5).v := 0;
    TFields20(Arg5).v := 0;
    TFields21(Arg5).v := 1;
    TFields17(Arg5).v := 0;
    TFields29(Arg5).v := 1;
    TFields30(Arg5).v := 24;
    TFields34(Arg5).v := 0;
    TFields35(Arg5).v := 0;
    TFields36(Arg5).v := 0;
    TFields37(Arg5).v.InitObjeTyp7;
    AnceOfUpdateAnceOf7(Byte(Arg5));
    TCommObject(Arg5).Dispatch26(1);
    AnceOfUpdateAnceOf10(Byte(Arg5));
  end;
end;

{$F+}
procedure AnceOfUpdateAnceOf26(Arg3: Byte; var Arg5);
begin
  if TFields31(Arg5).v = 0 then
  begin
    case TFields7(Arg5).v of
      0:
        begin
          Arg3 := Arg3 and 127;
        end;
      1:
        begin
          if (Arg3 >= 128) and (Arg3 <= 159) then
          begin
            AnceOfUpdateAnceOf26(27, Byte(Arg5));
            Dec(Arg3, 64);
          end;
        end;
    end;
  end;
  TFields15(Arg5).v := TFields14(Arg5).v;
  TFields14(Arg5).v := Arg3;
  if Arg3 < 32 then
  begin
    AnceOfUpdateAnceOf14(Byte(Arg5));
  end
  else
  begin
    case TFields34(Arg5).v of
      0:
        begin
          AnceOfUpdateAnceOf13(Byte(Arg5));
        end;
      2:
        begin
          AnceOfUpdateAnceOf17(Byte(Arg5));
        end;
      1:
        begin
          AnceOfUpdateAnceOf15(Byte(Arg5));
        end;
      3:
        begin
          AnceOfUpdateAnceOf22(Byte(Arg5));
        end;
      4:
        begin
          AnceOfUpdateAnceOf16(Byte(Arg5));
        end;
      5:
        begin
          AnceOfUpdateAnceOf18(Byte(Arg5));
        end;
      6:
        begin
          AnceOfUpdateAnceOf19(Byte(Arg5));
        end;
      7:
        begin
          AnceOfUpdateAnceOf20(Byte(Arg5));
        end;
      9:
        begin
          AnceOfUpdateAnceOf21(Byte(Arg5));
        end;
      10:
        begin
          UppercaseAnceOf(Byte(Arg5));
        end;
      8:
        begin
          AnceOfUpdateAnceOf25(Byte(Arg5));
        end;
    end;
  end;
end;

end.
