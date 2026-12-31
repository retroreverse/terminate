{ Multitasker detection. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit TaskEnv;
interface
uses TTypes;
function GetTaskEnv(Arg: word): TStr10;
procedure RunTaskEnv3(Arg: word; Arg2: word);
procedure RunTaskEnv2;
procedure TaskEnvCallDos;
implementation
uses Dos, Overlay, TermCnst, TermVars;
var
  UIFlag27Word: word absolute UIFlag27;
  TaskFlag2Word: word absolute TaskFlag2;
  TaskFlag2View: TByteArray20 absolute TaskFlag2;
{ Get task env. }
function GetTaskEnv(Arg: word): TStr10;
begin
  case Arg of
    0: begin
      GetTaskEnv := 'AT BIOS';
    end;
    1: begin
      GetTaskEnv := 'OS/2';
    end;
    2: begin
      GetTaskEnv := 'Windows';
    end;
    3: begin
      GetTaskEnv := 'DESQview';
    end;
    4: begin
      GetTaskEnv := 'TaskView';
    end;
    5: begin
      GetTaskEnv := 'TopView';
    end;
    6: begin
      GetTaskEnv := 'DoubleDos';
    end;
    7: begin
      GetTaskEnv := 'Virtual';
    end;
    else begin
      GetTaskEnv := '';
    end;
  end;
end;
{ Run task env. }
procedure RunTaskEnv3(Arg: word; Arg2: word);
begin
  asm
    mov ax,$1019
    mov bx,Arg
    mov cx,Arg2
    int $15
  end;
end;
{ Run task env. }
procedure RunTaskEnv2;
begin
  asm
    mov al,TaskFlag
    cmp al,0
    jne @CompareA
    sti
    int $28
    jmp @DoneH
  @CompareA: cmp al,1
    jne @CompareB
    sti
    xor dx,dx
    mov ax,1
    hlt
    xor ax,$EBCA
    das
  @CompareB: cmp al,2
    je @StepC
    cmp al,7
    jne @CompareD
  @StepC: mov ax,$1680
    int $2F
    jmp @DoneH
  @CompareD: cmp al,3
    je @StepE
    cmp al,5
    jne @CompareF
  @StepE: mov ax,$1000
    int $15
    jmp @DoneH
  @CompareF: cmp al,4
    jne @CompareG
    jmp @DoneH
    jmp @DoneH
  @CompareG: cmp al,6
    jne @DoneH
    mov ax,$FE01
    int $21
  @DoneH:
  end;
end;
{ Access the text display directly. }
procedure TaskEnvCallDos;
begin
  TaskFlag := 0;
  if byte(dosversion)>=20 then begin
    TaskFlag := 1;
    if hi(dosversion)>=30 then begin
      UIFlag27Word := ((hi(dosversion) div 10) * 256) + (hi(dosversion) mod 10);
    end else begin
      UIFlag27Word := ((lo(dosversion) div 10) * 256) + hi(dosversion);
    end;
  end else begin
    TaskFlag2Word := 18048;
    intr(47, Registers(TaskFlag2View));
    if TaskFlag2Word=0 then begin
      TaskFlag := 2;
    end else begin
      TaskFlag2Word := 5642;
      TaskNum2 := 0;
      intr(47, Registers(TaskFlag2View));
      if TaskNum2<>0 then begin
        TaskFlag := 2;
        UIFlag27Word := TaskNum2;
        exit;
      end;
    end;
    TaskFlag5 := 68;
    TaskFlag4 := 69;
    TaskFlag7 := 83;
    TaskFlag6 := 81;
    TaskFlag2Word := 11009;
    intr(33, Registers(TaskFlag2View));
    if TaskFlag2<>255 then begin
      TaskFlag := 3;
      DirectVideo := 0;
      TaskNum4 := VideoSeg;
      TaskFlag3 := 254;
      intr(16, Registers(TaskFlag2View));
      TaskNum := TaskNum4;
      if TaskNum<>0 then begin
        VideoSeg := TaskNum;
      end;
      UIFlag27Word := TaskNum2;
    end else begin
      TaskFlag2Word := 4130;
      TaskNum2 := 0;
      intr(21, Registers(TaskFlag2View));
      if TaskNum2=1 then begin
        TaskFlag := 4;
        DirectVideo := 0;
        exit;
      end else begin
        if TaskNum2<>0 then begin
          UIFlag27Word := swap(TaskNum2);
          TaskFlag := 5;
          DirectVideo := 0;
          TaskFlag3 := 254;
          TaskNum4 := VideoSeg;
          TaskNum3 := 0;
          intr(16, Registers(TaskFlag2View));
          TaskNum4 := VideoSeg;
          exit;
        end;
      end;
      TaskFlag2Word := 62464;
      intr(33, Registers(TaskFlag2View));
      if TaskFlag2<>0 then begin
        TaskFlag := 6;
        DirectVideo := 0;
        TaskFlag3 := 252;
        TaskNum4 := 0;
        intr(33, Registers(TaskFlag2View));
        if TaskNum4<>0 then begin
          VideoSeg := TaskNum4;
        end;
      end else begin
        asm
          mov ax,$1680
          int $2F
          cmp al,0
          jne @DoneA
          mov TaskFlag,7
        @DoneA:
        end;
        if TaskFlag=7 then begin
          exit;
        end;
      end;
    end;
  end;
end;
begin
  UIFlag27Word := 0;
  TaskFlag := 255;
  TaskNum := 0;
end.
