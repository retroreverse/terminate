{ Fax command-line API. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FaxComm;
interface
uses Imports;
type
  TObjectView4 = object
    Fields: record case byte of  { fields }
      255: (x: array[0..1206] of byte);  { raw bytes of TObjectView4 }
      0: (DataView: TFields);  { data view }
      1: (DataView2: TFields2);  { data view2 }
      2: (DataView3: TFields3);  { data view3 }
      3: (DataView4: TFields4);  { data view4 }
      4: (DataView5: TFields5);  { data view5 }
      5: (DataView6: TFields6);  { data view6 }
      6: (DataView7: TFields7);  { data view7 }
      7: (DataView8: TFields8);  { data view8 }
      8: (DataView9: TFields9);  { data view9 }
      9: (DataView10: TFields10);  { data view10 }
      10: (DataView11: TFields12);  { data view11 }
    end;
    constructor InitFaxComm;
  end;
  TObjectView5 = object
    Fields: record case byte of  { fields }
      255: (x: array[0..1206] of byte);  { raw bytes of TObjectView5 }
      0: (DataView12: TFields14);  { data view12 }
      1: (DataView13: TFields15);  { data view13 }
      2: (DataView10: TFields10);  { data view10 }
      3: (DataView14: TFields16);  { data view14 }
      4: (DataView4: TFields4);  { data view4 }
      5: (DataView3: TFields3);  { data view3 }
      6: (DataView2: TFields2);  { data view2 }
      7: (DataView: TFields);  { data view }
    end;
    destructor UpdateFaxComm;
  end;
function ReadFaxComm(var Arg4): byte;
function FaxCommReadFaxComm(var Arg4): word;
function FaxCommReadFaxComm2(var Arg4): word;
procedure FaxCommReadFaxComm3(var Arg2; Arg5: byte; var Arg4);
procedure SeekFaxComm(Arg5: longint; var Arg4);
function GetFaxComm(var Arg4): longint;
function FaxCommGetFaxComm(Arg4: real): string;
function FaxCommGetFaxComm3(Arg5: longint; var Arg4): integer;
function FaxCommReadReset(Arg12: TStr79; Arg5: string; var Arg4): integer;
function FaxCommGetFaxComm4(Arg5: TStr79; Arg4: string): longint;
implementation

{ Initialize the TObjectView4 instance. }
constructor TObjectView4.InitFaxComm;
var
  Temp: byte;  { argument to PView }
  Value: TByteArray1;

begin
  Fields.DataView.f := new(PObjectView, InitScriStac);
  Fields.DataView2.f := new(PObjectView, InitScriStac);
  Fields.DataView3.f := new(PObjectView2, InitScriQueu);
  Fields.DataView4.f := new(PObjectView, InitScriStac);
  getmem(Fields.DataView5.f, 2048);                                   { Allocate the work area. }
  Fields.DataView6.f := 484;
  Fields.DataView7.f := 0;
  Fields.DataView8.f := 0;
  Fields.DataView9.f := 0;
  Fields.DataView10.f := 0;
  FaxCArea13 := 0;
  for Temp := 1 to 32 do begin
    with PView(@Fields.DataView11.f[Temp].a)^ do begin
      FieldCount := 0;
      FieldWord := 0;
      FieldWord2 := 0;
    end;
  end;
end;


{ Run cleanup for the TObjectView5 instance. }
destructor TObjectView5.UpdateFaxComm;
var
  Temp: byte;  { argument to PView2 }
  Value: TByteArray1;

begin
  for Temp := 1 to 32 do begin
    with PView2(@Fields.DataView12.f[Temp].a)^ do begin
      if FieldPtr<>nil then begin
        UpdateSmalHel3(FieldPtr, (FieldWord3+1)*FieldWord4);
      end;
    end;
  end;
  if Fields.DataView13.f<>nil then begin
    freemem(Fields.DataView13.f, Fields.DataView10.f);                { Return the work area to the heap. }
  end;
  freemem(pointer(Fields.DataView14.f), 2048);
  UpdateScriStac2(1, PByte(Fields.DataView4.f)^);
  UpdateScriQueu2(1, PByte(Fields.DataView3.f)^);
  UpdateScriStac2(1, PByte(Fields.DataView2.f)^);
  UpdateScriStac2(1, PByte(Fields.DataView.f)^);
end;


{ Call blockread and compute the return value. }
function ReadFaxComm(var Arg4): byte;
var
  Value: byte;

begin
  if TFields8(Arg4).f<>0 then begin
    ReadFaxComm := PItems3(TFields15(Arg4).f)^[TFields17(Arg4).f];
    inc(TFields17(Arg4).f);
  end else begin
    blockread(TFields18(Arg4), Value, 1);                             { Read the next block. }
    if ioresult=0 then begin
    end;
    ReadFaxComm := Value;
  end;
end;


{ Call move and blockread and compute the return value. }
function FaxCommReadFaxComm(var Arg4): word;
var
  Num: word;

begin
  if TFields8(Arg4).f<>0 then begin
    move(PItems3(TFields9(Arg4).f)^[TFields17(Arg4).f], Num, 2);      { Copy the data to the destination. }
    FaxCommReadFaxComm := Num;
    inc(TFields17(Arg4).f, 2);
  end else begin
    blockread(TFields18(Arg4), Num, 2);
    if ioresult=0 then begin
    end;
    FaxCommReadFaxComm := Num;
  end;
end;


{ Call move and blockread and compute the return value. }
function FaxCommReadFaxComm2(var Arg4): word;
var
  Num: TByteArray2;
  Num2: word;

begin
  if TFields8(Arg4).f<>0 then begin
    move(PItems3(TFields9(Arg4).f)^[TFields17(Arg4).f], Num2, 4);     { Copy the data to the destination. }
    FaxCommReadFaxComm2 := Num2;
    inc(TFields17(Arg4).f, 4);
  end else begin
    blockread(TFields18(Arg4), Num2, 4);
    if ioresult=0 then begin
    end;
    FaxCommReadFaxComm2 := Num2;
  end;
end;


{ Call move and blockread. }
procedure FaxCommReadFaxComm3(var Arg2; Arg5: byte; var Arg4);

begin
  if TFields8(Arg4).f<>0 then begin
    { Copy the data to the destination. }
    move(PItems3(TFields9(Arg4).f)^[TFields17(Arg4).f], byte(Arg2), Arg5);
    inc(TFields17(Arg4).f, Arg5);
  end else begin
    blockread(TFields18(Arg4), byte(Arg2), Arg5);
    if ioresult=0 then begin
    end;
  end;
end;


{ Call TFields17 and seek. }
procedure SeekFaxComm(Arg5: longint; var Arg4);
var
  ArgView: word absolute Arg5;

begin
  if TFields8(Arg4).f<>0 then begin
    TFields17(Arg4).f := ArgView;
  end else begin
    {$I+}seek(TFields18(Arg4), Arg5); {$I-}
  end;
end;


{ Set the result to TFields17(Arg4).f or filepos(TFields18(Arg4)). }
function GetFaxComm(var Arg4): longint;

begin
  if TFields8(Arg4).f<>0 then begin
    GetFaxComm := TFields17(Arg4).f;
  end else begin
    {$I+}GetFaxComm := filepos(TFields18(Arg4)); {$I-}                { Read the current record number. }
  end;
end;


{ Set the result to Total. }
function FaxCommGetFaxComm(Arg4: real): string;
var
  Temp: TByteArray1;  { temp }
  Total: TStr30;  { argument to str }
  Value2: byte absolute Total;
  Temp2: TByteArray31 absolute Total;

begin
  str(Arg4: 0: 20, Total);                                            { Convert the number to text. }
  while Temp2[Value2]=48 do begin
    Value2 := Value2-1;
  end;
  if Temp2[Value2]=46 then begin
    Value2 := Value2-1;
  end;
  FaxCommGetFaxComm := Total;
end;


{ Write "Invalid parameter/function at position". }
function FaxCommGetFaxComm3(Arg5: longint; var Arg4): integer;
var
  Num: word;
  Addr: pointer;  { addr }
  Idx: integer;
  Num3: word;
  Value3: byte;
  Temp3: TByteArray1;  { temp3 }
  Num4: word;
  Total2: longint;  { total2 }
  Total3: longint;  { total3 }
  Total4: longint;  { total4 }
  Total: longint;  { total }
  Total5: longint;  { total5 }
  Num5: word;
  Temp4: TByteArray2;  { temp4 }
  Temp5: string;  { temp5 }
  Temp6: string;  { temp6 }
  Temp7: string;  { temp7 }
  Letter: char;  { letter }
  Letter2: char;  { letter2 }
  Value4: byte;
  Letter3: char;  { letter3 }
  Value5: byte;
  Value6: byte;
  Letter4: char;  { letter4 }
  Temp8: TByteArray1;  { temp8 }
  Temp9: real;  { temp9 }
  Temp10: real;  { temp10 }
  Temp11: word;  { temp11 }
  Num6: word;
  Temp12: TByteArray8;  { temp12 }
  Num7: word;
  Num8: word;
  Num9: word;
  Num10: word;
  Num11: word;
  Temp13: TByteArray2;  { temp13 }
  Num12: word;
  Num13: word;
  Num14: word;
  Num15: word;
  Temp14: TByteArray128;  { temp14 }
  Num16: word;
  Num17: word;
  Value7: byte;
  Letter5: char absolute Temp5;
  Letter6: char absolute Num4;
  Temp15: TFields20 absolute Temp5;
  Temp16: TFields22 absolute Temp10;
  Num18: word absolute Temp10;
  Temp17: TFields22 absolute Temp9;
  Num19: word absolute Temp9;
  Value8: byte absolute Total5;
  Value9: byte absolute Total;
  Letter7: char absolute Temp11;
  Temp18: TFields31 absolute Num15;
  Value10: byte absolute Num15;
  Temp19: TFields31 absolute Num14;
  Value11: byte absolute Num14;
  Temp20: TFields31 absolute Num13;
  Value12: byte absolute Num13;
  Temp21: TFields31 absolute Num12;
  Value13: byte absolute Num12;
  Num20: word absolute Total;
  Temp22: TFields18 absolute Temp14;
  Temp23: TByteArray256 absolute Temp5;

  { Update Total6 and call NewTimerSecs. }
  procedure FaxCommUpdateFaxComm;
  var
    Temp24: TByteArray8;  { argument to NewTimerSecs }
    Total6: longint;  { LeadingNumber result }
    Temp25: TByteArray8 absolute Temp24;

  begin
    NewTimerSecs(Temp24, 600);
    Total6 := LeadingNumber(GetScriQueu(PByte(Addr)^))*10;
    while GetApTimer(Temp25)<Total6 do begin
      TaskEnvUpdateTaskEnv5;
    end;
  end;


  { Call OpenWindow. }
  procedure FaxCommUpdateFaxComm2(Arg13: byte; Arg14: byte; Arg15: byte; Arg16: byte; Arg17: byte; Arg18: byte; Arg19:
  byte;
    Arg20: byte; Arg21: byte; Arg22: string);

  begin
    { Save the screen for the dialogue. }
    OpenWindow(Arg13, Arg14, char(Arg15), char(Arg16), char(Arg19), char(Arg20), Arg17, Arg18, char(Arg21), Arg22);
  end;


  { Compute the result using TFields8. }
  function FaxCommGetFaxComm2: boolean;

  begin
    if TFields8(Arg4).f=0 then begin
      {$I+}FaxCommGetFaxComm2 := eof(TFields18(Arg4)); {$I-}
    end else begin
      FaxCommGetFaxComm2 := TFields17(Arg4).f>=TFields10(Arg4).f;
    end;
  end;


  { Write "Invalid parameter/function at position". }
  procedure FaxCommWriteWrite;
  var
    Temp26: TStr13;  { temp26 }
    Total7: longint;  { total7 }
    Temp27: TByteArray26;  { argument to FindFirst }
    Total8: longint;  { total8 }

  begin
    PortResult := 9917;
    Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
    Letter5 := chr(0);
    if ScriQueuGetScriQueu(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' then begin
      Temp5 := GetScriQueu(PByte(Addr)^);
    end;
    if Letter5<>#0 then begin
      XferArea2 := 1000;
      ApAbsPclSetStatus2(ExtPArea, XferArea, XferArea2);
      Letter2 := chr(1);
      Total8 := 0;
      while length(WordAt(Temp5, ord(Letter2)))<>0 do begin
        Temp6 := WordAt(Temp5, ord(Letter2));
        FindFirst(Temp6, 32, Temp27);                                 { Start the directory search. }
        while DosStatus=0 do begin
          ApAbsPclSetStatus3(ExtPArea, XferArea, ApmiApmoGetApmiApmo9(ApmiApmoGetApmiApmo8(Temp6))+Temp26);
          inc(Total8, Total7);
          FindNext(Temp27);
        end;
        inc(Letter2);
      end;
      if (XferArea<>nil) and (Total8>0) then begin
        PortResult := 0;
        if Letter<=#10 then begin
          case Letter of
            #1: begin
              Letter := chr(6);
            end;
            #2: begin
              Letter := chr(10);
              PutString(EngArea8, 'ZAP');
            end;
            #7: begin
              Letter := chr(4);
            end;
            #8: begin
              Letter := chr(5);
            end;
            #9: begin
              Letter := chr(7);
            end;
            #10: begin
              Letter := chr(9);
            end;
            #3: begin
              Letter := chr(8);
            end;
            #4: begin
              Letter := chr(0);
            end;
            #5: begin
              Letter := chr(2);
            end;
            #6: begin
              Letter := chr(3);
            end;
          end;
          ExtProtoUpdateExtProto10(longint(EngArea8), 0, ord(Letter), 0, '');
        end else if not CnstArea15View[ord(Letter)].a then begin
          PortResult := 9902;
        end else begin
          UpdateUpload(ord(Letter));
        end;
      end;
      ApAbsPclUpdateApAbsPcl18(longint(ExtPArea), XferArea, XferArea2);
    end;
  end;


begin
  Addr := new(PObjectView2, InitScriQueu);
  SeekFaxComm(Arg5, byte(Arg4));
  FaxCommGetFaxComm3 := 0;
  Idx := 0;
  while not FaxCommGetFaxComm2 and ((Idx=0) and (FaxCArea13=0)) do begin
    if sptr<2048 then begin
      Idx := 0;
      Idx := 10 div Idx;
    end;
    Num := FaxCommReadFaxComm(byte(Arg4));
    Value3 := ReadFaxComm(byte(Arg4));
    while (Value3<>0) and (Idx=0) do begin
      while (Value3<>0) and (Idx=0) do begin
        case Value3 of
          1: begin
            Num4 := FaxCommReadFaxComm(byte(Arg4));
            Letter5 := Letter6;
            FaxCommReadFaxComm3(Temp15.f, ord(Letter6), byte(Arg4));
            UpdateScriStac(Temp5, PByte(TFields(Arg4).f)^);
          end;
          2: begin
            UpdateScriStac(ScriVariGetScriVari(FaxCommReadFaxComm(byte(Arg4)), PByte(TFields21(Arg4).f)^), PByte(TFields(
  Arg4).f)^);
          end;
          4: begin
            Total2 := FaxCommReadFaxComm2(byte(Arg4));
            UpdateScriStac(LongStr(Total2), PByte(TFields(Arg4).f)^);
          end;
          5: begin
            Num5 := FaxCommReadFaxComm(byte(Arg4));
            UpdateScriStac(LongStr(Num5), PByte(TFields(Arg4).f)^);
          end;
          6: begin
            Total2 := FaxCommReadFaxComm2(byte(Arg4));
            Letter5 := chr(4);
            move(Total2, Temp15.f, 4);                                { Copy the data to the destination. }
            UpdateScriStac(Temp5, PByte(TFields4(Arg4).f)^);
          end;
          3: begin
            Num3 := FaxCommReadFaxComm(byte(Arg4));
            case Num3 of
              20002: begin
                Temp6 := GetScriStac(PByte(TFields(Arg4).f)^);
                Temp7 := GetScriStac(PByte(TFields(Arg4).f)^);
                val(Temp6, Temp9, Num16);
                val(Temp7, Temp10, Num17);                            { Read the number and return the error position. }
                if (Num16=0) and (Num17=0) then begin
                  UpdateScriStac(FaxCommGetFaxComm(Temp9+Temp10), PByte(TFields(Arg4).f)^);
                end else begin
                  UpdateScriStac(Temp7+Temp6, PByte(TFields(Arg4).f)^);
                end;
              end;
              20003: begin
                Temp6 := GetScriStac(PByte(TFields(Arg4).f)^);
                Temp7 := GetScriStac(PByte(TFields(Arg4).f)^);
                if Temp7=#0#0#0#0#0'###STACKEMPTY###' then begin
                  UpdateScriStac(FaxCommGetFaxComm(StrUtilGetStrUtil44(Temp6)*-1.0), PByte(TFields(Arg4).f)^);
                end else begin
                  UpdateScriStac(FaxCommGetFaxComm(StrUtilGetStrUtil44(Temp7)-StrUtilGetStrUtil44(Temp6)), PByte(TFields(
  Arg4).f)^);
                end;
              end;
              26004: begin
                UpdateScriStac(FaxCommGetFaxComm(StrUtilGetStrUtil44(GetScriStac(PByte(TFields(
  Arg4).f)^))*StrUtilGetStrUtil44(GetScriStac(PByte(TFields(Arg4).f)^))),
    PByte(TFields(Arg4).f)^);
              end;
              20005: begin
                UpdateScriStac(FaxCommGetFaxComm(StrUtilGetStrUtil44(GetScriStac(PByte(TFields(
  Arg4).f)^))/StrUtilGetStrUtil44(GetScriStac(PByte(TFields(Arg4).f)^))),
    PByte(TFields(Arg4).f)^);
              end;
              20006: begin
                Temp6 := GetScriStac(PByte(TFields(Arg4).f)^);
                Temp7 := GetScriStac(PByte(TFields(Arg4).f)^);
                val(Temp6, Temp9, Num16);                             { Read the number and return the error position. }
                val(Temp7, Temp10, Num17);
                if (Num16=0) and (Num17=0) then begin
                  if Temp10<Temp9 then begin
                    UpdateScriStac('1', PByte(TFields(Arg4).f)^);
                  end else begin
                    UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                  end;
                end else if Temp7<Temp6 then begin
                  UpdateScriStac('1', PByte(TFields(Arg4).f)^);
                end else begin
                  UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                end;
              end;
              20007: begin
                Temp6 := GetScriStac(PByte(TFields(Arg4).f)^);
                Temp7 := GetScriStac(PByte(TFields(Arg4).f)^);
                val(Temp6, Temp9, Num16);                             { Read the number and return the error position. }
                val(Temp7, Temp10, Num17);
                if (Num16=0) and (Num17=0) then begin
                  if Temp10>Temp9 then begin
                    UpdateScriStac('1', PByte(TFields(Arg4).f)^);
                  end else begin
                    UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                  end;
                end else if Temp7>Temp6 then begin
                  UpdateScriStac('1', PByte(TFields(Arg4).f)^);
                end else begin
                  UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                end;
              end;
              20008: begin
                Temp6 := GetScriStac(PByte(TFields(Arg4).f)^);
                Temp7 := GetScriStac(PByte(TFields(Arg4).f)^);
                if Temp6=Temp7 then begin
                  UpdateScriStac('1', PByte(TFields(Arg4).f)^);
                end else begin
                  UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                end;
              end;
              20009: begin
                Temp6 := GetScriStac(PByte(TFields(Arg4).f)^);
                Temp7 := GetScriStac(PByte(TFields(Arg4).f)^);
                if Temp6<>Temp7 then begin
                  UpdateScriStac('1', PByte(TFields(Arg4).f)^);
                end else begin
                  UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                end;
              end;
              20010: begin
                Temp6 := GetScriStac(PByte(TFields(Arg4).f)^);
                Temp7 := GetScriStac(PByte(TFields(Arg4).f)^);
                val(Temp6, Temp9, Num16);                             { Read the number and return the error position. }
                val(Temp7, Temp10, Num17);
                if (Num16=0) and (Num17=0) then begin
                  if Temp10<=Temp9 then begin
                    UpdateScriStac('1', PByte(TFields(Arg4).f)^);
                  end else begin
                    UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                  end;
                end else if Temp7<=Temp6 then begin
                  UpdateScriStac('1', PByte(TFields(Arg4).f)^);
                end else begin
                  UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                end;
              end;
              20011: begin
                Temp6 := GetScriStac(PByte(TFields(Arg4).f)^);
                Temp7 := GetScriStac(PByte(TFields(Arg4).f)^);
                val(Temp6, Temp9, Num16);                             { Read the number and return the error position. }
                val(Temp7, Temp10, Num17);
                if (Num16=0) and (Num17=0) then begin
                  if Temp10>=Temp9 then begin
                    UpdateScriStac('1', PByte(TFields(Arg4).f)^);
                  end else begin
                    UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                  end;
                end else if Temp7>=Temp6 then begin
                  UpdateScriStac('1', PByte(TFields(Arg4).f)^);
                end else begin
                  UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                end;
              end;
              20012: begin
                UpdateScriStac(FaxCommGetFaxComm(StrUtilGetStrUtil56(StrUtilGetStrUtil44(GetScriStac(PByte(TFields(
  Arg4).f)^)), StrUtilGetStrUtil44(GetScriStac(PByte(TFields(
    Arg4).f)^)))), PByte(TFields(Arg4).f)^);
              end;
              20013: begin
                Temp9 := StrUtilGetStrUtil44(GetScriStac(PByte(TFields(Arg4).f)^));
                Temp10 := StrUtilGetStrUtil44(GetScriStac(PByte(TFields(Arg4).f)^));
                UpdateScriStac(FaxCommGetFaxComm(StrUtilGetStrUtil55(Temp16.f, Num18, Temp17.f, Num19)), PByte(TFields(
  Arg4).f)^);
              end;
              20014: begin
                Total2 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Total3 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                UpdateScriStac(LongStr(Total2 and Total3), PByte(TFields(Arg4).f)^);
              end;
              20015: begin
                Total2 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Total3 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                UpdateScriStac(LongStr(Total2 or Total3), PByte(TFields(Arg4).f)^);
              end;
              20016: begin
                Total2 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                UpdateScriStac(LongStr(not Total2), PByte(TFields(Arg4).f)^);
              end;
              25000: begin
                Temp5 := GetScriStac(PByte(TFields4(Arg4).f)^);
                move(Temp15.f, Total2, 4);                            { Copy the data to the destination. }
                Total4 := GetFaxComm(byte(Arg4));
                Total2 := FaxCommGetFaxComm3(Total2, byte(Arg4));
                SeekFaxComm(Total4, byte(Arg4));
              end;
              20100: begin
                Total := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Total5 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                UpdateScriStac(ReadCellChar(Value8, Value9), PByte(TFields(Arg4).f)^);
              end;
              20101: begin
                Total := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Total5 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                UpdateScriStac(LongStr(word(ord(ReadCellAttr(Value8, Value9)))), PByte(TFields(Arg4).f)^);
              end;
              20200: begin
                Letter4 := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                if Letter4<>#0 then begin
                  Value7 := 1;
                  WinPArea15 := Letter4;
                end else begin
                  Value7 := 0;
                end;
                Value6 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Value5 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Letter3 := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                Value4 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Letter2 := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                { Check the keyboard input. }
                LastKey := PickItem(ord(Letter), ord(Letter2), Value4, ord(Letter3), Value5, Value6, Value7);
                if LastKey=27 then begin
                  UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                end else begin
                  UpdateScriStac(LongStr(word(Value4)), PByte(TFields(Arg4).f)^);
                end;
              end;
              20201: begin
                Temp5 := GetScriStac(PByte(TFields(Arg4).f)^);
                Value5 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Letter3 := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                Value4 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Letter2 := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                { Check the keyboard input. }
                LastKey := WinPickGetWinPick22(ord(Letter), ord(Letter2), Letter3, char(Value5), Value4, Temp5, SetuArea);
                UpdateScriStac(Temp5, PByte(TFields(Arg4).f)^);
              end;
              20300: begin
                UpdateScriStac(LongStr(word(length(GetScriStac(PByte(TFields(Arg4).f)^)))), PByte(TFields(Arg4).f)^);
              end;
              20301: begin
                Letter2 := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                Temp5 := GetScriStac(PByte(TFields(Arg4).f)^);
                UpdateScriStac(copy(Temp5, ord(Letter), ord(Letter2)), PByte(TFields(Arg4).f)^);
              end;
              20302: begin
                Temp5 := GetScriStac(PByte(TFields(Arg4).f)^);
                Temp6 := GetScriStac(PByte(TFields(Arg4).f)^);
                UpdateScriStac(LongStr(pos(Temp6, Temp5)), PByte(TFields(Arg4).f)^);
              end;
              20303: begin
                Temp5 := GetScriStac(PByte(TFields(Arg4).f)^);
                UpdateScriStac(UpdateApmiApmo4(Temp5), PByte(TFields(Arg4).f)^);
              end;
              20304: begin
                Temp5 := GetScriStac(PByte(TFields(Arg4).f)^);
                UpdateScriStac(UpdateApmiApmo3(Temp5), PByte(TFields(Arg4).f)^);
              end;
              20305: begin
                Letter2 := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                Temp5 := GetScriStac(PByte(TFields(Arg4).f)^);
                delete(Temp5, ord(Letter), ord(Letter2));             { Remove characters from the string. }
                UpdateScriStac(Temp5, PByte(TFields(Arg4).f)^);
              end;
              20306: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                Temp5 := GetScriStac(PByte(TFields(Arg4).f)^);
                if Letter5=#0 then begin
                  Temp5 := ' ';
                end;
                UpdateScriStac(RepeatChar(ord(Temp15.f), ord(Letter)), PByte(TFields(Arg4).f)^);
              end;
              20307: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                Temp5 := GetScriStac(PByte(TFields(Arg4).f)^);
                UpdateScriStac(WordAt(Temp5, ord(Letter)), PByte(TFields(Arg4).f)^);
              end;
              20308: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                UpdateScriStac(Letter, PByte(TFields(Arg4).f)^);
              end;
              20309: begin
                Temp5 := GetScriStac(PByte(TFields(Arg4).f)^);
                UpdateScriStac(LongStr(word(ord(Temp15.f))), PByte(TFields(Arg4).f)^);
              end;
              20310: begin
                Temp5 := GetScriStac(PByte(TFields(Arg4).f)^);
                UpdateScriStac(WordAt(TFields23(Arg4).f, LeadingNumber(Temp15.f)), PByte(TFields(Arg4).f)^);
              end;
              20311: begin
                Temp9 := StrUtilGetStrUtil44(GetScriStac(PByte(TFields(Arg4).f)^));
                UpdateScriStac(LongStr(round(Temp9)), PByte(TFields(Arg4).f)^);
              end;
              20312: begin
                Temp9 := StrUtilGetStrUtil44(GetScriStac(PByte(TFields(Arg4).f)^));
                UpdateScriStac(LongStr(trunc(Temp9)), PByte(TFields(Arg4).f)^);
              end;
              20313: begin
                Temp11 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                UpdateScriStac(LongStr(UpdateCrc(ord(Letter), Temp11)), PByte(TFields(Arg4).f)^);
              end;
              20314: begin
                Total2 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                UpdateScriStac(LongStr(UpdateCrc32(ord(Letter), Total2)), PByte(TFields(Arg4).f)^);
              end;
              20315: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                Temp5 := GetScriStac(PByte(TFields(Arg4).f)^);
                UpdateScriStac(PadRight(Temp5, ord(Letter)), PByte(TFields(Arg4).f)^);
              end;
              20316: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                Temp5 := GetScriStac(PByte(TFields(Arg4).f)^);
                UpdateScriStac(StrUtilCopyData(Temp5, ord(Letter)), PByte(TFields(Arg4).f)^);
              end;
              20330: begin
                DosStatus := 2;                                       { Check the DOS return code. }
                Temp11 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                if (Letter in [#1..#32]) and (TFields14(Arg4).f[ord(Letter)].a<>nil) and (Temp11>0) and (TFields25(
  Arg4).f[ord(
    Letter)].a>=Temp11) then begin
                  with PView3(@TFields14(Arg4).f[ord(Letter)].a)^ do begin
                    move(PItems5(FieldPtr2)^[(Temp11-1)*(FieldWord5+1)+1], Letter2, 1);
                    move(PItems5(FieldPtr2)^[(Temp11-1)*(FieldWord5+1)+1], Letter5, ord(Letter2)+1);
                  end;
                  UpdateScriStac(Temp5, PByte(TFields(Arg4).f)^);
                  DosStatus := 0;                                     { Check the DOS return code. }
                end;
              end;
              20500: begin
                Temp11 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                if EngArea8<>nil then begin
                  ApComStartTimer(longint(EngArea8), Temp15.f, Temp11);
                  if PortResult=0 then begin
                    UpdateScriStac(Temp15.f, PByte(TFields(Arg4).f)^);
                  end;
                end;
              end;
              20501: begin
                Temp11 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                UpdateScriStac(RunApMisc(Temp11), PByte(TFields(Arg4).f)^);
              end;
              20600: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                if (Letter>=#1) and ((Letter<=#4) and (CnstArea106View[ord(Letter)].a<>0)) then begin
                  readln(CnstArea108View[ord(Letter)].a, Temp5);      { Read through the end of the line. }
                  DosStatus := ioresult;
                  UpdateScriStac(Temp5, PByte(TFields(Arg4).f)^);
                end;
              end;
              20601: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                if (Letter>=#1) and ((Letter<=#4) and (CnstArea106View[ord(Letter)].a<>0)) then begin
                  {$I+}UpdateScriStac(LongStr(shortint(eof(CnstArea108View[ord(Letter)].a))), PByte(TFields(Arg4).f)^);
  {$I-}
                end else begin
                  UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                end;
              end;
              20602: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                if (Letter>=#1) and ((Letter<=#4) and (CnstArea106View[ord(Letter)].a<>0)) then begin
                  UpdateScriStac(LongStr(CostCompGetCostComp7(CnstArea108View2[ord(Letter)])), PByte(TFields(Arg4).f)^);
                end else begin
                  UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                end;
              end;
              20603: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                if (Letter>=#1) and ((Letter<=#4) and (CnstArea106View[ord(Letter)].a<>0)) then begin
                  UpdateScriStac(LongStr(CostCompGetCostComp6(CnstArea108View2[ord(Letter)])), PByte(TFields(Arg4).f)^);
                end else begin
                  UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                end;
              end;
              20604: begin
                Letter2 := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                if (Letter>=#1) and ((Letter<=#4) and (CnstArea107View[ord(Letter)].a<>0)) then begin
                  Letter5 := Letter2;
                  { Read the next block. }
                  blockread(CnstArea109View[ord(Letter)].a, Temp15.f, ord(Letter2), Temp11);
                  DosStatus := ioresult;
                  if ord(Letter2)<>Temp11 then begin
                    Letter5 := Letter7;
                    DosStatus := 100;
                  end;
                  UpdateScriStac(Temp5, PByte(TFields(Arg4).f)^);
                end;
              end;
              20605: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                if (Letter>=#1) and ((Letter<=#4) and (CnstArea107View[ord(Letter)].a<>0)) then begin
                  {$I+}UpdateScriStac(LongStr(shortint(eof(CnstArea109View[ord(Letter)].a))), PByte(TFields(Arg4).f)^);
  {$I-}
                end else begin
                  UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                end;
              end;
              20606: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                if (Letter>=#1) and ((Letter<=#4) and (CnstArea107View[ord(Letter)].a<>0)) then begin
                  {$I+}UpdateScriStac(LongStr(filepos(CnstArea109View[ord(Letter)].a)), PByte(TFields(Arg4).f)^); {$I-}
                end else begin
                  UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                end;
              end;
              20607: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                if (Letter>=#1) and ((Letter<=#4) and (CnstArea107View[ord(Letter)].a<>0)) then begin
                  {$I+}UpdateScriStac(LongStr(filesize(CnstArea109View[ord(Letter)].a)), PByte(TFields(Arg4).f)^); {$I-}
                end else begin
                  UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                end;
              end;
              20700: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                Temp5 := GetScriStac(PByte(TFields(Arg4).f)^);
                FindFirst(Temp5, ord(Letter), FaxCArea15);            { Start the directory search. }
                if DosStatus=0 then begin
                  UpdateScriStac(FaxCArea16, PByte(TFields(Arg4).f)^);
                end;
              end;
              20800: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                if TimerExpired(TFields30(Arg4).f[ord(Letter)]) then begin
                  UpdateScriStac('1', PByte(TFields(Arg4).f)^);
                end else begin
                  UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                end;
              end;
              20801: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                UpdateScriStac(LongStr(GetApTimer(TFields30(Arg4).f[ord(Letter)])), PByte(TFields(Arg4).f)^);
              end;
              21300: begin
                Num6 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Temp11 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                UpdateScriStac(LongStr(word(mem[Temp11: Num6])), PByte(TFields(Arg4).f)^);
              end;
              21301: begin
                fillchar(Num15, 20, 0);                               { Initialise the work area. }
                Num8 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Num9 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Num10 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Num11 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Num12 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Num13 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Num14 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Num15 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                Intr(ord(Letter), Num15);
                Temp5 := LongStr(word(Temp18.f))+' '+LongStr(word(Value10))+' '+LongStr(word(
    Temp19.f))+' '+LongStr(word(Value11))+' '+LongStr(word(Temp20.f))+' '+LongStr(word(Value12))+
    ' '+LongStr(word(Temp21.f))+' '+LongStr(word(Value13))+' '+LongStr(Num11)+' '+LongStr(Num10)+' '+
    LongStr(Num9)+' '+LongStr(Num8)+' '+LongStr(Num7);
                UpdateScriStac(Temp5, PByte(TFields(Arg4).f)^);
              end;
              21302: begin
                Temp11 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                UpdateScriStac(LongStr(word(port[Temp11])), PByte(TFields(Arg4).f)^);
              end;
              21303: begin
                Temp11 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                UpdateScriStac(LongStr(PFields32(TFields21(Arg4).f)^.f), PByte(TFields(Arg4).f)^);
              end;
              21304: begin
                Temp11 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                UpdateScriStac(LongStr(seg(PByte(PItems7(PFields33(TFields21(Arg4).f)^.f)^[Temp11])^)), PByte(TFields(
  Arg4).f)^);
              end;
              21305: begin
                Temp11 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                UpdateScriStac(LongStr(ofs(PByte(PItems7(PFields33(TFields21(Arg4).f)^.f)^[Temp11])^)), PByte(TFields(
  Arg4).f)^);
              end;
              20350: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                UpdateScriStac(VideHelpGetVideHelp3(ord(Letter)), PByte(TFields(Arg4).f)^);
              end;
              20351: begin
                Temp11 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                UpdateScriStac(VideHelpGetVideHelp2(Temp11), PByte(TFields(Arg4).f)^);
              end;
              20352: begin
                Total2 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                UpdateScriStac(VideHelpGetVideHelp(Total2), PByte(TFields(Arg4).f)^);
              end;
              20353: begin
                UpdateScriStac(LongStr(UppercaseVideHelp(GetScriStac(PByte(TFields(Arg4).f)^))), PByte(TFields(Arg4).f)^);
              end;
              20354: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                Total2 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                UpdateScriStac(VideHelpGetVideHelp4(Total2, ord(Letter)), PByte(TFields(Arg4).f)^);
              end;
              20355: begin
                UpdateScriStac(LongStr(VideHelpGetVideHelp5(GetScriStac(PByte(TFields(Arg4).f)^))), PByte(TFields(
  Arg4).f)^);
              end;
              21500: begin
                Total := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                UpdateScriStac(LongStr(random(Num20)), PByte(TFields(Arg4).f)^);
              end;
              21502: begin
                UpdateScriStac(LongStr(word(ord(TFields34(Arg4).f))), PByte(TFields(Arg4).f)^);
              end;
              21501: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                Letter5 := chr(0);
                if (Letter>=#1) and (Letter<=TFields34(Arg4).f) then begin
                  Temp5 := TFields35(Arg4).f[ord(Letter)];
                end;
                UpdateScriStac(Temp5, PByte(TFields(Arg4).f)^);
              end;
            end;
          end;
        else
          Idx := -3;
          {$I+}write(StdOutput, 'Invalid parameter/function at position '); {$I-}
          if TFields8(Arg4).f<>0 then begin
            {$I+}writeln(StdOutput, TFields17(Arg4).f); {$I-}
          end else begin
            {$I+}writeln(StdOutput, filepos(TFields18(Arg4))); {$I-}
          end;
        end;
        Value3 := ReadFaxComm(byte(Arg4));
      end;
      UpdateScriQueu(GetScriStac(PByte(TFields(Arg4).f)^), PByte(Addr)^);
      Value3 := ReadFaxComm(byte(Arg4));
    end;
    case Num of
      50..56, 20001, 20017, 20000: begin
        case Num of
          50: begin
            Temp5 := GetScriQueu(PByte(Addr)^);
            if Temp5='1' then begin
              FaxCommReadFaxComm3(Letter5, 9, byte(Arg4));
            end;
          end;
          54: begin
            SeekFaxComm(LeadingNumber(GetScriQueu(PByte(Addr)^)), byte(Arg4));
          end;
          55: begin
            Total2 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            Total4 := GetFaxComm(byte(Arg4));
            Total2 := FaxCommGetFaxComm3(Total2, byte(Arg4));
            SeekFaxComm(Total4, byte(Arg4));
          end;
          53: begin
            UpdateScriVari(LeadingNumber(GetScriQueu(PByte(Addr)^)), GetScriQueu(PByte(Addr)^), PByte(TFields21(
  Arg4).f)^);
          end;
          56: begin
            Idx := -100;
          end;
          20001: begin
            Temp5 := GetScriStac(PByte(TFields(Arg4).f)^);
            UpdateScriVari(LeadingNumber(GetScriQueu(PByte(Addr)^)), Temp5, PByte(TFields21(Arg4).f)^);
          end;
          20017: begin
            GetScriStac(PByte(TFields(Arg4).f)^);
          end;
          20000: begin
            UpdateScriStac(GetScriQueu(PByte(Addr)^), PByte(TFields(Arg4).f)^);
          end;
        end;
      end;
      100..199: begin
        case Num of
          100: begin
            UpdateOpCrt5(LeadingNumber(GetScriQueu(PByte(Addr)^)), LeadingNumber(GetScriQueu(PByte(Addr)^)));
          end;
          101: begin
            PositionWindows2;
          end;
          102: begin
            UserArea76 := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
          end;
          103: begin
            DrawWindows(LeadingNumber(GetScriQueu(PByte(Addr)^)), LeadingNumber(GetScriQueu(PByte(Addr)^)), LeadingNumber(
  GetScriQueu(PByte(
    Addr)^)), LeadingNumber(GetScriQueu(PByte(Addr)^)), char(LeadingNumber(GetScriQueu(PByte(Addr)^))), LeadingNumber(
  GetScriQueu(PByte(Addr)^)), 1);
          end;
          104: begin
            while ScriQueuGetScriQueu(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do begin
              {$I+}write(StdOutput, GetScriQueu(PByte(Addr)^)); {$I-}
            end;
          end;
          105: begin
            while ScriQueuGetScriQueu(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do begin
              {$I+}write(StdOutput, GetScriQueu(PByte(Addr)^)); {$I-}
            end;
            {$I+}writeln(StdOutput); {$I-}
          end;
          106: begin
            DispatchWindows(LeadingNumber(GetScriQueu(PByte(Addr)^)), LeadingNumber(GetScriQueu(PByte(Addr)^)),
  LeadingNumber(GetScriQueu(PByte(
    Addr)^)), LeadingNumber(GetScriQueu(PByte(Addr)^)), LeadingNumber(GetScriQueu(PByte(Addr)^)), LeadingNumber(
  GetScriQueu(PByte(Addr)^)),
    LeadingNumber(GetScriQueu(PByte(Addr)^)));
          end;
          107: begin
            ProcessWindows(LeadingNumber(GetScriQueu(PByte(Addr)^)), LeadingNumber(GetScriQueu(PByte(Addr)^)),
  LeadingNumber(GetScriQueu(PByte(
    Addr)^)), LeadingNumber(GetScriQueu(PByte(Addr)^)), StrUtilGetStrUtil43(GetScriQueu(PByte(Addr)^)));
          end;
          108: begin
            ColourRect(LeadingNumber(GetScriQueu(PByte(Addr)^)), LeadingNumber(GetScriQueu(PByte(Addr)^)), LeadingNumber(
  GetScriQueu(PByte(
    Addr)^)), LeadingNumber(GetScriQueu(PByte(Addr)^)), LeadingNumber(GetScriQueu(PByte(Addr)^)));
          end;
          109: begin
            WindowsUpdateWindows43(char(LeadingNumber(GetScriQueu(PByte(Addr)^))), char(LeadingNumber(GetScriQueu(PByte(
  Addr)^))), char(LeadingNumber(
    GetScriQueu(PByte(Addr)^))), char(LeadingNumber(GetScriQueu(PByte(Addr)^))), char(LeadingNumber(GetScriQueu(PByte(
  Addr)^))), StrUtilGetStrUtil43(
    GetScriQueu(PByte(Addr)^)));
          end;
          110: begin
            PutCellChar(LeadingNumber(GetScriQueu(PByte(Addr)^)), LeadingNumber(GetScriQueu(PByte(Addr)^)), char(
  StrUtilGetStrUtil43(GetScriQueu(PByte(
    Addr)^))));
          end;
          111: begin
            PutCellAttr(LeadingNumber(GetScriQueu(PByte(Addr)^)), LeadingNumber(GetScriQueu(PByte(Addr)^)), char(
  LeadingNumber(GetScriQueu(PByte(
    Addr)^))));
          end;
          112: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Letter2 := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Letter5 := chr(0);
            while ScriQueuGetScriQueu(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do begin
              Temp5 := Temp5+GetScriQueu(PByte(Addr)^);
            end;
            WriteAt(ord(Letter), ord(Letter2), Temp5);
          end;
          113: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Letter2 := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Value4 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            Letter5 := chr(0);
            while ScriQueuGetScriQueu(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do begin
              Temp5 := Temp5+GetScriQueu(PByte(Addr)^);
            end;
            { Display the text with its screen attribute. }
            WriteColourAt(ord(Letter), ord(Letter2), char(Value4), Temp5);
          end;
          114: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Letter2 := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Letter5 := chr(0);
            while ScriQueuGetScriQueu(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do begin
              Temp5 := Temp5+GetScriQueu(PByte(Addr)^);
            end;
            WindowsCopyText(ord(Letter), ord(Letter2), Temp5);
          end;
          115: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            case Letter of
              #0: begin
                RunWindows4;
              end;
              #1: begin
                RunWindows3;
              end;
              #2: begin
                RunWindows5;
              end;
            end;
          end;
          116: begin
            RunSoundQ3(LeadingNumber(GetScriQueu(PByte(Addr)^)));
          end;
          117: begin
            SoundQUpdateSoundQ20;
          end;
          118: begin
            FaxCommUpdateFaxComm2(LeadingNumber(GetScriQueu(PByte(Addr)^)), LeadingNumber(GetScriQueu(PByte(Addr)^)),
  LeadingNumber(GetScriQueu(PByte(
    Addr)^)), LeadingNumber(GetScriQueu(PByte(Addr)^)), LeadingNumber(GetScriQueu(PByte(Addr)^)), LeadingNumber(
  GetScriQueu(PByte(Addr)^)),
    LeadingNumber(GetScriQueu(PByte(Addr)^)), LeadingNumber(GetScriQueu(PByte(Addr)^)), LeadingNumber(GetScriQueu(PByte(
  Addr)^)), GetScriQueu(PByte(
    Addr)^));
          end;
          119: begin
            CloseWindow;
          end;
          120: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Temp5 := GetScriQueu(PByte(Addr)^);
            if (Letter>=#1) and (Letter<=#25) then begin
              CnstArea27View[ord(Letter)] := copy(Temp5, 1, 81);      { Extract the required part of the string. }
            end;
          end;
          121: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            case Letter of
              #0: begin
                MouseDrvUpdateMouseDrv17;
              end;
              #1: begin
                MouseDrvUpdateMouseDrv16;
              end;
            end;
          end;
          122: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Letter2 := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Value4 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            Letter3 := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            SetMouseWindow(ord(Letter), ord(Letter2), Value4, ord(Letter3));
          end;
          123: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Letter2 := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            UpdateMouseDrv(ord(Letter), ord(Letter2));
          end;
        end;
      end;
      200..299: begin
        case Num of
          201: begin
            LastKey := 0;                                             { Check the keyboard input. }
            while (LastKey<>13) and ((LastKey<>27) and (FaxCArea13=0)) do begin
              LastKey := ScreSaveGetScreSave;
            end;
            LastKey := 0;
          end;
        end;
      end;
      300..399: begin
        case Num of
          300: begin
            DosStatus := 2;                                           { Check the DOS return code. }
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Temp11 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            Num6 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            if (Letter in [#1..#32]) and (TFields14(Arg4).f[ord(Letter)].a=nil) and ((Num6+1)*Temp11+4096<maxavail) and (
    Num6<=255) then begin
              with PView4(@TFields14(Arg4).f[ord(Letter)].a)^ do begin
                GetSmalHel3(FieldPtr3, (Num6+1)*Temp11);
                if FieldPtr3<>nil then begin
                  fillchar(PByte(TFields14(Arg4).f[ord(Letter)].a)^, (Num6+1)*Temp11, 0);
                  FieldWord6 := Temp11;
                  FieldWord7 := Num6;
                  DosStatus := 0;                                     { Check the DOS return code. }
                end;
              end;
            end;
          end;
          301: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Temp11 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            Temp5 := GetScriQueu(PByte(Addr)^);
            if (Letter in [#1..#32]) and (TFields14(Arg4).f[ord(Letter)].a<>nil) and (Temp11>0) and (TFields25(
  Arg4).f[ord(
    Letter)].a>=Temp11) then begin
              with PView5(@TFields14(Arg4).f[ord(Letter)].a)^ do begin
                Num6 := ord(Letter5);
                if Num6>FieldWord8 then begin
                  Num6 := FieldWord8;
                  delete(Temp5, FieldWord8+1, 255);                   { Remove characters from the string. }
                end;
                move(Letter5, PItems5(FieldPtr4)^[(Temp11-1)*(FieldWord8+1)+1], Num6+1);
              end;
              DosStatus := 0;
            end else begin
              DosStatus := 2;
            end;
          end;
          302: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            if (Letter in [#1..#32]) and (TFields14(Arg4).f[ord(Letter)].a<>nil) then begin
              with PView6(@TFields14(Arg4).f[ord(Letter)].a)^ do begin
                UpdateSmalHel3(TFields14(Arg4).f[ord(Letter)].a, (FieldWord9+1)*FieldWord10);
              end;
              DosStatus := 0;                                         { Check the DOS return code. }
            end else begin
              DosStatus := 2;
            end;
          end;
          303: begin
            Temp11 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            ScriVariUpdateScriVari(Temp11, PByte(TFields21(Arg4).f)^);
          end;
        end;
      end;
      400..499: begin
        case Num of
          400: begin
            Temp5 := GetScriStac(PByte(TFields2(Arg4).f)^);
            if Temp5=#0#0#0#0#0'###STACKEMPTY###' then begin
              Letter5 := chr(0);
            end;
            UpdateScriVari(LeadingNumber(GetScriQueu(PByte(Addr)^)), Temp5, PByte(TFields21(Arg4).f)^);
          end;
          401: begin
            UpdateScriStac(GetScriQueu(PByte(Addr)^), PByte(TFields2(Arg4).f)^);
          end;
          402: begin
            Temp5 := ScriStacGetScriStac(PByte(TFields2(Arg4).f)^);
            if Temp5=#0#0#0#0#0'###STACKEMPTY###' then begin
              Letter5 := chr(0);
            end;
            UpdateScriVari(LeadingNumber(GetScriQueu(PByte(Addr)^)), Temp5, PByte(TFields21(Arg4).f)^);
          end;
          403: begin
            Temp5 := GetScriQueu(PByte(TFields3(Arg4).f)^);
            if Temp5=#0#0#0#0#0'###QUEUEEMPTY###' then begin
              Letter5 := chr(0);
            end;
            UpdateScriVari(LeadingNumber(GetScriQueu(PByte(Addr)^)), Temp5, PByte(TFields21(Arg4).f)^);
          end;
          404: begin
            UpdateScriQueu(GetScriQueu(PByte(Addr)^), PByte(TFields3(Arg4).f)^);
          end;
          405: begin
            Temp5 := ScriQueuGetScriQueu(PByte(TFields3(Arg4).f)^);
            if Temp5=#0#0#0#0#0'###QUEUEEMPTY###' then begin
              Letter5 := chr(0);
            end;
            UpdateScriVari(LeadingNumber(GetScriQueu(PByte(Addr)^)), Temp5, PByte(TFields21(Arg4).f)^);
          end;
        end;
      end;
      500..599: begin
        case Num of
          506: begin
            while ScriQueuGetScriQueu(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do begin
              TermEngWriteWrite10(GetScriQueu(PByte(Addr)^), 0);
            end;
          end;
          507: begin
            while ScriQueuGetScriQueu(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do begin
              PutString(EngArea8, GetScriQueu(PByte(Addr)^));
            end;
          end;
          508: begin
            ReportDialogsCarrier2(0);
          end;
          509: begin
            RunTermEng7;
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Letter2 := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Total2 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            ExtPArea30 := Letter;
            TermEngUpdateTermEng30(ExtPArea30);
            with PView7(@CnstArea39View[ord(ExtPArea30)].a)^ do begin
            end;
            ModeArea5 := Letter2;
            ModeArea6 := Total2;
            ReportTermEngAddress(0);
          end;
          510: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Letter2 := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Total2 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            Value4 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            Letter3 := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Temp5 := GetScriQueu(PByte(Addr)^);
            Temp11 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            Num6 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            Value5 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            RunTermEng7;
            EngArea24 := Letter;
            ModeArea5 := Letter2;
            ModeArea6 := Total2;
            DgroArea323 := 0;
            DialArea21 := ModeArea6;
            ModeArea7 := Value4;
            ModeArea9 := Temp15.f;
            ModeArea8 := Letter3;
            EngArea25 := Temp11;
            FidoArea22 := Num6;
            FaxDArea5 := 0;
            FaxDArea6 := 0;
            FaxDArea7 := 0;
            case Letter3 of
              #1: begin
                FaxDArea6 := 1;
              end;
              #2: begin
                FaxDArea5 := 1;
              end;
              #3: begin
                FaxDArea7 := 1;
              end;
            end;
            EngArea26 := FaxCArea17;
            EngArea27 := FaxCArea18;
            PortMask := FaxCArea19;
            DialArea20 := FaxCArea21;
            EngArea28 := FaxCArea20;
            ReportTermEngAddress(0);
          end;
          511: begin
            RunTermEng7;
          end;
          512: begin
            if EngArea8<>nil then begin
              FlushInBuffer(longint(EngArea8));
            end;
          end;
          513: begin
            TermEngClearBuffer;
          end;
          514: begin
            DosStatus := 0;                                           { Check the DOS return code. }
            Temp5 := TermKeysGetTermKeys33(UpdateApmiApmo4(GetScriQueu(PByte(Addr)^)));
            Total2 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            NewTimerSecs(TFields37(Arg4).f, Total2);
            while not TimerExpired(TFields38(Arg4).f) and ((pos(Temp5, UpdateApmiApmo4(HostLine))=0) and ((FaxCArea13=0)
  and ((LastKey<>301)
    and (HostArea6=0)))) do begin
              CloseDownload;
            end;
            if pos(Temp5, UpdateApmiApmo4(HostLine))=0 then begin
              DosStatus := 2;
            end;
          end;
        end;
      end;
      600..699: begin
        case Num of
          600: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Temp5 := GetScriQueu(PByte(Addr)^);
            Letter2 := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            if (Letter>=#1) and ((Letter<=#4) and (CnstArea106View[ord(Letter)].a=0)) then begin
              assign(CnstArea108View[ord(Letter)].a, Temp5);          { Associate the file with its DOS name. }
              case Letter2 of
                #0: begin
                  reset(CnstArea108View[ord(Letter)].a);
                end;
                #1: begin
                  rewrite(CnstArea108View[ord(Letter)].a);
                end;
                #2: begin
                  append(CnstArea108View[ord(Letter)].a);
                end;
              end;
              DosStatus := ioresult;                                  { Check the file operation. }
              if DosStatus=0 then begin
                CnstArea106View[ord(Letter)].a := 1;
              end;
            end;
          end;
          601: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            if (Letter>=#1) and ((Letter<=#4) and (CnstArea106View[ord(Letter)].a<>0)) then begin
              close(CnstArea108View[ord(Letter)].a);
              DosStatus := ioresult;                                  { Check the file operation. }
              if DosStatus=0 then begin
                CnstArea106View[ord(Letter)].a := 0;
              end;
            end;
          end;
          602, 603: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            if (Letter>=#1) and ((Letter<=#4) and (CnstArea106View[ord(Letter)].a<>0)) then begin
              while ScriQueuGetScriQueu(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do begin
                {$I+}write(CnstArea108View[ord(Letter)].a, GetScriQueu(PByte(Addr)^)); {$I-}
              end;
              if Num=603 then begin
                {$I+}writeln(CnstArea108View[ord(Letter)].a); {$I-}
              end;
            end;
          end;
          604: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            if (Letter>=#1) and ((Letter<=#4) and (CnstArea106View[ord(Letter)].a<>0)) then begin
              Total2 := LeadingNumber(GetScriQueu(PByte(Addr)^));
              CostCompGetCostComp5(CnstArea108View2[ord(Letter)], Total2);
              DosStatus := ioresult;                                  { Check the file operation. }
            end;
          end;
          605: begin
            Letter3 := FaxArea12;
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Temp5 := GetScriQueu(PByte(Addr)^);
            Letter2 := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Value4 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            if (Letter>=#1) and ((Letter<=#4) and (CnstArea106View[ord(Letter)].a=0)) then begin
              assign(CnstArea109View[ord(Letter)].a, Temp5);          { Associate the file with its DOS name. }
              case Letter2 of
                #0: begin
                  reset(CnstArea109View[ord(Letter)].a, 1);
                end;
                #1: begin
                  rewrite(CnstArea109View[ord(Letter)].a, 1);
                end;
                #2: begin
                  reset(CnstArea109View[ord(Letter)].a, 1);
                  { Position the file before the next transfer. }
                  seek(CnstArea109View[ord(Letter)].a, filesize(CnstArea109View[ord(Letter)].a));
                end;
              end;
              DosStatus := ioresult;
              if DosStatus=0 then begin
                CnstArea107View[ord(Letter)].a := 1;
              end;
            end;
            FaxArea12 := Letter3;
          end;
          606: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            if (Letter>=#1) and ((Letter<=#4) and (CnstArea107View[ord(Letter)].a<>0)) then begin
              Letter5 := chr(0);
              while ScriQueuGetScriQueu(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do begin
                Temp5 := Temp5+GetScriQueu(PByte(Addr)^);
              end;
              { Write the buffered data. }
              blockwrite(CnstArea109View[ord(Letter)].a, Temp15.f, ord(Letter5), Temp11);
              DosStatus := ioresult;
              if ord(Letter5)<>Temp11 then begin
                DosStatus := 101;
              end;
            end;
          end;
          607: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            if (Letter>=#1) and ((Letter<=#4) and (CnstArea107View[ord(Letter)].a<>0)) then begin
              close(CnstArea109View[ord(Letter)].a);                  { Release the file handle. }
              DosStatus := ioresult;
              if DosStatus=0 then begin
                CnstArea107View[ord(Letter)].a := 0;
              end;
            end;
          end;
          608: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            if (Letter>=#1) and ((Letter<=#4) and (CnstArea107View[ord(Letter)].a<>0)) then begin
              Total2 := LeadingNumber(GetScriQueu(PByte(Addr)^));
              seek(CnstArea109View[ord(Letter)].a, Total2);           { Position the file before the next transfer. }
              DosStatus := ioresult;
            end;
          end;
          609: begin
            Temp6 := GetScriQueu(PByte(Addr)^);
            Temp7 := GetScriQueu(PByte(Addr)^);
            assign(Temp22, Temp6);
            rename(Temp22, Temp7);
            DosStatus := ioresult;
          end;
          610: begin
            Temp6 := GetScriQueu(PByte(Addr)^);
            assign(Temp22, Temp6);                                    { Associate the file with its DOS name. }
            erase(Temp22);
            DosStatus := ioresult;
          end;
        end;
      end;
      700..799: begin
        case Num of
          700: begin
            Letter5 := chr(0);
            while ScriQueuGetScriQueu(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do begin
              Temp5 := Temp5+GetScriQueu(PByte(Addr)^);
            end;
            if RunExternalProgram('', Temp5, 0, 0, 1) then begin
            end;
          end;
        end;
      end;
      800..899: begin
        case Num of
          800: begin
            FaxCommUpdateFaxComm;
          end;
          801: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Total2 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            NewTimerSecs(TFields39(Arg4).f[ord(Letter)], Total2);
          end;
          803: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Letter2 := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Value4 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            Letter3 := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            SetTime(ord(Letter), ord(Letter2), Value4, ord(Letter3));
          end;
          802: begin
            Temp11 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Letter2 := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            SetDate(Temp11, ord(Letter), ord(Letter2));
          end;
        end;
      end;
      900..999: begin
        case Num of
          900: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Letter5 := chr(0);
            if ScriQueuGetScriQueu(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' then begin
              Temp5 := GetScriQueu(PByte(Addr)^);
            end;
            if not GetDialogs2(ord(Letter)) and (Letter5=#0) then begin
              PortResult := 9917;
            end else if Letter<=#10 then begin
              case Letter of
                #1: begin
                  Letter := chr(6);
                end;
                #2: begin
                  Letter := chr(10);
                end;
                #7: begin
                  Letter := chr(4);
                end;
                #8: begin
                  Letter := chr(5);
                end;
                #9: begin
                  Letter := chr(7);
                end;
                #10: begin
                  Letter := chr(9);
                end;
                #3: begin
                  Letter := chr(8);
                end;
                #4: begin
                  Letter := chr(0);
                end;
                #5: begin
                  Letter := chr(2);
                end;
                #6: begin
                  Letter := chr(3);
                end;
              end;
              ExtProtoUpdateExtProto10(longint(EngArea8), 1, ord(Letter), 0, Temp5);
            end else if not CnstArea15View[ord(Letter)].a then begin
              PortResult := 9902;
            end else begin
              XferWinUpdateDownload(ord(Letter));
            end;
          end;
          901: begin
            FaxCommWriteWrite;
          end;
        end;
      end;
      1000..1099: begin
        case Num of
          1000: begin
            StarArea30 := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            TermKeysUpdateTermKeys23(ord(StarArea30));
            TermKeysUpdateTermKeys22;
            SessArea13 := CnstArea90View[ord(StarArea30)].a;
            ClearLoad(CnstArea40View[ord(StarArea30)].a);
          end;
          1001: begin
            while ScriQueuGetScriQueu(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do begin
              Temp5 := GetScriQueu(PByte(Addr)^);
              for Letter := chr(1) to Letter5 do begin
                EngArea49(Temp23[ord(Letter)]);
              end;
            end;
          end;
        end;
      end;
      1200..1299: begin
        case Num of
          1200: begin
            Total2 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            for Total3 := 1 to Total2 do begin
              CloseDownload;
            end;
          end;
          1201: begin
            if FidoArea16=0 then begin
              PhoneUISetSize;
            end;
            if FidoArea16<>0 then begin
              Letter5 := chr(0);
              while ScriQueuGetScriQueu(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do begin
                Temp5 := Temp5+' '+GetScriQueu(PByte(Addr)^);
              end;
              UserProfUpdateUserProf4(Temp5);
              UserProfUpdateUserProf15(1);
              LogiArea3 := 0;
              SessArea12 := false;
            end;
          end;
        end;
      end;
      1300..1399: begin
        case Num of
          1300: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Temp11 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            Num6 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            mem[Temp11: Num6] := byte(Letter);
          end;
          1301: begin
            Temp11 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            port[Temp11] := ord(Letter);                              { Access the hardware port. }
          end;
        end;
      end;
      1400..1499: begin
        case Num of
          1400: begin
            Temp6 := GetScriQueu(PByte(Addr)^);
            Temp7 := GetScriQueu(PByte(Addr)^);
            Letter5 := chr(0);
            for Letter := chr(1) to chr(2) do begin
              if ScriQueuGetScriQueu(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' then begin
                Temp5 := Temp5+' '+ReplaceChars(GetScriQueu(PByte(Addr)^), [32], 95);
              end;
            end;
            FaxRecvAllocBufferReceive('/FAX /SEND '+Temp6+' '+Temp7+' '+Temp5);
            PortResult := HostArea6;
            HostArea6 := 0;
          end;
        end;
      end;
      1500..1599: begin
        case Num of
          1500: begin
            randomize;
          end;
          1501: begin
            FaxCArea13 := 1;
          end;
          1502: begin
            FlushInBuffer(longint(EngArea8));
            TermEngClearBuffer;
            FaxCArea14 := 1;
            FaxCArea13 := 1;
            if ScriQueuGetScriQueu(PByte(Addr)^)=#0#0#0#0#0'###QUEUEEMPTY###' then begin
              HostArea6 := 1;
            end else begin
              HostArea6 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            end;
          end;
        end;
      end;
    end;
    if ScriQueuGetScriQueu(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' then begin
      Idx := -3;
    end;
  end;
  UpdateScriQueu2(1, PByte(Addr)^);
  if FaxCArea14=0 then begin
    FaxCArea13 := 0;
  end;
  FaxCommGetFaxComm3 := Idx;
end;


{ Call assign and reset and compute the return value. }
function FaxCommReadReset(Arg12: TStr79; Arg5: string; var Arg4): integer;
var
  Num21: word;

begin
  FaxCArea14 := 0;
  FaxCommReadReset := 0;
  assign(TFields18(Arg4), ApmiApmoGetApmiApmo4(Arg12, 'TSC'));        { Associate the file with its DOS name. }
  reset(TFields18(Arg4), 1);
  if ioresult<>0 then begin
    FaxCommReadReset := -1;
  end else begin
    TFields23(Arg4).f := Arg5;
    blockread(TFields18(Arg4), TFields42(Arg4).f, 484, Num21);
    if Num21<>484 then begin
      FaxCommReadReset := -2;
    end else begin
      {$I+}Num21 := filesize(TFields18(Arg4)); {$I-}                  { Get the file length in records. }
      if (Num21+16384<maxavail) and (Num21<40960) then begin
        TFields10(Arg4).f := Num21;
        getmem(TFields15(Arg4).f, Num21);
        if TFields15(Arg4).f<>nil then begin
          blockread(TFields18(Arg4), PByte(TFields15(Arg4).f)^, TFields10(Arg4).f, Num21);
          if TFields10(Arg4).f-484=Num21 then begin
            TFields8(Arg4).f := 1;
            TFields17(Arg4).f := 484;
          end;
        end;
      end;
      TFields21(Arg4).f := new(PObjectView3, InitScriVari(TFields43(Arg4).f));
      FaxCommReadReset := FaxCommGetFaxComm3(484, byte(Arg4));
      UpdateScriVari2(1, PByte(TFields21(Arg4).f)^);
    end;
    close(TFields18(Arg4));                                           { Release the file handle. }
    for Num21 := 1 to 32 do begin
      if TFields14(Arg4).f[Num21].a<>nil then begin
        with PView8(@TFields14(Arg4).f[Num21].a)^ do begin
          UpdateSmalHel3(TFields14(Arg4).f[Num21].a, (FieldWord11+1)*FieldWord12);
        end;
      end;
    end;
  end;
end;


{ Leave state unchanged; this entry has an empty body. }
function FaxCommGetFaxComm4(Arg5: TStr79; Arg4: string): longint;
var
  Addr2: pointer;  { addr2 }
  Value14: byte;

begin
end;

end.
