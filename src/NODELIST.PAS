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
function NodeListGetNodeList9(var Arg13; var Arg14; var Arg15; var Arg12; Arg16: byte; Arg5: string; Arg6: word; var Arg8;
  var Arg10;
    var Arg3; var Arg): boolean;
procedure NodeListSetFile;
procedure NodeListUpdateNodeList5;
procedure NodeListUpdateNodeList6(Arg: word);
implementation

{ Write "Zone:" and other text. }
procedure NodeListUpdateNodeList3(Arg: byte);
var
  Letter: TByteArray1;  { letter }
  Total: TByteArray17;  { total }
  Num: TByteArray128;
  Temp: longint;  { temp }
  Value: byte;
  Temp2: TByteArray1;  { temp2 }
  Value2: byte;
  Num2: TByteArray3;
  Temp3: TByteArray128;  { temp3 }
  Temp4: TByteArray14;  { temp4 }
  Addr: pointer;  { addr }
  Total2: longint;  { total2 }
  Temp5: TByteArray22;  { temp5 }
  Value3: byte;
  Temp6: TByteArray1;  { temp6 }
  Temp7: TStr79;  { temp7 }
  Temp8: TByteArray256;  { temp8 }
  Temp9: string;  { temp9 }
  Temp10: string;  { temp10 }
  Addr2: pointer;  { addr2 }
  Num3: word;
  Value4: byte;
  Temp11: TByteArray1;  { temp11 }
  Total3: longint;  { total3 }
  Temp12: TByteArray2;  { temp12 }
  Temp13: word;  { temp13 }
  Temp14: word;  { temp14 }
  Temp15: word;  { temp15 }
  Num4: word;
  Num5: word;
  Num6: word;
  Total4: longint;  { total4 }
  Total5: longint;  { total5 }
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

  { Write "Zone:" and other text. }
  procedure NodeListCloseClose2;

  begin
    Value5 := 0;
    while (Value5=0) and not eof(Temp16) do begin                     { Check for the end of the file. }
      Total3 := CostCompGetCostComp7(Temp8);
      readln(Temp16, Temp9);
      NodeArea8 := ioresult;
      if (Value5<>0) and (Temp17.f in [37, 59]) then begin
        Value5 := 0;
      end;
    end;
  end;


