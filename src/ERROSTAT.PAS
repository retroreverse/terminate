{ Error status. }
{$G+,A+}
unit ErroStat;
interface
uses TTypes, TermVars, Dos, TermCnst, Dialogs, AsynPro9, TermKeys, ClosRes6, FaxClass, ConnStar, ClosRe10, ConnStri,
  DosUti24, AsynPro7, ColoSele, DosUti28, FaxData, WritRese, DosUti27, StriMess, StriHelp, OpCrt;
type
  TFields = record x: array[1..66] of Byte; v: String end;
  PFields = ^TFields;
  TFields2 = record x: array[1..5] of Byte; v: String end;
  PFields2 = ^TFields2;
  TFields3 = record x: array[1..127] of Byte; v: String end;
  PFields3 = ^TFields3;
  TFields4 = record x: array[1..24] of Byte; v: Longint end;
  PPointer = ^Pointer;
  PFields4 = ^TFields4;
  TFields5 = record x: array[1..24] of Byte; v: Pointer end;
  PFields5 = ^TFields5;
  TView = record case Byte of 0: (Filler: Byte) end;
  PByte = ^Byte;
  TFields6 = record x: array[1..1] of Byte; v: Byte end;
  PFields6 = ^TFields6;
  TFields7 = record x: array[1..5] of Byte; v: TStr60 end;
  PFields7 = ^TFields7;
  TFields8 = record x: array[1..66] of Byte; v: TStr60 end;
  PFields8 = ^TFields8;
  TFields9 = record x: array[1..127] of Byte; v: TStr60 end;
  PFields9 = ^TFields9;
  TFields10 = record x: array[1..2] of Byte; v: Byte end;
  PFields10 = ^TFields10;
  TFields11 = record x: array[1..3] of Byte; v: Byte end;
  PFields11 = ^TFields11;
  TFields12 = record x: array[1..4] of Byte; v: Byte end;
  PFields12 = ^TFields12;
  TFields13 = record x: array[1..227] of Byte; v: Word end;
  TItems = array[0..16249] of Pointer;
  PFields13 = ^TFields13;
var
  ReceAreaValue: Byte absolute ReceArea;
  ErroArea2Count: Longint absolute ErroArea2;
  ErroArea2Ptr: Pointer absolute ErroArea2;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  ErroArea6Value: Byte absolute ErroArea6;
  WritArea33Value: Byte absolute WritArea33;
  ErroArea4Ptr: Pointer absolute ErroArea4;
  DownArea6Value: Byte absolute DownArea6;
  PbSeAreaPtr: Pointer absolute PbSeArea;
  PbSeAreaCount: Longint absolute PbSeArea;
  PbSeAreaValue: Byte absolute PbSeArea;
  WritArea15Ptr: Pointer absolute WritArea15;
  WritArea48Count: Longint absolute WritArea48;
  FileArea98View: TStr24 absolute FileArea98;
  FileArea97View: TStr30 absolute FileArea97;
  PbFiArea8View: TItems absolute PbFiArea8;
procedure UpdateErroStat(Arg: String);
function GetErroStat(Arg: Byte): String;
procedure ErroStatUpdateErroStat;
procedure UpdateReceive(Arg: Byte);
procedure ErroStatUpdateError(Arg2: Word; Arg3: Word; var Arg);
function ErroStatGetErroStat: Byte;
procedure UpdateModem(Arg3: Pointer; Arg4: Byte; Arg: Byte);
procedure ErroStatUpdateErroStat2(var Arg5; Arg2: String; Arg4: TStr79; Arg: Byte);
function ErroStatGetErroStat2(Arg6: TStr79; Arg7: TStr30; Arg8: TStr24; Arg9: TStr30; Arg5: TStr30; Arg2: TStr40; Arg4:
  TStr12; Arg: Byte): Byte;
implementation

{$F+}
procedure UpdateErroStat(Arg: String);
begin
  ColoSeleUpdateColoSele16(13, 23, CostArea22, StriMessClearStriMess(Copy(Arg, 1, 60), 60));
  MoveCursor(13, 23);                                                 { Position the cursor in the window. }
end;

{$F+}
function GetErroStat(Arg: Byte): String;
begin
  case Arg of
    1:
      begin
        GetErroStat := 'Detect ';
      end;
    2:
      begin
        GetErroStat := 'Class 1';
      end;
    3:
      begin
        GetErroStat := 'Class 2';
      end;
    4:
      begin
        GetErroStat := 'CAS    ';
      end;
  else
    GetErroStat := 'Unknown';
  end;
end;

