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

{ Call TFields and TFields2. }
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


{ Call TFields4 and TFields5. }
procedure SetTermEmul2(Arg11: byte; Arg8: byte; var Arg10);
var
  Value: byte;
  Letter: byte;  { TFields3 result }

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


{ Call EmulArea74. }
procedure RunTermEmul(Arg8: byte; var Arg10);

begin
  EmulArea74(byte(Arg10), TFields(Arg10).f, TFields2(Arg10).f, TFields3(Arg10).f, Arg8);
end;


{ Call TFields4 and TFields11. }
procedure SetTermEmul13(Arg11: byte; Arg8: char; var Arg10);

begin
  if Arg11>TFields10(Arg10).f then begin
    TFields4(Arg10).f := TFields10(Arg10).f;
  end else if Arg11>0 then begin
    TFields4(Arg10).f := Arg11;
  end;
  if Arg8>EmulArea21 then begin
    TFields11(Arg10).f := EmulArea21;
  end else if Arg8>#0 then begin
    TFields11(Arg10).f := Arg8;
  end;
  EmulArea70(TFields4(Arg10).f+byte(Arg10)-1, ord(TFields11(Arg10).f)+TFields(Arg10).f-1);
end;


{ Update Arg11, Arg8 and call TFields4. }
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
  EmulArea70(TFields4(Arg10).f+byte(Arg10)-1, TFields5(Arg10).f+TFields(Arg10).f-1);
end;


{ Call EmulArea74View. }
procedure RunTermEmul2(Arg12: byte; Arg13: byte; Arg14: byte; Arg11: byte; Arg8: byte; var Arg10);

begin
  EmulArea74View(byte(Arg10)+Arg12-1, TFields(Arg10).f+Arg13-1, byte(Arg10)+Arg14-1, TFields(Arg10).f+Arg11-1, Arg8);
end;


{ Call EmulArea71 and TFields8. }
procedure SetTermEmul5(Arg15: byte; Arg12: byte; Arg13: byte; Arg14: byte; Arg11: byte; Arg8: byte; var Arg10);

begin
  if Arg8=0 then begin
    if Arg15<3 then begin
      Arg8 := Arg11-Arg13+1;
    end else begin
      Arg8 := Arg14-Arg12+1;
    end;
  end;
  EmulArea71(Arg15, byte(Arg10)+Arg12-1, TFields(Arg10).f+Arg13-1, byte(Arg10)+Arg14-1, TFields(Arg10).f+Arg11-1, Arg8,
  TFields8(Arg10).f);
end;


{ Call EmulArea72. }
procedure SetTermEmul6(Arg15: byte; Arg12: byte; Arg13: byte; Arg14: byte; Arg11: byte; Arg8: byte; var Arg10);
var
  Value: byte;
  Letter: byte;  { TFields result }

begin
  Value := byte(Arg10)+Arg13-1;
  Letter := TFields(Arg10).f+Arg14-1;
  if Value>TFields2(Arg10).f then begin
    Value := TFields2(Arg10).f;
  end;
  if Letter>TFields3(Arg10).f then begin
    Letter := TFields3(Arg10).f;
  end;
  EmulArea72(byte(Arg10)+Arg15-1, TFields(Arg10).f+Arg12-1, Value, Letter, Arg11, Arg8);
end;


{ Call SetTermEmul6. }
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


{ Call SetTermEmul5. }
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


{ Call SetTermEmul5. }
procedure RunTermEmul5(var Arg10);

begin
  if TFields14(Arg10).f=0 then begin
    SetTermEmul5(1, 1, succ(TFields5(Arg10).f), TFields10(Arg10).f, TFields12(Arg10).f, 1, byte(Arg10));
  end else begin
    SetTermEmul5(3, succ(TFields4(Arg10).f), 1, TFields10(Arg10).f, TFields12(Arg10).f, 1, byte(Arg10));
  end;
end;


{ Call SetTermEmul5. }
procedure RunTermEmul6(var Arg10);

begin
  if TFields14(Arg10).f=0 then begin
    SetTermEmul5(2, 1, TFields5(Arg10).f, TFields10(Arg10).f, pred(TFields12(Arg10).f), 1, byte(Arg10));
  end else begin
    SetTermEmul5(4, TFields4(Arg10).f, 1, pred(TFields10(Arg10).f), TFields12(Arg10).f, 1, byte(Arg10));
  end;
end;


{ Call RunTermEmul2. }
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


{ Call EmulArea72View. }
procedure RunTermEmul8(Arg11: byte; Arg8: byte; var Arg10);

begin
  EmulArea72View(byte(Arg10), TFields(Arg10).f, TFields2(Arg10).f, TFields3(Arg10).f, Arg11, Arg8);
end;


{ Call EmulArea69. }
procedure RunTermEmul9(Arg13: byte; Arg14: byte; Arg11: byte; Arg8: byte; var Arg10);

begin
  EmulArea69(Arg13+byte(Arg10)-1, Arg14+TFields(Arg10).f-1, Arg11, Arg8);
end;


{ Call TFields and TFields2. }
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
  EmulArea70(byte(Arg10)+TFields4(Arg10).f-1, TFields(Arg10).f+TFields5(Arg10).f-1);
  EmulArea3 := Arg8;
end;


{ Update FieldValue11, FieldValue12, FieldValue13. }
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


{ Call SetTermEmul13. }
procedure ProcessTermEmul;
var
  Value: byte;

begin
  if EmulArea41<EmulArea47 then begin
    for Value := succ(EmulArea41) to EmulArea47 do begin
      if Value in TabStops then begin
        SetTermEmul13(Value, EmulArea42, EmulArea37);
        exit;
      end;
    end;
  end;
end;


{ Update Arg13, Arg14 and call EmulArea72View. }
procedure SetTermEmul14(Arg13: byte; Arg14: byte; Arg11: byte; Arg8: byte; Arg9: byte; Arg10: byte);

begin
  if Arg13>Arg11 then begin
    Arg13 := Arg11;
  end;
  if Arg14>Arg8 then begin
    Arg14 := Arg8;
  end;
  EmulArea72View(Arg13, Arg14, Arg11, Arg8, Arg9, Arg10);
end;


{ Update Arg10 and call EmulArea71View. }
procedure SetTermEmul15(Arg13: byte; Arg14: byte; Arg11: byte; Arg8: byte; Arg9: byte; Arg10: byte);

begin
  if Arg10=0 then begin
    if Arg13<3 then begin
      Arg10 := Arg9-Arg11+1;
    end else begin
      Arg10 := Arg8-Arg14+1;
    end;
  end;
  EmulArea71View(Arg13, Arg14, Arg11, Arg8, Arg9, Arg10, ord(EmulArea45));
end;


{ Dispatch on Arg10 and call StarArea34, SetTermEmul15. }
procedure TermEmulUpdateTermEmul42(Arg10: byte);

