{ Scri Comp routines. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ScriComp;
interface
uses Imports;
function ScriCompGetScriComp(Arg: string): longint;
implementation

{ Write "Compiling" and other text. }
function ScriCompGetScriComp(Arg: string): longint;
var
  Temp: TByteArray128;  { temp }
  Temp2: TStr79;  { temp2 }
  Temp3: TByteArray128;  { temp3 }
  Num: word;
  Temp4: TByteArray258;  { temp4 }
  Value: byte;
  Value2: byte;
  Total: longint;  { total }
  Total2: longint;  { total2 }
  Num2: word;
  Temp5: TStr3;  { temp5 }
  Temp6: TByteArray36;  { temp6 }
  Temp7: TByteArray44;  { temp7 }
  Addr: pointer;  { addr }
  Addr2: pointer;  { addr2 }
  Addr3: pointer;  { addr3 }
  Addr4: pointer;  { addr4 }
  Addr5: pointer;  { addr5 }
  Addr6: pointer;  { addr6 }
  Temp8: TByteArray1;  { temp8 }
  Temp9: TStr30;  { temp9 }
  Total3: longint;  { total3 }
  Addr7: pointer;  { addr7 }
  Temp10: string;  { temp10 }
  Temp11: TByteArray256;  { temp11 }
  Num3: word;
  Num4: word;
  Num5: word;
  Temp12: TStr255;  { temp12 }
  Temp13: string;  { temp13 }
  Temp14: TByteArray1;  { temp14 }
  Temp15: TStr30;  { temp15 }
  Num6: word;
  Temp16: TByteArray2;  { temp16 }
  Total4: longint;  { total4 }
  Temp17: TByteArray4;  { temp17 }
  Total5: longint;  { total5 }
  Total6: longint;  { total6 }
  Value3: byte;
  Temp18: TByteArray1;  { temp18 }
  Num7: word;
  Temp19: TByteArray22;  { temp19 }
  Total7: longint;  { total7 }
  Total8: longint;  { total8 }
  Temp20: TByteArray22;  { temp20 }
  Temp21: text absolute Temp11;
  Value4: byte absolute Temp9;
  Temp22: TFields2 absolute Temp;
  Temp23: TFields absolute Temp10;
  Value5: byte absolute Temp10;
  Temp24: TItems absolute Temp6;
  Value6: byte absolute Temp13;
  Value7: byte absolute Num4;
  Temp25: TFields absolute Temp13;
  Temp26: TFields absolute Num4;
  Temp27: TFields3 absolute Temp13;
  Temp28: TFields4 absolute Temp13;
  Value8: byte absolute Num6;
  Temp29: string absolute Temp12;
  Temp30: TFields absolute Temp12;
  Value9: byte absolute Temp12;

  { Compute the result using LongStr. }
  function ScriCompReadError(Arg12: integer): string;

  begin
    if Arg12=0 then begin
      ScriCompReadError := 'No errors';
    end else if Arg12=(-1) then begin
      ScriCompReadError := 'Unknown Command';
    end else if Arg12=1 then begin
      ScriCompReadError := 'End of script';
    end else if Arg12=2 then begin
      ScriCompReadError := 'Missing quote (")';
    end else if Arg12=3 then begin
      ScriCompReadError := 'Invalid number of parameters';
    end else if Arg12=4 then begin
      ScriCompReadError := 'Unknown label';
    end else if Arg12=255 then begin
      ScriCompReadError := 'Read error';
    end else if Arg12=254 then begin
      ScriCompReadError := 'Error opening file';
    end else if Arg12=5 then begin
      ScriCompReadError := 'Endif without If';
    end else if Arg12=6 then begin
      ScriCompReadError := 'If without Endif';
    end else if Arg12=8 then begin
      ScriCompReadError := 'Value out of range';
    end else if Arg12=9 then begin
      ScriCompReadError := 'Too many script comments';
    end else if Arg12=10 then begin
      ScriCompReadError := 'Invalid syntax';
    end else begin
      ScriCompReadError := 'Unknown error '+LongStr(Arg12);
    end;
  end;


  { Set the result to 10 or 50. }
  function ScriCompCloseClose(Arg12: string): word;
  var
    ArgView: TFields absolute Arg12;

  begin
    if ArgView.f=58 then begin
      ScriCompCloseClose := 10;
    end else if Arg12='IF' then begin
      ScriCompCloseClose := 50;
    end else if Arg12='ELSE' then begin
      ScriCompCloseClose := 51;
    end else if Arg12='ENDIF' then begin
      ScriCompCloseClose := 52;
    end else if Arg12='SET' then begin
      ScriCompCloseClose := 53;
    end else if Arg12='GOTO' then begin
      ScriCompCloseClose := 54;
    end else if Arg12='GOSUB' then begin
      ScriCompCloseClose := 55;
    end else if Arg12='RETURN' then begin
      ScriCompCloseClose := 56;
    end else if Arg12='CALCPUSH' then begin
      ScriCompCloseClose := 20000;
    end else if Arg12='CALCPOP' then begin
      ScriCompCloseClose := 20001;
    end else if Arg12='CALCPOPTRASH' then begin
      ScriCompCloseClose := 20017;
    end else if Arg12='GOTOXY' then begin
      ScriCompCloseClose := 100;
    end else if Arg12='CLEARSCREEN' then begin
      ScriCompCloseClose := 101;
    end else if Arg12='SETATTR' then begin
      ScriCompCloseClose := 102;
    end else if Arg12='BOX' then begin
      ScriCompCloseClose := 103;
    end else if Arg12='PRINT' then begin
      ScriCompCloseClose := 104;
    end else if Arg12='PRINTLN' then begin
      ScriCompCloseClose := 105;
    end else if Arg12='SCROLL' then begin
      ScriCompCloseClose := 106;
    end else if Arg12='CHARBLOCK' then begin
      ScriCompCloseClose := 107;
    end else if Arg12='ATTRBLOCK' then begin
      ScriCompCloseClose := 108;
    end else if Arg12='FILLBLOCK' then begin
      ScriCompCloseClose := 109;
    end else if Arg12='WRITECHAR' then begin
      ScriCompCloseClose := 110;
    end else if Arg12='WRITEATTR' then begin
      ScriCompCloseClose := 111;
    end else if Arg12='WRITESTR' then begin
      ScriCompCloseClose := 112;
    end else if Arg12='WRITEASTR' then begin
      ScriCompCloseClose := 113;
    end else if Arg12='WRITECOLORSTR' then begin
      ScriCompCloseClose := 114;
    end else if Arg12='CURSOR' then begin
      ScriCompCloseClose := 115;
    end else if Arg12='SOUND' then begin
      ScriCompCloseClose := 116;
    end else if Arg12='NOSOUND' then begin
      ScriCompCloseClose := 117;
    end else if Arg12='WINDOW' then begin
      ScriCompCloseClose := 118;
    end else if Arg12='REMOVEWINDOW' then begin
      ScriCompCloseClose := 119;
    end else if Arg12='SETBARTXT' then begin
      ScriCompCloseClose := 120;
    end else if Arg12='MOUSE' then begin
      ScriCompCloseClose := 121;
    end else if Arg12='MOUSEWINDOW' then begin
      ScriCompCloseClose := 122;
    end else if Arg12='MOUSEGOTOXY' then begin
      ScriCompCloseClose := 123;
    end else if Arg12='WAITENTER' then begin
      ScriCompCloseClose := 201;
    end else if Arg12='INITARRAY' then begin
      ScriCompCloseClose := 300;
    end else if Arg12='PUTARRAY' then begin
      ScriCompCloseClose := 301;
    end else if Arg12='FREEARRAY' then begin
      ScriCompCloseClose := 302;
    end else if Arg12='VARFREE' then begin
      ScriCompCloseClose := 303;
    end else if Arg12='STACKPOP' then begin
      ScriCompCloseClose := 400;
    end else if Arg12='STACKPUSH' then begin
      ScriCompCloseClose := 401;
    end else if Arg12='STACKLOOK' then begin
      ScriCompCloseClose := 402;
    end else if Arg12='QUEUEPOP' then begin
      ScriCompCloseClose := 403;
    end else if Arg12='QUEUEPUSH' then begin
      ScriCompCloseClose := 404;
    end else if Arg12='QUEUELOOK' then begin
      ScriCompCloseClose := 405;
    end else if Arg12='SEND' then begin
      ScriCompCloseClose := 506;
    end else if Arg12='SENDRAW' then begin
      ScriCompCloseClose := 507;
    end else if Arg12='HANGUP' then begin
      ScriCompCloseClose := 508;
    end else if Arg12='INITDEVICE' then begin
      ScriCompCloseClose := 509;
    end else if Arg12='INITDIRECT' then begin
      ScriCompCloseClose := 510;
    end else if Arg12='CLOSECOM' then begin
      ScriCompCloseClose := 511;
    end else if Arg12='FLUSHINBUFFER' then begin
      ScriCompCloseClose := 512;
    end else if Arg12='CLRLASTINCOMING' then begin
      ScriCompCloseClose := 513;
    end else if Arg12='WAITFOR' then begin
      ScriCompCloseClose := 514;
    end else if Arg12='OPENTEXT' then begin
      ScriCompCloseClose := 600;
    end else if Arg12='WRITETEXT' then begin
      ScriCompCloseClose := 602;
    end else if Arg12='WRITELNTEXT' then begin
      ScriCompCloseClose := 603;
    end else if Arg12='SEEKTEXT' then begin
      ScriCompCloseClose := 604;
    end else if Arg12='CLOSETEXT' then begin
      ScriCompCloseClose := 601;
    end else if Arg12='OPEN' then begin
      ScriCompCloseClose := 605;
    end else if Arg12='WRITE' then begin
      ScriCompCloseClose := 606;
    end else if Arg12='CLOSE' then begin
      ScriCompCloseClose := 607;
    end else if Arg12='SEEK' then begin
      ScriCompCloseClose := 608;
    end else if Arg12='RENAME' then begin
      ScriCompCloseClose := 609;
    end else if Arg12='DELETEFILE' then begin
      ScriCompCloseClose := 610;
    end else if Arg12='EXEC' then begin
      ScriCompCloseClose := 700;
    end else if Arg12='WAIT' then begin
      ScriCompCloseClose := 800;
    end else if Arg12='RESETTIMER' then begin
      ScriCompCloseClose := 801;
    end else if Arg12='SETTIME' then begin
      ScriCompCloseClose := 803;
    end else if Arg12='SETDATE' then begin
      ScriCompCloseClose := 802;
    end else if Arg12='DOWNLOAD' then begin
      ScriCompCloseClose := 900;
    end else if Arg12='UPLOAD' then begin
      ScriCompCloseClose := 901;
    end else if Arg12='SETTERMINAL' then begin
      ScriCompCloseClose := 1000;
    end else if Arg12='WRITETERMINAL' then begin
      ScriCompCloseClose := 1001;
    end else if Arg12='MAINLOOP' then begin
      ScriCompCloseClose := 1200;
    end else if Arg12='DIAL' then begin
      ScriCompCloseClose := 1201;
    end else if Arg12='PUTMEM' then begin
      ScriCompCloseClose := 1300;
    end else if Arg12='PORTOUT' then begin
      ScriCompCloseClose := 1301;
    end else if Arg12='SENDFAX' then begin
      ScriCompCloseClose := 1400;
    end else if Arg12='RANDOMIZE' then begin
      ScriCompCloseClose := 1500;
    end else if Arg12='TERMINATE' then begin
      ScriCompCloseClose := 1501;
    end else if Arg12='EXITTERMINATE' then begin
      ScriCompCloseClose := 1502;
    end else if Arg12='COMMENT' then begin
      ScriCompCloseClose := 10000;
    end else begin
      ScriCompCloseClose := 65535;
    end;
  end;


  { Set the result to 1 or 0. }
  function GetScriComp(Arg12: word): word;

  begin
    if Arg12=10 then begin
      GetScriComp := 1;
    end else if Arg12=50 then begin
      GetScriComp := 1;
    end else if Arg12=52 then begin
      GetScriComp := 0;
    end else if Arg12=51 then begin
      GetScriComp := 0;
    end else if Arg12=53 then begin
      GetScriComp := 1;
    end else if Arg12=54 then begin
      GetScriComp := 1;
    end else if Arg12=55 then begin
      GetScriComp := 1;
    end else if Arg12=56 then begin
      GetScriComp := 0;
    end else if Arg12=20000 then begin
      GetScriComp := 1;
    end else if Arg12=20001 then begin
      GetScriComp := 1;
    end else if Arg12=20017 then begin
      GetScriComp := 0;
    end else if Arg12=100 then begin
      GetScriComp := 2;
    end else if Arg12=101 then begin
      GetScriComp := 0;
    end else if Arg12=102 then begin
      GetScriComp := 1;
    end else if Arg12=103 then begin
      GetScriComp := 6;
    end else if Arg12=104 then begin
      GetScriComp := 65281;
    end else if Arg12=105 then begin
      GetScriComp := 65281;
    end else if Arg12=106 then begin
      GetScriComp := 7;
    end else if Arg12=107 then begin
      GetScriComp := 5;
    end else if Arg12=108 then begin
      GetScriComp := 5;
    end else if Arg12=109 then begin
      GetScriComp := 6;
    end else if Arg12=110 then begin
      GetScriComp := 3;
    end else if Arg12=111 then begin
      GetScriComp := 3;
    end else if Arg12=111 then begin
      GetScriComp := 3;
    end else if Arg12=112 then begin
      GetScriComp := 65533;
    end else if Arg12=113 then begin
      GetScriComp := 65532;
    end else if Arg12=114 then begin
      GetScriComp := 65533;
    end else if Arg12=115 then begin
      GetScriComp := 1;
    end else if Arg12=116 then begin
      GetScriComp := 1;
    end else if Arg12=117 then begin
      GetScriComp := 0;
    end else if Arg12=118 then begin
      GetScriComp := 10;
    end else if Arg12=119 then begin
      GetScriComp := 0;
    end else if Arg12=120 then begin
      GetScriComp := 2;
    end else if Arg12=121 then begin
      GetScriComp := 1;
    end else if Arg12=122 then begin
      GetScriComp := 4;
    end else if Arg12=123 then begin
      GetScriComp := 2;
    end else if Arg12=201 then begin
      GetScriComp := 0;
    end else if Arg12=300 then begin
      GetScriComp := 3;
    end else if Arg12=301 then begin
      GetScriComp := 3;
    end else if Arg12=302 then begin
      GetScriComp := 1;
    end else if Arg12=303 then begin
      GetScriComp := 1;
    end else if Arg12=400 then begin
      GetScriComp := 1;
    end else if Arg12=401 then begin
      GetScriComp := 1;
    end else if Arg12=402 then begin
      GetScriComp := 1;
    end else if Arg12=403 then begin
      GetScriComp := 1;
    end else if Arg12=404 then begin
      GetScriComp := 1;
    end else if Arg12=405 then begin
      GetScriComp := 1;
    end else if Arg12=506 then begin
      GetScriComp := 65281;
    end else if Arg12=507 then begin
      GetScriComp := 65281;
    end else if Arg12=508 then begin
      GetScriComp := 0;
    end else if Arg12=509 then begin
      GetScriComp := 3;
    end else if Arg12=510 then begin
      GetScriComp := 9;
    end else if Arg12=511 then begin
      GetScriComp := 0;
    end else if Arg12=512 then begin
      GetScriComp := 0;
    end else if Arg12=513 then begin
      GetScriComp := 0;
    end else if Arg12=514 then begin
      GetScriComp := 2;
    end else if Arg12=600 then begin
      GetScriComp := 3;
    end else if Arg12=602 then begin
      GetScriComp := 65535;
    end else if Arg12=603 then begin
      GetScriComp := 65535;
    end else if Arg12=604 then begin
      GetScriComp := 2;
    end else if Arg12=601 then begin
      GetScriComp := 1;
    end else if Arg12=605 then begin
      GetScriComp := 4;
    end else if Arg12=606 then begin
      GetScriComp := 2;
    end else if Arg12=607 then begin
      GetScriComp := 1;
    end else if Arg12=608 then begin
      GetScriComp := 2;
    end else if Arg12=609 then begin
      GetScriComp := 2;
    end else if Arg12=610 then begin
      GetScriComp := 1;
    end else if Arg12=700 then begin
      GetScriComp := 65535;
    end else if Arg12=800 then begin
      GetScriComp := 1;
    end else if Arg12=801 then begin
      GetScriComp := 2;
    end else if Arg12=803 then begin
      GetScriComp := 4;
    end else if Arg12=802 then begin
      GetScriComp := 3;
    end else if Arg12=900 then begin
      GetScriComp := 65535;
    end else if Arg12=901 then begin
      GetScriComp := 65535;
    end else if Arg12=1000 then begin
      GetScriComp := 1;
    end else if Arg12=1001 then begin
      GetScriComp := 65281;
    end else if Arg12=1200 then begin
      GetScriComp := 1;
    end else if Arg12=1201 then begin
      GetScriComp := 65535;
    end else if Arg12=1300 then begin
      GetScriComp := 3;
    end else if Arg12=1301 then begin
      GetScriComp := 2;
    end else if Arg12=1400 then begin
      GetScriComp := 65534;
    end else if Arg12=1500 then begin
      GetScriComp := 0;
    end else if Arg12=1501 then begin
      GetScriComp := 0;
    end else if Arg12=1502 then begin
      GetScriComp := 65281;
    end else if Arg12=10000 then begin
      GetScriComp := 1;
    end;
  end;


  { Write "Include". }
  function ScriCompSetReset(var Arg13: openstring): byte;
  var
    Value10: byte;
    Temp31: TByteArray1;  { temp31 }
    Value11: byte;
    Value12: byte;
    Temp32: TByteArray1;  { temp32 }
    Num8: word;
    Temp33: string;  { GetScriStac result }
    Value13: byte;
    Value14: byte absolute Temp33;
    Temp34: TFields absolute Temp33;
    Value15: byte absolute Num8;

  begin
    Num8 := 0;
    if ScriStacGetScriStac(PByte(Addr7)^)<>#0#0#0#0#0'###STACKEMPTY###' then begin
      Arg13 := GetScriStac(PByte(Addr7)^);
    end else if Value3=0 then begin
      byte(Arg13[0]) := 0;
      while not eof(Temp21) and (byte(Arg13[0])=0) do begin           { Check for the end of the file. }
        inc(Total3, 1);
        readln(Temp21, Arg13);
        if ioresult<>0 then begin
          ScriCompSetReset := 255;
          exit;
        end;
        {$I+}if eof(Temp21) and (ScriStacGetScriStac(PByte(Addr)^)<>#0#0#0#0#0'###STACKEMPTY###') then begin{$I-}
          {$I+}close(Temp21); {$I-}
          Temp33 := GetScriStac(PByte(Addr)^);
          Temp2 := WordAt(Temp33, 1);
          assign(Temp21, Temp2);                                      { Associate the file with its DOS name. }
          reset(Temp21);
          if ioresult<>0 then begin
            ScriCompSetReset := 254;
            exit;
          end;
          CostCompGetCostComp5(Temp11, LeadingNumber(WordAt(Temp33, 3)));
          Total3 := LeadingNumber(WordAt(Temp33, 2));
        end;
        Value10 := 1;
        Value11 := 0;
        while (Value10<=byte(Arg13[0])) and ((Arg13[Value10]<>'%') or (Value11<>0)) do begin
          if Arg13[Value10]='"' then begin
            Value11 := (Value11+1) mod 2;
          end;
          inc(Value10);
        end;
        if Arg13[Value10]='%' then begin
          delete(Arg13, Value10, 255);                                { Remove characters from the string. }
        end;
        Arg13 := StrUtilGetStrUtil47(StrUtilGetStrUtil46(Arg13, [9, 32]), [9, 32]);
        Value12 := pos(' ', Arg13);
        Value10 := 1;
        Value11 := 0;
        while Value10<=byte(Arg13[0]) do begin
          if Arg13[Value10]='"' then begin
            Value11 := (Value11+1) mod 2;
          end;
          if Value11=0 then begin
            Arg13[Value10] := UpdateApmiApmo2(ord(Arg13[Value10]));
          end;
          if (Arg13[Value10] in [#9, #32]) and ((Value11=0) and (Value10<>Value12)) then begin
            while Arg13[Value10] in [#9, #32] do begin
              delete(Arg13, Value10, 1);                              { Remove characters from the string. }
            end;
            dec(Value10);
          end;
          if (Value11=0) and (Arg13[Value10]=',') then begin
            Arg13[Value10] := chr(32);
          end;
          inc(Value10);
        end;
      end;
      if Value11=1 then begin
        Num8 := 2;
      end;
      Value10 := 1;
      while (Value10<byte(Arg13[0])) and (Arg13[Value10] in ['0'..'9', 'A'..'Z', '_']) do begin
        inc(Value10);
      end;
      Temp33 := WordAt(Arg13, 1);
      if (Temp33='REM') or (Value14<>0) and (Temp34.f=59) then begin
        byte(Arg13[0]) := 0;
        Value14 := 0;
      end;
      if pos('(', Temp33)>0 then begin                                { Locate the text in the string. }
        Value10 := pos('(', Arg13);
        if Arg13[Value10+1]=')' then begin
          insert('0', Arg13, Value10+1);
        end;
        Arg13 := 'SET CNUFYTPME='+Arg13;
      end;
      if Temp33='INCLUDE' then begin
        UpdateScriStac(Temp2+' '+LongStr(Total3)+' '+LongStr(CostCompGetCostComp7(Temp11)), PByte(Addr)^);
        {$I+}close(Temp21); {$I-}
        Total3 := 1;
        {$I+}writeln(StdOutput, 'Include '+ScriInteGetScriInte(Arg13, 2)); {$I-}
        assign(Temp21, ScriInteGetScriInte(Arg13, 2));                { Associate the file with its DOS name. }
        reset(Temp21);
        if ioresult<>0 then begin
          assign(Temp21, ScriArea6+ScriInteGetScriInte(Arg13, 2));
          reset(Temp21);
          if ioresult<>0 then begin
            ScriCompSetReset := 254;
            exit;
          end;
        end;
        byte(Arg13[0]) := 0;
        Value14 := 0;
      end;
      if Temp33='FUNCTION' then begin
        Temp33 := GetScriInte(Arg13);
        if Value14=0 then begin
          Value13 := 0;
        end else begin
          Value13 := length(TrimChars(Temp33, [0..31, 33..255]))+1;
        end;
        { Locate the text in the string. }
        Temp9 := copy(Arg13, 10, pos('(', Arg13)-10)+'{'+LongStr(word(Value13))+'}';
        Arg13 := ':$FUNC_'+Temp9;
        if Value13>0 then begin
          UpdateScriStac(Temp33, PByte(Addr2)^);
          Value3 := Value13+100;
        end;
        UpdateScriStac(Arg13, PByte(Addr7)^);
        Arg13 := 'GOTO $FUNCEND_'+Temp9;
        UpdateScriStac(':$FUNCEND_'+Temp9, PByte(Addr3)^);
      end else if Temp33='ENDFUNC' then begin
        if length(ScriInteGetScriInte(Arg13, 2))=0 then begin
          Arg13 := Arg13+' 0';
        end;
        Arg13 := 'CALCPUSH '+ScriInteGetScriInte(Arg13, 2);
        UpdateScriStac(GetScriStac(PByte(Addr3)^), PByte(Addr7)^);
        UpdateScriStac('RETURN', PByte(Addr7)^);
        Value4 := 0;
      end else if Temp33='REPEAT' then begin
        inc(Total6, 1);
        Arg13 := ':$REPEAT'+LongStr(Total6);
        UpdateScriStac(copy(Arg13, 2, 255), PByte(Addr3)^);
      end else if Temp33='UNTIL' then begin
        Arg13 := 'IF 0=('+TrimLeft(SkipWord(Arg13, 1))+')';
        Value3 := 1;
      end else if Temp33='FOR' then begin
        inc(Total6, 1);
        UpdateScriStac('$FOR'+LongStr(Total6), PByte(Addr3)^);
        Arg13 := copy(Arg13, pos(' ', Arg13)+1, 255);                 { Locate the text in the string. }
        UpdateScriStac(Arg13, PByte(Addr2)^);
        Arg13 := 'SET '+ScriInteGetScriInte(Arg13, 1)+'='+ScriInteGetScriInte(Arg13, 2);
        UpdateScriStac(':'+ScriStacGetScriStac(PByte(Addr3)^), PByte(Addr7)^);
      end else if Temp33='NEXT' then begin
        Temp33 := ScriStacGetScriStac(PByte(Addr2)^);
        Arg13 := 'SET '+ScriInteGetScriInte(Temp33, 1)+'='+ScriInteGetScriInte(Temp33, 1)+'+'+ScriInteGetScriInte(Temp33,
  4);
        Value3 := 11;
      end else if Temp33='WHILE' then begin
        UpdateScriStac(copy(Arg13, pos(' ', Arg13)+1, 255), PByte(Addr2)^);
        inc(Total6, 1);
        Arg13 := ':$WHILE'+LongStr(Total6);
        UpdateScriStac(copy(Arg13, 2, 255), PByte(Addr3)^);
        Value3 := 20;
      end else if Temp33='ENDWHILE' then begin
        Temp33 := GetScriStac(PByte(Addr3)^);
        Arg13 := 'GOTO '+GetScriStac(PByte(Addr3)^);
        UpdateScriStac(Temp33, PByte(Addr3)^);
        Value3 := 22;
      end;
    end else if Value3>=200 then begin
      if Value3>201 then begin
        Arg13 := 'CALCPUSH '+GetScriStac(PByte(Addr2)^);
      end else if Value3=201 then begin
        Arg13 := 'GOSUB '+GetScriStac(PByte(Addr2)^);
      end else if Value3=200 then begin
        Arg13 := 'CALCPOPTRASH';
        Value3 := 1;
      end;
      dec(Value3);
    end else if Value3>=100 then begin
      Arg13 := 'CALCPOP '+ScriInteGetScriInte(ScriStacGetScriStac(PByte(Addr2)^), Value3-100);
      dec(Value3);
      if Value3=100 then begin
        GetScriStac(PByte(Addr2)^);
        Value3 := 0;
      end;
    end else begin
      case Value3 of
        1: begin
          Arg13 := 'GOTO '+GetScriStac(PByte(Addr3)^);
          Value3 := 2;
        end;
        2: begin
          Arg13 := 'ENDIF';
          Value3 := 0;
        end;
        11: begin
          Temp33 := GetScriStac(PByte(Addr2)^);
          if ScriInteGetScriInte(Temp33, 5)='DOWN' then begin
            Arg13 := '<';
          end else begin
            Arg13 := '>';
          end;
          Arg13 := 'IF 0=('+ScriInteGetScriInte(Temp33, 1)+Arg13+ScriInteGetScriInte(Temp33, 3)+')';
          Value3 := 1;
        end;
        20: begin
          Arg13 := 'IF 0=('+ScriInteGetScriInte(ScriStacGetScriStac(PByte(Addr2)^), 1)+')';
          Value3 := 21;
        end;
        21: begin
          inc(Total6, 1);
          Temp33 := '$WHILE'+LongStr(Total6);
          UpdateScriStac(Temp33, PByte(Addr3)^);
          Arg13 := 'GOTO '+Temp33;
          Value3 := 2;
        end;
        22: begin
          Arg13 := ':'+GetScriStac(PByte(Addr3)^);
          Value3 := 0;
        end;
      end;
    end;
    {$I+}if eof(Temp21) and ((Num8=0) and (byte(Arg13[0])=0)) then begin{$I-}
      Num8 := 1;
    end;
    ScriCompSetReset := Value15;
  end;


  { Write "Compiling" and other text. }
  function ScriCompWriteClose(Arg12: string): boolean;
  var
    Temp35: TStr79;  { ApmiApmoGetApmiApmo4 result }
    Temp36: TByteArray128;  { temp36 }
    Temp37: TByteArray18;  { temp37 }
    Total9: longint;  { total9 }
    Total10: longint;  { total10 }
    Temp38: TByteArray22;  { argument to FindFirst }
    Temp39: TFields2 absolute Temp36;  { file used by ScriCompWriteClose }

  begin
    ScriCompWriteClose := true;
    Temp35 := ApmiApmoGetApmiApmo4(Arg12, 'TSC');
    FindFirst(Temp35, 32, Temp38);                                    { Start the directory search. }
    if DosStatus=0 then begin
      FindFirst(Arg12, 32, Temp38);
      if DosStatus<>0 then begin
        ScriCompWriteClose := false;
      end else begin
        assign(Temp39, Temp35);
        reset(Temp39, 1);
        if ioresult=0 then begin
          blockread(Temp39, Temp7, 484, Num6);
          NodeArea8 := ioresult;                                      { Check the file operation. }
          close(Temp39);
          NodeArea8 := ioresult;
          if (Num6<>484) or (NodeArea8<>0) then begin
            exit;
          end;
          if (Total10<>Total) or (Total9<>Total2) then begin
            exit;
          end;
          ScriCompWriteClose := false;
        end;
      end;
    end;
  end;


begin
  ScriCompGetScriComp := 0;
  Temp2 := ApmiApmoGetApmiApmo4(Arg, 'TSL');
  if ScriCompWriteClose(Temp2) then begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-36, 2, char(CentreCol+36), char(15), ProtArea10, NodeArea11, 3, 0, ScrArea17,
  ' Compiling script ');
    UpdateOpCrt9(CentreCol-34, 3, CentreCol+34, 11);
    assign(Temp21, Temp2);
    {$I+}writeln(StdOutput, 'Compiling '+Temp2); {$I-}
    Total3 := 0;
    reset(Temp21);
    if ioresult<>0 then begin
      ScriCompGetScriComp := 254;
      {$I+}writeln(StdOutput, 'Could not open script ?'); {$I-}
      ScanMenuFmt(200);
      if UpdateOpCrt then begin
        LastKey := ScreSaveGetScreSave;                               { Check the keyboard input. }
      end;
      LastKey := 0;
    end else begin
      Addr7 := new(PObjectView, InitScriStac);
      Addr5 := new(PObjectView2, InitFormScri);
      Addr4 := new(PObjectView, InitScriStac);
      Addr3 := new(PObjectView, InitScriStac);
      Addr2 := new(PObjectView, InitScriStac);
      Addr6 := new(PObjectView3, InitScriLabe);
      Addr := new(PObjectView, InitScriStac);
      Total5 := 0;
      Total6 := 0;
      Value3 := 0;
      Value4 := 0;
      fillchar(Temp7, 484, 0);                                        { Initialise the work area. }
      FindFirst(Temp2, 32, Temp20);
      Total2 := Total7;
      Total := Total8;
      Num2 := 257;
      assign(Temp22, ApmiApmoGetApmiApmo4(Arg, 'TSC'));
      rewrite(Temp22, 1);
      Temp10 := 'Terminate script file'#13#10#7#26;
      move(char(mem[sseg: ofs(Temp23.f)]), Temp7, Value5);
      Temp5 := 'BBC';
      {$I+}blockwrite(Temp22, Temp7, 484); {$I-}
      repeat
        Num3 := ScriCompSetReset(Temp10);
        if ((Num3=0) or (Num3=1)) and (Value5<>0) then begin
          Num4 := ScriCompCloseClose(WordAt(Temp10, 1));
          if Num4=10 then begin
            insert(' ', Temp10, 2);                                   { Insert the text at the requested position. }
            Temp10 := UpdateApmiApmo4(Temp10);
          end else if Num4<>54 then begin
            if Num4=55 then begin
            end;
          end;
          Temp10 := TrimLeft(SkipWord(Temp10, 1));
          Num5 := GetScriComp(Num4);
          if Num4=65535 then begin
            {$I+}writeln(StdOutput, 'Unknown command in line ', Total3); {$I-}
            Num3 := 65535;
          end else if Num4=10000 then begin
            if Value2<5 then begin
              inc(Value2);
              { Extract the required part of the string. }
              Temp24[Value2] := copy(ScriInteGetScriInte4(Temp10), 1, 50);
            end else begin
              Num3 := 9;
            end;
          end else begin
            if (Num4<>10) and ((Num4<>52) and (Num4<>51)) then begin
              Value6 := Value7;
              Temp25.f := Temp26.f;
              {$I+}blockwrite(Temp22, Value6, 2); {$I-}
            end;
            if not ScriInteGetScriInte2(Temp10, Num5, 32) then begin
              Num3 := 3;
            end else if Num5=0 then begin
              if Num4=52 then begin
                Temp13 := GetScriStac(PByte(Addr4)^);
                if Temp13=#0#0#0#0#0'###STACKEMPTY###' then begin
                  Num3 := 5;
                end else begin
                  {$I+}UpdateScriLabe(Temp13, filepos(Temp22), PByte(Addr6)^); {$I-}
                end;
              end else if Num4=51 then begin
                inc(Total5, 1);
                Temp15 := 'ÿ'#0#0'ÿ'+LongStr(Total5);
                Num4 := 54;
                {$I+}blockwrite(Temp22, Num4, 2); {$I-}
                Value6 := 4;
                {$I+}blockwrite(Temp22, Value6, 1); {$I-}
                { Read the current record number. }
                {$I+}Total4 := ClearScriLabe(Temp15, Total3, filepos(Temp22), PByte(Addr6)^); {$I-}
                {$I+}blockwrite(Temp22, Total4, 4); {$I-}
                Value6 := 0;
                Temp25.f := 0;
                {$I+}blockwrite(Temp22, Value6, 2); {$I-}
                Temp13 := GetScriStac(PByte(Addr4)^);
                if Temp13=#0#0#0#0#0'###STACKEMPTY###' then begin
                  Num3 := 7;
                end else begin
                  {$I+}UpdateScriLabe(Temp13, filepos(Temp22), PByte(Addr6)^); {$I-}
                end;
                UpdateScriStac(Temp15, PByte(Addr4)^);
              end else begin
                Value6 := 0;
                {$I+}blockwrite(Temp22, Value6, 1); {$I-}
              end;
            end else if Num5<>0 then begin
              if Num4=10 then begin
                {$I+}UpdateScriLabe(ScriInteGetScriInte(Temp10, 1), filepos(Temp22), PByte(Addr6)^); {$I-}
              end else if (Num4=54) or (Num4=55) then begin
                Value6 := 4;
                {$I+}blockwrite(Temp22, Value6, 1); {$I-}
                { Read the current record number. }
                {$I+}Total4 := ClearScriLabe(ScriInteGetScriInte(Temp10, 1), Total3, filepos(Temp22), PByte(Addr6)^);
  {$I-}
                {$I+}blockwrite(Temp22, Total4, 4); {$I-}
                Value6 := 0;
                Temp25.f := 0;
                {$I+}blockwrite(Temp22, Value6, 2); {$I-}
              end else begin
                if Num4=53 then begin
                  Num6 := pos('=', Temp10);
                  delete(Temp10, Num6, 1);
                  insert(':=', Temp10, Num6);
                end else if (Num4=400) or ((Num4=402) or ((Num4=403) or (Num4=405))) then begin
                  Temp10 := Temp10+':=';
                end;
                if Num4=20001 then begin
                  Value6 := 4;
                  Temp25.f := 5;
                  Num7 := FormScriGetFormScri3(Temp10, PByte(Addr5)^);
                  move(Num7, Temp27.f, 2);                            { Copy the data to the destination. }
                  Temp28.f := 0;
                  {$I+}blockwrite(Temp22, Temp25.f, Value6); {$I-}
                end else begin
                  Num6 := 1;
                  repeat
                    Temp13 := ScriInteGetScriInte(Temp10, Value8);
                    if ((Num3=0) or (Num3=1)) and (Value6<>0) then begin
                      if FormScriWriteError2(Temp13, Temp29, Addr6, PByte(Addr5)^)=0 then begin
                        {$I+}blockwrite(Temp22, Temp30.f, Value9); {$I-}
                      end;
                      Num3 := PFields5(Addr5)^.f;
                    end;
                    inc(Num6);
                  until Value6=0;
                end;
                if Num4=50 then begin
                  inc(Total5, 1);
                  Temp15 := '$IF'+LongStr(Total5);
                  UpdateScriStac(Temp15, PByte(Addr4)^);
                  Value6 := 0;
                  {$I+}blockwrite(Temp22, Value6, 1); {$I-}
                  Num4 := 54;
                  {$I+}blockwrite(Temp22, Num4, 2); {$I-}
                  Value6 := 4;
                  {$I+}blockwrite(Temp22, Value6, 1); {$I-}
                  { Read the current record number. }
                  {$I+}Total4 := ClearScriLabe(Temp15, Total3, filepos(Temp22), PByte(Addr6)^); {$I-}
                  {$I+}blockwrite(Temp22, Total4, 4); {$I-}
                  Value6 := 0;
                  Temp25.f := 0;
                  {$I+}blockwrite(Temp22, Value6, 2); {$I-}
                end else begin
                  Value6 := 0;
                  {$I+}blockwrite(Temp22, Value6, 1); {$I-}
                end;
              end;
            end;
          end;
        end;
      until Num3<>0;
      Temp13 := GetScriStac(PByte(Addr4)^);
      if Temp13<>#0#0#0#0#0'###STACKEMPTY###' then begin
        Num3 := 6;
      end;
      if Num3=1 then begin
        Num3 := ScriLabeWriteLine(Temp, PByte(Addr6)^);
      end;
      Num := FormScriGetFormScri2(PByte(Addr5)^);
      seek(Temp22, 0);                                                { Position the file before the next transfer. }
      blockwrite(Temp22, Temp7, 484);
      close(Temp22);
      if ioresult=0 then begin
      end;
      close(Temp21);
      if ioresult=0 then begin
      end;
      {$I+}writeln(StdOutput, ScriCompReadError(Num3)); {$I-}
      if (Num3<>1) and (Num3<>4) then begin
        if Num3<>254 then begin
          erase(Temp22);                                              { Remove the file from disk. }
          if ioresult=0 then begin
          end;
          {$I+}writeln(StdOutput, 'Error in line ', Total3); {$I-}
          ScanMenuFmt(1000);
          WinPickUpdateWinPick20;
        end;
        ScriCompGetScriComp := 1;
      end;
      UpdateScriStac2(1, PByte(Addr)^);
      UpdateScriLabe2(1, PByte(Addr6)^);
      UpdateScriStac2(1, PByte(Addr2)^);
      UpdateScriStac2(1, PByte(Addr3)^);
      UpdateScriStac2(1, PByte(Addr4)^);
      UpdateFormScri2(1, PByte(Addr5)^);
      UpdateScriStac2(1, PByte(Addr7)^);
    end;
    CloseWindow;
  end;
end;

end.
