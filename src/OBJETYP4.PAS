{ Object methods. }
{$G+,A+}
unit ObjeTyp4;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti24, DosUti26, DosUti28, DosUti27, MousAsse, StriMess, OpCrt;
type TObjeTyp4Object=object F: array[1..10] of Byte;
  constructor InitObjeTyp4(Arg: Word);
  destructor DoneObjeTyp4;
end; PObjeTyp4Object=^TObjeTyp4Object;
type
  TFields = record x: array[1..4] of Byte; v: Word end;
  PFields = ^TFields;
  TFields2 = record x: array[1..6] of Byte; v: Pointer end;
  PFields2 = ^TFields2;
  TItems = array[0..16249] of Pointer;
  PFields3 = ^TItems;
  PByte = ^Byte;
  TFields3 = record x: array[1..93] of Byte; v: Byte end;
  PFields4 = ^TFields3;
  TFields4 = record x: array[1..6] of Byte; v: Word end;
  PFields5 = ^TFields4;
  TItems2 = array[0..16249] of Longint;
  PFields6 = ^TItems2;
  PString = ^String;
  TFields5 = record x: array[1..1] of Byte; v: Byte end;
var
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  MousArea8View: Shortint absolute MousArea8;
  WritArea47Value: Byte absolute WritArea47;
  WritArea15Ptr: Pointer absolute WritArea15;
  WritArea17Value: Byte absolute WritArea17;
  DownArea7Text: String absolute DownArea7;
  ObjeArea9View: TByteArray43 absolute ObjeArea9;
  DosStatus: Word absolute DosError;                              { DOS result code }
  ObjeArea10Text: String absolute ObjeArea10;
  ColoArea12Flag: Boolean absolute ColoArea12;
function FindNextObjeTyp4(Arg2: Word; var Arg3): String;
function GetObjeTyp4(Arg2: Word; var Arg3): String;
procedure UpdateObjeTyp4(Arg4: Word; Arg2: String; var Arg3);
procedure ObjeTyp4UpdateObjeTyp4(Arg2: Word; var Arg3);
implementation

{$F+}
constructor TObjeTyp4Object.InitObjeTyp4(Arg: Word);
var
  Num: Word;
begin
  PFields(@Self)^.v := Arg;
  GetMem(PFields2(@Self)^.v, (Arg + 1) shl 2);                        { Allocate the work area. }
  for Num := 0 to Arg do
  begin
    PFields3(PFields2(@Self)^.v)^[Num] := nil;
  end;
end;

{$F+}
destructor TObjeTyp4Object.DoneObjeTyp4;
var
  Num: Word;
begin
  for Num := 0 to PFields(@Self)^.v do
  begin
    ObjeTyp4UpdateObjeTyp4(Num, PByte(@Self)^);
  end;
  FreeMem(PFields2(@Self)^.v, (PFields(@Self)^.v + 1) shl 2);         { Return the work area to the heap. }
end;

{$F+}
function FindNextObjeTyp4(Arg2: Word; var Arg3): String;
var
  Value: Byte;
  Temp: TByteArray3;
  Num2: Word;
  Num3: Word;
  Num4: Word;
  Num5: Word absolute Temp;
