{ Phone-entry picker. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit PickCall;
interface
uses Imports;
function RunPickCall4(Arg9: TStr8; var Arg11; var Arg7; var Arg2; var Arg5; Arg4: byte): boolean;
implementation

function RunPickCall4(Arg9: TStr8; var Arg11; var Arg7; var Arg2; var Arg5; Arg4: byte): boolean;
var
  Temp: shortint;

  procedure DrawPickCall(Arg12: word; Arg13: word);

  begin
    if Arg13>0 then begin
      { Display the text with its screen attribute. }
      WriteColourAt(1, Arg12+4, char(PFields(DialArea27View[Arg13])^.f), NumberField(Arg13, 3)+'  '+PadRight(PFields2(
  DialArea27View[Arg13])^.f, 30)+
    ' '+PadRight(PFields3(DialArea27View[Arg13])^.f, 25));
    end;
  end;


  procedure PickCallUpdatePickCall6;

  begin
    ColourRect(1, UserArea25+4, 61, UserArea25+4, ProtArea17);
    UpdateOpCrt5(1, UserArea25+4);
  end;


  procedure RunPickCall;

  begin
    DrawPickCall(UserArea25, UserArea24);
  end;


  procedure RunPickCall2;

  begin
    if UserArea25>1 then begin
      RunPickCall;
      dec(UserArea25);
      dec(UserArea24);
      PickCallUpdatePickCall6;
    end else if UserArea24>1 then begin
      RunPickCall;
      DispatchWindows(2, 1, 5, 61, ord(ScreenRows)-3, 1, ord(ProtArea16));
      dec(UserArea24);
      DrawPickCall(UserArea25, UserArea24);
      PickCallUpdatePickCall6;
    end;
  end;


  procedure RunPickCall3;

  begin
    if UserArea24<PbFiArea3 then begin
      if UserArea25<Temp then begin
        RunPickCall;
        inc(UserArea25);
        inc(UserArea24);
        PickCallUpdatePickCall6;
      end else begin
        RunPickCall;
        DispatchWindows(1, 1, 5, 61, ord(ScreenRows)-3, 1, ord(ProtArea16));
        inc(UserArea24);
        DrawPickCall(UserArea25, UserArea24);
        PickCallUpdatePickCall6;
      end;
    end;
  end;


  procedure ProcessPickCall;
  var
    Idx: integer;

  begin
    if UserArea24>PbFiArea3 then begin
      UserArea24 := PbFiArea3;
    end;
    if UserArea24<1 then begin
      UserArea24 := 1;
    end;
    if UserArea25>UserArea24 then begin
      UserArea25 := UserArea24View;
    end else if UserArea25>Temp then begin
      UserArea25 := Temp;
    end;
    if UserArea25<1 then begin
      UserArea25 := 1;
    end;
    if PbFiArea3=0 then begin
      WindowsUpdateWindows43(char(1), char(5), char(61), char(Temp+4), ProtArea16, 32);
    end else begin
      for Idx := 1 to Temp do begin
        if UserArea24-UserArea25+Idx<=PbFiArea3 then begin
          DrawPickCall(Idx, UserArea24-UserArea25+Idx);
        end else begin
          WindowsUpdateWindows43(char(1), char(Idx+4), char(61), char(Idx+4), ProtArea16, 32);
        end;
      end;
    end;
    PickCallUpdatePickCall6;
  end;


  procedure PickCallAllocBufferPhone;

  begin
    if UserArea24<PbFiArea3 then begin
      if Temp<PbFiArea3 then begin
        UserArea25 := Temp;
      end else begin
        UserArea25 := PbFiArea3View;
      end;
      UserArea24 := PbFiArea3;
      ProcessPickCall;
    end;
  end;


begin
  word(Arg5) := 65535;
  RunPickCall4 := false;
  if FidoArea8=0 then begin
    PhoneUISetSize;
  end;
  if FidoArea8=0 then begin
    TermKeysUpdateTermKeys19('Could not open phonebook', 1);
  end else begin
    PFields4(DialArea27)^.f := TStr30(Arg11);
    PFields5(DialArea27)^.f := TStr24(Arg7);
    PFields6(DialArea27)^.f := byte(Arg2);
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-23, 1, char(CentreCol+40), ScreenRows, UserArea31, UserArea32, 3, 1, HostArea11,
  ' Pick phone entry ');
    RunWindows4;
    WriteColourAt(0, 2, UserArea31, UserArea13+RepeatChar(ord(ProtArea), 61)+UserArea14);
    WriteAt(0, 4, UserArea13+RepeatChar(ord(ProtArea), 61)+UserArea14);
    WriteAt(2, 0, ModeArea3+' '+PhonArea2+'.FON'+' '+ModeArea2);
    ColourRect(3, 0, PhonArea2Value+8, 0, ord(HostArea11));
    WriteColourAt(2, 1, UserArea32, 'Enter to select  Edit  Add  Manual number');
    ColourRect(2, 1, 6, 1, ord(ModeArea39));
    PutCellAttr(19, 1, ModeArea39);
    PutCellAttr(25, 1, ModeArea39);
    PutCellAttr(30, 1, ModeArea39);
    WriteAt(3, 3, '#  Name                           Number');
    Temp := ord(ScreenRows)-7;                                        { Allow for the current screen height. }
    ProcessPickCall;
    repeat
      SetHelpTopic('FAXMANAG.HLP', '^hPick phone entry^n');
      if DialArea2<>0 then begin
        UpdateMouseDrv;
      end;
      while not GetMouseDrv3 and not GetScreSave do begin
        if (EngArea49>0) and (EngArea49<ElapsedSecs(6)) then begin
          TermScrUpdateTermScr15(1, 1, 1);
        end;
        TaskEnvUpdateTaskEnv5;
      end;
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;                               { Check the keyboard input. }
      end else begin
        LastKey := GetMouseDrv2;
      end;
      if LastKey=60928 then begin
        LastKey := 27;
      end;
      UpdateMouseDrv2;
      case LastKey of
        61184: begin
          if UserArea22>#5 then begin
            dec(UserArea22, 5);
            if (ord(UserArea22)<=PbFiArea3) and (ord(UserArea22)<=Temp) then begin
              if ord(UserArea22)<UserArea25 then begin
                dec(UserArea24, UserArea25-ord(UserArea22));
                dec(UserArea25, UserArea25-ord(UserArea22));
              end else if ord(UserArea22)>UserArea25 then begin
                inc(UserArea24, ord(UserArea22)-UserArea25);
                inc(UserArea25, ord(UserArea22)-UserArea25);
              end;
              LastKey := 13;                                          { Check the keyboard input. }
            end;
          end;
        end;
        315: begin
          SetupIntlUpdateSetupIntl15;
        end;
        328: begin
          RunPickCall2;
        end;
        336: begin
          RunPickCall3;
        end;
        329: begin
          if UserArea24>1 then begin
            if Temp<UserArea24 then begin
              dec(UserArea24, Temp);
            end else begin
              UserArea24 := 1;
            end;
            UserArea25 := 1;
            ProcessPickCall;
          end;
        end;
        337: begin
          if UserArea24<PbFiArea3 then begin
            inc(UserArea24, Temp);
            if UserArea24>PbFiArea3 then begin
              UserArea24 := PbFiArea3;
            end;
            if Temp<PbFiArea3 then begin
              UserArea25 := Temp;
            end else begin
              UserArea25 := PbFiArea3View;
            end;
            ProcessPickCall;
          end;
        end;
        327: begin
          if UserArea24>1 then begin
            UserArea24 := 1;
            UserArea25 := 1;
            ProcessPickCall;
          end;
        end;
        335: begin
          PickCallAllocBufferPhone;
        end;
        69, 101: begin
          if PbFiArea3>0 then begin
            UserProfUpdateUserProf3(UserArea24, Arg4);
            ProcessPickCall;
          end;
        end;
        65, 97: begin
          if TermKeysGetTermKeys22(2) and (PbFiArea3<500) then begin
            inc(PbFiArea3);
            getmem(DialArea27View[PbFiArea3], 249);                   { Allocate the work area. }
            PbFilesClearPbFiles(PFields4(DialArea27View[PbFiArea3])^.f);
            PWord(DialArea27View[PbFiArea3])^ := 0;
            if PbFiArea3>1 then begin
              PFields(DialArea27View[PbFiArea3])^.f := PFields(DialArea27View[PbFiArea3-1])^.f;
            end;
            CallArea15 := PbFiArea3;
            PickCallAllocBufferPhone;
            UserProfUpdateUserProf3(UserArea24, Arg4);
            UserArea24 := 1;
            PickCallAllocBufferPhone;
          end;
        end;
        77, 109: begin
          RunPickCall4 := true;
          PFields7(DialArea27)^.f := 1;
          TStr30(Arg11) := PFields4(DialArea27)^.f;
          TStr24(Arg7) := PFields5(DialArea27)^.f;
          byte(Arg2) := PFields6(DialArea27)^.f;
          word(Arg5) := 0;
          LastKey := 65535;                                           { Check the keyboard input. }
        end;
      end;
    until (LastKey=27) or ((LastKey=13) or (LastKey=65535));
    if LastKey=65535 then begin
      RunPickCall4 := true;
      LastKey := 13;
    end else if LastKey=13 then begin
      RunPickCall4 := true;
      TStr30(Arg11) := PFields2(DialArea27View[UserArea24])^.f;
      TStr24(Arg7) := PFields3(DialArea27View[UserArea24])^.f;
      byte(Arg2) := PFields6(DialArea27View[UserArea24])^.f;
      word(Arg5) := UserArea24;
    end;
    CloseWindow;
  end;
end;

end.
