{ Context help strings. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit MoreHelp;
interface
uses TTypes;
procedure SetMoreHelpSystem;
implementation
uses Dos, Overlay, TermCnst, TermVars, StrUtil;
var
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  Slot121: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf7;
  UserBuf7Buffer: array[0..1] of TStr189 absolute UserBuf7;
{ Set more help system. }
procedure SetMoreHelpSystem;
begin
  HelpArea3 := 'Name of the system to call';
  HelpArea4 := 'Number that should be dialed (prefix+NUMBER+suffix)';
  HelpArea5 := 'Which device to use when calling this number';
  HelpArea6 := 'Username to use when using IEMSI or autologin';
  if (Slot121[POctetAt107(DialTotalBuffer[PhonPosn2])^.v].v)<>0 then begin
    HelpArea7 := 'If blank then use '''+UserBuf7Buffer[POctetAt107(DialTotalBuffer[PhonPosn2])^.v]+''' from userprofile';
  end else begin
    HelpArea7 := 'If blank then use password from userprofile, currently blank';
  end;
  HelpArea8 := 'When is the system open ?';
  HelpArea9 := 'Which terminal emulation does the system use';
  HelpArea10 := 'Command to send to modem before number  (PREFIX+number+suffix)';
  HelpArea11 := 'Command to send to modem after number   (prefix+number+SUFFIX)';
  HelpArea12 := 'Information ONLY on: Connect Baud, Databits, Parity, Stopbits';
  HelpArea13 := 'Select the way to autologon, check logon strings in config';
  HelpArea14 := 'Notes about system 1';
  HelpArea15 := 'Notes about system 2';
  HelpArea16 := 'Where to place downloads by default';
  HelpArea17 := 'If blank, default terminal .KBD file will be loaded. DEL to remove.';
  HelpArea18 := 'Load which translation-table before dialing. DEL to remove.';
  HelpArea19 := 'Alt-L to edit capture, Auto-open capture is '+OnOff(SetuFlag50)+'. Use PRN or LPTx for printer';
  HelpArea20 := 'Alt-N to edit file. Notes are placed in the phone path. DEL to remove.';
  HelpArea21 := 'Reset date';
  HelpArea22 := 'Total time used on system / How many connects on system';
  HelpArea23 := 'Uploads from system / downloads from system in kilobytes';
  HelpArea24 := 'How much money have you used on this system';
end;
end.
