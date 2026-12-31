{ Host user database. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit HostUser;
interface
uses Imports;
type
  TObjectView = object
    Fields: record case byte of  { fields }
      255: (x: array[0..127] of byte);  { raw bytes of TObjectView }
      0: (DataView: TFields);  { data view }
      1: (DataView2: TFields3);  { data view2 }
    end;
    constructor InitHostUser2(Arg8: TStr79);
  end;
  TObjectView2 = object
    Fields: record case byte of  { fields }
      255: (x: array[0..127] of byte);  { raw bytes of TObjectView2 }
      0: (DataView: TFields);  { data view }
    end;
    destructor UpdateHostUser;
  end;
  TObjectView3 = object
    Fields: record case byte of  { fields }
      255: (x: array[0..304] of byte);  { raw bytes of TObjectView3 }
      0: (DataPtr: pointer);  { data ptr }
      1: (DataView3: TFields5);  { data view3 }
      2: (DataView4: TFields6);  { data view4 }
      3: (DataView5: TFields7);  { data view5 }
      4: (DataView6: TFields8);  { data view6 }
      5: (DataView7: TItems);  { data view7 }
    end;
    constructor InitHostUser(Arg8: TStr79);
  end;
  TObjectView4 = object
    Fields: record case byte of  { fields }
      255: (x: array[0..304] of byte);  { raw bytes of TObjectView4 }
    end;
    destructor HostUserUpdateHostUser;
  end;
  TObjectView5 = object x: array[0..127] of byte;  { raw bytes of TObjectView5 }
    constructor InitHostUser2(Arg8: TStr79);
  end;
  PObjectView = ^TObjectView5;
function ClearWrite(Arg10: char): TStr20;
function SeekRead(var Arg7; Arg9: longint; var Arg10): integer;
function SeekWrite(var Arg7; Arg9: longint; var Arg10): word;
procedure SeekHostUser(var Arg10);
function GetCopy(var Arg10): longint;
procedure HostUserUpdateHostUser2(Arg9: longint; var Arg10);
function GetHostUser(Arg10: word): TStr20;
procedure HostUserUpdateHostUser3(var Arg10);
procedure ClearHostUser(Arg9: longint; var Arg10);
function HostUserGetHostUser(Arg9: byte; var Arg10): TStr50;
procedure HostUserUpdateHostUser8(var Arg10);
function HostUserGetHostUser2(var Arg9; Arg10: longint): boolean;
function HostUserGetKeyboard(Arg10: byte): TStr50;
implementation
{ Initialize the TObjectView5 instance. }
constructor TObjectView5.InitHostUser2(Arg8: TStr79);
begin end;

{ Dispatch on Arg10. }
function ClearWrite(Arg10: char): TStr20;

begin
  case Arg10 of
    #83: begin
      ClearWrite := 'Supervisor';
    end;
    #67: begin
      ClearWrite := 'Co-Sysop';
    end;
    #80: begin
      ClearWrite := 'Privileged 0';
    end;
    #49..#57: begin
      ClearWrite := 'Privileged '+Arg10;
    end;
  else
    ClearWrite := 'Normal';
  end;
end;


{ Initialize the TObjectView instance. }
constructor TObjectView.InitHostUser2(Arg8: TStr79);
var
  Temp: TByteArray86;  { temp }
  Value: byte;
  Temp2: TByteArray27;  { temp2 }
  Value2: byte;
  Value3: byte;
  Value4: byte;
  Temp3: TByteArray11;  { temp3 }
  Temp4: TStr25;  { temp4 }
  Temp5: TByteArray280;  { temp5 }
  Value5: byte;
  Value6: byte;
  Temp6: TByteArray76;  { temp6 }
  Temp7: TStr50 absolute Temp6;
  Temp8: TFields2 absolute Temp6;
  Temp9: TStr50 absolute Temp6;

begin
  FaxArea12 := chr(194);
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


{ Run cleanup for the TObjectView2 instance. }
destructor TObjectView2.UpdateHostUser;

begin
  close(Fields.DataView);                                             { Release the file handle. }
  if ioresult<>0 then begin
  end;
end;


{ Call seek and compute the return value. }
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


{ Call seek and compute the return value. }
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


{ Update Addr, Total and call SeekRead. }
procedure SeekHostUser(var Arg10);
var
  Addr: longint;  { argument to SeekRead }
  Total: longint;  { argument to SeekWrite }
  Temp10: TByteArray86;  { temp10 }
  Value7: byte;
  Temp11: TByteArray425;  { argument to SeekRead }

begin
  Addr := 0;
  Total := 0;
  {$I+}for Addr := 0 to filesize(TFields(Arg10))-1 do begin{$I-}      { Get the file length in records. }
    SeekRead(Temp11, Addr, byte(Arg10));
    if Value7 and 1=0 then begin
      SeekWrite(Temp11, Total, byte(Arg10));
      inc(Total, 1);
    end;
  end;
  {$I+}seek(TFields(Arg10), Total); {$I-}
  {$I+}truncate(TFields(Arg10)); {$I-}
end;


{ Return filesize(TFields(Arg10)). }
function GetCopy(var Arg10): longint;

begin
  {$I+}GetCopy := filesize(TFields(Arg10)); {$I-}                     { Get the file length in records. }
end;


{ Initialize the TObjectView3 instance. }
constructor TObjectView3.InitHostUser(Arg8: TStr79);
var
  Value8: byte;

begin
  Fields.DataPtr := nil;
  Fields.DataPtr := new(PObjectView, InitHostUser2(Arg8));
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
  OpenWindow(1, 1, ScreenCols, ScreenRows, UserArea26, UserArea28, 0, 0, UserArea27, '');
  WriteColourAt(1, 1, ModeArea37, 'Terminate User Editor');
  WriteColourAt(36, 1, SetuArea17, #27#26);
  WriteColourAt(1, 2, ProtArea12, RepeatChar(196, ord(ScreenCols)));
  WriteColourAt(1, ord(ScreenRows)-1, ProtArea12, RepeatChar(196, ord(ScreenCols)));
  WriteColourAt(1, ord(ScreenRows), ModeArea37,
  'Enter=Edit A=Add C=Copy Del=Delete X=Export S=Search,N=Next P=Pack G=Sort M=Msg');
end;


{ Run cleanup for the TObjectView4 instance. }
destructor TObjectView4.HostUserUpdateHostUser;
var
  Value9: byte;

begin
end;


{ Call TFields6 and TFields7. }
procedure HostUserUpdateHostUser2(Arg9: longint; var Arg10);
var
  Value10: integer;
  Value11: byte;

begin
  if Arg9<0 then begin
    Arg9 := 0;
  end;
  Value11 := 0;
  Value10 := 0;
  while (Value10=0) and (Value11<TFields5(Arg10).f) do begin
    Value10 := SeekRead(PByte(TItems(Arg10)[Value11+1])^, word(Value11)+Arg9, PByte(pointer(Arg10))^);
    if Value10=0 then begin
      inc(Value11);
    end;
  end;
  TFields6(Arg10).f := Arg9;
  TFields7(Arg10).f := word(Value11);
end;


{ Compute the result using DialogsGetDialogs23. }
function GetHostUser(Arg10: word): TStr20;

begin
  if Arg10=0 then begin
    GetHostUser := '           ';
  end else begin
    GetHostUser := DialogsGetDialogs23(Arg10);
  end;
end;


{ Update Temp14, Temp12 and call WriteColourAt. }
procedure HostUserUpdateHostUser3(var Arg10);
var
  Value9: byte;
  Value10: TByteArray1;
  Value11: byte;
  Temp12: TStr50;  { argument to StrUtilGetStrUtil50 }
  Temp13: TByteArray1;  { temp13 }
  Temp14: TStr132;  { argument to PadRight }
  Value12: byte absolute Temp12;

begin
  for Value9 := 1 to TFields5(Arg10).f do begin
    if word(Value9)<=TFields7(Arg10).f then begin
      with PView(TItems(Arg10)[Value9])^ do begin
        if FieldValue and 1=1 then begin
          Temp14 := FileArea29;
        end else begin
          Temp14 := ' ';
        end;
        Temp14 := Temp14+NumberField(word(Value9)+TFields6(Arg10).f, 5)+' '+PadRight(StrUtilGetStrUtil50(FieldText, 27),
  28);
        case TFields9(Arg10).f of
          1: begin
            Temp12 := FieldText2;
            if Value12=0 then begin
              Temp12 := FieldText3;
            end;
            if Value12=0 then begin
              Temp12 := FieldText4;
            end;
            if Value12=0 then begin
              Temp12 := FieldText5;
            end;
            Temp14 := Temp14+PadRight(StrUtilGetStrUtil50(Temp12, 32), 33)+PadRight(ClearWrite(char(FieldValue2)), 12);
          end;
          2: begin
            Temp14 := Temp14+PadRight(StrUtilGetStrUtil50(FieldText6, 21), 22)+PadRight(StrUtilGetStrUtil50(FieldText7,
  21), 22);
          end;
          3: begin
            Temp14 := Temp14+FieldText8;
          end;
          4: begin
            if (FieldWord<>0) and (FieldWord2<>0) then begin
              Temp14 := Temp14+'1st: '+GetHostUser(FieldWord)+' Last: '+GetHostUser(FieldWord2)+' '+MenuFmtGetMenuFmt10(
  FieldWord3);
            end;
          end;
        end;
        { Display the text with its screen attribute. }
        WriteColourAt(1, Value9+1+1, UserArea28, PadRight(Temp14, ord(ScreenCols)));
      end;
    end else begin
      WriteColourAt(1, Value9+1+1, UserArea28, RepeatChar(32, ord(ScreenCols)));
    end;
  end;
end;


{ Fill the buffer at Temp18. }
procedure ClearHostUser(Arg9: longint; var Arg10);
var
  Temp15: TByteArray114;  { temp15 }
  Value13: byte;
  Value14: byte;
  Value15: byte;
  Temp16: TByteArray1;  { temp16 }
  Num: word;
  Temp17: TByteArray314;  { temp17 }
  Value16: byte;
  Letter: char;  { letter }
  Temp18: TByteArray76;  { argument to fillchar }

begin
  if Arg9=(-1) then begin
    fillchar(Temp18, 512, 0);                                         { Initialise the work area. }
    Value15 := 1;
    Value14 := 1;
    Letter := chr(78);
    Letter := HostArea43;
    Num := HostArea44;
  end else begin
    SeekRead(Temp18, Arg9, PByte(pointer(Arg10))^);
  end;
  SeekWrite(Temp18, GetCopy(PByte(pointer(Arg10))^), PByte(pointer(Arg10))^);
end;


{ Write "Written :" and other text. }
function HostUserGetHostUser(Arg9: byte; var Arg10): TStr50;
var
  Addr: longint;  { addr }
  Total: longint;  { total }
  Value17: byte;
  Value18: byte absolute Total;
  Value19: byte absolute Addr;

  { Update Total2, Total and call SeekRead. }
  procedure HostUserUpdateHostUser4;
  var
    Temp19: TByteArray154;  { temp19 }
    Temp20: TByteArray26;  { temp20 }
    Temp21: TByteArray102;  { temp21 }
    Temp22: TByteArray102;  { temp22 }
    Temp23: TByteArray128;  { argument to SeekRead }
    Flag: boolean;  { boolean for HostUserUpdateHostUser4 }
    Temp24: TByteArray1;  { temp24 }
    Total2: longint;  { argument to SeekRead }
    Temp25: TStr127 absolute Temp23;
    Temp26: TFields11 absolute Temp23;
    Temp27: TFields12 absolute Temp23;
    Temp28: TStr101 absolute Temp22;
    Temp29: TFields11 absolute Temp22;
    Temp30: TStr101 absolute Temp21;
    Temp31: TFields11 absolute Temp21;
    Temp32: TStr25 absolute Temp20;
    Temp33: TStr153 absolute Temp19;
    Temp34: TFields13 absolute Temp19;

  begin
    if (Addr<=1) or (Total>=Addr) then begin
      exit;
    end;
    Total2 := Total;
    repeat
      inc(Total2, 1);
      SeekRead(Temp23, Total2-1, PByte(pointer(Arg10))^);
      { Locate the text in the string. }
      Flag := (pos(TFields10(Arg10).f, UpdateApmiApmo4(Temp25))>0) or ((pos(TFields10(Arg10).f, UpdateApmiApmo4(
  Temp26.f))>0) or ((pos(TFields10(
    Arg10).f, UpdateApmiApmo4(Temp27.f))>0) or ((pos(TFields10(Arg10).f, UpdateApmiApmo4(Temp28))>0) or ((pos(TFields10(
  Arg10).f, UpdateApmiApmo4(
    Temp29.f))>0) or ((pos(TFields10(Arg10).f, UpdateApmiApmo4(Temp30))>0) or ((pos(TFields10(Arg10).f, UpdateApmiApmo4(
  Temp31.f))>0) or
    ((pos(TFields10(Arg10).f, UpdateApmiApmo4(Temp32))>0) or ((pos(TFields10(Arg10).f, UpdateApmiApmo4(Temp33))>0) or (
  pos(TFields10(Arg10).f,
    UpdateApmiApmo4(Temp34.f))>0)))))))));
    until (Total2>=Addr) or (GetScreSave or Flag);
    if Flag then begin
      Total := Total2;
      if word(TFields5(Arg10).f)>=Addr then begin
        Value17 := Value18;
      end else if Addr-Total>=word(TFields5(Arg10).f) then begin
        Value17 := 1;
      end else begin
        Value17 := word(TFields5(Arg10).f)-(Addr-Total);
      end;
      HostUserUpdateHostUser2(Total-word(Value17), pointer(Arg10));
      HostUserUpdateHostUser3(pointer(Arg10));
    end;
  end;


  { Update SetuArea8 and call HostUserUpdateHostUser4. }
  procedure UpdateSearch;

  begin
    SetuArea8 := 1;
    if TermKeysGetTermKeys30(TFields10(Arg10).f, 'Search users', 50, SetuArea)=13 then begin
      HostUserUpdateHostUser4;
    end;
    SetuArea8 := 0;
  end;


  { Update Total and call HostUserUpdateHostUser2. }
  procedure HostUserUpdateHostUser5;

  begin
    Value17 := 1;
    Total := 1;
    HostUserUpdateHostUser2(0, pointer(Arg10));
    HostUserUpdateHostUser3(pointer(Arg10));
  end;


  { Call HostUserUpdateHostUser2 and HostUserUpdateHostUser3. }
  procedure HostUserUpdateHostUser6;

  begin
    if word(TFields5(Arg10).f)<Addr then begin
      Value17 := TFields5(Arg10).f;
    end else begin
      Value17 := Value19;
    end;
    Total := Addr;
    HostUserUpdateHostUser2(Total-word(TFields5(Arg10).f), pointer(Arg10));
    HostUserUpdateHostUser3(pointer(Arg10));
  end;


  { Call HostUserUpdateAddress. }
  procedure HostUserUpdateHostUser7;
  var
    Value20: byte;
    Temp35: TByteArray5;  { temp35 }
    Value21: byte;

    { Dispatch on Value20 and call TermKeysUpdateTermKeys18, SeekRead. }
    procedure HostUserUpdateAddress;
    var
      Total3: longint;  { argument to SeekRead }
      Total4: longint;  { GetCopy result }
      Total5: longint;  { total5 }
      Total6: longint;
      Total7: longint;  { argument to SeekRead }
      Total8: longint;  { argument to SeekRead }
      Temp36: TByteArray124;  { temp36 }
      Num2: word;
      Num3: word;
      Temp37: TByteArray26;  { temp37 }
      Temp38: TByteArray26;  { temp38 }
      Temp39: TByteArray102;  { temp39 }
      Temp40: TByteArray102;  { temp40 }
      Temp41: TByteArray128;  { argument to SeekRead }
      Temp42: TByteArray124;  { temp42 }
      Num4: word;
      Num5: word;
      Temp43: TByteArray26;  { temp43 }
      Temp44: TByteArray26;  { temp44 }
      Temp45: TByteArray102;  { temp45 }
      Temp46: TByteArray102;  { temp46 }
      Temp47: TByteArray128;  { argument to SeekRead }
      Value22: byte;
      Temp48: TStr127 absolute Temp41;
      Temp49: TStr127 absolute Temp47;
      Temp50: TFields12 absolute Temp41;
      Temp51: TFields12 absolute Temp47;
      Temp52: TStr101 absolute Temp40;
      Temp53: TStr101 absolute Temp46;
      Temp54: TFields11 absolute Temp40;
      Temp55: TFields11 absolute Temp46;
      Temp56: TStr101 absolute Temp39;
      Temp57: TStr101 absolute Temp45;
      Temp58: TFields11 absolute Temp39;
      Temp59: TFields11 absolute Temp45;
      Temp60: TStr25 absolute Temp38;
      Temp61: TStr25 absolute Temp44;
      Temp62: TStr25 absolute Temp37;
      Temp63: TStr25 absolute Temp43;

    begin
      TermKeysUpdateTermKeys18('Sorting...');
      Total3 := 0;
      Total4 := GetCopy(PByte(pointer(Arg10))^)-1;
      Total5 := (Total4-Total3+1) div 2;
      Total4 := Total4-Total3+1;
      while Total5>0 do begin
        for Total6 := Total5+1 to Total4 do begin
          Total7 := Total6-Total5;
          while Total7>0 do begin
            Total8 := Total7+Total5;
            SeekRead(Temp41, Total7+Total3-1, PByte(pointer(Arg10))^);
            SeekRead(Temp47, Total8+Total3-1, PByte(pointer(Arg10))^);
            Value22 := 0;
            case Value20 of
              1: begin
                if UpdateApmiApmo4(Temp48)<=UpdateApmiApmo4(Temp49) then begin
                  Value22 := 1;
                end;
              end;
              2: begin
                if UpdateApmiApmo4(Temp50.f)<=UpdateApmiApmo4(Temp51.f) then begin
                  Value22 := 1;
                end;
              end;
              3: begin
                if UpdateApmiApmo4(Temp52)<=UpdateApmiApmo4(Temp53) then begin
                  Value22 := 1;
                end;
              end;
              4: begin
                if UpdateApmiApmo4(Temp54.f)<=UpdateApmiApmo4(Temp55.f) then begin
                  Value22 := 1;
                end;
              end;
              5: begin
                if UpdateApmiApmo4(Temp56)<=UpdateApmiApmo4(Temp57) then begin
                  Value22 := 1;
                end;
              end;
              6: begin
                if UpdateApmiApmo4(Temp58.f)<=UpdateApmiApmo4(Temp59.f) then begin
                  Value22 := 1;
                end;
              end;
              7: begin
                if UpdateApmiApmo4(Temp60)<=UpdateApmiApmo4(Temp61) then begin
                  Value22 := 1;
                end;
              end;
              8: begin
                if UpdateApmiApmo4(Temp62)<=UpdateApmiApmo4(Temp63) then begin
                  Value22 := 1;
                end;
              end;
              9: begin
                if Num3>=Num5 then begin
                  Value22 := 1;
                end;
              end;
              10: begin
                if Num2<=Num4 then begin
                  Value22 := 1;
                end;
              end;
            end;
            if Value22<>0 then begin
              Total7 := 0;
            end else begin
              SeekWrite(Temp47, Total7+Total3-1, PByte(pointer(Arg10))^);
              SeekWrite(Temp41, Total8+Total3-1, PByte(pointer(Arg10))^);
              Total7 := Total7-Total5;
            end;
          end;
        end;
        Total5 := Total5 div 2;
      end;
      CloseWindow;
    end;


  begin
    Value20 := DialogsGetDialogs27('Select sort type', 'Name', 'Organisation', 'Address 1', 'Address 2', 'Address 3',
  'Comment',
    'Data phone', 'Voice phone', 'Expire date', 'First call', 11, 1);
    if (Value20<=10) and ConfirmChoice('Are you sure', 0, 1) then begin
      HostUserUpdateAddress;
    end;
  end;


  { Write "Terminate user database exported" and other text. }
  procedure WriteUser;
  var
    Temp64: TByteArray86;  { temp64 }
    Value23: byte;
    Temp65: TByteArray29;  { temp65 }
    Value24: byte;
    Value25: byte;
    Num6: word;
    Num7: word;
    Num8: word;
    Num9: word;
    Num10: word;
    Temp19: TStr25;  { argument to writeln }
    Temp20: TStr25;  { argument to writeln }
    Temp21: TByteArray102;  { temp21 }
    Temp22: TByteArray102;  { temp22 }
    Temp66: TByteArray52;  { temp66 }
    Temp23: TByteArray76;  { temp23 }
    Temp25: TStr75 absolute Temp23;
    Temp26: TFields14 absolute Temp23;
    Temp27: TFields2 absolute Temp23;
    Value26: byte absolute Temp66;
    Temp67: TFields15 absolute Temp66;
    Temp68: TStr101 absolute Temp22;
    Temp69: TFields11 absolute Temp22;
    Temp70: TStr101 absolute Temp21;
    Temp71: TFields11 absolute Temp21;
    Temp72: TFields15 absolute Temp65;

  begin
    if ConfirmChoice('Export user database', 0, 0) then begin
      FidoArea18 := ConfirmChoice('Export passwords', 0, 0);
      assign(PbFiArea18, HostArea29+'T-USERS.TXT');                   { Associate the file with its DOS name. }
      rewrite(PbFiArea18);
      if ioresult=0 then begin
        TermKeysUpdateTermKeys18('Exporting to T-USERS.TXT');
        writeln(PbFiArea18, CentreText('Terminate user database exported '+MenuFmtGetMenuFmt6+' '+MenuFmtReadTime2, 40));
        writeln(PbFiArea18, RepeatChar(196, 79));
        for CallArea5 := 0 to filesize(PFields(pointer(Arg10))^)-1 do begin
          if (SeekRead(Temp25, CallArea5, PByte(pointer(Arg10))^)>=0) and (Value23 and 1=0) then begin
            writeln(PbFiArea18, 'Record       : '+LongStr(CallArea5+1));
            writeln(PbFiArea18, 'Name         : '+Temp25);
            if FidoArea18 then begin
              Temp27.f := RepeatChar(46, Temp26.f);
            end;
            writeln(PbFiArea18, 'Password     : '+Temp27.f);          { Finish the output line. }
            writeln(PbFiArea18, 'Security     : '+ClearWrite(char(Value26)));
            writeln(PbFiArea18, 'Organisation : '+Temp67.f);
            writeln(PbFiArea18, 'Address      : '+Temp68);
            writeln(PbFiArea18, 'Address      : '+Temp69.f);
            writeln(PbFiArea18, 'Address      : '+Temp70);
            writeln(PbFiArea18, 'Comment      : '+Temp71.f);
            writeln(PbFiArea18, 'Data phone   : '+Temp20);
            writeln(PbFiArea18, 'Voice phone  : '+Temp19);
            writeln(PbFiArea18, 'Expire       : '+DialogsGetDialogs23(Num10));
            { Finish the output line. }
            writeln(PbFiArea18, 'First date   : '+DialogsGetDialogs23(Num9));
            writeln(PbFiArea18, 'Last call    : '+DialogsGetDialogs23(Num8)+' '+MenuFmtGetMenuFmt10(Num7));
            writeln(PbFiArea18, 'Time per day : '+LongStr(Num6));
            writeln(PbFiArea18, 'Callback     : '+TermKeysGetTermKeys34(Value25));
            writeln(PbFiArea18, 'Callback #   : '+Temp72.f);
            writeln(PbFiArea18);
          end;
        end;
        writeln(PbFiArea18, RepeatChar(196, 79));
        CloseWindow;
        NodeArea8 := ioresult;                                        { Check the file operation. }
        close(PbFiArea18);
      end;
      HostUserUpdateHostUser5;
    end;
  end;


begin
  HostUserGetHostUser := '';
  LastKey := 0;                                                       { Check the keyboard input. }
  Value17 := 1;
  Total := 1;
  HostUserUpdateHostUser2(TFields6(Arg10).f, pointer(Arg10));
  TFields9(Arg10).f := 1;
  HostUserUpdateHostUser3(pointer(Arg10));
  repeat
    SetHelpTopic('HOSTSETT.HLP', 'User database manager^n');
    WinPArea18 := false;
    WriteColourAt(ord(ScreenCols)-24, 1, SetuArea17, MenuFmtReadTime2+' ('+copy(WeekdayNamesView[ord(MenuFmtGetMenuFmt8)],
  1, 3)+')  '+MenuFmtGetMenuFmt6);
    WinPArea18 := true;
    Addr := GetCopy(PByte(pointer(Arg10))^);
    UpdateOpCrt5(9, Value17+1+1);
    ColourRect(1, Value17+1+1, ord(ScreenCols), Value17+1+1, ord(ModeArea38));
    LastKey := GetWinPick10(ScreSaveGetScreSave);                     { Check the keyboard input. }
    ColourRect(1, Value17+1+1, ord(ScreenCols), Value17+1+1, ord(UserArea28));
    case LastKey of
      315: begin
        SetupIntlUpdateSetupIntl15;
      end;
      13, 69: begin
        if Addr>0 then begin
          if Arg9<>0 then begin
            HostUserGetHostUser := PString(TItems(Arg10)[Value17])^;
            LastKey := 27;                                            { Check the keyboard input. }
          end else if HostUserGetHostUser2(PString(TItems(Arg10)[Value17])^, Total) and ConfirmChoice('Save changes', 0,
  1) then begin
            SeekWrite(PString(TItems(Arg10)[Value17])^, Total-1, PByte(pointer(Arg10))^);
            HostUserUpdateHostUser2(Total-word(Value17), pointer(Arg10));
            HostUserUpdateHostUser3(pointer(Arg10));
          end;
        end;
      end;
      327: begin
        HostUserUpdateHostUser5;
      end;
      335: begin
        HostUserUpdateHostUser6;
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
        if (Addr>0) and (Total<Addr) then begin
          inc(Total, 1);
          if Value17=TFields5(Arg10).f then begin
            HostUserUpdateHostUser2(Total-word(Value17), pointer(Arg10));
            HostUserUpdateHostUser3(pointer(Arg10));
          end else begin
            inc(Value17);
          end;
        end;
      end;
      328: begin
        if (Addr>0) and (Total>1) then begin
          dec(Total, 1);
          if Value17=1 then begin
            HostUserUpdateHostUser2(Total-word(Value17), pointer(Arg10));
            HostUserUpdateHostUser3(pointer(Arg10));
          end else begin
            dec(Value17);
          end;
        end;
      end;
      329: begin
        if Total>1 then begin
          dec(Total, word(TFields5(Arg10).f));
          if Total<1 then begin
            Total := 1;
          end;
          Value17 := 1;
          HostUserUpdateHostUser2(Total-word(Value17), pointer(Arg10));
          HostUserUpdateHostUser3(pointer(Arg10));
        end;
      end;
      337: begin
        if Total<Addr then begin
          inc(Total, word(TFields5(Arg10).f));
          if Total>Addr then begin
            Total := Addr;
          end;
          if word(TFields5(Arg10).f)<Addr then begin
            Value17 := TFields5(Arg10).f;
          end else begin
            Value17 := Value19;
          end;
          HostUserUpdateHostUser2(Total-word(TFields5(Arg10).f), pointer(Arg10));
          HostUserUpdateHostUser3(pointer(Arg10));
        end;
      end;
      339: begin
        if Total>0 then begin
          PFields16(TItems(Arg10)[Value17])^.f := PFields16(TItems(Arg10)[Value17])^.f xor 1;
          SeekWrite(PString(TItems(Arg10)[Value17])^, Total-1, PByte(pointer(Arg10))^);
          HostUserUpdateHostUser2(Total-word(Value17), pointer(Arg10));
          HostUserUpdateHostUser3(pointer(Arg10));
        end;
      end;
      65, 338: begin
        ClearHostUser(-1, pointer(Arg10));
        Addr := GetCopy(PByte(pointer(Arg10))^);
        HostUserUpdateHostUser6;
      end;
      67, 302: begin
        ClearHostUser(Total-1, pointer(Arg10));
        Addr := GetCopy(PByte(pointer(Arg10))^);
        HostUserUpdateHostUser6;
      end;
      80: begin
        if (Addr>0) and ConfirmChoice('Pack user base', 0, 0) then begin
          SeekHostUser(PByte(pointer(Arg10))^);
          Value17 := 1;
          Total := 1;
          HostUserUpdateHostUser2(0, pointer(Arg10));
          HostUserUpdateHostUser3(pointer(Arg10));
        end;
      end;
      88: begin
        WriteUser;
      end;
      71: begin
        HostUserUpdateHostUser7;
        Value17 := 1;
        Total := 1;
        HostUserUpdateHostUser2(0, pointer(Arg10));
        HostUserUpdateHostUser3(pointer(Arg10));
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
      77: begin
        PbFiArea2 := chr(0);
        if TermKeysGetTermKeys30(PbFiArea2Text, 'Subject for message', 65, SetuArea)<>65535 then begin
          assign(PbFiArea18, HostArea29+'T-MSG.TMP');                 { Associate the file with its DOS name. }
          rewrite(PbFiArea18);
          if ioresult=0 then begin
            {$I+}writeln(PbFiArea18, RepeatChar(61, 79)); {$I-}
            {$I+}writeln(PbFiArea18, 'Written : '+ReplaceChars(MenuFmtGetMenuFmt6, [32], 48)+' '+MenuFmtReadTime2); {$I-}
            {$I+}writeln(PbFiArea18, 'From    : '+ImpoArea9); {$I-}
            {$I+}writeln(PbFiArea18, 'To      : '+PString(TItems(Arg10)[Value17])^); {$I-}
            {$I+}writeln(PbFiArea18, 'Subject : '+PbFiArea2Text); {$I-}
            {$I+}writeln(PbFiArea18, RepeatChar(61, 79)+#13#10+#13#10+#13#10); {$I-}
            close(PbFiArea18);
            if ioresult=0 then begin                                  { Check the file operation. }
            end;
          end;
          ReportDialogsEditor(HostArea29+'T-MSG.TMP '+GetLine(8));
          LastKey := 0;
          FindFirst(HostArea29+'T-MSG.TMP', 32, PbSeArea408);
          if (DosStatus=0) and ((NodeArea16>2) and ConfirmChoice('Save message to '+PString(TItems(Arg10)[Value17])^, 0,
  1)) then begin
            assign(FidoArea42, HostArea29+'T-MSG.BBS');
            append(FidoArea42);
            if ioresult<>0 then begin
              rewrite(FidoArea42);                                    { Start a new file. }
              if ioresult=0 then begin
              end;
            end;
            {$I+}writeln(FidoArea42, '[MSGBEGIN]'); {$I-}
            reset(PbFiArea18);
            if ioresult=0 then begin
              {$I+}while not eof(PbFiArea18) do begin{$I-}
                {$I+}readln(PbFiArea18, PbFiArea2Text); {$I-}
                {$I+}writeln(FidoArea42, PbFiArea2Text); {$I-}
              end;
              close(PbFiArea18);                                      { Release the file handle. }
              if ioresult=0 then begin
              end;
            end;
            {$I+}writeln(FidoArea42, '[MSGEND]'); {$I-}
            close(FidoArea42);
            if ioresult=0 then begin
            end;
          end;
        end;
      end;
    end;
  until (LastKey=27) or (LastKey=301);                                { Check the keyboard input. }
  LastKey := 0;
end;


{ Update UserArea76, Temp73, CnstArea3View and call WinPickUpdateWinPick17. }
procedure HostUserUpdateHostUser8(var Arg10);
var
  Value9: byte;
  Value10: byte;
  Temp73: TStr13;  { temp73 }
  Temp74: TCharArray14 absolute Temp73;

begin
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-10, 6, char(CentreCol+10), char(20), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Change security ');
  UserArea76 := UserArea28;
  WriteAt(2, 1, ClearWrite(char(78)));
  WriteAt(2, 2, ClearWrite(char(80)));
  for Value10 := 1 to 9 do begin
    WriteAt(2, Value10+1+1, ClearWrite(char(Value10+48)));
  end;
  WriteAt(2, 12, ClearWrite(char(67)));
  WriteAt(2, 13, ClearWrite(char(83)));
  ColourRect(2, 1, 2, 2, ord(ModeArea37));
  ColourRect(13, 3, 13, 11, ord(ModeArea37));
  ColourRect(2, 12, 2, 13, ord(ModeArea37));
  Temp73 := 'NP123456789CS';
  Value9 := pos(char(Arg10), Temp73);                                 { Locate the text in the string. }
  for Value10 := 1 to 13 do begin
    CnstArea3View[Value10] := Temp74[Value10];
  end;
  SetHelpTopic('HOSTSETT.HLP', '');
  ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
  LastKey := PickItem(1, 13, Value9, ord(ModeArea38), 1, 0, 0);
  if LastKey=13 then begin
    char(Arg10) := Temp74[Value9];
  end;
  CloseWindow;
  WinPickUpdateWinPick18;
end;


{ Write "Send dial command to device". }
function HostUserGetHostUser2(var Arg9; Arg10: longint): boolean;

  { Write "Send dial command to device". }
  procedure HostUserUpdateDial;
  var
    Total9: longint;  { TFields17 result }
    Total10: longint;  { argument to NumberField }

  begin
    UserArea76 := SetuArea17;
    Total10 := DosUtil8GetDosUtil85;
    Total9 := TFields17(Arg9).f;
    if TFields17(Arg9).f=0 then begin
      WriteAt(20, 11, RepeatChar(32, 50));
    end else begin
      WriteAt(20, 11, DialogsGetDialogs23(TFields17(Arg9).f)+'  '+NumberField(Total9-Total10, 6)+' days left');
    end;
    Total9 := TFields18(Arg9).f;
    if TFields18(Arg9).f=0 then begin
      WriteAt(20, 12, RepeatChar(32, 50));
    end else begin
      WriteAt(20, 12, DialogsGetDialogs23(TFields18(Arg9).f)+'  '+NumberField(Total10-Total9, 6)+' days since');
    end;
    Total9 := TFields19(Arg9).f;
    if TFields19(Arg9).f=0 then begin
      WriteAt(20, 13, RepeatChar(32, 50));
    end else begin
      WriteAt(20, 13, DialogsGetDialogs23(TFields19(Arg9).f)+'  '+NumberField(Total10-Total9, 6)+' days since');
      WriteAt(52, 13, MenuFmtGetMenuFmt10(TFields20(Arg9).f));
    end;
  end;


begin
  HostUserGetHostUser2 := false;
  { Save the screen for the dialogue. }
  OpenWindow(1, 1, ScreenCols, ScreenRows, char(0), char(0), 0, 0, char(0), '');
  OpenWindow(1, 3, ScreenCols, char(22), UserArea26, UserArea28, 1, 0, UserArea27, ' Record '+LongStr(Arg10)+' ');
  WriteColourAt(18, 0, UserArea26, 'Â');
  ProcessWindows(18, 1, 18, 18, 179);
  WriteAt(18, 19, 'Á');
  WriteColourAt(2, 20, ModeArea37, 'Alt-D Dial user');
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
  WriteColourAt(20, 1, SetuArea17, string(Arg9));                     { Display the text with its screen attribute. }
  WriteAt(20, 2, TermKeysGetTermKeys28(TFields11(Arg9).f));
  WriteAt(20, 3, ClearWrite(char(TFields21(Arg9).f)));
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
    WriteAt(20, 17, FileArea29);
  end;
  WriteAt(20, 18, TFields31(Arg9).f);
  repeat
    PbFiArea2Text := 'NPSOADRCTVEFLIMGKH';
    move(HostArea11, HostArea27, ord(PbFiArea2));                     { Copy the data to the destination. }
    HostUserUpdateDial;
    FormatHelpListFiles(29);
    SetHelpTopic('HOSTSETT.HLP', 'User database manager^n');
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    ModeArea := 1;
    ModeArea35 := 18874707;
    LastKey := PickItem(1, 18, HostArea67, ord(ModeArea38), 1, 17, 1);
    if LastKey=288 then begin
      CallArea4 := ord(ShowDialogs2('Send dial command to device', 'Dial voice', 'Dial data', 'Exit', 0, 1));
      if CallArea4Ch in [#1..#2] then begin
        if CallArea4=1 then begin
          TermEngWriteWrite10(CnstArea12View[TFields33(Arg9).f].a+TFields27(Arg9).f+PbSeArea106View[TFields34(Arg9).f].a,
  0);
        end else if CallArea4=2 then begin
          TermEngWriteWrite10(CnstArea12View[TFields33(Arg9).f].a+TFields26(Arg9).f+PbSeArea106View[TFields34(Arg9).f].a,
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
      case HostArea67 of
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
      case HostArea67 of
        1: begin
          { Check the keyboard input. }
          LastKey := GetTermEng3(20, HostArea67, 50, TStr50(Arg9));
        end;
        2: begin
          UserArea6 := 0;
          SetDialogsPassword(TFields14(Arg9).f);
          repeat
            LastKey := GetTermEng3(20, HostArea67, 24, TFields2(Arg9).f);
          until (LastKey=27) or DialogsAllocBufferPassword(TFields14(Arg9).f, 24, 1);
          UserArea6 := 1;
          WriteColourAt(20, 2, SetuArea17, PadRight(TermKeysGetTermKeys28(TFields11(Arg9).f), 24));
        end;
        3: begin
          HostUserUpdateHostUser8(TFields21(Arg9).f);
          if (TFields21(Arg9).f=83) and (TFields14(Arg9).f=0) then begin
            TermKeysUpdateTermKeys20('Disabling Supervisor flag, must have password defined', 30, 1);
            TFields21(Arg9).f := 78;
          end;
          { Display the text with its screen attribute. }
          WriteColourAt(20, 3, SetuArea17, PadRight(ClearWrite(char(TFields21(Arg9).f)), 30));
        end;
        4: begin
          LastKey := GetTermEng3(20, HostArea67, 50, TFields35(Arg9).f);
        end;
        5: begin
          LastKey := GetTermEng3(20, HostArea67, 50, TFields36(Arg9).f);
        end;
        6: begin
          LastKey := GetTermEng3(20, HostArea67, 50, TFields37(Arg9).f);
        end;
        7: begin
          { Check the keyboard input. }
          LastKey := GetTermEng3(20, HostArea67, 50, TFields38(Arg9).f);
        end;
        8: begin
          LastKey := GetTermEng3(20, HostArea67, 50, TFields39(Arg9).f);
        end;
        9: begin
          LastKey := GetTermEng3(20, HostArea67, 25, TFields40(Arg9).f);
        end;
        10: begin
          LastKey := GetTermEng3(20, HostArea67, 25, TFields41(Arg9).f);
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
            WinPickGetWinPick23(52, HostArea67, ord(SetuArea17), SetuArea18, TFields20(Arg9).f);
          end;
        end;
        14: begin
          LastKey := DrawWinPick4(20, HostArea67, ord(SetuArea17), SetuArea18, 4, 9999, TFields28(Arg9).f);
          WriteColourAt(20, HostArea67, SetuArea17, LongStr(TFields28(Arg9).f));
        end;
        15: begin
          LastKey := DrawWinPick4(20, HostArea67, ord(SetuArea17), SetuArea18, 4, 9999, TFields29(Arg9).f);
          { Display the text with its screen attribute. }
          WriteColourAt(20, HostArea67, SetuArea17, LongStr(TFields29(Arg9).f));
        end;
        16: begin
          TFields16(Arg9).f := TFields16(Arg9).f xor 2;
          WriteAt(20, 16, YesNo(TFields16(Arg9).f and 2=2));
        end;
        17: begin
          WinPickUpdateWinPick17;
          OpenWindow(CentreCol-12, 6, char(CentreCol+38), char(11), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Callback setting ');
          UserArea76 := UserArea26;
          ProcessWindows(17, 1, 17, 4, ord(DialArea4));
          WriteAt(17, 0, ModeArea2);
          WriteAt(17, 5, ModeArea3);
          UserArea76 := UserArea28;
          TermKeysUpdateTermKeys16(2, 1, 'C', 'Callback');
          TermKeysUpdateTermKeys16(2, 2, 'D', 'Dial prefix');
          TermKeysUpdateTermKeys16(2, 3, 'I', 'Dial suffix');
          TermKeysUpdateTermKeys16(2, 4, 'P', 'Phone number');
          UserArea76 := SetuArea17;
          WriteAt(19, 1, TermKeysGetTermKeys34(TFields30(Arg9).f));
          WriteAt(19, 2, CnstArea12View[TFields33(Arg9).f].a);
          WriteAt(19, 3, PbSeArea106View[TFields34(Arg9).f].a);
          WriteAt(19, 4, TFields42(Arg9).f);
          repeat
            PbFiArea2Text := 'CDIP';
            move(HostArea11, HostArea27, ord(PbFiArea2));             { Copy the data to the destination. }
            HelpArea := 'Do you want to call back when this username is entered in the hostmode';
            HelpArea2 := 'Which dial prefix do you want to use for callback and Alt-D';
            HelpArea3 := 'Which dial suffix do you want to use for callback and Alt-D';
            HelpArea4 := 'Which phone number this user has';
            SetHelpTopic('HOSTSETT.HLP', '^hCallback settings^n');
            ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
            LastKey := PickItem(1, 4, HostArea66, ord(ModeArea38), 1, 16, 1);
            if LastKey=13 then begin
              case HostArea66 of
                1: begin
                  inc(TFields30(Arg9).f);
                  if TFields30(Arg9).f>2 then begin
                    TFields30(Arg9).f := 0;
                  end;
                  { Display the text with its screen attribute. }
                  WriteColourAt(19, 1, SetuArea17, TermKeysGetTermKeys34(TFields30(Arg9).f));
                end;
                2: begin
                  ModemEdUpdateDial3(TFields33(Arg9).f);
                  UserArea76 := SetuArea17;
                  WriteAt(19, 2, PadRight(CnstArea12View[TFields33(Arg9).f].a, 30));
                end;
                3: begin
                  ModemEdUpdateDial4(TFields34(Arg9).f);
                  UserArea76 := SetuArea17;
                  WriteAt(19, 3, PadRight(PbSeArea106View[TFields34(Arg9).f].a, 25));
                end;
                4: begin
                  { Check the keyboard input. }
                  LastKey := GetTermEng3(19, 4, 25, TFields43(Arg9).f);
                end;
              end;
            end;
          until LastKey=27;
          CloseWindow;
          WinPickUpdateWinPick18;
          LastKey := 0;
          if TFields30(Arg9).f<>0 then begin
            WriteColourAt(20, HostArea67, SetuArea17, FileArea29);
          end else begin
            WriteColourAt(20, HostArea67, SetuArea17, ' ');           { Display the text with its screen attribute. }
          end;
        end;
        18: begin
          repeat
            SetuArea8 := 1;
            UserArea12 := WinPickGetWinPick22(20, 18, SetuArea17, char(SetuArea18), 45, TFields31(Arg9).f,
  SetuArea-SetuArea2);
            SetuArea8 := 0;
            TFields31(Arg9).f := AddBackslash(TrimChars(TFields31(Arg9).f, [32]));
            WriteAt(20, 18, PadRight(TFields31(Arg9).f, 47));
          until TermScrFindDirectory(TFields31(Arg9).f);
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
    WinPArea18 := false;
    WriteAt(1, ord(ScreenRows), RepeatChar(32, ord(ScreenCols)));
    WinPArea18 := true;
  until (LastKey=27) or (LastKey=301);
  CloseWindow;
  CloseWindow;
  LastKey := 0;
end;


{ Leave state unchanged; this entry has an empty body. }
function HostUserGetKeyboard(Arg10: byte): TStr50;
var
  Addr: pointer;  { addr }
  Temp75: TByteArray1;  { temp75 }
  Temp76: TStr8;  { temp76 }

begin
end;

end.
