{ Initialisation, overlay manager set-up, load screen. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit OverlayM;
interface
uses TTypes;
procedure SetOverlayM;
function GetOverlayM: longint;
function GetOverlayM2(Arg: word): word;
procedure OverlayMCopyTextError;
implementation
uses Dos, Overlay, TermCnst, TermVars, XmsDrv, OpCrt;
type
  TBlock16=record case byte of 0: (p: array[0..21] of byte; v: word) end; PField=^TBlock16;
  TDataFields=record case byte of 0: (p: array[0..27] of byte; v: longint) end; PField2=^TDataFields;
  TDataFields2=record case byte of 0: (p: array[0..13] of byte; v: word) end; PField3=^TDataFields2;
  THandler=function(Arg2: word): word;
var
  Slot170: integer absolute OvrResult;
  Slot171: byte absolute OvrFileMode;
  Slot172: word absolute OvrCodeList;
  ExitAddress: longint absolute ExitProc;                         { Previous termination routine }
  Slot5: pointer absolute ExitProc;
  Slot6: word absolute PrefixSeg;
  BiosSeg: word absolute Seg0040;                                 { BIOS data area }
  Slot28: byte absolute FileMode;
  StarArea2Buffer: array[0..1] of byte absolute StarArea2;
  StarArea2Value: byte absolute StarArea2;
  OverNumValue: byte absolute OverNum;
  OverTotal2View: THandler absolute OverTotal2;
  OverPosnWord: word absolute OverPosn;
  Slot173: longint absolute OvrReadBuf;
  Slot174: pointer absolute OvrReadBuf;
{ Set overlay m. }
procedure SetOverlayM;
begin
  ExitAddress := OverTotal3;
  Slot173 := OverTotal2;
  if (OverNum<>0) and (GetXmsDrv4(OverNum)=0) then begin
  end;
end;
{ Get overlay m. }
function GetOverlayM: longint;
var
  Buf194: array[1..2] of byte;
  Num6: word absolute Buf194;
  Buf195: array[1..4] of byte;
  Total8: longint absolute Buf195;
  Buf196: array[1..4] of byte;
  Total9: longint absolute Buf196;
  Addr: pointer absolute Buf196;
begin
  Total8 := 0;
  Num6 := Slot172;
  while Num6<>0 do begin
    Addr := ptr((Num6 + Slot6) + 16, 0);
    inc(Total8, (PWordAt8(Total9)^.v) + 1);
    Num6 := PField3(Total9)^.v;
  end;
  GetOverlayM := Total8;
end;
{ Get overlay m. }
function GetOverlayM2(Arg: word): word;
var
  Buf194: array[1..4] of byte;
  Total10: longint absolute Buf194;
  Addr2: pointer absolute Buf194;
  Buf195: array[1..4] of byte;
  Total8: longint absolute Buf195;
  Addr3: pointer absolute Buf195;
  Buf197: array[1..2] of byte;
  Num7: word absolute Buf197;
  Buf198: array[1..4] of byte;
  Total11: longint absolute Buf198;
  Addr4: pointer absolute Buf198;
begin
  Addr4 := ptr(Arg, 0);
  if (PField(Total11)^.v)=0 then begin
    Num7 := OverTotal2View(Arg);
    if Num7=0 then begin
      PField2(Total11)^.v := OverTotal4;
      PField(Total11)^.v := 1;
      Addr2 := ptr(PWordAt16(Total11)^.v, 0);
      Total8 := OverTotal4;
      if odd(POctetAt8(Total11)^.v) then begin
        inc(PWordAt8(Total11)^.v);
      end;
      if (SetXmsDrv(PWordAt8(Total11)^.v, 0, Total10, OverNum, Total8))<>0 then begin
        Num7 := 65532;
      end else begin
        inc(OverTotal4, PWordAt8(Total11)^.v);
      end;
    end;
  end else begin
    Addr3 := ptr(PWordAt16(Total11)^.v, 0);
    Total10 := PField2(Total11)^.v;
    Num7 := SetXmsDrv(PWordAt8(Total11)^.v, OverNum, Total10, 0, Total8);
  end;
  GetOverlayM2 := Num7;
end;
{ Install the service routine. }
procedure OverlayMCopyTextError;
var
  Buf199: array[1..4] of byte;
  Total12: longint absolute Buf199;
  Num8: word absolute Buf199;
  Buf194: array[1..2] of byte;
  Val2: byte absolute Buf194;
  Buf200: array[1..2] of byte;
  Val3: byte absolute Buf200;
  Num9: word absolute Buf200;
begin
  Slot170 := 0;
  Total12 := (GetOverlayM + 1023) shr 10;
  if (GetXmsDrv=0) or (GetXmsDrv2(Val2, Val3)<>0) or (not (Num9>=Total12)) or (GetXmsDrv3(Num8, OverNumValue)<>0)
then begin
    Slot170 := -6;
  end else begin
    OverTotal4 := 0;
    OverTotal2 := Slot173;
    OverTotal3 := ExitAddress;
    Slot5 := @SetOverlayM;
    Slot174 := @GetOverlayM2;
  end;
end;
begin
  if (pos('/SKIP ', StarArea2)=0) and ((meml[BiosSeg: 240])=(-1413825858)) then begin
    write(output, 'Terminate might already be loaded, load again (y/N) ');
    OverFlag4 := ReadKeyChar;
    writeln(output);
    if not (OverFlag4 in [89, 121]) then begin
      halt;
    end;
  end;
  StarArea2Value := 0;
  OverFlag2 := 1;
  OverFlag := 1;
  if paramcount<>0 then begin
    for OverPosnWord := 1 to paramcount do begin
      StarArea2 := StarArea2+paramstr(OverPosnWord)+' ';
    end;
    for OverPosnWord := 1 to StarArea2Value do begin
      StarArea2Buffer[OverPosnWord] := byte(upcase(chr(StarArea2Buffer[OverPosnWord])));
    end;
    if pos('?', StarArea2)<>0 then begin
      StarFlag10 := 1;
    end;
    if pos('/F ', StarArea2)<>0 then begin
      OverFlag3 := 1;
    end else begin
      OverFlag3 := 0;
    end;
    if (OverFlag3<>0) or (pos('/DISK ', StarArea2)<>0) or (pos('/CONVERT ', StarArea2)<>0) or (pos('/PRINT ',
StarArea2)<>0) then begin
      OverFlag2 := 0;
      OverFlag := 0;
    end;
    if pos('/NOXMS ', StarArea2)<>0 then begin
      OverFlag := 0;
    end;
  end;
  if OverFlag3=0 then begin
    write(output, #13#10'Loading Terminate -=> ');
  end;
  Slot28 := 194;
  Slot171 := 194;
  ovrinit(paramstr(0));
  if Slot170<>0 then begin
    case Slot170 of
      -3: begin
        writeln(output, 'Not enough memory for overlayfile');
        halt(254);
      end;
      -4: begin
        writeln(output, 'Overlay IO error, diskerror ?');
        halt(254);
      end;
      -1: begin
        ovrinit(copy(paramstr(0), 1, (length(paramstr(0))) - 3)+'oVr');
        if Slot170<>0 then begin
          writeln(output, 'Overlay error: ', Slot170);
          halt(254);
        end;
      end;
    end;
  end;
  if OverFlag2<>0 then begin
    if OverFlag<>0 then begin
      OverFlag := 0;
      OverlayMCopyTextError;
      if Slot170=0 then begin
        writeln(output, 'XMS');
        OverFlag := 1;
        OverFlag2 := 0;
      end;
    end;
    if OverFlag=0 then begin
      OverFlag2 := 0;
      ovrinitems;
      case Slot170 of
        -4: begin
          writeln(output, 'Overlay-fil I/O error');
          halt(254);
        end;
        -5: begin
          writeln(output, 'Disk, No XMS/EMS');
        end;
        -6: begin
          writeln(output, 'Disk, Need more XMS/EMS to load overlays');
        end;
        0: begin
          writeln(output, 'EMS');
          OverFlag2 := 1;
        end;
        else begin
          writeln(output, 'Overlay error : ', Slot170);
          halt(254);
        end;
      end;
    end;
  end else begin
    if pos('/F ', StarArea2)=0 then begin
      writeln(output, 'Disk, Forced');
    end;
  end;
  OverTotal := ovrgetbuf;
  if pos('/BUF:', StarArea2)<>0 then begin
    val(copy(StarArea2, pos('/BUF:', StarArea2) + 5, 3), OverTotal5, OverPosn);
    if OverPosnWord<>0 then begin
      val(copy(StarArea2, pos('/BUF:', StarArea2) + 5, 2), OverTotal5, OverPosn);
    end;
    if OverTotal5<16 then begin
      OverTotal5 := 16;
    end else begin
      if OverTotal5>128 then begin
        OverTotal5 := 128;
      end;
    end;
    OverTotal5 := OverTotal5 * 1024;
    if OverTotal5>0 then begin
      ovrsetbuf(OverTotal + OverTotal5);
      writeln(output, 'Overlay buffer increased from ', (OverTotal div 1024), ' kb to ', (ovrgetbuf div 1024), ' kb');
    end;
  end else begin
    if memavail>200000 then begin
      ovrsetbuf(OverTotal + 65356);
    end else begin
      if memavail>100000 then begin
        ovrsetbuf(OverTotal + 40000);
      end else begin
        if memavail>50000 then begin
          ovrsetbuf(OverTotal + 20000);
        end else begin
          if memavail>30000 then begin
            ovrsetbuf(OverTotal + 8192);
          end else begin
            writeln(output, 'WARNING! Low on memory, overlay buffer not increased by default');
          end;
        end;
      end;
    end;
  end;
end.
