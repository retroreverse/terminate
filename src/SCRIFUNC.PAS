{ Script function names. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ScriFunc;
interface
uses Imports;
type
  TObjectView = object
    Fields: record case byte of  { fields }
      255: (x: array[0..9] of byte);  { raw bytes of TObjectView }
      0: (DataCount: longint);  { data count }
      1: (DataView: TFields);  { data view }
      2: (DataView2: TFields2);  { data view2 }
    end;
    constructor InitScriFunc;
  end;
  TObjectView2 = object
    Fields: record case byte of  { fields }
      255: (x: array[0..9] of byte);  { raw bytes of TObjectView2 }
      0: (DataPtr: pointer);  { data ptr }
    end;
    destructor UpdateScriFunc2;
  end;
function ScriFuncGetCarrier(Arg: TStr30; var Arg2): word;
procedure UpdateScriFunc(Arg: TStr30; var Arg2);
function GetScriFunc(Arg: TStr30; var Arg2): word;
function ScriFuncGetScriFunc(var Arg2): word;
implementation

{ Initialize the TObjectView instance. }
constructor TObjectView.InitScriFunc;

begin
  Fields.DataCount := 0;
  Fields.DataView.f := 0;
  Fields.DataView2.f := 0;
end;


{ Run cleanup for the TObjectView2 instance. }
destructor TObjectView2.UpdateScriFunc2;
var
  Addr: pointer;  { PFields3 result }

begin
  while Fields.DataPtr<>nil do begin
    Addr := PFields3(Fields.DataPtr)^.f;
    freemem(Fields.DataPtr, 35);                                      { Return the work area to the heap. }
    Fields.DataPtr := Addr;
  end;
end;


{ Dispatch on ArgView.f. }
function ScriFuncGetCarrier(Arg: TStr30; var Arg2): word;
var
  ArgView: TFields4 absolute Arg;

begin
  ScriFuncGetCarrier := 0;
  case ArgView.f of
    65: begin
      if Arg='ALTPRESSED' then begin
        ScriFuncGetCarrier := 60204;
      end else if Arg='ATTR' then begin
        ScriFuncGetCarrier := 60104;
      end;
    end;
    67: begin
      if Arg='CARRIER' then begin
        ScriFuncGetCarrier := 60500;
      end else if Arg='CHARSWAITING' then begin
        ScriFuncGetCarrier := 60508;
      end else if Arg='CTRLPRESSED' then begin
        ScriFuncGetCarrier := 60205;
      end;
    end;
    68: begin
      if Arg='DEVICERESULT' then begin
        ScriFuncGetCarrier := 60506;
      end;
    end;
    70: begin
      if Arg='FINDNEXT' then begin
        ScriFuncGetCarrier := 60700;
      end else if Arg='FINDNEXTSIZE' then begin
        ScriFuncGetCarrier := 60701;
      end else if Arg='FINDNEXTATTR' then begin
        ScriFuncGetCarrier := 60702;
      end else if Arg='FINDNEXTTIME' then begin
        ScriFuncGetCarrier := 60703;
      end else if Arg='FREEMEM' then begin
        ScriFuncGetCarrier := 61300;
      end;
    end;
    71: begin
      if Arg='GETBAUD' then begin
        ScriFuncGetCarrier := 60502;
      end else if Arg='GETCHAR' then begin
        ScriFuncGetCarrier := 60509;
      end else if Arg='GETDATA' then begin
        ScriFuncGetCarrier := 60503;
      end else if Arg='GETDATE' then begin
        ScriFuncGetCarrier := 60800;
      end else if Arg='GETDATERAW' then begin
        ScriFuncGetCarrier := 60801;
      end else if Arg='GETINTERFACE' then begin
        ScriFuncGetCarrier := 60507;
      end else if Arg='GETKEY' then begin
        ScriFuncGetCarrier := 60202;
      end else if Arg='GETPARITY' then begin
        ScriFuncGetCarrier := 60505;
      end else if Arg='GETPORT' then begin
        ScriFuncGetCarrier := 60501;
      end else if Arg='GETSTOP' then begin
        ScriFuncGetCarrier := 60504;
      end else if Arg='GETTIME' then begin
        ScriFuncGetCarrier := 60802;
      end else if Arg='GETUSERNAME' then begin
        ScriFuncGetCarrier := 61200;
      end else if Arg='GETUSERPASSWORD' then begin
        ScriFuncGetCarrier := 61201;
      end;
    end;
    73: begin
      if Arg='INWINDOW' then begin
        ScriFuncGetCarrier := 60109;
      end else if Arg='IORESULT' then begin
        ScriFuncGetCarrier := 60600;
      end;
    end;
    75: begin
      if Arg='KEY' then begin
        ScriFuncGetCarrier := 60201;
      end else if Arg='KEYPRESSED' then begin
        ScriFuncGetCarrier := 60200;
      end;
    end;
    76: begin
      if Arg='LASTINCOMING' then begin
        ScriFuncGetCarrier := 60510;
      end;
    end;
    77: begin
      if Arg='MOUSEDETECTED' then begin
        ScriFuncGetCarrier := 60110;
      end else if Arg='MOUSELEFT' then begin
        ScriFuncGetCarrier := 60106;
      end else if Arg='MOUSERIGHT' then begin
        ScriFuncGetCarrier := 60105;
      end else if Arg='MOUSEX' then begin
        ScriFuncGetCarrier := 60107;
      end else if Arg='MOUSEY' then begin
        ScriFuncGetCarrier := 60108;
      end;
    end;
    83: begin
      if Arg='SCRCOL' then begin
        ScriFuncGetCarrier := 60101;
      end else if Arg='SCRLEN' then begin
        ScriFuncGetCarrier := 60100;
      end else if Arg='SHIFTPRESSED' then begin
        ScriFuncGetCarrier := 60203;
      end else if Arg='STACKFREE' then begin
        ScriFuncGetCarrier := 61301;
      end;
    end;
    87: begin
      if Arg='WHEREX' then begin
        ScriFuncGetCarrier := 60102;
      end else if Arg='WHEREY' then begin
        ScriFuncGetCarrier := 60103;
      end;
    end;
  else
    ScriFuncGetCarrier := 0;
  end;
end;


{ Allocate storage for Num. }
procedure UpdateScriFunc(Arg: TStr30; var Arg2);
var
  Num: pointer;

begin
  if ScriFuncGetCarrier(Arg, pointer(Arg2))=0 then begin
    getmem(Num, 35);                                                  { Allocate the work area. }
    if pointer(Arg2)=nil then begin
      pointer(Arg2) := Num;
      TFields5(Arg2).f := Num;
    end;
    PFields3(TFields5(Arg2).f)^.f := Num;
    TFields5(Arg2).f := Num;
    PFields6(Num)^.f := 0;
    PStr30(Num)^ := Arg;
    inc(TFields2(Arg2).f);
  end;
end;


{ Update Addr2. }
function GetScriFunc(Arg: TStr30; var Arg2): word;
var
  Num: word;
  Addr2: pointer;  { PFields3 result }

begin
  Num := ScriFuncGetCarrier(Arg, pointer(Arg2));
  if Num<>0 then begin
    GetScriFunc := Num;
  end else if pointer(Arg2)<>nil then begin
    Num := 1;
    Addr2 := pointer(Arg2);
    while (PString(Addr2)^<>Arg) and (PFields3(Addr2)^.f<>nil) do begin
      Addr2 := PFields3(Addr2)^.f;
      inc(Num);
    end;
    if Arg=PString(Addr2)^ then begin
      GetScriFunc := Num;
    end else begin
      GetScriFunc := 0;
    end;
  end else begin
    GetScriFunc := 0;
  end;
end;


{ Return TFields2(Arg2).f. }
function ScriFuncGetScriFunc(var Arg2): word;

begin
  ScriFuncGetScriFunc := TFields2(Arg2).f;
end;

end.
