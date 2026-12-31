{ Colour picker, ASCII chart. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit WinPick;
interface
uses TTypes;
procedure RunWinPick6;
function GetWinPick11(Arg: word; Arg2: word; Arg3: word; Arg4: word): byte;
function GetWinPick2: byte;
function GetWinPick3: byte;
function GetWinPick4: byte;
function GetWinPick5: byte;
function GetWinPick6: byte;
function GetWinPick7: byte;
procedure SetWinPick(Arg: byte);
procedure SetWinPick2(Arg: byte);
procedure SetWinPick3(Arg: byte);
procedure WinPickCopyText(Arg: string);
procedure RunWinPick3;
function RunWinPick4(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; var Arg6: openstring; Arg7: ZSet): word;
function DrawWinPick3(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte; var Arg7): word;
function GetWinPick9(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; var Arg5): word;
function DrawWinPick4(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: word; var Arg7): word;
function DrawWinPick5(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: word; var Arg7): word;
function DrawWinPick6(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: longint; var Arg7): word;
function DrawWinPick7(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: longint; var Arg7): word;
procedure ScanWinPick2;
function GetWinPick10(Arg: word): word;
procedure SetHelpTopic(HelpFile: string; Topic: string);
function PickItem(Arg: byte; Arg2: byte; var Arg3; Arg4: byte; Arg5: byte; Arg6: byte; Arg7: byte): word;
procedure RunWinPick5;
implementation
uses Dos, Overlay, TermCnst, TermVars, KeyInput, TaskEnv, Windows, MouseDrv, MenuFmt, StrUtil, OpCrt;
type
  THandler=function(Arg8: pointer; Arg: pointer): byte;
var
  ConfBufView: ZSet absolute ConfBuf;
  ConfBuf2View: ZSet absolute ConfBuf2;
  HelpFlagView: TStr40 absolute HelpFlag;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  ModeBufBuffer: array[0..1] of TStr80 absolute ModeBuf;
  HelpAddrView: THandler absolute HelpAddr;
  HelpBufPtr: pointer absolute HelpBuf;
  HelpBufView: TCallBack15 absolute HelpBuf;
  ConfFlag5Buffer: array[0..1] of byte absolute ConfFlag5;
  ConfFlag15Buffer: array[0..1] of byte absolute ConfFlag15;
  DialBufBuffer: array[0..1] of TStr132 absolute DialBuf;
  ConfBuf5Buffer: array[0..1] of word absolute ConfBuf5;
  ConfNumValue: byte absolute ConfNum;
  WinPAddrView: TCallBack15 absolute WinPAddr;
  UIAddrView: TCallBack15 absolute UIAddr;
  Slot66: array[0..1] of record v: byte; f: array[1..21] of byte end absolute ModeFlag2;
  Slot67: array[0..1] of record v: byte; f: array[1..21] of byte end absolute ModeFlag3;
  Slot151: array[0..1] of record v: byte; f: array[1..21] of byte end absolute WinPFlag15;
  StrUFlagView: TStr1 absolute StrUFlag;
Num6: word absolute $0040: $0017;
{$F-}
function WinPickCallDos: byte; forward;
{$F+}
{ Run win pick. }
procedure RunWinPick5;
begin
  StartTone(1000);
  WaitMillis(100);
  StopTone;
end;
{ Run win pick. }
procedure RunWinPick6;
begin
end;
{ Get win pick. }
function GetWinPick11(Arg: word; Arg2: word; Arg3: word; Arg4: word): byte;
begin
  GetWinPick11 := 0;
end;
{$F-}
{ Call the Keyboard BIOS. }
function WinPickCallDos: byte;
var
  Buf194: byte;
  Buf195: array[1..18] of byte;
  Val: byte;
  Val2: byte absolute Val;
  Buf196: byte;
  Val3: byte absolute Buf196;
  Temp: TByteArray20 absolute Buf196;
begin
  Val2 := 2;
  intr(22, Registers(Temp));
  WinPickCallDos := Val3;
end;
{$F+}
{ Get win pick. }
function GetWinPick2: byte;
begin
  GetWinPick2 := byte((WinPickCallDos and 8)=8);
end;
{ Get win pick. }
function GetWinPick3: byte;
begin
  GetWinPick3 := byte((WinPickCallDos and 4)=4);
end;
{ Get win pick. }
function GetWinPick4: byte;
begin
  GetWinPick4 := byte(((WinPickCallDos and 2)=2) or ((WinPickCallDos and 1)=1));
end;
{ Get win pick. }
function GetWinPick5: byte;
var
  Val4: array[1..3] of byte;
  Num7: word absolute Val4;
begin
  Num7 := swap(Num6);
  GetWinPick5 := byte((Num7 and 16384)<>0);
end;
{ Get win pick. }
function GetWinPick6: byte;
var
  Val4: array[1..3] of byte;
  Num7: word absolute Val4;
begin
  Num7 := swap(Num6);
  GetWinPick6 := byte((Num7 and 8192)<>0);
end;
{ Get win pick. }
function GetWinPick7: byte;
var
  Val4: array[1..3] of byte;
  Num7: word absolute Val4;
begin
  Num7 := swap(Num6);
  GetWinPick7 := byte((Num7 and 4096)<>0);
end;
{ Set win pick. }
procedure SetWinPick(Arg: byte);
begin
  if Arg<>0 then begin
    Num6 := Num6 or 64;
  end else begin
    Num6 := Num6 and 191;
  end;
end;
{ Set win pick. }
procedure SetWinPick2(Arg: byte);
begin
  if Arg<>0 then begin
    Num6 := Num6 or 32;
  end else begin
    Num6 := Num6 and 223;
  end;
end;
{ Set win pick. }
procedure SetWinPick3(Arg: byte);
begin
  if Arg<>0 then begin
    Num6 := Num6 or 16;
  end else begin
    Num6 := Num6 and 239;
  end;
end;
{ Extract the required part of the string. }
procedure WinPickCopyText(Arg: string);
var
  Val5: byte;
  Val6: byte absolute Val5;
begin
  for Val6 := 16 downto 2 do begin
    DialBufBuffer[Val6] := DialBufBuffer[Val6 - 1];
  end;
  WinPArea := copy(Arg, 1, 133);
end;
{ Run win pick. }
procedure RunWinPick3;
var Val7: byte; Val8: byte absolute Val7; Val9: byte; Val10: byte absolute Val9; Val11: byte; Val12: byte absolute
Val11; Val4: byte; Val13: byte absolute Val4; Buf197: array[1..2128] of byte; Buf198: array[1..2] of
array[0..132] of byte absolute Buf197; Val14: byte absolute Buf197; Temp2: TStr132 absolute Buf197; Val15: byte;
  Val16: byte absolute Val15; Buf199: array[1..3] of byte; Val17: byte absolute Buf199;
{$F-}
  { Process win pick. }
  procedure ProcessWinPick;
  var
    Val18: byte;
    Val19: byte absolute Val18;
    Val20: byte;
    Val21: byte absolute Val20;
  begin
    for Val19 := 1 to WinPFlag5 do begin
      for Val21 := 0 to byte(WinPFlag6 - 1) do begin
        Buf198[Val19][Val21] := ReadCellAttr(WinPFlag3 + Val21, (WinPFlag4 + Val19) - 1);
        PutCellAttr(WinPFlag3 + Val21, (WinPFlag4 + Val19) - 1, HostFlag);
      end;
    end;
  end;
{$F+}
{$F-}
  { Allow for the width of the current screen. }
  procedure WinPickReadKey;
  var
    Val18: byte;
    Val19: byte absolute Val18;
    Val20: byte;
    Val21: byte absolute Val20;
  begin
    for Val19 := 1 to WinPFlag5 do begin
      for Val21 := 0 to byte(WinPFlag6 - 1) do begin
        PutCellAttr(WinPFlag3 + Val21, (WinPFlag4 + Val19) - 1, Buf198[Val19][Val21]);
      end;
    end;
  end;
{$F+}
begin
  KeysFlag5 := 0;
  Val16 := WindFlag24;
  WindFlag24 := 0;
  DialFlag := 0;
  if ((WinPFlag4 + WinPFlag5) - 1)>ScreenRows then begin
    WinPFlag4 := ScreenRows - (WinPFlag5 - 1);
  end;
  if WinPFlag6>ScreenCols then begin
    WinPFlag6 := ScreenCols;
  end;
  if (WinPFlag3 + WinPFlag6)>ScreenCols then begin
    WinPFlag3 := 1;
  end;
  repeat
    if WinPFlag7<>0 then begin
      SetMousePos(WinPFlag3, WinPFlag4);
    end;
    ProcessWinPick;
    repeat
      if (WinPFlag7<>0) and ((MouseCol<>WinPFlag3) or (MouseRow<>WinPFlag4)) then begin
        WinPickReadKey;
        WinPFlag3 := MouseCol;
        WinPFlag4 := MouseRow;
        if ((WinPFlag4 + WinPFlag5) - 1)>ScreenRows then begin
          WinPFlag4 := (ScreenRows - WinPFlag5) + 1;
        end;
        if WinPFlag3>((ScreenCols - WinPFlag6) + 1) then begin
          WinPFlag3 := (ScreenCols - WinPFlag6) + 1;
        end;
        SetMousePos(WinPFlag3, WinPFlag4);
        ProcessWinPick;
      end;
      RunTaskEnv2;
    until (KeyReady<>0) or ((WinPFlag7<>0) and (GetMouseDrv<>0));
    if KeyReady<>0 then begin
      LastKey := ReadKeyCode;
    end else begin
      if (WinPFlag7<>0) and (GetMouseDrv<>0) then begin
        DialFlag5 := 0;
        LastKey := GetMouseDrv2;
        if LastKey=61184 then begin
          LastKey := 13;
          while MouseRelease(1, Val17, SetuFlag2, KeysFlag6)=0 do begin
            RunTaskEnv2;
          end;
        end else begin
          if LastKey=60928 then begin
            WinPickReadKey;
            WinPFlag3 := 1;
            WinPFlag4 := 1;
            ProcessWinPick;
            SetMousePos(WinPFlag6, WinPFlag5);
            Val8 := 1;
            Val10 := 1;
            while MouseRelease(2, Val17, SetuFlag2, KeysFlag6)=0 do begin
              if (MouseRow<>WinPFlag5) or (MouseCol<>WinPFlag6) then begin
                WinPickReadKey;
                WinPFlag6 := MouseCol;
                if WinPFlag6>ScreenCols then begin
                  WinPFlag6 := ScreenCols;
                end else begin
                  if WinPFlag6<1 then begin
                    WinPFlag6 := 1;
                  end;
                end;
                WinPFlag5 := MouseRow;
                if WinPFlag5>16 then begin
                  WinPFlag5 := 16;
                end else begin
                  if WinPFlag5<1 then begin
                    WinPFlag5 := 1;
                  end;
                end;
                SetMousePos(WinPFlag6, WinPFlag5);
                ProcessWinPick;
              end;
            end;
          end;
        end;
        DialFlag5 := 1;
      end;
    end;
    WinPickReadKey;
    case LastKey of
      328: begin
        if GetWinPick4<>0 then begin
          if WinPFlag5>1 then begin
            dec(WinPFlag5);
          end;
        end else begin
          dec(WinPFlag4);
          if WinPFlag4<1 then begin
            WinPFlag4 := (ScreenRows - WinPFlag5) + 1;
          end;
        end;
      end;
      336: begin
        if GetWinPick4<>0 then begin
          if ((WinPFlag5 + WinPFlag4)>ScreenRows) and (WinPFlag5<16) then begin
            dec(WinPFlag4);
          end;
          if WinPFlag5<16 then begin
            inc(WinPFlag5);
          end;
        end else begin
          inc(WinPFlag4);
          if ((WinPFlag4 + WinPFlag5) - 1)>ScreenRows then begin
            WinPFlag4 := 1;
          end;
        end;
      end;
      331: begin
        if GetWinPick4<>0 then begin
          if WinPFlag6>1 then begin
            dec(WinPFlag6);
          end;
        end else begin
          dec(WinPFlag3);
          if WinPFlag3=0 then begin
            WinPFlag3 := 1;
          end;
        end;
      end;
      333: begin
        if GetWinPick4<>0 then begin
          if (WinPFlag6<ScreenCols) and (WinPFlag6<132) then begin
            inc(WinPFlag6);
          end;
          if WinPFlag3>((ScreenCols - WinPFlag6) + 1) then begin
            WinPFlag3 := (ScreenCols - WinPFlag6) + 1;
          end;
        end else begin
          inc(WinPFlag3);
          if WinPFlag3>((ScreenCols - WinPFlag6) + 1) then begin
            WinPFlag3 := (ScreenCols - WinPFlag6) + 1;
          end;
        end;
      end;
      327: begin
        if WinPFlag3=1 then begin
          WinPFlag4 := 1;
        end else begin
          WinPFlag3 := 1;
        end;
      end;
      335: begin
        if WinPFlag3=((ScreenCols - WinPFlag6) + 1) then begin
          WinPFlag4 := (ScreenRows - WinPFlag5) + 1;
        end else begin
          WinPFlag3 := (ScreenCols - WinPFlag6) + 1;
        end;
      end;
      329: begin
        if WinPFlag4>5 then begin
          dec(WinPFlag4, 5);
        end else begin
          WinPFlag4 := 1;
        end;
      end;
      337: begin
        if WinPFlag4<(((ScreenRows - WinPFlag5) + 1) - 5) then begin
          inc(WinPFlag4, 5);
        end else begin
          WinPFlag4 := (ScreenRows - WinPFlag5) + 1;
        end;
      end;
      271: begin
        if WinPFlag3>10 then begin
          dec(WinPFlag3, 10);
        end else begin
          WinPFlag3 := 1;
        end;
      end;
      9: begin
        if WinPFlag6<(ScreenCols - 10) then begin
          if WinPFlag3<((ScreenCols - WinPFlag6) - 10) then begin
            inc(WinPFlag3, 10);
          end else begin
            WinPFlag3 := (ScreenCols - WinPFlag6) + 1;
          end;
        end else begin
          WinPFlag3 := (ScreenCols - WinPFlag6) + 1;
        end;
      end;
      13: begin
        for Val12 := WinPFlag5 downto 1 do begin
          Val14 := 0;
          for Val13 := 0 to byte(WinPFlag6 - 1) do begin
            Temp2 := Temp2+chr(ReadCellChar(WinPFlag3 + Val13, (WinPFlag4 + Val12) - 1));
          end;
          WinPickCopyText(TrimRight(Temp2));
        end;
        WinPFlag2 := WinPFlag5;
      end;
      90, 122: begin
        WinPFlag6 := ScreenCols;
        if WinPFlag6>132 then begin
          WinPFlag6 := 132;
        end;
        WinPFlag3 := 1;
        WinPFlag4 := 1;
        if (WinPFlag5<>16) or (WinPFlag6<>ScreenCols) then begin
          WinPFlag5 := 16;
        end else begin
          WinPFlag5 := 1;
        end;
      end;
    end;
  until (LastKey=27) or (LastKey=13);
  LastKey := 0;
  WindFlag24 := Val16;
  KeysFlag5 := 1;
end;
{ Run win pick. }
function RunWinPick4(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; var Arg6: openstring; Arg7: ZSet): word;
var Buf200: array[1..2] of byte; Idx: integer absolute Buf200; Buf201: array[1..134] of byte; Temp3: TStr133 absolute
Buf201; Val22: byte; Val23: byte absolute Val22; Val24: byte; Val25: byte absolute Val24; Buf202: array[1..2] of byte;
  Val26: byte absolute Buf202; Val27: byte; Val28: byte absolute Val27; Temp4: shortint absolute Val27; Val29: byte;
  Val30: byte absolute Val29; Val31: byte; Val32: byte absolute Val31;
{$F-}
  { Get win pick. }
  function GetWinPick8(Temp5: string): string;
  begin
    if DialFlag2=0 then begin
      GetWinPick8 := Temp5;
    end else begin
      GetWinPick8 := RepeatChar(DialFlag2, TOctetView5(Temp5).v);
    end;
  end;
{$F+}
{$F-}
  { Display the text with its screen attribute. }
  procedure DrawWinPick;
  begin
    if Arg5<byte(Arg6[0]) then begin
      delete(Arg6, Arg5 + 1, 255);
    end;
    WriteColourAt(Arg, Arg2, Val26, GetWinPick8(Arg6));
    WriteAt(Arg + byte(Arg6[0]), Arg2, RepeatChar(WinPFlag, Arg5 - byte(Arg6[0])));
    MoveCursor(Arg + Idx, Arg2);
  end;
{$F+}
{$F-}
  { Read a normal or extended key. }
  procedure DrawWinPick2;
  var
    Val18: byte;
    Val19: byte absolute Val18;
  begin
    if WinPFlag8=1 then begin
      WinPFlag8 := 0;
      for Val19 := 0 to byte(Arg5 - 1) do begin
        WriteAt(Arg + Val19, Arg2, chr(WinPFlag));
      end;
      fillchar(Arg6, Arg5, 0);
      Idx := 0;
      MoveCursor(Arg, Arg2);
    end;
  end;
{$F+}
begin
  if UserFlag2<>0 then begin
    WinPFlag2 := 0;
  end;
  Val28 := 0;
  WindowsCallDos2(Val23, Val25);
  if WinPFlag10<>0 then begin
    RunWindows5;
  end else begin
    RunWindows3;
  end;
  fillchar(Temp3, 134, 0);
  Temp3 := Arg6;
  Arg6 := RepeatChar(0, Arg5);
  Arg6 := Temp3;
  Val26 := GetWindows(Arg4 and 247);
  if byte(Arg6[0])>Arg5 then begin
    delete(Arg6, Arg5 + 1, 255);
  end;
  Idx := byte(Arg6[0]);
  DrawWinPick;
  Val30 := 1;
  LastKey := 0;
  repeat
    if (WinPFlag8=0) and (Val30<>0) then begin
      Val30 := 0;
      Val26 := Arg4;
      DrawWinPick;
    end;
    MoveCursor(Arg + Idx, Arg2);
    while GetMouseDrv3=0 do begin
      RunTaskEnv2;
    end;
    if KeyReady<>0 then begin
      LastKey := ReadKeyCode;
    end else begin
      LastKey := GetMouseDrv2;
    end;
    if LastKey=60928 then begin
      LastKey := 27;
    end;
    if LastKey<>27 then begin
      case LastKey of
        331: begin
          WinPFlag8 := 0;
          if Idx>0 then begin
            dec(Idx);
          end;
        end;
        333: begin
          WinPFlag8 := 0;
          if byte(Arg6[0])>Idx then begin
            inc(Idx);
          end;
        end;
        372: begin
          WinPFlag8 := 0;
          inc(Idx);
          while (byte(Arg6[Idx])<>32) and (byte(Arg6[0])>Idx) do begin
            inc(Idx);
          end;
          while (byte(Arg6[Idx])=32) and (byte(Arg6[0])>Idx) do begin
            inc(Idx);
          end;
          dec(Idx);
          if Idx<=0 then begin
            Idx := 0;
          end else begin
            if byte(Arg6[0])<Idx then begin
              Idx := byte(Arg6[0]);
            end;
          end;
        end;
        371: begin
          WinPFlag8 := 0;
          dec(Idx);
          if byte(Arg6[Idx])=32 then begin
            while (byte(Arg6[Idx])=32) and (Idx>0) do begin
              dec(Idx);
            end;
          end;
          while (byte(Arg6[Idx])<>32) and (Idx>0) do begin
            dec(Idx);
          end;
          if Idx<=0 then begin
            Idx := 0;
          end else begin
            if byte(Arg6[0])<Idx then begin
              Idx := byte(Arg6[0]);
            end;
          end;
        end;
        328: begin
          if (UserFlag2<>0) and (ModeFlag=0) then begin
            inc(Val28);
            if Val28=17 then begin
              Val28 := 1;
            end;
            Arg6 := copy(DialBufBuffer[Temp4], 1, Arg5);
            WinPFlag8 := 1;
            Val30 := 1;
            Val26 := GetWindows(Arg4);
            Idx := byte(Arg6[0]);
            DrawWinPick;
          end;
        end;
        336: begin
          if (UserFlag2<>0) and (ModeFlag=0) then begin
            dec(Val28);
            if Temp4<=0 then begin
              Val28 := 16;
            end;
            Arg6 := copy(DialBufBuffer[Temp4], 1, Arg5);
            WinPFlag8 := 1;
            Val30 := 1;
            Val26 := GetWindows(Arg4);
            Idx := byte(Arg6[0]);
            DrawWinPick;
          end;
        end;
        327: begin
          WinPFlag8 := 0;
          Idx := 0;
        end;
        335: begin
          WinPFlag8 := 0;
          Idx := byte(Arg6[0]);
        end;
        338: begin
          WinPFlag10 := byte(WinPFlag10=0);
          if WinPFlag10<>0 then begin
            RunWindows5;
          end else begin
            RunWindows3;
          end;
        end;
        339: begin
          DrawWinPick2;
          delete(Arg6, Idx + 1, 1);
          WriteAt(Arg, Arg2, GetWinPick8(Arg6)+chr(WinPFlag));
        end;
        8: begin
          WinPFlag8 := 0;
          if Idx>0 then begin
            delete(Arg6, Idx, 1);
            WriteAt(Arg, Arg2, GetWinPick8(Arg6)+chr(WinPFlag));
            dec(Idx);
          end;
        end;
        286, 16..255: begin
          if (WinPFlag9 in Arg7) or (LastKey=286) then begin
            DrawWinPick2;
            if (Arg5>Idx) and (byte(Arg6[0])<=Arg5) then begin
              if (UserFlag<>0) and (LastKey<>286) then begin
                if byte(Arg6[0])=Idx then begin
                  Arg6 := Arg6+chr(UpperCode(WinPFlag9));
                end else begin
                  if (WinPFlag10<>0) and (byte(Arg6[0])<Arg5) then begin
                    insert(chr(UpperCode(WinPFlag9)), Arg6, Idx + 1);
                  end else begin
                    byte(Arg6[Idx + 1]) := UpperCode(WinPFlag9);
                  end;
                end;
              end else begin
                if LastKey=286 then begin
                  if Idx>0 then begin
                    Val32 := byte(Arg6[Idx]);
                  end else begin
                    Val32 := 0;
                  end;
                  if ShowWindows(CentreCol - 20, 2, HostFlag14, HostFlag12, HostFlag10, HostFlag13, Val32, 0)=27 then
  begin
                    LastKey := 65278;
                  end else begin
                    if Val32 in Arg7 then begin
                      LastKey := Val32;
                    end else begin
                      LastKey := 65278;
                    end;
                  end;
                end;
                if LastKey<>65278 then begin
                  if byte(Arg6[0])=Idx then begin
                    Arg6 := Arg6+chr(WinPFlag9);
                  end else begin
                    if WinPFlag10<>0 then begin
                      if byte(Arg6[0])<Arg5 then begin
                        insert(chr(WinPFlag9), Arg6, Idx + 1);
                      end else begin
                        dec(Idx);
                      end;
                    end else begin
                      byte(Arg6[Idx + 1]) := WinPFlag9;
                    end;
                  end;
                  LastKey := 0;
                end;
              end;
              if byte(Arg6[0])>Idx then begin
                inc(Idx);
              end;
              WriteAt(Arg, Arg2, GetWinPick8(Arg6));
            end;
          end;
        end;
      end;
    end;
  until (LastKey=27) or (LastKey=13) or ((ModeFlag<>0) and ((LastKey=328) or (LastKey=336) or (LastKey=271) or (
LastKey=9) or (LastKey=315)));
  if ModeFlag=0 then begin
    if LastKey=27 then begin
      Arg6 := Temp3;
    end else begin
      if (Arg6<>WinPArea) and (UserFlag2<>0) then begin
        WinPickCopyText(Arg6);
      end;
    end;
  end;
  UserFlag50 := Arg3;
  ProcessWindows3(Arg, Arg2, 32, Arg5);
  WriteAt(Arg, Arg2, GetWinPick8(Arg6));
  SetCursorPos(Val23, Val25);
  WinPFlag8 := 1;
  RunWinPick4 := LastKey;
end;
{ Write the text in the active window. }
function DrawWinPick3(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: byte; var Arg7): word;
var
  Val33: array[1..4] of byte;
  Temp6: TStr3 absolute Val33;
  Val34: array[1..2] of byte;
  Val35: byte absolute Val34;
  Num8: word absolute Val34;
begin
  Temp6 := LongStr(byte(Arg7));
  UserFlag2 := 0;
  LastKey := RunWinPick4(Arg, Arg2, Arg3, Arg4, Arg5, Temp6, ConfBufView);
  UserFlag2 := 1;
  Num8 := LeadingNumber(Temp6);
  if Arg6<Num8 then begin
    byte(Arg7) := Arg6;
  end else begin
    byte(Arg7) := Val35;
  end;
  WriteAt(Arg, Arg2, PadRight(LongStr(byte(Arg7)), Arg5));
  DrawWinPick3 := LastKey;
end;
{ Get win pick. }
function GetWinPick9(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; var Arg5): word;
var
  Val11: byte;
  Val12: byte absolute Val11;
  Val4: byte;
  Temp7: TStr1 absolute Val4;
  Arg9: array[1..2] of byte;
begin
  Temp7 := chr(byte(Arg5));
  UserFlag2 := 0;
  LastKey := RunWinPick4(Arg, Arg2, Arg3, Arg4, 1, Temp7, ConfBuf2View);
  UserFlag2 := 1;
  byte(Arg5) := Val12;
  GetWinPick9 := LastKey;
end;
{ Write the text in the active window. }
function DrawWinPick4(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: word; var Arg7): word;
var
  Val34: array[1..6] of byte;
  Temp8: TStr5 absolute Val34;
begin
  Temp8 := LongStr(word(Arg7));
  UserFlag2 := 0;
  LastKey := RunWinPick4(Arg, Arg2, Arg3, Arg4, Arg5, Temp8, ConfBufView);
  UserFlag2 := 1;
  word(Arg7) := LeadingNumber(Temp8);
  if word(Arg7)>Arg6 then begin
    word(Arg7) := Arg6;
  end;
  WriteAt(Arg, Arg2, PadRight(LongStr(word(Arg7)), Arg5));
  DrawWinPick4 := LastKey;
end;
{ Write the text in the active window. }
function DrawWinPick5(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: word; var Arg7): word;
var
  Val34: array[1..6] of byte;
  Temp8: TStr5 absolute Val34;
begin
  Temp8 := LongStr(integer(Arg7));
  UserFlag2 := 0;
  LastKey := RunWinPick4(Arg, Arg2, Arg3, Arg4, Arg5, Temp8, ConfBufView+[45]);
  UserFlag2 := 1;
  word(Arg7) := LeadingNumber(Temp8);
  if integer(Arg7)>Arg6 then begin
    word(Arg7) := Arg6;
  end;
  WriteAt(Arg, Arg2, PadRight(LongStr(integer(Arg7)), Arg5));
  DrawWinPick5 := LastKey;
end;
{ Write the text in the active window. }
function DrawWinPick6(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: longint; var Arg7): word;
var
  Buf203: array[1..16] of byte;
  Temp9: TStr15 absolute Buf203;
begin
  Temp9 := LongStr(longint(Arg7));
  UserFlag2 := 0;
  LastKey := RunWinPick4(Arg, Arg2, Arg3, Arg4, Arg5, Temp9, ConfBufView);
  UserFlag2 := 1;
  longint(Arg7) := LeadingNumber(Temp9);
  if longint(Arg7)>Arg6 then begin
    longint(Arg7) := Arg6;
  end;
  WriteAt(Arg, Arg2, PadRight(LongStr(longint(Arg7)), Arg5));
  DrawWinPick6 := LastKey;
end;
{ Write the text in the active window. }
function DrawWinPick7(Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: byte; Arg6: longint; var Arg7): word;
var
  Buf203: array[1..16] of byte;
  Val36: byte absolute Buf203;
  Temp9: TStr15 absolute Buf203;
  Buf196: array[1..4] of byte;
  Total8: longint absolute Buf196;
  Val37: byte;
  Val38: byte absolute Val37;
begin
  Total8 := 1;
  for Val38 := 1 to WinPFlag17 do begin
    Total8 := Total8 * 10;
  end;
  Arg6 := Arg6 * Total8;
  if (Arg6<0) or (Arg6>9999999) then begin
    Arg6 := 9999999;
  end;
  if longint(Arg7)>9999999 then begin
    longint(Arg7) := 9999999;
  end;
  if longint(Arg7)=0 then begin
    Temp9 := '0';
    if WinPFlag17<>0 then begin
      Temp9 := Temp9+StrUFlagView;
      for Val38 := 1 to WinPFlag17 do begin
        Temp9 := Temp9+'0';
      end;
    end;
  end else begin
    if WinPFlag17=0 then begin
      Temp9 := LongStr(longint(Arg7));
    end else begin
      if longint(Arg7)<Total8 then begin
        Temp9 := ZeroPad(longint(Arg7), WinPFlag17);
      end else begin
        Temp9 := LongStr(longint(Arg7));
      end;
      insert(StrUFlagView, Temp9, (Val36 - WinPFlag17) + 1);
    end;
  end;
  UserFlag2 := 0;
  LastKey := RunWinPick4(Arg, Arg2, Arg3, Arg4, Arg5, Temp9, ConfBufView+[WinPFlag16]);
  UserFlag2 := 1;
  if (pos(chr(WinPFlag16), Temp9))<>0 then begin
    longint(Arg7) := (LeadingNumber(copy(Temp9, 1, (pos(chr(WinPFlag16), Temp9)) - 1))) * Total8;
    Temp9 := copy(Temp9, (pos(chr(WinPFlag16), Temp9)) + 1, WinPFlag17);
    if Val36=WinPFlag17 then begin
      inc(longint(Arg7), LeadingNumber(Temp9));
    end else begin
      if Val36=(WinPFlag17 - 1) then begin
        inc(longint(Arg7), LeadingNumber(Temp9) * 10);
      end else begin
        if Val36=(WinPFlag17 - 2) then begin
          inc(longint(Arg7), LeadingNumber(Temp9) * 100);
        end else begin
          if Val36=(WinPFlag17 - 3) then begin
            inc(longint(Arg7), LeadingNumber(Temp9) * 1000);
          end;
        end;
      end;
    end;
  end else begin
    longint(Arg7) := LeadingNumber(Temp9) * Total8;
  end;
  if longint(Arg7)>Arg6 then begin
    longint(Arg7) := Arg6;
  end;
  if longint(Arg7)<0 then begin
    longint(Arg7) := 0;
  end;
  WriteAt(Arg, Arg2, StrUtilCopyData(TrimRight(StrUtilDeleteText4(longint(Arg7))), Arg5));
  DrawWinPick7 := LastKey;
end;
{ Scan win pick. }
procedure ScanWinPick2;
var
  Val7: byte;
  Val8: byte absolute Val7;
begin
  while KeyReady<>0 do begin
    Val8 := ReadKeyChar;
  end;
  LastKey := 0;
end;
{ Get win pick. }
function GetWinPick10(Arg: word): word;
begin
  GetWinPick10 := Arg;
  if (Arg>=97) and (Arg<=122) then begin
    GetWinPick10 := Arg - 32;
  end;
end;
{ Select the help file and topic for the current menu. }
procedure SetHelpTopic(HelpFile: string; Topic: string);
begin
  HelpArea := HelpFile;
  HelpArea2 := Topic;
  HelpFlag := 0;
  HelpPosn2 := 1;
  HelpPosn := 1;
end;
{ Mark the start of the interval. }
function PickItem(Arg: byte; Arg2: byte; var Arg3; Arg4: byte; Arg5: byte; Arg6: byte; Arg7: byte): word;
var
  Val11: byte;
  Val12: byte absolute Val11;
  Val4: byte;
  Val13: byte absolute Val4;
  Val39: byte;
  Val40: byte absolute Val39;
  Val33: byte;
  Val41: byte absolute Val33;
  Val42: byte;
  Val43: byte absolute Val42;
  Val34: byte;
  Val35: byte absolute Val34;
  Buf194: array[1..132] of byte;
  Val44: byte;
  Buf204: array[0..1] of byte absolute Val44;
  Val45: byte;
  Val46: byte absolute Val45;
  Num9: word absolute Val45;
  Val47: byte;
  Val48: byte absolute Val47;
  Val49: byte;
  Val50: byte absolute Val49;
  Val51: byte;
  Val52: byte absolute Val51;
  Val53: byte;
  Val54: byte absolute Val53;
  Val55: byte;
  Val56: byte absolute Val55;
begin
  Val54 := CursorCol;
  Val56 := CursorRow;
  LastKey := 0;
  RunMouseDrv16;
  if WinPFlag13=0 then begin
    WinPFlag13 := ScreenRows;
  end;
  if byte(Arg3)>Arg2 then begin
    byte(Arg3) := Arg2;
  end else begin
    if byte(Arg3)<=1 then begin
      byte(Arg3) := 1;
    end;
  end;
  Val12 := UserFlag50;
  if (Arg7<>1) and (Arg7<>2) then begin
    fillchar(HelpArea3, 2025, 0);
  end;
  Val43 := 0;
  Val41 := byte(Arg3);
  if Arg6=0 then begin
    if Slot151[WindFlag14].v=0 then begin
      Val40 := (Slot67[WindFlag14].v - Slot66[WindFlag14].v) - 1;
    end else begin
      Val40 := (Slot67[WindFlag14].v - Slot66[WindFlag14].v) - 2;
    end;
  end else begin
    Val40 := Arg6;
  end;
  RunWindows4;
  repeat
    StartClock(6);                                                      { Mark the start of the interval. }
    WinPAddrView;
    if ConfFlag5Buffer[Val41]=0 then begin
      while (ConfFlag5Buffer[Val41]=0) and (Val41<Arg2) and (Val41<25) do begin
        inc(Val41);
      end;
      if ConfFlag5Buffer[Val41]=0 then begin
        while (ConfFlag5Buffer[Val41]=0) and (Val41>1) do begin
          dec(Val41);
        end;
      end;
    end;
    if Val43<>Val41 then begin
      for Val35 := Arg5 to Val40 do begin
        Buf204[Val35] := ReadCellAttr(Val35, (Val41 + Arg) - 1);
        PutCellAttr(Val35, (Val41 + Arg) - 1, Arg4);
      end;
      Val35 := Arg5;
      while ((ReadCellChar(Val35, (Val41 + Arg) - 1))=32) and (Val35<Val40) do begin
        inc(Val35);
      end;
      Val50 := Val35;
    end;
    if (Arg7=1) and (LastKey<>10) and (Val41<=25) then begin
      WindFlag24 := 0;
      UserFlag50 := 7;
      WindowsCopyText(WinPFlag12, WinPFlag13, PadRight(ModeBufBuffer[Val41], WinPFlag11));
      WindFlag24 := 1;
    end;
    if LastKey=10 then begin
      LastKey := 0;
    end;
    if Val50<>0 then begin
      MoveCursor(Val50, (Val41 + Arg) - 1);
    end else begin
      if XferFlag8<>0 then begin
        if Arg7=1 then begin
          RunWindows10(WinPFlag12, WinPFlag13);
        end else begin
          StartTone(1000);
          WaitMillis(50);
          StartTone(800);
          WaitMillis(50);
          StopTone;
        end;
      end;
    end;
    if WinPFlag7<>0 then begin
      RunMouseDrv15;
    end;
    while (GetMouseDrv3=0) and (HelpAddrView(@Val54, @Val56)=0) do begin
      UIAddrView;
      RunTaskEnv2;
    end;
    if KeyReady<>0 then begin
      LastKey := ReadKeyCode;
    end else begin
      if GetMouseDrv<>0 then begin
        LastKey := GetMouseDrv2;
      end;
    end;
    if LastKey=60928 then begin
      LastKey := 27;
    end;
    RunMouseDrv16;
    Val43 := Val41;
    Num9 := GetWinPick10(LastKey);
    if ConfFlag3<>0 then begin
      for Val35 := 1 to 35 do begin
        if ConfBuf5Buffer[Val35]=GetWinPick10(LastKey) then begin
          LastKey := 4095;
        end;
      end;
    end;
    if (LastKey<>27) and (LastKey<>301) and (LastKey<>4095) and (LastKey<>65535) then begin
      case LastKey of
        10: begin
          Val50 := 0;
        end;
        315: begin
          Val13 := Val40;
          Val52 := Arg7;
          HelpFlag := 0;
          while ((Val40 - Arg5) + 2)>41 do begin
            dec(Val40);
          end;
          for Val35 := Arg5 to Val40 do begin
            HelpFlagView := HelpFlagView+chr(ReadCellChar(Val35, (Val43 + Arg) - 1));
          end;
          HelpFlagView := UpperString(TrimRight(TrimLeft(HelpFlagView)))+'^';
          HelpBufView;
          Val40 := Val13;
          HelpFlag := 0;
          Arg7 := Val52;
        end;
        328, 271: begin
          if Val41>1 then begin
            dec(Val41);
          end else begin
            Val41 := Arg2;
          end;
          if Val41<=25 then begin
            while (ConfFlag5Buffer[Val41]=0) and (Val41>1) do begin
              dec(Val41);
            end;
            if (Val41=1) and (ConfFlag5Buffer[Val41]=0) then begin
              Val41 := Arg2;
            end;
            while (ConfFlag5Buffer[Val41]=0) and (Val41>1) do begin
              dec(Val41);
            end;
          end;
        end;
        336, 9: begin
          if Val41<Arg2 then begin
            inc(Val41);
          end else begin
            Val41 := 1;
          end;
          if Val41<=25 then begin
            while (ConfFlag5Buffer[Val41]=0) and (Val41<Arg2) do begin
              inc(Val41);
            end;
            if (Val41=Arg2) and (ConfFlag5Buffer[Val41]=0) then begin
              Val41 := 1;
            end;
            while (ConfFlag5Buffer[Val41]=0) and (Val41<Arg2) do begin
              inc(Val41);
            end;
          end;
        end;
        327, 329: begin
          Val41 := 1;
          if Val41<=25 then begin
            while (ConfFlag5Buffer[Val41]=0) and (Val41<Arg2) do begin
              inc(Val41);
            end;
          end;
        end;
        335, 337: begin
          Val41 := Arg2;
          if Val41<=25 then begin
            while (ConfFlag5Buffer[Val41]=0) and (Val41>1) do begin
              dec(Val41);
            end;
          end;
        end;
        else begin
          Val48 := 0;
          Val35 := 1;
          while (Val35<=Arg2) and (Val48=0) do begin
            if (LastKey=61184) and ((((Val35 + WindFlag30) + Arg) - 1)=PhonFlag10) and ((ConfFlag2<>0) or (
ConfFlag5Buffer[Val35]<>0)) then begin
              Val48 := Val35;
            end else begin
              if (ConfFlag15Buffer[Val35]=UpperCode(WinPFlag9)) and (ConfFlag15Buffer[Val35]<>0) and ((ConfFlag2<>0) or (
ConfFlag5Buffer[Val35]<>0)) and (LastKey<256) then begin
                Val48 := Val35;
              end;
            end;
            inc(Val35);
          end;
          if Val48<>0 then begin
            if (Arg7=1) and (Val41<>Val48) and (Val41<=25) then begin
              WindFlag24 := 0;
              UserFlag50 := 7;
              WindowsCopyText(WinPFlag12, WinPFlag13, PadRight(ModeBufBuffer[Val48], WinPFlag11));
              WindFlag24 := 1;
            end;
            Val41 := Val48;
            if Val43<>Val41 then begin
              for Num9 := Arg5 to Val40 do begin
                PutCellAttr(Val46, (Val43 + Arg) - 1, Buf204[Num9]);
                Buf204[Num9] := ReadCellAttr(Val46, (Val41 + Arg) - 1);
                PutCellAttr(Val46, (Val41 + Arg) - 1, Arg4);
              end;
            end;
            Val43 := Val41;
            LastKey := 13;
          end;
        end;
      end;
    end;
    if (Val43<>Val41) and (LastKey<>4095) and (LastKey<>65535) then begin
      for Val35 := Arg5 to Val40 do begin
        PutCellAttr(Val35, (Val43 + Arg) - 1, Buf204[Val35]);
      end;
    end;
  until (LastKey=13) or (LastKey=27) or (LastKey=4095) or (LastKey=65535) or (LastKey=301);
  for Val35 := Arg5 to Val40 do begin
    PutCellAttr(Val35, (Val41 + Arg) - 1, Buf204[Val35]);
  end;
  byte(Arg3) := Val41;
  if (LastKey=27) or (LastKey=301) then begin
    PickItem := 27;
  end else begin
    if (LastKey=13) or (LastKey=32) then begin
      PickItem := 13;
    end else begin
      if LastKey=4095 then begin
        for Val35 := 1 to 35 do begin
          if ConfBuf5Buffer[Val35]=Num9 then begin
            PickItem := ConfBuf5Buffer[Val35];
          end;
        end;
      end else begin
        if LastKey=65535 then begin
          PickItem := 65535;
        end;
      end;
    end;
  end;
  if Arg7<>2 then begin
    ConfFlag2 := 1;
    for Val35 := 1 to 25 do begin
      ConfFlag5Buffer[Val35] := 1;
      ConfFlag15Buffer[Val35] := 255;
    end;
    ConfFlag3 := 0;
    fillchar(ConfNumValue, 70, 0);
    WinPFlag11 := 80;
    WinPFlag12 := 1;
    WinPFlag13 := 0;
  end;
  HelpBufPtr := @RunWinPick6;
  MoveCursor(Val54, Val56);
  LastKey := 0;
  UserFlag50 := Val12;
  RunMouseDrv16;
end;
begin
  WinPAddr := @RunWinPick6;
  UIAddr := @RunWinPick6;
  StarAddr := @RunWinPick5;
  HelpAddr := @GetWinPick11;
  HelpBufPtr := @RunWinPick6;
  fillchar(WinPArea, 2128, 0);
  for WinPFlag14 := 1 to 25 do begin
    ConfFlag5Buffer[WinPFlag14] := 1;
    ConfFlag15Buffer[WinPFlag14] := 255;
  end;
  fillchar(HelpArea3, 2025, 0);
  fillchar(ConfNumValue, 70, 0);
end.
