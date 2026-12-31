{ Nodelist / outbound / PKT bundling. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit NodeList;
interface
uses Imports;
procedure NodeListUpdateNodeList3(Arg: byte);
function NodeListExpandPath(Arg: word): string;
function NodeListExpandPath2(Arg: TByteArray8): TStr79;
function NodeListExpandPath3(Arg: TByteArray8): TStr79;
procedure DrawNodeList(Arg: byte);
function ShowNodeList: char;
procedure NodeListUpdateNodeList4(Arg: byte);
function GetOpen(Arg3: string; Arg: string): byte;
function NodeListGetNodeList8(Arg10: word; Arg2: word; Arg3: byte; var Arg): boolean;
function GetNodeList2(var Arg12; var Arg13; var Arg14; var Arg15; Arg16: byte; Arg5: string; Arg6: word; var Arg8; var
  Arg10;
    var Arg3; var Arg): boolean;
procedure NodeListSetFile;
procedure NodeListUpdateNodeList5;
procedure NodeListUpdateNodeList6;
implementation

procedure NodeListUpdateNodeList3(Arg: byte);
var
  Letter: TByteArray1;
  Total: TByteArray17;
  Num: TByteArray128;
  Temp: longint;
  Value: byte;
  Temp2: TByteArray1;
  Value2: byte;
  Num2: TByteArray3;
  Temp3: TByteArray128;
  Temp4: TByteArray14;
  Addr: pointer;
  Total2: longint;
  Temp5: TByteArray22;
  Value3: byte;
  Temp6: TByteArray1;
  Temp7: TStr79;
  Temp8: TByteArray256;
  Temp9: string;
  Temp10: string;
  Addr2: pointer;
  Num3: word;
  Value4: byte;
  Temp11: TByteArray1;
  Total3: longint;
  Temp12: TByteArray2;
  Temp13: word;
  Temp14: word;
  Temp15: word;
  Num4: word;
  Num5: word;
  Num6: word;
  Total4: longint;
  Total5: longint;
  Value5: byte absolute Temp9;
  Temp16: text absolute Temp8;
  Temp17: TFields absolute Temp9;
  Temp18: TFields6 absolute Num;
  Temp19: TFields6 absolute Temp3;
  Temp20: TStr12 absolute Total;
  Temp21: TFields7 absolute Num;
  Value6: byte absolute Num3;
  Temp22: TFields4 absolute Total;
  Value7: byte absolute Temp7;
  Temp23: TStr12 absolute Total;
  Value8: byte absolute Num2;
  Temp24: TFields5 absolute Num2;
  Temp25: TFields8 absolute Temp3;

  procedure NodeListCloseClose2;

  begin
    Value5 := 0;
    while (Value5=0) and not eof(Temp16) do begin                     { Check for the end of the file. }
      Total3 := CostCompGetCostComp7(Temp8);
      readln(Temp16, Temp9);
      NodeArea7 := ioresult;
      if (Value5<>0) and (Temp17.f in [37, 59]) then begin
        Value5 := 0;
      end;
    end;
  end;


begin
  if maxavail<10000 then begin                                        { Check the largest free heap block. }
    exit;
  end;
  assign(Temp18, StarArea15+'TER-NODE.INC');
  assign(Temp19, StarArea15+'TER-NODE.IDX');
  Value3 := Arg;
  reset(Temp18, 17);
  if ioresult<>0 then begin
    Value3 := 1;
  end else begin
    Num3 := 0;
    for SetuArea12 := 1 to 8 do begin
      if CnstArea25View[SetuArea12].a and (CnstArea26View[SetuArea12].a<>0) then begin
        inc(Num3);
      end;
    end;
    if Num3=0 then begin
      {$I+}close(Temp18); {$I-}
      exit;
    end;
    {$I+}if Num3<>filesize(Temp18) then begin{$I-}
      Value3 := 1;
    end else begin
      Num3 := 0;
      {$I+}while not eof(Temp18) and ((Value3=0) and (Num3<=8)) do begin{$I-}
        inc(Num3);
        if CnstArea25View[Num3].a then begin
          read(Temp21, Temp20);
          if ioresult<>0 then begin                                   { Check the file operation. }
            Value3 := 1;
          end else begin
            FindFirst(TermKeysGetTermKeys24(Value6), 32, Temp5);
            if (DosStatus<>0) or (Temp22.f<>Total2) then begin
              Value3 := 1;
            end;
          end;
        end;
      end;
    end;
    {$I+}close(Temp18); {$I-}
  end;
  FindFirst(StarArea15+'TER-NODE.IDX', 32, Temp5);                    { Start the directory search. }
  if (DosStatus<>0) or (Addr=nil) then begin
    Value3 := 1;
  end;
  if Value3<>0 then begin
    OpenWindow(CentreCol-30, 2, char(CentreCol+30), char(23), ProtArea11, ProtArea12, 1, 0, ScrArea13,
  ' Compiling nodelists ');
    StartClock(6);
    erase(Temp18);
    if ioresult=0 then begin
    end;
    erase(Temp19);                                                    { Remove the file from disk. }
    if ioresult=0 then begin
    end;
    rewrite(Temp18, 17);
    if ioresult=0 then begin
      rewrite(Temp19, 10);
      if ioresult<>0 then begin
        {$I+}close(Temp18); {$I-}
      end else begin
        getmem(Addr2, 8192);
        Num4 := 0;
        Num5 := 0;
        Num6 := 0;
        Total4 := 0;
        for Num3 := 1 to 8 do begin
          Temp7 := TermKeysGetTermKeys24(Value6);
          if CnstArea25View[Num3].a and (Value7<>0) then begin
            assign(Temp16, Temp7);                                    { Associate the file with its DOS name. }
            {$I+}settextbuf(Temp16, PByte(Addr2)^, 8192); {$I-}
            reset(Temp16);
            if ioresult=0 then begin
              {$I+}writeln(StdOutput, #10#13' þ Compiling: ', Temp7); {$I-}
              Temp23 := FaxTablGetFaxTabl2(Temp7);
              FindFirst(Temp7, 32, Temp5);
              Temp22.f := Total2;
              {$I+}write(Temp21, Temp20); {$I-}
              Temp13 := 0;
              Temp14 := 0;
              Temp15 := 0;
              Value4 := 1;
              repeat
                NodeListCloseClose2;
                if (NodeArea7=0) and (Value5<>0) then begin
                  if Temp17.f=44 then begin
                    inc(Total4, 1);
                  end else begin
                    Temp10 := UpdateApmiApmo4(StrUtilGetStrUtil52(Temp9, 1));
                    if Temp10='ZONE' then begin
                      Value4 := 1;
                      Temp13 := LeadingNumber(StrUtilGetStrUtil52(Temp9, 2));
                      fillchar(Value8, 10, 0);                        { Initialise the work area. }
                      Value8 := 0;
                      Temp24.f := Temp13;
                      Value := Value6;
                      Temp := Total3;
                      {$I+}write(Temp25, Value8); {$I-}
                      inc(Num4);
                      fillchar(Value8, 10, 0);
                      Value8 := 2;
                      Temp24.f := Temp13;
                      Value := Value6;
                      Temp := Total3;
                      {$I+}write(Temp25, Value8); {$I-}
                      inc(Num6);
                      {$I+}writeln(StdOutput); {$I-}
                    end else if Temp10='REGION' then begin
                      Value4 := 1;
                      Temp14 := LeadingNumber(StrUtilGetStrUtil52(Temp9, 2));
                      fillchar(Value8, 10, 0);                        { Initialise the work area. }
                      Value8 := 1;
                      Temp24.f := Temp14;
                      Value := Value6;
                      Temp := Total3;
                      {$I+}write(Temp25, Value8); {$I-}
                      inc(Num5);
                    end else if Temp10='HOST' then begin
                      Value4 := 1;
                      Temp15 := LeadingNumber(StrUtilGetStrUtil52(Temp9, 2));
                      fillchar(Value8, 10, 0);                        { Initialise the work area. }
                      Value8 := 2;
                      Temp24.f := Temp15;
                      Value := Value6;
                      Temp := Total3;
                      {$I+}write(Temp25, Value8); {$I-}
                      inc(Num6);
                    end;
                    if Value4<>0 then begin
                      {$I+}write(StdOutput, #13' Zone: ', Temp13: 3, '   Region: ', Temp14: 4, '   Net: ', Temp15: 6);
  {$I-}
                      Value4 := 0;
                    end;
                  end;
                end;
                if GetScreSave then begin
                  LastKey := ScreSaveGetScreSave;                     { Check the keyboard input. }
                end;
                if (NodeArea7<>0) or (LastKey=27) then begin
                  Num3 := 8;
                end;
              {$I+}until eof(Temp16) or (LastKey=27); {$I-}
              close(Temp16);
              {$I+}writeln(StdOutput); {$I-}
            end else begin
              CnstArea25View[Num3].a := false;
              {$I+}writeln(StdOutput, #13#10' þ Cannot open '+Temp7+', disabling use'); {$I-}
            end;
          end;
        end;
        {$I+}writeln(StdOutput, #13#10' Totals: Zones: ', Num4, '  Regions: ', Num5, '  Nets: ', Num6, '  Nodes: ',
  Total4); {$I-}
        freemem(Addr2, 8192);                                         { Return the work area to the heap. }
        NodeArea7 := ioresult;
        close(Temp18);
        close(Temp19);
        Total5 := ElapsedSecs(6);
        if pointer(Total5)=nil then begin
          Total5 := 1;
        end;
        {$I+}writeln(StdOutput, chr(10), chr(32), Total5, ' seconds used. ', (Num4+(Num6+Total4+Num5)) div Total5,
    ' lines/second'); {$I-}
        ScanMenuFmt(500);
        WinPickUpdateWinPick20;
        LastKey := 0;                                                 { Check the keyboard input. }
        CloseWindow;
      end;
    end;
  end;
end;


function NodeListExpandPath(Arg: word): string;

begin
  if Arg=FidoArea19 then begin
    NodeListExpandPath := AddBackslash(FExpand(NodeArea10));
  end else begin
    { Extract the required part of the string. }
    NodeListExpandPath := AddBackslash(StripBackslash(FExpand(NodeArea10))+'.'+copy(VideHelpGetVideHelp2(Arg), 2, 3));
  end;
end;


function NodeListExpandPath2(Arg: TByteArray8): TStr79;
var
  Temp26: TStr79;
  ArgView: word absolute Arg;
  ArgView2: TFields9 absolute Arg;
  ArgView3: TFields10 absolute Arg;
  ArgView4: TFields11 absolute Arg;

begin
  if ArgView=FidoArea19 then begin
    Temp26 := AddBackslash(FExpand(NodeArea10));
  end else begin
    { Extract the required part of the string. }
    Temp26 := AddBackslash(StripBackslash(FExpand(NodeArea10))+'.'+copy(VideHelpGetVideHelp2(ArgView), 2, 3));
  end;
  Temp26 := Temp26+VideHelpGetVideHelp2(ArgView2.f)+VideHelpGetVideHelp2(ArgView3.f);
  if ArgView4.f<>0 then begin
    Temp26 := Temp26+'.PNT\0000'+VideHelpGetVideHelp2(ArgView4.f);
  end;
  Temp26 := Temp26+'.';
  NodeListExpandPath2 := Temp26;
end;


function NodeListExpandPath3(Arg: TByteArray8): TStr79;
var
  Temp26: TStr79;
  ArgView: word absolute Arg;
  ArgView2: TFields11 absolute Arg;
  ArgView3: TFields9 absolute Arg;
  ArgView4: TFields10 absolute Arg;

begin
  if ArgView=FidoArea19 then begin
    Temp26 := AddBackslash(FExpand(NodeArea10));
  end else begin
    { Extract the required part of the string. }
    Temp26 := AddBackslash(StripBackslash(FExpand(NodeArea10))+'.'+copy(VideHelpGetVideHelp2(ArgView), 2, 3));
  end;
  if ArgView2.f<>0 then begin
    Temp26 := Temp26+VideHelpGetVideHelp2(ArgView3.f)+VideHelpGetVideHelp2(ArgView4.f)+'.PNT\';
  end;
  NodeListExpandPath3 := Temp26;
end;


procedure DrawNodeList(Arg: byte);
var
  Letter: byte;
  Value9: byte;
  Value10: byte;

begin
  if Arg<>0 then begin
    Value10 := 0;
    Letter := ord(ScreenRows)-1-1;                                    { Allow for the current screen height. }
    Value9 := 2;
  end else begin
    Value10 := 1;
    Value9 := 21;
    Letter := 14;
    WindowsUpdateWindows43(char(21), char(2), char(ord(ScreenCols)-1-1), char(15), ProtArea12, 32);
  end;
  UserArea95 := ProtArea12;
  PbFiArea := NodeArea9;
  if Letter<PbFiArea then begin
    PbFiArea := Letter;
  end;
  for SetuArea12 := 1 to PbFiArea do begin
    if PFields13(NodeArea8)^.f[SetuArea12].a<>0 then begin
      WriteAt(Value9+1, Value10+SetuArea12, 'Manual');
    end else begin
      WriteAt(Value9, Value10+SetuArea12, NumberField(PItems2(NodeArea8)^[SetuArea12].a, 4)+':'+LongStr(PFields15(
  NodeArea8)^.f[SetuArea12].a)+'/'+
    LongStr(PFields16(NodeArea8)^.f[SetuArea12].a)+'.'+LongStr(PFields17(NodeArea8)^.f[SetuArea12].a));
    end;
    WriteAt(Value9+28, Value10+SetuArea12, NumberField(PFields18(NodeArea8)^.f[SetuArea12].a, 5));
    WriteAt(Value9+34, Value10+SetuArea12, StrUtilCopyText3(PFields20(NodeArea8)^.f[SetuArea12].a, 11));
    PbFiArea2 := 'úúúúúúú';
    if PFields21(NodeArea8)^.f[SetuArea12].a and NodeArea5=NodeArea5 then begin
      UserArea16 := chr(73);
    end;
    if PFields21(NodeArea8)^.f[SetuArea12].a and NodeArea4=NodeArea4 then begin
      ImpoArea2 := chr(82);
    end;
    if PFields21(NodeArea8)^.f[SetuArea12].a and NodeArea2=NodeArea2 then begin
      DgroArea186 := 67;
    end;
    if PFields21(NodeArea8)^.f[SetuArea12].a and NodeArea3=NodeArea3 then begin
      DgroArea187 := 72;
    end;
    if PFields21(NodeArea8)^.f[SetuArea12].a and NodeArea=NodeArea then begin
      DgroArea188 := chr(70);
    end;
    if PFields21(NodeArea8)^.f[SetuArea12].a and NodeMasks=NodeMasks then begin
      DgroArea189 := 68;
    end;
    { Extract the required part of the string. }
    if copy(PFields23(NodeArea8)^.f[SetuArea12].a, 2, 2)='UT' then begin
      DgroArea190 := 77;
    end;
    WriteAt(Value9+49, Value10+SetuArea12, PbFiArea2);
  end;
  if Arg=0 then begin
    if NodeArea9>14 then begin
      WriteColourAt(78, 15, ScrArea13, #25);
    end;
  end else if NodeArea9>ord(ScreenRows)-1-1 then begin
    WriteColourAt(58, ord(ScreenRows)-1-1, ScrArea13, #25);           { Display the text with its screen attribute. }
  end;
end;


function ShowNodeList: char;
var
  Value9: byte;
  Value10: byte;

begin
  ShowNodeList := chr(0);
  Value9 := 1;
  Value10 := NodeArea9;
  if Value10>14 then begin
    if Value10>ord(ScreenRows)-1-1 then begin                         { Allow for the current screen height. }
      Value10 := ord(ScreenRows)-1-1;
    end;
    UpdateWindows;
    OpenWindow(21, 1, ScreenCols, char(Value10+1+1), UserArea31, ScrArea13, 3, 0, HostArea11, '');
    DrawNodeList(1);
    SetuArea12 := PickItem(1, Value10, Value9, ord(UserArea34), 1, 0, 0);
    if SetuArea12<>27 then begin
      ShowNodeList := char(Value9);
    end;
    CloseWindow;
    UpdateWindows2;
  end else begin
    UpdateWindows;
    DrawNodeList(0);
    SetuArea12 := PickItem(2, Value10, Value9, ord(UserArea34), 21, 0, 0);
    if SetuArea12<>27 then begin
      ShowNodeList := char(Value9);
    end;
    UpdateWindows2;
  end;
end;


procedure NodeListUpdateNodeList4(Arg: byte);
var
  Temp27: TByteArray14;
  Total: longint;
  Temp28: TByteArray26;
  Temp29: TByteArray22;
  Num7: word;
  Temp30: TByteArray21 absolute Temp29;

  function NodeListCopyText(Arg17: TStr12): word;

  begin
    NodeListCopyText := UppercaseVideHelp(copy(Arg17, 1, 4));         { Extract the required part of the string. }
  end;


  function NodeListCopyText2(Arg17: TStr12): word;

  begin
    NodeListCopyText2 := UppercaseVideHelp(copy(Arg17, 5, 4));
  end;


  function GetNodeList(Arg17: TStr20): boolean;
  var
    Value11: byte;
    ArgView5: byte absolute Arg17;
    ArgView6: TByteArray21 absolute Arg17;

  begin
    for Value11 := 1 to ArgView5 do begin
      if not (ArgView6[Value11] in [48..57, 65..70, 97..102]) then begin
        GetNodeList := false;
        exit;
      end;
    end;
    GetNodeList := true;
  end;


  procedure RunNodeList(Arg18: TStr79; Arg17: word);
  var
    Temp31: TByteArray2;
    Value12: byte;
    Value13: byte;
    Num8: TStr9;
    Num9: longint;
    Num10: TByteArray4;
    Value14: byte;
    Temp32: TByteArray21;
    Temp33: TStr13;
    Total6: longint;
    Temp34: TByteArray26;
    Temp35: string;
    Value15: byte absolute Temp35;
    Temp36: TFields absolute Temp35;
    Value16: byte absolute Temp33;
    Value17: byte absolute Num8;

    procedure NodeListFindFile(Arg19: TStr12; Arg20: longint);
    var
      ArgView7: TFields26 absolute Arg19;

    begin
      if copy(Arg19, 10, 3)='REQ' then begin                          { Extract the required part of the string. }
        PFields20(NodeArea8)^.f[NodeArea9].a := Arg20;
        PFields21(NodeArea8)^.f[NodeArea9].a := NodeArea4;
        PFields24(NodeArea8)^.f[NodeArea9].a := 2;
        assign(PbFiArea18, NodeListExpandPath2(PItems5(NodeArea8)^[NodeArea9].a)+'REQ');
        reset(PbFiArea18);
        if ioresult=0 then begin
          {$I+}while not eof(PbFiArea18) do begin{$I-}
            {$I+}readln(PbFiArea18, FidoArea30); {$I-}
            inc(PFields18(NodeArea8)^.f[NodeArea9].a);
          end;
          close(PbFiArea18);                                          { Release the file handle. }
          NodeArea7 := ioresult;
        end;
      end else if copy(Arg19, 11, 2)='LO' then begin
        case ArgView7.f of
          73: begin
            PFields21(NodeArea8)^.f[NodeArea9].a := NodeArea5;
          end;
          67: begin
            PFields21(NodeArea8)^.f[NodeArea9].a := NodeArea2;
          end;
          72: begin
            PFields21(NodeArea8)^.f[NodeArea9].a := NodeArea3;
          end;
          68: begin
            PFields21(NodeArea8)^.f[NodeArea9].a := NodeMasks;
          end;
          70: begin
            PFields21(NodeArea8)^.f[NodeArea9].a := NodeArea;
          end;
        else
          PFields21(NodeArea8)^.f[NodeArea9].a := NodeArea2;
        end;
        if ArgView7.f=72 then begin
          PFields24(NodeArea8)^.f[NodeArea9].a := 3;
        end else begin
          PFields24(NodeArea8)^.f[NodeArea9].a := 1;
        end;
        { Associate the file with its DOS name. }
        assign(PbFiArea18, NodeListExpandPath2(PItems5(NodeArea8)^[NodeArea9].a)+copy(Arg19, 10, 3));
        reset(PbFiArea18);
        if ioresult=0 then begin
          {$I+}while not eof(PbFiArea18) do begin{$I-}
            {$I+}readln(PbFiArea18, Temp35); {$I-}
            if (Value15<>0) and (Temp36.f in [35, 94]) then begin
              delete(Temp35, 1, 1);
            end;
            FindFirst(Temp35, 32, Temp28);
            while DosStatus=0 do begin
              inc(PFields18(NodeArea8)^.f[NodeArea9].a);
              inc(PFields20(NodeArea8)^.f[NodeArea9].a, Total);
              FindNext(Temp28);                                       { Continue the directory search. }
            end;
          end;
          close(PbFiArea18);
          NodeArea7 := ioresult;
        end;
      end else if copy(Arg19, 11, 2)='UT' then begin
        PFields18(NodeArea8)^.f[NodeArea9].a := 1;
        PFields20(NodeArea8)^.f[NodeArea9].a := Arg20;
        case Value13 of
          73: begin
            PFields21(NodeArea8)^.f[NodeArea9].a := NodeArea5;
          end;
          67: begin
            PFields21(NodeArea8)^.f[NodeArea9].a := NodeArea2;
          end;
          72: begin
            PFields21(NodeArea8)^.f[NodeArea9].a := NodeArea3;
          end;
          68: begin
            PFields21(NodeArea8)^.f[NodeArea9].a := NodeMasks;
          end;
          70: begin
            PFields21(NodeArea8)^.f[NodeArea9].a := NodeArea;
          end;
        else
          PFields21(NodeArea8)^.f[NodeArea9].a := NodeArea2;
        end;
        if ArgView7.f=72 then begin
          PFields24(NodeArea8)^.f[NodeArea9].a := 3;
        end else begin
          PFields24(NodeArea8)^.f[NodeArea9].a := 0;
        end;
      end else begin
        dec(NodeArea9);
      end;
    end;


  begin
    Num7 := 0;
    FindFirst(Arg18+'*.*', 48, Temp32);                               { Start the directory search. }
    if DosStatus=3 then begin
      TermKeysUpdateTermKeys19('Outbound not found: '+Arg18, 1);
    end else if ((DosStatus=2) or (DosStatus=18)) and (Arg17<>FidoArea19) then begin
      rmdir(StripBackslash(Arg18));
      NodeArea7 := ioresult;
    end else begin
      while (DosStatus=0) and ((NodeArea9<250) and (LastKey<>27)) do begin
        if (Value14 and 16=16) and (copy(Num8, 9, 4)='.PNT') then begin
          inc(Num7);
          FindFirst(Arg18+Num8+'\*.*', 32, Temp34);                   { Start the directory search. }
          if (DosStatus=2) or (DosStatus=18) then begin
            rmdir(Arg18+Num8);
            NodeArea7 := ioresult;
          end else begin
            while (DosStatus=0) and ((NodeArea9<250) and (LastKey=0)) do begin
              if GetNodeList(copy(Num8, 1, 8)) and (Value16=12) then begin
                inc(NodeArea9);
                fillchar(PItems2(NodeArea8)^[NodeArea9].a, 21, 0);
                if Arg<>0 then begin
                  WriteAt(21, 2, NumberField(word(NodeArea9), 3));
                end;
                PItems2(NodeArea8)^[NodeArea9].a := Arg17;
                { Extract the required part of the string. }
                PFields23(NodeArea8)^.f[NodeArea9].a := copy(Temp33, 10, 3);
                PFields15(NodeArea8)^.f[NodeArea9].a := NodeListCopyText(Num8);
                PFields16(NodeArea8)^.f[NodeArea9].a := NodeListCopyText2(Num8);
                PFields17(NodeArea8)^.f[NodeArea9].a := NodeListCopyText2(Temp33);
                NodeListFindFile(Temp33, Total6);
              end;
              FindNext(Temp34);
              if GetScreSave then begin
                LastKey := ScreSaveGetScreSave;
              end;
            end;
          end;
        end else if GetNodeList(copy(Num8, 1, 8)) and (Value17=12) or (Arg17=FidoArea19) and ((copy(Num8, 1, 8)=
  'MANUMAIL')
    and (SetuArea10=187)) then begin
          inc(Num7);
          inc(NodeArea9);
          fillchar(PItems2(NodeArea8)^[NodeArea9].a, 21, 0);          { Initialise the work area. }
          if Arg<>0 then begin
            WriteAt(21, 2, NumberField(word(NodeArea9), 3));
          end;
          PItems2(NodeArea8)^[NodeArea9].a := Arg17;
          PFields23(NodeArea8)^.f[NodeArea9].a := copy(Num8, 10, 3);
          if copy(Num8, 1, 8)='MANUMAIL' then begin
            PFields13(NodeArea8)^.f[NodeArea9].a := 1;
          end else begin
            PFields15(NodeArea8)^.f[NodeArea9].a := NodeListCopyText(Num8);
            PFields16(NodeArea8)^.f[NodeArea9].a := NodeListCopyText2(Num8);
          end;
          NodeListFindFile(Num8, Num9);
        end;
        FindNext(Temp32);                                             { Continue the directory search. }
        if GetScreSave then begin
          LastKey := ScreSaveGetScreSave;
        end;
      end;
    end;
    if (Num7=0) and (Arg17<>FidoArea19) then begin
      rmdir(StripBackslash(Arg18));
      NodeArea7 := ioresult;
    end;
    DosStatus := 0;                                                   { Check the DOS return code. }
  end;


begin
  WinPickUpdateWinPick20;
  if Arg<>0 then begin
    TermKeysUpdateTermKeys18('Scanning outbound    ');
  end;
  NodeArea9 := 0;
  fillchar(PByte(NodeArea8)^, 5250, 0);                               { Initialise the work area. }
  FindFirst(NodeArea10+'*.*', 32, PbSeArea409);
  if DosStatus=3 then begin
    FaxTablGetFaxTabl6(NodeArea10);
  end;
  LastKey := 0;
  RunNodeList(NodeArea10, FidoArea19);
  if LastKey<>27 then begin
    PbFiArea2 := StripBackslash(FExpand(NodeArea10));
    FindFirst(PbFiArea2+'.*', 16, PbSeArea409);
    { Check the DOS return code. }
    while (DosStatus=0) and ((LastKey<>27) and (NodeArea9<250)) do begin
      CallArea4 := pos('.', HostArea53);
      if (CallArea4<>0) and (HostArea53View[CallArea4+1] in [48..57, 65..70]) and (HostArea53View[CallArea4+1+1] in
  [48..57, 65..70]) and (
    HostArea53View[CallArea4+3] in [48..57, 65..70]) then begin
        RunNodeList(AddBackslash(copy(PbFiArea2, 1, ord(PbFiArea2Ch)-CallArea4+1)+HostArea53), UppercaseVideHelp(copy(
  HostArea53, CallArea4+1, 3)));
      end;
      FindNext(PbSeArea409);
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;
      end;
    end;
  end;
  if NodeArea9>1 then begin
    for CallArea4 := 1 to NodeArea9-1 do begin
      for SetuArea12 := CallArea4+1 to NodeArea9 do begin
        if VideHelpGetVideHelp2(PItems2(NodeArea8)^[CallArea4].a)+VideHelpGetVideHelp2(PFields15(
  NodeArea8)^.f[CallArea4].a)+VideHelpGetVideHelp2(PFields16(NodeArea8)^.f[CallArea4].a)+
    VideHelpGetVideHelp2(PFields17(NodeArea8)^.f[CallArea4].a)>VideHelpGetVideHelp2(PItems2(NodeArea8)^[SetuArea12].a)+
  VideHelpGetVideHelp2(PFields15(NodeArea8)^.f[SetuArea12].a)+
    VideHelpGetVideHelp2(PFields16(NodeArea8)^.f[SetuArea12].a)+VideHelpGetVideHelp2(PFields17(
  NodeArea8)^.f[SetuArea12].a) then begin
          Temp30 := PItems6(NodeArea8)^[CallArea4];
          PItems6(NodeArea8)^[CallArea4] := PItems6(NodeArea8)^[SetuArea12];
          PItems6(NodeArea8)^[SetuArea12] := Temp30;
        end;
      end;
    end;
    for CallArea4 := 1 to NodeArea9-1 do begin
      for SetuArea12 := CallArea4+1 to NodeArea9 do begin
        if (PFields24(NodeArea8)^.f[CallArea4].a=2) and (PFields24(NodeArea8)^.f[SetuArea12].a<>2) then begin
          Temp30 := PItems6(NodeArea8)^[CallArea4];
          PItems6(NodeArea8)^[CallArea4] := PItems6(NodeArea8)^[SetuArea12];
          PItems6(NodeArea8)^[SetuArea12] := Temp30;
        end;
      end;
    end;
  end;
  if Arg<>0 then begin
    CloseWindow;
    DrawNodeList(0);
  end;
end;


function GetOpen(Arg3: string; Arg: string): byte;
var
  Temp37: TByteArray1;
  Temp38: TByteArray1;
  Num11: word;
  Temp39: TStr45;
  Temp40: TByteArray1;
  Temp41: TStr80;
  Temp42: TByteArray1;
  Temp43: TStr80;
  Num12: word;
  Temp44: TByteArray1;
  Temp45: TStr60;
  Temp46: TByteArray1;
  Temp47: TStr40;
  Value18: byte;
  Value19: byte;
  Total7: longint;
  Value20: byte absolute Temp37;
  Value21: byte absolute Temp39;
  Value22: byte absolute Temp45;
  Temp48: TByteArray46 absolute Temp39;

begin
  UpdateWindows;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-35, 11, char(CentreCol+34), char(24), ProtArea11, ProtArea12, 1, 0, ProtArea12, ' Found match ');
  UserArea95 := ProtArea12;
  WriteAt(11, 0, 'Â');
  WriteAt(2, 1, 'Address  ³');
  WriteAt(2, 2, 'Sysop    ³');
  WriteAt(2, 3, 'System   ³');
  WriteAt(2, 4, 'Location ³');
  WriteAt(2, 5, 'Number   ³');
  WriteAt(2, 6, 'Baud     ³');
  WriteAt(2, 7, 'Flags    ³');
  WriteAt(2, 8, 'Open     ³');
  WriteAt(0, 9, 'ÃÄÄÄÄÄÄÄÄÄÄÅ'+RepeatChar(196, 57)+'´');
  WriteAt(2, 10, 'Accept   ³');
  WriteAt(2, 11, 'Continue ³');
  WriteAt(2, 12, 'Exit     ³');
  WriteAt(11, 13, 'Á');
  UserArea95 := ScrArea13;
  WriteAt(13, 1, Arg3);
  WriteAt(13, 2, ReplaceChars(copy(StrUtilGetStrUtil52(Arg, 5), 1, 45), [95], 32));
  WriteAt(13, 3, ReplaceChars(copy(StrUtilGetStrUtil52(Arg, 3), 1, 45), [95], 32));
  { Extract the required part of the string. }
  Temp41 := ReplaceChars(copy(StrUtilGetStrUtil52(Arg, 4), 1, 45), [95], 32);
  Temp43 := copy(StrUtilGetStrUtil52(Arg, 6), 1, 4);
  if pos('-', Temp43)<>0 then begin
    Num12 := LeadingNumber(copy(Temp43, 1, pos('-', Temp43)-1));
    Temp43 := copy(GetCountry5(Num12), 1, 40);
    CallArea4 := pos('/', Temp43);
    if CallArea4<>0 then begin
      delete(Temp43, CallArea4, 255);
    end;
    Temp41 := Temp41+', '+Temp43;
  end;
  WriteAt(13, 4, copy(Temp41, 1, 55));
  WriteAt(13, 5, copy(StrUtilGetStrUtil52(Arg, 6), 1, 45));
  ColourRect(2, 10, 2, 12, ord(ScrArea13));
  ColourRect(11, 0, 11, 13, ord(ProtArea11));
  ColourRect(0, 9, 69, 9, ord(ProtArea11));
  Value20 := 8;
  if UpdateApmiApmo4(StrUtilGetStrUtil52(Arg, 1))='PVT' then begin
    Temp39 := '*PRIVATE* ';
  end else begin
    Value21 := 0;
  end;
  while (length(StrUtilGetStrUtil52(Arg, Value20))<>0) and (Value21<45) do begin
    Temp39 := Temp39+StrUtilGetStrUtil52(Arg, Value20)+' ';
    inc(Value20);
  end;
  WriteAt(13, 7, Temp39);
  Total7 := LeadingNumber(StrUtilGetStrUtil52(Arg, 7));
  { Locate the text in the string. }
  if (pos('H14 ', Temp39)<>0) or (pos('V32B ', Temp39)<>0) then begin
    Total7 := 14400;
  end;
  if pos('H16 ', Temp39)<>0 then begin
    Total7 := 16800;
  end;
  if (pos('V32T ', Temp39)<>0) or ((pos('PEP ', Temp39)<>0) or (pos('ZYX ', Temp39)<>0)) then begin
    Total7 := 19200;
  end;
  if (pos('V34 ', Temp39)<>0) or (pos('VFC ', Temp39)<>0) then begin
    Total7 := 28800;
  end;
  Temp45 := LongStr(Total7)+'; ';
  if pos('ISDNA ', Temp39)<>0 then begin                              { Locate the text in the string. }
    Temp45 := Temp45+'V.110 19200; ';
  end;
  if pos('ISDNB ', Temp39)<>0 then begin
    Temp45 := Temp45+'V.110 38400; ';
  end;
  if pos('ISDNC ', Temp39)<>0 then begin
    Temp45 := Temp45+'X.75 64000; ';
  end;
  WriteAt(13, 6, copy(Temp45, 1, 45));
  Temp39 := ' '+Temp39;
  Value22 := 0;
  if pos(' CM', Temp39)<>0 then begin                                 { Locate the text in the string. }
    Temp45 := '24 hours a day; ';
  end else begin
    Temp45 := 'Zone mail hour; ';
  end;
  if pos(' MO', Temp39)<>0 then begin
    Temp45 := Temp45+'No humans; ';
  end else begin
    Temp45 := Temp45+'Humans allowed; ';
  end;
  if pos(' T', Temp39)<>0 then begin                                  { Locate the text in the string. }
    Value18 := pos(' T', Temp39)+1+1;
    if (Value18+1<=Value21) and (Temp48[Value18] in [65..88, 97..122]) and (Temp48[Value18+1] in [65..88, 97..122]) then
    begin
      Value19 := ord(UpdateApmiApmo2(Temp48[Value18]))-65;
      Temp47 := ZeroPad(word(Value19), 2)+':';
      if Temp48[Value18] in [97..122] then begin
        Temp47 := Temp47+'30';
      end else begin
        Temp47 := Temp47+'00';
      end;
      Temp47 := Temp47+' - ';
      Value19 := ord(UpdateApmiApmo2(Temp48[Value18+1]))-65;
      Temp47 := Temp47+ZeroPad(word(Value19), 2)+':';
      if Temp48[Value18+1] in [97..122] then begin
        Temp47 := Temp47+'30';
      end else begin
        Temp47 := Temp47+'00';
      end;
      Temp45 := Temp45+'Open '+Temp47+'; ';
    end;
  end;
  WriteAt(13, 8, Temp45);
  Value20 := 1;
  UserArea18 := 65;
  ModeArea24 := 67;
  UserArea19 := 69;
  Num11 := PickItem(10, 3, Value20, ord(UserArea34), 1, 10, 0);
  CloseWindow;
  UpdateWindows2;
  if Num11=27 then begin
    GetOpen := 3;
    LastKey := 65535;                                                 { Check the keyboard input. }
  end else begin
    GetOpen := Value20;
  end;
end;


function NodeListGetNodeList8(Arg10: word; Arg2: word; Arg3: byte; var Arg): boolean;
var
  Value9: TByteArray1;
  Value23: longint;
  Value24: byte;
  Temp49: TByteArray1;
  Value25: byte;
  Temp50: TByteArray3;
  Temp51: TByteArray128;
  Addr3: pointer;
  Num: word;
  Num13: word;
  Value26: byte;
  Temp: TByteArray1;
  Value: byte;
  Temp2: TByteArray1;
  Num14: word;
  Num2: word;
  Temp52: TByteArray534;
  Value27: byte;
  Temp53: TFields6 absolute Temp51;
  Temp54: TByteArray10 absolute Temp50;
  Value28: byte absolute Temp50;
  Temp55: TFields5 absolute Temp50;

  procedure NodeListReadReset;

  begin
    inc(Num13);
    if (Num=0) or (Num13>=1024) then begin
      {$I+}blockread(Temp53, PByte(Addr3)^, 1024, Num); {$I-}
      Num13 := 1;
    end;
    Temp54 := PItems7(Addr3)^[Num13];
    {$I+}if (Num13=Num) and eof(Temp53) or (Num=0) then begin{$I-}
      Value26 := 1;
    end;
  end;


begin
  longint(Arg) := -1;
  NodeListGetNodeList8 := false;
  assign(Temp53, 'TER-NODE.IDX');                                     { Associate the file with its DOS name. }
  reset(Temp53, 10);
  if ioresult=0 then begin
    getmem(Addr3, 10240);
    Num13 := 0;
    Num := 0;
    Num14 := 0;
    Num2 := 0;
    Value := 0;
    Value26 := 0;
    while (Value=0) and (Value26=0) do begin
      NodeListReadReset;
      case Value28 of
        0: begin
          Num14 := Temp55.f;
          Num2 := Num14;
        end;
        1, 2: begin
          Num2 := Temp55.f;
        end;
      end;
      if (Num2<>0) and ((Num14=Arg10) and ((Num2=Arg2) and (Arg3=Value24))) then begin
        Value := 1;
      end;
    end;
    {$I+}close(Temp53); {$I-}
    freemem(Addr3, 10240);                                            { Return the work area to the heap. }
    if Value<>0 then begin
      longint(Arg) := Value23;
      NodeListGetNodeList8 := true;
    end;
  end;
end;


function GetNodeList2(var Arg12; var Arg13; var Arg14; var Arg15; Arg16: byte; Arg5: string; Arg6: word; var Arg8; var
  Arg10;
    var Arg3; var Arg): boolean;
var
  Temp56: TByteArray128;
  Addr4: pointer;
  Value29: byte;
  Value30: byte;
  Value31: byte;
  Temp57: TByteArray1;
  Total8: longint;
  Temp58: TFields6 absolute Temp56;
  Temp59: TFields41 absolute Temp56;
  ArgView8: byte absolute Arg5;
  ArgView9: TFields absolute Arg5;

  procedure NodeListClearClose(Arg21: TByteArray8; Arg17: TStr150);
  var
    Value32: byte;
    Value33: byte;
    ArgView10: TByteArray8 absolute Arg21;
    ArgView11: word absolute Arg21;
    ArgView12: TFields9 absolute Arg21;
    ArgView13: TFields10 absolute Arg21;
    ArgView14: TFields11 absolute Arg21;

  begin
    getmem(Addr4, 780);                                               { Allocate the work area. }
    assign(Temp58, StarArea14+'NOD');
    reset(Temp58, 780);
    if ioresult<>0 then begin
      rewrite(Temp58, 780);
      NodeArea7 := ioresult;
      fillchar(PByte(Addr4)^, 780, 0);
      PByteArray8(Addr4)^ := ArgView10;
      PFields27(Addr4)^.f := copy(Arg17, 1, 50);
      write(Temp59, PByteArray2(Addr4)^);
      NodeArea7 := ioresult;                                          { Check the file operation. }
      close(Temp58);
      NodeArea7 := ioresult;
    end else begin
      read(Temp59, PByteArray2(Addr4)^);
      if ioresult<>0 then begin
        fillchar(PByte(Addr4)^, 780, 0);
      end;
      close(Temp58);
      NodeArea7 := ioresult;
      Value33 := 0;
      for Value32 := 1 to 20 do begin
        if (PItems8(Addr4)^[Value32].a=ArgView11) and ((PFields29(Addr4)^.f[Value32].a=ArgView12.f) and ((PFields30(
    Addr4)^.f[Value32].a=ArgView13.f) and (PFields31(Addr4)^.f[Value32].a=ArgView14.f))) then begin
          Value33 := 1;
        end;
      end;
      if Value33=0 then begin
        for Value32 := 20 downto 2 do begin
          PItems9(Addr4)^[Value32].a := PItems9(Addr4)^[Value32-1].a;
          PFields34(Addr4)^.f[Value32].a := PFields34(Addr4)^.f[Value32-1].a;
        end;
        fillchar(PByte(Addr4)^, 39, 0);                               { Initialise the work area. }
        PByteArray8(Addr4)^ := ArgView10;
        PFields27(Addr4)^.f := copy(Arg17, 1, 30);
      end;
      rewrite(Temp58, 780);
      NodeArea7 := ioresult;
      write(Temp59, PByteArray2(Addr4)^);
      NodeArea7 := ioresult;
      close(Temp58);
      NodeArea7 := ioresult;
    end;
    freemem(Addr4, 780);                                              { Return the work area to the heap. }
  end;


  procedure NodeListCloseClose3(Arg17: byte);
  var
    Temp60: TByteArray1;
    Temp31: TStr80;
    Value12: byte;
    Value13: byte;
    Value34: byte;
    Value35: byte;
    Value36: byte;
    Temp61: TByteArray1;
    Total9: longint;
    Num8: word;
    Num15: word;
    Num9: word;
    Num16: word;
    Num10: word;
    Num17: word;
    Temp62: TByteArray1;
    Temp63: TStr30;
    Value37: byte absolute Temp31;

  begin
    FidoArea13 := 0;
    LastKey := 0;                                                     { Check the keyboard input. }
    HostArea6 := TermKeysGetTermKeys25(NodeArea15, Arg6);
    TStr80(Arg14) := NodeArea15;
    FileArea14 := FaxArea8;
    FaxArea8 := chr(192);
    Value12 := 1;
    Value13 := 0;
    repeat
      Temp31 := TermKeysGetTermKeys24(Value12);
      if CnstArea25View[Value12].a and (Value37<>0) then begin
        assign(PbFiArea18, Temp31);                                   { Associate the file with its DOS name. }
        {$I+}settextbuf(PbFiArea18, PbFiArea19, 4096); {$I-}
        reset(PbFiArea18);
        NodeArea7 := ioresult;
        if NodeArea7=0 then begin
          if (HostArea6<>0) and NodeListGetNodeList8(LeadingNumber(KeysArea21), LeadingNumber(KeysArea22), Value12,
  Total8) then begin
            CostCompGetCostComp5(PbFiArea18Value, Total8);
            KeysArea17 := KeysArea21;
            KeysArea18 := KeysArea22;
          end;
          { Save the screen for the dialogue. }
          OpenWindow(CentreCol-35, 1, char(CentreCol+34), char(10), ProtArea11, ProtArea12, 1, 0, ProtArea12,
  ' Searching ');
          WriteAt(2, 1, Temp31);
          GetFTime(PbFiArea18Value, Total9);
          UnpackTime(Total9, Num17);
          FindFirst(Temp31, 32, PbSeArea409);
          if pointer(NodeArea13)=nil then begin
            NodeArea13 := 1;
          end;
          WriteAt(2, 2, 'Size: '+NumberField(NodeArea13, 8)+'  Date/Time: '+ZeroPad(Num16, 2)+NodeArea6+
  MonthAbbrevView[Num10]+
    NodeArea6+LongStr(Num17)+' '+ZeroPad(Num9, 2)+MenuArea3+ZeroPad(Num15, 2)+MenuArea3+ZeroPad(Num8, 2));
          WriteAt(2, 4, 'Searching for: '+NodeArea15);
          WriteAt(5, 8, '% '+RepeatChar(176, 50));
          ImpoArea3 := 0;
          CallArea5 := 0;
          LastKey := 0;                                               { Check the keyboard input. }
          Value13 := 0;
          LastKey := 0;
          Value36 := 0;
          CallArea7 := 0;
          {$I+}while not eof(PbFiArea18) and ((LastKey<>27) and (Value13=0)) do begin{$I-}
            ReadTermKeys(0);
            Value35 := KeysArea16;
            if (CallArea5 mod 100=0) or (Value35<>Value36) then begin
              if GetScreSave then begin
                LastKey := ScreSaveGetScreSave;                       { Check the keyboard input. }
              end;
              if KeysArea16<>0 then begin
                WriteAt(2, 6, 'Point list   ('+LongStr(CallArea5)+')');
              end else begin
                WriteAt(2, 6, 'Raw nodelist ('+LongStr(CallArea5)+')');
              end;
              Temp63 := KeysArea17+':'+KeysArea18+'/'+KeysArea19;
              if KeysArea20<>'0' then begin
                Temp63 := Temp63+'.'+KeysArea20;
              end;
              WriteAt(30, 6, PadRight(copy(Temp63, 1, 25), 25));
              Value36 := Value35;
              CallArea6 := CostCompGetCostComp7(PbFiArea18Value);
              CallArea6 := CallArea6*100 div NodeArea13;
              if (CallArea6 div 2>CallArea7) and (CallArea6>0) then begin
                CallArea7 := CallArea6 div 2;
                WriteAt(7, 8, RepeatChar(177, CallArea7Value));
              end;
              WriteAt(2, 8, NumberField(CallArea6, 3));
            end;
            if PbFiArea2Ch<>#0 then begin
              if HostArea6<>0 then begin
                if (PbFiArea2Ch<>#0) and TermKeysGetTermKeys10 then begin
                  Value13 := 1;
                end;
              end else if pos(NodeArea15, UpdateApmiApmo4(PbFiArea2))<>0 then begin
                TStr80(Arg14) := KeysArea17+':'+KeysArea18+'/'+KeysArea19;
                if KeysArea20<>'0' then begin
                  TStr80(Arg14) := TStr80(Arg14)+'.'+KeysArea20;
                end;
                Value13 := 1;
              end;
              if (Value13<>0) and (Arg17<>0) then begin
                if KeysArea16<>0 then begin
                  WriteAt(2, 6, 'Point list   ('+LongStr(CallArea5)+')');
                end else begin
                  WriteAt(2, 6, 'Raw nodelist ('+LongStr(CallArea5)+')');
                end;
                CallArea4 := GetOpen(TStr80(Arg14), PbFiArea2);
                case CallArea4 of
                  1: begin
                    LastKey := 13;                                    { Check the keyboard input. }
                  end;
                  2: begin
                    Value13 := 0;
                  end;
                  3: begin
                    LastKey := 27;
                  end;
                end;
              end;
            end;
          end;
          close(PbFiArea18);                                          { Release the file handle. }
          NodeArea7 := ioresult;
          CloseWindow;
          if Value13<>0 then begin
            for CallArea4 := 1 to 16 do begin
              if CallArea4=16 then begin
                byte(Arg10) := NodeArea11;
              end else begin
                SetuArea12 := 8;
                while length(StrUtilGetStrUtil52(PbFiArea2, SetuArea12Value))<>0 do begin
                  { Locate the text in the string. }
                  if pos(CnstArea56View[CallArea4].a, UpdateApmiApmo4(StrUtilGetStrUtil52(PbFiArea2, SetuArea12Value)))>0
  then begin
                    char(Arg3) := CnstArea53View[CallArea4].a;
                    byte(Arg10) := CnstArea50View[CallArea4].a;
                    SetuArea12 := 50;
                    CallArea4 := 16;
                  end;
                  inc(SetuArea12);
                end;
              end;
            end;
            { Extract the required part of the string. }
            NodeArea15 := copy(ReplaceChars(StrUtilGetStrUtil52(PbFiArea2, 3), [95], 32), 1, 30);
            FidoArea29 := copy(ReplaceChars(StrUtilGetStrUtil52(PbFiArea2, 5), [95], 32), 1, 35);
            NodeArea17 := copy(ReplaceChars(StrUtilGetStrUtil52(PbFiArea2, 6), [95], 32), 1, 25);
            if TermKeysGetTermKeys7(NodeArea17, Value34) then begin
              delete(NodeArea17, 1, CnstArea87View[Value34].a);
              NodeArea17 := FidoArea23View[Value34]+NodeArea17;
              TStr25(Arg) := CnstArea88View[Value34];
            end else begin
              TStr25(Arg) := PbSeArea387;
              NodeArea17 := PbSeArea104+NodeArea17;
            end;
          end;
          if (ArgView8<>0) or (LastKey<>27) then begin                { Check the keyboard input. }
            ClearTermKeys(TStr80(Arg14), FidoArea31);
            NodeListClearClose(FidoArea31View2, NodeArea15);
            byte(Arg13) := 0;
            if TermKeysSetReset3(FidoArea23) then begin
              FidoArea9 := false;
              {$I+}while not eof(PbFiArea18) and not FidoArea9 do begin{$I-}
                {$I+}readln(PbFiArea18, NodeArea14); {$I-}
                if WordAt(UpdateApmiApmo4(NodeArea14), 1)='@MINBAUD' then begin
                  longint(Arg8) := LeadingNumber(WordAt(NodeArea14, 2));
                end else if (NodeArea14Value<>0) and not (ImpoArea13 in [37, 59]) and TermKeysGetTermKeys12(WordAt(
  NodeArea14, 1),
    FidoArea31View2) then begin
                  FidoArea9 := true;
                  { Extract the required part of the string. }
                  TStr80(Arg13) := copy(WordAt(NodeArea14, 2), 1, 25);
                  FidoArea13View := copy(WordAt(NodeArea14, 3), 1, 8);
                end;
              end;
              close(PbFiArea18);
              NodeArea7 := ioresult;
            end;
            GetNodeList2 := true;
            TStr80(Arg12) := NodeArea17;
          end;
        end else begin
          TermKeysUpdateTermKeys19('Error opening nodelist: '+Temp31, 1);
        end;
      end;
      inc(Value12);
    until (Value13<>0) or ((Value12>8) or (LastKey=27));              { Check the keyboard input. }
    if LastKey<>27 then begin
      if Value13=0 then begin
        TermKeysUpdateTermKeys19('Could not find system', 1);
        GetNodeList2 := false;
      end;
      LastKey := 0;
    end;
    FaxArea8 := FileArea14;
  end;


begin
  char(Arg3) := chr(255);
  byte(Arg10) := NodeArea11;
  longint(Arg8) := 0;
  GetNodeList2 := false;
  FidoArea12 := 0;
  byte(Arg) := 0;
  if (ArgView8<>0) and (ArgView9.f=255) then begin
    Value31 := 0;
    delete(Arg5, 1, 1);                                               { Remove characters from the string. }
  end;
  if ArgView8=0 then begin
    CallArea4 := 1;
    if NodeArea9=0 then begin
      CallArea4 := 2;
    end;
    UserArea18 := 79;
    ModeArea24 := 78;
    UserArea19 := 77;
    ModeArea25 := 76;
    FileArea14 := ShowDialogs5(' Destination ', '^'+LongStr(word(ord(ModeArea39)))+'O^'+LongStr(word(ord(UserArea32)))+
  'utbound',
    '^'+LongStr(word(ord(ModeArea39)))+'N^'+LongStr(word(ord(UserArea32)))+'odelist', '^'+LongStr(word(ord(ModeArea39)))+
    'M^'+LongStr(word(ord(UserArea32)))+'anual', '^'+LongStr(word(ord(ModeArea39)))+'L^'+LongStr(word(ord(UserArea32)))+
    'ast called', 5, ord(CallArea4Ch));
  end else begin
    NodeArea15 := Arg5;
    NodeListCloseClose3(0);
    FileArea14 := chr(5);
  end;
  case FileArea14 of
    #1: begin
      if NodeArea9>0 then begin
        FileArea14 := ShowNodeList;
        if FileArea14<>#0 then begin
          if PFields23(NodeArea8)^.f[ord(FileArea14)].a<>'MAN' then begin
            Arg6 := PItems2(NodeArea8)^[ord(FileArea14)].a;
            NodeArea15 := TermKeysGetTermKeys9(PItems5(NodeArea8)^[ord(FileArea14)].a);
            NodeListCloseClose3(1);
          end else begin
            FidoArea12 := 1;
          end;
        end;
      end else begin
        TermKeysUpdateTermKeys19('Nothing in outbound', 1);
      end;
    end;
    #2: begin
      UserArea6 := 1;
      SetuArea12 := TermKeysGetTermKeys30(FidoArea25, 'Node or searchstring', 25, SetuArea);
      NodeArea15 := FidoArea25;
      UserArea6 := 0;
      if (SetuArea12<>27) and (NodeArea15Value<>0) then begin
        NodeListCloseClose3(1);
      end;
      if LastKey=27 then begin                                        { Check the keyboard input. }
        GetNodeList2 := false;
      end;
    end;
    #3: begin
      if Arg16<>0 then begin
        KeysArea19Value := 0;
        byte(Arg13) := 0;
        SetuArea12 := TermKeysGetTermKeys30(NodeArea12, 'Number or Phone entry (P+num, P12,P14)', 40, SetuArea);
        NodeArea15 := NodeArea12;
        if (SetuArea12<>27) and (NodeArea15Value<>0) then begin
          if SetuArea10=187 then begin
            FidoArea12 := 1;
            if NodeArea16 in [80, 112] then begin
              if FidoArea8=0 then begin
                PhoneUISetSize;
              end;
              { Extract the required part of the string. }
              CallArea4 := LeadingNumber(copy(NodeArea15, 2, 255));
              if (CallArea4>=1) and (CallArea4<=PbFiArea3) then begin
                TStr80(Arg12) := PFields39(DialArea27View[CallArea4])^.f;
                TStr80(Arg13) := copy(PFields40(DialArea27View[CallArea4])^.f, 1, 8);
                if TermKeysGetTermKeys30(byte(Arg13), 'Password', 10, SetuArea)=13 then begin
                  GetNodeList2 := true;
                end;
              end else begin
                TermKeysUpdateTermKeys19('Not in phonebook', 1);
              end;
            end else begin
              TStr80(Arg12) := NodeArea15;
              GetNodeList2 := true;
            end;
          end else begin
            ShowDialogsConfiguration;
          end;
        end;
      end else if SetuArea10=187 then begin
        FidoArea12 := 1;
        GetNodeList2 := true;
      end else begin
        ShowDialogsConfiguration;
      end;
    end;
    #4: begin
      assign(Temp58, StarArea14+'NOD');                               { Associate the file with its DOS name. }
      reset(Temp58, 780);
      if ioresult<>0 then begin
        TermKeysUpdateTermKeys19('No numbers have been called', 1);
      end else begin
        getmem(Addr4, 780);
        read(Temp59, PByteArray2(Addr4)^);
        if ioresult<>0 then begin
          fillchar(PByte(Addr4)^, 780, 0);
        end;
        close(Temp58);                                                { Release the file handle. }
        NodeArea7 := ioresult;
        Value30 := 0;
        for Value29 := 1 to 20 do begin
          if (PItems8(Addr4)^[Value29].a=0) and ((PFields29(Addr4)^.f[Value29].a=0) and ((PFields30(Addr4)^.f[Value29].a=
  0) and (PFields31(
    Addr4)^.f[Value29].a=0))) then begin
            inc(Value30);
          end;
        end;
        if Value30=0 then begin
          TermKeysUpdateTermKeys19('No addresses to call', 1);
          freemem(Addr4, 780);                                        { Return the work area to the heap. }
        end else begin
          UpdateWindows;
          OpenWindow(CentreCol-30, 2, char(CentreCol+30), char(23), ProtArea11, ProtArea12, 3, 1, ProtArea12,
  ' Last called ');
          UserArea95 := ProtArea11;
          WindowsUpdateWindows44(34, 0, UserArea8+RepeatChar(ord(UserArea12), 20)+UserArea9);
          for Value29 := 1 to 20 do begin
            if not TermKeysGetTermKeys11(PItems9(Addr4)^[Value29].a) then begin
              WriteColourAt(2, Value29, ProtArea12, PFields34(Addr4)^.f[Value29].a);
              WriteColourAt(36, Value29, ScrArea13, TermKeysGetTermKeys9(PItems9(Addr4)^[Value29].a));
            end else begin
              CnstArea2View[Value29] := false;
            end;
          end;
          SetuArea9 := 0;
          UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
          Value29 := 1;
          { Check the keyboard input. }
          LastKey := PickItem(1, 20, Value29, ord(UserArea34), 1, 33, 0);
          CloseWindow;
          UpdateWindows2;
          if LastKey=13 then begin
            Arg6 := PItems8(Addr4)^[Value29].a;
            NodeArea15 := TermKeysGetTermKeys9(PItems9(Addr4)^[Value29].a);
            freemem(Addr4, 780);
            NodeListCloseClose3(1);
          end else begin
            freemem(Addr4, 780);
          end;
          if LastKey=27 then begin                                    { Check the keyboard input. }
            GetNodeList2 := false;
          end;
        end;
      end;
    end;
  end;
end;


procedure NodeListSetFile;
var
  Letter: char;
  Value9: boolean;

begin
  if NodeArea9>0 then begin
    Letter := chr(1);
    ModeArea := 1;
    ModeArea36 := 339;
    Letter := ShowNodeList;
    if Letter=#0 then begin
      exit;
    end;
    if PFields13(NodeArea8)^.f[ord(Letter)].a<>0 then begin
      PbFiArea2 := 'MANUAL';
    end else begin
      PbFiArea2 := TermKeysGetTermKeys9(PItems5(NodeArea8)^[ord(Letter)].a);
    end;
    if ConfirmChoice('Are you sure you want to kill entry '+PbFiArea2, 0, 1) then begin
      if PFields13(NodeArea8)^.f[ord(Letter)].a<>0 then begin
        { Associate the file with its DOS name. }
        assign(ImpoArea12, NodeArea10+'MANUMAIL.'+PFields23(NodeArea8)^.f[ord(Letter)].a);
        erase(ImpoArea12);
        NodeArea7 := ioresult;
      end else begin
      case PFields24(NodeArea8)^.f[ord(Letter)].a of
        0, 2: begin
          assign(ImpoArea12, NodeListExpandPath2(PItems5(NodeArea8)^[ord(Letter)].a)+PFields23(NodeArea8)^.f[ord(
  Letter)].a);
          erase(ImpoArea12);
          NodeArea7 := ioresult;
        end;
      else
        if PFields24(NodeArea8)^.f[ord(Letter)].a in [1, 3] then begin
          { Associate the file with its DOS name. }
          assign(PbFiArea18, NodeListExpandPath2(PItems5(NodeArea8)^[ord(Letter)].a)+PFields23(NodeArea8)^.f[ord(
  Letter)].a);
          reset(PbFiArea18);
          if ioresult=0 then begin
            while not eof(PbFiArea18) do begin
              readln(PbFiArea18, PbFiArea2);
              if (PbFiArea2Ch<>#0) and (UserArea16 in ['#', '^']) then begin
                Value9 := UserArea16='^';
                delete(PbFiArea2, 1, 1);
                if (pos('\', PbFiArea2)<>0) or (pos(':', PbFiArea2)<>0) then begin
                  assign(ImpoArea12, PbFiArea2);
                end else begin
                  { Associate the file with its DOS name. }
                  assign(ImpoArea12, NodeListExpandPath(PItems2(NodeArea8)^[ord(Letter)].a)+PbFiArea2);
                end;
                if not Value9 then begin
                  if ConfirmChoice('Truncate '+PbFiArea2, 0, 1) then begin
                    rewrite(ImpoArea12, 1);
                    close(ImpoArea12);
                    NodeArea7 := ioresult;
                  end;
                end else if ConfirmChoice('Delete '+PbFiArea2, 0, 1) then begin
                  erase(ImpoArea12);
                  NodeArea7 := ioresult;                              { Check the file operation. }
                end;
              end;
            end;
            close(PbFiArea18);
            assign(ImpoArea12, NodeListExpandPath2(PItems5(NodeArea8)^[ord(Letter)].a)+PFields23(NodeArea8)^.f[ord(
  Letter)].a);
            erase(ImpoArea12);
            NodeArea7 := ioresult;
          end else begin
            TermKeysUpdateTermKeys19('Could not open file', 1);
          end;
        end;
      end;
      end;
    end;
  end else begin
    TermKeysUpdateTermKeys19('Nothing in outbound', 1);
  end;
end;


procedure NodeListUpdateNodeList5;
var
  Letter: char;
  Value9: byte;
  Temp64: string;
  Temp65: longint;
  Value38: byte;
  Value39: byte;
  Temp66: TStr25;

  procedure NodeListWriteWrite;

  begin
    if Value9>ord(ScreenRows)-11 then begin                           { Allow for the current screen height. }
      Value9 := 0;
      UserArea95 := ModeArea39;
      {$I+}write(StdOutput, '   More (Y/n) '); {$I-}
      LastKey := GetWinPick10(ScreSaveGetScreSave);
      UserArea95 := UserArea33;
      {$I+}write(StdOutput, #13'              '#13); {$I-}
      if (LastKey=78) or (LastKey=27) then begin
        LastKey := 27;
      end else begin
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    end;
  end;


begin
  if NodeArea9>0 then begin
    Letter := ShowNodeList;
    if Letter<>#0 then begin
      { Save the screen for the dialogue. }
      OpenWindow(1, 1, ScreenCols, char(ord(ScreenRows)-1), UserArea31, UserArea32, 3, 0, HostArea11, ' Point system ');
      UserArea95 := UserArea33;
      if PFields13(NodeArea8)^.f[ord(Letter)].a<>0 then begin
        {$I+}writeln(StdOutput, ' Manual'); {$I-}
      end else begin
        {$I+}write(StdOutput, ' '+TermKeysGetTermKeys9(PItems5(NodeArea8)^[ord(Letter)].a)); {$I-}
        FileArea47 := 0;
        if GetNodeList2(NodeArea14Value, PbSeArea418, ProtArea53, FidoArea29, 0, LongStr(PFields15(NodeArea8)^.f[ord(
  Letter)].a)+'/'+LongStr(PFields16(
    NodeArea8)^.f[ord(Letter)].a), PItems2(NodeArea8)^[ord(Letter)].a, Temp65, Value38, Value39, Temp66) then begin
          {$I+}writeln(StdOutput, ', '+NodeArea15+', '+FidoArea29); {$I-}
          {$I+}writeln(StdOutput, ' Number: '''+NodeArea17+''', Password: '''+PbSeArea418+''''+' MinBaud: '+LongStr(
  Temp65)); {$I-}
          {$I+}write(StdOutput, ' Dial: '''+CnstArea12View[Value38].a+Temp66+''' + '''+NodeArea14+''' + '''+ModeArea41+
  ''''); {$I-}
        end;
        {$I+}writeln(StdOutput); {$I-}
        {$I+}writeln(StdOutput, ' Device: '+DeviDialGetError(Value39)); {$I-}
        {$I+}write(StdOutput, ' Country guess: '); {$I-}
        if pos(PbSeArea104, NodeArea17)=1 then begin                  { Locate the text in the string. }
          delete(NodeArea17, 1, PbSeArea104Value);
          CallArea4 := pos('-', NodeArea17);
          {$I+}writeln(StdOutput, GetCountry5(LeadingNumber(copy(NodeArea17, 1, CallArea4-1)))); {$I-}
        end else begin
          {$I+}writeln(StdOutput, GetCountry5(PbSeArea56)); {$I-}
        end;
        {$I+}writeln(StdOutput); {$I-}
      end;
      WriteColourAt(9, 6, ModeArea39, 'Size  Filename');
      UpdateOpCrt9(2, 8, ord(ScreenCols)-1, ord(ScreenRows)-1-1);
      UpdateOpCrt5(1, 1);
      { Extract the required part of the string. }
      if copy(PFields23(NodeArea8)^.f[ord(Letter)].a, 2, 2)='UT' then begin
        UserArea95 := UserArea32;
        FindFirst(NodeListExpandPath2(PItems5(NodeArea8)^[ord(Letter)].a)+PFields23(NodeArea8)^.f[ord(Letter)].a, 32,
  PbSeArea409);
        {$I+}writeln(StdOutput, StrUtilCopyText3(NodeArea13, 12)+'  '+NodeListExpandPath2(PItems5(NodeArea8)^[ord(
  Letter)].a)+PFields23(NodeArea8)^.f[ord(
    Letter)].a); {$I-}
        CallArea4 := ord(ShowDialogs2('Inspect file', 'PKTVIEW', 'External viewer', 'Countries', 0, 1));
        if CallArea4=1 then begin
          PktViewUpdatePktView2(NodeListExpandPath2(PItems5(NodeArea8)^[ord(Letter)].a)+PFields23(NodeArea8)^.f[ord(
  Letter)].a+ImpoArea3Text);
        end else if CallArea4=2 then begin
          if ReportDialogsList(NodeListExpandPath2(PItems5(NodeArea8)^[ord(Letter)].a)+PFields23(NodeArea8)^.f[ord(
  Letter)].a, 0) then begin
          end;
        end else if CallArea4=3 then begin
          RunDialogs2;
        end;
      end else begin
        UserArea95 := UserArea32;
        if PFields13(NodeArea8)^.f[ord(Letter)].a<>0 then begin
          ImpoArea3Text := NodeListExpandPath(FidoArea19)+'MANUMAIL.'+PFields23(NodeArea8)^.f[ord(Letter)].a;
        end else begin
          ImpoArea3Text := NodeListExpandPath2(PItems5(NodeArea8)^[ord(Letter)].a)+PFields23(NodeArea8)^.f[ord(Letter)].a;
        end;
        FindFirst(ImpoArea3Text, 32, PbSeArea409);                    { Start the directory search. }
        {$I+}writeln(StdOutput, StrUtilCopyText3(NodeArea13, 12)+'  '+ImpoArea3Text); {$I-}
        UserArea95 := UserArea33;
        assign(PbFiArea18, ImpoArea3Text);
        reset(PbFiArea18);
        if ioresult=0 then begin
          LastKey := 0;
          Value9 := 0;
          while not eof(PbFiArea18) and (LastKey=0) do begin
            readln(PbFiArea18, PbFiArea2);
            if PFields24(NodeArea8)^.f[ord(Letter)].a=2 then begin
              writeln(StdOutput, '              '+PbFiArea2);         { Finish the output line. }
              inc(Value9);
              NodeListWriteWrite;
            end else begin
              SetuArea12 := 0;
              if UserArea16='#' then begin
                SetuArea12 := 1;
              end else if UserArea16='^' then begin
                SetuArea12 := 2;
              end;
              if SetuArea12>0 then begin
                delete(PbFiArea2, 1, 1);                              { Remove characters from the string. }
              end;
              FindFirst(PbFiArea2, 32, PbSeArea409);
              while DosStatus=0 do begin
                write(StdOutput, StrUtilCopyText3(NodeArea13, 12)+'  '+AddBackslash(ApmiApmoGetApmiApmo8(PbFiArea2))+
  HostArea53+' ');
                if SetuArea12=1 then begin
                  writeln(StdOutput, '(Truncate)');
                end else if SetuArea12=2 then begin
                  writeln(StdOutput, '(Delete)');
                end else begin
                  writeln(StdOutput);                                 { Finish the output line. }
                end;
                FindNext(PbSeArea409);
                inc(Value9);
                NodeListWriteWrite;
              end;
            end;
          end;
          close(PbFiArea18);
          NodeArea7 := ioresult;
          if PFields24(NodeArea8)^.f[ord(Letter)].a<>2 then begin
            UserArea95 := ModeArea39;
            {$I+}writeln(StdOutput, StrUtilCopyText3(PFields20(NodeArea8)^.f[ord(Letter)].a, 12)+'  Total'); {$I-}
          end;
          LastKey := ScreSaveGetScreSave;                             { Check the keyboard input. }
          CallArea4 := ord(ShowDialogs2('Inspect file', 'Edit file', 'Countries', 'Exit', 0, 1));
          if CallArea4=2 then begin
            RunDialogs2;
          end else if CallArea4=1 then begin
            assign(PbFiArea18, ImpoArea3Text);
            assign(FidoArea28, copy(ImpoArea3Text, 1, ImpoArea3-1)+'$');
            reset(PbFiArea18);
            rewrite(FidoArea28);
            writeln(FidoArea28, '; Terminate request notes');
            if PFields24(NodeArea8)^.f[ord(Letter)].a=2 then begin
              { Finish the output line. }
              writeln(FidoArea28, '; If the file requires a password: SECRET.ZIP !password');
            end else begin
              writeln(FidoArea28, '; A ''^''/''#'' before the filename means delete/zero file after it has been sent');
            end;
            writeln(FidoArea28, '; All blank lines and lines starting with a '';'' are removed');
            writeln(FidoArea28, chr(59));
            while not eof(PbFiArea18) do begin
              readln(PbFiArea18, Temp64);
              writeln(FidoArea28, Temp64);
            end;
            close(PbFiArea18);                                        { Release the file handle. }
            close(FidoArea28);
            erase(PbFiArea18View);
            rename(FidoArea28View, ImpoArea3Text);
            NodeArea7 := ioresult;
            if ReportDialogsEditor(ImpoArea3Text) then begin
            end;
            DialogsAssignFile(ImpoArea3Text, char(59));
          end;
        end else begin
          UserArea95 := char(ord(ModeArea39) or 128);
          {$I+}writeln(StdOutput, ' Could not open file'); {$I-}
          LastKey := ScreSaveGetScreSave;                             { Check the keyboard input. }
        end;
      end;
      WinPickUpdateWinPick20;
      CloseWindow;
      NodeListUpdateNodeList4(1);
    end;
  end else begin
    TermKeysUpdateTermKeys19('Nothing in outbound', 1);
  end;
end;


procedure NodeListUpdateNodeList6;
var
  Temp67: TByteArray4;
  Letter2: char;
  Value23: byte;
  Temp65: string;
  Temp4: TByteArray36;

  function NodeListSetMail(Arg21: TStr79; Arg17: TStr79): boolean;
  var
    Temp68: TByteArray128;
    Temp69: TByteArray128;
    Temp70: TByteArray2;
    Num18: word;
    ArgView5: byte absolute Arg17;
    Temp71: TFields6 absolute Temp68;
    Temp72: TFields6 absolute Temp69;

  begin
    NodeListSetMail := false;
    FindFirst(Arg17, 32, PbSeArea409);                                { Start the directory search. }
    if DosStatus=0 then begin
      NodeListSetMail := true;
      if copy(Arg17, ArgView5-1, 2)='UT' then begin
        if ConfirmChoice('Merge bundles ?', 0, 1) then begin
          assign(Temp71, Arg17);
          assign(Temp72, Arg21);
          reset(Temp71, 1);
          reset(Temp72, 1);
          seek(Temp71, filesize(Temp71)-2);
          seek(Temp72, 58);                                           { Position the file before the next transfer. }
          repeat
            blockread(Temp72, PbFiArea19, 4096, Num18);
            blockwrite(Temp71, PbFiArea19, Num18);
          until Num18<>4096;
          close(Temp71);
          close(Temp72);
          erase(Temp72);
          NodeArea7 := ioresult;
        end;
      end else if ConfirmChoice('Mail allready exist for this node, append to end of that ?', 0, 1) then begin
        assign(PbFiArea18, Arg17);                                    { Associate the file with its DOS name. }
        append(PbFiArea18);
        NodeArea7 := ioresult;
        if NodeArea7=0 then begin
          assign(FidoArea28, Arg21);
          reset(FidoArea28);
          if ioresult=0 then begin
            while not eof(FidoArea28) do begin
              readln(FidoArea28, Temp65);
              writeln(PbFiArea18, Temp65);
            end;
            close(FidoArea28);                                        { Release the file handle. }
            erase(FidoArea28View);
          end;
          close(PbFiArea18);
          NodeArea7 := ioresult;
        end else begin
          TermKeysUpdateTermKeys19('Could not append : '+FormatDialogsError(NodeArea7), 1);
        end;
      end;
    end;
  end;


begin
  if NodeArea9<>0 then begin
    Letter2 := ShowNodeList;
    if Letter2<>#0 then begin
      Value23 := 0;
      if PFields24(NodeArea8)^.f[ord(Letter2)].a=2 then begin
        Value23 := 2;
      end else begin
        Value23 := ShowDialogs('Change outbound mail for '+TermKeysGetTermKeys9(PItems5(NodeArea8)^[ord(Letter2)].a),
  'Change status',
    'Change destination', 0, 1);
      end;
      if Value23<>0 then begin
        case Value23 of
          1: begin
            if PFields43(NodeArea8)^.f[ord(Letter2)].a=85 then begin
              ImpoArea3Text := 'UT';
            end else begin
              ImpoArea3Text := 'LO';
            end;
            if PFields44(NodeArea8)^.f[ord(Letter2)].a=67 then begin
              CallArea4 := 2;
            end else begin
              CallArea4 := 1;
            end;
            CallArea4 := ShowDialogs('Change status to what ?            ', 'Crash (.C'+ImpoArea3Text+
  ' = Send mail/files)',
    'Hold  (.H'+ImpoArea3Text+' = Do not send mail/files)', 0, ord(CallArea4Ch));
            if CallArea4<>0 then begin
              PbFiArea2 := NodeListExpandPath2(PItems5(NodeArea8)^[ord(Letter2)].a);
              if CallArea4=1 then begin
                PbFiArea2 := PbFiArea2+'C'+ImpoArea3Text;
              end else begin
                PbFiArea2 := PbFiArea2+'H'+ImpoArea3Text;
              end;
              if not NodeListSetMail(NodeListExpandPath2(PItems5(NodeArea8)^[ord(Letter2)].a)+PFields23(NodeArea8)^.f[ord(
  Letter2)].a, PbFiArea2) then begin
                { Associate the file with its DOS name. }
                assign(PbFiArea18, NodeListExpandPath2(PItems5(NodeArea8)^[ord(Letter2)].a)+PFields23(NodeArea8)^.f[ord(
  Letter2)].a);
                rename(PbFiArea18View, PbFiArea2);
                NodeArea7 := ioresult;
                if NodeArea7<>0 then begin
                  TermKeysUpdateTermKeys19(FormatDialogsError(NodeArea7), 1);
                end;
              end;
            end;
          end;
          2: begin
            if PFields24(NodeArea8)^.f[ord(Letter2)].a=2 then begin
              if PFields13(NodeArea8)^.f[ord(Letter2)].a<>0 then begin
                if not ConfirmChoice('Change destination for MANUAL request', 0, 1) then begin
                  exit;
                end;
              end else if not ConfirmChoice('Change destination for '+TermKeysGetTermKeys9(PItems5(NodeArea8)^[ord(
  Letter2)].a), 0, 1) then begin
                exit;
              end;
            end;
            FidoArea9 := GetNodeList2(NodeArea14Value, PbSeArea418, ProtArea53, FidoArea29, 0, '',
  CnstArea19View[FidoArea22].a, Temp67, InfoArea3, SessArea9, Temp4);
            ClearTermKeys(WordAt(ProtArea53View, 1), FidoArea31);
            if (PItems2(NodeArea8)^[ord(Letter2)].a<>FidoArea31) or ((PFields15(NodeArea8)^.f[ord(
  Letter2)].a<>FidoArea32) or ((PFields16(NodeArea8)^.f[ord(
    Letter2)].a<>FidoArea33) or ((PFields17(NodeArea8)^.f[ord(Letter2)].a<>FidoArea34) or (FidoArea12<>0)))) then begin
              if not FidoArea9 and not TermKeysGetTermKeys11(FidoArea31View2) then begin
                FidoArea9 := ConfirmChoice('Change anyway to '+TermKeysGetTermKeys9(FidoArea31View2)+' ?', 0, 0);
              end;
              if FidoArea9 then begin
                if FidoArea12<>0 then begin
                  PbFiArea2 := 'MANUMAIL.'+PFields23(NodeArea8)^.f[ord(Letter2)].a;
                  FidoArea31 := FidoArea19;
                end else begin
                  PbFiArea2 := VideHelpGetVideHelp2(FidoArea32)+VideHelpGetVideHelp2(FidoArea33)+'.'+PFields23(
  NodeArea8)^.f[ord(Letter2)].a;
                end;
                if not NodeListSetMail(NodeListExpandPath2(PItems5(NodeArea8)^[ord(Letter2)].a)+PFields23(
  NodeArea8)^.f[ord(Letter2)].a, NodeListExpandPath3(FidoArea31View2)+
    PbFiArea2) then begin
                  { Start the directory search. }
                  FindFirst(NodeListExpandPath(FidoArea31)+'*.*', 32, PbSeArea409);
                  if DosStatus=3 then begin
                    FaxTablGetFaxTabl6(NodeListExpandPath(FidoArea31));
                  end;
                  if PFields13(NodeArea8)^.f[ord(Letter2)].a<>0 then begin
                    assign(ImpoArea12, NodeListExpandPath(FidoArea31)+'MANUMAIL.'+PFields23(NodeArea8)^.f[ord(
  Letter2)].a);
                  end else begin
                    assign(ImpoArea12, NodeListExpandPath2(PItems5(NodeArea8)^[ord(Letter2)].a)+PFields23(
  NodeArea8)^.f[ord(Letter2)].a);
                  end;
                  rename(ImpoArea12, NodeListExpandPath(FidoArea31)+PbFiArea2);
                  NodeArea7 := ioresult;                              { Check the file operation. }
                  if NodeArea7<>0 then begin
                    TermKeysUpdateTermKeys19(FormatDialogsError(NodeArea7), 1);
                  end;
                end;
              end;
            end;
          end;
        end;
        NodeListUpdateNodeList4(1);
      end;
    end;
  end;
end;

end.
