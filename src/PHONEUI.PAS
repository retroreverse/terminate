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

{ Fill the buffer at PhonArea4. }
procedure ClearPhoneUI;

begin
  fillchar(PhonArea4, 101, 0);                                        { Initialise the work area. }
  fillchar(FidoArea32, 2004, 0);
  UserArea21 := 1;
  UserArea20 := 1;
  UserArea19 := 1;
  CallArea14 := 65537;
  GetDate(CallArea2, CallArea3, PhonArea, PhonArea2);
  PhonArea7 := CallArea3Value;
end;


{ Update StrUArea2, Total, mem. }
procedure PhoneUIUpdatePhoneUI6;
var
  Num: word;
  Total: word;

begin
  StrUArea2 := PhonArea5+3456;
  for Num := 1 to PbFiArea3 do begin
    for Total := 0 to 246 do begin
      mem[seg(PByte(FidoArea32View[Num])^): ofs(PFields(FidoArea32View[Num])^.f)+Total] := mem[seg(PByte(
  FidoArea32View[Num])^): ofs(PFields(
    FidoArea32View[Num])^.f)+Total] xor RunStrUtil(256);
    end;
  end;
end;


{ Read a block from PhonArea18. }
procedure PhoneUISetClose(Arg4: pointer);
var
  Temp: TByteArray128;  { temp }
  Temp2: TByteArray248;  { argument to PbFilesClearPbFiles }
  Temp3: TByteArray2;  { temp3 }
  Num2: word;
  Temp4: TByteArray2;  { temp4 }
  Temp5: TFields2 absolute Temp;  { file used by PhoneUISetClose }
  ArgView: longint absolute Arg4;

begin
  assign(Temp5, ExpandEnv(PhonArea16+PhonArea3)+'.BAD');              { Associate the file with its DOS name. }
  erase(Temp5);
  NodeArea8 := ioresult;
  assign(Temp5, ExpandEnv(PhonArea16+PhonArea3)+'.REC');
  rewrite(Temp5, 1);
  NodeArea8 := ioresult;
  blockread(PhonArea18, PhonArea4, 101);
  NodeArea8 := ioresult;
  UserArea21 := 1;
  UserArea20 := 1;
  UserArea19 := 1;
  CallArea14 := 65537;
  GetDate(CallArea2, CallArea3, PhonArea, PhonArea2);                 { Read the system date. }
  PhonArea7 := CallArea3Value;
  CallArea5 := ArgView;
  CallArea6 := 101;
  CallArea5 := CallArea5-CallArea6;
  CallArea7 := 247;
  CallArea5 := CallArea5 div CallArea7;
  PbFiArea3 := CallArea5Word;
  blockwrite(Temp5, PhonArea4, 101);
  NodeArea8 := ioresult;
  repeat
    PbFilesClearPbFiles(Temp2);
    blockread(PhonArea18, Temp2, 247, Num2);                          { Read the next block. }
    NodeArea8 := ioresult;
    blockwrite(Temp5, Temp2, 247);
    NodeArea8 := ioresult;
  until (Num2=0) or (Num2<>247);
  close(Temp5);
  NodeArea8 := ioresult;
  close(PhonArea18);
  NodeArea8 := ioresult;
  rename(PhonArea18, ExpandEnv(PhonArea16+PhonArea3)+'.BAD');
  NodeArea8 := ioresult;                                              { Check the file operation. }
  rename(Temp5, ExpandEnv(PhonArea16+PhonArea3)+'.FON');
  NodeArea8 := ioresult;
  assign(PhonArea18, ExpandEnv(PhonArea16+PhonArea3)+'.FON');
  reset(PhonArea18, 1);
  NodeArea8 := ioresult;
end;


{ Write "Phonebook has an incorrect size ?" and other text. }
procedure PhoneUISetSize;
var
  Total: longint;  { filesize result }
  Num3: word;
  Value: byte;
  Temp6: TByteArray1;  { temp6 }
  Total2: longint;  { StartupGetStartup5 result }
  Temp7: TByteArray1;  { temp7 }
  Temp8: TStr16;  { ShowDialogsPassword result }

