{ Phone-entry picker. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit PickCall;
interface
uses TTypes;
function RunPickCall4(Arg: TStr8; var Arg2; var Arg3; var Arg4; var Arg5; Arg6: byte): byte;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermHelp, TermUI, PhoneIO, PhoneImp, TermUtil, PhoneBk, WinPick, KeyInput, TaskEnv,
  Windows, MouseDrv, MenuFmt, StrUtil, OpCrt;
type
TBlock0=TStr24; PField=^TBlock0;
var
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  PhonPosnValue: byte absolute PhonPosn;
  PhonPosn2Value: byte absolute PhonPosn2;
  PhonFlag20View: shortint absolute PhonFlag20;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  DialTotalBuffer2: array[0..1] of pointer absolute DialTotal;
  PhonArea4Value: byte absolute PhonArea4;
{ Run pick call. }
function RunPickCall4(Arg: TStr8; var Arg2; var Arg3; var Arg4; var Arg5; Arg6: byte): byte;
var
  Val: byte;
  Val2: byte absolute Val;
  Temp: shortint absolute Val;
  { Display the text with its screen attribute. }
  procedure DrawPickCall(Num6: word; Num7: word);
  begin
    if Num7>0 then begin
      WriteColourAt(1, Num6 + 4, POctetAt222(DialTotalBuffer[Num7])^.v, NumberField(Num7, 3)+'  '+PadRight(PText255At2(
  DialTotalBuffer[Num7])^.v, 30)+
' '+PadRight(PText255At33(DialTotalBuffer[Num7])^.v, 25));
    end;
  end;
  { Paint pick call. }
  procedure PaintPickCall;
  begin
    ColourRect(1, PhonFlag20View + 4, 61, PhonFlag20View + 4, InfoFlag21);
  end;
  { Run pick call. }
  procedure RunPickCall;
  begin
    DrawPickCall(PhonFlag20View, PhonPosn2);
  end;
  { Allow for the current screen height. }
  procedure RunPickCall2;
  begin
    if PhonFlag20View>1 then begin
      RunPickCall;
      dec(PhonFlag20);
      dec(PhonPosn2);
      PaintPickCall;
    end else begin
      if PhonPosn2>1 then begin
        RunPickCall;
        DispatchWindows(2, 1, 5, 61, ScreenRows - 3, 1, InfoFlag20);
        dec(PhonPosn2);
        DrawPickCall(PhonFlag20View, PhonPosn2);
        PaintPickCall;
      end;
    end;
  end;
  { Allow for the current screen height. }
  procedure RunPickCall3;
  begin
    if PhonPosn2<PhonPosn then begin
      if PhonFlag20View<Temp then begin
        RunPickCall;
        inc(PhonFlag20);
        inc(PhonPosn2);
        PaintPickCall;
      end else begin
        RunPickCall;
        DispatchWindows(1, 1, 5, 61, ScreenRows - 3, 1, InfoFlag20);
        inc(PhonPosn2);
        DrawPickCall(PhonFlag20View, PhonPosn2);
        PaintPickCall;
      end;
    end;
  end;
  { Process pick call. }
  procedure ProcessPickCall;
  var
    Buf190: array[1..2] of byte;
    Idx: integer absolute Buf190;
  begin
    if PhonPosn2>PhonPosn then begin
      PhonPosn2 := PhonPosn;
    end;
    if PhonPosn2<1 then begin
      PhonPosn2 := 1;
    end;
    if PhonFlag20View>PhonPosn2 then begin
      PhonFlag20 := PhonPosn2Value;
    end else begin
      if PhonFlag20View>Temp then begin
        PhonFlag20 := Val2;
      end;
    end;
    if PhonFlag20View<1 then begin
      PhonFlag20 := 1;
    end;
    if PhonPosn=0 then begin
      ProcessWindows2(1, 4, 61, Temp + 4, InfoFlag20, 32);
    end else begin
      for Idx := 1 to Temp do begin
        if ((PhonPosn2 - PhonFlag20View) + Idx)<=PhonPosn then begin
          DrawPickCall(Idx, (PhonPosn2 - PhonFlag20View) + Idx);
        end else begin
          ProcessWindows2(1, Idx + 4, 61, Idx + 4, InfoFlag20, 32);
        end;
      end;
    end;
    PaintPickCall;
  end;
  { Pick phone entry settings and help. }
  procedure PickCallAllocBufferPhone;
  begin
    if PhonPosn2<PhonPosn then begin
      if Temp<PhonPosn then begin
        PhonFlag20 := Val2;
      end else begin
        PhonFlag20 := PhonPosnValue;
      end;
      PhonPosn2 := PhonPosn;
      ProcessPickCall;
    end;
  end;
begin
  word(Arg5) := 65535;
  RunPickCall4 := 0;
  if FidoFlag26=0 then begin
    PhoneIOReadBlockPhonebook;
  end;
  if FidoFlag26=0 then begin
    ShowErrorMessage('Could not open phonebook', 1);
  end else begin
    PText30At2(DialTotal)^.v := string(Arg2);
    PText24At33(DialTotal)^.v := string(Arg3);
    POctetAt58(DialTotal)^.v := byte(Arg4);
    OpenWindow(CentreCol - 23, 1, CentreCol + 40, ScreenRows, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32,
  ' Pick phone entry ');
    WriteColourAt(0, 2, SetuFlag31, 'Ã'+RepeatChar(196, 61)+'´');
    WriteAt(0, 4, 'Ã'+RepeatChar(196, 61)+'´');
    WriteAt(2, 0, chr(HelpFlag3)+' '+PhonArea4+'.FON'+' '+chr(HelpFlag2));
    ColourRect(3, 0, PhonArea4Value + 8, 0, SetuFlag32);
    WriteColourAt(2, 1, SetuFlag33, 'Enter to select  Edit  Add  Manual number');
    ColourRect(2, 1, 6, 1, FileFlag16);
    PutCellAttr(19, 1, FileFlag16);
    PutCellAttr(25, 1, FileFlag16);
    PutCellAttr(30, 1, FileFlag16);
    WriteAt(3, 3, '#  Name                           Number');
    Val2 := ScreenRows - 7;
    ProcessPickCall;
    repeat
      SetHelpTopic('FAXMANAG.HLP', '^hPick phone entry^n');             { Select help for this screen. }
      if WinPFlag6<>0 then begin
        RunMouseDrv15;
      end;
      while GetMouseDrv3=0 do begin
        if (EngNum5>0) and (EngNum5<ElapsedSecs(6)) then begin
          RunTermUI7(1);
        end;
        RunTaskEnv2;
      end;
      if KeyReady<>0 then begin
        LastKey := ReadKeyCode;
      end else begin
        LastKey := GetMouseDrv2;
      end;
      if LastKey=60928 then begin
        LastKey := 27;
      end;
      RunMouseDrv16;
      case LastKey of
        61184: begin
          if PhonFlag16>5 then begin
            dec(PhonFlag16, 5);
            if (PhonFlag16<=PhonPosn) and (PhonFlag16<=Temp) then begin
              if PhonFlag16<PhonFlag20View then begin
                dec(PhonPosn2, PhonFlag20View - PhonFlag16);
                dec(PhonFlag20, byte(PhonFlag20View - PhonFlag16));
              end else begin
                if PhonFlag16>PhonFlag20View then begin
                  inc(PhonPosn2, PhonFlag16 - PhonFlag20View);
                  inc(PhonFlag20, byte(PhonFlag16 - PhonFlag20View));
                end;
              end;
              LastKey := 13;
            end;
          end;
        end;
        315: begin
          ShowContextHelp;
        end;
        328: begin
          RunPickCall2;
        end;
        336: begin
          RunPickCall3;
        end;
        329: begin
          if PhonPosn2>1 then begin
            if Temp<PhonPosn2 then begin
              dec(PhonPosn2, Temp);
            end else begin
              PhonPosn2 := 1;
            end;
            PhonFlag20 := 1;
            ProcessPickCall;
          end;
        end;
        337: begin
          if PhonPosn2<PhonPosn then begin
            inc(PhonPosn2, Temp);
            if PhonPosn2>PhonPosn then begin
              PhonPosn2 := PhonPosn;
            end;
            if Temp<PhonPosn then begin
              PhonFlag20 := Val2;
            end else begin
              PhonFlag20 := PhonPosnValue;
            end;
            ProcessPickCall;
          end;
        end;
        327: begin
          if PhonPosn2>1 then begin
            PhonPosn2 := 1;
            PhonFlag20 := 1;
            ProcessPickCall;
          end;
        end;
        335: begin
          PickCallAllocBufferPhone;
        end;
        69, 101: begin
          if PhonPosn>0 then begin
            RunPhoneBk(PhonPosn2, Arg6);
            ProcessPickCall;
          end;
        end;
        65, 97: begin
          if (ReportTermUtilPassword(2)<>0) and (PhonPosn<500) then begin
            inc(PhonPosn);
            getmem(DialTotalBuffer2[PhonPosn], 249);                    { Allocate the work area. }
            PhoneImpClearBuffer(POctetAt2(DialTotalBuffer[PhonPosn])^.v);
            PWordAt02(DialTotalBuffer[PhonPosn])^ := 0;
            if PhonPosn>1 then begin
              POctetAt222(DialTotalBuffer[PhonPosn])^.v := POctetAt222(DialTotalBuffer[PhonPosn - 1])^.v;
            end;
            PhonPosn4 := PhonPosn;
            PickCallAllocBufferPhone;
            RunPhoneBk(PhonPosn2, Arg6);
            PhonPosn2 := 1;
            PickCallAllocBufferPhone;
          end;
        end;
        77, 109: begin
          RunPickCall4 := 1;
          POctetAt77(DialTotal)^.v := 1;
          TStr30(Arg2) := PText255At2(DialTotal)^.v;
          TStr24(Arg3) := PText255At33(DialTotal)^.v;
          byte(Arg4) := POctetAt58(DialTotal)^.v;
          word(Arg5) := 0;
          CloseWindow;
          exit;
        end;
      end;
    until (LastKey=27) or (LastKey=13) or (LastKey=65535);
    if LastKey=65535 then begin
      RunPickCall4 := 1;
    end else begin
      if LastKey=13 then begin
        RunPickCall4 := 1;
        TStr30(Arg2) := PText255At2(DialTotalBuffer[PhonPosn2])^.v;
        TStr24(Arg3) := PText255At33(DialTotalBuffer[PhonPosn2])^.v;
        byte(Arg4) := POctetAt58(DialTotalBuffer[PhonPosn2])^.v;
        word(Arg5) := PhonPosn2;
      end;
    end;
    CloseWindow;
  end;
end;
end.
