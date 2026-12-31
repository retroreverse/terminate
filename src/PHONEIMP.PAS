{ Phonebook import / export. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit PhoneImp;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure PhoneImpClearBuffer(var Arg);
procedure RunPhoneImp;
implementation
uses CpuProbe, Config, TermHelp, Dialogs, TermUI, TermUtil, WinPick, KeyInput, Windows, StrUtil, Calendar, OpCrt;
type
  TBlock190=record case byte of 0: (f: byte); 1: (x: array[1..190] of byte) end;
  TBlock1902=record case byte of 0: (f: integer); 1: (x: array[1..190] of byte) end;
  TBlock1903=record case byte of 0: (f: boolean); 1: (x: array[1..190] of byte) end;
  TBlock1904=record case byte of 0: (f: TStr24); 1: (x: array[1..190] of byte) end;
  TBlock1905=record case byte of 0: (f: TStr30); 1: (x: array[1..190] of byte) end;
  TBlock1906=record case byte of 0: (f: TByteArray8); 1: (x: array[1..190] of byte) end;
  TBlock26=record case byte of 0: (f: byte); 1: (x: array[1..26] of byte) end;
  TBlock2=record case byte of 0: (f: byte); 1: (x: array[1..2] of byte) end;
  TDataFile=file of byte;
  TVariantFieldRec=record case word of 0: (ItemField: TStr30);
    1: (Filler: array[1..31] of byte; ItemField2: TStr24);
    2: (Filler2: array[1..57] of byte; ItemCount: longint);
    3: (Filler3: array[1..62] of byte; ItemValue: byte);
    4: (Filler4: array[1..63] of byte; ItemValue2: byte);
    5: (Filler5: array[1..74] of byte; ItemValue3: byte);
    6: (Filler6: array[1..75] of byte; ItemValue4: byte);
    7: (Filler7: array[1..76] of byte; ItemField3: TStr24);
    8: (Filler8: array[1..105] of byte; ItemValue5: byte) end;
  TVariantFieldRec2=record case word of 0: (ItemField4: TStr30);
    1: (Filler9: array[1..31] of byte; ItemField5: TStr24);
    2: (Filler10: array[1..57] of byte; ItemCount2: longint);
    3: (Filler11: array[1..61] of byte; ItemValue6: byte);
    4: (Filler12: array[1..62] of byte; ItemValue7: byte);
    5: (Filler13: array[1..63] of byte; ItemValue8: byte);
    6: (Filler14: array[1..76] of byte; ItemField6: TStr24) end;
  TVariantFieldRec3=record case word of 0: (ItemField7: TStr30);
    1: (Filler15: array[1..31] of byte; ItemField8: TStr24);
    2: (Filler16: array[1..57] of byte; ItemCount3: longint);
    3: (Filler17: array[1..57] of byte; ItemValue9: byte);
    4: (Filler18: array[1..75] of byte; ItemValue10: byte);
    5: (Filler19: array[1..106] of byte; ItemField9: TStr40);
    6: (Filler20: array[1..147] of byte; ItemField10: TStr40) end;
  TDataView=record case word of 0: (Temp: TStr128);
    1: (Filler21: array[1..2] of byte; Val: byte);
    2: (Filler22: array[1..2] of byte; Temp2: TStr30);
    3: (Filler23: array[1..2] of byte; Temp3: string);
    4: (Filler24: array[1..2] of byte; ItemField11: TVariantFieldRec);
    5: (Filler25: array[1..2] of byte; ItemField12: TVariantFieldRec2);
    6: (Filler26: array[1..2] of byte; ItemField13: TVariantFieldRec3);
    7: (Filler27: array[1..33] of byte; Temp4: TStr24);
    8: (Filler28: array[1..33] of byte; Temp5: string);
    9: (Filler29: array[1..57] of byte; Total: longint);
    10: (Filler30: array[1..59] of byte; Total2: longint);
    11: (Filler31: array[1..61] of byte; Val2: byte);
    12: (Filler32: array[1..62] of byte; Val3: byte);
    13: (Filler33: array[1..63] of byte; Val4: byte);
    14: (Filler34: array[1..63] of byte; Temp6: char);
    15: (Filler35: array[1..64] of byte; Val5: byte);
    16: (Filler36: array[1..65] of byte; Val6: byte);
    17: (Filler37: array[1..73] of byte; Val7: byte);
    18: (Filler38: array[1..74] of byte; Val8: byte);
    19: (Filler39: array[1..75] of byte; Val9: byte);
    20: (Filler40: array[1..77] of byte; Val10: byte);
    21: (Filler41: array[1..78] of byte; Temp7: TStr24);
    22: (Filler42: array[1..78] of byte; Temp8: string);
    23: (Filler43: array[1..101] of byte; Idx: integer);
    24: (Filler44: array[1..103] of byte; Idx2: integer);
    25: (Filler45: array[1..105] of byte; Val11: byte);
    26: (Filler46: array[1..108] of byte; Temp9: TStr40);
    27: (Filler47: array[1..108] of byte; Temp10: string);
    28: (Filler48: array[1..149] of byte; Temp11: TStr40);
    29: (Filler49: array[1..149] of byte; Temp12: string);
    30: (Filler50: array[1..188] of byte; Val12: byte);
    31: (Filler51: array[1..189] of byte; Val13: byte);
    32: (Filler52: array[1..210] of byte; Temp13: TStr8);
    33: (Filler53: array[1..219] of byte; Val14: byte);
    34: (Filler54: array[1..220] of byte; Val15: byte);
    35: (Filler55: array[1..223] of byte; Num7: word);
    36: (Filler56: array[1..223] of byte; Idx3: integer);
    37: (Filler57: array[1..227] of byte; Idx4: integer) end;
  TVariantFieldRec4=record case word of 0: (Temp14: TByteArray64);
    1: (Temp15: TByteArray86);
    2: (Temp16: TByteArray118);
    3: (Val16: byte);
    4: (Temp17: TByteArray119);
    5: (Temp18: TByteArray314);
    6: (Temp19: TByteArray131);
    7: (Temp20: TByteArray94);
    8: (Temp21: TByteArray150);
    9: (Temp22: TByteArray60);
    10: (Temp23: TByteArray250);
    11: (Temp24: TByteArray74);
    12: (Temp25: TByteArray114);
    13: (Temp26: TByteArray155);
    14: (Buf2: array[1..314] of byte);
    15: (Buf3: array[0..313] of byte);
    16: (Buf4: array[0..313] of char);
    17: (Filler58: array[1..6] of byte; Val17: byte);
    18: (Filler59: array[1..7] of byte; Val18: byte);
    19: (Filler60: array[1..28] of byte; Val19: byte);
    20: (Filler61: array[1..30] of byte; Val20: byte);
    21: (Filler62: array[1..31] of byte; Val21: byte);
    22: (Filler63: array[1..40] of byte; Temp27: char);
    23: (Filler64: array[1..41] of byte; Temp28: char);
    24: (Filler65: array[1..42] of byte; Val22: byte);
    25: (Filler66: array[1..42] of byte; Temp29: char);
    26: (Filler67: array[1..43] of byte; Val23: byte);
    27: (Filler68: array[1..43] of byte; Temp30: char);
    28: (Filler69: array[1..44] of byte; Val24: byte);
    29: (Filler70: array[1..45] of byte; Val25: byte);
    30: (Filler71: array[1..46] of byte; Val26: byte);
    31: (Filler72: array[1..47] of byte; Val27: byte);
    32: (Filler73: array[1..48] of byte; Val28: byte);
    33: (Filler74: array[1..49] of byte; Val29: byte);
    34: (Filler75: array[1..50] of byte; Val30: byte);
    35: (Filler76: array[1..51] of byte; Val31: byte);
    36: (Filler77: array[1..52] of byte; Val32: byte);
    37: (Filler78: array[1..52] of byte; Temp31: char);
    38: (Filler79: array[1..53] of byte; Temp32: char);
    39: (Filler80: array[1..54] of byte; Val33: byte);
    40: (Filler81: array[1..56] of byte; Val34: byte);
    41: (Filler82: array[1..58] of byte; Val35: byte);
    42: (Filler83: array[1..58] of byte; Temp33: char);
    43: (Filler84: array[1..59] of byte; Temp34: char);
    44: (Filler85: array[1..60] of byte; Temp35: char);
    45: (Filler86: array[1..61] of byte; Temp36: char);
    46: (Filler87: array[1..62] of byte; Temp37: char);
    47: (Filler88: array[1..63] of byte; Temp38: char);
    48: (Filler89: array[1..63] of byte; Val36: byte);
    49: (Filler90: array[1..64] of byte; Val37: byte);
    50: (Filler91: array[1..65] of byte; Val38: byte);
    51: (Filler92: array[1..66] of byte; Val39: byte);
    52: (Filler93: array[1..67] of byte; Val40: byte);
    53: (Filler94: array[1..68] of byte; Val41: byte);
    54: (Filler95: array[1..69] of byte; Val42: byte);
    55: (Filler96: array[1..70] of byte; Val43: byte);
    56: (Filler97: array[1..71] of byte; Val44: byte);
    57: (Filler98: array[1..79] of byte; Val45: byte);
    58: (Filler99: array[1..80] of byte; Val46: byte);
    59: (Filler100: array[1..85] of byte; Temp39: char);
    60: (Filler101: array[1..86] of byte; Temp40: char);
    61: (Filler102: array[1..87] of byte; Val47: byte);
    62: (Filler103: array[1..87] of byte; Temp41: char);
    63: (Filler104: array[1..88] of byte; Val48: byte);
    64: (Filler105: array[1..88] of byte; Temp42: char);
    65: (Filler106: array[1..89] of byte; Temp43: char);
    66: (Filler107: array[1..90] of byte; Temp44: char);
    67: (Filler108: array[1..91] of byte; Val49: byte);
    68: (Filler109: array[1..92] of byte; Val50: byte);
    69: (Filler110: array[1..93] of byte; Val51: byte);
    70: (Filler111: array[1..108] of byte; Val52: byte);
    71: (Filler112: array[1..111] of byte; Val53: byte);
    72: (Filler113: array[1..112] of byte; Val54: byte);
    73: (Filler114: array[1..113] of byte; Val55: byte);
    74: (Filler115: array[1..161] of byte; Val56: byte);
    75: (Filler116: array[1..274] of byte; Val57: byte);
    76: (Filler117: array[1..275] of byte; Val58: byte) end;
  TVariantFieldRec5=record case word of 0: (Val59: byte);
    1: (Buf5: array[1..4] of byte);
    2: (Filler118: array[1..1] of byte; Val60: byte) end;
  TVariantFieldRec6=record case word of 0: (Temp45: TStr24);
    1: (Buf6: array[1..25] of byte);
    2: (Filler119: array[1..21] of byte; Total3: longint) end;
  TVariantFieldRec7=record case word of 0: (Val61: byte);
    1: (Temp46: TStr51);
    2: (Buf7: array[1..52] of byte);
    3: (Filler120: array[1..31] of byte; Temp47: TStr20) end;
  PInteger=^integer;
  PString=^string;
  PDataView=^TDataView;
var
  UserBuf24Buffer: array[0..343] of TBlock190 absolute UserBuf24;
  UserBuf26Buffer: array[0..343] of TBlock190 absolute UserBuf26;
  UserNum2Buffer: array[0..343] of TBlock190 absolute UserNum2;
  UserBuf27Buffer: array[0..343] of TBlock190 absolute UserBuf27;
  UserBuf29Buffer: array[0..343] of TBlock190 absolute UserBuf29;
  ImpoNumBuffer3: array[0..343] of TBlock1902 absolute ImpoNum;
  UserFlag5Buffer2: array[0..343] of TBlock1903 absolute UserFlag5;
  UserFlag6Buffer2: array[0..343] of TBlock1903 absolute UserFlag6;
  UserFlag7Buffer2: array[0..343] of TBlock1903 absolute UserFlag7;
  UserFlag8Buffer2: array[0..343] of TBlock1903 absolute UserFlag8;
  UserFlag9Buffer2: array[0..343] of TBlock1903 absolute UserFlag9;
  UserFlag10Buffer2: array[0..343] of TBlock1903 absolute UserFlag10;
  UserFlag11Buffer2: array[0..343] of TBlock1903 absolute UserFlag11;
  UserFlag12Buffer2: array[0..343] of TBlock1903 absolute UserFlag12;
  UserBuf26Buffer2: array[0..343] of TBlock1904 absolute UserBuf26;
  UserBuf24Buffer3: array[0..343] of TBlock1905 absolute UserBuf24;
  UserBuf25Buffer2: array[0..343] of TBlock1905 absolute UserBuf25;
  ImpoNumBuffer: array[0..343] of TBlock1906 absolute ImpoNum;
  UserBuf38Buffer: array[0..2519] of TBlock26 absolute UserBuf38;
  UserBuf39Buffer: array[0..2519] of TBlock26 absolute UserBuf39;
  DialFlag32Buffer: array[0..32759] of TBlock2 absolute DialFlag32;
  PhonFlag15Buffer: array[0..32759] of TBlock2 absolute PhonFlag15;
  BaudRatesBuffer: array[0..16379] of longint absolute BaudRates;
  PhonBuf9Buffer: array[0..16379] of pointer absolute PhonBuf9;
  HelpFlagValue: byte absolute HelpFlag;
  ScreenColsValue: byte absolute ScreenCols;
  CentreColValue: byte absolute CentreCol;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag38Value: byte absolute ConfFlag38;
  ConfFlag39Value: byte absolute ConfFlag39;
  InfoFlag12Value: byte absolute InfoFlag12;
  SetuFlag23Value: byte absolute SetuFlag23;
  UIFlag36Value: byte absolute UIFlag36;
  ConfFlag46Value: byte absolute ConfFlag46;
  InfoFlag116Value: byte absolute InfoFlag116;
  InfoFlag117Value: byte absolute InfoFlag117;
  InfoFlag118Value: byte absolute InfoFlag118;
  InfoFlag119Value: byte absolute InfoFlag119;
  InfoFlag120Value: byte absolute InfoFlag120;
  InfoFlag121Value: byte absolute InfoFlag121;
  InfoFlag122Value: byte absolute InfoFlag122;
  InfoFlag123Value: byte absolute InfoFlag123;
  InfoFlag124Value: byte absolute InfoFlag124;
  InfoFlag125Value: byte absolute InfoFlag125;
  PhonFlag16Value: byte absolute PhonFlag16;
  PhonFlag17Value: byte absolute PhonFlag17;
  InfoFlag164Value: byte absolute InfoFlag164;
  HelpBuf8Value: byte absolute HelpBuf8;
  ConfFlag48Value: byte absolute ConfFlag48;
  ConfFlag49Value: byte absolute ConfFlag49;
  InfoFlag169Value: byte absolute InfoFlag169;
  NodeNum2Value: byte absolute NodeNum2;
  FileFlag15Value: byte absolute FileFlag15;
  UIFlag43Value: byte absolute UIFlag43;
  FileFlag16Value: byte absolute FileFlag16;
  PhonFlag18Value: byte absolute PhonFlag18;
  ConfFlag52Value: byte absolute ConfFlag52;
  ConfFlag53Value: byte absolute ConfFlag53;
  ConfFlag55Value: byte absolute ConfFlag55;
  ConfFlag56Value: byte absolute ConfFlag56;
  ConfFlag57Value: byte absolute ConfFlag57;
  MainFlag18Value: byte absolute MainFlag18;
  ConfFlag3Ch: char absolute ConfFlag3;
  ConfFlag4Ch: char absolute ConfFlag4;
  FidoFlag13Ch: char absolute FidoFlag13;
  PhonBuf13Ch: char absolute PhonBuf13;
  ConfigCharsView: TSB absolute ConfigChars;
  ConfBuf10View: file absolute ConfBuf10;
  LastKeyIndex: integer absolute LastKey;
  PhonNum6Index: integer absolute PhonNum6;
  PhonBuf8Index: integer absolute PhonBuf8;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UILong4Index: integer absolute UILong4;
  UINum17Index: integer absolute UINum17;
  InfoNum27Index: integer absolute InfoNum27;
  InfoNum28Index: integer absolute InfoNum28;
  InfoBuf214Index: integer absolute InfoBuf214;
  HostNum2Count: longint absolute HostNum2;
  ConfLong2Count: longint absolute ConfLong2;
  NodeNum2Flag: boolean absolute NodeNum2;
  HelpBuf4Ptr: pointer absolute HelpBuf4;
  BlankFieldText: string absolute BlankField;
  UtilBuf7Text: string absolute UtilBuf7;
  UtilBuf8Text: string absolute UtilBuf8;
  NodeBufText: string absolute NodeBuf;
  UtilBuf9Text: string absolute UtilBuf9;
  PhonBuf6Text: string absolute PhonBuf6;
  UtilBuf7View: TStr8 absolute UtilBuf7;
  UtilBuf8View: TStr8 absolute UtilBuf8;
  NodeBufView: TStr8 absolute NodeBuf;
  InfoBuf184Text: string absolute InfoBuf184;
  UserBuf28Text: string absolute UserBuf28;
  FileFlag15Text: string absolute FileFlag15;
  FileFlag16Text: string absolute FileFlag16;
  PhonBuf15Text: string absolute PhonBuf15;
  DialBuf39File: text absolute DialBuf39;
  PhonNum6Word: word absolute PhonNum6;
  InfoNum17Word: word absolute InfoNum17;
  ConfNum7Word: word absolute ConfNum7;
  ConfNum8Word: word absolute ConfNum8;
  UILong4Word: word absolute UILong4;
  StarNum7Word: word absolute StarNum7;
  InfoNum27View: TByteArray6 absolute InfoNum27;
{$F+}
{ Initialise the work area. }
procedure PhoneImpClearBuffer(var Arg);
begin
  fillchar(Arg, 247, 0);
  TDataView(Arg).Total := ConfLong2Count;
  TDataView(Arg).Val2 := ConfFlag57Value;
  TDataView(Arg).Val3 := ConfFlag55Value;
  TDataView(Arg).Val4 := ConfFlag56Value;
  TDataView(Arg).Val9 := 1;
  TDataView(Arg).Val8 := 1;
  TDataView(Arg).Val7 := 1;
  TDataView(Arg).Val11 := UIFlag36Value;
  TDataView(Arg).Val15 := InfoFlag12Value;
  TDataView(Arg).Val12 := 1;
  TDataView(Arg).Val13 := 1;
  TDataView(Arg).Val14 := 1;
  TDataView(Arg).Idx := 0;
  TDataView(Arg).Idx2 := 1440;
  TDataView(Arg).Val13 := 1;
end;
{ Run phone imp. }
procedure RunPhoneImp;
var Temp48: TVariantFieldRec4;
  Idx5: integer;
  Num8: word absolute Idx5;
  { Read the next block. }
  procedure PhoneImpReadBlockDirectory;
  begin
    FileFlag15Text := 'TELIX.FON';
    if (ShowTermUtil3(FileFlag15Value, ' Enter Telix phone directory filename ', 0) and RunTermUI5(FileFlag15Value, 80, 1,
  1)) then
    begin
      assign(ConfBuf10View, FileFlag15Text);
      reset(ConfBuf10View, 1);
      if (ioresult=0) then
      begin
        blockread(ConfBuf10View, Temp48.Temp14, 64);
        Idx5 := ((Temp48.Val18 * 256) + Temp48.Val17);
        if (longint(Num8)>(500 - PhonNum6Index)) then
        begin
          Idx5 := (500 - PhonNum6Index);
          ShowErrorMessage('Phonebook is full, not all will be imported', 1);
        end;
        for ConfNum8Word := 1 to Num8 do
        begin
          inc(PhonNum6Index);
          getmem(PhonBuf9Buffer[PhonNum6Index], 249);
          PInteger(PhonBuf9Buffer[PhonNum6Index])^ := 0;
          PhoneImpClearBuffer(PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val);
          blockread(ConfBuf10View, Temp48.Temp15, 86);
          if (ioresult=0) then
          begin
            ConfNum7Index := 0;
            FileFlag15Value := 0;
            while ((Temp48.Buf3[ConfNum7Index]<>0) and (ConfNum7Word<25)) do
            begin
              FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
              inc(ConfNum7Index);
            end;
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp2 := FileFlag15Text;
            ConfNum7Index := 25;
            FileFlag15Value := 0;
            while ((Temp48.Buf3[ConfNum7Index]<>0) and (ConfNum7Word<42)) do
            begin
              FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
              inc(ConfNum7Index);
            end;
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp4 := FileFlag15Text;
            ConfNum7Index := 72;
            FileFlag15Value := 0;
            while ((ConfNum7Word<86) and (Temp48.Buf3[ConfNum7Index]<>0)) do
            begin
              FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
              inc(ConfNum7Index);
            end;
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp7 := TrimRight(FileFlag15Text);
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val10 := Temp48.Val44;
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val5 := Temp48.Val24;
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val6 := Temp48.Val25;
            case Temp48.Val35 of
              48..57:
              begin
                ConfFlag48Value := StrUtilParseNumber(Temp48.Temp33+Temp48.Temp34);
                ConfFlag49Value := StrUtilParseNumber(Temp48.Temp35+Temp48.Temp36);
                InfoBuf214Index := ConfFlag49Value;
                InfoNum28Index := ConfFlag48Value;
                InfoNum27Index := StrUtilParseNumber(Temp48.Temp37+Temp48.Temp38);
                if (ConfFlag48Value>90) then
                begin
                  InfoBuf214Index := InfoNum27Index;
                  InfoNum27Index := StrUtilParseNumber(Temp48.Temp33+Temp48.Temp34);
                  InfoNum28Index := ConfFlag49Value;
                end
                else
                begin
                  if (ConfFlag48Value>12) then
                  begin
                    InfoBuf214Index := ConfFlag48Value;
                    InfoNum28Index := ConfFlag49Value;
                  end
                  else
                  begin
                    if (ConfFlag49Value>12) then
                    begin
                      InfoBuf214Index := ConfFlag49Value;
                      InfoNum28Index := ConfFlag48Value;
                    end;
                  end;
                end;
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Num7 := DateToDays(InfoNum27View);
                if (PDataView(PhonBuf9Buffer[PhonNum6Index])^.Num7>=StarNum7Word) then
                  PDataView(PhonBuf9Buffer[PhonNum6Index])^.Idx3 := 0;
              end;
            end;
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Idx4 := (Temp48.Val37 + (Temp48.Val38 * 256));
            if (Temp48.Val23=0) then
              PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val4 := 78
            else
            begin
              if (Temp48.Val23=1) then
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val4 := 69
              else
              begin
                if (Temp48.Val23=2) then
                  PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val4 := 79;
              end;
            end;
            case Temp48.Val22 of
              0:
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 300;
              1:
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 1200;
              2:
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 2400;
              3:
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 4800;
              4:
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 9600;
              5:
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 19200;
              6:
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 38400;
              7:
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 57600;
              8:
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 115200;
            end;
          end;
        end;
        close(ConfBuf10View);
        UINum17Index := ioresult;
        ShowErrorMessage('Imported '+LongStr(Num8)+' entries', 1);
        TimeTermUtil('Remember Telix has a bug with the date-format', 40, 1);
      end
      else
        ShowErrorMessage('File not found', 1);
    end;
  end;
  { Read the next block. }
  procedure PhoneImpReadBlockDirectory2;
  begin
    FileFlag15Text := 'QMODEM.FON';
    if (ShowTermUtil3(FileFlag15Value, ' Enter Qmodem 4.3x phone directory filename ', 0) and RunTermUI5(FileFlag15Value,
  80, 1, 1)) then
    begin
      assign(ConfBuf10View, FileFlag15Text);
      reset(ConfBuf10View, 1);
      if (ioresult=0) then
      begin
        Idx5 := 200;
        if (longint(Num8)>(500 - PhonNum6Index)) then
          Idx5 := (500 - PhonNum6Index);
        UILong4Index := 0;
        for ConfNum8Word := 1 to Num8 do
        begin
          blockread(ConfBuf10View, Temp48.Temp16, 118);
          if ((Temp48.Val16<>0) or (Temp48.Val20<>0)) then
          begin
            inc(PhonNum6Index);
            getmem(PhonBuf9Buffer[PhonNum6Index], 249);
            PInteger(PhonBuf9Buffer[PhonNum6Index])^ := 0;
            PhoneImpClearBuffer(PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val);
            inc(UILong4Index);
            for ConfNum7Word := 1 to Temp48.Val16 do
              PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp2 := PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp3+
  Temp48.Buf4[ConfNum7Index];
            for ConfNum7Word := 31 to (Temp48.Val20 + 30) do
              PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp4 := PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp5+
  Temp48.Buf4[ConfNum7Index];
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val5 := Temp48.Val32;
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val6 := Temp48.Val33;
            case Temp48.Val34 of
              77, 83:
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val4 := 78;
            else
              PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val4 := Temp48.Val34;
            end;
            for ConfNum7Word := 88 to (Temp48.Val47 + 87) do
              PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp7 := PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp8+
  Temp48.Buf4[ConfNum7Index];
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Idx4 := (Temp48.Val45 + (Temp48.Val46 * 256));
            HostNum2Count := Temp48.Val54;
            HostNum2Count := (HostNum2Count * 256);
            HostNum2Count := ((longint(Temp48.Val55) * 65536) + HostNum2Count);
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := (Temp48.Val53 + HostNum2Count);
          end;
        end;
        close(ConfBuf10View);
        UINum17Index := ioresult;
        ShowErrorMessage('Imported '+LongStr(UILong4Word)+' entries', 1);
      end
      else
        ShowErrorMessage('File not found', 1);
    end;
  end;
  { Read the next block. }
  procedure PhoneImpReadBlockDirectory3;
  begin
    FileFlag15Text := 'QMODEM.FON';
    if (ShowTermUtil3(FileFlag15Value, ' Enter Qmodem 5.0x phone directory filename ', 0) and RunTermUI5(FileFlag15Value,
  80, 1, 1)) then
    begin
      assign(ConfBuf10View, FileFlag15Text);
      reset(ConfBuf10View, 1);
      if (ioresult=0) then
      begin
        Idx5 := 200;
        if (longint(Num8)>(500 - PhonNum6Index)) then
          Idx5 := (500 - PhonNum6Index);
        UILong4Index := 0;
        for ConfNum8Word := 1 to Num8 do
        begin
          blockread(ConfBuf10View, Temp48.Temp17, 119);
          if ((Temp48.Val16<>0) or (Temp48.Val19<>0)) then
          begin
            inc(PhonNum6Index);
            getmem(PhonBuf9Buffer[PhonNum6Index], 249);
            PInteger(PhonBuf9Buffer[PhonNum6Index])^ := 0;
            PhoneImpClearBuffer(PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val);
            inc(UILong4Index);
            for ConfNum7Word := 1 to Temp48.Val16 do
              PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp2 := PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp3+
  Temp48.Buf4[ConfNum7Index];
            for ConfNum7Word := 29 to (Temp48.Val19 + 28) do
              PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp4 := PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp5+
  Temp48.Buf4[ConfNum7Index];
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val5 := Temp48.Val40;
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val6 := Temp48.Val41;
            case Temp48.Val42 of
              77, 83:
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val4 := 78;
            else
              PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val4 := Temp48.Val42;
            end;
            for ConfNum7Word := 49 to (Temp48.Val28 + 48) do
              PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp7 := PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp8+
  Temp48.Buf4[ConfNum7Index];
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Idx4 := (Temp48.Val49 + (Temp48.Val50 * 256));
            HostNum2Count := Temp48.Val37;
            HostNum2Count := (HostNum2Count * 256);
            HostNum2Count := ((longint(Temp48.Val38) * 65536) + HostNum2Count);
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := (Temp48.Val36 + HostNum2Count);
          end;
        end;
        close(ConfBuf10View);
        UINum17Index := ioresult;
        ShowErrorMessage('Imported '+LongStr(UILong4Word)+' entries', 1);
      end
      else
        ShowErrorMessage('File not found', 1);
    end;
  end;
  { Read the next block. }
  procedure PhoneImpReadBlockDirectory4;
  begin
    FileFlag15Text := 'QMPRO.FON';
    if (ShowTermUtil3(FileFlag15Value, ' Enter Qmodem Pro phone directory filename ', 0) and RunTermUI5(FileFlag15Value,
  80, 1, 1)) then
    begin
      assign(ConfBuf10View, FileFlag15Text);
      reset(ConfBuf10View, 1);
      if (ioresult=0) then
      begin
        {$I+}Idx5 := (filesize(ConfBuf10View) div 314); {$I-}
        if (longint(Num8)>(500 - PhonNum6Index)) then
        begin
          Idx5 := (500 - PhonNum6Index);
          ShowErrorMessage('Phonebook is full, not all will be imported', 1);
        end;
        UILong4Index := 0;
        for ConfNum8Word := 1 to Num8 do
        begin
          blockread(ConfBuf10View, Temp48.Temp18, 314);
          if (ConfNum8Word>1) then
          begin
            inc(PhonNum6Index);
            getmem(PhonBuf9Buffer[PhonNum6Index], 249);
            PInteger(PhonBuf9Buffer[PhonNum6Index])^ := 0;
            PhoneImpClearBuffer(PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val);
            inc(UILong4Index);
            for ConfNum7Word := 1 to Temp48.Val16 do
              PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp2 := PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp3+
  Temp48.Buf4[ConfNum7Index];
            for ConfNum7Word := 29 to (Temp48.Val19 + 28) do
              PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp4 := PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp5+
  Temp48.Buf4[ConfNum7Index];
            FileFlag15Value := 0;
            for ConfNum7Word := 49 to (Temp48.Val28 + 48) do
              FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
            FileFlag15Text := FileFlag15Text+' ';
            for ConfNum7Word := 69 to (Temp48.Val41 + 68) do
              FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp9 := copy(FileFlag15Text, 1, 41);
            FileFlag15Value := 0;
            for ConfNum7Word := 89 to (Temp48.Val48 + 88) do
              FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
            FileFlag15Text := FileFlag15Text+' ';
            for ConfNum7Word := 109 to (Temp48.Val52 + 108) do
              FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp11 := copy(FileFlag15Text, 1, 41);
            for ConfNum7Word := 162 to (Temp48.Val56 + 161) do
              PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp7 := PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp8+
  Temp48.Buf4[ConfNum7Index];
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Idx4 := ((Temp48.Val58 * 256) + Temp48.Val57);
          end;
        end;
        close(ConfBuf10View);
        UINum17Index := ioresult;
        ShowErrorMessage('Imported '+LongStr(UILong4Word)+' entries', 1);
      end
      else
        ShowErrorMessage('File not found', 1);
    end;
  end;
  { Read the next block. }
  procedure PhoneImpReadBlockDirectory5;
  begin
    FileFlag15Text := 'TM.FON';
    if (ShowTermUtil3(FileFlag15Value, ' Enter Telemate phone directory filename ', 0) and RunTermUI5(FileFlag15Value, 80,
  1, 1)) then
    begin
      assign(ConfBuf10View, FileFlag15Text);
      reset(ConfBuf10View, 1);
      if (ioresult=0) then
      begin
        {$I+}Idx5 := (filesize(ConfBuf10View) div 131); {$I-}
        if (longint(Num8)>(500 - PhonNum6Index)) then
        begin
          Idx5 := (500 - PhonNum6Index);
          ShowErrorMessage('Phonebook is full, not all will be imported', 1);
        end;
        UILong4Index := 0;
        for ConfNum8Word := 1 to Num8 do
        begin
          blockread(ConfBuf10View, Temp48.Temp19, 131);
          FileFlag15Value := 0;
          for ConfNum7Index := 0 to 29 do
            FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
          FileFlag15Text := TrimRight(FileFlag15Text);
          if (FileFlag15Text<>'-') then
          begin
            inc(PhonNum6Index);
            getmem(PhonBuf9Buffer[PhonNum6Index], 249);                 { Allocate the work area. }
            PInteger(PhonBuf9Buffer[PhonNum6Index])^ := 0;
            PhoneImpClearBuffer(PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val);
            inc(UILong4Index);
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp2 := FileFlag15Text;
            FileFlag15Value := 0;
            for ConfNum7Index := 30 to 44 do
              FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
            FileFlag15Text := TrimRight(FileFlag15Text);
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp7 := FileFlag15Text;
            FileFlag15Value := 0;
            for ConfNum7Index := 64 to 83 do
              FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
            FileFlag15Text := TrimRight(FileFlag15Text);
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp4 := FileFlag15Text;
            case Temp48.Val49 of
              77, 83:
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val4 := 78;
            else
              PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val4 := Temp48.Val49;
            end;
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val5 := (Temp48.Val50 - 48);
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val6 := (Temp48.Val51 - 48);
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := StrUtilParseNumber(Temp48.Temp39+Temp48.Temp40+
  Temp48.Temp41+Temp48.Temp42+Temp48.Temp43+
  Temp48.Temp44);
            if (PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2=0) then
              PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := ConfLong2Count;
          end;
        end;
        close(ConfBuf10View);
        UINum17Index := ioresult;
        ShowErrorMessage('Imported '+LongStr(UILong4Word)+' entries', 1);
      end
      else
        ShowErrorMessage('File not found', 1);
    end;
  end;
  { Read the next block. }
  procedure PhoneImpReadBlockUser;
  begin
    FileFlag15Text := 'TERMPROF.FD';
    if (ShowTermUtil3(FileFlag15Value, ' Enter Frontdoor user-profile filename ', 0) and RunTermUI5(FileFlag15Value, 80,
  1, 1)) then
    begin
      assign(ConfBuf10View, FileFlag15Text);
      reset(ConfBuf10View, 1);
      if (ioresult=0) then
      begin
        UILong4Index := 11;
        while ((UserBuf24Buffer[(UILong4Index - 1)].f=0) and (UILong4Word>2)) do
          dec(UILong4Index);
        {$I+}Idx5 := ((UILong4Word + (filesize(ConfBuf10View) div 94)) - 1); {$I-}
        if (Num8>10) then
        begin
          Idx5 := 10;
          ShowErrorMessage('Not all profiles will be imported', 1);
        end;
        for ConfNum8Word := UILong4Word to Num8 do
        begin
          blockread(ConfBuf10View, Temp48.Temp20, 94);
          FileFlag15Value := 0;
          for ConfNum7Index := 0 to 28 do
            FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
          FileFlag15Text := TrimChars(FileFlag15Text, [0]);
          UserBuf24Buffer3[ConfNum8Index].f := FileFlag15Text;
          FileFlag15Value := 0;
          for ConfNum7Index := 30 to 48 do
            FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
          FileFlag15Text := TrimChars(FileFlag15Text, [0]);
          UserBuf25Buffer2[ConfNum8Index].f := FileFlag15Text;
          FileFlag15Value := 0;
          for ConfNum7Index := 50 to 68 do
            FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
          FileFlag15Text := TrimChars(FileFlag15Text, [0]);
          UserBuf26Buffer2[ConfNum8Index].f := FileFlag15Text;
          UserFlag5Buffer2[ConfNum8Index].f := ((Temp48.Val43 and 1)=1);
          UserFlag6Buffer2[ConfNum8Index].f := ((Temp48.Val43 and 2)=2);
          UserFlag7Buffer2[ConfNum8Index].f := ((Temp48.Val43 and 4)=4);
          UserFlag8Buffer2[ConfNum8Index].f := ((Temp48.Val43 and 8)=8);
          UserFlag9Buffer2[ConfNum8Index].f := ((Temp48.Val43 and 16)=16);
          UserFlag10Buffer2[ConfNum8Index].f := ((Temp48.Val43 and 32)=32);
          UserFlag11Buffer2[ConfNum8Index].f := ((Temp48.Val43 and 64)=64);
          UserFlag12Buffer2[ConfNum8Index].f := ((Temp48.Val43 and 128)=128);
        end;
        close(ConfBuf10View);
        UINum17Index := ioresult;
        ShowErrorMessage('Imported '+LongStr(((Num8 - UILong4Word) + 1))+' user-profiles', 1);
      end
      else
        ShowErrorMessage('File not found', 1);
    end;
  end;
  { Read the next block. }
  procedure PhoneImpReadBlockDirectory6;
  var Val62: byte;
    Val63: byte;
  begin
    FileFlag15Text := 'TERMPHON.FD';
    if (ShowTermUtil3(FileFlag15Value, ' Enter Frontdoor phone directory filename ', 0) and RunTermUI5(FileFlag15Value,
  80, 1, 1)) then
    begin
      if (ConfirmChoice('Version 2.11 or higher ?', 0, 1)<>0) then
        Val62 := 2
      else
        Val62 := 1;
      if (Val62=1) then
        Val63 := 90
      else
        Val63 := 107;
      assign(ConfBuf10View, FileFlag15Text);
      reset(ConfBuf10View, 1);
      if (ioresult=0) then
      begin
        {$I+}Idx5 := (filesize(ConfBuf10View) div Val63); {$I-}
        if (longint(Num8)>(500 - PhonNum6Index)) then
        begin
          Idx5 := (500 - PhonNum6Index);
          ShowErrorMessage('Phonebook is full, not all will be imported', 1);
        end;
        UILong4Index := 0;
        for ConfNum8Word := 1 to Num8 do
        begin
          blockread(ConfBuf10View, Temp48.Val16, Val63);                { Read the next block. }
          inc(PhonNum6Index);
          getmem(PhonBuf9Buffer[PhonNum6Index], 249);
          PInteger(PhonBuf9Buffer[PhonNum6Index])^ := 0;
          PhoneImpClearBuffer(PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val);
          inc(UILong4Index);
          FileFlag15Value := 0;
          for ConfNum7Word := 1 to (Temp48.Val16 + 0) do
            FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
          PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp2 := FileFlag15Text;
          FileFlag15Value := 0;
          for ConfNum7Word := 32 to (Temp48.Val21 + 31) do
            FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
          PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp4 := copy(FileFlag15Text, 1, 24);
          if (Val62=2) then
          begin
            FileFlag15Value := 0;
            for ConfNum7Word := 67 to (Temp48.Val39 + 66) do
              FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp7 := FileFlag15Text;
          end;
        end;
        close(ConfBuf10View);
        UINum17Index := ioresult;
        ShowErrorMessage('Imported '+LongStr(UILong4Word)+' entries', 1);
      end
      else
        ShowErrorMessage('File not found', 1);
    end;
  end;
  { Read the next block. }
  procedure PhoneImpReadBlockDirectory7;
  begin
    FileFlag15Text := 'PROCOMM.DIR';
    if (ShowTermUtil3(FileFlag15Value, ' Enter Procomm phone directory filename ', 0) and RunTermUI5(FileFlag15Value, 80,
  1, 1)) then
    begin
      assign(ConfBuf10View, FileFlag15Text);
      reset(ConfBuf10View, 1);
      if (ioresult=0) then
      begin
        blockread(ConfBuf10View, Temp48.Temp21, 150);
        Idx5 := 100;
        if (longint(Num8)>(500 - PhonNum6Index)) then
          Idx5 := (500 - PhonNum6Index);
        UILong4Index := 0;
        for ConfNum8Word := 1 to Num8 do
        begin
          blockread(ConfBuf10View, Temp48.Temp22, 60);
          if (Temp48.Val16<>46) then
          begin
            inc(PhonNum6Index);
            getmem(PhonBuf9Buffer[PhonNum6Index], 249);
            PInteger(PhonBuf9Buffer[PhonNum6Index])^ := 0;
            PhoneImpClearBuffer(PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val);
            inc(UILong4Index);
            ConfNum7Index := 0;
            FileFlag15Value := 0;
            while ((Temp48.Buf3[ConfNum7Index]<>0) and (ConfNum7Word<24)) do
            begin
              FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
              inc(ConfNum7Index);
            end;
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp2 := FileFlag15Text;
            ConfNum7Index := 25;
            FileFlag15Value := 0;
            while ((Temp48.Buf3[ConfNum7Index]<>0) and (ConfNum7Word<39)) do
            begin
              FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
              inc(ConfNum7Index);
            end;
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp4 := FileFlag15Text;
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val5 := (Temp48.Val27 - 48);
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val6 := (Temp48.Val28 - 48);
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val4 := Temp48.Val26;
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := StrUtilParseNumber(Temp48.Temp27+Temp48.Temp28+
  Temp48.Temp29+Temp48.Temp30);
          end;
        end;
        close(ConfBuf10View);
        UINum17Index := ioresult;
        ShowErrorMessage('Imported '+LongStr(UILong4Word)+' entries', 1);
      end
      else
        ShowErrorMessage('File not found', 1);
    end;
  end;
  { Read the next block. }
  procedure PhoneImpReadBlockDirectory8;
  begin
    FileFlag15Text := 'PCPLUS.DIR';
    if (ShowTermUtil3(FileFlag15Value, ' Enter PCPLUS phone directory filename ', 0) and RunTermUI5(FileFlag15Value, 80,
  1, 1)) then
    begin
      assign(ConfBuf10View, FileFlag15Text);
      reset(ConfBuf10View, 1);
      if (ioresult=0) then
      begin
        blockread(ConfBuf10View, Temp48.Temp23, 250);
        Idx5 := 200;
        if (longint(Num8)>(500 - PhonNum6Index)) then
        begin
          Idx5 := (500 - PhonNum6Index);
          ShowErrorMessage('Phonebook is full, not all will be imported', 1);
        end;
        UILong4Index := 0;
        for ConfNum8Word := 1 to Num8 do
        begin
          blockread(ConfBuf10View, Temp48.Temp24, 74);
          ConfNum7Index := 0;
          FileFlag15Value := 0;
          while ((Temp48.Buf3[ConfNum7Index]<>0) and (ConfNum7Word<24)) do
          begin
            FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
            inc(ConfNum7Index);
          end;
          FileFlag15Text := TrimRight(FileFlag15Text);
          if (FileFlag15Value<>0) then
          begin
            inc(UILong4Index);
            inc(PhonNum6Index);
            getmem(PhonBuf9Buffer[PhonNum6Index], 249);                 { Allocate the work area. }
            PInteger(PhonBuf9Buffer[PhonNum6Index])^ := 0;
            PhoneImpClearBuffer(PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val);
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp2 := FileFlag15Text;
            ConfNum7Index := 25;
            FileFlag15Value := 0;
            while ((Temp48.Buf3[ConfNum7Index]<>0) and (ConfNum7Word<45)) do
            begin
              FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
              inc(ConfNum7Index);
            end;
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp4 := FileFlag15Text;
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := (Temp48.Val26 + (Temp48.Val27 * 256));
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val5 := Temp48.Val29;
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val6 := Temp48.Val30;
            if (Temp48.Val28=0) then
              PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val4 := 78
            else
            begin
              if (Temp48.Val28=1) then
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val4 := 69
              else
              begin
                if (Temp48.Val28=2) then
                  PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val4 := 79
                else
                begin
                  if (Temp48.Val28=3) then
                    PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val4 := 77
                  else
                  begin
                    if (Temp48.Val28=4) then
                      PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val4 := 83;
                  end;
                end;
              end;
            end;
          end;
        end;
        close(ConfBuf10View);
        UINum17Index := ioresult;
        ShowErrorMessage('Imported '+LongStr(UILong4Word)+' entries', 1);
      end
      else
        ShowErrorMessage('File not found', 1);
    end;
  end;
  { Read the next block. }
  procedure PhoneImpReadBlockDirectory9;
  begin
    FileFlag15Text := 'PCPLUS.DIR';
    if (ShowTermUtil3(FileFlag15Value, ' Enter PCPLUS 2.0x phone directory filename ', 0) and RunTermUI5(FileFlag15Value,
  80, 1, 1)) then
    begin
      assign(ConfBuf10View, FileFlag15Text);
      reset(ConfBuf10View, 1);
      if (ioresult=0) then
      begin
        blockread(ConfBuf10View, Temp48.Temp23, 250);
        Idx5 := 200;
        if (longint(Num8)>(500 - PhonNum6Index)) then
        begin
          Idx5 := (500 - PhonNum6Index);
          ShowErrorMessage('Phonebook is full, not all will be imported', 1);
        end;
        UILong4Index := 0;
        for ConfNum8Word := 1 to Num8 do
        begin
          blockread(ConfBuf10View, Temp48.Temp25, 114);
          ConfNum7Index := 0;
          FileFlag15Value := 0;
          while ((Temp48.Buf3[ConfNum7Index]<>0) and (ConfNum7Word<24)) do
          begin
            FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
            inc(ConfNum7Index);
          end;
          FileFlag15Text := TrimRight(FileFlag15Text);
          if (FileFlag15Value<>0) then
          begin
            inc(UILong4Index);
            inc(PhonNum6Index);
            getmem(PhonBuf9Buffer[PhonNum6Index], 249);                 { Allocate the work area. }
            PInteger(PhonBuf9Buffer[PhonNum6Index])^ := 0;
            PhoneImpClearBuffer(PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val);
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp2 := FileFlag15Text;
            ConfNum7Index := 25;
            FileFlag15Value := 0;
            while ((Temp48.Buf3[ConfNum7Index]<>0) and (ConfNum7Word<45)) do
            begin
              FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
              inc(ConfNum7Index);
            end;
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp4 := FileFlag15Text;
            ConfNum7Index := 75;
            FileFlag15Value := 0;
            while ((Temp48.Buf3[ConfNum7Index]<>0) and (ConfNum7Word<85)) do
            begin
              FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
              inc(ConfNum7Index);
            end;
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp7 := FileFlag15Text;
            ConfNum7Index := 105;
            FileFlag15Value := 0;
            while ((Temp48.Buf3[ConfNum7Index]<>0) and (ConfNum7Word<113)) do
            begin
              FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
              inc(ConfNum7Index);
            end;
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp13 := FileFlag15Text;
            case Temp48.Val26 of
              0:
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 300;
              1:
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 1200;
              2:
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 2400;
              3:
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 4800;
              4:
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 9600;
              5:
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 19200;
              6:
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 38400;
              7:
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 57600;
              8:
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 115200;
            end;
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val5 := Temp48.Val29;
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val6 := Temp48.Val30;
            if (Temp48.Val28=0) then
              PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val4 := 78
            else
            begin
              if (Temp48.Val28=1) then
                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val4 := 69
              else
              begin
                if (Temp48.Val28=2) then
                  PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val4 := 79
                else
                begin
                  if (Temp48.Val28=3) then
                    PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val4 := 77
                  else
                  begin
                    if (Temp48.Val28=4) then
                      PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val4 := 83;
                  end;
                end;
              end;
            end;
          end;
        end;
        close(ConfBuf10View);
        UINum17Index := ioresult;
        ShowErrorMessage('Imported '+LongStr(UILong4Word)+' entries', 1);
        TimeTermUtil('Remember your notes from PCPLUS could be copied to phone directory', 40, 1);
      end
      else
        ShowErrorMessage('File not found', 1);
    end;
  end;
  { Allocate the work area. }
  procedure PhoneImpAllocBufferDirectory;
  var Buf8: array[1..50] of byte;
    Val64: byte absolute Buf8;
    Temp49: TVariantFieldRec5;
    Buf9: array[1..2] of byte;
    Val65: byte absolute Buf9;
    Val66: byte;
    Temp50: TVariantFieldRec6;
    Temp51: TVariantFieldRec7;
    Temp52: file;
    Temp53: TDataFile absolute Temp52;
  begin
    FileFlag15Text := 'PHONE.CPF';
    if (ShowTermUtil3(FileFlag15Value, ' Enter Communiqu‚ 2.00 phone directory filename ', 0) and RunTermUI5(
  FileFlag15Value, 80, 1, 1)) then
    begin
      assign(Temp52, FileFlag15Text);
      reset(Temp52, 134);
      if (ioresult=0) then
      begin
        UILong4Index := 0;
  {$I+}      while ((not eof(Temp52)) and (PhonNum6Index<500)) do{$I-}
        begin
          read(Temp53, Temp51.Val61);
          UINum17Index := ioresult;
          if (Temp51.Val61<>0) then
          begin
            inc(UILong4Index);
            inc(PhonNum6Index);
            getmem(PhonBuf9Buffer[PhonNum6Index], 249);                 { Allocate the work area. }
            PInteger(PhonBuf9Buffer[PhonNum6Index])^ := 0;
            PhoneImpClearBuffer(PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val);
            with PDataView(PhonBuf9Buffer[PhonNum6Index])^.ItemField11 do
            begin
              ItemField := Temp51.Temp46;
              ItemField2 := Temp51.Temp47;
              ItemField3 := Temp50.Temp45;
              ItemCount := Temp50.Total3;
              ItemValue := Val66;
              ItemValue2 := Val65;
              ItemValue3 := Temp49.Val59;
              ItemValue4 := Temp49.Val60;
              ItemValue5 := (Val64 + 1);
            end;
          end;
        end;
        close(Temp52);
        UINum17Index := ioresult;
        ShowErrorMessage('Imported '+LongStr(UILong4Word)+' entries', 1);
      end
      else
        ShowErrorMessage('File not found', 1);
    end;
  end;
  { Read the next block. }
  procedure PhoneImpReadBlockDirectory10;
  var Idx6: integer;
    Num9: word absolute Idx6;
  begin
    FileFlag15Text := 'RC.DBF';
    if (ShowTermUtil3(FileFlag15Value, ' Enter RenCom Pro 2.00 phone directory filename ', 0) and RunTermUI5(
  FileFlag15Value, 80, 1, 1)) then
    begin
      UILong4Index := 0;
      assign(ConfBuf10View, FileFlag15Text);
      reset(ConfBuf10View, 1);
      seek(ConfBuf10View, 674);
      Idx6 := 1;
      while ((Idx6<>0) and (PhonNum6Index<500)) do
      begin
        blockread(ConfBuf10View, Temp48.Temp26, 155, Num9);
        if (Idx6<>0) then
        begin
          ConfNum7Index := 0;
          FileFlag15Value := 0;
          while (ConfNum7Word<24) do
          begin
            FileFlag15Text := FileFlag15Text+Temp48.Buf4[ConfNum7Index];
            inc(ConfNum7Index);
          end;
          FileFlag15Text := TrimRight(FileFlag15Text);
          if (FileFlag15Value<>0) then
          begin
            inc(UILong4Index);
            inc(PhonNum6Index);
            getmem(PhonBuf9Buffer[PhonNum6Index], 249);                 { Allocate the work area. }
            PInteger(PhonBuf9Buffer[PhonNum6Index])^ := 0;
            PhoneImpClearBuffer(PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val);
            with PDataView(PhonBuf9Buffer[PhonNum6Index])^.ItemField12 do
            begin
              ItemField4 := FileFlag15Text;
              ConfNum7Index := 0;
              FileFlag15Value := 0;
              while (ConfNum7Word<20) do
              begin
                FileFlag15Text := FileFlag15Text+Temp48.Buf4[(ConfNum7Index + 25)];
                inc(ConfNum7Index);
              end;
              ItemField5 := TrimRight(FileFlag15Text);
              ConfNum7Index := 0;
              FileFlag15Value := 0;
              while (ConfNum7Word<6) do
              begin
                FileFlag15Text := FileFlag15Text+Temp48.Buf4[(ConfNum7Index + 44)];
                inc(ConfNum7Index);
              end;
              ItemCount2 := StrUtilParseNumber(FileFlag15Text);
              ConfNum7Index := 0;
              FileFlag15Value := 0;
              while (ConfNum7Word<20) do
              begin
                FileFlag15Text := FileFlag15Text+Temp48.Buf4[(ConfNum7Index + 99)];
                inc(ConfNum7Index);
              end;
              ItemField6 := TrimRight(FileFlag15Text);
              ItemValue6 := Temp48.Val31;
              ItemValue7 := StrUtilParseNumber(Temp48.Temp31);
              ItemValue8 := StrUtilParseNumber(Temp48.Temp32);
            end;
          end;
        end;
      end;
      close(ConfBuf10View);
      ShowErrorMessage('Imported '+LongStr(UILong4Word)+' entries', 1);
    end;
  end;
  { BBSlist settings and help. }
  procedure PhoneImpAllocBufferName;
  begin
    OpenWindow((CentreColValue - 36), 7, (CentreColValue + 36), 19, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Import from definable BBSlist ');
    MainFlag18Value := ConfFlag33Value;
    WriteAt(0, 9, 'Ã'+RepeatChar(196, 71)+'´');
    ProcessWindows(22, 1, 22, 8, 179);
    PutCellChar(22, 0, 209);
    PutCellChar(22, 9, 193);
    MainFlag18Value := ConfFlag35Value;
    WriteAt(2, 1, 'Start converting');
    WriteAt(2, 2, 'Filename');
    WriteAt(2, 3, 'Name     start/stop');
    WriteAt(2, 4, 'Number   start/stop');
    WriteAt(2, 5, 'Baud     start/stop');
    WriteAt(2, 6, 'Comment1 start/stop');
    WriteAt(2, 7, 'Comment2 start/stop');
    WriteAt(2, 8, 'Password start/stop');
    WriteAt(2, 10, 'If start or stop is 0 field will be skipped');
    WriteAt(2, 11, 'A line starts at 1 and ends at 255, both positions will be included');
    ConfFlag52Value := 1;
    FileFlag16Text := 'DK-BBS.TXT';
    WriteColourAt(24, 2, ConfFlag36Value, FileFlag16Text);
    repeat
      MainFlag18Value := ConfFlag36Value;
      for ConfNum8Index := 1 to 6 do
      begin
        WriteAt(26, (ConfNum8Index + 2), NumberField(DialFlag32Buffer[ConfNum8Index].f, 3));
        WriteAt(34, (ConfNum8Index + 2), NumberField(PhonFlag15Buffer[ConfNum8Index].f, 3));
      end;
      SetHelpTopic('PHONEBOO.HLP', '^hBBSlist^n');                      { Select help for this screen. }
      HelpBuf4Ptr := @ShowContextHelp;
      LastKeyIndex := PickItem(1, 8, ConfFlag52Value, ConfFlag39Value, 1, 21, 0);
      if (LastKeyIndex<>27) then
      begin
        case ConfFlag52Value of
          1:
          begin
            ConfNum7Index := 0;
            assign(DialBuf39File, FileFlag16Text);
            {$I+}settextbuf(DialBuf39File, HelpBuf8Value, 4096); {$I-}
            reset(DialBuf39File);
            if (ioresult=0) then
            begin
  {$I+}            while ((not eof(DialBuf39File)) and ((PhonNum6Index<500) and (maxavail>8192))) do{$I-}
              begin
                {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
                if (FileFlag15Value<>0) then
                begin
                  inc(ConfNum7Index);
                  inc(PhonNum6Index);
                  getmem(PhonBuf9Buffer[PhonNum6Index], 249);
                  PInteger(PhonBuf9Buffer[PhonNum6Index])^ := 0;
                  PhoneImpClearBuffer(PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val);
                  if ((InfoFlag116Value<>0) and (InfoFlag116Value<>0)) then
                    PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp2 := TrimRight(copy(FileFlag15Text, InfoFlag116Value, ((
  InfoFlag117Value - InfoFlag116Value) + 1)));
                  if ((InfoFlag118Value<>0) and (InfoFlag118Value<>0)) then
                    PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp4 := TrimRight(copy(FileFlag15Text, InfoFlag118Value, ((
  InfoFlag119Value - InfoFlag118Value) + 1)));
                  if ((InfoFlag122Value<>0) and (InfoFlag122Value<>0)) then
                    PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp9 := TrimRight(copy(FileFlag15Text, InfoFlag122Value, ((
  InfoFlag123Value - InfoFlag122Value) + 1)));
                  if ((InfoFlag124Value<>0) and (InfoFlag124Value<>0)) then
                    PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp11 := TrimRight(copy(FileFlag15Text, InfoFlag124Value, (
  (InfoFlag125Value - InfoFlag124Value) + 1)));
                  if ((PhonFlag16Value<>0) and (PhonFlag16Value<>0)) then
                    PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp7 := TrimRight(copy(FileFlag15Text, PhonFlag16Value, ((
  PhonFlag17Value - PhonFlag16Value) + 1)));
                  if ((InfoFlag120Value<>0) and (InfoFlag120Value<>0)) then
                  begin
                    FileFlag15Text := copy(FileFlag15Text, InfoFlag120Value, ((InfoFlag121Value - InfoFlag120Value) + 1));
                    if (pos('12', FileFlag15Text)<>0) then
                      PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 1200
                    else
                    begin
                      if (pos('24', FileFlag15Text)<>0) then
                        PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 2400
                      else
                      begin
                        if (pos('48', FileFlag15Text)<>0) then
                          PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 4800
                        else
                        begin
                          if (pos('96', FileFlag15Text)<>0) then
                            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 9600
                          else
                          begin
                            if (pos('14', FileFlag15Text)<>0) then
                              PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 14400
                            else
                            begin
                              if (pos('16', FileFlag15Text)<>0) then
                                PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 16800
                              else
                              begin
                                if (pos('19', FileFlag15Text)<>0) then
                                  PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := 19200;
                              end;
                            end;
                          end;
                        end;
                      end;
                    end;
                    if (PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2=0) then
                      PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := ConfLong2Count;
                  end;
                end;
              end;
              close(DialBuf39File);
              UINum17Index := ioresult;
              if (PhonNum6Index>=500) then
                ShowErrorMessage('Phonebook is full, not all imported', 1)
              else
                ShowErrorMessage('Imported '+LongStr(ConfNum7Word)+' entries', 1);
              LastKeyIndex := 27;
            end
            else
            begin
              ShowErrorMessage('File not found', 1);
              LastKeyIndex := 0;
            end;
          end;
          2:
          begin
            HelpFlagValue := 1;
            ConfNum8Index := GetTermUtil(24, 2, 46, FileFlag16Text);
            HelpFlagValue := 0;
            if RunTermUI5(FileFlag16Value, 46, 1, 1) then;
            WriteAt(24, 2, PadRight(FileFlag16Text, 46));
          end;
          3..8:
          begin
            ConfNum8Index := DrawWinPick3(26, ConfFlag52Value, ConfFlag36Value, ConfFlag38Value, 3, 255,
  DialFlag32Buffer[(ConfFlag52Value - 2)].f);
            ConfNum8Index := DrawWinPick3(34, ConfFlag52Value, ConfFlag36Value, ConfFlag38Value, 3, 255,
  PhonFlag15Buffer[(ConfFlag52Value - 2)].f);
            for ConfNum8Index := 1 to 5 do
            begin
              if (DialFlag32Buffer[ConfNum8Index].f>PhonFlag15Buffer[ConfNum8Index].f) then
                PhonFlag15Buffer[ConfNum8Index].f := DialFlag32Buffer[ConfNum8Index].f;
            end;
            if ((InfoFlag117Value - InfoFlag116Value)>29) then
              InfoFlag117Value := ((InfoFlag116Value + 31) - 2);
            if ((InfoFlag119Value - InfoFlag118Value)>23) then
              InfoFlag119Value := ((InfoFlag118Value + 25) - 2);
            if ((InfoFlag121Value - InfoFlag120Value)>11) then
              InfoFlag121Value := (InfoFlag120Value + 10);
            if ((InfoFlag123Value - InfoFlag122Value)>39) then
              InfoFlag123Value := ((InfoFlag122Value + 41) - 2);
            if ((InfoFlag125Value - InfoFlag124Value)>39) then
              InfoFlag125Value := ((InfoFlag124Value + 41) - 2);
          end;
        end;
        if (ConfFlag52Value<>1) then
          LastKeyIndex := 0;
      end;
    until (LastKeyIndex=27);
    CloseWindow;
  end;
  { Allocate the work area. }
  procedure PhoneImpAllocBuffer;
  var Val62: byte;
    Temp54: TStr80;
    Temp55: string absolute Temp54;
    Temp56: TStr25;
    Temp57: string absolute Temp56;
    Val67: byte absolute Temp56;
  begin
    if (PhonNum6Index<>500) then
    begin
      inc(PhonNum6Index);
      getmem(PhonBuf9Buffer[PhonNum6Index], 249);
      PInteger(PhonBuf9Buffer[PhonNum6Index])^ := 0;
      PhoneImpClearBuffer(PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val);
      with PDataView(PhonBuf9Buffer[PhonNum6Index])^.ItemField13 do
      begin
        ItemField7 := copy(ReplaceChars(StrUtilCopyText4(FileFlag15Text, 3), [95], 32), 1, 30);
        Temp54 := copy(ReplaceChars(StrUtilCopyText4(FileFlag15Text, 6), [95], 32), 1, 25);
        if TermUtilFindText3(Temp55, Val62) then
        begin
          delete(Temp55, 1, UserBuf38Buffer[Val62].f);
          Temp54 := PString(@UserBuf39Buffer[Val62].f)^+Temp55;
        end
        else
          ItemValue10 := 4;
        ItemField8 := copy(Temp55, 1, 25);
        ItemCount3 := StrUtilParseNumber(StrUtilCopyText4(FileFlag15Text, 7));
        DispatchConfig(ConfFlag53Value, ItemValue9);
        Temp56 := UtilBuf7Text+':'+UtilBuf8Text+'/'+NodeBufText;
        if (UtilBuf9Text<>'0') then
          Temp56 := Temp57+'.'+UtilBuf9Text;
        Temp56 := PadRight(Temp57, 16);
        if (Val67>16) then
          Temp56 := copy(Temp57, (Val67 - 15), 10);
        FileFlag16Text := Temp57+ReplaceChars(StrUtilCopyText4(FileFlag15Text, 5), [95], 32);
        ItemField9 := TrimRight(copy(FileFlag16Text, 1, 41));
        FileFlag16Text := ReplaceChars(StrUtilCopyText4(FileFlag15Text, 4), [95], 32)+', '+StrUtilCopyText4(
  FileFlag15Text, 8)+' '+StrUtilCopyText4(FileFlag15Text, 9)+' '+StrUtilCopyText4(
  FileFlag15Text, 10)+' '+StrUtilCopyText4(FileFlag15Text, 11)+' '+StrUtilCopyText4(FileFlag15Text, 12);
        ItemField10 := TrimRight(copy(FileFlag16Text, 1, 41));
      end;
    end;
  end;
  { Window for Nodelist import. }
  procedure ShowPhoneImpPhonebook(Val68: byte);
  begin
    reset(DialBuf39File);
    OpenWindow((CentreColValue - 38), 7, (CentreColValue + 38), 15, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Nodelist import ');
    UtilBuf7View := LongStr(InfoNum17Word);
    UtilBuf8View := '0';
    NodeBufView := '0';
    MainFlag18Value := ConfFlag35Value;
    UILong4Index := 0;
  {$I+}  while ((not eof(DialBuf39File)) and ((PhonNum6Index<500) and (maxavail>8192))) do{$I-}
    begin
      FormatTermUtilHost(Val68);
      if (FileFlag15Value<>0) then
      begin
        inc(UILong4Index);
        PhoneImpAllocBuffer;
        {$I+}writeln(copy(ReplaceChars(StrUtilCopyText4(FileFlag15Text, 3), [95], 32), 1, 30)); {$I-}
      end;
    end;
    if (PhonNum6Index>=500) then
      ShowErrorMessage('Phonebook is full, not all imported', 1)
    else
      ShowErrorMessage('Imported '+LongStr(UILong4Word)+' entries', 1);
    close(DialBuf39File);
    UINum17Index := ioresult;
    CloseWindow;
  end;
  { Save the screen for the dialogue. }
  procedure ShowPhoneImpKey(QC: TStr128; QA: byte; Val68: byte);
  var uQC: TDataView absolute QC;
  begin
    reset(DialBuf39File);
    OpenWindow((CentreColValue - 38), 7, (CentreColValue + 38), 10, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Searching, any key to abort ');
    MainFlag18Value := ConfFlag35Value;
    NodeNum2Flag := FormatTermUtil2(uQC.Temp, ImpoNumBuffer3[ConfFlag46Value].f);
    WriteAt(2, 1, 'Searching for: '+QC);
    WriteAt(2, 2, 'Reading line :         Found :');
    InfoFlag169Value := 0;
    HostNum2Count := 0;
    LastKeyIndex := 0;
    UILong4Index := 0;
  {$I+}  while ((not eof(DialBuf39File)) and (((InfoFlag169Value=0) or (QA<>0)) and ((LastKeyIndex=0) and ((
  PhonNum6Index<500) and (maxavail>8192)))))
  do{$I-}
    begin
      if ((HostNum2Count mod 100)=0) then
      begin
        WriteAt(16, 2, NumberField(HostNum2Count, 7));
        WriteAt(32, 2, NumberField(UILong4Word, 5));
        if (KeyReady<>0) then
          LastKeyIndex := ReadKeyCode;
      end;
      FormatTermUtilHost(Val68);
      if (NodeNum2Value<>0) then
      begin
        if GetTermUtil5 then
        begin
          inc(UILong4Index);
          InfoFlag169Value := 1;
          PhoneImpAllocBuffer;
        end;
      end
      else
      begin
        if ((FileFlag15Value<>0) and (pos(QC, UpperString(FileFlag15Text))<>0)) then
        begin
          inc(UILong4Index);
          InfoFlag169Value := 1;
          PhoneImpAllocBuffer;
        end;
      end;
    end;
    close(DialBuf39File);
    UINum17Index := ioresult;
    if (InfoFlag169Value<>0) then
    begin
      if (QA=0) then
        ShowErrorMessage('Found '+copy(ReplaceChars(StrUtilCopyText4(FileFlag15Text, 3), [95], 32), 1, 30), 1)
      else
        ShowErrorMessage('Imported '+LongStr(UILong4Word)+' entries', 1);
    end
    else
      ShowErrorMessage('Could not find anything', 1);
    CloseWindow;
  end;
  { Check the file operation. }
  procedure PhoneImpAssignFilePrinter;
  begin
    FileFlag15Text := 'PROFILES.TXT';
    if ShowTermUtil3(FileFlag15Value, ' Export to file or PRN for printer ', 0) then
    begin
      assign(DialBuf39File, FileFlag15Text);
      rewrite(DialBuf39File);
      if (ioresult=0) then
      begin
        ShowTermUtil('Exporting');
        {$I+}writeln(DialBuf39File, CentreText(' This list has been exported from Terminate version '+BlankFieldText, 40));
  {$I-}
        {$I+}writeln(DialBuf39File, RepeatChar(SetuFlag23Value, 79)+#13#10); {$I-}
        {$I+}writeln(DialBuf39File, 'Location  : '+InfoBuf184Text); {$I-}
        {$I+}writeln(DialBuf39File, 'Phone #   : '+UserBuf28Text+#13#10); {$I-}
        {$I+}writeln(DialBuf39File, RepeatChar(SetuFlag23Value, 79)+#13#10); {$I-}
        for ConfNum7Index := 1 to 10 do
        begin
          {$I+}writeln(DialBuf39File, 'Profile   : ', ConfNum7Word, #13#10); {$I-}
          {$I+}writeln(DialBuf39File, 'Name      : '+PString(@UserBuf24Buffer[ConfNum7Index].f)^); {$I-}
          {$I+}writeln(DialBuf39File, 'Password  : '+PString(@UserBuf26Buffer[ConfNum7Index].f)^); {$I-}
          {$I+}writeln(DialBuf39File, 'Prg.Pwd   : '+PString(@UserNum2Buffer[ConfNum7Index].f)^); {$I-}
          {$I+}writeln(DialBuf39File, 'Address   : '+FormatTermUtil3(ImpoNumBuffer[ConfNum7Index].f)); {$I-}
          {$I+}writeln(DialBuf39File, 'Comment   : '+PString(@UserBuf27Buffer[ConfNum7Index].f)^); {$I-}
          {$I+}writeln(DialBuf39File, 'Callback  : '+PString(@UserBuf29Buffer[ConfNum7Index].f)^+#13#10); {$I-}
          {$I+}writeln(DialBuf39File, RepeatChar(SetuFlag23Value, 79)+#13#10); {$I-}
        end;
        {$I+}writeln(DialBuf39File); {$I-}
        close(DialBuf39File);
        UINum17Index := ioresult;
        CloseWindow;
      end;
    end;
  end;
  { Allocate the work area. }
  procedure PhoneImpAllocBufferName2;
  begin
    FileFlag15Text := PhonBuf15Text+'.TXT';
    if (ShowTermUtil3(FileFlag15Value, ' Enter name of Terminate commafile ', 0) and RunTermUI5(FileFlag15Value, 80, 1,
  1)) then
    begin
      assign(DialBuf39File, FileFlag15Text);
      reset(DialBuf39File);
      if (ioresult=0) then
      begin
  {$I+}      while ((not eof(DialBuf39File)) and ((PhonNum6Index<500) and (maxavail>8192))) do{$I-}
        begin
          {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
          if ((FileFlag15Value<>0) and (not (UIFlag43Value in [37, 59]))) then
          begin
            inc(PhonNum6Index);
            getmem(PhonBuf9Buffer[PhonNum6Index], 249);
            PInteger(PhonBuf9Buffer[PhonNum6Index])^ := 0;
            PhoneImpClearBuffer(PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val);
            StrUtilCopyText(PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp2, StrUtilCopyText5(FileFlag15Text, 1), 30);
            StrUtilCopyText(PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp4, StrUtilCopyText5(FileFlag15Text, 2), 25);
            StrUtilCopyText(PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp7, StrUtilCopyText5(FileFlag15Text, 5), 24);
            StrUtilCopyText(PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp9, StrUtilCopyText5(FileFlag15Text, 6), 40);
            StrUtilCopyText(PDataView(PhonBuf9Buffer[PhonNum6Index])^.Temp11, StrUtilCopyText5(FileFlag15Text, 7), 40);
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := StrUtilParseNumber(StrUtilCopyText5(FileFlag15Text, 3));
            InfoFlag169Value := 1;
            for ConfNum7Index := 1 to 15 do
            begin
              if (PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2=BaudRatesBuffer[ConfNum7Index]) then
                InfoFlag169Value := 0;
            end;
            if (InfoFlag169Value<>0) then
              PDataView(PhonBuf9Buffer[PhonNum6Index])^.Total2 := ConfLong2Count;
            FileFlag16Text := StrUtilCopyText5(FileFlag15Text, 4);
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val5 := StrUtilParseNumber(FidoFlag13Ch);
            if (not (PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val5 in [5..8])) then
              PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val5 := ConfFlag55Value;
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val4 := PhonFlag18Value;
            if (not (PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val4 in [69, 77..79, 83])) then
              PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val4 := ConfFlag57Value;
            PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val6 := StrUtilParseNumber(PhonBuf13Ch);
            if (not (PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val6 in [1..2])) then
              PDataView(PhonBuf9Buffer[PhonNum6Index])^.Val6 := ConfFlag56Value;
          end;
        end;
        close(DialBuf39File);
        UINum17Index := ioresult;
      end;
    end;
  end;
  { Check the file operation. }
  procedure PhoneImpAssignFilePrinter2;
  begin
    FileFlag15Text := PhonBuf15Text+'.TXT';
    if ShowTermUtil3(FileFlag15Value, ' Export to file or PRN for printer ', 0) then
    begin
      assign(DialBuf39File, FileFlag15Text);
      rewrite(DialBuf39File);
      if (ioresult=0) then
      begin
        ShowTermUtil('Exporting');
        {$I+}writeln(DialBuf39File, '; Commafile exported by Terminate'); {$I-}
        {$I+}writeln(DialBuf39File, '; Format: "Name","Number","Baud","COM","Password","Comment 1",Comment 2"'#13#10);
  {$I-}
        for ConfNum7Word := 1 to PhonNum6Word do
        begin
          {$I+}writeln(DialBuf39File, '"'+PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp3+'","'+PDataView(
  PhonBuf9Buffer[ConfNum7Index])^.Temp5+'","'+LongStr(PDataView(
  PhonBuf9Buffer[ConfNum7Index])^.Total2)+'","'+LongStr(PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val5)+PDataView(
  PhonBuf9Buffer[ConfNum7Index])^.Temp6+LongStr(PDataView(
  PhonBuf9Buffer[ConfNum7Index])^.Val6)+'","'+PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp8+'","'+PDataView(
  PhonBuf9Buffer[ConfNum7Index])^.Temp10+'","'+PDataView(
  PhonBuf9Buffer[ConfNum7Index])^.Temp12+'"'); {$I-}
        end;
        {$I+}writeln(DialBuf39File); {$I-}
        close(DialBuf39File);
        UINum17Index := ioresult;
        CloseWindow;
      end;
    end;
  end;
  { Window for Import/Export menu. }
  procedure PhoneImpAssignFilePhonebook;
  var Idx6: integer;
    Num9: word absolute Idx6;
    Idx7: integer;
    Num10: word absolute Idx7;
    Val69: byte;
  begin
    FileFlag15Text := '1';
    if (ShowTermUtil2(FileFlag15Value, 'First entry', 12, ConfigCharsView)<>13) then exit;
    Idx6 := StrUtilParseNumber(FileFlag15Text);
    FileFlag15Text := LongStr(PhonNum6Index);
    if (ShowTermUtil2(FileFlag15Value, 'Last entry', 12, ConfigCharsView)<>13) then exit;
    Idx7 := StrUtilParseNumber(FileFlag15Text);
    Val69 := ConfirmChoice('Only tagged entries ?', 0, 0);
    ConfNum7Index := ShowDialogs('Export phonebook', 'Textfile', 'Printer (PRN)', 3, 1);
    if (ConfNum7Word<3) then
    begin
      if (ConfNum7Index=1) then
        FileFlag15Text := PhonBuf15Text+'.LST'
      else
        FileFlag15Text := 'PRN';
      if ((ConfNum7Index=2) or ((ConfNum7Index=1) and ShowTermUtil3(FileFlag15Value,
  ' Export to file or PRN for printer ', 0))) then
      begin
        ConfNum8Index := ShowDialogs('Limit export', 'All information', 'Max 80 chars', 3, 1);
        if (ConfNum8Index<>3) then
        begin
          assign(DialBuf39File, FileFlag15Text);
          rewrite(DialBuf39File);
          if (ioresult=0) then
          begin
            if (ConfNum7Index=1) then
              ShowTermUtil('Exporting')
            else
              ShowTermUtil('Printing');
            writeln(DialBuf39File, CentreText(' This list has been exported from Terminate version '+BlankFieldText, 40));
            writeln(DialBuf39File, #13#10+CentreText(PhonBuf6Text, 40)+#13#10);
            for ConfNum7Word := Num9 to Num10 do
            begin
              if ((Val69=0) or ((Val69<>0) and (PInteger(PhonBuf9Buffer[ConfNum7Index])^<>0))) then
              begin
                if (ConfNum8Index=1) then
                  writeln(DialBuf39File, TrimRight(PadRight(PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp3, 31)+' '+
  PadRight(PDataView(
  PhonBuf9Buffer[ConfNum7Index])^.Temp5, 25)+' '+PadRight(LongStr(PDataView(PhonBuf9Buffer[ConfNum7Index])^.Total2), 7)+
  ' '+PadRight(PDataView(
  PhonBuf9Buffer[ConfNum7Index])^.Temp10, 41)+' '+PadRight(PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp12, 41)+
  PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp8))
                else
                  writeln(DialBuf39File, TrimRight(PadRight(copy(PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp3, 1, 20),
  21)+PadRight(PDataView(
  PhonBuf9Buffer[ConfNum7Index])^.Temp5, 26)+PadRight(LongStr(PDataView(PhonBuf9Buffer[ConfNum7Index])^.Total2), 7)+' '+
  PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp8));
              end;
            end;
            writeln(DialBuf39File);
            writeln(DialBuf39File, CentreText('Exported '+LongStr(PhonNum6Index)+' entries', 40));
            close(DialBuf39File);
            UINum17Index := ioresult;
            CloseWindow;
            if (UINum17Index<>0) then
              ShowErrorMessage(FormatDialogsError(UINum17Index), 1);
          end;
        end;
      end;
    end;
  end;
begin
  OpenWindow((ScreenColsValue - 45), 2, (ScreenColsValue - 2), 23, ConfFlag33Value, ConfFlag35Value, 3, 2,
  ConfFlag34Value, ' Import/Export menu ');
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 1, 'Import ³ Telix phonebook       3.1x/3.2x');
  WriteAt(2, 2, 'Import ³ Qmodem phonebook           4.3x');
  WriteAt(2, 3, 'Import ³ Qmodem phonebook           5.0x');
  WriteAt(2, 4, 'Import ³ Qmodem Pro phonebook  1.00/1.5x');
  WriteAt(2, 5, 'Import ³ TeleMate phonebook    3.10/4.00');
  WriteAt(2, 6, 'Import ³ FrontDoor user-profiles    2.xx');
  WriteAt(2, 7, 'Import ³ FrontDoor phonebook        2.xx');
  WriteAt(2, 8, 'Import ³ Procomm phonebook         2.4.x');
  WriteAt(2, 9, 'Import ³ PCPLUS phonebook           1.00');
  WriteAt(2, 10, 'Import ³ PCPLUS phonebook           2.0x');
  WriteAt(2, 11, 'Import ³ Procomm+ for Windows       1.00');
  WriteAt(2, 12, 'Import ³ Communiqu‚                 2.10');
  WriteAt(2, 13, 'Import ³ RenCom Pro                 2.00');
  WriteAt(2, 14, 'Import ³ Definable BBSlist');
  WriteAt(2, 15, 'Import ³ Nodelist segment');
  WriteAt(2, 16, 'Import ³ Find/import nodes from nodelist');
  WriteAt(2, 17, 'Import ³ Commafile');
  WriteAt(2, 18, 'Export ³ Commafile');
  WriteAt(2, 19, 'Export ³ Phonebook to printer/textfile');
  WriteAt(2, 20, 'Export ³ Userprofiles to textfile');
  WriteAt(9, 0, ConfFlag3Ch);
  WriteAt(9, 21, ConfFlag4Ch);
  ColourRect(9, 0, 9, 21, ConfFlag33Value);
  SetHelpTopic('PHONEBOO.HLP', '^bI^n');                                { Select help for this screen. }
  repeat
    HelpBuf4Ptr := @ShowContextHelp;
    LastKeyIndex := PickItem(1, 20, InfoFlag164Value, ConfFlag39Value, 1, 8, 0);
    if (LastKeyIndex<>27) then
    begin
      if ((InfoFlag164Value<=10) and (PhonNum6Index>=500)) then
        ShowErrorMessage('Phonebook is full', 1)
      else
      begin
        case InfoFlag164Value of
          1:
            PhoneImpReadBlockDirectory;
          2:
            PhoneImpReadBlockDirectory2;
          3:
            PhoneImpReadBlockDirectory3;
          4:
            PhoneImpReadBlockDirectory4;
          5:
            PhoneImpReadBlockDirectory5;
          6:
            PhoneImpReadBlockUser;
          7:
            PhoneImpReadBlockDirectory6;
          8:
            PhoneImpReadBlockDirectory7;
          9:
            PhoneImpReadBlockDirectory8;
          10:
            PhoneImpReadBlockDirectory9;
          11:
          begin
            OpenWindow((CentreColValue - 36), 7, (CentreColValue + 36), 19, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Procomm Plus for Windows 1.00 ');
            WriteAt(2, 2, 'In Windows 3.1 you must install Generic / Text Only as a printer.');
            WriteAt(2, 3, 'Start Procomm+ for Windows. Open the phonebook.');
            WriteAt(2, 4, 'Choose File / Print (Ctrl-L).');
            WriteAt(2, 5, 'Choose Print to file, Choose Generic / Text only as printer (Setup).');
            WriteAt(2, 6, 'Press OK, Enter a filename (EXPORT.DIR).');
            WriteAt(2, 7, 'Start Terminate and press Alt-D,I,Import defineable BBS-list');
            WriteAt(2, 8, 'Enter values, Name 1,26  Number 27,51  Baud 53,58');
            WriteAt(2, 9, 'The passwords are not exported by Procomm. Sorry but it would take');
            WriteAt(2, 10, 'to long guessing the structure. Please send any sourcecodes you have.');
            LastKeyIndex := ReadKeyCode;
            ScanWinPick;
            CloseWindow;
          end;
          12:
            PhoneImpAllocBufferDirectory;
          13:
            PhoneImpReadBlockDirectory10;
          14:
            PhoneImpAllocBufferName;
          15:
          begin
            FileFlag15Text := TermUtilFindFile2(1);
            WinPickCopyText(TermUtilFindFile2(3));
            WinPickCopyText(TermUtilFindFile2(2));
            if (ShowTermUtil3(FileFlag15Value, ' Enter filename of nodelist segment ('#24') ', 0) and RunTermUI5(
  FileFlag15Value, 45, 1, 1)) then
            begin
              assign(DialBuf39File, FileFlag15Text);
              {$I+}settextbuf(DialBuf39File, HelpBuf8Value, 4096); {$I-}
              reset(DialBuf39File);
              if (ioresult=0) then
              begin
                close(DialBuf39File);
                UINum17Index := ioresult;
                ShowPhoneImpPhonebook(ConfirmChoice('Skip mailonly systems ?', 0, 0));
              end;
            end;
            LastKeyIndex := 0;
          end;
          16:
          begin
            FileFlag15Text := TermUtilFindFile2(1);
            WinPickCopyText(TermUtilFindFile2(3));
            WinPickCopyText(TermUtilFindFile2(2));
            if (ShowTermUtil3(FileFlag15Value, ' Enter filename of nodelist ('#24') ', 0) and RunTermUI5(FileFlag15Value,
  45, 1, 1)) then
            begin
              assign(DialBuf39File, FileFlag15Text);
              {$I+}settextbuf(DialBuf39File, HelpBuf8Value, 4096); {$I-}
              reset(DialBuf39File);
              if (ioresult=0) then
              begin
                close(DialBuf39File);
                UINum17Index := ioresult;
                FileFlag15Value := 0;
                if ShowTermUtil3(FileFlag15Value, ' Search for ? (String or nodenumber) ', 0) then
                  ShowPhoneImpKey(FileFlag15Text, byte((ConfirmChoice('Only import first found ?', 0, 0)=0)),
  ConfirmChoice(
  'Skip mailonly systems ?', 0, 0));
              end;
            end;
            LastKeyIndex := 0;
          end;
          17:
            PhoneImpAllocBufferName2;
          18:
            PhoneImpAssignFilePrinter2;
          19:
            PhoneImpAssignFilePhonebook;
          20:
            PhoneImpAssignFilePrinter;
        end;
      end;
      PhonBuf8Index := PhonNum6Index;
      ScanWinPick;
    end;
  until (LastKeyIndex=27);
  LastKeyIndex := 0;
  CloseWindow;
end;
end.
