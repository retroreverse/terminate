{ File positions and attributes. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A-,D-,L-,N-,E-,P-,T-}
unit FileAttr;
interface
uses TTypes;
function GetFileAttr(var Arg; Arg2: longint): byte;
function GetFileAttr2(var Arg): longint;
function GetFileAttr3(var Arg): longint;
function GetFileAttr4(Arg: string): byte;
function FileAttrAssignFile(Arg: string; Arg2: string; var Arg3): byte;
implementation
uses Dos, Overlay, TermCnst, TermVars;
type
  TFields=record case byte of 0: (Buf190: array[0..1] of byte; Num6: word); 1: (Num7: word); 2: (Buf191: array[0..9] of
byte; Num8: word); 3: (Buf192: array[0..7] of byte; Num9: word) end; PFields=^TFields;
  TFields2=record case byte of 0: (Buf190: array[0..1] of byte; Num6: word); 1: (Num7: word) end;
  PFields2=^TFields2;
  TFields3=record case byte of 0: (Buf190: array[0..1] of byte; Num6: word); 1: (Num7: word); 2: (Buf191: array[0..7] of
byte; Num9: word); 3: (Buf192: array[0..9] of byte; Num8: word) end; PFields3=^TFields3;
var
  FileNum5View: TByteArray20 absolute FileNum5;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Get file attr. }
function GetFileAttr(var Arg; Arg2: longint): byte;
var
  Val: byte;
  Val2: byte;
  Num10: word absolute Val2;
  Buf193: byte;
  Val3: byte;
  Total8: longint absolute Val3;
  Num11: word absolute Val3;
begin
  with TFields(Arg) do begin
    GetFileAttr := 0;
    if Num6<>55217 then begin
      exit;
    end;
    FileNum5 := 16897;
    FileNum6 := Num7;
    FileNum7 := 0;
    FileNum8 := 0;
    msdos(Registers(FileNum5View));
    if not (odd(FileFlag12)) then begin
      Num10 := FileNum8;
      Num11 := FileNum5;
      dec(Total8, Num8);
      Total8 := Arg2 - Total8;
      if (Total8>=0) and (Num8>Total8) then begin
        Num9 := Num11;
      end else begin
        FileNum5 := 16896;
        FileNum6 := Num7;
        FileNum7 := TWordView2(Arg2).v;
        FileNum8 := TWordView(Arg2).v;
        msdos(Registers(FileNum5View));
        if odd(FileFlag12) then begin
          exit;
        end;
        Num8 := 0;
        Num9 := 0;
      end;
      GetFileAttr := 1;
    end;
  end;
end;
{ Get file attr. }
function GetFileAttr2(var Arg): longint;
var
  Buf194: array[1..2] of byte;
  Num12: word absolute Buf194;
  Buf195: array[1..2] of byte;
  Num13: word absolute Buf195;
begin
  with TFields2(Arg) do begin
    if Num6=55216 then begin
      GetFileAttr2 := -1;
    end else begin
      FileNum5 := 16897;
      FileNum6 := Num7;
      FileNum7 := 0;
      FileNum8 := 0;
      msdos(Registers(FileNum5View));
      if odd(FileFlag12) then begin
        GetFileAttr2 := -1;
      end else begin
        Num12 := FileNum8;
        Num13 := FileNum5;
        FileNum5 := 16898;
        FileNum6 := Num7;
        FileNum7 := 0;
        FileNum8 := 0;
        msdos(Registers(FileNum5View));
        if odd(FileFlag12) then begin
          GetFileAttr2 := -1;
        end else begin
          GetFileAttr2 := FileNum5 + (longint(FileNum8) shl 16);
          FileNum5 := 16896;
          FileNum6 := Num7;
          FileNum7 := Num12;
          FileNum8 := Num13;
          msdos(Registers(FileNum5View));
          if odd(FileFlag12) then begin
            GetFileAttr2 := -1;
          end;
        end;
      end;
    end;
  end;
end;
{ Get file attr. }
function GetFileAttr3(var Arg): longint;
var
  Buf194: array[1..2] of byte;
  Num12: word absolute Buf194;
  Buf195: array[1..2] of byte;
  Total9: longint absolute Buf195;
  Num13: word absolute Buf195;
begin
  with TFields3(Arg) do begin
    if Num6=55216 then begin
      GetFileAttr3 := -1;
    end else begin
      FileNum5 := 16897;
      FileNum6 := Num7;
      FileNum7 := 0;
      FileNum8 := 0;
      msdos(Registers(FileNum5View));
      if odd(FileFlag12) then begin
        GetFileAttr3 := -1;
      end else begin
        Num12 := FileNum8;
        Num13 := FileNum5;
        if Num6=55218 then begin
          inc(Total9, Num9);
        end else begin
          if Num8<>0 then begin
            dec(Total9, Num8 - Num9);
          end;
        end;
        GetFileAttr3 := Total9;
      end;
    end;
  end;
end;
{ Get file attr. }
function GetFileAttr4(Arg: string): byte;
begin
  if (TOctetView5(Arg).v)=0 then begin
    GetFileAttr4 := 0;
  end else begin
    inc(TOctetView5(Arg).v);
    TOctetView4(Arg).v[TOctetView5(Arg).v] := 0;
    FileNum5 := 17152;
    FileNum9 := sseg;
    FileNum8 := ofs(TOctetView6(Arg).v);
    msdos(Registers(FileNum5View));
    GetFileAttr4 := byte((not (odd(FileFlag12))) and ((FileNum7 and 24)=0));
  end;
end;
{ Check the DOS return code. }
function FileAttrAssignFile(Arg: string; Arg2: string; var Arg3): byte;
var
  Val: byte;
  Buf193: array[1..126] of byte;
  Val4: byte;
  Val5: byte absolute Val4;
  Temp: file absolute Val4;
  Val6: byte;
  Buf196: array[1..126] of byte;
  Val7: byte;
  Val8: byte absolute Val7;
  Temp2: file absolute Val7;
  Val9: byte;
  Val10: byte;
  Num14: word absolute Val10;
  Val11: byte;
  Val12: byte;
  Num15: word absolute Val12;
  Val13: byte;
  Val14: byte;
  Num16: word absolute Val14;
begin
  FileAttrAssignFile := 0;
  word(Arg3) := 0;
  assign(Temp, Arg);
  assign(Temp2, Arg2);
  getfattr(Val5, Num14);
  if DosStatus<>0 then begin
    word(Arg3) := 1;
  end else begin
    getfattr(Val8, Num15);
    if DosStatus<>0 then begin
      if DosStatus<>2 then begin
        word(Arg3) := 2;
      end;
    end else begin
      if Num14=Num15 then begin
        if (Num14 and 32)=0 then begin
          Num16 := Num14 or 32;
        end else begin
          Num16 := Num14 and 65503;
        end;
        setfattr(Val5, Num16);
        if DosStatus<>0 then begin
          word(Arg3) := 3;
        end else begin
          getfattr(Val8, Num15);
          if DosStatus<>0 then begin
            word(Arg3) := 3;
          end;
          FileAttrAssignFile := byte(Num15=Num16);
          setfattr(Val5, Num14);
          if DosStatus<>0 then begin
            word(Arg3) := 3;
          end;
        end;
      end;
    end;
  end;
end;
begin
end.
