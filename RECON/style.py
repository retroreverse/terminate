"""Shared source presentation and documentation for the two TP7 builds."""

import re

HEADINGS = {
    "TERMINAT": "Terminate communications system.",
    "SYSLONG": "Long integer arithmetic for the 8086.",
    "CPUTYPE": "Identify the processor and coprocessor.",
    "STRCASE": "DOS country tables and case conversion.",
    "CRTA": "Text mode display, console and keyboard.",
    "UARTISR": "Service the serial ports on a shared interrupt.",
    "MOUSEA": "Mouse events and text coordinates.",
    "VIDEOA": "Read and write text cells during retrace.",
    "EXECSWAP": "Swap to EMS, XMS or disk while the child runs.",
    "ERRTRAP": "Report DOS and run-time errors.",
    "RELEASEU": "Distribution string tables.",
    "HYPERDSK": "HyperDisk cache control.",
    "VIDEOHW": "Display adapter and video memory access.",
    "IRQPROBE": "Interrupt detection.",
    "TERMKEYS": "Terminal keyboard commands.",
    "TERMENG": "Terminal session, scroll-back and keyboard input.",
    "TERMEMUL": "ANSI, AVATAR and VT terminal emulation.",
    "UTILINIT": "Set up the utility units.",
    "BOOTINIT": "Start the resident units.",
    "MAILINIT": "Mail services.",
}

# Names applying to a single routine, including its interface and any forward.
ARGS = {
    "RegistrationLine": "LineNo UseDefault",
    "DrawLogo": "Row",
    "UpperCode": "Code",
    "LowerCode": "Code",
    "TrimLeft": "S",
    "TrimRight": "S",
    "LowerString": "S",
    "CentreText": "S Centre",
    "SkipWord": "S Which",
    "JulianDay": "Year Month Day DateNo",
    "JulianDate": "DateNo Year Month Day",
    "EncodeFileTime": "Stamp",
    "DecodeFileTime": "Stamp",
    "ShellInDirectory": "Directory",
    "ReportSwapProgress": "Action Count",
    "RunExternalProgram": "Command Arguments SwapOut WaitForReturn RestoreDir",
    "ChangeDirectory": "Directory",
    "CanonicalPath": "Path",
    "NamePart": "Path",
    "DirectoryPart": "Path",
    "DriveFree": "Drive",
    "DriveCapacity": "Drive",
    "FileLength": "FileName",
    "FileExists": "FileName",
    "MakeDirectories": "Path",
    "EraseFile": "FileName",
    "MoveCursor": "Col Row",
    "LongStr": "Number",
    "NumberField": "Number Width",
    "ZeroPad": "Number Width",
    "RepeatChar": "Code Width",
    "PadRight": "S Width",
    "StripBackslash": "Path",
    "AddBackslash": "Path",
    "ExpandEnv": "S",
    "LeadingNumber": "S",
    "UpperString": "S",
    "WordAt": "S Which",
    "WriteAt": "Col Row S",
    "WriteColourAt": "Col Row Attr S",
    "ColourRect": "Left Top Right Bottom Attr",
    "PutCellAttr": "Col Row Attr",
    "PutCellChar": "Col Row Ch",
    "CellOffset": "Col Row",
    "ReadCellChar": "Col Row",
    "ReadCellAttr": "Col Row",
    "SetCursorPos": "Col Row",
    "SetWindow": "Left Top Right Bottom",
    "SetHelpTopic": "HelpFile Topic",
    "ShowErrorMessage": "MessageText Mode",
    "StartTone": "Frequency",
    "WaitMillis": "Millis",
    "NewTimer": "Timer Ticks",
    "NewTimerSecs": "Timer Seconds",
    "TimerExpired": "Timer",
    "ElapsedTime": "Timer",
    "RemainingTimeInSecs": "Timer",
    "Tics2Secs": "Ticks",
    "Secs2Tics": "Seconds",
    "WaitTicks": "Ticks",
    "StartClock": "Clock",
    "ElapsedSecs": "Clock",
    "ElapsedTicks": "Clock",
    "AnsiSequence": "Attr",
    "HexDigit": "Digit",
    "BinaryString": "Number Width",
    "HexToLong": "S",
    "FullYear": "Year",
    "LeapYear": "Year",
    "IsLeapYear": "Year",
    "DaysInMonth": "Month Year",
    "TryGetMem": "Block Size",
    "ReleaseMem": "Block Size",
    "HeapFailure": "Size",
    "SetPortStatus": "Status",
    "OnOff": "Enabled",
    "YesNo": "Enabled",
}

