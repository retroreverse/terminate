{ Multitasker detection. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit TaskEnv;
interface
uses Imports;
function GetTaskEnv(Arg: word): TStr10;
procedure TaskEnvUpdateTaskEnv4(Arg: longint);
procedure TaskEnvUpdateTaskEnv5;
procedure UppercaseTaskEnv;
implementation

{ Dispatch on Arg. }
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
    8: begin
      GetTaskEnv := 'Windows NT';
    end;
  else
    GetTaskEnv := '';
  end;
end;


{ Pass the two halves of the argument to interrupt 15h function 1019h. }
procedure TaskEnvUpdateTaskEnv4(Arg: longint); assembler;

  asm
    mov ax,$1019
    mov bx,word ptr Arg+2
    mov cx,word ptr Arg
    int $15
  end;


{ Dispatch on TaskArea. }
procedure TaskEnvUpdateTaskEnv5;

begin
  case TaskArea of
    0: begin
      asm
        sti
        int $28
      end;
    end;
    1: begin
      case DgroArea256 of
        1: begin
          asm
            sti
            xor dx,dx
            mov ax,1
            hlt
            db $35,$CA
          end;
        end;
        2: begin
          asm
            int $28
          end;
        end;
        3: begin
          asm
            mov ah,$86
            xor cx,cx
            mov dx,1
            int $15
          end;
        end;
        4: begin
          asm
            mov ax,$1680
            int $2F
          end;
        end;
      end;
    end;
    2, 7, 8: begin
      asm
        mov ax,$1680
        int $2F
      end;
    end;
    3, 5: begin
      asm
        mov ax,$1000
        int $15
      end;
    end;
    4: begin
      exit;
    end;
    6: begin
      asm
        mov ax,$FE01
        int $21
      end;
    end;
  end;
end;


{ Update TaskArea, TaskArea2, Temp2 and call MsDos. }
procedure UppercaseTaskEnv;
var
  Temp: TByteArray1;  { temp }
  Temp2: TStr60;  { GetEnv result }
  Value: byte;
  Value2: byte absolute Temp2;
  Temp3: TCharArray61 absolute Temp2;

begin
  TaskArea := 0;
  if lo(DosVersion)>=20 then begin
    TaskArea := 1;
    if hi(DosVersion)>=30 then begin
      TaskArea2 := hi(DosVersion) div 10*256+hi(DosVersion) mod 10;
    end else begin
      TaskArea2 := lo(DosVersion) div 10*256+hi(DosVersion);
    end;
  end else begin
    Temp2 := GetEnv('OS');
    for Value := 1 to Value2 do begin
      Temp3[Value] := upcase(Temp3[Value]);                           { Convert the character to upper case. }
    end;
    if Temp2='WINDOWS_NT' then begin
      TaskArea := 8;
    end else begin
      TaskArea4 := 13062;
      MsDos(TaskArea4);
      if (TaskArea6=5) and (TaskArea7=50) then begin
        TaskArea := 8;
      end else begin
        TaskArea4 := 18048;
        Intr(47, TaskArea4);                                          { Call the Multiplex interrupt. }
        if TaskArea4=0 then begin
          TaskArea := 2;
        end else begin
          TaskArea4 := 5642;
          TaskArea6Word := 0;
          Intr(47, TaskArea4);
          if TaskArea6Word<>0 then begin
            TaskArea := 2;
            TaskArea2 := TaskArea6Word;
            exit;
          end;
        end;
        TaskArea9 := 68;
        TaskArea8 := 69;
        TaskArea11 := 83;
        TaskArea10 := 81;
        TaskArea4 := 11009;
        Intr(33, TaskArea4);                                          { Call the DOS services. }
        if TaskArea4Value<>255 then begin
          TaskArea := 3;
          OpCrArea12 := 0;
          TaskArea13 := VideoSeg;
          TaskArea5 := 254;
          Intr(16, TaskArea4);
          TaskArea3 := TaskArea13;
          if TaskArea3<>0 then begin
            VideoSeg := TaskArea3;
          end;
          TaskArea2 := TaskArea6Word;
        end else begin
          TaskArea4 := 4130;
          TaskArea6Word := 0;
          Intr(21, TaskArea4);
          if TaskArea6Word=1 then begin
            TaskArea := 4;
            OpCrArea12 := 0;
            exit;
          end else if TaskArea6Word<>0 then begin
            TaskArea2 := swap(TaskArea6Word);
            TaskArea := 5;
            OpCrArea12 := 0;
            TaskArea5 := 254;
            TaskArea13 := VideoSeg;                                   { Access display memory directly. }
            TaskArea12 := 0;
            Intr(16, TaskArea4);
            TaskArea13 := VideoSeg;
            exit;
          end;
          TaskArea4 := 62464;
          Intr(33, TaskArea4);
          if TaskArea4Value<>0 then begin
            TaskArea := 6;
            OpCrArea12 := 0;
            TaskArea5 := 252;
            TaskArea13 := 0;
            Intr(33, TaskArea4);                                      { Call the DOS services. }
            if TaskArea13<>0 then begin
              VideoSeg := TaskArea13;
            end;
          end else begin
            asm
              mov ax,$1680
              int $2F
              cmp al,0
              jne @Branch1
              mov byte ptr TaskArea,7
            @Branch1:
            end;
            if TaskArea=7 then begin
              exit;
            end;
          end;
        end;
      end;
    end;
  end;
end;

end.
