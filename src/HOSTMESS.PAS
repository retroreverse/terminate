{ Host message/bulletin functions. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit HostMess;
interface
uses Imports;
function GetAnswer(Arg4: byte; Arg: byte; Arg2: byte): TStr40;
procedure HostMessUpdateMenu;
procedure UpdateDirectory(Arg2: TStr79);
procedure HostMessWriteWrite(Arg2: string);
procedure UpdateHostMess(Arg2: string);
function GetHostMess(Arg2: byte): boolean;
procedure HostMessWriteWrite2;
procedure HostMessSetClose(Arg2: string);
procedure HostMessUpdateHostMess(Arg4: string; Arg2: string);
procedure SetHostMess;
procedure SetMenu(Arg3: byte; Arg: TStr12; Arg2: byte);
procedure HostMessWriteClose(Arg4: TStr70; Arg2: TStr70);
procedure HostMessReadReset(Arg: string; Arg2: byte);
function HostMessGetHostMess(var Arg2): boolean;
function HostMessOpenFile: boolean;
procedure HostMessSetReset;
procedure HostMessUpdateProtocol2;
implementation

{ Update Temp2. }
function GetAnswer(Arg4: byte; Arg: byte; Arg2: byte): TStr40;
var
  Temp: TByteArray1;  { temp }
  Temp2: TStr50;  { temp2 }

begin
  if Arg4<>0 then begin
    Temp2 := 'Answer-';
  end else begin
    Temp2 := 'Ignore-';
  end;
  if Arg<>0 then begin
    Temp2 := Temp2+'  Users -';
  end else begin
    Temp2 := Temp2+'No Users-';
  end;
  if Arg2<>0 then begin
    Temp2 := Temp2+'Requests';
  end else begin
    Temp2 := Temp2+' No Req ';
  end;
  GetAnswer := Temp2;
end;


{ Call TermKeysUpdateTermKeys19 and PFields. }
procedure HostMessUpdateMenu;

begin
  if UserArea62=0 then begin
    TermKeysUpdateTermKeys19('No password defined in security menu', 1);
  end else begin
    PFields(HostArea15)^.f := true;
    TermKeysUpdateTermKeys19('System has been secured', 1);
  end;
  LastKey := 0;                                                       { Check the keyboard input. }
end;


{ Call HostMailUpdateHostMail2 and FindFirst. }
procedure UpdateDirectory(Arg2: TStr79);
var
  Temp3: TStr13;  { argument to UpdateDirectory }
  Temp4: TByteArray8;  { temp4 }
  Value: byte;
  Temp5: TByteArray21;  { argument to FindFirst }

begin
  inc(CallArea4);
  if CallArea4>4 then begin
    CallArea4 := 1;
  end;
  if HostArea8 then begin
    HostMailUpdateHostMail2(FormCounGetFormCoun(13));
  end;
  HostMailUpdateHostMail2(#13+ProtArea3View[CallArea4]);
  FindFirst(Arg2+'\'+ImpoArea3, 63, PbSeArea408);                     { Start the directory search. }
  while (DosStatus=0) and not FidoArea18 do begin
    if ord(FileArea50) and 16=16 then begin
      if HostArea8 then begin
        HostMailUpdateHostMail2(FormCounGetFormCoun(10));
      end;
      HostMailUpdateHostMail2(#13'     DIRECTORY  '+Arg2+'\'+FileArea51+#13#10);
    end else begin
      if HostArea8 then begin
        HostMailUpdateHostMail2(FormCounGetFormCoun(3));
      end;
      HostMailUpdateHostMail2(#13+StrUtilCopyText3(NodeArea16, 14)+'  ');
      if HostArea8 then begin
        HostMailUpdateHostMail2(FormCounGetFormCoun(11));
      end;
      HostMailUpdateHostMail2(Arg2+'\'+FileArea51+#13#10);
    end;
    HostMailUpdateHostMail4;
    FindNext(PbSeArea408);                                            { Continue the directory search. }
  end;
  FindFirst(Arg2+'\*.*', 63, Temp5);
  while (DosStatus=0) and not GetHostMail do begin
    if (Temp3<>'.') and ((Temp3<>'..') and (Value and 16=16)) then begin
      UpdateDirectory(Arg2+'\'+Temp3);
    end;
    FindNext(Temp5);
  end;
end;


{ Dispatch on FieldValue and call UpdateOpCrt9, UpdateOpCrt5. }
procedure HostMessWriteWrite(Arg2: string);

begin
  with PView(HostArea15)^ do begin
    case FieldValue of
      1: begin
        UpdateOpCrt9(4, 9, 34, 13);
        if Arg2='ÿþÿ' then begin
          FieldCh := chr(1);
          FieldValue2 := 1;
        end else begin
          UpdateOpCrt5(ord(FieldCh), FieldValue2);
          Arg2 := TrimChars(Arg2, [10]);
          if (FieldCh<>#1) and (Arg2=#13) then begin
            writeln(StdOutput);                                       { Finish the output line. }
          end else begin
            write(StdOutput, Arg2);
          end;
          FieldCh := UpdateOpCrt6;
          FieldValue2 := UpdateOpCrt7;
        end;
      end;
      2: begin
        UpdateOpCrt9(4, 17, 34, 21);
        if Arg2='ÿþÿ' then begin
          FieldCh2 := chr(1);
          FieldValue3 := 1;
        end else begin
          UpdateOpCrt5(ord(FieldCh2), FieldValue3);
          Arg2 := TrimChars(Arg2, [10]);
          if (FieldCh2<>#1) and (Arg2=#13) then begin
            writeln(StdOutput);                                       { Finish the output line. }
          end else begin
            write(StdOutput, Arg2);
          end;
          FieldCh2 := UpdateOpCrt6;
          FieldValue3 := UpdateOpCrt7;
        end;
      end;
    end;
  end;
end;


{ Call WriteColourAt. }
procedure UpdateHostMess(Arg2: string);

begin
  { Display the text with its screen attribute. }
  WriteColourAt(4, 5, UserArea28, PadRight(copy(Arg2, 1, 27), 27));
end;


{ Call WaitTicks and StartClock and compute the return value. }
function GetHostMess(Arg2: byte): boolean;
var
  Letter: byte;  { letter }
  Value2: byte;

begin
  WaitTicks(50);
  StartClock(6);                                                      { Mark the start of the interval. }
  while TermEngGetTermEng9(HostArea12) and (ElapsedSecs(6)<5) do begin
    HostMessWriteWrite(HostArea12);
  end;
  HostMessWriteWrite('ÿþÿ');
  UpdateOpCrt10;
  TermEngClearBuffer;
  GetHostMess := false;
  Letter := 0;
  Value2 := 0;
  if Arg2<>0 then begin
    UpdateHostMess('Initialising device ('+LongStr(word(PFields2(HostArea15)^.f))+')');
  end;
  while (Value2<5) and ((Letter=0) and not GetScreSave) do begin
    inc(Value2);
    if Value2>1 then begin
      if (Value2>2) and (Arg2<>0) then begin
        UpdateHostMess('Initialise try (#'+LongStr(Value2-1)+')');
      end;
      ReportDialogsCarrier2(1);
      ScanMenuFmt(25);
      RunTermEng7;
      ScanMenuFmt(25);
      ReportTermEngAddress(0);
      ScanMenuFmt(25);
    end;
    TermEngClearBuffer;
    ScanMenuFmt(25);
    if PFields2(HostArea15)^.f=1 then begin
      TermEngWriteWrite10(HostArea30, 0);
    end else begin
      TermEngWriteWrite10(HostArea88, 0);
    end;
    HostMessWriteWrite(#13);
    StartClock(6);                                                    { Mark the start of the interval. }
    while (ElapsedSecs(6)<5) and ((Letter=0) and not GetScreSave) do begin
      while TermEngGetTermEng9(HostArea12) and (ElapsedSecs(6)<4) do begin
        HostMessWriteWrite(HostArea12);
      end;
      if pos(TermKeysGetTermKeys33(ModeArea45), UpdateApmiApmo4(HostLine))<>0 then begin
        GetHostMess := true;
        Letter := 1;
      end;
    end;
    WaitTicks(25);
    StartClock(6);                                                    { Mark the start of the interval. }
    while TermEngGetTermEng9(HostArea12) and (ElapsedSecs(6)<5) do begin
      HostMessWriteWrite(HostArea12);
    end;
  end;
  if Letter=0 then begin
    ReportDialogsCarrier2(1);
    ScanMenuFmt(25);
    RunTermEng7;
    ScanMenuFmt(25);
    ReportTermEngAddress(0);
    ScanMenuFmt(25);
  end;
  if not GetScreSave and (PFields2(HostArea15)^.f=1) then begin
    WriteReceive(HostArea37, 1);
  end;
  if EngArea24=#5 then begin
    PFields3(DigiArea7)^.f := 1;
  end;
  HostMailUpdateCarrier;
end;


{ Write "BAUD-R,". }
procedure HostMessWriteWrite2;
var
  Temp6: TByteArray256;  { temp6 }
  Temp7: TByteArray256;  { temp7 }
  Num: word;
  Total: word;  { argument to ZeroPad }
  Num2: word;
  Temp8: TByteArray4;  { temp8 }
  Temp9: text absolute Temp7;  { file used by HostMessWriteWrite2 }
  Temp10: text absolute Temp6;  { file used by HostMessWriteWrite2 }
  Temp11: TFields21 absolute Temp7;
  Temp12: TFields21 absolute Temp6;

begin
  assign(Temp9, StarArea19+'DORINFO1.DEF');                           { Associate the file with its DOS name. }
  assign(Temp10, StarArea19+'DOOR.SYS');
  erase(Temp11);
  if ioresult=0 then begin
  end;
  erase(Temp12);
  if ioresult=0 then begin
  end;
  if HostArea63<>0 then begin
    rewrite(Temp9);
    if ioresult=0 then begin                                          { Check the file operation. }
      {$I+}writeln(Temp9, HostArea51); {$I-}
      {$I+}writeln(Temp9, WordAt(ImpoArea9, 1)); {$I-}
      {$I+}writeln(Temp9, TrimLeft(SkipWord(ImpoArea9, 1))); {$I-}
      if PFields4(HostArea15)^.f then begin
        {$I+}writeln(Temp9, 'COM'+LongStr(word(ord(ModeArea5)))); {$I-}
      end else begin
        {$I+}writeln(Temp9, 'COM0'); {$I-}
      end;
      if PFields4(HostArea15)^.f then begin
        {$I+}write(Temp9, LongStr(ModeArea6)); {$I-}
      end else begin
        {$I+}write(Temp9, chr(48)); {$I-}
      end;
      {$I+}writeln(Temp9, ' BAUD-R,'+ModeArea9+','+LongStr(word(ModeArea7))+','+LongStr(word(ord(ModeArea8)))); {$I-}
      {$I+}writeln(Temp9, chr(48)); {$I-}
      {$I+}writeln(Temp9, WordAt(PFields5(HostArea15)^.f, 1)); {$I-}
      {$I+}writeln(Temp9, TrimLeft(SkipWord(PFields5(HostArea15)^.f, 1))); {$I-}
      if PFields6(HostArea15)^.f<>0 then begin
        {$I+}writeln(Temp9, PFields7(HostArea15)^.f); {$I-}
      end else if PFields8(HostArea15)^.f<>0 then begin
        {$I+}writeln(Temp9, PFields9(HostArea15)^.f); {$I-}
      end else if PFields10(HostArea15)^.f<>0 then begin
        {$I+}writeln(Temp9, PFields11(HostArea15)^.f); {$I-}
      end else begin
        {$I+}writeln(Temp9, PFields12(HostArea15)^.f); {$I-}
      end;
      if HostArea8 then begin
        {$I+}writeln(Temp9, chr(49)); {$I-}
      end else begin
        {$I+}writeln(Temp9, chr(48)); {$I-}
      end;
      if PFields13(HostArea15)^.f='S' then begin
        {$I+}writeln(Temp9, '100'); {$I-}
      end else if PFields13(HostArea15)^.f='C' then begin
        {$I+}writeln(Temp9, '50'); {$I-}
      end else if PFields13(HostArea15)^.f='P' then begin
        {$I+}writeln(Temp9, '10'); {$I-}
      end else if PFields13(HostArea15)^.f in ['1'..'9'] then begin
        {$I+}writeln(Temp9, '1'+PFields13(HostArea15)^.f); {$I-}
      end else begin
        {$I+}writeln(Temp9, chr(49)); {$I-}
      end;
      {$I+}writeln(Temp9, LongStr(HostMailGetHostMail2)); {$I-}
      close(Temp9);                                                   { Release the file handle. }
    end;
    rewrite(Temp10);
    if ioresult=0 then begin
      if PFields4(HostArea15)^.f then begin
        {$I+}writeln(Temp10, 'COM'+LongStr(word(ord(ModeArea5)))+':'); {$I-}
      end else begin
        {$I+}writeln(Temp10, 'COM0:'); {$I-}
      end;
      if PFields4(HostArea15)^.f then begin
        {$I+}writeln(Temp10, LongStr(ModeArea6)); {$I-}
      end else begin
        {$I+}writeln(Temp10, chr(48)); {$I-}
      end;
      {$I+}writeln(Temp10, LongStr(word(ModeArea7))); {$I-}
      {$I+}writeln(Temp10, LongStr(word(ord(ModeArea8)))); {$I-}
      if PFields4(HostArea15)^.f then begin
        {$I+}writeln(Temp10, LongStr(DialArea21)); {$I-}
      end else begin
        {$I+}writeln(Temp10, chr(48)); {$I-}
      end;
      {$I+}writeln(Temp10, chr(89)); {$I-}
      {$I+}writeln(Temp10, chr(78)); {$I-}
      {$I+}writeln(Temp10, copy(YesNo(boolean(HostArea34)), 1, 1)); {$I-}
      {$I+}writeln(Temp10, copy(YesNo(boolean(HostArea34)), 1, 1)); {$I-}
      {$I+}writeln(Temp10, PFields5(HostArea15)^.f); {$I-}
      if PFields6(HostArea15)^.f<>0 then begin
        {$I+}writeln(Temp10, PFields7(HostArea15)^.f); {$I-}
      end else if PFields8(HostArea15)^.f<>0 then begin
        {$I+}writeln(Temp10, PFields9(HostArea15)^.f); {$I-}
      end else if PFields10(HostArea15)^.f<>0 then begin
        {$I+}writeln(Temp10, PFields11(HostArea15)^.f); {$I-}
      end else begin
        {$I+}writeln(Temp10, PFields12(HostArea15)^.f); {$I-}
      end;
      {$I+}writeln(Temp10, PFields14(HostArea15)^.f); {$I-}
      {$I+}writeln(Temp10, PFields15(HostArea15)^.f); {$I-}
      {$I+}writeln(Temp10, PFields16(HostArea15)^.f); {$I-}
      if PFields13(HostArea15)^.f='S' then begin
        {$I+}writeln(Temp10, '100'); {$I-}
      end else if PFields13(HostArea15)^.f='C' then begin
        {$I+}writeln(Temp10, '50'); {$I-}
      end else if PFields13(HostArea15)^.f='P' then begin
        {$I+}writeln(Temp10, '10'); {$I-}
      end else if PFields13(HostArea15)^.f in ['1'..'9'] then begin
        {$I+}writeln(Temp10, '1'+PFields13(HostArea15)^.f); {$I-}
      end else begin
        {$I+}writeln(Temp10, chr(49)); {$I-}
      end;
      {$I+}writeln(Temp10, chr(48)); {$I-}
      DaysToDate(PFields17(HostArea15)^.f, Num2);
      {$I+}writeln(Temp10, ZeroPad(Total, 2)+'/'+ZeroPad(Num, 2)+'/'+ZeroPad(Num2, 2)); {$I-}
      {$I+}writeln(Temp10, LongStr(HostMailGetHostMail2*60)); {$I-}
      {$I+}writeln(Temp10, LongStr(HostMailGetHostMail2)); {$I-}
      if HostArea8 then begin
        {$I+}writeln(Temp10, 'GR'); {$I-}
      end else begin
        {$I+}writeln(Temp10, 'NG'); {$I-}
      end;
      {$I+}writeln(Temp10, '24'); {$I-}
      {$I+}writeln(Temp10, chr(78)); {$I-}
      {$I+}writeln(Temp10, chr(48)); {$I-}
      {$I+}writeln(Temp10, chr(48)); {$I-}
      DaysToDate(PFields18(HostArea15)^.f, Num2);
      {$I+}writeln(Temp10, '01/01/99'); {$I-}
      {$I+}writeln(Temp10, chr(48)); {$I-}
      {$I+}writeln(Temp10, chr(90)); {$I-}
      {$I+}writeln(Temp10, chr(48)); {$I-}
      {$I+}writeln(Temp10, chr(48)); {$I-}
      {$I+}writeln(Temp10, chr(48)); {$I-}
      {$I+}writeln(Temp10, '9999'); {$I-}
      {$I+}writeln(Temp10, '01/01/80'); {$I-}
      {$I+}writeln(Temp10, HostArea29); {$I-}
      {$I+}writeln(Temp10, HostArea29); {$I-}
      {$I+}writeln(Temp10, ImpoArea9); {$I-}
      {$I+}writeln(Temp10, PFields5(HostArea15)^.f); {$I-}
      {$I+}writeln(Temp10, '00:00'); {$I-}
      {$I+}writeln(Temp10, chr(89)); {$I-}
      {$I+}writeln(Temp10, chr(89)); {$I-}
      {$I+}writeln(Temp10, chr(89)); {$I-}
      {$I+}writeln(Temp10, '14'); {$I-}
      {$I+}writeln(Temp10, chr(48)); {$I-}
      DaysToDate(PFields17(HostArea15)^.f, Num2);
      {$I+}writeln(Temp10, ZeroPad(Total, 2)+'/'+ZeroPad(Num, 2)+'/'+ZeroPad(Num2, 2)); {$I-}
      {$I+}writeln(Temp10, ZeroPad(MenuFmtGetMenuFmt7 div 60, 2)+':'+ZeroPad(MenuFmtGetMenuFmt7 mod 60, 2)); {$I-}
      {$I+}writeln(Temp10, ZeroPad(PFields19(HostArea15)^.f div 60, 2)+':'+ZeroPad(PFields19(HostArea15)^.f mod 60, 2));
  {$I-}
      {$I+}writeln(Temp10, '999'); {$I-}
      {$I+}writeln(Temp10, chr(48)); {$I-}
      {$I+}writeln(Temp10, chr(48)); {$I-}
      {$I+}writeln(Temp10, chr(48)); {$I-}
      {$I+}writeln(Temp10, PFields20(HostArea15)^.f); {$I-}
      {$I+}writeln(Temp10, chr(48)); {$I-}
      {$I+}writeln(Temp10, chr(48)); {$I-}
      close(Temp10);                                                  { Release the file handle. }
    end;
  end;
end;


{ Associate a path with Temp9. }
procedure HostMessSetClose(Arg2: string);
var
  Temp7: TByteArray256;  { temp7 }
  Temp13: TByteArray256;  { temp13 }
  Temp14: string;  { argument to readln }
  Value3: boolean;
  Temp15: TByteArray1;  { temp15 }
  Temp16: TStr79;  { TrimChars result }
  Temp17: TByteArray128;  { temp17 }
  Temp9: text absolute Temp7;
  Temp18: text absolute Temp13;  { file used by HostMessSetClose }
  Value4: byte absolute Temp16;
  Temp19: TFields22 absolute Temp14;
  Temp20: TFields21 absolute Temp17;  { file used by HostMessSetClose }
  Temp21: TFields21 absolute Temp7;
  Temp22: TFields21 absolute Temp13;

begin
  assign(Temp9, HostArea29+'T-HOLD.BBS');                             { Associate the file with its DOS name. }
  assign(Temp18, HostArea29+'T-HOLD.TMP');
  reset(Temp9);
  if ioresult=0 then begin
    rewrite(Temp18);
    if ioresult=0 then begin
      Arg2 := UpdateApmiApmo4(Arg2);
      {$I+}while not eof(Temp9) do begin{$I-}
        {$I+}readln(Temp9, Temp14); {$I-}
        if (LastKey<>291) and (UpdateApmiApmo4(TrimLeft(TrimRight(SkipWord(Temp14, 1))))=Arg2) then begin
          Temp16 := TrimChars(WordAt(Temp14, 1), [94]);
          if (Value4<>0) and (GetFaxTabl(Temp16) and (FaxTablSetReset(Temp16)>0)) then begin
            Value3 := Temp19.f=94;
            if HostArea8 then begin
              HostMailUpdateHostMail2(FormCounGetFormCoun(3));
            end;
            HostMailUpdateHostMail2(#13#10#10+PFields23(PPointer(HostArea15)^)^.f);
            if HostArea8 then begin
              HostMailUpdateHostMail2(FormCounGetFormCoun(11));
            end;
            HostMailUpdateHostMail2(FaxTablGetFaxTabl2(Temp16)+#13#10);
            if HostArea8 then begin
              HostMailUpdateHostMail2(FormCounGetFormCoun(15));
            end;
            HostMailUpdateHostMail2(#13#10+PFields24(PPointer(HostArea15)^)^.f);
            repeat
              LastKey := HostMailWriteWrite(1);                       { Check the keyboard input. }
            until (LastKey=291) or ((LastKeyCh=PFields25(HostArea15)^.f) or ((LastKeyCh=PFields26(HostArea15)^.f) or (
  LastKey=13)));
            HostMailUpdateHostMail2(#13#10);
            if PFields4(HostArea15)^.f and ((LastKeyCh=PFields26(HostArea15)^.f) and (SetuArea10<>187)) then begin
              if HostArea8 then begin
                HostMailUpdateHostMail2(FormCounGetFormCoun(14));
              end;
              HostMailUpdateHostMail2(#13#10'This function is only available in Terminate PROFESSIONAL');
              HostMailUpdateHostMail2(#13#10'Please ask your sysop to upgrade'#13#10#10);
              HostMailUpdateHostMail3;
              LastKey := 0;                                           { Check the keyboard input. }
            end;
            if (LastKeyCh=PFields26(HostArea15)^.f) or (LastKey=13) then begin
              repeat
                repeat
                until HostMessGetHostMess(PFields27(HostArea15)^.f) or (LastKey=291);
                HostMessUpdateHostMess(AddBackslash(FaxTablGetFaxTabl3(Temp16)), FaxTablGetFaxTabl2(Temp16));
                if HostArea8 then begin
                  HostMailUpdateHostMail2(FormCounGetFormCoun(3));
                end;
                HostMailUpdateHostMail2(#13#10#10+PFields28(PPointer(HostArea15)^)^.f);
                repeat
                  LastKey := HostMailWriteWrite(1);                   { Check the keyboard input. }
                until (LastKey=291) or ((LastKeyCh=PFields29(HostArea15)^.f) or (LastKeyCh=PFields30(HostArea15)^.f));
                HostMailUpdateHostMail2(#13#10);
                if LastKeyCh=PFields29(HostArea15)^.f then begin
                  if HostArea8 then begin
                    HostMailUpdateHostMail2(FormCounGetFormCoun(7));
                  end;
                  HostMailUpdateHostMail2(#13#10+PFields31(PPointer(HostArea15)^)^.f);
                  repeat
                    LastKey := HostMailWriteWrite(1);
                  { Check the keyboard input. }
                  until (LastKey=291) or ((LastKeyCh=PFields32(HostArea15)^.f) or ((LastKeyCh=PFields33(HostArea15)^.f)
  or (
    LastKeyCh=PFields34(HostArea15)^.f)));
                  HostMailUpdateHostMail2(#13#10);
                  if (LastKeyCh=PFields32(HostArea15)^.f) or (LastKey=291) then begin
                    {$I+}writeln(Temp18, Temp14); {$I-}
                  end;
                end else if LastKeyCh=PFields30(HostArea15)^.f then begin
                  if Value3 then begin
                    assign(Temp20, Temp16);
                    erase(Temp20);
                    NodeArea8 := ioresult;                            { Check the file operation. }
                  end;
                  LastKey := ord(PFields29(HostArea15)^.f);
                end;
              until (LastKey=291) or ((LastKeyCh=PFields29(HostArea15)^.f) or (LastKeyCh=PFields34(HostArea15)^.f));
            end else begin
              {$I+}writeln(Temp18, Temp14); {$I-}
            end;
          end;
        end else begin
          {$I+}writeln(Temp18, Temp14); {$I-}
        end;
      end;
      close(Temp9);                                                   { Release the file handle. }
      NodeArea8 := ioresult;
      close(Temp18);
      NodeArea8 := ioresult;
      erase(Temp21);
      NodeArea8 := ioresult;
      rename(Temp22, HostArea29+'T-HOLD.BBS');
      NodeArea8 := ioresult;
      FindFirst(HostArea29+'T-HOLD.BBS', 32, PbSeArea408);
      if (DosStatus=0) and (pointer(NodeArea16)=nil) then begin
        erase(Temp22);                                                { Remove the file from disk. }
      end;
      NodeArea8 := ioresult;
      NodeArea8 := ioresult;
    end;
  end;
end;


{ Update Total3, XferArea2, Total and call ApAbsPclSetStatus2. }
procedure HostMessUpdateHostMess(Arg4: string; Arg2: string);
var
  Total: longint;  { total }
  Num2: word;
  Temp23: TStr13;  { temp23 }
  Total2: longint;  { total2 }
  Temp24: TByteArray26;  { temp24 }
  Total3: longint;  { total3 }
  ArgView: byte absolute Arg2;
  Value5: byte absolute Num2;

  { Update Total3, XferArea2, Total and call HostMailUpdateHostMail2. }
  procedure HostMessUpdateProtocol(Arg12: TStr79; Arg13: TStr79; Arg14: longint);

  begin
    if HostArea8 then begin
      HostMailUpdateHostMail2(FormCounGetFormCoun(7));
    end;
    HostMailUpdateHostMail2(' '+PadRight(Arg12, 14));
    if HostArea8 then begin
      HostMailUpdateHostMail2(FormCounGetFormCoun(3));
    end;
    HostMailUpdateHostMail2(PadRight('('+TrimLeft(StrUtilCopyText3(Arg14, 14))+')', 20));
    if Arg14+Total<Total3 then begin
      ApAbsPclSetStatus3(ExtPArea, XferArea, Arg13);
      inc(Total, Arg14);
    end else begin
      if HostArea8 then begin
        HostMailUpdateHostMail2(FormCounGetFormCoun(12));
      end;
      HostMailUpdateHostMail2(PFields35(PPointer(HostArea15)^)^.f);
    end;
    HostMailUpdateHostMail2(#13#10);
  end;


begin
  if (ArgView<>0) or (PFields36(HostArea15)^.f>0) then begin
    Total3 := DialArea21 div 10*60*HostMailGetHostMail2;
    XferArea2 := 8000;
    ApAbsPclSetStatus2(ExtPArea, XferArea, XferArea2);
    Total := 0;
    for Num2 := 1 to PFields36(HostArea15)^.f do begin
      { Start the directory search. }
      FindFirst(PItems(PFields37(HostArea15)^.f)^[Num2], 32, Temp24);
      if DosStatus=0 then begin
        HostMessUpdateProtocol(Temp23, PItems(PFields37(HostArea15)^.f)^[Num2], Total2);
      end;
    end;
    Num2 := 1;
    while length(WordAt(Arg2, Value5))<>0 do begin
      FindFirst(Arg4+WordAt(Arg2, Value5), 32, Temp24);
      while DosStatus=0 do begin
        HostMessUpdateProtocol(Temp23, Arg4+Temp23, Total2);
        FindNext(Temp24);                                             { Continue the directory search. }
      end;
      inc(Num2);
    end;
    if (XferArea<>nil) and (Total>0) then begin
      if HostArea8 then begin
        HostMailUpdateHostMail2(FormCounGetFormCoun(14));
      end;
      HostMailUpdateHostMail2(#10+PFields38(PPointer(HostArea15)^)^.f+StrUtilCopyText3(Total, 14)+#13#10);
      if HostArea8 then begin
        HostMailUpdateHostMail2(FormCounGetFormCoun(7));
      end;
      HostMailUpdateHostMail2(#10+PFields39(PPointer(HostArea15)^)^.f+#13#10#10);
      PFields40(HostArea15)^.f := 0;
      LastKey := 0;                                                   { Check the keyboard input. }
      while (LastKey<>13) and ((LastKeyCh<>PFields41(HostArea15)^.f) and ((LastKeyCh<>PFields42(HostArea15)^.f) and (
  LastKey<>291))) do
    begin
        LastKey := HostMailWriteWrite(1);
      end;
      if LastKeyCh=PFields42(HostArea15)^.f then begin
        LastKey := 13;
        PFields40(HostArea15)^.f := 1;
      end;
      if LastKey=13 then begin
        UpdateHostMail;
        if HostArea8 then begin
          HostMailUpdateHostMail2(FormCounGetFormCoun(11));
        end;
        HostMailUpdateHostMail2('Protocol: '+GetDialogsProtocol(PFields27(HostArea15)^.f)+#13#10);
        if HostArea8 then begin
          HostMailUpdateHostMail2(FormCounGetFormCoun(7));
        end;
        HostMailUpdateHostMail2(PFields43(PPointer(HostArea15)^)^.f+#13#10);
        if PFields27(HostArea15)^.f<=9 then begin
          case PFields27(HostArea15)^.f of
            1: begin
              FileArea19 := chr(6);
            end;
            2: begin
              FileArea19 := chr(10);
              PutString(EngArea8, 'ZAP');
            end;
            3: begin
              FileArea19 := chr(8);
            end;
            4: begin
              FileArea19 := chr(0);
            end;
            5: begin
              FileArea19 := chr(2);
            end;
            6: begin
              FileArea19 := chr(3);
            end;
            7: begin
              FileArea19 := chr(4);
            end;
            8: begin
              FileArea19 := chr(5);
            end;
            9: begin
              FileArea19 := chr(7);
            end;
          end;
          ExtProtoUpdateExtProto10(longint(EngArea8), 0, ord(FileArea19), 0, '');
        end else begin
          with PView2(@CnstArea17View[PFields27(HostArea15)^.f].a)^ do begin
            PbFiArea2 := XferWinWriteWrite(CnstArea63View[PFields27(HostArea15)^.f].a);
            UpdateProtHelp(ExtPArea, longint(EngArea8));
            PFields45(PPointer(ExtPArea)^)^.f := 1;
            PFields46(PPointer(ExtPArea)^)^.f := 0;
            SetNextFileFunc(ExtPArea, @ApAbsPclSetStatus4);
            SetFileList(ExtPArea, longint(XferArea));
            FidoArea18 := false;
            while ApAbsPclSetStatus4(ExtPArea, ImpoArea3) do begin
              ImpoArea3 := ExpandEnv(ImpoArea3);
              if not FidoArea18 and (FieldValue4<>0) then begin
                PbSeArea417 := ApmiApmoGetApmiApmo8(ImpoArea3);
                if not ChangeFaxTabl(PbSeArea417) then begin
                end;
                FidoArea18 := true;
              end;
              if (FieldValue4<>0) and ((PbSeArea417=ApmiApmoGetApmiApmo8(ImpoArea3)) and (ord(PbFiArea2Ch)+length(
  ApmiApmoGetApmiApmo6(ImpoArea3))+
    1<255)) then begin
                PbFiArea2 := PbFiArea2+' '+ApmiApmoGetApmiApmo6(ImpoArea3);
              end else if ord(PbFiArea2Ch)+ImpoArea3Value+1<255 then begin
                PbFiArea2 := PbFiArea2+' '+ImpoArea3;
              end;
            end;
            ProtHelpUpdateProtHelp2(ExtPArea);
            ImpoArea3Value := 0;
            if not GetStrUtil8([58, 92], FieldText) and (SetuArea90<>0) then begin
              if pos(':', SetuArea90View)=0 then begin                { Locate the text in the string. }
                ImpoArea3 := StarArea19+SetuArea90View;
              end else begin
                ImpoArea3 := SetuArea90View;
              end;
            end;
            if pos('.BAT', FieldText)=0 then begin
              RunExternalProgram(ImpoArea3+FieldText, PbFiArea2, 0, 0, 1);
            end else begin
              RunExternalProgram(GetEnv('COMSPEC')+' /C '+ImpoArea3+FieldText, PbFiArea2, 0, 0, 1);
            end;
          end;
        end;
        HostMailUpdateHangup;
        TermEngClearBuffer;
        if PFields40(HostArea15)^.f<>0 then begin
          HostMailUpdateHostMail5('GOODBYE', 0);
          ApComUpdateApCom13(EngArea8, Secs2Tics(5));
          WaitTicks(300);
          if PFields4(HostArea15)^.f then begin
            ReportDialogsCarrier2(0);
          end;
          RunTermEng3('User off-line');
          LastKey := 291;                                             { Check the keyboard input. }
        end;
      end;
      PFields36(HostArea15)^.f := 0;
    end else begin
      HostMailUpdateHostMail2(PFields47(PPointer(HostArea15)^)^.f+#13#10);
      WaitTicks(100);
    end;
    ApAbsPclUpdateApAbsPcl18(longint(ExtPArea), XferArea, XferArea2);
  end;
end;


{ Associate a path with PbFiArea18. }
procedure SetHostMess;
var
  Letter: word;  { HostMailWriteWrite result }
  Temp25: TStr5;  { argument to HostMailGetHostMail3 }
  Value6: byte absolute Temp25;
  Value7: byte absolute Letter;

begin
  repeat
    HostMailUpdateHostMail5('BULLETIN', 1);
    Value6 := 0;
    if HostArea8 then begin
      HostMailUpdateHostMail2(FormCounGetFormCoun(3));
    end;
    HostMailUpdateHostMail2(#13#10+PFields48(PPointer(HostArea15)^)^.f);
    if HostArea8 then begin
      HostMailUpdateHostMail2(FormCounGetFormCoun(11));
    end;
    HostMailGetHostMail3(Temp25, 3, 3);
    HostMailUpdateHostMail2(#13#10);
    if Value6<>0 then begin
      if HostArea8 then begin
        HostMailUpdateHostMail2(FormCounGetFormCoun(7));
      end;
      { Associate the file with its DOS name. }
      assign(PbFiArea18, HostArea29+'BULLE'+ZeroPad(LeadingNumber(Temp25), 3)+'.TXT');
      if HostMessOpenFile then begin
        HostMailUpdateHostMail2(#13#10+PFields49(PPointer(HostArea15)^)^.f);
        Letter := HostMailWriteWrite(1);
        if ((Value7=PFields50(HostArea15)^.f) or (Value7=PFields51(HostArea15)^.f)) and HostMessGetHostMess(PFields27(
  HostArea15)^.f) then begin
          UpdateHostMail;
          if Value7=PFields50(HostArea15)^.f then begin
            HostMessUpdateHostMess(HostArea29, 'BULLE'+ZeroPad(LeadingNumber(Temp25), 3)+'.TXT');
          end else begin
            HostMessUpdateHostMess(HostArea29, 'BULLETIN.ASC BULLE???.TXT');
          end;
        end;
      end;
      Temp25 := ' ';
      Letter := 0;
    end;
  until (Value6=0) or (Letter=291);
end;


{ Associate a path with Temp28. }
procedure SetMenu(Arg3: byte; Arg: TStr12; Arg2: byte);
var
  Num3: word;
  Temp26: TByteArray256;  { temp26 }
  Letter2: char;  { letter2 }
  Value8: byte;
  Temp27: TByteArray1050;  { argument to fillchar }
  Temp28: text absolute Temp26;  { file used by SetMenu }
  Temp29: TItems3 absolute Temp27;
  Temp30: TFields54 absolute Temp27;
  Value9: byte absolute Num3;

begin
  if Arg2>=5 then begin
    TermKeysUpdateTermKeys19('To many sub-public menus', 1);
  end else begin
    if Arg3<>0 then begin
      assign(Temp28, HostArea29+'T-PUBLIC.BBS');                      { Associate the file with its DOS name. }
    end else begin
      assign(Temp28, HostArea29+Arg+'.BBS');
    end;
    reset(Temp28);
    if ioresult<>0 then begin
      TermKeysUpdateTermKeys19('Public menu definition missing', 1);
    end else begin
      Value8 := 0;
      fillchar(Temp27, 1050, 0);
      {$I+}while (Value8<25) and not eof(Temp28) do begin{$I-}
        readln(Temp28, PbFiArea2);                                    { Read through the end of the line. }
        PbFiArea2 := TrimLeft(PbFiArea2);
        if (PbFiArea2Ch<>#0) and (HostArea11<>'%') then begin
          inc(Value8);
          Temp29[Value8].a := StrUtilGetStrUtil43(WordAt(PbFiArea2, 1));
          Temp30.f[Value8].a := UpdateApmiApmo4(copy(WordAt(PbFiArea2, 2), 1, 40));
        end;
      end;
      close(Temp28);
      if ioresult=0 then begin
        repeat
          if Arg3<>0 then begin
            HostMailUpdateHostMail5('PUBLIC', 0);
          end else begin
            HostMailUpdateHostMail5(Arg, 0);
          end;
          if HostArea8 then begin
            HostMailUpdateHostMail2(FormCounGetFormCoun(3));
          end;
          HostMailUpdateHostMail2(#13#10+PFields55(PPointer(HostArea15)^)^.f);
          if HostArea8 then begin
            HostMailUpdateHostMail2(FormCounGetFormCoun(11));
          end;
          Num3 := HostMailWriteWrite(1);
          if (Value9=PFields56(HostArea15)^.f) or (Num3=13) and ((Arg2=1) and ((HostArea61=2) and (PFields57(
  HostArea15)^.f='N'))) then begin
            HostMailUpdateUser;
            if Num3<>291 then begin
              Num3 := 0;
            end;
          end else begin
            Letter2 := chr(0);
            for CallArea4 := 1 to Value8 do begin
              if Temp29[CallArea4].a=Value9 then begin
                Letter2 := CallArea4Ch;
              end;
            end;
            if Letter2<>#0 then begin
              { Extract the required part of the string. }
              if copy(Temp30.f[ord(Letter2)].a, 1, 8)='SUBMENU:' then begin
                SetMenu(0, copy(Temp30.f[ord(Letter2)].a, 9, 8), Arg2+1);
              end else begin
                UpdateHostMail;
                if HostMessGetHostMess(PFields27(HostArea15)^.f) then begin
                  UpdateHostMail;
                  HostMessUpdateHostMess(FaxTablGetFaxTabl3(Temp30.f[ord(Letter2)].a), FaxTablGetFaxTabl2(Temp30.f[ord(
  Letter2)].a));
                end;
              end;
            end;
          end;
        until (Num3=291) or (Num3=13);
      end;
    end;
  end;
end;


{ Write "[MSGBEGIN]" and other text. }
procedure HostMessWriteClose(Arg4: TStr70; Arg2: TStr70);
var
  ArgView2: byte absolute Arg4;
  ArgView3: byte absolute Arg2;

begin
  PbSeArea417 := RepeatChar(61, 79);
  NodeArea17 := PFields58(PPointer(HostArea15)^)^.f+ReplaceChars(MenuFmtGetMenuFmt6, [32], 48)+' '+MenuFmtReadTime2;
  PbSeArea418 := PFields59(PPointer(HostArea15)^)^.f+PFields5(HostArea15)^.f;
  FidoArea44 := PFields60(PPointer(HostArea15)^)^.f;
  PbSeArea419 := PFields61(PPointer(HostArea15)^)^.f;
  FidoArea45 := RepeatChar(61, 79);
  UpdateHostMail;
  if HostArea8 then begin
    HostMailUpdateHostMail2(FormCounGetFormCoun(15));
  end;
  HostMailUpdateHostMail2(PFields62(PPointer(HostArea15)^)^.f+#13#10);
  if HostArea8 then begin
    HostMailUpdateHostMail2(FormCounGetFormCoun(7));
  end;
  HostMailUpdateHostMail2(PbSeArea417+#13#10);
  for CallArea4 := 2 to 3 do begin
    if HostArea8 then begin
      HostMailUpdateHostMail2(FormCounGetFormCoun(3));
    end;
    HostMailUpdateHostMail2(copy(CnstArea54View[CallArea4], 1, 10));
    if HostArea8 then begin
      HostMailUpdateHostMail2(FormCounGetFormCoun(11));
    end;
    HostMailUpdateHostMail2(copy(CnstArea54View[CallArea4], 11, 255)+#13#10);
  end;
  if HostArea8 then begin
    HostMailUpdateHostMail2(FormCounGetFormCoun(3));
  end;
  HostMailUpdateHostMail2(copy(FidoArea44, 1, 10));
  if HostArea8 then begin
    HostMailUpdateHostMail2(FormCounGetFormCoun(11));
  end;
  HostMailGetHostMail3(Arg4, 50, 0);
  HostMailUpdateHostMail2(#13#10);
  if ArgView2<>0 then begin
    FidoArea44 := FidoArea44+Arg4;
    if HostArea8 then begin
      HostMailUpdateHostMail2(FormCounGetFormCoun(3));
    end;
    HostMailUpdateHostMail2(PbSeArea419);
    if HostArea8 then begin
      HostMailUpdateHostMail2(FormCounGetFormCoun(11));
    end;
    HostMailGetHostMail3(Arg2, 65, 0);
    HostMailUpdateHostMail2(#13#10);
    if ArgView3<>0 then begin
      PbSeArea419 := PbSeArea419+Arg2;
      if HostArea8 then begin
        HostMailUpdateHostMail2(FormCounGetFormCoun(7));
      end;
      HostMailUpdateHostMail2(FidoArea45+#13#10);
      if HostArea8 then begin
        HostMailUpdateHostMail2(FormCounGetFormCoun(15));
      end;
      HostMailUpdateHostMail2(PFields63(PPointer(HostArea15)^)^.f+#13#10);
      if HostArea8 then begin
        HostMailUpdateHostMail2(FormCounGetFormCoun(7));
      end;
      HostMailUpdateHostMail2(RepeatChar(61, 79)+#13#10);
      if HostArea8 then begin
        HostMailUpdateHostMail2(FormCounGetFormCoun(3));
      end;
      assign(PbFiArea18, HostArea29+'T-MSG.TMP');                     { Associate the file with its DOS name. }
      {$I+}settextbuf(PbFiArea18, FidoArea43, 4096); {$I-}
      rewrite(PbFiArea18);
      if ioresult=0 then begin
        {$I+}writeln(PbFiArea18, '[MSGBEGIN]'); {$I-}
        for CallArea4 := 1 to 6 do begin
          {$I+}writeln(PbFiArea18, CnstArea54View[CallArea4]); {$I-}
        end;
        {$I+}writeln(PbFiArea18); {$I-}
        CallArea5 := 0;
        repeat
          inc(CallArea5, 1);
          PbFiArea2Ch := chr(0);
          HostMailGetHostMail3(PbFiArea2, 79, 4);
          HostMailUpdateHostMail2(#13#10);
          { Locate the text in the string. }
          if pos('/SAVE', UpdateApmiApmo4(PbFiArea2))=0 then begin
            {$I+}writeln(PbFiArea18, PbFiArea2); {$I-}
          end;
        until (CallArea5>200) or ((LastKey=291) or ((LastKey=65535) or (pos('/SAVE', UpdateApmiApmo4(PbFiArea2))<>0)));
        {$I+}writeln(PbFiArea18, '[MSGEND]'); {$I-}
        close(PbFiArea18);
        if ioresult=0 then begin
        end;
        if CallArea5>1 then begin
          if HostArea8 then begin
            HostMailUpdateHostMail2(FormCounGetFormCoun(14));
          end;
          HostMailUpdateHostMail2(#13#10+PFields64(PPointer(HostArea15)^)^.f);
          LastKey := 0;                                               { Check the keyboard input. }
          repeat
            LastKey := HostMailWriteWrite(1);
          until (LastKey=291) or ((LastKeyCh=PFields65(HostArea15)^.f) or (LastKeyCh=PFields66(HostArea15)^.f));
          if LastKeyCh=PFields66(HostArea15)^.f then begin
            assign(FidoArea42, HostArea29+'T-MSG.BBS');
            append(FidoArea42);
            if ioresult<>0 then begin
              rewrite(FidoArea42);
              if ioresult<>0 then begin
              end;
            end;
            reset(PbFiArea18);                                        { Open an existing file. }
            if ioresult=0 then begin
              {$I+}while not eof(PbFiArea18) do begin{$I-}
                {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
                {$I+}writeln(FidoArea42, PbFiArea2); {$I-}
              end;
              close(PbFiArea18);
              if ioresult=0 then begin
              end;
            end;
            close(FidoArea42);                                        { Release the file handle. }
            if ioresult=0 then begin
            end;
            if PFields13(HostArea15)^.f='S' then begin
              HostMailUpdateHostMail2(#13#10+PFields67(PPointer(HostArea15)^)^.f);
              repeat
                LastKey := HostMailWriteWrite(1);
              until (LastKey=291) or ((LastKeyCh=PFields68(HostArea15)^.f) or ((LastKeyCh=PFields69(HostArea15)^.f) or (
  LastKey=13)));
              HostMailUpdateHostMail2(#13#10);
              if LastKeyCh=PFields69(HostArea15)^.f then begin
                PbFiArea2Ch := chr(0);
                repeat
                  if HostArea8 then begin
                    HostMailUpdateHostMail2(FormCounGetFormCoun(3));
                  end;
                  HostMailUpdateHostMail2('File: ');
                  if HostArea8 then begin
                    HostMailUpdateHostMail2(FormCounGetFormCoun(11));
                  end;
                  HostMailGetHostMail3(PbFiArea2, 65, 0);
                  HostMailUpdateHostMail2(#13#10);
                  FindFirst(PbFiArea2, 32, PbSeArea408);              { Start the directory search. }
                  if (DosStatus<>0) or (pointer(NodeArea16)=nil) then begin
                    if HostArea8 then begin
                      HostMailUpdateHostMail2(FormCounGetFormCoun(14));
                    end;
                    HostMailUpdateHostMail2('File not found!'#13#10#10);
                  end;
                until (LastKey=291) or ((PbFiArea2Ch=#0) or (DosStatus=0));
                if PbFiArea2Ch<>#0 then begin
                  HostMailUpdateHostMail2(#13#10+PFields70(PPointer(HostArea15)^)^.f);
                  repeat
                    LastKey := HostMailWriteWrite(1);                 { Check the keyboard input. }
                  until (LastKey=291) or ((LastKeyCh=PFields71(HostArea15)^.f) or ((LastKeyCh=PFields72(HostArea15)^.f)
  or (
    LastKey=13)));
                  HostMailUpdateHostMail2(#13#10);
                  if LastKeyCh=PFields72(HostArea15)^.f then begin
                    ImpoArea3 := '^';
                  end else begin
                    ImpoArea3Value := 0;
                  end;
                  assign(PbFiArea18, HostArea29+'T-HOLD.BBS');
                  append(PbFiArea18);                                 { Position at the end of the text file. }
                  NodeArea8 := ioresult;
                  if NodeArea8<>0 then begin
                    rewrite(PbFiArea18);
                    NodeArea8 := ioresult;
                  end;
                  {$I+}writeln(PbFiArea18, ImpoArea3+PbFiArea2+' '+Arg4); {$I-}
                  close(PbFiArea18);
                  if ioresult=0 then begin
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;


{ Associate a path with Temp9. }
procedure HostMessReadReset(Arg: string; Arg2: byte);
var
  Temp7: TByteArray256;  { temp7 }
  Temp13: TByteArray256;  { temp13 }
  Temp14: string;  { argument to readln }
  Value3: byte;
  Temp15: TByteArray1;  { temp15 }
  Total4: longint;  { total4 }
  Total5: longint;  { total5 }
  Value10: byte;
  Value11: byte;
  Value12: byte;
  Temp31: TStr70;  { copy result }
  Temp32: TByteArray1;  { temp32 }
  Temp33: TStr70;  { copy result }
  Temp9: text absolute Temp7;
  Temp18: text absolute Temp13;  { file used by HostMessReadReset }
  Temp11: TFields21 absolute Temp7;
  Temp34: TFields21 absolute Temp13;

begin
  assign(Temp9, HostArea29+'T-MSG.BBS');                              { Associate the file with its DOS name. }
  {$I+}settextbuf(Temp9, FidoArea43, 4096); {$I-}
  reset(Temp9);
  if ioresult=0 then begin
    Total4 := 0;
    Value12 := 0;
    Value10 := 0;
    if Arg2<>0 then begin
      HostMailUpdateHostMail2(#13#10+PFields73(PPointer(HostArea15)^)^.f);
      repeat
        LastKey := HostMailWriteWrite(1);                             { Check the keyboard input. }
      until (LastKey=291) or ((LastKeyCh=PFields74(HostArea15)^.f) or ((LastKeyCh=PFields75(HostArea15)^.f) or (LastKey=
  13)));
      HostMailUpdateHostMail2(#13#10);
      if LastKeyCh=PFields75(HostArea15)^.f then begin
        Value10 := 1;
      end;
    end;
    {$I+}while not eof(Temp9) do begin{$I-}
      {$I+}readln(Temp9, Temp14); {$I-}
      if (LastKey<>291) and (copy(Temp14, 1, 10)='[MSGBEGIN]') then begin
        inc(Total4, 1);
        for Value3 := 1 to 6 do begin
          {$I+}readln(Temp9, CnstArea54View[Value3]); {$I-}
        end;
        { Extract the required part of the string. }
        if (UpdateApmiApmo4(Arg)=UpdateApmiApmo4(TrimRight(copy(FidoArea44, 11, 255)))) or ((PFields13(HostArea15)^.f in
  ['C', 'S']) and (
    UpdateApmiApmo4(TrimRight(copy(FidoArea44, 11, 255)))='SYSOP') or (Value10<>0) and (UpdateApmiApmo4(Arg)=
  UpdateApmiApmo4(TrimRight(
    copy(PbSeArea418, 11, 255))))) then begin
          Value12 := 1;
          UpdateHostMail;
          if HostArea8 then begin
            HostMailUpdateHostMail2(FormCounGetFormCoun(7));
          end;
          HostMailUpdateHostMail2(PbSeArea417+#13#10);
          for Value3 := 2 to 5 do begin
            if HostArea8 then begin
              HostMailUpdateHostMail2(FormCounGetFormCoun(3));
            end;
            HostMailUpdateHostMail2(copy(CnstArea54View[Value3], 1, 10));
            if HostArea8 then begin
              HostMailUpdateHostMail2(FormCounGetFormCoun(11));
            end;
            HostMailUpdateHostMail2(copy(CnstArea54View[Value3], 11, 255)+#13#10);
          end;
          if HostArea8 then begin
            HostMailUpdateHostMail2(FormCounGetFormCoun(7));
          end;
          HostMailUpdateHostMail2(PbSeArea417+#13#10);
          for Value3 := 1 to 6 do begin
            HostMailUpdateHostMail4;
          end;
          Temp31 := copy(PbSeArea418, 11, 255);                       { Extract the required part of the string. }
          Temp33 := copy(PbSeArea419, 11, 255);
          Value11 := 1;
          FidoArea18 := false;
          {$I+}while (Value11<>0) and not eof(Temp9) do begin{$I-}
            {$I+}readln(Temp9, Temp14); {$I-}
            if copy(Temp14, 1, 8)='[MSGEND]' then begin
              Value11 := 0;
            end else if not FidoArea18 then begin
              if HostArea8 then begin
                HostMailUpdateHostMail2(FormCounGetFormCoun(3));
              end;
              HostMailUpdateHostMail2(Temp14+#13#10);
              HostMailUpdateHostMail4;
            end;
          end;
          if HostArea8 then begin
            HostMailUpdateHostMail2(FormCounGetFormCoun(14));
          end;
          HostMailUpdateHostMail2(#13#10+PFields76(PPointer(HostArea15)^)^.f);
          repeat
            LastKey := HostMailWriteWrite(1);                         { Check the keyboard input. }
          until (LastKey=291) or ((LastKeyCh=PFields77(HostArea15)^.f) or ((LastKeyCh=PFields78(HostArea15)^.f) or (
  LastKeyCh=PFields79(
    HostArea15)^.f)));
          HostMailUpdateHostMail2(#13#10);
          if LastKeyCh=PFields79(HostArea15)^.f then begin
            HostMessWriteClose(Temp31, Temp33);
            reset(Temp9);
            if ioresult=0 then begin
              Total5 := Total4;
              {$I+}while not eof(Temp9) and (Total5>1) do begin{$I-}
                {$I+}readln(Temp9, Temp14); {$I-}
                if copy(Temp14, 1, 8)='[MSGEND]' then begin           { Extract the required part of the string. }
                  dec(Total5, 1);
                end;
              end;
            end;
          end;
          if LastKeyCh=PFields78(HostArea15)^.f then begin
            close(Temp9);
            NodeArea8 := ioresult;
            reset(Temp9);
            if ioresult=0 then begin                                  { Check the file operation. }
              assign(Temp18, HostArea29+'T-MSG.TMP');
              rewrite(Temp18);
              if ioresult=0 then begin
                if Total4>1 then begin
                  Total5 := Total4;
                  {$I+}while not eof(Temp9) and (Total5>1) do begin{$I-}
                    {$I+}readln(Temp9, Temp14); {$I-}
                    {$I+}writeln(Temp18, Temp14); {$I-}
                    if copy(Temp14, 1, 8)='[MSGEND]' then begin
                      dec(Total5, 1);
                    end;
                  end;
                end;
                FidoArea18 := false;
                {$I+}while not eof(Temp9) and not FidoArea18 do begin{$I-}
                  {$I+}readln(Temp9, Temp14); {$I-}
                  if copy(Temp14, 1, 8)='[MSGEND]' then begin         { Extract the required part of the string. }
                    FidoArea18 := true;
                  end;
                end;
                {$I+}while not eof(Temp9) do begin{$I-}
                  {$I+}readln(Temp9, Temp14); {$I-}
                  {$I+}writeln(Temp18, Temp14); {$I-}
                end;
                close(Temp9);
                NodeArea8 := ioresult;
                close(Temp18);                                        { Release the file handle. }
                NodeArea8 := ioresult;
                erase(Temp11);
                NodeArea8 := ioresult;
                rename(Temp34, HostArea29+'T-MSG.BBS');
                NodeArea8 := ioresult;
                reset(Temp9);
                if ioresult=0 then begin
                  Total5 := Total4;
                  {$I+}while not eof(Temp9) and (Total5>1) do begin{$I-}
                    {$I+}readln(Temp9, Temp14); {$I-}
                    if copy(Temp14, 1, 8)='[MSGEND]' then begin       { Extract the required part of the string. }
                      dec(Total5, 1);
                    end;
                  end;
                end;
                dec(Total4, 1);
              end;
            end;
          end;
        end;
      end;
    end;
    close(Temp9);                                                     { Release the file handle. }
    NodeArea8 := ioresult;
    if (Value12=0) and (Arg2<>0) then begin
      if HostArea8 then begin
        HostMailUpdateHostMail2(FormCounGetFormCoun(14));
      end;
      HostMailUpdateHostMail2(#13#10+PFields80(PPointer(HostArea15)^)^.f+#13#10);
      WaitTicks(100);
    end;
  end;
end;


{ Update Temp35, LastKey, Letter and call UpdateHostMail. }
function HostMessGetHostMess(var Arg2): boolean;
var
  Letter: char;  { letter }
  Temp35: string;  { RepeatChar result }
  Value13: byte;
  Value14: byte;
  Value15: byte;

begin
  HostMessGetHostMess := false;
  byte(Arg2) := 255;
  UpdateHostMail;
  Value13 := 0;
  Value14 := 0;
  if HostArea80<>1 then begin
    for Value15 := 1 to 9 do begin
      if ProtArea41View[Value15].a then begin
        inc(Value13);
        Value14 := Value15;
      end;
    end;
  end;
  if HostArea80<>0 then begin
    for Value15 := 11 to 22 do begin
      if CnstArea15View[Value15].a then begin
        inc(Value13);
        Value14 := Value15;
      end;
    end;
  end;
  if Value13=1 then begin
    HostMessGetHostMess := true;
    byte(Arg2) := Value14;
  end else begin
    if HostArea8 then begin
      HostMailUpdateHostMail2(FormCounGetFormCoun(14));
    end;
    HostMailUpdateHostMail2(#13#10#10+PFields83(PPointer(HostArea15)^)^.f+#13#10);
    if HostArea8 then begin
      Temp35 := #27'[36mÄ'#27'[0;36mÄ'#27'[1;34mÄ'#27'[0;34m'+RepeatChar(196, 57)+
  #27'[1mÄ'#27'[0;36mÄ'#27'[1mÄ'#27'[0;37m';
    end else begin
      Temp35 := RepeatChar(196, 63);
    end;
    HostMailUpdateHostMail2(Temp35+#13#10);
    if HostArea80<>1 then begin
      for Value15 := 1 to 9 do begin
        if ProtArea41View[Value15].a then begin
          if HostArea8 then begin
            HostMailUpdateHostMail2(FormCounGetFormCoun(7));
          end;
          HostMailUpdateHostMail2('(');
          if HostArea8 then begin
            HostMailUpdateHostMail2(FormCounGetFormCoun(3));
          end;
          HostMailUpdateHostMail2(XferArea9View[Value15].a);
          if HostArea8 then begin
            HostMailUpdateHostMail2(FormCounGetFormCoun(7));
          end;
          HostMailUpdateHostMail2(') '+GetDialogsProtocol(Value15)+#13#10);
        end;
      end;
    end;
    if HostArea80<>0 then begin
      for Value15 := 11 to 22 do begin
        if CnstArea15View[Value15].a then begin
          if HostArea8 then begin
            HostMailUpdateHostMail2(FormCounGetFormCoun(7));
          end;
          HostMailUpdateHostMail2('(');
          if HostArea8 then begin
            HostMailUpdateHostMail2(FormCounGetFormCoun(3));
          end;
          HostMailUpdateHostMail2(CnstArea16View[Value15].a);
          if HostArea8 then begin
            HostMailUpdateHostMail2(FormCounGetFormCoun(7));
          end;
          HostMailUpdateHostMail2(') '+PadRight(CnstArea17View[Value15].a, 21)+CnstArea18View[Value15].a+#13#10);
        end;
      end;
    end;
    HostMailUpdateHostMail2(Temp35+#13);
    LastKey := GetWinPick10(HostMailWriteWrite(1));                   { Check the keyboard input. }
    if LastKey<>13 then begin
      Letter := LastKeyCh;
      if HostArea80<>1 then begin
        for Value15 := 1 to 9 do begin
          if ProtArea41View[Value15].a and (XferArea9View[Value15].a=Letter) then begin
            byte(Arg2) := Value15;
            break;
          end;
        end;
      end;
      if HostArea80<>0 then begin
        for Value15 := 11 to 22 do begin
          if CnstArea15View[Value15].a and (CnstArea16View[Value15].a=Letter) then begin
            byte(Arg2) := Value15;
            break;
          end;
        end;
      end;
      if byte(Arg2)<>255 then begin
        HostMessGetHostMess := true;
      end;
    end;
  end;
end;


{ Update FidoArea18, NodeArea8 and call settextbuf. }
function HostMessOpenFile: boolean;

begin
  HostMessOpenFile := false;
  {$I+}settextbuf(PbFiArea18, FidoArea43, 4096); {$I-}
  reset(PbFiArea18);                                                  { Open an existing file. }
  if ioresult=0 then begin
    HostMessOpenFile := true;
    RunTermEng3('Typed file : '+PFields86(HostArea15)^.f+PbFiArea2);
    PFields87(HostArea15)^.f := 0;
    FidoArea18 := false;
    {$I+}while not eof(PbFiArea18) and (not FidoArea18 and (not TermEngGetTermEng9(HostArea12) and not GetScreSave)) do
  begin{$I-}
      {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
      HostMailUpdateHostMail2(PbFiArea2+#13#10);
      HostMailUpdateHostMail4;
    end;
    close(PbFiArea18);                                                { Release the file handle. }
    NodeArea8 := ioresult;
    HostMailUpdateHostMail3;
  end else begin
    HostMailUpdateHostMail2(#13#10'Could not find file'#13#10);
    WaitTicks(150);
  end;
end;


{ Associate a path with Temp40. }
procedure HostMessSetReset;
var
  Temp6: TByteArray256;  { temp6 }
  Temp36: TByteArray44;  { argument to FindFirst }
  Temp37: TByteArray1;  { temp37 }
  Temp38: TStr200;  { RepeatChar result }
  Total6: longint;  { LeadingNumber result }
  Temp39: string;  { AddBackslash result }
  Temp40: text absolute Temp6;  { file used by HostMessSetReset }

begin
  LastKey := 0;                                                       { Check the keyboard input. }
  PFields87(HostArea15)^.f := 0;
  if HostArea8 then begin
    Temp38 := #27'[36mÄ'#27'[0;36mÄ'#27'[1;34mÄ'#27'[0;34m'+RepeatChar(196, 70)+
    #27'[1mÄ'#27'[0;36mÄ'#27'[1mÄ'#27'[0;37m'#13#10;
  end else begin
    Temp38 := RepeatChar(196, 76)+#13#10;
  end;
  if TermKeysFindTermKeys2('T-FILES.BBS') then begin
    assign(Temp40, HostArea29+'T-FILES.BBS');
  end else begin
    assign(Temp40, 'T-FILES.BBS');                                    { Associate the file with its DOS name. }
  end;
  reset(Temp40);
  if ioresult=0 then begin
    if HostArea8 then begin
      HostMailUpdateHostMail2(#27'[2J');
    end else begin
      HostMailUpdateHostMail2(#12);
    end;
    if HostArea8 then begin
      HostMailUpdateHostMail2(FormCounGetFormCoun(14));
    end;
    HostMailUpdateHostMail2(' Area   Description'#13#10);
    HostMailUpdateHostMail2(Temp38);
    FidoArea18 := false;
    if PFields88(HostArea15)^.f<>0 then begin
      if HostArea8 then begin
        HostMailUpdateHostMail2(FormCounGetFormCoun(11));
      end;
      HostMailUpdateHostMail2(NumberField(0, 5)+'   ');
      if HostArea8 then begin
        HostMailUpdateHostMail2(FormCounGetFormCoun(7));
      end;
      HostMailUpdateHostMail2('Your private area'#13#10);
    end;
    {$I+}while not eof(Temp40) and not FidoArea18 do begin{$I-}
      {$I+}readln(Temp40, PbFiArea2); {$I-}
      ImpoArea3 := UpdateApmiApmo4(WordAt(PbFiArea2, 1));
      { Start the directory search. }
      FindFirst(AddBackslash(WordAt(PbFiArea2, 3))+'*.*', 32, Temp36);
      if (DosStatus<>3) and ((PbFiArea2Ch<>#0) and ((HostArea11<>'%') and HostMailGetHostMail4(char(MailHeader)))) then
  begin
        if HostArea8 then begin
          HostMailUpdateHostMail2(FormCounGetFormCoun(11));
        end;
        HostMailUpdateHostMail2(NumberField(LeadingNumber(WordAt(PbFiArea2, 2)), 5)+'   ');
        if HostArea8 then begin
          HostMailUpdateHostMail2(FormCounGetFormCoun(7));
        end;
        PbFiArea2 := TrimLeft(SkipWord(SkipWord(SkipWord(PbFiArea2, 1), 1), 1));
        HostMailUpdateHostMail2(PbFiArea2+#13#10);
        HostMailUpdateHostMail4;
      end;
    end;
    close(Temp40);                                                    { Release the file handle. }
    NodeArea8 := ioresult;
    HostMailUpdateHostMail2(Temp38);
    if HostArea8 then begin
      HostMailUpdateHostMail2(FormCounGetFormCoun(7));
    end;
    HostMailUpdateHostMail2(#13#10+PFields89(PPointer(HostArea15)^)^.f);
    PbFiArea2Ch := chr(0);
    PFields90(HostArea15)^.f := 1;
    HostMailGetHostMail3(PbFiArea2, 6, 3);
    PFields90(HostArea15)^.f := 0;
    HostMailUpdateHostMail2(#13#10);
    if PbFiArea2Ch<>#0 then begin
      Total6 := LeadingNumber(PbFiArea2);
      if (pointer(Total6)=nil) and (PFields88(HostArea15)^.f<>0) then begin
        PFields86(HostArea15)^.f := AddBackslash(FExpand(PFields91(HostArea15)^.f));
      end else begin
        reset(Temp40);                                                { Open an existing file. }
        if ioresult=0 then begin
          FidoArea18 := false;
          {$I+}while not eof(Temp40) and not FidoArea18 do begin{$I-}
            {$I+}readln(Temp40, PbFiArea2); {$I-}
            ImpoArea3 := UpdateApmiApmo4(WordAt(PbFiArea2, 1));
            Temp39 := AddBackslash(WordAt(PbFiArea2, 3));
            FindFirst(Temp39+'*.*', 32, Temp36);
            if (DosStatus<>3) and ((PbFiArea2Ch<>#0) and ((HostArea11<>'%') and (HostMailGetHostMail4(char(MailHeader))
  and (LeadingNumber(
    WordAt(PbFiArea2, 2))=Total6)))) then begin
              FidoArea18 := true;
            end;
          end;
          close(Temp40);                                              { Release the file handle. }
          NodeArea8 := ioresult;
          if FidoArea18 then begin
            PFields86(HostArea15)^.f := Temp39;
          end else begin
            if HostArea8 then begin
              HostMailUpdateHostMail2(FormCounGetFormCoun(14));
            end;
            HostMailUpdateHostMail2(#13#10'Area not available'#13#10);
            HostMailUpdateHostMail3;
          end;
        end;
      end;
    end;
    LastKey := 0;                                                     { Check the keyboard input. }
  end;
end;


{ Dispatch on LastKey and call UpdateHostMail, HostMailUpdateHostMail2. }
procedure HostMessUpdateProtocol2;

begin
  if HostMessGetHostMess(PFields27(HostArea15)^.f) then begin
    UpdateHostMail;
    LastKey := 0;                                                     { Check the keyboard input. }
    if PFields57(HostArea15)^.f='S' then begin
      if HostArea8 then begin
        HostMailUpdateHostMail2(FormCounGetFormCoun(3));
      end;
      HostMailUpdateHostMail2(#13#10#10'Where to put uploads ?'#13#10#10);
      if HostArea8 then begin
        HostMailUpdateHostMail2(FormCounGetFormCoun(11));
      end;
      HostMailUpdateHostMail2('(1) ');
      if HostArea8 then begin
        HostMailUpdateHostMail2(FormCounGetFormCoun(3));
      end;
      HostMailUpdateHostMail2(PFields92(HostArea15)^.f+#13#10);
      if HostArea8 then begin
        HostMailUpdateHostMail2(FormCounGetFormCoun(11));
      end;
      HostMailUpdateHostMail2('(2) ');
      if HostArea8 then begin
        HostMailUpdateHostMail2(FormCounGetFormCoun(3));
      end;
      HostMailUpdateHostMail2(PFields86(HostArea15)^.f+#13#10);
      LastKey := HostMailWriteWrite(1);                               { Check the keyboard input. }
      case LastKey of
        49: begin
          PbFiArea2 := PFields92(HostArea15)^.f;
        end;
        50: begin
          PbFiArea2 := PFields86(HostArea15)^.f;
        end;
      else
        LastKey := 4095;
      end;
    end else begin
      PbFiArea2 := PFields92(HostArea15)^.f;
      if PFields88(HostArea15)^.f<>0 then begin
        HostMailUpdateHostMail2(PFields93(PPointer(HostArea15)^)^.f+#13#10);
      end;
    end;
    if (LastKey<>291) and (LastKey<>4095) then begin                  { Check the keyboard input. }
      if PFields27(HostArea15)^.f in [1..2, 7..9] then begin
        if HostArea8 then begin
          HostMailUpdateHostMail2(FormCounGetFormCoun(2));
        end;
        HostMailUpdateHostMail2('Protocol: ');
        if HostArea8 then begin
          HostMailUpdateHostMail2(FormCounGetFormCoun(10));
        end;
        HostMailUpdateHostMail2(GetDialogsProtocol(PFields27(HostArea15)^.f)+#13#10);
        if HostArea8 then begin
          HostMailUpdateHostMail2(FormCounGetFormCoun(15));
        end;
        HostMailUpdateHostMail2(#13#10+PFields94(PPointer(HostArea15)^)^.f+#13#10);
        case PFields27(HostArea15)^.f of
          1: begin
            FileArea19 := chr(6);
          end;
          2: begin
            FileArea19 := chr(10);
          end;
          7: begin
            FileArea19 := chr(4);
          end;
          8: begin
            FileArea19 := chr(5);
          end;
          9: begin
            FileArea19 := chr(7);
          end;
        end;
        { Save the screen for the dialogue. }
        OpenWindow(1, ord(ScreenRows), ScreenCols, ScreenRows, EngArea50, EngArea50, 0, 0, char(0), '');
        ExtProtoUpdateExtProto10(longint(EngArea8), 1, ord(FileArea19), 2, PbFiArea2);
        CloseWindow;
        InfoArea4 := chr(18);
      end else if PFields27(HostArea15)^.f in [3..6] then begin
        if HostArea8 then begin
          HostMailUpdateHostMail2(FormCounGetFormCoun(2));
        end;
        HostMailUpdateHostMail2('Protocol: ');
        if HostArea8 then begin
          HostMailUpdateHostMail2(FormCounGetFormCoun(10));
        end;
        HostMailUpdateHostMail2(GetDialogsProtocol(PFields27(HostArea15)^.f)+#13#10);
        if HostArea8 then begin
          HostMailUpdateHostMail2(FormCounGetFormCoun(3));
        end;
        XferArea3 := 0;
        if HostArea8 then begin
          HostMailUpdateHostMail2(FormCounGetFormCoun(11));
        end;
        HostMailGetHostMail3(XferArea3View, 12, 1);
        if XferArea3<>0 then begin
          if HostArea8 then begin
            HostMailUpdateHostMail2(FormCounGetFormCoun(15));
          end;
          HostMailUpdateHostMail2(#13#10#10+PFields94(PPointer(HostArea15)^)^.f+#13#10);
          case PFields27(HostArea15)^.f of
            3: begin
              FileArea19 := chr(8);
            end;
            4: begin
              FileArea19 := chr(0);
            end;
            5: begin
              FileArea19 := chr(2);
            end;
            6: begin
              FileArea19 := chr(3);
            end;
          end;
          { Save the screen for the dialogue. }
          OpenWindow(1, ord(ScreenRows), ScreenCols, ScreenRows, EngArea50, EngArea50, 0, 0, char(0), '');
          ExtProtoUpdateExtProto10(longint(EngArea8), 1, ord(FileArea19), 2, '');
          CloseWindow;
        end;
        InfoArea4 := chr(18);
      end else if PFields27(HostArea15)^.f in [11..22] then begin
        with PView3(@CnstArea17View[PFields27(HostArea15)^.f].a)^ do begin
          if FieldValue5<>0 then begin
            if not ChangeFaxTabl(PbFiArea2) then begin
            end;
          end;
          ImpoArea3Value := 0;
          { Locate the text in the string. }
          if (pos(':', FieldText2)=0) and ((pos('\', FieldText2)=0) and (PbFiArea2Ch<>#0)) then begin
            if pos(':', SetuArea90View)=0 then begin
              ImpoArea3 := StarArea19+SetuArea90View;
            end else begin
              ImpoArea3 := SetuArea90View;
            end;
          end;
          ExtPArea29 := 255;
          if pos('.BAT', FieldText2)=0 then begin
            RunExternalProgram(ImpoArea3+FieldText2, FieldText3, 0, 0, 1);
          end else begin
            RunExternalProgram(GetEnv('COMSPEC')+' /C '+ImpoArea3+FieldText2, ' '+FieldText3, 0, 0, 1);
          end;
        end;
      end;
      FlushInBuffer(longint(EngArea8));
      TermEngClearBuffer;
    end;
    HostMailUpdateHangup;
  end;
end;

end.
