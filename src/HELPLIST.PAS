{ Context help strings. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit HelpList;
interface
uses TTypes;
procedure FormatHelpListFiles(Arg: byte);
implementation
uses Dos, Overlay, TermCnst, TermVars, MoreHelp, StrUtil;
var
  ModeBufBuffer: array[0..1] of TStr80 absolute ModeBuf;
  DialFlag12View: TStr1 absolute DialFlag12;
  ZoneFlagView: TStr1 absolute ZoneFlag;
  UIFlag31View: TStr1 absolute UIFlag31;
  InfoFlag30View: TStr1 absolute InfoFlag30;
{ Format help list files. }
procedure FormatHelpListFiles(Arg: byte);
var
  Buf194: array[1..2] of byte;
  Num6: word absolute Buf194;
begin
  case Arg of
    0: begin
      HelpArea3 := 'Video display options and color palette';
      HelpArea4 := 'Configure comport address, IRQ, speed, etc';
      HelpArea5 := 'Customise Terminate to your flavour including external programs';
      HelpArea6 := 'All kinds of ON/off toggles';
      HelpArea7 := 'Install modem: init/prefix/suffix, re-dial delay, Long Distance carrier';
      HelpArea8 := 'Paths, files, external editor/viewer';
      HelpArea9 := 'Internal/external protocol setup';
      HelpArea10 := 'Setup emulations, keyboard mappings and other terminal options';
      HelpArea11 := 'Settings used for Hostmode';
      HelpArea12 := 'Autologin options, Mini Scripts, Strings';
      HelpArea13 := 'IEMSI user profiles, location, default passwords';
      HelpArea14 := 'Settings for the EMSI point system';
      HelpArea15 := 'Editor to calculate costs of calling remote systems';
      HelpArea16 := 'How to get Terminate PROFESSIONAL and other power programs';
      HelpArea17 := 'Write configuration to disk, autosave is enabled by default';
    end;
    1: begin
      HelpArea3 := 'Define your own color or choose a complete set of colors';
      HelpArea4 := 'Check if color or monochrome and change palette at startup. 0,0 to turn off';
      HelpArea5 := 'Use distinctive sound when a window pops up or is removed';
      HelpArea6 := 'Fancy popup windows';
      HelpArea7 := 'Yes=Fast,  Only menus=Will use BIOS in terminal mode (blind),  No=Only BIOS';
      HelpArea8 := 'For old CGA adapters with snow, Only turn this ON if there is snow on screen';
      HelpArea9 := 'If nothing happens in X seconds, use screen blanker, 0=Disable';
      HelpArea10 := 'When blanking screen, On=Snake party, Off=Give up all time (timeslices)';
      HelpArea11 := 'On=If VGA or MCGA and no multitasker, then use fancy fadeout when exiting';
      HelpArea12 := 'If screen columns are more than 80 characters then centre display';
      HelpArea13 := 'Auto=Autodetect, 25=force 25 lines, 43/50=force 43/50 lines, Custom=Start/Reset';
      HelpArea14 := 'Register values used to set screenmode at startup (Int 10h)';
      HelpArea15 := 'Another screenmode which can be selected from Alt-M';
      HelpArea16 := 'Register values used to reset screenmode when leaving Terminate (Int 10h)';
      HelpArea17 := 'Use 43/50 lines in phonebook, and 25 lines in Terminal mode';
      HelpArea18 := 'If On then codepage 850 frame-characters always will be used, Off=AutoDetect';
      HelpArea19 := 'Run SCANMODE (made by Keld R. Hansen), detect and import all textmodes on VGA';
      HelpArea20 := 'Use intensity instead of blink/flashing colors. Does not work on all adapters.';
      HelpArea21 := 'Avoid using high ASCII characters in menus.';
      HelpArea22 := 'Use external definable sound files UTILS\CONNECT.SND etc.';
    end;
    2: begin
      HelpArea3 := 'Complete sets of colors';
      for Num6 := 2 to 25 do begin
        ModeBufBuffer[Num6] := 'Select color';
      end;
    end;
    3: begin
      HelpArea3 := 'Terminate';
      HelpArea4 := 'Terminate 2';
      HelpArea5 := 'A la Norton';
      HelpArea6 := 'Novell';
      HelpArea7 := 'Telix';
      HelpArea8 := 'Turbo pascal 5.5/6.0';
      HelpArea9 := 'B&W and W&B';
      HelpArea10 := 'Hercules/Ega-Vga mono';
      HelpArea11 := 'Somebody likes it';
    end;
    4: begin
      for Num6 := 1 to 10 do begin
        ModeBufBuffer[Num6] := 'Select device to change. SPACE to select default/startup ('+chr(FileFlag15)+')';
      end;
      HelpArea14 := 'Change UART address, IRQ and vector';
      HelpArea15 := 'Test base address for which IRQ is in use';
      HelpArea16 := 'Set all communication parameters as default';
      HelpArea17 := 'Autodetect IRQ and modems';
    end;
    5: begin
      HelpArea3 := 'Which async professional device to use';
      HelpArea4 := 'Which comport to use for device';
      HelpArea5 := 'The name that will be used in the previous menu and when selecting device';
      HelpArea6 := 'Default bps rate (`baud'')';
      HelpArea7 := 'If Yes, then do not change bps rate when dialing';
      HelpArea8 := 'Databits to use (normally only 8 or 7 is used) / Stopbits (normally 1) / Parity';
      HelpArea9 := 'Which phonebook should be default when selecting this device';
      HelpArea10 := 'Which costfile to use when using this device';
      HelpArea11 := 'Size of receive buffer if buffered interface in use';
      HelpArea12 := 'Size of transmit buffer if buffered interface in use';
      HelpArea13 := 'Should Xon/Xoff flow control be used';
      HelpArea14 := 'Should CTR/RTS hardware flow control be used (normally above 2400 bps)';
      HelpArea15 := 'DSR/DTR flow control: only used with VERY special installations';
      HelpArea16 := 'Fifo buffer size: 1,4,8,14 if available, 0 to always disable use';
      HelpArea17 := 'On = Fifo buffer enabled in shell, Off = Disabled';
      HelpArea18 := 'Set RTS low while writing, set to YES if you have too many retries';
      HelpArea19 := 'If more than X errors, then set RTS low while writing, 0 to disable';
      HelpArea20 := 'Which bit checks carrier detect (1,2,4,8,16,32,64,128) - 128 normally used';
      HelpArea21 := 'Which initialisation string to use when initialising this device';
      HelpArea22 := 'Restore port to same state as it was before initialising communications';
      HelpArea23 := 'Close ports and reopen after shelling (external protocols etc.)';
    end;
    6: begin
      for Num6 := 1 to 8 do begin
        ModeBufBuffer[Num6] := 'Change setup for UART chip all in HEX numbers (0,1,..,9,A,B,C,D,E,F)';
      end;
    end;
    7: begin
      HelpArea3 := 'Terminate can be customised just as you wish to meet all your special needs';
      HelpArea4 := 'Configure status bar';
      HelpArea5 := 'Setup external programs, which can be called with Ctrl+Shift F1-F10';
    end;
    8: begin
      HelpArea3 := 'When calling external programs: if swapping out, then select swap-priority';
      HelpArea4 := 'Swap memory out when shelling to DOS';
      HelpArea5 := '0=Disable, #=flash entry in phonebook if not called in # days (Press W)';
      HelpArea6 := 'Size of scrollback buffer, Max 128 kb (Free: '+LongStr(maxavail div 1024)+' kb)';
      HelpArea7 := '24 hour clock or 12 hour am/pm clock';
      HelpArea8 := 'View all country and country codes that Terminate support, 1=USA, 45=Denmark';
      HelpArea9 := 'Alt-F3: How long delay between each pause, char normal used: '#13'=Return';
      HelpArea10 := 'Terminate will exit if below this value, 0 will never check diskspace';
      HelpArea11 := 'Which character to use when tagging anywhere';
      HelpArea12 := 'Which character to use in background when editing field';
      HelpArea13 := 'After '+LongStr(SetuFlag17)+' minutes online, you will be reminded, 0=Disable';
      HelpArea14 := 'How long to keep certain windows on screen, 1/10 seconds';
      HelpArea15 := 'Halve logfile when bigger than X kilobytes, 0=disable adjustment';
      HelpArea16 := 'Exit Terminate if nothing happens in X seconds, 0=Don''t exit';
      HelpArea17 := 'Force sound ON/off within a certain period of time. Enable: 00:00 - 00:00';
      HelpArea18 := 'Generate passwords if empty field, 0=Off, 1-24=length of passwords';
      HelpArea19 := 'Values: 1'+InfoFlag30View+'999'+UIFlag31View+'95, Date: 01'+DialFlag12View+'jan'+DialFlag12View+
  '1980, Time: 23'+ZoneFlagView+
'59'+ZoneFlagView+'59  Lines: '+RepeatChar(CallFlag3, 10);
      HelpArea20 := 'Disable drives in the filefinder, use this to turn off CD-ROM''s or slow HD''s';
      HelpArea21 := 'When starting the filemanager, scan these drives, turn slow drives off';
      HelpArea22 := 'Release scrollback buffer when calling external program';
      HelpArea23 := 'Background char in configuration and hostmode';
    end;
    9: begin
      for Num6 := 1 to 10 do begin
        ModeBufBuffer[Num6] := 'Swap priority: XMS Extended  EMS Expanded  Disk Harddisk/Ramdrive';
      end;
    end;
    10: begin
      HelpArea3 := 'What to show at the start of the status line when Offline';
      HelpArea4 := 'What to show at the start of the status line when Online';
      HelpArea5 := 'What to show at the right side of the status line when Offline';
      HelpArea6 := 'What to show at the right side of the status line when Online';
    end;
    11: begin
      for Num6 := 1 to 12 do begin
        ModeBufBuffer[Num6] := 'External prg. called when pressing Ctrl+Shift-F'+LongStr(Num6);
        if Num6<=10 then begin
          ModeBufBuffer[Num6] := ModeBufBuffer[Num6]+', first field is for status line';
        end;
      end;
    end;
    12: begin
      HelpArea3 := 'Enable support for blind people, read BLIND.DOC for more information';
      HelpArea4 := 'Flash the screen before making sounds';
      HelpArea6 := 'Enable/Disable sound';
      HelpArea7 := 'Play a tune at connect';
      HelpArea8 := 'Keep on beeping after filetransfer, until any key is pressed';
      HelpArea9 := 'Make a beep every time a key is pressed: a big help for some blind people';
      HelpArea11 := 'Don''t show opening screen for faster startup. Only in PROFESSIONAL version';
      HelpArea12 := 'Enable/Disable closing screen, only in Terminate PROFESSIONAL';
      HelpArea13 := 'If you use several devices, you can select current device at startup';
      HelpArea14 := 'Jump into phonebook when starting Terminate';
      HelpArea15 := 'When a phonebook is loaded, place menubar in top at entry 1';
      HelpArea16 := 'On=Ask when change phonebook to make it current, Off=Just change';
      HelpArea17 := 'When the carrier drops, jump into the phonebook';
      HelpArea18 := 'If no entries marked and no carrier, or ESC pressed, then jump back to phonebook';
      HelpArea19 := 'On successful connect, untag phonebook entries with the same first 5 characters';
      HelpArea20 := 'Enable use of quick dialing bar when pressing Alt-D';
      HelpArea21 := 'Off: Esc=aborts+hangup, Enter=aborts  /  On: Return=aborts+hangup, Esc=aborts';
      HelpArea22 := 'If you have good eyesight you don''t 100% need this, but some like it';
    end;
    13: begin
      HelpArea3 := 'Save configfile when exiting. Keep this on, always!';
      HelpArea4 := 'Load/Save history file (Alt-F9)';
      HelpArea5 := 'At connect, save connect bps rate in phonebook entry (only information)';
      HelpArea6 := 'Make backup of configuration, phonebooks and note files before saving';
      HelpArea7 := 'Make extra backup of configurations .CFG, phonebooks .FON, and note files .NOT';
      HelpArea8 := 'Only use when testing (fossil drivers etc.), save phonebook before dialing';
      HelpArea9 := 'Load/Save latest scrollback buffer at startup/closedown';
      HelpArea10 := 'Load/Save latest tagfile Alt-F6 (TERMINAT.TBK) at startup/closedown';
      HelpArea11 := 'Open logfile at startup';
      HelpArea13 := 'If a capture file for a system is defined, auto open at connect';
      HelpArea14 := 'Overwrite old capture file without asking';
      HelpArea15 := 'Append to old capture file without asking';
      HelpArea16 := 'On=Save everything received, Off=Filter off control codes';
      HelpArea17 := 'To capture all keystrokes entered in terminal mode, turn this on';
      HelpArea18 := 'Use special feature to capture keystrokes and ASCII value';
      HelpArea20 := 'When browsing menus or dialing, only show passwords when actually editing them';
      HelpArea21 := 'Search PASSWORD.BAD and test if password should not be used';
      HelpArea22 := 'Encrypt configuration and phonebook, next time they are saved';
      HelpArea23 := 'Ask ARE YOU SURE? when pressing Alt-X';
      HelpArea24 := 'Ask ARE YOU SURE? when pressing Alt-H';
    end;
    14: begin
      HelpArea3 := 'Should the status line change when holding down Ctrl';
      HelpArea4 := 'Should the status line change when holding down Alt';
      HelpArea5 := 'Should the status line change when holding down Ctrl+Shift';
      HelpArea6 := 'Show connect baud in status line when online or Show device baud';
      HelpArea8 := 'Use mouse if present';
      HelpArea9 := 'Enable/Disable use of enhanced keyboard (F11,F12 on AT''s)';
      HelpArea11 := 'Send ANSI cursor position, when requested by other end';
      HelpArea12 := 'Allow flushing of diskcache''s when writing phonebooks & configuration';
      HelpArea13 := 'When uploading, Import desc. from FILES.BBS/DESCRIPT.ION into history (Alt-F9)';
      HelpArea14 := 'PROFESSIONAL ONLY. Fade down registration information in Alt-O';
      HelpArea15 := 'Mini-fileselector: On=Sort files on name, Off=Sort files on time';
      HelpArea16 := 'When calling an external program, show program and parameters on screen';
      HelpArea17 := 'Jump one down, when tagging in some menus';
      HelpArea18 := 'Enable/Disable bars and right window while transfering files';
      HelpArea19 := 'Release timeslices when transfering files, only for fast machines';
      HelpArea20 := 'Allow words to be wrapped in the Fullscreen Chatter';
      HelpArea21 := 'Capture EMSI information in EMSI.TXT, mostly used for debugging';
      HelpArea22 := 'Remove the Alt-K screen, which is displayed first time you press Alt-K';
      HelpArea24 := 'Reset all toggles to default setting';
    end;
    15: begin
      HelpArea3 := 'PgDn: Where to save files downloaded from other systems';
      HelpArea4 := 'PgUp: Which directory to start in when uploading, blank=Current directory';
      HelpArea5 := 'Alt-G: Where to place scripts - we''re making the script language now...';
      HelpArea6 := 'Alt-W: Load a default translation file at startup, press DEL to remove';
      HelpArea7 := 'Alt-D,P: Where to place phonebooks, notes, translation tables & keyboard files';
      HelpArea8 := 'Alt-L,Alt-I: Where to place capture/image files';
      HelpArea9 := 'Alt-L,Alt-I: Default name of capture/image file';
      HelpArea10 := 'Alt-4: Name of file to log activities (Network: TERMINA%NET%.LOG)';
      HelpArea11 := 'Alt-A,Alt-F,E: Filename of external editor, !M to swap out memory first';
      HelpArea12 := 'Line command is used for placing the cursor on line X in the external editor';
      HelpArea13 := 'Alt-F,V: Filename of external viewer, !M to swap out memory first';
      HelpArea14 := 'Search this path for external protocols, if no path defined in protocol setup';
      HelpArea15 := 'Alt-J: When shelling to DOS, change to this directory, blank=current';
      HelpArea16 := 'Which file to swap to. Network: SET TER=001, then use TERMINAT.%TER%';
      HelpArea17 := 'A directory where external files used by Terminate can be stored';
      HelpArea18 := 'Where to search for the manual and helpfiles (*.HLP)';
      HelpArea19 := 'This program (or batchfile), will be started after each download';
      HelpArea20 := 'This program (or batchfile), will be started after each upload';
      HelpArea21 := 'Reply packets from your QWK offline mailreader that will be deleted after upload';
      HelpArea22 := 'Where to keep semaphore files';
      HelpArea23 := 'Which semaphore file should make Terminate exit';
      HelpArea24 := 'Alt-F6,F: Location of filelists from other systems';
    end;
    16: begin
      HelpArea3 := 'Select either wildcards or a default download directory';
      for Num6 := 2 to 4 do begin
        ModeBufBuffer[Num6] := 'Download directory, that can be selected for each phone entry';
      end;
      for Num6 := 6 to 21 do begin
        ModeBufBuffer[Num6] := 'First wildcard, then which directory to download the files to';
      end;
    end;
    17: begin
      HelpArea3 := 'Setup internal protocols';
      HelpArea4 := 'Setup external protocols';
      HelpArea5 := 'Which protocol is default at startup';
      HelpArea6 := 'Global switch to enable/disable autodownload by any protocol';
    end;
    18: begin
      HelpArea3 := 'Enable/Disable each internal protocol and select hotkey';
      HelpArea4 := 'Add % to CPS rate. (5%: 240=252, 1600=1680)';
      HelpArea5 := 'How many seconds to wait before hanging up after a filetransfer';
      HelpArea6 := 'Should Terminate always hangup after a filetransfer';
      HelpArea9 := 'Allow Zmodem to use CRC-32 check, nobody uses CRC-16 anymore';
      HelpArea10 := 'Allow Zmodem to resume/skip file-transfers';
      HelpArea11 := 'When resuming or skipping, check filedate or only check on filesize';
      HelpArea12 := 'After a successful download, touch file to current date/time';
      HelpArea13 := 'If file exists before downloading, increment filename like XXX.ARJ -=> XXX.AR1';
      HelpArea14 := 'If file exists, overwrite file always';
      HelpArea15 := 'Zmodem auto-downloading string, Alt-A for char, default=rz'#13'**'#24;
      HelpArea16 := 'Enter protocol selection when uploading with Zmodem automatic';
      HelpArea18 := 'Setup how to translate/receive ASCII transfers';
    end;
    19: begin
      for Num6 := 1 to 10 do begin
        ModeBufBuffer[Num6] := 'Press SPACE to toggle use, press RETURN to change hotkey';
      end;
    end;
    20: begin
      HelpArea5 := 'Strip all characters above #127';
      HelpArea6 := 'Should remote be allowed to abort, '#24' is Ctrl-X, #0 = never abort';
      HelpArea10 := 'Should you be able to see what you are sending';
      HelpArea11 := 'Expand blank lines to a space, otherwise some editors will abort';
      HelpArea12 := 'How long to wait between each line';
      HelpArea13 := 'How long to wait between each character';
      HelpArea14 := 'How to translate carriage returns #13';
      HelpArea15 := 'How to translate line feed #10';
      HelpArea19 := HelpArea14;
      HelpArea20 := HelpArea15;
    end;
    21: begin
      for Num6 := 1 to 12 do begin
        ModeBufBuffer[Num6] := 'External protocol  ^'+LongStr(FileFlag14)+'SPACE^'+LongStr(UserFlag9)+
' to toggle use  ^'+LongStr(FileFlag14)+'þ^'+LongStr(UserFlag9)+' = Enabled';
      end;
    end;
    22: begin
      HelpArea3 := 'Name of protocol';
      HelpArea4 := 'Description of protocol';
      HelpArea5 := 'If no path, protocol path will be added first (filefinder: C:DSZ.*)';
      HelpArea6 := 'Ask filenames before downloading, only use with very old protocols';
      HelpArea7 := 'Change to upload directory before uploading or use complete path';
      HelpArea8 := 'If protocol cannot download directly into a path, change to path instead';
      HelpArea9 := 'Can protocol be used to transfer several files in one session';
      HelpArea10 := 'Which key do you want to use in up/download-menu';
      HelpArea13 := 'Which parameters does protocol require to upload';
      HelpArea14 := 'Which parameters does protocol require to download';
      HelpArea15 := 'Can protocol be used for autodownload (start protocol automatic)';
      HelpArea16 := 'Which string should Terminate test on, if autodownload is enabled';
      HelpArea17 := 'You can input the autostring in HEX digits instead';
    end;
    23: begin
      HelpArea3 := 'Which Terminal setting should be used at startup';
      HelpArea4 := 'Change emulations, setting, options for Terminal mode';
      HelpArea5 := 'Edit a keyboard layout file, F-keys, Ctrl-Key, Cursor Keys etc.';
    end;
    24: begin
      HelpArea3 := 'Which emulation to use with this terminal';
      HelpArea4 := 'A small comment that will be shown in the terminal menu';
      HelpArea5 := 'What keyboard layout file to load, when this terminal is used, DEL = Remove';
      HelpArea6 := 'Scroll one line up, if screen is full, Off will also not wrap the lines';
      HelpArea7 := 'Alt-E: Echo characters on screen (half duplex)';
      HelpArea8 := 'Alt-5: Add a linefeed (ASCII #10) when receiving a carriage return (ASCII #13)';
      HelpArea9 := 'Remove everything above ASCII #127';
      HelpArea10 := 'When backspace pressed, NO means cursor moves back one without erasing the char.';
      HelpArea11 := 'Ignores any incoming NULLs (ASCII #0)';
      HelpArea12 := 'Show the status line when using this terminal';
      HelpArea13 := 'Allow ANSImusic when using this terminal';
    end;
    25: begin
      HelpArea3 := 'Init string to send when hostmode is started, ATS0=0H0^M is normally used';
      HelpArea4 := 'If the system is open, anyone can log on - otherwise only defined users allowed';
      HelpArea5 := 'Where normal users can download files from';
      HelpArea6 := 'Where all uploads from users will be saved';
      HelpArea7 := 'With this password, Supervisors can shut down Hostmode';
      HelpArea8 := 'Allow sound in hostmode - does not overwrite global sound time';
      HelpArea9 := 'How many ring before answering';
      HelpArea10 := 'How long to wait before calling back, security wait';
      HelpArea11 := 'Allow fax receive in hostmode';
      HelpArea12 := 'Send this string to modem after the Host init string';
      HelpArea13 := 'When this string detected, internal or external fax receive program starts';
      HelpArea14 := 'Use the internal fax receive in Terminate or the external program on next line';
      HelpArea15 := 'Command to start an EXTERNAL fax-receive program';
      for Num6 := 14 to 16 do begin
        ModeBufBuffer[Num6] := 'External utility that can be called by a Supervisor. Short desc. / Command';
      end;
    end;
    26: begin
      HelpArea3 := 'Time to wait for line to settle down in 1/10 second';
      HelpArea4 := 'How many seconds maximum to try autologon';
      HelpArea5 := 'Name, password strings';
      HelpArea6 := 'Select Mini Script to use at login';
    end;
    28: begin
      for Num6 := 1 to 16 do begin
        ModeBufBuffer[Num6] := 'System type and Mini-Script to use when logging in';
      end;
    end;
    27: begin
      for Num6 := 1 to 20 do begin
        ModeBufBuffer[Num6] := 'Name-questions and password-questions when using autologin';
      end;
    end;
    29: begin
      HelpArea3 := 'Calculate how much money you have used on the systems';
      HelpArea4 := 'Use this file to calculate costs';
      HelpArea5 := 'You can define different costfiles to use for different devices';
      HelpArea6 := 'Hopefully nobody will need more than 3 costfiles';
      HelpArea7 := 'Show costs at connect if costs > 0 units';
      HelpArea8 := 'Show costs/time after a call';
      HelpArea9 := 'Start calculating as soon as the number is dialed';
      HelpArea10 := 'US,DM,Kr. used when showing costs';
      HelpArea11 := 'When printing units: 0=1000, 1=100'+UIFlag31View+'0, 2=10'+UIFlag31View+'00, 3=1'+UIFlag31View+'000';
      HelpArea12 := '0=Use units/min, X=amount to add every Y second. Y=Costs in editor';
      HelpArea13 := 'Ask to hang up when max costs is exceeded value, 0 = Disable';
      HelpArea14 := 'Show warning message when maximum costs for current day was exceeded, 0=Disable';
      HelpArea15 := 'Edit the cost files, using the internal editor';
      HelpArea16 := 'Edit the cost files, using the external editor';
      HelpArea17 := 'String used for secondary currency';
      HelpArea18 := 'For calculating secondary currency. 1000=100%, 753=75,3%, 2503=250,3% 0=Disable';
      HelpArea19 := 'Save the trouble and let Terminate do the calculation';
    end;
    30: begin
      SetMoreHelpSystem;
    end;
    31: begin
      HelpArea3 := 'Normal operations require Echo OFF';
      HelpArea4 := 'Strip bit 7 from incoming data';
      HelpArea5 := 'Should Backspace delete character or just move cursor one position back';
      HelpArea6 := 'Color of entry in phonebook';
    end;
  end;
end;
end.
