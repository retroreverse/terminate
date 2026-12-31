{ Time and error handling. }
{$G+,A+}
unit TimeErro;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti29, AsynPro9, TermKeys, SessTime, DosUti21, DosUti24, ColoSele, DosUti28,
  WritRese, StriMess, StriHelp;
type
  TItems = array[1..65000] of Byte;
  PFields = ^TItems;
  TItem = record v: Byte; x: array[1..25] of Byte end;
  TItems2 = array[1..2499] of TItem;
  TItems3 = array[1..2499] of TStr25;
  TView = record case Byte of 0: (FieldValue: Byte);
    1: (Filler: array[1..1] of Byte; FieldData: TItems2);
    2: (Filler2: array[1..1] of Byte; FieldData2: TItems3) end;
  PFields2 = ^TView;
  TItems4 = array[0..64990] of Byte;
  TItems5 = array[0..64999] of Byte;
  TItems6 = array[0..293] of TStr220;
  TItems7 = array[0..64930] of Byte;
  TItem2 = record v: Word; x: array[1..219] of Byte end;
  TItems8 = array[0..293] of TItem2;
  TItems9 = array[0..64902] of Byte;
  TView2 = record case Byte of 0: (FieldCount: Longint);
    1: (Filler: array[1..4] of Byte; FieldWord: Word);
    2: (Filler2: array[1..6] of Byte; FieldWord2: Word);
    3: (Filler3: array[1..8] of Byte; FieldWord3: Word);
    4: (Filler4: array[1..9] of Byte; FieldData3: TItems4);
    5: (Filler5: array[1..69] of Byte; FieldData4: TItems7);
    6: (Filler6: array[1..90] of Byte; FieldWord4: Word);
    7: (Filler7: array[1..92] of Byte; FieldWord5: Word);
    8: (Filler8: array[1..94] of Byte; FieldWord6: Word);
    9: (Filler9: array[1..96] of Byte; FieldWord7: Word);
    10: (Filler10: array[1..97] of Byte; FieldData5: TItems9);
    11: (Filler11: array[1..114] of Byte; FieldWord8: Word) end;
  PByte = ^Byte;
  TFields = record x: array[1..1] of Byte; v: TStr25 end;
  PFields3 = ^TFields;
  TFields2 = record x: array[1..1] of Byte; v: String end;
  PFields4 = ^TFields2;
  TItem3 = record v: TByteArray8; x: array[1..213] of Byte end;
  TItems10 = array[0..293] of TItem3;
  TItem4 = record v: Byte; x: array[1..220] of Byte end;
  TItems11 = array[0..293] of TItem4;
  TFields3 = record x: array[1..1] of Byte; v: TItems3 end;
  PFields5 = ^TFields3;
  TItems12 = array[0..16249] of TStr3;
  TItem5 = record v: Byte; x: array[1..59] of Byte end;
  TItems13 = array[0..1082] of TItem5;
var
  ClosArea30Ptr: Pointer absolute ClosArea30;
  LogCArea2Text: String absolute LogCArea2;
  WritArea38Index: Integer absolute WritArea38;
  CostArea82Value: Byte absolute CostArea82;
  WritArea15Ptr: Pointer absolute WritArea15;
  SetuArea9Index: Integer absolute SetuArea9;
  DownArea23Text: String absolute DownArea23;
  DownArea51Value: Byte absolute DownArea51;
  TimeArea14View: TByteArray12 absolute TimeArea14;
  WritArea39Word: Word absolute WritArea39;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  DownArea21Word: Word absolute DownArea21;
  DialArea25Text: String absolute DialArea25;
  WritArea103Text: String absolute WritArea103;
  LogCArea2View: TItems5 absolute LogCArea2;
  CostArea46View: TItems6 absolute CostArea46;
  ModeArea71View3: TItems8 absolute ModeArea71;
  ImpoArea11View: TItems8 absolute ImpoArea11;
  ImpoArea12View: TItems8 absolute ImpoArea12;
  ImpoArea13View: TItems8 absolute ImpoArea13;
  ModeArea71View: TItems10 absolute ModeArea71;
  CostArea46View2: TItems11 absolute CostArea46;
  MonthAbbrevView: TItems12 absolute MonthAbbrev;
  CostArea63View: TItems13 absolute CostArea63;
