{ DOS utilities. }
{$G+,A+}
unit DosUti26;
interface
uses TTypes, TermVars, Dos, TermCnst, ColoSele, DosUti28, DosUti27, TimeSlic, MousAsse, StriMess, StriHelp, OpCrt;
type
  TFields = record x: array[1..1] of Byte; v: Byte end;
  TItems = array[0..487] of TStr132;
  TItems2 = array[0..64999] of Byte;
  TItems3 = array[0..132] of Byte;
  TItems4 = array[1..488] of TItems3;
  PFields = ^TItems4;
  PByte = ^Byte;
  PFields2 = ^TStr132;
  PString = ^String;
  TItems5 = array[0..32499] of Word;
  TItem = record v: Byte; x: array[1..21] of Byte end;
  TItems6 = array[0..2953] of TItem;
  TItems7 = array[0..801] of TStr80;
var
  DosUArea33View: TStr132 absolute DosUArea33;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  DownArea4Value: Byte absolute DownArea4;
  MouseKeysValue: Byte absolute MouseKeys;
  DialArea2Value: Byte absolute DialArea2;
  KeyTAreaValue: Byte absolute KeyTArea;
  DosUArea16Flag: Boolean absolute DosUArea16;
  HostArea7Value: Byte absolute HostArea7;
  DosUArea33Text: String absolute DosUArea33;
  ModeArea40Value: Byte absolute ModeArea40;
  ConfigCharsView: TSet32 absolute ConfigChars;
  AllCharsView: TSet32 absolute AllChars;
  StriArea4Value: Byte absolute StriArea4;
  StriArea3Text: String absolute StriArea3;
  SetuArea2View: TStr20 absolute SetuArea2;
  ClosArea61Value: Byte absolute ClosArea61;
  LineAreaValue: Byte absolute LineArea;
  SetuArea12View: TCallBack71 absolute SetuArea12;
  ScrArea29View: TCallBack25 absolute ScrArea29;
  ClosArea61View: TStr40 absolute ClosArea61;
  SetuArea13View: TCallBack72 absolute SetuArea13;
  WritArea10Value: Byte absolute WritArea10;
  SetuArea13Ptr: Pointer absolute SetuArea13;
  DosUArea34Ptr: Pointer absolute DosUArea34;
  DosUArea33Value: Byte absolute DosUArea33;
  DialArea9View2: TItems absolute DialArea9;
  ModeArea39View: TItems5 absolute ModeArea39;
  DosUArea38View: TItems6 absolute DosUArea38;
  DosUArea37View: TItems6 absolute DosUArea37;
  DosUArea36View: TItems6 absolute DosUArea36;
  ModeArea16View: TItems2 absolute ModeArea16;
  ModeArea15View: TItems7 absolute ModeArea15;
  ModeArea26View: TItems2 absolute ModeArea26;
var
  Num: Word absolute $40: $17;
procedure UpdateDosUti26;
procedure DosUti26UpdateDosUti26;
function GetDosUti26(Arg: Word; Arg2: Word; Arg3: Word; Arg4: Word): Byte;
function DosUti26GetDosUti262: Byte;
function DosUti26GetDosUti263: Byte;
function DosUti26GetDosUti264: Byte;
function DosUti26GetDosUti265: Byte;
function DosUti26GetDosUti266: Byte;
function DosUti26GetDosUti267: Byte;
function DosUti26GetDosUti268: Byte;
function DosUti26GetDosUti269: Byte;
procedure DosUti26UpdateDosUti262(Arg4: Byte);
procedure DosUti26UpdateDosUti263(Arg4: Byte);
procedure DosUti26UpdateDosUti264(Arg4: Byte);
procedure DosUti26UpdateDosUti265(Arg4: String);
procedure DosUti26UpdateDosUti268;
function DosUti26GetDosUti2611(Arg5: Byte; Arg6: Byte; Arg7: Byte; Arg8: Byte; Arg9: Byte; var Arg2: OpenString; Arg4:
  TSet32): Word;
function DosUti26GetDosUti2612(Arg7: Byte; Arg8: Byte; Arg9: Byte; Arg10: Byte; Arg: Byte; Arg2: Byte; var Arg4): Word;
function DosUti26GetDosUti2613(Arg9: Byte; Arg10: Byte; Arg: Byte; Arg2: Byte; var Arg4): Word;
function DosUti26GetDosUti2614(Arg7: Byte; Arg8: Byte; Arg9: Byte; Arg10: Byte; Arg: Byte; Arg2: Word; var Arg4): Word;
function DosUti26GetDosUti2615(Arg7: Byte; Arg8: Byte; Arg9: Byte; Arg10: Byte; Arg: Byte; Arg2: Word; var Arg4): Word;
function DosUti26GetDosUti2616(Arg6: Byte; Arg7: Word; Arg8: Byte; Arg9: Byte; Arg10: Byte; Arg2: Longint; var Arg4):
  Word;
function DosUti26GetDosUti2617(Arg6: Byte; Arg7: Byte; Arg8: Byte; Arg9: Byte; Arg10: Byte; Arg2: Longint; var Arg4):
  Word;
function DosUti26GetDosUti2618(Arg9: Byte; Arg10: Byte; Arg: Byte; Arg2: Byte; var Arg4): Word;
procedure DosUti26UpdateDosUti2610;
function DosUti26GetDosUti2619(Arg4: Word): Word;
procedure DosUti26UpdateDosUti2611(Arg2: String; Arg4: String);
function DosUti26ClearDosUti26(Arg7: Byte; Arg8: Byte; var Arg10; Arg: Byte; Arg2: Byte; Arg3: Byte; Arg4: Byte): Word;
procedure DosUti26UpdateDosUti2612;
procedure LinkDosUti26;
implementation
{$F-} function DosUti26GetDosUti26: Byte; forward;
{$F-} procedure DosUti26ClearDosUti262; forward;

{$F+}
procedure UpdateDosUti26;
begin
  StartTone(1000);
  WaitMillis(100);
  StopTone;
end;

{$F+}
procedure DosUti26UpdateDosUti26;
begin
end;

{$F+}
function GetDosUti26(Arg: Word; Arg2: Word; Arg3: Word; Arg4: Word): Byte;
var
  Temp: TByteArray1;
begin
  GetDosUti26 := 0;
end;

{$F-}
function DosUti26GetDosUti26: Byte;
var
  Total: TByteArray21;
  Temp2: TFields absolute Total;
  Temp3: TByteArray20 absolute Total;
  Value: Byte absolute Total;
begin
  Temp2.v := 2;
  Intr(22, Registers(Temp3));                                         { Call the Keyboard BIOS. }
  DosUti26GetDosUti26 := Value;
end;

{$F+}
function DosUti26GetDosUti262: Byte;
var
  Temp: TByteArray1;
begin
  DosUti26GetDosUti262 := Ord(DosUti26GetDosUti26 and 8 = 8);
end;

{$F+}
function DosUti26GetDosUti263: Byte;
var
  Temp: TByteArray1;
