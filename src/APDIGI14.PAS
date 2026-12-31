{ Digi serial communications services. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ApDigi14;
interface
uses Imports;
procedure ApDigi14UpdateApDigi1436(Arg5: pointer);
function ApDigi14GetApDigi1410(Arg5: boolean): word;
function ApDigi14GetApDigi1411: word;
function ApDigi14GetApDigi1412(Arg5: pointer): boolean;
procedure ApDigi14UpdateApDigi1442(Arg5: string);
procedure ApDigi14UpdateApDigi1443;
procedure ApDigi14UpdateApDigi1444(Arg5: longint);
procedure ApDigi14UpdateApDigi1445(Arg5: longint);
procedure ApDigi14UpdateApDigi1446(var Arg5);
procedure ApDigi14UpdateApDigi1447(var Arg3; Arg4: byte; Arg5: longint);
procedure ApDigi14UpdateApDigi1448(Arg9: pointer; Arg10: byte; Arg11: word; Arg8: word; Arg12: word; Arg7: word; Arg3:
  word; Arg6:
    longint; Arg5: word);
procedure ApDigi14UpdateApDigi1449(var Arg5);
procedure ApDigi14UpdateApDigi1450(Arg3: word; Arg4: word; Arg6: word; Arg5: word);
procedure ApDigi14UpdateApDigi1451(Arg12: pointer; Arg3: pointer; Arg4: byte; Arg6: byte; Arg5: byte);
procedure ApDigi14UpdateApDigi1452(Arg9: pointer; var Arg11; var Arg12; var Arg3; var Arg6; Arg5: byte);
procedure ApDigi14UpdateApDigi1453(Arg4: pointer; Arg6: byte; Arg5: byte);
procedure ApDigi14UpdateApDigi1454(Arg7: pointer; Arg4: pointer; Arg5: pointer);
function ApDigi14GetApDigi1413(Arg5: pointer): boolean;
procedure ApDigi14UpdateApDigi1455(Arg4: pointer; Arg5: pointer);
procedure ApDigi14UpdateApDigi1456(Arg6: longint; Arg5: byte);
procedure ApDigi14UpdateApDigi1457(Arg12: pointer; var Arg3; Arg4: word; var Arg5);
function ApDigi14GetApDigi1414(Arg5: pointer): byte;
function ApDigi14GetApDigi1415(Arg5: pointer): boolean;
procedure ApDigi14UpdateApDigi1458(Arg5: longint);
procedure ApDigi14UpdateApDigi1459(Arg6: longint; Arg5: word);
procedure ApDigi14UpdateApDigi1460(Arg4: word; Arg6: word; Arg5: word);
procedure ApDigi14UpdateApDigi1461(Arg3: word; Arg4: word; Arg6: word; Arg5: word);
procedure ApDigi14UpdateApDigi1462(Arg3: word; Arg4: word; Arg6: word; Arg5: word);
procedure SetApDigi143(Arg6: pointer; Arg5: word);
function GetApDigi142(Arg5: pointer): byte;
function GetApDigi143(Arg5: pointer): byte;
procedure ApDigi14UpdateApDigi1463(Arg7: longint; Arg3: word; Arg4: word; Arg6: word; Arg5: word);
function GetApDigi144(Arg5: pointer): byte;
procedure ApDigi14UpdateApDigi1464(Arg7: longint; Arg3: word; Arg4: word; Arg6: word; Arg5: word);
function GetApDigi145(Arg5: pointer): byte;
procedure ApDigi14UpdateApDigi1465(Arg3: longint; Arg4: word; Arg6: word; Arg5: word);
procedure ApDigi14UpdateApDigi1466(Arg10: pointer; Arg8: pointer; Arg7: pointer; Arg4: pointer; Arg5: pointer);
procedure ApDigi14UpdateApDigi1467(Arg4: longint; Arg6: byte; Arg5: byte);
procedure SetApDigi145;
procedure ApDigi14UpdateApDigi1468;
implementation

{ Update Temp, DgroArea152, Temp3 and call PWord. }
procedure ApDigi14UpdateApDigi1436(Arg5: pointer);
var
  Num: word;
  Temp: byte;  { argument to PByte }
  Temp2: TByteArray1;  { temp2 }
  Temp3: word;  { IsdnUtilGetIsdnUtil8 result }
  Num2: TByteArray2;
  Num3: word;
  Value: byte absolute Num3;

begin
  if PByte(DigiArea7)^=2 then begin
    Num := PFields(Arg5)^.f;
    if (Num<>0) and ((DigiArea13<1) or (Num>=2048)) then begin
      Temp := 255;
      for Num3 := 1 to PFields2(DigiArea7)^.f do begin
        if CnstArea123View[Num3].a<>0 then begin
          Temp := Value;
          break;
        end;
      end;
      if Temp<>255 then begin
        if Num>2048 then begin
          Num := 2048;
        end;
        Num3 := BuffStreGetBuffStre4(PByte(DigiArea3View[Temp])^, Num, PFields4(Arg5)^.f);
        if Num3<>0 then begin
          DgroArea152 := Num3;
          CnstArea123View[Temp].a := 0;
          DigiArea13View[Temp].a := DigiArea4;
          PWord(DigiArea3)^ := DigiArea12;
          PFields5(DigiArea3)^.f := Num3;
          PFields6(DigiArea3)^.f := DigiArea3View[Temp];
          PFields7(DigiArea3)^.f := DigiArea4;
          PFields8(DigiArea3)^.f := 0;
          Temp3 := IsdnUtilGetIsdnUtil8(134, PByteArray203(DigiArea3)^, 11);
          if Temp3<>0 then begin
            CnstArea123View[Temp].a := 1;
            DigiArea13View[Temp].a := 0;
          end else begin
            inc(DigiArea13);
            DgroArea150 := DigiArea13;
            inc(DigiArea4);
            ApDigi14UpdateApDigi1436(Arg5);
          end;
        end;
      end;
    end;
  end;
end;


{ Update Temp2, Temp3 and call PByte. }
function ApDigi14GetApDigi1410(Arg5: boolean): word;
var
  Temp2: word;  { temp2 }
  Temp3: word;
  Num2: word;
  ArgView: byte absolute Arg5;

begin
  PByte(DigiArea3)^ := 0;
  PFields9(DigiArea3)^.f := 63;
  Temp2 := 0;
  if ArgView<>0 then begin
    for Temp3 := 0 to 9 do begin
      if PFields10(DigiArea7)^.f[Temp3]<>0 then begin
        Temp2 := word(1 shl Temp3) or Temp2;
      end;
    end;
  end;
  PFields11(DigiArea3)^.f := Temp2;
  PFields12(DigiArea3)^.f := PFields13(DigiArea7)^.f;
  Num2 := IsdnUtilGetIsdnUtil8(5, PByteArray203(DigiArea3)^, 9);
  PFields14(DigiArea7)^.f := Num2<>0;
  ApDigi14GetApDigi1410 := Num2;
end;


{ Return Num2. }
function ApDigi14GetApDigi1411: word;
var
  Temp3: TByteArray4;  { temp3 }
  Num2: word;

begin
  PWord(DigiArea3)^ := DigiArea10;
  PFields15(DigiArea3)^.f := 63;
  Num2 := IsdnUtilGetIsdnUtil8(7, PByteArray203(DigiArea3)^, 6);
  ApDigi14GetApDigi1411 := Num2;
end;


{ Dispatch on Num2 and call PFields14, ApDigi14UpdateApDigi1443. }
function ApDigi14GetApDigi1412(Arg5: pointer): boolean;
var
  Num: TByteArray1;
  Temp3: pointer;  { temp3 }
  Num2: word;
  Num3: word;
  Temp4: TByteArray1;  { temp4 }
  Temp5: TStr50;  { temp5 }

  { Call PWord and PFields17. }
  procedure ApDigi14UpdateApDigi1437;

  begin
    PWord(DigiArea3)^ := DigiArea10;
    case PFields16(DigiArea7)^.f of
      0: begin
        PFields17(DigiArea3)^.f := 1;
        PFields18(DigiArea3)^.f := 0;
      end;
      1: begin
        PFields17(DigiArea3)^.f := 8;
        PFields18(DigiArea3)^.f := 64;
      end;
      2: begin
        PFields17(DigiArea3)^.f := 8;
        PFields18(DigiArea3)^.f := 199;
      end;
      3: begin
        PFields17(DigiArea3)^.f := 1;
        PFields18(DigiArea3)^.f := 0;
      end;
    end;
    PFields19(DigiArea3)^.f := 7;
    PFields20(DigiArea3)^.f := 2048;
    PFields21(DigiArea3)^.f := 3;
    PFields22(DigiArea3)^.f := 1;
    PFields7(DigiArea3)^.f := 8;
    PFields23(DigiArea3)^.f := 2;
    PFields24(DigiArea3)^.f := 0;
  end;


  { Call UpdateOpCrt12 and UpdateOpCrt11. }
  procedure ApDigi14UpdateApDigi1438;

  begin
    UpdateOpCrt12(165);
    UpdateOpCrt11(100);
    UpdateOpCrt13;
  end;


  { Call UpdateOpCrt12 and UpdateOpCrt11. }
  procedure ApDigi14UpdateApDigi1439;

  begin
    UpdateOpCrt12(110);
    UpdateOpCrt11(100);
    UpdateOpCrt13;
  end;


  { Update Temp7.f, FieldValue, FieldCount and call SetDate. }
  procedure ApDigi14UpdateApDigi1440(Arg13: TStr30);
  var
    Total: longint;  { total }
    Num4: word;
    Temp6: TByteArray30;  { temp6 }
    Num5: word absolute Total;
    Temp7: TFields5 absolute Total;
    ArgView2: byte absolute Arg13;

  begin
    Num4 := LeadingNumber(copy(Arg13, 1, 2));                         { Extract the required part of the string. }
    Num5 := LeadingNumber(copy(Arg13, 4, 2));
    Temp7.f := LeadingNumber(copy(Arg13, 7, 2))+1900;
    if Temp7.f<1990 then begin
      inc(Temp7.f, 100);
    end;
    SetDate(Temp7.f, Num5, Num4);
    if ArgView2>13 then begin
      with PView(DigiArea7)^ do begin
        FieldValue := 1;
        NewTimer(FieldValue2, 0);                                     { Start the timeout. }
        FieldCount := LeadingNumber(copy(Arg13, 10, 2))*3600+LeadingNumber(copy(Arg13, 13, 2))*60;
        if ArgView2>14 then begin
          inc(FieldCount, LeadingNumber(copy(Arg13, 16, 2)));
          FieldValue3 := 1;
        end else begin
          FieldValue3 := 0;
        end;
      end;
    end;
  end;


  { Dispatch on DigiArea9 and call PFields28, PWord. }
  procedure UpdateConnect(Arg13: pointer);
  label Branch;
  var
    Addr: pointer;  { PFields26 result }
    Num6: word;
    Total2: longint;  { total2 }
    Num7: word;
    Temp8: TByteArray2;  { argument to GetTime }
    Total3: longint;  { total3 }
    Total4: longint;  { total4 }
    Flag: boolean;  { PFields33 result }
    Temp9: TFields5 absolute Total2;
    Num8: word absolute Total2;
    Num9: word absolute Total4;

  begin
    case PFields25(Arg13)^.f of
      134: begin
        Addr := PFields26(Arg13)^.f;
        Num3 := BuffStreGetBuffStre2(PByte(Addr)^, PFields27(Arg13)^.f, PFields28(Arg5)^.f);
        DgroArea149 := PFields27(Arg13)^.f;
        PWord(DigiArea3)^ := PFields29(Arg13)^.f;
        PFields17(DigiArea3)^.f := PFields30(Arg13)^.f;
        Num2 := IsdnUtilGetIsdnUtil9(134, PByteArray203(DigiArea3)^, 3, PFields31(Arg13)^.f);
      end;
      2: begin
        if PByte(DigiArea7)^=2 then begin
          PWord(DigiArea3)^ := PFields29(Arg13)^.f;
          PFields17(DigiArea3)^.f := 255;
          Num2 := IsdnUtilGetIsdnUtil9(2, PByteArray203(DigiArea3)^, 3, PFields31(Arg13)^.f);
        end else begin
          with PView2(DigiArea7)^ do begin
            { Extract the required part of the string. }
            if not BuffStreGetBuffStre(FieldCh+FieldCh2+'RING'+' '+copy(PFields32(Arg13)^.f, 2, 255)+FieldCh+FieldCh2,
  PFields28(Arg5)^.f)
    then begin
            end;
          end;
          Flag := PFields33(DigiArea7)^.f<>0;
          if not Flag then begin
            if (MailFlags<>0) and (ScrArea21=0) then begin
              Flag := DrawDialogsCall(copy(PFields32(Arg13)^.f, 2, 40));
            end;
            if not Flag then begin
              PWord(DigiArea3)^ := PFields29(Arg13)^.f;
              PFields17(DigiArea3)^.f := 3;
              Num2 := IsdnUtilGetIsdnUtil9(2, PByteArray203(DigiArea3)^, 3, PFields31(Arg13)^.f);
              ApDigi14UpdateApDigi1443;
            end;
          end;
          if Flag then begin
            DigiArea8 := PFields31(Arg13)^.f;
            DigiArea10 := PFields29(Arg13)^.f;
            PFields34(DigiArea7)^.f := 1;
            ApDigi14UpdateApDigi1437;
            Num2 := IsdnUtilGetIsdnUtil8(64, PByteArray203(DigiArea3)^, 11);
            DigiArea9 := 11;
          end;
        end;
      end;
      3: begin
        PWord(DigiArea3)^ := PFields29(Arg13)^.f;
        Num2 := IsdnUtilGetIsdnUtil9(3, PByteArray203(DigiArea3)^, 2, PFields31(Arg13)^.f);
        case DigiArea9 of
          2: begin
            ApDigi14UpdateApDigi1437;
            Num2 := IsdnUtilGetIsdnUtil8(64, PByteArray203(DigiArea3)^, 11);
            DigiArea9 := 3;
          end;
          14: begin
            DigiArea9 := 100;
          end;
        end;
      end;
      4: begin
        case PFields27(Arg13)^.f of
          13057, 13058, 13061, 13062, 13063, 13450, 13472, 13475, 13529, 13552: begin
            Temp5 := 'NO DIALTONE';
          end;
          13473, 13499, 13501: begin
            Temp5 := 'BUSY';
          end;
          13498, 13502: begin
            Temp5 := 'NO ANSWER';
          end;
        else
          Temp5 := 'NO CARRIER';
        end;
        Temp5 := Temp5+'/CAUSE='+UpdateApmiApmo3(VideHelpGetVideHelp2(PFields27(Arg13)^.f));
        PWord(DigiArea3)^ := PFields29(Arg13)^.f;
        Num2 := IsdnUtilGetIsdnUtil9(4, PByteArray203(DigiArea3)^, 2, PFields31(Arg13)^.f);
        if DigiArea9>0 then begin
          with PView3(DigiArea7)^ do begin
            if BuffStreGetBuffStre(FieldCh3+FieldCh4+Temp5+FieldCh3+FieldCh4, PFields28(Arg5)^.f) then begin
            end;
          end;
        end;
        DigiArea9 := 0;
        DigiArea11 := 0;
        PFields35(Arg5)^.f := PFields35(Arg5)^.f and 127;
        PByte(DigiArea7)^ := 0;
        with PView4(DigiArea7)^ do begin
          if FieldValue4<>0 then begin
            inc(FieldCount2, RemainingTimeInSecs(FieldData));
            GetTime(Temp9.f, Num8, Num7, Temp8);                      { Read the system clock. }
            Total3 := Num7+(60*Num8+longint(Temp9.f)*3600);
            Temp9.f := FieldCount2 div 3600;
            Total4 := (FieldCount2-longint(Temp9.f)*3600) div 60;
            Num8 := Num9;
            Num7 := FieldCount2 mod 60;
            Total3 := Total3-FieldCount2;
            if Total3<0 then begin
              Total3 := Total3*(-1);
            end;
            if (FieldValue5<>0) and (Total3>10) or (FieldValue5=0) and (Total3>61) then begin
              SetTime(Temp9.f, Num8, Num7, Num7);
              goto Branch;
            end;
Branch:
            FieldValue4 := 0;
          end;
          FieldFlag := ApDigi14GetApDigi1410(true)<>0;
          if FieldValue6<>0 then begin
            ApDigi14UpdateApDigi1439;
          end;
        end;
      end;
      7: begin
        PWord(DigiArea3)^ := PFields29(Arg13)^.f;
        Num2 := IsdnUtilGetIsdnUtil9(7, PByteArray203(DigiArea3)^, 2, PFields31(Arg13)^.f);
        case PFields18(Arg13)^.f of
          2: begin
            PFields36(DigiArea7)^.f := LeadingNumber(TrimChars(PFields37(Arg13)^.f, [0..47, 58..255]));
          end;
          3: begin
            if PFields38(DigiArea7)^.f<>0 then begin
              ApDigi14UpdateApDigi1440(PFields37(Arg13)^.f);
            end;
          end;
        end;
      end;
      8: begin
        PWord(DigiArea3)^ := PFields29(Arg13)^.f;
        Num2 := IsdnUtilGetIsdnUtil9(8, PByteArray203(DigiArea3)^, 2, PFields31(Arg13)^.f);
      end;
      130: begin
        PWord(DigiArea3)^ := PFields29(Arg13)^.f;
        PFields17(DigiArea3)^.f := 0;
        PFields19(DigiArea3)^.f := 0;
        Num2 := IsdnUtilGetIsdnUtil9(130, PByteArray203(DigiArea3)^, 4, PFields31(Arg13)^.f);
        DigiArea12 := PFields29(Arg13)^.f;
        DigiArea11 := 13;
      end;
      131: begin
        PWord(DigiArea3)^ := PFields29(Arg13)^.f;
        Num2 := IsdnUtilGetIsdnUtil9(131, PByteArray203(DigiArea3)^, 2, PFields31(Arg13)^.f);
        DigiArea11 := 100;
        if PFields39(DigiArea7)^.f<>0 then begin
          ApDigi14UpdateApDigi1438;
        end;
        PFields36(DigiArea7)^.f := 0;
        PFields35(Arg5)^.f := PFields35(Arg5)^.f or 128;
        PByte(DigiArea7)^ := 2;
        DigiArea13 := 0;
        for Num6 := 1 to 2 do begin
          CnstArea123View[Num6].a := 1;
          DigiArea13View[Num6].a := 0;
        end;
        with PView5(DigiArea7)^ do begin
          if not BuffStreGetBuffStre(FieldCh5+FieldCh6+'CONNECT ', PFields28(Arg5)^.f) then begin
          end;
          case FieldValue7 of
            0: begin
              if not BuffStreGetBuffStre('64000/ARQ/X75', PFields28(Arg5)^.f) then begin
              end;
              DigiArea := 'B3-1';
              DigiArea2 := 'X75 ';
            end;
            1: begin
              if not BuffStreGetBuffStre('38400/ARQ/V110', PFields28(Arg5)^.f) then begin
              end;
              DigiArea := 'B3-1';
              DigiArea2 := 'V110';
            end;
            2: begin
              if not BuffStreGetBuffStre('19200/ARQ/V110', PFields28(Arg5)^.f) then begin
              end;
              DigiArea := 'B3-1';
              DigiArea2 := 'V110';
            end;
            3: begin
              if not BuffStreGetBuffStre('64000/ARQ/X75', PFields28(Arg5)^.f) then begin
              end;
              DigiArea := 'B3-?';
              DigiArea2 := 'X75 ';
            end;
          end;
          if not BuffStreGetBuffStre(FieldCh5+FieldCh6, PFields28(Arg5)^.f) then begin
          end;
        end;
        DigiArea13 := 0;
      end;
      132: begin
        PWord(DigiArea3)^ := PFields29(Arg13)^.f;
        Num2 := IsdnUtilGetIsdnUtil9(132, PByteArray203(DigiArea3)^, 2, PFields31(Arg13)^.f);
        DigiArea11 := 0;
        PWord(DigiArea3)^ := DigiArea10;
        PFields17(DigiArea3)^.f := 0;
        Num2 := IsdnUtilGetIsdnUtil8(4, PByteArray203(DigiArea3)^, 3);
        DigiArea9 := 21;
      end;
      1: begin
        PWord(DigiArea3)^ := PFields29(Arg13)^.f;
        Num2 := IsdnUtilGetIsdnUtil9(1, PByteArray203(DigiArea3)^, 2, PFields31(Arg13)^.f);
      end;
      135: begin
        Num2 := IsdnUtilGetIsdnUtil9(135, PByteArray203(DigiArea3)^, 0, PFields31(Arg13)^.f);
      end;
      255: begin
        Num2 := IsdnUtilGetIsdnUtil9(255, PByteArray203(DigiArea3)^, 0, PFields31(Arg13)^.f);
      end;
    else
      Num2 := IsdnUtilGetIsdnUtil9(PFields25(Arg13)^.f, PByteArray203(DigiArea3)^, 0, PFields31(Arg13)^.f);
    end;
  end;


  { Dispatch on DigiArea9 and call ApDigi14UpdateApDigi1436, PFields14. }
  procedure ApDigi14UpdateApDigi1441(Arg13: pointer);
  var
    Num10: word;

  begin
    case PFields25(Arg13)^.f of
      134: begin
        for Num10 := 1 to PFields2(DigiArea7)^.f do begin
          if (CnstArea123View[Num10].a=0) and (PFields18(Arg13)^.f=DigiArea13View[Num10].a) then begin
            CnstArea123View[Num10].a := 1;
            DigiArea13View[Num10].a := 0;
            if DigiArea13>0 then begin
              dec(DigiArea13);
            end;
            break;
          end;
        end;
        ApDigi14UpdateApDigi1436(Arg5);
      end;
      2: begin
        if PFields27(Arg13)^.f=0 then begin
          DigiArea8 := PFields31(Arg13)^.f;
          DigiArea10 := PFields29(Arg13)^.f;
          DigiArea9 := 2;
        end;
      end;
      9: begin
      end;
      4: begin
        DigiArea9 := 22;
      end;
      5: begin
        PFields14(DigiArea7)^.f := false;
      end;
      6: begin
      end;
      7: begin
      end;
      8: begin
      end;
      64: begin
        if (PFields27(Arg13)^.f=0) and ((DigiArea9=3) or (DigiArea9=11)) then begin
          PWord(DigiArea3)^ := DigiArea10;
          PFields17(DigiArea3)^.f := DgroArea153;
          PFields19(DigiArea3)^.f := 0;
          Num2 := IsdnUtilGetIsdnUtil8(128, PByteArray203(DigiArea3)^, 4);
          inc(DigiArea9);
        end;
      end;
      128: begin
        if PFields27(Arg13)^.f=0 then begin
          case DigiArea9 of
            4: begin
              DigiArea9 := 100;
              PWord(DigiArea3)^ := DigiArea10;
              PFields17(DigiArea3)^.f := 0;
              Num2 := IsdnUtilGetIsdnUtil8(130, PByteArray203(DigiArea3)^, 3);
              DigiArea11 := 1;
            end;
            12: begin
              PWord(DigiArea3)^ := PFields29(Arg13)^.f;
              Num2 := IsdnUtilGetIsdnUtil8(129, PByteArray203(DigiArea3)^, 2);
              DigiArea9 := 13;
            end;
          end;
        end;
      end;
      129: begin
        if PFields27(Arg13)^.f=0 then begin
          case DigiArea9 of
            100: begin
              PWord(DigiArea3)^ := DigiArea10;
              PFields17(DigiArea3)^.f := 0;
              Num2 := IsdnUtilGetIsdnUtil8(130, PByteArray203(DigiArea3)^, 3);
              DigiArea11 := 1;
            end;
            13: begin
              PWord(DigiArea3)^ := DigiArea10;
              PFields17(DigiArea3)^.f := 0;
              Num2 := IsdnUtilGetIsdnUtil9(2, PByteArray203(DigiArea3)^, 3, DigiArea8);
              DigiArea9 := 14;
            end;
          end;
        end;
      end;
      130: begin
        if (PFields40(Arg13)^.f=0) and (DigiArea11=1) then begin
          DigiArea12 := PFields27(Arg13)^.f;
          DigiArea11 := 2;
        end;
      end;
      132: begin
        DigiArea11 := 22;
      end;
      133: begin
      end;
      255: begin
      end;
    end;
  end;


begin
  if PFields14(DigiArea7)^.f then begin
    PFields14(DigiArea7)^.f := ApDigi14GetApDigi1410(PByte(DigiArea7)^<>2)<>0;
  end;
  { Test for timeout. }
  if (PByte(DigiArea7)^=1) and TimerExpired(DigiArea14) then begin
    ApDigi14UpdateApDigi1443;
  end;
  ApDigi14GetApDigi1412 := true;
  Num2 := IsdnUtilGetIsdnUtil(Temp3);
  case Num2 of
    0: begin
      case PFields41(Temp3)^.f of
        2: begin
          UpdateConnect(Temp3);
        end;
        1: begin
          ApDigi14UpdateApDigi1441(Temp3);
        end;
      end;
      if DigiArea5>0 then begin
        NewTimerSecs(DigiArea15, DigiArea5);
      end;
    end;
    4102: begin
      ApDigi14UpdateApDigi1436(Arg5);
      ApDigi14GetApDigi1412 := false;
      exit;
    end;
  end;
end;


{ Update DigiArea, DigiArea10, DigiArea9 and call PFields14. }
procedure ApDigi14UpdateApDigi1442(Arg5: string);
var
  Num11: word;

begin
  PFields14(DigiArea7)^.f := ApDigi14GetApDigi1410(false)<>0;
  DigiArea := 'C-D ';
  DigiArea10 := 0;
  DigiArea9 := 0;
  DigiArea12 := 0;
  DigiArea11 := 0;
  PByte(DigiArea3)^ := 0;
  PFields42(DigiArea3)^.f := 131;
  PFields15(DigiArea3)^.f := 63;
  PFields21(DigiArea3)^.f := 7;
  case PFields16(DigiArea7)^.f of
    0: begin
      PFields22(DigiArea3)^.f := 0;
    end;
    1: begin
      PFields22(DigiArea3)^.f := 64;
    end;
    2: begin
      PFields22(DigiArea3)^.f := 199;
    end;
    3: begin
      PFields22(DigiArea3)^.f := 128;
    end;
  end;
  PFields7(DigiArea3)^.f := PFields43(DigiArea7)^.f;
  PFields44(DigiArea3)^.f := '€'+Arg5;
  Num11 := IsdnUtilGetIsdnUtil8(2, PByteArray203(DigiArea3)^, PFields23(DigiArea3)^.f+10);
  if Num11=0 then begin
    DigiArea9 := 1;
  end;
  NewTimerSecs(DigiArea14Value, word(PFields45(DigiArea7)^.f));
end;


{ Dispatch on DigiArea9 and call PWord, PFields17. }
procedure ApDigi14UpdateApDigi1443;
var
  Value2: byte;
  Num: byte;
  Temp2: word;  { IsdnUtilGetIsdnUtil8 result }

begin
  DigiArea := 'D-D ';
  Value2 := 0;
  Num := 0;
  case DigiArea9 of
    0: begin
    end;
    1: begin
    end;
    2, 14: begin
      Value2 := 1;
    end;
    3, 11: begin
    end;
    4, 12: begin
    end;
    13: begin
    end;
    21, 22: begin
    end;
    31: begin
    end;
    100: begin
      case DigiArea11 of
        0, 12: begin
          Value2 := 1;
        end;
        1: begin
        end;
        11: begin
        end;
        2, 13, 100: begin
          Num := 1;
        end;
        21, 22: begin
        end;
      else
      end;
      if Num<>0 then begin
        PWord(DigiArea3)^ := DigiArea12;
        PFields17(DigiArea3)^.f := 0;
        Temp2 := IsdnUtilGetIsdnUtil8(132, PByteArray203(DigiArea3)^, 2);
        if Temp2=0 then begin
          DigiArea11 := 21;
        end;
        exit;
      end;
    end;
  else
  end;
  if Value2<>0 then begin
    PWord(DigiArea3)^ := DigiArea10;
    PFields17(DigiArea3)^.f := 0;
    Temp2 := IsdnUtilGetIsdnUtil8(4, PByteArray203(DigiArea3)^, 3);
    if Temp2=0 then begin
      DigiArea9 := 21;
    end;
  end;
end;


{ Call PByte and ApDigi14UpdateApDigi1436. }
procedure ApDigi14UpdateApDigi1444(Arg5: longint);
var
  Value2: byte;

begin
  case PByte(DigiArea7)^ of
    2: begin
      ApDigi14UpdateApDigi1436(pointer(Arg5));
    end;
    0: begin
      while BuffStreGetBuffStre3(Value2, PFields4(Arg5)^.f) do begin
        if UppercaseError(char(Value2), PByte(DigiArea7)^) then begin
          if PFields46(DigiArea7)^.f<>0 then begin
            ApDigi14UpdateApDigi1442(PFields47(DigiArea7)^.f);
            PByte(DigiArea7)^ := 1;
            if not BuffStreGetBuffStre(PFields48(DigiArea7)^.f, PFields28(Arg5)^.f) then begin
              SetApDigi143(pointer(Arg5), 12921);
            end;
          end else if not BuffStreGetBuffStre(PFields49(DigiArea7)^.f, PFields28(Arg5)^.f) then begin
            SetApDigi143(pointer(Arg5), 12921);
          end;
          break;
        end;
        if PFields50(DigiArea7)^.f<>0 then begin
          if not GetBuffStre(Value2, PFields28(Arg5)^.f) then begin
          end;
        end;
      end;
    end;
    1: begin
      ApDigi14UpdateApDigi1443;
    end;
  end;
end;


{ Update PortResult. }
procedure ApDigi14UpdateApDigi1445(Arg5: longint);

begin
  PortResult := 0;
end;


{ Release the storage at DigiArea7. }
procedure ApDigi14UpdateApDigi1446(var Arg5);
var
  Num: word;

begin
  if DigiArea7<>nil then begin
    freemem(DigiArea7, 534);                                          { Return the work area to the heap. }
  end;
  for Num := 1 to 2 do begin
    if DigiArea3View[Num]<>nil then begin
      UpdateSmalHel3(DigiArea3View[Num], 2048);
    end;
  end;
  if DigiArea3<>nil then begin
    UpdateSmalHel3(DigiArea3, 203);
  end;
  if DigiArea6<>nil then begin
    UpdateSmalHel3(DigiArea6, 7696);
  end;
  UpdateBuffStre2(0, PFields4(pointer(Arg5))^.f);
  UpdateBuffStre2(0, PFields28(pointer(Arg5))^.f);
  if pointer(Arg5)<>nil then begin
    UpdateSmalHel3(pointer(Arg5), 166);
  end;
end;


{ Update Temp2, DigiArea7, PortResult and call PObjectView. }
procedure ApDigi14UpdateApDigi1447(var Arg3; Arg4: byte; Arg5: longint);
var
  Value2: byte;
  Num: byte;
  Temp: TByteArray1;  { temp }
  Temp2: boolean;  { GetSmalHel3 result }
  ArgView: TFields5 absolute Arg5;
  ArgView3: word absolute Arg5;

begin
  pointer(Arg3) := nil;
  Temp2 := GetSmalHel3(pointer(Arg3), 166);
  if Temp2 then begin
    PObjectView(@PFields28(pointer(Arg3))^.f)^.InitBuffStre(ArgView.f);
    Temp2 := PFields51(pointer(Arg3))^.f<>nil;
  end;
  if Temp2 then begin
    PObjectView(@PFields4(pointer(Arg3))^.f)^.InitBuffStre(ArgView3);
    Temp2 := PFields52(pointer(Arg3))^.f<>nil;
  end;
  if Temp2 then begin
    Temp2 := GetSmalHel3(DigiArea6, 7696);
  end;
  if Temp2 then begin
    Temp2 := GetSmalHel3(DigiArea3, 203);
  end;
  if Temp2 then begin
    for Num := 1 to 2 do begin
      Temp2 := GetSmalHel3(DigiArea3View[Num], 2048);
      if not Temp2 then begin
        break;
      end;
    end;
  end;
  if Temp2 then begin
    DigiArea7 := new(PObjectView2, InitCapiIsdn);
    Temp2 := DigiArea7<>nil;
  end;
  if not Temp2 then begin
    ApDigi14UpdateApDigi1446(pointer(Arg3));
    PortResult := 8;
  end else begin
    Value2 := 0;
    for Num := 9 to 36 do begin
      if TimeArea3View[Num]=nil then begin
        PFields53(pointer(Arg3))^.f := Num;
        TimeArea3View[Num] := pointer(Arg3);
        Value2 := 1;
        break;
      end;
    end;
    if Value2=0 then begin
      ApDigi14UpdateApDigi1446(pointer(Arg3));
      PortResult := 2900;
    end else begin
      with PView6(pointer(Arg3))^ do begin
        FieldValue8 := Arg4;
        FieldValue9 := 0;
        FieldValue10 := 0;
        FieldValue11 := 0;
        FieldValue12 := 0;
        FieldValue13 := DgroArea332;
        FieldValue14 := DgroArea333;
        FieldValue15 := 0;
        FieldValue16 := 0;
        FieldValue17 := 0;
        FieldValue18 := 0;
        FieldWord := EngArea48;
        FieldValue19 := 0;
        FieldValue20 := 0;
        FieldValue21 := 1;
        FieldValue22 := 0;
        FieldValue23 := 0;
        FieldCount3 := longint(@ApDigi14UpdateApDigi1449);
        FieldCount4 := longint(@ApPortUpdateApPort48);
        FieldCount5 := 0;
        FieldCount6 := longint(@ApPortGetApPort7);
        FieldValue24 := 0;
        FieldValue25 := 0;
        FieldCount7 := 0;
        FieldCount8 := 0;
        FieldCount9 := 0;
        FieldWord2 := 65535;
        FieldWord3 := 0;
        FieldCount10 := 0;
        FieldCount11 := 0;
        FieldCount12 := 0;
        FieldWord4 := 65535;
        FieldWord5 := 0;
        FieldValue26 := 0;
        FieldCount13 := 0;
        FieldCount14 := 0;
        FieldCount15 := 0;
        SetFlag(FieldWord, 4096);                                     { Set the selected bits. }
        SetFlag(FieldWord, 4);
        FieldValue27 := 0;
        ApDigi14UpdateApDigi1452(pointer(Arg3), FieldValue28, FieldValue29, FieldValue30, FieldValue31, 1);
      end;
    end;
  end;
end;


{ Call ApDigi14UpdateApDigi1447 and ApDigi14UpdateApDigi1449. }
procedure ApDigi14UpdateApDigi1448(Arg9: pointer; Arg10: byte; Arg11: word; Arg8: word; Arg12: word; Arg7: word; Arg3:
  word; Arg6:
    longint; Arg5: word);
var
  Num: TByteArray2;

begin
  if not IsdnUtilGetIsdnUtil4 then begin
    PortResult := 2970;
  end else begin
    PortResult := 0;
    ApDigi14UpdateApDigi1447(PPointer(Arg9)^, Arg10, Arg6);
    if PortResult<>0 then begin
      exit;
    end;
    if IsdnUtilGetIsdnUtil6<>0 then begin
      ApDigi14UpdateApDigi1449(PPointer(Arg9)^);
      PortResult := 2971;
    end else begin
      if ApDigi14GetApDigi1410(true)=0 then begin
      end;
      if ApDigi14GetApDigi1411=0 then begin
      end;
      PFields5(PPointer(Arg9)^)^.f := Arg5 or 4096;
    end;
  end;
end;


{ Update PortResult, TimeArea3View and call ApDigi14UpdateApDigi1446. }
procedure ApDigi14UpdateApDigi1449(var Arg5);
var
  Num: word;

begin
  PortResult := 0;
  if pointer(Arg5)=nil then begin
    exit;
  end;
  Num := IsdnUtilGetIsdnUtil7;
  Num := PFields53(pointer(Arg5))^.f;
  ApDigi14UpdateApDigi1446(pointer(Arg5));
  TimeArea3View[Num] := nil;
end;


{ Update PortResult. }
procedure ApDigi14UpdateApDigi1450(Arg3: word; Arg4: word; Arg6: word; Arg5: word);

begin
  PortResult := 18911;
end;


{ Update PortResult and call PFields54. }
procedure ApDigi14UpdateApDigi1451(Arg12: pointer; Arg3: pointer; Arg4: byte; Arg6: byte; Arg5: byte);

begin
  PortResult := 0;
  if Arg3<>nil then begin
    PFields54(Arg12)^.f := Arg3;
  end;
  PFields55(Arg12)^.f := Arg4;
  PFields56(Arg12)^.f := Arg6;
  PFields57(Arg12)^.f := Arg5;
end;


{ Update PortResult. }
procedure ApDigi14UpdateApDigi1452(Arg9: pointer; var Arg11; var Arg12; var Arg3; var Arg6; Arg5: byte);

begin
  PortResult := 0;
  if Arg5<>0 then begin
    longint(Arg11) := 64000;
    byte(Arg12) := 0;
    byte(Arg3) := 8;
    byte(Arg6) := 1;
  end else begin
    longint(Arg11) := PFields58(Arg9)^.f;
    byte(Arg12) := PFields55(Arg9)^.f;
    byte(Arg3) := PFields56(Arg9)^.f;
    byte(Arg6) := PFields57(Arg9)^.f;
  end;
end;


{ Call PFields59 and ApDigi14UpdateApDigi1443. }
procedure ApDigi14UpdateApDigi1453(Arg4: pointer; Arg6: byte; Arg5: byte);
var
  Value2: byte;

begin
  PortResult := 0;
  Value2 := PFields59(Arg4)^.f;
  if Arg6<>0 then begin
    PFields59(Arg4)^.f := PFields59(Arg4)^.f or 1;
  end else begin
    PFields59(Arg4)^.f := PFields59(Arg4)^.f and 254;
  end;
  if Arg5<>0 then begin
    PFields59(Arg4)^.f := PFields59(Arg4)^.f or 2;
  end else begin
    PFields59(Arg4)^.f := PFields59(Arg4)^.f and 253;
  end;
  if (Arg6=0) and (Value2 and 1>0) then begin
    ApDigi14UpdateApDigi1443;
  end;
end;


{ Update PortResult and call PBoolean. }
procedure ApDigi14UpdateApDigi1454(Arg7: pointer; Arg4: pointer; Arg5: pointer);

begin
  PortResult := 0;
  PBoolean(Arg4)^ := PFields59(Arg7)^.f and 1>0;
  PBoolean(Arg5)^ := PFields59(Arg7)^.f and 2>0;
end;


{ Update PortResult. }
function ApDigi14GetApDigi1413(Arg5: pointer): boolean;

begin
  PortResult := 0;
  ApDigi14GetApDigi1413 := PFields60(Arg5)^.f>0;
end;


{ Call PByte and SetApDigi143. }
procedure ApDigi14UpdateApDigi1455(Arg4: pointer; Arg5: pointer);

begin
  if PFields60(Arg4)^.f<2048 then begin
    while ApDigi14GetApDigi1412(Arg4) do begin
    end;
  end;
  if BuffStreGetBuffStre3(PByte(Arg5)^, PFields28(Arg4)^.f) then begin
    PortResult := 0;
  end else begin
    PByte(Arg5)^ := 255;
    SetApDigi143(Arg4, 12922);
  end;
end;


{ Update PortResult and call SetApDigi143. }
procedure ApDigi14UpdateApDigi1456(Arg6: longint; Arg5: byte);

begin
  if GetBuffStre(Arg5, PFields4(Arg6)^.f) then begin
    PortResult := 0;
  end else begin
    SetApDigi143(pointer(Arg6), 12921);
  end;
  if PByte(DigiArea7)^<>2 then begin
    ApDigi14UpdateApDigi1444(Arg6);
  end;
end;


{ Update PortResult. }
procedure ApDigi14UpdateApDigi1457(Arg12: pointer; var Arg3; Arg4: word; var Arg5);
var
  Num: word;
  Temp2: TByteArray2;  { temp2 }

begin
  Num := PFields61(Arg12)^.f-PFields(Arg12)^.f;
  word(Arg5) := BuffStreGetBuffStre2(byte(Arg3), Arg4, PFields61(Arg12)^.f);
  if word(Arg5)=Arg4 then begin
    PortResult := 0;
  end else begin
    PortResult := 12921;
  end;
  while ApDigi14GetApDigi1412(Arg12) do begin
  end;
end;


{ Return byte(ApDigi14GetApDigi1413(Arg5)). }
function ApDigi14GetApDigi1414(Arg5: pointer): byte;

begin
  if PByte(DigiArea7)^=2 then begin
    if (DigiArea5>0) and TimerExpired(DigiArea15View) then begin      { Test for timeout. }
      ApDigi14UpdateApDigi1443;
    end else if PFields60(Arg5)^.f<2048 then begin
      while ApDigi14GetApDigi1412(Arg5) do begin
      end;
      ApDigi14UpdateApDigi1436(Arg5);
    end;
  end else if ApDigi14GetApDigi1412(Arg5) then begin
  end;
  ApDigi14GetApDigi1414 := byte(ApDigi14GetApDigi1413(Arg5));
end;


{ Compute the result using ApDigi14GetApDigi1412. }
function ApDigi14GetApDigi1415(Arg5: pointer): boolean;

begin
  if ApDigi14GetApDigi1412(Arg5) then begin
  end;
  ApDigi14GetApDigi1415 := PFields60(Arg5)^.f<PFields62(Arg5)^.f;
end;


{ Call SetApDigi143. }
procedure ApDigi14UpdateApDigi1458(Arg5: longint);

begin
  SetApDigi143(pointer(Arg5), 18911);
end;


{ Call ApDigi14GetApDigi1412. }
procedure ApDigi14UpdateApDigi1459(Arg6: longint; Arg5: word);

begin
  if ApDigi14GetApDigi1412(pointer(Arg6)) then begin
  end;
end;


{ Leave state unchanged; this entry has an empty body. }
procedure ApDigi14UpdateApDigi1460(Arg4: word; Arg6: word; Arg5: word);

begin
end;


{ Leave state unchanged; this entry has an empty body. }
procedure ApDigi14UpdateApDigi1461(Arg3: word; Arg4: word; Arg6: word; Arg5: word);

begin
end;


{ Leave state unchanged; this entry has an empty body. }
procedure ApDigi14UpdateApDigi1462(Arg3: word; Arg4: word; Arg6: word; Arg5: word);

begin
end;


{ Call FieldData2. }
procedure SetApDigi143(Arg6: pointer; Arg5: word);

begin
  PortResult := Arg5;
  with PView7(Arg6)^ do begin
    if longint(@ApPortUpdateApPort48)<>FieldCount16 then begin
      FieldData2(FieldCount17, Arg5);
      if FieldValue32<>0 then begin
        PortResult := PortResult mod 10000;
      end;
    end;
  end;
end;


{ Call ApDigi14UpdateApDigi1445 and compute the return value. }
function GetApDigi142(Arg5: pointer): byte;

begin
  ApDigi14UpdateApDigi1445(longint(Arg5));
  GetApDigi142 := PFields63(Arg5)^.f;
end;


{ Call ApDigi14UpdateApDigi1445 and compute the return value. }
function GetApDigi143(Arg5: pointer): byte;

begin
  ApDigi14UpdateApDigi1445(longint(Arg5));
  GetApDigi143 := PFields35(Arg5)^.f;
end;


{ Call SetApDigi143. }
procedure ApDigi14UpdateApDigi1463(Arg7: longint; Arg3: word; Arg4: word; Arg6: word; Arg5: word);

begin
  SetApDigi143(pointer(Arg7), 18911);
end;


{ Set the result to 1 or 0. }
function GetApDigi144(Arg5: pointer): byte;
var
  Temp3: TByteArray5;  { temp3 }

begin
  if PFields64(Arg5)^.f=1 then begin
    GetApDigi144 := 1;
  end else begin
    GetApDigi144 := 0;
  end;
end;


{ Call SetApDigi143. }
procedure ApDigi14UpdateApDigi1464(Arg7: longint; Arg3: word; Arg4: word; Arg6: word; Arg5: word);

begin
  SetApDigi143(pointer(Arg7), 18911);
end;


{ Set the result to 1 or 0. }
function GetApDigi145(Arg5: pointer): byte;
var
  Temp3: TByteArray5;  { temp3 }

begin
  if PFields65(Arg5)^.f<>0 then begin
    GetApDigi145 := 1;
  end else begin
    GetApDigi145 := 0;
  end;
end;


{ Call SetApDigi143. }
procedure ApDigi14UpdateApDigi1465(Arg3: longint; Arg4: word; Arg6: word; Arg5: word);

begin
  SetApDigi143(pointer(Arg3), 18911);
end;


{ Call PWord and ApDigi14UpdateApDigi1436. }
procedure ApDigi14UpdateApDigi1466(Arg10: pointer; Arg8: pointer; Arg7: pointer; Arg4: pointer; Arg5: pointer);

begin
  PWord(Arg8)^ := PFields62(Arg10)^.f-PFields60(Arg10)^.f;
  PWord(Arg7)^ := PFields61(Arg10)^.f-PFields(Arg10)^.f;
  PWord(Arg4)^ := PFields60(Arg10)^.f;
  PWord(Arg5)^ := PFields(Arg10)^.f;
  ApDigi14UpdateApDigi1436(Arg10);
  if ApDigi14GetApDigi1412(Arg10) then begin
  end;
end;


{ Call UpdateBuffStre. }
procedure ApDigi14UpdateApDigi1467(Arg4: longint; Arg6: byte; Arg5: byte);

begin
  if Arg6<>0 then begin
    UpdateBuffStre(PFields28(Arg4)^.f);
  end;
  if Arg5<>0 then begin
    UpdateBuffStre(PFields4(Arg4)^.f);
  end;
end;


{ Update UartArea35, UartArea36, UartArea37. }
procedure SetApDigi145;

begin
  UartArea35 := longint(@ApDigi14UpdateApDigi1448);
  UartArea36 := longint(@ApDigi14UpdateApDigi1447);
  UartArea37 := longint(@ApDigi14UpdateApDigi1449);
  ComArea3 := longint(@ApDigi14UpdateApDigi1451);
  UartArea38 := longint(@ApDigi14UpdateApDigi1452);
  ExtPArea39 := longint(@ApDigi14UpdateApDigi1453);
  UartArea39 := longint(@ApDigi14UpdateApDigi1454);
  CompArea4 := longint(@ApDigi14UpdateApDigi1455);
  FaxCArea30 := longint(@ApDigi14UpdateApDigi1456);
  CompArea5 := longint(@ApDigi14GetApDigi1414);
  UartArea41 := longint(@ApDigi14GetApDigi1415);
  UartArea42 := longint(@ApDigi14UpdateApDigi1458);
  ComArea5 := longint(@ApDigi14UpdateApDigi1459);
  UartArea43 := longint(@ApDigi14UpdateApDigi1460);
  UartArea44 := longint(@ApDigi14UpdateApDigi1461);
  UartArea45 := longint(@ApDigi14UpdateApDigi1462);
  CompArea6 := longint(@SetApDigi143);
  UartArea46 := longint(@GetApDigi142);
  UartArea47 := longint(@GetApDigi143);
  UartArea48 := longint(@ApDigi14UpdateApDigi1463);
  UartArea49 := longint(@GetApDigi144);
  ComArea6 := longint(@ApDigi14UpdateApDigi1464);
  UartArea50 := longint(@GetApDigi145);
  UartArea51 := longint(@ApDigi14UpdateApDigi1465);
  ComArea7 := longint(@ApDigi14UpdateApDigi1466);
  ComArea8 := longint(@ApDigi14UpdateApDigi1467);
  UartArea52 := longint(@ApDigi14UpdateApDigi1450);
end;


{ Update UartArea53. }
procedure ApDigi14UpdateApDigi1468;

begin
  UartArea53 := longint(@ApDigi14UpdateApDigi1456);
end;

end.
