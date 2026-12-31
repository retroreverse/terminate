{ DOS utilities. }
{$G-,A+}
unit DosUti25;
interface
uses TTypes, TermVars, Dos, TermCnst, TimeSlic;
type
  PLongint = ^Longint;
var
  EmulArea71Ptr: Pointer absolute EmulArea71;
  EmulArea72Ptr: Pointer absolute EmulArea72;
  EmulArea73Ptr: Pointer absolute EmulArea73;
  WritArea83Ptr: Pointer absolute WritArea83;
  EmulArea74Ptr: Pointer absolute EmulArea74;
  DosUArea32Value: Byte absolute DosUArea32;
procedure UpdateDosUti25(Arg: String);
procedure DosUti25UpdateDosUti25(Arg2: Word; Arg3: Word; Arg4: Word; Arg: Word);
procedure DosUti25UpdateDosUti252(Arg4: Word; Arg: Word);
procedure DosUti25UpdateDosUti253(Arg5: Word; Arg6: Word; Arg7: Word; Arg2: Word; Arg3: Word; Arg4: Word; Arg: Word);
procedure DosUti25UpdateDosUti254(Arg6: Word; Arg7: Word; Arg2: Word; Arg3: Word; Arg4: Word; Arg: Word);
procedure DosUti25UpdateDosUti255(Arg6: Word; Arg7: Word; Arg2: Word; Arg3: Word; Arg4: Word; Arg: Word);
procedure DosUti25UpdateDosUti256(Arg7: Word; Arg2: Word; Arg3: Word; Arg4: Word; Arg: Word);
procedure DosUti25UpdateDosUti257(Arg: Word);
procedure DosUti25UpdateDosUti258(Arg: Word);
procedure DosUti25UpdateDosUti259;
function GetDosUti25(Arg: Word): Byte;
procedure DosUti25UpdateDosUti2511(Arg: Word);
procedure DosUti25UpdateDosUti2512;
procedure LinkDosUti25;
implementation
{$F-} procedure DosUti25UpdateDosUti2510; forward;

{$F+}
procedure UpdateDosUti25(Arg: String);
begin
end;

{$F+}
procedure DosUti25UpdateDosUti25(Arg2: Word; Arg3: Word; Arg4: Word; Arg: Word);
begin
end;

{$F+}
procedure DosUti25UpdateDosUti252(Arg4: Word; Arg: Word);
begin
end;

{$F+}
procedure DosUti25UpdateDosUti253(Arg5: Word; Arg6: Word; Arg7: Word; Arg2: Word; Arg3: Word; Arg4: Word; Arg: Word);
begin
end;

{$F+}
procedure DosUti25UpdateDosUti254(Arg6: Word; Arg7: Word; Arg2: Word; Arg3: Word; Arg4: Word; Arg: Word);
begin
end;

{$F+}
procedure DosUti25UpdateDosUti255(Arg6: Word; Arg7: Word; Arg2: Word; Arg3: Word; Arg4: Word; Arg: Word);
begin
end;

{$F+}
procedure DosUti25UpdateDosUti256(Arg7: Word; Arg2: Word; Arg3: Word; Arg4: Word; Arg: Word);
begin
end;

{$F+}
procedure DosUti25UpdateDosUti257(Arg: Word);
begin
end;

{$F+}
procedure DosUti25UpdateDosUti258(Arg: Word);
begin
end;

{$F+}
procedure DosUti25UpdateDosUti259;
begin
  MemW[64: 26] := MemW[64: 28];
end;

{$F+}
function GetDosUti25(Arg: Word): Byte;
var
  Temp: TByteArray1;
begin
  GetDosUti25 := 1;
end;

{$F-}
procedure DosUti25UpdateDosUti2510;
begin
  EmulArea71Ptr := @UpdateDosUti25;
  WritArea80 := @DosUti25UpdateDosUti25;
  EmulArea72Ptr := @DosUti25UpdateDosUti252;
  WritArea81 := @DosUti25UpdateDosUti253;
  EmulArea73Ptr := @DosUti25UpdateDosUti254;
  WritArea82 := @DosUti25UpdateDosUti255;
  WritArea83Ptr := @DosUti25UpdateDosUti256;
  WritArea84 := @DosUti25UpdateDosUti257;
  WritArea85 := @DosUti25UpdateDosUti258;
  DosUArea31 := @DosUti25UpdateDosUti259;
  EmulArea74Ptr := @GetDosUti25;
  asm
    mov ah,3
    int $10
    mov word ptr DosUArea32Value,cx
  end;
end;

{$F+}
procedure DosUti25UpdateDosUti2511(Arg: Word);
var
  Addr: Pointer;
  Total: Longint;
  Total2: Longint;
  Total3: Longint absolute Addr;
  Addr2: Pointer absolute Total;
begin
  Total3 := 4194412;
  Total2 := PLongint(Addr)^;
  Addr2 := nil;
  repeat
    if PLongint(Addr)^<Total2 then
    begin
      Total := 1573040 - (Total2 - PLongint(Addr)^);
    end
    else
    begin
      Total := PLongint(Addr)^ - Total2;
    end;
    TimeSlicUpdateTimeSlic;
  until Arg<=Total;
end;

{$F+}
procedure DosUti25UpdateDosUti2512;
begin
  DosUti25UpdateDosUti2510;
end;

procedure LinkDosUti25; begin
ErrorAddr := @DosUti25UpdateDosUti2510;                               { Keep the procedure addresses together. }
end;
end.
