{ Communications support routines. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ApMisc;
interface
uses Imports;
function RunApMisc(Arg: word): string;
function UpdateChecksum(Arg2: byte; Arg: word): word;
function UpdateCrc(Arg2: byte; Arg: word): word;
function UpdateCrcKermit(Arg2: byte; Arg: word): word;
function CheckRange(Arg3: word; Arg2: word; Arg: word): boolean;
function PortStatus: word;
procedure ApMiscUpdateApMisc(Arg: word);
function ApMiscGetApMisc3: char;
procedure ApMiscUpdateApMisc2;
implementation

{ Update Temp. }
function RunApMisc(Arg: word): string;
var
  Temp: string;  { temp }

  { Update Temp, RunApMisc. }
  function ApMiscFormatNumberFile(Arg4: word): string;
  var
    Temp2: string;  { argument to str }

  begin
    str(Arg4, Temp2);                                                 { Convert the number to text. }
    ApMiscFormatNumberFile := Temp2;
  end;


begin
  case Arg mod 10000 of
    0: begin
      Temp := 'Ok';
    end;
    2: begin
      Temp := 'File not found';
    end;
    3: begin
      Temp := 'Path not found';
    end;
    4: begin
      Temp := 'Too many open files';
    end;
    5: begin
      Temp := 'File access denied';
    end;
    6: begin
      Temp := 'Invalid file handle';
    end;
    8: begin
      Temp := 'Insufficient memory';
    end;
    15: begin
      Temp := 'Invalid drive';
    end;
    18: begin
      Temp := 'No more files';
    end;
    100: begin
      Temp := 'Attempt to read beyond end of file';
    end;
    101: begin
      Temp := 'Disk is full';
    end;
    102: begin
      Temp := 'File not Assigned';
    end;
    103: begin
      Temp := 'File not open';
    end;
    104: begin
      Temp := 'File not open for input';
    end;
    105: begin
      Temp := 'File not open for output';
    end;
    106: begin
      Temp := 'Invalid format for packed window';
    end;
    150: begin
      Temp := 'Disk is write-protected';
    end;
    151: begin
      Temp := 'Unknown disk unit';
    end;
    152: begin
      Temp := 'Drive is not ready';
    end;
    153: begin
      Temp := 'Unknown command';
    end;
    154: begin
      Temp := 'Data error';
    end;
    155: begin
      Temp := 'Bad request structure length';
    end;
    156: begin
      Temp := 'Seek error';
    end;
    157: begin
      Temp := 'Unknown media type';
    end;
    158: begin
      Temp := 'Disk sector not found';
    end;
    159: begin
      Temp := 'Printer is out of paper';
    end;
    160: begin
      Temp := 'Device write error';
    end;
    161: begin
      Temp := 'Device read error';
    end;
    162: begin
      Temp := 'General failure';
    end;
    2900: begin
      Temp := 'Cannot open port, no slots available';
    end;
    2901: begin
      Temp := 'UART receiver overrun';
    end;
    2902: begin
      Temp := 'UART receiver parity error';
    end;
    2903: begin
      Temp := 'UART receiver framing error';
    end;
    2910: begin
      Temp := 'Int14 transmit failed';
    end;
    2911: begin
      Temp := 'Int14 receive failed';
    end;
    2920: begin
      Temp := 'Block shorter than requested';
    end;
    2921: begin
      Temp := 'No room for new char in buffer';
    end;
    2922: begin
      Temp := 'No characters to get';
    end;
    2923: begin
      Temp := 'Timed out waiting for data';
    end;
    2924: begin
      Temp := 'String shorter than requested';
    end;
    2925: begin
      Temp := 'String longer than 255';
    end;
    2926: begin
      Temp := 'User aborted while waiting';
    end;
    2930: begin
      Temp := 'No room in table to add new entry';
    end;
    2931: begin
      Temp := 'Modem - no command registered';
    end;
    2940: begin
      Temp := 'Failed to open or write to the event file';
    end;
    2941: begin
      Temp := 'Failed to open or write to the trace file';
    end;
    2950: begin
      Temp := 'No fossil driver installed';
    end;
    2960: begin
      Temp := 'Digiboard error';
    end;
    2970: begin
      Temp := 'No CAPI driver installed';
    end;
    2971: begin
      Temp := 'CAPI error';
    end;
    8900: begin
      Temp := 'Out-of-range port number';
    end;
    8901: begin
      Temp := 'General out-of-range error';
    end;
    8902: begin
      Temp := 'Port not open';
    end;
    8903: begin
      Temp := 'Bad baud rate for this device';
    end;
    8904: begin
      Temp := 'General programming error';
    end;
    8905: begin
      Temp := 'No device layer installed';
    end;
    8906: begin
      Temp := 'No UART at this address';
    end;
    8907: begin
      Temp := 'Bad parity option for this device';
    end;
    9921: begin
      Temp := 'No end of list marker found in file list';
    end;
    8910: begin
      Temp := 'Operation only allowed on buffered ports';
    end;
    8911: begin
      Temp := 'Function not supported by device-layer';
    end;
    9701: begin
      Temp := 'Key string too long';
    end;
    9703: begin
      Temp := 'Data string too long';
    end;
    9704: begin
      Temp := 'No fields defined';
    end;
    9705: begin
      Temp := 'No index defined';
    end;
    9706: begin
      Temp := 'Record already exists';
    end;
    9707: begin
      Temp := 'Record not found';
    end;
    9708: begin
      Temp := 'Group not found';
    end;
    9709: begin
      Temp := 'Maximum number of records reached';
    end;
    9710: begin
      Temp := 'No records in database';
    end;
    9711: begin
      Temp := 'PrepareIniDatabase not called';
    end;
    9900: begin
      Temp := 'Xmodem init failed';
    end;
    9901: begin
      Temp := 'Xmodem init was canceled on request';
    end;
    9902: begin
      Temp := 'Cancel requested';
    end;
    9950: begin
      Temp := 'Modem returned error (or other misc errors)';
    end;
    9903: begin
      Temp := 'Duplicate block received';
    end;
    9904: begin
      Temp := 'Wrong block number received';
    end;
    9905: begin
      Temp := 'Directory not found in protocol transmit';
    end;
    9906: begin
      Temp := 'No matching files in protocol transmit';
    end;
    9907: begin
      Temp := 'Long packet received during protocol';
    end;
    9908: begin
      Temp := 'End of transmitted file';
    end;
    9909: begin
      Temp := 'Protocol handshake in progress';
    end;
    9910: begin
      Temp := 'Incoming file was renamed';
    end;
    9911: begin
      Temp := 'Incoming file already exists';
    end;
    9912: begin
      Temp := 'Header has bad file size';
    end;
    9913: begin
      Temp := 'Header has bad date/time';
    end;
    9914: begin
      Temp := 'Unexpected char during protocol';
    end;
    9915: begin
      Temp := 'Incorrect CRC or checksum received';
    end;
    9916: begin
      Temp := 'No search mask specified for transmit';
    end;
    9917: begin
      Temp := 'No filename specified';
    end;
    9918: begin
      Temp := 'ASCII receive - Press <ESC> to end';
    end;
    9919: begin
      Temp := 'Received file rejected';
    end;
    9920: begin
      Temp := 'Too many errors received during protocol';
    end;
    9925: begin
      Temp := 'Zmodem - got CrcE DataSubpacket';
    end;
    9926: begin
      Temp := 'Zmodem - got CrcW DataSubpacket';
    end;
    9927: begin
      Temp := 'Zmodem - got CrcQ DataSubpacket';
    end;
    9928: begin
      Temp := 'Zmodem - got CrcG DataSubpacket';
    end;
    9929: begin
      Temp := 'Zmodem - got garbage from remote';
    end;
    9930: begin
      Temp := 'Zmodem - skip file';
    end;
    9931: begin
      Temp := 'Zmodem - bad file position';
    end;
    9932: begin
      Temp := 'Zmodem - specified file does not exist';
    end;
    9933: begin
      Temp := 'Zmodem - not allowed to overwrite file';
    end;
    9934: begin
      Temp := 'Zmodem - never got proper handshake';
    end;
    9935: begin
      Temp := 'Zmodem - no files to receive';
    end;
    9985: begin
      Temp := 'Resyncing with host';
    end;
    9986: begin
      Temp := 'Host busy, waiting';
    end;
    9987: begin
      Temp := 'Unexpected break in connection';
    end;
    9988: begin
      Temp := 'Host cancelled transfer';
    end;
    9989: begin
      Temp := 'Attempting resume';
    end;
    9990: begin
      Temp := 'Host verifying resume request';
    end;
    9991: begin
      Temp := 'Resuming partial transfer';
    end;
    9992: begin
      Temp := 'Host refused resume request';
    end;
    9993: begin
      Temp := 'Unknown packet type received';
    end;
    9940: begin
      Temp := 'Unexpected data in modem result';
    end;
    9941: begin
      Temp := 'Modem response - CONNECT';
    end;
    9942: begin
      Temp := 'Modem response - RING';
    end;
    9943: begin
      Temp := 'Modem response - NO CARRIER';
    end;
    9944: begin
      Temp := 'Modem response - NO DIALTONE';
    end;
    9945: begin
      Temp := 'Modem response - BUSY';
    end;
    9947: begin
      Temp := 'Modem response - NO ANSWER';
    end;
    9948: begin
      Temp := 'Modem response - RINGING';
    end;
    9949: begin
      Temp := 'Modem response - VOICE';
    end;
    9800: begin
      Temp := 'Call is VOICE';
    end;
    9801: begin
      Temp := 'Call is DATA';
    end;
    9802: begin
      Temp := 'Called modem is busy';
    end;
    9803: begin
      Temp := 'Could not find font file';
    end;
    9804: begin
      Temp := 'CASMGR TSR not installed';
    end;
    9805: begin
      Temp := 'Unexpected response in init';
    end;
    9806: begin
      Temp := 'Failed to train with remote modem';
    end;
    9807: begin
      Temp := 'Error during session';
    end;
    9970: begin
      Temp := 'Not a valid APRO fax file';
    end;
    9973: begin
      Temp := 'Bad tiff/pcx/dcx/bmp format or unsupported feature';
    end;
    9960: begin
      Temp := 'Unknown compression method';
    end;
    9961: begin
      Temp := 'Cannot extract, file is encrypted';
    end;
    9962: begin
      Temp := 'Bad CRC, file is probably corrupted';
    end;
    9963: begin
      Temp := 'Unable to create output file';
    end;
    9964: begin
      Temp := 'Bad archive file format';
    end;
    9965: begin
      Temp := 'Not an LZH file';
    end;
    9966: begin
      Temp := 'Not a ZIP file';
    end;
  else
    Temp := 'Unknown error code '+ApMiscFormatNumberFile(Arg);
  end;
  RunApMisc := Temp;
end;


{ Return Arg2+Arg. }
function UpdateChecksum(Arg2: byte; Arg: word): word;

begin
  UpdateChecksum := Arg2+Arg;
end;


{ Return CnstArea118View[Arg shr 8 and 255] xor Arg shl 8 xor Arg2. }
function UpdateCrc(Arg2: byte; Arg: word): word;

begin
  UpdateCrc := CnstArea118View[Arg shr 8 and 255] xor Arg shl 8 xor Arg2;
end;


{ Update Arg, Arg2. }
function UpdateCrcKermit(Arg2: byte; Arg: word): word;
var
  Num: word;
  Num2: word;
  Value: byte absolute Num2;

begin
  for Num := 0 to 7 do begin
    Num2 := Arg2 xor Arg;
    Arg := Arg shr 1;
    if odd(Value) then begin
      Arg := Arg xor 33800;
    end;
    Arg2 := Arg2 shr 1;
  end;
  UpdateCrcKermit := Arg;
end;


{ Set the result to false or true. }
function CheckRange(Arg3: word; Arg2: word; Arg: word): boolean;

begin
  if (Arg3<Arg2) or (Arg3>Arg) then begin
    CheckRange := false;
  end else begin
    CheckRange := true;
  end;
end;


{ Return the result of the last port operation. }
function PortStatus: word;

begin
  PortStatus := PortResult;
end;


{ Update PortResult. }
procedure ApMiscUpdateApMisc(Arg: word);

begin
  PortResult := Arg;
end;


{ Return char(DgroArea335). }
function ApMiscGetApMisc3: char;

begin
  ApMiscGetApMisc3 := char(DgroArea335);
end;


{ Update MiscArea. }
procedure ApMiscUpdateApMisc2;

begin
  MiscArea := ofs(Crc32Table);
end;

end.
