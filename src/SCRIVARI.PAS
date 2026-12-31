{ Script variable list object. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ScriVari;
interface
uses Imports;
type
  TObjectView = object
    Fields: record case byte of  { fields }
      255: (x: array[0..11] of byte);  { raw bytes of TObjectView }
      0: (DataView: TFields);  { data view }
      1: (DataView2: TFields2);  { data view2 }
    end;
    constructor InitScriVari(Arg8: word);
  end;
  TObjectView2 = object
    Fields: record case byte of  { fields }
      255: (x: array[0..11] of byte);  { raw bytes of TObjectView2 }
      0: (DataView: TFields);  { data view }
      1: (DataValue: byte);  { data value }
      2: (DataView3: TFields3);  { data view3 }
    end;
    destructor UpdateScriVari2;
  end;
function GetScriVari(Arg6: word; var Arg3): string;
function ScriVariGetScriVari(Arg6: word; var Arg3): string;
procedure UpdateScriVari(Arg5: word; Arg6: string; var Arg3);
procedure ScriVariUpdateScriVari(Arg6: word; var Arg3);
implementation

{ Initialize the TObjectView instance. }
constructor TObjectView.InitScriVari(Arg8: word);
var
  Temp: word;

begin
  Fields.DataView.f := Arg8;
  getmem(Fields.DataView2.f, (Arg8+1)*4);                             { Allocate the work area. }
  for Temp := 0 to Arg8+1 do begin
    PItems(Fields.DataView2.f)^[Temp] := 0;
  end;
end;


{ Run cleanup for the TObjectView2 instance. }
destructor TObjectView2.UpdateScriVari2;
var
  Temp: word;  { argument to ScriVariUpdateScriVari }

begin
  for Temp := 0 to Fields.DataView.f do begin
    ScriVariUpdateScriVari(Temp, Fields.DataValue);
  end;
  freemem(pointer(Fields.DataView3.f), (Fields.DataView.f+1)*4);      { Return the work area to the heap. }
end;


{ Dispatch on Arg6 and call CompArea4, move. }
function GetScriVari(Arg6: word; var Arg3): string;
var
  Letter: char;  { argument to CompArea4 }
  Temp: TByteArray1;  { temp }
  Num: word;
  Num2: word;
  Num3: word;
  Num4: word;
  Value: byte;

begin
  case Arg6 of
    60100: begin
      GetScriVari := LongStr(word(ord(ScreenRows)));                  { Allow for the current screen height. }
    end;
    60101: begin
      GetScriVari := LongStr(word(ord(ScreenCols)));
    end;
    60102: begin
      GetScriVari := LongStr(word(ord(UpdateOpCrt6)));
    end;
    60103: begin
      GetScriVari := LongStr(word(UpdateOpCrt7));
    end;
    60104: begin
      GetScriVari := LongStr(word(ord(UserArea76)));
    end;
    60105, 60106: begin
      GetScriVari := '0';
      if GetMouseDrv then begin
        LastKey := GetMouseDrv2;                                      { Check the keyboard input. }
        if (Arg6=60105) and (LastKey=60928) then begin
          GetScriVari := '1';
        end else if (Arg6=60106) and (LastKey=61184) then begin
          GetScriVari := '1';
        end;
      end;
    end;
    60107: begin
      GetScriVari := LongStr(word(ord(GetMouseDrv5)));
    end;
    60108: begin
      GetScriVari := LongStr(word(GetMouseDrv6));
    end;
    60110: begin
      GetScriVari := LongStr(MousArea6);
    end;
    60200: begin
      GetScriVari := LongStr(shortint(UpdateOpCrt));
    end;
    60201: begin
      GetScriVari := LongStr(LastKey);                                { Check the keyboard input. }
    end;
    60202: begin
      GetScriVari := LongStr(ScreSaveGetScreSave);
    end;
    60203: begin
      GetScriVari := LongStr(shortint(GetWinPick4));
    end;
    60204: begin
      GetScriVari := LongStr(shortint(GetWinPick2));
    end;
    60205: begin
      GetScriVari := LongStr(shortint(WinPickGetWinPick19));
    end;
    60500: begin
      if EngArea24=#5 then begin
        if CompArea5(EngArea8)<>0 then begin
        end;
      end;
      GetScriVari := LongStr(shortint(GetApCom3(longint(EngArea8))));
    end;
    60501: begin
      GetScriVari := LongStr(word(ord(ModeArea5)));
    end;
    60502: begin
      GetScriVari := LongStr(ModeArea6);
    end;
    60503: begin
      GetScriVari := LongStr(word(ModeArea7));
    end;
    60504: begin
      GetScriVari := LongStr(word(ord(ModeArea8)));
    end;
    60505: begin
      GetScriVari := ModeArea9;
    end;
    60506: begin
      GetScriVari := LongStr(PortResult);
    end;
    60507: begin
      GetScriVari := LongStr(word(ord(EngArea24)));
    end;
    60508: begin
      GetScriVari := '0';
      if EngArea8<>nil then begin
        if (PFields4(EngArea8)^.f<>0) and (PFields(EngArea8)^.f>0) then begin
          GetScriVari := LongStr(PFields(EngArea8)^.f);
        end else if (PFields4(EngArea8)^.f=0) and (CompArea5(EngArea8)<>0) then begin
          GetScriVari := '1';
        end;
      end;
    end;
    60509: begin
      CompArea4(EngArea8, Letter);
      move(FaxBlankLine, DgroArea288, 254);                            { Copy the data to the destination. }
      DgroArea290 := Letter;
      GetScriVari := Letter;
    end;
    60510: begin
      GetScriVari := HostLine;
    end;
    60600: begin
      GetScriVari := LongStr(DosStatus);
    end;
    60700: begin
      FindNext(FaxCArea15);                                           { Continue the directory search. }
      if DosStatus=0 then begin
        GetScriVari := FaxCArea16;
      end else begin
        GetScriVari := '';
      end;
    end;
    60701: begin
      GetScriVari := LongStr(ScriArea5);
    end;
    60702: begin
      GetScriVari := LongStr(word(ScriArea3));
    end;
    60703: begin
      GetScriVari := LongStr(ScriArea4);
    end;
    60800: begin
      GetScriVari := MenuFmtGetMenuFmt6;
    end;
    60801: begin
      GetDate(Num, Num2, Num3, Num4);                                 { Read the system date. }
      GetScriVari := ZeroPad(Num, 4)+' '+ZeroPad(Num2, 2)+' '+ZeroPad(Num3, 2)+' '+ZeroPad(Num4, 2);
    end;
    60802: begin
      Value := FidoArea14;
      FidoArea14 := 1;
      GetScriVari := copy(MenuFmtReadTime3, 1, 8);
      FidoArea14 := Value;
    end;
    61200: begin
      GetScriVari := CnstArea32View[ord(IemsArea13)].a;
    end;
    61201: begin
      if FileArea20<>(-1) then begin
        GetScriVari := PFields6(FidoArea32View[FileArea20])^.f;
      end else begin
        GetScriVari := CnstArea72View[ord(IemsArea13)].a;
      end;
    end;
    61300: begin
      GetScriVari := LongStr(memavail);                               { Check available heap space. }
    end;
    61301: begin
      GetScriVari := LongStr(sptr);
    end;
  else
    GetScriVari := '';
  end;
end;


{ Call TFields8 and compute the return value. }
function ScriVariGetScriVari(Arg6: word; var Arg3): string;

begin
  TFields8(Arg3).f := Arg6;
  if Arg6>=59999 then begin
    ScriVariGetScriVari := GetScriVari(Arg6, byte(Arg3));
  end else if (PItems2(TFields2(Arg3).f)^[Arg6]=nil) or (Arg6>TFields(Arg3).f) then begin
    ScriVariGetScriVari := #0#0#0#0#0'###VAREMPTY###';
  end else if PString(PItems2(TFields2(Arg3).f)^[Arg6])^=#0#0#0#0#0'###VAREMPTY###' then begin
    ScriVariGetScriVari := '';
  end else begin
    ScriVariGetScriVari := PString(PItems2(TFields2(Arg3).f)^[Arg6])^;
  end;
end;


{ Dispatch on Arg5 and call ScriVariUpdateScriVari, getmem. }
procedure UpdateScriVari(Arg5: word; Arg6: string; var Arg3);
var
  ArgView: byte absolute Arg6;
  ArgView2: TFields9 absolute Arg6;

begin
  if Arg5<59999 then begin
    ScriVariUpdateScriVari(Arg5, byte(Arg3));
    if ArgView=0 then begin
      Arg6 := #0#0#0#0#0'###VAREMPTY###';
    end;
    getmem(PItems2(TFields2(Arg3).f)^[Arg5], ArgView+1);              { Allocate the work area. }
    PString(PItems2(TFields2(Arg3).f)^[Arg5])^ := Arg6;
  end else begin
    case Arg5 of
      60104: begin
        UserArea76 := char(LeadingNumber(Arg6));
      end;
      60109: begin
        WinPArea18 := ArgView2.f=49;
      end;
      60201: begin
        LastKey := LeadingNumber(Arg6);                               { Check the keyboard input. }
      end;
      60506: begin
        PortResult := LeadingNumber(Arg6);
      end;
      60510: begin
        HostLine := Arg6;
      end;
      60600: begin
        DosStatus := LeadingNumber(Arg6);
      end;
      60600: begin
        DosStatus := LeadingNumber(Arg6);                             { Check the DOS return code. }
      end;
    end;
  end;
end;


{ Call PItems2 and freemem. }
procedure ScriVariUpdateScriVari(Arg6: word; var Arg3);

begin
  if PItems2(TFields2(Arg3).f)^[Arg6]<>nil then begin
    { Return the work area to the heap. }
    freemem(PItems2(TFields2(Arg3).f)^[Arg6], PByte(PItems2(TFields2(Arg3).f)^[Arg6])^+1);
    PItems2(TFields2(Arg3).f)^[Arg6] := nil;
  end;
end;

end.
