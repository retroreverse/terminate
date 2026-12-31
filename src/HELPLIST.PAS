{ Context help strings. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit HelpList;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure FormatHelpListFiles(Arg: byte);
implementation
uses MoreHelp, StrUtil;
type
  TBlock81=record case byte of 0: (f: byte); 1: (x: array[1..81] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  PString=^string;
  PDataView=^TDataView;
var
  HelpBuf3Buffer2: array[0..807] of TBlock81 absolute HelpBuf3;
  HelpBuf3Buffer: array[0..807] of TStr80 absolute HelpBuf3;
  InfoFlag26Value: byte absolute InfoFlag26;
  InfoFlag27Value: byte absolute InfoFlag27;
  SetuFlag23Value: byte absolute SetuFlag23;
  SetuFlag17Ch: char absolute SetuFlag17;
  HelpBuf5Text: string absolute HelpBuf5;
  HelpBuf6Text: string absolute HelpBuf6;
  DialFlag22Text: string absolute DialFlag22;
  InfoFlag29Text: string absolute InfoFlag29;
  UIFlag31Text: string absolute UIFlag31;
  InfoFlag30Text: string absolute InfoFlag30;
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
{ Format help list files. }
procedure FormatHelpListFiles(Arg: byte);
var Idx: integer;
  Num7: word absolute Idx;
begin
  case Arg of
    0:
    begin
      ModeBufView := 'Video display options and color palette';
      ModeBuf2View := 'Configure comport address, IRQ, speed, etc';
      ModeBuf3View := 'Customise Terminate to your flavour including external programs';
      ModeBuf4View := 'All kinds of ON/off toggles';
      ModeBuf5View := 'Install modem: init/prefix/suffix, re-dial delay, Long Distance carrier';
      ModeBuf6View := 'Paths, files, external editor/viewer';
      ModeBuf7View := 'Internal/external protocol setup';
      ModeBuf8View := 'Setup emulations, keyboard mappings and other terminal options';
      ModeBuf9View := 'Settings used for Hostmode';
      ModeBuf10View := 'Autologin options, Mini Scripts, Strings';
      ModeBuf11View := 'IEMSI user profiles, location, default passwords';
      HelpBuf5View := 'Settings for the EMSI point system';
      HelpBuf6View := 'Editor to calculate costs of calling remote systems';
      ModeBuf12View := 'How to get Terminate PROFESSIONAL and other power programs';
      ModeBuf13View := 'Write configuration to disk, autosave is enabled by default';
    end;
    1:
    begin
      ModeBufView := 'Define your own color or choose a complete set of colors';
      ModeBuf2View := 'Check if color or monochrome and change palette at startup. 0,0 to turn off';
      ModeBuf3View := 'Use a funny sound when a window pops up or is removed';
      ModeBuf4View := 'Fancy popup windows';
      ModeBuf5View := 'Yes=Fast,  Only menus=Will use BIOS in terminal mode (blind),  No=Only BIOS';
      ModeBuf6View := 'For old CGA adapters with snow, Only turn this ON if there is snow on screen';
      ModeBuf7View := 'If nothing happens in X seconds, use screen blanker, 0=Disable';
      ModeBuf8View := 'When blanking screen, On=Snake party, Off=Give up all time (timeslices)';
      ModeBuf9View := 'On=If VGA or MCGA and no multitasker, then use fancy fadeout when exiting';
      ModeBuf10View := 'If screen columns are more than 80 characters then centre display';
      ModeBuf11View := 'Auto=Autodetect, 25=force 25 lines, 43/50=force 43/50 lines, Custom=Start/Reset';
      HelpBuf5View := 'Register values used to set screenmode at startup (Int 10h)';
      HelpBuf6View := 'Another screenmode which can be selected from Alt-M';
      ModeBuf12View := 'Register values used to reset screenmode when leaving Terminate (Int 10h)';
      ModeBuf13View := 'Use 43/50 lines in phonebook, and 25 lines in Terminal mode';
      ModeBuf14View := 'If On then codepage 850 frame-characters always will be used, Off=AutoDetect';
      UserBufView := 'Run SCANMODE (made by Keld R. Hansen), detect and import all textmodes on VGA';
    end;
    2:
    begin
      ModeBufView := 'Complete sets of colors';
      for Idx := 2 to 25 do
        HelpBuf3Buffer[Idx] := 'Select color';
    end;
    3:
    begin
      ModeBufView := 'Terminate';
      ModeBuf2View := 'Terminate 2';
      ModeBuf3View := 'A la Norton';
      ModeBuf4View := 'Novell';
      ModeBuf5View := 'Telix';
      ModeBuf6View := 'Turbo pascal 5.5/6.0';
      ModeBuf7View := 'B&W and W&B';
      ModeBuf8View := 'Hercules/Ega-Vga mono';
      ModeBuf9View := 'Somebody likes it';
    end;
    4:
    begin
      for Idx := 1 to 10 do
        HelpBuf3Buffer[Idx] := 'Select device to change. SPACE to select default/startup ('+SetuFlag17Ch+')';
      HelpBuf5View := 'Change UART address, IRQ and vector';
      HelpBuf6View := 'Test base address for which IRQ is in use';
      ModeBuf12View := 'Set all communication parameters as default';
    end;
    5:
    begin
      ModeBufView := 'Which async professional device to use';
      ModeBuf2View := 'Which comport to use for device';
      ModeBuf3View := 'The name that will be used in the previous menu and when selecting device';
      ModeBuf4View := 'Default bps rate (`baud'')';
      ModeBuf5View := 'If Yes, then do not change bps rate when dialing';
      ModeBuf6View := 'Databits to use (normally only 8 or 7 is used) / Stopbits (normally 1) / Parity';
      ModeBuf7View := 'Which phonebook should be default when selecting this device';
      ModeBuf8View := 'Which costfile to use when using this device';
      ModeBuf9View := 'Size of receive buffer if buffered interface in use';
      ModeBuf10View := 'Size of transmit buffer if buffered interface in use';
      ModeBuf11View := 'Should Xon/Xoff flow control be used';
      HelpBuf5View := 'Should CTR/RTS hardware flow control be used (normally above 2400 bps)';
      HelpBuf6View := 'DSR/DTR flow control: only used with VERY special installations';
      ModeBuf12View := 'Fifo buffer size: 1,4,8,14 if available, 0 to always disable use';
      ModeBuf13View := 'On = Fifo buffer enabled in shell, Off = Disabled';
      ModeBuf14View := 'Set RTS low while writing, set to YES if you have too many retries';
      UserBufView := 'If more than X errors, then set RTS low while writing, 0 to disable';
      UserBuf2View := 'Which bit checks carrier detect (1,2,4,8,16,32,64,128) - 128 normally used';
      UserBuf3View := 'Which initialisation string to use when initialising this device';
      UserBuf4View := 'Restore port to same state as it was before initialising communications';
      UserBuf5View := 'Close ports and reopen after shelling (external protocols etc.)';
    end;
    6:
    begin
      for Idx := 1 to 8 do
        HelpBuf3Buffer[Idx] := 'Change setup for UART chip all in HEX numbers (0,1,..,9,A,B,C,D,E,F)';
    end;
    7:
    begin
      ModeBufView := 'Terminate can be customised just as you wish to meet all your special needs';
      ModeBuf2View := 'Configure status bar';
      ModeBuf3View := 'Setup external programs, which can be called with Ctrl+Shift F1-F10';
    end;
    8:
    begin
      ModeBufView := 'When calling external programs: if swapping out, then select swap-priority';
      ModeBuf2View := 'Swap memory out when shelling to DOS';
      ModeBuf3View := '0=Disable, #=flash entry in phonebook if not called in # days (Press W)';
      ModeBuf4View := 'Size of scrollback buffer, Max 128 kb (Free: '+LongStr((maxavail div 1024))+' kb)';
      ModeBuf5View := '24 hour clock or 12 hour am/pm clock';
      ModeBuf6View := 'View all country and country codes that Terminate support, 1=USA, 45=Denmark';
      ModeBuf7View := 'Alt-F3: How many seconds to wait in pause function';
      ModeBuf8View := 'Alt-F3: Which char to send every '+LongStr(InfoFlag26Value)+' second, '#13'=Carriage return';
      ModeBuf9View := 'Which character to use when tagging anywhere';
      ModeBuf10View := 'Which character to use in background when editing field';
      ModeBuf11View := 'After '+LongStr(InfoFlag27Value)+' minutes online, you will be reminded, 0=Disable';
      HelpBuf5View := 'How long to keep certain windows on screen, 1/10 seconds';
      HelpBuf6View := 'Halve logfile when bigger than X kilobytes, 0=disable adjustment';
      ModeBuf12View := 'Exit Terminate if nothing happens in X seconds, 0=Don''t exit';
      ModeBuf13View := 'Force sound ON/off within a certain period of time. Enable: 00:00 - 00:00';
      ModeBuf14View := 'Generate passwords if empty field, 0=Off, 1-24=length of passwords';
      UserBufView := 'Values: 1'+InfoFlag30Text+'999'+UIFlag31Text+'95, Date: 01'+DialFlag22Text+'jan'+DialFlag22Text+
  '1980, Time: 23'+InfoFlag29Text+'59'+InfoFlag29Text+
  '59  Lines: '+RepeatChar(SetuFlag23Value, 10);
      UserBuf2View := 'Disable drives in the filefinder, use this to turn off CD-ROM''s or slow HD''s';
      UserBuf3View := 'When starting the filemanager, scan these drives, turn slow drives off';
      UserBuf4View := 'Release scrollback buffer when calling external program';
      UserBuf5View := 'Background char in configuration and hostmode';
    end;
    9:
    begin
      for Idx := 1 to 10 do
        HelpBuf3Buffer[Idx] := 'Swap priority: XMS Extended  EMS Expanded  Disk Harddisk/Ramdrive';
    end;
    10:
    begin
      ModeBufView := 'What to show at the start of the statusline when Offline';
      ModeBuf2View := 'What to show at the start of the statusline when Online';
      ModeBuf3View := 'What to show at the right side of the statusline when Offline';
      ModeBuf4View := 'What to show at the right side of the statusline when Online';
    end;
    11:
    begin
      for Idx := 1 to 12 do
      begin
        HelpBuf3Buffer[Idx] := 'External prg. called when pressing Ctrl+Shift-F'+LongStr(Num7);
        if (Num7<=10) then
          HelpBuf3Buffer[Idx] := PString(@HelpBuf3Buffer2[Idx].f)^+', first field is for statusline';
      end;
    end;
    12:
    begin
      ModeBufView := 'Enable/Disable sound';
      ModeBuf2View := 'Enable/Disable bars and left window while transfering files';
      ModeBuf3View := 'When browsing menus or dialing, only show passwords when actually editing them';
      ModeBuf4View := 'Play a tune at connect';
      ModeBuf5View := 'Use mouse if present';
      ModeBuf6View := 'Jump one down, when tagging in some menus';
      ModeBuf7View := 'Send ANSI cursor position, when requested by other end';
      ModeBuf8View := 'Jump into phonebook when starting Terminate';
      ModeBuf9View := 'Ask ARE YOU SURE? when pressing Alt-X';
      ModeBuf10View := 'Ask ARE YOU SURE? when pressing Alt-H';
      ModeBuf11View := 'Open logfile at startup';
      HelpBuf5View := 'Enable use of quick dialing bar when pressing Alt-D';
      HelpBuf6View := 'When a phonebook is loaded, place menubar in top at entry 1';
      ModeBuf12View := 'Enable/Disable use of enhanced keyboard (F11,F12 on AT''s)';
      ModeBuf13View := 'Save configfile when exiting. Keep this on, always!';
      ModeBuf14View := 'Encrypt configuration and phonebook, next time they are saved';
      UserBufView := 'Don''t show opening screen for faster startup. Only in PROFESSIONAL version';
      UserBuf2View := 'At connect, save connect bps rate in phonebook entry (only information)';
      UserBuf3View := 'Allow flushing of diskcache''s when writing phonebooks & configuration';
      UserBuf4View := 'When the carrier drops, jump into the phonebook';
      UserBuf5View := 'Load/Save latest scrollback buffer at startup/closedown';
      UserBuf6View := 'Load/Save latest tagfile Alt-F6 (TERMINAT.TBK) at startup/closedown';
    end;
    13:
    begin
      ModeBufView := 'On successful connect, untag phonebook entries with the same first 5 characters';
      ModeBuf2View := 'Remember keys pressed in history file';
      ModeBuf3View := 'If you have good eyesight you don''t 100% need this, but some like it';
      ModeBuf4View := 'If no entries marked and no carrier, or ESC pressed, then jump back to phonebook';
      ModeBuf5View := 'Make backup of configuration and phonebooks before saving';
      ModeBuf6View := 'Should the statusline change when holding down Ctrl';
      ModeBuf7View := 'Should the statusline change when holding down Alt';
      ModeBuf8View := 'Should the statusline change when holding down Ctrl+Shift';
      ModeBuf9View := 'Keep on beeping after filetransfer, until any key is pressed';
      ModeBuf10View := 'If a capture file for a system is defined, auto open at connect';
      ModeBuf11View := 'Overwrite old capture file without asking';
      HelpBuf5View := 'Off: Esc=aborts+hangup, Enter=aborts  /  On: Return=aborts+hangup, Esc=aborts';
      HelpBuf6View := 'Allow words to be wrapped in the Fullscreen Chatter';
      ModeBuf12View := 'Make a beep every time a key is pressed: a big help for blind people';
      ModeBuf13View := 'On=Save everything received, Off=Filter off control codes';
      ModeBuf14View := 'Enable support for blind people, read BLIND.DOC for more information';
      UserBufView := 'Search PASSWORD.BAD and test if password should not be used';
      UserBuf2View := 'When calling an external program, show program and parameters on screen';
      UserBuf3View := 'When uploading, Import desc. from FILES.BBS/DESCRIPT.ION into history (Alt-F9)';
      UserBuf4View := 'To capture all keystrokes entered in terminal mode, turn this on';
      UserBuf5View := 'If you use several devices, you can select current device at startup';
      UserBuf6View := 'Only use when testing (fossil drivers etc.), save phonebook before dialing';
    end;
    14:
    begin
      ModeBufView := 'Enable/Disable closing screen, only in Terminate PROFESSIONAL';
      ModeBuf2View := 'Show connect baud in statusline when online. No=Show device baud';
      ModeBuf3View := 'Release timeslices when transfering files, only for fast machines';
      ModeBuf4View := 'PROFESSIONAL ONLY. Fade down registration information in Alt-O';
      ModeBuf5View := 'On=Ask when change phonebook to make it current, Off=Just change';
      ModeBuf6View := 'Make extra backup of configurations (.CFG) and phonebooks (.FON)';
      for Idx := 6 to 21 do
        HelpBuf3Buffer[Idx] := 'Send us any suggestions you have for more toggles';
      UserBuf6View := 'Reset all toggles to default setting';
    end;
    15:
    begin
      ModeBufView := 'PgDn: Where to save files downloaded from other systems';
      ModeBuf2View := 'PgUp: Which directory to start in when uploading, blank=Current directory';
      ModeBuf3View := 'Alt-G: Where to place scripts - we''re making the script language now...';
      ModeBuf4View := 'Alt-W: Load a default translation file at startup, press DEL to remove';
      ModeBuf5View := 'Alt-D,P: Where to place phonebooks, notes, translation tables & keyboard files';
      ModeBuf6View := 'Alt-L,Alt-I: Where to place capture/image files';
      ModeBuf7View := 'Alt-L,Alt-I: Default name of capture/image file';
      ModeBuf8View := 'Alt-4: Name of file to log activities (Network: TERMINA%NET%.LOG)';
      ModeBuf9View := 'Alt-A,Alt-F,E: Filename of external editor, !M to swap out memory first';
      ModeBuf10View := 'Line command is used for placing the cursor on line X in the external editor';
      ModeBuf11View := 'Alt-F,V: Filename of external viewer, !M to swap out memory first';
      HelpBuf5View := 'Search this path for external protocols, if no path defined in protocol setup';
      HelpBuf6View := 'Alt-J: When shelling to DOS, change to this directory, blank=current';
      ModeBuf12View := 'Which file to swap to. Network: SET TER=001, then use TERMINAT.%TER%';
      ModeBuf13View := 'A directory where external files used by Terminate can be stored';
      ModeBuf14View := 'Where to search for the manual and helpfiles (*.HLP)';
      UserBufView := 'This program (or batchfile), will be started after each download';
      UserBuf2View := 'This program (or batchfile), will be started after each upload';
      UserBuf3View := 'Reply packets from your QWK offline mailreader that will be deleted after upload';
    end;
    16:
    begin
      ModeBufView := 'Main download directory';
      for Idx := 2 to 3 do
        HelpBuf3Buffer[Idx] := 'Alternate download directory, that can be selected for each phone entry';
      ModeBuf4View := 'Use the wildcard system below';
      for Idx := 6 to 21 do
        HelpBuf3Buffer[Idx] := 'First wildcard, then which directory to download the file to';
    end;
    17:
    begin
      ModeBufView := 'Setup internal protocols';
      ModeBuf2View := 'Setup external protocols';
      ModeBuf3View := 'Which protocol is default at startup';
      ModeBuf4View := 'Global switch to enable/disable autodownload by any protocol';
    end;
    18:
    begin
      ModeBufView := 'Enable/Disable each internal protocol and select hotkey';
      ModeBuf2View := 'Add % to CPS rate. (5%: 240=252, 1600=1680)';
      ModeBuf3View := 'How many seconds to wait before hanging up after a filetransfer';
      ModeBuf4View := 'Should Terminate always hangup after a filetransfer';
      ModeBuf7View := 'Allow Zmodem to use CRC-32 check, nobody uses CRC-16 anymore';
      ModeBuf8View := 'Allow Zmodem to resume/skip file-transfers';
      ModeBuf9View := 'When resuming or skipping, check filedate or only check on filesize';
      ModeBuf10View := 'After a successful download, touch file to current date/time';
      ModeBuf11View := 'If file exists before downloading, increment filename like XXX.ARJ -=> XXX.AR1';
      HelpBuf5View := 'If file exists, overwrite file always';
      HelpBuf6View := 'Zmodem auto-downloading string, Alt-A for char, default=rz'#13'**'#24;
      ModeBuf12View := 'Enter protocol selection when uploading with Zmodem automatic';
      ModeBuf14View := 'Setup how to translate/receive ascii transfers';
    end;
    19:
    begin
      for Idx := 1 to 9 do
        HelpBuf3Buffer[Idx] := 'Press SPACE to toggle use, press RETURN to change hotkey';
    end;
    20:
    begin
      ModeBuf3View := 'Strip all characters above #127';
      ModeBuf4View := 'Should remote be allowed to abort, '#24' is Ctrl-X, #0 = never abort';
      ModeBuf8View := 'Should you be able to see what you are sending';
      ModeBuf9View := 'Expand blank lines to a space, otherwise some editors will abort';
      ModeBuf10View := 'How long to wait between each line';
      ModeBuf11View := 'How long to wait between each character';
      HelpBuf5View := 'How to translate carriage returns #13';
      HelpBuf6View := 'How to translate line feed #10';
      UserBufView := HelpBuf5Text;
      UserBuf2View := HelpBuf6Text;
    end;
    21:
    begin
      for Idx := 1 to 12 do
        HelpBuf3Buffer[Idx] := 'External protocol  SPACE to toggle use';
    end;
    22:
    begin
      ModeBufView := 'Name of protocol';
      ModeBuf2View := 'Description of protocol';
      ModeBuf3View := 'If no path, protocol path will be added first (filefinder: C:DSZ.*)';
      ModeBuf4View := 'Ask filenames before downloading, only use with very old protocols';
      ModeBuf5View := 'Change to upload directory before uploading or use complete path';
      ModeBuf6View := 'If protocol cannot download directly into a path, change to path instead';
      ModeBuf7View := 'Can protocol be used to transfer several files in one session';
      ModeBuf8View := 'Which key do you want to use in up/download-menu';
      ModeBuf11View := 'Which parameters does protocol require to upload';
      HelpBuf5View := 'Which parameters does protocol require to download';
      HelpBuf6View := 'Can protocol be used for autodownload (start protocol automatic)';
      ModeBuf12View := 'Which string should Terminate test on, if autodownload is enabled';
      ModeBuf13View := 'You can input the autostring in HEX digits instead';
    end;
    23:
    begin
      ModeBufView := 'Which Terminal setting should be used at startup';
      ModeBuf2View := 'Change emulations, setting, options for Terminal mode';
      ModeBuf3View := 'Edit a keyboard layout file, F-keys, Ctrl-Key, Cursor Keys etc.';
    end;
    24:
    begin
      ModeBufView := 'Which emulation to use with this terminal';
      ModeBuf2View := 'A small comment that will be shown in the terminal menu';
      ModeBuf3View := 'What keyboard layout file to load, when this terminal is used, DEL = Remove';
      ModeBuf4View := 'Scroll one line up, if screen is full, Off will also not wrap the lines';
      ModeBuf5View := 'Alt-E: Echo characters on screen (half duplex)';
      ModeBuf6View := 'Alt-5: Add a linefeed (Ascii #10) when receiving a carriage return (Ascii #13)';
      ModeBuf7View := 'Remove everything above Ascii #127';
      ModeBuf8View := 'When backspace pressed, NO means cursor moves back one without erasing the char.';
      ModeBuf9View := 'Ignores any incoming NULLs (Ascii #0)';
      ModeBuf10View := 'Show the statusline when using this terminal';
      ModeBuf11View := 'Allow Ansimusic when using this terminal';
    end;
    25:
    begin
      ModeBufView := 'Init string to send when hostmode is started, ATS0=0H0^M is normally used';
      ModeBuf2View := 'If the system is open, anyone can log on - otherwise only defined users allowed';
      ModeBuf3View := 'Where normal users can download files from';
      ModeBuf4View := 'Where all uploads from users will be saved';
      ModeBuf5View := 'With this password, Supervisors can shut down Hostmode';
      ModeBuf6View := 'Allow sound in hostmode - does not overwrite global sound time';
      ModeBuf7View := 'Allow fax receive in hostmode';
      ModeBuf8View := 'Send this string to modem after the Host init string';
      ModeBuf9View := 'When this string detected, internal or external fax receive program starts';
      ModeBuf10View := 'Use the internal fax receive in Terminate or the external program on next line';
      ModeBuf11View := 'Where should the incoming fax-pages be saved';
      HelpBuf5View := 'Command to execute for starting your fax-receive program';
      for Idx := 13 to 15 do
        HelpBuf3Buffer[Idx] := 'External utility that can be called by a Supervisor. Short desc. / Command';
    end;
    26:
    begin
      ModeBufView := 'Time to wait for line to settle down in 1/10 second';
      ModeBuf2View := 'How many seconds maximum to try autologon';
      ModeBuf3View := 'Name, password strings';
      ModeBuf4View := 'Select Mini Script to use at login';
    end;
    28:
    begin
      for Idx := 1 to 16 do
        HelpBuf3Buffer[Idx] := 'System type and Mini-Script to use when logging in';
    end;
    27:
    begin
      for Idx := 1 to 20 do
        HelpBuf3Buffer[Idx] := 'Name-questions and password-questions when using autologin';
    end;
    29:
    begin
      ModeBufView := 'Calculate how much money you have used on the systems';
      ModeBuf2View := 'Use this file to calculate costs';
      ModeBuf3View := 'You can define different costfiles to use for different devices';
      ModeBuf4View := 'Hopefully nobody will need more than 3 costfiles';
      ModeBuf5View := 'Show costs at connect if costs > 0 units';
      ModeBuf6View := 'Show costs/time after a call';
      ModeBuf7View := 'Start calculating as soon as the number is dialed';
      ModeBuf8View := 'US,DM,Kr. used when showing costs';
      ModeBuf9View := 'When printing units: 0=1000, 1=100'+UIFlag31Text+'0, 2=10'+UIFlag31Text+'00, 3=1'+UIFlag31Text+
  '000';
      ModeBuf10View := '0=Use units/min, X=amount to add every Y second. Y=Costs in editor';
      ModeBuf11View := 'Ask to hang up when max costs is exceeded value, 0 = Disable';
      HelpBuf5View := 'Show warning message when maximum costs for current day was exceeded, 0=Disable';
      HelpBuf6View := 'Edit the cost files, using the internal editor';
      ModeBuf12View := 'Edit the cost files, using the external editor';
    end;
    30:
      SetMoreHelpSystem;
    31:
    begin
      ModeBufView := 'Normal operations require Echo OFF';
      ModeBuf2View := 'Strip bit 7 from incoming data';
      ModeBuf3View := 'Should Backspace deletey character or just move cursor one position back';
      ModeBuf4View := 'Color of entry in phonebook';
    end;
  end;
end;
end.