begin
  DosUti26GetDosUti263 := Ord(DosUti26GetDosUti26 and 4 = 4);
end;

{$F+}
function DosUti26GetDosUti264: Byte;
var
  Temp: TByteArray1;
begin
  DosUti26GetDosUti264 := Ord(DosUti26GetDosUti26 and 2 = 2);
end;

{$F+}
function DosUti26GetDosUti265: Byte;
var
  Temp: TByteArray1;
begin
  DosUti26GetDosUti265 := Ord(DosUti26GetDosUti26 and 1 = 1);
end;

{$F+}
function DosUti26GetDosUti266: Byte;
var
  Temp: TByteArray1;
begin
  DosUti26GetDosUti266 := Ord((DosUti26GetDosUti26 and 2 = 2) or (DosUti26GetDosUti26 and 1 = 1));
end;

{$F+}
function DosUti26GetDosUti267: Byte;
var
  Value2: TByteArray3;
  Num2: Word absolute Value2;
begin
  Num2 := Swap(Num);
  DosUti26GetDosUti267 := Ord(Num2 and 16384 <> 0);
end;

{$F+}
function DosUti26GetDosUti268: Byte;
var
  Value2: TByteArray3;
  Num2: Word absolute Value2;
begin
  Num2 := Swap(Num);
  DosUti26GetDosUti268 := Ord(Num2 and 8192 <> 0);
end;

{$F+}
function DosUti26GetDosUti269: Byte;
var
  Value2: TByteArray3;
  Num2: Word absolute Value2;
begin
  Num2 := Swap(Num);
  DosUti26GetDosUti269 := Ord(Num2 and 4096 <> 0);
end;

{$F+}
procedure DosUti26UpdateDosUti262(Arg4: Byte);
begin
  if Arg4 <> 0 then
  begin
    Num := Num or 64;
  end
  else
  begin
    Num := Num and 191;
  end;
end;

{$F+}
procedure DosUti26UpdateDosUti263(Arg4: Byte);
begin
  if Arg4 <> 0 then
  begin
    Num := Num or 32;
  end
  else
  begin
    Num := Num and 223;
  end;
end;

{$F+}
procedure DosUti26UpdateDosUti264(Arg4: Byte);
begin
  if Arg4 <> 0 then
  begin
    Num := Num or 16;
  end
  else
  begin
    Num := Num and 239;
  end;
end;

{$F+}
procedure DosUti26UpdateDosUti265(Arg4: String);
var
  Value3: Byte;
  Temp4: TByteArray1;
begin
  for Value3 := 25 downto 2 do
  begin
    DialArea9View2[Value3] := DialArea9View2[Value3 - 1];
  end;
  DosUArea33View := Copy(Arg4, 1, 133);                               { Extract the required part of the string. }
end;

{$F+}
procedure DosUti26UpdateDosUti268;
var
  Value4: Byte;
  Temp: Byte;
  Value5: Byte;
  Value2: Byte;
  Value6: Pointer;
  Value7: Byte;
  Temp5: TByteArray3;
  Value8: Byte;
  Value9: Byte;
  Value10: Byte;
  Dispatch3: Byte;
  Value11: Byte;
  vCb: Byte absolute Temp5;
  {$F-}
  procedure DosUti26UpdateDosUti266;
  var
    Value12: Byte;
    Value13: Byte;
  begin
    ColoSeleUpdateColoSele34(DosUArea11, DosUArea12);
    for Value12 := 1 to DosUArea13 do
    begin
      for Value13 := 0 to Lo(DosUArea14 - 1) do
      begin
        PFields(Value6)^[Value12][Value13] := ColoSeleGetColoSele2(DosUArea11 + Value13, DosUArea12 + Value12 - 1);
        ColoSeleUpdateColoSele9(DosUArea11 + Value13, DosUArea12 + Value12 - 1, Value11);
      end;
    end;
  end;

  {$F-}
  procedure DosUti26UpdateDosUti267;
  var
    Value12: Byte;
    Value13: Byte;
  begin
    for Value12 := 1 to DosUArea13 do
    begin
      for Value13 := 0 to Lo(DosUArea14 - 1) do
      begin
        ColoSeleUpdateColoSele9(DosUArea11 + Value13, DosUArea12 + Value12 - 1, PFields(Value6)^[Value12][Value13]);
      end;
    end;
  end;

