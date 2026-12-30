{ Multitasker detection. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit TaskEnv;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function GetTaskEnv(Arg: integer): TStr10;
procedure RunTaskEnv(Arg: longint);
procedure RunTaskEnv2;
procedure TaskEnvCallDos;
implementation
uses Windows;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (Filler: array[1..2] of byte; Num7: word) end;
  PDataView=^TDataView;
var
  UINum14Value: byte absolute UINum14;
  TaskFlagValue: byte absolute TaskFlag;
  TaskFlag2Value: byte absolute TaskFlag2;
  TaskFlag3Value: byte absolute TaskFlag3;
  TaskFlag4Value: byte absolute TaskFlag4;
  TaskFlag5Value: byte absolute TaskFlag5;
  TaskBufValue: byte absolute TaskBuf;
  InfoFlag171Value: byte absolute InfoFlag171;
  UIFlag26Index: integer absolute UIFlag26;
  TaskNumIndex: integer absolute TaskNum;
  TaskFlagIndex: integer absolute TaskFlag;
  TaskNum2Index: integer absolute TaskNum2;
  TaskLongIndex: integer absolute TaskLong;
  TaskLong2Index: integer absolute TaskLong2;
  VideoSegIndex: integer absolute VideoSeg;
  UIFlag26Word: word absolute UIFlag26;
  TaskFlagWord: word absolute TaskFlag;
  TaskFlagView: TByteArray20 absolute TaskFlag;
{$F+}
{ Get task env. }
function GetTaskEnv(Arg: integer): TStr10;
begin
  case Arg of
    0:
      GetTaskEnv := 'AT BIOS';
    1:
      GetTaskEnv := 'OS/2';
    2:
      GetTaskEnv := 'Windows';
    3:
      GetTaskEnv := 'DesqView';
    4:
      GetTaskEnv := 'TaskView';
    5:
      GetTaskEnv := 'TopView';
    6:
      GetTaskEnv := 'DoubleDos';
    7:
      GetTaskEnv := 'Virtual';
  else
    GetTaskEnv[0] := chr(0);
  end;
end;
{ Run task env. }
procedure RunTaskEnv(Arg: longint);
var Num8: word absolute Arg;
  Temp: TDataView absolute Arg;
begin
  asm
    mov ax,4121
    mov bx,word ptr [bp+8]
    mov cx,word ptr Num8
    int 21
end;
end;
{ Run task env. }
procedure RunTaskEnv2;
begin
  asm
    mov al,UINum14Value
    cmp al,0
    jne @1
    sti
    int 28h
    jmp @9
@1: cmp al,1
    jne @2
    sti
    xor dx,dx
    mov ax,1
    hlt
    db 35h,0CAh
    jmp @9
@2: cmp al,2
    je @3
    cmp al,7
    jne @4
@3: mov ax,1680h
    int 2Fh
    jmp @9
@4: cmp al,3
    je @5
    cmp al,5
    jne @6
@5: mov ax,1000h
    int 15h
    jmp @9
@6: cmp al,4
    jne @7
    jmp @9
    jmp @9
@7: cmp al,6
    jne @9
    mov ax,0FE01h
    int 21h
@9:
end;
end;
{ Access the text display directly. }
procedure TaskEnvCallDos;
begin
  if (lo(dosversion)>=20) then
  begin
    UINum14Value := 1;
    UIFlag26Index := (((lo(dosversion) div 10) * 256) + hi(dosversion));
  end
  else
  begin
    TaskFlagIndex := 18048;
    intr(47, Registers(TaskFlagView));
    if (TaskFlagIndex=0) then
      UINum14Value := 2
    else
    begin
      TaskFlagIndex := 5642;
      TaskNum2Index := 0;
      intr(47, Registers(TaskFlagView));
      if (TaskNum2Index<>0) then
      begin
        UINum14Value := 2;
        UIFlag26Index := TaskNum2Index;
        exit;
      end;
    end;
    TaskFlag4Value := 68;
    TaskFlag3Value := 69;
    TaskBufValue := 83;
    TaskFlag5Value := 81;
    TaskFlagIndex := 11009;
    intr(33, Registers(TaskFlagView));
    if (TaskFlagValue<>255) then
    begin
      UINum14Value := 3;
      InfoFlag171Value := 0;
      TaskLong2Index := VideoSegIndex;
      TaskFlag2Value := 254;
      intr(16, Registers(TaskFlagView));
      TaskNumIndex := TaskLong2Index;
      if (TaskNumIndex<>0) then
        VideoSegIndex := TaskNumIndex;
      UIFlag26Index := TaskNum2Index;
    end
    else
    begin
      TaskFlagIndex := 4130;
      TaskNum2Index := 0;
      intr(21, Registers(TaskFlagView));
      if (TaskNum2Index=1) then
      begin
        UINum14Value := 4;
        InfoFlag171Value := 0;
        exit;
      end
      else
      begin
        if (TaskNum2Index<>0) then
        begin
          UIFlag26Word := swap(TaskNum2Index);
          UINum14Value := 5;
          InfoFlag171Value := 0;
          TaskFlag2Value := 254;
          TaskLong2Index := VideoSegIndex;
          TaskLongIndex := 0;
          intr(16, Registers(TaskFlagView));
          TaskLong2Index := VideoSegIndex;
          exit;
        end;
      end;
      TaskFlagWord := 62464;
      intr(33, Registers(TaskFlagView));
      if (TaskFlagValue<>0) then
      begin
        UINum14Value := 6;
        InfoFlag171Value := 0;
        TaskFlag2Value := 252;
        TaskLong2Index := 0;
        intr(33, Registers(TaskFlagView));
        if (TaskLong2Index<>0) then
          VideoSegIndex := TaskLong2Index;
      end
      else
      begin
        asm
    mov ax,5760
    int 47
    cmp al,0
    jne @339
    mov byte ptr UINum14Value,7
@339:
end;
        if (UINum14Value=7) then
          exit;
      end;
    end;
  end;
end;
begin
  UIFlag26Index := 0;
  UINum14Value := 255;
  TaskNumIndex := 0;
end.
