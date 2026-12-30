{ Fax receive service, Class 2 init. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit FaxRecv;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure RunFaxRecv;
procedure ReportFaxRecv;
implementation
uses PcxImage, Dialogs, TermUtil, ApCom, FileUtil, KeyInput, Windows, MenuFmt, StrUtil, OpCrt;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  TVariantFieldRec=record case word of 0: (Temp: TByteArray43);
    1: (Buf2: array[1..44] of byte);
    2: (Filler: array[1..30] of byte; Temp2: TStr13) end;
  PDataView=^TDataView;
var
  ScreenColsValue: byte absolute ScreenCols;
  ScreenRowsValue: byte absolute ScreenRows;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  DialFlag34Value: byte absolute DialFlag34;
  DialFlag34Ch: char absolute DialFlag34;
  ConfBuf10View: file absolute ConfBuf10;
  LastKeyIndex: integer absolute LastKey;
  UINum17Index: integer absolute UINum17;
  DosStatus: integer absolute DosError;                           { DOS result code }
  HostNum2Count: longint absolute HostNum2;
  SwapBytesPtr: pointer absolute SwapBytes;
  StarFlag6Text: string absolute StarFlag6;
  UserBuf17View: TStr46 absolute UserBuf17;
  UserBuf17Text: string absolute UserBuf17;
  FileFlag15Text: string absolute FileFlag15;
  ProgBuf2Text: string absolute ProgBuf2;
{$F+}
{ Run fax recv. }
procedure RunFaxRecv;
label Branch, Branch2;
var Idx: integer;
  Num7: word absolute Idx;
  Temp3: TStr40;
  Temp4: string absolute Temp3;
  Val: byte;
  Num8: word;
  Num9: word;
  Num10: word;
  Num11: word;
  Num12: word;
  Temp5: TStr6;
  Temp6: string absolute Temp5;
  Temp7: TVariantFieldRec;
  Buf3: array[1..4096] of byte;
  Val2: byte absolute Buf3;
  Idx2: integer;
  Num13: word absolute Idx2;
  Temp8: file;
  Buf4: array[0..32759] of byte absolute Buf3;
  { Mark the start of the interval. }
  function TimeFaxRecv(var Temp9: openstring; QE: byte; QC: integer; Val3: TSB): boolean;
  var wQC: word absolute QC;
  begin
    TimeFaxRecv := false;
    StartClock(1);
    DialFlag34Value := 0;
    byte(Temp9[0]) := 0;
    repeat
      if (TermUtilCopyData(DialFlag34Value) and (not (DialFlag34Value in Val3))) then
        Temp9 := Temp9+DialFlag34Ch;
    until ((wQC<ElapsedSecs(1)) or ((DialFlag34Value in Val3) or (byte(Temp9[0])>=QE)));
    if ((DialFlag34Value in Val3) or (byte(Temp9[0])=QE)) then
      TimeFaxRecv := true;
  end;
  { Window for Incoming fax call. }
  procedure FaxRecvWriteBlockPage(Val3: byte);
  var Total: longint;
  begin
    if ((Num13 + 1)>4095) then
    begin
      Total := DriveFree(0);
      if ((Total=1) or ((Num13 + 8192)<Total)) then
        blockwrite(Temp8, Val2, Idx2);
      Idx2 := 0;
    end;
    Buf4[Idx2] := Val3;
    inc(Idx2);
    inc(HostNum2Count, 1);
  end;
begin
  OpenWindow(1, 3, ScreenColsValue, (ScreenRowsValue - 2), ConfFlag33Value, ConfFlag35Value, 3, 0, ConfFlag34Value,
  ' Incoming fax call ');
  getdate(Num9, Num10, Num8, Num11);
  gettime(Num9, Num10, Num11, Num12);
  Temp5 := ZeroPad(Num8, 2)+ZeroPad(Num9, 2)+ZeroPad(Num10, 2);
  Idx := 1;
  StartClock(6);
  repeat
    if TermUtilCopyData(DialFlag34Value) then
    begin
      if (pos('+FCON'#13, StarFlag6Text)<>0) then
      begin
        TermUtilClearBuffer;
        {$I+}writeln(#13#10' Fax connection'); {$I-}
        RunTermUtil2('Fax connection');
        StartClock(6);                                                  { Mark the start of the interval. }
      end;
      if (pos('+FTSI: "', StarFlag6Text)<>0) then
      begin
        if TimeFaxRecv(Temp3, 40, 5, [13, 34]) then
        begin
          {$I+}writeln(' Caller id: '+Temp4); {$I-}
          RunTermUtil2(' Caller id: '+Temp4);
        end;
        TermUtilClearBuffer;
        StartClock(6);
      end;
      if (pos('+FDCS: ', StarFlag6Text)<>0) then
      begin
        if TimeFaxRecv(FileFlag15Text, 40, 5, [13]) then
        begin
          {$I+}writeln(' Session parameters: '+FileFlag15Text); {$I-}
          RunTermUtil2(' Session parameters: '+FileFlag15Text);
        end;
        TermUtilClearBuffer;
        StartClock(6);
      end;
      if (pos('OK'#13, StarFlag6Text)<>0) then
      begin
        TermUtilClearBuffer;
        WaitTicks(30);
        {$I+}writeln(' Sending the go code'); {$I-}
        StartClock(6);                                                  { Mark the start of the interval. }
        PutString(SwapBytesPtr, 'AT+FDR'#13);
        repeat
          if (TermUtilCopyData(DialFlag34Value) and (pos('CONNECT', StarFlag6Text)<>0)) then
          begin
            TermUtilClearBuffer;
            WaitTicks(30);
            HostNum2Count := 0;
            {$I+}writeln(' Receiving page: ', Num7); {$I-}
            RunTermUtil2(' Receiving page: '+LongStr(Num7));
            PutString(SwapBytesPtr, #18);
            assign(Temp8, UserBuf17Text+Temp6+ZeroPad(Num7, 2)+'.FAX');
            rewrite(Temp8, 1);
            if (ioresult<>0) then
            begin
              ShowErrorMessage('Could not create fax file, using Terminate path', 1);
              UserBuf17View := ProgBuf2Text;
              assign(Temp8, UserBuf17Text+Temp6+ZeroPad(Num7, 2)+'.FAX');
              rewrite(Temp8, 1);
              if (ioresult<>0) then goto Branch2;
            end;
            Idx2 := 0;
            StartClock(6);
            Val := 0;
            StartClock(7);
Branch:
            repeat
              if TermUtilCopyData(DialFlag34Value) then
              begin
                StartClock(6);                                          { Mark the start of the interval. }
                if (Val<>0) then
                begin
                  if (DialFlag34Value=16) then
                    FaxRecvWriteBlockPage(16)
                  else
                  begin
                    if (DialFlag34Value=26) then
                    begin
                      FaxRecvWriteBlockPage(16);
                      FaxRecvWriteBlockPage(16);
                    end;
                  end;
                  Val := 0;
                end
                else
                begin
                  if (DialFlag34Value=16) then
                    Val := 1
                  else
                    FaxRecvWriteBlockPage(DialFlag34Value);
                end;
                if (((HostNum2Count mod 100)=0) and (ElapsedSecs(7)>0)) then
                begin
                  if (KeyReady<>0) then
                    LastKeyIndex := ReadKeyCode;
                  {$I+}write(#13' '+NumberField(HostNum2Count, 7)+' / CPS: '+NumberField(((HostNum2Count * 100) div
  ElapsedTicks(7)), 5));
  {$I-}
                end;
                goto Branch;
              end;
            until ((ElapsedSecs(6)>10) or ((pos('+FPTS', StarFlag6Text)<>0) or (LastKeyIndex=27)));
            {$I+}writeln(#13' '+NumberField(HostNum2Count, 7)); {$I-}
            if (ElapsedSecs(6)>10) then
            begin
              {$I+}writeln(' Timeout'); {$I-}
            end
            else
            begin
              {$I+}writeln(' End of page'); {$I-}
            end;
            inc(Idx);
            if (Num13>0) then
            begin
              blockwrite(Temp8, Val2, Idx2);                            { Write the buffered data. }
              if (ioresult<>0) then;
            end;
            close(Temp8);
            if (ioresult<>0) then;
          end;
        until ((ElapsedSecs(6)>10) or ((pos('+FPTS', StarFlag6Text)<>0) or (LastKeyIndex=27)));
      end;
    end;
  until (ElapsedSecs(6)>10);
Branch2:
  ReportDialogsCarrier2(0);
  findfirst(UserBuf17Text+Temp6+'??.FAX', 32, SearchRec(Temp7.Temp));
  while (DosStatus=0) do
  begin
    {$I+}writeln(' Converting '+Temp7.Temp2+' to PCX'); {$I-}
    RunPcxImage2(UserBuf17Text+Temp7.Temp2);
    assign(ConfBuf10View, UserBuf17Text+Temp7.Temp2);
    erase(ConfBuf10View);
    UINum17Index := ioresult;
    findnext(SearchRec(Temp7.Temp));
  end;
  TermUtilClearBuffer;
  {$I+}writeln(' Done'); {$I-}
  RunTermUtil2(' Done');
  WaitTicks(200);
  CloseWindow;
end;
{ Report fax recv. }
procedure ReportFaxRecv;
begin
  ShowErrorMessage('This will be available soon!', 1);
end;
end.
