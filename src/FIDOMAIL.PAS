{ FTS file requests / mailer sessions. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FidoMail;
interface
uses Imports;
procedure FidoMailUpdateFidoMail12;
procedure FidoMailUpdateFidoMail13(Arg6: byte);
procedure FidoMailUpdateFidoMail14(var Arg7; Arg3: byte; Arg4: byte; Arg6: TStr24);
function FidoMailGetFidoMail(Arg3: word; Arg4: word; Arg5: word; Arg6: word): byte;
procedure FidoMailUpdateFidoMail18(Arg3: byte; Arg5: string; Arg6: integer);
procedure FidoMailSetFile(var Arg6);
procedure FidoMailClearError(var Arg6);
implementation

{ Call RunExternalProgram and WinPickUpdateWinPick20. }
procedure FidoMailUpdateFidoMail12;

begin
  RunExternalProgram('', HostArea54, 0, 0, 1);
  WinPickUpdateWinPick20;
end;


{ Call StartClock and WaitTicks. }
procedure FidoMailUpdateFidoMail13(Arg6: byte);
var
  Temp: TByteArray24;  { temp }
  Num: word;
  Temp2: TFields absolute Temp;
  Temp3: TFields2 absolute Temp;

begin
  StartClock(6);                                                      { Mark the start of the interval. }
  StartClock(8);
  Temp2.f := '     ';
  while (ElapsedSecs(8)<75) and ((ElapsedSecs(6)<5) and (GetApCom3(longint(EngArea8)) and ((Temp2.f<>'**'#24'B0') and ((
    Temp2.f<>'   '#13#10) and (Num<>27))))) do begin
    if TermEngGetTermEng9(Temp3.f) then begin
      StartClock(6);
      Temp2.f := copy(Temp2.f, 2, 4)+Temp3.f;
    end;
  end;
  WaitTicks(50);
  if GetApCom3(longint(EngArea8)) then begin
    if (Arg6=10) and (EngArea24=#1) then begin
      ChangeBufferSizes(EngArea8, 0, 16484);
    end;
    ExtProtoUpdateExtProto10(longint(EngArea8), 1, Arg6, 1, '');
    if (Arg6=10) and (EngArea24=#1) then begin
      ChangeBufferSizes(EngArea8, 0, FidoArea22+100);
    end;
  end;
end;


{ Write a block to ImpoArea12. }
procedure FidoMailUpdateFidoMail14(var Arg7; Arg3: byte; Arg4: byte; Arg6: TStr24);
var
  Value: byte;
  Temp4: TByteArray7;  { temp4 }
  Num2: word;
  Num3: word;
  Num4: word;
  Num5: word;
  Value2: byte;
  Temp5: byte;  { temp5 }
  Num6: word;
  Temp6: TByteArray2;  { temp6 }
  Num7: word;
  Num8: word;
  Temp7: TByteArray8;  { temp7 }
  Value3: byte;
  Addr: byte;  { addr }
  Temp8: TByteArray2;  { temp8 }
  Num9: word;
  Num10: word;
  Temp9: TByteArray16;  { temp9 }
  Num11: word;
  Temp10: TByteArray1;  { temp10 }
  Temp11: TStr12;  { temp11 }
  Temp12: TByteArray14;  { temp12 }
  Total: longint;  { total }
  Temp13: TByteArray26;  { temp13 }
  Temp14: TByteArray256;  { temp14 }
  Temp15: TStr79;  { temp15 }
  Temp16: text absolute Temp14;

  { Call FindFirst and SetNextFileFunc and compute the return value. }
  function GetFidoMail(Arg19: TStr79): boolean;
  var
    Temp17: TByteArray14;  { temp17 }
    Addr2: pointer;  { addr2 }
    Temp18: TByteArray26;  { argument to FindFirst }

  begin
    GetFidoMail := false;
    FindFirst(Arg19, 32, Temp18);                                     { Start the directory search. }
    if (DosStatus<>0) or (Addr2=nil) then begin
      exit;
    end;
    SetNextFileFunc(ExtPArea, @ApAbsPclFindFile);
    SetFileMask(ExtPArea, Arg19);
    ApZmodemUpdateApZmodem31(ExtPArea);
    if PortResult=0 then begin
      GetFidoMail := true;
      Value := 1;
    end;
  end;


  { Write a block to ImpoArea12. }
  function FidoMailSetClose3: longint;
  var
    Idx: TByteArray2;
    Temp19: TByteArray2;  { argument to GetTime }
    Value4: TByteArray2;
    Value5: TByteArray2;
    Temp20: TByteArray2;  { argument to GetDate }
    Num12: TByteArray2;
    Temp21: TByteArray2;  { argument to GetTime }
    Total2: longint;  { argument to PackTime }

  begin
    GetDate(Num12, Temp20, Value5, Value4);                           { Read the system date. }
    GetTime(Value4, Temp19, Idx, Temp21);
    PackTime(Num12, Total2);
    FidoMailSetClose3 := Total2;
  end;


begin
  Value := 0;
  StartClock(8);
  PbFiArea2 := '      ';
  LastKey := 0;                                                       { Check the keyboard input. }
  if (FidoArea7<>0) or (Arg4<>0) then begin
    PbFiArea2 := '**'#24'B01';
  end else begin
    while (ElapsedSecs(8)<=30) and (GetApCom3(longint(EngArea8)) and ((PbFiArea2<>'**'#24'B01') and (LastKey<>27))) do
  begin
      if TermEngGetTermEng9(InfoArea4) then begin
        PbFiArea2 := copy(PbFiArea2, 2, 5)+InfoArea4;
      end;
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;
      end;
    end;
  end;
  FidoArea26 := FidoMailSetClose3;
  if PbFiArea2='**'#24'B01' then begin
    FidoArea18 := false;
    if Arg4<>0 then begin
      FindFirst(StarArea19+'REQUEST.OUT', 32, Temp13);                { Start the directory search. }
      if (DosStatus=0) and (Total>0) then begin
        FidoArea18 := true;
      end;
    end;
    for CallArea4 := 1 to NodeArea10 do begin
      if Arg3<>0 then begin
        FidoArea46 := NodeArea12;
        if PFields4(NodeArea9)^.f[CallArea4].a<>0 then begin
          FidoArea18 := true;
        end;
      end;
      if not FidoArea18 then begin
        UserArea12 := 1;
        while (UserArea12<=100) and ((PFields6(FidoArea5)^.f[UserArea12].a<>0) and not FidoArea18) do begin
          FidoArea46View := PItems3(NodeArea9)^[CallArea4].a;
          if TermKeysGetTermKeys12(PFields8(FidoArea5)^.f[UserArea12], FidoArea46View) then begin
            FidoArea18 := true;
            CallArea4 := NodeArea10;
          end else if (Arg4=0) and ((FidoArea49<>0) and (PFields9(NodeArea9)^.f[CallArea4].a<>2)) then begin
            FidoArea49 := 0;
            if TermKeysGetTermKeys12(PFields8(FidoArea5)^.f[UserArea12], FidoArea46View) then begin
              FidoArea18 := true;
              CallArea4 := NodeArea10;
            end;
          end;
          inc(UserArea12);
        end;
      end;
    end;
    if FidoArea18 or ((FidoArea6<>0) or (FidoArea7<>0)) then begin
      ExtPArea23 := 0;
      if (byte(Arg7)=10) and (EngArea24=#1) then begin
        ChangeBufferSizes(EngArea8, 0, 16484);
        if PortResult=10008 then begin
          TermKeysUpdateTermKeys19('Low on memory, aborting', 1);
        end;
      end;
      ExtProtoUpdateExtProto10(longint(EngArea8), 0, byte(Arg7), 1, '');
      ZmodArea9 := PbSeArea83;
      ExtPArea4 := 0;
      ExtProtoUpdateExtProto6(ExtPArea, 1, 0);
      ExtPArea4 := 1;
      if Arg4<>0 then begin
        assign(Temp16, StarArea19+'REQUEST.OUT');                     { Associate the file with its DOS name. }
        reset(Temp16);
        if ioresult=0 then begin
          {$I+}while not eof(Temp16) do begin{$I-}
            {$I+}readln(Temp16, Temp15); {$I-}
            if GetFidoMail(Temp15) then begin
            end;
          end;
          {$I+}close(Temp16); {$I-}
        end;
      end;
      for PbFiArea := 1 to NodeArea10 do begin
        FidoArea18 := false;
        if Arg3<>0 then begin
          if PFields4(NodeArea9)^.f[PbFiArea].a<>0 then begin
            FidoArea18 := true;
          end;
          FidoArea46 := NodeArea12;
        end;
        if not FidoArea18 then begin
          UserArea12 := 1;
          while (UserArea12<=100) and ((PFields6(FidoArea5)^.f[UserArea12].a<>0) and not FidoArea18) do begin
            FidoArea46View := PItems3(NodeArea9)^[PbFiArea].a;
            if TermKeysGetTermKeys12(PFields8(FidoArea5)^.f[UserArea12], FidoArea46View) then begin
              if Arg4<>0 then begin
                FidoArea18 := EmsiLinkSetReset(PFields8(FidoArea5)^.f[UserArea12], Arg6);
                if not FidoArea18 then begin
                  RunTermEng3('Password error on AKA: '+PFields8(FidoArea5)^.f[UserArea12]);
                  PFields6(FidoArea5)^.f[UserArea12].a := 0;
                end;
              end else begin
                FidoArea18 := true;
              end;
            end else if (Arg4=0) and ((FidoArea49<>0) and (PFields9(NodeArea9)^.f[PbFiArea].a<>2)) then begin
              FidoArea49 := 0;
              if TermKeysGetTermKeys12(PFields8(FidoArea5)^.f[UserArea12], FidoArea46View) then begin
                FidoArea18 := true;
              end;
            end;
            inc(UserArea12);
          end;
        end;
        if FidoArea18 then begin
          case PFields9(NodeArea9)^.f[PbFiArea].a of
            0: begin
              if (PFields10(NodeArea9)^.f[PbFiArea].a<>NodeArea3) or ((HostArea<>0) or (Arg4<>0)) then begin
                PortResult := 5000;
                ExtProtoUpdateFile(14, 13, 45);
                { Start the directory search. }
                FindFirst(NodeListExpandPath2(PItems3(NodeArea9)^[PbFiArea].a)+PFields12(NodeArea9)^.f[PbFiArea].a, 32,
  PbSeArea408);
                inc(FidoArea26, 1);
                PbFiArea2 := GetSmalHel2(FidoArea26)+'.PKT';
                assign(ImpoArea12, NodeListExpandPath2(PItems3(NodeArea9)^[PbFiArea].a)+PFields12(
  NodeArea9)^.f[PbFiArea].a);
                rename(ImpoArea12, NodeListExpandPath(PItems6(NodeArea9)^[PbFiArea].a)+PbFiArea2);
                NodeArea8 := ioresult;
                if NodeArea8=0 then begin
                  if GetFidoMail(NodeListExpandPath(PItems6(NodeArea9)^[PbFiArea].a)+PbFiArea2) then begin
                    assign(ImpoArea12, NodeListExpandPath(PItems6(NodeArea9)^[PbFiArea].a)+PbFiArea2);
                    erase(ImpoArea12);
                    NodeArea8 := ioresult;                            { Check the file operation. }
                  end else begin
                    rename(ImpoArea12, NodeListExpandPath2(PItems3(NodeArea9)^[PbFiArea].a)+PFields12(
  NodeArea9)^.f[PbFiArea].a);
                    NodeArea8 := ioresult;
                  end;
                end;
              end;
            end;
            2: begin
              if not FidoArea10 then begin
                PortResult := 5002;
                ExtProtoUpdateFile(14, 13, 45);
                if Arg3<>0 then begin
                  ClearTermKeys(PFields14(FidoArea5)^.f, FidoArea46);
                  if FidoArea49=0 then begin
                    PbFiArea2 := '0000'+VideHelpGetVideHelp2(FidoArea49)+'.REQ';
                  end else begin
                    PbFiArea2 := VideHelpGetVideHelp2(FidoArea47)+VideHelpGetVideHelp2(FidoArea48)+'.REQ';
                  end;
                  { Associate the file with its DOS name. }
                  assign(ImpoArea12, NodeListExpandPath(NodeArea12)+'MANUMAIL.REQ');
                  rename(ImpoArea12, NodeListExpandPath(NodeArea12)+PbFiArea2);
                  NodeArea8 := ioresult;
                  if GetFidoMail(NodeListExpandPath(NodeArea12)+PbFiArea2) then begin
                    assign(ImpoArea12, NodeListExpandPath(NodeArea12)+PbFiArea2);
                    erase(ImpoArea12);
                    NodeArea8 := ioresult;
                  end else begin
                    rename(ImpoArea12, NodeListExpandPath(NodeArea12)+'MANUMAIL.REQ');
                  end;
                  NodeArea8 := ioresult;                              { Check the file operation. }
                end else if GetFidoMail(NodeListExpandPath2(PItems3(NodeArea9)^[PbFiArea].a)+PFields12(
  NodeArea9)^.f[PbFiArea].a) then begin
                  if FidoArea24<5 then begin
                    inc(FidoArea24);
                    CnstArea96View[FidoArea24] := NodeListExpandPath2(PItems3(NodeArea9)^[PbFiArea].a)+PFields12(
  NodeArea9)^.f[PbFiArea].a;
                  end else begin
                    assign(ImpoArea12, NodeListExpandPath2(PItems3(NodeArea9)^[PbFiArea].a)+PFields12(
  NodeArea9)^.f[PbFiArea].a);
                    erase(ImpoArea12);
                    NodeArea8 := ioresult;
                  end;
                end;
              end;
            end;
            1: begin
              if ((PFields10(NodeArea9)^.f[PbFiArea].a<>NodeArea3) or ((HostArea<>0) or (Arg4<>0))) and (FidoArea9=0)
  then begin
                PortResult := 5003;
                ExtProtoUpdateFile(14, 13, 45);
                { Associate the file with its DOS name. }
                assign(PbFiArea18, NodeListExpandPath2(PItems3(NodeArea9)^[PbFiArea].a)+PFields12(
  NodeArea9)^.f[PbFiArea].a);
                ImpoArea3 := NodeListExpandPath2(PItems3(NodeArea9)^[PbFiArea].a)+'TMP';
                assign(FidoArea42, ImpoArea3);
                reset(PbFiArea18);
                NodeArea8 := ioresult;
                rewrite(FidoArea42);
                if (ioresult=0) and (NodeArea8=0) then begin
                  FidoArea18 := false;
                  {$I+}while not eof(PbFiArea18) and not FidoArea18 do begin{$I-}
                    {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
                    if (PbFiArea2Ch<>#0) and not (HostArea11 in ['%', ';']) then begin
                      UserArea12 := 0;
                      if HostArea11='#' then begin
                        UserArea12 := 1;
                      end else if HostArea11='^' then begin
                        UserArea12 := 2;
                      end;
                      if UserArea12>0 then begin
                        delete(PbFiArea2, 1, 1);                      { Remove characters from the string. }
                      end;
                      FSplit(PbFiArea2, FidoArea45, FileArea54, FileArea55);
                      FindFirst(PbFiArea2, 32, PbSeArea408);
                      if DosStatus<>0 then begin
                        PortResult := 5004;
                        ExtProtoUpdateFile(14, 13, 45);
                      end;
                      while DosStatus=0 do begin
                        if pointer(NodeArea16)=nil then begin
                          PortResult := 5005;
                          ExtProtoUpdateFile(14, 13, 45);
                        end else if FileArea51<>0 then begin
                          if GetFidoMail(FidoArea45+FileArea51Text) then begin
                            if UserArea12=1 then begin
                              PortResult := 5006;
                              ExtProtoUpdateFile(14, 13, 45);
                              assign(ImpoArea12, PbFiArea2);          { Associate the file with its DOS name. }
                              rewrite(ImpoArea12, 1);
                              close(ImpoArea12);
                              NodeArea8 := ioresult;
                            end else if UserArea12=2 then begin
                              PortResult := 5007;
                              ExtProtoUpdateFile(14, 13, 45);
                              assign(ImpoArea12, PbFiArea2);
                              erase(ImpoArea12);
                              NodeArea8 := ioresult;
                            end;
                          end else begin
                            {$I+}writeln(FidoArea42, FidoArea45+FileArea51Text); {$I-}
                          end;
                        end;
                        FindNext(PbSeArea408);                        { Continue the directory search. }
                      end;
                    end;
                  end;
                  close(PbFiArea18);
                  close(FidoArea42);
                  erase(PbFiArea18View);
                  rename(FidoArea42View, NodeListExpandPath2(PItems3(NodeArea9)^[PbFiArea].a)+PFields12(
  NodeArea9)^.f[PbFiArea].a);
                  NodeArea8 := ioresult;
                  FindFirst(NodeListExpandPath2(PItems3(NodeArea9)^[PbFiArea].a)+PFields12(NodeArea9)^.f[PbFiArea].a, 32,
  PbSeArea408);
                  { Check the DOS return code. }
                  if (DosStatus=0) and (pointer(NodeArea16)=nil) then begin
                    erase(FidoArea42View);
                    NodeArea8 := ioresult;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
      if (Value=0) and ((FidoArea6<>0) or (FidoArea7<>0)) then begin
        Temp11 := GetSmalHel2(MenuFmtGetMenuFmt9)+'.PKT';
        assign(ImpoArea12, Temp11);                                   { Associate the file with its DOS name. }
        rewrite(ImpoArea12, 1);
        fillchar(Num11, 58, 0);
        Num11 := CnstArea22View[FidoArea37].a;
        Num10 := 2;
        Num9 := CnstArea21View[FidoArea37].a;
        Addr := 5;
        Temp5 := 1;
        Value3 := LeadingNumber(copy(FidoArea15, 1, 1));
        Num8 := CnstArea19View[FidoArea37].a;
        Value2 := LeadingNumber(copy(FidoArea15, 3, 2));              { Extract the required part of the string. }
        Num6 := 256;
        Num5 := 1;
        Num4 := Num8;
        Num3 := Num7;
        Num2 := CnstArea55View[FidoArea37].a;
        blockwrite(ImpoArea12, Num11, 58);
        if FidoArea7<>0 then begin
          PbFiArea2 := #0#0;
          blockwrite(ImpoArea12, HostArea11, 2);
        end;
        close(ImpoArea12);                                            { Release the file handle. }
        NodeArea8 := ioresult;
        if not GetFidoMail(Temp11) then begin
        end;
        erase(ImpoArea12);
        NodeArea8 := ioresult;
      end;
      ExtPArea23 := 1;
      ExtProtoUpdateExtProto6(ExtPArea, 0, 1);
      FreeApZmodem2(ExtPArea);
      if (byte(Arg7)=10) and (EngArea24=#1) then begin
        ChangeBufferSizes(EngArea8, 0, FidoArea22+100);
      end;
    end;
    if byte(Arg7)=10 then begin
      ExtPArea24 := ExtPArea24 and 32767;
    end;
    InitZmodem(ExtPArea, longint(EngArea8));
    if PortResult=0 then begin
      SetNextFileFunc(ExtPArea, @ApAbsPclFindFile);
      SetFileMask(ExtPArea, 'xxxxxxxx');
      ZmodArea3 := 1;
      ApZmodemUpdateApZmodem31(ExtPArea);
      FreeApZmodem2(ExtPArea);
    end;
  end else if LastKey<>27 then begin
    EmsiLinkWriteLine('Other end could not recieve');
  end;
end;


{ Call StartClock and TermEngGetTermEng11 and compute the return value. }
function FidoMailGetFidoMail(Arg3: word; Arg4: word; Arg5: word; Arg6: word): byte;
var
  Num13: TByteArray3;

begin
  FidoMailGetFidoMail := 0;
  StartClock(7);                                                      { Mark the start of the interval. }
  while (CompArea5(EngArea8)<>0) and (ElapsedSecs(7)<1) do begin
    if not GetScreSave then begin
      StartClock(7);
    end;
    if TermEngGetTermEng9(HostArea12) then begin
    end;
  end;
  TermEngGetTermEng11(FidoArea20, FidoArea21);
end;


{ Allocate storage for NodeArea9. }
procedure FidoMailUpdateFidoMail18(Arg3: byte; Arg5: string; Arg6: integer);
var
  Value6: byte;
  Value7: byte;
  Total3: longint;  { total3 }
  Flag: boolean;  { boolean for FidoMailUpdateFidoMail18 }
  Flag2: boolean;  { boolean for FidoMailUpdateFidoMail18 }
  Flag3: boolean;  { boolean for FidoMailUpdateFidoMail18 }
  Value8: byte;
  Value9: byte;
  Temp22: TStr26;  { temp22 }
  Value10: byte;
  Value11: byte;
  Letter: char;  { letter }
  Value12: byte absolute Temp22;
  ArgView: byte absolute Arg5;

  { Update UserArea76 and call UpdateOpCrt9. }
  procedure FidoMailUpdateFidoMail15; near;

  begin
    UserArea76 := UserArea28;
    UpdateOpCrt9(3, 19, ord(ScreenCols)-1-1, ord(ScreenRows)-1-1);
    UpdateOpCrt10;
  end;


  { Associate a path with ImpoArea12. }
  function FidoMailAllocBufferDevice(Arg20: TStr80; Arg21: TStr80; Arg22: TStr30; Arg23: byte; Arg24: byte; Arg25: byte;
  Arg26: longint; Arg19:
    TStr80; Arg27: char): boolean; near;
  var
    Num14: word;
    Letter2: char;  { letter2 }
    Flag4: boolean;  { boolean for FidoMailAllocBufferDevice }
    Value13: byte;
    Letter3: char;  { argument to TermEngUpdateTermEng30 }
    Total4: longint;  { argument to EmsiLinkGetEmsiLink3 }
    Num15: word;
    Num16: word;
    ArgView2: byte absolute Arg19;
    ArgView3: byte absolute Arg20;
    ArgView4: byte absolute Arg22;

  begin
    FidoArea4 := 1;
    UpdateDeviDial(1);
    Num15 := OpCrArea14;
    Num16 := OpCrArea16;
    FidoMailUpdateFidoMail15;
    if ArgView2<>0 then begin
      EmsiLinkWriteLine(Arg19);
    end;
    StartClock(1);                                                    { Mark the start of the interval. }
    FidoArea3 := 0;
    Total4 := 0;
    Value6 := Arg23;
    FidoMailAllocBufferDevice := false;
    if TermKeysGetTermKeys11(CnstArea19View4[FidoArea37].a) then begin
      TermKeysUpdateTermKeys20('You must define address Zone:Net/Node.Point', 50, 1);
    end else begin
      Flag4 := EngArea33;
      EngArea33 := false;
      getmem(IemsArea3, 3072);                                        { Allocate the work area. }
      if not GetApCom3(longint(EngArea8)) then begin
        Value13 := 0;
        if (FidoArea=0) and ((HostArea49<>0) and (Arg25=0)) then begin
          ModemEdUpdateSetup(ord(ScreenCols)-31, Arg27);
        end;
        repeat
          inc(Value13);
          if LastKey=65535 then begin
            LastKey := 27;
          end else begin
            LastKey := 0;                                             { Check the keyboard input. }
          end;
          if Value13>1 then begin
            FlushInBuffer(longint(EngArea8));
            TermEngWriteWrite10(DialArea42, 0);
            ReportDialogsCarrier2(1);
            TermEngClearBuffer;
            WaitTicks(50);
            if DialArea44<>0 then begin
              WriteColourAt(ord(ScreenCols)-30, ord(ScreenRows)-3, EngArea50, '            Pausing for     ');
              StartClock(8);                                          { Mark the start of the interval. }
              while (DialArea44>ElapsedSecs(8)) and not GetScreSave do begin
                WriteColourAt(ord(ScreenCols)-6, ord(ScreenRows)-3, char(ProtArea11), NumberField(DialArea44-ElapsedSecs(
  8), 3));
                TermEngGetTermEng11(FidoArea20, FidoArea21);
              end;
              WriteColourAt(ord(ScreenCols)-30, ord(ScreenRows)-3, EngArea50, ' (A)dd time, Timeout in     ');
              PutCellAttr(ord(ScreenCols)-28, ord(ScreenRows)-3, char(ProtArea11));
              UserArea76 := ModeArea37;
              if GetScreSave then begin
                LastKey := ScreSaveGetScreSave;
              end;
            end;
          end;
          if LastKey<>27 then begin                                   { Check the keyboard input. }
            if Arg25<>0 then begin
              if (FidoArea=0) and (CnstArea84View[Arg6].a<>#255) then begin
                if CnstArea84View[Arg6].a=#0 then begin
                  Letter3 := ImpoArea4;
                end else begin
                  Letter3 := CnstArea84View[Arg6].a;
                end;
                if ExtPArea30<>Letter3 then begin
                  TermKeysUpdateTermKeys18('Changing device');
                  RunTermEng7;
                  TermEngUpdateTermEng30(Letter3);
                  ReportTermEngAddress(1);
                  if PortResult<>0 then begin
                    CloseWindow;
                    ExtPArea30 := ImpoArea4;
                    RunTermEng7;
                    TermEngUpdateTermEng30(ExtPArea30);
                    ReportTermEngAddress(0);
                    LastKey := 27;                                    { Check the keyboard input. }
                  end else begin
                    ReportDialogsCarrier3(0, ModeArea50, 1);
                    WaitTicks(150);
                    TermEngClearBuffer;
                    CloseWindow;
                  end;
                end else begin
                  TermEngUpdateTermEng30(Letter3);
                  ReportTermEngAddress(1);
                end;
                DialArea21 := ModeArea6;
              end;
            end else begin
              if Arg27=#0 then begin
                Letter3 := ImpoArea4;
              end else begin
                Letter3 := Arg27;
              end;
              if FidoArea<>0 then begin
                Letter3 := ExtPArea30;
              end;
              if (Letter3<>#255) and (ExtPArea30<>Letter3) then begin
                TermKeysUpdateTermKeys18('Changing device');
                RunTermEng7;
                TermEngUpdateTermEng30(Letter3);
                ReportTermEngAddress(1);
                if PortResult<>0 then begin
                  CloseWindow;
                  ExtPArea30 := ImpoArea4;
                  RunTermEng7;
                  TermEngUpdateTermEng30(ExtPArea30);
                  ReportTermEngAddress(0);
                  LastKey := 27;                                      { Check the keyboard input. }
                end else begin
                  ReportDialogsCarrier3(0, ModeArea50, 1);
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
              if (PbSeArea373<>0) and (FidoArea16<>0) then begin
                ImpoArea3Value := 0;
                DialerReadDateFile(Arg21, UserArea51);
                if ImpoArea3Value<>0 then begin
                  EmsiLinkWriteLine(ImpoArea3);
                end;
                if UpdateOpCrt then begin
                  LastKey := ScreSaveGetScreSave;                     { Check the keyboard input. }
                end;
              end;
              if ArgView3=0 then begin
                Arg20 := CnstArea12View[ord(NodeArea14)].a;
              end;
              if SetuArea56<>0 then begin
                EmsiLinkWriteLine('Private dialing enabled');
              end else begin
                EmsiLinkWriteLine('Dialing '+Arg20+Arg21);
              end;
              TermEngWriteWrite10(Arg20+Arg21+ModeArea40, 0);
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
              Num14 := DialArea43;
              Letter2 := chr(0);
            end;
            while (Num14>ElapsedSecs(8)) and (not GetApCom3(longint(EngArea8)) and ((Letter2=#0) and (LastKey=0))) do
  begin
              if GetScreSave then begin
                LastKey := ScreSaveGetScreSave;
                case LastKey of
                  65, 97: begin
                    if Num14<300 then begin
                      inc(Num14, 15);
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
              WriteColourAt(ord(ScreenCols)-6, ord(ScreenRows)-3, char(ProtArea11), NumberField(Num14-ElapsedSecs(8), 3));
              UserArea76 := ModeArea37;
              StartClock(7);
              while (CompArea5(EngArea8)<>0) and ((ElapsedSecs(7)<2) and not GetScreSave) do begin
                while TermEngGetTermEng9(HostArea12) do begin
                  if (SetuArea56=0) and (HostArea12<>#10) then begin
                    if (UpdateOpCrt6<>#1) and (HostArea12=#13) then begin
                      {$I+}writeln(StdOutput); {$I-}
                    end else begin
                      {$I+}write(StdOutput, HostArea12); {$I-}
                    end;
                  end;
                end;
                WaitTicks(1);
              end;
              { Locate the text in the string. }
              if (pos(DialArea41, UpdateApmiApmo4(HostLine))<>0) and GetApCom3(longint(EngArea8)) then begin
                WaitTicks(25);
              end;
              if not GetApCom3(longint(EngArea8)) then begin
                for CallArea4 := 1 to 6 do begin
                  if (CnstArea66View[CallArea4].a<>0) and (pos(CnstArea66View2[CallArea4], UpdateApmiApmo4(
  HostLine))<>0) then begin
                    Letter2 := CallArea4Ch;
                    TermKeysUpdateTermKeys19(CnstArea66View2[CallArea4], 0);
                    if UpdateOpCrt then begin
                      LastKey := ScreSaveGetScreSave;
                    end;
                    RunTermEng3(CnstArea66View2[CallArea4]);
                  end;
                end;
              end;
              TermEngGetTermEng11(FidoArea20, FidoArea21);
            end;
            if LastKey<>27 then begin                                 { Check the keyboard input. }
              {$I+}writeln(StdOutput); {$I-}
            end;
            if GetApCom3(longint(EngArea8)) then begin
              if not DialArea13 then begin
                StartClock(1);
              end;
              StartClock(7);
              TimeDialer(0);
              EmsiLinkWriteLine('Carrier detect');
              EmsiLinkWriteLine('Connect speed : '+LongStr(DialArea21));
              EmsiLinkWriteLine('Connect string: '+DialArea6);
              StartClock(8);                                          { Mark the start of the interval. }
              if ModeArea4 and (EngArea24=#5) then begin
                while ElapsedSecs(8)<2 do begin
                  if TermEngGetTermEng9(InfoArea4) then begin
                    {$I+}write(StdOutput, InfoArea4); {$I-}
                  end;
                end;
              end else begin
                while (CompArea5(EngArea8)<>0) and (GetApCom3(longint(EngArea8)) and (ElapsedSecs(8)<2)) do begin
                  if TermEngGetTermEng9(InfoArea4) then begin
                    {$I+}write(StdOutput, InfoArea4); {$I-}
                  end;
                end;
              end;
              if (Arg26>0) and (DialArea21<Arg26) then begin
                TermKeysUpdateTermKeys18('Connect baud only '+LongStr(DialArea21)+', minimum is '+LongStr(Arg26)+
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
        until GetApCom3(longint(EngArea8)) or ((LastKey=27) or (Value13>=FidoArea38) and (FidoArea38<>0));
      end else begin
        EmsiLinkWriteLine('Carrier high, handshake at once');
      end;
      if not GetApCom3(longint(EngArea8)) then begin
        FileArea20 := 0;
        if LastKey=27 then begin
          WaitTicks(50);
        end;
        if not DialArea13 then begin
          ReportDialogsCarrier2(1);
          DialerUpdateDialer4;
        end else begin
          Value7 := FidoArea35;
          FidoArea35 := 0;
          ReportDialogsCarrier2(1);
          TermKeysUpdateTime(1, nil);
          FidoArea35 := Value7;
          UserArea76 := UserArea28;
          if PbFiArea2Ch<>#0 then begin
            FidoArea14 := 1;
            {$I+}writeln(StdOutput, #13+MenuFmtGetMenuFmt6+' '+MenuFmtReadTime3+' '+PbFiArea2); {$I-}
            FidoArea14 := 0;
          end;
        end;
      end else if (LastKey<>27) and GetApCom3(longint(EngArea8)) then begin
        EngArea20 := 1;
        FidoArea23 := SetuArea36;
        ExtPArea31 := SetuArea38;
        inc(PFields19(FidoArea32)^.f);
        StartClock(8);                                                { Mark the start of the interval. }
        getmem(FidoArea5, 2601);
        fillchar(PByte(FidoArea5)^, 2601, 0);
        if EmsiLinkGetEmsiLink3(FidoArea9, FidoArea10, Arg25, FidoArea2, Arg6, ArgView4, 1, Total4) then begin
          ExtPArea2 := false;
          WinPickUpdateWinPick17;
          ScrArea9 := 1;
          FidoArea24 := 0;
          fillchar(FidoArea25, 400, 0);
          LastKey := 0;
          if GetApCom3(longint(EngArea8)) then begin
            FidoMailUpdateFidoMail14(FidoArea2, Value6, 0, '');
          end;
          { Check the keyboard input. }
          if (LastKey<>27) and GetApCom3(longint(EngArea8)) then begin
            FidoMailUpdateFidoMail13(FidoArea2);
          end;
          if PortResult=0 then begin
            for CallArea4 := 1 to FidoArea24 do begin
              assign(ImpoArea12, CnstArea96View[CallArea4]);
              erase(ImpoArea12);
              NodeArea8 := ioresult;
            end;
          end;
          ScrArea9 := 0;
          WinPickUpdateWinPick18;
          ZmodArea9 := false;
          OpCrArea12 := ExtPArea28;
          TermEngClearBuffer;
          FidoMailAllocBufferDevice := true;
          if not FidoArea8 then begin
            ReportDialogsCarrier2(1);
          end;
        end else if LastKey<>27 then begin
          EmsiLinkWriteLine('Timeout, terminating');
        end;
        freemem(FidoArea5, 2601);                                     { Return the work area to the heap. }
        Value7 := FidoArea35;
        FidoArea35 := 0;
        if not FidoArea8 then begin
          if FidoArea16<>0 then begin
            FileArea20 := 0;
            PFields20(FidoArea32View[FileArea20])^.f := Arg22;
            ReportDialogsCarrier(pointer(ElapsedSecs(1)+Total4));
            UserArea76 := UserArea28;
            if PbFiArea2Ch<>#0 then begin
              {$I+}writeln(StdOutput, #13+MenuFmtGetMenuFmt6+' '+MenuFmtReadTime3+' '+PbFiArea2); {$I-}
            end;
          end else begin
            FileArea20 := -1;
            ReportDialogsCarrier(pointer(ElapsedSecs(1)+Total4));
          end;
        end;
        FidoArea35 := Value7;
      end;
      freemem(IemsArea3, 3072);                                       { Return the work area to the heap. }
      EngArea33 := Flag4;
      OpCrArea14 := Num15;
      OpCrArea16 := Num16;
      FidoArea23 := SetuArea35;
      ExtPArea31 := SetuArea37;
      UpdateDeviDial(0);
      if (FidoArea3<>0) and ((HostArea57<>0) and not RunExternalProgram('', HostArea57Text, 0, 0, 1)) then begin
        TermKeysUpdateTermKeys19('Error running incoming mail program', 1);
      end;
      if Arg24<>0 then begin
        NodeListUpdateNodeList4(Arg24);
      end;
      if not FidoArea8 and GetApCom3(longint(EngArea8)) then begin
        ReportDialogsCarrier2(1);
      end;
      FileArea20 := -1;
      if FidoArea8 then begin
        FidoArea8 := false;
        LastKey := 61166;                                             { Check the keyboard input. }
      end;
    end;
  end;


  { Associate a path with PbFiArea18. }
  procedure FidoMailClearReset; near;
  var
    Temp23: byte;  { temp23 }
    Num17: byte;
    Value14: boolean;
    Value15: TByteArray1;
    Idx: word;
    Temp19: word;  { argument to TermKeysGetTermKeys26 }
    Value16: byte;
    Temp24: TByteArray401;  { argument to fillchar }
    Num18: word;
    Temp25: TByteArray6;  { argument to fillchar }
    Temp26: TByteArray8;  { temp26 }
    Temp27: TByteArray1;  { temp27 }
    Temp28: TStr40;  { argument to readln }
    Value17: byte;
    Temp29: TByteArray501;  { argument to fillchar }
    Temp30: TByteArray1;  { temp30 }
    Temp31: TByteArray23;  { temp31 }
    Total5: longint;  { argument to FidoMailAllocBufferDevice }
    Value18: byte;
    Temp32: TStr26;  { argument to FidoMailAllocBufferDevice }
    Temp33: TItems10 absolute Temp25;
    Temp34: TFields22 absolute Temp31;
    Temp35: TFields24 absolute Temp31;
    Temp36: TItems8 absolute Temp30;
    Temp37: TByteArray8 absolute Temp25;
    Temp38: TFields25 absolute Temp31;
    Temp39: TFields26 absolute Temp31;
    Temp40: TFields28 absolute Temp31;
    Temp41: TByteArray8 absolute Temp26;

  begin
    Temp23 := 0;
    fillchar(Temp25, 8, 0);                                           { Initialise the work area. }
    Num17 := FidoArea38;
    FidoArea38 := 1;
    Value17 := 0;
    fillchar(Temp29, 500, 0);
    LastKey := 0;
    repeat
      NodeListUpdateNodeList4(0);
      Value16 := 0;
      fillchar(Temp24, 400, 0);
      for Idx := 1 to NodeArea10 do begin
        if (Value16<20) and (PFields9(NodeArea9)^.f[Idx].a<>3) then begin
          Value14 := false;
          for Temp19 := 1 to Value16 do begin
            if TermKeysGetTermKeys26(Temp33[Temp19], PItems3(NodeArea9)^[Idx].a) then begin
              Value14 := true;
            end;
          end;
          if not Value14 then begin
            Value14 := false;
            for Temp19 := 1 to Value17 do begin
              if TermKeysGetTermKeys26(Temp34.f[Temp19].a, PItems3(NodeArea9)^[Idx].a) then begin
                if (Num17=0) or ((Temp35.f[Temp19].a<>0) or (Temp36[Temp19].a>=Num17)) then begin
                  Value14 := true;
                end;
                break;
              end;
            end;
            if not Value14 then begin
              if HostArea74=0 then begin
                for Temp19 := 1 to 100 do begin
                  if TermKeysGetTermKeys26(PItems3(NodeArea9)^[Idx].a, CnstArea19View4[Temp19].a) then begin
                    Value14 := true;
                  end;
                end;
              end;
              if not Value14 then begin
                inc(Value16);
                Temp33[Value16] := PItems3(NodeArea9)^[Idx].a;
              end;
            end;
          end;
        end;
      end;
      if Value16>0 then begin
        Idx := 1;
        if Value16>1 then begin
          Value14 := false;
          for Idx := 1 to Value16 do begin
            if TermKeysGetTermKeys26(Temp37, Temp33[Idx]) then begin
              Value14 := true;
              break;
            end;
          end;
          if Value14 then begin
            inc(Idx);
            if Value16<Idx then begin
              Idx := 1;
            end;
          end else begin
            Idx := 1;
          end;
        end;
        Temp37 := Temp33[Idx];
        if Num18<>0 then begin
          assign(PbFiArea18, HostArea29+HostArea52);                  { Associate the file with its DOS name. }
          {$I+}settextbuf(PbFiArea18, FidoArea43, 4096); {$I-}
          reset(PbFiArea18);
          if ioresult=0 then begin
            Value14 := false;
            {$I+}while not eof(PbFiArea18) and not Value14 do begin{$I-}
              {$I+}readln(PbFiArea18, NodeArea17); {$I-}
              if (NodeArea17Value<>0) and not (ImpoArea13 in [37, 59]) and TermKeysGetTermKeys12(WordAt(NodeArea17, 1),
  Temp37) then begin
                Value14 := true;
              end;
            end;
            close(PbFiArea18);                                        { Release the file handle. }
            NodeArea8 := ioresult;
            if not Value14 then begin
              Num18 := 0;
            end;
          end;
        end;
        Value14 := false;
        for Temp19 := 1 to Value17 do begin
          if TermKeysGetTermKeys26(Temp34.f[Temp19].a, Temp37) then begin
            Value14 := true;
            inc(Temp36[Temp19].a);
          end;
        end;
        if not Value14 then begin
          inc(Value17);
          Temp34.f[Value17].a := Temp37;
          Temp19 := Value17;
        end;
        NodeArea17Value := 0;
        PbSeArea418 := 0;
        FidoArea44 := 0;
        PbSeArea419 := 0;
        Temp38.f := TermKeysGetTermKeys9(Temp37);
        Value14 := NodeListGetNodeList9(NodeArea17Value, PbSeArea418View, FidoArea44, PbSeArea419View, 0, Temp38.f,
  CnstArea19View[FidoArea37].a, Total5,
    Value18, Temp39.f, Temp32);
        if not Value14 and (Num18<>0) then begin
          NodeArea17Value := 0;
          PbSeArea418 := 0;
          FidoArea44 := 0;
          PbSeArea419 := 0;
          Temp40.f[Temp19].a := 0;
          Num18 := 0;
          Temp38.f := TermKeysGetTermKeys9(Temp37);
          Value14 := NodeListGetNodeList9(NodeArea17Value, PbSeArea418View, FidoArea44, PbSeArea419View, 0, Temp38.f,
  CnstArea19View[FidoArea37].a,
    Total5, Value18, Temp39.f, Temp32);
        end;
        if HostArea74=0 then begin
          for Temp19 := 1 to 100 do begin
            if TermKeysGetTermKeys26(Temp37, CnstArea19View4[Temp19].a) then begin
              Value14 := false;
            end;
          end;
        end;
        if Value14 then begin
          assign(PbFiArea18, HostArea29+HostArea52);                  { Associate the file with its DOS name. }
          {$I+}settextbuf(PbFiArea18, FidoArea43, 4096); {$I-}
          reset(PbFiArea18);
          if ioresult=0 then begin
            {$I+}while not eof(PbFiArea18) and Value14 do begin{$I-}
              {$I+}readln(PbFiArea18, Temp28); {$I-}
              if WordAt(UpdateApmiApmo4(Temp28), 1)='@NOCALLALL' then begin
                ClearTermKeys(WordAt(Temp28, 2), Temp26);
                if TermKeysGetTermKeys26(Temp37, Temp41) then begin
                  Value14 := false;
                end;
              end;
            end;
            close(PbFiArea18);                                        { Release the file handle. }
            NodeArea8 := ioresult;
          end;
        end;
        if Value14 then begin
          if FidoMailAllocBufferDevice(CnstArea12View[Value18].a+Temp32, NodeArea17, PbSeArea418View, 0, 0, 0, Total5,
  'Calling '+NodeArea18, char(
    Temp39.f)) then begin
            Temp35.f[Temp19].a := 1;
          end;
        end else begin
          Temp35.f[Temp19].a := 2;
        end;
      end;
    until (Value16=0) or (LastKey=27);                                { Check the keyboard input. }
    FidoArea38 := Num17;
  end;


  { Update NodeArea18Value, FidoArea46View, FidoArea48 and call FidoMailAllocBufferDevice. }
  procedure FidoMailUpdateNumber; near;
  var
    Value15: longint;
    Value19: byte;
    Idx: byte;
    Temp42: TStr25;  { argument to FidoMailAllocBufferDevice }

  begin
    NodeArea18Value := 0;
    if NodeListGetNodeList9(PbFiArea2, PbSeArea417, PbSeArea418View, PbSeArea419View, 1, '', CnstArea19View[FidoArea37].a,
  Value15, Value19, Idx, Temp42) then
    begin
      FidoMailAllocBufferDevice(CnstArea12View[Value19].a+Temp42, PbFiArea2, PbSeArea417, FidoArea27, 1, 0, Value15,
  'Calling '+NodeArea18, char(Idx));
    end;
    if LastKey=65248 then begin                                       { Check the keyboard input. }
      FidoArea46View := PItems3(NodeArea9)^[FidoArea17].a;
      FidoArea48 := 0;
      FidoArea49 := 0;
      FidoArea39 := TermKeysGetTermKeys9(FidoArea46View);
      if ConfirmChoice('Unpublished number, change destination (Suggestion: '+FidoArea39+')', 0, 0) then begin
        NodeListUpdateNodeList6(FidoArea17);
      end;
    end;
  end;


  { Write "- Files from" and other text. }
  procedure FidoMailFindFileFiles; near;
  var
    Temp43: TStr61;  { argument to FidoMailAllocBufferDevice }
    Temp44: TStr25;  { argument to FidoMailAllocBufferDevice }
    Temp45: TStr25;  { argument to ClearTermKeys }
    Temp46: TByteArray256;  { temp46 }
    Temp47: TByteArray512;  { argument to settextbuf }
    Temp48: TByteArray1;  { temp48 }
    Temp49: TStr30;  { VideHelpGetVideHelp2 result }
    Value20: byte;
    Value21: byte;
    Value22: byte;
    Temp50: TByteArray1;  { temp50 }
    Temp51: TStr1;  { argument to writeln }
    Temp52: TByteArray6;  { temp52 }
    Temp53: TStr25;  { argument to FidoMailAllocBufferDevice }
    Value23: byte absolute Temp45;
    Value24: byte absolute Temp43;
    Value25: byte absolute Temp44;
    Temp54: TFields29 absolute Temp52;
    Temp55: TFields26 absolute Temp52;
    Value26: byte absolute Temp52;
    Value27: byte absolute Temp51;
    Temp56: text absolute Temp46;  { file used by FidoMailFindFileFiles }

  begin
    Value23 := 0;
    Value24 := 0;
    Value25 := 0;
    FidoArea18 := NodeListGetNodeList9(Value24, Value25, Value23, PbSeArea419View, 0, '', CnstArea19View[FidoArea37].a,
  Temp54.f, Temp55.f,
    Value26, Temp53);
    ClearTermKeys(Temp45, FidoArea46);
    if not FidoArea18 and (Value23<>0) then begin
      FidoArea18 := ConfirmChoice('Address not found, send to '+TermKeysGetTermKeys9(FidoArea46View)+' anyway ?', 0, 0);
    end;
    if FidoArea18 then begin
      Value20 := FidoArea33;
      FidoArea33 := 0;
      ChangeFileMgr(0);
      FidoArea33 := Value20;
      if (XferArea<>nil) and (LastKey=27) then begin                  { Check the keyboard input. }
        ApAbsPclUpdateApAbsPcl18(longint(ExtPArea), XferArea, XferArea2);
      end else if (XferArea<>nil) and (LastKey<>27) then begin
        ClearTermKeys(Temp45, FidoArea46);
        if ConfirmChoice('Delete files after sending', 0, 0) then begin
          Temp51 := '^';
        end else begin
          Value27 := 0;
        end;
        if FidoArea27<>0 then begin
          Temp49 := 'MANUMAIL';
          FidoArea46 := NodeArea12;
          { Start the directory search. }
          FindFirst(NodeListExpandPath(FidoArea46)+'*.*', 32, PbSeArea408);
          if DosStatus=3 then begin
            FaxTablGetFaxTabl6(NodeListExpandPath(FidoArea46));
          end;
        end else begin
          Temp49 := VideHelpGetVideHelp2(FidoArea47)+VideHelpGetVideHelp2(FidoArea48);
          if FidoArea49<>0 then begin
            Temp49 := Temp49+'.PNT\0000'+VideHelpGetVideHelp2(FidoArea49);
          end;
          FindFirst(NodeListExpandPath2(FidoArea46View)+'*.*', 32, PbSeArea408);
          if DosStatus=3 then begin                                   { Check the DOS return code. }
            FaxTablGetFaxTabl6(NodeListExpandPath3(FidoArea46View));
          end;
        end;
        if SetTermKeys(NodeListExpandPath(FidoArea46)+Temp49+'.CLO', 1) then begin
          {$I+}settextbuf(PbFiArea18, Temp47, 512); {$I-}
          FidoArea18 := HostArea53;
          if FidoArea18 then begin
            assign(FidoArea42, NodeListExpandPath(FidoArea46)+Temp49+'.BBS');
            append(FidoArea42);
            if ioresult<>0 then begin                                 { Check the file operation. }
              rewrite(FidoArea42);
              if ioresult<>0 then begin
                FidoArea18 := false;
              end;
            end;
          end;
          UpdateProtHelp(ExtPArea, longint(EngArea8));
          SetFileList(ExtPArea, longint(XferArea));
          SetNextFileFunc(ExtPArea, @ApAbsPclSetStatus4);
          PFields30(PPointer(ExtPArea)^)^.f := 1;
          PFields31(PPointer(ExtPArea)^)^.f := 0;
          Value22 := 0;
          while ApAbsPclSetStatus4(ExtPArea, PbFiArea2) do begin
            {$I+}writeln(PbFiArea18, Temp51+PbFiArea2); {$I-}
            if FidoArea18 then begin
              Value21 := 0;
              { Associate the file with its DOS name. }
              assign(Temp56, AddBackslash(ApmiApmoGetApmiApmo8(PbFiArea2))+'FILES.BBS');
              {$I+}settextbuf(Temp56, FidoArea43, 4096); {$I-}
              reset(Temp56);
              NodeArea8 := ioresult;
              if NodeArea8=0 then begin
                Value21 := 2;
              end else begin
                assign(Temp56, AddBackslash(ApmiApmoGetApmiApmo8(PbFiArea2))+'DESCRIPT.ION');
                {$I+}settextbuf(Temp56, FidoArea43, 4096); {$I-}
                reset(Temp56);
                NodeArea8 := ioresult;                                { Check the file operation. }
                if NodeArea8=0 then begin
                  Value21 := 1;
                end;
              end;
              if Value21<>0 then begin
                PbSeArea417 := ApmiApmoGetApmiApmo6(PbFiArea2);
                if Value22=0 then begin
                  Value22 := 1;
                  {$I+}writeln(FidoArea42); {$I-}
                  {$I+}writeln(FidoArea42, '- Files from '+CnstArea20View[FidoArea37]+' '+TermKeysGetTermKeys9(
  CnstArea19View4[FidoArea37].a)); {$I-}
                  {$I+}writeln(FidoArea42, '- Via '+GetStrUtil14('cx'#9'¡p¦ºäG', 23455, -1161939681)+' '+FidoArea15+' '+
  MenuFmtGetMenuFmt6+
    ' '+MenuFmtReadTime2); {$I-}
                  {$I+}writeln(FidoArea42); {$I-}
                end;
                ImpoArea := false;
                {$I+}while not eof(Temp56) and not ImpoArea do begin{$I-}
                  {$I+}readln(Temp56, ImpoArea3); {$I-}
                  if UpdateApmiApmo4(WordAt(ImpoArea3, 1))=PbSeArea417 then begin
                    ImpoArea := true;
                    if Value21=1 then begin
                      CallArea4 := pos(' ', ImpoArea3);               { Locate the text in the string. }
                      if CallArea4<>0 then begin
                        {$I+}writeln(FidoArea42, PadRight(copy(ImpoArea3, 1, CallArea4), 13)+copy(ImpoArea3, CallArea4+1,
  255)); {$I-}
                      end;
                    end else if Value21=2 then begin
                      {$I+}writeln(FidoArea42, ImpoArea3); {$I-}
                      ImpoArea3 := ' ';
                      {$I+}while (ImpoArea3Value<>0) and ((MailHeader=32) and not eof(Temp56)) do begin{$I-}
                        {$I+}readln(Temp56, ImpoArea3); {$I-}
                        if (ImpoArea3Value<>0) and (MailHeader=32) then begin
                          {$I+}writeln(FidoArea42, ImpoArea3); {$I-}
                        end;
                      end;
                    end;
                  end;
                end;
                if not ImpoArea then begin
                  {$I+}writeln(FidoArea42, PadRight(PbSeArea417, 13)+'No description'); {$I-}
                end;
                close(Temp56);                                        { Release the file handle. }
                NodeArea8 := ioresult;
              end;
            end;
          end;
          close(PbFiArea18);
          NodeArea8 := ioresult;
          if FidoArea18 then begin
            close(FidoArea42);
            NodeArea8 := ioresult;
          end;
          ApAbsPclUpdateApAbsPcl18(longint(ExtPArea), XferArea, XferArea2);
          ProtHelpUpdateProtHelp2(ExtPArea);
          if FidoArea18 and (Value21<>0) then begin
            reset(PbFiArea18);                                        { Open an existing file. }
            assign(FidoArea42, NodeListExpandPath(FidoArea46)+Temp49+'.TMP');
            rewrite(FidoArea42);
            while not eof(PbFiArea18) do begin
              readln(PbFiArea18, ImpoArea3);
              if ImpoArea3<>'^'+NodeListExpandPath(FidoArea46)+Temp49+'.BBS' then begin
                writeln(FidoArea42, ImpoArea3);
              end;
            end;
            writeln(FidoArea42, '^'+NodeListExpandPath(FidoArea46)+Temp49+'.BBS');
            close(PbFiArea18);                                        { Release the file handle. }
            close(FidoArea42);
            erase(PbFiArea18View);
            rename(FidoArea42View, NodeListExpandPath(FidoArea46)+Temp49+'.CLO');
            NodeArea8 := ioresult;
          end else if FidoArea18 then begin
            erase(FidoArea42View);
          end;
          NodeListUpdateNodeList4(1);
          if (Value24<>0) and ((FidoArea27=0) and ConfirmChoice('Call system now ?', 0, 1)) then begin
            FidoMailAllocBufferDevice(CnstArea12View[Temp55.f].a+Temp53, Temp43, Temp44, FidoArea27, 1, 0, 0, 'Calling '+
  NodeArea18, char(Value26));
          end;
        end;
      end;
    end;
  end;


  { Update FidoArea18, UserArea12, CallArea4 and call ClearTermKeys. }
  procedure FidoMailFindFileAddress; near;
  var
    Temp43: TStr61;  { argument to FidoMailAllocBufferDevice }
    Temp44: TStr25;  { argument to FidoMailAllocBufferDevice }
    Temp45: TStr25;  { argument to ClearTermKeys }
    Temp57: TByteArray6;  { temp57 }
    Num19: TStr25;
    Value23: byte absolute Temp45;
    Value24: byte absolute Temp43;
    Value25: byte absolute Temp44;
    Temp58: TFields29 absolute Temp57;
    Temp59: TFields26 absolute Temp57;
    Value28: byte absolute Temp57;

  begin
    Value23 := 0;
    Value24 := 0;
    Value25 := 0;
    FidoArea18 := NodeListGetNodeList9(Value24, Value25, Value23, PbSeArea419View, 0, '', CnstArea19View[FidoArea37].a,
  Temp58.f, Temp59.f,
    Value28, Num19);
    ClearTermKeys(Temp45, FidoArea46);
    if not FidoArea18 and (Value23<>0) then begin
      FidoArea18 := ConfirmChoice('Address not found, send to '+TermKeysGetTermKeys9(FidoArea46View)+' anyway ?', 0, 0);
    end;
    if FidoArea18 then begin
      RunFileTags5(true);
      UserArea12 := 0;
      for CallArea4 := 1 to FileArea23 do begin
        if CnstArea97View[CallArea4].a then begin
          inc(UserArea12);
        end;
      end;
      if (UserArea12<>0) and (LastKey<>27) then begin                 { Check the keyboard input. }
        if FidoArea27<>0 then begin
          PbFiArea2 := 'MANUMAIL';
          FidoArea46 := NodeArea12;
          FindFirst(NodeListExpandPath(FidoArea46)+'*.*', 32, PbSeArea408);
          if DosStatus=3 then begin
            FaxTablGetFaxTabl6(NodeListExpandPath(FidoArea46));
          end;
        end else begin
          PbFiArea2 := VideHelpGetVideHelp2(FidoArea47)+VideHelpGetVideHelp2(FidoArea48);
          if FidoArea49<>0 then begin
            PbFiArea2 := PbFiArea2+'.PNT\0000'+VideHelpGetVideHelp2(FidoArea49);
          end;
          { Start the directory search. }
          FindFirst(NodeListExpandPath2(FidoArea46View)+'*.*', 32, PbSeArea408);
          if DosStatus=3 then begin
            FaxTablGetFaxTabl6(NodeListExpandPath3(FidoArea46View));
          end;
        end;
        if SetTermKeys(NodeListExpandPath(FidoArea46)+PbFiArea2+'.REQ', 1) then begin
          for CallArea4 := 1 to FileArea23 do begin
            if CnstArea97View[CallArea4].a then begin
              writeln(PbFiArea18, CnstArea98View[CallArea4].a);
              if ioresult<>0 then begin
                CallArea4 := FileArea23;
              end;
            end;
          end;
          close(PbFiArea18);                                          { Release the file handle. }
          NodeArea8 := ioresult;
          NodeListUpdateNodeList4(1);
          if (Value24<>0) and ((FidoArea27=0) and ConfirmChoice('Call system now ?', 0, 1)) then begin
            FidoMailAllocBufferDevice(CnstArea12View[Temp59.f].a+Num19, Temp43, Temp44, FidoArea27, 1, 0, 0, 'Calling '+
  NodeArea18, char(Value28));
          end;
        end;
      end;
    end;
  end;


  { Dispatch on ProtArea2 and call OpenWindow, WriteAt. }
  procedure FidoMailUpdateFidoMail16; near;
  var
    Num17: word;
    Value14: byte;
    Value15: byte;
    Idx: integer;
    Value29: byte;
    Temp19: TByteArray1;  { temp19 }
    Temp60: TByteArray26;  { temp60 }

    { Associate a path with PbFiArea18. }
    procedure FidoMailFindFileDirectory(Arg28: byte); near;
    var
      Num20: word;
      Temp61: word;  { temp61 }
      Num21: word;
      Num22: word;
      Num23: word;

      { Associate a path with PbFiArea18. }
      procedure FidoMailSetDirectory2; near;

      begin
        RunWindows4;
        OpCrArea14 := Num20;
        OpCrArea16 := Temp61;
        ExtPArea29 := Value29;
      end;


    begin
      Value29 := ExtPArea29;
      ExtPArea29 := 1;
      Num20 := OpCrArea14;
      Temp61 := OpCrArea16;
      FidoMailUpdateFidoMail15;
      UpdateOpCrt10;
      UpdateOpCrt5(1, 1);
      RunWindows3;
      repeat
        WriteColourAt(27, Arg28+1, ModeArea37, #26);                  { Display the text with its screen attribute. }
        Idx := 0;
        assign(PbFiArea18, NodeArea13+'MANUMAIL.REQ');
        rewrite(PbFiArea18);
        NodeArea8 := ioresult;
        if NodeArea8<>0 then begin
          if NodeArea8=3 then begin
            TermKeysUpdateTermKeys19('Outbound directory not found', 1);
          end else begin
            TermKeysUpdateTermKeys19(FormatDialogsError(NodeArea8), 1);
          end;
          FidoMailSetDirectory2;
          exit;
        end;
        Idx := 0;
        Num22 := 0;
        FidoArea18 := true;
        for Num21 := 1 to FileArea23 do begin
          if CnstArea97View[Num21].a then begin
            { Start the directory search. }
            FindFirst(HostArea50+CnstArea98View[Num21].a, 32, PbSeArea408);
            if DosStatus<>0 then begin
              Num23 := 1;
              repeat
                FindFirst(CnstArea45View[Num23].a+CnstArea98View[Num21].a, 32, PbSeArea408);
                inc(Num23);
              until (Num23>19) or (DosStatus=0);
            end;
            if DosStatus<>0 then begin
              if FidoArea18 then begin
                {$I+}writeln(PbFiArea18, CnstArea98View[Num21].a); {$I-}
                inc(Num22);
                if CnstArea52View[Arg28].a<=Num22 then begin
                  FidoArea18 := false;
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
        NodeArea8 := ioresult;
        NodeListUpdateNodeList4(0);
        inc(Num17);
        UserArea76 := SetuArea17;
        WriteAt(14, 5, NumberField(Num17, 4));
        WriteAt(14, 6, NumberField(Idx, 4));
        PbSeArea417Value := 0;
        PbSeArea418 := 0;
        PbSeArea419 := 0;
        FileArea55Value := 0;
        FidoArea27 := 1;
        if Idx>0 then begin
          FidoMailAllocBufferDevice(CnstArea12View[CnstArea51View[Arg28].a].a, CnstArea99View[Arg28].a, PbSeArea417,
  FidoArea27, 0, 0, 0, 'Autorequest at: '+
    CnstArea99View[Arg28].a, char(255));
        end;
        WinPickUpdateWinPick20;
        StartClock(8);                                                { Mark the start of the interval. }
        while (FidoArea34+1+1>ElapsedSecs(8)) and ((LastKey<>27) and (LastKey<>32)) do begin
          if GetScreSave then begin
            LastKey := ScreSaveGetScreSave;
          end;
          WriteColourAt(ord(ScreenCols)-6, ord(ScreenRows)-3, char(ProtArea11), NumberField(FidoArea34+1+1-ElapsedSecs(8),
  3));
          TaskEnvUpdateTaskEnv5;
        end;
        WriteColourAt(27, Arg28+1, UserArea28, ' ');
        inc(Arg28);
        while (Arg28<11) and (CnstArea99View2[Arg28].a=0) do begin
          inc(Arg28);
        end;
        if Arg28>10 then begin
          Arg28 := 1;
        end;
      until (Idx=0) or (LastKey=27);                                  { Check the keyboard input. }
      FidoMailSetDirectory2;
      if Idx<=0 then begin
        TermKeysUpdateTermKeys19('No more files to request', 1);
      end;
      assign(PbFiArea18, NodeArea13+'MANUMAIL.REQ');
      erase(PbFiArea18View);
      NodeArea8 := ioresult;
    end;


    { Dispatch on ProtArea2 and call ModemEdUpdateDial3, WriteColourAt. }
    procedure ShowFidoMailFiles; near;
    var
      Temp61: TByteArray4;  { temp61 }

    begin
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      { Check the keyboard input. }
      LastKey := PickItem(2, 10, Value15, ord(ModeArea38), 28, 30, 0);
      if LastKey<>27 then begin
        ModemEdUpdateDial3(CnstArea51View[Value15].a);
        if LastKey<>65535 then begin
          WriteColourAt(36, Value15+1, SetuArea17, LongStr(word(CnstArea51View[Value15].a)));
          if DrawWinPick3(41, Value15+1, ord(SetuArea17), SetuArea18, 3, 100, CnstArea52View[Value15].a)<>27 then begin
            WriteColourAt(41, Value15+1, SetuArea17, NumberField(word(CnstArea52View[Value15].a), 3));
            if GetTermEng3(45, Value15+1, 25, CnstArea99View[Value15].a)<>27 then begin
              if (CnstArea99View2[Value15].a<>0) and ((CnstArea99View2[Value15].a<5) and (CnstArea100View[Value15].a in
  [80, 112]))
    then begin
                { Extract the required part of the string. }
                CallArea4 := LeadingNumber(copy(CnstArea99View[Value15].a, 2, 255));
                CnstArea99View2[Value15].a := 0;
                if CallArea4<>0 then begin
                  if FidoArea16=0 then begin
                    PhoneUISetSize;
                  end;
                  if CallArea4<=PbFiArea3 then begin
                    CnstArea99View[Value15].a := PFields37(FidoArea32View[CallArea4])^.f;
                  end;
                end;
                WriteAt(45, Value15+1, PadRight(CnstArea99View[Value15].a, 25));
              end else if (CnstArea99View2[Value15].a in [1..5]) or (length(TrimChars(CnstArea99View[Value15].a, [45,
    48..57]))<>0) then begin
                FileArea55Value := 0;
                if NodeListGetNodeList9(NodeArea17Value, PbSeArea418View, FidoArea44, PbSeArea419View, 0, 'ÿ'+
  UpdateApmiApmo4(CnstArea99View[Value15].a)+
    ' ', CnstArea19View[FidoArea37].a, Temp61, Value14, Temp19, Temp60) then begin
                  { Extract the required part of the string. }
                  CnstArea99View[Value15].a := copy(NodeArea17, 1, 25);
                  WriteAt(45, Value15+1, PadRight(CnstArea99View[Value15].a, 25));
                end;
              end;
            end;
          end;
        end;
      end;
    end;


  begin
    { Save the screen for the dialogue. }
    OpenWindow(1, 2, ScreenCols, char(18), UserArea26, UserArea28, 3, 0, UserArea27, ' Auto request ');
    UserArea76 := UserArea26;
    WriteAt(0, 16, UserArea11+RepeatChar(ord(UserArea10), ord(ScreenCols)-1-1)+SmarArea3);
    DrawWindows(21, 1, 25, 11, UserArea26, 1, 0);
    PutCellChar(23, 1, char(26));
    PutCellChar(23, 11, char(27));
    PutCellChar(21, 3, char(24));
    PutCellChar(21, 8, char(24));
    PutCellChar(25, 4, char(25));
    PutCellChar(25, 9, char(25));
    ProcessWindows(19, 1, 19, 15, ord(DialArea4));
    WriteAt(19, 0, ModeArea2);
    WriteAt(19, 16, 'Á');
    WriteAt(0, 4, UserArea11+RepeatChar(ord(UserArea10), 18)+SmarArea3);
    UserArea76 := UserArea28;
    WriteAt(2, 1, 'Make autorequest');
    WriteAt(2, 2, 'Select files');
    WriteAt(2, 3, 'Edit numbers');
    WriteAt(2, 5, 'Calls      :');
    WriteAt(2, 6, 'Files left :');
    WriteAt(28, 1, ' # Prefix MaxReq Phone/node/searchstring/Pxxx (P12)');
    WriteAt(2, 9, 'Space = Next');
    WriteAt(2, 10, 'Esc   = Abort');
    UserArea76 := SetuArea17;
    for CallArea4 := 1 to 10 do begin
      WriteAt(28, CallArea4+1, NumberField(CallArea4, 2)+'      '+LongStr(word(CnstArea51View[CallArea4].a))+'    '+
  NumberField(
    word(CnstArea52View[CallArea4].a), 3)+' '+CnstArea99View[CallArea4].a);
    end;
    Num17 := 0;
    Idx := 0;
    ProtArea2 := 1;
    Value15 := 1;
    repeat
      SetHelpTopic('POINTSYS.HLP', '^hAuto request^n');               { Select help for this screen. }
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      LastKey := PickItem(1, 3, ProtArea2, ord(ModeArea38), 1, 18, 0);
      if LastKey<>27 then begin
        case ProtArea2 of
          1: begin
            if FileArea23<>0 then begin
              if SetuArea10=187 then begin
                Value14 := 1;
                LastKey := PickItem(2, 10, Value14, ord(ModeArea38), 28, 30, 0);
                if LastKey<>27 then begin                             { Check the keyboard input. }
                  FidoMailFindFileDirectory(Value14);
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


  { Write "Where do you want the message routed to". }
  procedure FidoMailReadBlockMessage; near;
  var
    Temp62: TByteArray128;  { temp62 }
    Addr3: pointer;  { argument to getmem }
    Temp63: TByteArray2;  { argument to GetDate }
    Temp64: TByteArray2;  { argument to GetTime }
    Num24: word;
    Num25: word;
    Temp65: TByteArray4;  { temp65 }
    Num19: word;
    Num26: word;
    Num27: word;
    Num28: word;
    Num29: word;
    Value30: byte;
    Value31: byte;
    Num30: word;
    Temp66: TByteArray2;  { temp66 }
    Num31: word;
    Num32: word;
    Temp67: TByteArray8;  { argument to move }
    Value32: byte;
    Value33: byte;
    Num33: word;
    Num34: word;
    Num35: word;
    Num36: word;
    Num37: word;
    Num38: word;
    Num39: word;
    Num40: word;
    Num41: word;
    Num42: word;
    Num43: word;
    Num44: word;
    Temp68: TByteArray20;  { argument to move }
    Temp69: TByteArray2;  { temp69 }
    Num45: word;
    Num46: word;
    Num47: word;
    Num48: word;
    Num49: word;
    Num50: word;
    Temp70: string;  { ZeroPad result }
    Temp71: TStr5;  { copy result }
    Num51: word;
    Temp72: TByteArray6;  { temp72 }
    Temp73: TByteArray60;  { temp73 }
    Value34: byte;
    Value35: byte;
    Temp74: TByteArray4;  { temp74 }
    Flag5: boolean;  { NodeListGetNodeList9 result }
    Value36: byte;
    Value37: byte;
    Temp75: TStr26;  { argument to FidoMailAllocBufferDevice }
    Temp76: TFields39 absolute Temp62;  { file used by FidoMailReadBlockMessage }
    Temp77: TByteArray8 absolute Temp72;
    Temp78: TFields26 absolute Temp70;
    Value38: byte absolute Temp70;
    Temp79: TFields38 absolute Temp71;

  begin
    if memavail<32000 then begin                                      { Check available heap space. }
      TermKeysUpdateTermKeys19('Need more memory', 1);
    end else begin
      Value35 := 0;
      SetuArea8 := 1;
      UserArea12 := TermKeysGetTermKeys30(FidoArea39, 'Node or searchstring', 25, SetuArea);
      PbFiArea2 := FidoArea39;
      SetuArea8 := 0;
      PbSeArea419 := 0;
      if (UserArea12=27) or (PbFiArea2Ch=#0) then begin
        exit;
      end;
      Flag5 := NodeListGetNodeList9(NodeArea17Value, PbSeArea418View, FidoArea44, PbSeArea419View, 0, PbFiArea2,
  CnstArea19View[FidoArea37].a, Temp74,
    Value36, Value37, Temp75);
      if Flag5 or ConfirmChoice('System not found, continue anyway', 0, 0) then begin
        ClearTermKeys(FidoArea44View, FidoArea46);
        if PbSeArea419=0 then begin
          PbSeArea419View := 'Sysop';
        end;
        UserArea12 := TermKeysGetTermKeys30(PbSeArea419View, 'To: ('+NodeArea18+', '+TermKeysGetTermKeys9(FidoArea46View)+
  ')', 70, SetuArea);
        PbSeArea419View := copy(PbSeArea419View, 1, 35);              { Extract the required part of the string. }
        if (UserArea12=27) or (PbSeArea419=0) then begin
          exit;
        end;
        PbFiArea2Ch := chr(0);
        if FidoArea28=0 then begin
          ImpoArea3 := 'Subject: (No pkt password)';
        end else begin
          ImpoArea3 := 'Subject: (Pkt password: '+FidoArea28View+')';
        end;
        UserArea12 := TermKeysGetTermKeys30(PbFiArea2, ImpoArea3, 70, SetuArea);
        if (UserArea12=27) or (PbFiArea2Ch=#0) then begin
          exit;
        end;
        assign(PbFiArea18, 'TERMINAT.MSG');                           { Associate the file with its DOS name. }
        rewrite(PbFiArea18);
        {$I+}writeln(PbFiArea18, 'Hi '+WordAt(PbSeArea419View, 1)); {$I-}
        {$I+}writeln(PbFiArea18, #13#10#13#10#13#10+CnstArea20View[FidoArea37]); {$I-}
        close(PbFiArea18);
        assign(Temp76, 'TERMINAT.MSG');
        reset(Temp76, 1);
        CallArea5 := filesize(Temp76);
        close(Temp76);
        NodeArea8 := ioresult;
        if not ReportDialogsEditor('TERMINAT.MSG') then begin
          exit;
        end;
        reset(Temp76, 1);                                             { Open an existing file. }
        Num24 := filesize(Temp76);
        NodeArea8 := ioresult;
        if Num24=CallArea5 then begin
          close(Temp76);
          NodeArea8 := ioresult;
        end else begin
          if (Num24>16384) and ConfirmChoice('WARNING message bigger than 16k, truncate ?', 1, 1) then begin
            Num24 := 16384;
          end;
          getmem(Addr3, Num24);                                       { Allocate the work area. }
          {$I+}blockread(Temp76, PByte(Addr3)^, Num24, Num25); {$I-}
          close(Temp76);
          NodeArea8 := ioresult;
          fillchar(Temp70, 256, 0);
          fillchar(Num44, 58, 0);
          GetTime(Num39, Num38, Num37, Temp64);
          GetDate(Num42, Num41, Num40, Temp63);
          assign(Temp76, NodeListExpandPath2(FidoArea46View)+'CUT');
          Temp77 := FidoArea46View;
          if FidoArea49<>0 then begin
            Num51 := 0;
            if ShowDialogs('Where do you want the message routed to        ', 'His/hers Boss : '+TermKeysGetTermKeys9(
  Temp77),
    'Directly to   : '+TermKeysGetTermKeys9(FidoArea46View), 1, 1)=1 then begin
              assign(Temp76, NodeListExpandPath2(Temp77)+'CUT');      { Associate the file with its DOS name. }
            end else begin
              Temp77 := FidoArea46View;
            end;
          end;
          FindFirst(NodeListExpandPath3(FidoArea46View)+'*.*', 32, PbSeArea408);
          if DosStatus=3 then begin
            FaxTablGetFaxTabl6(NodeListExpandPath3(FidoArea46View));
          end;
          reset(Temp76, 1);
          if ioresult<>0 then begin                                   { Check the file operation. }
            rewrite(Temp76, 1);
            if ioresult<>0 then begin
              TermKeysUpdateTermKeys19('Could not write message in outbound', 1);
              freemem(Addr3, Num24);
              exit;
            end;
            Num44 := CnstArea22View[FidoArea37].a;
            Num43 := FidoArea48;
            if ModeArea6<65535 then begin
              Num36 := ModeArea6Word;
            end;
            Num35 := 2;
            Num34 := CnstArea21View[FidoArea37].a;
            Num33 := FidoArea47;
            Value33 := 5;
            Value31 := 1;
            Value32 := LeadingNumber(copy(FidoArea15, 1, 1));         { Extract the required part of the string. }
            Num32 := CnstArea19View[FidoArea37].a;
            Num31 := FidoArea46;
            Value30 := LeadingNumber(copy(FidoArea15, 3, 2));
            Num30 := 256;
            Num29 := 1;
            Num28 := Num32;
            Num27 := Num31;
            Num26 := CnstArea55View[FidoArea37].a;
            Num19 := FidoArea49;
            if FidoArea28<>0 then begin
              move(FidoArea29, Temp67, FidoArea28);                   { Copy the data to the destination. }
            end;
            {$I+}blockwrite(Temp76, Num44, 58, Num25); {$I-}
          end else if FaxTablSetReset(NodeListExpandPath2(Temp77)+'CUT')>58 then begin
            {$I+}seek(Temp76, filesize(Temp76)-2); {$I-}
          end else begin
            {$I+}seek(Temp76, filesize(Temp76)); {$I-}
          end;
          Num50 := 2;
          Num49 := CnstArea22View[FidoArea37].a;
          Num48 := FidoArea48;
          Num47 := CnstArea21View[FidoArea37].a;
          Num46 := FidoArea47;
          Temp70 := ZeroPad(Num40, 2)+' '+MonthAbbrevView[Num41]+' '+LongStr(Num42 mod 100)+'  '+ZeroPad(Num39, 2)+':'+
    ZeroPad(Num38, 2)+':'+ZeroPad(Num37, 2)+#0;
          move(Temp78.f, Temp68, 20);                                 { Copy the data to the destination. }
          Num45 := 4;
          {$I+}blockwrite(Temp76, Num50, 34, Num25); {$I-}
          Temp70 := PbSeArea419View+#0;
          {$I+}blockwrite(Temp76, Temp78.f, Value38, Num25); {$I-}
          Temp70 := CnstArea20View[FidoArea37]+#0;
          {$I+}blockwrite(Temp76, Temp78.f, Value38, Num25); {$I-}
          Temp70 := PbFiArea2+#0;
          {$I+}blockwrite(Temp76, Temp78.f, Value38, Num25); {$I-}
          CallArea4 := FidoArea49;
          FidoArea49 := 0;
          PbFiArea2 := TermKeysGetTermKeys9(FidoArea46View);
          FidoArea46View := CnstArea19View4[FidoArea37].a;
          FidoArea49 := 0;
          PbFiArea2 := PbFiArea2+' '+TermKeysGetTermKeys9(FidoArea46View);
          Temp70 := #1'INTL '+PbFiArea2+#13;
          FidoArea49 := CallArea4;
          {$I+}blockwrite(Temp76, Temp78.f, Value38, Num25); {$I-}
          FidoArea14 := 1;
          CallArea5 := -1;
          PbFiArea2 := TermKeysGetTermKeys9(CnstArea19View4[FidoArea37].a)+MenuFmtGetMenuFmt6+MenuFmtReadTime3;
          FidoArea14 := 0;
          for CallArea4 := 1 to ord(PbFiArea2Ch) do begin
            CallArea5 := UpdateCrc32(ord(PbFiArea2View[CallArea4]), CallArea5);
          end;
          PbFiArea2 := #1'MSGID: '+TermKeysGetTermKeys9(CnstArea19View4[FidoArea37].a)+' '+UpdateApmiApmo3(
  VideHelpGetVideHelp(CallArea5))+#13;
          {$I+}blockwrite(Temp76, HostArea11, ord(PbFiArea2Ch), Num25); {$I-}
          if CnstArea55View[FidoArea37].a<>0 then begin
            Temp70 := #1'FMPT '+LongStr(CnstArea55View[FidoArea37].a)+#13;
            {$I+}blockwrite(Temp76, Temp78.f, Value38, Num25); {$I-}
          end;
          if FidoArea49<>0 then begin
            Temp70 := #1'TOPT '+LongStr(FidoArea49)+#13;
            {$I+}blockwrite(Temp76, Temp78.f, Value38, Num25); {$I-}
          end;
          Temp71 := copy(FidoArea15, 1, 4);                           { Extract the required part of the string. }
          if copy(Temp71, 3, 2)='00' then begin
            delete(Temp71, 2, 3);
          end else if Temp79.f=48 then begin
            delete(Temp71, 4, 1);
          end;
          Temp70 := #1'PID TER '+Temp71;
          if SetuArea10=187 then begin
            Temp70 := Temp70+' +'+TrimRight(GetKeyTables(1, 1))+#13#10;
          end else begin
            Temp70 := Temp70+' -'+GetStrUtil13(KeysArea37, ptr(0, 666))+#13;
          end;
          {$I+}blockwrite(Temp76, Temp78.f, Value38, Num25); {$I-}
          {$I+}blockwrite(Temp76, PByte(Addr3)^, Num24, Num25); {$I-}
          Temp70 := #13#10+GetStrUtil14('½oš”'#22#6'(ÿÔ%N‰€', 25690, -1161950294)+' '+FidoArea15+#0;
          {$I+}blockwrite(Temp76, Temp78.f, Value38, Num25); {$I-}
          Temp70 := #0#0;
          {$I+}blockwrite(Temp76, Temp78.f, Value38, Num25); {$I-}
          {$I+}close(Temp76); {$I-}
          freemem(Addr3, Num24);                                      { Return the work area to the heap. }
          NodeListUpdateNodeList4(1);
          if Flag5 and ((NodeArea17Value<>0) and ((FidoArea27=0) and ConfirmChoice('Call system now ?', 0, 1))) then begin
            FidoMailAllocBufferDevice(CnstArea12View[Value36].a+Temp75, NodeArea17, PbSeArea418View, 0, 1, 0, 0,
  'Calling '+NodeArea18, char(Value37));
          end;
        end;
      end;
    end;
  end;


  { Call WriteColourAt and WriteAt. }
  procedure FidoMailUpdateFidoMail17; near;
  var
    Temp23: TByteArray1;  { temp23 }
    Temp80: TStr80;  { TermKeysGetTermKeys9 result }
    Value39: byte absolute Temp80;

  begin
    { Display the text with its screen attribute. }
    WriteColourAt(22, 0, UserArea27, PadRight(' '+HostArea51, ord(ScreenCols)-24));
    Temp80 := TermKeysGetTermKeys9(CnstArea19View4[FidoArea37].a);
    WriteAt(ord(ScreenCols)-Value39-3, 0, Temp80);
  end;


  { Update CallArea4, Temp81, FidoArea38 and call TermKeysUpdateTermKeys18. }
  procedure DrawFidoMailDial(Arg27: byte); near;
  var
    Temp19: TByteArray8;  { temp19 }
    Value16: byte;
    Value4: byte;
    Value40: byte;
    Value5: byte;
    Value41: byte;
    Temp20: TByteArray1;  { temp20 }
    Num12: word;
    Value42: byte;
    Temp81: TItems11 absolute Value16;

  begin
    Value41 := 0;
    for CallArea4 := 1 to 8 do begin
      if PbSeArea375View[CallArea4].a<>0 then begin
        Temp81[CallArea4] := UserArea60View[CallArea4].a;
      end else begin
        Temp81[CallArea4] := false;
      end;
    end;
    Value42 := 8;
    while not Temp81[Value42] and (Value42>1) do begin
      dec(Value42);
    end;
    Value16 := 0;
    Value4 := FidoArea38;
    FidoArea38 := 1;
    Value40 := 0;
    repeat
      if (Value16>0) and ((Value5<>0) and ((Value40+1<Value4) or (Value4=0))) then begin
        if Value16=Value42 then begin
          Num12 := DialArea44;
        end else begin
          Num12 := FidoArea34;
        end;
        TermKeysUpdateTermKeys18('Dial next system in    ');
        StartClock(8);                                                { Mark the start of the interval. }
        while (Num12>ElapsedSecs(8)) and not GetScreSave do begin
          WriteAt(23, 2, NumberField(Num12-ElapsedSecs(8), 3));
        end;
        if GetScreSave then begin
          LastKey := ScreSaveGetScreSave;
        end;
        CloseWindow;
      end;
      inc(Value16);
      while (Value16<9) and (not UserArea60View[Value16].a or (PbSeArea375View[Value16].a=0)) do begin
        inc(Value16);
      end;
      if Value16=9 then begin
        Value16 := 1;
        while (Value16<9) and (not UserArea60View[Value16].a or (PbSeArea375View[Value16].a=0)) do begin
          inc(Value16);
        end;
        inc(Value40);
      end;
      { Check the keyboard input. }
      if (Value16<9) and (((Value40<Value4) or (Value4=0)) and ((LastKey<>27) and Temp81[Value16])) then begin
        FileArea55Value := 0;
        Arg6 := Value16;
        if FidoArea16<>0 then begin
          PFields37(FidoArea32)^.f := PbSeArea375View3[Value16];
          PFields42(FidoArea32)^.f := UserArea57View[Value16].a;
        end;
        if FidoMailAllocBufferDevice(CnstArea12View[ord(UserArea57View[Value16].a)].a, PbSeArea375View3[Value16],
  CnstArea85View[Value16], 0, 1, 1, 0,
    'Calling '+CnstArea49View[Value16], CnstArea84View[Value16].a) then begin
          Temp81[Value16] := false;
          Value41 := 1;
        end;
        WinPickUpdateWinPick20;
      end;
      Value5 := 0;
      for CallArea4 := 1 to 8 do begin
        if Temp81[CallArea4] then begin
          Value5 := 1;
        end;
      end;
    { Check the keyboard input. }
    until (Value5=0) or ((LastKey=27) or ((Value40>=Value4) and (Value4<>0) or (Arg27=1) and (Value41<>0)));
    FidoArea38 := Value4;
  end;


  { Update FidoArea18, CallArea4, Arg6 and call TermKeysUpdateTermKeys19. }
  procedure ShowFidoMailDial; near;

  begin
    FidoArea18 := false;
    for CallArea4 := 2 to 8 do begin
      if PbSeArea375View[CallArea4].a<>0 then begin
        FidoArea18 := true;
      end;
    end;
    if not FidoArea18 then begin
      if PbSeArea379=0 then begin
        TermKeysUpdateTermKeys19('No primary Boss defined', 1);
        exit;
      end;
      Arg6 := 1;
      if FidoArea16<>0 then begin
        PFields37(FidoArea32)^.f := PbSeArea379View;
        PFields42(FidoArea32)^.f := FidoArea36;
      end;
      FileArea55Value := 0;
      FidoMailAllocBufferDevice(CnstArea12View[ord(UserArea57View[Arg6].a)].a, PbSeArea375View3[Arg6],
  CnstArea85View[Arg6], 0, 1, 1, PbSeArea377View[Arg6].a,
    'Calling '+CnstArea49View[Arg6], CnstArea84View[Arg6].a);
    end else begin
      WinPickUpdateWinPick17;
      { Save the screen for the dialogue. }
      OpenWindow(10, 2, char(63), char(13), UserArea26, UserArea28, 3, 1, UserArea27, ' Call Boss ');
      UserArea76 := UserArea28;
      WriteAt(2, 1, 'Auto Dial Connect    One Boss with several numbers ');
      WriteAt(2, 2, 'Auto Dial All        Connect to different Boss''s');
      for CallArea4 := 1 to 8 do begin
        if PbSeArea375View[CallArea4].a<>0 then begin
          WriteColourAt(2, CallArea4+1+1, SetuArea17, PadRight(CnstArea49View[CallArea4], 21)+
  PbSeArea375View3[CallArea4]);
          if UserArea60View[CallArea4].a then begin
            WriteColourAt(1, CallArea4+1+1, ModeArea37, FileArea29);
          end;
        end;
      end;
      UserArea76 := UserArea26;
      ProcessWindows(21, 1, 21, 10, ord(DialArea4));
      WriteAt(21, 0, ModeArea2);
      WriteAt(21, 11, ModeArea3);
      { Display the text with its screen attribute. }
      WriteColourAt(2, 11, UserArea27, ' '+FileArea29+' = Auto Dial ');
      WriteColourAt(25, 11, UserArea27, ' SPACE to toggle autodial ');
      repeat
        SetHelpTopic('POINTSYS.HLP', '^hCall Boss^n');
        ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
        SetuArea9 := 0;
        UserArea12 := 0;
        for CallArea4 := 1 to 8 do begin
          if UserArea60View[CallArea4].a and (PbSeArea375View[CallArea4].a<>0) then begin
            inc(UserArea12);
          end;
        end;
        if UserArea12=0 then begin
          ModeArea13 := 0;
          HostArea22 := 0;
        end;
        for CallArea4 := 1 to 8 do begin
          if PbSeArea375View[CallArea4].a=0 then begin
            CnstArea2View[CallArea4+1+1] := false;
          end;
        end;
        ModeArea := 1;
        ModeArea35 := 32;
        { Check the keyboard input. }
        LastKey := PickItem(1, 10, FidoArea41, ord(ModeArea38), 1, 20, 0);
        if (LastKey=32) and (FidoArea41>2) then begin
          UserArea60View[FidoArea41-1-1].a := not UserArea60View[FidoArea41-1-1].a;
          if UserArea60View[FidoArea41-1-1].a then begin
            WriteColourAt(1, FidoArea41, ModeArea37, FileArea29);
          end else begin
            WriteColourAt(1, FidoArea41, UserArea28, ' ');
          end;
        end;
      until (LastKey=27) or (LastKey=13);
      CloseWindow;
      WinPickUpdateWinPick18;
      if LastKey<>27 then begin                                       { Check the keyboard input. }
        Arg6 := FidoArea41-1-1;
        if Arg6<=0 then begin
          DrawFidoMailDial(FidoArea41);
        end else begin
          if FidoArea16<>0 then begin
            PFields37(FidoArea32)^.f := PbSeArea375View3[Arg6];
            PFields42(FidoArea32)^.f := UserArea57View[Arg6].a;
          end;
          FileArea55Value := 0;
          FidoMailAllocBufferDevice(CnstArea12View[ord(UserArea57View[Arg6].a)].a, PbSeArea375View3[Arg6],
  CnstArea85View[Arg6], 0, 1, 1, 0, 'Calling '+
    CnstArea49View[Arg6], CnstArea84View[Arg6].a);
        end;
      end;
    end;
  end;


  { Allocate storage for NodeArea9. }
  procedure FidoMailUpdateMail; near;

  begin
    if not TermKeysGetTermKeys22(1) then begin
      exit;
    end;
    { Save the screen for the dialogue. }
    OpenWindow(1, 1, ScreenCols, ScreenRows, char(0), char(0), 0, 0, char(0), '');
    WriteColourAt(1, ord(ScreenRows)-1, ProtArea12, RepeatChar(196, ord(ScreenCols)));
    HostCfgUpdateHostCfg5;
    CloseWindow;
  end;


begin
  MailFlags := 0;
  Value12 := 0;
  if TermKeysGetTermKeys22(3) then begin
    TermKeysUpdateTermKeys22;
    NodeListUpdateNodeList3(0);
    if FidoArea16=0 then begin
      PhoneUISetSize;
    end;
    if (PbSeArea373<>0) and (FidoArea16=0) then begin
      TermKeysUpdateTermKeys19('The cost-manager requires a phonebook that can be loaded', 1);
    end else if maxavail<30250 then begin
      TermKeysUpdateTermKeys19('Need more memory for point system', 1);
    end else begin
      if FidoArea16<>0 then begin
        Value11 := PFields44(FidoArea32)^.f;
        Letter := PFields42(FidoArea32)^.f;
      end;
      getmem(NodeArea9, 5250);                                        { Allocate the work area. }
      Flag := EngArea31;
      Flag2 := EngArea30;
      Flag3 := EngArea29;
      Value10 := FidoArea23;
      FidoArea23 := SetuArea36;
      TermEngGetTermEng11(FidoArea20, FidoArea21);
      OpenWindow(1, 1, ScreenCols, char(1), char(7), char(7), 0, 0, char(0), '');
      OpenWindow(1, 2, ScreenCols, char(ord(ScreenRows)-1), UserArea26, UserArea28, 3, 0, UserArea27, '');
      UserArea76 := UserArea26;
      WriteAt(0, 16, UserArea11+RepeatChar(ord(UserArea10), ord(ScreenCols)-1-1)+SmarArea3);
      ProcessWindows(20, 1, 20, 15, ord(DialArea4));
      WriteAt(20, 0, ModeArea2);
      WriteAt(20, 16, 'Á');
      WriteAt(21, 0, HostArea4);
      WriteAt(ord(ScreenCols)-1-1, 0, HostArea3);
      WriteAt(1, ord(ScreenRows)-3, PadRight(HostArea4+' V Log Passw F1-F12  Alt-F', ord(ScreenCols)-1-1));
      WriteAt(ord(ScreenCols)-50, ord(ScreenRows)-3, ' Space abort/redial  (A)dd time, Timeout in     '+HostArea3);
      FidoMailUpdateFidoMail17;
      ColourRect(2, ord(ScreenRows)-3, ord(ScreenCols)-3, ord(ScreenRows)-3, ord(EngArea50));
      PutCellAttr(3, ord(ScreenRows)-3, char(ProtArea11));
      PutCellAttr(13, ord(ScreenRows)-3, char(ProtArea11));
      ColourRect(15, ord(ScreenRows)-3, 21, ord(ScreenRows)-3, ProtArea11);
      ColourRect(23, ord(ScreenRows)-3, 27, ord(ScreenRows)-3, ProtArea11);
      ColourRect(ord(ScreenCols)-49, ord(ScreenRows)-3, ord(ScreenCols)-45, ord(ScreenRows)-3, ProtArea11);
      PutCellAttr(ord(ScreenCols)-28, ord(ScreenRows)-3, char(ProtArea11));
      { Display the text with its screen attribute. }
      WriteColourAt(21, 1, ProtArea10, PadRight('   Node                     Files        Size     Flags ', ord(
  ScreenCols)-22));
      UserArea76 := UserArea28;
      TermKeysUpdateTermKeys16(2, 1, 'C', 'Call Boss');
      TermKeysUpdateTermKeys16(2, 2, 'M', 'Call system');
      TermKeysUpdateTermKeys16(2, 3, 'A', 'Call All');
      TermKeysUpdateTermKeys16(2, 4, 'S', 'Send files');
      TermKeysUpdateTermKeys16(2, 5, 'R', 'File requests');
      TermKeysUpdateTermKeys16(2, 6, 'K', 'Kill mail');
      TermKeysUpdateTermKeys16(2, 7, 'T', 'Auto request');
      TermKeysUpdateTermKeys16(2, 8, 'Z', 'Zoom mail');
      TermKeysUpdateTermKeys16(2, 9, 'E', 'Main address');
      TermKeysUpdateTermKeys16(2, 10, 'N', 'Send message');
      TermKeysUpdateTermKeys16(2, 11, 'H', 'Change mail');
      TermKeysUpdateTermKeys16(2, 12, 'L', 'Mail editor');
      TermKeysUpdateTermKeys16(2, 13, 'I', 'Import');
      TermKeysUpdateTermKeys16(2, 14, 'X', 'Export');
      TermKeysUpdateTermKeys16(2, 15, 'O', 'Configuration');
      { Display the text with its screen attribute. }
      WriteColourAt(ord(ScreenCols)-12, 16, UserArea26, '´ BBSnext Ã');
      ColourRect(ord(ScreenCols)-11, 16, ord(ScreenCols)-3, 16, ord(EngArea50));
      PutCellAttr(ord(ScreenCols)-10, 16, char(ProtArea11));
      DrawNodeList(0);
      NodeListUpdateNodeList4(1);
      if Arg3<>0 then begin
        WaitTicks(100);
        FlushInBuffer(longint(EngArea8));
        TermEngClearBuffer;
        FileArea55Value := 0;
        if Arg5='/CALLALL' then begin
          if (StarArea12=1) or (SetuArea10<>187) then begin
            TermKeysUpdateTermKeys19('/CALLALL only available in PROFESSIONAL version', 1);
          end else begin
            FidoMailClearReset;
          end;
        end else if ArgView=0 then begin
          if Arg6=0 then begin
            if HostArea47 then begin
              DrawFidoMailDial(2);
            end else begin
              DrawFidoMailDial(1);
            end;
          end else begin
            FidoMailAllocBufferDevice(CnstArea12View[ord(UserArea57View[Arg6].a)].a, PbSeArea375View3[Arg6],
  CnstArea85View[Arg6], 0, 1, 1, 0, 'Calling '+
    CnstArea49View[Arg6], CnstArea84View[Arg6].a);
          end;
        end else if NodeListGetNodeList9(NodeArea17Value, PbSeArea418View, FidoArea44, PbSeArea419View, 0, Arg5,
  CnstArea19View[FidoArea37].a, Total3,
    Value8, Value9, Value12) then begin
          FidoMailAllocBufferDevice(CnstArea12View[Value8].a+Temp22, NodeArea17, PbSeArea418View, 0, 0, 0, Total3,
  'Calling '+NodeArea18, char(Value9));
        end;
      end else begin
        repeat
          EngArea31 := true;
          EngArea30 := false;
          EngArea29 := false;
          PbFiArea2 := 'CMASRKTZENHLIXO';
          move(HostArea11, HostArea27, ord(PbFiArea2Ch));             { Copy the data to the destination. }
          SetHelpTopic('POINTSYS.HLP', '');
          ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
          SetuArea13 := longint(@FidoMailGetFidoMail);
          TermEngGetTermEng11(FidoArea20, FidoArea21);
          ModeArea := 1;
          ModeArea35Count := 19726675;
          SetuArea15 := 19136598;
          SetuArea16 := 25559429;
          ModeArea36 := 5701921;
          for CallArea4 := 0 to 9 do begin
            CnstArea4View[CallArea4+10] := CallArea4+315;
          end;
          for CallArea4 := 0 to 9 do begin
            CnstArea4View[CallArea4+20] := CallArea4+350;
          end;
          FidoArea30 := 25821577;
          FidoArea31 := 4325656;
          SetuArea9 := 0;
          { Check the keyboard input. }
          LastKey := PickItem(1, 15, FidoArea40, ord(ModeArea38), 1, 19, 0);
          SetuArea13 := longint(@WinPickGetWinPick18);
          UserArea76 := SetuArea17;
          if LastKey<>27 then begin
            if LastKey=301 then begin
              ConfirmTermEng;
            end else if LastKey<>13 then begin
              case GetWinPick10(LastKey) of
                87: begin
                  ReportDialogsEditor(HostArea29+HostArea52);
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
                  ReportDialogsList(DialArea45, 1);
                  LastKey := 0;                                       { Check the keyboard input. }
                end;
                292: begin
                  TermKeysUpdateDirectory(SetuArea92, SwapMode);
                end;
                66: begin
                  FidoArea8 := not FidoArea8;
                  TermKeysUpdateTermKeys19('BBS-next is now: '+OnOff(FidoArea8), 1);
                end;
                350..359, 393..394, 315..324, 389..390: begin
                  if LastKey<=324 then begin                          { Check the keyboard input. }
                    inc(LastKey, 35);
                  end else if LastKey>=393 then begin
                    dec(LastKey, 33);
                  end else if LastKey>=389 then begin
                    dec(LastKey, 29);
                  end;
                  if CnstArea58View[LastKey-349].a<>0 then begin
                    if UpdateApmiApmo4(CnstArea58View3[LastKey-349])='@HELP' then begin
                      SetuArea5 := 0;
                      for CallArea4 := 2 to 18 do begin
                        SetuArea5View := SetuArea5View+ReadCellChar(ord(CallArea4Ch), FidoArea40);
                      end;
                      SetuArea5View := UpdateApmiApmo4(TrimRight(SetuArea5View))+'^';
                      SetupIntlUpdateSetupIntl15;
                    end else begin
                      FileArea54Value := 0;
                      FileArea55Value := 0;
                      NodeArea18Value := 0;
                      NodeArea20 := 0;
                      FileArea16 := 0;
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
              case FidoArea40 of
                1: begin
                  if StarArea12=1 then begin
                    ShowDialogsConfiguration;
                  end else begin
                    ShowFidoMailDial;
                  end;
                end;
                2: begin
                  if StarArea12=1 then begin
                    ShowDialogsConfiguration;
                  end else begin
                    FidoMailUpdateNumber;
                  end;
                end;
                3: begin
                  if (StarArea12=1) or (SetuArea10<>187) then begin
                    ShowDialogsConfiguration;
                  end else begin
                    FidoMailClearReset;
                  end;
                end;
                4: begin
                  FidoMailFindFileFiles;
                end;
                5: begin
                  FidoMailFindFileAddress;
                end;
                6: begin
                  NodeListSetFile;
                  NodeListUpdateNodeList4(1);
                end;
                7: begin
                  FidoMailUpdateFidoMail16;
                  NodeListUpdateNodeList4(1);
                end;
                8: begin
                  NodeListUpdateNodeList5;
                end;
                9: begin
                  if TermKeysGetTermKeys22(1) then begin
                    ModemEdUpdateAddress(FidoArea37, 1);
                    FidoMailUpdateFidoMail17;
                    NodeListUpdateNodeList4(1);
                  end;
                end;
                10: begin
                  FidoMailReadBlockMessage;
                end;
                11: begin
                  NodeListUpdateNodeList6(0);
                end;
                12: begin
                  FidoMailUpdateFidoMail12;
                  NodeListUpdateNodeList4(1);
                end;
                13: begin
                  if StarArea12=1 then begin
                    ShowDialogsConfiguration;
                  end else begin
                    RunExternalProgram('', HostArea55, 0, 0, 1);
                    WinPickUpdateWinPick20;
                    NodeListUpdateNodeList4(1);
                  end;
                end;
                14: begin
                  if StarArea12=1 then begin
                    ShowDialogsConfiguration;
                  end else begin
                    RunExternalProgram('', HostArea56, 0, 0, 1);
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
              if LastKey<>61166 then begin                            { Check the keyboard input. }
                LastKey := 0;
              end;
            end;
          end;
        until (LastKey=27) or ((LastKey=65535) or ((LastKey=301) or (LastKey=61166)));
      end;
      CloseWindow;
      CloseWindow;
      TermEngClearBuffer;
      FlushInBuffer(longint(EngArea8));
      freemem(NodeArea9, 5250);                                       { Return the work area to the heap. }
      if FidoArea16<>0 then begin
        PFields44(FidoArea32)^.f := Value11;
        PFields42(FidoArea32)^.f := Letter;
      end;
      EngArea31 := Flag;
      EngArea30 := Flag2;
      EngArea29 := Flag3;
      FidoArea23 := Value10;
      MailFlags := 1;
      if LastKey=61166 then begin                                     { Check the keyboard input. }
        LastKey := 0;
      end;
    end;
  end;
end;


{ Associate a path with Temp94. }
procedure FidoMailSetFile(var Arg6);
var
  Temp82: TStr13;  { argument to assign }
  Temp5: TByteArray30;  { argument to FindFirst }
  Temp83: TStr13;  { argument to EmsiLinkWriteLine }
  Addr: pointer;  { addr }
  Temp84: TByteArray26;  { argument to FindNext }
  Temp85: TByteArray256;  { temp85 }
  Temp86: TByteArray256;  { temp86 }
  Temp87: TByteArray256;  { temp87 }
  Temp88: TStr79;  { ApmiApmoGetApmiApmo6 result }
  Temp89: TStr79;  { UpdateApmiApmo4 result }
  Temp90: TByteArray1;  { temp90 }
  Temp91: TStr24;  { UpdateApmiApmo4 result }
  Temp92: TByteArray1;  { temp92 }
  Temp93: TStr24;  { UpdateApmiApmo4 result }
  Value43: byte;
  Value44: byte absolute Temp82;
  Temp94: text absolute Temp86;  { file used by FidoMailSetFile }
  Temp95: TFields39 absolute Temp86;
  Temp96: text absolute Temp87;  { file used by FidoMailSetFile }
  Temp97: text absolute Temp85;  { file used by FidoMailSetFile }
  Value45: byte absolute Temp88;
  Value46: byte absolute Temp93;
  Temp98: TFields26 absolute Temp93;
  Value47: byte absolute Temp89;
  Temp99: TFields26 absolute Temp89;
  Value48: byte absolute Temp91;
  Temp100: TFields26 absolute Temp91;
  Temp101: TFields39 absolute Temp85;

begin
  if DgroArea7=0 then begin
    FindFirst(HostArea50+'*.REQ', 32, Temp5);                         { Start the directory search. }
    while DosStatus=0 do begin
      if Value44=12 then begin
        assign(Temp94, HostArea50+Temp82);
        erase(Temp95);
        if ioresult=0 then begin
        end;
      end;
    end;
  end else begin
    assign(Temp96, HostArea29+HostArea72);                            { Associate the file with its DOS name. }
    reset(Temp96);
    if ioresult<>0 then begin
      EmsiLinkWriteLine('Okfile not found '+HostArea72);
    end else begin
      {$I+}close(Temp96); {$I-}
      assign(Temp97, StarArea19+'REQUEST.OUT');
      rewrite(Temp97);
      if ioresult=0 then begin
        FindFirst(HostArea50+'*.REQ', 32, Temp5);
        while DosStatus=0 do begin                                    { Check the DOS return code. }
          if Value44=12 then begin
            assign(Temp94, HostArea50+Temp82);
            reset(Temp94);
            if ioresult=0 then begin
              while not eof(Temp94) do begin
                readln(Temp94, Temp88);
                if Value45<>0 then begin
                  Temp88 := ApmiApmoGetApmiApmo6(UpdateApmiApmo4(Temp88));
                  RunTermEng3('Request: '+Temp88);
                  Temp93 := UpdateApmiApmo4(WordAt(Temp88, 2));
                  if (Value46<>0) and (Temp98.f=33) then begin
                    delete(Temp93, 1, 1);                             { Remove characters from the string. }
                  end;
                  Value43 := 0;
                  reset(Temp96);
                  while not eof(Temp96) and (Value43=0) do begin
                    readln(Temp96, Temp89);
                    if (Value47<>0) and (Temp99.f<>37) then begin
                      Temp89 := UpdateApmiApmo4(Temp89);
                      if Temp99.f=43 then begin
                        delete(Temp89, 1, 1);
                        writeln(Temp97, Temp89);                      { Finish the output line. }
                        EmsiLinkWriteLine('Always sending: '+Temp89);
                      end else if Temp99.f=64 then begin
                        delete(Temp89, 1, 1);
                        if WordAt(Temp88, 1)=WordAt(Temp89, 1) then begin
                          Temp91 := UpdateApmiApmo4(WordAt(Temp89, 3));
                          if (Value48<>0) and (Temp100.f=33) then begin
                            delete(Temp91, 1, 1);
                          end;
                          if Temp91<>Temp93 then begin
                            EmsiLinkWriteLine('Magic: Password error on '+WordAt(Temp89, 2));
                          end;
                          if (Temp93=Temp91) or (Value48=0) then begin
                            { Start the directory search. }
                            FindFirst(WordAt(Temp89, 2), 32, Temp84);
                            if DosStatus<>0 then begin
                              EmsiLinkWriteLine('Magic: File not found '+WordAt(Temp89, 2));
                            end else if Addr=nil then begin
                              EmsiLinkWriteLine('Magic: Zero filesize skipping '+WordAt(Temp89, 2));
                            end else begin
                              Value43 := 1;
                              while DosStatus=0 do begin
                                if Value48<>0 then begin
                                  EmsiLinkWriteLine('Magic: Password file '+Temp83);
                                end else begin
                                  EmsiLinkWriteLine('Magic: Found: '+Temp83);
                                end;
                                { Finish the output line. }
                                writeln(Temp97, ApmiApmoGetApmiApmo8(WordAt(Temp89, 2))+'\'+Temp83);
                                inc(word(Arg6));
                                FindNext(Temp84);
                              end;
                            end;
                          end;
                        end;
                      end else begin
                        Temp91 := UpdateApmiApmo4(WordAt(Temp89, 2));
                        FindFirst(AddBackslash(ApmiApmoGetApmiApmo8(WordAt(Temp89, 1)))+Temp88, 32, Temp84);
                        if DosStatus=3 then begin                     { Check the DOS return code. }
                          EmsiLinkWriteLine('Request path not found: '+AddBackslash(ApmiApmoGetApmiApmo8(WordAt(Temp89,
  1))));
                        end else begin
                          while (DosStatus=0) and (Value43=0) do begin
                            if Value48=0 then begin
                              EmsiLinkWriteLine('Found file: '+Temp83);
                            end else if Temp91<>Temp93 then begin
                              EmsiLinkWriteLine('File password error: '+Temp83);
                            end else if Value48<>0 then begin
                              EmsiLinkWriteLine('File password file: '+Temp83);
                            end;
                            if (Temp93=Temp91) or (Value48=0) then begin
                              { Check the DOS return code. }
                              if (DosStatus=0) and ((Addr<>nil) and ((pos('?', Temp88)=0) and (pos('*', Temp88)=0))) then
  begin
                                Value43 := 1;
                              end;
                              writeln(Temp97, AddBackslash(ApmiApmoGetApmiApmo8(WordAt(Temp89, 1)))+Temp83);
                              inc(word(Arg6));
                            end;
                            FindNext(Temp84);
                          end;
                        end;
                      end;
                    end;
                  end;
                  close(Temp96);                                      { Release the file handle. }
                end;
              end;
              close(Temp94);
              erase(Temp95);
              if ioresult=0 then begin
              end;
            end;
          end;
          FindNext(Temp5);
        end;
        close(Temp97);                                                { Release the file handle. }
        if ioresult<>0 then begin
          exit;
        end;
        if word(Arg6)=0 then begin
          erase(Temp101);
          if ioresult=0 then begin
          end;
        end;
      end;
    end;
  end;
end;


{ Associate a path with Temp106. }
procedure FidoMailClearError(var Arg6);
var
  Value49: byte;
  Temp102: TByteArray1;  { temp102 }
  Num13: word;
  Temp103: TByteArray26;  { argument to ClearError }
  Temp104: TByteArray256;  { temp104 }
  Temp105: TStr25 absolute Temp103;
  Temp106: text absolute Temp104;  { file used by FidoMailClearError }
  Temp107: TFields39 absolute Temp104;

begin
  Value49 := 6;
  FidoArea4 := 1;
  getmem(NodeArea9, 5250);                                            { Allocate the work area. }
  NodeListUpdateNodeList4(0);
  getmem(IemsArea3, 3072);
  getmem(FidoArea5, 2601);
  fillchar(PByte(FidoArea5)^, 2601, 0);
  if ClearError(Value49, FidoArea9, FidoArea10, Temp103) then begin
    if PByte(FidoArea5)^=0 then begin
      TStr20(Arg6) := 'Unknown';
    end else begin
      TStr20(Arg6) := PFields14(FidoArea5)^.f;
    end;
    Num13 := 0;
    if GetApCom3(longint(EngArea8)) then begin
      if FidoArea6<>0 then begin
        FidoArea12 := 40;
        FidoArea11 := 0;
      end;
      FidoMailUpdateFidoMail13(Value49);
      if FidoArea6<>0 then begin
        FidoArea12 := 364;
        FidoArea11 := 1;
      end;
    end;
    if LastKey<>27 then begin                                         { Check the keyboard input. }
      FidoMailSetFile(Num13);
      if HostArea101<>0 then begin
        if not RunExternalProgram('', HostArea101Text, 0, 0, 1) then begin
          TermKeysUpdateTermKeys19('Error After Receive program', 1);
        end;
        NodeListUpdateNodeList4(0);
      end;
      if GetApCom3(longint(EngArea8)) then begin
        FidoMailUpdateFidoMail14(Value49, 0, 1, Temp105);
      end;
    end;
    if Num13<>0 then begin
      assign(Temp106, StarArea19+'REQUEST.OUT');                      { Associate the file with its DOS name. }
      erase(Temp107);
      if ioresult=0 then begin
      end;
    end;
  end else begin
    TStr20(Arg6) := 'Handshake failed';
  end;
  if not FidoArea8 and GetApCom3(longint(EngArea8)) then begin
    ReportDialogsCarrier2(1);
  end;
  freemem(FidoArea5, 2601);                                           { Return the work area to the heap. }
  freemem(IemsArea3, 3072);
  freemem(NodeArea9, 5250);
  FidoArea4 := 1;
end;

end.
