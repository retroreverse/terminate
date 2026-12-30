{ Country codes. }
{$G+,A+}
unit CounCode;
interface
uses TTypes, TermVars, Dos, TermCnst;
function GetCounCode(Arg: Word): Byte;
function CounCodeGetCounCode(Arg: Word): String;
function GetCountry(Arg: Word): String;
function CounCodeGetCounCode2(Arg: Word): Word;
function CounCodeGetCounCode3(Arg: Word): Byte;
function CounCodeGetCounCode4(Arg: Word): String;
function CounCodeGetCounCode5(Arg: Word): String;
function CounCodeGetCounCode6(Arg2: Word; var Arg3; var Arg): Byte;
implementation

{$F+}
function GetCounCode(Arg: Word): Byte;
var
  Temp: Byte;
begin
  case Arg of
    1, 2:
      begin
        Temp := 1;
      end;
    7, 30..49, 90:
      begin
        Temp := 2;
      end;
    61, 64:
      begin
        Temp := 3;
      end;
    3, 53..55:
      begin
        Temp := 4;
      end;
    27:
      begin
        Temp := 5;
      end;
    20, 65..81:
      begin
        Temp := 6;
      end;
  else
    Temp := 1;
  end;
  GetCounCode := Temp;
end;

{$F+}
function CounCodeGetCounCode(Arg: Word): String;
begin
  case Arg of
    1:
      begin
        CounCodeGetCounCode := '011';
      end;
    2:
      begin
        CounCodeGetCounCode := '011';
      end;
    3:
      begin
        CounCodeGetCounCode := '00';
      end;
    4:
      begin
        CounCodeGetCounCode := '8W-10';
      end;
    5:
      begin
        CounCodeGetCounCode := '00';
      end;
    6:
      begin
        CounCodeGetCounCode := '091';
      end;
    7:
      begin
        CounCodeGetCounCode := '00';
      end;
    8:
      begin
        CounCodeGetCounCode := '00';
      end;
    9:
      begin
        CounCodeGetCounCode := '00';
      end;
    10:
      begin
        CounCodeGetCounCode := '19W';
      end;
    11:
      begin
        CounCodeGetCounCode := '07';
      end;
    12:
      begin
        CounCodeGetCounCode := '00W';
      end;
    13:
      begin
        CounCodeGetCounCode := '99';
      end;
    14:
      begin
        CounCodeGetCounCode := '00';
      end;
    15:
      begin
        CounCodeGetCounCode := '00';
      end;
    16:
      begin
        CounCodeGetCounCode := '00';
      end;
    17:
      begin
        CounCodeGetCounCode := '00';
      end;
    18:
      begin
        CounCodeGetCounCode := '00';
      end;
    19:
      begin
        CounCodeGetCounCode := '00';
      end;
    20:
      begin
        CounCodeGetCounCode := '009';
      end;
    21:
      begin
        CounCodeGetCounCode := '095';
      end;
    22:
      begin
        CounCodeGetCounCode := '00';
      end;
    23:
      begin
        CounCodeGetCounCode := '00';
      end;
    24:
      begin
        CounCodeGetCounCode := '00';
      end;
    25:
      begin
        CounCodeGetCounCode := '00';
      end;
    26:
      begin
        CounCodeGetCounCode := '';
      end;
    27:
      begin
        CounCodeGetCounCode := '00';
      end;
    28:
      begin
        CounCodeGetCounCode := '00';
      end;
    29:
      begin
        CounCodeGetCounCode := '00';
      end;
    30:
      begin
        CounCodeGetCounCode := '90';
      end;
    31:
      begin
        CounCodeGetCounCode := '0011';
      end;
    32:
      begin
        CounCodeGetCounCode := '00';
      end;
    33:
      begin
        CounCodeGetCounCode := '005';
      end;
    34:
      begin
        CounCodeGetCounCode := '001';
      end;
    35:
      begin
        CounCodeGetCounCode := '001';
      end;
    36:
      begin
        CounCodeGetCounCode := '001';
      end;
    37:
      begin
        CounCodeGetCounCode := '00';
      end;
    38:
      begin
        CounCodeGetCounCode := '00';
      end;
    39:
      begin
        CounCodeGetCounCode := '00';
      end;
    40:
      begin
        CounCodeGetCounCode := '900';
      end;
    41:
      begin
        CounCodeGetCounCode := '900';
      end;
    42:
      begin
        CounCodeGetCounCode := '00';
      end;
    43:
      begin
        CounCodeGetCounCode := '00';
      end;
    44:
      begin
        CounCodeGetCounCode := '00';
      end;
    45:
      begin
        CounCodeGetCounCode := '';
      end;
    46:
      begin
        CounCodeGetCounCode := '';
      end;
    47:
      begin
        CounCodeGetCounCode := '009';
      end;
    48:
      begin
        CounCodeGetCounCode := '009';
      end;
    49:
      begin
        CounCodeGetCounCode := '00';
      end;
    50:
      begin
        CounCodeGetCounCode := '00';
      end;
    51:
      begin
        CounCodeGetCounCode := '16';
      end;
    52:
      begin
        CounCodeGetCounCode := '90';
      end;
    53:
      begin
        CounCodeGetCounCode := '0';
      end;
    54:
      begin
        CounCodeGetCounCode := '00';
      end;
    55:
      begin
        CounCodeGetCounCode := '990';
      end;
    56:
      begin
        CounCodeGetCounCode := '00';
      end;
    57:
      begin
        CounCodeGetCounCode := '810';
      end;
    58:
      begin
        CounCodeGetCounCode := '99';
      end;
    59:
      begin
        CounCodeGetCounCode := '99';
      end;
    60:
      begin
        CounCodeGetCounCode := '99';
      end;
    61:
      begin
        CounCodeGetCounCode := '99';
      end;
    62:
      begin
        CounCodeGetCounCode := '99';
      end;
    63:
      begin
        CounCodeGetCounCode := '01';
      end;
    64:
      begin
        CounCodeGetCounCode := '0';
      end;
    65:
      begin
        CounCodeGetCounCode := '';
      end;
    66:
      begin
        CounCodeGetCounCode := '00';
      end;
    67:
      begin
        CounCodeGetCounCode := '';
      end;
    68:
      begin
        CounCodeGetCounCode := '';
      end;
    69:
      begin
        CounCodeGetCounCode := '01';
      end;
    70:
      begin
        CounCodeGetCounCode := '00';
      end;
    71:
      begin
        CounCodeGetCounCode := '001';
      end;
    72:
      begin
        CounCodeGetCounCode := '00';
      end;
    73:
      begin
        CounCodeGetCounCode := '002';
      end;
    74:
      begin
        CounCodeGetCounCode := '00';
      end;
    75:
      begin
        CounCodeGetCounCode := '00';
      end;
    76:
      begin
        CounCodeGetCounCode := '00';
      end;
    77:
      begin
        CounCodeGetCounCode := '00';
      end;
    78:
      begin
        CounCodeGetCounCode := '00';
      end;
    79:
      begin
        CounCodeGetCounCode := '00';
      end;
    80:
      begin
        CounCodeGetCounCode := '00';
      end;
  end;
