{ CAPI 1.1 ISDN driver. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit CapiIsdn;
interface
uses Imports;
type
  TObjectView = object
    Fields: record case byte of
      255: (x: array[0..530] of byte);
      0: (DataValue: byte);
      1: (DataView: TFields);
      2: (DataView2: TFields2);
      3: (DataView3: TFields3);
      4: (DataView4: TFields4);
      5: (DataView5: TFields5);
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


function GetCapiIsdn(var Arg; var Arg2): word;
var
  Num: word;
  Temp: TByteArray1;
  Temp2: TStr10;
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


function CapiIsdnGetCapiIsdn(var Arg2): string;
var
  Temp3: byte;
  Value3: byte;
  Letter: TByteArray1;
  Temp4: TStr10;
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


procedure UpdateCapiIsdn(var Arg2);
var
  Temp3: byte;
  Value3: byte;
  Letter: char;
  Temp5: TStr40;
  Letter2: char;
  Temp6: TByteArray1;
  Num3: word;
  Num4: word;
  Value5: byte;
  Temp7: TByteArray3;
  Value6: byte;
  Value7: byte;
  Value8: byte;
  Value9: byte;
  Value10: byte;
  Value11: byte;
  Value12: byte absolute Temp5;
  Temp8: TByteArray41 absolute Temp5;
  Letter3: char absolute Num3;

  function ClearAnswer(Arg3: word; Arg4: word): string;
  var
    Temp9: TByteArray1;
    Temp10: TStr20;
    Value13: byte absolute Temp10;

  begin
    str(Arg3, Temp10);                                                { Convert the number to text. }
    while Value13<Arg4 do begin
      Temp10 := '0'+Temp10;
    end;
    ClearAnswer := Temp10;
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
            fillchar(TFields16(Arg2).f, 10, 0);                       { Initialise the work area. }
            for Value3 := 1 to Value12 do begin
              if Temp8[Value3]=42 then begin
                fillchar(TFields16(Arg2).f, 10, 1);
              end else if Temp8[Value3]=45 then begin
                fillchar(TFields16(Arg2).f, 10, 0);
              end else begin
                TFields8(Arg2).f[Temp8[Value3]-48] := 1;
              end;
            end;
            TFields17(Arg2).f := 1;
          end;
        end;
        #70: begin
          CapiIsdnUpdateCapiIsdn(byte(Arg2));
          break;
        end;
        #84: begin
          case GetCapiIsdn(Temp3, byte(Arg2)) of
            0: begin
              TFields18(Arg2).f := 0;
            end;
            1: begin
              TFields18(Arg2).f := 1;
            end;
          else
            exit;
          end;
        end;
        #85: begin
          case GetCapiIsdn(Temp3, byte(Arg2)) of
            0: begin
              TFields19(Arg2).f := 0;
            end;
            1: begin
              TFields19(Arg2).f := 1;
            end;
          else
            exit;
          end;
        end;
        #86: begin
          if Value6=0 then begin
            TFields13(Arg2).f := #12+TFields9(Arg2).f+TFields13(Arg2).f+TFields12(Arg2).f+TFields14(Arg2).f+
    '- TERMINATE - CAPI settings - AT$=Help &W=Save -'+TFields12(Arg2).f+TFields14(Arg2).f+TFields14(Arg2).f+
  'Protocol: B'+ClearAnswer(
    shortint(TFields20(Arg2).f), 0)+TFields12(Arg2).f+TFields14(Arg2).f+'Sound   : M'+ClearAnswer(ord(TFields21(Arg2).f),
  0)+TFields12(Arg2).f+TFields14(Arg2).f+
    'EAZ     : &L'+CapiIsdnGetCapiIsdn(byte(Arg2))+TFields12(Arg2).f+TFields14(Arg2).f+'TimeSync: &T'+ClearAnswer(
  TFields18(Arg2).f, 0)+TFields12(Arg2).f+TFields14(
    Arg2).f+'Charges : &U'+ClearAnswer(TFields19(Arg2).f, 0)+TFields12(Arg2).f+TFields14(Arg2).f+'Answer  : S00='+
  ClearAnswer(ord(TFields22(Arg2).f), 3)+
    TFields12(Arg2).f+TFields14(Arg2).f+'DialTime: S07='+ClearAnswer(ord(TFields23(Arg2).f), 3)+TFields12(Arg2).f+
  TFields14(Arg2).f+'Services: S14='+
    ClearAnswer(TFields24(Arg2).f, 5)+TFields12(Arg2).f+TFields14(Arg2).f+'Inactive: S19='+ClearAnswer(TFields25(Arg2).f,
  5)+TFields12(Arg2).f+TFields14(Arg2).f+
    'TxWindow: S26='+ClearAnswer(ord(TFields26(Arg2).f), 3)+TFields12(Arg2).f+TFields14(Arg2).f+'RxWindow: S27='+
  ClearAnswer(ord(TFields27(Arg2).f), 3)+
    TFields12(Arg2).f+TFields14(Arg2).f+TFields14(Arg2).f;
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
          TFields22(Arg2).f := chr(1);
        end;
        #66: begin
          Num3 := GetCapiIsdn(Temp3, byte(Arg2));
          if Letter3 in [#0..#3] then begin
            TFields20(Arg2).f := Letter3;
          end else begin
            exit;
          end;
        end;
        #68: begin
          { Extract the required part of the string. }
          Temp5 := copy(TFields28(Arg2).f, Temp3, TFields6(Arg2).f);
          for Value3 := 1 to Value12 do begin
            if not (Temp8[Value3] in [48..57, 76]) then begin
              delete(Temp5, Value3, 1);
            end;
          end;
          if pos('L', Temp5)<>0 then begin
            TFields30(Arg2).f := TFields29(Arg2).f;
          end else begin
            TFields30(Arg2).f := Temp5;
            TFields29(Arg2).f := TFields30(Arg2).f;
          end;
          break;
        end;
        #69: begin
          case GetCapiIsdn(Temp3, byte(Arg2)) of
            0: begin
              TFields31(Arg2).f := 0;
            end;
            1: begin
              TFields31(Arg2).f := 1;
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
    'Copyright (c) 1996 by Strathrory Systems Limited.'+TFields12(Arg2).f+TFields14(Arg2).f+TFields12(Arg2).f+TFields14(
  Arg2).f+'CAPI by: '+
    GetIsdnUtil+TFields12(Arg2).f+TFields14(Arg2).f+'Version: '+IsdnUtilGetIsdnUtil3+TFields12(Arg2).f+TFields14(Arg2).f+
  '    S/N: '+IsdnUtilGetIsdnUtil2+TFields12(Arg2).f+TFields14(
    Arg2).f+TFields12(Arg2).f+TFields14(Arg2).f;
                Value7 := 1;
              end;
            end;
            2: begin
              if Value9=0 then begin
                TFields13(Arg2).f := TFields13(Arg2).f+TFields12(Arg2).f+TFields14(Arg2).f+TFields12(Arg2).f+TFields14(
  Arg2).f+'Last dialed: '+TFields29(Arg2).f+TFields12(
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
            TFields21(Arg2).f := Letter3;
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
          if length(copy(TFields28(Arg2).f, Temp3, 1))<>0 then begin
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
                  TFields22(Arg2).f := Letter3;
                end;
                1: begin
                  TFields32(Arg2).f := Letter3;
                end;
                2: begin
                  TFields33(Arg2).f := Letter3;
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
                  TFields23(Arg2).f := Letter3;
                end;
                14: begin
                  TFields24(Arg2).f := Num3;
                  TFields17(Arg2).f := 1;
                end;
                19: begin
                  TFields25(Arg2).f := Num3;
                  DigiArea5 := TFields25(Arg2).f;
                  NewTimerSecs(DigiArea15, DigiArea5);
                end;
                26: begin
                  TFields26(Arg2).f := Letter3;
                  if TFields26(Arg2).f<#1 then begin
                    TFields26(Arg2).f := chr(1);
                  end;
                  if TFields26(Arg2).f>#2 then begin
                    TFields26(Arg2).f := chr(2);
                  end;
                end;
                27: begin
                  TFields27(Arg2).f := Letter3;
                  if TFields27(Arg2).f<#1 then begin
                    TFields27(Arg2).f := chr(1);
                  end;
                  if TFields27(Arg2).f>#2 then begin
                    TFields27(Arg2).f := chr(2);
                  end;
                end;
              else
              end;
            end;
            #63: begin
              case Num4 of
                0: begin
                  Num3 := ord(TFields22(Arg2).f);
                end;
                1: begin
                  Num3 := ord(TFields32(Arg2).f);
                end;
                2: begin
                  Num3 := ord(TFields33(Arg2).f);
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
                  Num3 := ord(TFields23(Arg2).f);
                end;
                14: begin
                  Num3 := TFields24(Arg2).f;
                end;
                19: begin
                  Num3 := TFields25(Arg2).f;
                end;
                26: begin
                  Num3 := ord(TFields26(Arg2).f);
                end;
                27: begin
                  Num3 := ord(TFields27(Arg2).f);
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
            TFields34(Arg2).f := Letter3;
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


procedure CapiIsdnUpdateCapiIsdn(var Arg2);
var
  Temp3: byte;

begin
  TFields6(Arg2).f := 0;
  TFields35(Arg2).f := 0;
  TFields31(Arg2).f := 1;
  TFields15(Arg2).f := 1;
  TFields36(Arg2).f := 9;
  TFields37(Arg2).f := 1;
  TFields38(Arg2).f := 0;
  TFields39(Arg2).f := 43;
  TFields40(Arg2).f := 13;
  TFields41(Arg2).f := 10;
  TFields42(Arg2).f := 8;
  TFields43(Arg2).f := 30;
  TFields24(Arg2).f := 128;
  TFields25(Arg2).f := 0;
  TFields44(Arg2).f := 2;
  TFields45(Arg2).f := 2;
  TFields46(Arg2).f := 1;
  TFields47(Arg2).f := 0;
  TFields48(Arg2).f := 0;
  TFields49(Arg2).f := 1;
  TFields50(Arg2).f := 0;
  for Temp3 := 0 to 9 do begin
    TFields8(Arg2).f[Temp3] := 1;
  end;
  TFields17(Arg2).f := 1;
end;


function CapiIsdnGetCapiIsdn2(var Arg2): string;
var
  Temp3: TByteArray1;
  Temp11: TStr128;
  Value14: byte absolute Temp11;

begin
  Temp11 := copy(paramstr(0), 1, length(paramstr(0))-12);             { Extract the required part of the string. }
  if Value14=0 then begin
    Temp11 := FExpand('.\');
  end;
  Temp11 := Temp11+'CAPI.CFG';
  CapiIsdnGetCapiIsdn2 := Temp11;
end;


procedure CapiIsdnSetReset(var Arg2);
var
  Temp12: TByteArray256;
  Temp13: string;
  Value15: byte;
  Temp14: text absolute Temp12;
  Value16: byte absolute Temp13;
  Temp15: TByteArray256 absolute Temp13;

begin
  CapiIsdnUpdateCapiIsdn(byte(Arg2));
  assign(Temp14, CapiIsdnGetCapiIsdn2(byte(Arg2)));                   { Associate the file with its DOS name. }
  reset(Temp14);
  if ioresult=0 then begin
    while not eof(Temp14) do begin
      readln(Temp14, Temp13);
      Temp13 := 'AT'+Temp13+#13;
      for Value15 := 1 to Value16 do begin
        if UppercaseError(char(Temp15[Value15]), byte(Arg2)) then begin
        end;
      end;
    end;
    if ioresult=0 then begin                                          { Check the file operation. }
    end;
    close(Temp14);
    if ioresult=0 then begin
    end;
    TFields(Arg2).f := 0;
  end;
end;


function CapiIsdnWriteClose(var Arg2): boolean;
var
  Temp16: TByteArray257;
  Temp17: text absolute Temp16;

begin
  assign(Temp17, CapiIsdnGetCapiIsdn2(byte(Arg2)));                   { Associate the file with its DOS name. }
  rewrite(Temp17);
  if ioresult=0 then begin
    writeln(Temp17, chr(66), TFields51(Arg2).f);
    writeln(Temp17, chr(77), word(TFields46(Arg2).f));
    writeln(Temp17, chr(69), TFields52(Arg2).f);
    writeln(Temp17, chr(88), word(TFields36(Arg2).f));
    writeln(Temp17, '&C', TFields53(Arg2).f);
    writeln(Temp17, '&L'+CapiIsdnGetCapiIsdn(byte(Arg2)));
    writeln(Temp17, '&T', TFields18(Arg2).f);
    writeln(Temp17, '&U', TFields19(Arg2).f);                         { Finish the output line. }
    writeln(Temp17, 'S0=', word(TFields37(Arg2).f));
    writeln(Temp17, 'S1=', word(TFields38(Arg2).f));
    writeln(Temp17, 'S2=', word(TFields39(Arg2).f));
    writeln(Temp17, 'S3=', word(TFields40(Arg2).f));
    writeln(Temp17, 'S4=', word(TFields41(Arg2).f));
    writeln(Temp17, 'S5=', word(TFields42(Arg2).f));
    writeln(Temp17, 'S7=', word(TFields43(Arg2).f));
    writeln(Temp17, 'S14=', TFields24(Arg2).f);
    writeln(Temp17, 'S19=', TFields25(Arg2).f);
    writeln(Temp17, 'S26=', word(TFields44(Arg2).f));                 { Finish the output line. }
    writeln(Temp17, 'S27=', word(TFields45(Arg2).f));
    if ioresult=0 then begin
    end;
    close(Temp17);
    CapiIsdnWriteClose := ioresult=0;
  end else begin
    CapiIsdnWriteClose := false;
  end;
end;

end.