begin
  if Arg2 = 60100 then
  begin
    FindNextObjeTyp4 := StriMessGetStriMess2(ScreenRows);             { Allow for the current screen height. }
  end
  else if Arg2 = 60101 then
  begin
    FindNextObjeTyp4 := StriMessGetStriMess2(ScreenCols);
  end
  else if Arg2 = 60102 then
  begin
    FindNextObjeTyp4 := StriMessGetStriMess2(CursorCol);
  end
  else if Arg2 = 60103 then
  begin
    FindNextObjeTyp4 := StriMessGetStriMess2(OpCrtGetOpCrt10);
  end
  else if Arg2 = 60104 then
  begin
    FindNextObjeTyp4 := StriMessGetStriMess2(CostArea99);
  end
  else if (Arg2 = 60105) or (Arg2 = 60106) then
  begin
    FindNextObjeTyp4 := '0';
    if GetMousAsse <> 0 then
    begin
      LastKey := MousAsseGetMousAsse;                                 { Check the keyboard input. }
      if (Arg2 = 60105) and (LastKey = 60928) then
      begin
        FindNextObjeTyp4 := '1';
      end
      else if (Arg2 = 60106) and (LastKey = 61184) then
      begin
        FindNextObjeTyp4 := '1';
      end;
    end;
  end
  else if Arg2 = 60107 then
  begin
    FindNextObjeTyp4 := StriMessGetStriMess2(Lo(MousAsseGetMousAsse3));
  end
  else if Arg2 = 60108 then
  begin
    FindNextObjeTyp4 := StriMessGetStriMess2(Lo(MousAsseGetMousAsse4));
  end
  else if Arg2 = 60110 then
  begin
    FindNextObjeTyp4 := StriMessGetStriMess2(MousArea8View);
  end
  else if Arg2 = 60200 then
  begin
    FindNextObjeTyp4 := StriMessGetStriMess2(Shortint(KeyReady));
  end
  else if Arg2 = 60201 then
  begin
    FindNextObjeTyp4 := StriMessGetStriMess2(LastKey);                { Check the keyboard input. }
  end
  else if Arg2 = 60202 then
  begin
    FindNextObjeTyp4 := StriMessGetStriMess2(GetDosUti27);
  end
  else if Arg2 = 60203 then
  begin
    FindNextObjeTyp4 := StriMessGetStriMess2(Shortint(DosUti26GetDosUti266));
  end
  else
  begin
    if Arg2 = 60204 then
    begin
      FindNextObjeTyp4 := StriMessGetStriMess2(Shortint(DosUti26GetDosUti262));
      Exit;
    end;
    if Arg2 = 60205 then
    begin
      FindNextObjeTyp4 := StriMessGetStriMess2(Shortint(DosUti26GetDosUti263));
      Exit;
    end;
    if Arg2 = 60500 then
    begin
      FindNextObjeTyp4 := StriMessGetStriMess2(Shortint(DosUti24GetDosUti249(WritArea15)));
      Exit;
    end;
    if Arg2 = 60501 then
    begin
      FindNextObjeTyp4 := StriMessGetStriMess2(WritArea47Value);
      Exit;
    end;
    if Arg2 = 60502 then
    begin
      FindNextObjeTyp4 := StriMessGetStriMess2(ModeArea8);
      Exit;
    end;
    if Arg2 = 60503 then
    begin
      FindNextObjeTyp4 := StriMessGetStriMess2(ModeArea9);
      Exit;
    end;
    if Arg2 = 60504 then
    begin
      FindNextObjeTyp4 := StriMessGetStriMess2(ModeArea10);
      Exit;
    end;
    if Arg2 = 60505 then
    begin
      FindNextObjeTyp4 := Chr(ModeArea11);
      Exit;
    end;
    if Arg2 = 60506 then
    begin
      FindNextObjeTyp4 := StriMessGetStriMess2(PortResult);
      Exit;
    end;
    if Arg2 = 60507 then
    begin
      FindNextObjeTyp4 := StriMessGetStriMess2(WritArea46);
      Exit;
    end;
    if Arg2 = 60508 then
    begin
      FindNextObjeTyp4 := '0';
      if WritArea15<>0 then
      begin
        if (PFields4(WritArea15Ptr)^.v <> 0) and (PFields5(WritArea15Ptr)^.v > 0) then
        begin
          FindNextObjeTyp4 := StriMessGetStriMess2(PFields5(WritArea15Ptr)^.v);
        end
        else if (PFields4(WritArea15Ptr)^.v = 0) and (ClosArea157(WritArea15) <> 0) then
        begin
          FindNextObjeTyp4 := '1';
        end;
      end;
      Exit;
    end;
    if Arg2 = 60509 then
    begin
      ClosArea156(WritArea15, Value);
      Move(WritArea17Value, WritArea16, 254);                         { Copy the data to the destination. }
      WritArea18 := Value;
      FindNextObjeTyp4 := Chr(Value);
      Exit;
    end;
    if Arg2 = 60510 then
    begin
      FindNextObjeTyp4 := DownArea7Text;
      Exit;
    end;
    if Arg2 = 60600 then
    begin
      FindNextObjeTyp4 := StriMessGetStriMess2(DosError);             { Check the DOS return code. }
      Exit;
    end;
    if Arg2 = 60700 then
    begin
      FindNext(SearchRec(ObjeArea9View));
      if DosStatus = 0 then
      begin
        FindNextObjeTyp4 := ObjeArea10Text;
      end
      else
      begin
        FindNextObjeTyp4 := '';
      end;
      Exit;
    end;
    if Arg2 = 60800 then
    begin
      FindNextObjeTyp4 := ReadDateDosUti28;
      Exit;
    end;
    if Arg2 = 60801 then
    begin
      GetDate(Num5, Num2, Num3, Num4);                                { Read the system date. }
      FindNextObjeTyp4 := StriMessGetStriMess3(Num5, 4)+' '+StriMessGetStriMess3(Num2, 2)+' '+StriMessGetStriMess3(Num3,
  2)+' '+StriMessGetStriMess3(Num4, 2);
      Exit;
    end;
    if Arg2 = 60802 then
    begin
      FindNextObjeTyp4 := DosUti28ReadTimeDosUti283;
      Exit;
    end;
    if Arg2 = 61300 then
    begin
      FindNextObjeTyp4 := StriMessGetStriMess2(MemAvail);             { Check available heap space. }
      Exit;
    end;
    FindNextObjeTyp4 := '';
  end;
