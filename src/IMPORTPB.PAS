{ Import: Portal of Power, RemoteAccess, BinkleyTerm, Telix. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit ImportPB;
interface
uses TTypes;
procedure ImportPBReadBlockPassword;
procedure ShowImportPB2;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermUtil, KeyInput, Windows, MenuFmt, StrUtil, StrCase;
var
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  Slot27: byte absolute FileMode;
  Slot32: array[0..1] of record v: byte; f: array[1..3] of byte end absolute InfoFlag24;
  Slot9: array[0..1] of record v: longint; f: array[1..52] of byte end absolute ImpoFlag;
  Slot10: array[0..1] of record v: byte; f: array[1..55] of byte end absolute ConfFlag29;
  Slot11: array[0..1] of record v: byte; f: array[1..55] of byte end absolute ConfFlag30;
  Slot12: array[0..1] of record v: byte; f: array[1..55] of byte end absolute ConfBuf6;
  Slot41: array[0..1] of record v: byte; f: array[1..55] of byte end absolute InfoFlag26;
  Slot42: array[0..1] of record v: byte; f: array[1..55] of byte end absolute InfoFlag27;
  InfoFlag44View: TStr50 absolute InfoFlag44;
  ImpoFlag3View: TStr30 absolute ImpoFlag3;
  FileFlag19View: TStr46 absolute FileFlag19;
  Slot43: array[0..1] of record v: TStr30; f: array[1..159] of byte end absolute UserBuf5;
  InfoBuf11View: TStr40 absolute InfoBuf11;
  InfoFlag78View: TStr40 absolute InfoFlag78;
  Slot44: array[0..1] of record v: word; f: array[1..188] of byte end absolute ImpoBuf;
  ImpoBufBuffer: array[0..1] of TByteArray190 absolute ImpoBuf;
  Slot45: array[0..1] of record v: word; f: array[1..188] of byte end absolute ImpoFlag5;
  Slot46: array[0..1] of record v: word; f: array[1..188] of byte end absolute KeysFlag18;
  Slot47: array[0..1] of record v: word; f: array[1..188] of byte end absolute FidoBuf3;
  NodeAreaBuffer: array[0..1] of TStr45 absolute NodeArea;
  Slot48: array[0..1] of record v: TStr4; f: array[1..21] of byte end absolute UserBuf16;
  Slot49: array[0..1] of record v: TStr20; f: array[1..5] of byte end absolute UserBuf17;
  ImpoFlag7Buffer: array[0..1] of byte absolute ImpoFlag7;
  ImpoFlag7Text: string absolute ImpoFlag7;
  ImpoFlag11Count: longint absolute ImpoFlag11;
  UIFlag45Text: string absolute UIFlag45;
  InfoArea191Value: byte absolute InfoArea191;
  InfoFlag90View: TStr79 absolute InfoFlag90;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Start the directory search. }
procedure ImportPBReadBlockPassword;
var
  Buf190: array[1..10] of byte;
  Temp: TCharArray9 absolute Buf190;
  Val: byte;
  Buf191: array[0..1] of byte absolute Val;
  Val2: byte;
  Num6: word absolute Val2;
  Buf192: array[1..2] of byte;
  Num7: word absolute Buf192;
  Buf193: array[1..2] of byte;
  Num8: word absolute Buf193;
  Buf194: array[1..2] of byte;
  Val3: byte absolute Buf194;
  Num9: word absolute Buf194;
  Buf195: array[1..128] of byte;
  Temp2: file absolute Buf195;
  Temp3: FByte absolute Buf195;
  Buf196: array[1..34] of byte;
  Temp4: TCharArray32 absolute Buf196;
  Val4: byte;
  Buf197: array[0..1] of byte absolute Val4;
  Buf198: array[1..23] of byte;
  Val5: byte absolute Buf198;
  Temp5: TCharArray24 absolute Buf198;
  Val6: byte;
  Buf199: array[0..1] of byte absolute Val6;
  Buf200: array[1..127] of byte;
  Temp6: file absolute Buf200;
  Temp7: FByte absolute Buf200;
  Buf201: array[1..4] of byte;
  Total8: longint absolute Buf201;
  Val7: byte;
  Val8: byte absolute Val7;
  Val9: byte;
  Val10: byte absolute Val9;
  Val11: byte;
  Val12: byte absolute Val11;
  Val13: byte;
  Val14: byte absolute Val13;
  Val15: byte;
  Val16: byte absolute Val15;
