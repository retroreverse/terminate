{ Printing. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FaxPrint;
interface
uses Imports;
procedure RunFaxPrint(var Arg3; Arg2: word);
procedure RunFaxPrint2(var Arg6; var Arg3; Arg2: word);
function RunFaxPrint3(var Arg3; Arg2: word): word;
procedure RunFaxPrint4(var Arg3; Arg2: byte);
function FaxPrintFormatNumber(Arg2: longint): string;
procedure RunFaxPrint5(var Arg7; Arg4: word; var Arg5; var Arg2);
procedure FaxPrintSetStatus(var Arg2);
procedure FreeFaxPrint(var Arg2);
procedure SetFaxPrint(var Arg3; Arg2: word);
procedure SetFaxPrint2(var Arg3; Arg2: word);
function GetFaxPrint(var Arg3; Arg2: word): boolean;
procedure SetFaxPrint3(var Arg5; Arg2: pointer);
procedure SetFaxPrint4(var Arg5; Arg2: pointer);
procedure SetFaxPrint5(var Arg5; Arg2: pointer);
function FaxPrintSetStatus2(Arg2: word): byte;
function FaxPrintSetStatus3(Arg3: word; Arg2: word): byte;
function FaxPrintSetStatus4(Arg3: word; Arg2: word): byte;
procedure RunFaxPrint6(var Arg3; Arg2: byte);
procedure RunFaxPrint7(var Arg3; Arg2: byte);
procedure RunFaxPrint8(var Arg3; Arg2: byte);
procedure RunFaxPrint9(var Arg3; Arg2: byte);
procedure FaxPrintAssignFile;
procedure FaxPrintWriteFaxPrint;
procedure FaxPrintCloseFile;
procedure PollFaxPrint(var Arg3; Arg2: word);
procedure RunFaxPrint10(Arg2: string);
function GetFaxPrintPage: string;
procedure SetFaxPrint6(var Arg5; Arg3: word; Arg2: char);
procedure FaxPrintClearBuffer;
procedure FaxPrintUpdateFaxPrint34;
procedure RunFaxPrint12;
function FaxPrintSetStatus5(Arg8: word; Arg7: word; Arg6: longint; Arg5: word; Arg2: TByteArray16): byte;
procedure SetFaxPrint7(var Arg5; Arg3: word; Arg2: char);
procedure ProcessFaxPrint;
procedure FaxPrintUpdateFaxPrint35;
procedure RunFaxPrint14;
function FaxPrintSetStatus6(Arg8: word; Arg7: word; Arg6: pointer; Arg5: word; Arg2: TByteArray16): byte;
procedure RunFaxPrint15(var Arg7; Arg4: word; var Arg5; var Arg2);
procedure RunFaxPrint16(var Arg7; Arg4: word; var Arg5; var Arg2);
procedure RunFaxPrint17(var Arg7; Arg4: word; var Arg5; var Arg2);
procedure ProcessFaxPrint2(var Arg3; Arg2: word);
procedure RunFaxPrint18(Arg2: string);
function GetFaxPrintPage2: string;
procedure FaxPrintClearBuffer2;
procedure FaxPrintUpdateFaxPrint36;
procedure RunFaxPrint20;
function FaxPrintSetStatus7(Arg8: word; Arg7: word; Arg6: pointer; Arg5: word; Arg2: TByteArray16): byte;
procedure FaxPrintClearBuffer3;
procedure FaxPrintUpdateFaxPrint37;
procedure FaxPrintUpdateFaxPrint38;
function FaxPrintSetStatus8(Arg8: word; Arg7: word; Arg6: pointer; Arg5: word; Arg2: TByteArray16): byte;
procedure FaxPrintSetStatus9(Arg7: pointer; Arg4: byte; Arg5: TStr79; Arg2: TStr79);
implementation

{ Fill the destination with words from AX. }
procedure RunFaxPrint(var Arg3; Arg2: word); assembler;

  asm
    xor ax,ax
    les di,dword ptr Arg3
    cld
    mov cx,word ptr Arg2
    shr cx,1
    rep stosw
    adc cx,cx
    rep stosb
  end;


{ Copy words from the source to the destination buffer. }
procedure RunFaxPrint2(var Arg6; var Arg3; Arg2: word); assembler;

  asm
    push ds
    mov cx,word ptr Arg2
    lds si,dword ptr Arg6
    les di,dword ptr Arg3
    cld
    shr cx,1
    rep movsw
    adc cx,cx
    rep movsb
    pop ds
  end;


{ Scan backwards past zero bytes to find the length of the populated data. }
function RunFaxPrint3(var Arg3; Arg2: word): word; assembler;

  asm
    mov cx,word ptr Arg2
    jcxz @Branch1
    les di,dword ptr Arg3
    add di,cx
    dec di
    std
    xor al,al
    repe scasb
    cld
    jne @Branch2
    mov cx,$FFFF
  @Branch2:
    inc cx
  @Branch1:
    mov ax,cx
  end;


{ Query the DOS device flags for the printer handle. }
procedure RunFaxPrint4(var Arg3; Arg2: byte); assembler;

  asm
    les di,dword ptr Arg3
    mov bx,word ptr es:[di]
    mov ax,$4400
    int $21
    jb @Branch3
    xor ax,ax
    test dl,$80
    je @Branch3
    and dx,$AF
    or dl,$20
    cmp byte ptr Arg2,0
    jne @Branch4
    and dl,$DF
  @Branch4:
    mov ax,$4401
    int $21
    jb @Branch3
    xor ax,ax
  @Branch3:
    mov word ptr DosStatus,ax
  end;


{ Return Temp. }
function FaxPrintFormatNumber(Arg2: longint): string;
var
  Temp: string;  { argument to str }

begin
  str(Arg2, Temp);                                                    { Convert the number to text. }
  FaxPrintFormatNumber := Temp;
end;


{ Load source and destination far pointers for the fax raster operation. }
procedure RunFaxPrint5(var Arg7; Arg4: word; var Arg5; var Arg2); assembler;

  asm
    push ds
    lds si,dword ptr Arg7
    mov ax,word ptr Arg4
    les di,dword ptr Arg5
    push di
    cld
    xor dx,dx
    mov cx,3
    div cx
    mov cx,ax
    cmp cx,$200
    jbe @Branch5
    mov cx,$200
  @Branch5:
    push cx
    lodsw
    xchg al,ah
    mov bx,ax
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl cx,1
    shl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    or cx,dx
    xchg cl,ch
    mov word ptr es:[di],cx
    inc di
    inc di
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl ax,1
    rcl cx,1
    shl cx,1
    shl ax,1
    rcl cx,1
    shl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl bx,1
    rcl dx,1
    shl dx,1
    shl bx,1
    rcl dx,1
    lodsb
    mov bl,al
    shl al,1
    rcl cx,1
    shl al,1
    rcl cx,1
    shl cx,1
    shl al,1
    rcl cx,1
    shl al,1
    rcl cx,1
    shl al,1
    rcl cx,1
    shl cx,1
    shl al,1
    rcl cx,1
    shl al,1
    rcl cx,1
    shl al,1
    rcl cx,1
    shl cx,1
    shl bl,1
    rcl dx,1
    shl bl,1
    rcl dx,1
    shl dx,1
    shl bl,1
    rcl dx,1
    shl bl,1
    rcl dx,1
    shl bl,1
    rcl dx,1
    shl dx,1
    shl bl,1
    rcl dx,1
    shl bl,1
    rcl dx,1
    shl bl,1
    rcl dx,1
    or cx,dx
    xchg cl,ch
    mov word ptr es:[di],cx
    inc di
    inc di
    pop cx
    dec cx
    jcxz @Branch6
    jmp @Branch5
  @Branch6:
    pop bx
    sub di,bx
    mov bx,di
    les di,dword ptr Arg2
    mov word ptr es:[di],bx
    pop ds
  end;


{ Update FieldData, FieldWord, FieldCount and call ApMiscUpdateApMisc. }
procedure FaxPrintSetStatus(var Arg2);

begin
  ApMiscUpdateApMisc(0);
  if not GetSmalHel3(pointer(Arg2), 332) then begin
    ApMiscUpdateApMisc(8);
  end else begin
    RunFaxPrint(PByte(pointer(Arg2))^, 332);
    with PView(pointer(Arg2))^ do begin
      FieldData := 'PRN';
      FieldWord := DgroArea52;
      if GetSmalHel3(FieldPtr, 2048) then begin
        RunFaxPrint(PByte(FieldPtr)^, 2048);
        if not GetSmalHel3(FieldPtr2, 9216) then begin
        end else begin
          RunFaxPrint(PByte(FieldPtr2)^, 9216);
          if not GetSmalHel3(FieldPtr3, 2048) then begin
          end else begin
            RunFaxPrint(PByte(FieldPtr3)^, 2048);
            FieldCount := 0;
            FieldCount2 := 0;
            FieldCount3 := 0;
            exit;
          end;
        end;
      end;
    end;
    ApMiscUpdateApMisc(8);
    with PView2(pointer(Arg2))^ do begin
      UpdateSmalHel3(FieldPtr4, 2048);
      UpdateSmalHel3(FieldPtr5, 9216);
      UpdateSmalHel3(FieldPtr6, 2048);
    end;
    UpdateSmalHel3(pointer(Arg2), 332);
  end;
end;


{ Call UpdateSmalHel3. }
procedure FreeFaxPrint(var Arg2);

begin
  with PView3(pointer(Arg2))^ do begin
    UpdateSmalHel3(FieldValue, 2048);
    UpdateSmalHel3(FieldValue2, 9216);
    UpdateSmalHel3(FieldValue3, 2048);
  end;
  UpdateSmalHel3(pointer(Arg2), 332);
end;


{ Update FieldWord2. }
procedure SetFaxPrint(var Arg3; Arg2: word);

begin
  with PView4(pointer(Arg3))^ do begin
    FieldWord2 := not FaxPArea and Arg2 or FieldWord2;
  end;
end;


{ Update FieldWord3. }
procedure SetFaxPrint2(var Arg3; Arg2: word);

begin
  with PView5(pointer(Arg3))^ do begin
    FieldWord3 := not (not FaxPArea and Arg2) and FieldWord3;
  end;
end;


{ Compute the result using PFields. }
function GetFaxPrint(var Arg3; Arg2: word): boolean;
var
  Temp4: TByteArray5;  { temp4 }

begin
  GetFaxPrint := PFields(pointer(Arg3))^.f and Arg2=Arg2;
end;


{ Call PFields2. }
procedure SetFaxPrint3(var Arg5; Arg2: pointer);
var
  ArgView: longint absolute Arg2;

begin
  PFields2(pointer(Arg5))^.f := ArgView;
end;


{ Call PFields3. }
procedure SetFaxPrint4(var Arg5; Arg2: pointer);
var
  ArgView: longint absolute Arg2;

begin
  PFields3(pointer(Arg5))^.f := ArgView;
end;


{ Call PFields4. }
procedure SetFaxPrint5(var Arg5; Arg2: pointer);
var
  ArgView: longint absolute Arg2;

begin
  PFields4(pointer(Arg5))^.f := ArgView;
end;


{ Call ApMiscUpdateApMisc and compute the return value. }
function FaxPrintSetStatus2(Arg2: word): byte;
var
  Num: TByteArray1;

begin
  with PView6(FaxPArea13)^ do begin
    if FieldPtr7<>nil then begin
      FaxPrintSetStatus2 := lo(FieldData2(Arg2));
    end else begin
      FaxPrintSetStatus2 := 0;
    end;
  end;
  ApMiscUpdateApMisc(0);
end;


{ Call ApMiscUpdateApMisc and compute the return value. }
function FaxPrintSetStatus3(Arg3: word; Arg2: word): byte;
var
  Num: TByteArray1;
  ArgView: longint absolute Arg2;

begin
  with PView7(FaxPArea13)^ do begin
    if FieldPtr8<>nil then begin
      FaxPrintSetStatus3 := lo(FieldData3(ArgView));
    end else begin
      FaxPrintSetStatus3 := 0;
    end;
  end;
  ApMiscUpdateApMisc(0);
end;


{ Call ApMiscUpdateApMisc and compute the return value. }
function FaxPrintSetStatus4(Arg3: word; Arg2: word): byte;
var
  Num: TByteArray1;
  ArgView: longint absolute Arg2;

begin
  with PView8(FaxPArea13)^ do begin
    if FieldPtr9<>nil then begin
      FaxPrintSetStatus4 := lo(FieldData4(ArgView));
    end else begin
      FaxPrintSetStatus4 := 0;
    end;
  end;
  ApMiscUpdateApMisc(0);
end;


{ Call SetFaxPrint and SetFaxPrint2. }
procedure RunFaxPrint6(var Arg3; Arg2: byte);

begin
  if Arg2<>0 then begin
    SetFaxPrint(byte(Arg3), 1);
  end else begin
    SetFaxPrint2(byte(Arg3), 1);
  end;
end;


{ Call SetFaxPrint and SetFaxPrint2. }
procedure RunFaxPrint7(var Arg3; Arg2: byte);

begin
  if Arg2<>0 then begin
    SetFaxPrint(byte(Arg3), 2);
  end else begin
    SetFaxPrint2(byte(Arg3), 2);
  end;
end;


{ Call SetFaxPrint and SetFaxPrint2. }
procedure RunFaxPrint8(var Arg3; Arg2: byte);

begin
  if Arg2<>0 then begin
    SetFaxPrint(byte(Arg3), 4);
  end else begin
    SetFaxPrint2(byte(Arg3), 4);
  end;
end;


{ Call SetFaxPrint and SetFaxPrint2. }
procedure RunFaxPrint9(var Arg3; Arg2: byte);

begin
  if Arg2<>0 then begin
    SetFaxPrint(byte(Arg3), 8);
  end else begin
    SetFaxPrint2(byte(Arg3), 8);
  end;
end;


{ Associate a path with FieldData5. }
procedure FaxPrintAssignFile;

begin
  with PView9(FaxPArea13)^ do begin
    assign(FieldData5, FieldText);                                    { Associate the file with its DOS name. }
    rewrite(FieldData5, 1);
    ApMiscUpdateApMisc(ioresult);
    if PortStatus<>0 then begin
      exit;
    end;
    RunFaxPrint4(FieldValue4, 1);
    FieldWord4 := 0;
  end;
end;


{ Write a block to FieldData6. }
procedure FaxPrintWriteFaxPrint;

begin
  if PortStatus<>0 then begin
    exit;
  end;
  with PView10(FaxPArea13)^ do begin
    blockwrite(FieldData6, PByte(FieldPtr10)^, FieldWord5);           { Write the buffered data. }
    ApMiscUpdateApMisc(ioresult);
    if PortStatus<>0 then begin
      exit;
    end;
    FieldWord5 := 0;
    if FaxPrintSetStatus2(FieldWord5)<>0 then begin
      ApMiscUpdateApMisc(2926);
    end;
  end;
end;


{ Call FaxPrintWriteFaxPrint and close. }
procedure FaxPrintCloseFile;

begin
  with PView11(FaxPArea13)^ do begin
    if FieldWord6>0 then begin
      FaxPrintWriteFaxPrint;
    end;
    close(FieldData7);                                                { Release the file handle. }
  end;
  if ioresult<>0 then begin
  end;
end;


{ Call FaxPrintWriteFaxPrint and RunFaxPrint2. }
procedure PollFaxPrint(var Arg3; Arg2: word);
var
  Num: word;
  Num2: word;

begin
  with PView12(FaxPArea13)^ do begin
    Num2 := 0;
    repeat
      if Arg2>2048 then begin
        Num := 2048;
      end else begin
        Num := Arg2;
      end;
      if FieldWord7+Num>2048 then begin
        FaxPrintWriteFaxPrint;
      end;
      if PortStatus<>0 then begin
        exit;
      end;
      RunFaxPrint2(TByteArray2(Arg3)[Num2], PByteArray2(FieldCount4)^[FieldWord7], Num);
      inc(FieldWord7, Num);
      inc(Num2, Num);
      dec(Arg2, Num);
    until Arg2=0;
  end;
end;


{ Call PollFaxPrint. }
procedure RunFaxPrint10(Arg2: string);
var
  ArgView: TFields6 absolute Arg2;
  ArgView2: byte absolute Arg2;

begin
  PollFaxPrint(ArgView.f, ArgView2);
end;


{ Update Temp6. }
function GetFaxPrintPage: string;
var
  Temp5: TByteArray1;  { temp5 }
  Temp6: TStr100;  { temp6 }

begin
  with PView13(FaxPArea13)^ do begin
    Temp6 := 'Filename: '+UpdateApmiApmo4(ApmiApmoGetApmiApmo6(FieldText2))+' Printed: '+GetApFax4+'  '+GetApFax3+
    '                     Page '+FaxPrintFormatNumber(FieldWord8);
  end;
  GetFaxPrintPage := #13#10+Temp6;
end;


{ Update Arg3, Temp5 and call RunFaxPrint10. }
procedure SetFaxPrint6(var Arg5; Arg3: word; Arg2: char);
var
  Temp5: char;  { argument to RunFaxPrint10 }
  Num: char;

begin
  if Arg3>1920 then begin
    Arg3 := 1920;
  end;
  Arg3 := RunFaxPrint3(byte(Arg5), Arg3);
  if Arg3>0 then begin
    Temp5 := char(Arg3 and 255);
    Num := char(Arg3 shr 8);
    RunFaxPrint10(#27'Z'+Temp5+Num);
    PollFaxPrint(byte(Arg5), Arg3);
    RunFaxPrint(byte(Arg5), 1920);
  end;
  RunFaxPrint10(#27'J'+Arg2+#13);
end;


{ Update FieldValue5, FieldValue6, FieldWord10 and call SetFaxPrint6. }
procedure FaxPrintClearBuffer;

begin
  with PView14(FaxPArea13)^ do begin
    if FieldValue5<7 then begin
      SetFaxPrint6(PByte(FieldPtr11)^, 1920, char(24));
    end;
    RunFaxPrint10(EpsonReset);
    inc(FieldWord9);
    if GetFaxPrint(FaxPArea13, 2) then begin
      RunFaxPrint10(GetFaxPrintPage);
      RunFaxPrint10(#13#10);
      fillchar(PByte(FieldPtr11)^, 1920, 128);                        { Initialise the work area. }
      SetFaxPrint6(PByte(FieldPtr11)^, 1920, char(8));
    end;
    FieldValue5 := 7;
    FieldValue6 := 0;
    FieldWord10 := 0;
  end;
end;


{ Call FaxPrintAssignFile and FaxPrintClearBuffer. }
procedure FaxPrintUpdateFaxPrint34;

begin
  FaxPrintAssignFile;
  FaxPrintClearBuffer;
end;


{ Call SetFaxPrint6 and RunFaxPrint10. }
procedure RunFaxPrint12;

begin
  with PView15(FaxPArea13)^ do begin
    if FieldValue7<7 then begin
      SetFaxPrint6(PByte(FieldPtr12)^, 1920, char(24));
    end;
  end;
  RunFaxPrint10(FormFeed);
  FaxPrintCloseFile;
end;


{ Update Arg5, FieldValue8, FieldValue9 and call ApMiscUpdateApMisc. }
function FaxPrintSetStatus5(Arg8: word; Arg7: word; Arg6: longint; Arg5: word; Arg2: TByteArray16): byte;
var
  Flag: boolean;  { GetFaxPrint result }
  ArgView: TFields7 absolute Arg2;

begin
  ApMiscUpdateApMisc(0);
  if Arg5=0 then begin
    FaxPrintSetStatus5 := 0;
  end else begin
    if Arg5>240 then begin
      Arg5 := 240;
    end;
    asm
      push ds
      les di,dword ptr FaxPArea13
      mov ch,byte ptr es:[di+$14A]
      les di,dword ptr es:[di+$130]
      lds si,dword ptr Arg6
      mov dx,si
      add dx,word ptr Arg5
      jmp @Branch7
    @Branch8:
      mov ah,byte ptr [si]
    @Branch9:
      mov al,ah
      shr al,cl
      and al,1
      xchg ch,cl
      shl al,cl
      xchg ch,cl
      or byte ptr es:[di],al
      inc di
      or cl,cl
      je @Branch10
      dec cl
      jmp @Branch9
    @Branch10:
      inc si
    @Branch7:
      mov cl,7
      cmp si,dx
      jb @Branch8
      pop ds
    end;
    with PView16(FaxPArea13)^ do begin
      Flag := GetFaxPrint(FaxPArea13, 1);
      if FaxModeBitsView[shortint(ArgView.f and 1<>0)][shortint(Flag)]<=FieldValue8 then begin
        FieldValue8 := 0;
        if FieldValue9=0 then begin
          FieldValue9 := 7;
          SetFaxPrint6(PByte(FieldPtr13)^, 1920, char(24));
          if PortStatus<>0 then begin
            FaxPrintSetStatus5 := 1;
            exit;
          end;
        end else begin
          dec(FieldValue9);
        end;
      end else begin
        inc(FieldValue8);
      end;
      inc(FieldWord11);
      if FaxPrintSetStatus3(FieldWord11, Arg5)<>0 then begin
        FaxPrintSetStatus5 := 1;
      end else begin
        FaxPrintSetStatus5 := 0;
      end;
    end;
  end;
end;


{ Update Arg3, Temp5 and call RunFaxPrint10. }
procedure SetFaxPrint7(var Arg5; Arg3: word; Arg2: char);
var
  Temp5: char;  { argument to RunFaxPrint10 }
  Num: char;
  Num2: word;

begin
  Arg3 := RunFaxPrint3(byte(Arg5), Arg3);
  Num2 := Arg3 mod 3;
  if Num2<>0 then begin
    inc(Arg3, 3-Num2);
  end;
  if Arg3>0 then begin
    Num2 := Arg3 div 3;
    Temp5 := char(Num2 and 255);
    Num := char(Num2 shr 8);
    RunFaxPrint10(#27'*('+Temp5+Num);
    PollFaxPrint(byte(Arg5), Arg3);
    RunFaxPrint(byte(Arg5), 9216);
  end;
  RunFaxPrint10(#27'J'+Arg2+#13);
end;


{ Update FieldValue10, FieldWord13, FieldWord14 and call SetFaxPrint7. }
procedure ProcessFaxPrint;
var
  Num: word;

begin
  with PView17(FaxPArea13)^ do begin
    if FieldValue10<23 then begin
      SetFaxPrint7(PByte(FieldPtr14)^, 9216, char(24));
    end;
    RunFaxPrint10(EpsonReset);
    inc(FieldWord12);
    if GetFaxPrint(FaxPArea13, 2) then begin
      RunFaxPrint10(GetFaxPrintPage);
      RunFaxPrint10(#13#10);
      RunFaxPrint(PByte(FieldPtr14)^, 9216);
      for Num := 0 to 3071 do begin
        PItems(FieldPtr14)^[Num].a := 128;
      end;
      SetFaxPrint7(PByte(FieldPtr14)^, 9216, char(8));
    end;
    FieldValue10 := 23;
    FieldWord13 := 0;
    FieldWord14 := 0;
  end;
end;


{ Call FaxPrintAssignFile and ProcessFaxPrint. }
procedure FaxPrintUpdateFaxPrint35;

begin
  FaxPrintAssignFile;
  ProcessFaxPrint;
end;


{ Call SetFaxPrint7 and RunFaxPrint10. }
procedure RunFaxPrint14;

begin
  with PView18(FaxPArea13)^ do begin
    if FieldValue11<23 then begin
      SetFaxPrint7(PByte(FieldPtr15)^, 9216, char(24));
    end;
  end;
  RunFaxPrint10(FormFeed);
  FaxPrintCloseFile;
end;


{ Call ApMiscUpdateApMisc and RunFaxPrint5 and compute the return value. }
function FaxPrintSetStatus6(Arg8: word; Arg7: word; Arg6: pointer; Arg5: word; Arg2: TByteArray16): byte;
var
  Num3: word;
  Num4: word;
  Num5: word;
  Flag2: boolean;  { GetFaxPrint result }
  Num6: boolean;
  ArgView: TFields7 absolute Arg2;

begin
  ApMiscUpdateApMisc(0);
  if Arg5=0 then begin
    FaxPrintSetStatus6 := 0;
  end else begin
    Flag2 := GetFaxPrint(FaxPArea13, 1);
    Num6 := ArgView.f and 1<>0;
    inc(PFields9(FaxPArea13)^.f);
    if Flag2 and (Arg5>=3) then begin
      RunFaxPrint5(PByte(Arg6)^, Arg5, PByte(PFields10(FaxPArea13)^.f)^, Num3);
    end else begin
      RunFaxPrint2(PByte(Arg6)^, PByte(PFields10(FaxPArea13)^.f)^, Arg5);
      Num3 := Arg5;
    end;
    if Flag2 and (not Num6 and odd(PFields11(FaxPArea13)^.f)) then begin
      Num4 := 2;
    end else begin
      Num4 := 1;
    end;
    if Num3>384 then begin
      Num3 := 384;
    end;
    for Num5 := 1 to Num4 do begin
      asm
        push ds
        les di,dword ptr FaxPArea13
        mov ch,byte ptr es:[di+$14A]
        lds si,dword ptr es:[di+$144]
        les di,dword ptr es:[di+$130]
        mov al,ch
        and ch,7
        neg al
        add al,$17
        xor ah,ah
        shr ax,1
        shr ax,1
        shr ax,1
        add di,ax
        mov dx,si
        add dx,word ptr Num3
        jmp @Branch11
      @Branch12:
        mov ah,byte ptr [si]
      @Branch13:
        mov al,ah
        shr al,cl
        and al,1
        xchg ch,cl
        shl al,cl
        xchg ch,cl
        or byte ptr es:[di],al
        add di,3
        or cl,cl
        je @Branch14
        dec cl
        jmp @Branch13
      @Branch14:
        inc si
      @Branch11:
        mov cl,7
        cmp si,dx
        jb @Branch12
        pop ds
      end;
      with PView19(FaxPArea13)^ do begin
        if Num6 and (FieldWord15 and 3=0) then begin
          continue;
        end;
        if FieldValue12=0 then begin
          FieldValue12 := 23;
          SetFaxPrint7(PByte(FieldPtr16)^, 9216, char(24));
          if PortStatus<>0 then begin
            FaxPrintSetStatus6 := 1;
            exit;
          end;
        end else begin
          dec(FieldValue12);
        end;
      end;
    end;
    with PView20(FaxPArea13)^ do begin
      inc(FieldWord16);
      if FaxPrintSetStatus3(FieldWord16, Arg5)<>0 then begin
        FaxPrintSetStatus6 := 1;
      end else begin
        FaxPrintSetStatus6 := 0;
      end;
    end;
  end;
end;


{ Fill the destination with bytes from AL. }
procedure RunFaxPrint15(var Arg7; Arg4: word; var Arg5; var Arg2); assembler;

  asm
    push ds
    mov ax,word ptr Arg4
    or ax,ax
    jne @Branch15
    xor di,di
    jmp @Branch16
  @Branch15:
    les di,dword ptr Arg5
    mov dx,di
    mov bx,di
    mov byte ptr es:[bx],0
    lds si,dword ptr Arg7
    cmp ax,1
    ja @Branch17
    mov al,byte ptr [si]
    mov byte ptr es:[bx+1],al
    mov di,2
    jmp @Branch16
  @Branch17:
    cld
    mov cx,si
    add cx,ax
    mov ax,word ptr [si]
    cmp ah,al
    je @Branch18
    inc di
    mov byte ptr es:[di],al
    inc di
    inc si
  @Branch18:
    dec si
  @Branch19:
    inc si
    cmp si,cx
    jae @Branch20
    mov ax,word ptr [si]
    cmp ah,al
    jne @Branch21
    mov bx,di
    mov byte ptr es:[bx],0
    mov byte ptr es:[bx+1],al
  @Branch22:
    inc si
    cmp si,cx
    jae @Branch23
    cmp byte ptr [si],al
    jne @Branch23
    cmp byte ptr es:[bx],$81
    je @Branch23
    dec byte ptr es:[bx]
    jmp @Branch22
  @Branch23:
    dec si
    inc di
    inc di
    jmp @Branch19
  @Branch21:
    cmp byte ptr es:[bx],$7F
    jb @Branch24
    mov bx,di
    mov byte ptr es:[bx],0
    inc di
    jmp @Branch25
  @Branch24:
    inc byte ptr es:[bx]
  @Branch25:
    stosb
    jmp @Branch19
  @Branch20:
    pop ds
    sub di,dx
  @Branch16:
    les si,dword ptr Arg2
    mov word ptr es:[si],di
  end;


{ Run the assembly loop with CX as the counter. }
procedure RunFaxPrint16(var Arg7; Arg4: word; var Arg5; var Arg2); assembler;

  asm
    push ds
    lds si,dword ptr Arg7
    les di,dword ptr Arg5
    mov cx,word ptr Arg4
    shr cx,1
    cmp cx,$800
    jbe @Branch26
    mov cx,$800
  @Branch26:
    push cx
    cld
  @Branch27:
    lodsw
    xchg al,ah
    shr ax,1
    rcr bx,1
    shr ax,1
    rcr dx,1
    shr ax,1
    rcr bx,1
    shr ax,1
    rcr dx,1
    shr ax,1
    rcr bx,1
    shr ax,1
    rcr dx,1
    shr ax,1
    rcr bx,1
    shr ax,1
    rcr dx,1
    shr ax,1
    rcr bx,1
    shr ax,1
    rcr dx,1
    shr ax,1
    rcr bx,1
    shr ax,1
    rcr dx,1
    shr ax,1
    rcr bx,1
    shr ax,1
    rcr dx,1
    shr ax,1
    rcr bx,1
    shr ax,1
    rcr dx,1
    or bx,dx
    mov byte ptr es:[di],bh
    inc di
    loop @Branch27
    pop cx
    les di,dword ptr Arg2
    mov word ptr es:[di],cx
    pop ds
  end;


{ Fill the destination with words from AX. }
procedure RunFaxPrint17(var Arg7; Arg4: word; var Arg5; var Arg2); assembler;

  asm
    push ds
    lds si,dword ptr Arg7
    les di,dword ptr Arg5
    push di
    cld
    mov ax,word ptr Arg4
    xor dx,dx
    mov cx,3
    div cx
    mov cx,ax
    cmp cx,$400
    jbe @Branch28
    mov cx,$400
  @Branch28:
    or cx,cx
    jne @Branch29
    jmp @Branch30
  @Branch29:
    lodsb
    shl al,1
    rcl bx,1
    shl al,1
    rcl dl,1
    shl al,1
    rcl dh,1
    or dl,dh
    shr dl,1
    rcl bx,1
    shl al,1
    rcl bx,1
    shl al,1
    rcl dl,1
    shl al,1
    rcl dh,1
    or dl,dh
    shr dl,1
    rcl bx,1
    shl al,1
    rcl bx,1
    shl al,1
    rcl dl,1
    lodsb
    shl al,1
    rcl dh,1
    or dl,dh
    shr dl,1
    rcl bx,1
    shl al,1
    rcl bx,1
    shl al,1
    rcl dl,1
    shl al,1
    rcl dh,1
    or dl,dh
    shr dl,1
    rcl bx,1
    shl al,1
    rcl bx,1
    shl al,1
    rcl dl,1
    shl al,1
    rcl dh,1
    or dl,dh
    shr dl,1
    rcl bx,1
    shl al,1
    rcl bx,1
    lodsb
    shl al,1
    rcl dl,1
    shl al,1
    rcl dh,1
    or dl,dh
    shr dl,1
    rcl bx,1
    shl al,1
    rcl bx,1
    shl al,1
    rcl dl,1
    shl al,1
    rcl dh,1
    or dl,dh
    shr dl,1
    rcl bx,1
    shl al,1
    rcl bx,1
    shl al,1
    rcl dl,1
    shl al,1
    rcl dh,1
    or dl,dh
    shr dl,1
    rcl bx,1
    mov ax,bx
    xchg ah,al
    stosw
    dec cx
    jcxz @Branch30
    jmp @Branch29
  @Branch30:
    pop bx
    sub di,bx
    les si,dword ptr Arg2
    mov word ptr es:[si],di
    pop ds
  end;


{ Call PollFaxPrint. }
procedure ProcessFaxPrint2(var Arg3; Arg2: word);
var
  Num4: TStr21;
  Num5: integer;
  Temp20: TFields6 absolute Num4;
  Value: byte absolute Num4;

begin
  with PView21(FaxPArea13)^ do begin
    if FieldWord17>0 then begin
      if GetFaxPrint(FaxPArea13, 8) and (FieldWord17>FieldWord18) then begin
        dec(FieldWord19, FieldWord17-FieldWord18);
        FieldWord17 := FieldWord18;
      end;
      if GetFaxPrint(FaxPArea13, 4) then begin
        Num4 := PclMove+FaxPrintFormatNumber(FieldWord17)+PclRows;
        PollFaxPrint(Temp20.f, Value);
      end else begin
        Num4 := PclData+'0'+PclWidth;
        for Num5 := 1 to FieldWord17 do begin
          PollFaxPrint(Temp20.f, Value);
        end;
      end;
      FieldWord17 := 0;
    end;
  end;
  PollFaxPrint(byte(Arg3), Arg2);
end;


{ Call ProcessFaxPrint2. }
procedure RunFaxPrint18(Arg2: string);
var
  ArgView: TFields6 absolute Arg2;
  ArgView2: byte absolute Arg2;

begin
  ProcessFaxPrint2(ArgView.f, ArgView2);
end;


{ Update Temp6. }
function GetFaxPrintPage2: string;
var
  Temp5: TByteArray1;  { temp5 }
  Temp6: TStr100;  { temp6 }

begin
  with PView22(FaxPArea13)^ do begin
    Temp6 := 'Filename: '+UpdateApmiApmo4(ApmiApmoGetApmiApmo6(FieldText3))+' Printed: '+GetApFax4+'  '+GetApFax3+
    '                     Page '+FaxPrintFormatNumber(FieldWord20);
  end;
  if not GetFaxPrint(FaxPArea13, 4) then begin
    Temp6 := #13#10+Temp6;
  end;
  GetFaxPrintPage2 := Temp6;
end;


{ Update FieldWord21, FieldWord23, FieldWord24 and call RunFaxPrint18. }
procedure FaxPrintClearBuffer2;

begin
  with PView23(FaxPArea13)^ do begin
    FieldWord21 := 0;
    RunFaxPrint18(PclReset);
    RunFaxPrint18(PclMargin+PclLowRes);
    inc(FieldWord22);
    if GetFaxPrint(FaxPArea13, 2) then begin
      RunFaxPrint18(GetFaxPrintPage2);
      RunFaxPrint18(PclRasterOn);
      inc(FieldWord21, 7);
    end else begin
      RunFaxPrint18(PclRasterOn);
    end;
    if GetFaxPrint(FaxPArea13, 4) then begin
      RunFaxPrint18(PclRunLength);
      if GetFaxPrint(FaxPArea13, 2) then begin
        RunFaxPrint18(PclShortLine);
      end;
    end else if GetFaxPrint(FaxPArea13, 2) then begin
      fillchar(PByte(FieldPtr17)^, 150, 255);                         { Initialise the work area. }
      RunFaxPrint18(#27'*b150W');
      ProcessFaxPrint2(PByte(FieldPtr17)^, 150);
    end;
    FieldWord23 := 0;
    FieldWord24 := 0;
  end;
end;


{ Call FaxPrintAssignFile and FaxPrintClearBuffer2. }
procedure FaxPrintUpdateFaxPrint36;

begin
  FaxPrintAssignFile;
  FaxPrintClearBuffer2;
end;


{ Call RunFaxPrint18 and FaxPrintCloseFile. }
procedure RunFaxPrint20;

begin
  RunFaxPrint18(PclRasterOff+PclReset);
  FaxPrintCloseFile;
end;


{ Update Total, Temp21 and call ApMiscUpdateApMisc. }
function FaxPrintSetStatus7(Arg8: word; Arg7: word; Arg6: pointer; Arg5: word; Arg2: TByteArray16): byte;
var
  Num3: word;
  Num4: word;
  Num5: word;
  Temp21: TStr25;  { FaxPrintFormatNumber result }
  Total: longint;  { total }
  ArgView: TFields7 absolute Arg2;

begin
  ApMiscUpdateApMisc(0);
  FaxPrintSetStatus7 := 0;
  while Arg5<3 do begin
    PByteArray2(Arg6)^[Arg5] := 0;
    inc(Arg5);
  end;
  with PView24(FaxPArea13)^ do begin
    if FieldWord25-30<=FieldWord26 then begin
      Total := longint(FieldWord26)-FieldWord27;
      if (FieldWord25<=Total) and (RunFaxPrint3(PByte(Arg6)^, Arg5)>0) then begin
        FaxPrintClearBuffer2;
        if FaxPrintSetStatus4(FieldWord28, FieldWord29)<>0 then begin
          FaxPrintSetStatus7 := 1;
          exit;
        end;
      end;
    end;
    Num4 := 0;
    inc(FieldWord30);
    if ArgView.f and 1<>0 then begin
      if FieldWord30 and 3=0 then begin
        exit;
      end;
    end else if odd(FieldValue13) then begin
      inc(Num4);
    end;
    if RunFaxPrint3(PByte(Arg6)^, Arg5)=0 then begin
      inc(FieldWord27, Num4+1);
      inc(FieldWord26, Num4+1);
    end else begin
      if GetFaxPrint(FaxPArea13, 1) then begin
        RunFaxPrint17(PByte(Arg6)^, Arg5, PByte(FieldPtr18)^, Num3);
      end else begin
        RunFaxPrint16(PByte(Arg6)^, Arg5, PByte(FieldPtr18)^, Num3);
      end;
      if GetFaxPrint(FaxPArea13, 4) then begin
        RunFaxPrint15(PByte(FieldPtr18)^, Num3, PByte(FieldPtr19)^, Num5);
      end else begin
        RunFaxPrint2(PByte(FieldPtr18)^, PByte(FieldPtr19)^, Num3);
        Num5 := Num3;
      end;
      RunFaxPrint18(PclData);
      Temp21 := FaxPrintFormatNumber(Num5)+PclWidth;
      RunFaxPrint18(Temp21);
      ProcessFaxPrint2(PByte(FieldPtr19)^, Num5);
      inc(FieldWord26);
      if Num4>0 then begin
        if GetFaxPrint(FaxPArea13, 4) then begin
          RunFaxPrint18(PclDelta);
          RunFaxPrint18(PclSkip);
        end else begin
          RunFaxPrint18(PclData);
          RunFaxPrint18(Temp21);
          ProcessFaxPrint2(PByte(FieldPtr19)^, Num5);
        end;
        inc(FieldWord26);
        if GetFaxPrint(FaxPArea13, 4) then begin
          RunFaxPrint18(PclRunLength);
        end;
      end;
      if PortStatus<>0 then begin
        FaxPrintSetStatus7 := 1;
      end;
      if FaxPrintSetStatus3(FieldWord26, Arg5)<>0 then begin
        FaxPrintSetStatus7 := 1;
      end;
    end;
  end;
end;


{ Update FieldWord31, FieldWord33, FieldWord34 and call RunFaxPrint18. }
procedure FaxPrintClearBuffer3;

begin
  with PView25(FaxPArea13)^ do begin
    FieldWord31 := 0;
    RunFaxPrint18(PclReset);
    RunFaxPrint18(PclMargin+PclHighRes);
    inc(FieldWord32);
    if GetFaxPrint(FaxPArea13, 2) then begin
      RunFaxPrint18(GetFaxPrintPage2);
      RunFaxPrint18(PclRasterOn);
      inc(FieldWord31, 14);
    end else begin
      RunFaxPrint18(PclRasterOn);
    end;
    if GetFaxPrint(FaxPArea13, 4) then begin
      RunFaxPrint18(PclRunLength);
      if GetFaxPrint(FaxPArea13, 2) then begin
        RunFaxPrint18(PclWideLine);
      end;
    end else if GetFaxPrint(FaxPArea13, 2) then begin
      fillchar(PByte(FieldPtr20)^, 300, 255);                         { Initialise the work area. }
      RunFaxPrint18(#27'*b300W');
      ProcessFaxPrint2(PByte(FieldPtr20)^, 300);
    end;
    FieldWord33 := 0;
    FieldWord34 := 0;
    FieldWord31 := 0;
  end;
end;


{ Call FaxPrintAssignFile and FaxPrintClearBuffer3. }
procedure FaxPrintUpdateFaxPrint37;

begin
  FaxPrintAssignFile;
  FaxPrintClearBuffer3;
end;


{ Call RunFaxPrint20. }
procedure FaxPrintUpdateFaxPrint38;

begin
  RunFaxPrint20;
end;


{ Update Total2, Temp22 and call ApMiscUpdateApMisc. }
function FaxPrintSetStatus8(Arg8: word; Arg7: word; Arg6: pointer; Arg5: word; Arg2: TByteArray16): byte;
var
  Num3: word;
  Num4: word;
  Num5: word;
  Num6: word;
  Temp22: TStr25;  { FaxPrintFormatNumber result }
  Total2: longint;  { total2 }
  ArgView: TFields7 absolute Arg2;

begin
  ApMiscUpdateApMisc(0);
  FaxPrintSetStatus8 := 0;
  while Arg5<3 do begin
    PByteArray2(Arg6)^[Arg5] := 0;
    inc(Arg5);
  end;
  with PView26(FaxPArea13)^ do begin
    if FieldWord35-60<=FieldWord36 then begin
      Total2 := longint(FieldWord36)-FieldWord37;
      if (FieldWord35<=Total2) and (RunFaxPrint3(PByte(Arg6)^, Arg5)>0) then begin
        FaxPrintClearBuffer3;
        if FaxPrintSetStatus4(FieldWord38, FieldWord39)<>0 then begin
          FaxPrintSetStatus8 := 1;
          exit;
        end;
      end;
    end;
    inc(FieldWord40);
    if ArgView.f and 1<>0 then begin
      if odd(FieldValue14) then begin
        Num5 := 0;
      end else begin
        Num5 := 1;
      end;
    end else begin
      Num5 := 2;
    end;
    if RunFaxPrint3(PByte(Arg6)^, Arg5)=0 then begin
      inc(FieldWord37, Num5+1);
      inc(FieldWord36, Num5+1);
    end else begin
      if GetFaxPrint(FaxPArea13, 1) then begin
        RunFaxPrint5(PByte(Arg6)^, Arg5, PByte(FieldPtr21)^, Num3);
      end else begin
        RunFaxPrint2(PByte(Arg6)^, PByte(FieldPtr21)^, Arg5);
        Num3 := Arg5;
      end;
      if GetFaxPrint(FaxPArea13, 4) then begin
        RunFaxPrint15(PByte(FieldPtr21)^, Num3, PByte(FieldPtr22)^, Num6);
      end else begin
        RunFaxPrint2(PByte(FieldPtr21)^, PByte(FieldPtr22)^, Num3);
        Num6 := Num3;
      end;
      RunFaxPrint18(PclData);
      Temp22 := FaxPrintFormatNumber(Num6)+PclWidth;
      RunFaxPrint18(Temp22);
      ProcessFaxPrint2(PByte(FieldPtr22)^, Num6);
      inc(FieldWord36);
      if Num5>0 then begin
        if GetFaxPrint(FaxPArea13, 4) then begin
          RunFaxPrint18(PclDelta);
          for Num4 := 1 to Num5 do begin
            RunFaxPrint18(PclSkip);
            inc(FieldWord36);
          end;
        end else begin
          for Num4 := 1 to Num5 do begin
            RunFaxPrint18(PclData);
            RunFaxPrint18(Temp22);
            ProcessFaxPrint2(PByte(FieldPtr22)^, Num6);
            inc(FieldWord36);
          end;
        end;
        if GetFaxPrint(FaxPArea13, 4) then begin
          RunFaxPrint18(PclRunLength);
        end;
      end;
      if PortStatus<>0 then begin
        FaxPrintSetStatus8 := 1;
      end;
      if FaxPrintSetStatus3(FieldWord36, Arg5)<>0 then begin
        FaxPrintSetStatus8 := 1;
      end;
    end;
  end;
end;


{ Dispatch on FaxPArea15 and call ApFaxSetStatus12, ApFaxReadBlock13. }
procedure FaxPrintSetStatus9(Arg7: pointer; Arg4: byte; Arg5: TStr79; Arg2: TStr79);
var
  Num7: word;
  Temp23: TByteArray30;  { temp23 }
  Num8: word;
  Temp24: TByteArray32;  { temp24 }

begin
  FaxPArea13 := Arg7;
  ApFaxSetStatus12(FaxPArea14);
  if PortStatus=0 then begin
    FaxPArea15 := Arg4;
    with PView27(FaxPArea13)^ do begin
      FieldData8 := Arg5;
      FieldData9 := Arg2;
      FieldWord41 := 0;
      case FaxPArea15 of
        0, 1: begin
          FieldWord42 := 65535;
        end;
        2: begin
          FieldWord42 := 1567;
          if not GetFaxPrint(FaxPArea13, 4) then begin
            dec(FieldWord42, 50);
          end;
          FieldWord43 := FaxPArea2 shr 1;
        end;
        3: begin
          FieldWord42 := 3135;
          if not GetFaxPrint(FaxPArea13, 4) then begin
            dec(FieldWord42, 100);
          end;
          FieldWord43 := FaxPArea2;
        end;
      end;
    end;
    ApFaxReadBlock13(pointer(FaxPArea14), Arg2, Temp24);
    if PortStatus=0 then begin
      case FaxPArea15 of
        0: begin
          SetApFax13(pointer(FaxPArea14), @FaxPrintSetStatus5);
        end;
        1: begin
          SetApFax13(pointer(FaxPArea14), @FaxPrintSetStatus6);
        end;
        2: begin
          SetApFax13(pointer(FaxPArea14), @FaxPrintSetStatus7);
        end;
        3: begin
          SetApFax13(pointer(FaxPArea14), @FaxPrintSetStatus8);
        end;
      end;
      Num7 := 1;
      PFields12(FaxPArea13)^.f := Num8;
      repeat
        case FaxPArea15 of
          0: begin
            FaxPrintUpdateFaxPrint34;
          end;
          1: begin
            FaxPrintUpdateFaxPrint35;
          end;
          2: begin
            FaxPrintUpdateFaxPrint36;
          end;
          3: begin
            FaxPrintUpdateFaxPrint37;
          end;
        end;
        if PortStatus=0 then begin
          with PView28(FaxPArea13)^ do begin
            if FaxPrintSetStatus4(FieldWord44, FieldWord45)<>0 then begin
              ApMiscUpdateApMisc(2926);
            end;
          end;
          if PortStatus=0 then begin
            RunApFax12(pointer(FaxPArea14), Arg2, Num7);
          end;
          inc(Num7);
          case FaxPArea15 of
            0: begin
              RunFaxPrint12;
            end;
            1: begin
              RunFaxPrint14;
            end;
            2: begin
              RunFaxPrint20;
            end;
            3: begin
              FaxPrintUpdateFaxPrint38;
            end;
          end;
        end;
      until (Num7>PFields12(FaxPArea13)^.f) or (PortStatus<>0);
    end;
    FreeApFax9(FaxPArea14);
  end;
end;

end.