begin
  if MaxAvail<5000 then                                               { Check the largest free heap block. }
  begin
    Exit;
  end;
  GetMem(Value6, 3325);
  Value11 := 0;
  for Value5 := 1 to ScreenRows do
  begin
    if ColoSeleGetColoSele2(1, Value5) = 113 then
    begin
      Value11 := 23;
    end;
  end;
  if Value11 = 0 then
  begin
    Value11 := 113;
  end;
  ClosArea62 := 0;
  Value7 := ColoArea12;
  ColoArea12 := 0;
  DialArea := 0;
  ColoSeleUpdateColoSele20(Value10, Dispatch3);
  ColoSeleUpdateColoSele21;
  Value8 := CursorCol;
  Value9 := OpCrtGetOpCrt10;
  if DosUArea12 + DosUArea13 - 1 > ScreenRows then                    { Allow for the current screen height. }
  begin
    DosUArea12 := ScreenRows - (DosUArea13 - 1);
  end;
  if DosUArea14 > ScreenCols then
  begin
    DosUArea14 := ScreenCols;
  end;
  if DosUArea11 + DosUArea14 > ScreenCols then
  begin
    DosUArea11 := 1;
  end;
  repeat
    if ConnArea <> 0 then
    begin
      MousAsseUpdateMousAsse18(DosUArea11, DosUArea12);
    end;
    DosUti26UpdateDosUti266;
    repeat
      if (ConnArea <> 0) and ((Lo(MousAsseGetMousAsse3) <> DosUArea11) or (Lo(MousAsseGetMousAsse4) <> DosUArea12)) then
      begin
        DosUti26UpdateDosUti267;
        DosUArea11 := MousAsseGetMousAsse3;
        DosUArea12 := MousAsseGetMousAsse4;
        if DosUArea12 + DosUArea13 - 1 > ScreenRows then              { Allow for the current screen height. }
        begin
          DosUArea12 := ScreenRows - DosUArea13 + 1;
        end;
        if DosUArea11 > ScreenCols - DosUArea14 + 1 then
        begin
          DosUArea11 := ScreenCols - DosUArea14 + 1;
        end;
        MousAsseUpdateMousAsse18(DosUArea11, DosUArea12);
        DosUti26UpdateDosUti266;
      end;
      TimeSlicUpdateTimeSlic;
    until (KeyReady <> 0) or (ConnArea <> 0) and (GetMousAsse <> 0);
    if KeyReady <> 0 then
    begin
      LastKey := GetDosUti27;                                         { Check the keyboard input. }
    end
    else if (ConnArea <> 0) and (GetMousAsse <> 0) then
    begin
      DownArea4Value := 0;
      LastKey := MousAsseGetMousAsse;
      if LastKey = 61184 then
      begin
        LastKey := 13;
        while MousAsseGetMousAsse5(1, vCb, DownArea5, MouseKeysValue) = 0 do
        begin
          TimeSlicUpdateTimeSlic;
        end;
      end
      else if LastKey = 60928 then
      begin
        DosUti26UpdateDosUti267;
        DosUArea11 := 1;
        DosUArea12 := 1;
        DosUti26UpdateDosUti266;
        MousAsseUpdateMousAsse18(DosUArea14, DosUArea13);
        Value4 := 1;
        Temp := 1;
        while MousAsseGetMousAsse5(2, vCb, DownArea5, MouseKeysValue) = 0 do
        begin
          if (Lo(MousAsseGetMousAsse4) <> DosUArea13) or (Lo(MousAsseGetMousAsse3) <> DosUArea14) then
          begin
            DosUti26UpdateDosUti267;
            DosUArea14 := MousAsseGetMousAsse3;
            if DosUArea14 > ScreenCols then                           { Allow for the width of the current screen. }
            begin
              DosUArea14 := ScreenCols;
            end
            else if DosUArea14 < 1 then
            begin
              DosUArea14 := 1;
            end;
            DosUArea13 := MousAsseGetMousAsse4;
            if DosUArea13 > 25 then
            begin
              DosUArea13 := 25;
            end
            else if DosUArea13 < 1 then
            begin
              DosUArea13 := 1;
            end;
            MousAsseUpdateMousAsse18(DosUArea14, DosUArea13);
            DosUti26UpdateDosUti266;
          end;
        end;
      end;
      DownArea4Value := 1;
    end;
    DosUti26UpdateDosUti267;
    case LastKey of                                                   { Check the keyboard input. }
      328:
        begin
          if DosUti26GetDosUti266 <> 0 then
          begin
            if DosUArea13 > 1 then
            begin
              Dec(DosUArea13);
            end;
          end
          else
          begin
            Dec(DosUArea12);
            if DosUArea12 < 1 then
            begin
              DosUArea12 := ScreenRows - DosUArea13 + 1;              { Allow for the current screen height. }
            end;
          end;
        end;
      336:
        begin
          if DosUti26GetDosUti266 <> 0 then
          begin
            if (DosUArea13 + DosUArea12 > ScreenRows) and (DosUArea13 < 25) then
            begin
              Dec(DosUArea12);
            end;
            if DosUArea13 < 25 then
            begin
              Inc(DosUArea13);
            end;
          end
          else
          begin
            Inc(DosUArea12);
            if DosUArea12 + DosUArea13 - 1 > ScreenRows then          { Allow for the current screen height. }
            begin
              DosUArea12 := 1;
            end;
          end;
        end;
      331:
        begin
          if DosUti26GetDosUti266 <> 0 then
          begin
            if DosUArea14 > 1 then
            begin
              Dec(DosUArea14);
            end;
          end
          else
          begin
            Dec(DosUArea11);
            if DosUArea11 = 0 then
            begin
              DosUArea11 := 1;
            end;
          end;
        end;
      333:
        begin
          if DosUti26GetDosUti266 <> 0 then
          begin
            { Allow for the width of the current screen. }
            if (DosUArea14 < ScreenCols) and (DosUArea14 < 132) then
            begin
              Inc(DosUArea14);
            end;
            if DosUArea11 > ScreenCols - DosUArea14 + 1 then
            begin
              DosUArea11 := ScreenCols - DosUArea14 + 1;
            end;
          end
          else
          begin
            Inc(DosUArea11);
            if DosUArea11 > ScreenCols - DosUArea14 + 1 then          { Allow for the width of the current screen. }
            begin
              DosUArea11 := ScreenCols - DosUArea14 + 1;
            end;
          end;
        end;
      327:
        begin
          if DosUArea11 = 1 then
          begin
            DosUArea12 := 1;
          end
          else
          begin
            DosUArea11 := 1;
          end;
        end;
      335:
        begin
          if DosUArea11 = ScreenCols - DosUArea14 + 1 then            { Allow for the width of the current screen. }
          begin
            DosUArea12 := ScreenRows - DosUArea13 + 1;
          end
          else
          begin
            DosUArea11 := ScreenCols - DosUArea14 + 1;
          end;
        end;
      329:
        begin
          if DosUArea12 > 5 then
          begin
            Dec(DosUArea12, 5);
          end
          else
          begin
            DosUArea12 := 1;
          end;
        end;
      337:
        begin
          if DosUArea12 < ScreenRows - DosUArea13 + 1 - 5 then        { Allow for the current screen height. }
          begin
            Inc(DosUArea12, 5);
          end
          else
          begin
            DosUArea12 := ScreenRows - DosUArea13 + 1;
          end;
        end;
      271:
        begin
          if DosUArea11 > 10 then
          begin
            Dec(DosUArea11, 10);
          end
          else
          begin
            DosUArea11 := 1;
          end;
        end;
      9:
        begin
          if DosUArea14 < ScreenCols - 10 then                        { Allow for the width of the current screen. }
          begin
            if DosUArea11 < ScreenCols - DosUArea14 - 10 then
            begin
              Inc(DosUArea11, 10);
            end
            else
            begin
              DosUArea11 := ScreenCols - DosUArea14 + 1;
            end;
          end
          else
          begin
            DosUArea11 := ScreenCols - DosUArea14 + 1;                { Allow for the width of the current screen. }
          end;
        end;
      13:
        begin
          for Value5 := DosUArea13 downto 1 do
          begin
            PByte(Value6)^ := 0;
            for Value2 := 0 to Lo(DosUArea14 - 1) do
            begin
              PFields2(Value6)^ := PString(Value6)^+Chr(ColoSeleGetColoSele(DosUArea11 + Value2, DosUArea12 + Value5 -
  1));
            end;
            DosUti26UpdateDosUti265(StriMessGetStriMess17(PString(Value6)^));
          end;
          DosUArea10 := DosUArea13;
        end;
      90, 122:
        begin
          DosUArea14 := ScreenCols;                                   { Allow for the width of the current screen. }
          if DosUArea14 > 132 then
          begin
            DosUArea14 := 132;
          end;
          DosUArea11 := 1;
          DosUArea12 := 1;
          if (DosUArea13 <> 25) or (DosUArea14 <> ScreenCols) then
          begin
            DosUArea13 := 25;
          end
          else
          begin
            DosUArea13 := 1;
          end;
        end;
    end;
  until (LastKey = 27) or (LastKey = 13);                             { Check the keyboard input. }
  LastKey := 0;
  FreeMem(Value6, 3325);
  ColoSeleUpdateColoSele19(Value10, Dispatch3);
  MoveCursor(Value8, Value9);
  ColoArea12 := Value7;
  ClosArea62 := 1;
end;

{$F+}
function DosUti26GetDosUti2611(Arg5: Byte; Arg6: Byte; Arg7: Byte; Arg8: Byte; Arg9: Byte; var Arg2: OpenString; Arg4:
  TSet32): Word;
