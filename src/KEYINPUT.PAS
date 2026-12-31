{ Keyboard input and idle processing. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit KeyInput;
interface
uses TTypes;
function ReadKeyCode: word;
implementation
uses Dos, Overlay, TermCnst, TermVars, WinPick, TaskEnv, OpCrt;
var
  KeyIFlagWord: word absolute KeyIFlag;
  WinPAddrView: TCallBack15 absolute WinPAddr;
  UIAddrView: TCallBack15 absolute UIAddr;
  StarAddrView: TCallBack15 absolute StarAddr;
{ Read a normal or extended key. }
function ReadKeyCode: word;
var
  Buf194: array[1..2] of byte;
  Num6: word absolute Buf194;
  Buf195: array[1..18] of byte;
  Val: byte;
  Val2: byte absolute Val;
  Val3: byte;
  Val4: byte absolute Val3;
  Temp: TByteArray20 absolute Val3;
begin
  if DialFlag3<>0 then begin
    Val2 := 0;
    intr(22, Registers(Temp));
    if Val4=0 then begin
      Num6 := Val2 * 256;
    end else begin
      Num6 := Val4;
    end;
  end else begin
    repeat
      WinPAddrView;
      if ioresult=0 then begin
      end;
      while KeyReady=0 do begin
        UIAddrView;
        RunTaskEnv2;
      end;
      if ExtendedKeyboard<>0 then begin
        Val2 := 16;
        intr(22, Registers(Temp));
        KeyIFlagWord := (Val2 * 256) + Val4;
      end else begin
        KeyIFlagWord := ReadKeyWord;
      end;
      if (KeyIFlag=0) or (KeyIFlag=224) then begin
        Num6 := KeyIFlag2 + 256;
      end else begin
        Num6 := KeyIFlag;
      end;
      if (KeysFlag3<>0) and (KeyIFlag=224) then begin
        KeyIFlagWord := KeyIFlagWord and 65280;
      end;
      if (Num6=293) and (KeysFlag5<>0) then begin
        RunWinPick3;
        Num6 := 56832;
      end else begin
        if (Num6=27) and (GetWinPick4<>0) then begin
          StarAddrView;
          Num6 := 0;
        end;
      end;
    until Num6<>56832;
  end;
  if StarFlag3<>0 then begin
    StartTone(500);
    WaitMillis(8);
    StopTone;
  end;
  ReadKeyCode := Num6;
end;
end.
