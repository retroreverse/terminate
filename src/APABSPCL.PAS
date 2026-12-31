{ Common file transfer state and callbacks. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ApAbsPcl;
interface
uses Imports;
procedure ApAbsPclSetStatus(var Arg6; Arg5: pointer; Arg4: word);
procedure FreeApAbsPcl4(var Arg4);
procedure SetShowStatusProc(Arg7: pointer; Arg4: pointer);
procedure SetNextFileFunc(Arg7: pointer; Arg4: pointer);
procedure SetFileMask(Arg7: pointer; Arg4: TStr79);
procedure SetFileList(Arg7: pointer; Arg4: longint);
procedure ApAbsPclSetStatus2(Arg6: pointer; var Arg5; Arg4: word);
procedure ApAbsPclUpdateApAbsPcl18(Arg6: longint; var Arg5; Arg4: word);
procedure ApAbsPclSetStatus3(Arg9: pointer; Arg7: pointer; Arg4: TStr79);
procedure SetDestinationDirectory(Arg7: pointer; Arg4: TStr67);
procedure SetApAbsPcl5(Arg7: pointer; Arg4: TStr79);
procedure SetLogFileProc(Arg7: pointer; Arg4: pointer);
procedure SetAcceptFileFunc(Arg7: pointer; Arg4: pointer);
procedure SetBackgroundProc(Arg7: pointer; Arg4: pointer);
procedure SetHandshakeWait(Arg7: pointer; Arg5: word; Arg4: word);
procedure ApAbsPclUpdateApAbsPcl19(Arg5: pointer; Arg4: byte);
procedure ApAbsPclUpdateApAbsPcl20(Arg7: pointer; Arg4: longint);
function GetFilename(Arg4: pointer): TStr79;
function GetPathname(Arg4: pointer): TStr79;
function GetFileSize(Arg4: pointer): longint;
function GetBytesRemaining(Arg4: pointer): longint;
function GetApAbsPcl(Arg4: pointer): longint;
function GetElapsedTics(Arg4: pointer): longint;
function GetTotalErrors(Arg4: pointer): word;
function GetProtocol(Arg4: pointer): byte;
function GetBlockSize(Arg4: pointer): word;
function GetBlockNum(Arg4: pointer): word;
function SupportsBatch(Arg4: pointer): boolean;
function GetCheckType(Arg4: pointer): byte;
function GetInitialFilePos(Arg4: pointer): longint;
function ApAbsPclGetApAbsPcl7(Arg7: pointer; Arg4: pointer): longint;
procedure ShowFirstStatus(Arg4: pointer);
procedure ShowLastStatus(Arg4: pointer);
procedure ResetStatus(Arg4: pointer);
function ApAbsPclReadBlock(Arg9: pointer; Arg7: TStr79; Arg4: pointer): longint;
procedure ApAbsPclUpdateApAbsPcl21(Arg6: word; Arg7: word; Arg5: word; Arg4: word);
procedure ApAbsPclUpdateApAbsPcl22(Arg7: word; Arg5: word; Arg4: word);
function ApAbsPclGetApAbsPcl8(Arg5: word; Arg4: word): byte;
procedure ApAbsPclUpdateApAbsPcl23(Arg5: word; Arg4: word);
function ApAbsPclFindFile(Arg7: pointer; Arg4: pointer): byte;
function ApAbsPclSetStatus4(Arg7: pointer; var Arg4): boolean;
procedure ApAbsPclAssignFile4(Arg4: pointer);
procedure ApAbsPclCloseFile(Arg4: pointer);
function ApAbsPclReadBlock2(Arg9: pointer; var Arg7; var Arg4): byte;
function ApAbsPclAssignFile2(var Arg4): boolean;
procedure ApAbsPclAssignFile5(Arg4: pointer);
procedure ApAbsPclWriteBlock(Arg4: pointer);
function RunApAbsPcl4(Arg6: pointer; var Arg5; Arg4: word): byte;
procedure ApAbsPclSetStatus5(Arg7: pointer; Arg5: boolean; Arg4: boolean);
function TrimZeros(Arg4: string): string;
function OctalStr(Arg4: longint): string;
function OctalStr2Long(Arg4: string): longint;
function ApAbsPclUnpackDate(Arg4: longint): longint;
function ApAbsPclPackDate(Arg4: longint): pointer;
function ApAbsPclGetApAbsPcl9: longint;
procedure ApAbsPclUpdateApAbsPcl24;
implementation

{ Update FieldPtr, FieldCount, FieldCount2 and call ApMiscUpdateApMisc. }
procedure ApAbsPclSetStatus(var Arg6; Arg5: pointer; Arg4: word);

begin
  ApMiscUpdateApMisc(0);
  if not GetSmalHel3(pointer(Arg6), 561) then begin
    CompArea6(Arg5, 8);
  end else begin
    with PView(pointer(Arg6))^ do begin
      if not GetSmalHel3(FieldValue, 8192) then begin
        UpdateSmalHel3(pointer(Arg6), 561);
        CompArea6(FieldPtr, 8);
      end else begin
        FieldPtr := Arg5;
        FieldCount := longint(@ApAbsPclUpdateApAbsPcl21);
        FieldCount2 := 655542;
        FieldWord := 128;
        FieldValue2 := 0;
        FieldCount3 := 0;
        FieldCount4 := 0;
        FieldCount5 := 0;
        FieldCount6 := 0;
        FieldCount7 := 0;
        FieldValue3 := 0;
        FieldValue4 := 1;
        FieldValue5 := 0;
        FieldValue6 := 0;
        FieldValue7 := 0;
        FieldCount8 := longint(@ApAbsPclFindFile);
        FieldValue8 := 0;
        FieldWord2 := Arg4;
        FieldCount9 := longint(@ApAbsPclUpdateApAbsPcl22);
        FieldCount10 := longint(@ApAbsPclGetApAbsPcl8);
        FieldCount11 := longint(@ApAbsPclUpdateApAbsPcl23);
        FieldValue9 := 0;
        FieldValue10 := 0;
        FieldWord3 := PFields(FieldPtr)^.f div 10;
        FieldWord4 := 91;
        FieldWord5 := 0;
        FieldWord6 := 0;
        FieldCount12 := 0;
        FieldWord7 := 1092;
        FieldCount13 := longint(@ApAbsPclAssignFile4);
        FieldCount14 := longint(@ApAbsPclReadBlock2);
        FieldCount15 := longint(@ApAbsPclCloseFile);
        FieldCount16 := longint(@ApAbsPclAssignFile5);
        FieldCount17 := longint(@RunApAbsPcl4);
        FieldCount18 := longint(@ApAbsPclWriteBlock);
      end;
    end;
  end;
end;


{ Call UpdateSmalHel3. }
procedure FreeApAbsPcl4(var Arg4);

begin
  UpdateSmalHel3(PFields2(longint(Arg4))^.f, 8192);
  UpdateSmalHel3(longint(Arg4), 561);
end;


{ Call PFields3. }
procedure SetShowStatusProc(Arg7: pointer; Arg4: pointer);
var
  ArgView: longint absolute Arg4;

begin
  PFields3(PPointer(Arg7)^)^.f := ArgView;
end;


{ Call PFields4. }
procedure SetNextFileFunc(Arg7: pointer; Arg4: pointer);
var
  ArgView: longint absolute Arg4;

begin
  PFields4(PPointer(Arg7)^)^.f := ArgView;
end;


{ Call PFields5. }
procedure SetFileMask(Arg7: pointer; Arg4: TStr79);

begin
  PFields5(PLongint(Arg7)^)^.f := Arg4;
end;


{ Call PFields6. }
procedure SetFileList(Arg7: pointer; Arg4: longint);

begin
  PFields6(PPointer(Arg7)^)^.f := Arg4;
end;


{ Call ApMiscUpdateApMisc and fillchar. }
procedure ApAbsPclSetStatus2(Arg6: pointer; var Arg5; Arg4: word);

begin
  ApMiscUpdateApMisc(0);
  if GetSmalHel3(pointer(Arg5), Arg4) then begin
    fillchar(PByte(pointer(Arg5))^, Arg4, 0);                         { Initialise the work area. }
    PFields7(PPointer(Arg6)^)^.f := Arg4;
  end else begin
    CompArea6View8(PLongint(PPointer(Arg6)^)^, 8);
  end;
end;


{ Call UpdateSmalHel3. }
procedure ApAbsPclUpdateApAbsPcl18(Arg6: longint; var Arg5; Arg4: word);

begin
  UpdateSmalHel3(byte(Arg5), Arg4);
end;


{ Call ApMiscUpdateApMisc and PByteArray2. }
procedure ApAbsPclSetStatus3(Arg9: pointer; Arg7: pointer; Arg4: TStr79);
var
  Temp: word;
  ArgView: byte absolute Arg4;
  ArgView2: TFields8 absolute Arg4;

begin
  ApMiscUpdateApMisc(0);
  with PView2(PPointer(Arg9)^)^ do begin
    for Temp := 0 to FieldWord8-1 do begin
      if PByteArray2(Arg7)^[Temp]=0 then begin
        if FieldWord8<=longint(Temp)+word(ArgView)+1 then begin
          CompArea6View8(FieldCount19, 10008);
          exit;
        end else begin
          if Temp<>0 then begin
            PByteArray2(Arg7)^[Temp] := 59;
            inc(Temp);
          end;
          move(ArgView2.f, PByteArray2(Arg7)^[Temp], ArgView);        { Copy the data to the destination. }
          PByteArray2(Arg7)^[ArgView+Temp] := 0;
          exit;
        end;
      end;
    end;
  end;
  CompArea6View8(PLongint(PPointer(Arg9)^)^, 9921);
end;


{ Call PFields9. }
procedure SetDestinationDirectory(Arg7: pointer; Arg4: TStr67);

begin
  PFields9(PLongint(Arg7)^)^.f := UpdateApmiApmo4(Arg4);
end;


{ Update FieldData. }
procedure SetApAbsPcl5(Arg7: pointer; Arg4: TStr79);
var
  Num: TByteArray4;

begin
  with PView3(PPointer(Arg7)^)^ do begin
    if (FieldValue11<>0) and (length(ApmiApmoGetApmiApmo8(Arg4))=0) then begin
      FieldData := ApmiApmoGetApmiApmo9(FieldText)+Arg4;
    end else begin
      FieldData := Arg4;
    end;
  end;
end;


{ Call PFields10. }
procedure SetLogFileProc(Arg7: pointer; Arg4: pointer);
var
  ArgView: longint absolute Arg4;

begin
  PFields10(PPointer(Arg7)^)^.f := ArgView;
end;


{ Call PFields11. }
procedure SetAcceptFileFunc(Arg7: pointer; Arg4: pointer);
var
  ArgView: longint absolute Arg4;

begin
  PFields11(PPointer(Arg7)^)^.f := ArgView;
end;


{ Call PFields12. }
procedure SetBackgroundProc(Arg7: pointer; Arg4: pointer);
var
  ArgView: longint absolute Arg4;

begin
  PFields12(PPointer(Arg7)^)^.f := ArgView;
end;


{ Update FieldWord9, FieldWord10. }
procedure SetHandshakeWait(Arg7: pointer; Arg5: word; Arg4: word);

begin
  with PView4(PPointer(Arg7)^)^ do begin
    if Arg5<>0 then begin
      FieldWord9 := Arg5;
    end;
    if Arg4<>0 then begin
      FieldWord10 := Arg4;
    end;
  end;
end;


{ Call PFields13. }
procedure ApAbsPclUpdateApAbsPcl19(Arg5: pointer; Arg4: byte);

begin
  PFields13(PPointer(Arg5)^)^.f := Arg4;
end;


{ Call PFields14. }
procedure ApAbsPclUpdateApAbsPcl20(Arg7: pointer; Arg4: longint);

begin
  PFields14(PPointer(Arg7)^)^.f := Arg4 div 10;
end;


{ Return ApmiApmoGetApmiApmo6(FieldText2). }
function GetFilename(Arg4: pointer): TStr79;

begin
  with PView5(PPointer(Arg4)^)^ do begin
    GetFilename := ApmiApmoGetApmiApmo6(FieldText2);
  end;
end;


{ Compute the result using PFields15. }
function GetPathname(Arg4: pointer): TStr79;
var
  Num2: TByteArray4;

begin
  GetPathname := PFields15(PLongint(Arg4)^)^.f;
end;


{ Compute the result using PFields16. }
function GetFileSize(Arg4: pointer): longint;
var
  Total: TByteArray4;  { total }

begin
  GetFileSize := PFields16(PPointer(Arg4)^)^.f;
end;


{ Update Total. }
function GetBytesRemaining(Arg4: pointer): longint;
var
  Total: longint;  { total }

begin
  with PView6(PPointer(Arg4)^)^ do begin
    Total := FieldCount20-GetApAbsPcl(Arg4);
  end;
  if Total<0 then begin
    Total := 0;
  end;
  GetBytesRemaining := Total;
end;


{ Update Total, Temp2. }
function GetApAbsPcl(Arg4: pointer): longint;
var
  Num3: word;
  Total: word;  { OutBuffUsed result }
  Temp2: longint;  { temp2 }

begin
  with PView7(PPointer(Arg4)^)^ do begin
    Total := OutBuffUsed(PLongint(PPointer(Arg4)^)^);
    if Total>=FieldWord11 then begin
      if FieldWord11<>0 then begin
        Num3 := Total div FieldWord11*FieldWord12;
      end else begin
        Num3 := FieldWord12;
      end;
      Temp2 := FieldCount21-(Total-Num3);
      if Temp2>0 then begin
        GetApAbsPcl := Temp2;
      end else begin
        GetApAbsPcl := 0;
      end;
    end else begin
      GetApAbsPcl := FieldCount21;
    end;
  end;
end;


{ Compute the result using PFields17. }
function GetElapsedTics(Arg4: pointer): longint;
var
  Total: TByteArray4;  { total }

begin
  GetElapsedTics := PFields17(PPointer(Arg4)^)^.f;
end;


{ Compute the result using PFields18. }
function GetTotalErrors(Arg4: pointer): word;
var
  Num3: TByteArray4;

begin
  GetTotalErrors := PFields18(PPointer(Arg4)^)^.f;
end;


{ Compute the result using PFields19. }
function GetProtocol(Arg4: pointer): byte;
var
  Num3: TByteArray5;

begin
  GetProtocol := PFields19(PPointer(Arg4)^)^.f;
end;


{ Compute the result using PFields20. }
function GetBlockSize(Arg4: pointer): word;
var
  Num3: TByteArray4;

begin
  GetBlockSize := PFields20(PPointer(Arg4)^)^.f;
end;


{ Compute the result using GetApAbsPcl. }
function GetBlockNum(Arg4: pointer): word;
var
  Num3: TByteArray4;

begin
  GetBlockNum := GetApAbsPcl(Arg4) div PFields20(PPointer(Arg4)^)^.f;
end;


{ Compute the result using boolean. }
function SupportsBatch(Arg4: pointer): boolean;
var
  Num3: TByteArray5;

begin
  SupportsBatch := boolean(PFields21(PPointer(Arg4)^)^.f);
end;


{ Compute the result using PFields22. }
function GetCheckType(Arg4: pointer): byte;
var
  Num3: TByteArray5;

begin
  GetCheckType := PFields22(PPointer(Arg4)^)^.f;
end;


{ Compute the result using PFields23. }
function GetInitialFilePos(Arg4: pointer): longint;
var
  Total: TByteArray4;  { total }

begin
  GetInitialFilePos := PFields23(PPointer(Arg4)^)^.f;
end;


{ Update Total, Temp2. }
function ApAbsPclGetApAbsPcl7(Arg7: pointer; Arg4: pointer): longint;
var
  Total: longint;  { total }
  Temp2: longint;  { temp2 }
  ArgView: longint absolute Arg4;

begin
  with PView8(PPointer(Arg7)^)^ do begin
    if pointer(ArgView)=nil then begin
      ApAbsPclGetApAbsPcl7 := 0;
    end else begin
      Total := longint(FieldWord13)*100 div (FieldWord13+FieldWord14+longint(FieldWord15)*FieldWord16 div 1000);
      Temp2 := FieldWord16*Total div 100;
      if Temp2>0 then begin
        ApAbsPclGetApAbsPcl7 := ArgView div Temp2;
      end else begin
        ApAbsPclGetApAbsPcl7 := 0;
      end;
    end;
  end;
end;


{ Call ApAbsPclSetStatus5. }
procedure ShowFirstStatus(Arg4: pointer);

begin
  with PView9(PPointer(Arg4)^)^ do begin
    ApAbsPclSetStatus5(Arg4, FieldValue12=0, false);
    inc(FieldValue12);
  end;
end;


{ Call ApAbsPclSetStatus5. }
procedure ShowLastStatus(Arg4: pointer);

begin
  with PView10(PPointer(Arg4)^)^ do begin
    if FieldValue13<>0 then begin
      dec(FieldValue13);
      ApAbsPclSetStatus5(Arg4, false, FieldValue13=0);
    end;
  end;
end;


{ Update FieldCount22, FieldCount23, FieldCount24. }
procedure ResetStatus(Arg4: pointer);

begin
  with PView11(PPointer(Arg4)^)^ do begin
    if FieldValue14=0 then begin
      FieldCount22 := 0;
      FieldCount23 := 0;
    end;
    FieldCount24 := 0;
    FieldCount25 := 0;
    FieldWord17 := 0;
    FieldWord18 := 0;
    FieldWord19 := 0;
  end;
end;


{ Read a block from Temp4. }
function ApAbsPclReadBlock(Arg9: pointer; Arg7: TStr79; Arg4: pointer): longint;
var
  Num4: word;
  Num5: word;
  Num6: word;
  Temp3: TByteArray128;  { temp3 }
  Addr: pointer;  { argument to GetSmalHel3 }
  Total2: longint;  { total2 }
  Total3: longint;  { UpdateCrc32 result }
  Letter: char;  { letter }
  ArgView: longint absolute Arg4;
  Temp4: TFields24 absolute Temp3;  { file used by ApAbsPclReadBlock }

begin
  ApMiscUpdateApMisc(0);
  if pointer(ArgView)=nil then begin
    ArgView := 2147483647;
  end;
  if not GetSmalHel3(Addr, 8192) then begin
    CompArea6View8(PLongint(PPointer(Arg9)^)^, 10008);
  end else begin
    Letter := FaxArea12;
    FaxArea12 := ApMiscGetApMisc3;
    assign(Temp4, Arg7);                                              { Associate the file with its DOS name. }
    reset(Temp4, 1);
    FaxArea12 := Letter;
    Num6 := ioresult;
    if Num6<>0 then begin
      CompArea6View8(PLongint(PPointer(Arg9)^)^, Num6+10000);
    end else begin
      Total3 := -1;
      Total2 := 0;
      repeat
        blockread(Temp4, PByte(Addr)^, 8192, Num4);                   { Read the next block. }
        Num6 := ioresult;
        if Num6=0 then begin
          if ArgView<>2147483647 then begin
            inc(Total2, Num4);
            if Total2>ArgView then begin
              Num4 := Num4-(Total2-ArgView);
            end;
          end;
          for Num5 := 1 to Num4 do begin
            Total3 := UpdateCrc32(PItems(Addr)^[Num5], Total3);
          end;
        end;
      until (Num4=0) or ((Num6<>0) or (Total2>=ArgView));
      close(Temp4);                                                   { Release the file handle. }
      if ioresult=0 then begin
      end;
    end;
    ApAbsPclReadBlock := Total3;
    UpdateSmalHel3(Addr, 8192);
  end;
end;


{ Leave state unchanged; this entry has an empty body. }
procedure ApAbsPclUpdateApAbsPcl21(Arg6: word; Arg7: word; Arg5: word; Arg4: word);

begin
end;


{ Leave state unchanged; this entry has an empty body. }
procedure ApAbsPclUpdateApAbsPcl22(Arg7: word; Arg5: word; Arg4: word);

begin
end;


{ Set the result to 1. }
function ApAbsPclGetApAbsPcl8(Arg5: word; Arg4: word): byte;

begin
  ApAbsPclGetApAbsPcl8 := 1;
end;


{ Leave state unchanged; this entry has an empty body. }
procedure ApAbsPclUpdateApAbsPcl23(Arg5: word; Arg4: word);

begin
end;


{ Dispatch on DosStatus and call ApMiscUpdateApMisc, CompArea6View8. }
function ApAbsPclFindFile(Arg7: pointer; Arg4: pointer): byte;

begin
  ApMiscUpdateApMisc(0);
  with PView12(PPointer(Arg7)^)^ do begin
    if FieldValue15=0 then begin
      CompArea6View8(FieldCount26, 9916);
      ApMiscUpdateApMisc(9916);
      ApAbsPclFindFile := 0;
    end else begin
      if FieldValue16<>0 then begin
        FindFirst(FieldText3, 39, FieldValue17);                      { Start the directory search. }
        if DosStatus=18 then begin
          CompArea6View8(FieldCount26, 9906);
          PByte(Arg4)^ := 0;
          ApAbsPclFindFile := 0;
          exit;
        end else begin
          FieldValue16 := 0;
        end;
      end else begin
        FindNext(FieldValue17);                                       { Continue the directory search. }
      end;
      if DosStatus<>0 then begin
        case DosStatus of
          3: begin
            CompArea6View8(FieldCount26, 9905);
          end;
        end;
        PByte(Arg4)^ := 0;
        ApAbsPclFindFile := 0;
      end else begin
        PStr79(Arg4)^ := ApmiApmoGetApmiApmo9(ApmiApmoGetApmiApmo8(FieldText3))+FieldText4;
        ApAbsPclFindFile := 1;
      end;
    end;
  end;
end;


{ Update Temp5, Temp6 and call ApMiscUpdateApMisc. }
function ApAbsPclSetStatus4(Arg7: pointer; var Arg4): boolean;
var
  Num7: word;
  Temp5: word;
  Temp6: word;  { temp6 }
  Value: byte absolute Temp6;

begin
  ApMiscUpdateApMisc(0);
  with PView13(PPointer(Arg7)^)^ do begin
    if PByteArray2(FieldPtr2)^[FieldWord20]=0 then begin
      ApAbsPclSetStatus4 := false;
      byte(Arg4) := 0;
    end else begin
      if FieldWord20<>0 then begin
        inc(FieldWord20);
      end;
      if longint(FieldWord20)+80>65535 then begin
        Num7 := 65535;
      end else begin
        Num7 := FieldWord20+80;
      end;
      for Temp5 := FieldWord20 to Num7 do begin
        if (PByteArray2(FieldPtr2)^[Temp5]=59) or (PByteArray2(FieldPtr2)^[Temp5]=0) then begin
          Temp6 := Temp5-FieldWord20;
          { Copy the data to the destination. }
          move(PByteArray2(FieldPtr2)^[FieldWord20], TFields8(Arg4).f, Temp6);
          byte(Arg4) := Value;
          ApAbsPclSetStatus4 := true;
          inc(FieldWord20, Temp6);
          exit;
        end;
      end;
      CompArea6View8(FieldCount27, 9921);
      ApAbsPclSetStatus4 := false;
      byte(Arg4) := 0;
    end;
  end;
end;


{ Associate a path with FieldData2. }
procedure ApAbsPclAssignFile4(Arg4: pointer);
var
  Num8: word;
  Num3: TByteArray4;

begin
  with PView14(PPointer(Arg4)^)^ do begin
    ApMiscUpdateApMisc(0);
    if FieldValue18<>0 then begin
      exit;
    end;
    if FieldValue19=0 then begin
      CompArea6View8(FieldCount28, 2);
    end else begin
      FieldCh := FaxArea12;
      FaxArea12 := ApMiscGetApMisc3;
      assign(FieldData2, FieldText5);                                 { Associate the file with its DOS name. }
      reset(FieldData2, 1);
      FaxArea12 := FieldCh;
      Num8 := ioresult;
      if Num8<>0 then begin
        CompArea6View8(FieldCount28, Num8+0);
      end else begin
        FieldCount29 := filesize(FieldData2);
        FieldCount30 := FieldCount29;
        ApAbsPclSetStatus5(Arg4, false, false);
        GetFTime(FieldValue20, FieldValue21);                         { Read the packed file time. }
        FieldCount31 := 0;
        FieldCount32 := 0;
        FieldCount33 := 0;
        FieldValue22 := 0;
        FieldValue18 := 1;
      end;
    end;
  end;
end;


{ Call close. }
procedure ApAbsPclCloseFile(Arg4: pointer);

begin
  with PView15(PPointer(Arg4)^)^ do begin
    if FieldValue23<>0 then begin
      close(FieldData3);                                              { Release the file handle. }
      if ioresult<>0 then begin
      end;
      FieldValue23 := 0;
    end;
  end;
end;


{ Read a block from FieldData4. }
function ApAbsPclReadBlock2(Arg9: pointer; var Arg7; var Arg4): byte;
var
  Num7: word;
  Temp5: word;  { temp5 }
  Temp6: word;  { temp6 }
  Temp7: word;  { argument to CompArea6View8 }

begin
  ApMiscUpdateApMisc(0);
  with PView16(PPointer(Arg9)^)^ do begin
    if FieldCount34>FieldCount35 then begin
      FieldCount35 := FieldCount34;
    end;
    if FieldCount34<FieldCount36 then begin
      FieldCount35 := FieldCount34;
    end;
    if word(Arg4)+FieldCount34>FieldCount35 then begin
      Temp5 := FieldCount35-FieldCount34;
      if Temp5>0 then begin
        { Copy the data to the destination. }
        move(PByteArray2(FieldPtr3)^[FieldCount34-FieldCount37], PByte(FieldPtr3)^, Temp5);
      end;
      Temp6 := 8192-Temp5;
      seek(FieldData4, FieldCount35);
      blockread(FieldData4, PByteArray2(FieldPtr3)^[Temp5], Temp6, Num7);
      Temp7 := ioresult;
      if Temp7<>0 then begin
        CompArea6View8(FieldCount38, Temp7+0);
        ApAbsPclReadBlock2 := 1;
        word(Arg4) := 0;
        exit;
      end else begin
        FieldCount37 := FieldCount34;
        FieldCount35 := FieldCount34+8192;
      end;
      if Num7<Temp6 then begin
        FieldCount39 := Temp5+Num7;
        { Initialise the work area. }
        fillchar(PByteArray2(FieldPtr3)^[FieldWord21], 8192-FieldCount39, DgroArea142);
        inc(FieldCount39, FieldCount37);
        FieldValue24 := 1;
      end else begin
        FieldValue24 := 0;
      end;
    end;
    move(PByteArray2(FieldPtr3)^[FieldCount34-FieldCount37], byte(Arg7), word(Arg4));
    ApAbsPclReadBlock2 := 0;
    FieldCount36 := FieldCount34;
    if (FieldValue24<>0) and (word(Arg4)+FieldCount34>=FieldCount39) then begin
      ApAbsPclReadBlock2 := 1;
      word(Arg4) := FieldCount39-FieldCount34;
    end;
  end;
end;


{ Associate a path with Temp13. }
function ApAbsPclAssignFile2(var Arg4): boolean;
var
  Temp8: TStr67;  { temp8 }
  Temp9: TStr8;  { temp9 }
  Temp10: TStr4;  { temp10 }
  Num9: word;
  Temp11: TByteArray128;  { temp11 }
  Value2: byte absolute Temp10;
  Temp12: TByteArray5 absolute Temp10;
  Temp13: TFields24 absolute Temp11;  { file used by ApAbsPclAssignFile2 }

begin
  FSplit(TStr79(Arg4), Temp8, Temp9, Value2);                         { Separate the drive, path, name and extension. }
  Temp12[Value2] := 49;
  repeat
    TStr79(Arg4) := Temp8+Temp9+Temp10;
    assign(Temp13, TStr79(Arg4));
    reset(Temp13, 1);
    Num9 := ioresult;
    if Num9=0 then begin
      close(Temp13);
      Temp12[Value2] := Temp12[Value2]+1;
    end;
  until (Num9<>0) or (Temp12[Value2]>57);
  if Num9=0 then begin
    Temp12[Value2] := 65;
    repeat
      TStr79(Arg4) := Temp8+Temp9+Temp10;
      assign(Temp13, TStr79(Arg4));                                   { Associate the file with its DOS name. }
      reset(Temp13, 1);
      Num9 := ioresult;
      if Num9=0 then begin
        close(Temp13);
        Temp12[Value2] := Temp12[Value2]+1;
      end;
    until (Num9<>0) or (Temp12[Value2]>90);
  end;
  ApAbsPclAssignFile2 := Num9<>0;
end;


{ Associate a path with FieldData5. }
procedure ApAbsPclAssignFile5(Arg4: pointer);
var
  Temp14: TStr67;  { argument to FSplit }
  Temp15: TStr8;  { argument to FSplit }
  Temp: TStr4;  { argument to FSplit }
  Num: word;
  Temp16: TFields8 absolute Temp15;

begin
  with PView17(PPointer(Arg4)^)^ do begin
    FieldCh2 := FaxArea12;
    FaxArea12 := ApMiscGetApMisc3;
    assign(FieldData5, FieldData6);                                   { Associate the file with its DOS name. }
    reset(FieldData5, 1);
    FaxArea12 := FieldCh2;
    Num := ioresult;
    if (Num<>0) and (Num<>2) then begin
      CompArea6View8(FieldCount40, Num+0);
    end else if (Num=0) and (FieldValue25=0) then begin
      CompArea6View8(FieldCount40, 19911);
    end else begin
      close(FieldData5);
      if ioresult=0 then begin                                        { Check the file operation. }
      end;
      if (Num=0) and (FieldValue25=1) then begin
        FSplit(FieldData6, Temp14, Temp15, Temp);
        Temp16.f := 36;
        FieldData6 := Temp14+Temp15+Temp;
        CompArea6View8(FieldCount40, 19910);
      end;
      ApAbsPclSetStatus5(Arg4, false, false);
      ApMiscUpdateApMisc(0);
      assign(FieldData5, FieldData6);                                 { Associate the file with its DOS name. }
      rewrite(FieldData5, 1);
      Num := ioresult;
      if Num<>0 then begin
        CompArea6View8(FieldCount40, Num+0);
      end else begin
        FieldCount41 := 0;
        FieldCount42 := 0;
        FieldCount43 := FieldCount41+8192;
        FieldValue26 := 1;
        ApMiscUpdateApMisc(0);
        exit;
      end;
    end;
    close(FieldData5);                                                { Release the file handle. }
  end;
  if ioresult<>0 then begin
  end;
end;


{ Write a block to FieldData7. }
procedure ApAbsPclWriteBlock(Arg4: pointer);
var
  Num8: word;
  Num2: word;
  Num3: word;

begin
  with PView18(PPointer(Arg4)^)^ do begin
    if FieldValue27<>0 then begin
      Num8 := FieldCount44-FieldCount45;
      blockwrite(FieldData7, PByte(FieldPtr4)^, Num8, Num2);          { Write the buffered data. }
      Num3 := ioresult;
      if Num3<>0 then begin
        CompArea6View8(FieldCount46, Num3+0);
      end;
      if Num8<>Num2 then begin
        CompArea6View8(FieldCount46, 101);
      end;
      close(FieldData7);
      if ioresult<>0 then begin
      end;
      FieldValue27 := 0;
    end;
  end;
end;


{ Position the file cursor in FieldData9. }
function RunApAbsPcl4(Arg6: pointer; var Arg5; Arg4: word): byte;
var
  Num7: word;
  Temp5: word;  { temp5 }
  Temp6: word;  { temp6 }

  { Write a block to FieldData8. }
  procedure ApAbsPclWriteBlock3;
  var
    Value3: byte;
    Temp17: TByteArray1;  { argument to UartArea39 }
    Flag: boolean;  { argument to UartArea39 }
    Flag2: boolean;  { boolean for ApAbsPclWriteBlock3 }
    Temp18: TByteArray4;  { temp18 }

  begin
    with PView19(PPointer(Arg6)^)^ do begin
      if FlagIsSet(FieldWord22, 4) then begin                         { Test the selected bits. }
        IntOff;
        UartArea39(FieldPtr5, Temp17, Flag);
        if FlagIsSet(PFields25(FieldPtr5)^.f, 2) and FlagIsSet(PFields26(FieldPtr5)^.f, 32) then begin
          Value3 := 1;
          Flag2 := not Flag;
        end else begin
          Value3 := 0;
          Flag2 := Flag;
        end;
        if Flag2 then begin
          SetRTS(FieldPtr5, boolean(Value3));
        end;
        IntOn;
      end else begin
        Flag2 := false;
      end;
      blockwrite(FieldData8, PByte(FieldPtr6)^, Temp5, Temp6);        { Write the buffered data. }
      if FlagIsSet(FieldWord22, 4) and Flag2 then begin
        SetRTS(FieldPtr5, Value3=0);
      end;
    end;
    ApMiscUpdateApMisc(0);
  end;


begin
  ApMiscUpdateApMisc(0);
  RunApAbsPcl4 := 1;
  with PView20(PPointer(Arg6)^)^ do begin
    if FieldValue28=0 then begin
      CompArea6View8(FieldCount47, 103);
    end else begin
      if FieldCount48<FieldCount49 then begin
        if FieldCount48>FieldCount50 then begin
          seek(FieldData9, FieldCount50);                             { Position the file before the next transfer. }
          Temp5 := FieldCount48-FieldCount50;
          ApAbsPclWriteBlock3;
          Num7 := ioresult;
          if Num7<>0 then begin
            CompArea6View8(FieldCount47, Num7+0);
            exit;
          end;
          if Temp5<>Temp6 then begin
            CompArea6View8(FieldCount47, 101);
            exit;
          end;
        end else begin
          FieldCount50 := FieldCount48;
          FieldCount51 := FieldCount50+8192;
          seek(FieldData9, FieldCount48);                             { Position the file before the next transfer. }
          Num7 := ioresult;
          if Num7<>0 then begin
            CompArea6View8(FieldCount47, Num7+0);
            exit;
          end;
        end;
      end;
      if Arg4+FieldCount48>FieldCount51 then begin
        Temp5 := FieldCount48-FieldCount50;
        ApAbsPclWriteBlock3;
        Num7 := ioresult;                                             { Check the file operation. }
        if Num7<>0 then begin
          CompArea6View8(FieldCount47, Num7+0);
          exit;
        end;
        if Temp5<>Temp6 then begin
          CompArea6View8(FieldCount47, 101);
          exit;
        end;
        FieldCount50 := FieldCount48;
        FieldCount51 := FieldCount50+8192;
        FieldCount49 := FieldCount48;
      end;
      { Copy the data to the destination. }
      move(byte(Arg5), PByteArray2(FieldCount52)^[FieldCount48-FieldCount50], Arg4);
      inc(FieldCount49, Arg4);
      RunApAbsPcl4 := 0;
    end;
  end;
end;


{ Call ApMiscUpdateApMisc and FieldData10. }
procedure ApAbsPclSetStatus5(Arg7: pointer; Arg5: boolean; Arg4: boolean);
var
  Num8: word;
  ArgView3: byte absolute Arg5;
  ArgView2: byte absolute Arg4;

begin
  with PView21(PPointer(Arg7)^)^ do begin
    Num8 := PortStatus;
    if (PortStatus=9938) or (PortStatus=9937) then begin
      ApMiscUpdateApMisc(0);
    end;
    FieldData10(Arg7, ArgView3, ArgView2);
  end;
  ApMiscUpdateApMisc(Num8);
end;


{ Call delete and compute the return value. }
function TrimZeros(Arg4: string): string;
var
  Num10: word;
  ArgView: byte absolute Arg4;
  ArgView2: TByteArray256 absolute Arg4;

begin
  while (ArgView>0) and (ArgView2[ArgView]<=32) do begin
    dec(ArgView);
  end;
  Num10 := 1;
  while (ArgView>=Num10) and ((ArgView2[Num10]<=32) or (ArgView2[Num10]=48)) do begin
    inc(Num10);
  end;
  dec(Num10);
  if Num10>0 then begin
    delete(Arg4, 1, Num10);                                           { Remove characters from the string. }
  end;
  TrimZeros := Arg4;
end;


{ Update Arg4. }
function OctalStr(Arg4: longint): string;
type
  digits = array[0..15] of char;
var
  Num8: word;

begin
  OctalStr[0] := #12;
  for Num8 := 0 to 11 do begin
    OctalStr[12-Num8] := digits(AbsPArea2)[Arg4 and 7];
    Arg4 := Arg4 shr 3;
  end;
end;


{ Update Arg4, Total5, Idx. }
function OctalStr2Long(Arg4: string): longint;
var
  Idx: integer;
  Num11: word;
  Total4: longint;  { argument to val }
  Total5: longint;  { total5 }
  Num12: word;
  ArgView: byte absolute Arg4;
  ArgView2: TCharArray256 absolute Arg4;

begin
  OctalStr2Long := 0;
  Arg4 := TrimZeros(Arg4);
  if ArgView<=10 then begin
    Total5 := 0;
    Num11 := 1;
    for Idx := ArgView downto 1 do begin
      if not (ord(ArgView2[Idx]) in AbsPArea3) then begin
        exit;
      end;
      val(ArgView2[Idx], Total4, Num12);                              { Read the number and return the error position. }
      Total5 := Total4*CnstArea122View[Num11]+Total5;
      inc(Num11);
    end;
    OctalStr2Long := Total5;
  end;
end;


{ Update Temp23, Temp22 and call UnpackTime. }
function ApAbsPclUnpackDate(Arg4: longint): longint;
var
  Temp5: TByteArray1;  { temp5 }
  Num3: byte;
  Temp6: TByteArray1;  { temp6 }
  Total: byte;  { argument to SecondsSinceMidnight }
  Temp7: TByteArray1;  { temp7 }
  Temp19: byte;  { argument to SecondsSinceMidnight }
  Temp20: longint;  { temp20 }
  Temp21: word;  { argument to UnpackTime }
  Temp22: longint;  { SecondsSinceMidnight result }
  Temp23: longint;  { DayNumber result }
  Num13: word;
  Value4: longint;
  Temp24: TFields27 absolute Temp20;
  Num14: word absolute Temp20;
  Temp25: TByteArray8 absolute Temp23;

begin
  UnpackTime(Arg4, Temp21);                                           { Separate the DOS date and time. }
  Temp23 := DayNumber(Temp24.f, Num14, Temp21);
  Temp22 := SecondsSinceMidnight(Temp19, Total, Num3);
  SetDateCalc4(Temp23, Temp23, 0, -(3600*AbsPArea));
  SetDateCalc3(Temp25, AbsPArea4, Num13, Value4);
  ApAbsPclUnpackDate := Num13*86400+Value4;
end;


{ Return pointer(Total6). }
function ApAbsPclPackDate(Arg4: longint): pointer;
var
  Num3: word;
  Total: word;  { total }
  Temp19: word;  { temp19 }
  Temp2: TByteArray2;  { argument to SetDateCalc }
  Temp20: TByteArray2;  { argument to SetDateCalc }
  Temp21: TByteArray2;  { argument to SetDateCalc }
  Temp22: longint;  { argument to SetDateCalc2 }
  Temp23: longint;  { argument to SetDateCalc4 }
  Total6: longint;  { argument to PackTime }
  Value5: byte;
  Value4: byte;
  Value6: byte;

begin
  SetDateCalc4(AbsPArea4Count, Temp23, 0, Arg4);
  SetDateCalc4(Temp23, Temp23, 0, 3600*AbsPArea);
  SetDateCalc(Temp23, Temp2, Temp20, Temp21);
  SetDateCalc2(Temp22, Value5, Value4, Value6);
  Temp19 := Value5;
  Total := Value4;
  Num3 := Value6;
  PackTime(Temp21, Total6);                                           { Pack the date and time for DOS. }
  ApAbsPclPackDate := pointer(Total6);
end;


{ Return ApAbsPclUnpackDate(Total). }
function ApAbsPclGetApAbsPcl9: longint;
var
  Total: longint;  { total }
  Temp19: TByteArray2;  { argument to GetTime }
  Temp2: TByteArray2;  { argument to GetTime }
  Temp20: TByteArray2;  { argument to GetTime }
  Temp21: TByteArray2;  { argument to GetDate }
  Temp26: TByteArray2;  { argument to GetDate }
  Temp22: TByteArray2;  { argument to GetDate }
  Temp27: TByteArray2;  { argument to GetTime }
  Temp23: TByteArray2;  { argument to GetDate }

begin
  GetTime(Temp20, Temp2, Temp19, Temp27);                             { Read the system clock. }
  GetDate(Temp22, Temp26, Temp21, Temp23);
  PackTime(Temp22, Total);
  ApAbsPclGetApAbsPcl9 := ApAbsPclUnpackDate(Total);
end;


{ Update AbsPArea5, AbsPArea4Count. }
procedure ApAbsPclUpdateApAbsPcl24;

begin
  AbsPArea5 := 0;
  AbsPArea4Count := DayNumber(1, 1, 1970);
end;

end.
