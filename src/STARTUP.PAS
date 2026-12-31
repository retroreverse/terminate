{ Start-up. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit Startup;
interface
uses Imports;
function StartupGetStartup4(Arg12: byte; Arg11: byte): byte;
procedure StartupGetDirectoryInformation;
function StartupGetStartup5(Arg11: string): longint;
procedure StartupUpdateStartup7;
procedure StartupReadKeyError;
function StartupSetReset2: boolean;
procedure StartupUpdateStartup8;
procedure StartupWriteLine;
procedure StartupSetWindowError;
procedure StartupWriteTime;
procedure StartupClearStart;
procedure RunStartup3;
procedure StartupUpdateStartup10;
implementation
procedure StartupWriteLineData; near; forward;
procedure StartupFindFileConfiguration; near; forward;
procedure StartupUpdateStartup9; near; forward;
procedure StartupAssignFile2; near; forward;

function StartupGetStartup4(Arg12: byte; Arg11: byte): byte;
var
  Temp: TByteArray1;
  Num: pointer;
  Value: byte;
  Value2: byte;
  Value3: byte;

begin
  Num := pointer(meml[ExecArea23: $34]);
  Value3 := mem[ExecArea23: $32]-1;
  Value2 := 0;
  for Value := 0 to Value3 do begin
    if PByteArray2(Num)^[Value]<>255 then begin
      case Value of 0..4: begin
        inc(Value2, Arg11);
      end else begin
        inc(Value2);
      end; end;
    end;
  end;
  StartupGetStartup4 := Value2;
end;


procedure StartupGetDirectoryInformation;
var
  Temp2: TStr79;
  Num2: word;
  Num3: word;
  Total: longint;
  Total2: longint;

begin
  Num2 := OpCrArea15;
  Num3 := OpCrArea13;
  Total := memavail;                                                  { Check available heap space. }
  Total2 := maxavail;
  OpenWindow(1, 1, char(80), char(25), UserArea31, UserArea32, 3, 0, HostArea11, ' Runtime information ');
  RunWindows4;
  UserArea95 := UserArea31;
  WriteAt(0, 10, '√'+RepeatChar(196, 78)+'¥');
  WriteAt(0, 14, '√'+RepeatChar(196, 78)+'¥');
  UserArea95 := UserArea32;
  WriteAt(2, 1, 'Free memory     '+LongStr(Total));
  ColourRect(18, 1, 26, 1, ord(UserArea33));
  WriteAt(32, 1, 'Largest block   '+LongStr(Total2));
  ColourRect(48, 1, 56, 1, ord(UserArea33));
  WriteAt(58, 1, 'Directvideo '+YesNo(boolean(OpCrArea11)));
  WriteAt(2, 2, 'Overlay');
  WriteAt(2, 3, 'Costs      '+PadRight(CallArea17, 5)+PadRight(TrimChars(StrUtilDeleteText4(DialArea8), [32]), 14)+
    'Start costs     '+PadRight(TrimChars(StrUtilDeleteText4(DialArea9), [32]), 9)+' Used today  '+TrimChars(
  StrUtilDeleteText4(
    EngArea52), [32]));
  ColourRect(18, 3, 26, 3, ord(UserArea33));
  ColourRect(48, 3, 56, 3, ord(UserArea33));
  ColourRect(70, 3, 77, 3, ord(UserArea33));
  UserArea95 := UserArea33;
  if OverArea5<>0 then begin
    WriteAt(18, 2, 'In EMS');
  end else if OverArea4<>0 then begin
    WriteAt(18, 2, 'In XMS');
  end else begin
    WriteAt(18, 2, 'On disk');
  end;
  UserArea95 := UserArea32;
  Total := GetOverRtl;
  WriteAt(32, 2, 'Ovr Size        '+LongStr(Total div 1024)+'k');
  if Total>OverArea6 then begin
    WriteAt(58, 2, '(Increased '+LongStr((Total-OverArea6) div 1024)+'k)');
  end;
  ColourRect(48, 2, 57, 2, ord(UserArea33));
  WriteAt(2, 4, 'Configuration   ');
  if (UserArea23<>#4) and (ReleaseBuffer<>0) then begin
    WriteAt(18, 4, 'Locked');
  end else begin
    WriteAt(18, 4, KeysArea9);
  end;
  WriteAt(2, 5, 'Connect string  '+copy(DialArea6, 1, 60));
  WriteAt(2, 6, 'Connect speed   '+LongStr(DialArea23));
  WriteAt(2, 7, 'Device          '+CnstAreaView[ord(ExtPArea27)].a);
  getdir(0, Temp2);                                                   { Save the current directory. }
  WriteAt(2, 8, 'Current path    '+copy(Temp2, 1, 60));
  WriteAt(2, 9, 'COMSPEC         '+copy(GetEnv('COMSPEC'), 1, 60));
  ColourRect(18, 4, 78, 9, ord(UserArea33));
  WriteAt(2, 11, '⁄Last incoming⁄ '+copy(HostLine, 196, 60));
  WriteAt(2, 12, '≥             ¿>'+copy(HostLine, 136, 60));
  WriteAt(2, 13, '¿ƒƒƒƒƒƒƒƒƒƒHexƒ>');
  for Num2 := 0 to 29 do begin
    WriteAt(Num2 shl 1+18, 13, VideHelpGetVideHelp3(HostLineView[Num2+226]));
  end;
  WriteAt(58, 6, LongStr(word(StartupGetStartup4(0, 1)))+' handles in use.');
  WriteAt(58, 7, 'Stack: '+LongStr(sptr)+' left.');
  WriteAt(2, 15, 'Phonebook         '+PhonArea2+'.FON');
  WriteAt(2, 16, 'Keyboard in use   '+KeysArea27+'.KBD');
  WriteAt(2, 18, 'Scripts running   '+LongStr(word(StarArea24)));
  WriteAt(2, 19, 'Current script    '+DgroArea171);
  WriteAt(2, 20, 'Kill script');
  WriteAt(2, 23, 'Current costs');
  ColourRect(19, 15, 78, 22, ord(UserArea33));
  PutCellAttr(2, 20, UserArea33);
  PutCellAttr(2, 23, UserArea33);
  UserArea95 := UserArea31;
  WindowsUpdateWindows44(18, 14, '¬'+RepeatChar(179, 9)+'¡');
  while not GetScreSave do begin
    TaskEnvUpdateTaskEnv5;
  end;
  if GetScreSave and not GetWinPick4 then begin
    LastKey := GetWinPick10(ScreSaveGetScreSave);                     { Check the keyboard input. }
    if LastKey=75 then begin
      if StarArea24=0 then begin
        TermKeysUpdateTermKeys19('No scripts are running', 1);
      end else begin
        TermKeysUpdateTermKeys19('Trying to kill script process', 1);
        FaxCArea12 := 1;
        UpdateScreSave(27);
      end;
    end else if LastKey=67 then begin
      DialerUpdateConnect(0);
      WinPickUpdateWinPick20;
    end else begin
      WinPickUpdateWinPick20;
    end;
  end;
  CloseWindow;
end;


function StartupGetStartup5(Arg11: string): longint;
var
  Total3: longint;
  Value4: byte;
  ArgView: byte absolute Arg11;
  ArgView2: TByteArray256 absolute Arg11;

begin
  if ArgView=0 then begin
    StartupGetStartup5 := 0;
  end else begin
    Total3 := -1;
    for Value4 := 1 to ArgView do begin
      Total3 := UpdateCrc32(ArgView2[Value4], Total3);
    end;
    StartupGetStartup5 := Total3;
  end;
end;


procedure StartupUpdateStartup7;

begin
  OpCrArea11 := 0;
  StarArea26 := 0;
  if HostArea16=0 then begin
    OpCrArea11 := 1;
    StarArea26 := 1;
  end else if HostArea16=1 then begin
    OpCrArea11 := 1;
  end;
end;


procedure StartupReadKeyError;

begin
  if not StartupSetReset2 then begin
    TermKeysUpdateTermKeys18('Error reading TERMINAT.DAT, please reinstall');
    ScreSaveGetScreSave;
    WindowsUpdateWindows45;
    RunWindows3;
    halt;
  end;
  if SetuArea10=187 then begin
    StarArea11 := 0;
  end else begin
    StarArea42 := 1;
  end;
  case StarArea11 of
    0: begin
    end;
    1: begin
      EngArea50 := true;
      HostArea15 := 1;
      PbSeArea81 := 0;
      SetuArea44 := 1;
      SetuArea73 := 0;
      SessArea15 := false;
      HostArea14 := true;
    end;
    2: begin
    end;
  end;
end;


procedure StartupWriteLineData;
var
  Temp3: shortint;
  Temp: TByteArray1;
  Temp4: word;
  Value5: byte;

begin
  Value5 := 1;
  FidoArea9 := false;
  for Temp3 := 0 to 3 do begin
    Temp4 := CnstArea42View[Temp3];
    if UartTest1(Temp4) and UartTest2(Temp4) then begin
      FidoArea9 := true;
      BiosData[Value5] := Temp4;
      inc(Value5);
      if Value5>4 then begin
        Temp3 := 3;
      end;
    end;
  end;
  dec(Value5);
  EquipmentFlags := EquipmentFlags and 61951 or word(Value5 shl 9);
  if FidoArea9 then begin
    { Finish the output line. }
    writeln(StdOutput, 'Bios data area updated, ', word(Value5), ' serial ports');
  end else begin
    writeln(StdOutput, 'No need to update bios data area');
  end;
end;


function StartupSetReset2: boolean;
var
  Temp5: TByteArray9;
  Temp6: TByteArray6;
  Value6: byte;
  Temp7: byte;
  Temp8: TByteArray108;
  Num4: word;
  Temp9: TByteArray786;
  Value7: byte;
  Value8: byte;
  Temp10: TByteArray6;
  Temp11: TByteArray80;
  Temp12: TByteArray128;
  Total4: longint;
  Total5: longint;
  Temp13: TByteArray1;
  Temp14: TByteArray137;
  Num5: word;
  Temp15: TByteArray108;
  Temp16: TByteArray128;
  Total6: longint;
  Temp17: TFields7 absolute Temp12;
  Temp18: TByteArray80 absolute Temp11;
  Temp19: TFields8 absolute Temp12;
  Temp20: TFields2 absolute Temp5;
  Temp21: TFields3 absolute Temp5;
  Temp22: TFields4 absolute Temp5;
  Temp23: TFields7 absolute Temp16;
  Temp24: TByteArray108 absolute Temp15;
  Temp25: TFields9 absolute Temp16;
  Temp26: TFields5 absolute Temp15;
  Temp27: TFields6 absolute Total5;

begin
  { Associate the file with its DOS name. }
  assign(Temp17, StarArea15+GetStrUtil14('X¿H‰Õ”I0J´Ö˘', 79760, -1161949895));
  reset(Temp17, 1001);
  read(Temp19, Temp18);
  close(Temp17);
  if ioresult=0 then begin
    StartupSetReset2 := true;
    StrUArea2 := Temp20.f;
    for CallArea4 := ofs(Temp10) to ofs(Temp21.f) do begin
      char(mem[sseg: CallArea4]) := char(ord(char(mem[sseg: CallArea4])) xor random(256));
    end;
    Total6 := -1;
    for CallArea4 := ofs(Temp10) to ofs(Temp5) do begin
      Total6 := UpdateCrc32(ord(char(mem[sseg: CallArea4])), Total6);
    end;
    if (Total6<>Temp22.f) or ((Value8<>0) or (Temp7<>0)) then begin
      StartupSetReset2 := false;
    end else begin
      StarArea11 := Value7;
    end;
    StarArea12 := Num4;
    StarArea11 := 0;
    if StarArea11=0 then begin
      { Associate the file with its DOS name. }
      assign(Temp23, StarArea14+GetStrUtil14('‹j'#31, 21005, -1161944160));
      reset(Temp23, 256);
      read(Temp25, Temp24);
      close(Temp23);
      if ioresult=0 then begin
        StrUArea2 := Total4;
        for CallArea4 := ofs(Temp26.f) to ofs(Temp27.f) do begin
          char(mem[sseg: CallArea4]) := char(ord(char(mem[sseg: CallArea4])) xor random(256));
        end;
        Total6 := -1;
        for CallArea4 := ofs(Temp26.f) to ofs(Temp13) do begin
          Total6 := UpdateCrc32(ord(char(mem[sseg: CallArea4])), Total6);
        end;
        if (Total6=Total5) and (KeysArea5=Temp26.f) then begin
          StarArea12 := Num5;
        end;
      end;
    end;
  end else begin
    StartupSetReset2 := false;
  end;
end;


procedure StartupUpdateStartup8;

begin
  if ScrArea8<>nil then begin
    freemem(ScrArea8, SetuArea22);                                    { Return the work area to the heap. }
    ScrArea8 := nil;
  end;
  if BaudRates<>nil then begin
    freemem(BaudRates, SetuArea22);
    BaudRates := nil;
  end;
  if StarArea<>nil then begin
    freemem(StarArea, 3905);
    StarArea := nil;
  end;
end;


procedure StartupFindFileConfiguration;

begin
  FindFirst(KeysArea9, 32, PbSeArea409);                              { Start the directory search. }
  if (DosStatus<>0) or (NodeArea13<>21482) then begin
    PbFiArea2 := ApmiApmoGetApmiApmo8(KeysArea9)+'\'+ApmiApmoGetApmiApmo7(KeysArea9)+'.CBK';
    FindFirst(PbFiArea2, 32, PbSeArea409);
    if NodeArea13<>21482 then begin
      TermKeysUpdateTermKeys19('Configuration backup size was not correct', 1);
    end else if (DosStatus=0) and (NodeArea13=21482) then begin
      TermKeysUpdateTermKeys20('Backup found: '+PbFiArea2, 40, 1);
      UnpackTime(HostArea52, EmsiArea3);
      TermKeysUpdateTermKeys20('The backup configuration file was created: '+NumberField(EmsiArea4, 2)+'-'+
  MonthAbbrevView[HostArea54]+'-'+
    LongStr(EmsiArea3)+' '+NumberField(EmsiArea5, 2)+':'+ZeroPad(EmsiArea6, 2)+'.'+ZeroPad(EmsiArea7, 2), 40, 1);
      CallArea4 := ord(ShowDialogs2('Configuration was bad or missing, load backup (.CBK) instead', 'Yes',
    'No, create new configuration', 'Exit to DOS', 0, 3));
      if (CallArea4=0) or (CallArea4=3) then begin
        RunWindows3;
        StartupUpdateStartup8;
        halt;
      end else if CallArea4=1 then begin
        assign(StarArea44, PbFiArea2);                                { Associate the file with its DOS name. }
      end;
    end;
  end;
  reset(StarArea44, 21482);
  if ioresult=0 then begin
    read(StarArea44View, KeysArea31);
    FindFirst(KeysArea9, 32, PbSeArea409);
    if (ioresult<>0) or (NodeArea13<>21482) then begin
      close(StarArea44);
      NodeArea7 := ioresult;                                          { Check the file operation. }
      WriteTermScr('Error reading configuration file', 1);
    end;
    close(StarArea44);
    NodeArea7 := ioresult;
    assign(StarArea44, KeysArea9);
    if PbSeArea13<>'BBC' then begin
      WriteTermScr('Not a Terminate configuration', 1);
    end;
    CallArea5 := -1;
    for CallArea4 := 4 to 21481 do begin
      CallArea5 := UpdateCrc32(mem[dseg: ofs(KeysArea31)+CallArea4], CallArea5);
    end;
    if HostArea24<>0 then begin
      WindowsCallDos6(1);
    end;
    if (CallArea5<>KeysArea31) and not ConfirmChoice('Checksum failure in config, load anyway ?', 0, 0) then begin
      WriteTermScr('Somebody have patched the .CFG file or possible disk error', 1);
    end;
    if UserArea27<>0 then begin
      FidoArea9 := false;
      for CallArea4 := 1 to 12 do begin
        if CnstArea75View[CallArea4].a<>0 then begin
          FidoArea9 := true;
        end;
      end;
      if FidoArea9 then begin
        FidoArea9 := false;
        PbFiArea2 := ShowDialogsPassword('Password');
        if (LastKey=13) and (PbFiArea2Ch<>#0) then begin              { Check the keyboard input. }
          if StarArea36<>0 then begin
            TermKeysUpdateTermKeys13;
          end;
          FidoArea9 := false;
          for CallArea4 := 1 to 12 do begin
            if PbFiArea2=UpdateApmiApmo4(CnstArea75View4[CallArea4]) then begin
              FidoArea9 := true;
            end;
          end;
        end;
        if not FidoArea9 then begin
          if StarArea36<>0 then begin
            TermKeysUpdateTermKeys13;
          end;
          TermKeysUpdateTermKeys18('Password error, program Terminated');
          WaitTicks(100);
          CloseWindow;
          SetCursorPos(StarArea3, StarArea4);
          OpCrArea13 := 0;
          UpdateOpCrt4;
          UpdateOpCrt5(1, 20);
          StartupUpdateStartup8;
          halt(253);
        end;
      end;
    end else if StarArea36<>0 then begin
      TermKeysUpdateTermKeys13;
    end;
    if pos('3.00', StarArea37)<>0 then begin                          { Locate the text in the string. }
      TermKeysUpdateTermKeys18('Upgrading from 3.00');
      StarArea37 := KeysArea5;
      if FaxVArea20=0 then begin
        FaxVArea20View := 'FAXSHOW';
      end;
      if PbSeArea51=0 then begin
        StarArea39 := 5;
        PbSeArea50 := chr(1);
        PbSeArea51View := 'ISDN CAPI 1.1';
        PbSeArea52 := 64000;
        StarArea40 := 134221824;
        StarArea41 := 0;
      end;
      for CallArea4 := 1 to 16 do begin
        UserArea74View[CallArea4].a := 1;
      end;
      for CallArea4 := 1 to 12 do begin
        { Extract the required part of the string. }
        CnstArea20View[CallArea4] := copy(CnstArea32View[CallArea4].a, 1, 35);
      end;
      WaitTicks(200);
      CloseWindow;
    end;
    if pos('/FIX ', StarArea47)<>0 then begin
      StartupWriteLineData;
    end;
    GetDate(CallArea2, CallArea3, StarArea25, PhonArea);
    UserArea94 := CallArea2;
    PbFiArea20 := CallArea3;
    PbFiArea21 := StarArea25;
    KeysArea25 := DateToDays(UserArea94View2);
    if KeysArea33>KeysArea25 then begin
      KeysArea33 := KeysArea25;
    end;
    if KeysArea25<>StarArea38 then begin
      EngArea52 := 0;
    end;
    if ((KeysArea25-30>StarArea38) or (KeysArea25+30<StarArea38)) and ConfirmChoice('Possible date conflict '+
  MenuFmtGetMenuFmt6+
    ', enter new date ?', 1, 0) then begin
      PbFiArea2 := LongStr(CallArea2);
      SetuArea12 := TermKeysGetTermKeys30(PbFiArea2, 'Year', 6, WinPArea);
      CallArea2 := LeadingNumber(PbFiArea2);
      PbFiArea2 := LongStr(CallArea3);
      if SetuArea12<>27 then begin
        SetuArea12 := TermKeysGetTermKeys30(PbFiArea2, 'Month', 6, WinPArea);
      end;
      CallArea3 := LeadingNumber(PbFiArea2);
      PbFiArea2 := LongStr(StarArea25);
      if SetuArea12<>27 then begin
        SetuArea12 := TermKeysGetTermKeys30(PbFiArea2, 'Day', 6, WinPArea);
      end;
      StarArea25 := LeadingNumber(PbFiArea2);
      if SetuArea12<>27 then begin
        SetDate(CallArea2, CallArea3, StarArea25);
      end;
    end;
    randomize;
    if (random(4)=2) and (length(GetStrUtil13(ImpoArea9, ptr(0, 666)))=0) then begin
      CallArea4 := 1;
      while (CallArea4<11) and (CnstArea32View3[CallArea4].a=0) do begin
        inc(CallArea4);
      end;
      if CallArea4<11 then begin
        { Extract the required part of the string. }
        KeysArea39 := copy(GetStrUtil13(CnstArea32View[CallArea4].a, ptr(0, 666)), 1, 31);
      end;
    end;
  end else begin
    PbServWriteName2(0);
  end;
end;


procedure StartupWriteLine;

begin
  UpdateOpCrt10;
  UserArea95 := chr(143);
  {$I+}writeln(StdOutput, GetStrUtil14(
    '„⁄'#12'Å'#16'Ÿ°êk”'#21'Ín9„É&'#127'm&'#5#2'8=ˇL·'#16'0a%ÿ¥@Õ'#19'å'#7'ë∫º¡'#21':Qsé7’é5'#0';É'#12'HU8', 29510,
    -1161915986)); {$I-}
  for CallArea4 := 1 to 5 do begin
    TermKeysUpdateTransfer(3);
  end;
  RunWindows3;
  halt(252);
end;


procedure StartupUpdateStartup9;
var
  Temp: word;
  Temp4: TByteArray2;
  Num: word;
  Temp7: TByteArray12;
  Num6: word;
  Value9: byte;
  Value10: byte;
  Addr: pointer;
  Addr2: pointer;

begin
  Temp := 16713;
  Value9 := 53;
  Value10 := 241;
  MsDos(Value10);
  Addr := ptr(Num, Num6);
  if (Addr<>nil) and (PByte(Addr)^<>195) then begin
    Addr2 := ptr(Num, Num6+9);
    ModeArea4 := PWord(Addr2)^=Temp;
  end;
end;


procedure StartupAssignFile2;
var
  Temp3: shortint;

begin
  FaxArea8 := chr(194);
  getdir(0, FileArea12);                                              { Save the current directory. }
  if StarArea22=0 then begin
    chdir(copy(StarArea14, 1, StarArea14Value-10));
    NodeArea7 := ioresult;
  end else begin
    OpenWindow(1, 1, ScreenCols, ScreenRows, char(7), char(7), 0, 0, char(7), '');
  end;
  SetCBreak(0);
  DirectVideo := 0;
  ProtoMsgUpdateProtoMsg28(7);
  UserArea95 := chr(7);
  PositionWindows2;
  if UserArea23<>#4 then begin
    ReleaseText := TrimRight(GetStrUtil13(ReleaseText, pointer(56363)));
    PbFiArea2 := StarArea14+GetStrUtil14('SÑˇ', 66019, -1161944496);
    FaxTablGetFaxTabl(PbFiArea2);
    if ReleaseText<>PbFiArea2 then begin
      StartupWriteLine;
    end;
  end;
  UpdateKeyTables;
  if SetuArea10=187 then begin
    DgroArea8 := 1;
  end;
  StartupFindFileConfiguration;
  UpdateKeyTables4(0);
  if HostArea24<>0 then begin
    WindowsCallDos6(1);
  end;
  if HostArea25<>0 then begin
    WindowsUpdateWindows47(100);
  end else if HostArea23<>0 then begin
    WindowsUpdateWindows47(850);
  end;
  if (HostArea12<>0) and (HostArea13<>0) then begin
    if ErrTArea then begin
      ProtoMsgUpdateProtoMsg28(HostArea13);
    end else begin
      ProtoMsgUpdateProtoMsg28(HostArea12);
    end;
  end;
  if (SetuArea10=187) and ((mem[seg(PByte(StarArea)^): ofs(PFields13(StarArea)^.f)]=70) and ((mem[seg(PByte(StarArea)^):
  ofs(PByte(
    StarArea)^)]=10) and ((mem[seg(PByte(StarArea)^): ofs(PFields14(StarArea)^.f)]=47) and (mem[seg(PByte(StarArea)^):
  ofs(PFields15(
    StarArea)^.f)]=46)))) then begin
    TermKeysSetClose3;
  end;
  DgroArea138 := UserArea32;
  DgroArea139 := UserArea33;
  DgroArea140 := ModeArea39;
  DgroArea141 := UserArea31;
  DgroArea142 := HostArea11;
  DgroArea143 := UserArea34;
  StarArea27 := ModeArea52;
  MenuArea := SetuArea23;
  StartupUpdateStartup7;
  OpCrArea12 := HostArea17;
  WinPArea2 := SetuArea27;
  ProtArea7 := SetuArea109;
  TermEngReadBlock3;
  KeysArea10 := SetuArea108;
  DialerUpdateDialer4;
  SessArea11 := SessArea15;
  EngArea30 := SetuArea66;
  XferArea2 := ProtArea44;
  SessArea12 := CnstArea90View[ord(StarArea27)].a;
  for Temp3 := 0 to 7 do begin
    CnstArea42View[Temp3] := HostArea23View[Temp3+1].a;
    CnstArea43View[Temp3] := HostArea25View[Temp3+1].a;
    CnstArea44View[Temp3] := ImpoArea4View2[Temp3+1].a;
  end;
  SessArea10 := SetuArea67;
  StarArea2 := 0;
  if EngArea50 then begin
    StarArea2 := StarArea2 or 1;
  end;
  if DialArea then begin
    StarArea2 := StarArea2 or 2;
  end;
  DialArea4 := HostArea15<>0;
  if HostArea15=2 then begin
    HostArea3 := 4;
  end else begin
    HostArea3 := 1;
  end;
  EngArea4 := HostArea14;
  DgroArea127 := SetuArea46;
  DgroArea137 := SetuArea42;
  ExtPArea23 := SetuArea42;
  if not (SetuArea41 in [1..4]) then begin
    SetuArea41 := 1;
  end;
  DgroArea131 := SetuArea41;
  LastKey := 0;                                                       { Check the keyboard input. }
  StartClock(1);
  StarArea20 := GetWinPick7;
  SetWinPick3(0);
  if ReleaseMode='€' then begin
    DgroArea157 := 1030792335;
    DgroArea158 := 13316;
  end;
  NodeArea6 := DialArea41;
  MenuArea3 := ProtArea22;
  StrUArea := PbSeArea57;
  WinPArea15 := ScrArea15;
  WinPArea17 := PbSeArea375;
  EngArea := UppercaseVideHelp(ReleaseCheck);
  EngArea27 := SetuArea76;
  EngArea28 := SetuArea77;
  EngArea29 := SetuArea78;
  FidoArea11 := SetuArea37;
  ExtPArea28 := SetuArea39;
  EngArea35 := '^'+LongStr(word(ProtArea13));
  EngArea36 := '^'+LongStr(word(ord(EngArea48)));
  OpCrArea4 := ExtendedKeyboard and SetuArea81;
  UartDefaults := 3;
  ScrArea11 := longint(@RunTermEng8);
  StarArea32 := longint(@UpdateTermEng2);
  if SetuArea10=139 then begin
    SetuArea70 := 0;
    SetuArea49 := 0;
  end;
  if pos('/CAPTURE', StarArea47)<>0 then begin                        { Locate the text in the string. }
    assign(ScrArea25, FExpand(ExpandEnv(SetuArea93+KeysArea10)+'.CAP'));
    {$I+}settextbuf(ScrArea25, KeysArea42, 1024); {$I-}
    append(ScrArea25);
    if ioresult=0 then begin
      EngArea14 := 1;
    end else begin
      rewrite(ScrArea25);
      if ioresult=0 then begin
        EngArea14 := 1;
      end;
    end;
  end;
end;


procedure StartupSetWindowError;
var
  Temp: TByteArray2;
  Temp4: TByteArray2;

begin
  StrUtilCopyData2(longint(ErrTArea3), Temp, Temp4);
  ExitAddress := StarArea13;
  if ErrTArea3<>nil then begin
    RunErrorWriteError;
    UpdateOpCrt9(1, 1, ord(ScreenCols), ord(ScreenRows));
    UserArea95 := chr(7);
    PositionWindows2;
    {$I+}writeln(StdOutput, 'A runtime error occured, check ERRORS.LOG for details'); {$I-}
    SetCursorPos(StarArea3, StarArea4);
    if NodeArea7=0 then begin
      close(PbFiArea18);                                              { Release the file handle. }
    end;
    NodeArea7 := ioresult;
    ErrTArea3 := nil;
  end;
end;


procedure StartupWriteTime;

begin
  if pos('/C:', StarArea47)<>0 then begin                             { Locate the text in the string. }
    CallArea4 := pos('/C:', StarArea47)+3;
    SetuArea12 := 0;
    while (StarArea47View[CallArea4+SetuArea12]<>' ') and (CallArea4+SetuArea12<StarArea47Value) do begin
      inc(SetuArea12);
    end;
    PbFiArea2 := copy(StarArea47, CallArea4, SetuArea12);
    if (pos(':', PbFiArea2)<>0) or (pos('\', PbFiArea2)<>0) then begin
      KeysArea9 := ExpandEnv(PbFiArea2);
    end else begin
      KeysArea9 := StarArea15+ExpandEnv(PbFiArea2);
    end;
  end else begin
    KeysArea9 := StarArea14+'CFG';
  end;
  if UserArea23<>#4 then begin
    PbFiArea2 := ExpandEnv(TrimRight(GetStrUtil13(PadRight(ReleaseBufferView2, 69), ptr(0, 3421))));
    if PbFiArea2Ch<>#0 then begin
      KeysArea9 := PbFiArea2;
    end;
  end;
  assign(StarArea44, KeysArea9);                                      { Associate the file with its DOS name. }
  if pos('/MODE:', StarArea47)<>0 then begin
    WindArea := LeadingNumber(copy(StarArea47, pos('/MODE:', StarArea47)+6, 1));
    SetWindows2(WindArea);
    {$I+}writeln(StdOutput, 'Assuming videomode'); {$I-}
  end else begin
    SetWindows2(65535);
  end;
  if pos('/F ', StarArea47)<>0 then begin
    StarArea22 := 1;
  end else begin
    StarArea22 := 0;
  end;
  HostArea5 := pos('/LOGIN ', StarArea47)<>0;                         { Locate the text in the string. }
  if (pos('/CONFIG ', StarArea47)<>0) or (pos('/USER ', StarArea47)<>0) then begin
    PortArea := 1;
  end;
  if pos('/TASK:', StarArea47)<>0 then begin
    TaskArea := LeadingNumber(copy(StarArea47, pos('/TASK:', StarArea47)+6, 1));
    if TaskArea>8 then begin
      TaskArea := 0;
    end;
    if TaskArea>=0 then begin
      {$I+}writeln(StdOutput, '˛ Forcing: '+GetTaskEnv(TaskArea)); {$I-}
    end;
  end else if pos('/SKIP ', StarArea47)=0 then begin
    UppercaseTaskEnv;
  end;
  if TaskArea>0 then begin
    {$I+}writeln(StdOutput, '˛ Multitasker environment detected'); {$I-}
    {$I+}writeln(StdOutput, '˛ '+GetTaskEnv(TaskArea)+' time slices activated'); {$I-}
  end;
  if (TaskArea<>8) and (pos('/SKIP ', StarArea47)=0) then begin       { Locate the text in the string. }
    CpuProbeClearCpuProbe3;
    StarArea21 := IsPS2;
  end else begin
    DgroArea165 := 1;
    StarArea21 := false;
  end;
  if pos('/SCRLEN:', StarArea47)<>0 then begin
    StarArea5 := char(LeadingNumber(copy(StarArea47, pos('/SCRLEN:', StarArea47)+8, 3)));
    StarArea8 := StarArea5;
    WindowsCallDos;
  end;
  if pos('/SCRCOL:', StarArea47)<>0 then begin                        { Locate the text in the string. }
    StarArea6 := char(LeadingNumber(copy(StarArea47, pos('/SCRCOL:', StarArea47)+8, 3)));
    DgroArea135 := StarArea6;
    WindowsCallDos;
  end;
  if pos('/DEVICE:', StarArea47)<>0 then begin
    StarArea17 := char(LeadingNumber(copy(StarArea47, pos('/DEVICE:', StarArea47)+8, 2)));
    if StarArea17>#10 then begin
      StarArea17 := chr(255);
    end else begin
      {$I+}writeln(StdOutput, '˛ Forcing: Device ', word(ord(StarArea17))); {$I-}
    end;
  end;
  if pos('/PORT:', StarArea47)<>0 then begin                          { Locate the text in the string. }
    StarArea18 := char(LeadingNumber(copy(StarArea47, pos('/PORT:', StarArea47)+6, 1)));
    if (StarArea18<#1) or (StarArea18>#8) then begin
      StarArea18 := chr(255);
    end else begin
      {$I+}writeln(StdOutput, '˛ Forcing: COM', word(ord(StarArea18))); {$I-}
    end;
  end;
  if pos('/BAUD:', StarArea47)<>0 then begin
    StarArea19 := LeadingNumber(WordAt(copy(StarArea47, pos('/BAUD:', StarArea47)+6, 255), 1));
  end;
  if pos('/V', StarArea47)<>0 then begin                              { Locate the text in the string. }
    SessArea4 := 303;
  end;
end;


procedure StartupClearStart;

begin
  StarArea15 := copy(paramstr(0), 1, length(paramstr(0))-12);
  if StarArea15Value=0 then begin
    StarArea15 := FExpand('.\');
  end;
  StarArea14 := copy(paramstr(0), 1, length(paramstr(0))-3);          { Extract the required part of the string. }
  if pos('\', StarArea14)=0 then begin
    StarArea14 := StarArea15+'TERMINAT.';
  end;
  for CallArea4 := 1 to StarArea15Value do begin
    StarArea15View[CallArea4] := UpdateApmiApmo2(ord(StarArea15View[CallArea4]));
  end;
  for CallArea4 := 1 to StarArea14Value do begin
    StarArea14View[CallArea4] := UpdateApmiApmo2(ord(StarArea14View[CallArea4]));
  end;
  PbFiArea2 := paramstr(0);
  for CallArea4 := 1 to ord(PbFiArea2Ch) do begin
    PbFiArea2View[CallArea4] := UpdateApmiApmo2(ord(PbFiArea2View[CallArea4]));
  end;
  if pos('TERMINAT.EXE', PbFiArea2)=0 then begin                      { Locate the text in the string. }
    {$I+}writeln(StdOutput, 'TERMINAT.EXE cannot be renamed, please rename back.'); {$I-}
    halt(255);
  end;
  fillchar(HostArea55, 800, 0);
  for CallArea4 := 0 to 255 do begin
    StarArea45View[CallArea4] := CallArea4Ch;
  end;
  StarArea46 := StarArea45;
  ProtArea7Value := 0;
  fillchar(StarArea29, 112, 0);                                       { Initialise the work area. }
  fillchar(StarArea30, 112, 0);
  fillchar(IemsArea4, 336, 0);
  SetTermEng5;
  EmulArea66 := longint(@RunTermEng5);
  StarArea31 := longint(@TermEngSetWrite);
  KeysArea5 := GetStrUtil14('èó¿4®', 22, -1161941904);
  StarArea10 := GetStrUtil14('ä', 95169, -1161942390);
  RunErrorUpdateRunError7;
  if (pos('/CONVERT ', StarArea47)<>0) or (pos('/PRINT ', StarArea47)<>0) then begin
    StarArea23 := 1;
  end;
  if DgroArea204<>0 then begin
    ProtoMsgWriteSend(StarArea47);
  end;
  if pos('/UPG ', StarArea47)<>0 then begin                           { Locate the text in the string. }
    PbServWriteName2(1);
    halt;
  end;
  if RunCpuProbe4<20 then begin
    {$I+}writeln(StdOutput, 'Please put FILES=20 in CONFIG.SYS. (Current = '+LongStr(RunCpuProbe4)+')'); {$I-}
    WaitTicks(100);
  end;
  RunWindows4;
  StarArea33 := longint(@StartupGetDirectoryInformation);
  StartupWriteTime;
  StartupAssignFile2;
  StartupUpdateStartup9;
  if StarArea43<>0 then begin
    DialogsAssignFile2(0);
  end;
  StartupReadKeyError;
  if StarArea22<>0 then begin
    DialogsCallDos;
    UserArea95 := StarArea7;
    PositionWindows2;
    ChangeFileMgr(1);
    DialogsCallDos3;
    if SetuArea59<>0 then begin
      TermKeysSetWrite(0);
    end;
    if StarArea43<>0 then begin
      DialogsSetClose5;
    end;
    CloseWindow;
    if ScreenRows=StarArea8 then begin                                { Allow for the current screen height. }
      SetCursorPos(StarArea3, StarArea4);
    end else begin
      RunWindows3;
    end;
    SetWinPick3(ord(StarArea20));
    StartupSetWindowError;
    if StarArea35>=ScreenRows then begin
      StarArea35 := char(ord(ScreenRows)-1);
    end;
    WriteAt(1, ord(StarArea35), RepeatChar(32, ord(ScreenCols)));
    UpdateOpCrt5(StarArea34, ord(StarArea35));
    if StarArea9<>0 then begin
      ReadTimeTermKeys;
    end;
    StartupUpdateStartup8;
    meml[64: $F0] := 0;
    halt;
  end else begin
    ClearPhoneUI;
    { Associate the file with its DOS name. }
    assign(UserArea92, ExpandEnv(GetStrUtil13(UserArea29, pointer(83312654))));
    UserArea93 := pointer(StartupGetStartup5(UserArea30));
    if SetuArea29>0 then begin
      DialogsReadBlockFile;
    end;
    RunTermEng3('Start');
    if HostArea24<>0 then begin
      WindowsCallDos6(1);
    end;
    if ((SetuArea48<>0) and (SetuArea10=187) or (SetuArea10=139)) and ((StarArea23=0) and (pos('/HOST', StarArea47)=0))
  then begin
      ProtoMsgUpdateProtoMsg26;
    end;
    randomize;
    StarArea16 := RunStrUtil(2);
    if StarArea16<>0 then begin
      StarArea16 := RunStrUtil(600);
    end;
    KeysArea6 := random(4);
    TermKeysUpdateTermKeys6;
    StartClock(6);                                                    { Mark the start of the interval. }
    if PortArea=0 then begin
      if (SetuArea49<>0) and (StarArea17=#255) then begin
        ModemEdUpdateSetup(CentreCol-12, ImpoArea4);
      end;
      if StarArea17=#255 then begin
        ExtPArea27 := ImpoArea4;
      end else begin
        ExtPArea27 := StarArea17;
      end;
      PhonArea2 := CnstArea91View[ord(ExtPArea27)].a;
      TermEngUpdateTermEng30(ExtPArea27);
      if StarArea18<>#255 then begin
        ModeArea5 := StarArea18;
      end;
      if StarArea19<>(-1) then begin
        ModeArea6 := StarArea19;
        ModemEdUpdateModemEd25(CnstArea39View[ord(ExtPArea27)].a, ModeArea6);
        {$I+}writeln(StdOutput, 'Forcing: Baud ', ModeArea6); {$I-}
      end;
      ReportTermEngAddress(1);
      TermEngClearBuffer;
      ExtPArea26 := SetuArea90;
    end;
    ModemEdUpdateMemory2;
    if SetuArea64<>0 then begin
      DialogsReadBlock2;
    end;
    fillchar(FileArea18, 1477, 0);                                    { Initialise the work area. }
    assign(StarArea28, StarArea15+'TERMINAT.TBK');
    if SetuArea65<>0 then begin
      reset(StarArea28, 1477);
      if ioresult=0 then begin
        read(StarArea28View, FileArea18);
        close(StarArea28);
        if ioresult<>0 then begin
          fillchar(FileArea18, 1477, 0);
        end;
      end;
    end;
    SoundQSetVector2(1);
    DialogsCallDos;
    { Locate the text in the string. }
    if not (ScrArea3 in [0..5]) or ((TaskArea<>8) or (pos('/YESCARD ', StarArea47)<>0)) then begin
      if pos('/NOCARD ', StarArea47)<>0 then begin
        {$I+}writeln(StdOutput, 'Sound check disabled'); {$I-}
      end else begin
        SetSoundQ4;
        UpdateCpuProbe;
      end;
    end;
    if ((SetuArea10=187) or (StarArea11=1)) and ((pos('/HOST', StarArea47)=0) and not GetScreSave) then begin
      TermKeysUpdateTermKeys23(1);
      PbFiArea2 := 'TERMINAT.LGO';
      if TermKeysFindTermKeys(PbFiArea2) then begin
        PbFiArea2 := SetuArea96+PbFiArea2;
      end else begin
        PbFiArea2 := StarArea15+PbFiArea2;
      end;
      FindFirst(PbFiArea2, 32, PbSeArea409);                          { Start the directory search. }
      if DosStatus=0 then begin
        FidoArea9 := false;
        UserArea95 := KeysArea11;
        PositionWindows2;
        assign(ImpoArea12, PbFiArea2);
        reset(ImpoArea12, 1);
        if ioresult=0 then begin
          repeat
            {$I+}blockread(ImpoArea12, PbFiArea19, 4096, SetuArea12); {$I-}
            for CallArea4 := 1 to SetuArea12 do begin
              if not GetTermEmul and (CnstArea89View[CallArea4]=#1) then begin
                FidoArea9 := true;
              end else begin
                EngArea47(ord(CnstArea89View[CallArea4]));
              end;
            end;
          until (SetuArea12<>4096) or (SetuArea12=0);
          close(ImpoArea12);                                          { Release the file handle. }
          NodeArea7 := ioresult;
          if FidoArea9 and not GetScreSave then begin
            WriteColourAt(1, ord(ScreenRows), EngArea48, PadRight(CentreText('Press any key to start Terminate', ord(
  ScreenCols) shr
    1), ord(ScreenCols)));
            while not GetScreSave do begin
              TaskEnvUpdateTaskEnv5;
            end;
          end else begin
            StartClock(8);
            while not GetScreSave and (ElapsedSecs(8)<5) do begin
              TaskEnvUpdateTaskEnv5;
            end;
          end;
          WinPickUpdateWinPick20;
          TermKeysUpdateTermKeys22;
        end;
      end;
    end else if GetScreSave then begin
      WinPickUpdateWinPick20;
    end;
    TermKeysUpdateTermKeys23(ord(StarArea27));
    ClearLoad(CnstArea40View[ord(StarArea27)].a);
  end;
  LastKey := 0;                                                       { Check the keyboard input. }
  if PortArea<>0 then begin
    if pos('/USER ', StarArea47)<>0 then begin
      GetHostUser2(0);
    end else begin
      SetupGenUpdateSetupGen23;
    end;
    LastKey := 65535;
  end else if StarArea23=0 then begin
    DialogsUpdateDialogs18;
    TermKeysUpdateTermKeys22;
    TermEngGetTermEng11(DialArea20, DialArea21);
    DialArea2 := SetuArea80;
    if SetuArea80<>0 then begin
      UpdateMouseDrv3(ord(ScreenCols), ord(ScreenRows));
      UpdateMouseDrv;
    end;
    RunWindows3;
    SessArea7 := 1;
    if not HostArea5 then begin
      ReportDialogsCarrier3(ModeArea40, ModeArea51, 1);
      CallArea4 := pos('/INIT:', StarArea47);                         { Locate the text in the string. }
      if CallArea4<>0 then begin
        PbFiArea2Ch := chr(0);
        for SetuArea12 := CallArea4+6 to StarArea47Value do begin
          PbFiArea2 := PbFiArea2+StarArea47View[SetuArea12];
        end;
        PbFiArea2 := TrimLeft(TrimRight(PbFiArea2));
        delete(PbFiArea2, GetStrUtil12('"', PbFiArea2), 255);
        if UserArea16='"' then begin
          delete(PbFiArea2, 1, 1);
        end;
        if PbFiArea2Ch<>#0 then begin
          WaitTicks(50);
          TermEngWriteWrite10(PbFiArea2, 0);
        end;
      end;
    end;
    SessArea7 := 0;
  end;
  FindFirst(ExpandEnv(SetuArea102+SetuArea103), 32, PbSeArea409);     { Start the directory search. }
  if DosStatus=0 then begin
    DgroArea164 := HostArea52;
  end;
end;


procedure RunStartup3;
var
  Temp28: TByteArray190;
  Temp29: TByteArray1;
  Temp30: TByteArray1;
  Temp31: TByteArray190;
  Temp32: TByteArray1;
  Temp33: TByteArray1;
  Temp34: TByteArray192 absolute Temp33;
  Temp35: TByteArray192 absolute Temp30;
  Temp36: TItems absolute Temp33;
  Temp37: TItems absolute Temp32;
  Temp38: TItems2 absolute Temp31;
  Temp39: TItems absolute Temp30;
  Temp40: TItems absolute Temp29;
  Temp41: TItems2 absolute Temp28;

  procedure RunStartup2(Arg13: TByteArray192); near;

  begin
    UpdateOpCrt11(10);
    WaitRetrace;
    asm
      mov bx,0
      mov cx,$40
      mov ax,ss
      mov es,ax
      lea dx,Arg13
      mov ax,$1012
      int $10
    end;
  end;


  procedure ScanStartup; near;

  begin
    Temp34 := Temp35;
    FidoArea9 := false;
    while not FidoArea9 do begin
      FidoArea9 := true;
      for CallArea4 := 0 to 63 do begin
        if Temp36[CallArea4].a>1 then begin
          dec(Temp36[CallArea4].a, 2);
          FidoArea9 := false;
        end;
        if Temp37[CallArea4].a>1 then begin
          dec(Temp37[CallArea4].a, 2);
          FidoArea9 := false;
        end;
        if Temp38[CallArea4].a>1 then begin
          dec(Temp38[CallArea4].a, 2);
          FidoArea9 := false;
        end;
      end;
      RunStartup2(Temp34);
      UpdateOpCrt11(1);
    end;
  end;


  procedure StartupFreeBufferPhonebook; near;

  begin
    FidoArea9 := false;
    while not FidoArea9 do begin
      FidoArea9 := true;
      for CallArea4 := 0 to 63 do begin
        if Temp36[CallArea4].a<Temp39[CallArea4].a then begin
          inc(Temp36[CallArea4].a);
          FidoArea9 := false;
        end;
        if Temp37[CallArea4].a<Temp40[CallArea4].a then begin
          inc(Temp37[CallArea4].a);
          FidoArea9 := false;
        end;
        if Temp38[CallArea4].a<Temp41[CallArea4].a then begin
          inc(Temp38[CallArea4].a);
          FidoArea9 := false;
        end;
      end;
      RunStartup2(Temp34);
      UpdateOpCrt11(1);
    end;
  end;


begin
  if StarArea9<>0 then begin
    ReadTimeTermKeys;
  end;
  meml[64: $F0] := 0;
  if SetuArea59<>0 then begin
    TermKeysSetWrite(0);
  end;
  if StarArea43<>0 then begin
    DialogsSetClose5;
  end;
  if SessArea6 then begin
    TermScrUpdateAbort(0);
  end;
  TermKeysUpdateTermKeys18('Shutting down');
  if (WindArea>=3) and ((HostArea20<>0) and (TaskArea=0)) then begin
    asm
      mov ax,ss
      mov es,ax
      lea dx,Temp30
      mov cx,$40
      xor bx,bx
      mov ax,$1017
      int $10
    end;
    ScanStartup;
  end;
  if SetuArea64<>0 then begin
    DialogsWriteBlock;
  end;
  WindowsUpdateWindows45;
  if SetuArea65<>0 then begin
    rewrite(StarArea28, 1477);                                        { Start a new file. }
    if ioresult=0 then begin
      write(StarArea28View, FileArea18);
      close(StarArea28);
    end;
  end;
  if ModeArea42<>0 then begin
    TermEngWriteWrite10(ModeArea42Text, 0);
  end;
  RunTermEng7;
  RunTermEng3('End');
  if KeysArea12<>0 then begin
    close(EngArea53);                                                 { Release the file handle. }
  end;
  NodeArea7 := ioresult;
  if EngArea14<>0 then begin
    writeln(ScrArea25, #13#10+RepeatChar(ord(CallArea16), 79)+#13#10);
    NodeArea7 := ioresult;
    close(ScrArea25);
    NodeArea7 := ioresult;
  end;
  if EngArea10 then begin
    close(EngArea54);                                                 { Release the file handle. }
    if ioresult=0 then begin
    end;
  end;
  SoundQSetVector2(0);
  SoundQUpdateSoundQ20;
  if EmulArea2<>nil then begin
    freemem(EmulArea2, 2560);
  end;
  if KeysArea2<>nil then begin
    UpdatePortObj2(1, PByte(KeysArea2)^);
  end;
  DialogsCallDos3;
  StartupUpdateStartup8;
  UpdateMouseDrv2;
  UserArea95 := StarArea7;
  PositionWindows2;
  if (StarArea42<>0) or (SetuArea10<>187) then begin
    WinPArea14 := false;
    ColourRect(1, 1, ord(ScreenCols), 9, 7);
    UpdateTFax(1);
    if WindArea=0 then begin
      ColourRect(1, 1, ord(ScreenCols), ord(ScreenRows), 7);
    end;
    DrawWindows(1, 9, ord(ScreenCols), 21, char(112), 6, 1);
    UpdateOpCrt9(2, 10, ord(ScreenCols)-1-1, 20);
    UserArea95 := chr(112);
    PbFiArea2Ch := chr(0);
    if StarArea11=1 then begin
      PbFiArea2 := GetStrUtil14('"ü~‘*', 15976, -1161944972);
    end else if StarArea11=2 then begin
      PbFiArea2 := GetStrUtil14(#8'wx'#16'°', 82110, -1161944792);
    end;
    if SetuArea10=187 then begin
      PbFiArea2 := GetStrUtil14('óD'#24'≤õ™íÛ≥¡/Ÿ~', 86422, -1161939751);
    end;
    {$I+}writeln(StdOutput, GetStrUtil14(#11'ÒÃZ»¢/D'#20'w•G', 27716, -1161940741)+PbFiArea2+GetStrUtil14('e^fØx'#30'a'#5,
  27960,
    -1161937444)+StarArea10); {$I-}
    if (SetuArea10=187) or (StarArea11 in [1..2]) then begin
      {$I+}writeln(StdOutput, GetStrUtil14(
    #23'C)9÷ﬁt'#14'`'#29'òÒö∞fíx'#30'™5ìc∫áó∫'#27'u'#5'∆Ï˝¬—†'#3'«yyxÔ∂#8ø#ê-≠œ›¢Qì'#20'4a', 7092, -1161919080)); {$I-}
    end;
    {$I+}writeln(StdOutput, GetStrUtil14('ÈP'#0'7˚a‡çx.^˝öJ;§'#18'«X6”¸£ÅË∂V‡úÆ/', 86762, -1161923785)); {$I-}
    {$I+}writeln(StdOutput, GetStrUtil14('∏'''#27'ÔH©'#17'`!–æ'#7'''üDÅ¯'#26'©∞º√vı∆·≥Vr9ŒüÔ8`'#18'xoÃ'#27'ﬂ&®ıKÜøu',
  98582,
    -1161912036)); {$I-}
    {$I+}writeln(StdOutput, GetStrUtil14('…‹£p ¢(°ó'#13'WU·äıÊUY'#21'6=ïææ'#27'•'#1'#JIh'#9#5'¢E', 53006, -1161935254));
  {$I-}
  end;
  if KeyTArea<>0 then begin
    UserArea95 := chr(240);
    {$I+}writeln(StdOutput, GetStrUtil14('íÏı'#25'ø¯ù)]O"'#16'æöØ¶'#26'yÄ[Ängﬁ'#28'©Ù∆'#12'TÈ O¸`·˝É&‹ËFï'#1, 61610,
    -1161930895)); {$I-}
    UserArea95 := chr(112);
  end;
  if FidoArea8<>0 then begin
    randomize;
    if SetuArea73<>0 then begin
      {$I+}writeln(StdOutput, '˛ Encrypting/Writing phonebook, (Method '+LongStr(RunStrUtil(16)+1)+')'); {$I-}
    end else begin
      {$I+}writeln(StdOutput, '˛ Writing phonebook'); {$I-}
    end;
    PhoneUIClearSave(0);
  end;
  if DgroArea166<>0 then begin
    UserArea95 := chr(240);
    {$I+}writeln(StdOutput, GetStrUtil13(
    '≈Á'#21'ä'#8'”'#30'Õ}˙º'#11'¥Ä#%∆L'#1'O'#127'$áI†ˇÆ◊¿'#9'ÕñﬁÍÛ/&c˝ Oî}•qâ”¿'#17#31#28'3ûßÿ÷'+
'¯'#23'ò'#6'‘WÓU¸;´Ëì‡{Ì'#24'Út', ptr(0, 999))); {$I-}
    {$I+}writeln(StdOutput, GetStrUtil13(
    'ÃBñû'#14'k∂f'#3'˜hì∆∏'#25'∞'#3'q®'#27'ÊÍŸ'#19'T ˚ Í'#3'ì{∑€)'#14'8±pÑﬁÕâ'#9#25'NàΩ3¶C›ÈöU!€ÿ;>ò'+
'DΩ=1'#127#6'U«ïÒπ”ç«lì*'#24, ptr(0, 998))); {$I-}
    randomize;
    {$I+}writeln(StdOutput, '('+VideHelpGetVideHelp2(random(32768))+'h)'); {$I-}
  end else begin
    chdir(FileArea12);                                                { Change working directory. }
    NodeArea7 := ioresult;
    if (CpuPArea<>0) and (SetuArea82<>0) then begin
      if StarArea42<>0 then begin
        {$I+}writeln(StdOutput, '˛ Flushing Disk Cache'); {$I-}
      end;
      CpuProbeUpdateCpuProbe19;
    end;
    if (StarArea42<>0) and (HostArea4<>0) then begin
      UserArea95 := chr(240);
      case HostArea4 of
        249: begin
          {$I+}writeln(StdOutput, '˛ Semaphore exit '+SetuArea103+' changed'); {$I-}
        end;
        250: begin
          {$I+}writeln(StdOutput, '˛ Due to inactivity, Terminate was terminated after '+LongStr(ScrArea14 div 60)+
    ' minute(s) '+LongStr(ScrArea14 mod 60)+' seconds'); {$I-}
        end;
        251: begin
          {$I+}writeln(StdOutput, '˛ Out of diskspace, USE /CONFIG and press G,1,M to change'); {$I-}
        end;
      end;
      UserArea95 := chr(112);
      {$I+}writeln(StdOutput, '˛ Errorlevel ', word(HostArea4)); {$I-}
    end;
    if (SetuArea10<>187) and ((StarArea11=0) and (StarArea42<>0)) then begin
      if TermKeysGetTermKeys36>21 then begin
        UserArea95 := chr(240);
        {$I+}writeln(StdOutput, '˛ '+GetStrUtil14(#127#23'*…·'#13'áÈFür¿ˇ'#21'ƒŒ– z72'#20'¥YæC'#8'÷', 84449, -1161921998)+
    LongStr(TermKeysGetTermKeys36)+GetStrUtil14(#12'¿„%D‰', 10046, -1161937941)); {$I-}
        UserArea95 := chr(112);
        {$I+}writeln(StdOutput, GetStrUtil14(
    '4'#21'£’ŒX~ á≥'#14'N:}s'#19'ÒÛ∏¨a|·ÇU'#18' Aƒ'#10'Ù[∂'#6#16'G*(ó¥êeÉêà'#4'—.⁄'#6'^'#10'æqÁ'#12'ŸAÅÙ', 31589,
    -1161918837)); {$I-}
        {$I+}writeln(StdOutput, GetStrUtil14(
    '≥\ë‹Ê8»w<2˘Úì¿'#4'‰Ü%'#19'F–`j'#3'Z)7ævΩD”—¶ÿ.“¿‡'#21'√û'#14#18#22#23'Ôª};ê:›≈'#15'v?gÄ', 78269, -1161914069)); {$I-}
        {$I+}writeln(StdOutput, GetStrUtil14(
    'B«D'#8'£r:ëïº†±lPïˆ'#14'ü''^Ó…–'#9'3P∏Ê™£UÂ-Ü'#14'Ω¬òz'#17'“µ=å”'#16'm]Ω5 Û'#26'Õóß≥', 69906, -1161917372)); {$I-}
        {$I+}writeln(StdOutput, '˛ '+GetStrUtil14(
    #0'E{º∏Ke¸†°]I∆˚_!r'#28'ıÒùFmy'#21'÷;_y<˛¿j'#31'”6Yª'#18'Ë«≈'#9'¶]@wﬂCáÖœ•', 41975, -1161907003)); {$I-}
        RunSoundQ3(987);
        UpdateOpCrt11(70);
        SoundQUpdateSoundQ20;
        UpdateOpCrt11(70);
        RunSoundQ3(987);
        UpdateOpCrt11(70);
        SoundQUpdateSoundQ20;
        UpdateOpCrt11(70);
        RunSoundQ3(587);
        UpdateOpCrt11(70);
        SoundQUpdateSoundQ20;
        UpdateOpCrt11(70);
        RunSoundQ3(987);
        UpdateOpCrt11(100);
        SoundQUpdateSoundQ20;
        if ChangeFaxTabl(StarArea15+GetStrUtil14('J˜¸ÿæ¸'#28'''', 75549, -1161938729)) then begin
          UserArea95 := StarArea7;
          DrawWindows(ord(ScreenCols)-15, 1, ord(ScreenCols), 24, char(7), 1, 1);
          FindFirst('*.REG', 32, PbSeArea409);                        { Start the directory search. }
          CallArea4 := 2;
          while (DosStatus=0) and (CallArea4<24) do begin
            if HostArea53='README.REG' then begin
              UserArea95 := chr(143);
            end else begin
              UserArea95 := chr(15);
            end;
            WriteAt(ord(ScreenCols)-13, ord(CallArea4Ch), HostArea53);
            FindNext(PbSeArea409);
            inc(CallArea4);
          end;
        end else begin
          UserArea95 := chr(240);
          {$I+}writeln(StdOutput, '˛ '+GetStrUtil14('4qËHí'#0'zM<C≥'#25#27'hﬂËTk¡ñ5é&ç≥m('#7'Z.'#1'''Œ—'#30'+eIŸ?'#2'´:',
    42610, -1161905416)); {$I-}
          UserArea95 := chr(112);
        end;
      end else begin
        {$I+}writeln(StdOutput, GetStrUtil13('wÀ'#10'Af©Æöﬁtq', ptr(0, 888))+LongStr(KeysArea33+21-KeysArea25)+
  GetStrUtil13(
    #30'©Ê'#0'Ê(H·'#5'ßá¸0'#18'E∆S¿e'#4#6#0#23'∆Ωq€'#30'PuSÄìÒ9'#29'\', ptr(0, 789))); {$I-}
      end;
    end;
  end;
  UserArea95 := StarArea7;
  if (WindArea>=3) and ((HostArea20<>0) and (TaskArea=0)) then begin
    RunWindows4;
    StartupFreeBufferPhonebook;
  end;
  if ScreenRows=StarArea8 then begin                                  { Allow for the current screen height. }
    SetCursorPos(StarArea3, StarArea4);
  end else begin
    RunWindows3;
  end;
  SetWinPick3(ord(StarArea20));
  StartupSetWindowError;
  UpdateOpCrt9(1, 1, ord(ScreenCols), ord(ScreenRows));
  UpdateOpCrt5(1, ord(ScreenRows)-1);
end;


procedure StartupUpdateStartup10;

begin
  StarArea13 := ExitAddress;
  ExitAddress := longint(@StartupSetWindowError);
end;

end.