begin
  if EmulArea4<>0 then begin
    if EmulArea5>#0 then begin
      StarArea34(Arg10);
      exit;
    end;
    if (Arg10=0) and (EmulArea18=0) then begin
      EmulArea18 := 1;
      exit;
    end;
    if EmulArea18<>0 then begin
      if EmulArea51 then begin
        SetTermEmul15(4, EmulArea41, ord(EmulArea42), EmulArea47, ord(EmulArea42), 1);
      end;
      RunTermEmul9(EmulArea41, ord(EmulArea42), ord(EmulArea45), Arg10, EmulArea37);
      if (EmulArea=0) and (EmulArea41=EmulArea47) then begin
        if EmulArea4=0 then begin
          SetTermEmul13(1, EmulArea42, EmulArea37);
        end;
      end else if EmulArea41=EmulArea47 then begin
        if EmulArea42=EmulArea48 then begin
          SetTermEmul15(1, 1, EmulArea54, EmulArea47, ord(EmulArea48), 1);
          SetTermEmul13(1, EmulArea42, EmulArea37);
        end else begin
          SetTermEmul13(1, succ(EmulArea42), EmulArea37);
        end;
      end else begin
        SetTermEmul13(succ(EmulArea41), EmulArea42, EmulArea37);
      end;
      EmulArea18 := 0;
      exit;
    end;
  end;
  if Arg10=27 then begin
    EmulArea67 := longint(@RunTermEmul10);
  end else if (EmulArea56<>0) and ((Arg10>=128) and (Arg10<=159)) then begin
    RunTermEmul10(Arg10-64);
  end else if EmulArea78(Arg10)<>0 then begin
    if (EmulArea18=0) and (Arg10 in [7..10, 12..15]) then begin
      case Arg10 of
        13: begin
          SetTermEmul13(1, EmulArea42, EmulArea37);
          EmulArea51 := false;
        end;
        10: begin
          if EmulArea42=EmulArea48 then begin
            SetTermEmul15(1, 1, EmulArea54, EmulArea47, ord(EmulArea48), 1);
          end else begin
            SetTermEmul13(EmulArea41, succ(EmulArea42), EmulArea37);
            if EmulArea51 then begin
              SetTermEmul15(2, 1, ord(EmulArea42), EmulArea47, ord(EmulArea48), 1);
            end;
          end;
        end;
        8: begin
          SetTermEmul13(pred(EmulArea41), EmulArea42, EmulArea37);
          if EmulArea51 then begin
            SetTermEmul15(3, EmulArea41, ord(EmulArea42), EmulArea47, ord(EmulArea42), 1);
          end else if EmulArea25<>0 then begin
            RunTermEmul9(EmulArea41, ord(EmulArea42), ord(EmulArea45), 32, EmulArea37);
          end;
        end;
        9: begin
          ProcessTermEmul;
        end;
        12: begin
          RunTermEmul8(PFields8(EmulArea2)^.f, 32, EmulArea37);
          SetTermEmul13(1, char(1), EmulArea37);
        end;
        7: begin
          RunSoundQ5;
        end;
        14: begin
          if (EmulArea14<>0) and (EmulArea4=0) then begin
            EmulArea13 := 1;
          end;
        end;
        15: begin
          if (EmulArea14<>0) and (EmulArea4=0) then begin
            EmulArea13 := 0;
          end;
        end;
      end;
    end else if (Arg10<>0) or (EmulArea24=0) then begin
      if EmulArea51 then begin
        SetTermEmul15(4, EmulArea41, ord(EmulArea42), EmulArea47, ord(EmulArea42), 1);
      end;
      if (EmulArea13<>0) and ((Arg10>94) and (Arg10<128)) then begin
        Arg10 := VtGraphicsView[Arg10-94];
      end;
      RunTermEmul9(EmulArea41, ord(EmulArea42), ord(EmulArea45), Arg10, EmulArea37);
      if (EmulArea=0) and (EmulArea41=EmulArea47) then begin
        if EmulArea4=0 then begin
          SetTermEmul13(1, EmulArea42, EmulArea37);
        end;
      end else if EmulArea41=EmulArea47 then begin
        if EmulArea42=EmulArea48 then begin
          if EmulArea4=0 then begin
            SetTermEmul15(1, 1, EmulArea54, EmulArea47, ord(EmulArea48), 1);
          end;
          SetTermEmul13(1, EmulArea42, EmulArea37);
        end else begin
          SetTermEmul13(1, succ(EmulArea42), EmulArea37);
        end;
      end else begin
        SetTermEmul13(succ(EmulArea41), EmulArea42, EmulArea37);
      end;
    end;
  end;
end;


{ Fill the buffer at EmulArea28. }
procedure RunTermEmul10(Arg10: byte);
var
  Letter: TByteArray2;  { letter }

  { Fill the buffer at EmulArea28. }
  procedure TermEmulClearBuffer;

  begin
    if (EmulArea26<>0) and (EmulArea10<>0) then begin
      EmulArea67 := longint(@DispatchTermEmul5);
    end else begin
      EmulArea67 := longint(@TermEmulUpdateTermEmul42);
    end;
    TermEmulUpdateTermEmul42(Arg10);
    exit;
  end;


