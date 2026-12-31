{ FTS file requests / mailer sessions. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FidoMail;
interface
uses Imports;
procedure FidoMailUpdateFidoMail12;
procedure FidoMailUpdateFidoMail18(Arg3: byte; Arg5: string; Arg6: integer);
implementation

procedure FidoMailUpdateFidoMail12;

begin
  RunExternalProgram('', UserArea66, 0, 0, 1);
  WinPickUpdateWinPick20;
end;


procedure FidoMailUpdateFidoMail18(Arg3: byte; Arg5: string; Arg6: integer);
var
  Value: byte;
  Value2: byte;
  Total: longint;
  Total2: longint;
  Flag: boolean;
  Flag2: boolean;
  Flag3: boolean;
  Value3: byte;
  Temp: TByteArray400;
  Value4: byte;
  Value5: byte;
  Temp2: TStr25;
  Value6: byte;
  Temp3: TItems8 absolute Temp;
  Value7: byte absolute Temp2;
  ArgView: byte absolute Arg5;

  procedure FidoMailUpdateFidoMail14;
  var
    Temp4: byte;
    Num: byte;
    Temp5: TByteArray6;
    Value8: word;
    Value9: word;
    Temp6: word;
    Num2: word;
    Value10: byte;
    Value11: byte;
    Num3: word;
    Temp7: TByteArray2;
    Temp8: word;
    Num4: word;
    Temp9: TByteArray8;
    Value12: byte;
    Value13: byte;
    Temp10: TByteArray2;
    Num5: word;
    Num6: word;
    Temp11: TByteArray16;
    Num7: word;
    Temp12: TByteArray1;
    Temp13: TStr12;

    function GetFidoMail(Arg19: TStr79): boolean;
    var
      Temp14: TByteArray14;
      Addr: pointer;
      Temp15: TByteArray26;

    begin
      GetFidoMail := false;
      FindFirst(Arg19, 32, Temp15);                                   { Start the directory search. }
      if (DosStatus<>0) or (Addr=nil) then begin
        exit;
      end;
      SetNextFileFunc(ExtPArea, @ApAbsPclFindFile);
      SetFileMask(ExtPArea, Arg19);
      ApZmodemUpdateApZmodem31(ExtPArea);
      if PortResult=0 then begin
        GetFidoMail := true;
        Num := 1;
      end;
    end;


    function FidoMailSetClose3: longint;
    var
      Num8: TByteArray2;
      Num9: TByteArray2;
      Num10: TByteArray2;
      Temp16: TByteArray2;
      Temp17: TByteArray2;
      Temp18: TByteArray2;
      Temp19: TByteArray2;
      Total3: longint;

    begin
      GetDate(Temp18, Temp17, Temp16, Num10);                         { Read the system date. }
      GetTime(Num10, Num9, Num8, Temp19);
      PackTime(Temp18, Total3);
      FidoMailSetClose3 := Total3;
    end;


  begin
    Num := 0;
    StartClock(8);
    PbFiArea2 := '      ';
    LastKey := 0;                                                     { Check the keyboard input. }
    if FidoArea4<>0 then begin
      PbFiArea2 := FidoArea2;
    end else begin
      while (word(DgroArea7)>=ElapsedSecs(8)) and (GetApCom3(longint(EngArea8)) and ((FidoArea2<>PbFiArea2) and (
  LastKey<>27))) do
    begin
        if TermEngGetTermEng9(InfoArea4) then begin
          PbFiArea2 := copy(PbFiArea2, 2, 5)+InfoArea4;
        end;
        if GetScreSave then begin
          LastKey := ScreSaveGetScreSave;                             { Check the keyboard input. }
        end;
      end;
    end;
    Total := FidoMailSetClose3;
    if FidoArea2=PbFiArea2 then begin
      FidoArea9 := false;
      for CallArea4 := 1 to NodeArea9 do begin
        if Value<>0 then begin
          FidoArea31 := FidoArea19;
          if PFields2(NodeArea8)^.f[CallArea4].a<>0 then begin
            FidoArea9 := true;
          end;
        end;
        if not FidoArea9 then begin
          FidoArea31View := PItems2(NodeArea8)^[CallArea4].a;
          SetuArea12 := 1;
          while (SetuArea12<=20) and ((PFields5(EmsiArea)^.f[SetuArea12].a<>0) and not FidoArea9) do begin
            if TermKeysGetTermKeys12(PFields6(EmsiArea)^.f[SetuArea12], FidoArea31View) then begin
              FidoArea9 := true;
              CallArea4 := NodeArea9;
            end;
            inc(SetuArea12);
          end;
        end;
      end;
      Temp4 := 0;
      if SetuArea10=187 then begin
        Temp4 := GetKeyTables2;
      end;
      if FidoArea9 or ((Temp4<>0) or ((FidoArea3<>0) or (FidoArea4<>0))) then begin
        ExtPArea20 := 0;
        if (FidoArea=10) and (EngArea24=#1) then begin
          ChangeBufferSizes(EngArea8, 0, 16484);
          if PortResult=10008 then begin
            TermKeysUpdateTermKeys19('Low on memory, abrting', 1);
          end;
        end;
        ExtProtoUpdateExtProto10(longint(EngArea8), 0, FidoArea, 1, '');
        ZmodArea7 := PbSeArea82;
        ExtPArea4 := 0;
        ExtProtoUpdateExtProto6(ExtPArea, 1, 0);
        ExtPArea4 := 1;
        for PbFiArea := 1 to NodeArea9 do begin
          FidoArea9 := false;
          if Value<>0 then begin
            if PFields2(NodeArea8)^.f[PbFiArea].a<>0 then begin
              FidoArea9 := true;
            end;
            FidoArea31 := FidoArea19;
          end;
          if not FidoArea9 then begin
            FidoArea31View := PItems2(NodeArea8)^[PbFiArea].a;
            SetuArea12 := 1;
            while (SetuArea12<=20) and ((PFields5(EmsiArea)^.f[SetuArea12].a<>0) and not FidoArea9) do begin
              if TermKeysGetTermKeys12(PFields6(EmsiArea)^.f[SetuArea12], FidoArea31View) then begin
                FidoArea9 := true;
              end;
              inc(SetuArea12);
            end;
          end;
          if FidoArea9 then begin
            case PFields7(NodeArea8)^.f[PbFiArea].a of
              0: begin
                PortResult := 5000;
                ExtProtoUpdateFile(14, 13, 45);
                { Start the directory search. }
                FindFirst(NodeListExpandPath2(PItems2(NodeArea8)^[PbFiArea].a)+PFields9(NodeArea8)^.f[PbFiArea].a, 32,
  PbSeArea409);
                inc(Total, 1);
                PbFiArea2 := GetSmalHel2(Total)+'.PKT';
                assign(ImpoArea12, NodeListExpandPath2(PItems2(NodeArea8)^[PbFiArea].a)+PFields9(
  NodeArea8)^.f[PbFiArea].a);
                rename(ImpoArea12, NodeListExpandPath(PItems6(NodeArea8)^[PbFiArea].a)+PbFiArea2);
                NodeArea7 := ioresult;
                if NodeArea7=0 then begin
                  if GetFidoMail(NodeListExpandPath(PItems6(NodeArea8)^[PbFiArea].a)+PbFiArea2) then begin
                    assign(ImpoArea12, NodeListExpandPath(PItems6(NodeArea8)^[PbFiArea].a)+PbFiArea2);
                    erase(ImpoArea12);
                    NodeArea7 := ioresult;                            { Check the file operation. }
                  end else begin
                    rename(ImpoArea12, NodeListExpandPath2(PItems2(NodeArea8)^[PbFiArea].a)+PFields9(
  NodeArea8)^.f[PbFiArea].a);
                    NodeArea7 := ioresult;
                  end;
                end;
              end;
              2: begin
                if FidoArea6=0 then begin
                  PortResult := 5002;
                  ExtProtoUpdateFile(14, 13, 45);
                  if Value<>0 then begin
                    ClearTermKeys(PFields11(EmsiArea)^.f, FidoArea31);
                    PbFiArea2 := VideHelpGetVideHelp2(FidoArea32)+VideHelpGetVideHelp2(FidoArea33)+'.REQ';
                    { Associate the file with its DOS name. }
                    assign(ImpoArea12, NodeListExpandPath(FidoArea19)+'MANUMAIL.REQ');
                    rename(ImpoArea12, NodeListExpandPath(FidoArea19)+PbFiArea2);
                    NodeArea7 := ioresult;
                    if GetFidoMail(NodeListExpandPath(FidoArea19)+PbFiArea2) then begin
                      assign(ImpoArea12, NodeListExpandPath(FidoArea19)+PbFiArea2);
                      erase(ImpoArea12);
                      NodeArea7 := ioresult;
                    end else begin
                      rename(ImpoArea12, NodeListExpandPath(FidoArea19)+'MANUMAIL.REQ');
                    end;
                    NodeArea7 := ioresult;                            { Check the file operation. }
                  end else if GetFidoMail(NodeListExpandPath2(PItems2(NodeArea8)^[PbFiArea].a)+PFields9(
  NodeArea8)^.f[PbFiArea].a) then begin
                    if Value3<5 then begin
                      inc(Value3);
                      Temp3[Value3] := NodeListExpandPath2(PItems2(NodeArea8)^[PbFiArea].a)+PFields9(
  NodeArea8)^.f[PbFiArea].a;
                    end else begin
                      assign(ImpoArea12, NodeListExpandPath2(PItems2(NodeArea8)^[PbFiArea].a)+PFields9(
  NodeArea8)^.f[PbFiArea].a);
                      erase(ImpoArea12);
                      NodeArea7 := ioresult;
                    end;
                  end;
                end;
              end;
              1: begin
                if FidoArea5=0 then begin
                  PortResult := 5003;
                  ExtProtoUpdateFile(14, 13, 45);
                  { Associate the file with its DOS name. }
                  assign(PbFiArea18, NodeListExpandPath2(PItems2(NodeArea8)^[PbFiArea].a)+PFields9(
  NodeArea8)^.f[PbFiArea].a);
                  ImpoArea3 := NodeListExpandPath2(PItems2(NodeArea8)^[PbFiArea].a)+'TMP';
                  assign(FidoArea28, ImpoArea3);
                  reset(PbFiArea18);
                  NodeArea7 := ioresult;
                  rewrite(FidoArea28);
                  if (ioresult=0) and (NodeArea7=0) then begin
                    FidoArea9 := false;
                    {$I+}while not eof(PbFiArea18) and not FidoArea9 do begin{$I-}
                      {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
                      if (PbFiArea2Ch<>#0) and not (UserArea16 in ['%', ';']) then begin
                        SetuArea12 := 0;
                        if UserArea16='#' then begin
                          SetuArea12 := 1;
                        end else if UserArea16='^' then begin
                          SetuArea12 := 2;
                        end;
                        if SetuArea12>0 then begin
                          delete(PbFiArea2, 1, 1);                    { Remove characters from the string. }
                        end;
                        FSplit(PbFiArea2, FidoArea30, FileArea46, FileArea47);
                        FindFirst(PbFiArea2, 32, PbSeArea409);
                        if DosStatus<>0 then begin
                          PortResult := 5004;
                          ExtProtoUpdateFile(14, 13, 45);
                        end;
                        while DosStatus=0 do begin
                          if pointer(NodeArea13)=nil then begin
                            PortResult := 5005;
                            ExtProtoUpdateFile(14, 13, 45);
                          end else if HostArea53<>0 then begin
                            if GetFidoMail(FidoArea30+HostArea53Text) then begin
                              if SetuArea12=1 then begin
                                PortResult := 5006;
                                ExtProtoUpdateFile(14, 13, 45);
                                assign(ImpoArea12, PbFiArea2);        { Associate the file with its DOS name. }
                                rewrite(ImpoArea12, 1);
                                close(ImpoArea12);
                                NodeArea7 := ioresult;
                              end else if SetuArea12=2 then begin
                                PortResult := 5007;
                                ExtProtoUpdateFile(14, 13, 45);
                                assign(ImpoArea12, PbFiArea2);
                                erase(ImpoArea12);
                                NodeArea7 := ioresult;
                              end;
                            end else begin
                              {$I+}writeln(FidoArea28, FidoArea30+HostArea53Text); {$I-}
                            end;
                          end;
                          FindNext(PbSeArea409);                      { Continue the directory search. }
                        end;
                      end;
                    end;
                    close(PbFiArea18);
                    close(FidoArea28);
                    erase(PbFiArea18View);
                    rename(FidoArea28View, NodeListExpandPath2(PItems2(NodeArea8)^[PbFiArea].a)+PFields9(
  NodeArea8)^.f[PbFiArea].a);
                    NodeArea7 := ioresult;
                    FindFirst(NodeListExpandPath2(PItems2(NodeArea8)^[PbFiArea].a)+PFields9(NodeArea8)^.f[PbFiArea].a, 32,
  PbSeArea409);
                    { Check the DOS return code. }
                    if (DosStatus=0) and (pointer(NodeArea13)=nil) then begin
                      erase(FidoArea28View);
                      NodeArea7 := ioresult;
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
        if (Num=0) and ((FidoArea3<>0) or (FidoArea4<>0)) then begin
          Temp13 := GetSmalHel2(MenuFmtGetMenuFmt9)+'.PKT';
          assign(ImpoArea12, Temp13);                                 { Associate the file with its DOS name. }
          rewrite(ImpoArea12, 1);
          fillchar(Num7, 58, 0);
          Num7 := CnstArea22View[FidoArea22].a;
          Num6 := 2;
          Num5 := CnstArea21View[FidoArea22].a;
          Value13 := 5;
          Value11 := 1;
          Value12 := LeadingNumber(copy(KeysArea5, 1, 1));
          Num4 := CnstArea19View[FidoArea22].a;
          Value10 := LeadingNumber(copy(KeysArea5, 3, 2));            { Extract the required part of the string. }
          Num3 := 256;
          Num2 := 1;
          Temp6 := Num4;
          Value9 := Temp8;
          Value8 := CnstArea55View[FidoArea22].a;
          blockwrite(ImpoArea12, Num7, 58);
          close(ImpoArea12);
          NodeArea7 := ioresult;
          if not GetFidoMail(Temp13) then begin
          end;
          erase(ImpoArea12);                                          { Remove the file from disk. }
          NodeArea7 := ioresult;
        end;
        ExtPArea20 := 1;
        ExtProtoUpdateExtProto6(ExtPArea, 0, 1);
        FreeApZmodem2(ExtPArea);
        if (FidoArea=10) and (EngArea24=#1) then begin
          ChangeBufferSizes(EngArea8, 0, FidoArea10+100);
        end;
      end;
      if FidoArea=10 then begin
        ExtPArea21 := ExtPArea21 and 32767;
      end;
      InitZmodem(ExtPArea, longint(EngArea8));
      if PortResult=0 then begin
        SetNextFileFunc(ExtPArea, @ApAbsPclFindFile);
        SetFileMask(ExtPArea, 'asdx1asd');
        ApZmodemUpdateApZmodem31(ExtPArea);
        FreeApZmodem2(ExtPArea);
      end;
    end else if LastKey<>27 then begin
      EmsiLinkWriteLine('Other end could not recieve');
    end;
  end;


  procedure FidoMailUpdateFidoMail13;
  var
    Temp8: TByteArray24;
    Num4: word;
    Temp20: TByteArray4;
    Value14: byte;
    Temp21: byte;
    Temp22: TFields13 absolute Temp8;
    Temp23: TFields14 absolute Temp8;

  begin
    Temp21 := 0;
    StartClock(6);                                                    { Mark the start of the interval. }
    StartClock(8);
    Temp22.f := '     ';
    while (ElapsedSecs(8)<75) and ((ElapsedSecs(6)<5) and (GetApCom3(longint(EngArea8)) and ((Temp22.f<>'**'#24'B0') and (
    (Temp22.f<>'   '#13#10) and (Num4<>27))))) do begin
      if TermEngGetTermEng9(Temp23.f) then begin
        StartClock(6);
        Temp22.f := copy(Temp22.f, 2, 4)+Temp23.f;
      end;
    end;
    WaitTicks(50);
    if GetApCom3(longint(EngArea8)) then begin
      if (FidoArea=10) and (EngArea24=#1) then begin
        ChangeBufferSizes(EngArea8, 0, 16484);
      end;
      ExtProtoUpdateExtProto10(longint(EngArea8), 1, FidoArea, 1, '');
      if (FidoArea=10) and (EngArea24=#1) then begin
        ChangeBufferSizes(EngArea8, 0, FidoArea10+100);
      end;
    end;
  end;


  procedure FidoMailUpdateFidoMail15;

  begin
    UserArea95 := UserArea32;
    UpdateOpCrt9(3, 19, ord(ScreenCols)-1-1, ord(ScreenRows)-1-1);
    UpdateOpCrt10;
  end;


  function FidoMailAllocBufferDevice(Arg20: TStr80; Arg21: TStr80; Arg22: TStr30; Arg23: byte; Arg24: byte; Arg25: byte;
  Arg26: longint;
    Arg27: TStr80; Arg28: char): boolean;
  var
    Num11: word;
    Letter: char;
    Flag4: boolean;
    Value15: byte;
    Letter2: char;
    Total4: longint;
    Num12: word;
    Num13: word;
    ArgView2: byte absolute Arg27;
    ArgView3: byte absolute Arg20;
    ArgView4: byte absolute Arg22;

  begin
    UpdateDeviDial(1);
    Num12 := OpCrArea13;
    Num13 := OpCrArea15;
    FidoMailUpdateFidoMail15;
    if ArgView2<>0 then begin
      EmsiLinkWriteLine(Arg27);
    end;
    StartClock(1);                                                    { Mark the start of the interval. }
    FidoArea7 := 0;
    Total4 := 0;
    Value := Arg23;
    FidoMailAllocBufferDevice := false;
    if TermKeysGetTermKeys11(CnstArea19View4[FidoArea22].a) then begin
      TermKeysUpdateTermKeys20('You must define address Zone:Net/Node.Point', 50, 1);
    end else begin
      Flag4 := EngArea31;
      EngArea31 := false;
      getmem(IemsArea3, 2048);                                        { Allocate the work area. }
      if not GetApCom3(longint(EngArea8)) then begin
        Value15 := 0;
        if (UserArea62<>0) and (Arg25=0) then begin
          ModemEdUpdateSetup(ord(ScreenCols)-31, Arg28);
        end;
        repeat
          inc(Value15);
          if LastKey=65535 then begin
            LastKey := 27;
          end else begin
            LastKey := 0;                                             { Check the keyboard input. }
          end;
          if Value15>1 then begin
            FlushInBuffer(longint(EngArea8));
            TermEngWriteWrite10(DialArea45, 0);
            ReportDialogsCarrier2(1);
            TermEngClearBuffer;
            WaitTicks(50);
            if DialArea47<>0 then begin
              WriteColourAt(ord(ScreenCols)-30, ord(ScreenRows)-3, EngArea48, '            Pausing for     ');
              StartClock(8);                                          { Mark the start of the interval. }
              while (DialArea47>ElapsedSecs(8)) and not GetScreSave do begin
                WriteColourAt(ord(ScreenCols)-6, ord(ScreenRows)-3, char(ProtArea13), NumberField(DialArea47-ElapsedSecs(
  8), 3));
                TermEngGetTermEng11(DialArea20, DialArea21);
              end;
              WriteColourAt(ord(ScreenCols)-30, ord(ScreenRows)-3, EngArea48, ' (A)dd time, Timeout in     ');
              PutCellAttr(ord(ScreenCols)-28, ord(ScreenRows)-3, char(ProtArea13));
              UserArea95 := ModeArea39;
              if GetScreSave then begin
                LastKey := ScreSaveGetScreSave;
              end;
            end;
          end;
          if LastKey<>27 then begin                                   { Check the keyboard input. }
            if Arg25<>0 then begin
              if CnstArea84View[Arg6].a<>#255 then begin
                if CnstArea84View[Arg6].a=#0 then begin
                  Letter2 := ImpoArea4;
                end else begin
                  Letter2 := CnstArea84View[Arg6].a;
                end;
                if ExtPArea27<>Letter2 then begin
                  TermKeysUpdateTermKeys18('Changing device');
                  RunTermEng7;
                  TermEngUpdateTermEng30(Letter2);
                  ReportTermEngAddress(1);
                  if PortResult<>0 then begin
                    CloseWindow;
                    ExtPArea27 := ImpoArea4;
                    RunTermEng7;
                    TermEngUpdateTermEng30(ExtPArea27);
                    ReportTermEngAddress(0);
                    LastKey := 27;                                    { Check the keyboard input. }
                  end else begin
                    ReportDialogsCarrier3(0, ModeArea51, 1);
                    WaitTicks(150);
                    TermEngClearBuffer;
                    CloseWindow;
                  end;
                end else begin
                  TermEngUpdateTermEng30(Letter2);
                  ReportTermEngAddress(1);
                end;
                DialArea23 := ModeArea6;
              end;
            end else begin
              if Arg28=#0 then begin
                Letter2 := ImpoArea4;
              end else begin
                Letter2 := Arg28;
              end;
              if (Letter2<>#255) and (ExtPArea27<>Letter2) then begin
                TermKeysUpdateTermKeys18('Changing device');
                RunTermEng7;
                TermEngUpdateTermEng30(Letter2);
                ReportTermEngAddress(1);
                if PortResult<>0 then begin
                  CloseWindow;
                  ExtPArea27 := ImpoArea4;
                  RunTermEng7;
                  TermEngUpdateTermEng30(ExtPArea27);
                  ReportTermEngAddress(0);
                  LastKey := 27;                                      { Check the keyboard input. }
                end else begin
                  ReportDialogsCarrier3(0, ModeArea51, 1);
                  WaitTicks(150);
                  TermEngClearBuffer;
                  CloseWindow;
                end;
              end else begin
                ReportTermEngAddress(1);
              end;
            end;
            if LastKey<>27 then begin                                 { Check the keyboard input. }
              WaitTicks(50);
              FlushInBuffer(longint(EngArea8));
              TermEngClearBuffer;
              if (PbSeArea373<>0) and (FidoArea8<>0) then begin
                ImpoArea3Value := 0;
                DialerReadDateFile(Arg21, HostArea33);
                if ImpoArea3Value<>0 then begin
                  EmsiLinkWriteLine(ImpoArea3);
                end;
                if UpdateOpCrt then begin
                  LastKey := ScreSaveGetScreSave;                     { Check the keyboard input. }
                end;
              end else begin
                {$I+}writeln(StdOutput); {$I-}
              end;
              if ArgView3=0 then begin
                Arg20 := CnstArea12View[NodeArea11].a;
              end;
              if SetuArea58<>0 then begin
                EmsiLinkWriteLine('Private dialing enabled');
              end else begin
                EmsiLinkWriteLine('Dialing '+Arg20+Arg21);
              end;
              TermEngWriteWrite10(Arg20+Arg21+ModeArea41, 0);
              if ArgView4<>0 then begin
                EmsiLinkWriteLine('Password protected session ('+TermKeysGetTermKeys28(Arg22)+')');
              end;
              StartClock(8);                                          { Mark the start of the interval. }
              if ModeArea4 and (EngArea24=#5) then begin
                while not GetScreSave and (ElapsedSecs(8)<=0) do begin
                  TaskEnvUpdateTaskEnv5;
                end;
              end else begin
                while not GetScreSave and (ElapsedSecs(8)<2) do begin
                  TaskEnvUpdateTaskEnv5;
                end;
              end;
              FlushInBuffer(longint(EngArea8));
              TermEngClearBuffer;
              LastKey := 0;                                           { Check the keyboard input. }
              StartClock(1);
              StartClock(8);
              Num11 := DialArea46;
              Letter := chr(0);
            end;
            while (Num11>ElapsedSecs(8)) and (not GetApCom3(longint(EngArea8)) and ((Letter=#0) and (LastKey=0))) do begin
              if GetScreSave then begin
                LastKey := ScreSaveGetScreSave;
                case LastKey of
                  65, 97: begin
                    if Num11<300 then begin
                      inc(Num11, 15);
                    end;
                    LastKey := 0;                                     { Check the keyboard input. }
                  end;
                  32: begin
                  end;
                else
                  if LastKey<>27 then begin
                    LastKey := 0;
                  end;
                end;
              end;
              { Display the text with its screen attribute. }
              WriteColourAt(ord(ScreenCols)-6, ord(ScreenRows)-3, char(ProtArea13), NumberField(Num11-ElapsedSecs(8), 3));
              UserArea95 := ModeArea39;
              StartClock(7);
              while (CompArea4(EngArea8)<>0) and ((ElapsedSecs(7)<2) and not GetScreSave) do begin
                while TermEngGetTermEng9(HostArea7) do begin
                  if SetuArea58=0 then begin
                    {$I+}write(StdOutput, HostArea7); {$I-}
                  end;
                end;
                WaitTicks(1);
              end;
              { Locate the text in the string. }
              if (pos(DialArea44, UpdateApmiApmo4(HostLine))<>0) and GetApCom3(longint(EngArea8)) then begin
                WaitTicks(25);
              end;
              if not GetApCom3(longint(EngArea8)) then begin
                for CallArea4 := 1 to 6 do begin
                  if (CnstArea66View[CallArea4].a<>0) and (pos(CnstArea66View2[CallArea4], UpdateApmiApmo4(HostLine))<>0)
  then begin
                    Letter := CallArea4Ch;
                    TermKeysUpdateTermKeys19(CnstArea66View2[CallArea4], 0);
                    if UpdateOpCrt then begin
                      LastKey := ScreSaveGetScreSave;
                    end;
                    RunTermEng3(CnstArea66View2[CallArea4]);
                  end;
                end;
              end;
              TermEngGetTermEng11(DialArea20, DialArea21);
            end;
            if LastKey<>27 then begin                                 { Check the keyboard input. }
              {$I+}writeln(StdOutput); {$I-}
            end;
            if GetApCom3(longint(EngArea8)) then begin
              if not DialArea13 then begin
                StartClock(1);
              end;
              TimeDialer(0);
              EmsiLinkWriteLine('Carrier detect');
              EmsiLinkWriteLine('Connect speed : '+LongStr(DialArea23));
              EmsiLinkWriteLine('Connect string: '+DialArea6);
              StartClock(8);                                          { Mark the start of the interval. }
              if ModeArea4 and (EngArea24=#5) then begin
                while ElapsedSecs(8)<2 do begin
                  if TermEngGetTermEng9(InfoArea4) then begin
                    {$I+}write(StdOutput, InfoArea4); {$I-}
                  end;
                end;
              end else begin
                while (CompArea4(EngArea8)<>0) and (GetApCom3(longint(EngArea8)) and (ElapsedSecs(8)<2)) do begin
                  if TermEngGetTermEng9(InfoArea4) then begin
                    {$I+}write(StdOutput, InfoArea4); {$I-}
                  end;
                end;
              end;
              if (Arg26>0) and (DialArea23<Arg26) then begin
                TermKeysUpdateTermKeys18('Connect baud only '+LongStr(DialArea23)+', minimum is '+LongStr(Arg26)+
    '. Press ESC to hangup now!');
                StartClock(6);                                        { Mark the start of the interval. }
                while not GetScreSave and (ElapsedSecs(6)<10) do begin
                  WriteAt(3, 3, NumberField(10-ElapsedSecs(6), 2));
                end;
                CloseWindow;
                if GetScreSave then begin
                  LastKey := ScreSaveGetScreSave;
                  if LastKey=27 then begin
                    ReportDialogsCarrier2(1);
                    LastKey := 32;
                  end;
                end;
              end;
            end;
          end;
        { Check the keyboard input. }
        until GetApCom3(longint(EngArea8)) or ((LastKey=27) or (Value15>=FidoArea24) and (FidoArea24<>0));
      end else begin
        EmsiLinkWriteLine('Carrier high, handshake at once');
      end;
      if not GetApCom3(longint(EngArea8)) then begin
        FileArea15 := 0;
        if LastKey=27 then begin
          WaitTicks(50);
        end;
        if not DialArea13 then begin
          ReportDialogsCarrier2(1);
          DialerUpdateDialer4;
        end else begin
          Value2 := FidoArea20;
          FidoArea20 := 0;
          ReportDialogsCarrier2(1);
          TermKeysUpdateTime(1, nil);
          FidoArea20 := Value2;
          UserArea95 := UserArea32;
          if PbFiArea2Ch<>#0 then begin
            {$I+}writeln(StdOutput, #13+MenuFmtGetMenuFmt6+' '+MenuFmtReadTime2+' '+PbFiArea2); {$I-}
          end;
        end;
      end else if (LastKey<>27) and GetApCom3(longint(EngArea8)) then begin
        EngArea20 := 1;
        FidoArea11 := SetuArea38;
        ExtPArea28 := SetuArea40;
        inc(PFields18(DialArea27)^.f);
        StartClock(8);                                                { Mark the start of the interval. }
        getmem(EmsiArea, 521);
        fillchar(PByte(EmsiArea)^, 521, 0);
        if EmsiLinkGetEmsiLink3(FidoArea5, FidoArea6, Arg25, FidoArea, Arg6, ArgView4, 1, Total4) then begin
          ExtPArea2 := false;
          UpdateWindows;
          ScrArea6 := 1;
          Value3 := 0;
          fillchar(Temp, 400, 0);
          LastKey := 0;
          FidoMailUpdateFidoMail14;
          if LastKey<>27 then begin                                   { Check the keyboard input. }
            FidoMailUpdateFidoMail13;
          end;
          if PortResult=0 then begin
            for CallArea4 := 1 to Value3 do begin
              assign(ImpoArea12, Temp3[CallArea4]);
              erase(ImpoArea12);
              NodeArea7 := ioresult;
            end;
          end;
          ScrArea6 := 0;
          UpdateWindows2;
          ZmodArea7 := false;
          OpCrArea11 := ExtPArea25;
          TermEngClearBuffer;
          FidoMailAllocBufferDevice := true;
          ReportDialogsCarrier2(1);
        end else if LastKey<>27 then begin
          EmsiLinkWriteLine('Timeout, terminating');
        end;
        freemem(EmsiArea, 521);                                       { Return the work area to the heap. }
        Value2 := FidoArea20;
        FidoArea20 := 0;
        if FidoArea8<>0 then begin
          FileArea15 := 0;
          ReportDialogsCarrier(pointer(ElapsedSecs(1)+Total4));
          UserArea95 := UserArea32;
          if PbFiArea2Ch<>#0 then begin
            {$I+}writeln(StdOutput, #13+MenuFmtGetMenuFmt6+' '+MenuFmtReadTime2+' '+PbFiArea2); {$I-}
          end;
        end else begin
          FileArea15 := -1;
          ReportDialogsCarrier(pointer(ElapsedSecs(1)+Total4));
        end;
        FidoArea20 := Value2;
      end;
      freemem(IemsArea3, 2048);                                       { Return the work area to the heap. }
      EngArea31 := Flag4;
      OpCrArea13 := Num12;
      OpCrArea15 := Num13;
      FidoArea11 := SetuArea37;
      ExtPArea28 := SetuArea39;
      UpdateDeviDial(0);
      if (FidoArea7<>0) and ((UserArea69<>0) and not RunExternalProgram('', UserArea69Text, 0, 0, 1)) then begin
        TermKeysUpdateTermKeys19('Error running incoming mail program', 1);
      end;
      if Arg24<>0 then begin
        NodeListUpdateNodeList4(Arg24);
      end;
      if GetApCom3(longint(EngArea8)) then begin
        ReportDialogsCarrier2(1);
      end;
      FileArea15 := -1;
    end;
  end;


  procedure FidoMailUpdateNumber;
  var
    Value16: longint;
    Value17: byte;
    Idx: byte;
    Temp21: TStr25;

  begin
    NodeArea15 := 0;
    if GetNodeList2(PbFiArea2, HostArea55, PbSeArea418, FidoArea29, 1, '', CnstArea19View[FidoArea22].a, Value16, Value17,
  Idx, Temp21) then begin
      FidoMailAllocBufferDevice(CnstArea12View[Value17].a+Temp21, PbFiArea2, HostArea55, FidoArea12, 1, 0, Value16,
  'Calling '+NodeArea15View, char(Idx));
    end;
  end;


  procedure FidoMailFindFileFiles;
  var
    Temp24: TStr61;
    Temp25: TStr25;
    Temp26: TStr25;
    Temp27: TByteArray256;
    Temp28: TByteArray512;
    Temp29: TByteArray1;
    Temp30: TStr30;
    Value18: byte;
    Value19: byte;
    Value20: byte;
    Temp31: TByteArray1;
    Temp32: TStr1;
    Temp33: TByteArray6;
    Temp34: TStr25;
    Value21: byte absolute Temp26;
    Value22: byte absolute Temp24;
    Value23: byte absolute Temp25;
    Temp35: TFields19 absolute Temp33;
    Temp36: TFields20 absolute Temp33;
    Value24: byte absolute Temp33;
    Value25: byte absolute Temp32;
    Temp37: text absolute Temp27;

  begin
    Value21 := 0;
    Value22 := 0;
    Value23 := 0;
    FidoArea9 := GetNodeList2(Value22, Value23, Value21, FidoArea29, 0, '', CnstArea19View[FidoArea22].a, Temp35.f,
  Temp36.f, Value24,
    Temp34);
    ClearTermKeys(Temp26, FidoArea31);
    if not FidoArea9 and (Value21<>0) then begin
      FidoArea9 := ConfirmChoice('Address not found, send to '+TermKeysGetTermKeys9(FidoArea31View)+' anyway ?', 0, 0);
    end;
    if FidoArea9 then begin
      Value18 := FidoArea17;
      FidoArea17 := 0;
      ChangeFileMgr(0);
      FidoArea17 := Value18;
      if (XferArea<>nil) and (LastKey=27) then begin                  { Check the keyboard input. }
        ApAbsPclUpdateApAbsPcl18(longint(ExtPArea), XferArea, HostArea);
      end else if (XferArea<>nil) and (LastKey<>27) then begin
        ClearTermKeys(Temp26, FidoArea31);
        if ConfirmChoice('Delete files after sending', 0, 0) then begin
          Temp32 := '^';
        end else begin
          Value25 := 0;
        end;
        if FidoArea12<>0 then begin
          Temp30 := 'MANUMAIL';
          FidoArea31 := FidoArea19;
          { Start the directory search. }
          FindFirst(NodeListExpandPath(FidoArea31)+'*.*', 32, PbSeArea409);
          if DosStatus=3 then begin
            FaxTablGetFaxTabl6(NodeListExpandPath(FidoArea31));
          end;
        end else begin
          Temp30 := VideHelpGetVideHelp2(FidoArea32)+VideHelpGetVideHelp2(FidoArea33);
          if FidoArea34<>0 then begin
            Temp30 := Temp30+'.PNT\0000'+VideHelpGetVideHelp2(FidoArea34);
          end;
          FindFirst(NodeListExpandPath2(FidoArea31View)+'*.*', 32, PbSeArea409);
          if DosStatus=3 then begin                                   { Check the DOS return code. }
            FaxTablGetFaxTabl6(NodeListExpandPath3(FidoArea31View));
          end;
        end;
        if SetTermKeys(NodeListExpandPath(FidoArea31)+Temp30+'.CLO', 1) then begin
          {$I+}settextbuf(PbFiArea18, Temp28, 512); {$I-}
          FidoArea9 := UserArea65;
          if FidoArea9 then begin
            assign(FidoArea28, NodeListExpandPath(FidoArea31)+Temp30+'.BBS');
            append(FidoArea28);
            if ioresult<>0 then begin                                 { Check the file operation. }
              rewrite(FidoArea28);
              if ioresult<>0 then begin
                FidoArea9 := false;
              end;
            end;
          end;
          UpdateProtHelp(ExtPArea, longint(EngArea8));
          SetFileList(ExtPArea, longint(XferArea));
          SetNextFileFunc(ExtPArea, @ApAbsPclSetStatus4);
          PFields21(PPointer(ExtPArea)^)^.f := 1;
          PFields22(PPointer(ExtPArea)^)^.f := 0;
          Value20 := 0;
          while ApAbsPclSetStatus4(ExtPArea, PbFiArea2) do begin
            {$I+}writeln(PbFiArea18, Temp32+PbFiArea2); {$I-}
            if FidoArea9 then begin
              Value19 := 0;
              { Associate the file with its DOS name. }
              assign(Temp37, AddBackslash(ApmiApmoGetApmiApmo8(PbFiArea2))+'FILES.BBS');
              {$I+}settextbuf(Temp37, PbFiArea19, 4096); {$I-}
              reset(Temp37);
              NodeArea7 := ioresult;
              if NodeArea7=0 then begin
                Value19 := 2;
              end else begin
                assign(Temp37, AddBackslash(ApmiApmoGetApmiApmo8(PbFiArea2))+'DESCRIPT.ION');
                {$I+}settextbuf(Temp37, PbFiArea19, 4096); {$I-}
                reset(Temp37);
                NodeArea7 := ioresult;                                { Check the file operation. }
                if NodeArea7=0 then begin
                  Value19 := 1;
                end;
              end;
              if Value19<>0 then begin
                HostArea55 := ApmiApmoGetApmiApmo6(PbFiArea2);
                if Value20=0 then begin
                  Value20 := 1;
                  {$I+}writeln(FidoArea28); {$I-}
                  {$I+}writeln(FidoArea28, '- Files from '+CnstArea20View[FidoArea22]+' '+TermKeysGetTermKeys9(
  CnstArea19View4[FidoArea22].a)); {$I-}
                  {$I+}writeln(FidoArea28, '- Via '+GetStrUtil14('cx'#9'¡p¦ºäG', 23455, -1161939681)+' '+KeysArea5+' '+
  MenuFmtGetMenuFmt6+
    ' '+MenuFmtReadTime2); {$I-}
                  {$I+}writeln(FidoArea28); {$I-}
                end;
                ImpoArea := false;
                {$I+}while not eof(Temp37) and not ImpoArea do begin{$I-}
                  {$I+}readln(Temp37, ImpoArea3); {$I-}
                  if UpdateApmiApmo4(WordAt(ImpoArea3, 1))=HostArea55 then begin
                    ImpoArea := true;
                    if Value19=1 then begin
                      CallArea4 := pos(' ', ImpoArea3);               { Locate the text in the string. }
                      if CallArea4<>0 then begin
                        {$I+}writeln(FidoArea28, PadRight(copy(ImpoArea3, 1, CallArea4), 13)+copy(ImpoArea3, CallArea4+1,
  255)); {$I-}
                      end;
                    end else if Value19=2 then begin
                      {$I+}writeln(FidoArea28, ImpoArea3); {$I-}
                      ImpoArea3 := ' ';
                      {$I+}while (ImpoArea3Value<>0) and ((MailHeader=32) and not eof(Temp37)) do begin{$I-}
                        {$I+}readln(Temp37, ImpoArea3); {$I-}
                        if (ImpoArea3Value<>0) and (MailHeader=32) then begin
                          {$I+}writeln(FidoArea28, ImpoArea3); {$I-}
                        end;
                      end;
                    end;
                  end;
                end;
                if not ImpoArea then begin
                  {$I+}writeln(FidoArea28, PadRight(HostArea55, 13)+'No description'); {$I-}
                end;
                close(Temp37);                                        { Release the file handle. }
                NodeArea7 := ioresult;
              end;
            end;
          end;
          close(PbFiArea18);
          NodeArea7 := ioresult;
          if FidoArea9 then begin
            close(FidoArea28);
            NodeArea7 := ioresult;
          end;
          ApAbsPclUpdateApAbsPcl18(longint(ExtPArea), XferArea, HostArea);
          ProtHelpUpdateProtHelp2(ExtPArea);
          if FidoArea9 and (Value19<>0) then begin
            reset(PbFiArea18);                                        { Open an existing file. }
            assign(FidoArea28, NodeListExpandPath(FidoArea31)+Temp30+'.TMP');
            rewrite(FidoArea28);
            while not eof(PbFiArea18) do begin
              readln(PbFiArea18, ImpoArea3);
              if ImpoArea3<>'^'+NodeListExpandPath(FidoArea31)+Temp30+'.BBS' then begin
                writeln(FidoArea28, ImpoArea3);
              end;
            end;
            writeln(FidoArea28, '^'+NodeListExpandPath(FidoArea31)+Temp30+'.BBS');
            close(PbFiArea18);                                        { Release the file handle. }
            close(FidoArea28);
            erase(PbFiArea18View);
            rename(FidoArea28View, NodeListExpandPath(FidoArea31)+Temp30+'.CLO');
            NodeArea7 := ioresult;
          end else if FidoArea9 then begin
            erase(FidoArea28View);
          end;
          NodeListUpdateNodeList4(1);
          if (Value22<>0) and ((FidoArea12=0) and ConfirmChoice('Call system now ?', 0, 1)) then begin
            FidoMailAllocBufferDevice(CnstArea12View[Temp36.f].a+Temp34, Temp24, Temp25, FidoArea12, 1, 0, 0, 'Calling '+
  NodeArea15View, char(
    Value24));
          end;
        end;
      end;
    end;
  end;


  procedure FidoMailFindFileAddress;
  var
    Temp24: TStr61;
    Temp25: TStr25;
    Temp26: TStr25;
    Temp38: TByteArray6;
    Num14: TStr25;
    Value21: byte absolute Temp26;
    Value22: byte absolute Temp24;
    Value23: byte absolute Temp25;
    Temp39: TFields19 absolute Temp38;
    Temp40: TFields20 absolute Temp38;
    Value26: byte absolute Temp38;

  begin
    Value21 := 0;
    Value22 := 0;
    Value23 := 0;
    FidoArea9 := GetNodeList2(Value22, Value23, Value21, FidoArea29, 0, '', CnstArea19View[FidoArea22].a, Temp39.f,
  Temp40.f, Value26,
    Num14);
    ClearTermKeys(Temp26, FidoArea31);
    if not FidoArea9 and (Value21<>0) then begin
      FidoArea9 := ConfirmChoice('Address not found, send to '+TermKeysGetTermKeys9(FidoArea31View)+' anyway ?', 0, 0);
    end;
    if FidoArea9 then begin
      RunFileTags5(true);
      SetuArea12 := 0;
      for CallArea4 := 1 to FileArea18 do begin
        if CnstArea96View[CallArea4].a then begin
          inc(SetuArea12);
        end;
      end;
      if (SetuArea12<>0) and (LastKey<>27) then begin                 { Check the keyboard input. }
        if FidoArea12<>0 then begin
          PbFiArea2 := 'MANUMAIL';
          FidoArea31 := FidoArea19;
          FindFirst(NodeListExpandPath(FidoArea31)+'*.*', 32, PbSeArea409);
          if DosStatus=3 then begin
            FaxTablGetFaxTabl6(NodeListExpandPath(FidoArea31));
          end;
        end else begin
          PbFiArea2 := VideHelpGetVideHelp2(FidoArea32)+VideHelpGetVideHelp2(FidoArea33);
          if FidoArea34<>0 then begin
            PbFiArea2 := PbFiArea2+'.PNT\0000'+VideHelpGetVideHelp2(FidoArea34);
          end;
          { Start the directory search. }
          FindFirst(NodeListExpandPath2(FidoArea31View)+'*.*', 32, PbSeArea409);
          if DosStatus=3 then begin
            FaxTablGetFaxTabl6(NodeListExpandPath3(FidoArea31View));
          end;
        end;
        if SetTermKeys(NodeListExpandPath(FidoArea31)+PbFiArea2+'.REQ', 1) then begin
          for CallArea4 := 1 to FileArea18 do begin
            if CnstArea96View[CallArea4].a then begin
              writeln(PbFiArea18, CnstArea97View[CallArea4].a);
              if ioresult<>0 then begin
                CallArea4 := FileArea18;
              end;
            end;
          end;
          close(PbFiArea18);                                          { Release the file handle. }
          NodeArea7 := ioresult;
          NodeListUpdateNodeList4(1);
          if (Value22<>0) and ((FidoArea12=0) and ConfirmChoice('Call system now ?', 0, 1)) then begin
            FidoMailAllocBufferDevice(CnstArea12View[Temp40.f].a+Num14, Temp24, Temp25, FidoArea12, 1, 0, 0, 'Calling '+
  NodeArea15View, char(
    Value26));
          end;
        end;
      end;
    end;
  end;


  procedure FidoMailUpdateFidoMail16;
  var
    Num: word;
    Value27: byte;
    Value16: byte;
    Idx: integer;
    Value28: byte;
    Temp5: TByteArray1;
    Temp9: TByteArray26;

    procedure FidoMailFindFileDirectory(Arg19: byte);
    var
      Num15: word;
      Temp41: word;
      Num8: word;
      Num9: word;
      Num10: word;

      procedure FidoMailSetDirectory2;

      begin
        RunWindows4;
        OpCrArea13 := Num15;
        OpCrArea15 := Temp41;
        ExtPArea26 := Value28;
      end;


    begin
      Value28 := ExtPArea26;
      ExtPArea26 := 1;
      Num15 := OpCrArea13;
      Temp41 := OpCrArea15;
      FidoMailUpdateFidoMail15;
      UpdateOpCrt10;
      UpdateOpCrt5(1, 1);
      RunWindows3;
      repeat
        WriteColourAt(27, Arg19+1, ModeArea39, #26);                  { Display the text with its screen attribute. }
        Idx := 0;
        assign(PbFiArea18, NodeArea10+'MANUMAIL.REQ');
        rewrite(PbFiArea18);
        NodeArea7 := ioresult;
        if NodeArea7<>0 then begin
          if NodeArea7=3 then begin
            TermKeysUpdateTermKeys19('Outbound directory not found', 1);
          end else begin
            TermKeysUpdateTermKeys19(FormatDialogsError(NodeArea7), 1);
          end;
          FidoMailSetDirectory2;
          exit;
        end;
        Idx := 0;
        Num9 := 0;
        FidoArea9 := true;
        for Num8 := 1 to FileArea18 do begin
          if CnstArea96View[Num8].a then begin
            { Start the directory search. }
            FindFirst(UserArea63+CnstArea97View[Num8].a, 32, PbSeArea409);
            if DosStatus<>0 then begin
              Num10 := 1;
              repeat
                FindFirst(CnstArea45View[Num10].a+CnstArea97View[Num8].a, 32, PbSeArea409);
                inc(Num10);
              until (Num10>19) or (DosStatus=0);
            end;
            if DosStatus<>0 then begin
              if FidoArea9 then begin
                {$I+}writeln(PbFiArea18, CnstArea97View[Num8].a); {$I-}
                inc(Num9);
                if CnstArea52View[Arg19].a<=Num9 then begin
                  FidoArea9 := false;
                end;
              end;
              inc(Idx);
            end;
          end else begin
            dec(Idx);
          end;
        end;
        if Idx<=0 then begin
          Idx := 0;
        end;
        close(PbFiArea18);                                            { Release the file handle. }
        NodeArea7 := ioresult;
        NodeListUpdateNodeList4(0);
        inc(Num);
        UserArea95 := UserArea33;
        WriteAt(14, 5, NumberField(Num, 4));
        WriteAt(14, 6, NumberField(Idx, 4));
        HostArea55Value := 0;
        PbSeArea418Value := 0;
        FidoArea29Value := 0;
        FileArea47Value := 0;
        FidoArea12 := 1;
        if Idx>0 then begin
          FidoMailAllocBufferDevice(CnstArea12View[CnstArea51View[Arg19].a].a, CnstArea98View[Arg19].a, HostArea55,
  FidoArea12, 0, 0, 0, 'Autorequest at: '+
    CnstArea98View[Arg19].a, char(255));
        end;
        WinPickUpdateWinPick20;
        StartClock(8);                                                { Mark the start of the interval. }
        while (FidoArea18+1+1>ElapsedSecs(8)) and ((LastKey<>27) and (LastKey<>32)) do begin
          if GetScreSave then begin
            LastKey := ScreSaveGetScreSave;
          end;
          WriteColourAt(ord(ScreenCols)-6, ord(ScreenRows)-3, char(ProtArea13), NumberField(FidoArea18+1+1-ElapsedSecs(8),
  3));
          TaskEnvUpdateTaskEnv5;
        end;
        WriteColourAt(27, Arg19+1, UserArea32, ' ');
        inc(Arg19);
        while (Arg19<11) and (CnstArea98View2[Arg19].a=0) do begin
          inc(Arg19);
        end;
        if Arg19>10 then begin
          Arg19 := 1;
        end;
      until (Idx=0) or (LastKey=27);                                  { Check the keyboard input. }
      FidoMailSetDirectory2;
      if Idx<=0 then begin
        TermKeysUpdateTermKeys19('No more files to request', 1);
      end;
      assign(PbFiArea18, NodeArea10+'MANUMAIL.REQ');
      erase(PbFiArea18View);
      NodeArea7 := ioresult;
    end;


    procedure ShowFidoMailFiles;
    var
      Temp41: TByteArray4;

    begin
      UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
      { Check the keyboard input. }
      LastKey := PickItem(2, 10, Value16, ord(UserArea34), 28, 30, 0);
      if LastKey<>27 then begin
        ModemEdUpdateDial3(CnstArea51View[Value16].a);
        if LastKey<>65535 then begin
          WriteColourAt(36, Value16+1, UserArea33, LongStr(word(CnstArea51View[Value16].a)));
          if DrawWinPick3(41, Value16+1, ord(UserArea33), SetuArea20, 3, 100, CnstArea52View[Value16].a)<>27 then begin
            WriteColourAt(41, Value16+1, UserArea33, NumberField(word(CnstArea52View[Value16].a), 3));
            if GetTermEng3(45, Value16+1, 25, CnstArea98View[Value16].a)<>27 then begin
              if (CnstArea98View2[Value16].a<>0) and ((CnstArea98View2[Value16].a<5) and (CnstArea99View[Value16].a in
  [80, 112]))
    then begin
                { Extract the required part of the string. }
                CallArea4 := LeadingNumber(copy(CnstArea98View[Value16].a, 2, 255));
                CnstArea98View2[Value16].a := 0;
                if CallArea4<>0 then begin
                  if FidoArea8=0 then begin
                    PhoneUISetSize;
                  end;
                  if CallArea4<=PbFiArea3 then begin
                    CnstArea98View[Value16].a := PFields28(DialArea27View[CallArea4])^.f;
                  end;
                end;
                WriteAt(45, Value16+1, PadRight(CnstArea98View[Value16].a, 25));
              end else if (CnstArea98View2[Value16].a in [1..5]) or (length(TrimChars(CnstArea98View[Value16].a, [45,
    48..57]))<>0) then begin
                FileArea47Value := 0;
                if GetNodeList2(NodeArea14, PbSeArea418, ProtArea53, FidoArea29, 0, 'ÿ'+UpdateApmiApmo4(
  CnstArea98View[Value16].a)+' ',
    CnstArea19View[FidoArea22].a, Temp41, Value27, Temp5, Temp9) then begin
                  { Extract the required part of the string. }
                  CnstArea98View[Value16].a := copy(NodeArea14View, 1, 25);
                  WriteAt(45, Value16+1, PadRight(CnstArea98View[Value16].a, 25));
                end;
              end;
            end;
          end;
        end;
      end;
    end;


  begin
    { Save the screen for the dialogue. }
    OpenWindow(1, 2, ScreenCols, char(18), UserArea31, UserArea32, 3, 0, HostArea11, ' Auto request ');
    UserArea95 := UserArea31;
    WriteAt(0, 16, UserArea13+RepeatChar(ord(ProtArea), ord(ScreenCols)-1-1)+UserArea14);
    DrawWindows(21, 1, 25, 11, UserArea31, 1, 0);
    PutCellChar(23, 1, char(26));
    PutCellChar(23, 11, char(27));
    PutCellChar(21, 3, char(24));
    PutCellChar(21, 8, char(24));
    PutCellChar(25, 4, char(25));
    PutCellChar(25, 9, char(25));
    ProcessWindows(19, 1, 19, 15, ord(UserArea12));
    WriteAt(19, 0, UserArea8);
    WriteAt(19, 16, 'Á');
    WriteAt(0, 4, UserArea13+RepeatChar(ord(ProtArea), 18)+UserArea14);
    UserArea95 := UserArea32;
    WriteAt(2, 1, 'Make autorequest');
    WriteAt(2, 2, 'Select files');
    WriteAt(2, 3, 'Edit numbers');
    WriteAt(2, 5, 'Calls      :');
    WriteAt(2, 6, 'Files left :');
    WriteAt(28, 1, ' # Prefix MaxReq Phone/node/searchstring/Pxxx (P12)');
    WriteAt(2, 9, 'Space = Next');
    WriteAt(2, 10, 'Esc   = Abort');
    UserArea95 := UserArea33;
    for CallArea4 := 1 to 10 do begin
      WriteAt(28, CallArea4+1, NumberField(CallArea4, 2)+'      '+LongStr(word(CnstArea51View[CallArea4].a))+'    '+
  NumberField(
    word(CnstArea52View[CallArea4].a), 3)+' '+CnstArea98View[CallArea4].a);
    end;
    Num := 0;
    Idx := 0;
    ProtArea3 := 1;
    Value16 := 1;
    repeat
      SetHelpTopic('POINTSYS.HLP', '^hAuto request^n');               { Select help for this screen. }
      UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
      LastKey := PickItem(1, 3, ProtArea3, ord(UserArea34), 1, 18, 0);
      if LastKey<>27 then begin
        case ProtArea3 of
          1: begin
            if FileArea18<>0 then begin
              if SetuArea10=187 then begin
                Value27 := 1;
                LastKey := PickItem(2, 10, Value27, ord(UserArea34), 28, 30, 0);
                if LastKey<>27 then begin                             { Check the keyboard input. }
                  FidoMailFindFileDirectory(Value27);
                end;
              end else begin
                ShowDialogsConfiguration;
              end;
            end else begin
              TermKeysUpdateTermKeys19('Select files to request first', 1);
            end;
            WinPickUpdateWinPick20;
          end;
          2: begin
            RunFileTags5(true);
          end;
          3: begin
            ShowFidoMailFiles;
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    CloseWindow;
  end;


  procedure FidoMailReadBlockMessage;
  var
    Temp42: TByteArray128;
    Addr2: pointer;
    Temp43: TByteArray2;
    Temp44: TByteArray2;
    Num16: word;
    Num17: word;
    Temp45: TByteArray4;
    Num14: word;
    Num18: word;
    Num19: word;
    Num20: word;
    Num21: word;
    Value29: byte;
    Value30: byte;
    Num22: word;
    Temp46: TByteArray2;
    Num23: word;
    Num24: word;
    Temp47: TByteArray8;
    Value31: byte;
    Value32: byte;
    Num25: word;
    Num26: word;
    Num27: word;
    Num28: word;
    Num29: word;
    Num30: word;
    Num31: word;
    Num32: word;
    Num33: word;
    Num34: word;
    Num35: word;
    Num36: word;
    Temp48: TByteArray20;
    Temp49: TByteArray2;
    Num37: word;
    Num38: word;
    Num39: word;
    Num40: word;
    Num41: word;
    Num42: word;
    Temp50: string;
    Temp51: TStr5;
    Num43: word;
    Temp52: TByteArray6;
    Temp53: TByteArray60;
    Value33: byte;
    Value34: byte;
    Temp54: TByteArray4;
    Flag5: boolean;
    Value35: byte;
    Value36: byte;
    Temp55: TStr26;
    Temp56: TFields30 absolute Temp42;
    Temp57: TByteArray8 absolute Temp52;
    Temp58: TFields20 absolute Temp50;
    Value37: byte absolute Temp50;
    Temp59: TFields29 absolute Temp51;

  begin
    if memavail<32000 then begin                                      { Check available heap space. }
      TermKeysUpdateTermKeys19('Need more memory', 1);
    end else begin
      Value34 := 0;
      UserArea6 := 1;
      SetuArea12 := TermKeysGetTermKeys30(FidoArea25, 'Node or searchstring', 25, SetuArea);
      PbFiArea2 := FidoArea25;
      UserArea6 := 0;
      FidoArea29Value := 0;
      if (SetuArea12=27) or (PbFiArea2Ch=#0) then begin
        exit;
      end;
      Flag5 := GetNodeList2(NodeArea14, PbSeArea418, ProtArea53, FidoArea29, 0, PbFiArea2, CnstArea19View[FidoArea22].a,
  Temp54, Value35, Value36, Temp55);
      if Flag5 or ConfirmChoice('System not found, continue anyway', 0, 0) then begin
        ClearTermKeys(ProtArea53View, FidoArea31);
        if FidoArea29Value=0 then begin
          FidoArea29 := 'Sysop';
        end;
        SetuArea12 := TermKeysGetTermKeys30(FidoArea29, 'To: ('+NodeArea15View+', '+TermKeysGetTermKeys9(FidoArea31View)+
  ')', 70, SetuArea);
        FidoArea29 := copy(FidoArea29, 1, 35);                        { Extract the required part of the string. }
        if (SetuArea12=27) or (FidoArea29Value=0) then begin
          exit;
        end;
        PbFiArea2Ch := chr(0);
        if FidoArea13=0 then begin
          ImpoArea3 := 'Subject: (No pkt password)';
        end else begin
          ImpoArea3 := 'Subject: (Pkt password: '+FidoArea13View+')';
        end;
        SetuArea12 := TermKeysGetTermKeys30(PbFiArea2, ImpoArea3, 70, SetuArea);
        if (SetuArea12=27) or (PbFiArea2Ch=#0) then begin
          exit;
        end;
        assign(PbFiArea18, 'TERMINAT.MSG');                           { Associate the file with its DOS name. }
        rewrite(PbFiArea18);
        {$I+}writeln(PbFiArea18, 'Hi '+WordAt(FidoArea29, 1)); {$I-}
        {$I+}writeln(PbFiArea18, #13#10#13#10#13#10+CnstArea20View[FidoArea22]); {$I-}
        close(PbFiArea18);
        assign(Temp56, 'TERMINAT.MSG');
        reset(Temp56, 1);
        CallArea5 := filesize(Temp56);
        close(Temp56);
        NodeArea7 := ioresult;
        if not ReportDialogsEditor('TERMINAT.MSG') then begin
          exit;
        end;
        reset(Temp56, 1);                                             { Open an existing file. }
        Num16 := filesize(Temp56);
        NodeArea7 := ioresult;
        if Num16=CallArea5 then begin
          close(Temp56);
          NodeArea7 := ioresult;
        end else begin
          if (Num16>16384) and ConfirmChoice('WARNING message bigger than 16k, truncate ?', 1, 1) then begin
            Num16 := 16384;
          end;
          getmem(Addr2, Num16);                                       { Allocate the work area. }
          {$I+}blockread(Temp56, PByte(Addr2)^, Num16, Num17); {$I-}
          close(Temp56);
          NodeArea7 := ioresult;
          fillchar(Temp50, 256, 0);
          fillchar(Num36, 58, 0);
          GetTime(Num31, Num30, Num29, Temp44);
          GetDate(Num34, Num33, Num32, Temp43);
          assign(Temp56, NodeListExpandPath2(FidoArea31View)+'CUT');
          Temp57 := FidoArea31View;
          if FidoArea34<>0 then begin
            Num43 := 0;
            if ShowDialogs('Where do you want the message routed to        ', 'His/hers Boss : '+TermKeysGetTermKeys9(
  Temp57),
    'Directly to   : '+TermKeysGetTermKeys9(FidoArea31View), 1, 1)=1 then begin
              assign(Temp56, NodeListExpandPath2(Temp57)+'CUT');      { Associate the file with its DOS name. }
            end else begin
              Temp57 := FidoArea31View;
            end;
          end;
          FindFirst(NodeListExpandPath3(FidoArea31View)+'*.*', 32, PbSeArea409);
          if DosStatus=3 then begin
            FaxTablGetFaxTabl6(NodeListExpandPath3(FidoArea31View));
          end;
          reset(Temp56, 1);
          if ioresult<>0 then begin                                   { Check the file operation. }
            rewrite(Temp56, 1);
            if ioresult<>0 then begin
              TermKeysUpdateTermKeys19('Could not write message in outbound', 1);
              freemem(Addr2, Num16);
              exit;
            end;
            Num36 := CnstArea22View[FidoArea22].a;
            Num35 := FidoArea33;
            if ModeArea6<65535 then begin
              Num28 := ModeArea6Word;
            end;
            Num27 := 2;
            Num26 := CnstArea21View[FidoArea22].a;
            Num25 := FidoArea32;
            Value32 := 5;
            Value30 := 1;
            Value31 := LeadingNumber(copy(KeysArea5, 1, 1));          { Extract the required part of the string. }
            Num24 := CnstArea19View[FidoArea22].a;
            Num23 := FidoArea31;
            Value29 := LeadingNumber(copy(KeysArea5, 3, 2));
            Num22 := 256;
            Num21 := 1;
            Num20 := Num24;
            Num19 := Num23;
            Num18 := CnstArea55View[FidoArea22].a;
            Num14 := FidoArea34;
            if FidoArea13<>0 then begin
              move(FidoArea14, Temp47, FidoArea13);                   { Copy the data to the destination. }
            end;
            {$I+}blockwrite(Temp56, Num36, 58, Num17); {$I-}
          end else if FaxTablSetReset(NodeListExpandPath2(Temp57)+'CUT')>58 then begin
            {$I+}seek(Temp56, filesize(Temp56)-2); {$I-}
          end else begin
            {$I+}seek(Temp56, filesize(Temp56)); {$I-}
          end;
          Num42 := 2;
          Num41 := CnstArea22View[FidoArea22].a;
          Num40 := FidoArea33;
          Num39 := CnstArea21View[FidoArea22].a;
          Num38 := FidoArea32;
          Temp50 := ZeroPad(Num32, 2)+' '+MonthAbbrevView[Num33]+' '+LongStr(Num34 mod 100)+'  '+ZeroPad(Num31, 2)+':'+
    ZeroPad(Num30, 2)+':'+ZeroPad(Num29, 2)+#0;
          move(Temp58.f, Temp48, 20);                                 { Copy the data to the destination. }
          Num37 := 4;
          {$I+}blockwrite(Temp56, Num42, 34, Num17); {$I-}
          Temp50 := FidoArea29+#0;
          {$I+}blockwrite(Temp56, Temp58.f, Value37, Num17); {$I-}
          Temp50 := CnstArea20View[FidoArea22]+#0;
          {$I+}blockwrite(Temp56, Temp58.f, Value37, Num17); {$I-}
          Temp50 := PbFiArea2+#0;
          {$I+}blockwrite(Temp56, Temp58.f, Value37, Num17); {$I-}
          CallArea4 := FidoArea34;
          FidoArea34 := 0;
          PbFiArea2 := TermKeysGetTermKeys9(FidoArea31View);
          FidoArea31View := CnstArea19View4[FidoArea22].a;
          FidoArea34 := 0;
          PbFiArea2 := PbFiArea2+' '+TermKeysGetTermKeys9(FidoArea31View);
          Temp50 := #1'INTL '+PbFiArea2+#13;
          FidoArea34 := CallArea4;
          {$I+}blockwrite(Temp56, Temp58.f, Value37, Num17); {$I-}
          MenuArea2 := 1;
          CallArea5 := -1;
          PbFiArea2 := TermKeysGetTermKeys9(CnstArea19View4[FidoArea22].a)+MenuFmtGetMenuFmt6+MenuFmtReadTime3;
          MenuArea2 := 0;
          for CallArea4 := 1 to ord(PbFiArea2Ch) do begin
            CallArea5 := UpdateCrc32(ord(PbFiArea2View[CallArea4]), CallArea5);
          end;
          PbFiArea2 := #1'MSGID: '+TermKeysGetTermKeys9(CnstArea19View4[FidoArea22].a)+' '+UpdateApmiApmo3(
  VideHelpGetVideHelp(CallArea5))+#13;
          {$I+}blockwrite(Temp56, UserArea16, ord(PbFiArea2Ch), Num17); {$I-}
          if CnstArea55View[FidoArea22].a<>0 then begin
            Temp50 := #1'FMPT '+LongStr(CnstArea55View[FidoArea22].a)+#13;
            {$I+}blockwrite(Temp56, Temp58.f, Value37, Num17); {$I-}
          end;
          if FidoArea34<>0 then begin
            Temp50 := #1'TOPT '+LongStr(FidoArea34)+#13;
            {$I+}blockwrite(Temp56, Temp58.f, Value37, Num17); {$I-}
          end;
          Temp51 := copy(KeysArea5, 1, 4);                            { Extract the required part of the string. }
          if copy(Temp51, 3, 2)='00' then begin
            delete(Temp51, 2, 3);
          end else if Temp59.f=48 then begin
            delete(Temp51, 4, 1);
          end;
          Temp50 := #1'PID TER '+Temp51;
          if SetuArea10=187 then begin
            Temp50 := Temp50+' +'+TrimRight(GetKeyTables(1, 1))+#13#10;
          end else begin
            Temp50 := Temp50+' -'+GetStrUtil13(KeysArea39, ptr(0, 666))+#13;
          end;
          {$I+}blockwrite(Temp56, Temp58.f, Value37, Num17); {$I-}
          {$I+}blockwrite(Temp56, PByte(Addr2)^, Num16, Num17); {$I-}
          Temp50 := #13#10+GetStrUtil14('½oš”'#22#6'(ÿÔ%N‰€', 25690, -1161950294)+' '+KeysArea5+#0;
          {$I+}blockwrite(Temp56, Temp58.f, Value37, Num17); {$I-}
          Temp50 := #0#0;
          {$I+}blockwrite(Temp56, Temp58.f, Value37, Num17); {$I-}
          {$I+}close(Temp56); {$I-}
          freemem(Addr2, Num16);                                      { Return the work area to the heap. }
          NodeListUpdateNodeList4(1);
          if Flag5 and ((NodeArea14<>0) and ((FidoArea12=0) and ConfirmChoice('Call system now ?', 0, 1))) then begin
            FidoMailAllocBufferDevice(CnstArea12View[Value35].a+Temp55, NodeArea14View, PbSeArea418, 0, 1, 0, 0,
  'Calling '+NodeArea15View, char(
    Value36));
          end;
        end;
      end;
    end;
  end;


  procedure FidoMailUpdateFidoMail17;
  var
    Temp4: TByteArray1;
    Temp60: TStr80;
    Value38: byte absolute Temp60;

  begin
    { Display the text with its screen attribute. }
    WriteColourAt(22, 0, HostArea11, PadRight(' '+UserArea64, ord(ScreenCols)-24));
    Temp60 := TermKeysGetTermKeys9(CnstArea19View4[FidoArea22].a);
    WriteAt(ord(ScreenCols)-Value38-3, 0, Temp60);
  end;


  procedure DrawFidoMailDial(Arg28: byte);
  var
    Temp5: TByteArray8;
    Value39: byte;
    Value8: byte;
    Value40: byte;
    Value9: byte;
    Value41: byte;
    Temp6: TByteArray1;
    Num2: word;
    Value10: byte;
    Temp61: TItems7 absolute Value39;

  begin
    Value41 := 0;
    for CallArea4 := 1 to 8 do begin
      if PbSeArea375View[CallArea4].a<>0 then begin
        Temp61[CallArea4] := HostArea42View[CallArea4].a;
      end else begin
        Temp61[CallArea4] := false;
      end;
    end;
    Value10 := 8;
    while not Temp61[Value10] and (Value10>1) do begin
      dec(Value10);
    end;
    Value39 := 0;
    Value8 := FidoArea24;
    FidoArea24 := 1;
    Value40 := 0;
    repeat
      if (Value39>0) and ((Value9<>0) and ((Value40+1<Value8) or (Value8=0))) then begin
        if Value39=Value10 then begin
          Num2 := DialArea47;
        end else begin
          Num2 := FidoArea18;
        end;
        TermKeysUpdateTermKeys18('Dial next system in    ');
        StartClock(8);                                                { Mark the start of the interval. }
        while (Num2>ElapsedSecs(8)) and not GetScreSave do begin
          WriteAt(23, 2, NumberField(Num2-ElapsedSecs(8), 3));
        end;
        if GetScreSave then begin
          LastKey := ScreSaveGetScreSave;
        end;
        CloseWindow;
      end;
      inc(Value39);
      while (Value39<9) and (not HostArea42View[Value39].a or (PbSeArea375View[Value39].a=0)) do begin
        inc(Value39);
      end;
      if Value39=9 then begin
        Value39 := 1;
        while (Value39<9) and (not HostArea42View[Value39].a or (PbSeArea375View[Value39].a=0)) do begin
          inc(Value39);
        end;
        inc(Value40);
      end;
      { Check the keyboard input. }
      if (Value39<9) and (((Value40<Value8) or (Value8=0)) and ((LastKey<>27) and Temp61[Value39])) then begin
        FileArea47Value := 0;
        Arg6 := Value39;
        if FidoArea8<>0 then begin
          PFields28(DialArea27)^.f := PbSeArea375View3[Value39];
          PFields33(DialArea27)^.f := HostArea39View[Value39].a;
        end;
        if FidoMailAllocBufferDevice(CnstArea12View[HostArea39View[Value39].a].a, PbSeArea375View3[Value39],
  CnstArea85View[Value39], 0, 1, 1, 0, 'Calling '+
    CnstArea49View[Value39], CnstArea84View[Value39].a) then begin
          Temp61[Value39] := false;
          Value41 := 1;
        end;
        WinPickUpdateWinPick20;
      end;
      Value9 := 0;
      for CallArea4 := 1 to 8 do begin
        if Temp61[CallArea4] then begin
          Value9 := 1;
        end;
      end;
    { Check the keyboard input. }
    until (Value9=0) or ((LastKey=27) or ((Value40>=Value8) and (Value8<>0) or (Arg28=1) and (Value41<>0)));
    FidoArea24 := Value8;
  end;


  procedure ShowFidoMailDial;

  begin
    FidoArea9 := false;
    for CallArea4 := 2 to 8 do begin
      if PbSeArea375View[CallArea4].a<>0 then begin
        FidoArea9 := true;
      end;
    end;
    if not FidoArea9 then begin
      if PbSeArea379=0 then begin
        TermKeysUpdateTermKeys19('No primary Boss defined', 1);
        exit;
      end;
      Arg6 := 1;
      if FidoArea8<>0 then begin
        PFields28(DialArea27)^.f := PbSeArea379View;
        PFields33(DialArea27)^.f := FidoArea21;
      end;
      FileArea47Value := 0;
      FidoMailAllocBufferDevice(CnstArea12View[HostArea39View[Arg6].a].a, PbSeArea375View3[Arg6], CnstArea85View[Arg6], 0,
  1, 1, PbSeArea377View[Arg6].a,
    'Calling '+CnstArea49View[Arg6], CnstArea84View[Arg6].a);
    end else begin
      UpdateWindows;
      { Save the screen for the dialogue. }
      OpenWindow(10, 2, char(63), char(13), UserArea31, UserArea32, 3, 1, HostArea11, ' Call Boss ');
      UserArea95 := UserArea32;
      WriteAt(2, 1, 'Auto Dial Connect    One Boss with several numbers ');
      WriteAt(2, 2, 'Auto Dial All        Connect to different Boss''s');
      for CallArea4 := 1 to 8 do begin
        if PbSeArea375View[CallArea4].a<>0 then begin
          WriteColourAt(2, CallArea4+1+1, UserArea33, PadRight(CnstArea49View[CallArea4], 21)+
  PbSeArea375View3[CallArea4]);
          if HostArea42View[CallArea4].a then begin
            WriteColourAt(1, CallArea4+1+1, ModeArea39, FileArea22);
          end;
        end;
      end;
      UserArea95 := UserArea31;
      ProcessWindows(21, 1, 21, 10, ord(UserArea12));
      WriteAt(21, 0, UserArea8);
      WriteAt(21, 11, UserArea9);
      { Display the text with its screen attribute. }
      WriteColourAt(2, 11, HostArea11, ' '+FileArea22+' = Auto Dial ');
      WriteColourAt(25, 11, HostArea11, ' SPACE to toggle autodial ');
      repeat
        SetHelpTopic('POINTSYS.HLP', '^hCall Boss^n');
        UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
        SetuArea9 := 0;
        SetuArea12 := 0;
        for CallArea4 := 1 to 8 do begin
          if HostArea42View[CallArea4].a and (PbSeArea375View[CallArea4].a<>0) then begin
            inc(SetuArea12);
          end;
        end;
        if SetuArea12=0 then begin
          ModeArea12 := 0;
          ModeArea13 := 0;
        end;
        for CallArea4 := 1 to 8 do begin
          if PbSeArea375View[CallArea4].a=0 then begin
            CnstArea2View[CallArea4+1+1] := false;
          end;
        end;
        ModeArea := 1;
        ModeArea36 := 32;
        { Check the keyboard input. }
        LastKey := PickItem(1, 10, FidoArea27, ord(UserArea34), 1, 20, 0);
        if (LastKey=32) and (FidoArea27>2) then begin
          HostArea42View[FidoArea27-1-1].a := not HostArea42View[FidoArea27-1-1].a;
          if HostArea42View[FidoArea27-1-1].a then begin
            WriteColourAt(1, FidoArea27, ModeArea39, FileArea22);
          end else begin
            WriteColourAt(1, FidoArea27, UserArea32, ' ');
          end;
        end;
      until (LastKey=27) or (LastKey=13);
      CloseWindow;
      UpdateWindows2;
      if LastKey<>27 then begin                                       { Check the keyboard input. }
        Arg6 := FidoArea27-1-1;
        if Arg6<=0 then begin
          DrawFidoMailDial(FidoArea27);
        end else begin
          if FidoArea8<>0 then begin
            PFields28(DialArea27)^.f := PbSeArea375View3[Arg6];
            PFields33(DialArea27)^.f := HostArea39View[Arg6].a;
          end;
          FileArea47Value := 0;
          FidoMailAllocBufferDevice(CnstArea12View[HostArea39View[Arg6].a].a, PbSeArea375View3[Arg6],
  CnstArea85View[Arg6], 0, 1, 1, 0, 'Calling '+
    CnstArea49View[Arg6], CnstArea84View[Arg6].a);
        end;
      end;
    end;
  end;


  procedure FidoMailUpdateMail;

  begin
    if not TermKeysGetTermKeys22(1) then begin
      exit;
    end;
    { Save the screen for the dialogue. }
    OpenWindow(1, 1, ScreenCols, ScreenRows, char(0), char(0), 0, 0, char(0), '');
    WriteColourAt(1, ord(ScreenRows)-1, ProtArea14, RepeatChar(196, ord(ScreenCols)));
    UpdateUserCfg4;
    CloseWindow;
  end;


begin
  Value7 := 0;
  if TermKeysGetTermKeys22(3) then begin
    TermKeysUpdateTermKeys22;
    NodeListUpdateNodeList3(0);
    if FidoArea8=0 then begin
      PhoneUISetSize;
    end;
    if (PbSeArea373<>0) and (FidoArea8=0) then begin
      TermKeysUpdateTermKeys19('The cost-manager requires a phonebook that can be loaded', 1);
    end else if maxavail<30250 then begin
      TermKeysUpdateTermKeys19('Need more memory for point system', 1);
    end else begin
      getmem(NodeArea8, 5250);                                        { Allocate the work area. }
      Flag := EngArea29;
      Flag2 := EngArea28;
      Flag3 := EngArea27;
      Value6 := FidoArea11;
      FidoArea11 := SetuArea38;
      TermEngGetTermEng11(DialArea20, DialArea21);
      OpenWindow(1, 1, ScreenCols, char(1), char(7), char(7), 0, 0, char(0), '');
      OpenWindow(1, 2, ScreenCols, char(ord(ScreenRows)-1), UserArea31, UserArea32, 3, 0, HostArea11, '');
      UserArea95 := UserArea31;
      WriteAt(0, 16, UserArea13+RepeatChar(ord(ProtArea), ord(ScreenCols)-1-1)+UserArea14);
      ProcessWindows(20, 1, 20, 15, ord(UserArea12));
      WriteAt(20, 0, UserArea8);
      WriteAt(20, 16, 'Á');
      WriteAt(21, 0, ModeArea3);
      WriteAt(ord(ScreenCols)-1-1, 0, ModeArea2);
      WriteAt(1, ord(ScreenRows)-3, PadRight(ModeArea3+' V Log Passw F1-F12  Alt-F', ord(ScreenCols)-1-1));
      WriteAt(ord(ScreenCols)-50, ord(ScreenRows)-3, ' Space abort/redial  (A)dd time, Timeout in     '+ModeArea2);
      WriteAt(0, 14, UserArea13+RepeatChar(ord(ProtArea), 19)+UserArea14);
      FidoMailUpdateFidoMail17;
      ColourRect(2, ord(ScreenRows)-3, ord(ScreenCols)-3, ord(ScreenRows)-3, ord(EngArea48));
      PutCellAttr(3, ord(ScreenRows)-3, char(ProtArea13));
      PutCellAttr(13, ord(ScreenRows)-3, char(ProtArea13));
      ColourRect(15, ord(ScreenRows)-3, 21, ord(ScreenRows)-3, ProtArea13);
      ColourRect(23, ord(ScreenRows)-3, 27, ord(ScreenRows)-3, ProtArea13);
      ColourRect(ord(ScreenCols)-49, ord(ScreenRows)-3, ord(ScreenCols)-45, ord(ScreenRows)-3, ProtArea13);
      PutCellAttr(ord(ScreenCols)-28, ord(ScreenRows)-3, char(ProtArea13));
      { Display the text with its screen attribute. }
      WriteColourAt(21, 1, ProtArea11, PadRight('   Node                     Files        Size     Flags ', ord(
  ScreenCols)-22));
      UserArea95 := UserArea32;
      TermKeysUpdateTermKeys16(2, 1, 'C', 'Call Boss');
      TermKeysUpdateTermKeys16(2, 2, 'M', 'Call system');
      TermKeysUpdateTermKeys16(2, 3, 'S', 'Send files');
      TermKeysUpdateTermKeys16(2, 4, 'R', 'File requests');
      TermKeysUpdateTermKeys16(2, 5, 'K', 'Kill mail');
      TermKeysUpdateTermKeys16(2, 6, 'T', 'Auto request');
      TermKeysUpdateTermKeys16(2, 7, 'Z', 'Zoom mail');
      TermKeysUpdateTermKeys16(2, 8, 'E', 'Main address');
      TermKeysUpdateTermKeys16(2, 9, 'N', 'Send message');
      TermKeysUpdateTermKeys16(2, 10, 'H', 'Change mail');
      TermKeysUpdateTermKeys16(2, 11, 'L', 'Mail editor');
      TermKeysUpdateTermKeys16(2, 12, 'I', 'Import');
      TermKeysUpdateTermKeys16(2, 13, 'X', 'Export');
      TermKeysUpdateTermKeys16(2, 15, 'O', 'Configuration');
      DrawNodeList(0);
      NodeListUpdateNodeList4(1);
      if Arg3<>0 then begin
        WaitTicks(100);
        FlushInBuffer(longint(EngArea8));
        TermEngClearBuffer;
        FileArea47Value := 0;
        if ArgView=0 then begin
          if Arg6=0 then begin
            if UserArea59 then begin
              DrawFidoMailDial(2);
            end else begin
              DrawFidoMailDial(1);
            end;
          end else begin
            FidoMailAllocBufferDevice(CnstArea12View[HostArea39View[Arg6].a].a, PbSeArea375View3[Arg6],
  CnstArea85View[Arg6], 0, 1, 1, 0, 'Calling '+
    CnstArea49View[Arg6], CnstArea84View[Arg6].a);
          end;
        end else if GetNodeList2(NodeArea14, PbSeArea418, ProtArea53, FidoArea29, 0, Arg5, CnstArea19View[FidoArea22].a,
  Total2, Value4, Value5, Value7)
    then begin
          FidoMailAllocBufferDevice(CnstArea12View[Value4].a+Temp2, NodeArea14View, PbSeArea418, 0, 0, 0, Total2,
  'Calling '+NodeArea15View, char(
    Value5));
        end;
      end else begin
        repeat
          EngArea29 := true;
          EngArea28 := false;
          EngArea27 := false;
          PbFiArea2 := 'CMSRKTZENHLIX'#0'O';
          move(UserArea16, UserArea18, ord(PbFiArea2Ch));             { Copy the data to the destination. }
          SetHelpTopic('POINTSYS.HLP', '^hAlt-F7^n');
          UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
          SetuArea14 := longint(@GetTermEng2);
          TermEngGetTermEng11(DialArea20, DialArea21);
          ModeArea := 1;
          ModeArea36Count := 19726675;
          SetuArea17 := 19136598;
          SetuArea18 := 25559429;
          ModeArea38 := 5701921;
          for CallArea4 := 0 to 9 do begin
            CnstArea4View[CallArea4+10] := CallArea4+315;
          end;
          for CallArea4 := 0 to 9 do begin
            CnstArea4View[CallArea4+20] := CallArea4+350;
          end;
          FidoArea15 := 25821577;
          FidoArea16 := 280;
          SetuArea9 := 0;
          ModeArea20 := 0;
          { Check the keyboard input. }
          LastKey := PickItem(1, 15, FidoArea26, ord(UserArea34), 1, 19, 0);
          SetuArea14 := longint(@GetWinPick);
          UserArea95 := UserArea33;
          if LastKey<>27 then begin
            if LastKey=301 then begin
              ConfirmTermEng;
            end else if LastKey<>13 then begin
              case GetWinPick10(LastKey) of
                87: begin
                  if TermKeysFindTermKeys(FidoArea23) then begin
                    PbFiArea2 := SetuArea96+FidoArea23;
                  end else begin
                    PbFiArea2 := StarArea15+FidoArea23;
                  end;
                  ReportDialogsEditor(PbFiArea2);
                end;
                280: begin
                  FidoMailUpdateMail;
                end;
                289: begin
                  ChangeFileMgr(1);
                end;
                339: begin
                  NodeListSetFile;
                end;
                86: begin
                  ReportDialogsList(DialArea48, 1);
                  LastKey := 0;                                       { Check the keyboard input. }
                end;
                292: begin
                  TermKeysUpdateDirectory(SetuArea94, SwapMode);
                end;
                350..359, 393..394, 315..324, 389..390: begin
                  if LastKey<=324 then begin
                    inc(LastKey, 35);
                  end else if LastKey>=393 then begin
                    dec(LastKey, 33);
                  end else if LastKey>=389 then begin
                    dec(LastKey, 29);
                  end;
                  if CnstArea58View[LastKey-349].a<>0 then begin      { Check the keyboard input. }
                    if UpdateApmiApmo4(CnstArea58View3[LastKey-349])='@HELP' then begin
                      SetuArea5 := 0;
                      for CallArea4 := 2 to 18 do begin
                        SetuArea5View := SetuArea5View+ReadCellChar(ord(CallArea4Ch), FidoArea26);
                      end;
                      SetuArea5View := UpdateApmiApmo4(TrimRight(SetuArea5View))+'^';
                      SetupIntlUpdateSetupIntl15;
                    end else begin
                      FileArea46Value := 0;
                      FileArea47Value := 0;
                      NodeArea15 := 0;
                      NodeArea17 := 0;
                      FileArea11 := 0;
                      { Check the keyboard input. }
                      if RunExternalProgram('', CnstArea58View3[LastKey-349], 0, 0, 1) then begin
                      end;
                    end;
                  end;
                end;
              end;
              NodeListUpdateNodeList4(1);
              LastKey := 0;
            end else begin
              case FidoArea26 of
                1: begin
                  if StarArea11=1 then begin
                    ShowDialogsConfiguration;
                  end else begin
                    ShowFidoMailDial;
                  end;
                end;
                2: begin
                  if StarArea11=1 then begin
                    ShowDialogsConfiguration;
                  end else begin
                    FidoMailUpdateNumber;
                  end;
                end;
                3: begin
                  FidoMailFindFileFiles;
                end;
                4: begin
                  FidoMailFindFileAddress;
                end;
                5: begin
                  NodeListSetFile;
                  NodeListUpdateNodeList4(1);
                end;
                6: begin
                  FidoMailUpdateFidoMail16;
                  NodeListUpdateNodeList4(1);
                end;
                7: begin
                  NodeListUpdateNodeList5;
                end;
                8: begin
                  ModemEdUpdateAddress(FidoArea22, 1);
                  FidoMailUpdateFidoMail17;
                  NodeListUpdateNodeList4(1);
                end;
                9: begin
                  FidoMailReadBlockMessage;
                end;
                10: begin
                  NodeListUpdateNodeList6;
                end;
                11: begin
                  FidoMailUpdateFidoMail12;
                  NodeListUpdateNodeList4(1);
                end;
                12: begin
                  if StarArea11=1 then begin
                    ShowDialogsConfiguration;
                  end else begin
                    RunExternalProgram('', UserArea67, 0, 0, 1);
                    WinPickUpdateWinPick20;
                    NodeListUpdateNodeList4(1);
                  end;
                end;
                13: begin
                  if StarArea11=1 then begin
                    ShowDialogsConfiguration;
                  end else begin
                    RunExternalProgram('', UserArea68, 0, 0, 1);
                    WinPickUpdateWinPick20;
                    NodeListUpdateNodeList4(1);
                  end;
                end;
                15: begin
                  FidoMailUpdateMail;
                  FidoMailUpdateFidoMail17;
                  NodeListUpdateNodeList4(1);
                end;
              end;
              LastKey := 0;                                           { Check the keyboard input. }
            end;
          end;
        until (LastKey=27) or ((LastKey=65535) or (LastKey=301));
      end;
      CloseWindow;
      CloseWindow;
      TermEngClearBuffer;
      FlushInBuffer(longint(EngArea8));
      freemem(NodeArea8, 5250);
      EngArea29 := Flag;
      EngArea28 := Flag2;
      EngArea27 := Flag3;
      FidoArea11 := Value6;
    end;
  end;
end;

end.
