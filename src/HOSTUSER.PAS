{ Host user database. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit HostUser;
interface
uses Imports;
type
  TObjectView = object
    Fields: record case byte of
      255: (x: array[0..127] of byte);
      0: (DataView: TFields);
      1: (DataView2: TFields3);
    end;
    constructor InitHostUser(Arg8: TStr79);
  end;
  TObjectView2 = object
    Fields: record case byte of
      255: (x: array[0..127] of byte);
      0: (DataView: TFields);
    end;
    destructor UpdateHostUser;
  end;
  TObjectView3 = object
    Fields: record case byte of
      255: (x: array[0..304] of byte);
      0: (DataPtr: pointer);
      1: (DataView3: TFields5);
      2: (DataView4: TFields6);
      3: (DataView5: TFields7);
      4: (DataView6: TFields8);
      5: (DataView7: TItems);
    end;
    constructor InitHostUser2(Arg8: TStr79);
  end;
  TObjectView4 = object
    Fields: record case byte of
      255: (x: array[0..304] of byte);
    end;
    destructor HostUserUpdateHostUser;
  end;
  TObjectView5 = object x: array[0..127] of byte;
    constructor InitHostUser(Arg8: TStr79);
  end;
  PObjectView = ^TObjectView5;
function ClearWrite(Arg10: byte): TStr20;
function SeekRead(var Arg7; Arg9: longint; var Arg10): integer;
function SeekWrite(var Arg7; Arg9: longint; var Arg10): word;
procedure SeekHostUser(var Arg10);
function GetCopy(var Arg10): longint;
procedure HostUserUpdateHostUser2(Arg9: longint; var Arg10);
function GetHostUser(Arg10: word): TStr20;
procedure HostUserUpdateHostUser3(var Arg10);
procedure ClearHostUser(Arg9: longint; var Arg10);
function GetHostUser3(Arg9: byte; var Arg10): TStr50;
procedure HostUserUpdateHostUser8(var Arg10);
function HostUserGetHostUser2(var Arg9; Arg10: longint): boolean;
function GetHostUser2(Arg10: byte): TStr50;
implementation
constructor TObjectView5.InitHostUser(Arg8: TStr79);
begin end;

function ClearWrite(Arg10: byte): TStr20;

begin
  case Arg10 of
    83: begin
      ClearWrite := 'Supervisor';
    end;
    67: begin
      ClearWrite := 'Co-Sysop';
    end;
    80: begin
      ClearWrite := 'Privileged';
    end;
  else
    ClearWrite := 'Normal';
  end;
end;


constructor TObjectView.InitHostUser(Arg8: TStr79);
var
  Temp: TByteArray86;
  Value: byte;
  Temp2: TByteArray27;
  Value2: byte;
  Value3: byte;
  Value4: byte;
  Temp3: TByteArray11;
  Temp4: TStr25;
  Temp5: TByteArray280;
  Value5: byte;
  Value6: byte;
  Temp6: TByteArray76;
  Temp7: TStr50 absolute Temp6;
  Temp8: TFields2 absolute Temp6;
  Temp9: TStr50 absolute Temp6;

begin
  FaxArea8 := chr(194);
  assign(Fields.DataView, Arg8);                                      { Associate the file with its DOS name. }
  reset(Fields.DataView, 512);
  if ioresult<>0 then begin
    rewrite(Fields.DataView, 512);
    if ioresult<>0 then begin
      fail;
    end else begin
      fillchar(Temp7, 512, 0);
      Temp7 := ImpoArea9;
      Value6 := 83;
      Temp8.f := GetDialogs;
      Temp4 := PbSeArea354;
      Value4 := 1;
      Value3 := 1;
      write(Fields.DataView2, Temp9);                                 { Send the next part of the output. }
      fillchar(Temp7, 512, 0);
      Temp7 := 'Guest';
      Value := 2;
      Value6 := 78;
      Value4 := 1;
      Value3 := 1;
      write(Fields.DataView2, Temp9);
    end;
  end;
end;


destructor TObjectView2.UpdateHostUser;

begin
  close(Fields.DataView);                                             { Release the file handle. }
  if ioresult<>0 then begin
  end;
end;


function SeekRead(var Arg7; Arg9: longint; var Arg10): integer;

begin
  SeekRead := -1;
  seek(TFields(Arg10), Arg9);                                         { Position the file before the next transfer. }
  if ioresult=0 then begin
    read(TFields4(Arg10), TByteArray2(Arg7));
    if ioresult=0 then begin
      SeekRead := 0;
    end;
  end;
end;


function SeekWrite(var Arg7; Arg9: longint; var Arg10): word;

begin
  SeekWrite := 65535;
  seek(TFields(Arg10), Arg9);                                         { Position the file before the next transfer. }
  if ioresult=0 then begin
    write(TFields4(Arg10), TByteArray2(Arg7));
    if ioresult=0 then begin
      SeekWrite := 0;
    end;
  end;
end;


procedure SeekHostUser(var Arg10);
var
  Addr: longint;
  Temp10: longint;
  Temp11: TByteArray86;
  Value7: byte;
  Temp12: TByteArray425;

begin
  Addr := 0;
  Temp10 := 0;
  {$I+}for Addr := 0 to filesize(TFields(Arg10))-1 do begin{$I-}      { Get the file length in records. }
    SeekRead(Temp12, Addr, byte(Arg10));
    if Value7 and 1=0 then begin
      SeekWrite(Temp12, Temp10, byte(Arg10));
      inc(Temp10, 1);
    end;
  end;
  {$I+}seek(TFields(Arg10), Temp10); {$I-}
  {$I+}truncate(TFields(Arg10)); {$I-}
end;


function GetCopy(var Arg10): longint;

begin
  {$I+}GetCopy := filesize(TFields(Arg10)); {$I-}                     { Get the file length in records. }
end;


constructor TObjectView3.InitHostUser2(Arg8: TStr79);
var
  Value8: byte;

begin
  Fields.DataPtr := nil;
  Fields.DataPtr := new(PObjectView, InitHostUser(Arg8));
  if Fields.DataPtr=nil then begin
    fail;
    exit;
  end;
  Fields.DataView3.f := ord(ScreenRows)-4;                            { Allow for the current screen height. }
  if Fields.DataView3.f*512+10000>maxavail then begin
    fail;
    exit;
  end;
  Fields.DataView4.f := 0;
  Fields.DataView5.f := 0;
  Fields.DataView6.f := 0;
  for Value8 := 1 to Fields.DataView3.f do begin
    getmem(Fields.DataView7[Value8], 512);
  end;
  { Save the screen for the dialogue. }
  OpenWindow(1, 1, ScreenCols, ScreenRows, UserArea31, UserArea32, 0, 0, HostArea11, '');
  WriteColourAt(1, 1, ModeArea39, 'Terminate User Editor');
  WriteColourAt(36, 1, UserArea33, #27#26);
  WriteColourAt(1, 2, ProtArea14, RepeatChar(196, ord(ScreenCols)));
  WriteColourAt(1, ord(ScreenRows)-1, ProtArea14, RepeatChar(196, ord(ScreenCols)));
  WriteColourAt(1, ord(ScreenRows), ModeArea39,
  ' Enter=Edit   A=Add   C=Copy   Del=Delete   X=Export   S=Search,N=Next  P=Pack');
end;


destructor TObjectView4.HostUserUpdateHostUser;
var
  Value9: byte;

begin
end;


procedure HostUserUpdateHostUser2(Arg9: longint; var Arg10);
var
  Value10: integer;
  Temp13: byte;

begin
  if Arg9<0 then begin
    Arg9 := 0;
  end;
  Temp13 := 0;
  Value10 := 0;
  while (Value10=0) and (Temp13<TFields5(Arg10).f) do begin
    Value10 := SeekRead(PByte(TItems(Arg10)[Temp13+1])^, word(Temp13)+Arg9, PByte(pointer(Arg10))^);
    if Value10=0 then begin
      inc(Temp13);
    end;
  end;
  TFields6(Arg10).f := Arg9;
  TFields7(Arg10).f := word(Temp13);
end;


function GetHostUser(Arg10: word): TStr20;

begin
  if Arg10=0 then begin
    GetHostUser := '           ';
  end else begin
    GetHostUser := DialogsGetDialogs23(Arg10);
  end;
end;


procedure HostUserUpdateHostUser3(var Arg10);
var
  Value9: byte;
  Value10: TByteArray1;
  Temp13: byte;
  Temp14: TStr50;
  Temp15: TByteArray1;
  Temp16: TStr132;
  Value11: byte absolute Temp14;

begin
  for Value9 := 1 to TFields5(Arg10).f do begin
    if word(Value9)<=TFields7(Arg10).f then begin
      with PView(TItems(Arg10)[Value9])^ do begin
        if FieldValue and 1=1 then begin
          Temp16 := FileArea22;
        end else begin
          Temp16 := ' ';
        end;
        Temp16 := Temp16+NumberField(word(Value9)+TFields6(Arg10).f, 5)+' '+PadRight(StrUtilGetStrUtil50(FieldText, 27),
  28);
        case TFields9(Arg10).f of
          1: begin
            Temp14 := FieldText2;
            if Value11=0 then begin
              Temp14 := FieldText3;
            end;
            if Value11=0 then begin
              Temp14 := FieldText4;
            end;
            if Value11=0 then begin
              Temp14 := FieldText5;
            end;
            Temp16 := Temp16+PadRight(StrUtilGetStrUtil50(Temp14, 33), 34)+PadRight(ClearWrite(FieldValue2), 11);
          end;
          2: begin
            Temp16 := Temp16+PadRight(StrUtilGetStrUtil50(FieldText6, 21), 22)+PadRight(StrUtilGetStrUtil50(FieldText7,
  21), 22);
          end;
          3: begin
            Temp16 := Temp16+FieldText8;
          end;
          4: begin
            if (FieldWord<>0) and (FieldWord2<>0) then begin
              Temp16 := Temp16+'1st: '+GetHostUser(FieldWord)+' Last: '+GetHostUser(FieldWord2)+' '+MenuFmtGetMenuFmt10(
  FieldWord3);
            end;
          end;
        end;
        { Display the text with its screen attribute. }
        WriteColourAt(1, Value9+1+1, UserArea32, PadRight(Temp16, ord(ScreenCols)));
      end;
    end else begin
      WriteColourAt(1, Value9+1+1, UserArea32, RepeatChar(32, ord(ScreenCols)));
    end;
  end;
end;


procedure ClearHostUser(Arg9: longint; var Arg10);
var
  Temp17: TByteArray114;
  Value12: byte;
  Value13: byte;
  Value14: byte;
  Temp18: TByteArray1;
  Num: word;
  Temp19: TByteArray314;
  Value15: byte;
  Value16: byte;
  Temp20: TByteArray76;

begin
  if Arg9=(-1) then begin
    fillchar(Temp20, 512, 0);                                         { Initialise the work area. }
    Value14 := 1;
    Value13 := 1;
    Value16 := 78;
    Value16 := UserArea51;
    Num := UserArea52;
  end else begin
    SeekRead(Temp20, Arg9, PByte(pointer(Arg10))^);
  end;
  SeekWrite(Temp20, GetCopy(PByte(pointer(Arg10))^), PByte(pointer(Arg10))^);
end;


function GetHostUser3(Arg9: byte; var Arg10): TStr50;
var
  Addr: longint;
  Temp10: longint;
  Value17: byte;
  Temp21: byte absolute Temp10;
  Value18: byte absolute Addr;

  procedure HostUserUpdateHostUser4;
  var
    Temp22: TByteArray154;
    Temp23: TByteArray26;
    Temp24: TByteArray102;
    Temp25: TByteArray102;
    Temp26: TByteArray128;
    Flag: boolean;
    Temp27: TByteArray1;
    Total: longint;
    Temp28: TStr127 absolute Temp26;
    Temp29: TFields11 absolute Temp26;
    Temp30: TFields12 absolute Temp26;
    Temp31: TStr101 absolute Temp25;
    Temp32: TFields11 absolute Temp25;
    Temp33: TStr101 absolute Temp24;
    Temp34: TFields11 absolute Temp24;
    Temp35: TStr25 absolute Temp23;
    Temp36: TStr153 absolute Temp22;
    Temp37: TFields13 absolute Temp22;

  begin
    if (Addr<=1) or (Temp10>=Addr) then begin
      exit;
    end;
    Total := Temp10;
    repeat
      inc(Total, 1);
      SeekRead(Temp26, Total-1, PByte(pointer(Arg10))^);
      { Locate the text in the string. }
      Flag := (pos(TFields10(Arg10).f, UpdateApmiApmo4(Temp28))>0) or ((pos(TFields10(Arg10).f, UpdateApmiApmo4(
  Temp29.f))>0) or ((pos(TFields10(
    Arg10).f, UpdateApmiApmo4(Temp30.f))>0) or ((pos(TFields10(Arg10).f, UpdateApmiApmo4(Temp31))>0) or ((pos(TFields10(
  Arg10).f, UpdateApmiApmo4(
    Temp32.f))>0) or ((pos(TFields10(Arg10).f, UpdateApmiApmo4(Temp33))>0) or ((pos(TFields10(Arg10).f, UpdateApmiApmo4(
  Temp34.f))>0) or
    ((pos(TFields10(Arg10).f, UpdateApmiApmo4(Temp35))>0) or ((pos(TFields10(Arg10).f, UpdateApmiApmo4(Temp36))>0) or (
  pos(TFields10(Arg10).f,
    UpdateApmiApmo4(Temp37.f))>0)))))))));
    until (Total>=Addr) or (GetScreSave or Flag);
    if Flag then begin
      Temp10 := Total;
      if word(TFields5(Arg10).f)>=Addr then begin
        Value17 := Temp21;
      end else if Addr-Temp10>=word(TFields5(Arg10).f) then begin
        Value17 := 1;
      end else begin
        Value17 := word(TFields5(Arg10).f)-(Addr-Temp10);
      end;
      HostUserUpdateHostUser2(Temp10-word(Value17), pointer(Arg10));
      HostUserUpdateHostUser3(pointer(Arg10));
    end;
  end;


  procedure UpdateSearch;

  begin
    UserArea6 := 1;
    if TermKeysGetTermKeys30(TFields10(Arg10).f, 'Search users', 50, SetuArea)=13 then begin
      HostUserUpdateHostUser4;
    end;
    UserArea6 := 0;
  end;


  procedure HostUserUpdateHostUser5;

  begin
    Value17 := 1;
    Temp10 := 1;
    HostUserUpdateHostUser2(0, pointer(Arg10));
    HostUserUpdateHostUser3(pointer(Arg10));
  end;


  procedure UpdateHostUser2;

  begin
    if word(TFields5(Arg10).f)<Addr then begin
      Value17 := TFields5(Arg10).f;
    end else begin
      Value17 := Value18;
    end;
    Temp10 := Addr;
    HostUserUpdateHostUser2(Temp10-word(TFields5(Arg10).f), pointer(Arg10));
    HostUserUpdateHostUser3(pointer(Arg10));
  end;


  procedure WriteUser;
  var
    Temp38: TByteArray86;
    Value19: byte;
    Temp39: TByteArray29;
    Value20: byte;
    Value21: byte;
    Num2: word;
    Num3: word;
    Num4: word;
    Num5: word;
    Num6: word;
    Temp22: TStr25;
    Temp23: TStr25;
    Temp24: TByteArray102;
    Temp25: TByteArray102;
    Temp40: TByteArray52;
    Temp26: TByteArray76;
    Temp28: TStr75 absolute Temp26;
    Temp29: TFields14 absolute Temp26;
    Temp30: TFields2 absolute Temp26;
    Value22: byte absolute Temp40;
    Temp41: TFields15 absolute Temp40;
    Temp42: TStr101 absolute Temp25;
    Temp43: TFields11 absolute Temp25;
    Temp44: TStr101 absolute Temp24;
    Temp45: TFields11 absolute Temp24;
    Temp46: TFields15 absolute Temp39;

  begin
    if ConfirmChoice('Export user database', 0, 0) then begin
      FidoArea9 := ConfirmChoice('Export passwords', 0, 0);
      assign(PbFiArea18, HostArea27+'T-USERS.TXT');                   { Associate the file with its DOS name. }
      rewrite(PbFiArea18);
      if ioresult=0 then begin
        TermKeysUpdateTermKeys18('Exporting to T-USERS.TXT');
        writeln(PbFiArea18, CentreText('Terminate user database exported '+MenuFmtGetMenuFmt6+' '+MenuFmtReadTime2, 40));
        writeln(PbFiArea18, RepeatChar(196, 79));
        for CallArea5 := 0 to filesize(PFields(pointer(Arg10))^)-1 do begin
          if (SeekRead(Temp28, CallArea5, PByte(pointer(Arg10))^)>=0) and (Value19 and 1=0) then begin
            writeln(PbFiArea18, 'Record       : '+LongStr(CallArea5+1));
            writeln(PbFiArea18, 'Name         : '+Temp28);
            if FidoArea9 then begin
              Temp30.f := RepeatChar(46, Temp29.f);
            end;
            writeln(PbFiArea18, 'Password     : '+Temp30.f);          { Finish the output line. }
            writeln(PbFiArea18, 'Security     : '+ClearWrite(Value22));
            writeln(PbFiArea18, 'Organisation : '+Temp41.f);
            writeln(PbFiArea18, 'Address      : '+Temp42);
            writeln(PbFiArea18, 'Address      : '+Temp43.f);
            writeln(PbFiArea18, 'Address      : '+Temp44);
            writeln(PbFiArea18, 'Comment      : '+Temp45.f);
            writeln(PbFiArea18, 'Data phone   : '+Temp23);
            writeln(PbFiArea18, 'Voice phone  : '+Temp22);
            writeln(PbFiArea18, 'Expire       : '+DialogsGetDialogs23(Num6));
            { Finish the output line. }
            writeln(PbFiArea18, 'First date   : '+DialogsGetDialogs23(Num5));
            writeln(PbFiArea18, 'Last call    : '+DialogsGetDialogs23(Num4)+' '+MenuFmtGetMenuFmt10(Num3));
            writeln(PbFiArea18, 'Time per day : '+LongStr(Num2));
            writeln(PbFiArea18, 'Callback     : '+TermKeysGetTermKeys34(Value21));
            writeln(PbFiArea18, 'Callback #   : '+Temp46.f);
            writeln(PbFiArea18);
          end;
        end;
        writeln(PbFiArea18, RepeatChar(196, 79));
        CloseWindow;
        NodeArea7 := ioresult;                                        { Check the file operation. }
        close(PbFiArea18);
      end;
      HostUserUpdateHostUser5;
    end;
  end;


begin
  GetHostUser3 := '';
  LastKey := 0;                                                       { Check the keyboard input. }
  Value17 := 1;
  Temp10 := 1;
  HostUserUpdateHostUser2(TFields6(Arg10).f, pointer(Arg10));
  TFields9(Arg10).f := 1;
  HostUserUpdateHostUser3(pointer(Arg10));
  repeat
    SetHelpTopic('HOSTSETT.HLP', 'User database manager^n');
    WinPArea14 := false;
    WriteColourAt(ord(ScreenCols)-24, 1, UserArea33, MenuFmtReadTime2+' ('+copy(WeekdayNamesView[ord(MenuFmtGetMenuFmt8)],
  1, 3)+')  '+MenuFmtGetMenuFmt6);
    WinPArea14 := true;
    Addr := GetCopy(PByte(pointer(Arg10))^);
    UpdateOpCrt5(9, Value17+1+1);
    ColourRect(1, Value17+1+1, ord(ScreenCols), Value17+1+1, ord(UserArea34));
    LastKey := GetWinPick10(ScreSaveGetScreSave);                     { Check the keyboard input. }
    ColourRect(1, Value17+1+1, ord(ScreenCols), Value17+1+1, ord(UserArea32));
    case LastKey of
      315: begin
        SetupIntlUpdateSetupIntl15;
      end;
      13: begin
        if Addr>0 then begin
          if Arg9<>0 then begin
            GetHostUser3 := PString(TItems(Arg10)[Value17])^;
            LastKey := 27;                                            { Check the keyboard input. }
          end else if HostUserGetHostUser2(PString(TItems(Arg10)[Value17])^, Temp10) and ConfirmChoice('Save changes', 0,
  1) then begin
            SeekWrite(PString(TItems(Arg10)[Value17])^, Temp10-1, PByte(pointer(Arg10))^);
            HostUserUpdateHostUser2(Temp10-word(Value17), pointer(Arg10));
            HostUserUpdateHostUser3(pointer(Arg10));
          end;
        end;
      end;
      327: begin
        HostUserUpdateHostUser5;
      end;
      335: begin
        UpdateHostUser2;
      end;
      333: begin
        inc(TFields9(Arg10).f);
        if TFields9(Arg10).f>4 then begin
          TFields9(Arg10).f := 1;
        end;
        HostUserUpdateHostUser3(pointer(Arg10));
      end;
      331: begin
        dec(TFields9(Arg10).f);
        if TFields9(Arg10).f=0 then begin
          TFields9(Arg10).f := 4;
        end;
        HostUserUpdateHostUser3(pointer(Arg10));
      end;
      336: begin
        if (Addr>0) and (Temp10<Addr) then begin
          inc(Temp10, 1);
          if Value17=TFields5(Arg10).f then begin
            HostUserUpdateHostUser2(Temp10-word(Value17), pointer(Arg10));
            HostUserUpdateHostUser3(pointer(Arg10));
          end else begin
            inc(Value17);
          end;
        end;
      end;
      328: begin
        if (Addr>0) and (Temp10>1) then begin
          dec(Temp10, 1);
          if Value17=1 then begin
            HostUserUpdateHostUser2(Temp10-word(Value17), pointer(Arg10));
            HostUserUpdateHostUser3(pointer(Arg10));
          end else begin
            dec(Value17);
          end;
        end;
      end;
      329: begin
        if Temp10>1 then begin
          dec(Temp10, word(TFields5(Arg10).f));
          if Temp10<1 then begin
            Temp10 := 1;
          end;
          Value17 := 1;
          HostUserUpdateHostUser2(Temp10-word(Value17), pointer(Arg10));
          HostUserUpdateHostUser3(pointer(Arg10));
        end;
      end;
      337: begin
        if Temp10<Addr then begin
          inc(Temp10, word(TFields5(Arg10).f));
          if Temp10>Addr then begin
            Temp10 := Addr;
          end;
          if word(TFields5(Arg10).f)<Addr then begin
            Value17 := TFields5(Arg10).f;
          end else begin
            Value17 := Value18;
          end;
          HostUserUpdateHostUser2(Temp10-word(TFields5(Arg10).f), pointer(Arg10));
          HostUserUpdateHostUser3(pointer(Arg10));
        end;
      end;
      339: begin
        if Temp10>0 then begin
          PFields16(TItems(Arg10)[Value17])^.f := PFields16(TItems(Arg10)[Value17])^.f xor 1;
          SeekWrite(PString(TItems(Arg10)[Value17])^, Temp10-1, PByte(pointer(Arg10))^);
          HostUserUpdateHostUser2(Temp10-word(Value17), pointer(Arg10));
          HostUserUpdateHostUser3(pointer(Arg10));
        end;
      end;
      65, 338: begin
        ClearHostUser(-1, pointer(Arg10));
        Addr := GetCopy(PByte(pointer(Arg10))^);
        UpdateHostUser2;
      end;
      67, 302: begin
        ClearHostUser(Temp10-1, pointer(Arg10));
        Addr := GetCopy(PByte(pointer(Arg10))^);
        UpdateHostUser2;
      end;
      80: begin
        if (Addr>0) and ConfirmChoice('Pack user base', 0, 0) then begin
          SeekHostUser(PByte(pointer(Arg10))^);
          Value17 := 1;
          Temp10 := 1;
          HostUserUpdateHostUser2(0, pointer(Arg10));
          HostUserUpdateHostUser3(pointer(Arg10));
        end;
      end;
      88: begin
        WriteUser;
      end;
      78, 305: begin
        if TFields8(Arg10).f=0 then begin
          UpdateSearch;
        end else begin
          HostUserUpdateHostUser4;
        end;
      end;
      83, 287: begin
        UpdateSearch;
      end;
    end;
  until (LastKey=27) or (LastKey=301);                                { Check the keyboard input. }
  LastKey := 0;
end;


procedure HostUserUpdateHostUser8(var Arg10);
var
  Value9: byte;
  Value10: byte;
  Temp13: TByteArray1;
  Temp10: TStr4;
  Temp21: TCharArray5 absolute Temp10;

begin
  UpdateWindows;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-10, 11, char(CentreCol+10), char(16), UserArea31, UserArea32, 3, 1, HostArea11,
  ' Change security ');
  UserArea95 := UserArea32;
  WriteAt(2, 1, ClearWrite(78));
  WriteAt(2, 2, ClearWrite(80));
  WriteAt(2, 3, ClearWrite(67));
  WriteAt(2, 4, ClearWrite(83));
  ColourRect(2, 1, 2, 4, ord(ModeArea39));
  Temp10 := 'NPCS';
  Value9 := pos(char(Arg10), Temp10);
  for Value10 := 1 to 4 do begin
    CnstArea3View[Value10] := Temp21[Value10];
  end;
  SetHelpTopic('HOSTSETT.HLP', '');                                   { Select help for this screen. }
  UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
  LastKey := PickItem(1, 4, Value9, ord(UserArea34), 1, 0, 0);
  if LastKey=13 then begin
    char(Arg10) := Temp21[Value9];
  end;
  CloseWindow;
  UpdateWindows2;
end;


function HostUserGetHostUser2(var Arg9; Arg10: longint): boolean;

  procedure HostUserUpdateDial;
  var
    Total2: longint;
    Total3: longint;

  begin
    UserArea95 := UserArea33;
    Total3 := DosUtil8GetDosUtil85;
    Total2 := TFields17(Arg9).f;
    if TFields17(Arg9).f=0 then begin
      WriteAt(20, 11, RepeatChar(32, 50));
    end else begin
      WriteAt(20, 11, DialogsGetDialogs23(TFields17(Arg9).f)+'  '+NumberField(Total2-Total3, 6)+' days left');
    end;
    Total2 := TFields18(Arg9).f;
    if TFields18(Arg9).f=0 then begin
      WriteAt(20, 12, RepeatChar(32, 50));
    end else begin
      WriteAt(20, 12, DialogsGetDialogs23(TFields18(Arg9).f)+'  '+NumberField(Total3-Total2, 6)+' days since');
    end;
    Total2 := TFields19(Arg9).f;
    if TFields19(Arg9).f=0 then begin
      WriteAt(20, 13, RepeatChar(32, 50));
    end else begin
      WriteAt(20, 13, DialogsGetDialogs23(TFields19(Arg9).f)+'  '+NumberField(Total3-Total2, 6)+' days since');
      WriteAt(52, 13, MenuFmtGetMenuFmt10(TFields20(Arg9).f));
    end;
  end;


begin
  HostUserGetHostUser2 := false;
  { Save the screen for the dialogue. }
  OpenWindow(1, 1, ScreenCols, ScreenRows, char(0), char(0), 0, 0, char(0), '');
  OpenWindow(1, 3, ScreenCols, char(22), UserArea31, UserArea32, 1, 0, HostArea11, ' Record '+LongStr(Arg10)+' ');
  WriteColourAt(18, 0, UserArea31, 'Â');
  ProcessWindows(18, 1, 18, 18, 179);
  WriteAt(18, 19, 'Á');
  WriteColourAt(2, 20, ModeArea39, 'Alt-D Dial user');
  TermKeysUpdateTermKeys16(2, 1, 'N', 'Name');
  TermKeysUpdateTermKeys16(2, 2, 'P', 'Password');
  TermKeysUpdateTermKeys16(2, 3, 'S', 'Security');
  TermKeysUpdateTermKeys16(2, 4, 'O', 'Organisation');
  TermKeysUpdateTermKeys16(2, 5, 'A', 'Address');
  TermKeysUpdateTermKeys16(2, 6, 'D', 'Address');
  TermKeysUpdateTermKeys16(2, 7, 'R', 'Address');
  TermKeysUpdateTermKeys16(2, 8, 'C', 'Comment');
  TermKeysUpdateTermKeys16(2, 9, 'T', 'Data phone');
  TermKeysUpdateTermKeys16(2, 10, 'V', 'Voice phone');
  TermKeysUpdateTermKeys16(2, 11, 'E', 'Expire date');
  TermKeysUpdateTermKeys16(2, 12, 'F', 'First call');
  TermKeysUpdateTermKeys16(2, 13, 'L', 'Last call');
  TermKeysUpdateTermKeys16(2, 14, 'I', 'Time per day');
  TermKeysUpdateTermKeys16(2, 15, 'M', 'Time used today');
  TermKeysUpdateTermKeys16(2, 16, 'G', 'Guest');
  TermKeysUpdateTermKeys16(2, 17, 'K', 'Callback');
  TermKeysUpdateTermKeys16(2, 18, 'H', 'Private path');
  WriteColourAt(20, 1, UserArea33, string(Arg9));                     { Display the text with its screen attribute. }
  WriteAt(20, 2, TermKeysGetTermKeys28(TFields11(Arg9).f));
  WriteAt(20, 3, ClearWrite(TFields21(Arg9).f));
  WriteAt(20, 4, TFields12(Arg9).f);
  WriteAt(20, 5, TFields22(Arg9).f);
  WriteAt(20, 6, TFields23(Arg9).f);
  WriteAt(20, 7, TFields24(Arg9).f);
  WriteAt(20, 8, TFields25(Arg9).f);
  WriteAt(20, 9, TFields26(Arg9).f);
  WriteAt(20, 10, TFields27(Arg9).f);
  WriteAt(20, 14, LongStr(TFields28(Arg9).f));
  WriteAt(20, 15, LongStr(TFields29(Arg9).f));
  WriteAt(20, 16, YesNo(TFields16(Arg9).f and 2=2));
  if TFields30(Arg9).f<>0 then begin
    WriteAt(20, 17, FileArea22);
  end;
  WriteAt(20, 18, TFields31(Arg9).f);
  repeat
    PbFiArea2 := 'NPSOADRCTVEFLIMGKH';
    move(UserArea16, UserArea18, ord(PbFiArea2Ch));                   { Copy the data to the destination. }
    HostUserUpdateDial;
    FormatHelpListFiles(29);
    SetHelpTopic('HOSTSETT.HLP', 'User database manager^n');
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    ModeArea := 1;
    ModeArea36 := 18874707;
    LastKey := PickItem(1, 18, HostArea49, ord(UserArea34), 1, 17, 1);
    if LastKey=288 then begin
      CallArea4 := ord(ShowDialogs2('Send dial command to device', 'Dial voice', 'Dial data', 'Exit', 0, 1));
      if CallArea4Ch in [#1..#2] then begin
        if CallArea4=1 then begin
          TermEngWriteWrite10(CnstArea12View[TFields33(Arg9).f].a+TFields27(Arg9).f+PbSeArea104View[TFields34(Arg9).f].a,
  0);
        end else if CallArea4=2 then begin
          TermEngWriteWrite10(CnstArea12View[TFields33(Arg9).f].a+TFields26(Arg9).f+PbSeArea104View[TFields34(Arg9).f].a,
  0);
        end;
        TermKeysUpdateTermKeys18('Press SPACE after picking up phone');
        LastKey := ScreSaveGetScreSave;                               { Check the keyboard input. }
        if (CallArea4=1) or (CallArea4=2) and ConfirmChoice('Hangup line', 1, 1) then begin
          ReportDialogsCarrier2(0);
        end;
        CloseWindow;
        LastKey := 0;
      end;
    end else if LastKey=339 then begin
      case HostArea49 of
        11: begin
          TFields17(Arg9).f := 0;
          WriteAt(20, 11, RepeatChar(32, 50));
        end;
        12: begin
          TFields18(Arg9).f := 0;
          WriteAt(20, 12, RepeatChar(32, 50));
        end;
        13: begin
          TFields19(Arg9).f := 0;
          TFields20(Arg9).f := 0;
          WriteAt(20, 13, RepeatChar(32, 50));
        end;
      end;
    end else if LastKey=13 then begin
      HostUserGetHostUser2 := true;
      case HostArea49 of
        1: begin
          { Check the keyboard input. }
          LastKey := GetTermEng3(20, HostArea49, 50, TStr50(Arg9));
        end;
        2: begin
          UserArea7 := 0;
          SetDialogsPassword(TFields14(Arg9).f);
          repeat
            LastKey := GetTermEng3(20, HostArea49, 24, TFields2(Arg9).f);
          until (LastKey=27) or DialogsAllocBufferPassword(TFields14(Arg9).f, 24, 1);
          UserArea7 := 1;
          WriteColourAt(20, 2, UserArea33, PadRight(TermKeysGetTermKeys28(TFields11(Arg9).f), 24));
        end;
        3: begin
          HostUserUpdateHostUser8(TFields21(Arg9).f);
          if (TFields21(Arg9).f=83) and (TFields14(Arg9).f=0) then begin
            TermKeysUpdateTermKeys20('Disabling Supervisor flag, must have password defined', 30, 1);
            TFields21(Arg9).f := 78;
          end;
          { Display the text with its screen attribute. }
          WriteColourAt(20, 3, UserArea33, PadRight(ClearWrite(TFields21(Arg9).f), 30));
        end;
        4: begin
          LastKey := GetTermEng3(20, HostArea49, 50, TFields35(Arg9).f);
        end;
        5: begin
          LastKey := GetTermEng3(20, HostArea49, 50, TFields36(Arg9).f);
        end;
        6: begin
          LastKey := GetTermEng3(20, HostArea49, 50, TFields37(Arg9).f);
        end;
        7: begin
          { Check the keyboard input. }
          LastKey := GetTermEng3(20, HostArea49, 50, TFields38(Arg9).f);
        end;
        8: begin
          LastKey := GetTermEng3(20, HostArea49, 50, TFields39(Arg9).f);
        end;
        9: begin
          LastKey := GetTermEng3(20, HostArea49, 25, TFields40(Arg9).f);
        end;
        10: begin
          LastKey := GetTermEng3(20, HostArea49, 25, TFields41(Arg9).f);
        end;
        11: begin
          if TFields17(Arg9).f=0 then begin
            TFields17(Arg9).f := DosUtil8GetDosUtil85+365;
          end;
          DialogsUpdateDigits(TFields17(Arg9).f, ' User record expiration date ');
        end;
        12: begin
          if TFields18(Arg9).f=0 then begin
            TFields18(Arg9).f := DosUtil8GetDosUtil85;
          end;
          DialogsUpdateDigits(TFields18(Arg9).f, ' Date for first call ');
        end;
        13: begin
          if TFields19(Arg9).f=0 then begin
            TFields19(Arg9).f := DosUtil8GetDosUtil85;
          end;
          if TFields20(Arg9).f=0 then begin
            TFields20(Arg9).f := MenuFmtGetMenuFmt7;
          end;
          DialogsUpdateDigits(TFields19(Arg9).f, ' Date for last call ');
          HostUserUpdateDial;
          if (LastKey<>27) and (TFields19(Arg9).f<>0) then begin      { Check the keyboard input. }
            WinPickGetWinPick23(52, HostArea49, ord(UserArea33), SetuArea20, TFields20(Arg9).f);
          end;
        end;
        14: begin
          LastKey := DrawWinPick4(20, HostArea49, ord(UserArea33), SetuArea20, 4, 9999, TFields28(Arg9).f);
          WriteColourAt(20, HostArea49, UserArea33, LongStr(TFields28(Arg9).f));
        end;
        15: begin
          LastKey := DrawWinPick4(20, HostArea49, ord(UserArea33), SetuArea20, 4, 9999, TFields29(Arg9).f);
          { Display the text with its screen attribute. }
          WriteColourAt(20, HostArea49, UserArea33, LongStr(TFields29(Arg9).f));
        end;
        16: begin
          TFields16(Arg9).f := TFields16(Arg9).f xor 2;
          WriteAt(20, 16, YesNo(TFields16(Arg9).f and 2=2));
        end;
        17: begin
          UpdateWindows;
          OpenWindow(CentreCol-12, 6, char(CentreCol+38), char(11), UserArea31, UserArea32, 3, 1, HostArea11,
  ' Callback setting ');
          UserArea95 := UserArea31;
          ProcessWindows(17, 1, 17, 4, ord(UserArea12));
          WriteAt(17, 0, UserArea8);
          WriteAt(17, 5, UserArea9);
          UserArea95 := UserArea32;
          TermKeysUpdateTermKeys16(2, 1, 'C', 'Callback');
          TermKeysUpdateTermKeys16(2, 2, 'D', 'Dial prefix');
          TermKeysUpdateTermKeys16(2, 3, 'I', 'Dial suffix');
          TermKeysUpdateTermKeys16(2, 4, 'P', 'Phone number');
          UserArea95 := UserArea33;
          WriteAt(19, 1, TermKeysGetTermKeys34(TFields30(Arg9).f));
          WriteAt(19, 2, CnstArea12View[TFields33(Arg9).f].a);
          WriteAt(19, 3, PbSeArea104View[TFields34(Arg9).f].a);
          WriteAt(19, 4, TFields42(Arg9).f);
          repeat
            PbFiArea2 := 'CDIP';
            move(UserArea16, UserArea18, ord(PbFiArea2Ch));           { Copy the data to the destination. }
            HelpArea := 'Do you want to call back when this username is entered in the hostmode';
            HelpArea2 := 'Which dial prefix do you want to use for callback and Alt-D';
            HelpArea3 := 'Which dial suffix do you want to use for callback and Alt-D';
            HelpArea4 := 'Which phone number this user has';
            SetHelpTopic('HOSTSETT.HLP', '^hCallback settings^n');
            UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
            LastKey := PickItem(1, 4, HostArea48, ord(UserArea34), 1, 16, 1);
            if LastKey=13 then begin
              case HostArea48 of
                1: begin
                  inc(TFields30(Arg9).f);
                  if TFields30(Arg9).f>2 then begin
                    TFields30(Arg9).f := 0;
                  end;
                  { Display the text with its screen attribute. }
                  WriteColourAt(19, 1, UserArea33, TermKeysGetTermKeys34(TFields30(Arg9).f));
                end;
                2: begin
                  ModemEdUpdateDial3(TFields33(Arg9).f);
                  UserArea95 := UserArea33;
                  WriteAt(19, 2, PadRight(CnstArea12View[TFields33(Arg9).f].a, 30));
                end;
                3: begin
                  ModemEdUpdateDial4(TFields34(Arg9).f);
                  UserArea95 := UserArea33;
                  WriteAt(19, 3, PadRight(PbSeArea104View[TFields34(Arg9).f].a, 25));
                end;
                4: begin
                  { Check the keyboard input. }
                  LastKey := GetTermEng3(19, 4, 25, TFields43(Arg9).f);
                end;
              end;
            end;
          until LastKey=27;
          CloseWindow;
          UpdateWindows2;
          LastKey := 0;
          if TFields30(Arg9).f<>0 then begin
            WriteColourAt(20, HostArea49, UserArea33, FileArea22);
          end else begin
            WriteColourAt(20, HostArea49, UserArea33, ' ');           { Display the text with its screen attribute. }
          end;
        end;
        18: begin
          repeat
            UserArea6 := 1;
            SetuArea12 := WinPickGetWinPick22(20, 18, UserArea33, char(SetuArea20), 45, TFields31(Arg9).f,
  SetuArea-SetuArea2);
            UserArea6 := 0;
            TFields31(Arg9).f := AddBackslash(TrimChars(TFields31(Arg9).f, [32]));
            WriteAt(20, 18, PadRight(TFields31(Arg9).f, 47));
          until TermScrFindDirectory(TFields31(Arg9).f);
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
    WinPArea14 := false;
    WriteAt(1, ord(ScreenRows), RepeatChar(32, ord(ScreenCols)));
    WinPArea14 := true;
  until (LastKey=27) or (LastKey=301);
  CloseWindow;
  CloseWindow;
  LastKey := 0;
end;


function GetHostUser2(Arg10: byte): TStr50;
var
  Addr: pointer;

begin
end;

end.
