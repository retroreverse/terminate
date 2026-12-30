{ Communications support routines. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit ApMisc;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function RunApMisc(Arg: integer): string;
function UpdateChecksum(Arg2: byte; Arg: integer): integer;
function UpdateCrc(Arg2: byte; Arg: integer): integer;
function UpdateCrcKermit(Arg2: byte; Arg: integer): integer;
function GetApMisc(Arg3: integer; Arg2: integer; Arg: integer): boolean;
implementation
uses DateCalc;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  PDataView=^TDataView;
var
  Crc16TableBuffer: array[0..32759] of integer absolute Crc16Table;
  Crc32TableValue: byte absolute Crc32Table;
  StarNum5Word: word absolute StarNum5;
{$F+}
{ Call the communications data. }
function RunApMisc(Arg: integer): string;
var Temp: string;
  Num7: word absolute Arg;
  { Convert the number to text. }
  function ApMiscFormatNumberFile(Idx: integer): string;
  var Temp2: string;
    Num8: word absolute Idx;
  begin
    str(Num8, Temp2);
    ApMiscFormatNumberFile := Temp2;
  end;
begin
  case (Num7 mod 10000) of
    0:
      Temp := 'Ok';
    2:
      Temp := 'File not found';
    3:
      Temp := 'Path not found';
    4:
      Temp := 'Too many open files';
    5:
      Temp := 'File access denied';
    6:
      Temp := 'Invalid file handle';
    8:
      Temp := 'Insufficient memory';
    15:
      Temp := 'Invalid drive';
    18:
      Temp := 'No more files';
    100:
      Temp := 'Attempt to read beyond end of file';
    101:
      Temp := 'Disk is full';
    102:
      Temp := 'File not Assigned';
    103:
      Temp := 'File not open';
    104:
      Temp := 'File not open for input';
    105:
      Temp := 'File not open for output';
    106:
      Temp := 'Invalid format for packed window';
    150:
      Temp := 'Disk is write-protected';
    151:
      Temp := 'Unknown disk unit';
    152:
      Temp := 'Drive is not ready';
    153:
      Temp := 'Unknown command';
    154:
      Temp := 'Data error';
    155:
      Temp := 'Bad request structure length';
    156:
      Temp := 'Seek error';
    157:
      Temp := 'Unknown media type';
    158:
      Temp := 'Disk sector not found';
    159:
      Temp := 'Printer is out of paper';
    160:
      Temp := 'Device write error';
    161:
      Temp := 'Device read error';
    162:
      Temp := 'General failure';
    2900:
      Temp := 'Cannot open port, no slots available';
    2901:
      Temp := 'UART receiver overrun';
    2902:
      Temp := 'UART receiver parity error';
    2903:
      Temp := 'UART receiver framing error';
    2910:
      Temp := 'Int14 transmit failed';
    2911:
      Temp := 'Int14 receive failed';
    2920:
      Temp := 'Block shorter than requested';
    2921:
      Temp := 'No room for new char in buffer';
    2922:
      Temp := 'No characters to get';
    2923:
      Temp := 'Timed out waiting for data';
    2924:
      Temp := 'String shorter than requested';
    2925:
      Temp := 'String longer than 255';
    2926:
      Temp := 'User aborted while waiting';
    2930:
      Temp := 'No room in table to add new entry';
    2931:
      Temp := 'Modem - no command registered';
    2940:
      Temp := 'Failed to open or write to the event file';
    2941:
      Temp := 'Failed to open or write to the trace file';
    8900:
      Temp := 'Out-of-range port number';
    8901:
      Temp := 'General out-of-range error';
    8902:
      Temp := 'Port not open';
    8903:
      Temp := 'Bad baud rate for this device';
    8904:
      Temp := 'General programming error';
    8905:
      Temp := 'No device layer installed';
    8906:
      Temp := 'No UART at this address';
    8907:
      Temp := 'Bad parity option for this device';
    8909:
      Temp := 'No end of list marker found in file list';
    8910:
      Temp := 'Operation only allowed on buffered ports';
    8911:
      Temp := 'Function not supported by device-layer';
    9900:
      Temp := 'Xmodem init failed';
    9901:
      Temp := 'Xmodem init was canceled on request';
    9902:
      Temp := 'Cancel requested';
    9950:
      Temp := 'Modem returned error (or other misc errors)';
    9903:
      Temp := 'Duplicate block received';
    9904:
      Temp := 'Wrong block number received';
    9905:
      Temp := 'Directory not found in protocol transmit';
    9906:
      Temp := 'No matching files in protocol transmit';
    9907:
      Temp := 'Long packet received during protocol';
    9908:
      Temp := 'End of transmitted file';
    9909:
      Temp := 'Protocol handshake in progress';
    9910:
      Temp := 'Incoming file was renamed';
    9911:
      Temp := 'Incomming file already exists';
    9912:
      Temp := 'Header has bad file size';
    9913:
      Temp := 'Header has bad date/time';
    9914:
      Temp := 'Unexpected char during protocol';
    9915:
      Temp := 'Incorrect CRC or checksum received';
    9916:
      Temp := 'No search mask specified for transmit';
    9917:
      Temp := 'No filename specified for receive';
    9918:
      Temp := 'ASCII receive - Press <ESC> to end';
    9919:
      Temp := 'Received file rejected';
    9920:
      Temp := 'Too many errors received during protocol';
    9925:
      Temp := 'Zmodem - got CrcE DataSubpacket';
    9926:
      Temp := 'Zmodem - got CrcW DataSubpacket';
    9927:
      Temp := 'Zmodem - got CrcQ DataSubpacket';
    9928:
      Temp := 'Zmodem - got CrcG DataSubpacket';
    9929:
      Temp := 'Zmodem - got garbage from remote';
    9930:
      Temp := 'Zmodem - skip file';
    9931:
      Temp := 'Zmodem - bad file position';
    9932:
      Temp := 'Zmodem - specified file does not exist';
    9933:
      Temp := 'Zmodem - not allowed to overwrite file';
    9934:
      Temp := 'Zmodem - never got proper handshake';
    9935:
      Temp := 'Zmodem - no files to receive';
    9940:
      Temp := 'Unexpected data in modem result';
    9941:
      Temp := 'Modem response - CONNECT';
    9942:
      Temp := 'Modem response - RING';
    9943:
      Temp := 'Modem response - NO CARRIER';
    9944:
      Temp := 'Modem response - NO DIALTONE';
    9945:
      Temp := 'Modem response - BUSY';
    9947:
      Temp := 'Modem response - NO ANSWER';
    9948:
      Temp := 'Modem response - RINGING';
    9949:
      Temp := 'Modem response - VOICE';
    9960:
      Temp := 'Unknown compression method';
    9961:
      Temp := 'Cannot extract, file is encrypted';
    9962:
      Temp := 'Bad CRC, file is probably corrupted';
    9963:
      Temp := 'Unable to create output file';
    9964:
      Temp := 'Bad archive file format';
    9965:
      Temp := 'Not an LZH file';
    9966:
      Temp := 'Not a ZIP file';
  else
    Temp := 'Unknown error code '+ApMiscFormatNumberFile(Arg);
  end;
  RunApMisc := Temp;
end;
{ Update checksum. }
function UpdateChecksum(Arg2: byte; Arg: integer): integer;
begin
  UpdateChecksum := (Arg2 + Arg);
end;
{ Update crc. }
function UpdateCrc(Arg2: byte; Arg: integer): integer;
var Num7: word absolute Arg;
begin
  UpdateCrc := ((Crc16TableBuffer[((Num7 shr 8) and 255)] xor (Arg shl 8)) xor Arg2);
end;
{ Update crc kermit. }
function UpdateCrcKermit(Arg2: byte; Arg: integer): integer;
var Idx2: integer;
  Idx3: integer;
  Val: byte absolute Idx3;
  Num7: word absolute Arg;
begin
  for Idx2 := 0 to 7 do
  begin
    Idx3 := (Arg2 xor Arg);
    Num7 := (Num7 div 2);
    if odd(Val) then
      Num7 := (word(Arg) xor 33800);
    Arg2 := (word(Arg2) div 2);
  end;
  UpdateCrcKermit := Arg;
end;
{ Return the communications data. }
function GetApMisc(Arg3: integer; Arg2: integer; Arg: integer): boolean;
var ParamView: word absolute Arg3;
  Num9: word absolute Arg2;
  Num7: word absolute Arg;
begin
  if ((ParamView<Num9) or (ParamView>Num7)) then
    GetApMisc := false
  else
    GetApMisc := true;
end;
begin
  StarNum5Word := ofs(Crc32TableValue);
end.
