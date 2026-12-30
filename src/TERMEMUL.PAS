{ ANSI, AVATAR and VT terminal emulation. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit TermEmul;
interface
uses TTypes;
procedure DispatchTermEmul8(Arg: byte);
procedure DispatchTermEmul4(Arg: byte);
procedure ProcessTermEmul2(Arg: word; Arg2: word);
procedure DispatchTermEmul3(Arg: byte);
function GetTermEmul: byte;
procedure RunTermEmul11(Arg: byte; Arg2: byte);
procedure SetTermEmul10(Arg: byte);
procedure SetTermEmul9;
procedure SetTermEmul11(Arg: byte);
procedure SetTermEmul16(var Arg);
procedure SetTermEmul12(Arg: byte; Arg2: byte);
procedure TermEmulAllocBuffer2;
procedure DispatchTermEmul5(Arg: byte);
procedure DispatchTermEmul6(Arg: byte);
procedure TermEmulAllocBuffer(Arg: byte);
procedure TermEmulFreeBuffer(Arg: byte);
procedure RunTermEmul13(Arg: byte);
procedure DispatchTermEmul(Arg: byte);
procedure RunTermEmul10(Arg: word);
procedure TermEmulClearBuffer2(Arg: byte);
procedure TermEmulUpperChar(Arg: byte);
procedure DispatchTermEmul2(Arg: byte);
procedure SetTermEmul(Arg: word; Arg2: word; var Arg3);
procedure SetTermEmul2(Arg: byte; Arg2: byte; var Arg3);
procedure RunTermEmul(Arg: byte; var Arg2);
procedure SetTermEmul13(Arg: byte; Arg2: byte; var Arg3);
procedure SetTermEmul4(Arg: integer; Arg2: integer; var Arg3);
procedure RunTermEmul2(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; var Arg6);
procedure SetTermEmul5(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte; var Arg7);
procedure SetTermEmul6(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte; var Arg7);
procedure RunTermEmul3(var Arg);
procedure RunTermEmul4(var Arg);
procedure RunTermEmul5(var Arg);
procedure RunTermEmul6(var Arg);
procedure RunTermEmul7(Arg: byte; var Arg2);
procedure RunTermEmul8(Arg: byte; Arg2: byte; var Arg3);
procedure RunTermEmul9(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; var Arg5);
procedure SetTermEmul7(Arg: byte; var Arg2);
procedure SetTermEmul8(var Arg);
procedure ProcessTermEmul;
procedure SetTermEmul14(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte);
procedure SetTermEmul15(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte);
procedure TermEmulCopyData;
procedure TermEmulFormatNumber(Arg: byte);
procedure TermEmulClearBuffer4;
procedure RunTermEmul12(Arg: byte);
implementation
uses Dos, Overlay, TermCnst, TermVars, SoundQ, OpCrt;
type
  TBlock0=array[0..1] of TByteArray10; PField=^TBlock0;
  TDataFields=record case byte of 0: (p: array[0..12] of byte; v: byte) end; PField2=^TDataFields;
  THandler=procedure(Arg8: byte; Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte);
  THandler2=procedure(Arg8: word; Arg: word);
  THandler3=procedure(Arg8: byte; Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte);
  THandler4=procedure(Arg8: byte; Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte);
  THandler5=procedure(Arg8: byte; Arg: byte; Arg2: byte; Arg3: byte);
  THandler6=function(Arg8: byte): byte;
  THandler7=procedure(const Arg8: string);
  THandler8=procedure(Arg8: word);
  THandler9=procedure(Arg8: byte; Arg: byte; Arg2: pointer; Arg3: pointer);
  TFields=record case byte of 0: (Val2: byte); 1: (Buf190: array[0..0] of byte; Val3: byte); 2: (Buf191: array[0..1] of
byte; Val4: byte); 3: (Buf192: array[0..2] of byte; Val5: byte); 4: (Buf193: array[0..3] of byte; Val6: byte); 5: (
  Buf194: array[0..4] of byte; Val7: byte); 6: (Buf195: array[0..6] of byte; Val8: byte); 7: (Buf196: array[0..7] of byte;
Val9: byte); 8: (Buf197: array[0..5] of byte; Val10: byte); 9: (Buf198: array[0..8] of byte; Val11: byte) end;
  PFields=^TFields;
  TFields2=record case byte of 0: (Val2: byte); 1: (Buf190: array[0..0] of byte; Val3: byte); 2: (Buf191: array[0..1] of
byte; Val4: byte); 3: (Buf192: array[0..2] of byte; Val5: byte); 4: (Buf193: array[0..3] of byte; Val6: byte); 5: (
  Buf194: array[0..4] of byte; Val7: byte); 6: (Buf195: array[0..6] of byte; Val8: byte); 7: (Buf196: array[0..7] of byte;
Val9: byte); 8: (Buf197: array[0..5] of byte; Val10: byte); 9: (Buf198: array[0..8] of byte; Val11: byte) end;
  PFields2=^TFields2;
  TFields3=record case byte of 0: (Val2: byte); 1: (Buf190: array[0..0] of byte; Val3: byte); 2: (Buf191: array[0..1] of
byte; Val4: byte); 3: (Buf192: array[0..2] of byte; Val5: byte); 4: (Buf193: array[0..7] of byte; Val9: byte); 5: (
  Buf194: array[0..6] of byte; Val8: byte) end; PFields3=^TFields3;
  TFields4=record case byte of 0: (Buf199: array[0..6] of byte; Val8: byte); 1: (Buf190: array[0..7] of byte; Val9: byte);
2: (Buf191: array[0..5] of byte; Val10: byte) end; PFields4=^TFields4;
  TFields5=record case byte of 0: (Buf199: array[0..6] of byte; Val8: byte); 1: (Buf190: array[0..7] of byte; Val9: byte)
end; PFields5=^TFields5;
  TFields6=record case byte of 0: (Buf199: array[0..3] of byte; Val6: byte); 1: (Buf190: array[0..4] of byte; Val7: byte)
end; PFields6=^TFields6;
  TDataFields2=record case byte of 0: (z: array[1..4] of byte); 1: (v: array[0..1] of byte) end;
var
  EmulTotalPtr: pointer absolute EmulTotal;
  TabStopsView: TCharSet2 absolute TabStops;
  EmulBufView2: TCharSet absolute TabStops;
  AvtPrefixView: TStr80 absolute AvtPrefix;
  EmulFlag23Buffer: array[0..1] of byte absolute EmulFlag23;
  EmulBuf2Buffer: array[0..1] of longint absolute EmulBuf2;
  EmulBuf2Buffer2: array[0..1] of pointer absolute EmulBuf2;
  EmulAddrView: TCallBack12 absolute EmulAddr;
  EmulAddrWord: word absolute EmulAddr;
  EngAddrView: THandler7 absolute EngAddr;
  EngAddr2View: THandler5 absolute EngAddr2;
  EngAddr3View: THandler2 absolute EngAddr3;
  EngAddr4View: THandler3 absolute EngAddr4;
  EngAddr5View: THandler4 absolute EngAddr5;
  EngAddr6View: THandler9 absolute EngAddr6;
  EngAddr7View: THandler absolute EngAddr7;
  EngAddr8View: THandler8 absolute EngAddr8;
  EngAddr9View: TCallBack12 absolute EngAddr9;
  EmulAddr2View: TCallBack15 absolute EmulAddr2;
  EmulAddr3View: THandler6 absolute EmulAddr3;
{ Set the emulator state. }
procedure SetTermEmul(Arg: word; Arg2: word; var Arg3);
begin
  byte(Arg3) := 1;
  TOctetAt1(Arg3).v := 1;
  TOctetAt2(Arg3).v := TFieldRec(Arg).v;
  TOctetAt3(Arg3).v := TFieldRec(Arg2).v;
  TOctetAt4(Arg3).v := 1;
  TOctetAt5(Arg3).v := 1;
  TOctetAt6(Arg3).v := 0;
  TOctetAt7(Arg3).v := 7;
  TOctetAt8(Arg3).v := 7;
  TOctetAt9(Arg3).v := 0;
end;
{ Set the emulator state. }
procedure SetTermEmul2(Arg: byte; Arg2: byte; var Arg3);
var
  Val12: byte;
  Val13: byte absolute Val12;
  Val14: byte;
  Val15: byte absolute Val14;
begin
  Val13 := ((TOctetAt2(Arg3).v) - byte(Arg3)) + 1;
  Val15 := ((TOctetAt3(Arg3).v) - (TOctetAt1(Arg3).v)) + 1;
  if Arg>Val13 then begin
    TOctetAt4(Arg3).v := Val13;
  end else begin
    if Arg>0 then begin
      TOctetAt4(Arg3).v := Arg;
    end;
  end;
  if Arg2>Val15 then begin
    TOctetAt5(Arg3).v := Val15;
  end else begin
    if Arg2>0 then begin
      TOctetAt5(Arg3).v := Arg2;
    end;
  end;
end;
{ Call the emulator state. }
procedure RunTermEmul(Arg: byte; var Arg2);
begin
  EngAddr7View(byte(Arg2), TOctetAt1(Arg2).v, TOctetAt2(Arg2).v, TOctetAt3(Arg2).v, Arg);
end;
{ Set the emulator state. }
procedure SetTermEmul13(Arg: byte; Arg2: byte; var Arg3);
begin
  if Arg>(TOctetAt10(Arg3).v) then begin
    TOctetAt4(Arg3).v := TOctetAt10(Arg3).v;
  end else begin
    if Arg>0 then begin
      TOctetAt4(Arg3).v := Arg;
    end;
  end;
  if Arg2>EmulFlag15 then begin
    TOctetAt5(Arg3).v := EmulFlag15;
  end else begin
    if Arg2>0 then begin
      TOctetAt5(Arg3).v := Arg2;
    end;
  end;
  EngAddr3View(((TOctetAt4(Arg3).v) + byte(Arg3)) - 1, ((TOctetAt5(Arg3).v) + (TOctetAt1(Arg3).v)) - 1);
end;
{ Set the emulator state. }
procedure SetTermEmul4(Arg: integer; Arg2: integer; var Arg3);
begin
  Arg := (TOctetAt4(Arg3).v) + Arg;
  Arg2 := (TOctetAt5(Arg3).v) + Arg2;
  if Arg<1 then begin
    TOctetAt4(Arg3).v := 1;
  end else begin
    if (TOctetAt10(Arg3).v)<Arg then begin
      TOctetAt4(Arg3).v := TOctetAt10(Arg3).v;
    end else begin
      TOctetAt4(Arg3).v := TFieldRec(Arg).v;
    end;
  end;
  if Arg2<1 then begin
    TOctetAt5(Arg3).v := 1;
  end else begin
    if (TOctetAt11(Arg3).v)<Arg2 then begin
      TOctetAt5(Arg3).v := TOctetAt11(Arg3).v;
    end else begin
      TOctetAt5(Arg3).v := TFieldRec(Arg2).v;
    end;
  end;
  EngAddr3View(((TOctetAt4(Arg3).v) + byte(Arg3)) - 1, ((TOctetAt5(Arg3).v) + (TOctetAt1(Arg3).v)) - 1);
end;
{ Call the emulator state. }
procedure RunTermEmul2(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; var Arg6);
begin
  EngAddr7View((byte(Arg6) + Arg) - 1, ((TOctetAt1(Arg6).v) + Arg2) - 1, (byte(Arg6) + Arg3) - 1, ((TOctetAt1(Arg6).v) +
  Arg4) - 1, Arg5);
end;
{ Set the emulator state. }
procedure SetTermEmul5(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte; var Arg7);
begin
  if Arg6=0 then begin
    if Arg<3 then begin
      Arg6 := (Arg5 - Arg3) + 1;
    end else begin
      Arg6 := (Arg4 - Arg2) + 1;
    end;
  end;
  EngAddr4View(Arg, (byte(Arg7) + Arg2) - 1, ((TOctetAt1(Arg7).v) + Arg3) - 1, (byte(Arg7) + Arg4) - 1, ((TOctetAt1(
  Arg7).v) + Arg5) - 1, Arg6, TOctetAt8(
Arg7).v);
end;
{ Set the emulator state. }
procedure SetTermEmul6(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte; var Arg7);
var
  Val12: byte;
  Val13: byte absolute Val12;
  Val14: byte;
  Val15: byte absolute Val14;
begin
  Val13 := (byte(Arg7) + Arg3) - 1;
  Val15 := ((TOctetAt1(Arg7).v) + Arg4) - 1;
  if Val13>(TOctetAt2(Arg7).v) then begin
    Val13 := TOctetAt2(Arg7).v;
  end;
  if Val15>(TOctetAt3(Arg7).v) then begin
    Val15 := TOctetAt3(Arg7).v;
  end;
  EngAddr5View((byte(Arg7) + Arg) - 1, ((TOctetAt1(Arg7).v) + Arg2) - 1, Val13, Val15, Arg5, Arg6);
end;
{ Call the emulator state. }
procedure RunTermEmul3(var Arg);
begin
  if (TOctetAt12(Arg).v)<>0 then begin
    if (TOctetAt15(Arg).v)<>0 then begin
      SetTermEmul6(TOctetAt4(Arg).v, TOctetAt5(Arg).v, TOctetAt4(Arg).v, TOctetAt11(Arg).v, TOctetAt8(Arg).v, 32, Arg);
    end else begin
      SetTermEmul6(TOctetAt4(Arg).v, TOctetAt5(Arg).v, TOctetAt10(Arg).v, TOctetAt5(Arg).v, TOctetAt8(Arg).v, 32, Arg);
    end;
  end else begin
    if (TOctetAt15(Arg).v)<>0 then begin
      SetTermEmul6(TOctetAt4(Arg).v, 1, TOctetAt4(Arg).v, TOctetAt5(Arg).v, TOctetAt8(Arg).v, 32, Arg);
    end else begin
      SetTermEmul6(1, TOctetAt5(Arg).v, TOctetAt4(Arg).v, TOctetAt5(Arg).v, TOctetAt8(Arg).v, 32, Arg);
    end;
  end;
end;
{ Call the emulator state. }
procedure RunTermEmul4(var Arg);
begin
  if (TOctetAt12(Arg).v)<>0 then begin
    if (TOctetAt15(Arg).v)<>0 then begin
      SetTermEmul5(1, TOctetAt4(Arg).v, TOctetAt5(Arg).v, TOctetAt4(Arg).v, TOctetAt11(Arg).v, 1, Arg);
    end else begin
      SetTermEmul5(3, TOctetAt4(Arg).v, TOctetAt5(Arg).v, TOctetAt10(Arg).v, TOctetAt5(Arg).v, 1, Arg);
    end;
  end else begin
    if (TOctetAt15(Arg).v)<>0 then begin
      SetTermEmul5(2, TOctetAt4(Arg).v, 1, TOctetAt4(Arg).v, TOctetAt5(Arg).v, 1, Arg);
    end else begin
      SetTermEmul5(4, TOctetAt5(Arg).v, TOctetAt4(Arg).v, TOctetAt5(Arg).v, 1, 1, Arg);
    end;
  end;
end;
{ Call the emulator state. }
procedure RunTermEmul5(var Arg);
begin
  if (TOctetAt15(Arg).v)=0 then begin
    SetTermEmul5(1, 1, succ(TOctetAt5(Arg).v), TOctetAt10(Arg).v, TOctetAt11(Arg).v, 1, Arg);
  end else begin
    SetTermEmul5(3, succ(TOctetAt4(Arg).v), 1, TOctetAt10(Arg).v, TOctetAt11(Arg).v, 1, Arg);
  end;
end;
{ Call the emulator state. }
procedure RunTermEmul6(var Arg);
begin
  if (TOctetAt15(Arg).v)=0 then begin
    SetTermEmul5(2, 1, TOctetAt5(Arg).v, TOctetAt10(Arg).v, pred(TOctetAt11(Arg).v), 1, Arg);
  end else begin
    SetTermEmul5(4, TOctetAt4(Arg).v, 1, pred(TOctetAt10(Arg).v), TOctetAt11(Arg).v, 1, Arg);
  end;
end;
{ Call the emulator state. }
procedure RunTermEmul7(Arg: byte; var Arg2);
begin
  if (TOctetAt12(Arg2).v)<>0 then begin
    if (TOctetAt15(Arg2).v)<>0 then begin
      RunTermEmul2(TOctetAt4(Arg2).v, TOctetAt5(Arg2).v, TOctetAt4(Arg2).v, TOctetAt11(Arg2).v, Arg, Arg2);
    end else begin
      RunTermEmul2(TOctetAt4(Arg2).v, TOctetAt5(Arg2).v, TOctetAt10(Arg2).v, TOctetAt5(Arg2).v, Arg, Arg2);
    end;
  end else begin
    if (TOctetAt15(Arg2).v)<>0 then begin
      RunTermEmul2(TOctetAt4(Arg2).v, 1, TOctetAt4(Arg2).v, TOctetAt5(Arg2).v, Arg, Arg2);
    end else begin
      RunTermEmul2(1, TOctetAt5(Arg2).v, TOctetAt4(Arg2).v, TOctetAt5(Arg2).v, Arg, Arg2);
    end;
  end;
end;
{ Call the emulator state. }
procedure RunTermEmul8(Arg: byte; Arg2: byte; var Arg3);
begin
  EngAddr5View(byte(Arg3), TOctetAt1(Arg3).v, TOctetAt2(Arg3).v, TOctetAt3(Arg3).v, Arg, Arg2);
end;
{ Call the emulator state. }
procedure RunTermEmul9(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; var Arg5);
begin
  EngAddr2View((Arg + byte(Arg5)) - 1, (Arg2 + (TOctetAt1(Arg5).v)) - 1, Arg3, Arg4);
end;
{ Set the emulator state. }
procedure SetTermEmul7(Arg: byte; var Arg2);
begin
  with PFields(@PField(EmulTotal)^[Arg])^ do begin
    byte(Arg2) := Val2;
    TOctetAt1(Arg2).v := Val3;
    TOctetAt2(Arg2).v := Val4;
    TOctetAt3(Arg2).v := Val5;
    TOctetAt4(Arg2).v := Val6;
    TOctetAt5(Arg2).v := Val7;
    TOctetAt10(Arg2).v := ((TOctetAt2(Arg2).v) - byte(Arg2)) + 1;
    TOctetAt11(Arg2).v := ((TOctetAt3(Arg2).v) - (TOctetAt1(Arg2).v)) + 1;
    TOctetAt8(Arg2).v := Val8;
    TOctetAt9(Arg2).v := Val9;
    if EmulFlag3<>0 then begin
      TOctetAt6(Arg2).v := Val10 and 3;
    end else begin
      TOctetAt6(Arg2).v := 3;
    end;
    TOctetAt7(Arg2).v := Val10 and 12;
    TOctetAt12(Arg2).v := byte((Val10 and 16)=0);
    TDataFields(Arg2).v := byte((Val10 and 32)=0);
    TOctetAt14(Arg2).v := byte((Val10 and 64)=64);
    TOctetAt15(Arg2).v := byte((Val10 and 128)=128);
    TOctetAt16(Arg2).v := Val11;
  end;
  EngAddr3View((byte(Arg2) + (TOctetAt4(Arg2).v)) - 1, ((TOctetAt1(Arg2).v) + (TOctetAt5(Arg2).v)) - 1);
  EmulFlag4 := Arg;
end;
{ Set the emulator state. }
procedure SetTermEmul8(var Arg);
begin
  with PFields2(@PField(EmulTotal)^[EmulFlag4])^ do begin
    Val2 := byte(Arg);
    Val3 := TOctetAt1(Arg).v;
    Val4 := TOctetAt2(Arg).v;
    Val5 := TOctetAt3(Arg).v;
    Val6 := TOctetAt4(Arg).v;
    Val7 := TOctetAt5(Arg).v;
    Val8 := TOctetAt8(Arg).v;
    Val9 := TOctetAt9(Arg).v;
    Val10 := ((TOctetAt15(Arg).v) shl 7) or (((TOctetAt14(Arg).v) shl 6) or ((((TOctetAt6(Arg).v) or (TOctetAt7(Arg).v))
  or ((byte((TOctetAt12(
Arg).v)=0)) shl 4)) or ((byte((TDataFields(Arg).v)=0)) shl 5)));
    Val11 := TOctetAt16(Arg).v;
  end;
end;
{ Process the emulator state. }
procedure ProcessTermEmul;
var
  Val12: byte;
  Val13: byte absolute Val12;
begin
  if EmulFlag37<EmulFlag43 then begin
    for Val13 := succ(EmulFlag37) to EmulFlag43 do begin
      if Val13 in TabStopsView then begin
        SetTermEmul13(Val13, EmulFlag38, EmulFlag33);
        exit;
      end;
    end;
  end;
end;
{ Set the emulator state. }
procedure SetTermEmul14(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte);
begin
  if Arg>Arg3 then begin
    Arg := Arg3;
  end;
  if Arg2>Arg4 then begin
    Arg2 := Arg4;
  end;
  EngAddr5View(Arg, Arg2, Arg3, Arg4, Arg5, Arg6);
end;
{ Set the emulator state. }
procedure SetTermEmul15(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte);
begin
  if Arg6=0 then begin
    if Arg<3 then begin
      Arg6 := (Arg5 - Arg3) + 1;
    end else begin
      Arg6 := (Arg4 - Arg2) + 1;
    end;
  end;
  EngAddr4View(Arg, Arg2, Arg3, Arg4, Arg5, Arg6, EmulFlag41);
end;
{ Install the service routine. }
procedure DispatchTermEmul(Arg: byte);
begin
  if Arg=27 then begin
    EmulAddr := @RunTermEmul10;
  end else begin
    if (EmulFlag52<>0) and (Arg>=128) and (Arg<=159) then begin
      RunTermEmul10(Arg - 64);
    end else begin
      if EmulAddr3View(Arg)<>0 then begin
        if Arg in [7..10, 12..13] then begin
          case Arg of
            13: begin
              SetTermEmul13(1, EmulFlag38, EmulFlag33);
              EmulFlag47 := 0;
            end;
            10: begin
              if EmulFlag38=EmulFlag44 then begin
                SetTermEmul15(1, 1, EmulFlag50, EmulFlag43, EmulFlag44, 1);
              end else begin
                SetTermEmul13(EmulFlag37, succ(EmulFlag38), EmulFlag33);
                if EmulFlag47<>0 then begin
                  SetTermEmul15(2, 1, EmulFlag38, EmulFlag43, EmulFlag44, 1);
                end;
              end;
            end;
            8: begin
              SetTermEmul13(pred(EmulFlag37), EmulFlag38, EmulFlag33);
              if EmulFlag47<>0 then begin
                SetTermEmul15(3, EmulFlag37, EmulFlag38, EmulFlag43, EmulFlag38, 1);
              end else begin
                if EmulFlag19<>0 then begin
                  RunTermEmul9(EmulFlag37, EmulFlag38, EmulFlag41, 32, EmulFlag33);
                end;
              end;
            end;
            9: begin
              ProcessTermEmul;
            end;
            12: begin
              RunTermEmul8(POctetAt8(EmulTotal)^.v, 32, EmulFlag33);
              SetTermEmul13(1, 1, EmulFlag33);
            end;
            7: begin
              RunSoundQ5;
            end;
          end;
        end else begin
          if (Arg<>0) or (EmulFlag18=0) then begin
            if EmulFlag47<>0 then begin
              SetTermEmul15(4, EmulFlag37, EmulFlag38, EmulFlag43, EmulFlag38, 1);
            end;
            RunTermEmul9(EmulFlag37, EmulFlag38, EmulFlag41, Arg, EmulFlag33);
            if (EmulFlag3=0) and (EmulFlag37=EmulFlag43) then begin
              SetTermEmul13(1, EmulFlag38, EmulFlag33);
            end else begin
              if EmulFlag37=EmulFlag43 then begin
                if EmulFlag38=EmulFlag44 then begin
                  SetTermEmul15(1, 1, EmulFlag50, EmulFlag43, EmulFlag44, 1);
                  SetTermEmul13(1, EmulFlag38, EmulFlag33);
                end else begin
                  SetTermEmul13(1, succ(EmulFlag38), EmulFlag33);
                end;
              end else begin
                SetTermEmul13(succ(EmulFlag37), EmulFlag38, EmulFlag33);
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Call the emulator state. }
procedure RunTermEmul10(Arg: word);
var
  Arg9: array[1..2] of byte;
  { Install the service routine. }
  procedure TermEmulClearBuffer;
  begin
    if (EmulFlag20<>0) and (EmulFlag9<>0) then begin
      EmulAddr := @DispatchTermEmul5;
    end else begin
      EmulAddr := @DispatchTermEmul;
    end;
    DispatchTermEmul(TFieldRec(Arg).v);
    exit;
  end;
