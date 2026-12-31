{ Scri Comp routines. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ScriComp;
interface
uses Imports;
function ScriCompGetScriComp(Arg: string): longint;
implementation

function ScriCompGetScriComp(Arg: string): longint;
var
  Temp: TByteArray128;
  Temp2: TStr79;
  Temp3: TByteArray128;
  Num: word;
  Temp4: TByteArray258;
  Value: byte;
  Value2: byte;
  Total: longint;
  Total2: longint;
  Temp5: TByteArray2;
  Temp6: TStr3;
  Temp7: TByteArray36;
  Temp8: TByteArray44;
  Addr: pointer;
  Addr2: pointer;
  Addr3: pointer;
  Addr4: pointer;
  Addr5: pointer;
  Addr6: pointer;
  Temp9: TByteArray1;
  Temp10: TStr30;
  Total3: longint;
  Addr7: pointer;
  Temp11: string;
  Temp12: TByteArray256;
  Num2: word;
  Num3: word;
  Num4: word;
  Temp13: TStr255;
  Temp14: string;
  Temp15: TByteArray1;
  Temp16: TStr30;
  Num5: word;
  Temp17: TByteArray2;
  Total4: longint;
  Temp18: TByteArray4;
  Total5: longint;
  Total6: longint;
  Value3: byte;
  Temp19: TByteArray1;
  Num6: word;
  Temp20: TByteArray22;
  Total7: longint;
  Total8: longint;
  Temp21: TByteArray22;
  Temp22: text absolute Temp12;
  Value4: byte absolute Temp10;
  Temp23: TFields2 absolute Temp;
  Temp24: TFields absolute Temp11;
  Value5: byte absolute Temp11;
  Temp25: TItems absolute Temp7;
  Value6: byte absolute Temp14;
  Value7: byte absolute Num3;
  Temp26: TFields absolute Temp14;
  Temp27: TFields absolute Num3;
  Temp28: TFields3 absolute Temp14;
  Temp29: TFields4 absolute Temp14;
  Value8: byte absolute Num5;
  Temp30: string absolute Temp13;
  Temp31: TFields absolute Temp13;
  Value9: byte absolute Temp13;

  function ScriCompReadError(Arg9: integer): string;

  begin
    if Arg9=0 then begin
      ScriCompReadError := 'No errors';
    end else if Arg9=(-1) then begin
      ScriCompReadError := 'Unknown Command';
    end else if Arg9=1 then begin
      ScriCompReadError := 'End of script';
    end else if Arg9=2 then begin
      ScriCompReadError := 'Missing quote (")';
    end else if Arg9=3 then begin
      ScriCompReadError := 'Invalid number of parameters';
    end else if Arg9=4 then begin
      ScriCompReadError := 'Unknown label';
    end else if Arg9=255 then begin
      ScriCompReadError := 'Read error';
    end else if Arg9=254 then begin
      ScriCompReadError := 'Error opening file';
    end else if Arg9=5 then begin
      ScriCompReadError := 'Endif without If';
    end else if Arg9=6 then begin
      ScriCompReadError := 'If without Endif';
    end else if Arg9=8 then begin
      ScriCompReadError := 'Value out of range';
    end else if Arg9=9 then begin
      ScriCompReadError := 'Too many script comments';
    end else if Arg9=10 then begin
      ScriCompReadError := 'Invalid syntax';
    end else begin
      ScriCompReadError := 'Unknown error '+LongStr(Arg9);
    end;
  end;


  function ScriCompCloseClose(Arg9: string): word;
  var
    ArgView: TFields absolute Arg9;

  begin
    if ArgView.f=58 then begin
      ScriCompCloseClose := 10;
    end else if Arg9='IF' then begin
      ScriCompCloseClose := 50;
    end else if Arg9='ELSE' then begin
      ScriCompCloseClose := 51;
    end else if Arg9='ENDIF' then begin
      ScriCompCloseClose := 52;
    end else if Arg9='SET' then begin
      ScriCompCloseClose := 53;
    end else if Arg9='GOTO' then begin
      ScriCompCloseClose := 54;
    end else if Arg9='GOSUB' then begin
      ScriCompCloseClose := 55;
    end else if Arg9='RETURN' then begin
      ScriCompCloseClose := 56;
    end else if Arg9='CALCPUSH' then begin
      ScriCompCloseClose := 20000;
    end else if Arg9='CALCPOP' then begin
      ScriCompCloseClose := 20001;
    end else if Arg9='CALCPOPTRASH' then begin
      ScriCompCloseClose := 20017;
    end else if Arg9='GOTOXY' then begin
      ScriCompCloseClose := 100;
    end else if Arg9='CLEARSCREEN' then begin
      ScriCompCloseClose := 101;
    end else if Arg9='SETATTR' then begin
      ScriCompCloseClose := 102;
    end else if Arg9='BOX' then begin
      ScriCompCloseClose := 103;
    end else if Arg9='PRINT' then begin
      ScriCompCloseClose := 104;
    end else if Arg9='PRINTLN' then begin
      ScriCompCloseClose := 105;
    end else if Arg9='SCROLL' then begin
      ScriCompCloseClose := 106;
    end else if Arg9='CHARBLOCK' then begin
      ScriCompCloseClose := 107;
    end else if Arg9='ATTRBLOCK' then begin
      ScriCompCloseClose := 108;
    end else if Arg9='FILLBLOCK' then begin
      ScriCompCloseClose := 109;
    end else if Arg9='WRITECHAR' then begin
      ScriCompCloseClose := 110;
    end else if Arg9='WRITEATTR' then begin
      ScriCompCloseClose := 111;
    end else if Arg9='WRITESTR' then begin
      ScriCompCloseClose := 112;
    end else if Arg9='WRITEASTR' then begin
      ScriCompCloseClose := 113;
    end else if Arg9='WRITECOLORSTR' then begin
      ScriCompCloseClose := 114;
    end else if Arg9='CURSOR' then begin
      ScriCompCloseClose := 115;
    end else if Arg9='SOUND' then begin
      ScriCompCloseClose := 116;
    end else if Arg9='NOSOUND' then begin
      ScriCompCloseClose := 117;
    end else if Arg9='WINDOW' then begin
      ScriCompCloseClose := 118;
    end else if Arg9='REMOVEWINDOW' then begin
      ScriCompCloseClose := 119;
    end else if Arg9='SETBARTXT' then begin
      ScriCompCloseClose := 120;
    end else if Arg9='MOUSE' then begin
      ScriCompCloseClose := 121;
    end else if Arg9='MOUSEWINDOW' then begin
      ScriCompCloseClose := 122;
    end else if Arg9='MOUSEGOTOXY' then begin
      ScriCompCloseClose := 123;
    end else if Arg9='WAITENTER' then begin
      ScriCompCloseClose := 201;
    end else if Arg9='STACKPOP' then begin
      ScriCompCloseClose := 400;
    end else if Arg9='STACKPUSH' then begin
      ScriCompCloseClose := 401;
    end else if Arg9='STACKLOOK' then begin
      ScriCompCloseClose := 402;
    end else if Arg9='QUEUEPOP' then begin
      ScriCompCloseClose := 403;
    end else if Arg9='QUEUEPUSH' then begin
      ScriCompCloseClose := 404;
    end else if Arg9='QUEUELOOK' then begin
      ScriCompCloseClose := 405;
    end else if Arg9='SEND' then begin
      ScriCompCloseClose := 506;
    end else if Arg9='SENDRAW' then begin
      ScriCompCloseClose := 507;
    end else if Arg9='HANGUP' then begin
      ScriCompCloseClose := 508;
    end else if Arg9='INITDEVICE' then begin
      ScriCompCloseClose := 509;
    end else if Arg9='INITDIRECT' then begin
      ScriCompCloseClose := 510;
    end else if Arg9='CLOSECOM' then begin
      ScriCompCloseClose := 511;
    end else if Arg9='FLUSHINBUFFER' then begin
      ScriCompCloseClose := 512;
    end else if Arg9='CLRLASTINCOMING' then begin
      ScriCompCloseClose := 513;
    end else if Arg9='WAITFOR' then begin
      ScriCompCloseClose := 514;
    end else if Arg9='OPENTEXT' then begin
      ScriCompCloseClose := 600;
    end else if Arg9='WRITETEXT' then begin
      ScriCompCloseClose := 602;
    end else if Arg9='WRITELNTEXT' then begin
      ScriCompCloseClose := 603;
    end else if Arg9='SEEKTEXT' then begin
      ScriCompCloseClose := 604;
    end else if Arg9='CLOSETEXT' then begin
      ScriCompCloseClose := 601;
    end else if Arg9='OPEN' then begin
      ScriCompCloseClose := 605;
    end else if Arg9='WRITE' then begin
      ScriCompCloseClose := 606;
    end else if Arg9='CLOSE' then begin
      ScriCompCloseClose := 607;
    end else if Arg9='SEEK' then begin
      ScriCompCloseClose := 608;
    end else if Arg9='RENAME' then begin
      ScriCompCloseClose := 609;
    end else if Arg9='DELETEFILE' then begin
      ScriCompCloseClose := 610;
    end else if Arg9='EXEC' then begin
      ScriCompCloseClose := 700;
    end else if Arg9='WAIT' then begin
      ScriCompCloseClose := 800;
    end else if Arg9='RESETTIMER' then begin
      ScriCompCloseClose := 801;
    end else if Arg9='DOWNLOAD' then begin
      ScriCompCloseClose := 900;
    end else if Arg9='UPLOAD' then begin
      ScriCompCloseClose := 901;
    end else if Arg9='SETTERMINAL' then begin
      ScriCompCloseClose := 1000;
    end else if Arg9='WRITETERMINAL' then begin
      ScriCompCloseClose := 1001;
    end else if Arg9='MAINLOOP' then begin
      ScriCompCloseClose := 1200;
    end else if Arg9='DIAL' then begin
      ScriCompCloseClose := 1201;
    end else if Arg9='PUTMEM' then begin
      ScriCompCloseClose := 1300;
    end else if Arg9='PORTOUT' then begin
      ScriCompCloseClose := 1301;
    end else if Arg9='SENDFAX' then begin
      ScriCompCloseClose := 1400;
    end else if Arg9='RANDOMIZE' then begin
      ScriCompCloseClose := 1500;
    end else if Arg9='TERMINATE' then begin
      ScriCompCloseClose := 1501;
    end else if Arg9='EXITTERMINATE' then begin
      ScriCompCloseClose := 1502;
    end else if Arg9='COMMENT' then begin
      ScriCompCloseClose := 10000;
    end else begin
      ScriCompCloseClose := 65535;
    end;
  end;


  function GetScriComp(Arg9: word): word;

  begin
    if Arg9=10 then begin
      GetScriComp := 1;
    end else if Arg9=50 then begin
      GetScriComp := 1;
    end else if Arg9=52 then begin
      GetScriComp := 0;
    end else if Arg9=51 then begin
      GetScriComp := 0;
    end else if Arg9=53 then begin
      GetScriComp := 1;
    end else if Arg9=54 then begin
      GetScriComp := 1;
    end else if Arg9=55 then begin
      GetScriComp := 1;
    end else if Arg9=56 then begin
      GetScriComp := 0;
    end else if Arg9=20000 then begin
      GetScriComp := 1;
    end else if Arg9=20001 then begin
      GetScriComp := 1;
    end else if Arg9=20017 then begin
      GetScriComp := 0;
    end else if Arg9=100 then begin
      GetScriComp := 2;
    end else if Arg9=101 then begin
      GetScriComp := 0;
    end else if Arg9=102 then begin
      GetScriComp := 1;
    end else if Arg9=103 then begin
      GetScriComp := 6;
    end else if Arg9=104 then begin
      GetScriComp := 65281;
    end else if Arg9=105 then begin
      GetScriComp := 65281;
    end else if Arg9=106 then begin
      GetScriComp := 7;
    end else if Arg9=107 then begin
      GetScriComp := 5;
    end else if Arg9=108 then begin
      GetScriComp := 5;
    end else if Arg9=109 then begin
      GetScriComp := 6;
    end else if Arg9=110 then begin
      GetScriComp := 3;
    end else if Arg9=111 then begin
      GetScriComp := 3;
    end else if Arg9=111 then begin
      GetScriComp := 3;
    end else if Arg9=112 then begin
      GetScriComp := 65533;
    end else if Arg9=113 then begin
      GetScriComp := 65532;
    end else if Arg9=114 then begin
      GetScriComp := 65533;
    end else if Arg9=115 then begin
      GetScriComp := 1;
    end else if Arg9=116 then begin
      GetScriComp := 1;
    end else if Arg9=117 then begin
      GetScriComp := 0;
    end else if Arg9=118 then begin
      GetScriComp := 10;
    end else if Arg9=119 then begin
      GetScriComp := 0;
    end else if Arg9=120 then begin
      GetScriComp := 2;
    end else if Arg9=121 then begin
      GetScriComp := 1;
    end else if Arg9=122 then begin
      GetScriComp := 4;
    end else if Arg9=123 then begin
      GetScriComp := 2;
    end else if Arg9=201 then begin
      GetScriComp := 0;
    end else if Arg9=400 then begin
      GetScriComp := 1;
    end else if Arg9=401 then begin
      GetScriComp := 1;
    end else if Arg9=402 then begin
      GetScriComp := 1;
    end else if Arg9=403 then begin
      GetScriComp := 1;
    end else if Arg9=404 then begin
      GetScriComp := 1;
    end else if Arg9=405 then begin
      GetScriComp := 1;
    end else if Arg9=506 then begin
      GetScriComp := 65281;
    end else if Arg9=507 then begin
      GetScriComp := 65281;
    end else if Arg9=508 then begin
      GetScriComp := 0;
    end else if Arg9=509 then begin
      GetScriComp := 3;
    end else if Arg9=510 then begin
      GetScriComp := 9;
    end else if Arg9=511 then begin
      GetScriComp := 0;
    end else if Arg9=512 then begin
      GetScriComp := 0;
    end else if Arg9=513 then begin
      GetScriComp := 0;
    end else if Arg9=514 then begin
      GetScriComp := 2;
    end else if Arg9=600 then begin
      GetScriComp := 3;
    end else if Arg9=602 then begin
      GetScriComp := 65535;
    end else if Arg9=603 then begin
      GetScriComp := 65535;
    end else if Arg9=604 then begin
      GetScriComp := 2;
    end else if Arg9=601 then begin
      GetScriComp := 1;
    end else if Arg9=605 then begin
      GetScriComp := 4;
    end else if Arg9=606 then begin
      GetScriComp := 2;
    end else if Arg9=607 then begin
      GetScriComp := 1;
    end else if Arg9=608 then begin
      GetScriComp := 2;
    end else if Arg9=609 then begin
      GetScriComp := 2;
    end else if Arg9=610 then begin
      GetScriComp := 1;
    end else if Arg9=700 then begin
      GetScriComp := 65535;
    end else if Arg9=800 then begin
      GetScriComp := 1;
    end else if Arg9=801 then begin
      GetScriComp := 2;
    end else if Arg9=900 then begin
      GetScriComp := 65535;
    end else if Arg9=901 then begin
      GetScriComp := 65535;
    end else if Arg9=1000 then begin
      GetScriComp := 1;
    end else if Arg9=1001 then begin
      GetScriComp := 65281;
    end else if Arg9=1200 then begin
      GetScriComp := 1;
    end else if Arg9=1201 then begin
      GetScriComp := 65535;
    end else if Arg9=1300 then begin
      GetScriComp := 3;
    end else if Arg9=1301 then begin
      GetScriComp := 2;
    end else if Arg9=1400 then begin
      GetScriComp := 65534;
    end else if Arg9=1500 then begin
      GetScriComp := 0;
    end else if Arg9=1501 then begin
      GetScriComp := 0;
    end else if Arg9=1502 then begin
      GetScriComp := 65281;
    end else if Arg9=10000 then begin
      GetScriComp := 1;
    end;
  end;


  function ScriCompSetReset(var Arg10: openstring): byte;
  var
    Value10: byte;
    Temp32: TByteArray1;
    Value11: byte;
    Value12: byte;
    Temp33: TByteArray1;
    Num7: word;
    Temp34: string;
    Value13: byte;
    Value14: byte absolute Temp34;
    Temp35: TFields absolute Temp34;
    Value15: byte absolute Num7;

  begin
    Num7 := 0;
    if ScriStacGetScriStac(PByte(Addr7)^)<>#0#0#0#0#0'###STACKEMPTY###' then begin
      Arg10 := GetScriStac(PByte(Addr7)^);
    end else if Value3=0 then begin
      byte(Arg10[0]) := 0;
      while not eof(Temp22) and (byte(Arg10[0])=0) do begin           { Check for the end of the file. }
        inc(Total3, 1);
        readln(Temp22, Arg10);
        if ioresult<>0 then begin
          ScriCompSetReset := 255;
          exit;
        end;
        {$I+}if eof(Temp22) and (ScriStacGetScriStac(PByte(Addr)^)<>#0#0#0#0#0'###STACKEMPTY###') then begin{$I-}
          {$I+}close(Temp22); {$I-}
          Temp34 := GetScriStac(PByte(Addr)^);
          Temp2 := WordAt(Temp34, 1);
          assign(Temp22, Temp2);                                      { Associate the file with its DOS name. }
          reset(Temp22);
          if ioresult<>0 then begin
            ScriCompSetReset := 254;
            exit;
          end;
          CostCompGetCostComp5(Temp12, LeadingNumber(WordAt(Temp34, 3)));
          Total3 := LeadingNumber(WordAt(Temp34, 2));
        end;
        Value10 := 1;
        Value11 := 0;
        while (Value10<=byte(Arg10[0])) and ((Arg10[Value10]<>'%') or (Value11<>0)) do begin
          if Arg10[Value10]='"' then begin
            Value11 := (Value11+1) mod 2;
          end;
          inc(Value10);
        end;
        if Arg10[Value10]='%' then begin
          delete(Arg10, Value10, 255);                                { Remove characters from the string. }
        end;
        Arg10 := StrUtilGetStrUtil47(StrUtilGetStrUtil46(Arg10, [9, 32]), [9, 32]);
        Value12 := pos(' ', Arg10);
        Value10 := 1;
        Value11 := 0;
        while Value10<=byte(Arg10[0]) do begin
          if Arg10[Value10]='"' then begin
            Value11 := (Value11+1) mod 2;
          end;
          if Value11=0 then begin
            Arg10[Value10] := UpdateApmiApmo2(ord(Arg10[Value10]));
          end;
          if (Arg10[Value10] in [#9, #32]) and ((Value11=0) and (Value10<>Value12)) then begin
            while Arg10[Value10] in [#9, #32] do begin
              delete(Arg10, Value10, 1);                              { Remove characters from the string. }
            end;
            dec(Value10);
          end;
          if (Value11=0) and (Arg10[Value10]=',') then begin
            Arg10[Value10] := chr(32);
          end;
          inc(Value10);
        end;
      end;
      if Value11=1 then begin
        Num7 := 2;
      end;
      Value10 := 1;
      while (Value10<byte(Arg10[0])) and (Arg10[Value10] in ['0'..'9', 'A'..'Z', '_']) do begin
        inc(Value10);
      end;
      Temp34 := WordAt(Arg10, 1);
      if (Temp34='REM') or (Value14<>0) and (Temp35.f=59) then begin
        byte(Arg10[0]) := 0;
        Value14 := 0;
      end;
      if pos('(', Temp34)>0 then begin                                { Locate the text in the string. }
        Value10 := pos('(', Arg10);
        if Arg10[Value10+1]=')' then begin
          insert('0', Arg10, Value10+1);
        end;
        Arg10 := 'SET CNUFYTPME='+Arg10;
      end;
      if Temp34='INCLUDE' then begin
        UpdateScriStac(Temp2+' '+LongStr(Total3)+' '+LongStr(CostCompGetCostComp7(Temp12)), PByte(Addr)^);
        {$I+}close(Temp22); {$I-}
        Total3 := 1;
        {$I+}writeln(StdOutput, 'Include '+ScriInteGetScriInte(Arg10, 2)); {$I-}
        assign(Temp22, ScriInteGetScriInte(Arg10, 2));                { Associate the file with its DOS name. }
        reset(Temp22);
        if ioresult<>0 then begin
          assign(Temp22, ScriArea5+ScriInteGetScriInte(Arg10, 2));
          reset(Temp22);
          if ioresult<>0 then begin
            ScriCompSetReset := 254;
            exit;
          end;
        end;
        byte(Arg10[0]) := 0;
        Value14 := 0;
      end;
      if Temp34='FUNCTION' then begin
        Temp34 := GetScriInte(Arg10);
        if Value14=0 then begin
          Value13 := 0;
        end else begin
          Value13 := length(TrimChars(Temp34, [0..31, 33..255]))+1;
        end;
        { Locate the text in the string. }
        Temp10 := copy(Arg10, 10, pos('(', Arg10)-10)+'{'+LongStr(word(Value13))+'}';
        Arg10 := ':$FUNC_'+Temp10;
        if Value13>0 then begin
          UpdateScriStac(Temp34, PByte(Addr2)^);
          Value3 := Value13+100;
        end;
        UpdateScriStac(Arg10, PByte(Addr7)^);
        Arg10 := 'GOTO $FUNCEND_'+Temp10;
        UpdateScriStac(':$FUNCEND_'+Temp10, PByte(Addr3)^);
      end else if Temp34='ENDFUNC' then begin
        if length(ScriInteGetScriInte(Arg10, 2))=0 then begin
          Arg10 := Arg10+' 0';
        end;
        Arg10 := 'CALCPUSH '+ScriInteGetScriInte(Arg10, 2);
        UpdateScriStac(GetScriStac(PByte(Addr3)^), PByte(Addr7)^);
        UpdateScriStac('RETURN', PByte(Addr7)^);
        Value4 := 0;
      end else if Temp34='REPEAT' then begin
        inc(Total6, 1);
        Arg10 := ':$REPEAT'+LongStr(Total6);
        UpdateScriStac(copy(Arg10, 2, 255), PByte(Addr3)^);
      end else if Temp34='UNTIL' then begin
        Arg10 := 'IF 0=('+TrimLeft(SkipWord(Arg10, 1))+')';
        Value3 := 1;
      end else if Temp34='FOR' then begin
        inc(Total6, 1);
        UpdateScriStac('$FOR'+LongStr(Total6), PByte(Addr3)^);
        Arg10 := copy(Arg10, pos(' ', Arg10)+1, 255);                 { Locate the text in the string. }
        UpdateScriStac(Arg10, PByte(Addr2)^);
        Arg10 := 'SET '+ScriInteGetScriInte(Arg10, 1)+'='+ScriInteGetScriInte(Arg10, 2);
        UpdateScriStac(':'+ScriStacGetScriStac(PByte(Addr3)^), PByte(Addr7)^);
      end else if Temp34='NEXT' then begin
        Temp34 := ScriStacGetScriStac(PByte(Addr2)^);
        Arg10 := 'SET '+ScriInteGetScriInte(Temp34, 1)+'='+ScriInteGetScriInte(Temp34, 1)+'+'+ScriInteGetScriInte(Temp34,
  4);
        Value3 := 11;
      end else if Temp34='WHILE' then begin
        UpdateScriStac(copy(Arg10, pos(' ', Arg10)+1, 255), PByte(Addr2)^);
        inc(Total6, 1);
        Arg10 := ':$WHILE'+LongStr(Total6);
        UpdateScriStac(copy(Arg10, 2, 255), PByte(Addr3)^);
        Value3 := 20;
      end else if Temp34='ENDWHILE' then begin
        Temp34 := GetScriStac(PByte(Addr3)^);
        Arg10 := 'GOTO '+GetScriStac(PByte(Addr3)^);
        UpdateScriStac(Temp34, PByte(Addr3)^);
        Value3 := 22;
      end;
    end else if Value3>=200 then begin
      if Value3>201 then begin
        Arg10 := 'CALCPUSH '+GetScriStac(PByte(Addr2)^);
      end else if Value3=201 then begin
        Arg10 := 'GOSUB '+GetScriStac(PByte(Addr2)^);
      end else if Value3=200 then begin
        Arg10 := 'CALCPOPTRASH';
        Value3 := 1;
      end;
      dec(Value3);
    end else if Value3>=100 then begin
      Arg10 := 'CALCPOP '+ScriInteGetScriInte(ScriStacGetScriStac(PByte(Addr2)^), Value3-100);
      dec(Value3);
      if Value3=100 then begin
        GetScriStac(PByte(Addr2)^);
        Value3 := 0;
      end;
    end else begin
      case Value3 of
        1: begin
          Arg10 := 'GOTO '+GetScriStac(PByte(Addr3)^);
          Value3 := 2;
        end;
        2: begin
          Arg10 := 'ENDIF';
          Value3 := 0;
        end;
        11: begin
          Temp34 := GetScriStac(PByte(Addr2)^);
          if ScriInteGetScriInte(Temp34, 5)='DOWN' then begin
            Arg10 := '<';
          end else begin
            Arg10 := '>';
          end;
          Arg10 := 'IF 0=('+ScriInteGetScriInte(Temp34, 1)+Arg10+ScriInteGetScriInte(Temp34, 3)+')';
          Value3 := 1;
        end;
        20: begin
          Arg10 := 'IF 0=('+ScriInteGetScriInte(ScriStacGetScriStac(PByte(Addr2)^), 1)+')';
          Value3 := 21;
        end;
        21: begin
          inc(Total6, 1);
          Temp34 := '$WHILE'+LongStr(Total6);
          UpdateScriStac(Temp34, PByte(Addr3)^);
          Arg10 := 'GOTO '+Temp34;
          Value3 := 2;
        end;
        22: begin
          Arg10 := ':'+GetScriStac(PByte(Addr3)^);
          Value3 := 0;
        end;
      end;
    end;
    {$I+}if eof(Temp22) and ((Num7=0) and (byte(Arg10[0])=0)) then begin{$I-}
      Num7 := 1;
    end;
    ScriCompSetReset := Value15;
  end;


  function ScriCompWriteClose(Arg9: string): boolean;
  var
    Temp36: TStr79;
    Temp37: TByteArray128;
    Temp38: TByteArray18;
    Total9: longint;
    Total10: longint;
    Temp39: TByteArray22;
    Temp40: TFields2 absolute Temp37;

  begin
    ScriCompWriteClose := true;
    Temp36 := ApmiApmoGetApmiApmo4(Arg9, 'TSC');
    FindFirst(Temp36, 32, Temp39);                                    { Start the directory search. }
    if DosStatus=0 then begin
      FindFirst(Arg9, 32, Temp39);
      if DosStatus<>0 then begin
        ScriCompWriteClose := false;
      end else begin
        assign(Temp40, Temp36);
        reset(Temp40, 1);
        if ioresult=0 then begin
          blockread(Temp40, Temp8, 484, Num5);
          NodeArea7 := ioresult;                                      { Check the file operation. }
          close(Temp40);
          NodeArea7 := ioresult;
          if (Num5<>484) or (NodeArea7<>0) then begin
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
    assign(Temp22, Temp2);                                            { Associate the file with its DOS name. }
    {$I+}writeln(StdOutput, 'Compiling '+Temp2); {$I-}
    Total3 := 0;
    reset(Temp22);
    if ioresult<>0 then begin
      ScriCompGetScriComp := 254;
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
      fillchar(Temp8, 484, 0);                                        { Initialise the work area. }
      FindFirst(Temp2, 32, Temp21);
      Total2 := Total7;
      Total := Total8;
      assign(Temp23, ApmiApmoGetApmiApmo4(Arg, 'TSC'));
      rewrite(Temp23, 1);
      Temp11 := 'Terminate script file'#13#10#7#26;
      move(char(mem[sseg: ofs(Temp24.f)]), Temp8, Value5);
      Temp6 := 'BBC';
      {$I+}blockwrite(Temp23, Temp8, 484); {$I-}
      repeat
        Num2 := ScriCompSetReset(Temp11);
        if ((Num2=0) or (Num2=1)) and (Value5<>0) then begin
          Num3 := ScriCompCloseClose(WordAt(Temp11, 1));
          if Num3=10 then begin
            insert(' ', Temp11, 2);                                   { Insert the text at the requested position. }
            Temp11 := UpdateApmiApmo4(Temp11);
          end else if Num3<>54 then begin
            if Num3=55 then begin
            end;
          end;
          Temp11 := TrimLeft(SkipWord(Temp11, 1));
          Num4 := GetScriComp(Num3);
          if Num3=65535 then begin
            {$I+}writeln(StdOutput, 'Unknown command in line ', Total3); {$I-}
            Num2 := 65535;
          end else if Num3=10000 then begin
            if Value2<5 then begin
              inc(Value2);
              { Extract the required part of the string. }
              Temp25[Value2] := copy(ScriInteGetScriInte4(Temp11), 1, 50);
            end else begin
              Num2 := 9;
            end;
          end else begin
            if (Num3<>10) and ((Num3<>52) and (Num3<>51)) then begin
              Value6 := Value7;
              Temp26.f := Temp27.f;
              {$I+}blockwrite(Temp23, Value6, 2); {$I-}
            end;
            if not ScriInteGetScriInte2(Temp11, Num4, 32) then begin
              Num2 := 3;
            end else if Num4=0 then begin
              if Num3=52 then begin
                Temp14 := GetScriStac(PByte(Addr4)^);
                if Temp14=#0#0#0#0#0'###STACKEMPTY###' then begin
                  Num2 := 5;
                end else begin
                  {$I+}UpdateScriLabe(Temp14, filepos(Temp23), PByte(Addr6)^); {$I-}
                end;
              end else if Num3=51 then begin
                inc(Total5, 1);
                Temp16 := 'ÿ'#0#0'ÿ'+LongStr(Total5);
                Num3 := 54;
                {$I+}blockwrite(Temp23, Num3, 2); {$I-}
                Value6 := 4;
                {$I+}blockwrite(Temp23, Value6, 1); {$I-}
                { Read the current record number. }
                {$I+}Total4 := ClearScriLabe(Temp16, Total3, filepos(Temp23), PByte(Addr6)^); {$I-}
                {$I+}blockwrite(Temp23, Total4, 4); {$I-}
                Value6 := 0;
                Temp26.f := 0;
                {$I+}blockwrite(Temp23, Value6, 2); {$I-}
                Temp14 := GetScriStac(PByte(Addr4)^);
                if Temp14=#0#0#0#0#0'###STACKEMPTY###' then begin
                  Num2 := 7;
                end else begin
                  {$I+}UpdateScriLabe(Temp14, filepos(Temp23), PByte(Addr6)^); {$I-}
                end;
                UpdateScriStac(Temp16, PByte(Addr4)^);
              end else begin
                Value6 := 0;
                {$I+}blockwrite(Temp23, Value6, 1); {$I-}
              end;
            end else if Num4<>0 then begin
              if Num3=10 then begin
                {$I+}UpdateScriLabe(ScriInteGetScriInte(Temp11, 1), filepos(Temp23), PByte(Addr6)^); {$I-}
              end else if (Num3=54) or (Num3=55) then begin
                Value6 := 4;
                {$I+}blockwrite(Temp23, Value6, 1); {$I-}
                { Read the current record number. }
                {$I+}Total4 := ClearScriLabe(ScriInteGetScriInte(Temp11, 1), Total3, filepos(Temp23), PByte(Addr6)^);
  {$I-}
                {$I+}blockwrite(Temp23, Total4, 4); {$I-}
                Value6 := 0;
                Temp26.f := 0;
                {$I+}blockwrite(Temp23, Value6, 2); {$I-}
              end else begin
                if Num3=53 then begin
                  Num5 := pos('=', Temp11);
                  delete(Temp11, Num5, 1);
                  insert(':=', Temp11, Num5);
                end else if (Num3=400) or ((Num3=402) or ((Num3=403) or (Num3=405))) then begin
                  Temp11 := Temp11+':=';
                end;
                if Num3=20001 then begin
                  Value6 := 4;
                  Temp26.f := 5;
                  Num6 := FormScriGetFormScri3(Temp11, PByte(Addr5)^);
                  move(Num6, Temp28.f, 2);                            { Copy the data to the destination. }
                  Temp29.f := 0;
                  {$I+}blockwrite(Temp23, Temp26.f, Value6); {$I-}
                end else begin
                  Num5 := 1;
                  repeat
                    Temp14 := ScriInteGetScriInte(Temp11, Value8);
                    if ((Num2=0) or (Num2=1)) and (Value6<>0) then begin
                      if FormScriWriteError2(Temp14, Temp30, Addr6, PByte(Addr5)^)=0 then begin
                        {$I+}blockwrite(Temp23, Temp31.f, Value9); {$I-}
                      end;
                      Num2 := PFields5(Addr5)^.f;
                    end;
                    inc(Num5);
                  until Value6=0;
                end;
                if Num3=50 then begin
                  inc(Total5, 1);
                  Temp16 := '$IF'+LongStr(Total5);
                  UpdateScriStac(Temp16, PByte(Addr4)^);
                  Value6 := 0;
                  {$I+}blockwrite(Temp23, Value6, 1); {$I-}
                  Num3 := 54;
                  {$I+}blockwrite(Temp23, Num3, 2); {$I-}
                  Value6 := 4;
                  {$I+}blockwrite(Temp23, Value6, 1); {$I-}
                  { Read the current record number. }
                  {$I+}Total4 := ClearScriLabe(Temp16, Total3, filepos(Temp23), PByte(Addr6)^); {$I-}
                  {$I+}blockwrite(Temp23, Total4, 4); {$I-}
                  Value6 := 0;
                  Temp26.f := 0;
                  {$I+}blockwrite(Temp23, Value6, 2); {$I-}
                end else begin
                  Value6 := 0;
                  {$I+}blockwrite(Temp23, Value6, 1); {$I-}
                end;
              end;
            end;
          end;
        end;
      until Num2<>0;
      Temp14 := GetScriStac(PByte(Addr4)^);
      if Temp14<>#0#0#0#0#0'###STACKEMPTY###' then begin
        Num2 := 6;
      end;
      if Num2=1 then begin
        Num2 := ScriLabeWriteLine(Temp, PByte(Addr6)^);
      end;
      Num := FormScriGetFormScri2(PByte(Addr5)^);
      seek(Temp23, 0);                                                { Position the file before the next transfer. }
      blockwrite(Temp23, Temp8, 484);
      close(Temp23);
      if ioresult=0 then begin
      end;
      close(Temp22);
      if ioresult=0 then begin
      end;
      {$I+}writeln(StdOutput, ScriCompReadError(Num2)); {$I-}
      if (Num2<>1) and (Num2<>4) then begin
        if Num2<>254 then begin
          {$I+}writeln(StdOutput, 'Error in line ', Total3); {$I-}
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
  end;
end;

end.