DESCRIPTIONS = {
    "StartSession": "Read the configuration and enter the terminal.",
    "HandleTerminalKeys": "Dispatch the keyboard commands during a call.",
    "RunTerminate": "Start Terminate.",
    "RegistrationLine": "Select a line for the registration display.",
    "WaitForIdle": "Give other tasks time to run.",
    "ReadUserRecords": "Read the user records from disk.",
    "ShellInDirectory": "Change to the requested directory before starting the shell.",
    "JulianDay": "Convert a calendar date to its Julian day number.",
    "JulianDate": "Separate the day number into year, month and day.",
    "UpperCode": "Fold accented letters as well as plain ASCII.",
    "LowerCode": "Convert upper case characters to lower case.",
    "UpperString": "Convert each character using the upper case table.",
    "UpdateCrc32": "Include one character in the running CRC.",
    "SetPortStatus": "Record the result of the last port operation.",
    "PortStatus": "Return the result of the last port operation.",
    "ElapsedSecs": "Return the number of whole seconds on this clock.",
    "KeyReady": "Check the keyboard buffer without removing a key.",
    "ReadKeyWord": "Wait for a key and return its scan and character codes.",
    "CursorCol": "Return the column relative to the left edge.",
    "CursorRow": "Return the row relative to the top edge.",
    "SwapAndExec": "Save the parent and give its memory to DOS.",
    "StartClock": "Record the start time in hundredths of a second.",
    "TrimRight": "Remove trailing spaces.",
    "TrimLeft": "Remove leading spaces.",
    "LongStr": "Convert the number to decimal without leading blanks.",
    "HexDigit": "Use upper case for digits above nine.",
    "BinaryString": "Build the string from the low bit upwards.",
    "FullYear": "Treat years below 80 as dates in the next century.",
    "LeapYear": "Test the century and 4000 year exceptions.",
    "IsLeapYear": "Test the century and 4000 year exceptions.",
    "DaysInMonth": "Allow for leap years in February.",
    "WaitMillis": "Delay for the requested number of milliseconds.",
    "ReportSwapProgress": "Show where the program will wait while DOS is active.",
    "RunExternalProgram": "Save the display and communications state around the DOS call.",
    "InitReleaseTables": "Set up the distribution strings.",
    "WriteAt": "Write text relative to the current window.",
    "WriteColourAt": "Select the attribute for this line of text.",
    "CloseWindow": "Put back the screen under the top window.",
    "OpenWindow": "Save the screen and draw the window and title.",
    "NewTimer": "Start a timer in BIOS clock ticks.",
    "NewTimerSecs": "Convert seconds to clock ticks before starting the timer.",
    "TimerExpired": "Test the deadline against the system clock.",
    "ElapsedTime": "Return the time since the timer started.",
    "Tics2Secs": "Convert BIOS clock ticks to seconds.",
    "Secs2Tics": "Convert seconds to BIOS clock ticks.",
    "FileExists": "Look up the name in the DOS directory.",
    "FileLength": "Return the file size or -1 on open error.",
    "CanonicalPath": "Ask DOS for the fully qualified path.",
    "ChangeDirectory": "Expand environment variables before changing the directory.",
    "NamePart": "Take the name following the last drive or path separator.",
    "DirectoryPart": "Keep the drive and directory up to the last separator.",
    "DriveCapacity": "Multiply the cluster count by the cluster size.",
    "DriveFree": "Return the available space on the selected drive.",
    "MakeDirectories": "Create each directory in the path.",
    "EraseFile": "Delete the file and report success.",
    "TryGetMem": "Return a nil pointer if the heap is full.",
    "ReleaseMem": "Free the block and clear its pointer.",
    "HeapFailure": "Allow the caller to handle a full heap.",
    "ColourRect": "Change the attributes without disturbing the characters.",
    "CellOffset": "Locate the character and attribute pair in video memory.",
    "NumberField": "Mark overflow with a question mark.",
    "ZeroPad": "Fill the field with leading zeroes.",
    "RepeatChar": "Build a row of up to 132 characters.",
    "WordAt": "Skip white space between command arguments.",
    "StripBackslash": "Keep the slash on a root directory.",
    "AnsiSequence": "Convert a text attribute to ANSI screen codes.",
    "AnsiColour": "Exchange red and blue for ANSI colour numbering.",
    "DrawLogo": "Centre the title on the text screen.",
    "EncodeFileTime": "Count whole seconds from the Unix epoch.",
    "DecodeFileTime": "Pack the date and time into DOS format.",
    "EmsPageFrame": "Obtain the segment of the EMS page frame.",
    "FreeEmsPages": "Release the EMS handle in DX.",
    "WaitRetrace": "Wait for the display retrace.",
    "StopTone": "Disconnect the speaker from the timer.",
    "StartTone": "Set the speaker frequency in cycles per second.",
    "SetHelpTopic": "Select the help file and topic for the current menu.",
}
GLOBALS = {
    "SwapSize": "Amount to swap",
    "SwapBytes": "Swap area size",
    "SwapToEms": "Use expanded memory",
    "SwapToXms": "Use extended memory",
    "SwapToDisk": "Use a temporary file",
    "ScreenCols": "Characters per row",
    "ScreenRows": "Rows on screen",
    "VideoSeg": "Display memory",
    "ShellDirectory": "Working directory for DOS",
    "CentreCol": "Centre of display",
    "LastKey": "Most recent keystroke",
    "DosStatus": "DOS result code",
    "BiosSeg": "BIOS data area",
    "HelpFileNames": "Context help files",
    "SwapMode": "Shell swap selection",
    "ClockFrac": "Hundredths of a second",
    "StartTimes": "Clock start readings",
    "StopTimes": "Clock end readings",
    "PortResult": "Port status code",
    "ExitAddress": "Previous termination routine",
    "ReleaseInfo": "Distribution flags",
    "DosRegs": "DOS register block",
}
INTERRUPTS = {
    "10": "Video BIOS",
    "11": "Equipment list",
    "14": "Serial BIOS",
    "16": "Keyboard BIOS",
    "1a": "BIOS clock",
    "21": "DOS services",
    "28": "DOS idle",
    "2f": "Multiplex interrupt",
    "33": "Mouse driver",
    "67": "Expanded memory manager",
}
PROCEDURE = re.compile(r"(?im)^([ \t]*)(?:\{\$F[-+]\})?(procedure|function)\s+(\w+)\b")
STRINGS = re.compile(r"'(?:[^'\r\n]|'')*'|\{[^}]*\}|\b[A-Za-z]\w*\b")
EVENTS = [
    ("SetHelpTopic", "Select help for this screen."),
    ("OpenWindow", "Save the screen for the dialogue."),
    ("NewTimer", "Start the timeout."),
    ("StartClock", "Mark the start of the interval."),
    ("GetIntVec", "Save the interrupt vector."),
    ("BlockRead", "Read the next block."),
    ("BlockWrite", "Write the buffered data."),
    ("FindFirst", "Start the directory search."),
    ("GetMem", "Allocate the work area."),
    ("FreeMem", "Return the work area to the heap."),
    ("GetDate", "Read the system date."),
    ("GetTime", "Read the system clock."),
    ("SwapAndExec", "Run the child program."),
    ("TimerExpired", "Check for timeout."),
    ("CloseWindow", "Restore the previous window."),
]
EVENTS = {name.lower(): note for name, note in EVENTS}


