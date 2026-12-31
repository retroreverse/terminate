{ Table operations. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit KeyTables;
interface
uses Imports;
procedure UpdateKeyTables;
procedure UpdateKeyTables2(Arg3: word);
procedure UpdateKeyTables3;
function GetKeyTables(Arg5: byte; Arg3: byte): string;
function GetKeyTables2: byte;
procedure UpdateKeyTables4(Arg3: byte);
implementation

{ Read a block from ImpoArea12. }
procedure UpdateKeyTables;
var
  Temp: TByteArray258;  { temp }
  Addr: pointer;  { addr }
  Total: longint;  { total }
  Total2: longint;  { total2 }
  Num: word;
  Temp2: real;  { temp2 }
  Temp3: real;  { temp3 }
  Temp4: real;  { temp4 }
  Temp5: real;  { temp5 }
  Total3: longint;  { total3 }
  Value: byte;
  Temp6: TByteArray1;  { temp6 }
  Temp7: real;  { temp7 }
  Total4: longint;  { total4 }
  Temp8: TFields24 absolute Temp;
  Temp9: TFields42 absolute Temp;
  Total5: longint absolute Temp3;
  Temp10: TFields18 absolute Temp3;
  Total6: longint absolute Temp2;
  Temp11: TFields18 absolute Temp2;
  Temp12: TFields21 absolute Temp;
  Temp13: TFields22 absolute Temp4;
  Num2: word absolute Temp4;
  Temp14: TFields22 absolute Temp3;
  Num3: word absolute Temp3;
  Temp15: TFields22 absolute Temp5;
  Num4: word absolute Temp5;
  Total7: longint absolute Temp7;
  Temp16: TFields18 absolute Temp7;
  Temp17: TFields25 absolute Temp;
  Temp18: TFields37 absolute Temp;
  Temp19: TFields39 absolute Temp;

  { Read a block from ImpoArea12. }
  procedure UpdateKeyTables5;
  var
    Flag: boolean;  { PFields30 result }

  begin
    Flag := false;
    ReleaseMessage := StarArea18+GetStrUtil14('öz=', 31169, -1161941639);
    KeyTArea4 := 1;
    FindFirst(ReleaseMessage, 32, PbSeArea408);                       { Start the directory search. }
    if DosStatus=0 then begin
      KeysArea := NodeArea16;
    end;
    assign(Temp8, ReleaseMessage);
    SetFAttr(Temp, 32);
    NodeArea8 := ioresult;
    reset(Temp8, 354);
    NodeArea8 := ioresult;
    if NodeArea8=0 then begin
      getmem(Addr, 354);                                              { Allocate the work area. }
      Total := -1;
      Total3 := 0;
      for UserArea12 := 1 to 11 do begin
        fillchar(PByte(Addr)^, 354, 0);
        read(Temp9, PByteArray2(Addr)^);
        PbFiArea := ioresult;
        for CallArea4 := ofs(PByte(Addr)^) to ofs(PFields(Addr)^.f) do begin
          Total := UpdateCrc32(mem[seg(PByte(Addr)^): CallArea4], Total);
        end;
        if UserArea12=1 then begin
          if (mem[seg(PByte(Addr)^): ofs(PFields2(Addr)^.f)]=70) and ((mem[seg(PByte(Addr)^): ofs(PFields3(Addr)^.f)]=47)
  and (
    mem[seg(PByte(Addr)^): ofs(PFields4(Addr)^.f)]=46)) then begin
            TermKeysSetClose4;
          end;
        end else if UserArea12=2 then begin
          FileArea19 := char(mem[seg(PByte(Addr)^): ofs(PByte(Addr)^)]);
          if (mem[seg(PByte(Addr)^): ofs(PFields5(Addr)^.f)]=ord(FileArea19)) and ((mem[seg(PByte(Addr)^): ofs(PFields6(
  Addr)^.f)]=ord(
    FileArea19)) and ((mem[seg(PByte(Addr)^): ofs(PFields7(Addr)^.f)]=ord(FileArea19)) and (mem[seg(PByte(Addr)^): ofs(
  PFields8(
    Addr)^.f)]=ord(FileArea19)))) then begin
            inc(Total, 809);
          end;
        end else if UserArea12=5 then begin
          Temp2 := PFields9(Addr)^.f;
          if Temp2<0.0 then begin
            Temp2 := Temp2*-1.0;
          end;
          Temp4 := Temp2;
        end else if UserArea12=11 then begin
          FileArea19 := char(mem[seg(PByte(Addr)^): ofs(PFields10(Addr)^.f)]);
          if (mem[seg(PByte(Addr)^): ofs(PFields11(Addr)^.f)]=ord(FileArea19)) and ((mem[seg(PByte(Addr)^): ofs(PFields12(
  Addr)^.f)]=ord(
    FileArea19)) and ((mem[seg(PByte(Addr)^): ofs(PFields13(Addr)^.f)]=ord(FileArea19)) and (mem[seg(PByte(Addr)^): ofs(
  PFields14(
    Addr)^.f)]=ord(FileArea19)))) then begin
            inc(Total, 402);
          end;
          if (mem[seg(PByte(Addr)^): ofs(PFields15(Addr)^.f)]=220) and ((mem[seg(PByte(Addr)^): ofs(PFields16(Addr)^.f)]=
  100) and ((
    mem[seg(PByte(Addr)^): ofs(PFields17(Addr)^.f)]=217) and (mem[seg(PByte(Addr)^): ofs(PFields(Addr)^.f)]=233))) then
  begin
            TermKeysSetClose4;
          end;
          Total5 := 987842704;
          Temp10.f := 24776;
        end;
      end;
      if (Total<>PFields9(Addr)^.f) or (PbFiArea<>0) then begin
        exit;
      end;
      DgroArea286 := Total;
      {$I+}close(Temp8); {$I-}
      {$I+}reset(Temp8, 354); {$I-}
      for CallArea4 := 1 to 4 do begin
        {$I+}read(Temp9, PByteArray2(Addr)^); {$I-}
      end;
      {$I+}close(Temp8); {$I-}
      for CallArea4 := ofs(PFields19(Addr)^.f) to ofs(PFields20(Addr)^.f) do begin
        mem[seg(PByte(Addr)^): CallArea4] := mem[seg(PByte(Addr)^): CallArea4] xor 255;
      end;
      StrUArea2 := 7;
      for CallArea4 := ofs(PFields19(Addr)^.f) to ofs(PFields20(Addr)^.f) do begin
        mem[seg(PByte(Addr)^): CallArea4] := mem[seg(PByte(Addr)^): CallArea4] xor RunStrUtil(256);
      end;
      StrUArea2 := 12892;
      for CallArea4 := ofs(PFields19(Addr)^.f) to ofs(PFields20(Addr)^.f) do begin
        mem[seg(PByte(Addr)^): CallArea4] := mem[seg(PByte(Addr)^): CallArea4] xor RunStrUtil(256);
      end;
      StrUArea2 := 871237892;
      for CallArea4 := ofs(PFields19(Addr)^.f) to ofs(PFields20(Addr)^.f) do begin
        mem[seg(PByte(Addr)^): CallArea4] := mem[seg(PByte(Addr)^): CallArea4] xor RunStrUtil(256);
      end;
      Total := -1;
      for CallArea4 := ofs(PFields19(Addr)^.f) to ofs(PFields(Addr)^.f) do begin
        Total := UpdateCrc32(mem[seg(PByte(Addr)^): CallArea4], Total);
      end;
      if PFields9(Addr)^.f<>Total then begin
        exit;
      end else begin
        Temp2 := Total;
        if Temp2<0.0 then begin
          Temp2 := Temp2*-1.0;
        end;
        Temp5 := Temp2;
      end;
      Num := 12417;
      Total6 := -343597170;
      Temp11.f := 6524;
      Temp2 := Temp2*10.232099999993807;
      if (Temp5+10.0=Temp4) or (Temp5-10.0=Temp4) then begin
        Total6 := -1030792053;
        Temp11.f := 6701;
        Temp2 := Temp2*14.124100000000908;
      end else begin
        Temp3 := Temp3*9823.230000004172;
      end;
      TermKeysSetReset(Temp12.f, Temp13.f, Num2, Temp14.f, Num3, Temp15.f, Num4);
      if FileArea19<>#0 then begin
        exit;
      end;
      Total7 := 1316340631;
      Temp16.f := 5110;
      Value := 0;
      if PFields23(Addr)^.f=GetStrUtil13('˝æzoΩÕ|qÒ*J€N', ptr(0, 10001)) then begin
        Value := 1;
      end;
      if PFields23(Addr)^.f=GetStrUtil13('Êj·D'#2'@Ö‹'#14'á]»ÃÍbœ\/', ptr(0, 7777)) then begin
        Value := 1;
      end;
      if PFields23(Addr)^.f=GetStrUtil14('’'#27'K\Ä}¶Ÿ.¥', 57975, -1161950315) then begin
        Value := 1;
      end;
      if PFields23(Addr)^.f=GetStrUtil14('~Ù'#6, 80993, -1161941218) then begin
        Value := 1;
      end;
      if PFields23(Addr)^.f=GetStrUtil14('ŸôNWéï°¯üH#'#25'ë'#25'ë', 30229, -1161950732) then begin
        Value := 1;
      end;
      if PFields23(Addr)^.f=GetStrUtil14('ßAæ∑QÏ'#21#28, 21372, -1161938061) then begin
        Value := 1;
      end;
      if PFields23(Addr)^.f=GetStrUtil14('•]ß'#6'}'#14'%Êv÷'#20'ã'#6'Û'#0'¿¥', 14127, -1161948239) then begin
        Value := 1;
      end;
      if PFields23(Addr)^.f=GetStrUtil14('MLZ'#31'üF∆z]ßçC'#5'ó', 30574, -1161951443) then begin
        Value := 1;
      end;
      if PFields23(Addr)^.f=GetStrUtil14('ﬂo'#30' o≥ôÇ-'#24'V'#29'”ï', 38467, -1161952997) then begin
        Value := 1;
      end;
      if PFields23(Addr)^.f=GetStrUtil14('≤I<ûª-ã1'#7'0ÚyÚt÷1'#16, 97097, -1161951880) then begin
        Value := 1;
      end;
      if PFields23(Addr)^.f=GetStrUtil14('1!Û°+EjÒ', 98916, -1161938252) then begin
        Value := 1;
      end;
      if PFields23(Addr)^.f=GetStrUtil14('« /L=õÿø—ˇÓ&®*', 42193, -1161950065) then begin
        Value := 1;
      end;
      if PFields23(Addr)^.f=GetStrUtil14('Z⁄'#20'.2V §S'#0'àº∏Aﬂ≠', 55526, -1161947136) then begin
        Value := 1;
      end;
      if PFields23(Addr)^.f=GetStrUtil14('-L§ÔY\◊|ÌZåyi'#21'Wjú∏'#16, 74839, -1161945335) then begin
        Value := 1;
      end;
      if PFields23(Addr)^.f=GetStrUtil14('&ƒŒ+ñr.'#12'‡∑&•e“¸S'#24'Úg~.s‡Ã>yó“'#29'K'#0'Ëø', 38132, -1161934598) then
  begin
        Value := 1;
      end;
      if PFields23(Addr)^.f=GetStrUtil14('Qæ^'#22'/áˇ{|ß´Q'#2'Ÿ9∞', 73836, -1161946808) then begin
        Value := 1;
      end;
      if PFields23(Addr)^.f=GetStrUtil14(#6'ˆÁìŸ¬k{O»N', 40202, -1161950581) then begin
        Value := 1;
      end;
      if PFields23(Addr)^.f=GetStrUtil14('Ø'#13'Î∏â'#30#8'£ˇΩ', 98631, -1161939617) then begin
        Value := 1;
      end;
      if Value<>0 then begin
        {$I+}close(Temp17.f); {$I-}
        freemem(Addr, 354);                                           { Return the work area to the heap. }
        UpdateOpCrt12(2827);
        exit;
      end;
      Total4 := 1717622043;
      if (Total4 xor 1717593696=PFields26(Addr)^.f) and (PFields27(Addr)^.f=(-515035622)) then begin
        Total7 := -1900522862;
        Temp16.f := 25898;
      end;
      if (PFields28(Addr)^.f=GetStrUtil14(#1'˛Õ'#10'ï†∫2Î'#16'“V@Ék/;ò=Ó', 28748, -1161948132)) or (PFields23(Addr)^.f=
  GetStrUtil14(
    'ök^Z!Ê‘.÷¶£ˆ¶€'#1'∫S]…'#3'π'#8'$ò', 82279, -1161928078)) then begin
        UpdateOpCrt10;
        {$I+}writeln(StdOutput, GetStrUtil14(
    '∑L\/'#19'E'#30'∂ŒS'''#30'Ô‘5èã'#27'àN'#8'À∫wY∑;R„D„=®r€ÃÒ:'#10'‰6s'#3'wÇoﬁ'#28#28'‡{Â', 90694, -1161916782)); {$I-}
        RunWindows3;
        halt;
        exit;
      end;
      if PFields27(Addr)^.f=(-90696963) then begin
        if PFields29(Addr)^.f and 1=1 then begin
          {$I+}writeln(StdOutput, GetStrUtil14(
    #0'üıçî¬àı{Ã(hPî'#22'ßŸˆ:=˘>°´ü'#22'q'#10'¿∫XëÒÎlÀéTº'#5'o'#21'xP}$˚ƒÁË'#9'CB)‡pr', 1002, -1161913241)); {$I-}
          RunWindows3;
          halt;
        end;
        Flag := PFields30(Addr)^.f=1178084241;
        if Num-11410=PFields26(Addr)^.f then begin
          KeyTArea2 := 1997159825;
          KeyTArea3 := 18429;
        end;
      end;
      IemsArea := PFields26(Addr)^.f;
      if (PFields26(Addr)^.f=(-26222702)) or ((PFields26(Addr)^.f=(-952062311)) or ((PFields26(Addr)^.f=45947) or (
  PFields26(Addr)^.f=(
    -952062362)))) then begin
        PositionWindows2;
        {$I+}writeln(StdOutput, GetStrUtil14(
    'q1Nwã ‚jøu'#16'ãéı"''˘0üá≥ê“êñ'#13'˙;~◊ß1óã'#20'ö‘°P„ÄWΩ'#9'nàKô(µn|¥8ÑÄ'#12'w'#30, 78046, -1161912714)+#10); {$I-}
        {$I+}writeln(StdOutput, GetStrUtil14('!¢ñwá'#25'è#m≈Ä~“ÙÕ“üv¶`@~Ï'#4'3•ö=¡◊$o''ïvP∂?Ù¿%ﬁÙ‚<ç¶⁄ß≈', 27430,
    -1161907557)); {$I-}
        {$I+}writeln(StdOutput, GetStrUtil14(#15#31'(Y'#9'I∂&ˆá'#3'Ú—'#14'Îájz‹fFJP7ò Z1Ò'#9'»0ÒSã1‡'#16'm'#5'AÒ˘a',
  60189,
    -1161931708)+#10); {$I-}
        RunWindows3;
        halt;
      end;
      if Temp7<434345.9899997711 then begin
        KeyTArea2 := -717259375;
        KeyTArea3 := 9110;
      end;
      if PFields23(Addr)^.f=GetStrUtil14('ú—uù“áµÒí*]'#16'÷©'#22'"'#127' F'#0'“≥¥-£öﬁx&N', 17160, -1161923548) then begin
        PositionWindows2;
        {$I+}writeln(StdOutput, GetStrUtil14(
    #17'π'#29'≠/†'#17'-[+;'#15#24'T(ÖŸπYÚzq.AÖiEÉ‡“yÑQ¨Rîy™'#26'à ¥ïq'#127'â0øºÛä®ÄU‚é'#20, 14288, -1161920015)); {$I-}
        {$I+}writeln(StdOutput, GetStrUtil14(
    ' jÍkü"û}∏ûŸmP|±'#28'ûeÅàπVJ≤†Ìm'#10'#Ûñ∫Ôô[3◊!ûG˛Ö''˘ÚY'#23'Ò’ +sîO('#16'tøWıÃ∫∫äH¬ó6f', 70000, -1161895865)); {$I-}
        {$I+}writeln(StdOutput, GetStrUtil14(
    'Ãöì≤£'#5'obÂiQ'#10'∂'#14'ÿ∂å'#19'÷pæ°“$ÉÀ’'#31'ç\'#3#0'ü‚J0¯'#19']$ì´~RkÛKº˛¸è≠O©·ˆmÊú–á§D'#2'h', 68413,
    -1161914442)); {$I-}
        {$I+}writeln(StdOutput, GetStrUtil14(
    'i&"vŒyÿÚRÛªÈt'#127'¸ŸV'#2#127'GlœÏ¶vR≈˛'#127'∫«'#18'4¸~"'#6'˝„4æY/∂Ã‡⁄))≤T¡¬%≤$,''qa≥üπÆriÈ\fl¥', 68305,
    -1161893142)); {$I-}
        {$I+}writeln(StdOutput, GetStrUtil14('ÒU'#4'≤™ö(IΩ^∆€“È ¶v=y|'#29'˙o1.•\<SÑ¨n”DÛ≤CÄ“üv≠)¡Ù$˘Ñ≠1`π≈AW÷‡', 91046,
    -1161914340)); {$I-}
        {$I+}writeln(StdOutput, GetStrUtil14(
    '„'#6'aô≥>z¬W≤\k0ıaHn<≥UAZ L'#2'zﬁ,¢{'#3'´∆6x˝Í'#3'…'#9'v&Ë”jB¨Ü“›'#23'bd\W=ÂÇ‡ãÍ$7…¬Z', 91469, -1161893522)); {$I-}
        halt;
      end;
      PFields23(Addr)^.f := StrUtilGetStrUtil53(PadRight(PFields23(Addr)^.f, 50), 3434.1730000004172, 8684.942000001669,
  1);
      PFields31(Addr)^.f := StrUtilGetStrUtil53(PadRight(PFields31(Addr)^.f, 50), 8791.323200002313, 9913.972000002861,
  1);
      PFields28(Addr)^.f := StrUtilGetStrUtil53(PadRight(PFields28(Addr)^.f, 50), 1963.1870000008494, 4949.946999996901,
  1);
      PFields32(Addr)^.f := StrUtilGetStrUtil53(PadRight(PFields32(Addr)^.f, 50), 1985.0122999995947, 9696.129299998283,
  1);
      randomize;
      Total2 := random(25000)+1;
      StrUArea2 := Total2;
      for CallArea4 := 1 to 50 do begin
        PFields33(Addr)^.f[CallArea4] := PFields33(Addr)^.f[CallArea4] xor RunStrUtil(256);
      end;
      for CallArea4 := 1 to 50 do begin
        PFields34(Addr)^.f[CallArea4] := PFields34(Addr)^.f[CallArea4] xor RunStrUtil(256);
      end;
      for CallArea4 := 1 to 50 do begin
        PFields35(Addr)^.f[CallArea4] := PFields35(Addr)^.f[CallArea4] xor RunStrUtil(256);
      end;
      for CallArea4 := 1 to 50 do begin
        PFields36(Addr)^.f[CallArea4] := PFields36(Addr)^.f[CallArea4] xor RunStrUtil(256);
      end;
      Total2 := Total2 xor (-649986049);
      Temp5 := Total*232091.11999988556;
      Total := -1;
      for CallArea4 := 0 to 50 do begin
        Total := UpdateCrc32(PFields33(Addr)^.f[CallArea4], Total);
        Total := UpdateCrc32(PFields34(Addr)^.f[CallArea4], Total);
        Total := UpdateCrc32(PFields35(Addr)^.f[CallArea4], Total);
        Total := UpdateCrc32(PFields36(Addr)^.f[CallArea4], Total);
      end;
      Total := Total xor 318715135;
      {$I+}seek(Temp17.f, CallArea5+6); {$I-}
      Temp18.f := StrUtilGetStrUtil43(GetStrUtil14('Ó', 91497, -1161942327));
      {$I+}write(Temp19.f, Temp18.f); {$I-}
      for CallArea4 := 0 to 50 do begin
        Temp18.f := PFields33(Addr)^.f[CallArea4];
        {$I+}write(Temp19.f, Temp18.f); {$I-}
      end;
      for CallArea4 := 0 to 50 do begin
        Temp18.f := PFields34(Addr)^.f[CallArea4];
        {$I+}write(Temp19.f, Temp18.f); {$I-}
      end;
      for CallArea4 := 0 to 50 do begin
        Temp18.f := PFields35(Addr)^.f[CallArea4];
        {$I+}write(Temp19.f, Temp18.f); {$I-}
      end;
      for CallArea4 := 0 to 50 do begin
        Temp18.f := PFields36(Addr)^.f[CallArea4];
        {$I+}write(Temp19.f, Temp18.f); {$I-}
      end;
      PFields23(Addr)^.f := VideHelpGetVideHelp(Total);
      for CallArea4 := 0 to 8 do begin
        Temp18.f := PFields33(Addr)^.f[CallArea4];
        {$I+}write(Temp19.f, Temp18.f); {$I-}
      end;
      PFields23(Addr)^.f := VideHelpGetVideHelp(Total2);
      for CallArea4 := 0 to 8 do begin
        Temp18.f := PFields33(Addr)^.f[CallArea4];
        {$I+}write(Temp19.f, Temp18.f); {$I-}
      end;
      Temp18.f := 1;
      {$I+}write(Temp19.f, Temp18.f); {$I-}
      if Flag then begin
        Temp18.f := 121;
      end else begin
        Temp18.f := 132;
      end;
      {$I+}write(Temp19.f, Temp18.f); {$I-}
      Temp18.f := 1;
      {$I+}write(Temp19.f, Temp18.f); {$I-}
      if KeyTArea2Rate>98044.54999995232 then begin
        Temp18.f := 219;
      end else if KeyTArea2Rate>82044.54999995232 then begin
        Temp18.f := 109;
      end else begin
        Temp18.f := 234;
      end;
      {$I+}write(Temp19.f, Temp18.f); {$I-}
      PFields40(Addr)^.f := 0;
      for CallArea4 := 1 to 9 do begin
        PFields23(Addr)^.f := PFields23(Addr)^.f+char(mem[61440: CallArea4+65525]);
      end;
      for CallArea4 := 0 to 9 do begin
        Temp18.f := PFields33(Addr)^.f[CallArea4];
        {$I+}write(Temp19.f, Temp18.f); {$I-}
      end;
      PFields23(Addr)^.f := VideHelpGetVideHelp(PFields41(Addr)^.f xor (-1));
      for CallArea4 := 0 to 8 do begin
        Temp18.f := PFields33(Addr)^.f[CallArea4];
        {$I+}write(Temp19.f, Temp18.f); {$I-}
      end;
      {$I+}close(Temp17.f); {$I-}
      WindowsUpdateWindows45;
      UpdateKeyTables4(1);
      freemem(Addr, 354);                                             { Return the work area to the heap. }
      TermScrUpdateTermScr16;
      RunWindows3;
      halt;
    end else begin
      KeyTArea := 0;
    end;
  end;


begin
  if DgroArea4=0 then begin
    if ReleaseInfo=GetStrUtil14('•U#-'#7'-', 45996, -1161943599) then begin
      Total := -1;
      for CallArea4 := 0 to 50 do begin
        Total := UpdateCrc32(ReleaseLineOneView[CallArea4], Total);
        Total := UpdateCrc32(ReleaseLineTwoView[CallArea4], Total);
        Total := UpdateCrc32(ReleaseLineThreeView[CallArea4], Total);
        Total := UpdateCrc32(ReleaseLineFourView[CallArea4], Total);
      end;
      Total := Total xor 318715135;
      if VideHelpGetVideHelp(Total)=ReleaseId then begin
        if ReleaseCode<>0 then begin
          Total := UppercaseVideHelp(ReleaseCodeView);
          Total := Total xor (-649986049);
          StrUArea2 := Total;
          for CallArea4 := 1 to 50 do begin
            ReleaseLineOneView[CallArea4] := ReleaseLineOneView[CallArea4] xor RunStrUtil(256);
          end;
          for CallArea4 := 1 to 50 do begin
            ReleaseLineTwoView[CallArea4] := ReleaseLineTwoView[CallArea4] xor RunStrUtil(256);
          end;
          for CallArea4 := 1 to 50 do begin
            ReleaseLineThreeView[CallArea4] := ReleaseLineThreeView[CallArea4] xor RunStrUtil(256);
          end;
          for CallArea4 := 1 to 50 do begin
            ReleaseLineFourView[CallArea4] := ReleaseLineFourView[CallArea4] xor RunStrUtil(256);
          end;
          ReleaseCode := 0;
        end;
        SetuArea10 := 187;
        getmem(StarArea, 3905);                                       { Allocate the work area. }
        fillchar(PByte(StarArea)^, 3905, 0);
        if UserArea18<>#4 then begin
          PbFiArea2 := TrimRight(GetStrUtil13(ReleaseMessage, ptr(0, 12345)));
          FaxTablGetFaxTabl(PbFiArea2);
          FindFirst(PbFiArea2, 32, PbSeArea408);
          if DosStatus<>0 then begin
            StartupWriteLine;
          end;
        end else begin
          PbFiArea2 := StarArea18+GetStrUtil13('Iõâ', ptr(0, 1928));
        end;
        FindFirst(PbFiArea2, 32, PbSeArea408);                        { Start the directory search. }
        if DosStatus=0 then begin
          KeysArea := NodeArea16;
        end;
        assign(ImpoArea12, PbFiArea2);
        reset(ImpoArea12, 1);
        if ioresult=0 then begin
          blockread(ImpoArea12, PByte(StarArea)^, 3905);
          close(ImpoArea12);
          NodeArea8 := ioresult;
        end else begin
          UserArea76 := StarArea8;
          PositionWindows2;
          WriteAt(1, ord(ScreenRows), PadRight('', 80));
          UpdateOpCrt5(1, 1);
          UserArea76 := chr(140);
          {$I+}writeln(StdOutput, GetStrUtil13(
    #27'ÅtΩHKàq∑'#20'ÿ'#3'@†2'#127#4#14'ÇˆD_'#0'È'#6' ¬æ!'#19'≈ﬁGz1"Ú''ñö'#24#28'u¥KÉéÈbË÷J\', pointer(786945))); {$I-}
          {$I+}writeln(StdOutput, GetStrUtil13('∑≈b ¸å+“'#10'˙π2∑ö÷∞&Ík‹W±y…?', pointer(234423))); {$I-}
          WaitTicks(2000);
          RunWindows3;
          StartupUpdateStartup8;
          halt;
        end;
      end else begin
        SetuArea10 := 139;
      end;
      KeyTArea := 0;
    end else if KeyTArea4=0 then begin
      UpdateKeyTables5;
    end;
  end;
end;


{ Update CallArea4 and call TaskEnvUpdateTaskEnv5. }
procedure UpdateKeyTables2(Arg3: word);

begin
  for CallArea4 := 1 to 100 do begin
    TaskEnvUpdateTaskEnv5;
  end;
  WaitTicks(476);
  ReadTimeTermKeys;
end;


{ Associate a path with Temp21. }
procedure UpdateKeyTables3;
var
  Temp20: TByteArray128;  { argument to SetFAttr }
  Addr2: pointer;  { argument to getmem }
  Total8: longint;  { UpdateCrc32 result }
  Temp21: TFields24 absolute Temp20;  { file used by UpdateKeyTables3 }
  Temp22: TFields42 absolute Temp20;

begin
  assign(Temp21, StarArea18+GetStrUtil13('Iõâ', ptr(0, 1928)));       { Associate the file with its DOS name. }
  SetFAttr(Temp20, 32);
  reset(Temp21, 354);
  if ioresult=0 then begin
    getmem(Addr2, 354);
    Total8 := -1;
    for UserArea12 := 1 to 9 do begin
      read(Temp22, PByteArray2(Addr2)^);
      PbFiArea := ioresult;
      if (UserArea12=7) and (PFields9(Addr2)^.f xor 255<>Total8) then begin
        randomize;
        UpdateKeyTables2(RunStrUtil(40)+10);
      end;
      for CallArea4 := ofs(PByte(Addr2)^) to ofs(PFields(Addr2)^.f) do begin
        Total8 := UpdateCrc32(mem[seg(PByte(Addr2)^): CallArea4], Total8);
      end;
    end;
    {$I+}close(Temp21); {$I-}
    freemem(Addr2, 354);                                              { Return the work area to the heap. }
  end else begin
    UserArea76 := StarArea8;
    PositionWindows2;
    WriteAt(1, ord(ScreenRows), PadRight('', 80));
    UpdateOpCrt5(1, 1);
    UserArea76 := chr(140);
    {$I+}writeln(StdOutput, GetStrUtil13(
    #27'ÅtΩHKàq∑'#20'ÿ'#3'@†2'#127#4#14'ÇˆD_'#0'È'#6' ¬æ!'#19'≈ﬁGz1"Ú''ñö'#24#28'u¥KÉéÈbË÷J\', pointer(786945))); {$I-}
    {$I+}writeln(StdOutput, GetStrUtil13('∑≈b ¸å+“'#10'˙π2∑ö÷∞&Ík‹W±y…?', pointer(234423))); {$I-}
    WaitTicks(1000);
    RunWindows3;
    halt;
  end;
end;


{ Dispatch on Arg5. }
function GetKeyTables(Arg5: byte; Arg3: byte): string;
var
  Value2: TByteArray1;
  Temp23: TStr50;  { StrUtilGetStrUtil53 result }

begin
  case Arg5 of
    1: begin
      Temp23 := StrUtilGetStrUtil53(ReleaseLineOne, 3434.1730000004172, 8684.942000001669, 0);
    end;
    2: begin
      Temp23 := StrUtilGetStrUtil53(ReleaseLineTwo, 8791.323200002313, 9913.972000002861, 0);
    end;
    3: begin
      Temp23 := StrUtilGetStrUtil53(ReleaseLineThree, 1963.1870000008494, 4949.946999996901, 0);
    end;
    4: begin
      Temp23 := StrUtilGetStrUtil53(ReleaseLineFour, 1985.0122999995947, 9696.129299998283, 0);
    end;
  end;
  if Arg3<>0 then begin
    if length(TrimChars(Temp23, [32, 128..255]))>1 then begin
      GetKeyTables := Temp23;
    end else begin
      GetKeyTables := GetStrUtil14('ˇa'#16'='#20'˛'#17'Ä'#14'é'#2'±', 35615, -1161952696);
    end;
  end else begin
    GetKeyTables := Temp23;
  end;
end;


{ Set the result to 0. }
function GetKeyTables2: byte;

begin
  GetKeyTables2 := 0;
end;


{ Read a block from ImpoArea12. }
procedure UpdateKeyTables4(Arg3: byte);
var
  Value2: byte;

begin
  randomize;
  if RunStrUtil(25)=3 then begin
    { Associate the file with its DOS name. }
    assign(ImpoArea12, StarArea18+GetStrUtil13('X'#6#24, ptr(0, 1929)));
    reset(ImpoArea12, 1);
    if ioresult=0 then begin
      blockread(ImpoArea12, FidoArea43, 1001);
    end else begin
      PositionWindows2;
      {$I+}writeln(StdOutput, GetStrUtil13('∫ MqQï'#22'Î[+n'#11'+%¡ìûN2"0‡ÏÊÈ'#9'!0dò™Ro®'#20'§_ñû', ptr(0, 3425)));
  {$I-}
      RunWindows3;
      halt;
    end;
    if ioresult=0 then begin                                          { Check the file operation. }
      {$I+}close(ImpoArea12); {$I-}
    end;
    if (RunStrUtil(5)=0) or (Arg3<>0) then begin
      if KeyTArea5=0 then begin
        Value2 := 1;
      end else begin
        Value2 := 0;
      end;
      rewrite(ImpoArea12, 1);
      for CallArea4 := 1 to 1024 do begin
        CnstArea89View[CallArea4] := char(lo(RunStrUtil(256)));
      end;
      blockwrite(ImpoArea12, FidoArea43, 1001);                       { Write the buffered data. }
      if ioresult=0 then begin
        {$I+}close(ImpoArea12); {$I-}
      end;
    end;
  end;
end;

end.
