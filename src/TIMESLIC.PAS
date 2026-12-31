{ Time slice release for multitaskers. }
{$G+,A+}
unit TimeSlic;
interface
uses TTypes, TermVars, Dos, TermCnst;
var
  ScrArea18Value: Byte absolute ScrArea18;
  TimeArea2Value: Byte absolute TimeArea2;
  ScrArea19Word: Word absolute ScrArea19;
  TimeArea5Word: Word absolute TimeArea5;
  TimeArea5View: TByteArray20 absolute TimeArea5;
  TimeArea11Value: Byte absolute TimeArea11;
  TimeArea13Word: Word absolute TimeArea13;
  TimeArea12Word: Word absolute TimeArea12;
function GetTimeSlic(Arg: Word): TStr10;
procedure UpdateTimeSlic(Arg: Longint);
procedure TimeSlicUpdateTimeSlic;
procedure TimeSlicUpdateTimeSlic2;
implementation

{$F+}
function GetTimeSlic(Arg: Word): TStr10;
begin
  case Arg of
    0:
      begin
        GetTimeSlic := 'AT BIOS';
      end;
    1:
      begin
        GetTimeSlic := 'OS/2';
      end;
    2:
      begin
        GetTimeSlic := 'Windows';
      end;
    3:
      begin
        GetTimeSlic := 'DESQview';
      end;
    4:
      begin
        GetTimeSlic := 'TaskView';
      end;
    5:
      begin
        GetTimeSlic := 'TopView';
      end;
    6:
      begin
        GetTimeSlic := 'DoubleDos';
      end;
    7:
      begin
        GetTimeSlic := 'Virtual';
      end;
  else
    GetTimeSlic := '';
  end;
end;

{$F+}
procedure UpdateTimeSlic(Arg: Longint);
begin
  asm
    mov ax,$1019
    mov bx,word ptr Arg[2]
    mov cx,word ptr Arg
    int $15
  end;
end;

{$F+}
procedure TimeSlicUpdateTimeSlic;
begin
  case ScrArea18Value of
    0:
      begin
        inline($FB);
        asm
          int $28
        end;
      end;
    1:
      begin
        case TimeArea2Value of
          1:
            begin
              inline($FB);
              asm
                xor dx,dx
                mov ax,1
                hlt; db $35,$CA
              end;
            end;
          2:
            begin
              asm
                int $28
              end;
            end;
          3:
            begin
              asm
                mov ah,$86
                xor cx,cx
                mov dx,1
                int $15
              end;
            end;
          4:
            begin
              asm
                mov ax,$1680
                int $2F
              end;
            end;
        end;
      end;
    2, 7:
      begin
        asm
          mov ax,$1680
          int $2F
        end;
      end;
    3, 5:
      begin
        asm
          mov ax,$1000
          int $15
        end;
      end;
    4:
      begin
        Exit;
      end;
    6:
      begin
        asm
          mov ax,$FE01
          int $21
        end;
      end;
  end;
end;

{$F+}
procedure TimeSlicUpdateTimeSlic2;
begin
  ScrArea18Value := 0;
  if Lo(DosVersion) >= 20 then
  begin
    ScrArea18Value := 1;
    if Hi(DosVersion) >= 30 then
    begin
      ScrArea19Word := Hi(DosVersion) div 10 shl 8 + Hi(DosVersion) mod 10;
    end
    else
    begin
      ScrArea19Word := Lo(DosVersion) div 10 shl 8 + Hi(DosVersion);
    end;
  end
  else
  begin
    TimeArea5Word := 18048;
    Intr(47, Registers(TimeArea5View));                               { Call the Multiplex interrupt. }
    if TimeArea5Word = 0 then
    begin
      ScrArea18Value := 2;
    end
    else
    begin
      TimeArea5Word := 5642;
      TimeArea7 := 0;
      Intr(47, Registers(TimeArea5View));
      if TimeArea7 <> 0 then
      begin
        ScrArea18Value := 2;
        ScrArea19Word := TimeArea7;
        Exit;
      end;
    end;
    TimeArea9 := 68;
    TimeArea8 := 69;
    TimeArea11Value := 83;
    TimeArea10 := 81;
    TimeArea5Word := 11009;
    Intr(33, Registers(TimeArea5View));                               { Call the DOS services. }
    if TimeArea5 <> 255 then
    begin
      ScrArea18Value := 3;
      ColoArea36 := 0;
      TimeArea13Word := VideoSeg;
      TimeArea6 := 254;
      Intr(16, Registers(TimeArea5View));
      TimeArea3 := TimeArea13Word;
      if TimeArea3 <> 0 then
      begin
        VideoSeg := TimeArea3;                                        { Access display memory directly. }
      end;
      ScrArea19Word := TimeArea7;
    end
    else
    begin
      TimeArea5Word := 4130;
      TimeArea7 := 0;
      Intr(21, Registers(TimeArea5View));
      if TimeArea7 = 1 then
      begin
        ScrArea18Value := 4;
        ColoArea36 := 0;
        Exit;
      end
      else if TimeArea7 <> 0 then
      begin
        ScrArea19Word := Swap(TimeArea7);
        ScrArea18Value := 5;
        ColoArea36 := 0;
        TimeArea6 := 254;
        TimeArea13Word := VideoSeg;                                   { Access display memory directly. }
        TimeArea12Word := 0;
        Intr(16, Registers(TimeArea5View));
        TimeArea13Word := VideoSeg;
        Exit;
      end;
      TimeArea5Word := 62464;
      Intr(33, Registers(TimeArea5View));
      if TimeArea5 <> 0 then
      begin
        ScrArea18Value := 6;
        ColoArea36 := 0;
        TimeArea6 := 252;
        TimeArea13Word := 0;
        Intr(33, Registers(TimeArea5View));                           { Call the DOS services. }
        if TimeArea13Word <> 0 then
        begin
          VideoSeg := TimeArea13Word;
        end;
      end
      else
      begin
        asm
          mov ax,$1680
          int $2F
          cmp al,0
          jne @@Temp
          mov byte ptr ScrArea18Value,7
        @@Temp:
        end;
        if ScrArea18Value = 7 then
        begin
          Exit;
        end;
      end;
    end;
  end;
end;

end.