end;

{$F+}
function GetCountry(Arg: Word): String;
begin
  GetCountry := 'No description';
  case Arg of
    1:
      begin
        GetCountry := 'United States / Canada';
      end;
    2:
      begin
        GetCountry := 'French Canada / Quebec';
      end;
    3:
      begin
        GetCountry := 'Latin America';
      end;
    4:
      begin
        GetCountry := 'Russian Fed. etc. (former USSR)';
      end;
    5:
      begin
        GetCountry := 'Egypt';
      end;
    6:
      begin
        GetCountry := 'South Africa';
      end;
    7:
      begin
        GetCountry := 'Greece / Hellas';
      end;
    8:
      begin
        GetCountry := 'The Netherlands / Holland / Nederland';
      end;
    9:
      begin
        GetCountry := 'Belgium / Belgi'#137' / Belgique';
      end;
    10:
      begin
        GetCountry := 'France / Monaco / Andorra';
      end;
    11:
      begin
        GetCountry := 'Spain / Espa'#164'a';
      end;
    12:
      begin
        GetCountry := 'Hungary';
      end;
    13:
      begin
        GetCountry := 'Balkan states (former Yugoslavia)';
      end;
    14:
      begin
        GetCountry := 'Italy / Italia';
      end;
    15:
      begin
        GetCountry := 'Switzerland / Liechtenstein';
      end;
    16:
      begin
        GetCountry := 'Czech Republic / Slovak Republic';
      end;
    17:
      begin
        GetCountry := 'Austria / '#153'sterreich';
      end;
    18:
      begin
        GetCountry := 'Great Britain / UK';
      end;
    19:
      begin
        GetCountry := 'Denmark / Danmark';
      end;
    20:
      begin
        GetCountry := 'Sweden / Sverige';
      end;
    21:
      begin
        GetCountry := 'Norway / Norge';
      end;
    22:
      begin
        GetCountry := 'Poland / Polska';
      end;
    23:
      begin
        GetCountry := 'Germany / Deutschland';
      end;
    24:
      begin
        GetCountry := 'Peru';
      end;
    25:
      begin
        GetCountry := 'Mexico';
      end;
    26:
      begin
        GetCountry := 'Cuba';
      end;
    27:
      begin
        GetCountry := 'Argentina';
      end;
    28:
      begin
        GetCountry := 'Brazil / Brasil';
      end;
    29:
      begin
        GetCountry := 'Chile';
      end;
    30:
      begin
        GetCountry := 'Colombia';
      end;
    31:
      begin
        GetCountry := 'Australia';
      end;
    32:
      begin
        GetCountry := 'New Zealand';
      end;
    33:
      begin
        GetCountry := 'Singapore';
      end;
    34:
      begin
        GetCountry := 'Thailand';
      end;
    35:
      begin
        GetCountry := 'Japan';
      end;
    36:
      begin
        GetCountry := 'Korea';
      end;
    37:
      begin
        GetCountry := 'Vietnam';
      end;
    38:
      begin
        GetCountry := 'China';
      end;
    39:
      begin
        GetCountry := 'Turkey / Turkiye';
      end;
    40:
      begin
        GetCountry := 'India';
      end;
    41:
      begin
        GetCountry := 'Pakistan';
      end;
    42:
      begin
        GetCountry := 'Sri Lanka';
      end;
    43:
      begin
        GetCountry := 'Iran';
      end;
    44:
      begin
        GetCountry := 'Libya';
      end;
    45:
      begin
        GetCountry := 'Rwanda';
      end;
    46:
      begin
        GetCountry := 'Somalia';
      end;
    47:
      begin
        GetCountry := 'Faroe Islands / F'#145'r'#155'erene';
      end;
    48:
      begin
        GetCountry := 'Greenland / Gr'#155'nland';
      end;
    49:
      begin
        GetCountry := 'Portugal';
      end;
    50:
      begin
        GetCountry := 'Luxembourg';
      end;
    51:
      begin
        GetCountry := 'Ireland / Eire';
      end;
    52:
      begin
        GetCountry := 'Iceland / Island';
      end;
    53:
      begin
        GetCountry := 'Malta';
      end;
    54:
      begin
        GetCountry := 'Cyprus';
      end;
    55:
      begin
        GetCountry := 'Finland / Suomi';
      end;
    56:
      begin
        GetCountry := 'Bulgaria';
      end;
    57:
      begin
        GetCountry := 'Lithuania';
      end;
    58:
      begin
        GetCountry := 'Yugoslavia';
      end;
    59:
      begin
        GetCountry := 'Croatia';
      end;
    60:
      begin
        GetCountry := 'Slovenia';
      end;
    61:
      begin
        GetCountry := 'Bosnia-Hercegovina';
      end;
    62:
      begin
        GetCountry := 'Macedonia';
      end;
    63:
      begin
        GetCountry := 'Falkland Islands';
      end;
    64:
      begin
        GetCountry := 'El Salvador';
      end;
    65:
      begin
        GetCountry := 'Nicaragua';
      end;
    66:
      begin
        GetCountry := 'Costa Rica';
      end;
    67:
      begin
        GetCountry := 'Haiti';
      end;
    68:
      begin
        GetCountry := 'Bolivia';
      end;
    69:
      begin
        GetCountry := 'Ecuador';
      end;
    70:
      begin
        GetCountry := 'Middle East';
      end;
    71:
      begin
        GetCountry := 'Hong Kong';
      end;
    72:
      begin
        GetCountry := 'Bangladesh';
      end;
    73:
      begin
        GetCountry := 'Taiwan';
      end;
    74:
      begin
        GetCountry := 'Lebanon';
      end;
    75:
      begin
        GetCountry := 'Jordan';
      end;
    76:
      begin
        GetCountry := 'Iraq';
      end;
    77:
      begin
        GetCountry := 'Kuwait';
      end;
    78:
      begin
        GetCountry := 'Saudi Arabia';
      end;
    79:
      begin
        GetCountry := 'United Arab Emirates';
      end;
    80:
      begin
        GetCountry := 'Israel';
      end;
  else
    GetCountry := 'Unknown country code';
  end;
