{ Phonebook front end. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit PhoneUI;
interface
uses Imports;
procedure ClearPhoneUI;
procedure PhoneUIUpdatePhoneUI6;
procedure PhoneUISetClose(Arg4: pointer);
procedure PhoneUISetSize;
function PhoneUIClearSave(Arg4: byte): boolean;
implementation

procedure ClearPhoneUI;

begin
  fillchar(PhonArea3, 101, 0);                                        { Initialise the work area. }
  fillchar(DialArea27, 2004, 0);
  UserArea26 := 1;
  UserArea25 := 1;
  UserArea24 := 1;
  CallArea14 := 65537;
  GetDate(CallArea2, CallArea3, StarArea25, PhonArea);
  PhonArea6 := CallArea3Value;
end;


procedure PhoneUIUpdatePhoneUI6;
var
  Num: word;
  Total: word;

begin
  StrUArea2 := PhonArea4+3456;
  for Num := 1 to PbFiArea3 do begin
    for Total := 0 to 246 do begin
      mem[seg(PByte(DialArea27View[Num])^): ofs(PFields(DialArea27View[Num])^.f)+Total] := mem[seg(PByte(
  DialArea27View[Num])^): ofs(PFields(
    DialArea27View[Num])^.f)+Total] xor RunStrUtil(256);
    end;
  end;
end;


procedure PhoneUISetClose(Arg4: pointer);
var
  Temp: TByteArray128;
  Temp2: TByteArray248;
  Temp3: TByteArray2;
  Num2: word;
  Temp4: TByteArray2;
  Temp5: TFields2 absolute Temp;
  ArgView: longint absolute Arg4;

begin
  assign(Temp5, ExpandEnv(PhonArea17+PhonArea2)+'.BAD');              { Associate the file with its DOS name. }
  erase(Temp5);
  NodeArea7 := ioresult;
  assign(Temp5, ExpandEnv(PhonArea17+PhonArea2)+'.REC');
  rewrite(Temp5, 1);
  NodeArea7 := ioresult;
  blockread(PhonArea19, PhonArea3, 101);
  NodeArea7 := ioresult;
  UserArea26 := 1;
  UserArea25 := 1;
  UserArea24 := 1;
  CallArea14 := 65537;
  GetDate(CallArea2, CallArea3, StarArea25, PhonArea);                { Read the system date. }
  PhonArea6 := CallArea3Value;
  CallArea5 := ArgView;
  CallArea6 := 101;
  CallArea5 := CallArea5-CallArea6;
  CallArea7 := 247;
  CallArea5 := CallArea5 div CallArea7;
  PbFiArea3 := CallArea5Word;
  blockwrite(Temp5, PhonArea3, 101);
  NodeArea7 := ioresult;
  repeat
    PbFilesClearPbFiles(Temp2);
    blockread(PhonArea19, Temp2, 247, Num2);                          { Read the next block. }
    NodeArea7 := ioresult;
    blockwrite(Temp5, Temp2, 247);
    NodeArea7 := ioresult;
  until (Num2=0) or (Num2<>247);
  close(Temp5);
  NodeArea7 := ioresult;
  close(PhonArea19);
  NodeArea7 := ioresult;
  rename(PhonArea19, ExpandEnv(PhonArea17+PhonArea2)+'.BAD');
  NodeArea7 := ioresult;                                              { Check the file operation. }
  rename(Temp5, ExpandEnv(PhonArea17+PhonArea2)+'.FON');
  NodeArea7 := ioresult;
  assign(PhonArea19, ExpandEnv(PhonArea17+PhonArea2)+'.FON');
  reset(PhonArea19, 1);
  NodeArea7 := ioresult;
end;


procedure PhoneUISetSize;
var
  Total: longint;
  Num3: word;
  Value: byte;
  Temp6: TByteArray1;
  Total2: longint;
  Temp7: TByteArray1;
  Temp8: TStr16;

begin
  if FidoArea8<>0 then begin
    PhoneUIClearSave(0);
  end;
  FidoArea8 := 0;
  fillchar(PhonArea3, 101, 0);                                        { Initialise the work area. }
  assign(PhonArea19, ExpandEnv(PhonArea17+PhonArea2)+'.FON');
  reset(PhonArea19, 1);
  NodeArea7 := ioresult;
  if NodeArea7<>0 then begin
    FindFirst(ExpandEnv(PhonArea17+PhonArea2)+'.PBK', 32, PbSeArea409);
    if (DosStatus=0) and ConfirmChoice('Phonebook not found, but backup was found, load instead ?', 0, 1) then begin
      assign(PhonArea19, ExpandEnv(PhonArea17+PhonArea2)+'.PBK');
      reset(PhonArea19, 1);
      NodeArea7 := ioresult;
    end;
  end;
  if NodeArea7=0 then begin
    Total := filesize(PhonArea19);                                    { Get the file length in records. }
    if Total<101 then begin
      if ConfirmChoice('Bad phonebook (Size: '+LongStr(Total)+'), Delete ?', 0, 1) then begin
        {$I+}erase(PhonArea19); {$I-}
        NodeArea7 := 2;
      end else begin
        TermKeysUpdateTermKeys19('You cannot use the phonebook with this header', 1);
        exit;
      end;
    end else if (Total-101) mod 247<>0 then begin
      Num3 := ord(ShowDialogs2('Phonebook has an incorrect size ?', 'Recover as much as possible',
  'Delete and create new',
    'Exit and fix yourself', 3, 1));
      case Num3 of
        1: begin
          PhoneUISetClose(pointer(Total));
        end;
        2: begin
          {$I+}erase(PhonArea19); {$I-}
          NodeArea7 := 1;
        end;
        3: begin
          exit;
        end;
      end;
    end;
  end;
  if NodeArea7=0 then begin
    blockread(PhonArea19, PhonArea3, 101);                            { Read the next block. }
    if 247*PbFiArea3+8192>maxavail then begin
      TermKeysUpdateTermKeys19('Not enough memory to load phonebook', 1);
      exit;
    end;
    if CallArea10>26 then begin
      CallArea10 := 26;
      CallArea11 := nil;
    end;
    if CallArea11<>nil then begin
      Temp8 := ShowDialogsPassword('Phonebook request');
      Total2 := StartupGetStartup5(Temp8);
      if longint(CallArea11)<>Total2 then begin
        TermKeysUpdateTermKeys19('Password did not match', 1);
        close(PhonArea19);                                            { Release the file handle. }
        NodeArea7 := ioresult;
        exit;
      end;
      WinPickUpdateWinPick20;
    end;
    if (SetuArea51<>0) and (PbFiArea3<>0) then begin
      UserArea25 := 1;
      UserArea24 := 1;
    end;
    if PbFiArea3>500 then begin
      PbFiArea3 := 500;
    end;
    Value := 0;
    for SetuArea12 := 0 to PbFiArea3 do begin
      getmem(DialArea27View[SetuArea12], 249);                        { Allocate the work area. }
      PWord(DialArea27View[SetuArea12])^ := 0;
      PbFilesClearPbFiles(PFields(DialArea27View[SetuArea12])^.f);
      blockread(PhonArea19, PFields(DialArea27View[SetuArea12])^.f, 247);
      if ioresult<>0 then begin
        if Value=0 then begin
          TermKeysUpdateTermKeys19('Error in phonebook adjusting size', 1);
        end;
        Value := 1;
        freemem(DialArea27View[SetuArea12], 249);
        dec(PbFiArea3);
      end;
    end;
    close(PhonArea19);                                                { Release the file handle. }
    NodeArea7 := ioresult;
    assign(PhonArea19, ExpandEnv(PhonArea17+PhonArea2)+'.FON');
    FidoArea8 := 1;
    if PhonArea3<>0 then begin
      TermKeysUpdateTermKeys18('Decrypting phone directory');
      PhoneUIUpdatePhoneUI6;
      CloseWindow;
    end;
    if (PFields3(DialArea27)^.f>864000) or (PFields3(DialArea27)^.f<0) then begin
      PFields3(DialArea27)^.f := 0;
    end;
    { Locate the text in the string. }
    if (pos('.9', PhonArea5)=0) and (pos('1.', PhonArea5)=0) then begin
      for SetuArea12 := 1 to PbFiArea3 do begin
        if (PFields4(DialArea27View[SetuArea12])^.f=25) or (PFields5(DialArea27View[SetuArea12])^.f>12) and (PFields5(
  DialArea27View[SetuArea12])^.f<255) then
    begin
          delete(PFields6(DialArea27View[SetuArea12])^.f, 1, 1);
          PFields5(DialArea27View[SetuArea12])^.f := 0;
        end;
      end;
    end;
    if pos('1.51', PhonArea5)=1 then begin
      for SetuArea12 := 1 to PbFiArea3 do begin
        fillchar(PFields7(DialArea27View[SetuArea12])^.f, 3, 0);      { Initialise the work area. }
      end;
    end;
    GetDate(CallArea2, CallArea3, StarArea25, PhonArea);
    if (PbSeArea373<>0) and (PhonArea6<>CallArea3) then begin
      LastKey := 89;
      TermKeysUpdateTermKeys18('Update monthly costs ?  Y/n    ');
      StartClock(8);
      while not GetScreSave and (ElapsedSecs(8)<30) do begin
        WriteAt(33, 2, NumberField(30-ElapsedSecs(8), 2));
      end;
      CloseWindow;
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;                               { Check the keyboard input. }
      end;
      if (GetWinPick10(LastKey)=89) or (LastKey=13) then begin
        if PhonArea6>CallArea3 then begin
          Num3 := CallArea3+12-PhonArea6;
        end else begin
          Num3 := CallArea3-PhonArea6;
        end;
        for SetuArea12 := 1 to Num3 do begin
          for PbFiArea := 2 to 12 do begin
            CnstArea92View[PbFiArea-1] := CnstArea92View[PbFiArea];
          end;
        end;
        Total2 := 0;
        for Num3 := 0 to PbFiArea3 do begin
          inc(Total2, PFields8(DialArea27View[Num3])^.f);
          PFields8(DialArea27View[Num3])^.f := 0;
        end;
        inc(CallArea12, Total2);
        CallArea13 := 0;
        PhonArea6 := CallArea3Value;
      end;
      WinPickUpdateWinPick20;
    end;
  end else begin
    TermKeysUpdateTermKeys19('No phone directory found, creating new', 1);
    ClearPhoneUI;
    CallArea10View := 'Private phonebook';
    getmem(DialArea27, 249);                                          { Allocate the work area. }
    PbFilesClearPbFiles(PFields(DialArea27)^.f);
    PWord(DialArea27)^ := 0;
    PFields9(DialArea27)^.f := 'Manual dial';
    FidoArea9 := true;
    if SetuArea10<>139 then begin
      FidoArea9 := ConfirmChoice('Insert DAN BBS in top', 0, 0);
    end;
    if FidoArea9 then begin
      for SetuArea12 := 1 to 14 do begin
        inc(PbFiArea3);
        getmem(DialArea27View[PbFiArea3], 249);                       { Allocate the work area. }
        PWord(DialArea27View[PbFiArea3])^ := 0;
        PbFilesClearPbFiles(PFields10(DialArea27View[PbFiArea3])^.f);
      end;
      CallArea15 := PbFiArea3;
      PFields10(PhonArea7)^.f := 'ÄGet newest Terminate hereÄ';
      PFields11(PhonArea7)^.f := 'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ';
      PFields10(PhonArea8)^.f := ' ÚÄÄÄÄÄÄÄÄ¿';
      PFields10(PhonArea9)^.f := ' ³        À¿        V34/VFC';
      PFields10(PhonArea10)^.f := ' ³  ÚÄÄ¿   ³  V34/HST/TERBO';
      PFields10(PhonArea11)^.f := ' ³  ÀÄÄÙ   ³           ISDN';
      PFields10(PhonArea12)^.f := ' ³ AN BBS ÚÙ            FAX';
      PFields10(PhonArea13)^.f := ' ÀÄÄÄÄÄÄÄÄÙ';
      PFields10(PhonArea15)^.f := 'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ';
      PFields11(PhonArea15)^.f := 'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ';
      PFields11(PhonArea9)^.f := '43430062';
      PFields11(PhonArea10)^.f := '43430063';
      PFields11(PhonArea11)^.f := '43661070';
      PFields11(PhonArea12)^.f := '43430064';
      PFields12(PhonArea9)^.f := 28800;
      PFields12(PhonArea10)^.f := 28800;
      PFields12(PhonArea11)^.f := 64000;
      if PbSeArea56<>45 then begin
        for Num3 := 4 to 7 do begin
          PFields11(DialArea27View[Num3])^.f := PbSeArea104+'45 '+PFields11(DialArea27View[Num3])^.f;
        end;
      end;
      PFields9(PhonArea9)^.f := '14 V34/VFC 28800 lines ring-down';
      PFields9(PhonArea10)^.f := '6 V34,VFC,HST,TERBO lines ring-down';
      PFields9(PhonArea11)^.f := 'ISDN data lines = 15000 CPS,1mb/min';
      PFields9(PhonArea12)^.f := 'Send faxes to us 24 hours a day';
      if PbSeArea56<>45 then begin
        PFields13(PhonArea7)^.f := 'ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿';
        PFields13(PhonArea8)^.f := '³ This is how a ring-down number works ³';
        PFields13(PhonArea9)^.f := 'ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´';
        PFields13(PhonArea10)^.f := '³ If star number is busy, it will      ³';
        PFields13(PhonArea11)^.f := '³ connect you to another free line.    ³';
        PFields13(PhonArea12)^.f := '³ It''s handled automatically by the    ³';
        PFields13(PhonArea13)^.f := '³ phonecompany, to insure you to always³';
        PFields13(PhonArea14)^.f := '³ get through if not all lines are busy³';
        PFields13(PhonArea15)^.f := 'ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ';
      end else begin
        PFields13(PhonArea7)^.f := 'ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿';
        PFields13(PhonArea8)^.f := '³    S†dan virker et stjerne nummer    ³';
        PFields13(PhonArea9)^.f := 'ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´';
        PFields13(PhonArea10)^.f := '³ Hvis hovednummeret er optaget vil du ³';
        PFields13(PhonArea11)^.f := '³  automatisk blive omstillet til den  ³';
        PFields13(PhonArea12)^.f := '³ f›rste frie linie hos DAN BBS, s† du ³';
        PFields13(PhonArea13)^.f := '³ altid kan v‘re sikker p† at komme ind³';
        PFields13(PhonArea14)^.f := '³   hvis ikke alle linier er optaget   ³';
        PFields13(PhonArea15)^.f := 'ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ';
      end;
      PFields10(PhonArea16)^.f := 'Press P for reg./support-sites';
    end;
    PhoneUIClearSave(1);
    FidoArea8 := 1;
  end;
end;


function PhoneUIClearSave(Arg4: byte): boolean;
var
  Temp9: TStr100;

begin
  PhoneUIClearSave := false;
  if SetuArea61<>0 then begin
    if SetuArea62<>0 then begin
      assign(ImpoArea12, ExpandEnv(PhonArea17+PhonArea2)+'.2BK');     { Associate the file with its DOS name. }
      erase(ImpoArea12);
      NodeArea7 := ioresult;
      assign(ImpoArea12, ExpandEnv(PhonArea17+PhonArea2)+'.PBK');
      rename(ImpoArea12, ExpandEnv(PhonArea17+PhonArea2)+'.2BK');
    end;
    assign(ImpoArea12, ExpandEnv(PhonArea17+PhonArea2)+'.PBK');
    erase(ImpoArea12);
    NodeArea7 := ioresult;
    assign(ImpoArea12, ExpandEnv(PhonArea17+PhonArea2)+'.FON');
    rename(ImpoArea12, ExpandEnv(PhonArea17+PhonArea2)+'.PBK');       { Change the DOS filename. }
    NodeArea7 := ioresult;
  end;
  rewrite(PhonArea19, 1);
  if ioresult=0 then begin
    PhonArea3 := 0;
    PhonArea5 := KeysArea5;
    for SetuArea12 := 0 to PbFiArea3 do begin
      with PView(@PFields(DialArea27View[SetuArea12])^.f)^ do begin
        Temp9 := FieldData;
        fillchar(FieldData, 31, 0);                                   { Initialise the work area. }
        FieldData := Temp9;
        Temp9 := FieldData2;
        fillchar(FieldData2, 25, 0);
        FieldData2 := Temp9;
        Temp9 := FieldData3;
        fillchar(FieldData3, 9, 0);
        FieldData3 := Temp9;
        Temp9 := FieldData4;
        fillchar(FieldData4, 25, 0);
        FieldData4 := Temp9;
        Temp9 := FieldData5;
        fillchar(FieldData5, 41, 0);                                  { Initialise the work area. }
        FieldData5 := Temp9;
        Temp9 := FieldData6;
        fillchar(FieldData6, 41, 0);
        FieldData6 := Temp9;
        Temp9 := FieldData7;
        fillchar(FieldData7, 9, 0);
        FieldData7 := Temp9;
        Temp9 := FieldData8;
        fillchar(FieldData8, 9, 0);
        FieldData8 := Temp9;
        Temp9 := FieldData9;
        fillchar(FieldData9, 9, 0);                                   { Initialise the work area. }
        FieldData9 := Temp9;
      end;
    end;
    if SetuArea73<>0 then begin
      PhonArea3 := 1;
      randomize;
      PhonArea4 := RunStrUtil(40000);
      PhoneUIUpdatePhoneUI6;
    end;
    blockwrite(PhonArea19, PhonArea3, 101);                           { Write the buffered data. }
    if ioresult<>0 then begin
      WriteTermScr('Error saving phonebook', 1);
    end;
    for SetuArea12 := 0 to PbFiArea3 do begin
      blockwrite(PhonArea19, PFields(DialArea27View[SetuArea12])^.f, 247);
      if ioresult<>0 then begin
        WriteTermScr('Error saving phonebook', 1);
      end;
      if Arg4=0 then begin
        freemem(DialArea27View[SetuArea12], 249);                     { Return the work area to the heap. }
        DialArea27View[SetuArea12] := nil;
      end;
    end;
    if Arg4=0 then begin
      FidoArea8 := 0;
      PbFiArea3 := 0;
    end else if SetuArea73<>0 then begin
      PhoneUIUpdatePhoneUI6;
    end;
    close(PhonArea19);                                                { Release the file handle. }
    NodeArea7 := ioresult;
    if SetuArea82<>0 then begin
      CpuProbeUpdateCpuProbe19;
    end;
    PhoneUIClearSave := true;
  end else begin
    TermKeysUpdateTermKeys19('Could not save phonebook', 1);
  end;
end;

end.
