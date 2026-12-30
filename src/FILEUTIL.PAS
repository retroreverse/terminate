{ File names, directories and free space. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit FileUtil;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function FileExists(FileName: string): boolean;
function FileLength(FileName: string): longint;
function CanonicalPath(var Path: openstring): boolean;
function ChangeDirectory(Directory: string): boolean;
function NamePart(Path: string): string;
function DirectoryPart(Path: string): string;
function DriveCapacity(Drive: byte): longint;
function DriveFree(Drive: byte): longint;
function MakeDirectories(Path: TStr79): boolean;
implementation
uses TermEmul, StrUtil;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (Val: byte);
    1: (Buf2: array[0..78] of byte);
    2: (Temp: TStr79) end;
  PDataView=^TDataView;
var
  FileFlag6Value: byte absolute FileFlag6;
  FileLongValue: byte absolute FileLong;
  FileFlag5Index: integer absolute FileFlag5;
  FileNum10Index: integer absolute FileNum10;
  FileLongIndex: integer absolute FileLong;
  FileFlag7Index: integer absolute FileFlag7;
  DosStatus: integer absolute DosError;                           { DOS result code }
  FileFlag5Word: word absolute FileFlag5;
  FileNum10Word: word absolute FileNum10;
  FileNum11Word: word absolute FileNum11;
  FileLongWord: word absolute FileLong;
  FileNum12Word: word absolute FileNum12;
  FileNum13Word: word absolute FileNum13;
  FileNum14Word: word absolute FileNum14;
  FileNum15Word: word absolute FileNum15;
  FileFlag5View: TByteArray20 absolute FileFlag5;
  FileBuf9View: TByteArray43 absolute FileBuf9;
{$F+}
{ Look up the name in the DOS directory. }
function FileExists(FileName: string): boolean;
begin
  findfirst(FileName, 32, SearchRec(FileBuf9View));
  if (DosStatus=0) then
    FileExists := true
  else
    FileExists := false;
end;
{ Return the file size or -1 on open error. }
function FileLength(FileName: string): longint;
var Temp2: file;
begin
  assign(Temp2, FileName);
  reset(Temp2, 1);
  if (ioresult<>0) then
    FileLength := (-1)
  else
  begin
    {$I+}FileLength := filesize(Temp2); {$I-}
    {$I+}close(Temp2); {$I-}
  end;
end;
{ Ask DOS for the fully qualified path. }
function CanonicalPath(var Path: openstring): boolean;
var Val2: byte;
begin
  CanonicalPath := false;
  Path := Path+#0;
  FileNum14Word := seg(Path);
  FileNum12Word := ofs(byte(Path[1]));
  FileNum15Word := seg(Path);
  FileNum13Word := ofs(byte(Path[1]));
  FileFlag6Value := 96;
  intr(33, Registers(FileFlag5View));
  if ((FileFlag7Index and 1)=1) then exit;
  CanonicalPath := true;
  Val2 := 0;
  while ((byte(Path[(Val2 + 1)])<>0) and (Val2<128)) do
    inc(Val2);
  byte(Path[0]) := Val2;
end;
{ Expand environment variables before changing the directory. }
function ChangeDirectory(Directory: string): boolean;
begin
  chdir(StripBackslash(ExpandEnv(Directory)));
  ChangeDirectory := (ioresult=0);
end;
{ Take the name following the last drive or path separator. }
function NamePart(Path: string): string;
var Val3: byte;
  Temp3: TDataView absolute Path;
begin
  Val3 := Temp3.Val;
  while ((Val3>1) and (not (Temp3.Buf2[(Val3 - 1)] in [58, 92]))) do
    dec(Val3);
  NamePart := copy(Path, Val3, 255);
end;
{ Keep the drive and directory up to the last separator. }
function DirectoryPart(Path: string): string;
var Val3: byte;
  Temp3: TDataView absolute Path;
begin
  Val3 := Temp3.Val;
  while ((Val3>1) and (not (Temp3.Buf2[(Val3 - 1)] in [58, 92]))) do
    dec(Val3);
  DirectoryPart := copy(Path, 1, (Val3 - 1));
end;
{ Multiply the cluster count by the cluster size. }
function DriveCapacity(Drive: byte): longint;
begin
  FileFlag6Value := 54;
  FileLongValue := Drive;
  intr(33, Registers(FileFlag5View));
  if (word(FileFlag5Index)=65535) then
    DriveCapacity := (-1)
  else
  begin
    if ((word(FileLongIndex)=65535) or ((FileLongWord * (longint(FileFlag5Word) * FileNum11Word))=1073725440)) then
      DriveCapacity := 1
    else
      DriveCapacity := (FileLongWord * (longint(FileFlag5Word) * FileNum11Word));
  end;
end;
{ Return the available space on the selected drive. }
function DriveFree(Drive: byte): longint;
begin
  FileFlag6Value := 54;
  FileLongValue := Drive;
  intr(33, Registers(FileFlag5View));
  if (word(FileFlag5Index)=65535) then
    DriveFree := (-1)
  else
  begin
    if ((word(FileNum10Index)=65535) or ((FileNum11Word * (longint(FileFlag5Word) * FileNum10Word))=1073725440)) then
      DriveFree := 1
    else
      DriveFree := (FileNum11Word * (longint(FileFlag5Word) * FileNum10Word));
  end;
end;
{ Create each directory in the path. }
function MakeDirectories(Path: TStr79): boolean;
var Val4: byte;
  Idx: integer;
  Temp3: TDataView absolute Path;
begin
  Temp3.Temp := AddBackslash(Path);
  for Val4 := 2 to Temp3.Val do
  begin
    if (Temp3.Buf2[Val4]=92) then
    begin
      mkdir(copy(Path, 1, (Val4 - 1)));
      Idx := ioresult;
    end;
  end;
  MakeDirectories := (Idx=0);
end;
end.
