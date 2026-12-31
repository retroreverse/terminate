{ Transfer window. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit XferWin;
interface
uses Imports;
procedure XferWinSetDownload2(Arg12: byte);
procedure XferWinUpdateError;
procedure XferWinUpdateError2;
procedure XferWinUpdateDownload(Arg12: byte);
function XferWinWriteWrite(Arg12: string): string;
procedure XferWinUpdateSize(Arg9: TStr80; Arg11: longint; Arg12: longint);
procedure UpdateUpload(Arg12: byte);
procedure XferWinUpdateXferWin7;
procedure XferWinWriteDownload;
implementation

{ Associate a path with ImpoArea12. }
procedure XferWinSetDownload2(Arg12: byte);
var
  Flag: byte;  { argument to FExpand }
  Value: byte;
  Temp: TStr79;  { FExpand result }
  Temp2: TStr79;  { FExpand result }
  Temp3: TByteArray26;  { temp3 }
  Temp4: string;  { argument to PadRight }
  Total: longint;  { argument to pointer }
  Temp5: TByteArray26;  { argument to FindNext }
  Temp6: TFields2 absolute Temp;
  Temp7: TFields2 absolute Temp2;

begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-38, 4, char(CentreCol+38), char(18), ProtArea10, NodeArea11, 3, 1, ScrArea17,
  ' Download manager ');
  RunWindows4;
  WriteColourAt(2, 1, ProtArea10, 'Current download directory');
  WriteAt(2, 4, 'Filename:               Wildcard:               Files:     Kb:');
  WriteAt(2, 7, 'Move:');
  WriteAt(2, 9, 'To:');
  WriteAt(2, 11, 'Result:');
  Flag := ExtPArea29;
  if Flag=0 then begin
    Flag := 1;
  end;
  { Display the text with its screen attribute. }
  WriteColourAt(2, 2, NodeArea11, copy(FExpand(CnstArea23View[Flag]), 1, 55));
  LastKey := 0;
  CallArea5 := 0;
  PbFiArea := 0;
  FindFirst(FExpand(CnstArea23View[Flag])+'*.*', 32, Temp5);
  while (DosStatus=0) and (LastKey<>27) do begin
    inc(PbFiArea);
    inc(CallArea5, Total);
    WriteAt(12, 4, PadRight(Temp4, 12));
    WriteAt(56, 4, NumberField(PbFiArea, 3));
    WriteAt(64, 4, NumberField(CallArea5 div 1024, 7));
    Value := GetArchive(Temp4);
    if Value<>0 then begin
      Temp := FExpand(CnstArea23View[Flag])+Temp4;
      Temp2 := FExpand(CnstArea45View[Value].a)+Temp4;
      if (Temp<>Temp2) and not SetCostComp(Temp, Temp2, CallArea4) then begin
        WriteAt(36, 4, PadRight(CnstArea59View[Value], 12));
        WriteAt(2, 8, PadRight(copy(Temp, 1, 60), 60));
        WriteAt(2, 10, PadRight(copy(Temp2, 1, 60), 60));
        if Temp6.f=Temp7.f then begin
          assign(ImpoArea12, Temp);                                   { Associate the file with its DOS name. }
          rename(ImpoArea12, Temp2);
          NodeArea8 := ioresult;
          WriteAt(2, 12, PadRight(FormatDialogsError(NodeArea8), 40));
        end else begin
          FileArea18 := 0;
          DialArea7 := false;
          NodeArea8 := 0;
          if RunDialogs(Temp, Temp2, pointer(Total), 1) then begin
            assign(ImpoArea12, Temp);
            erase(ImpoArea12);                                        { Remove the file from disk. }
            NodeArea8 := ioresult;
          end;
          CloseWindow;
          WriteAt(2, 12, PadRight(FormatDialogsError(NodeArea8), 40));
        end;
      end else begin
        WriteAt(36, 4, 'Same as path');
      end;
    end else begin
      WriteAt(36, 4, 'Keep in path');
    end;
    FindNext(Temp5);                                                  { Continue the directory search. }
  end;
  if Arg12<>0 then begin
    WriteAt(30, 14, ' Press any key ');
    LastKey := ScreSaveGetScreSave;
  end else begin
    ScanMenuFmt(PbSeArea56*10);
  end;
  WinPickUpdateWinPick20;
  CloseWindow;
