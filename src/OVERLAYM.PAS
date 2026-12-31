{ Initialisation. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit OverlayM;
interface
uses Imports;
procedure SetOverlayM;
function GetOverlayM: longint;
function GetOverlayM2(Arg2: word): word;
procedure OverlayMUpdateOverlayM;
procedure OverlayMCopyTextError;
implementation

{ Update ExitAddress, OverArea15. }
procedure SetOverlayM;

begin
  ExitAddress := OverArea9;
  OverArea15 := OverArea8;
  if OverArea7<>0 then begin
    if not GetXmsDrv4(OverArea7) then begin
    end;
  end;
end;


{ Update Total, Temp, Addr. }
function GetOverlayM: longint;
var
  Temp: word;  { PFields2 result }
  Total: longint;  { total }
  Addr: pointer;  { argument to PFields }

begin
  Total := 0;
  Temp := OverArea3;
  while Temp<>0 do begin
    Addr := ptr(Temp+ExecArea23+16, 0);
    inc(Total, PFields(Addr)^.f+1);
    Temp := PFields2(Addr)^.f;
  end;
  GetOverlayM := Total;
end;


{ Update Addr2, Temp, Total and call PFields3. }
function GetOverlayM2(Arg2: word): word;
var
  Temp: longint;  { PFields4 result }
  Total: longint;  { total }
  Num: word;
  Addr2: pointer;  { argument to PFields3 }

begin
  Addr2 := ptr(Arg2, 0);
  if PFields3(Addr2)^.f=0 then begin
    Num := OverArea8View(Arg2);
    if Num=0 then begin
      PFields4(Addr2)^.f := OverArea10;
      PFields3(Addr2)^.f := 1;
      Temp := longint(ptr(PFields5(Addr2)^.f, 0));
      Total := OverArea10;
      if odd(PFields6(Addr2)^.f) then begin
        inc(PFields(Addr2)^.f);
      end;
      if XmsDrvGetXmsDrv5(PFields(Addr2)^.f, 0, Temp, OverArea7, Total) then begin
        Num := 65532;
      end else begin
        inc(OverArea10, PFields(Addr2)^.f);
      end;
    end;
  end else begin
    Total := longint(ptr(PFields5(Addr2)^.f, 0));
    Temp := PFields4(Addr2)^.f;
    Num := byte(XmsDrvGetXmsDrv5(PFields(Addr2)^.f, OverArea7, Temp, 0, Total));
  end;
  GetOverlayM2 := Num;
end;


{ Update OverArea, Total2, OverArea10. }
procedure OverlayMUpdateOverlayM;
var
  Total2: longint;  { total2 }
  Temp: TByteArray2;  { argument to GetXmsDrv2 }
  Num2: word;
  Num3: word absolute Total2;

begin
  OverArea := 0;
  Total2 := (GetOverlayM+1023) shr 10;
  if not GetXmsDrv or (GetXmsDrv2(Temp, Num2) or (not (Num2>=Total2) or GetXmsDrv3(Num3, OverArea7))) then begin
    OverArea := -6;
  end else begin
    OverArea10 := 0;
    OverArea8 := OverArea15;
    OverArea9 := ExitAddress;
    ExitAddress := longint(@SetOverlayM);
    OverArea15 := longint(@GetOverlayM2);
  end;
end;


{ Write "Terminate might already be loaded, load again (y/N)" and other text. }
procedure OverlayMCopyTextError;

begin
  StarArea49 := 0;
  OverArea5 := 1;
  OverArea4 := 1;
  if (paramcount<>0) or (meml[64: $F0]=(-1413825858)) then begin
    for OverArea11 := 1 to paramcount do begin
      StarArea49View2 := StarArea49View2+paramstr(OverArea11)+' ';
    end;
    for OverArea11 := 1 to StarArea49 do begin
      { Convert the character to upper case. }
      StarArea49View[OverArea11] := upcase(StarArea49View[OverArea11]);
    end;
    if (pos('/SKIP ', StarArea49View2)=0) and ((pos('/F ', StarArea49View2)=0) and ((pos('/USER ',
    StarArea49View2)=0) and (meml[64: $F0]=(-1413825858)))) then begin
      write(StdOutput, 'Terminate might already be loaded, load again (y/N) ');
      OverArea14 := lo(UpdateOpCrt3);
      writeln(StdOutput);
      if not (OverArea14 in [89, 121]) then begin
        halt;
      end;
    end;
    if pos('?', StarArea49View2)<>0 then begin                        { Locate the text in the string. }
      DgroArea339 := 1;
    end;
    if pos('/F ', StarArea49View2)<>0 then begin
      OverArea13 := 1;
    end else begin
      OverArea13 := 0;
    end;
    if (OverArea13<>0) or ((pos('/DISK ', StarArea49View2)<>0) or ((pos('/CONVERT ', StarArea49View2)<>0) or (pos(
    '/PRINT ', StarArea49View2)<>0))) then begin
      OverArea5 := 0;
      OverArea4 := 0;
    end;
    if pos('/NOXMS ', StarArea49View2)<>0 then begin                  { Locate the text in the string. }
      OverArea4 := 0;
    end;
  end;
  if OverArea13=0 then begin
    writeln(StdOutput, #13#10'þ Terminate, Copyright 1992,97 by Strathrory Systems Ltd., All Rights Reserved.');
    write(StdOutput, 'þ Loading Terminate -=> ');
  end;
  FaxArea12 := chr(194);
  OverArea2 := 192;
  UpdateOverRtl(paramstr(0));
  if OverArea<>0 then begin
    case OverArea of
      -3: begin
        writeln(StdOutput, 'Not enough memory for overlayfile');      { Finish the output line. }
        halt(254);
      end;
      -4: begin
        writeln(StdOutput, 'Overlay IO error, diskerror ?');
        halt(254);
      end;
      -1: begin
        UpdateOverRtl(copy(paramstr(0), 1, length(paramstr(0))-3)+'OVR');
        if OverArea<>0 then begin
          writeln(StdOutput, 'Overlay error: ', OverArea);            { Finish the output line. }
          halt(254);
        end;
      end;
    end;
  end;
  if OverArea5<>0 then begin
    if OverArea4<>0 then begin
      OverArea4 := 0;
      OverlayMUpdateOverlayM;
      if OverArea=0 then begin
        writeln(StdOutput, 'XMS');                                    { Finish the output line. }
        OverArea4 := 1;
        OverArea5 := 0;
      end;
    end;
    if OverArea4=0 then begin
      OverArea5 := 0;
      UpdateOverRtl2;
      case OverArea of
        -4: begin
          writeln(StdOutput, 'Overlay-fil I/O error');                { Finish the output line. }
          halt(254);
        end;
        -5: begin
          writeln(StdOutput, 'Disk, No XMS/EMS');
        end;
        -6: begin
          writeln(StdOutput, 'Disk, Need more XMS/EMS to load overlays');
        end;
        0: begin
          writeln(StdOutput, 'EMS');                                  { Finish the output line. }
          OverArea5 := 1;
        end;
      else
        writeln(StdOutput, 'Overlay error : ', OverArea);
        halt(254);
      end;
    end;
  end else if pos('/F ', StarArea49View2)=0 then begin
    writeln(StdOutput, 'Disk, Forced');
  end;
  OverArea6 := GetOverRtl;
  if pos('/BUF:', StarArea49View2)<>0 then begin                      { Locate the text in the string. }
    val(copy(StarArea49View2, pos('/BUF:', StarArea49View2)+5, 3), OverArea12, OverArea11);
    if OverArea11<>0 then begin
      val(copy(StarArea49View2, pos('/BUF:', StarArea49View2)+5, 2), OverArea12, OverArea11);
    end;
    if OverArea12<16 then begin
      OverArea12 := 16;
    end else if OverArea12>128 then begin
      OverArea12 := 128;
    end;
    OverArea12 := OverArea12*1024;
    if OverArea12>0 then begin
      UpdateOverRtl3(OverArea6+OverArea12);
      { Finish the output line. }
      writeln(StdOutput, 'Overlay buffer increased from ', OverArea6 div 1024, ' kb to ', GetOverRtl div 1024, ' kb');
    end;
  end else if memavail>200000 then begin
    UpdateOverRtl3(OverArea6+65356);
  end else if memavail>100000 then begin
    UpdateOverRtl3(OverArea6+40000);
  end else if memavail>50000 then begin
    UpdateOverRtl3(OverArea6+20000);
  end else if memavail>30000 then begin
    UpdateOverRtl3(OverArea6+8192);
  end else begin
    { Finish the output line. }
    writeln(StdOutput, 'WARNING! Low on memory, overlay buffer not increased by default');
  end;
end;

end.