begin
  case TFieldRec(Arg).v of
    91: begin
      EmulFlag59 := 1;
      EmulAddr := @TermEmulClearBuffer2;
      fillchar(EmulFlag24, 180, 0);
      exit;
    end;
    65: begin
      SetTermEmul13(EmulFlag37, pred(EmulFlag38), EmulFlag33);
    end;
    66: begin
      SetTermEmul13(EmulFlag37, succ(EmulFlag38), EmulFlag33);
    end;
    67: begin
      SetTermEmul13(succ(EmulFlag37), EmulFlag38, EmulFlag33);
    end;
    68: begin
      if EmulFlag17<>0 then begin
        SetTermEmul13(pred(EmulFlag37), EmulFlag38, EmulFlag33);
      end else begin
        if succ(EmulFlag38)>EmulFlag44 then begin
          SetTermEmul15(1, 1, EmulFlag50, EmulFlag43, EmulFlag44, 1);
        end else begin
          SetTermEmul13(EmulFlag37, succ(EmulFlag38), EmulFlag33);
        end;
      end;
    end;
    69: begin
      if EmulFlag17<>0 then begin
        RunTermEmul8(POctetAt8(EmulTotal)^.v, 32, EmulFlag33);
      end else begin
        if EmulFlag38=EmulFlag44 then begin
          SetTermEmul15(1, 1, EmulFlag50, EmulFlag43, EmulFlag44, 1);
        end else begin
          SetTermEmul13(1, succ(EmulFlag38), EmulFlag33);
        end;
      end;
    end;
    72: begin
      if EmulFlag17<>0 then begin
        SetTermEmul13(1, 1, EmulFlag33);
      end else begin
        EmulBufView2 := EmulBufView2+[EmulFlag37];
      end;
    end;
    73: begin
      if EmulFlag17<>0 then begin
        if EmulFlag38=1 then begin
          SetTermEmul15(2, 1, EmulFlag50, EmulFlag43, EmulFlag44, 1);
        end else begin
          SetTermEmul13(EmulFlag37, pred(EmulFlag38), EmulFlag33);
        end;
      end else begin
        ProcessTermEmul;
      end;
    end;
    74: begin
      if EmulFlag17<>0 then begin
        SetTermEmul14(1, EmulFlag38, EmulFlag43, EmulFlag44, EmulFlag41, 0);
      end else begin
        TermEmulClearBuffer;
      end;
    end;
    75: begin
      if EmulFlag17<>0 then begin
        SetTermEmul14(EmulFlag37, EmulFlag38, EmulFlag43, EmulFlag38, EmulFlag41, 0);
      end else begin
        TermEmulClearBuffer;
      end;
    end;
    76: begin
      if EmulFlag17<>0 then begin
        SetTermEmul15(2, 1, succ(EmulFlag38), EmulFlag43, EmulFlag44, 1);
      end else begin
        TermEmulClearBuffer;
      end;
    end;
    77: begin
      if EmulFlag17<>0 then begin
        SetTermEmul15(1, 1, EmulFlag38, EmulFlag43, EmulFlag44, 1);
      end else begin
        if EmulFlag34=1 then begin
          SetTermEmul15(2, 1, EmulFlag50, EmulFlag43, EmulFlag51, 1);
        end else begin
          SetTermEmul13(EmulFlag37, pred(EmulFlag38), EmulFlag33);
        end;
      end;
    end;
    78: begin
      if EmulFlag17<>0 then begin
        SetTermEmul15(3, EmulFlag37, EmulFlag38, EmulFlag43, EmulFlag38, 1);
      end else begin
        TermEmulClearBuffer;
      end;
    end;
    79: begin
      if EmulFlag17<>0 then begin
        EmulFlag47 := 0;
      end else begin
        TermEmulClearBuffer;
      end;
    end;
    89, 32: begin
      if EmulFlag17<>0 then begin
        EmulAddr := @DispatchTermEmul2;
        fillchar(EmulFlag24, 180, 0);
        EmulFlag59 := 1;
        EmulFlag32 := TFieldRec(Arg).v;
        exit;
      end else begin
        TermEmulClearBuffer;
      end;
    end;
    90: begin
      if EmulFlag17<>0 then begin
        EngAddrView(#27'/Z');
      end else begin
        EngAddrView(AvtPrefixView);
      end;
    end;
    70: begin
      if EmulFlag17=0 then begin
        TermEmulClearBuffer;
      end;
    end;
    71: begin
      if EmulFlag17=0 then begin
        TermEmulClearBuffer;
      end;
    end;
    64: begin
      EmulFlag47 := 1;
    end;
    62: begin
    end;
    61: begin
    end;
    55: begin
      EmulFlag60 := EmulFlag37;
      EmulFlag61 := EmulFlag38;
      EmulFlag62 := EmulFlag41;
    end;
    56: begin
      SetTermEmul13(EmulFlag60, EmulFlag61, EmulFlag33);
      EmulFlag41 := EmulFlag62;
    end;
    else begin
      TermEmulClearBuffer;
    end;
  end;
  if (EmulFlag20<>0) and (EmulFlag9<>0) then begin
    EmulAddr := @DispatchTermEmul5;
  end else begin
    EmulAddr := @DispatchTermEmul;
  end;
end;
{ Install the service routine. }
procedure TermEmulClearBuffer2(Arg: byte);
begin
  case Arg of
    48..57: begin
      EmulFlag23Buffer[EmulFlag59] := (EmulFlag23Buffer[EmulFlag59] * 10) + (Arg - 48);
    end;
    59: begin
      if EmulFlag59<180 then begin
        inc(EmulFlag59);
      end;
    end;
    63: begin
      EmulFlag12 := 1;
    end;
    77: begin
      if (KeysFlag2<>0) and (EmulFlag59=1) then begin
        fillchar(EmulFlag24, 180, 0);
        EmulFlag24 := 77;
        EmulFlag59 := 2;
        EmulAddr := @TermEmulUpperChar;
      end else begin
        TermEmulFormatNumber(Arg);
      end;
    end;
    else begin
      TermEmulFormatNumber(Arg);
    end;
  end;
end;
{ Install the service routine. }
procedure TermEmulCopyData;
var
  Val16: array[1..4] of byte;
  Total8: longint absolute Val16;
  Num6: word absolute Val16;
  Buf200: array[1..4] of byte;
  Total9: longint absolute Buf200;
  Buf201: array[1..4] of byte;
  Total10: longint absolute Buf201;
  Num7: word absolute Buf201;
  Buf202: array[1..4] of byte;
  Total11: longint absolute Buf202;
  Num8: word absolute Buf202;
  Buf203: array[1..4] of byte;
  Total12: longint absolute Buf203;
  Buf204: array[1..2] of byte;
  Idx: integer absolute Buf204;
  Buf205: array[1..2] of byte;
  Val17: byte absolute Buf205;
  Idx2: integer absolute Buf205;
  Buf206: array[1..2] of byte;
  Idx3: integer absolute Buf206;
  Val18: byte;
  Val19: byte absolute Val18;
  Temp: shortint absolute Val18;
  Val20: byte;
  Val21: byte absolute Val20;
  Temp2: shortint absolute Val20;
  Buf207: array[1..4] of byte;
  Val22: byte;
  Val23: byte absolute Val22;
  Val24: byte;
  Val25: byte absolute Val24;
  Temp3: string absolute Val24;
begin
  if (EmulFlag20<>0) and (EmulFlag9<>0) then begin
    EmulAddr := @DispatchTermEmul5;
  end else begin
    EmulAddr := @DispatchTermEmul;
  end;
  Idx3 := 1;
  while EmulFlag59>Idx3 do begin
    case EmulFlag23Buffer[Idx3] of
      77: begin
        case EmulFlag23Buffer[Idx3 + 1] of
          70: begin
          end;
          66: begin
          end;
          78: begin
            EmulFlag58 := 1;
          end;
          76: begin
            EmulFlag58 := 2;
          end;
          83: begin
            EmulFlag58 := 3;
          end;
        end;
        inc(Idx3);
      end;
      65..71: begin
        Val21 := (EmulFlag23Buffer[Idx3] - 65) shl 1;
        Idx := 0;
        if (EmulFlag23Buffer[Idx3 + 1])=43 then begin
          inc(Val21);
          if Temp2>13 then begin
            Val21 := 0;
            Idx := 1;
          end;
          inc(Idx3);
        end else begin
          if (EmulFlag23Buffer[Idx3 + 1])=45 then begin
            dec(Val21);
            if Temp2<0 then begin
              Val21 := 13;
              Idx := -1;
            end;
            inc(Idx3);
          end;
        end;
        Val19 := EmulFlag55 + Idx;
        Total9 := EmulFlag57;
        if (EmulFlag23Buffer[Idx3 + 1]) in [48..57] then begin
          Idx := Idx3 + 1;
          while (EmulFlag23Buffer[Idx + 1]) in [48..57] do begin
            inc(Idx);
          end;
          Idx2 := Idx - Idx3;
          move(EmulFlag23Buffer[Idx3 + 1], Val23, Idx - Idx3);
          Val25 := Idx - Idx3;
          val(Temp3, Total9, Idx);
          if Total9>64 then begin
            Total9 := 64;
          end;
          if Total9<=0 then begin
            Total9 := 1;
          end;
          inc(Idx3, Idx2);
        end;
        Idx2 := (1092 div (integer(word(EmulFlag56) div 4))) div Total9;
        if Idx2=0 then begin
          Idx2 := 1;
        end;
        while (EmulFlag23Buffer[Idx3 + 1])=46 do begin
          Idx2 := (15 * Idx2) div 10;
          inc(Idx3);
        end;
        if (KeysFlag and 2)=2 then begin
          case EmulFlag58 of
            1: begin
              SetSoundQ3(Val21, Val19, (7 * Idx2) div 8);
              SetSoundQ3(14, 0, Idx2 div 8);
            end;
            2: begin
              SetSoundQ3(Val21, Val19, Val17);
            end;
            3: begin
              Idx2 := (Idx2 * 3) div 4;
              if Idx2=0 then begin
                SetSoundQ3(Val21, Val19, 1);
                SetSoundQ3(14, Val19, 1);
              end else begin
                SetSoundQ3(Val21, Val19, (Idx2 * 3) div 4);
                SetSoundQ3(14, 0, Idx2 div 4);
              end;
            end;
          end;
        end;
      end;
      78: begin
      end;
      79: begin
        EmulFlag55 := EmulFlag23Buffer[Idx3 + 1];
        if EmulFlag55>6 then begin
          EmulFlag55 := 6;
        end;
        inc(Idx3);
      end;
      76: begin
        EmulFlag57 := EmulFlag23Buffer[Idx3 + 1];
        if EmulFlag57>64 then begin
          EmulFlag57 := 64;
        end;
        if EmulFlag57=0 then begin
          EmulFlag57 := 1;
        end;
        inc(Idx3);
      end;
      80: begin
        Idx := EmulFlag23Buffer[Idx3 + 1];
        if Idx>64 then begin
          Idx := 64;
        end;
        SetSoundQ3(14, 0, ((364 div (integer(word(EmulFlag56) div 4))) div EmulFlag57) * Idx);
        inc(Idx3);
      end;
      84: begin
        EmulFlag56 := EmulFlag23Buffer[Idx3 + 1];
        if EmulFlag56<32 then begin
          EmulFlag56 := 32;
        end;
        inc(Idx3);
      end;
      62: begin
        if EmulFlag55<6 then begin
          inc(EmulFlag55);
        end;
      end;
      60: begin
        if EmulFlag55>0 then begin
          dec(EmulFlag55);
        end;
      end;
      59, 48..57: begin
        if (EmulFlag23Buffer[Idx3 + 1]) in [48..57, 59] then begin
          Total8 := 0;
          Total9 := 0;
          Total10 := 0;
          Total11 := 0;
          Total12 := 0;
          if EmulFlag23Buffer[Idx3]=59 then begin
            inc(Idx3);
          end else begin
            while (EmulFlag23Buffer[Idx3]<>59) and (EmulFlag59>Idx3) do begin
              Total8 := (EmulFlag23Buffer[Idx3] - 48) + (Total8 * 10);
              inc(Idx3);
            end;
          end;
          if Total8<0 then begin
            Total8 := 0;
          end;
          if Total8>10000 then begin
            Total8 := 10000;
          end;
          inc(Idx3);
          while (EmulFlag23Buffer[Idx3]<>59) and (EmulFlag59>Idx3) do begin
            Total9 := (EmulFlag23Buffer[Idx3] - 48) + (Total9 * 10);
            inc(Idx3);
          end;
          if Total9<0 then begin
            Total9 := 0;
          end;
          if Total9>10000 then begin
            Total9 := 10000;
          end;
          inc(Idx3);
          while (EmulFlag23Buffer[Idx3]<>59) and (EmulFlag59>Idx3) do begin
            Total10 := (EmulFlag23Buffer[Idx3] - 48) + (Total10 * 10);
            inc(Idx3);
          end;
          if Total10<0 then begin
            Total10 := 0;
          end;
          if Total10>10000 then begin
            Total10 := 10000;
          end;
          inc(Idx3);
          while (EmulFlag23Buffer[Idx3]<>59) and (EmulFlag59>Idx3) do begin
            Total11 := (EmulFlag23Buffer[Idx3] - 48) + (Total11 * 10);
            inc(Idx3);
          end;
          if Total11<0 then begin
            Total11 := 0;
          end;
          if Total11>65535 then begin
            Total11 := 65535;
          end;
          inc(Idx3);
          Val19 := 1;
          if EmulFlag23Buffer[Idx3]=45 then begin
            Val19 := 255;
            inc(Idx3);
          end;
          while (EmulFlag23Buffer[Idx3]<>32) and (EmulFlag59>Idx3) do begin
            Total12 := (EmulFlag23Buffer[Idx3] - 48) + (Total12 * 10);
            inc(Idx3);
          end;
          Total12 := integer(Temp) * Total12;
          if Total12<(-1000) then begin
            Total12 := -1000;
          end;
          if Total12>1000 then begin
            Total12 := 1000;
          end;
          if (KeysFlag and 2)=2 then begin
            for Idx := 1 to Num7 do begin
              ScanSoundQ(Num6, integer(Total9 div 55));
              WaitMillis(Num8);
              inc(Total8, Total12);
            end;
          end;
        end;
      end;
    end;
    inc(Idx3);
  end;
end;
{ Convert the character to upper case. }
procedure TermEmulUpperChar(Arg: byte);
begin
  if (not (Arg in [10, 13..14, 27])) and (EmulFlag59<180) then begin
    if (Arg in [48..57]) and (not ((EmulFlag23Buffer[EmulFlag59 - 1]) in [32, 35, 43, 45, 48..57, 59, 65..71])) then begin
      EmulFlag54 := 1;
      EmulFlag23Buffer[EmulFlag59] := (EmulFlag23Buffer[EmulFlag59] * 10) + (Arg - 48);
    end else begin
      if EmulFlag54<>0 then begin
        EmulFlag54 := 0;
        inc(EmulFlag59);
      end;
      EmulFlag23Buffer[EmulFlag59] := byte(upcase(chr(Arg)));
      inc(EmulFlag59);
    end;
  end else begin
    TermEmulCopyData;
  end;
end;
{ Install the service routine. }
procedure DispatchTermEmul2(Arg: byte);
begin
  case EmulFlag32 of
    89: begin
      EmulFlag23Buffer[EmulFlag59] := Arg - 31;
      if EmulFlag59>=2 then begin
        SetTermEmul13(EmulFlag25, EmulFlag24, EmulFlag33);
        if (EmulFlag20<>0) and (EmulFlag9<>0) then begin
          EmulAddr := @DispatchTermEmul5;
        end else begin
          EmulAddr := @DispatchTermEmul;
        end;
        EmulFlag59 := 1;
      end else begin
        inc(EmulFlag59);
      end;
    end;
    32: begin
      case Arg of
        70: begin
          EmulFlag52 := 0;
        end;
        71: begin
          EmulFlag52 := 1;
        end;
        64: begin
          SetTermEmul15(3, 1, EmulFlag50, EmulFlag43, EmulFlag44, EmulFlag24);
        end;
        65: begin
          SetTermEmul15(4, 1, EmulFlag50, EmulFlag43, EmulFlag44, EmulFlag24);
        end;
      end;
    end;
    35: begin
      if Arg=56 then begin
        RunTermEmul8(EmulFlag41, 69, EmulFlag33);
      end;
    end;
  end;
end;
{ Install the service routine. }
procedure TermEmulFormatNumber(Arg: byte);
var
  Buf207: array[1..2] of byte;
  Val26: byte;
  Temp4: TStr2 absolute Val26;
  Buf208: array[1..3] of byte;
  Idx4: integer absolute Buf208;
  Temp5: TStr2 absolute Buf208;
  Val27: byte;
  Val28: byte absolute Val27;
begin
  if (EmulFlag20<>0) and (EmulFlag9<>0) then begin
    EmulAddr := @DispatchTermEmul5;
  end else begin
    EmulAddr := @DispatchTermEmul;
  end;
  case Arg of
    109: begin
      Val28 := EmulFlag41;
      for Idx4 := 1 to EmulFlag59 do begin
        case EmulFlag23Buffer[Idx4] of
          0: begin
            Val28 := 7;
          end;
          1: begin
            Val28 := (Val28 and 255) or 8;
          end;
          5: begin
            Val28 := Val28 or 128;
          end;
          30..37: begin
            case EmulFlag23Buffer[Idx4] of
              30: begin
                Val28 := Val28 and 248;
              end;
              31: begin
                Val28 := (Val28 and 248) or 4;
              end;
              32: begin
                Val28 := (Val28 and 248) or 2;
              end;
              33: begin
                Val28 := (Val28 and 248) or 6;
              end;
              34: begin
                Val28 := (Val28 and 248) or 1;
              end;
              35: begin
                Val28 := (Val28 and 248) or 5;
              end;
              36: begin
                Val28 := (Val28 and 248) or 3;
              end;
              37: begin
                Val28 := (Val28 and 248) or 7;
              end;
            end;
          end;
          40..47: begin
            case EmulFlag23Buffer[Idx4] of
              40: begin
                Val28 := Val28 and 143;
              end;
              41: begin
                Val28 := (Val28 and 143) or 64;
              end;
              42: begin
                Val28 := (Val28 and 143) or 32;
              end;
              43: begin
                Val28 := (Val28 and 143) or 96;
              end;
              44: begin
                Val28 := (Val28 and 143) or 16;
              end;
              45: begin
                Val28 := (Val28 and 143) or 80;
              end;
              46: begin
                Val28 := (Val28 and 143) or 48;
              end;
              47: begin
                Val28 := (Val28 and 143) or 112;
              end;
            end;
          end;
          21, 22, 2: begin
            Val28 := Val28 and 247;
          end;
          7: begin
            Val28 := (Val28 and 136) or 112;
          end;
          27: begin
            Val28 := (Val28 and 136) or 7;
          end;
          24: begin
            Val28 := (Val28 and 248) or 4;
          end;
          25: begin
            Val28 := Val28 and 127;
          end;
          4: begin
            Val28 := (Val28 and 248) or 1;
          end;
          8: begin
            Val28 := (Val28 and 240) or ((Val28 and 240) shr 4);
          end;
        end;
      end;
      EmulFlag41 := Val28;
    end;
    67: begin
      if EmulFlag24=0 then begin
        EmulFlag24 := 1;
      end;
      SetTermEmul13(EmulFlag37 + EmulFlag24, EmulFlag38, EmulFlag33);
    end;
    68: begin
      if EmulFlag24=0 then begin
        EmulFlag24 := 1;
      end;
      if EmulFlag37<=EmulFlag24 then begin
        EmulFlag37 := 1;
        SetTermEmul13(EmulFlag37, EmulFlag38, EmulFlag33);
      end else begin
        SetTermEmul13(EmulFlag37 - EmulFlag24, EmulFlag38, EmulFlag33);
      end;
    end;
    65: begin
      if EmulFlag24=0 then begin
        EmulFlag24 := 1;
      end;
      SetTermEmul13(EmulFlag37, EmulFlag38 - EmulFlag24, EmulFlag33);
    end;
    66: begin
      if EmulFlag24=0 then begin
        EmulFlag24 := 1;
      end;
      SetTermEmul13(EmulFlag37, EmulFlag38 + EmulFlag24, EmulFlag33);
    end;
    72, 102: begin
      if EmulFlag24=0 then begin
        EmulFlag24 := 1;
      end;
      if EmulFlag25=0 then begin
        EmulFlag25 := 1;
      end;
      SetTermEmul13(EmulFlag25, EmulFlag24, EmulFlag33);
    end;
    74: begin
      if (UtilFlag2<>0) and (EmulFlag59=1) then begin
        EmulFlag24 := 2;
      end;
      case EmulFlag24 of
        2: begin
          RunTermEmul8(EmulFlag41, 32, EmulFlag33);
          if UtilFlag2<>0 then begin
            SetTermEmul13(1, 1, EmulFlag33);
          end;
        end;
        0: begin
          if EmulFlag38<EmulFlag44 then begin
            SetTermEmul14(1, succ(EmulFlag38), EmulFlag43, EmulFlag44, EmulFlag41, 0);
          end;
          SetTermEmul14(EmulFlag37, EmulFlag38, EmulFlag43, EmulFlag38, EmulFlag41, 0);
        end;
        1: begin
          if EmulFlag38>1 then begin
            SetTermEmul14(1, 1, EmulFlag43, pred(EmulFlag38), EmulFlag41, 0);
          end;
          SetTermEmul14(1, EmulFlag38, EmulFlag37, EmulFlag38, EmulFlag41, 0);
        end;
      end;
    end;
    75: begin
      case EmulFlag24 of
        0: begin
          SetTermEmul14(EmulFlag37, EmulFlag38, EmulFlag43, EmulFlag38, EmulFlag41, 0);
        end;
        1: begin
          SetTermEmul14(1, EmulFlag38, EmulFlag37, EmulFlag38, EmulFlag41, 0);
        end;
        2: begin
          SetTermEmul14(1, EmulFlag38, EmulFlag43, EmulFlag38, EmulFlag41, 0);
        end;
      end;
    end;
    76: begin
      if EmulFlag24=0 then begin
        EmulFlag24 := 1;
      end;
      SetTermEmul15(2, 1, EmulFlag38, EmulFlag43, EmulFlag44, EmulFlag24);
    end;
    77: begin
      if EmulFlag24=0 then begin
        EmulFlag24 := 1;
      end;
      SetTermEmul15(1, 1, EmulFlag38, EmulFlag43, EmulFlag44, EmulFlag24);
    end;
    80: begin
      if EmulFlag24=0 then begin
        EmulFlag24 := 1;
      end;
      SetTermEmul15(3, EmulFlag37, EmulFlag38, EmulFlag43, EmulFlag38, EmulFlag24);
    end;
    64: begin
      if EmulFlag24=0 then begin
        EmulFlag24 := 1;
      end;
      SetTermEmul15(4, EmulFlag37, EmulFlag38, EmulFlag43, EmulFlag38, EmulFlag24);
    end;
    115: begin
      EmulFlag60 := EmulFlag37;
      EmulFlag61 := EmulFlag38;
    end;
    117: begin
      SetTermEmul13(EmulFlag60, EmulFlag61, EmulFlag33);
    end;
    110: begin
      case EmulFlag24 of
        5: begin
          EngAddrView(#27'[0n');
        end;
        6: begin
          str(EmulFlag37, Temp5);
          str(EmulFlag38, Temp4);
          if EmulFlag24=6 then begin
            EngAddrView(#27'['+Temp5+';'+Temp4+'R');
          end;
        end;
      end;
    end;
    114: begin
      if EmulFlag59=1 then begin
        EmulFlag34 := 1;
        EmulFlag36 := EmulFlag15;
      end else begin
        EmulFlag50 := EmulFlag24;
        if EmulFlag59>1 then begin
          EmulFlag36 := EmulFlag25;
          EmulFlag51 := EmulFlag25;
        end;
      end;
      EmulFlag44 := EmulFlag51;
    end;
    103: begin
      case EmulFlag24 of
        0: begin
          EmulBufView2 := EmulBufView2-[EmulFlag37];
        end;
        3: begin
          EmulBufView2 := [];
        end;
      end;
    end;
    99: begin
      EngAddrView(#27'[?6c');
    end;
    108, 104: begin
      if EmulFlag12=0 then begin
        case EmulFlag24 of
          4: begin
            EmulFlag47 := byte(Arg=104);
          end;
          20: begin
            EmulFlag21 := byte(Arg=104);
          end;
        end;
      end else begin
        case EmulFlag24 of
          2: begin
            EmulFlag17 := byte(Arg=108);
          end;
          5: begin
            EmulFlag53 := byte(Arg=104);
          end;
          6: begin
            EmulFlag11 := byte(Arg=104);
            EmulFlag44 := (EmulFlag51 - EmulFlag50) + 1;
          end;
          7: begin
            if Arg=104 then begin
              EmulFlag39 := 0;
            end else begin
              EmulFlag39 := 3;
            end;
          end;
          25: begin
            if Arg=104 then begin
              EngAddr9View(4);
            end else begin
              EngAddr9View(12);
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Initialise the work area. }
procedure TermEmulClearBuffer4;
begin
  EmulFlag50 := 1;
  EmulFlag51 := EmulFlag15;
  EmulFlag44 := EmulFlag51;
  fillchar(EmulFlag24, 180, 0);
  EmulFlag60 := 1;
  EmulFlag61 := 1;
  EmulFlag62 := 7;
  EmulFlag59 := 1;
  EmulFlag53 := 0;
  EmulFlag52 := 0;
  EmulFlag56 := 120;
  EmulFlag55 := 4;
  EmulFlag57 := 4;
  EmulFlag54 := 0;
  EmulFlag58 := 1;
end;
{ Return the emulator state. }
function GetTermEmul: byte;
begin
  GetTermEmul := byte(((ofs(EmulFlag)<>EmulAddrWord) and (ofs(EmulFlag2)<>EmulAddrWord)) or (EmulFlag6>0));
end;
{ Call the emulator state. }
procedure RunTermEmul11(Arg: byte; Arg2: byte);
begin
  SetTermEmul13(Arg, Arg2, EmulFlag33);
end;
{ Install the service routine. }
procedure ProcessTermEmul2(Arg: word; Arg2: word);
var
  Val14: array[1..2] of byte;
  Num9: word absolute Val14;
  Val26: byte;
  Val29: byte absolute Val26;
  Val16: byte;
  Val30: byte absolute Val16;
begin
  Val29 := CursorCol;
  Val30 := CursorRow;
  EmulFlag16 := TFieldRec(Arg).v;
  EmulFlag15 := TFieldRec(Arg2).v;
  TermEmulClearBuffer4;
  for Num9 := 0 to 255 do begin
    SetTermEmul(Arg, Arg2, PField(EmulTotal)^[Num9]);
  end;
  SetTermEmul7(0, EmulFlag33);
  SetTermEmul12(Val29, Val30);
  EmulFlag5 := 0;
  EmulFlag6 := 0;
  EmulFlag7 := 1;
  EmulFlag8 := 0;
  EmulFlag9 := 1;
  EmulFlag10 := 0;
  EmulAddr := @DispatchTermEmul5;
  KeysFlag2 := 1;
  EmulFlag20 := 0;
  EmulFlag19 := 1;
  AvtReply := 49;
  EmulFlag52 := 0;
  EmulFlag17 := 0;
  EmulFlag18 := 0;
  EmulFlag14 := 3;
end;
{ Install the service routine. }
procedure DispatchTermEmul3(Arg: byte);
begin
  EmulFlag11 := 1;
  ProcessTermEmul2(EmulFlag16, EmulFlag15);
  case Arg of
    0: begin
      EmulFlag10 := 1;
      EmulFlag7 := 0;
      EmulAddr := @DispatchTermEmul4;
    end;
    1: begin
      SetTermEmul9;
    end;
    2: begin
      SetTermEmul10(1);
    end;
    4: begin
      SetTermEmul9;
      EmulFlag39 := 3;
      EmulFlag17 := 1;
      EmulFlag18 := 1;
      EmulFlag19 := 0;
      KeysFlag2 := 0;
    end;
  end;
  EmulFlag14 := Arg;
end;
{ Dispatch the emulator state. }
procedure DispatchTermEmul4(Arg: byte);
var
  Val14: array[1..2] of byte;
  Num9: word absolute Val14;
begin
  if EmulAddr3View(Arg)<>0 then begin
    if Arg in [7..10, 13] then begin
      case Arg of
        13: begin
          if EmulFlag39=2 then begin
            EmulFlag39 := 0;
            EmulFlag45 := 1;
            EmulFlag48 := 0;
          end;
          if EmulFlag45<>0 then begin
            if EmulFlag48<>0 then begin
              SetTermEmul13(0, 1, EmulFlag33);
            end else begin
              SetTermEmul13(1, 0, EmulFlag33);
            end;
          end else begin
            if EmulFlag48<>0 then begin
              SetTermEmul13(0, 255, EmulFlag33);
            end else begin
              SetTermEmul13(255, 0, EmulFlag33);
            end;
          end;
          if EmulFlag39=1 then begin
            EmulFlag45 := byte(EmulFlag45=0);
          end;
        end;
        10: begin
          if EmulFlag46<>0 then begin
            if EmulFlag48<>0 then begin
              if EmulFlag37=EmulFlag43 then begin
                SetTermEmul5(3, 1, 1, EmulFlag43, EmulFlag44, 1, EmulFlag33);
              end;
              SetTermEmul4(1, 0, EmulFlag33);
            end else begin
              if EmulFlag38=EmulFlag44 then begin
                SetTermEmul5(1, 1, 1, EmulFlag43, EmulFlag44, 1, EmulFlag33);
              end;
              SetTermEmul4(0, 1, EmulFlag33);
            end;
          end else begin
            if EmulFlag48<>0 then begin
              if EmulFlag37=1 then begin
                SetTermEmul5(4, 1, 1, EmulFlag43, EmulFlag44, 1, EmulFlag33);
              end;
              SetTermEmul4(-1, 0, EmulFlag33);
            end else begin
              if EmulFlag38=1 then begin
                SetTermEmul5(2, 1, 1, EmulFlag43, EmulFlag44, 1, EmulFlag33);
              end;
              SetTermEmul4(0, -1, EmulFlag33);
            end;
          end;
        end;
        8: begin
          if EmulFlag49=0 then begin
            if EmulFlag45<>0 then begin
              if EmulFlag48<>0 then begin
                SetTermEmul4(0, -1, EmulFlag33);
              end else begin
                SetTermEmul4(-1, 0, EmulFlag33);
              end;
            end else begin
              if EmulFlag48<>0 then begin
                SetTermEmul4(0, 1, EmulFlag33);
              end else begin
                SetTermEmul4(1, 0, EmulFlag33);
              end;
            end;
            if EmulFlag19<>0 then begin
              RunTermEmul9(EmulFlag37, EmulFlag38, EmulFlag41, 32, EmulFlag33);
            end;
          end else begin
            if EmulFlag45<>0 then begin
              if EmulFlag48<>0 then begin
                SetTermEmul5(1, EmulFlag37, EmulFlag38, EmulFlag37, EmulFlag44, 1, EmulFlag33);
              end else begin
                SetTermEmul5(3, EmulFlag37, EmulFlag38, EmulFlag43, EmulFlag38, 1, EmulFlag33);
              end;
            end else begin
              if EmulFlag48<>0 then begin
                SetTermEmul5(2, EmulFlag37, 1, EmulFlag37, EmulFlag38, 1, EmulFlag33);
              end else begin
                SetTermEmul5(4, 1, EmulFlag38, EmulFlag37, EmulFlag38, 1, EmulFlag33);
              end;
            end;
          end;
        end;
        9: begin
          if EmulFlag45<>0 then begin
            if EmulFlag48<>0 then begin
              SetTermEmul4(0, 8, EmulFlag33);
            end else begin
              SetTermEmul4(8, 0, EmulFlag33);
            end;
          end else begin
            if EmulFlag48<>0 then begin
              SetTermEmul4(0, -8, EmulFlag33);
            end else begin
              SetTermEmul4(-8, 0, EmulFlag33);
            end;
          end;
        end;
        7: begin
          if (KeysFlag and 1)=1 then begin
            RunSoundQ5;
          end;
        end;
      end;
    end else begin
      if (Arg<>0) or (EmulFlag18=0) then begin
        if EmulFlag47<>0 then begin
          if EmulFlag45<>0 then begin
            if EmulFlag48<>0 then begin
              if pred(EmulFlag44)>EmulFlag38 then begin
                SetTermEmul5(2, EmulFlag37, EmulFlag38, EmulFlag37, EmulFlag44, 1, EmulFlag33);
              end else begin
                if pred(EmulFlag43)>EmulFlag37 then begin
                  SetTermEmul5(4, EmulFlag37, EmulFlag38, EmulFlag43, EmulFlag38, 1, EmulFlag33);
                end;
              end;
            end;
          end else begin
            if EmulFlag48<>0 then begin
              if EmulFlag38>1 then begin
                SetTermEmul5(1, EmulFlag37, 1, EmulFlag37, EmulFlag38, 1, EmulFlag33);
              end else begin
                if EmulFlag37>1 then begin
                  SetTermEmul5(3, 1, EmulFlag38, EmulFlag37, EmulFlag38, 1, EmulFlag33);
                end;
              end;
            end;
          end;
        end;
        RunTermEmul9(EmulFlag37, EmulFlag38, EmulFlag41, Arg, EmulFlag33);
        if EmulFlag49=0 then begin
          if EmulFlag45<>0 then begin
            if EmulFlag48<>0 then begin
              if EmulFlag38<EmulFlag44 then begin
                SetTermEmul4(0, 1, EmulFlag33);
              end else begin
                if EmulFlag46<>0 then begin
                  Num9 := 1;
                end else begin
                  Num9 := 65535;
                end;
                if EmulFlag39<=1 then begin
                  if (EmulFlag46<>0) and (EmulFlag37=EmulFlag43) then begin
                    SetTermEmul5(3, 1, 1, EmulFlag43, EmulFlag44, 1, EmulFlag33);
                  end else begin
                    if (EmulFlag46=0) and (EmulFlag37=1) then begin
                      SetTermEmul5(4, 1, 1, EmulFlag43, EmulFlag44, 1, EmulFlag33);
                    end;
                  end;
                end;
                case EmulFlag39 of
                  0: begin
                    SetTermEmul4(Num9, -255, EmulFlag33);
                  end;
                  1: begin
                    SetTermEmul4(Num9, 255, EmulFlag33);
                    EmulFlag45 := 0;
                  end;
                  2: begin
                    SetTermEmul4(-1, 255, EmulFlag33);
                    EmulFlag45 := 0;
                    EmulFlag48 := 0;
                  end;
                end;
              end;
            end else begin
              if EmulFlag37<EmulFlag43 then begin
                SetTermEmul4(1, 0, EmulFlag33);
              end else begin
                if EmulFlag46<>0 then begin
                  Num9 := 1;
                end else begin
                  Num9 := 65535;
                end;
                if EmulFlag39<=1 then begin
                  if (EmulFlag46<>0) and (EmulFlag38=EmulFlag44) then begin
                    SetTermEmul5(1, 1, 1, EmulFlag43, EmulFlag44, 1, EmulFlag33);
                  end else begin
                    if (EmulFlag46=0) and (EmulFlag38=1) then begin
                      SetTermEmul5(2, 1, 1, EmulFlag43, EmulFlag44, 1, EmulFlag33);
                    end;
                  end;
                end;
                case EmulFlag39 of
                  0: begin
                    SetTermEmul4(-255, Num9, EmulFlag33);
                  end;
                  1: begin
                    SetTermEmul4(255, Num9, EmulFlag33);
                    EmulFlag45 := 0;
                  end;
                  2: begin
                    SetTermEmul4(255, 1, EmulFlag33);
                    EmulFlag45 := 1;
                    EmulFlag48 := 1;
                  end;
                end;
              end;
            end;
          end else begin
            if EmulFlag48<>0 then begin
              if EmulFlag38>1 then begin
                SetTermEmul4(0, -1, EmulFlag33);
              end else begin
                if EmulFlag46<>0 then begin
                  Num9 := 1;
                end else begin
                  Num9 := 65535;
                end;
                if EmulFlag39<=1 then begin
                  if (EmulFlag46<>0) and (EmulFlag37=EmulFlag43) then begin
                    SetTermEmul5(3, 1, 1, EmulFlag43, EmulFlag44, 1, EmulFlag33);
                  end else begin
                    if (EmulFlag46=0) and (EmulFlag37=1) then begin
                      SetTermEmul5(4, 1, 1, EmulFlag43, EmulFlag44, 1, EmulFlag33);
                    end;
                  end;
                end;
                case EmulFlag39 of
                  0: begin
                    SetTermEmul4(Num9, 255, EmulFlag33);
                  end;
                  1: begin
                    SetTermEmul4(Num9, -255, EmulFlag33);
                    EmulFlag45 := 1;
                  end;
                  2: begin
                    SetTermEmul4(1, -255, EmulFlag33);
                    EmulFlag45 := 1;
                    EmulFlag48 := 0;
                  end;
                end;
              end;
            end else begin
              if EmulFlag37>1 then begin
                SetTermEmul4(-1, 0, EmulFlag33);
              end else begin
                if EmulFlag46<>0 then begin
                  Num9 := 1;
                end else begin
                  Num9 := 65535;
                end;
                if EmulFlag39<=1 then begin
                  if (EmulFlag46<>0) and (EmulFlag38=EmulFlag44) then begin
                    SetTermEmul5(1, 1, 1, EmulFlag43, EmulFlag44, 1, EmulFlag33);
                  end else begin
                    if (EmulFlag46=0) and (EmulFlag38=1) then begin
                      SetTermEmul5(2, 1, 1, EmulFlag43, EmulFlag44, 1, EmulFlag33);
                    end;
                  end;
                end;
                case EmulFlag39 of
                  0: begin
                    SetTermEmul4(255, Num9, EmulFlag33);
                  end;
                  1: begin
                    SetTermEmul4(-255, Num9, EmulFlag33);
                    EmulFlag45 := 1;
                  end;
                  2: begin
                    SetTermEmul4(-255, -1, EmulFlag33);
                    EmulFlag45 := 0;
                    EmulFlag48 := 1;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Call the emulator state. }
procedure RunTermEmul12(Arg: byte);
  { Return the emulator state. }
  function GetTermEmul2(Temp6: byte): TStr2;
  begin
    if (EmulFlag7<>0) and (Temp6<32) then begin
      GetTermEmul2 := #16+chr(Temp6 or 64);
    end else begin
      GetTermEmul2 := chr(Temp6);
    end;
  end;
begin
  case Arg and 63 of
    1, 2: begin
      EngAddrView(#22#1+GetTermEmul2(EmulFlag41));
    end;
    8: begin
      EngAddrView(#22+GetTermEmul2(8)+GetTermEmul2(EmulFlag38)+GetTermEmul2(EmulFlag37));
    end;
    17: begin
      EngAddrView(AvtPrefixView);
    end;
    22: begin
      EngAddrView(#22#22+GetTermEmul2(EmulFlag4)+GetTermEmul2(EmulFlag42)+GetTermEmul2(EmulFlag34)+GetTermEmul2(
  EmulFlag33)+GetTermEmul2(
EmulFlag36)+GetTermEmul2(EmulFlag35));
    end;
    23: begin
      EngAddrView(#22#23+GetTermEmul2(EmulFlag4));
    end;
    28, 29: begin
      if EmulFlag9<>0 then begin
        EngAddrView(#22+GetTermEmul2(29));
      end else begin
        EngAddrView(#22+GetTermEmul2(28));
      end;
    end;
    30, 31: begin
      if EmulFlag48<>0 then begin
        EngAddrView(#22+GetTermEmul2(30));
      end else begin
        EngAddrView(#22+GetTermEmul2(31));
      end;
    end;
    34, 36, 35: begin
      case EmulFlag39 of
        0: begin
          EngAddrView(#22'$');
        end;
        3: begin
          EngAddrView(#22'"');
        end;
        2: begin
          EngAddrView(#22+GetTermEmul2(15));
        end;
        1: begin
          EngAddrView(#22'#');
        end;
      end;
    end;
    37, 38: begin
      if EmulFlag46<>0 then begin
        EngAddrView(#22'&');
      end else begin
        EngAddrView(#22'%');
      end;
    end;
    40, 41: begin
      if EmulFlag45<>0 then begin
        EngAddrView(#22'(');
      end else begin
        EngAddrView(#22')');
      end;
    end;
    58: begin
      EngAddrView(#22':0');
    end;
    61: begin
      if EmulFlag7<>0 then begin
        EngAddrView(#22'=C');
      end else begin
        EngAddrView(#22'=R');
      end;
    end;
  end;
end;
{ Install the service routine. }
procedure DispatchTermEmul5(Arg: byte);
begin
  if Arg>27 then begin
    if (EmulFlag17<>0) and (EmulFlag52<>0) and (EmulFlag20<>0) and (Arg>=128) and (Arg<=159) and (@DispatchTermEmul5=
  EmulAddr) then begin
      RunTermEmul10(Arg - 64);
    end else begin
      DispatchTermEmul4(Arg);
    end;
  end else begin
    case Arg of
      22: begin
        EmulAddr := @DispatchTermEmul6;
      end;
      12: begin
        RunTermEmul8(EmulFlag42, 32, EmulFlag33);
        EmulFlag41 := EmulFlag42;
        SetTermEmul13(1, 1, EmulFlag33);
        EmulFlag47 := 0;
        exit;
      end;
      25: begin
        EmulAddr := @TermEmulAllocBuffer;
        EmulFlag5 := 2;
      end;
      27: begin
        if (EmulFlag20<>0) and (EmulFlag6=0) then begin
          EmulAddr := @RunTermEmul10;
        end else begin
          EmulAddr := @RunTermEmul13;
        end;
      end;
      else begin
        DispatchTermEmul4(Arg);
        exit;
      end;
    end;
    EmulFlag24 := Arg;
  end;
end;
{ Install the service routine. }
procedure DispatchTermEmul6(Arg: byte);
begin
  EmulAddr := @DispatchTermEmul5;
  EmulFlag25 := Arg;
  if not (Arg in [22..23, 25]) then begin
    EmulFlag47 := 0;
  end;
  case Arg of
    1: begin
      EmulFlag5 := 1;
      EmulAddr := @TermEmulAllocBuffer;
    end;
    8: begin
      EmulFlag5 := 2;
      EmulAddr := @TermEmulAllocBuffer;
    end;
    2: begin
      EmulFlag41 := EmulFlag41 or 128;
    end;
    5: begin
      SetTermEmul4(-1, 0, EmulFlag33);
    end;
    6: begin
      SetTermEmul4(1, 0, EmulFlag33);
    end;
    3: begin
      SetTermEmul4(0, -1, EmulFlag33);
    end;
    4: begin
      SetTermEmul4(0, 1, EmulFlag33);
    end;
    10, 11: begin
      EmulFlag5 := 5;
      EmulAddr := @TermEmulAllocBuffer;
      if Arg=10 then begin
        EmulFlag30 := 1;
      end else begin
        EmulFlag30 := 2;
      end;
    end;
    12, 19: begin
      EmulFlag5 := 3;
      EmulAddr := @TermEmulAllocBuffer;
    end;
    9: begin
      EmulFlag47 := 1;
    end;
    13: begin
      EmulFlag5 := 4;
      EmulAddr := @TermEmulAllocBuffer;
    end;
    7: begin
      RunTermEmul3(EmulFlag33);
    end;
    14: begin
      RunTermEmul4(EmulFlag33);
    end;
    22: begin
      EmulFlag5 := 6;
      EmulAddr := @TermEmulAllocBuffer;
    end;
    23: begin
      EmulFlag5 := 1;
      EmulAddr := @TermEmulAllocBuffer;
    end;
    45: begin
      RunTermEmul5(EmulFlag33);
    end;
    43: begin
      RunTermEmul6(EmulFlag33);
    end;
    46: begin
      EmulFlag48 := byte(EmulFlag48=0);
      RunTermEmul5(EmulFlag33);
      EmulFlag48 := byte(EmulFlag48=0);
    end;
    44: begin
      EmulFlag48 := byte(EmulFlag48=0);
      RunTermEmul6(EmulFlag33);
      EmulFlag48 := byte(EmulFlag48=0);
    end;
    62, 60: begin
      EmulFlag5 := 5;
      EmulAddr := @TermEmulAllocBuffer;
      if Arg=60 then begin
        EmulFlag30 := 3;
      end else begin
        EmulFlag30 := 4;
      end;
    end;
    18: begin
      EmulFlag5 := 0;
      if EmulFlag14<>2 then begin
        ProcessTermEmul2(EmulFlag16, EmulFlag15);
      end;
    end;
    34: begin
      EmulFlag39 := 3;
    end;
    35: begin
      EmulFlag39 := 1;
    end;
    36: begin
      EmulFlag39 := 0;
    end;
    37: begin
      EmulFlag46 := 0;
    end;
    38: begin
      EmulFlag46 := 1;
    end;
    40: begin
      EmulFlag45 := 1;
    end;
    41: begin
      EmulFlag45 := 0;
    end;
    30: begin
      EmulFlag48 := 1;
    end;
    31: begin
      EmulFlag48 := 0;
    end;
    15: begin
      EmulFlag39 := 2;
    end;
    17, 20: begin
      EmulFlag5 := 1;
      EmulAddr := @TermEmulAllocBuffer;
    end;
    33: begin
      EmulFlag5 := 4;
      EmulAddr := @TermEmulAllocBuffer;
    end;
    63, 21: begin
      EmulFlag5 := 2;
      EmulAddr := @TermEmulAllocBuffer;
    end;
    48, 49, 58, 61, 47, 42, 39: begin
      EmulFlag5 := 1;
      EmulAddr := @TermEmulAllocBuffer;
    end;
    25: begin
      EmulFlag5 := 255;
      EmulAddr := @TermEmulAllocBuffer;
    end;
    24: begin
      EmulAddr2View;
    end;
    28: begin
      EmulFlag9 := 0;
      EmulFlag24 := 0;
      EmulAddr := @DispatchTermEmul;
    end;
  end;
end;
{ Allocate the work area. }
procedure TermEmulAllocBuffer(Arg: byte);
var
  Val12: byte;
  Val13: byte absolute Val12;
  Val14: byte;
  Val15: byte absolute Val14;
  Val16: array[1..2] of byte;
  Val30: byte absolute Val16;
  Idx5: integer absolute Val16;
  Buf208: array[1..2] of byte;
  Val31: byte absolute Buf208;
  Idx4: integer absolute Buf208;
begin
  if EmulFlag24=22 then begin
    case EmulFlag25 of
      1: begin
        EmulFlag41 := Arg and 127;
        EmulFlag5 := 0;
      end;
      8: begin
        if EmulFlag5=1 then begin
          SetTermEmul13(Arg, EmulFlag26, EmulFlag33);
        end else begin
          EmulFlag23Buffer[5 - EmulFlag5] := Arg;
        end;
        dec(EmulFlag5);
      end;
      10, 11, 60, 62: begin
        if EmulFlag5>1 then begin
          EmulFlag23Buffer[8 - EmulFlag5] := Arg;
          dec(EmulFlag5);
        end else begin
          SetTermEmul5(EmulFlag30, EmulFlag28, EmulFlag27, Arg, EmulFlag29, EmulFlag26, EmulFlag33);
          EmulFlag5 := 0;
        end;
      end;
      12: begin
        if EmulFlag5>1 then begin
          EmulFlag23Buffer[6 - EmulFlag5] := Arg;
          dec(EmulFlag5);
        end else begin
          SetTermEmul6(EmulFlag37, EmulFlag38, (EmulFlag37 + Arg) - 1, (EmulFlag38 + EmulFlag27) - 1, EmulFlag26, 32,
  EmulFlag33);
          EmulFlag41 := EmulFlag26;
          EmulFlag5 := 0;
        end;
      end;
      13: begin
        if EmulFlag5>1 then begin
          EmulFlag23Buffer[7 - EmulFlag5] := Arg;
          dec(EmulFlag5);
        end else begin
          SetTermEmul6(EmulFlag37, EmulFlag38, (EmulFlag37 + Arg) - 1, (EmulFlag38 + EmulFlag28) - 1, EmulFlag26,
  EmulFlag27, EmulFlag33);
          EmulFlag41 := EmulFlag26;
          EmulFlag5 := 0;
        end;
      end;
      17: begin
        RunTermEmul12(Arg);
        EmulFlag5 := 0;
      end;
      19: begin
        if EmulFlag5>1 then begin
          EmulFlag23Buffer[6 - EmulFlag5] := Arg;
          dec(EmulFlag5);
        end else begin
          if (KeysFlag and 2)=2 then begin
            RunSoundQ(EmulFlag26, EmulFlag27, Arg);
          end;
          EmulFlag5 := 0;
        end;
      end;
      20: begin
        RunTermEmul2(EmulFlag37, EmulFlag38, EmulFlag37, EmulFlag38, Arg, EmulFlag33);
        EmulFlag5 := 0;
      end;
      21: begin
        if EmulFlag5>1 then begin
          EmulFlag23Buffer[5 - EmulFlag5] := Arg;
          dec(EmulFlag5);
        end else begin
          RunTermEmul(Arg, PField(EmulTotal)^[EmulFlag26]);
          EmulFlag5 := 0;
        end;
      end;
      22: begin
        if EmulFlag5>1 then begin
          EmulFlag23Buffer[9 - EmulFlag5] := Arg;
          dec(EmulFlag5);
        end else begin
          if EmulFlag26>0 then begin
            with PFields3(@PField(EmulTotal)^[EmulFlag26])^ do begin
              if EmulFlag26=EmulFlag4 then begin
                Idx5 := ((EmulFlag33 + EmulFlag37) - 1) - EmulFlag29;
                Idx4 := ((EmulFlag34 + EmulFlag38) - 1) - EmulFlag28;
                if Idx5<1 then begin
                  Idx5 := 1;
                end;
                if Idx4<1 then begin
                  Idx4 := 1;
                end;
                if (Arg - EmulFlag29)<Idx5 then begin
                  Idx5 := Arg - EmulFlag29;
                end;
                if (Arg - EmulFlag28)<Idx4 then begin
                  Idx4 := Arg - EmulFlag28;
                end;
                SetTermEmul2(Val30, Val31, Val2);
              end else begin
                SetTermEmul2(1, 1, Val2);
              end;
              Val2 := EmulFlag29;
              Val3 := EmulFlag28;
              Val4 := Arg;
              Val5 := EmulFlag30;
              Val9 := EmulFlag27;
              Val8 := Val9;
            end;
            if EmulFlag26=EmulFlag4 then begin
              SetTermEmul7(EmulFlag4, EmulFlag33);
            end;
          end;
          EmulFlag5 := 0;
        end;
      end;
      23: begin
        SetTermEmul8(EmulFlag33);
        SetTermEmul7(Arg, EmulFlag33);
        EmulFlag5 := 0;
      end;
      33: begin
        if EmulFlag5>1 then begin
          EmulFlag23Buffer[7 - EmulFlag5] := Arg;
          dec(EmulFlag5);
        end else begin
          EngAddr2View(Arg, EmulFlag28, EmulFlag27, EmulFlag26);
          EmulFlag5 := 0;
        end;
      end;
      39: begin
        case Arg of
          1: begin
            EmulFlag40 := 4;
          end;
          2: begin
            EmulFlag40 := 12;
          end;
          3: begin
            EmulFlag40 := 8;
          end;
        end;
        EmulFlag5 := 0;
      end;
      42: begin
        if Arg=0 then begin
          EngAddr8View(36000);
        end else begin
          EngAddr8View(Arg);
        end;
        EmulFlag5 := 0;
      end;
      47: begin
        case Arg of
          91: begin
            EmulFlag49 := 1;
          end;
          93: begin
            EmulFlag49 := 0;
          end;
        end;
        EmulFlag5 := 0;
      end;
      48: begin
        RunTermEmul7(Arg, EmulFlag33);
        EmulFlag5 := 0;
      end;
      49: begin
        EmulFlag45 := byte(EmulFlag45=0);
        RunTermEmul7(Arg, EmulFlag33);
        EmulFlag45 := byte(EmulFlag45=0);
        EmulFlag5 := 0;
      end;
      58: begin
        EngAddrView(#22':0');
        EmulFlag5 := 0;
      end;
      61: begin
        Arg := Arg and 31;
        case Arg of
          18: begin
            EmulFlag7 := 0;
          end;
          3: begin
            EmulFlag7 := 1;
          end;
        end;
        EmulFlag5 := 0;
      end;
      63: begin
        if EmulFlag5>1 then begin
          EmulFlag26 := Arg;
          dec(EmulFlag5);
        end else begin
          EngAddr6View(Arg, EmulFlag26, @Val13, @Val15);
          EngAddrView(#22'!'+chr(EmulFlag26)+chr(Arg)+chr(Val13)+chr(Val15));
          EmulFlag5 := 0;
        end;
      end;
      25: begin
        EmulFlag26 := Arg;
        EmulFlag5 := Arg;
        inc(EmulFlag6);
        if EmulFlag6>6 then begin
          if EmulFlag5>0 then begin
            dec(EmulFlag5);
            DispatchTermEmul8(Arg);
          end else begin
            EmulAddr := @DispatchTermEmul5;
          end;
        end else begin
          if Arg>0 then begin
            EmulAddr := @TermEmulFreeBuffer;
            EmulFlag31 := Arg;
            getmem(EmulBuf2Buffer2[EmulFlag6], EmulFlag31);             { Allocate the work area. }
            if EmulBuf2Buffer[EmulFlag6]=0 then begin
              writeln(output, 'PAVT120: GetMem Failure.');
              EmulAddr := @DispatchTermEmul5;
              EmulFlag5 := 0;
            end;
          end;
        end;
        exit;
      end;
    end;
  end else begin
    if EmulFlag24=25 then begin
      if EmulFlag5=1 then begin
        for EmulFlag26 := Arg downto 1 do begin
          DispatchTermEmul4(EmulFlag25);
        end;
      end else begin
        EmulFlag25 := Arg;
      end;
      dec(EmulFlag5);
    end;
  end;
  if EmulFlag5=0 then begin
    EmulAddr := @DispatchTermEmul5;
  end;
end;
{ Return the work area to the heap. }
procedure TermEmulFreeBuffer(Arg: byte);
var
  Val12: byte;
  Val13: byte absolute Val12;
  Val14: byte;
  Val15: byte absolute Val14;
  Val26: byte;
  Val29: byte absolute Val26;
  Val16: byte;
  Val30: byte absolute Val16;
  Val32: byte;
  Val33: byte absolute Val32;
begin
  if EmulFlag5>=1 then begin
    dec(EmulFlag5);
    POctetAt0(EmulBuf2Buffer[EmulFlag6])^[EmulFlag26 - EmulFlag5] := Arg;
  end else begin
    EmulAddr := @DispatchTermEmul5;
    Val15 := EmulFlag26;
    Val13 := EmulFlag6;
    Val33 := EmulFlag7;
    EmulFlag7 := 0;
    for Val30 := 1 to Arg do begin
      for Val29 := 1 to Val15 do begin
        DispatchTermEmul8(POctetAt0(EmulBuf2Buffer[Val13])^[Val29]);
      end;
    end;
    freemem(EmulBuf2Buffer2[EmulFlag6], EmulFlag31);                    { Return the work area to the heap. }
    dec(EmulFlag6);
    EmulAddr := @DispatchTermEmul5;
    EmulFlag7 := Val33;
  end;
end;
{ Call the emulator state. }
procedure RunTermEmul13(Arg: byte);
  { Install the service routine. }
  procedure DispatchTermEmul7(Temp6: TStr3);
  var
    Val34: byte;
    Val35: byte absolute Val34;
  begin
    DispatchTermEmul4(27);
    for Val35 := 1 to TOctetView11(Temp6).v do begin
      DispatchTermEmul4(TDataFields2(Temp6).v[Val35]);
    end;
  end;
begin
  case EmulFlag13 of
    0: begin
      if Arg<>91 then begin
        EmulAddr := @DispatchTermEmul5;
        DispatchTermEmul7(chr(Arg));
        EmulFlag13 := 0;
        exit;
      end;
    end;
    91: begin
      if Arg<>50 then begin
        EmulAddr := @DispatchTermEmul5;
        DispatchTermEmul7('['+chr(Arg));
        EmulFlag13 := 0;
        exit;
      end;
    end;
    50: begin
      if Arg<>74 then begin
        DispatchTermEmul7('[2'+chr(Arg));
      end else begin
        RunTermEmul8(EmulFlag41, 32, EmulFlag33);
      end;
      EmulAddr := @DispatchTermEmul5;
      EmulFlag13 := 0;
      exit;
    end;
  end;
  EmulFlag13 := Arg;
end;
{ Install the service routine. }
procedure DispatchTermEmul8(Arg: byte);
begin
  if EmulFlag9<>0 then begin
    if EmulFlag7<>0 then begin
      if Arg<>16 then begin
        if EmulFlag8<>0 then begin
          Arg := Arg and 63;
          EmulFlag8 := 0;
        end;
      end else begin
        EmulFlag8 := 1;
        exit;
      end;
    end;
    EmulAddrView(Arg);
  end else begin
    case EmulFlag5 of
      0: begin
        if Arg<>22 then begin
          EmulAddrView(Arg);
        end else begin
          EmulFlag5 := 2;
        end;
      end;
      2: begin
        case Arg of
          17: begin
            EmulFlag5 := 1;
          end;
          29: begin
            EmulFlag9 := 1;
            EmulFlag5 := 0;
            EmulAddr := @DispatchTermEmul5;
          end;
          else begin
            EmulAddrView(22);
            EmulAddrView(Arg);
            EmulFlag5 := 0;
          end;
        end;
      end;
      1: begin
        RunTermEmul12(Arg);
        EmulFlag5 := 0;
      end;
    end;
  end;
end;
{ Install the service routine. }
procedure SetTermEmul9;
begin
  EmulFlag20 := 0;
  EmulFlag9 := 0;
  EmulAddr := @DispatchTermEmul;
  EmulFlag14 := 1;
end;
{ Set the emulator state. }
procedure SetTermEmul10(Arg: byte);
begin
  AvtReply := 48;
  EmulFlag7 := 0;
  EmulFlag20 := Arg;
  EmulFlag19 := 0;
  with PFields4(EmulTotalPtr)^ do begin
    Val8 := 3;
    Val9 := 3;
    Val10 := 0;
  end;
  SetTermEmul7(0, EmulFlag33);
  EmulFlag14 := 2;
end;
{ Set the emulator state. }
procedure SetTermEmul11(Arg: byte);
begin
  with PFields5(EmulTotalPtr)^ do begin
    Val8 := Arg;
    Val9 := Arg;
  end;
  SetTermEmul7(0, EmulFlag33);
end;
{ Set the emulator state. }
procedure SetTermEmul16(var Arg);
begin
  byte(Arg) := EmulFlag41;
end;
{ Set the emulator state. }
procedure SetTermEmul12(Arg: byte; Arg2: byte);
begin
  with PFields6(EmulTotalPtr)^ do begin
    Val6 := Arg;
    Val7 := Arg2;
  end;
  SetTermEmul7(0, EmulFlag33);
end;
{ Allocate the work area. }
procedure TermEmulAllocBuffer2;
begin
  if (maxavail - 8)<4 then begin
    writeln(output, 'Out of mem.');
    runerror(203);
  end;
  getmem(EmulTotalPtr, 2560);
  if EmulTotal=0 then begin
    writeln(output, 'Out of mem.');
    runerror(203);
  end;
  ProcessTermEmul2(EmulFlag16, EmulFlag15);
end;
end.