end;


{ Call TermKeysUpdateTermKeys19. }
procedure XferWinUpdateError;

begin
  if (SetuArea98<>0) and not RunExternalProgram('', SetuArea98Text, 0, 0, 1) then begin
    TermKeysUpdateTermKeys19('Error running after download program', 1);
  end;
end;


{ Call TermKeysUpdateTermKeys19. }
procedure XferWinUpdateError2;

begin
  if (SetuArea99<>0) and not RunExternalProgram('', SetuArea99Text, 0, 0, 1) then begin
    TermKeysUpdateTermKeys19('Error running after upload program', 1);
  end;
end;


{ Update XferArea7, PbSeArea417, PbSeArea417View and call FindFirst. }
procedure XferWinUpdateDownload(Arg12: byte);
var
  Flag: byte;  { byte for XferWinUpdateDownload }
  Value: byte;
  Flag2: boolean;  { RunExternalProgram result }

begin
  Flag := PbFiAreaValue;
  Value := ExtPArea29;
  if Value=0 then begin
    Value := 1;
  end;
  XferArea7 := 0;
  { Start the directory search. }
  FindFirst(ExpandEnv(CnstArea23View[Value])+'*.*', 32, PbSeArea408);
  while DosStatus=0 do begin
    inc(XferArea7, NodeArea16);
    FindNext(PbSeArea408);
  end;
  if (CnstArea46View[Arg12].a<>0) and (CnstArea23View2[Value].a<>0) then begin
    PbSeArea417 := 0;
    if not ChangeFaxTabl(CnstArea23View[Value]) then begin
      TermKeysUpdateTermKeys19('Could not change to download directory', 1);
    end;
  end else begin
    PbSeArea417View := CnstArea23View[Value];
  end;
  StartClock(5);                                                      { Mark the start of the interval. }
  PbFiArea2 := chr(0);
  if (pos(':', CnstArea61View[Arg12].a)=0) and ((pos('\', CnstArea61View[Arg12].a)=0) and (SetuArea90<>0)) then begin
    if pos(':', SetuArea90View)=0 then begin
      PbFiArea2Text := StarArea19+SetuArea90View;
    end else begin
      PbFiArea2Text := SetuArea90View;
    end;
  end;
  ImpoArea3 := 0;
  if CnstArea62View[Arg12].a<>0 then begin
    if TermKeysGetTermKeys31(ImpoArea3Text, 'Enter filename', 0) then begin
    end;
  end;
  if pos('.BAT', CnstArea61View[Arg12].a)=0 then begin                { Locate the text in the string. }
    Flag2 := RunExternalProgram(PbFiArea2Text+CnstArea61View[Arg12].a, CnstArea64View[Arg12].a+' '+PbSeArea417View+
  ImpoArea3Text, 0, 0, 1);
  end else begin
    Flag2 := RunExternalProgram(GetEnv('COMSPEC')+' /C '+PbFiArea2Text+CnstArea61View[Arg12].a, ' '+
  CnstArea64View[Arg12].a+' '+
    PbSeArea417View+ImpoArea3Text, 0, 0, 1);
  end;
  if Flag2 then begin
    CallArea6 := ElapsedSecs(5)-2;
    TermKeysUpdateTransfer(2);
    CallArea7 := 0;
    { Start the directory search. }
    FindFirst(ExpandEnv(CnstArea23View[Value])+'*.*', 32, PbSeArea408);
    while DosStatus=0 do begin
      inc(CallArea7, NodeArea16);
      FindNext(PbSeArea408);
    end;
    XferArea7 := CallArea7-XferArea7;
    if (XferArea7<=0) or (CallArea6<=1) then begin
      TermKeysUpdateTermKeys19('Nothing downloaded', 1);
    end else begin
      if (FidoArea16<>0) and (FileArea20<>(-1)) then begin
        inc(PFields7(FidoArea32View[FileArea20])^.f, XferArea7 div 1024);
      end;
      TermKeysUpdateTermKeys18('External download complete ('+LongStr(XferArea7 div 1024)+'k, cps: '+LongStr(XferArea7
  div CallArea6)+
    ')');
      PbFiArea2 := chr(0);
      if DialArea21 div 10>0 then begin
        PbFiArea2Text := ' ('+NumberField(XferArea7 div CallArea6*100 div (DialArea21 div 10), 3)+'%)';
      end;
      RunTermEng3('Download  : External      Size:'+NumberField(XferArea7, 8)+' cps:'+NumberField(XferArea7 div CallArea6,
  5)+
    ExpandEnv(PbFiArea2Text));
      ScanMenuFmt(200);
      WinPickUpdateWinPick20;
      CloseWindow;
    end;
    TermEngClearBuffer;
    ExtPArea2 := XferArea9;
    UpdateEscape(ProtArea41);
    XferWinUpdateError;
    if ExtPArea29=0 then begin
      XferWinSetDownload2(0);
    end;
  end;
  PbFiArea := Flag;
end;


{ Associate a path with Temp13. }
function XferWinWriteWrite(Arg12: string): string;
var
  Temp8: TByteArray256;  { temp8 }
  Num: word;
  Num2: word;
  Temp9: TStr79;  { copy result }
  Temp10: TStr79;  { argument to ApAbsPclSetStatus4 }
  ArgView: byte absolute Arg12;
  ArgView2: TByteArray256 absolute Arg12;
  Value2: byte absolute Temp9;
  Temp11: TFields2 absolute Temp9;
  Temp12: TFields8 absolute Temp9;
  Temp13: text absolute Temp8;  { file used by XferWinWriteWrite }

begin
  XferWinWriteWrite := Arg12;
  Num := pos('!@', Arg12);                                            { Locate the text in the string. }
  if Num<>0 then begin
    delete(Arg12, Num, 2);
    Num2 := 0;
    while (Num+Num2<=ArgView) and (ArgView2[Num+Num2]<>32) do begin
      inc(Num2);
    end;
    Temp9 := copy(Arg12, Num, Num2);
    if Value2<>0 then begin
      if (Temp11.f<>92) and (Temp12.f<>58) then begin
        Temp9 := StarArea19+Temp9;
        insert(StarArea19, Arg12, Num);                               { Insert the text at the requested position. }
      end;
      XferWinWriteWrite := Arg12;
      assign(Temp13, Temp9);
      rewrite(Temp13);
      if ioresult=0 then begin
        UpdateProtHelp(ExtPArea, longint(EngArea8));
        PFields9(PPointer(ExtPArea)^)^.f := 1;
        PFields10(PPointer(ExtPArea)^)^.f := 0;
        SetNextFileFunc(ExtPArea, @ApAbsPclSetStatus4);
        SetFileList(ExtPArea, longint(XferArea));
        while ApAbsPclSetStatus4(ExtPArea, Temp10) do begin
          writeln(Temp13, Temp10);                                    { Finish the output line. }
          FindFirst(Temp10, 32, PbSeArea408);
          if DosStatus=0 then begin
            inc(XferArea7, NodeArea16);
          end;
        end;
        ProtHelpUpdateProtHelp2(ExtPArea);
        close(Temp13);
        if ioresult=0 then begin
        end;
        ApAbsPclUpdateApAbsPcl18(longint(ExtPArea), XferArea, XferArea2);
        XferArea2 := 79;
        ApAbsPclSetStatus2(ExtPArea, XferArea, XferArea2);
      end else begin
        TermKeysUpdateTermKeys19('Could not write to listfile: '+Temp9, 1);
      end;
    end;
  end;
end;


{ Update XferArea6, XferArea5, CallArea4 and call delete. }
procedure XferWinUpdateSize(Arg9: TStr80; Arg11: longint; Arg12: longint);
var
  ArgView3: byte absolute Arg9;
  ArgView4: TByteArray81 absolute Arg9;

begin
  if (FileArea20<>(-1)) and (FidoArea16<>0) then begin
    inc(PFields11(FidoArea32View[FileArea20])^.f, Arg11 div 1024);
  end;
  if Arg12>1 then begin
    XferArea6 := Arg11 div Arg12;
  end else begin
    XferArea6 := 0;
  end;
  if DialArea21 div 10>1 then begin
    XferArea5 := XferArea6*100 div (DialArea21 div 10);
  end else begin
    XferArea5 := 1;
  end;
  if XferArea5>999 then begin
    XferArea5 := 999;
  end;
  CallArea4 := ArgView3;
  while (CallArea4>0) and not (ArgView4[CallArea4] in [58, 92]) do begin
    dec(CallArea4);
  end;
  delete(Arg9, 1, CallArea4);                                         { Remove characters from the string. }
  PbFiArea2Text := 'Upload    : '+PadRight(Arg9, 13)+' Size: '+LongStr(Arg11)+', '+LongStr(XferArea6)+' CPS, '+
    LongStr(XferArea5)+'%';
  RunTermEng3(ExpandEnv(PbFiArea2Text));
end;


{ Update XferArea7, PbFiArea2Text, FidoArea18 and call UpdateProtHelp. }
procedure UpdateUpload(Arg12: byte);
var
  Flag: boolean;  { RunExternalProgram result }

begin
  XferArea7 := 0;
  PbFiArea2Text := XferWinWriteWrite(CnstArea63View[Arg12].a);
  UpdateProtHelp(ExtPArea, longint(EngArea8));
  PFields9(PPointer(ExtPArea)^)^.f := 1;
  PFields10(PPointer(ExtPArea)^)^.f := 0;
  SetNextFileFunc(ExtPArea, @ApAbsPclSetStatus4);
  SetFileList(ExtPArea, longint(XferArea));
  FidoArea18 := false;
  while ApAbsPclSetStatus4(ExtPArea, ImpoArea3Text) do begin
    ImpoArea3Text := ExpandEnv(ImpoArea3Text);
    if not FidoArea18 and (CnstArea47View[Arg12].a<>0) then begin
      PbSeArea417View := ApmiApmoGetApmiApmo8(ImpoArea3Text);
      if not ChangeFaxTabl(PbSeArea417View) then begin
        TermKeysUpdateTermKeys19('Could not change to upload path', 1);
      end;
      FidoArea18 := true;
    end;
    FindFirst(ImpoArea3Text, 32, PbSeArea408);                        { Start the directory search. }
    if DosStatus=0 then begin
      inc(XferArea7, NodeArea16);
    end;
    if (CnstArea47View[Arg12].a<>0) and ((PbSeArea417View=ApmiApmoGetApmiApmo8(ImpoArea3Text)) and (ord(PbFiArea2)+length(
  ApmiApmoGetApmiApmo6(
    ImpoArea3Text))+1<255)) then begin
      PbFiArea2Text := PbFiArea2Text+' '+ApmiApmoGetApmiApmo6(ImpoArea3Text);
    end else if ord(PbFiArea2)+ImpoArea3+1<255 then begin
      PbFiArea2Text := PbFiArea2Text+' '+ImpoArea3Text;
    end;
  end;
  ProtHelpUpdateProtHelp2(ExtPArea);
  ImpoArea3 := 0;
  if not GetStrUtil8([58, 92], CnstArea61View[Arg12].a) and (SetuArea90<>0) then begin
    if pos(':', SetuArea90View)=0 then begin                          { Locate the text in the string. }
      ImpoArea3Text := StarArea19+SetuArea90View;
    end else begin
      ImpoArea3Text := SetuArea90View;
    end;
  end;
  StartClock(5);
  if pos('.BAT', CnstArea61View[Arg12].a)=0 then begin
    Flag := RunExternalProgram(ImpoArea3Text+CnstArea61View[Arg12].a, PbFiArea2Text, 0, 0, 1);
  end else begin
    Flag := RunExternalProgram(GetEnv('COMSPEC')+' /C '+ImpoArea3Text+CnstArea61View[Arg12].a, PbFiArea2Text, 0, 0, 1);
  end;
  if Flag then begin
    CallArea6 := ElapsedSecs(5)-3;
    if CallArea6<=0 then begin
      CallArea6 := 1;
    end;
    if (XferArea7 div CallArea6<DialArea21 div 10*2) and (CallArea6>2) then begin
      XferWinUpdateSize('External', XferArea7, CallArea6);
      TermKeysUpdateTransfer(2);
      TermKeysUpdateTermKeys18('External upload complete ('+LongStr(XferArea7 div 1024)+' Kb, CPS: '+LongStr(XferArea7
  div CallArea6)+
    ')');
      ScanMenuFmt(200);
      WinPickUpdateWinPick20;
      CloseWindow;
      UpdateEscape(ProtArea41);
    end else begin
      TermKeysUpdateTermKeys19('Nothing uploaded', 1);
    end;
    XferWinUpdateError2;
  end;
end;


{ Write "ASCII transfer". }
procedure XferWinUpdateXferWin7;
var
  Flag: boolean;  { boolean for XferWinUpdateXferWin7 }

  { Write "ASCII transfer". }
  procedure XferWinCloseTransfer(Arg14: TStr79);
  var
    Total2: longint;  { total2 }
    Num3: word;
    Num4: word;

  begin
    { Display the text with its screen attribute. }
    WriteColourAt(30, ord(ScreenRows)-1, EngArea50, PadRight(PbFiArea2Text, 50));
    UserArea76 := KeysArea9;
    Total2 := 0;
    assign(ImpoArea12, ExpandEnv(Arg14));
    reset(ImpoArea12, 1);
    if ioresult=0 then begin
      {$I+}while not eof(ImpoArea12) and (LastKey<>27) do begin{$I-}
        {$I+}blockread(ImpoArea12, FidoArea43, 4096, Num4); {$I-}
        for Num3 := 1 to Num4 do begin
          InfoArea4 := CnstArea89View[Num3];
          if Flag and (InfoArea4 in [#0..#8, #11..#12, #14..#32]) then begin
            InfoArea4 := chr(32);
          end;
          if ProtArea22<>0 then begin
            InfoArea4 := char(ord(InfoArea4) and 127);
          end;
          inc(Total2, 1);
          if Total2 mod 100=0 then begin
            if GetScreSave then begin
              LastKey := ScreSaveGetScreSave;                         { Check the keyboard input. }
            end;
            if LastKey=27 then begin
              TermKeysUpdateTransfer(3);
              TermKeysUpdateTermKeys19('Transfer aborted', 1);
              LastKey := 27;
              {$I+}close(ImpoArea12); {$I-}
              exit;
            end;
            if (ProtArea23<>#0) and (TermEngGetTermEng9(HostArea12) and (HostArea12=ProtArea23)) then begin
              TermKeysUpdateTransfer(3);
              TermKeysUpdateTermKeys19('Transfer aborted by remote', 1);
              LastKey := 27;                                          { Check the keyboard input. }
              {$I+}close(ImpoArea12); {$I-}
              exit;
            end;
            UserArea76 := EngArea50;
            WriteNumberAt(8, ord(ScreenRows)-1, Total2);
            UserArea76 := KeysArea9;
          end;
          PbFiArea2Text := InfoArea4;
          if InfoArea4=#13 then begin
            if ProtArea28=1 then begin
              PbFiArea2 := chr(0);
            end else if ProtArea28=2 then begin
              PbFiArea2Text := #13#10;
            end;
          end;
          if InfoArea4=#10 then begin
            if ProtArea29=1 then begin
              PbFiArea2 := chr(0);
            end else if ProtArea29=2 then begin
              PbFiArea2Text := #13#10;
            end;
          end;
          if (ProtArea26<>0) and ((HostArea11=#13) or (HostArea11=#10)) then begin
            WaitTicks(ProtArea26*10);
          end;
          if ProtArea25<>0 then begin
            if not (InfoArea4 in [#10, #13]) then begin
              PbSeArea417 := 0;
            end else if (PbFiArea2Text=#13) and (PbSeArea417View=#13#10) then begin
              PbFiArea2Text := ' '#13;
            end else if (InfoArea4=#13) and (PbSeArea417=0) then begin
              PbSeArea417View := #13;
              InfoArea4 := chr(0);
            end else if (InfoArea4=#10) and (PbSeArea417View=#13) then begin
              PbSeArea417View := #13#10;
              InfoArea4 := chr(0);
            end;
          end;
          for UserArea12 := 1 to ord(PbFiArea2) do begin
            FaxCArea30(EngArea8, ord(PbFiArea2View[UserArea12]));
            if ProtArea24<>0 then begin
              {$I+}write(StdOutput, TrimChars(PbFiArea2View[UserArea12], [7])); {$I-}
            end;
          end;
          if ProtArea27<>0 then begin
            WaitTicks(ProtArea27*10);
          end;
        end;
      end;
      {$I+}close(ImpoArea12); {$I-}
    end else begin
      TermKeysUpdateTermKeys19('Could not open '+Arg14, 1);
    end;
  end;


begin
  if EngArea8<>nil then begin
    SetHelpTopic('TERMINAT.HLP', '^hPageUp^n');                       { Select help for this screen. }
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    ExtPArea2 := XferArea9;
    if ModemEdGetModemEd4(XferArea4, ' Select upload protocol ', 1)<>27 then begin
      if XferArea=nil then begin
        ChangeFileMgr(0);
      end;
      if (XferArea<>nil) and (LastKey=27) then begin
        ApAbsPclUpdateApAbsPcl18(longint(ExtPArea), XferArea, XferArea2);
      end else if (XferArea<>nil) and (LastKey<>27) then begin
        case XferArea4 of
          3: begin
            CallArea4 := ShowDialogs('ASCII transfer', 'Upload', 'Send/View', 3, 1);
            if CallArea4=1 then begin
              ExtProtoUpdateExtProto10(longint(EngArea8), 0, 8, 0, '');
            end else if CallArea4=2 then begin
              Flag := ConfirmChoice('Strip characters below ASCII 32', 0, 1);
              assign(PbFiArea18, ExpandEnv(XferArea8));               { Associate the file with its DOS name. }
              {$I+}settextbuf(PbFiArea18, FidoArea43, 4096); {$I-}
              OpenWindow(1, 1, ScreenCols, ScreenRows, UserArea26, KeysArea9, 6, 0, UserArea27,
  ' ASCII transfer in progress, ESC to abort ');
              UpdateOpCrt10;
              WriteColourAt(1, ord(ScreenRows)-1, EngArea50, PadRight(' Char #        Sending file: ', 80));
              PbSeArea417View := #13#10;
              LastKey := 0;
              UpdateProtHelp(ExtPArea, longint(EngArea8));
              PFields9(PPointer(ExtPArea)^)^.f := 1;
              PFields10(PPointer(ExtPArea)^)^.f := 0;
              SetNextFileFunc(ExtPArea, @ApAbsPclSetStatus4);
              SetFileList(ExtPArea, longint(XferArea));
              FidoArea18 := false;
              { Check the keyboard input. }
              while ApAbsPclSetStatus4(ExtPArea, ImpoArea3Text) and (LastKey<>27) do begin
                XferWinCloseTransfer(ImpoArea3Text);
              end;
              ProtHelpUpdateProtHelp2(ExtPArea);
              if LastKey<>27 then begin
                TermKeysUpdateTransfer(2);
              end;
              CloseWindow;
              EngArea36 := 0;
            end;
          end;
          1..10: begin
            case XferArea4 of
              1: begin
                FileArea19 := chr(6);
              end;
              2: begin
                FileArea19 := chr(10);
                PutString(EngArea8, 'ZAP');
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
              10: begin
                FileArea19 := chr(9);
              end;
            end;
            ExtProtoUpdateExtProto10(longint(EngArea8), 0, ord(FileArea19), 0, '');
          end;
          11..22: begin
            UpdateUpload(XferArea4);
          end;
        end;
        ApAbsPclUpdateApAbsPcl18(longint(ExtPArea), XferArea, XferArea2);
      end;
    end;
  end;
end;


{ Write "ASCII transfer" and other text. }
procedure XferWinWriteDownload;

begin
  if EngArea8<>nil then begin
    SetHelpTopic('TERMINAT.HLP', '^hPageDown^n');                     { Select help for this screen. }
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    ExtPArea2 := XferArea9;
    if ModemEdGetModemEd4(XferArea4, ' Select download protocol ', 0)<>27 then begin
      case XferArea4 of
        3: begin
          if SessArea7 then begin
            TermKeysUpdateTermKeys19('Quit chatmode first', 1);
          end else if TermKeysGetTermKeys31(XferArea8, ' Enter filename to recieve in ', 0) then begin
            CallArea4 := ShowDialogs('ASCII transfer', 'Download', 'Receive/view', 3, 1);
            if CallArea4=1 then begin
              XferArea3 := XferArea8;
              ExtProtoUpdateExtProto10(longint(EngArea8), 1, 8, 0, '');
            end else if CallArea4=2 then begin
              assign(PbFiArea18, ExpandEnv(XferArea8));               { Associate the file with its DOS name. }
              {$I+}settextbuf(PbFiArea18, FidoArea43, 4096); {$I-}
              if TermKeysSetClose2(PbFiArea18Value, ExpandEnv(XferArea8)) then begin
                {$I+}writeln(PbFiArea18, CentreText('ASCII download '+MenuFmtGetMenuFmt6+' '+MenuFmtReadTime2, 40)); {$I-}
                {$I+}writeln(PbFiArea18, RepeatChar(ord(CallArea16), 79)+#13#10); {$I-}
                EngArea9 := 0;
                EngArea15 := 1;
                if not SessArea13 then begin
                  TermKeysUpdateTermKeys20('Press ESC to stop ASCII download', 30, 1);
                end;
              end;
            end;
          end;
        end;
        1..10: begin
          if (XferArea4 in [4..6]) and not TermKeysGetTermKeys31(XferArea3, ' Enter filename to download ', 0) then begin
            exit;
          end;
          case XferArea4 of
            1: begin
              FileArea19 := chr(6);
            end;
            2: begin
              FileArea19 := chr(10);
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
            10: begin
              FileArea19 := chr(9);
            end;
          end;
          ExtProtoUpdateExtProto10(longint(EngArea8), 1, ord(FileArea19), 0, '');
        end;
        11..22: begin
          if CnstArea62View[XferArea4].a<>0 then begin
            if TermKeysGetTermKeys31(FileArea16, ' Enter file(s) to download ', 0) then begin
            end;
          end;
          XferWinUpdateDownload(XferArea4);
        end;
      end;
    end;
  end;
end;

end.