def title(unit, semantic, roles):
    if unit.upper() in HEADINGS:
        return HEADINGS[unit.upper()]
    if unit in semantic:
        return semantic[unit]
    role = roles[unit].split(" (")[0]
    return role[0].upper() + role[1:] + "."


def describe(name, body):
    if name in DESCRIPTIONS:
        return DESCRIPTIONS[name]
    topic = re.search(r"SetHelpTopic\('[^']*', *'\^h([A-Za-z0-9 ,/-]{3,48})", body)
    if topic:
        return topic[1].strip() + " settings and help."
    for call, verb in (
        ("SetHelpTopic", "Help for"),
        ("OpenWindow", "Window for"),
        ("ConfirmChoice", "Confirm"),
    ):
        for line in body.split("\n"):
            if call + "(" not in line:
                continue
            fields = re.findall(r"'([ A-Za-z0-9()/-]{4,46})'", line)
            if (
                fields
                and fields[-1].strip().isprintable()
                and re.search("[a-zA-Z]{3}", fields[-1])
            ):
                return verb + " " + fields[-1].strip() + "."
    for event in re.finditer(r"(?i)\b(\w+)\s*\(", body):
        if event[1].lower() in EVENTS:
            return EVENTS[event[1].lower()]
    for token, note in (
        ("ScreenCols", "Allow for the width of the current screen."),
        ("ScreenRows", "Allow for the current screen height."),
        ("ReadKeyCode", "Read a normal or extended key."),
        ("WriteColourAt", "Display the text with its screen attribute."),
        ("WriteAt", "Write the text in the active window."),
        ("MoveCursor", "Position the cursor in the window."),
        ("PortStatus", "Check the result of the port operation."),
        ("SetPortStatus", "Save the port result for the caller."),
        ("TimerExpired", "Test for timeout."),
        ("DosStatus", "Check the DOS return code."),
        ("UpperString", "Fold the text to upper case."),
        ("ReadKeyWord", "Read the scan and character codes."),
        ("VideoSeg", "Access the text display directly."),
        ("SetMouseHandler", "Install the mouse event routine."),
        (" := @", "Install the service routine."),
        ("move(", "Copy the data to the destination."),
        ("fillchar(", "Initialise the work area."),
        ("ioresult", "Check the file operation."),
        ("str(", "Convert the number to text."),
        ("val(", "Convert the text to a number."),
        ("unpacktime(", "Separate the DOS date and time."),
        ("pos(", "Locate the text in the string."),
        ("copy(", "Extract the required part of the string."),
        ("delete(", "Remove characters from the string."),
        ("writeln(", "Write a line of text."),
        ("getenv(", "Look up the DOS environment setting."),
        ("upcase(", "Convert the character to upper case."),
    ):
        if token in body:
            return note
    interrupt = re.search(r"(?i)\bintr\((\d+),", body)
    if interrupt and format(int(interrupt[1]), "x") in INTERRUPTS:
        return "Call the " + INTERRUPTS[format(int(interrupt[1]), "x")] + "."
    if not body:
        return re.sub(r"(?<=[a-z])(?=[A-Z])", " ", name).rstrip("0123456789") + "."
    subject = re.sub(r"\d+$", "", name)
    for unit, noun in SUBJECTS.items():
        if unit in subject:
            for prefix, verb in (
                ("Run", "Call the"),
                ("Set", "Set the"),
                ("Poll", "Poll the"),
                ("Get", "Return the"),
                ("Dispatch", "Dispatch the"),
                ("Process", "Process the"),
                ("Scan", "Scan the"),
            ):
                if name.startswith(prefix):
                    return verb + " " + noun + "."
    words = re.findall("[A-Z][a-z]*", subject)
    if words:
        return words[0] + " " + " ".join(w.lower() for w in words[1:]) + "."
    return subject + "."


