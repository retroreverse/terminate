{ ANSI, AVATAR and VT terminal emulation. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit TermEmul;
interface
uses Imports;
procedure SetTermEmul(Arg8: longint; var Arg10);
procedure SetTermEmul2(Arg11: byte; Arg8: byte; var Arg10);
procedure RunTermEmul(Arg8: byte; var Arg10);
procedure SetTermEmul13(Arg11: byte; Arg8: char; var Arg10);
procedure SetTermEmul4(Arg11: integer; Arg8: integer; var Arg10);
procedure RunTermEmul2(Arg12: byte; Arg13: byte; Arg14: byte; Arg11: byte; Arg8: byte; var Arg10);
procedure SetTermEmul5(Arg15: byte; Arg12: byte; Arg13: byte; Arg14: byte; Arg11: byte; Arg8: byte; var Arg10);
procedure SetTermEmul6(Arg15: byte; Arg12: byte; Arg13: byte; Arg14: byte; Arg11: byte; Arg8: byte; var Arg10);
procedure RunTermEmul3(var Arg10);
procedure RunTermEmul4(var Arg10);
procedure RunTermEmul5(var Arg10);
procedure RunTermEmul6(var Arg10);
procedure RunTermEmul7(Arg8: byte; var Arg10);
procedure RunTermEmul8(Arg11: byte; Arg8: byte; var Arg10);
procedure RunTermEmul9(Arg13: byte; Arg14: byte; Arg11: byte; Arg8: byte; var Arg10);
procedure SetTermEmul7(Arg8: char; var Arg10);
procedure SetTermEmul8(var Arg10);
procedure ProcessTermEmul;
procedure SetTermEmul14(Arg13: byte; Arg14: byte; Arg11: byte; Arg8: byte; Arg9: byte; Arg10: byte);
procedure SetTermEmul15(Arg13: byte; Arg14: byte; Arg11: byte; Arg8: byte; Arg9: byte; Arg10: byte);
procedure TermEmulUpdateTermEmul42(Arg10: byte);
procedure RunTermEmul10(Arg10: byte);
procedure TermEmulUpdateTermEmul43(Arg10: byte);
procedure TermEmulUpdateTermEmul44(Arg10: byte);
procedure TermEmulClearBuffer2(Arg10: byte);
procedure TermEmulCopyData;
procedure TermEmulUpperChar(Arg10: char);
procedure DispatchTermEmul2(Arg10: byte);
procedure TermEmulFormatNumber(Arg10: byte);
procedure TermEmulClearBuffer4;
function GetTermEmul: boolean;
procedure RunTermEmul11(Arg9: byte; Arg10: byte);
procedure TermEmulUpdateTermEmul45(Arg9: word; Arg10: word);
procedure ProcessTermEmul2(Arg9: word; Arg10: word);
procedure DispatchTermEmul3(Arg10: byte);
procedure DispatchTermEmul4(Arg10: byte);
procedure RunTermEmul12(Arg10: byte);
procedure DispatchTermEmul5(Arg10: byte);
procedure DispatchTermEmul6(Arg10: char);
procedure TermEmulAllocBuffer(Arg10: char);
procedure TermEmulFreeBuffer(Arg10: byte);
procedure RunTermEmul13(Arg10: char);
procedure DispatchTermEmul8(Arg10: byte);
procedure SetTermEmul9;
procedure SetTermEmul10(Arg10: byte);
procedure SetTermEmul11(Arg10: byte);
procedure SetTermEmul12(Arg9: byte; Arg10: byte);
implementation

procedure SetTermEmul(Arg8: longint; var Arg10);
var
  ArgView: TFields2 absolute Arg8;
  ArgView2: byte absolute Arg8;

begin
  byte(Arg10) := 1;
  TFields(Arg10).f := 1;
  TFields2(Arg10).f := ArgView.f;
  TFields3(Arg10).f := ArgView2;
  TFields4(Arg10).f := 1;
  TFields5(Arg10).f := 1;
  TFields6(Arg10).f := 0;
  TFields7(Arg10).f := 7;
  TFields8(Arg10).f := 7;
  TFields9(Arg10).f := 0;
end;


procedure SetTermEmul2(Arg11: byte; Arg8: byte; var Arg10);
var
  Value: byte;
  Letter: byte;

begin
  Value := TFields2(Arg10).f-byte(Arg10)+1;
  Letter := TFields3(Arg10).f-TFields(Arg10).f+1;
  if Arg11>Value then begin
    TFields4(Arg10).f := Value;
  end else if Arg11>0 then begin
    TFields4(Arg10).f := Arg11;
  end;
  if Arg8>Letter then begin
    TFields5(Arg10).f := Letter;
  end else if Arg8>0 then begin
    TFields5(Arg10).f := Arg8;
  end;
end;


procedure RunTermEmul(Arg8: byte; var Arg10);

begin
  EmulArea72(byte(Arg10), TFields(Arg10).f, TFields2(Arg10).f, TFields3(Arg10).f, Arg8);
end;


procedure SetTermEmul13(Arg11: byte; Arg8: char; var Arg10);

begin
  if Arg11>TFields10(Arg10).f then begin
    TFields4(Arg10).f := TFields10(Arg10).f;
  end else if Arg11>0 then begin
    TFields4(Arg10).f := Arg11;
  end;
  if Arg8>EmulArea20 then begin
    TFields11(Arg10).f := EmulArea20;
  end else if Arg8>#0 then begin
    TFields11(Arg10).f := Arg8;
  end;
  EmulArea68(TFields4(Arg10).f+byte(Arg10)-1, ord(TFields11(Arg10).f)+TFields(Arg10).f-1);
end;


procedure SetTermEmul4(Arg11: integer; Arg8: integer; var Arg10);
var
  ArgView3: byte absolute Arg11;
  ArgView2: byte absolute Arg8;

begin
  Arg11 := TFields4(Arg10).f+Arg11;
  Arg8 := TFields5(Arg10).f+Arg8;
  if Arg11<1 then begin
    TFields4(Arg10).f := 1;
  end else if TFields10(Arg10).f<Arg11 then begin
    TFields4(Arg10).f := TFields10(Arg10).f;
  end else begin
    TFields4(Arg10).f := ArgView3;
  end;
  if Arg8<1 then begin
    TFields5(Arg10).f := 1;
  end else if TFields12(Arg10).f<Arg8 then begin
    TFields5(Arg10).f := TFields12(Arg10).f;
  end else begin
    TFields5(Arg10).f := ArgView2;
  end;
  EmulArea68(TFields4(Arg10).f+byte(Arg10)-1, TFields5(Arg10).f+TFields(Arg10).f-1);
end;


procedure RunTermEmul2(Arg12: byte; Arg13: byte; Arg14: byte; Arg11: byte; Arg8: byte; var Arg10);

begin
  EmulArea72View(byte(Arg10)+Arg12-1, TFields(Arg10).f+Arg13-1, byte(Arg10)+Arg14-1, TFields(Arg10).f+Arg11-1, Arg8);
end;


procedure SetTermEmul5(Arg15: byte; Arg12: byte; Arg13: byte; Arg14: byte; Arg11: byte; Arg8: byte; var Arg10);

begin
  if Arg8=0 then begin
    if Arg15<3 then begin
      Arg8 := Arg11-Arg13+1;
    end else begin
      Arg8 := Arg14-Arg12+1;
    end;
  end;
  EmulArea69(Arg15, byte(Arg10)+Arg12-1, TFields(Arg10).f+Arg13-1, byte(Arg10)+Arg14-1, TFields(Arg10).f+Arg11-1, Arg8,
  TFields8(Arg10).f);
end;


procedure SetTermEmul6(Arg15: byte; Arg12: byte; Arg13: byte; Arg14: byte; Arg11: byte; Arg8: byte; var Arg10);
var
  Value: byte;
  Letter: byte;

begin
  Value := byte(Arg10)+Arg13-1;
  Letter := TFields(Arg10).f+Arg14-1;
  if Value>TFields2(Arg10).f then begin
    Value := TFields2(Arg10).f;
  end;
  if Letter>TFields3(Arg10).f then begin
    Letter := TFields3(Arg10).f;
  end;
  EmulArea70(byte(Arg10)+Arg15-1, TFields(Arg10).f+Arg12-1, Value, Letter, Arg11, Arg8);
end;


procedure RunTermEmul3(var Arg10);

begin
  if TFields13(Arg10).f<>0 then begin
    if TFields14(Arg10).f<>0 then begin
      SetTermEmul6(TFields4(Arg10).f, TFields5(Arg10).f, TFields4(Arg10).f, TFields12(Arg10).f, TFields8(Arg10).f, 32,
  byte(Arg10));
    end else begin
      SetTermEmul6(TFields4(Arg10).f, TFields5(Arg10).f, TFields10(Arg10).f, TFields5(Arg10).f, TFields8(Arg10).f, 32,
  byte(Arg10));
    end;
  end else if TFields14(Arg10).f<>0 then begin
    SetTermEmul6(TFields4(Arg10).f, 1, TFields4(Arg10).f, TFields5(Arg10).f, TFields8(Arg10).f, 32, byte(Arg10));
  end else begin
    SetTermEmul6(1, TFields5(Arg10).f, TFields4(Arg10).f, TFields5(Arg10).f, TFields8(Arg10).f, 32, byte(Arg10));
  end;
end;


procedure RunTermEmul4(var Arg10);

begin
  if TFields13(Arg10).f<>0 then begin
    if TFields14(Arg10).f<>0 then begin
      SetTermEmul5(1, TFields4(Arg10).f, TFields5(Arg10).f, TFields4(Arg10).f, TFields12(Arg10).f, 1, byte(Arg10));
    end else begin
      SetTermEmul5(3, TFields4(Arg10).f, TFields5(Arg10).f, TFields10(Arg10).f, TFields5(Arg10).f, 1, byte(Arg10));
    end;
  end else if TFields14(Arg10).f<>0 then begin
    SetTermEmul5(2, TFields4(Arg10).f, 1, TFields4(Arg10).f, TFields5(Arg10).f, 1, byte(Arg10));
  end else begin
    SetTermEmul5(4, TFields5(Arg10).f, TFields4(Arg10).f, TFields5(Arg10).f, 1, 1, byte(Arg10));
  end;
end;


procedure RunTermEmul5(var Arg10);

begin
  if TFields14(Arg10).f=0 then begin
    SetTermEmul5(1, 1, succ(TFields5(Arg10).f), TFields10(Arg10).f, TFields12(Arg10).f, 1, byte(Arg10));
  end else begin
    SetTermEmul5(3, succ(TFields4(Arg10).f), 1, TFields10(Arg10).f, TFields12(Arg10).f, 1, byte(Arg10));
  end;
end;


procedure RunTermEmul6(var Arg10);

begin
  if TFields14(Arg10).f=0 then begin
    SetTermEmul5(2, 1, TFields5(Arg10).f, TFields10(Arg10).f, pred(TFields12(Arg10).f), 1, byte(Arg10));
  end else begin
    SetTermEmul5(4, TFields4(Arg10).f, 1, pred(TFields10(Arg10).f), TFields12(Arg10).f, 1, byte(Arg10));
  end;
end;


procedure RunTermEmul7(Arg8: byte; var Arg10);

begin
  if TFields13(Arg10).f<>0 then begin
    if TFields14(Arg10).f<>0 then begin
      RunTermEmul2(TFields4(Arg10).f, TFields5(Arg10).f, TFields4(Arg10).f, TFields12(Arg10).f, Arg8, byte(Arg10));
    end else begin
      RunTermEmul2(TFields4(Arg10).f, TFields5(Arg10).f, TFields10(Arg10).f, TFields5(Arg10).f, Arg8, byte(Arg10));
    end;
  end else if TFields14(Arg10).f<>0 then begin
    RunTermEmul2(TFields4(Arg10).f, 1, TFields4(Arg10).f, TFields5(Arg10).f, Arg8, byte(Arg10));
  end else begin
    RunTermEmul2(1, TFields5(Arg10).f, TFields4(Arg10).f, TFields5(Arg10).f, Arg8, byte(Arg10));
  end;
end;


procedure RunTermEmul8(Arg11: byte; Arg8: byte; var Arg10);

begin
  EmulArea70View(byte(Arg10), TFields(Arg10).f, TFields2(Arg10).f, TFields3(Arg10).f, Arg11, Arg8);
end;


procedure RunTermEmul9(Arg13: byte; Arg14: byte; Arg11: byte; Arg8: byte; var Arg10);

begin
  EmulArea67(Arg13+byte(Arg10)-1, Arg14+TFields(Arg10).f-1, Arg11, Arg8);
end;


procedure SetTermEmul7(Arg8: char; var Arg10);

begin
  with PView(@PItems(EmulArea2)^[ord(Arg8)].a)^ do begin
    byte(Arg10) := FieldValue;
    TFields(Arg10).f := FieldValue2;
    TFields2(Arg10).f := FieldValue3;
    TFields3(Arg10).f := FieldValue4;
    TFields4(Arg10).f := FieldValue5;
    TFields5(Arg10).f := FieldValue6;
    TFields10(Arg10).f := TFields2(Arg10).f-byte(Arg10)+1;
    TFields12(Arg10).f := TFields3(Arg10).f-TFields(Arg10).f+1;
    TFields8(Arg10).f := FieldValue7;
    TFields9(Arg10).f := FieldValue8;
    if EmulArea<>0 then begin
      TFields6(Arg10).f := FieldValue9 and 3;
    end else begin
      TFields6(Arg10).f := 3;
    end;
    TFields7(Arg10).f := FieldValue9 and 12;
    TFields16(Arg10).f := FieldValue9 and 16=0;
    TFields17(Arg10).f := FieldValue9 and 32=0;
    TFields18(Arg10).f := FieldValue9 and 64=64;
    TFields19(Arg10).f := FieldValue9 and 128=128;
    TFields20(Arg10).f := FieldValue10;
  end;
  EmulArea68(byte(Arg10)+TFields4(Arg10).f-1, TFields(Arg10).f+TFields5(Arg10).f-1);
  EmulArea3 := Arg8;
end;


procedure SetTermEmul8(var Arg10);

begin
  with PView2(@PItems(EmulArea2)^[ord(EmulArea3)].a)^ do begin
    FieldValue11 := byte(Arg10);
    FieldValue12 := TFields(Arg10).f;
    FieldValue13 := TFields2(Arg10).f;
    FieldValue14 := TFields3(Arg10).f;
    FieldValue15 := TFields4(Arg10).f;
    FieldValue16 := TFields5(Arg10).f;
    FieldValue17 := TFields8(Arg10).f;
    FieldValue18 := TFields9(Arg10).f;
    FieldValue19 := TFields14(Arg10).f shl 7 or (TFields21(Arg10).f shl 6 or (byte(TFields6(Arg10).f or TFields7(
  Arg10).f) or byte(TFields13(Arg10).f=0) shl 4 or
    byte(TFields22(Arg10).f=0) shl 5));
    FieldValue20 := TFields20(Arg10).f;
  end;
end;


procedure ProcessTermEmul;
var
  Value: byte;

begin
  if EmulArea39<EmulArea45 then begin
    for Value := succ(EmulArea39) to EmulArea45 do begin
      if Value in TabStops then begin
        SetTermEmul13(Value, EmulArea40, EmulArea35);
        exit;
      end;
    end;
  end;
end;


procedure SetTermEmul14(Arg13: byte; Arg14: byte; Arg11: byte; Arg8: byte; Arg9: byte; Arg10: byte);

begin
  if Arg13>Arg11 then begin
    Arg13 := Arg11;
  end;
  if Arg14>Arg8 then begin
    Arg14 := Arg8;
  end;
  EmulArea70View(Arg13, Arg14, Arg11, Arg8, Arg9, Arg10);
end;


procedure SetTermEmul15(Arg13: byte; Arg14: byte; Arg11: byte; Arg8: byte; Arg9: byte; Arg10: byte);

begin
  if Arg10=0 then begin
    if Arg13<3 then begin
      Arg10 := Arg9-Arg11+1;
    end else begin
      Arg10 := Arg8-Arg14+1;
    end;
  end;
  EmulArea69View(Arg13, Arg14, Arg11, Arg8, Arg9, Arg10, ord(EmulArea43));
end;


procedure TermEmulUpdateTermEmul42(Arg10: byte);

begin
  if EmulArea4<>0 then begin
    if EmulArea5>#0 then begin
      StarArea31(Arg10);
      exit;
    end;
    if (Arg10=0) and (EmulArea17=0) then begin
      EmulArea17 := 1;
      exit;
    end;
    if EmulArea17<>0 then begin
      if EmulArea49 then begin
        SetTermEmul15(4, EmulArea39, ord(EmulArea40), EmulArea45, ord(EmulArea40), 1);
      end;
      RunTermEmul9(EmulArea39, ord(EmulArea40), ord(EmulArea43), Arg10, EmulArea35);
      if (EmulArea=0) and (EmulArea39=EmulArea45) then begin
        if EmulArea4=0 then begin
          SetTermEmul13(1, EmulArea40, EmulArea35);
        end;
      end else if EmulArea39=EmulArea45 then begin
        if EmulArea40=EmulArea46 then begin
          SetTermEmul15(1, 1, EmulArea52, EmulArea45, ord(EmulArea46), 1);
          SetTermEmul13(1, EmulArea40, EmulArea35);
        end else begin
          SetTermEmul13(1, succ(EmulArea40), EmulArea35);
        end;
      end else begin
        SetTermEmul13(succ(EmulArea39), EmulArea40, EmulArea35);
      end;
      EmulArea17 := 0;
      exit;
    end;
  end;
  if Arg10=27 then begin
    EmulArea65 := longint(@RunTermEmul10);
  end else if (EmulArea54<>0) and ((Arg10>=128) and (Arg10<=159)) then begin
    RunTermEmul10(Arg10-64);
  end else if EmulArea76(Arg10)<>0 then begin
    if (EmulArea17=0) and (Arg10 in [7..10, 12..15]) then begin
      case Arg10 of
        13: begin
          SetTermEmul13(1, EmulArea40, EmulArea35);
          EmulArea49 := false;
        end;
        10: begin
          if EmulArea40=EmulArea46 then begin
            SetTermEmul15(1, 1, EmulArea52, EmulArea45, ord(EmulArea46), 1);
          end else begin
            SetTermEmul13(EmulArea39, succ(EmulArea40), EmulArea35);
            if EmulArea49 then begin
              SetTermEmul15(2, 1, ord(EmulArea40), EmulArea45, ord(EmulArea46), 1);
            end;
          end;
        end;
        8: begin
          SetTermEmul13(pred(EmulArea39), EmulArea40, EmulArea35);
          if EmulArea49 then begin
            SetTermEmul15(3, EmulArea39, ord(EmulArea40), EmulArea45, ord(EmulArea40), 1);
          end else if EmulArea24<>0 then begin
            RunTermEmul9(EmulArea39, ord(EmulArea40), ord(EmulArea43), 32, EmulArea35);
          end;
        end;
        9: begin
          ProcessTermEmul;
        end;
        12: begin
          RunTermEmul8(PFields8(EmulArea2)^.f, 32, EmulArea35);
          SetTermEmul13(1, char(1), EmulArea35);
        end;
        7: begin
          RunSoundQ5;
        end;
        14: begin
          if (EmulArea13<>0) and (EmulArea4=0) then begin
            EmulArea12 := 1;
          end;
        end;
        15: begin
          if (EmulArea13<>0) and (EmulArea4=0) then begin
            EmulArea12 := 0;
          end;
        end;
      end;
    end else if (Arg10<>0) or (EmulArea23=0) then begin
      if EmulArea49 then begin
        SetTermEmul15(4, EmulArea39, ord(EmulArea40), EmulArea45, ord(EmulArea40), 1);
      end;
      if (EmulArea12<>0) and ((Arg10>94) and (Arg10<128)) then begin
        Arg10 := VtGraphicsView[Arg10-94];
      end;
      RunTermEmul9(EmulArea39, ord(EmulArea40), ord(EmulArea43), Arg10, EmulArea35);
      if (EmulArea=0) and (EmulArea39=EmulArea45) then begin
        if EmulArea4=0 then begin
          SetTermEmul13(1, EmulArea40, EmulArea35);
        end;
      end else if EmulArea39=EmulArea45 then begin
        if EmulArea40=EmulArea46 then begin
          if EmulArea4=0 then begin
            SetTermEmul15(1, 1, EmulArea52, EmulArea45, ord(EmulArea46), 1);
          end;
          SetTermEmul13(1, EmulArea40, EmulArea35);
        end else begin
          SetTermEmul13(1, succ(EmulArea40), EmulArea35);
        end;
      end else begin
        SetTermEmul13(succ(EmulArea39), EmulArea40, EmulArea35);
      end;
    end;
  end;
end;


procedure RunTermEmul10(Arg10: byte);
var
  Letter: TByteArray2;

  procedure TermEmulClearBuffer;

  begin
    if (EmulArea25<>0) and (EmulArea10<>0) then begin
      EmulArea65 := longint(@DispatchTermEmul5);
    end else begin
      EmulArea65 := longint(@TermEmulUpdateTermEmul42);
    end;
    TermEmulUpdateTermEmul42(Arg10);
    exit;
  end;


begin
  case Arg10 of
    91: begin
      EmulArea61 := 1;
      EmulArea65 := longint(@TermEmulClearBuffer2);
      fillchar(EmulArea26, 180, 0);                                   { Initialise the work area. }
      exit;
    end;
    65: begin
      SetTermEmul13(EmulArea39, pred(EmulArea40), EmulArea35);
    end;
    66: begin
      SetTermEmul13(EmulArea39, succ(EmulArea40), EmulArea35);
    end;
    67: begin
      SetTermEmul13(succ(EmulArea39), EmulArea40, EmulArea35);
    end;
    68: begin
      if EmulArea22 then begin
        SetTermEmul13(pred(EmulArea39), EmulArea40, EmulArea35);
      end else if succ(EmulArea40)>EmulArea46 then begin
        SetTermEmul15(1, 1, EmulArea52, EmulArea45, ord(EmulArea46), 1);
      end else begin
        SetTermEmul13(EmulArea39, succ(EmulArea40), EmulArea35);
      end;
    end;
    69: begin
      if EmulArea22 then begin
        RunTermEmul8(PFields8(EmulArea2)^.f, 32, EmulArea35);
      end else if EmulArea40=EmulArea46 then begin
        SetTermEmul15(1, 1, EmulArea52, EmulArea45, ord(EmulArea46), 1);
      end else begin
        SetTermEmul13(1, succ(EmulArea40), EmulArea35);
      end;
    end;
    72: begin
      if EmulArea22 then begin
        SetTermEmul13(1, char(1), EmulArea35);
      end else begin
        TabStops := TabStops+[EmulArea39];
      end;
    end;
    73: begin
      if EmulArea22 then begin
        if EmulArea40=#1 then begin
          SetTermEmul15(2, 1, EmulArea52, EmulArea45, ord(EmulArea46), 1);
        end else begin
          SetTermEmul13(EmulArea39, pred(EmulArea40), EmulArea35);
        end;
      end else begin
        ProcessTermEmul;
      end;
    end;
    74: begin
      if EmulArea22 then begin
        SetTermEmul14(1, ord(EmulArea40), EmulArea45, ord(EmulArea46), ord(EmulArea43), 0);
      end else begin
        TermEmulClearBuffer;
      end;
    end;
    75: begin
      if EmulArea22 then begin
        SetTermEmul14(EmulArea39, ord(EmulArea40), EmulArea45, ord(EmulArea40), ord(EmulArea43), 0);
      end else begin
        TermEmulClearBuffer;
      end;
    end;
    76: begin
      if EmulArea22 then begin
        SetTermEmul15(2, 1, ord(succ(EmulArea40)), EmulArea45, ord(EmulArea46), 1);
      end else begin
        TermEmulClearBuffer;
      end;
    end;
    77: begin
      if EmulArea22 then begin
        SetTermEmul15(1, 1, ord(EmulArea40), EmulArea45, ord(EmulArea46), 1);
      end else if EmulArea36=1 then begin
        SetTermEmul15(2, 1, EmulArea52, EmulArea45, ord(EmulArea53), 1);
      end else begin
        SetTermEmul13(EmulArea39, pred(EmulArea40), EmulArea35);
      end;
    end;
    78: begin
      if EmulArea22 then begin
        SetTermEmul15(3, EmulArea39, ord(EmulArea40), EmulArea45, ord(EmulArea40), 1);
      end else begin
        TermEmulClearBuffer;
      end;
    end;
    79: begin
      if EmulArea22 then begin
        EmulArea49 := false;
      end else begin
        TermEmulClearBuffer;
      end;
    end;
    89, 32: begin
      if EmulArea22 then begin
        EmulArea65 := longint(@DispatchTermEmul2);
        fillchar(EmulArea26, 180, 0);                                 { Initialise the work area. }
        EmulArea61 := 1;
        EmulArea34 := Arg10;
        exit;
      end else begin
        TermEmulClearBuffer;
      end;
    end;
    90: begin
      if EmulArea22 then begin
        EmulArea66(#27'/Z');
      end else begin
        EmulArea66View(AvtPrefix);
      end;
    end;
    70: begin
      if not EmulArea22 then begin
        TermEmulClearBuffer;
      end;
    end;
    71: begin
      if not EmulArea22 then begin
        TermEmulClearBuffer;
      end;
    end;
    64: begin
      EmulArea49 := true;
    end;
    62: begin
    end;
    61: begin
    end;
    55: begin
      EmulArea62 := EmulArea39;
      EmulArea63 := EmulArea40;
      EmulArea64 := EmulArea43;
    end;
    56: begin
      SetTermEmul13(EmulArea62, EmulArea63, EmulArea35);
      EmulArea43 := EmulArea64;
    end;
    40: begin
      EmulArea65 := longint(@TermEmulUpdateTermEmul43);
      exit;
    end;
    41: begin
      EmulArea65 := longint(@TermEmulUpdateTermEmul44);
      exit;
    end;
  else
    TermEmulClearBuffer;
  end;
  if (EmulArea25<>0) and (EmulArea10<>0) then begin
    EmulArea65 := longint(@DispatchTermEmul5);
  end else begin
    EmulArea65 := longint(@TermEmulUpdateTermEmul42);
  end;
end;


procedure TermEmulUpdateTermEmul43(Arg10: byte);

begin
  if (EmulArea25<>0) and (EmulArea10<>0) then begin
    EmulArea65 := longint(@DispatchTermEmul5);
  end else begin
    EmulArea65 := longint(@TermEmulUpdateTermEmul42);
  end;
  case Arg10 of
    48: begin
      if EmulArea4=0 then begin
        EmulArea12 := 1;
      end;
    end;
    65, 66: begin
      EmulArea12 := 0;
    end;
  end;
end;


procedure TermEmulUpdateTermEmul44(Arg10: byte);

begin
  if (EmulArea25<>0) and (EmulArea10<>0) then begin
    EmulArea65 := longint(@DispatchTermEmul5);
  end else begin
    EmulArea65 := longint(@TermEmulUpdateTermEmul42);
  end;
  case Arg10 of
    48: begin
      EmulArea13 := 1;
    end;
    65, 66: begin
      EmulArea13 := 0;
    end;
  end;
end;


procedure TermEmulClearBuffer2(Arg10: byte);

begin
  case Arg10 of
    48..57: begin
      CnstArea106View[EmulArea61] := char(ord(CnstArea106View[EmulArea61])*10+(Arg10-48));
    end;
    59: begin
      if EmulArea61<180 then begin
        inc(EmulArea61);
      end;
    end;
    63: begin
      EmulArea15 := 1;
    end;
    61: begin
      EmulArea16 := 1;
    end;
    77: begin
      if DialArea and (EmulArea61=1) then begin
        fillchar(EmulArea26, 180, 0);                                 { Initialise the work area. }
        EmulArea26 := 77;
        EmulArea61 := 2;
        EmulArea65 := longint(@TermEmulUpperChar);
      end else begin
        TermEmulFormatNumber(Arg10);
      end;
    end;
  else
    TermEmulFormatNumber(Arg10);
  end;
end;


procedure TermEmulCopyData;
var
  Value2: longint;
  Total: longint;
  Total2: longint;
  Total3: longint;
  Total4: longint;
  Idx: integer;
  Idx2: integer;
  Idx3: integer;
  Temp: shortint;
  Temp2: shortint;
  Temp3: TStr5;
  Temp4: TFields absolute Temp3;
  Value3: byte absolute Temp3;
  Value4: byte absolute Idx2;
  Num: word absolute Total2;
  Num2: word absolute Value2;
  Num3: word absolute Total3;

begin
  if (EmulArea25<>0) and (EmulArea10<>0) then begin
    EmulArea65 := longint(@DispatchTermEmul5);
  end else begin
    EmulArea65 := longint(@TermEmulUpdateTermEmul42);
  end;
  Idx3 := 1;
  while EmulArea61>Idx3 do begin
    case CnstArea106View[Idx3] of
      #77: begin
        case CnstArea106View[Idx3+1] of
          #70: begin
          end;
          #66: begin
          end;
          #78: begin
            EmulArea60 := 1;
          end;
          #76: begin
            EmulArea60 := 2;
          end;
          #83: begin
            EmulArea60 := 3;
          end;
        end;
        inc(Idx3);
      end;
      #65..#71: begin
        Temp2 := (ord(CnstArea106View[Idx3])-65) shl 1;
        Idx := 0;
        if CnstArea106View[Idx3+1]='+' then begin
          inc(Temp2);
          if Temp2>13 then begin
            Temp2 := 0;
            Idx := 1;
          end;
          inc(Idx3);
        end else if CnstArea106View[Idx3+1]='-' then begin
          dec(Temp2);
          if Temp2<0 then begin
            Temp2 := 13;
            Idx := -1;
          end;
          inc(Idx3);
        end;
        Temp := ord(EmulArea57)+Idx;
        Total := word(ord(EmulArea59));
        if CnstArea106View[Idx3+1] in ['0'..'9'] then begin
          Idx := Idx3+1;
          while CnstArea106View[Idx+1] in ['0'..'9'] do begin
            inc(Idx);
          end;
          Idx2 := Idx-Idx3;
          move(CnstArea106View[Idx3+1], Temp4.f, Idx-Idx3);           { Copy the data to the destination. }
          Value3 := Idx-Idx3;
          val(Temp3, Total, Idx);
          if Total>64 then begin
            Total := 64;
          end;
          if Total<=0 then begin
            Total := 1;
          end;
          inc(Idx3, Idx2);
        end;
        Idx2 := 1092 div (ord(EmulArea58) div 4) div Total;
        if Idx2=0 then begin
          Idx2 := 1;
        end;
        while CnstArea106View[Idx3+1]='.' do begin
          Idx2 := 15*Idx2 div 10;
          inc(Idx3);
        end;
        if StarArea2 and 2=2 then begin
          case EmulArea60 of
            1: begin
              SetSoundQ3(Temp2, Temp, 7*Idx2 div 8);
              SetSoundQ3(14, 0, Idx2 div 8);
            end;
            2: begin
              SetSoundQ3(Temp2, Temp, Value4);
            end;
            3: begin
              Idx2 := Idx2*3 div 4;
              if Idx2=0 then begin
                SetSoundQ3(Temp2, Temp, 1);
                SetSoundQ3(14, Temp, 1);
              end else begin
                SetSoundQ3(Temp2, Temp, Idx2*3 div 4);
                SetSoundQ3(14, 0, Idx2 div 4);
              end;
            end;
          end;
        end;
      end;
      #78: begin
      end;
      #79: begin
        EmulArea57 := CnstArea106View[Idx3+1];
        if EmulArea57>#6 then begin
          EmulArea57 := chr(6);
        end;
        inc(Idx3);
      end;
      #76: begin
        EmulArea59 := CnstArea106View[Idx3+1];
        if EmulArea59>'@' then begin
          EmulArea59 := chr(64);
        end;
        if EmulArea59=#0 then begin
          EmulArea59 := chr(1);
        end;
        inc(Idx3);
      end;
      #80: begin
        Idx := ord(CnstArea106View[Idx3+1]);
        if Idx>64 then begin
          Idx := 64;
        end;
        SetSoundQ3(14, 0, 364 div (ord(EmulArea58) div 4) div ord(EmulArea59)*Idx);
        inc(Idx3);
      end;
      #84: begin
        EmulArea58 := CnstArea106View[Idx3+1];
        if EmulArea58<' ' then begin
          EmulArea58 := chr(32);
        end;
        inc(Idx3);
      end;
      #62: begin
        if EmulArea57<#6 then begin
          inc(EmulArea57);
        end;
      end;
      #60: begin
        if EmulArea57>#0 then begin
          dec(EmulArea57);
        end;
      end;
      #59, #48..#57: begin
        if CnstArea106View[Idx3+1] in ['0'..'9', ';'] then begin
          Value2 := 0;
          Total := 0;
          Total2 := 0;
          Total3 := 0;
          Total4 := 0;
          if CnstArea106View[Idx3]=';' then begin
            inc(Idx3);
          end else begin
            while (CnstArea106View[Idx3]<>';') and (EmulArea61>Idx3) do begin
              Value2 := ord(CnstArea106View[Idx3])-48+Value2*10;
              inc(Idx3);
            end;
          end;
          if Value2<0 then begin
            Value2 := 0;
          end;
          if Value2>10000 then begin
            Value2 := 10000;
          end;
          inc(Idx3);
          while (CnstArea106View[Idx3]<>';') and (EmulArea61>Idx3) do begin
            Total := ord(CnstArea106View[Idx3])-48+Total*10;
            inc(Idx3);
          end;
          if Total<0 then begin
            Total := 0;
          end;
          if Total>10000 then begin
            Total := 10000;
          end;
          inc(Idx3);
          while (CnstArea106View[Idx3]<>';') and (EmulArea61>Idx3) do begin
            Total2 := ord(CnstArea106View[Idx3])-48+Total2*10;
            inc(Idx3);
          end;
          if Total2<0 then begin
            Total2 := 0;
          end;
          if Total2>10000 then begin
            Total2 := 10000;
          end;
          inc(Idx3);
          while (CnstArea106View[Idx3]<>';') and (EmulArea61>Idx3) do begin
            Total3 := ord(CnstArea106View[Idx3])-48+Total3*10;
            inc(Idx3);
          end;
          if Total3<0 then begin
            Total3 := 0;
          end;
          if Total3>65535 then begin
            Total3 := 65535;
          end;
          inc(Idx3);
          Temp := 1;
          if CnstArea106View[Idx3]='-' then begin
            Temp := -1;
            inc(Idx3);
          end;
          while (CnstArea106View[Idx3]<>' ') and (EmulArea61>Idx3) do begin
            Total4 := ord(CnstArea106View[Idx3])-48+Total4*10;
            inc(Idx3);
          end;
          Total4 := Temp*Total4;
          if Total4<(-1000) then begin
            Total4 := -1000;
          end;
          if Total4>1000 then begin
            Total4 := 1000;
          end;
          if StarArea2 and 2=2 then begin
            for Idx := 1 to Num do begin
              ScanSoundQ(Num2, Total div 55);
              UpdateOpCrt11(Num3);
              inc(Value2, Total4);
            end;
          end;
        end;
      end;
    end;
    inc(Idx3);
  end;
end;


procedure TermEmulUpperChar(Arg10: char);

begin
  if not (Arg10 in [#10, #13..#14, #27]) and (EmulArea61<180) then begin
    if (Arg10 in ['0'..'9']) and not (CnstArea106View[EmulArea61-1] in [#32, '#', '+', '-', '0'..'9', ';', 'A'..'G'])
  then begin
      EmulArea56 := 1;
      CnstArea106View[EmulArea61] := char(ord(CnstArea106View[EmulArea61])*10+(ord(Arg10)-48));
    end else begin
      if EmulArea56<>0 then begin
        EmulArea56 := 0;
        inc(EmulArea61);
      end;
      CnstArea106View[EmulArea61] := upcase(Arg10);                   { Convert the character to upper case. }
      inc(EmulArea61);
    end;
  end else begin
    TermEmulCopyData;
  end;
end;


procedure DispatchTermEmul2(Arg10: byte);

begin
  case EmulArea34 of
    89: begin
      CnstArea106View[EmulArea61] := char(Arg10-31);
      if EmulArea61>=2 then begin
        SetTermEmul13(ord(EmulArea27), char(EmulArea26), EmulArea35);
        if (EmulArea25<>0) and (EmulArea10<>0) then begin
          EmulArea65 := longint(@DispatchTermEmul5);
        end else begin
          EmulArea65 := longint(@TermEmulUpdateTermEmul42);
        end;
        EmulArea61 := 1;
      end else begin
        inc(EmulArea61);
      end;
    end;
    32: begin
      case Arg10 of
        70: begin
          EmulArea54 := 0;
        end;
        71: begin
          EmulArea54 := 1;
        end;
        64: begin
          SetTermEmul15(3, 1, EmulArea52, EmulArea45, ord(EmulArea46), EmulArea26);
        end;
        65: begin
          SetTermEmul15(4, 1, EmulArea52, EmulArea45, ord(EmulArea46), EmulArea26);
        end;
      end;
    end;
    35: begin
      if Arg10=56 then begin
        RunTermEmul8(ord(EmulArea43), 69, EmulArea35);
      end;
    end;
  end;
end;


procedure TermEmulFormatNumber(Arg10: byte);
var
  Idx4: TByteArray6;
  Letter2: char;
  Idx5: integer absolute Idx4;
  Value5: TStr2 absolute Idx4;
  Temp5: TFields23 absolute Idx4;

begin
  if (EmulArea25<>0) and (EmulArea10<>0) then begin
    EmulArea65 := longint(@DispatchTermEmul5);
  end else begin
    EmulArea65 := longint(@TermEmulUpdateTermEmul42);
  end;
  case Arg10 of
    109: begin
      Letter2 := EmulArea43;
      for Idx5 := 1 to EmulArea61 do begin
        case CnstArea106View[Idx5] of
          #0: begin
            Letter2 := chr(7);
          end;
          #1: begin
            Letter2 := char(ord(Letter2) and 255 or 8);
          end;
          #5: begin
            Letter2 := char(ord(Letter2) or 128);
          end;
          #30..#37: begin
            case CnstArea106View[Idx5] of
              #30: begin
                Letter2 := char(ord(Letter2) and 248);
              end;
              #31: begin
                Letter2 := char(ord(Letter2) and 248 or 4);
              end;
              #32: begin
                Letter2 := char(ord(Letter2) and 248 or 2);
              end;
              #33: begin
                Letter2 := char(ord(Letter2) and 248 or 6);
              end;
              #34: begin
                Letter2 := char(ord(Letter2) and 248 or 1);
              end;
              #35: begin
                Letter2 := char(ord(Letter2) and 248 or 5);
              end;
              #36: begin
                Letter2 := char(ord(Letter2) and 248 or 3);
              end;
              #37: begin
                Letter2 := char(ord(Letter2) and 248 or 7);
              end;
            end;
          end;
          #40..#47: begin
            case CnstArea106View[Idx5] of
              #40: begin
                Letter2 := char(ord(Letter2) and 143);
              end;
              #41: begin
                Letter2 := char(ord(Letter2) and 143 or 64);
              end;
              #42: begin
                Letter2 := char(ord(Letter2) and 143 or 32);
              end;
              #43: begin
                Letter2 := char(ord(Letter2) and 143 or 96);
              end;
              #44: begin
                Letter2 := char(ord(Letter2) and 143 or 16);
              end;
              #45: begin
                Letter2 := char(ord(Letter2) and 143 or 80);
              end;
              #46: begin
                Letter2 := char(ord(Letter2) and 143 or 48);
              end;
              #47: begin
                Letter2 := char(ord(Letter2) and 143 or 112);
              end;
            end;
          end;
          #21, #22, #2: begin
            Letter2 := char(ord(Letter2) and 247);
          end;
          #7: begin
            Letter2 := char(ord(Letter2) and 136 or 112);
          end;
          #27: begin
            Letter2 := char(ord(Letter2) and 136 or 7);
          end;
          #24: begin
            Letter2 := char(ord(Letter2) and 248 or 4);
          end;
          #25: begin
            Letter2 := char(ord(Letter2) and 127);
          end;
          #4: begin
            Letter2 := char(ord(Letter2) and 248 or 1);
          end;
          #8: begin
            Letter2 := char(byte(ord(Letter2) and 240) or byte(ord(Letter2) and 240) shr 4);
          end;
        end;
      end;
      EmulArea43 := Letter2;
    end;
    67: begin
      if EmulArea26=0 then begin
        EmulArea26 := 1;
      end;
      SetTermEmul13(EmulArea39+EmulArea26, EmulArea40, EmulArea35);
    end;
    68: begin
      if EmulArea26=0 then begin
        EmulArea26 := 1;
      end;
      if EmulArea39<=EmulArea26 then begin
        EmulArea39 := 1;
        SetTermEmul13(EmulArea39, EmulArea40, EmulArea35);
      end else begin
        SetTermEmul13(EmulArea39-EmulArea26, EmulArea40, EmulArea35);
      end;
    end;
    65: begin
      if EmulArea26=0 then begin
        EmulArea26 := 1;
      end;
      SetTermEmul13(EmulArea39, char(ord(EmulArea40)-EmulArea26), EmulArea35);
    end;
    66: begin
      if EmulArea26=0 then begin
        EmulArea26 := 1;
      end;
      SetTermEmul13(EmulArea39, char(ord(EmulArea40)+EmulArea26), EmulArea35);
    end;
    72, 102: begin
      if EmulArea26=0 then begin
        EmulArea26 := 1;
      end;
      if EmulArea27=#0 then begin
        EmulArea27 := chr(1);
      end;
      SetTermEmul13(ord(EmulArea27), char(EmulArea26), EmulArea35);
    end;
    74: begin
      if (KeysArea4<>0) and (EmulArea61=1) then begin
        EmulArea26 := 2;
      end;
      case EmulArea26 of
        2: begin
          RunTermEmul8(ord(EmulArea43), 32, EmulArea35);
          if KeysArea4<>0 then begin
            SetTermEmul13(1, char(1), EmulArea35);
          end;
        end;
        0: begin
          if EmulArea40<EmulArea46 then begin
            SetTermEmul14(1, ord(succ(EmulArea40)), EmulArea45, ord(EmulArea46), ord(EmulArea43), 0);
          end;
          SetTermEmul14(EmulArea39, ord(EmulArea40), EmulArea45, ord(EmulArea40), ord(EmulArea43), 0);
        end;
        1: begin
          if EmulArea40>#1 then begin
            SetTermEmul14(1, 1, EmulArea45, ord(pred(EmulArea40)), ord(EmulArea43), 0);
          end;
          SetTermEmul14(1, ord(EmulArea40), EmulArea39, ord(EmulArea40), ord(EmulArea43), 0);
        end;
      end;
    end;
    75: begin
      case EmulArea26 of
        0: begin
          SetTermEmul14(EmulArea39, ord(EmulArea40), EmulArea45, ord(EmulArea40), ord(EmulArea43), 0);
        end;
        1: begin
          SetTermEmul14(1, ord(EmulArea40), EmulArea39, ord(EmulArea40), ord(EmulArea43), 0);
        end;
        2: begin
          SetTermEmul14(1, ord(EmulArea40), EmulArea45, ord(EmulArea40), ord(EmulArea43), 0);
        end;
      end;
    end;
    76: begin
      if EmulArea26=0 then begin
        EmulArea26 := 1;
      end;
      SetTermEmul15(2, 1, ord(EmulArea40), EmulArea45, ord(EmulArea46), EmulArea26);
    end;
    77: begin
      if EmulArea26=0 then begin
        EmulArea26 := 1;
      end;
      SetTermEmul15(1, 1, ord(EmulArea40), EmulArea45, ord(EmulArea46), EmulArea26);
    end;
    80: begin
      if (EmulArea4<>0) and (EmulArea61=2) then begin
        EmulArea5 := EmulArea27;
      end else begin
        if EmulArea26=0 then begin
          EmulArea26 := 1;
        end;
        SetTermEmul15(3, EmulArea39, ord(EmulArea40), EmulArea45, ord(EmulArea40), EmulArea26);
      end;
    end;
    64: begin
      if EmulArea26=0 then begin
        EmulArea26 := 1;
      end;
      SetTermEmul15(4, EmulArea39, ord(EmulArea40), EmulArea45, ord(EmulArea40), EmulArea26);
    end;
    115: begin
      EmulArea62 := EmulArea39;
      EmulArea63 := EmulArea40;
    end;
    117: begin
      SetTermEmul13(EmulArea62, EmulArea63, EmulArea35);
    end;
    110: begin
      case EmulArea26 of
        5: begin
          EmulArea66(#27'[0n');
        end;
        6: begin
          str(word(EmulArea39), Value5);                              { Convert the number to text. }
          str(word(ord(EmulArea40)), Temp5.f);
          if EmulArea26=6 then begin
            EmulArea66(#27'['+Value5+';'+Temp5.f+'R');
          end;
        end;
      end;
    end;
    114: begin
      if EmulArea61=1 then begin
        EmulArea36 := 1;
        EmulArea38 := EmulArea20;
      end else begin
        EmulArea52 := EmulArea26;
        if EmulArea61>1 then begin
          EmulArea38 := EmulArea27;
          EmulArea53 := EmulArea27;
        end;
      end;
      EmulArea46 := EmulArea53;
    end;
    103: begin
      case EmulArea26 of
        0: begin
          TabStops := TabStops-[EmulArea39];
        end;
        3: begin
          TabStops := [];
        end;
      end;
    end;
    99: begin
      if EmulArea4<>0 then begin
        EmulArea66(#27'[?128;1;2c');
      end else begin
        EmulArea66(#27'[?6c');
      end;
    end;
    108, 104: begin
      if EmulArea16<>0 then begin
        if EmulArea26 in [255] then begin
          if Arg10=104 then begin
            EmulArea4 := 1;
          end else if Arg10=108 then begin
            EmulArea4 := 0;
          end;
        end;
        EmulArea16 := 0;
      end else if EmulArea15=0 then begin
        case EmulArea26 of
          4: begin
            EmulArea49 := Arg10=104;
          end;
          20: begin
            DgroArea120 := Arg10=104;
          end;
        end;
      end else begin
        case EmulArea26 of
          2: begin
            EmulArea22 := Arg10=108;
          end;
          5: begin
            EmulArea55 := Arg10=104;
          end;
          6: begin
            EmulArea14 := Arg10=104;
            EmulArea46 := char(ord(EmulArea53)-EmulArea52+1);
          end;
          7: begin
            if Arg10=104 then begin
              EmulArea41 := 0;
            end else begin
              EmulArea41 := 3;
            end;
          end;
          25: begin
            if Arg10=104 then begin
              EmulArea74(4);
            end else begin
              EmulArea74(12);
            end;
          end;
        end;
        EmulArea15 := 0;
      end;
    end;
  end;
end;


procedure TermEmulClearBuffer4;

begin
  EmulArea12 := 0;
  EmulArea52 := 1;
  EmulArea53 := EmulArea20;
  EmulArea46 := EmulArea53;
  fillchar(EmulArea26, 180, 0);                                       { Initialise the work area. }
  EmulArea62 := 1;
  EmulArea63 := chr(1);
  EmulArea64 := chr(7);
  EmulArea61 := 1;
  EmulArea55 := false;
  EmulArea54 := 0;
  EmulArea58 := chr(120);
  EmulArea57 := chr(4);
  EmulArea59 := chr(4);
  EmulArea56 := 0;
  EmulArea60 := 1;
end;


function GetTermEmul: boolean;

begin
  GetTermEmul := (ofs(DispatchTermEmul5)<>EmulArea65Word) and (ofs(TermEmulUpdateTermEmul42)<>EmulArea65Word) or (
  EmulArea7>0);
end;


procedure RunTermEmul11(Arg9: byte; Arg10: byte);

begin
  SetTermEmul13(Arg9, char(Arg10), EmulArea35);
end;


procedure TermEmulUpdateTermEmul45(Arg9: word; Arg10: word);
var
  Letter: word;
  ArgView4: char absolute Arg9;
  ArgView5: char absolute Arg10;

begin
  if EmulArea2=nil then begin
    exit;
  end;
  for Letter := 0 to 255 do begin
    with PView3(@PItems(EmulArea2)^[Letter].a)^ do begin
      FieldValue21 := 1;
      FieldValue22 := 1;
      FieldCh := ArgView4;
      FieldCh2 := ArgView5;
    end;
  end;
  EmulArea21 := ArgView4;
  EmulArea20 := ArgView5;
end;


procedure ProcessTermEmul2(Arg9: word; Arg10: word);
var
  Letter: word;
  Value6: char;
  Value2: byte;
  ArgView4: char absolute Arg9;
  ArgView5: char absolute Arg10;
  ArgView6: longint absolute Arg10;

begin
  Value6 := UpdateOpCrt6;
  Value2 := UpdateOpCrt7;
  EmulArea21 := ArgView4;
  EmulArea20 := ArgView5;
  TermEmulClearBuffer4;
  for Letter := 0 to 255 do begin
    SetTermEmul(ArgView6, PItems(EmulArea2)^[Letter].a);
  end;
  SetTermEmul7(char(0), EmulArea35);
  SetTermEmul12(ord(Value6), Value2);
  EmulArea6 := chr(0);
  EmulArea7 := 0;
  EmulArea8 := 1;
  EmulArea9 := 0;
  EmulArea10 := 1;
  EmulArea11 := 0;
  EmulArea65 := longint(@DispatchTermEmul5);
  DialArea := true;
  EmulArea25 := 0;
  EmulArea24 := 1;
  AvtReply := 49;
  EmulArea54 := 0;
  EmulArea22 := false;
  EmulArea23 := 0;
  EmulArea19 := 3;
end;


procedure DispatchTermEmul3(Arg10: byte);

begin
  EmulArea14 := true;
  ProcessTermEmul2(ord(EmulArea21), ord(EmulArea20));
  case Arg10 of
    0: begin
      EmulArea11 := 1;
      EmulArea8 := 0;
      EmulArea65 := longint(@DispatchTermEmul4);
    end;
    1: begin
      SetTermEmul9;
    end;
    2: begin
      SetTermEmul10(1);
    end;
    4: begin
      SetTermEmul9;
      EmulArea41 := 3;
      EmulArea22 := true;
      EmulArea23 := 1;
      EmulArea24 := 0;
      DialArea := false;
    end;
  end;
  EmulArea19 := Arg10;
end;


procedure DispatchTermEmul4(Arg10: byte);
var
  Letter: word;

begin
  if EmulArea76(Arg10)<>0 then begin
    if Arg10 in [7..10, 13] then begin
      case Arg10 of
        13: begin
          if EmulArea41=2 then begin
            EmulArea41 := 0;
            EmulArea47 := true;
            EmulArea50 := false;
          end;
          if EmulArea47 then begin
            if EmulArea50 then begin
              SetTermEmul13(0, char(1), EmulArea35);
            end else begin
              SetTermEmul13(1, char(0), EmulArea35);
            end;
          end else if EmulArea50 then begin
            SetTermEmul13(0, char(255), EmulArea35);
          end else begin
            SetTermEmul13(255, char(0), EmulArea35);
          end;
          if EmulArea41=1 then begin
            EmulArea47 := not EmulArea47;
          end;
        end;
        10: begin
          if EmulArea48<>0 then begin
            if EmulArea50 then begin
              if EmulArea39=EmulArea45 then begin
                SetTermEmul5(3, 1, 1, EmulArea45, ord(EmulArea46), 1, EmulArea35);
              end;
              SetTermEmul4(1, 0, EmulArea35);
            end else begin
              if EmulArea40=EmulArea46 then begin
                SetTermEmul5(1, 1, 1, EmulArea45, ord(EmulArea46), 1, EmulArea35);
              end;
              SetTermEmul4(0, 1, EmulArea35);
            end;
          end else if EmulArea50 then begin
            if EmulArea39=1 then begin
              SetTermEmul5(4, 1, 1, EmulArea45, ord(EmulArea46), 1, EmulArea35);
            end;
            SetTermEmul4(-1, 0, EmulArea35);
          end else begin
            if EmulArea40=#1 then begin
              SetTermEmul5(2, 1, 1, EmulArea45, ord(EmulArea46), 1, EmulArea35);
            end;
            SetTermEmul4(0, -1, EmulArea35);
          end;
        end;
        8: begin
          if EmulArea51=0 then begin
            if EmulArea47 then begin
              if EmulArea50 then begin
                SetTermEmul4(0, -1, EmulArea35);
              end else begin
                SetTermEmul4(-1, 0, EmulArea35);
              end;
            end else if EmulArea50 then begin
              SetTermEmul4(0, 1, EmulArea35);
            end else begin
              SetTermEmul4(1, 0, EmulArea35);
            end;
            if EmulArea24<>0 then begin
              RunTermEmul9(EmulArea39, ord(EmulArea40), ord(EmulArea43), 32, EmulArea35);
            end;
          end else if EmulArea47 then begin
            if EmulArea50 then begin
              SetTermEmul5(1, EmulArea39, ord(EmulArea40), EmulArea39, ord(EmulArea46), 1, EmulArea35);
            end else begin
              SetTermEmul5(3, EmulArea39, ord(EmulArea40), EmulArea45, ord(EmulArea40), 1, EmulArea35);
            end;
          end else if EmulArea50 then begin
            SetTermEmul5(2, EmulArea39, 1, EmulArea39, ord(EmulArea40), 1, EmulArea35);
          end else begin
            SetTermEmul5(4, 1, ord(EmulArea40), EmulArea39, ord(EmulArea40), 1, EmulArea35);
          end;
        end;
        9: begin
          if EmulArea47 then begin
            if EmulArea50 then begin
              SetTermEmul4(0, 8, EmulArea35);
            end else begin
              SetTermEmul4(8, 0, EmulArea35);
            end;
          end else if EmulArea50 then begin
            SetTermEmul4(0, -8, EmulArea35);
          end else begin
            SetTermEmul4(-8, 0, EmulArea35);
          end;
        end;
        7: begin
          if StarArea2 and 1=1 then begin
            RunSoundQ5;
          end;
        end;
      end;
    end else if (Arg10<>0) or (EmulArea23=0) then begin
      if EmulArea49 then begin
        if EmulArea47 then begin
          if EmulArea50 then begin
            if pred(EmulArea46)>EmulArea40 then begin
              SetTermEmul5(2, EmulArea39, ord(EmulArea40), EmulArea39, ord(EmulArea46), 1, EmulArea35);
            end else if pred(EmulArea45)>EmulArea39 then begin
              SetTermEmul5(4, EmulArea39, ord(EmulArea40), EmulArea45, ord(EmulArea40), 1, EmulArea35);
            end;
          end;
        end else if EmulArea50 then begin
          if EmulArea40>#1 then begin
            SetTermEmul5(1, EmulArea39, 1, EmulArea39, ord(EmulArea40), 1, EmulArea35);
          end else if EmulArea39>1 then begin
            SetTermEmul5(3, 1, ord(EmulArea40), EmulArea39, ord(EmulArea40), 1, EmulArea35);
          end;
        end;
      end;
      if (EmulArea12<>0) and ((Arg10>94) and (Arg10<128)) then begin
        Arg10 := VtGraphicsView[Arg10-94];
      end;
      RunTermEmul9(EmulArea39, ord(EmulArea40), ord(EmulArea43), Arg10, EmulArea35);
      if EmulArea51=0 then begin
        if EmulArea47 then begin
          if EmulArea50 then begin
            if EmulArea40<EmulArea46 then begin
              SetTermEmul4(0, 1, EmulArea35);
            end else begin
              if EmulArea48<>0 then begin
                Letter := 1;
              end else begin
                Letter := 65535;
              end;
              if EmulArea41<=1 then begin
                if (EmulArea48<>0) and (EmulArea39=EmulArea45) then begin
                  SetTermEmul5(3, 1, 1, EmulArea45, ord(EmulArea46), 1, EmulArea35);
                end else if (EmulArea48=0) and (EmulArea39=1) then begin
                  SetTermEmul5(4, 1, 1, EmulArea45, ord(EmulArea46), 1, EmulArea35);
                end;
              end;
              case EmulArea41 of
                0: begin
                  SetTermEmul4(Letter, -255, EmulArea35);
                end;
                1: begin
                  SetTermEmul4(Letter, 255, EmulArea35);
                  EmulArea47 := false;
                end;
                2: begin
                  SetTermEmul4(-1, 255, EmulArea35);
                  EmulArea47 := false;
                  EmulArea50 := false;
                end;
              end;
            end;
          end else if EmulArea39<EmulArea45 then begin
            SetTermEmul4(1, 0, EmulArea35);
          end else begin
            if EmulArea48<>0 then begin
              Letter := 1;
            end else begin
              Letter := 65535;
            end;
            if EmulArea41<=1 then begin
              if (EmulArea48<>0) and (EmulArea40=EmulArea46) then begin
                SetTermEmul5(1, 1, 1, EmulArea45, ord(EmulArea46), 1, EmulArea35);
              end else if (EmulArea48=0) and (EmulArea40=#1) then begin
                SetTermEmul5(2, 1, 1, EmulArea45, ord(EmulArea46), 1, EmulArea35);
              end;
            end;
            case EmulArea41 of
              0: begin
                SetTermEmul4(-255, Letter, EmulArea35);
              end;
              1: begin
                SetTermEmul4(255, Letter, EmulArea35);
                EmulArea47 := false;
              end;
              2: begin
                SetTermEmul4(255, 1, EmulArea35);
                EmulArea47 := true;
                EmulArea50 := true;
              end;
            end;
          end;
        end else if EmulArea50 then begin
          if EmulArea40>#1 then begin
            SetTermEmul4(0, -1, EmulArea35);
          end else begin
            if EmulArea48<>0 then begin
              Letter := 1;
            end else begin
              Letter := 65535;
            end;
            if EmulArea41<=1 then begin
              if (EmulArea48<>0) and (EmulArea39=EmulArea45) then begin
                SetTermEmul5(3, 1, 1, EmulArea45, ord(EmulArea46), 1, EmulArea35);
              end else if (EmulArea48=0) and (EmulArea39=1) then begin
                SetTermEmul5(4, 1, 1, EmulArea45, ord(EmulArea46), 1, EmulArea35);
              end;
            end;
            case EmulArea41 of
              0: begin
                SetTermEmul4(Letter, 255, EmulArea35);
              end;
              1: begin
                SetTermEmul4(Letter, -255, EmulArea35);
                EmulArea47 := true;
              end;
              2: begin
                SetTermEmul4(1, -255, EmulArea35);
                EmulArea47 := true;
                EmulArea50 := false;
              end;
            end;
          end;
        end else if EmulArea39>1 then begin
          SetTermEmul4(-1, 0, EmulArea35);
        end else begin
          if EmulArea48<>0 then begin
            Letter := 1;
          end else begin
            Letter := 65535;
          end;
          if EmulArea41<=1 then begin
            if (EmulArea48<>0) and (EmulArea40=EmulArea46) then begin
              SetTermEmul5(1, 1, 1, EmulArea45, ord(EmulArea46), 1, EmulArea35);
            end else if (EmulArea48=0) and (EmulArea40=#1) then begin
              SetTermEmul5(2, 1, 1, EmulArea45, ord(EmulArea46), 1, EmulArea35);
            end;
          end;
          case EmulArea41 of
            0: begin
              SetTermEmul4(255, Letter, EmulArea35);
            end;
            1: begin
              SetTermEmul4(-255, Letter, EmulArea35);
              EmulArea47 := true;
            end;
            2: begin
              SetTermEmul4(-255, -1, EmulArea35);
              EmulArea47 := false;
              EmulArea50 := true;
            end;
          end;
        end;
      end;
    end;
  end;
end;


procedure RunTermEmul12(Arg10: byte);

  function GetTermEmul2(Arg16: char): TStr2;

  begin
    if (EmulArea8<>0) and (Arg16<' ') then begin
      GetTermEmul2 := #16+chr(ord(Arg16) or 64);
    end else begin
      GetTermEmul2 := Arg16;
    end;
  end;


begin
  case Arg10 and 63 of
    1, 2: begin
      EmulArea66(#22#1+GetTermEmul2(EmulArea43));
    end;
    8: begin
      EmulArea66(#22+GetTermEmul2(char(8))+GetTermEmul2(EmulArea40)+GetTermEmul2(char(EmulArea39)));
    end;
    17: begin
      EmulArea66View(AvtPrefix);
    end;
    22: begin
      EmulArea66(#22#22+GetTermEmul2(EmulArea3)+GetTermEmul2(EmulArea44)+GetTermEmul2(char(EmulArea36))+GetTermEmul2(char(
  EmulArea35))+GetTermEmul2(
    EmulArea38)+GetTermEmul2(char(EmulArea37)));
    end;
    23: begin
      EmulArea66(#22#23+GetTermEmul2(EmulArea3));
    end;
    28, 29: begin
      if EmulArea10<>0 then begin
        EmulArea66(#22+GetTermEmul2(char(29)));
      end else begin
        EmulArea66(#22+GetTermEmul2(char(28)));
      end;
    end;
    30, 31: begin
      if EmulArea50 then begin
        EmulArea66(#22+GetTermEmul2(char(30)));
      end else begin
        EmulArea66(#22+GetTermEmul2(char(31)));
      end;
    end;
    34, 36, 35: begin
      case EmulArea41 of
        0: begin
          EmulArea66(#22'$');
        end;
        3: begin
          EmulArea66(#22'"');
        end;
        2: begin
          EmulArea66(#22+GetTermEmul2(char(15)));
        end;
        1: begin
          EmulArea66(#22'#');
        end;
      end;
    end;
    37, 38: begin
      if EmulArea48<>0 then begin
        EmulArea66(#22'&');
      end else begin
        EmulArea66(#22'%');
      end;
    end;
    40, 41: begin
      if EmulArea47 then begin
        EmulArea66(#22'(');
      end else begin
        EmulArea66(#22')');
      end;
    end;
    58: begin
      EmulArea66(#22':0');
    end;
    61: begin
      if EmulArea8<>0 then begin
        EmulArea66(#22'=C');
      end else begin
        EmulArea66(#22'=R');
      end;
    end;
  end;
end;


procedure DispatchTermEmul5(Arg10: byte);

begin
  if Arg10>27 then begin
    if EmulArea22 and ((EmulArea54<>0) and ((EmulArea25<>0) and ((Arg10>=128) and ((Arg10<=159) and (longint(
  @DispatchTermEmul5)=EmulArea65)))))
    then begin
      RunTermEmul10(Arg10-64);
    end else begin
      DispatchTermEmul4(Arg10);
    end;
  end else begin
    case Arg10 of
      22: begin
        EmulArea65 := longint(@DispatchTermEmul6);
      end;
      12: begin
        RunTermEmul8(ord(EmulArea44), 32, EmulArea35);
        EmulArea43 := EmulArea44;
        SetTermEmul13(1, char(1), EmulArea35);
        EmulArea49 := false;
        exit;
      end;
      25: begin
        EmulArea65 := longint(@TermEmulAllocBuffer);
        EmulArea6 := chr(2);
      end;
      27: begin
        if (EmulArea25<>0) and (EmulArea7=0) then begin
          EmulArea65 := longint(@RunTermEmul10);
        end else begin
          EmulArea65 := longint(@RunTermEmul13);
        end;
      end;
    else
      DispatchTermEmul4(Arg10);
      exit;
    end;
    EmulArea26 := Arg10;
  end;
end;


procedure DispatchTermEmul6(Arg10: char);

begin
  EmulArea65 := longint(@DispatchTermEmul5);
  EmulArea27 := Arg10;
  if not (Arg10 in [#22..#23, #25]) then begin
    EmulArea49 := false;
  end;
  case Arg10 of
    #1: begin
      EmulArea6 := chr(1);
      EmulArea65 := longint(@TermEmulAllocBuffer);
    end;
    #8: begin
      EmulArea6 := chr(2);
      EmulArea65 := longint(@TermEmulAllocBuffer);
    end;
    #2: begin
      EmulArea43 := char(ord(EmulArea43) or 128);
    end;
    #5: begin
      SetTermEmul4(-1, 0, EmulArea35);
    end;
    #6: begin
      SetTermEmul4(1, 0, EmulArea35);
    end;
    #3: begin
      SetTermEmul4(0, -1, EmulArea35);
    end;
    #4: begin
      SetTermEmul4(0, 1, EmulArea35);
    end;
    #10, #11: begin
      EmulArea6 := chr(5);
      EmulArea65 := longint(@TermEmulAllocBuffer);
      if Arg10=#10 then begin
        EmulArea32 := 1;
      end else begin
        EmulArea32 := 2;
      end;
    end;
    #12, #19: begin
      EmulArea6 := chr(3);
      EmulArea65 := longint(@TermEmulAllocBuffer);
    end;
    #9: begin
      EmulArea49 := true;
    end;
    #13: begin
      EmulArea6 := chr(4);
      EmulArea65 := longint(@TermEmulAllocBuffer);
    end;
    #7: begin
      RunTermEmul3(EmulArea35);
    end;
    #14: begin
      RunTermEmul4(EmulArea35);
    end;
    #22: begin
      EmulArea6 := chr(6);
      EmulArea65 := longint(@TermEmulAllocBuffer);
    end;
    #23: begin
      EmulArea6 := chr(1);
      EmulArea65 := longint(@TermEmulAllocBuffer);
    end;
    #45: begin
      RunTermEmul5(EmulArea35);
    end;
    #43: begin
      RunTermEmul6(EmulArea35);
    end;
    #46: begin
      EmulArea50 := not EmulArea50;
      RunTermEmul5(EmulArea35);
      EmulArea50 := not EmulArea50;
    end;
    #44: begin
      EmulArea50 := not EmulArea50;
      RunTermEmul6(EmulArea35);
      EmulArea50 := not EmulArea50;
    end;
    #62, #60: begin
      EmulArea6 := chr(5);
      EmulArea65 := longint(@TermEmulAllocBuffer);
      if Arg10='<' then begin
        EmulArea32 := 3;
      end else begin
        EmulArea32 := 4;
      end;
    end;
    #18: begin
      EmulArea6 := chr(0);
      if EmulArea19<>2 then begin
        ProcessTermEmul2(ord(EmulArea21), ord(EmulArea20));
      end;
    end;
    #34: begin
      EmulArea41 := 3;
    end;
    #35: begin
      EmulArea41 := 1;
    end;
    #36: begin
      EmulArea41 := 0;
    end;
    #37: begin
      EmulArea48 := 0;
    end;
    #38: begin
      EmulArea48 := 1;
    end;
    #40: begin
      EmulArea47 := true;
    end;
    #41: begin
      EmulArea47 := false;
    end;
    #30: begin
      EmulArea50 := true;
    end;
    #31: begin
      EmulArea50 := false;
    end;
    #15: begin
      EmulArea41 := 2;
    end;
    #17, #20: begin
      EmulArea6 := chr(1);
      EmulArea65 := longint(@TermEmulAllocBuffer);
    end;
    #33: begin
      EmulArea6 := chr(4);
      EmulArea65 := longint(@TermEmulAllocBuffer);
    end;
    #63, #21: begin
      EmulArea6 := chr(2);
      EmulArea65 := longint(@TermEmulAllocBuffer);
    end;
    #48, #49, #58, #61, #47, #42, #39: begin
      EmulArea6 := chr(1);
      EmulArea65 := longint(@TermEmulAllocBuffer);
    end;
    #25: begin
      EmulArea6 := chr(255);
      EmulArea65 := longint(@TermEmulAllocBuffer);
    end;
    #24: begin
      EmulArea75;
    end;
    #28: begin
      EmulArea10 := 0;
      EmulArea26 := 0;
      EmulArea65 := longint(@TermEmulUpdateTermEmul42);
    end;
  end;
end;


procedure TermEmulAllocBuffer(Arg10: char);
var
  Value: char;
  Letter: char;
  Value2: integer;
  Idx4: integer;
  Value7: byte absolute Value2;
  Value5: byte absolute Idx4;

begin
  if EmulArea26=22 then begin
    case EmulArea27 of
      #1: begin
        EmulArea43 := char(ord(Arg10) and 127);
        EmulArea6 := chr(0);
      end;
      #8: begin
        if EmulArea6=#1 then begin
          SetTermEmul13(ord(Arg10), EmulArea28, EmulArea35);
        end else begin
          CnstArea106View[5-ord(EmulArea6)] := Arg10;
        end;
        dec(EmulArea6);
      end;
      #10, #11, #60, #62: begin
        if EmulArea6>#1 then begin
          CnstArea106View[8-ord(EmulArea6)] := Arg10;
          dec(EmulArea6);
        end else begin
          SetTermEmul5(EmulArea32, EmulArea30, EmulArea29, ord(Arg10), EmulArea31, ord(EmulArea28), EmulArea35);
          EmulArea6 := chr(0);
        end;
      end;
      #12: begin
        if EmulArea6>#1 then begin
          CnstArea106View[6-ord(EmulArea6)] := Arg10;
          dec(EmulArea6);
        end else begin
          SetTermEmul6(EmulArea39, ord(EmulArea40), EmulArea39+ord(Arg10)-1, ord(EmulArea40)+EmulArea29-1, ord(
  EmulArea28), 32, EmulArea35);
          EmulArea43 := EmulArea28;
          EmulArea6 := chr(0);
        end;
      end;
      #13: begin
        if EmulArea6>#1 then begin
          CnstArea106View[7-ord(EmulArea6)] := Arg10;
          dec(EmulArea6);
        end else begin
          SetTermEmul6(EmulArea39, ord(EmulArea40), EmulArea39+ord(Arg10)-1, ord(EmulArea40)+EmulArea30-1, ord(
  EmulArea28), EmulArea29, EmulArea35);
          EmulArea43 := EmulArea28;
          EmulArea6 := chr(0);
        end;
      end;
      #17: begin
        RunTermEmul12(ord(Arg10));
        EmulArea6 := chr(0);
      end;
      #19: begin
        if EmulArea6>#1 then begin
          CnstArea106View[6-ord(EmulArea6)] := Arg10;
          dec(EmulArea6);
        end else begin
          if StarArea2 and 2=2 then begin
            RunSoundQ(ord(EmulArea28), EmulArea29, ord(Arg10));
          end;
          EmulArea6 := chr(0);
        end;
      end;
      #20: begin
        RunTermEmul2(EmulArea39, ord(EmulArea40), EmulArea39, ord(EmulArea40), ord(Arg10), EmulArea35);
        EmulArea6 := chr(0);
      end;
      #21: begin
        if EmulArea6>#1 then begin
          CnstArea106View[5-ord(EmulArea6)] := Arg10;
          dec(EmulArea6);
        end else begin
          RunTermEmul(ord(Arg10), PItems(EmulArea2)^[ord(EmulArea28)].a);
          EmulArea6 := chr(0);
        end;
      end;
      #22: begin
        if EmulArea6>#1 then begin
          CnstArea106View[9-ord(EmulArea6)] := Arg10;
          dec(EmulArea6);
        end else begin
          if EmulArea28>#0 then begin
            with PView4(@PItems(EmulArea2)^[ord(EmulArea28)].a)^ do begin
              if EmulArea28=EmulArea3 then begin
                Value2 := EmulArea35+EmulArea39-1-EmulArea31;
                Idx4 := EmulArea36+ord(EmulArea40)-1-EmulArea30;
                if Value2<1 then begin
                  Value2 := 1;
                end;
                if Idx4<1 then begin
                  Idx4 := 1;
                end;
                if ord(Arg10)-EmulArea31<Value2 then begin
                  Value2 := ord(Arg10)-EmulArea31;
                end;
                if ord(Arg10)-EmulArea30<Idx4 then begin
                  Idx4 := ord(Arg10)-EmulArea30;
                end;
                SetTermEmul2(Value7, Value5, FieldValue23);
              end else begin
                SetTermEmul2(1, 1, FieldValue23);
              end;
              FieldValue23 := EmulArea31;
              FieldValue24 := EmulArea30;
              FieldCh3 := Arg10;
              FieldValue25 := EmulArea32;
              FieldValue26 := EmulArea29;
              FieldValue27 := FieldValue26;
            end;
            if EmulArea28=EmulArea3 then begin
              SetTermEmul7(EmulArea3, EmulArea35);
            end;
          end;
          EmulArea6 := chr(0);
        end;
      end;
      #23: begin
        SetTermEmul8(EmulArea35);
        SetTermEmul7(Arg10, EmulArea35);
        EmulArea6 := chr(0);
      end;
      #33: begin
        if EmulArea6>#1 then begin
          CnstArea106View[7-ord(EmulArea6)] := Arg10;
          dec(EmulArea6);
        end else begin
          EmulArea67View(ord(Arg10), EmulArea30, EmulArea29, ord(EmulArea28));
          EmulArea6 := chr(0);
        end;
      end;
      #39: begin
        case Arg10 of
          #1: begin
            EmulArea42 := 4;
          end;
          #2: begin
            EmulArea42 := 12;
          end;
          #3: begin
            EmulArea42 := 8;
          end;
        end;
        EmulArea6 := chr(0);
      end;
      #42: begin
        if Arg10=#0 then begin
          EmulArea73(36000);
        end else begin
          EmulArea73(ord(Arg10));
        end;
        EmulArea6 := chr(0);
      end;
      #47: begin
        case Arg10 of
          #91: begin
            EmulArea51 := 1;
          end;
          #93: begin
            EmulArea51 := 0;
          end;
        end;
        EmulArea6 := chr(0);
      end;
      #48: begin
        RunTermEmul7(ord(Arg10), EmulArea35);
        EmulArea6 := chr(0);
      end;
      #49: begin
        EmulArea47 := not EmulArea47;
        RunTermEmul7(ord(Arg10), EmulArea35);
        EmulArea47 := not EmulArea47;
        EmulArea6 := chr(0);
      end;
      #58: begin
        EmulArea66(#22':0');
        EmulArea6 := chr(0);
      end;
      #61: begin
        Arg10 := char(ord(Arg10) and 31);
        case Arg10 of
          #18: begin
            EmulArea8 := 0;
          end;
          #3: begin
            EmulArea8 := 1;
          end;
        end;
        EmulArea6 := chr(0);
      end;
      #63: begin
        if EmulArea6>#1 then begin
          EmulArea28 := Arg10;
          dec(EmulArea6);
        end else begin
          EmulArea71(ord(Arg10), ord(EmulArea28), Value, Letter);
          EmulArea66(#22'!'+EmulArea28+Arg10+Value+Letter);
          EmulArea6 := chr(0);
        end;
      end;
      #25: begin
        EmulArea28 := Arg10;
        EmulArea6 := Arg10;
        inc(EmulArea7);
        if EmulArea7>6 then begin
          if EmulArea6>#0 then begin
            dec(EmulArea6);
            DispatchTermEmul8(ord(Arg10));
          end else begin
            EmulArea65 := longint(@DispatchTermEmul5);
          end;
        end else if Arg10>#0 then begin
          EmulArea65 := longint(@TermEmulFreeBuffer);
          EmulArea33 := Arg10;
          getmem(CnstArea107View[EmulArea7], ord(EmulArea33));        { Allocate the work area. }
          if CnstArea107View[EmulArea7]=nil then begin
            writeln(StdOutput, 'PAVT120: GetMem Failure.');
            EmulArea65 := longint(@DispatchTermEmul5);
            EmulArea6 := chr(0);
          end;
        end;
        exit;
      end;
    end;
  end else if EmulArea26=25 then begin
    if EmulArea6=#1 then begin
      for EmulArea28 := Arg10 downto chr(1) do begin
        DispatchTermEmul4(ord(EmulArea27));
      end;
    end else begin
      EmulArea27 := Arg10;
    end;
    dec(EmulArea6);
  end;
  if EmulArea6=#0 then begin
    EmulArea65 := longint(@DispatchTermEmul5);
  end;
end;


procedure TermEmulFreeBuffer(Arg10: byte);
var
  Value: byte;
  Letter: char;
  Value6: byte;
  Value2: byte;
  Value8: byte;

begin
  if EmulArea6>=#1 then begin
    dec(EmulArea6);
    PItems2(CnstArea107View[EmulArea7])^[ord(EmulArea28)-ord(EmulArea6)] := Arg10;
  end else begin
    EmulArea65 := longint(@DispatchTermEmul5);
    Letter := EmulArea28;
    Value := EmulArea7;
    Value8 := EmulArea8;
    EmulArea8 := 0;
    for Value2 := 1 to Arg10 do begin
      for Value6 := 1 to byte(Letter) do begin
        DispatchTermEmul8(PItems2(CnstArea107View[Value])^[Value6]);
      end;
    end;
    freemem(CnstArea107View[EmulArea7], ord(EmulArea33));             { Return the work area to the heap. }
    dec(EmulArea7);
    EmulArea65 := longint(@DispatchTermEmul5);
    EmulArea8 := Value8;
  end;
end;


procedure RunTermEmul13(Arg10: char);

  procedure DispatchTermEmul7(Arg16: TStr3);
  var
    Value9: byte;
    ArgView7: byte absolute Arg16;
    ArgView8: TByteArray4 absolute Arg16;

  begin
    DispatchTermEmul4(27);
    for Value9 := 1 to ArgView7 do begin
      DispatchTermEmul4(ArgView8[Value9]);
    end;
  end;


begin
  case EmulArea18 of
    #0: begin
      if Arg10<>'[' then begin
        EmulArea65 := longint(@DispatchTermEmul5);
        DispatchTermEmul7(Arg10);
        EmulArea18 := chr(0);
        exit;
      end;
    end;
    #91: begin
      if Arg10<>'2' then begin
        EmulArea65 := longint(@DispatchTermEmul5);
        DispatchTermEmul7('['+Arg10);
        EmulArea18 := chr(0);
        exit;
      end;
    end;
    #50: begin
      if Arg10<>'J' then begin
        DispatchTermEmul7('[2'+Arg10);
      end else begin
        RunTermEmul8(ord(EmulArea43), 32, EmulArea35);
      end;
      EmulArea65 := longint(@DispatchTermEmul5);
      EmulArea18 := chr(0);
      exit;
    end;
  end;
  EmulArea18 := Arg10;
end;


procedure DispatchTermEmul8(Arg10: byte);

begin
  if EmulArea10<>0 then begin
    if EmulArea8<>0 then begin
      if Arg10<>16 then begin
        if EmulArea9<>0 then begin
          Arg10 := Arg10 and 63;
          EmulArea9 := 0;
        end;
      end else begin
        EmulArea9 := 1;
        exit;
      end;
    end;
    EmulArea65View(Arg10);
  end else begin
    case EmulArea6 of
      #0: begin
        if Arg10<>22 then begin
          EmulArea65View(Arg10);
        end else begin
          EmulArea6 := chr(2);
        end;
      end;
      #2: begin
        case Arg10 of
          17: begin
            EmulArea6 := chr(1);
          end;
          29: begin
            EmulArea10 := 1;
            EmulArea6 := chr(0);
            EmulArea65 := longint(@DispatchTermEmul5);
          end;
        else
          EmulArea65View(22);
          EmulArea65View(Arg10);
          EmulArea6 := chr(0);
        end;
      end;
      #1: begin
        RunTermEmul12(Arg10);
        EmulArea6 := chr(0);
      end;
    end;
  end;
end;


procedure SetTermEmul9;

begin
  EmulArea25 := 0;
  EmulArea10 := 0;
  EmulArea65 := longint(@TermEmulUpdateTermEmul42);
  EmulArea19 := 1;
end;


procedure SetTermEmul10(Arg10: byte);

begin
  EmulArea8 := 0;
  EmulArea25 := Arg10;
  EmulArea24 := 0;
  with PView5(EmulArea2)^ do begin
    FieldValue28 := 3;
    FieldValue29 := 3;
    FieldValue30 := 0;
  end;
  SetTermEmul7(char(0), EmulArea35);
  EmulArea19 := 2;
end;


procedure SetTermEmul11(Arg10: byte);

begin
  with PView6(EmulArea2)^ do begin
    FieldValue31 := Arg10;
    FieldValue32 := Arg10;
  end;
  SetTermEmul7(char(0), EmulArea35);
end;


procedure SetTermEmul12(Arg9: byte; Arg10: byte);

begin
  with PView7(EmulArea2)^ do begin
    FieldValue33 := Arg9;
    FieldValue34 := Arg10;
  end;
  SetTermEmul7(char(0), EmulArea35);
end;

end.
