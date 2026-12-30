{ Connection strings. }
{$G+,A+}
unit ConnStri;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti28, WritRese, StriMess;
type
  TFields = record x: array[1..2] of Byte; v: String end;
  TItems = array[0..16249] of Pointer;
  PFields = ^TFields;
  TFields2 = record x: array[1..33] of Byte; v: String end;
  PFields2 = ^TFields2;
  TFields3 = record x: array[1..2] of Byte; v: Word end;
  TFields4 = record x: array[1..4] of Byte; v: Word end;
  TFields5 = record x: array[1..6] of Byte; v: Word end;
  TItems2 = array[0..1159] of TStr55;
var
  WritArea33Value: Byte absolute WritArea33;
  SendAreaIndex: Integer absolute SendArea;
  PbSeArea401Value: Byte absolute PbSeArea401;
  BusySpinnerValue: Byte absolute BusySpinner;
  WritArea47Value: Byte absolute WritArea47;
  PbFiArea8View: TItems absolute PbFiArea8;
  ModeArea46View: TItems2 absolute ModeArea46;
function GetConnStri(Arg: Byte): TStr10;
procedure ConnStriUpdateConnect;
procedure UpdateConnStri(Arg: Byte);
function GetError(Arg: Byte): String;
implementation

{$F+}
function GetConnStri(Arg: Byte): TStr10;
var
  Temp: TStr7;
  Temp2: TStr6 absolute Temp;
begin
  if Arg in [0..31, 255] then
  begin
    case Arg of
      0:
        begin
          Temp2 := 'NUL';
        end;
      1:
        begin
          Temp2 := 'SOH';
        end;
      2:
        begin
          Temp2 := 'STX';
        end;
      3:
        begin
          Temp2 := 'ETX';
        end;
      4:
        begin
          Temp2 := 'EOT';
        end;
      5:
        begin
          Temp2 := 'ENQ';
        end;
      6:
        begin
          Temp2 := 'ACK';
        end;
      7:
        begin
          Temp2 := 'BEL';
        end;
      8:
        begin
          Temp2 := 'BS';
        end;
      9:
        begin
          Temp2 := 'HT';
        end;
      10:
        begin
          Temp2 := 'LF';
        end;
      11:
        begin
          Temp2 := 'VT';
        end;
      12:
        begin
          Temp2 := 'FF';
        end;
      13:
        begin
          Temp2 := 'CR';
        end;
      14:
        begin
          Temp2 := 'SO';
        end;
      15:
        begin
          Temp2 := 'SI';
        end;
      16:
        begin
          Temp2 := 'DLE';
        end;
      17:
        begin
          Temp2 := 'DC1';
        end;
      18:
        begin
          Temp2 := 'DC2';
        end;
      19:
        begin
          Temp2 := 'DC3';
        end;
      20:
        begin
          Temp2 := 'DC4';
        end;
      21:
        begin
          Temp2 := 'NAK';
        end;
      22:
        begin
          Temp2 := 'SYN';
        end;
      23:
        begin
          Temp2 := 'ETB';
        end;
      24:
        begin
          Temp2 := 'CAN';
        end;
      25:
        begin
          Temp2 := 'EN';
        end;
      26:
        begin
          Temp2 := 'SUB';
        end;
      27:
        begin
          Temp2 := 'ESC';
        end;
      28:
        begin
          Temp2 := 'FS';
        end;
      29:
        begin
          Temp2 := 'GS';
        end;
      30:
        begin
          Temp2 := 'RS';
        end;
      31:
        begin
          Temp2 := 'US';
        end;
      255:
        begin
          Temp2 := '0xFF';
        end;
    end;
    GetConnStri := '['+Temp+']';
  end
  else
  begin
    GetConnStri := Chr(Arg);
  end;
end;

{$F+}
procedure ConnStriUpdateConnect;
begin
  DownArea25 := DownArea49;
  SessArea := 0;
  DownArea30 := SetuArea31;
  DownArea31 := SetuArea33;
  DownArea16 := 1;
  WritArea33Value := 1;
  if SendAreaIndex >= 0 then
  begin
    if SendArea = 0 then
    begin
      WritReseUpdateWritRese('Manual   : '+PFields(PbFiArea8View[SendArea])^.v+', '+PFields2(
PbFiArea8View[SendArea])^.v);
    end
    else
    begin
      WritReseUpdateWritRese('Phonebook: '+PFields(PbFiArea8View[SendArea])^.v+', '+PFields2(
PbFiArea8View[SendArea])^.v);
    end;
    WritReseUpdateWritRese('Connect speed : '+StriMessGetStriMess(ConnArea17, 6));
    WritReseUpdateWritRese('Connect string: '+ConnArea2);
  end
  else
  begin
    WritReseUpdateWritRese('Got carrier manually');
    DosUti28ReadTimeDosUti28(1);
  end;
end;

{$F+}
procedure UpdateConnStri(Arg: Byte);
var
  Dispatch4: TByteArray20;
  Num: Word absolute Dispatch4;
  Temp3: TFields3 absolute Dispatch4;
  Temp4: TFields4 absolute Dispatch4;
  Temp5: TFields5 absolute Dispatch4;
  Temp6: Shortint absolute Arg;
begin
  if (PbSeArea401Value = 0) or (DownArea19 = 0) or (BusySpinnerValue < 6) then
  begin
    Exit;
  end;
  Num := 36870;
  Temp3.v := Temp6;
  Temp4.v := 0;
  Temp5.v := WritArea47Value - 1;
  Intr(20, Registers(Dispatch4));                                     { Call the Serial BIOS. }
end;

{$F+}
function GetError(Arg: Byte): String;
var
  Temp7: TStr21;
  Temp8: TStr20 absolute Temp7;
begin
  case Arg of
    255:
      begin
        Temp8 := 'Current device';
      end;
    0:
      begin
        Temp8 := 'Default device';
      end;
    1..10:
      begin
        Temp8 := ModeArea46View[Arg];
      end;
  else
    Temp8 := 'Device error';
  end;
  GetError := StriMessClearStriMess(Temp7, 20);
end;

end.
