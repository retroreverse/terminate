{ Object methods. }
{$G+,A+}
unit ObjeType;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti17, ObjeTyp2, LzhRese2, ArchHan2, ObjeTyp5, StriMess;
type TObjeTypeObject=object F: array[1..6] of Byte;
  constructor InitObjeType;
  destructor DoneObjeType;
end; PObjeTypeObject=^TObjeTypeObject;
type
  PLongint = ^Longint;
  TFields = record x: array[1..4] of Byte; v: Word end;
  PFields = ^TFields;
  PDataFields = ^PLzhRese2Object;
  TItems = array[0..64999] of Byte;
  TItems2 = array[0..6] of Byte;
  TItems3 = array[0..9284] of TItems2;
  PByte = ^Byte;
  TItems4 = array[0..20] of Byte;
  TItems5 = array[0..3094] of TItems4;
  TFields2 = record x: array[1..1] of Byte; v: Byte end;
  TFields3 = record x: array[1..2] of Byte; v: Byte end;
var
  FormulaTokensText: String absolute FormulaTokens;
  FormulaFlagsView: TItems3 absolute FormulaFlags;
  FormulaRankView: TItems5 absolute FormulaRank;
function GetObjeType(var Arg; Arg2: Word; var Arg3): Word;
function ObjeTypeWriteError(Arg2: String; var Arg3): Byte;
procedure UpdateObjeType(Arg4: String; Arg2: Pointer; var Arg3);
procedure ObjeTypeUpdateObjeType(Arg4: Pointer; Arg2: Pointer; var Arg3);
function ObjeTypeGetObjeType(Arg4: String; var Arg2; var Arg3): Word;
function ObjeTypeWriteError2(Arg5: String; var Arg4: OpenString; Arg2: Pointer; var Arg3): Word;
function ObjeTypeGetObjeType2(var Arg3): Word;
function ObjeTypeGetObjeType3(Arg2: TStr30; var Arg3): Word;
implementation

{$F+}
constructor TObjeTypeObject.InitObjeType;
begin
  PLongint(@Self)^ := Longint(New(PLzhRese2Object, InitLzhRese2));
  PFields(@Self)^.v := 0;
end;

{$F+}
destructor TObjeTypeObject.DoneObjeType;
begin
  Dispose(PDataFields(@Self)^, DoneLzhRese2);                         { Release the heap storage. }
end;

{$F+}
function GetObjeType(var Arg; Arg2: Word; var Arg3): Word;
var
  Addr: Word;
  Num: Word;
  Idx: Integer absolute Num;
begin
  Addr := 1;
  Num := 0;
  while (Idx >= 0) and (Byte(Arg) >= Addr) do
  begin
    if TItems(Arg)[Addr] = 40 then
    begin
      Inc(Num);
    end
    else if TItems(Arg)[Addr] = 41 then
    begin
      Dec(Num);
    end;
    Inc(Addr);
  end;
  GetObjeType := 0;
  if Idx > 0 then
  begin
    GetObjeType := Byte(Arg) + 1;
  end
  else if Idx < 0 then
  begin
    GetObjeType := Addr - 1;
  end;
end;

{$F+}
function ObjeTypeWriteError(Arg2: String; var Arg3): Byte;
var
  Value: Byte;
  Value2: Byte;
  Value3: Byte;
  Value4: Byte absolute Arg2;
  Temp: TItems absolute Arg2;
