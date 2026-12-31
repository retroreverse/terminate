{ Login macros. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit LoginMac;
interface
uses Imports;
procedure LoginMacUpdateCarrier;
procedure UpdateCountry;
procedure LoginMacUpdateSend;
implementation

procedure LoginMacUpdateCarrier;
var
  Num: word;

begin
  if GetApCom3(longint(EngArea8)) or DialArea24 then begin
    UserArea18 := 88;
    UserArea19 := 72;
    if DialArea24 then begin
      PbFiArea2 := 'Voice call in progress';
    end else begin
      PbFiArea2 := 'Carrier Detect is high';
    end;
    Num := ord(ShowDialogs2(PbFiArea2, '^'+LongStr(word(ord(UserArea32)))+'E^'+LongStr(word(ord(ModeArea39)))+'x^'+
  LongStr(
    word(ord(UserArea32)))+'it', 'Don''t exit', '^'+LongStr(word(ord(ModeArea39)))+'H^'+LongStr(word(ord(UserArea32)))+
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


procedure UpdateCountry;
var
  Num: word;
  Num2: word;

begin
  { Locate the text in the string. }
  if DialArea25 and (pos(#13'ýþÿý'#7'TER_REQ'#12, HostLine)<>0) then begin
    TermKeysUpdateTermKeys22;
    if SessArea6 then begin
      TermScrUpdateAbort(0);
      TermScrUpdateAbort(0);
    end;
    PutString(EngArea8, TermKeysGetTermKeys5(0)+#13#10);
    PutString(EngArea8, GetStrUtil13(KeysArea39, ptr(0, 666)));
    for Num := 1 to 12 do begin
      if CnstArea32View[Num].a<>0 then begin
        PutString(EngArea8, CnstArea32View2[Num].a+#13#10);
      end;
    end;
    PutString(EngArea8, PbSeArea353+#13#10);
    PutString(EngArea8, PbSeArea354+#13#10);
    PutString(EngArea8, 'Country: '+LongStr(PbSeArea56)+#13#10);
    WaitTicks(400);
    while TermEngGetTermEng9(HostArea7) do begin
    end;
    TermEngClearBuffer;
    EngArea45 := 0;
    for Num2 := 0 to SetuArea22-1 do begin
      PCharArray2(ScrArea8)^[Num2] := chr(32);
    end;
    TermKeysUpdateTermKeys22;
  end;
end;


procedure LoginMacUpdateSend;
var
  Num: word;

begin
  if (FileArea15<>(-1)) and ((FidoArea8<>0) and (PFields3(DialArea27View[FileArea15])^.f<>0)) then begin
    TermEngWriteWrite10(PFields4(DialArea27View[FileArea15])^.f+#13, 0);
    TermKeysUpdateTermKeys20('Password from phonebook send', 7, 1);
  end else if (FileArea15<>(-1)) and ((FidoArea8<>0) and (PFields3(DialArea27View[FileArea15])^.f=0)) then begin
    Num := 0;
    if CnstArea74View[ord(IemsArea11)].a<>0 then begin
      Num := ShowDialogs('Enter password for   : '+PFields5(DialArea27View[FileArea15])^.f, 'Enter password and send',
    'Send default user password', 0, 1);
    end else if ConfirmChoice('No password defined enter new ?', 0, 1) then begin
      Num := 1;
    end;
    if Num=1 then begin
      UserArea7 := 1;
      SetDialogsPassword(PFields3(DialArea27View[FileArea15])^.f);
      repeat
        SetuArea12 := TermKeysGetTermKeys30(PFields3(DialArea27View[FileArea15])^.f, 'Enter password', 24, SetuArea);
      until (SetuArea12=27) or DialogsAllocBufferPassword(PFields3(DialArea27View[FileArea15])^.f, 24, 1);
      UserArea7 := 0;
      if SetuArea12=13 then begin
        TermEngWriteWrite10(PFields4(DialArea27View[FileArea15])^.f+#13, 0);
        TermKeysUpdateTermKeys20('Password from phonebook send', 7, 1);
      end;
    end else if Num=2 then begin
      TermEngWriteWrite10(CnstArea74View2[ord(IemsArea11)].a+#13, 0);
      TermKeysUpdateTermKeys20('Default password send', 7, 1);
    end;
  end else if CnstArea74View[ord(IemsArea11)].a<>0 then begin
    TermEngWriteWrite10(CnstArea74View2[ord(IemsArea11)].a+#13, 0);
    TermKeysUpdateTermKeys20('Default password send', 7, 1);
  end else begin
    TermKeysUpdateTermKeys19('No default password defined', 1);
  end;
end;

end.
