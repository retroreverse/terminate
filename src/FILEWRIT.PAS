{ File output. }
{$G+,A+}
unit FileWrit;
interface
uses TTypes, TermVars, Dos, TermCnst, AsynPro9, ClosFile, ApFax, ColoSele, DosUti27, StriHelp, OpCrt;
type
  PPointer = ^Pointer;
  PByte = ^Byte;
  TFields = record x: array[1..4] of Byte; v: Pointer end;
  PFields = ^TFields;
var
  FaxSignatureView: TCharArray6 absolute FaxSignature;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  FileArea85Value: Byte absolute FileArea85;
function GetFileWrit(Arg: TStr79): Byte;
function FileWritGetFileWrit(Arg: String): String;
function FileWritGetFile(Arg: Byte): String;
function FileWritWriteWrite(Arg2: Pointer; Arg3: Word; Arg: Word): Byte;
function FileWritGetFileWrit2(Arg: TStr79): Byte;
function FileWritGetFileWrit3(Arg4: TStr79; Arg5: Word; var Arg3; Arg: Byte): Byte;
function FileWritWriteWrite2(Arg6: Word; Arg7: Word; Arg4: Word; Arg5: Word; Arg2: Word; Arg: TByteArray16): Byte;
function FileWritWriteError(Arg6: Byte; Arg7: Byte; Arg5: TStr79; Arg3: TStr79; Arg: Byte): Byte;
implementation

{$F+}
function GetFileWrit(Arg: TStr79): Byte;
var
  Temp: TFile;
  Temp2: TByteArray64;
  Value: Byte absolute Temp2;
  {$F+}
  function FileWritSetReset(var InnerArg): Byte;
  var
    Temp3: TByteArray1;
  begin
    FileWritSetReset := Ord(TCharArray6(InnerArg)=FaxSignatureView);
  end;

begin
  GetFileWrit := 0;
  if ClosFileSetReset(Arg) = 1 then
  begin
    ClosFileSetClose(Arg);
  end;
  Assign(Temp, Arg);                                                  { Associate the file with its DOS name. }
  Reset(Temp, 1);
  if IOResult <> 0 then
  begin
    Exit;
  end;
  BlockRead(Temp, Value, 64);
  Close(Temp);
  if IOResult <> 0 then
  begin
    Exit;
  end;
  if FileWritSetReset(Value) = 0 then
  begin
    Exit;
  end;
  GetFileWrit := 1;
end;

{$F+}
function FileWritGetFileWrit(Arg: String): String;
var
  Value2: Byte;
  Temp4: TByteArray1;
begin
  Arg := StriHelpGetStriHelp5(Arg);
  Value2 := Pos('.', Arg);                                            { Locate the text in the string. }
  if Value2 > 0 then
  begin
    Arg := Copy(Arg, 1, Value2 - 1);
  end;
  FileWritGetFileWrit := Arg;
end;

{$F+}
function FileWritGetFile(Arg: Byte): String;
begin
  case Arg of
    1:
      begin
        FileWritGetFile := '(DOS text file     )';
      end;
    2:
      begin
        FileWritGetFile := '(PCX graphics file )';
      end;
    3:
      begin
        FileWritGetFile := '(DCX graphics file )';
      end;
    4:
      begin
        FileWritGetFile := '(TIFF graphics file)';
      end;
    5:
      begin
        FileWritGetFile := '(Terminate FAX file)';
      end;
  end;
end;

{$F+}
function FileWritWriteWrite(Arg2: Pointer; Arg3: Word; Arg: Word): Byte;
var
  Temp5: TByteArray5;
  Temp6: Integer;
  Value3: Byte absolute Temp5;
  Value4: Byte absolute Temp6;
  Temp7: Longint absolute Temp5;
