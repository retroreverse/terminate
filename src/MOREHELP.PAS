{ Context help strings. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit MoreHelp;
interface
uses Imports;
procedure SetMoreHelpSystem;
implementation

{ Update HelpArea, HelpArea2, HelpArea3. }
procedure SetMoreHelpSystem;

begin
  HelpArea := 'Name of the system to call';
  HelpArea2 := 'Number that should be dialed (prefix+NUMBER+suffix)';
  HelpArea3 := 'Which device to use when calling this number';
  HelpArea4 := 'Username to use when using IEMSI or autologin';
  if CnstArea72View[PFields2(FidoArea32View[UserArea19])^.f].a<>0 then begin
    HelpArea5 := 'If blank then use '''+TermKeysGetTermKeys28(CnstArea72View2[PFields2(FidoArea32View[UserArea19])^.f].a)+
  ''' from userprofile';
  end else begin
    HelpArea5 := 'If blank then use password from userprofile, currently blank';
  end;
  HelpArea6 := 'When is the system open ?';
  HelpArea7 := 'Which terminal emulation does the system use';
  HelpArea8 := 'Command to send to modem before number  (PREFIX+number+suffix)';
  HelpArea9 := 'Command to send to modem after number   (prefix+number+SUFFIX)';
  HelpArea10 := 'Reset last time connected';
  HelpArea11 := 'Select the way to autologon, check logon strings in config';
  HelpArea12 := 'Notes about system 1';
  HelpArea13 := 'Notes about system 2';
  HelpArea14 := 'Where to place downloads by default';
  HelpArea15 := 'If blank, default terminal .KBD file will be loaded. DEL to remove.';
  HelpArea16 := 'Load which translation-table before dialing. DEL to remove.';
  HelpArea17 := 'Alt-L to edit capture, Auto-open capture is '+OnOff(SetuArea65)+'. Use PRN or LPTx for printer';
  HelpArea18 := 'Alt-N to edit file. Notes are placed in the phone path. DEL to remove.';
  HelpArea19 := 'Minimum connect speed (0=No checking) / Last connect speed';
  HelpArea20 := 'Total time used on system / How many connects on system';
  HelpArea21 := 'Uploads from system / downloads from system in kilobytes';
  HelpArea22 := 'How much money have you used on this system';
end;

end.