{$F+}
procedure ErroStatUpdateErroStat;
begin
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(16, 1, GetError(FileArea52));
  ColoSeleUpdateColoSele14(16, 3, GetErroStat(ReceAreaValue));
  ColoSeleUpdateColoSele14(16, 6, FileArea79);
  if ErroArea2Count<>0 then
  begin
    ColoSeleUpdateColoSele14(16, 2, Copy(PFields(ErroArea2Ptr)^.v, 1, 39));
    ColoSeleUpdateColoSele14(16, 4, Copy(PFields2(ErroArea2Ptr)^.v, 1, 39));
    ColoSeleUpdateColoSele14(16, 5, Copy(PFields3(ErroArea2Ptr)^.v, 1, 39));
  end;
end;

{$F+}
procedure UpdateReceive(Arg: Byte);
var
  Value: TStr21;
  Temp: TStr20 absolute Value;
begin
  if Arg <> 0 then
  begin
    Temp := ' Fax send ';
  end
  else
  begin
    Temp := ' Fax receive ';
  end;
  WriteMemory(CentreCol - 39, 1, CentreCol + 40, 25, CostArea20, CostArea21, 3, 0, HostArea15, Value);
  ColoSeleUpdateColoSele22;
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele14(0, 7, #195+ClearStriMess(196, 78)+#180);
  ColoSeleUpdateColoSele14(0, 14, #195+ClearStriMess(196, 78)+#180);
  ColoSeleUpdateColoSele14(0, 18, #195+ClearStriMess(196, 78)+#180);
  ColoSeleUpdateColoSele14(0, 22, #195+ClearStriMess(196, 78)+#180);
  ColoSeleUpdateColoSele11(14, 1, 14, 6, 179);
  ColoSeleUpdateColoSele14(14, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(14, 7, #193);
  ColoSeleUpdateColoSele11(56, 1, 56, 6, 179);
  ColoSeleUpdateColoSele14(56, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(56, 7, #193);
  ColoSeleUpdateColoSele11(19, 8, 19, 13, 179);
  ColoSeleUpdateColoSele14(19, 7, #194);
  ColoSeleUpdateColoSele14(19, 14, #193);
  ColoSeleUpdateColoSele11(48, 8, 48, 13, 179);
  ColoSeleUpdateColoSele14(48, 7, #194);
  ColoSeleUpdateColoSele14(48, 14, #193);
  ColoSeleUpdateColoSele11(66, 8, 66, 13, 179);
  ColoSeleUpdateColoSele14(66, 7, #194);
  ColoSeleUpdateColoSele14(66, 14, #193);
  ColoSeleUpdateColoSele11(54, 15, 54, 17, 179);
  ColoSeleUpdateColoSele14(54, 14, #194);
  ColoSeleUpdateColoSele14(54, 18, #193);
  ColoSeleUpdateColoSele11(11, 15, 11, 17, 179);
  ColoSeleUpdateColoSele14(11, 14, #194);
  ColoSeleUpdateColoSele14(11, 18, #197);
  ColoSeleUpdateColoSele11(11, 19, 11, 23, 179);
  ColoSeleUpdateColoSele14(11, 22, #197);
  ColoSeleUpdateColoSele14(11, 24, Chr(CostArea4));
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 1, 'Device');
  ColoSeleUpdateColoSele14(2, 2, 'Chip');
  ColoSeleUpdateColoSele14(2, 3, 'Class');
  ColoSeleUpdateColoSele14(2, 4, 'Model');
  ColoSeleUpdateColoSele14(2, 5, 'Revision');
  ColoSeleUpdateColoSele14(2, 6, 'Station ID');
  ColoSeleUpdateColoSele14(2, 8, 'Connection speed');
  ColoSeleUpdateColoSele14(2, 9, 'Remote ID');
  ColoSeleUpdateColoSele14(2, 10, 'Error correction');
  ColoSeleUpdateColoSele14(2, 11, 'High resolution');
  ColoSeleUpdateColoSele14(2, 12, 'Faxes received');
  ColoSeleUpdateColoSele14(2, 13, 'File name');
  ColoSeleUpdateColoSele14(50, 8, 'Page');
  if Arg <> 0 then
  begin
    ColoSeleUpdateColoSele14(50, 9, 'Bytes sent');
  end
  else
  begin
    ColoSeleUpdateColoSele14(50, 9, 'Bytes received');
  end;
  ColoSeleUpdateColoSele14(50, 10, 'CPS rate');
  ColoSeleUpdateColoSele14(50, 11, 'Online');
  if Arg <> 0 then
  begin
    CostArea99 := CostArea21;
    ColoSeleUpdateColoSele14(58, 5, (#176#176#176#176#176#176#176#176#176#176+#176#176#176#176#176#176#176#176#176#176));
    ColoSeleUpdateColoSele14(58, 6, '0%      50%     100%');
    ColoSeleUpdateColoSele14(50, 12, 'Progress');
    ColoSeleUpdateColoSele14(50, 13, 'Costs'+StriMessClearStriMess2(WritArea112, 5));
  end;
  ColoSeleUpdateColoSele14(2, 15, 'Fax path');
  ColoSeleUpdateColoSele14(2, 16, 'Printer');
  ColoSeleUpdateColoSele14(2, 17, 'Log');
  if Arg <> 0 then
  begin
    ColoSeleUpdateColoSele14(2, 19, 'From');
    ColoSeleUpdateColoSele14(2, 20, 'To');
    ColoSeleUpdateColoSele14(2, 21, 'Subject');
  end
  else
  begin
    ColoSeleUpdateColoSele14(56, 15, 'To print');
    ColoSeleUpdateColoSele14(56, 16, 'Printing');
    ColoSeleUpdateColoSele14(56, 17, 'Page     of');
    ColoSeleUpdateColoSele17(13, 21, '^'+StriMessGetStriMess2(ModeArea44)+'T^'+StriMessGetStriMess2(CostArea21)+
  'oggle printing');
  end;
  ColoSeleUpdateColoSele14(2, 23, 'Status');
end;

{$F+}
procedure ErroStatUpdateError(Arg2: Word; Arg3: Word; var Arg);
begin
  UpdateErroStat('Error: '+GetAsynPro9(Word(Arg) mod 10000));
end;

{$F+}
function ErroStatGetErroStat: Byte;
begin
  ErroStatGetErroStat := 0;
  if KeyReady <> 0 then
  begin
    LastKey := GetDosUti27;                                           { Check the keyboard input. }
    if LastKey = 27 then
    begin
      ErroStatGetErroStat := 1;
    end;
  end;
  if (PathArea17 > 0) and (PathArea17<DosUti28GetDosUti28(8)) then
  begin
    ErroStatGetErroStat := 1;
    TermKeysUpdateTermKeys8('Forced timeout, aborting', 1);
    LastKey := 61442;                                                 { Check the keyboard input. }
  end;
end;

{$F+}
procedure UpdateModem(Arg3: Pointer; Arg4: Byte; Arg: Byte);
var
  Total: Longint;
  Num: Word;
  Num2: Word;
  Total2: Longint;
  Dispatch3: TByteArray4;
  Dispatch4: Longint;
  Value2: Byte;
  Value: Byte;
  Dispatch5: Word;
  Dispatch6: Longint;
  Value3: Byte absolute Dispatch4;
  Value4: Byte absolute Num;
  Value5: Byte absolute Num2;
  vCb: Byte absolute Total2;
  Value6: Byte absolute Dispatch3;
  Addr: Pointer absolute Total;
  Value7: Byte absolute Dispatch6;
begin
  if AsynPro9GetAsynPro95 = 0 then
  begin
    if ErroArea4 + PFields4(PPointer(Arg3)^)^.v<>ErroArea5 then
    begin
      DosUti28ReadTimeDosUti28(8);
      ErroArea5 := ErroArea4 + PFields4(PPointer(Arg3)^)^.v;
    end;
    Dispatch5 := FaxDataGetFaxData12(Arg3);
    if Dispatch5 <> ErroArea7 then
    begin
      ErroArea6Value := 1;
      if (ErroArea7 = 3) or (ErroArea7 = 4) then
      begin
        ErroArea7 := Dispatch5;
      end;
    end
    else
    begin
      ErroArea6Value := 0;
    end;
    if Arg4 <> 0 then
    begin
      UpdateErroStat('Fax transmission beginning');
      ErroArea7 := 65535;
    end
    else if Arg <> 0 then
    begin
      UpdateErroStat('Fax transmission ended');
    end
    else
    begin
      if ErroArea6Value = 0 then
      begin
        case Dispatch5 of
          4, 3:
            begin
            end;
        else
          Exit;
        end;
      end;
      case Dispatch5 of
        20:
          begin
            UpdateErroStat('Waiting to process CAS send event');
          end;
        1:
          begin
            UpdateErroStat('Initializing fax modem');
          end;
        2:
          begin
            ColoSeleUpdateColoSele16(21, 13, CostArea22, StriMessClearStriMess(StriHelpGetStriHelp5(FaxDataGetFaxData11(
  Arg3)), 12));
            UpdateErroStat('Dialing/waiting for connection: '+FileArea98);
          end;
        41:
          begin
            UpdateErroStat('Got called-station ID');
            ColoSeleUpdateColoSele16(21, 9, CostArea22, StriMessClearStriMess(Copy(StriMessGetStriMess16(
  FaxClassGetFaxClass23(Arg3)), 1, 26), 26));
            WritReseUpdateWritRese('Station ID: '+StriMessGetStriMess16(FaxClassGetFaxClass23(Arg3)));
            DosUti28ReadTimeDosUti28(1);
            DosUti28ReadTimeDosUti28(6);
          end;
        40:
          begin
            FaxClassUpdateFaxClass46(Arg3, Value3, Value2, Value);
            ColoSeleUpdateColoSele16(21, 8, CostArea22, StriMessGetStriMess2(Dispatch4)+'  ');
            ColoSeleUpdateColoSele14(21, 10, StriMessGetStriMess27(Value));
            ColoSeleUpdateColoSele14(21, 11, StriMessGetStriMess27(Value2));
          end;
        4:
          begin
            WritArea33Value := 1;
            if ReceAreaValue = 5 then
            begin
              ClosRes6UpdateClosRes613(Arg3, Value4, Value5, vCb, Value6);
            end
            else
            begin
              SetFaxClass5(Arg3, Value4, Value5, vCb, Value6);
            end;
            if DosUti28GetDosUti28(6)>0 then
            begin
              ColoSeleUpdateColoSele14(69, 10, StriMessGetStriMess(Total2 div DosUti28GetDosUti28(6), 9));
            end;
            if Num2 = 0 then
            begin
              ColoSeleUpdateColoSele16(69, 8, CostArea22, 'Coverpage');
            end
            else
            begin
              Total2 := ErroArea4 + PFields4(PPointer(Arg3)^)^.v;
              ColoSeleUpdateColoSele16(69, 8, CostArea22, StriMessGetStriMess(Num2, 9));
              if ErroArea3<>0 then
              begin
                Total := Trunc((Total2) * 1.0/(ErroArea3) * 100.0);
              end
              else
              begin
                Addr := nil;
              end;
              if (Num2 = Num) and (Total>=90) then
              begin
                Total := 100;
              end;
              ColoSeleUpdateColoSele14(69, 12, StriMessGetStriMess(Total, 8)+'%');
              MoveCursor(69, 12);                                     { Position the cursor in the window. }
              Dispatch6 := Total div 5;
              if Dispatch6>20 then
              begin
                Dispatch6 := 20;
              end;
              ColoSeleUpdateColoSele14(58, 5, ClearStriMess(219, Value7));
            end;
            UpdateErroStat('Sending page');
            ColoSeleUpdateColoSele14(69, 9, StriMessGetStriMess(Total2, 9));
            ColoSeleUpdateColoSele14(73, 11, Copy(GetDosUti28(1), 4, 5));
            ColoSeleUpdateColoSele14(70, 13, StriMessGetStriMess43(WritReseGetWritRese3(DosUti28GetDosUti28(1))));
          end;
        5:
          begin
            if ReceAreaValue = 5 then
            begin
              ClosRes6UpdateClosRes613(Arg3, Value4, Value5, vCb, Value6);
            end
            else
            begin
              SetFaxClass5(Arg3, Value4, Value5, vCb, Value6);
            end;
            if Num2 <> 0 then
            begin
              Inc(ErroArea4, PFields4(PPointer(Arg3)^)^.v);
              PFields5(PPointer(Arg3)^)^.v := nil;
            end
            else
            begin
              ErroArea4Ptr := nil;
              PFields5(PPointer(Arg3)^)^.v := nil;
            end;
            UpdateErroStat('Sending end-of-page');
          end;
        7:
          begin
            UpdateErroStat('Page accepted');
            DosUti28ReadTimeDosUti28(6);
          end;
      end;
    end;
  end;
end;

{$F+}
procedure ErroStatUpdateErroStat2(var Arg5; Arg2: String; Arg4: TStr79; Arg: Byte);
begin
  with TView(Arg5) do
  begin
    case Arg of
      0:
        begin
          WritReseUpdateWritRese('StartSend '+Arg4+'  to '+Arg2);
        end;
      1:
        begin
          WritReseUpdateWritRese('EndSend ');
        end;
      2:
        begin
          WritReseUpdateWritRese('FailSend '+GetAsynPro9(AsynPro9GetAsynPro95));
        end;
    end;
  end;
end;

{$F+}
function ErroStatGetErroStat2(Arg6: TStr79; Arg7: TStr30; Arg8: TStr24; Arg9: TStr30; Arg5: TStr30; Arg2: TStr40; Arg4:
  TStr12; Arg: Byte): Byte;
var
  Num3: Word;
  Value8: Byte;
  Temp2: TStr80;
  Value9: Byte;
  Temp3: TByteArray257;
  Value10: Byte;
  Temp4: TByteArray3;
  Num4: Word;
  Value11: Byte;
  Value12: Byte;
  Value13: Byte;
  Num5: Word absolute Temp4;
  Value14: Byte absolute Num3;
  Temp5: TStr79 absolute Temp2;
  Value15: Byte absolute Temp2;
  Temp6: Text absolute Temp3;
  Temp7: TFile absolute Temp3;
  Value16: Byte absolute Arg4;
  {$F+}
  procedure ErroStatUpdateErroStat3;
    {$F+}
    procedure WriteErroStat;
    begin
      DosUti28ReadTimeDosUti28(8);
      if ErroArea10 <> 0 then
      begin
        DosUti28ReadTimeDosUti28(6);
        repeat
          ColoSeleUpdateColoSele16(74, 23, ModeArea44, StriMessGetStriMess(ErroArea10 - DosUti28GetDosUti28(6), 3));
          DosUti28UpdateDosUti28(100);
        until (ErroArea10<=DosUti28GetDosUti28(6)) or (KeyReady <> 0);
        if KeyReady <> 0 then
        begin
          LastKey := GetDosUti27;                                     { Check the keyboard input. }
          if LastKey = 27 then
          begin
            UpdateAsynPro9(2926);
          end
          else
          begin
            Dec(Value8);
          end;
        end;
        DosUti28ReadTimeDosUti28(8);
      end;
    end;

  begin
    ErroArea5 := -1;
    DosUti28ReadTimeDosUti28(8);
    Value8 := 0;
    if Value16 <> 0 then
    begin
      Temp5 := FileArea83+Arg4;
    end
    else
    begin
      Value15 := 0;
    end;
    if (SetuArea7 = 139) and (DownArea6Value = 0) then
    begin
      Temp5 := FileArea83+StriMessGetStriMess37('2'#156#182'>'#141't#'#235#169#189'H'#180, 21298, -1161939267);
      Assign(Temp6, Temp2);                                           { Associate the file with its DOS name. }
      SetFAttr(Temp7, 32);
      KeysArea22 := IOResult;
      Rewrite(Temp6);
      if IOResult = 0 then
      begin
        {$I+}WriteLn(Temp6);
        WriteLn(Temp6, (#220#220#220#220#220#220#220#220#220+#220#220#220#220#220#220#220#220#220#220+
#220#220#220'   '#220#220#220#220#220#220#220#220#220#220#220'   '+
' '#220#220#220#220' '#220#220#220#220#220#220'    '#220#220#220#220+#220#220'  '#220#220#220#220#220#220+
#220#220#220#220#220#220#220#220#220#220));
        { Finish the output line. }
        WriteLn(Temp6, (#176'                     '#223#220' '#176'          '#223#220' '+
' '#176'  '#219' '#176'     '#223#220'  '#176'   '+'  '#223#220#176'              '#219));
        WriteLn(Temp6, (#223#223#223#219'  '#219#223#223+#223#223#223#223#219#223#223#223#223#223+
#223#223#220'  '#178#223#223#223#219#223#219'  '#219#223#220'  '#219+' '#223#223#223#219' '#223#223#223#219+
#223#220'  '#219' '#223#223#223#219+#223#219'  '#219' '#219'  '#219+#223#223#223#223#223#223#219#223#223#223));
        WriteLn(Temp6, ('   '#176'  '#219' '#176'    '#178'  '#176#223#223+
#223#223#223' '#220#223#176'  '#219' '#176'  '#219' '#176'  '+
#219' '#176'  '#219' '#176'  '#219' '#176'  '#219' '#176' '+' '#219#220#176'  '#219' '#176'  '#219' '#176'    '#178));
        WriteLn(Temp6, ('   '#176'  '#219' '#176'  '#219#223#223'  '#176'  '+
'  '#220#223'  '#176'  '#219' '#176'  '#219' '#176'  '+#219' '#177'  '#219' '#177'  '#219' '#177'  '#219' '#177' '+
' '#219'    '#219' '#176'  '#219' '#177'  '#219#223#223));
        { Finish the output line. }
        WriteLn(Temp6, ('   '#177'  '#219' '#177'  '#223#220#220#220' '#177'  '+
#220#220' '#223#220' '#177'  '#219' '#177'  '#219' '#177'  '#219+
' '#177'  '#219' '#177'  '#219' '#177'  '#219' '#177'  '#219+
#223#177'  '#219' '#177'  '#219' '#177'  '#223#220#220#220#220#220));
        WriteLn(Temp6, ('   '#178'  '#219' '#178'     '#178' '#178'  '+
#178' '#219' '#178' '#178'  '#219' '#178'  '#219' '#178'  '#219+
' '#178'  '#219' '#178'  '#219' '#178'  '#219' '#178'  '#219+' '#178'  '#219' '#178'  '#219' '#178'       '#178));
        WriteLn(Temp6, ('   '#223#223#223#223' '#223#223#223#223#223#223#223' '#223#223#223+
#223' '#223#223#223' '#223#223#223#223+' '#223#223#223#223' '#223#223#223#223+' '#223#223#223#223' '#223#223#223#223+
' '#223#223#223#223' '#223#223#223#223+' '#223#223#223#223' '#223#223#223#223+
' '#223#223#223#223#223#223#223#223#223));
        { Finish the output line. }
        WriteLn(Temp6, StriMessGetStriMess37((#133'D'#163#13'<F'#230'q'#150#186#167#163#174#216#159#134+
#221#200's'#165#169#203#180'V4'#185#215'q'#138#187#7'H'#13+#135#137#137' Oe'#160#30'n'#20#211#165'.:'#223#133+
'u'#242#191'U'#246#254#210'D'#185#249#214'>'#128#217#13#240#170), 36575, -1161908259));
        WriteLn(Temp6, StriMessGetStriMess37((#189#1'q'#251'HV'#182#215#175' '#204#140#178'fE'#147'~'+
#238#211':'#127#165#234#22'!'#198#15'f'#189#247#210'~'#147#225+
'n'#173#172#193#21#155#10'oh'#232#240'N'#171#245#241#10'q'+
#252#182#148#17#209#169#210#219'S'#183#177#247#149#253#246'Db'), 85425, -1161911434));
        WriteLn(Temp6);
        WriteLn(Temp6, StriMessGetStriMess37(('5'#14#127'O2'#255'}'#247','#29'{m'#189#22+
#143#209#128'%'#7#7#194#246'D'#188#192'f&'#165#154), 1205, -1161951279)+Arg9);
        { Finish the output line. }
        WriteLn(Temp6, StriMessGetStriMess37(('b@Z&'#249']'#174#244#131#208'3'#165'k '+
'5'#229'E'#165#160#247#2#249#156#189' '#221#172'Tz'), 36413, -1161953138)+Arg5);
        WriteLn(Temp6, StriMessGetStriMess37(('HjxI^'#155'v,'#193'D)p'#154'#'+
#250#134'T'#130#135#148'Lo'#129#248#223'f'#211#227#203), 96181, -1161946338)+Arg8);
        WriteLn(Temp6, StriMessGetStriMess37((#11'n!Y'#147#167#152#232#189#232#7'^'#153#241+
#160#242'$'#28#19'K{'#244#27#24#204#201#223#181#203), 39146, -1161945523)+Arg2);
        WriteLn(Temp6);
        Close(Temp6);
      end;
    end;
    FaxDataUpdateFaxData25(PbSeAreaPtr, Arg8, Arg6, Temp2);
    if ReceAreaValue = 5 then
    begin
      ClosRes6UpdateClosRes615(PbSeAreaCount);
    end
    else
    begin
      repeat
        Inc(Value8);
        FaxClassSetStatus8(PbSeAreaPtr);
        repeat
          Value9 := RunFaxClass10(PbSeAreaPtr);
        until Value9 = 3;
        if AsynPro9GetAsynPro95 = 9802 then
        begin
          if Value8 < Arg then
          begin
            UpdateErroStat('Busy, waiting to redial ESC=abort, SPACE=dial');
            WriteErroStat;
            ColoSeleUpdateColoSele16(74, 23, CostArea21, '   ');
          end
          else
          begin
            Value8 := 255;
          end;
        end;
      until (AsynPro9GetAsynPro95 <> 9802) or (Value8 = 255) and (Arg <> 0);
    end;
  end;

  {$F+}
  procedure UpdateRecord;
  begin
    ClosRes6UpdateClosRes6(PbSeAreaValue, FileArea79);
    if AsynPro9GetAsynPro95 <> 0 then
    begin
      TermKeysUpdateTermKeys8('Could not initialize CAS fax record, status = '+StriMessGetStriMess2(AsynPro9GetAsynPro95),
  1);
    end
    else
    begin
      ClosRes6UpdateClosRes611(PbSeAreaPtr, @ErroStatGetErroStat);
      FaxDataUpdateFaxData17(PbSeAreaPtr, @UpdateModem);
      FaxDataUpdateFaxData22(PbSeAreaPtr, @ErroStatUpdateErroStat2);
      FaxDataUpdateFaxData20(PbSeAreaPtr, Arg9);
      FaxDataUpdateFaxData19(PbSeAreaPtr, Arg5);
      ErroStatUpdateErroStat3;
      if AsynPro9GetAsynPro95 = 0 then
      begin
        ErroStatGetErroStat2 := 0;
      end;
      ClosRes6UpdateClosRes62(PbSeAreaValue);
    end;
  end;

  {$F+}
  procedure ErroStatUpdateError2;
  var
    Total3: Longint;
    Value17: Byte;
    Temp8: TStr80;
    Value18: Byte absolute Temp8;
    Value19: Byte absolute Total3;
  begin
    FaxClassSetStatus7(PbSeAreaValue, FileArea79, WritArea15);
    if PbSeAreaCount=0 then
    begin
      TermKeysUpdateTermKeys8('Could not start fax, status = '+StriMessGetStriMess2(AsynPro9GetAsynPro95), 1);
      Num3 := 6;
    end
    else
    begin
      FileArea10 := FileArea83+PbSeArea397;
      DosUti24UpdateDosUti2423(WritArea15Ptr, @ErroStatGetErroStat);
      DosUti24UpdateDosUti2422(WritArea15Ptr, @ErroStatUpdateError);
      FaxDataUpdateFaxData17(PbSeAreaPtr, @UpdateModem);
      Temp8 := PathArea11;
      WritArea38 := Pos('$V', Temp8);                                 { Locate the text in the string. }
      if (Value18 < 76) and (WritArea38 <> 0) then
      begin
        Delete(Temp8, WritArea38, 2);
        Insert(KeysArea4, Temp8, WritArea38);
      end;
      FaxClassUpdateFaxClass52(PbSeAreaPtr, Temp8);
      FaxDataUpdateFaxData18(PbSeAreaPtr, Arg2);
      FaxDataUpdateFaxData20(PbSeAreaPtr, FileArea96);
      FaxDataUpdateFaxData19(PbSeAreaPtr, FileArea97);
      FaxClassUpdateFaxClass42(PbSeAreaPtr, '');
      FaxClassUpdateFaxClass53(PbSeAreaPtr, Arg7);
      FaxDataUpdateFaxData22(PbSeAreaPtr, @ErroStatUpdateErroStat2);
      FaxDataUpdateFaxData15(PbSeAreaPtr, 1);
      FaxDataUpdateFaxData15(PbSeAreaPtr, 4);
      WritReseUpdateDial(PathArea8, 0);
      UpdateDosUti28(100);
      DosUti24UpdateDosUti2412(WritArea15);
      ReceAreaValue := PathArea5;
      if PByte(ErroArea2Ptr)^ = 0 then
      begin
        UpdateErroStat('Retrieving modem information...');
        if FaxClassCopyText2(PbSeAreaPtr, PFields6(ErroArea2Ptr)^.v, PFields7(ErroArea2Ptr)^.v, PFields8(ErroArea2Ptr)^.v,
  PFields9(
ErroArea2Ptr)^.v, 1) <> 0 then
        begin
          PByte(ErroArea2Ptr)^ := 1;
          FaxClassGetFaxClass22(PbSeAreaPtr, PFields10(ErroArea2Ptr)^.v, PFields11(ErroArea2Ptr)^.v, PFields12(
  ErroArea2Ptr)^.v, 0);
        end
        else
        begin
          FaxClassUpdateFaxClass51(PbSeAreaValue);
          if PortResult <> 2926 then
          begin
            TermKeysUpdateTermKeys8('Not a faxmodem', 1);
          end;
          Num3 := 6;
          Exit;
        end;
      end;
      if PFields6(ErroArea2Ptr)^.v <> 50 then
      begin
        ReceAreaValue := 2;
      end;
      ReceAreaValue := GetFaxClass(PbSeAreaPtr, PathArea5);
      ErroStatUpdateErroStat;
      ColoSeleUpdateColoSele14(13, 15, Copy(PathArea20, 1, 40));
      if ReceAreaValue = 3 then
      begin
        UpdateErroStat('Testing modem features...');
        DispatchFaxClass(PbSeAreaPtr, Value19, Value17);
        UpdateErroStat('Max bits/second: '+StriMessGetStriMess2(Total3)+'  Error checking: '+StriMessGetStriMess27(Ord(
  Value17 = 49)));
        FaxClassUpdateFaxClass45(PbSeAreaPtr, PathArea6, Value17);
      end;
      FaxClassUpdateFaxClass45(PbSeAreaPtr, PathArea6, PathArea9);
      ErroStatUpdateErroStat3;
      case AsynPro9GetAsynPro95 of
        0:
          begin
            WritArea33Value := 1;
            UpdateErroStat('Fax transmit session complete');
            Num3 := 0;
          end;
        2923, 2926, 9800, 9801, 9802, 9803, 9805, 9806:
          begin
            UpdateErroStat(GetAsynPro9(AsynPro9GetAsynPro95));
            Num3 := 6;
          end;
        9807:
          begin
            UpdateErroStat('Error during session');
            UpdateErroStat('Hangup result was '+StriMessGetStriMess2(FaxClassGetFaxClass24(PbSeAreaPtr)));
            Num3 := 6;
          end;
      else
        UpdateErroStat(GetAsynPro9(AsynPro9GetAsynPro95));
      end;
      case AsynPro9GetAsynPro95 of
        0:
          begin
            Num3 := 0;
            ClosArea136 := Word(DosUti28GetDosUti28(1));
          end;
        2923:
          begin
            Num3 := 1;
          end;
        2926:
          begin
            if LastKey = 61442 then                                   { Check the keyboard input. }
            begin
              Num3 := 1;
            end
            else
            begin
              Num3 := 2;
            end;
          end;
        9800:
          begin
            Num3 := 3;
          end;
        9801:
          begin
            Num3 := 4;
          end;
        9802:
          begin
            Num3 := 5;
          end;
      else
        Num3 := 6;
      end;
      FaxClassUpdateFaxClass51(PbSeAreaValue);
    end;
  end;

begin
  FileArea9 := Word(AsynPro7GetAsynPro7(PathArea16));
  ErroArea4Ptr := nil;
  ErroArea3 := ClosRe10SetReset(Arg6);
  if WritArea46 = 1 then
  begin
    WritReseUpdateWritRese21;
    Num5 := WritArea48;
    Num4 := WritArea49;
    WritArea48Count := 536872960;
    Value11 := ObjeArea6;
    ObjeArea6 := 1;
    Value12 := WritArea50;
    WritArea50 := 0;
    Value13 := WritArea51;
    WritArea51 := 0;
    WritReseUpdateOpen(1);
  end;
  if ModeArea8>19200 then
  begin
    UpdateDosUti24(WritArea15Ptr, 19200);
  end;
  Num3 := 6;
  if WritArea15=0 then
  begin
    TermKeysUpdateTermKeys8('Could not open port', 1);
  end
  else
  begin
    UpdateReceive(1);
    WritReseUpdateWritRese('Fax started ');
    FileArea98View := Arg8;
    FileArea97View := Arg5;
    ColoSeleUpdateColoSele16(13, 19, CostArea22, Arg9);
    ColoSeleUpdateColoSele14(13, 20, Arg5);
    ColoSeleUpdateColoSele14(45, 20, Arg8);
    ColoSeleUpdateColoSele14(13, 21, Arg2);
    Value10 := ClosArea109;
    ClosArea109 := 0;
    SetStart(Arg8, HostArea33);
    ClosArea109 := Value10;
    DosUti28ReadTimeDosUti28(1);
    if ReceAreaValue = 5 then
    begin
      UpdateRecord;
    end
    else
    begin
      ErroStatUpdateError2;
    end;
    WritReseUpdateWritRese('Fax ended');
    DialogsUpdateCarrier2(1);
    if FileArea45 <> 0 then
    begin
      UpdateTransfer(2);
    end;
    if (Num3 = 0) and (SendArea <> 65535) and (DosUti28GetDosUti28(1)>15) then
    begin
      Inc(PFields13(PbFiArea8View[SendArea])^.v);
      TermKeysUpdateTime(1, 0);
    end;
    ColoSeleUpdateColoSele28;
    ErroStatGetErroStat2 := Value14;
    if WritArea46 = 1 then
    begin
      UpdateDosUti24(WritArea15Ptr, ModeArea8);
      WritReseUpdateWritRese21;
      WritArea48 := Num5;
      WritArea49 := Num4;
      ObjeArea6 := Value11;
      WritArea50 := Value12;
      WritArea51 := Value13;
      WritReseUpdateOpen(1);
    end;
  end;
end;

end.
