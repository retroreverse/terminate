{ Initialisation, overlay manager set-up, load screen. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit OverlayM;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure SetOverlayM;
function GetOverlayM: longint;
function GetOverlayM2(Arg: integer): integer;
procedure OverlayMCopyTextError;
implementation
uses XmsDrv, OpCrt;
type
  NiI=function(Arg2: integer): integer;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Filler: array[1..8] of byte; Num7: word);
    1: (Filler2: array[1..8] of byte; Idx: integer);
    2: (Filler3: array[1..8] of byte; Val2: byte);
    3: (Filler4: array[1..14] of byte; Idx2: integer);
    4: (Filler5: array[1..16] of byte; Idx3: integer);
    5: (Filler6: array[1..22] of byte; Idx4: integer);
    6: (Filler7: array[1..28] of byte; Total: longint) end;
  PDataView=^TDataView;
var
  OverLongView: NiI absolute OverLong;
  OverBufBuffer: array[0..65519] of byte absolute OverBuf;
  OverBufBuffer2: array[0..65519] of char absolute OverBuf;
  StarNum4Value: byte absolute StarNum4;
  Val3: byte absolute OvrFileMode;
  Val4: byte absolute FileMode;
  StarFlag23Value: byte absolute StarFlag23;
  StarFlag24Value: byte absolute StarFlag24;
  OverBufValue: byte absolute OverBuf;
  OverNumValue: byte absolute OverNum;
  OverFlagValue: byte absolute OverFlag;
  OverFlag2Value: byte absolute OverFlag2;
  Idx5: integer absolute OvrResult;
  Idx6: integer absolute OvrCodeList;
  Idx7: integer absolute PrefixSeg;
  BiosSeg: integer absolute Seg0040;                              { BIOS data area }
  OverNumIndex: integer absolute OverNum;
  OverNum2Index: integer absolute OverNum2;
  ExitAddress: longint absolute ExitProc;                         { Previous termination routine }
  StarLong11Count: longint absolute StarLong11;
  OverLongCount: longint absolute OverLong;
  OverLong2Count: longint absolute OverLong2;
  OverLong3Count: longint absolute OverLong3;
  OverLong4Count: longint absolute OverLong4;
  Branch: longint absolute OvrReadBuf;
  Addr: pointer absolute ExitProc;
  Addr2: pointer absolute OvrReadBuf;
  OverBufView: TStr60 absolute OverBuf;
  OverBufText: string absolute OverBuf;
  Num8: word absolute OvrResult;
  OverNum2Word: word absolute OverNum2;
{$F+}
{ Set overlay m. }
procedure SetOverlayM;
begin
  ExitAddress := OverLong2Count;
  Branch := OverLongCount;
  if (OverNumIndex<>0) then
  begin
    if (GetXmsDrv4(OverNumIndex)=0) then;
  end;
end;
{ Get overlay m. }
function GetOverlayM: longint;
var Idx8: integer;
  Total2: longint;
  Addr3: pointer;
begin
  Total2 := 0;
  Idx8 := Idx6;
  while (Idx8<>0) do
  begin
    Addr3 := ptr(((Idx8 + Idx7) + 16), 0);
    inc(Total2, (PDataView(Addr3)^.Num7 + 1));
    Idx8 := PDataView(Addr3)^.Idx2;
  end;
  GetOverlayM := Total2;
end;
{ Get overlay m. }
function GetOverlayM2(Arg: integer): integer;
var Addr4: pointer;
  Total3: longint absolute Addr4;
  Total2: longint;
  Addr5: pointer absolute Total2;
  Idx9: integer;
  Num9: word absolute Idx9;
  Addr6: pointer;
begin
  Addr6 := ptr(Arg, 0);
  if (PDataView(Addr6)^.Idx4=0) then
  begin
    Idx9 := OverLongView(Arg);
    if (Idx9=0) then
    begin
      PDataView(Addr6)^.Total := OverLong3Count;
      PDataView(Addr6)^.Idx4 := 1;
      Addr4 := ptr(PDataView(Addr6)^.Idx3, 0);
      Total2 := OverLong3Count;
      if odd(PDataView(Addr6)^.Val2) then
        inc(PDataView(Addr6)^.Idx);
      if (SetXmsDrv(PDataView(Addr6)^.Num7, 0, Total3, OverNumIndex, Total2)<>0) then
        Num9 := 65532
      else
        inc(OverLong3Count, PDataView(Addr6)^.Num7);
    end;
  end
  else
  begin
    Addr5 := ptr(PDataView(Addr6)^.Idx3, 0);
    Total3 := PDataView(Addr6)^.Total;
    Idx9 := SetXmsDrv(PDataView(Addr6)^.Num7, OverNumIndex, Total3, 0, Total2);
  end;
  GetOverlayM2 := Idx9;
end;
{ Install the service routine. }
procedure OverlayMCopyTextError;
var Total4: longint;
  Idx10: integer absolute Total4;
  Buf2: array[1..2] of byte;
  Val5: byte absolute Buf2;
  Num10: word;
  Val6: byte absolute Num10;
