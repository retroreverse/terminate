{ CAPI 1.1 ISDN driver. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit CapiIsdn;
interface
uses Imports;
type
  TObjectView = object
    Fields: record case byte of  { fields }
      255: (x: array[0..531] of byte);  { raw bytes of TObjectView }
      0: (DataValue: byte);  { data value }
      1: (DataView: TFields);  { data view }
      2: (DataView2: TFields2);  { data view2 }
      3: (DataView3: TFields3);  { data view3 }
      4: (DataView4: TFields4);  { data view4 }
      5: (DataView5: TFields5);  { data view5 }
    end;
    constructor InitCapiIsdn;
  end;
function GetCapiIsdn(var Arg; var Arg2): word;
function CapiIsdnGetCapiIsdn(var Arg2): string;
function UppercaseError(Arg: char; var Arg2): boolean;
procedure UpdateCapiIsdn(var Arg2);
procedure CapiIsdnUpdateCapiIsdn(var Arg2);
function CapiIsdnGetCapiIsdn2(var Arg2): string;
procedure CapiIsdnSetReset(var Arg2);
function CapiIsdnWriteClose(var Arg2): boolean;
implementation

{ Initialize the TObjectView instance. }
constructor TObjectView.InitCapiIsdn;

begin
  Fields.DataValue := 0;
  Fields.DataView.f := 0;
  Fields.DataView2.f := 0;
  Fields.DataView3.f := 0;
  Fields.DataView4.f := 0;
  Fields.DataView5.f := 0;
  CapiIsdnSetReset(Fields.DataValue);
end;


{ Update Temp2. }
function GetCapiIsdn(var Arg; var Arg2): word;
var
  Num: word;
  Temp: TByteArray1;  { temp }
  Temp2: TStr10;  { argument to val }
  Num2: word;
  Value: byte;
  Value2: byte absolute Temp2;

begin
  GetCapiIsdn := 0;
  Value2 := 0;
  for Value := byte(Arg) to TFields6(Arg2).f do begin
    if TFields7(Arg2).f[Value] in ['0'..'9'] then begin
      Temp2 := Temp2+TFields7(Arg2).f[Value];
    end else begin
      break;
    end;
  end;
  if Value2=0 then begin
    GetCapiIsdn := 0;
  end else begin
    val(Temp2, Num, Num2);                                            { Read the number and return the error position. }
    if (Num2=0) and (Num>=0) then begin
      GetCapiIsdn := Num;
      inc(byte(Arg), Value2);
    end;
  end;
end;


{ Update Temp3, Temp4. }
function CapiIsdnGetCapiIsdn(var Arg2): string;
var
  Temp3: byte;
  Value3: byte;
  Letter: TByteArray1;  { letter }
  Temp4: TStr10;  { temp4 }
  Value4: byte absolute Temp4;

begin
  Value3 := 1;
  for Temp3 := 0 to 9 do begin
    if TFields8(Arg2).f[Temp3]=0 then begin
      Value3 := 0;
    end;
  end;
  if Value3<>0 then begin
    CapiIsdnGetCapiIsdn := '*';
  end else begin
    Value4 := 0;
    for Temp3 := 0 to 9 do begin
      if TFields8(Arg2).f[Temp3]<>0 then begin
        Temp4 := Temp4+chr(Temp3+48);
      end;
    end;
    CapiIsdnGetCapiIsdn := Temp4;
  end;
end;


{ Call TFields6 and TFields10 and compute the return value. }
function UppercaseError(Arg: char; var Arg2): boolean;

begin
  UppercaseError := false;
  Arg := upcase(Arg);                                                 { Convert the character to upper case. }
  if Arg=TFields9(Arg2).f then begin
    if TFields6(Arg2).f>0 then begin
      dec(TFields6(Arg2).f);
    end;
  end else if (TFields10(Arg2).f='A') and (Arg='/') then begin
    TFields10(Arg2).f := TFields11(Arg2).f;
    Arg := TFields12(Arg2).f;
  end;
  if Arg=TFields12(Arg2).f then begin
    if pos('AT', TFields10(Arg2).f)<>0 then begin                     { Locate the text in the string. }
      if pos('AT', TFields10(Arg2).f)>1 then begin
        delete(TFields10(Arg2).f, 1, pos('AT', TFields10(Arg2).f)-1);
      end;
      TFields11(Arg2).f := TFields10(Arg2).f;
      UpdateCapiIsdn(byte(Arg2));
      if TFields5(Arg2).f<>0 then begin
        TFields13(Arg2).f := TFields13(Arg2).f+TFields12(Arg2).f+TFields14(Arg2).f+'OK'+TFields12(Arg2).f+TFields14(
  Arg2).f;
      end else begin
        TFields13(Arg2).f := TFields12(Arg2).f+TFields14(Arg2).f+'ERROR'+TFields12(Arg2).f+TFields14(Arg2).f;
      end;
      if TFields2(Arg2).f<>0 then begin
        TFields(Arg2).f := 0;
      end;
      UppercaseError := true;
    end else begin
      TFields13(Arg2).f := TFields12(Arg2).f+TFields14(Arg2).f+'ERROR'+TFields12(Arg2).f+TFields14(Arg2).f;
    end;
    TFields6(Arg2).f := 0;
  end else begin
    TFields10(Arg2).f := TFields10(Arg2).f+Arg;
  end;
end;


{ Dispatch on Letter and call TFields5, TFields. }
procedure UpdateCapiIsdn(var Arg2);
var
  Temp3: byte;  { temp3 }
  Value3: byte;
  Letter: char;  { letter }
  Temp5: TStr40;  { temp5 }
  Letter2: char;  { letter2 }
  Temp6: TByteArray1;  { temp6 }
  Num3: word;
  Num4: word;
  Value5: byte;
  Temp7: TByteArray3;  { temp7 }
  Value6: byte;
  Value7: byte;
  Value8: byte;
  Value9: byte;
  Value10: byte;
  Value11: byte;
  Temp8: TFields16 absolute Temp5;
  Value12: byte absolute Temp5;
  Temp9: TByteArray41 absolute Temp5;
  Letter3: char absolute Num3;

  { Dispatch on Letter and call TFields5, TFields. }
  function ClearAnswer(Arg3: word; Arg4: word): string;
  var
    Temp10: TByteArray1;  { temp10 }
    Temp11: TStr20;  { argument to str }
    Value13: byte absolute Temp11;

  begin
    str(Arg3, Temp11);                                                { Convert the number to text. }
    while Value13<Arg4 do begin
      Temp11 := '0'+Temp11;
    end;
    ClearAnswer := Temp11;
  end;


begin
  Value6 := 0;
  Value7 := 0;
  Value8 := 0;
  Value9 := 0;
  Value10 := 0;
  Value11 := 0;
  TFields5(Arg2).f := 0;
  TFields(Arg2).f := 0;
  TFields2(Arg2).f := 0;
  Value5 := 0;
  Temp3 := 3;
  while Temp3<=TFields6(Arg2).f do begin
    Letter := TFields7(Arg2).f[Temp3];
    inc(Temp3);
    if Value5<>0 then begin
      Value5 := 0;
      case Letter of
        #67: begin
          case GetCapiIsdn(Temp3, byte(Arg2)) of
            0: begin
              TFields15(Arg2).f := 0;
            end;
            1: begin
              TFields15(Arg2).f := 1;
            end;
          else
            exit;
          end;
        end;
        #69: begin
          Temp5 := ClearAnswer(GetCapiIsdn(Temp3, byte(Arg2)), 1);
          if Temp8.f in ['0'..'9'] then begin
            TFields17(Arg2).f := Temp8.f;
          end else begin
            exit;
          end;
        end;
        #76: begin
          Value12 := 0;
          for Value3 := Temp3 to TFields6(Arg2).f do begin
            if TFields7(Arg2).f[Value3] in ['*', '-', '0'..'9'] then begin
              Temp5 := Temp5+TFields7(Arg2).f[Value3];
            end else begin
              break;
            end;
          end;
          inc(Temp3, Value12);
          if Value12<>0 then begin
            fillchar(TFields18(Arg2).f, 10, 0);                       { Initialise the work area. }
            for Value3 := 1 to Value12 do begin
              if Temp9[Value3]=42 then begin
                fillchar(TFields18(Arg2).f, 10, 1);
              end else if Temp9[Value3]=45 then begin
                fillchar(TFields18(Arg2).f, 10, 0);
              end else begin
                TFields8(Arg2).f[Temp9[Value3]-48] := 1;
              end;
            end;
            TFields19(Arg2).f := 1;
          end;
        end;
        #70: begin
          CapiIsdnUpdateCapiIsdn(byte(Arg2));
          break;
        end;
        #84: begin
          case GetCapiIsdn(Temp3, byte(Arg2)) of
            0: begin
              TFields20(Arg2).f := 0;
            end;
            1: begin
              TFields20(Arg2).f := 1;
            end;
          else
            exit;
          end;
        end;
        #85: begin
          case GetCapiIsdn(Temp3, byte(Arg2)) of
            0: begin
              TFields21(Arg2).f := 0;
            end;
            1: begin
              TFields21(Arg2).f := 1;
            end;
          else
            exit;
          end;
        end;
        #86: begin
          if Value6=0 then begin
            TFields13(Arg2).f := #12'TERMINATE CAPI 1.1 AT$=Help &W=Save'+TFields12(Arg2).f+TFields14(Arg2).f+TFields14(
  Arg2).f+'Protocol: B'+
    ClearAnswer(shortint(TFields22(Arg2).f), 0)+TFields12(Arg2).f+TFields14(Arg2).f+'Sound   : M'+ClearAnswer(ord(
  TFields23(Arg2).f), 0)+TFields12(Arg2).f+TFields14(
    Arg2).f+'EAZ-out : &E'+TFields17(Arg2).f+TFields12(Arg2).f+TFields14(Arg2).f+'EAZ-in  : &L'+CapiIsdnGetCapiIsdn(byte(
  Arg2))+TFields12(Arg2).f+TFields14(Arg2).f+
    'TimeSync: &T'+ClearAnswer(TFields20(Arg2).f, 0)+TFields12(Arg2).f+TFields14(Arg2).f+'Charges : &U'+ClearAnswer(
  TFields21(Arg2).f, 0)+TFields12(Arg2).f+
    TFields14(Arg2).f+'Answer  : S00='+ClearAnswer(ord(TFields24(Arg2).f), 3)+TFields12(Arg2).f+TFields14(Arg2).f+
  'DialTime: S07='+ClearAnswer(ord(TFields25(
    Arg2).f), 3)+TFields12(Arg2).f+TFields14(Arg2).f+'Services: S14='+ClearAnswer(TFields26(Arg2).f, 5)+TFields12(Arg2).f+
  TFields14(Arg2).f+'Inactive: S19='+
    ClearAnswer(TFields27(Arg2).f, 5)+TFields12(Arg2).f+TFields14(Arg2).f+'TxWindow: S26='+ClearAnswer(ord(TFields28(
  Arg2).f), 3)+TFields12(Arg2).f+TFields14(Arg2).f+
    'RxWindow: S27='+ClearAnswer(ord(TFields29(Arg2).f), 3)+TFields12(Arg2).f+TFields14(Arg2).f+TFields14(Arg2).f;
          end;
          Value6 := 1;
        end;
        #87: begin
          if not CapiIsdnWriteClose(byte(Arg2)) then begin
          end;
        end;
      else
        exit;
      end;
    end else begin
      case Letter of
        #65: begin
          TFields24(Arg2).f := chr(1);
        end;
        #66: begin
          Num3 := GetCapiIsdn(Temp3, byte(Arg2));
          if Letter3 in [#0..#3] then begin
            TFields22(Arg2).f := Letter3;
          end else begin
            exit;
          end;
        end;
        #68: begin
          { Extract the required part of the string. }
          Temp5 := copy(TFields30(Arg2).f, Temp3, TFields6(Arg2).f);
          for Value3 := 1 to Value12 do begin
            if not (Temp9[Value3] in [48..57, 76]) then begin
              delete(Temp5, Value3, 1);
            end;
          end;
          if pos('L', Temp5)<>0 then begin
            TFields32(Arg2).f := TFields31(Arg2).f;
          end else begin
            TFields32(Arg2).f := Temp5;
            TFields31(Arg2).f := TFields32(Arg2).f;
          end;
          break;
        end;
        #69: begin
          case GetCapiIsdn(Temp3, byte(Arg2)) of
            0: begin
              TFields33(Arg2).f := 0;
            end;
            1: begin
              TFields33(Arg2).f := 1;
            end;
          else
            exit;
          end;
        end;
        #72: begin
          case GetCapiIsdn(Temp3, byte(Arg2)) of
            0: begin
            end;
            1: begin
            end;
          else
            exit;
          end;
        end;
        #73: begin
          case GetCapiIsdn(Temp3, byte(Arg2)) of
            0..1: begin
              if Value7=0 then begin
                TFields13(Arg2).f := TFields13(Arg2).f+TFields12(Arg2).f+TFields14(Arg2).f+TFields12(Arg2).f+TFields14(
  Arg2).f+
    'TERMINATE -- ISDN CAPI 1.1 driver version '+'1.0'+TFields12(Arg2).f+TFields14(Arg2).f+
    'Copyright (c) 1996,97 by Strathrory Systems Limited.'+TFields12(Arg2).f+TFields14(Arg2).f+TFields12(Arg2).f+
  TFields14(Arg2).f+'CAPI by: '+
    GetIsdnUtil+TFields12(Arg2).f+TFields14(Arg2).f+'Version: '+IsdnUtilGetIsdnUtil3+TFields12(Arg2).f+TFields14(Arg2).f+
  '    S/N: '+IsdnUtilGetIsdnUtil2+TFields12(Arg2).f+TFields14(
    Arg2).f+TFields12(Arg2).f+TFields14(Arg2).f;
                Value7 := 1;
              end;
            end;
            2: begin
              if Value9=0 then begin
                TFields13(Arg2).f := TFields13(Arg2).f+TFields12(Arg2).f+TFields14(Arg2).f+TFields12(Arg2).f+TFields14(
  Arg2).f+'Last dialed: '+TFields31(Arg2).f+TFields12(
    Arg2).f+TFields14(Arg2).f;
                Value9 := 1;
              end;
            end;
          else
            exit;
          end;
        end;
        #77: begin
          Num3 := GetCapiIsdn(Temp3, byte(Arg2));
          if Letter3 in [#0..#1] then begin
            TFields23(Arg2).f := Letter3;
          end else begin
            exit;
          end;
        end;
        #81: begin
          Num3 := GetCapiIsdn(Temp3, byte(Arg2));
          if not (Letter3 in [#0..#1]) then begin
            exit;
          end;
        end;
        #83: begin
          Num4 := GetCapiIsdn(Temp3, byte(Arg2));
          { Extract the required part of the string. }
          if length(copy(TFields30(Arg2).f, Temp3, 1))<>0 then begin
            Letter2 := TFields7(Arg2).f[Temp3];
          end else begin
            Letter2 := chr(0);
          end;
          if not (Letter2 in ['=', '?']) then begin
            exit;
          end;
          inc(Temp3);
          case Letter2 of
            #61: begin
              Num3 := GetCapiIsdn(Temp3, byte(Arg2));
              case Num4 of
                0: begin
                  TFields24(Arg2).f := Letter3;
                end;
                1: begin
                  TFields34(Arg2).f := Letter3;
                end;
                2: begin
                  TFields35(Arg2).f := Letter3;
                end;
                3: begin
                  TFields12(Arg2).f := Letter3;
                end;
                4: begin
                  TFields14(Arg2).f := Letter3;
                end;
                5: begin
                  TFields9(Arg2).f := Letter3;
                end;
                7: begin
                  TFields25(Arg2).f := Letter3;
                end;
                14: begin
                  TFields26(Arg2).f := Num3;
                  TFields19(Arg2).f := 1;
                end;
                19: begin
                  TFields27(Arg2).f := Num3;
                  DigiArea5 := TFields27(Arg2).f;
                  NewTimerSecs(DigiArea15, DigiArea5);
                end;
                26: begin
                  TFields28(Arg2).f := Letter3;
                  if TFields28(Arg2).f<#1 then begin
                    TFields28(Arg2).f := chr(1);
                  end;
                  if TFields28(Arg2).f>#2 then begin
                    TFields28(Arg2).f := chr(2);
                  end;
                end;
                27: begin
                  TFields29(Arg2).f := Letter3;
                  if TFields29(Arg2).f<#1 then begin
                    TFields29(Arg2).f := chr(1);
                  end;
                  if TFields29(Arg2).f>#2 then begin
                    TFields29(Arg2).f := chr(2);
                  end;
                end;
              else
              end;
            end;
            #63: begin
              case Num4 of
                0: begin
                  Num3 := ord(TFields24(Arg2).f);
                end;
                1: begin
                  Num3 := ord(TFields34(Arg2).f);
                end;
                2: begin
                  Num3 := ord(TFields35(Arg2).f);
                end;
                3: begin
                  Num3 := ord(TFields12(Arg2).f);
                end;
                4: begin
                  Num3 := ord(TFields14(Arg2).f);
                end;
                5: begin
                  Num3 := ord(TFields9(Arg2).f);
                end;
                7: begin
                  Num3 := ord(TFields25(Arg2).f);
                end;
                14: begin
                  Num3 := TFields26(Arg2).f;
                end;
                19: begin
                  Num3 := TFields27(Arg2).f;
                end;
                26: begin
                  Num3 := ord(TFields28(Arg2).f);
                end;
                27: begin
                  Num3 := ord(TFields29(Arg2).f);
                end;
              else
                Num3 := 0;
              end;
              str(Num3, Temp5);                                       { Convert the number to text. }
              while Value12<3 do begin
                Temp5 := '0'+Temp5;
              end;
              TFields13(Arg2).f := TFields13(Arg2).f+TFields12(Arg2).f+TFields14(Arg2).f+Temp5;
            end;
          else
            exit;
          end;
        end;
        #86: begin
          Num3 := GetCapiIsdn(Temp3, byte(Arg2));
          if not (Letter3 in [#0..#1]) then begin
            exit;
          end;
        end;
        #88: begin
          Num3 := GetCapiIsdn(Temp3, byte(Arg2));
          if Letter3 in [#0..#9] then begin
            TFields36(Arg2).f := Letter3;
          end else begin
            exit;
          end;
        end;
        #90: begin
          Num3 := GetCapiIsdn(Temp3, byte(Arg2));
          if Num3<>0 then begin
            exit;
          end;
          CapiIsdnSetReset(byte(Arg2));
          break;
        end;
        #38: begin
          Value5 := 1;
        end;
        #36: begin
          if Value11=0 then begin
            { Select help for this screen. }
            SetHelpTopic('COMMUNIC.HLP', '^hISDN AT-commands supported^n');
            SetupIntlUpdateSetupIntl15;
            Value11 := 1;
          end;
        end;
      else
        exit;
      end;
    end;
  end;
  if Value5=0 then begin
    TFields5(Arg2).f := 1;
  end;
end;


{ Call TFields6 and TFields37. }
procedure CapiIsdnUpdateCapiIsdn(var Arg2);
var
  Temp3: byte;  { temp3 }

begin
  TFields6(Arg2).f := 0;
  TFields37(Arg2).f := 0;
  TFields33(Arg2).f := 1;
  TFields15(Arg2).f := 1;
  TFields38(Arg2).f := 9;
  TFields39(Arg2).f := 0;
  TFields40(Arg2).f := 0;
  TFields41(Arg2).f := 43;
  TFields42(Arg2).f := 13;
  TFields43(Arg2).f := 10;
  TFields44(Arg2).f := 8;
  TFields45(Arg2).f := 30;
  TFields26(Arg2).f := 128;
  TFields27(Arg2).f := 0;
  TFields46(Arg2).f := 2;
  TFields47(Arg2).f := 2;
  TFields48(Arg2).f := 48;
  TFields49(Arg2).f := 1;
  TFields50(Arg2).f := 0;
  TFields51(Arg2).f := 0;
  TFields52(Arg2).f := 1;
  TFields53(Arg2).f := 0;
  for Temp3 := 0 to 9 do begin
    TFields8(Arg2).f[Temp3] := 1;
  end;
  TFields19(Arg2).f := 1;
end;


{ Update Temp12. }
function CapiIsdnGetCapiIsdn2(var Arg2): string;
var
  Temp3: TByteArray1;  { temp3 }
  Temp12: TStr128;  { copy result }
  Value14: byte absolute Temp12;

begin
  Temp12 := copy(paramstr(0), 1, length(paramstr(0))-12);             { Extract the required part of the string. }
  if Value14=0 then begin
    Temp12 := FExpand('.\');
  end;
  Temp12 := Temp12+'CAPI.CFG';
  CapiIsdnGetCapiIsdn2 := Temp12;
end;


{ Associate a path with Temp15. }
procedure CapiIsdnSetReset(var Arg2);
var
  Temp13: TByteArray256;  { temp13 }
  Temp14: string;  { argument to readln }
  Value15: byte;
  Temp15: text absolute Temp13;  { file used by CapiIsdnSetReset }
  Value16: byte absolute Temp14;
  Temp16: TByteArray256 absolute Temp14;

begin
  CapiIsdnUpdateCapiIsdn(byte(Arg2));
  assign(Temp15, CapiIsdnGetCapiIsdn2(byte(Arg2)));                   { Associate the file with its DOS name. }
  reset(Temp15);
  if ioresult=0 then begin
    while not eof(Temp15) do begin
      readln(Temp15, Temp14);
      Temp14 := 'AT'+Temp14+#13;
      for Value15 := 1 to Value16 do begin
        if UppercaseError(char(Temp16[Value15]), byte(Arg2)) then begin
        end;
      end;
    end;
    if ioresult=0 then begin                                          { Check the file operation. }
    end;
    close(Temp15);
    if ioresult=0 then begin
    end;
    TFields(Arg2).f := 0;
  end;
end;


{ Associate a path with Temp18. }
function CapiIsdnWriteClose(var Arg2): boolean;
var
  Temp17: TByteArray257;  { temp17 }
  Temp18: text absolute Temp17;  { file used by CapiIsdnWriteClose }

begin
  assign(Temp18, CapiIsdnGetCapiIsdn2(byte(Arg2)));                   { Associate the file with its DOS name. }
  rewrite(Temp18);
  if ioresult=0 then begin
    writeln(Temp18, chr(66), TFields54(Arg2).f);
    writeln(Temp18, chr(77), word(TFields49(Arg2).f));
    writeln(Temp18, chr(69), TFields55(Arg2).f);
    writeln(Temp18, chr(88), word(TFields38(Arg2).f));
    writeln(Temp18, '&C', TFields56(Arg2).f);
    writeln(Temp18, '&E'+TFields17(Arg2).f);
    writeln(Temp18, '&L'+CapiIsdnGetCapiIsdn(byte(Arg2)));
    writeln(Temp18, '&T', TFields20(Arg2).f);                         { Finish the output line. }
    writeln(Temp18, '&U', TFields21(Arg2).f);
    writeln(Temp18, 'S0=', word(TFields39(Arg2).f));
    writeln(Temp18, 'S1=', word(TFields40(Arg2).f));
    writeln(Temp18, 'S2=', word(TFields41(Arg2).f));
    writeln(Temp18, 'S3=', word(TFields42(Arg2).f));
    writeln(Temp18, 'S4=', word(TFields43(Arg2).f));
    writeln(Temp18, 'S5=', word(TFields44(Arg2).f));
    writeln(Temp18, 'S7=', word(TFields45(Arg2).f));
    writeln(Temp18, 'S14=', TFields26(Arg2).f);
    writeln(Temp18, 'S19=', TFields27(Arg2).f);                       { Finish the output line. }
    writeln(Temp18, 'S26=', word(TFields46(Arg2).f));
    writeln(Temp18, 'S27=', word(TFields47(Arg2).f));
    if ioresult=0 then begin
    end;
    close(Temp18);
    CapiIsdnWriteClose := ioresult=0;
  end else begin
    CapiIsdnWriteClose := false;
  end;
end;

end.
