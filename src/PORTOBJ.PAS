{ Com-port objects. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit PortObj;
interface
uses Imports;
type
  TObjectView3 = object
    Fields: record case byte of  { fields }
      255: (x: array[0..840] of byte);  { raw bytes of TObjectView3 }
      0: (DataView: TFields);  { data view }
      1: (DataValue: byte);  { data value }
    end;
    constructor InitPortObj(Arg8: byte; Arg9: byte);
  end;
  TObjectView4 = object
    Fields: record case byte of  { fields }
      255: (x: array[0..840] of byte);  { raw bytes of TObjectView4 }
    end;
    destructor UpdatePortObj2;
  end;
procedure UpdatePortObj(var Arg7; Arg10: word; Arg6: byte);
procedure PortObjUpdatePortObj(Arg7: byte; var Arg6);
procedure PortObjUpdatePortObj2(Arg11: byte; Arg12: byte; Arg8: byte; Arg9: byte; Arg7: byte; var Arg6);
procedure PortObjUpdatePortObj3(var Arg13; var Arg14; var Arg11; var Arg8; var Arg7; var Arg6);
procedure PortObjUpdatePortObj4(var Arg6);
procedure PortObjUpdatePortObj5(Arg7: shortint; var Arg6);
procedure PortObjUpdatePortObj6(Arg7: shortint; var Arg6);
procedure PortObjUpdatePortObj7(var Arg6);
procedure PortObjUpdatePortObj8(Arg9: shortint; Arg7: byte; var Arg6);
procedure ClearPortObj(Arg9: shortint; Arg7: shortint; var Arg6);
procedure PortObjUpdatePortObj9(Arg7: byte; var Arg6);
procedure PortObjUpdatePortObj10(var Arg6);
procedure PortObjUpdatePortObj11(var Arg6);
function GetPortObj(var Arg6): shortint;
procedure PortObjUpdatePortObj12(var Arg6);
procedure PortObjUpdatePortObj13(var Arg6);
procedure PortObjUpdatePortObj14(var Arg6);
procedure PortObjUpdatePortObj15(var Arg6);
procedure PortObjUpdatePortObj16(var Arg6);
procedure PortObjUpdatePortObj17(var Arg6);
procedure PortObjUpdatePortObj18(var Arg6);
procedure PortObjUpdatePortObj19(var Arg6);
procedure PortObjUpdatePortObj20(var Arg6);
procedure PortObjUpdatePortObj21(var Arg6);
procedure PortObjUpdatePortObj22(var Arg6);
procedure PortObjUpdatePortObj23(var Arg6);
function PortObjGetPortObj(Arg7: string; var Arg6): boolean;
procedure PortObjUpdatePortObj24(var Arg6);
procedure UppercasePortObj(var Arg6);
procedure PortObjUpdatePortObj25(var Arg6);
procedure PortObjUpdatePortObj26(Arg7: byte; var Arg6);
implementation

{ Fill the destination with bytes from AL. }
procedure UpdatePortObj(var Arg7; Arg10: word; Arg6: byte); assembler;

  asm
    mov cx,word ptr Arg10
    jcxz @Branch1
    les di,dword ptr Arg7
    mov al,byte ptr Arg6
    cld
  @Branch2:
    stosb
    inc al
    loop @Branch2
  @Branch1:
  end;


{ Initialize the TObjectView3 instance. }
constructor TObjectView3.InitPortObj(Arg8: byte; Arg9: byte);

begin
  Fields.DataView.f := Arg9;
  PortObjUpdatePortObj9(Arg8, Fields.DataValue);
end;


{ Run cleanup for the TObjectView4 instance. }
destructor TObjectView4.UpdatePortObj2;

begin
end;


{ Leave state unchanged; this entry has an empty body. }
procedure PortObjUpdatePortObj(Arg7: byte; var Arg6);

begin
end;


{ Leave state unchanged; this entry has an empty body. }
procedure PortObjUpdatePortObj2(Arg11: byte; Arg12: byte; Arg8: byte; Arg9: byte; Arg7: byte; var Arg6);

begin
end;


{ Leave state unchanged; this entry has an empty body. }
procedure PortObjUpdatePortObj3(var Arg13; var Arg14; var Arg11; var Arg8; var Arg7; var Arg6);

begin
end;


{ Call PObjectView. }
procedure PortObjUpdatePortObj4(var Arg6);

begin
  case TFields2(Arg6).f of
    0: begin
      PObjectView(@Arg6)^.Dispatch(#27'[?1;2c');
    end;
    1: begin
      PObjectView(@Arg6)^.Dispatch(#27'[?1;0c');
    end;
    2: begin
      PObjectView(@Arg6)^.Dispatch(#27'[?1;6c');
    end;
    3: begin
      PObjectView(@Arg6)^.Dispatch(#27'[?62;1;2;6;9;14c');
    end;
  end;
end;


{ Call TFields3. }
procedure PortObjUpdatePortObj5(Arg7: shortint; var Arg6);

begin
  TFields3(Arg6).f[Arg7] := TFields4(Arg6).f[Arg7];
end;


{ Call ClearPortObj. }
procedure PortObjUpdatePortObj6(Arg7: shortint; var Arg6);

begin
  ClearPortObj(TFields3(Arg6).f[Arg7], Arg7, byte(Arg6));
end;


{ Call UpdatePortObj and PortObjUpdatePortObj8. }
procedure PortObjUpdatePortObj7(var Arg6);

begin
  UpdatePortObj(TFields5(Arg6).f, 256, 0);
  UpdatePortObj(TFields6(Arg6).f, 256, 0);
  PortObjUpdatePortObj8(0, 0, byte(Arg6));
  if TFields7(Arg6).f<>0 then begin
    PortObjUpdatePortObj8(1, 2, byte(Arg6));
  end else begin
    PortObjUpdatePortObj8(1, 1, byte(Arg6));
  end;
  PortObjUpdatePortObj8(2, 1, byte(Arg6));
  PortObjUpdatePortObj8(3, 0, byte(Arg6));
  ClearPortObj(0, 0, byte(Arg6));
  ClearPortObj(1, 1, byte(Arg6));
  TFields8(Arg6).f := TFields9(Arg6).f;
end;


{ Call TFields10. }
procedure PortObjUpdatePortObj8(Arg9: shortint; Arg7: byte; var Arg6);

begin
  TFields10(Arg6).f[Arg9] := Arg7;
end;


{ Dispatch on Temp2 and call TFields13, UpdatePortObj. }
procedure ClearPortObj(Arg9: shortint; Arg7: shortint; var Arg6);
var
  Flag: byte;  { TFields14 result }
  Temp: byte;
  Addr: pointer;  { argument to PByte }
  Temp2: shortint;  { TFields11 result }

begin
  Temp2 := TFields11(Arg6).f[Arg9];
  Addr := VtAsciiPtrView[TFields12(Arg6).f][Temp2];
  Flag := VtHighBitView[Arg7];
  TFields13(Arg6).f[Arg7] := Arg9;
  UpdatePortObj(TFields14(Arg6).f[Flag+32], 96, 32);
  case Temp2 of
    1: begin
      move(PByte(Addr)^, TFields14(Arg6).f[Flag+96], 32);             { Copy the data to the destination. }
      TFields14(Arg6).f[Flag+95] := 32;
    end;
    2: begin
      move(PByte(Addr)^, TFields14(Arg6).f[Flag+32], 96);
    end;
  else
    if Temp2<>0 then begin
      for Temp := 0 to 11 do begin
        TFields14(Arg6).f[Flag+VtNationalKeysView[Temp]] := PByteArray2(Addr)^[Temp];
      end;
    end;
  end;
  fillchar(TFields6(Arg6).f, 256, 0);                                 { Initialise the work area. }
  UpdatePortObj(TFields6(Arg6).f, 33, 0);
  for Temp := 33 to 255 do begin
    Flag := TFields14(Arg6).f[Temp];
    if (Flag in [33..126, 128..254]) and (TFields15(Arg6).f[Flag]=0) then begin
      TFields15(Arg6).f[Flag] := Temp;
    end;
  end;
end;


{ Call TFields7 and TFields16. }
procedure PortObjUpdatePortObj9(Arg7: byte; var Arg6);

begin
  TFields7(Arg6).f := Arg7;
  TFields16(Arg6).f := 0;
  TFields17(Arg6).f := 0;
  byte(Arg6) := 0;
  TFields18(Arg6).f := 0;
  TFields19(Arg6).f := 0;
  TFields20(Arg6).f := 0;
  TFields21(Arg6).f := 0;
  TFields22(Arg6).f := 0;
  TFields23(Arg6).f := 1;
  TFields24(Arg6).f := 0;
  TFields25(Arg6).f := 0;
  TFields26(Arg6).f := 0;
  TFields27(Arg6).f := 0;
  TFields28(Arg6).f := 0;
  TFields29(Arg6).f := 0;
  TFields30(Arg6).f := 0;
  TFields31(Arg6).f := 1;
  TFields32(Arg6).f := 24;
  TFields33(Arg6).f := 0;
  TFields34(Arg6).f := 0;
  if Arg7=0 then begin
    TFields2(Arg6).f := 0;
  end else begin
    TFields2(Arg6).f := 3;
  end;
  TFields35(Arg6).f := 1;
  TFields36(Arg6).f := 0;
  TFields37(Arg6).f := 0;
  TFields38(Arg6).f := 0;
  PObjectView2(@TFields39(Arg6).f)^.InitObjBase;
  PortObjUpdatePortObj7(byte(Arg6));
end;


{ Call PObjectView and TFields31. }
procedure PortObjUpdatePortObj10(var Arg6);

begin
  PObjectView(@Arg6)^.Dispatch29;
  PObjectView(@Arg6)^.Dispatch20(0);
  PObjectView(@Arg6)^.Dispatch8(char(1), 1);
  TFields31(Arg6).f := 1;
  TFields32(Arg6).f := 24;
end;


{ Call TFields16. }
procedure PortObjUpdatePortObj11(var Arg6);

begin
  if TFields33(Arg6).f=0 then begin
    TFields16(Arg6).f := TFields14(Arg6).f[TFields16(Arg6).f];
  end;
end;


{ Return TFields7(Arg6).f. }
function GetPortObj(var Arg6): shortint;

begin
  GetPortObj := TFields7(Arg6).f;
end;


{ Call PObjectView. }
procedure PortObjUpdatePortObj12(var Arg6);
var
  Flag: byte;  { ObjBaseGetObjBase result }
  Temp: byte;  { ObjBaseGetObjBase2 result }
  Value: byte;

begin
  Temp := ObjBaseGetObjBase2(TFields39(Arg6).f);
  if Temp=0 then begin
    PObjectView(@Arg6)^.Dispatch6(0);
  end else begin
    case TFields7(Arg6).f of
      0: begin
        for Value := 1 to Temp do begin
          Flag := ObjBaseGetObjBase(Value, TFields39(Arg6).f);
          if Flag in [0..1, 4..5, 7] then begin
            PObjectView(@Arg6)^.Dispatch6(Flag);
          end;
        end;
      end;
      1: begin
        for Value := 1 to Temp do begin
          Flag := ObjBaseGetObjBase(Value, TFields39(Arg6).f);
          if Flag in [0..1, 4..5, 7, 22, 24..25, 27] then begin
            PObjectView(@Arg6)^.Dispatch6(Flag);
          end;
        end;
      end;
    end;
  end;
end;


{ Call PObjectView and TFields37. }
procedure PortObjUpdatePortObj13(var Arg6);

begin
  if TFields33(Arg6).f<>0 then begin
    PObjectView(@Arg6)^.Dispatch3(TFields16(Arg6).f);
    PObjectView(@Arg6)^.Dispatch2(TFields16(Arg6).f);
  end else if TFields37(Arg6).f=0 then begin
    PortObjUpdatePortObj11(byte(Arg6));
    PObjectView(@Arg6)^.Dispatch3(TFields16(Arg6).f);
    PObjectView(@Arg6)^.Dispatch2(TFields16(Arg6).f);
  end else begin
    PortObjUpdatePortObj5(0, byte(Arg6));
    if TFields37(Arg6).f=1 then begin
      ClearPortObj(2, 0, byte(Arg6));
    end else begin
      ClearPortObj(3, 0, byte(Arg6));
    end;
    PortObjUpdatePortObj11(byte(Arg6));
    PObjectView(@Arg6)^.Dispatch3(TFields16(Arg6).f);
    PObjectView(@Arg6)^.Dispatch2(TFields16(Arg6).f);
    PortObjUpdatePortObj6(0, byte(Arg6));
    TFields37(Arg6).f := 0;
  end;
end;


{ Call TFields36 and PObjectView2. }
procedure PortObjUpdatePortObj14(var Arg6);

begin
  case TFields16(Arg6).f of
    27: begin
      TFields36(Arg6).f := 1;
      PObjectView2(@TFields39(Arg6).f)^.InitObjBase;
    end;
    13, 8, 9, 7, 5: begin
      PObjectView(@Arg6)^.Dispatch4(TFields16(Arg6).f);
      if TFields16(Arg6).f=9 then begin
        PObjectView(@Arg6)^.Dispatch2(9);
      end;
    end;
    10, 12, 11: begin
      if TFields27(Arg6).f<>0 then begin
        PObjectView(@Arg6)^.Dispatch33(TFields16(Arg6).f);
      end;
      if TFields26(Arg6).f<>0 then begin
        PObjectView(@Arg6)^.Dispatch4(13);
      end;
      PObjectView(@Arg6)^.Dispatch4(10);
      PObjectView(@Arg6)^.Dispatch2(10);
    end;
    15: begin
      ClearPortObj(0, 0, byte(Arg6));
    end;
    14: begin
      ClearPortObj(1, 0, byte(Arg6));
    end;
    24, 26: begin
      TFields36(Arg6).f := 0;
      if TFields16(Arg6).f=26 then begin
        PObjectView(@Arg6)^.Dispatch3(177);
      end;
    end;
  end;
end;


{ Update FieldValue8, FieldValue9, FieldValue10 and call TFields36. }
procedure PortObjUpdatePortObj15(var Arg6);

begin
  case TFields16(Arg6).f of
    91: begin
      TFields36(Arg6).f := 2;
      exit;
    end;
    68: begin
      PObjectView(@Arg6)^.Dispatch7(3, 1, 1);
    end;
    69: begin
      PObjectView(@Arg6)^.Dispatch7(0, 255, 0);
      PObjectView(@Arg6)^.Dispatch7(3, 1, 1);
    end;
    72: begin
      PObjectView(@Arg6)^.Dispatch12;
    end;
    77: begin
      PObjectView(@Arg6)^.Dispatch7(2, 1, 1);
    end;
    78: begin
      TFields37(Arg6).f := 1;
    end;
    79: begin
      TFields37(Arg6).f := 2;
    end;
    80: begin
      if TFields7(Arg6).f=1 then begin
        PortObjUpdatePortObj23(byte(Arg6));
        TFields36(Arg6).f := 10;
        exit;
      end;
    end;
    92: begin
      if TFields7(Arg6).f=1 then begin
        PortObjUpdatePortObj24(byte(Arg6));
      end;
    end;
    61: begin
      TFields22(Arg6).f := 1;
    end;
    62: begin
      TFields22(Arg6).f := 0;
    end;
    55: begin
      with PView(@TFields40(Arg6).f)^ do begin
        PObjectView(@Arg6)^.Dispatch9(FieldValue, FieldValue2);
        PObjectView(@Arg6)^.Dispatch11(FieldValue3, FieldValue4, FieldValue5, FieldValue6, FieldValue7);
        FieldValue8 := TFields37(Arg6).f;
        FieldValue9 := TFields19(Arg6).f;
        FieldValue10 := TFields20(Arg6).f;
        FieldValue11 := TFields21(Arg6).f;
      end;
    end;
    56: begin
      with PView2(@TFields40(Arg6).f)^ do begin
        PObjectView(@Arg6)^.Dispatch8(char(FieldValue12), FieldValue13);
        PObjectView(@Arg6)^.Dispatch10(FieldValue14, FieldValue15, FieldValue16, FieldValue17, FieldValue18);
        TFields37(Arg6).f := FieldValue19;
        TFields19(Arg6).f := FieldValue20;
        TFields20(Arg6).f := FieldValue21;
        TFields21(Arg6).f := FieldValue22;
      end;
    end;
    90: begin
      PortObjUpdatePortObj4(byte(Arg6));
    end;
    99: begin
      PortObjUpdatePortObj9(TFields7(Arg6).f, byte(Arg6));
    end;
    35: begin
      TFields36(Arg6).f := 3;
      exit;
    end;
    32: begin
      if TFields7(Arg6).f=1 then begin
        TFields36(Arg6).f := 4;
        exit;
      end;
    end;
    40: begin
      TFields36(Arg6).f := 9;
      TFields38(Arg6).f := 0;
      exit;
    end;
    41: begin
      TFields36(Arg6).f := 9;
      TFields38(Arg6).f := 1;
      exit;
    end;
    42: begin
      if TFields7(Arg6).f=1 then begin
        TFields36(Arg6).f := 9;
        TFields38(Arg6).f := 2;
        exit;
      end;
    end;
    43: begin
      if TFields7(Arg6).f=1 then begin
        TFields36(Arg6).f := 9;
        TFields38(Arg6).f := 3;
        exit;
      end;
    end;
    126: begin
      if TFields7(Arg6).f=1 then begin
        ClearPortObj(1, 1, byte(Arg6));
      end;
    end;
    110: begin
      if TFields7(Arg6).f=1 then begin
        ClearPortObj(2, 0, byte(Arg6));
      end;
    end;
    125: begin
      if TFields7(Arg6).f=1 then begin
        ClearPortObj(2, 1, byte(Arg6));
      end;
    end;
    111: begin
      if TFields7(Arg6).f=1 then begin
        ClearPortObj(3, 0, byte(Arg6));
      end;
    end;
    124: begin
      if TFields7(Arg6).f=1 then begin
        ClearPortObj(3, 1, byte(Arg6));
      end;
    end;
  end;
  TFields36(Arg6).f := 0;
end;


{ Call TFields30 and TFields36. }
procedure PortObjUpdatePortObj16(var Arg6);

begin
  case TFields16(Arg6).f of
    70: begin
      TFields30(Arg6).f := 0;
    end;
    71: begin
      TFields30(Arg6).f := 1;
    end;
  end;
  TFields36(Arg6).f := 0;
end;


{ Update Temp, Temp7 and call PortObjUpdatePortObj12. }
procedure PortObjUpdatePortObj17(var Arg6);
var
  Temp: word;  { ObjBaseGetObjBase result }
  Num: word;
  Temp3: TStr3;  { temp3 }
  Temp4: TByteArray1;  { temp4 }
  Temp5: TStr10;  { temp5 }
  Temp6: TByteArray1;  { temp6 }
  Temp7: TStr20;  { argument to Dispatch }
  Value2: byte absolute Temp;
  Value3: byte absolute Num;
  Temp8: TFields18 absolute Temp3;
  Value4: byte absolute Temp3;

begin
  if not GetObjBase(char(TFields16(Arg6).f), TFields39(Arg6).f) then begin
    case TFields16(Arg6).f of
      109: begin
        PortObjUpdatePortObj12(byte(Arg6));
      end;
      63: begin
        if TFields39(Arg6).f=0 then begin
          TFields36(Arg6).f := 6;
          exit;
        end;
      end;
      64: begin
        if TFields7(Arg6).f<>0 then begin
          Temp := ObjBaseGetObjBase(1, TFields39(Arg6).f);
          if Temp=0 then begin
            Temp := 1;
          end;
          PObjectView(@Arg6)^.Dispatch17(Value2);
        end;
      end;
      65: begin
        Temp := ObjBaseGetObjBase(1, TFields39(Arg6).f);
        if Temp=0 then begin
          Temp := 1;
        end;
        PObjectView(@Arg6)^.Dispatch7(2, Value2, 0);
      end;
      66: begin
        Temp := ObjBaseGetObjBase(1, TFields39(Arg6).f);
        if Temp=0 then begin
          Temp := 1;
        end;
        PObjectView(@Arg6)^.Dispatch7(3, Value2, 0);
      end;
      67: begin
        Temp := ObjBaseGetObjBase(1, TFields39(Arg6).f);
        if Temp=0 then begin
          Temp := 1;
        end;
        PObjectView(@Arg6)^.Dispatch7(1, Value2, 0);
      end;
      68: begin
        Temp := ObjBaseGetObjBase(1, TFields39(Arg6).f);
        if Temp=0 then begin
          Temp := 1;
        end;
        PObjectView(@Arg6)^.Dispatch7(0, Value2, 0);
      end;
      72, 102: begin
        Temp := ObjBaseGetObjBase(1, TFields39(Arg6).f);
        if Temp=0 then begin
          Temp := 1;
        end;
        Num := ObjBaseGetObjBase(2, TFields39(Arg6).f);
        if Num=0 then begin
          Num := 1;
        end;
        PObjectView(@Arg6)^.Dispatch8(char(Value3), Value2);
      end;
      74: begin
        case ObjBaseGetObjBase(1, TFields39(Arg6).f) of
          0: begin
            PObjectView(@Arg6)^.Dispatch20(2);
          end;
          1: begin
            PObjectView(@Arg6)^.Dispatch20(1);
          end;
          2: begin
            PObjectView(@Arg6)^.Dispatch20(0);
          end;
        end;
      end;
      75: begin
        case ObjBaseGetObjBase(1, TFields39(Arg6).f) of
          0: begin
            PObjectView(@Arg6)^.Dispatch19(2);
          end;
          1: begin
            PObjectView(@Arg6)^.Dispatch19(1);
          end;
          2: begin
            PObjectView(@Arg6)^.Dispatch19(0);
          end;
        end;
      end;
      76: begin
        if TFields7(Arg6).f<>0 then begin
          Temp := ObjBaseGetObjBase(1, TFields39(Arg6).f);
          if Temp=0 then begin
            Temp := 1;
          end;
          PObjectView(@Arg6)^.Dispatch15(Value2);
        end;
      end;
      77: begin
        if TFields7(Arg6).f<>0 then begin
          Temp := ObjBaseGetObjBase(1, TFields39(Arg6).f);
          if Temp=0 then begin
            Temp := 1;
          end;
          PObjectView(@Arg6)^.Dispatch16(Value2);
        end;
      end;
      80: begin
        if TFields7(Arg6).f<>0 then begin
          Temp := ObjBaseGetObjBase(1, TFields39(Arg6).f);
          if Temp=0 then begin
            Temp := 1;
          end;
          PObjectView(@Arg6)^.Dispatch18(Value2);
        end;
      end;
      88: begin
        if TFields7(Arg6).f<>0 then begin
          Temp := ObjBaseGetObjBase(1, TFields39(Arg6).f);
          if Temp=0 then begin
            Temp := 1;
          end;
          PObjectView(@Arg6)^.Dispatch21(Value2);
        end;
      end;
      114: begin
        PObjectView(@Arg6)^.Dispatch14(ObjBaseGetObjBase(1, TFields39(Arg6).f), ObjBaseGetObjBase(2, TFields39(Arg6).f));
      end;
      103: begin
        case ObjBaseGetObjBase(1, TFields39(Arg6).f) of
          0: begin
            PObjectView(@Arg6)^.Dispatch13(0);
          end;
          3: begin
            PObjectView(@Arg6)^.Dispatch13(1);
          end;
        end;
      end;
      104: begin
        case ObjBaseGetObjBase(1, TFields39(Arg6).f) of
          4: begin
            if TFields7(Arg6).f=1 then begin
              TFields24(Arg6).f := 1;
            end;
          end;
          12: begin
            if TFields7(Arg6).f=1 then begin
              TFields25(Arg6).f := 0;
            end;
          end;
          20: begin
            TFields26(Arg6).f := 1;
          end;
        end;
      end;
      108: begin
        case ObjBaseGetObjBase(1, TFields39(Arg6).f) of
          4: begin
            if TFields7(Arg6).f=1 then begin
              TFields24(Arg6).f := 0;
            end;
          end;
          12: begin
            if TFields7(Arg6).f=1 then begin
              TFields25(Arg6).f := 1;
            end;
          end;
          20: begin
            TFields26(Arg6).f := 0;
          end;
        end;
      end;
      99: begin
        if ObjBaseGetObjBase(1, TFields39(Arg6).f)=0 then begin
          PortObjUpdatePortObj4(byte(Arg6));
        end;
      end;
      105: begin
        if TFields7(Arg6).f=1 then begin
          PObjectView(@Arg6)^.Dispatch31;
        end;
      end;
      110: begin
        case ObjBaseGetObjBase(1, TFields39(Arg6).f) of
          5: begin
            PObjectView(@Arg6)^.Dispatch(#27'[0n');
          end;
          6: begin
            PObjectView(@Arg6)^.Dispatch9(Temp8.f, Value4);
            str(word(Value4), Temp5);                                 { Convert the number to text. }
            Temp7 := #27'['+Temp5;
            str(word(Temp8.f), Temp5);
            Temp7 := Temp7+';'+Temp5+'R';
            PObjectView(@Arg6)^.Dispatch(Temp7);
          end;
          15: begin
            if TFields7(Arg6).f=1 then begin
              if PObjectView(@Arg6)^.Dispatch30 then begin
                PObjectView(@Arg6)^.Dispatch(#27'[?10n');
              end else begin
                PObjectView(@Arg6)^.Dispatch(#27'[?11n');
              end;
            end;
          end;
          25: begin
            if TFields7(Arg6).f=1 then begin
              if TFields34(Arg6).f<>0 then begin
                PObjectView(@Arg6)^.Dispatch(#27'[?21n');
              end else begin
                PObjectView(@Arg6)^.Dispatch(#27'[?20n');
              end;
            end;
          end;
          26: begin
            if TFields7(Arg6).f=1 then begin
              case TFields35(Arg6).f of
                0: begin
                  PObjectView(@Arg6)^.Dispatch(#27'[?27;0n');
                end;
                1: begin
                  PObjectView(@Arg6)^.Dispatch(#27'[?27;1n');
                end;
                2: begin
                  PObjectView(@Arg6)^.Dispatch(#27'[?27;2n');
                end;
                3: begin
                  PObjectView(@Arg6)^.Dispatch(#27'[?27;3n');
                end;
                4: begin
                  PObjectView(@Arg6)^.Dispatch(#27'[?27;4n');
                end;
                5: begin
                  PObjectView(@Arg6)^.Dispatch(#27'[?27;5n');
                end;
                6: begin
                  PObjectView(@Arg6)^.Dispatch(#27'[?27;6n');
                end;
                7: begin
                  PObjectView(@Arg6)^.Dispatch(#27'[?27;7n');
                end;
                8: begin
                  PObjectView(@Arg6)^.Dispatch(#27'[?27;8n');
                end;
                9: begin
                  PObjectView(@Arg6)^.Dispatch(#27'[?27;9n');
                end;
                10: begin
                  PObjectView(@Arg6)^.Dispatch(#27'[?27;10n');
                end;
                11: begin
                  PObjectView(@Arg6)^.Dispatch(#27'[?27;11n');
                end;
                12: begin
                  PObjectView(@Arg6)^.Dispatch(#27'[?27;12n');
                end;
                13: begin
                  PObjectView(@Arg6)^.Dispatch(#27'[?27;13n');
                end;
                14: begin
                  PObjectView(@Arg6)^.Dispatch(#27'[?27;14n');
                end;
                15: begin
                  PObjectView(@Arg6)^.Dispatch(#27'[?27;15n');
                end;
              end;
            end;
          end;
        end;
      end;
      120: begin
        if TFields7(Arg6).f=0 then begin
          Temp := ObjBaseGetObjBase(1, TFields39(Arg6).f);
          if (Temp=0) or (Temp=1) then begin
            PObjectView(@Arg6)^.Dispatch(#27'[3;1;1;64;64;1;0x');
          end;
        end;
      end;
      33: begin
        if (TFields7(Arg6).f=1) and (TFields39(Arg6).f=0) then begin
          TFields36(Arg6).f := 8;
          exit;
        end;
      end;
      34: begin
        TFields36(Arg6).f := 5;
        exit;
      end;
      62: begin
        if TFields7(Arg6).f=1 then begin
          TFields36(Arg6).f := 7;
          exit;
        end;
      end;
      121: begin
        if (TFields7(Arg6).f=0) and ((ObjBaseGetObjBase(1, TFields39(Arg6).f)=2) and (ObjBaseGetObjBase(2, TFields39(
  Arg6).f)=0)) then begin
          PortObjUpdatePortObj9(0, byte(Arg6));
        end;
      end;
    end;
    TFields36(Arg6).f := 0;
  end;
end;


{ Call TFields7 and TFields30. }
procedure PortObjUpdatePortObj18(var Arg6);

begin
  case TFields16(Arg6).f of
    112: begin
      case ObjBaseGetObjBase(1, TFields39(Arg6).f) of
        61: begin
          TFields7(Arg6).f := 0;
          TFields30(Arg6).f := 0;
        end;
        62: begin
          case ObjBaseGetObjBase(2, TFields39(Arg6).f) of
            0, 2: begin
              TFields7(Arg6).f := 1;
              TFields30(Arg6).f := 1;
            end;
            1: begin
              TFields7(Arg6).f := 1;
              TFields30(Arg6).f := 0;
            end;
          end;
        end;
      end;
    end;
    113: begin
      case ObjBaseGetObjBase(1, TFields39(Arg6).f) of
        0: begin
          PObjectView(@Arg6)^.Dispatch29;
        end;
        1: begin
          TFields21(Arg6).f := 1;
        end;
        2: begin
          TFields21(Arg6).f := 0;
        end;
      end;
    end;
  end;
  TFields36(Arg6).f := 0;
end;


{ Call PObjectView and TFields23. }
procedure PortObjUpdatePortObj19(var Arg6);
var
  Temp: TByteArray2;  { temp }
  Value: byte;
  Temp9: TStr20;  { argument to Dispatch }

begin
  if not GetObjBase(char(TFields16(Arg6).f), TFields39(Arg6).f) then begin
    case TFields16(Arg6).f of
      74: begin
        if TFields7(Arg6).f=1 then begin
          case ObjBaseGetObjBase(1, TFields39(Arg6).f) of
            0: begin
              PObjectView(@Arg6)^.Dispatch23(2);
            end;
            1: begin
              PObjectView(@Arg6)^.Dispatch23(1);
            end;
            2: begin
              PObjectView(@Arg6)^.Dispatch23(0);
            end;
          end;
        end;
      end;
      75: begin
        if TFields7(Arg6).f=1 then begin
          case ObjBaseGetObjBase(1, TFields39(Arg6).f) of
            0: begin
              PObjectView(@Arg6)^.Dispatch22(2);
            end;
            1: begin
              PObjectView(@Arg6)^.Dispatch22(1);
            end;
            2: begin
              PObjectView(@Arg6)^.Dispatch22(0);
            end;
          end;
        end;
      end;
      104: begin
        case ObjBaseGetObjBase(1, TFields39(Arg6).f) of
          1: begin
            TFields23(Arg6).f := 0;
          end;
          3: begin
            PObjectView(@Arg6)^.Dispatch25(132);
            PortObjUpdatePortObj10(byte(Arg6));
          end;
          6: begin
            TFields19(Arg6).f := 1;
          end;
          7: begin
            TFields20(Arg6).f := 1;
          end;
          18: begin
            if TFields7(Arg6).f=1 then begin
              TFields28(Arg6).f := 1;
            end;
          end;
          19: begin
            if TFields7(Arg6).f=1 then begin
              TFields29(Arg6).f := 0;
            end;
          end;
          25: begin
            if TFields7(Arg6).f=1 then begin
              PObjectView(@Arg6)^.Dispatch26(1);
            end;
          end;
        end;
      end;
      105: begin
        if (TFields7(Arg6).f=1) and (ObjBaseGetObjBase(1, TFields39(Arg6).f)=1) then begin
          PObjectView(@Arg6)^.Dispatch33(10);
        end;
      end;
      108: begin
        case ObjBaseGetObjBase(1, TFields39(Arg6).f) of
          1: begin
            TFields23(Arg6).f := 1;
          end;
          2: begin
            PObjectView(@Arg6)^.Dispatch24;
          end;
          3: begin
            PObjectView(@Arg6)^.Dispatch25(80);
            PortObjUpdatePortObj10(byte(Arg6));
          end;
          6: begin
            TFields19(Arg6).f := 0;
          end;
          7: begin
            TFields20(Arg6).f := 0;
          end;
          18: begin
            if TFields7(Arg6).f=1 then begin
              TFields28(Arg6).f := 0;
            end;
          end;
          19: begin
            if TFields7(Arg6).f=1 then begin
              TFields29(Arg6).f := 1;
            end;
          end;
          25: begin
            if TFields7(Arg6).f=1 then begin
              PObjectView(@Arg6)^.Dispatch26(0);
            end;
          end;
        end;
      end;
      110: begin
        if TFields7(Arg6).f=1 then begin
          case ObjBaseGetObjBase(1, TFields39(Arg6).f) of
            15: begin
              PObjectView(@Arg6)^.Dispatch(#27'[?13n');
            end;
            25: begin
              PObjectView(@Arg6)^.Dispatch(#27'[?21n');
            end;
            26: begin
              str(word(TFields35(Arg6).f), Temp9);                    { Convert the number to text. }
              PObjectView(@Arg6)^.Dispatch(#27'[?27;'+Temp9+'n');
            end;
          end;
        end;
      end;
    end;
    TFields36(Arg6).f := 0;
  end;
end;


{ Call PObjectView and TFields36. }
procedure PortObjUpdatePortObj20(var Arg6);

begin
  if not GetObjBase(char(TFields16(Arg6).f), TFields39(Arg6).f) then begin
    if TFields16(Arg6).f=99 then begin
      PObjectView(@Arg6)^.Dispatch(#27'[>1;10;0c');
    end;
    TFields36(Arg6).f := 0;
  end;
end;


{ Call PortObjUpdatePortObj8 and TFields38. }
procedure PortObjUpdatePortObj21(var Arg6);

begin
  case TFields16(Arg6).f of
    66: begin
      PortObjUpdatePortObj8(TFields38(Arg6).f, 0, byte(Arg6));
    end;
    60: begin
      if TFields7(Arg6).f=1 then begin
        PortObjUpdatePortObj8(TFields38(Arg6).f, 2, byte(Arg6));
      end;
    end;
    48: begin
      PortObjUpdatePortObj8(TFields38(Arg6).f, 1, byte(Arg6));
    end;
    65: begin
      PortObjUpdatePortObj8(TFields38(Arg6).f, 3, byte(Arg6));
    end;
    52: begin
      PortObjUpdatePortObj8(TFields38(Arg6).f, 4, byte(Arg6));
    end;
    53, 67: begin
      PortObjUpdatePortObj8(TFields38(Arg6).f, 5, byte(Arg6));
    end;
    82: begin
      PortObjUpdatePortObj8(TFields38(Arg6).f, 6, byte(Arg6));
    end;
    81: begin
      PortObjUpdatePortObj8(TFields38(Arg6).f, 7, byte(Arg6));
    end;
    75: begin
      PortObjUpdatePortObj8(TFields38(Arg6).f, 8, byte(Arg6));
    end;
    89: begin
      PortObjUpdatePortObj8(TFields38(Arg6).f, 9, byte(Arg6));
    end;
    69, 54: begin
      PortObjUpdatePortObj8(TFields38(Arg6).f, 10, byte(Arg6));
    end;
    90: begin
      PortObjUpdatePortObj8(TFields38(Arg6).f, 11, byte(Arg6));
    end;
    72, 55: begin
      PortObjUpdatePortObj8(TFields38(Arg6).f, 12, byte(Arg6));
    end;
    61: begin
      PortObjUpdatePortObj8(TFields38(Arg6).f, 13, byte(Arg6));
    end;
  end;
  TFields38(Arg6).f := 0;
  TFields36(Arg6).f := 0;
end;


{ Call PObjectView and TFields36. }
procedure PortObjUpdatePortObj22(var Arg6);

begin
  case TFields16(Arg6).f of
    51..54: begin
      PObjectView(@Arg6)^.Dispatch28(TFields16(Arg6).f);
    end;
    56: begin
      PObjectView(@Arg6)^.Dispatch27(69);
    end;
  end;
  TFields36(Arg6).f := 0;
end;


{ Call TFields41 and TFields42. }
procedure PortObjUpdatePortObj23(var Arg6);

begin
  TFields41(Arg6).f := 0;
  TFields42(Arg6).f := 0;
end;


{ Set the result to false or true. }
function PortObjGetPortObj(Arg7: string; var Arg6): boolean;
var
  Value5: byte;
  ArgView: byte absolute Arg7;
  ArgView2: TFields31 absolute Arg7;
  ArgView3: TFields18 absolute Arg7;

begin
  if ArgView<>2 then begin
    byte(Arg6) := 0;
    PortObjGetPortObj := false;
  end else begin
    if ArgView2.f in [48..57] then begin
      Value5 := ArgView2.f-48;
    end else begin
      Value5 := ArgView2.f-65+10;
    end;
    if ArgView3.f in [48..57] then begin
      Value5 := Value5 or (ArgView3.f-48) shl 4;
    end else begin
      Value5 := Value5 or (ArgView3.f-65+10) shl 4;
    end;
    byte(Arg6) := Value5;
    PortObjGetPortObj := true;
  end;
end;


{ Update Temp10, Temp13 and call PObjectView. }
procedure PortObjUpdatePortObj24(var Arg6);
var
  Flag: byte;  { byte for PortObjUpdatePortObj24 }
  Temp10: TStr128;  { argument to val }
  Value6: byte;
  Temp11: TByteArray257;  { temp11 }
  Value7: byte;
  Temp12: TByteArray1;  { temp12 }
  Num2: word;
  Value8: byte absolute Temp10;
  Value9: byte absolute Temp11;
  Letter: char absolute Value7;
  Temp13: string absolute Temp11;

begin
  Flag := 1;
  Value8 := 0;
  while (Flag<=TFields41(Arg6).f) and (TFields43(Arg6).f[Flag]<>'/') do begin
    Temp10 := Temp10+TFields43(Arg6).f[Flag];
    inc(Flag);
  end;
  if Value8<>0 then begin
    val(Temp10, Value6, Num2);                                        { Read the number and return the error position. }
    if Num2=0 then begin
      Value8 := 0;
      Value9 := 0;
      while Flag<TFields41(Arg6).f do begin
        inc(Flag);
        Temp10 := Temp10+TFields43(Arg6).f[Flag];
        if Value8=2 then begin
          if not PortObjGetPortObj(Temp10, Letter) then begin
            exit;
          end;
          Temp13 := Temp13+Letter;
          Value8 := 0;
        end;
      end;
      PObjectView(@Arg6)^.Dispatch35(Value6, Temp13);
    end;
  end;
end;


{ Call TFields44 and TFields42. }
procedure UppercasePortObj(var Arg6);
var
  Flag: boolean;  { boolean for UppercasePortObj }

begin
  if TFields44(Arg6).f then begin
    exit;
  end;
  if TFields42(Arg6).f=0 then begin
    if GetObjBase(TFields45(Arg6).f, TFields39(Arg6).f) then begin
      exit;
    end;
    if TFields45(Arg6).f='|' then begin
      Flag := ObjBaseGetObjBase(1, TFields39(Arg6).f)=0;
      TFields44(Arg6).f := ObjBaseGetObjBase(2, TFields39(Arg6).f)=0;
      if Flag then begin
        PObjectView(@Arg6)^.Dispatch34(1);
      end;
      TFields42(Arg6).f := 1;
    end else begin
      TFields36(Arg6).f := 0;
    end;
  end else begin
    TFields45(Arg6).f := upcase(TFields45(Arg6).f);                   { Convert the character to upper case. }
    if TFields45(Arg6).f in ['/'..'9', ';', 'A'..'F'] then begin
      if TFields45(Arg6).f=';' then begin
        PortObjUpdatePortObj24(byte(Arg6));
        TFields41(Arg6).f := 0;
      end else begin
        TFields46(Arg6).f := TFields46(Arg6).f+TFields45(Arg6).f;
      end;
    end else begin
      TFields36(Arg6).f := 0;
    end;
  end;
end;


{ Call TFields24 and TFields20. }
procedure PortObjUpdatePortObj25(var Arg6);

begin
  if TFields16(Arg6).f=112 then begin
    TFields24(Arg6).f := 0;
    TFields20(Arg6).f := 0;
    TFields22(Arg6).f := 0;
    TFields23(Arg6).f := 1;
    TFields19(Arg6).f := 0;
    TFields31(Arg6).f := 1;
    TFields32(Arg6).f := 24;
    TFields36(Arg6).f := 0;
    TFields37(Arg6).f := 0;
    TFields38(Arg6).f := 0;
    PObjectView2(@TFields39(Arg6).f)^.InitObjBase;
    PortObjUpdatePortObj7(byte(Arg6));
    PObjectView(@Arg6)^.Dispatch26(1);
    PortObjUpdatePortObj10(byte(Arg6));
  end;
end;


{ Call TFields17 and TFields16. }
procedure PortObjUpdatePortObj26(Arg7: byte; var Arg6);

begin
  if TFields33(Arg6).f=0 then begin
    case TFields7(Arg6).f of
      0: begin
        Arg7 := Arg7 and 127;
      end;
      1: begin
        if (Arg7>=128) and (Arg7<=159) then begin
          PortObjUpdatePortObj26(27, byte(Arg6));
          dec(Arg7, 64);
        end;
      end;
    end;
  end;
  TFields17(Arg6).f := TFields16(Arg6).f;
  TFields16(Arg6).f := Arg7;
  if Arg7<32 then begin
    PortObjUpdatePortObj14(byte(Arg6));
  end else begin
    case TFields36(Arg6).f of
      0: begin
        PortObjUpdatePortObj13(byte(Arg6));
      end;
      2: begin
        PortObjUpdatePortObj17(byte(Arg6));
      end;
      1: begin
        PortObjUpdatePortObj15(byte(Arg6));
      end;
      3: begin
        PortObjUpdatePortObj22(byte(Arg6));
      end;
      4: begin
        PortObjUpdatePortObj16(byte(Arg6));
      end;
      5: begin
        PortObjUpdatePortObj18(byte(Arg6));
      end;
      6: begin
        PortObjUpdatePortObj19(byte(Arg6));
      end;
      7: begin
        PortObjUpdatePortObj20(byte(Arg6));
      end;
      9: begin
        PortObjUpdatePortObj21(byte(Arg6));
      end;
      10: begin
        UppercasePortObj(byte(Arg6));
      end;
      8: begin
        PortObjUpdatePortObj25(byte(Arg6));
      end;
    end;
  end;
end;

end.
