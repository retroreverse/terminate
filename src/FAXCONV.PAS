{ Text/TIFF/PCX to fax conversion. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FaxConv;
interface
uses TTypes;
function RunFaxConv(Arg: TStr79): byte;
function FaxConvCopyText(Arg: string): string;
function GetFaxConv(Arg: TStr79): byte;
function RunFaxConv2(Arg: TStr79; Arg2: byte; var Arg3; Arg4: byte): byte;
function ShowFaxConvError(Arg: byte; Arg2: byte; Arg3: TStr79; Arg4: byte): byte;
function FaxConvCheckStatusLine(Arg: pointer; Arg2: word; Arg3: word): byte;
function FaxConvWriteText(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: TByteArray16): byte;
function GetFaxConvFile(Arg: byte): string;
implementation
uses Dos, Overlay, TermCnst, TermVars, FileLock, ApFax, KeyInput, Windows, ApMisc, StrCase, OpCrt;
var
  FaxSignatureView: TCharArray6 absolute FaxSignature;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  FaxSFlag10Text: string absolute FaxSFlag10;
{ Run fax conv. }
function RunFaxConv(Arg: TStr79): byte;
var
  Buf190: array[1..128] of byte;
  Temp: file absolute Buf190;
  Buf191: array[1..64] of byte;
  Val: byte absolute Buf191;
  { Read the next block. }
  function FaxConvReadBlock(var Temp2): byte;
  begin
    FaxConvReadBlock := byte(TCharArray6(Temp2)=FaxSignatureView);
  end;
begin
  RunFaxConv := 0;
  if InitFileLock(Arg)=1 then begin
    SetFileLock(Arg);
  end;
  assign(Temp, Arg);
  reset(Temp, 1);
  if ioresult<>0 then begin
    exit;
  end;
  blockread(Temp, Val, 64);
  close(Temp);
  if ioresult<>0 then begin
    exit;
  end;
  if FaxConvReadBlock(Val)=0 then begin
    exit;
  end;
  RunFaxConv := 1;
end;
{ Locate the text in the string. }
function FaxConvCopyText(Arg: string): string;
var
  Val2: byte;
  Val3: byte absolute Val2;
begin
  Arg := StrCaseCopyText3(Arg);
  Val3 := pos('.', Arg);
  if Val3>0 then begin
    Arg := copy(Arg, 1, Val3 - 1);
  end;
  FaxConvCopyText := Arg;
end;
{ Get fax conv file. }
function GetFaxConvFile(Arg: byte): string;
begin
  case Arg of
    1: begin
      GetFaxConvFile := '(DOS text file     )';
    end;
    2: begin
      GetFaxConvFile := '(PCX graphics file )';
    end;
    3: begin
      GetFaxConvFile := '(DCX graphics file )';
    end;
    4: begin
      GetFaxConvFile := '(TIFF graphics file)';
    end;
    5: begin
      GetFaxConvFile := '(Terminate FAX file)';
    end;
  end;
end;
{ Check the result of the port operation. }
function FaxConvCheckStatusLine(Arg: pointer; Arg2: word; Arg3: word): byte;
var
  Buf192: array[1..5] of byte;
  Val4: byte absolute Buf192;
  Temp3: longint absolute Buf192;
  Buf193: array[1..2] of byte;
  Val5: byte absolute Buf193;
  Temp4: integer absolute Buf193;
begin
  SetApFax2(Arg, Val4, Val5);
  if (PortStatus mod 10000)=9972 then begin
    {$I+}write(output, #8#8#8#8#8'('+StrCaseClearBuffer(StrCaseFormatNumber(POctetAt03(PLongAt0(longint(Arg))^)^), 32, 3)+
  ')'); {$I-}
  end else begin
    {$I+}write(output, #13'Processing line : ', Temp3: 4, ' of page ', Temp4: 4); {$I-}
  end;
  if KeyReady<>0 then begin
    FaxConvCheckStatusLine := byte(ReadKeyChar=27);
  end else begin
    FaxConvCheckStatusLine := 0;
  end;
end;
{ Get fax conv. }
function GetFaxConv(Arg: TStr79): byte;
var
  Buf194: array[1..68] of byte;
  Temp5: TStr67 absolute Buf194;
  Buf195: array[1..10] of byte;
  Temp6: TStr8 absolute Buf195;
  Buf196: array[1..6] of byte;
  Temp7: string absolute Buf196;
  Temp8: TStr4 absolute Buf196;
begin
  fsplit(Arg, Temp5, Temp6, Temp8);
  if Temp7='.PCX' then begin
    GetFaxConv := 2;
  end else begin
    if Temp7='.DCX' then begin
      GetFaxConv := 3;
    end else begin
      if Temp7='.TIF' then begin
        GetFaxConv := 4;
      end else begin
        GetFaxConv := 1;
      end;
    end;
  end;
end;
{ Run fax conv. }
function RunFaxConv2(Arg: TStr79; Arg2: byte; var Arg3; Arg4: byte): byte;
var
  Val6: byte;
  Val7: byte absolute Val6;
  Buf197: array[1..5] of byte;
  Val8: byte absolute Buf197;
  Addr: pointer absolute Buf197;
  Val9: byte;
  Val10: byte absolute Val9;
  { Window for Converting. }
  procedure ShowFaxConvFile;
  begin
    {$I+}writeln(output, chr(10)); {$I-}
    case PortStatus of
      0: begin
        {$I+}writeln(output, 'Conversion complete'); {$I-}
        RunFaxConv2 := 1;
      end;
      9976: begin
        {$I+}writeln(output, 'Input file is bad or uses an unsupported feature'); {$I-}
      end;
      else begin
        {$I+}writeln(output, 'Error ', RunApMisc(PortStatus), ' converting file'); {$I-}
      end;
    end;
    case Val10 of
      2: begin
        FreeApFax5(Val8);
      end;
      3: begin
        FreeApFax5(Val8);
      end;
      4: begin
        FreeApFax7(Val8);
      end;
      else begin
        FreeApFax3(Val8);
      end;
    end;
    if (Arg2<>0) or (PortStatus<>0) then begin
      LastKey := ReadKeyCode;
    end;
    CloseWindow;
  end;
begin
  RunFaxConv2 := 0;
  OpenWindow(CentreCol - 38, 2, CentreCol + 39, 13, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Converting ');
  {$I+}writeln(output); {$I-}
  Val10 := GetFaxConv(Arg);
  case Val10 of
    2: begin
      ApFaxSetStatus6(Val8);
    end;
    3: begin
      ApFaxSetStatus7(Val8);
    end;
    4: begin
      ApFaxSetStatus8(Val8);
    end;
    else begin
      ApFaxSetStatus3(Val8);
    end;
  end;
  if PortStatus<>0 then begin
    CloseWindow;
  end else begin
    if Arg4<>0 then begin
      SetApFax3(Addr, FaxSArea4);
    end else begin
      SetApFax3(Addr, StrCaseCopyText5(Arg));
    end;
    SetApFax(Addr, @FaxConvCheckStatusLine);
    SetApFax7(Addr, FaxSFlag6);
    SetApFax5(Addr, FaxSNum3, FaxSFlag7);
    SetApFax8(Addr, FaxCFlag);
    SetApFax4(Addr, FaxRArea3);
    if Val10=1 then begin
      FaxCArea := FaxCArea5+InfoArea190;
      Val7 := 1;
      if FaxSFlag10<>0 then begin
        {$I+}write(output, 'Loading HP font '+FaxCArea5+FaxSFlag10Text+'        '); {$I-}
        if RunApFax6(Addr, FaxCArea5+FaxSFlag10Text, FaxCFlag)<>0 then begin
          {$I+}writeln(output); {$I-}
          Val7 := 0;
        end else begin
          {$I+}writeln(output, #13#10'Skipped, HP-font uses an unsupported feature'); {$I-}
          Val7 := 1;
        end;
      end;
      if Val7<>0 then begin
        {$I+}write(output, 'Loading font '+FaxCArea+' '); {$I-}
        if FaxCFlag<>0 then begin
          {$I+}writeln(output, '(Fine)'); {$I-}
        end else begin
          {$I+}writeln(output, '(Normal)'); {$I-}
        end;
        Val7 := ApFaxReadBlock(Addr, 48, FaxCFlag);
        if Val7=0 then begin
          {$I+}writeln(output, 'Could not load font'); {$I-}
          ShowFaxConvFile;
          exit;
        end;
      end;
    end;
    {$I+}writeln(output, 'Input file : '+GetFaxConvFile(Val10)+' '+Arg); {$I-}
    if Arg4<>0 then begin
      TStr79(Arg3) := FaxSArea4+RunApFax3(StrCaseCopyText3(Arg), FaxRArea);
    end else begin
      TStr79(Arg3) := GetStrCase(StrCaseCopyText5(Arg))+RunApFax3(StrCaseCopyText3(Arg), FaxRArea);
    end;
    {$I+}writeln(output, 'Output file: '+GetFaxConvFile(5)+' '+string(Arg3)); {$I-}
    case Val10 of
      2, 3: begin
        if Val10=2 then begin
          ApFaxRemoveFile2(Addr, Arg);
        end else begin
          ApFaxReadBlock11(Addr, Arg);
        end;
      end;
      4: begin
        RunApFax11(Addr, Arg);
      end;
      else begin
        ApFaxRemoveFile(Addr, Arg);
      end;
    end;
    ShowFaxConvFile;
  end;
end;
{ Fax conv write text. }
function FaxConvWriteText(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: TByteArray16): byte;
var
  Val11: byte;
  Val12: byte absolute Val11;
begin
  if KeyReady<>0 then begin
    Val12 := ReadKeyChar;
    if Val12=0 then begin
      Val12 := ReadKeyChar;
    end else begin
      FaxConvWriteText := byte(Val12=27);
    end;
  end else begin
    FaxConvWriteText := 0;
    inc(FileNum19);
    if (FileNum19 mod 10)=0 then begin
      {$I+}write(output, #8#8#8#8#8, FileNum19: 5); {$I-}
    end;
  end;
end;
{ Window for Converting. }
function ShowFaxConvError(Arg: byte; Arg2: byte; Arg3: TStr79; Arg4: byte): byte;
var
  Buf198: array[1..4] of byte;
  Val13: byte absolute Buf198;
  Total8: longint absolute Buf198;
  Addr2: pointer absolute Buf198;
  Buf196: array[1..80] of byte;
  Temp9: TStr79 absolute Buf196;
  Buf199: array[1..2] of byte;
  Num6: word absolute Buf199;
begin
  OpenWindow(CentreCol - 38, 3, CentreCol + 39, 7, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Converting ');
  if Arg4<>0 then begin
    Temp9 := FaxSArea4+FaxConvCopyText(Arg3);
  end else begin
    Temp9 := GetStrCase(StrCaseCopyText5(Arg3))+FaxConvCopyText(Arg3);
  end;
  if Arg<>0 then begin
    Temp9 := Temp9+'.DCX';
  end else begin
    Temp9 := Temp9+'.PCX';
  end;
  if Arg<>0 then begin
    RunApFax13(Val13);
  end else begin
    ApFaxSetStatus15(Val13);
  end;
  if Total8=0 then begin
    {$I+}writeln(output, 'Error initializing unpacker'); {$I-}
    ReadKeyCode;
    CloseWindow;
  end else begin
    if Arg2<>0 then begin
      SetApFax12(PPointerAt4(Total8)^.v, 1);
    end;
    {$I+}write(output, #13#10'converting raster line:    '); {$I-}
    SetApFax13(PPointerAt4(Total8)^.v, @FaxConvWriteText);
    FileNum19 := 0;
    if Arg<>0 then begin
      ApFaxWriteBlock8(Addr2, Arg3, Temp9);
    end else begin
      ApFaxAssignFile3(Addr2, Arg3, Temp9);
    end;
    if PortStatus<>0 then begin
      {$I+}writeln(output, #13#10'Decompress error ', RunApMisc(Num6)); {$I-}
    end;
    if Arg<>0 then begin
      RunApFax14(Val13);
    end else begin
      FreeApFax11(Val13);
    end;
    CloseWindow;
  end;
end;
end.
