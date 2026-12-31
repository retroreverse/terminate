{ LZH. }
{$G+,A+}
unit LzhRese2;
interface
uses TTypes, TermVars, Dos, TermCnst;
type TLzhRese2Object=object F: array[1..10] of Byte;
  constructor InitLzhRese2;
  destructor DoneLzhRese2;
end; PLzhRese2Object=^TLzhRese2Object;
type
  PPointer = ^Pointer;
  TFields = record x: array[1..4] of Byte; v: Pointer end;
  PFields = ^TFields;
  TFields2 = record x: array[1..8] of Byte; v: Word end;
  PFields2 = ^TFields2;
  PLongint = ^Longint;
  TFields3 = record x: array[1..31] of Byte; v: Longint end;
  PFields3 = ^TFields3;
  TFields4 = record x: array[1..4] of Byte; v: Longint end;
  TFields5 = record x: array[1..31] of Byte; v: Pointer end;
  PFields4 = ^TFields5;
  PFields5 = ^TStr30;
  PString = ^String;
function LzhRese2GetCarrier(Arg: TStr30; var Arg2): Word;
procedure UpdateLzhRese2(Arg: TStr30; var Arg2);
function GetLzhRese2(Arg: TStr30; var Arg2): Word;
function LzhRese2GetLzhRese2(var Arg2): Word;
implementation

{$F+}
constructor TLzhRese2Object.InitLzhRese2;
begin
  PPointer(@Self)^ := nil;
  PFields(@Self)^.v := nil;
  PFields2(@Self)^.v := 0;
end;

{$F+}
destructor TLzhRese2Object.DoneLzhRese2;
var
  Total: Longint;
begin
  while PLongint(@Self)^<>0 do
  begin
    Total := PFields3(PPointer(@Self)^)^.v;
    FreeMem(PPointer(@Self)^, 35);                                    { Return the work area to the heap. }
    PLongint(@Self)^ := Total;
  end;
end;

{$F+}
function LzhRese2GetCarrier(Arg: TStr30; var Arg2): Word;
begin
  if Arg='SCRLEN' then
  begin
    LzhRese2GetCarrier := 60100;
  end
  else if Arg='SCRCOL' then
  begin
    LzhRese2GetCarrier := 60101;
  end
  else if Arg='WHEREX' then
  begin
    LzhRese2GetCarrier := 60102;
  end
  else if Arg='WHEREY' then
  begin
    LzhRese2GetCarrier := 60103;
  end
  else if Arg='ATTR' then
  begin
    LzhRese2GetCarrier := 60104;
  end
  else if Arg='MOUSERIGHT' then
  begin
    LzhRese2GetCarrier := 60105;
  end
  else if Arg='MOUSELEFT' then
  begin
    LzhRese2GetCarrier := 60106;
  end
  else if Arg='MOUSEX' then
  begin
    LzhRese2GetCarrier := 60107;
  end
  else if Arg='MOUSEY' then
  begin
    LzhRese2GetCarrier := 60108;
  end
  else if Arg='INWINDOW' then
  begin
    LzhRese2GetCarrier := 60109;
  end
  else if Arg='MOUSEDETECTED' then
  begin
    LzhRese2GetCarrier := 60110;
  end
  else if Arg='KEYPRESSED' then
  begin
    LzhRese2GetCarrier := 60200;
  end
  else if Arg='KEY' then
  begin
    LzhRese2GetCarrier := 60201;
  end
  else
  begin
    if Arg='GETKEY' then
    begin
      LzhRese2GetCarrier := 60202;
      Exit;
    end;
    if Arg='SHIFTPRESSED' then
    begin
      LzhRese2GetCarrier := 60203;
      Exit;
    end;
    if Arg='ALTPRESSED' then
    begin
      LzhRese2GetCarrier := 60204;
      Exit;
    end;
    if Arg='CTRLPRESSED' then
    begin
      LzhRese2GetCarrier := 60205;
      Exit;
    end;
    if Arg='CARRIER' then
    begin
      LzhRese2GetCarrier := 60500;
      Exit;
    end;
    if Arg='GETPORT' then
    begin
      LzhRese2GetCarrier := 60501;
      Exit;
    end;
    if Arg='GETBAUD' then
    begin
      LzhRese2GetCarrier := 60502;
      Exit;
    end;
    if Arg='GETDATA' then
    begin
      LzhRese2GetCarrier := 60503;
      Exit;
    end;
    if Arg='GETSTOP' then
    begin
      LzhRese2GetCarrier := 60504;
      Exit;
    end;
    if Arg='GETPARITY' then
    begin
      LzhRese2GetCarrier := 60505;
      Exit;
    end;
    if Arg='DEVICERESULT' then
    begin
      LzhRese2GetCarrier := 60506;
      Exit;
    end;
    if Arg='GETINTERFACE' then
    begin
      LzhRese2GetCarrier := 60507;
      Exit;
    end;
    if Arg='CHARSWAITING' then
    begin
      LzhRese2GetCarrier := 60508;
      Exit;
    end;
    if Arg='GETCHAR' then
    begin
      LzhRese2GetCarrier := 60509;
      Exit;
    end;
    if Arg='LASTINCOMING' then
    begin
      LzhRese2GetCarrier := 60510;
      Exit;
    end;
    if Arg='IORESULT' then                                            { Check the file operation. }
    begin
      LzhRese2GetCarrier := 60600;
      Exit;
    end;
    if Arg='FINDNEXT' then
    begin
      LzhRese2GetCarrier := 60700;
      Exit;
    end;
    if Arg='GETDATE' then
    begin
      LzhRese2GetCarrier := 60800;
      Exit;
    end;
    if Arg='GETDATERAW' then
    begin
      LzhRese2GetCarrier := 60801;
      Exit;
    end;
    if Arg='GETTIME' then
    begin
      LzhRese2GetCarrier := 60802;
      Exit;
    end;
    if Arg='FREEMEM' then
    begin
      LzhRese2GetCarrier := 61300;
      Exit;
    end;
    LzhRese2GetCarrier := 0;
  end;