begin
  ApFaxUpdateApFax55(Arg2, Value3, Value4);
  if AsynPro9GetAsynPro95 mod 10000 = 9972 then
  begin
    {$I+}Write(#8#8#8#8#8'('+ClearStriHelp(GetStriHelp(PByte(PPointer(Arg2)^)^), 32, 3)+')');
  end
  else
  begin
    { Send the next part of the output. }
    Write(#13'Processing line : ', Temp7: 4, ' of page ', Temp6: 4);
  end;
  if KeyReady <> 0 then
  begin
    FileWritWriteWrite := Ord(OpCrtGetOpCrt9 = 27);
  end
  else
  begin
    FileWritWriteWrite := 0;
  end;
end;

{$F+}
function FileWritGetFileWrit2(Arg: TStr79): Byte;
var
  Temp8: TStr67;
  Temp9: TStr9;
  Addr: TStr5;
begin
  FSplit(Arg, Temp8, Temp9, Addr);                                    { Separate the drive, path, name and extension. }
  if Addr='.PCX' then
  begin
    FileWritGetFileWrit2 := 2;
  end
  else if Addr='.DCX' then
  begin
    FileWritGetFileWrit2 := 3;
  end
  else if Addr='.TIF' then
  begin
    FileWritGetFileWrit2 := 4;
  end
  else
  begin
    FileWritGetFileWrit2 := 1;
  end;
end;

{$F+}
function FileWritGetFileWrit3(Arg4: TStr79; Arg5: Word; var Arg3; Arg: Byte): Byte;
var
  Value5: Byte;
  Dispatch21: TByteArray5;
  Value6: Byte;
  Value7: Byte absolute Dispatch21;
  Addr2: Pointer absolute Dispatch21;
  Value8: Byte absolute Arg5;
  {$F+}
  procedure FileWritWriteFile;
  begin
    WriteLn(#10);                                                     { Finish the output line. }
    case AsynPro9GetAsynPro95 of
      0:
        begin
          WriteLn('Conversion complete');
          FileWritGetFileWrit3 := 1;
        end;
      9976:
        begin
          WriteLn('Input file is bad or uses an unsupported feature');
        end;
    else
      { Finish the output line. }
      WriteLn('Error ', GetAsynPro9(AsynPro9GetAsynPro95), ' converting file');
    end;
    case Value6 of
      2:
        begin
          ApFaxUpdateApFax65(Value7);
        end;
      3:
        begin
          ApFaxUpdateApFax67(Value7);
        end;
      4:
        begin
          ApFaxUpdateApFax69(Value7);
        end;
    else
      ApFaxUpdateApFax62(Value7);
    end;
    if (Value8 <> 0) or (AsynPro9GetAsynPro95 <> 0) then
    begin
      LastKey := GetDosUti27;                                         { Check the keyboard input. }
    end;
    ColoSeleUpdateColoSele28;
  end;

begin
  FileWritGetFileWrit3 := 0;
  WriteMemory(CentreCol - 38, 2, CentreCol + 39, 13, CostArea20, CostArea21, 3, 1, HostArea15, ' Converting ');
  SetWindow(CentreCol - 36, 3, CentreCol + 38, 12);
  WriteLn;
  Value6 := FileWritGetFileWrit2(Arg4);
  case Value6 of
    2:
      begin
        ApFaxUpdateApFax64(Value7);
      end;
    3:
      begin
        ApFaxUpdateApFax66(Value7);
      end;
    4:
      begin
        ApFaxUpdateApFax68(Value7);
      end;
  else
    ApFaxUpdateApFax61(Value7);
  end;
  if AsynPro9GetAsynPro95 <> 0 then
  begin
    ColoSeleUpdateColoSele28;
  end
  else
  begin
    if Arg <> 0 then
    begin
      ApFaxUpdateApFax56(Addr2, PathArea20);
    end
    else
    begin
      ApFaxUpdateApFax56(Addr2, StriHelpGetStriHelp7(Arg4));
    end;
    ApFaxUpdateApFax54(Addr2, @FileWritWriteWrite);
    ApFaxUpdateApFax59(Addr2, PathArea12);
    ApFaxUpdateApFax58(Addr2, PathArea14, PathArea13);
    ApFaxUpdateApFax60(Addr2, FileArea80);
    ApFaxUpdateApFax57(Addr2, FileArea79);
    if Value6 = 1 then
    begin
      FileArea10 := FileArea83+PbSeArea397;
      Value5 := 1;
      if FileArea85Value <> 0 then
      begin
        { Send the next part of the output. }
        Write('Loading HP font '+FileArea83+FileArea85+'        ');
        if RunApFax6(Addr2, FileArea83+FileArea85, FileArea80) <> 0 then
        begin
          WriteLn;
          Value5 := 0;
        end
        else
        begin
          WriteLn(#13#10'Skipped, HP-font uses an unsupported feature');
          Value5 := 1;
        end;
      end;
      if Value5 <> 0 then
      begin
        Write('Loading font '+FileArea10+' ');                        { Send the next part of the output. }
        if FileArea80 <> 0 then
        begin
          WriteLn('(Fine)');
        end
        else
        begin
          WriteLn('(Normal)');
        end;
        Value5 := ApFaxReadBlock(Addr2, 48, FileArea80);
        if Value5 = 0 then
        begin
          WriteLn('Could not load font');                             { Finish the output line. }
          FileWritWriteFile;
          Exit;
        end;
      end;
    end;
    WriteLn('Input file : '+FileWritGetFile(Value6)+' '+Arg4);
    if Arg <> 0 then
    begin
      TStr79(Arg3) := PathArea20+ApFaxGetApFax23(StriHelpGetStriHelp5(Arg4), FileArea53);
    end
    else
    begin
      TStr79(Arg3) := StriHelpGetStriHelp8(StriHelpGetStriHelp7(Arg4))+ApFaxGetApFax23(StriHelpGetStriHelp5(Arg4),
  FileArea53);
    end;
    WriteLn('Output file: '+FileWritGetFile(5)+' '+String(Arg3));     { Finish the output line. }
    case Value6 of
      2, 3:
        begin
          if Value6 = 2 then
          begin
            ApFaxCloseClose10(Addr2, Arg4);
          end
          else
          begin
            ApFaxCloseClose11(Addr2, Arg4);
          end;
        end;
      4:
        begin
          ApFaxUpdateApFax71(Addr2, Arg4);
        end;
    else
      ApFaxCloseClose9(Addr2, Arg4);
    end;
    FileWritWriteFile;
  end;
end;

{$F+}
function FileWritWriteWrite2(Arg6: Word; Arg7: Word; Arg4: Word; Arg5: Word; Arg2: Word; Arg: TByteArray16): Byte;
var
  Value9: Byte;
  Dispatch4: TByteArray1;
begin
  if KeyReady <> 0 then
  begin
    Value9 := OpCrtGetOpCrt9;
    if Value9 = 0 then
    begin
      Value9 := OpCrtGetOpCrt9;
    end
    else
    begin
      FileWritWriteWrite2 := Ord(Value9 = 27);
    end;
  end
  else
  begin
    FileWritWriteWrite2 := 0;
    Inc(WritArea38);
    if WritArea38 mod 10 = 0 then
    begin
      Write(#8#8#8#8#8, WritArea38: 5);                               { Send the next part of the output. }
    end;
  end;
end;

{$F+}
function FileWritWriteError(Arg6: Byte; Arg7: Byte; Arg5: TStr79; Arg3: TStr79; Arg: Byte): Byte;
var
  Addr: Pointer;
  Temp10: TStr79;
  Num: Word;
  Value10: Byte absolute Addr;
  Total: Longint absolute Addr;
  Value11: Byte absolute Arg3;
begin
  WriteMemory(CentreCol - 38, 3, CentreCol + 39, 7, CostArea20, CostArea21, 3, 1, HostArea15, ' Converting ');
  if Value11 <> 0 then
  begin
    Temp10 := Arg3;
  end
  else if Arg <> 0 then
  begin
    Temp10 := PathArea20+FileWritGetFileWrit(Arg5);
  end
  else
  begin
    Temp10 := StriHelpGetStriHelp8(StriHelpGetStriHelp7(Arg5))+FileWritGetFileWrit(Arg5);
  end;
  if Arg6 <> 0 then
  begin
    Temp10 := Temp10+'.DCX';
  end
  else
  begin
    Temp10 := Temp10+'.PCX';
  end;
  if Arg6 <> 0 then
  begin
    ApFaxUpdateApFax82(Value10);
  end
  else
  begin
    ApFaxUpdateApFax81(Value10);
  end;
  if Total=0 then
  begin
    WriteLn('Error initializing unpacker');                           { Finish the output line. }
    GetDosUti27;
    ColoSeleUpdateColoSele28;
  end
  else
  begin
    if Arg7 <> 0 then
    begin
      ApFaxUpdateApFax77(PFields(Addr)^.v, 1);
    end;
    Write(#13#10'converting raster line:    ');                       { Send the next part of the output. }
    ApFaxUpdateApFax78(PFields(Addr)^.v, @FileWritWriteWrite2);
    WritArea38 := 0;
    if Arg6 <> 0 then
    begin
      ApFaxWriteBlock8(Addr, Arg5, Temp10);
    end
    else
    begin
      ApFaxAssignFile3(Addr, Arg5, Temp10);
    end;
    if AsynPro9GetAsynPro95 <> 0 then
    begin
      WriteLn(#13#10'Decompress error ', GetAsynPro9(Num));           { Finish the output line. }
    end;
    if Arg6 <> 0 then
    begin
      ApFaxUpdateApFax83(Value10);
    end
    else
    begin
      FreeApFax11(Value10);
    end;
    ColoSeleUpdateColoSele28;
  end;
end;

end.
