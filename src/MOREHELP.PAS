{ Context help strings. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit MoreHelp;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure SetMoreHelpSystem;
implementation
uses PhoneSrt, StrUtil;
type
  TBlock190=record case byte of 0: (f: byte); 1: (x: array[1..190] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Filler: array[1..107] of byte; Val: byte) end;
  PString=^string;
  PDataView=^TDataView;
var
  UserBuf26Buffer: array[0..343] of TBlock190 absolute UserBuf26;
  PhonBuf9Buffer: array[0..16379] of pointer absolute PhonBuf9;
  InfoFlag55Value: byte absolute InfoFlag55;
  PhonNum7Index: integer absolute PhonNum7;
  ModeBufView: TStr80 absolute ModeBuf;
  ModeBuf2View: TStr80 absolute ModeBuf2;
  ModeBuf3View: TStr80 absolute ModeBuf3;
  ModeBuf4View: TStr80 absolute ModeBuf4;
  ModeBuf5View: TStr80 absolute ModeBuf5;
  ModeBuf6View: TStr80 absolute ModeBuf6;
  ModeBuf7View: TStr80 absolute ModeBuf7;
  ModeBuf8View: TStr80 absolute ModeBuf8;
  ModeBuf9View: TStr80 absolute ModeBuf9;
  ModeBuf10View: TStr80 absolute ModeBuf10;
  ModeBuf11View: TStr80 absolute ModeBuf11;
  HelpBuf5View: TStr80 absolute HelpBuf5;
  HelpBuf6View: TStr80 absolute HelpBuf6;
  ModeBuf12View: TStr80 absolute ModeBuf12;
  ModeBuf13View: TStr80 absolute ModeBuf13;
  ModeBuf14View: TStr80 absolute ModeBuf14;
  UserBufView: TStr80 absolute UserBuf;
  UserBuf2View: TStr80 absolute UserBuf2;
  UserBuf3View: TStr80 absolute UserBuf3;
  UserBuf4View: TStr80 absolute UserBuf4;
  UserBuf5View: TStr80 absolute UserBuf5;
  UserBuf6View: TStr80 absolute UserBuf6;
{$F+}
{ Set more help system. }
procedure SetMoreHelpSystem;
begin
  ModeBufView := 'Name of the system to call';
  ModeBuf2View := 'Number that should be dialed (prefix+NUMBER+suffix)';
  ModeBuf3View := 'Which device to use when calling this number';
  ModeBuf4View := 'Username to use when using IEMSI or autologin';
  if (UserBuf26Buffer[PDataView(PhonBuf9Buffer[PhonNum7Index])^.Val].f<>0) then
    ModeBuf5View := 'If blank then use '''+PString(@UserBuf26Buffer[PDataView(PhonBuf9Buffer[PhonNum7Index])^.Val].f)^+
  ''' from userprofile'
  else
    ModeBuf5View := 'If blank then use password from userprofile, currently blank';
  ModeBuf6View := 'When is the system open ?';
  ModeBuf7View := 'Which terminal emulation does the system use';
  ModeBuf8View := 'Command to send to modem before number  (PREFIX+number+suffix)';
  ModeBuf9View := 'Command to send to modem after number   (prefix+number+SUFFIX)';
  ModeBuf10View := 'Information ONLY on: Connect Baud, Databits, Parity, Stopbits';
  ModeBuf11View := 'Select the way to autologon, check logon strings in config';
  HelpBuf5View := 'Notes about system 1';
  HelpBuf6View := 'Notes about system 2';
  ModeBuf12View := 'Where to place downloads by default';
  ModeBuf13View := 'If blank, default terminal .KBD file will be loaded. DEL to remove selection';
  ModeBuf14View := 'Load which translation-table before dialing, press DEL to remove';
  UserBufView := 'Press Alt-L to edit capture, Auto-open capture is '+OnOff(InfoFlag55Value);
  UserBuf2View := 'Press Alt-N to edit note, the notes must be inside the phone directory';
  UserBuf3View := 'Reset date';
  UserBuf4View := 'Total time used on system / How many connects on system';
  UserBuf5View := 'Uploads from system / downloads from system in kilobytes';
  UserBuf6View := 'How much money have you used on this system';
end;
end.
