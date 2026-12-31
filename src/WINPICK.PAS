{ Colour picker. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit WinPick;
interface
uses Imports;
procedure WinPickUpdateWinPick15;
procedure WinPickUpdateWinPick16;
function WinPickGetWinPick18(Arg11: word; Arg12: word; Arg13: word; Arg3: word): byte;
procedure WinPickUpdateWinPick17;
procedure WinPickUpdateWinPick18;
procedure WinPickUpdateWinPick19;
function GetWinPick2: boolean;
function WinPickGetWinPick19: boolean;
function WinPickGetWinPick20: boolean;
function WinPickGetWinPick21: boolean;
function GetWinPick4: boolean;
function GetWinPick5: boolean;
function GetWinPick6: boolean;
function GetWinPick7: boolean;
procedure SetWinPick(Arg3: byte);
procedure SetWinPick2(Arg3: byte);
procedure SetWinPick3(Arg3: byte);
procedure WinPickCopyText(Arg3: string);
procedure RunWinPick3;
function WinPickGetWinPick22(Arg5: byte; Arg6: byte; Arg7: char; Arg8: char; Arg9: byte; var Arg11: openstring; Arg3:
  TCharSet): word;
function DrawWinPick3(Arg7: byte; Arg8: byte; Arg9: byte; Arg10: byte; Arg11: byte; Arg12: byte; var Arg3): word;
function GetWinPick9(Arg9: byte; Arg10: byte; Arg11: byte; Arg12: byte; var Arg3): word;
function DrawWinPick4(Arg7: byte; Arg8: byte; Arg9: byte; Arg10: byte; Arg11: byte; Arg12: word; var Arg3): word;
function DrawWinPick5(Arg7: byte; Arg8: byte; Arg9: byte; Arg10: byte; Arg11: byte; Arg12: word; var Arg3): word;
function DrawWinPick6(Arg6: byte; Arg7: byte; Arg8: byte; Arg9: byte; Arg10: byte; Arg12: pointer; var Arg3): word;
function DrawWinPick7(Arg6: byte; Arg7: byte; Arg8: byte; Arg9: byte; Arg10: byte; Arg12: pointer; var Arg3): word;
function WinPickGetWinPick23(Arg9: byte; Arg10: byte; Arg11: byte; Arg12: byte; var Arg3): word;
procedure WinPickUpdateWinPick20;
function GetWinPick10(Arg3: word): word;
procedure SetHelpTopic(HelpFile: string; Topic: string);
function PickItem(Arg7: byte; Arg8: byte; var Arg10; Arg11: byte; Arg12: byte; Arg13: byte; Arg3: byte): word;
function WinPickGetWinPick24(Arg8: byte; Arg9: byte; Arg10: byte; Arg11: char; Arg12: byte; var Arg3): word;
function WinPickGetAscii(Arg6: byte; Arg7: byte; Arg8: byte; Arg9: char; Arg10: char; Arg11: byte; var Arg13; Arg3:
  byte): word;
procedure WinPickUpdateWinPick21;
implementation
function WinPickCallDos: byte; near; forward;
procedure WinPickClearWinPick2; near; forward;

{ Call UpdateOpCrt12 and ApTimerUpdateApTimer2. }
procedure WinPickUpdateWinPick15;

begin
  UpdateOpCrt12(1000);
  ApTimerUpdateApTimer2(100);
  UpdateOpCrt13;
end;


{ Leave state unchanged; this entry has an empty body. }
procedure WinPickUpdateWinPick16;

begin
end;


{ Set the result to 0. }
function WinPickGetWinPick18(Arg11: word; Arg12: word; Arg13: word; Arg3: word): byte;

begin
  WinPickGetWinPick18 := 0;
end;


{ Call OpenWindow. }
procedure WinPickUpdateWinPick17;

begin
  if ExtPArea26<>0 then begin
    { Save the screen for the dialogue. }
    OpenWindow(1, 1, ScreenCols, ScreenRows, char(0), char(0), 0, 0, char(0), '');
  end;
end;


{ Call CloseWindow. }
procedure WinPickUpdateWinPick18;

begin
  if ExtPArea26<>0 then begin
    CloseWindow;
  end;
end;


{ Call SetMouseWindow. }
procedure WinPickUpdateWinPick19;

begin
  if (FileArea11=0) and ((FileArea12=0) and ((FileArea13=0) and (FileArea14=#0))) then begin
    SetMouseWindow(1, 1, ord(ScreenCols), ord(ScreenRows));
  end else begin
    SetMouseWindow(FileArea11, FileArea12, FileArea13, ord(FileArea14));
  end;
end;


{ Update Temp.f and call Intr. }
function WinPickCallDos: byte;
var
  Total: TStr20;  { total }
  Temp: TFields absolute Total;
  Value: byte absolute Total;

begin
  Temp.f := 2;
  Intr(22, Value);                                                    { Call the Keyboard BIOS. }
  WinPickCallDos := Value;
end;


{ Return WinPickCallDos and 8=8. }
function GetWinPick2: boolean;

begin
  GetWinPick2 := WinPickCallDos and 8=8;
end;


{ Set the result to WinPickCallDos and 4=4 or true. }
function WinPickGetWinPick19: boolean;

begin
  WinPickGetWinPick19 := WinPickCallDos and 4=4;
  if FileArea15<>0 then begin
    WinPickGetWinPick19 := true;
  end;
end;


{ Return WinPickCallDos and 2=2. }
function WinPickGetWinPick20: boolean;

begin
  WinPickGetWinPick20 := WinPickCallDos and 2=2;
end;


{ Return WinPickCallDos and 1=1. }
function WinPickGetWinPick21: boolean;

begin
  WinPickGetWinPick21 := WinPickCallDos and 1=1;
end;


{ Return (WinPickCallDos and 2=2) or (WinPickCallDos and 1=1). }
function GetWinPick4: boolean;

begin
  GetWinPick4 := (WinPickCallDos and 2=2) or (WinPickCallDos and 1=1);
end;


{ Return Value3 and 16384<>0. }
function GetWinPick5: boolean;
var
  Value2: TByteArray1;
  Value3: word;

begin
  Value3 := swap(ShiftFlags);
  GetWinPick5 := Value3 and 16384<>0;
end;


{ Return Value3 and 8192<>0. }
function GetWinPick6: boolean;
var
  Value2: TByteArray1;
  Value3: word;

begin
  Value3 := swap(ShiftFlags);
  GetWinPick6 := Value3 and 8192<>0;
end;


{ Return Value3 and 4096<>0. }
function GetWinPick7: boolean;
var
  Value2: TByteArray1;
  Value3: word;

begin
  Value3 := swap(ShiftFlags);
  GetWinPick7 := Value3 and 4096<>0;
end;


{ Update ShiftFlags. }
procedure SetWinPick(Arg3: byte);

begin
  if Arg3<>0 then begin
    ShiftFlags := ShiftFlags or 64;
  end else begin
    ShiftFlags := ShiftFlags and 191;
  end;
end;


{ Update ShiftFlags. }
procedure SetWinPick2(Arg3: byte);

begin
  if Arg3<>0 then begin
    ShiftFlags := ShiftFlags or 32;
  end else begin
    ShiftFlags := ShiftFlags and 223;
  end;
end;


{ Update ShiftFlags. }
procedure SetWinPick3(Arg3: byte);

begin
  if Arg3<>0 then begin
    ShiftFlags := ShiftFlags or 16;
  end else begin
    ShiftFlags := ShiftFlags and 239;
  end;
end;


{ Update CnstArea31View, WinPArea22. }
procedure WinPickCopyText(Arg3: string);
var
  Value4: byte;

begin
  for Value4 := 25 downto 2 do begin
    CnstArea31View[Value4] := CnstArea31View[Value4-1];
  end;
  WinPArea22 := copy(Arg3, 1, 133);                                   { Extract the required part of the string. }
end;


{ Allocate storage for Value7. }
procedure RunWinPick3;
var
  Value5: byte;
  Value2: byte;
  Value6: byte;
  Value3: byte;
  Value7: pointer;
  Flag: boolean;  { boolean for RunWinPick3 }
  Temp2: TByteArray3;  { temp2 }
  Letter: char;  { letter }
  Value8: byte;
  Value9: byte;
  Value10: byte;
  Value11: byte;
  Temp3: boolean;  { temp3 }

  { Call RunWindows10 and PItems. }
  procedure ProcessWinPick; near;
  var
    Value12: byte;
    Value13: byte;

  begin
    RunWindows10(ord(WinPArea4), WinPArea5);
    for Value12 := 1 to WinPArea6 do begin
      for Value13 := 0 to ord(WinPArea7)-1 do begin
        PItems(Value7)^[Value12][Value13] := ReadCellAttr(ord(WinPArea4)+Value13, WinPArea5+Value12-1);
        PutCellAttr(ord(WinPArea4)+Value13, WinPArea5+Value12-1, char(Value11));
      end;
    end;
  end;


  { Allocate storage for Value7. }
  procedure WinPickReadKey; near;
  var
    Value12: byte;
    Value13: byte;

  begin
    for Value12 := 1 to WinPArea6 do begin
      for Value13 := 0 to ord(WinPArea7)-1 do begin
        PutCellAttr(ord(WinPArea4)+Value13, WinPArea5+Value12-1, PItems(Value7)^[Value12][Value13]);
      end;
    end;
  end;


begin
  if maxavail<5000 then begin                                         { Check the largest free heap block. }
    exit;
  end;
  Temp3 := MousArea8;
  if WinPArea8<>0 then begin
    MouseDrvUpdateMouseDrv17;
  end;
  getmem(Value7, 3325);
  Value11 := 0;
  for Value6 := 1 to byte(ScreenRows) do begin
    if ReadCellAttr(1, Value6)='q' then begin
      Value11 := 23;
    end;
  end;
  if Value11=0 then begin
    Value11 := 113;
  end;
  FileArea10 := 0;
  Flag := WinPArea18;
  WinPArea18 := false;
  DgroArea248 := 0;
  WindowsCallDos2(Value9, Value10);
  RunWindows3;
  Letter := UpdateOpCrt6;
  Value8 := UpdateOpCrt7;
  if WinPArea5+WinPArea6-1>ord(ScreenRows) then begin                 { Allow for the current screen height. }
    WinPArea5 := ord(ScreenRows)-(WinPArea6-1);
  end;
  if WinPArea7>ScreenCols then begin
    WinPArea7 := ScreenCols;
  end;
  if ord(WinPArea4)+ord(WinPArea7)>ord(ScreenCols) then begin
    WinPArea4 := chr(1);
  end;
  repeat
    if WinPArea8<>0 then begin
      UpdateMouseDrv(ord(WinPArea4), WinPArea5);
    end;
    ProcessWinPick;
    repeat
      if (WinPArea8<>0) and ((GetMouseDrv5<>WinPArea4) or (GetMouseDrv6<>WinPArea5)) then begin
        WinPickReadKey;
        WinPArea4 := GetMouseDrv5;
        WinPArea5 := GetMouseDrv6;
        if WinPArea5+WinPArea6-1>ord(ScreenRows) then begin           { Allow for the current screen height. }
          WinPArea5 := ord(ScreenRows)-WinPArea6+1;
        end;
        if ord(WinPArea4)>ord(ScreenCols)-ord(WinPArea7)+1 then begin
          WinPArea4 := char(ord(ScreenCols)-ord(WinPArea7)+1);
        end;
        UpdateMouseDrv(ord(WinPArea4), WinPArea5);
        ProcessWinPick;
      end;
      TaskEnvUpdateTaskEnv5;
    until GetScreSave or (WinPArea8<>0) and GetMouseDrv;
    if GetScreSave then begin
      LastKey := ScreSaveGetScreSave;                                 { Check the keyboard input. }
    end else if (WinPArea8<>0) and GetMouseDrv then begin
      DialArea5 := 0;
      LastKey := GetMouseDrv2;
      if LastKey=61184 then begin
        LastKey := 13;
        while not GetMouseDrv4(1, Temp2, SessArea3, MouseKeys) do begin
          TaskEnvUpdateTaskEnv5;
        end;
      end else if LastKey=60928 then begin
        WinPickReadKey;
        WinPArea4 := chr(1);
        WinPArea5 := 1;
        ProcessWinPick;
        UpdateMouseDrv(ord(WinPArea7), WinPArea6);
        Value5 := 1;
        Value2 := 1;
        while not GetMouseDrv4(2, Temp2, SessArea3, MouseKeys) do begin
          if (GetMouseDrv6<>WinPArea6) or (GetMouseDrv5<>WinPArea7) then begin
            WinPickReadKey;
            WinPArea7 := GetMouseDrv5;
            if WinPArea7>ScreenCols then begin                        { Allow for the width of the current screen. }
              WinPArea7 := ScreenCols;
            end else if WinPArea7<#1 then begin
              WinPArea7 := chr(1);
            end;
            WinPArea6 := GetMouseDrv6;
            if WinPArea6>25 then begin
              WinPArea6 := 25;
            end else if WinPArea6<1 then begin
              WinPArea6 := 1;
            end;
            UpdateMouseDrv(ord(WinPArea7), WinPArea6);
            ProcessWinPick;
          end;
        end;
      end;
      DialArea5 := 1;
    end;
    WinPickReadKey;
    case LastKey of                                                   { Check the keyboard input. }
      328: begin
        if GetWinPick4 then begin
          if WinPArea6>1 then begin
            dec(WinPArea6);
          end;
        end else begin
          dec(WinPArea5);
          if WinPArea5<1 then begin
            WinPArea5 := ord(ScreenRows)-WinPArea6+1;
          end;
        end;
      end;
      336: begin
        if GetWinPick4 then begin
          { Allow for the current screen height. }
          if (WinPArea6+WinPArea5>ord(ScreenRows)) and (WinPArea6<25) then begin
            dec(WinPArea5);
          end;
          if WinPArea6<25 then begin
            inc(WinPArea6);
          end;
        end else begin
          inc(WinPArea5);
          if WinPArea5+WinPArea6-1>ord(ScreenRows) then begin
            WinPArea5 := 1;
          end;
        end;
      end;
      331: begin
        if GetWinPick4 then begin
          if WinPArea7>#1 then begin
            dec(WinPArea7);
          end;
        end else begin
          dec(WinPArea4);
          if WinPArea4=#0 then begin
            WinPArea4 := chr(1);
          end;
        end;
      end;
      333: begin
        if GetWinPick4 then begin
          { Allow for the width of the current screen. }
          if (WinPArea7<ScreenCols) and (WinPArea7<#132) then begin
            inc(WinPArea7);
          end;
          if ord(WinPArea4)>ord(ScreenCols)-ord(WinPArea7)+1 then begin
            WinPArea4 := char(ord(ScreenCols)-ord(WinPArea7)+1);
          end;
        end else begin
          inc(WinPArea4);
          if ord(WinPArea4)>ord(ScreenCols)-ord(WinPArea7)+1 then begin
            WinPArea4 := char(ord(ScreenCols)-ord(WinPArea7)+1);
          end;
        end;
      end;
      327: begin
        if WinPArea4=#1 then begin
          WinPArea5 := 1;
        end else begin
          WinPArea4 := chr(1);
        end;
      end;
      335: begin
        { Allow for the width of the current screen. }
        if ord(WinPArea4)=ord(ScreenCols)-ord(WinPArea7)+1 then begin
          WinPArea5 := ord(ScreenRows)-WinPArea6+1;
        end else begin
          WinPArea4 := char(ord(ScreenCols)-ord(WinPArea7)+1);
        end;
      end;
      329: begin
        if WinPArea5>5 then begin
          dec(WinPArea5, 5);
        end else begin
          WinPArea5 := 1;
        end;
      end;
      337: begin
        if WinPArea5<ord(ScreenRows)-WinPArea6+1-5 then begin         { Allow for the current screen height. }
          inc(WinPArea5, 5);
        end else begin
          WinPArea5 := ord(ScreenRows)-WinPArea6+1;
        end;
      end;
      271: begin
        if WinPArea4>#10 then begin
          dec(WinPArea4, 10);
        end else begin
          WinPArea4 := chr(1);
        end;
      end;
      9: begin
        if ord(WinPArea7)<ord(ScreenCols)-10 then begin               { Allow for the width of the current screen. }
          if ord(WinPArea4)<ord(ScreenCols)-ord(WinPArea7)-10 then begin
            inc(WinPArea4, 10);
          end else begin
            WinPArea4 := char(ord(ScreenCols)-ord(WinPArea7)+1);
          end;
        end else begin
          WinPArea4 := char(ord(ScreenCols)-ord(WinPArea7)+1);
        end;
      end;
      13: begin
        for Value6 := WinPArea6 downto 1 do begin
          PByte(Value7)^ := 0;
          for Value3 := 0 to ord(WinPArea7)-1 do begin
            PStr132(Value7)^ := PStr132(Value7)^+ReadCellChar(ord(WinPArea4)+Value3, WinPArea5+Value6-1);
          end;
          WinPickCopyText(TrimRight(PStr132(Value7)^));
        end;
        WinPArea3 := WinPArea6;
      end;
      90, 122: begin
        WinPArea7 := ScreenCols;                                      { Allow for the width of the current screen. }
        if WinPArea7>#132 then begin
          WinPArea7 := chr(132);
        end;
        WinPArea4 := chr(1);
        WinPArea5 := 1;
        if (WinPArea6<>25) or (WinPArea7<>ScreenCols) then begin
          WinPArea6 := 25;
        end else begin
          WinPArea6 := 1;
        end;
      end;
    end;
  until (LastKey=27) or (LastKey=13);                                 { Check the keyboard input. }
  LastKey := 0;
  freemem(Value7, 3325);
  SetCursorPos(Value9, Value10);
  UpdateOpCrt5(ord(Letter), Value8);
  WinPArea18 := Flag;
  FileArea10 := 1;
  if Temp3 and (WinPArea8<>0) then begin
    MouseDrvUpdateMouseDrv16;
  end;
end;


{ Fill the buffer at Temp8.f. }
function WinPickGetWinPick22(Arg5: byte; Arg6: byte; Arg7: char; Arg8: char; Arg9: byte; var Arg11: openstring; Arg3:
  TCharSet): word;
var
  Idx: integer;
  Temp4: TByteArray136;  { temp4 }
  Value14: byte;
  Letter2: char;  { letter2 }
  Num: word;
  Temp5: shortint;  { temp5 }
  Value15: byte;
  Letter3: char;  { letter3 }
  Temp6: TByteArray9;  { temp6 }
  Temp7: TFields absolute Temp4;
  Value16: byte absolute Temp4;
  Temp8: TFields2 absolute Temp4;
  Temp9: TByteArray8 absolute Temp6;

  { Compute the result using RepeatChar. }
  function GetWinPick8(Arg14: string): string; near;
  var
    ArgView: byte absolute Arg14;

  begin
    if DialArea2=0 then begin
      GetWinPick8 := Arg14;
    end else begin
      GetWinPick8 := RepeatChar(DialArea2, ArgView);
    end;
  end;


  { Call delete and WriteColourAt. }
  procedure DrawWinPick; near;

  begin
    if Arg9<byte(Arg11[0]) then begin
      delete(Arg11, Arg9+1, 255);                                     { Remove characters from the string. }
    end;
    WriteColourAt(Arg5, Arg6, Letter2, GetWinPick8(Arg11));
    WriteAt(Arg5+byte(Arg11[0]), Arg6, RepeatChar(ord(WinPArea2), Arg9-byte(Arg11[0])));
    UpdateOpCrt5(Arg5+Idx, Arg6);
  end;


  { Fill the buffer at Temp8.f. }
  procedure DrawWinPick2; near;
  var
    Value12: byte;

  begin
    if WinPArea11=1 then begin
      WinPArea11 := 0;
      for Value12 := 0 to Arg9-1 do begin
        WriteAt(Arg5+Value12, Arg6, WinPArea2);
      end;
      fillchar(byte(Arg11[0]), Arg9, 0);                              { Initialise the work area. }
      Idx := 0;
      UpdateOpCrt5(Arg5, Arg6);
    end;
  end;


begin
  WinPArea9 := 0;
  WinPArea10 := 0;
  if UserArea6<>0 then begin
    WinPArea3 := 0;
  end;
  Temp5 := 0;
  WindowsCallDos2(Temp7.f, Value16);
  if WinPArea12 then begin
    RunWindows5;
  end else begin
    RunWindows3;
  end;
  fillchar(Temp8.f, 134, 0);                                          { Initialise the work area. }
  Temp8.f := Arg11;
  Arg11 := RepeatChar(0, Arg9);
  Arg11 := Temp8.f;
  Letter2 := GetWindows(ord(Arg8) and 247);
  if byte(Arg11[0])>Arg9 then begin
    delete(Arg11, Arg9+1, 255);
  end;
  Idx := byte(Arg11[0]);
  DrawWinPick;
  Value15 := 1;
  repeat
    LastKey := 0;                                                     { Check the keyboard input. }
    if (WinPArea11=0) and (Value15<>0) then begin
      Value15 := 0;
      Letter2 := Arg8;
      DrawWinPick;
    end;
    UpdateOpCrt5(Arg5+Idx, Arg6);
    if WinPArea17>0 then begin
      NewTimerSecs(Temp6, WinPArea17);
    end;
    while not GetMouseDrv3 and not GetScreSave do begin
      if (WinPArea17>0) and TimerExpired(Temp9) then begin            { Test for timeout. }
        LastKey := 13;
        break;
      end;
      TaskEnvUpdateTaskEnv5;
    end;
    if LastKey=0 then begin
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;
      end else begin
        LastKey := GetMouseDrv2;                                      { Check the keyboard input. }
      end;
    end;
    if LastKey=60928 then begin
      WinPArea9 := 1;
      LastKey := 27;
    end else if LastKey=61184 then begin
      WinPArea10 := 1;
      LastKey := 13;
    end;
    if LastKey<>27 then begin                                         { Check the keyboard input. }
      Num := LastKey;
      if ModeArea<>0 then begin
        for Value14 := 1 to 35 do begin
          if CnstArea4View[Value14]=GetWinPick10(LastKey) then begin
            LastKey := 4095;
          end;
        end;
      end;
      case LastKey of
        331: begin
          WinPArea11 := 0;
          if Idx>0 then begin
            dec(Idx);
          end;
        end;
        333: begin
          WinPArea11 := 0;
          if byte(Arg11[0])>Idx then begin
            inc(Idx);
          end;
        end;
        373: begin
          WinPArea11 := 0;
          delete(Arg11, Idx+1, 255);                                  { Remove characters from the string. }
          for Value14 := 0 to Arg9-1 do begin
            WriteAt(Arg5+Value14, Arg6, WinPArea2);
          end;
          WriteAt(Arg5, Arg6, GetWinPick8(Arg11));
        end;
        372: begin
          WinPArea11 := 0;
          inc(Idx);
          while (Arg11[Idx]<>' ') and (byte(Arg11[0])>Idx) do begin
            inc(Idx);
          end;
          while (Arg11[Idx]=' ') and (byte(Arg11[0])>Idx) do begin
            inc(Idx);
          end;
          dec(Idx);
          if Idx<=0 then begin
            Idx := 0;
          end else if byte(Arg11[0])<Idx then begin
            Idx := byte(Arg11[0]);
          end;
        end;
        371: begin
          WinPArea11 := 0;
          dec(Idx);
          if Arg11[Idx]=' ' then begin
            while (Arg11[Idx]=' ') and (Idx>0) do begin
              dec(Idx);
            end;
          end;
          while (Arg11[Idx]<>' ') and (Idx>0) do begin
            dec(Idx);
          end;
          if Idx<=0 then begin
            Idx := 0;
          end else if byte(Arg11[0])<Idx then begin
            Idx := byte(Arg11[0]);
          end;
        end;
        328: begin
          if (UserArea6<>0) and (InfoArea2=0) then begin
            inc(Temp5);
            if Temp5=26 then begin
              Temp5 := 1;
            end;
            Arg11 := copy(CnstArea31View[Temp5], 1, Arg9);            { Extract the required part of the string. }
            WinPArea11 := 1;
            Value15 := 1;
            Letter2 := GetWindows(ord(Arg8));
            Idx := byte(Arg11[0]);
            DrawWinPick;
          end;
        end;
        336: begin
          if (UserArea6<>0) and (InfoArea2=0) then begin
            dec(Temp5);
            if Temp5<=0 then begin
              Temp5 := 25;
            end;
            Arg11 := copy(CnstArea31View[Temp5], 1, Arg9);            { Extract the required part of the string. }
            WinPArea11 := 1;
            Value15 := 1;
            Letter2 := GetWindows(ord(Arg8));
            Idx := byte(Arg11[0]);
            DrawWinPick;
          end;
        end;
        327: begin
          WinPArea11 := 0;
          Idx := 0;
        end;
        335: begin
          WinPArea11 := 0;
          Idx := byte(Arg11[0]);
        end;
        338: begin
          WinPArea12 := not WinPArea12;
          if WinPArea12 then begin
            RunWindows5;
          end else begin
            RunWindows3;
          end;
        end;
        339: begin
          DrawWinPick2;
          if Arg9>Idx then begin
            delete(Arg11, Idx+1, 1);                                  { Remove characters from the string. }
            WriteAt(Arg5, Arg6, GetWinPick8(Arg11)+WinPArea2);
          end;
        end;
        8: begin
          WinPArea11 := 0;
          if Idx>0 then begin
            delete(Arg11, Idx, 1);
            WriteAt(Arg5, Arg6, GetWinPick8(Arg11)+WinPArea2);
            dec(Idx);
          end;
        end;
        376: begin
          if SetuArea8<>0 then begin
            Arg11 := UpdateApmiApmo4(Arg11);
            DrawWinPick;
          end;
        end;
        377: begin
          if SetuArea8=0 then begin
            Arg11 := UpdateApmiApmo3(Arg11);
            DrawWinPick;
          end;
        end;
        286, 16..255: begin
          if (ord(LastKeyCh) in Arg3) or (LastKey=286) then begin     { Check the keyboard input. }
            DrawWinPick2;
            if (Arg9>Idx) and (byte(Arg11[0])<=Arg9) then begin
              if (SetuArea8<>0) and (LastKey<>286) then begin
                if byte(Arg11[0])=Idx then begin
                  Arg11 := Arg11+UpdateApmiApmo2(ord(LastKeyCh));
                end else if WinPArea12 and (byte(Arg11[0])<Arg9) then begin
                  insert(UpdateApmiApmo2(ord(LastKeyCh)), Arg11, Idx+1);
                end else begin
                  Arg11[Idx+1] := UpdateApmiApmo2(ord(LastKeyCh));
                end;
              end else begin
                if LastKey=286 then begin                             { Check the keyboard input. }
                  if Idx>0 then begin
                    Letter3 := Arg11[Idx];
                  end else begin
                    Letter3 := chr(0);
                  end;
                  if WinPickGetAscii(CentreCol-20, 2, ord(DgroArea268), DgroArea266, DgroArea264, ord(DgroArea267),
  Letter3, 0)=27 then begin
                    LastKey := 65278;
                  end else if ord(Letter3) in Arg3 then begin
                    LastKey := ord(Letter3);
                  end else begin
                    LastKey := 65278;                                 { Check the keyboard input. }
                  end;
                end;
                if LastKey<>65278 then begin
                  if byte(Arg11[0])=Idx then begin
                    Arg11 := Arg11+LastKeyCh;
                  end else if WinPArea12 then begin
                    if byte(Arg11[0])<Arg9 then begin
                      insert(LastKeyCh, Arg11, Idx+1);
                    end else begin
                      dec(Idx);
                    end;
                  end else begin
                    Arg11[Idx+1] := LastKeyCh;
                  end;
                  LastKey := 0;                                       { Check the keyboard input. }
                end;
              end;
              if byte(Arg11[0])>Idx then begin
                inc(Idx);
              end;
              WriteAt(Arg5, Arg6, GetWinPick8(Arg11));
            end;
          end;
        end;
      end;
    end;
  { Check the keyboard input. }
  until (LastKey=27) or ((LastKey=13) or ((LastKey=4095) or (InfoArea2<>0) and ((LastKey=328) or ((LastKey=336) or ((
    LastKey=271) or ((LastKey=9) or (LastKey>=315) and (LastKey<=324)))))));
  if InfoArea2=0 then begin
    if LastKey=4095 then begin
      LastKey := Num;
    end else if LastKey=27 then begin
      Arg11 := Temp8.f;
    end else if (Arg11<>WinPArea22) and (UserArea6<>0) then begin
      WinPickCopyText(Arg11);
    end;
  end;
  UserArea76 := Arg7;
  ProcessWindows3(Arg5, Arg6, 32, Arg9);
  WriteAt(Arg5, Arg6, GetWinPick8(Arg11));
  SetCursorPos(Temp7.f, Value16);
  WinPArea11 := 1;
  ModeArea := 0;
  WinPArea17 := 0;
  fillchar(ModeArea35, 70, 0);                                        { Initialise the work area. }
  WinPickGetWinPick22 := LastKey;
end;


{ Update UserArea6, LastKey and call WriteAt. }
function DrawWinPick3(Arg7: byte; Arg8: byte; Arg9: byte; Arg10: byte; Arg11: byte; Arg12: byte; var Arg3): word;
var
  Value17: TStr3;
  Value7: word;
  Value18: byte absolute Value7;

begin
  Value17 := LongStr(word(byte(Arg3)));
  UserArea6 := 0;
  { Check the keyboard input. }
  LastKey := WinPickGetWinPick22(Arg7, Arg8, char(Arg9), char(Arg10), Arg11, Value17, WinPArea);
  UserArea6 := 1;
  Value7 := LeadingNumber(Value17);
  if Arg12<Value7 then begin
    byte(Arg3) := Arg12;
  end else begin
    byte(Arg3) := Value18;
  end;
  WriteAt(Arg7, Arg8, PadRight(LongStr(word(byte(Arg3))), Arg11));
  DrawWinPick3 := LastKey;
end;


{ Update UserArea6, LastKey. }
function GetWinPick9(Arg9: byte; Arg10: byte; Arg11: byte; Arg12: byte; var Arg3): word;
var
  Value3: TStr1;
  Value17: TByteArray2;
  Temp10: TFields3 absolute Value3;

begin
  Value3 := char(Arg3);
  UserArea6 := 0;
  { Check the keyboard input. }
  LastKey := WinPickGetWinPick22(Arg9, Arg10, char(Arg11), char(Arg12), 1, Value3, SetuArea);
  UserArea6 := 1;
  char(Arg3) := Temp10.f;
  GetWinPick9 := LastKey;
end;


{ Update UserArea6, LastKey and call WriteAt. }
function DrawWinPick4(Arg7: byte; Arg8: byte; Arg9: byte; Arg10: byte; Arg11: byte; Arg12: word; var Arg3): word;
var
  Value7: TStr5;

begin
  Value7 := LongStr(word(Arg3));
  UserArea6 := 0;
  { Check the keyboard input. }
  LastKey := WinPickGetWinPick22(Arg7, Arg8, char(Arg9), char(Arg10), Arg11, Value7, WinPArea);
  UserArea6 := 1;
  word(Arg3) := LeadingNumber(Value7);
  if word(Arg3)>Arg12 then begin
    word(Arg3) := Arg12;
  end;
  WriteAt(Arg7, Arg8, PadRight(LongStr(word(Arg3)), Arg11));
  DrawWinPick4 := LastKey;
end;


{ Update UserArea6, LastKey and call WriteAt. }
function DrawWinPick5(Arg7: byte; Arg8: byte; Arg9: byte; Arg10: byte; Arg11: byte; Arg12: word; var Arg3): word;
var
  Value7: TStr5;

begin
  Value7 := LongStr(integer(Arg3));
  UserArea6 := 0;
  { Check the keyboard input. }
  LastKey := WinPickGetWinPick22(Arg7, Arg8, char(Arg9), char(Arg10), Arg11, Value7, WinPArea+[45]);
  UserArea6 := 1;
  integer(Arg3) := LeadingNumber(Value7);
  if integer(Arg3)>Arg12 then begin
    integer(Arg3) := Arg12;
  end;
  WriteAt(Arg7, Arg8, PadRight(LongStr(integer(Arg3)), Arg11));
  DrawWinPick5 := LastKey;
end;


{ Update Temp3, UserArea6, LastKey and call WriteAt. }
function DrawWinPick6(Arg6: byte; Arg7: byte; Arg8: byte; Arg9: byte; Arg10: byte; Arg12: pointer; var Arg3): word;
var
  Temp3: TStr15;  { LongStr result }
  ArgView2: longint absolute Arg12;

begin
  Temp3 := LongStr(longint(Arg3));
  UserArea6 := 0;
  { Check the keyboard input. }
  LastKey := WinPickGetWinPick22(Arg6, Arg7, char(Arg8), char(Arg9), Arg10, Temp3, WinPArea);
  UserArea6 := 1;
  longint(Arg3) := LeadingNumber(Temp3);
  if longint(Arg3)>ArgView2 then begin
    longint(Arg3) := ArgView2;
  end;
  WriteAt(Arg6, Arg7, PadRight(LongStr(longint(Arg3)), Arg10));
  DrawWinPick6 := LastKey;
end;


{ Update Total, ArgView2, Temp3 and call insert. }
function DrawWinPick7(Arg6: byte; Arg7: byte; Arg8: byte; Arg9: byte; Arg10: byte; Arg12: pointer; var Arg3): word;
var
  Temp3: TStr15;  { LongStr result }
  Total: longint;  { total }
  Value19: byte;
  ArgView2: longint absolute Arg12;
  Value20: byte absolute Temp3;

begin
  Total := 1;
  for Value19 := 1 to WinPArea21 do begin
    Total := Total*10;
  end;
  ArgView2 := ArgView2*Total;
  if (ArgView2<0) or (ArgView2>9999999) then begin
    ArgView2 := 9999999;
  end;
  if longint(Arg3)>9999999 then begin
    longint(Arg3) := 9999999;
  end;
  if pointer(longint(Arg3))=nil then begin
    Temp3 := '0';
    if WinPArea21<>0 then begin
      Temp3 := Temp3+WinPArea19;
      for Value19 := 1 to WinPArea21 do begin
        Temp3 := Temp3+'0';
      end;
    end;
  end else if WinPArea21=0 then begin
    Temp3 := LongStr(longint(Arg3));
  end else begin
    if longint(Arg3)<Total then begin
      Temp3 := ZeroPad(longint(Arg3), WinPArea21);
    end else begin
      Temp3 := LongStr(longint(Arg3));
    end;
    insert(WinPArea19, Temp3, Value20-WinPArea21+1);                  { Insert the text at the requested position. }
  end;
  UserArea6 := 0;
  LastKey := WinPickGetWinPick22(Arg6, Arg7, char(Arg8), char(Arg9), Arg10, Temp3, WinPArea+[ord(WinPArea20)]);
  UserArea6 := 1;
  if pos(WinPArea20, Temp3)<>0 then begin
    longint(Arg3) := LeadingNumber(copy(Temp3, 1, pos(WinPArea20, Temp3)-1))*Total;
    Temp3 := copy(Temp3, pos(WinPArea20, Temp3)+1, WinPArea21);
    if Value20=WinPArea21 then begin
      inc(longint(Arg3), LeadingNumber(Temp3));
    end else if Value20=WinPArea21-1 then begin
      inc(longint(Arg3), LeadingNumber(Temp3)*10);
    end else if Value20=WinPArea21-1-1 then begin
      inc(longint(Arg3), LeadingNumber(Temp3)*100);
    end else if Value20=WinPArea21-3 then begin
      inc(longint(Arg3), LeadingNumber(Temp3)*1000);
    end;
  end else begin
    longint(Arg3) := LeadingNumber(Temp3)*Total;
  end;
  if longint(Arg3)>ArgView2 then begin
    longint(Arg3) := ArgView2;
  end;
  if longint(Arg3)<0 then begin
    longint(Arg3) := 0;
  end;
  WriteAt(Arg6, Arg7, StrUtilCopyData(TrimRight(StrUtilDeleteText4(longint(Arg3))), Arg10));
  DrawWinPick7 := LastKey;                                            { Check the keyboard input. }
end;


{ Update LastKey. }
function WinPickGetWinPick23(Arg9: byte; Arg10: byte; Arg11: byte; Arg12: byte; var Arg3): word;
var
  Value7: TStr5;

begin
  Value7 := ZeroPad(word(Arg3) div 60, 2)+':'+ZeroPad(word(Arg3) mod 60, 2);
  { Check the keyboard input. }
  LastKey := WinPickGetWinPick22(Arg9, Arg10, char(Arg11), char(Arg12), 5, Value7, WinPArea+[58]);
  if LastKey=13 then begin
    Value7 := TrimChars(Value7, [58]);
    word(Arg3) := LeadingNumber(copy(Value7, 1, 2))*60+LeadingNumber(copy(Value7, 3, 2));
    if word(Arg3)>1440 then begin
      word(Arg3) := 1440;
    end;
  end;
end;


{ Update LastKey. }
procedure WinPickUpdateWinPick20;

begin
  while GetScreSave do begin
    LastKey := ScreSaveGetScreSave;                                   { Check the keyboard input. }
  end;
  LastKey := 0;
end;


{ Set the result to Arg3 or Arg3-32. }
function GetWinPick10(Arg3: word): word;

begin
  GetWinPick10 := Arg3;
  if (Arg3>=97) and (Arg3<=122) then begin
    GetWinPick10 := Arg3-32;
  end;
end;


{ Select the help file and topic for the current menu. }
procedure SetHelpTopic(HelpFile: string; Topic: string);

begin
  SetuArea3 := HelpFile;
  SetuArea4 := Topic;
  SetuArea5 := 0;
  SetuArea7 := 1;
  SetuArea6 := 1;
end;


{ Fill the buffer at HelpArea. }
function PickItem(Arg7: byte; Arg8: byte; var Arg10; Arg11: byte; Arg12: byte; Arg13: byte; Arg3: byte): word;
var
  Value6: char;
  Value3: byte;
  Value21: byte;
  Value17: byte;
  Flag2: byte;  { argument to ReadCellChar }
  Value7: byte;
  Temp11: TByteArray132;  { temp11 }
  Num2: word;
  Value22: byte;
  Value23: byte;
  Value24: byte;
  Letter4: char;  { argument to SetuArea13 }
  Value25: byte;
  Flag3: boolean;  { boolean for PickItem }
  Temp12: TFields6 absolute Num2;
  Value26: byte absolute Num2;

begin
  Flag3 := Arg8<=25;
  Letter4 := UpdateOpCrt6;
  Value25 := UpdateOpCrt7;
  LastKey := 0;                                                       { Check the keyboard input. }
  MouseDrvUpdateMouseDrv17;
  WinPArea9 := 0;
  WinPArea10 := 0;
  if WinPArea15=#0 then begin
    WinPArea15 := ScreenRows;
  end;
  if byte(Arg10)>Arg8 then begin
    byte(Arg10) := Arg8;
  end else if byte(Arg10)<=1 then begin
    byte(Arg10) := 1;
  end;
  Value6 := UserArea76;
  if (Arg3<>1) and (Arg3<>2) then begin
    fillchar(HelpArea, 2025, 0);                                      { Initialise the work area. }
  end;
  Flag2 := 0;
  Value17 := byte(Arg10);
  if Arg13=0 then begin
    if CnstArea124View[WindArea3].a=0 then begin
      Value21 := ord(CnstArea125View[WindArea3].a)-CnstArea126View[WindArea3].a-1;
    end else begin
      Value21 := ord(CnstArea125View[WindArea3].a)-CnstArea126View[WindArea3].a-1-1;
    end;
  end else begin
    Value21 := Arg13;
  end;
  RunWindows4;
  repeat
    StartClock(6);                                                    { Mark the start of the interval. }
    StarArea35;
    if Flag3 and not CnstArea2View[Value17] then begin
      while not CnstArea2View[Value17] and ((Value17<Arg8) and (Value17<25)) do begin
        inc(Value17);
      end;
      if not CnstArea2View[Value17] then begin
        while not CnstArea2View[Value17] and (Value17>1) do begin
          dec(Value17);
        end;
      end;
    end;
    if Flag2<>Value17 then begin
      for Value7 := Arg12 to Value21 do begin
        Temp12.f[Value7] := ReadCellAttr(Value7, Value17+Arg7-1);
        PutCellAttr(Value7, Value17+Arg7-1, char(Arg11));
      end;
      Value7 := Arg12;
      while (ReadCellChar(Value7, Value17+Arg7-1)=' ') and (Value7<Value21) do begin
        inc(Value7);
      end;
      Value23 := Value7;
    end;
    { Check the keyboard input. }
    if Flag3 and ((Arg3=1) and ((LastKey<>10) and (Value17<=Arg8))) then begin
      WinPArea18 := false;
      UserArea76 := WinPArea16;
      WindowsCopyText(WinPArea14, ord(WinPArea15), PadRight(CnstArea27View[Value17], WinPArea13));
      WinPArea18 := true;
    end;
    if LastKey=10 then begin
      LastKey := 0;
    end;
    if Value23<>0 then begin
      UpdateOpCrt5(Value23, Value17+Arg7-1);
    end else if ExtPArea26<>0 then begin
      if Flag3 and (Arg3=1) then begin
        RunWindows10(WinPArea14, ord(WinPArea15));
      end else begin
        UpdateOpCrt12(1000);
        ApTimerUpdateApTimer2(50);
        UpdateOpCrt12(800);
        ApTimerUpdateApTimer2(50);
        UpdateOpCrt13;
      end;
    end;
    if WinPArea8<>0 then begin
      MouseDrvUpdateMouseDrv16;
    end;
    while not GetMouseDrv3 and ((SetuArea13(Letter4, Value25)=0) and not GetScreSave) do begin
      ScrArea15;
      TaskEnvUpdateTaskEnv5;
    end;
    if GetScreSave then begin
      LastKey := ScreSaveGetScreSave;                                 { Check the keyboard input. }
    end else if GetMouseDrv then begin
      LastKey := GetMouseDrv2;
      if LastKey=61184 then begin
        WinPArea10 := 1;
      end else if LastKey=60928 then begin
        WinPArea9 := 1;
      end;
    end;
    if LastKey=60928 then begin
      LastKey := 27;                                                  { Check the keyboard input. }
    end;
    MouseDrvUpdateMouseDrv17;
    Flag2 := Value17;
    Num2 := GetWinPick10(LastKey);
    if ModeArea<>0 then begin
      for Value7 := 1 to 35 do begin
        if CnstArea4View[Value7]=GetWinPick10(LastKey) then begin
          LastKey := 4095;
        end;
      end;
    end;
    { Check the keyboard input. }
    if (LastKey<>27) and ((LastKey<>301) and ((LastKey<>4095) and (LastKey<>65535))) then begin
      case LastKey of
        10: begin
          Value23 := 0;
        end;
        315: begin
          Value3 := Value21;
          Value24 := Arg3;
          SetuArea5 := 0;
          while Value21-Arg12+1+1>41 do begin
            dec(Value21);
          end;
          for Value7 := Arg12 to Value21 do begin
            SetuArea5View := SetuArea5View+ReadCellChar(Value7, Flag2+Arg7-1);
          end;
          SetuArea5View := UpdateApmiApmo4(TrimRight(TrimLeft(SetuArea5View)))+'^';
          ModeArea12;
          Value21 := Value3;
          SetuArea5 := 0;
          Arg3 := Value24;
        end;
        328, 271: begin
          if Value17>1 then begin
            dec(Value17);
          end else begin
            Value17 := Arg8;
          end;
          if Flag3 and (Value17<=25) then begin
            while not CnstArea2View[Value17] and (Value17>1) do begin
              dec(Value17);
            end;
            if (Value17=1) and not CnstArea2View[Value17] then begin
              Value17 := Arg8;
            end;
            while not CnstArea2View[Value17] and (Value17>1) do begin
              dec(Value17);
            end;
          end;
        end;
        336, 9: begin
          if Value17<Arg8 then begin
            inc(Value17);
          end else begin
            Value17 := 1;
          end;
          if Flag3 and (Value17<=25) then begin
            while not CnstArea2View[Value17] and (Value17<Arg8) do begin
              inc(Value17);
            end;
            if (Value17=Arg8) and not CnstArea2View[Value17] then begin
              Value17 := 1;
            end;
            while not CnstArea2View[Value17] and (Value17<Arg8) do begin
              inc(Value17);
            end;
          end;
        end;
        327, 329: begin
          Value17 := 1;
          if Flag3 and (Value17<=25) then begin
            while not CnstArea2View[Value17] and (Value17<Arg8) do begin
              inc(Value17);
            end;
          end;
        end;
        335, 337: begin
          Value17 := Arg8;
          if Flag3 and (Value17<=25) then begin
            while not CnstArea2View[Value17] and (Value17>1) do begin
              dec(Value17);
            end;
          end;
        end;
      else
        Value22 := 0;
        Value7 := 1;
        while (Value7<=Arg8) and (Value22=0) do begin
          { Check the keyboard input. }
          if (LastKey=61184) and ((Value7+WindArea11+Arg7-1=ord(FileArea28)) and ((SetuArea9<>0) or Flag3 and
  CnstArea2View[Value7])) then
    begin
            Value22 := Value7;
          end else if Flag3 and ((CnstArea3View[Value7]=UpdateApmiApmo2(ord(LastKeyCh))) and ((CnstArea3View[Value7]<>#0)
  and (((
    SetuArea9<>0) or CnstArea2View[Value7]) and (LastKey<256)))) then begin
            Value22 := Value7;
          end;
          inc(Value7);
        end;
        if Value22<>0 then begin
          if Flag3 and ((Arg3=1) and ((Value17<>Value22) and (Value17<=25))) then begin
            WinPArea18 := false;
            UserArea76 := WinPArea16;
            WindowsCopyText(WinPArea14, ord(WinPArea15), PadRight(CnstArea27View[Value22], WinPArea13));
            WinPArea18 := true;
          end;
          Value17 := Value22;
          if Flag2<>Value17 then begin
            for Num2 := Arg12 to Value21 do begin
              PutCellAttr(Value26, Flag2+Arg7-1, Temp12.f[Num2]);
              Temp12.f[Num2] := ReadCellAttr(Value26, Value17+Arg7-1);
              PutCellAttr(Value26, Value17+Arg7-1, char(Arg11));
            end;
          end;
          Flag2 := Value17;
          LastKey := 13;                                              { Check the keyboard input. }
        end;
      end;
    end;
    if (Flag2<>Value17) and ((LastKey<>4095) and (LastKey<>65535)) then begin
      for Value7 := Arg12 to Value21 do begin
        PutCellAttr(Value7, Flag2+Arg7-1, Temp12.f[Value7]);
      end;
    end;
  until (LastKey=13) or ((LastKey=27) or ((LastKey=4095) or ((LastKey=65535) or (LastKey=301))));
  for Value7 := Arg12 to Value21 do begin
    PutCellAttr(Value7, Value17+Arg7-1, Temp12.f[Value7]);
  end;
  byte(Arg10) := Value17;
  if (LastKey=27) or (LastKey=301) then begin                         { Check the keyboard input. }
    PickItem := 27;
  end else if (LastKey=13) or (LastKey=32) then begin
    PickItem := 13;
  end else if LastKey=4095 then begin
    for Value7 := 1 to 35 do begin
      if CnstArea4View[Value7]=Num2 then begin
        PickItem := CnstArea4View[Value7];
      end;
    end;
  end else if LastKey=65535 then begin
    PickItem := 65535;
  end;
  if Arg3<>2 then begin
    SetuArea9 := 1;
    for Value7 := 1 to 25 do begin
      CnstArea2View[Value7] := true;
      CnstArea3View[Value7] := chr(255);
    end;
    ModeArea := 0;
    fillchar(ModeArea35, 70, 0);                                      { Initialise the work area. }
    WinPArea13 := 80;
    WinPArea14 := 1;
    WinPArea15 := chr(0);
  end;
  ModeArea12Count := longint(@WinPickUpdateWinPick16);
  UpdateOpCrt5(ord(Letter4), Value25);
  LastKey := 0;
  UserArea76 := Value6;
  MouseDrvUpdateMouseDrv17;
end;


{ Dispatch on LastKey and call OpenWindow, RunWindows4. }
function WinPickGetWinPick24(Arg8: byte; Arg9: byte; Arg10: byte; Arg11: char; Arg12: byte; var Arg3): word;
var
  Value6: byte;
  Value3: byte;
  Value21: char;
  Value17: byte;
  Flag2: boolean;  { boolean for WinPickGetWinPick24 }

  { Dispatch on LastKey and call WriteColourAt, OpenWindow. }
  procedure WinPickUpdateColor; near;
  var
    Value12: byte;
    Value13: byte;

  begin
    if Flag2 then begin
      Value17 := 128;
    end else begin
      Value17 := 0;
    end;
    for Value13 := 0 to 7 do begin
      for Value12 := 0 to 15 do begin
        { Display the text with its screen attribute. }
        WriteColourAt(Value12+3, Value13+4, char(Value13*16+Value12+Value17), 'þ');
      end;
    end;
  end;


begin
  if byte(Arg3) and 128=128 then begin
    Flag2 := true;
  end else begin
    Flag2 := false;
  end;
  byte(Arg3) := byte(Arg3) and 127;
  { Save the screen for the dialogue. }
  OpenWindow(Arg8, Arg9, char(Arg8+21), char(Arg9+16), char(Arg10), Arg11, 3, 1, char(30), ' Select color ');
  RunWindows4;
  WriteColourAt(1, 13, Arg11, ' B-Blink/Intensity ');
  WinPickUpdateColor;
  Value6 := byte(Arg3) mod 16;
  Value3 := byte(Arg3) div 16;
  repeat
    WriteColourAt(Value6+3, Value3+4, char(Value3*16+Value6+Value17), #15);
    UserArea76 := char(Value3*16+Value6+Value17);
    WriteAt(1, 2, '    Sample color    ');
    Value21 := UserArea76;
    UserArea76 := Arg11;
    WriteAt(3, 14, GetStrUtil11(ord(Value21))+','+VideHelpGetVideHelp3(ord(Value21))+'h,'+NumberField(word(ord(Value21)),
  3));
    WriteAt(3, 3, '                ');
    WriteAt(Value6+3, 3, #25);
    WriteAt(3, 12, '                ');
    WriteAt(Value6+3, 12, #24);
    for Value21 := chr(0) to chr(7) do begin
      WriteAt(2, ord(Value21)+4, ' ');
      WriteAt(19, ord(Value21)+4, ' ');
    end;
    WriteAt(2, Value3+4, #26);
    WriteAt(19, Value3+4, #27);
    UpdateOpCrt5(Value6+3, Value3+4);
    if WinPArea8<>0 then begin
      MouseDrvUpdateMouseDrv16;
      SetMouseWindow(Arg8+1, Arg9+1, Arg8+20, Arg9+15);
    end;
    while not GetMouseDrv3 and not GetScreSave do begin
    end;
    { Display the text with its screen attribute. }
    WriteColourAt(Value6+3, Value3+4, char(Value3*16+Value6+Value17), 'þ');
    if GetScreSave then begin
      LastKey := ScreSaveGetScreSave;
    end else if GetMouseDrv then begin
      LastKey := GetMouseDrv2;
      if LastKey=60928 then begin
        LastKey := 27;
      end else if (LastKey=61184) and ((FileArea27>=#3) and ((FileArea28>=#4) and ((FileArea27<=#18) and (FileArea28<=
  #11)))) then begin
        Value6 := ord(FileArea27)-3;
        Value3 := ord(FileArea28)-4;
        LastKey := 13;                                                { Check the keyboard input. }
      end;
    end;
    if WinPArea8<>0 then begin
      MouseDrvUpdateMouseDrv17;
      RunMouseDrv4;
    end;
    case LastKey of
      327: begin
        Value3 := 0;
        Value6 := 0;
      end;
      328: begin
        if Value3=0 then begin
          Value3 := 7;
        end else begin
          dec(Value3);
        end;
      end;
      336: begin
        if Value3=7 then begin
          Value3 := 0;
        end else begin
          inc(Value3);
        end;
      end;
      333: begin
        if Value6=15 then begin
          Value6 := 0;
        end else begin
          inc(Value6);
        end;
      end;
      331: begin
        if Value6=0 then begin
          Value6 := 15;
        end else begin
          dec(Value6);
        end;
      end;
      66, 98: begin
        Flag2 := not Flag2;
        WinPickUpdateColor;
      end;
    end;
  until (LastKey=13) or ((LastKey=27) or (LastKey=32));               { Check the keyboard input. }
  if LastKey<>27 then begin
    if Flag2 then begin
      byte(Arg3) := Value3*16+Value6 or 128;
    end else begin
      byte(Arg3) := Value3*16+Value6;
    end;
  end;
  WinPickGetWinPick24 := LastKey;
  LastKey := 0;
  CloseWindow;
end;


{ Dispatch on LastKey and call OpenWindow, RunWindows4. }
function WinPickGetAscii(Arg6: byte; Arg7: byte; Arg8: byte; Arg9: char; Arg10: char; Arg11: byte; var Arg13; Arg3:
  byte): word;
var
  Value6: byte;
  Value3: byte;
  Value21: byte;

begin
  if ExtPArea26<>0 then begin
    { Save the screen for the dialogue. }
    OpenWindow(1, 1, ScreenCols, ScreenRows, char(0), char(0), 0, 0, char(0), '');
  end;
  if Arg3<>0 then begin
    OpenWindow(Arg6, Arg7, char(Arg6+37), char(Arg7+23), Arg9, Arg10, 3, 1, char(Arg11), ' Ascii chart ');
  end else begin
    OpenWindow(Arg6, Arg7, char(Arg6+38), char(Arg7+23), Arg9, Arg10, 3, 1, char(Arg11), ' Select character ');
  end;
  RunWindows4;
  UserArea76 := Arg10;
  for Value3 := 0 to 15 do begin
    for Value6 := 0 to 15 do begin
      WriteAt(Value6 shl 1+4, Value3+4, chr(Value3*16+Value6));
    end;
  end;
  if Arg3<>0 then begin
    while not GetScreSave do begin
    end;
    LastKey := ScreSaveGetScreSave;                                   { Check the keyboard input. }
  end else begin
    WriteAt(6, 21, 'Alt-num keypad to position');
    UserArea76 := Arg10;
    WriteAt(3, 2, '   ASCII     HEX dd BIN ');
    UserArea76 := Arg9;
    Value6 := byte(Arg13) mod 16;
    Value3 := byte(Arg13) div 16;
    repeat
      PutCellAttr(Value6 shl 1+4, Value3+4, char(Arg8));
      WriteAt(4, 2, chr(Value3*16+Value6));
      WriteAt(12, 2, NumberField(word(lo(Value3*16+Value6)), 3));
      WriteAt(20, 2, VideHelpGetVideHelp3(Value3*16+Value6));
      WriteAt(27, 2, VideHelpGetVideHelp4(word(lo(Value3*16+Value6)), 8));
      WriteAt(3, 3, '                                ');
      WriteAt(Value6 shl 1+4, 3, #25);
      WriteAt(3, 20, '                                ');
      WriteAt(Value6 shl 1+4, 20, #24);
      for Value21 := 0 to 15 do begin
        WriteAt(2, Value21+4, ' ');
        WriteAt(35, Value21+4, ' ');
      end;
      WriteAt(2, Value3+4, #26);
      WriteAt(35, Value3+4, #27);
      UpdateOpCrt5(4, 2);
      if WinPArea8<>0 then begin
        MouseDrvUpdateMouseDrv16;
        SetMouseWindow(Arg6+1, Arg7+1, Arg6+36, Arg7+21);
      end;
      while not GetMouseDrv3 and not GetScreSave do begin
      end;
      PutCellAttr(Value6 shl 1+4, Value3+4, Arg10);
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;                               { Check the keyboard input. }
      end else if GetMouseDrv then begin
        LastKey := GetMouseDrv2;
        if LastKey=60928 then begin
          LastKey := 27;
        end else if (LastKey=61184) and ((FileArea27>=#4) and ((FileArea28>=#4) and ((FileArea27<='"') and (FileArea28<=
  #19)))) then
    begin
          Value6 := (ord(FileArea27)-4) shr 1;
          Value3 := ord(FileArea28)-4;
          LastKey := 13;
        end;
      end;
      if WinPArea8<>0 then begin
        MouseDrvUpdateMouseDrv17;
        RunMouseDrv4;
      end;
      case LastKey of                                                 { Check the keyboard input. }
        0..12, 14..26, 28..255: begin
          Value3 := LastKey div 16;
          Value6 := LastKey mod 16;
        end;
        327: begin
          Value3 := 0;
          Value6 := 0;
        end;
        328: begin
          if Value3=0 then begin
            Value3 := 15;
          end else begin
            dec(Value3);
          end;
        end;
        336: begin
          if Value3=15 then begin
            Value3 := 0;
          end else begin
            inc(Value3);
          end;
        end;
        333: begin
          if Value6=15 then begin
            Value6 := 0;
          end else begin
            inc(Value6);
          end;
        end;
        331: begin
          if Value6=0 then begin
            Value6 := 15;
          end else begin
            dec(Value6);
          end;
        end;
      end;
    until (LastKey=13) or ((LastKey=27) or (LastKey=32));             { Check the keyboard input. }
    if LastKey<>27 then begin
      byte(Arg13) := Value3*16+Value6;
    end;
    WinPickGetAscii := LastKey;
    LastKey := 0;
  end;
  CloseWindow;
  if ExtPArea26<>0 then begin
    CloseWindow;
  end;
end;


{ Fill the buffer at WinPArea22. }
procedure WinPickClearWinPick2;
var
  Value5: byte;

begin
  StarArea35Count := longint(@WinPickUpdateWinPick16);
  ScrArea15Count := longint(@WinPickUpdateWinPick16);
  StarArea36 := longint(@WinPickUpdateWinPick15);
  SetuArea13Count := longint(@WinPickGetWinPick18);
  ModeArea12Count := longint(@WinPickUpdateWinPick16);
  fillchar(WinPArea22, 3325, 0);                                      { Initialise the work area. }
  for Value5 := 1 to 25 do begin
    CnstArea2View[Value5] := true;
    CnstArea3View[Value5] := chr(255);
  end;
  fillchar(HelpArea, 2025, 0);
  fillchar(ModeArea35, 70, 0);
end;


{ Call WinPickClearWinPick2. }
procedure WinPickUpdateWinPick21;

begin
  WinPickClearWinPick2;
end;

end.
