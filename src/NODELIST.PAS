{ Nodelist / outbound / PKT bundling. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit NodeList;
interface
uses TTypes;
function NodeListExpandPath(Arg: word): string;
function NodeListExpandPath3(Arg: TByteArray8): TStr79;
function NodeListExpandPath2(Arg: TByteArray8): TStr79;
procedure RunNodeList2(Arg: byte);
function RunNodeList3(var Arg; var Arg2; var Arg3; var Arg4; var Arg5; Arg6: byte; Arg7: string; Arg8: word): byte;
procedure NodeListUpdate;
procedure NodeListUpdate2;
procedure NodeListUpdate4;
procedure DrawNodeList(Arg: byte);
function ShowNodeList: byte;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermMain, Dialogs, PhoneIO, TermUtil, FileAttr, FileUtil, WinPick, KeyInput,
  Windows, StrUtil, HexTools, Country, StrCase, OpCrt;
type
  TBlock0=array[1..2] of TByteArray21; PField=^TBlock0;
  TBlock12=record case byte of 0: (p: array[0..17] of byte; v: array[1..2] of record v: byte; f: array[1..20] of byte end)
end; PField2=^TBlock12;
  TBlock2=record case byte of 0: (p: array[0..1] of byte; v: array[1..2] of record v: word; f: array[1..19] of byte end)
end; PField3=^TBlock2;
  TBlock4=record case byte of 0: (p: array[0..3] of byte; v: array[1..2] of record v: word; f: array[1..19] of byte end)
end; PField4=^TBlock4;
  TBlock6=record case byte of 0: (p: array[0..5] of byte; v: array[1..2] of record v: word; f: array[1..19] of byte end)
end; PField5=^TBlock6;
  TBlock8=record case byte of 0: (p: array[0..7] of byte; v: array[1..2] of record v: TStr3; f: array[1..17] of byte end)
end; PField6=^TBlock8;
  TBlock9=record case byte of 0: (p: array[0..8] of byte; v: array[1..2] of record v: byte; f: array[1..20] of byte end)
end; PField7=^TBlock9;
  TDataFields=record case byte of 0: (p: array[0..9] of byte; v: array[1..2] of record v: byte; f: array[1..20] of byte
  end)
end; PField8=^TDataFields;
  TDataFields2=record case byte of 0: (p: array[0..11] of byte; v: array[1..2] of record v: word; f: array[1..19] of byte
  end)
end; PField9=^TDataFields2;
  TDataFields3=record case byte of 0: (p: array[0..13] of byte; v: array[1..2] of record v: longint; f: array[1..17] of
  byte
end) end; PField10=^TDataFields3;
  TDataFields4=record case byte of 0: (z: array[1..21] of byte); 1: (v: array[0..1] of byte) end;
var
  ConfBuf2View: ZSet absolute ConfBuf2;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  MonthAbbrevBuffer: array[0..1] of TStr3 absolute MonthAbbrev;
  Slot28: byte absolute FileMode;
  NodeTotalPtr: pointer absolute NodeTotal;
  FidoFlag7View: TStr8 absolute FidoFlag7;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  UtilArea4Value: byte absolute UtilArea4;
  DialArea29Buffer: array[0..1] of TStr30 absolute DialArea29;
  InfoBuf6View: TStr30 absolute InfoBuf6;
  UtilFlag13View: TStr46 absolute UtilFlag13;
  Slot43: array[0..1] of record v: word; f: array[1..188] of byte end absolute ImpoBuf;
  Slot101: array[0..1] of record v: byte; f: array[1..25] of byte end absolute UserBuf14;
  UserArea12Buffer: array[0..1] of TStr25 absolute UserArea12;
  UserBuf15Buffer: array[0..1] of TStr25 absolute UserBuf15;
  UserBuf16Buffer: array[0..1] of TStr25 absolute UserBuf16;
  NodeFlag8Text: string absolute NodeFlag8;
  PhonStreamValue: byte absolute PhonStream;
  PhonStreamView: file absolute PhonStream;
  FidoArea2File: text absolute FidoArea2;
  CallNumValue: byte absolute CallNum;
  SetuNum4Value: byte absolute SetuNum4;
  CallTotal5Value: byte absolute CallTotal5;
  ImpoFlag8Text: string absolute ImpoFlag8;
  UIFlag41Text: string absolute UIFlag41;
  HostFlag41View: TStr79 absolute HostFlag41;
  FidoArea5Value: byte absolute FidoArea5;
  NodeFlag10View: TStr79 absolute NodeFlag10;
  NodeArea3Buffer: array[0..1] of byte absolute NodeArea3;
  NodeArea3Value: byte absolute NodeArea3;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  FidoFlag28Buffer: array[0..1] of byte absolute FidoFlag28;
  FidoFlag28Text: string absolute FidoFlag28;
  ProgFlagView: TStr80 absolute ProgFlag;
  FidoFlag30Word: word absolute FidoFlag30;
  FidoFlag30View: TByteArray8 absolute FidoFlag30;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Extract the required part of the string. }
function NodeListExpandPath(Arg: word): string;
begin
  if Arg=FidoNum2 then begin
    NodeListExpandPath := AddBackslash(fexpand(NodeArea2));
  end else begin
    NodeListExpandPath := AddBackslash(StripBackslash(fexpand(NodeArea2))+'.'+copy(HexWord(Arg), 2, 3));
  end;
end;
{ Extract the required part of the string. }
function NodeListExpandPath2(Arg: TByteArray8): TStr79;
var
  Buf194: array[1..80] of byte;
  Temp: TStr79 absolute Buf194;
begin
  if (TWordView3(Arg).v)=FidoNum2 then begin
    Temp := AddBackslash(fexpand(NodeArea2));
  end else begin
    Temp := AddBackslash(StripBackslash(fexpand(NodeArea2))+'.'+copy(HexWord(TWordView3(Arg).v), 2, 3));
  end;
  Temp := Temp+HexWord(TWordView4(Arg).v)+HexWord(TWordView5(Arg).v);
  if (TWordView6(Arg).v)<>0 then begin
    Temp := Temp+'.PNT\0000'+HexWord(TWordView6(Arg).v);
  end;
  Temp := Temp+'.';
  NodeListExpandPath2 := Temp;
end;
{ Extract the required part of the string. }
function NodeListExpandPath3(Arg: TByteArray8): TStr79;
var
  Buf194: array[1..80] of byte;
  Temp: TStr79 absolute Buf194;
begin
  if (TWordView3(Arg).v)=FidoNum2 then begin
    Temp := AddBackslash(fexpand(NodeArea2));
  end else begin
    Temp := AddBackslash(StripBackslash(fexpand(NodeArea2))+'.'+copy(HexWord(TWordView3(Arg).v), 2, 3));
  end;
  if (TWordView6(Arg).v)<>0 then begin
    Temp := Temp+HexWord(TWordView4(Arg).v)+HexWord(TWordView5(Arg).v)+'.PNT\';
  end;
  NodeListExpandPath3 := Temp;
end;
{ Allow for the current screen height. }
procedure DrawNodeList(Arg: byte);
var
  Val: byte;
  Val2: byte absolute Val;
  Val3: byte;
  Val4: byte absolute Val3;
  Val5: byte;
  Val6: byte absolute Val5;
