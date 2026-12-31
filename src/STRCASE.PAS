{ DOS country tables and case conversion. }
{$O-,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A-,D-,L-,N-,E-,P-,T-}
unit StrCase;
interface
uses TTypes;
function StrCaseFormatNumber(Arg: longint): string;
function StrCaseClearBuffer(Arg: string; Arg2: byte; Arg3: byte): string;
function GetStrCase2(Arg: string; Arg2: TStr4): string;
function StrCaseCopyText2(Arg: string): TStr4;
function StrCaseCopyText3(Arg: string): string;
function StrCaseCopyText4(Arg: string): string;
function StrCaseCopyText5(Arg: string): string;
function GetStrCase(Arg: string): string;
procedure SetStrCase2;
procedure ProcessStrCase;
function CountryUpper(Arg: byte): byte;
function UpperText(const Arg: string): string;
procedure MoveStringData(var Arg; var Arg2; Arg3: word);
implementation
uses Dos, Overlay, TermCnst, TermVars;
var
  DosUpperView: TByteArray38 absolute DosUpper;
  CaseFlagsView: ZSet absolute CaseFlags;
  StrCBuf3Buffer: array[0..1] of byte absolute StrCBuf3;
  StrCBuf4Count: longint absolute StrCBuf4;
{$L STRCASE}
{$F-}
function StrCaseCopyText(Arg: string; var Arg2): byte; forward;
function RunStrCase(Arg: byte): byte; forward;
procedure InitCountryTable; forward;
{$F+}
{ Convert the number to text. }
function StrCaseFormatNumber(Arg: longint): string;
var
  Buf190: array[1..256] of byte;
  Temp: string absolute Buf190;
begin
  str(Arg, Temp);
  StrCaseFormatNumber := Temp;
end;
{ Initialise the work area. }
function StrCaseClearBuffer(Arg: string; Arg2: byte; Arg3: byte): string;
var
  Val: array[1..254] of byte;
  Val2: byte;
  Buf191: array[1..2] of byte absolute Val2;
  Val3: byte absolute Val2;
  Val4: byte;
  Val5: byte absolute Val4;
  Temp2: string absolute Val4;
begin
  if (TOctetView5(Arg).v)>=Arg3 then begin
    StrCaseClearBuffer := Arg;
  end else begin
    Val5 := Arg3;
    MoveStringData(TOctetView6(Arg).v, Val3, TOctetView5(Arg).v);
    if (TOctetView5(Arg).v)<255 then begin
      fillchar(Buf191[succ(TOctetView5(Arg).v)], Arg3 - (TOctetView5(Arg).v), Arg2);
    end;
    StrCaseClearBuffer := Temp2;
  end;
end;
{$F-}
{ Locate the text in the string. }
function StrCaseCopyText(Arg: string; var Arg2): byte;
var
  Val: byte;
  Val6: byte;
  Num6: word absolute Val6;
begin
  word(Arg2) := 0;
  for Num6 := TOctetView5(Arg).v downto 1 do begin
    if ((TOctetView4(Arg).v[Num6])=46) and (word(Arg2)=0) then begin
      word(Arg2) := Num6;
    end;
  end;
  StrCaseCopyText := byte((word(Arg2)>0) and ((pos('\', copy(Arg, word(Arg2) + 1, 64)))=0));
end;
{$F+}
{ Get str case. }
function GetStrCase2(Arg: string; Arg2: TStr4): string;
var
  Val: byte;
  Val7: byte;
  Val8: byte absolute Val7;
begin
  if StrCaseCopyText(Arg, Val8)<>0 then begin
    GetStrCase2 := Arg;
  end else begin
    if (TOctetView5(Arg).v)=0 then begin
      GetStrCase2 := '';
    end else begin
      GetStrCase2 := Arg+'.'+Arg2;
    end;
  end;
end;
{ Extract the required part of the string. }
function StrCaseCopyText2(Arg: string): TStr4;
var
  Buf192: array[1..2] of byte;
  Val9: byte absolute Buf192;
  Num7: word absolute Buf192;
begin
  if StrCaseCopyText(Arg, Val9)<>0 then begin
    StrCaseCopyText2 := copy(Arg, Num7 + 1, 3);
  end else begin
    StrCaseCopyText2 := '';
  end;
end;
{ Extract the required part of the string. }
function StrCaseCopyText3(Arg: string): string;
var
  Buf192: array[1..2] of byte;
  Num7: word absolute Buf192;
begin
  Num7 := (TOctetView5(Arg).v) + 1;
  repeat
    dec(Num7);
  until ((TOctetView4(Arg).v[Num7]) in CaseFlagsView) or (Num7=0);
  StrCaseCopyText3 := copy(Arg, Num7 + 1, 64);
end;
{ Locate the text in the string. }
function StrCaseCopyText4(Arg: string): string;
var
  Val10: byte;
  Val11: byte absolute Val10;
begin
  Arg := StrCaseCopyText3(Arg);
  Val11 := pos('.', Arg);
  if Val11>0 then begin
    Arg := copy(Arg, 1, Val11 - 1);
  end;
  StrCaseCopyText4 := Arg;
end;
{ Extract the required part of the string. }
function StrCaseCopyText5(Arg: string): string;
var
  Buf192: array[1..2] of byte;
  Num7: word absolute Buf192;
begin
  Num7 := (TOctetView5(Arg).v) + 1;
  repeat
    dec(Num7);
  until ((TOctetView4(Arg).v[Num7]) in CaseFlagsView) or (Num7=0);
  if Num7=0 then begin
    StrCaseCopyText5 := '';
  end else begin
    if Num7=1 then begin
      StrCaseCopyText5 := chr(TOctetView6(Arg).v);
    end else begin
      if (TOctetView4(Arg).v[Num7])=92 then begin
        if (TOctetView4(Arg).v[Num7 - 1])=58 then begin
          StrCaseCopyText5 := copy(Arg, 1, Num7);
        end else begin
          StrCaseCopyText5 := copy(Arg, 1, Num7 - 1);
        end;
      end else begin
        StrCaseCopyText5 := copy(Arg, 1, Num7);
      end;
    end;
  end;
end;
{ Get str case. }
function GetStrCase(Arg: string): string;
begin
  if (TOctetView4(Arg).v[TOctetView5(Arg).v]) in CaseFlagsView then begin
    GetStrCase := Arg;
  end else begin
    GetStrCase := Arg+'\';
  end;
end;
{ Set str case. }
procedure SetStrCase2;
begin
  StrCArea := DosUpperView;
end;
{$F-}
{ Run str case. }
function RunStrCase(Arg: byte): byte;
begin
  asm
    mov al,Arg
    call StrCBuf4Count
    mov @Result,al
  end;
end;
{$F+}
{ Process str case. }
procedure ProcessStrCase;
var
  Val12: byte;
  Val13: byte absolute Val12;
begin
  SetStrCase2;
  StrCBuf4Count := 0;
  asm
    call InitCountryTable
  end;
  if StrCBuf4Count<>0 then begin
    for Val13 := 128 to 165 do begin
      StrCBuf3Buffer[Val13] := RunStrCase(Val13);
    end;
  end;
end;
{$F-}
procedure InitCountryTable; external;
{$F+}
function CountryUpper(Arg: byte): byte; external;
function UpperText(const Arg: string): string; external;
procedure MoveStringData(var Arg; var Arg2; Arg3: word); external;
begin
  ProcessStrCase;
end.