procedure WriteTimeErro(Arg: String);
function GetTimeErro(Arg: Byte): String;
procedure UpdateTimeErro;
function TimeErroGetTimeErro(var Arg2; var Arg3; var Arg4; var Arg5; var Arg6; var Arg7; Arg8: Word; var Arg): Byte;
implementation

{$F+}
procedure WriteTimeErro(Arg: String);
var
  Value: Byte absolute Arg;
begin
  if Value <> 0 then
  begin
    CostArea99 := CostArea21;
    Arg := StriMessGetStriMess13(Arg, [95], 32);
    WritReseUpdateWritRese(Arg);
    { Finish the output line. }
    WriteLn(#13+ReadDateDosUti28+' '+DosUti28ReadTimeDosUti282+' '+Arg);
    CostArea99 := CostArea22;
  end;
end;

{$F+}
function GetTimeErro(Arg: Byte): String;
var
  Temp: String;
  Value2: Byte absolute Temp;
begin
  Value2 := 0;
  Inc(WritArea38);
  while (PFields(SessArea2)^[WritArea38] <> Arg) and (WritArea38 <= TimeArea4) do
  begin
    if Value2 < 255 then
    begin
      Temp := Temp+Chr(PFields(SessArea2)^[WritArea38]);
    end;
    Inc(WritArea38);
    if (PFields(SessArea2)^[WritArea38] = Arg) and (PFields(SessArea2)^[WritArea38 + 1] = Arg) then
    begin
      if Value2 < 255 then
      begin
        Temp := Temp+Chr(Arg);
      end;
      Inc(WritArea38, 2);
    end;
  end;
  Inc(WritArea38);
  GetTimeErro := StriMessGetStriMess40(Temp);
end;

{$F+}
procedure UpdateTimeErro;
var
  Temp: TByteArray256;
  Value2: Byte absolute Temp;
begin
  Value2 := 0;
  Inc(WritArea38);
  while not (PFields(SessArea2)^[WritArea38] in [0, 125]) do
  begin
    with PFields2(ClosArea30Ptr)^ do
    begin
      if FieldValue < 20 then
      begin
        Inc(FieldValue);
        while not (PFields(SessArea2)^[WritArea38] in [0, 32, 64, 125]) do
        begin
          if FieldData[FieldValue].v < 25 then
          begin
            FieldData2[FieldValue] := FieldData2[FieldValue]+Chr(PFields(
SessArea2)^[WritArea38]);
          end;
          Inc(WritArea38);
        end;
        if PFields(SessArea2)^[WritArea38] = 64 then
        begin
          while not (PFields(SessArea2)^[WritArea38] in [0, 32, 125]) do
          begin
            Inc(WritArea38);
          end;
        end;
      end;
    end;
    if PFields(SessArea2)^[WritArea38] <> 125 then
    begin
      Inc(WritArea38);
    end;
  end;
  Inc(WritArea38);
end;

{$F+}
function TimeErroGetTimeErro(var Arg2; var Arg3; var Arg4; var Arg5; var Arg6; var Arg7; Arg8: Word; var Arg): Byte;
label Branch, Branch2, Branch3, Branch4, Branch5, Branch6, Branch7;
var
  Value3: Byte;
  Temp2: TStr11;
  Dispatch23: TStr81;
  Num: Word;
  Value4: Byte;
  Dispatch24: Byte;
  Num2: Word;
  Dispatch25: Word;
  Num3: Word;
  Dispatch26: Word;
  Value5: Byte;
  Dispatch27: TByteArray3;
  Temp3: TByteArray14;
  Dispatch35: TByteArray18;
  Num4: Word;
  Dispatch36: Word;
  Num5: Word;
  Temp4: TCharArray20;
  Temp5: TCharArray60;
  Num6: Word;
  Num7: Word;
  Num8: Word;
  Temp6: TByteArray4;
  vEb: Byte absolute Temp2;
  Value6: Byte absolute Temp6;
  Num9: Word absolute Dispatch24;
  Num10: Word absolute Dispatch27;
  Num11: Word absolute Dispatch35;
  Num12: Word absolute Temp3;
  vECb: Byte absolute Num8;
  Temp7: TStr10 absolute Temp2;
  Temp8: TStr80 absolute Dispatch23;
  Value7: Byte absolute Num;
  Temp9: TView2 absolute Temp6;
  {$F+}
  procedure TimeErroClearTime;
  begin
    FillChar(Value6, 130, 0);                                         { Initialise the work area. }
    with Temp9 do
    begin
      FieldCount := 65647;
      FieldWord := 255;
      FieldWord2 := Word(StriMessGetStriMess5(Copy(KeysArea4, 1, 2)));
      FieldWord3 := Word(StriMessGetStriMess5(Copy(KeysArea4, Pos('.', KeysArea4) + 1, 2)));
      LogCArea2Text := StriMessGetStriMess37(#203#138'/]'#225#22#228'QZ'#235#2'J'#199#29#176#29#255']'#225#172#246, 169,
  -1161945757);
      for WritArea38 := 1 to LogCArea2 do
      begin
        FieldData3[WritArea38] := LogCArea2View[WritArea38];
      end;
      LogCArea2Text := CostArea46View[ClosArea113];
      Delete(LogCArea2Text, 20, 255);                                 { Remove characters from the string. }
      for WritArea38 := 1 to LogCArea2 do
      begin
        FieldData4[WritArea38] := LogCArea2View[WritArea38];
      end;
      FieldWord4 := ModeArea71View3[ClosArea113].v;
      FieldWord5 := ImpoArea11View[ClosArea113].v;
      FieldWord6 := ImpoArea12View[ClosArea113].v;
      FieldWord7 := ImpoArea13View[ClosArea113].v;
      for WritArea38 := 1 to Byte(Arg7) do
      begin
        FieldData5[WritArea38] := TItems5(Arg7)[WritArea38];
      end;
      if (CostArea66 <> 0) and (ConnArea17>2400) then
      begin
        FieldWord8 := 8;
        Byte(Arg5) := 10;
      end
      else
      begin
        FieldWord8 := 4;
        Byte(Arg5) := 6;
      end;
    end;
    Num9 := 0;
    FaxCArea26(WritArea15, 31);
    for WritArea38Index := 0 to 127 do
    begin
      Num9 := AsynPro9GetAsynPro92(Mem[Seg(Value6): Ofs(Value6) + WritArea38], Num9);
      FaxCArea26(WritArea15, Mem[Seg(Value6): Ofs(Value6) + WritArea38]);
    end;
    Num9 := AsynPro9GetAsynPro92(0, Num9);
    Num9 := AsynPro9GetAsynPro92(0, Num9);
    FaxCArea26(WritArea15, Value4);
    FaxCArea26(WritArea15, Dispatch24);
  end;

begin
  ClosArea31 := 0;
  TimeArea := 0;
  TimeErroGetTimeErro := 0;
  Byte(Arg2) := 0;
  Byte(Arg3) := 0;
  Pointer(Arg) := nil;
  Num := 0;
  DosUti28ReadTimeDosUti28(8);
  while (ClosArea157(WritArea15) = 0) and (DosUti24GetDosUti249(WritArea15) <> 0) and (DosUti28GetDosUti28(8)<5) do
  begin
    FaxCArea26(WritArea15, 13);
    UpdateDosUti28(25);
  end;
  ClosArea72 := SessTimeGetSessTime(vEb, 4);
  if DosUti24GetDosUti249(WritArea15) <> 0 then
  begin
    { Extract the required part of the string. }
    if (Copy(Temp2, 1, 2)<>'**') and (CostArea82Value = 0) or (CostArea82Value = 2) then
    begin
      FaxCArea26(WritArea15, 241);
      DosUti28ReadTimeDosUti28(8);
      FidoArea4 := 0;
      repeat
        GetWritRese(FidoArea4);
      until (DosUti24GetDosUti249(WritArea15) = 0) or (DosUti28GetDosUti28(8)>=5) or (FidoArea4 = 5);
      if (DosUti28GetDosUti28(8)>=5) or (DosUti24GetDosUti249(WritArea15) = 0) then
      begin
        WriteTimeErro('No response, aborting');
        goto Branch7;
      end;
      if FidoArea4 <> 5 then
      begin
        WriteTimeErro('Bad response, aborting');
        goto Branch7;
      end;
      Value3 := 0;
      FidoArea4 := 0;
      repeat
        WriteTimeErro('Yoohoo');
        TimeErroClearTime;
        DosUti28ReadTimeDosUti28(8);
        while (ClosArea157(WritArea15) = 0) and (DosUti24GetDosUti249(WritArea15) <> 0) and (DosUti28GetDosUti28(8)<5) do
        begin
        end;
        Inc(Value3);
        GetWritRese(FidoArea4);
      until (Value3 > 3) or (DosUti24GetDosUti249(WritArea15) = 0) or (FidoArea4 = 6);
      if Value3 > 3 then
      begin
        goto Branch7;
      end;
      DosUti28ReadTimeDosUti28(8);
      repeat
        GetWritRese(FidoArea4);
      until (DosUti24GetDosUti249(WritArea15) = 0) or (DosUti28GetDosUti28(8)>5) or (FidoArea4 = 241);
      if FidoArea4 <> 241 then
      begin
        goto Branch7;
      end;
      FaxCArea26(WritArea15, 5);
      Value3 := 0;
      while True do
      begin
        DosUti28ReadTimeDosUti28(8);
        repeat
          GetWritRese(FidoArea4);
        until (DosUti24GetDosUti249(WritArea15) = 0) or (DosUti28GetDosUti28(8)>5) or (FidoArea4 = 31);
        if FidoArea4 <> 31 then
        begin
          goto Branch7;
        end;
        WriteTimeErro('2U2');
        DosUti28ReadTimeDosUti28(8);
        for WritArea38Index := 0 to 129 do
        begin
          while (GetWritRese(FidoArea4) = 0) and (DosUti24GetDosUti249(WritArea15) <> 0) and (DosUti28GetDosUti28(8)<10)
  do
          begin
          end;
          Mem[SSeg: Ofs(Value6) + WritArea38] := FidoArea4;
          if (DosUti24GetDosUti249(WritArea15) = 0) or (DosUti28GetDosUti28(8)>10) then
          begin
            WritArea38 := 127;
          end;
        end;
        Num9 := 0;
        for WritArea38Index := 0 to 127 do
        begin
          Num9 := AsynPro9GetAsynPro92(Mem[SSeg: Ofs(Value6) + WritArea38], Num9);
        end;
        Num9 := AsynPro9GetAsynPro92(0, Num9);
        Num9 := AsynPro9GetAsynPro92(0, Num9);
        if Swap(Num10) = Num9 then
        begin
          FaxCArea26(WritArea15, 6);
          PByte(ClosArea30Ptr)^ := 1;
          PFields3(ClosArea30Ptr)^.v := StriMessGetStriMess2(Num5)+':'+StriMessGetStriMess2(Dispatch36)+'/'+
  StriMessGetStriMess2(Num4);
          if Num11 <> 0 then
          begin
            PFields3(ClosArea30Ptr)^.v := PFields4(ClosArea30Ptr)^.v+'.'+StriMessGetStriMess2(Num11);
          end;
          if Num12 and 32768 <> 32768 then
          begin
            Byte(Arg3) := 1;
            WriteTimeErro('Remote requested to hold filerequests');
          end;
          WriteTimeErro('Productcode: '+DosUti29GetDosUti293(vECb)+', Version: '+StriMessGetStriMess2(Num7)+'.'+
  StriMessGetStriMess2(Num6));
          Num := Num8;
          LogCArea2Text := Temp5;
          Delete(LogCArea2Text, Pos(#0, LogCArea2Text), 255);         { Remove characters from the string. }
          WriteTimeErro('System: '+LogCArea2Text);
          LogCArea2Text := Temp4;
          Delete(LogCArea2Text, Pos(#0, LogCArea2Text), 255);
          WriteTimeErro('Sysop: '+LogCArea2Text);
          TimeErroGetTimeErro := 1;
          Break;
        end;
        WriteTimeErro('Bad CRC, retrying');
        FaxCArea26(WritArea15, 63);
        Inc(Value3);
        if Value3 > 4 then
        begin
          goto Branch7;
          Break;
        end;
      end;
    end
    else if CostArea82Value <> 2 then
    begin
      if Temp2<>'**EMSI_REQ' then
      begin
        repeat
          ClosArea72 := SessTimeGetSessTime(vEb, 20);
        until (ClosArea72 = 0) or (Temp2='**EMSI_REQ');
      end;
      if Temp2='**EMSI_REQ' then
      begin
        DosUti24UpdateDosUti249(WritArea15Ptr, '**EMSI_INQC816'#13);
        Value3 := 0;
        DosUti28ReadTimeDosUti28(7);
        Branch:
        WriteTimeErro('Transmitting EMSI handshake');
        TimeArea4 := 0;
        FillChar(PByte(SessArea2)^, 2048, 0);                         { Initialise the work area. }
        UpdateSessTime(StriMessGetStriMess35(#238'P%H*'#244'qw'#184'P'#24#143#240#208'uW'#1#170'h['#151, 444));
        if CostArea81 <> 0 then
        begin
          WritArea38 := ClosArea113;
          UpdateSessTime(TermKeysGetTermKeys9(ModeArea71View[WritArea38].v)+' ');
          for SetuArea9Index := 1 to 12 do
          begin
            if (SetuArea9 <> WritArea38) and (TermKeysGetTermKeys11(ModeArea71View[SetuArea9].v) = 0) then
            begin
              UpdateSessTime(TermKeysGetTermKeys9(ModeArea71View[SetuArea9].v)+' ');
            end;
          end;
          Dec(TimeArea4);
        end
        else
        begin
          UpdateSessTime(TermKeysGetTermKeys9(ModeArea71View[ClosArea113].v));
        end;
        UpdateSessTime('}{'+String(Arg7));
        TermKeysUpdateTermKeys5;
        if CostArea80 <> 0 then
        begin
          DownArea23Text := ',PUA';
        end
        else
        begin
          DownArea23Text := ',NPU';
        end;
        if CostArea66 <> 0 then
        begin
          DownArea51 := 'ZAP,';
        end
        else
        begin
          DownArea51Value := 0;
        end;
        UpdateSessTime('}{8N1'+DownArea23Text+'}{'+DownArea51+'ZMO,ARC,XMA,FNC}{FF}{'+StriMessGetStriMess37(
  #214#187'n'#127#235#141'd'#242#148,
50189, -1161939681)+'}{'+StriMessGetStriMess39(KeysArea4)+'}');
        UpdateSessTime('{'+LogCArea2Text+'}{IDENT}{');
        if SetuArea7 = 187 then
        begin
          UpdateSessTime('['+StriMessGetStriMess39(CostArea69)+']');
        end
        else
        begin
          UpdateSessTime('['+StriMessGetStriMess37(#203#138'/]'#225#22#228'QZ'#235#2'J'#199#29#176#29#255']'#225#172#246,
  169,
-1161945757)+']');
        end;
        if CostArea46View2[ClosArea113].v = 0 then
        begin
          WritArea38 := 1;
        end
        else
        begin
          WritArea38 := ClosArea113;
        end;
        UpdateSessTime('['+StriMessGetStriMess39(PbSeArea348)+']'+'['+StriMessGetStriMess39(CostArea46View[WritArea38])+
  ']'+'['+StriMessGetStriMess39(
CostArea50)+']'+'['+StriMessGetStriMess2(ModeArea8)+']'+'[XA]}');
        GetDate(TimeArea14, FileArea102, TimeArea15, WritArea38);     { Read the system date. }
        GetTime(TimeArea16, TimeArea17, TimeArea18, WritArea38);
        PackTime(DateTime(TimeArea14View), WritArea41);
        UpdateSessTime('{TRX#}{['+GetDosUti21(WritArea41)+']}');
        LogCArea2Text := DosUti29GetDosUti292(TimeArea4 - 14);
        for ClosArea71 := 1 to 4 do
        begin
          PFields(SessArea2)^[ClosArea71 + 10] := LogCArea2View[ClosArea71];
        end;
        Num9 := 0;
        for WritArea39Word := 3 to TimeArea4 do
        begin
          Num9 := AsynPro9GetAsynPro92(PFields(SessArea2)^[WritArea39Word], Num9);
        end;
        Num9 := AsynPro9GetAsynPro92(0, Num9);
        Num9 := AsynPro9GetAsynPro92(0, Num9);
        UpdateSessTime(DosUti29GetDosUti292(Num9)+#13);
        for WritArea39Word := 1 to TimeArea4 do
        begin
          FaxCArea26(WritArea15, PFields(SessArea2)^[WritArea39Word]);
        end;
        Inc(Value3);
        if Value3 > 6 then
        begin
          WriteTimeErro('To many retries, terminating');
        end
        else
        begin
          DosUti28ReadTimeDosUti28(8);
          Branch2:
          WritArea39Word := Word(20 - DosUti28GetDosUti28(7));
          if WritArea39Word>60 - DosUti28GetDosUti28(8) then
          begin
            WritArea39Word := Word(60 - DosUti28GetDosUti28(8));
          end;
          if SessTimeGetSessTime(vEb, WritArea39Word) <> 0 then
          begin
            if Temp2='**EMSI_REQ' then
            begin
              goto Branch2;
            end
            else if Temp2='**EMSI_ACK' then
            begin
              goto Branch3;
            end
            else
            begin
              goto Branch;
            end;
          end;
          if LastKey = 27 then                                        { Check the keyboard input. }
          begin
            WriteTimeErro('Aborted');
          end
          else if DosUti24GetDosUti249(WritArea15) = 0 then
          begin
            WriteTimeErro('Carrier lost, possible password error');
          end
          else if DosUti28GetDosUti28(7)>60 then
          begin
            WriteTimeErro('Timeout, terminating');
          end
          else
          begin
            if DosUti28GetDosUti28(8)>20 then
            begin
              goto Branch;
            end;
            Branch3:
            Value3 := 0;
            DosUti28ReadTimeDosUti28(7);
            DosUti28ReadTimeDosUti28(8);
            Branch4:
            while True do
            begin
              Inc(Value3);
              if Value3 > 6 then
              begin
                WriteTimeErro('To many retries, terminating');
                goto Branch7;
              end;
              if Value3 > 1 then
              begin
                WriteTimeErro('Retrying');
                DosUti24UpdateDosUti249(WritArea15Ptr, '**EMSI_NAKEEC3'#13);
              end
              else
              begin
                goto Branch6;
              end;
              Branch5:
              DosUti28ReadTimeDosUti28(7);
              Branch6:
              while True do
              begin
                WritArea39Word := Word(20 - DosUti28GetDosUti28(7));
                if WritArea39Word>60 - DosUti28GetDosUti28(8) then
                begin
                  WritArea39Word := Word(60 - DosUti28GetDosUti28(8));
                end;
                if SessTimeGetSessTime(vEb, WritArea39Word) <> 0 then
                begin
                  if Temp2='**EMSI_HBT' then
                  begin
                    WriteTimeErro('Server requested more time');
                    goto Branch5;
                  end
                  else if Temp2='**EMSI_DAT' then
                  begin
                    Break;
                  end;
                end;
                if LastKey = 27 then                                  { Check the keyboard input. }
                begin
                  WriteTimeErro('Aborted');
                  goto Branch7;
                end;
                if DosUti24GetDosUti249(WritArea15) = 0 then
                begin
                  WriteTimeErro('Carrier lost, possible password error');
                  goto Branch7;
                end;
                if DosUti28GetDosUti28(8)>60 then
                begin
                  WriteTimeErro('Timeout, terminating');
                  goto Branch7;
                end;
                if DosUti28GetDosUti28(7)>20 then
                begin
                  goto Branch4;
                end;
              end;
              WriteTimeErro('Receiving EMSI handshake');
              TimeArea4 := 0;
              FillChar(PByte(SessArea2)^, 2048, 0);                   { Initialise the work area. }
              UpdateSessTime('EMSI_DAT');
              vEb := 0;
              DosUti28ReadTimeDosUti28(7);
              while (vEb < 4) and (DosUti24GetDosUti249(WritArea15) <> 0) and (DosUti28GetDosUti28(7)<20) do
              begin
                if GetWritRese(FidoArea4) <> 0 then
                begin
                  Temp7 := Temp2+Chr(FidoArea4);
                end;
              end;
              WritArea39Word := Word(UppercaseDosUti29(Temp2) + 4);
              UpdateSessTime(Temp2);
              for WritArea38 := 1 to WritArea39Word do
              begin
                while (GetWritRese(FidoArea4) = 0) and (DosUti24GetDosUti249(WritArea15) <> 0) and (DosUti28GetDosUti28(
  7)<20) do
                begin
                end;
                Inc(TimeArea4);
                PFields(SessArea2)^[TimeArea4] := FidoArea4;
                if (DosUti24GetDosUti249(WritArea15) = 0) or (DosUti28GetDosUti28(7)>20) or (TimeArea4 >= 2048) then
                begin
                  WritArea38 := WritArea39Word;
                end;
              end;
              LogCArea2 := 0;
              for WritArea38 := TimeArea4 - 3 to TimeArea4 do
              begin
                LogCArea2Text := LogCArea2Text+Chr(PFields(SessArea2)^[WritArea38]);
              end;
              Num9 := 0;
              for WritArea39Word := 1 to TimeArea4 - 4 do
              begin
                Num9 := AsynPro9GetAsynPro92(PFields(SessArea2)^[WritArea39Word], Num9);
              end;
              Num9 := AsynPro9GetAsynPro92(0, Num9);
              Num9 := AsynPro9GetAsynPro92(0, Num9);
              if Num9=UppercaseDosUti29(LogCArea2Text) then
              begin
                DosUti24UpdateDosUti249(WritArea15Ptr, '**EMSI_ACKA490'#13);
                DosUti24UpdateDosUti249(WritArea15Ptr, '**EMSI_ACKA490'#13);
                Break;
              end
              else
              begin
                WriteTimeErro('CRC-error');
              end;
            end;
            if SetuArea78 <> 0 then
            begin
              SessTimeWriteWrite;
            end;
            WritArea38 := 13;
            while WritArea38 < TimeArea4 do
            begin
              LogCArea2Text := GetTimeErro(125);
              if LogCArea2Text='EMSI' then
              begin
                UpdateTimeErro;
                for DownArea21Word := 1 to PByte(ClosArea30Ptr)^ do
                begin
                  WriteTimeErro(PFields5(ClosArea30Ptr)^.v[DownArea21Word]);
                end;
                LogCArea2Text := GetTimeErro(125);
                LogCArea2Text := GetTimeErro(125)+','+GetTimeErro(125);
                WriteTimeErro(LogCArea2Text);
                LogCArea2Text := LogCArea2Text+',';
                if Pos('ZAP,', LogCArea2Text) <> 0 then               { Locate the text in the string. }
                begin
                  Byte(Arg5) := 10;
                end
                else if Pos('ZMO,', LogCArea2Text) <> 0 then
                begin
                  Byte(Arg5) := 6;
                end
                else
                begin
                  WriteTimeErro('Remote does not support ZedZap or Zmodem');
                  ColoSeleUpdateColoSele;
                  goto Branch7;
                end;
                if Pos('HAT,', LogCArea2Text) <> 0 then               { Locate the text in the string. }
                begin
                  Byte(Arg2) := 1;
                  Byte(Arg3) := 1;
                  WriteTimeErro('Remote requested to hold all traffic');
                end;
                if Pos('HXT,', LogCArea2Text) <> 0 then
                begin
                  Byte(Arg2) := 1;
                  WriteTimeErro('Remote requested to hold compressed mail');
                end;
                if Pos('HRQ,', LogCArea2Text) <> 0 then               { Locate the text in the string. }
                begin
                  Byte(Arg3) := 1;
                  WriteTimeErro('Remote requested to hold filerequests');
                end;
                if Pos('NRQ,', LogCArea2Text) <> 0 then
                begin
                  Byte(Arg3) := 1;
                  WriteTimeErro('Remote says no requests in this event');
                end;
                LogCArea2Text := GetTimeErro(125);
                Num := Word(UppercaseDosUti29(LogCArea2Text));
                Temp8 := '('+LogCArea2Text+') '+GetTimeErro(125);
                if Pos('BBBS', Dispatch23) <> 0 then                  { Locate the text in the string. }
                begin
                  TimeArea := 1;
                end;
                WriteTimeErro(Dispatch23+' '+GetTimeErro(125)+' '+GetTimeErro(125));
              end
              else if LogCArea2Text='IDENT' then
              begin
                Inc(WritArea38);
                WriteTimeErro(GetTimeErro(93));
                WriteTimeErro(GetTimeErro(93));
                WriteTimeErro('Sysop: '+GetTimeErro(93));
                WriteTimeErro('Phone: '+GetTimeErro(93));
                WriteTimeErro('Baud : '+GetTimeErro(93));
                WriteTimeErro('Flags: '+GetTimeErro(93));
                Inc(WritArea38);
                Value5 := 0;
                repeat
                  LogCArea2Text := StriHelpGetStriHelp12(GetTimeErro(125));
                  if LogCArea2Text='TRX#' then
                  begin
                    Value5 := 1;
                    Inc(WritArea38);
                    LogCArea2Text := GetTimeErro(93);
                    { Separate the DOS date and time. }
                    UnpackTime(DosUti21GetDosUti21(LogCArea2Text), DateTime(TimeArea14View));
                    WriteTimeErro('Transaction time: '+StriMessGetStriMess3(TimeArea15, 2)+DialArea25Text+
  MonthAbbrevView[FileArea102]+
DialArea25Text+StriMessGetStriMess2(TimeArea14)+' '+StriMessGetStriMess3(TimeArea16, 2)+WritArea103Text+
  StriMessGetStriMess3(TimeArea17, 2)+WritArea103Text+StriMessGetStriMess3(TimeArea18, 2));
                    if (Byte(Arg4) <> 0) and (CostArea63View[Word(Arg6)].v <> 0) then
                    begin
                      GetTime(Num2, Dispatch25, Num3, Dispatch26);
                      GetDate(WritArea31, WritArea32, PhonArea27, PbFiArea);
                      if (TimeArea14 <> WritArea31) or (FileArea102 <> WritArea32) or (TimeArea15 <> PhonArea27) or (
  TimeArea16 <> Num2) or (TimeArea17 <> Dispatch25)
or (TimeArea18 <> Num3) then
                      begin
                        Longint(Arg) := DosUti28GetDosUti28(1);
                        SetDate(TimeArea14, FileArea102, TimeArea15);
                        SetTime(TimeArea16, TimeArea17, TimeArea18, 0);
                        if DosUti28GetDosUti28(1)<Longint(Arg) then
                        begin
                          Longint(Arg) := DosUti28GetDosUti28(1) * (-1) + Longint(Arg);
                        end
                        else
                        begin
                          Longint(Arg) := (DosUti28GetDosUti28(1) - Longint(Arg)) * (-1);
                        end;
                        WriteTimeErro('Time syncronized with Boss');
                      end;
                    end;
                  end;
                until LogCArea2 = 0;
                if Value5 = 0 then
                begin
                  WriteTimeErro('No transaction number presented');
                end;
              end;
            end;
            TimeErroGetTimeErro := 1;
          end;
        end;
      end;
    end;
  end;
  Branch7:
  case Value7 of
    26:
      begin
        ClosArea31 := 1;
      end;
  end;
end;

end.
