{ Cost computation. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit CostComp;
interface
uses Imports;
function CostCompGetCostComp9(Arg: byte): boolean;
procedure ClearCostComp(var Arg);
function GetCostComp(Arg: byte): word;
function CostCompGetCostComp(Arg3: word; Arg: word): boolean;
procedure UpdateCostComp(Arg2: word; var Arg);
procedure CostCompUpdateCostComp(var Arg);
procedure CostCompUpdateCostComp2(Arg4: word; Arg2: word; var Arg);
procedure CostCompUpdateCostComp3(var Arg);
procedure CostCompClearCostComp(var Arg3; Arg: word);
procedure CostCompUpdateCostComp4(var Arg);
procedure CostCompUpdateCostComp5(Arg: TByteArray8);
procedure CostCompClearCostComp2(Arg2: TByteArray8; Arg: TByteArray8);
procedure CostCompUpdateCostComp6(Arg2: pointer; var Arg);
function CostCompGetCostComp2(Arg: pointer): word;
function CostCompGetCostComp3(Arg2: pointer; var Arg): word;
function CostCompClearCostComp3(Arg5: TByteArray8; Arg2: string; Arg: string): boolean;
function CostCompGetCostComp4(Arg2: TByteArray8; Arg: string): boolean;
function CostCompGetCostComp5(var Arg2; Arg: longint): byte;
function CostCompGetCostComp6(var Arg): longint;
function CostCompGetCostComp7(var Arg): longint;
function CostCompGetCostComp8(Arg: string): boolean;
function ChangeCostComp(Arg: string): boolean;
function SetCostComp(Arg5: string; Arg2: string; var Arg): boolean;
implementation
{ Leave state unchanged; this entry has an empty body. }
function CostCompGetCostComp9(Arg: byte): boolean;
begin end;

{ Call fillchar. }
procedure ClearCostComp(var Arg);

begin
  fillchar(byte(Arg), 8, 0);                                          { Initialise the work area. }
end;


{ Set the result to Num2 or Num. }
function GetCostComp(Arg: byte): word;
var
  Num: word;
  Num2: word;
  Total: word;  { total }

begin
  asm
    xor ax,ax
    mov word ptr Num,ax
    mov ah,$52
    int $21
    mov ax,word ptr es:[bx-2]
    mov word ptr Total,ax
  end;
  repeat
    Num2 := memw[Total: $1];
    if (memw[Num2: $16]=Num2) and (Total+1=Num2) then begin
      if Arg<>0 then begin
        GetCostComp := Num2;
        exit;
      end else begin
        Num := Num2;
      end;
    end;
    inc(Total, memw[Total: $3]+1);
  until mem[Total: $0]=90;
  GetCostComp := Num;
end;


{ Test the DOS memory block signature and owner segment. }
function CostCompGetCostComp(Arg3: word; Arg: word): boolean;

begin
  CostCompGetCostComp := (mem[Arg3: $0]=77) and (memw[Arg3: $1]=Arg);
end;


{ Update FieldWord, FieldWord2 and call ClearCostComp. }
procedure UpdateCostComp(Arg2: word; var Arg);
var
  Num3: word;
  Num: word;

begin
  with PView(@Arg)^ do begin
    ClearCostComp(byte(Arg));
    Num3 := Arg2-1;
    if not CostCompGetCostComp(Num3, Arg2) then begin
      exit;
    end;
    Num := memw[Arg2: $2C];
    if Num=0 then begin
      Num3 := memw[Num3: $3]+Arg2;
      if not CostCompGetCostComp(Num3, Arg2) then begin
        exit;
      end;
      Num := Num3+1;
    end else begin
      Num3 := Num-1;
    end;
    FieldWord := Num;
    FieldWord2 := memw[Num3: $3] shl 4;
  end;
end;


{ Call UpdateCostComp. }
procedure CostCompUpdateCostComp(var Arg);

begin
  UpdateCostComp(GetCostComp(1), byte(Arg));
end;


{ Call CostCompUpdateCostComp and TFields. }
procedure CostCompUpdateCostComp2(Arg4: word; Arg2: word; var Arg);

begin
  if Arg2=0 then begin
    CostCompUpdateCostComp(word(Arg));
  end else begin
    word(Arg) := Arg2;
    TFields(Arg).f := memw[Arg4: $3] shl 4;
  end;
end;


{ Call ClearCostComp and CostCompUpdateCostComp2. }
procedure CostCompUpdateCostComp3(var Arg);
var
  Num3: word;
  Num: word;

begin
  ClearCostComp(byte(Arg));
  Num3 := memw[ExecArea23: $2C];
  Num := Num3-1;
  if CostCompGetCostComp(Num, ExecArea23) then begin
    CostCompUpdateCostComp2(Num, Num3, byte(Arg));
  end;
end;


{ Allocate storage for FieldPtr. }
procedure CostCompClearCostComp(var Arg3; Arg: word);
var
  Num3: word;

begin
  with PView2(@Arg3)^ do begin
    if Arg+31>maxavail then begin                                     { Check the largest free heap block. }
      ClearCostComp(byte(Arg3));
    end else begin
      getmem(FieldPtr, Arg+31);
      FieldWord3 := FieldWord4+1;
      if FieldWord5<>0 then begin
        inc(FieldWord3);
      end;
      FieldWord6 := Arg;
      fillchar(PByte(FieldPtr)^, Arg+31, 0);
      Num3 := FieldWord3-1;
      mem[Num3: $0] := 77;
      memw[Num3: $1] := ExecArea23;
      memw[Num3: $3] := (Arg+15) shr 4;
    end;
  end;
end;


{ Call freemem and ClearCostComp. }
procedure CostCompUpdateCostComp4(var Arg);
var
  Num: TByteArray4;

begin
  if TFields2(Arg).f<>nil then begin
    freemem(TFields2(Arg).f, TFields(Arg).f+31);                      { Return the work area to the heap. }
    ClearCostComp(byte(Arg));
  end;
end;


{ Update memw. }
procedure CostCompUpdateCostComp5(Arg: TByteArray8);
var
  ArgView: word absolute Arg;

begin
  if ArgView<>0 then begin
    memw[ExecArea23: $2C] := ArgView;
  end;
end;


{ Update Addr, Addr2 and call move. }
procedure CostCompClearCostComp2(Arg2: TByteArray8; Arg: TByteArray8);
var
  Num4: word;
  Addr: pointer;  { argument to PByte }
  Addr2: pointer;  { argument to PByte }
  ArgView2: word absolute Arg2;
  ArgView3: word absolute Arg;
  ArgView4: TFields absolute Arg2;
  ArgView5: TFields absolute Arg;

begin
  if (ArgView2=0) or (ArgView3=0) then begin
    exit;
  end;
  if ArgView4.f<=ArgView5.f then begin
    Num4 := ArgView4.f;
  end else begin
    Num4 := ArgView5.f-1-1;
  end;
  Addr := ptr(ArgView2, 0);
  Addr2 := ptr(ArgView3, 0);
  move(PByte(Addr)^, PByte(Addr2)^, Num4);                            { Copy the data to the destination. }
  fillchar(PByteArray2(Addr2)^[Num4], ArgView5.f-Num4, 0);
end;


{ Apply inc to word. }
procedure CostCompUpdateCostComp6(Arg2: pointer; var Arg);

begin
  while PByteArray2(Arg2)^[word(Arg)]<>0 do begin
    inc(word(Arg));
  end;
end;


{ Call CostCompUpdateCostComp6 and compute the return value. }
function CostCompGetCostComp2(Arg: pointer): word;
var
  Num: word;

begin
  Num := 0;
  if Arg<>nil then begin
    while PByteArray2(Arg)^[Num]<>0 do begin
      CostCompUpdateCostComp6(Arg, Num);
      inc(Num);
    end;
  end;
  CostCompGetCostComp2 := Num;
end;


{ Call TByteArray2 and CostCompUpdateCostComp6 and compute the return value. }
function CostCompGetCostComp3(Arg2: pointer; var Arg): word;
var
  Num: word;
  Num2: word;
  Total: word;  { total }
  Flag: boolean;  { PByteArray2 result }

begin
  string(Arg) := UpdateApmiApmo4(string(Arg));
  if TByteArray2(Arg)[byte(Arg)]<>61 then begin
    inc(byte(Arg));
    TByteArray2(Arg)[byte(Arg)] := 61;
  end;
  Num := 0;
  while PByteArray2(Arg2)^[Num]<>0 do begin
    Total := 1;
    Num2 := Num;
    repeat
      Flag := PByteArray2(Arg2)^[Num]=TByteArray2(Arg)[Total];
      if Flag then begin
        inc(Num);
        inc(Total);
      end;
    until not Flag or (byte(Arg)<Total);
    if Flag then begin
      CostCompGetCostComp3 := Num2;
      exit;
    end;
    CostCompUpdateCostComp6(Arg2, Num);
    inc(Num);
  end;
  CostCompGetCostComp3 := 65535;
end;


{ Call CostCompUpdateCostComp6 and move and compute the return value. }
function CostCompClearCostComp3(Arg5: TByteArray8; Arg2: string; Arg: string): boolean;
var
  Addr3: pointer;  { argument to CostCompGetCostComp3 }
  Num5: word;
  Num6: word;
  Num7: word;
  Num8: word;
  Num9: word;
  Num10: word;
  ArgView6: word absolute Arg5;
  ArgView7: byte absolute Arg2;
  ArgView8: byte absolute Arg;
  ArgView9: TFields absolute Arg5;
  ArgView10: TFields3 absolute Arg2;
  ArgView11: TFields3 absolute Arg;

begin
  CostCompClearCostComp3 := false;
  if (ArgView6=0) or (ArgView7=0) then begin
    exit;
  end;
  Addr3 := ptr(ArgView6, 0);
  Num6 := CostCompGetCostComp3(Addr3, ArgView7);
  Num5 := CostCompGetCostComp2(Addr3);
  Num9 := ArgView7+ArgView8;
  if Num6<>65535 then begin
    Num7 := ArgView7+Num6;
    CostCompUpdateCostComp6(Addr3, Num7);
    Num8 := Num7-Num6;
    Num10 := 0;
  end else begin
    Num8 := 0;
    Num10 := 1;
  end;
  if (ArgView8=0) or (Num5+Num9+Num10<ArgView9.f+Num8) then begin
    if Num8<>0 then begin
      { Copy the data to the destination. }
      move(PByteArray2(Addr3)^[Num7+1], PByteArray2(Addr3)^[Num6], Num5-Num7-1);
      dec(Num5, Num8+1);
    end;
    if ArgView8<>0 then begin
      move(ArgView10.f, PByteArray2(Addr3)^[Num5], ArgView7);
      inc(Num5, ArgView7);
      move(ArgView11.f, PByteArray2(Addr3)^[Num5], ArgView8);
      inc(Num5, ArgView8);
    end;
    fillchar(PByteArray2(Addr3)^[Num5], ArgView9.f-Num5, 0);
    CostCompClearCostComp3 := true;
  end;
end;


{ Update Addr4, Arg and call move. }
function CostCompGetCostComp4(Arg2: TByteArray8; Arg: string): boolean;
var
  Num11: word;
  Num12: word;
  Addr4: pointer;  { argument to CostCompGetCostComp2 }
  ArgView2: word absolute Arg2;
  ArgView3: byte absolute Arg;
  ArgView4: TFields absolute Arg2;
  ArgView5: TFields3 absolute Arg;

begin
  CostCompGetCostComp4 := false;
  if ArgView2<>0 then begin
    Addr4 := ptr(ArgView2, 0);
    Num11 := CostCompGetCostComp2(Addr4);
    if ArgView3+Num11+4<=ArgView4.f then begin
      inc(Num11);
      Num12 := 1;
      move(Num12, PByteArray2(Addr4)^[Num11], 2);                     { Copy the data to the destination. }
      inc(Num11, 2);
      Arg := UpdateApmiApmo4(Arg);
      move(ArgView5.f, PByteArray2(Addr4)^[Num11], ArgView3);
      inc(Num11, ArgView3);
      PByteArray2(Addr4)^[Num11] := 0;
      CostCompGetCostComp4 := true;
    end;
  end;
end;


{ Update ax, bx, cx and call MsDos. }
function CostCompGetCostComp5(var Arg2; Arg: longint): byte;
type
  regs = record ax, bx, cx, dx, bp, si, di, ds, es, flags: word end;  { ax, bx, cx, dx, bp, si, di, ds, es, flags }
  { handle, mode, bufsize, private, bufpos, bufend }
  textrec = record handle, mode, bufsize, private, bufpos, bufend: word end;
  long = record lo, hi: word end;  { lo, hi }
var
  Total2: longint;  { argument to long }

begin
  with regs(CostArea2), textrec(Arg2) do begin
    CostCompGetCostComp5 := 0;
    if mode<>$D7B1 then exit;
    ax := $4201; bx := handle; cx := 0; dx := 0;
    MsDos(CostArea2);
    if odd(flags) then exit;
    long(Total2).hi := dx; long(Total2).lo := ax;
    dec(Total2, bufend);
    Total2 := Arg-Total2;
    if (Total2>=0) and (Total2<bufend) then bufpos := Total2
    else begin
      ax := $4200; bx := handle; cx := long(Arg).hi; dx := long(Arg).lo;
      MsDos(CostArea2);
      if odd(flags) then exit;
      bufend := 0;
      bufpos := 0;
    end;
  end;
  CostCompGetCostComp5 := 1;
end;


{ Update CostArea2Word, CostArea3, CostArea4 and call MsDos. }
function CostCompGetCostComp6(var Arg): longint;
var
  Num2: word;
  Total: word;  { total }

begin
  with PView3(@Arg)^ do begin
    if FieldWord7=55216 then begin
      CostCompGetCostComp6 := -1;
    end else begin
      CostArea2Word := 16897;
      CostArea3 := FieldWord8;
      CostArea4 := 0;
      CostArea5 := 0;
      MsDos(CostArea2Word);
      if odd(CostArea7) then begin
        CostCompGetCostComp6 := -1;
      end else begin
        Num2 := CostArea5;
        Total := CostArea2Word;
        CostArea2Word := 16898;
        CostArea3 := FieldWord8;
        CostArea4 := 0;
        CostArea5 := 0;
        MsDos(CostArea2Word);
        if odd(CostArea7) then begin
          CostCompGetCostComp6 := -1;
        end else begin
          CostCompGetCostComp6 := CostArea2Word+longint(CostArea5) shl 16;
          CostArea2Word := 16896;
          CostArea3 := FieldWord8;
          CostArea4 := Num2;
          CostArea5 := Total;
          MsDos(CostArea2Word);
          if odd(CostArea7) then begin
            CostCompGetCostComp6 := -1;
          end;
        end;
      end;
    end;
  end;
end;


{ Update CostArea2Word, CostArea3, CostArea4 and call MsDos. }
function CostCompGetCostComp7(var Arg): longint;
var
  Total: longint;  { total }
  Temp: TFields absolute Total;
  Num13: word absolute Total;

begin
  with PView4(@Arg)^ do begin
    if FieldWord9=55216 then begin
      CostCompGetCostComp7 := -1;
    end else begin
      CostArea2Word := 16897;
      CostArea3 := FieldWord10;
      CostArea4 := 0;
      CostArea5 := 0;
      MsDos(CostArea2Word);
      if odd(CostArea7) then begin
        CostCompGetCostComp7 := -1;
      end else begin
        Temp.f := CostArea5;
        Num13 := CostArea2Word;
        if FieldWord9=55218 then begin
          inc(Total, FieldWord11);
        end else if FieldWord12<>0 then begin
          dec(Total, FieldWord12-FieldWord11);
        end;
        CostCompGetCostComp7 := Total;
      end;
    end;
  end;
end;


{ Update ArgView5, CostArea2Word, CostArea6 and call MsDos. }
function CostCompGetCostComp8(Arg: string): boolean;
var
  ArgView: byte absolute Arg;
  ArgView3: TFields4 absolute Arg;
  ArgView8: TFields3 absolute Arg;
  ArgView5: TByteArray256 absolute Arg;

begin
  if ArgView=0 then begin
    CostCompGetCostComp8 := false;
  end else if (ArgView>3) and ((ArgView3.f=58) and CostCompGetCostComp9(ord(UpdateApmiApmo2(ArgView8.f)))) then begin
    CostCompGetCostComp8 := false;
  end else begin
    inc(ArgView);
    ArgView5[ArgView] := 0;
    CostArea2Word := 17152;
    CostArea6 := sseg;
    CostArea5 := ofs(ArgView8.f);
    MsDos(CostArea2Word);
    CostCompGetCostComp8 := not odd(CostArea7) and (CostArea4 and 24=0);
  end;
end;


{ Call getdir and chdir and compute the return value. }
function ChangeCostComp(Arg: string): boolean;
var
  Num14: word;
  Temp2: TStr79;  { argument to getdir }
  Temp3: TStr79;  { argument to getdir }
  Value: byte;
  ArgView: byte absolute Arg;
  ArgView3: TFields4 absolute Arg;
  ArgView8: TFields5 absolute Arg;
  Temp4: TFields5 absolute Temp2;

begin
  getdir(0, Temp2);                                                   { Save the current directory. }
  if (ArgView>=2) and ((ArgView3.f=58) and (ArgView8.f<>Temp4.f)) then begin
    if CostCompGetCostComp9(ord(UpdateApmiApmo2(ord(ArgView8.f)))) then begin
      ChangeCostComp := false;
      exit;
    end;
    Value := 1;
    chdir(ArgView8.f+':');
    if ioresult<>0 then begin
      chdir(Temp2);
      ChangeCostComp := false;
      exit;
    end;
    getdir(0, Temp3);                                                 { Save the current directory. }
  end else begin
    Value := 0;
  end;
  chdir(Arg);
  ChangeCostComp := ioresult=0;
  if Value<>0 then begin
    chdir(Temp3);
    Num14 := ioresult;
  end;
  chdir(Temp2);                                                       { Change working directory. }
  Num14 := ioresult;
end;


{ Associate a path with Temp7. }
function SetCostComp(Arg5: string; Arg2: string; var Arg): boolean;
var
  Temp5: TByteArray128;  { argument to GetFAttr }
  Temp6: TByteArray128;  { argument to GetFAttr }
  Num15: word;
  Num16: word;
  Num17: word;
  Temp7: TFields6 absolute Temp5;  { file used by SetCostComp }
  Temp8: TFields6 absolute Temp6;  { file used by SetCostComp }

begin
  SetCostComp := false;
  word(Arg) := 0;
  assign(Temp7, Arg5);                                                { Associate the file with its DOS name. }
  assign(Temp8, Arg2);
  GetFAttr(Temp5, Num15);
  if DosStatus<>0 then begin
    word(Arg) := 1;
  end else begin
    GetFAttr(Temp6, Num16);
    if DosStatus<>0 then begin
      if DosStatus<>2 then begin
        word(Arg) := 2;
      end;
    end else if Num15=Num16 then begin
      if Num15 and 32=0 then begin
        Num17 := Num15 or 32;
      end else begin
        Num17 := Num15 and 65503;
      end;
      SetFAttr(Temp5, Num17);                                         { Change the file attributes. }
      if DosStatus<>0 then begin
        word(Arg) := 3;
      end else begin
        GetFAttr(Temp6, Num16);
        if DosStatus<>0 then begin
          word(Arg) := 3;
        end;
        SetCostComp := Num16=Num17;
        SetFAttr(Temp5, Num15);
        if DosStatus<>0 then begin                                    { Check the DOS return code. }
          word(Arg) := 3;
        end;
      end;
    end;
  end;
end;

end.