begin
  case Arg10 of
    91: begin
      EmulArea63 := 1;
      EmulArea67 := longint(@TermEmulClearBuffer2);
      fillchar(EmulArea28, 180, 0);                                   { Initialise the work area. }
      exit;
    end;
    65: begin
      SetTermEmul13(EmulArea41, pred(EmulArea42), EmulArea37);
    end;
    66: begin
      SetTermEmul13(EmulArea41, succ(EmulArea42), EmulArea37);
    end;
    67: begin
      SetTermEmul13(succ(EmulArea41), EmulArea42, EmulArea37);
    end;
    68: begin
      if EmulArea23 then begin
        SetTermEmul13(pred(EmulArea41), EmulArea42, EmulArea37);
      end else if succ(EmulArea42)>EmulArea48 then begin
        SetTermEmul15(1, 1, EmulArea54, EmulArea47, ord(EmulArea48), 1);
      end else begin
        SetTermEmul13(EmulArea41, succ(EmulArea42), EmulArea37);
      end;
    end;
    69: begin
      if EmulArea23 then begin
        RunTermEmul8(PFields8(EmulArea2)^.f, 32, EmulArea37);
      end else if EmulArea42=EmulArea48 then begin
        SetTermEmul15(1, 1, EmulArea54, EmulArea47, ord(EmulArea48), 1);
      end else begin
        SetTermEmul13(1, succ(EmulArea42), EmulArea37);
      end;
    end;
    72: begin
      if EmulArea23 then begin
        SetTermEmul13(1, char(1), EmulArea37);
      end else begin
        TabStops := TabStops+[EmulArea41];
      end;
    end;
    73: begin
      if EmulArea23 then begin
        if EmulArea42=#1 then begin
          SetTermEmul15(2, 1, EmulArea54, EmulArea47, ord(EmulArea48), 1);
        end else begin
          SetTermEmul13(EmulArea41, pred(EmulArea42), EmulArea37);
        end;
      end else begin
        ProcessTermEmul;
      end;
    end;
    74: begin
      if EmulArea23 then begin
        SetTermEmul14(1, ord(EmulArea42), EmulArea47, ord(EmulArea48), ord(EmulArea45), 0);
      end else begin
        TermEmulClearBuffer;
      end;
    end;
    75: begin
      if EmulArea23 then begin
        SetTermEmul14(EmulArea41, ord(EmulArea42), EmulArea47, ord(EmulArea42), ord(EmulArea45), 0);
      end else begin
        TermEmulClearBuffer;
      end;
    end;
    76: begin
      if EmulArea23 then begin
        SetTermEmul15(2, 1, ord(succ(EmulArea42)), EmulArea47, ord(EmulArea48), 1);
      end else begin
        TermEmulClearBuffer;
      end;
    end;
    77: begin
      if EmulArea23 then begin
        SetTermEmul15(1, 1, ord(EmulArea42), EmulArea47, ord(EmulArea48), 1);
      end else if EmulArea38=1 then begin
        SetTermEmul15(2, 1, EmulArea54, EmulArea47, ord(EmulArea55), 1);
      end else begin
        SetTermEmul13(EmulArea41, pred(EmulArea42), EmulArea37);
      end;
    end;
    78: begin
      if EmulArea23 then begin
        SetTermEmul15(3, EmulArea41, ord(EmulArea42), EmulArea47, ord(EmulArea42), 1);
      end else begin
        TermEmulClearBuffer;
      end;
    end;
    79: begin
      if EmulArea23 then begin
        EmulArea51 := false;
      end else begin
        TermEmulClearBuffer;
      end;
    end;
    89, 32: begin
      if EmulArea23 then begin
        EmulArea67 := longint(@DispatchTermEmul2);
        fillchar(EmulArea28, 180, 0);                                 { Initialise the work area. }
        EmulArea63 := 1;
        EmulArea36 := Arg10;
        exit;
      end else begin
        TermEmulClearBuffer;
      end;
    end;
    90: begin
      if EmulArea23 then begin
        EmulArea68(#27'/Z');
      end else begin
        EmulArea68View(AvtPrefix);
      end;
    end;
    70: begin
      if not EmulArea23 then begin
        TermEmulClearBuffer;
      end;
    end;
    71: begin
      if not EmulArea23 then begin
        TermEmulClearBuffer;
      end;
    end;
    64: begin
      EmulArea51 := true;
    end;
    62: begin
    end;
    61: begin
    end;
    55: begin
      EmulArea64 := EmulArea41;
      EmulArea65 := EmulArea42;
      EmulArea66 := EmulArea45;
    end;
    56: begin
      SetTermEmul13(EmulArea64, EmulArea65, EmulArea37);
      EmulArea45 := EmulArea66;
    end;
    40: begin
      EmulArea67 := longint(@TermEmulUpdateTermEmul43);
      exit;
    end;
    41: begin
      EmulArea67 := longint(@TermEmulUpdateTermEmul44);
      exit;
    end;
  else
    TermEmulClearBuffer;
  end;
  if (EmulArea26<>0) and (EmulArea10<>0) then begin
    EmulArea67 := longint(@DispatchTermEmul5);
  end else begin
    EmulArea67 := longint(@TermEmulUpdateTermEmul42);
  end;
end;


{ Dispatch on Arg10. }
procedure TermEmulUpdateTermEmul43(Arg10: byte);

begin
  if (EmulArea26<>0) and (EmulArea10<>0) then begin
    EmulArea67 := longint(@DispatchTermEmul5);
  end else begin
    EmulArea67 := longint(@TermEmulUpdateTermEmul42);
  end;
  case Arg10 of
    48: begin
      if EmulArea4=0 then begin
        EmulArea13 := 1;
      end;
    end;
    65, 66: begin
      EmulArea13 := 0;
    end;
  end;
end;


{ Dispatch on Arg10. }
procedure TermEmulUpdateTermEmul44(Arg10: byte);

begin
  if (EmulArea26<>0) and (EmulArea10<>0) then begin
    EmulArea67 := longint(@DispatchTermEmul5);
  end else begin
    EmulArea67 := longint(@TermEmulUpdateTermEmul42);
  end;
  case Arg10 of
    48: begin
      EmulArea14 := 1;
    end;
    65, 66: begin
      EmulArea14 := 0;
    end;
  end;
end;


{ Fill the buffer at EmulArea28. }
procedure TermEmulClearBuffer2(Arg10: byte);

begin
  case Arg10 of
    48..57: begin
      CnstArea112View[EmulArea63] := char(ord(CnstArea112View[EmulArea63])*10+(Arg10-48));
    end;
    59: begin
      if EmulArea63<180 then begin
        inc(EmulArea63);
      end;
    end;
    63: begin
      EmulArea16 := 1;
    end;
    61: begin
      EmulArea17 := 1;
    end;
    77: begin
      if DialArea and (EmulArea63=1) then begin
        fillchar(EmulArea28, 180, 0);                                 { Initialise the work area. }
        EmulArea28 := 77;
        EmulArea63 := 2;
        EmulArea67 := longint(@TermEmulUpperChar);
      end else begin
        TermEmulFormatNumber(Arg10);
      end;
    end;
  else
    TermEmulFormatNumber(Arg10);
  end;
end;


{ Dispatch on EmulArea62 and call move, SetSoundQ3. }
procedure TermEmulCopyData;
var
  Value2: longint;
  Total: longint;  { argument to val }
  Total2: longint;  { total2 }
  Total3: longint;  { total3 }
  Total4: longint;  { total4 }
  Idx: integer;
  Idx2: integer;
  Idx3: integer;
  Temp: shortint;  { argument to SetSoundQ3 }
  Temp2: shortint;  { argument to SetSoundQ3 }
  Temp3: TStr5;  { argument to val }
  Temp4: TFields absolute Temp3;
  Value3: byte absolute Temp3;
  Value4: byte absolute Idx2;
  Num: word absolute Total2;
  Num2: word absolute Value2;
  Num3: word absolute Total3;

begin
  if (EmulArea26<>0) and (EmulArea10<>0) then begin
    EmulArea67 := longint(@DispatchTermEmul5);
  end else begin
    EmulArea67 := longint(@TermEmulUpdateTermEmul42);
  end;
  Idx3 := 1;
  while EmulArea63>Idx3 do begin
    case CnstArea112View[Idx3] of
      #77: begin
        case CnstArea112View[Idx3+1] of
          #70: begin
          end;
          #66: begin
          end;
          #78: begin
            EmulArea62 := 1;
          end;
          #76: begin
            EmulArea62 := 2;
          end;
          #83: begin
            EmulArea62 := 3;
          end;
        end;
        inc(Idx3);
      end;
      #65..#71: begin
        Temp2 := (ord(CnstArea112View[Idx3])-65) shl 1;
        Idx := 0;
        if CnstArea112View[Idx3+1]='+' then begin
          inc(Temp2);
          if Temp2>13 then begin
            Temp2 := 0;
            Idx := 1;
          end;
          inc(Idx3);
        end else if CnstArea112View[Idx3+1]='-' then begin
          dec(Temp2);
          if Temp2<0 then begin
            Temp2 := 13;
            Idx := -1;
          end;
          inc(Idx3);
        end;
        Temp := ord(EmulArea59)+Idx;
        Total := word(ord(EmulArea61));
        if CnstArea112View[Idx3+1] in ['0'..'9'] then begin
          Idx := Idx3+1;
          while CnstArea112View[Idx+1] in ['0'..'9'] do begin
            inc(Idx);
          end;
          Idx2 := Idx-Idx3;
          move(CnstArea112View[Idx3+1], Temp4.f, Idx-Idx3);           { Copy the data to the destination. }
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
        Idx2 := 1092 div (ord(EmulArea60) div 4) div Total;
        if Idx2=0 then begin
          Idx2 := 1;
        end;
        while CnstArea112View[Idx3+1]='.' do begin
          Idx2 := 15*Idx2 div 10;
          inc(Idx3);
        end;
        if StarArea2 and 2=2 then begin
          case EmulArea62 of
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
        EmulArea59 := CnstArea112View[Idx3+1];
        if EmulArea59>#6 then begin
          EmulArea59 := chr(6);
        end;
        inc(Idx3);
      end;
      #76: begin
        EmulArea61 := CnstArea112View[Idx3+1];
        if EmulArea61>'@' then begin
          EmulArea61 := chr(64);
        end;
        if EmulArea61=#0 then begin
          EmulArea61 := chr(1);
        end;
        inc(Idx3);
      end;
      #80: begin
        Idx := ord(CnstArea112View[Idx3+1]);
        if Idx>64 then begin
          Idx := 64;
        end;
        SetSoundQ3(14, 0, 364 div (ord(EmulArea60) div 4) div ord(EmulArea61)*Idx);
        inc(Idx3);
      end;
      #84: begin
        EmulArea60 := CnstArea112View[Idx3+1];
        if EmulArea60<' ' then begin
          EmulArea60 := chr(32);
        end;
        inc(Idx3);
      end;
      #62: begin
        if EmulArea59<#6 then begin
          inc(EmulArea59);
        end;
      end;
      #60: begin
        if EmulArea59>#0 then begin
          dec(EmulArea59);
        end;
      end;
      #59, #48..#57: begin
        if CnstArea112View[Idx3+1] in ['0'..'9', ';'] then begin
          Value2 := 0;
          Total := 0;
          Total2 := 0;
          Total3 := 0;
          Total4 := 0;
          if CnstArea112View[Idx3]=';' then begin
            inc(Idx3);
          end else begin
            while (CnstArea112View[Idx3]<>';') and (EmulArea63>Idx3) do begin
              Value2 := ord(CnstArea112View[Idx3])-48+Value2*10;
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
          while (CnstArea112View[Idx3]<>';') and (EmulArea63>Idx3) do begin
            Total := ord(CnstArea112View[Idx3])-48+Total*10;
            inc(Idx3);
          end;
          if Total<0 then begin
            Total := 0;
          end;
          if Total>10000 then begin
            Total := 10000;
          end;
          inc(Idx3);
          while (CnstArea112View[Idx3]<>';') and (EmulArea63>Idx3) do begin
            Total2 := ord(CnstArea112View[Idx3])-48+Total2*10;
            inc(Idx3);
          end;
          if Total2<0 then begin
            Total2 := 0;
          end;
          if Total2>10000 then begin
            Total2 := 10000;
          end;
          inc(Idx3);
          while (CnstArea112View[Idx3]<>';') and (EmulArea63>Idx3) do begin
            Total3 := ord(CnstArea112View[Idx3])-48+Total3*10;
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
          if CnstArea112View[Idx3]='-' then begin
            Temp := -1;
            inc(Idx3);
          end;
          while (CnstArea112View[Idx3]<>' ') and (EmulArea63>Idx3) do begin
            Total4 := ord(CnstArea112View[Idx3])-48+Total4*10;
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


{ Update EmulArea58, CnstArea112View and call TermEmulCopyData. }
procedure TermEmulUpperChar(Arg10: char);

begin
  if not (Arg10 in [#10, #13..#14, #27]) and (EmulArea63<180) then begin
    if (Arg10 in ['0'..'9']) and not (CnstArea112View[EmulArea63-1] in [#32, '#', '+', '-', '0'..'9', ';', 'A'..'G'])
  then begin
      EmulArea58 := 1;
      CnstArea112View[EmulArea63] := char(ord(CnstArea112View[EmulArea63])*10+(ord(Arg10)-48));
    end else begin
      if EmulArea58<>0 then begin
        EmulArea58 := 0;
        inc(EmulArea63);
      end;
      CnstArea112View[EmulArea63] := upcase(Arg10);                   { Convert the character to upper case. }
      inc(EmulArea63);
    end;
  end else begin
    TermEmulCopyData;
  end;
end;


{ Dispatch on EmulArea36 and call SetTermEmul13, SetTermEmul15. }
procedure DispatchTermEmul2(Arg10: byte);

begin
  case EmulArea36 of
    89: begin
      CnstArea112View[EmulArea63] := char(Arg10-31);
      if EmulArea63>=2 then begin
        SetTermEmul13(ord(EmulArea29), char(EmulArea28), EmulArea37);
        if (EmulArea26<>0) and (EmulArea10<>0) then begin
          EmulArea67 := longint(@DispatchTermEmul5);
        end else begin
          EmulArea67 := longint(@TermEmulUpdateTermEmul42);
        end;
        EmulArea63 := 1;
      end else begin
        inc(EmulArea63);
      end;
    end;
    32: begin
      case Arg10 of
        70: begin
          EmulArea56 := 0;
        end;
        71: begin
          EmulArea56 := 1;
        end;
        64: begin
          SetTermEmul15(3, 1, EmulArea54, EmulArea47, ord(EmulArea48), EmulArea28);
        end;
        65: begin
          SetTermEmul15(4, 1, EmulArea54, EmulArea47, ord(EmulArea48), EmulArea28);
        end;
      end;
    end;
    35: begin
      if Arg10=56 then begin
        RunTermEmul8(ord(EmulArea45), 69, EmulArea37);
      end;
    end;
  end;
end;


{ Dispatch on Arg10 and call SetTermEmul13, RunTermEmul8. }
procedure TermEmulFormatNumber(Arg10: byte);
var
  Idx4: TByteArray6;
  Letter2: char;  { letter2 }
  Idx5: integer absolute Idx4;
  Value5: TStr2 absolute Idx4;
  Temp5: TFields23 absolute Idx4;

begin
  if (EmulArea26<>0) and (EmulArea10<>0) then begin
    EmulArea67 := longint(@DispatchTermEmul5);
  end else begin
    EmulArea67 := longint(@TermEmulUpdateTermEmul42);
  end;
  case Arg10 of
    109: begin
      Letter2 := EmulArea45;
      for Idx5 := 1 to EmulArea63 do begin
        case CnstArea112View[Idx5] of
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
            case CnstArea112View[Idx5] of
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
            case CnstArea112View[Idx5] of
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
      EmulArea45 := Letter2;
    end;
    67: begin
      if EmulArea28=0 then begin
        EmulArea28 := 1;
      end;
      SetTermEmul13(EmulArea41+EmulArea28, EmulArea42, EmulArea37);
    end;
    68: begin
      if EmulArea28=0 then begin
        EmulArea28 := 1;
      end;
      if EmulArea41<=EmulArea28 then begin
        EmulArea41 := 1;
        SetTermEmul13(EmulArea41, EmulArea42, EmulArea37);
      end else begin
        SetTermEmul13(EmulArea41-EmulArea28, EmulArea42, EmulArea37);
      end;
    end;
    65: begin
      if EmulArea28=0 then begin
        EmulArea28 := 1;
      end;
      SetTermEmul13(EmulArea41, char(ord(EmulArea42)-EmulArea28), EmulArea37);
    end;
    66: begin
      if EmulArea28=0 then begin
        EmulArea28 := 1;
      end;
      SetTermEmul13(EmulArea41, char(ord(EmulArea42)+EmulArea28), EmulArea37);
    end;
    72, 102: begin
      if EmulArea28=0 then begin
        EmulArea28 := 1;
      end;
      if EmulArea29=#0 then begin
        EmulArea29 := chr(1);
      end;
      SetTermEmul13(ord(EmulArea29), char(EmulArea28), EmulArea37);
    end;
    74: begin
      if (KeysArea3<>0) and (EmulArea63=1) then begin
        EmulArea28 := 2;
      end;
      case EmulArea28 of
        2: begin
          RunTermEmul8(ord(EmulArea45), 32, EmulArea37);
          if KeysArea3<>0 then begin
            SetTermEmul13(1, char(1), EmulArea37);
          end;
        end;
        0: begin
          if EmulArea42<EmulArea48 then begin
            SetTermEmul14(1, ord(succ(EmulArea42)), EmulArea47, ord(EmulArea48), ord(EmulArea45), 0);
          end;
          SetTermEmul14(EmulArea41, ord(EmulArea42), EmulArea47, ord(EmulArea42), ord(EmulArea45), 0);
        end;
        1: begin
          if EmulArea42>#1 then begin
            SetTermEmul14(1, 1, EmulArea47, ord(pred(EmulArea42)), ord(EmulArea45), 0);
          end;
          SetTermEmul14(1, ord(EmulArea42), EmulArea41, ord(EmulArea42), ord(EmulArea45), 0);
        end;
      end;
    end;
    75: begin
      case EmulArea28 of
        0: begin
          SetTermEmul14(EmulArea41, ord(EmulArea42), EmulArea47, ord(EmulArea42), ord(EmulArea45), 0);
        end;
        1: begin
          SetTermEmul14(1, ord(EmulArea42), EmulArea41, ord(EmulArea42), ord(EmulArea45), 0);
        end;
        2: begin
          SetTermEmul14(1, ord(EmulArea42), EmulArea47, ord(EmulArea42), ord(EmulArea45), 0);
        end;
      end;
    end;
    76: begin
      if EmulArea28=0 then begin
        EmulArea28 := 1;
      end;
      SetTermEmul15(2, 1, ord(EmulArea42), EmulArea47, ord(EmulArea48), EmulArea28);
    end;
    77: begin
      if EmulArea28=0 then begin
        EmulArea28 := 1;
      end;
      SetTermEmul15(1, 1, ord(EmulArea42), EmulArea47, ord(EmulArea48), EmulArea28);
    end;
    80: begin
      if (EmulArea4<>0) and (EmulArea63=2) then begin
        EmulArea5 := EmulArea29;
      end else begin
        if EmulArea28=0 then begin
          EmulArea28 := 1;
        end;
        SetTermEmul15(3, EmulArea41, ord(EmulArea42), EmulArea47, ord(EmulArea42), EmulArea28);
      end;
    end;
    64: begin
      if EmulArea28=0 then begin
        EmulArea28 := 1;
      end;
      SetTermEmul15(4, EmulArea41, ord(EmulArea42), EmulArea47, ord(EmulArea42), EmulArea28);
    end;
    115: begin
      EmulArea64 := EmulArea41;
      EmulArea65 := EmulArea42;
    end;
    117: begin
      SetTermEmul13(EmulArea64, EmulArea65, EmulArea37);
    end;
    110: begin
      case EmulArea28 of
        5: begin
          EmulArea68(#27'[0n');
        end;
        6: begin
          str(word(EmulArea41), Value5);                              { Convert the number to text. }
          str(word(ord(EmulArea42)), Temp5.f);
          if EmulArea28=6 then begin
            EmulArea68(#27'['+Value5+';'+Temp5.f+'R');
          end;
        end;
      end;
    end;
    114: begin
      if EmulArea63=1 then begin
        EmulArea38 := 1;
        EmulArea40 := EmulArea21;
      end else begin
        EmulArea54 := EmulArea28;
        if EmulArea63>1 then begin
          EmulArea40 := EmulArea29;
          EmulArea55 := EmulArea29;
        end;
      end;
      EmulArea48 := EmulArea55;
    end;
    103: begin
      case EmulArea28 of
        0: begin
          TabStops := TabStops-[EmulArea41];
        end;
        3: begin
          TabStops := [];
        end;
      end;
    end;
    99: begin
      if EmulArea4<>0 then begin
        EmulArea68(#27'[?128;1;2c');
      end else begin
        EmulArea68(#27'[?6c');
      end;
    end;
    108, 104: begin
      if EmulArea17<>0 then begin
        if EmulArea28 in [255] then begin
          if Arg10=104 then begin
            EmulArea4 := 1;
          end else if Arg10=108 then begin
            EmulArea4 := 0;
          end;
        end;
        EmulArea17 := 0;
      end else if EmulArea16=0 then begin
        case EmulArea28 of
          4: begin
            EmulArea51 := Arg10=104;
          end;
          20: begin
            DgroArea160 := Arg10=104;
          end;
        end;
      end else begin
        case EmulArea28 of
          2: begin
            EmulArea23 := Arg10=108;
          end;
          5: begin
            EmulArea57 := Arg10=104;
          end;
          6: begin
            EmulArea15 := Arg10=104;
            EmulArea48 := char(ord(EmulArea55)-EmulArea54+1);
          end;
          7: begin
            if Arg10=104 then begin
              EmulArea43 := 0;
            end else begin
              EmulArea43 := 3;
            end;
          end;
          25: begin
            if Arg10=104 then begin
              EmulArea76(4);
            end else begin
              EmulArea76(12);
            end;
          end;
        end;
        EmulArea16 := 0;
      end;
    end;
  end;
end;


{ Fill the buffer at EmulArea28. }
procedure TermEmulClearBuffer4;

begin
  EmulArea13 := 0;
  EmulArea54 := 1;
  EmulArea55 := EmulArea21;
  EmulArea48 := EmulArea55;
  fillchar(EmulArea28, 180, 0);                                       { Initialise the work area. }
  EmulArea64 := 1;
  EmulArea65 := chr(1);
  EmulArea66 := chr(7);
  EmulArea63 := 1;
  EmulArea57 := false;
  EmulArea56 := 0;
  EmulArea60 := chr(120);
  EmulArea59 := chr(4);
  EmulArea61 := chr(4);
  EmulArea58 := 0;
  EmulArea62 := 1;
end;


{ Compute the result using ofs. }
function GetTermEmul: boolean;

begin
  GetTermEmul := (ofs(DispatchTermEmul5)<>EmulArea67Word) and (ofs(TermEmulUpdateTermEmul42)<>EmulArea67Word) or (
  EmulArea7>0);
end;


{ Call SetTermEmul13. }
procedure RunTermEmul11(Arg9: byte; Arg10: byte);

begin
  SetTermEmul13(Arg9, char(Arg10), EmulArea37);
end;


{ Update Letter, FieldValue21, FieldValue22. }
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
  EmulArea22 := ArgView4;
  EmulArea21 := ArgView5;
end;


{ Update EmulArea22, EmulArea21, Letter and call TermEmulClearBuffer4. }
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
  EmulArea22 := ArgView4;
  EmulArea21 := ArgView5;
  TermEmulClearBuffer4;
  for Letter := 0 to 255 do begin
    SetTermEmul(ArgView6, PItems(EmulArea2)^[Letter].a);
  end;
  SetTermEmul7(char(0), EmulArea37);
  SetTermEmul12(ord(Value6), Value2);
  EmulArea6 := chr(0);
  EmulArea7 := 0;
  EmulArea8 := 1;
  EmulArea9 := 0;
  EmulArea10 := 1;
  EmulArea11 := 0;
  EmulArea67 := longint(@DispatchTermEmul5);
  DialArea := true;
  EmulArea26 := 0;
  EmulArea25 := 1;
  AvtReply := 49;
  EmulArea56 := 0;
  EmulArea23 := false;
  EmulArea24 := 0;
  EmulArea20 := 3;
end;


{ Dispatch on Arg10 and call ProcessTermEmul2, SetTermEmul9. }
procedure DispatchTermEmul3(Arg10: byte);

begin
  EmulArea15 := true;
  ProcessTermEmul2(ord(EmulArea22), ord(EmulArea21));
  case Arg10 of
    0: begin
      EmulArea11 := 1;
      EmulArea8 := 0;
      EmulArea67 := longint(@DispatchTermEmul4);
    end;
    1: begin
      SetTermEmul9;
    end;
    2: begin
      SetTermEmul10(1);
    end;
    4: begin
      SetTermEmul9;
      EmulArea43 := 3;
      EmulArea23 := true;
      EmulArea24 := 1;
      EmulArea25 := 0;
      DialArea := false;
    end;
  end;
  EmulArea20 := Arg10;
end;


{ Dispatch on Arg10 and call SetTermEmul13, SetTermEmul5. }
procedure DispatchTermEmul4(Arg10: byte);
var
  Letter: word;  { letter }

begin
  if EmulArea78(Arg10)<>0 then begin
    if Arg10 in [7..10, 13] then begin
      case Arg10 of
        13: begin
          if EmulArea43=2 then begin
            EmulArea43 := 0;
            EmulArea49 := true;
            EmulArea52 := false;
          end;
          if EmulArea49 then begin
            if EmulArea52 then begin
              SetTermEmul13(0, char(1), EmulArea37);
            end else begin
              SetTermEmul13(1, char(0), EmulArea37);
            end;
          end else if EmulArea52 then begin
            SetTermEmul13(0, char(255), EmulArea37);
          end else begin
            SetTermEmul13(255, char(0), EmulArea37);
          end;
          if EmulArea43=1 then begin
            EmulArea49 := not EmulArea49;
          end;
        end;
        10: begin
          if EmulArea50<>0 then begin
            if EmulArea52 then begin
              if EmulArea41=EmulArea47 then begin
                SetTermEmul5(3, 1, 1, EmulArea47, ord(EmulArea48), 1, EmulArea37);
              end;
              SetTermEmul4(1, 0, EmulArea37);
            end else begin
              if EmulArea42=EmulArea48 then begin
                SetTermEmul5(1, 1, 1, EmulArea47, ord(EmulArea48), 1, EmulArea37);
              end;
              SetTermEmul4(0, 1, EmulArea37);
            end;
          end else if EmulArea52 then begin
            if EmulArea41=1 then begin
              SetTermEmul5(4, 1, 1, EmulArea47, ord(EmulArea48), 1, EmulArea37);
            end;
            SetTermEmul4(-1, 0, EmulArea37);
          end else begin
            if EmulArea42=#1 then begin
              SetTermEmul5(2, 1, 1, EmulArea47, ord(EmulArea48), 1, EmulArea37);
            end;
            SetTermEmul4(0, -1, EmulArea37);
          end;
        end;
        8: begin
          if EmulArea53=0 then begin
            if EmulArea49 then begin
              if EmulArea52 then begin
                SetTermEmul4(0, -1, EmulArea37);
              end else begin
                SetTermEmul4(-1, 0, EmulArea37);
              end;
            end else if EmulArea52 then begin
              SetTermEmul4(0, 1, EmulArea37);
            end else begin
              SetTermEmul4(1, 0, EmulArea37);
            end;
            if EmulArea25<>0 then begin
              RunTermEmul9(EmulArea41, ord(EmulArea42), ord(EmulArea45), 32, EmulArea37);
            end;
          end else if EmulArea49 then begin
            if EmulArea52 then begin
              SetTermEmul5(1, EmulArea41, ord(EmulArea42), EmulArea41, ord(EmulArea48), 1, EmulArea37);
            end else begin
              SetTermEmul5(3, EmulArea41, ord(EmulArea42), EmulArea47, ord(EmulArea42), 1, EmulArea37);
            end;
          end else if EmulArea52 then begin
            SetTermEmul5(2, EmulArea41, 1, EmulArea41, ord(EmulArea42), 1, EmulArea37);
          end else begin
            SetTermEmul5(4, 1, ord(EmulArea42), EmulArea41, ord(EmulArea42), 1, EmulArea37);
          end;
        end;
        9: begin
          if EmulArea49 then begin
            if EmulArea52 then begin
              SetTermEmul4(0, 8, EmulArea37);
            end else begin
              SetTermEmul4(8, 0, EmulArea37);
            end;
          end else if EmulArea52 then begin
            SetTermEmul4(0, -8, EmulArea37);
          end else begin
            SetTermEmul4(-8, 0, EmulArea37);
          end;
        end;
        7: begin
          if StarArea2 and 1=1 then begin
            RunSoundQ5;
          end;
        end;
      end;
    end else if (Arg10<>0) or (EmulArea24=0) then begin
      if EmulArea51 then begin
        if EmulArea49 then begin
          if EmulArea52 then begin
            if pred(EmulArea48)>EmulArea42 then begin
              SetTermEmul5(2, EmulArea41, ord(EmulArea42), EmulArea41, ord(EmulArea48), 1, EmulArea37);
            end else if pred(EmulArea47)>EmulArea41 then begin
              SetTermEmul5(4, EmulArea41, ord(EmulArea42), EmulArea47, ord(EmulArea42), 1, EmulArea37);
            end;
          end;
        end else if EmulArea52 then begin
          if EmulArea42>#1 then begin
            SetTermEmul5(1, EmulArea41, 1, EmulArea41, ord(EmulArea42), 1, EmulArea37);
          end else if EmulArea41>1 then begin
            SetTermEmul5(3, 1, ord(EmulArea42), EmulArea41, ord(EmulArea42), 1, EmulArea37);
          end;
        end;
      end;
      if (EmulArea13<>0) and ((Arg10>94) and (Arg10<128)) then begin
        Arg10 := VtGraphicsView[Arg10-94];
      end;
      RunTermEmul9(EmulArea41, ord(EmulArea42), ord(EmulArea45), Arg10, EmulArea37);
      if EmulArea53=0 then begin
        if EmulArea49 then begin
          if EmulArea52 then begin
            if EmulArea42<EmulArea48 then begin
              SetTermEmul4(0, 1, EmulArea37);
            end else begin
              if EmulArea50<>0 then begin
                Letter := 1;
              end else begin
                Letter := 65535;
              end;
              if EmulArea43<=1 then begin
                if (EmulArea50<>0) and (EmulArea41=EmulArea47) then begin
                  SetTermEmul5(3, 1, 1, EmulArea47, ord(EmulArea48), 1, EmulArea37);
                end else if (EmulArea50=0) and (EmulArea41=1) then begin
                  SetTermEmul5(4, 1, 1, EmulArea47, ord(EmulArea48), 1, EmulArea37);
                end;
              end;
              case EmulArea43 of
                0: begin
                  SetTermEmul4(Letter, -255, EmulArea37);
                end;
                1: begin
                  SetTermEmul4(Letter, 255, EmulArea37);
                  EmulArea49 := false;
                end;
                2: begin
                  SetTermEmul4(-1, 255, EmulArea37);
                  EmulArea49 := false;
                  EmulArea52 := false;
                end;
              end;
            end;
          end else if EmulArea41<EmulArea47 then begin
            SetTermEmul4(1, 0, EmulArea37);
          end else begin
            if EmulArea50<>0 then begin
              Letter := 1;
            end else begin
              Letter := 65535;
            end;
            if EmulArea43<=1 then begin
              if (EmulArea50<>0) and (EmulArea42=EmulArea48) then begin
                SetTermEmul5(1, 1, 1, EmulArea47, ord(EmulArea48), 1, EmulArea37);
              end else if (EmulArea50=0) and (EmulArea42=#1) then begin
                SetTermEmul5(2, 1, 1, EmulArea47, ord(EmulArea48), 1, EmulArea37);
              end;
            end;
            case EmulArea43 of
              0: begin
                SetTermEmul4(-255, Letter, EmulArea37);
              end;
              1: begin
                SetTermEmul4(255, Letter, EmulArea37);
                EmulArea49 := false;
              end;
              2: begin
                SetTermEmul4(255, 1, EmulArea37);
                EmulArea49 := true;
                EmulArea52 := true;
              end;
            end;
          end;
        end else if EmulArea52 then begin
          if EmulArea42>#1 then begin
            SetTermEmul4(0, -1, EmulArea37);
          end else begin
            if EmulArea50<>0 then begin
              Letter := 1;
            end else begin
              Letter := 65535;
            end;
            if EmulArea43<=1 then begin
              if (EmulArea50<>0) and (EmulArea41=EmulArea47) then begin
                SetTermEmul5(3, 1, 1, EmulArea47, ord(EmulArea48), 1, EmulArea37);
              end else if (EmulArea50=0) and (EmulArea41=1) then begin
                SetTermEmul5(4, 1, 1, EmulArea47, ord(EmulArea48), 1, EmulArea37);
              end;
            end;
            case EmulArea43 of
              0: begin
                SetTermEmul4(Letter, 255, EmulArea37);
              end;
              1: begin
                SetTermEmul4(Letter, -255, EmulArea37);
                EmulArea49 := true;
              end;
              2: begin
                SetTermEmul4(1, -255, EmulArea37);
                EmulArea49 := true;
                EmulArea52 := false;
              end;
            end;
          end;
        end else if EmulArea41>1 then begin
          SetTermEmul4(-1, 0, EmulArea37);
        end else begin
          if EmulArea50<>0 then begin
            Letter := 1;
          end else begin
            Letter := 65535;
          end;
          if EmulArea43<=1 then begin
            if (EmulArea50<>0) and (EmulArea42=EmulArea48) then begin
              SetTermEmul5(1, 1, 1, EmulArea47, ord(EmulArea48), 1, EmulArea37);
            end else if (EmulArea50=0) and (EmulArea42=#1) then begin
              SetTermEmul5(2, 1, 1, EmulArea47, ord(EmulArea48), 1, EmulArea37);
            end;
          end;
          case EmulArea43 of
            0: begin
              SetTermEmul4(255, Letter, EmulArea37);
            end;
            1: begin
              SetTermEmul4(-255, Letter, EmulArea37);
              EmulArea49 := true;
            end;
            2: begin
              SetTermEmul4(-255, -1, EmulArea37);
              EmulArea49 := false;
              EmulArea52 := true;
            end;
          end;
        end;
      end;
    end;
  end;
end;


{ Dispatch on EmulArea43 and call EmulArea68, EmulArea68View. }
procedure RunTermEmul12(Arg10: byte);

  { Dispatch on EmulArea43 and call EmulArea68, EmulArea68View. }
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
      EmulArea68(#22#1+GetTermEmul2(EmulArea45));
    end;
    8: begin
      EmulArea68(#22+GetTermEmul2(char(8))+GetTermEmul2(EmulArea42)+GetTermEmul2(char(EmulArea41)));
    end;
    17: begin
      EmulArea68View(AvtPrefix);
    end;
    22: begin
      EmulArea68(#22#22+GetTermEmul2(EmulArea3)+GetTermEmul2(EmulArea46)+GetTermEmul2(char(EmulArea38))+GetTermEmul2(char(
  EmulArea37))+GetTermEmul2(
    EmulArea40)+GetTermEmul2(char(EmulArea39)));
    end;
    23: begin
      EmulArea68(#22#23+GetTermEmul2(EmulArea3));
    end;
    28, 29: begin
      if EmulArea10<>0 then begin
        EmulArea68(#22+GetTermEmul2(char(29)));
      end else begin
        EmulArea68(#22+GetTermEmul2(char(28)));
      end;
    end;
    30, 31: begin
      if EmulArea52 then begin
        EmulArea68(#22+GetTermEmul2(char(30)));
      end else begin
        EmulArea68(#22+GetTermEmul2(char(31)));
      end;
    end;
    34, 36, 35: begin
      case EmulArea43 of
        0: begin
          EmulArea68(#22'$');
        end;
        3: begin
          EmulArea68(#22'"');
        end;
        2: begin
          EmulArea68(#22+GetTermEmul2(char(15)));
        end;
        1: begin
          EmulArea68(#22'#');
        end;
      end;
    end;
    37, 38: begin
      if EmulArea50<>0 then begin
        EmulArea68(#22'&');
      end else begin
        EmulArea68(#22'%');
      end;
    end;
    40, 41: begin
      if EmulArea49 then begin
        EmulArea68(#22'(');
      end else begin
        EmulArea68(#22')');
      end;
    end;
    58: begin
      EmulArea68(#22':0');
    end;
    61: begin
      if EmulArea8<>0 then begin
        EmulArea68(#22'=C');
      end else begin
        EmulArea68(#22'=R');
      end;
    end;
  end;
end;


{ Dispatch on Arg10 and call RunTermEmul10, DispatchTermEmul4. }
procedure DispatchTermEmul5(Arg10: byte);

begin
  if Arg10>27 then begin
    if EmulArea23 and ((EmulArea56<>0) and ((EmulArea26<>0) and ((Arg10>=128) and ((Arg10<=159) and (longint(
  @DispatchTermEmul5)=EmulArea67)))))
    then begin
      RunTermEmul10(Arg10-64);
    end else begin
      DispatchTermEmul4(Arg10);
    end;
  end else begin
    case Arg10 of
      22: begin
        EmulArea67 := longint(@DispatchTermEmul6);
      end;
      12: begin
        RunTermEmul8(ord(EmulArea46), 32, EmulArea37);
        EmulArea45 := EmulArea46;
        SetTermEmul13(1, char(1), EmulArea37);
        EmulArea51 := false;
        exit;
      end;
      25: begin
        EmulArea67 := longint(@TermEmulAllocBuffer);
        EmulArea6 := chr(2);
      end;
      27: begin
        if (EmulArea26<>0) and (EmulArea7=0) then begin
          EmulArea67 := longint(@RunTermEmul10);
        end else begin
          EmulArea67 := longint(@RunTermEmul13);
        end;
      end;
    else
      DispatchTermEmul4(Arg10);
      exit;
    end;
    EmulArea28 := Arg10;
  end;
end;


{ Dispatch on Arg10 and call SetTermEmul4, RunTermEmul3. }
procedure DispatchTermEmul6(Arg10: char);

begin
  EmulArea67 := longint(@DispatchTermEmul5);
  EmulArea29 := Arg10;
  if not (Arg10 in [#22..#23, #25]) then begin
    EmulArea51 := false;
  end;
  case Arg10 of
    #1: begin
      EmulArea6 := chr(1);
      EmulArea67 := longint(@TermEmulAllocBuffer);
    end;
    #8: begin
      EmulArea6 := chr(2);
      EmulArea67 := longint(@TermEmulAllocBuffer);
    end;
    #2: begin
      EmulArea45 := char(ord(EmulArea45) or 128);
    end;
    #5: begin
      SetTermEmul4(-1, 0, EmulArea37);
    end;
    #6: begin
      SetTermEmul4(1, 0, EmulArea37);
    end;
    #3: begin
      SetTermEmul4(0, -1, EmulArea37);
    end;
    #4: begin
      SetTermEmul4(0, 1, EmulArea37);
    end;
    #10, #11: begin
      EmulArea6 := chr(5);
      EmulArea67 := longint(@TermEmulAllocBuffer);
      if Arg10=#10 then begin
        EmulArea34 := 1;
      end else begin
        EmulArea34 := 2;
      end;
    end;
    #12, #19: begin
      EmulArea6 := chr(3);
      EmulArea67 := longint(@TermEmulAllocBuffer);
    end;
    #9: begin
      EmulArea51 := true;
    end;
    #13: begin
      EmulArea6 := chr(4);
      EmulArea67 := longint(@TermEmulAllocBuffer);
    end;
    #7: begin
      RunTermEmul3(EmulArea37);
    end;
    #14: begin
      RunTermEmul4(EmulArea37);
    end;
    #22: begin
      EmulArea6 := chr(6);
      EmulArea67 := longint(@TermEmulAllocBuffer);
    end;
    #23: begin
      EmulArea6 := chr(1);
      EmulArea67 := longint(@TermEmulAllocBuffer);
    end;
    #45: begin
      RunTermEmul5(EmulArea37);
    end;
    #43: begin
      RunTermEmul6(EmulArea37);
    end;
    #46: begin
      EmulArea52 := not EmulArea52;
      RunTermEmul5(EmulArea37);
      EmulArea52 := not EmulArea52;
    end;
    #44: begin
      EmulArea52 := not EmulArea52;
      RunTermEmul6(EmulArea37);
      EmulArea52 := not EmulArea52;
    end;
    #62, #60: begin
      EmulArea6 := chr(5);
      EmulArea67 := longint(@TermEmulAllocBuffer);
      if Arg10='<' then begin
        EmulArea34 := 3;
      end else begin
        EmulArea34 := 4;
      end;
    end;
    #18: begin
      EmulArea6 := chr(0);
      if EmulArea20<>2 then begin
        ProcessTermEmul2(ord(EmulArea22), ord(EmulArea21));
      end;
    end;
    #34: begin
      EmulArea43 := 3;
    end;
    #35: begin
      EmulArea43 := 1;
    end;
    #36: begin
      EmulArea43 := 0;
    end;
    #37: begin
      EmulArea50 := 0;
    end;
    #38: begin
      EmulArea50 := 1;
    end;
    #40: begin
      EmulArea49 := true;
    end;
    #41: begin
      EmulArea49 := false;
    end;
    #30: begin
      EmulArea52 := true;
    end;
    #31: begin
      EmulArea52 := false;
    end;
    #15: begin
      EmulArea43 := 2;
    end;
    #17, #20: begin
      EmulArea6 := chr(1);
      EmulArea67 := longint(@TermEmulAllocBuffer);
    end;
    #33: begin
      EmulArea6 := chr(4);
      EmulArea67 := longint(@TermEmulAllocBuffer);
    end;
    #63, #21: begin
      EmulArea6 := chr(2);
      EmulArea67 := longint(@TermEmulAllocBuffer);
    end;
    #48, #49, #58, #61, #47, #42, #39: begin
      EmulArea6 := chr(1);
      EmulArea67 := longint(@TermEmulAllocBuffer);
    end;
    #25: begin
      EmulArea6 := chr(255);
      EmulArea67 := longint(@TermEmulAllocBuffer);
    end;
    #24: begin
      EmulArea77;
    end;
    #28: begin
      EmulArea10 := 0;
      EmulArea28 := 0;
      EmulArea67 := longint(@TermEmulUpdateTermEmul42);
    end;
  end;
end;


{ Write "PAVT120: GetMem Failure.". }
procedure TermEmulAllocBuffer(Arg10: char);
var
  Value: char;
  Letter: char;  { letter }
  Value2: integer;
  Idx4: integer;
  Value7: byte absolute Value2;
  Value5: byte absolute Idx4;

begin
  if EmulArea28=22 then begin
    case EmulArea29 of
      #1: begin
        EmulArea45 := char(ord(Arg10) and 127);
        EmulArea6 := chr(0);
      end;
      #8: begin
        if EmulArea6=#1 then begin
          SetTermEmul13(ord(Arg10), EmulArea30, EmulArea37);
        end else begin
          CnstArea112View[5-ord(EmulArea6)] := Arg10;
        end;
        dec(EmulArea6);
      end;
      #10, #11, #60, #62: begin
        if EmulArea6>#1 then begin
          CnstArea112View[8-ord(EmulArea6)] := Arg10;
          dec(EmulArea6);
        end else begin
          SetTermEmul5(EmulArea34, EmulArea32, EmulArea31, ord(Arg10), EmulArea33, ord(EmulArea30), EmulArea37);
          EmulArea6 := chr(0);
        end;
      end;
      #12: begin
        if EmulArea6>#1 then begin
          CnstArea112View[6-ord(EmulArea6)] := Arg10;
          dec(EmulArea6);
        end else begin
          SetTermEmul6(EmulArea41, ord(EmulArea42), EmulArea41+ord(Arg10)-1, ord(EmulArea42)+EmulArea31-1, ord(
  EmulArea30), 32, EmulArea37);
          EmulArea45 := EmulArea30;
          EmulArea6 := chr(0);
        end;
      end;
      #13: begin
        if EmulArea6>#1 then begin
          CnstArea112View[7-ord(EmulArea6)] := Arg10;
          dec(EmulArea6);
        end else begin
          SetTermEmul6(EmulArea41, ord(EmulArea42), EmulArea41+ord(Arg10)-1, ord(EmulArea42)+EmulArea32-1, ord(
  EmulArea30), EmulArea31, EmulArea37);
          EmulArea45 := EmulArea30;
          EmulArea6 := chr(0);
        end;
      end;
      #17: begin
        RunTermEmul12(ord(Arg10));
        EmulArea6 := chr(0);
      end;
      #19: begin
        if EmulArea6>#1 then begin
          CnstArea112View[6-ord(EmulArea6)] := Arg10;
          dec(EmulArea6);
        end else begin
          if StarArea2 and 2=2 then begin
            RunSoundQ(ord(EmulArea30), EmulArea31, ord(Arg10));
          end;
          EmulArea6 := chr(0);
        end;
      end;
      #20: begin
        RunTermEmul2(EmulArea41, ord(EmulArea42), EmulArea41, ord(EmulArea42), ord(Arg10), EmulArea37);
        EmulArea6 := chr(0);
      end;
      #21: begin
        if EmulArea6>#1 then begin
          CnstArea112View[5-ord(EmulArea6)] := Arg10;
          dec(EmulArea6);
        end else begin
          RunTermEmul(ord(Arg10), PItems(EmulArea2)^[ord(EmulArea30)].a);
          EmulArea6 := chr(0);
        end;
      end;
      #22: begin
        if EmulArea6>#1 then begin
          CnstArea112View[9-ord(EmulArea6)] := Arg10;
          dec(EmulArea6);
        end else begin
          if EmulArea30>#0 then begin
            with PView4(@PItems(EmulArea2)^[ord(EmulArea30)].a)^ do begin
              if EmulArea30=EmulArea3 then begin
                Value2 := EmulArea37+EmulArea41-1-EmulArea33;
                Idx4 := EmulArea38+ord(EmulArea42)-1-EmulArea32;
                if Value2<1 then begin
                  Value2 := 1;
                end;
                if Idx4<1 then begin
                  Idx4 := 1;
                end;
                if ord(Arg10)-EmulArea33<Value2 then begin
                  Value2 := ord(Arg10)-EmulArea33;
                end;
                if ord(Arg10)-EmulArea32<Idx4 then begin
                  Idx4 := ord(Arg10)-EmulArea32;
                end;
                SetTermEmul2(Value7, Value5, FieldValue23);
              end else begin
                SetTermEmul2(1, 1, FieldValue23);
              end;
              FieldValue23 := EmulArea33;
              FieldValue24 := EmulArea32;
              FieldCh3 := Arg10;
              FieldValue25 := EmulArea34;
              FieldValue26 := EmulArea31;
              FieldValue27 := FieldValue26;
            end;
            if EmulArea30=EmulArea3 then begin
              SetTermEmul7(EmulArea3, EmulArea37);
            end;
          end;
          EmulArea6 := chr(0);
        end;
      end;
      #23: begin
        SetTermEmul8(EmulArea37);
        SetTermEmul7(Arg10, EmulArea37);
        EmulArea6 := chr(0);
      end;
      #33: begin
        if EmulArea6>#1 then begin
          CnstArea112View[7-ord(EmulArea6)] := Arg10;
          dec(EmulArea6);
        end else begin
          EmulArea69View(ord(Arg10), EmulArea32, EmulArea31, ord(EmulArea30));
          EmulArea6 := chr(0);
        end;
      end;
      #39: begin
        case Arg10 of
          #1: begin
            EmulArea44 := 4;
          end;
          #2: begin
            EmulArea44 := 12;
          end;
          #3: begin
            EmulArea44 := 8;
          end;
        end;
        EmulArea6 := chr(0);
      end;
      #42: begin
        if Arg10=#0 then begin
          EmulArea75(36000);
        end else begin
          EmulArea75(ord(Arg10));
        end;
        EmulArea6 := chr(0);
      end;
      #47: begin
        case Arg10 of
          #91: begin
            EmulArea53 := 1;
          end;
          #93: begin
            EmulArea53 := 0;
          end;
        end;
        EmulArea6 := chr(0);
      end;
      #48: begin
        RunTermEmul7(ord(Arg10), EmulArea37);
        EmulArea6 := chr(0);
      end;
      #49: begin
        EmulArea49 := not EmulArea49;
        RunTermEmul7(ord(Arg10), EmulArea37);
        EmulArea49 := not EmulArea49;
        EmulArea6 := chr(0);
      end;
      #58: begin
        EmulArea68(#22':0');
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
          EmulArea30 := Arg10;
          dec(EmulArea6);
        end else begin
          EmulArea73(ord(Arg10), ord(EmulArea30), Value, Letter);
          EmulArea68(#22'!'+EmulArea30+Arg10+Value+Letter);
          EmulArea6 := chr(0);
        end;
      end;
      #25: begin
        EmulArea30 := Arg10;
        EmulArea6 := Arg10;
        inc(EmulArea7);
        if EmulArea7>6 then begin
          if EmulArea6>#0 then begin
            dec(EmulArea6);
            DispatchTermEmul8(ord(Arg10));
          end else begin
            EmulArea67 := longint(@DispatchTermEmul5);
          end;
        end else if Arg10>#0 then begin
          EmulArea67 := longint(@TermEmulFreeBuffer);
          EmulArea35 := Arg10;
          getmem(CnstArea113View[EmulArea7], ord(EmulArea35));        { Allocate the work area. }
          if CnstArea113View[EmulArea7]=nil then begin
            writeln(StdOutput, 'PAVT120: GetMem Failure.');
            EmulArea67 := longint(@DispatchTermEmul5);
            EmulArea6 := chr(0);
          end;
        end;
        exit;
      end;
    end;
  end else if EmulArea28=25 then begin
    if EmulArea6=#1 then begin
      for EmulArea30 := Arg10 downto chr(1) do begin
        DispatchTermEmul4(ord(EmulArea29));
      end;
    end else begin
      EmulArea29 := Arg10;
    end;
    dec(EmulArea6);
  end;
  if EmulArea6=#0 then begin
    EmulArea67 := longint(@DispatchTermEmul5);
  end;
end;


{ Update CnstArea113View, EmulArea67, Letter and call PItems2. }
procedure TermEmulFreeBuffer(Arg10: byte);
var
  Value: byte;
  Letter: char;  { letter }
  Value6: byte;
  Value2: byte;
  Value8: byte;

begin
  if EmulArea6>=#1 then begin
    dec(EmulArea6);
    PItems2(CnstArea113View[EmulArea7])^[ord(EmulArea30)-ord(EmulArea6)] := Arg10;
  end else begin
    EmulArea67 := longint(@DispatchTermEmul5);
    Letter := EmulArea30;
    Value := EmulArea7;
    Value8 := EmulArea8;
    EmulArea8 := 0;
    for Value2 := 1 to Arg10 do begin
      for Value6 := 1 to byte(Letter) do begin
        DispatchTermEmul8(PItems2(CnstArea113View[Value])^[Value6]);
      end;
    end;
    freemem(CnstArea113View[EmulArea7], ord(EmulArea35));             { Return the work area to the heap. }
    dec(EmulArea7);
    EmulArea67 := longint(@DispatchTermEmul5);
    EmulArea8 := Value8;
  end;
end;


{ Dispatch on EmulArea19 and call DispatchTermEmul7, RunTermEmul8. }
procedure RunTermEmul13(Arg10: char);

  { Dispatch on EmulArea19 and call DispatchTermEmul4, RunTermEmul8. }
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
  case EmulArea19 of
    #0: begin
      if Arg10<>'[' then begin
        EmulArea67 := longint(@DispatchTermEmul5);
        DispatchTermEmul7(Arg10);
        EmulArea19 := chr(0);
        exit;
      end;
    end;
    #91: begin
      if Arg10<>'2' then begin
        EmulArea67 := longint(@DispatchTermEmul5);
        DispatchTermEmul7('['+Arg10);
        EmulArea19 := chr(0);
        exit;
      end;
    end;
    #50: begin
      if Arg10<>'J' then begin
        DispatchTermEmul7('[2'+Arg10);
      end else begin
        RunTermEmul8(ord(EmulArea45), 32, EmulArea37);
      end;
      EmulArea67 := longint(@DispatchTermEmul5);
      EmulArea19 := chr(0);
      exit;
    end;
  end;
  EmulArea19 := Arg10;
end;


{ Dispatch on EmulArea6 and call EmulArea67View, RunTermEmul12. }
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
    EmulArea67View(Arg10);
  end else begin
    case EmulArea6 of
      #0: begin
        if Arg10<>22 then begin
          EmulArea67View(Arg10);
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
            EmulArea67 := longint(@DispatchTermEmul5);
          end;
        else
          EmulArea67View(22);
          EmulArea67View(Arg10);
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


{ Update EmulArea26, EmulArea10, EmulArea67. }
procedure SetTermEmul9;

begin
  EmulArea26 := 0;
  EmulArea10 := 0;
  EmulArea67 := longint(@TermEmulUpdateTermEmul42);
  EmulArea20 := 1;
end;


{ Update EmulArea8, EmulArea26, EmulArea25 and call SetTermEmul7. }
procedure SetTermEmul10(Arg10: byte);

begin
  EmulArea8 := 0;
  EmulArea26 := Arg10;
  EmulArea25 := 0;
  with PView5(EmulArea2)^ do begin
    FieldValue28 := 3;
    FieldValue29 := 3;
    FieldValue30 := 0;
  end;
  SetTermEmul7(char(0), EmulArea37);
  EmulArea20 := 2;
end;


{ Update FieldValue31, FieldValue32 and call SetTermEmul7. }
procedure SetTermEmul11(Arg10: byte);

begin
  with PView6(EmulArea2)^ do begin
    FieldValue31 := Arg10;
    FieldValue32 := Arg10;
  end;
  SetTermEmul7(char(0), EmulArea37);
end;


{ Update FieldValue33, FieldValue34 and call SetTermEmul7. }
procedure SetTermEmul12(Arg9: byte; Arg10: byte);

begin
  with PView7(EmulArea2)^ do begin
    FieldValue33 := Arg9;
    FieldValue34 := Arg10;
  end;
  SetTermEmul7(char(0), EmulArea37);
end;

end.