var
  Dispatch8: Word;
  Temp6: TStr133;
  Value14: Byte;
  Value15: Byte;
  Value16: Byte;
  Value17: Byte;
  Num3: Word;
  Value18: Byte;
  Value19: Byte;
  Value20: Byte;
  Temp7: TByteArray1;
  vAAb: Byte absolute Temp6;
  Idx: Integer absolute Dispatch8;
  Temp8: Shortint absolute Value18;
  Value21: Byte absolute Arg2;
  Temp9: TItems2 absolute Arg2;
  {$F-}
  function DosUti26GetDosUti2610(InnerArg: String): String;
  var
    Value22: Byte absolute InnerArg;
  begin
    if DialArea2Value = 0 then
    begin
      DosUti26GetDosUti2610 := InnerArg;
    end
    else
    begin
      DosUti26GetDosUti2610 := ClearStriMess(DialArea2Value, Value22);
    end;
  end;

  {$F-}
  procedure DosUti26UpdateDosUti269;
  begin
    if Arg9 < Value21 then
    begin
      Delete(Arg2, Arg9 + 1, 255);                                    { Remove characters from the string. }
    end;
    ColoSeleUpdateColoSele16(Arg5, Arg6, Value17, DosUti26GetDosUti2610(Arg2));
    ColoSeleUpdateColoSele14(Arg5 + Value21, Arg6, ClearStriMess(DosUArea9, Arg9 - Value21));
    MoveCursor(Arg5 + Dispatch8, Arg6);
  end;

  {$F-}
  procedure ClearDosUti26;
  var
    Value12: Byte;
  begin
    if KeyTAreaValue = 1 then
    begin
      KeyTAreaValue := 0;
      for Value12 := 0 to Lo(Arg9 - 1) do
      begin
        ColoSeleUpdateColoSele14(Arg5 + Value12, Arg6, Chr(DosUArea9));
      end;
      FillChar(Value21, Arg9, 0);                                     { Initialise the work area. }
      Dispatch8 := 0;
      MoveCursor(Arg5, Arg6);
    end;
  end;

begin
  if CostArea2 <> 0 then
  begin
    DosUArea10 := 0;
  end;
  Value18 := 0;
  ColoSeleUpdateColoSele20(Value14, Value15);
  if DosUArea16 <> 0 then
  begin
    ColoSeleUpdateColoSele23;
  end
  else
  begin
    ColoSeleUpdateColoSele21;
  end;
  FillChar(vAAb, 134, 0);                                             { Initialise the work area. }
  Temp6 := Arg2;
  Arg2 := ClearStriMess(0, Arg9);
  Arg2 := Temp6;
  Value17 := ColoSeleGetColoSele3(Arg8 and 247);
  if Value21 > Arg9 then
  begin
    Delete(Arg2, Arg9 + 1, 255);
  end;
  Dispatch8 := Value21;
  DosUti26UpdateDosUti269;
  Value19 := 1;
  LastKey := 0;                                                       { Check the keyboard input. }
  repeat
    if (KeyTAreaValue = 0) and (Value19 <> 0) then
    begin
      Value19 := 0;
      Value17 := Arg8;
      DosUti26UpdateDosUti269;
    end;
    MoveCursor(Arg5 + Dispatch8, Arg6);
    while MousAsseGetMousAsse2 = 0 do
    begin
      TimeSlicUpdateTimeSlic;
    end;
    if KeyReady <> 0 then
    begin
      LastKey := GetDosUti27;                                         { Check the keyboard input. }
    end
    else
    begin
      LastKey := MousAsseGetMousAsse;
    end;
    if LastKey = 60928 then
    begin
      LastKey := 27;
    end;
    if LastKey <> 27 then                                             { Check the keyboard input. }
    begin
      Num3 := LastKey;
      if ModeArea4 <> 0 then
      begin
        for Value16 := 1 to 35 do
        begin
          if ModeArea39View[Value16] = DosUti26GetDosUti2619(LastKey) then
          begin
            LastKey := 4095;
          end;
        end;
      end;
      case LastKey of                                                 { Check the keyboard input. }
        331:
          begin
            KeyTAreaValue := 0;
            if Idx > 0 then
            begin
              Dec(Dispatch8);
            end;
          end;
        333:
          begin
            KeyTAreaValue := 0;
            if Value21 > Idx then
            begin
              Inc(Dispatch8);
            end;
          end;
        372:
          begin
            KeyTAreaValue := 0;
            Inc(Dispatch8);
            while (Temp9[Dispatch8] <> 32) and (Value21 > Idx) do
            begin
              Inc(Dispatch8);
            end;
            while (Temp9[Dispatch8] = 32) and (Value21 > Idx) do
            begin
              Inc(Dispatch8);
            end;
            Dec(Dispatch8);
            if Idx <= 0 then
            begin
              Dispatch8 := 0;
            end
            else if Value21 < Idx then
            begin
              Dispatch8 := Value21;
            end;
          end;
        371:
          begin
            KeyTAreaValue := 0;
            Dec(Dispatch8);
            if Temp9[Dispatch8] = 32 then
            begin
              while (Temp9[Dispatch8] = 32) and (Idx > 0) do
              begin
                Dec(Dispatch8);
              end;
            end;
            while (Temp9[Dispatch8] <> 32) and (Idx > 0) do
            begin
              Dec(Dispatch8);
            end;
            if Idx <= 0 then
            begin
              Dispatch8 := 0;
            end
            else if Value21 < Idx then
            begin
              Dispatch8 := Value21;
            end;
          end;
        328:
          begin
            if (CostArea2 <> 0) and (FidoArea2 = 0) then
            begin
              Inc(Value18);
              if Value18 = 26 then
              begin
                Value18 := 1;
              end;
              Arg2 := Copy(DialArea9View2[Temp8], 1, Arg9);           { Extract the required part of the string. }
              KeyTAreaValue := 1;
              Value19 := 1;
              Value17 := ColoSeleGetColoSele3(Arg8);
              Dispatch8 := Value21;
              DosUti26UpdateDosUti269;
            end;
          end;
        336:
          begin
            if (CostArea2 <> 0) and (FidoArea2 = 0) then
            begin
              Dec(Value18);
              if Temp8 <= 0 then
              begin
                Value18 := 25;
              end;
              Arg2 := Copy(DialArea9View2[Temp8], 1, Arg9);           { Extract the required part of the string. }
              KeyTAreaValue := 1;
              Value19 := 1;
              Value17 := ColoSeleGetColoSele3(Arg8);
              Dispatch8 := Value21;
              DosUti26UpdateDosUti269;
            end;
          end;
        327:
          begin
            KeyTAreaValue := 0;
            Dispatch8 := 0;
          end;
        335:
          begin
            KeyTAreaValue := 0;
            Dispatch8 := Value21;
          end;
        338:
          begin
            DosUArea16Flag := DosUArea16 = 0;
            if DosUArea16 <> 0 then
            begin
              ColoSeleUpdateColoSele23;
            end
            else
            begin
              ColoSeleUpdateColoSele21;
            end;
          end;
        339:
          begin
            ClearDosUti26;
            if Arg9 > Idx then
            begin
              Delete(Arg2, Dispatch8 + 1, 1);                         { Remove characters from the string. }
              ColoSeleUpdateColoSele14(Arg5, Arg6, DosUti26GetDosUti2610(Arg2)+Chr(DosUArea9));
            end;
          end;
        8:
          begin
            KeyTAreaValue := 0;
            if Idx > 0 then
            begin
              Delete(Arg2, Dispatch8, 1);
              ColoSeleUpdateColoSele14(Arg5, Arg6, DosUti26GetDosUti2610(Arg2)+Chr(DosUArea9));
              Dec(Dispatch8);
            end;
          end;
        376:
          begin
            if CostArea <> 0 then
            begin
              Arg2 := StriHelpGetStriHelp12(Arg2);
              DosUti26UpdateDosUti269;
            end;
          end;
        377:
          begin
            if CostArea = 0 then
            begin
              Arg2 := StriHelpGetStriHelp11(Arg2);
              DosUti26UpdateDosUti269;
            end;
          end;
        286, 16..255:
          begin
            if (DosUArea15 in Arg4) or (LastKey = 286) then           { Check the keyboard input. }
            begin
              ClearDosUti26;
              if (Arg9 > Idx) and (Value21 <= Arg9) then
              begin
                if (CostArea <> 0) and (LastKey <> 286) then
                begin
                  if Value21 = Dispatch8 then
                  begin
                    Arg2 := Arg2+Chr(StriHelpGetStriHelp10(DosUArea15));
                  end
                  else if (DosUArea16 <> 0) and (Value21 < Arg9) then
                  begin
                    { Insert the text at the requested position. }
                    Insert(Chr(StriHelpGetStriHelp10(DosUArea15)), Arg2, Dispatch8 + 1);
                  end
                  else
                  begin
                    Temp9[Dispatch8 + 1] := StriHelpGetStriHelp10(DosUArea15);
                  end;
                end
                else
                begin
                  if LastKey = 286 then
                  begin
                    if Idx > 0 then
                    begin
                      Value20 := Temp9[Dispatch8];
                    end
                    else
                    begin
                      Value20 := 0;
                    end;
                    if GetAscii(CentreCol - 20, 2, HostArea7Value, HostArea5, HostArea3, HostArea6, Value20, 0) = 27 then
                    begin
                      LastKey := 65278;                               { Check the keyboard input. }
                    end
                    else if Value20 in Arg4 then
                    begin
                      LastKey := Value20;
                    end
                    else
                    begin
                      LastKey := 65278;
                    end;
                  end;
                  if LastKey <> 65278 then                            { Check the keyboard input. }
                  begin
                    if Value21 = Dispatch8 then
                    begin
                      Arg2 := Arg2+Chr(DosUArea15);
                    end
                    else if DosUArea16 <> 0 then
                    begin
                      if Value21 < Arg9 then
                      begin
                        { Insert the text at the requested position. }
                        Insert(Chr(DosUArea15), Arg2, Dispatch8 + 1);
                      end
                      else
                      begin
                        Dec(Dispatch8);
                      end;
                    end
                    else
                    begin
                      Temp9[Dispatch8 + 1] := DosUArea15;
                    end;
                    LastKey := 0;                                     { Check the keyboard input. }
                  end;
                end;
                if Value21 > Idx then
                begin
                  Inc(Dispatch8);
                end;
                ColoSeleUpdateColoSele14(Arg5, Arg6, DosUti26GetDosUti2610(Arg2));
              end;
            end;
          end;
      end;
    end;
  { Check the keyboard input. }
  until (LastKey = 27) or (LastKey = 13) or (LastKey = 4095) or (FidoArea2 <> 0) and ((LastKey = 328) or (LastKey = 336)
  or (
LastKey = 271) or (LastKey = 9) or (LastKey >= 315) and (LastKey <= 324));
  if FidoArea2 = 0 then
  begin
    if LastKey = 4095 then
    begin
      LastKey := Num3;
    end
    else if LastKey = 27 then
    begin
      Arg2 := Temp6;
    end
    else if (Arg2<>DosUArea33Text) and (CostArea2 <> 0) then
    begin
      DosUti26UpdateDosUti265(Arg2);
    end;
  end;
  CostArea99 := Arg7;
  ColoSeleUpdateColoSele13(Arg5, Arg6, 32, Arg9);
  ColoSeleUpdateColoSele14(Arg5, Arg6, DosUti26GetDosUti2610(Arg2));
  ColoSeleUpdateColoSele19(Value14, Value15);
  KeyTAreaValue := 1;
  ModeArea4 := 0;
  FillChar(ModeArea40Value, 70, 0);                                   { Initialise the work area. }
  DosUti26GetDosUti2611 := LastKey;
