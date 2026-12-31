{ Screen saver/time slice helper. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ScreSave;
interface
uses Imports;
function GetScreSave: boolean;
procedure UpdateScreSave(Arg2: word);
function ScreSaveGetScreSave: word;
implementation

{ Return UpdateOpCrt or (ScreArea2>0). }
function GetScreSave: boolean;

begin
  GetScreSave := UpdateOpCrt or (ScreArea2>0);
end;


{ Update ScreArea2View. }
procedure UpdateScreSave(Arg2: word);

begin
  if ScreArea2<16 then begin
    inc(ScreArea2);
    ScreArea2View[ScreArea2] := Arg2;
  end;
end;


{ Update Temp2.f, ScreArea and call Intr. }
function ScreSaveGetScreSave: word;
var
  Num: word;
  Temp: TStr19;  { temp }
  Temp2: TFields absolute Temp;
  Value: byte absolute Temp;

begin
  if ScreArea2>0 then begin
    ScreSaveGetScreSave := ScreArea2View[ScreArea2];
    dec(ScreArea2);
  end else begin
    if DgroArea253<>0 then begin
      Temp2.f := 0;
      Intr(22, Value);                                                { Call the Keyboard BIOS. }
      if Value=0 then begin
        Num := Temp2.f*256;
      end else begin
        Num := Value;
      end;
    end else begin
      repeat
        StarArea35;
        if ioresult=0 then begin
        end;
        while not GetScreSave and not GetMouseDrv do begin
          ScrArea15;
          TaskEnvUpdateTaskEnv5;
        end;
        if GetMouseDrv then begin
          Num := GetMouseDrv2;
        end else begin
          if ExtendedKeyboard then begin
            Temp2.f := 16;
            Intr(22, Value);                                          { Call the Keyboard BIOS. }
            ScreArea := Temp2.f*256+Value;
            if Value=0 then begin
              Num := Temp2.f+256;
            end else if Value=224 then begin
              if Temp2.f=0 then begin
                Num := Value;
              end else begin
                Num := Temp2.f+256;
              end;
              if SessArea<>0 then begin
                ScreArea := ScreArea and 65280;
              end;
            end else begin
              Num := Value;
            end;
          end else begin
            ScreArea := UpdateOpCrt2;
            if ScreAreaValue=0 then begin
              Num := DgroArea250+256;
            end else begin
              Num := ScreAreaValue;
            end;
          end;
          if (Num=293) and (FileArea10<>0) then begin
            RunWinPick3;
            Num := 56832;
          end else if (Num=27) and GetWinPick4 then begin
            StarArea36;
            Num := 0;
          end;
        end;
      until Num<>56832;
    end;
    if DgroArea252<>0 then begin
      UpdateOpCrt12(500);
      UpdateOpCrt11(8);
      UpdateOpCrt13;
    end;
    ScreSaveGetScreSave := Num;
  end;
end;

end.
