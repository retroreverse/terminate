{ Text/TIFF/PCX to fax conversion. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FaxConv;
interface
uses Imports;
function RunFaxConv(Arg: TStr79): boolean;
function FaxConvCopyText(Arg: string): string;
function GetFaxConvFile(Arg: byte): string;
function FaxConvCheckStatusLine(Arg3: pointer; Arg4: word; Arg: word): boolean;
function GetFaxConv(Arg: TStr79): byte;
function RunFaxConv2(Arg2: TStr79; Arg11: byte; var Arg4; Arg: byte): boolean;
function FaxConvWriteText(Arg5: word; Arg10: word; Arg2: word; Arg11: word; Arg3: word; Arg: TByteArray16): boolean;
function ShowFaxConvError(Arg5: byte; Arg10: byte; Arg11: TStr79; Arg4: TStr79; Arg: byte): byte;
implementation

{ Read a block from Temp3. }
function RunFaxConv(Arg: TStr79): boolean;
var
  Temp: TByteArray128;  { temp }
  Temp2: TByteArray64;  { temp2 }
  Temp3: TFields absolute Temp;

  { Return TItems(Arg12)=FaxCArea11. }
  function FaxConvReadBlock(var Arg12): boolean;

  begin
    FaxConvReadBlock := TItems(Arg12)=FaxCArea11;
  end;


begin
  RunFaxConv := false;
  if GetFileLock(Arg)=1 then begin
    UpdateFileLock3(Arg);
  end;
  assign(Temp3, Arg);                                                 { Associate the file with its DOS name. }
  reset(Temp3, 1);
  if ioresult<>0 then begin
    exit;
  end;
  blockread(Temp3, Temp2, 64);
  close(Temp3);
  if ioresult<>0 then begin
    exit;
  end;
  if not FaxConvReadBlock(Temp2) then begin
    exit;
  end;
  RunFaxConv := true;
end;


{ Update Arg. }
function FaxConvCopyText(Arg: string): string;
var
  Value: byte;

begin
  Arg := ApmiApmoGetApmiApmo6(Arg);
  Value := pos('.', Arg);                                             { Locate the text in the string. }
  if Value>0 then begin
    Arg := copy(Arg, 1, Value-1);
  end;
  FaxConvCopyText := Arg;
end;


{ Dispatch on Arg. }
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
      GetFaxConvFile := '(Windows BMP file  )';
    end;
    6: begin
      GetFaxConvFile := '(Terminate FAX file)';
    end;
  end;
end;


{ Write "Processing line :". }
function FaxConvCheckStatusLine(Arg3: pointer; Arg4: word; Arg: word): boolean;
var
  Temp4: TByteArray1;  { temp4 }
  Temp5: longint;  { argument to SetApFax2 }
  Temp6: integer;  { argument to SetApFax2 }

begin
  SetApFax2(Arg3, Temp5, Temp6);
  if PortStatus mod 10000=9972 then begin
    {$I+}write(StdOutput, #8#8#8#8#8'('+ClearApmiApmo(GetApmiApmo(word(PByte(PPointer(Arg3)^)^)), 32, 3)+')'); {$I-}
  end else begin
    {$I+}write(StdOutput, #13'Processing line : ', Temp5: 4, ' of page ', Temp6: 4); {$I-}
  end;
  if GetScreSave then begin
    FaxConvCheckStatusLine := ScreSaveGetScreSave=27;
  end else begin
    FaxConvCheckStatusLine := false;
  end;
end;


{ Call FSplit and compute the return value. }
function GetFaxConv(Arg: TStr79): byte;
var
  Temp7: TByteArray68;  { argument to FSplit }
  Temp8: TByteArray10;  { argument to FSplit }
  Addr: TStr5;  { argument to FSplit }

begin
  FSplit(Arg, Temp7, Temp8, Addr);                                    { Separate the drive, path, name and extension. }
  if Addr='.PCX' then begin
    GetFaxConv := 2;
  end else if Addr='.DCX' then begin
    GetFaxConv := 3;
  end else if Addr='.TIF' then begin
    GetFaxConv := 4;
  end else if Addr='.BMP' then begin
    GetFaxConv := 5;
  end else begin
    GetFaxConv := 1;
  end;
end;


{ Write "Loading HP font" and other text. }
function RunFaxConv2(Arg2: TStr79; Arg11: byte; var Arg4; Arg: byte): boolean;
var
  Flag: boolean;  { boolean for RunFaxConv2 }
  Temp9: TByteArray1;  { temp9 }
  Total: longint;  { total }
  Value2: byte;

  { Write "Conversion complete" and other text. }
  procedure ShowFaxConvFile;

  begin
    {$I+}writeln(StdOutput, chr(10)); {$I-}
    case PortStatus of
      0: begin
        {$I+}writeln(StdOutput, 'Conversion complete'); {$I-}
        RunFaxConv2 := true;
      end;
      9976: begin
        {$I+}writeln(StdOutput, 'Input file is bad or uses an unsupported feature'); {$I-}
      end;
    else
      {$I+}writeln(StdOutput, 'Error: ', RunApMisc(PortStatus)); {$I-}
    end;
    case Value2 of
      2: begin
        FreeApFax5(Total);
      end;
      3: begin
        FreeApFax6(Total);
      end;
      4: begin
        FreeApFax7(Total);
      end;
      5: begin
        ApFaxUpdateApFax92(Total);
      end;
    else
      FreeApFax3(Total);
    end;
    if (Arg11<>0) or (PortStatus<>0) then begin
      LastKey := ScreSaveGetScreSave;                                 { Check the keyboard input. }
    end;
    CloseWindow;
  end;


begin
  RunFaxConv2 := false;
  OpenWindow(CentreCol-38, 2, char(CentreCol+39), char(13), UserArea26, UserArea28, 3, 1, UserArea27, ' Converting ');
  UpdateOpCrt9(CentreCol-36, 3, CentreCol+38, 12);
  {$I+}writeln(StdOutput); {$I-}
  Value2 := GetFaxConv(Arg2);
  case Value2 of
    2: begin
      ApFaxSetStatus6(Total);
    end;
    3: begin
      ApFaxSetStatus7(Total);
    end;
    4: begin
      ApFaxSetStatus8(Total);
    end;
    5: begin
      ApFaxClearApFax18(Total);
    end;
  else
    ApFaxSetStatus3(Total);
  end;
  if PortStatus<>0 then begin
    CloseWindow;
  end else begin
    if Arg<>0 then begin
      SetApFax3(pointer(Total), FaxVArea18);
    end else begin
      SetApFax3(pointer(Total), ApmiApmoGetApmiApmo8(Arg2));
    end;
    SetApFax(pointer(Total), @FaxConvCheckStatusLine);
    SetApFax7(pointer(Total), FaxVArea11);
    SetApFax5(pointer(Total), FaxVArea13, FaxVArea12);
    SetApFax8(pointer(Total), FaxCArea23);
    SetApFax4(pointer(Total), FaxRArea22);
    if Value2=1 then begin
      FaxCArea12 := FaxCArea28+PbSeArea401;
      Flag := true;
      if PbSeArea402<>0 then begin
        {$I+}write(StdOutput, 'Loading HP font '+FaxCArea28+PbSeArea402Text+'        '); {$I-}
        if RunApFax6(pointer(Total), FaxCArea28+PbSeArea402Text, FaxCArea23) then begin
          {$I+}writeln(StdOutput); {$I-}
          Flag := false;
        end else begin
          {$I+}writeln(StdOutput, #13#10'Skipped, HP-font uses an unsupported feature'); {$I-}
          Flag := true;
        end;
      end;
      if Flag then begin
        {$I+}write(StdOutput, 'Loading font '+FaxCArea12+' '); {$I-}
        if FaxCArea23<>0 then begin
          {$I+}writeln(StdOutput, '(Fine)'); {$I-}
        end else begin
          {$I+}writeln(StdOutput, '(Normal)'); {$I-}
        end;
        Flag := ApFaxReadBlock(pointer(Total), 48, boolean(FaxCArea23));
        if not Flag then begin
          {$I+}writeln(StdOutput, 'Could not load font'); {$I-}
          ShowFaxConvFile;
          exit;
        end;
      end;
    end;
    {$I+}writeln(StdOutput, 'Input file : '+GetFaxConvFile(Value2)+' '+Arg2); {$I-}
    if Arg<>0 then begin
      TStr79(Arg4) := FaxVArea18+ApmiApmoGetApmiApmo4(ApmiApmoGetApmiApmo6(Arg2), FaxRArea10);
    end else begin
      TStr79(Arg4) := ApmiApmoGetApmiApmo9(ApmiApmoGetApmiApmo8(Arg2))+ApmiApmoGetApmiApmo4(ApmiApmoGetApmiApmo6(Arg2),
  FaxRArea10);
    end;
    {$I+}writeln(StdOutput, 'Output file: '+GetFaxConvFile(6)+' '+TStr79(Arg4)); {$I-}
    case Value2 of
      2, 3: begin
        if Value2=2 then begin
          ApFaxRemoveFile2(pointer(Total), Arg2);
        end else begin
          ApFaxReadBlock11(pointer(Total), Arg2);
        end;
      end;
      4: begin
        RunApFax11(pointer(Total), Arg2);
      end;
      5: begin
        ApFaxCloseClose12(pointer(Total), Arg2);
      end;
    else
      ApFaxRemoveFile(pointer(Total), Arg2);
    end;
    ShowFaxConvFile;
  end;
end;


{ Set the result to ScreSaveGetScreSave=27 or false. }
function FaxConvWriteText(Arg5: word; Arg10: word; Arg2: word; Arg11: word; Arg3: word; Arg: TByteArray16): boolean;

begin
  if GetScreSave then begin
    FaxConvWriteText := ScreSaveGetScreSave=27;
  end else begin
    FaxConvWriteText := false;
    inc(CallArea4);
    if CallArea4 mod 10=0 then begin
      {$I+}write(StdOutput, #8#8#8#8#8, CallArea4: 5); {$I-}
    end;
  end;
end;


{ Write "Error initializing unpacker" and other text. }
function ShowFaxConvError(Arg5: byte; Arg10: byte; Arg11: TStr79; Arg4: TStr79; Arg: byte): byte;
var
  Addr: pointer;  { argument to RunApFax13 }
  Temp10: TStr79;  { ApmiApmoGetApmiApmo9 result }
  Num: word;
  ArgView: byte absolute Arg4;

begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-38, 3, char(CentreCol+39), char(7), UserArea26, UserArea28, 3, 1, UserArea27, ' Converting ');
  UpdateOpCrt9(CentreCol-36, 4, CentreCol+38, 6);
  if ArgView<>0 then begin
    Temp10 := Arg4;
  end else if Arg<>0 then begin
    Temp10 := FaxVArea18+FaxConvCopyText(Arg11);
  end else begin
    Temp10 := ApmiApmoGetApmiApmo9(ApmiApmoGetApmiApmo8(Arg11))+FaxConvCopyText(Arg11);
  end;
  if Arg5<>0 then begin
    Temp10 := Temp10+'.DCX';
  end else begin
    Temp10 := Temp10+'.PCX';
  end;
  if Arg5<>0 then begin
    RunApFax13(Addr);
  end else begin
    ApFaxSetStatus15(Addr);
  end;
  if Addr=nil then begin
    {$I+}writeln(StdOutput, 'Error initializing unpacker'); {$I-}
    ScreSaveGetScreSave;
    CloseWindow;
  end else begin
    if Arg10<>0 then begin
      SetApFax12(pointer(PFields2(Addr)^.f), 1);
    end;
    {$I+}write(StdOutput, #13#10'Converting raster line:    '); {$I-}
    SetApFax13(pointer(PFields2(Addr)^.f), @FaxConvWriteText);
    CallArea4 := 0;
    if Arg5<>0 then begin
      ApFaxWriteBlock8(Addr, Arg11, Temp10);
    end else begin
      ApFaxAssignFile3(Addr, Arg11, Temp10);
    end;
    if PortStatus<>0 then begin
      {$I+}writeln(StdOutput, #13#10'Decompress error ', RunApMisc(Num)); {$I-}
    end;
    if Arg5<>0 then begin
      RunApFax14(Addr);
    end else begin
      FreeApFax11(Addr);
    end;
    CloseWindow;
  end;
end;

end.