end;

{$F+}
function DosUti26GetDosUti2612(Arg7: Byte; Arg8: Byte; Arg9: Byte; Arg10: Byte; Arg: Byte; Arg2: Byte; var Arg4): Word;
var
  Value23: TStr3;
  Value6: Word;
  Value24: Byte absolute Value6;
begin
  Value23 := StriMessGetStriMess2(Byte(Arg4));
  CostArea2 := 0;
  { Check the keyboard input. }
  LastKey := DosUti26GetDosUti2611(Arg7, Arg8, Arg9, Arg10, Arg, Value23, ConfigCharsView);
  CostArea2 := 1;
  Value6 := Word(StriMessGetStriMess5(Value23));
  if Arg2 < Value6 then
  begin
    Byte(Arg4) := Arg2;
  end
  else
  begin
    Byte(Arg4) := Value24;
  end;
  ColoSeleUpdateColoSele14(Arg7, Arg8, StriMessClearStriMess(StriMessGetStriMess2(Byte(Arg4)), Arg));
  DosUti26GetDosUti2612 := LastKey;                                   { Check the keyboard input. }
end;

{$F+}
function DosUti26GetDosUti2613(Arg9: Byte; Arg10: Byte; Arg: Byte; Arg2: Byte; var Arg4): Word;
var
  Value2: TStr1;
  Value23: TByteArray2;
  Temp10: TFields absolute Value2;
begin
  Value2 := Chr(Byte(Arg4));
  CostArea2 := 0;
  { Check the keyboard input. }
  LastKey := DosUti26GetDosUti2611(Arg9, Arg10, Arg, Arg2, 1, Value2, AllCharsView);
  CostArea2 := 1;
  Byte(Arg4) := Temp10.v;
  DosUti26GetDosUti2613 := LastKey;
end;

{$F+}
function DosUti26GetDosUti2614(Arg7: Byte; Arg8: Byte; Arg9: Byte; Arg10: Byte; Arg: Byte; Arg2: Word; var Arg4): Word;
var
  Value6: TStr5;