end;

{$F+}
function CounCodeGetCounCode2(Arg: Word): Word;
begin
  case Arg of
    1:
      begin
        CounCodeGetCounCode2 := 1;
      end;
    2:
      begin
        CounCodeGetCounCode2 := 2;
      end;
    3:
      begin
        CounCodeGetCounCode2 := 3;
      end;
    4:
      begin
        CounCodeGetCounCode2 := 7;
      end;
    5:
      begin
        CounCodeGetCounCode2 := 20;
      end;
    6:
      begin
        CounCodeGetCounCode2 := 27;
      end;
    7:
      begin
        CounCodeGetCounCode2 := 30;
      end;
    8:
      begin
        CounCodeGetCounCode2 := 31;
      end;
    9:
      begin
        CounCodeGetCounCode2 := 32;
      end;
    10:
      begin
        CounCodeGetCounCode2 := 33;
      end;
    11:
      begin
        CounCodeGetCounCode2 := 34;
      end;
    12:
      begin
        CounCodeGetCounCode2 := 36;
      end;
    13:
      begin
        CounCodeGetCounCode2 := 38;
      end;
    14:
      begin
        CounCodeGetCounCode2 := 39;
      end;
    15:
      begin
        CounCodeGetCounCode2 := 41;
      end;
    16:
      begin
        CounCodeGetCounCode2 := 42;
      end;
    17:
      begin
        CounCodeGetCounCode2 := 43;
      end;
    18:
      begin
        CounCodeGetCounCode2 := 44;
      end;
    19:
      begin
        CounCodeGetCounCode2 := 45;
      end;
    20:
      begin
        CounCodeGetCounCode2 := 46;
      end;
    21:
      begin
        CounCodeGetCounCode2 := 47;
      end;
    22:
      begin
        CounCodeGetCounCode2 := 48;
      end;
    23:
      begin
        CounCodeGetCounCode2 := 49;
      end;
    24:
      begin
        CounCodeGetCounCode2 := 51;
      end;
    25:
      begin
        CounCodeGetCounCode2 := 52;
      end;
    26:
      begin
        CounCodeGetCounCode2 := 53;
      end;
    27:
      begin
        CounCodeGetCounCode2 := 54;
      end;
    28:
      begin
        CounCodeGetCounCode2 := 55;
      end;
    29:
      begin
        CounCodeGetCounCode2 := 56;
      end;
    30:
      begin
        CounCodeGetCounCode2 := 57;
      end;
    31:
      begin
        CounCodeGetCounCode2 := 61;
      end;
    32:
      begin
        CounCodeGetCounCode2 := 64;
      end;
    33:
      begin
        CounCodeGetCounCode2 := 65;
      end;
    34:
      begin
        CounCodeGetCounCode2 := 66;
      end;
    35:
      begin
        CounCodeGetCounCode2 := 81;
      end;
    36:
      begin
        CounCodeGetCounCode2 := 82;
      end;
    37:
      begin
        CounCodeGetCounCode2 := 84;
      end;
    38:
      begin
        CounCodeGetCounCode2 := 86;
      end;
    39:
      begin
        CounCodeGetCounCode2 := 90;
      end;
    40:
      begin
        CounCodeGetCounCode2 := 91;
      end;
    41:
      begin
        CounCodeGetCounCode2 := 92;
      end;
    42:
      begin
        CounCodeGetCounCode2 := 94;
      end;
    43:
      begin
        CounCodeGetCounCode2 := 98;
      end;
    44:
      begin
        CounCodeGetCounCode2 := 218;
      end;
    45:
      begin
        CounCodeGetCounCode2 := 250;
      end;
    46:
      begin
        CounCodeGetCounCode2 := 252;
      end;
    47:
      begin
        CounCodeGetCounCode2 := 298;
      end;
    48:
      begin
        CounCodeGetCounCode2 := 299;
      end;
    49:
      begin
        CounCodeGetCounCode2 := 351;
      end;
    50:
      begin
        CounCodeGetCounCode2 := 352;
      end;
    51:
      begin
        CounCodeGetCounCode2 := 353;
      end;
    52:
      begin
        CounCodeGetCounCode2 := 354;
      end;
    53:
      begin
        CounCodeGetCounCode2 := 356;
      end;
    54:
      begin
        CounCodeGetCounCode2 := 357;
      end;
    55:
      begin
        CounCodeGetCounCode2 := 358;
      end;
    56:
      begin
        CounCodeGetCounCode2 := 359;
      end;
    57:
      begin
        CounCodeGetCounCode2 := 370;
      end;
    58:
      begin
        CounCodeGetCounCode2 := 381;
      end;
    59:
      begin
        CounCodeGetCounCode2 := 385;
      end;
    60:
      begin
        CounCodeGetCounCode2 := 386;
      end;
    61:
      begin
        CounCodeGetCounCode2 := 387;
      end;
    62:
      begin
        CounCodeGetCounCode2 := 389;
      end;
    63:
      begin
        CounCodeGetCounCode2 := 500;
      end;
    64:
      begin
        CounCodeGetCounCode2 := 503;
      end;
    65:
      begin
        CounCodeGetCounCode2 := 505;
      end;
    66:
      begin
        CounCodeGetCounCode2 := 506;
      end;
    67:
      begin
        CounCodeGetCounCode2 := 509;
      end;
    68:
      begin
        CounCodeGetCounCode2 := 591;
      end;
    69:
      begin
        CounCodeGetCounCode2 := 593;
      end;
    70:
      begin
        CounCodeGetCounCode2 := 785;
      end;
    71:
      begin
        CounCodeGetCounCode2 := 852;
      end;
    72:
      begin
        CounCodeGetCounCode2 := 880;
      end;
    73:
      begin
        CounCodeGetCounCode2 := 886;
      end;
    74:
      begin
        CounCodeGetCounCode2 := 961;
      end;
    75:
      begin
        CounCodeGetCounCode2 := 962;
      end;
    76:
      begin
        CounCodeGetCounCode2 := 964;
      end;
    77:
      begin
        CounCodeGetCounCode2 := 965;
      end;
    78:
      begin
        CounCodeGetCounCode2 := 966;
      end;
    79:
      begin
        CounCodeGetCounCode2 := 971;
      end;
    80:
      begin
        CounCodeGetCounCode2 := 972;
      end;
  end;
