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
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  Slot28: byte absolute FileMode;
  Slot31: array[0..1] of record v: byte; f: array[1..3] of byte end absolute TranFlag15;
  Slot10: array[0..1] of record v: longint; f: array[1..52] of byte end absolute ImpoFlag;
  Slot11: array[0..1] of record v: byte; f: array[1..55] of byte end absolute ConfFlag32;
  Slot12: array[0..1] of record v: byte; f: array[1..55] of byte end absolute ConfFlag33;
  Slot13: array[0..1] of record v: byte; f: array[1..55] of byte end absolute ConfBuf6;
  Slot40: array[0..1] of record v: byte; f: array[1..55] of byte end absolute InfoFlag15;
  Slot41: array[0..1] of record v: byte; f: array[1..55] of byte end absolute InfoFlag16;
  InfoFlag31View: TStr50 absolute InfoFlag31;
  ImpoFlag3View: TStr30 absolute ImpoFlag3;
  FileFlag17View: TStr46 absolute FileFlag17;
  Slot42: array[0..1] of record v: TStr30; f: array[1..159] of byte end absolute UserBuf5;
  InfoBuf11View: TStr40 absolute InfoBuf11;
  InfoFlag70View: TStr40 absolute InfoFlag70;
  Slot43: array[0..1] of record v: word; f: array[1..188] of byte end absolute ImpoBuf;
  ImpoBufBuffer: array[0..1] of TByteArray190 absolute ImpoBuf;
  Slot44: array[0..1] of record v: word; f: array[1..188] of byte end absolute ImpoFlag5;
  Slot45: array[0..1] of record v: word; f: array[1..188] of byte end absolute KeysFlag17;
  Slot46: array[0..1] of record v: word; f: array[1..188] of byte end absolute FidoBuf3;
  NodeArea2Buffer: array[0..1] of TStr45 absolute NodeArea2;
  Slot47: array[0..1] of record v: TStr4; f: array[1..21] of byte end absolute UserBuf15;
  Slot48: array[0..1] of record v: TStr20; f: array[1..5] of byte end absolute UserBuf16;
  ImpoFlag8Buffer: array[0..1] of byte absolute ImpoFlag8;
  ImpoFlag8Text: string absolute ImpoFlag8;
  ImpoFlag13Count: longint absolute ImpoFlag13;
  UIFlag41Text: string absolute UIFlag41;
  InfoArea198Value: byte absolute InfoArea198;
  HostFlag41View: TStr79 absolute HostFlag41;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Start the directory search. }
