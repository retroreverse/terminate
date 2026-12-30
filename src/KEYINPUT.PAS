{ Keyboard input and idle processing. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit KeyInput;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function ReadKeyCode: integer;
implementation
uses TaskEnv, WinPick, OpCrt;
type
  NQ=procedure;
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  TVariantFieldRec=record case word of 0: (Temp: TByteArray20);
    1: (Val: byte);
    2: (Buf2: array[1..20] of byte);
    3: (Filler: array[1..1] of byte; Val2: byte) end;
  PDataView=^TDataView;
var
  WinPLongView: NQ absolute WinPLong;
  WinPLong2View: NQ absolute WinPLong2;
  StarLong4View: NQ absolute StarLong4;
  KeysFlag3Value: byte absolute KeysFlag3;
  KeysFlag4Value: byte absolute KeysFlag4;
  KeyIFlagValue: byte absolute KeyIFlag;
  KeyIFlag2Value: byte absolute KeyIFlag2;
  StarFlag2Value: byte absolute StarFlag2;
  KeysFlag5Value: byte absolute KeysFlag5;
  KeyIFlagIndex: integer absolute KeyIFlag;
  KeyIFlagWord: word absolute KeyIFlag;
{$F+}
{ Read a normal or extended key. }
function ReadKeyCode: integer;
var Idx: integer;
  Num7: word absolute Idx;
  Temp2: TVariantFieldRec;
begin
  if (KeysFlag5Value<>0) then
  begin
    Temp2.Val2 := 0;
    intr(22, Registers(Temp2.Temp));
    if (Temp2.Val=0) then
      Idx := (Temp2.Val2 * 256)
    else
      Idx := Temp2.Val;
  end
  else
  begin
    repeat
      WinPLongView;
      while (KeyReady=0) do
      begin
        WinPLong2View;
        RunTaskEnv2;
      end;
      if ExtendedKeyboard then
      begin
        Temp2.Val2 := 16;
        intr(22, Registers(Temp2.Temp));
        KeyIFlagIndex := ((Temp2.Val2 * 256) + Temp2.Val);
      end
      else
        KeyIFlagIndex := ReadKeyWord;
      if ((KeyIFlagValue=0) or (KeyIFlagValue=224)) then
        Idx := (KeyIFlag2Value + 256)
      else
        Idx := KeyIFlagValue;
      if ((KeysFlag3Value<>0) and (KeyIFlagValue=224)) then
        KeyIFlagWord := (word(KeyIFlagIndex) and 65280);
      if ((Idx=293) and (KeysFlag4Value<>0)) then
      begin
        RunWinPick3;
        Num7 := 56832;
      end
      else
      begin
        if ((Idx=27) and GetWinPick4) then
        begin
          StarLong4View;
          Idx := 0;
        end;
      end;
    until (word(Idx)<>56832);
  end;
  if (StarFlag2Value<>0) then
  begin
    StartTone(500);
    WaitMillis(8);
    StopTone;
  end;
  ReadKeyCode := Idx;
end;
end.
