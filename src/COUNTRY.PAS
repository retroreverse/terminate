{ Country/cost tables. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit Country;
interface
uses TTypes;
function GetCountry7(Arg: word): byte;
function GetCountry6(Arg: word): string;
function GetCountry5(Arg: word): string;
function GetCountry9(Arg: word): string;
function GetCountry10(Arg: word): word;
function GetCountry4(Arg: word): byte;
function GetCountry11(Arg: word; var Arg2; var Arg3): byte;
function GetCountry8(Arg: word): string;
implementation
uses Dos, Overlay, TermCnst, TermVars;
{ Return the country entry. }
function GetCountry7(Arg: word): byte;
var
  Val: byte;
  Val2: byte absolute Val;
begin
  case Arg of
    1, 2: begin
      Val2 := 1;
    end;
    7, 30..49, 90: begin
      Val2 := 2;
    end;
    61, 64: begin
      Val2 := 3;
    end;
    3, 53..55: begin
      Val2 := 4;
    end;
    27: begin
      Val2 := 5;
    end;
    20, 65..81: begin
      Val2 := 6;
    end;
    else begin
      Val2 := 1;
    end;
  end;
  GetCountry7 := Val2;
end;
{ Return the country entry. }
function GetCountry8(Arg: word): string;
begin
  case Arg of
    1: begin
      GetCountry8 := '011';
    end;
    2: begin
      GetCountry8 := '011';
    end;
    3: begin
      GetCountry8 := '00';
    end;
    4: begin
      GetCountry8 := '8W-10';
    end;
    5: begin
      GetCountry8 := '00';
    end;
    6: begin
      GetCountry8 := '091';
    end;
    7: begin
      GetCountry8 := '00';
    end;
    8: begin
      GetCountry8 := '00';
    end;
    9: begin
      GetCountry8 := '00';
    end;
    10: begin
      GetCountry8 := '19W';
    end;
    11: begin
      GetCountry8 := '07';
    end;
    12: begin
      GetCountry8 := '00W';
    end;
    13: begin
      GetCountry8 := '00';
    end;
    14: begin
      GetCountry8 := '99';
    end;
    15: begin
      GetCountry8 := '00';
    end;
    16: begin
      GetCountry8 := '00';
    end;
    17: begin
      GetCountry8 := '00';
    end;
    18: begin
      GetCountry8 := '00';
    end;
    19: begin
      GetCountry8 := '00';
    end;
    20: begin
      GetCountry8 := '00';
    end;
    21: begin
      GetCountry8 := '009';
    end;
    22: begin
      GetCountry8 := '095';
    end;
    23: begin
      GetCountry8 := '00';
    end;
    24: begin
      GetCountry8 := '00';
    end;
    25: begin
      GetCountry8 := '00';
    end;
    26: begin
      GetCountry8 := '00';
    end;
    27: begin
      GetCountry8 := '';
    end;
    28: begin
      GetCountry8 := '00';
    end;
    29: begin
      GetCountry8 := '00';
    end;
    30: begin
      GetCountry8 := '00';
    end;
    31: begin
      GetCountry8 := '90';
    end;
    32: begin
      GetCountry8 := '0011';
    end;
    33: begin
      GetCountry8 := '00';
    end;
    34: begin
      GetCountry8 := '005';
    end;
    35: begin
      GetCountry8 := '001';
    end;
    36: begin
      GetCountry8 := '001';
    end;
    37: begin
      GetCountry8 := '001';
    end;
    38: begin
      GetCountry8 := '00';
    end;
    39: begin
      GetCountry8 := '00';
    end;
    40: begin
      GetCountry8 := '00';
    end;
    41: begin
      GetCountry8 := '900';
    end;
    42: begin
      GetCountry8 := '900';
    end;
    43: begin
      GetCountry8 := '00';
    end;
    44: begin
      GetCountry8 := '00';
    end;
    45: begin
      GetCountry8 := '00';
    end;
    46: begin
      GetCountry8 := '';
    end;
    47: begin
      GetCountry8 := '';
    end;
    48: begin
      GetCountry8 := '009';
    end;
    49: begin
      GetCountry8 := '009';
    end;
    50: begin
      GetCountry8 := '00';
    end;
    51: begin
      GetCountry8 := '00';
    end;
    52: begin
      GetCountry8 := '16';
    end;
    53: begin
      GetCountry8 := '90';
    end;
    54: begin
      GetCountry8 := '0';
    end;
    55: begin
      GetCountry8 := '00';
    end;
    56: begin
      GetCountry8 := '990';
    end;
    57: begin
      GetCountry8 := '00';
    end;
    58: begin
      GetCountry8 := '810';
    end;
    59: begin
      GetCountry8 := '99';
    end;
    60: begin
      GetCountry8 := '99';
    end;
    61: begin
      GetCountry8 := '99';
    end;
    62: begin
      GetCountry8 := '99';
    end;
    63: begin
      GetCountry8 := '99';
    end;
    64: begin
      GetCountry8 := '01';
    end;
    65: begin
      GetCountry8 := '0';
    end;
    66: begin
      GetCountry8 := '';
    end;
    67: begin
      GetCountry8 := '00';
    end;
    68: begin
      GetCountry8 := '';
    end;
    69: begin
      GetCountry8 := '';
    end;
    70: begin
      GetCountry8 := '01';
    end;
    71: begin
      GetCountry8 := '00';
    end;
    72: begin
      GetCountry8 := '001';
    end;
    73: begin
      GetCountry8 := '00';
    end;
    74: begin
      GetCountry8 := '002';
    end;
    75: begin
      GetCountry8 := '00';
    end;
    76: begin
      GetCountry8 := '00';
    end;
    77: begin
      GetCountry8 := '00';
    end;
    78: begin
      GetCountry8 := '00';
    end;
    79: begin
      GetCountry8 := '00';
    end;
    80: begin
      GetCountry8 := '00';
    end;
    81: begin
      GetCountry8 := '00';
    end;
  end;
end;
{ Return the country entry. }
function GetCountry9(Arg: word): string;
begin
  GetCountry9 := 'No description';
  case Arg of
    1: begin
      GetCountry9 := 'United States / Canada';
    end;
    2: begin
      GetCountry9 := 'French Canada / Quebec';
    end;
    3: begin
      GetCountry9 := 'Latin America';
    end;
    4: begin
      GetCountry9 := 'Russian Fed. etc. (former USSR)';
    end;
    5: begin
      GetCountry9 := 'Egypt';
    end;
    6: begin
      GetCountry9 := 'South Africa';
    end;
    7: begin
      GetCountry9 := 'Greece / Hellas';
    end;
    8: begin
      GetCountry9 := 'The Netherlands / Holland / Nederland';
    end;
    9: begin
      GetCountry9 := 'Belgium / Belgi‰ / Belgique';
    end;
    10: begin
      GetCountry9 := 'France / Monaco / Andorra';
    end;
    11: begin
      GetCountry9 := 'Spain / Espa¤a';
    end;
    12: begin
      GetCountry9 := 'Hungary';
    end;
    13: begin
      GetCountry9 := 'Germany / Deutschland (former DDR)';
    end;
    14: begin
      GetCountry9 := 'Balkan states (former Yugoslavia)';
    end;
    15: begin
      GetCountry9 := 'Italy / Italia';
    end;
    16: begin
      GetCountry9 := 'Switzerland / Liechtenstein';
    end;
    17: begin
      GetCountry9 := 'Czech Republic / Slovak Republic';
    end;
    18: begin
      GetCountry9 := 'Austria / ™sterreich';
    end;
    19: begin
      GetCountry9 := 'Great Britain / UK';
    end;
    20: begin
      GetCountry9 := 'Denmark / Danmark';
    end;
    21: begin
      GetCountry9 := 'Sweden / Sverige';
    end;
    22: begin
      GetCountry9 := 'Norway / Norge';
    end;
    23: begin
      GetCountry9 := 'Poland / Polska';
    end;
    24: begin
      GetCountry9 := 'Germany / Deutschland';
    end;
    25: begin
      GetCountry9 := 'Peru';
    end;
    26: begin
      GetCountry9 := 'Mexico';
    end;
    27: begin
      GetCountry9 := 'Cuba';
    end;
    28: begin
      GetCountry9 := 'Argentina';
    end;
    29: begin
      GetCountry9 := 'Brazil / Brasil';
    end;
    30: begin
      GetCountry9 := 'Chile';
    end;
    31: begin
      GetCountry9 := 'Colombia';
    end;
    32: begin
      GetCountry9 := 'Australia';
    end;
    33: begin
      GetCountry9 := 'New Zealand';
    end;
    34: begin
      GetCountry9 := 'Singapore';
    end;
    35: begin
      GetCountry9 := 'Thailand';
    end;
    36: begin
      GetCountry9 := 'Japan';
    end;
    37: begin
      GetCountry9 := 'Korea';
    end;
    38: begin
      GetCountry9 := 'Vietnam';
    end;
    39: begin
      GetCountry9 := 'China';
    end;
    40: begin
      GetCountry9 := 'Turkey / Turkiye';
    end;
    41: begin
      GetCountry9 := 'India';
    end;
    42: begin
      GetCountry9 := 'Pakistan';
    end;
    43: begin
      GetCountry9 := 'Sri Lanka';
    end;
    44: begin
      GetCountry9 := 'Iran';
    end;
    45: begin
      GetCountry9 := 'Libya';
    end;
    46: begin
      GetCountry9 := 'Rwanda';
    end;
    47: begin
      GetCountry9 := 'Somalia';
    end;
    48: begin
      GetCountry9 := 'Faroe Islands / F‘r›erene';
    end;
    49: begin
      GetCountry9 := 'Greenland / Gr›nland';
    end;
    50: begin
      GetCountry9 := 'Portugal';
    end;
    51: begin
      GetCountry9 := 'Luxembourg';
    end;
    52: begin
      GetCountry9 := 'Ireland / Eire';
    end;
    53: begin
      GetCountry9 := 'Iceland / Island';
    end;
    54: begin
      GetCountry9 := 'Malta';
    end;
    55: begin
      GetCountry9 := 'Cyprus';
    end;
    56: begin
      GetCountry9 := 'Finland / Suomi';
    end;
    57: begin
      GetCountry9 := 'Bulgaria';
    end;
    58: begin
      GetCountry9 := 'Lithuania';
    end;
    59: begin
      GetCountry9 := 'Yugoslavia';
    end;
    60: begin
      GetCountry9 := 'Croatia';
    end;
    61: begin
      GetCountry9 := 'Slovenia';
    end;
    62: begin
      GetCountry9 := 'Bosnia-Hercegovina';
    end;
    63: begin
      GetCountry9 := 'Macedonia';
    end;
    64: begin
      GetCountry9 := 'Falkland Islands';
    end;
    65: begin
      GetCountry9 := 'El Salvador';
    end;
    66: begin
      GetCountry9 := 'Nicaragua';
    end;
    67: begin
      GetCountry9 := 'Costa Rica';
    end;
    68: begin
      GetCountry9 := 'Haiti';
    end;
    69: begin
      GetCountry9 := 'Bolivia';
    end;
    70: begin
      GetCountry9 := 'Ecuador';
    end;
    71: begin
      GetCountry9 := 'Middle East';
    end;
    72: begin
      GetCountry9 := 'Hong Kong';
    end;
    73: begin
      GetCountry9 := 'Bangladesh';
    end;
    74: begin
      GetCountry9 := 'Taiwan';
    end;
    75: begin
      GetCountry9 := 'Lebanon';
    end;
    76: begin
      GetCountry9 := 'Jordan';
    end;
    77: begin
      GetCountry9 := 'Iraq';
    end;
    78: begin
      GetCountry9 := 'Kuwait';
    end;
    79: begin
      GetCountry9 := 'Saudi Arabia';
    end;
    80: begin
      GetCountry9 := 'United Arab Emirates';
    end;
    81: begin
      GetCountry9 := 'Israel';
    end;
    else begin
      GetCountry9 := 'Unspecified';
    end;
  end;
end;
{ Return the country entry. }
function GetCountry10(Arg: word): word;
begin
  case Arg of
    1: begin
      GetCountry10 := 1;
    end;
    2: begin
      GetCountry10 := 2;
    end;
    3: begin
      GetCountry10 := 3;
    end;
    4: begin
      GetCountry10 := 7;
    end;
    5: begin
      GetCountry10 := 20;
    end;
    6: begin
      GetCountry10 := 27;
    end;
    7: begin
      GetCountry10 := 30;
    end;
    8: begin
      GetCountry10 := 31;
    end;
    9: begin
      GetCountry10 := 32;
    end;
    10: begin
      GetCountry10 := 33;
    end;
    11: begin
      GetCountry10 := 34;
    end;
    12: begin
      GetCountry10 := 36;
    end;
    13: begin
      GetCountry10 := 37;
    end;
    14: begin
      GetCountry10 := 38;
    end;
    15: begin
      GetCountry10 := 39;
    end;
    16: begin
      GetCountry10 := 41;
    end;
    17: begin
      GetCountry10 := 42;
    end;
    18: begin
      GetCountry10 := 43;
    end;
    19: begin
      GetCountry10 := 44;
    end;
    20: begin
      GetCountry10 := 45;
    end;
    21: begin
      GetCountry10 := 46;
    end;
    22: begin
      GetCountry10 := 47;
    end;
    23: begin
      GetCountry10 := 48;
    end;
    24: begin
      GetCountry10 := 49;
    end;
    25: begin
      GetCountry10 := 51;
    end;
    26: begin
      GetCountry10 := 52;
    end;
    27: begin
      GetCountry10 := 53;
    end;
    28: begin
      GetCountry10 := 54;
    end;
    29: begin
      GetCountry10 := 55;
    end;
    30: begin
      GetCountry10 := 56;
    end;
    31: begin
      GetCountry10 := 57;
    end;
    32: begin
      GetCountry10 := 61;
    end;
    33: begin
      GetCountry10 := 64;
    end;
    34: begin
      GetCountry10 := 65;
    end;
    35: begin
      GetCountry10 := 66;
    end;
    36: begin
      GetCountry10 := 81;
    end;
    37: begin
      GetCountry10 := 82;
    end;
    38: begin
      GetCountry10 := 84;
    end;
    39: begin
      GetCountry10 := 86;
    end;
    40: begin
      GetCountry10 := 90;
    end;
    41: begin
      GetCountry10 := 91;
    end;
    42: begin
      GetCountry10 := 92;
    end;
    43: begin
      GetCountry10 := 94;
    end;
    44: begin
      GetCountry10 := 98;
    end;
    45: begin
      GetCountry10 := 218;
    end;
    46: begin
      GetCountry10 := 250;
    end;
    47: begin
      GetCountry10 := 252;
    end;
    48: begin
      GetCountry10 := 298;
    end;
    49: begin
      GetCountry10 := 299;
    end;
    50: begin
      GetCountry10 := 351;
    end;
    51: begin
      GetCountry10 := 352;
    end;
    52: begin
      GetCountry10 := 353;
    end;
    53: begin
      GetCountry10 := 354;
    end;
    54: begin
      GetCountry10 := 356;
    end;
    55: begin
      GetCountry10 := 357;
    end;
    56: begin
      GetCountry10 := 358;
    end;
    57: begin
      GetCountry10 := 359;
    end;
    58: begin
      GetCountry10 := 370;
    end;
    59: begin
      GetCountry10 := 381;
    end;
    60: begin
      GetCountry10 := 385;
    end;
    61: begin
      GetCountry10 := 386;
    end;
    62: begin
      GetCountry10 := 387;
    end;
    63: begin
      GetCountry10 := 389;
    end;
    64: begin
      GetCountry10 := 500;
    end;
    65: begin
      GetCountry10 := 503;
    end;
    66: begin
      GetCountry10 := 505;
    end;
    67: begin
      GetCountry10 := 506;
    end;
    68: begin
      GetCountry10 := 509;
    end;
    69: begin
      GetCountry10 := 591;
    end;
    70: begin
      GetCountry10 := 593;
    end;
    71: begin
      GetCountry10 := 785;
    end;
    72: begin
      GetCountry10 := 852;
    end;
    73: begin
      GetCountry10 := 880;
    end;
    74: begin
      GetCountry10 := 886;
    end;
    75: begin
      GetCountry10 := 961;
    end;
    76: begin
      GetCountry10 := 962;
    end;
    77: begin
      GetCountry10 := 964;
    end;
    78: begin
      GetCountry10 := 965;
    end;
    79: begin
      GetCountry10 := 966;
    end;
    80: begin
      GetCountry10 := 971;
    end;
    81: begin
      GetCountry10 := 972;
    end;
  end;
end;
{ Return the country entry. }
function GetCountry4(Arg: word): byte;
var
  Val: byte;
  Val2: byte absolute Val;
begin
  GetCountry4 := 0;
  for Val2 := 1 to 81 do begin
    if GetCountry10(Val2)=Arg then begin
      GetCountry4 := Val2;
      exit;
    end;
  end;
end;
{ Return the country entry. }
function GetCountry5(Arg: word): string;
begin
  GetCountry5 := GetCountry9(GetCountry4(Arg));
end;
{ Return the country entry. }
function GetCountry6(Arg: word): string;
var
  Val3: byte;
  Val4: byte absolute Val3;
begin
  Val4 := GetCountry4(Arg);
  if Val4<>0 then begin
    GetCountry6 := GetCountry8(Val4);
  end else begin
    GetCountry6 := '';
  end;
end;
{ Return the country entry. }
function GetCountry11(Arg: word; var Arg2; var Arg3): byte;
begin
  GetCountry11 := 1;
  word(Arg2) := 0;
  word(Arg3) := 0;
  case Arg of
    1: begin
      word(Arg3) := 64876;
      word(Arg2) := 65356;
    end;
    2: begin
      word(Arg3) := 65236;
      word(Arg2) := 65326;
    end;
    3: begin
      word(Arg3) := 65236;
      word(Arg2) := 65356;
    end;
    4: begin
      word(Arg3) := 120;
      word(Arg2) := 720;
    end;
    5: begin
      word(Arg3) := 120;
      word(Arg2) := 120;
    end;
    6: begin
      word(Arg3) := 120;
      word(Arg2) := 120;
    end;
    7: begin
      word(Arg3) := 120;
      word(Arg2) := 120;
    end;
    8: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    9: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    10: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    11: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    12: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    13: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    14: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    15: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    16: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    17: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    18: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    19: begin
      word(Arg3) := 0;
      word(Arg2) := 0;
    end;
    20: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    21: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    22: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    23: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    24: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    25: begin
      word(Arg3) := 65236;
      word(Arg2) := 65236;
    end;
    26: begin
      word(Arg3) := 65056;
      word(Arg2) := 65176;
    end;
    27: begin
      word(Arg3) := 65236;
      word(Arg2) := 65236;
    end;
    28: begin
      word(Arg3) := 65356;
      word(Arg2) := 65356;
    end;
    29: begin
      word(Arg3) := 65236;
      word(Arg2) := 65356;
    end;
    30: begin
      word(Arg3) := 65296;
      word(Arg2) := 65296;
    end;
    31: begin
      word(Arg3) := 65236;
      word(Arg2) := 65236;
    end;
    32: begin
      word(Arg3) := 480;
      word(Arg2) := 600;
    end;
    33: begin
      word(Arg3) := 720;
      word(Arg2) := 720;
    end;
    34: begin
      word(Arg3) := 420;
      word(Arg2) := 420;
    end;
    35: begin
      word(Arg3) := 420;
      word(Arg2) := 420;
    end;
    36: begin
      word(Arg3) := 540;
      word(Arg2) := 540;
    end;
    37: begin
      word(Arg3) := 540;
      word(Arg2) := 540;
    end;
    38: begin
      word(Arg3) := 420;
      word(Arg2) := 420;
    end;
    39: begin
      word(Arg3) := 480;
      word(Arg2) := 480;
    end;
    40: begin
      word(Arg3) := 180;
      word(Arg2) := 180;
    end;
    41: begin
      word(Arg3) := 330;
      word(Arg2) := 330;
    end;
    42: begin
      word(Arg3) := 300;
      word(Arg2) := 300;
    end;
    43: begin
      word(Arg3) := 330;
      word(Arg2) := 330;
    end;
    44: begin
      word(Arg3) := 210;
      word(Arg2) := 210;
    end;
    45: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    46: begin
      word(Arg3) := 120;
      word(Arg2) := 120;
    end;
    47: begin
      word(Arg3) := 180;
      word(Arg2) := 180;
    end;
    48: begin
      word(Arg3) := 0;
      word(Arg2) := 0;
    end;
    49: begin
      word(Arg3) := 65356;
      word(Arg2) := 65356;
    end;
    50: begin
      word(Arg3) := 0;
      word(Arg2) := 0;
    end;
    51: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    52: begin
      word(Arg3) := 0;
      word(Arg2) := 0;
    end;
    53: begin
      word(Arg3) := 0;
      word(Arg2) := 0;
    end;
    54: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    55: begin
      word(Arg3) := 120;
      word(Arg2) := 120;
    end;
    56: begin
      word(Arg3) := 120;
      word(Arg2) := 120;
    end;
    57: begin
      word(Arg3) := 120;
      word(Arg2) := 120;
    end;
    58: begin
      word(Arg3) := 180;
      word(Arg2) := 180;
    end;
    59: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    60: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    61: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    62: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    63: begin
      word(Arg3) := 60;
      word(Arg2) := 60;
    end;
    64: begin
      word(Arg3) := 65356;
      word(Arg2) := 65356;
    end;
    65: begin
      word(Arg3) := 65176;
      word(Arg2) := 65176;
    end;
    66: begin
      word(Arg3) := 65176;
      word(Arg2) := 65176;
    end;
    67: begin
      word(Arg3) := 65176;
      word(Arg2) := 65176;
    end;
    68: begin
      word(Arg3) := 65236;
      word(Arg2) := 65236;
    end;
    69: begin
      word(Arg3) := 65296;
      word(Arg2) := 65296;
    end;
    70: begin
      word(Arg3) := 65236;
      word(Arg2) := 65236;
    end;
    71: begin
      word(Arg3) := 180;
      word(Arg2) := 180;
    end;
    72: begin
      word(Arg3) := 480;
      word(Arg2) := 480;
    end;
    73: begin
      word(Arg3) := 360;
      word(Arg2) := 360;
    end;
    74: begin
      word(Arg3) := 480;
      word(Arg2) := 480;
    end;
    75: begin
      word(Arg3) := 120;
      word(Arg2) := 120;
    end;
    76: begin
      word(Arg3) := 120;
      word(Arg2) := 120;
    end;
    77: begin
      word(Arg3) := 180;
      word(Arg2) := 180;
    end;
    78: begin
      word(Arg3) := 180;
      word(Arg2) := 180;
    end;
    79: begin
      word(Arg3) := 180;
      word(Arg2) := 180;
    end;
    80: begin
      word(Arg3) := 240;
      word(Arg2) := 240;
    end;
    81: begin
      word(Arg3) := 120;
      word(Arg2) := 120;
    end;
    else begin
      GetCountry11 := 0;
    end;
  end;
end;
end.
