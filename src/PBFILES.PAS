{ Phonebook import/export. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit PbFiles;
interface
uses Imports;
procedure PbFilesClearPbFiles(var Arg3);
procedure PbFilesUpdatePbFiles2;
implementation

{ Call fillchar and TFields. }
procedure PbFilesClearPbFiles(var Arg3);

begin
  fillchar(byte(Arg3), 247, 0);                                       { Initialise the work area. }
  TFields(Arg3).f := ModeArea6;
  TFields2(Arg3).f := 1;
  TFields3(Arg3).f := 1;
  TFields4(Arg3).f := StarArea30;
  TFields5(Arg3).f := IemsArea13;
  TFields6(Arg3).f := ProtArea14;
  TFields7(Arg3).f := 1;
  TFields8(Arg3).f := 1;
  TFields9(Arg3).f := 1;
  TFields10(Arg3).f := 0;
  TFields11(Arg3).f := 1440;
  TFields8(Arg3).f := SetuArea87;
end;


{ Associate a path with PbFiArea18. }
procedure PbFilesUpdatePbFiles2;
var
  Temp: TByteArray38;  { temp }
  Value: byte;
  Value2: byte;
  Temp2: TByteArray112;  { temp2 }
  Value3: byte;
  Temp3: TByteArray47;  { temp3 }
  Value4: byte;
  Value5: byte;
  Value6: byte;
  Temp4: TByteArray1;  { temp4 }
  Value7: byte;
  Value8: byte;
  Temp5: TByteArray14;  { temp5 }
  Value9: byte;
  Value10: byte;
  Value11: byte;
  Letter: char;  { letter }
  Letter2: char;  { letter2 }
  Letter3: char;  { letter3 }
  Letter4: char;  { letter4 }
  Letter5: char;  { letter5 }
  Letter6: char;  { letter6 }
  Temp6: TByteArray3;  { temp6 }
  Value12: byte;
  Value13: byte;
  Value14: byte;
  Temp7: TByteArray7;  { temp7 }
  Value15: byte;
  Value16: byte;
  Temp8: TByteArray1;  { temp8 }
  Value17: byte;
  Temp9: TByteArray1;  { temp9 }
  Value18: byte;
  Value19: byte;
  Value20: byte;
  Letter7: char;  { letter7 }
  Letter8: char;  { letter8 }
  Letter9: char;  { letter9 }
  Letter10: char;  { letter10 }
  Letter11: char;  { letter11 }
  Letter12: char;  { letter12 }
  Temp10: TByteArray8;  { temp10 }
  Value21: byte;
  Value22: byte;
  Value23: byte;
  Value24: byte;
  Temp11: TByteArray2;  { temp11 }
  Letter13: char;  { letter13 }
  Letter14: char;  { letter14 }
  Letter15: char;  { letter15 }
  Letter16: char;  { letter16 }
  Temp12: TByteArray8;  { temp12 }
  Value25: byte;
  Value26: byte;
  Temp13: TByteArray1;  { temp13 }
  Value27: byte;
  Temp14: TByteArray20;  { temp14 }
  Value28: byte;
  Value29: byte;
  Temp15: TStr5;  { temp15 }
  Num: word;
  Value30: byte absolute Temp15;
  Temp16: TCharArray6 absolute Temp15;

  { Read a block from ImpoArea12. }
  procedure PbFilesReadPhone;

  begin
    PbFiArea2 := 'TELIX.FON';
    if TermKeysGetTermKeys31(PbFiArea2, ' Enter Telix phone directory filename ', 0) and TermScrGetTermScr3(PbFiArea2, 80,
  1, 1) then begin
      assign(ImpoArea12, PbFiArea2);                                  { Associate the file with its DOS name. }
      reset(ImpoArea12, 1);
      if ioresult=0 then begin
        blockread(ImpoArea12, Value30, 64);
        Num := Value28*256+Value29;
        if Num>500-PbFiArea3 then begin
          Num := 500-PbFiArea3;
          TermKeysUpdateTermKeys19('Phonebook is full, not all will be imported', 1);
        end;
        for UserArea12 := 1 to Num do begin
          inc(PbFiArea3);
          getmem(FidoArea32View[PbFiArea3], 249);                     { Allocate the work area. }
          PWord(FidoArea32View[PbFiArea3])^ := 0;
          PbFilesClearPbFiles(PFields12(FidoArea32View[PbFiArea3])^.f);
          blockread(ImpoArea12, Value30, 86);
          if ioresult=0 then begin
            CallArea4 := 0;
            PbFiArea2Ch := chr(0);
            while (Temp16[CallArea4]<>#0) and (CallArea4<25) do begin
              PbFiArea2 := PbFiArea2+Temp16[CallArea4];
              inc(CallArea4);
            end;
            PFields12(FidoArea32View[PbFiArea3])^.f := PbFiArea2;
            CallArea4 := 25;
            PbFiArea2Ch := chr(0);
            while (Temp16[CallArea4]<>#0) and (CallArea4<42) do begin
              PbFiArea2 := PbFiArea2+Temp16[CallArea4];
              inc(CallArea4);
            end;
            PFields13(FidoArea32View[PbFiArea3])^.f := PbFiArea2;
            CallArea4 := 72;
            PbFiArea2Ch := chr(0);
            while (CallArea4<86) and (Temp16[CallArea4]<>#0) do begin
              PbFiArea2 := PbFiArea2+Temp16[CallArea4];
              inc(CallArea4);
            end;
            PFields14(FidoArea32View[PbFiArea3])^.f := TrimRight(PbFiArea2);
            PFields15(FidoArea32View[PbFiArea3])^.f := Value15;
            if Letter12 in ['0'..'9'] then begin
              FileArea19 := char(LeadingNumber(Letter12+Letter11));
              SessArea10 := char(LeadingNumber(Letter10+Letter9));
              PbFiArea20 := ord(SessArea10);
              PbFiArea19 := ord(FileArea19);
              UserArea75 := LeadingNumber(Letter8+Letter7);
              if FileArea19>'Z' then begin
                PbFiArea20 := UserArea75;
                UserArea75 := LeadingNumber(Letter12+Letter11);
                PbFiArea19 := ord(SessArea10);
              end else if FileArea19>#12 then begin
                PbFiArea20 := ord(FileArea19);
                PbFiArea19 := ord(SessArea10);
              end else if SessArea10>#12 then begin
                PbFiArea20 := ord(SessArea10);
                PbFiArea19 := ord(FileArea19);
              end;
              PFields16(FidoArea32View[PbFiArea3])^.f := DateToDays(UserArea75View3);
              if PFields16(FidoArea32View[PbFiArea3])^.f>=KeysArea23 then begin
                PFields16(FidoArea32View[PbFiArea3])^.f := 0;
              end;
            end;
            PFields17(FidoArea32View[PbFiArea3])^.f := Value20+Value19*256;
            case Letter14 of
              #0: begin
                PFields18(FidoArea32View[PbFiArea3])^.f := 300;
              end;
              #1: begin
                PFields18(FidoArea32View[PbFiArea3])^.f := 1200;
              end;
              #2: begin
                PFields18(FidoArea32View[PbFiArea3])^.f := 2400;
              end;
              #3: begin
                PFields18(FidoArea32View[PbFiArea3])^.f := 4800;
              end;
              #4: begin
                PFields18(FidoArea32View[PbFiArea3])^.f := 9600;
              end;
              #5: begin
                PFields18(FidoArea32View[PbFiArea3])^.f := 19200;
              end;
              #6: begin
                PFields18(FidoArea32View[PbFiArea3])^.f := 38400;
              end;
              #7: begin
                PFields18(FidoArea32View[PbFiArea3])^.f := 57600;
              end;
              #8: begin
                PFields18(FidoArea32View[PbFiArea3])^.f := 115200;
              end;
            end;
          end;
        end;
        close(ImpoArea12);                                            { Release the file handle. }
        NodeArea8 := ioresult;
        TermKeysUpdateTermKeys19('Imported '+LongStr(Num)+' entries', 1);
        TermKeysUpdateTermKeys20('Remember Telix has a bug with the date-format', 40, 1);
      end else begin
        TermKeysUpdateTermKeys19('File not found', 1);
      end;
    end;
  end;


  { Read a block from ImpoArea12. }
  procedure PbFilesSetPhone;

  begin
    PbFiArea2 := 'QMODEM.FON';
    if TermKeysGetTermKeys31(PbFiArea2, ' Enter Qmodem 4.3x phone directory filename ', 0) and TermScrGetTermScr3(
  PbFiArea2, 80, 1, 1) then begin
      assign(ImpoArea12, PbFiArea2);                                  { Associate the file with its DOS name. }
      reset(ImpoArea12, 1);
      if ioresult=0 then begin
        Num := 200;
        if Num>500-PbFiArea3 then begin
          Num := 500-PbFiArea3;
        end;
        PbFiArea := 0;
        for UserArea12 := 1 to Num do begin
          blockread(ImpoArea12, Value30, 118);
          if (Value30<>0) or (Value26<>0) then begin
            inc(PbFiArea3);
            getmem(FidoArea32View[PbFiArea3], 249);                   { Allocate the work area. }
            PWord(FidoArea32View[PbFiArea3])^ := 0;
            PbFilesClearPbFiles(PFields12(FidoArea32View[PbFiArea3])^.f);
            inc(PbFiArea);
            for CallArea4 := 1 to Value30 do begin
              PFields12(FidoArea32View[PbFiArea3])^.f := PFields12(FidoArea32View[PbFiArea3])^.f+Temp16[CallArea4];
            end;
            for CallArea4 := 31 to Value26+30 do begin
              PFields13(FidoArea32View[PbFiArea3])^.f := PFields13(FidoArea32View[PbFiArea3])^.f+Temp16[CallArea4];
            end;
            for CallArea4 := 88 to ord(Letter4)+87 do begin
              PFields14(FidoArea32View[PbFiArea3])^.f := PFields14(FidoArea32View[PbFiArea3])^.f+Temp16[CallArea4];
            end;
            PFields17(FidoArea32View[PbFiArea3])^.f := Value14+Value13*256;
            CallArea5 := word(Value5);
            CallArea5 := CallArea5*256;
            CallArea5 := word(Value4)*65536+CallArea5;
            PFields18(FidoArea32View[PbFiArea3])^.f := word(Value6)+CallArea5;
          end;
        end;
        close(ImpoArea12);                                            { Release the file handle. }
        NodeArea8 := ioresult;
        TermKeysUpdateTermKeys19('Imported '+LongStr(PbFiArea)+' entries', 1);
      end else begin
        TermKeysUpdateTermKeys19('File not found', 1);
      end;
    end;
  end;


  { Read a block from ImpoArea12. }
  procedure PbFilesSetPhone2;

  begin
    PbFiArea2 := 'QMODEM.FON';
    if TermKeysGetTermKeys31(PbFiArea2, ' Enter Qmodem 5.0x phone directory filename ', 0) and TermScrGetTermScr3(
  PbFiArea2, 80, 1, 1) then begin
      assign(ImpoArea12, PbFiArea2);                                  { Associate the file with its DOS name. }
      reset(ImpoArea12, 1);
      if ioresult=0 then begin
        Num := 200;
        if Num>500-PbFiArea3 then begin
          Num := 500-PbFiArea3;
        end;
        PbFiArea := 0;
        for UserArea12 := 1 to Num do begin
          blockread(ImpoArea12, Value30, 119);
          if (Value30<>0) or (Value27<>0) then begin
            inc(PbFiArea3);
            getmem(FidoArea32View[PbFiArea3], 249);                   { Allocate the work area. }
            PWord(FidoArea32View[PbFiArea3])^ := 0;
            PbFilesClearPbFiles(PFields12(FidoArea32View[PbFiArea3])^.f);
            inc(PbFiArea);
            for CallArea4 := 1 to Value30 do begin
              PFields12(FidoArea32View[PbFiArea3])^.f := PFields12(FidoArea32View[PbFiArea3])^.f+Temp16[CallArea4];
            end;
            for CallArea4 := 29 to Value27+28 do begin
              PFields13(FidoArea32View[PbFiArea3])^.f := PFields13(FidoArea32View[PbFiArea3])^.f+Temp16[CallArea4];
            end;
            for CallArea4 := 49 to Value22+48 do begin
              PFields14(FidoArea32View[PbFiArea3])^.f := PFields14(FidoArea32View[PbFiArea3])^.f+Temp16[CallArea4];
            end;
            PFields17(FidoArea32View[PbFiArea3])^.f := Value11+Value10*256;
            CallArea5 := word(Value20);
            CallArea5 := CallArea5*256;
            CallArea5 := word(Value19)*65536+CallArea5;
            PFields18(FidoArea32View[PbFiArea3])^.f := word(ord(Letter7))+CallArea5;
          end;
        end;
        close(ImpoArea12);                                            { Release the file handle. }
        NodeArea8 := ioresult;
        TermKeysUpdateTermKeys19('Imported '+LongStr(PbFiArea)+' entries', 1);
      end else begin
        TermKeysUpdateTermKeys19('File not found', 1);
      end;
    end;
  end;


  { Read a block from ImpoArea12. }
  procedure PbFilesSetPhone3;

  begin
    PbFiArea2 := 'QMPRO.FON';
    if TermKeysGetTermKeys31(PbFiArea2, ' Enter Qmodem Pro phone directory filename ', 0) and TermScrGetTermScr3(
  PbFiArea2, 80, 1, 1) then begin
      assign(ImpoArea12, PbFiArea2);                                  { Associate the file with its DOS name. }
      reset(ImpoArea12, 1);
      if ioresult=0 then begin
        {$I+}Num := filesize(ImpoArea12) div 314; {$I-}
        if Num>500-PbFiArea3 then begin
          Num := 500-PbFiArea3;
          TermKeysUpdateTermKeys19('Phonebook is full, not all will be imported', 1);
        end;
        PbFiArea := 0;
        for UserArea12 := 1 to Num do begin
          blockread(ImpoArea12, Value30, 314);                        { Read the next block. }
          if UserArea12>1 then begin
            inc(PbFiArea3);
            getmem(FidoArea32View[PbFiArea3], 249);
            PWord(FidoArea32View[PbFiArea3])^ := 0;
            PbFilesClearPbFiles(PFields12(FidoArea32View[PbFiArea3])^.f);
            inc(PbFiArea);
            for CallArea4 := 1 to Value30 do begin
              PFields12(FidoArea32View[PbFiArea3])^.f := PFields12(FidoArea32View[PbFiArea3])^.f+Temp16[CallArea4];
            end;
            for CallArea4 := 29 to Value27+28 do begin
              PFields13(FidoArea32View[PbFiArea3])^.f := PFields13(FidoArea32View[PbFiArea3])^.f+Temp16[CallArea4];
            end;
            PbFiArea2Ch := chr(0);
            for CallArea4 := 49 to Value22+48 do begin
              PbFiArea2 := PbFiArea2+Temp16[CallArea4];
            end;
            PbFiArea2 := PbFiArea2+' ';
            for CallArea4 := 69 to Value17+68 do begin
              PbFiArea2 := PbFiArea2+Temp16[CallArea4];
            end;
            { Extract the required part of the string. }
            PFields19(FidoArea32View[PbFiArea3])^.f := copy(PbFiArea2, 1, 41);
            PbFiArea2Ch := chr(0);
            for CallArea4 := 89 to ord(Letter3)+88 do begin
              PbFiArea2 := PbFiArea2+Temp16[CallArea4];
            end;
            PbFiArea2 := PbFiArea2+' ';
            for CallArea4 := 109 to Value8+108 do begin
              PbFiArea2 := PbFiArea2+Temp16[CallArea4];
            end;
            PFields20(FidoArea32View[PbFiArea3])^.f := copy(PbFiArea2, 1, 41);
            for CallArea4 := 162 to Value3+161 do begin
              PFields14(FidoArea32View[PbFiArea3])^.f := PFields14(FidoArea32View[PbFiArea3])^.f+Temp16[CallArea4];
            end;
            PFields17(FidoArea32View[PbFiArea3])^.f := Value*256+Value2;
          end;
        end;
        close(ImpoArea12);                                            { Release the file handle. }
        NodeArea8 := ioresult;
        TermKeysUpdateTermKeys19('Imported '+LongStr(PbFiArea)+' entries', 1);
      end else begin
        TermKeysUpdateTermKeys19('File not found', 1);
      end;
    end;
  end;


  { Read a block from ImpoArea12. }
  procedure PbFilesSetPhone4;

  begin
    PbFiArea2 := 'TM.FON';
    if TermKeysGetTermKeys31(PbFiArea2, ' Enter Telemate phone directory filename ', 0) and TermScrGetTermScr3(PbFiArea2,
  80, 1, 1) then begin
      assign(ImpoArea12, PbFiArea2);                                  { Associate the file with its DOS name. }
      reset(ImpoArea12, 1);
      if ioresult=0 then begin
        {$I+}Num := filesize(ImpoArea12) div 131; {$I-}
        if Num>500-PbFiArea3 then begin
          Num := 500-PbFiArea3;
          TermKeysUpdateTermKeys19('Phonebook is full, not all will be imported', 1);
        end;
        PbFiArea := 0;
        for UserArea12 := 1 to Num do begin
          blockread(ImpoArea12, Value30, 131);                        { Read the next block. }
          PbFiArea2Ch := chr(0);
          for CallArea4 := 0 to 29 do begin
            PbFiArea2 := PbFiArea2+Temp16[CallArea4];
          end;
          PbFiArea2 := TrimRight(PbFiArea2);
          if PbFiArea2<>'-' then begin
            inc(PbFiArea3);
            getmem(FidoArea32View[PbFiArea3], 249);
            PWord(FidoArea32View[PbFiArea3])^ := 0;
            PbFilesClearPbFiles(PFields12(FidoArea32View[PbFiArea3])^.f);
            inc(PbFiArea);
            PFields12(FidoArea32View[PbFiArea3])^.f := PbFiArea2;
            PbFiArea2Ch := chr(0);
            for CallArea4 := 30 to 44 do begin
              PbFiArea2 := PbFiArea2+Temp16[CallArea4];
            end;
            PbFiArea2 := TrimRight(PbFiArea2);
            PFields14(FidoArea32View[PbFiArea3])^.f := PbFiArea2;
            PbFiArea2Ch := chr(0);
            for CallArea4 := 64 to 83 do begin
              PbFiArea2 := PbFiArea2+Temp16[CallArea4];
            end;
            PbFiArea2 := TrimRight(PbFiArea2);
            PFields13(FidoArea32View[PbFiArea3])^.f := PbFiArea2;
            PFields18(FidoArea32View[PbFiArea3])^.f := LeadingNumber(Letter6+Letter5+Letter4+Letter3+Letter2+Letter);
            if pointer(PFields18(FidoArea32View[PbFiArea3])^.f)=nil then begin
              PFields18(FidoArea32View[PbFiArea3])^.f := ModeArea6;
            end;
          end;
        end;
        close(ImpoArea12);                                            { Release the file handle. }
        NodeArea8 := ioresult;
        TermKeysUpdateTermKeys19('Imported '+LongStr(PbFiArea)+' entries', 1);
      end else begin
        TermKeysUpdateTermKeys19('File not found', 1);
      end;
    end;
  end;


  { Read a block from ImpoArea12. }
  procedure PbFilesSetUser;

  begin
    PbFiArea2 := 'TERMPROF.FD';
    if TermKeysGetTermKeys31(PbFiArea2, ' Enter Frontdoor user-profile filename ', 0) and TermScrGetTermScr3(PbFiArea2,
  80, 1, 1) then begin
      assign(ImpoArea12, PbFiArea2);                                  { Associate the file with its DOS name. }
      reset(ImpoArea12, 1);
      if ioresult=0 then begin
        PbFiArea := 11;
        while (CnstArea32View[PbFiArea-1].a=0) and (PbFiArea>2) do begin
          dec(PbFiArea);
        end;
        {$I+}Num := PbFiArea+filesize(ImpoArea12) div 94-1; {$I-}
        if Num>10 then begin
          Num := 10;
          TermKeysUpdateTermKeys19('Not all profiles will be imported', 1);
        end;
        for UserArea12 := PbFiArea to Num do begin
          blockread(ImpoArea12, Value30, 94);                         { Read the next block. }
          PbFiArea2Ch := chr(0);
          for CallArea4 := 0 to 28 do begin
            PbFiArea2 := PbFiArea2+Temp16[CallArea4];
          end;
          PbFiArea2 := TrimChars(PbFiArea2, [0]);
          CnstArea32View2[UserArea12].a := PbFiArea2;
          PbFiArea2Ch := chr(0);
          for CallArea4 := 30 to 48 do begin
            PbFiArea2 := PbFiArea2+Temp16[CallArea4];
          end;
          PbFiArea2 := TrimChars(PbFiArea2, [0]);
          CnstArea75View[UserArea12].a := PbFiArea2;
          PbFiArea2Ch := chr(0);
          for CallArea4 := 50 to 68 do begin
            PbFiArea2 := PbFiArea2+Temp16[CallArea4];
          end;
          PbFiArea2 := TrimChars(PbFiArea2, [0]);
          CnstArea72View[UserArea12].a := PbFiArea2;
          CnstArea76View[UserArea12].a := Value16 and 1=1;
          PbSeArea355View[UserArea12].a := Value16 and 2=2;
          CnstArea77View[UserArea12].a := Value16 and 4=4;
          CnstArea78View[UserArea12].a := Value16 and 8=8;
          CnstArea79View[UserArea12].a := Value16 and 16=16;
          PbSeArea356View[UserArea12].a := Value16 and 32=32;
          CnstArea80View[UserArea12].a := Value16 and 64=64;
          CnstArea81View[UserArea12].a := Value16 and 128=128;
        end;
        close(ImpoArea12);                                            { Release the file handle. }
        NodeArea8 := ioresult;
        TermKeysUpdateTermKeys19('Imported '+LongStr(Num-PbFiArea+1)+' user-profiles', 1);
      end else begin
        TermKeysUpdateTermKeys19('File not found', 1);
      end;
    end;
  end;


  { Read a block from ImpoArea12. }
  procedure PbFilesSetPhone5;
  var
    Flag: byte;  { byte for PbFilesSetPhone5 }
    Num2: byte;

  begin
    PbFiArea2 := 'TERMPHON.FD';
    if TermKeysGetTermKeys31(PbFiArea2, ' Enter Frontdoor phone directory filename ', 0) and TermScrGetTermScr3(PbFiArea2,
  80, 1, 1) then begin
      if ConfirmChoice('Version 2.11 or higher ?', 0, 1) then begin
        Flag := 2;
      end else begin
        Flag := 1;
      end;
      if Flag=1 then begin
        Num2 := 90;
      end else begin
        Num2 := 107;
      end;
      assign(ImpoArea12, PbFiArea2);                                  { Associate the file with its DOS name. }
      reset(ImpoArea12, 1);
      if ioresult=0 then begin
        {$I+}Num := filesize(ImpoArea12) div word(Num2); {$I-}
        if Num>500-PbFiArea3 then begin
          Num := 500-PbFiArea3;
          TermKeysUpdateTermKeys19('Phonebook is full, not all will be imported', 1);
        end;
        PbFiArea := 0;
        for UserArea12 := 1 to Num do begin
          blockread(ImpoArea12, Value30, Num2);                       { Read the next block. }
          inc(PbFiArea3);
          getmem(FidoArea32View[PbFiArea3], 249);
          PWord(FidoArea32View[PbFiArea3])^ := 0;
          PbFilesClearPbFiles(PFields12(FidoArea32View[PbFiArea3])^.f);
          inc(PbFiArea);
          PbFiArea2Ch := chr(0);
          for CallArea4 := 1 to Value30+0 do begin
            PbFiArea2 := PbFiArea2+Temp16[CallArea4];
          end;
          PFields12(FidoArea32View[PbFiArea3])^.f := PbFiArea2;
          PbFiArea2Ch := chr(0);
          for CallArea4 := 32 to Value25+31 do begin
            PbFiArea2 := PbFiArea2+Temp16[CallArea4];
          end;
          { Extract the required part of the string. }
          PFields13(FidoArea32View[PbFiArea3])^.f := copy(PbFiArea2, 1, 24);
          if Flag=2 then begin
            PbFiArea2Ch := chr(0);
            for CallArea4 := 67 to Value18+66 do begin
              PbFiArea2 := PbFiArea2+Temp16[CallArea4];
            end;
            PFields14(FidoArea32View[PbFiArea3])^.f := PbFiArea2;
          end;
        end;
        close(ImpoArea12);
        NodeArea8 := ioresult;                                        { Check the file operation. }
        TermKeysUpdateTermKeys19('Imported '+LongStr(PbFiArea)+' entries', 1);
      end else begin
        TermKeysUpdateTermKeys19('File not found', 1);
      end;
    end;
  end;


  { Read a block from ImpoArea12. }
  procedure PbFilesReadPhone2;

  begin
    PbFiArea2 := 'PROCOMM.DIR';
    if TermKeysGetTermKeys31(PbFiArea2, ' Enter Procomm phone directory filename ', 0) and TermScrGetTermScr3(PbFiArea2,
  80, 1, 1) then begin
      assign(ImpoArea12, PbFiArea2);                                  { Associate the file with its DOS name. }
      reset(ImpoArea12, 1);
      if ioresult=0 then begin
        blockread(ImpoArea12, Value30, 150);
        Num := 100;
        if Num>500-PbFiArea3 then begin
          Num := 500-PbFiArea3;
        end;
        PbFiArea := 0;
        for UserArea12 := 1 to Num do begin
          blockread(ImpoArea12, Value30, 60);                         { Read the next block. }
          if Value30<>46 then begin
            inc(PbFiArea3);
            getmem(FidoArea32View[PbFiArea3], 249);
            PWord(FidoArea32View[PbFiArea3])^ := 0;
            PbFilesClearPbFiles(PFields12(FidoArea32View[PbFiArea3])^.f);
            inc(PbFiArea);
            CallArea4 := 0;
            PbFiArea2Ch := chr(0);
            while (Temp16[CallArea4]<>#0) and (CallArea4<24) do begin
              PbFiArea2 := PbFiArea2+Temp16[CallArea4];
              inc(CallArea4);
            end;
            PFields12(FidoArea32View[PbFiArea3])^.f := PbFiArea2;
            CallArea4 := 25;
            PbFiArea2Ch := chr(0);
            while (Temp16[CallArea4]<>#0) and (CallArea4<39) do begin
              PbFiArea2 := PbFiArea2+Temp16[CallArea4];
              inc(CallArea4);
            end;
            PFields13(FidoArea32View[PbFiArea3])^.f := PbFiArea2;
            PFields18(FidoArea32View[PbFiArea3])^.f := LeadingNumber(Letter16+Letter15+Letter14+Letter13);
          end;
        end;
        close(ImpoArea12);                                            { Release the file handle. }
        NodeArea8 := ioresult;
        TermKeysUpdateTermKeys19('Imported '+LongStr(PbFiArea)+' entries', 1);
      end else begin
        TermKeysUpdateTermKeys19('File not found', 1);
      end;
    end;
  end;


  { Read a block from ImpoArea12. }
  procedure PbFilesReadPhone3;

  begin
    PbFiArea2 := 'PCPLUS.DIR';
    if TermKeysGetTermKeys31(PbFiArea2, ' Enter PCPLUS phone directory filename ', 0) and TermScrGetTermScr3(PbFiArea2,
  80, 1, 1) then begin
      assign(ImpoArea12, PbFiArea2);                                  { Associate the file with its DOS name. }
      reset(ImpoArea12, 1);
      if ioresult=0 then begin
        blockread(ImpoArea12, Value30, 250);
        Num := 200;
        if Num>500-PbFiArea3 then begin
          Num := 500-PbFiArea3;
          TermKeysUpdateTermKeys19('Phonebook is full, not all will be imported', 1);
        end;
        PbFiArea := 0;
        for UserArea12 := 1 to Num do begin
          blockread(ImpoArea12, Value30, 74);                         { Read the next block. }
          CallArea4 := 0;
          PbFiArea2Ch := chr(0);
          while (Temp16[CallArea4]<>#0) and (CallArea4<24) do begin
            PbFiArea2 := PbFiArea2+Temp16[CallArea4];
            inc(CallArea4);
          end;
          PbFiArea2 := TrimRight(PbFiArea2);
          if PbFiArea2Ch<>#0 then begin
            inc(PbFiArea);
            inc(PbFiArea3);
            getmem(FidoArea32View[PbFiArea3], 249);                   { Allocate the work area. }
            PWord(FidoArea32View[PbFiArea3])^ := 0;
            PbFilesClearPbFiles(PFields12(FidoArea32View[PbFiArea3])^.f);
            PFields12(FidoArea32View[PbFiArea3])^.f := PbFiArea2;
            CallArea4 := 25;
            PbFiArea2Ch := chr(0);
            while (Temp16[CallArea4]<>#0) and (CallArea4<45) do begin
              PbFiArea2 := PbFiArea2+Temp16[CallArea4];
              inc(CallArea4);
            end;
            PFields13(FidoArea32View[PbFiArea3])^.f := PbFiArea2;
            PFields18(FidoArea32View[PbFiArea3])^.f := Value24+Value23*256;
          end;
        end;
        close(ImpoArea12);                                            { Release the file handle. }
        NodeArea8 := ioresult;
        TermKeysUpdateTermKeys19('Imported '+LongStr(PbFiArea)+' entries', 1);
      end else begin
        TermKeysUpdateTermKeys19('File not found', 1);
      end;
    end;
  end;


  { Read a block from ImpoArea12. }
  procedure PbFilesReadPhone4;

  begin
    PbFiArea2 := 'PCPLUS.DIR';
    if TermKeysGetTermKeys31(PbFiArea2, ' Enter PCPLUS 2.0x phone directory filename ', 0) and TermScrGetTermScr3(
  PbFiArea2, 80, 1, 1) then begin
      assign(ImpoArea12, PbFiArea2);                                  { Associate the file with its DOS name. }
      reset(ImpoArea12, 1);
      if ioresult=0 then begin
        blockread(ImpoArea12, Value30, 250);
        Num := 200;
        if Num>500-PbFiArea3 then begin
          Num := 500-PbFiArea3;
          TermKeysUpdateTermKeys19('Phonebook is full, not all will be imported', 1);
        end;
        PbFiArea := 0;
        for UserArea12 := 1 to Num do begin
          blockread(ImpoArea12, Value30, 114);                        { Read the next block. }
          CallArea4 := 0;
          PbFiArea2Ch := chr(0);
          while (Temp16[CallArea4]<>#0) and (CallArea4<24) do begin
            PbFiArea2 := PbFiArea2+Temp16[CallArea4];
            inc(CallArea4);
          end;
          PbFiArea2 := TrimRight(PbFiArea2);
          if PbFiArea2Ch<>#0 then begin
            inc(PbFiArea);
            inc(PbFiArea3);
            getmem(FidoArea32View[PbFiArea3], 249);                   { Allocate the work area. }
            PWord(FidoArea32View[PbFiArea3])^ := 0;
            PbFilesClearPbFiles(PFields12(FidoArea32View[PbFiArea3])^.f);
            PFields12(FidoArea32View[PbFiArea3])^.f := PbFiArea2;
            CallArea4 := 25;
            PbFiArea2Ch := chr(0);
            while (Temp16[CallArea4]<>#0) and (CallArea4<45) do begin
              PbFiArea2 := PbFiArea2+Temp16[CallArea4];
              inc(CallArea4);
            end;
            PFields13(FidoArea32View[PbFiArea3])^.f := PbFiArea2;
            CallArea4 := 75;
            PbFiArea2Ch := chr(0);
            while (Temp16[CallArea4]<>#0) and (CallArea4<85) do begin
              PbFiArea2 := PbFiArea2+Temp16[CallArea4];
              inc(CallArea4);
            end;
            PFields14(FidoArea32View[PbFiArea3])^.f := PbFiArea2;
            CallArea4 := 105;
            PbFiArea2Ch := chr(0);
            while (Temp16[CallArea4]<>#0) and (CallArea4<113) do begin
              PbFiArea2 := PbFiArea2+Temp16[CallArea4];
              inc(CallArea4);
            end;
            PFields25(FidoArea32View[PbFiArea3])^.f := PbFiArea2;
            case Value24 of
              0: begin
                PFields18(FidoArea32View[PbFiArea3])^.f := 300;
              end;
              1: begin
                PFields18(FidoArea32View[PbFiArea3])^.f := 1200;
              end;
              2: begin
                PFields18(FidoArea32View[PbFiArea3])^.f := 2400;
              end;
              3: begin
                PFields18(FidoArea32View[PbFiArea3])^.f := 4800;
              end;
              4: begin
                PFields18(FidoArea32View[PbFiArea3])^.f := 9600;
              end;
              5: begin
                PFields18(FidoArea32View[PbFiArea3])^.f := 19200;
              end;
              6: begin
                PFields18(FidoArea32View[PbFiArea3])^.f := 38400;
              end;
              7: begin
                PFields18(FidoArea32View[PbFiArea3])^.f := 57600;
              end;
              8: begin
                PFields18(FidoArea32View[PbFiArea3])^.f := 115200;
              end;
            end;
          end;
        end;
        close(ImpoArea12);                                            { Release the file handle. }
        NodeArea8 := ioresult;
        TermKeysUpdateTermKeys19('Imported '+LongStr(PbFiArea)+' entries', 1);
        TermKeysUpdateTermKeys20('Remember your notes from PCPLUS could be copied to phone directory', 40, 1);
      end else begin
        TermKeysUpdateTermKeys19('File not found', 1);
      end;
    end;
  end;


  { Associate a path with Temp23. }
  procedure PbFilesSetPhone6;
  var
    Temp17: TByteArray48;  { temp17 }
    Value31: byte;
    Value32: byte;
    Temp18: TByteArray2;  { temp18 }
    Value33: byte;
    Value34: byte;
    Temp19: TByteArray2;  { temp19 }
    Value35: byte;
    Temp20: TByteArray25;  { temp20 }
    Temp21: TByteArray52;  { temp21 }
    Temp22: TByteArray128;  { temp22 }
    Temp23: TFields28 absolute Temp22;  { file used by PbFilesSetPhone6 }
    Temp24: TStr51 absolute Temp21;
    Temp25: TFields29 absolute Temp22;
    Value36: byte absolute Temp21;
    Temp26: TStr51 absolute Temp21;
    Temp27: TFields26 absolute Temp21;
    Temp28: TStr24 absolute Temp20;
    Temp29: TFields27 absolute Temp20;

  begin
    PbFiArea2 := 'PHONE.CPF';
    if TermKeysGetTermKeys31(PbFiArea2, ' Enter Communiqu‚ 2.00 phone directory filename ', 0) and TermScrGetTermScr3(
  PbFiArea2, 80, 1, 1) then begin
      assign(Temp23, PbFiArea2);                                      { Associate the file with its DOS name. }
      reset(Temp23, 134);
      if ioresult=0 then begin
        PbFiArea := 0;
        {$I+}while not eof(Temp23) and (PbFiArea3<500) do begin{$I-}
          read(Temp25, Temp24);
          NodeArea8 := ioresult;
          if Value36<>0 then begin
            inc(PbFiArea);
            inc(PbFiArea3);
            getmem(FidoArea32View[PbFiArea3], 249);                   { Allocate the work area. }
            PWord(FidoArea32View[PbFiArea3])^ := 0;
            PbFilesClearPbFiles(PFields12(FidoArea32View[PbFiArea3])^.f);
            with PView(@PFields12(FidoArea32View[PbFiArea3])^.f)^ do begin
              FieldData := Temp26;
              FieldData2 := Temp27.f;
              FieldData3 := Temp28;
              FieldCount := Temp29.f;
              FieldValue := Value34;
              FieldValue2 := Value33;
              FieldValue3 := Value32+1;
            end;
          end;
        end;
        close(Temp23);                                                { Release the file handle. }
        NodeArea8 := ioresult;
        TermKeysUpdateTermKeys19('Imported '+LongStr(PbFiArea)+' entries', 1);
      end else begin
        TermKeysUpdateTermKeys19('File not found', 1);
      end;
    end;
  end;


  { Read a block from ImpoArea12. }
  procedure PbFilesSetPhone7;
  var
    Num2: word;

  begin
    PbFiArea2 := 'RC.DBF';
    if TermKeysGetTermKeys31(PbFiArea2, ' Enter RenCom Pro 2.00 phone directory filename ', 0) and TermScrGetTermScr3(
  PbFiArea2, 80, 1, 1) then begin
      PbFiArea := 0;
      assign(ImpoArea12, PbFiArea2);                                  { Associate the file with its DOS name. }
      reset(ImpoArea12, 1);
      seek(ImpoArea12, 674);
      Num2 := 1;
      while (Num2<>0) and (PbFiArea3<500) do begin
        blockread(ImpoArea12, Value30, 155, Num2);
        if Num2<>0 then begin
          CallArea4 := 0;
          PbFiArea2Ch := chr(0);
          while CallArea4<24 do begin
            PbFiArea2 := PbFiArea2+Temp16[CallArea4];
            inc(CallArea4);
          end;
          PbFiArea2 := TrimRight(PbFiArea2);
          if PbFiArea2Ch<>#0 then begin
            inc(PbFiArea);
            inc(PbFiArea3);
            getmem(FidoArea32View[PbFiArea3], 249);                   { Allocate the work area. }
            PWord(FidoArea32View[PbFiArea3])^ := 0;
            PbFilesClearPbFiles(PFields12(FidoArea32View[PbFiArea3])^.f);
            with PView2(@PFields12(FidoArea32View[PbFiArea3])^.f)^ do begin
              FieldData4 := PbFiArea2;
              CallArea4 := 0;
              PbFiArea2Ch := chr(0);
              while CallArea4<20 do begin
                PbFiArea2 := PbFiArea2+Temp16[CallArea4+25];
                inc(CallArea4);
              end;
              FieldData5 := TrimRight(PbFiArea2);
              CallArea4 := 0;
              PbFiArea2Ch := chr(0);
              while CallArea4<6 do begin
                PbFiArea2 := PbFiArea2+Temp16[CallArea4+44];
                inc(CallArea4);
              end;
              FieldCount2 := LeadingNumber(PbFiArea2);
              CallArea4 := 0;
              PbFiArea2Ch := chr(0);
              while CallArea4<20 do begin
                PbFiArea2 := PbFiArea2+Temp16[CallArea4+99];
                inc(CallArea4);
              end;
              FieldData6 := TrimRight(PbFiArea2);
            end;
          end;
        end;
      end;
      close(ImpoArea12);                                              { Release the file handle. }
      TermKeysUpdateTermKeys19('Imported '+LongStr(PbFiArea)+' entries', 1);
    end;
  end;


  { Associate a path with PbFiArea18. }
  procedure PbFilesSetStart;

  begin
    OpenWindow(CentreCol-36, 7, char(CentreCol+36), char(19), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Import from definable BBSlist ');
    UserArea76 := UserArea26;
    WriteAt(0, 9, 'Ã'+RepeatChar(196, 71)+'´');
    ProcessWindows(22, 1, 22, 8, 179);
    PutCellChar(22, 0, char(209));
    PutCellChar(22, 9, char(193));
    UserArea76 := UserArea28;
    WriteAt(2, 1, 'Start converting');
    WriteAt(2, 2, 'Filename');
    WriteAt(2, 3, 'Name     start/stop');
    WriteAt(2, 4, 'Number   start/stop');
    WriteAt(2, 5, 'Baud     start/stop');
    WriteAt(2, 6, 'Comment1 start/stop');
    WriteAt(2, 7, 'Comment2 start/stop');
    WriteAt(2, 8, 'Password start/stop');
    WriteAt(2, 10, 'If start or stop is 0 field will be skipped');
    WriteAt(2, 11, 'A line starts at 1 and ends at 255, both positions will be included');
    ProtArea2 := 1;
    WriteColourAt(24, 2, SetuArea17, PbFiArea4);                      { Display the text with its screen attribute. }
    repeat
      UserArea76 := SetuArea17;
      for UserArea12 := 1 to 6 do begin
        WriteAt(26, UserArea12+1+1, NumberField(word(CnstArea93View[UserArea12].a), 3));
        WriteAt(34, UserArea12+1+1, NumberField(word(CnstArea94View[UserArea12].a), 3));
      end;
      SetHelpTopic('PHONEBOO.HLP', '^hBBSlist^n');
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      LastKey := PickItem(1, 8, ProtArea2, ord(ModeArea38), 1, 21, 0);
      if LastKey<>27 then begin                                       { Check the keyboard input. }
        case ProtArea2 of
          1: begin
            CallArea4 := 0;
            assign(PbFiArea18, PbFiArea4);
            {$I+}settextbuf(PbFiArea18, FidoArea43, 4096); {$I-}
            reset(PbFiArea18);
            if ioresult=0 then begin
              {$I+}while not eof(PbFiArea18) and ((PbFiArea3<500) and (maxavail>8192)) do begin{$I-}
                {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
                if PbFiArea2Ch<>#0 then begin
                  inc(CallArea4);
                  inc(PbFiArea3);
                  getmem(FidoArea32View[PbFiArea3], 249);             { Allocate the work area. }
                  PWord(FidoArea32View[PbFiArea3])^ := 0;
                  PbFilesClearPbFiles(PFields12(FidoArea32View[PbFiArea3])^.f);
                  if (PbFiArea5<>0) and (PbFiArea5<>0) then begin
                    PFields12(FidoArea32View[PbFiArea3])^.f := TrimRight(copy(PbFiArea2, PbFiArea5, PbFiArea6-PbFiArea5+
  1));
                  end;
                  if (PbFiArea7<>0) and (PbFiArea7<>0) then begin
                    PFields13(FidoArea32View[PbFiArea3])^.f := TrimRight(copy(PbFiArea2, PbFiArea7, PbFiArea8-PbFiArea7+
  1));
                  end;
                  if (PbFiArea11<>0) and (PbFiArea11<>0) then begin
                    { Extract the required part of the string. }
                    PFields19(FidoArea32View[PbFiArea3])^.f := TrimRight(copy(PbFiArea2, PbFiArea11,
  PbFiArea12-PbFiArea11+1));
                  end;
                  if (PbFiArea13<>0) and (PbFiArea13<>0) then begin
                    PFields20(FidoArea32View[PbFiArea3])^.f := TrimRight(copy(PbFiArea2, PbFiArea13,
  PbFiArea14-PbFiArea13+1));
                  end;
                  if (PbFiArea15<>0) and (PbFiArea15<>0) then begin
                    PFields14(FidoArea32View[PbFiArea3])^.f := TrimRight(copy(PbFiArea2, PbFiArea15,
  PbFiArea16-PbFiArea15+1));
                  end;
                  if (PbFiArea9<>0) and (PbFiArea9<>0) then begin
                    PbFiArea2 := copy(PbFiArea2, PbFiArea9, PbFiArea10-PbFiArea9+1);
                    if pos('12', PbFiArea2)<>0 then begin             { Locate the text in the string. }
                      PFields18(FidoArea32View[PbFiArea3])^.f := 1200;
                    end else if pos('24', PbFiArea2)<>0 then begin
                      PFields18(FidoArea32View[PbFiArea3])^.f := 2400;
                    end else if pos('48', PbFiArea2)<>0 then begin
                      PFields18(FidoArea32View[PbFiArea3])^.f := 4800;
                    end else if pos('96', PbFiArea2)<>0 then begin
                      PFields18(FidoArea32View[PbFiArea3])^.f := 9600;
                    end else if pos('14', PbFiArea2)<>0 then begin
                      PFields18(FidoArea32View[PbFiArea3])^.f := 14400;
                    end else if pos('16', PbFiArea2)<>0 then begin
                      PFields18(FidoArea32View[PbFiArea3])^.f := 16800;
                    end else if pos('19', PbFiArea2)<>0 then begin
                      PFields18(FidoArea32View[PbFiArea3])^.f := 19200;
                    end else if pos('21', PbFiArea2)<>0 then begin
                      PFields18(FidoArea32View[PbFiArea3])^.f := 21600;
                    end else if pos('28', PbFiArea2)<>0 then begin
                      PFields18(FidoArea32View[PbFiArea3])^.f := 28800;
                    end else if pos('38', PbFiArea2)<>0 then begin
                      PFields18(FidoArea32View[PbFiArea3])^.f := 38400;
                    end else if pos('64', PbFiArea2)<>0 then begin
                      PFields18(FidoArea32View[PbFiArea3])^.f := 64000;
                    end;
                    if pointer(PFields18(FidoArea32View[PbFiArea3])^.f)=nil then begin
                      PFields18(FidoArea32View[PbFiArea3])^.f := ModeArea6;
                    end;
                  end;
                end;
              end;
              close(PbFiArea18);                                      { Release the file handle. }
              NodeArea8 := ioresult;
              if PbFiArea3>=500 then begin
                TermKeysUpdateTermKeys19('Phonebook is full, not all imported', 1);
              end else begin
                TermKeysUpdateTermKeys19('Imported '+LongStr(CallArea4)+' entries', 1);
              end;
              LastKey := 27;
            end else begin
              TermKeysUpdateTermKeys19('File not found', 1);
              LastKey := 0;                                           { Check the keyboard input. }
            end;
          end;
          2: begin
            SetuArea8 := 1;
            UserArea12 := GetTermEng3(24, 2, 46, PbFiArea4);
            SetuArea8 := 0;
            if TermScrGetTermScr3(PbFiArea4, 46, 1, 1) then begin
            end;
            WriteAt(24, 2, PadRight(PbFiArea4, 46));
          end;
          3..8: begin
            UserArea12 := DrawWinPick3(26, ProtArea2, ord(SetuArea17), SetuArea18, 3, 255,
  CnstArea93View[ProtArea2-1-1].a);
            UserArea12 := DrawWinPick3(34, ProtArea2, ord(SetuArea17), SetuArea18, 3, 255,
  CnstArea94View[ProtArea2-1-1].a);
            for UserArea12 := 1 to 5 do begin
              if CnstArea93View[UserArea12].a>CnstArea94View[UserArea12].a then begin
                CnstArea94View[UserArea12].a := CnstArea93View[UserArea12].a;
              end;
            end;
            if PbFiArea6-PbFiArea5>29 then begin
              PbFiArea6 := PbFiArea5+31-1-1;
            end;
            if PbFiArea8-PbFiArea7>23 then begin
              PbFiArea8 := PbFiArea7+25-1-1;
            end;
            if PbFiArea10-PbFiArea9>11 then begin
              PbFiArea10 := PbFiArea9+10;
            end;
            if PbFiArea12-PbFiArea11>39 then begin
              PbFiArea12 := PbFiArea11+41-1-1;
            end;
            if PbFiArea14-PbFiArea13>39 then begin
              PbFiArea14 := PbFiArea13+41-1-1;
            end;
          end;
        end;
        if ProtArea2<>1 then begin
          LastKey := 0;                                               { Check the keyboard input. }
        end;
      end;
    until LastKey=27;
    CloseWindow;
  end;


  { Update FieldData7, Temp20, FieldData8 and call getmem. }
  procedure PbFilesUpdatePbFiles;
  var
    Flag: byte;  { argument to TermKeysGetTermKeys7 }
    Temp20: TStr80;  { copy result }
    Temp30: TStr25;  { PadRight result }
    Value37: byte absolute Temp30;

  begin
    if PbFiArea3<>500 then begin
      inc(PbFiArea3);
      getmem(FidoArea32View[PbFiArea3], 249);                         { Allocate the work area. }
      PWord(FidoArea32View[PbFiArea3])^ := 0;
      PbFilesClearPbFiles(PFields12(FidoArea32View[PbFiArea3])^.f);
      with PView3(@PFields12(FidoArea32View[PbFiArea3])^.f)^ do begin
        FieldData7 := copy(ReplaceChars(StrUtilGetStrUtil52(PbFiArea2, 3), [95], 32), 1, 30);
        Temp20 := copy(ReplaceChars(StrUtilGetStrUtil52(PbFiArea2, 6), [95], 32), 1, 25);
        if TermKeysGetTermKeys7(Temp20, Flag) then begin
          delete(Temp20, 1, CnstArea87View[Flag].a);
          Temp20 := HostArea52View[Flag]+Temp20;
        end else begin
          Temp20 := PbSeArea106+Temp20;
        end;
        FieldData8 := copy(Temp20, 1, 25);                            { Extract the required part of the string. }
        FieldCount3 := LeadingNumber(StrUtilGetStrUtil52(PbFiArea2, 7));
        ModemEdUpdateModemEd25(ord(EngArea24), FieldCount3);
        Temp30 := KeysArea15+':'+KeysArea16+'/'+KeysArea17;
        if KeysArea18<>'0' then begin
          Temp30 := Temp30+'.'+KeysArea18;
        end;
        Temp30 := PadRight(Temp30, 16);
        if Value37>16 then begin
          Temp30 := copy(Temp30, Value37-15, 10);
        end;
        ImpoArea3 := Temp30+ReplaceChars(StrUtilGetStrUtil52(PbFiArea2, 5), [95], 32);
        FieldData9 := TrimRight(copy(ImpoArea3, 1, 41));              { Extract the required part of the string. }
        ImpoArea3 := ReplaceChars(StrUtilGetStrUtil52(PbFiArea2, 4), [95], 32)+', '+StrUtilGetStrUtil52(PbFiArea2, 8)+' '+
  StrUtilGetStrUtil52(PbFiArea2, 9)+' '+
    StrUtilGetStrUtil52(PbFiArea2, 10)+' '+StrUtilGetStrUtil52(PbFiArea2, 11)+' '+StrUtilGetStrUtil52(PbFiArea2, 12);
        FieldData10 := TrimRight(copy(ImpoArea3, 1, 41));
      end;
    end;
  end;


  { Write "Skip mailonly systems ?". }
  procedure PbFilesOpenAbort;
  var
    Flag: boolean;  { boolean for PbFilesOpenAbort }

  begin
    CallArea4 := ord(ShowDialogs2('Skip mailonly systems ?', 'Yes', 'No', 'Abort', 3, 2));
    if CallArea4=3 then begin
      exit;
    end else begin
      Flag := CallArea4=1;
    end;
    reset(PbFiArea18);                                                { Open an existing file. }
    OpenWindow(CentreCol-38, 7, char(CentreCol+38), char(15), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Nodelist import ');
    KeysArea15 := LongStr(NodeArea12);
    KeysArea16 := '0';
    KeysArea17 := '0';
    UserArea76 := UserArea28;
    PbFiArea := 0;
    {$I+}while not eof(PbFiArea18) and ((PbFiArea3<500) and (maxavail>8192)) do begin{$I-}
      ReadTermKeys(ord(Flag));
      if PbFiArea2Ch<>#0 then begin
        inc(PbFiArea);
        PbFilesUpdatePbFiles;
        {$I+}writeln(StdOutput, copy(ReplaceChars(StrUtilGetStrUtil52(PbFiArea2, 3), [95], 32), 1, 30)); {$I-}
      end;
    end;
    if PbFiArea3>=500 then begin
      TermKeysUpdateTermKeys19('Phonebook is full, not all imported', 1);
    end else begin
      TermKeysUpdateTermKeys19('Imported '+LongStr(PbFiArea)+' entries', 1);
    end;
    close(PbFiArea18);                                                { Release the file handle. }
    NodeArea8 := ioresult;
    CloseWindow;
  end;


  { Write "Only import first found ?" and other text. }
  procedure PbFilesOpenAbort2(Arg12: TStr128);
  var
    Flag2: boolean;  { boolean for PbFilesOpenAbort2 }
    Flag3: boolean;  { boolean for PbFilesOpenAbort2 }

  begin
    CallArea4 := ord(ShowDialogs2('Only import first found ?', 'Yes', 'No', 'Abort', 3, 2));
    if CallArea4=3 then begin
      exit;
    end else begin
      Flag2 := CallArea4=2;
    end;
    CallArea4 := ord(ShowDialogs2('Skip mailonly systems ?', 'Yes', 'No', 'Abort', 3, 2));
    if CallArea4=3 then begin
      exit;
    end else begin
      Flag3 := CallArea4=1;
    end;
    reset(PbFiArea18);                                                { Open an existing file. }
    OpenWindow(CentreCol-38, 7, char(CentreCol+38), char(10), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Searching, any key to abort ');
    UserArea76 := UserArea28;
    HostArea10 := TermKeysGetTermKeys25(Arg12, CnstArea19View[FidoArea37].a);
    WriteAt(2, 1, 'Searching for: '+Arg12);
    WriteAt(2, 2, 'Reading line :         Found :');
    FidoArea18 := false;
    CallArea5 := 0;
    LastKey := 0;
    PbFiArea := 0;
    {$I+}while not eof(PbFiArea18) and ((not FidoArea18 or Flag2) and ((LastKey=0) and ((PbFiArea3<500) and (
  maxavail>8192)))) do
    begin{$I-}
      if CallArea5 mod 100=0 then begin
        WriteAt(16, 2, NumberField(CallArea5, 7));
        WriteAt(32, 2, NumberField(PbFiArea, 5));
        if GetScreSave then begin
          LastKey := ScreSaveGetScreSave;                             { Check the keyboard input. }
        end;
      end;
      ReadTermKeys(ord(Flag3));
      if HostArea10<>0 then begin
        if TermKeysGetTermKeys10 then begin
          inc(PbFiArea);
          FidoArea18 := true;
          PbFilesUpdatePbFiles;
        end;
      end else if (PbFiArea2Ch<>#0) and (pos(Arg12, UpdateApmiApmo4(PbFiArea2))<>0) then begin
        inc(PbFiArea);
        FidoArea18 := true;
        PbFilesUpdatePbFiles;
      end;
    end;
    close(PbFiArea18);                                                { Release the file handle. }
    NodeArea8 := ioresult;
    if FidoArea18 then begin
      if not Flag2 then begin
        TermKeysUpdateTermKeys19('Found '+copy(ReplaceChars(StrUtilGetStrUtil52(PbFiArea2, 3), [95], 32), 1, 30), 1);
      end else begin
        TermKeysUpdateTermKeys19('Imported '+LongStr(PbFiArea)+' entries', 1);
      end;
    end else begin
      TermKeysUpdateTermKeys19('Could not find anything', 1);
    end;
    CloseWindow;
  end;


  { Write "This list has been exported from Terminate version" and other text. }
  procedure PbFilesWriteFile;

  begin
    PbFiArea2 := 'PROFILES.TXT';
    if TermKeysGetTermKeys31(PbFiArea2, ' Export to file or PRN for printer ', 0) then begin
      assign(PbFiArea18, PbFiArea2);                                  { Associate the file with its DOS name. }
      rewrite(PbFiArea18);
      if ioresult=0 then begin
        TermKeysUpdateTermKeys18('Exporting');
        {$I+}writeln(PbFiArea18, CentreText(' This list has been exported from Terminate version '+FidoArea15, 40)); {$I-}
        {$I+}writeln(PbFiArea18, RepeatChar(ord(CallArea16), 79)+#13#10); {$I-}
        {$I+}writeln(PbFiArea18, 'Location  : '+PbSeArea353); {$I-}
        {$I+}writeln(PbFiArea18, 'Phone #   : '+PbSeArea354+#13#10); {$I-}
        {$I+}writeln(PbFiArea18, RepeatChar(ord(CallArea16), 79)+#13#10); {$I-}
        for CallArea4 := 1 to 10 do begin
          {$I+}writeln(PbFiArea18, 'Profile   : ', CallArea4, #13#10); {$I-}
          {$I+}writeln(PbFiArea18, 'Name      : '+CnstArea32View2[CallArea4].a); {$I-}
          {$I+}writeln(PbFiArea18, 'Password  : '+CnstArea72View[CallArea4].a); {$I-}
          {$I+}writeln(PbFiArea18, 'Prg.Pwd   : '+CnstArea73View[CallArea4]); {$I-}
          {$I+}writeln(PbFiArea18, 'Address   : '+TermKeysGetTermKeys9(CnstArea19View3[CallArea4].a)); {$I-}
          {$I+}writeln(PbFiArea18, 'Comment   : '+CnstArea74View[CallArea4]); {$I-}
          {$I+}writeln(PbFiArea18, RepeatChar(ord(CallArea16), 79)+#13#10); {$I-}
        end;
        {$I+}writeln(PbFiArea18); {$I-}
        close(PbFiArea18);                                            { Release the file handle. }
        NodeArea8 := ioresult;
        CloseWindow;
      end;
    end;
  end;


  { Associate a path with PbFiArea18. }
  procedure PbFilesSetName;

  begin
    PbFiArea2 := PhonArea3+'.TXT';
    if TermKeysGetTermKeys31(PbFiArea2, ' Enter name of Terminate commafile ', 0) and TermScrGetTermScr3(PbFiArea2, 80, 1,
  1) then begin
      assign(PbFiArea18, PbFiArea2);                                  { Associate the file with its DOS name. }
      reset(PbFiArea18);
      if ioresult=0 then begin
        {$I+}while not eof(PbFiArea18) and ((PbFiArea3<500) and (maxavail>8192)) do begin{$I-}
          {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
          if (PbFiArea2Ch<>#0) and not (HostArea11 in ['%', ';']) then begin
            inc(PbFiArea3);
            getmem(FidoArea32View[PbFiArea3], 249);
            PWord(FidoArea32View[PbFiArea3])^ := 0;
            PbFilesClearPbFiles(PFields12(FidoArea32View[PbFiArea3])^.f);
            StrUtilCopyText(PFields12(FidoArea32View[PbFiArea3])^.f, StrUtilCopyText5(PbFiArea2, 1), 30);
            StrUtilCopyText(PFields13(FidoArea32View[PbFiArea3])^.f, StrUtilCopyText5(PbFiArea2, 2), 25);
            StrUtilCopyText(PFields14(FidoArea32View[PbFiArea3])^.f, StrUtilCopyText5(PbFiArea2, 5), 24);
            StrUtilCopyText(PFields19(FidoArea32View[PbFiArea3])^.f, StrUtilCopyText5(PbFiArea2, 6), 40);
            StrUtilCopyText(PFields20(FidoArea32View[PbFiArea3])^.f, StrUtilCopyText5(PbFiArea2, 7), 40);
            PFields18(FidoArea32View[PbFiArea3])^.f := LeadingNumber(StrUtilCopyText5(PbFiArea2, 3));
            FidoArea18 := true;
            for CallArea4 := 1 to 16 do begin
              if PFields18(FidoArea32View[PbFiArea3])^.f=BaudRatesView[CallArea4] then begin
                FidoArea18 := false;
              end;
            end;
            if FidoArea18 then begin
              PFields18(FidoArea32View[PbFiArea3])^.f := ModeArea6;
            end;
            ImpoArea3 := StrUtilCopyText5(PbFiArea2, 4);
          end;
        end;
        close(PbFiArea18);                                            { Release the file handle. }
        NodeArea8 := ioresult;
      end;
    end;
  end;


  { Write "; Commafile exported by Terminate". }
  procedure PbFilesWriteFile2;

  begin
    PbFiArea2 := PhonArea3+'.TXT';
    if TermKeysGetTermKeys31(PbFiArea2, ' Export to file or PRN for printer ', 0) then begin
      assign(PbFiArea18, PbFiArea2);                                  { Associate the file with its DOS name. }
      rewrite(PbFiArea18);
      if ioresult=0 then begin
        TermKeysUpdateTermKeys18('Exporting');
        {$I+}writeln(PbFiArea18, '; Commafile exported by Terminate'); {$I-}
        {$I+}writeln(PbFiArea18, '; Format: "Name","Number","Baud","COM","Password","Comment 1",Comment 2"'#13#10); {$I-}
        for CallArea4 := 1 to PbFiArea3 do begin
          {$I+}writeln(PbFiArea18, '"'+PFields12(FidoArea32View[CallArea4])^.f+'","'+PFields13(
  FidoArea32View[CallArea4])^.f+'","'+LongStr(PFields18(
    FidoArea32View[CallArea4])^.f)+'","'+'","'+PFields14(FidoArea32View[CallArea4])^.f+'","'+PFields19(
  FidoArea32View[CallArea4])^.f+'","'+PFields20(
    FidoArea32View[CallArea4])^.f+'"'); {$I-}
        end;
        {$I+}writeln(PbFiArea18); {$I-}
        close(PbFiArea18);                                            { Release the file handle. }
        NodeArea8 := ioresult;
        CloseWindow;
      end;
    end;
  end;


  { Write "Export phonebook" and other text. }
  procedure PbFilesWriteFile3;
  var
    Num2: word;
    Num3: word;
    Flag4: boolean;  { ConfirmChoice result }

  begin
    PbFiArea2 := '1';
    if TermKeysGetTermKeys30(PbFiArea2, 'First entry', 12, WinPArea)<>13 then begin
      exit;
    end;
    Num2 := LeadingNumber(PbFiArea2);
    PbFiArea2 := LongStr(PbFiArea3);
    if TermKeysGetTermKeys30(PbFiArea2, 'Last entry', 12, WinPArea)<>13 then begin
      exit;
    end;
    Num3 := LeadingNumber(PbFiArea2);
    Flag4 := ConfirmChoice('Only tagged entries ?', 0, 0);
    CallArea4 := ShowDialogs('Export phonebook', 'Textfile', 'Printer (PRN)', 3, 1);
    if CallArea4<3 then begin
      if CallArea4=1 then begin
        PbFiArea2 := PhonArea3+'.LST';
      end else begin
        PbFiArea2 := 'PRN';
      end;
      if (CallArea4=2) or (CallArea4=1) and TermKeysGetTermKeys31(PbFiArea2, ' Export to file or PRN for printer ', 0)
  then begin
        UserArea12 := ShowDialogs('Limit export', 'All information', 'Max 80 chars', 3, 1);
        if UserArea12<>3 then begin
          assign(PbFiArea18, PbFiArea2);                              { Associate the file with its DOS name. }
          rewrite(PbFiArea18);
          if ioresult=0 then begin
            if CallArea4=1 then begin
              TermKeysUpdateTermKeys18('Exporting');
            end else begin
              TermKeysUpdateTermKeys18('Printing');
            end;
            writeln(PbFiArea18, CentreText(' This list has been exported from Terminate version '+FidoArea15, 40));
            writeln(PbFiArea18, #13#10+CentreText(CallArea10, 40)+#13#10);
            for CallArea4 := Num2 to Num3 do begin
              if not Flag4 or Flag4 and (PWord(FidoArea32View[CallArea4])^<>0) then begin
                if UserArea12=1 then begin
                  { Finish the output line. }
                  writeln(PbFiArea18, TrimRight(PadRight(PFields12(FidoArea32View[CallArea4])^.f, 31)+' '+PadRight(
  PFields13(
    FidoArea32View[CallArea4])^.f, 25)+' '+PadRight(LongStr(PFields18(FidoArea32View[CallArea4])^.f), 7)+' '+PadRight(
  PFields19(
    FidoArea32View[CallArea4])^.f, 41)+' '+PadRight(PFields20(FidoArea32View[CallArea4])^.f, 41)+PFields14(
  FidoArea32View[CallArea4])^.f));
                end else begin
                  writeln(PbFiArea18, TrimRight(PadRight(copy(PFields12(FidoArea32View[CallArea4])^.f, 1, 20), 21)+
  PadRight(PFields13(
    FidoArea32View[CallArea4])^.f, 26)+PadRight(LongStr(PFields18(FidoArea32View[CallArea4])^.f), 7)+' '+PFields14(
  FidoArea32View[CallArea4])^.f));
                end;
              end;
            end;
            writeln(PbFiArea18);
            { Finish the output line. }
            writeln(PbFiArea18, CentreText('Exported '+LongStr(PbFiArea3)+' entries', 40));
            close(PbFiArea18);
            NodeArea8 := ioresult;
            CloseWindow;
            if NodeArea8<>0 then begin
              TermKeysUpdateTermKeys19(FormatDialogsError(NodeArea8), 1);
            end;
          end;
        end;
      end;
    end;
  end;


begin
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(ord(ScreenCols)-45, 2, char(ord(ScreenCols)-1-1), char(23), UserArea26, UserArea28, 3, 2, UserArea27,
  ' Import/Export menu ');
  UserArea76 := UserArea28;
  WriteAt(2, 1, 'Import ³ Telix phonebook       3.1x/3.2x');
  WriteAt(2, 2, 'Import ³ Qmodem phonebook           4.3x');
  WriteAt(2, 3, 'Import ³ Qmodem phonebook           5.0x');
  WriteAt(2, 4, 'Import ³ Qmodem Pro phonebook  1.00/1.5x');
  WriteAt(2, 5, 'Import ³ TeleMate phonebook    3.10/4.00');
  WriteAt(2, 6, 'Import ³ FrontDoor user-profiles    2.xx');
  WriteAt(2, 7, 'Import ³ FrontDoor phonebook        2.xx');
  WriteAt(2, 8, 'Import ³ Procomm phonebook         2.4.x');
  WriteAt(2, 9, 'Import ³ PCPLUS phonebook           1.00');
  WriteAt(2, 10, 'Import ³ PCPLUS phonebook           2.0x');
  WriteAt(2, 11, 'Import ³ Procomm+ for Windows       1.00');
  WriteAt(2, 12, 'Import ³ Communiqu‚                 2.10');
  WriteAt(2, 13, 'Import ³ RenCom Pro                 2.00');
  WriteAt(2, 14, 'Import ³ Definable BBSlist');
  WriteAt(2, 15, 'Import ³ Nodelist segment');
  WriteAt(2, 16, 'Import ³ Find/import nodes from nodelist');
  WriteAt(2, 17, 'Import ³ Commafile');
  WriteAt(2, 18, 'Export ³ Commafile');
  WriteAt(2, 19, 'Export ³ Phonebook to printer/textfile');
  WriteAt(2, 20, 'Export ³ Userprofiles to textfile');
  WriteAt(9, 0, ModeArea2);
  WriteAt(9, 21, ModeArea3);
  ColourRect(9, 0, 9, 21, ord(UserArea26));
  SetHelpTopic('PHONEBOO.HLP', '^hI^n');                              { Select help for this screen. }
  repeat
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(1, 20, PbFiArea17, ord(ModeArea38), 1, 8, 0);
    if LastKey<>27 then begin
      if (PbFiArea17<=10) and (PbFiArea3>=500) then begin
        TermKeysUpdateTermKeys19('Phonebook is full', 1);
      end else begin
        case PbFiArea17 of
          1: begin
            PbFilesReadPhone;
          end;
          2: begin
            PbFilesSetPhone;
          end;
          3: begin
            PbFilesSetPhone2;
          end;
          4: begin
            PbFilesSetPhone3;
          end;
          5: begin
            PbFilesSetPhone4;
          end;
          6: begin
            PbFilesSetUser;
          end;
          7: begin
            PbFilesSetPhone5;
          end;
          8: begin
            PbFilesReadPhone2;
          end;
          9: begin
            PbFilesReadPhone3;
          end;
          10: begin
            PbFilesReadPhone4;
          end;
          11: begin
            { Save the screen for the dialogue. }
            OpenWindow(CentreCol-36, 7, char(CentreCol+36), char(18), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Procomm Plus for Windows 1.00 ');
            WriteAt(2, 2, 'In Windows 3.1 you must install Generic / Text Only as a printer.');
            WriteAt(2, 3, 'Start Procomm+ for Windows. Open the phonebook.');
            WriteAt(2, 4, 'Choose File / Print (Ctrl-L).');
            WriteAt(2, 5, 'Choose Print to file, Choose Generic / Text only as printer (Setup).');
            WriteAt(2, 6, 'Press OK, Enter a filename (EXPORT.DIR).');
            WriteAt(2, 7, 'Start Terminate and press Alt-D,I,Import defineable BBS-list');
            WriteAt(2, 8, 'Enter values, Name 1,26  Number 27,51  Baud 53,58');
            WriteAt(2, 9, 'The passwords are not exported by Procomm.');
            LastKey := ScreSaveGetScreSave;
            WinPickUpdateWinPick20;
            CloseWindow;
          end;
          12: begin
            PbFilesSetPhone6;
          end;
          13: begin
            PbFilesSetPhone7;
          end;
          14: begin
            PbFilesSetStart;
          end;
          15: begin
            PbFiArea2 := TermKeysGetTermKeys24(1);
            WinPickCopyText(TermKeysGetTermKeys24(3));
            WinPickCopyText(TermKeysGetTermKeys24(2));
            if TermKeysGetTermKeys31(PbFiArea2, ' Enter filename of nodelist segment ('#24') ', 0) and TermScrGetTermScr3(
  PbFiArea2, 45, 1, 1) then
    begin
              assign(PbFiArea18, PbFiArea2);                          { Associate the file with its DOS name. }
              {$I+}settextbuf(PbFiArea18, FidoArea43, 4096); {$I-}
              reset(PbFiArea18);
              if ioresult=0 then begin
                close(PbFiArea18);
                NodeArea8 := ioresult;
                PbFilesOpenAbort;
              end;
            end;
            LastKey := 0;
          end;
          16: begin
            PbFiArea2 := TermKeysGetTermKeys24(1);
            for CallArea4 := 8 downto 2 do begin
              WinPickCopyText(TermKeysGetTermKeys24(ord(CallArea4Ch)));
            end;
            if TermKeysGetTermKeys31(PbFiArea2, ' Enter filename of nodelist (More='#24') ', 0) and TermScrGetTermScr3(
  PbFiArea2, 45, 1, 1) then begin
              assign(PbFiArea18, PbFiArea2);                          { Associate the file with its DOS name. }
              {$I+}settextbuf(PbFiArea18, FidoArea43, 4096); {$I-}
              reset(PbFiArea18);
              if ioresult=0 then begin
                close(PbFiArea18);
                NodeArea8 := ioresult;
                PbFiArea2Ch := chr(0);
                if TermKeysGetTermKeys31(PbFiArea2, ' Search for ? (String or nodenumber) ', 0) then begin
                  PbFilesOpenAbort2(PbFiArea2);
                end;
              end;
            end;
            LastKey := 0;                                             { Check the keyboard input. }
          end;
          17: begin
            PbFilesSetName;
          end;
          18: begin
            PbFilesWriteFile2;
          end;
          19: begin
            PbFilesWriteFile3;
          end;
          20: begin
            PbFilesWriteFile;
          end;
        end;
      end;
      CallArea15 := PbFiArea3;
      WinPickUpdateWinPick20;
    end;
  until LastKey=27;                                                   { Check the keyboard input. }
  LastKey := 0;
  CloseWindow;
  WinPickUpdateWinPick18;
end;

end.