begin
  if FidoArea16<>0 then begin
    PhoneUIClearSave(0);
  end;
  FidoArea16 := 0;
  fillchar(PhonArea4, 101, 0);                                        { Initialise the work area. }
  assign(PhonArea18, ExpandEnv(PhonArea16+PhonArea3)+'.FON');
  reset(PhonArea18, 1);
  NodeArea8 := ioresult;
  if NodeArea8<>0 then begin
    FindFirst(ExpandEnv(PhonArea16+PhonArea3)+'.PBK', 32, PbSeArea408);
    if (DosStatus=0) and ConfirmChoice('Phonebook not found, but backup was found, load instead ?', 0, 1) then begin
      assign(PhonArea18, ExpandEnv(PhonArea16+PhonArea3)+'.PBK');
      reset(PhonArea18, 1);
      NodeArea8 := ioresult;
    end;
  end;
  if NodeArea8=0 then begin
    Total := filesize(PhonArea18);                                    { Get the file length in records. }
    if Total<101 then begin
      if ConfirmChoice('Bad phonebook (Size: '+LongStr(Total)+'), Delete ?', 0, 1) then begin
        {$I+}erase(PhonArea18); {$I-}
        NodeArea8 := 2;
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
          {$I+}erase(PhonArea18); {$I-}
          NodeArea8 := 1;
        end;
        3: begin
          exit;
        end;
      end;
    end;
  end;
  if NodeArea8=0 then begin
    blockread(PhonArea18, PhonArea4, 101);                            { Read the next block. }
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
        close(PhonArea18);                                            { Release the file handle. }
        NodeArea8 := ioresult;
        exit;
      end;
      WinPickUpdateWinPick20;
    end;
    if (SetuArea49<>0) and (PbFiArea3<>0) then begin
      UserArea20 := 1;
      UserArea19 := 1;
    end;
    if PbFiArea3>500 then begin
      PbFiArea3 := 500;
    end;
    Value := 0;
    for UserArea12 := 0 to PbFiArea3 do begin
      getmem(FidoArea32View[UserArea12], 249);                        { Allocate the work area. }
      PWord(FidoArea32View[UserArea12])^ := 0;
      PbFilesClearPbFiles(PFields(FidoArea32View[UserArea12])^.f);
      blockread(PhonArea18, PFields(FidoArea32View[UserArea12])^.f, 247);
      if ioresult<>0 then begin
        if Value=0 then begin
          TermKeysUpdateTermKeys19('Error in phonebook adjusting size', 1);
        end;
        Value := 1;
        freemem(FidoArea32View[UserArea12], 249);
        dec(PbFiArea3);
      end;
    end;
    close(PhonArea18);                                                { Release the file handle. }
    NodeArea8 := ioresult;
    assign(PhonArea18, ExpandEnv(PhonArea16+PhonArea3)+'.FON');
    FidoArea16 := 1;
    if PhonArea4<>0 then begin
      TermKeysUpdateTermKeys18('Decrypting phone directory');
      PhoneUIUpdatePhoneUI6;
      CloseWindow;
    end;
    if (PFields3(FidoArea32)^.f>864000) or (PFields3(FidoArea32)^.f<0) then begin
      PFields3(FidoArea32)^.f := 0;
    end;
    { Locate the text in the string. }
    if (pos('.9', PhonArea6)=0) and (pos('1.', PhonArea6)=0) then begin
      for UserArea12 := 1 to PbFiArea3 do begin
        if (PFields4(FidoArea32View[UserArea12])^.f=25) or (PFields5(FidoArea32View[UserArea12])^.f>12) and (PFields5(
  FidoArea32View[UserArea12])^.f<255) then
    begin
          delete(PFields6(FidoArea32View[UserArea12])^.f, 1, 1);
          PFields5(FidoArea32View[UserArea12])^.f := 0;
        end;
      end;
    end;
    if pos('1.51', PhonArea6)=1 then begin
      for UserArea12 := 1 to PbFiArea3 do begin
        fillchar(PFields7(FidoArea32View[UserArea12])^.f, 3, 0);      { Initialise the work area. }
      end;
    end;
    GetDate(CallArea2, CallArea3, PhonArea, PhonArea2);
    if (PbSeArea373<>0) and (PhonArea7<>CallArea3) then begin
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
        if PhonArea7>CallArea3 then begin
          Num3 := CallArea3+12-PhonArea7;
        end else begin
          Num3 := CallArea3-PhonArea7;
        end;
        for UserArea12 := 1 to Num3 do begin
          for PbFiArea := 2 to 12 do begin
            CnstArea92View[PbFiArea-1] := CnstArea92View[PbFiArea];
          end;
        end;
        Total2 := 0;
        for Num3 := 0 to PbFiArea3 do begin
          inc(Total2, PFields8(FidoArea32View[Num3])^.f);
          PFields8(FidoArea32View[Num3])^.f := 0;
        end;
        inc(CallArea12, Total2);
        CallArea13 := 0;
        PhonArea7 := CallArea3Value;
      end;
      WinPickUpdateWinPick20;
    end;
  end else begin
    TermKeysUpdateTermKeys19('No phone directory found, creating new', 1);
    ClearPhoneUI;
    CallArea10View := 'Private phonebook';
    getmem(FidoArea32, 249);                                          { Allocate the work area. }
    PbFilesClearPbFiles(PFields(FidoArea32)^.f);
    PWord(FidoArea32)^ := 0;
    PFields9(FidoArea32)^.f := 'Manual dial';
    FidoArea18 := true;
    if FidoArea18 then begin
      for UserArea12 := 1 to 14 do begin
        inc(PbFiArea3);
        getmem(FidoArea32View[PbFiArea3], 249);
        PWord(FidoArea32View[PbFiArea3])^ := 0;
        PbFilesClearPbFiles(PFields10(FidoArea32View[PbFiArea3])^.f);
      end;
      CallArea15 := PbFiArea3;
      PFields10(PhonArea8)^.f := 'ÄGet newest Terminate hereÄ';
      PFields11(PhonArea8)^.f := 'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ';
      PFields10(PhonArea9)^.f := ' ÚÄÄÄÄÄÄÄÄ¿';
      PFields10(PhonArea10)^.f := ' ³        À¿               ';
      PFields10(PhonArea11)^.f := ' ³  ÚÄÄ¿   ³ www.danbbs.dk ';
      PFields10(PhonArea12)^.f := ' ³  ÀÄÄÙ   ³               ';
      PFields10(PhonArea13)^.f := ' ³ AN BBS ÚÙ            Fax';
      PFields10(PhonArea14)^.f := ' ÀÄÄÄÄÄÄÄÄÙ';
      PFields10(PhonArea15)^.f := 'ÄÄÄÄ www.terminate.com ÄÄÄÄ';
      PFields11(PhonArea15)^.f := 'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ';
      PFields11(PhonArea10)^.f := '43430062';
      PFields11(PhonArea11)^.f := '43430062';
      PFields11(PhonArea13)^.f := '44449240';
      PFields12(PhonArea10)^.f := 33600;
      if PbSeArea57<>45 then begin
        for Num3 := 4 to 7 do begin
          PFields11(FidoArea32View[Num3])^.f := PbSeArea106+'45 '+PFields11(FidoArea32View[Num3])^.f;
        end;
      end;
    end;
    PhoneUIClearSave(1);
    FidoArea16 := 1;
  end;
