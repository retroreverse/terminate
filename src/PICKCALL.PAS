{ Phone-entry picker. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit PickCall;
interface
uses Imports;
function RunPickCall4(Arg9: TStr8; var Arg11; var Arg7; var Arg2; var Arg5; Arg4: byte): boolean;
implementation

{ Dispatch on LastKey and call PhoneUISetSize, TermKeysUpdateTermKeys19. }
function RunPickCall4(Arg9: TStr8; var Arg11; var Arg7; var Arg2; var Arg5; Arg4: byte): boolean;
var
  Temp: shortint;  { temp }

  { Call WriteColourAt. }
  procedure DrawPickCall(Arg12: word; Arg13: word);

  begin
    if Arg13>0 then begin
      { Display the text with its screen attribute. }
      WriteColourAt(1, Arg12+4, char(PFields(FidoArea32View[Arg13])^.f), NumberField(Arg13, 3)+'  '+PadRight(PFields2(
  FidoArea32View[Arg13])^.f, 30)+
    ' '+PadRight(PFields3(FidoArea32View[Arg13])^.f, 25));
    end;
  end;


  { Call ColourRect and UpdateOpCrt5. }
  procedure PickCallUpdatePickCall6;

  begin
    ColourRect(1, UserArea20+4, 61, UserArea20+4, ProtArea15);
    UpdateOpCrt5(1, UserArea20+4);
  end;


  { Call DrawPickCall. }
  procedure RunPickCall;

  begin
    DrawPickCall(UserArea20, UserArea19);
  end;


  { Call RunPickCall and PickCallUpdatePickCall6. }
  procedure RunPickCall2;

  begin
    if UserArea20>1 then begin
      RunPickCall;
      dec(UserArea20);
      dec(UserArea19);
      PickCallUpdatePickCall6;
    end else if UserArea19>1 then begin
      RunPickCall;
      DispatchWindows(2, 1, 5, 61, ord(ScreenRows)-3, 1, ord(ProtArea14));
      dec(UserArea19);
      DrawPickCall(UserArea20, UserArea19);
      PickCallUpdatePickCall6;
    end;
  end;


  { Call RunPickCall and PickCallUpdatePickCall6. }
  procedure RunPickCall3;

  begin
    if UserArea19<PbFiArea3 then begin
      if UserArea20<Temp then begin
        RunPickCall;
        inc(UserArea20);
        inc(UserArea19);
        PickCallUpdatePickCall6;
      end else begin
        RunPickCall;
        DispatchWindows(1, 1, 5, 61, ord(ScreenRows)-3, 1, ord(ProtArea14));
        inc(UserArea19);
        DrawPickCall(UserArea20, UserArea19);
        PickCallUpdatePickCall6;
      end;
    end;
  end;


  { Update UserArea19, UserArea20, Idx and call WindowsUpdateWindows43. }
  procedure ProcessPickCall;
  var
    Idx: integer;

  begin
    if UserArea19>PbFiArea3 then begin
      UserArea19 := PbFiArea3;
    end;
    if UserArea19<1 then begin
      UserArea19 := 1;
    end;
    if UserArea20>UserArea19 then begin
      UserArea20 := UserArea19View;
    end else if UserArea20>Temp then begin
      UserArea20 := Temp;
    end;
    if UserArea20<1 then begin
      UserArea20 := 1;
    end;
    if PbFiArea3=0 then begin
      WindowsUpdateWindows43(char(1), char(5), char(61), char(Temp+4), ProtArea14, 32);
    end else begin
      for Idx := 1 to Temp do begin
        if UserArea19-UserArea20+Idx<=PbFiArea3 then begin
          DrawPickCall(Idx, UserArea19-UserArea20+Idx);
        end else begin
          WindowsUpdateWindows43(char(1), char(Idx+4), char(61), char(Idx+4), ProtArea14, 32);
        end;
      end;
    end;
    PickCallUpdatePickCall6;
  end;


  { Dispatch on LastKey and call ProcessPickCall, PhoneUISetSize. }
  procedure PickCallAllocBufferPhone;

  begin
    if UserArea19<PbFiArea3 then begin
      if Temp<PbFiArea3 then begin
        UserArea20 := Temp;
      end else begin
        UserArea20 := PbFiArea3View;
      end;
      UserArea19 := PbFiArea3;
      ProcessPickCall;
    end;
  end;


begin
  word(Arg5) := 65535;
  RunPickCall4 := false;
  if FidoArea16=0 then begin
    PhoneUISetSize;
  end;
  if FidoArea16=0 then begin
    TermKeysUpdateTermKeys19('Could not open phonebook', 1);
  end else begin
    PFields4(FidoArea32)^.f := TStr30(Arg11);
    PFields5(FidoArea32)^.f := TStr24(Arg7);
    PFields6(FidoArea32)^.f := byte(Arg2);
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-23, 1, char(CentreCol+40), ScreenRows, UserArea26, UserArea28, 3, 1, UserArea27,
  ' Pick phone entry ');
    RunWindows4;
    WriteColourAt(0, 2, UserArea26, UserArea11+RepeatChar(ord(UserArea10), 61)+SmarArea3);
    WriteAt(0, 4, UserArea11+RepeatChar(ord(UserArea10), 61)+SmarArea3);
    WriteAt(2, 0, HostArea4+' '+PhonArea3+'.FON'+' '+HostArea3);
    ColourRect(3, 0, PhonArea3Value+8, 0, ord(UserArea27));
    WriteColourAt(2, 1, UserArea28, 'Enter to select  Edit  Add  Manual number');
    ColourRect(2, 1, 6, 1, ord(ModeArea37));
    PutCellAttr(19, 1, ModeArea37);
    PutCellAttr(25, 1, ModeArea37);
    PutCellAttr(30, 1, ModeArea37);
    WriteAt(3, 3, '#  Name                           Number');
    Temp := ord(ScreenRows)-7;                                        { Allow for the current screen height. }
    ProcessPickCall;
    repeat
      SetHelpTopic('FAXMANAG.HLP', '^hPick phone entry^n');
      if WinPArea8<>0 then begin
        MouseDrvUpdateMouseDrv16;
      end;
      while not GetMouseDrv3 and not GetScreSave do begin
        if (EngArea51>0) and (EngArea51<ElapsedSecs(6)) then begin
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
      MouseDrvUpdateMouseDrv17;
      case LastKey of
        61184: begin
          if FileArea28>#5 then begin
            dec(FileArea28, 5);
            if (ord(FileArea28)<=PbFiArea3) and (ord(FileArea28)<=Temp) then begin
              if ord(FileArea28)<UserArea20 then begin
                dec(UserArea19, UserArea20-ord(FileArea28));
                dec(UserArea20, UserArea20-ord(FileArea28));
              end else if ord(FileArea28)>UserArea20 then begin
                inc(UserArea19, ord(FileArea28)-UserArea20);
                inc(UserArea20, ord(FileArea28)-UserArea20);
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
          if UserArea19>1 then begin
            if Temp<UserArea19 then begin
              dec(UserArea19, Temp);
            end else begin
              UserArea19 := 1;
            end;
            UserArea20 := 1;
            ProcessPickCall;
          end;
        end;
        337: begin
          if UserArea19<PbFiArea3 then begin
            inc(UserArea19, Temp);
            if UserArea19>PbFiArea3 then begin
              UserArea19 := PbFiArea3;
            end;
            if Temp<PbFiArea3 then begin
              UserArea20 := Temp;
            end else begin
              UserArea20 := PbFiArea3View;
            end;
            ProcessPickCall;
          end;
        end;
        327: begin
          if UserArea19>1 then begin
            UserArea19 := 1;
            UserArea20 := 1;
            ProcessPickCall;
          end;
        end;
        335: begin
          PickCallAllocBufferPhone;
        end;
        69, 101: begin
          if PbFiArea3>0 then begin
            UserProfUpdateUserProf3(UserArea19, Arg4);
            ProcessPickCall;
          end;
        end;
        65, 97: begin
          if TermKeysGetTermKeys22(2) and (PbFiArea3<500) then begin
            inc(PbFiArea3);
            getmem(FidoArea32View[PbFiArea3], 249);                   { Allocate the work area. }
            PbFilesClearPbFiles(PFields4(FidoArea32View[PbFiArea3])^.f);
            PWord(FidoArea32View[PbFiArea3])^ := 0;
            if PbFiArea3>1 then begin
              PFields(FidoArea32View[PbFiArea3])^.f := PFields(FidoArea32View[PbFiArea3-1])^.f;
            end;
            CallArea15 := PbFiArea3;
            PickCallAllocBufferPhone;
            UserProfUpdateUserProf3(UserArea19, Arg4);
            UserArea19 := 1;
            PickCallAllocBufferPhone;
          end;
        end;
        77, 109: begin
          RunPickCall4 := true;
          PFields7(FidoArea32)^.f := chr(1);
          TStr30(Arg11) := PFields4(FidoArea32)^.f;
          TStr24(Arg7) := PFields5(FidoArea32)^.f;
          byte(Arg2) := PFields6(FidoArea32)^.f;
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
      TStr30(Arg11) := PFields2(FidoArea32View[UserArea19])^.f;
      TStr24(Arg7) := PFields3(FidoArea32View[UserArea19])^.f;
      byte(Arg2) := PFields6(FidoArea32View[UserArea19])^.f;
      word(Arg5) := UserArea19;
    end;
    CloseWindow;
  end;
end;

end.