end;

{$F+}
function CounCodeGetCounCode3(Arg: Word): Byte;
var
  Temp: Byte;
begin
  CounCodeGetCounCode3 := 0;
  for Temp := 1 to 80 do
  begin
    if CounCodeGetCounCode2(Temp) = Arg then
    begin
      CounCodeGetCounCode3 := Temp;
      Break;
    end;
  end;
end;

{$F+}
function CounCodeGetCounCode4(Arg: Word): String;
begin
  CounCodeGetCounCode4 := GetCountry(CounCodeGetCounCode3(Arg));
end;

{$F+}
function CounCodeGetCounCode5(Arg: Word): String;
var
  Value: Byte;
  Temp: TByteArray1;
begin
  Value := CounCodeGetCounCode3(Arg);
  if Value <> 0 then
  begin
    CounCodeGetCounCode5 := CounCodeGetCounCode(Value);
  end
  else
  begin
    CounCodeGetCounCode5 := '';
  end;
end;

{$F+}
function CounCodeGetCounCode6(Arg2: Word; var Arg3; var Arg): Byte;
var
  Temp: TByteArray1;
begin
  CounCodeGetCounCode6 := 1;
  Word(Arg3) := 0;
  Word(Arg) := 0;
  case Arg2 of
    1:
      begin
        Word(Arg) := 64876;
        Word(Arg3) := 65356;
      end;
    2:
      begin
        Word(Arg) := 65236;
        Word(Arg3) := 65326;
      end;
    3:
      begin
        Word(Arg) := 65236;
        Word(Arg3) := 65356;
      end;
    4:
      begin
        Word(Arg) := 120;
        Word(Arg3) := 720;
      end;
    5:
      begin
        Word(Arg) := 120;
        Word(Arg3) := 120;
      end;
    6:
      begin
        Word(Arg) := 120;
        Word(Arg3) := 120;
      end;
    7:
      begin
        Word(Arg) := 120;
        Word(Arg3) := 120;
      end;
    8:
      begin
        Word(Arg) := 60;
        Word(Arg3) := 60;
      end;
    9:
      begin
        Word(Arg) := 60;
        Word(Arg3) := 60;
      end;
    10:
      begin
        Word(Arg) := 60;
        Word(Arg3) := 60;
      end;
    11:
      begin
        Word(Arg) := 60;
        Word(Arg3) := 60;
      end;
    12:
      begin
        Word(Arg) := 60;
        Word(Arg3) := 60;
      end;
    13:
      begin
        Word(Arg) := 60;
        Word(Arg3) := 60;
      end;
    14:
      begin
        Word(Arg) := 60;
        Word(Arg3) := 60;
      end;
    15:
      begin
        Word(Arg) := 60;
        Word(Arg3) := 60;
      end;
    16:
      begin
        Word(Arg) := 60;
        Word(Arg3) := 60;
      end;
    17:
      begin
        Word(Arg) := 60;
        Word(Arg3) := 60;
      end;
    18:
      begin
        Word(Arg) := 0;
        Word(Arg3) := 0;
      end;
    19:
      begin
        Word(Arg) := 60;
        Word(Arg3) := 60;
      end;
    20:
      begin
        Word(Arg) := 60;
        Word(Arg3) := 60;
      end;
    21:
      begin
        Word(Arg) := 60;
        Word(Arg3) := 60;
      end;
    22:
      begin
        Word(Arg) := 60;
        Word(Arg3) := 60;
      end;
    23:
      begin
        Word(Arg) := 60;
        Word(Arg3) := 60;
      end;
    24:
      begin
        Word(Arg) := 65236;
        Word(Arg3) := 65236;
      end;
    25:
      begin
        Word(Arg) := 65056;
        Word(Arg3) := 65176;
      end;
    26:
      begin
        Word(Arg) := 65236;
        Word(Arg3) := 65236;
      end;
    27:
      begin
        Word(Arg) := 65356;
        Word(Arg3) := 65356;
      end;
    28:
      begin
        Word(Arg) := 65236;
        Word(Arg3) := 65356;
      end;
    29:
      begin
        Word(Arg) := 65296;
        Word(Arg3) := 65296;
      end;
    30:
      begin
        Word(Arg) := 65236;
        Word(Arg3) := 65236;
      end;
    31:
      begin
        Word(Arg) := 480;
        Word(Arg3) := 600;
      end;
    32:
      begin
        Word(Arg) := 720;
        Word(Arg3) := 720;
      end;
    33:
      begin
        Word(Arg) := 420;
        Word(Arg3) := 420;
      end;
    34:
      begin
        Word(Arg) := 420;
        Word(Arg3) := 420;
      end;
    35:
      begin
        Word(Arg) := 540;
        Word(Arg3) := 540;
      end;
    36:
      begin
        Word(Arg) := 540;
        Word(Arg3) := 540;
      end;
    37:
      begin
        Word(Arg) := 420;
        Word(Arg3) := 420;
      end;
    38:
      begin
        Word(Arg) := 480;
        Word(Arg3) := 480;
      end;
    39:
      begin
        Word(Arg) := 180;
        Word(Arg3) := 180;
      end;
    40:
      begin
        Word(Arg) := 330;
        Word(Arg3) := 330;
      end;
    41:
      begin
        Word(Arg) := 300;
        Word(Arg3) := 300;
      end;
    42:
      begin
        Word(Arg) := 330;
        Word(Arg3) := 330;
      end;
    43:
      begin
        Word(Arg) := 210;
        Word(Arg3) := 210;
      end;
    44:
      begin
        Word(Arg) := 60;
        Word(Arg3) := 60;
      end;
    45:
      begin
        Word(Arg) := 120;
        Word(Arg3) := 120;
      end;
    46:
      begin
        Word(Arg) := 180;
        Word(Arg3) := 180;
      end;
    47:
      begin
        Word(Arg) := 0;
        Word(Arg3) := 0;
      end;
    48:
      begin
        Word(Arg) := 65356;
        Word(Arg3) := 65356;
      end;
    49:
      begin
        Word(Arg) := 0;
        Word(Arg3) := 0;
      end;
    50:
      begin
        Word(Arg) := 60;
        Word(Arg3) := 60;
      end;
    51:
      begin
        Word(Arg) := 0;
        Word(Arg3) := 0;
      end;
    52:
      begin
        Word(Arg) := 0;
        Word(Arg3) := 0;
      end;
    53:
      begin
        Word(Arg) := 60;
        Word(Arg3) := 60;
      end;
    54:
      begin
        Word(Arg) := 120;
        Word(Arg3) := 120;
      end;
    55:
      begin
        Word(Arg) := 120;
        Word(Arg3) := 120;
      end;
    56:
      begin
        Word(Arg) := 120;
        Word(Arg3) := 120;
      end;
    57:
      begin
        Word(Arg) := 180;
        Word(Arg3) := 180;
      end;
    58:
      begin
        Word(Arg) := 60;
        Word(Arg3) := 60;
      end;
    59:
      begin
        Word(Arg) := 60;
        Word(Arg3) := 60;
      end;
    60:
      begin
        Word(Arg) := 60;
        Word(Arg3) := 60;
      end;
    61:
      begin
        Word(Arg) := 60;
        Word(Arg3) := 60;
      end;
    62:
      begin
        Word(Arg) := 60;
        Word(Arg3) := 60;
      end;
    63:
      begin
        Word(Arg) := 65356;
        Word(Arg3) := 65356;
      end;
    64:
      begin
        Word(Arg) := 65176;
        Word(Arg3) := 65176;
      end;
    65:
      begin
        Word(Arg) := 65176;
        Word(Arg3) := 65176;
      end;
    66:
      begin
        Word(Arg) := 65176;
        Word(Arg3) := 65176;
      end;
    67:
      begin
        Word(Arg) := 65236;
        Word(Arg3) := 65236;
      end;
    68:
      begin
        Word(Arg) := 65296;
        Word(Arg3) := 65296;
      end;
    69:
      begin
        Word(Arg) := 65236;
        Word(Arg3) := 65236;
      end;
    70:
      begin
        Word(Arg) := 180;
        Word(Arg3) := 180;
      end;
    71:
      begin
        Word(Arg) := 480;
        Word(Arg3) := 480;
      end;
    72:
      begin
        Word(Arg) := 360;
        Word(Arg3) := 360;
      end;
    73:
      begin
        Word(Arg) := 480;
        Word(Arg3) := 480;
      end;
    74:
      begin
        Word(Arg) := 120;
        Word(Arg3) := 120;
      end;
    75:
      begin
        Word(Arg) := 120;
        Word(Arg3) := 120;
      end;
    76:
      begin
        Word(Arg) := 180;
        Word(Arg3) := 180;
      end;
    77:
      begin
        Word(Arg) := 180;
        Word(Arg3) := 180;
      end;
    78:
      begin
        Word(Arg) := 180;
        Word(Arg3) := 180;
      end;
    79:
      begin
        Word(Arg) := 240;
        Word(Arg3) := 240;
      end;
    80:
      begin
        Word(Arg) := 120;
        Word(Arg3) := 120;
      end;
  else
    CounCodeGetCounCode6 := 0;
  end;
end;

end.