end;

{$F+}
procedure UpdateLzhRese2(Arg: TStr30; var Arg2);
var
  Dispatch8: Longint;
  Addr: Pointer absolute Dispatch8;
begin
  if LzhRese2GetCarrier(Arg, Byte(Arg2)) = 0 then
  begin
    GetMem(Addr, 35);                                                 { Allocate the work area. }
    if Longint(Arg2)=0 then
    begin
      Longint(Arg2) := Dispatch8;
      TFields4(Arg2).v := Dispatch8;
    end;
    PFields3(TFields(Arg2).v)^.v := Dispatch8;
    TFields4(Arg2).v := Dispatch8;
    PFields4(Addr)^.v := nil;
    PFields5(Addr)^ := Arg;
    Inc(TFields2(Arg2).v);
  end;
end;

{$F+}
function GetLzhRese2(Arg: TStr30; var Arg2): Word;
var
  Dispatch8: Word;
  Dispatch9: Pointer;
  Total2: Longint absolute Dispatch9;
begin
  Dispatch8 := LzhRese2GetCarrier(Arg, Byte(Arg2));
  if Dispatch8 <> 0 then
  begin
    GetLzhRese2 := Dispatch8;
  end
  else if Longint(Arg2)<>0 then
  begin
    Dispatch8 := 1;
    Total2 := Longint(Arg2);
    while (PString(Dispatch9)^<>Arg) and (PFields3(Dispatch9)^.v<>0) do
    begin
      Total2 := PFields3(Dispatch9)^.v;
      Inc(Dispatch8);
    end;
    if Arg=PString(Dispatch9)^ then
    begin
      GetLzhRese2 := Dispatch8;
    end
    else
    begin
      GetLzhRese2 := 0;
    end;
  end
  else
  begin
    GetLzhRese2 := 0;
  end;
end;

{$F+}
function LzhRese2GetLzhRese2(var Arg2): Word;
begin
  LzhRese2GetLzhRese2 := TFields2(Arg2).v;
end;

end.