def arguments(name, part):
    if name not in ARGS:
        return part
    header = part.split(")", 1)[0]
    keys = re.findall(r"\bArg\d*\b", header)
    values = ARGS[name].split()
    if len(keys) != len(values):
        return part
    mapping = dict(zip(keys, values))
    return STRINGS.sub(lambda m: mapping.get(m[0], m[0]), part)


def pascal(text, unit, banned):
    matches = list(PROCEDURE.finditer(text))
    result = []
    last = 0
    implementation = text.find("implementation")
    for i, m in enumerate(matches):
        result.append(text[last : m.start()])
        last = matches[i + 1].start() if i + 1 < len(matches) else len(text)
        part = text[m.start() : last]
        name = m[3]
        part = arguments(name, part)
        if m.start() > implementation and not re.search(
            r"(?i);\s*(forward|external)\b", part.split("begin", 1)[0]
        ):
            note = describe(name, part)
            if banned.search(note):
                note = describe(name, "")
            result.append(m[1] + "{ " + note + " }\n")
        result.append(part)
    result.append(text[last:])
    lines = []
    since = 0
    for line in "".join(result).split("\n"):
        line = line.rstrip()
        if line.lstrip().startswith("{ "):
            since = 0
        decl = re.match(r"^\s*(\w+)\s*:(?!=)", line)
        if decl and decl[1] in GLOBALS and line.endswith(";") and len(line) < 66:
            line = line.ljust(66) + "{ " + GLOBALS[decl[1]] + " }"
        elif since > 25:
            event = re.match(r"^(\s*)(\w+)\s*\(", line)
            if event and event[2].lower() in EVENTS and len(line) < 72:
                line = line.ljust(72) + "{ " + EVENTS[event[2].lower()] + " }"
                since = 0
        lines.append(line)
        since += 1
    return "\n".join(lines)


def assembly(text):
    out = []
    for line in text.split("\n"):
        line = line.rstrip()
        event = re.match(r"(?i)^\s*int\s+([a-f0-9]+)h$", line)
        entry = re.match(r"^(\w+)(?::|\s+proc\s)", line, re.I)
        if event and event[1].lower() in INTERRUPTS:
            line = line.ljust(40) + "; " + INTERRUPTS[event[1].lower()]
        elif entry and not entry[1].startswith(("Branch", "Saved")):
            out.append("; " + describe(entry[1], ""))
        out.append(line)
    return "\r\n".join(out).strip() + "\r\n"