begin
  Value6 := StriMessGetStriMess2(Word(Arg4));
  CostArea2 := 0;
  { Check the keyboard input. }
  LastKey := DosUti26GetDosUti2611(Arg7, Arg8, Arg9, Arg10, Arg, Value6, ConfigCharsView);
  CostArea2 := 1;
  Word(Arg4) := Word(StriMessGetStriMess5(Value6));
  if Word(Arg4) > Arg2 then
  begin
    Word(Arg4) := Arg2;
  end;
  ColoSeleUpdateColoSele14(Arg7, Arg8, StriMessClearStriMess(StriMessGetStriMess2(Word(Arg4)), Arg));
  DosUti26GetDosUti2614 := LastKey;
end;

{$F+}
function DosUti26GetDosUti2615(Arg7: Byte; Arg8: Byte; Arg9: Byte; Arg10: Byte; Arg: Byte; Arg2: Word; var Arg4): Word;
var
  Value6: TStr5;
begin
  Value6 := StriMessGetStriMess2(Integer(Arg4));
  CostArea2 := 0;
  { Check the keyboard input. }
  LastKey := DosUti26GetDosUti2611(Arg7, Arg8, Arg9, Arg10, Arg, Value6, ConfigCharsView+[45]);
  CostArea2 := 1;
  Word(Arg4) := Word(StriMessGetStriMess5(Value6));
  if Longint(Integer(Arg4))>Arg2 then
  begin
    Word(Arg4) := Arg2;
  end;
  ColoSeleUpdateColoSele14(Arg7, Arg8, StriMessClearStriMess(StriMessGetStriMess2(Integer(Arg4)), Arg));
  DosUti26GetDosUti2615 := LastKey;
end;

{$F+}
function DosUti26GetDosUti2616(Arg6: Byte; Arg7: Word; Arg8: Byte; Arg9: Byte; Arg10: Byte; Arg2: Longint; var Arg4):
  Word;
var
  Temp11: TStr15;
  Value25: Byte absolute Arg7;
begin
  Temp11 := StriMessGetStriMess2(Longint(Arg4));
  CostArea2 := 0;
  { Check the keyboard input. }
  LastKey := DosUti26GetDosUti2611(Arg6, Value25, Arg8, Arg9, Arg10, Temp11, ConfigCharsView);
  CostArea2 := 1;
  Longint(Arg4) := StriMessGetStriMess5(Temp11);
  if Longint(Arg4)>Arg2 then
  begin
    Longint(Arg4) := Arg2;
  end;
  ColoSeleUpdateColoSele14(Arg6, Value25, StriMessClearStriMess(StriMessGetStriMess2(Longint(Arg4)), Arg10));
  DosUti26GetDosUti2616 := LastKey;
end;

{$F+}
function DosUti26GetDosUti2617(Arg6: Byte; Arg7: Byte; Arg8: Byte; Arg9: Byte; Arg10: Byte; Arg2: Longint; var Arg4):
  Word;
var
  Temp11: TStr15;
  Total: Longint;
  Value26: Byte;
  Value27: Byte absolute Temp11;
begin
  Total := 1;
  for Value26 := 1 to StriArea4Value do
  begin
    Total := Total * 10;
  end;
  Arg2 := Arg2 * Total;
  if (Arg2<0) or (Arg2>9999999) then
  begin
    Arg2 := 9999999;
  end;
  if Longint(Arg4)>9999999 then
  begin
    Longint(Arg4) := 9999999;
  end;
  if Longint(Arg4)=0 then
  begin
    Temp11 := '0';
    if StriArea4Value <> 0 then
    begin
      Temp11 := Temp11+StriArea3Text;
      for Value26 := 1 to StriArea4Value do
      begin
        Temp11 := Temp11+'0';
      end;
    end;
  end
  else if StriArea4Value = 0 then
  begin
    Temp11 := StriMessGetStriMess2(Longint(Arg4));
  end
  else
  begin
    if Longint(Arg4)<Total then
    begin
      Temp11 := StriMessGetStriMess3(Longint(Arg4), StriArea4Value);
    end
    else
    begin
      Temp11 := StriMessGetStriMess2(Longint(Arg4));
    end;
    Insert(StriArea3Text, Temp11, Value27 - StriArea4Value + 1);      { Insert the text at the requested position. }
  end;
  CostArea2 := 0;
  LastKey := DosUti26GetDosUti2611(Arg6, Arg7, Arg8, Arg9, Arg10, Temp11, ConfigCharsView+[DosUArea27]);
  CostArea2 := 1;
  if Pos(Chr(DosUArea27), Temp11) <> 0 then
  begin
    Longint(Arg4) := StriMessGetStriMess5(Copy(Temp11, 1, Pos(Chr(DosUArea27), Temp11) - 1)) * Total;
    Temp11 := Copy(Temp11, Pos(Chr(DosUArea27), Temp11) + 1, StriArea4Value);
    if Value27 = StriArea4Value then
    begin
      Inc(Longint(Arg4), StriMessGetStriMess5(Temp11));
    end
    else if Value27 = StriArea4Value - 1 then
    begin
      Inc(Longint(Arg4), StriMessGetStriMess5(Temp11) * 10);
    end
    else if Value27 = StriArea4Value - 2 then
    begin
      Inc(Longint(Arg4), StriMessGetStriMess5(Temp11) * 100);
    end
    else if Value27 = StriArea4Value - 3 then
    begin
      Inc(Longint(Arg4), StriMessGetStriMess5(Temp11) * 1000);
    end;
  end
  else
  begin
    Longint(Arg4) := StriMessGetStriMess5(Temp11) * Total;
  end;
  if Longint(Arg4)>Arg2 then
  begin
    Longint(Arg4) := Arg2;
  end;
  if Longint(Arg4)<0 then
  begin
    Pointer(Arg4) := nil;
  end;
  ColoSeleUpdateColoSele14(Arg6, Arg7, StriMessClearStriMess2(StriMessGetStriMess17(StriMessGetStriMess43(Longint(Arg4))),
  Arg10));
  DosUti26GetDosUti2617 := LastKey;                                   { Check the keyboard input. }
end;

{$F+}
function DosUti26GetDosUti2618(Arg9: Byte; Arg10: Byte; Arg: Byte; Arg2: Byte; var Arg4): Word;
var
  Value6: TStr5;
begin
  Value6 := StriMessGetStriMess3(Word(Arg4) div 60, 2)+':'+StriMessGetStriMess3(Word(Arg4) mod 60, 2);
  LastKey := DosUti26GetDosUti2611(Arg9, Arg10, Arg, Arg2, 5, Value6, ConfigCharsView+[58]);
  if LastKey = 13 then                                                { Check the keyboard input. }
  begin
    Value6 := StriMessGetStriMess12(Value6, [58]);
    Word(Arg4) := Word(StriMessGetStriMess5(Copy(Value6, 1, 2)) * 60 + StriMessGetStriMess5(Copy(Value6, 3, 2)));
    if Word(Arg4) > 1440 then
    begin
      Word(Arg4) := 1440;
    end;
  end;
end;