begin
  FileFlag33 := 0;
  ImpoFlag7Text := 'PORTAL.CFG';
  findfirst(ImpoFlag7Text, 32, SearchRec(ConfBuf9View));                { Start the directory search. }
  if (DosStatus=0) and (HostTotal=10240) then begin
    PhonFlag40 := Slot27;
    Slot27 := 192;
    assign(ImpoArea5, ImpoFlag7Text);
    reset(ImpoArea5, 1);
    Slot27 := PhonFlag40;
    if ioresult=0 then begin
      ShowErrorMessage('Importing from Portal of Power', 1);
      {$I+}seek(ImpoArea5, 162); {$I-}
      {$I+}blockread(ImpoArea5, ImpoFlag7Text, 45); {$I-}
      NodeArea := GetStrCase(ImpoFlag7Text);
      {$I+}seek(ImpoArea5, 564); {$I-}
      {$I+}blockread(ImpoArea5, ImpoFlag7Text, 41); {$I-}
      ImpoArea4 := GetStrCase(ImpoFlag7Text)+'NODELIST.*';
      {$I+}seek(ImpoArea5, 646); {$I-}
      {$I+}blockread(ImpoArea5, ImpoFlag7Text, 80); {$I-}
      for FileNum19 := 0 to 9 do begin
        Slot44[FileNum19 + 1].v := (ImpoFlag7Buffer[(FileNum19 * 8) + 0]) + ((ImpoFlag7Buffer[(FileNum19 * 8) + 1]) *
  256);
        Slot45[FileNum19 + 1].v := (ImpoFlag7Buffer[(FileNum19 * 8) + 2]) + ((ImpoFlag7Buffer[(FileNum19 * 8) + 3]) *
  256);
        Slot46[FileNum19 + 1].v := (ImpoFlag7Buffer[(FileNum19 * 8) + 4]) + ((ImpoFlag7Buffer[(FileNum19 * 8) + 5]) *
  256);
        Slot47[FileNum19 + 1].v := (ImpoFlag7Buffer[(FileNum19 * 8) + 6]) + ((ImpoFlag7Buffer[(FileNum19 * 8) + 7]) *
  256);
      end;
      {$I+}seek(ImpoArea5, 777); {$I-}
      {$I+}blockread(ImpoArea5, ImpoFlag7Text, 36); {$I-}
      InfoArea170 := ImpoFlag7Text;
      {$I+}seek(ImpoArea5, 798); {$I-}
      {$I+}blockread(ImpoArea5, ImpoFlag7Text, 41); {$I-}
      InfoBuf11View := ImpoFlag7Text;
      {$I+}seek(ImpoArea5, 1149); {$I-}
      {$I+}blockread(ImpoArea5, ImpoFlag7Text, 45); {$I-}
      UserArea15 := GetStrCase(ImpoFlag7Text);
      {$I+}seek(ImpoArea5, 3465); {$I-}
      {$I+}blockread(ImpoArea5, ImpoFlag7Text, 3); {$I-}
      if ImpoFlag7<>0 then begin
        ImpoFlag := ImpoFlag7;
      end;
      CallTotal3 := ImpoFlag8;
      CallTotal3 := CallTotal3 * 256;
      Slot9[ImpoFlag].v := FidoFlag24 + CallTotal3;
      FileFlag33 := 1;
      {$I+}close(ImpoArea5); {$I-}
    end;
  end;
  if getenv('FD')<>'' then begin
    ImpoFlag7Text := GetStrCase(getenv('FD'))+'SETUP.FD';
    findfirst(ImpoFlag7Text, 32, SearchRec(ConfBuf9View));              { Start the directory search. }
    if (DosStatus=0) and (HostTotal=14699) then begin
      PhonFlag40 := Slot27;
      Slot27 := 192;
      assign(ImpoArea5, ImpoFlag7Text);
      reset(ImpoArea5, 1);
      Slot27 := PhonFlag40;
      if ioresult=0 then begin
        ShowErrorMessage('Importing from Frontdoor', 1);
        {$I+}seek(ImpoArea5, 476); {$I-}
        {$I+}blockread(ImpoArea5, ImpoFlag7Text, 3); {$I-}
        ImpoFlag := ImpoFlag8;
        case ImpoFlag7 of
          24: begin
            Slot9[ImpoFlag].v := 2400;
          end;
          48: begin
            Slot9[ImpoFlag].v := 4800;
          end;
          96: begin
            Slot9[ImpoFlag].v := 9600;
          end;
          19: begin
            Slot9[ImpoFlag].v := 19200;
          end;
          38: begin
            Slot9[ImpoFlag].v := 38400;
          end;
          else begin
            Slot9[ImpoFlag].v := 1200;
          end;
        end;
        {$I+}seek(ImpoArea5, 9406); {$I-}
        ImpoFlag7 := 0;
        repeat
          {$I+}blockread(ImpoArea5, ImpoFlag6, 1); {$I-}
          if ImpoFlag6<>0 then begin
            ImpoFlag7Text := ImpoFlag7Text+chr(ImpoFlag6);
          end;
        until (ImpoFlag6=0) or (ImpoFlag7=50);
        NodeArea2 := GetStrCase(ImpoFlag7Text);
        assign(Temp2, NodeArea2+'PASSWORD.FD');
        reset(Temp2, 18);
        if ioresult=0 then begin
          if TermUtilAssignFile2('PASSWORD.TXT', 1)<>0 then begin
            {$I+}writeln(FidoStream, #13#10'% Imported from Frontdoor '+MenuFmtReadDate+' '+MenuFmtReadTime2+#13#10);
  {$I-}
            {$I+}while (byte(eof(Temp2)))=0 do begin{$I-}
              {$I+}read(Temp3, Val3); {$I-}
              FileNum19 := 1;
              while ((Buf191[FileNum19 + 1])<>0) and (FileNum19<9) do begin
                inc(FileNum19);
              end;
              UIFlag45Text := Temp;
              if Num6=0 then begin
                ImpoFlag7 := 0;
              end else begin
                ImpoFlag7Text := '.'+LongStr(Num6);
              end;
              {$I+}writeln(FidoStream, PadRight(LongStr(Num9)+':'+LongStr(Num8)+'/'+LongStr(Num7)+
ImpoFlag7Text, 20)+' '+copy(UIFlag45Text, 1, FileNum19)); {$I-}
            end;
            {$I+}close(FidoStream); {$I-}
          end;
          {$I+}close(Temp2); {$I-}
        end;
        assign(Temp6, NodeArea2+'MODEM'+getenv('TASK')+'.FD');
        reset(Temp6, 58);
        if ioresult=0 then begin
          FileNum19 := 0;
          {$I+}while ((byte(eof(Temp6)))=0) and (FileNum19<5) do begin{$I-}
            {$I+}inc(FileNum19); {$I-}
            {$I+}read(Temp7, Val5); {$I-}
            SetuNum5 := 1;
            while (Buf199[SetuNum5]<>0) and (SetuNum5<4) do begin
              inc(SetuNum5);
            end;
            UIFlag45Text := Temp5;
            Slot48[FileNum19].v := copy(UIFlag45Text, 1, SetuNum5);
            SetuNum5 := 1;
            while (Buf197[SetuNum5]<>0) and (SetuNum5<20) do begin
              inc(SetuNum5);
            end;
            UIFlag45Text := Temp4;
            Slot49[FileNum19].v := copy(UIFlag45Text, 1, SetuNum5);
          end;
        end;
        {$I+}seek(ImpoArea5, 9761); {$I-}
        ImpoFlag7 := 0;
        repeat
          {$I+}blockread(ImpoArea5, ImpoFlag6, 1); {$I-}
          if ImpoFlag6<>0 then begin
            ImpoFlag7Text := ImpoFlag7Text+chr(ImpoFlag6);
          end;
        until (ImpoFlag6=0) or (ImpoFlag7=50);
        UserArea15 := GetStrCase(ImpoFlag7Text);
        {$I+}seek(ImpoArea5, 9903); {$I-}
        ImpoFlag7 := 0;
        repeat
          {$I+}blockread(ImpoArea5, ImpoFlag6, 1); {$I-}
          if ImpoFlag6<>0 then begin
            ImpoFlag7Text := ImpoFlag7Text+chr(ImpoFlag6);
          end;
        until (ImpoFlag6=0) or (ImpoFlag7=50);
        ImpoArea4 := copy(GetStrCase(ImpoFlag7Text)+'NODELIST.*', 1, 50);
        {$I+}seek(ImpoArea5, 9976); {$I-}
        {$I+}blockread(ImpoArea5, ImpoFlag7Text, 80); {$I-}
        for FileNum19 := 0 to 9 do begin
          Slot44[FileNum19 + 1].v := (ImpoFlag7Buffer[(FileNum19 * 8) + 0]) + ((ImpoFlag7Buffer[(FileNum19 * 8) + 1]) *
  256);
          Slot45[FileNum19 + 1].v := (ImpoFlag7Buffer[(FileNum19 * 8) + 2]) + ((ImpoFlag7Buffer[(FileNum19 * 8) + 3]) *
  256);
          Slot46[FileNum19 + 1].v := (ImpoFlag7Buffer[(FileNum19 * 8) + 4]) + ((ImpoFlag7Buffer[(FileNum19 * 8) + 5]) *
  256);
          Slot47[FileNum19 + 1].v := (ImpoFlag7Buffer[(FileNum19 * 8) + 6]) + ((ImpoFlag7Buffer[(FileNum19 * 8) + 7]) *
  256);
        end;
        {$I+}seek(ImpoArea5, 10069); {$I-}
        ImpoFlag7 := 0;
        repeat
          {$I+}blockread(ImpoArea5, ImpoFlag6, 1); {$I-}
          if ImpoFlag6<>0 then begin
            ImpoFlag7Text := ImpoFlag7Text+chr(ImpoFlag6);
          end;
        until (ImpoFlag6=0) or (ImpoFlag7=30);
        InfoArea170 := ImpoFlag7Text;
        {$I+}seek(ImpoArea5, 11337); {$I-}
        ImpoFlag7 := 0;
        repeat
          {$I+}blockread(ImpoArea5, ImpoFlag6, 1); {$I-}
          if ImpoFlag6<>0 then begin
            ImpoFlag7Text := ImpoFlag7Text+chr(ImpoFlag6);
          end;
        until (ImpoFlag6=0) or (ImpoFlag7=40);
        InfoBuf11View := ImpoFlag7Text;
        {$I+}seek(ImpoArea5, 11377); {$I-}
        ImpoFlag7 := 0;
        repeat
          {$I+}blockread(ImpoArea5, ImpoFlag6, 1); {$I-}
          if ImpoFlag6<>0 then begin
            ImpoFlag7Text := ImpoFlag7Text+chr(ImpoFlag6);
          end;
        until (ImpoFlag6=0) or (ImpoFlag7=20);
        InfoFlag78View := copy(ImpoFlag7Text, 1, 41);
        {$I+}seek(ImpoArea5, 12332); {$I-}
        ImpoFlag7 := 0;
        repeat
          {$I+}blockread(ImpoArea5, ImpoFlag6, 1); {$I-}
          if ImpoFlag6<>0 then begin
            ImpoFlag7Text := ImpoFlag7Text+chr(ImpoFlag6);
          end;
        until (ImpoFlag6=0) or (ImpoFlag7=50);
        ModeArea13 := GetStrCase(ImpoFlag7Text);
        {$I+}seek(ImpoArea5, 12392); {$I-}
        ImpoFlag7 := 0;
        repeat
          {$I+}blockread(ImpoArea5, ImpoFlag6, 1); {$I-}
          if ImpoFlag6<>0 then begin
            ImpoFlag7Text := ImpoFlag7Text+chr(ImpoFlag6);
          end;
        until (ImpoFlag6=0) or (ImpoFlag7=50);
        FileFlag19View := GetStrCase(ImpoFlag7Text);
        {$I+}close(ImpoArea5); {$I-}
        FileFlag33 := 1;
      end;
    end;
  end;
  if getenv('RA')<>'' then begin
    ImpoFlag7Text := GetStrCase(getenv('RA'))+'CONFIG.RA';
    findfirst(ImpoFlag7Text, 32, SearchRec(ConfBuf9View));              { Start the directory search. }
    if DosStatus=0 then begin
      assign(ImpoArea5, ImpoFlag7Text);
      PhonFlag40 := Slot27;
      Slot27 := 64;
      reset(ImpoArea5, 1);
      Slot27 := PhonFlag40;
      if ioresult=0 then begin
        if HostTotal=3186 then begin
          ShowErrorMessage('Importing from RemoteAccess 1.11', 1);
          {$I+}seek(ImpoArea5, 2); {$I-}
          {$I+}blockread(ImpoArea5, ImpoFlag7Text, 3); {$I-}
          if ImpoFlag7<>0 then begin
            ImpoFlag := ImpoFlag7;
          end;
          CallTotal3 := ImpoFlag8;
          CallTotal3 := CallTotal3 * 256;
          Slot9[ImpoFlag].v := FidoFlag24 + CallTotal3;
        end;
        {$I+}seek(ImpoArea5, 934); {$I-}
        {$I+}blockread(ImpoArea5, ImpoFlag7Text, 41); {$I-}
        ImpoArea4 := GetStrCase(ImpoFlag7Text)+'NODELIST.*';
        {$I+}seek(ImpoArea5, 1178); {$I-}
        {$I+}blockread(ImpoArea5, ImpoFlag7Text, 80); {$I-}
        for FileNum19 := 0 to 9 do begin
          Slot44[FileNum19 + 1].v := (ImpoFlag7Buffer[(FileNum19 * 8) + 0]) + ((ImpoFlag7Buffer[(FileNum19 * 8) + 1]) *
  256);
          Slot45[FileNum19 + 1].v := (ImpoFlag7Buffer[(FileNum19 * 8) + 2]) + ((ImpoFlag7Buffer[(FileNum19 * 8) + 3]) *
  256);
          Slot46[FileNum19 + 1].v := (ImpoFlag7Buffer[(FileNum19 * 8) + 4]) + ((ImpoFlag7Buffer[(FileNum19 * 8) + 5]) *
  256);
          Slot47[FileNum19 + 1].v := (ImpoFlag7Buffer[(FileNum19 * 8) + 6]) + ((ImpoFlag7Buffer[(FileNum19 * 8) + 7]) *
  256);
        end;
        {$I+}seek(ImpoArea5, 1374); {$I-}
        {$I+}blockread(ImpoArea5, ImpoFlag7Text, 36); {$I-}
        InfoArea170 := ImpoFlag7Text;
        FileFlag33 := 1;
        {$I+}seek(ImpoArea5, 2503); {$I-}
        {$I+}blockread(ImpoArea5, ImpoFlag7Text, 41); {$I-}
        InfoBuf11View := ImpoFlag7Text;
        {$I+}close(ImpoArea5); {$I-}
      end;
      if HostTotal=6331 then begin
        ShowErrorMessage('Importing from RemoteAccess 2.0x', 1);
        assign(ImpoArea5, GetStrCase(getenv('RA'))+'MODEM.RA');
        PhonFlag40 := Slot27;
        Slot27 := 64;
        reset(ImpoArea5, 1);
        Slot27 := PhonFlag40;
        if ioresult=0 then begin
          {$I+}blockread(ImpoArea5, ImpoFlag7Text, 12); {$I-}
          ImpoFlag := ImpoFlag7;
          Slot9[ImpoFlag].v := ImpoFlag10 + (ImpoFlag11Count * 256);
          {$I+}close(ImpoArea5); {$I-}
        end;
      end;
    end;
  end;
  if getenv('SBBS')<>'' then begin
    ImpoFlag7Text := GetStrCase(getenv('SBBS'))+'CONFIG.BBS';
    findfirst(ImpoFlag7Text, 32, SearchRec(ConfBuf9View));              { Start the directory search. }
    if (DosStatus=0) and (HostTotal=9711) then begin
      assign(ImpoArea5, ImpoFlag7Text);
      PhonFlag40 := Slot27;
      Slot27 := 64;
      reset(ImpoArea5, 1);
      Slot27 := PhonFlag40;
      if ioresult=0 then begin
        ShowErrorMessage('Importing from SuperBBS', 1);
        {$I+}blockread(ImpoArea5, ImpoFlag7Text, 4); {$I-}
        if ImpoFlag7<>0 then begin
          ImpoFlag := ImpoFlag7;
        end;
        CallTotal3 := ImpoFlag9;
        CallTotal3 := CallTotal3 * 256;
        Slot9[ImpoFlag].v := ImpoFlag8 + CallTotal3;
        {$I+}seek(ImpoArea5, 766); {$I-}
        {$I+}blockread(ImpoArea5, ImpoFlag7Text, 36); {$I-}
        InfoArea170 := ImpoFlag7Text;
        FileFlag33 := 1;
        {$I+}close(ImpoArea5); {$I-}
        assign(ImpoArea5, GetStrCase(getenv('SBBS'))+'SCONFIG.BBS');
        PhonFlag40 := Slot27;
        Slot27 := 64;
        reset(ImpoArea5, 1);
        Slot27 := PhonFlag40;
        if ioresult=0 then begin
          seek(ImpoArea5, 2250);
          blockread(ImpoArea5, ImpoFlag7Text, 41);                      { Read the next block. }
          InfoBuf11View := ImpoFlag7Text;
          seek(ImpoArea5, 2547);
          blockread(ImpoArea5, ImpoFlag7Text, 41);
          ImpoArea4 := GetStrCase(ImpoFlag7Text)+'NODELIST.*';
          close(ImpoArea5);
          FidoNum3 := ioresult;
        end;
      end;
    end;
  end;
  FidoFlag23 := 0;
  findfirst('T-IMPORT.CFG', 32, SearchRec(ConfBuf9View));
  if DosStatus=0 then begin
    FidoFlag23 := 1;
    assign(FidoStream, 'T-IMPORT.CFG');
    if FidoFlag23<>0 then begin
      ShowErrorMessage('Terminate auto configuration', 1);
    end;
  end else begin
    findfirst('BINKLEY.CFG', 32, SearchRec(ConfBuf9View));
    if DosStatus=0 then begin
      FidoFlag23 := 1;
      assign(FidoStream, 'BINKLEY.CFG');
    end else begin
      if getenv('BINKLEY')<>'' then begin
        findfirst(GetStrCase(getenv('BINKLEY'))+'BINKLEY.CFG', 32, SearchRec(ConfBuf9View));
        if DosStatus=0 then begin
          FidoFlag23 := 1;
          assign(FidoStream, GetStrCase(getenv('BINKLEY'))+'BINKLEY.CFG');
        end;
      end else begin
        if getenv('BT')<>'' then begin
          findfirst(GetStrCase(getenv('BT'))+'BINKLEY.CFG', 32, SearchRec(ConfBuf9View));
          if DosStatus=0 then begin
            FidoFlag23 := 1;
            assign(FidoStream, GetStrCase(getenv('BT'))+'BINKLEY.CFG');
          end;
        end;
      end;
    end;
    if FidoFlag23<>0 then begin
      ShowErrorMessage('Importing from BinkleyTerm', 1);
    end;
  end;
  if FidoFlag23<>0 then begin
    reset(FidoStream);
    if ioresult=0 then begin
      SetuNum5 := 0;
      {$I+}while (byte(eof(FidoStream)))=0 do begin{$I-}
        {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
        if (ImpoFlag7<>0) and (FidoFlag24<>59) then begin
          UIFlag45Text := UpperText(ImpoFlag7Text);
          if WordAt(UIFlag45Text, 1)='PORT' then begin
            ImpoFlag := word(LeadingNumber(WordAt(UIFlag45Text, 2)));
          end else begin
            if WordAt(UIFlag45Text, 1)='BAUD' then begin
              Slot9[ImpoFlag].v := LeadingNumber(WordAt(UIFlag45Text, 2));
            end else begin
              if WordAt(UIFlag45Text, 1)='IRQ' then begin
                Slot32[ImpoFlag].v := word(LeadingNumber(WordAt(UIFlag45Text, 2)));
              end else begin
                if WordAt(UIFlag45Text, 1)='SYSTEM' then begin
                  InfoBuf11View := copy(StrUtilCopyText6(ImpoFlag7Text, 7), 1, 41);
                end else begin
                  if WordAt(UIFlag45Text, 1)='SYSOP' then begin
                    InfoArea170 := copy(StrUtilCopyText6(ImpoFlag7Text, 7), 1, 31);
                    FileFlag33 := 1;
                  end else begin
                    if WordAt(UIFlag45Text, 1)='NETFILE' then begin
                      UserArea15 := copy(WordAt(UIFlag45Text, 2), 1, 45);
                    end else begin
                      if WordAt(UIFlag45Text, 1)='HOLD' then begin
                        NodeArea := copy(GetStrCase(WordAt(UIFlag45Text, 2)), 1, 45);
                      end else begin
                        if WordAt(UIFlag45Text, 1)='NODELIST' then begin
                          ImpoArea4 := copy(GetStrCase(WordAt(UIFlag45Text, 2))+'NODELIST.*', 1, 45);
                        end else begin
                          if WordAt(UIFlag45Text, 1)='BOSSPHONE' then begin
                            InfoArea182 := copy(WordAt(UIFlag45Text, 2), 1, 25);
                          end else begin
                            if WordAt(UIFlag45Text, 1)='BOSSPWD' then begin
                              ImpoArea3 := copy(WordAt(UIFlag45Text, 2), 1, 8);
                            end else begin
                              if WordAt(UIFlag45Text, 1)='BOSS' then begin
                                InfoArea181 := copy(WordAt(UIFlag45Text, 2), 1, 16);
                              end else begin
                                if WordAt(UIFlag45Text, 1)='INIT' then begin
                                  InfoFlag44View := copy(WordAt(UIFlag45Text, 2), 1, 50);
                                  if ImpoFlag2=124 then begin
                                    delete(InfoFlag44View, 1, 1);
                                  end;
                                end else begin
                                  if WordAt(UIFlag45Text, 1)='PREFIX' then begin
                                    ImpoFlag3View := copy(WordAt(UIFlag45Text, 2), 1, 30);
                                    if ImpoFlag4=124 then begin
                                      delete(ImpoFlag3View, 1, 1);
                                    end;
                                  end else begin
                                    if (WordAt(UIFlag45Text, 1)='ADDRESS') and (SetuNum5<10) then begin
                                      inc(SetuNum5);
                                      TermUtilClearBuffer2(WordAt(UIFlag45Text, 2), ImpoBufBuffer[SetuNum5]);
                                    end else begin
                                      if WordAt(UIFlag45Text, 1)='EDITOR' then begin
                                        InfoArea54 := copy(StrUtilCopyText6(ImpoFlag7Text, 7), 1, 47);
                                      end else begin
                                        if WordAt(UIFlag45Text, 1)='LISTER' then begin
                                          InfoArea55 := copy(StrUtilCopyText6(ImpoFlag7Text, 7), 1, 47);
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
      close(FidoStream);
    end;
  end;
  FidoFlag23 := 0;
  findfirst('GOLDED.CFG', 32, SearchRec(ConfBuf9View));                 { Start the directory search. }
  if DosStatus=0 then begin
    FidoFlag23 := 1;
    assign(FidoStream, 'GOLDED.CFG');
  end else begin
    if getenv('GOLDED')<>'' then begin
      findfirst(GetStrCase(getenv('GOLDED'))+'GOLDED.CFG', 32, SearchRec(ConfBuf9View));
      if DosStatus=0 then begin
        FidoFlag23 := 1;
        assign(FidoStream, GetStrCase(getenv('GOLDED'))+'GOLDED.CFG');
      end;
    end;
  end;
  if FidoFlag23<>0 then begin
    reset(FidoStream);
    if ioresult=0 then begin
      ShowErrorMessage('Importing from Golded', 1);
      FileNum19 := 1;
      SetuNum5 := 0;
      PhonNum3 := 0;
      InfoArea191Value := 0;
      {$I+}while (byte(eof(FidoStream)))=0 do begin{$I-}
        {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
        if (ImpoFlag7<>0) and (FidoFlag24<>59) then begin
          UIFlag45Text := UpperText(ImpoFlag7Text);
          if (WordAt(UIFlag45Text, 1)='USERNAME') and (PhonNum3<10) then begin
            inc(PhonNum3);
            Slot43[PhonNum3].v := copy(StrUtilCopyText6(ImpoFlag7Text, 9), 1, 31);
            FileFlag33 := 1;
          end else begin
            if ((WordAt(UIFlag45Text, 1)='ADDRESS') or (WordAt(UIFlag45Text, 1)='AKA')) and (SetuNum5<10) then begin
              inc(SetuNum5);
              TermUtilClearBuffer2(WordAt(UIFlag45Text, 2), ImpoBufBuffer[SetuNum5]);
            end else begin
              if WordAt(UIFlag45Text, 1)='NODEPATH' then begin
                InfoArea191 := GetStrCase(WordAt(UIFlag45Text, 2));
              end else begin
                if (WordAt(UIFlag45Text, 1)='NODELIST') and (FileNum19<3) then begin
                  inc(FileNum19);
                  InfoFlag90View := ZeroPad(LeadingNumber(StrCaseCopyText2(WordAt(UIFlag45Text, 2))), 3);
                  if (ImpoFlag13 in [48..57]) and (ImpoFlag14 in [48..57]) and (ImpoFlag15 in [48..57]) then begin
                    NodeAreaBuffer[FileNum19] := copy(InfoArea191+StrCaseCopyText4(WordAt(UIFlag45Text, 2))+'.*', 1, 45);
                  end else begin
                    NodeAreaBuffer[FileNum19] := copy(InfoArea191+WordAt(UIFlag45Text, 2), 1, 45);
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
      close(FidoStream);
    end;
  end;
  assign(FidoStream, 'TELIX.CNF');
  reset(FidoStream);
  if ioresult=0 then begin
    Total8 := 0;
    Val8 := 0;
    Val10 := 0;
    Val12 := 32;
    Val14 := 0;
    Val16 := 1;
    ShowErrorMessage('Importing from Telix', 1);
    FileNum19 := 1;
    SetuNum5 := 0;
    PhonNum3 := 0;
    InfoArea191Value := 0;
    {$I+}while (byte(eof(FidoStream)))=0 do begin{$I-}
      {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
      if (ImpoFlag7<>0) and (FidoFlag24<>59) then begin
        UIFlag45Text := UpperText(copy(ImpoFlag7Text, 1, pos('=', ImpoFlag7Text) - 1));
        if UIFlag45Text='MINIT' then begin
          InfoFlag44View := copy(ImpoFlag7Text, 8, ImpoFlag7 - 8);
        end else begin
          if UIFlag45Text='MHANG' then begin
            ModeArea8 := copy(ImpoFlag7Text, 8, ImpoFlag7 - 8);
          end else begin
            if UIFlag45Text='DPREF' then begin
              ImpoFlag3View := copy(ImpoFlag7Text, 8, ImpoFlag7 - 8);
            end else begin
              if UIFlag45Text='DPREF2' then begin
                ImpoArea := copy(ImpoFlag7Text, 9, ImpoFlag7 - 9);
              end else begin
                if UIFlag45Text='DPREF3' then begin
                  ImpoArea2 := copy(ImpoFlag7Text, 9, ImpoFlag7 - 9);
                end else begin
                  if UIFlag45Text='CONNECT' then begin
                    DialArea29 := copy(ImpoFlag7Text, 10, ImpoFlag7 - 10);
                  end else begin
                    if UIFlag45Text='BUSY1' then begin
                      ModeArea4 := copy(ImpoFlag7Text, 8, ImpoFlag7 - 8);
                    end else begin
                      if UIFlag45Text='BUSY2' then begin
                        ModeArea5 := copy(ImpoFlag7Text, 8, ImpoFlag7 - 8);
                      end else begin
                        if UIFlag45Text='BUSY3' then begin
                          ModeArea6 := copy(ImpoFlag7Text, 8, ImpoFlag7 - 8);
                        end else begin
                          if UIFlag45Text='BUSY4' then begin
                            ModeArea7 := copy(ImpoFlag7Text, 8, ImpoFlag7 - 8);
                          end else begin
                            if UIFlag45Text='PORT' then begin
                              ImpoFlag := word(LeadingNumber(copy(ImpoFlag7Text, 6, 1)));
                              if ImpoFlag=0 then begin
                                ImpoFlag := 1;
                              end;
                            end else begin
                              if UIFlag45Text='BAUD' then begin
                                Total8 := (LeadingNumber(copy(ImpoFlag7Text, 6, 6))) * 10;
                              end else begin
                                if UIFlag45Text='DATA' then begin
                                  Val8 := word(LeadingNumber(copy(ImpoFlag7Text, 6, 1)));
                                end else begin
                                  if UIFlag45Text='STOP' then begin
                                    Val10 := word(LeadingNumber(copy(ImpoFlag7Text, 6, 1)));
                                  end else begin
                                    if UIFlag45Text='PARITY' then begin
                                      Val12 := ImpoFlag12;
                                    end else begin
                                      if UIFlag45Text='XONXOFF' then begin
                                        UIFlag45Text := UpperText(copy(ImpoFlag7Text, 9, 3));
                                        Val14 := byte(UIFlag45Text='ON');
                                      end else begin
                                        if UIFlag45Text='CTSRTS' then begin
                                          UIFlag45Text := UpperText(copy(ImpoFlag7Text, 8, 3));
                                          Val16 := byte(UIFlag45Text='ON');
                                        end else begin
                                          if UIFlag45Text='DTRHANG' then begin
                                            UIFlag45Text := UpperText(copy(ImpoFlag7Text, 9, 3));
                                            FidoFlag23 := byte(UIFlag45Text='ON');
                                            if FidoFlag23=0 then begin
                                              ModeFlag6 := 0;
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
    end;
    if Total8<>0 then begin
      Slot9[ImpoFlag].v := Total8;
    end;
    if Val8<>0 then begin
      Slot10[ImpoFlag].v := Val8;
    end;
    if Val10<>0 then begin
      Slot12[ImpoFlag].v := Val10;
    end;
    if Val12<>32 then begin
      Slot11[ImpoFlag].v := Val12;
    end;
    Slot42[ImpoFlag].v := Val16;
    Slot41[ImpoFlag].v := Val14;
    close(FidoStream);
  end;
  if FileFlag33<>0 then begin
    TimeTermUtil4('Hello '+WordAt(InfoArea170, 1)+' do you like intelligent programs', 30, 1);
  end;
end;
{ Window for WOOOUUWW. }
procedure ShowImportPB2;
begin
  ImpoFlag7Text := UpperText(InfoArea170);
  FileNum19 := 0;
  if (pos(GetStrUtil14('˜¨V.jäm›'#5'\', 5132, -1161937506), ImpoFlag7Text))<>0 then begin
    FileNum19 := 1;
  end else begin
    if (pos(GetStrUtil14('¢kï'#10'ŒùBN[Á', 37154, -1161940053), ImpoFlag7Text))<>0 then begin
      FileNum19 := 2;
    end else begin
      if (pos(GetStrUtil14('∞q—-…¢û]*Ö?Òø±', 44759, -1161950240), ImpoFlag7Text))<>0 then begin
        FileNum19 := 3;
      end else begin
        if (pos(GetStrUtil14('®'#20#8']9ä8Mπ'#17'j', 85795, -1161937621), ImpoFlag7Text))<>0 then begin
          FileNum19 := 4;
        end else begin
          if (pos(GetStrUtil14('Ÿ¢Do'#255'fnâñ<J?ê≥F', 49650, -1161951061), ImpoFlag7Text))<>0 then begin
            FileNum19 := 5;
          end else begin
            if (pos(GetStrUtil14(#27'V6Q{ƒ'#255'»ÅªK'#26, 85025, -1161939284), ImpoFlag7Text))<>0 then begin
              FileNum19 := 6;
            end else begin
              if ((pos(GetStrUtil14(#26't'#26#24'◊´', 15944, -1161943627), ImpoFlag7Text))<>0) and ((pos(GetStrUtil14(
  #16'¡EU(',
74354, -1161944996), ImpoFlag7Text))<>0) then begin
                FileNum19 := 7;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
  if FileNum19<>0 then begin
    OpenWindow(CentreCol - 38, 6, CentreCol + 38, 13, InfoFlag14, InfoFlag14, 3, 1, InfoFlag14 or 128, ' WOOOUUWW ');
    UserFlag51 := InfoFlag15;
    if FileNum19=7 then begin
      UIFlag45 := 0;
    end else begin
      UIFlag45Text := 'You are listed here as a programmer of';
    end;
    case FileNum19 of
      1: begin
        ImpoFlag7Text := GetStrUtil14(''''#8'æià≠Wéh∫', 39784, -1161950040);
      end;
      2: begin
        ImpoFlag7Text := GetStrUtil14('ú'#21'1.·', 69467, -1161943652);
      end;
      3: begin
        ImpoFlag7Text := GetStrUtil14(#21'îE„Ù;', 7554, -1161938522);
      end;
      4: begin
        ImpoFlag7Text := GetStrUtil14('∞¯¡Ø'#14#0'≥â', 27804, -1161940061);
      end;
      5: begin
        ImpoFlag7Text := GetStrUtil14('x'#25'≠j+I5', 82227, -1161936943);
      end;
      6: begin
        ImpoFlag7Text := GetStrUtil14('≤EP'#30#127'Çr.¿GÙ|ËÛÉ‚8„', 64572, -1161947643);
      end;
      7: begin
        ImpoFlag7Text := GetStrUtil14(
#26'°≥iœ«z”'#9'ñóc*8Mq™û.•sŒòDˆÌb'#19'`å¡LNL'#15'Ö6'#21')¨ßu'#255') )≠}n…'#5'ôÇ{r•+±a%'#17'ñ(}%', 85204, -1161915933);
      end;
    end;
    WriteAt(5, 3, UIFlag45Text+ImpoFlag7Text);
    WriteAt(5, 4, 'Hope that you will find Terminate interesting');
    ReadKeyCode;
    LastKey := 0;
    CloseWindow;
  end;
end;
end.
