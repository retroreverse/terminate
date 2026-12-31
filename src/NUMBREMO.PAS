{ Remote numbers. }
{$G+,A+}
unit NumbRemo;
interface
uses TTypes, TermVars, Dos, TermCnst, TermKeys, StriMess;
type
  TItem = record v: Byte; x: array[1..220] of Byte end;
  TItems = array[0..293] of TItem;
  TFields = record x: array[1..107] of Byte; v: Byte end;
  TItems2 = array[0..16249] of Pointer;
  PFields = ^TFields;
  TItems3 = array[0..293] of TStr220;
var
  LineArea22View: TStr80 absolute LineArea22;
  CostArea48View2: TItems absolute CostArea48;
  PbFiArea8View: TItems2 absolute PbFiArea8;
  CostArea48View: TItems3 absolute CostArea48;
procedure NumbRemoOpenNumber;
implementation

{$F+}
procedure NumbRemoOpenNumber;
begin
  LineArea := 'Name of the system to call';
  LineArea2 := 'Number that should be dialed (prefix+NUMBER+suffix)';
  LineArea3 := 'Which device to use when calling this number';
  LineArea4 := 'Username to use when using IEMSI or autologin';
  if CostArea48View2[PFields(PbFiArea8View[EntrArea11])^.v].v <> 0 then
  begin
    LineArea5 := 'If blank then use '''+TermKeysGetTermKeys14(CostArea48View[PFields(
PbFiArea8View[EntrArea11])^.v])+''' from userprofile';
  end
  else
  begin
    LineArea5 := 'If blank then use password from userprofile, currently blank';
  end;
  LineArea6 := 'When is the system open ?';
  LineArea7 := 'Which terminal emulation does the system use';
  LineArea8 := 'Command to send to modem before number  (PREFIX+number+suffix)';
  LineArea9 := 'Command to send to modem after number   (prefix+number+SUFFIX)';
  LineArea10 := 'Reset last time connected';
  LineArea11 := 'Select the way to autologon, check logon strings in config';
  LineArea12 := 'Notes about system 1';
  LineArea13 := 'Notes about system 2';
  LineArea14 := 'Where to place downloads by default';
  LineArea15 := 'If blank, default terminal .KBD file will be loaded. DEL to remove.';
  LineArea16 := 'Load which translation-table before dialing. DEL to remove.';
  LineArea17 := 'Alt-L to edit capture, Auto-open capture is '+StriMessGetStriMess27(SetuArea58)+
  '. Use PRN or LPTx for printer';
  LineArea18 := ('Alt-N to edit file. Notes are place'+'d in the phone path. DEL to remove.');
  LineArea19 := 'Minimum connect speed (0=No checking) / Last connect speed';
  LineArea20 := 'Total time used on system / How many connects on system';
  LineArea21 := 'Uploads from system / downloads from system in kilobytes';
  LineArea22View := 'How much money have you used on this system';
end;

end.