{$F+}
procedure DosUti26UpdateDosUti2610;
var
  Value4: Byte;
  Temp: TByteArray1;
begin
  while KeyReady <> 0 do
  begin
    Value4 := OpCrtGetOpCrt9;
  end;
  LastKey := 0;                                                       { Check the keyboard input. }
end;

{$F+}
function DosUti26GetDosUti2619(Arg4: Word): Word;
begin
  DosUti26GetDosUti2619 := Arg4;
  if (Arg4 >= 97) and (Arg4 <= 122) then
  begin
    DosUti26GetDosUti2619 := Arg4 - 32;
  end;
end;

{$F+}
procedure DosUti26UpdateDosUti2611(Arg2: String; Arg4: String);
begin
  SetuArea := Arg2;
  SetuArea2View := Arg4;
  ClosArea61Value := 0;
  SetuArea4 := 1;
  SetuArea3 := 1;
end;

{$F+}
function DosUti26ClearDosUti26(Arg7: Byte; Arg8: Byte; var Arg10; Arg: Byte; Arg2: Byte; Arg3: Byte; Arg4: Byte): Word;
var
  Value5: Byte;
  Value2: Byte;
  Value28: Byte;
  Value23: Byte;
  Value29: Byte;
  Value6: Byte;
  Dispatch34: TByteArray132;
  Temp12: TByteArray1;
  Value30: Byte;
  Value31: Byte;
  Dispatch35: Byte;
  Value32: Byte;
  Value33: Byte;
  Value34: Byte;
  Dispatch36: Byte;
  Temp13: Boolean absolute Dispatch36;
  Temp14: TItems2 absolute Temp12;
  Num4: Word absolute Value30;
