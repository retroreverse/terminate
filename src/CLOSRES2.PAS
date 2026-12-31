{ File and resource handling. }
{$G+,A+}
unit ClosRes2;
interface
uses TTypes, TermVars, Dos, TermCnst, FileText, ObjeType, DosUti17, ObjeTyp2, ObjeTyp5, StriMess, StriHelp;
type
  TFields = record x: array[1..1] of Byte; v: Byte end;
  PByte = ^Byte;
  TItems = array[0..64999] of Byte;
  TFields2 = record x: array[1..22] of Byte; v: Longint end;
  TFields3 = record x: array[1..26] of Byte; v: Longint end;
  TFields4 = record x: array[1..4] of Byte; v: Word end;
  PFields = ^TFields4;
  TItems2 = array[0..1273] of TStr50;
  TFields5 = record x: array[1..2] of Byte; v: Byte end;
  TFields6 = record x: array[1..4] of Byte; v: Byte end;
var
  DosStatus: Word absolute DosError;                              { DOS result code }
function ClosRes2GetClosRes2(Arg: String): Longint;
implementation

{$F+}
function ClosRes2GetClosRes2(Arg: String): Longint;
var
  Temp: TFile;
  Temp2: TStr79;
  Temp3: TByteArray130;
  Temp4: TByteArray260;
  Total: Longint;
  Total2: Longint;
  Temp5: TByteArray6;
  Temp6: TByteArray36;
  Temp7: TByteArray44;
  Addr: Pointer;
  Addr2: Pointer;
  Addr3: Pointer;
  Addr4: Pointer;
  Addr5: Pointer;
  Addr6: Pointer;
  Temp8: TStr31;
  Total3: Longint;
  Addr7: Pointer;
  TextBuf: String;
  Temp9: Text;
  Num: Word;
  Value: Byte;
  Value2: Byte;
  Num2: Word;
  TextBuf2: String;
  TextBuf3: String;
  Temp10: TStr31;
  Num3: Word;
  Temp11: TByteArray6;
  Temp12: TByteArray8;
  Total4: Longint;
  Value3: Byte;
  Temp13: TByteArray3;
  Temp14: TByteArray52;
  Addr8: Pointer absolute Total3;
  Total5: Longint absolute Addr7;
  Total6: Longint absolute Addr5;
  Total7: Longint absolute Addr4;
  Total8: Longint absolute Addr3;
  Total9: Longint absolute Addr2;
  Total10: Longint absolute Addr6;
  Total11: Longint absolute Addr;
  Addr9: Pointer absolute Temp12;
  Addr10: Pointer absolute Total4;
  Value4: Byte absolute Temp8;
  Value5: Byte absolute Temp7;
  Temp15: TByteArray43 absolute Temp14;
  Temp16: TFields3 absolute Temp14;
  Temp17: TFields2 absolute Temp14;
  Temp18: TFields absolute TextBuf;
  Value6: Byte absolute TextBuf;
  Temp19: TStr3 absolute Temp5;
  Num4: Word absolute Value2;
  Value7: Byte absolute Temp4;
  Temp20: TItems2 absolute Temp6;
  Value8: Byte absolute TextBuf3;
  Temp21: TFields absolute TextBuf3;
  Total12: Longint absolute Temp12;
  Temp22: TStr30 absolute Temp10;
  Total13: Longint absolute Temp11;
  Value9: Byte absolute Temp11;
  Num5: Word absolute Temp13;
  Value10: Byte absolute Temp13;
  Temp23: TFields5 absolute TextBuf3;
  Temp24: TFields6 absolute TextBuf3;
  Value11: Byte absolute Num3;
  Temp25: TFields absolute TextBuf2;
  Value12: Byte absolute TextBuf2;
  Value13: Byte absolute Temp;
  Num6: Word absolute Temp3;
  Temp26: PObjeTyp5Object absolute Addr;
  Temp27: PObjeTyp2Object absolute Addr6;
  Temp28: PObjeTyp5Object absolute Addr2;
  Temp29: PObjeTyp5Object absolute Addr3;
  Temp30: PObjeTyp5Object absolute Addr4;
  Temp31: PObjeTypeObject absolute Addr5;
  Temp32: PObjeTyp5Object absolute Addr7;
  Value14: Byte absolute Temp9;
  Temp33: TStr30 absolute Temp8;
  {$F+}
  function ReadError(InnerArg: Word): String;
  var
    Idx: Integer absolute InnerArg;
  begin
    if InnerArg = 0 then
    begin
      ReadError := 'No errors';
    end
    else if InnerArg = 65535 then
    begin
      ReadError := 'Unknown Command';
    end
    else if InnerArg = 1 then
    begin
      ReadError := 'End of script';
    end
    else if InnerArg = 2 then
    begin
      ReadError := 'Missing quote (")';
    end
    else if InnerArg = 3 then
    begin
      ReadError := 'Invalid number of parameters';
    end
    else if InnerArg = 4 then
    begin
      ReadError := 'Unknown label';
    end
    else if InnerArg = 255 then
    begin
      ReadError := 'Read error';
    end
    else if InnerArg = 254 then
    begin
      ReadError := 'Error opening file';
    end
    else if InnerArg = 5 then
    begin
      ReadError := 'Endif without If';
    end
    else if InnerArg = 6 then
    begin
      ReadError := 'If without Endif';
    end
    else if InnerArg = 8 then
    begin
      ReadError := 'Value out of range';
    end
    else if InnerArg = 9 then
    begin
      ReadError := 'Too many script comments';
    end
    else if InnerArg = 10 then
    begin
      ReadError := 'Invalid syntax';
    end
    else
    begin
      ReadError := 'Unknown error '+StriMessGetStriMess2(Idx);
    end;
  end;

  {$F+}
  function ClosRes2CloseClose(InnerArg: String): Word;
  var
    Temp34: TFields absolute InnerArg;
  begin
    if Temp34.v = 58 then
    begin
      ClosRes2CloseClose := 10;
    end
    else if InnerArg='IF' then
    begin
      ClosRes2CloseClose := 50;
    end
    else if InnerArg='ELSE' then
    begin
      ClosRes2CloseClose := 51;
    end
    else if InnerArg='ENDIF' then
    begin
      ClosRes2CloseClose := 52;
    end
    else if InnerArg='SET' then
    begin
      ClosRes2CloseClose := 53;
    end
    else if InnerArg='GOTO' then
    begin
      ClosRes2CloseClose := 54;
    end
    else if InnerArg='GOSUB' then
    begin
      ClosRes2CloseClose := 55;
    end
    else if InnerArg='RETURN' then
    begin
      ClosRes2CloseClose := 56;
    end
    else if InnerArg='CALCPUSH' then
    begin
      ClosRes2CloseClose := 20000;
    end
    else if InnerArg='CALCPOP' then
    begin
      ClosRes2CloseClose := 20001;
    end
    else if InnerArg='CALCPOPTRASH' then
    begin
      ClosRes2CloseClose := 20017;
    end
    else if InnerArg='GOTOXY' then
    begin
      ClosRes2CloseClose := 100;
    end
    else if InnerArg='CLEARSCREEN' then
    begin
      ClosRes2CloseClose := 101;
    end
    else
    begin
      if InnerArg='SETATTR' then
      begin
        ClosRes2CloseClose := 102;
        Exit;
      end;
      if InnerArg='BOX' then
      begin
        ClosRes2CloseClose := 103;
        Exit;
      end;
      if InnerArg='PRINT' then
      begin
        ClosRes2CloseClose := 104;
        Exit;
      end;
      if InnerArg='PRINTLN' then
      begin
        ClosRes2CloseClose := 105;
        Exit;
      end;
      if InnerArg='SCROLL' then
      begin
        ClosRes2CloseClose := 106;
        Exit;
      end;
      if InnerArg='CHARBLOCK' then
      begin
        ClosRes2CloseClose := 107;
        Exit;
      end;
      if InnerArg='ATTRBLOCK' then
      begin
        ClosRes2CloseClose := 108;
        Exit;
      end;
      if InnerArg='FILLBLOCK' then
      begin
        ClosRes2CloseClose := 109;
        Exit;
      end;
      if InnerArg='WRITECHAR' then
      begin
        ClosRes2CloseClose := 110;
        Exit;
      end;
      if InnerArg='WRITEATTR' then
      begin
        ClosRes2CloseClose := 111;
        Exit;
      end;
      if InnerArg='WRITESTR' then
      begin
        ClosRes2CloseClose := 112;
        Exit;
      end;
      if InnerArg='WRITEASTR' then
      begin
        ClosRes2CloseClose := 113;
        Exit;
      end;
      if InnerArg='WRITECOLORSTR' then
      begin
        ClosRes2CloseClose := 114;
        Exit;
      end;
      if InnerArg='CURSOR' then
      begin
        ClosRes2CloseClose := 115;
        Exit;
      end;
      if InnerArg='SOUND' then
      begin
        ClosRes2CloseClose := 116;
        Exit;
      end;
      if InnerArg='NOSOUND' then
      begin
        ClosRes2CloseClose := 117;
        Exit;
      end;
      if InnerArg='WINDOW' then
      begin
        ClosRes2CloseClose := 118;
        Exit;
      end;
      if InnerArg='REMOVEWINDOW' then
      begin
        ClosRes2CloseClose := 119;
        Exit;
      end;
      if InnerArg='SETBARTXT' then
      begin
        ClosRes2CloseClose := 120;
        Exit;
      end;
      if InnerArg='MOUSE' then
      begin
        ClosRes2CloseClose := 121;
        Exit;
      end;
      if InnerArg='MOUSEWINDOW' then
      begin
        ClosRes2CloseClose := 122;
        Exit;
      end;
      if InnerArg='MOUSEGOTOXY' then
      begin
        ClosRes2CloseClose := 123;
        Exit;
      end;
      if InnerArg='WAITENTER' then
      begin
        ClosRes2CloseClose := 201;
        Exit;
      end;
      if InnerArg='STACKPOP' then
      begin
        ClosRes2CloseClose := 400;
        Exit;
      end;
      if InnerArg='STACKPUSH' then
      begin
        ClosRes2CloseClose := 401;
        Exit;
      end;
      if InnerArg='STACKLOOK' then
      begin
        ClosRes2CloseClose := 402;
        Exit;
      end;
      if InnerArg='QUEUEPOP' then
      begin
        ClosRes2CloseClose := 403;
        Exit;
      end;
      if InnerArg='QUEUEPUSH' then
      begin
        ClosRes2CloseClose := 404;
        Exit;
      end;
      if InnerArg='QUEUELOOK' then
      begin
        ClosRes2CloseClose := 405;
        Exit;
      end;
      if InnerArg='SEND' then
      begin
        ClosRes2CloseClose := 506;
        Exit;
      end;
      if InnerArg='SENDRAW' then
      begin
        ClosRes2CloseClose := 507;
        Exit;
      end;
      if InnerArg='HANGUP' then
      begin
        ClosRes2CloseClose := 508;
        Exit;
      end;
      if InnerArg='INITDEVICE' then
      begin
        ClosRes2CloseClose := 509;
        Exit;
      end;
      if InnerArg='INITDIRECT' then
      begin
        ClosRes2CloseClose := 510;
        Exit;
      end;
      if InnerArg='CLOSECOM' then
      begin
        ClosRes2CloseClose := 511;
        Exit;
      end;
      if InnerArg='FLUSHINBUFFER' then
      begin
        ClosRes2CloseClose := 512;
        Exit;
      end;
      if InnerArg='CLRLASTINCOMING' then
      begin
        ClosRes2CloseClose := 513;
        Exit;
      end;
      if InnerArg='OPENTEXT' then
      begin
        ClosRes2CloseClose := 600;
        Exit;
      end;
      if InnerArg='WRITETEXT' then
      begin
        ClosRes2CloseClose := 602;
        Exit;
      end;
      if InnerArg='WRITELNTEXT' then
      begin
        ClosRes2CloseClose := 603;
        Exit;
      end;
      if InnerArg='SEEKTEXT' then
      begin
        ClosRes2CloseClose := 604;
        Exit;
      end;
      if InnerArg='CLOSETEXT' then
      begin
        ClosRes2CloseClose := 601;
        Exit;
      end;
      if InnerArg='OPEN' then
      begin
        ClosRes2CloseClose := 605;
        Exit;
      end;
      if InnerArg='WRITE' then
      begin
        ClosRes2CloseClose := 606;
        Exit;
      end;
      if InnerArg='CLOSE' then
      begin
        ClosRes2CloseClose := 607;
        Exit;
      end;
      if InnerArg='SEEK' then
      begin
        ClosRes2CloseClose := 608;
        Exit;
      end;
      if InnerArg='RENAME' then
      begin
        ClosRes2CloseClose := 609;
        Exit;
      end;
      if InnerArg='EXEC' then
      begin
        ClosRes2CloseClose := 700;
        Exit;
      end;
      if InnerArg='WAIT' then
      begin
        ClosRes2CloseClose := 800;
        Exit;
      end;
      if InnerArg='RESETTIMER' then
      begin
        ClosRes2CloseClose := 801;
        Exit;
      end;
      if InnerArg='DOWNLOAD' then
      begin
        ClosRes2CloseClose := 900;
        Exit;
      end;
      if InnerArg='UPLOAD' then
      begin
        ClosRes2CloseClose := 901;
        Exit;
      end;
      if InnerArg='SETTERMINAL' then
      begin
        ClosRes2CloseClose := 1000;
        Exit;
      end;
      if InnerArg='WRITETERMINAL' then
      begin
        ClosRes2CloseClose := 1001;
        Exit;
      end;
      if InnerArg='MAINLOOP' then
      begin
        ClosRes2CloseClose := 1200;
        Exit;
      end;
      if InnerArg='DIAL' then
      begin
        ClosRes2CloseClose := 1201;
        Exit;
      end;
      if InnerArg='PUTMEM' then
      begin
        ClosRes2CloseClose := 1300;
        Exit;
      end;
      if InnerArg='PORTOUT' then
      begin
        ClosRes2CloseClose := 1301;
        Exit;
      end;
      if InnerArg='SENDFAX' then
      begin
        ClosRes2CloseClose := 1400;
        Exit;
      end;
      if InnerArg='RANDOMIZE' then
      begin
        ClosRes2CloseClose := 1500;
        Exit;
      end;
      if InnerArg='TERMINATE' then
      begin
        ClosRes2CloseClose := 1501;
        Exit;
      end;
      if InnerArg='EXITTERMINATE' then
      begin
        ClosRes2CloseClose := 1502;
        Exit;
      end;
      if InnerArg='COMMENT' then
      begin
        ClosRes2CloseClose := 10000;
        Exit;
      end;
      ClosRes2CloseClose := 65535;
    end;
  end;

  {$F+}
  function GetClosRes2(InnerArg: Word): Word;
  begin
    if InnerArg = 10 then
    begin
      GetClosRes2 := 1;
    end
    else if InnerArg = 50 then
    begin
      GetClosRes2 := 1;
    end
    else if InnerArg = 52 then
    begin
      GetClosRes2 := 0;
    end
    else if InnerArg = 51 then
    begin
      GetClosRes2 := 0;
    end
    else if InnerArg = 53 then
    begin
      GetClosRes2 := 1;
    end
    else if InnerArg = 54 then
    begin
      GetClosRes2 := 1;
    end
    else if InnerArg = 55 then
    begin
      GetClosRes2 := 1;
    end
    else if InnerArg = 56 then
    begin
      GetClosRes2 := 0;
    end
    else if InnerArg = 20000 then
    begin
      GetClosRes2 := 1;
    end
    else if InnerArg = 20001 then
    begin
      GetClosRes2 := 1;
    end
    else if InnerArg = 20017 then
    begin
      GetClosRes2 := 0;
    end
    else if InnerArg = 100 then
    begin
      GetClosRes2 := 2;
    end
    else if InnerArg = 101 then
    begin
      GetClosRes2 := 0;
    end
    else
    begin
      if InnerArg = 102 then
      begin
        GetClosRes2 := 1;
        Exit;
      end;
      if InnerArg = 103 then
      begin
        GetClosRes2 := 6;
        Exit;
      end;
      if InnerArg = 104 then
      begin
        GetClosRes2 := 65281;
        Exit;
      end;
      if InnerArg = 105 then
      begin
        GetClosRes2 := 65281;
        Exit;
      end;
      if InnerArg = 106 then
      begin
        GetClosRes2 := 7;
        Exit;
      end;
      if InnerArg = 107 then
      begin
        GetClosRes2 := 5;
        Exit;
      end;
      if InnerArg = 108 then
      begin
        GetClosRes2 := 5;
        Exit;
      end;
      if InnerArg = 109 then
      begin
        GetClosRes2 := 6;
        Exit;
      end;
      if InnerArg = 110 then
      begin
        GetClosRes2 := 3;
        Exit;
      end;
      if InnerArg = 111 then
      begin
        GetClosRes2 := 3;
        Exit;
      end;
      if InnerArg = 111 then
      begin
        GetClosRes2 := 3;
        Exit;
      end;
      if InnerArg = 112 then
      begin
        GetClosRes2 := 65533;
        Exit;
      end;
      if InnerArg = 113 then
      begin
        GetClosRes2 := 65532;
        Exit;
      end;
      if InnerArg = 114 then
      begin
        GetClosRes2 := 65533;
        Exit;
      end;
      if InnerArg = 115 then
      begin
        GetClosRes2 := 1;
        Exit;
      end;
      if InnerArg = 116 then
      begin
        GetClosRes2 := 1;
        Exit;
      end;
      if InnerArg = 117 then
      begin
        GetClosRes2 := 0;
        Exit;
      end;
      if InnerArg = 118 then
      begin
        GetClosRes2 := 10;
        Exit;
      end;
      if InnerArg = 119 then
      begin
        GetClosRes2 := 0;
        Exit;
      end;
      if InnerArg = 120 then
      begin
        GetClosRes2 := 2;
        Exit;
      end;
      if InnerArg = 121 then
      begin
        GetClosRes2 := 1;
        Exit;
      end;
      if InnerArg = 122 then
      begin
        GetClosRes2 := 4;
        Exit;
      end;
      if InnerArg = 123 then
      begin
        GetClosRes2 := 2;
        Exit;
      end;
      if InnerArg = 201 then
      begin
        GetClosRes2 := 0;
        Exit;
      end;
      if InnerArg = 400 then
      begin
        GetClosRes2 := 1;
        Exit;
      end;
      if InnerArg = 401 then
      begin
        GetClosRes2 := 1;
        Exit;
      end;
      if InnerArg = 402 then
      begin
        GetClosRes2 := 1;
        Exit;
      end;
      if InnerArg = 403 then
      begin
        GetClosRes2 := 1;
        Exit;
      end;
      if InnerArg = 404 then
      begin
        GetClosRes2 := 1;
        Exit;
      end;
      if InnerArg = 405 then
      begin
        GetClosRes2 := 1;
        Exit;
      end;
      if InnerArg = 506 then
      begin
        GetClosRes2 := 65281;
        Exit;
      end;
      if InnerArg = 507 then
      begin
        GetClosRes2 := 65281;
        Exit;
      end;
      if InnerArg = 508 then
      begin
        GetClosRes2 := 0;
        Exit;
      end;
      if InnerArg = 509 then
      begin
        GetClosRes2 := 3;
        Exit;
      end;
      if InnerArg = 510 then
      begin
        GetClosRes2 := 9;
        Exit;
      end;
      if InnerArg = 511 then
      begin
        GetClosRes2 := 0;
        Exit;
      end;
      if InnerArg = 512 then
      begin
        GetClosRes2 := 0;
        Exit;
      end;
      if InnerArg = 513 then
      begin
        GetClosRes2 := 0;
        Exit;
      end;
      if InnerArg = 600 then
      begin
        GetClosRes2 := 3;
        Exit;
      end;
      if InnerArg = 602 then
      begin
        GetClosRes2 := 65535;
        Exit;
      end;
      if InnerArg = 603 then
      begin
        GetClosRes2 := 65535;
        Exit;
      end;
      if InnerArg = 604 then
      begin
        GetClosRes2 := 2;
        Exit;
      end;
      if InnerArg = 601 then
      begin
        GetClosRes2 := 1;
        Exit;
      end;
      if InnerArg = 605 then
      begin
        GetClosRes2 := 4;
        Exit;
      end;
      if InnerArg = 606 then
      begin
        GetClosRes2 := 2;
        Exit;
      end;
      if InnerArg = 607 then
      begin
        GetClosRes2 := 1;
        Exit;
      end;
      if InnerArg = 608 then
      begin
        GetClosRes2 := 2;
        Exit;
      end;
      if InnerArg = 609 then
      begin
        GetClosRes2 := 2;
        Exit;
      end;
      if InnerArg = 610 then
      begin
        GetClosRes2 := 1;
        Exit;
      end;
      if InnerArg = 700 then
      begin
        GetClosRes2 := 65535;
        Exit;
      end;
      if InnerArg = 800 then
      begin
        GetClosRes2 := 1;
        Exit;
      end;
      if InnerArg = 801 then
      begin
        GetClosRes2 := 2;
        Exit;
      end;
      if InnerArg = 900 then
      begin
        GetClosRes2 := 65535;
        Exit;
      end;
      if InnerArg = 901 then
      begin
        GetClosRes2 := 65535;
        Exit;
      end;
      if InnerArg = 1000 then
      begin
        GetClosRes2 := 1;
        Exit;
      end;
      if InnerArg = 1001 then
      begin
        GetClosRes2 := 65281;
        Exit;
      end;
      if InnerArg = 1200 then
      begin
        GetClosRes2 := 1;
        Exit;
      end;
      if InnerArg = 1201 then
      begin
        GetClosRes2 := 65535;
        Exit;
      end;
      if InnerArg = 1300 then
      begin
        GetClosRes2 := 3;
        Exit;
      end;
      if InnerArg = 1301 then
      begin
        GetClosRes2 := 2;
        Exit;
      end;
      if InnerArg = 1400 then
      begin
        GetClosRes2 := 65534;
        Exit;
      end;
      if InnerArg = 1500 then
      begin
        GetClosRes2 := 0;
        Exit;
      end;
      if InnerArg = 1501 then
      begin
        GetClosRes2 := 0;
        Exit;
      end;
      if InnerArg = 1502 then
      begin
        GetClosRes2 := 65281;
        Exit;
      end;
      if InnerArg = 10000 then
      begin
        GetClosRes2 := 1;
      end;
    end;
  end;

  {$F+}
  function ClosRes2SetReset(var InnerArg: OpenString): Byte;
  var
    Value15: Byte;
    Temp35: TByteArray2;
    Value16: Byte;
    Temp36: TByteArray3;
    TextBuf4: String;
    Value17: Byte;
    Temp37: TByteArray1;
    Num7: Word absolute Temp36;
    Value18: Byte absolute Temp35;
    Value19: Byte absolute TextBuf4;
    Temp38: TFields absolute TextBuf4;
    Value20: Byte absolute Temp36;
    Value21: Byte absolute InnerArg;
    Temp39: TItems absolute InnerArg;
  begin
    Num7 := 0;
    if ObjeTyp5GetObjeTyp5(PByte(Addr7)^)<>#0#0#0#0#0'###STACKEMPTY###' then
    begin
      InnerArg := GetObjeTyp5(PByte(Addr7)^);
    end
    else if Value3 = 0 then
    begin
      Value21 := 0;
      while (Byte(Eof(Temp9)) = 0) and (Value21 = 0) do               { Check for the end of the file. }
      begin
        Inc(Total3);
        ReadLn(Temp9, InnerArg);
        if IOResult <> 0 then
        begin
          ClosRes2SetReset := 255;
          Exit;
        end;
        {$I+}if (Byte(Eof(Temp9)) <> 0) and (ObjeTyp5GetObjeTyp5(PByte(Addr)^)<>#0#0#0#0#0'###STACKEMPTY###') then
        begin
          Close(Temp9);                                               { Release the file handle. }
          TextBuf4 := GetObjeTyp5(PByte(Addr)^);
          Temp2 := StriMessGetStriMess29(TextBuf4, 1);
          Assign(Temp9, Temp2);
          {$I-}Reset(Temp9);
          if IOResult <> 0 then
          begin
            ClosRes2SetReset := 254;
            Exit;
          end;
          FileTextGetFileText5(Value14, StriMessGetStriMess5(StriMessGetStriMess29(TextBuf4, 3)));
          Total3 := StriMessGetStriMess5(StriMessGetStriMess29(TextBuf4, 2));
        end;
        Value15 := 1;
        Value18 := 0;
        while (Value15 <= Value21) and ((Temp39[Value15] <> 37) or (Value18 <> 0)) do
        begin
          if Temp39[Value15] = 34 then
          begin
            Value18 := (Value18 + 1) mod 2;
          end;
          Inc(Value15);
        end;
        if Temp39[Value15] = 37 then
        begin
          Delete(InnerArg, Value15, 255);                             { Remove characters from the string. }
        end;
        InnerArg := StriMessGetStriMess19(StriMessGetStriMess18(InnerArg, [9, 32]), [9, 32]);
        Value16 := Pos(' ', InnerArg);
        Value15 := 1;
        Value18 := 0;
        while Value15 <= Value21 do
        begin
          if Temp39[Value15] = 34 then
          begin
            Value18 := (Value18 + 1) mod 2;
          end;
          if Value18 = 0 then
          begin
            Temp39[Value15] := StriHelpGetStriHelp10(Temp39[Value15]);
          end;
          case Temp39[Value15] of
            9, 32:
              begin
                if (Value18 = 0) and (Value15 <> Value16) then
                begin
                  while Temp39[Value15] in [9, 32] do
                  begin
                    Delete(InnerArg, Value15, 1);                     { Remove characters from the string. }
                  end;
                  Dec(Value15);
                end;
              end;
          end;
          if (Value18 = 0) and (Temp39[Value15] = 44) then
          begin
            Temp39[Value15] := 32;
          end;
          Inc(Value15);
        end;
      end;
      if Value18 = 1 then
      begin
        Num7 := 2;
      end;
      Value15 := 1;
      while (Value15 < Value21) and (Temp39[Value15] in [48..57, 65..90, 95]) do
      begin
        Inc(Value15);
      end;
      TextBuf4 := StriMessGetStriMess29(InnerArg, 1);
      if (TextBuf4='REM') or (Value19 <> 0) and (Temp38.v = 59) then
      begin
        Value21 := 0;
        Value19 := 0;
      end;
      if Integer(Pos('(', TextBuf4)) > 0 then                         { Locate the text in the string. }
      begin
        Value15 := Pos('(', InnerArg);
        if Temp39[Value15 + 1] = 41 then
        begin
          Insert('0', InnerArg, Value15 + 1);
        end;
        InnerArg := 'SET CNUFYTPME='+InnerArg;
      end;
      if TextBuf4='INCLUDE' then
      begin
        UpdateObjeTyp5(Temp2+' '+StriMessGetStriMess2(Total3)+' '+StriMessGetStriMess2(FileTextGetFileText7(Value14)),
  PByte(Addr)^);
        {$I+}Close(Temp9);
        Total3 := 1;
        WriteLn('Include '+DosUti17GetDosUti17(InnerArg, 2));         { Finish the output line. }
        Assign(Temp9, DosUti17GetDosUti17(InnerArg, 2));
        {$I-}Reset(Temp9);
        if IOResult <> 0 then
        begin
          Assign(Temp9, SeleArea2+DosUti17GetDosUti17(InnerArg, 2));
          Reset(Temp9);
          if IOResult <> 0 then
          begin
            ClosRes2SetReset := 254;
            Exit;
          end;
        end;
        {$I+}ReadLn(Temp9, InnerArg);
      end;
      if TextBuf4='FUNCTION' then
      begin
        TextBuf4 := GetDosUti17(InnerArg);
        if Value19 = 0 then
        begin
          Value17 := 0;
        end
        else
        begin
          Value17 := Length(StriMessGetStriMess12(TextBuf4, [0..31, 33..255])) + 1;
        end;
        { Locate the text in the string. }
        Temp33 := Copy(InnerArg, 10, Pos('(', InnerArg) - 10)+'{'+StriMessGetStriMess2(Value17)+'}';
        InnerArg := ':$FUNC_'+Temp8;
        if Value17 > 0 then
        begin
          UpdateObjeTyp5(TextBuf4, PByte(Addr2)^);
          Value3 := Value17 + 100;
        end;
        UpdateObjeTyp5(InnerArg, PByte(Addr7)^);
        InnerArg := 'GOTO $FUNCEND_'+Temp8;
        UpdateObjeTyp5(':$FUNCEND_'+Temp8, PByte(Addr3)^);
      end
      else if TextBuf4='ENDFUNC' then
      begin
        if Length(DosUti17GetDosUti17(InnerArg, 2)) = 0 then
        begin
          InnerArg := InnerArg+' 0';
        end;
        InnerArg := 'CALCPUSH '+DosUti17GetDosUti17(InnerArg, 2);
        UpdateObjeTyp5(GetObjeTyp5(PByte(Addr3)^), PByte(Addr7)^);
        UpdateObjeTyp5('RETURN', PByte(Addr7)^);
        Value4 := 0;
      end
      else if TextBuf4='REPEAT' then
      begin
        Inc(Total4);
        InnerArg := ':$REPEAT'+StriMessGetStriMess2(Total4);
        UpdateObjeTyp5(Copy(InnerArg, 2, 255), PByte(Addr3)^);
      end
      else if TextBuf4='UNTIL' then
      begin
        InnerArg := 'IF 0=('+StriMessGetStriMess16(StriMessGetStriMess30(InnerArg, 1))+')';
        Value3 := 1;
      end
      else if TextBuf4='FOR' then
      begin
        Inc(Total4);
        UpdateObjeTyp5('$FOR'+StriMessGetStriMess2(Total4), PByte(Addr3)^);
        InnerArg := Copy(InnerArg, Pos(' ', InnerArg) + 1, 255);      { Locate the text in the string. }
        UpdateObjeTyp5(InnerArg, PByte(Addr2)^);
        InnerArg := 'SET '+DosUti17GetDosUti17(InnerArg, 1)+'='+DosUti17GetDosUti17(InnerArg, 2);
        UpdateObjeTyp5(':'+ObjeTyp5GetObjeTyp5(PByte(Addr3)^), PByte(Addr7)^);
      end
      else if TextBuf4='NEXT' then
      begin
        TextBuf4 := ObjeTyp5GetObjeTyp5(PByte(Addr2)^);
        InnerArg := 'SET '+DosUti17GetDosUti17(TextBuf4, 1)+'='+DosUti17GetDosUti17(TextBuf4, 1)+'+'+DosUti17GetDosUti17(
  TextBuf4, 4);
        Value3 := 11;
      end
      else if TextBuf4='WHILE' then
      begin
        UpdateObjeTyp5(Copy(InnerArg, Pos(' ', InnerArg) + 1, 255), PByte(Addr2)^);
        Inc(Total4);
        InnerArg := ':$WHILE'+StriMessGetStriMess2(Total4);
        UpdateObjeTyp5(Copy(InnerArg, 2, 255), PByte(Addr3)^);
        Value3 := 20;
      end
      else if TextBuf4='ENDWHILE' then
      begin
        TextBuf4 := GetObjeTyp5(PByte(Addr3)^);
        InnerArg := 'GOTO '+GetObjeTyp5(PByte(Addr3)^);
        UpdateObjeTyp5(TextBuf4, PByte(Addr3)^);
        Value3 := 22;
      end;
    end
    else if Value3 >= 200 then
    begin
      if Value3 > 201 then
      begin
        InnerArg := 'CALCPUSH '+GetObjeTyp5(PByte(Addr2)^);
      end
      else if Value3 = 201 then
      begin
        InnerArg := 'GOSUB '+GetObjeTyp5(PByte(Addr2)^);
      end
      else if Value3 = 200 then
      begin
        InnerArg := 'CALCPOPTRASH';
        Value3 := 1;
      end;
      Dec(Value3);
    end
    else if Value3 >= 100 then
    begin
      InnerArg := 'CALCPOP '+DosUti17GetDosUti17(ObjeTyp5GetObjeTyp5(PByte(Addr2)^), Value3 - 100);
      Dec(Value3);
      if Value3 = 100 then
      begin
        GetObjeTyp5(PByte(Addr2)^);
        Value3 := 0;
      end;
    end
    else
    begin
      case Value3 of
        1:
          begin
            InnerArg := 'GOTO '+GetObjeTyp5(PByte(Addr3)^);
            Value3 := 2;
          end;
        2:
          begin
            InnerArg := 'ENDIF';
            Value3 := 0;
          end;
        11:
          begin
            TextBuf4 := GetObjeTyp5(PByte(Addr2)^);
            if DosUti17GetDosUti17(TextBuf4, 5)='DOWN' then
            begin
              InnerArg := '<';
            end
            else
            begin
              InnerArg := '>';
            end;
            InnerArg := 'IF 0=('+DosUti17GetDosUti17(TextBuf4, 1)+InnerArg+DosUti17GetDosUti17(TextBuf4, 3)+')';
            Value3 := 1;
          end;
        20:
          begin
            InnerArg := 'IF 0=('+DosUti17GetDosUti17(ObjeTyp5GetObjeTyp5(PByte(Addr2)^), 1)+')';
            Value3 := 21;
          end;
        21:
          begin
            Inc(Total4);
            TextBuf4 := '$WHILE'+StriMessGetStriMess2(Total4);
            UpdateObjeTyp5(TextBuf4, PByte(Addr3)^);
            InnerArg := 'GOTO '+TextBuf4;
            Value3 := 2;
          end;
        22:
          begin
            InnerArg := ':'+GetObjeTyp5(PByte(Addr3)^);
            Value3 := 0;
          end;
      end;
    end;
    { Check for the end of the file. }
    if (Byte(Eof(Temp9)) <> 0) and (Num7 = 0) and (Value21 = 0) then
    begin
      Num7 := 1;
    end;
    ClosRes2SetReset := Value20;
  end;

  {$F+}
  function ClosRes2WriteClose(InnerArg: String): Byte;
  var
    Temp40: TStr79;
    Temp41: TFile;
    Temp42: TByteArray48;
    Temp43: TByteArray43 absolute Temp42;
    Temp44: TFields2 absolute Temp42;
    Temp45: TFields3 absolute Temp42;
  begin
    ClosRes2WriteClose := 1;
    Temp40 := StriHelpGetStriHelp3(InnerArg, 'TSC');
    FindFirst(Temp40, 32, SearchRec(Temp43));                         { Start the directory search. }
    if DosStatus = 0 then
    begin
      FindFirst(InnerArg, 32, SearchRec(Temp43));
      if DosStatus <> 0 then
      begin
        ClosRes2WriteClose := 0;
      end
      else
      begin
        Assign(Temp41, Temp40);                                       { Associate the file with its DOS name. }
        {$I-}Reset(Temp41, 1);
        if IOResult = 0 then
        begin
          BlockRead(Temp41, Value5, 484, Num3);
          KeysArea22 := IOResult;
          Close(Temp41);
          KeysArea22 := IOResult;
          if (Num3 <> 484) or (KeysArea22 <> 0) then
          begin
            Exit;
          end;
          if (Temp44.v<>Total) or (Temp45.v<>Total2) then
          begin
            Exit;
          end;
          ClosRes2WriteClose := 0;
        end;
      end;
    end;
  end;

begin
  ClosRes2GetClosRes2 := 0;
  Temp2 := StriHelpGetStriHelp3(Arg, 'TSL');
  if ClosRes2WriteClose(Temp2) <> 0 then
  begin
    Assign(Temp9, Temp2);                                             { Associate the file with its DOS name. }
    {$I+}WriteLn('Compiling '+Temp2);
    Addr8 := nil;
    {$I-}Reset(Temp9);
    if IOResult <> 0 then
    begin
      ClosRes2GetClosRes2 := 254;
    end
    else
    begin
      Total5 := Longint(New(PObjeTyp5Object, InitObjeTyp5));
      Total6 := Longint(New(PObjeTypeObject, InitObjeType));
      Total7 := Longint(New(PObjeTyp5Object, InitObjeTyp5));
      Total8 := Longint(New(PObjeTyp5Object, InitObjeTyp5));
      Total9 := Longint(New(PObjeTyp5Object, InitObjeTyp5));
      Total10 := Longint(New(PObjeTyp2Object, InitObjeTyp2));
      Total11 := Longint(New(PObjeTyp5Object, InitObjeTyp5));
      Addr9 := nil;
      Addr10 := nil;
      Value3 := 0;
      Value4 := 0;
      FillChar(Value5, 484, 0);                                       { Initialise the work area. }
      FindFirst(Temp2, 32, SearchRec(Temp15));
      Total2 := Temp16.v;
      Total := Temp17.v;
      Assign(Temp, StriHelpGetStriHelp3(Arg, 'TSC'));
      Rewrite(Temp, 1);
      TextBuf := 'Terminate script file'#13#10#7#26;
      Move(Mem[SSeg: Ofs(Temp18.v)], Value5, Value6);
      Temp19 := 'BBC';
      {$I+}BlockWrite(Temp, Value5, 484);
      repeat
        Num := ClosRes2SetReset(TextBuf);
        if ((Num = 0) or (Num = 1)) and (Value6 <> 0) then
        begin
          Num4 := ClosRes2CloseClose(StriMessGetStriMess29(TextBuf, 1));
          if Num4 = 10 then
          begin
            Insert(' ', TextBuf, 2);                                  { Insert the text at the requested position. }
            TextBuf := StriHelpGetStriHelp12(TextBuf);
          end
          else if (Num4 <> 54) and (Num4 = 55) then
          begin
          end;
          TextBuf := StriMessGetStriMess16(StriMessGetStriMess30(TextBuf, 1));
          Num2 := GetClosRes2(Num4);
          if Num4 = 65535 then
          begin
            WriteLn('Unknown command in line ', Total3);              { Finish the output line. }
            Num := 65535;
          end
          else if Num4 = 10000 then
          begin
            if Value7 < 5 then
            begin
              Inc(Value7);
              Temp20[Value7] := Copy(DosUti17GetDosUti174(TextBuf), 1, 50);
            end
            else
            begin
              Num := 9;
            end;
          end
          else
          begin
            if (Num4 <> 10) and (Num4 <> 52) and (Num4 <> 51) then
            begin
              Value8 := Value2;
              Temp21.v := Value;
              BlockWrite(Temp, Value8, 2);                            { Write the buffered data. }
            end;
            if DosUti17GetDosUti172(TextBuf, Num2, 32) = 0 then
            begin
              Num := 3;
            end
            else if Num2 = 0 then
            begin
              if Num4 = 52 then
              begin
                TextBuf3 := GetObjeTyp5(PByte(Addr4)^);
                if TextBuf3=#0#0#0#0#0'###STACKEMPTY###' then
                begin
                  Num := 5;
                end
                else
                begin
                  UpdateObjeTyp2(TextBuf3, FilePos(Temp), PByte(Addr6)^);
                end;
              end
              else if Num4 = 51 then
              begin
                Inc(Total12);
                Temp22 := #255#0#0#255+StriMessGetStriMess2(Total12);
                Num4 := 54;
                BlockWrite(Temp, Value2, 2);                          { Write the buffered data. }
                Value8 := 4;
                BlockWrite(Temp, Value8, 1);
                Total13 := ClearObjeTyp2(Temp10, Total3, FilePos(Temp), PByte(Addr6)^);
                BlockWrite(Temp, Value9, 4);
                Value8 := 0;
                Temp21.v := 0;
                BlockWrite(Temp, Value8, 2);
                TextBuf3 := GetObjeTyp5(PByte(Addr4)^);
                if TextBuf3=#0#0#0#0#0'###STACKEMPTY###' then
                begin
                  Num := 7;
                end
                else
                begin
                  UpdateObjeTyp2(TextBuf3, FilePos(Temp), PByte(Addr6)^);
                end;
                UpdateObjeTyp5(Temp10, PByte(Addr4)^);
              end
              else
              begin
                Value8 := 0;
                BlockWrite(Temp, Value8, 1);                          { Write the buffered data. }
              end;
            end
            else if Num2 <> 0 then
            begin
              if Num4 = 10 then
              begin
                UpdateObjeTyp2(DosUti17GetDosUti17(TextBuf, 1), FilePos(Temp), PByte(Addr6)^);
              end
              else if (Num4 = 54) or (Num4 = 55) then
              begin
                Value8 := 4;
                BlockWrite(Temp, Value8, 1);                          { Write the buffered data. }
                Total13 := ClearObjeTyp2(DosUti17GetDosUti17(TextBuf, 1), Total3, FilePos(Temp), PByte(Addr6)^);
                BlockWrite(Temp, Value9, 4);
                Value8 := 0;
                Temp21.v := 0;
                BlockWrite(Temp, Value8, 2);
              end
              else
              begin
                if Num4 = 53 then
                begin
                  Num3 := Pos('=', TextBuf);                          { Locate the text in the string. }
                  Delete(TextBuf, Num3, 1);
                  Insert(':=', TextBuf, Num3);
                end
                else if (Num4 = 400) or (Num4 = 402) or (Num4 = 403) or (Num4 = 405) then
                begin
                  TextBuf := TextBuf+':=';
                end;
                if Num4 = 20001 then
                begin
                  Value8 := 4;
                  Temp21.v := 5;
                  Num5 := ObjeTypeGetObjeType3(TextBuf, PByte(Addr5)^);
                  Move(Value10, Temp23.v, 2);                         { Copy the data to the destination. }
                  Temp24.v := 0;
                  BlockWrite(Temp, Temp21.v, Value8);
                end
                else
                begin
                  Num3 := 1;
                  repeat
                    TextBuf3 := DosUti17GetDosUti17(TextBuf, Value11);
                    if ((Num = 0) or (Num = 1)) and (Value8 <> 0) then
                    begin
                      if ObjeTypeWriteError2(TextBuf3, TextBuf2, Addr6, PByte(Addr5)^) = 0 then
                      begin
                        BlockWrite(Temp, Temp25.v, Value12);          { Write the buffered data. }
                      end;
                      Num := PFields(Addr5)^.v;
                    end;
                    Inc(Num3);
                  until Value8 = 0;
                end;
                if Num4 = 50 then
                begin
                  Inc(Total12);
                  Temp22 := '$IF'+StriMessGetStriMess2(Total12);
                  UpdateObjeTyp5(Temp10, PByte(Addr4)^);
                  Value8 := 0;
                  BlockWrite(Temp, Value8, 1);                        { Write the buffered data. }
                  Num4 := 54;
                  BlockWrite(Temp, Value2, 2);
                  Value8 := 4;
                  BlockWrite(Temp, Value8, 1);
                  Total13 := ClearObjeTyp2(Temp10, Total3, FilePos(Temp), PByte(Addr6)^);
                  BlockWrite(Temp, Value9, 4);
                  Value8 := 0;
                  Temp21.v := 0;
                  BlockWrite(Temp, Value8, 2);
                end
                else
                begin
                  Value8 := 0;
                  BlockWrite(Temp, Value8, 1);                        { Write the buffered data. }
                end;
              end;
            end;
          end;
        end;
      until Num <> 0;
      TextBuf3 := GetObjeTyp5(PByte(Addr4)^);
      if TextBuf3<>#0#0#0#0#0'###STACKEMPTY###' then
      begin
        Num := 6;
      end;
      if Num = 1 then
      begin
        Num := Word(WriteLine(Value13, PByte(Addr6)^));
      end;
      Num6 := ObjeTypeGetObjeType2(PByte(Addr5)^);
      {$I-}Seek(Temp, 0);
      BlockWrite(Temp, Value5, 484);                                  { Write the buffered data. }
      Close(Temp);
      if IOResult = 0 then
      begin
      end;
      Close(Temp9);
      if IOResult = 0 then
      begin
      end;
      {$I+}WriteLn(ReadError(Num));
      if (Num <> 1) and (Num <> 4) then
      begin
        if Num <> 254 then
        begin
          WriteLn('Error in line ', Total3);                          { Finish the output line. }
        end;
        ClosRes2GetClosRes2 := 1;
      end;
      Dispose(Temp26, DoneObjeTyp5);
      Dispose(Temp27, DoneObjeTyp2);
      Dispose(Temp28, DoneObjeTyp5);
      Dispose(Temp29, DoneObjeTyp5);
      Dispose(Temp30, DoneObjeTyp5);
      Dispose(Temp31, DoneObjeType);
      Dispose(Temp32, DoneObjeTyp5);                                  { Release the heap storage. }
    end;
  end;
end;

end.
