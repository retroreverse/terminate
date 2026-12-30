{ Async Professional. }
{$G+,A+}
unit AsynPro9;
interface
uses TTypes, TermVars, Dos, TermCnst;
type
  TItems = array[0..32499] of Word;
var
  Crc32TableValue: Byte absolute Crc32Table;
  Crc16TableView: TItems absolute Crc16Table;
function GetAsynPro9(Arg: Word): String;
function AsynPro9GetAsynPro9(Arg2: Byte; Arg: Word): Word;
function AsynPro9GetAsynPro92(Arg2: Byte; Arg: Word): Word;
function AsynPro9GetAsynPro93(Arg2: Byte; Arg: Word): Word;
function AsynPro9GetAsynPro94(Arg3: Word; Arg2: Word; Arg: Word): Byte;
function AsynPro9GetAsynPro95: Word;
procedure UpdateAsynPro9(Arg: Word);
procedure AsynPro9UpdateAsynPro9;
implementation

{$F+}
function GetAsynPro9(Arg: Word): String;
var
  TextBuf: String;
  {$F+}
  function AsynPro9WriteFile(InnerArg: Word): String;
  var
    TextBuf2: String;
  begin
    Str(InnerArg, TextBuf2);                                          { Convert the number to text. }
    AsynPro9WriteFile := TextBuf2;
  end;