begin
  if Arg<>0 then begin
    Val6 := 0;
    Val2 := ScreenRows - 2;
    Val4 := 2;
  end else begin
    Val6 := 1;
    Val4 := 23;
    Val2 := 14;
    ProcessWindows2(23, 2, 78, 15, UserFlag9, 32);
  end;
  UserFlag50 := SetuFlag10;
  PhonNum3 := NodeFlag7;
  if Val2<PhonNum3 then begin
    PhonNum3 := Val2;
  end;
  for SetuNum4 := 1 to PhonNum3 do begin
    if (POctetAt20(NodeTotal)^.v[SetuNum4].v)<>0 then begin
      WriteAt(Val4 + 1, Val6 + SetuNum4, 'Manual');
    end else begin
      WriteAt(Val4, Val6 + SetuNum4, NumberField(PWordAt0(NodeTotal)^[SetuNum4].v, 4)+':'+LongStr(PField3(
NodeTotal)^.v[SetuNum4].v)+'/'+LongStr(PField4(NodeTotal)^.v[SetuNum4].v)+'.'+LongStr(PField5(
NodeTotal)^.v[SetuNum4].v));
    end;
    WriteAt(Val4 + 26, Val6 + SetuNum4, NumberField(PField9(NodeTotal)^.v[SetuNum4].v, 5));
    WriteAt(Val4 + 32, Val6 + SetuNum4, StrUtilCopyText3(PField10(NodeTotal)^.v[SetuNum4].v, 11));
    ImpoFlag8Text := 'תתתתתתת';
    if ((PField2(NodeTotal)^.v[SetuNum4].v) and NodeFlag6)=NodeFlag6 then begin
      ImpoFlag9 := 73;
    end;
    if ((PField2(NodeTotal)^.v[SetuNum4].v) and NodeFlag4)=NodeFlag4 then begin
      ImpoFlag10 := 82;
    end;
    if ((PField2(NodeTotal)^.v[SetuNum4].v) and NodeFlag2)=NodeFlag2 then begin
      ImpoFlag11 := 67;
    end;
    if ((PField2(NodeTotal)^.v[SetuNum4].v) and NodeFlag3)=NodeFlag3 then begin
      NodeFlag9 := 72;
    end;
    if ((PField2(NodeTotal)^.v[SetuNum4].v) and NodeFlag)=NodeFlag then begin
      FaxIFlag := 70;
    end;
    if ((PField2(NodeTotal)^.v[SetuNum4].v) and NodeFlag5)=NodeFlag5 then begin
      ImpoFlag12 := 68;
    end;
    if copy(PText20At8(NodeTotal)^.v[SetuNum4], 2, 2)='UT' then begin
      ImpoFlag13 := 77;
    end;
    WriteAt(Val4 + 47, Val6 + SetuNum4, ImpoFlag8Text);
  end;
  if Arg=0 then begin
    if NodeFlag7>14 then begin
      WriteColourAt(78, 15, FileFlag14, #25);
    end;
  end else begin
    if NodeFlag7>(ScreenRows - 2) then begin
      WriteColourAt(56, ScreenRows - 2, FileFlag14, #25);
    end;
  end;
end;
{ Save the screen for the dialogue. }
function ShowNodeList: byte;
var
  Val3: byte;
  Val4: byte absolute Val3;
  Val5: byte;
  Val6: byte absolute Val5;
begin
  ShowNodeList := 0;
  Val4 := 1;
  Val6 := NodeFlag7;
  if Val6>14 then begin
    if Val6>(ScreenRows - 2) then begin
      Val6 := ScreenRows - 2;
    end;
    OpenWindow(23, 1, ScreenCols, Val6 + 2, ConfFlag30, UserFlag9, 3, 0, HostFlag27, '');
    DrawNodeList(1);
    SetuNum4 := PickItem(1, Val6, Val4, ConfFlag31, 1, 0, 0);
    if SetuNum4<>27 then begin
      ShowNodeList := Val4;
    end;
    CloseWindow;
  end else begin
    SetuNum4 := PickItem(2, Val6, Val4, ConfFlag31, 23, 0, 0);
    if SetuNum4<>27 then begin
      ShowNodeList := Val4;
    end;
  end;
end;
{ Run node list. }
procedure RunNodeList2(Arg: byte);
var
  Buf195: array[1..18] of byte;
  Total8: longint absolute Buf195;
  Buf196: array[1..26] of byte;
  Temp2: TByteArray43 absolute Buf196;
  Buf197: array[1..22] of byte;
  Temp3: TByteArray21 absolute Buf197;
  Buf198: array[1..2] of byte;
  Num6: word absolute Buf198;
  { Extract the required part of the string. }
  function NodeListCopyText(Temp4: TStr12): word;
  begin
    NodeListCopyText := HexToLong(copy(Temp4, 1, 4));
  end;
  { Extract the required part of the string. }
  function NodeListCopyText2(Temp4: TStr12): word;
  begin
    NodeListCopyText2 := HexToLong(copy(Temp4, 5, 4));
  end;
  { Get node list. }
  function GetNodeList(Temp4: TStr20): byte;
  var
    Val7: byte;
    Val8: byte absolute Val7;
  begin
    for Val8 := 1 to TOctetView3(Temp4).v do begin
      if not ((TDataFields4(Temp4).v[Val8]) in [48..57, 65..70, 97..102]) then begin
        GetNodeList := 0;
        exit;
      end;
    end;
    GetNodeList := 1;
  end;
  { Run node list. }
  procedure RunNodeList(Temp4: TStr79; Temp5: word);
  var
    Val9: array[1..4] of byte;
    Val10: byte absolute Val9;
    Buf199: array[1..10] of byte;
    Val11: byte absolute Buf199;
    Temp6: string absolute Buf199;
    Buf200: array[1..4] of byte;
    Total9: longint absolute Buf200;
    Buf201: array[1..4] of byte;
    Val12: byte;
    Val13: byte absolute Val12;
    Buf202: array[1..21] of byte;
    Temp7: TByteArray43 absolute Buf202;
    Buf203: array[1..14] of byte;
    Val14: byte absolute Buf203;
    Temp8: string absolute Buf203;
    Buf204: array[1..4] of byte;
    Total10: longint absolute Buf204;
    Buf205: array[1..26] of byte;
    Temp9: TByteArray43 absolute Buf205;
    Buf206: array[1..254] of byte;
    Val15: byte;
    Val16: byte absolute Val15;
    Val17: byte;
    Val18: byte absolute Val17;
    Temp10: string absolute Val17;
    { Start the directory search. }
    procedure NodeListFindFile(TCharArray1: TStr12; Total11: longint);
    begin
      if copy(TCharArray1, 10, 3)='REQ' then begin
        PField10(NodeTotal)^.v[NodeFlag7].v := Total11;
        PField2(NodeTotal)^.v[NodeFlag7].v := NodeFlag4;
        POctetAt19(NodeTotal)^.v[NodeFlag7].v := 2;
        assign(PhonStream, NodeListExpandPath2(PFieldAt0(NodeTotal)^[NodeFlag7].v)+'REQ');
        reset(PhonStream);
        if ioresult=0 then begin
          {$I+}while (byte(eof(PhonStream)))=0 do begin{$I-}
            {$I+}readln(PhonStream, FidoArea4); {$I-}
            inc(PField9(NodeTotal)^.v[NodeFlag7].v);
          end;
          close(PhonStream);
          FidoNum3 := ioresult;
        end;
      end else begin
        if copy(TCharArray1, 11, 2)='LO' then begin
          case TOctetView2(TCharArray1).v of
            73: begin
              PField2(NodeTotal)^.v[NodeFlag7].v := NodeFlag6;
            end;
            67: begin
              PField2(NodeTotal)^.v[NodeFlag7].v := NodeFlag2;
            end;
            72: begin
              PField2(NodeTotal)^.v[NodeFlag7].v := NodeFlag3;
            end;
            68: begin
              PField2(NodeTotal)^.v[NodeFlag7].v := NodeFlag5;
            end;
            70: begin
              PField2(NodeTotal)^.v[NodeFlag7].v := NodeFlag;
            end;
            else begin
              PField2(NodeTotal)^.v[NodeFlag7].v := NodeFlag2;
            end;
          end;
          if (TOctetView2(TCharArray1).v)=72 then begin
            POctetAt19(NodeTotal)^.v[NodeFlag7].v := 3;
          end else begin
            POctetAt19(NodeTotal)^.v[NodeFlag7].v := 1;
          end;
          assign(PhonStream, NodeListExpandPath2(PFieldAt0(NodeTotal)^[NodeFlag7].v)+copy(TCharArray1, 10, 3));
          reset(PhonStream);
          if ioresult=0 then begin
            {$I+}while (byte(eof(PhonStream)))=0 do begin{$I-}
              {$I+}readln(PhonStream, Temp10); {$I-}
              if (Val18<>0) and (Val16 in [35, 94]) then begin
                delete(Temp10, 1, 1);
              end;
              findfirst(Temp10, 32, SearchRec(Temp2));                  { Start the directory search. }
              while DosStatus=0 do begin
                inc(PField9(NodeTotal)^.v[NodeFlag7].v);
                inc(PField10(NodeTotal)^.v[NodeFlag7].v, Total8);
                findnext(SearchRec(Temp2));
              end;
            end;
            close(PhonStream);
            FidoNum3 := ioresult;
          end;
        end else begin
          if copy(TCharArray1, 11, 2)='UT' then begin
            PField9(NodeTotal)^.v[NodeFlag7].v := 1;
            PField10(NodeTotal)^.v[NodeFlag7].v := Total11;
            case Val10 of
              73: begin
                PField2(NodeTotal)^.v[NodeFlag7].v := NodeFlag6;
              end;
              67: begin
                PField2(NodeTotal)^.v[NodeFlag7].v := NodeFlag2;
              end;
              72: begin
                PField2(NodeTotal)^.v[NodeFlag7].v := NodeFlag3;
              end;
              68: begin
                PField2(NodeTotal)^.v[NodeFlag7].v := NodeFlag5;
              end;
              70: begin
                PField2(NodeTotal)^.v[NodeFlag7].v := NodeFlag;
              end;
              else begin
                PField2(NodeTotal)^.v[NodeFlag7].v := NodeFlag2;
              end;
            end;
            if (TOctetView2(TCharArray1).v)=72 then begin
              POctetAt19(NodeTotal)^.v[NodeFlag7].v := 3;
            end else begin
              POctetAt19(NodeTotal)^.v[NodeFlag7].v := 0;
            end;
          end else begin
            dec(NodeFlag7);
          end;
        end;
      end;
    end;
  begin
    Num6 := 0;
    findfirst(Temp4+'*.*', 48, SearchRec(Temp7));                       { Start the directory search. }
    if DosStatus=3 then begin
      ShowErrorMessage('Outbound not found: '+Temp4, 1);
    end else begin
      if ((DosStatus=2) or (DosStatus=18)) and (Temp5<>FidoNum2) then begin
        rmdir(StripBackslash(Temp4));
        FidoNum3 := ioresult;
      end else begin
        while (DosStatus=0) and (NodeFlag7<250) and (LastKey<>27) do begin
          if ((Val13 and 16)=16) and (copy(Temp6, 9, 4)='.PNT') then begin
            inc(Num6);
            findfirst(Temp4+Temp6+'\*.*', 32, SearchRec(Temp9));
            if (DosStatus=2) or (DosStatus=18) then begin
              rmdir(Temp4+Temp6);
              FidoNum3 := ioresult;
            end else begin
              while (DosStatus=0) and (NodeFlag7<250) and (LastKey=0) do begin
                if ((GetNodeList(copy(Temp6, 1, 8)))<>0) and (Val14=12) then begin
                  inc(NodeFlag7);
                  fillchar(PField(NodeTotal)^[NodeFlag7], 21, 0);
                  if Arg<>0 then begin
                    WriteAt(21, 2, NumberField(NodeFlag7, 3));
                  end;
                  PWordAt0(NodeTotal)^[NodeFlag7].v := Temp5;
                  PField6(NodeTotal)^.v[NodeFlag7].v := copy(Temp8, 10, 3);
                  PField3(NodeTotal)^.v[NodeFlag7].v := NodeListCopyText(Temp6);
                  PField4(NodeTotal)^.v[NodeFlag7].v := NodeListCopyText2(Temp6);
                  PField5(NodeTotal)^.v[NodeFlag7].v := NodeListCopyText2(Temp8);
                  NodeListFindFile(Temp8, Total10);
                end;
                findnext(SearchRec(Temp9));
                if KeyReady<>0 then begin
                  LastKey := ReadKeyCode;
                end;
              end;
            end;
          end else begin
            if (((GetNodeList(copy(Temp6, 1, 8)))<>0) and (Val11=12)) or ((Temp5=FidoNum2) and (copy(Temp6, 1,
8)='MANUMAIL') and (StarFlag17=7)) then begin
              inc(Num6);
              inc(NodeFlag7);
              fillchar(PField(NodeTotal)^[NodeFlag7], 21, 0);
              if Arg<>0 then begin
                WriteAt(21, 2, NumberField(NodeFlag7, 3));
              end;
              PWordAt0(NodeTotal)^[NodeFlag7].v := Temp5;
              PField6(NodeTotal)^.v[NodeFlag7].v := copy(Temp6, 10, 3);
              if copy(Temp6, 1, 8)='MANUMAIL' then begin
                POctetAt20(NodeTotal)^.v[NodeFlag7].v := 1;
              end else begin
                PField3(NodeTotal)^.v[NodeFlag7].v := NodeListCopyText(Temp6);
                PField4(NodeTotal)^.v[NodeFlag7].v := NodeListCopyText2(Temp6);
              end;
              NodeListFindFile(Temp6, Total9);
            end;
          end;
          findnext(SearchRec(Temp7));
          if KeyReady<>0 then begin
            LastKey := ReadKeyCode;
          end;
        end;
      end;
    end;
    if (Num6=0) and (Temp5<>FidoNum2) then begin
      rmdir(StripBackslash(Temp4));
      FidoNum3 := ioresult;
    end;
    DosStatus := 0;
  end;
begin
  ScanWinPick2;
  if Arg<>0 then begin
    ShowTermUtil('Scanning outbound    ');
  end;
  NodeFlag7 := 0;
  fillchar(NodeTotalPtr^, 5250, 0);
  findfirst(NodeArea2+'*.*', 32, SearchRec(ConfBuf9View));              { Start the directory search. }
  if DosStatus=3 then begin
    MakeDirectories(NodeArea2);
  end;
  LastKey := 0;
  RunNodeList(NodeArea2, FidoNum2);
  if LastKey<>27 then begin
    ImpoFlag8Text := StripBackslash(fexpand(NodeArea2));
    findfirst(ImpoFlag8Text+'.*', 16, SearchRec(ConfBuf9View));
    while (DosStatus=0) and (LastKey=0) and (NodeFlag7<250) do begin
      CallNum := pos('.', FidoFlag28Text);
      if (CallNum<>0) and ((FidoFlag28Buffer[CallNum + 1]) in [48..57, 65..70]) and ((FidoFlag28Buffer[CallNum + 2]) in
  [48..57,
65..70]) and ((FidoFlag28Buffer[CallNum + 3]) in [48..57, 65..70]) then begin
        RunNodeList(AddBackslash(copy(ImpoFlag8Text, 1, (ImpoFlag8 - CallNum) + 1)+FidoFlag28Text), word(HexToLong(copy(
  FidoFlag28Text,
CallNum + 1, 3))));
      end;
      findnext(SearchRec(ConfBuf9View));
      if KeyReady<>0 then begin
        LastKey := ReadKeyCode;
      end;
    end;
  end;
  if NodeFlag7>1 then begin
    for CallNum := 1 to word(NodeFlag7) - 1 do begin
      for SetuNum4 := CallNum + 1 to NodeFlag7 do begin
        if HexWord(PWordAt0(NodeTotal)^[CallNum].v)+HexWord(PField3(NodeTotal)^.v[CallNum].v)+HexWord(
PField4(NodeTotal)^.v[CallNum].v)+HexWord(PField5(NodeTotal)^.v[CallNum].v)>HexWord(PWordAt0(
NodeTotal)^[SetuNum4].v)+HexWord(PField3(NodeTotal)^.v[SetuNum4].v)+HexWord(PField4(NodeTotal)^.v[SetuNum4].v)+
HexWord(PField5(NodeTotal)^.v[SetuNum4].v) then begin
          Temp3 := PField(NodeTotal)^[CallNum];
          PField(NodeTotal)^[CallNum] := PField(NodeTotal)^[SetuNum4];
          PField(NodeTotal)^[SetuNum4] := Temp3;
        end;
      end;
    end;
    for CallNum := 1 to word(NodeFlag7) - 1 do begin
      for SetuNum4 := CallNum + 1 to NodeFlag7 do begin
        if ((POctetAt19(NodeTotal)^.v[CallNum].v)=2) and ((POctetAt19(NodeTotal)^.v[SetuNum4].v)<>2) then begin
          Temp3 := PField(NodeTotal)^[CallNum];
          PField(NodeTotal)^[CallNum] := PField(NodeTotal)^[SetuNum4];
          PField(NodeTotal)^[SetuNum4] := Temp3;
        end;
      end;
    end;
  end;
  if Arg<>0 then begin
    CloseWindow;
    DrawNodeList(0);
  end;
end;
{ Run node list. }
function RunNodeList3(var Arg; var Arg2; var Arg3; var Arg4; var Arg5; Arg6: byte; Arg7: string; Arg8: word): byte;
var
  Val19: byte;
  Val20: byte absolute Val19;
  { Save the screen for the dialogue. }
  procedure NodeListAssignFileError(Temp4: byte);
  var
    Buf207: array[1..82] of byte;
    Val21: byte absolute Buf207;
    Temp11: TStr80 absolute Buf207;
    Val22: byte;
    Val23: byte absolute Val22;
    Val9: byte;
    Val10: byte absolute Val9;
    Val24: byte;
    Val25: byte absolute Val24;
    Val26: byte;
    Val27: byte absolute Val26;
    Val28: byte;
    Val29: byte absolute Val28;
    Buf208: array[1..5] of byte;
    Total12: longint absolute Buf208;
    Buf199: array[1..2] of byte;
    Num7: word absolute Buf199;
    Buf209: array[1..2] of byte;
    Num8: word absolute Buf209;
    Buf200: array[1..2] of byte;
    Num9: word absolute Buf200;
    Buf210: array[1..2] of byte;
    Num10: word absolute Buf210;
    Buf211: array[1..2] of byte;
    Num11: word absolute Buf211;
    Buf212: array[1..2] of byte;
    Num12: word absolute Buf212;
    Temp12: TByteArray12 absolute Buf212;
    Buf213: array[1..32] of byte;
    Temp13: TStr30 absolute Buf213;
  begin
    FidoFlag7 := 0;
    UserFlag46 := FidoFlag15;
    LastKey := 0;
    HostFlag40 := FormatTermUtil2(NodeFlag10View, Arg8);
    TStr80(Arg4) := NodeFlag10View;
    FileFlag32 := Slot28;
    Slot28 := 192;
    Val23 := 1;
    Val10 := 0;
    repeat
      Temp11 := TermUtilFindFile2(Val23);
      if Val21<>0 then begin
        assign(PhonStream, Temp11);
        {$I+}settextbuf(PhonStream, PhonFlag33, 4096); {$I-}
        reset(PhonStream);
        FidoNum3 := ioresult;
        if FidoNum3=0 then begin
          OpenWindow(CentreCol - 30, 3, CentreCol + 29, 12, TranFlag4, TranFlag5, 2, 0, 0, '');
          WriteAt(2, 1, Temp11);
          getftime(PhonStreamValue, Total12);
          unpacktime(Total12, DateTime(Temp12));
          findfirst(Temp11, 32, SearchRec(ConfBuf9View));               { Start the directory search. }
          if NodeTotal2=0 then begin
            NodeTotal2 := 1;
          end;
          WriteAt(2, 2, 'Size: '+NumberField(NodeTotal2, 8)+'  Date/Time: '+ZeroPad(Num10, 2)+NodeArea+
MonthAbbrevBuffer[Num11]+NodeArea+LongStr(Num12)+' '+ZeroPad(Num9, 2)+MenuArea+ZeroPad(Num8, 2)+MenuArea+
ZeroPad(Num7, 2));
          WriteAt(2, 4, 'Searching for: '+NodeFlag10View);
          WriteAt(5, 8, '% '+RepeatChar(176, 50));
          UIFlag41 := 0;
          CallTotal3 := 0;
          LastKey := 0;
          Val10 := 0;
          LastKey := 0;
          Val29 := 0;
          CallTotal5 := 0;
          {$I+}while ((byte(eof(PhonStream)))=0) and (LastKey<>27) and (Val10=0) do begin{$I-}
            {$I+}FormatTermUtilHost(0); {$I-}
            Val27 := UtilFlag11;
            if ((CallTotal3 mod 100)=0) or (Val27<>Val29) then begin
              if KeyReady<>0 then begin
                LastKey := ReadKeyCode;
              end;
              if UtilFlag11<>0 then begin
                WriteAt(2, 6, 'Point list   ('+LongStr(CallTotal3)+')');
              end else begin
                WriteAt(2, 6, 'Raw nodelist ('+LongStr(CallTotal3)+')');
              end;
              Temp13 := UtilArea2+':'+UtilArea3+'/'+UtilArea4;
              if UtilArea5<>'0' then begin
                Temp13 := Temp13+'.'+UtilArea5;
              end;
              WriteAt(30, 6, PadRight(copy(Temp13, 1, 25), 25));
              Val29 := Val27;
              CallTotal4 := GetFileAttr3(PhonStreamValue);
              CallTotal4 := (CallTotal4 * 100) div NodeTotal2;
              if ((CallTotal4 div 2)>CallTotal5) and (CallTotal4>0) then begin
                CallTotal5 := CallTotal4 div 2;
                WriteAt(7, 8, RepeatChar(177, CallTotal5Value));
              end;
              WriteAt(2, 8, NumberField(CallTotal4, 3));
            end;
            if ImpoFlag8<>0 then begin
              if HostFlag40<>0 then begin
                if (ImpoFlag8<>0) and (GetTermUtil5<>0) then begin
                  Val10 := 1;
                end;
              end else begin
                if (pos(NodeFlag10View, UpperString(ImpoFlag8Text)))<>0 then begin
                  TStr80(Arg4) := UtilArea2+':'+UtilArea3+'/'+UtilArea4;
                  if UtilArea5<>'0' then begin
                    TStr80(Arg4) := string(Arg4)+'.'+UtilArea5;
                  end;
                  Val10 := 1;
                end;
              end;
              if (Val10<>0) and (Temp4<>0) then begin
                if UtilFlag11<>0 then begin
                  WriteAt(2, 6, 'Point list   ('+LongStr(CallTotal3)+')');
                end else begin
                  WriteAt(2, 6, 'Raw nodelist ('+LongStr(CallTotal3)+')');
                end;
                ConfFlag16 := 89;
                ConfFlag17 := 78;
                ConfFlag18 := 65;
                CallNum := ShowDialogs2(copy(string(Arg4)+', '+copy(ReplaceChars(StrUtilCopyText4(ImpoFlag8Text, 5), [95],
  32), 1, 35)+', '+
copy(ReplaceChars(StrUtilCopyText4(ImpoFlag8Text, 3), [95], 32), 1, 30), 1, ScreenCols - 10), 'Yes', 'No', 'Abort', 3, 1);
                case CallNum of
                  1: begin
                    LastKey := 13;
                  end;
                  2: begin
                    Val10 := 0;
                  end;
                  3: begin
                    LastKey := 27;
                  end;
                end;
              end;
            end;
          end;
          close(PhonStream);
          FidoNum3 := ioresult;
          CloseWindow;
          if Val10<>0 then begin
            for CallNum := 1 to 5 do begin
              SetuNum4 := 8;
              while StrUtilCopyText4(ImpoFlag8Text, SetuNum4Value)<>'' do begin
                if UpperString(StrUtilCopyText4(ImpoFlag8Text, SetuNum4Value))=UserBuf15Buffer[CallNum] then begin
                  TStr80(Arg) := UserBuf16Buffer[CallNum];
                end;
                inc(SetuNum4);
              end;
            end;
            NodeFlag10View := copy(ReplaceChars(StrUtilCopyText4(ImpoFlag8Text, 3), [95], 32), 1, 30);
            FidoArea3 := copy(ReplaceChars(StrUtilCopyText4(ImpoFlag8Text, 5), [95], 32), 1, 35);
            NodeArea3 := copy(ReplaceChars(StrUtilCopyText4(ImpoFlag8Text, 6), [95], 32), 1, 25);
            if TermUtilFindText4(NodeArea3, Val25)<>0 then begin
              if FidoFlag27<>0 then begin
                POctetAt77(DialTotal)^.v := UserFlag33;
              end;
              ImpoFlag8Text := DialArea29Buffer[UserFlag33];
              delete(NodeArea3, 1, Slot101[Val25].v);
              NodeArea3 := UserArea12Buffer[Val25]+NodeArea3;
              if FidoFlag27<>0 then begin
                PText24At33(DialTotal)^.v := NodeArea3;
              end;
            end else begin
              if FidoFlag27<>0 then begin
                POctetAt77(DialTotal)^.v := 6;
              end;
              ImpoFlag8Text := InfoBuf6View;
            end;
          end;
          if ((TOctetView5(Arg7).v)<>0) or (LastKey<>27) then begin
            TermUtilClearBuffer2(string(Arg4), FidoFlag30);
            byte(Arg3) := 0;
            if TermUtilAssignFile(UserArea12)<>0 then begin
              FidoFlag25 := 0;
              {$I+}while ((byte(eof(PhonStream)))=0) and (FidoFlag25=0) do begin{$I-}
                {$I+}readln(PhonStream, HostFlag41View); {$I-}
                if (HostFlag41<>0) and (not (ImpoFlag15 in [37, 59])) and ((GetTermUtil10(WordAt(HostFlag41View, 1),
FidoFlag30View))<>0) then begin
                  FidoFlag25 := 1;
                  TStr80(Arg3) := copy(WordAt(HostFlag41View, 2), 1, 25);
                  FidoFlag7View := copy(WordAt(HostFlag41View, 3), 1, 8);
                end;
              end;
              close(PhonStream);
              FidoNum3 := ioresult;
            end;
            RunNodeList3 := 1;
            if Val20<>0 then begin
              TStr80(Arg2) := ImpoFlag8Text+NodeArea3;
            end else begin
              TStr80(Arg2) := NodeArea3;
            end;
          end;
        end else begin
          ShowErrorMessage('Error opening nodelist: '+Temp11, 1);
        end;
      end;
      inc(Val23);
    until (Val10<>0) or (Val23>3) or (LastKey=27);
    if LastKey<>27 then begin
      if Val10=0 then begin
        ShowErrorMessage('Could not find system', 1);
        RunNodeList3 := 0;
      end;
      LastKey := 0;
    end;
    Slot28 := FileFlag32;
  end;
begin
  RunNodeList3 := 0;
  FidoFlag6 := 0;
  byte(Arg) := 0;
  Val20 := 1;
  if ((TOctetView5(Arg7).v)<>0) and ((TOctetView6(Arg7).v)=255) then begin
    Val20 := 0;
    delete(Arg7, 1, 1);
  end;
  if (TOctetView5(Arg7).v)=0 then begin
    CallNum := 1;
    if NodeFlag7=0 then begin
      CallNum := 2;
    end;
    FileFlag32 := ShowDialogs2(' Destination ', 'Outbound', 'Nodelist', 'Manual', 4, CallNumValue);
  end else begin
    NodeFlag10View := Arg7;
    NodeListAssignFileError(0);
    FileFlag32 := 4;
  end;
  case FileFlag32 of
    1: begin
      if NodeFlag7>0 then begin
        FileFlag32 := ShowNodeList;
        if FileFlag32<>0 then begin
          if PText20At8(NodeTotal)^.v[FileFlag32]<>'MAN' then begin
            Arg8 := PWordAt0(NodeTotal)^[FileFlag32].v;
            NodeFlag10View := FormatTermUtil3(PFieldAt0(NodeTotal)^[FileFlag32].v);
            NodeListAssignFileError(1);
          end else begin
            FidoFlag6 := 1;
          end;
        end;
      end else begin
        ShowErrorMessage('Nothing in outbound', 1);
      end;
    end;
    2: begin
      UserFlag := 1;
      SetuNum4 := ShowTermUtil2(FidoArea, 'Node or searchstring', 25, ConfBuf2View);
      NodeFlag10View := FidoArea;
      UserFlag := 0;
      if (SetuNum4<>27) and (NodeFlag10<>0) then begin
        NodeListAssignFileError(1);
      end;
      if LastKey=27 then begin
        RunNodeList3 := 0;
      end;
    end;
    3: begin
      if Arg6<>0 then begin
        UtilArea4Value := 0;
        byte(Arg3) := 0;
        SetuNum4 := ShowTermUtil2(NodeFlag8, 'Number or Phone entry (P+num, P12,P14)', 40, ConfBuf2View);
        NodeFlag10View := NodeFlag8Text;
        if (SetuNum4<>27) and (NodeFlag10<>0) then begin
          if StarFlag17=7 then begin
            FidoFlag6 := 1;
            if NodeFlag11 in [80, 112] then begin
              if FidoFlag27=0 then begin
                PhoneIOReadBlockPhonebook;
              end;
              CallNum := LeadingNumber(copy(NodeFlag10View, 2, 255));
              if (CallNum>=1) and (CallNum<=PhonPosn) then begin
                TStr80(Arg2) := DialArea29Buffer[POctetAt77(DialTotalBuffer[CallNum])^.v]+PText255At33(
  DialTotalBuffer[CallNum])^.v;
                TStr80(Arg3) := copy(PText255At78(DialTotalBuffer[CallNum])^.v, 1, 8);
                if ShowTermUtil2(Arg3, 'Password', 10, ConfBuf2View)=13 then begin
                  RunNodeList3 := 1;
                end;
              end else begin
                ShowErrorMessage('Not in phonebook', 1);
              end;
            end else begin
              TStr80(Arg2) := DialArea29Buffer[UserFlag33]+NodeFlag10View;
              RunNodeList3 := 1;
            end;
          end else begin
            ShowDialogsConfiguration;
          end;
        end;
      end else begin
        if StarFlag17=7 then begin
          FidoFlag6 := 1;
          RunNodeList3 := 1;
        end else begin
          ShowDialogsConfiguration;
        end;
      end;
    end;
  end;
end;
{ Confirm Are you sure you want to kill entry. }
procedure NodeListUpdate;
var
  Val: byte;
  Val2: byte absolute Val;
  Val3: byte;
  Val4: byte absolute Val3;
begin
  if NodeFlag7>0 then begin
    Val2 := 1;
    ConfFlag3 := 1;
    ConfNum := 339;
    Val2 := ShowNodeList;
    if Val2=0 then begin
      exit;
    end;
    if (POctetAt20(NodeTotal)^.v[Val2].v)<>0 then begin
      ImpoFlag8Text := 'MANUAL';
    end else begin
      ImpoFlag8Text := FormatTermUtil3(PFieldAt0(NodeTotal)^[Val2].v);
    end;
    if ConfirmChoice('Are you sure you want to kill entry '+ImpoFlag8Text, 0, 1)<>0 then begin
      if (POctetAt20(NodeTotal)^.v[Val2].v)<>0 then begin
        assign(ImpoArea5, NodeArea2+'MANUMAIL.'+PText20At8(NodeTotal)^.v[Val2]);
        erase(ImpoArea5);
        FidoNum3 := ioresult;
      end else begin
        if (POctetAt19(NodeTotal)^.v[Val2].v)=2 then begin
          assign(ImpoArea5, NodeListExpandPath2(PFieldAt0(NodeTotal)^[Val2].v)+PText20At8(NodeTotal)^.v[Val2]);
          erase(ImpoArea5);
          FidoNum3 := ioresult;
        end else begin
          assign(PhonStream, NodeListExpandPath2(PFieldAt0(NodeTotal)^[Val2].v)+PText20At8(NodeTotal)^.v[Val2]);
          reset(PhonStream);
          if ioresult=0 then begin
            while (byte(eof(PhonStream)))=0 do begin
              readln(PhonStream, ImpoFlag8Text);
              if (ImpoFlag8<>0) and (ImpoFlag9 in [35, 94]) then begin
                Val4 := byte(ImpoFlag9=94);
                delete(ImpoFlag8Text, 1, 1);
                if (pos('\', ImpoFlag8Text)<>0) or (pos(':', ImpoFlag8Text)<>0) then begin
                  assign(ImpoArea5, ImpoFlag8Text);
                end else begin
                  assign(ImpoArea5, NodeListExpandPath(PWordAt0(NodeTotal)^[Val2].v)+ImpoFlag8Text);
                end;
                if Val4=0 then begin
                  if ConfirmChoice('Truncate '+ImpoFlag8Text, 0, 1)<>0 then begin
                    rewrite(ImpoArea5, 1);
                    close(ImpoArea5);
                    FidoNum3 := ioresult;
                  end;
                end else begin
                  if ConfirmChoice('Delete '+ImpoFlag8Text, 0, 1)<>0 then begin
                    erase(ImpoArea5);
                    FidoNum3 := ioresult;
                  end;
                end;
              end;
            end;
            close(PhonStream);
            assign(ImpoArea5, NodeListExpandPath2(PFieldAt0(NodeTotal)^[Val2].v)+PText20At8(NodeTotal)^.v[Val2]);
            erase(ImpoArea5);
            FidoNum3 := ioresult;
          end else begin
            ShowErrorMessage('Could not open file', 1);
          end;
        end;
      end;
    end;
  end else begin
    ShowErrorMessage('Nothing in outbound', 1);
  end;
end;
{ Node list update. }
procedure NodeListUpdate2;
var
  Val: byte;
  Val2: byte absolute Val;
  Val3: byte;
  Val4: byte absolute Val3;
  Buf214: array[1..256] of byte;
  Temp14: string absolute Buf214;
  { Window for Point system. }
  procedure NodeListUpdate3;
  begin
    if Val4>(ScreenRows - 11) then begin
      Val4 := 0;
      UserFlag50 := FileFlag14;
      {$I+}write(output, '   More (Y/n) '); {$I-}
      LastKey := GetWinPick10(ReadKeyCode);
      UserFlag50 := SetuFlag10;
      {$I+}write(output, #13'              '#13); {$I-}
      if (LastKey=78) or (LastKey=27) then begin
        LastKey := 27;
      end else begin
        LastKey := 0;
      end;
    end;
  end;
begin
  if NodeFlag7>0 then begin
    Val2 := ShowNodeList;
    if Val2<>0 then begin
      OpenWindow(1, 1, ScreenCols, ScreenRows - 1, ConfFlag30, UserFlag9, 3, 0, HostFlag27, ' Point system ');
      UserFlag50 := SetuFlag10;
      if (POctetAt20(NodeTotal)^.v[Val2].v)<>0 then begin
        {$I+}writeln(output, ' Manual'); {$I-}
      end else begin
        {$I+}write(output, ' '+FormatTermUtil3(PFieldAt0(NodeTotal)^[Val2].v)); {$I-}
        FidoArea5Value := 0;
        if (RunNodeList3(FidoArea5, HostFlag41View, InfoArea199, InfoArea200, FidoArea3, 0, LongStr(PField3(
NodeTotal)^.v[Val2].v)+'/'+LongStr(PField4(NodeTotal)^.v[Val2].v), PWordAt0(NodeTotal)^[Val2].v))<>0 then begin
          {$I+}writeln(output, ', '+NodeFlag10View+', '+FidoArea3); {$I-}
          {$I+}writeln(output, ' Number: '''+NodeArea3+''', Password: '''+InfoArea199+''''); {$I-}
          {$I+}write(output, ' Dial: '''+FidoArea5+''' + '''+HostFlag41View+''' + '''+ModeArea+''''); {$I-}
        end;
        {$I+}writeln(output); {$I-}
        {$I+}write(output, ' Country guess: '); {$I-}
        CallNum := 1;
        while (NodeArea3Value>CallNum) and (NodeArea3Buffer[CallNum]<>45) do begin
          inc(CallNum);
        end;
        if ((POctetAt77(DialTotal)^.v)=6) and (CallNum<5) then begin
          {$I+}writeln(output, GetCountry5(word(LeadingNumber(copy(NodeArea3, 1, CallNum - 1))))); {$I-}
        end else begin
          {$I+}writeln(output, GetCountry5(InfoNum7)); {$I-}
        end;
      end;
      WriteColourAt(9, 6, FileFlag14, 'Size  Filename');
      SetWindow(2, 8, ScreenCols - 1, ScreenRows - 2);
      MoveCursor(1, 1);
      if copy(PText20At8(NodeTotal)^.v[Val2], 2, 2)='UT' then begin
        UserFlag50 := UserFlag9;
        findfirst(NodeListExpandPath2(PFieldAt0(NodeTotal)^[Val2].v)+PText20At8(NodeTotal)^.v[Val2], 32, SearchRec(
  ConfBuf9View));
        {$I+}writeln(output, StrUtilCopyText3(NodeTotal2, 12)+'  '+NodeListExpandPath2(PFieldAt0(NodeTotal)^[Val2].v)+
  PText20At8(
NodeTotal)^.v[Val2]); {$I-}
        CallNum := ShowDialogs2('Inspect file', 'PKTVIEW', 'External viewer', 'Countries', 0, 1);
        if CallNum=1 then begin
          if TermUtilFindFile('PKTVIEW.EXE')<>0 then begin
            ImpoFlag8Text := UtilFlag13View;
          end else begin
            ImpoFlag8Text := ProgFlagView;
          end;
          if (WindFlag13=0) or ((ConfFlag30=15) and (HostFlag27=112)) then begin
            UIFlag41Text := ' M';
          end else begin
            UIFlag41 := 0;
          end;
          RunExternalProgram(ImpoFlag8Text+'PKTVIEW.EXE', NodeListExpandPath2(PFieldAt0(NodeTotal)^[Val2].v)+PText20At8(
NodeTotal)^.v[Val2]+UIFlag41Text, 1, 0, 0);
        end else begin
          if CallNum=2 then begin
            if (ReportDialogsList(NodeListExpandPath2(PFieldAt0(NodeTotal)^[Val2].v)+PText20At8(NodeTotal)^.v[Val2],
  0))<>0 then
begin
            end;
          end else begin
            if CallNum=3 then begin
              DialogsUpdate;
            end;
          end;
        end;
      end else begin
        UserFlag50 := UserFlag9;
        if (POctetAt20(NodeTotal)^.v[Val2].v)<>0 then begin
          UIFlag41Text := NodeListExpandPath(FidoNum2)+'MANUMAIL.'+PText20At8(NodeTotal)^.v[Val2];
        end else begin
          UIFlag41Text := NodeListExpandPath2(PFieldAt0(NodeTotal)^[Val2].v)+PText20At8(NodeTotal)^.v[Val2];
        end;
        findfirst(UIFlag41Text, 32, SearchRec(ConfBuf9View));           { Start the directory search. }
        {$I+}writeln(output, StrUtilCopyText3(NodeTotal2, 12)+'  '+UIFlag41Text); {$I-}
        UserFlag50 := SetuFlag10;
        assign(PhonStream, UIFlag41Text);
        reset(PhonStream);
        if ioresult=0 then begin
          LastKey := 0;
          Val4 := 0;
          while ((byte(eof(PhonStream)))=0) and (LastKey=0) do begin
            readln(PhonStream, ImpoFlag8Text);
            if (POctetAt19(NodeTotal)^.v[Val2].v)=2 then begin
              writeln(output, '              '+ImpoFlag8Text);
              inc(Val4);
              NodeListUpdate3;
            end else begin
              SetuNum4 := 0;
              if ImpoFlag9=35 then begin
                SetuNum4 := 1;
              end else begin
                if ImpoFlag9=94 then begin
                  SetuNum4 := 2;
                end;
              end;
              if SetuNum4>0 then begin
                delete(ImpoFlag8Text, 1, 1);
              end;
              findfirst(ImpoFlag8Text, 32, SearchRec(ConfBuf9View));    { Start the directory search. }
              while DosStatus=0 do begin
                write(output, StrUtilCopyText3(NodeTotal2, 12)+'  '+AddBackslash(StrCaseCopyText5(ImpoFlag8Text))+
  FidoFlag28Text+' ');
                if SetuNum4=1 then begin
                  writeln(output, '(Truncate)');
                end else begin
                  if SetuNum4=2 then begin
                    writeln(output, '(Delete)');
                  end else begin
                    writeln(output);
                  end;
                end;
                findnext(SearchRec(ConfBuf9View));
                inc(Val4);
                NodeListUpdate3;
              end;
            end;
          end;
          close(PhonStream);
          FidoNum3 := ioresult;
          if (POctetAt19(NodeTotal)^.v[Val2].v)<>2 then begin
            UserFlag50 := FileFlag14;
            {$I+}writeln(output, StrUtilCopyText3(PField10(NodeTotal)^.v[Val2].v, 12)+'  Total'); {$I-}
          end;
          LastKey := ReadKeyCode;
          CallNum := ShowDialogs2('Inspect file', 'Edit file', 'Countries', 'Exit', 0, 1);
          if CallNum=2 then begin
            DialogsUpdate;
          end else begin
            if CallNum=1 then begin
              assign(PhonStream, UIFlag41Text);
              assign(FidoArea2File, copy(UIFlag41Text, 1, UIFlag41 - 1)+'$');
              reset(PhonStream);
              rewrite(FidoArea2File);
              writeln(FidoArea2File, '% Terminate notes');
              if (POctetAt19(NodeTotal)^.v[Val2].v)=2 then begin
                writeln(FidoArea2File, '% If the file requires a password: SECRET.ARJ !password');
              end else begin
                writeln(FidoArea2File,
  '% A ''^''/''#'' before the filename means delete/zero file after it has been sent');
              end;
              writeln(FidoArea2File, '% All blank lines and lines starting with a ''%'' are removed');
              writeln(FidoArea2File, chr(37));
              while (byte(eof(PhonStream)))=0 do begin
                readln(PhonStream, Temp14);
                writeln(FidoArea2File, Temp14);
              end;
              close(PhonStream);
              close(FidoArea2File);
              erase(PhonStreamView);
              rename(FidoArea2, UIFlag41Text);
              FidoNum3 := ioresult;
              if ReportDialogsEditor(UIFlag41Text)<>0 then begin
              end;
              DialogsAssignFile(UIFlag41Text, 37);
            end;
          end;
        end else begin
          UserFlag50 := FileFlag14 or 128;
          {$I+}writeln(output, ' Could not open file'); {$I-}
          LastKey := ReadKeyCode;
        end;
      end;
      ScanWinPick2;
      CloseWindow;
      RunNodeList2(1);
    end;
  end else begin
    ShowErrorMessage('Nothing in outbound', 1);
  end;
end;
{ Node list update. }
procedure NodeListUpdate4;
var
  Val: byte;
  Val2: byte absolute Val;
  Val3: byte;
  Val4: byte absolute Val3;
  Buf214: array[1..256] of byte;
  Temp14: string absolute Buf214;
  Arg9: array[1..10] of byte;
  { Confirm Change destination for MANUAL request. }
  function NodeListGet(Temp4: TStr79; Temp5: TStr79): byte;
  var
    Buf215: array[1..128] of byte;
    Temp15: file absolute Buf215;
    Buf216: array[1..128] of byte;
    Temp16: file absolute Buf216;
    Buf217: array[1..4] of byte;
    Num13: word absolute Buf217;
  begin
    NodeListGet := 0;
    findfirst(Temp5, 32, SearchRec(ConfBuf9View));
    if DosStatus=0 then begin
      NodeListGet := 1;
      if copy(Temp5, (TOctetView15(Temp5).v) - 1, 2)='UT' then begin
        if ConfirmChoice('Merge bundles ?', 0, 1)<>0 then begin
          assign(Temp15, Temp5);
          assign(Temp16, Temp4);
          reset(Temp15, 1);
          reset(Temp16, 1);
          seek(Temp15, filesize(Temp15) - 2);
          seek(Temp16, 58);
          repeat
            blockread(Temp16, PhonFlag33, 4096, Num13);
            blockwrite(Temp15, PhonFlag33, Num13);
          until Num13<>4096;
          close(Temp15);
          close(Temp16);
          erase(Temp16);
          FidoNum3 := ioresult;
        end;
      end else begin
        if ConfirmChoice('Mail allready exist for this node, append to end of that ?', 0, 1)<>0 then begin
          assign(PhonStream, Temp5);
          append(PhonStream);
          FidoNum3 := ioresult;
          if FidoNum3=0 then begin
            assign(FidoArea2File, Temp4);
            reset(FidoArea2File);
            if ioresult=0 then begin
              while (byte(eof(FidoArea2File)))=0 do begin
                readln(FidoArea2File, Temp14);
                writeln(PhonStream, Temp14);
              end;
              close(FidoArea2File);
              erase(FidoArea2);
            end;
            close(PhonStream);
            FidoNum3 := ioresult;
          end else begin
            ShowErrorMessage('Could not append : '+FormatDialogsError(FidoNum3), 1);
          end;
        end;
      end;
    end;
  end;
begin
  if NodeFlag7<>0 then begin
    Val2 := ShowNodeList;
    if Val2<>0 then begin
      Val4 := 0;
      if (POctetAt19(NodeTotal)^.v[Val2].v)=2 then begin
        Val4 := 2;
      end else begin
        Val4 := ShowDialogs('Change outbound mail for '+FormatTermUtil3(PFieldAt0(NodeTotal)^[Val2].v), 'Change status',
'Change destination', 0, 1);
      end;
      if Val4<>0 then begin
        case Val4 of
          1: begin
            if (PField8(NodeTotal)^.v[Val2].v)=85 then begin
              UIFlag41Text := 'UT';
            end else begin
              UIFlag41Text := 'LO';
            end;
            if (PField7(NodeTotal)^.v[Val2].v)=67 then begin
              CallNum := 2;
            end else begin
              CallNum := 1;
            end;
            CallNum := ShowDialogs('Change status to what ?            ', 'Crash (.C'+UIFlag41Text+' = Send mail/files)',
'Hold  (.H'+UIFlag41Text+' = Do not send mail/files)', 0, CallNumValue);
            if CallNum<>0 then begin
              ImpoFlag8Text := NodeListExpandPath2(PFieldAt0(NodeTotal)^[Val2].v);
              if CallNum=1 then begin
                ImpoFlag8Text := ImpoFlag8Text+'C'+UIFlag41Text;
              end else begin
                ImpoFlag8Text := ImpoFlag8Text+'H'+UIFlag41Text;
              end;
              if (NodeListGet(NodeListExpandPath2(PFieldAt0(NodeTotal)^[Val2].v)+PText20At8(NodeTotal)^.v[Val2],
ImpoFlag8Text))=0 then begin
                assign(PhonStream, NodeListExpandPath2(PFieldAt0(NodeTotal)^[Val2].v)+PText20At8(NodeTotal)^.v[Val2]);
                rename(PhonStreamView, ImpoFlag8Text);
                FidoNum3 := ioresult;
                if FidoNum3<>0 then begin
                  ShowErrorMessage(FormatDialogsError(FidoNum3), 1);
                end;
              end;
            end;
          end;
          2: begin
            if (POctetAt19(NodeTotal)^.v[Val2].v)=2 then begin
              if (POctetAt20(NodeTotal)^.v[Val2].v)<>0 then begin
                if ConfirmChoice('Change destination for MANUAL request', 0, 1)=0 then begin
                  exit;
                end;
              end else begin
                if (ConfirmChoice('Change destination for '+FormatTermUtil3(PFieldAt0(NodeTotal)^[Val2].v), 0, 1))=0 then
  begin
                  exit;
                end;
              end;
            end;
            FidoArea5Value := 0;
            FidoFlag25 := RunNodeList3(FidoArea5, HostFlag41View, InfoArea199, InfoArea200, FidoArea3, 0, '',
  Slot43[FidoFlag15].v);
            TermUtilClearBuffer2(WordAt(InfoArea200, 1), FidoFlag30);
            if ((PWordAt0(NodeTotal)^[Val2].v)<>FidoFlag30Word) or ((PField3(NodeTotal)^.v[Val2].v)<>FidoNum4) or ((
PField4(NodeTotal)^.v[Val2].v)<>FidoNum5) or ((PField5(NodeTotal)^.v[Val2].v)<>FidoNum6) or (FidoFlag6<>0) then begin
              if (FidoFlag25=0) and (GetTermUtil6(FidoFlag30View)=0) then begin
                FidoFlag25 := ConfirmChoice('Change anyway to '+FormatTermUtil3(FidoFlag30View)+' ?', 0, 0);
              end;
              if FidoFlag25<>0 then begin
                if FidoFlag6<>0 then begin
                  ImpoFlag8Text := 'MANUMAIL.'+PText20At8(NodeTotal)^.v[Val2];
                  FidoFlag30Word := FidoNum2;
                end else begin
                  ImpoFlag8Text := HexWord(FidoNum4)+HexWord(FidoNum5)+'.'+PText20At8(NodeTotal)^.v[Val2];
                end;
                if (NodeListGet(NodeListExpandPath2(PFieldAt0(NodeTotal)^[Val2].v)+PText20At8(NodeTotal)^.v[Val2],
  NodeListExpandPath3(
FidoFlag30View)+ImpoFlag8Text))=0 then begin
                  findfirst(NodeListExpandPath(FidoFlag30Word)+'*.*', 32, SearchRec(ConfBuf9View));
                  if DosStatus=3 then begin
                    MakeDirectories(NodeListExpandPath(FidoFlag30Word));
                  end;
                  if (POctetAt20(NodeTotal)^.v[Val2].v)<>0 then begin
                    assign(ImpoArea5, NodeListExpandPath(FidoFlag30Word)+'MANUMAIL.'+PText20At8(NodeTotal)^.v[Val2]);
                  end else begin
                    assign(ImpoArea5, NodeListExpandPath2(PFieldAt0(NodeTotal)^[Val2].v)+PText20At8(NodeTotal)^.v[Val2]);
                  end;
                  rename(ImpoArea5, NodeListExpandPath(FidoFlag30Word)+ImpoFlag8Text);
                  FidoNum3 := ioresult;
                  if FidoNum3<>0 then begin
                    ShowErrorMessage(FormatDialogsError(FidoNum3), 1);
                  end;
                end;
              end;
            end;
          end;
        end;
        RunNodeList2(1);
      end;
    end;
  end;
end;
end.
