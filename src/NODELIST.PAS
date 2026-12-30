{ Nodelist / outbound / PKT bundling. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit NodeList;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function NodeListExpandPath(Arg: integer): string;
function NodeListExpandPath3(Arg: TByteArray8): TStr79;
function NodeListExpandPath2(Arg: TByteArray8): TStr79;
procedure RunNodeList2(Arg: byte);
function ShowNodeList: byte;
function RunNodeList3(var Arg2; var Arg3; var Arg4; var Arg5; var Arg6; Arg7: byte; Arg8: string; Arg: integer): boolean;
implementation
uses CdPlayer, Dialogs, TermUtil, FileUtil, PhoneIO, WinPick, KeyInput, Windows, StrUtil, HexTools, OpCrt;
type
  TBlock21=record case byte of 0: (f: byte); 1: (x: array[1..21] of byte) end;
  TBlock212=record case byte of 0: (f: integer); 1: (x: array[1..21] of byte) end;
  TBlock213=record case byte of 0: (f: longint); 1: (x: array[1..21] of byte) end;
  TBlock214=record case byte of 0: (f: TStr3); 1: (x: array[1..21] of byte) end;
  TBlock215=record case byte of 0: (f: word); 1: (x: array[1..21] of byte) end;
  TBlock216=record case byte of 0: (f: TByteArray8); 1: (x: array[1..21] of byte) end;
  TBlock26=record case byte of 0: (f: byte); 1: (x: array[1..26] of byte) end;
  TBlock31=record case byte of 0: (f: byte); 1: (x: array[1..31] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Idx: integer);
    1: (Buf2: array[1..3095] of TBlock215);
    2: (Val: byte);
    3: (Buf3: array[0..19] of byte);
    4: (Buf4: array[1..3095] of TBlock216);
    5: (Buf5: array[1..3095] of TBlock21);
    6: (Buf6: array[1..3095] of TBlock212);
    7: (Buf7: array[1..3095] of TByteArray21);
    8: (Filler: array[1..1] of byte; Val2: byte);
    9: (Filler2: array[1..2] of byte; Idx2: integer);
    10: (Filler3: array[1..2] of byte; Buf8: array[1..3095] of TBlock215);
    11: (Filler4: array[1..2] of byte; Buf9: array[1..3095] of TBlock212);
    12: (Filler5: array[1..4] of byte; Idx3: integer);
    13: (Filler6: array[1..4] of byte; Buf10: array[1..3095] of TBlock215);
    14: (Filler7: array[1..4] of byte; Buf11: array[1..3095] of TBlock212);
    15: (Filler8: array[1..6] of byte; Idx4: integer);
    16: (Filler9: array[1..6] of byte; Buf12: array[1..3094] of TBlock215);
    17: (Filler10: array[1..6] of byte; Buf13: array[1..3094] of TBlock212);
    18: (Filler11: array[1..8] of byte; Buf14: array[1..3094] of TBlock21);
    19: (Filler12: array[1..8] of byte; Buf15: array[1..3094] of TBlock214);
    20: (Filler13: array[1..10] of byte; Val3: byte);
    21: (Filler14: array[1..12] of byte; Buf16: array[1..3094] of TBlock215);
    22: (Filler15: array[1..12] of byte; Buf17: array[1..3094] of TBlock212);
    23: (Filler16: array[1..14] of byte; Buf18: array[1..3094] of TBlock213);
    24: (Filler17: array[1..18] of byte; Buf19: array[1..3094] of TBlock21);
    25: (Filler18: array[1..19] of byte; Buf20: array[1..3094] of TBlock21);
    26: (Filler19: array[1..20] of byte; Buf21: array[1..3094] of TBlock21);
    27: (Filler20: array[1..33] of byte; Temp: TStr24);
    28: (Filler21: array[1..33] of byte; Temp2: string);
    29: (Filler22: array[1..77] of byte; Val4: byte);
    30: (Filler23: array[1..78] of byte; Temp3: string) end;
  TVariantFieldRec=record case word of 0: (Temp4: TByteArray43);
    1: (Buf22: array[1..44] of byte);
    2: (Filler24: array[1..26] of byte; Total: longint) end;
  TVariantFieldRec2=record case word of 0: (Temp5: TByteArray43);
    1: (Buf23: array[1..44] of byte);
    2: (Filler25: array[1..21] of byte; Val5: byte);
    3: (Filler26: array[1..26] of byte; Total2: longint);
    4: (Filler27: array[1..30] of byte; Temp6: TStr13);
    5: (Filler28: array[1..30] of byte; Val6: byte);
    6: (Filler29: array[1..40] of byte; Val7: byte) end;
  TVariantFieldRec3=record case word of 0: (Temp7: TByteArray43);
    1: (Buf24: array[1..44] of byte);
    2: (Filler30: array[1..26] of byte; Total3: longint);
    3: (Filler31: array[1..30] of byte; Temp8: TStr13);
    4: (Filler32: array[1..30] of byte; Val8: byte) end;
  TVariantFieldRec4=record case word of 0: (Temp9: string);
    1: (Val9: byte);
    2: (Buf25: array[1..256] of byte);
    3: (Filler33: array[1..1] of byte; Val10: byte) end;
  POctet=^byte;
  PString=^string;
  PDataView=^TDataView;
var
  FidoFlag14Buffer: array[0..65519] of byte absolute FidoFlag14;
  UserBuf38Buffer: array[0..2519] of TBlock26 absolute UserBuf38;
  UserBuf39Buffer: array[0..2519] of TBlock26 absolute UserBuf39;
  UserBuf40Buffer2: array[0..2519] of TBlock26 absolute UserBuf40;
  UserBuf41Buffer2: array[0..2519] of TBlock26 absolute UserBuf41;
  ModeBuf15Buffer: array[0..2112] of TBlock31 absolute ModeBuf15;
  PhonBuf9Buffer: array[0..16379] of pointer absolute PhonBuf9;
  NodeFlagValue: byte absolute NodeFlag;
  NodeFlag2Value: byte absolute NodeFlag2;
  NodeFlag3Value: byte absolute NodeFlag3;
  NodeFlag4Value: byte absolute NodeFlag4;
  NodeFlag5Value: byte absolute NodeFlag5;
  NodeFlag6Value: byte absolute NodeFlag6;
  HelpFlagValue: byte absolute HelpFlag;
  Val11: byte absolute FileMode;
  FidoFlag7Value: byte absolute FidoFlag7;
  FidoFlag8Value: byte absolute FidoFlag8;
  FidoFlag9Value: byte absolute FidoFlag9;
  NodeNumValue: byte absolute NodeNum;
  NodeBufValue: byte absolute NodeBuf;
  ConfFlag20Value: byte absolute ConfFlag20;
  ConfFlag21Value: byte absolute ConfFlag21;
  ConfFlag22Value: byte absolute ConfFlag22;
  ScreenColsValue: byte absolute ScreenCols;
  ScreenRowsValue: byte absolute ScreenRows;
  DialFlag15Value: byte absolute DialFlag15;
  HelpFlag2Value: byte absolute HelpFlag2;
  HelpFlag3Value: byte absolute HelpFlag3;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  ConfFlag39Value: byte absolute ConfFlag39;
  ConfFlag46Value: byte absolute ConfFlag46;
  InfoFlag107Value: byte absolute InfoFlag107;
  FidoBuf8Value: byte absolute FidoBuf8;
  NodeBuf2Value: byte absolute NodeBuf2;
  ConfFlag47Value: byte absolute ConfFlag47;
  HelpBuf8Value: byte absolute HelpBuf8;
  ConfNum7Value: byte absolute ConfNum7;
  ConfNum8Value: byte absolute ConfNum8;
  ConfFlag48Value: byte absolute ConfFlag48;
  InfoFlag169Value: byte absolute InfoFlag169;
  NodeNum2Value: byte absolute NodeNum2;
  FileFlag15Value: byte absolute FileFlag15;
  UIFlag43Value: byte absolute UIFlag43;
  UIFlag44Value: byte absolute UIFlag44;
  ImpoFlag4Value: byte absolute ImpoFlag4;
  NodeFlag7Value: byte absolute NodeFlag7;
  NodeFlag8Value: byte absolute NodeFlag8;
  ImpoFlag5Value: byte absolute ImpoFlag5;
  ImpoNum2Value: byte absolute ImpoNum2;
  FileFlag16Value: byte absolute FileFlag16;
  InfoFlag170Value: byte absolute InfoFlag170;
  ImpoFlag6Value: byte absolute ImpoFlag6;
  NodeFlag9Value: byte absolute NodeFlag9;
  NodeBuf3Value: byte absolute NodeBuf3;
  StarFlag21Value: byte absolute StarFlag21;
  FidoNum8Value: byte absolute FidoNum8;
  MainFlag18Value: byte absolute MainFlag18;
  AllCharsView: TSB absolute AllChars;
  LastKeyIndex: integer absolute LastKey;
  PhonNum6Index: integer absolute PhonNum6;
  InfoNum17Index: integer absolute InfoNum17;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UILong4Index: integer absolute UILong4;
  UINum17Index: integer absolute UINum17;
  DosStatus: integer absolute DosError;                           { DOS result code }
  HostNum2Count: longint absolute HostNum2;
  NodeNum2Flag: boolean absolute NodeNum2;
  FidoLongPtr: pointer absolute FidoLong;
  PhonBuf9Ptr: pointer absolute PhonBuf9;
  UtilBuf7Text: string absolute UtilBuf7;
  UtilBuf8Text: string absolute UtilBuf8;
  NodeBufText: string absolute NodeBuf;
  UtilBuf9Text: string absolute UtilBuf9;
  ModeBuf16Text: string absolute ModeBuf16;
  InfoFlag170View: TStr79 absolute InfoFlag170;
  FidoBuf9View: TStr79 absolute FidoBuf9;
  FidoBuf10View2: TStr79 absolute FidoBuf10;
  NodeFlag9View: TStr79 absolute NodeFlag9;
  FidoBuf12View: TStr79 absolute FidoBuf12;
  FidoFlag9View: TStr8 absolute FidoFlag9;
  UserBuf37Text: string absolute UserBuf37;
  UserBuf39Text: string absolute UserBuf39;
  FidoBuf8Text: string absolute FidoBuf8;
  NodeBuf2Text: string absolute NodeBuf2;
  FileFlag15Text: string absolute FileFlag15;
  InfoFlag170Text: string absolute InfoFlag170;
  NodeFlag9Text: string absolute NodeFlag9;
  FidoBuf12Text: string absolute FidoBuf12;
  FidoFlag14Text: string absolute FidoFlag14;
  DialBuf39File: text absolute DialBuf39;
  ConfNum7Word: word absolute ConfNum7;
  ConfNum8Word: word absolute ConfNum8;
  UILong4Word: word absolute UILong4;
  ConfBuf11View: TByteArray43 absolute ConfBuf11;
  FidoNum8View: TByteArray8 absolute FidoNum8;
{$F+}
procedure DrawNodeList(Arg: byte); forward;
{ Extract the required part of the string. }
function NodeListExpandPath(Arg: integer): string;
begin
  if (Arg=InfoNum17Index) then
    NodeListExpandPath := AddBackslash(fexpand(UserBuf37Text))
  else
    NodeListExpandPath := AddBackslash(StripBackslash(fexpand(UserBuf37Text))+'.'+copy(HexWord(Arg), 2, 3));
end;
{ Extract the required part of the string. }
function NodeListExpandPath2(Arg: TByteArray8): TStr79;
var Temp10: TStr79;
  Temp11: string absolute Temp10;
  Temp12: TDataView absolute Arg;
begin
  if (Temp12.Idx=InfoNum17Index) then
    Temp10 := AddBackslash(fexpand(UserBuf37Text))
  else
    Temp10 := AddBackslash(StripBackslash(fexpand(UserBuf37Text))+'.'+copy(HexWord(Temp12.Idx), 2, 3));
  Temp10 := Temp11+HexWord(Temp12.Idx2)+HexWord(Temp12.Idx3);
  if (Temp12.Idx4<>0) then
    Temp10 := Temp11+'.PNT\0000'+HexWord(Temp12.Idx4);
  Temp10 := Temp11+'.';
  NodeListExpandPath2 := Temp11;
end;
{ Extract the required part of the string. }
function NodeListExpandPath3(Arg: TByteArray8): TStr79;
var Temp10: TStr79;
  Temp11: string absolute Temp10;
  Temp12: TDataView absolute Arg;
begin
  if (Temp12.Idx=InfoNum17Index) then
    Temp10 := AddBackslash(fexpand(UserBuf37Text))
  else
    Temp10 := AddBackslash(StripBackslash(fexpand(UserBuf37Text))+'.'+copy(HexWord(Temp12.Idx), 2, 3));
  if (Temp12.Idx4<>0) then
    Temp10 := Temp11+HexWord(Temp12.Idx2)+HexWord(Temp12.Idx3)+'.PNT\';
  NodeListExpandPath3 := Temp11;
end;
{ Allow for the current screen height. }
procedure DrawNodeList(Arg: byte);
var Val12: byte;
  Val13: byte;
  Val14: byte;
begin
  if (Arg<>0) then
  begin
    Val14 := 0;
    Val12 := (ScreenRowsValue - 2);
    Val13 := 2;
  end
  else
  begin
    Val14 := 1;
    Val13 := 23;
    Val12 := 14;
    ProcessWindows2(23, 2, 78, 15, ConfFlag35Value, 32);
  end;
  MainFlag18Value := ConfFlag36Value;
  UILong4Index := FidoFlag7Value;
  if (Val12<UILong4Word) then
    UILong4Index := Val12;
  for ConfNum8Word := 1 to UILong4Word do
  begin
    if (PDataView(FidoLongPtr)^.Buf21[ConfNum8Index].f<>0) then
      WriteAt((Val13 + 1), (Val14 + ConfNum8Index), 'Manual')
    else
      WriteAt(Val13, (Val14 + ConfNum8Index), NumberField(PDataView(FidoLongPtr)^.Buf2[ConfNum8Index].f, 4)+':'+LongStr(
  PDataView(
  FidoLongPtr)^.Buf8[ConfNum8Index].f)+'/'+LongStr(PDataView(FidoLongPtr)^.Buf10[ConfNum8Index].f)+'.'+LongStr(PDataView(
  FidoLongPtr)^.Buf12[ConfNum8Index].f));
    WriteAt((Val13 + 26), (Val14 + ConfNum8Index), NumberField(PDataView(FidoLongPtr)^.Buf16[ConfNum8Index].f, 5));
    WriteAt((Val13 + 32), (Val14 + ConfNum8Index), StrUtilCopyText3(PDataView(FidoLongPtr)^.Buf18[ConfNum8Index].f, 11));
    FileFlag15Text := 'תתתתתתת';
    if ((PDataView(FidoLongPtr)^.Buf19[ConfNum8Index].f and NodeFlag6Value)=NodeFlag6Value) then
      UIFlag43Value := 73;
    if ((PDataView(FidoLongPtr)^.Buf19[ConfNum8Index].f and NodeFlag4Value)=NodeFlag4Value) then
      UIFlag44Value := 82;
    if ((PDataView(FidoLongPtr)^.Buf19[ConfNum8Index].f and NodeFlag2Value)=NodeFlag2Value) then
      ImpoFlag4Value := 67;
    if ((PDataView(FidoLongPtr)^.Buf19[ConfNum8Index].f and NodeFlag3Value)=NodeFlag3Value) then
      NodeFlag7Value := 72;
    if ((PDataView(FidoLongPtr)^.Buf19[ConfNum8Index].f and NodeFlagValue)=NodeFlagValue) then
      NodeFlag8Value := 70;
    if ((PDataView(FidoLongPtr)^.Buf19[ConfNum8Index].f and NodeFlag5Value)=NodeFlag5Value) then
      ImpoFlag5Value := 68;
    if (copy(PString(@PDataView(FidoLongPtr)^.Buf14[ConfNum8Index].f)^, 2, 2)='UT') then
      ImpoNum2Value := 77;
    WriteAt((Val13 + 47), (Val14 + ConfNum8Index), FileFlag15Text);
  end;
  if (Arg=0) then
  begin
    if (FidoFlag7Value>14) then
      WriteColourAt(78, 15, ConfFlag37Value, #25);
  end
  else
  begin
    if (FidoFlag7Value>(ScreenRowsValue - 2)) then
      WriteColourAt(56, (ScreenRowsValue - 2), ConfFlag37Value, #25);
  end;
end;
{ Save the screen for the dialogue. }
function ShowNodeList: byte;
var Val13: byte;
  Val14: byte;
begin
  ShowNodeList := 0;
  Val13 := 1;
  Val14 := FidoFlag7Value;
  if (Val14>14) then
  begin
    if (Val14>(ScreenRowsValue - 2)) then
      Val14 := (ScreenRowsValue - 2);
    OpenWindow(23, 1, ScreenColsValue, (Val14 + 2), ConfFlag33Value, ConfFlag35Value, 3, 0, ConfFlag34Value, '');
    DrawNodeList(1);
    ConfNum8Index := PickItem(1, Val14, Val13, ConfFlag39Value, 1, 0, 0);
    if (ConfNum8Index<>27) then
      ShowNodeList := Val13;
    CloseWindow;
  end
  else
  begin
    ConfNum8Index := PickItem(2, Val14, Val13, ConfFlag39Value, 23, 0, 0);
    if (ConfNum8Index<>27) then
      ShowNodeList := Val13;
  end;
end;
{ Run node list. }
procedure RunNodeList2(Arg: byte);
var Temp13: TVariantFieldRec;
  Temp14: TByteArray21;
  Idx5: integer;
  { Extract the required part of the string. }
  function NodeListCopyText(Val15: TStr12): word;
  begin
    NodeListCopyText := HexToLong(copy(Val15, 1, 4));
  end;
  { Extract the required part of the string. }
  function NodeListCopyText2(Val15: TStr12): word;
  begin
    NodeListCopyText2 := HexToLong(copy(Val15, 5, 4));
  end;
  { Get node list. }
  function GetNodeList(Val15: TStr20): boolean;
  var Val16: byte;
    Temp15: TDataView absolute Val15;
  begin
    for Val16 := 1 to Temp15.Val do
    begin
      if (not (Temp15.Buf3[Val16] in [48..57, 65..70, 97..102])) then
      begin
        GetNodeList := false;
        exit;
      end;
    end;
    GetNodeList := true;
  end;
  { Run node list. }
  procedure RunNodeList(QA: TStr79; Val15: integer);
  var Temp16: TVariantFieldRec2;
    Temp17: TVariantFieldRec3;
    Temp18: TVariantFieldRec4;
    { Start the directory search. }
    procedure NodeListFindFile(RC: TStr12; Total4: longint);
    var uRC: TDataView absolute RC;
    begin
      if (copy(RC, 10, 3)='REQ') then
      begin
        PDataView(FidoLongPtr)^.Buf18[FidoFlag7Value].f := Total4;
        PDataView(FidoLongPtr)^.Buf19[FidoFlag7Value].f := NodeFlag4Value;
        PDataView(FidoLongPtr)^.Buf20[FidoFlag7Value].f := 2;
        assign(DialBuf39File, NodeListExpandPath2(PDataView(FidoLongPtr)^.Buf4[FidoFlag7Value].f)+'REQ');
        reset(DialBuf39File);
        if (ioresult=0) then
        begin
    {$I+}      while (not eof(DialBuf39File)) do{$I-}
          begin
            {$I+}readln(DialBuf39File, FidoBuf10View2); {$I-}
            inc(PDataView(FidoLongPtr)^.Buf17[FidoFlag7Value].f);
          end;
          close(DialBuf39File);
          UINum17Index := ioresult;
        end;
      end
      else
      begin
        if (copy(RC, 11, 2)='LO') then
        begin
          case uRC.Val3 of
            73:
              PDataView(FidoLongPtr)^.Buf19[FidoFlag7Value].f := NodeFlag6Value;
            67:
              PDataView(FidoLongPtr)^.Buf19[FidoFlag7Value].f := NodeFlag2Value;
            72:
              PDataView(FidoLongPtr)^.Buf19[FidoFlag7Value].f := NodeFlag3Value;
            68:
              PDataView(FidoLongPtr)^.Buf19[FidoFlag7Value].f := NodeFlag5Value;
            70:
              PDataView(FidoLongPtr)^.Buf19[FidoFlag7Value].f := NodeFlagValue;
          else
            PDataView(FidoLongPtr)^.Buf19[FidoFlag7Value].f := NodeFlag2Value;
          end;
          if (uRC.Val3=72) then
            PDataView(FidoLongPtr)^.Buf20[FidoFlag7Value].f := 3
          else
            PDataView(FidoLongPtr)^.Buf20[FidoFlag7Value].f := 1;
          assign(DialBuf39File, NodeListExpandPath2(PDataView(FidoLongPtr)^.Buf4[FidoFlag7Value].f)+copy(RC, 10, 3));
          reset(DialBuf39File);
          if (ioresult=0) then
          begin
    {$I+}        while (not eof(DialBuf39File)) do{$I-}
            begin
              {$I+}readln(DialBuf39File, Temp18.Temp9); {$I-}
              if ((Temp18.Val9<>0) and (Temp18.Val10 in [35, 94])) then
                delete(Temp18.Temp9, 1, 1);
              findfirst(Temp18.Temp9, 32, SearchRec(Temp13.Temp4));     { Start the directory search. }
              while (DosStatus=0) do
              begin
                inc(PDataView(FidoLongPtr)^.Buf17[FidoFlag7Value].f);
                inc(PDataView(FidoLongPtr)^.Buf18[FidoFlag7Value].f, Temp13.Total);
                findnext(SearchRec(Temp13.Temp4));
              end;
            end;
            close(DialBuf39File);
            UINum17Index := ioresult;
          end;
        end
        else
        begin
          if (copy(RC, 11, 2)='UT') then
          begin
            PDataView(FidoLongPtr)^.Buf17[FidoFlag7Value].f := 1;
            PDataView(FidoLongPtr)^.Buf18[FidoFlag7Value].f := Total4;
            case Temp16.Val7 of
              73:
                PDataView(FidoLongPtr)^.Buf19[FidoFlag7Value].f := NodeFlag6Value;
              67:
                PDataView(FidoLongPtr)^.Buf19[FidoFlag7Value].f := NodeFlag2Value;
              72:
                PDataView(FidoLongPtr)^.Buf19[FidoFlag7Value].f := NodeFlag3Value;
              68:
                PDataView(FidoLongPtr)^.Buf19[FidoFlag7Value].f := NodeFlag5Value;
              70:
                PDataView(FidoLongPtr)^.Buf19[FidoFlag7Value].f := NodeFlagValue;
            else
              PDataView(FidoLongPtr)^.Buf19[FidoFlag7Value].f := NodeFlag2Value;
            end;
            if (uRC.Val3=72) then
              PDataView(FidoLongPtr)^.Buf20[FidoFlag7Value].f := 3
            else
              PDataView(FidoLongPtr)^.Buf20[FidoFlag7Value].f := 0;
          end
          else
            dec(FidoFlag7Value);
        end;
      end;
    end;
  begin
    LastKeyIndex := 0;
    Idx5 := 0;
    findfirst(QA+'*.*', 48, SearchRec(Temp16.Temp5));                   { Start the directory search. }
    if (DosStatus=3) then
      ShowErrorMessage('Outbound not found: '+QA, 1)
    else
    begin
      if (((DosStatus=2) or (DosStatus=18)) and (Val15<>InfoNum17Index)) then
      begin
        rmdir(StripBackslash(QA));
        UINum17Index := ioresult;
      end
      else
      begin
        while ((DosStatus=0) and ((FidoFlag7Value<250) and (LastKeyIndex=0))) do
        begin
          if (((Temp16.Val5 and 16)=16) and (copy(Temp16.Temp6, 9, 4)='.PNT')) then
          begin
            inc(Idx5);
            findfirst(QA+Temp16.Temp6+'\*.*', 32, SearchRec(Temp17.Temp7));
            if ((DosStatus=2) or (DosStatus=18)) then
            begin
              rmdir(QA+Temp16.Temp6);
              UINum17Index := ioresult;
            end
            else
            begin
              while ((DosStatus=0) and ((FidoFlag7Value<250) and (LastKeyIndex=0))) do
              begin
                if (GetNodeList(copy(Temp16.Temp6, 1, 8)) and (Temp17.Val8=12)) then
                begin
                  inc(FidoFlag7Value);
                  fillchar(PDataView(FidoLongPtr)^.Buf5[FidoFlag7Value].f, 21, 0);
                  if (Arg<>0) then
                    WriteAt(21, 2, NumberField(FidoFlag7Value, 3));
                  PDataView(FidoLongPtr)^.Buf6[FidoFlag7Value].f := Val15;
                  PDataView(FidoLongPtr)^.Buf15[FidoFlag7Value].f := copy(Temp17.Temp8, 10, 3);
                  PDataView(FidoLongPtr)^.Buf8[FidoFlag7Value].f := NodeListCopyText(Temp16.Temp6);
                  PDataView(FidoLongPtr)^.Buf10[FidoFlag7Value].f := NodeListCopyText2(Temp16.Temp6);
                  PDataView(FidoLongPtr)^.Buf12[FidoFlag7Value].f := NodeListCopyText2(Temp17.Temp8);
                  NodeListFindFile(Temp17.Temp8, Temp17.Total3);
                end;
                findnext(SearchRec(Temp17.Temp7));
              end;
            end;
          end
          else
          begin
            if ((GetNodeList(copy(Temp16.Temp6, 1, 8)) and (Temp16.Val6=12)) or ((Val15=InfoNum17Index) and ((copy(
  Temp16.Temp6, 1, 8)=
  'MANUMAIL') and (DialFlag15Value=7)))) then
            begin
              inc(Idx5);
              inc(FidoFlag7Value);
              fillchar(PDataView(FidoLongPtr)^.Buf5[FidoFlag7Value].f, 21, 0);
              if (Arg<>0) then
                WriteAt(21, 2, NumberField(FidoFlag7Value, 3));
              PDataView(FidoLongPtr)^.Buf6[FidoFlag7Value].f := Val15;
              PDataView(FidoLongPtr)^.Buf15[FidoFlag7Value].f := copy(Temp16.Temp6, 10, 3);
              if (copy(Temp16.Temp6, 1, 8)='MANUMAIL') then
                PDataView(FidoLongPtr)^.Buf21[FidoFlag7Value].f := 1
              else
              begin
                PDataView(FidoLongPtr)^.Buf8[FidoFlag7Value].f := NodeListCopyText(Temp16.Temp6);
                PDataView(FidoLongPtr)^.Buf10[FidoFlag7Value].f := NodeListCopyText2(Temp16.Temp6);
              end;
              NodeListFindFile(Temp16.Temp6, Temp16.Total2);
            end;
          end;
          findnext(SearchRec(Temp16.Temp5));
          if (KeyReady<>0) then
            LastKeyIndex := ReadKeyCode;
        end;
      end;
    end;
    if ((Idx5=0) and (Val15<>InfoNum17Index)) then
    begin
      rmdir(StripBackslash(QA));
      UINum17Index := ioresult;
    end;
    DosStatus := 0;
  end;
begin
  if (Arg<>0) then
    ShowTermUtil('Scanning outbound    ');
  FidoFlag7Value := 0;
  fillchar(POctet(FidoLongPtr)^, 5250, 0);
  findfirst(UserBuf37Text+'*.*', 32, SearchRec(ConfBuf11View));         { Start the directory search. }
  if (DosStatus=3) then
    MakeDirectories(UserBuf37Text);
  RunNodeList(UserBuf37Text, InfoNum17Index);
  if (LastKeyIndex<>27) then
  begin
    FileFlag15Text := StripBackslash(fexpand(UserBuf37Text));
    findfirst(FileFlag15Text+'.*', 16, SearchRec(ConfBuf11View));
    while ((DosStatus=0) and ((LastKeyIndex<>27) and (FidoFlag7Value<250))) do
    begin
      ConfNum7Index := pos('.', FidoFlag14Text);
      if ((ConfNum7Index<>0) and ((FidoFlag14Buffer[(ConfNum7Index + 1)] in [48..57, 65..70]) and ((FidoFlag14Buffer[(
  ConfNum7Index + 2)] in [48..57, 65..70])
  and (FidoFlag14Buffer[(ConfNum7Index + 3)] in [48..57, 65..70])))) then
        RunNodeList(AddBackslash(copy(FileFlag15Text, 1, ((FileFlag15Value - ConfNum7Index) + 1))+FidoFlag14Text),
  integer(HexToLong(copy(FidoFlag14Text, (ConfNum7Index + 1),
  3))));
      findnext(SearchRec(ConfBuf11View));
    end;
  end;
  if (FidoFlag7Value>1) then
  begin
    for ConfNum7Word := 1 to (FidoFlag7Value - 1) do
    begin
      for ConfNum8Word := (ConfNum7Word + 1) to FidoFlag7Value do
      begin
        if (HexWord(PDataView(FidoLongPtr)^.Buf6[ConfNum7Index].f)+HexWord(PDataView(FidoLongPtr)^.Buf9[ConfNum7Index].f)+
  HexWord(PDataView(
  FidoLongPtr)^.Buf11[ConfNum7Index].f)+HexWord(PDataView(FidoLongPtr)^.Buf13[ConfNum7Index].f)>HexWord(PDataView(
  FidoLongPtr)^.Buf6[ConfNum8Index].f)+
  HexWord(PDataView(FidoLongPtr)^.Buf9[ConfNum8Index].f)+HexWord(PDataView(FidoLongPtr)^.Buf11[ConfNum8Index].f)+HexWord(
  PDataView(
  FidoLongPtr)^.Buf13[ConfNum8Index].f)) then
        begin
          Temp14 := PDataView(FidoLongPtr)^.Buf7[ConfNum7Index];
          PDataView(FidoLongPtr)^.Buf7[ConfNum7Index] := PDataView(FidoLongPtr)^.Buf7[ConfNum8Index];
          PDataView(FidoLongPtr)^.Buf7[ConfNum8Index] := Temp14;
        end;
      end;
    end;
    for ConfNum7Word := 1 to (FidoFlag7Value - 1) do
    begin
      for ConfNum8Word := (ConfNum7Word + 1) to FidoFlag7Value do
      begin
        if ((PDataView(FidoLongPtr)^.Buf20[ConfNum7Index].f=2) and (PDataView(FidoLongPtr)^.Buf20[ConfNum8Index].f<>2))
  then
        begin
          Temp14 := PDataView(FidoLongPtr)^.Buf7[ConfNum7Index];
          PDataView(FidoLongPtr)^.Buf7[ConfNum7Index] := PDataView(FidoLongPtr)^.Buf7[ConfNum8Index];
          PDataView(FidoLongPtr)^.Buf7[ConfNum8Index] := Temp14;
        end;
      end;
    end;
  end;
  if (Arg<>0) then
  begin
    CloseWindow;
    DrawNodeList(0);
  end;
end;
{ Run node list. }
function RunNodeList3(var Arg2; var Arg3; var Arg4; var Arg5; var Arg6; Arg7: byte; Arg8: string; Arg: integer): boolean;
var Val17: byte;
  Temp19: TDataView absolute Arg8;
  { Save the screen for the dialogue. }
  procedure NodeListAssignFileError(Val15: byte);
  var Temp20: TStr80;
    Temp21: string absolute Temp20;
    Val18: byte absolute Temp20;
    Val19: byte;
    Val20: byte;
    Val21: byte;
    Val22: byte;
    Val23: byte;
  begin
    FidoFlag9Value := 0;
    ConfFlag47Value := ConfFlag46Value;
    LastKeyIndex := 0;
    NodeNum2Flag := FormatTermUtil2(NodeFlag9View, Arg);
    TStr80(Arg5) := NodeFlag9Text;
    ConfFlag48Value := Val11;
    Val11 := 192;
    Val19 := 1;
    Val20 := 0;
    repeat
      Temp20 := TermUtilFindFile2(Val19);
      if (Val18<>0) then
      begin
        assign(DialBuf39File, Temp21);
        {$I+}settextbuf(DialBuf39File, HelpBuf8Value, 4096); {$I-}
        reset(DialBuf39File);
        UINum17Index := ioresult;
        if (UINum17Index=0) then
        begin
          OpenWindow(10, 3, 70, 7, HelpFlag2Value, HelpFlag3Value, 2, 0, 0, '');
          WriteAt(2, 1, Temp21);
          WriteAt(2, 2, 'Searching for: '+NodeFlag9Text);
          FileFlag16Value := 0;
          HostNum2Count := 0;
          LastKeyIndex := 0;
          Val20 := 0;
          LastKeyIndex := 0;
          Val23 := 0;
  {$I+}        while ((not eof(DialBuf39File)) and ((LastKeyIndex<>27) and (Val20=0))) do{$I-}
          begin
            FormatTermUtilHost(0);
            Val22 := NodeNumValue;
            if (((HostNum2Count mod 100)=0) or (Val22<>Val23)) then
            begin
              if (KeyReady<>0) then
                LastKeyIndex := ReadKeyCode;
              if (NodeNumValue<>0) then
                WriteAt(2, 3, 'Point list   ('+LongStr(HostNum2Count)+')')
              else
                WriteAt(2, 3, 'Raw nodelist ('+LongStr(HostNum2Count)+')');
              Val23 := Val22;
            end;
            if (FileFlag15Value<>0) then
            begin
              if (NodeNum2Value<>0) then
              begin
                if ((FileFlag15Value<>0) and GetTermUtil5) then
                  Val20 := 1;
              end
              else
              begin
                if (pos(NodeFlag9Text, UpperString(FileFlag15Text))<>0) then
                begin
                  TStr80(Arg5) := UtilBuf7Text+':'+UtilBuf8Text+'/'+NodeBufText;
                  if (UtilBuf9Text<>'0') then
                    TStr80(Arg5) := string(Arg5)+'.'+UtilBuf9Text;
                  Val20 := 1;
                end;
              end;
              if ((Val20<>0) and (Val15<>0)) then
              begin
                if (NodeNumValue<>0) then
                  WriteAt(2, 3, 'Point list   ('+LongStr(HostNum2Count)+')')
                else
                  WriteAt(2, 3, 'Raw nodelist ('+LongStr(HostNum2Count)+')');
                ConfFlag20Value := 89;
                ConfFlag21Value := 78;
                ConfFlag22Value := 65;
                ConfNum7Index := ShowDialogs2(copy(string(Arg5)+', '+copy(ReplaceChars(StrUtilCopyText4(FileFlag15Text,
  5), [95], 32), 1, 35)+', '+copy(
  ReplaceChars(StrUtilCopyText4(FileFlag15Text, 3), [95], 32), 1, 30), 1, (ScreenColsValue - 10)), 'Yes', 'No', 'Abort',
  3, 1);
                case ConfNum7Index of
                  1:
                    LastKeyIndex := 13;
                  2:
                    Val20 := 0;
                  3:
                    LastKeyIndex := 27;
                end;
              end;
            end;
          end;
          close(DialBuf39File);
          UINum17Index := ioresult;
          CloseWindow;
          if (Val20<>0) then
          begin
            for ConfNum7Index := 1 to 5 do
            begin
              ConfNum8Index := 8;
              while (StrUtilCopyText4(FileFlag15Text, ConfNum8Value)<>'') do
              begin
                if (UpperString(StrUtilCopyText4(FileFlag15Text, ConfNum8Value))=PString(
  @UserBuf40Buffer2[ConfNum7Index].f)^) then
                  TStr80(Arg2) := PString(@UserBuf41Buffer2[ConfNum7Index].f)^;
                inc(ConfNum8Index);
              end;
            end;
            NodeFlag9View := copy(ReplaceChars(StrUtilCopyText4(FileFlag15Text, 3), [95], 32), 1, 30);
            FidoBuf9View := copy(ReplaceChars(StrUtilCopyText4(FileFlag15Text, 5), [95], 32), 1, 35);
            FidoBuf12View := copy(ReplaceChars(StrUtilCopyText4(FileFlag15Text, 6), [95], 32), 1, 25);
            if TermUtilFindText3(FidoBuf12Text, Val21) then
            begin
              if (StarFlag21Value<>0) then
                PDataView(PhonBuf9Ptr)^.Val4 := InfoFlag107Value;
              FileFlag15Text := PString(@ModeBuf15Buffer[InfoFlag107Value].f)^;
              delete(FidoBuf12Text, 1, UserBuf38Buffer[Val21].f);
              FidoBuf12View := PString(@UserBuf39Buffer[Val21].f)^+FidoBuf12Text;
              if (StarFlag21Value<>0) then
                PDataView(PhonBuf9Ptr)^.Temp := FidoBuf12Text;
            end
            else
            begin
              if (StarFlag21Value<>0) then
                PDataView(PhonBuf9Ptr)^.Val4 := 6;
              FileFlag15Text := ModeBuf16Text;
            end;
            if ((Temp19.Val<>0) or (LastKeyIndex=13)) then
            begin
              TermUtilClearBuffer2(string(Arg5), FidoNum8Value);
              byte(Arg4) := 0;
              if TermUtilAssignFile(UserBuf39Text) then
              begin
                InfoFlag169Value := 0;
  {$I+}              while ((not eof(DialBuf39File)) and (InfoFlag169Value=0)) do{$I-}
                begin
                  {$I+}readln(DialBuf39File, InfoFlag170View); {$I-}
                  if ((InfoFlag170Value<>0) and ((not (ImpoFlag6Value in [37, 59])) and GetTermUtil7(WordAt(
  InfoFlag170Text, 1), FidoNum8View))) then
                  begin
                    InfoFlag169Value := 1;
                    TStr80(Arg4) := copy(WordAt(InfoFlag170Text, 2), 1, 25);
                    FidoFlag9View := copy(WordAt(InfoFlag170Text, 3), 1, 8);
                  end;
                end;
                close(DialBuf39File);
                UINum17Index := ioresult;
              end;
              RunNodeList3 := true;
              if (Val17<>0) then
                TStr80(Arg3) := FileFlag15Text+FidoBuf12Text
              else
                TStr80(Arg3) := FidoBuf12Text;
            end;
          end;
        end
        else
          ShowErrorMessage('Error opening nodelist: '+Temp21, 1);
      end;
      inc(Val19);
    until ((Val20<>0) or ((Val19>3) or (LastKeyIndex=27)));
    if ((LastKeyIndex<>27) and (Val20=0)) then
      ShowErrorMessage('Could not find system', 1);
    LastKeyIndex := 0;
    Val11 := ConfFlag48Value;
  end;
begin
  RunNodeList3 := false;
  FidoFlag8Value := 0;
  byte(Arg2) := 0;
  Val17 := 1;
  if ((Temp19.Val<>0) and (Temp19.Val2=255)) then
  begin
    Val17 := 0;
    delete(Arg8, 1, 1);
  end;
  if (Temp19.Val=0) then
  begin
    ConfNum7Index := 1;
    if (FidoFlag7Value=0) then
      ConfNum7Index := 2;
    ConfFlag48Value := ShowDialogs2(' Destination ', 'Outbound', 'Nodelist', 'Manual', 4, ConfNum7Value);
  end
  else
  begin
    NodeFlag9View := Arg8;
    NodeListAssignFileError(0);
    ConfFlag48Value := 4;
  end;
  case ConfFlag48Value of
    1:
    begin
      if (FidoFlag7Value>0) then
      begin
        ConfFlag48Value := ShowNodeList;
        if (ConfFlag48Value<>0) then
        begin
          if (PString(@PDataView(FidoLongPtr)^.Buf14[ConfFlag48Value].f)^<>'MAN') then
          begin
            Arg := PDataView(FidoLongPtr)^.Buf6[ConfFlag48Value].f;
            NodeFlag9View := FormatTermUtil3(PDataView(FidoLongPtr)^.Buf4[ConfFlag48Value].f);
            NodeListAssignFileError(1);
          end
          else
            FidoFlag8Value := 1;
        end;
      end
      else
        ShowErrorMessage('Nothing in outbound', 1);
    end;
    2:
    begin
      HelpFlagValue := 1;
      ConfNum8Index := ShowTermUtil2(FidoBuf8Value, 'Node or searchstring', 25, AllCharsView);
      NodeFlag9View := FidoBuf8Text;
      HelpFlagValue := 0;
      if ((ConfNum8Index<>27) and (NodeFlag9Value<>0)) then
        NodeListAssignFileError(1);
    end;
    3:
    begin
      if (Arg7<>0) then
      begin
        NodeBufValue := 0;
        byte(Arg4) := 0;
        ConfNum8Index := ShowTermUtil2(NodeBuf2Value, 'Number or Phone entry (P+num, P12,P14)', 40, AllCharsView);
        NodeFlag9View := NodeBuf2Text;
        if ((ConfNum8Index<>27) and (NodeFlag9Value<>0)) then
        begin
          if (DialFlag15Value=7) then
          begin
            FidoFlag8Value := 1;
            case NodeBuf3Value of
              80, 112:
              begin
                if (StarFlag21Value=0) then
                  PhoneIOReadBlockPhonebook;
                ConfNum7Index := StrUtilParseNumber(copy(NodeFlag9Text, 2, 255));
                if ((ConfNum7Word>=1) and (longint(ConfNum7Word)<=PhonNum6Index)) then
                begin
                  TStr80(Arg3) := PString(@ModeBuf15Buffer[PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val4].f)^+PDataView(
  PhonBuf9Buffer[ConfNum7Index])^.Temp2;
                  TStr80(Arg4) := PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp3;
                  RunNodeList3 := true;
                end
                else
                  ShowErrorMessage('Not in phonebook', 1);
              end;
            else
              TStr80(Arg3) := PString(@ModeBuf15Buffer[InfoFlag107Value].f)^+NodeFlag9Text;
              RunNodeList3 := true;
            end;
          end
          else
            ShowDialogsConfiguration;
        end;
      end
      else
      begin
        if (DialFlag15Value=7) then
        begin
          FidoFlag8Value := 1;
          RunNodeList3 := true;
        end
        else
          ShowDialogsConfiguration;
      end;
    end;
  end;
end;
end.
