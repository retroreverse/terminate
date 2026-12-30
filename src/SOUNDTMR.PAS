{ Sound/timer primitives. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit SoundTmr;
interface
uses TTypes;
procedure RunSoundTmr(Arg: string);
procedure RunSoundTmr10(Arg: word; Arg2: word; Arg3: word; Arg4: word);
procedure RunSoundTmr11(Arg: word; Arg2: word);
procedure RunSoundTmr12(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: word; Arg7: word);
procedure RunSoundTmr13(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: word);
procedure RunSoundTmr14(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: word);
procedure RunSoundTmr15(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word);
procedure RunSoundTmr16(Arg: word);
procedure RunSoundTmr17(Arg: word);
procedure SetSoundTmr;
function GetSoundTmr2(Arg: word): byte;
procedure PollSoundTmr(Arg: word);
implementation
uses Dos, Overlay, TermCnst, TermVars, TaskEnv;
{$F-}
procedure SetSoundTmr2; forward;
{$F+}
{ Call the timer state. }
procedure RunSoundTmr(Arg: string);
begin
end;
{ Call the timer state. }
procedure RunSoundTmr10(Arg: word; Arg2: word; Arg3: word; Arg4: word);
begin
end;
{ Call the timer state. }
procedure RunSoundTmr11(Arg: word; Arg2: word);
begin
end;
{ Call the timer state. }
procedure RunSoundTmr12(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: word; Arg7: word);
begin
end;
{ Call the timer state. }
procedure RunSoundTmr13(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: word);
begin
end;
{ Call the timer state. }
procedure RunSoundTmr14(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: word);
begin
end;
{ Call the timer state. }
procedure RunSoundTmr15(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word);
begin
end;
{ Call the timer state. }
procedure RunSoundTmr16(Arg: word);
begin
end;
{ Call the timer state. }
procedure RunSoundTmr17(Arg: word);
begin
end;
{ Set the timer state. }
procedure SetSoundTmr;
begin
  memw[64: 26] := memw[64: 28];
end;
{ Return the timer state. }
function GetSoundTmr2(Arg: word): byte;
begin
  GetSoundTmr2 := 1;
end;
{$F-}
{ Install the service routine. }
procedure SetSoundTmr2;
begin
  EngAddr := @RunSoundTmr;
  EngAddr2 := @RunSoundTmr10;
  EngAddr3 := @RunSoundTmr11;
  EngAddr4 := @RunSoundTmr12;
  EngAddr5 := @RunSoundTmr13;
  EngAddr6 := @RunSoundTmr14;
  EngAddr7 := @RunSoundTmr15;
  EngAddr8 := @RunSoundTmr16;
  EngAddr9 := @RunSoundTmr17;
  EmulAddr2 := @SetSoundTmr;
  EmulAddr3 := @GetSoundTmr2;
  asm
    mov ah,3
    int $10
    mov SounNum2,cx
  end;
end;
{$F+}
{ Poll the timer state. }
procedure PollSoundTmr(Arg: word);
var
  Buf190: array[1..4] of byte;
  Total8: longint absolute Buf190;
  Buf191: array[1..4] of byte;
  Total9: longint absolute Buf191;
  Buf192: array[1..4] of byte;
  Total10: longint absolute Buf192;
begin
  Total8 := 4194412;
  Total10 := PLongAt0(Total8)^;
  Total9 := 0;
  repeat
    if (PLongAt0(Total8)^)<Total10 then begin
      Total9 := 1573040 - (Total10 - (PLongAt0(Total8)^));
    end else begin
      Total9 := (PLongAt0(Total8)^) - Total10;
    end;
    RunTaskEnv2;
  until Arg<=Total9;
end;
begin
  SetSoundTmr2;
end.
