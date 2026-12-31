{ Context help strings. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit HelpList;
interface
uses Imports;
procedure FormatHelpListFiles(Arg: byte);
implementation

procedure FormatHelpListFiles(Arg: byte);
var
  Num: word;

begin
  case Arg of
    0: begin
      HelpArea := 'Video display options and color palette';
      HelpArea2 := 'Configure comport address, IRQ, speed, etc';
      HelpArea3 := 'Customise Terminate to your flavour including external programs';
      HelpArea4 := 'All kinds of ON/off toggles';
      HelpArea5 := 'Install modem: init/prefix/suffix, re-dial delay, Long Distance carrier';
      HelpArea6 := 'Paths, files, external editor/viewer';
      HelpArea7 := 'Internal/external protocol setup';
      HelpArea8 := 'Setup emulations, keyboard mappings and other terminal options';
      HelpArea9 := 'Settings used for Hostmode';
      HelpArea10 := 'Autologin options, Mini Scripts, Strings';
      HelpArea11 := 'IEMSI user profiles, location, default passwords';
      HelpArea12 := 'Settings for the EMSI point system';
      HelpArea13 := 'Editor to calculate costs of calling remote systems';
      HelpArea14 := 'Setup the fax manager';
      HelpArea15 := 'How to get Terminate PROFESSIONAL and other power programs';
    end;
    1: begin
      HelpArea := 'Define your own color or choose a complete set of colors';
      HelpArea2 := 'Check if color or monochrome and change palette at startup. 0,0 to turn off';
      HelpArea3 := 'Use distinctive sound when a window pops up or is removed';
      HelpArea4 := 'Fancy popup windows';
      HelpArea5 := 'Yes=Fast,  Only menus=Will use BIOS in terminal mode (blind),  No=Only BIOS';
      HelpArea6 := 'For old CGA adapters with snow, Only turn this ON if there is snow on screen';
      HelpArea7 := 'If nothing happens in X seconds, use screen blanker, 0=Disable';
      HelpArea8 := 'When blanking screen, On=Snake party, Off=Give up all time (timeslices)';
      HelpArea9 := 'On=If VGA or MCGA and no multitasker, then use fancy fadeout when exiting';
      HelpArea10 := 'Use external definable sound files UTILS\CONNECT.SND etc.';
      HelpArea11 := 'Auto=Autodetect, 25=force 25 lines, 43/50=force 43/50 lines, Custom=Start/Reset';
      HelpArea12 := 'Register values used to set screenmode at startup (Int 10h)';
      HelpArea13 := 'Another screenmode which can be selected from Alt-M';
      HelpArea14 := 'Register values used to reset screenmode when leaving Terminate (Int 10h)';
      HelpArea15 := 'Some emulations as VT220 is able of changing to 132 columns instead of 80';
      HelpArea16 := 'Use 43/50 lines in phonebook, and 25 lines in Terminal mode';
      HelpArea17 := 'If On then codepage 850 frame-characters always will be used, Off=AutoDetect';
      HelpArea18 := 'Run SCANMODE (made by Keld R. Hansen), detect and import all textmodes on VGA';
      HelpArea19 := 'Use intensity instead of blink/flashing colors. Does not work on all adapters.';
      HelpArea20 := 'Avoid using high ASCII characters in menus.';
    end;
    2: begin
      HelpArea := 'Complete sets of colors';
      for Num := 2 to 25 do begin
        CnstArea27View[Num] := 'Select color';
      end;
    end;
    3: begin
      HelpArea := 'Terminate';
      HelpArea2 := 'Terminate 2';
      HelpArea3 := 'A la Norton';
      HelpArea4 := 'Novell';
      HelpArea5 := 'Telix';
      HelpArea6 := 'Turbo pascal 5.5/6.0';
      HelpArea7 := 'B&W and W&B';
      HelpArea8 := 'Hercules/Ega-Vga mono';
      HelpArea9 := 'Somebody likes it';
    end;
    4: begin
      for Num := 1 to 10 do begin
        CnstArea27View[Num] := 'Select device to change. SPACE to select default/startup ('+FileArea22+')';
      end;
      HelpArea12 := 'Change UART address, IRQ and vector';
      HelpArea13 := 'Test base address for which IRQ is in use';
      HelpArea14 := 'Set all communication parameters as default';
      HelpArea15 := 'Autodetect IRQ and modems';
    end;
    5: begin
      HelpArea := 'Which async professional device to use';
      HelpArea2 := 'Which comport to use for device';
      HelpArea3 := 'The name that will be used in the previous menu and when selecting device';
      HelpArea4 := 'Default bps rate (`baud'')';
      HelpArea5 := 'If Yes, then do not change bps rate when dialing';
      HelpArea6 := 'Databits to use (normally only 8 or 7 is used) / Stopbits (normally 1) / Parity';
      HelpArea7 := 'Which phonebook should be default when selecting this device';
      HelpArea8 := 'Which costfile to use when using this device';
      HelpArea9 := 'Size of receive buffer if buffered interface in use';
      HelpArea10 := 'Size of transmit buffer if buffered interface in use';
      HelpArea11 := 'Should Xon/Xoff flow control be used';
      HelpArea12 := 'Should CTR/RTS hardware flow control be used (normally above 2400 bps)';
      HelpArea13 := 'DSR/DTR flow control: only used with VERY special installations';
      HelpArea14 := 'Fifo buffer size: 1,4,8,14 if available, 0 to always disable use';
      HelpArea15 := 'On = Fifo buffer enabled in shell, Off = Disabled';
      HelpArea16 := 'Set RTS low while writing, set to YES if you have too many retries';
      HelpArea17 := 'If more than X errors, then set RTS low while writing, 0 to disable';
      HelpArea18 := 'Which bit checks carrier detect (1,2,4,8,16,32,64,128) - 128 normally used';
      HelpArea19 := 'Which initialisation string to use when initialising this device';
      HelpArea20 := 'Restore port to same state as it was before initialising communications';
      HelpArea21 := 'Close ports and reopen after shelling (external protocols etc.)';
    end;
    6: begin
      for Num := 1 to 8 do begin
        CnstArea27View[Num] := 'Change setup for UART chip Address in Hex, IRQ/Vector in decimal.';
      end;
    end;
    7: begin
      HelpArea := 'Terminate can be customised just as you wish to meet all your special needs';
      HelpArea2 := 'Configure status bar';
      HelpArea3 := 'Setup external programs, which can be called with Ctrl+Shift F1-F10';
      HelpArea4 := 'Save configuration now';
    end;
    8: begin
      HelpArea := 'When calling external programs: if swapping out, then select swap-priority';
      HelpArea2 := 'Swap memory out when shelling to DOS';
      HelpArea3 := '0=Disable, #=flash entry in phonebook if not called in # days (Press W)';
      { Check the largest free heap block. }
      HelpArea4 := 'Size of scrollback buffer, Max 128 kb (Free: '+LongStr(maxavail div 1024)+' kb)';
      HelpArea5 := '24 hour clock or 12 hour am/pm clock';
      HelpArea6 := 'View all country and country codes that Terminate support, 1=USA, 45=Denmark';
      HelpArea7 := 'Alt-F3: How long delay between each pause, char normal used: '#13'=Return';
      HelpArea8 := 'Terminate will exit if below this value, 0 will never check diskspace';
      HelpArea9 := 'Which character to use when tagging anywhere';
      HelpArea10 := 'Which character to use in background when editing field';
      HelpArea11 := 'After '+LongStr(word(SetuArea28))+' minutes online, you will be reminded, 0=Disable';
      HelpArea12 := 'How long to keep certain windows on screen, 1/10 seconds';
      HelpArea13 := 'Halve logfile when bigger than X kilobytes, 0=disable adjustment';
      HelpArea14 := 'Exit Terminate if nothing happens in X seconds, 0=Don''t exit';
      HelpArea15 := 'Force sound ON/off within a certain period of time. Enable: 00:00 - 00:00';
      HelpArea16 := 'Generate passwords if empty field, 0=Off, 1-24=length of passwords';
      HelpArea17 := 'Values: 1'+PbSeArea57+'999'+ScrArea15+'95, Date: 01'+DialArea41+'jan'+DialArea41+'1980, Time: 23'+
  ProtArea22+'59'+ProtArea22+
    '59  Lines: '+RepeatChar(ord(CallArea16), 10);
      HelpArea18 := 'Disable drives in the filefinder, use this to turn off CD-ROM''s or slow HD''s';
      HelpArea19 := 'When starting the filemanager, scan these drives, turn slow drives off';
      HelpArea20 := 'Release scrollback buffer when calling external program';
      HelpArea21 := 'Background char in configuration and hostmode';
      HelpArea22 := 'Select between 4 undocumented ways of releasing timeslices under OS/2';
    end;
    9: begin
      for Num := 1 to 10 do begin
        CnstArea27View[Num] := 'Swap priority: XMS Extended  EMS Expanded  Disk Harddisk/Ramdrive';
      end;
    end;
    10: begin
      HelpArea := 'What to show at the start of the status line when Offline';
      HelpArea2 := 'What to show at the start of the status line when Online';
      HelpArea3 := 'What to show at the right side of the status line when Offline';
      HelpArea4 := 'What to show at the right side of the status line when Online';
    end;
    11: begin
      for Num := 1 to 12 do begin
        CnstArea27View[Num] := 'External prg. called when pressing Ctrl+Shift-F'+LongStr(Num);
        if Num<=10 then begin
          CnstArea27View[Num] := CnstArea27View[Num]+', first field is for status line';
        end;
      end;
    end;
    12: begin
      HelpArea := 'Enable support for blind people, read BLIND.DOC for more information';
      HelpArea2 := 'Flash the screen before making sounds';
      HelpArea3 := 'Enable the special transfer window for blind people, Off=Normal window';
      HelpArea4 := 'Enable/Disable sound';
      HelpArea5 := 'Play a tune at connect';
      HelpArea6 := 'Keep on beeping after filetransfer, until any key is pressed';
      HelpArea7 := 'Make a beep every time a key is pressed: a big help for some blind people';
      HelpArea8 := 'Show the scroll text in the Alt-O menu';
      HelpArea9 := 'Don''t show opening screen for faster startup. Only in PROFESSIONAL version';
      HelpArea10 := 'Enable/Disable closing screen, only in Terminate PROFESSIONAL';
      HelpArea11 := 'If you use several devices, you can select current device at startup';
      HelpArea12 := 'Jump into phonebook when starting Terminate';
      HelpArea13 := 'When a phonebook is loaded, place menubar in top at entry 1';
      HelpArea14 := 'On=Ask when change phonebook to make it current, Off=Just change';
      HelpArea15 := 'When the carrier drops, jump into the phonebook';
      HelpArea16 := 'If no entries marked and no carrier, or ESC pressed, then jump back to phonebook';
      HelpArea17 := 'On successful connect, untag phonebook entries with the same first 5 characters';
      HelpArea18 := 'Enable use of quick dialing bar when pressing Alt-D';
      HelpArea19 := 'Off: Esc=aborts+hangup, Enter=aborts  /  On: Return=aborts+hangup, Esc=aborts';
      HelpArea20 := 'If you have good eyesight you don''t 100% need this, but some like it';
      HelpArea21 := 'Turn on numlock when carrier detected and off when carrier drops';
      HelpArea22 := 'Hide the entire phone number everywhere including prefix/suffix';
    end;
    13: begin
      HelpArea := 'Save configfile when exiting. Keep this on, always!';
      HelpArea2 := 'Load/Save history file (Alt-F9)';
      HelpArea3 := 'At connect, save connect bps rate in phonebook entry (only information)';
      HelpArea4 := 'Make backup of configuration, phonebooks and note files before saving';
      HelpArea5 := 'Make extra backup of configurations .CFG, phonebooks .FON, and note files .NOT';
      HelpArea6 := 'Only use when testing (fossil drivers etc.), save phonebook before dialing';
      HelpArea7 := 'Load/Save latest scrollback buffer at startup/closedown';
      HelpArea8 := 'Load/Save latest tagfile Alt-F6 (TERMINAT.TBK) at startup/closedown';
      HelpArea9 := 'Open logfile at startup';
      HelpArea11 := 'If a capture file for a system is defined, auto open at connect';
      HelpArea12 := 'Overwrite old capture file without asking';
      HelpArea13 := 'Append to old capture file without asking';
      HelpArea14 := 'On=Save everything received, Off=Filter off control codes';
      HelpArea15 := 'To capture all keystrokes entered in terminal mode, turn this on';
      HelpArea16 := 'Use special feature to capture keystrokes and ASCII value';
      HelpArea18 := 'When browsing menus or dialing, only show passwords when actually editing them';
      HelpArea19 := 'Search PASSWORD.BAD and test if password should not be used';
      HelpArea20 := 'Encrypt configuration and phonebook, next time they are saved';
      HelpArea21 := 'Ask ARE YOU SURE? when pressing Alt-X';
      HelpArea22 := 'Ask ARE YOU SURE? when pressing Alt-H';
    end;
    14: begin
      HelpArea := 'Should the status line change when holding down Ctrl';
      HelpArea2 := 'Should the status line change when holding down Alt';
      HelpArea3 := 'Should the status line change when holding down Ctrl+Shift';
      HelpArea4 := 'Show connect baud in status line when online or Show device baud';
      HelpArea6 := 'Use mouse if present';
      HelpArea7 := 'Enable/Disable use of enhanced keyboard (F11,F12 on AT''s)';
      HelpArea10 := 'Allow flushing of diskcache''s when writing phonebooks & configuration';
      HelpArea11 := 'When uploading, Import desc. from FILES.BBS/DESCRIPT.ION into history (Alt-F9)';
      HelpArea12 := 'PROFESSIONAL ONLY. Fade down registration information in Alt-O';
      HelpArea13 := 'Mini-fileselector: On=Sort files on name, Off=Sort files on time';
      HelpArea14 := 'When calling an external program, show program and parameters on screen';
      HelpArea15 := 'Jump one down, when tagging in some menus';
      HelpArea16 := 'Enable/Disable bars and right window while transfering files';
      HelpArea17 := 'Release timeslices when transfering files, only for fast machines';
      HelpArea18 := 'Allow words to be wrapped in the Fullscreen Chatter';
      HelpArea19 := 'Capture EMSI information in EMSI.TXT, mostly used for debugging';
      HelpArea20 := 'Remove the Alt-K screen, which is displayed first time you press Alt-K';
      HelpArea22 := 'Reset all toggles to default setting';
    end;
    15: begin
      HelpArea := 'PgDn: Where to save files downloaded from other systems';
      HelpArea2 := 'PgUp: Which directory to start in when uploading, blank=Current directory';
      HelpArea3 := 'Alt-G: Where to find the script files';
      HelpArea4 := 'Alt-W: Load a default translation file at startup, press DEL to remove';
      HelpArea5 := 'Alt-D,P: Where to place phonebooks, notes, translation tables & keyboard files';
      HelpArea6 := 'Alt-L,Alt-I: Where to place capture/image files';
      HelpArea7 := 'Alt-L,Alt-I: Default name of capture/image file';
      HelpArea8 := 'Alt-4: Name of file to log activities (Network: TERMINA%NET%.LOG)';
      HelpArea9 := 'Alt-A,Alt-F,E: Filename of external editor, !M to swap out memory first';
      HelpArea10 := 'Line command is used for placing the cursor on line X in the external editor';
      HelpArea11 := 'Alt-F,V: Filename of external viewer, !M to swap out memory first';
      HelpArea12 := 'Search this path for external protocols, if no path defined in protocol setup';
      HelpArea13 := 'Alt-J: When shelling to DOS, change to this directory, blank=current';
      HelpArea14 := 'Which file to swap to. Network: SET TER=001, then use TERMINAT.%TER%';
      HelpArea15 := 'A directory where external files used by Terminate can be stored';
      HelpArea16 := 'Where to search for the manual and helpfiles (*.HLP)';
      HelpArea17 := 'This program (or batchfile), will be started after each download';
      HelpArea18 := 'This program (or batchfile), will be started after each upload';
      HelpArea19 := 'Reply packets from your QWK offline mailreader that will be deleted after upload';
      HelpArea20 := 'Where to keep semaphore files';
      HelpArea21 := 'Which semaphore file should make Terminate exit';
      HelpArea22 := 'Alt-F6,F: Location of filelists from other systems';
    end;
    16: begin
      HelpArea := 'Select either wildcards or a default download directory';
      HelpArea2 := 'Download directories, that can be selected for each phone entry';
      for Num := 4 to 22 do begin
        CnstArea27View[Num] := 'Wildcard, then which directory to download the files to';
      end;
    end;
    17: begin
      HelpArea := 'Setup internal protocols';
      HelpArea2 := 'Setup external protocols';
      HelpArea3 := 'Which protocol is default at startup';
      HelpArea4 := 'Global switch to enable/disable autodownload by any protocol';
    end;
    18: begin
      HelpArea := 'Enable/Disable each internal protocol and select hotkey';
      HelpArea2 := 'Add % to CPS rate. (5%: 240=252, 1600=1680)';
      HelpArea3 := 'How many seconds to wait before hanging up after a filetransfer';
      HelpArea4 := 'Should Terminate always hangup after a filetransfer';
      HelpArea7 := 'Allow Zmodem to use CRC-32 check, No = CRC-16';
      HelpArea8 := 'Allow Zmodem to resume/skip file-transfers';
      HelpArea9 := 'When resuming or skipping, check filedate or only check on filesize';
      HelpArea10 := 'After a successful download, touch file to current date/time';
      HelpArea11 := 'If file exists before downloading, increment filename like XXX.ARJ -=> XXX.AR1';
      HelpArea12 := 'If file exists, overwrite file always';
      HelpArea13 := 'Zmodem auto-downloading string, Alt-A for char, default=rz'#13'**'#24;
      HelpArea14 := 'Enter protocol selection when uploading with Zmodem automatic';
      HelpArea16 := 'Setup how to translate/receive ASCII transfers';
    end;
    19: begin
      for Num := 1 to 10 do begin
        CnstArea27View[Num] := 'Press SPACE to toggle use, press RETURN to change hotkey';
      end;
    end;
    20: begin
      HelpArea3 := 'Strip all characters above #127';
      HelpArea4 := 'Should remote be allowed to abort, '#24' is Ctrl-X, #0 = never abort';
      HelpArea8 := 'Should you be able to see what you are sending';
      HelpArea9 := 'Expand blank lines to a space, otherwise some editors will abort';
      HelpArea10 := 'How long to wait between each line';
      HelpArea11 := 'How long to wait between each character';
      HelpArea12 := 'How to translate carriage returns #13';
      HelpArea13 := 'How to translate line feed #10';
      HelpArea17 := HelpArea12;
      HelpArea18 := HelpArea13;
    end;
    21: begin
      for Num := 1 to 12 do begin
        CnstArea27View[Num] := 'External protocol  ^'+LongStr(word(ord(ModeArea39)))+'SPACE^'+LongStr(word(ord(
  UserArea32)))+
    ' to toggle use  ^'+LongStr(word(ord(ModeArea39)))+'þ^'+LongStr(word(ord(UserArea32)))+' = Enabled';
      end;
    end;
    22: begin
      HelpArea := 'Name of protocol';
      HelpArea2 := 'Description of protocol';
      HelpArea3 := 'If no path, protocol path will be added first (filefinder: C:DSZ.*)';
      HelpArea4 := 'Ask filenames before downloading, only use with very old protocols';
      HelpArea5 := 'Change to upload directory before uploading or use complete path';
      HelpArea6 := 'If protocol cannot download directly into a path, change to path instead';
      HelpArea7 := 'Can protocol be used to transfer several files in one session';
      HelpArea8 := 'Which key do you want to use in up/download-menu';
      HelpArea11 := 'Which parameters does protocol require to upload';
      HelpArea12 := 'Which parameters does protocol require to download';
      HelpArea13 := 'Can protocol be used for autodownload (start protocol automatic)';
      HelpArea14 := 'Which string should Terminate test on, if autodownload is enabled';
      HelpArea15 := 'You can input the autostring in HEX digits instead';
    end;
    23: begin
      HelpArea := 'Which Terminal setting should be used at startup';
      HelpArea2 := 'Change emulations, setting, options for Terminal mode';
      HelpArea3 := 'Edit a keyboard layout file, F-keys, Ctrl-Key, Cursor Keys etc.';
      HelpArea4 := 'Setup Doorway remote control options';
      HelpArea5 := 'Set all terminal settings to default startup values';
    end;
    24: begin
      HelpArea := 'Which emulation to use with this terminal';
      HelpArea2 := 'A small comment that will be shown in the terminal menu';
      HelpArea3 := 'What keyboard layout file to load, when this terminal is used, DEL = Remove';
      HelpArea4 := 'Show the status line when using this terminal';
      HelpArea5 := 'Which color should be default when using this terminal';
      HelpArea6 := 'Force numlock on/off or unchanged';
      HelpArea7 := 'Setup various options for the emulation selected';
    end;
    25: begin
      HelpArea := 'Scroll one line up, if screen is full, Off will also not wrap the lines';
      HelpArea2 := 'Alt-E: Echo characters on screen (half duplex)';
      HelpArea3 := 'Alt-5: Add a linefeed (ASCII #10) when receiving a carriage return (ASCII #13)';
      HelpArea4 := 'Remove everything above ASCII #127';
      HelpArea5 := 'When backspace pressed, No means cursor moves back one without erasing the char.';
      HelpArea6 := 'Ignore any incoming NULLs (ASCII #0)';
      HelpArea7 := 'Allow ANSImusic when using this terminal';
      HelpArea8 := 'Center screen if more than 80 columns';
      HelpArea9 := 'Send ANSI cursor position, when requested by other end';
    end;
    26: begin
      HelpArea := 'Select the codepage for your national characters';
      HelpArea2 := 'Relaxed mode will allow 8 bit characters';
      HelpArea3 := 'When backspace pressed, No means cursor moves back one without erasing the char.';
      HelpArea4 := 'Scroll one line up, if screen is full, Off will also not wrap the lines';
      HelpArea5 := 'Allow end of line wrapping to next line';
      HelpArea6 := 'Alt-5: Add a linefeed (ASCII #10) when receiving a carriage return (ASCII #13)';
      HelpArea7 := 'Select terminal ID to return to host when asked';
    end;
    27: begin
      FormatHelpListFiles(26);
      HelpArea8 := 'Which keyboard ID to return to host';
      HelpArea9 := 'Which file or printer use for VT220 print commands';
      HelpArea10 := 'Allow host to re-program function keys';
    end;
    28: begin
      HelpArea := 'Where all host related files are to be found';
      HelpArea2 := 'Init string to send when hostmode is started, ATS0=0H0^M is normally used';
      HelpArea3 := 'If the system is open, anyone can log on - otherwise only defined users allowed';
      HelpArea4 := 'Where normal users can download files from';
      HelpArea5 := 'Where all uploads from users will be saved';
      HelpArea6 := 'With this password, Supervisors can shut down Hostmode';
      HelpArea7 := 'Allow sound in hostmode - does not overwrite global sound time';
      HelpArea8 := 'How many ring before answering';
      HelpArea9 := 'How long to wait before calling back, security wait';
      HelpArea10 := 'Allow fax receive in hostmode';
      HelpArea11 := 'Send this string to modem after the Host init string';
      HelpArea12 := 'When this string detected, internal or external fax receive program starts';
      HelpArea13 := 'Use the internal fax receive in Terminate or the external program on next line';
      HelpArea14 := 'Command to start an EXTERNAL fax-receive program';
      HelpArea15 := 'What should happend when the user''s subscription expire';
      HelpArea16 := 'Settings for new users';
      HelpArea17 := 'Program or batchfile to run whenever a user logs off';
      HelpArea18 := 'External utilities to be run by users';
      HelpArea19 := 'Show public menu at startup or force for normal users';
      HelpArea20 := 'Which device to use for the host mode';
      HelpArea21 := 'Create DOOR.SYS and DORINFO1.DEF when calling external programs';
    end;
    29: begin
      HelpArea := 'User name asked at login';
      HelpArea2 := 'Password used to access this record';
      HelpArea3 := 'Which security level for this record';
      HelpArea4 := 'Which organisation or company does user belong to';
      HelpArea5 := 'First address line';
      HelpArea6 := 'Second address line';
      HelpArea7 := 'Third address line';
      HelpArea8 := 'Any comment you want to remember about this user';
      HelpArea9 := 'Phone number for users data line';
      HelpArea10 := 'Phone number for users voice line';
      HelpArea11 := 'When does his subscription expire, DEL to remove';
      HelpArea12 := 'First date the user called you, DEL to remove';
      HelpArea13 := 'Last date/time the user called you, DEL to remove';
      HelpArea14 := 'How much time is the user allowed online per day. 0=Unlimited';
      HelpArea15 := 'How much time have the user used today';
      HelpArea16 := 'If Guest then time per day is not used, and setup cannot be changed';
      HelpArea17 := 'Call back settings';
      HelpArea18 := 'Private path where ONLY this user can upload/download';
    end;
    30: begin
      HelpArea := 'Time to wait for line to settle down in 1/10 second';
      HelpArea2 := 'How many seconds maximum to try autologon';
      HelpArea3 := 'Name, password strings';
      HelpArea4 := 'Select Mini Script to use at login';
    end;
    32: begin
      for Num := 1 to 16 do begin
        CnstArea27View[Num] := 'System type and Mini-Script to use when logging in';
      end;
    end;
    31: begin
      for Num := 1 to 20 do begin
        CnstArea27View[Num] := 'Name-questions and password-questions when using autologin';
      end;
    end;
    33: begin
      HelpArea := 'Calculate approximate costs spend on calling';
      HelpArea2 := 'Use this file to calculate costs';
      HelpArea3 := 'You can define different costfiles to use for different devices';
      HelpArea4 := 'You should not need more than 3 costfiles';
      HelpArea5 := 'US,DM,Kr. used when showing costs';
      HelpArea6 := 'When printing units: 0=1000, 1=100'+ScrArea15+'0, 2=10'+ScrArea15+'00, 3=1'+ScrArea15+'000 or 4=1'+
  ScrArea15+'0000';
      HelpArea7 := 'Edit the cost files, using the internal editor';
      HelpArea8 := 'Edit the cost files, using the external editor';
      HelpArea9 := 'Show costs at connect if costs > 0 units';
      HelpArea10 := 'Show costs/time after a call';
      HelpArea11 := 'Show costs at connect when using the pointsystem';
      HelpArea12 := 'Show costs at connect when sending faxes';
      HelpArea13 := 'Show warning message when maximum costs for current day was exceeded, 0=Disable';
      HelpArea14 := 'String used for secondary currency';
      HelpArea15 := 'For calculating secondary currency. 1000=100%, 753=75,3%, 2503=250,3% 0=Disable';
      HelpArea16 := 'Save the trouble and let Terminate do the calculation';
      HelpArea17 := 'Setup default keyword values for your cost calculation';
    end;
    34: begin
      HelpArea := 'Add this amount every time you dial even on aborted dials';
      HelpArea2 := 'When connecting add this to total costs';
      HelpArea3 := 'If you get a connection this is the minimum costs you will be charged';
      HelpArea4 := 'Ask to hang up when max costs is exceeded value, 0 = Not in use';
      HelpArea5 := 'Time your modem/device uses to negotiate the connection';
      HelpArea6 := 'If your phone company charges in whole minutes use 60 seconds here';
      HelpArea7 := 'Start calculating as soon as the number is dialed';
      HelpArea8 := '0=Use units/min, otherwise amount to add every period';
      HelpArea9 := 'How many percent discount will you get';
    end;
    35: begin
      SetMoreHelpSystem;
    end;
    36: begin
      HelpArea := 'Normal operations require Echo OFF';
      HelpArea2 := 'Strip bit 7 from incoming data';
      HelpArea3 := 'Should Backspace delete character or just move cursor one position back';
      HelpArea4 := 'Color of entry in phonebook';
    end;
  end;
end;

end.