end;

{$F+}
function GetObjeTyp4(Arg2: Word; var Arg3): String;
begin
  if Arg2 >= 59999 then
  begin
    GetObjeTyp4 := FindNextObjeTyp4(Arg2, Byte(Arg3));
  end
  else if (PFields6(TFields2(Arg3).v)^[Arg2]=0) or (Arg2 > TFields(Arg3).v) then
  begin
    GetObjeTyp4 := #0#0#0#0#0'###VAREMPTY###';
  end
  else if PString(PFields3(TFields2(Arg3).v)^[Arg2])^=#0#0#0#0#0'###VAREMPTY###' then
  begin
    GetObjeTyp4 := '';
  end
  else
  begin
    GetObjeTyp4 := PString(PFields3(TFields2(Arg3).v)^[Arg2])^;
  end;
end;

{$F+}
procedure UpdateObjeTyp4(Arg4: Word; Arg2: String; var Arg3);
var
  Value2: Byte absolute Arg2;
  Temp2: TFields5 absolute Arg2;
begin
  if Arg4 < 59999 then
  begin
    ObjeTyp4UpdateObjeTyp4(Arg4, Byte(Arg3));
    if Value2 = 0 then
    begin
      Arg2 := #0#0#0#0#0'###VAREMPTY###';
    end;
    GetMem(PFields3(TFields2(Arg3).v)^[Arg4], Value2 + 1);            { Allocate the work area. }
    PString(PFields3(TFields2(Arg3).v)^[Arg4])^ := Arg2;
  end
  else if Arg4 = 60104 then
  begin
    CostArea99 := Word(StriMessGetStriMess5(Arg2));
  end
  else if Arg4 = 60109 then
  begin
    ColoArea12Flag := Temp2.v = 49;
  end
  else if Arg4 = 60201 then
  begin
    LastKey := Word(StriMessGetStriMess5(Arg2));                      { Check the keyboard input. }
  end
  else if Arg4 = 60506 then
  begin
    PortResult := Word(StriMessGetStriMess5(Arg2));
  end
  else if Arg4 = 60510 then
  begin
    DownArea7Text := Arg2;
  end
  else if Arg4 = 60600 then
  begin
    DosStatus := Word(StriMessGetStriMess5(Arg2));                    { Check the DOS return code. }
  end;
end;

{$F+}
procedure ObjeTyp4UpdateObjeTyp4(Arg2: Word; var Arg3);
begin
  if PFields6(TFields2(Arg3).v)^[Arg2]<>0 then
  begin
    FreeMem(PFields3(TFields2(Arg3).v)^[Arg2], PByte(PFields3(TFields2(Arg3).v)^[Arg2])^ + 1);
    PFields3(TFields2(Arg3).v)^[Arg2] := nil;
  end;
end;

end.
