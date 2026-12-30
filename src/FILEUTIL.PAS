{ File names, directories and free space. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FileUtil;
interface
uses TTypes;
function FileExists(FileName: string): byte;
function FileLength(FileName: string): longint;
function CanonicalPath(var Path: openstring): byte;
function ChangeDirectory(Directory: string): byte;
function NamePart(Path: string): string;
function DirectoryPart(Path: string): string;
function DriveCapacity(Drive: byte): longint;
function DriveFree(Drive: byte): longint;
function MakeDirectories(Path: TStr79): byte;
function EraseFile(FileName: string): byte;
implementation
uses Dos, Overlay, TermCnst, TermVars, StrUtil;
var
  FileFlag13Word: word absolute FileFlag13;
  DosRegs: TByteArray20 absolute FileFlag13;                      { DOS register block }
  FileFlag15Word: word absolute FileFlag15;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Look up the name in the DOS directory. }
function FileExists(FileName: string): byte;
begin
  findfirst(FileName, 32, SearchRec(FileArea3));
  if DosStatus=0 then begin
    FileExists := 1;
  end else begin
    FileExists := 0;
  end;
end;
{ Return the file size or -1 on open error. }
function FileLength(FileName: string): longint;
var
  Buf190: array[1..128] of byte;
  Temp: file absolute Buf190;
begin
  assign(Temp, FileName);
  reset(Temp, 1);
  if ioresult<>0 then begin
    FileLength := -1;
  end else begin
    {$I+}FileLength := filesize(Temp); {$I-}
    {$I+}close(Temp); {$I-}
  end;
end;
{ Ask DOS for the fully qualified path. }
function CanonicalPath(var Path: openstring): byte;
var
  Val: byte;
  Val2: byte absolute Val;
begin
  CanonicalPath := 0;
  Path := Path+#0;
  FileNum14 := seg(Path);
  FileNum12 := ofs(byte(Path[1]));
  FileNum15 := seg(Path);
  FileNum13 := ofs(byte(Path[1]));
  FileFlag14 := 96;
  intr(33, Registers(DosRegs));
  if (FileNum16 and 1)=1 then begin
    exit;
  end;
  CanonicalPath := 1;
  Val2 := 0;
  while (byte(Path[Val2 + 1])<>0) and (Val2<128) do begin
    inc(Val2);
  end;
  byte(Path[0]) := Val2;
end;
{ Expand environment variables before changing the directory. }
function ChangeDirectory(Directory: string): byte;
begin
  chdir(StripBackslash(ExpandEnv(Directory)));
  ChangeDirectory := byte(ioresult=0);
end;
{ Take the name following the last drive or path separator. }
function NamePart(Path: string): string;
var
  Val3: byte;
  Val4: byte absolute Val3;
begin
  Val4 := TOctetView5(Path).v;
  while (Val4>1) and (not ((TOctetView4(Path).v[Val4 - 1]) in [58, 92])) do begin
    dec(Val4);
  end;
  NamePart := copy(Path, Val4, 255);
end;
{ Keep the drive and directory up to the last separator. }
function DirectoryPart(Path: string): string;
var
  Val3: byte;
  Val4: byte absolute Val3;
begin
  Val4 := TOctetView5(Path).v;
  while (Val4>1) and (not ((TOctetView4(Path).v[Val4 - 1]) in [58, 92])) do begin
    dec(Val4);
  end;
  DirectoryPart := copy(Path, 1, Val4 - 1);
end;
{ Multiply the cluster count by the cluster size. }
function DriveCapacity(Drive: byte): longint;
begin
  FileFlag14 := 54;
  FileFlag15 := Drive;
  intr(33, Registers(DosRegs));
  if FileFlag13Word=65535 then begin
    DriveCapacity := -1;
  end else begin
    if (FileFlag15Word=65535) or ((FileFlag15Word * (longint(FileFlag13Word) * FileNum11))=1073725440) then begin
      DriveCapacity := 1;
    end else begin
      DriveCapacity := FileFlag15Word * (longint(FileFlag13Word) * FileNum11);
    end;
  end;
end;
{ Return the available space on the selected drive. }
function DriveFree(Drive: byte): longint;
begin
  FileFlag14 := 54;
  FileFlag15 := Drive;
  intr(33, Registers(DosRegs));
  if FileFlag13Word=65535 then begin
    DriveFree := -1;
  end else begin
    if (FileNum10=65535) or ((FileNum11 * (longint(FileFlag13Word) * FileNum10))=1073725440) then begin
      DriveFree := 1;
    end else begin
      DriveFree := FileNum11 * (longint(FileFlag13Word) * FileNum10);
    end;
  end;
end;
{ Create each directory in the path. }
function MakeDirectories(Path: TStr79): byte;
var
  Val5: byte;
  Val6: byte absolute Val5;
  Buf191: array[1..3] of byte;
  Num6: word absolute Buf191;
begin
  Path := AddBackslash(Path);
  for Val6 := 2 to TOctetView15(Path).v do begin
    if (TOctetView14(Path).v[Val6])=92 then begin
      mkdir(copy(Path, 1, Val6 - 1));
      Num6 := ioresult;
    end;
  end;
  MakeDirectories := byte(Num6=0);
end;
{ Delete the file and report success. }
function EraseFile(FileName: string): byte;
var
  Buf192: array[1..128] of byte;
  Temp2: file absolute Buf192;
begin
  assign(Temp2, FileName);
  erase(Temp2);
  EraseFile := byte(ioresult=0);
end;
end.
