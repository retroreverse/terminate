{ Nodelist / outbound / PKT bundling. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit NodeList;
interface
uses TTypes;
function NodeListExpandPath(Arg: word): string;
function NodeListExpandPath3(Arg: TByteArray8): TStr79;
function NodeListExpandPath2(Arg: TByteArray8): TStr79;
procedure RunNodeList2(Arg: byte);
function ShowNodeList: byte;
function RunNodeList3(var Arg; var Arg2; var Arg3; var Arg4; var Arg5; Arg6: byte; Arg7: string; Arg8: word): byte;
procedure DrawNodeList(Arg: byte);
implementation
uses Dos, Overlay, TermCnst, TermVars, Dialogs, PhoneIO, TermUtil, FileUtil, WinPick, KeyInput, Windows, StrUtil,
  HexTools, OpCrt;
type
  TBlock0=array[1..2] of TByteArray21; PField=^TBlock0;
  TBlock12=record case byte of 0: (p: array[0..17] of byte; v: array[1..2] of record v: byte; f: array[1..20] of byte end)
end; PField2=^TBlock12;
  TBlock8=record case byte of 0: (p: array[0..7] of byte; v: array[1..2] of record v: TStr3; f: array[1..17] of byte end)
end; PField3=^TBlock8;
  TDataFields=record case byte of 0: (p: array[0..11] of byte; v: array[1..2] of record v: word; f: array[1..19] of byte
  end)
end; PField4=^TDataFields;
  TDataFields2=record case byte of 0: (z: array[1..21] of byte); 1: (v: array[0..1] of byte) end;
var
  AllCharsView: ZSet absolute AllChars;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  Slot27: byte absolute FileMode;
  FidoTotalPtr: pointer absolute FidoTotal;
  FidoFlag8View: TStr8 absolute FidoFlag8;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  UtilArea4Value: byte absolute UtilArea4;
  DialArea29Buffer: array[0..1] of TStr30 absolute DialArea29;
  InfoBuf7View: TStr30 absolute InfoBuf7;
  Slot110: array[0..1] of record v: byte; f: array[1..25] of byte end absolute UserBuf15;
  UserArea16Buffer: array[0..1] of TStr25 absolute UserArea16;
  UserBuf16Buffer: array[0..1] of TStr25 absolute UserBuf16;
  UserBuf17Buffer: array[0..1] of TStr25 absolute UserBuf17;
  NodeFlag8Text: string absolute NodeFlag8;
  FileNum19Value: byte absolute FileNum19;
  SetuNum5Value: byte absolute SetuNum5;
  ImpoFlag7Text: string absolute ImpoFlag7;
  InfoFlag90View: TStr79 absolute InfoFlag90;
  NodeFlag11View: TStr79 absolute NodeFlag11;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  FidoFlag27Buffer: array[0..1] of byte absolute FidoFlag27;
  FidoFlag27Text: string absolute FidoFlag27;
  FidoFlag28View: TByteArray8 absolute FidoFlag28;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Extract the required part of the string. }
function NodeListExpandPath(Arg: word): string;
begin
  if Arg=FidoNum2 then begin
    NodeListExpandPath := AddBackslash(fexpand(NodeArea));
  end else begin
    NodeListExpandPath := AddBackslash(StripBackslash(fexpand(NodeArea))+'.'+copy(HexWord(Arg), 2, 3));
  end;
end;
{ Extract the required part of the string. }
function NodeListExpandPath2(Arg: TByteArray8): TStr79;
var
  Buf190: array[1..80] of byte;
  Temp: TStr79 absolute Buf190;
begin
  if (TWordView3(Arg).v)=FidoNum2 then begin
    Temp := AddBackslash(fexpand(NodeArea));
  end else begin
    Temp := AddBackslash(StripBackslash(fexpand(NodeArea))+'.'+copy(HexWord(TWordView3(Arg).v), 2, 3));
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
  Buf190: array[1..80] of byte;
  Temp: TStr79 absolute Buf190;
