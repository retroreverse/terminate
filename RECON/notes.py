"""Comment vocabulary for the application and device drivers."""

import re
import style

TITLES = dict(
    line.split("|")
    for line in """ColoSele|Screen colours and display modes
ConnStar|Start a connection
ConnStri|Connection strings
CounCode|Country codes
DiskErro|Disk error handling
DownAsci|Terminal startup and ASCII transfers
DownUplo|Uploads and downloads
EntrUser|User entries
ErroAddr|Error handlers
ErroStat|Error status
FileClos|File handling
FileSend|Send files
FileTran|File transfers
FileWrit|File output
InitOpen|Open files at startup
KeybWrit|Keyboard and screen services
LineTime|Line timing
LogCfg|Log options
NumbRemo|Remote numbers
PathPrin|Paths and printing
PhonEntr|Phonebook entries
ReadRese|File input
ReceAnsw|Receive and answer calls
SeleDire|Directory selection
SendCarr|Sending and carrier status
SessTime|Session timing
SizeFile|File sizes
SortMenu|Sort options
StarTime|Start time
TimeErro|Time and error handling
WritRese|File output
WritTime|Time display
PartAsse|Low-level services
TwoObje|Object initialisation and cleanup
KeyTables|Table operations
SetupIntl|International settings and keyboard options""".splitlines()
)

ACTIONS = {
    **style.EVENTS,
    "assign": "Associate the file with its DOS name.",
    "reset": "Open an existing file.",
    "rewrite": "Start a new file.",
    "append": "Position at the end of the text file.",
    "rename": "Change the DOS filename.",
    "erase": "Remove the file from disk.",
    "seek": "Position the file before the next transfer.",
    "close": "Release the file handle.",
    "flush": "Write any pending output.",
    "findnext": "Continue the directory search.",
    "getdir": "Save the current directory.",
    "chdir": "Change working directory.",
    "fsplit": "Separate the drive, path, name and extension.",
    "getftime": "Read the packed file time.",
    "setftime": "Set the file date and time.",
    "getfattr": "Read the file attributes.",
    "setfattr": "Change the file attributes.",
    "unpacktime": "Separate the DOS date and time.",
    "packtime": "Pack the date and time for DOS.",
    "getcbreak": "Read the DOS break setting.",
    "setcbreak": "Set DOS break checking.",
    "setintvec": "Set the interrupt vector.",
    "swapvectors": "Exchange the DOS interrupt vectors.",
    "exec": "Pass control to the child process.",
    "fillchar": "Initialise the work area.",
    "move": "Copy the data to the destination.",
    "str": "Convert the number to text.",
    "val": "Read the number and return the error position.",
    "delete": "Remove characters from the string.",
    "insert": "Insert the text at the requested position.",
    "write": "Send the next part of the output.",
    "writeln": "Finish the output line.",
    "readln": "Read through the end of the line.",
    "delay": "Wait for the specified number of milliseconds.",
    "getenv": "Look up the DOS environment setting.",
    "new": "Allocate storage on the heap.",
    "dispose": "Release the heap storage.",
    "updatecrc32": "Accumulate the CRC for the next character.",
    "portstatus": "Check the result of the port operation.",
    "setportstatus": "Save the port result for the caller.",
    "readkeycode": "Read a normal or extended key.",
    "movecursor": "Position the cursor in the window.",
    "writecolourat": "Display the text with its screen attribute.",
    "upperstring": "Fold the text to upper case.",
    "setflag": "Set the selected bits.",
    "clearflag": "Clear the selected bits.",
}
TESTS = [
    (r"\bIOResult\b", "Check the file operation."),
    (r"\bDosError\b|\bDosStatus\b", "Check the DOS return code."),
    (r"\bEof\s*\(", "Check for the end of the file."),
    (r"\bFileSize\s*\(", "Get the file length in records."),
    (r"\bFilePos\s*\(", "Read the current record number."),
    (r"\bMemAvail\b", "Check available heap space."),
    (r"\bMaxAvail\b", "Check the largest free heap block."),
    (r"\bScreenCols\b", "Allow for the width of the current screen."),
    (r"\bScreenRows\b", "Allow for the current screen height."),
    (r"\bLastKey\b", "Check the keyboard input."),
    (r"\bVideoSeg\b", "Access display memory directly."),
    (r"\bPos\(", "Locate the text in the string."),
    (r"\bCopy\(", "Extract the required part of the string."),
    (r"\bUpCase\(", "Convert the character to upper case."),
    (r"\bSeg0040\b", "Access the BIOS data area."),
    (r"\bPortW?\[", "Access the hardware port."),
    (r"\bSwapToEms\b", "Check the expanded memory option."),
    (r"\bErrorAddr\s*:=\s*@", "Keep the procedure addresses together."),
    (r"\bExitProc\s*:=", "Set the DOS exit procedure."),
    (r"\bNewTimer\(", "Start the timeout."),
    (r"\bTimerExpired\(", "Test for timeout."),
    (r"\bFlagIsSet\(", "Test the selected bits."),
]
TESTS = [(re.compile(p, re.I), note) for p, note in TESTS]
CALL = re.compile(r"^\s*(\w+)\s*\(")


def comment(line):
    m = CALL.match(line)
    if m and m[1].lower() in ACTIONS:
        return ACTIONS[m[1].lower()]
    if m and m[1].lower() == "intr":
        v = re.search(r"\((\d+),", line)
        if v and format(int(v[1]), "x") in style.INTERRUPTS:
            return "Call the " + style.INTERRUPTS[format(int(v[1]), "x")] + "."
    if ":=" in line or re.match(r"\s*(?:if |while |until |case )", line, re.I):
        for pattern, note in TESTS:
            if pattern.search(line):
                return note


def annotate(text, unit):
    result = []
    # Keep the same argument vocabulary in a declaration and its body.
    since = 30
    impl = False
    for line in text.splitlines():
        if line.strip().lower() == "implementation":
            impl = True
        match = style.PROCEDURE.match(line)
        if (
            impl
            and match
            and match[3] in style.DESCRIPTIONS
            and not re.search("forward|external", line)
        ):
            result.append(match[1] + "{ " + style.DESCRIPTIONS[match[3]] + " }")
            since = 0
        decl = re.match(r"^\s*(\w+)\s*:(?!=)", line)
        if decl and decl[1] in style.GLOBALS and line.endswith(";") and len(line) < 66:
            line = line.ljust(66) + "{ " + style.GLOBALS[decl[1]] + " }"
        elif impl and since >= 10:
            note = comment(line)
            if note:
                if len(line) < 66 and len(note) <= 46:
                    line = line.ljust(70) + "{ " + note + " }"
                else:
                    result.append(re.match(r"\s*", line)[0] + "{ " + note + " }")
                since = 0
        result.append(line)
        since += 1
    return "\n".join(result)