begin
  Temp13 := Arg8 <= 25;
  Value33 := CursorCol;
  Value34 := OpCrtGetOpCrt10;
  LastKey := 0;                                                       { Check the keyboard input. }
  MousAsseUpdateMousAsse;
  SetuArea5 := 0;
  if DosUArea19 = 0 then
  begin
    DosUArea19 := ScreenRows;
  end;
  if Byte(Arg10) > Arg8 then
  begin
    Byte(Arg10) := Arg8;
  end
  else if Byte(Arg10) <= 1 then
  begin
    Byte(Arg10) := 1;
  end;
  Value5 := CostArea99;
  if (Arg4 <> 1) and (Arg4 <> 2) then
  begin
    FillChar(LineAreaValue, 2025, 0);                                 { Initialise the work area. }
  end;
  Value29 := 0;
  Value23 := Byte(Arg10);
  if Arg3 = 0 then
  begin
    if DosUArea38View[ColoArea4].v = 0 then
    begin
      Value28 := DosUArea37View[ColoArea4].v - DosUArea36View[ColoArea4].v - 1;
    end
    else
    begin
      Value28 := DosUArea37View[ColoArea4].v - DosUArea36View[ColoArea4].v - 2;
    end;
  end
  else
  begin
    Value28 := Arg3;
  end;
  ColoSeleUpdateColoSele22;
  repeat
    DosUti28ReadTimeDosUti28(6);
    DosUArea34;
    if (Dispatch36 <> 0) and (ModeArea16View[Value23] = 0) then
    begin
      while (ModeArea16View[Value23] = 0) and (Value23 < Arg8) and (Value23 < 25) do
      begin
        Inc(Value23);
      end;
      if ModeArea16View[Value23] = 0 then
      begin
        while (ModeArea16View[Value23] = 0) and (Value23 > 1) do
        begin
          Dec(Value23);
        end;
      end;
    end;
    if Value29 <> Value23 then
    begin
      for Value6 := Arg2 to Value28 do
      begin
        Temp14[Value6] := ColoSeleGetColoSele2(Value6, Value23 + Arg7 - 1);
        ColoSeleUpdateColoSele9(Value6, Value23 + Arg7 - 1, Arg);
      end;
      Value6 := Arg2;
      while (ColoSeleGetColoSele(Value6, Value23 + Arg7 - 1) = 32) and (Value6 < Value28) do
      begin
        Inc(Value6);
      end;
      Dispatch35 := Value6;
    end;
    { Check the keyboard input. }
    if (Dispatch36 <> 0) and (Arg4 = 1) and (LastKey <> 10) and (Value23 <= Arg8) then
    begin
      ColoArea12 := 0;
      CostArea99 := DosUArea20;
      ColoSeleUpdateColoSele17(DosUArea18, DosUArea19, StriMessClearStriMess(ModeArea15View[Value23], DosUArea17));
      ColoArea12 := 1;
    end;
    if LastKey = 10 then
    begin
      LastKey := 0;
    end;
    if Dispatch35 <> 0 then
    begin
      MoveCursor(Dispatch35, Value23 + Arg7 - 1);                     { Position the cursor in the window. }
    end
    else if FileArea45 <> 0 then
    begin
      if (Dispatch36 <> 0) and (Arg4 = 1) then
      begin
        ColoSeleUpdateColoSele34(DosUArea18, DosUArea19);
      end
      else
      begin
        StartTone(1000);
        WaitMillis(50);
        StartTone(800);
        WaitMillis(50);
        StopTone;
      end;
    end;
    if ConnArea <> 0 then
    begin
      UpdateMousAsse;
    end;
    while (MousAsseGetMousAsse2 = 0) and (SetuArea12View(Value33, Value34) = 0) do
    begin
      ScrArea29View;
      TimeSlicUpdateTimeSlic;
    end;
    if KeyReady <> 0 then
    begin
      LastKey := GetDosUti27;                                         { Check the keyboard input. }
    end
    else if GetMousAsse <> 0 then
    begin
      LastKey := MousAsseGetMousAsse;
      if LastKey = 61184 then
      begin
        SetuArea5 := 1;
      end;
    end;
    if LastKey = 60928 then                                           { Check the keyboard input. }
    begin
      LastKey := 27;
    end;
    MousAsseUpdateMousAsse;
    Value29 := Value23;
    Num4 := DosUti26GetDosUti2619(LastKey);
    if ModeArea4 <> 0 then
    begin
      for Value6 := 1 to 35 do
      begin
        { Check the keyboard input. }
        if ModeArea39View[Value6] = DosUti26GetDosUti2619(LastKey) then
        begin
          LastKey := 4095;
        end;
      end;
    end;
    if (LastKey <> 27) and (LastKey <> 301) and (LastKey <> 4095) and (LastKey <> 65535) then
    begin
      case LastKey of
        10:
          begin
            Dispatch35 := 0;
          end;
        315:
          begin
            Value2 := Value28;
            Value32 := Arg4;
            ClosArea61Value := 0;
            while Value28 - Arg2 + 2 > 41 do
            begin
              Dec(Value28);
            end;
            for Value6 := Arg2 to Value28 do
            begin
              ClosArea61View := ClosArea61+Chr(ColoSeleGetColoSele(Value6, Value29 + Arg7 - 1));
            end;
            ClosArea61View := StriHelpGetStriHelp12(StriMessGetStriMess17(StriMessGetStriMess16(ClosArea61)))+'^';
            SetuArea13View;
            Value28 := Value2;
            ClosArea61Value := 0;
            Arg4 := Value32;
          end;
        328, 271:
          begin
            if Value23 > 1 then
            begin
              Dec(Value23);
            end
            else
            begin
              Value23 := Arg8;
            end;
            if (Dispatch36 <> 0) and (Value23 <= 25) then
            begin
              while (ModeArea16View[Value23] = 0) and (Value23 > 1) do
              begin
                Dec(Value23);
              end;
              if (Value23 = 1) and (ModeArea16View[Value23] = 0) then
              begin
                Value23 := Arg8;
              end;
              while (ModeArea16View[Value23] = 0) and (Value23 > 1) do
              begin
                Dec(Value23);
              end;
            end;
          end;
        336, 9:
          begin
            if Value23 < Arg8 then
            begin
              Inc(Value23);
            end
            else
            begin
              Value23 := 1;
            end;
            if (Dispatch36 <> 0) and (Value23 <= 25) then
            begin
              while (ModeArea16View[Value23] = 0) and (Value23 < Arg8) do
              begin
                Inc(Value23);
              end;
              if (Value23 = Arg8) and (ModeArea16View[Value23] = 0) then
              begin
                Value23 := 1;
              end;
              while (ModeArea16View[Value23] = 0) and (Value23 < Arg8) do
              begin
                Inc(Value23);
              end;
            end;
          end;
        327, 329:
          begin
            Value23 := 1;
            if (Dispatch36 <> 0) and (Value23 <= 25) then
            begin
              while (ModeArea16View[Value23] = 0) and (Value23 < Arg8) do
              begin
                Inc(Value23);
              end;
            end;
          end;
        335, 337:
          begin
            Value23 := Arg8;
            if (Dispatch36 <> 0) and (Value23 <= 25) then
            begin
              while (ModeArea16View[Value23] = 0) and (Value23 > 1) do
              begin
                Dec(Value23);
              end;
            end;
          end;
      else
        Value31 := 0;
        Value6 := 1;
        while (Value6 <= Arg8) and (Value31 = 0) do
        begin
          { Check the keyboard input. }
          if (LastKey = 61184) and (Value6 + WritArea10Value + Arg7 - 1 = EntrArea10) and ((ModeArea3 <> 0) or (
  Dispatch36 <> 0) and (
ModeArea16View[Value6] <> 0)) then
          begin
            Value31 := Value6;
          end
          else if (Dispatch36 <> 0) and (ModeArea26View[Value6] = StriHelpGetStriHelp10(DosUArea15)) and (
  ModeArea26View[Value6] <>
0) and ((ModeArea3 <> 0) or (ModeArea16View[Value6] <> 0)) and (LastKey < 256) then
          begin
            Value31 := Value6;
          end;
          Inc(Value6);
        end;
        if Value31 <> 0 then
        begin
          if (Dispatch36 <> 0) and (Arg4 = 1) and (Value23 <> Value31) and (Value23 <= 25) then
          begin
            ColoArea12 := 0;
            CostArea99 := DosUArea20;
            ColoSeleUpdateColoSele17(DosUArea18, DosUArea19, StriMessClearStriMess(ModeArea15View[Value31], DosUArea17));
            ColoArea12 := 1;
          end;
          Value23 := Value31;
          if Value29 <> Value23 then
          begin
            for Num4 := Arg2 to Value28 do
            begin
              ColoSeleUpdateColoSele9(Value30, Value29 + Arg7 - 1, Temp14[Num4]);
              Temp14[Num4] := ColoSeleGetColoSele2(Value30, Value23 + Arg7 - 1);
              ColoSeleUpdateColoSele9(Value30, Value23 + Arg7 - 1, Arg);
            end;
          end;
          Value29 := Value23;
          LastKey := 13;                                              { Check the keyboard input. }
        end;
      end;
    end;
    if (Value29 <> Value23) and (LastKey <> 4095) and (LastKey <> 65535) then
    begin
      for Value6 := Arg2 to Value28 do
      begin
        ColoSeleUpdateColoSele9(Value6, Value29 + Arg7 - 1, Temp14[Value6]);
      end;
    end;
  { Check the keyboard input. }
  until (LastKey = 13) or (LastKey = 27) or (LastKey = 4095) or (LastKey = 65535) or (LastKey = 301);
  for Value6 := Arg2 to Value28 do
  begin
    ColoSeleUpdateColoSele9(Value6, Value23 + Arg7 - 1, Temp14[Value6]);
  end;
  Byte(Arg10) := Value23;
  if (LastKey = 27) or (LastKey = 301) then
  begin
    DosUti26ClearDosUti26 := 27;
  end
  else if (LastKey = 13) or (LastKey = 32) then
  begin
    DosUti26ClearDosUti26 := 13;
  end
  else if LastKey = 4095 then
  begin
    for Value6 := 1 to 35 do
    begin
      if ModeArea39View[Value6] = Num4 then
      begin
        DosUti26ClearDosUti26 := ModeArea39View[Value6];
      end;
    end;
  end
  else if LastKey = 65535 then
  begin
    DosUti26ClearDosUti26 := 65535;
  end;
  if Arg4 <> 2 then
  begin
    ModeArea3 := 1;
    for Value6 := 1 to 25 do
    begin
      ModeArea16View[Value6] := 1;
      ModeArea26View[Value6] := 255;
    end;
    ModeArea4 := 0;
    FillChar(ModeArea40Value, 70, 0);                                 { Initialise the work area. }
    DosUArea17 := 80;
    DosUArea18 := 1;
    DosUArea19 := 0;
  end;
  SetuArea13Ptr := @DosUti26UpdateDosUti26;
  MoveCursor(Value33, Value34);
  LastKey := 0;
  CostArea99 := Value5;
  MousAsseUpdateMousAsse;
end;

{$F-}
procedure DosUti26ClearDosUti262;
var
  Value4: Byte;
  Temp: TByteArray1;
begin
  DosUArea34Ptr := @DosUti26UpdateDosUti26;
  ScrArea29 := @DosUti26UpdateDosUti26;
  DosUArea35 := @UpdateDosUti26;
  SetuArea12 := @GetDosUti26;
  SetuArea13Ptr := @DosUti26UpdateDosUti26;
  FillChar(DosUArea33Value, 3325, 0);                                 { Initialise the work area. }
  for Value4 := 1 to 25 do
  begin
    ModeArea16View[Value4] := 1;
    ModeArea26View[Value4] := 255;
  end;
  FillChar(LineAreaValue, 2025, 0);
  FillChar(ModeArea40Value, 70, 0);
end;

{$F+}
procedure DosUti26UpdateDosUti2612;
begin
  DosUti26ClearDosUti262;
end;

procedure LinkDosUti26; begin
ErrorAddr := @DosUti26GetDosUti26;                                    { Keep the procedure addresses together. }
ErrorAddr := @DosUti26ClearDosUti262;
end;
end.