end;


{ Write a block to PhonArea18. }
function PhoneUIClearSave(Arg4: byte): boolean;
var
  Temp9: TStr100;  { temp9 }

begin
  PhoneUIClearSave := false;
  if SetuArea59<>0 then begin
    if SetuArea60<>0 then begin
      assign(ImpoArea12, ExpandEnv(PhonArea16+PhonArea3)+'.2BK');     { Associate the file with its DOS name. }
      erase(ImpoArea12);
      NodeArea8 := ioresult;
      assign(ImpoArea12, ExpandEnv(PhonArea16+PhonArea3)+'.PBK');
      rename(ImpoArea12, ExpandEnv(PhonArea16+PhonArea3)+'.2BK');
    end;
    assign(ImpoArea12, ExpandEnv(PhonArea16+PhonArea3)+'.PBK');
    erase(ImpoArea12);
    NodeArea8 := ioresult;
    assign(ImpoArea12, ExpandEnv(PhonArea16+PhonArea3)+'.FON');
    rename(ImpoArea12, ExpandEnv(PhonArea16+PhonArea3)+'.PBK');       { Change the DOS filename. }
    NodeArea8 := ioresult;
  end;
  rewrite(PhonArea18, 1);
  if ioresult=0 then begin
    PhonArea4 := 0;
    PhonArea6 := FidoArea15;
    for UserArea12 := 0 to PbFiArea3 do begin
      with PView(@PFields(FidoArea32View[UserArea12])^.f)^ do begin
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
    if SetuArea71<>0 then begin
      PhonArea4 := 1;
      randomize;
      PhonArea5 := RunStrUtil(40000);
      PhoneUIUpdatePhoneUI6;
    end;
    blockwrite(PhonArea18, PhonArea4, 101);                           { Write the buffered data. }
    if ioresult<>0 then begin
      WriteTermScr('Error saving phonebook', 1);
    end;
    for UserArea12 := 0 to PbFiArea3 do begin
      blockwrite(PhonArea18, PFields(FidoArea32View[UserArea12])^.f, 247);
      if ioresult<>0 then begin
        WriteTermScr('Error saving phonebook', 1);
      end;
      if Arg4=0 then begin
        freemem(FidoArea32View[UserArea12], 249);                     { Return the work area to the heap. }
        FidoArea32View[UserArea12] := nil;
      end;
    end;
    if Arg4=0 then begin
      FidoArea16 := 0;
      PbFiArea3 := 0;
    end else if SetuArea71<>0 then begin
      PhoneUIUpdatePhoneUI6;
    end;
    close(PhonArea18);                                                { Release the file handle. }
    NodeArea8 := ioresult;
    if SetuArea80<>0 then begin
      CpuProbeUpdateCpuProbe19;
    end;
    PhoneUIClearSave := true;
  end else begin
    TermKeysUpdateTermKeys19('Could not save phonebook', 1);
  end;
end;

end.