begin
  Value2 := 0;
  Arg2 := StriMessGetStriMess13(Arg2, [46, 48..57], 35);
  Arg2 := StriMessGetStriMess13(Arg2, [65..90, 95], 65);
  Arg2 := StriMessGetStriMess13(Arg2, [33, 38, 42, 43, 47, 60..62, 92, 94, 124, 216, 242, 243], 43);
  Value3 := 0;
  for Value := 1 to Value4 do
  begin
    if Temp[Value] = 34 then
    begin
      Value3 := (Value3 + 1) mod 2;
      if Value3 = 0 then
      begin
        Temp[Value] := 65;
      end;
    end;
    if Value3 = 1 then
    begin
      Temp[Value] := 65;
    end;
  end;
  for Value := 1 to Value4 do
  begin
    if not (Temp[Value] in [32, 35, 40, 41, 43, 45, 65]) then
    begin
      { Finish the output line. }
      WriteLn('Illegal character  ', Temp[Value], ' ', Chr(Temp[Value]), ' Pos:',
Value);
      TFields(Arg3).v := 11;
      Exit;
    end;
  end;
  Value := 1;
  while Value < Value4 do
  begin
    if FormulaFlagsView[Pos(Chr(Temp[Value]), '#()+-A ')][Pos(Chr(
Temp[Value + 1]), '#()+-A ')] = 0 then
    begin
      WriteLn('Syntax error 1, ', Value, ' : ', Arg2);                { Finish the output line. }
      TFields(Arg3).v := 10;
      Exit;
    end;
    Inc(Value);
  end;
  case Temp[Value4] of
    40, 43, 45:
      begin
        WriteLn('Syntax error 2');
        TFields(Arg3).v := 10;
      end;
  else
    if GetObjeType(Value4, 255, Byte(Arg3)) <> 0 then
    begin
      WriteLn('Paranthese error');                                    { Finish the output line. }
      TFields(Arg3).v := 12;
    end
    else
    begin
      ObjeTypeWriteError := 0;
    end;
  end;
end;

{$F+}
procedure UpdateObjeType(Arg4: String; Arg2: Pointer; var Arg3);
var
  TextBuf: String;
  TextBuf2: String;
  Value5: Byte;
  Temp2: TByteArray1;
  Value6: Byte absolute TextBuf;
  Value7: Byte absolute TextBuf2;
  Value8: Byte absolute Arg4;
  Temp3: TItems absolute Arg4;
begin
  Value6 := 0;
  Arg4 := Arg4+#0;
  Value5 := 1;
  while Value5 <= Value8 do
  begin
    if Temp3[Value5] in [46, 48..57] then
    begin
      if Value6 = 0 then
      begin
        TextBuf := '#';
      end;
      TextBuf := TextBuf+Chr(Temp3[Value5]);
    end
    else
    begin
      if Value6 <> 0 then
      begin
        UpdateArchHan2(TextBuf, PByte(Arg2)^);
        Value6 := 0;
      end;
      if Temp3[Value5] = 34 then
      begin
        Value6 := 0;
        Inc(Value5);
        if Arg4='""'#0 then
        begin
          UpdateArchHan2('"', PByte(Arg2)^);
        end
        else
        begin
          repeat
            TextBuf := TextBuf+Chr(Temp3[Value5]);
            Inc(Value5);
          until Temp3[Value5] = 34;
          UpdateArchHan2('"'+TextBuf, PByte(Arg2)^);
        end;
        Value6 := 0;
      end
      else if Temp3[Value5] in [65..90, 95] then
      begin
        TextBuf := '#';
        while Temp3[Value5] in [65..90, 95] do
        begin
          TextBuf := TextBuf+Chr(Temp3[Value5]);
          Inc(Value5);
        end;
        if Temp3[Value5] = 40 then
        begin
          Dec(Value5);
          TextBuf2 := GetDosUti17(Copy(Arg4, Value5, 255));           { Extract the required part of the string. }
          if Value7 <> 0 then
          begin
            Dec(Value7);
          end;
          Insert(' ', Arg4, DosUti17GetDosUti175(Arg4, Value5 + 1));
          TextBuf := 'F'+Copy(TextBuf, 2, 255)+'{'+StriMessGetStriMess2(DosUti17GetDosUti173(TextBuf2, 32))+'}';
        end
        else
        begin
          Dec(Value5);
        end;
      end
      else if Temp3[Value5] <> 0 then
      begin
        UpdateArchHan2(Chr(Temp3[Value5]), PByte(Arg2)^);
      end;
    end;
    Inc(Value5);
  end;
  if Value6 <> 0 then
  begin
    UpdateArchHan2('#'+TextBuf, PByte(Arg2)^);
  end;