begin
  case Arg mod 10000 of
    0:
      begin
        TextBuf := 'Ok';
      end;
    2:
      begin
        TextBuf := 'File not found';
      end;
    3:
      begin
        TextBuf := 'Path not found';
      end;
    4:
      begin
        TextBuf := 'Too many open files';
      end;
    5:
      begin
        TextBuf := 'File access denied';
      end;
    6:
      begin
        TextBuf := 'Invalid file handle';
      end;
    8:
      begin
        TextBuf := 'Insufficient memory';
      end;
    15:
      begin
        TextBuf := 'Invalid drive';
      end;
    18:
      begin
        TextBuf := 'No more files';
      end;
    100:
      begin
        TextBuf := 'Attempt to read beyond end of file';
      end;
    101:
      begin
        TextBuf := 'Disk is full';
      end;
    102:
      begin
        TextBuf := 'File not Assigned';
      end;
    103:
      begin
        TextBuf := 'File not open';
      end;
    104:
      begin
        TextBuf := 'File not open for input';
      end;
    105:
      begin
        TextBuf := 'File not open for output';
      end;
    106:
      begin
        TextBuf := 'Invalid format for packed window';
      end;
    150:
      begin
        TextBuf := 'Disk is write-protected';
      end;
    151:
      begin
        TextBuf := 'Unknown disk unit';
      end;
    152:
      begin
        TextBuf := 'Drive is not ready';
      end;
    153:
      begin
        TextBuf := 'Unknown command';
      end;
    154:
      begin
        TextBuf := 'Data error';
      end;
    155:
      begin
        TextBuf := 'Bad request structure length';
      end;
    156:
      begin
        TextBuf := 'Seek error';
      end;
    157:
      begin
        TextBuf := 'Unknown media type';
      end;
    158:
      begin
        TextBuf := 'Disk sector not found';
      end;
    159:
      begin
        TextBuf := 'Printer is out of paper';
      end;
    160:
      begin
        TextBuf := 'Device write error';
      end;
    161:
      begin
        TextBuf := 'Device read error';
      end;
    162:
      begin
        TextBuf := 'General failure';
      end;
    2900:
      begin
        TextBuf := 'Cannot open port, no slots available';
      end;
    2901:
      begin
        TextBuf := 'UART receiver overrun';
      end;
    2902:
      begin
        TextBuf := 'UART receiver parity error';
      end;
    2903:
      begin
        TextBuf := 'UART receiver framing error';
      end;
    2910:
      begin
        TextBuf := 'Int14 transmit failed';
      end;
    2911:
      begin
        TextBuf := 'Int14 receive failed';
      end;
    2920:
      begin
        TextBuf := 'Block shorter than requested';
      end;
    2921:
      begin
        TextBuf := 'No room for new char in buffer';
      end;
    2922:
      begin
        TextBuf := 'No characters to get';
      end;
    2923:
      begin
        TextBuf := 'Timed out waiting for data';
      end;
    2924:
      begin
        TextBuf := 'String shorter than requested';
      end;
    2925:
      begin
        TextBuf := 'String longer than 255';
      end;
    2926:
      begin
        TextBuf := 'User aborted while waiting';
      end;
    2930:
      begin
        TextBuf := 'No room in table to add new entry';
      end;
    2931:
      begin
        TextBuf := 'Modem - no command registered';
      end;
    2940:
      begin
        TextBuf := 'Failed to open or write to the event file';
      end;
    2941:
      begin
        TextBuf := 'Failed to open or write to the trace file';
      end;
    2950:
      begin
        TextBuf := 'No fossil driver installed';
      end;
    2960:
      begin
        TextBuf := 'Digiboard error';
      end;
    8900:
      begin
        TextBuf := 'Out-of-range port number';
      end;
    8901:
      begin
        TextBuf := 'General out-of-range error';
      end;
    8902:
      begin
        TextBuf := 'Port not open';
      end;
    8903:
      begin
        TextBuf := 'Bad baud rate for this device';
      end;
    8904:
      begin
        TextBuf := 'General programming error';
      end;
    8905:
      begin
        TextBuf := 'No device layer installed';
      end;
    8906:
      begin
        TextBuf := 'No UART at this address';
      end;
    8907:
      begin
        TextBuf := 'Bad parity option for this device';
      end;
    9921:
      begin
        TextBuf := 'No end of list marker found in file list';
      end;
    8910:
      begin
        TextBuf := 'Operation only allowed on buffered ports';
      end;
    8911:
      begin
        TextBuf := 'Function not supported by device-layer';
      end;
    9900:
      begin
        TextBuf := 'Xmodem init failed';
      end;
    9901:
      begin
        TextBuf := 'Xmodem init was canceled on request';
      end;
    9902:
      begin
        TextBuf := 'Cancel requested';
      end;
    9950:
      begin
        TextBuf := 'Modem returned error (or other misc errors)';
      end;
    9903:
      begin
        TextBuf := 'Duplicate block received';
      end;
    9904:
      begin
        TextBuf := 'Wrong block number received';
      end;
    9905:
      begin
        TextBuf := 'Directory not found in protocol transmit';
      end;
    9906:
      begin
        TextBuf := 'No matching files in protocol transmit';
      end;
    9907:
      begin
        TextBuf := 'Long packet received during protocol';
      end;
    9908:
      begin
        TextBuf := 'End of transmitted file';
      end;
    9909:
      begin
        TextBuf := 'Protocol handshake in progress';
      end;
    9910:
      begin
        TextBuf := 'Incoming file was renamed';
      end;
    9911:
      begin
        TextBuf := 'Incoming file already exists';
      end;
    9912:
      begin
        TextBuf := 'Header has bad file size';
      end;
    9913:
      begin
        TextBuf := 'Header has bad date/time';
      end;
    9914:
      begin
        TextBuf := 'Unexpected char during protocol';
      end;
    9915:
      begin
        TextBuf := 'Incorrect CRC or checksum received';
      end;
    9916:
      begin
        TextBuf := 'No search mask specified for transmit';
      end;
    9917:
      begin
        TextBuf := 'No filename specified';
      end;
    9918:
      begin
        TextBuf := 'ASCII receive - Press <ESC> to end';
      end;
    9919:
      begin
        TextBuf := 'Received file rejected';
      end;
    9920:
      begin
        TextBuf := 'Too many errors received during protocol';
      end;
    9925:
      begin
        TextBuf := 'Zmodem - got CrcE DataSubpacket';
      end;
    9926:
      begin
        TextBuf := 'Zmodem - got CrcW DataSubpacket';
      end;
    9927:
      begin
        TextBuf := 'Zmodem - got CrcQ DataSubpacket';
      end;
    9928:
      begin
        TextBuf := 'Zmodem - got CrcG DataSubpacket';
      end;
    9929:
      begin
        TextBuf := 'Zmodem - got garbage from remote';
      end;
    9930:
      begin
        TextBuf := 'Zmodem - skip file';
      end;
    9931:
      begin
        TextBuf := 'Zmodem - bad file position';
      end;
    9932:
      begin
        TextBuf := 'Zmodem - specified file does not exist';
      end;
    9933:
      begin
        TextBuf := 'Zmodem - not allowed to overwrite file';
      end;
    9934:
      begin
        TextBuf := 'Zmodem - never got proper handshake';
      end;
    9935:
      begin
        TextBuf := 'Zmodem - no files to receive';
      end;
    9985:
      begin
        TextBuf := 'Resyncing with host';
      end;
    9986:
      begin
        TextBuf := 'Host busy, waiting';
      end;
    9987:
      begin
        TextBuf := 'Unexpected break in connection';
      end;
    9988:
      begin
        TextBuf := 'Host cancelled transfer';
      end;
    9989:
      begin
        TextBuf := 'Attempting resume';
      end;
    9990:
      begin
        TextBuf := 'Host verifying resume request';
      end;
    9991:
      begin
        TextBuf := 'Resuming partial transfer';
      end;
    9992:
      begin
        TextBuf := 'Host refused resume request';
      end;
    9993:
      begin
        TextBuf := 'Unknown packet type received';
      end;
    9940:
      begin
        TextBuf := 'Unexpected data in modem result';
      end;
    9941:
      begin
        TextBuf := 'Modem response - CONNECT';
      end;
    9942:
      begin
        TextBuf := 'Modem response - RING';
      end;
    9943:
      begin
        TextBuf := 'Modem response - NO CARRIER';
      end;
    9944:
      begin
        TextBuf := 'Modem response - NO DIALTONE';
      end;
    9945:
      begin
        TextBuf := 'Modem response - BUSY';
      end;
    9947:
      begin
        TextBuf := 'Modem response - NO ANSWER';
      end;
    9948:
      begin
        TextBuf := 'Modem response - RINGING';
      end;
    9949:
      begin
        TextBuf := 'Modem response - VOICE';
      end;
    9800:
      begin
        TextBuf := 'Call is VOICE';
      end;
    9801:
      begin
        TextBuf := 'Call is DATA';
      end;
    9802:
      begin
        TextBuf := 'Called modem is busy';
      end;
    9803:
      begin
        TextBuf := 'Could not find font file';
      end;
    9804:
      begin
        TextBuf := 'CASMGR TSR not installed';
      end;
    9805:
      begin
        TextBuf := 'Unexpected response in init';
      end;
    9806:
      begin
        TextBuf := 'Failed to train with remote modem';
      end;
    9807:
      begin
        TextBuf := 'Error during session';
      end;
    9960:
      begin
        TextBuf := 'Unknown compression method';
      end;
    9961:
      begin
        TextBuf := 'Cannot extract, file is encrypted';
      end;
    9962:
      begin
        TextBuf := 'Bad CRC, file is probably corrupted';
      end;
    9963:
      begin
        TextBuf := 'Unable to create output file';
      end;
    9964:
      begin
        TextBuf := 'Bad archive file format';
      end;
    9965:
      begin
        TextBuf := 'Not an LZH file';
      end;
    9966:
      begin
        TextBuf := 'Not a ZIP file';
      end;
  else
    TextBuf := 'Unknown error code '+AsynPro9WriteFile(Arg);
  end;
  GetAsynPro9 := TextBuf;