SUBJECTS = {
    "TermEng": "terminal state",
    "TermKeys": "terminal command",
    "TermUI": "screen settings",
    "TermEmul": "emulator state",
    "ApUart": "UART registers",
    "ApCom": "port status",
    "ApZmodem": "Zmodem transfer state",
    "ApKermit": "Kermit packet",
    "ApAbsPcl": "transfer control record",
    "ApYmodem": "Ymodem batch",
    "ApXmodem": "Xmodem block",
    "ApAscii": "ASCII transfer state",
    "ApFax": "fax scan line",
    "ApInt14": "BIOS port",
    "ApFossil": "FOSSIL driver",
    "ApDigi14": "Digi port",
    "ApPort": "communications driver",
    "ApMisc": "communications data",
    "StrUtil": "string value",
    "Windows": "window state",
    "MouseDrv": "mouse state",
    "SoundQ": "sound queue",
    "FaxData": "fax data",
    "PhoneBk": "phonebook entry",
    "FaxClass": "fax modem",
    "FileMgr": "file selection",
    "Dialer": "dialling state",
    "HostMode": "host session",
    "TermUtil": "terminal settings",
    "MenuFmt": "menu state",
    "NumFmt": "numeric value",
    "ExecSwap": "swap information",
    "CpuProbe": "processor information",
    "SoundTmr": "timer state",
    "Country": "country entry",
    "FileView": "displayed file",
}


def format_pascal(text):
    # Whitespace outside comments, literals, compiler options and assembler.
    keep = re.compile(r"(?is)'(?:[^'\r\n]|'')*'|\{[^}]*\}|\basm\b.*?\bend\b|:=|[,:;]")

    def token(m):
        x = m[0]
        if x == ":=":
            return " := "
        if x in (":", ",", ";") and m.end() < len(text) and not text[m.end()].isspace():
            return x + " "
        return x

    formatted = keep.sub(token, text)
    # Continuation lines of a uses list belong to the same declaration.
    return re.sub(
        r"(?im)^uses ([^;]+);",
        lambda m: "uses " + re.sub(r"\s+", " ", m[1]) + ";",
        formatted,
    )


def inline_labels(text):
    """Name the local targets of BASM jumps before ordinary identifier handling."""

    def block(m):
        labels = {}
        for label, opcode in re.findall(
            r"(?im)^[ \t]*(@[0-9][A-F0-9]{3}):[ \t]*(\w*)", m[0]
        ):
            action = {
                "shr": "ShiftRight",
                "shl": "ShiftLeft",
                "inc": "Advance",
                "dec": "CountDown",
                "lodsb": "NextChar",
                "in": "ReadPort",
                "cmp": "Compare",
                "pop": "Restore",
                "push": "Save",
                "call": "Invoke",
                "or": "TestBits",
                "xor": "ClearReg",
                "jmp": "Continue",
                "": "Done",
            }.get(opcode.lower(), "Step")
            labels[label] = f"@{action}{chr(65 + len(labels))}"
        return re.sub(r"@[0-9][a-fA-F0-9]{3}\b", lambda x: labels.get(x[0], x[0]), m[0])

    return re.sub(r"(?ims)^[ \t]*asm\s*\n.*?^[ \t]*end;", block, text)


def declarations(text):
    """Keep each local and its absolute view on separate lines."""

    def variables(m):
        indent = m[1]
        body = re.sub(r"\s+", " ", m[2].strip())
        items = (
            re.split(r"; (?=[A-Za-z]\w*: )", body) if "record" not in body else [body]
        )
        return (
            indent
            + "var\n"
            + (";\n".join(indent + "  " + item for item in items))
            + "\n"
        )

    text = re.sub(
        r"(?ms)^([ \t]*)var[ \t]+(\w+: (?:(?!^\s*(?:begin|procedure|function|asm|end|var|type)\b).)*?;)[ \t]*\r?\n(?=^[ \t]*(?:begin|procedure|function|asm|\{)\b)",
        variables,
        text,
    )
    return re.sub(
        r"(?m)^([a-zA-Z]\w*)(?=: array|=(?:\^|record|array|function|procedure|string|set|file)\b|: [\w]+(?:\[.*?\])?(?: absolute \w+)?;)",
        r"  \1",
        text,
    )