end;

{$F+}
procedure ObjeTypeUpdateObjeType(Arg4: Pointer; Arg2: Pointer; var Arg3);
var
  Addr: Pointer;
  Value9: Byte;
  Addr2: TByteArray257;
  Value10: Byte;
  Value11: Byte;
  Total: Longint absolute Addr;
  TextBuf3: String absolute Addr2;
  Temp4: TFields2 absolute Addr2;
  Temp5: PObjeTyp5Object absolute Addr;
begin
  Total := Longint(New(PObjeTyp5Object, InitObjeTyp5));
  UpdateArchHan2(#1, PByte(Arg4)^);
  UpdateObjeTyp5(#1, PByte(Addr)^);
  Value9 := 1;
  while (Value9 <> 0) and (ArchHan2GetArchHan2(PByte(Arg4)^)<>#0#0#0#0#0'###QUEUEEMPTY###') do
  begin
    TextBuf3 := ArchHan2GetArchHan2(PByte(Arg4)^);
    if Temp4.v in [34..35, 70] then
    begin
      UpdateArchHan2(GetArchHan2(PByte(Arg4)^), PByte(Arg2)^);
    end
    else
    begin
      TextBuf3 := ObjeTyp5GetObjeTyp5(PByte(Addr)^);
      Value10 := Temp4.v;
      TextBuf3 := ArchHan2GetArchHan2(PByte(Arg4)^);
      Value11 := Temp4.v;
      { Locate the text in the string. }
      case FormulaRankView[Pos(Chr(Value10), FormulaTokensText)][Pos(Chr(Value11), FormulaTokensText)] of
        1:
          begin
            UpdateObjeTyp5(GetArchHan2(PByte(Arg4)^), PByte(Addr)^);
          end;
        2:
          begin
            UpdateArchHan2(GetObjeTyp5(PByte(Addr)^), PByte(Arg2)^);
          end;
        3:
          begin
            GetArchHan2(PByte(Arg4)^);
            GetObjeTyp5(PByte(Addr)^);
          end;
        4, 5:
          begin
            Value9 := 0;
          end;
      end;
    end;
  end;
  Dispose(Temp5, DoneObjeTyp5);                                       { Release the heap storage. }
end;

{$F+}
function ObjeTypeGetObjeType(Arg4: String; var Arg2; var Arg3): Word;
var
  Temp6: TByteArray256;
  Value12: Byte;
  Temp7: TByteArray5;
  Temp8: TByteArray1;
  Total2: Longint absolute Temp7;
  Addr3: Pointer absolute Temp7;
  Temp9: PArchHan2Object absolute Temp7;
  Temp3: TItems absolute Arg4;
begin
  ObjeTypeGetObjeType := 0;
  repeat
    Value12 := Pos('<>', Arg4);                                       { Locate the text in the string. }
    if Value12 > 0 then
    begin
      Temp3[Value12] := 216;
      Delete(Arg4, Value12 + 1, 1);
    end;
  until Value12 = 0;
  repeat
    Value12 := Pos('<=', Arg4);
    if Value12 > 0 then
    begin
      Temp3[Value12] := 243;
      Delete(Arg4, Value12 + 1, 1);                                   { Remove characters from the string. }
    end;
  until Value12 = 0;
  repeat
    Value12 := Pos('>=', Arg4);
    if Value12 > 0 then
    begin
      Temp3[Value12] := 242;
      Delete(Arg4, Value12 + 1, 1);
    end;
  until Value12 = 0;
  if ObjeTypeWriteError(Arg4, Byte(Arg3)) = 0 then
  begin
    Total2 := Longint(New(PArchHan2Object, InitArchHan2));
    UpdateObjeType(Arg4, Addr3, Byte(Arg3));
    ObjeTypeUpdateObjeType(Addr3, Pointer(Arg2), Byte(Arg3));
    Dispose(Temp9, DoneArchHan2);                                     { Release the heap storage. }
  end;
end;

{$F+}
function ObjeTypeWriteError2(Arg5: String; var Arg4: OpenString; Arg2: Pointer; var Arg3): Word;
var
  Addr2: Pointer;
  Addr4: Pointer;
  TextBuf4: String;
  TextBuf5: String;
  TextBuf6: String;
  Value13: Byte;
  Value14: Byte;
  Value15: Byte;
  Value16: Byte;
  Total3: Longint;
  Num2: Word absolute Value16;
  Total4: Longint absolute Addr2;
  Total5: Longint absolute Addr4;
  Value17: Byte absolute Addr4;
  Temp10: TFields2 absolute TextBuf4;
  Temp11: TFields3 absolute TextBuf4;
  Value18: Byte absolute TextBuf4;
  Value19: Byte absolute TextBuf5;
  Num3: Word absolute Value14;
  Value20: Byte absolute Total3;
  Temp12: PObjeTyp5Object absolute Addr2;
  Temp13: PArchHan2Object absolute Addr4;
  Value21: Byte absolute Arg4;
  Value22: Byte absolute Arg5;
begin
  Value21 := 0;
  ObjeTypeWriteError2 := 0;
  if Integer(Pos(':=', Arg5)) > 0 then                                { Locate the text in the string. }
  begin
    TextBuf6 := Copy(Arg5, 1, Pos(':=', Arg5) - 1);
    Num2 := GetLzhRese2(TextBuf6, PByte(Pointer(Arg3))^);
    if Num2 = 0 then
    begin
      UpdateLzhRese2(TextBuf6, PByte(Pointer(Arg3))^);
      Num2 := GetLzhRese2(TextBuf6, PByte(Pointer(Arg3))^);
    end;
    Arg4 := #5+Chr(Value16)+Chr(Value15)+#0;
    Delete(Arg5, 1, Pos(':=', Arg5) + 1);                             { Remove characters from the string. }
    if Value22 = 0 then
    begin
      Exit;
    end;
  end;
  Total4 := Longint(New(PObjeTyp5Object, InitObjeTyp5));
  Total5 := Longint(New(PArchHan2Object, InitArchHan2));
  ObjeTypeWriteError2 := ObjeTypeGetObjeType(Arg5, Value17, Byte(Arg3));
  while ArchHan2GetArchHan2(PByte(Addr4)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do
  begin
    TextBuf4 := GetArchHan2(PByte(Addr4)^);
    if Temp10.v = 35 then
    begin
      if Temp11.v in [46, 48..57] then
      begin
        { Extract the required part of the string. }
        Arg4 := Arg4+#1+Chr(Value18 - 1)+Chr(Hi(Value18 - 1))+Copy(TextBuf4, 2, 255);
      end
      else
      begin
        Num2 := ObjeTypeGetObjeType3(Copy(TextBuf4, 2, 255), Byte(Arg3));
        Arg4 := Arg4+#2+Chr(Value16)+Chr(Value15);
      end;
    end
    else if Temp10.v = 34 then
    begin
      { Extract the required part of the string. }
      Arg4 := Arg4+#1+Chr(Value18 - 1)+Chr(Hi(Value18 - 1))+Copy(TextBuf4, 2, 255);
    end
    else if Temp10.v = 70 then
    begin
      TextBuf5 := Copy(TextBuf4, Pos('{', TextBuf4) + 1, 5);
      Delete(TextBuf5, Value19, 1);
      Num3 := 0;
      if TextBuf4='FGETCHARXY{2}' then
      begin
        Num3 := 20100;
      end
      else if TextBuf4='FGETATTRXY{2}' then
      begin
        Num3 := 20101;
      end
      else if TextBuf4='FSELECTBAR{7}' then
      begin
        Num3 := 20200;
      end
      else if TextBuf4='FINPUT{6}' then
      begin
        Num3 := 20201;
      end
      else if TextBuf4='FLENGTH{1}' then
      begin
        Num3 := 20300;
      end
      else if TextBuf4='FCOPY{3}' then
      begin
        Num3 := 20301;
      end
      else if TextBuf4='FPOS{2}' then
      begin
        Num3 := 20302;
      end
      else if TextBuf4='FSTUPCASE{1}' then
      begin
        Num3 := 20303;
      end
      else if TextBuf4='FSTLOCASE{1}' then
      begin
        Num3 := 20304;
      end
      else if TextBuf4='FDELETE{3}' then
      begin
        Num3 := 20305;
      end
      else if TextBuf4='FNUMCHARS{2}' then
      begin
        Num3 := 20307;
      end
      else if TextBuf4='FGRABWORD{2}' then
      begin
        Num3 := 20307;
      end
      else if TextBuf4='FCHR{1}' then
      begin
        Num3 := 20308;
      end
      else if TextBuf4='FORD{1}' then
      begin
        Num3 := 20309;
      end
      else if TextBuf4='FPARAMETER{1}' then
      begin
        Num3 := 20310;
      end
      else if TextBuf4='FROUND{1}' then
      begin
        Num3 := 20311;
      end
      else if TextBuf4='FINTEGER{1}' then
      begin
        Num3 := 20312;
      end
      else if TextBuf4='FGETCRC{2}' then
      begin
        Num3 := 20313;
      end
      else if TextBuf4='FGETCRCLONG{2}' then
      begin
        Num3 := 20314;
      end
      else if TextBuf4='FBLANKAFTER{2}' then
      begin
        Num3 := 20315;
      end
      else if TextBuf4='FBLANKBEFORE{2}' then
      begin
        Num3 := 20316;
      end
      else if TextBuf4='FGETCHARTIMEOUT{1}' then
      begin
        Num3 := 20500;
      end
      else if TextBuf4='FDEVICERESULTSTR{1}' then
      begin
        Num3 := 20501;
      end
      else if TextBuf4='FREADTEXT{1}' then
      begin
        Num3 := 20600;
      end
      else if TextBuf4='FENDOFTEXTFILE{1}' then
      begin
        Num3 := 20601;
      end
      else if TextBuf4='FPOSTEXT{1}' then
      begin
        Num3 := 20602;
      end
      else if TextBuf4='FSIZETEXT{1}' then
      begin
        Num3 := 20603;
      end
      else if TextBuf4='FREAD{2}' then
      begin
        Num3 := 20604;
      end
      else if TextBuf4='FEOF{1}' then
      begin
        Num3 := 20605;
      end
      else if TextBuf4='FFILEPOS{1}' then
      begin
        Num3 := 20606;
      end
      else if TextBuf4='FFILESIZE{1}' then
      begin
        Num3 := 20607;
      end
      else if TextBuf4='FFINDFIRST{2}' then
      begin
        Num3 := 20700;
      end
      else if TextBuf4='FTIMEREXPIRED{1}' then
      begin
        Num3 := 20800;
      end
      else if TextBuf4='FTIMEELAPSED{1}' then
      begin
        Num3 := 20801;
      end
      else if TextBuf4='FMEM{2}' then
      begin
        Num3 := 21300;
      end
      else if TextBuf4='FINTERRUPT{9}' then
      begin
        Num3 := 21301;
      end
      else if TextBuf4='FPORTIN{1}' then
      begin
        Num3 := 21302;
      end
      else if TextBuf4='FBYTETOHEX{1}' then
      begin
        Num3 := 20350;
      end
      else if TextBuf4='FWORDTOHEX{1}' then
      begin
        Num3 := 20351;
      end
      else if TextBuf4='FLONGTOHEX{1}' then
      begin
        Num3 := 20352;
      end
      else if TextBuf4='FHEXTOINTEGER{1}' then
      begin
        Num3 := 20353;
      end
      else if TextBuf4='FBINARY{2}' then
      begin
        Num3 := 20354;
      end
      else if TextBuf4='FBINTOINT{1}' then
      begin
        Num3 := 20355;
      end
      else if TextBuf4='FRANDOM{1}' then
      begin
        Num3 := 21500;
      end;
      if Num3 <> 0 then
      begin
        TextBuf5 := TextBuf5+','+StriMessGetStriMess2(Num3);
      end;
      UpdateObjeTyp5(TextBuf5, PByte(Addr2)^);
      if Num3 = 0 then
      begin
        { Extract the required part of the string. }
        Total3 := ClearObjeTyp2('$FUNC_'+Copy(TextBuf4, 2, 255), 0, -1, PByte(Arg2)^);
        Value18 := 4;
        Move(Value20, Temp10.v, 4);
        Arg4 := Arg4+#6+TextBuf4;
      end;
      Num3 := 0;
    end
    else
    begin
      case Temp10.v of
        63:
          begin
          end;
        60:
          begin
            Num3 := 20006;
          end;
        62:
          begin
            Num3 := 20007;
          end;
        61:
          begin
            Num3 := 20008;
          end;
        216:
          begin
            Num3 := 20009;
          end;
        243:
          begin
            Num3 := 20010;
          end;
        242:
          begin
            Num3 := 20011;
          end;
        43:
          begin
            Num3 := 20002;
          end;
        45:
          begin
            Num3 := 20003;
          end;
        42:
          begin
            Num3 := 26004;
          end;
        47:
          begin
            Num3 := 20005;
          end;
        92:
          begin
            Num3 := 20012;
          end;
        94:
          begin
            Num3 := 20013;
          end;
        38:
          begin
            Num3 := 20014;
          end;
        124:
          begin
            Num3 := 20015;
          end;
        33:
          begin
            Num3 := 20016;
          end;
        32:
          begin
            { Locate the text in the string. }
            if Integer(Pos(',', ObjeTyp5GetObjeTyp5(PByte(Addr2)^))) > 0 then
            begin
              TextBuf5 := GetObjeTyp5(PByte(Addr2)^);
              if Copy(TextBuf5, 1, Pos(',', TextBuf5) - 1)='1' then
              begin
                Num3 := Word(StriMessGetStriMess5(Copy(TextBuf5, Pos(',', TextBuf5) + 1, 10)));
              end
              else
              begin
                UpdateObjeTyp5(StriMessGetStriMess2(StriMessGetStriMess5(Copy(TextBuf5, 1, Pos(',', TextBuf5) - 1)) - 1)+
  ','+Copy(TextBuf5, Pos(',', TextBuf5) + 1,
10), PByte(Addr2)^);
                Num3 := 0;
              end;
            end
            else if ObjeTyp5GetObjeTyp5(PByte(Addr2)^)='1' then
            begin
              GetObjeTyp5(PByte(Addr2)^);
              Num3 := 25000;
            end
            else
            begin
              UpdateObjeTyp5(StriMessGetStriMess2(StriMessGetStriMess5(GetObjeTyp5(PByte(Addr2)^)) - 1), PByte(Addr2)^);
              Num3 := 0;
            end;
          end;
      else
        WriteLn('Error in evaluation module   ', TextBuf4);           { Finish the output line. }
      end;
      if Num3 <> 0 then
      begin
        Arg4 := Arg4+#3+Chr(Value14)+Chr(Value13);
      end;
    end;
  end;
  Arg4 := Arg4+#0;
  Dispose(Temp12, DoneObjeTyp5);
  Dispose(Temp13, DoneArchHan2);                                      { Release the heap storage. }
end;

{$F+}
function ObjeTypeGetObjeType2(var Arg3): Word;
begin
  ObjeTypeGetObjeType2 := LzhRese2GetLzhRese2(PByte(Pointer(Arg3))^);
end;

{$F+}
function ObjeTypeGetObjeType3(Arg2: TStr30; var Arg3): Word;
var
  Dispatch8: Word;
begin
  Dispatch8 := GetLzhRese2(Arg2, PByte(Pointer(Arg3))^);
  if Dispatch8 = 0 then
  begin
    UpdateLzhRese2(Arg2, PByte(Pointer(Arg3))^);
    Dispatch8 := GetLzhRese2(Arg2, PByte(Pointer(Arg3))^);
  end;
  ObjeTypeGetObjeType3 := Dispatch8;
end;

end.
