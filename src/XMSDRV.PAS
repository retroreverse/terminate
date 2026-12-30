{ XMS driver interface. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit XmsDrv;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function GetXmsDrv: boolean;
function GetXmsDrv2(var Arg; var Arg2): byte;
function GetXmsDrv3(Arg: integer; var Arg2): byte;
function GetXmsDrv4(Arg2: integer): byte;
function SetXmsDrv(Arg3: longint; Arg4: integer; Arg5: longint; Arg: integer; Arg2: longint): byte;
implementation
uses OpCrt;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  PDataView=^TDataView;
var
  XmsDNumValue: byte absolute XmsDNum;
  XmsDNum2Value: byte absolute XmsDNum2;
  XmsDNumCount: longint absolute XmsDNum;
{$F+}
{ Get xms drv. }
function GetXmsDrv: boolean;
begin
  GetXmsDrv := (XmsDNumCount<>0);
end;
{ Get xms drv. }
function GetXmsDrv2(var Arg; var Arg2): byte;
var Val: byte;
begin
  inline($B4/$08/
    $FF/$1E/>XmsDNumCount/
    $09/$C0/
    $74/$10/
    $30/$DB/
    $C4/$BE/>Arg/
    $26/$89/$15/
    $C4/$BE/>Arg2/
    $26/$89/$05/
    $88/$5E/<Val);
  GetXmsDrv2 := Val;
end;
{ Get xms drv. }
function GetXmsDrv3(Arg: integer; var Arg2): byte;
var Val: byte;
begin
  inline($B4/$09/
    $8B/$96/>Arg/
    $FF/$1E/>XmsDNumCount/
    $A9/$01/$00/
    $74/$09/
    $30/$DB/
    $C4/$BE/>Arg2/
    $26/$89/$15/
    $88/$5E/<Val);
  GetXmsDrv3 := Val;
end;
{ Get xms drv. }
function GetXmsDrv4(Arg2: integer): byte;
var Val: byte;
begin
  inline($B4/$0A/
    $8B/$96/>Arg2/
    $FF/$1E/>XmsDNumCount/
    $A9/$01/$00/
    $74/$02/
    $30/$DB/
    $88/$5E/<Val);
  GetXmsDrv4 := Val;
end;
{ Move block. }
function MoveBlock(var R): byte;
  inline($8C/$D8/
    $8E/$C0/
    $5E/
    $1F/
    $50/
    $B4/$0B/
    $26/$FF/$1E/>XmsDNumCount/
    $1F/
    $A9/$01/$00/
    $75/$04/
    $88/$D8/
    $EB/$02/
    $30/$C0);
{ Set xms drv. }
function SetXmsDrv(Arg3: longint; Arg4: integer; Arg5: longint; Arg: integer; Arg2: longint): byte;
var R: record
    Len: longint; SrcH: integer; SrcO: longint; DstH: integer; DstO: longint;
  end;
begin
  R.Len := Arg3;
  R.SrcH := Arg4;
  R.SrcO := Arg5;
  R.DstH := Arg;
  R.DstO := Arg2;
  SetXmsDrv := MoveBlock(R);
end;
begin
  asm
    mov ah,48
    int 33
    cmp al,3
    jb @142
    mov ax,17152
    int 47
    cmp al,128
    jne @120
    mov al,1
    jmp @122
@120:
    xor al,al
@122:
    or al,al
    je @138
    mov ax,17168
    int 47
    mov ax,bx
    mov dx,es
    mov word ptr XmsDNumValue,ax
    mov word ptr XmsDNum2Value,dx
    jmp @140
@138:
    xor ax,ax
    mov word ptr XmsDNumValue,ax
    mov word ptr XmsDNum2Value,ax
@140:
    jmp @14A
@142:
    xor ax,ax
    mov word ptr XmsDNumValue,ax
    mov word ptr XmsDNum2Value,ax
@14A:
end;
end.
