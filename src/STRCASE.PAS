{ DOS country tables and case conversion. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O-,R-,S-,V-,X+}
unit StrCase;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function StrCaseCopyText2(Arg: string): TStr4;
function StrCaseCopyText3(Arg: string): string;
function StrCaseCopyText4(Arg: string): string;
function StrCaseCopyText5(Arg: string): string;
function GetStrCase(Arg: string): string;
procedure SetStrCase;
procedure ProcessStrCase;
function UpperText(const Arg: string): string;
function CountryUpper(Arg: byte): byte;
implementation
uses UtilInit;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (Val: byte);
    1: (Buf2: array[0..254] of byte);
    2: (Filler: array[1..1] of byte; Temp: char) end;
  PDataView=^TDataView;
var
  StrCNumBuffer: array[0..7999] of byte absolute StrCNum;
  CaseFlagsView: TSB absolute CaseFlags;
  StrCNum2Count: longint absolute StrCNum2;
  DosUpperView: TByteArray38 absolute DosUpper;
  StrCBuf3View: TByteArray38 absolute StrCBuf3;
{$F+}
{$F-}function StrCaseCopyText(Arg2: string; var Arg3): boolean; forward; {$F+}
{$F-}function RunStrCase(Arg3: byte): byte; forward; {$F+}
function UpperText(const Arg: string): string; external;
function CountryUpper(Arg: byte): byte; external;
{$F-}procedure InitCountryTable; external; {$F+}
{$F-}
{ Locate the text in the string. }
function StrCaseCopyText(Arg2: string; var Arg3): boolean;
var Num7: word;
  Idx: integer absolute Num7;
  Temp2: TDataView absolute Arg2;
begin
  integer(Arg3) := 0;
  for Num7 := Temp2.Val downto 1 do
  begin
    if (Temp2.Buf2[Idx]=46) then
    begin
      if (integer(Arg3)=0) then
        integer(Arg3) := Idx;
    end;
  end;
  StrCaseCopyText := ((word(Arg3)>0) and (pos('\', copy(Arg2, (integer(Arg3) + 1), 64))=0));
end;
{$F+}
{ Extract the required part of the string. }
function StrCaseCopyText2(Arg: string): TStr4;
var Idx2: integer;
  Val2: byte absolute Idx2;
begin
  if StrCaseCopyText(Arg, Val2) then
    StrCaseCopyText2 := copy(Arg, (Idx2 + 1), 3)
  else
    StrCaseCopyText2[0] := chr(0);
end;
{ Extract the required part of the string. }
function StrCaseCopyText3(Arg: string): string;
var Idx2: integer;
  Temp3: TDataView absolute Arg;
begin
  Idx2 := (Temp3.Val + 1);
  repeat
    dec(Idx2);
  until ((Temp3.Buf2[Idx2] in CaseFlagsView) or (Idx2=0));
  StrCaseCopyText3 := copy(Arg, (Idx2 + 1), 64);
end;
{ Locate the text in the string. }
function StrCaseCopyText4(Arg: string): string;
var Val3: byte;
begin
  Arg := StrCaseCopyText3(Arg);
  Val3 := pos('.', Arg);
  if (Val3>0) then
    Arg := copy(Arg, 1, (Val3 - 1));
  StrCaseCopyText4 := Arg;
end;
{ Extract the required part of the string. }
function StrCaseCopyText5(Arg: string): string;
var Idx2: integer;
  Temp3: TDataView absolute Arg;
begin
  Idx2 := (Temp3.Val + 1);
  repeat
    dec(Idx2);
  until ((Temp3.Buf2[Idx2] in CaseFlagsView) or (Idx2=0));
  if (Idx2=0) then
    StrCaseCopyText5[0] := chr(0)
  else
  begin
    if (Idx2=1) then
      StrCaseCopyText5 := Temp3.Temp
    else
    begin
      if (Temp3.Buf2[Idx2]=92) then
      begin
        if (Temp3.Buf2[(Idx2 - 1)]=58) then
          StrCaseCopyText5 := copy(Arg, 1, Idx2)
        else
          StrCaseCopyText5 := copy(Arg, 1, (Idx2 - 1));
      end
      else
        StrCaseCopyText5 := copy(Arg, 1, Idx2);
    end;
  end;
end;
{ Get str case. }
function GetStrCase(Arg: string): string;
var Temp3: TDataView absolute Arg;
begin
  if (Temp3.Buf2[Temp3.Val] in CaseFlagsView) then
    GetStrCase := Arg
  else
    GetStrCase := Arg+'\';
end;
{ Set str case. }
procedure SetStrCase;
begin
  StrCBuf3View := DosUpperView;
end;
{$F-}
{ Run str case. }
function RunStrCase(Arg3: byte): byte;
begin
  asm
    mov al,Arg3
    call dword ptr StrCNum2Count
    mov @Result,al
  end;
end;
{$F+}
{ Process str case. }
procedure ProcessStrCase;
var Val4: byte;
begin
  SetStrCase;
  StrCNum2Count := 0;
  InitCountryTable;
  if StrCNum2Count<>0 then
    for Val4 := $80 to $A5 do
      StrCNumBuffer[Val4] := RunStrCase(Val4);
end;
{$L StrCase.OBJ}
begin
  ProcessStrCase;
end.