begin
  if maxavail<10000 then begin                                        { Check the largest free heap block. }
    exit;
  end;
  assign(Temp18, StarArea19+'TER-NODE.INC');
  assign(Temp19, StarArea19+'TER-NODE.IDX');
  Value3 := Arg;
  reset(Temp18, 17);
  if ioresult<>0 then begin
    Value3 := 1;
  end else begin
    Num3 := 0;
    for UserArea12 := 1 to 8 do begin
      if CnstArea25View[UserArea12].a and (CnstArea26View[UserArea12].a<>0) then begin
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
  FindFirst(StarArea19+'TER-NODE.IDX', 32, Temp5);                    { Start the directory search. }
  if (DosStatus<>0) or (Addr=nil) then begin
    Value3 := 1;
  end;
  if Value3<>0 then begin
    OpenWindow(CentreCol-30, 2, char(CentreCol+30), char(23), ProtArea10, NodeArea11, 1, 0, ScrArea17,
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
                if (NodeArea8=0) and (Value5<>0) then begin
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
                if (NodeArea8<>0) or (LastKey=27) then begin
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
        NodeArea8 := ioresult;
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


{ Compute the result using AddBackslash. }
function NodeListExpandPath(Arg: word): string;

begin
  if Arg=NodeArea12 then begin
    NodeListExpandPath := AddBackslash(FExpand(NodeArea13));
  end else begin
    { Extract the required part of the string. }
    NodeListExpandPath := AddBackslash(StripBackslash(FExpand(NodeArea13))+'.'+copy(VideHelpGetVideHelp2(Arg), 2, 3));
  end;
end;


{ Update Temp26. }
function NodeListExpandPath2(Arg: TByteArray8): TStr79;
var
  Temp26: TStr79;  { AddBackslash result }
  ArgView: word absolute Arg;
  ArgView2: TFields9 absolute Arg;
  ArgView3: TFields10 absolute Arg;
  ArgView4: TFields11 absolute Arg;

begin
  if ArgView=NodeArea12 then begin
    Temp26 := AddBackslash(FExpand(NodeArea13));
  end else begin
    { Extract the required part of the string. }
    Temp26 := AddBackslash(StripBackslash(FExpand(NodeArea13))+'.'+copy(VideHelpGetVideHelp2(ArgView), 2, 3));
  end;
  Temp26 := Temp26+VideHelpGetVideHelp2(ArgView2.f)+VideHelpGetVideHelp2(ArgView3.f);
  if ArgView4.f<>0 then begin
    Temp26 := Temp26+'.PNT\0000'+VideHelpGetVideHelp2(ArgView4.f);
  end;
  Temp26 := Temp26+'.';
  NodeListExpandPath2 := Temp26;
end;


{ Update Temp26. }
function NodeListExpandPath3(Arg: TByteArray8): TStr79;
var
  Temp26: TStr79;  { AddBackslash result }
  ArgView: word absolute Arg;
  ArgView2: TFields11 absolute Arg;
  ArgView3: TFields9 absolute Arg;
  ArgView4: TFields10 absolute Arg;

begin
  if ArgView=NodeArea12 then begin
    Temp26 := AddBackslash(FExpand(NodeArea13));
  end else begin
    { Extract the required part of the string. }
    Temp26 := AddBackslash(StripBackslash(FExpand(NodeArea13))+'.'+copy(VideHelpGetVideHelp2(ArgView), 2, 3));
  end;
  if ArgView2.f<>0 then begin
    Temp26 := Temp26+VideHelpGetVideHelp2(ArgView3.f)+VideHelpGetVideHelp2(ArgView4.f)+'.PNT\';
  end;
  NodeListExpandPath3 := Temp26;
end;


{ Update Letter, UserArea76, PbFiArea and call WindowsUpdateWindows43. }
procedure DrawNodeList(Arg: byte);
var
  Letter: byte;  { letter }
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
    WindowsUpdateWindows43(char(21), char(2), char(ord(ScreenCols)-1-1), char(15), NodeArea11, 32);
  end;
  UserArea76 := NodeArea11;
  PbFiArea := NodeArea10;
  if Letter<PbFiArea then begin
    PbFiArea := Letter;
  end;
  for UserArea12 := 1 to PbFiArea do begin
    if PFields13(NodeArea9)^.f[UserArea12].a<>0 then begin
      WriteAt(Value9+1, Value10+UserArea12, 'Manual');
    end else begin
      WriteAt(Value9, Value10+UserArea12, NumberField(PItems2(NodeArea9)^[UserArea12].a, 4)+':'+LongStr(PFields15(
  NodeArea9)^.f[UserArea12].a)+'/'+
    LongStr(PFields16(NodeArea9)^.f[UserArea12].a)+'.'+LongStr(PFields17(NodeArea9)^.f[UserArea12].a));
    end;
    WriteAt(Value9+28, Value10+UserArea12, NumberField(PFields18(NodeArea9)^.f[UserArea12].a, 5));
    WriteAt(Value9+34, Value10+UserArea12, StrUtilCopyText3(PFields20(NodeArea9)^.f[UserArea12].a, 11));
    PbFiArea2 := 'úúúúúúú';
    if PFields21(NodeArea9)^.f[UserArea12].a and NodeArea6=NodeArea6 then begin
      HostArea11 := chr(73);
    end;
    if PFields21(NodeArea9)^.f[UserArea12].a and NodeArea4=NodeArea4 then begin
      ImpoArea2 := chr(82);
    end;
    if PFields21(NodeArea9)^.f[UserArea12].a and NodeArea2=NodeArea2 then begin
      DgroArea314 := 67;
    end;
    if PFields21(NodeArea9)^.f[UserArea12].a and NodeArea3=NodeArea3 then begin
      DgroArea315 := 72;
    end;
    if PFields21(NodeArea9)^.f[UserArea12].a and NodeArea=NodeArea then begin
      DgroArea316 := chr(70);
    end;
    if PFields21(NodeArea9)^.f[UserArea12].a and NodeMasks=NodeMasks then begin
      DgroArea317 := 68;
    end;
    { Extract the required part of the string. }
    if copy(PFields23(NodeArea9)^.f[UserArea12].a, 2, 2)='UT' then begin
      DgroArea318 := 77;
    end;
    WriteAt(Value9+49, Value10+UserArea12, PbFiArea2);
  end;
  if Arg=0 then begin
    if NodeArea10>14 then begin
      WriteColourAt(78, 15, ScrArea17, #25);
    end;
  end else if NodeArea10>ord(ScreenRows)-1-1 then begin
    WriteColourAt(58, ord(ScreenRows)-1-1, ScrArea17, #25);           { Display the text with its screen attribute. }
  end;
end;


{ Call WinPickUpdateWinPick17 and OpenWindow and compute the return value. }
function ShowNodeList: char;
var
  Value9: byte;
  Value10: byte;

begin
  ShowNodeList := chr(0);
  Value9 := 1;
  Value10 := NodeArea10;
  if Value10>14 then begin
    if Value10>ord(ScreenRows)-1-1 then begin                         { Allow for the current screen height. }
      Value10 := ord(ScreenRows)-1-1;
    end;
    WinPickUpdateWinPick17;
    OpenWindow(21, 1, ScreenCols, char(Value10+1+1), UserArea26, ScrArea17, 3, 0, UserArea27, '');
    DrawNodeList(1);
    UserArea12 := PickItem(1, Value10, Value9, ord(ModeArea38), 1, 0, 0);
    if UserArea12<>27 then begin
      ShowNodeList := char(Value9);
    end;
    CloseWindow;
    WinPickUpdateWinPick18;
  end else begin
    WinPickUpdateWinPick17;
    DrawNodeList(0);
    UserArea12 := PickItem(2, Value10, Value9, ord(ModeArea38), 21, 0, 0);
    if UserArea12<>27 then begin
      ShowNodeList := char(Value9);
    end;
    WinPickUpdateWinPick18;
  end;
end;


{ Update NodeArea10, LastKey, PbFiArea2 and call WinPickUpdateWinPick20. }
procedure NodeListUpdateNodeList4(Arg: byte);
var
  Temp27: TByteArray14;  { temp27 }
  Total: longint;  { total }
  Temp28: TByteArray26;  { temp28 }
  Temp29: TByteArray22;  { temp29 }
  Num7: word;
  Temp30: TByteArray21 absolute Temp29;

  { Return UppercaseVideHelp(copy(Arg17, 1, 4)). }
  function NodeListCopyText(Arg17: TStr12): word;

  begin
    NodeListCopyText := UppercaseVideHelp(copy(Arg17, 1, 4));         { Extract the required part of the string. }
  end;


  { Return UppercaseVideHelp(copy(Arg17, 5, 4)). }
  function NodeListCopyText2(Arg17: TStr12): word;

  begin
    NodeListCopyText2 := UppercaseVideHelp(copy(Arg17, 5, 4));
  end;


  { Set the result to false or true. }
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


  { Update NodeArea8, LastKey, DosStatus and call FindFirst. }
  procedure RunNodeList(Arg18: TStr79; Arg17: word);
  var
    Num8: TStr13;
    Num9: longint;
    Num10: TByteArray4;
    Value12: byte;
    Temp31: TByteArray21;  { temp31 }
    Idx: TStr13;
    Total6: longint;  { total6 }
    Temp32: TByteArray26;  { temp32 }
    Temp33: string;  { temp33 }
    Value13: byte absolute Temp33;
    Temp34: TFields absolute Temp33;
    Value14: byte absolute Idx;
    Value15: byte absolute Num8;

    { Associate a path with PbFiArea18. }
    procedure NodeListFindFile(Arg19: TStr12; Arg20: longint);
    var
      ArgView7: TFields26 absolute Arg19;

    begin
      if copy(Arg19, 10, 3)='REQ' then begin                          { Extract the required part of the string. }
        PFields20(NodeArea9)^.f[NodeArea10].a := Arg20;
        PFields21(NodeArea9)^.f[NodeArea10].a := NodeArea4;
        PFields24(NodeArea9)^.f[NodeArea10].a := 2;
        assign(PbFiArea18, NodeListExpandPath2(PItems5(NodeArea9)^[NodeArea10].a)+'REQ');
        reset(PbFiArea18);
        if ioresult=0 then begin
          {$I+}while not eof(PbFiArea18) do begin{$I-}
            {$I+}readln(PbFiArea18, FidoArea45); {$I-}
            inc(PFields18(NodeArea9)^.f[NodeArea10].a);
          end;
          close(PbFiArea18);                                          { Release the file handle. }
          NodeArea8 := ioresult;
        end;
      end else if copy(Arg19, 11, 2)='LO' then begin
        case ArgView7.f of
          73: begin
            PFields21(NodeArea9)^.f[NodeArea10].a := NodeArea6;
          end;
          67: begin
            PFields21(NodeArea9)^.f[NodeArea10].a := NodeArea2;
          end;
          72: begin
            PFields21(NodeArea9)^.f[NodeArea10].a := NodeArea3;
          end;
          68: begin
            PFields21(NodeArea9)^.f[NodeArea10].a := NodeMasks;
          end;
          70: begin
            PFields21(NodeArea9)^.f[NodeArea10].a := NodeArea;
          end;
        else
          PFields21(NodeArea9)^.f[NodeArea10].a := NodeArea2;
        end;
        PFields24(NodeArea9)^.f[NodeArea10].a := 1;
        { Associate the file with its DOS name. }
        assign(PbFiArea18, NodeListExpandPath2(PItems5(NodeArea9)^[NodeArea10].a)+copy(Arg19, 10, 3));
        reset(PbFiArea18);
        if ioresult=0 then begin
          {$I+}while not eof(PbFiArea18) do begin{$I-}
            {$I+}readln(PbFiArea18, Temp33); {$I-}
            if (Value13<>0) and (Temp34.f in [35, 94]) then begin
              delete(Temp33, 1, 1);
            end;
            FindFirst(Temp33, 32, Temp28);
            while DosStatus=0 do begin
              inc(PFields18(NodeArea9)^.f[NodeArea10].a);
              inc(PFields20(NodeArea9)^.f[NodeArea10].a, Total);
              FindNext(Temp28);                                       { Continue the directory search. }
            end;
          end;
          close(PbFiArea18);
          NodeArea8 := ioresult;
        end;
      end else if copy(Arg19, 11, 2)='UT' then begin
        PFields18(NodeArea9)^.f[NodeArea10].a := 1;
        PFields20(NodeArea9)^.f[NodeArea10].a := Arg20;
        case ArgView7.f of
          73: begin
            PFields21(NodeArea9)^.f[NodeArea10].a := NodeArea6;
          end;
          67: begin
            PFields21(NodeArea9)^.f[NodeArea10].a := NodeArea2;
          end;
          72: begin
            PFields21(NodeArea9)^.f[NodeArea10].a := NodeArea3;
          end;
          68: begin
            PFields21(NodeArea9)^.f[NodeArea10].a := NodeMasks;
          end;
          70: begin
            PFields21(NodeArea9)^.f[NodeArea10].a := NodeArea;
          end;
        else
          PFields21(NodeArea9)^.f[NodeArea10].a := NodeArea2;
        end;
        PFields24(NodeArea9)^.f[NodeArea10].a := 0;
      end else begin
        dec(NodeArea10);
      end;
    end;


  begin
    Num7 := 0;
    FindFirst(Arg18+'*.*', 48, Temp31);                               { Start the directory search. }
    if DosStatus=3 then begin
      TermKeysUpdateTermKeys19('Outbound not found: '+Arg18, 1);
    end else if ((DosStatus=2) or (DosStatus=18)) and (Arg17<>NodeArea12) then begin
      rmdir(StripBackslash(Arg18));
      NodeArea8 := ioresult;
    end else begin
      while (DosStatus=0) and ((NodeArea10<250) and (LastKey<>27)) do begin
        if (Value12 and 16=16) and (copy(Num8, 9, 4)='.PNT') then begin
          inc(Num7);
          FindFirst(Arg18+Num8+'\*.*', 32, Temp32);                   { Start the directory search. }
          if (DosStatus=2) or (DosStatus=18) then begin
            rmdir(Arg18+Num8);
            NodeArea8 := ioresult;
          end else begin
            while (DosStatus=0) and ((NodeArea10<250) and (LastKey=0)) do begin
              if GetNodeList(copy(Num8, 1, 8)) and (Value14=12) then begin
                inc(NodeArea10);
                fillchar(PItems2(NodeArea9)^[NodeArea10].a, 21, 0);
                if Arg<>0 then begin
                  WriteAt(21, 2, NumberField(word(NodeArea10), 3));
                end;
                PItems2(NodeArea9)^[NodeArea10].a := Arg17;
                { Extract the required part of the string. }
                PFields23(NodeArea9)^.f[NodeArea10].a := copy(Idx, 10, 3);
                PFields15(NodeArea9)^.f[NodeArea10].a := NodeListCopyText(Num8);
                PFields16(NodeArea9)^.f[NodeArea10].a := NodeListCopyText2(Num8);
                PFields17(NodeArea9)^.f[NodeArea10].a := NodeListCopyText2(Idx);
                NodeListFindFile(Idx, Total6);
              end;
              FindNext(Temp32);
              if GetScreSave then begin
                LastKey := ScreSaveGetScreSave;
              end;
            end;
          end;
        end else if GetNodeList(copy(Num8, 1, 8)) and (Value15=12) or (Arg17=NodeArea12) and ((copy(Num8, 1, 8)=
  'MANUMAIL')
    and (SetuArea10=187)) then begin
          inc(Num7);
          inc(NodeArea10);
          fillchar(PItems2(NodeArea9)^[NodeArea10].a, 21, 0);         { Initialise the work area. }
          if Arg<>0 then begin
            WriteAt(21, 2, NumberField(word(NodeArea10), 3));
          end;
          PItems2(NodeArea9)^[NodeArea10].a := Arg17;
          PFields23(NodeArea9)^.f[NodeArea10].a := copy(Num8, 10, 3);
          if copy(Num8, 1, 8)='MANUMAIL' then begin
            PFields13(NodeArea9)^.f[NodeArea10].a := 1;
          end else begin
            PFields15(NodeArea9)^.f[NodeArea10].a := NodeListCopyText(Num8);
            PFields16(NodeArea9)^.f[NodeArea10].a := NodeListCopyText2(Num8);
          end;
          NodeListFindFile(Num8, Num9);
        end;
        FindNext(Temp31);                                             { Continue the directory search. }
        if GetScreSave then begin
          LastKey := ScreSaveGetScreSave;
        end;
      end;
    end;
    if (Num7=0) and (Arg17<>NodeArea12) then begin
      rmdir(StripBackslash(Arg18));
      NodeArea8 := ioresult;
    end;
    DosStatus := 0;                                                   { Check the DOS return code. }
  end;


begin
  WinPickUpdateWinPick20;
  if Arg<>0 then begin
    TermKeysUpdateTermKeys18('Scanning outbound    ');
  end;
  NodeArea10 := 0;
  fillchar(PByte(NodeArea9)^, 5250, 0);                               { Initialise the work area. }
  FindFirst(NodeArea13+'*.*', 32, PbSeArea408);
  if DosStatus=3 then begin
    FaxTablGetFaxTabl6(NodeArea13);
  end;
  LastKey := 0;
  RunNodeList(NodeArea13, NodeArea12);
  if LastKey<>27 then begin
    PbFiArea2 := StripBackslash(FExpand(NodeArea13));
    FindFirst(PbFiArea2+'.*', 16, PbSeArea408);
    { Check the DOS return code. }
    while (DosStatus=0) and ((LastKey<>27) and (NodeArea10<250)) do begin
      CallArea4 := pos('.', FileArea51);
      if (CallArea4<>0) and (FileArea51View[CallArea4+1] in [48..57, 65..70]) and (FileArea51View[CallArea4+1+1] in
  [48..57, 65..70]) and (
    FileArea51View[CallArea4+3] in [48..57, 65..70]) then begin
        RunNodeList(AddBackslash(copy(PbFiArea2, 1, ord(PbFiArea2Ch)-CallArea4+1)+FileArea51), UppercaseVideHelp(copy(
  FileArea51, CallArea4+1, 3)));
      end;
      FindNext(PbSeArea408);
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;
      end;
    end;
  end;
  if NodeArea10>1 then begin
    for CallArea4 := 1 to NodeArea10-1 do begin
      for UserArea12 := CallArea4+1 to NodeArea10 do begin
        if VideHelpGetVideHelp2(PItems2(NodeArea9)^[CallArea4].a)+VideHelpGetVideHelp2(PFields15(
  NodeArea9)^.f[CallArea4].a)+VideHelpGetVideHelp2(PFields16(NodeArea9)^.f[CallArea4].a)+
    VideHelpGetVideHelp2(PFields17(NodeArea9)^.f[CallArea4].a)>VideHelpGetVideHelp2(PItems2(NodeArea9)^[UserArea12].a)+
  VideHelpGetVideHelp2(PFields15(NodeArea9)^.f[UserArea12].a)+
    VideHelpGetVideHelp2(PFields16(NodeArea9)^.f[UserArea12].a)+VideHelpGetVideHelp2(PFields17(
  NodeArea9)^.f[UserArea12].a) then begin
          Temp30 := PItems6(NodeArea9)^[CallArea4];
          PItems6(NodeArea9)^[CallArea4] := PItems6(NodeArea9)^[UserArea12];
          PItems6(NodeArea9)^[UserArea12] := Temp30;
        end;
      end;
    end;
    for CallArea4 := 1 to NodeArea10-1 do begin
      for UserArea12 := CallArea4+1 to NodeArea10 do begin
        if (PFields21(NodeArea9)^.f[CallArea4].a<>NodeArea2) and (PFields21(NodeArea9)^.f[UserArea12].a=NodeArea2) then
  begin
          Temp30 := PItems6(NodeArea9)^[CallArea4];
          PItems6(NodeArea9)^[CallArea4] := PItems6(NodeArea9)^[UserArea12];
          PItems6(NodeArea9)^[UserArea12] := Temp30;
        end;
      end;
    end;
    for CallArea4 := 1 to NodeArea10-1 do begin
      for UserArea12 := CallArea4+1 to NodeArea10 do begin
        if (PFields24(NodeArea9)^.f[CallArea4].a<>2) and (PFields24(NodeArea9)^.f[UserArea12].a=2) then begin
          Temp30 := PItems6(NodeArea9)^[CallArea4];
          PItems6(NodeArea9)^[CallArea4] := PItems6(NodeArea9)^[UserArea12];
          PItems6(NodeArea9)^[UserArea12] := Temp30;
        end;
      end;
    end;
  end;
  if Arg<>0 then begin
    CloseWindow;
    DrawNodeList(0);
  end;
end;


{ Update UserArea76, Temp39, Temp41 and call WinPickUpdateWinPick17. }
function GetOpen(Arg3: string; Arg: string): byte;
var
  Temp35: TByteArray1;  { temp35 }
  Temp36: TByteArray1;  { temp36 }
  Num11: word;
  Temp37: TStr45;  { argument to WriteAt }
  Temp38: TByteArray1;  { temp38 }
  Temp39: TStr80;  { ReplaceChars result }
  Temp40: TByteArray1;  { temp40 }
  Temp41: TStr80;  { copy result }
  Num12: word;
  Temp42: TByteArray1;  { temp42 }
  Temp43: TStr60;  { LongStr result }
  Temp44: TByteArray1;  { temp44 }
  Temp45: TStr40;  { ZeroPad result }
  Value16: byte;
  Value17: byte;
  Value18: byte;
  Temp46: TByteArray1;  { temp46 }
  Total7: longint;  { LeadingNumber result }
  Value19: byte absolute Temp35;
  Value20: byte absolute Temp37;
  Value21: byte absolute Temp43;
  Temp47: TByteArray46 absolute Temp37;

begin
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-35, 11, char(CentreCol+34), char(24), ProtArea10, NodeArea11, 1, 0, NodeArea11, ' Found match ');
  UserArea76 := NodeArea11;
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
  UserArea76 := ScrArea17;
  WriteAt(13, 1, Arg3);
  WriteAt(13, 2, ReplaceChars(copy(StrUtilGetStrUtil52(Arg, 5), 1, 45), [95], 32));
  WriteAt(13, 3, ReplaceChars(copy(StrUtilGetStrUtil52(Arg, 3), 1, 45), [95], 32));
  { Extract the required part of the string. }
  Temp39 := ReplaceChars(copy(StrUtilGetStrUtil52(Arg, 4), 1, 45), [95], 32);
  Temp41 := copy(StrUtilGetStrUtil52(Arg, 6), 1, 4);
  if pos('-', Temp41)<>0 then begin
    Num12 := LeadingNumber(copy(Temp41, 1, pos('-', Temp41)-1));
    Temp41 := copy(GetCountry5(Num12), 1, 40);
    CallArea4 := pos('/', Temp41);
    if CallArea4<>0 then begin
      delete(Temp41, CallArea4, 255);
    end;
    Temp39 := Temp39+', '+Temp41;
  end;
  WriteAt(13, 4, copy(Temp39, 1, 55));
  WriteAt(13, 5, copy(StrUtilGetStrUtil52(Arg, 6), 1, 45));
  ColourRect(2, 10, 2, 12, ord(ScrArea17));
  ColourRect(11, 0, 11, 13, ord(ProtArea10));
  ColourRect(0, 9, 69, 9, ord(ProtArea10));
  Value19 := 8;
  if UpdateApmiApmo4(StrUtilGetStrUtil52(Arg, 1))='PVT' then begin
    Temp37 := '*PRIVATE* ';
  end else begin
    Value20 := 0;
  end;
  while (length(StrUtilGetStrUtil52(Arg, Value19))<>0) and (Value20<45) do begin
    Temp37 := Temp37+StrUtilGetStrUtil52(Arg, Value19)+' ';
    inc(Value19);
  end;
  WriteAt(13, 7, Temp37);
  Total7 := LeadingNumber(StrUtilGetStrUtil52(Arg, 7));
  { Locate the text in the string. }
  if (pos('H14 ', Temp37)<>0) or (pos('V32B ', Temp37)<>0) then begin
    Total7 := 14400;
  end;
  if pos('H16 ', Temp37)<>0 then begin
    Total7 := 16800;
  end;
  if (pos('V32T ', Temp37)<>0) or ((pos('PEP ', Temp37)<>0) or (pos('ZYX ', Temp37)<>0)) then begin
    Total7 := 19200;
  end;
  if (pos('V34 ', Temp37)<>0) or (pos('VFC ', Temp37)<>0) then begin
    Total7 := 28800;
  end;
  { Locate the text in the string. }
  if (pos('V34P ', Temp37)<>0) or (pos('X2C ', Temp37)<>0) then begin
    Total7 := 33600;
  end;
  if pos('X2S ', Temp37)<>0 then begin
    Total7 := 57344;
  end;
  Temp43 := LongStr(Total7)+'; ';
  if (pos('ISDNA ', Temp37)<>0) or (pos('V110L ', Temp37)<>0) then begin
    Temp43 := Temp43+'V.110 19200; ';
  end;
  { Locate the text in the string. }
  if (pos('ISDNB ', Temp37)<>0) or (pos('V110H ', Temp37)<>0) then begin
    Temp43 := Temp43+'V.110 38400; ';
  end;
  if pos('V120L ', Temp37)<>0 then begin
    Temp43 := Temp43+'V.120 56k; ';
  end;
  if pos('V120H ', Temp37)<>0 then begin
    Temp43 := Temp43+'V.120 64k; ';
  end;
  if (pos('ISDNC ', Temp37)<>0) or (pos('X75 ', Temp37)<>0) then begin
    Temp43 := Temp43+'X.75 64000; ';
  end;
  WriteAt(13, 6, copy(Temp43, 1, 45));
  Temp37 := ' '+Temp37;
  Value21 := 0;
  if pos(' CM', Temp37)<>0 then begin                                 { Locate the text in the string. }
    Temp43 := '24 hours a day; ';
  end else begin
    Temp43 := 'Zone mail hour; ';
  end;
  if pos(' MO', Temp37)<>0 then begin
    Temp43 := Temp43+'No humans;      ';
  end else begin
    Temp43 := Temp43+'Humans allowed; ';
  end;
  Value18 := 0;
  if pos(' T', Temp37)<>0 then begin                                  { Locate the text in the string. }
    Value16 := pos(' T', Temp37)+1+1;
    if (Value16+1<=Value20) and (Temp47[Value16] in [65..88, 97..122]) and (Temp47[Value16+1] in [65..88, 97..122]) then
    begin
      Value17 := ord(UpdateApmiApmo2(Temp47[Value16]))-65;
      Temp45 := ZeroPad(word(Value17), 2)+':';
      if Temp47[Value16] in [97..122] then begin
        Temp45 := Temp45+'30';
      end else begin
        Temp45 := Temp45+'00';
      end;
      Temp45 := Temp45+' - ';
      Value17 := ord(UpdateApmiApmo2(Temp47[Value16+1]))-65;
      Temp45 := Temp45+ZeroPad(word(Value17), 2)+':';
      if Temp47[Value16+1] in [97..122] then begin
        Temp45 := Temp45+'30';
      end else begin
        Temp45 := Temp45+'00';
      end;
      Temp43 := Temp43+'Open '+Temp45+'; ';
      Value18 := 1;
    end;
  end;
  WriteAt(13, 8, Temp43);
  if Value18<>0 then begin
    ColourRect(44, 8, 65, 8, ord(ScrArea17) or 128);
  end;
  Value19 := 1;
  HostArea27 := 65;
  ModeArea22 := 67;
  ModeArea23 := 69;
  Num11 := PickItem(10, 3, Value19, ord(ModeArea38), 1, 10, 0);
  CloseWindow;
  WinPickUpdateWinPick18;
  if Num11=27 then begin
    GetOpen := 3;
    LastKey := 65535;                                                 { Check the keyboard input. }
  end else begin
    GetOpen := Value19;
  end;
end;


{ Associate a path with Temp52. }
function NodeListGetNodeList8(Arg10: word; Arg2: word; Arg3: byte; var Arg): boolean;
var
  Value9: TByteArray1;
  Value22: longint;
  Value23: byte;
  Temp48: TByteArray1;  { temp48 }
  Value24: byte;
  Temp49: TByteArray3;  { temp49 }
  Temp50: TByteArray128;  { temp50 }
  Addr3: pointer;  { addr3 }
  Num: word;
  Num13: word;
  Value25: byte;
  Temp: TByteArray1;  { temp }
  Value: byte;
  Temp2: TByteArray1;  { temp2 }
  Num14: word;
  Num2: word;
  Temp51: TByteArray534;  { temp51 }
  Value26: byte;
  Temp52: TFields6 absolute Temp50;
  Temp53: TByteArray10 absolute Temp49;
  Value27: byte absolute Temp49;
  Temp54: TFields5 absolute Temp49;

  { Read a block from Temp52. }
  procedure NodeListReadReset;

  begin
    inc(Num13);
    if (Num=0) or (Num13>=1024) then begin
      {$I+}blockread(Temp52, PByte(Addr3)^, 1024, Num); {$I-}
      Num13 := 1;
    end;
    Temp53 := PItems7(Addr3)^[Num13];
    {$I+}if (Num13=Num) and eof(Temp52) or (Num=0) then begin{$I-}
      Value25 := 1;
    end;
  end;


begin
  longint(Arg) := -1;
  NodeListGetNodeList8 := false;
  assign(Temp52, 'TER-NODE.IDX');                                     { Associate the file with its DOS name. }
  reset(Temp52, 10);
  if ioresult=0 then begin
    getmem(Addr3, 10240);
    Num13 := 0;
    Num := 0;
    Num14 := 0;
    Num2 := 0;
    Value := 0;
    Value25 := 0;
    while (Value=0) and (Value25=0) do begin
      NodeListReadReset;
      case Value27 of
        0: begin
          Num14 := Temp54.f;
          Num2 := Num14;
        end;
        1, 2: begin
          Num2 := Temp54.f;
        end;
      end;
      if (Num2<>0) and ((Num14=Arg10) and ((Num2=Arg2) and (Arg3=Value23))) then begin
        Value := 1;
      end;
    end;
    {$I+}close(Temp52); {$I-}
    freemem(Addr3, 10240);                                            { Return the work area to the heap. }
    if Value<>0 then begin
      longint(Arg) := Value22;
      NodeListGetNodeList8 := true;
    end;
  end;
end;


{ Associate a path with Temp57. }
function NodeListGetNodeList9(var Arg13; var Arg14; var Arg15; var Arg12; Arg16: byte; Arg5: string; Arg6: word; var Arg8;
  var Arg10;
    var Arg3; var Arg): boolean;
var
  Temp55: TByteArray128;  { temp55 }
  Addr4: pointer;  { addr4 }
  Value28: byte;
  Value29: byte;
  Value30: byte;
  Temp56: TByteArray1;  { temp56 }
  Total8: longint;  { total8 }
  Temp57: TFields6 absolute Temp55;
  Temp58: TFields42 absolute Temp55;
  ArgView8: byte absolute Arg5;
  ArgView9: TFields absolute Arg5;

  { Associate a path with Temp57. }
  procedure NodeListClearClose(Arg21: TByteArray8; Arg17: TStr150);
  var
    Value31: byte;
    Value32: byte;
    ArgView10: TByteArray8 absolute Arg21;
    ArgView11: word absolute Arg21;
    ArgView12: TFields9 absolute Arg21;
    ArgView13: TFields10 absolute Arg21;
    ArgView14: TFields11 absolute Arg21;

  begin
    getmem(Addr4, 780);                                               { Allocate the work area. }
    assign(Temp57, StarArea18+'NOD');
    reset(Temp57, 780);
    if ioresult<>0 then begin
      rewrite(Temp57, 780);
      NodeArea8 := ioresult;
      fillchar(PByte(Addr4)^, 780, 0);
      PByteArray8(Addr4)^ := ArgView10;
      PFields27(Addr4)^.f := copy(Arg17, 1, 50);
      write(Temp58, PByteArray2(Addr4)^);
      NodeArea8 := ioresult;                                          { Check the file operation. }
      close(Temp57);
      NodeArea8 := ioresult;
    end else begin
      read(Temp58, PByteArray2(Addr4)^);
      if ioresult<>0 then begin
        fillchar(PByte(Addr4)^, 780, 0);
      end;
      close(Temp57);
      NodeArea8 := ioresult;
      Value32 := 0;
      for Value31 := 1 to 20 do begin
        if (PItems8(Addr4)^[Value31].a=ArgView11) and ((PFields29(Addr4)^.f[Value31].a=ArgView12.f) and ((PFields30(
    Addr4)^.f[Value31].a=ArgView13.f) and (PFields31(Addr4)^.f[Value31].a=ArgView14.f))) then begin
          Value32 := 1;
        end;
      end;
      if Value32=0 then begin
        for Value31 := 20 downto 2 do begin
          PItems9(Addr4)^[Value31].a := PItems9(Addr4)^[Value31-1].a;
          PFields34(Addr4)^.f[Value31].a := PFields34(Addr4)^.f[Value31-1].a;
        end;
        fillchar(PByte(Addr4)^, 39, 0);                               { Initialise the work area. }
        PByteArray8(Addr4)^ := ArgView10;
        PFields27(Addr4)^.f := copy(Arg17, 1, 30);
      end;
      rewrite(Temp57, 780);
      NodeArea8 := ioresult;
      write(Temp58, PByteArray2(Addr4)^);
      NodeArea8 := ioresult;
      close(Temp57);
      NodeArea8 := ioresult;
    end;
    freemem(Addr4, 780);                                              { Return the work area to the heap. }
  end;


  { Associate a path with PbFiArea18. }
  procedure NodeListCloseClose3(Arg17: byte);
  var
    Temp59: TByteArray1;  { temp59 }
    Temp60: TStr80;  { TermKeysGetTermKeys24 result }
    Value33: byte;
    Value34: byte;
    Value35: byte;
    Value36: byte;
    Value37: byte;
    Temp61: TByteArray1;  { temp61 }
    Total9: longint;  { argument to GetFTime }
    Num8: word;
    Num15: word;
    Num9: word;
    Num16: word;
    Num10: word;
    Num17: word;
    Temp62: TByteArray1;  { temp62 }
    Temp63: TStr30;  { argument to copy }
    Idx: integer;
    Letter2: char;  { letter2 }
    Temp64: TStr80;  { TrimLeft result }
    Temp65: TByteArray1;  { temp65 }
    Temp66: TStr60;  { argument to pos }
    Value38: byte;
    Value39: byte absolute Temp60;
    Value40: byte absolute Temp66;
    Value41: byte absolute Temp64;
    Letter3: char absolute Idx;

  begin
    FidoArea28 := 0;
    LastKey := 0;                                                     { Check the keyboard input. }
    HostArea10 := TermKeysGetTermKeys25(NodeArea18, Arg6);
    TStr80(Arg15) := NodeArea18;
    FileArea19 := FaxArea12;
    FaxArea12 := chr(192);
    Value33 := 1;
    Value34 := 0;
    repeat
      Temp60 := TermKeysGetTermKeys24(Value33);
      if CnstArea25View[Value33].a and (Value39<>0) then begin
        assign(PbFiArea18, Temp60);                                   { Associate the file with its DOS name. }
        {$I+}settextbuf(PbFiArea18, FidoArea43, 4096); {$I-}
        reset(PbFiArea18);
        NodeArea8 := ioresult;
        if NodeArea8=0 then begin
          if (HostArea10<>0) and NodeListGetNodeList8(LeadingNumber(KeysArea19), LeadingNumber(KeysArea20), Value33,
  Total8) then begin
            CostCompGetCostComp5(PbFiArea18Value, Total8);
            KeysArea15 := KeysArea19;
            KeysArea16 := KeysArea20;
          end;
          { Save the screen for the dialogue. }
          OpenWindow(CentreCol-35, 1, char(CentreCol+34), char(10), ProtArea10, NodeArea11, 1, 0, NodeArea11,
  ' Searching ');
          WriteAt(2, 1, Temp60);
          GetFTime(PbFiArea18Value, Total9);
          UnpackTime(Total9, Num17);
          FindFirst(Temp60, 32, PbSeArea408);
          if pointer(NodeArea16)=nil then begin
            NodeArea16 := 1;
          end;
          WriteAt(2, 2, 'Size: '+NumberField(NodeArea16, 8)+'  Date/Time: '+ZeroPad(Num16, 2)+NodeArea7+
  MonthAbbrevView[Num10]+
    NodeArea7+LongStr(Num17)+' '+ZeroPad(Num9, 2)+MenuArea2+ZeroPad(Num15, 2)+MenuArea2+ZeroPad(Num8, 2));
          WriteAt(2, 4, 'Searching for: '+NodeArea18);
          WriteAt(5, 8, '% '+RepeatChar(176, 50));
          ImpoArea3 := 0;
          CallArea5 := 0;
          LastKey := 0;                                               { Check the keyboard input. }
          Value34 := 0;
          Value37 := 0;
          CallArea7 := 0;
          {$I+}while not eof(PbFiArea18) and ((LastKey<>27) and (Value34=0)) do begin{$I-}
            ReadTermKeys(0);
            Value36 := KeysArea14;
            if (CallArea5 mod 100=0) or (Value36<>Value37) then begin
              if GetScreSave then begin
                LastKey := ScreSaveGetScreSave;
              end;
              if KeysArea14<>0 then begin
                WriteAt(2, 6, 'Point list   ('+LongStr(CallArea5)+')');
              end else begin
                WriteAt(2, 6, 'Raw nodelist ('+LongStr(CallArea5)+')');
              end;
              Temp63 := KeysArea15+':'+KeysArea16+'/'+KeysArea17;
              if KeysArea18<>'0' then begin
                Temp63 := Temp63+'.'+KeysArea18;
              end;
              WriteAt(30, 6, PadRight(copy(Temp63, 1, 25), 25));
              Value37 := Value36;
              CallArea6 := CostCompGetCostComp7(PbFiArea18Value);
              CallArea6 := CallArea6*100 div NodeArea16;
              if (CallArea6 div 2>CallArea7) and (CallArea6>0) then begin
                CallArea7 := CallArea6 div 2;
                WriteAt(7, 8, RepeatChar(177, CallArea7Value));
              end;
              WriteAt(2, 8, NumberField(CallArea6, 3));
            end;
            if PbFiArea2Ch<>#0 then begin
              if HostArea10<>0 then begin
                if (PbFiArea2Ch<>#0) and TermKeysGetTermKeys10 then begin
                  Value34 := 1;
                end;
              end else if pos(NodeArea18, UpdateApmiApmo4(PbFiArea2))<>0 then begin
                TStr80(Arg15) := KeysArea15+':'+KeysArea16+'/'+KeysArea17;
                if KeysArea18<>'0' then begin
                  TStr80(Arg15) := TStr80(Arg15)+'.'+KeysArea18;
                end;
                Value34 := 1;
              end;
              if (Value34<>0) and (Arg17<>0) then begin
                if KeysArea14<>0 then begin
                  WriteAt(2, 6, 'Point list   ('+LongStr(CallArea5)+')');
                end else begin
                  WriteAt(2, 6, 'Raw nodelist ('+LongStr(CallArea5)+')');
                end;
                CallArea4 := GetOpen(TStr80(Arg15), PbFiArea2);
                case CallArea4 of
                  1: begin
                    LastKey := 13;                                    { Check the keyboard input. }
                  end;
                  2: begin
                    Value34 := 0;
                  end;
                  3: begin
                    LastKey := 27;
                  end;
                end;
              end else if (Value34<>0) and (HostArea2=0) then begin
                Value38 := 8;
                Temp66 := ' ';
                while (length(StrUtilGetStrUtil52(PbFiArea2, Value38))<>0) and (Value40<60) do begin
                  Temp66 := Temp66+UpdateApmiApmo4(StrUtilGetStrUtil52(PbFiArea2, Value38))+' ';
                  inc(Value38);
                end;
                if pos(' CM ', Temp66)=0 then begin                   { Locate the text in the string. }
                  TermKeysUpdateTermKeys19('System not crashmail (CM-flags) skipping', 1);
                  Value34 := 0;
                  LastKey := 27;
                end;
              end;
            end;
          end;
          close(PbFiArea18);
          NodeArea8 := ioresult;
          CloseWindow;
          if Value34<>0 then begin
            for CallArea4 := 1 to 16 do begin
              if CallArea4=16 then begin
                char(Arg10) := NodeArea14;
              end else begin
                UserArea12 := 8;
                while length(StrUtilGetStrUtil52(PbFiArea2, ord(UserArea12Ch)))<>0 do begin
                  { Locate the text in the string. }
                  if pos(CnstArea56View[CallArea4].a, UpdateApmiApmo4(StrUtilGetStrUtil52(PbFiArea2, ord(
  UserArea12Ch))))>0 then begin
                    char(Arg3) := CnstArea53View[CallArea4].a;
                    char(Arg10) := CnstArea50View[CallArea4].a;
                    UserArea12 := 50;
                    CallArea4 := 16;
                  end;
                  inc(UserArea12);
                end;
              end;
            end;
            { Extract the required part of the string. }
            NodeArea18 := copy(ReplaceChars(StrUtilGetStrUtil52(PbFiArea2, 3), [95], 32), 1, 30);
            PbSeArea419 := copy(ReplaceChars(StrUtilGetStrUtil52(PbFiArea2, 5), [95], 32), 1, 35);
            NodeArea20 := copy(ReplaceChars(StrUtilGetStrUtil52(PbFiArea2, 6), [95], 32), 1, 25);
            if TermKeysGetTermKeys7(NodeArea20, Value35) then begin
              delete(NodeArea20, 1, CnstArea87View[Value35].a);
              NodeArea20 := HostArea52View[Value35]+NodeArea20;
              TStr25(Arg) := CnstArea88View[Value35];
            end else begin
              TStr25(Arg) := PbSeArea386;
              NodeArea20 := PbSeArea106+NodeArea20;
            end;
          end;
          { Check the keyboard input. }
          if (Value34<>0) and ((ArgView8<>0) or (LastKey<>27)) then begin
            ClearTermKeys(TStr80(Arg15), FidoArea46);
            NodeListClearClose(FidoArea46View3, NodeArea18);
            byte(Arg14) := 0;
            assign(PbFiArea18, HostArea29+HostArea52);
            {$I+}settextbuf(PbFiArea18, FidoArea43, 4096); {$I-}
            reset(PbFiArea18);
            if ioresult=0 then begin
              FidoArea18 := false;
              Idx := -1;
              Letter2 := chr(0);
              Value41 := 0;
              {$I+}while not eof(PbFiArea18) and not FidoArea18 do begin{$I-}
                {$I+}readln(PbFiArea18, NodeArea17); {$I-}
                if WordAt(UpdateApmiApmo4(NodeArea17), 1)='@MINBAUD' then begin
                  longint(Arg8) := LeadingNumber(WordAt(NodeArea17, 2));
                end else if WordAt(UpdateApmiApmo4(NodeArea17), 1)<>'@NOCALLALL' then begin
                  if WordAt(UpdateApmiApmo4(NodeArea17), 1)='@DEVICE' then begin
                    Idx := LeadingNumber(WordAt(NodeArea17, 2));
                    if (Idx<0) or (Idx>10) and (Idx<>255) then begin
                      Idx := -1;
                    end;
                  end else if WordAt(UpdateApmiApmo4(NodeArea17), 1)='@DIALPREFIX' then begin
                    Letter2 := char(LeadingNumber(WordAt(NodeArea17, 2)));
                    if (Letter2<#1) or (Letter2>#10) then begin
                      Letter2 := chr(0);
                    end;
                  end else if WordAt(UpdateApmiApmo4(NodeArea17), 1)='@PHONE' then begin
                    Temp64 := TrimLeft(TrimRight(SkipWord(NodeArea17, 1)));
                  end else if (NodeArea17Value<>0) and not (ImpoArea13 in [37, 59]) and TermKeysGetTermKeys12(WordAt(
  NodeArea17, 1),
    FidoArea46View3) then begin
                    FidoArea18 := true;
                    if Idx<>(-1) then begin
                      char(Arg3) := Letter3;
                    end;
                    if Letter2>#0 then begin
                      char(Arg10) := Letter2;
                    end;
                    if Value41<>0 then begin
                      NodeArea20 := Temp64;
                    end;
                    { Extract the required part of the string. }
                    TStr80(Arg14) := copy(WordAt(NodeArea17, 2), 1, 25);
                    FidoArea28View := copy(WordAt(NodeArea17, 3), 1, 8);
                  end;
                end;
              end;
              close(PbFiArea18);
              NodeArea8 := ioresult;
            end;
            NodeListGetNodeList9 := true;
            TStr80(Arg13) := NodeArea20;
          end;
        end else begin
          TermKeysUpdateTermKeys19('Error opening nodelist: '+Temp60, 1);
        end;
      end;
      inc(Value33);
    until (Value34<>0) or ((Value33>8) or (LastKey=27));              { Check the keyboard input. }
    if LastKey<>27 then begin
      if Value34=0 then begin
        TermKeysUpdateTermKeys19('Could not find system', 1);
        NodeListGetNodeList9 := false;
      end;
      LastKey := 0;
    end;
    FaxArea12 := FileArea19;
  end;


begin
  char(Arg3) := chr(255);
  char(Arg10) := NodeArea14;
  longint(Arg8) := 0;
  NodeListGetNodeList9 := false;
  FidoArea27 := 0;
  byte(Arg) := 0;
  if (ArgView8<>0) and (ArgView9.f=255) then begin
    Value30 := 0;
    delete(Arg5, 1, 1);                                               { Remove characters from the string. }
  end;
  if ArgView8=0 then begin
    CallArea4 := 1;
    if NodeArea10=0 then begin
      CallArea4 := 2;
    end;
    HostArea27 := 79;
    ModeArea22 := 70;
    ModeArea23 := 76;
    ModeArea24 := 78;
    ModeArea25 := 77;
    FileArea19 := DialogsGetDialogs24(' Destination ', '^'+LongStr(word(ord(ModeArea37)))+'O^'+LongStr(word(ord(
  UserArea28)))+'utbound',
    '^'+LongStr(word(ord(ModeArea37)))+'F^'+LongStr(word(ord(UserArea28)))+'avourites', '^'+LongStr(word(ord(
    ModeArea37)))+'L^'+LongStr(word(ord(UserArea28)))+'ast called', '^'+LongStr(word(ord(ModeArea37)))+'N^'+LongStr(word(
    ord(UserArea28)))+'odelist', '^'+LongStr(word(ord(ModeArea37)))+'M^'+LongStr(word(ord(UserArea28)))+'anual', 6, ord(
    CallArea4Ch));
  end else begin
    NodeArea18 := Arg5;
    NodeListCloseClose3(0);
    FileArea19 := chr(6);
  end;
  case FileArea19 of
    #1: begin
      if NodeArea10>0 then begin
        FileArea19 := ShowNodeList;
        if FileArea19<>#0 then begin
          if PFields23(NodeArea9)^.f[ord(FileArea19)].a<>'MAN' then begin
            Arg6 := PItems2(NodeArea9)^[ord(FileArea19)].a;
            FidoArea17 := ord(FileArea19);
            NodeArea18 := TermKeysGetTermKeys9(PItems5(NodeArea9)^[ord(FileArea19)].a);
            NodeListCloseClose3(1);
            { Check the keyboard input. }
            if (LastKey=0) and (pos('-UNPUBLISHED-', UpdateApmiApmo4(TStr80(Arg13)))<>0) then begin
              LastKey := 65248;
              NodeListGetNodeList9 := false;
            end;
          end else begin
            FidoArea27 := 1;
          end;
        end;
      end else begin
        TermKeysUpdateTermKeys19('Nothing in outbound', 1);
      end;
    end;
    #2: begin
      getmem(Addr4, 780);                                             { Allocate the work area. }
      assign(Temp57, StarArea18+'FVN');
      reset(Temp57, 780);
      if ioresult<>0 then begin
        fillchar(PByte(Addr4)^, 780, 0);
        rewrite(Temp57, 780);
        if ioresult=0 then begin
          write(Temp58, PByteArray2(Addr4)^);
          close(Temp57);
          NodeArea8 := ioresult;
        end;
      end else begin
        read(Temp58, PByteArray2(Addr4)^);
        close(Temp57);                                                { Release the file handle. }
        NodeArea8 := ioresult;
      end;
      WinPickUpdateWinPick17;
      OpenWindow(CentreCol-33, 2, char(CentreCol+33), char(23), ProtArea10, NodeArea11, 3, 1, NodeArea11, ' Favourites ');
      UserArea76 := ProtArea10;
      WindowsUpdateWindows44(4, 0, ModeArea2+RepeatChar(ord(DialArea4), 20)+ModeArea3);
      WindowsUpdateWindows44(38, 0, ModeArea2+RepeatChar(ord(DialArea4), 20)+ModeArea3);
      WriteAt(52, 21, HostArea4+' E = Edit '+HostArea3);
      ColourRect(53, 21, 62, 21, ord(NodeArea11));
      UserArea76 := NodeArea11;
      WindowsUpdateWindows44(2, 1, '1234567890ABCDFGHIJK');
      for Value28 := 1 to 20 do begin
        if not TermKeysGetTermKeys11(PItems9(Addr4)^[Value28].a) then begin
          { Display the text with its screen attribute. }
          WriteColourAt(6, Value28, NodeArea11, PFields34(Addr4)^.f[Value28].a);
          WriteColourAt(40, Value28, ScrArea17, TermKeysGetTermKeys9(PItems9(Addr4)^[Value28].a));
        end;
      end;
      Value28 := 1;
      repeat
        ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
        ModeArea := 1;
        ModeArea35 := 69;
        PbFiArea2 := '1234567890ABCDFGHIJK';
        move(HostArea11, HostArea27, ord(PbFiArea2Ch));               { Copy the data to the destination. }
        LastKey := PickItem(1, 20, Value28, ord(ModeArea38), 5, 37, 0);
        if LastKey=69 then begin
          LastKey := WinPickGetWinPick22(6, Value28, NodeArea11, NodeArea11, 30, PFields34(Addr4)^.f[Value28].a,
  SetuArea);
          if LastKey<>27 then begin
            PbFiArea2 := TermKeysGetTermKeys9(PItems9(Addr4)^[Value28].a);
            LastKey := WinPickGetWinPick22(40, Value28, ScrArea17, ScrArea17, 20, PbFiArea2, [46..58]);
            ClearTermKeys(PbFiArea2, PItems8(Addr4)^[Value28].a);
            if TermKeysGetTermKeys11(PItems9(Addr4)^[Value28].a) then begin
              WriteAt(40, Value28, RepeatChar(32, 20));
            end;
          end;
          if LastKey=13 then begin                                    { Check the keyboard input. }
            rewrite(Temp57, 780);
            if ioresult=0 then begin
              write(Temp58, PByteArray2(Addr4)^);
              close(Temp57);
              NodeArea8 := ioresult;
            end;
          end;
          LastKey := 0;
        end;
      { Check the keyboard input. }
      until (LastKey=13) and not TermKeysGetTermKeys11(PItems9(Addr4)^[Value28].a) or (LastKey=27);
      CloseWindow;
      WinPickUpdateWinPick18;
      if LastKey=13 then begin
        Arg6 := PItems8(Addr4)^[Value28].a;
        NodeArea18 := TermKeysGetTermKeys9(PItems9(Addr4)^[Value28].a);
        freemem(Addr4, 780);
        NodeListCloseClose3(0);
      end else begin
        freemem(Addr4, 780);
      end;
      if LastKey=27 then begin                                        { Check the keyboard input. }
        NodeListGetNodeList9 := false;
      end;
    end;
    #3: begin
      assign(Temp57, StarArea18+'NOD');
      reset(Temp57, 780);
      if ioresult<>0 then begin
        TermKeysUpdateTermKeys19('No numbers have been called', 1);
      end else begin
        getmem(Addr4, 780);                                           { Allocate the work area. }
        read(Temp58, PByteArray2(Addr4)^);
        if ioresult<>0 then begin
          fillchar(PByte(Addr4)^, 780, 0);
        end;
        close(Temp57);
        NodeArea8 := ioresult;
        Value29 := 20;
        for Value28 := 1 to 20 do begin
          if (PItems8(Addr4)^[Value28].a=0) and ((PFields29(Addr4)^.f[Value28].a=0) and ((PFields30(Addr4)^.f[Value28].a=
  0) and (PFields31(
    Addr4)^.f[Value28].a=0))) then begin
            dec(Value29);
          end;
        end;
        if Value29=0 then begin
          TermKeysUpdateTermKeys19('No addresses to call', 1);
          freemem(Addr4, 780);                                        { Return the work area to the heap. }
        end else begin
          WinPickUpdateWinPick17;
          OpenWindow(CentreCol-30, 2, char(CentreCol+30), char(23), ProtArea10, NodeArea11, 3, 1, NodeArea11,
  ' Last called ');
          UserArea76 := ProtArea10;
          WindowsUpdateWindows44(34, 0, ModeArea2+RepeatChar(ord(DialArea4), 20)+ModeArea3);
          for Value28 := 1 to 20 do begin
            if not TermKeysGetTermKeys11(PItems9(Addr4)^[Value28].a) then begin
              WriteColourAt(2, Value28, NodeArea11, PFields34(Addr4)^.f[Value28].a);
              WriteColourAt(36, Value28, ScrArea17, TermKeysGetTermKeys9(PItems9(Addr4)^[Value28].a));
            end else begin
              CnstArea2View[Value28] := false;
            end;
          end;
          SetuArea9 := 0;
          ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
          Value28 := 1;
          { Check the keyboard input. }
          LastKey := PickItem(1, 20, Value28, ord(ModeArea38), 1, 33, 0);
          CloseWindow;
          WinPickUpdateWinPick18;
          if LastKey=13 then begin
            Arg6 := PItems8(Addr4)^[Value28].a;
            NodeArea18 := TermKeysGetTermKeys9(PItems9(Addr4)^[Value28].a);
            freemem(Addr4, 780);
            NodeListCloseClose3(1);
          end else begin
            freemem(Addr4, 780);
          end;
          if LastKey=27 then begin                                    { Check the keyboard input. }
            NodeListGetNodeList9 := false;
          end;
        end;
      end;
    end;
    #4: begin
      SetuArea8 := 1;
      UserArea12 := TermKeysGetTermKeys30(FidoArea39, 'Node or searchstring', 25, SetuArea);
      NodeArea18 := FidoArea39;
      SetuArea8 := 0;
      if (UserArea12<>27) and (NodeArea18Value<>0) then begin
        NodeListCloseClose3(1);
      end;
      if LastKey=27 then begin                                        { Check the keyboard input. }
        NodeListGetNodeList9 := false;
      end;
    end;
    #5: begin
      if Arg16<>0 then begin
        KeysArea17Value := 0;
        byte(Arg14) := 0;
        UserArea12 := TermKeysGetTermKeys30(NodeArea15, 'Number or Phone entry (P+num, P12,P14)', 40, SetuArea);
        NodeArea18 := NodeArea15;
        if (UserArea12<>27) and (NodeArea18Value<>0) then begin
          if SetuArea10=187 then begin
            FidoArea27 := 1;
            if NodeArea19 in [80, 112] then begin
              if FidoArea16=0 then begin
                PhoneUISetSize;
              end;
              { Extract the required part of the string. }
              CallArea4 := LeadingNumber(copy(NodeArea18, 2, 255));
              if (CallArea4>=1) and (CallArea4<=PbFiArea3) then begin
                TStr80(Arg13) := PFields38(FidoArea32View[CallArea4])^.f;
                char(Arg3) := PFields39(FidoArea32View[CallArea4])^.f;
                char(Arg10) := PFields40(FidoArea32View[CallArea4])^.f;
                TStr80(Arg14) := copy(PFields41(FidoArea32View[CallArea4])^.f, 1, 8);
                if TermKeysGetTermKeys30(byte(Arg14), 'Password', 10, SetuArea)=13 then begin
                  NodeListGetNodeList9 := true;
                end;
              end else begin
                TermKeysUpdateTermKeys19('Not in phonebook', 1);
              end;
            end else begin
              TStr80(Arg13) := NodeArea18;
              NodeListGetNodeList9 := true;
            end;
          end else begin
            ShowDialogsConfiguration;
          end;
        end;
      end else if SetuArea10=187 then begin
        FidoArea27 := 1;
        NodeListGetNodeList9 := true;
      end else begin
        ShowDialogsConfiguration;
      end;
    end;
  end;
end;


{ Write "Remove file". }
procedure NodeListSetFile;
var
  Value9: word;
  Temp67: word;  { ShowDialogs result }
  Letter4: boolean;  { letter4 }

begin
  if NodeArea10>0 then begin
    Value9 := 1;
    ModeArea := 1;
    ModeArea35 := 339;
    Value9 := ord(ShowNodeList);
    if Value9=0 then begin
      exit;
    end;
    if PFields13(NodeArea9)^.f[Value9].a<>0 then begin
      PbFiArea2 := 'MANUAL';
    end else begin
      PbFiArea2 := TermKeysGetTermKeys9(PItems5(NodeArea9)^[Value9].a);
    end;
    if ConfirmChoice('Are you sure you want to kill entry '+PbFiArea2, 0, 1) then begin
      if PFields13(NodeArea9)^.f[Value9].a<>0 then begin
        { Associate the file with its DOS name. }
        assign(ImpoArea12, NodeArea13+'MANUMAIL.'+PFields23(NodeArea9)^.f[Value9].a);
        erase(ImpoArea12);
        NodeArea8 := ioresult;
      end else begin
      case PFields24(NodeArea9)^.f[Value9].a of
        0, 2: begin
          assign(ImpoArea12, NodeListExpandPath2(PItems5(NodeArea9)^[Value9].a)+PFields23(NodeArea9)^.f[Value9].a);
          erase(ImpoArea12);
          NodeArea8 := ioresult;
        end;
      else
        if PFields24(NodeArea9)^.f[Value9].a in [1, 3] then begin
          { Associate the file with its DOS name. }
          assign(PbFiArea18, NodeListExpandPath2(PItems5(NodeArea9)^[Value9].a)+PFields23(NodeArea9)^.f[Value9].a);
          reset(PbFiArea18);
          if ioresult=0 then begin
            {$I+}while not eof(PbFiArea18) do begin{$I-}
              {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
              if (PbFiArea2Ch<>#0) and (HostArea11 in ['#', '^']) then begin
                Letter4 := HostArea11='^';
                delete(PbFiArea2, 1, 1);
                if (pos('\', PbFiArea2)<>0) or (pos(':', PbFiArea2)<>0) then begin
                  assign(ImpoArea12, PbFiArea2);
                end else begin
                  { Associate the file with its DOS name. }
                  assign(ImpoArea12, NodeListExpandPath(PItems2(NodeArea9)^[Value9].a)+PbFiArea2);
                end;
                if not Letter4 then begin
                  Temp67 := ShowDialogs('Remove file '+PbFiArea2, 'Delete', 'Truncate', 0, 1);
                  if Temp67=1 then begin
                    erase(ImpoArea12);
                    NodeArea8 := ioresult;
                  end else if Temp67=2 then begin
                    rewrite(ImpoArea12, 1);
                    close(ImpoArea12);
                    NodeArea8 := ioresult;                            { Check the file operation. }
                  end;
                end else if ConfirmChoice('Delete '+PbFiArea2, 0, 1) then begin
                  erase(ImpoArea12);
                  NodeArea8 := ioresult;
                end;
              end;
            end;
            close(PbFiArea18);
            assign(ImpoArea12, NodeListExpandPath2(PItems5(NodeArea9)^[Value9].a)+PFields23(NodeArea9)^.f[Value9].a);
            erase(ImpoArea12);                                        { Remove the file from disk. }
            NodeArea8 := ioresult;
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


{ Write "Manual" and other text. }
procedure NodeListUpdateNodeList5;
var
  Letter: char;  { letter }
  Value9: byte;
  Temp68: string;  { temp68 }
  Temp69: longint;  { temp69 }
  Value42: byte;
  Value43: byte;
  Temp70: TStr25;  { temp70 }

  { Write "More (Y/n)" and other text. }
  procedure NodeListWriteWrite;

  begin
    if Value9>ord(ScreenRows)-11 then begin                           { Allow for the current screen height. }
      Value9 := 0;
      UserArea76 := ModeArea37;
      {$I+}write(StdOutput, '   More (Y/n) '); {$I-}
      LastKey := GetWinPick10(ScreSaveGetScreSave);
      UserArea76 := SetuArea17;
      {$I+}write(StdOutput, #13'              '#13); {$I-}
      if (LastKey=78) or (LastKey=27) then begin
        LastKey := 27;
      end else begin
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    end;
  end;


begin
  if NodeArea10>0 then begin
    Letter := ShowNodeList;
    if Letter<>#0 then begin
      { Save the screen for the dialogue. }
      OpenWindow(1, 1, ScreenCols, char(ord(ScreenRows)-1), UserArea26, UserArea28, 3, 0, UserArea27, ' Point system ');
      UserArea76 := SetuArea17;
      if PFields13(NodeArea9)^.f[ord(Letter)].a<>0 then begin
        {$I+}writeln(StdOutput, ' Manual'); {$I-}
      end else begin
        {$I+}write(StdOutput, ' '+TermKeysGetTermKeys9(PItems5(NodeArea9)^[ord(Letter)].a)); {$I-}
        FileArea55 := 0;
        if NodeListGetNodeList9(NodeArea17Value, PbSeArea418, FidoArea44, PbSeArea419, 0, LongStr(PFields15(
  NodeArea9)^.f[ord(Letter)].a)+'/'+LongStr(PFields16(
    NodeArea9)^.f[ord(Letter)].a), PItems2(NodeArea9)^[ord(Letter)].a, Temp69, Value42, Value43, Temp70) then begin
          {$I+}writeln(StdOutput, ', '+NodeArea18+', '+PbSeArea419); {$I-}
          {$I+}writeln(StdOutput, ' Number: '''+NodeArea20+''', Password: '''+PbSeArea418+''''+' MinBaud: '+LongStr(
  Temp69)); {$I-}
          {$I+}write(StdOutput, ' Dial: '''+CnstArea12View[Value42].a+Temp70+''' + '''+NodeArea17+''' + '''+ModeArea40+
  ''''); {$I-}
        end;
        {$I+}writeln(StdOutput); {$I-}
        {$I+}writeln(StdOutput, ' Device: '+DeviDialGetError(Value43)); {$I-}
        {$I+}write(StdOutput, ' Country guess: '); {$I-}
        if pos(PbSeArea106, NodeArea20)=1 then begin                  { Locate the text in the string. }
          delete(NodeArea20, 1, PbSeArea106Value);
          CallArea4 := pos('-', NodeArea20);
          {$I+}writeln(StdOutput, GetCountry5(LeadingNumber(copy(NodeArea20, 1, CallArea4-1)))); {$I-}
        end else begin
          {$I+}writeln(StdOutput, GetCountry5(PbSeArea57)); {$I-}
        end;
        {$I+}writeln(StdOutput); {$I-}
      end;
      WriteColourAt(9, 6, ModeArea37, 'Size  Filename');
      UpdateOpCrt9(2, 8, ord(ScreenCols)-1, ord(ScreenRows)-1-1);
      UpdateOpCrt5(1, 1);
      { Extract the required part of the string. }
      if copy(PFields23(NodeArea9)^.f[ord(Letter)].a, 2, 2)='UT' then begin
        UserArea76 := UserArea28;
        FindFirst(NodeListExpandPath2(PItems5(NodeArea9)^[ord(Letter)].a)+PFields23(NodeArea9)^.f[ord(Letter)].a, 32,
  PbSeArea408);
        {$I+}writeln(StdOutput, StrUtilCopyText3(NodeArea16, 12)+'  '+NodeListExpandPath2(PItems5(NodeArea9)^[ord(
  Letter)].a)+PFields23(NodeArea9)^.f[ord(
    Letter)].a); {$I-}
        CallArea4 := ord(ShowDialogs2('Inspect file', 'PKTVIEW', 'External viewer', 'Countries', 0, 1));
        if CallArea4=1 then begin
          PktViewUpdatePktView2(NodeListExpandPath2(PItems5(NodeArea9)^[ord(Letter)].a)+PFields23(NodeArea9)^.f[ord(
  Letter)].a+ImpoArea3Text);
        end else if CallArea4=2 then begin
          if ReportDialogsList(NodeListExpandPath2(PItems5(NodeArea9)^[ord(Letter)].a)+PFields23(NodeArea9)^.f[ord(
  Letter)].a, 0) then begin
          end;
        end else if CallArea4=3 then begin
          RunDialogs2;
        end;
      end else begin
        UserArea76 := UserArea28;
        if PFields13(NodeArea9)^.f[ord(Letter)].a<>0 then begin
          ImpoArea3Text := NodeListExpandPath(NodeArea12)+'MANUMAIL.'+PFields23(NodeArea9)^.f[ord(Letter)].a;
        end else begin
          ImpoArea3Text := NodeListExpandPath2(PItems5(NodeArea9)^[ord(Letter)].a)+PFields23(NodeArea9)^.f[ord(Letter)].a;
        end;
        FindFirst(ImpoArea3Text, 32, PbSeArea408);                    { Start the directory search. }
        {$I+}writeln(StdOutput, StrUtilCopyText3(NodeArea16, 12)+'  '+ImpoArea3Text); {$I-}
        UserArea76 := SetuArea17;
        assign(PbFiArea18, ImpoArea3Text);
        reset(PbFiArea18);
        if ioresult=0 then begin
          LastKey := 0;
          Value9 := 0;
          while not eof(PbFiArea18) and (LastKey=0) do begin
            readln(PbFiArea18, PbFiArea2);
            if PFields24(NodeArea9)^.f[ord(Letter)].a=2 then begin
              writeln(StdOutput, '              '+PbFiArea2);         { Finish the output line. }
              inc(Value9);
              NodeListWriteWrite;
            end else begin
              UserArea12 := 0;
              if HostArea11='#' then begin
                UserArea12 := 1;
              end else if HostArea11='^' then begin
                UserArea12 := 2;
              end;
              if UserArea12>0 then begin
                delete(PbFiArea2, 1, 1);                              { Remove characters from the string. }
              end;
              FindFirst(PbFiArea2, 32, PbSeArea408);
              while DosStatus=0 do begin
                write(StdOutput, StrUtilCopyText3(NodeArea16, 12)+'  '+AddBackslash(ApmiApmoGetApmiApmo8(PbFiArea2))+
  FileArea51+' ');
                if UserArea12=1 then begin
                  writeln(StdOutput, '(Truncate)');
                end else if UserArea12=2 then begin
                  writeln(StdOutput, '(Delete)');
                end else begin
                  writeln(StdOutput);                                 { Finish the output line. }
                end;
                FindNext(PbSeArea408);
                inc(Value9);
                NodeListWriteWrite;
              end;
            end;
          end;
          close(PbFiArea18);
          NodeArea8 := ioresult;
          if PFields24(NodeArea9)^.f[ord(Letter)].a<>2 then begin
            UserArea76 := ModeArea37;
            {$I+}writeln(StdOutput, StrUtilCopyText3(PFields20(NodeArea9)^.f[ord(Letter)].a, 12)+'  Total'); {$I-}
          end;
          LastKey := ScreSaveGetScreSave;                             { Check the keyboard input. }
          CallArea4 := ord(ShowDialogs2('Inspect file', 'Edit file', 'Countries', 'Exit', 0, 1));
          if CallArea4=2 then begin
            RunDialogs2;
          end else if CallArea4=1 then begin
            assign(PbFiArea18, ImpoArea3Text);
            assign(FidoArea42, copy(ImpoArea3Text, 1, ImpoArea3-1)+'$');
            reset(PbFiArea18);
            rewrite(FidoArea42);
            writeln(FidoArea42, '; Terminate request/send notes');
            if PFields24(NodeArea9)^.f[ord(Letter)].a=2 then begin
              { Finish the output line. }
              writeln(FidoArea42, '; If the file requires a password: SECRET.ZIP !password');
            end else begin
              writeln(FidoArea42, '; A ''^''/''#'' before the filename means delete/zero file after it has been sent');
            end;
            writeln(FidoArea42, '; All blank lines and lines starting with a '';'' are removed');
            writeln(FidoArea42, chr(59));
            while not eof(PbFiArea18) do begin
              readln(PbFiArea18, Temp68);
              writeln(FidoArea42, Temp68);
            end;
            close(PbFiArea18);                                        { Release the file handle. }
            close(FidoArea42);
            erase(PbFiArea18View);
            rename(FidoArea42View, ImpoArea3Text);
            NodeArea8 := ioresult;
            if ReportDialogsEditor(ImpoArea3Text) then begin
            end;
            DialogsAssignFile(ImpoArea3Text, char(59));
          end;
        end else begin
          UserArea76 := char(ord(ModeArea37) or 128);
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


{ Write "Change outbound mail for" and other text. }
procedure NodeListUpdateNodeList6(Arg: word);
var
  Temp67: TByteArray4;  { temp67 }
  Letter4: char;  { letter4 }
  Value22: byte;
  Temp69: string;  { temp69 }
  Temp4: TByteArray36;  { temp4 }
  ArgView: char absolute Arg;

  { Write "Change outbound mail for" and other text. }
  function NodeListSetMail(Arg21: TStr79; Arg17: TStr79): boolean;
  var
    Temp71: TByteArray128;  { temp71 }
    Temp72: TByteArray128;  { temp72 }
    Temp73: TByteArray2;  { temp73 }
    Num18: word;
    ArgView5: byte absolute Arg17;
    Temp74: TFields6 absolute Temp71;  { file used by NodeListSetMail }
    Temp75: TFields6 absolute Temp72;  { file used by NodeListSetMail }

  begin
    NodeListSetMail := false;
    FindFirst(Arg17, 32, PbSeArea408);                                { Start the directory search. }
    if DosStatus=0 then begin
      NodeListSetMail := true;
      if copy(Arg17, ArgView5-1, 2)='UT' then begin
        if ConfirmChoice('Merge bundles ?', 0, 1) then begin
          assign(Temp74, Arg17);
          assign(Temp75, Arg21);
          reset(Temp74, 1);
          reset(Temp75, 1);
          seek(Temp74, filesize(Temp74)-2);
          seek(Temp75, 58);                                           { Position the file before the next transfer. }
          repeat
            blockread(Temp75, FidoArea43, 4096, Num18);
            blockwrite(Temp74, FidoArea43, Num18);
          until Num18<>4096;
          close(Temp74);
          close(Temp75);
          erase(Temp75);
          NodeArea8 := ioresult;
        end;
      end else if ConfirmChoice('Mail already exist for this node, append to end of that ?', 0, 1) then begin
        assign(PbFiArea18, Arg17);                                    { Associate the file with its DOS name. }
        append(PbFiArea18);
        NodeArea8 := ioresult;
        if NodeArea8=0 then begin
          assign(FidoArea42, Arg21);
          reset(FidoArea42);
          if ioresult=0 then begin
            while not eof(FidoArea42) do begin
              readln(FidoArea42, Temp69);
              writeln(PbFiArea18, Temp69);
            end;
            close(FidoArea42);                                        { Release the file handle. }
            erase(FidoArea42View);
          end;
          close(PbFiArea18);
          NodeArea8 := ioresult;
        end else begin
          TermKeysUpdateTermKeys19('Could not append : '+FormatDialogsError(NodeArea8), 1);
        end;
      end;
    end;
  end;


begin
  if NodeArea10<>0 then begin
    if Arg>0 then begin
      Letter4 := ArgView;
    end else begin
      Letter4 := ShowNodeList;
    end;
    if Letter4<>#0 then begin
      Value22 := 0;
      if Arg=0 then begin
        if PFields24(NodeArea9)^.f[ord(Letter4)].a=2 then begin
          Value22 := 2;
        end else begin
          Value22 := ShowDialogs('Change outbound mail for '+TermKeysGetTermKeys9(PItems5(NodeArea9)^[ord(Letter4)].a),
  'Change status',
    'Change destination', 0, 1);
        end;
      end else begin
        Value22 := 2;
      end;
      if Value22<>0 then begin
        case Value22 of
          1: begin
            if PFields44(NodeArea9)^.f[ord(Letter4)].a=85 then begin
              ImpoArea3Text := 'UT';
            end else begin
              ImpoArea3Text := 'LO';
            end;
            if PFields45(NodeArea9)^.f[ord(Letter4)].a=67 then begin
              CallArea4 := 2;
            end else begin
              CallArea4 := 1;
            end;
            CallArea4 := ShowDialogs('Change status to what ?            ', 'Crash (.C'+ImpoArea3Text+
  ' = Send mail/files)',
    'Hold  (.H'+ImpoArea3Text+' = Do not send mail/files)', 0, ord(CallArea4Ch));
            if CallArea4<>0 then begin
              PbFiArea2 := NodeListExpandPath2(PItems5(NodeArea9)^[ord(Letter4)].a);
              if CallArea4=1 then begin
                PbFiArea2 := PbFiArea2+'C'+ImpoArea3Text;
              end else begin
                PbFiArea2 := PbFiArea2+'H'+ImpoArea3Text;
              end;
              if not NodeListSetMail(NodeListExpandPath2(PItems5(NodeArea9)^[ord(Letter4)].a)+PFields23(NodeArea9)^.f[ord(
  Letter4)].a, PbFiArea2) then begin
                { Associate the file with its DOS name. }
                assign(PbFiArea18, NodeListExpandPath2(PItems5(NodeArea9)^[ord(Letter4)].a)+PFields23(NodeArea9)^.f[ord(
  Letter4)].a);
                rename(PbFiArea18View, PbFiArea2);
                NodeArea8 := ioresult;
                if NodeArea8<>0 then begin
                  TermKeysUpdateTermKeys19(FormatDialogsError(NodeArea8), 1);
                end;
              end;
            end;
          end;
          2: begin
            if PFields24(NodeArea9)^.f[ord(Letter4)].a=2 then begin
              if PFields13(NodeArea9)^.f[ord(Letter4)].a<>0 then begin
                if not ConfirmChoice('Change destination for MANUAL request', 0, 1) then begin
                  exit;
                end;
              end else if not ConfirmChoice('Change destination for '+TermKeysGetTermKeys9(PItems5(NodeArea9)^[ord(
  Letter4)].a), 0, 1) then begin
                exit;
              end;
            end;
            FidoArea18 := NodeListGetNodeList9(NodeArea17Value, PbSeArea418, FidoArea44, PbSeArea419, 0, '',
  CnstArea19View[FidoArea37].a, Temp67, InfoArea3, SessArea10, Temp4);
            ClearTermKeys(WordAt(FidoArea44View, 1), FidoArea46);
            if (PItems2(NodeArea9)^[ord(Letter4)].a<>FidoArea46) or ((PFields15(NodeArea9)^.f[ord(
  Letter4)].a<>FidoArea47) or ((PFields16(NodeArea9)^.f[ord(
    Letter4)].a<>FidoArea48) or ((PFields17(NodeArea9)^.f[ord(Letter4)].a<>FidoArea49) or ((FidoArea27<>0) and (PFields13(
  NodeArea9)^.f[ord(Letter4)].a=0) or (
    FidoArea27=0) and (PFields13(NodeArea9)^.f[ord(Letter4)].a<>0))))) then begin
              if not FidoArea18 and not TermKeysGetTermKeys11(FidoArea46View3) then begin
                FidoArea18 := ConfirmChoice('Change anyway to '+TermKeysGetTermKeys9(FidoArea46View3)+' ?', 0, 0);
              end;
              if FidoArea18 then begin
                FidoArea18 := false;
                if PFields13(NodeArea9)^.f[ord(Letter4)].a<>0 then begin
                  PbFiArea2 := NodeListExpandPath(NodeArea12)+'MANUMAIL.'+PFields23(NodeArea9)^.f[ord(Letter4)].a;
                end else begin
                  PbFiArea2 := NodeListExpandPath2(PItems5(NodeArea9)^[ord(Letter4)].a)+PFields23(NodeArea9)^.f[ord(
  Letter4)].a;
                end;
                if FidoArea27<>0 then begin
                  FidoArea18 := NodeListSetMail(PbFiArea2, NodeListExpandPath(NodeArea12)+'MANUMAIL.'+PFields23(
  NodeArea9)^.f[ord(Letter4)].a);
                end else begin
                  FidoArea18 := NodeListSetMail(PbFiArea2, NodeListExpandPath2(FidoArea46View3)+PFields23(
  NodeArea9)^.f[ord(Letter4)].a);
                end;
                if not FidoArea18 then begin
                  { Start the directory search. }
                  FindFirst(NodeListExpandPath3(FidoArea46View3)+'*.*', 32, PbSeArea408);
                  if DosStatus=3 then begin
                    FaxTablGetFaxTabl6(NodeListExpandPath3(FidoArea46View3));
                  end;
                  if PFields13(NodeArea9)^.f[ord(Letter4)].a<>0 then begin
                    assign(ImpoArea12, NodeListExpandPath(FidoArea46)+'MANUMAIL.'+PFields23(NodeArea9)^.f[ord(
  Letter4)].a);
                  end else begin
                    assign(ImpoArea12, NodeListExpandPath2(PItems5(NodeArea9)^[ord(Letter4)].a)+PFields23(
  NodeArea9)^.f[ord(Letter4)].a);
                  end;
                  if FidoArea27<>0 then begin
                    { Change the DOS filename. }
                    rename(ImpoArea12, NodeListExpandPath(NodeArea12)+'MANUMAIL.'+PFields23(NodeArea9)^.f[ord(
  Letter4)].a);
                  end else begin
                    rename(ImpoArea12, NodeListExpandPath2(FidoArea46View3)+PFields23(NodeArea9)^.f[ord(Letter4)].a);
                  end;
                  NodeArea8 := ioresult;
                  if NodeArea8<>0 then begin
                    TermKeysUpdateTermKeys19(FormatDialogsError(NodeArea8), 1);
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
