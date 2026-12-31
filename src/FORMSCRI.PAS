{ Formula/script expression functions. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FormScri;
interface
uses Imports;
type
  TObjectView4 = object
    Fields: record case byte of  { fields }
      255: (x: array[0..5] of byte);  { raw bytes of TObjectView4 }
      0: (DataCount: longint);  { data count }
      1: (DataView: TFields);  { data view }
    end;
    constructor InitFormScri;
  end;
  TObjectView5 = object
    Fields: record case byte of  { fields }
      255: (x: array[0..5] of byte);  { raw bytes of TObjectView5 }
      0: (DataPtr: pointer);  { data ptr }
    end;
    destructor UpdateFormScri2;
  end;
function GetFormScri(var Arg3; Arg: word; var Arg2): word;
function FormScriWriteError(Arg: string; var Arg2): boolean;
procedure UpdateFormScri(Arg6: string; Arg: pointer; var Arg2);
procedure FormScriUpdateFormScri(Arg6: pointer; Arg: pointer; var Arg2);
function FormScriGetFormScri(Arg6: string; var Arg; var Arg2): word;
function FormScriWriteError2(Arg7: string; var Arg8: openstring; Arg: pointer; var Arg2): word;
function FormScriGetFormScri2(var Arg2): word;
function FormScriGetFormScri3(Arg: TStr30; var Arg2): word;
implementation

{ Initialize the TObjectView4 instance. }
constructor TObjectView4.InitFormScri;

begin
  Fields.DataCount := longint(new(PObjectView, InitScriFunc));
  Fields.DataView.f := 0;
end;


{ Run cleanup for the TObjectView5 instance. }
destructor TObjectView5.UpdateFormScri2;

begin
  UpdateScriFunc2(1, PByte(Fields.DataPtr)^);
end;


{ Update Addr, Temp. }
function GetFormScri(var Arg3; Arg: word; var Arg2): word;
var
  Addr: word;  { addr }
  Temp: integer;  { temp }

begin
  Addr := 1;
  Temp := 0;
  while (Temp>=0) and (byte(Arg3)>=Addr) do begin
    if TByteArray2(Arg3)[Addr]=40 then begin
      inc(Temp);
    end else if TByteArray2(Arg3)[Addr]=41 then begin
      dec(Temp);
    end;
    inc(Addr);
  end;
  GetFormScri := 0;
  if Temp>0 then begin
    GetFormScri := byte(Arg3)+1;
  end else if Temp<0 then begin
    GetFormScri := Addr-1;
  end;
end;


{ Write "Illegal character" and other text. }
function FormScriWriteError(Arg: string; var Arg2): boolean;
var
  Value: byte;
  Value2: byte;
  Value3: byte;
  ArgView: byte absolute Arg;
  ArgView2: TCharArray256 absolute Arg;

begin
  Value2 := 0;
  Arg := ReplaceChars(Arg, [46, 48..57], 35);
  Arg := ReplaceChars(Arg, [65..90, 95], 65);
  Arg := ReplaceChars(Arg, [33, 38, 42..43, 47, 60..62, 92, 94, 124, 216, 242..243], 43);
  Value3 := 0;
  for Value := 1 to ArgView do begin
    if ArgView2[Value]='"' then begin
      Value3 := (Value3+1) mod 2;
      if Value3=0 then begin
        ArgView2[Value] := chr(65);
      end;
    end;
    if Value3=1 then begin
      ArgView2[Value] := chr(65);
    end;
  end;
  for Value := 1 to ArgView do begin
    if not (ArgView2[Value] in [#32, '#', '('..')', '+', '-', 'A']) then begin
      { Finish the output line. }
      writeln(StdOutput, 'Illegal character  ', word(ord(ArgView2[Value])), chr(32), ArgView2[Value], ' Pos:', word(
  Value));
      TFields(Arg2).f := 11;
      exit;
    end;
  end;
  Value := 1;
  while Value<ArgView do begin
    if FormulaFlagsView[pos(ArgView2[Value], '#()+-A ')][pos(ArgView2[Value+1], '#()+-A ')]=0 then begin
      writeln(StdOutput, 'Syntax error 1, ', word(Value), ' : ', Arg);
      TFields(Arg2).f := 10;
      exit;
    end;
    inc(Value);
  end;
  if ArgView2[ArgView] in ['(', '+', '-'] then begin
    writeln(StdOutput, 'Syntax error 2');                             { Finish the output line. }
    TFields(Arg2).f := 10;
  end else if GetFormScri(Arg, 255, byte(Arg2))<>0 then begin
    writeln(StdOutput, 'Paranthese error');
    TFields(Arg2).f := 12;
  end else begin
    FormScriWriteError := false;
  end;
end;


{ Update Arg6, Temp2, Temp3 and call UpdateScriQueu. }
procedure UpdateFormScri(Arg6: string; Arg: pointer; var Arg2);
var
  Temp2: string;  { argument to UpdateScriQueu }
  Temp3: string;  { GetScriInte result }
  Value4: byte;
  Value5: byte absolute Temp2;
  ArgView3: byte absolute Arg6;
  ArgView4: TCharArray256 absolute Arg6;
  Value6: byte absolute Temp3;

begin
  Value5 := 0;
  Arg6 := Arg6+#0;
  Value4 := 1;
  while Value4<=ArgView3 do begin
    if ArgView4[Value4] in ['.', '0'..'9'] then begin
      if Value5=0 then begin
        Temp2 := '#';
      end;
      Temp2 := Temp2+ArgView4[Value4];
    end else begin
      if Value5<>0 then begin
        UpdateScriQueu(Temp2, PByte(Arg)^);
        Value5 := 0;
      end;
      if ArgView4[Value4]='"' then begin
        Value5 := 0;
        inc(Value4);
        if Arg6='""'#0 then begin
          UpdateScriQueu('"', PByte(Arg)^);
        end else if ArgView4[Value4]='"' then begin
          UpdateScriQueu('"', PByte(Arg)^);
        end else begin
          repeat
            Temp2 := Temp2+ArgView4[Value4];
            inc(Value4);
          until (ArgView4[Value4]='"') or (Value4>ArgView3);
          UpdateScriQueu('"'+Temp2, PByte(Arg)^);
        end;
        Value5 := 0;
      end else if ArgView4[Value4] in ['A'..'Z', '_'] then begin
        Temp2 := '#';
        while ArgView4[Value4] in ['A'..'Z', '_'] do begin
          Temp2 := Temp2+ArgView4[Value4];
          inc(Value4);
        end;
        if ArgView4[Value4]='(' then begin
          dec(Value4);
          Temp3 := GetScriInte(copy(Arg6, Value4, 255));              { Extract the required part of the string. }
          if Value6<>0 then begin
            dec(Value6);
          end;
          insert(' ', Arg6, ScriInteGetScriInte5(Arg6, Value4+1));
          Temp2 := 'F'+copy(Temp2, 2, 255)+'{'+LongStr(word(ScriInteGetScriInte3(Temp3, 32)))+'}';
        end else begin
          dec(Value4);
        end;
      end else if ArgView4[Value4]<>#0 then begin
        UpdateScriQueu(ArgView4[Value4], PByte(Arg)^);
      end;
    end;
    inc(Value4);
  end;
  if Value5<>0 then begin
    UpdateScriQueu('#'+Temp2, PByte(Arg)^);
  end;
end;


{ Update Addr, Addr2, Letter and call UpdateScriQueu. }
procedure FormScriUpdateFormScri(Arg6: pointer; Arg: pointer; var Arg2);
var
  Addr: pointer;  { new result }
  Value7: byte;
  Temp: TByteArray1;  { temp }
  Addr2: string;  { ScriQueuGetScriQueu result }
  Letter: char;  { copied from Temp4.f }
  Letter2: char;  { copied from Temp4.f }
  Temp4: TFields2 absolute Addr2;

begin
  Addr := new(PObjectView2, InitScriStac);
  UpdateScriQueu(#1, PByte(Arg6)^);
  UpdateScriStac(#1, PByte(Addr)^);
  Value7 := 1;
  while (Value7<>0) and (ScriQueuGetScriQueu(PByte(Arg6)^)<>#0#0#0#0#0'###QUEUEEMPTY###') do begin
    Addr2 := ScriQueuGetScriQueu(PByte(Arg6)^);
    if Temp4.f in ['"'..'#', 'F'] then begin
      UpdateScriQueu(GetScriQueu(PByte(Arg6)^), PByte(Arg)^);
    end else begin
      Addr2 := ScriStacGetScriStac(PByte(Addr)^);
      Letter := Temp4.f;
      Addr2 := ScriQueuGetScriQueu(PByte(Arg6)^);
      Letter2 := Temp4.f;
      { Locate the text in the string. }
      case FormulaRankView[pos(Letter, FormulaTokens)][pos(Letter2, FormulaTokens)] of
        1: begin
          UpdateScriStac(GetScriQueu(PByte(Arg6)^), PByte(Addr)^);
        end;
        2: begin
          UpdateScriQueu(GetScriStac(PByte(Addr)^), PByte(Arg)^);
        end;
        3: begin
          GetScriQueu(PByte(Arg6)^);
          GetScriStac(PByte(Addr)^);
        end;
        4, 5: begin
          Value7 := 0;
        end;
      end;
    end;
  end;
  UpdateScriStac2(1, PByte(Addr)^);
end;


{ Update ArgView5, Addr3 and call delete. }
function FormScriGetFormScri(Arg6: string; var Arg; var Arg2): word;
var
  Temp5: TByteArray256;  { temp5 }
  Value8: byte;
  Temp6: TByteArray1;  { temp6 }
  Addr3: pointer;  { new result }
  ArgView5: TByteArray256 absolute Arg6;

begin
  FormScriGetFormScri := 0;
  repeat
    Value8 := pos('<>', Arg6);                                        { Locate the text in the string. }
    if Value8>0 then begin
      ArgView5[Value8] := 216;
      delete(Arg6, Value8+1, 1);
    end;
  until Value8=0;
  repeat
    Value8 := pos('<=', Arg6);
    if Value8>0 then begin
      ArgView5[Value8] := 243;
      delete(Arg6, Value8+1, 1);                                      { Remove characters from the string. }
    end;
  until Value8=0;
  repeat
    Value8 := pos('>=', Arg6);
    if Value8>0 then begin
      ArgView5[Value8] := 242;
      delete(Arg6, Value8+1, 1);
    end;
  until Value8=0;
  if not FormScriWriteError(Arg6, byte(Arg2)) then begin
    Addr3 := new(PObjectView3, InitScriQueu);
    UpdateFormScri(Arg6, Addr3, byte(Arg2));
    FormScriUpdateFormScri(Addr3, pointer(longint(Arg)), byte(Arg2));
    UpdateScriQueu2(1, PByte(Addr3)^);
  end;
end;


{ Write "Error in evaluation module". }
function FormScriWriteError2(Arg7: string; var Arg8: openstring; Arg: pointer; var Arg2): word;
var
  Addr2: pointer;  { new result }
  Addr4: pointer;  { new result }
  Temp7: string;  { GetScriQueu result }
  Temp8: string;  { copy result }
  Temp9: string;  { copy result }
  Num: word;
  Num2: word;
  Total: longint;  { ClearScriLabe result }
  Letter3: char absolute Num2;
  Temp10: TFields2 absolute Num2;
  ArgView6: byte absolute Arg7;
  Temp11: TFields3 absolute Temp7;
  Temp12: TFields4 absolute Temp7;
  Value9: byte absolute Temp7;
  Value10: byte absolute Temp8;
  Letter4: char absolute Num;
  Temp13: TFields2 absolute Num;

begin
  byte(Arg8[0]) := 0;
  FormScriWriteError2 := 0;
  if pos(':=', Arg7)>0 then begin                                     { Locate the text in the string. }
    Temp9 := copy(Arg7, 1, pos(':=', Arg7)-1);
    Num2 := GetScriFunc(Temp9, PByte(pointer(Arg2))^);
    if Num2=0 then begin
      UpdateScriFunc(Temp9, PByte(pointer(Arg2))^);
      Num2 := GetScriFunc(Temp9, PByte(pointer(Arg2))^);
    end;
    Arg8 := #5+Letter3+Temp10.f+#0;
    delete(Arg7, 1, pos(':=', Arg7)+1);
    if ArgView6=0 then begin
      exit;
    end;
  end;
  Addr2 := new(PObjectView2, InitScriStac);
  Addr4 := new(PObjectView3, InitScriQueu);
  FormScriWriteError2 := FormScriGetFormScri(Arg7, Addr4, pointer(Arg2));
  while ScriQueuGetScriQueu(PByte(Addr4)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do begin
    Temp7 := GetScriQueu(PByte(Addr4)^);
    if Temp11.f=35 then begin
      if Temp12.f in [46, 48..57] then begin
        { Extract the required part of the string. }
        Arg8 := Arg8+#1+chr(Value9-1)+chr(hi(Value9-1))+copy(Temp7, 2, 255);
      end else begin
        Num2 := FormScriGetFormScri3(copy(Temp7, 2, 255), pointer(Arg2));
        Arg8 := Arg8+#2+Letter3+Temp10.f;
      end;
    end else if Temp11.f=34 then begin
      Arg8 := Arg8+#1+chr(Value9-1)+chr(hi(Value9-1))+copy(Temp7, 2, 255);
    end else if Temp11.f=70 then begin
      Temp8 := copy(Temp7, pos('{', Temp7)+1, 5);
      delete(Temp8, Value10, 1);
      Num := 0;
      if (Value9>=2) and (Temp12.f in [65..90]) then begin
        case Temp12.f of
          66: begin
            if Temp7='FBINARY{2}' then begin
              Num := 20354;
            end else if Temp7='FBINTOINT{1}' then begin
              Num := 20355;
            end else if Temp7='FBLANKAFTER{2}' then begin
              Num := 20315;
            end else if Temp7='FBLANKBEFORE{2}' then begin
              Num := 20316;
            end else if Temp7='FBYTETOHEX{1}' then begin
              Num := 20350;
            end;
          end;
          67: begin
            if Temp7='FCHR{1}' then begin
              Num := 20308;
            end else if Temp7='FCOMMENTNUM{1}' then begin
              Num := 21502;
            end else if Temp7='FCOMMENTSTR{1}' then begin
              Num := 21501;
            end else if Temp7='FCOPY{3}' then begin
              Num := 20301;
            end;
          end;
          68: begin
            if Temp7='FDELETE{3}' then begin
              Num := 20305;
            end else if Temp7='FDEVICERESULTSTR{1}' then begin
              Num := 20501;
            end;
          end;
          69: begin
            if Temp7='FENDOFTEXTFILE{1}' then begin
              Num := 20601;
            end else if Temp7='FEOF{1}' then begin
              Num := 20605;
            end;
          end;
          70: begin
            if Temp7='FFILEPOS{1}' then begin
              Num := 20606;
            end else if Temp7='FFILESIZE{1}' then begin
              Num := 20607;
            end else if Temp7='FFINDFIRST{2}' then begin
              Num := 20700;
            end;
          end;
          71: begin
            if Temp7='FGETARRAY{2}' then begin
              Num := 20330;
            end else if Temp7='FGETATTRXY{2}' then begin
              Num := 20101;
            end else if Temp7='FGETCHARTIMEOUT{1}' then begin
              Num := 20500;
            end else if Temp7='FGETCHARXY{2}' then begin
              Num := 20100;
            end else if Temp7='FGETCRCLONG{2}' then begin
              Num := 20314;
            end else if Temp7='FGETCRC{2}' then begin
              Num := 20313;
            end else if Temp7='FGRABWORD{2}' then begin
              Num := 20307;
            end;
          end;
          72: begin
            if Temp7='FHEXTOINTEGER{1}' then begin
              Num := 20353;
            end;
          end;
          73: begin
            if Temp7='FINPUT{6}' then begin
              Num := 20201;
            end else if Temp7='FINTEGER{1}' then begin
              Num := 20312;
            end else if Temp7='FINTERRUPT{9}' then begin
              Num := 21301;
            end;
          end;
          76: begin
            if Temp7='FLENGTH{1}' then begin
              Num := 20300;
            end else if Temp7='FLONGTOHEX{1}' then begin
              Num := 20352;
            end;
          end;
          77: begin
            if Temp7='FMEM{2}' then begin
              Num := 21300;
            end;
          end;
          78: begin
            if Temp7='FNUMCHARS{2}' then begin
              Num := 20306;
            end;
          end;
          79: begin
            if Temp7='FORD{1}' then begin
              Num := 20309;
            end;
          end;
          80: begin
            if Temp7='FPARAMETER{1}' then begin
              Num := 20310;
            end else if Temp7='FPORTIN{1}' then begin
              Num := 21302;
            end else if Temp7='FPOSTEXT{1}' then begin
              Num := 20602;
            end else if Temp7='FPOS{2}' then begin
              Num := 20302;
            end;
          end;
          82: begin
            if Temp7='FRANDOM{1}' then begin
              Num := 21500;
            end else if Temp7='FREADTEXT{1}' then begin
              Num := 20600;
            end else if Temp7='FREAD{2}' then begin
              Num := 20604;
            end else if Temp7='FROUND{1}' then begin
              Num := 20311;
            end;
          end;
          83: begin
            if Temp7='FSELECTBAR{7}' then begin
              Num := 20200;
            end else if Temp7='FSIZETEXT{1}' then begin
              Num := 20603;
            end else if Temp7='FSTLOCASE{1}' then begin
              Num := 20304;
            end else if Temp7='FSTUPCASE{1}' then begin
              Num := 20303;
            end;
          end;
          84: begin
            if Temp7='FTIMEELAPSED{1}' then begin
              Num := 20801;
            end else if Temp7='FTIMEREXPIRED{1}' then begin
              Num := 20800;
            end;
          end;
          86: begin
            if Temp7='FVARNUM{1}' then begin
              Num := 21303;
            end else if Temp7='FVARSEG{1}' then begin
              Num := 21304;
            end else if Temp7='FVAROFS{1}' then begin
              Num := 21305;
            end;
          end;
          87: begin
            if Temp7='FWORDTOHEX{1}' then begin
              Num := 20351;
            end;
          end;
        end;
      end;
      if Num<>0 then begin
        Temp8 := Temp8+','+LongStr(Num);
      end;
      UpdateScriStac(Temp8, PByte(Addr2)^);
      if Num=0 then begin
        { Extract the required part of the string. }
        Total := ClearScriLabe('$FUNC_'+copy(Temp7, 2, 255), 0, -1, PByte(Arg)^);
        Value9 := 4;
        move(Total, Temp11.f, 4);
        Arg8 := Arg8+#6+Temp7;
      end;
      Num := 0;
    end else begin
      case Temp11.f of
        63: begin
        end;
        60: begin
          Num := 20006;
        end;
        62: begin
          Num := 20007;
        end;
        61: begin
          Num := 20008;
        end;
        216: begin
          Num := 20009;
        end;
        243: begin
          Num := 20010;
        end;
        242: begin
          Num := 20011;
        end;
        43: begin
          Num := 20002;
        end;
        45: begin
          Num := 20003;
        end;
        42: begin
          Num := 26004;
        end;
        47: begin
          Num := 20005;
        end;
        92: begin
          Num := 20012;
        end;
        94: begin
          Num := 20013;
        end;
        38: begin
          Num := 20014;
        end;
        124: begin
          Num := 20015;
        end;
        33: begin
          Num := 20016;
        end;
        32: begin
          { Locate the text in the string. }
          if pos(',', ScriStacGetScriStac(PByte(Addr2)^))>0 then begin
            Temp8 := GetScriStac(PByte(Addr2)^);
            if copy(Temp8, 1, pos(',', Temp8)-1)='1' then begin
              Num := LeadingNumber(copy(Temp8, pos(',', Temp8)+1, 10));
            end else begin
              UpdateScriStac(LongStr(LeadingNumber(copy(Temp8, 1, pos(',', Temp8)-1))-1)+','+copy(Temp8, pos(',', Temp8)+
  1, 10),
    PByte(Addr2)^);
              Num := 0;
            end;
          end else if ScriStacGetScriStac(PByte(Addr2)^)='1' then begin
            GetScriStac(PByte(Addr2)^);
            Num := 25000;
          end else begin
            UpdateScriStac(LongStr(LeadingNumber(GetScriStac(PByte(Addr2)^))-1), PByte(Addr2)^);
            Num := 0;
          end;
        end;
      else
        { Finish the output line. }
        writeln(StdOutput, 'Error in evaluation module   ', Temp7);
      end;
      if Num<>0 then begin
        Arg8 := Arg8+#3+Letter4+Temp13.f;
      end;
    end;
  end;
  Arg8 := Arg8+#0;
  UpdateScriStac2(1, PByte(Addr2)^);
  UpdateScriQueu2(1, PByte(Addr4)^);
end;


{ Compute the result using ScriFuncGetScriFunc. }
function FormScriGetFormScri2(var Arg2): word;

begin
  FormScriGetFormScri2 := ScriFuncGetScriFunc(PByte(pointer(Arg2))^);
end;


{ Call UpdateScriFunc and compute the return value. }
function FormScriGetFormScri3(Arg: TStr30; var Arg2): word;
var
  Num3: word;

begin
  Num3 := GetScriFunc(Arg, PByte(pointer(Arg2))^);
  if Num3=0 then begin
    UpdateScriFunc(Arg, PByte(pointer(Arg2))^);
    Num3 := GetScriFunc(Arg, PByte(pointer(Arg2))^);
  end;
  FormScriGetFormScri3 := Num3;
end;

end.
