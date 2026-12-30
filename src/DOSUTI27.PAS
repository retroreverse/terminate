{ DOS utilities. }
{$G+,A+}
unit DosUti27;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti26, TimeSlic, OpCrt;
type
  TFields = record x: array[1..1] of Byte; v: Byte end;
var
  ScrArea29View: TCallBack25 absolute ScrArea29;
  DosUArea21Word: Word absolute DosUArea21;
  DosUArea35View: TCallBack26 absolute DosUArea35;
function GetDosUti27: Word;
implementation

{$F+}
function GetDosUti27: Word;
var
  Num: Word;
  Dispatch5: TByteArray20;
  Temp: TFields absolute Dispatch5;
  Value: Byte absolute Dispatch5;
begin
  if WritArea9 <> 0 then
  begin
    Temp.v := 0;
    Intr(22, Registers(Dispatch5));                                   { Call the Keyboard BIOS. }
    if Value = 0 then
    begin
      Num := Temp.v shl 8;
    end
    else
    begin
      Num := Value;
    end;
  end
  else
  begin
    repeat
      DosUArea34;
      if IOResult = 0 then                                            { Check the file operation. }
      begin
      end;
      while KeyReady = 0 do
      begin
        ScrArea29View;
        TimeSlicUpdateTimeSlic;
      end;
      if ExtendedKeyboard <> 0 then
      begin
        Temp.v := 16;
        Intr(22, Registers(Dispatch5));                               { Call the Keyboard BIOS. }
        DosUArea21Word := Temp.v shl 8 + Value;
      end
      else
      begin
        DosUArea21Word := OpCrtGetOpCrt8;
      end;
      if (DosUArea21 = 0) or (DosUArea21 = 224) then
      begin
        Num := DosUArea22 + 256;
      end
      else
      begin
        Num := DosUArea21;
      end;
      if (DownArea2 <> 0) and (DosUArea21 = 224) then
      begin
        DosUArea21Word := DosUArea21Word and 65280;
      end;
      if (Num = 293) and (ClosArea62 <> 0) then
      begin
        DosUti26UpdateDosUti268;
        Num := 56832;
      end
      else if (Num = 27) and (DosUti26GetDosUti266 <> 0) then
      begin
        DosUArea35View;
        Num := 0;
      end;
    until Num <> 56832;
  end;
  if DosUArea23 <> 0 then
  begin
    StartTone(500);
    WaitMillis(8);
    StopTone;
  end;
  GetDosUti27 := Num;
end;

end.
