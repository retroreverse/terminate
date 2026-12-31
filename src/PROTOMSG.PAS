{ Command-line help screens. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ProtoMsg;
interface
uses Imports;
function ProtoMsgGetProtoMsg10(Arg2: byte): word;
function ProtoMsgGetProtoMsg11(Arg2: word): byte;
function ProtoMsgGetProtoMsg12(Arg2: word): TStr30;
function ProtoMsgGetProtoMsg13: byte;
function ProtoMsgGetProtoMsg14(Arg2: byte): TStr50;
procedure ProtoMsgUpdateProtoMsg25;
procedure ProtoMsgUpdateProtoMsg26;
procedure ProtoMsgUpdateProtoMsg27(Arg2: byte);
procedure ProtoMsgUpdateProtoMsg28(Arg2: byte);
procedure ProtoMsgUpdateProtoMsg30;
procedure ReadSend;
procedure ProtoMsgWriteSend(Arg2: string);
procedure ProtoMsgOpenTime;
implementation

{ Dispatch on Arg2. }
function ProtoMsgGetProtoMsg10(Arg2: byte): word;

begin
  case Arg2 of
    1: begin
      ProtoMsgGetProtoMsg10 := 0;
    end;
    2: begin
      ProtoMsgGetProtoMsg10 := 437;
    end;
    3: begin
      ProtoMsgGetProtoMsg10 := 850;
    end;
    4: begin
      ProtoMsgGetProtoMsg10 := 857;
    end;
    5: begin
      ProtoMsgGetProtoMsg10 := 860;
    end;
    6: begin
      ProtoMsgGetProtoMsg10 := 863;
    end;
    7: begin
      ProtoMsgGetProtoMsg10 := 865;
    end;
  end;
end;


{ Update Temp. }
function ProtoMsgGetProtoMsg11(Arg2: word): byte;
var
  Temp: byte;  { argument to ProtoMsgGetProtoMsg10 }

begin
  ProtoMsgGetProtoMsg11 := 0;
  for Temp := 1 to 7 do begin
    if ProtoMsgGetProtoMsg10(Temp)=Arg2 then begin
      ProtoMsgGetProtoMsg11 := Temp;
    end;
  end;
end;


{ Dispatch on Arg2. }
function ProtoMsgGetProtoMsg12(Arg2: word): TStr30;
var
  Temp: word;  { ProtoMsgGetProtoMsg10 result }

begin
  if ProtoMsgGetProtoMsg11(PbSeArea5)<=1 then begin
    Temp := 850;
  end else begin
    Temp := ProtoMsgGetProtoMsg10(ProtoMsgGetProtoMsg11(PbSeArea5));
  end;
  case Arg2 of
    0: begin
      ProtoMsgGetProtoMsg12 := NumberField(Temp, 3)+' Auto-detection';
    end;
    437: begin
      ProtoMsgGetProtoMsg12 := '437 United States';
    end;
    850: begin
      ProtoMsgGetProtoMsg12 := '850 Multilingual - Latin I';
    end;
    857: begin
      ProtoMsgGetProtoMsg12 := '857 Turkish';
    end;
    860: begin
      ProtoMsgGetProtoMsg12 := '860 Portuguese';
    end;
    863: begin
      ProtoMsgGetProtoMsg12 := '863 Canadian-French';
    end;
    865: begin
      ProtoMsgGetProtoMsg12 := '865 Nordic';
    end;
  end;
end;


{ Dispatch on PbSeArea57. }
function ProtoMsgGetProtoMsg13: byte;
var
  Temp: byte;  { temp }

begin
  case PbSeArea57 of
    44, 353: begin
      Temp := 2;
    end;
    2, 33: begin
      Temp := 4;
    end;
    45: begin
      Temp := 5;
    end;
    358: begin
      Temp := 6;
    end;
    37, 49: begin
      Temp := 7;
    end;
    31: begin
      Temp := 8;
    end;
    39: begin
      Temp := 9;
    end;
    46: begin
      Temp := 12;
    end;
    47: begin
      Temp := 13;
    end;
    0: begin
      Temp := 14;
    end;
    34: begin
      Temp := 15;
    end;
  else
    Temp := 1;
  end;
  ProtoMsgGetProtoMsg13 := Temp;
end;


{ Dispatch on Arg2. }
function ProtoMsgGetProtoMsg14(Arg2: byte): TStr50;

begin
  case Arg2 of
    0: begin
      ProtoMsgGetProtoMsg14 := 'Auto-detection '+ProtoMsgGetProtoMsg14(ProtoMsgGetProtoMsg13);
    end;
    1: begin
      ProtoMsgGetProtoMsg14 := 'US';
    end;
    2: begin
      ProtoMsgGetProtoMsg14 := 'British';
    end;
    3: begin
      ProtoMsgGetProtoMsg14 := 'Flemish';
    end;
    4: begin
      ProtoMsgGetProtoMsg14 := 'French-Canadian';
    end;
    5: begin
      ProtoMsgGetProtoMsg14 := 'Danish';
    end;
    6: begin
      ProtoMsgGetProtoMsg14 := 'Finnish';
    end;
    7: begin
      ProtoMsgGetProtoMsg14 := 'German';
    end;
    8: begin
      ProtoMsgGetProtoMsg14 := 'Dutch';
    end;
    9: begin
      ProtoMsgGetProtoMsg14 := 'Italian';
    end;
    10: begin
      ProtoMsgGetProtoMsg14 := 'Swiss French';
    end;
    11: begin
      ProtoMsgGetProtoMsg14 := 'Swiss German';
    end;
    12: begin
      ProtoMsgGetProtoMsg14 := 'Swedish';
    end;
    13: begin
      ProtoMsgGetProtoMsg14 := 'Norwegian';
    end;
    14: begin
      ProtoMsgGetProtoMsg14 := 'French Belgian';
    end;
    15: begin
      ProtoMsgGetProtoMsg14 := 'Spanish';
    end;
  end;
end;


{ Update CallArea4, UserArea12 and call WindowsUpdateWindows43. }
procedure ProtoMsgUpdateProtoMsg25;

begin
  CallArea4 := 131074;
  if OpCrArea12<>0 then begin
    while CallArea4Word<40 do begin
      WindowsUpdateWindows43(char(CentreCol-CallArea4Word), char(word((ord(ScreenRows)-1) shr 1)-UserArea12), char(
  CentreCol+CallArea4Word), char(word((
    ord(ScreenRows)-1) shr 1)+UserArea12+1), char(random(16)), 219);
      inc(CallArea4Word, 2);
      inc(UserArea12);
      if word((ord(ScreenRows)-1) shr 1)<UserArea12 then begin        { Allow for the current screen height. }
        UserArea12 := (ord(ScreenRows)-1) shr 1;
      end;
      UpdateOpCrt11(1);
    end;
  end;
end;


{ Update Total, Temp, UserArea76 and call RunWindows4. }
procedure ProtoMsgUpdateProtoMsg26;
var
  Value: TByteArray1;
  Temp: byte;  { temp }
  Value2: byte;
  Total: byte;  { total }
  Num: word;
  Temp2: word;  { RunStrUtil result }
  Temp3: TCharArray1 absolute Total;

begin
  Total := 250;
  Value2 := 250;
  Temp := 46;
  RunWindows4;
  ProtoMsgUpdateProtoMsg25;
  UserArea76 := chr(14);
  PositionWindows2;
  StrUArea2 := 100;
  for Num := 1 to (ord(ScreenRows)-1)*8 do begin                      { Allow for the current screen height. }
    Temp2 := RunStrUtil(3);
    if Temp2<2 then begin
      UserArea76 := chr(7);
    end else begin
      UserArea76 := chr(15);
    end;
    WriteAt(RunStrUtil(ord(ScreenCols))+1, RunStrUtil(ord(ScreenRows))+1, Temp3[RunStrUtil(3)]);
  end;
  UpdateTFax(ord(ScreenRows)-7);
  if WindArea=0 then begin
    ColourRect(1, 1, ord(ScreenCols), ord(ScreenRows), 7);
  end;
  DrawWindows(CentreCol-20, 4, CentreCol+19, 12, ProtArea10, 3, 1);
  UserArea76 := NodeArea11;
  WriteAt(CentreCol-13, 6, GetStrUtil14('oVí◊¯7@√ü£wπ'#9'”~[em;⁄ò!óÄz', 98190, -1161921180));
  WriteAt(CentreCol-4, 8, GetStrUtil14('üWÇîö*F', 85010, -1161940970));
  WriteAt(CentreCol-15, 10, GetStrUtil14('€ˆƒÓe'#11'!H∞q>ﬁ±õ^Ñ='#0'@ Gyˆ'#6'G $ùÿµ', 42705, -1161922881));
  if SetuArea10=187 then begin
    ScanMenuFmt(25);
  end else begin
    ScanMenuFmt(50);
  end;
  WinPickUpdateWinPick20;
  UserArea76 := chr(7);
  PositionWindows2;
end;


{ Associate a path with Temp28. }
procedure ProtoMsgUpdateProtoMsg27(Arg2: byte);
var
  Total: longint;  { total }
  Temp2: longint;  { temp2 }
  Temp4: TByteArray1;  { temp4 }
  Temp5: TByteArray185;  { temp5 }
  Num2: word;
  Temp6: TByteArray20;  { temp6 }
  Value3: byte;
  Temp7: TByteArray135;  { temp7 }
  Temp8: TByteArray128;  { temp8 }
  Total2: longint;  { total2 }
  Temp9: TByteArray1;  { temp9 }
  Temp10: TByteArray9;  { temp10 }
  Temp11: TByteArray6;  { temp11 }
  Value4: byte;
  Value5: byte;
  Temp12: TByteArray210;  { temp12 }
  Value6: byte;
  Temp13: TByteArray409;  { temp13 }
  Temp14: TStr101;  { temp14 }
  Temp15: TByteArray174;  { temp15 }
  Value7: byte;
  Value8: byte;
  Temp16: TByteArray6;  { temp16 }
  Temp17: TByteArray80;  { temp17 }
  Temp18: TByteArray128;  { temp18 }
  Total3: longint;  { total3 }
  Total4: longint;  { total4 }
  Temp19: TByteArray1;  { temp19 }
  Temp20: TByteArray247;  { temp20 }
  Temp21: TByteArray128;  { temp21 }
  Temp22: TByteArray1;  { temp22 }
  Temp23: TStr50;  { temp23 }
  Temp24: TByteArray1;  { temp24 }
  Temp25: TStr50;  { temp25 }
  Temp26: TByteArray1;  { temp26 }
  Temp27: TStr50;  { temp27 }
  Value9: byte;
  Temp28: TFields13 absolute Temp18;
  Temp29: TByteArray80 absolute Temp17;
  Temp30: TFields14 absolute Temp18;
  Temp31: TFields2 absolute Temp10;
  Temp32: TFields3 absolute Temp10;
  Temp33: TFields4 absolute Temp10;
  Temp34: TFields13 absolute Temp21;
  Temp35: TByteArray247 absolute Temp20;
  Temp36: TFields15 absolute Temp21;
  Temp37: TFields5 absolute Temp20;
  Temp38: TFields6 absolute Total4;
  Temp39: TFields7 absolute Temp20;
  Temp40: TFields8 absolute Temp20;
  Value10: byte absolute Temp27;
  Temp41: TFields9 absolute Temp15;
  Value11: byte absolute Temp23;
  Temp42: TByteArray51 absolute Temp23;
  Temp43: string absolute Temp13;
  Temp44: TFields10 absolute Temp13;
  Temp45: TFields13 absolute Temp8;
  Temp46: TByteArray135 absolute Temp7;
  Temp47: TFields16 absolute Temp8;
  Temp48: TFields11 absolute Temp6;
  Temp49: TFields6 absolute Temp2;
  Temp50: TItems absolute Value3;
  Temp51: TItems2 absolute Value3;

  { Return StrUtilGetStrUtil49(Arg12, 11-(ArgView+1) shr 1). }
  function ProtoMsgSetReset(Arg12: string): string;
  var
    ArgView: byte absolute Arg12;

  begin
    ProtoMsgSetReset := StrUtilGetStrUtil49(Arg12, 11-(ArgView+1) shr 1);
  end;


begin
  if ProtArea12=#1 then begin
    FileArea19 := chr(113);
  end else begin
    FileArea19 := chr(112);
  end;
  UserArea76 := chr(7);
  PositionWindows2;
  WindowsUpdateWindows43(char(1), char(5), ScreenCols, char(ord(ScreenRows)-1-1), char(7), ord(ProtArea21));
  if (Arg2<>0) and ((ExtPArea26=0) and (SetuArea10=187)) then begin
    CallArea4Word := ord(ScreenCols)-48;                              { Allow for the width of the current screen. }
    DrawWindows(ord(CallArea4Ch), 6, ord(ScreenCols)-1, 11, UserArea26, 3, 1);
    if ReleaseFlag<>'y' then begin
      WriteColourAt(CallArea4Word+31, 6, UserArea27, HostArea4+GetStrUtil14(#9']É≤ó]+'#25'«'#29'YÕ%/', 13623,
  -1161949350)+HostArea3);
      PutCellAttr(CallArea4Word+31, 6, UserArea26);
      PutCellAttr(CallArea4Word+46, 6, UserArea26);
    end else begin
      WriteColourAt(CallArea4Word+25, 6, UserArea27, HostArea4+GetStrUtil14('ÎáΩë¥˜Ø'#25'á›æ~Ao∆Q3¡n', 33453,
  -1161946011)+HostArea3);
      PutCellAttr(CallArea4Word+25, 6, UserArea26);
      PutCellAttr(CallArea4Word+46, 6, UserArea26);
    end;
    if SetuArea81<>0 then begin
      UserArea76 := UserArea28;
    end else begin
      UserArea76 := chr(8);
    end;
    WriteAt(CallArea4Word+1, 7, ' '+PadRight(CentreText(TrimRight(copy(GetKeyTables(1, 0), 1, 44)), 22), 45));
    WriteAt(CallArea4Word+1, 8, ' '+PadRight(CentreText(TrimRight(copy(GetKeyTables(2, 0), 1, 44)), 22), 45));
    WriteAt(CallArea4Word+1, 9, ' '+PadRight(CentreText(TrimRight(copy(GetKeyTables(3, 0), 1, 44)), 22), 45));
    WriteAt(CallArea4Word+1, 10, ' '+PadRight(CentreText(TrimRight(copy(GetKeyTables(4, 0), 1, 44)), 22), 45));
  end;
  UserArea76 := chr(7);
  if StarArea12=0 then begin
    PbSeArea417 := '€€€€∞';
    NodeArea17 := '€∞   ';
    PbSeArea418 := '€€€€∞';
    FidoArea44 := '   €∞';
    PbSeArea419 := '€€€€∞';
    CallArea5 := 99;
    for UserArea12 := 1 to 5 do begin
      for CallArea4Word := 1 to CnstArea54View[UserArea12].a do begin
        CallArea5 := word(CnstArea54View2[UserArea12][CallArea4Word])+CallArea5;
      end;
    end;
    if CallArea5<>4237 then begin
      ReadTimeTermKeys;
    end;
    if SetuArea10=187 then begin
      PbFiArea := ord(ScreenCols)-11;                                 { Allow for the width of the current screen. }
    end else begin
      PbFiArea := ord(ScreenCols)-6;
    end;
    for CallArea4Word := 1 to 5 do begin
      WriteAt(PbFiAreaValue, word(ord(ScreenRows)-8)+CallArea4Word, ReplaceChars(CnstArea54View3[CallArea4Word], [32],
  ord(
    ProtArea21)));
    end;
    if SetuArea10=187 then begin
      PbSeArea417 := '€€€€∞';
      NodeArea17 := '€∞ €∞';
      PbSeArea418 := '€€€€∞';
      FidoArea44 := '€∞';
      PbSeArea419 := '€∞';
      CallArea5 := 1265;
      for UserArea12 := 1 to 5 do begin
        for CallArea4Word := 1 to CnstArea54View[UserArea12].a do begin
          CallArea5 := word(CnstArea54View2[UserArea12][CallArea4Word])+CallArea5;
        end;
      end;
      if CallArea5<>4981 then begin
        ReadTimeTermKeys;
      end;
      for CallArea4Word := 1 to 5 do begin
        WriteAt(ord(ScreenCols)-5, word(ord(ScreenRows)-8)+CallArea4Word, ReplaceChars(CnstArea54View3[CallArea4Word],
  [32], ord(
    ProtArea21)));
      end;
    end else if (Arg2<>0) and (ExtPArea26=0) then begin
      { Associate the file with its DOS name. }
      assign(Temp28, StarArea18+GetStrUtil14('∂Ÿæ', 15300, -1161944563));
      reset(Temp28, 1001);
      read(Temp30, Temp29);
      close(Temp28);
      StrUArea2 := Temp31.f;
      for CallArea4Word := ofs(Temp16) to ofs(Temp32.f) do begin
        char(mem[sseg: CallArea4Word]) := char(ord(char(mem[sseg: CallArea4Word])) xor random(256));
      end;
      Total2 := -1;
      for CallArea4Word := ofs(Temp16) to ofs(Temp10) do begin
        Total2 := UpdateCrc32(ord(char(mem[sseg: CallArea4Word])), Total2);
      end;
      { Check the file operation. }
      if (ioresult=0) and ((Value8=0) and ((Value5=0) and (Total2=Temp33.f))) then begin
        assign(Temp34, StarArea18+GetStrUtil14('‹j'#31, 21005, -1161944160));
        reset(Temp34, 256);
        read(Temp36, Temp35);
        close(Temp34);
        NodeArea8 := ioresult;
        if NodeArea8=0 then begin
          StrUArea2 := Total3;
          for CallArea4Word := ofs(Temp37.f) to ofs(Temp38.f) do begin
            char(mem[sseg: CallArea4Word]) := char(ord(char(mem[sseg: CallArea4Word])) xor random(256));
          end;
          Total2 := -1;
          for CallArea4Word := ofs(Temp37.f) to ofs(Temp19) do begin
            Total2 := UpdateCrc32(ord(char(mem[sseg: CallArea4Word])), Total2);
          end;
          { Locate the text in the string. }
          if (Total2<>Total4) or (pos(TrimRight(Temp39.f), FidoArea15)=0) then begin
            NodeArea8 := 1;
          end;
        end;
        if NodeArea8=0 then begin
          WindowsUpdateWindows43(char(2), char(ord(ScreenRows)-19), char(25), char(ord(ScreenRows)-3), char(112), 32);
          PbFiArea2 := RepeatChar(ord(UserArea10), 22);
          WriteAt(3, ord(ScreenRows)-19, PbFiArea2);
          WriteAt(3, ord(ScreenRows)-13, PbFiArea2);
          WriteAt(7, ord(ScreenRows)-17, GetStrUtil14('·íï'#27'ä)Yøì'#21#19#23'z'#13, 92250, -1161951712));
          WriteAt(3, ord(ScreenRows)-15, ProtoMsgSetReset(Temp40.f));
        end else begin
          WindowsUpdateWindows43(char(2), char(ord(ScreenRows)-11), char(25), char(ord(ScreenRows)-3), char(112), 32);
        end;
        WriteAt(3, ord(ScreenRows)-11, GetStrUtil14('ºe∂[ê¢µl‚0µÔæ”´ç~'#2#15'Óè', 34089, -1161928567));
        Value10 := 0;
        Temp23 := Temp41.f;
        if Value11>22 then begin
          Value9 := 22;
          while (Value9>1) and (Temp42[Value9]<>32) do begin
            dec(Value9);
          end;
          Temp25 := copy(Temp23, Value9+1, 22);                       { Extract the required part of the string. }
          delete(Temp23, Value9, 50);
          Temp27 := Temp14;
        end else begin
          Temp25 := Temp14;
        end;
        WriteAt(3, ord(ScreenRows)-9, ProtoMsgSetReset(Temp23));
        WriteAt(3, ord(ScreenRows)-8, ProtoMsgSetReset(Temp25));
        WriteAt(3, ord(ScreenRows)-7, ProtoMsgSetReset(Temp27));
        Value10 := 0;
        Temp23 := Temp43;
        if Value11>22 then begin
          Value9 := 22;
          while (Value9>1) and (Temp42[Value9]<>32) do begin
            dec(Value9);
          end;
          Temp25 := copy(Temp23, Value9+1, 22);                       { Extract the required part of the string. }
          delete(Temp23, Value9, 50);
          Temp27 := Temp44.f;
        end else begin
          Temp25 := Temp44.f;
        end;
        WriteAt(3, ord(ScreenRows)-5, ProtoMsgSetReset(Temp23));
        WriteAt(3, ord(ScreenRows)-4, ProtoMsgSetReset(Temp25));
        WriteAt(3, ord(ScreenRows)-3, ProtoMsgSetReset(Temp27));
      end;
    end;
  end else if StarArea12=1 then begin
    PbSeArea417 := '€€∞   €€∞ €€€€€€∞ €€€€∞';
    NodeArea17 := '€€∞   €€∞   €€∞   €€∞';
    PbSeArea418 := '€€∞   €€∞   €€∞   €€€∞';
    FidoArea44 := '€€∞   €€∞   €€∞   €€∞';
    PbSeArea419 := '€€€€∞ €€∞   €€∞   €€€€∞';
    CallArea5 := 9494;
    for UserArea12 := 1 to 5 do begin
      for CallArea4Word := 1 to CnstArea54View[UserArea12].a do begin
        CallArea5 := word(CnstArea54View2[UserArea12][CallArea4Word])+CallArea5;
      end;
    end;
    if CallArea5<>25431 then begin
      ReadTimeTermKeys;
    end;
    for CallArea4Word := 1 to 5 do begin
      WriteAt(ord(ScreenCols)-23, word(ord(ScreenRows)-8)+CallArea4Word, ReplaceChars(CnstArea54View3[CallArea4Word],
  [32], ord(
    ProtArea21)));
    end;
    WindowsUpdateWindows43(char(2), char(ord(ScreenRows)-11), char(25), char(ord(ScreenRows)-3), char(112), 32);
    WriteAt(7, ord(ScreenRows)-11, GetStrUtil14('ú'#12'·Í'#127'≠â„ßôÌ!2A', 32703, -1161951712));
    { Associate the file with its DOS name. }
    assign(Temp45, StarArea18+GetStrUtil14('ÿ{Y', 41383, -1161942008));
    reset(Temp45, 352);
    NodeArea8 := ioresult;
    if NodeArea8=0 then begin
      read(Temp47, Temp46);
      read(Temp47, Temp46);
      close(Temp45);
      NodeArea8 := ioresult;
      if NodeArea8=0 then begin
        StrUArea2 := Total;
        for CallArea4Word := ofs(Temp48.f) to ofs(Temp49.f) do begin
          char(mem[sseg: CallArea4Word]) := char(ord(char(mem[sseg: CallArea4Word])) xor RunStrUtil(256));
        end;
        Total2 := -1;
        for CallArea4Word := ofs(Temp48.f) to ofs(Temp4) do begin
          Total2 := UpdateCrc32(ord(char(mem[sseg: CallArea4Word])), Total2);
        end;
        if (Total2<>Temp2) or (StarArea13<>Num2) then begin
          NodeArea8 := 1;
        end else begin
          for CallArea4Word := 1 to 7 do begin
            WriteAt(11-(Temp50[CallArea4Word].a+1) shr 1+3, word(ord(ScreenRows)-10)+CallArea4Word,
  Temp51[CallArea4Word]);
          end;
        end;
      end;
    end;
    if NodeArea8<>0 then begin
      UserArea76 := chr(7);
      UpdateOpCrt10;
      {$I+}writeln(StdOutput, GetStrUtil14(
    'ÖÙA'#28'}'#24'Ktﬂ\–^°<4VÅ'#0'‡Ç'#9'ú+˚Ût÷=]'#1'¡HiÔıbò-‚5Mgã∫\π“/'#15'øÚF≠8¯'#3'Nà$≈', 92674, -1161913349)); {$I-}
      RunWindows3;
      halt;
    end;
    UserArea76 := chr(7);
  end else if StarArea12=2 then begin
    PbSeArea417 := '€€€€∞ €∞  €∞€∞ €€€∞';
    NodeArea17 := '€€∞€∞ €∞  €∞€∞ €∞  ';
    PbSeArea418 := '€€€€∞ €∞  €∞€∞ €€€∞';
    FidoArea44 := '€€∞   €∞  €∞€∞   €∞';
    PbSeArea419 := '€€∞   €€∞ €€€∞ €€€∞';
    CallArea5 := 3476;
    for UserArea12 := 1 to 5 do begin
      for CallArea4Word := 1 to CnstArea54View[UserArea12].a do begin
        CallArea5 := word(CnstArea54View2[UserArea12][CallArea4Word])+CallArea5;
      end;
    end;
    if CallArea5<>18157 then begin
      ReadTimeTermKeys;
    end;
    for CallArea4Word := 1 to 5 do begin
      WriteAt(ord(ScreenCols)-19, word(ord(ScreenRows)-8)+CallArea4Word, ReplaceChars(CnstArea54View3[CallArea4Word],
  [32], ord(
    ProtArea21)));
    end;
  end else begin
    halt;
  end;
  UserArea76 := ProtArea12;
  ProcessWindows3(1, ord(ScreenRows)-1, ord(UserArea10), ord(ScreenCols));
  if ProtArea12<#6 then begin
    WindowsCopyText(1, ord(ScreenRows)-1, '^'+LongStr(ord(ProtArea12)+10)+UserArea10+'^'+LongStr(ord(ProtArea12)+1+1)+
  UserArea10+'^'+
    LongStr(ord(ProtArea12)+8)+UserArea10);
    WindowsCopyText(ord(ScreenCols)-1-1, ord(ScreenRows)-1, '^'+LongStr(ord(ProtArea12)+8)+UserArea10+'^'+LongStr(ord(
  ProtArea12)+1+1)+
    UserArea10+'^'+LongStr(ord(ProtArea12)+10)+UserArea10);
  end;
  DrawWindows(1, 1, ord(ScreenCols), 4, FileArea19, 6, 1);
  UserArea76 := FileArea19;
  if SetuArea10=187 then begin
    PbFiArea2 := GetStrUtil14('s4∞¨∂>Ê[ƒ'#9'V'#16, 43985, -1161939719)+' ';
  end else if StarArea12=1 then begin
    PbFiArea2 := GetStrUtil14('í'#11'>'#11, 95323, -1161945068)+' ';
  end else if StarArea12=2 then begin
    PbFiArea2 := GetStrUtil14(#8'wx'#16'°', 82110, -1161944792)+' ';
  end else begin
    PbFiArea2Ch := chr(0);
  end;
  PbFiArea2 := GetStrUtil14('s'#16'¶8]£ƒ@úÀ', 80030, -1161937537)+PbFiArea2+GetStrUtil14(
    'ƒŒí<'#1'’Br‘«2¯6P'#21'm«"„˛M8'#29'ôü¡≥u}˘≈∞l·'#19'.¥éÜ', 40952, -1161931107)+StarArea11;
  WriteAt(CentreCol-ord(PbFiArea2Ch) shr 1+1, 2, PbFiArea2);
  WriteAt(CentreCol-35, 3, GetStrUtil14(
    '§{Íá¬∑˜⁄/ó'#12'ïrÚ GX•˝X-rÅüU'#127'BÀ,~n‡a˘–Ä…'#28#15'À'#5'BÆ±'#6'QWÍÅ0Æ”æEÃö˚Ç≤>≈Ìﬁ•tæ≈j™', 38657, -1161895168));
end;


{ Dispatch on Arg2. }
procedure ProtoMsgUpdateProtoMsg28(Arg2: byte);
var
  Value: byte;

begin
  Value := 0;
  case Arg2 of
    1: begin
      ProtArea10 := chr(25);
      NodeArea11 := chr(23);
      ScrArea17 := chr(30);
      EngArea50 := chr(23);
      ProtArea11 := 31;
      UserArea26 := chr(11);
      ProtArea12 := chr(1);
      UserArea27 := chr(30);
      UserArea28 := chr(7);
      SetuArea17 := chr(3);
      ModeArea37 := chr(14);
      SetuArea18 := 11;
      ModeArea38 := chr(113);
      ProtArea13 := chr(23);
      ProtArea14 := chr(7);
      ProtArea15 := 79;
      ProtArea16 := chr(48);
      ProtArea17 := chr(59);
      ProtArea18 := chr(113);
      ProtArea19 := chr(112);
    end;
    2: begin
      ProtArea10 := chr(48);
      NodeArea11 := chr(59);
      ScrArea17 := chr(62);
      EngArea50 := chr(48);
      ProtArea11 := 62;
      UserArea26 := chr(10);
      ProtArea12 := chr(4);
      UserArea27 := chr(30);
      UserArea28 := chr(7);
      SetuArea17 := chr(3);
      ModeArea37 := chr(14);
      SetuArea18 := 11;
      ModeArea38 := chr(112);
      ProtArea13 := chr(3);
      ProtArea14 := chr(48);
      ProtArea15 := 32;
      ProtArea16 := chr(48);
      ProtArea17 := chr(59);
      ProtArea18 := chr(112);
      ProtArea19 := chr(48);
    end;
    3: begin
      ProtArea10 := chr(59);
      NodeArea11 := chr(62);
      ScrArea17 := chr(63);
      EngArea50 := chr(112);
      ProtArea11 := 127;
      UserArea26 := chr(48);
      ProtArea12 := chr(59);
      UserArea27 := chr(62);
      UserArea28 := chr(63);
      SetuArea17 := chr(59);
      ModeArea37 := chr(62);
      SetuArea18 := 14;
      ModeArea38 := chr(112);
      ProtArea13 := chr(27);
      ProtArea14 := chr(7);
      ProtArea15 := 112;
      ProtArea16 := chr(27);
      ProtArea17 := chr(30);
      ProtArea18 := chr(14);
      ProtArea19 := chr(2);
    end;
    4: begin
      ProtArea10 := chr(25);
      NodeArea11 := chr(30);
      ScrArea17 := chr(31);
      EngArea50 := chr(23);
      ProtArea11 := 31;
      UserArea26 := chr(30);
      ProtArea12 := chr(27);
      UserArea27 := chr(30);
      UserArea28 := chr(31);
      SetuArea17 := chr(27);
      ModeArea37 := chr(30);
      SetuArea18 := 31;
      ModeArea38 := chr(113);
      ProtArea13 := chr(7);
      ProtArea14 := chr(112);
      ProtArea15 := 48;
      ProtArea16 := chr(48);
      ProtArea17 := chr(62);
      ProtArea18 := chr(79);
      ProtArea19 := chr(23);
    end;
    5: begin
      ProtArea10 := chr(25);
      NodeArea11 := chr(30);
      ScrArea17 := chr(23);
      EngArea50 := chr(78);
      ProtArea11 := 79;
      UserArea26 := chr(31);
      ProtArea12 := chr(27);
      UserArea27 := chr(31);
      UserArea28 := chr(30);
      SetuArea17 := chr(31);
      ModeArea37 := chr(31);
      SetuArea18 := 31;
      ModeArea38 := chr(79);
      ProtArea13 := chr(31);
      ProtArea14 := chr(30);
      ProtArea15 := 79;
      ProtArea16 := chr(30);
      ProtArea17 := chr(31);
      ProtArea18 := chr(79);
      ProtArea19 := chr(23);
    end;
    6: begin
      ProtArea10 := chr(112);
      NodeArea11 := chr(127);
      ScrArea17 := chr(116);
      EngArea50 := chr(48);
      ProtArea11 := 79;
      UserArea26 := chr(112);
      ProtArea12 := chr(123);
      UserArea27 := chr(15);
      UserArea28 := chr(112);
      SetuArea17 := chr(127);
      ModeArea37 := chr(116);
      SetuArea18 := 15;
      ModeArea38 := chr(15);
      ProtArea13 := chr(23);
      ProtArea14 := chr(30);
      ProtArea15 := 15;
      ProtArea16 := chr(112);
      ProtArea17 := chr(113);
      ProtArea18 := chr(79);
      ProtArea19 := chr(23);
    end;
    7: begin
      ProtArea10 := chr(7);
      NodeArea11 := chr(15);
      ScrArea17 := chr(7);
      EngArea50 := chr(112);
      ProtArea11 := 15;
      UserArea26 := chr(15);
      ProtArea12 := chr(7);
      UserArea27 := chr(112);
      UserArea28 := chr(7);
      SetuArea17 := chr(15);
      ModeArea37 := chr(112);
      SetuArea18 := 112;
      ModeArea38 := chr(112);
      ProtArea13 := chr(7);
      ProtArea14 := chr(15);
      ProtArea15 := 112;
      ProtArea16 := chr(112);
      ProtArea17 := chr(15);
      ProtArea18 := chr(15);
      ProtArea19 := chr(112);
    end;
    8: begin
      ProtArea10 := chr(112);
      NodeArea11 := chr(127);
      ScrArea17 := chr(112);
      EngArea50 := chr(112);
      ProtArea11 := 127;
      UserArea26 := chr(112);
      ProtArea12 := chr(112);
      UserArea27 := chr(15);
      UserArea28 := chr(112);
      SetuArea17 := chr(127);
      ModeArea37 := chr(127);
      SetuArea18 := 112;
      ModeArea38 := chr(15);
      ProtArea13 := chr(7);
      ProtArea14 := chr(15);
      ProtArea15 := 112;
      ProtArea16 := chr(112);
      ProtArea17 := chr(127);
      ProtArea18 := chr(15);
      ProtArea19 := chr(112);
    end;
    9: begin
      ProtArea10 := chr(93);
      NodeArea11 := chr(94);
      ScrArea17 := chr(95);
      EngArea50 := chr(76);
      ProtArea11 := 78;
      UserArea26 := chr(42);
      ProtArea12 := chr(8);
      UserArea27 := chr(47);
      UserArea28 := chr(32);
      SetuArea17 := chr(42);
      ModeArea37 := chr(46);
      SetuArea18 := 11;
      ModeArea38 := chr(79);
      ProtArea13 := chr(112);
      ProtArea14 := chr(7);
      ProtArea15 := 48;
      ProtArea16 := chr(19);
      ProtArea17 := chr(27);
      ProtArea18 := chr(46);
      ProtArea19 := chr(71);
    end;
    10: begin
      ProtArea10 := chr(80);
      NodeArea11 := chr(93);
      ScrArea17 := chr(95);
      EngArea50 := chr(93);
      ProtArea11 := 94;
      UserArea26 := chr(87);
      ProtArea12 := chr(8);
      UserArea27 := chr(92);
      UserArea28 := chr(80);
      SetuArea17 := chr(94);
      ModeArea37 := chr(92);
      SetuArea18 := 80;
      ModeArea38 := chr(71);
      ProtArea13 := chr(87);
      ProtArea14 := chr(80);
      ProtArea15 := 71;
      ProtArea16 := chr(93);
      ProtArea17 := chr(92);
      ProtArea18 := chr(92);
      ProtArea19 := chr(93);
    end;
    11: begin
      Value := 1;
      ProtArea10 := chr(176);
      NodeArea11 := chr(185);
      ScrArea17 := chr(177);
      EngArea50 := chr(159);
      ProtArea11 := 155;
      UserArea26 := chr(155);
      ProtArea12 := chr(1);
      UserArea27 := chr(155);
      UserArea28 := chr(159);
      SetuArea17 := chr(155);
      ModeArea37 := chr(158);
      SetuArea18 := 11;
      ModeArea38 := chr(207);
      ProtArea13 := chr(159);
      ProtArea14 := chr(240);
      ProtArea15 := 224;
      ProtArea16 := chr(135);
      ProtArea17 := chr(142);
      ProtArea18 := chr(113);
      ProtArea19 := chr(112);
    end;
    12: begin
      Value := 1;
      ProtArea10 := chr(241);
      NodeArea11 := chr(240);
      ScrArea17 := chr(252);
      EngArea50 := chr(159);
      ProtArea11 := 155;
      UserArea26 := chr(185);
      ProtArea12 := chr(1);
      UserArea27 := chr(185);
      UserArea28 := chr(176);
      SetuArea17 := chr(188);
      ModeArea37 := chr(185);
      SetuArea18 := 11;
      ModeArea38 := chr(159);
      ProtArea13 := chr(159);
      ProtArea14 := chr(240);
      ProtArea15 := 224;
      ProtArea16 := chr(135);
      ProtArea17 := chr(142);
      ProtArea18 := chr(135);
      ProtArea19 := chr(143);
    end;
    13: begin
      Value := 1;
      ProtArea10 := chr(241);
      NodeArea11 := chr(240);
      ScrArea17 := chr(252);
      EngArea50 := chr(241);
      ProtArea11 := 252;
      UserArea26 := chr(135);
      ProtArea12 := chr(1);
      UserArea27 := chr(142);
      UserArea28 := chr(135);
      SetuArea17 := chr(143);
      ModeArea37 := chr(142);
      SetuArea18 := 11;
      ModeArea38 := chr(159);
      ProtArea13 := chr(139);
      ProtArea14 := chr(240);
      ProtArea15 := 159;
      ProtArea16 := chr(135);
      ProtArea17 := chr(142);
      ProtArea18 := chr(159);
      ProtArea19 := chr(176);
    end;
    14: begin
      ProtArea10 := chr(7);
      NodeArea11 := chr(7);
      ScrArea17 := chr(15);
      EngArea50 := chr(112);
      ProtArea11 := 112;
      UserArea26 := chr(7);
      ProtArea12 := chr(7);
      UserArea27 := chr(112);
      UserArea28 := chr(7);
      SetuArea17 := chr(7);
      ModeArea37 := chr(7);
      SetuArea18 := 112;
      ModeArea38 := chr(15);
      ProtArea13 := chr(7);
      ProtArea14 := chr(15);
      ProtArea15 := 112;
      ProtArea16 := chr(112);
      ProtArea17 := chr(112);
      ProtArea18 := chr(15);
      ProtArea19 := chr(7);
    end;
  end;
  UserArea42 := Value;
end;


{ Write a block to ImpoArea12. }
procedure ProtoMsgUpdateProtoMsg30;
var
  Num3: TStr79;
  Temp52: TStr79;  { temp52 }
  Flag: boolean;  { boolean for ProtoMsgUpdateProtoMsg30 }
  Flag2: boolean;  { boolean for ProtoMsgUpdateProtoMsg30 }

  { Call WriteAt. }
  procedure ProtoMsgUpdateProtoMsg29;

  begin
    if Flag2 then begin
      if UserArea12*16+CallArea4Word=ord(StarArea47View[UserArea12*16+CallArea4Word]) then begin
        UserArea76 := SetuArea17;
      end else begin
        UserArea76 := UserArea28;
      end;
      if Flag then begin
        WriteAt(CallArea4Word*4+1+1, UserArea12+4, ' '+StarArea47View[UserArea12*16+CallArea4Word]+' ');
      end else begin
        WriteAt(CallArea4Word*4+1+1, UserArea12+4, NumberField(word(ord(StarArea47View[UserArea12*16+CallArea4Word])), 3)+
  ' ');
      end;
    end else begin
      if UserArea12*16+CallArea4Word=ord(StarArea48View[UserArea12*16+CallArea4Word]) then begin
        UserArea76 := SetuArea17;
      end else begin
        UserArea76 := UserArea28;
      end;
      if Flag then begin
        WriteAt(CallArea4Word*4+1+1, UserArea12+4, ' '+StarArea48View[UserArea12*16+CallArea4Word]+' ');
      end else begin
        WriteAt(CallArea4Word*4+1+1, UserArea12+4, NumberField(word(ord(StarArea48View[UserArea12*16+CallArea4Word])), 3)+
  ' ');
      end;
    end;
  end;


  { Update UserArea76, UserArea12, CallArea4Word and call WriteAt. }
  procedure ProtoMsgUpdateTable;

  begin
    UserArea76 := SetuArea17;
    WriteAt(13, 1, PadRight(ProtArea6, 8));
    UserArea76 := SetuArea17;
    WriteAt(13, 1, PadRight(ProtArea6, 8));
    WriteAt(13, 2, PadRight(ProtArea, 53));
    UserArea76 := ModeArea37;
    if Flag2 then begin
      WriteAt(47, 3, '( Incoming table )');
    end else begin
      WriteAt(47, 3, '( Outgoing table )');
    end;
    for UserArea12 := 0 to 15 do begin
      for CallArea4Word := 0 to 15 do begin
        ProtoMsgUpdateProtoMsg29;
      end;
    end;
  end;


  { Read a block from ImpoArea12. }
  procedure ProtoMsgWriteFile;
  var
    Num4: word;
    Num5: word;

  begin
    if TermKeysGetTermKeys31(Num3, ' File to convert ', 0) and (TermScrGetTermScr3(Num3, 46, 1, 1) and
  TermKeysGetTermKeys31(Temp52, ' Output to which file ',
    0)) then begin
      assign(ImpoArea12, Num3);                                       { Associate the file with its DOS name. }
      reset(ImpoArea12, 1);
      if ioresult=0 then begin
        assign(FileArea53, Temp52);
        rewrite(FileArea53, 1);
        if ioresult=0 then begin
          repeat
            blockread(ImpoArea12, FidoArea43, 4096, Num4);
            if Flag2 then begin
              for CallArea4Word := 1 to Num4 do begin
                CnstArea89View[CallArea4Word] := StarArea47View[ord(CnstArea89View[CallArea4Word])];
              end;
            end else begin
              for CallArea4Word := 1 to Num4 do begin
                CnstArea89View[CallArea4Word] := StarArea48View[ord(CnstArea89View[CallArea4Word])];
              end;
            end;
            blockwrite(FileArea53, FidoArea43, Num4, Num5);           { Write the buffered data. }
          until (Num4=0) or (Num5<>Num4);
          close(FileArea53);
          TermKeysUpdateTermKeys19('Done', 1);
        end else begin
          TermKeysUpdateTermKeys19('Could not write to file', 1);
        end;
        close(ImpoArea12);
      end else begin
        TermKeysUpdateTermKeys19('Could not open file', 1);
      end;
    end;
  end;


begin
  Flag2 := true;
  Flag := true;
  Num3 := InfoArea5;
  Temp52 := 'XLATE.TXT';
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-33, 1, char(CentreCol+34), char(24), UserArea26, UserArea28, 3, 0, UserArea27,
  ' Translation editor ');
  RunWindows4;
  ProtoMsgUpdateTable;
  UserArea76 := UserArea28;
  WriteAt(2, 1, 'Filename :');
  WriteAt(2, 2, 'Comment  :');
  WriteAt(21, 1, '.XLT');
  PutCellAttr(2, 2, ModeArea37);
  WriteAt(4, 21, 'R Reset  L Load  S Save  T Incoming/outgoing  U ASCII/Value');
  PutCellAttr(4, 21, ModeArea37);
  PutCellAttr(13, 21, ModeArea37);
  PutCellAttr(21, 21, ModeArea37);
  PutCellAttr(29, 21, ModeArea37);
  PutCellAttr(50, 21, ModeArea37);
  WriteAt(17, 22, 'X Translate a file using this table');
  PutCellAttr(17, 22, ModeArea37);
  SetHelpTopic('TERMINAT.HLP', '^hAlt-W^n');                          { Select help for this screen. }
  repeat
    UserArea76 := ModeArea37;
    if Flag then begin
      WriteAt(2, 3, '('+NumberField(ProtArea5*16+ProtArea4, 3)+')');
    end else begin
      WriteAt(2, 3, '( '+chr(ProtArea5*16+ProtArea4)+' )');
    end;
    for PbFiArea := 0 to 2 do begin
      PutCellAttr(ProtArea4*4+1+1+PbFiArea, ProtArea5+4, ModeArea38);
    end;
    UpdateOpCrt5(ProtArea4*4+1+1, ProtArea5+4);
    if WinPArea8<>0 then begin
      SetMouseWindow(CentreCol-32, 2, CentreCol+33, 23);
      MouseDrvUpdateMouseDrv16;
    end;
    while not GetMouseDrv3 and not GetScreSave do begin
      if (EngArea51>0) and (EngArea51<ElapsedSecs(6)) then begin
        TermScrUpdateTermScr15(1, 1, 1);
      end;
      TaskEnvUpdateTaskEnv5;
    end;
    for PbFiArea := 0 to 2 do begin
      PutCellAttr(ProtArea4*4+1+1+PbFiArea, ProtArea5+4, UserArea28);
    end;
    if GetScreSave then begin
      LastKey := ScreSaveGetScreSave;                                 { Check the keyboard input. }
    end else if GetMouseDrv then begin
      LastKey := GetMouseDrv2;
      if LastKey=60928 then begin
        LastKey := 27;
      end else if LastKey=61184 then begin
        if (FileArea27>=#2) and ((FileArea28>=#4) and ((FileArea27<='@') and (FileArea28<=#19))) then begin
          ProtArea4 := word(ord(FileArea27)-1-1) div 4;
          ProtArea5 := ord(FileArea28)-4;
          LastKey := 13;
        end else begin
          { Check the keyboard input. }
          LastKey := ord(UpdateApmiApmo2(ord(ReadCellChar(ord(FileArea27), ord(FileArea28)))));
          if LastKey=32 then begin
            LastKey := 0;
          end;
        end;
      end;
    end;
    if WinPArea8<>0 then begin
      MouseDrvUpdateMouseDrv17;
      RunMouseDrv4;
    end;
    if LastKey<>27 then begin                                         { Check the keyboard input. }
      CallArea4Word := ProtArea4;
      UserArea12 := ProtArea5;
      ProtoMsgUpdateProtoMsg29;
      case LastKey of
        315: begin
          SetupIntlUpdateSetupIntl15;
        end;
        13, 32: begin
          if ProtArea4>=8 then begin
            PbFiArea := 2;
          end else begin
            PbFiArea := 40;
          end;
          if Flag2 then begin
            UserArea12 := WinPickGetAscii(PbFiAreaValue, 2, ord(ModeArea38), UserArea26, SetuArea17, ord(UserArea27),
  StarArea47View[ProtArea5*16+ProtArea4], 0);
          end else begin
            UserArea12 := WinPickGetAscii(PbFiAreaValue, 2, ord(ModeArea38), UserArea26, UserArea28, ord(UserArea27),
  StarArea48View[ProtArea5*16+ProtArea4], 0);
          end;
          CallArea4Word := ProtArea4;
          UserArea12 := ProtArea5;
          ProtoMsgUpdateProtoMsg29;
        end;
        67, 99: begin
          UserArea12 := GetTermEng3(13, 2, 53, ProtArea);
        end;
        76, 108: begin
          TermScrWriteClose(ProtArea6);
          TermEngReadBlock3;
          ProtoMsgUpdateTable;
        end;
        82, 114: begin
          if Flag2 then begin
            for CallArea4Word := 0 to 255 do begin
              StarArea47View[CallArea4Word] := CallArea4Ch;
            end;
          end else begin
            for CallArea4Word := 0 to 255 do begin
              StarArea48View[CallArea4Word] := CallArea4Ch;
            end;
          end;
          ProtoMsgUpdateTable;
        end;
        83, 115: begin
          if TermKeysGetTermKeys31(ProtArea6, 'Filename', 2) then begin
            UserArea76 := SetuArea17;
            WriteAt(13, 1, PadRight(ProtArea6, 8));
            { Associate the file with its DOS name. }
            assign(ImpoArea12, ExpandEnv(PhonArea16+ProtArea6)+'.XLT');
            rewrite(ImpoArea12, 1);
            if ioresult=0 then begin
              {$I+}blockwrite(ImpoArea12, ProtAreaValue, 55); {$I-}
              {$I+}blockwrite(ImpoArea12, StarArea47, 256); {$I-}
              {$I+}blockwrite(ImpoArea12, StarArea48, 256); {$I-}
              PbFiArea2 := PadRight('', 33);
              {$I+}blockwrite(ImpoArea12, PbFiArea2, 33); {$I-}
              close(ImpoArea12);
              NodeArea8 := ioresult;
              TermKeysUpdateTermKeys19('Tables has been saved', 1);
            end else begin
              TermKeysUpdateTermKeys19('Could not create default tables', 1);
            end;
          end;
        end;
        84, 116: begin
          Flag2 := not Flag2;
          ProtoMsgUpdateTable;
        end;
        85, 117: begin
          Flag := not Flag;
          ProtoMsgUpdateTable;
        end;
        88, 120: begin
          ProtoMsgWriteFile;
        end;
        328: begin
          if ProtArea5=0 then begin
            ProtArea5 := 15;
          end else begin
            dec(ProtArea5);
          end;
        end;
        336: begin
          if ProtArea5=15 then begin
            ProtArea5 := 0;
          end else begin
            inc(ProtArea5);
          end;
        end;
        327: begin
          if ProtArea5=0 then begin
            ProtArea4 := 0;
          end else begin
            ProtArea5 := 0;
          end;
        end;
        335: begin
          if ProtArea5=15 then begin
            ProtArea4 := 15;
          end else begin
            ProtArea5 := 15;
          end;
        end;
        329: begin
          dec(ProtArea5, 4);
          if ProtArea5<0 then begin
            ProtArea5 := 0;
          end;
        end;
        337: begin
          inc(ProtArea5, 4);
          if ProtArea5>15 then begin
            ProtArea5 := 15;
          end;
        end;
        271: begin
          dec(ProtArea4, 4);
          if ProtArea4<0 then begin
            ProtArea4 := 0;
          end;
        end;
        9: begin
          inc(ProtArea4, 4);
          if ProtArea4>15 then begin
            ProtArea4 := 15;
          end;
        end;
        331: begin
          dec(ProtArea4);
          if ProtArea4<0 then begin
            ProtArea4 := 15;
          end;
        end;
        333: begin
          inc(ProtArea4);
          if ProtArea4>15 then begin
            ProtArea4 := 0;
          end;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  CloseWindow;
end;


{ Associate a path with Temp57. }
procedure ReadSend;
var
  Temp53: TByteArray4096;  { argument to settextbuf }
  Temp54: TByteArray256;  { temp54 }
  Temp55: TByteArray1;  { temp55 }
  Temp56: TStr100;  { argument to readln }
  Value12: byte;
  Value13: byte;
  Value14: byte;
  Value15: byte;
  Temp57: text absolute Temp54;  { file used by ReadSend }

begin
  FileArea19 := ProtArea17;
  assign(Temp57, SetuArea95+'ALT-Z.HLP');                             { Associate the file with its DOS name. }
  {$I+}settextbuf(Temp57, Temp53, 4096); {$I-}
  reset(Temp57);
  if ioresult=0 then begin
    Value13 := 1;
    Value14 := 0;
    Value15 := 4;
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), ProtArea17, ProtArea16, 0, 0, char(0), '');
    RunWindows4;
    while not eof(Temp57) do begin
      readln(Temp57, Temp56);                                         { Read through the end of the line. }
      if UpdateApmiApmo4(WordAt(Temp56, 1))='HELPSTART' then begin
        Value12 := 0;
        while not eof(Temp57) and ((Value12<25) and (UpdateApmiApmo4(WordAt(Temp56, 1))<>'HELPEND')) do begin
          inc(Value12);
          readln(Temp57, Temp56);
          if UpdateApmiApmo4(WordAt(Temp56, 1))<>'HELPEND' then begin
            WriteAt(1, Value12, copy(Temp56, 1, 80));
          end;
        end;
      end else if UpdateApmiApmo4(WordAt(Temp56, 1))='HIGHLIGHT' then begin
        ColourRect(LeadingNumber(WordAt(Temp56, 2)), LeadingNumber(WordAt(Temp56, 3)), LeadingNumber(WordAt(Temp56, 4)),
    LeadingNumber(WordAt(Temp56, 5)), ord(ProtArea17));
      end;
    end;
    close(Temp57);                                                    { Release the file handle. }
  end else begin
    Value13 := 0;
    Value14 := 1;
    Value15 := 3;
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), ProtArea17, ProtArea16, 3, 0, char(0), '');
    RunWindows4;
    UserArea76 := ProtArea16;
    WriteAt(1, 1, 'Alt-A SmartNote           Alt-=  Edit/load keybd   Alt-1  Sound        on/off');
    WriteAt(1, 2, 'Alt-B Scrollback buffer   Ct-End Send BREAK        Alt-2  ANSI music   on/off');
    WriteAt(1, 3, 'Alt-C Clear screen        ScrLck Doorway mode      Alt-3  Statusline   on/off');
    WriteAt(1, 4, 'Alt-D Dialing directory   Pg-Dn  Download          Alt-4  Usage log    on/off');
    WriteAt(1, 5, 'Alt-E Local echo          Pg-Up  Upload            Alt-5  Add linefeed on/off');
    WriteAt(1, 6, 'Alt-F File manager                                 Alt-6  IEMSI        on/off');
    WriteAt(1, 7, 'Alt-G Run script          Alt-O  Configuration     Alt-7  Change Ctrl  on/off');
    WriteAt(1, 8, 'Alt-H Hang-up phone       Alt-P  Comm Parameters   Alt-8  Change Alt   on/off');
    WriteAt(1, 9, 'Alt-I Screen Image                                 Alt-9  Change Sh+Ct on/off');
    WriteAt(1, 10, 'Alt-J Jump to DOS shell   Alt-X  Terminate         Alt-0  Auto capture on/off');
    WriteAt(1, 11, 'Alt-K String grabber');
    WriteAt(1, 12, 'Alt-L Capture on/off                               Alt-F1 Statusline left');
    WriteAt(1, 13, 'Alt-M Init/Screen/Host                             Alt-F2 Statusline right');
    WriteAt(1, 14, 'Alt-N Send username           Ctrl-Shift-F1        Alt-F3 Pause');
    WriteAt(1, 15, 'Alt-Q Quit autologin          Online manual        Alt-F4 IEMSI server');
    WriteAt(1, 16, 'Alt-R Download path                                Alt-F5 File tagger');
    WriteAt(1, 17, 'Alt-S Send password                                Alt-F6 Tag menu');
    WriteAt(1, 18, 'Alt-T Terminal emulation   Press F1 in any menu    Alt-F7 Point system');
    WriteAt(1, 19, 'Alt-U System information    to get online help     Alt-F8 Hostmode');
    WriteAt(1, 20, 'Alt-V VISIBLE FAST (tm)                            Alt-F9 History strings');
    WriteAt(1, 21, 'Alt-W Translate editor                             AltF10 CD audio player');
    WriteAt(1, 22, 'Alt-Y Chat Mode                                    AltF11 Mail editor');
    WriteAt(1, 23, 'Alt-Z Help menu           Sh-Esc Runtime info      AltF12 Fax manager');
    UserArea76 := ProtArea17;
    WriteAt(25, 0, ModeArea2);
    WriteAt(25, 24, ModeArea3);
    WriteAt(50, 0, ModeArea2);
    WriteAt(50, 24, ModeArea3);
    ProcessWindows(25, 1, 25, 23, ord(DialArea4));
    ProcessWindows(50, 1, 50, 23, ord(DialArea4));
    ColourRect(1, 1, 5, 23, ord(FileArea19));
    ColourRect(27, 1, 32, 10, ord(FileArea19));
    ColourRect(52, 1, 57, 23, ord(FileArea19));
    ColourRect(27, 23, 32, 23, ord(FileArea19));
    ColourRect(34, 18, 35, 18, ord(FileArea19));
    ColourRect(31, 14, 43, 14, ord(FileArea19));
    DrawWindows(29, 13, 45, 16, ProtArea16, 1, 0);
  end;
  ColourRect(Value13+71+Value14+shortint(not EngArea52)*Value15, Value13+1, Value13+73+shortint(not EngArea52)*4, Value13+
  1, ord(
    FileArea19));
  ColourRect(Value13+71+Value14+shortint(not DialArea)*Value15, Value13+1+1, Value13+73+shortint(not DialArea)*4, Value13+
  1+1, ord(
    FileArea19));
  ColourRect(Value13+71+Value14+shortint(not SessArea13)*Value15, Value13+3, Value13+73+shortint(not SessArea13)*4,
  Value13+3, ord(
    FileArea19));
  ColourRect(Value13+71+Value14+shortint(not EngArea32)*Value15, Value13+4, Value13+73+shortint(not EngArea32)*4, Value13+
  4, ord(
    FileArea19));
  ColourRect(Value13+71+Value14+shortint(not EngArea34)*Value15, Value13+5, Value13+73+shortint(not EngArea34)*4, Value13+
  5, ord(
    FileArea19));
  ColourRect(Value13+71+Value14+shortint(not SessArea18)*Value15, Value13+6, Value13+73+shortint(not SessArea18)*4,
  Value13+6, ord(
    FileArea19));
  ColourRect(Value13+71+Value14+shortint(not SetuArea74)*Value15, Value13+7, Value13+73+shortint(not SetuArea74)*4,
  Value13+7, ord(
    FileArea19));
  ColourRect(Value13+71+Value14+shortint(not SetuArea75)*Value15, Value13+8, Value13+73+shortint(not SetuArea75)*4,
  Value13+8, ord(
    FileArea19));
  ColourRect(Value13+71+Value14+shortint(not SetuArea76)*Value15, Value13+9, Value13+73+shortint(not SetuArea76)*4,
  Value13+9, ord(
    FileArea19));
  ColourRect(Value13+71+Value14+shortint(not SessArea11)*Value15, Value13+10, Value13+73+shortint(not SessArea11)*4,
  Value13+10, ord(
    FileArea19));
  while not GetScreSave do begin
    TaskEnvUpdateTaskEnv5;
  end;
  SessArea5 := ScreSaveGetScreSave;
  if SessArea5<256 then begin
    SessArea5 := 0;
  end;
  LastKey := 0;                                                       { Check the keyboard input. }
  CloseWindow;
end;


{ Write "Fax command line switches:" and other text. }
procedure ProtoMsgWriteSend(Arg2: string);

begin
  UpdateOpCrt10;
  if pos('/FAX', Arg2)<>0 then begin
    {$I+}writeln(StdOutput, 'Fax command line switches:'#10); {$I-}
    {$I+}writeln(StdOutput, '/Fax Start in fax menu'); {$I-}
    {$I+}writeln(StdOutput, '/Fax /Send filename(TXT,PCX,TIFF,APF) number-to-dial to-user(blanks=underscores)'); {$I-}
    {$I+}writeln(StdOutput, '/Fax /Send C:\AUTOEXEC.BAT 4264xxxx'); {$I-}
    {$I+}writeln(StdOutput, '/Fax /Send C:\AUTOEXEC.BAT 4264xxxx Bo_Bendtsen'#10); {$I-}
    {$I+}writeln(StdOutput, '/Fax /Receive (Go into faxreceive mode)'#10); {$I-}
    {$I+}writeln(StdOutput, '/Fax /Multi filename file-with-numbers /Reset (to reset file)'); {$I-}
    {$I+}writeln(StdOutput, '/Fax /Multi MULTIFAX.TXT MULTI.LST /Reset'); {$I-}
    {$I+}writeln(StdOutput, '/Fax /Multi INFO1094.TXT MULTI.LST'#10); {$I-}
    {$I+}writeln(StdOutput, '/Convert filename [From APF to PCX only: /Half /DCX]'); {$I-}
    {$I+}writeln(StdOutput, '/Convert C:\AUTOEXEC.BAT  (TXT,PCX,TIFF,BMP. Will create C:\AUTOEXEC.APF)'); {$I-}
    {$I+}writeln(StdOutput, '/Convert C:\WINDOWS\SETUP.BMP  (Will create SETUP.APF)'#10); {$I-}
    {$I+}writeln(StdOutput, '/Convert C:\AUTOEXEC.APF  (Will create C:\AUTOEXEC.PCX)'#10); {$I-}
    {$I+}writeln(StdOutput, '/Convert C:\AUTOEXEC.APF /DCX /HALF (Will create C:\AUTOEXEC.DCX)'#10); {$I-}
    {$I+}writeln(StdOutput, '/Print filename (Will convert/print file if not APF)'#10); {$I-}
  end else if pos('/SCRIPT', Arg2)<>0 then begin
    {$I+}writeln(StdOutput, 'Script command line switches:'#10); {$I-}
    {$I+}writeln(StdOutput, '/Script:Demo.tsl   Start script called "DEMO.TSL"'#10); {$I-}
  end else if pos('/HOST', Arg2)<>0 then begin
    {$I+}writeln(StdOutput, 'Host command line switches:'#10); {$I-}
    {$I+}writeln(StdOutput, '/Host    Start hostmode'); {$I-}
    {$I+}writeln(StdOutput, '/Login   Log in at once and exit afterwards'); {$I-}
    {$I+}writeln(StdOutput, '/Time:n  Maximum minutes to be online'); {$I-}
    {$I+}writeln(StdOutput, '/Speed:n Set connect speed'); {$I-}
    {$I+}writeln(StdOutput, '/User    Access usereditor'#10); {$I-}
    {$I+}writeln(StdOutput, 'Human caller at mailer. Start host mode and exit back to mailer from batchfile.'#10); {$I-}
    {$I+}writeln(StdOutput, 'Example start for SpawnBBS.Bat'#10); {$I-}
    {$I+}writeln(StdOutput, 'TERMINAT /Host /Login /Device:2 /Port:2 /Baud:%3 /Speed:%4 /Time:%5'#10); {$I-}
  end else if pos('/EXAMPLES', Arg2)<>0 then begin
    {$I+}writeln(StdOutput, 'Example command lines:'#10); {$I-}
    {$I+}writeln(StdOutput, 'Use other configuration, overlay on disk, increase overlay buffer, mono-mode.'); {$I-}
    {$I+}writeln(StdOutput, 'TERMINAT /C:TERM1.CFG /Disk /Buf:64 /Mode:0'#10); {$I-}
    {$I+}writeln(StdOutput, 'Call mailboss, send and recieve mail/files automatic.'); {$I-}
    {$I+}writeln(StdOutput, 'TERMINAT /Boss'#10); {$I-}
    {$I+}writeln(StdOutput, 'Edit a configuration without initialising any devices.'); {$I-}
    {$I+}writeln(StdOutput, 'TERMINAT /Config /C:TEST.CFG'#10); {$I-}
    {$I+}writeln(StdOutput, 'Send a command to modem after initstring has been sent.'); {$I-}
    {$I+}writeln(StdOutput, 'TERMINAT /Init:"AT&V^M"'#10); {$I-}
    {$I+}writeln(StdOutput, 'Dial a certain entry in the phonebook at startup using COM2.'); {$I-}
    {$I+}writeln(StdOutput, 'TERMINAT /Dial:5 /Port:2'#10); {$I-}
    {$I+}writeln(StdOutput, 'Using two Terminate''s on two different computers in the same directory'); {$I-}
    {$I+}writeln(StdOutput, 'AUTOEXEC.BAT: Computer 1 : SET NET=1 & Computer 2 : SET NET=2'); {$I-}
    {$I+}writeln(StdOutput, 'Both computers can now be started with: TERMINAT /C:TERM%NET%.CFG'); {$I-}
    {$I+}writeln(StdOutput, 'and will use TERM1.CFG and TERM2.CFG as configuration file.'); {$I-}
  end else begin
    {$I+}writeln(StdOutput, '/F /Point /V     Startup directly in filemanager / pointsystem / VISIBLE FAST'); {$I-}
    {$I+}writeln(StdOutput, '/Fix             Search/Update BIOS data area comports'); {$I-}
    {$I+}writeln(StdOutput, '/Config /Capture Only configure then exit / Open capture file at startup'); {$I-}
    {$I+}writeln(StdOutput, '/C:filename.ext  Use alternate configuration file (Network:/C:TERMINA%NET%.CFG)'); {$I-}
    {$I+}writeln(StdOutput, '/NoCard /YesCard Do not test or use any soundcards / Force test on old XT''s'); {$I-}
    {$I+}writeln(StdOutput, '/Skip /Compile   Skip systeminfo tests,PS/2 test / Force compile nodelist'); {$I-}
    {$I+}writeln(StdOutput, '/Disk  /Buf:nnn  Do not load overlays / Increase overlay buffer with 16-128 kb'); {$I-}
    {$I+}writeln(StdOutput, '/NoXMS           Do not use XMS for overlays, try EMS first'); {$I-}
    {$I+}writeln(StdOutput, '/Dial:nnn        After startup dial this number from phonebook'); {$I-}
    {$I+}writeln(StdOutput, '/Boss[:n]        Call Boss x and send/receive mail/files, /BOSS = Autodial'); {$I-}
    {$I+}writeln(StdOutput, '/Call:node/name  Poll or search nodelist, /CallAll to send all mail'); {$I-}
    {$I+}writeln(StdOutput, '/ScrLen:nn       Force screen length used with custom video'); {$I-}
    {$I+}writeln(StdOutput, '/ScrCol:nnn      Force screen columns used with custom video'); {$I-}
    {$I+}writeln(StdOutput, '/Device:nn       Force device 1-10 to be used at startup'); {$I-}
    {$I+}writeln(StdOutput, '/Port:n          Force COM-port 1-8 to be used at startup'); {$I-}
    {$I+}writeln(StdOutput, '/Task:n          Force multitask 1=OS/2,2=WIN,3=DV,4=TV,5=TP,6=DD,7=Vir,8=WinNT'); {$I-}
    {$I+}writeln(StdOutput, '/Mode:n          Force videomode 0=Mono,1=CGA,2=EGA,3=MCGA,4=VGA'); {$I-}
    {$I+}writeln(StdOutput, '/Baud:nnnnnn     Force baudrate at startup'); {$I-}
    {$I+}writeln(StdOutput, '/Init:string     Send this string to modem after initstring'); {$I-}
    {$I+}writeln(StdOutput, '/NoImport        If you do not want to autoimport from other configurations'); {$I-}
    {$I+}writeln(StdOutput, '/Fax ? /Script ? Help and examples on fax / script command lines'); {$I-}
    {$I+}writeln(StdOutput, '/Host ?          Host command lines'); {$I-}
    {$I+}writeln(StdOutput, '/Examples ?      Show example command lines'); {$I-}
    ColourRect(1, 1, 17, 23, ord(UserArea76) xor 8);
  end;
  halt;
end;


{ Fill the buffer at Temp58. }
procedure ProtoMsgOpenTime;
var
  Temp: TByteArray2;  { temp }
  Value2: byte;
  Temp2: TByteArray5;  { temp2 }
  Total5: longint;  { argument to StrUtilCopyData2 }
  Temp58: TByteArray2;  { argument to fillchar }
  Temp59: TByteArray2;  { temp59 }
  Num6: word;
  Temp60: TByteArray8;  { temp60 }
  Num7: word;
  Total6: longint;  { argument to pointer }
  Num8: word;
  Temp61: word;  { argument to StrUtilCopyData2 }
  Num9: word;
  Total7: longint;  { PtrLong result }
  Temp62: TByteArray8;  { argument to DosUtil4UpdateDosUtil44 }
  Temp63: TByteArray8;  { argument to SetDateCalc4 }
  Num10: word;
  Num11: word;
  Num12: word;
  Temp64: TByteArray2;  { argument to GetDate }
  Temp65: TByteArray2;  { argument to GetDate }
  Temp66: TByteArray2;  { argument to GetDate }
  Num13: word;
  Num14: word;
  Num15: word;
  Num16: word;
  Num3: word;
  Num17: word;
  Num18: word;
  Temp67: TFields17 absolute Total6;
  Num19: word absolute Total6;
  Value16: byte absolute Temp2;
  Temp68: TFields4 absolute Temp2;

begin
  { Save the screen for the dialogue. }
  OpenWindow(1, 2, char(80), char(11), UserArea26, UserArea28, 3, 0, UserArea27, ' ISDN Fossil Menu (cFos) ');
  RunWindows4;
  UserArea76 := UserArea26;
  ProcessWindows(26, 1, 26, 8, ord(DialArea4));
  WriteAt(26, 0, ModeArea2);
  WriteAt(26, 9, ModeArea3);
  UserArea76 := UserArea28;
  WriteAt(2, 1, 'B-channels in use '#24#25);
  WriteAt(2, 2, 'B2 Control flow');
  WriteAt(2, 3, 'B2 Error correction');
  WriteAt(2, 4, 'Caller number/ID');
  WriteAt(2, 5, 'Total charges');
  WriteAt(2, 6, 'Our time / ISDN time');
  WriteAt(2, 7, 'Statusline control');
  WriteAt(2, 8, 'Reset driver');
  WriteColourAt(28, 7, SetuArea17, YesNo(boolean(ProtArea44)));       { Display the text with its screen attribute. }
  UpdateDeviDial(1);
  if DgroArea302<>0 then begin
    ColourRect(20, 1, 21, 1, ord(ModeArea37));
    PutCellAttr(6, 6, ModeArea37);
    PutCellAttr(2, 7, ModeArea37);
    PutCellAttr(2, 8, ModeArea37);
    fillchar(Temp58, 13, 0);
    repeat
      ScanMenuFmt(25);
      if ProtArea3>=2 then begin
        Num8 := 36866;
        Num7 := ord(ModeArea5)-1;
        Temp67.f := 13;
        Num6 := sseg;
        Num19 := ofs(Temp58);
        Intr(20, Num8);                                               { Call the Serial BIOS. }
        if (Num8=0) and (Temp67.f=13) then begin
          WriteColourAt(28, 1, SetuArea17, LongStr(word(Value16)));
          WriteAt(28, 2, YesNo(Temp68.f and 1=1));
          WriteAt(28, 3, YesNo(Temp68.f and 2=2));
          StrUtilCopyData2(Total5, Num9, Temp61);
          Num18 := 0;
          fillchar(PbFiArea2, 256, 0);
          while Num18<20 do begin
            PbFiArea2 := PbFiArea2+chr(mem[Temp61: Num9+Num18]);
            inc(Num18);
          end;
          delete(PbFiArea2, pos(#0, PbFiArea2), 255);                 { Remove characters from the string. }
          WriteAt(28, 4, PadRight(PbFiArea2, 20));
        end;
      end;
      if ProtArea3>=3 then begin
        Num8 := 36867;
        Num7 := ord(ModeArea5)-1;
        Num19 := 65535;
        Intr(20, Num8);
        if Num8=0 then begin
          if Num19=0 then begin
            Num8 := 36867;
            Num7 := ord(ModeArea5)-1;
            Num19 := 0;
            Intr(20, Num8);                                           { Call the Serial BIOS. }
          end;
          if Num8=0 then begin
            WriteColourAt(28, 5, SetuArea17, NumberField(Num19, 5)+'  '+NumberField(Temp67.f, 5));
          end;
        end;
      end;
      ScanMenuFmt(25);
      if ProtArea3>=5 then begin
        Num8 := 36869;
        Num19 := 0;
        Intr(20, Num8);                                               { Call the Serial BIOS. }
        if Num8=0 then begin
          Total7 := PtrLong(pointer(Total6));
          GetDate(Temp66, Temp65, Temp64, Num18);
          GetTime(Num12, Num11, Num10, Num18);
          DosUtil4UpdateDosUtil44(Temp66, Temp62);
          WriteAt(28, 6, ZeroPad(Num12, 2)+ProtArea20+ZeroPad(Num11, 2)+ProtArea20+ZeroPad(Num10, 2));
          SetDateCalc4(Temp62, Temp63, 0, Total7);
          ClearDosUtil4(Temp63, Num17);
          WriteAt(41, 6, ZeroPad(Num15, 2)+ProtArea20+ZeroPad(Num14, 2)+ProtArea20+ZeroPad(Num13, 2));
          WriteAt(55, 6, LongStr(Total7)+' seconds   ');
        end;
      end;
      if GetScreSave then begin
        LastKey := GetWinPick10(ScreSaveGetScreSave);                 { Check the keyboard input. }
        if LastKey=315 then begin
          SetupIntlUpdateSetupIntl15;
        end else if (LastKey=84) and (ProtArea3>=5) then begin
          SetTime(Num15, Num14, Num13, 0);
          SetDate(Num17, Num3, Num16);
          TermKeysUpdateTermKeys19('Date and time was syncronised with ISDN time', 1);
        end else if LastKey=82 then begin
          Num8 := 36865;
          Intr(20, Num8);
          if Num8=0 then begin
            TermKeysUpdateTermKeys19('Driver was reset', 1);
          end else begin
            TermKeysUpdateTermKeys19('Unable to reset driver', 1);
          end;
        end else if LastKey=83 then begin
          ToggleYesNo(28, 7, ProtArea44);
        end else if (LastKey=328) or (LastKey=336) then begin
          if ProtArea3<4 then begin
            TermKeysUpdateTermKeys19('Function not supported by fossil', 1);
          end else if (LastKey=336) and (Value16=1) then begin
            TermKeysUpdateTermKeys19('No B-channels to remove', 1);
          end else begin
            Num8 := 36868;
            Num7 := ord(ModeArea5)-1;
            if LastKey=328 then begin                                 { Check the keyboard input. }
              Num19 := 1;
            end else begin
              Num19 := 2;
            end;
            Intr(20, Num8);
            if Num8=2 then begin
              TermKeysUpdateTermKeys19('Connection/disconnection already in progress', 1);
            end else if Num8<>0 then begin
              TermKeysUpdateTermKeys19('Not available right now', 1);
            end;
          end;
        end;
      end;
    until LastKey=27;                                                 { Check the keyboard input. }
  end else begin
    TermKeysUpdateTermKeys19('No ISDN fossil driver detected', 1);
    LastKey := ScreSaveGetScreSave;
    if LastKey=315 then begin
      SetupIntlUpdateSetupIntl15;
    end;
  end;
  UpdateDeviDial(0);
  CloseWindow;
  LastKey := 0;                                                       { Check the keyboard input. }
end;

end.
