{ Sound/timer primitives. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit SoundTmr;
interface
uses Imports;
procedure RunSoundTmr(Arg: string);
procedure UpdateSoundTmr(Arg2: word; Arg3: word; Arg4: word; Arg: word);
procedure UpdateSoundTmr2(Arg4: word; Arg: word);
procedure UpdateSoundTmr3(Arg5: word; Arg6: word; Arg7: word; Arg2: word; Arg3: word; Arg4: word; Arg: word);
procedure UpdateSoundTmr4(Arg6: word; Arg7: word; Arg2: word; Arg3: word; Arg4: word; Arg: word);
procedure UpdateSoundTmr5(Arg6: word; Arg7: word; Arg2: word; Arg3: word; Arg4: word; Arg: word);
procedure UpdateSoundTmr6(Arg7: word; Arg2: word; Arg3: word; Arg4: word; Arg: word);
procedure UpdateSoundTmr7(Arg: word);
procedure UpdateSoundTmr8(Arg: word);
procedure SetSoundTmr;
function GetSoundTmr(Arg: word): byte;
procedure PollSoundTmr(Arg: word);
procedure SoundTmrUpdateSoundTmr28;
implementation
procedure SetSoundTmr2; near; forward;

procedure RunSoundTmr(Arg: string);

begin
end;


procedure UpdateSoundTmr(Arg2: word; Arg3: word; Arg4: word; Arg: word);

begin
end;


procedure UpdateSoundTmr2(Arg4: word; Arg: word);

begin
end;


procedure UpdateSoundTmr3(Arg5: word; Arg6: word; Arg7: word; Arg2: word; Arg3: word; Arg4: word; Arg: word);

begin
end;


procedure UpdateSoundTmr4(Arg6: word; Arg7: word; Arg2: word; Arg3: word; Arg4: word; Arg: word);

begin
end;


procedure UpdateSoundTmr5(Arg6: word; Arg7: word; Arg2: word; Arg3: word; Arg4: word; Arg: word);

begin
end;


procedure UpdateSoundTmr6(Arg7: word; Arg2: word; Arg3: word; Arg4: word; Arg: word);

begin
end;


procedure UpdateSoundTmr7(Arg: word);

begin
end;


procedure UpdateSoundTmr8(Arg: word);

begin
end;


procedure SetSoundTmr;

begin
  memw[64: $1A] := memw[64: $1C];
end;


function GetSoundTmr(Arg: word): byte;

begin
  GetSoundTmr := 1;
end;


procedure SetSoundTmr2;

begin
  EmulArea66 := longint(@RunSoundTmr);
  EmulArea67 := longint(@UpdateSoundTmr);
  EmulArea68 := longint(@UpdateSoundTmr2);
  EmulArea69 := longint(@UpdateSoundTmr3);
  EmulArea70 := longint(@UpdateSoundTmr4);
  EmulArea71 := longint(@UpdateSoundTmr5);
  EmulArea72 := longint(@UpdateSoundTmr6);
  EmulArea73 := longint(@UpdateSoundTmr7);
  EmulArea74 := longint(@UpdateSoundTmr8);
  EmulArea75 := longint(@SetSoundTmr);
  EmulArea76 := longint(@GetSoundTmr);
  asm
    mov ah,3
    int $10
    mov word ptr SounArea14,cx
  end;
end;


procedure PollSoundTmr(Arg: word);
var
  Addr: pointer;
  Total: longint;
  Total2: longint;

begin
  Addr := pointer(4194412);
  Total2 := PLongint(Addr)^;
  Total := 0;
  repeat
    if PLongint(Addr)^<Total2 then begin
      Total := 1573040-(Total2-PLongint(Addr)^);
    end else begin
      Total := PLongint(Addr)^-Total2;
    end;
    TaskEnvUpdateTaskEnv5;
  until Arg<=Total;
end;


procedure SoundTmrUpdateSoundTmr28;

begin
  SetSoundTmr2;
end;

end.
