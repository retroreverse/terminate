{ Device/dial information. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit DeviDial;
interface
uses Imports;
function GetDeviDial(Arg: char): TStr10;
procedure DeviDialUpdateConnect;
procedure UpdateDeviDial(Arg: shortint);
function DeviDialGetError(Arg: byte): string;
implementation

{ Dispatch on Arg. }
function GetDeviDial(Arg: char): TStr10;
var
  Temp: TByteArray1;  { temp }
  Temp2: TStr6;  { temp2 }

begin
  if Arg in [#0..#31, #255] then begin
    case Arg of
      #0: begin
        Temp2 := 'NUL';
      end;
      #1: begin
        Temp2 := 'SOH';
      end;
      #2: begin
        Temp2 := 'STX';
      end;
      #3: begin
        Temp2 := 'ETX';
      end;
      #4: begin
        Temp2 := 'EOT';
      end;
      #5: begin
        Temp2 := 'ENQ';
      end;
      #6: begin
        Temp2 := 'ACK';
      end;
      #7: begin
        Temp2 := 'BEL';
      end;
      #8: begin
        Temp2 := 'BS';
      end;
      #9: begin
        Temp2 := 'HT';
      end;
      #10: begin
        Temp2 := 'LF';
      end;
      #11: begin
        Temp2 := 'VT';
      end;
      #12: begin
        Temp2 := 'FF';
      end;
      #13: begin
        Temp2 := 'CR';
      end;
      #14: begin
        Temp2 := 'SO';
      end;
      #15: begin
        Temp2 := 'SI';
      end;
      #16: begin
        Temp2 := 'DLE';
      end;
      #17: begin
        Temp2 := 'DC1';
      end;
      #18: begin
        Temp2 := 'DC2';
      end;
      #19: begin
        Temp2 := 'DC3';
      end;
      #20: begin
        Temp2 := 'DC4';
      end;
      #21: begin
        Temp2 := 'NAK';
      end;
      #22: begin
        Temp2 := 'SYN';
      end;
      #23: begin
        Temp2 := 'ETB';
      end;
      #24: begin
        Temp2 := 'CAN';
      end;
      #25: begin
        Temp2 := 'EN';
      end;
      #26: begin
        Temp2 := 'SUB';
      end;
      #27: begin
        Temp2 := 'ESC';
      end;
      #28: begin
        Temp2 := 'FS';
      end;
      #29: begin
        Temp2 := 'GS';
      end;
      #30: begin
        Temp2 := 'RS';
      end;
      #31: begin
        Temp2 := 'US';
      end;
      #255: begin
        Temp2 := '0xFF';
      end;
    end;
    GetDeviDial := '['+Temp2+']';
  end else begin
    GetDeviDial := Arg;
  end;
end;


{ Update SessArea12, HostArea9, FidoArea23 and call SetWinPick2. }
procedure DeviDialUpdateConnect;

begin
  if SetuArea55<>0 then begin
    SetWinPick2(1);
  end;
  SessArea12 := SessArea18;
  HostArea9 := 0;
  FidoArea23 := SetuArea36;
  ExtPArea31 := SetuArea38;
  ScrArea9 := 1;
  EngArea20 := 1;
  if FileArea20>=0 then begin
    if FileArea20=0 then begin
      RunTermEng3('Manual   : '+PFields(FidoArea32View[FileArea20])^.f+', '+PFields2(FidoArea32View[FileArea20])^.f);
    end else begin
      RunTermEng3('Phonebook: '+PFields(FidoArea32View[FileArea20])^.f+', '+PFields2(FidoArea32View[FileArea20])^.f);
    end;
    RunTermEng3('Connect speed : '+NumberField(DialArea21, 6));
    RunTermEng3('Connect string: '+DialArea6);
  end else begin
    RunTermEng3('Got carrier manually');
    StartClock(1);                                                    { Mark the start of the interval. }
  end;
end;


{ Call Intr. }
procedure UpdateDeviDial(Arg: shortint);
var
  Temp3: TByteArray12;  { temp3 }
  Num: word;
  Num2: word;
  Num3: word;
  Num4: word;

begin
  if (ProtArea44=0) or ((DgroArea302=0) or (ProtArea3<6)) then begin
    exit;
  end;
  Num4 := 36870;
  Num3 := Arg;
  Num2 := 0;
  Num := ord(ModeArea5)-1;
  Intr(20, Num4);                                                     { Call the Serial BIOS. }
end;


{ Return PadRight(Temp4, 20). }
function DeviDialGetError(Arg: byte): string;
var
  Temp: TByteArray1;  { temp }
  Temp4: TStr20;  { argument to PadRight }

begin
  case Arg of
    255: begin
      Temp4 := 'Current device';
    end;
    0: begin
      Temp4 := 'Default device';
    end;
    1..10: begin
      Temp4 := CnstAreaView[Arg].a;
    end;
  else
    Temp4 := 'Device error';
  end;
  DeviDialGetError := PadRight(Temp4, 20);
end;

end.
