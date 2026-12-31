{ Import: Portal of Power. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ImportPB;
interface
uses Imports;
procedure ImportPBReadBlockPassword;
procedure ShowImportPB2;
implementation

procedure ImportPBReadBlockPassword;
var
  Temp: TByteArray10;
  Num: word;
  Num2: word;
  Num3: word;
  Num4: word;
  Temp2: TByteArray128;
  Temp3: TByteArray34;
  Temp4: TByteArray1;
  Temp5: TByteArray23;
  Temp6: TByteArray1;
  Temp7: TByteArray127;
  Num5: word;
  Total: longint;
  Value: byte;
  Letter: char;
  Letter2: char;
  Flag: boolean;
  Flag2: boolean;
  Temp8: TFields12 absolute Temp2;
  Temp9: TFields13 absolute Temp2;
  Temp10: TFields3 absolute Num;
  Temp11: TItems absolute Temp;
  Temp12: TFields12 absolute Temp7;
  Temp13: TByteArray23 absolute Temp5;
  Temp14: TFields14 absolute Temp7;
  Temp15: TItems2 absolute Temp5;
  Temp16: TItems3 absolute Temp3;

begin
  ImpoArea := false;
  PbFiArea2 := 'PORTAL.CFG';
  FindFirst(PbFiArea2, 32, PbSeArea409);                              { Start the directory search. }
  if (DosStatus=0) and (NodeArea13=10240) then begin
    FileArea14 := FaxArea8;
    FaxArea8 := chr(192);
    assign(ImpoArea12, PbFiArea2);
    reset(ImpoArea12, 1);
    FaxArea8 := FileArea14;
    if ioresult=0 then begin
      TermKeysUpdateTermKeys19('Importing from Portal of Power', 1);
      {$I+}seek(ImpoArea12, 162); {$I-}
      {$I+}blockread(ImpoArea12, PbFiArea2, 45); {$I-}
      NodeArea10 := ApmiApmoGetApmiApmo9(PbFiArea2);
      {$I+}seek(ImpoArea12, 564); {$I-}
      {$I+}blockread(ImpoArea12, PbFiArea2, 41); {$I-}
      ImpoArea11 := ApmiApmoGetApmiApmo9(PbFiArea2)+'NODELIST.*';
      {$I+}seek(ImpoArea12, 646); {$I-}
      {$I+}blockread(ImpoArea12, PbFiArea2, 80); {$I-}
      for CallArea4 := 0 to 9 do begin
        CnstArea19View[CallArea4+1].a := ord(PbFiArea2View[CallArea4*8+0])+ord(PbFiArea2View[CallArea4*8+1])*256;
        CnstArea21View[CallArea4+1].a := ord(PbFiArea2View[CallArea4*8+1+1])+ord(PbFiArea2View[CallArea4*8+3])*256;
        CnstArea22View[CallArea4+1].a := ord(PbFiArea2View[CallArea4*8+4])+ord(PbFiArea2View[CallArea4*8+5])*256;
        CnstArea55View[CallArea4+1].a := ord(PbFiArea2View[CallArea4*8+6])+ord(PbFiArea2View[CallArea4*8+7])*256;
      end;
      {$I+}seek(ImpoArea12, 777); {$I-}
      {$I+}blockread(ImpoArea12, PbFiArea2, 36); {$I-}
      ImpoArea9 := PbFiArea2;
      {$I+}seek(ImpoArea12, 798); {$I-}
      {$I+}blockread(ImpoArea12, PbFiArea2, 41); {$I-}
      PbSeArea353 := PbFiArea2;
      {$I+}seek(ImpoArea12, 1149); {$I-}
      {$I+}blockread(ImpoArea12, PbFiArea2, 45); {$I-}
      UserArea63 := ApmiApmoGetApmiApmo9(PbFiArea2);
      {$I+}seek(ImpoArea12, 3465); {$I-}
      {$I+}blockread(ImpoArea12, PbFiArea2, 3); {$I-}
      if PbFiArea2Ch<>#0 then begin
        ImpoArea4 := PbFiArea2Ch;
      end;
      CallArea5 := word(ord(ImpoArea2));
      CallArea5 := CallArea5*256;
      ImpoArea4View[ord(ImpoArea4)].a := word(ord(UserArea16))+CallArea5;
      ImpoArea := true;
      {$I+}close(ImpoArea12); {$I-}
    end;
  end;
  if length(GetEnv('FD'))<>0 then begin
    PbFiArea2 := ApmiApmoGetApmiApmo9(GetEnv('FD'))+'SETUP.FD';
    FindFirst(PbFiArea2, 32, PbSeArea409);                            { Start the directory search. }
    if (DosStatus=0) and (NodeArea13=14699) then begin
      FileArea14 := FaxArea8;
      FaxArea8 := chr(192);
      assign(ImpoArea12, PbFiArea2);
      reset(ImpoArea12, 1);
      FaxArea8 := FileArea14;
      if ioresult=0 then begin
        TermKeysUpdateTermKeys19('Importing from Frontdoor', 1);
        {$I+}seek(ImpoArea12, 476); {$I-}
        {$I+}blockread(ImpoArea12, PbFiArea2, 3); {$I-}
        ImpoArea4 := ImpoArea2;
        case PbFiArea2Ch of
          #24: begin
            ImpoArea4View[ord(ImpoArea4)].a := 2400;
          end;
          #48: begin
            ImpoArea4View[ord(ImpoArea4)].a := 4800;
          end;
          #96: begin
            ImpoArea4View[ord(ImpoArea4)].a := 9600;
          end;
          #19: begin
            ImpoArea4View[ord(ImpoArea4)].a := 19200;
          end;
          #38: begin
            ImpoArea4View[ord(ImpoArea4)].a := 38400;
          end;
        else
          ImpoArea4View[ord(ImpoArea4)].a := 1200;
        end;
        {$I+}seek(ImpoArea12, 9406); {$I-}
        PbFiArea2Ch := chr(0);
        repeat
          {$I+}blockread(ImpoArea12, InfoArea4, 1); {$I-}
          if InfoArea4<>#0 then begin
            PbFiArea2 := PbFiArea2+InfoArea4;
          end;
        until (InfoArea4=#0) or (PbFiArea2Ch='2');
        NodeArea17 := ApmiApmoGetApmiApmo9(PbFiArea2);
        assign(Temp8, NodeArea17+'PASSWORD.FD');                      { Associate the file with its DOS name. }
        reset(Temp8, 18);
        if ioresult=0 then begin
          if SetTermKeys('PASSWORD.TXT', 1) then begin
            {$I+}writeln(PbFiArea18, #13#10'% Imported from Frontdoor '+MenuFmtGetMenuFmt6+' '+MenuFmtReadTime2+#13#10);
  {$I-}
            {$I+}while not eof(Temp8) do begin{$I-}
              {$I+}read(Temp9, Num4); {$I-}
              CallArea4 := 1;
              while (Temp10.f[CallArea4+1]<>0) and (CallArea4<9) do begin
                inc(CallArea4);
              end;
              ImpoArea3 := Temp11;
              if Num=0 then begin
                PbFiArea2Ch := chr(0);
              end else begin
                PbFiArea2 := '.'+LongStr(Num);
              end;
              {$I+}writeln(PbFiArea18, PadRight(LongStr(Num4)+':'+LongStr(Num3)+'/'+LongStr(Num2)+PbFiArea2, 20)+' '+
    copy(ImpoArea3, 1, CallArea4)); {$I-}
            end;
            {$I+}close(PbFiArea18); {$I-}
          end;
          {$I+}close(Temp8); {$I-}
        end;
        assign(Temp12, NodeArea17+'MODEM'+GetEnv('TASK')+'.FD');      { Associate the file with its DOS name. }
        reset(Temp12, 58);
        if ioresult=0 then begin
          CallArea4 := 0;
          {$I+}while not eof(Temp12) and (CallArea4<5) do begin{$I-}
            inc(CallArea4);
            {$I+}read(Temp14, Temp13); {$I-}
            SetuArea12 := 1;
            while (Temp6[SetuArea12]<>0) and (SetuArea12<4) do begin
              inc(SetuArea12);
            end;
            ImpoArea3 := Temp15;
            { Extract the required part of the string. }
            CnstArea56View[CallArea4].a := copy(ImpoArea3, 1, SetuArea12);
            SetuArea12 := 1;
            while (Temp4[SetuArea12]<>0) and (SetuArea12<20) do begin
              inc(SetuArea12);
            end;
            ImpoArea3 := Temp16;
          end;
        end;
        {$I+}seek(ImpoArea12, 9761); {$I-}
        PbFiArea2Ch := chr(0);
        repeat
          {$I+}blockread(ImpoArea12, InfoArea4, 1); {$I-}
          if InfoArea4<>#0 then begin
            PbFiArea2 := PbFiArea2+InfoArea4;
          end;
        until (InfoArea4=#0) or (PbFiArea2Ch='2');
        UserArea63 := ApmiApmoGetApmiApmo9(PbFiArea2);
        {$I+}seek(ImpoArea12, 9903); {$I-}
        PbFiArea2Ch := chr(0);
        repeat
          {$I+}blockread(ImpoArea12, InfoArea4, 1); {$I-}
          if InfoArea4<>#0 then begin
            PbFiArea2 := PbFiArea2+InfoArea4;
          end;
        until (InfoArea4=#0) or (PbFiArea2Ch='2');
        { Extract the required part of the string. }
        ImpoArea11 := copy(ApmiApmoGetApmiApmo9(PbFiArea2)+'NODELIST.*', 1, 50);
        {$I+}seek(ImpoArea12, 9976); {$I-}
        {$I+}blockread(ImpoArea12, PbFiArea2, 80); {$I-}
        for CallArea4 := 0 to 9 do begin
          CnstArea19View[CallArea4+1].a := ord(PbFiArea2View[CallArea4*8+0])+ord(PbFiArea2View[CallArea4*8+1])*256;
          CnstArea21View[CallArea4+1].a := ord(PbFiArea2View[CallArea4*8+1+1])+ord(PbFiArea2View[CallArea4*8+3])*256;
          CnstArea22View[CallArea4+1].a := ord(PbFiArea2View[CallArea4*8+4])+ord(PbFiArea2View[CallArea4*8+5])*256;
          CnstArea55View[CallArea4+1].a := ord(PbFiArea2View[CallArea4*8+6])+ord(PbFiArea2View[CallArea4*8+7])*256;
        end;
        {$I+}seek(ImpoArea12, 10069); {$I-}
        PbFiArea2Ch := chr(0);
        repeat
          {$I+}blockread(ImpoArea12, InfoArea4, 1); {$I-}
          if InfoArea4<>#0 then begin
            PbFiArea2 := PbFiArea2+InfoArea4;
          end;
        until (InfoArea4=#0) or (PbFiArea2Ch=#30);
        ImpoArea9 := PbFiArea2;
        {$I+}seek(ImpoArea12, 11337); {$I-}
        PbFiArea2Ch := chr(0);
        repeat
          {$I+}blockread(ImpoArea12, InfoArea4, 1); {$I-}
          if InfoArea4<>#0 then begin
            PbFiArea2 := PbFiArea2+InfoArea4;
          end;
        until (InfoArea4=#0) or (PbFiArea2Ch='(');
        PbSeArea353 := PbFiArea2;
        {$I+}seek(ImpoArea12, 11377); {$I-}
        PbFiArea2Ch := chr(0);
        repeat
          {$I+}blockread(ImpoArea12, InfoArea4, 1); {$I-}
          if InfoArea4<>#0 then begin
            PbFiArea2 := PbFiArea2+InfoArea4;
          end;
        until (InfoArea4=#0) or (PbFiArea2Ch=#20);
        PbSeArea354 := copy(PbFiArea2, 1, 41);                        { Extract the required part of the string. }
        {$I+}seek(ImpoArea12, 12332); {$I-}
        PbFiArea2Ch := chr(0);
        repeat
          {$I+}blockread(ImpoArea12, InfoArea4, 1); {$I-}
          if InfoArea4<>#0 then begin
            PbFiArea2 := PbFiArea2+InfoArea4;
          end;
        until (InfoArea4=#0) or (PbFiArea2Ch='2');
        InfoArea5 := ApmiApmoGetApmiApmo9(PbFiArea2);
        {$I+}seek(ImpoArea12, 12392); {$I-}
        PbFiArea2Ch := chr(0);
        repeat
          {$I+}blockread(ImpoArea12, InfoArea4, 1); {$I-}
          if InfoArea4<>#0 then begin
            PbFiArea2 := PbFiArea2+InfoArea4;
          end;
        until (InfoArea4=#0) or (PbFiArea2Ch='2');
        SetuArea91 := ApmiApmoGetApmiApmo9(PbFiArea2);
        {$I+}close(ImpoArea12); {$I-}
        ImpoArea := true;
      end;
    end;
  end;
  if length(GetEnv('RA'))<>0 then begin
    PbFiArea2 := ApmiApmoGetApmiApmo9(GetEnv('RA'))+'CONFIG.RA';
    FindFirst(PbFiArea2, 32, PbSeArea409);                            { Start the directory search. }
    if DosStatus=0 then begin
      assign(ImpoArea12, PbFiArea2);
      FileArea14 := FaxArea8;
      FaxArea8 := chr(64);
      reset(ImpoArea12, 1);
      FaxArea8 := FileArea14;
      if ioresult=0 then begin
        if NodeArea13=3186 then begin
          TermKeysUpdateTermKeys19('Importing from RemoteAccess 1.11', 1);
          {$I+}seek(ImpoArea12, 2); {$I-}
          {$I+}blockread(ImpoArea12, PbFiArea2, 3); {$I-}
          if PbFiArea2Ch<>#0 then begin
            ImpoArea4 := PbFiArea2Ch;
          end;
          CallArea5 := word(ord(ImpoArea2));
          CallArea5 := CallArea5*256;
          ImpoArea4View[ord(ImpoArea4)].a := word(ord(UserArea16))+CallArea5;
        end;
        {$I+}seek(ImpoArea12, 934); {$I-}
        {$I+}blockread(ImpoArea12, PbFiArea2, 41); {$I-}
        ImpoArea11 := ApmiApmoGetApmiApmo9(PbFiArea2)+'NODELIST.*';
        {$I+}seek(ImpoArea12, 1178); {$I-}
        {$I+}blockread(ImpoArea12, PbFiArea2, 80); {$I-}
        for CallArea4 := 0 to 9 do begin
          CnstArea19View[CallArea4+1].a := ord(PbFiArea2View[CallArea4*8+0])+ord(PbFiArea2View[CallArea4*8+1])*256;
          CnstArea21View[CallArea4+1].a := ord(PbFiArea2View[CallArea4*8+1+1])+ord(PbFiArea2View[CallArea4*8+3])*256;
          CnstArea22View[CallArea4+1].a := ord(PbFiArea2View[CallArea4*8+4])+ord(PbFiArea2View[CallArea4*8+5])*256;
          CnstArea55View[CallArea4+1].a := ord(PbFiArea2View[CallArea4*8+6])+ord(PbFiArea2View[CallArea4*8+7])*256;
        end;
        {$I+}seek(ImpoArea12, 1374); {$I-}
        {$I+}blockread(ImpoArea12, PbFiArea2, 36); {$I-}
        ImpoArea9 := PbFiArea2;
        ImpoArea := true;
        {$I+}seek(ImpoArea12, 2503); {$I-}
        {$I+}blockread(ImpoArea12, PbFiArea2, 41); {$I-}
        PbSeArea353 := PbFiArea2;
        {$I+}close(ImpoArea12); {$I-}
      end;
      if NodeArea13=6331 then begin
        TermKeysUpdateTermKeys19('Importing from RemoteAccess 2.0x', 1);
        { Associate the file with its DOS name. }
        assign(ImpoArea12, ApmiApmoGetApmiApmo9(GetEnv('RA'))+'MODEM.RA');
        FileArea14 := FaxArea8;
        FaxArea8 := chr(64);
        reset(ImpoArea12, 1);
        FaxArea8 := FileArea14;
        if ioresult=0 then begin
          {$I+}blockread(ImpoArea12, PbFiArea2, 12); {$I-}
          ImpoArea4 := PbFiArea2Ch;
          ImpoArea4View[ord(ImpoArea4)].a := word(DgroArea189)+DgroArea190*256;
          {$I+}close(ImpoArea12); {$I-}
        end;
      end;
    end;
  end;
  if length(GetEnv('SBBS'))<>0 then begin
    PbFiArea2 := ApmiApmoGetApmiApmo9(GetEnv('SBBS'))+'CONFIG.BBS';
    FindFirst(PbFiArea2, 32, PbSeArea409);                            { Start the directory search. }
    if (DosStatus=0) and (NodeArea13=9711) then begin
      assign(ImpoArea12, PbFiArea2);
      FileArea14 := FaxArea8;
      FaxArea8 := chr(64);
      reset(ImpoArea12, 1);
      FaxArea8 := FileArea14;
      if ioresult=0 then begin
        TermKeysUpdateTermKeys19('Importing from SuperBBS', 1);
        {$I+}blockread(ImpoArea12, PbFiArea2, 4); {$I-}
        if PbFiArea2Ch<>#0 then begin
          ImpoArea4 := PbFiArea2Ch;
        end;
        CallArea5 := word(DgroArea186);
        CallArea5 := CallArea5*256;
        ImpoArea4View[ord(ImpoArea4)].a := word(ord(ImpoArea2))+CallArea5;
        {$I+}seek(ImpoArea12, 766); {$I-}
        {$I+}blockread(ImpoArea12, PbFiArea2, 36); {$I-}
        ImpoArea9 := PbFiArea2;
        ImpoArea := true;
        {$I+}close(ImpoArea12); {$I-}
        { Associate the file with its DOS name. }
        assign(ImpoArea12, ApmiApmoGetApmiApmo9(GetEnv('SBBS'))+'SCONFIG.BBS');
        FileArea14 := FaxArea8;
        FaxArea8 := chr(64);
        reset(ImpoArea12, 1);
        FaxArea8 := FileArea14;
        if ioresult=0 then begin
          seek(ImpoArea12, 2250);
          blockread(ImpoArea12, PbFiArea2, 41);
          PbSeArea353 := PbFiArea2;
          seek(ImpoArea12, 2547);
          blockread(ImpoArea12, PbFiArea2, 41);                       { Read the next block. }
          ImpoArea11 := ApmiApmoGetApmiApmo9(PbFiArea2)+'NODELIST.*';
          close(ImpoArea12);
          NodeArea7 := ioresult;
        end;
      end;
    end;
  end;
  FidoArea9 := false;
  FindFirst('T-IMPORT.CFG', 32, PbSeArea409);
  if DosStatus=0 then begin                                           { Check the DOS return code. }
    FidoArea9 := true;
    assign(PbFiArea18, 'T-IMPORT.CFG');
    if FidoArea9 then begin
      TermKeysUpdateTermKeys19('Terminate auto configuration', 1);
    end;
  end else begin
    FindFirst('BINKLEY.CFG', 32, PbSeArea409);
    if DosStatus=0 then begin
      FidoArea9 := true;
      assign(PbFiArea18, 'BINKLEY.CFG');                              { Associate the file with its DOS name. }
    end else if length(GetEnv('BINKLEY'))<>0 then begin
      FindFirst(ApmiApmoGetApmiApmo9(GetEnv('BINKLEY'))+'BINKLEY.CFG', 32, PbSeArea409);
      if DosStatus=0 then begin
        FidoArea9 := true;
        assign(PbFiArea18, ApmiApmoGetApmiApmo9(GetEnv('BINKLEY'))+'BINKLEY.CFG');
      end;
    end else if length(GetEnv('BT'))<>0 then begin
      FindFirst(ApmiApmoGetApmiApmo9(GetEnv('BT'))+'BINKLEY.CFG', 32, PbSeArea409);
      if DosStatus=0 then begin
        FidoArea9 := true;
        { Associate the file with its DOS name. }
        assign(PbFiArea18, ApmiApmoGetApmiApmo9(GetEnv('BT'))+'BINKLEY.CFG');
      end;
    end;
    if FidoArea9 then begin
      TermKeysUpdateTermKeys19('Importing from BinkleyTerm', 1);
    end;
  end;
  if FidoArea9 then begin
    reset(PbFiArea18);
    if ioresult=0 then begin
      SetuArea12 := 0;
      Num5 := 0;
      {$I+}while not eof(PbFiArea18) do begin{$I-}
        {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
        if (PbFiArea2Ch<>#0) and (UserArea16<>';') then begin
          ImpoArea3 := UpdateApmiApmo4(PbFiArea2);
          if WordAt(ImpoArea3, 1)='PORT' then begin
            ImpoArea4 := char(LeadingNumber(WordAt(ImpoArea3, 2)));
          end else if WordAt(ImpoArea3, 1)='BAUD' then begin
            ImpoArea4View[ord(ImpoArea4)].a := LeadingNumber(WordAt(ImpoArea3, 2));
          end else if WordAt(ImpoArea3, 1)='IRQ' then begin
            HostArea25View[ord(ImpoArea4)].a := char(LeadingNumber(WordAt(ImpoArea3, 2)));
          end else if WordAt(ImpoArea3, 1)='SYSTEM' then begin
            { Extract the required part of the string. }
            PbSeArea353 := copy(StrUtilCopyText6(PbFiArea2, 7), 1, 41);
            UserArea64 := copy(StrUtilCopyText6(PbFiArea2, 7), 1, 31);
          end else if (WordAt(ImpoArea3, 1)='SYSOP') or (WordAt(ImpoArea3, 1)='USERNAME') then begin
            ImpoArea9 := copy(TrimLeft(SkipWord(PbFiArea2, 1)), 1, 51);
            ImpoArea := true;
          end else if WordAt(ImpoArea3, 1)='NETFILE' then begin
            UserArea63 := copy(WordAt(ImpoArea3, 2), 1, 45);
          end else if WordAt(ImpoArea3, 1)='HOLD' then begin
            NodeArea10 := copy(ApmiApmoGetApmiApmo9(WordAt(ImpoArea3, 2)), 1, 45);
          end else if WordAt(ImpoArea3, 1)='NODELIST' then begin
            { Extract the required part of the string. }
            ImpoArea11 := copy(ApmiApmoGetApmiApmo9(WordAt(ImpoArea3, 2))+'NODELIST.*', 1, 45);
          end else if WordAt(ImpoArea3, 1)='BOSSPHONE' then begin
            PbSeArea379 := copy(WordAt(ImpoArea3, 2), 1, 25);
          end else if WordAt(ImpoArea3, 1)='BOSSPWD' then begin
            ImpoArea10 := copy(WordAt(ImpoArea3, 2), 1, 8);
          end else if WordAt(ImpoArea3, 1)='BOSS' then begin
            PbSeArea378 := copy(WordAt(PbFiArea2, 2), 1, 16);
          end else if WordAt(ImpoArea3, 1)='INTERNET' then begin
            PbSeArea368 := copy(WordAt(PbFiArea2, 2), 1, 50);
          end else if WordAt(ImpoArea3, 1)='INIT' then begin
            ImpoArea5 := copy(WordAt(PbFiArea2, 2), 1, 50);           { Extract the required part of the string. }
            if ImpoArea6=124 then begin
              delete(ImpoArea5, 1, 1);
            end;
          end else if (WordAt(ImpoArea3, 1)='SCRIPT') and (Num5<20) then begin
            inc(Num5);
            with PView(@CnstArea57View[Num5].a)^ do begin
              FieldValue := StrUtilGetStrUtil43(WordAt(ImpoArea3, 2));
              FieldData := copy(WordAt(ImpoArea3, 3), 1, 8);
              FieldData2 := ReplaceChars(copy(WordAt(PbFiArea2, 4), 1, 41), [95], 32);
            end;
          end else if WordAt(ImpoArea3, 1)='PREFIX' then begin
            ImpoArea7 := copy(WordAt(PbFiArea2, 2), 1, 30);           { Extract the required part of the string. }
            if ImpoArea8=124 then begin
              delete(ImpoArea7, 1, 1);
            end;
          end else if (WordAt(ImpoArea3, 1)='ADDRESS') and (SetuArea12<10) then begin
            inc(SetuArea12);
            ClearTermKeys(WordAt(ImpoArea3, 2), CnstArea19View[SetuArea12].a);
          end else if WordAt(ImpoArea3, 1)='EDITOR' then begin
            PbSeArea129 := copy(StrUtilCopyText6(PbFiArea2, 7), 1, 47);
          end else if WordAt(ImpoArea3, 1)='LISTER' then begin
            { Extract the required part of the string. }
            PbSeArea130 := copy(StrUtilCopyText6(PbFiArea2, 7), 1, 47);
          end;
        end;
      end;
      close(PbFiArea18);
    end;
  end;
  FidoArea9 := false;
  FindFirst('GOLDED.CFG', 32, PbSeArea409);
  if DosStatus=0 then begin
    FidoArea9 := true;
    assign(PbFiArea18, 'GOLDED.CFG');                                 { Associate the file with its DOS name. }
  end else if length(GetEnv('GOLDED'))<>0 then begin
    FindFirst(ApmiApmoGetApmiApmo9(GetEnv('GOLDED'))+'GOLDED.CFG', 32, PbSeArea409);
    if DosStatus=0 then begin
      FidoArea9 := true;
      assign(PbFiArea18, ApmiApmoGetApmiApmo9(GetEnv('GOLDED'))+'GOLDED.CFG');
    end;
  end;
  if FidoArea9 then begin
    reset(PbFiArea18);
    if ioresult=0 then begin                                          { Check the file operation. }
      TermKeysUpdateTermKeys19('Importing from Golded', 1);
      CallArea4 := 1;
      SetuArea12 := 0;
      PbFiArea := 0;
      HostArea55 := 0;
      {$I+}while not eof(PbFiArea18) do begin{$I-}
        {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
        if (PbFiArea2Ch<>#0) and (UserArea16<>';') then begin
          ImpoArea3 := UpdateApmiApmo4(PbFiArea2);
          if (WordAt(ImpoArea3, 1)='USERNAME') and (PbFiArea<10) then begin
            inc(PbFiArea);
            { Extract the required part of the string. }
            CnstArea32View[PbFiArea].a := copy(StrUtilCopyText6(PbFiArea2, 9), 1, 51);
            ImpoArea := true;
          end else if ((WordAt(ImpoArea3, 1)='ADDRESS') or (WordAt(ImpoArea3, 1)='AKA')) and (SetuArea12<10) then begin
            inc(SetuArea12);
            ClearTermKeys(WordAt(ImpoArea3, 2), CnstArea19View[SetuArea12].a);
          end else if WordAt(ImpoArea3, 1)='NODEPATH' then begin
            HostArea55View := ApmiApmoGetApmiApmo9(WordAt(ImpoArea3, 2));
          end else if (WordAt(ImpoArea3, 1)='NODELIST') and (CallArea4<8) then begin
            inc(CallArea4);
            NodeArea14 := ZeroPad(LeadingNumber(ApmiApmoGetApmiApmo5(WordAt(ImpoArea3, 2))), 3);
            if (ImpoArea13 in [48..57]) and (ImpoArea14 in [48..57]) and (ImpoArea15 in [48..57]) then begin
              { Extract the required part of the string. }
              CnstArea26View[CallArea4].a := copy(HostArea55View+ApmiApmoGetApmiApmo7(WordAt(ImpoArea3, 2))+'.*', 1, 45);
            end else begin
              CnstArea26View[CallArea4].a := copy(HostArea55View+WordAt(ImpoArea3, 2), 1, 45);
            end;
          end;
        end;
      end;
      close(PbFiArea18);
    end;
  end;
  assign(PbFiArea18, 'TELIX.CNF');                                    { Associate the file with its DOS name. }
  reset(PbFiArea18);
  if ioresult=0 then begin
    Total := 0;
    Value := 0;
    Letter := chr(0);
    Letter2 := chr(32);
    Flag := false;
    Flag2 := true;
    TermKeysUpdateTermKeys19('Importing from Telix', 1);
    CallArea4 := 1;
    SetuArea12 := 0;
    PbFiArea := 0;
    HostArea55 := 0;
    {$I+}while not eof(PbFiArea18) do begin{$I-}
      {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
      if (PbFiArea2Ch<>#0) and (UserArea16<>';') then begin
        { Locate the text in the string. }
        ImpoArea3 := UpdateApmiApmo4(copy(PbFiArea2, 1, pos('=', PbFiArea2)-1));
        if ImpoArea3='MINIT' then begin
          ImpoArea5 := copy(PbFiArea2, 8, ord(PbFiArea2Ch)-8);
        end else if ImpoArea3='MHANG' then begin
          ModeArea44 := copy(PbFiArea2, 8, ord(PbFiArea2Ch)-8);
        end else if ImpoArea3='DPREF' then begin
          ImpoArea7 := copy(PbFiArea2, 8, ord(PbFiArea2Ch)-8);
        end else if ImpoArea3='DPREF2' then begin
          PbSeArea92 := copy(PbFiArea2, 9, ord(PbFiArea2Ch)-9);
        end else if ImpoArea3='DPREF3' then begin
          PbSeArea94 := copy(PbFiArea2, 9, ord(PbFiArea2Ch)-9);       { Extract the required part of the string. }
        end else if ImpoArea3='CONNECT' then begin
          DialArea44 := copy(PbFiArea2, 10, ord(PbFiArea2Ch)-10);
        end else if ImpoArea3='BUSY1' then begin
          PbSeArea109 := copy(PbFiArea2, 8, ord(PbFiArea2Ch)-8);
        end else if ImpoArea3='BUSY2' then begin
          PbSeArea110 := copy(PbFiArea2, 8, ord(PbFiArea2Ch)-8);
        end else if ImpoArea3='BUSY3' then begin
          PbSeArea111 := copy(PbFiArea2, 8, ord(PbFiArea2Ch)-8);
        end else if ImpoArea3='BUSY4' then begin
          PbSeArea112 := copy(PbFiArea2, 8, ord(PbFiArea2Ch)-8);      { Extract the required part of the string. }
        end else if ImpoArea3='PORT' then begin
          ImpoArea4 := char(LeadingNumber(copy(PbFiArea2, 6, 1)));
          if ImpoArea4=#0 then begin
            ImpoArea4 := chr(1);
          end;
        end else if ImpoArea3='BAUD' then begin
          Total := LeadingNumber(copy(PbFiArea2, 6, 6))*10;
        end else if ImpoArea3='DATA' then begin
          Value := LeadingNumber(copy(PbFiArea2, 6, 1));
        end else if ImpoArea3='STOP' then begin
          Letter := char(LeadingNumber(copy(PbFiArea2, 6, 1)));       { Extract the required part of the string. }
        end else if ImpoArea3='PARITY' then begin
          Letter2 := DgroArea192;
        end else if ImpoArea3='XONXOFF' then begin
          ImpoArea3 := UpdateApmiApmo4(copy(PbFiArea2, 9, 3));
          Flag := ImpoArea3='ON';
        end else if ImpoArea3='CTSRTS' then begin
          ImpoArea3 := UpdateApmiApmo4(copy(PbFiArea2, 8, 3));
          Flag2 := ImpoArea3='ON';
        end else if ImpoArea3='DTRHANG' then begin
          ImpoArea3 := UpdateApmiApmo4(copy(PbFiArea2, 9, 3));        { Extract the required part of the string. }
          FidoArea9 := ImpoArea3='ON';
          if not FidoArea9 then begin
            ModeArea43 := 0;
          end;
        end;
      end;
    end;
    if pointer(Total)<>nil then begin
      ImpoArea4View[ord(ImpoArea4)].a := Total;
    end;
    if Value<>0 then begin
      CnstArea6View[ord(ImpoArea4)].a := Value;
    end;
    if Letter<>#0 then begin
      CnstArea8View[ord(ImpoArea4)].a := Letter;
    end;
    if Letter2<>' ' then begin
      CnstArea7View[ord(ImpoArea4)].a := Letter2;
    end;
    PbSeArea22View[ord(ImpoArea4)].a := Flag2;
    PbSeArea21View[ord(ImpoArea4)].a := Flag;
    close(PbFiArea18);                                                { Release the file handle. }
  end;
  if ImpoArea then begin
    TermKeysUpdateTermKeys20('Hello '+WordAt(ImpoArea9, 1)+' do you like intelligent programs', 30, 1);
  end;
end;


procedure ShowImportPB2;

begin
  PbFiArea2 := UpdateApmiApmo4(ImpoArea9);
  CallArea4 := 0;
  { Locate the text in the string. }
  if pos(GetStrUtil14('˜¨V.jäm›'#5'\', 5132, -1161937506), PbFiArea2)<>0 then begin
    CallArea4 := 1;
  end else if pos(GetStrUtil14('¢kï'#10'ŒùBN[Á', 37154, -1161940053), PbFiArea2)<>0 then begin
    CallArea4 := 2;
  end else if (pos(GetStrUtil14('∞q—-…¢û]*Ö?Òø±', 44759, -1161950240), PbFiArea2)<>0) or (pos(GetStrUtil14('ÕÌà\ıÂ’¸Û6t—',
  82086,
    -1161940549), PbFiArea2)<>0) then begin
    CallArea4 := 3;
  end else if pos(GetStrUtil14('®'#20#8']9ä8Mπ'#17'j', 85795, -1161937621), PbFiArea2)<>0 then begin
    CallArea4 := 4;
  end else if pos(GetStrUtil14('Ÿ¢Doˇfnâñ<J?ê≥F', 49650, -1161951061), PbFiArea2)<>0 then begin
    CallArea4 := 5;
  end else if pos(GetStrUtil14(#27'V6Q{ƒˇ»ÅªK'#26, 85025, -1161939284), PbFiArea2)<>0 then begin
    CallArea4 := 6;
  end else if (pos(GetStrUtil14(#26't'#26#24'◊´', 15944, -1161943627), PbFiArea2)<>0) and (pos(GetStrUtil14(#16'¡EU(',
  74354,
    -1161944996), PbFiArea2)<>0) then begin
    CallArea4 := 7;
  end;
  if CallArea4<>0 then begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-38, 6, char(CentreCol+38), char(13), ProtArea11, ProtArea11, 3, 1, char(ord(ProtArea11) or 128),
  ' WOOOUUWW ');
    UserArea95 := ProtArea12;
    if CallArea4=7 then begin
      ImpoArea3Value := 0;
    end else begin
      ImpoArea3 := 'You are listed here as a programmer of ';
    end;
    case CallArea4 of
      1: begin
        PbFiArea2 := GetStrUtil14(''''#8'æià≠Wéh∫', 39784, -1161950040);
      end;
      2: begin
        PbFiArea2 := GetStrUtil14('ú'#21'1.·', 69467, -1161943652);
      end;
      3: begin
        PbFiArea2 := GetStrUtil14('·%ˆád,≈“'#3#8'C', 84165, -1161951168);
      end;
      4: begin
        PbFiArea2 := GetStrUtil14('∞¯¡Ø'#14#0'≥â', 27804, -1161940061);
      end;
      5: begin
        PbFiArea2 := GetStrUtil14('x'#25'≠j+I5', 82227, -1161936943);
      end;
      6: begin
        PbFiArea2 := GetStrUtil14('≤EP'#30#127'Çr.¿GÙ|ËÛÉ‚8„', 64572, -1161947643);
      end;
      7: begin
        PbFiArea2 := GetStrUtil14(
    #26'°≥iœ«z”'#9'ñóc*8Mq™û.•sŒòDˆÌb'#19'`å¡LNL'#15'Ö6'#21')¨ßuˇ) )≠}n…'#5'ôÇ{r•+±a%'#17'ñ(}%', 85204, -1161915933);
      end;
    end;
    WriteAt(5, 3, ImpoArea3+PbFiArea2);
    WriteAt(5, 4, 'Hope that you will find Terminate interesting');
    ScreSaveGetScreSave;
    LastKey := 0;                                                     { Check the keyboard input. }
    CloseWindow;
  end;
end;

end.