procedure ImportPBReadBlockPassword;
var
  Buf194: array[1..10] of byte;
  Temp: TCharArray9 absolute Buf194;
  Val: byte;
  Buf195: array[0..1] of byte absolute Val;
  Val2: byte;
  Num6: word absolute Val2;
  Buf196: array[1..2] of byte;
  Num7: word absolute Buf196;
  Buf197: array[1..2] of byte;
  Num8: word absolute Buf197;
  Buf198: array[1..2] of byte;
  Val3: byte absolute Buf198;
  Num9: word absolute Buf198;
  Buf199: array[1..128] of byte;
  Temp2: file absolute Buf199;
  Temp3: FByte absolute Buf199;
  Buf200: array[1..34] of byte;
  Temp4: TCharArray32 absolute Buf200;
  Val4: byte;
  Buf201: array[0..1] of byte absolute Val4;
  Buf202: array[1..23] of byte;
  Val5: byte absolute Buf202;
  Temp5: TCharArray24 absolute Buf202;
  Val6: byte;
  Buf203: array[0..1] of byte absolute Val6;
  Buf204: array[1..127] of byte;
  Temp6: file absolute Buf204;
  Temp7: FByte absolute Buf204;
  Buf205: array[1..4] of byte;
  Total8: longint absolute Buf205;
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
  ImpoFlag7 := 0;
  ImpoFlag8Text := 'PORTAL.CFG';
  findfirst(ImpoFlag8Text, 32, SearchRec(ConfBuf9View));                { Start the directory search. }
  if (DosStatus=0) and (NodeTotal2=10240) then begin
    FileFlag32 := Slot28;
    Slot28 := 192;
    assign(ImpoArea5, ImpoFlag8Text);
    reset(ImpoArea5, 1);
    Slot28 := FileFlag32;
    if ioresult=0 then begin
      ShowErrorMessage('Importing from Portal of Power', 1);
      {$I+}seek(ImpoArea5, 162); {$I-}
      {$I+}blockread(ImpoArea5, ImpoFlag8Text, 45); {$I-}
      NodeArea2 := GetStrCase(ImpoFlag8Text);
      {$I+}seek(ImpoArea5, 564); {$I-}
      {$I+}blockread(ImpoArea5, ImpoFlag8Text, 41); {$I-}
      ImpoArea4 := GetStrCase(ImpoFlag8Text)+'NODELIST.*';
      {$I+}seek(ImpoArea5, 646); {$I-}
      {$I+}blockread(ImpoArea5, ImpoFlag8Text, 80); {$I-}
      for CallNum := 0 to 9 do begin
        Slot43[CallNum + 1].v := (ImpoFlag8Buffer[(CallNum * 8) + 0]) + ((ImpoFlag8Buffer[(CallNum * 8) + 1]) * 256);
        Slot44[CallNum + 1].v := (ImpoFlag8Buffer[(CallNum * 8) + 2]) + ((ImpoFlag8Buffer[(CallNum * 8) + 3]) * 256);
        Slot45[CallNum + 1].v := (ImpoFlag8Buffer[(CallNum * 8) + 4]) + ((ImpoFlag8Buffer[(CallNum * 8) + 5]) * 256);
        Slot46[CallNum + 1].v := (ImpoFlag8Buffer[(CallNum * 8) + 6]) + ((ImpoFlag8Buffer[(CallNum * 8) + 7]) * 256);
      end;
      {$I+}seek(ImpoArea5, 777); {$I-}
      {$I+}blockread(ImpoArea5, ImpoFlag8Text, 36); {$I-}
      InfoArea174 := ImpoFlag8Text;
      {$I+}seek(ImpoArea5, 798); {$I-}
      {$I+}blockread(ImpoArea5, ImpoFlag8Text, 41); {$I-}
      InfoBuf11View := ImpoFlag8Text;
      {$I+}seek(ImpoArea5, 1149); {$I-}
      {$I+}blockread(ImpoArea5, ImpoFlag8Text, 45); {$I-}
      UserArea11 := GetStrCase(ImpoFlag8Text);
      {$I+}seek(ImpoArea5, 3465); {$I-}
      {$I+}blockread(ImpoArea5, ImpoFlag8Text, 3); {$I-}
      if ImpoFlag8<>0 then begin
        ImpoFlag := ImpoFlag8;
      end;
      CallTotal3 := ImpoFlag10;
      CallTotal3 := CallTotal3 * 256;
      Slot10[ImpoFlag].v := ImpoFlag9 + CallTotal3;
      ImpoFlag7 := 1;
      {$I+}close(ImpoArea5); {$I-}
    end;
  end;
  if getenv('FD')<>'' then begin
    ImpoFlag8Text := GetStrCase(getenv('FD'))+'SETUP.FD';
    findfirst(ImpoFlag8Text, 32, SearchRec(ConfBuf9View));              { Start the directory search. }
    if (DosStatus=0) and (NodeTotal2=14699) then begin
      FileFlag32 := Slot28;
      Slot28 := 192;
      assign(ImpoArea5, ImpoFlag8Text);
      reset(ImpoArea5, 1);
      Slot28 := FileFlag32;
      if ioresult=0 then begin
        ShowErrorMessage('Importing from Frontdoor', 1);
        {$I+}seek(ImpoArea5, 476); {$I-}
        {$I+}blockread(ImpoArea5, ImpoFlag8Text, 3); {$I-}
        ImpoFlag := ImpoFlag10;
        case ImpoFlag8 of
          24: begin
            Slot10[ImpoFlag].v := 2400;
          end;
          48: begin
            Slot10[ImpoFlag].v := 4800;
          end;
          96: begin
            Slot10[ImpoFlag].v := 9600;
          end;
          19: begin
            Slot10[ImpoFlag].v := 19200;
          end;
          38: begin
            Slot10[ImpoFlag].v := 38400;
          end;
          else begin
            Slot10[ImpoFlag].v := 1200;
          end;
        end;
        {$I+}seek(ImpoArea5, 9406); {$I-}
        ImpoFlag8 := 0;
        repeat
          {$I+}blockread(ImpoArea5, ImpoFlag6, 1); {$I-}
          if ImpoFlag6<>0 then begin
            ImpoFlag8Text := ImpoFlag8Text+chr(ImpoFlag6);
          end;
        until (ImpoFlag6=0) or (ImpoFlag8=50);
        NodeArea3 := GetStrCase(ImpoFlag8Text);
        assign(Temp2, NodeArea3+'PASSWORD.FD');
        reset(Temp2, 18);
        if ioresult=0 then begin
          if TermUtilAssignFile2('PASSWORD.TXT', 1)<>0 then begin
            {$I+}writeln(PhonStream, #13#10'% Imported from Frontdoor '+MenuFmtReadDate+' '+MenuFmtReadTime2+#13#10);
  {$I-}
            {$I+}while (byte(eof(Temp2)))=0 do begin{$I-}
              {$I+}read(Temp3, Val3); {$I-}
              CallNum := 1;
              while ((Buf195[CallNum + 1])<>0) and (CallNum<9) do begin
                inc(CallNum);
              end;
              UIFlag41Text := Temp;
              if Num6=0 then begin
                ImpoFlag8 := 0;
              end else begin
                ImpoFlag8Text := '.'+LongStr(Num6);
              end;
              {$I+}writeln(PhonStream, PadRight(LongStr(Num9)+':'+LongStr(Num8)+'/'+LongStr(Num7)+
ImpoFlag8Text, 20)+' '+copy(UIFlag41Text, 1, CallNum)); {$I-}
            end;
            {$I+}close(PhonStream); {$I-}
          end;
          {$I+}close(Temp2); {$I-}
        end;
        assign(Temp6, NodeArea3+'MODEM'+getenv('TASK')+'.FD');
        reset(Temp6, 58);
        if ioresult=0 then begin
          CallNum := 0;
          {$I+}while ((byte(eof(Temp6)))=0) and (CallNum<5) do begin{$I-}
            {$I+}inc(CallNum); {$I-}
            {$I+}read(Temp7, Val5); {$I-}
            SetuNum4 := 1;
            while (Buf203[SetuNum4]<>0) and (SetuNum4<4) do begin
              inc(SetuNum4);
            end;
            UIFlag41Text := Temp5;
            Slot47[CallNum].v := copy(UIFlag41Text, 1, SetuNum4);
            SetuNum4 := 1;
            while (Buf201[SetuNum4]<>0) and (SetuNum4<20) do begin
              inc(SetuNum4);
            end;
            UIFlag41Text := Temp4;
            Slot48[CallNum].v := copy(UIFlag41Text, 1, SetuNum4);
          end;
        end;
        {$I+}seek(ImpoArea5, 9761); {$I-}
        ImpoFlag8 := 0;
        repeat
          {$I+}blockread(ImpoArea5, ImpoFlag6, 1); {$I-}
          if ImpoFlag6<>0 then begin
            ImpoFlag8Text := ImpoFlag8Text+chr(ImpoFlag6);
          end;
        until (ImpoFlag6=0) or (ImpoFlag8=50);
        UserArea11 := GetStrCase(ImpoFlag8Text);
        {$I+}seek(ImpoArea5, 9903); {$I-}
        ImpoFlag8 := 0;
        repeat
          {$I+}blockread(ImpoArea5, ImpoFlag6, 1); {$I-}
          if ImpoFlag6<>0 then begin
            ImpoFlag8Text := ImpoFlag8Text+chr(ImpoFlag6);
          end;
        until (ImpoFlag6=0) or (ImpoFlag8=50);
        ImpoArea4 := copy(GetStrCase(ImpoFlag8Text)+'NODELIST.*', 1, 50);
        {$I+}seek(ImpoArea5, 9976); {$I-}
        {$I+}blockread(ImpoArea5, ImpoFlag8Text, 80); {$I-}
        for CallNum := 0 to 9 do begin
          Slot43[CallNum + 1].v := (ImpoFlag8Buffer[(CallNum * 8) + 0]) + ((ImpoFlag8Buffer[(CallNum * 8) + 1]) * 256);
          Slot44[CallNum + 1].v := (ImpoFlag8Buffer[(CallNum * 8) + 2]) + ((ImpoFlag8Buffer[(CallNum * 8) + 3]) * 256);
          Slot45[CallNum + 1].v := (ImpoFlag8Buffer[(CallNum * 8) + 4]) + ((ImpoFlag8Buffer[(CallNum * 8) + 5]) * 256);
          Slot46[CallNum + 1].v := (ImpoFlag8Buffer[(CallNum * 8) + 6]) + ((ImpoFlag8Buffer[(CallNum * 8) + 7]) * 256);
        end;
        {$I+}seek(ImpoArea5, 10069); {$I-}
        ImpoFlag8 := 0;
        repeat
          {$I+}blockread(ImpoArea5, ImpoFlag6, 1); {$I-}
          if ImpoFlag6<>0 then begin
            ImpoFlag8Text := ImpoFlag8Text+chr(ImpoFlag6);
          end;
        until (ImpoFlag6=0) or (ImpoFlag8=30);
        InfoArea174 := ImpoFlag8Text;
        {$I+}seek(ImpoArea5, 11337); {$I-}
        ImpoFlag8 := 0;
        repeat
          {$I+}blockread(ImpoArea5, ImpoFlag6, 1); {$I-}
          if ImpoFlag6<>0 then begin
            ImpoFlag8Text := ImpoFlag8Text+chr(ImpoFlag6);
          end;
        until (ImpoFlag6=0) or (ImpoFlag8=40);
        InfoBuf11View := ImpoFlag8Text;
        {$I+}seek(ImpoArea5, 11377); {$I-}
        ImpoFlag8 := 0;
        repeat
          {$I+}blockread(ImpoArea5, ImpoFlag6, 1); {$I-}
          if ImpoFlag6<>0 then begin
            ImpoFlag8Text := ImpoFlag8Text+chr(ImpoFlag6);
          end;
        until (ImpoFlag6=0) or (ImpoFlag8=20);
        InfoFlag70View := copy(ImpoFlag8Text, 1, 41);
        {$I+}seek(ImpoArea5, 12332); {$I-}
        ImpoFlag8 := 0;
        repeat
          {$I+}blockread(ImpoArea5, ImpoFlag6, 1); {$I-}
          if ImpoFlag6<>0 then begin
            ImpoFlag8Text := ImpoFlag8Text+chr(ImpoFlag6);
          end;
        until (ImpoFlag6=0) or (ImpoFlag8=50);
        ModeArea13 := GetStrCase(ImpoFlag8Text);
        {$I+}seek(ImpoArea5, 12392); {$I-}
        ImpoFlag8 := 0;
        repeat
          {$I+}blockread(ImpoArea5, ImpoFlag6, 1); {$I-}
          if ImpoFlag6<>0 then begin
            ImpoFlag8Text := ImpoFlag8Text+chr(ImpoFlag6);
          end;
        until (ImpoFlag6=0) or (ImpoFlag8=50);
        FileFlag17View := GetStrCase(ImpoFlag8Text);
        {$I+}close(ImpoArea5); {$I-}
        ImpoFlag7 := 1;
      end;
    end;
  end;
  if getenv('RA')<>'' then begin
    ImpoFlag8Text := GetStrCase(getenv('RA'))+'CONFIG.RA';
    findfirst(ImpoFlag8Text, 32, SearchRec(ConfBuf9View));              { Start the directory search. }
    if DosStatus=0 then begin
      assign(ImpoArea5, ImpoFlag8Text);
      FileFlag32 := Slot28;
      Slot28 := 64;
      reset(ImpoArea5, 1);
      Slot28 := FileFlag32;
      if ioresult=0 then begin
        if NodeTotal2=3186 then begin
          ShowErrorMessage('Importing from RemoteAccess 1.11', 1);
          {$I+}seek(ImpoArea5, 2); {$I-}
          {$I+}blockread(ImpoArea5, ImpoFlag8Text, 3); {$I-}
          if ImpoFlag8<>0 then begin
            ImpoFlag := ImpoFlag8;
          end;
          CallTotal3 := ImpoFlag10;
          CallTotal3 := CallTotal3 * 256;
          Slot10[ImpoFlag].v := ImpoFlag9 + CallTotal3;
        end;
        {$I+}seek(ImpoArea5, 934); {$I-}
        {$I+}blockread(ImpoArea5, ImpoFlag8Text, 41); {$I-}
        ImpoArea4 := GetStrCase(ImpoFlag8Text)+'NODELIST.*';
        {$I+}seek(ImpoArea5, 1178); {$I-}
        {$I+}blockread(ImpoArea5, ImpoFlag8Text, 80); {$I-}
        for CallNum := 0 to 9 do begin
          Slot43[CallNum + 1].v := (ImpoFlag8Buffer[(CallNum * 8) + 0]) + ((ImpoFlag8Buffer[(CallNum * 8) + 1]) * 256);
          Slot44[CallNum + 1].v := (ImpoFlag8Buffer[(CallNum * 8) + 2]) + ((ImpoFlag8Buffer[(CallNum * 8) + 3]) * 256);
          Slot45[CallNum + 1].v := (ImpoFlag8Buffer[(CallNum * 8) + 4]) + ((ImpoFlag8Buffer[(CallNum * 8) + 5]) * 256);
          Slot46[CallNum + 1].v := (ImpoFlag8Buffer[(CallNum * 8) + 6]) + ((ImpoFlag8Buffer[(CallNum * 8) + 7]) * 256);
        end;
        {$I+}seek(ImpoArea5, 1374); {$I-}
        {$I+}blockread(ImpoArea5, ImpoFlag8Text, 36); {$I-}
        InfoArea174 := ImpoFlag8Text;
        ImpoFlag7 := 1;
        {$I+}seek(ImpoArea5, 2503); {$I-}
        {$I+}blockread(ImpoArea5, ImpoFlag8Text, 41); {$I-}
        InfoBuf11View := ImpoFlag8Text;
        {$I+}close(ImpoArea5); {$I-}
      end;
      if NodeTotal2=6331 then begin
        ShowErrorMessage('Importing from RemoteAccess 2.0x', 1);
        assign(ImpoArea5, GetStrCase(getenv('RA'))+'MODEM.RA');
        FileFlag32 := Slot28;
        Slot28 := 64;
        reset(ImpoArea5, 1);
        Slot28 := FileFlag32;
        if ioresult=0 then begin
          {$I+}blockread(ImpoArea5, ImpoFlag8Text, 12); {$I-}
          ImpoFlag := ImpoFlag8;
          Slot10[ImpoFlag].v := ImpoFlag12 + (ImpoFlag13Count * 256);
          {$I+}close(ImpoArea5); {$I-}
        end;
      end;
    end;
  end;
  if getenv('SBBS')<>'' then begin
    ImpoFlag8Text := GetStrCase(getenv('SBBS'))+'CONFIG.BBS';
    findfirst(ImpoFlag8Text, 32, SearchRec(ConfBuf9View));              { Start the directory search. }
    if (DosStatus=0) and (NodeTotal2=9711) then begin
      assign(ImpoArea5, ImpoFlag8Text);
      FileFlag32 := Slot28;
      Slot28 := 64;
      reset(ImpoArea5, 1);
      Slot28 := FileFlag32;
      if ioresult=0 then begin
        ShowErrorMessage('Importing from SuperBBS', 1);
        {$I+}blockread(ImpoArea5, ImpoFlag8Text, 4); {$I-}
        if ImpoFlag8<>0 then begin
          ImpoFlag := ImpoFlag8;
        end;
        CallTotal3 := ImpoFlag11;
        CallTotal3 := CallTotal3 * 256;
        Slot10[ImpoFlag].v := ImpoFlag10 + CallTotal3;
        {$I+}seek(ImpoArea5, 766); {$I-}
        {$I+}blockread(ImpoArea5, ImpoFlag8Text, 36); {$I-}
        InfoArea174 := ImpoFlag8Text;
        ImpoFlag7 := 1;
        {$I+}close(ImpoArea5); {$I-}
        assign(ImpoArea5, GetStrCase(getenv('SBBS'))+'SCONFIG.BBS');
        FileFlag32 := Slot28;
        Slot28 := 64;
        reset(ImpoArea5, 1);
        Slot28 := FileFlag32;
        if ioresult=0 then begin
          seek(ImpoArea5, 2250);
          blockread(ImpoArea5, ImpoFlag8Text, 41);                      { Read the next block. }
          InfoBuf11View := ImpoFlag8Text;
          seek(ImpoArea5, 2547);
          blockread(ImpoArea5, ImpoFlag8Text, 41);
          ImpoArea4 := GetStrCase(ImpoFlag8Text)+'NODELIST.*';
          close(ImpoArea5);
          FidoNum3 := ioresult;
        end;
      end;
    end;
  end;
  FidoFlag25 := 0;
  findfirst('T-IMPORT.CFG', 32, SearchRec(ConfBuf9View));
  if DosStatus=0 then begin
    FidoFlag25 := 1;
    assign(PhonStream, 'T-IMPORT.CFG');
    if FidoFlag25<>0 then begin
      ShowErrorMessage('Terminate auto configuration', 1);
    end;
  end else begin
    findfirst('BINKLEY.CFG', 32, SearchRec(ConfBuf9View));
    if DosStatus=0 then begin
      FidoFlag25 := 1;
      assign(PhonStream, 'BINKLEY.CFG');
    end else begin
      if getenv('BINKLEY')<>'' then begin
        findfirst(GetStrCase(getenv('BINKLEY'))+'BINKLEY.CFG', 32, SearchRec(ConfBuf9View));
        if DosStatus=0 then begin
          FidoFlag25 := 1;
          assign(PhonStream, GetStrCase(getenv('BINKLEY'))+'BINKLEY.CFG');
        end;
      end else begin
        if getenv('BT')<>'' then begin
          findfirst(GetStrCase(getenv('BT'))+'BINKLEY.CFG', 32, SearchRec(ConfBuf9View));
          if DosStatus=0 then begin
            FidoFlag25 := 1;
            assign(PhonStream, GetStrCase(getenv('BT'))+'BINKLEY.CFG');
          end;
        end;
      end;
    end;
    if FidoFlag25<>0 then begin
      ShowErrorMessage('Importing from BinkleyTerm', 1);
    end;
  end;
  if FidoFlag25<>0 then begin
    reset(PhonStream);
    if ioresult=0 then begin
      SetuNum4 := 0;
      {$I+}while (byte(eof(PhonStream)))=0 do begin{$I-}
        {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
        if (ImpoFlag8<>0) and (ImpoFlag9<>59) then begin
          UIFlag41Text := UpperText(ImpoFlag8Text);
          if WordAt(UIFlag41Text, 1)='PORT' then begin
            ImpoFlag := word(LeadingNumber(WordAt(UIFlag41Text, 2)));
          end else begin
            if WordAt(UIFlag41Text, 1)='BAUD' then begin
              Slot10[ImpoFlag].v := LeadingNumber(WordAt(UIFlag41Text, 2));
            end else begin
              if WordAt(UIFlag41Text, 1)='IRQ' then begin
                Slot31[ImpoFlag].v := word(LeadingNumber(WordAt(UIFlag41Text, 2)));
              end else begin
                if WordAt(UIFlag41Text, 1)='SYSTEM' then begin
                  InfoBuf11View := copy(StrUtilCopyText6(ImpoFlag8Text, 7), 1, 41);
                end else begin
                  if WordAt(UIFlag41Text, 1)='SYSOP' then begin
                    InfoArea174 := copy(StrUtilCopyText6(ImpoFlag8Text, 7), 1, 31);
                    ImpoFlag7 := 1;
                  end else begin
                    if WordAt(UIFlag41Text, 1)='NETFILE' then begin
                      UserArea11 := copy(WordAt(UIFlag41Text, 2), 1, 45);
                    end else begin
                      if WordAt(UIFlag41Text, 1)='HOLD' then begin
                        NodeArea2 := copy(GetStrCase(WordAt(UIFlag41Text, 2)), 1, 45);
                      end else begin
                        if WordAt(UIFlag41Text, 1)='NODELIST' then begin
                          ImpoArea4 := copy(GetStrCase(WordAt(UIFlag41Text, 2))+'NODELIST.*', 1, 45);
                        end else begin
                          if WordAt(UIFlag41Text, 1)='BOSSPHONE' then begin
                            InfoArea186 := copy(WordAt(UIFlag41Text, 2), 1, 25);
                          end else begin
                            if WordAt(UIFlag41Text, 1)='BOSSPWD' then begin
                              ImpoArea3 := copy(WordAt(UIFlag41Text, 2), 1, 8);
                            end else begin
                              if WordAt(UIFlag41Text, 1)='BOSS' then begin
                                InfoArea185 := copy(WordAt(UIFlag41Text, 2), 1, 16);
                              end else begin
                                if WordAt(UIFlag41Text, 1)='INIT' then begin
                                  InfoFlag31View := copy(WordAt(UIFlag41Text, 2), 1, 50);
                                  if ImpoFlag2=124 then begin
                                    delete(InfoFlag31View, 1, 1);
                                  end;
                                end else begin
                                  if WordAt(UIFlag41Text, 1)='PREFIX' then begin
                                    ImpoFlag3View := copy(WordAt(UIFlag41Text, 2), 1, 30);
                                    if ImpoFlag4=124 then begin
                                      delete(ImpoFlag3View, 1, 1);
                                    end;
                                  end else begin
                                    if (WordAt(UIFlag41Text, 1)='ADDRESS') and (SetuNum4<10) then begin
                                      inc(SetuNum4);
                                      TermUtilClearBuffer2(WordAt(UIFlag41Text, 2), ImpoBufBuffer[SetuNum4]);
                                    end else begin
                                      if WordAt(UIFlag41Text, 1)='EDITOR' then begin
                                        InfoArea54 := copy(StrUtilCopyText6(ImpoFlag8Text, 7), 1, 47);
                                      end else begin
                                        if WordAt(UIFlag41Text, 1)='LISTER' then begin
                                          InfoArea55 := copy(StrUtilCopyText6(ImpoFlag8Text, 7), 1, 47);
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
      close(PhonStream);
    end;
  end;
  FidoFlag25 := 0;
  findfirst('GOLDED.CFG', 32, SearchRec(ConfBuf9View));                 { Start the directory search. }
  if DosStatus=0 then begin
    FidoFlag25 := 1;
    assign(PhonStream, 'GOLDED.CFG');
  end else begin
    if getenv('GOLDED')<>'' then begin
      findfirst(GetStrCase(getenv('GOLDED'))+'GOLDED.CFG', 32, SearchRec(ConfBuf9View));
      if DosStatus=0 then begin
        FidoFlag25 := 1;
        assign(PhonStream, GetStrCase(getenv('GOLDED'))+'GOLDED.CFG');
      end;
    end;
  end;
  if FidoFlag25<>0 then begin
    reset(PhonStream);
    if ioresult=0 then begin
      ShowErrorMessage('Importing from Golded', 1);
      CallNum := 1;
      SetuNum4 := 0;
      PhonNum3 := 0;
      InfoArea198Value := 0;
      {$I+}while (byte(eof(PhonStream)))=0 do begin{$I-}
        {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
        if (ImpoFlag8<>0) and (ImpoFlag9<>59) then begin
          UIFlag41Text := UpperText(ImpoFlag8Text);
          if (WordAt(UIFlag41Text, 1)='USERNAME') and (PhonNum3<10) then begin
            inc(PhonNum3);
            Slot42[PhonNum3].v := copy(StrUtilCopyText6(ImpoFlag8Text, 9), 1, 31);
            ImpoFlag7 := 1;
          end else begin
            if ((WordAt(UIFlag41Text, 1)='ADDRESS') or (WordAt(UIFlag41Text, 1)='AKA')) and (SetuNum4<10) then begin
              inc(SetuNum4);
              TermUtilClearBuffer2(WordAt(UIFlag41Text, 2), ImpoBufBuffer[SetuNum4]);
            end else begin
              if WordAt(UIFlag41Text, 1)='NODEPATH' then begin
                InfoArea198 := GetStrCase(WordAt(UIFlag41Text, 2));
              end else begin
                if (WordAt(UIFlag41Text, 1)='NODELIST') and (CallNum<3) then begin
                  inc(CallNum);
                  HostFlag41View := ZeroPad(LeadingNumber(StrCaseCopyText2(WordAt(UIFlag41Text, 2))), 3);
                  if (ImpoFlag15 in [48..57]) and (ImpoFlag16 in [48..57]) and (ImpoFlag17 in [48..57]) then begin
                    NodeArea2Buffer[CallNum] := copy(InfoArea198+StrCaseCopyText4(WordAt(UIFlag41Text, 2))+'.*', 1, 45);
                  end else begin
                    NodeArea2Buffer[CallNum] := copy(InfoArea198+WordAt(UIFlag41Text, 2), 1, 45);
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
      close(PhonStream);
    end;
  end;
  assign(PhonStream, 'TELIX.CNF');
  reset(PhonStream);
  if ioresult=0 then begin
    Total8 := 0;
    Val8 := 0;
    Val10 := 0;
    Val12 := 32;
    Val14 := 0;
    Val16 := 1;
    ShowErrorMessage('Importing from Telix', 1);
    CallNum := 1;
    SetuNum4 := 0;
    PhonNum3 := 0;
    InfoArea198Value := 0;
    {$I+}while (byte(eof(PhonStream)))=0 do begin{$I-}
      {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
      if (ImpoFlag8<>0) and (ImpoFlag9<>59) then begin
        UIFlag41Text := UpperText(copy(ImpoFlag8Text, 1, pos('=', ImpoFlag8Text) - 1));
        if UIFlag41Text='MINIT' then begin
          InfoFlag31View := copy(ImpoFlag8Text, 8, ImpoFlag8 - 8);
        end else begin
          if UIFlag41Text='MHANG' then begin
            ModeArea8 := copy(ImpoFlag8Text, 8, ImpoFlag8 - 8);
          end else begin
            if UIFlag41Text='DPREF' then begin
              ImpoFlag3View := copy(ImpoFlag8Text, 8, ImpoFlag8 - 8);
            end else begin
              if UIFlag41Text='DPREF2' then begin
                ImpoArea := copy(ImpoFlag8Text, 9, ImpoFlag8 - 9);
              end else begin
                if UIFlag41Text='DPREF3' then begin
                  ImpoArea2 := copy(ImpoFlag8Text, 9, ImpoFlag8 - 9);
                end else begin
                  if UIFlag41Text='CONNECT' then begin
                    DialArea29 := copy(ImpoFlag8Text, 10, ImpoFlag8 - 10);
                  end else begin
                    if UIFlag41Text='BUSY1' then begin
                      ModeArea4 := copy(ImpoFlag8Text, 8, ImpoFlag8 - 8);
                    end else begin
                      if UIFlag41Text='BUSY2' then begin
                        ModeArea5 := copy(ImpoFlag8Text, 8, ImpoFlag8 - 8);
                      end else begin
                        if UIFlag41Text='BUSY3' then begin
                          ModeArea6 := copy(ImpoFlag8Text, 8, ImpoFlag8 - 8);
                        end else begin
                          if UIFlag41Text='BUSY4' then begin
                            ModeArea7 := copy(ImpoFlag8Text, 8, ImpoFlag8 - 8);
                          end else begin
                            if UIFlag41Text='PORT' then begin
                              ImpoFlag := word(LeadingNumber(copy(ImpoFlag8Text, 6, 1)));
                              if ImpoFlag=0 then begin
                                ImpoFlag := 1;
                              end;
                            end else begin
                              if UIFlag41Text='BAUD' then begin
                                Total8 := (LeadingNumber(copy(ImpoFlag8Text, 6, 6))) * 10;
                              end else begin
                                if UIFlag41Text='DATA' then begin
                                  Val8 := word(LeadingNumber(copy(ImpoFlag8Text, 6, 1)));
                                end else begin
                                  if UIFlag41Text='STOP' then begin
                                    Val10 := word(LeadingNumber(copy(ImpoFlag8Text, 6, 1)));
                                  end else begin
                                    if UIFlag41Text='PARITY' then begin
                                      Val12 := ImpoFlag14;
                                    end else begin
                                      if UIFlag41Text='XONXOFF' then begin
                                        UIFlag41Text := UpperText(copy(ImpoFlag8Text, 9, 3));
                                        Val14 := byte(UIFlag41Text='ON');
                                      end else begin
                                        if UIFlag41Text='CTSRTS' then begin
                                          UIFlag41Text := UpperText(copy(ImpoFlag8Text, 8, 3));
                                          Val16 := byte(UIFlag41Text='ON');
                                        end else begin
                                          if UIFlag41Text='DTRHANG' then begin
                                            UIFlag41Text := UpperText(copy(ImpoFlag8Text, 9, 3));
                                            FidoFlag25 := byte(UIFlag41Text='ON');
                                            if FidoFlag25=0 then begin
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
      Slot10[ImpoFlag].v := Total8;
    end;
    if Val8<>0 then begin
      Slot11[ImpoFlag].v := Val8;
    end;
    if Val10<>0 then begin
      Slot13[ImpoFlag].v := Val10;
    end;
    if Val12<>32 then begin
      Slot12[ImpoFlag].v := Val12;
    end;
    Slot41[ImpoFlag].v := Val16;
    Slot40[ImpoFlag].v := Val14;
    close(PhonStream);
  end;
  if ImpoFlag7<>0 then begin
    TimeTermUtil4('Hello '+WordAt(InfoArea174, 1)+' do you like intelligent programs', 30, 1);
  end;
end;
{ Window for WOOOUUWW. }
procedure ShowImportPB2;
begin
  ImpoFlag8Text := UpperText(InfoArea174);
  CallNum := 0;
  if (pos(GetStrUtil14('˜¨V.jäm›'#5'\', 5132, -1161937506), ImpoFlag8Text))<>0 then begin
    CallNum := 1;
  end else begin
    if (pos(GetStrUtil14('¢kï'#10'ŒùBN[Á', 37154, -1161940053), ImpoFlag8Text))<>0 then begin
      CallNum := 2;
    end else begin
      if (pos(GetStrUtil14('∞q—-…¢û]*Ö?Òø±', 44759, -1161950240), ImpoFlag8Text))<>0 then begin
        CallNum := 3;
      end else begin
        if (pos(GetStrUtil14('®'#20#8']9ä8Mπ'#17'j', 85795, -1161937621), ImpoFlag8Text))<>0 then begin
          CallNum := 4;
        end else begin
          if (pos(GetStrUtil14('Ÿ¢Do'#255'fnâñ<J?ê≥F', 49650, -1161951061), ImpoFlag8Text))<>0 then begin
            CallNum := 5;
          end else begin
            if (pos(GetStrUtil14(#27'V6Q{ƒ'#255'»ÅªK'#26, 85025, -1161939284), ImpoFlag8Text))<>0 then begin
              CallNum := 6;
            end else begin
              if ((pos(GetStrUtil14(#26't'#26#24'◊´', 15944, -1161943627), ImpoFlag8Text))<>0) and ((pos(GetStrUtil14(
  #16'¡EU(',
74354, -1161944996), ImpoFlag8Text))<>0) then begin
                CallNum := 7;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
  if CallNum<>0 then begin
    OpenWindow(CentreCol - 38, 6, CentreCol + 38, 13, TranFlag4, TranFlag4, 3, 1, TranFlag4 or 128, ' WOOOUUWW ');
    UserFlag50 := TranFlag5;
    if CallNum=7 then begin
      UIFlag41 := 0;
    end else begin
      UIFlag41Text := 'You are listed here as a programmer of';
    end;
    case CallNum of
      1: begin
        ImpoFlag8Text := GetStrUtil14(''''#8'æià≠Wéh∫', 39784, -1161950040);
      end;
      2: begin
        ImpoFlag8Text := GetStrUtil14('ú'#21'1.·', 69467, -1161943652);
      end;
      3: begin
        ImpoFlag8Text := GetStrUtil14(#21'îE„Ù;', 7554, -1161938522);
      end;
      4: begin
        ImpoFlag8Text := GetStrUtil14('∞¯¡Ø'#14#0'≥â', 27804, -1161940061);
      end;
      5: begin
        ImpoFlag8Text := GetStrUtil14('x'#25'≠j+I5', 82227, -1161936943);
      end;
      6: begin
        ImpoFlag8Text := GetStrUtil14('≤EP'#30#127'Çr.¿GÙ|ËÛÉ‚8„', 64572, -1161947643);
      end;
      7: begin
        ImpoFlag8Text := GetStrUtil14(
#26'°≥iœ«z”'#9'ñóc*8Mq™û.•sŒòDˆÌb'#19'`å¡LNL'#15'Ö6'#21')¨ßu'#255') )≠}n…'#5'ôÇ{r•+±a%'#17'ñ(}%', 85204, -1161915933);
      end;
    end;
    WriteAt(5, 3, UIFlag41Text+ImpoFlag8Text);
    WriteAt(5, 4, 'Hope that you will find Terminate interesting');
    ReadKeyCode;
    LastKey := 0;
    CloseWindow;
  end;
end;
end.
