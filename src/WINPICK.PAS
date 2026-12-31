{ Colour picker. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit WinPick;
interface
uses Imports;
procedure WinPickUpdateWinPick15;
procedure UpdateWinPick;
function GetWinPick(Arg8: word; Arg4: word; Arg5: word; Arg3: word): byte;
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
function WinPickGetWinPick22(Arg12: byte; Arg9: byte; Arg10: char; Arg6: char; Arg11: byte; var Arg8: openstring; Arg3:
  TCharSet): word;
function DrawWinPick3(Arg10: byte; Arg6: byte; Arg11: byte; Arg7: byte; Arg8: byte; Arg4: byte; var Arg3): word;
function GetWinPick9(Arg11: byte; Arg7: byte; Arg8: byte; Arg4: byte; var Arg3): word;
function DrawWinPick4(Arg10: byte; Arg6: byte; Arg11: byte; Arg7: byte; Arg8: byte; Arg4: word; var Arg3): word;
function DrawWinPick5(Arg10: byte; Arg6: byte; Arg11: byte; Arg7: byte; Arg8: byte; Arg4: word; var Arg3): word;
function DrawWinPick6(Arg9: byte; Arg10: byte; Arg6: byte; Arg11: byte; Arg7: byte; Arg4: pointer; var Arg3): word;
function DrawWinPick7(Arg9: byte; Arg10: byte; Arg6: byte; Arg11: byte; Arg7: byte; Arg4: pointer; var Arg3): word;
function WinPickGetWinPick23(Arg11: byte; Arg7: byte; Arg8: byte; Arg4: byte; var Arg3): word;
procedure WinPickUpdateWinPick20;
function GetWinPick10(Arg3: word): word;
procedure SetHelpTopic(HelpFile: string; Topic: string);
function PickItem(Arg10: byte; Arg6: byte; var Arg7; Arg8: byte; Arg4: byte; Arg5: byte; Arg3: byte): word;
procedure UpdateWinPick2;
implementation
function WinPickCallDos: byte; near; forward;
procedure WinPickClearWinPick2; near; forward;

procedure WinPickUpdateWinPick15;

begin
  UpdateOpCrt12(1000);
  UpdateOpCrt11(100);
  UpdateOpCrt13;
end;


procedure UpdateWinPick;

begin
end;


function GetWinPick(Arg8: word; Arg4: word; Arg5: word; Arg3: word): byte;

begin
  GetWinPick := 0;
end;


function WinPickCallDos: byte;
var
  Total: TStr20;
  Temp: TFields absolute Total;
  Value: byte absolute Total;

begin
  Temp.f := 2;
  Intr(22, Value);                                                    { Call the Keyboard BIOS. }
  WinPickCallDos := Value;
end;


function GetWinPick2: boolean;

begin
  GetWinPick2 := WinPickCallDos and 8=8;
end;


function WinPickGetWinPick19: boolean;

begin
  WinPickGetWinPick19 := WinPickCallDos and 4=4;
end;


function WinPickGetWinPick20: boolean;

begin
  WinPickGetWinPick20 := WinPickCallDos and 2=2;
end;


function WinPickGetWinPick21: boolean;

begin
  WinPickGetWinPick21 := WinPickCallDos and 1=1;
end;


function GetWinPick4: boolean;

begin
  GetWinPick4 := (WinPickCallDos and 2=2) or (WinPickCallDos and 1=1);
end;


function GetWinPick5: boolean;
var
  Value2: TByteArray1;
  Value3: word;

begin
  Value3 := swap(ShiftFlags);
  GetWinPick5 := Value3 and 16384<>0;
end;


function GetWinPick6: boolean;
var
  Value2: TByteArray1;
  Value3: word;

begin
  Value3 := swap(ShiftFlags);
  GetWinPick6 := Value3 and 8192<>0;
end;


function GetWinPick7: boolean;
var
  Value2: TByteArray1;
  Value3: word;

begin
  Value3 := swap(ShiftFlags);
  GetWinPick7 := Value3 and 4096<>0;
end;


procedure SetWinPick(Arg3: byte);

begin
  if Arg3<>0 then begin
    ShiftFlags := ShiftFlags or 64;
  end else begin
    ShiftFlags := ShiftFlags and 191;
  end;
end;


procedure SetWinPick2(Arg3: byte);

begin
  if Arg3<>0 then begin
    ShiftFlags := ShiftFlags or 32;
  end else begin
    ShiftFlags := ShiftFlags and 223;
  end;
end;


procedure SetWinPick3(Arg3: byte);

begin
  if Arg3<>0 then begin
    ShiftFlags := ShiftFlags or 16;
  end else begin
    ShiftFlags := ShiftFlags and 239;
  end;
end;


procedure WinPickCopyText(Arg3: string);
var
  Value4: byte;

begin
  for Value4 := 25 downto 2 do begin
    CnstArea31View[Value4] := CnstArea31View[Value4-1];
  end;
  WinPArea18 := copy(Arg3, 1, 133);                                   { Extract the required part of the string. }
end;


procedure RunWinPick3;
var
  Value5: byte;
  Value2: byte;
  Letter: byte;
  Value3: byte;
  Value6: pointer;
  Flag: boolean;
  Temp2: TByteArray3;
  Letter2: char;
  Value7: byte;
  Value8: byte;
  Value9: byte;
  Value10: byte;

  procedure ProcessWinPick; near;
  var
    Value11: byte;
    Value12: byte;

  begin
    RunWindows10(ord(WinPArea4), WinPArea5);
    for Value11 := 1 to WinPArea6 do begin
      for Value12 := 0 to ord(WinPArea7)-1 do begin
        PItems(Value6)^[Value11][Value12] := ReadCellAttr(ord(WinPArea4)+Value12, WinPArea5+Value11-1);
        PutCellAttr(ord(WinPArea4)+Value12, WinPArea5+Value11-1, char(Value10));
      end;
    end;
  end;


  procedure WinPickReadKey; near;
  var
    Value11: byte;
    Value12: byte;

  begin
    for Value11 := 1 to WinPArea6 do begin
      for Value12 := 0 to ord(WinPArea7)-1 do begin
        PutCellAttr(ord(WinPArea4)+Value12, WinPArea5+Value11-1, PItems(Value6)^[Value11][Value12]);
      end;
    end;
  end;


begin
  if maxavail<5000 then begin                                         { Check the largest free heap block. }
    exit;
  end;
  getmem(Value6, 3325);
  Value10 := 0;
  for Letter := 1 to byte(ScreenRows) do begin
    if ReadCellAttr(1, Letter)='q' then begin
      Value10 := 23;
    end;
  end;
  if Value10=0 then begin
    Value10 := 113;
  end;
  FileArea10 := 0;
  Flag := WinPArea14;
  WinPArea14 := false;
  DgroArea122 := 0;
  WindowsCallDos2(Value8, Value9);
  RunWindows3;
  Letter2 := UpdateOpCrt6;
  Value7 := UpdateOpCrt7;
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
    if DialArea2<>0 then begin
      UpdateMouseDrv3(ord(WinPArea4), WinPArea5);
    end;
    ProcessWinPick;
    repeat
      if (DialArea2<>0) and ((GetMouseDrv5<>WinPArea4) or (GetMouseDrv6<>WinPArea5)) then begin
        WinPickReadKey;
        WinPArea4 := GetMouseDrv5;
        WinPArea5 := GetMouseDrv6;
        if WinPArea5+WinPArea6-1>ord(ScreenRows) then begin           { Allow for the current screen height. }
          WinPArea5 := ord(ScreenRows)-WinPArea6+1;
        end;
        if ord(WinPArea4)>ord(ScreenCols)-ord(WinPArea7)+1 then begin
          WinPArea4 := char(ord(ScreenCols)-ord(WinPArea7)+1);
        end;
        UpdateMouseDrv3(ord(WinPArea4), WinPArea5);
        ProcessWinPick;
      end;
      TaskEnvUpdateTaskEnv5;
    until GetScreSave or (DialArea2<>0) and GetMouseDrv;
    if GetScreSave then begin
      LastKey := ScreSaveGetScreSave;                                 { Check the keyboard input. }
    end else if (DialArea2<>0) and GetMouseDrv then begin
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
        UpdateMouseDrv3(ord(WinPArea7), WinPArea6);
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
            UpdateMouseDrv3(ord(WinPArea7), WinPArea6);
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
        for Letter := WinPArea6 downto 1 do begin
          PByte(Value6)^ := 0;
          for Value3 := 0 to ord(WinPArea7)-1 do begin
            PStr132(Value6)^ := PStr132(Value6)^+ReadCellChar(ord(WinPArea4)+Value3, WinPArea5+Letter-1);
          end;
          WinPickCopyText(TrimRight(PStr132(Value6)^));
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
  freemem(Value6, 3325);
  SetCursorPos(Value8, Value9);
  UpdateOpCrt5(ord(Letter2), Value7);
  WinPArea14 := Flag;
  FileArea10 := 1;
end;


function WinPickGetWinPick22(Arg12: byte; Arg9: byte; Arg10: char; Arg6: char; Arg11: byte; var Arg8: openstring; Arg3:
  TCharSet): word;
var
  Idx: integer;
  Temp3: TByteArray136;
  Value13: byte;
  Letter3: char;
  Num: word;
  Temp4: shortint;
  Value14: byte;
  Letter4: char;
  Temp5: TFields absolute Temp3;
  Value15: byte absolute Temp3;
  Temp6: TFields2 absolute Temp3;

  function GetWinPick8(Arg13: string): string; near;
  var
    ArgView: byte absolute Arg13;

  begin
    if DialArea3=0 then begin
      GetWinPick8 := Arg13;
    end else begin
      GetWinPick8 := RepeatChar(DialArea3, ArgView);
    end;
  end;


  procedure DrawWinPick; near;

  begin
    if Arg11<byte(Arg8[0]) then begin
      delete(Arg8, Arg11+1, 255);                                     { Remove characters from the string. }
    end;
    WriteColourAt(Arg12, Arg9, Letter3, GetWinPick8(Arg8));
    WriteAt(Arg12+byte(Arg8[0]), Arg9, RepeatChar(ord(WinPArea2), Arg11-byte(Arg8[0])));
    UpdateOpCrt5(Arg12+Idx, Arg9);
  end;


  procedure DrawWinPick2; near;
  var
    Value11: byte;

  begin
    if WinPArea8=1 then begin
      WinPArea8 := 0;
      for Value11 := 0 to Arg11-1 do begin
        WriteAt(Arg12+Value11, Arg9, WinPArea2);
      end;
      fillchar(byte(Arg8[0]), Arg11, 0);                              { Initialise the work area. }
      Idx := 0;
      UpdateOpCrt5(Arg12, Arg9);
    end;
  end;


begin
  if UserArea7<>0 then begin
    WinPArea3 := 0;
  end;
  Temp4 := 0;
  WindowsCallDos2(Temp5.f, Value15);
  if WinPArea9 then begin
    RunWindows5;
  end else begin
    RunWindows3;
  end;
  fillchar(Temp6.f, 134, 0);                                          { Initialise the work area. }
  Temp6.f := Arg8;
  Arg8 := RepeatChar(0, Arg11);
  Arg8 := Temp6.f;
  Letter3 := GetWindows(ord(Arg6) and 247);
  if byte(Arg8[0])>Arg11 then begin
    delete(Arg8, Arg11+1, 255);
  end;
  Idx := byte(Arg8[0]);
  DrawWinPick;
  Value14 := 1;
  LastKey := 0;                                                       { Check the keyboard input. }
  repeat
    if (WinPArea8=0) and (Value14<>0) then begin
      Value14 := 0;
      Letter3 := Arg6;
      DrawWinPick;
    end;
    UpdateOpCrt5(Arg12+Idx, Arg9);
    while not GetMouseDrv3 and not GetScreSave do begin
      TaskEnvUpdateTaskEnv5;
    end;
    if GetScreSave then begin
      LastKey := ScreSaveGetScreSave;                                 { Check the keyboard input. }
    end else begin
      LastKey := GetMouseDrv2;
    end;
    if LastKey=60928 then begin
      LastKey := 27;
    end;
    if LastKey<>27 then begin
      Num := LastKey;
      if ModeArea<>0 then begin
        for Value13 := 1 to 35 do begin
          { Check the keyboard input. }
          if CnstArea4View[Value13]=GetWinPick10(LastKey) then begin
            LastKey := 4095;
          end;
        end;
      end;
      case LastKey of
        331: begin
          WinPArea8 := 0;
          if Idx>0 then begin
            dec(Idx);
          end;
        end;
        333: begin
          WinPArea8 := 0;
          if byte(Arg8[0])>Idx then begin
            inc(Idx);
          end;
        end;
        373: begin
          WinPArea8 := 0;
          delete(Arg8, Idx+1, 255);                                   { Remove characters from the string. }
          for Value13 := 0 to Arg11-1 do begin
            WriteAt(Arg12+Value13, Arg9, WinPArea2);
          end;
          WriteAt(Arg12, Arg9, GetWinPick8(Arg8));
        end;
        372: begin
          WinPArea8 := 0;
          inc(Idx);
          while (Arg8[Idx]<>' ') and (byte(Arg8[0])>Idx) do begin
            inc(Idx);
          end;
          while (Arg8[Idx]=' ') and (byte(Arg8[0])>Idx) do begin
            inc(Idx);
          end;
          dec(Idx);
          if Idx<=0 then begin
            Idx := 0;
          end else if byte(Arg8[0])<Idx then begin
            Idx := byte(Arg8[0]);
          end;
        end;
        371: begin
          WinPArea8 := 0;
          dec(Idx);
          if Arg8[Idx]=' ' then begin
            while (Arg8[Idx]=' ') and (Idx>0) do begin
              dec(Idx);
            end;
          end;
          while (Arg8[Idx]<>' ') and (Idx>0) do begin
            dec(Idx);
          end;
          if Idx<=0 then begin
            Idx := 0;
          end else if byte(Arg8[0])<Idx then begin
            Idx := byte(Arg8[0]);
          end;
        end;
        328: begin
          if (UserArea7<>0) and (InfoArea2=0) then begin
            inc(Temp4);
            if Temp4=26 then begin
              Temp4 := 1;
            end;
            Arg8 := copy(CnstArea31View[Temp4], 1, Arg11);            { Extract the required part of the string. }
            WinPArea8 := 1;
            Value14 := 1;
            Letter3 := GetWindows(ord(Arg6));
            Idx := byte(Arg8[0]);
            DrawWinPick;
          end;
        end;
        336: begin
          if (UserArea7<>0) and (InfoArea2=0) then begin
            dec(Temp4);
            if Temp4<=0 then begin
              Temp4 := 25;
            end;
            Arg8 := copy(CnstArea31View[Temp4], 1, Arg11);            { Extract the required part of the string. }
            WinPArea8 := 1;
            Value14 := 1;
            Letter3 := GetWindows(ord(Arg6));
            Idx := byte(Arg8[0]);
            DrawWinPick;
          end;
        end;
        327: begin
          WinPArea8 := 0;
          Idx := 0;
        end;
        335: begin
          WinPArea8 := 0;
          Idx := byte(Arg8[0]);
        end;
        338: begin
          WinPArea9 := not WinPArea9;
          if WinPArea9 then begin
            RunWindows5;
          end else begin
            RunWindows3;
          end;
        end;
        339: begin
          DrawWinPick2;
          if Arg11>Idx then begin
            delete(Arg8, Idx+1, 1);                                   { Remove characters from the string. }
            WriteAt(Arg12, Arg9, GetWinPick8(Arg8)+WinPArea2);
          end;
        end;
        8: begin
          WinPArea8 := 0;
          if Idx>0 then begin
            delete(Arg8, Idx, 1);
            WriteAt(Arg12, Arg9, GetWinPick8(Arg8)+WinPArea2);
            dec(Idx);
          end;
        end;
        376: begin
          if UserArea6<>0 then begin
            Arg8 := UpdateApmiApmo4(Arg8);
            DrawWinPick;
          end;
        end;
        377: begin
          if UserArea6=0 then begin
            Arg8 := UpdateApmiApmo3(Arg8);
            DrawWinPick;
          end;
        end;
        286, 16..255: begin
          if (ord(LastKeyCh) in Arg3) or (LastKey=286) then begin     { Check the keyboard input. }
            DrawWinPick2;
            if (Arg11>Idx) and (byte(Arg8[0])<=Arg11) then begin
              if (UserArea6<>0) and (LastKey<>286) then begin
                if byte(Arg8[0])=Idx then begin
                  Arg8 := Arg8+UpdateApmiApmo2(ord(LastKeyCh));
                end else if WinPArea9 and (byte(Arg8[0])<Arg11) then begin
                  insert(UpdateApmiApmo2(ord(LastKeyCh)), Arg8, Idx+1);
                end else begin
                  Arg8[Idx+1] := UpdateApmiApmo2(ord(LastKeyCh));
                end;
              end else begin
                if LastKey=286 then begin                             { Check the keyboard input. }
                  if Idx>0 then begin
                    Letter4 := Arg8[Idx];
                  end else begin
                    Letter4 := chr(0);
                  end;
                  if GetWindows2(CentreCol-20, 2, ord(DgroArea143), DgroArea141, DgroArea139, ord(DgroArea142), Letter4,
  0)=27 then begin
                    LastKey := 65278;
                  end else if ord(Letter4) in Arg3 then begin
                    LastKey := ord(Letter4);
                  end else begin
                    LastKey := 65278;                                 { Check the keyboard input. }
                  end;
                end;
                if LastKey<>65278 then begin
                  if byte(Arg8[0])=Idx then begin
                    Arg8 := Arg8+LastKeyCh;
                  end else if WinPArea9 then begin
                    if byte(Arg8[0])<Arg11 then begin
                      insert(LastKeyCh, Arg8, Idx+1);
                    end else begin
                      dec(Idx);
                    end;
                  end else begin
                    Arg8[Idx+1] := LastKeyCh;
                  end;
                  LastKey := 0;                                       { Check the keyboard input. }
                end;
              end;
              if byte(Arg8[0])>Idx then begin
                inc(Idx);
              end;
              WriteAt(Arg12, Arg9, GetWinPick8(Arg8));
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
      Arg8 := Temp6.f;
    end else if (Arg8<>WinPArea18) and (UserArea7<>0) then begin
      WinPickCopyText(Arg8);
    end;
  end;
  UserArea95 := Arg10;
  ProcessWindows3(Arg12, Arg9, 32, Arg11);
  WriteAt(Arg12, Arg9, GetWinPick8(Arg8));
  SetCursorPos(Temp5.f, Value15);
  WinPArea8 := 1;
  ModeArea := 0;
  fillchar(ModeArea36, 70, 0);                                        { Initialise the work area. }
  WinPickGetWinPick22 := LastKey;
end;


function DrawWinPick3(Arg10: byte; Arg6: byte; Arg11: byte; Arg7: byte; Arg8: byte; Arg4: byte; var Arg3): word;
var
  Value16: TStr3;
  Value6: word;
  Value17: byte absolute Value6;

begin
  Value16 := LongStr(word(byte(Arg3)));
  UserArea7 := 0;
  { Check the keyboard input. }
  LastKey := WinPickGetWinPick22(Arg10, Arg6, char(Arg11), char(Arg7), Arg8, Value16, WinPArea);
  UserArea7 := 1;
  Value6 := LeadingNumber(Value16);
  if Arg4<Value6 then begin
    byte(Arg3) := Arg4;
  end else begin
    byte(Arg3) := Value17;
  end;
  WriteAt(Arg10, Arg6, PadRight(LongStr(word(byte(Arg3))), Arg8));
  DrawWinPick3 := LastKey;
end;


function GetWinPick9(Arg11: byte; Arg7: byte; Arg8: byte; Arg4: byte; var Arg3): word;
var
  Value3: TStr1;
  Value16: TByteArray2;
  Temp7: TFields3 absolute Value3;

begin
  Value3 := char(Arg3);
  UserArea7 := 0;
  { Check the keyboard input. }
  LastKey := WinPickGetWinPick22(Arg11, Arg7, char(Arg8), char(Arg4), 1, Value3, SetuArea);
  UserArea7 := 1;
  char(Arg3) := Temp7.f;
  GetWinPick9 := LastKey;
end;


function DrawWinPick4(Arg10: byte; Arg6: byte; Arg11: byte; Arg7: byte; Arg8: byte; Arg4: word; var Arg3): word;
var
  Value6: TStr5;

begin
  Value6 := LongStr(word(Arg3));
  UserArea7 := 0;
  { Check the keyboard input. }
  LastKey := WinPickGetWinPick22(Arg10, Arg6, char(Arg11), char(Arg7), Arg8, Value6, WinPArea);
  UserArea7 := 1;
  word(Arg3) := LeadingNumber(Value6);
  if word(Arg3)>Arg4 then begin
    word(Arg3) := Arg4;
  end;
  WriteAt(Arg10, Arg6, PadRight(LongStr(word(Arg3)), Arg8));
  DrawWinPick4 := LastKey;
end;


function DrawWinPick5(Arg10: byte; Arg6: byte; Arg11: byte; Arg7: byte; Arg8: byte; Arg4: word; var Arg3): word;
var
  Value6: TStr5;

begin
  Value6 := LongStr(integer(Arg3));
  UserArea7 := 0;
  { Check the keyboard input. }
  LastKey := WinPickGetWinPick22(Arg10, Arg6, char(Arg11), char(Arg7), Arg8, Value6, WinPArea+[45]);
  UserArea7 := 1;
  integer(Arg3) := LeadingNumber(Value6);
  if integer(Arg3)>Arg4 then begin
    integer(Arg3) := Arg4;
  end;
  WriteAt(Arg10, Arg6, PadRight(LongStr(integer(Arg3)), Arg8));
  DrawWinPick5 := LastKey;
end;


function DrawWinPick6(Arg9: byte; Arg10: byte; Arg6: byte; Arg11: byte; Arg7: byte; Arg4: pointer; var Arg3): word;
var
  Temp8: TStr15;
  ArgView2: longint absolute Arg4;

begin
  Temp8 := LongStr(longint(Arg3));
  UserArea7 := 0;
  { Check the keyboard input. }
  LastKey := WinPickGetWinPick22(Arg9, Arg10, char(Arg6), char(Arg11), Arg7, Temp8, WinPArea);
  UserArea7 := 1;
  longint(Arg3) := LeadingNumber(Temp8);
  if longint(Arg3)>ArgView2 then begin
    longint(Arg3) := ArgView2;
  end;
  WriteAt(Arg9, Arg10, PadRight(LongStr(longint(Arg3)), Arg7));
  DrawWinPick6 := LastKey;
end;


function DrawWinPick7(Arg9: byte; Arg10: byte; Arg6: byte; Arg11: byte; Arg7: byte; Arg4: pointer; var Arg3): word;
var
  Temp8: TStr15;
  Total: longint;
  Value18: byte;
  ArgView2: longint absolute Arg4;
  Value19: byte absolute Temp8;

begin
  Total := 1;
  for Value18 := 1 to WinPArea17 do begin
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
    Temp8 := '0';
    if WinPArea17<>0 then begin
      Temp8 := Temp8+WinPArea15;
      for Value18 := 1 to WinPArea17 do begin
        Temp8 := Temp8+'0';
      end;
    end;
  end else if WinPArea17=0 then begin
    Temp8 := LongStr(longint(Arg3));
  end else begin
    if longint(Arg3)<Total then begin
      Temp8 := ZeroPad(longint(Arg3), WinPArea17);
    end else begin
      Temp8 := LongStr(longint(Arg3));
    end;
    insert(WinPArea15, Temp8, Value19-WinPArea17+1);                  { Insert the text at the requested position. }
  end;
  UserArea7 := 0;
  LastKey := WinPickGetWinPick22(Arg9, Arg10, char(Arg6), char(Arg11), Arg7, Temp8, WinPArea+[ord(WinPArea16)]);
  UserArea7 := 1;
  if pos(WinPArea16, Temp8)<>0 then begin
    longint(Arg3) := LeadingNumber(copy(Temp8, 1, pos(WinPArea16, Temp8)-1))*Total;
    Temp8 := copy(Temp8, pos(WinPArea16, Temp8)+1, WinPArea17);
    if Value19=WinPArea17 then begin
      inc(longint(Arg3), LeadingNumber(Temp8));
    end else if Value19=WinPArea17-1 then begin
      inc(longint(Arg3), LeadingNumber(Temp8)*10);
    end else if Value19=WinPArea17-1-1 then begin
      inc(longint(Arg3), LeadingNumber(Temp8)*100);
    end else if Value19=WinPArea17-3 then begin
      inc(longint(Arg3), LeadingNumber(Temp8)*1000);
    end;
  end else begin
    longint(Arg3) := LeadingNumber(Temp8)*Total;
  end;
  if longint(Arg3)>ArgView2 then begin
    longint(Arg3) := ArgView2;
  end;
  if longint(Arg3)<0 then begin
    longint(Arg3) := 0;
  end;
  WriteAt(Arg9, Arg10, StrUtilCopyData(TrimRight(StrUtilDeleteText4(longint(Arg3))), Arg7));
  DrawWinPick7 := LastKey;                                            { Check the keyboard input. }
end;


function WinPickGetWinPick23(Arg11: byte; Arg7: byte; Arg8: byte; Arg4: byte; var Arg3): word;
var
  Value6: TStr5;

begin
  Value6 := ZeroPad(word(Arg3) div 60, 2)+':'+ZeroPad(word(Arg3) mod 60, 2);
  { Check the keyboard input. }
  LastKey := WinPickGetWinPick22(Arg11, Arg7, char(Arg8), char(Arg4), 5, Value6, WinPArea+[58]);
  if LastKey=13 then begin
    Value6 := TrimChars(Value6, [58]);
    word(Arg3) := LeadingNumber(copy(Value6, 1, 2))*60+LeadingNumber(copy(Value6, 3, 2));
    if word(Arg3)>1440 then begin
      word(Arg3) := 1440;
    end;
  end;
end;


procedure WinPickUpdateWinPick20;

begin
  while GetScreSave do begin
    LastKey := ScreSaveGetScreSave;                                   { Check the keyboard input. }
  end;
  LastKey := 0;
end;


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


function PickItem(Arg10: byte; Arg6: byte; var Arg7; Arg8: byte; Arg4: byte; Arg5: byte; Arg3: byte): word;
var
  Letter: char;
  Value3: byte;
  Value20: byte;
  Value16: byte;
  Value21: byte;
  Value6: byte;
  Temp9: TByteArray132;
  Num2: word;
  Value22: byte;
  Value23: byte;
  Value24: byte;
  Letter5: char;
  Value25: byte;
  Flag2: boolean;
  Temp10: TFields6 absolute Num2;
  Value26: byte absolute Num2;

begin
  Flag2 := Arg6<=25;
  Letter5 := UpdateOpCrt6;
  Value25 := UpdateOpCrt7;
  LastKey := 0;                                                       { Check the keyboard input. }
  UpdateMouseDrv2;
  SetuArea8 := 0;
  if WinPArea12=#0 then begin
    WinPArea12 := ScreenRows;
  end;
  if byte(Arg7)>Arg6 then begin
    byte(Arg7) := Arg6;
  end else if byte(Arg7)<=1 then begin
    byte(Arg7) := 1;
  end;
  Letter := UserArea95;
  if (Arg3<>1) and (Arg3<>2) then begin
    fillchar(HelpArea, 2025, 0);                                      { Initialise the work area. }
  end;
  Value21 := 0;
  Value16 := byte(Arg7);
  if Arg5=0 then begin
    if CnstArea122View[WindArea3].a=0 then begin
      Value20 := ord(CnstArea123View[WindArea3].a)-CnstArea124View[WindArea3].a-1;
    end else begin
      Value20 := ord(CnstArea123View[WindArea3].a)-CnstArea124View[WindArea3].a-1-1;
    end;
  end else begin
    Value20 := Arg5;
  end;
  RunWindows4;
  repeat
    StartClock(6);                                                    { Mark the start of the interval. }
    StarArea32;
    if Flag2 and not CnstArea2View[Value16] then begin
      while not CnstArea2View[Value16] and ((Value16<Arg6) and (Value16<25)) do begin
        inc(Value16);
      end;
      if not CnstArea2View[Value16] then begin
        while not CnstArea2View[Value16] and (Value16>1) do begin
          dec(Value16);
        end;
      end;
    end;
    if Value21<>Value16 then begin
      for Value6 := Arg4 to Value20 do begin
        Temp10.f[Value6] := ReadCellAttr(Value6, Value16+Arg10-1);
        PutCellAttr(Value6, Value16+Arg10-1, char(Arg8));
      end;
      Value6 := Arg4;
      while (ReadCellChar(Value6, Value16+Arg10-1)=' ') and (Value6<Value20) do begin
        inc(Value6);
      end;
      Value23 := Value6;
    end;
    { Check the keyboard input. }
    if Flag2 and ((Arg3=1) and ((LastKey<>10) and (Value16<=Arg6))) then begin
      WinPArea14 := false;
      UserArea95 := WinPArea13;
      WindowsCopyText(WinPArea11, ord(WinPArea12), PadRight(CnstArea27View[Value16], WinPArea10));
      WinPArea14 := true;
    end;
    if LastKey=10 then begin
      LastKey := 0;
    end;
    if Value23<>0 then begin
      UpdateOpCrt5(Value23, Value16+Arg10-1);
    end else if ExtPArea23<>0 then begin
      if Flag2 and (Arg3=1) then begin
        RunWindows10(WinPArea11, ord(WinPArea12));
      end else begin
        UpdateOpCrt12(1000);
        UpdateOpCrt11(50);
        UpdateOpCrt12(800);
        UpdateOpCrt11(50);
        UpdateOpCrt13;
      end;
    end;
    if DialArea2<>0 then begin
      UpdateMouseDrv;
    end;
    while not GetMouseDrv3 and ((SetuArea14(Letter5, Value25)=0) and not GetScreSave) do begin
      ScrArea11;
      TaskEnvUpdateTaskEnv5;
    end;
    if GetScreSave then begin
      LastKey := ScreSaveGetScreSave;                                 { Check the keyboard input. }
    end else if GetMouseDrv then begin
      LastKey := GetMouseDrv2;
      if LastKey=61184 then begin
        SetuArea8 := 1;
      end;
    end;
    if LastKey=60928 then begin
      LastKey := 27;
    end;
    UpdateMouseDrv2;
    Value21 := Value16;
    Num2 := GetWinPick10(LastKey);                                    { Check the keyboard input. }
    if ModeArea<>0 then begin
      for Value6 := 1 to 35 do begin
        if CnstArea4View[Value6]=GetWinPick10(LastKey) then begin
          LastKey := 4095;
        end;
      end;
    end;
    if (LastKey<>27) and ((LastKey<>301) and ((LastKey<>4095) and (LastKey<>65535))) then begin
      case LastKey of
        10: begin
          Value23 := 0;
        end;
        315: begin
          Value3 := Value20;
          Value24 := Arg3;
          SetuArea5 := 0;
          while Value20-Arg4+1+1>41 do begin
            dec(Value20);
          end;
          for Value6 := Arg4 to Value20 do begin
            SetuArea5View := SetuArea5View+ReadCellChar(Value6, Value21+Arg10-1);
          end;
          SetuArea5View := UpdateApmiApmo4(TrimRight(TrimLeft(SetuArea5View)))+'^';
          UserArea17;
          Value20 := Value3;
          SetuArea5 := 0;
          Arg3 := Value24;
        end;
        328, 271: begin
          if Value16>1 then begin
            dec(Value16);
          end else begin
            Value16 := Arg6;
          end;
          if Flag2 and (Value16<=25) then begin
            while not CnstArea2View[Value16] and (Value16>1) do begin
              dec(Value16);
            end;
            if (Value16=1) and not CnstArea2View[Value16] then begin
              Value16 := Arg6;
            end;
            while not CnstArea2View[Value16] and (Value16>1) do begin
              dec(Value16);
            end;
          end;
        end;
        336, 9: begin
          if Value16<Arg6 then begin
            inc(Value16);
          end else begin
            Value16 := 1;
          end;
          if Flag2 and (Value16<=25) then begin
            while not CnstArea2View[Value16] and (Value16<Arg6) do begin
              inc(Value16);
            end;
            if (Value16=Arg6) and not CnstArea2View[Value16] then begin
              Value16 := 1;
            end;
            while not CnstArea2View[Value16] and (Value16<Arg6) do begin
              inc(Value16);
            end;
          end;
        end;
        327, 329: begin
          Value16 := 1;
          if Flag2 and (Value16<=25) then begin
            while not CnstArea2View[Value16] and (Value16<Arg6) do begin
              inc(Value16);
            end;
          end;
        end;
        335, 337: begin
          Value16 := Arg6;
          if Flag2 and (Value16<=25) then begin
            while not CnstArea2View[Value16] and (Value16>1) do begin
              dec(Value16);
            end;
          end;
        end;
      else
        Value22 := 0;
        Value6 := 1;
        while (Value6<=Arg6) and (Value22=0) do begin
          { Check the keyboard input. }
          if (LastKey=61184) and ((Value6+WindArea11+Arg10-1=ord(UserArea22)) and ((SetuArea9<>0) or Flag2 and
  CnstArea2View[Value6])) then
    begin
            Value22 := Value6;
          end else if Flag2 and ((CnstArea3View[Value6]=UpdateApmiApmo2(ord(LastKeyCh))) and ((CnstArea3View[Value6]<>#0)
  and (((
    SetuArea9<>0) or CnstArea2View[Value6]) and (LastKey<256)))) then begin
            Value22 := Value6;
          end;
          inc(Value6);
        end;
        if Value22<>0 then begin
          if Flag2 and ((Arg3=1) and ((Value16<>Value22) and (Value16<=25))) then begin
            WinPArea14 := false;
            UserArea95 := WinPArea13;
            WindowsCopyText(WinPArea11, ord(WinPArea12), PadRight(CnstArea27View[Value22], WinPArea10));
            WinPArea14 := true;
          end;
          Value16 := Value22;
          if Value21<>Value16 then begin
            for Num2 := Arg4 to Value20 do begin
              PutCellAttr(Value26, Value21+Arg10-1, Temp10.f[Num2]);
              Temp10.f[Num2] := ReadCellAttr(Value26, Value16+Arg10-1);
              PutCellAttr(Value26, Value16+Arg10-1, char(Arg8));
            end;
          end;
          Value21 := Value16;
          LastKey := 13;                                              { Check the keyboard input. }
        end;
      end;
    end;
    if (Value21<>Value16) and ((LastKey<>4095) and (LastKey<>65535)) then begin
      for Value6 := Arg4 to Value20 do begin
        PutCellAttr(Value6, Value21+Arg10-1, Temp10.f[Value6]);
      end;
    end;
  until (LastKey=13) or ((LastKey=27) or ((LastKey=4095) or ((LastKey=65535) or (LastKey=301))));
  for Value6 := Arg4 to Value20 do begin
    PutCellAttr(Value6, Value16+Arg10-1, Temp10.f[Value6]);
  end;
  byte(Arg7) := Value16;
  if (LastKey=27) or (LastKey=301) then begin                         { Check the keyboard input. }
    PickItem := 27;
  end else if (LastKey=13) or (LastKey=32) then begin
    PickItem := 13;
  end else if LastKey=4095 then begin
    for Value6 := 1 to 35 do begin
      if CnstArea4View[Value6]=Num2 then begin
        PickItem := CnstArea4View[Value6];
      end;
    end;
  end else if LastKey=65535 then begin
    PickItem := 65535;
  end;
  if Arg3<>2 then begin
    SetuArea9 := 1;
    for Value6 := 1 to 25 do begin
      CnstArea2View[Value6] := true;
      CnstArea3View[Value6] := chr(255);
    end;
    ModeArea := 0;
    fillchar(ModeArea36, 70, 0);                                      { Initialise the work area. }
    WinPArea10 := 80;
    WinPArea11 := 1;
    WinPArea12 := chr(0);
  end;
  UserArea17Count := longint(@UpdateWinPick);
  UpdateOpCrt5(ord(Letter5), Value25);
  LastKey := 0;
  UserArea95 := Letter;
  UpdateMouseDrv2;
end;


procedure WinPickClearWinPick2;
var
  Value5: byte;

begin
  StarArea32Count := longint(@UpdateWinPick);
  ScrArea11Count := longint(@UpdateWinPick);
  StarArea33 := longint(@WinPickUpdateWinPick15);
  SetuArea14Count := longint(@GetWinPick);
  UserArea17Count := longint(@UpdateWinPick);
  fillchar(WinPArea18, 3325, 0);                                      { Initialise the work area. }
  for Value5 := 1 to 25 do begin
    CnstArea2View[Value5] := true;
    CnstArea3View[Value5] := chr(255);
  end;
  fillchar(HelpArea, 2025, 0);
  fillchar(ModeArea36, 70, 0);
end;


procedure UpdateWinPick2;

begin
  WinPickClearWinPick2;
end;

end.
