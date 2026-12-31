{ Sound/timer primitives. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit SoundTmr;
interface
uses Imports;
procedure RunSoundTmr(Arg: string);
procedure SoundTmrUpdateSoundTmr20(Arg2: word; Arg3: word; Arg4: word; Arg: word);
procedure SoundTmrUpdateSoundTmr21(Arg4: word; Arg: word);
procedure SoundTmrUpdateSoundTmr22(Arg5: word; Arg6: word; Arg7: word; Arg2: word; Arg3: word; Arg4: word; Arg: word);
procedure SoundTmrUpdateSoundTmr23(Arg6: word; Arg7: word; Arg2: word; Arg3: word; Arg4: word; Arg: word);
procedure SoundTmrUpdateSoundTmr24(Arg6: word; Arg7: word; Arg2: word; Arg3: word; Arg4: word; Arg: word);
procedure SoundTmrUpdateSoundTmr25(Arg7: word; Arg2: word; Arg3: word; Arg4: word; Arg: word);
procedure SoundTmrUpdateSoundTmr26(Arg: word);
procedure SoundTmrUpdateSoundTmr27(Arg: word);
procedure SetSoundTmr;
function SoundTmrGetSoundTmr2(Arg: word): byte;
procedure PollSoundTmr(Arg: word);
procedure SoundTmrUpdateSoundTmr28;
implementation
procedure SetSoundTmr2; near; forward;

{ Leave state unchanged; this entry has an empty body. }
procedure RunSoundTmr(Arg: string);

begin
end;


{ Leave state unchanged; this entry has an empty body. }
procedure SoundTmrUpdateSoundTmr20(Arg2: word; Arg3: word; Arg4: word; Arg: word);

begin
end;


{ Leave state unchanged; this entry has an empty body. }
procedure SoundTmrUpdateSoundTmr21(Arg4: word; Arg: word);

begin
end;


{ Leave state unchanged; this entry has an empty body. }
procedure SoundTmrUpdateSoundTmr22(Arg5: word; Arg6: word; Arg7: word; Arg2: word; Arg3: word; Arg4: word; Arg: word);

begin
end;


{ Leave state unchanged; this entry has an empty body. }
procedure SoundTmrUpdateSoundTmr23(Arg6: word; Arg7: word; Arg2: word; Arg3: word; Arg4: word; Arg: word);

begin
end;


{ Leave state unchanged; this entry has an empty body. }
procedure SoundTmrUpdateSoundTmr24(Arg6: word; Arg7: word; Arg2: word; Arg3: word; Arg4: word; Arg: word);

begin
end;


{ Leave state unchanged; this entry has an empty body. }
procedure SoundTmrUpdateSoundTmr25(Arg7: word; Arg2: word; Arg3: word; Arg4: word; Arg: word);

begin
end;


{ Leave state unchanged; this entry has an empty body. }
procedure SoundTmrUpdateSoundTmr26(Arg: word);

begin
end;


{ Leave state unchanged; this entry has an empty body. }
procedure SoundTmrUpdateSoundTmr27(Arg: word);

begin
end;


{ Update memw. }
procedure SetSoundTmr;

begin
  memw[64: $1A] := memw[64: $1C];
end;


{ Set the result to 1. }
function SoundTmrGetSoundTmr2(Arg: word): byte;

begin
  SoundTmrGetSoundTmr2 := 1;
end;


{ Update EmulArea68, EmulArea69, EmulArea70. }
procedure SetSoundTmr2;

begin
  EmulArea68 := longint(@RunSoundTmr);
  EmulArea69 := longint(@SoundTmrUpdateSoundTmr20);
  EmulArea70 := longint(@SoundTmrUpdateSoundTmr21);
  EmulArea71 := longint(@SoundTmrUpdateSoundTmr22);
  EmulArea72 := longint(@SoundTmrUpdateSoundTmr23);
  EmulArea73 := longint(@SoundTmrUpdateSoundTmr24);
  EmulArea74 := longint(@SoundTmrUpdateSoundTmr25);
  EmulArea75 := longint(@SoundTmrUpdateSoundTmr26);
  EmulArea76 := longint(@SoundTmrUpdateSoundTmr27);
  EmulArea77 := longint(@SetSoundTmr);
  EmulArea78 := longint(@SoundTmrGetSoundTmr2);
  asm
    mov ah,3
    int $10
    mov word ptr SounArea15,cx
  end;
end;


{ Update Addr, Total2, Total and call TaskEnvUpdateTaskEnv5. }
procedure PollSoundTmr(Arg: word);
var
  Addr: pointer;  { argument to PLongint }
  Total: longint;  { PLongint result }
  Total2: longint;  { PLongint result }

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


{ Call SetSoundTmr2. }
procedure SoundTmrUpdateSoundTmr28;

begin
  SetSoundTmr2;
end;

end.