begin
  Idx5 := 0;
  Total4 := ((GetOverlayM + 1023) shr 10);
  if ((not GetXmsDrv) or ((GetXmsDrv2(Val5, Val6)<>0) or ((not (Num10>=Total4)) or (GetXmsDrv3(Idx10,
  OverNumValue)<>0)))) then
    Num8 := 65530
  else
  begin
    OverLong3Count := 0;
    OverLongCount := Branch;
    OverLong2Count := ExitAddress;
    Addr := @SetOverlayM;
    Addr2 := @GetOverlayM2;
  end;
end;
begin
  if ((pos('/SKIP ', OverBufText)=0) and (meml[BiosSeg: 240]=(-1413825858))) then
  begin
    write('Terminate might allready be loaded, load again (y/N) ');
    OverFlag2Value := ReadKeyChar;
    writeln;
    if (not (OverFlag2Value in [89, 121])) then
      halt(0);
  end;
  OverBufValue := 0;
  StarFlag24Value := 1;
  StarFlag23Value := 1;
  if (paramcount<>0) then
  begin
    for OverNum2Word := 1 to paramcount do
      OverBufView := OverBufText+paramstr(OverNum2Index)+' ';
    for OverNum2Word := 1 to OverBufValue do
      OverBufBuffer2[OverNum2Index] := upcase(OverBufBuffer2[OverNum2Index]);
    if (pos('?', OverBufText)<>0) then
      StarNum4Value := 1;
    if (pos('/F ', OverBufText)<>0) then
      OverFlagValue := 1
    else
      OverFlagValue := 0;
    if ((OverFlagValue<>0) or (pos('/DISK ', OverBufText)<>0)) then
    begin
      StarFlag24Value := 0;
      StarFlag23Value := 0;
    end;
    if (pos('/NOXMS ', OverBufText)<>0) then
      StarFlag23Value := 0;
  end;
  if (OverFlagValue=0) then
    write(#13#10'Loading Terminate -=> ');
  Val4 := 194;
  Val3 := 194;
  ovrinit(paramstr(0));
  if (Idx5<>0) then
  begin
    case Idx5 of
      -3:
      begin
        writeln('Not enough memory for overlayfile');
        halt(1);
      end;
      -4:
      begin
        writeln('Overlay IO error, diskerror ?');
        halt(1);
      end;
      -1:
      begin
        ovrinit(copy(paramstr(0), 1, (length(paramstr(0)) - 3))+'oVr');
        if (Idx5<>0) then
        begin
          writeln('Overlay error: ', Idx5);
          halt(1);
        end;
      end;
    end;
  end;
  if (StarFlag24Value<>0) then
  begin
    if (StarFlag23Value<>0) then
    begin
      StarFlag23Value := 0;
      OverlayMCopyTextError;
      if (Idx5=0) then
      begin
        writeln('XMS');
        StarFlag23Value := 1;
        StarFlag24Value := 0;
      end;
    end;
    if (StarFlag23Value=0) then
    begin
      StarFlag24Value := 0;
      ovrinitems;
      case Idx5 of
        -4:
        begin
          writeln('Overlay-fil I/O error');
          halt(1);
        end;
        -5:
          writeln('Disk, No XMS/EMS');
        -6:
          writeln('Disk, Need more XMS/EMS to load overlays');
        0:
        begin
          writeln('EMS');
          StarFlag24Value := 1;
        end;
      else
        writeln('Overlay error : ', Idx5);
        halt(0);
      end;
    end;
  end
  else
  begin
    if (pos('/F ', OverBufText)=0) then
      writeln('Disk, Forced');
  end;
  StarLong11Count := ovrgetbuf;
  if (pos('/BUF:', OverBufText)<>0) then
  begin
    val(copy(OverBufText, (pos('/BUF:', OverBufText) + 5), 3), OverLong4Count, OverNum2Index);
    if (OverNum2Index<>0) then
      val(copy(OverBufText, (pos('/BUF:', OverBufText) + 5), 2), OverLong4Count, OverNum2Index);
    if (OverLong4Count<16) then
      OverLong4Count := 16
    else
    begin
      if (OverLong4Count>128) then
        OverLong4Count := 128;
    end;
    OverLong4Count := (OverLong4Count * 1024);
    if (OverLong4Count>0) then
    begin
      ovrsetbuf((StarLong11Count + OverLong4Count));
      writeln('Overlay buffer increased from ', (StarLong11Count div 1024), ' kb to ', (ovrgetbuf div 1024), ' kb');
    end;
  end
  else
  begin
    if (memavail>200000) then
      ovrsetbuf((StarLong11Count + 80000))
    else
    begin
      if (memavail>100000) then
        ovrsetbuf((StarLong11Count + 30000))
      else
      begin
        if (memavail>50000) then
          ovrsetbuf((StarLong11Count + 20000))
        else
        begin
          if (memavail>30000) then
            ovrsetbuf((StarLong11Count + 8192))
          else
            writeln('WARNING! Low on memory, overlay buffer not increased by default');
        end;
      end;
    end;
  end;
end.
