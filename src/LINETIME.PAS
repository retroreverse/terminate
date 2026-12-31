{ Line timing. }
{$G+,A+}
unit LineTime;
interface
uses TTypes, TermVars, Dos, TermCnst, NumbRemo, StriMess;
type
  TItems = array[0..801] of TStr80;
var
  PbSeArea54Text: String absolute PbSeArea54;
  ScrArea33Text: String absolute ScrArea33;
  DialArea25Text: String absolute DialArea25;
  WritArea103Text: String absolute WritArea103;
  LineArea22View: TStr80 absolute LineArea22;
  ModeArea15View: TItems absolute ModeArea15;
procedure LineTimeOpenLine(Arg: Byte);
implementation

{$F+}
procedure LineTimeOpenLine(Arg: Byte);
var
  Idx: Integer;
  Num: Word absolute Idx;
begin
  case Arg of
    0:
      begin
        LineArea := 'Video display options and color palette';
        LineArea2 := 'Configure comport address, IRQ, speed, etc';
        LineArea3 := 'Customise Terminate to your flavour including external programs';
        LineArea4 := 'All kinds of ON/off toggles';
        LineArea5 := ('Install modem: init/prefix/suffix, '+'re-dial delay, Long Distance carrier');
        LineArea6 := 'Paths, files, external editor/viewer';
        LineArea7 := 'Internal/external protocol setup';
        LineArea8 := 'Setup emulations, keyboard mappings and other terminal options';
        LineArea9 := 'Settings used for Hostmode';
        LineArea10 := 'Autologin options, Mini Scripts, Strings';
        LineArea11 := 'IEMSI user profiles, location, default passwords';
        LineArea12 := 'Settings for the EMSI point system';
        LineArea13 := 'Editor to calculate costs of calling remote systems';
        LineArea14 := 'Setup the fax manager';
        LineArea15 := 'How to get Terminate PROFESSIONAL and other power programs';
      end;
    1:
      begin
        LineArea := 'Define your own color or choose a complete set of colors';
        LineArea2 := ('Check if color or monochrome and chan'+'ge palette at startup. 0,0 to turn off');
        LineArea3 := 'Use distinctive sound when a window pops up or is removed';
        LineArea4 := 'Fancy popup windows';
        LineArea5 := ('Yes=Fast,  Only menus=Will use BIOS i'+'n terminal mode (blind),  No=Only BIOS');
        LineArea6 := ('For old CGA adapters with snow, Only t'+'urn this ON if there is snow on screen');
        LineArea7 := 'If nothing happens in X seconds, use screen blanker, 0=Disable';
        LineArea8 := ('When blanking screen, On=Snake part'+'y, Off=Give up all time (timeslices)');
        LineArea9 := ('On=If VGA or MCGA and no multitasker'+', then use fancy fadeout when exiting');
        LineArea10 := 'Use external definable sound files UTILS\CONNECT.SND etc.';
        LineArea11 := ('Auto=Autodetect, 25=force 25 lines, 43/'+'50=force 43/50 lines, Custom=Start/Reset');
        LineArea12 := 'Register values used to set screenmode at startup (Int 10h)';
        LineArea13 := 'Another screenmode which can be selected from Alt-M';
        LineArea14 := ('Register values used to reset screen'+'mode when leaving Terminate (Int 10h)');
        LineArea15 := ('Some emulations as VT220 is able of '+'changing to 132 columns instead of 80');
        LineArea16 := 'Use 43/50 lines in phonebook, and 25 lines in Terminal mode';
        LineArea17 := ('If On then codepage 850 frame-characte'+'rs always will be used, Off=AutoDetect');
        LineArea18 := ('Run SCANMODE (made by Keld R. Hansen),'+' detect and import all textmodes on VGA');
        LineArea19 := ('Use intensity instead of blink/flashing'+' colors. Does not work on all adapters.');
        LineArea20 := 'Avoid using high ASCII characters in menus.';
      end;
    2:
      begin
        LineArea := 'Complete sets of colors';
        for Idx := 2 to 25 do
        begin
          ModeArea15View[Num] := 'Select color';
        end;
      end;
    3:
      begin
        LineArea := 'Terminate';
        LineArea2 := 'Terminate 2';
        LineArea3 := 'A la Norton';
        LineArea4 := 'Novell';
        LineArea5 := 'Telix';
        LineArea6 := 'Turbo pascal 5.5/6.0';
        LineArea7 := 'B&W and W&B';
        LineArea8 := 'Hercules/Ega-Vga mono';
        LineArea9 := 'Somebody likes it';
      end;
    4:
      begin
        for Idx := 1 to 10 do
        begin
          ModeArea15View[Num] := 'Select device to change. SPACE to select default/startup ('+Chr(ClosArea99)+')';
        end;
        LineArea12 := 'Change UART address, IRQ and vector';
        LineArea13 := 'Test base address for which IRQ is in use';
        LineArea14 := 'Set all communication parameters as default';
        LineArea15 := 'Autodetect IRQ and modems';
      end;
    5:
      begin
        LineArea := 'Which async professional device to use';
        LineArea2 := 'Which comport to use for device';
        LineArea3 := ('The name that will be used in the pr'+'evious menu and when selecting device');
        LineArea4 := 'Default bps rate (`baud'')';
        LineArea5 := 'If Yes, then do not change bps rate when dialing';
        LineArea6 := ('Databits to use (normally only 8 or 7 i'+'s used) / Stopbits (normally 1) / Parity');
        LineArea7 := 'Which phonebook should be default when selecting this device';
        LineArea8 := 'Which costfile to use when using this device';
        LineArea9 := 'Size of receive buffer if buffered interface in use';
        LineArea10 := 'Size of transmit buffer if buffered interface in use';
        LineArea11 := 'Should Xon/Xoff flow control be used';
        LineArea12 := ('Should CTR/RTS hardware flow contro'+'l be used (normally above 2400 bps)');
        LineArea13 := 'DSR/DTR flow control: only used with VERY special installations';
        LineArea14 := 'Fifo buffer size: 1,4,8,14 if available, 0 to always disable use';
        LineArea15 := 'On = Fifo buffer enabled in shell, Off = Disabled';
        LineArea16 := 'Set RTS low while writing, set to YES if you have too many retries';
        LineArea17 := 'If more than X errors, then set RTS low while writing, 0 to disable';
        LineArea18 := ('Which bit checks carrier detect (1,2,'+'4,8,16,32,64,128) - 128 normally used');
        LineArea19 := 'Which initialisation string to use when initialising this device';
        LineArea20 := ('Restore port to same state as it wa'+'s before initialising communications');
        LineArea21 := 'Close ports and reopen after shelling (external protocols etc.)';
      end;
    6:
      begin
        for Idx := 1 to 8 do
        begin
          ModeArea15View[Num] := 'Change setup for UART chip all in HEX numbers (0,1,..,9,A,B,C,D,E,F)';
        end;
      end;
    7:
      begin
        LineArea := ('Terminate can be customised just as y'+'ou wish to meet all your special needs');
        LineArea2 := 'Configure status bar';
        LineArea3 := 'Setup external programs, which can be called with Ctrl+Shift F1-F10';
      end;
    8:
      begin
        LineArea := ('When calling external programs: if sw'+'apping out, then select swap-priority');
        LineArea2 := 'Swap memory out when shelling to DOS';
        LineArea3 := ('0=Disable, #=flash entry in phonebo'+'ok if not called in # days (Press W)');
        { Check the largest free heap block. }
        LineArea4 := 'Size of scrollback buffer, Max 128 kb (Free: '+StriMessGetStriMess2(MaxAvail div 1024)+' kb)';
        LineArea5 := '24 hour clock or 12 hour am/pm clock';
        LineArea6 := ('View all country and country codes tha'+'t Terminate support, 1=USA, 45=Denmark');
        LineArea7 := ('Alt-F3: How long delay between eac'+'h pause, char normal used: '#13'=Return');
        LineArea8 := ('Terminate will exit if below this '+'value, 0 will never check diskspace');
        LineArea9 := 'Which character to use when tagging anywhere';
        LineArea10 := 'Which character to use in background when editing field';
        LineArea11 := 'After '+StriMessGetStriMess2(WritArea101)+' minutes online, you will be reminded, 0=Disable';
        LineArea12 := 'How long to keep certain windows on screen, 1/10 seconds';
        LineArea13 := 'Halve logfile when bigger than X kilobytes, 0=disable adjustment';
        LineArea14 := 'Exit Terminate if nothing happens in X seconds, 0=Don''t exit';
        LineArea15 := ('Force sound ON/off within a certain '+'period of time. Enable: 00:00 - 00:00');
        LineArea16 := 'Generate passwords if empty field, 0=Off, 1-24=length of passwords';
        LineArea17 := 'Values: 1'+PbSeArea54Text+'999'+ScrArea33Text+'95, Date: 01'+DialArea25Text+'jan'+DialArea25Text+
  '1980, Time: 23'+WritArea103Text+
'59'+WritArea103Text+'59  Lines: '+ClearStriMess(WritArea104, 10);
        LineArea18 := ('Disable drives in the filefinder, use '+'this to turn off CD-ROM''s or slow HD''s');
        LineArea19 := ('When starting the filemanager, scan'+' these drives, turn slow drives off');
        LineArea20 := 'Release scrollback buffer when calling external program';
        LineArea21 := 'Background char in configuration and hostmode';
        LineArea22View := ('Select between 4 undocumented ways'+' of releasing timeslices under OS/2');
      end;
    9:
      begin
        for Idx := 1 to 10 do
        begin
          ModeArea15View[Num] := 'Swap priority: XMS Extended  EMS Expanded  Disk Harddisk/Ramdrive';
        end;
      end;
    10:
      begin
        LineArea := 'What to show at the start of the status line when Offline';
        LineArea2 := 'What to show at the start of the status line when Online';
        LineArea3 := 'What to show at the right side of the status line when Offline';
        LineArea4 := 'What to show at the right side of the status line when Online';
      end;
    11:
      begin
        for Idx := 1 to 12 do
        begin
          ModeArea15View[Num] := 'External prg. called when pressing Ctrl+Shift-F'+StriMessGetStriMess2(Num);
          if Num <= 10 then
          begin
            ModeArea15View[Num] := ModeArea15View[Num]+', first field is for status line';
          end;
        end;
      end;
    12:
      begin
        LineArea := 'Enable support for blind people, read BLIND.DOC for more information';
        LineArea2 := 'Flash the screen before making sounds';
        LineArea3 := ('Enable the special transfer window '+'for blind people, Off=Normal window');
        LineArea4 := 'Enable/Disable sound';
        LineArea5 := 'Play a tune at connect';
        LineArea6 := 'Keep on beeping after filetransfer, until any key is pressed';
        LineArea7 := ('Make a beep every time a key is pres'+'sed: a big help for some blind people');
        LineArea8 := 'Show the scroll text in the Alt-O menu';
        LineArea9 := ('Don''t show opening screen for faster '+'startup. Only in PROFESSIONAL version');
        LineArea10 := 'Enable/Disable closing screen, only in Terminate PROFESSIONAL';
        LineArea11 := 'If you use several devices, you can select current device at startup';
        LineArea12 := 'Jump into phonebook when starting Terminate';
        LineArea13 := 'When a phonebook is loaded, place menubar in top at entry 1';
        LineArea14 := 'On=Ask when change phonebook to make it current, Off=Just change';
        LineArea15 := 'When the carrier drops, jump into the phonebook';
        LineArea16 := ('If no entries marked and no carrier, or '+'ESC pressed, then jump back to phonebook');
        LineArea17 := ('On successful connect, untag phonebook '+'entries with the same first 5 characters');
        LineArea18 := 'Enable use of quick dialing bar when pressing Alt-D';
        LineArea19 := ('Off: Esc=aborts+hangup, Enter=aborts  '+'/  On: Return=aborts+hangup, Esc=aborts');
        LineArea20 := ('If you have good eyesight you don'''+'t 100% need this, but some like it');
        LineArea21 := 'Flash numlock when receiving from modem. WARNING READ HELP.';
        LineArea22View := 'Hide the entire phone number everywhere including prefix/suffix';
      end;
    13:
      begin
        LineArea := 'Save configfile when exiting. Keep this on, always!';
        LineArea2 := 'Load/Save history file (Alt-F9)';
        LineArea3 := ('At connect, save connect bps rate i'+'n phonebook entry (only information)');
        LineArea4 := ('Make backup of configuration, phon'+'ebooks and note files before saving');
        LineArea5 := ('Make extra backup of configurations .CF'+'G, phonebooks .FON, and note files .NOT');
        LineArea6 := ('Only use when testing (fossil drivers'+' etc.), save phonebook before dialing');
        LineArea7 := 'Load/Save latest scrollback buffer at startup/closedown';
        LineArea8 := 'Load/Save latest tagfile Alt-F6 (TERMINAT.TBK) at startup/closedown';
        LineArea9 := 'Open logfile at startup';
        LineArea11 := 'If a capture file for a system is defined, auto open at connect';
        LineArea12 := 'Overwrite old capture file without asking';
        LineArea13 := 'Append to old capture file without asking';
        LineArea14 := 'On=Save everything received, Off=Filter off control codes';
        LineArea15 := 'To capture all keystrokes entered in terminal mode, turn this on';
        LineArea16 := 'Use special feature to capture keystrokes and ASCII value';
        LineArea18 := ('When browsing menus or dialing, only sh'+'ow passwords when actually editing them');
        LineArea19 := 'Search PASSWORD.BAD and test if password should not be used';
        LineArea20 := 'Encrypt configuration and phonebook, next time they are saved';
        LineArea21 := 'Ask ARE YOU SURE? when pressing Alt-X';
        LineArea22View := 'Ask ARE YOU SURE? when pressing Alt-H';
      end;
    14:
      begin
        LineArea := 'Should the status line change when holding down Ctrl';
        LineArea2 := 'Should the status line change when holding down Alt';
        LineArea3 := 'Should the status line change when holding down Ctrl+Shift';
        LineArea4 := 'Show connect baud in status line when online or Show device baud';
        LineArea6 := 'Use mouse if present';
        LineArea7 := 'Enable/Disable use of enhanced keyboard (F11,F12 on AT''s)';
        LineArea9 := 'Send ANSI cursor position, when requested by other end';
        LineArea10 := ('Allow flushing of diskcache''s when'+' writing phonebooks & configuration');
        LineArea11 := ('When uploading, Import desc. from FILES'+'.BBS/DESCRIPT.ION into history (Alt-F9)');
        LineArea12 := 'PROFESSIONAL ONLY. Fade down registration information in Alt-O';
        LineArea13 := 'Mini-fileselector: On=Sort files on name, Off=Sort files on time';
        LineArea14 := ('When calling an external program, s'+'how program and parameters on screen');
        LineArea15 := 'Jump one down, when tagging in some menus';
        LineArea16 := 'Enable/Disable bars and right window while transfering files';
        LineArea17 := 'Release timeslices when transfering files, only for fast machines';
        LineArea18 := 'Allow words to be wrapped in the Fullscreen Chatter';
        LineArea19 := 'Capture EMSI information in EMSI.TXT, mostly used for debugging';
        LineArea20 := ('Remove the Alt-K screen, which is d'+'isplayed first time you press Alt-K');
        LineArea22View := 'Reset all toggles to default setting';
      end;
    15:
      begin
        LineArea := 'PgDn: Where to save files downloaded from other systems';
        LineArea2 := ('PgUp: Which directory to start in wh'+'en uploading, blank=Current directory');
        LineArea3 := 'Alt-G: Where to find the script files';
        LineArea4 := ('Alt-W: Load a default translation f'+'ile at startup, press DEL to remove');
        LineArea5 := ('Alt-D,P: Where to place phonebooks, not'+'es, translation tables & keyboard files');
        LineArea6 := 'Alt-L,Alt-I: Where to place capture/image files';
        LineArea7 := 'Alt-L,Alt-I: Default name of capture/image file';
        LineArea8 := 'Alt-4: Name of file to log activities (Network: TERMINA%NET%.LOG)';
        LineArea9 := ('Alt-A,Alt-F,E: Filename of external'+' editor, !M to swap out memory first');
        LineArea10 := ('Line command is used for placing the c'+'ursor on line X in the external editor');
        LineArea11 := 'Alt-F,V: Filename of external viewer, !M to swap out memory first';
        LineArea12 := ('Search this path for external protocol'+'s, if no path defined in protocol setup');
        LineArea13 := 'Alt-J: When shelling to DOS, change to this directory, blank=current';
        LineArea14 := 'Which file to swap to. Network: SET TER=001, then use TERMINAT.%TER%';
        LineArea15 := 'A directory where external files used by Terminate can be stored';
        LineArea16 := 'Where to search for the manual and helpfiles (*.HLP)';
        LineArea17 := 'This program (or batchfile), will be started after each download';
        LineArea18 := 'This program (or batchfile), will be started after each upload';
        LineArea19 := ('Reply packets from your QWK offline mail'+'reader that will be deleted after upload');
        LineArea20 := 'Where to keep semaphore files';
        LineArea21 := 'Which semaphore file should make Terminate exit';
        LineArea22View := 'Alt-F6,F: Location of filelists from other systems';
      end;
    16:
      begin
        LineArea := 'Select either wildcards or a default download directory';
        LineArea2 := 'Download directories, that can be selected for each phone entry';
        for Idx := 4 to 22 do
        begin
          ModeArea15View[Num] := 'Wildcard, then which directory to download the files to';
        end;
      end;
    17:
      begin
        LineArea := 'Setup internal protocols';
        LineArea2 := 'Setup external protocols';
        LineArea3 := 'Which protocol is default at startup';
        LineArea4 := 'Global switch to enable/disable autodownload by any protocol';
      end;
    18:
      begin
        LineArea := 'Enable/Disable each internal protocol and select hotkey';
        LineArea2 := 'Add % to CPS rate. (5%: 240=252, 1600=1680)';
        LineArea3 := 'How many seconds to wait before hanging up after a filetransfer';
        LineArea4 := 'Should Terminate always hangup after a filetransfer';
        LineArea7 := 'Allow Zmodem to use CRC-32 check, No = CRC-16';
        LineArea8 := 'Allow Zmodem to resume/skip file-transfers';
        LineArea9 := 'When resuming or skipping, check filedate or only check on filesize';
        LineArea10 := 'After a successful download, touch file to current date/time';
        LineArea11 := ('If file exists before downloading, incr'+'ement filename like XXX.ARJ -=> XXX.AR1');
        LineArea12 := 'If file exists, overwrite file always';
        LineArea13 := 'Zmodem auto-downloading string, Alt-A for char, default=rz'#13'**'#24;
        LineArea14 := 'Enter protocol selection when uploading with Zmodem automatic';
        LineArea16 := 'Setup how to translate/receive ASCII transfers';
      end;
    19:
      begin
        for Idx := 1 to 10 do
        begin
          ModeArea15View[Num] := 'Press SPACE to toggle use, press RETURN to change hotkey';
        end;
      end;
    20:
      begin
        LineArea3 := 'Strip all characters above #127';
        LineArea4 := 'Should remote be allowed to abort, '#24' is Ctrl-X, #0 = never abort';
        LineArea8 := 'Should you be able to see what you are sending';
        LineArea9 := 'Expand blank lines to a space, otherwise some editors will abort';
        LineArea10 := 'How long to wait between each line';
        LineArea11 := 'How long to wait between each character';
        LineArea12 := 'How to translate carriage returns #13';
        LineArea13 := 'How to translate line feed #10';
        LineArea17 := LineArea12;
        LineArea18 := LineArea13;
      end;
    21:
      begin
        for Idx := 1 to 12 do
        begin
          ModeArea15View[Num] := 'External protocol  ^'+StriMessGetStriMess2(ModeArea44)+'SPACE^'+StriMessGetStriMess2(
  CostArea21)+
' to toggle use  ^'+StriMessGetStriMess2(ModeArea44)+#254'^'+StriMessGetStriMess2(CostArea21)+' = Enabled';
        end;
      end;
    22:
      begin
        LineArea := 'Name of protocol';
        LineArea2 := 'Description of protocol';
        LineArea3 := 'If no path, protocol path will be added first (filefinder: C:DSZ.*)';
        LineArea4 := 'Ask filenames before downloading, only use with very old protocols';
        LineArea5 := 'Change to upload directory before uploading or use complete path';
        LineArea6 := ('If protocol cannot download directly'+' into a path, change to path instead');
        LineArea7 := 'Can protocol be used to transfer several files in one session';
        LineArea8 := 'Which key do you want to use in up/download-menu';
        LineArea11 := 'Which parameters does protocol require to upload';
        LineArea12 := 'Which parameters does protocol require to download';
        LineArea13 := 'Can protocol be used for autodownload (start protocol automatic)';
        LineArea14 := 'Which string should Terminate test on, if autodownload is enabled';
        LineArea15 := 'You can input the autostring in HEX digits instead';
      end;
    23:
      begin
        LineArea := 'Which Terminal setting should be used at startup';
        LineArea2 := 'Change emulations, setting, options for Terminal mode';
        LineArea3 := 'Edit a keyboard layout file, F-keys, Ctrl-Key, Cursor Keys etc.';
        LineArea4 := 'Setup Doorway remote control options';
        LineArea5 := 'Set all terminal settings to default startup values';
      end;
    24:
      begin
        LineArea := 'Which emulation to use with this terminal';
        LineArea2 := 'A small comment that will be shown in the terminal menu';
        LineArea3 := ('What keyboard layout file to load, wh'+'en this terminal is used, DEL = Remove');
        LineArea4 := 'Show the status line when using this terminal';
        LineArea5 := 'Which color should be default when using this terminal';
        LineArea6 := 'Setup various options for the emulation selected';
      end;
    25:
      begin
        LineArea := ('Scroll one line up, if screen is fu'+'ll, Off will also not wrap the lines');
        LineArea2 := 'Alt-E: Echo characters on screen (half duplex)';
        LineArea3 := ('Alt-5: Add a linefeed (ASCII #10) when '+'receiving a carriage return (ASCII #13)');
        LineArea4 := 'Remove everything above ASCII #127';
        LineArea5 := ('When backspace pressed, No means cursor '+'moves back one without erasing the char.');
        LineArea6 := 'Ignore any incoming NULLs (ASCII #0)';
        LineArea7 := 'Allow ANSImusic when using this terminal';
        LineArea8 := 'Center screen if more than 80 columns';
      end;
    26:
      begin
        LineArea := 'Select the codepage for your national characters';
        LineArea2 := 'Relaxed mode will allow 8 bit characters';
        LineArea3 := ('When backspace pressed, No means cursor '+'moves back one without erasing the char.');
        LineArea4 := ('Scroll one line up, if screen is fu'+'ll, Off will also not wrap the lines');
        LineArea5 := 'Allow end of line wrapping to next line';
        LineArea6 := ('Alt-5: Add a linefeed (ASCII #10) when '+'receiving a carriage return (ASCII #13)');
        LineArea7 := 'Select terminal ID to return to host when asked';
      end;
    27:
      begin
        LineTimeOpenLine(26);
        LineArea8 := 'Which keyboard ID to return to host';
        LineArea9 := 'Which file or printer use for VT220 print commands';
        LineArea10 := 'Allow host to re-program function keys';
      end;
    28:
      begin
        LineArea := 'Where all host related files are to be found';
        LineArea2 := ('Init string to send when hostmode is'+' started, ATS0=0H0^M is normally used');
        LineArea3 := ('If the system is open, anyone can log o'+'n - otherwise only defined users allowed');
        LineArea4 := 'Where normal users can download files from';
        LineArea5 := 'Where all uploads from users will be saved';
        LineArea6 := 'With this password, Supervisors can shut down Hostmode';
        LineArea7 := 'Allow sound in hostmode - does not overwrite global sound time';
        LineArea8 := 'How many ring before answering';
        LineArea9 := 'How long to wait before calling back, security wait';
        LineArea10 := 'Allow fax receive in hostmode';
        LineArea11 := 'Send this string to modem after the Host init string';
        LineArea12 := ('When this string detected, internal o'+'r external fax receive program starts');
        LineArea13 := ('Use the internal fax receive in Termina'+'te or the external program on next line');
        LineArea14 := 'Command to start an EXTERNAL fax-receive program';
        LineArea15 := 'What should happend when the user''s subscription expire';
        LineArea16 := 'Settings for new users';
        LineArea17 := 'Program or batchfile to run whenever a user logs off';
        LineArea18 := 'External utilities to be run by users';
      end;
    29:
      begin
        LineArea := 'User name asked at login';
        LineArea2 := 'Password used to access this record';
        LineArea3 := 'Which security level for this record';
        LineArea4 := 'Which organisation or company does user belong to';
        LineArea5 := 'First address line';
        LineArea6 := 'Second address line';
        LineArea7 := 'Third address line';
        LineArea8 := 'Any comment you want to remember about this user';
        LineArea9 := 'Phone number for users data line';
        LineArea10 := 'Phone number for users voice line';
        LineArea11 := 'When does his subscription expire, DEL to remove';
        LineArea12 := 'First date the user called you, DEL to remove';
        LineArea13 := 'Last date/time the user called you, DEL to remove';
        LineArea14 := 'How much time is the user allowed online per day. 0=Unlimited';
        LineArea15 := 'How much time have the user used today';
        LineArea16 := 'If Guest then time per day is not used, and setup cannot be changed';
        LineArea17 := 'Call back settings';
      end;
    30:
      begin
        LineArea := 'Time to wait for line to settle down in 1/10 second';
        LineArea2 := 'How many seconds maximum to try autologon';
        LineArea3 := 'Name, password strings';
        LineArea4 := 'Select Mini Script to use at login';
      end;
    32:
      begin
        for Idx := 1 to 16 do
        begin
          ModeArea15View[Num] := 'System type and Mini-Script to use when logging in';
        end;
      end;
    31:
      begin
        for Idx := 1 to 20 do
        begin
          ModeArea15View[Num] := 'Name-questions and password-questions when using autologin';
        end;
      end;
    33:
      begin
        LineArea := 'Calculate approximate costs spend on calling';
        LineArea2 := 'Use this file to calculate costs';
        LineArea3 := 'You can define different costfiles to use for different devices';
        LineArea4 := 'You should not need more than 3 costfiles';
        LineArea5 := 'US,DM,Kr. used when showing costs';
        LineArea6 := 'When printing units: 0=1000, 1=100'+ScrArea33Text+'0, 2=10'+ScrArea33Text+'00, 3=1'+ScrArea33Text+
  '000 or 4=1'+
ScrArea33Text+'0000';
        LineArea7 := 'Edit the cost files, using the internal editor';
        LineArea8 := 'Edit the cost files, using the external editor';
        LineArea9 := 'Show costs at connect if costs > 0 units';
        LineArea10 := 'Show costs/time after a call';
        LineArea11 := 'Show costs at connect when using the pointsystem';
        LineArea12 := 'Show costs at connect when sending faxes';
        LineArea13 := ('Show warning message when maximum costs'+' for current day was exceeded, 0=Disable');
        LineArea14 := 'String used for secondary currency';
        LineArea15 := ('For calculating secondary currency. 100'+'0=100%, 753=75,3%, 2503=250,3% 0=Disable');
        LineArea16 := 'Save the trouble and let Terminate do the calculation';
        LineArea17 := 'Setup default keyword values for your cost calculation';
      end;
    34:
      begin
        LineArea := 'Add this amount every time you dial even on aborted dials';
        LineArea2 := 'When connecting add this to total costs';
        LineArea3 := ('If you get a connection this is th'+'e minimum costs you will be charged');
        LineArea4 := 'Ask to hang up when max costs is exceeded value, 0 = Not in use';
        LineArea5 := 'Time your modem/device uses to negotiate the connection';
        LineArea6 := 'If your phone company charges in whole minutes use 60 seconds here';
        LineArea7 := 'Start calculating as soon as the number is dialed';
        LineArea8 := '0=Use units/min, otherwise amount to add every period';
        LineArea9 := 'How many percent discount will you get';
      end;
    35:
      begin
        NumbRemoOpenNumber;
      end;
    36:
      begin
        LineArea := 'Normal operations require Echo OFF';
        LineArea2 := 'Strip bit 7 from incoming data';
        LineArea3 := ('Should Backspace delete character o'+'r just move cursor one position back');
        LineArea4 := 'Color of entry in phonebook';
      end;
  end;
end;

end.