begin
  if (TWordView3(Arg).v)=FidoNum2 then begin
    Temp := AddBackslash(fexpand(NodeArea));
  end else begin
    Temp := AddBackslash(StripBackslash(fexpand(NodeArea))+'.'+copy(HexWord(TWordView3(Arg).v), 2, 3));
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
    ProcessWindows2(23, 2, 78, 15, SetuFlag33, 32);
  end;
  UserFlag51 := SetuFlag34;
  PhonNum3 := NodeFlag7;
  if Val2<PhonNum3 then begin
    PhonNum3 := Val2;
  end;
  for SetuNum5 := 1 to PhonNum3 do begin
    if (POctetAt20(FidoTotal)^.v[SetuNum5].v)<>0 then begin
      WriteAt(Val4 + 1, Val6 + SetuNum5, 'Manual');
    end else begin
      WriteAt(Val4, Val6 + SetuNum5, NumberField(PWordAt0(FidoTotal)^[SetuNum5].v, 4)+':'+LongStr(PWordAt2(
FidoTotal)^.v[SetuNum5].v)+'/'+LongStr(PWordAt4(FidoTotal)^.v[SetuNum5].v)+'.'+LongStr(PWordAt6(
FidoTotal)^.v[SetuNum5].v));
    end;
    WriteAt(Val4 + 26, Val6 + SetuNum5, NumberField(PField4(FidoTotal)^.v[SetuNum5].v, 5));
    WriteAt(Val4 + 32, Val6 + SetuNum5, StrUtilCopyText3(PLongAt14(FidoTotal)^.v[SetuNum5].v, 11));
    ImpoFlag7Text := 'תתתתתתת';
    if ((PField2(FidoTotal)^.v[SetuNum5].v) and NodeFlag6)=NodeFlag6 then begin
      FidoFlag24 := 73;
    end;
    if ((PField2(FidoTotal)^.v[SetuNum5].v) and NodeFlag4)=NodeFlag4 then begin
      ImpoFlag8 := 82;
    end;
    if ((PField2(FidoTotal)^.v[SetuNum5].v) and NodeFlag2)=NodeFlag2 then begin
      ImpoFlag9 := 67;
    end;
    if ((PField2(FidoTotal)^.v[SetuNum5].v) and NodeFlag3)=NodeFlag3 then begin
      NodeFlag9 := 72;
    end;
    if ((PField2(FidoTotal)^.v[SetuNum5].v) and NodeFlag)=NodeFlag then begin
      NodeFlag10 := 70;
    end;
    if ((PField2(FidoTotal)^.v[SetuNum5].v) and NodeFlag5)=NodeFlag5 then begin
      ImpoFlag10 := 68;
    end;
    if copy(PText20At8(FidoTotal)^.v[SetuNum5], 2, 2)='UT' then begin
      ImpoFlag11 := 77;
    end;
    WriteAt(Val4 + 47, Val6 + SetuNum5, ImpoFlag7Text);
  end;
  if Arg=0 then begin
    if NodeFlag7>14 then begin
      WriteColourAt(78, 15, FileFlag16, #25);
    end;
  end else begin
    if NodeFlag7>(ScreenRows - 2) then begin
      WriteColourAt(56, ScreenRows - 2, FileFlag16, #25);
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
    OpenWindow(23, 1, ScreenCols, Val6 + 2, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, '');
    DrawNodeList(1);
    SetuNum5 := PickItem(1, Val6, Val4, SetuFlag36, 1, 0, 0);
    if SetuNum5<>27 then begin
      ShowNodeList := Val4;
    end;
    CloseWindow;
  end else begin
    SetuNum5 := PickItem(2, Val6, Val4, SetuFlag36, 23, 0, 0);
    if SetuNum5<>27 then begin
      ShowNodeList := Val4;
    end;
  end;
end;
{ Run node list. }
procedure RunNodeList2(Arg: byte);
var
  Buf191: array[1..18] of byte;
  Total8: longint absolute Buf191;
  Buf192: array[1..26] of byte;
  Temp2: TByteArray43 absolute Buf192;
  Buf193: array[1..22] of byte;
  Temp3: TByteArray21 absolute Buf193;
  Buf194: array[1..2] of byte;
  Num6: word absolute Buf194;
  { Extract the required part of the string. }
  function NodeListCopyText(Val7: TStr12): word;
  begin
    NodeListCopyText := HexToLong(copy(Val7, 1, 4));
  end;
  { Extract the required part of the string. }
  function NodeListCopyText2(Val7: TStr12): word;
  begin
    NodeListCopyText2 := HexToLong(copy(Val7, 5, 4));
  end;
  { Get node list. }
  function GetNodeList(Val7: TStr20): byte;
  var
    Val8: byte;
    Val9: byte absolute Val8;
  begin
    for Val9 := 1 to TOctetView3(Val7).v do begin
      if not ((TDataFields2(Val7).v[Val9]) in [48..57, 65..70, 97..102]) then begin
        GetNodeList := 0;
        exit;
      end;
    end;
    GetNodeList := 1;
  end;
  { Run node list. }
  procedure RunNodeList(Val7: TStr79; Num7: word);
  var
    Val10: array[1..4] of byte;
    Val11: byte absolute Val10;
    Buf195: array[1..10] of byte;
    Val12: byte absolute Buf195;
    Temp4: string absolute Buf195;
    Buf196: array[1..4] of byte;
    Total9: longint absolute Buf196;
    Buf197: array[1..4] of byte;
    Val13: byte;
    Val14: byte absolute Val13;
    Buf198: array[1..21] of byte;
    Temp5: TByteArray43 absolute Buf198;
    Buf199: array[1..14] of byte;
    Val15: byte absolute Buf199;
    Temp6: string absolute Buf199;
    Buf200: array[1..4] of byte;
    Total10: longint absolute Buf200;
    Buf201: array[1..26] of byte;
    Temp7: TByteArray43 absolute Buf201;
    Buf202: array[1..254] of byte;
    Val16: byte;
    Val17: byte absolute Val16;
    Val18: byte;
    Val19: byte absolute Val18;
    Temp8: string absolute Val18;
    { Start the directory search. }
    procedure NodeListFindFile(TCharArray1: TStr12; Total11: longint);
    begin
      if copy(TCharArray1, 10, 3)='REQ' then begin
        PLongAt14(FidoTotal)^.v[NodeFlag7].v := Total11;
        PField2(FidoTotal)^.v[NodeFlag7].v := NodeFlag4;
        POctetAt19(FidoTotal)^.v[NodeFlag7].v := 2;
        assign(FidoStream, NodeListExpandPath2(PFieldAt0(FidoTotal)^[NodeFlag7].v)+'REQ');
        reset(FidoStream);
        if ioresult=0 then begin
          {$I+}while (byte(eof(FidoStream)))=0 do begin{$I-}
            {$I+}readln(FidoStream, FidoArea4); {$I-}
            inc(PField4(FidoTotal)^.v[NodeFlag7].v);
          end;
          close(FidoStream);
          FidoNum3 := ioresult;
        end;
      end else begin
        if copy(TCharArray1, 11, 2)='LO' then begin
          case TOctetView2(TCharArray1).v of
            73: begin
              PField2(FidoTotal)^.v[NodeFlag7].v := NodeFlag6;
            end;
            67: begin
              PField2(FidoTotal)^.v[NodeFlag7].v := NodeFlag2;
            end;
            72: begin
              PField2(FidoTotal)^.v[NodeFlag7].v := NodeFlag3;
            end;
            68: begin
              PField2(FidoTotal)^.v[NodeFlag7].v := NodeFlag5;
            end;
            70: begin
              PField2(FidoTotal)^.v[NodeFlag7].v := NodeFlag;
            end;
            else begin
              PField2(FidoTotal)^.v[NodeFlag7].v := NodeFlag2;
            end;
          end;
          if (TOctetView2(TCharArray1).v)=72 then begin
            POctetAt19(FidoTotal)^.v[NodeFlag7].v := 3;
          end else begin
            POctetAt19(FidoTotal)^.v[NodeFlag7].v := 1;
          end;
          assign(FidoStream, NodeListExpandPath2(PFieldAt0(FidoTotal)^[NodeFlag7].v)+copy(TCharArray1, 10, 3));
          reset(FidoStream);
          if ioresult=0 then begin
            {$I+}while (byte(eof(FidoStream)))=0 do begin{$I-}
              {$I+}readln(FidoStream, Temp8); {$I-}
              if (Val19<>0) and (Val17 in [35, 94]) then begin
                delete(Temp8, 1, 1);
              end;
              findfirst(Temp8, 32, SearchRec(Temp2));                   { Start the directory search. }
              while DosStatus=0 do begin
                inc(PField4(FidoTotal)^.v[NodeFlag7].v);
                inc(PLongAt14(FidoTotal)^.v[NodeFlag7].v, Total8);
                findnext(SearchRec(Temp2));
              end;
            end;
            close(FidoStream);
            FidoNum3 := ioresult;
          end;
        end else begin
          if copy(TCharArray1, 11, 2)='UT' then begin
            PField4(FidoTotal)^.v[NodeFlag7].v := 1;
            PLongAt14(FidoTotal)^.v[NodeFlag7].v := Total11;
            case Val11 of
              73: begin
                PField2(FidoTotal)^.v[NodeFlag7].v := NodeFlag6;
              end;
              67: begin
                PField2(FidoTotal)^.v[NodeFlag7].v := NodeFlag2;
              end;
              72: begin
                PField2(FidoTotal)^.v[NodeFlag7].v := NodeFlag3;
              end;
              68: begin
                PField2(FidoTotal)^.v[NodeFlag7].v := NodeFlag5;
              end;
              70: begin
                PField2(FidoTotal)^.v[NodeFlag7].v := NodeFlag;
              end;
              else begin
                PField2(FidoTotal)^.v[NodeFlag7].v := NodeFlag2;
              end;
            end;
            if (TOctetView2(TCharArray1).v)=72 then begin
              POctetAt19(FidoTotal)^.v[NodeFlag7].v := 3;
            end else begin
              POctetAt19(FidoTotal)^.v[NodeFlag7].v := 0;
            end;
          end else begin
            dec(NodeFlag7);
          end;
        end;
      end;
    end;
  begin
    Num6 := 0;
    findfirst(Val7+'*.*', 48, SearchRec(Temp5));                        { Start the directory search. }
    if DosStatus=3 then begin
      ShowErrorMessage('Outbound not found: '+Val7, 1);
    end else begin
      if ((DosStatus=2) or (DosStatus=18)) and (Num7<>FidoNum2) then begin
        rmdir(StripBackslash(Val7));
        FidoNum3 := ioresult;
      end else begin
        while (DosStatus=0) and (NodeFlag7<250) and (LastKey=0) do begin
          if ((Val14 and 16)=16) and (copy(Temp4, 9, 4)='.PNT') then begin
            inc(Num6);
            findfirst(Val7+Temp4+'\*.*', 32, SearchRec(Temp7));
            if (DosStatus=2) or (DosStatus=18) then begin
              rmdir(Val7+Temp4);
              FidoNum3 := ioresult;
            end else begin
              while (DosStatus=0) and (NodeFlag7<250) and (LastKey=0) do begin
                if ((GetNodeList(copy(Temp4, 1, 8)))<>0) and (Val15=12) then begin
                  inc(NodeFlag7);
                  fillchar(PField(FidoTotal)^[NodeFlag7], 21, 0);
                  if Arg<>0 then begin
                    WriteAt(21, 2, NumberField(NodeFlag7, 3));
                  end;
                  PWordAt0(FidoTotal)^[NodeFlag7].v := Num7;
                  PField3(FidoTotal)^.v[NodeFlag7].v := copy(Temp6, 10, 3);
                  PWordAt2(FidoTotal)^.v[NodeFlag7].v := NodeListCopyText(Temp4);
                  PWordAt4(FidoTotal)^.v[NodeFlag7].v := NodeListCopyText2(Temp4);
                  PWordAt6(FidoTotal)^.v[NodeFlag7].v := NodeListCopyText2(Temp6);
                  NodeListFindFile(Temp6, Total10);
                end;
                findnext(SearchRec(Temp7));
                if KeyReady<>0 then begin
                  LastKey := ReadKeyCode;
                end;
              end;
            end;
          end else begin
            if (((GetNodeList(copy(Temp4, 1, 8)))<>0) and (Val12=12)) or ((Num7=FidoNum2) and (copy(Temp4, 1,
8)='MANUMAIL') and (StarFlag16=7)) then begin
              inc(Num6);
              inc(NodeFlag7);
              fillchar(PField(FidoTotal)^[NodeFlag7], 21, 0);
              if Arg<>0 then begin
                WriteAt(21, 2, NumberField(NodeFlag7, 3));
              end;
              PWordAt0(FidoTotal)^[NodeFlag7].v := Num7;
              PField3(FidoTotal)^.v[NodeFlag7].v := copy(Temp4, 10, 3);
              if copy(Temp4, 1, 8)='MANUMAIL' then begin
                POctetAt20(FidoTotal)^.v[NodeFlag7].v := 1;
              end else begin
                PWordAt2(FidoTotal)^.v[NodeFlag7].v := NodeListCopyText(Temp4);
                PWordAt4(FidoTotal)^.v[NodeFlag7].v := NodeListCopyText2(Temp4);
              end;
              NodeListFindFile(Temp4, Total9);
            end;
          end;
          findnext(SearchRec(Temp5));
          if KeyReady<>0 then begin
            LastKey := ReadKeyCode;
          end;
        end;
      end;
    end;
    if (Num6=0) and (Num7<>FidoNum2) then begin
      rmdir(StripBackslash(Val7));
      FidoNum3 := ioresult;
    end;
    DosStatus := 0;
  end;
begin
  if Arg<>0 then begin
    ShowTermUtil('Scanning outbound    ');
  end;
  NodeFlag7 := 0;
  fillchar(FidoTotalPtr^, 5250, 0);
  findfirst(NodeArea+'*.*', 32, SearchRec(ConfBuf9View));               { Start the directory search. }
  if DosStatus=3 then begin
    MakeDirectories(NodeArea);
  end;
  LastKey := 0;
  RunNodeList(NodeArea, FidoNum2);
  if LastKey<>27 then begin
    ImpoFlag7Text := StripBackslash(fexpand(NodeArea));
    findfirst(ImpoFlag7Text+'.*', 16, SearchRec(ConfBuf9View));
    while (DosStatus=0) and (LastKey=0) and (NodeFlag7<250) do begin
      FileNum19 := pos('.', FidoFlag27Text);
      if (FileNum19<>0) and ((FidoFlag27Buffer[FileNum19 + 1]) in [48..57, 65..70]) and ((FidoFlag27Buffer[FileNum19 +
  2]) in [48..57,
65..70]) and ((FidoFlag27Buffer[FileNum19 + 3]) in [48..57, 65..70]) then begin
        RunNodeList(AddBackslash(copy(ImpoFlag7Text, 1, (ImpoFlag7 - FileNum19) + 1)+FidoFlag27Text), word(HexToLong(copy(
  FidoFlag27Text,
FileNum19 + 1, 3))));
      end;
      findnext(SearchRec(ConfBuf9View));
      if KeyReady<>0 then begin
        LastKey := ReadKeyCode;
      end;
    end;
  end;
  if NodeFlag7>1 then begin
    for FileNum19 := 1 to word(NodeFlag7) - 1 do begin
      for SetuNum5 := FileNum19 + 1 to NodeFlag7 do begin
        if HexWord(PWordAt0(FidoTotal)^[FileNum19].v)+HexWord(PWordAt2(FidoTotal)^.v[FileNum19].v)+HexWord(
PWordAt4(FidoTotal)^.v[FileNum19].v)+HexWord(PWordAt6(FidoTotal)^.v[FileNum19].v)>HexWord(PWordAt0(
FidoTotal)^[SetuNum5].v)+HexWord(PWordAt2(FidoTotal)^.v[SetuNum5].v)+HexWord(PWordAt4(FidoTotal)^.v[SetuNum5].v)+
HexWord(PWordAt6(FidoTotal)^.v[SetuNum5].v) then begin
          Temp3 := PField(FidoTotal)^[FileNum19];
          PField(FidoTotal)^[FileNum19] := PField(FidoTotal)^[SetuNum5];
          PField(FidoTotal)^[SetuNum5] := Temp3;
        end;
      end;
    end;
    for FileNum19 := 1 to word(NodeFlag7) - 1 do begin
      for SetuNum5 := FileNum19 + 1 to NodeFlag7 do begin
        if ((POctetAt19(FidoTotal)^.v[FileNum19].v)=2) and ((POctetAt19(FidoTotal)^.v[SetuNum5].v)<>2) then begin
          Temp3 := PField(FidoTotal)^[FileNum19];
          PField(FidoTotal)^[FileNum19] := PField(FidoTotal)^[SetuNum5];
          PField(FidoTotal)^[SetuNum5] := Temp3;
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
  Val20: byte;
  Val21: byte absolute Val20;
  { Save the screen for the dialogue. }
  procedure NodeListAssignFileError(Val7: byte);
  var
    Buf203: array[1..82] of byte;
    Val22: byte absolute Buf203;
    Temp9: TStr80 absolute Buf203;
    Val23: byte;
    Val24: byte absolute Val23;
    Val10: byte;
    Val11: byte absolute Val10;
    Val25: byte;
    Val26: byte absolute Val25;
    Val27: byte;
    Val28: byte absolute Val27;
    Val29: byte;
    Val30: byte absolute Val29;
  begin
    FidoFlag8 := 0;
    UserFlag46 := FidoFlag13;
    LastKey := 0;
    FileFlag34 := FormatTermUtil2(NodeFlag11View, Arg8);
    TStr80(Arg4) := NodeFlag11View;
    PhonFlag40 := Slot27;
    Slot27 := 192;
    Val24 := 1;
    Val11 := 0;
    repeat
      Temp9 := TermUtilFindFile2(Val24);
      if Val22<>0 then begin
        assign(FidoStream, Temp9);
        {$I+}settextbuf(FidoStream, UIFlag40, 4096); {$I-}
        reset(FidoStream);
        FidoNum3 := ioresult;
        if FidoNum3=0 then begin
          OpenWindow(10, 3, 70, 7, InfoFlag14, InfoFlag15, 2, 0, 0, '');
          WriteAt(2, 1, Temp9);
          WriteAt(2, 2, 'Searching for: '+NodeFlag11View);
          UIFlag45 := 0;
          CallTotal3 := 0;
          LastKey := 0;
          Val11 := 0;
          LastKey := 0;
          Val30 := 0;
          {$I+}while ((byte(eof(FidoStream)))=0) and (LastKey<>27) and (Val11=0) do begin{$I-}
            {$I+}FormatTermUtilHost(0); {$I-}
            Val28 := UtilFlag4;
            if ((CallTotal3 mod 100)=0) or (Val28<>Val30) then begin
              if KeyReady<>0 then begin
                LastKey := ReadKeyCode;
              end;
              if UtilFlag4<>0 then begin
                WriteAt(2, 3, 'Point list   ('+LongStr(CallTotal3)+')');
              end else begin
                WriteAt(2, 3, 'Raw nodelist ('+LongStr(CallTotal3)+')');
              end;
              Val30 := Val28;
            end;
            if ImpoFlag7<>0 then begin
              if FileFlag34<>0 then begin
                if (ImpoFlag7<>0) and (GetTermUtil5<>0) then begin
                  Val11 := 1;
                end;
              end else begin
                if (pos(NodeFlag11View, UpperString(ImpoFlag7Text)))<>0 then begin
                  TStr80(Arg4) := UtilArea2+':'+UtilArea3+'/'+UtilArea4;
                  if UtilArea5<>'0' then begin
                    TStr80(Arg4) := string(Arg4)+'.'+UtilArea5;
                  end;
                  Val11 := 1;
                end;
              end;
              if (Val11<>0) and (Val7<>0) then begin
                if UtilFlag4<>0 then begin
                  WriteAt(2, 3, 'Point list   ('+LongStr(CallTotal3)+')');
                end else begin
                  WriteAt(2, 3, 'Raw nodelist ('+LongStr(CallTotal3)+')');
                end;
                ConfFlag15 := 89;
                ConfFlag16 := 78;
                ConfFlag17 := 65;
                FileNum19 := ShowDialogs2(copy(string(Arg4)+', '+copy(ReplaceChars(StrUtilCopyText4(ImpoFlag7Text, 5),
  [95], 32), 1, 35)+', '+
copy(ReplaceChars(StrUtilCopyText4(ImpoFlag7Text, 3), [95], 32), 1, 30), 1, ScreenCols - 10), 'Yes', 'No', 'Abort', 3, 1);
                case FileNum19 of
                  1: begin
                    LastKey := 13;
                  end;
                  2: begin
                    Val11 := 0;
                  end;
                  3: begin
                    LastKey := 27;
                  end;
                end;
              end;
            end;
          end;
          close(FidoStream);
          FidoNum3 := ioresult;
          CloseWindow;
          if Val11<>0 then begin
            for FileNum19 := 1 to 5 do begin
              SetuNum5 := 8;
              while StrUtilCopyText4(ImpoFlag7Text, SetuNum5Value)<>'' do begin
                if UpperString(StrUtilCopyText4(ImpoFlag7Text, SetuNum5Value))=UserBuf16Buffer[FileNum19] then begin
                  TStr80(Arg) := UserBuf17Buffer[FileNum19];
                end;
                inc(SetuNum5);
              end;
            end;
            NodeFlag11View := copy(ReplaceChars(StrUtilCopyText4(ImpoFlag7Text, 3), [95], 32), 1, 30);
            FidoArea3 := copy(ReplaceChars(StrUtilCopyText4(ImpoFlag7Text, 5), [95], 32), 1, 35);
            NodeArea2 := copy(ReplaceChars(StrUtilCopyText4(ImpoFlag7Text, 6), [95], 32), 1, 25);
            if TermUtilFindText4(NodeArea2, Val26)<>0 then begin
              if FidoFlag26<>0 then begin
                POctetAt77(DialTotal)^.v := UserFlag34;
              end;
              ImpoFlag7Text := DialArea29Buffer[UserFlag34];
              delete(NodeArea2, 1, Slot110[Val26].v);
              NodeArea2 := UserArea16Buffer[Val26]+NodeArea2;
              if FidoFlag26<>0 then begin
                PText24At33(DialTotal)^.v := NodeArea2;
              end;
            end else begin
              if FidoFlag26<>0 then begin
                POctetAt77(DialTotal)^.v := 6;
              end;
              ImpoFlag7Text := InfoBuf7View;
            end;
            if ((TOctetView5(Arg7).v)<>0) or (LastKey=13) then begin
              TermUtilClearBuffer2(string(Arg4), FidoFlag28);
              byte(Arg3) := 0;
              if TermUtilAssignFile(UserArea16)<>0 then begin
                FidoFlag23 := 0;
                {$I+}while ((byte(eof(FidoStream)))=0) and (FidoFlag23=0) do begin{$I-}
                  {$I+}readln(FidoStream, InfoFlag90View); {$I-}
                  if (InfoFlag90<>0) and (not (ImpoFlag13 in [37, 59])) and ((GetTermUtil10(WordAt(InfoFlag90View, 1),
FidoFlag28View))<>0) then begin
                    FidoFlag23 := 1;
                    TStr80(Arg3) := copy(WordAt(InfoFlag90View, 2), 1, 25);
                    FidoFlag8View := copy(WordAt(InfoFlag90View, 3), 1, 8);
                  end;
                end;
                close(FidoStream);
                FidoNum3 := ioresult;
              end;
              RunNodeList3 := 1;
              if Val21<>0 then begin
                TStr80(Arg2) := ImpoFlag7Text+NodeArea2;
              end else begin
                TStr80(Arg2) := NodeArea2;
              end;
            end;
          end;
        end else begin
          ShowErrorMessage('Error opening nodelist: '+Temp9, 1);
        end;
      end;
      inc(Val24);
    until (Val11<>0) or (Val24>3) or (LastKey=27);
    if (LastKey<>27) and (Val11=0) then begin
      ShowErrorMessage('Could not find system', 1);
    end;
    LastKey := 0;
    Slot27 := PhonFlag40;
  end;
begin
  RunNodeList3 := 0;
  FidoFlag7 := 0;
  byte(Arg) := 0;
  Val21 := 1;
  if ((TOctetView5(Arg7).v)<>0) and ((TOctetView6(Arg7).v)=255) then begin
    Val21 := 0;
    delete(Arg7, 1, 1);
  end;
  if (TOctetView5(Arg7).v)=0 then begin
    FileNum19 := 1;
    if NodeFlag7=0 then begin
      FileNum19 := 2;
    end;
    PhonFlag40 := ShowDialogs2(' Destination ', 'Outbound', 'Nodelist', 'Manual', 4, FileNum19Value);
  end else begin
    NodeFlag11View := Arg7;
    NodeListAssignFileError(0);
    PhonFlag40 := 4;
  end;
  case PhonFlag40 of
    1: begin
      if NodeFlag7>0 then begin
        PhonFlag40 := ShowNodeList;
        if PhonFlag40<>0 then begin
          if PText20At8(FidoTotal)^.v[PhonFlag40]<>'MAN' then begin
            Arg8 := PWordAt0(FidoTotal)^[PhonFlag40].v;
            NodeFlag11View := FormatTermUtil3(PFieldAt0(FidoTotal)^[PhonFlag40].v);
            NodeListAssignFileError(1);
          end else begin
            FidoFlag7 := 1;
          end;
        end;
      end else begin
        ShowErrorMessage('Nothing in outbound', 1);
      end;
    end;
    2: begin
      UserFlag := 1;
      SetuNum5 := ShowTermUtil2(FidoArea, 'Node or searchstring', 25, AllCharsView);
      NodeFlag11View := FidoArea;
      UserFlag := 0;
      if (SetuNum5<>27) and (NodeFlag11<>0) then begin
        NodeListAssignFileError(1);
      end;
    end;
    3: begin
      if Arg6<>0 then begin
        UtilArea4Value := 0;
        byte(Arg3) := 0;
        SetuNum5 := ShowTermUtil2(NodeFlag8, 'Number or Phone entry (P+num, P12,P14)', 40, AllCharsView);
        NodeFlag11View := NodeFlag8Text;
        if (SetuNum5<>27) and (NodeFlag11<>0) then begin
          if StarFlag16=7 then begin
            FidoFlag7 := 1;
            if NodeFlag12 in [80, 112] then begin
              if FidoFlag26=0 then begin
                PhoneIOReadBlockPhonebook;
              end;
              FileNum19 := LeadingNumber(copy(NodeFlag11View, 2, 255));
              if (FileNum19>=1) and (FileNum19<=PhonPosn) then begin
                TStr80(Arg2) := DialArea29Buffer[POctetAt77(DialTotalBuffer[FileNum19])^.v]+PText255At33(
  DialTotalBuffer[FileNum19])^.v;
                TStr80(Arg3) := copy(PText255At78(DialTotalBuffer[FileNum19])^.v, 1, 8);
                if ShowTermUtil2(Arg3, 'Password', 10, AllCharsView)=13 then begin
                  RunNodeList3 := 1;
                end;
              end else begin
                ShowErrorMessage('Not in phonebook', 1);
              end;
            end else begin
              TStr80(Arg2) := DialArea29Buffer[UserFlag34]+NodeFlag11View;
              RunNodeList3 := 1;
            end;
          end else begin
            ShowDialogsConfiguration;
          end;
        end;
      end else begin
        if StarFlag16=7 then begin
          FidoFlag7 := 1;
          RunNodeList3 := 1;
        end else begin
          ShowDialogsConfiguration;
        end;
      end;
    end;
  end;
end;
end.