end;

{$F+}
function AsynPro9GetAsynPro9(Arg2: Byte; Arg: Word): Word;
begin
  AsynPro9GetAsynPro9 := Arg2 + Arg;
end;

{$F+}
function AsynPro9GetAsynPro92(Arg2: Byte; Arg: Word): Word;
begin
  AsynPro9GetAsynPro92 := Crc16TableView[Arg shr 8 and 255] xor Arg shl 8 xor Arg2;
end;

{$F+}
function AsynPro9GetAsynPro93(Arg2: Byte; Arg: Word): Word;
var
  Idx: Integer;
  Num: Word;
  Value: Byte absolute Num;
begin
  for Idx := 0 to 7 do
  begin
    Num := Arg2 xor Arg;
    Arg := Arg shr 1;
    if Odd(Value) then
    begin
      Arg := Arg xor 33800;
    end;
    Arg2 := Arg2 shr 1;
  end;
  AsynPro9GetAsynPro93 := Arg;
end;

{$F+}
function AsynPro9GetAsynPro94(Arg3: Word; Arg2: Word; Arg: Word): Byte;
var
  Temp: TByteArray1;
begin
  if (Arg3 < Arg2) or (Arg3 > Arg) then
  begin
    AsynPro9GetAsynPro94 := 0;
  end
  else
  begin
    AsynPro9GetAsynPro94 := 1;
  end;
end;

{$F+}
function AsynPro9GetAsynPro95: Word;
begin
  AsynPro9GetAsynPro95 := PortResult;
end;

{$F+}
procedure UpdateAsynPro9(Arg: Word);
begin
  PortResult := Arg;
end;

{$F+}
procedure AsynPro9UpdateAsynPro9;
begin
  AsynArea105 := Ofs(Crc32TableValue);
end;

end.
