{ Colour picker, ASCII chart. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit WinPick;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure RunWinPick2;
function GetWinPick(Arg: integer; Arg2: integer; Arg3: integer; Arg4: integer): boolean;
function GetWinPick2: boolean;
function GetWinPick3: boolean;
function GetWinPick4: boolean;
function GetWinPick5: boolean;
function GetWinPick6: boolean;
function GetWinPick7: boolean;
procedure SetWinPick(Arg4: byte);
procedure SetWinPick2(Arg4: byte);
procedure SetWinPick3(Arg4: byte);
procedure WinPickCopyText(Arg4: string);
procedure RunWinPick3;
function RunWinPick4(Arg5: byte; Arg6: byte; Arg7: byte; Arg8: byte; Arg9: byte; var Arg2: openstring; Arg4: TSB):
  integer;
function DrawWinPick3(Arg7: byte; Arg8: byte; Arg9: byte; Arg10: byte; Arg: byte; Arg2: byte; var Arg4): integer;
function GetWinPick9(Arg9: byte; Arg10: byte; Arg: byte; Arg2: byte; var Arg4): integer;
function DrawWinPick4(Arg7: byte; Arg8: byte; Arg9: byte; Arg10: byte; Arg: byte; Arg2: integer; var Arg4): integer;
function DrawWinPick5(Arg7: byte; Arg8: byte; Arg9: byte; Arg10: byte; Arg: byte; Arg2: integer; var Arg4): integer;
function DrawWinPick6(Arg6: byte; Arg7: byte; Arg8: byte; Arg9: byte; Arg10: byte; Arg2: longint; var Arg4): integer;
function DrawWinPick7(Arg6: byte; Arg7: byte; Arg8: byte; Arg9: byte; Arg10: byte; Arg2: longint; var Arg4): integer;
procedure ScanWinPick;
function GetWinPick10(Arg4: integer): word;
procedure SetHelpTopic(HelpFile: string; Topic: string);
function PickItem(Arg7: byte; Arg8: byte; var Arg10; Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte): integer;
procedure RunWinPick;
implementation
uses KeyInput, TaskEnv, Windows, MouseDrv, StrUtil, OpCrt;
type
  NQ=procedure;
  NvvB=function(var Arg11; var Arg12): byte;
  TBlock133=record case byte of 0: (f: array[0..132] of byte); 1: (x: array[1..133] of byte) end;
  TBlock1332=record case byte of 0: (f: byte); 1: (x: array[1..133] of byte) end;
  TBlock22=record case byte of 0: (f: byte); 1: (x: array[1..22] of byte) end;
  TBlock81=record case byte of 0: (f: byte); 1: (x: array[1..81] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Val: byte);
    1: (Filler: array[1..2] of byte; Idx: integer) end;
  TVariantFieldRec=record case word of 0: (Temp: TByteArray20);
    1: (Val2: byte);
    2: (Buf2: array[1..21] of byte);
    3: (Filler2: array[1..1] of byte; Val3: byte) end;
  TVariantFieldRec2=record case word of 0: (Temp2: TStr1);
    1: (Buf3: array[1..2] of byte);
    2: (Filler3: array[1..1] of byte; Val4: byte) end;
  PString=^string;
  PDataView=^TDataView;
var
  HelpBuf4View: NQ absolute HelpBuf4;
  WinPLong2View: NQ absolute WinPLong2;
  HelpLongView: NvvB absolute HelpLong;
  DialBuf3Buffer: array[0..491] of TBlock1332 absolute DialBuf3;
  DialBuf3Buffer2: array[0..491] of TStr132 absolute DialBuf3;
  ConfFlag8Buffer: array[0..65519] of byte absolute ConfFlag8;
  ConfFlag19Buffer: array[0..65519] of byte absolute ConfFlag19;
  ModeFlagBuffer: array[0..2977] of TBlock22 absolute ModeFlag;
  ModeFlag2Buffer: array[0..2977] of TBlock22 absolute ModeFlag2;
  WinPFlag8Buffer: array[0..2977] of TBlock22 absolute WinPFlag8;
  ConfNumBuffer: array[0..32759] of integer absolute ConfNum;
  HelpBuf3Buffer2: array[0..807] of TBlock81 absolute HelpBuf3;
  UIFlag9Value: byte absolute UIFlag9;
  RegFFlagValue: byte absolute RegFFlag;
  WindowWorkValue: byte absolute WindowWork;
  WinPFlagValue: byte absolute WinPFlag;
  SetuFlag2Value: byte absolute SetuFlag2;
  WinPFlag2Value: byte absolute WinPFlag2;
  WinPFlag3Value: byte absolute WinPFlag3;
  WinPFlag4Value: byte absolute WinPFlag4;
  WinPFlag5Value: byte absolute WinPFlag5;
  KeysFlag4Value: byte absolute KeysFlag4;
  DialFlag5Value: byte absolute DialFlag5;
  InfoFlagValue: byte absolute InfoFlag;
  PhonFlag2Value: byte absolute PhonFlag2;
  LastKeyValue: byte absolute LastKey;
  WinPFlag6Value: byte absolute WinPFlag6;
  HelpFlagValue: byte absolute HelpFlag;
  DialFlag6Value: byte absolute DialFlag6;
  ConfFlagValue: byte absolute ConfFlag;
  PhonFlag4Value: byte absolute PhonFlag4;
  PhonFlag5Value: byte absolute PhonFlag5;
  WinPFlag7Value: byte absolute WinPFlag7;
  ConfFlag2Value: byte absolute ConfFlag2;
  DialNumValue: byte absolute DialNum;
  DialNum2Value: byte absolute DialNum2;
  DialFlag7Value: byte absolute DialFlag7;
  MouseKeysValue: byte absolute MouseKeys;
  ModeBufValue: byte absolute ModeBuf;
  ConfNum2Value: byte absolute ConfNum2;
  WinPBuf2Value: byte absolute WinPBuf2;
  WinPNumValue: byte absolute WinPNum;
  MainFlag6Value: byte absolute MainFlag6;
  UINum16Value: byte absolute UINum16;
  ScreenColsValue: byte absolute ScreenCols;
  CentreColValue: byte absolute CentreCol;
  ScreenRowsValue: byte absolute ScreenRows;
  UtilNum6Value: byte absolute UtilNum6;
  SetuFlag6Value: byte absolute SetuFlag6;
  SetuFlag8Value: byte absolute SetuFlag8;
  SetuFlag9Value: byte absolute SetuFlag9;
  SetuNum3Value: byte absolute SetuNum3;
  FileFlag8Value: byte absolute FileFlag8;
  WinPFlag9Value: byte absolute WinPFlag9;
  UserNumValue: byte absolute UserNum;
  MainFlag18Value: byte absolute MainFlag18;
  WinPFlagCh: char absolute WinPFlag;
  LastKeyCh: char absolute LastKey;
  WinPFlag9Ch: char absolute WinPFlag9;
  ConfigCharsView: TSB absolute ConfigChars;
  AllCharsView: TSB absolute AllChars;
  HelpNumIndex: integer absolute HelpNum;
  HelpNum2Index: integer absolute HelpNum2;
  LastKeyIndex: integer absolute LastKey;
  WinPFlag6Flag: boolean absolute WinPFlag6;
  HelpLongPtr: pointer absolute HelpLong;
  HelpBuf4Ptr: pointer absolute HelpBuf4;
  WinPLongPtr: pointer absolute WinPLong;
  WinPLong2Ptr: pointer absolute WinPLong2;
  StarLong4Ptr: pointer absolute StarLong4;
  WinPBuf2View: TStr132 absolute WinPBuf2;
  WindowWorkText: string absolute WindowWork;
  HelpTopicView: TStr20 absolute HelpTopic;
  WindowWorkView: TStr40 absolute WindowWork;
  WinPBuf2Text: string absolute WinPBuf2;
  StrUFlagText: string absolute StrUFlag;
  HelpLineView: TStr79 absolute HelpLine;
  LastKeyWord: word absolute LastKey;
var
  Idx2: integer absolute $40: $17;
{$F+}
{$F-}function WinPickCallDos: byte; forward; {$F+}
{ Run win pick. }
procedure RunWinPick;
begin
  StartTone(1000);
  WaitMillis(100);
  StopTone;
end;
{ Run win pick. }
procedure RunWinPick2;
begin
end;
{ Get win pick. }
function GetWinPick(Arg: integer; Arg2: integer; Arg3: integer; Arg4: integer): boolean;
begin
  GetWinPick := false;
end;
{$F-}
{ Call the Keyboard BIOS. }
function WinPickCallDos: byte;
var Temp3: TVariantFieldRec;
begin
  Temp3.Val3 := 2;
  intr(22, Registers(Temp3.Temp));
  WinPickCallDos := Temp3.Val2;
end;
{$F+}
{ Get win pick. }
function GetWinPick2: boolean;
begin
  GetWinPick2 := ((WinPickCallDos and 8)=8);
end;
{ Get win pick. }
function GetWinPick3: boolean;
begin
  GetWinPick3 := ((WinPickCallDos and 4)=4);
end;
{ Get win pick. }
function GetWinPick4: boolean;
begin
  GetWinPick4 := (((WinPickCallDos and 2)=2) or ((WinPickCallDos and 1)=1));
end;
{ Get win pick. }
function GetWinPick5: boolean;
var Num7: word;
  Idx3: integer absolute Num7;
begin
  Num7 := swap(Idx2);
  GetWinPick5 := ((Idx3 and 16384)<>0);
end;
{ Get win pick. }
function GetWinPick6: boolean;
var Num7: word;
  Idx3: integer absolute Num7;
begin
  Num7 := swap(Idx2);
  GetWinPick6 := ((Idx3 and 8192)<>0);
end;
{ Get win pick. }
function GetWinPick7: boolean;
var Num7: word;
  Idx3: integer absolute Num7;
begin
  Num7 := swap(Idx2);
  GetWinPick7 := ((Idx3 and 4096)<>0);
end;
{ Set win pick. }
procedure SetWinPick(Arg4: byte);
begin
  if (Arg4<>0) then
    Idx2 := (Idx2 or 64)
  else
    Idx2 := (Idx2 and 191);
end;
{ Set win pick. }
procedure SetWinPick2(Arg4: byte);
begin
  if (Arg4<>0) then
    Idx2 := (Idx2 or 32)
  else
    Idx2 := (Idx2 and 223);
end;
{ Set win pick. }
procedure SetWinPick3(Arg4: byte);
begin
  if (Arg4<>0) then
    Idx2 := (Idx2 or 16)
  else
    Idx2 := (Idx2 and 239);
end;
{ Extract the required part of the string. }
procedure WinPickCopyText(Arg4: string);
var Val5: byte;
begin
  for Val5 := 16 downto 2 do
    DialBuf3Buffer2[Val5] := PString(@DialBuf3Buffer[(Val5 - 1)].f)^;
  WinPBuf2View := copy(Arg4, 1, 133);
end;
{ Run win pick. }
procedure RunWinPick3;
var Val6: byte;
  Val7: byte;
  Val8: byte;
  Val9: byte;
  Buf4: array[1..2128] of byte;
  Val10: byte absolute Buf4;
  Temp4: TStr132 absolute Buf4;
  Temp5: string absolute Buf4;
  Val11: byte;
  Buf5: array[1..3] of byte;
  Val12: byte absolute Buf5;
  Buf6: array[1..245] of TBlock133 absolute Buf4;
{$F-}
  { Process win pick. }
  procedure ProcessWinPick;
  var Val13: byte;
    Val14: byte;
  begin
    for Val13 := 1 to WinPFlag4Value do
    begin
      for Val14 := 0 to (WinPFlag5Value - 1) do
      begin
        Buf6[Val13].f[Val14] := ReadCellAttr((WinPFlag2Value + Val14), ((WinPFlag3Value + Val13) - 1));
        PutCellAttr((WinPFlag2Value + Val14), ((WinPFlag3Value + Val13) - 1), SetuFlag2Value);
      end;
    end;
  end;
{$F+}
{$F-}
  { Allow for the width of the current screen. }
  procedure WinPickReadKey;
  var Val13: byte;
    Val14: byte;
  begin
    for Val13 := 1 to WinPFlag4Value do
    begin
      for Val14 := 0 to (WinPFlag5Value - 1) do
        PutCellAttr((WinPFlag2Value + Val14), ((WinPFlag3Value + Val13) - 1), Buf6[Val13].f[Val14]);
    end;
  end;
{$F+}
begin
  KeysFlag4Value := 0;
  Val11 := UINum16Value;
  UINum16Value := 0;
  DialFlag5Value := 0;
  if (((WinPFlag3Value + WinPFlag4Value) - 1)>ScreenRowsValue) then
    WinPFlag3Value := (ScreenRowsValue - (WinPFlag4Value - 1));
  if (WinPFlag5Value>ScreenColsValue) then
    WinPFlag5Value := ScreenColsValue;
  if ((WinPFlag2Value + WinPFlag5Value)>ScreenColsValue) then
    WinPFlag2Value := 1;
  repeat
    if (InfoFlagValue<>0) then
      SetMousePos(WinPFlag2Value, WinPFlag3Value);
    ProcessWinPick;
    repeat
      if ((InfoFlagValue<>0) and ((MouseCol<>WinPFlag2Value) or (MouseRow<>WinPFlag3Value))) then
      begin
        WinPickReadKey;
        WinPFlag2Value := MouseCol;
        WinPFlag3Value := MouseRow;
        if (((WinPFlag3Value + WinPFlag4Value) - 1)>ScreenRowsValue) then
          WinPFlag3Value := ((ScreenRowsValue - WinPFlag4Value) + 1);
        if (WinPFlag2Value>((ScreenColsValue - WinPFlag5Value) + 1)) then
          WinPFlag2Value := ((ScreenColsValue - WinPFlag5Value) + 1);
        SetMousePos(WinPFlag2Value, WinPFlag3Value);
        ProcessWinPick;
      end;
      RunTaskEnv2;
    until ((KeyReady<>0) or ((InfoFlagValue<>0) and GetMouseDrv));
    if (KeyReady<>0) then
      LastKeyIndex := ReadKeyCode
    else
    begin
      if ((InfoFlagValue<>0) and GetMouseDrv) then
      begin
        DialNum2Value := 0;
        LastKeyIndex := GetMouseDrv2;
        if (word(LastKeyIndex)=61184) then
        begin
          LastKeyIndex := 13;
          while (MouseRelease(1, Val12, DialFlag7Value, MouseKeysValue)=0) do
            RunTaskEnv2;
        end
        else
        begin
          if (word(LastKeyIndex)=60928) then
          begin
            WinPickReadKey;
            WinPFlag2Value := 1;
            WinPFlag3Value := 1;
            ProcessWinPick;
            SetMousePos(WinPFlag5Value, WinPFlag4Value);
            Val6 := 1;
            Val7 := 1;
            while (MouseRelease(2, Val12, DialFlag7Value, MouseKeysValue)=0) do
            begin
              if ((MouseRow<>WinPFlag4Value) or (MouseCol<>WinPFlag5Value)) then
              begin
                WinPickReadKey;
                WinPFlag5Value := MouseCol;
                if (WinPFlag5Value>ScreenColsValue) then
                  WinPFlag5Value := ScreenColsValue
                else
                begin
                  if (WinPFlag5Value<1) then
                    WinPFlag5Value := 1;
                end;
                WinPFlag4Value := MouseRow;
                if (WinPFlag4Value>16) then
                  WinPFlag4Value := 16
                else
                begin
                  if (WinPFlag4Value<1) then
                    WinPFlag4Value := 1;
                end;
                SetMousePos(WinPFlag5Value, WinPFlag4Value);
                ProcessWinPick;
              end;
            end;
          end;
        end;
        DialNum2Value := 1;
      end;
    end;
    WinPickReadKey;
    case LastKeyIndex of
      328:
      begin
        if GetWinPick4 then
        begin
          if (WinPFlag4Value>1) then
            dec(WinPFlag4Value);
        end
        else
        begin
          dec(WinPFlag3Value);
          if (WinPFlag3Value<1) then
            WinPFlag3Value := ((ScreenRowsValue - WinPFlag4Value) + 1);
        end;
      end;
      336:
      begin
        if GetWinPick4 then
        begin
          if (((WinPFlag4Value + WinPFlag3Value)>ScreenRowsValue) and (WinPFlag4Value<16)) then
            dec(WinPFlag3Value);
          if (WinPFlag4Value<16) then
            inc(WinPFlag4Value);
        end
        else
        begin
          inc(WinPFlag3Value);
          if (((WinPFlag3Value + WinPFlag4Value) - 1)>ScreenRowsValue) then
            WinPFlag3Value := 1;
        end;
      end;
      331:
      begin
        if GetWinPick4 then
        begin
          if (WinPFlag5Value>1) then
            dec(WinPFlag5Value);
        end
        else
        begin
          dec(WinPFlag2Value);
          if (WinPFlag2Value=0) then
            WinPFlag2Value := 1;
        end;
      end;
      333:
      begin
        if GetWinPick4 then
        begin
          if ((WinPFlag5Value<ScreenColsValue) and (WinPFlag5Value<132)) then
            inc(WinPFlag5Value);
          if (WinPFlag2Value>((ScreenColsValue - WinPFlag5Value) + 1)) then
            WinPFlag2Value := ((ScreenColsValue - WinPFlag5Value) + 1);
        end
        else
        begin
          inc(WinPFlag2Value);
          if (WinPFlag2Value>((ScreenColsValue - WinPFlag5Value) + 1)) then
            WinPFlag2Value := ((ScreenColsValue - WinPFlag5Value) + 1);
        end;
      end;
      327:
      begin
        if (WinPFlag2Value=1) then
          WinPFlag3Value := 1
        else
          WinPFlag2Value := 1;
      end;
      335:
      begin
        if (WinPFlag2Value=((ScreenColsValue - WinPFlag5Value) + 1)) then
          WinPFlag3Value := ((ScreenRowsValue - WinPFlag4Value) + 1)
        else
          WinPFlag2Value := ((ScreenColsValue - WinPFlag5Value) + 1);
      end;
      329:
      begin
        if (WinPFlag3Value>5) then
          dec(WinPFlag3Value, 5)
        else
          WinPFlag3Value := 1;
      end;
      337:
      begin
        if (WinPFlag3Value<(((ScreenRowsValue - WinPFlag4Value) + 1) - 5)) then
          inc(WinPFlag3Value, 5)
        else
          WinPFlag3Value := ((ScreenRowsValue - WinPFlag4Value) + 1);
      end;
      271:
      begin
        if (WinPFlag2Value>10) then
          dec(WinPFlag2Value, 10)
        else
          WinPFlag2Value := 1;
      end;
      9:
      begin
        if (WinPFlag5Value<(ScreenColsValue - 10)) then
        begin
          if (WinPFlag2Value<((ScreenColsValue - WinPFlag5Value) - 10)) then
            inc(WinPFlag2Value, 10)
          else
            WinPFlag2Value := ((ScreenColsValue - WinPFlag5Value) + 1);
        end
        else
          WinPFlag2Value := ((ScreenColsValue - WinPFlag5Value) + 1);
      end;
      13:
      begin
        for Val8 := WinPFlag4Value downto 1 do
        begin
          Val10 := 0;
          for Val9 := 0 to (WinPFlag5Value - 1) do
            Temp4 := Temp5+chr(ReadCellChar((WinPFlag2Value + Val9), ((WinPFlag3Value + Val8) - 1)));
          WinPickCopyText(TrimRight(Temp5));
        end;
      end;
      90, 122:
      begin
        WinPFlag5Value := ScreenColsValue;
        if (WinPFlag5Value>132) then
          WinPFlag5Value := 132;
        WinPFlag2Value := 1;
        WinPFlag3Value := 1;
        if ((WinPFlag4Value<>16) or (WinPFlag5Value<>ScreenColsValue)) then
          WinPFlag4Value := 16
        else
          WinPFlag4Value := 1;
      end;
    end;
  until ((LastKeyIndex=27) or (LastKeyIndex=13));
  LastKeyIndex := 0;
  UINum16Value := Val11;
  KeysFlag4Value := 1;
end;
{ Run win pick. }
function RunWinPick4(Arg5: byte; Arg6: byte; Arg7: byte; Arg8: byte; Arg9: byte; var Arg2: openstring; Arg4: TSB):
  integer;
var Idx4: integer;
  Temp6: TByteArray134;
  Temp7: TStr133 absolute Temp6;
  Temp8: string absolute Temp6;
  Val15: byte;
  Val16: byte;
  Buf7: array[1..2] of byte;
  Val17: byte absolute Buf7;
  Val18: byte;
  Temp9: shortint absolute Val18;
  Val19: byte;
  Val20: byte;
{$F-}
  { Get win pick. }
  function GetWinPick8(Temp10: string): string;
  var Temp11: TDataView absolute Temp10;
  begin
    if (DialNumValue=0) then
      GetWinPick8 := Temp10
    else
      GetWinPick8 := RepeatChar(DialNumValue, Temp11.Val);
  end;
{$F+}
{$F-}
  { Display the text with its screen attribute. }
  procedure DrawWinPick;
  begin
    if (Arg9<byte(Arg2[0])) then
      delete(Arg2, (Arg9 + 1), 255);
    WriteColourAt(Arg5, Arg6, Val17, GetWinPick8(Arg2));
    WriteAt((Arg5 + byte(Arg2[0])), Arg6, RepeatChar(WinPFlagValue, (Arg9 - byte(Arg2[0]))));
    MoveCursor((Arg5 + Idx4), Arg6);
  end;
{$F+}
{$F-}
  { Read a normal or extended key. }
  procedure DrawWinPick2;
  var Val13: byte;
  begin
    if (PhonFlag2Value=1) then
    begin
      PhonFlag2Value := 0;
      for Val13 := 0 to (Arg9 - 1) do
        WriteAt((Arg5 + Val13), Arg6, WinPFlagCh);
      fillchar(Arg2, Arg9, 0);
      Idx4 := 0;
      MoveCursor(Arg5, Arg6);
    end;
  end;
{$F+}
begin
  Val18 := 0;
  WindowsCallDos2(Val15, Val16);
  if (WinPFlag6Value<>0) then
    RunWindows5
  else
    RunWindows3;
  fillchar(Temp6, 134, 0);
  Temp7 := Arg2;
  Arg2 := RepeatChar(0, Arg9);
  Arg2 := Temp8;
  Val17 := GetWindows((Arg8 and 247));
  if (byte(Arg2[0])>Arg9) then
    delete(Arg2, (Arg9 + 1), 255);
  Idx4 := byte(Arg2[0]);
  DrawWinPick;
  Val19 := 1;
  LastKeyIndex := 0;
  repeat
    if ((PhonFlag2Value=0) and (Val19<>0)) then
    begin
      Val19 := 0;
      Val17 := Arg8;
      DrawWinPick;
    end;
    MoveCursor((Arg5 + Idx4), Arg6);
    while (not GetMouseDrv3) do
      RunTaskEnv2;
    if (KeyReady<>0) then
      LastKeyIndex := ReadKeyCode
    else
      LastKeyIndex := GetMouseDrv2;
    if (word(LastKeyIndex)=60928) then
      LastKeyIndex := 27;
    if (LastKeyIndex<>27) then
    begin
      case LastKeyWord of
        331:
        begin
          PhonFlag2Value := 0;
          if (Idx4>0) then
            dec(Idx4);
        end;
        333:
        begin
          PhonFlag2Value := 0;
          if (byte(Arg2[0])>Idx4) then
            inc(Idx4);
        end;
        372:
        begin
          PhonFlag2Value := 0;
          inc(Idx4);
          while ((byte(Arg2[Idx4])<>32) and (byte(Arg2[0])>Idx4)) do
            inc(Idx4);
          while ((byte(Arg2[Idx4])=32) and (byte(Arg2[0])>Idx4)) do
            inc(Idx4);
          dec(Idx4);
          if (Idx4<=0) then
            Idx4 := 0
          else
          begin
            if (byte(Arg2[0])<Idx4) then
              Idx4 := byte(Arg2[0]);
          end;
        end;
        371:
        begin
          PhonFlag2Value := 0;
          dec(Idx4);
          if (byte(Arg2[Idx4])=32) then
          begin
            while ((byte(Arg2[Idx4])=32) and (Idx4>0)) do
              dec(Idx4);
          end;
          while ((byte(Arg2[Idx4])<>32) and (Idx4>0)) do
            dec(Idx4);
          if (Idx4<=0) then
            Idx4 := 0
          else
          begin
            if (byte(Arg2[0])<Idx4) then
              Idx4 := byte(Arg2[0]);
          end;
        end;
        328:
        begin
          if ((DialFlag6Value<>0) and (RegFFlagValue=0)) then
          begin
            inc(Val18);
            if (Val18=17) then
              Val18 := 1;
            Arg2 := copy(PString(@DialBuf3Buffer[Temp9].f)^, 1, Arg9);
            PhonFlag2Value := 1;
            Val19 := 1;
            Val17 := GetWindows(Arg8);
            Idx4 := byte(Arg2[0]);
            DrawWinPick;
          end;
        end;
        336:
        begin
          if ((DialFlag6Value<>0) and (RegFFlagValue=0)) then
          begin
            dec(Val18);
            if (Temp9<=0) then
              Val18 := 16;
            Arg2 := copy(PString(@DialBuf3Buffer[Temp9].f)^, 1, Arg9);
            PhonFlag2Value := 1;
            Val19 := 1;
            Val17 := GetWindows(Arg8);
            Idx4 := byte(Arg2[0]);
            DrawWinPick;
          end;
        end;
        327:
        begin
          PhonFlag2Value := 0;
          Idx4 := 0;
        end;
        335:
        begin
          PhonFlag2Value := 0;
          Idx4 := byte(Arg2[0]);
        end;
        338:
        begin
          WinPFlag6Flag := (WinPFlag6Value=0);
          if (WinPFlag6Value<>0) then
            RunWindows5
          else
            RunWindows3;
        end;
        339:
        begin
          DrawWinPick2;
          delete(Arg2, (Idx4 + 1), 1);
          WriteAt(Arg5, Arg6, GetWinPick8(Arg2)+WinPFlagCh);
        end;
        8:
        begin
          PhonFlag2Value := 0;
          if (Idx4>0) then
          begin
            delete(Arg2, Idx4, 1);
            WriteAt(Arg5, Arg6, GetWinPick8(Arg2)+WinPFlagCh);
            dec(Idx4);
          end;
        end;
        286, 16..255:
        begin
          if ((LastKeyValue in Arg4) or (LastKeyIndex=286)) then
          begin
            DrawWinPick2;
            if (Arg9>Idx4) then
            begin
              if (byte(Arg2[0])<=Arg9) then
              begin
                if ((HelpFlagValue<>0) and (LastKeyIndex<>286)) then
                begin
                  if (byte(Arg2[0])=Idx4) then
                    Arg2 := Arg2+chr(UpperCode(LastKeyValue))
                  else
                  begin
                    if ((WinPFlag6Value<>0) and (byte(Arg2[0])<Arg9)) then
                      insert(chr(UpperCode(LastKeyValue)), Arg2, (Idx4 + 1))
                    else
                      byte(Arg2[(Idx4 + 1)]) := UpperCode(LastKeyValue);
                  end;
                end
                else
                begin
                  if (LastKeyIndex=286) then
                  begin
                    if (Idx4>0) then
                      Val20 := byte(Arg2[Idx4])
                    else
                      Val20 := 0;
                    if (ShowWindows((CentreColValue - 20), 2, SetuNum3Value, SetuFlag8Value, SetuFlag6Value,
  SetuFlag9Value, Val20, 0)=27) then
                      LastKeyWord := 65278
                    else
                    begin
                      if (Val20 in Arg4) then
                        LastKeyIndex := Val20
                      else
                        LastKeyWord := 65278;
                    end;
                  end;
                  if (word(LastKeyIndex)<>65278) then
                  begin
                    if (byte(Arg2[0])=Idx4) then
                      Arg2 := Arg2+LastKeyCh
                    else
                    begin
                      if (WinPFlag6Value<>0) then
                      begin
                        if (byte(Arg2[0])<Arg9) then
                          insert(LastKeyCh, Arg2, (Idx4 + 1))
                        else
                          dec(Idx4);
                      end
                      else
                        byte(Arg2[(Idx4 + 1)]) := LastKeyValue;
                    end;
                    LastKeyIndex := 0;
                  end;
                end;
                if (byte(Arg2[0])>Idx4) then
                  inc(Idx4);
                WriteAt(Arg5, Arg6, GetWinPick8(Arg2));
              end;
            end;
          end;
        end;
      end;
    end;
  until ((LastKeyIndex=27) or ((LastKeyIndex=13) or ((RegFFlagValue<>0) and ((LastKeyIndex=328) or ((LastKeyIndex=336) or
  ((LastKeyIndex=271) or ((LastKeyIndex=9) or (
  LastKeyIndex=315))))))));
  if (RegFFlagValue=0) then
  begin
    if (LastKeyIndex=27) then
      Arg2 := Temp8
    else
    begin
      if ((Arg2<>WinPBuf2Text) and (DialFlag6Value<>0)) then
        WinPickCopyText(Arg2);
    end;
  end;
  MainFlag18Value := Arg7;
  ProcessWindows3(Arg5, Arg6, 32, Arg9);
  WriteAt(Arg5, Arg6, GetWinPick8(Arg2));
  SetCursorPos(Val15, Val16);
  PhonFlag2Value := 1;
  RunWinPick4 := LastKeyIndex;
end;
{ Write the text in the active window. }
function DrawWinPick3(Arg7: byte; Arg8: byte; Arg9: byte; Arg10: byte; Arg: byte; Arg2: byte; var Arg4): integer;
var Temp12: TStr3;
  Temp13: string absolute Temp12;
  Idx5: integer;
  Val21: byte absolute Idx5;
  Num8: word absolute Idx5;
begin
  Temp12 := LongStr(byte(Arg4));
  DialFlag6Value := 0;
  LastKeyIndex := RunWinPick4(Arg7, Arg8, Arg9, Arg10, Arg, Temp12, ConfigCharsView);
  DialFlag6Value := 1;
  Idx5 := StrUtilParseNumber(Temp13);
  if (Arg2<Num8) then
    byte(Arg4) := Arg2
  else
    byte(Arg4) := Val21;
  WriteAt(Arg7, Arg8, PadRight(LongStr(byte(Arg4)), Arg));
  DrawWinPick3 := LastKeyIndex;
end;
{ Get win pick. }
function GetWinPick9(Arg9: byte; Arg10: byte; Arg: byte; Arg2: byte; var Arg4): integer;
var Temp14: TVariantFieldRec2;
  padL: array[1..2] of byte;
begin
  Temp14.Temp2 := char(Arg4);
  DialFlag6Value := 0;
  LastKeyIndex := RunWinPick4(Arg9, Arg10, Arg, Arg2, 1, Temp14.Temp2, AllCharsView);
  DialFlag6Value := 1;
  byte(Arg4) := Temp14.Val4;
  GetWinPick9 := LastKeyIndex;
end;
{ Write the text in the active window. }
function DrawWinPick4(Arg7: byte; Arg8: byte; Arg9: byte; Arg10: byte; Arg: byte; Arg2: integer; var Arg4): integer;
var Temp15: TStr5;
  Temp16: string absolute Temp15;
  ParamView: word absolute Arg2;
begin
  Temp15 := LongStr(word(Arg4));
  DialFlag6Value := 0;
  LastKeyIndex := RunWinPick4(Arg7, Arg8, Arg9, Arg10, Arg, Temp15, ConfigCharsView);
  DialFlag6Value := 1;
  integer(Arg4) := StrUtilParseNumber(Temp16);
  if (word(Arg4)>ParamView) then
    integer(Arg4) := Arg2;
  WriteAt(Arg7, Arg8, PadRight(LongStr(word(Arg4)), Arg));
  DrawWinPick4 := LastKeyIndex;
end;
{ Write the text in the active window. }
function DrawWinPick5(Arg7: byte; Arg8: byte; Arg9: byte; Arg10: byte; Arg: byte; Arg2: integer; var Arg4): integer;
var Temp15: TStr5;
  Temp16: string absolute Temp15;
  ParamView: word absolute Arg2;
begin
  Temp15 := LongStr(integer(Arg4));
  DialFlag6Value := 0;
  LastKeyIndex := RunWinPick4(Arg7, Arg8, Arg9, Arg10, Arg, Temp15, (ConfigCharsView+[45]));
  DialFlag6Value := 1;
  integer(Arg4) := StrUtilParseNumber(Temp16);
  if (longint(integer(Arg4))>ParamView) then
    integer(Arg4) := Arg2;
  WriteAt(Arg7, Arg8, PadRight(LongStr(integer(Arg4)), Arg));
  DrawWinPick5 := LastKeyIndex;
end;
{ Write the text in the active window. }
function DrawWinPick6(Arg6: byte; Arg7: byte; Arg8: byte; Arg9: byte; Arg10: byte; Arg2: longint; var Arg4): integer;
var Temp17: TStr15;
  Temp18: string absolute Temp17;
begin
  Temp17 := LongStr(longint(Arg4));
  DialFlag6Value := 0;
  LastKeyIndex := RunWinPick4(Arg6, Arg7, Arg8, Arg9, Arg10, Temp17, ConfigCharsView);
  DialFlag6Value := 1;
  longint(Arg4) := StrUtilParseNumber(Temp18);
  if (longint(Arg4)>Arg2) then
    longint(Arg4) := Arg2;
  WriteAt(Arg6, Arg7, PadRight(LongStr(longint(Arg4)), Arg10));
  DrawWinPick6 := LastKeyIndex;
end;
{ Write the text in the active window. }
function DrawWinPick7(Arg6: byte; Arg7: byte; Arg8: byte; Arg9: byte; Arg10: byte; Arg2: longint; var Arg4): integer;
var Temp17: TStr15;
  Temp18: string absolute Temp17;
  Val22: byte absolute Temp17;
  Total: longint;
  Val23: byte;
  ParamView: word absolute Arg2;
  ParamView2: TDataView absolute Arg2;
begin
  Total := 1;
  for Val23 := 1 to UserNumValue do
    Total := (Total * 10);
  Arg2 := (Arg2 * Total);
  if ((Arg2<0) or (Arg2>9999999)) then
  begin
    ParamView := 38527;
    ParamView2.Idx := 152;
  end;
  if (longint(Arg4)>9999999) then
    longint(Arg4) := 9999999;
  if (longint(Arg4)=0) then
  begin
    Temp17 := '0';
    if (UserNumValue<>0) then
    begin
      Temp17 := Temp18+StrUFlagText;
      for Val23 := 1 to UserNumValue do
        Temp17 := Temp18+'0';
    end;
  end
  else
  begin
    if (UserNumValue=0) then
      Temp17 := LongStr(longint(Arg4))
    else
    begin
      if (longint(Arg4)<Total) then
        Temp17 := ZeroPad(longint(Arg4), UserNumValue)
      else
        Temp17 := LongStr(longint(Arg4));
      insert(StrUFlagText, Temp17, ((Val22 - UserNumValue) + 1));
    end;
  end;
  DialFlag6Value := 0;
  LastKeyIndex := RunWinPick4(Arg6, Arg7, Arg8, Arg9, Arg10, Temp17, (ConfigCharsView+[WinPFlag9Value]));
  DialFlag6Value := 1;
  if (pos(WinPFlag9Ch, Temp18)<>0) then
  begin
    longint(Arg4) := (StrUtilParseNumber(copy(Temp18, 1, (pos(WinPFlag9Ch, Temp18) - 1))) * Total);
    Temp17 := copy(Temp18, (pos(WinPFlag9Ch, Temp18) + 1), UserNumValue);
    if (Val22=UserNumValue) then
      inc(longint(Arg4), StrUtilParseNumber(Temp18))
    else
    begin
      if (Val22=(UserNumValue - 1)) then
        inc(longint(Arg4), (StrUtilParseNumber(Temp18) * 10))
      else
      begin
        if (Val22=(UserNumValue - 2)) then
          inc(longint(Arg4), (StrUtilParseNumber(Temp18) * 100))
        else
        begin
          if (Val22=(UserNumValue - 3)) then
            inc(longint(Arg4), (StrUtilParseNumber(Temp18) * 1000));
        end;
      end;
    end;
  end
  else
    longint(Arg4) := (StrUtilParseNumber(Temp18) * Total);
  if (longint(Arg4)>Arg2) then
    longint(Arg4) := Arg2;
  if (longint(Arg4)<0) then
    longint(Arg4) := 0;
  WriteAt(Arg6, Arg7, StrUtilCopyData(TrimRight(StrUtilDeleteText4(longint(Arg4))), Arg10));
  DrawWinPick7 := LastKeyIndex;
end;
{ Scan win pick. }
procedure ScanWinPick;
var Val6: byte;
begin
  while (KeyReady<>0) do
    Val6 := ReadKeyChar;
  LastKeyIndex := 0;
end;
{ Get win pick. }
function GetWinPick10(Arg4: integer): word;
var Num9: word absolute Arg4;
begin
  GetWinPick10 := Num9;
  if ((Num9>=97) and (Num9<=122)) then
    GetWinPick10 := (Num9 - 32);
end;
{ Select the help file and topic for the current menu. }
procedure SetHelpTopic(HelpFile: string; Topic: string);
begin
  HelpLineView := HelpFile;
  HelpTopicView := Topic;
  WindowWorkValue := 0;
  HelpNum2Index := 1;
  HelpNumIndex := 1;
end;
{ Allow for the current screen height. }
function PickItem(Arg7: byte; Arg8: byte; var Arg10; Arg: byte; Arg2: byte; Arg3: byte; Arg4: byte): integer;
label Branch;
var Val8: byte;
  Val9: byte;
  Val24: byte;
  Val25: byte;
  Val26: byte;
  Val21: byte;
  Buf8: array[1..132] of byte;
  Num10: word;
  Val27: byte absolute Num10;
  Idx6: integer absolute Num10;
  Val28: byte;
  Val29: byte;
  Val30: byte;
  Val31: byte;
  Val32: byte;
  Buf9: array[1..32759] of byte absolute Buf8;
begin
  Val31 := CursorCol;
  Val32 := CursorRow;
  LastKeyIndex := 0;
  RunMouseDrv2;
  if (WinPFlag7Value=0) then
    WinPFlag7Value := ScreenRowsValue;
  if (byte(Arg10)>Arg8) then
    byte(Arg10) := Arg8
  else
  begin
    if (byte(Arg10)<=1) then
      byte(Arg10) := 1;
  end;
  Val8 := MainFlag18Value;
  if ((Arg4<>1) and (Arg4<>2)) then
    fillchar(ModeBufValue, 2025, 0);
  Val26 := 0;
  Val25 := byte(Arg10);
  if (Arg3=0) then
  begin
    if (WinPFlag8Buffer[MainFlag6Value].f=0) then
      Val24 := ((ModeFlag2Buffer[MainFlag6Value].f - ModeFlagBuffer[MainFlag6Value].f) - 1)
    else
      Val24 := ((ModeFlag2Buffer[MainFlag6Value].f - ModeFlagBuffer[MainFlag6Value].f) - 2);
  end
  else
    Val24 := Arg3;
  RunWindows4;
Branch:
  repeat
    if ((ConfFlag8Buffer[Val25]=0) and ((Val25<Arg8) and (Val25<25))) then
    begin
      inc(Val25);
      goto Branch;
    end;
    if (Val26<>Val25) then
    begin
      for Val21 := Arg2 to Val24 do
      begin
        Buf9[Val21] := ReadCellAttr(Val21, ((Val25 + Arg7) - 1));
        PutCellAttr(Val21, ((Val25 + Arg7) - 1), Arg);
      end;
      Val21 := Arg2;
      while ((ReadCellChar(Val21, ((Val25 + Arg7) - 1))=32) and (Val21<Val24)) do
        inc(Val21);
      Val29 := Val21;
    end;
    if ((Arg4=1) and ((LastKeyIndex<>10) and (Val25<=25))) then
    begin
      UINum16Value := 0;
      MainFlag18Value := 7;
      WriteAt(PhonFlag5Value, WinPFlag7Value, PadRight(PString(@HelpBuf3Buffer2[Val25].f)^, PhonFlag4Value));
      UINum16Value := 1;
    end;
    if (LastKeyIndex=10) then
      LastKeyIndex := 0;
    if (Val29<>0) then
      MoveCursor(Val29, ((Val25 + Arg7) - 1))
    else
    begin
      if (UIFlag9Value<>0) then
      begin
        if (Arg4=1) then
          asm
    mov ah,2
    mov dl,byte ptr PhonFlag5Value
    dec dl
    mov dh,byte ptr WinPFlag7Value
    dec dh
    mov bh,0
    int 16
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
    end;
    if (InfoFlagValue<>0) then
      RunMouseDrv;
    while ((not GetMouseDrv3) and (HelpLongView(Val31, Val32)=0)) do
    begin
      WinPLong2View;
      RunTaskEnv2;
    end;
    if (KeyReady<>0) then
      LastKeyIndex := ReadKeyCode
    else
    begin
      if GetMouseDrv then
        LastKeyIndex := GetMouseDrv2;
    end;
    if (word(LastKeyIndex)=60928) then
      LastKeyIndex := 27;
    RunMouseDrv2;
    Val26 := Val25;
    Num10 := GetWinPick10(LastKeyIndex);
    if (ConfFlag2Value<>0) then
    begin
      for Val21 := 1 to 35 do
      begin
        if (word(ConfNumBuffer[Val21])=GetWinPick10(LastKeyIndex)) then
          LastKeyIndex := 4095;
      end;
    end;
    if ((LastKeyIndex<>27) and ((LastKeyIndex<>301) and ((LastKeyIndex<>4095) and (word(LastKeyIndex)<>65535)))) then
    begin
      case LastKeyIndex of
        10:
          Val29 := 0;
        315:
        begin
          Val9 := Val24;
          Val30 := Arg4;
          WindowWorkValue := 0;
          while (((Val24 - Arg2) + 2)>41) do
            dec(Val24);
          for Val21 := Arg2 to Val24 do
            WindowWorkView := WindowWorkText+chr(ReadCellChar(Val21, ((Val26 + Arg7) - 1)));
          WindowWorkView := UpperString(TrimRight(TrimLeft(WindowWorkText)))+'^';
          HelpBuf4View;
          Val24 := Val9;
          WindowWorkValue := 0;
          Arg4 := Val30;
        end;
        328, 271:
        begin
          if (Val25>1) then
            dec(Val25)
          else
            Val25 := Arg8;
          if (Val25<=25) then
          begin
            while ((ConfFlag8Buffer[Val25]=0) and (Val25>1)) do
              dec(Val25);
            if ((Val25=1) and (ConfFlag8Buffer[Val25]=0)) then
              Val25 := Arg8;
            while ((ConfFlag8Buffer[Val25]=0) and (Val25>1)) do
              dec(Val25);
          end;
        end;
        336, 9:
        begin
          if (Val25<Arg8) then
            inc(Val25)
          else
            Val25 := 1;
          if (Val25<=25) then
          begin
            while ((ConfFlag8Buffer[Val25]=0) and (Val25<Arg8)) do
              inc(Val25);
            if ((Val25=Arg8) and (ConfFlag8Buffer[Val25]=0)) then
              Val25 := 1;
            while ((ConfFlag8Buffer[Val25]=0) and (Val25<Arg8)) do
              inc(Val25);
          end;
        end;
        327, 329:
        begin
          Val25 := 1;
          if (Val25<=25) then
          begin
            while ((ConfFlag8Buffer[Val25]=0) and (Val25<Arg8)) do
              inc(Val25);
          end;
        end;
        335, 337:
        begin
          Val25 := Arg8;
          if (Val25<=25) then
          begin
            while ((ConfFlag8Buffer[Val25]=0) and (Val25>1)) do
              dec(Val25);
          end;
        end;
      else
        Val28 := 0;
        Val21 := 1;
        while ((Val21<=Arg8) and (Val28=0)) do
        begin
          if ((word(LastKeyIndex)=61184) and (((((Val21 + UtilNum6Value) + Arg7) - 1)=FileFlag8Value) and ((
  ConfFlagValue<>0) or (ConfFlag8Buffer[Val21]<>0)))) then
            Val28 := Val21
          else
          begin
            if ((ConfFlag19Buffer[Val21]=UpperCode(LastKeyValue)) and ((ConfFlag19Buffer[Val21]<>0) and (((
  ConfFlagValue<>0) or (ConfFlag8Buffer[Val21]<>0)) and (
  LastKeyWord<256)))) then
              Val28 := Val21;
          end;
          inc(Val21);
        end;
        if (Val28<>0) then
        begin
          if ((Arg4=1) and ((Val25<>Val28) and (Val25<=25))) then
          begin
            UINum16Value := 0;
            MainFlag18Value := 7;
            WindowsCopyText(PhonFlag5Value, WinPFlag7Value, PadRight(PString(@HelpBuf3Buffer2[Val28].f)^,
  PhonFlag4Value));
            UINum16Value := 1;
          end;
          Val25 := Val28;
          if (Val26<>Val25) then
          begin
            for Num10 := Arg2 to Val24 do
            begin
              PutCellAttr(Val27, ((Val26 + Arg7) - 1), Buf9[Idx6]);
              Buf9[Idx6] := ReadCellAttr(Val27, ((Val25 + Arg7) - 1));
              PutCellAttr(Val27, ((Val25 + Arg7) - 1), Arg);
            end;
          end;
          Val26 := Val25;
          LastKeyIndex := 13;
        end;
      end;
    end;
    if ((Val26<>Val25) and ((LastKeyIndex<>4095) and (word(LastKeyIndex)<>65535))) then
    begin
      for Val21 := Arg2 to Val24 do
        PutCellAttr(Val21, ((Val26 + Arg7) - 1), Buf9[Val21]);
    end;
  until ((LastKeyIndex=13) or ((LastKeyIndex=27) or ((LastKeyIndex=4095) or ((word(LastKeyIndex)=65535) or (LastKeyIndex=
  301)))));
  for Val21 := Arg2 to Val24 do
    PutCellAttr(Val21, ((Val25 + Arg7) - 1), Buf9[Val21]);
  byte(Arg10) := Val25;
  if ((LastKeyIndex=27) or (LastKeyIndex=301)) then
    PickItem := 27
  else
  begin
    if ((LastKeyIndex=13) or (LastKeyIndex=32)) then
      PickItem := 13
    else
    begin
      if (LastKeyIndex=4095) then
      begin
        for Val21 := 1 to 35 do
        begin
          if (ConfNumBuffer[Val21]=Idx6) then
            PickItem := ConfNumBuffer[Val21];
        end;
      end
      else
      begin
        if (word(LastKeyIndex)=65535) then
          PickItem := (-1);
      end;
    end;
  end;
  if (Arg4<>2) then
  begin
    ConfFlagValue := 1;
    for Val21 := 1 to 25 do
    begin
      ConfFlag8Buffer[Val21] := 1;
      ConfFlag19Buffer[Val21] := 255;
    end;
    ConfFlag2Value := 0;
    fillchar(ConfNum2Value, 70, 0);
    PhonFlag4Value := 80;
    PhonFlag5Value := 1;
    WinPFlag7Value := 0;
  end;
  HelpBuf4Ptr := @RunWinPick2;
  MoveCursor(Val31, Val32);
  LastKeyIndex := 0;
  MainFlag18Value := Val8;
  RunMouseDrv2;
end;
begin
  WinPLongPtr := @RunWinPick2;
  WinPLong2Ptr := @RunWinPick2;
  StarLong4Ptr := @RunWinPick;
  HelpLongPtr := @GetWinPick;
  HelpBuf4Ptr := @RunWinPick2;
  fillchar(WinPBuf2Value, 2128, 0);
  for WinPNumValue := 1 to 25 do
  begin
    ConfFlag8Buffer[WinPNumValue] := 1;
    ConfFlag19Buffer[WinPNumValue] := 255;
  end;
  fillchar(ModeBufValue, 2025, 0);
  fillchar(ConfNum2Value, 70, 0);
end.
