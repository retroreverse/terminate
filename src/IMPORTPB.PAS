{ Import: Portal of Power, RemoteAccess, BinkleyTerm, Telix. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit ImportPB;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure ImportPBReadBlockPassword;
procedure ShowImportPB;
implementation
uses SetupGen, TermUtil, StrCase, KeyInput, Windows, MenuFmt, StrUtil;
type
  TBlock190=record case byte of 0: (f: byte); 1: (x: array[1..190] of byte) end;
  TBlock1902=record case byte of 0: (f: integer); 1: (x: array[1..190] of byte) end;
  TBlock1903=record case byte of 0: (f: TStr30); 1: (x: array[1..190] of byte) end;
  TBlock26=record case byte of 0: (f: TStr20); 1: (x: array[1..26] of byte) end;
  TBlock262=record case byte of 0: (f: TStr4); 1: (x: array[1..26] of byte) end;
  TBlock56=record case byte of 0: (f: byte); 1: (x: array[1..56] of byte) end;
  TBlock562=record case byte of 0: (f: longint); 1: (x: array[1..56] of byte) end;
  TDataFile=file of byte;
  Temp=array[1..24] of char;
  Temp2=array[1..32] of char;
  Temp3=array[1..9] of char;
  TDataView=record case word of 0: (ItemValue: byte) end;
  PDataView=^TDataView;
var
  ImpoNumBuffer2: array[0..343] of TBlock190 absolute ImpoNum;
  ImpoNumBuffer3: array[0..343] of TBlock1902 absolute ImpoNum;
  ImpoFlag3Buffer: array[0..343] of TBlock1902 absolute ImpoFlag3;
  KeysFlag12Buffer: array[0..343] of TBlock1902 absolute KeysFlag12;
  FidoNum6Buffer: array[0..343] of TBlock1902 absolute FidoNum6;
  UserBuf24Buffer3: array[0..343] of TBlock1903 absolute UserBuf24;
  FileFlag15Buffer: array[0..65519] of byte absolute FileFlag15;
  UserBuf41Buffer: array[0..2519] of TBlock26 absolute UserBuf41;
  UserBuf40Buffer: array[0..2519] of TBlock262 absolute UserBuf40;
  UserBuf37Buffer: array[0..1423] of TStr45 absolute UserBuf37;
  ConfFlag40Buffer: array[0..1169] of TBlock56 absolute ConfFlag40;
  ConfFlag41Buffer: array[0..1169] of TBlock56 absolute ConfFlag41;
  ConfNum4Buffer: array[0..1169] of TBlock56 absolute ConfNum4;
  InfoFlag17Buffer: array[0..1169] of TBlock56 absolute InfoFlag17;
  InfoFlag18Buffer: array[0..1169] of TBlock56 absolute InfoFlag18;
  InfoBuf13Buffer: array[0..1169] of TBlock562 absolute InfoBuf13;
  Val: byte absolute FileMode;
  CentreColValue: byte absolute CentreCol;
  HelpFlag2Value: byte absolute HelpFlag2;
  HelpFlag3Value: byte absolute HelpFlag3;
  InfoBuf13Value: byte absolute InfoBuf13;
  ImpoBufValue: byte absolute ImpoBuf;
  ImpoBuf2Value: byte absolute ImpoBuf2;
  DialFlag30Value: byte absolute DialFlag30;
  ConfFlag48Value: byte absolute ConfFlag48;
  DialFlag34Value: byte absolute DialFlag34;
  InfoFlag169Value: byte absolute InfoFlag169;
  IrqPFlag2Value: byte absolute IrqPFlag2;
  FileFlag15Value: byte absolute FileFlag15;
  UIFlag43Value: byte absolute UIFlag43;
  UIFlag44Value: byte absolute UIFlag44;
  ImpoFlag4Value: byte absolute ImpoFlag4;
  ImpoFlag5Value: byte absolute ImpoFlag5;
  ImpoBuf7Value: byte absolute ImpoBuf7;
  InfoBuf213Value: byte absolute InfoBuf213;
  ImpoFlag6Value: byte absolute ImpoFlag6;
  ImpoFlag7Value: byte absolute ImpoFlag7;
  ImpoBuf8Value: byte absolute ImpoBuf8;
  MainFlag18Value: byte absolute MainFlag18;
  DialFlag34Ch: char absolute DialFlag34;
  ConfBuf10View: file absolute ConfBuf10;
  LastKeyIndex: integer absolute LastKey;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UILong4Index: integer absolute UILong4;
  UINum17Index: integer absolute UINum17;
  DosStatus: integer absolute DosError;                           { DOS result code }
  HostNum2Count: longint absolute HostNum2;
  ImpoNum2Count: longint absolute ImpoNum2;
  HelpLong2Count: longint absolute HelpLong2;
  InfoFlag169Flag: boolean absolute InfoFlag169;
  InfoBuf195View: TStr16 absolute InfoBuf195;
  InfoBuf48View: TStr20 absolute InfoBuf48;
  InfoBuf49View: TStr20 absolute InfoBuf49;
  InfoBuf50View: TStr20 absolute InfoBuf50;
  InfoBuf51View: TStr20 absolute InfoBuf51;
  UserBuf28View: TStr25 absolute UserBuf28;
  FidoBuf6View: TStr25 absolute FidoBuf6;
  ModeBuf15View: TStr30 absolute ModeBuf15;
  ImpoFlag2View: TStr30 absolute ImpoFlag2;
  ImpoBuf3View: TStr30 absolute ImpoBuf3;
  ImpoBuf4View: TStr30 absolute ImpoBuf4;
  ModeBuf22View: TStr30 absolute ModeBuf22;
  InfoBuf185View: TStr30 absolute InfoBuf185;
  InfoBuf184View: TStr40 absolute InfoBuf184;
  UserBuf36View: TStr45 absolute UserBuf36;
  UserBuf37View: TStr45 absolute UserBuf37;
  ImpoBuf6View: TStr45 absolute ImpoBuf6;
  UIBuf8View: TStr46 absolute UIBuf8;
  SetuFlag29View: TStr46 absolute SetuFlag29;
  ImpoFlagView: TStr50 absolute ImpoFlag;
  ImpoFlagText: string absolute ImpoFlag;
  ImpoFlag2Text: string absolute ImpoFlag2;
  InfoBuf213View: TStr79 absolute InfoBuf213;
  InfoFlag170View: TStr79 absolute InfoFlag170;
  FidoBuf12View: TStr79 absolute FidoBuf12;
  ImpoBuf5View: TStr8 absolute ImpoBuf5;
  InfoBuf185Text: string absolute InfoBuf185;
  FileFlag15Text: string absolute FileFlag15;
  FileFlag16Text: string absolute FileFlag16;
  InfoBuf213Text: string absolute InfoBuf213;
  FidoBuf12Text: string absolute FidoBuf12;
  DialBuf39File: text absolute DialBuf39;
  ConfNum7Word: word absolute ConfNum7;
  ConfNum8Word: word absolute ConfNum8;
  UILong4Word: word absolute UILong4;
  ConfBuf11View: TByteArray43 absolute ConfBuf11;
{$F+}
{ Start the directory search. }
procedure ImportPBReadBlockPassword;
var Temp4: Temp3;
  Num7: word;
  Idx: integer absolute Num7;
  Num8: word;
  Num9: word;
  Num10: word;
  Val2: byte absolute Num10;
  Temp5: file;
  Temp6: TDataFile absolute Temp5;
  Buf2: array[1..34] of byte;
  Temp7: Temp2 absolute Buf2;
  Temp8: Temp;
  Val3: byte absolute Temp8;
  Temp9: file;
  Temp10: TDataFile absolute Temp9;
  Total: longint;
  Val4: byte;
  Val5: byte;
  Val6: byte;
  Val7: byte;
  Temp11: boolean absolute Val7;
  Val8: byte;
  Temp12: boolean absolute Val8;
  Buf3: array[1..32759] of byte absolute Temp4;
  Buf4: array[1..32759] of byte absolute Buf2;
  Buf5: array[1..32759] of byte absolute Temp8;
begin
  IrqPFlag2Value := 0;
  FileFlag15Text := 'PORTAL.CFG';
  findfirst(FileFlag15Text, 32, SearchRec(ConfBuf11View));              { Start the directory search. }
  if ((DosStatus=0) and (HelpLong2Count=10240)) then
  begin
    ConfFlag48Value := Val;
    Val := 192;
    assign(ConfBuf10View, FileFlag15Text);
    reset(ConfBuf10View, 1);
    Val := ConfFlag48Value;
    if (ioresult=0) then
    begin
      ShowErrorMessage('Importing from Portal of Power', 1);
      {$I+}seek(ConfBuf10View, 162); {$I-}
      {$I+}blockread(ConfBuf10View, FileFlag15Value, 45); {$I-}
      UserBuf37View := GetStrCase(FileFlag15Text);
      {$I+}seek(ConfBuf10View, 564); {$I-}
      {$I+}blockread(ConfBuf10View, FileFlag15Value, 41); {$I-}
      ImpoBuf6View := GetStrCase(FileFlag15Text)+'NODELIST.*';
      {$I+}seek(ConfBuf10View, 646); {$I-}
      {$I+}blockread(ConfBuf10View, FileFlag15Value, 80); {$I-}
      for ConfNum7Index := 0 to 9 do
      begin
        ImpoNumBuffer3[(ConfNum7Index + 1)].f := (FileFlag15Buffer[((ConfNum7Index * 8) + 0)] + (FileFlag15Buffer[((
  ConfNum7Index * 8) + 1)] * 256));
        ImpoFlag3Buffer[(ConfNum7Index + 1)].f := (FileFlag15Buffer[((ConfNum7Index * 8) + 2)] + (FileFlag15Buffer[((
  ConfNum7Index * 8) + 3)] * 256));
        KeysFlag12Buffer[(ConfNum7Index + 1)].f := (FileFlag15Buffer[((ConfNum7Index * 8) + 4)] + (FileFlag15Buffer[((
  ConfNum7Index * 8) + 5)] * 256));
        FidoNum6Buffer[(ConfNum7Index + 1)].f := (FileFlag15Buffer[((ConfNum7Index * 8) + 6)] + (FileFlag15Buffer[((
  ConfNum7Index * 8) + 7)] * 256));
      end;
      {$I+}seek(ConfBuf10View, 777); {$I-}
      {$I+}blockread(ConfBuf10View, FileFlag15Value, 36); {$I-}
      InfoBuf185View := FileFlag15Text;
      {$I+}seek(ConfBuf10View, 798); {$I-}
      {$I+}blockread(ConfBuf10View, FileFlag15Value, 41); {$I-}
      InfoBuf184View := FileFlag15Text;
      {$I+}seek(ConfBuf10View, 1149); {$I-}
      {$I+}blockread(ConfBuf10View, FileFlag15Value, 45); {$I-}
      UserBuf36View := GetStrCase(FileFlag15Text);
      {$I+}seek(ConfBuf10View, 3465); {$I-}
      {$I+}blockread(ConfBuf10View, FileFlag15Value, 3); {$I-}
      if (FileFlag15Value<>0) then
        InfoBuf13Value := FileFlag15Value;
      HostNum2Count := UIFlag44Value;
      HostNum2Count := (HostNum2Count * 256);
      InfoBuf13Buffer[InfoBuf13Value].f := (UIFlag43Value + HostNum2Count);
      IrqPFlag2Value := 1;
      {$I+}close(ConfBuf10View); {$I-}
    end;
  end;
  if (getenv('FD')<>'') then
  begin
    FileFlag15Text := GetStrCase(getenv('FD'))+'SETUP.FD';
    findfirst(FileFlag15Text, 32, SearchRec(ConfBuf11View));            { Start the directory search. }
    if ((DosStatus=0) and (HelpLong2Count=14699)) then
    begin
      ConfFlag48Value := Val;
      Val := 192;
      assign(ConfBuf10View, FileFlag15Text);
      reset(ConfBuf10View, 1);
      Val := ConfFlag48Value;
      if (ioresult=0) then
      begin
        ShowErrorMessage('Importing from Frontdoor', 1);
        {$I+}seek(ConfBuf10View, 476); {$I-}
        {$I+}blockread(ConfBuf10View, FileFlag15Value, 3); {$I-}
        InfoBuf13Value := UIFlag44Value;
        case FileFlag15Value of
          24:
            InfoBuf13Buffer[InfoBuf13Value].f := 2400;
          48:
            InfoBuf13Buffer[InfoBuf13Value].f := 4800;
          96:
            InfoBuf13Buffer[InfoBuf13Value].f := 9600;
          19:
            InfoBuf13Buffer[InfoBuf13Value].f := 19200;
          38:
            InfoBuf13Buffer[InfoBuf13Value].f := 38400;
        else
          InfoBuf13Buffer[InfoBuf13Value].f := 1200;
        end;
        {$I+}seek(ConfBuf10View, 9406); {$I-}
        FileFlag15Value := 0;
        repeat
          {$I+}blockread(ConfBuf10View, DialFlag34Value, 1); {$I-}
          if (DialFlag34Value<>0) then
            FileFlag15Text := FileFlag15Text+DialFlag34Ch;
        until ((DialFlag34Value=0) or (FileFlag15Value=50));
        FidoBuf12View := GetStrCase(FileFlag15Text);
        assign(Temp5, FidoBuf12Text+'PASSWORD.FD');
        reset(Temp5, 18);
        if (ioresult=0) then
        begin
          if TermUtilAssignFile2('PASSWORD.TXT', 1) then
          begin
            {$I+}writeln(DialBuf39File, #13#10'% Imported from Frontdoor '+MenuFmtReadDate+' '+MenuFmtReadTime2+#13#10);
  {$I-}
{$I+}            while (not eof(Temp5)) do{$I-}
            begin
              {$I+}read(Temp6, Val2); {$I-}
              ConfNum7Index := 1;
              while ((Buf3[(ConfNum7Index + 1)]<>0) and (ConfNum7Word<9)) do
                inc(ConfNum7Index);
              FileFlag16Text := Temp4;
              if (Idx=0) then
                FileFlag15Value := 0
              else
                FileFlag15Text := '.'+LongStr(Num7);
              {$I+}writeln(DialBuf39File, PadRight(LongStr(Num10)+':'+LongStr(Num9)+'/'+LongStr(Num8)+FileFlag15Text, 20)+
  ' '+
  copy(FileFlag16Text, 1, ConfNum7Index)); {$I-}
            end;
            {$I+}close(DialBuf39File); {$I-}
          end;
          {$I+}close(Temp5); {$I-}
        end;
        assign(Temp9, FidoBuf12Text+'MODEM'+getenv('TASK')+'.FD');
        reset(Temp9, 58);
        if (ioresult=0) then
        begin
          ConfNum7Index := 0;
{$I+}          while ((not eof(Temp9)) and (ConfNum7Word<5)) do{$I-}
          begin
            inc(ConfNum7Index);
            {$I+}read(Temp10, Val3); {$I-}
            ConfNum8Index := 1;
            while ((Buf5[ConfNum8Index]<>0) and (ConfNum8Word<4)) do
              inc(ConfNum8Index);
            FileFlag16Text := Temp8;
            UserBuf40Buffer[ConfNum7Index].f := copy(FileFlag16Text, 1, ConfNum8Index);
            ConfNum8Index := 1;
            while ((Buf4[ConfNum8Index]<>0) and (ConfNum8Word<20)) do
              inc(ConfNum8Index);
            FileFlag16Text := Temp7;
            UserBuf41Buffer[ConfNum7Index].f := copy(FileFlag16Text, 1, ConfNum8Index);
          end;
        end;
        {$I+}seek(ConfBuf10View, 9761); {$I-}
        FileFlag15Value := 0;
        repeat
          {$I+}blockread(ConfBuf10View, DialFlag34Value, 1); {$I-}
          if (DialFlag34Value<>0) then
            FileFlag15Text := FileFlag15Text+DialFlag34Ch;
        until ((DialFlag34Value=0) or (FileFlag15Value=50));
        UserBuf36View := GetStrCase(FileFlag15Text);
        {$I+}seek(ConfBuf10View, 9903); {$I-}
        FileFlag15Value := 0;
        repeat
          {$I+}blockread(ConfBuf10View, DialFlag34Value, 1); {$I-}
          if (DialFlag34Value<>0) then
            FileFlag15Text := FileFlag15Text+DialFlag34Ch;
        until ((DialFlag34Value=0) or (FileFlag15Value=50));
        ImpoBuf6View := copy(GetStrCase(FileFlag15Text)+'NODELIST.*', 1, 50);
        {$I+}seek(ConfBuf10View, 9976); {$I-}
        {$I+}blockread(ConfBuf10View, FileFlag15Value, 80); {$I-}
        for ConfNum7Index := 0 to 9 do
        begin
          ImpoNumBuffer3[(ConfNum7Index + 1)].f := (FileFlag15Buffer[((ConfNum7Index * 8) + 0)] + (FileFlag15Buffer[((
  ConfNum7Index * 8) + 1)] * 256));
          ImpoFlag3Buffer[(ConfNum7Index + 1)].f := (FileFlag15Buffer[((ConfNum7Index * 8) + 2)] + (FileFlag15Buffer[((
  ConfNum7Index * 8) + 3)] * 256));
          KeysFlag12Buffer[(ConfNum7Index + 1)].f := (FileFlag15Buffer[((ConfNum7Index * 8) + 4)] + (FileFlag15Buffer[((
  ConfNum7Index * 8) + 5)] * 256));
          FidoNum6Buffer[(ConfNum7Index + 1)].f := (FileFlag15Buffer[((ConfNum7Index * 8) + 6)] + (FileFlag15Buffer[((
  ConfNum7Index * 8) + 7)] * 256));
        end;
        {$I+}seek(ConfBuf10View, 10069); {$I-}
        FileFlag15Value := 0;
        repeat
          {$I+}blockread(ConfBuf10View, DialFlag34Value, 1); {$I-}
          if (DialFlag34Value<>0) then
            FileFlag15Text := FileFlag15Text+DialFlag34Ch;
        until ((DialFlag34Value=0) or (FileFlag15Value=30));
        InfoBuf185View := FileFlag15Text;
        {$I+}seek(ConfBuf10View, 11337); {$I-}
        FileFlag15Value := 0;
        repeat
          {$I+}blockread(ConfBuf10View, DialFlag34Value, 1); {$I-}
          if (DialFlag34Value<>0) then
            FileFlag15Text := FileFlag15Text+DialFlag34Ch;
        until ((DialFlag34Value=0) or (FileFlag15Value=40));
        InfoBuf184View := FileFlag15Text;
        {$I+}seek(ConfBuf10View, 11377); {$I-}
        FileFlag15Value := 0;
        repeat
          {$I+}blockread(ConfBuf10View, DialFlag34Value, 1); {$I-}
          if (DialFlag34Value<>0) then
            FileFlag15Text := FileFlag15Text+DialFlag34Ch;
        until ((DialFlag34Value=0) or (FileFlag15Value=20));
        UserBuf28View := FileFlag15Text;
        {$I+}seek(ConfBuf10View, 12332); {$I-}
        FileFlag15Value := 0;
        repeat
          {$I+}blockread(ConfBuf10View, DialFlag34Value, 1); {$I-}
          if (DialFlag34Value<>0) then
            FileFlag15Text := FileFlag15Text+DialFlag34Ch;
        until ((DialFlag34Value=0) or (FileFlag15Value=50));
        UIBuf8View := GetStrCase(FileFlag15Text);
        {$I+}seek(ConfBuf10View, 12392); {$I-}
        FileFlag15Value := 0;
        repeat
          {$I+}blockread(ConfBuf10View, DialFlag34Value, 1); {$I-}
          if (DialFlag34Value<>0) then
            FileFlag15Text := FileFlag15Text+DialFlag34Ch;
        until ((DialFlag34Value=0) or (FileFlag15Value=50));
        SetuFlag29View := GetStrCase(FileFlag15Text);
        {$I+}close(ConfBuf10View); {$I-}
        IrqPFlag2Value := 1;
      end;
    end;
  end;
  if (getenv('RA')<>'') then
  begin
    FileFlag15Text := GetStrCase(getenv('RA'))+'CONFIG.RA';
    findfirst(FileFlag15Text, 32, SearchRec(ConfBuf11View));            { Start the directory search. }
    if (DosStatus=0) then
    begin
      assign(ConfBuf10View, FileFlag15Text);
      ConfFlag48Value := Val;
      Val := 64;
      reset(ConfBuf10View, 1);
      Val := ConfFlag48Value;
      if (ioresult=0) then
      begin
        if (HelpLong2Count=3186) then
        begin
          ShowErrorMessage('Importing from RemoteAccess 1.11', 1);
          {$I+}seek(ConfBuf10View, 2); {$I-}
          {$I+}blockread(ConfBuf10View, FileFlag15Value, 3); {$I-}
          if (FileFlag15Value<>0) then
            InfoBuf13Value := FileFlag15Value;
          HostNum2Count := UIFlag44Value;
          HostNum2Count := (HostNum2Count * 256);
          InfoBuf13Buffer[InfoBuf13Value].f := (UIFlag43Value + HostNum2Count);
        end;
        {$I+}seek(ConfBuf10View, 934); {$I-}
        {$I+}blockread(ConfBuf10View, FileFlag15Value, 41); {$I-}
        ImpoBuf6View := GetStrCase(FileFlag15Text)+'NODELIST.*';
        {$I+}seek(ConfBuf10View, 1178); {$I-}
        {$I+}blockread(ConfBuf10View, FileFlag15Value, 80); {$I-}
        for ConfNum7Index := 0 to 9 do
        begin
          ImpoNumBuffer3[(ConfNum7Index + 1)].f := (FileFlag15Buffer[((ConfNum7Index * 8) + 0)] + (FileFlag15Buffer[((
  ConfNum7Index * 8) + 1)] * 256));
          ImpoFlag3Buffer[(ConfNum7Index + 1)].f := (FileFlag15Buffer[((ConfNum7Index * 8) + 2)] + (FileFlag15Buffer[((
  ConfNum7Index * 8) + 3)] * 256));
          KeysFlag12Buffer[(ConfNum7Index + 1)].f := (FileFlag15Buffer[((ConfNum7Index * 8) + 4)] + (FileFlag15Buffer[((
  ConfNum7Index * 8) + 5)] * 256));
          FidoNum6Buffer[(ConfNum7Index + 1)].f := (FileFlag15Buffer[((ConfNum7Index * 8) + 6)] + (FileFlag15Buffer[((
  ConfNum7Index * 8) + 7)] * 256));
        end;
        {$I+}seek(ConfBuf10View, 1374); {$I-}
        {$I+}blockread(ConfBuf10View, FileFlag15Value, 36); {$I-}
        InfoBuf185View := FileFlag15Text;
        IrqPFlag2Value := 1;
        {$I+}seek(ConfBuf10View, 2503); {$I-}
        {$I+}blockread(ConfBuf10View, FileFlag15Value, 41); {$I-}
        InfoBuf184View := FileFlag15Text;
        {$I+}close(ConfBuf10View); {$I-}
      end;
      if (HelpLong2Count=6331) then
      begin
        ShowErrorMessage('Importing from RemoteAccess 2.0x', 1);
        assign(ConfBuf10View, GetStrCase(getenv('RA'))+'MODEM.RA');
        ConfFlag48Value := Val;
        Val := 64;
        reset(ConfBuf10View, 1);
        Val := ConfFlag48Value;
        if (ioresult=0) then
        begin
          {$I+}blockread(ConfBuf10View, FileFlag15Value, 12); {$I-}
          InfoBuf13Value := FileFlag15Value;
          InfoBuf13Buffer[InfoBuf13Value].f := (ImpoFlag5Value + (ImpoNum2Count * 256));
          {$I+}close(ConfBuf10View); {$I-}
        end;
      end;
    end;
  end;
  if (getenv('SBBS')<>'') then
  begin
    FileFlag15Text := GetStrCase(getenv('SBBS'))+'CONFIG.BBS';
    findfirst(FileFlag15Text, 32, SearchRec(ConfBuf11View));            { Start the directory search. }
    if ((DosStatus=0) and (HelpLong2Count=9711)) then
    begin
      assign(ConfBuf10View, FileFlag15Text);
      ConfFlag48Value := Val;
      Val := 64;
      reset(ConfBuf10View, 1);
      Val := ConfFlag48Value;
      if (ioresult=0) then
      begin
        ShowErrorMessage('Importing from SuperBBS', 1);
        {$I+}blockread(ConfBuf10View, FileFlag15Value, 4); {$I-}
        if (FileFlag15Value<>0) then
          InfoBuf13Value := FileFlag15Value;
        HostNum2Count := ImpoFlag4Value;
        HostNum2Count := (HostNum2Count * 256);
        InfoBuf13Buffer[InfoBuf13Value].f := (UIFlag44Value + HostNum2Count);
        {$I+}seek(ConfBuf10View, 766); {$I-}
        {$I+}blockread(ConfBuf10View, FileFlag15Value, 36); {$I-}
        InfoBuf185View := FileFlag15Text;
        IrqPFlag2Value := 1;
        {$I+}close(ConfBuf10View); {$I-}
        assign(ConfBuf10View, GetStrCase(getenv('SBBS'))+'SCONFIG.BBS');
        ConfFlag48Value := Val;
        Val := 64;
        reset(ConfBuf10View, 1);
        Val := ConfFlag48Value;
        if (ioresult=0) then
        begin
          seek(ConfBuf10View, 2250);
          blockread(ConfBuf10View, FileFlag15Value, 41);                { Read the next block. }
          InfoBuf184View := FileFlag15Text;
          seek(ConfBuf10View, 2547);
          blockread(ConfBuf10View, FileFlag15Value, 41);
          ImpoBuf6View := GetStrCase(FileFlag15Text)+'NODELIST.*';
          close(ConfBuf10View);
          UINum17Index := ioresult;
        end;
      end;
    end;
  end;
  InfoFlag169Value := 0;
  findfirst('BINKLEY.CFG', 32, SearchRec(ConfBuf11View));
  if (DosStatus=0) then
  begin
    InfoFlag169Value := 1;
    assign(DialBuf39File, 'BINKLEY.CFG');
  end
  else
  begin
    if (getenv('BINKLEY')<>'') then
    begin
      findfirst(GetStrCase(getenv('BINKLEY'))+'BINKLEY.CFG', 32, SearchRec(ConfBuf11View));
      if (DosStatus=0) then
      begin
        InfoFlag169Value := 1;
        assign(DialBuf39File, GetStrCase(getenv('BINKLEY'))+'BINKLEY.CFG');
      end;
    end
    else
    begin
      if (getenv('BT')<>'') then
      begin
        findfirst(GetStrCase(getenv('BT'))+'BINKLEY.CFG', 32, SearchRec(ConfBuf11View));
        if (DosStatus=0) then
        begin
          InfoFlag169Value := 1;
          assign(DialBuf39File, GetStrCase(getenv('BT'))+'BINKLEY.CFG');
        end;
      end;
    end;
  end;
  if (InfoFlag169Value<>0) then
  begin
    reset(DialBuf39File);
    if (ioresult=0) then
    begin
      ShowErrorMessage('Importing from BinkleyTerm', 1);
      ConfNum8Index := 0;
{$I+}      while (not eof(DialBuf39File)) do{$I-}
      begin
        {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
        if ((FileFlag15Value<>0) and (UIFlag43Value<>59)) then
        begin
          FileFlag16Text := UpperText(FileFlag15Text);
          if (WordAt(FileFlag16Text, 1)='PORT') then
            InfoBuf13Value := StrUtilParseNumber(WordAt(FileFlag16Text, 2))
          else
          begin
            if (WordAt(FileFlag16Text, 1)='BAUD') then
              InfoBuf13Buffer[InfoBuf13Value].f := StrUtilParseNumber(WordAt(FileFlag16Text, 2))
            else
            begin
              if (WordAt(FileFlag16Text, 1)='SYSTEM') then
                InfoBuf184View := copy(StrUtilCopyText6(FileFlag15Text, 7), 1, 41)
              else
              begin
                if (WordAt(FileFlag16Text, 1)='SYSOP') then
                begin
                  InfoBuf185View := copy(StrUtilCopyText6(FileFlag15Text, 7), 1, 31);
                  IrqPFlag2Value := 1;
                end
                else
                begin
                  if (WordAt(FileFlag16Text, 1)='NETFILE') then
                    UserBuf36View := copy(WordAt(FileFlag16Text, 2), 1, 45)
                  else
                  begin
                    if (WordAt(FileFlag16Text, 1)='HOLD') then
                      UserBuf37View := copy(GetStrCase(WordAt(FileFlag16Text, 2)), 1, 45)
                    else
                    begin
                      if (WordAt(FileFlag16Text, 1)='NODELIST') then
                        ImpoBuf6View := copy(GetStrCase(WordAt(FileFlag16Text, 2))+'NODELIST.*', 1, 45)
                      else
                      begin
                        if (WordAt(FileFlag16Text, 1)='BOSSPHONE') then
                          FidoBuf6View := copy(WordAt(FileFlag16Text, 2), 1, 25)
                        else
                        begin
                          if (WordAt(FileFlag16Text, 1)='BOSSPWD') then
                            ImpoBuf5View := copy(WordAt(FileFlag16Text, 2), 1, 8)
                          else
                          begin
                            if (WordAt(FileFlag16Text, 1)='BOSS') then
                              InfoBuf195View := copy(WordAt(FileFlag16Text, 2), 1, 16)
                            else
                            begin
                              if (WordAt(FileFlag16Text, 1)='INIT') then
                              begin
                                ImpoFlagView := copy(WordAt(FileFlag16Text, 2), 1, 50);
                                if (ImpoBufValue=124) then
                                  delete(ImpoFlagText, 1, 1);
                              end
                              else
                              begin
                                if (WordAt(FileFlag16Text, 1)='PREFIX') then
                                begin
                                  ImpoFlag2View := copy(WordAt(FileFlag16Text, 2), 1, 30);
                                  if (ImpoBuf2Value=124) then
                                    delete(ImpoFlag2Text, 1, 1);
                                end
                                else
                                begin
                                  if ((WordAt(FileFlag16Text, 1)='ADDRESS') and (ConfNum8Word<10)) then
                                  begin
                                    inc(ConfNum8Index);
                                    TermUtilClearBuffer2(WordAt(FileFlag16Text, 2), ImpoNumBuffer2[ConfNum8Index].f);
                                  end;
                                end;
                              end;
                            end;
                          end;
                        end;
                      end;
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
      close(DialBuf39File);
    end;
  end;
  InfoFlag169Value := 0;
  findfirst('GOLDED.CFG', 32, SearchRec(ConfBuf11View));                { Start the directory search. }
  if (DosStatus=0) then
  begin
    InfoFlag169Value := 1;
    assign(DialBuf39File, 'GOLDED.CFG');
  end
  else
  begin
    if (getenv('GOLDED')<>'') then
    begin
      findfirst(GetStrCase(getenv('GOLDED'))+'GOLDED.CFG', 32, SearchRec(ConfBuf11View));
      if (DosStatus=0) then
      begin
        InfoFlag169Value := 1;
        assign(DialBuf39File, GetStrCase(getenv('GOLDED'))+'GOLDED.CFG');
      end;
    end;
  end;
  if (InfoFlag169Value<>0) then
  begin
    reset(DialBuf39File);
    if (ioresult=0) then
    begin
      ShowErrorMessage('Importing from Golded', 1);
      ConfNum7Index := 1;
      ConfNum8Index := 0;
      UILong4Index := 0;
      InfoBuf213Value := 0;
{$I+}      while (not eof(DialBuf39File)) do{$I-}
      begin
        {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
        if ((FileFlag15Value<>0) and (UIFlag43Value<>59)) then
        begin
          FileFlag16Text := UpperText(FileFlag15Text);
          if ((WordAt(FileFlag16Text, 1)='USERNAME') and (UILong4Word<10)) then
          begin
            inc(UILong4Index);
            UserBuf24Buffer3[UILong4Index].f := copy(StrUtilCopyText6(FileFlag15Text, 9), 1, 31);
            IrqPFlag2Value := 1;
          end
          else
          begin
            if (((WordAt(FileFlag16Text, 1)='ADDRESS') or (WordAt(FileFlag16Text, 1)='AKA')) and (ConfNum8Word<10)) then
            begin
              inc(ConfNum8Index);
              TermUtilClearBuffer2(WordAt(FileFlag16Text, 2), ImpoNumBuffer2[ConfNum8Index].f);
            end
            else
            begin
              if (WordAt(FileFlag16Text, 1)='NODEPATH') then
                InfoBuf213View := GetStrCase(WordAt(FileFlag16Text, 2))
              else
              begin
                if ((WordAt(FileFlag16Text, 1)='NODELIST') and (ConfNum7Word<3)) then
                begin
                  inc(ConfNum7Index);
                  InfoFlag170View := ZeroPad(StrUtilParseNumber(StrCaseCopyText2(WordAt(FileFlag16Text, 2))), 3);
                  if ((ImpoFlag6Value in [48..57]) and ((ImpoFlag7Value in [48..57]) and (ImpoBuf8Value in [48..57])))
  then
                    UserBuf37Buffer[ConfNum7Index] := copy(InfoBuf213Text+StrCaseCopyText4(WordAt(FileFlag16Text, 2))+
  '.*', 1, 45)
                  else
                    UserBuf37Buffer[ConfNum7Index] := copy(InfoBuf213Text+WordAt(FileFlag16Text, 2), 1, 45);
                end;
              end;
            end;
          end;
        end;
      end;
      close(DialBuf39File);
    end;
  end;
  assign(DialBuf39File, 'TELIX.CNF');
  reset(DialBuf39File);
  if (ioresult=0) then
  begin
    Total := 0;
    Val4 := 0;
    Val5 := 0;
    Val6 := 32;
    Val7 := 0;
    Val8 := 1;
    ShowErrorMessage('Importing from Telix', 1);
    ConfNum7Index := 1;
    ConfNum8Index := 0;
    UILong4Index := 0;
    InfoBuf213Value := 0;
{$I+}    while (not eof(DialBuf39File)) do{$I-}
    begin
      {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
      if ((FileFlag15Value<>0) and (UIFlag43Value<>59)) then
      begin
        FileFlag16Text := UpperText(copy(FileFlag15Text, 1, (pos('=', FileFlag15Text) - 1)));
        if (FileFlag16Text='MINIT') then
          ImpoFlagView := copy(FileFlag15Text, 8, (FileFlag15Value - 8))
        else
        begin
          if (FileFlag16Text='MHANG') then
            ModeBuf22View := copy(FileFlag15Text, 8, (FileFlag15Value - 8))
          else
          begin
            if (FileFlag16Text='DPREF') then
              ImpoFlag2View := copy(FileFlag15Text, 8, (FileFlag15Value - 8))
            else
            begin
              if (FileFlag16Text='DPREF2') then
                ImpoBuf3View := copy(FileFlag15Text, 9, (FileFlag15Value - 9))
              else
              begin
                if (FileFlag16Text='DPREF3') then
                  ImpoBuf4View := copy(FileFlag15Text, 9, (FileFlag15Value - 9))
                else
                begin
                  if (FileFlag16Text='CONNECT') then
                    ModeBuf15View := copy(FileFlag15Text, 10, (FileFlag15Value - 10))
                  else
                  begin
                    if (FileFlag16Text='BUSY1') then
                      InfoBuf48View := copy(FileFlag15Text, 8, (FileFlag15Value - 8))
                    else
                    begin
                      if (FileFlag16Text='BUSY2') then
                        InfoBuf49View := copy(FileFlag15Text, 8, (FileFlag15Value - 8))
                      else
                      begin
                        if (FileFlag16Text='BUSY3') then
                          InfoBuf50View := copy(FileFlag15Text, 8, (FileFlag15Value - 8))
                        else
                        begin
                          if (FileFlag16Text='BUSY4') then
                            InfoBuf51View := copy(FileFlag15Text, 8, (FileFlag15Value - 8))
                          else
                          begin
                            if (FileFlag16Text='PORT') then
                            begin
                              InfoBuf13Value := StrUtilParseNumber(copy(FileFlag15Text, 6, 1));
                              if (InfoBuf13Value=0) then
                                InfoBuf13Value := 1;
                            end
                            else
                            begin
                              if (FileFlag16Text='BAUD') then
                                Total := (StrUtilParseNumber(copy(FileFlag15Text, 6, 6)) * 10)
                              else
                              begin
                                if (FileFlag16Text='DATA') then
                                  Val4 := StrUtilParseNumber(copy(FileFlag15Text, 6, 1))
                                else
                                begin
                                  if (FileFlag16Text='STOP') then
                                    Val5 := StrUtilParseNumber(copy(FileFlag15Text, 6, 1))
                                  else
                                  begin
                                    if (FileFlag16Text='PARITY') then
                                      Val6 := ImpoBuf7Value
                                    else
                                    begin
                                      if (FileFlag16Text='XONXOFF') then
                                      begin
                                        FileFlag16Text := UpperText(copy(FileFlag15Text, 9, 3));
                                        Temp11 := (FileFlag16Text='ON');
                                      end
                                      else
                                      begin
                                        if (FileFlag16Text='CTSRTS') then
                                        begin
                                          FileFlag16Text := UpperText(copy(FileFlag15Text, 8, 3));
                                          Temp12 := (FileFlag16Text='ON');
                                        end
                                        else
                                        begin
                                          if (FileFlag16Text='DTRHANG') then
                                          begin
                                            FileFlag16Text := UpperText(copy(FileFlag15Text, 9, 3));
                                            InfoFlag169Flag := (FileFlag16Text='ON');
                                            if (InfoFlag169Value=0) then
                                              DialFlag30Value := 0;
                                          end;
                                        end;
                                      end;
                                    end;
                                  end;
                                end;
                              end;
                            end;
                          end;
                        end;
                      end;
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
    if (Total<>0) then
      InfoBuf13Buffer[InfoBuf13Value].f := Total;
    if (Val4<>0) then
      ConfFlag40Buffer[InfoBuf13Value].f := Val4;
    if (Val5<>0) then
      ConfNum4Buffer[InfoBuf13Value].f := Val5;
    if (Val6<>32) then
      ConfFlag41Buffer[InfoBuf13Value].f := Val6;
    InfoFlag18Buffer[InfoBuf13Value].f := Val8;
    InfoFlag17Buffer[InfoBuf13Value].f := Val7;
    close(DialBuf39File);
  end;
  if (IrqPFlag2Value<>0) then
    TimeTermUtil('Hello '+WordAt(InfoBuf185Text, 1)+' do you like intelligent programs', 30, 1);
end;
{ Window for WOOOUUWW. }
procedure ShowImportPB;
begin
  FileFlag15Text := UpperText(InfoBuf185Text);
  ConfNum7Index := 0;
  if (pos(GetStrUtil14('˜¨V.jäm›'#5'\', 5132, (-1161937506)), FileFlag15Text)<>0) then
    ConfNum7Index := 1
  else
  begin
    if (pos(GetStrUtil14('¢kï'#10'ŒùBN[Á', 37154, (-1161940053)), FileFlag15Text)<>0) then
      ConfNum7Index := 2
    else
    begin
      if (pos(GetStrUtil14('∞q—-…¢û]*Ö?Òø±', 44759, (-1161950240)), FileFlag15Text)<>0) then
        ConfNum7Index := 3
      else
      begin
        if (pos(GetStrUtil14('®'#20#8']9ä8Mπ'#17'j', 85795, (-1161937621)), FileFlag15Text)<>0) then
          ConfNum7Index := 4
        else
        begin
          if (pos(GetStrUtil14('Ÿ¢Do'#255'fnâñ<J?ê≥F', 49650, (-1161951061)), FileFlag15Text)<>0) then
            ConfNum7Index := 5;
        end;
      end;
    end;
  end;
  if (ConfNum7Index<>0) then
  begin
    OpenWindow((CentreColValue - 28), 6, (CentreColValue + 28), 13, HelpFlag2Value, HelpFlag2Value, 3, 1, (HelpFlag2Value
  or 128), ' WOOOUUWW ');
    MainFlag18Value := HelpFlag3Value;
    WriteAt(5, 3, 'You are listed here as the author of');
    case ConfNum7Index of
      1:
        FileFlag15Text := GetStrUtil14(''''#8'æià≠Wéh∫', 39784, (-1161950040));
      2:
        FileFlag15Text := GetStrUtil14('ú'#21'1.·', 69467, (-1161943652));
      3:
        FileFlag15Text := GetStrUtil14(#21'îE„Ù;', 7554, (-1161938522));
      4:
        FileFlag15Text := GetStrUtil14('∞¯¡Ø'#14#0'≥â', 27804, (-1161940061));
      5:
        FileFlag15Text := GetStrUtil14('x'#25'≠j+I5', 82227, (-1161936943));
    end;
    WriteAt(43, 3, FileFlag15Text);
    WriteAt(5, 4, 'Hope that you will find Terminate interesting');
    ReadKeyCode;
    LastKeyIndex := 0;
    CloseWindow;
  end;
end;
end.
