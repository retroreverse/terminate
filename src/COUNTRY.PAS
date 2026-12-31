{ Country/cost tables. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit Country;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function GetCountry6(Arg: integer): string;
function GetCountry5(Arg: integer): string;
function GetCountry2(Arg: integer): string;
function GetCountry3(Arg: integer): integer;
function GetCountry4(Arg: integer): byte;
implementation
uses ProgPath;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  PDataView=^TDataView;
var
  CountryNumbersBuffer: array[0..32759] of integer absolute CountryNumbers;
{$F+}
function GetCountry(Arg: integer): string; forward;
{ Return the country entry. }
function GetCountry(Arg: integer): string;
begin
  case Arg of
    1:
      GetCountry := '011';
    2:
      GetCountry := '011';
    3:
      GetCountry := '00';
    4:
      GetCountry := '8W-10';
    5:
      GetCountry := '00';
    6:
      GetCountry := '091';
    7:
      GetCountry := '00';
    8:
      GetCountry := '09';
    9:
      GetCountry := '00';
    10:
      GetCountry := '19W';
    11:
      GetCountry := '07';
    12:
      GetCountry := '00W';
    13:
      GetCountry := '00';
    14:
      GetCountry := '00';
    15:
      GetCountry := '00';
    16:
      GetCountry := '00';
    17:
      GetCountry := '00';
    18:
      GetCountry := '010';
    19:
      GetCountry := '009';
    20:
      GetCountry := '009';
    21:
      GetCountry := '095';
    22:
      GetCountry := '00';
    23:
      GetCountry := '00';
    24:
      GetCountry := '00';
    25:
      GetCountry := '00';
    26:
      GetCountry := '00';
    27:
      GetCountry := '0011';
    28:
      GetCountry := '00';
    29:
      GetCountry := '005';
    30:
      GetCountry := '001';
    31:
      GetCountry := '001';
    32:
      GetCountry := '9W9';
    33:
      GetCountry := '900';
    34:
      GetCountry := '900';
    35:
      GetCountry := '009';
    36:
      GetCountry := '009';
    37:
      GetCountry := '00';
    38:
      GetCountry := '00';
    39:
      GetCountry := '16';
    40:
      GetCountry := '90';
    41:
      GetCountry := '990';
    42:
      GetCountry := '00';
    43:
      GetCountry := '00';
    44:
      GetCountry := '001';
    45:
      GetCountry := '002';
    46:
      GetCountry := '00';
    47:
      GetCountry := '00';
    48:
      GetCountry := '00';
  end;
end;
{ Return the country entry. }
function GetCountry2(Arg: integer): string;
begin
  GetCountry2 := 'No description';
  case Arg of
    1:
      GetCountry2 := 'United States / Canada';
    2:
      GetCountry2 := 'French Canada / Quebec';
    3:
      GetCountry2 := 'Latin America';
    4:
      GetCountry2 := 'Russia etc. (Old USSR)';
    5:
      GetCountry2 := 'Egypt';
    6:
      GetCountry2 := 'South Africa';
    7:
      GetCountry2 := 'Greece / Hellas';
    8:
      GetCountry2 := 'The Netherlands / Holland / Nederland';
    9:
      GetCountry2 := 'Belgium / Belgi‰ / Belgique';
    10:
      GetCountry2 := 'France';
    11:
      GetCountry2 := 'Spain / Espa¤a';
    12:
      GetCountry2 := 'Hungary';
    13:
      GetCountry2 := 'Germany / Deutschland (Old BBS)';
    14:
      GetCountry2 := 'Italy / Italia';
    15:
      GetCountry2 := 'Switzerland / Liechtenstein';
    16:
      GetCountry2 := 'Czech Republic / Slovakia';
    17:
      GetCountry2 := 'Austria / ™sterreich';
    18:
      GetCountry2 := 'Great Britain / UK';
    19:
      GetCountry2 := 'Denmark / Danmark';
    20:
      GetCountry2 := 'Sweden / Sverige';
    21:
      GetCountry2 := 'Norway / Norge';
    22:
      GetCountry2 := 'Poland / Polska';
    23:
      GetCountry2 := 'Germany / Deutschland';
    24:
      GetCountry2 := 'Mexico';
    25:
      GetCountry2 := 'Argentina';
    26:
      GetCountry2 := 'Brazil / Brasil';
    27:
      GetCountry2 := 'Australia';
    28:
      GetCountry2 := 'New Zealand';
    29:
      GetCountry2 := 'Singapore';
    30:
      GetCountry2 := 'Thailand';
    31:
      GetCountry2 := 'Japan';
    32:
      GetCountry2 := 'Turkey';
    33:
      GetCountry2 := 'India';
    34:
      GetCountry2 := 'Pakistan';
    35:
      GetCountry2 := 'Faroe Islands / F‘r›erene';
    36:
      GetCountry2 := 'Greenland / Gr›nland';
    37:
      GetCountry2 := 'Portugal';
    38:
      GetCountry2 := 'Luxembourg';
    39:
      GetCountry2 := 'Ireland / Eire';
    40:
      GetCountry2 := 'Iceland / Island';
    41:
      GetCountry2 := 'Finland / Suomi';
    42:
      GetCountry2 := 'Bulgaria';
    43:
      GetCountry2 := 'Middle East';
    44:
      GetCountry2 := 'Hong Kong';
    45:
      GetCountry2 := 'Taiwan';
    46:
      GetCountry2 := 'Kuwait';
    47:
      GetCountry2 := 'Saudi Arabia';
    48:
      GetCountry2 := 'Israel';
  end;
end;
{ Return the country entry. }
function GetCountry3(Arg: integer): integer;
begin
  GetCountry3 := CountryNumbersBuffer[Arg];
end;
{ Return the country entry. }
function GetCountry4(Arg: integer): byte;
var Val: byte;
begin
  GetCountry4 := 0;
  for Val := 1 to 48 do
  begin
    if (GetCountry3(Val)=Arg) then
    begin
      GetCountry4 := Val;
      exit;
    end;
  end;
end;
{ Return the country entry. }
function GetCountry5(Arg: integer): string;
begin
  GetCountry5 := GetCountry2(GetCountry4(Arg));
end;
{ Return the country entry. }
function GetCountry6(Arg: integer): string;
var Val2: byte;
begin
  Val2 := GetCountry4(Arg);
  if (Val2<>0) then
    GetCountry6 := GetCountry(Val2)
  else
    GetCountry6[0] := chr(0);
end;
end.
