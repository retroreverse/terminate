{ PCX picture files. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit PcxImage;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure RunPcxImage2(Arg: TStr79);
implementation
uses CostEdit;
type
  TBlock7=record case byte of 0: (f: byte); 1: (x: array[1..7] of byte) end;
  TBlock72=record case byte of 0: (f: integer); 1: (x: array[1..7] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  TVariantFieldRec=record case word of 0: (Temp: TByteArray128);
    1: (Val: byte);
    2: (Buf2: array[1..128] of byte);
    3: (Filler: array[1..1] of byte; Val2: byte);
    4: (Filler2: array[1..2] of byte; Val3: byte);
    5: (Filler3: array[1..3] of byte; Val4: byte);
    6: (Filler4: array[1..4] of byte; Idx: integer);
    7: (Filler5: array[1..6] of byte; Idx2: integer);
    8: (Filler6: array[1..8] of byte; Idx3: integer);
    9: (Filler7: array[1..10] of byte; Idx4: integer);
    10: (Filler8: array[1..12] of byte; Idx5: integer);
    11: (Filler9: array[1..14] of byte; Idx6: integer);
    12: (Filler10: array[1..16] of byte; Temp2: TByteArray48);
    13: (Filler11: array[1..16] of byte; Val5: byte);
    14: (Filler12: array[1..17] of byte; Val6: byte);
    15: (Filler13: array[1..18] of byte; Val7: byte);
    16: (Filler14: array[1..65] of byte; Val8: byte);
    17: (Filler15: array[1..66] of byte; Idx7: integer) end;
  PDataView=^TDataView;
var
  PcxIFlag5Buffer: array[0..65519] of byte absolute PcxIFlag5;
  NodeFlag6Buffer: array[0..9359] of TBlock7 absolute NodeFlag6;
  WhiteBitsBaseBuffer: array[0..9359] of TBlock7 absolute WhiteBitsBase;
  WhiteLastBitsBuffer: array[0..9359] of TBlock7 absolute WhiteLastBits;
  BlackBitsBaseBuffer: array[0..9359] of TBlock7 absolute BlackBitsBase;
  NodeFlag4Buffer: array[0..9359] of TBlock72 absolute NodeFlag4;
  NodeMasksBuffer: array[0..9359] of TBlock72 absolute NodeMasks;
  WhiteCodeBaseBuffer: array[0..9359] of TBlock72 absolute WhiteCodeBase;
  WhiteMaskBaseBuffer: array[0..9359] of TBlock72 absolute WhiteMaskBase;
  WhiteTermBaseBuffer: array[0..9359] of TBlock72 absolute WhiteTermBase;
  WhiteLastCodeBuffer: array[0..9359] of TBlock72 absolute WhiteLastCode;
  WhiteLastMaskBuffer: array[0..9359] of TBlock72 absolute WhiteLastMask;
  BlackCodeBaseBuffer: array[0..9359] of TBlock72 absolute BlackCodeBase;
  BlackMaskBaseBuffer: array[0..9359] of TBlock72 absolute BlackMaskBase;
  BlackTermBaseBuffer: array[0..9359] of TBlock72 absolute BlackTermBase;
  PcxILongValue: byte absolute PcxILong;
  PcxINum10Value: byte absolute PcxINum10;
  PcxIFlag3Value: byte absolute PcxIFlag3;
  PcxIFlag4Value: byte absolute PcxIFlag4;
  PcxINum15Value: byte absolute PcxINum15;
  PcxIBuf4Value: byte absolute PcxIBuf4;
  PcxIBuf5View: file absolute PcxIBuf5;
  PcxINum8Index: integer absolute PcxINum8;
  PcxINum9Index: integer absolute PcxINum9;
  PcxINum11Index: integer absolute PcxINum11;
  PcxINum12Index: integer absolute PcxINum12;
  PcxINum13Index: integer absolute PcxINum13;
  PcxINum14Index: integer absolute PcxINum14;
  PcxINum16Index: integer absolute PcxINum16;
  PcxINum17Index: integer absolute PcxINum17;
  PcxINum18Index: integer absolute PcxINum18;
  PcxINum19Index: integer absolute PcxINum19;
  PcxILong2Count: longint absolute PcxILong2;
  PcxILong3Count: longint absolute PcxILong3;
  PcxILong4Count: longint absolute PcxILong4;
  PcxINum16Word: word absolute PcxINum16;
  PcxINum19Word: word absolute PcxINum19;
{$F+}
function PcxImageReadBlock: byte; forward;
{ Read the next block. }
function PcxImageReadBlock: byte;
begin
  inc(PcxINum19Index);
  if (PcxINum19Word>4096) then
  begin
    blockread(PcxIBuf5View, PcxIBuf4Value, 4096);
    if (ioresult<>0) then;
    PcxINum19Index := 1;
    PcxImageReadBlock := PcxIBuf4Value;
  end
  else
    PcxImageReadBlock := PcxIFlag5Buffer[PcxINum19Index];
end;
{ Run pcx image. }
procedure RunPcxImage2(Arg: TStr79);
var Idx8: integer;
  Idx9: integer;
  Num7: word absolute Idx9;
  Num8: word;
  Idx10: integer absolute Num8;
  Temp3: TByteArray216;
  Val9: byte absolute Temp3;
  Temp4: TVariantFieldRec;
  Temp5: file;
  Val10: byte absolute Temp5;
  Idx11: integer;
  Buf3: array[1..32759] of byte absolute Temp3;
  { Set pcx image. }
  procedure SetPcxImage(Val11: integer);
  var Idx12: integer;
    Val12: byte;
    Num9: word absolute Val11;
  begin
    dec(Val11);
    Val12 := ((Num9 shr 3) + 1);
    Idx12 := (128 shr (word(Val11) - ((Num9 shr 3) shl 3)));
    Buf3[Val12] := (Buf3[Val12] and (not Idx12));
  end;
  { Run pcx image. }
  function RunPcxImage(var QA; Val11: byte): integer;
  var Buf4: array[1..2] of byte;
    Val13: byte absolute Buf4;
    Val14: byte;
    Val15: byte;
    Idx13: integer;
    { Write the buffered data. }
    function PcxImageWriteBlock(var RC; RA: byte; Val16: byte): integer;
    begin
      if ((Val16=1) and ((RA and 192)<>192)) then
      begin
        {$I+}blockwrite(file(RC), RA, 1); {$I-}
        PcxImageWriteBlock := ioresult;
        PcxILong4Count := (PcxILong4Count + 1);
      end
      else
      begin
        Val16 := (Val16 or 192);
        {$I+}blockwrite(file(RC), Val16, 1); {$I-}
        PcxImageWriteBlock := ioresult;
        blockwrite(file(RC), RA, 1);
        PcxINum18Index := ioresult;
        PcxImageWriteBlock := ioresult;
        PcxILong4Count := (PcxILong4Count + 2);
      end;
    end;
  begin
    RunPcxImage := 0;
    Val13 := Val9;
    Val15 := 1;
    for Val14 := 1 to (Val11 - 1) do
    begin
      if (Buf3[(Val14 + 1)]=Val13) then
      begin
        inc(Val15);
        if (Val15=62) then
        begin
          Idx13 := PcxImageWriteBlock(QA, Val13, Val15);
          if (Idx13<>0) then
          begin
            RunPcxImage := Idx13;
            exit;
          end;
          Val15 := 0;
        end;
      end
      else
      begin
        Idx13 := PcxImageWriteBlock(QA, Val13, Val15);
        if (Idx13<>0) then
        begin
          RunPcxImage := Idx13;
          exit;
        end;
        Val13 := Buf3[(Val14 + 1)];
        Val15 := 1;
      end;
    end;
    if (Val15>0) then
    begin
      Idx13 := PcxImageWriteBlock(QA, Val13, Val15);
      if (Idx13<>0) then
        RunPcxImage := Idx13;
    end;
  end;
begin
  assign(PcxIBuf5View, Arg);
  reset(PcxIBuf5View, 1);
  if (ioresult=0) then
  begin
    Idx8 := pos('.', Arg);
    if (Idx8=0) then
      assign(Temp5, Arg+'.PCX')
    else
      assign(Temp5, copy(Arg, 1, Idx8)+'PCX');
    rewrite(Temp5, 1);
    if (ioresult<>0) then
    begin
      {$I+}close(PcxIBuf5View); {$I-}
    end
    else
    begin
      fillchar(Temp4.Temp, 128, 0);
      Temp4.Val := 10;
      Temp4.Val2 := 2;
      Temp4.Val3 := 1;
      Temp4.Val4 := 1;
      Temp4.Idx := 0;
      Temp4.Idx2 := 0;
      Temp4.Idx3 := 1727;
      Temp4.Idx4 := 0;
      Temp4.Idx5 := 0;
      Temp4.Idx6 := 0;
      fillchar(Temp4.Temp2, 48, 255);
      Temp4.Val5 := 0;
      Temp4.Val6 := 0;
      Temp4.Val7 := 0;
      Temp4.Val8 := 1;
      Temp4.Idx7 := 216;
      blockwrite(Temp5, Temp4.Temp, 128);                               { Write the buffered data. }
      PcxINum19Index := 4096;
      {$I+}PcxILong3Count := filesize(PcxIBuf5View); {$I-}
      PcxILong2Count := PcxILong3Count;
      fillchar(Temp3, 216, 255);
      while (PcxILong3Count>0) do
      begin
        while (PcxIFlag4Value<13) do
        begin
          if (PcxIFlag3Value=0) then
          begin
            dec(PcxILong3Count, 1);
            if (PcxILong3Count=0) then break;
            PcxINum10Value := PcxImageReadBlock;
            PcxIFlag3Value := 8;
          end;
          PcxINum11Index := (PcxINum11Index*2);
          if ((PcxINum10Value and 128)=128) then
            PcxINum11Index := (PcxINum11Index or 1);
          PcxINum10Value := (PcxINum10Value*2);
          dec(PcxIFlag3Value);
          inc(PcxIFlag4Value);
        end;
        if (PcxINum14Index=0) then
        begin
          PcxINum12Index := (PcxINum11Index and PcxINum9Index);
          if (PcxINum12Index=PcxINum8Index) then
          begin
            dec(PcxIFlag4Value, PcxILongValue);
            inc(PcxINum13Index);
            PcxINum14Index := 1;
            PcxINum15Value := 0;
            PcxINum16Index := 0;
            inc(PcxINum17Index);
            Idx11 := RunPcxImage(Val10, 216);
            fillchar(Temp3, 216, 255);
            {$I+}write(chr(13), chr(32), (((PcxILong2Count - PcxILong3Count) * 100) div PcxILong2Count), '%   '); {$I-}
          end;
          if (PcxIFlag4Value>=13) then
            dec(PcxIFlag4Value);
        end;
        if ((PcxINum14Index=1) and (PcxINum15Value<>0)) then
        begin
          PcxINum14Index := 2;
          PcxINum15Value := 0;
          for Idx8 := 1 to 27 do
          begin
            PcxINum12Index := (NodeMasksBuffer[Idx8].f and PcxINum11Index);
            if (NodeFlag4Buffer[Idx8].f=PcxINum12Index) then
            begin
              inc(PcxINum16Index, (Idx8 * 64));
              dec(PcxIFlag4Value, NodeFlag6Buffer[Idx8].f);
              break;
            end;
          end;
        end;
        if ((PcxINum14Index=2) and (PcxINum15Value<>0)) then
        begin
          PcxINum14Index := 0;
          PcxINum15Value := 0;
          for Idx8 := 1 to 64 do
          begin
            PcxINum12Index := (WhiteMaskBaseBuffer[Idx8].f and PcxINum11Index);
            if (WhiteCodeBaseBuffer[Idx8].f=PcxINum12Index) then
            begin
              inc(PcxINum16Index, WhiteTermBaseBuffer[Idx8].f);
              dec(PcxIFlag4Value, WhiteBitsBaseBuffer[Idx8].f);
              PcxINum14Index := 3;
              break;
            end;
          end;
        end;
        if ((PcxINum14Index=3) and (PcxINum15Value<>0)) then
        begin
          PcxINum14Index := 4;
          PcxINum15Value := 0;
          for Idx8 := 1 to 27 do
          begin
            PcxINum12Index := (WhiteLastMaskBuffer[Idx8].f and PcxINum11Index);
            if (WhiteLastCodeBuffer[Idx8].f=PcxINum12Index) then
            begin
              Idx9 := (((Idx8 * 64) + PcxINum16Index) - 1);
              if (Num7>1728) then
                Idx9 := 1728;
              for Num8 := PcxINum16Word to Num7 do
                SetPcxImage(Idx10);
              inc(PcxINum16Index, (Idx8 * 64));
              dec(PcxIFlag4Value, WhiteLastBitsBuffer[Idx8].f);
              break;
            end;
          end;
        end;
        if ((PcxINum14Index=4) and (PcxINum15Value<>0)) then
        begin
          PcxINum14Index := 0;
          PcxINum15Value := 0;
          for Idx8 := 1 to 64 do
          begin
            PcxINum12Index := (BlackMaskBaseBuffer[Idx8].f and PcxINum11Index);
            if (BlackCodeBaseBuffer[Idx8].f=PcxINum12Index) then
            begin
              Idx9 := ((BlackTermBaseBuffer[Idx8].f + PcxINum16Index) - 1);
              if (Num7>1728) then
                Idx9 := 1728;
              for Num8 := PcxINum16Word to Num7 do
                SetPcxImage(Idx10);
              inc(PcxINum16Index, BlackTermBaseBuffer[Idx8].f);
              dec(PcxIFlag4Value, BlackBitsBaseBuffer[Idx8].f);
              PcxINum14Index := 1;
              break;
            end;
          end;
        end;
        PcxINum15Value := 1;
      end;
      close(PcxIBuf5View);
      reset(Temp5, 1);
      Temp4.Idx4 := (PcxINum17Index - 1);
      blockwrite(Temp5, Temp4.Temp, 128);                               { Write the buffered data. }
      close(Temp5);
      PcxINum18Index := ioresult;
      {$I+}writeln(#13' 100%'); {$I-}
    end;
  end;
end;
end.
