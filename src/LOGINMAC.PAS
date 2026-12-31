{ Login macros. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit LoginMac;
interface
uses Imports;
procedure LoginMacUpdateCarrier;
procedure UpdateCountry;
procedure LoginMacUpdateSend;
implementation

{ Update HostArea27, ModeArea23, PbFiArea2 and call LongStr. }
procedure LoginMacUpdateCarrier;
var
  Num: word;

begin
  if GetApCom3(longint(EngArea8)) or DialArea22 then begin
    HostArea27 := 88;
    ModeArea23 := 72;
    if DialArea22 then begin
      PbFiArea2 := 'Voice call in progress';
    end else begin
      PbFiArea2 := 'Carrier Detect is high';
    end;
    Num := ord(ShowDialogs2(PbFiArea2, '^'+LongStr(word(ord(UserArea28)))+'E^'+LongStr(word(ord(ModeArea37)))+'x^'+
  LongStr(
    word(ord(UserArea28)))+'it', 'Don''t exit', '^'+LongStr(word(ord(ModeArea37)))+'H^'+LongStr(word(ord(UserArea28)))+
    'angup & Exit', 2, 2));
    if Num=1 then begin
      ReportDialogsCarrier(nil);
      LastKey := 65535;                                               { Check the keyboard input. }
    end else if Num=3 then begin
      ReportDialogsCarrier2(0);
      LastKey := 65535;
    end;
  end else begin
    ConfirmTermEng;
  end;
end;


{ Call TermKeysUpdateTermKeys22 and TermScrUpdateAbort. }
procedure UpdateCountry;
var
  Num: word;
  Num2: word;

begin
  { Locate the text in the string. }
  if DialArea23 and (pos(#13'ýþÿý'#7'TER_REQ'#12, HostLine)<>0) then begin
    TermKeysUpdateTermKeys22;
    if SessArea7 then begin
      TermScrUpdateAbort(0);
      TermScrUpdateAbort(0);
    end;
    PutString(EngArea8, TermKeysGetTermKeys5(0)+#13#10);
    PutString(EngArea8, GetStrUtil13(KeysArea37, ptr(0, 666)));
    for Num := 1 to 12 do begin
      if CnstArea32View[Num].a<>0 then begin
        PutString(EngArea8, CnstArea32View2[Num].a+#13#10);
      end;
    end;
    PutString(EngArea8, PbSeArea353+#13#10);
    PutString(EngArea8, PbSeArea354+#13#10);
    PutString(EngArea8, 'Country: '+LongStr(PbSeArea57)+#13#10);
    WaitTicks(400);
    while TermEngGetTermEng9(HostArea12) do begin
    end;
    TermEngClearBuffer;
    EngArea47 := 0;
    for Num2 := 0 to SetuArea20-1 do begin
      PCharArray2(ScrArea11)^[Num2] := chr(32);
    end;
    TermKeysUpdateTermKeys22;
  end;
end;


{ Write "Enter password for   :". }
procedure LoginMacUpdateSend;
var
  Num: word;

begin
  if (FileArea20<>(-1)) and ((FidoArea16<>0) and (PFields3(FidoArea32View[FileArea20])^.f<>0)) then begin
    TermEngWriteWrite10(PFields4(FidoArea32View[FileArea20])^.f+#13, 0);
    TermKeysUpdateTermKeys20('Password from phonebook send', 7, 1);
  end else if (FileArea20<>(-1)) and ((FidoArea16<>0) and (PFields3(FidoArea32View[FileArea20])^.f=0)) then begin
    Num := 0;
    if CnstArea72View[ord(IemsArea13)].a<>0 then begin
      Num := ShowDialogs('Enter password for   : '+PFields5(FidoArea32View[FileArea20])^.f, 'Enter password and send',
    'Send default user password', 0, 1);
    end else if ConfirmChoice('No password defined enter new ?', 0, 1) then begin
      Num := 1;
    end;
    if Num=1 then begin
      UserArea6 := 1;
      SetDialogsPassword(PFields4(FidoArea32View[FileArea20])^.f);
      repeat
        UserArea12 := TermKeysGetTermKeys30(PFields4(FidoArea32View[FileArea20])^.f, 'Enter password', 24, SetuArea);
      until (UserArea12=27) or DialogsAllocBufferPassword(PFields4(FidoArea32View[FileArea20])^.f, 24, 1);
      UserArea6 := 0;
      if UserArea12=13 then begin
        TermEngWriteWrite10(PFields4(FidoArea32View[FileArea20])^.f+#13, 0);
        TermKeysUpdateTermKeys20('Password from phonebook send', 7, 1);
      end;
    end else if Num=2 then begin
      TermEngWriteWrite10(CnstArea72View2[ord(IemsArea13)].a+#13, 0);
      TermKeysUpdateTermKeys20('Default password send', 7, 1);
    end;
  end else if CnstArea72View[ord(IemsArea13)].a<>0 then begin
    TermEngWriteWrite10(CnstArea72View2[ord(IemsArea13)].a+#13, 0);
    TermKeysUpdateTermKeys20('Default password send', 7, 1);
  end else begin
    TermKeysUpdateTermKeys19('No default password defined', 1);
  end;
end;

end.
