{ Small device-layer objects. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit CommObj;
interface
uses Imports;
type
  TObjectView4 = object(TObjectView)
    y: array[$34B..$3D5] of byte;  { raw bytes of TObjectView4 }
    z: TObjectView2;  { TObjectView4 member z }
    constructor InitCommObj(Arg: byte; Arg2: byte);
  end;
procedure CommObjUpdateCommObj38(Arg7: byte; Arg: byte; Arg2: byte; Arg8: boolean; var Arg10);
procedure CommObjUpdateCommObj2(Arg7: byte; Arg: byte; Arg2: byte; Arg8: boolean; var Arg10);
procedure CommObjUpdateCommObj39(Arg7: byte; Arg: byte; Arg2: byte; Arg8: boolean; var Arg10);
procedure CommObjUpdateCommObj3(Arg7: byte; Arg: byte; Arg2: byte; Arg8: boolean; var Arg10);
procedure CommObjUpdateCommObj40(var Arg10);
procedure CommObjUpdateCommObj5(var Arg10);
procedure CommObjUpdateCommObj6(var Arg10);
procedure CommObjUpdateCommObj7(Arg8: string; var Arg10);
procedure CommObjUpdateCommObj41(Arg8: byte; var Arg10);
procedure CommObjWriteWrite(Arg8: byte; var Arg10);
procedure CommObjUpdateCommObj9(Arg8: byte; Arg9: word; Arg10: word);
procedure CommObjUpdateCommObj10(Arg8: byte; var Arg10);
procedure CommObjUpdateCommObj11(Arg: byte; Arg2: byte; Arg8: byte; var Arg10);
procedure CommObjUpdateCommObj12(Arg2: char; Arg8: byte; var Arg10);
procedure CommObjUpdateCommObj13(var Arg; var Arg8; var Arg10);
procedure CommObjUpdateCommObj14(Arg6: byte; Arg7: byte; Arg: byte; Arg2: byte; Arg8: byte; var Arg10);
procedure CommObjUpdateCommObj15(Arg11: pointer; Arg12: pointer; Arg6: pointer; Arg: pointer; Arg8: pointer; Arg10:
  pointer);
procedure CommObjUpdateCommObj42(var Arg10);
procedure CommObjUpdateCommObj17(Arg8: byte; var Arg10);
procedure CommObjUpdateCommObj18(Arg2: byte; Arg8: byte; var Arg10);
procedure CommObjUpdateCommObj19(Arg8: byte; var Arg10);
procedure CommObjUpdateCommObj20(Arg8: byte; var Arg10);
procedure CommObjUpdateCommObj21(Arg8: byte; var Arg10);
procedure CommObjUpdateCommObj22(Arg8: byte; var Arg10);
procedure CommObjUpdateCommObj43(Arg8: byte; var Arg10);
procedure CommObjUpdateCommObj44(Arg8: byte; var Arg10);
procedure CommObjUpdateCommObj25(Arg8: byte; var Arg10);
procedure CommObjUpdateCommObj26(Arg8: byte; var Arg10);
procedure CommObjUpdateCommObj27(Arg8: byte; var Arg10);
procedure CommObjUpdateCommObj45(var Arg10);
procedure CommObjUpdateCommObj46(Arg8: word; var Arg10);
procedure CommObjUpdateCommObj47(Arg8: byte; var Arg10);
procedure CommObjUpdateCommObj48(Arg8: byte; var Arg10);
procedure CommObjUpdateCommObj49(Arg8: byte; var Arg10);
procedure CommObjUpdateCommObj50(var Arg10);
function SetWrite(var Arg10): boolean;
procedure CommObjUpdateCommObj51(var Arg10);
procedure CommObjWriteWrite2(Arg: byte; Arg2: byte; Arg8: char; var Arg10);
procedure CommObjUpdateCommObj35(Arg8: byte; var Arg10);
procedure CommObjUpdateCommObj52(Arg8: byte; var Arg10);
procedure CommObjUpdateCommObj53(Arg: byte; Arg8: string; var Arg10);
implementation

{ Call DispatchWindows and IsdnObjClearIsdnObj. }
procedure CommObjUpdateCommObj38(Arg7: byte; Arg: byte; Arg2: byte; Arg8: boolean; var Arg10);
var
  ArgView: byte absolute Arg8;

begin
  DispatchWindows(1, 1, Arg7, ord(ScreenCols), Arg, Arg2, TFields(Arg10).f);
  if ArgView<>0 then begin
    IsdnObjClearIsdnObj(Arg7, Arg, Arg2, 1, TFields2(Arg10).f);
  end;
  TermEngClearTermEng2;
end;


{ Call DispatchWindows and IsdnObjClearIsdnObj. }
procedure CommObjUpdateCommObj2(Arg7: byte; Arg: byte; Arg2: byte; Arg8: boolean; var Arg10);
var
  ArgView: byte absolute Arg8;

begin
  DispatchWindows(2, 1, Arg7, ord(ScreenCols), Arg, Arg2, TFields(Arg10).f);
  if ArgView<>0 then begin
    IsdnObjClearIsdnObj(Arg7, Arg, Arg2, 2, TFields2(Arg10).f);
  end;
end;


{ Call DispatchWindows and IsdnObjUpdateIsdnObj. }
procedure CommObjUpdateCommObj39(Arg7: byte; Arg: byte; Arg2: byte; Arg8: boolean; var Arg10);
var
  ArgView: byte absolute Arg8;

begin
  DispatchWindows(3, Arg7, Arg, ord(ScreenCols), Arg, Arg2, TFields(Arg10).f);
  if ArgView<>0 then begin
    IsdnObjUpdateIsdnObj(Arg7, Arg, Arg2, 3, TFields2(Arg10).f);
  end;
end;


{ Call DispatchWindows and IsdnObjUpdateIsdnObj. }
procedure CommObjUpdateCommObj3(Arg7: byte; Arg: byte; Arg2: byte; Arg8: boolean; var Arg10);
var
  ArgView: byte absolute Arg8;

begin
  DispatchWindows(4, Arg7, Arg, ord(ScreenCols), Arg, Arg2, TFields(Arg10).f);
  if ArgView<>0 then begin
    IsdnObjUpdateIsdnObj(Arg7, Arg, Arg2, 4, TFields2(Arg10).f);
  end;
end;


{ Initialize the TObjectView4 instance and its nested objects. }
constructor TObjectView4.InitCommObj(Arg: byte; Arg2: byte);

begin
  inherited InitPortObj(Arg, Arg2);
  y[$34B] := 0;
  y[$34C] := 0;
  y[$34D] := 0;
  y[$34E] := 0;
  y[$34F] := 23;
  y[$350] := 23;
  y[$3D5] := 0;
  x[2] := 1;
  x[3] := 24;
  CommObjUpdateCommObj5(x);
  z.InitIsdnObj;
end;


{ Call TFields11. }
procedure CommObjUpdateCommObj40(var Arg10);
var
  Value: byte;

begin
  for Value := 1 to byte(ScreenCols) do begin                         { Allow for the width of the current screen. }
    TFields11(Arg10).f[Value] := 0;
  end;
end;


{ Call CommObjUpdateCommObj40 and TFields11. }
procedure CommObjUpdateCommObj5(var Arg10);
var
  Value: byte;

begin
  CommObjUpdateCommObj40(byte(Arg10));
  Value := 1;
  repeat
    TFields11(Arg10).f[Value] := 1;
    inc(Value, 8);
  until Value>132;
end;


{ Call UpdateOpCrt5. }
procedure CommObjUpdateCommObj6(var Arg10);
var
  Value: byte;

begin
  for Value := ord(UpdateOpCrt6)+1 to byte(ScreenCols) do begin       { Allow for the width of the current screen. }
    if TFields11(Arg10).f[Value]<>0 then begin
      UpdateOpCrt5(Value, UpdateOpCrt7);
      exit;
    end;
  end;
end;


{ Call PutString. }
procedure CommObjUpdateCommObj7(Arg8: string; var Arg10);

begin
  PutString(EngArea8, Arg8);
end;


{ Call TermEngUpdateTermEng26 and UpdateOpCrt5. }
procedure CommObjUpdateCommObj41(Arg8: byte; var Arg10);
var
  Value: char;

begin
  Value := UpdateOpCrt6;
  TermEngUpdateTermEng26(Value, UpdateOpCrt7, UserArea76, char(Arg8));
  if (Value<'P') or (Value<#132) and (ScreenCols=#132) then begin     { Allow for the width of the current screen. }
    UpdateOpCrt5(ord(Value)+1, UpdateOpCrt7);
  end else if TFields12(Arg10).f<>0 then begin
    if TFields13(Arg10).f<>0 then begin
      PObjectView3(@Arg10)^.Dispatch33(10);
    end;
    PObjectView3(@Arg10)^.Dispatch4(13);
    PObjectView3(@Arg10)^.Dispatch4(10);
  end;
end;


{ Dispatch on Arg8 and call UpdateOpCrt5, CommObjUpdateCommObj38. }
procedure CommObjWriteWrite(Arg8: byte; var Arg10);
var
  Value: TByteArray1;
  Value2: byte;

begin
  case Arg8 of
    13: begin
      UpdateOpCrt5(1, UpdateOpCrt7);
    end;
    10, 12, 11: begin
      Value2 := UpdateOpCrt7;
      if Value2<24 then begin
        inc(Value2);
        UpdateOpCrt5(ord(UpdateOpCrt6), Value2);
      end else if TFields14(Arg10).f<>0 then begin
        CommObjUpdateCommObj38(TFields9(Arg10).f, TFields10(Arg10).f, 1, GetPortObj(byte(Arg10))>0, byte(Arg10));
      end;
    end;
    9: begin
      CommObjUpdateCommObj6(byte(Arg10));
    end;
    8: begin
      if UpdateOpCrt6>#1 then begin
        UpdateOpCrt5(ord(UpdateOpCrt6)-1, UpdateOpCrt7);
        if TFields8(Arg10).f<>0 then begin
          write(StdOutput, chr(32));                                  { Send the next part of the output. }
          UpdateOpCrt5(ord(UpdateOpCrt6)-1, UpdateOpCrt7);
        end;
      end;
    end;
    7: begin
      RunSoundQ5;
    end;
    5: begin
    end;
  end;
end;


{ Call UpdateOpCrt10 and UpdateOpCrt5. }
procedure CommObjUpdateCommObj9(Arg8: byte; Arg9: word; Arg10: word);
var
  Value: char;
  Value2: byte;

begin
  if Arg8<>0 then begin
    UpdateOpCrt10;
  end else begin
    Value := UpdateOpCrt6;
    Value2 := UpdateOpCrt7;
    UpdateOpCrt10;
    UpdateOpCrt5(ord(Value), Value2);
  end;
end;


{ Dispatch on Arg8 and call TFields3, TFields4. }
procedure CommObjUpdateCommObj10(Arg8: byte; var Arg10);

begin
  case Arg8 of
    0: begin
      TFields3(Arg10).f := 0;
      TFields4(Arg10).f := 0;
      TFields5(Arg10).f := 0;
      TFields6(Arg10).f := 0;
    end;
    1: begin
      TFields3(Arg10).f := 1;
    end;
    4: begin
      TFields6(Arg10).f := 1;
    end;
    5: begin
      TFields4(Arg10).f := 1;
    end;
    7: begin
      TFields5(Arg10).f := 1;
    end;
    22: begin
      TFields3(Arg10).f := 0;
    end;
    24: begin
      TFields6(Arg10).f := 0;
    end;
    25: begin
      TFields4(Arg10).f := 0;
    end;
    27: begin
      TFields5(Arg10).f := 0;
    end;
  end;
  if ErrTArea then begin
    if TFields5(Arg10).f<>0 then begin
      TFields15(Arg10).f := GetWindows(ord(TFields16(Arg10).f));
    end else begin
      TFields15(Arg10).f := TFields16(Arg10).f;
    end;
    if TFields6(Arg10).f<>0 then begin
      TFields15(Arg10).f := char(ord(TFields15(Arg10).f) xor 4);
    end;
    if TFields3(Arg10).f<>0 then begin
      TFields15(Arg10).f := char(ord(TFields15(Arg10).f) or 8);
    end;
    if TFields4(Arg10).f<>0 then begin
      TFields15(Arg10).f := char(ord(TFields15(Arg10).f) or 128);
    end;
  end else begin
    if TFields5(Arg10).f<>0 then begin
      TFields15(Arg10).f := chr(112);
    end else begin
      TFields15(Arg10).f := chr(7);
      if TFields6(Arg10).f<>0 then begin
        TFields15(Arg10).f := char(ord(TFields15(Arg10).f) or 1);
      end;
    end;
    if TFields3(Arg10).f<>0 then begin
      TFields15(Arg10).f := char(ord(TFields15(Arg10).f) or 8);
    end;
    if TFields4(Arg10).f<>0 then begin
      TFields15(Arg10).f := char(ord(TFields15(Arg10).f) or 128);
    end;
  end;
  UserArea76 := TFields15(Arg10).f;
end;


{ Dispatch on Arg and call CommObjUpdateCommObj2, CommObjUpdateCommObj38. }
procedure CommObjUpdateCommObj11(Arg: byte; Arg2: byte; Arg8: byte; var Arg10);
var
  Value2: integer;
  Idx: integer;
  Value3: byte absolute Value2;
  Value4: byte absolute Idx;

begin
  Value2 := ord(UpdateOpCrt6);
  Idx := UpdateOpCrt7;
  case Arg of
    0: begin
      dec(Value2, Arg2);
      if Value2<1 then begin
        Value2 := 1;
      end;
    end;
    1: begin
      inc(Value2, Arg2);
      if ord(ScreenCols)<Value2 then begin                            { Allow for the width of the current screen. }
        Value2 := ord(ScreenCols);
      end;
    end;
    2: begin
      dec(Idx, Arg2);
      if TFields9(Arg10).f>Idx then begin
        if Arg8<>0 then begin
          CommObjUpdateCommObj2(TFields9(Arg10).f, TFields10(Arg10).f, Arg2, GetPortObj(byte(Arg10))>0, byte(Arg10));
        end;
        Idx := TFields9(Arg10).f;
      end;
    end;
    3: begin
      inc(Idx, Arg2);
      if TFields10(Arg10).f<Idx then begin
        if Arg8<>0 then begin
          CommObjUpdateCommObj38(TFields9(Arg10).f, TFields10(Arg10).f, Arg2, GetPortObj(byte(Arg10))>0, byte(Arg10));
        end;
        Idx := TFields10(Arg10).f;
      end;
    end;
  end;
  UpdateOpCrt5(Value3, Value4);
end;


{ Update Arg2, Arg8 and call UpdateOpCrt5. }
procedure CommObjUpdateCommObj12(Arg2: char; Arg8: byte; var Arg10);

begin
  if Arg2<#1 then begin
    Arg2 := chr(1);
  end else if Arg2>ScreenCols then begin
    Arg2 := ScreenCols;                                               { Allow for the width of the current screen. }
  end;
  if TFields17(Arg10).f=1 then begin
    if Arg8<TFields9(Arg10).f then begin
      Arg8 := TFields9(Arg10).f;
    end else if Arg8>TFields10(Arg10).f then begin
      Arg8 := TFields10(Arg10).f;
    end;
    inc(Arg8, TFields9(Arg10).f-1);
    if Arg8>TFields10(Arg10).f then begin
      Arg8 := TFields10(Arg10).f;
    end;
  end else if Arg8<1 then begin
    Arg8 := 1;
  end else if Arg8>24 then begin
    Arg8 := 24;
  end;
  UpdateOpCrt5(ord(Arg2), Arg8);
end;


{ Apply inc to byte. }
procedure CommObjUpdateCommObj13(var Arg; var Arg8; var Arg10);

begin
  char(Arg) := UpdateOpCrt6;
  byte(Arg8) := UpdateOpCrt7;
  if TFields17(Arg10).f=1 then begin
    inc(byte(Arg8), TFields9(Arg10).f-1);
  end;
end;


{ Call TFields and TFields3. }
procedure CommObjUpdateCommObj14(Arg6: byte; Arg7: byte; Arg: byte; Arg2: byte; Arg8: byte; var Arg10);

begin
  TFields(Arg10).f := Arg6;
  TFields3(Arg10).f := Arg7;
  TFields4(Arg10).f := Arg;
  TFields5(Arg10).f := Arg2;
  TFields6(Arg10).f := Arg8;
end;


{ Call PByte. }
procedure CommObjUpdateCommObj15(Arg11: pointer; Arg12: pointer; Arg6: pointer; Arg: pointer; Arg8: pointer; Arg10:
  pointer);

begin
  PByte(Arg11)^ := PFields(Arg10)^.f;
  PByte(Arg12)^ := PFields3(Arg10)^.f;
  PByte(Arg6)^ := PFields4(Arg10)^.f;
  PByte(Arg)^ := PFields5(Arg10)^.f;
  PByte(Arg8)^ := PFields6(Arg10)^.f;
end;


{ Call TFields11. }
procedure CommObjUpdateCommObj42(var Arg10);

begin
  TFields11(Arg10).f[ord(UpdateOpCrt6)] := 1;
end;


{ Call CommObjUpdateCommObj40 and TFields11. }
procedure CommObjUpdateCommObj17(Arg8: byte; var Arg10);

begin
  if Arg8<>0 then begin
    CommObjUpdateCommObj40(byte(Arg10));
  end else begin
    TFields11(Arg10).f[ord(UpdateOpCrt6)] := 0;
  end;
end;


{ Update Arg2, Arg8 and call TFields9. }
procedure CommObjUpdateCommObj18(Arg2: byte; Arg8: byte; var Arg10);

begin
  if Arg2<1 then begin
    Arg2 := 1;
  end else if Arg2>23 then begin
    Arg2 := 23;
  end;
  if Arg8<2 then begin
    Arg8 := 2;
  end else if Arg8>24 then begin
    Arg8 := 24;
  end;
  if Arg2>=Arg8 then begin
    Arg2 := Arg8-1;
  end;
  TFields9(Arg10).f := Arg2;
  TFields10(Arg10).f := Arg8;
  UpdateOpCrt5(1, 1);
end;


{ Call CommObjUpdateCommObj2 and UpdateOpCrt5. }
procedure CommObjUpdateCommObj19(Arg8: byte; var Arg10);
var
  Value: byte;

begin
  Value := UpdateOpCrt7;
  if (Arg8>0) and ((Value>=TFields9(Arg10).f) and (Value<=TFields10(Arg10).f)) then begin
    CommObjUpdateCommObj2(Value, TFields10(Arg10).f, Arg8, GetPortObj(byte(Arg10))>0, byte(Arg10));
    UpdateOpCrt5(1, Value);
  end;
end;


{ Call CommObjUpdateCommObj38 and UpdateOpCrt5. }
procedure CommObjUpdateCommObj20(Arg8: byte; var Arg10);
var
  Value: byte;

begin
  Value := UpdateOpCrt7;
  if (Arg8>0) and ((Value>=TFields9(Arg10).f) and (Value<=TFields10(Arg10).f)) then begin
    CommObjUpdateCommObj38(Value, TFields10(Arg10).f, Arg8, GetPortObj(byte(Arg10))>0, byte(Arg10));
    UpdateOpCrt5(1, Value);
  end;
end;


{ Call CommObjUpdateCommObj3. }
procedure CommObjUpdateCommObj21(Arg8: byte; var Arg10);

begin
  CommObjUpdateCommObj3(ord(UpdateOpCrt6), UpdateOpCrt7, Arg8, GetPortObj(byte(Arg10))>0, byte(Arg10));
end;


{ Call CommObjUpdateCommObj39. }
procedure CommObjUpdateCommObj22(Arg8: byte; var Arg10);

begin
  CommObjUpdateCommObj39(ord(UpdateOpCrt6), UpdateOpCrt7, Arg8, GetPortObj(byte(Arg10))>0, byte(Arg10));
end;


{ Dispatch on Arg8 and call WindowsUpdateWindows43. }
procedure CommObjUpdateCommObj43(Arg8: byte; var Arg10);
var
  Value: byte;

begin
  Value := UpdateOpCrt7;
  case Arg8 of
    0: begin
      WindowsUpdateWindows43(char(1), char(Value), ScreenCols, char(Value), char(TFields(Arg10).f), 32);
    end;
    1: begin
      WindowsUpdateWindows43(char(1), char(Value), UpdateOpCrt6, char(Value), char(TFields(Arg10).f), 32);
    end;
    2: begin
      WindowsUpdateWindows43(UpdateOpCrt6, char(Value), ScreenCols, char(Value), char(TFields(Arg10).f), 32);
    end;
  end;
end;


{ Dispatch on Arg8 and call WindowsUpdateWindows43, PObjectView3. }
procedure CommObjUpdateCommObj44(Arg8: byte; var Arg10);
var
  Value: byte;

begin
  Value := UpdateOpCrt7;
  case Arg8 of
    0: begin
      WindowsUpdateWindows43(char(1), char(1), ScreenCols, char(24), char(TFields(Arg10).f), 32);
    end;
    1: begin
      if Value>1 then begin
        WindowsUpdateWindows43(char(1), char(1), ScreenCols, char(Value-1), char(TFields(Arg10).f), 32);
      end;
      PObjectView3(@Arg10)^.Dispatch19(1);
    end;
    2: begin
      PObjectView3(@Arg10)^.Dispatch19(2);
      if Value<24 then begin
        WindowsUpdateWindows43(char(1), char(Value+1), ScreenCols, char(24), char(TFields(Arg10).f), 32);
      end;
    end;
  end;
end;


{ Call WindowsUpdateWindows43 and TFields. }
procedure CommObjUpdateCommObj25(Arg8: byte; var Arg10);

begin
  if Arg8>0 then begin
    WindowsUpdateWindows43(UpdateOpCrt6, char(UpdateOpCrt7), char(Arg8+ord(UpdateOpCrt6)), char(UpdateOpCrt7), char(
  TFields(Arg10).f), 32);
  end;
end;


{ Dispatch on Arg8 and call WriteColourAt. }
procedure CommObjUpdateCommObj26(Arg8: byte; var Arg10);
var
  Value: byte;
  Value2: byte;

begin
  Value := UpdateOpCrt7;
  case Arg8 of
    0: begin
      for Value2 := 1 to byte(ScreenCols) do begin                    { Allow for the width of the current screen. }
        if GetIsdnObj(Value2, Value, TFields2(Arg10).f)=0 then begin
          WriteColourAt(Value2, Value, char(TFields(Arg10).f), ' ');
        end;
      end;
    end;
    1: begin
      for Value2 := 1 to byte(UpdateOpCrt6) do begin
        if GetIsdnObj(Value2, Value, TFields2(Arg10).f)=0 then begin
          WriteColourAt(Value2, Value, char(TFields(Arg10).f), ' ');
        end;
      end;
    end;
    2: begin
      { Allow for the width of the current screen. }
      for Value2 := byte(UpdateOpCrt6) to byte(ScreenCols) do begin
        if GetIsdnObj(Value2, Value, TFields2(Arg10).f)=0 then begin
          WriteColourAt(Value2, Value, char(TFields(Arg10).f), ' ');
        end;
      end;
    end;
  end;
end;


{ Dispatch on Arg8 and call WriteColourAt, PObjectView3. }
procedure CommObjUpdateCommObj27(Arg8: byte; var Arg10);
var
  Value: byte;
  Value2: byte;
  Value5: byte;

begin
  Value := UpdateOpCrt7;
  case Arg8 of
    0: begin
      for Value2 := 1 to 24 do begin
        for Value5 := 1 to byte(ScreenCols) do begin                  { Allow for the width of the current screen. }
          if GetIsdnObj(Value5, Value2, TFields2(Arg10).f)=0 then begin
            WriteColourAt(Value5, Value2, char(TFields(Arg10).f), ' ');
          end;
        end;
      end;
    end;
    1: begin
      if Value>1 then begin
        for Value2 := 1 to Value-1 do begin
          for Value5 := 1 to byte(ScreenCols) do begin                { Allow for the width of the current screen. }
            if GetIsdnObj(Value5, Value2, TFields2(Arg10).f)=0 then begin
              WriteColourAt(Value5, Value2, char(TFields(Arg10).f), ' ');
            end;
          end;
        end;
      end;
      PObjectView3(@Arg10)^.Dispatch22(1);
    end;
    2: begin
      PObjectView3(@Arg10)^.Dispatch22(2);
      if Value<24 then begin
        for Value2 := Value+1 to 24 do begin
          for Value5 := 1 to byte(ScreenCols) do begin                { Allow for the width of the current screen. }
            if GetIsdnObj(Value5, Value2, TFields2(Arg10).f)=0 then begin
              WriteColourAt(Value5, Value2, char(TFields(Arg10).f), ' ');
            end;
          end;
        end;
      end;
    end;
  end;
end;


{ Leave state unchanged; this entry has an empty body. }
procedure CommObjUpdateCommObj45(var Arg10);

begin
end;


{ Call DialogsUpdateSetup. }
procedure CommObjUpdateCommObj46(Arg8: word; var Arg10);

begin
  if Arg8=132 then begin
    DialogsUpdateSetup(1);
  end else begin
    DialogsUpdateSetup(0);
  end;
end;


{ Call RunWindows3 and RunWindows4. }
procedure CommObjUpdateCommObj47(Arg8: byte; var Arg10);

begin
  if Arg8<>0 then begin
    RunWindows3;
  end else begin
    RunWindows4;
  end;
end;


{ Call WindowsUpdateWindows43. }
procedure CommObjUpdateCommObj48(Arg8: byte; var Arg10);

begin
  WindowsUpdateWindows43(char(1), char(1), ScreenCols, ScreenRows, char(TFields7(Arg10).f), Arg8);
end;


{ Leave state unchanged; this entry has an empty body. }
procedure CommObjUpdateCommObj49(Arg8: byte; var Arg10);

begin
end;


{ Call ClearIsdnObj. }
procedure CommObjUpdateCommObj50(var Arg10);

begin
  ClearIsdnObj(TFields2(Arg10).f);
end;


{ Associate a path with Temp. }
function SetWrite(var Arg10): boolean;
var
  Value6: TByteArray257;
  Num: word;
  Temp: text absolute Value6;  { file used by SetWrite }

begin
  SetWrite := false;
  if CfgArea5<>0 then begin
    assign(Temp, CfgArea5View);                                       { Associate the file with its DOS name. }
    append(Temp);
    Num := ioresult;
    if Num<>0 then begin
      rewrite(Temp);
      Num := ioresult;
    end;
    if Num=0 then begin
      write(Temp, chr(13));
      SetWrite := ioresult=0;
      close(Temp);                                                    { Release the file handle. }
      Num := ioresult;
    end;
  end;
end;


{ Call PObjectView3. }
procedure CommObjUpdateCommObj51(var Arg10);

begin
  if TFields18(Arg10).f=0 then begin
    PObjectView3(@Arg10)^.Dispatch32(1, 24, char(10));
  end else if TFields18(Arg10).f=1 then begin
    PObjectView3(@Arg10)^.Dispatch32(TFields9(Arg10).f, TFields10(Arg10).f, char(10));
  end;
end;


{ Associate a path with Temp5. }
procedure CommObjWriteWrite2(Arg: byte; Arg2: byte; Arg8: char; var Arg10);
var
  Temp2: TByteArray256;  { temp2 }
  Value7: byte;
  Value6: byte;
  Num: word;
  Temp3: TByteArray1;  { temp3 }
  Temp4: TStr160;  { argument to TrimRight }
  Temp5: text absolute Temp2;  { file used by CommObjWriteWrite2 }
  Value8: byte absolute Temp4;

begin
  if CfgArea5<>0 then begin
    assign(Temp5, CfgArea5View);                                      { Associate the file with its DOS name. }
    append(Temp5);
    Num := ioresult;
    if Num<>0 then begin
      rewrite(Temp5);
      Num := ioresult;
    end;
    if Num=0 then begin
      for Value6 := Arg to Arg2 do begin
        Value8 := 0;
        for Value7 := 1 to byte(ScreenCols) do begin                  { Allow for the width of the current screen. }
          Temp4 := Temp4+ReadCellChar(Value7, Value6);
        end;
        write(Temp5, TrimRight(Temp4)+#13+Arg8);
        Num := ioresult;
        if Num<>0 then begin
          break;
        end;
      end;
      if (Num=0) and (TFields19(Arg10).f<>0) then begin
        write(Temp5, chr(12));                                        { Send the next part of the output. }
        Num := ioresult;
      end;
      close(Temp5);
      Num := ioresult;
    end;
  end;
end;


{ Call PObjectView3. }
procedure CommObjUpdateCommObj35(Arg8: byte; var Arg10);

begin
  PObjectView3(@Arg10)^.Dispatch32(UpdateOpCrt7, UpdateOpCrt7, char(Arg8));
end;


{ Test Arg8<>0 before continuing. }
procedure CommObjUpdateCommObj52(Arg8: byte; var Arg10);
var
  Value: byte;

begin
  if Arg8<>0 then begin
    for Value := 22 to 26 do begin
      CnstArea35View[Value].a := 0;
    end;
    for Value := 39 to 48 do begin
      CnstArea35View[Value].a := 0;
    end;
  end;
end;


{ Dispatch on Arg. }
procedure CommObjUpdateCommObj53(Arg: byte; Arg8: string; var Arg10);

begin
  case Arg of
    17..21: begin
      CnstArea35View2[Arg+5] := copy(Arg8, 1, 20);                    { Extract the required part of the string. }
    end;
    23..26, 31..34: begin
      CnstArea35View2[Arg+16] := copy(Arg8, 1, 20);
    end;
    28..29: begin
      CnstArea35View2[Arg+15] := copy(Arg8, 1, 20);
    end;
  end;
end;

end.
